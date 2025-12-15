# SPDX-License-Identifier: Apache-2.0
# Copyright (C) 2013-2020 Synaptics Incorporated. All rights reserved.


set(name synap_base)

file(GLOB SOURCES src/*.cpp)

add_library(${name} ${SOURCES})

target_link_libraries(${name}
    PUBLIC synap_utils
    PUBLIC nlohmann
    )

target_include_directories(${name} PUBLIC inc)

file(GLOB HEADERS inc/synap/*.hpp)
set_target_properties(${name} PROPERTIES PUBLIC_HEADER "${HEADERS}")
install(TARGETS ${name})
