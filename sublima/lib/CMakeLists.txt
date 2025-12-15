# SPDX-License-Identifier: Apache-2.0
# Copyright (C) 2013-2024 Synaptics Incorporated. All rights reserved.


set(name "synap_sublima")


add_library(${name} STATIC src/sublima.cpp)

target_link_libraries(${name} PRIVATE synapnb nlohmann)

if(ANDROID)
    target_link_libraries(${name} PRIVATE log)
endif()

file(GLOB HEADERS inc/synap/*.hpp)
set_target_properties(${name} PROPERTIES PUBLIC_HEADER "${HEADERS}")
target_include_directories(${name} PUBLIC inc)

install(TARGETS ${name})

install(FILES ${HEADERS} DESTINATION include/synap)
