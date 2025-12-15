# SPDX-License-Identifier: Apache-2.0
# Copyright (C) 2013-2022 Synaptics Incorporated. All rights reserved.


set(name "synap_cli_sublima")

add_executable(${name} main.cpp)

target_link_libraries(${name} PRIVATE synap_sublima synap_app synapnb)

install(TARGETS ${name})
