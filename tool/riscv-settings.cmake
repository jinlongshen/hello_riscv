add_compile_options(-U__clang__)
add_compile_options(
    -I/opt/Xilinx/2025.2/Vitis/gnu/riscv/lin/riscv32_xilinx-elf/usr/include
    -I/opt/Xilinx/2025.2/gnu/riscv/lin/X86_64-oesdk-linux/usr/lib/riscv32-xilinx-elf/gcc/riscv32-xilinx/13.4.0/include
    -I/opt/Xilinx/2025.2/gnu/riscv/lin/X86_64-oesdk-linux/usr/lib/riscv32-xilinx-elf/gcc/riscv32-xilinx/13.4.0/include-fixed
)

# -------------------------------
# Debug profile
# -------------------------------
set(CMAKE_C_FLAGS_DEBUG
    "-O0 -g3 -ffunction-sections -fdata-sections -fno-exceptions -fno-rtti")
set(CMAKE_CXX_FLAGS_DEBUG
    "-O0 -g3 -ffunction-sections -fdata-sections -fno-exceptions -fno-rtti")
set(CMAKE_ASM_FLAGS_DEBUG
    "-O0 -g3 -ffunction-sections -fdata-sections")

# -------------------------------
# Release profile
# -------------------------------
set(CMAKE_C_FLAGS_RELEASE
    "-Os -ffunction-sections -fdata-sections -fno-exceptions -fno-rtti")
set(CMAKE_CXX_FLAGS_RELEASE
    "-Os -ffunction-sections -fdata-sections -fno-exceptions -fno-rtti")
set(CMAKE_ASM_FLAGS_RELEASE
    "-Os -ffunction-sections -fdata-sections")

if(NOT CMAKE_BUILD_TYPE AND NOT CMAKE_CONFIGURATION_TYPES)
    set(CMAKE_BUILD_TYPE "Debug" CACHE STRING "Choose the type of build.")
    set_property(CACHE CMAKE_BUILD_TYPE PROPERTY STRINGS "Debug;Release;MinSizeRel;RelWithDebInfo")
endif()

message(STATUS "Build type = ${CMAKE_BUILD_TYPE}")
