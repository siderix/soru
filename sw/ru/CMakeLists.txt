# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
# Split-7.2 O-RU adapter with pinned OCUDU IQ and eCPRI codecs.
cmake_minimum_required(VERSION 3.19)
project(nr_ru CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
add_compile_options(-Wall -Wextra -O2)

include_directories(${CMAKE_CURRENT_SOURCE_DIR}/include)
include_directories(${CMAKE_CURRENT_SOURCE_DIR}/../kernel)

find_package(Git REQUIRED)
find_package(Threads REQUIRED)
if(DEFINED ENV{OCUDU_ROOT} AND NOT "$ENV{OCUDU_ROOT}" STREQUAL "")
  set(_default_ocudu_root "$ENV{OCUDU_ROOT}")
else()
  set(_default_ocudu_root "${CMAKE_CURRENT_SOURCE_DIR}/../../references/ocudu")
endif()
set(OCUDU_ROOT "${_default_ocudu_root}"
    CACHE PATH "OCUDU git clone holding release_26_10 (e0db566)")
set(MPLANE_DIR "${CMAKE_CURRENT_SOURCE_DIR}/../mplane"
    CACHE PATH "Path to O-RAN M-plane stack directory (sw/mplane)")
option(BUILD_MPLANE_STACK "Build native sysrepo/netopeer2 M-plane stack and NETCONF tests" OFF)
# The codecs build from a patched export of the pinned commit in the build
# tree; the clone is only read. The export is redone when a patch changes.
set(OCUDU ${CMAKE_BINARY_DIR}/ocudu)
set(codec_patches)
file(STRINGS ${CMAKE_CURRENT_SOURCE_DIR}/ocudu.pin OCUDU_PIN)
set(codec_digest ${OCUDU_PIN})
foreach(patch_name ocudu-bfp-integer-prb ocudu-none-integer-prb ocudu-uplane-payload-views ocudu-uplane-fragment-range ocudu-uplane-multisection-rb)
  set(codec_patch ${CMAKE_CURRENT_SOURCE_DIR}/patches/${patch_name}.patch)
  list(APPEND codec_patches ${codec_patch})
  file(SHA256 ${codec_patch} patch_digest)
  string(APPEND codec_digest " ${patch_digest}")
endforeach()
set_property(DIRECTORY APPEND PROPERTY CMAKE_CONFIGURE_DEPENDS
  ${CMAKE_CURRENT_SOURCE_DIR}/ocudu.pin ${codec_patches})
set(exported "")
if(EXISTS ${OCUDU}/patches.sha256)
  file(READ ${OCUDU}/patches.sha256 exported)
endif()
if(NOT exported STREQUAL codec_digest)
  file(REMOVE_RECURSE ${OCUDU})
  file(MAKE_DIRECTORY ${OCUDU})
  execute_process(COMMAND ${GIT_EXECUTABLE} -C ${OCUDU_ROOT} archive -o ${CMAKE_BINARY_DIR}/ocudu.tar
                          ${OCUDU_PIN} include lib external
                  COMMAND_ERROR_IS_FATAL ANY)
  file(ARCHIVE_EXTRACT INPUT ${CMAKE_BINARY_DIR}/ocudu.tar DESTINATION ${OCUDU})
  file(REMOVE ${CMAKE_BINARY_DIR}/ocudu.tar)
  # Its own repository, so `git apply` never resolves paths against an enclosing checkout.
  execute_process(COMMAND ${GIT_EXECUTABLE} -C ${OCUDU} init -q COMMAND_ERROR_IS_FATAL ANY)
  foreach(codec_patch ${codec_patches})
    execute_process(COMMAND ${GIT_EXECUTABLE} -C ${OCUDU} apply --exclude=tests/* ${codec_patch}
                    COMMAND_ERROR_IS_FATAL ANY)
  endforeach()
  file(WRITE ${OCUDU}/patches.sha256 "${codec_digest}")
endif()

add_library(ocudu_ru_codec STATIC
  ${OCUDU}/lib/ofh/transmitter/ofh_uplane_fragment_size_calculator.cpp
  ${OCUDU}/lib/ofh/serdes/ofh_serdes_factories.cpp
  ${OCUDU}/lib/ofh/serdes/ofh_uplane_message_builder_impl.cpp
  ${OCUDU}/lib/ofh/serdes/ofh_uplane_message_builder_dynamic_compression_impl.cpp
  ${OCUDU}/lib/ofh/serdes/ofh_uplane_message_builder_static_compression_impl.cpp
  ${OCUDU}/lib/ofh/serdes/ofh_uplane_message_decoder_impl.cpp
  ${OCUDU}/lib/ofh/serdes/ofh_uplane_message_decoder_dynamic_compression_impl.cpp
  ${OCUDU}/lib/ofh/serdes/ofh_uplane_message_decoder_static_compression_impl.cpp
  ${OCUDU}/lib/ofh/serdes/ofh_cplane_message_builder_impl.cpp
  ${OCUDU}/lib/ofh/serdes/ofh_cplane_message_builder_dynamic_compression_impl.cpp
  ${OCUDU}/lib/ofh/serdes/ofh_cplane_message_builder_static_compression_impl.cpp
  ${OCUDU}/lib/ofh/ecpri/ecpri_factories.cpp
  ${OCUDU}/lib/ofh/ecpri/ecpri_packet_builder_impl.cpp
  ${OCUDU}/lib/ofh/ecpri/ecpri_packet_decoder_impl.cpp
  ${OCUDU}/lib/ofh/compression/iq_compression_bfp_impl.cpp
  ${OCUDU}/lib/ofh/compression/iq_compression_none_impl.cpp
  ${OCUDU}/lib/ofh/compression/packing_utils_generic.cpp
  ${OCUDU}/lib/ocuduvec/conversion.cpp
  ${OCUDU}/lib/ocudulog/backend_worker.cpp
  ${OCUDU}/lib/ocudulog/ocudulog.cpp
  ${OCUDU}/lib/ocudulog/ocudulog_c.cpp
  ${OCUDU}/lib/ocudulog/event_trace.cpp
  ${OCUDU}/lib/ocudulog/formatters/json_formatter.cpp
  ${OCUDU}/lib/ocudulog/formatters/text_formatter.cpp
  ${OCUDU}/external/fmt/src/format.cc
  ${OCUDU}/external/fmt/src/os.cc)
target_include_directories(ocudu_ru_codec PUBLIC
  ${OCUDU}/include ${OCUDU}/lib ${OCUDU}/external
  ${OCUDU}/external/fmt/include)
target_link_libraries(ocudu_ru_codec PUBLIC Threads::Threads)
link_libraries(ocudu_ru_codec)

add_executable(ru_daemon src/ru_daemon.cpp)
# Turns a `ru_daemon --record` capture into the fabric engine's test vectors.
add_executable(ofh_vectors src/ofh_vectors.cpp)
add_executable(ofh_trace src/ofh_trace.cpp)

enable_testing()
set(ORU_TEST_HARDWARE ${CMAKE_CURRENT_SOURCE_DIR}/test/oru_hardware.json)
# Compile the untouched pinned codecs under different class names as the
# independent oracle for the integer API extension and existing BF16 path.
file(MAKE_DIRECTORY ${CMAKE_CURRENT_BINARY_DIR}/reference-original)
foreach(codec bfp none)
foreach(extension h cpp)
  execute_process(COMMAND ${GIT_EXECUTABLE} -C ${OCUDU_ROOT}
    show ${OCUDU_PIN}:lib/ofh/compression/iq_compression_${codec}_impl.${extension}
    OUTPUT_FILE ${CMAKE_CURRENT_BINARY_DIR}/reference-original/iq_compression_${codec}_impl.${extension}
    COMMAND_ERROR_IS_FATAL ANY)
endforeach()
endforeach()
add_library(ocudu_codec_baseline OBJECT ${CMAKE_CURRENT_BINARY_DIR}/reference-original/iq_compression_bfp_impl.cpp
                                     ${CMAKE_CURRENT_BINARY_DIR}/reference-original/iq_compression_none_impl.cpp)
target_compile_definitions(ocudu_codec_baseline PRIVATE iq_compression_bfp_impl=pinned_iq_compression_bfp_impl
                                                    iq_compression_none_impl=pinned_iq_compression_none_impl
                                                    decode_bfp_exponent=pinned_decode_bfp_exponent)
target_include_directories(ocudu_codec_baseline PRIVATE ${OCUDU}/lib/ofh/compression)
target_link_libraries(ocudu_codec_baseline PRIVATE ocudu_ru_codec)
add_executable(ofh_conformance_test test/conformance_test.cpp $<TARGET_OBJECTS:ocudu_codec_baseline>)
target_include_directories(ofh_conformance_test PRIVATE ${CMAKE_CURRENT_BINARY_DIR} ${OCUDU}/lib/ofh/compression)
add_executable(ru_loopback_test test/loopback_test.cpp)
add_executable(raw_socket_test test/raw_socket_test.cpp)
add_executable(fabric_uplane_test test/fabric_uplane_test.cpp)
add_executable(rt_budget_test test/rt_budget_test.cpp)
add_executable(ul_interleave_test test/interleave_test.cpp)
add_executable(frame_trace_test test/frame_trace_test.cpp)
add_test(NAME ofh_conformance COMMAND ofh_conformance_test)
add_test(NAME ru_loopback
         COMMAND ru_loopback_test ${CMAKE_CURRENT_SOURCE_DIR}/ru_config.json
                 ${CMAKE_CURRENT_SOURCE_DIR}/ru_deployment.json
                 ${CMAKE_CURRENT_SOURCE_DIR}/test/activation.json ${ORU_TEST_HARDWARE})
add_test(NAME rt_budget COMMAND rt_budget_test)
add_test(NAME frame_trace COMMAND frame_trace_test
         ${CMAKE_CURRENT_SOURCE_DIR}/ru_config.json ${CMAKE_CURRENT_SOURCE_DIR}/ru_deployment.json
         ${CMAKE_CURRENT_SOURCE_DIR}/test/activation.json ${ORU_TEST_HARDWARE})
add_test(NAME ul_interleave COMMAND ul_interleave_test
         ${CMAKE_CURRENT_SOURCE_DIR}/ru_config.json ${CMAKE_CURRENT_SOURCE_DIR}/ru_deployment.json
         ${CMAKE_CURRENT_SOURCE_DIR}/test/activation.json ${ORU_TEST_HARDWARE})
add_test(NAME fabric_uplane
         COMMAND fabric_uplane_test ${CMAKE_CURRENT_SOURCE_DIR}/ru_config.json
                 ${CMAKE_CURRENT_SOURCE_DIR}/ru_deployment.json
                 ${CMAKE_CURRENT_SOURCE_DIR}/test/activation.json ${ORU_TEST_HARDWARE})
add_executable(fabric_mtu_test test/fabric_mtu_test.cpp)
add_test(NAME fabric_mtu COMMAND fabric_mtu_test
         ${CMAKE_CURRENT_SOURCE_DIR}/ru_deployment.json ${CMAKE_CURRENT_SOURCE_DIR}/test/activation.json ${ORU_TEST_HARDWARE}
         ${CMAKE_CURRENT_SOURCE_DIR}/ru_config.json ${CMAKE_CURRENT_SOURCE_DIR}/ru_config_40mhz.json
         ${CMAKE_CURRENT_SOURCE_DIR}/ru_config_100mhz.json)
add_executable(pl_cplane_config_test test/pl_cplane_config_test.cpp)
add_test(NAME pl_cplane_config COMMAND pl_cplane_config_test
         ${CMAKE_CURRENT_SOURCE_DIR}/ru_deployment.json ${CMAKE_CURRENT_SOURCE_DIR}/test/activation.json ${ORU_TEST_HARDWARE}
         ${CMAKE_CURRENT_SOURCE_DIR}/ru_config.json ${CMAKE_CURRENT_SOURCE_DIR}/ru_config_40mhz.json
         ${CMAKE_CURRENT_SOURCE_DIR}/ru_config_100mhz.json)
add_test(NAME ru_daemon_loopback
         COMMAND ru_daemon --loopback --config ${CMAKE_CURRENT_SOURCE_DIR}/ru_config.json
                 --deployment ${CMAKE_CURRENT_SOURCE_DIR}/ru_deployment.json
                 --activation ${CMAKE_CURRENT_SOURCE_DIR}/test/activation.json)
# The same native recipe is carried by the board release; it builds for the
# host it runs on, so a cross build of the daemon does not build it.
if(BUILD_MPLANE_STACK AND NOT CMAKE_CROSSCOMPILING)
  set(MPLANE_STACK ${CMAKE_BINARY_DIR}/mplane-stack)
  add_custom_target(ru_mplane_stack ALL
    COMMAND ${CMAKE_COMMAND} -E env CMAKE=${CMAKE_COMMAND}
            ${MPLANE_DIR}/build_stack.sh ${MPLANE_STACK}
    USES_TERMINAL)
  add_test(NAME ru_mplane_stack
    COMMAND ${CMAKE_COMMAND} -E env CMAKE=${CMAKE_COMMAND}
            ${MPLANE_DIR}/build_stack.sh ${MPLANE_STACK})
  set_tests_properties(ru_mplane_stack PROPERTIES FIXTURES_SETUP mplane_stack TIMEOUT 1800)
  add_test(NAME ru_mplane
           COMMAND unshare -rnm ${MPLANE_STACK}/venv/bin/python ${MPLANE_DIR}/test_mplane.py
                   $<TARGET_FILE:ru_daemon> $<TARGET_FILE:fabric_uplane_test>)
  add_test(NAME ru_mplane_conformance
           COMMAND unshare -rnm ${MPLANE_STACK}/venv/bin/python ${MPLANE_DIR}/conformance.py
                   --daemon $<TARGET_FILE:ru_daemon>
                   --output ${CMAKE_BINARY_DIR}/mplane-verdicts.jsonl)
  set_tests_properties(ru_mplane ru_mplane_conformance PROPERTIES FIXTURES_REQUIRED mplane_stack TIMEOUT 900)
endif()

add_executable(ul_mitigation_test test/ul_mitigation_test.cpp)
add_test(NAME ul_mitigation COMMAND ul_mitigation_test
         ${CMAKE_CURRENT_SOURCE_DIR}/ru_config.json ${CMAKE_CURRENT_SOURCE_DIR}/ru_deployment.json
         ${CMAKE_CURRENT_SOURCE_DIR}/test/activation.json ${ORU_TEST_HARDWARE})

add_executable(ul_keepalive_test test/ul_keepalive_test.cpp)
add_test(NAME ul_keepalive COMMAND ul_keepalive_test
         ${CMAKE_CURRENT_SOURCE_DIR}/ru_config.json ${CMAKE_CURRENT_SOURCE_DIR}/ru_deployment.json
         ${CMAKE_CURRENT_SOURCE_DIR}/test/activation.json ${ORU_TEST_HARDWARE})

add_executable(cplane_stall_test test/cplane_stall_test.cpp)
add_test(NAME cplane_stall COMMAND cplane_stall_test
         ${CMAKE_CURRENT_SOURCE_DIR}/ru_config.json ${CMAKE_CURRENT_SOURCE_DIR}/ru_deployment.json
         ${CMAKE_CURRENT_SOURCE_DIR}/test/activation.json ${ORU_TEST_HARDWARE} 2 8)

add_executable(service_io_test test/service_io_test.cpp)
add_test(NAME service_io COMMAND service_io_test)
add_test(NAME cplane_status_stress COMMAND cplane_stall_test
         ${CMAKE_CURRENT_SOURCE_DIR}/ru_config.json ${CMAKE_CURRENT_SOURCE_DIR}/ru_deployment.json
         ${CMAKE_CURRENT_SOURCE_DIR}/test/activation.json ${ORU_TEST_HARDWARE} 2 12 64)
set_tests_properties(service_io cplane_stall cplane_status_stress PROPERTIES TIMEOUT 30)

# Native NETCONF PM proof feeds this existing software radio path, no packet sockets.
add_executable(pm_loopback_radio test/pm_loopback_radio.cpp)
add_executable(pm_snapshot_test test/pm_snapshot_test.cpp)
add_test(NAME pm_snapshot COMMAND pm_snapshot_test
         ${CMAKE_CURRENT_SOURCE_DIR}/ru_config.json ${CMAKE_CURRENT_SOURCE_DIR}/ru_deployment.json
         ${CMAKE_CURRENT_SOURCE_DIR}/test/activation.json ${ORU_TEST_HARDWARE})
if(BUILD_MPLANE_STACK AND NOT CMAKE_CROSSCOMPILING)
  add_test(NAME pm_intervals COMMAND ${MPLANE_STACK}/venv/bin/python
           ${MPLANE_DIR}/test_performance.py)
  add_test(NAME pm_netconf_loopback COMMAND ${MPLANE_STACK}/venv/bin/python
           ${MPLANE_DIR}/test_pm_netconf.py
           --daemon $<TARGET_FILE:ru_daemon> --radio $<TARGET_FILE:pm_loopback_radio>)
  set_tests_properties(pm_intervals pm_netconf_loopback PROPERTIES FIXTURES_REQUIRED mplane_stack TIMEOUT 90)
endif()

add_executable(priority_tag_test test/priority_tag_test.cpp)
add_test(NAME priority_tag COMMAND priority_tag_test)

if(BUILD_MPLANE_STACK AND NOT CMAKE_CROSSCOMPILING)
  add_test(NAME supervision_netconf_loopback COMMAND ${MPLANE_STACK}/venv/bin/python
           ${MPLANE_DIR}/test_supervision_netconf.py
           --daemon $<TARGET_FILE:ru_daemon> --radio $<TARGET_FILE:pm_loopback_radio>)
  set_tests_properties(supervision_netconf_loopback PROPERTIES FIXTURES_REQUIRED mplane_stack TIMEOUT 180)
endif()

if(BUILD_MPLANE_STACK AND NOT CMAKE_CROSSCOMPILING)
  add_test(NAME fm_alarms COMMAND ${MPLANE_STACK}/venv/bin/python
           ${MPLANE_DIR}/test_fault_management.py)
  add_test(NAME fm_netconf_loopback COMMAND ${MPLANE_STACK}/venv/bin/python
           ${MPLANE_DIR}/test_fault_netconf.py
           --daemon $<TARGET_FILE:ru_daemon> --radio $<TARGET_FILE:pm_loopback_radio>)
  set_tests_properties(fm_alarms fm_netconf_loopback PROPERTIES FIXTURES_REQUIRED mplane_stack TIMEOUT 90)
endif()

add_executable(dynamic_formats_test test/dynamic_formats_test.cpp)
add_test(NAME dynamic_formats COMMAND dynamic_formats_test
         ${CMAKE_CURRENT_SOURCE_DIR}/ru_config.json ${CMAKE_CURRENT_SOURCE_DIR}/ru_deployment.json
         ${CMAKE_CURRENT_SOURCE_DIR}/test/activation.json ${ORU_TEST_HARDWARE})
if(BUILD_MPLANE_STACK AND NOT CMAKE_CROSSCOMPILING)
  add_test(NAME dynamic_formats_netconf COMMAND ${MPLANE_STACK}/venv/bin/python
           ${MPLANE_DIR}/test_dynamic_formats_netconf.py
           --daemon $<TARGET_FILE:ru_daemon> --radio $<TARGET_FILE:pm_loopback_radio> --probe $<TARGET_FILE:dynamic_formats_test>)
  set_tests_properties(dynamic_formats_netconf PROPERTIES FIXTURES_REQUIRED mplane_stack TIMEOUT 180)
endif()

if(BUILD_MPLANE_STACK AND NOT CMAKE_CROSSCOMPILING)
  add_test(NAME file_diagnostics COMMAND ${MPLANE_STACK}/venv/bin/python
           ${MPLANE_DIR}/test_files.py)
  add_test(NAME files_netconf_namespace COMMAND unshare -Urnm ${MPLANE_STACK}/venv/bin/python
           ${MPLANE_DIR}/test_files_netconf.py
           --daemon $<TARGET_FILE:ru_daemon> --radio $<TARGET_FILE:pm_loopback_radio>)
  add_test(NAME files_netconf_daemon COMMAND unshare -Urnm ${MPLANE_STACK}/venv/bin/python
           ${MPLANE_DIR}/test_files_netconf.py
           --daemon $<TARGET_FILE:ru_daemon> --radio $<TARGET_FILE:pm_loopback_radio> --real-daemon)
  set_tests_properties(file_diagnostics files_netconf_namespace files_netconf_daemon
                       PROPERTIES FIXTURES_REQUIRED mplane_stack TIMEOUT 180)
  set_tests_properties(files_netconf_daemon PROPERTIES LABELS requires_realtime)
endif()
