# Initial cache for the iPad build: cmake -C ipad/cmake/ipad-arm64.cmake -S . -B build-ipad -G Ninja
# Device builds only (arm64, iphoneos). Loaded before project(), so the root CMakeLists.txt's macOS default for
# CMAKE_OSX_DEPLOYMENT_TARGET (a CACHE set) does not replace the value given here.

set(CMAKE_SYSTEM_NAME "iOS" CACHE STRING "Target system")
set(CMAKE_OSX_SYSROOT "iphoneos" CACHE STRING "Device SDK")
set(CMAKE_OSX_ARCHITECTURES "arm64" CACHE STRING "M1 iPad Pro")
set(CMAKE_OSX_DEPLOYMENT_TARGET "16.0" CACHE STRING "Minimum iPadOS version")
set(CMAKE_BUILD_TYPE "Release" CACHE STRING "Build type")

# The desktop test and developer executables cannot run on a device
set(LYNX_BUILD_TESTS OFF CACHE BOOL "Desktop test executables")
set(LYNX_BUILD_TOOLS OFF CACHE BOOL "Desktop developer tools")
set(LYNX_BUILD_PLUGINS OFF CACHE BOOL "LYNX's own desktop plugin pack")

# The downloader installs and starts a separate program, which iPadOS does not allow. Upstream's own switch.
set(LYNX_DOWNLOADER OFF CACHE BOOL "Third-party downloader")

# LTO adds a long single-threaded link; ON for release candidates only (Phase 47)
set(LYNX_LTO OFF CACHE BOOL "Link-time optimisation")
