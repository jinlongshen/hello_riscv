set(ENV{ESW_REPO} "/opt/Xilinx/2025.2/data/embeddedsw")
set(ENV{PATH} "/opt/Xilinx/2025.2/Vitis/gnu/riscv/lin/bin:$ENV{PATH}")
set(BSP_INSTALL "/opt/microblaze_riscv")

include("${CMAKE_CURRENT_LIST_DIR}/find_toolchain.cmake")
find_toolchain(${BSP_INSTALL} TOOLCHAIN_FILE)
include(${TOOLCHAIN_FILE})
include("${CMAKE_CURRENT_LIST_DIR}/macros.cmake")

# Prevent CMake from trying to run test executables
set(CMAKE_TRY_COMPILE_TARGET_TYPE STATIC_LIBRARY)

get_filename_component(BSP_ROOT "${TOOLCHAIN_FILE}" DIRECTORY)
message(STATUS "BSP_ROOT = ${BSP_ROOT}")

include("${CMAKE_CURRENT_LIST_DIR}/riscv-settings.cmake")
