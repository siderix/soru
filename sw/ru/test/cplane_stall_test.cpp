// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// Synthetic attached-phone workload through the actual daemon serve/parse/write
// path. No board packets, addresses, captures or evidence are used.
#define main daemon_main_for_test
#include "../src/ru_daemon.cpp"
#undef main
#include <thread>
#include <fcntl.h>
#include "check.hpp"
#include "recording_records.hpp"
#include "reference_packets.hpp"
using Steady=std::chrono::steady_clock;
struct HostClock final:RadioClock {
  Steady::time_point epoch=Steady::now();
  uint64_t gps_ns() override { return 10'000'000'000ULL+std::chrono::duration_cast<std::chrono::nanoseconds>(Steady::now()-epoch).count(); }
};
struct Event { uint64_t rx;std::vector<uint8_t> packet; };
struct Feed final:Transport {
  HostClock& clock;std::vector<Event> events;size_t next=0;uint64_t rx=0,end;
  Feed(HostClock& c,unsigned seconds):clock(c),end(10'000'000'000ULL+uint64_t(seconds)*1'000'000'000+2'000'000) {}
  bool poll(std::vector<uint8_t>& packet) override {
    const auto now=clock.gps_ns();
    if(next<events.size() && now>=events[next].rx) { rx=events[next].rx;packet=events[next++].packet;return true; }
    if(now>=end)stop_requested=1;
    return false;
  }
  std::optional<uint64_t> receiveTimeNs() const override { return rx; }
  bool receiveStampIsPhc() const override { return true; }
  void send(const std::vector<uint8_t>&) override { check(false,"fabric owns U-plane"); }
};
static SlotSymbol coordinate(unsigned slot) { return {uint16_t(slot/20%1024),uint8_t(slot%20/2),uint8_t(slot%2),0}; }
static std::vector<uint8_t> control(unsigned kind,unsigned eaxc,SlotSymbol s) {
  using namespace ocudu;using namespace ocudu::ofh;
  if(kind==2) {
    cplane_section_type3_parameters p{};
    p.radio_hdr={Direction::uplink,filter_index_type::ul_prach_preamble_short_30kHz,0,slot_point(1,s.sfn,s.subframe,s.slot_in_subframe)};
    p.section_fields.common_fields={0,0,12,0xfff,12};p.compr_params={compression_type::BFP,9};p.scs=cplane_scs::kHz30;p.fft_size=cplane_fft_size::fft_1024;
    return referenceCplane(p,eaxc);
  }
  cplane_section_type1_parameters p{};
  p.radio_hdr={kind?Direction::uplink:Direction::downlink,filter_index_type::standard_channel_filter,0,slot_point(1,s.sfn,s.subframe,s.slot_in_subframe)};
  p.section_fields.common_fields={0,0,51,0xfff,14};p.compr_params={compression_type::BFP,9};return referenceCplane(p,eaxc);
}
static rusage fake_usage{};
static unsigned usage_reads = 0;
static rusage readUsage() { ++usage_reads; return fake_usage; }
int main(int argc,char** argv) {
  check(argc>=5,"config/deployment/activation arguments");
  const auto cfg=loadJson(argv[1],"siderix-nr-carrier-v1"),deployment=loadJson(argv[2],"siderix-nr-ru-deployment-v5"),activation=loadJson(argv[3],"siderix-nr-ru-activation-v1");
  const auto hardware=loadJson(argv[4],"siderix-nr-oru-hardware-v3");
  const unsigned seconds=argc>5?std::stoul(argv[5]):2,delay_ms=argc>6?std::stoul(argv[6]):0;
  {
    StallTrace trace(readUsage);
    check(!trace.snapshot().valid && usage_reads == 1, "first resource snapshot establishes baseline");
    fake_usage.ru_nvcsw = 3; fake_usage.ru_nivcsw = 5; fake_usage.ru_minflt = 7; fake_usage.ru_majflt = 1;
    const auto packet = control(2, 4, coordinate(20019));
    trace.previous(100, true, true);
    trace.observe(packet, 100, 1'000'100);
    check(trace.size() == 0, "1 ms boundary excluded");
    check(usage_reads == 1, "ordinary frame reads no resource counters");
    for (unsigned i = 0; i < 40; ++i) trace.observe(packet, 100, 1'000'101 + i);
    check(trace.size() == 32, "first 32 stall events bounded");
    check(usage_reads == 33, "resource samples only for the first 32 late events");
    const auto& first = trace[0].usage;
    check(first.valid && first.nvcsw == 3 && first.nivcsw == 5 && first.minflt == 7 && first.majflt == 1, "late-event thread resource deltas");
    const auto& second = trace[1].usage;
    check(second.valid && !second.nvcsw && !second.nivcsw && !second.minflt && !second.majflt, "late event resets interval baseline");
    ++fake_usage.ru_nvcsw;
    const auto per_second = trace.snapshot();
    check(per_second.valid && per_second.nvcsw == 1 && !per_second.nivcsw && !per_second.minflt && !per_second.majflt,
          "per-second snapshot measures since previous event");
    const auto& event = trace[0];
    check(event.monotonic_ns && event.queue_ns == 1'000'001 && event.work_span_ns == 1'000'001 && event.span_valid,
          "rare event stamps and existing-clock work span");
    check(std::string(event.kind) == "prach" && event.slot.sfn == 1000 % 256 && event.slot.subframe == 9 && event.slot.slot_in_subframe == 1 && event.processed && event.stats,
          "rare event identity and preceding work");
  }
  HostClock clock;Feed wire(clock,seconds);RecordingRecords records;records.sent.reserve(seconds*916*14+128);
  const Timing timing(30,uplinkAdvanceNs(activation));
  const auto add=[&](unsigned kind,unsigned slot) {
    const auto s=coordinate(slot);const auto air=timing.airTimeNs(s,kind?Direction::uplink:Direction::downlink)+int64_t(slot/20480)*10'240'000'000LL;
    for(unsigned ant=0;ant!=2;++ant)wire.events.push_back({uint64_t(air-450'000+ant*27'000),control(kind,(kind==2?4:0)+ant,s)});
  };
  // 416 DL +300 UL +200 PRACH messages/s =916/s; PRACH every 10 ms.
  for(unsigned frame=0;frame<seconds*100;++frame) {
    const unsigned base=20000+frame*20;add(0,base+10);add(0,base+14);add(1,base+18);add(2,base+19);
    if(!(frame%2))add(1,base+8);
  }
  for(unsigned n=0;n<seconds*8;++n)add(0,20000+n*250+12);
  std::stable_sort(wire.events.begin(),wire.events.end(),[](const auto& a,const auto& b){return a.rx<b.rx;});
  FabricUplaneDatapath datapath(cfg,activation,deployment,hardware,records,clock);datapath.arm(activation,deployment);
  RuSession ru(cfg,activation,wire,datapath,ruWindows(deployment),deployment["pending_symbol_capacity"].as_int(),true,RuSession::kUlHoldNs,false,0,true);
  const bool locked = argc > 8 && std::string(argv[8]) == "lock";
  if (locked) lockServiceMemory();
  ServiceIo io; StallTrace stalls;
  clock.epoch=Steady::now();
  int saved=-1,pipefd[2]{};std::thread reader;
  std::string logged; logged.reserve(size_t(seconds + 16) * 8192);
  if(delay_ms) {
    std::fflush(stdout);saved=dup(STDOUT_FILENO);check(pipe(pipefd)==0,"owned output pipe");
    check(fcntl(pipefd[1],F_SETFL,O_NONBLOCK)==0,"fill pipe without waiting");
    std::array<char,4096> fill{};while(write(pipefd[1],fill.data(),fill.size())>0){}
    check(fcntl(pipefd[1],F_SETFL,0)==0,"normal blocking logger sink");
    check(dup2(pipefd[1],STDOUT_FILENO)>=0,"redirect synthetic output");close(pipefd[1]);
    setvbuf(stdout,nullptr,_IONBF,0);
    reader=std::thread([&,delay_ms] { std::this_thread::sleep_until(clock.epoch+std::chrono::milliseconds(delay_ms));std::array<char,4096> bytes{};ssize_t count;while((count=read(pipefd[0],bytes.data(),bytes.size()))>0)logged.append(bytes.data(),count);close(pipefd[0]); });
  }
  const unsigned statuses = argc > 7 ? std::stoul(argv[7]) : 0;
  size_t reported = 0;
  const auto tick = [&] {
    if (reported == wire.next) return;
    reported = wire.next;
    for (unsigned i = 0; i < statuses; ++i) {
      OruRecord status{};
      recordField(status, oran::kIpRecordKind, oran::kIpStatusDacUnderflow);
      records.status.push_back(status);
    }
  };
  stop_requested=reload_requested=0;serve(ru,wire,clock,tick,io,stalls);
  io.flush();
  if(delay_ms) { std::fflush(stdout);check(dup2(saved,STDOUT_FILENO)>=0,"restore test stdout");close(saved);reader.join(); }
  unsigned usage_snapshots = 0;
  if (delay_ms) {
    for (size_t at = 0; (at = logged.find("{\"type\":\"ru_stats\"", at)) != std::string::npos;) {
      const auto end = logged.find('\n', at);
      check(end != std::string::npos, "complete statistics line");
      const auto stats = JsonParser::parse(logged.substr(at, end - at));
      if (stats.has("thread_usage_valid")) {
        ++usage_snapshots;
        for (const char* name : {"thread_nvcsw", "thread_nivcsw", "thread_minflt", "thread_majflt"})
          check(stats[name].as_int() >= 0, "per-second thread usage deltas printed");
      }
      at = end + 1;
    }
    check(usage_snapshots != 0, "periodic thread resource snapshots printed");
  }
  std::printf("workstation_replay seconds=%u rate=916 sink_delay_ms=%u statuses_per_frame=%u memory_locked=%u rusage_snapshots=%u",seconds,delay_ms,statuses,locked,usage_snapshots);printFrameLatency(ru);std::printf("\n");
  stalls.print(); io.printStats();
  check(ru.stats().dropped_symbol == uint64_t(statuses) * wire.events.size(), "all synthetic nonfatal status drops counted");
  check(ru.frameLatency().received==seconds*916,"synthetic workload exact message count");
  check(ru.frameLatency().committed==seconds*916 && !ru.frameLatency().clock_errors,"same histogram clocks and committed messages");
}
