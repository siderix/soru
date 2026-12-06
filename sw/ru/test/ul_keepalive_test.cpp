// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
#include <fstream>
#include <sstream>
#include <random>
#include "check.hpp"
#include "fabric_uplane.hpp"
#include "recording_records.hpp"
#include "reference_packets.hpp"
using namespace nrru;
static Json load(const char* path) { std::ifstream f(path);std::stringstream s;s<<f.rdbuf();return JsonParser::parse(s.str()); }
struct Clock final : RadioClock { uint64_t ns=0;uint64_t gps_ns() override { return ns; } };
struct OrderingStore final : SymbolDatapath {
  Clock clock; RecordingRecords records; FabricUplaneDatapath fabric;
  struct Symbol { int64_t air; SlotSymbol symbol; };
  struct Store { std::optional<uint32_t> last; std::vector<Symbol> live; };
  std::map<std::pair<bool,uint16_t>,Store> stores;
  unsigned rejected=0, admitted=0; bool available=true, refuse=false;
  OrderingStore(const Json& c,const Json& a,const Json& d,const Json& hardware):fabric(c,a,d,hardware,records,clock) { fabric.arm(a,d); }
  std::vector<IqFormat> supportedFormats(const Json& c) const override { return fabric.supportedFormats(c); }
  unsigned maxSectionsPerSymbol() const override { return fabric.maxSectionsPerSymbol(); }
  unsigned minL2Mtu(const Json& c) const override { return fabric.minL2Mtu(c); }
  bool room(unsigned n) override { return available && fabric.room(n); }
  std::optional<uint64_t> readClock() override { return clock.ns; }
  unsigned advance(uint64_t now) override {
    for (auto& [key,store]:stores) store.live.erase(std::remove_if(store.live.begin(),store.live.end(),
        [&](const auto& s){return int64_t(now)>s.air+450'000;}),store.live.end());
    return fabric.advance(now);
  }
  Scheduled schedule(uint16_t eaxc,const CplaneMessage& cp,SlotSymbol symbol,int64_t air) override {
    if (refuse) return Scheduled::refused;
    const auto result=fabric.schedule(eaxc,cp,symbol,air);
    check(result==Scheduled::owned,"ordinary grant writer accepts test geometry");
    if (cp.dir!=Direction::uplink) return result;
    auto& store=stores[{cp.section_type==SectionType::type3,eaxc}];
    const bool existing=std::any_of(store.live.begin(),store.live.end(),[&](const auto& s){
      return symbolKey(eaxc,s.symbol)==symbolKey(eaxc,symbol);
    });
    const auto& r=records.sent.back();
    // Exact grid.rs:261-263,305 / uplane.rs:68-78 rule. Unsigned arithmetic
    // wraps modulo 2^32; the high bit implements the signed <=0 comparison.
    const uint32_t count=recordField(r,oran::kIpGrantTriggerSeconds)*uint32_t(kFabricClockHz)+recordField(r,oran::kIpGrantTriggerCycles);
    const uint32_t delta=count-store.last.value_or(count-1);
    if (!existing && store.last && (!delta || delta>=0x80000000U)) ++rejected;
    else if (!existing) { store.last=count;store.live.push_back({air,symbol});++admitted; }
    return result; // DMA submission cannot report a later fabric admission drop.
  }
};
static SlotSymbol slot(unsigned absolute,unsigned symbol=0) {
  return {uint16_t(absolute/20%1024),uint8_t(absolute%20/2),uint8_t(absolute%2),uint8_t(symbol)};
}
static std::vector<uint8_t> packet(bool prach,unsigned eaxc,SlotSymbol s,unsigned count) {
  using namespace ocudu;using namespace ocudu::ofh;
  if (prach) {
    cplane_section_type3_parameters p{};
    p.radio_hdr={Direction::uplink,filter_index_type::ul_prach_preamble_short_30kHz,s.symbol,slot_point(1,s.sfn,s.subframe,s.slot_in_subframe)};
    p.section_fields.common_fields={0,0,12,0xfff,uint8_t(count)};
    p.compr_params={compression_type::BFP,9};p.scs=cplane_scs::kHz30;p.fft_size=cplane_fft_size::fft_1024;
    return referenceCplane(p,eaxc);
  }
  cplane_section_type1_parameters p{};
  p.radio_hdr={Direction::uplink,filter_index_type::standard_channel_filter,s.symbol,slot_point(1,s.sfn,s.subframe,s.slot_in_subframe)};
  p.section_fields.common_fields={0,0,1,0xfff,uint8_t(count)};p.compr_params={compression_type::BFP,9};
  return referenceCplane(p,eaxc);
}
struct Event { uint64_t time;std::vector<uint8_t> bytes; };
struct Fixture {
  OrderingStore model; LoopbackTransport wire{L2Config{}}; RuSession ru; Timing timing;
  Fixture(const Json& c,const Json& a,const Json& d,const Json& hardware,bool enabled):model(c,a,d,hardware),
    ru(c,a,wire,model,ruWindows(d),256,true,RuSession::kUlHoldNs,true,42,enabled),timing(30,uplinkAdvanceNs(a)) {}
  void run(std::vector<Event> events,uint64_t end) {
    std::stable_sort(events.begin(),events.end(),[](const auto& a,const auto& b){return a.time<b.time;});
    size_t next=0;
    for (uint64_t now=0;now<=end;now+=100'000) {
      while (next<events.size() && events[next].time<=now) {
        model.clock.ns=events[next].time;
        ru.process(events[next].bytes,events[next].time,events[next].time);++next;
      }
      model.clock.ns=now;ru.advance(now);
    }
    check(next==events.size(),"all DU messages processed");
    check(ru.stats().cplane_ul+ru.stats().cplane_prach==events.size(),"keep-alives never count as DU C-plane traffic");
    check(ru.frameLatency().received==events.size(),"keep-alives never create DU frame-latency samples");
    check(!ru.stats().ul_uplane_sent,"fabric-owned keep-alives never count as daemon DU responses");
  }
  void add(std::vector<Event>& events,unsigned absolute,bool prach,unsigned count) {
    const auto s=slot(absolute);const auto air=timing.airTimeNs(s,Direction::uplink)+int64_t(absolute/20480)*10'240'000'000LL;
    for (unsigned ant=0;ant!=2;++ant) events.push_back({uint64_t(air-477'000+ant*27'000),packet(prach,(prach?4:0)+ant,s,count)});
  }
};
int main(int argc,char** argv) {
  check(argc==5,"config arguments");const auto c=load(argv[1]),d=load(argv[2]),a=load(argv[3]),hardware=load(argv[4]);
  check(ulKeepaliveEnabled(JsonParser::parse("{}"),true),"absent fabric fact keeps workaround active");
  check(!ulKeepaliveEnabled(JsonParser::parse(R"({"uplink_ordering_idle_fixed":true})"),true),"fixed fabric disables workaround");
  check(!ulKeepaliveEnabled(JsonParser::parse("{}"),false),"opt-out restores no keep-alive");
  // Existing symbols may add sections even after a newer insertion; neither
  // sections nor a rejected old symbol may move last_air.
  OrderingStore exact(c,a,d,hardware);CplaneMessage cp{};cp.dir=Direction::uplink;cp.nof_prb=1;cp.ud_comp_hdr=0x91;
  const Timing timing(30,uplinkAdvanceNs(a));const auto first=slot(28),second=slot(28,1);
  exact.schedule(0,cp,first,timing.airTimeNs(first,Direction::uplink));
  exact.schedule(0,cp,second,timing.airTimeNs(second,Direction::uplink));
  const auto last=exact.stores[{false,0}].last;
  cp.section_id=1;cp.start_prb=1;exact.schedule(0,cp,first,timing.airTimeNs(first,Direction::uplink));
  check(!exact.rejected && exact.stores[{false,0}].last==last,"existing-symbol section does not move the ordering record");
  exact.advance(20'000'000);exact.schedule(0,cp,first,timing.airTimeNs(first,Direction::uplink));
  check(exact.rejected==1 && exact.stores[{false,0}].last==last,"retired old symbol is rejected without moving last_air");
  for (bool enabled:{false,true}) {
    Fixture f(c,a,d,hardware,enabled);std::vector<Event> events;
    // Four 52-grant bursts: 26 per antenna. Third is 9.5 s after second;
    // fourth is 17.5 s after the last admitted burst, demonstrating recovery.
    for (unsigned base:{28U,38U,19038U,35038U}) { f.add(events,base,false,14);f.add(events,base+1,false,12); }
    f.run(events,17'522'000'000ULL);
    check(f.model.rejected==(enabled?0U:52U),"Q22 exact 52 ordering drops without workaround, zero with it");
    check(f.ru.ulMitigationStats().ul_keepalive_written==(enabled?14U:0U),"Q22 seven idle refreshes per antenna predicted");
    std::printf("Q22 keepalive=%u ordering_rejected=%u keepalive_written=%llu\n",enabled,f.model.rejected,(unsigned long long)f.ru.ulMitigationStats().ul_keepalive_written);
  }
  for (unsigned seconds:{20U,100U}) {
    Fixture f(c,a,d,hardware,true);std::vector<Event> bursts;
    f.add(bursts,28,false,14);f.add(bursts,28+seconds*2000,false,14);
    f.run(bursts,uint64_t(seconds)*1'000'000'000+16'000'000);
    check(!f.model.rejected,"long idle refreshes cross every u32 wrap without rejection");
    std::printf("idle seconds=%u written=%llu predicted=%u\n",seconds,(unsigned long long)f.ru.ulMitigationStats().ul_keepalive_written,2*(seconds/2-1));
    check(f.ru.ulMitigationStats().ul_keepalive_written==2*(seconds/2-1),"long-idle refresh count: the next real burst arrives before the final deferred refresh");
  }
  Fixture native(c,a,d,hardware,true);std::vector<Event> events;
  for (unsigned absolute=19;absolute<360000;absolute+=20) native.add(events,absolute,true,12);
  std::mt19937 rng(22);unsigned base=28;uint64_t expected=0,previous=0;
  for (;;) {
    const uint64_t first=uint64_t(base)*500'000-uplinkAdvanceNs(a)-450'000;
    if (first+11'000'000>180'000'000'000ULL) break;
    expected+=2*((first-previous)/RuSession::kUlKeepaliveNs);
    for (unsigned offset:{0U,1U,10U,11U,20U}) native.add(events,base+offset,false,14);
    previous=first+10'000'000;
    base+=(2*(rng()%7)+1)*2000+1000; // Reproducible random gaps 1.5..13.5 s.
  }
  expected+=2*((180'000'000'000ULL-previous)/RuSession::kUlKeepaliveNs);
  native.run(events,180'000'000'000ULL);
  check(!native.model.rejected,"180 s PRACH-every-frame and five-slot data bursts have zero ordering rejection");
  check(native.ru.ulMitigationStats().ul_keepalive_written==expected,"native-like refresh count matches independent idle-interval arithmetic");
  std::printf("native_like seconds=180 ordering_rejected=%u keepalive_written=%llu predicted=%llu\n",native.model.rejected,
    (unsigned long long)native.ru.ulMitigationStats().ul_keepalive_written,(unsigned long long)expected);
  Fixture blocked(c,a,d,hardware,true);blocked.model.available=false;blocked.run({},2'001'000'000);
  check(blocked.ru.ulMitigationStats().ul_keepalive_deferred && !blocked.ru.ulMitigationStats().ul_keepalive_written,"full FIFO is checked and counted before synthetic submission");
  blocked.model.available=true;blocked.model.refuse=true;blocked.model.clock.ns=2'001'100'000;blocked.ru.advance(blocked.model.clock.ns);
  check(blocked.ru.ulMitigationStats().ul_keepalive_refused==2,"each refused synthetic record is counted");
  uint64_t traces=0;native.ru.grantTraces([&](const auto& t){
    if(t.outcome!=RuSession::GrantTrace::Outcome::ul_keepalive_written)return;
    ++traces;
    const auto absolute=t.symbol.sfn*20+t.symbol.subframe*2+t.symbol.slot_in_subframe;
    check(c["tdd"]["slot_pattern"].as_str()[absolute%10]=='D',"every synthetic grant uses an authored fully-DL slot");
    check(t.air_ns-int64_t(t.dequeue_ns)>=252'000 && t.air_ns-int64_t(t.dequeue_ns)<=522'000,
          "synthetic records use the normal C-plane lead window");
  });
  check(traces==expected,"synthetic submissions use the bounded ordinary grant trace");
}
