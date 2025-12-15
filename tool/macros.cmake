# ------------------------------------------------------
# Macro: require_or_return
# Usage: require_or_return(<expected_arch>)
#
# Builds target_arch = "<systemname>_<processor>" in lowercase,
# compares against expected_arch, and returns if mismatch.
# ------------------------------------------------------
macro(require_or_return expected_arch)
    # Conjugate system name and processor
    set(target_arch "${CMAKE_SYSTEM_NAME}_${CMAKE_SYSTEM_PROCESSOR}")

    # Force lowercase
    string(TOLOWER "${target_arch}" target_arch)

    # Diagnostics
    message(STATUS "Computed target_arch = ${target_arch}")

    # Check against expected
    if(NOT target_arch STREQUAL "${expected_arch}")
        message(WARNING "Target arch '${target_arch}' does not match required '${expected_arch}'. Skipping...")
        return()
    endif()
endmacro()

# Add include directories for a target
function(bsp_include_directory TARGET_NAME)
    if(NOT TARGET ${TARGET_NAME})
        message(FATAL_ERROR "bsp_include_directory: Target '${TARGET_NAME}' does not exist")
    endif()

    target_include_directories(${TARGET_NAME}
        PRIVATE
            ${BSP_ROOT}/include
    )
endfunction()

# Add link directories for a target
function(bsp_link_directory TARGET_NAME)
    if(NOT TARGET ${TARGET_NAME})
        message(FATAL_ERROR "bsp_link_directory: Target '${TARGET_NAME}' does not exist")
    endif()

    target_link_directories(${TARGET_NAME}
        PRIVATE
            ${BSP_ROOT}/lib
    )
endfunction()
