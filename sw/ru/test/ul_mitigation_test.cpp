// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
#include <fstream>
#include <sstream>
#include "check.hpp"
#include "fabric_uplane.hpp"
#include "recording_records.hpp"
#include "reference_packets.hpp"
#include "ru_session.hpp"
using namespace nrru;
static Json load(const char* path) { std::ifstream f(path); std::stringstream s; s << f.rdbuf(); return JsonParser::parse(s.str()); }
struct Clock final : RadioClock { uint64_t ns = 0; uint64_t gps_ns() override { return ns; } };
struct Store final : SymbolDatapath {
  struct Grant { uint16_t eaxc; bool prach; int64_t air; uint64_t written; };
  Clock& clock; FabricUplaneDatapath fabric;
  std::vector<Grant> live, writes;
  unsigned rejected = 0, prach_late = 0, peak = 0;
  Store(const Json& c, const Json& a, const Json& d, const Json& hardware, RecordingRecords& r, Clock& clk)
      : clock(clk), fabric(c,a,d,hardware,r,clk) { fabric.arm(a,d); }
  std::vector<IqFormat> supportedFormats(const Json& c) const override { return fabric.supportedFormats(c); }
  unsigned maxSectionsPerSymbol() const override { return fabric.maxSectionsPerSymbol(); }
  unsigned minL2Mtu(const Json& c) const override { return fabric.minL2Mtu(c); }
  unsigned advance(uint64_t now) override {
    live.erase(std::remove_if(live.begin(),live.end(),[&](const auto& g) { return int64_t(now)>g.air+450'000; }),live.end());
    return fabric.advance(now);
  }
  std::optional<uint64_t> readClock() override { return clock.ns; }
  Scheduled schedule(uint16_t eaxc,const CplaneMessage& cp,SlotSymbol s,int64_t air) override {
    if (cp.dir==Direction::uplink) {
      const bool prach=cp.section_type==SectionType::type3;
      const auto count=std::count_if(live.begin(),live.end(),[&](const auto& g) { return g.eaxc==eaxc && g.prach==prach; });
      if (count==16) { ++rejected; return Scheduled::refused; }
      peak=std::max(peak,unsigned(count+1));
      live.push_back({eaxc,prach,air,clock.ns}); writes.push_back(live.back());
      if (prach && int64_t(clock.ns+200'000)>air) ++prach_late;
    }
    return fabric.schedule(eaxc,cp,s,air);
  }
};
struct Fixture {
  Clock clock; RecordingRecords records; LoopbackTransport wire{L2Config{}}; Store model; RuSession ru;
  Fixture(const Json& c,const Json& a,const Json& d,const Json& hardware,bool priority,unsigned meter,bool interleave=true)
      : model(c,a,d,hardware,records,clock),ru(c,a,wire,model,
          {{-535'000,-266'000},{-522'000,-252'000},{-390'000,-60'000},{50'000,450'000}},
          256,interleave,RuSession::kUlHoldNs,priority,meter) {}
};
static std::vector<uint8_t> packet(unsigned kind,unsigned eaxc,SlotSymbol s,unsigned count) {
  using namespace ocudu; using namespace ocudu::ofh;
  if (kind==2) {
    cplane_section_type3_parameters p{};
    p.radio_hdr={Direction::uplink,filter_index_type::ul_prach_preamble_short_30kHz,s.symbol,slot_point(1,s.sfn,s.subframe,s.slot_in_subframe)};
    p.section_fields.common_fields={0,0,12,0xfff,uint8_t(count)};
    p.compr_params={compression_type::BFP,9};p.scs=cplane_scs::kHz30;p.fft_size=cplane_fft_size::fft_1024;
    return referenceCplane(p,eaxc);
  }
  cplane_section_type1_parameters p{};
  p.radio_hdr={kind ? Direction::uplink : Direction::downlink,filter_index_type::standard_channel_filter,s.symbol,slot_point(1,s.sfn,s.subframe,s.slot_in_subframe)};
  p.section_fields.common_fields={0,0,12,0xfff,uint8_t(count)};p.compr_params={compression_type::BFP,9};
  return referenceCplane(p,eaxc);
}
struct Event { uint64_t time; std::vector<uint8_t> packet; };
int main(int argc,char** argv) {
  check(argc==5,"config arguments");
  const auto c=load(argv[1]),d=load(argv[2]),a=load(argv[3]),hardware=load(argv[4]);
  const Timing timing(30,uplinkAdvanceNs(a));
  std::vector<Event> events; std::vector<int64_t> occasions;
  std::vector<std::pair<int64_t,int64_t>> lifetime;
  for (unsigned period=0;period!=20;++period) for (unsigned slot=0;slot!=10;++slot) {
    const unsigned absolute_slot=20+period*10+slot;
    SlotSymbol s{uint16_t(absolute_slot/20),uint8_t(absolute_slot%20/2),uint8_t(absolute_slot%2),0};
    for (unsigned kind=0;kind!=2;++kind) {
      if ((!kind && slot>7) || (kind && slot<7)) continue;
      s.symbol=kind && slot==7 ? 10 : 0;
      const unsigned count=slot==7 ? (kind ? 4 : 6) : 14;
      const auto air=timing.airTimeNs(s,kind ? Direction::uplink : Direction::downlink);
      for (unsigned ant=0;ant!=2;++ant) {
        const auto arrival=air-(kind ? 522'000 : 535'000)+ant*27'000;
        events.push_back({uint64_t(arrival),packet(kind,ant,s,count)});
        for (unsigned k=0;k!=count;++k) { auto symbol=s;symbol.symbol+=k;
          lifetime.push_back({air-(kind ? 522'000 : 535'000),timing.airTimeNs(symbol,kind ? Direction::uplink : Direction::downlink)}); }
      }
    }
    if (slot==9 && period%2==0) {
      s.symbol=0; const auto air=timing.airTimeNs(s,Direction::uplink);occasions.push_back(air);
      for (unsigned ant=0;ant!=2;++ant) {
        const auto arrival=air-417'000+ant*27'000;events.push_back({uint64_t(arrival),packet(2,4+ant,s,12)});
        for (unsigned k=0;k!=12;++k) lifetime.push_back({air-522'000,air+int64_t(k)*1'000'000/30});
      }
    }
  }
  std::stable_sort(events.begin(),events.end(),[](const auto& x,const auto& y){return x.time<y.time;});
  size_t pending_bound=0;
  for (const auto& event:lifetime) pending_bound=std::max(pending_bound,size_t(std::count_if(lifetime.begin(),lifetime.end(),
      [&](const auto& interval){return interval.first<=event.first && interval.second>=event.first;})));
  check(pending_bound*FabricUplaneDatapath::kMaxSectionsPerSymbol<256,"all admitted whole-message lifetimes fit the packaged pending capacity");
  std::printf("unrejected_hardware_pending_bound=%zu all_sections_bound=%zu (capacity=256)\n",pending_bound,pending_bound*FabricUplaneDatapath::kMaxSectionsPerSymbol);
  for (bool priority : {false,true}) for (bool meter : {false,true}) {
    Fixture f(c,a,d,hardware,priority,meter ? 16 : 0);size_t next=0,peak=0;
    for (uint64_t now=events.front().time;now<=events.back().time+2'000'000;now+=1'000) {
      f.clock.ns=now;
      while (next<events.size() && events[next].time<=now) {
        f.ru.process(events[next].packet,events[next].time,now);++next;
        peak=std::max(peak,f.ru.pendingSymbols());
      }
      f.ru.advance(now);
    }
    const auto& stats=f.ru.ulMitigationStats();
    check(!f.ru.stats().dropped_capacity,"pending capacity covers whole-period workload");
    if (meter) {
      check(!f.model.rejected && f.model.peak<=14,"meter never fills the 16-position fabric store");
      check(!f.model.prach_late,"every PRACH grant retains the 200 us safe lead");
      check(std::count_if(f.model.writes.begin(),f.model.writes.end(),[](const auto& g){return g.prach;})==240,
            "every repetition for ten occasions and both antennas reaches the fabric");
    }
    if (priority && meter) {
      check(stats.ul_suppressed_for_prach && !stats.prach_after_uplink,"pending PRACH precedes UL without already-written overlap");
      for (const auto& g:f.model.writes) if (!g.prach) for (auto start:occasions)
        check(!(g.air<start+400'000+35'939 && g.air+35'939>start-35'939),"no overlapping data grant is written in a PRACH occasion");
    }
    if (!priority && !meter) check(f.model.rejected>0,"unmodified whole-slot writes reproduce store rejection");
    std::printf("priority=%u meter=%u pending_peak=%zu fabric_rejected=%u suppressed=%llu after_ul=%llu late=%llu\n",
        priority,meter,peak,f.model.rejected,(unsigned long long)stats.ul_suppressed_for_prach,
        (unsigned long long)stats.prach_after_uplink,(unsigned long long)stats.ul_meter_late);
  }
  Fixture late(c,a,d,hardware,true,0,false);
  const SlotSymbol s{0,1,0,0}; const auto air=timing.airTimeNs(s,Direction::uplink);
  late.clock.ns=air-477'000;late.ru.process(packet(1,0,s,14),late.clock.ns,late.clock.ns);
  late.clock.ns=air-397'000;late.ru.process(packet(2,4,s,12),late.clock.ns,late.clock.ns);
  check(late.ru.ulMitigationStats().prach_after_uplink==1,"PRACH after committed UL is counted and cannot withdraw records");
  auto partial=a;partial.obj["endpoints"].obj["rx0"].obj["active"].b=false;
  Fixture independent(c,partial,d,hardware,true,16,false);
  independent.clock.ns=air-477'000;
  independent.ru.process(packet(2,4,s,12),independent.clock.ns,independent.clock.ns);
  independent.clock.ns=air-450'000;
  independent.ru.process(packet(1,1,s,14),independent.clock.ns,independent.clock.ns);
  for (uint64_t now=air-449'000;now<=uint64_t(air+1'000'000);now+=1'000) {
    independent.clock.ns=now;independent.ru.advance(now);
  }
  check(!independent.ru.ulMitigationStats().ul_suppressed_for_prach,
        "inactive rx0 does not renumber physical rx1 onto PRACH antenna zero");
  check(std::count_if(independent.model.writes.begin(),independent.model.writes.end(),
        [](const auto& g){return !g.prach && g.eaxc==1;})==14,
        "all independent-antenna data grants survive PRACH on the other antenna");

  const auto legacy=JsonParser::parse("{}");
  const auto shared=JsonParser::parse(R"({"prach_shares_engine":true})");
  const auto separate=JsonParser::parse(R"({"prach_shares_engine":false})");
  check(prachPriorityEnabled(legacy,true) && prachPriorityEnabled(shared,true),
        "legacy and explicit shared descriptions retain PRACH priority");
  check(!prachPriorityEnabled(shared,false) && !prachPriorityEnabled(separate,true),
        "separate engines cannot enable suppression even when priority is requested");
  Fixture four(c,a,d,hardware,prachPriorityEnabled(separate,true),42);
  const auto deliver=[&](unsigned kind,unsigned eaxc,uint64_t time) {
    four.clock.ns=time;four.ru.process(packet(kind,eaxc,s,kind==2 ? 12 : 14),time,time);
  };
  deliver(2,4,air-477'000);deliver(2,5,air-450'000);
  deliver(1,0,air-417'000);deliver(1,1,air-390'000);
  four.clock.ns=air-250'000;four.ru.advance(four.clock.ns);
  check(!four.ru.ulMitigationStats().ul_suppressed_for_prach && !four.model.rejected,
        "separate engines suppress no data and refuse no grant");
  check(std::count_if(four.model.writes.begin(),four.model.writes.end(),[](const auto& g){return !g.prach;})==28 &&
        std::count_if(four.model.writes.begin(),four.model.writes.end(),[](const auto& g){return g.prach;})==24,
        "both antennas' data grants and all PRACH repetitions are written for separate engines");

}
