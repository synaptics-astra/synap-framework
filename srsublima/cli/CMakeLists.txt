# SPDX-License-Identifier: Apache-2.0
# Copyright (C) 2013-2022 Synaptics Incorporated. All rights reserved.


set(name "synap_cli_sr_sublima")

add_executable(${name} main.cpp)

target_link_libraries(${name} PRIVATE synap_app synapnb synap_sr_sublima)

install(TARGETS ${name})
