// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
#include <fstream>
#include <sstream>
#include "check.hpp"
#include "fabric_uplane.hpp"
#include "recording_records.hpp"
using namespace nrru;
Json load(const char* path) {
  std::ifstream file(path); check(bool(file), "input exists");
  std::stringstream text; text << file.rdbuf(); return JsonParser::parse(text.str());
}
void masks(const Json& cfg, const Json& deployment, const Json& activation, const Json& hardware) {
  RecordingRecords records; SystemRadioClock clock;
  FabricUplaneDatapath datapath(cfg, activation, deployment, hardware, records, clock);
  datapath.arm(activation, deployment);
  std::printf("{\"masks\":[");
  bool first=true;
  for (const auto& r : records.sent) if (recordField(r,oran::kIpRecordKind)==oran::kIpCommandEndpoint) {
    std::printf("%s%u",first?"":",",recordField(r,oran::kIpEndpointDynamicFormats)); first=false;
  }
  std::printf("],\"formats\":["); first=true;
  for (const auto& f : oran::kIpCompressionFormats) {
    std::printf("%s{\"method\":%u,\"bitwidth\":%u,\"mask\":%u}",first?"":",",f.method,f.width,f.mask);first=false;
  }
  std::puts("]}");
}
int main(int argc,char** argv) {
  check(argc==5 || argc==6,"configuration arguments");
  const auto cfg=load(argv[1]),deployment=load(argv[2]),hardware=load(argv[4]); auto activation=load(argv[3]);
  if(argc==6) { masks(cfg,deployment,activation,hardware); return 0; }
  const auto advertised=iqFormats(cfg,true);
  check(advertised.size()==2*std::size(oran::kIpCompressionFormats),"all codecs advertised in both modes");
  for(unsigned subset=0;subset<(1u<<std::size(oran::kIpCompressionFormats));++subset) {
    Json selected;selected.type=Json::Type::array;
    for(const auto& f:oran::kIpCompressionFormats) if(subset&f.mask)
      selected.arr.push_back(JsonParser::parse(std::string("{\"method\":\"")+(f.method?"bfp":"none")+"\",\"bitwidth\":"+std::to_string(f.width)+",\"static\":false}"));
    for(auto& [name,e]:activation.obj.at("endpoints").obj) {
      auto& c=e.obj.at("compression"); c.obj["static"]=JsonParser::parse("false");c.obj["dynamic_formats"]=selected;
    }
    RecordingRecords records;SystemRadioClock clock;
    FabricUplaneDatapath datapath(cfg,activation,deployment,hardware,records,clock);datapath.arm(activation,deployment);
    unsigned count=0;
    for(const auto& r:records.sent) if(recordField(r,oran::kIpRecordKind)==oran::kIpCommandEndpoint) {
      check(recordField(r,oran::kIpEndpointDynamicFormats)==subset,"each subset reaches the endpoint mask; zero is all");++count;
    }
    check(count==6,"both antennas of all three roles configured");
  }
}
