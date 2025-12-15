cmake_minimum_required(VERSION 3.16)

project(hello_riscv LANGUAGES C CXX ASM)

add_subdirectory(source)

# ------------------------------------------------------
# Diagnostics
# ------------------------------------------------------
message(STATUS "Top-level project: ${PROJECT_NAME}")
message(STATUS "Toolchain file   : ${CMAKE_TOOLCHAIN_FILE}")
message(STATUS "Source dir       : ${CMAKE_SOURCE_DIR}/source")

