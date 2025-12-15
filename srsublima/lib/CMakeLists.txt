# SPDX-License-Identifier: Apache-2.0
# Copyright (C) 2013-2024 Synaptics Incorporated. All rights reserved.


set(name "synap_sr_sublima")


add_library(${name} STATIC src/sr_sublima.cpp)

# FIXME: double check why sr_sublima cannot find synapnb headers
target_include_directories(${name}
    PUBLIC ${CMAKE_CURRENT_SOURCE_DIR}/inc ${SYNAP_SYSROOT_INCLUDEDIR} ${CMAKE_CURRENT_SOURCE_DIR}/../../sublima/lib/inc
)

target_link_libraries(${name} PRIVATE synapnb nlohmann synap_sublima)

if(ANDROID)
    target_link_libraries(${name} PRIVATE log)
endif()

file(GLOB HEADERS inc/synap/*.hpp)
set_target_properties(${name} PROPERTIES PUBLIC_HEADER "${HEADERS}")
install(TARGETS ${name})

install(FILES ${HEADERS} DESTINATION include/synap)
