project(hello C CXX ASM)

set(SOURCES
    hello.cpp
)
    
add_executable(${PROJECT_NAME} ${SOURCES})
set_target_properties(${PROJECT_NAME} PROPERTIES
    SUFFIX ".elf"
)


bsp_include_directory(${PROJECT_NAME})
bsp_link_directory(${PROJECT_NAME})
set(LINKER_SCRIPT "${CMAKE_SOURCE_DIR}/linkscripts/lscript_mb_riscv.ld")

target_link_options(${PROJECT_NAME} PRIVATE
    -Wl,--no-relax
    -Wl,--gc-sections
    -Wl,-Map=${PROJECT_NAME}.map
    -Wl,-T,${LINKER_SCRIPT}
    -Wl,--whole-archive
        -lxilstandalone
        -lxiltimer
        -lxil
    -Wl,--no-whole-archive
    -lgcc
    -lc
)


