# SPDX-License-Identifier: Apache-2.0
# Copyright (C) 2013-2020 Synaptics Incorporated. All rights reserved.


if(NOT EXISTS ${ONNXRT_DIR}/CMakeLists.txt)
    message(FATAL_ERROR "Cannot find ${ONNXRT_DIR}/CMakeLists.txt")
endif()


if(BUILD_ONNXRT_STATIC_LIB)
    list(APPEND onnxrt_args -Donnxruntime_BUILD_SHARED_LIB=OFF)
else()
    list(APPEND onnxrt_args -Donnxruntime_BUILD_SHARED_LIB=ON)
endif()

if(BUILD_ONNXRT_XNNPACK)
    list(APPEND onnxrt_args -Donnxruntime_USE_XNNPACK:STRING=ON -Donnxruntime_ENABLE_CPUINFO:STRING=ON)
else()
    list(APPEND onnxrt_args -Donnxruntime_USE_XNNPACK:STRING=OFF -Donnxruntime_ENABLE_CPUINFO:STRING=OFF)
endif()

list(APPEND onnxrt_args
    -Donnxruntime_USE_FULL_PROTOBUF:STRING=ON
    -Donnxruntime_ENABLE_LTO:STRING=ON
    -Donnxruntime_GENERATE_TEST_REPORTS:STRING=OFF
    -Donnxruntime_BUILD_UNIT_TESTS:STRING=OFF
    -DBUILD_PKGCONFIG_FILES:STRING=OFF
    -Donnxruntime_USE_NNAPI_BUILTIN:STRING=${BUILD_ONNXRT_NNAPI}
    # -Donnxruntime_ENABLE_MEMORY_PROFILE=ON
    # -DOnnxruntime_GCOV_COVERAGE=ON
    #-DPython_EXECUTABLE:FILEPATH=/usr/bin/python3
    #-DPYTHON_EXECUTABLE:FILEPATH=/usr/bin/python3
    )

set(ONNXRT_BUILD_DIR ${CMAKE_BINARY_DIR}/onnxrt-${TARGET_NAME}-prefix/src/onnxrt-${TARGET_NAME}-build)
