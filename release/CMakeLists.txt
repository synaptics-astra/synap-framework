# SPDX-License-Identifier: Apache-2.0
# Copyright (C) 2013-2022 Synaptics Incorporated. All rights reserved.


# vssdk 32bit armv7a compilation

cmake_minimum_required(VERSION 3.10 FATAL_ERROR)

set(FRAMEWORK_DIR ${VSSDK_DIR}/synap/framework)
set(SYNAP_DEVICE_DIR ${VSSDK_DIR}/synap/vsi_npu_driver/lib/synap_device)

list(APPEND CMAKE_MODULE_PATH ${FRAMEWORK_DIR}/cmake/modules)
include(BuildType)
find_package(VSSDK REQUIRED)

set(CMAKE_POSITION_INDEPENDENT_CODE ON)
set(ANDROID_PLATFORM android-31)
set(ANDROID_ABI armeabi-v7a)
set(CMAKE_TOOLCHAIN_FILE ${VSSDK_DIR}/toolchain/clang/linux-x86/ndk/build/cmake/android.toolchain.cmake)

project(synap_samples)

set(CMAKE_INSTALL_PREFIX ${CMAKE_BINARY_DIR}/install CACHE PATH "Install directory" FORCE)

set(CMAKE_INSTALL_LIBDIR lib/${TARGET})
set(CMAKE_INSTALL_BINDIR bin/${TARGET})
set(CMAKE_INSTALL_INCLUDEDIR include)

option(ENABLE_EBGRUNTIME "Enable EBGRUNTIME compilation and associated SyNAP support" ON)

message("CMAKE BUILD TYPE:\t${CMAKE_BUILD_TYPE}")
message("CMAKE INSTALL DIR:\t${CMAKE_INSTALL_PREFIX}")

# Sample SyNAP libraries
add_subdirectory(${SYNAP_DEVICE_DIR} ${CMAKE_BINARY_DIR}/synap_device)
add_subdirectory(${FRAMEWORK_DIR}/lib/stb ${CMAKE_BINARY_DIR}/lib/stb)
add_subdirectory(${FRAMEWORK_DIR}/lib/synap_utils ${CMAKE_BINARY_DIR}/lib/synap_utils)
add_subdirectory(${FRAMEWORK_DIR}/lib/miniz ${CMAKE_BINARY_DIR}/lib/miniz)
add_subdirectory(${FRAMEWORK_DIR}/lib/synapnb ${CMAKE_BINARY_DIR}/lib/synapnb)
add_subdirectory(${FRAMEWORK_DIR}/lib/synap_app ${CMAKE_BINARY_DIR}/lib/synap_app)
add_subdirectory(${FRAMEWORK_DIR}/lib/synap_img ${CMAKE_BINARY_DIR}/lib/synap_img)
add_subdirectory(${FRAMEWORK_DIR}/lib/synap_preprocess ${CMAKE_BINARY_DIR}/lib/synap_preprocess)
add_subdirectory(${FRAMEWORK_DIR}/lib/synap_postprocess ${CMAKE_BINARY_DIR}/lib/synap_postprocess)
add_subdirectory(${FRAMEWORK_DIR}/lib/synap_base ${CMAKE_BINARY_DIR}/lib/synap_base)
add_subdirectory(${FRAMEWORK_DIR}/lib/nlohmann ${CMAKE_BINARY_DIR}/lib/nlohmann)


# Sample SyNAP applications
add_subdirectory(${FRAMEWORK_DIR}/app/synap_cli ${CMAKE_BINARY_DIR}/app/synap_cli)
add_subdirectory(${FRAMEWORK_DIR}/app/synap_cli_ic ${CMAKE_BINARY_DIR}/app/synap_cli_ic)
add_subdirectory(${FRAMEWORK_DIR}/app/synap_cli_od ${CMAKE_BINARY_DIR}/app/synap_cli_od)
