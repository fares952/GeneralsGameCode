# MinGW-w64 32-bit (i686) Toolchain File
# Use with: cmake -DCMAKE_TOOLCHAIN_FILE=cmake/toolchains/mingw-w64-i686.cmake

set(CMAKE_SYSTEM_NAME Windows)
set(CMAKE_SYSTEM_PROCESSOR i686)

# Specify the cross compiler
set(CMAKE_C_COMPILER i686-w64-mingw32-gcc)
set(CMAKE_CXX_COMPILER i686-w64-mingw32-g++)
set(CMAKE_RC_COMPILER i686-w64-mingw32-windres)
set(CMAKE_AR i686-w64-mingw32-ar)
set(CMAKE_RANLIB i686-w64-mingw32-ranlib)
set(CMAKE_DLLTOOL i686-w64-mingw32-dlltool)

# Target environment
set(CMAKE_FIND_ROOT_PATH /usr/i686-w64-mingw32)

# Adjust the default behavior of the FIND_XXX() commands:
# search programs in the host environment
set(CMAKE_FIND_ROOT_PATH_MODE_PROGRAM NEVER)

# search headers and libraries in the target environment
set(CMAKE_FIND_ROOT_PATH_MODE_LIBRARY ONLY)
set(CMAKE_FIND_ROOT_PATH_MODE_INCLUDE ONLY)

# Force 32-bit pointer size
set(CMAKE_SIZEOF_VOID_P 4)

# Disable MFC-dependent tools (not compatible with MinGW-w64)
set(RTS_BUILD_CORE_TOOLS OFF CACHE BOOL "Disable MFC-dependent core tools for MinGW" FORCE)
set(RTS_BUILD_GENERALS_TOOLS OFF CACHE BOOL "Disable MFC-dependent Generals tools for MinGW" FORCE)
set(RTS_BUILD_ZEROHOUR_TOOLS OFF CACHE BOOL "Disable MFC-dependent Zero Hour tools for MinGW" FORCE)

# Release-only performance flags (Haswell / i5-4460). Deliberately no -ffast-math: LAN determinism.
set(RTS_RELEASE_FP_FLAGS "-O3 -DNDEBUG -march=haswell -mtune=haswell -fno-math-errno -fno-trapping-math -ffp-contract=off")
set(CMAKE_C_FLAGS_RELEASE_INIT "${RTS_RELEASE_FP_FLAGS}")
set(CMAKE_CXX_FLAGS_RELEASE_INIT "${RTS_RELEASE_FP_FLAGS}")

# Never produce a Debug/asserting build from this toolchain.
set(RTS_BUILD_OPTION_DEBUG OFF CACHE BOOL "No debug build for release distribution" FORCE)

# No debug logging, assert dialogs, stack tracing or debug cheats in the distributed exe
# (options defined in cmake/config-debug.cmake).
set(RTS_DEBUG_LOGGING   "OFF" CACHE STRING "Disable debug logging"        FORCE)
set(RTS_DEBUG_CRASHING  "OFF" CACHE STRING "Disable debug assert dialogs" FORCE)
set(RTS_DEBUG_STACKTRACE "OFF" CACHE STRING "Disable debug stacktracing"  FORCE)
set(RTS_DEBUG_CHEATS OFF CACHE BOOL "No debug cheats" FORCE)
set(RTS_DEBUG_INCLUDE_DEBUG_LOG_IN_CRC_LOG OFF CACHE BOOL "No debug log in CRC log" FORCE)
