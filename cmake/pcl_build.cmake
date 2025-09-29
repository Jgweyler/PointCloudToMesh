include(${CMAKE_CURRENT_LIST_DIR}/pcl_config_variables.cmake)

set (MISSING_TARGETS "")

function(check_missing_pcl_targets targets)
    set (pcl_out_products)
    foreach(pcl_target IN LISTS ARGV)
        set (out_lib ${PCL_BUILD_FOLDER}/bin/${CMAKE_SHARED_LIBRARY_PREFIX}${pcl_target}${CMAKE_STATIC_LIBRARY_SUFFIX})
        if (NOT EXISTS ${out_lib})
            list(
                APPEND
                pcl_out_products
                ${pcl_target}
            )
        endif()
    endforeach()
    set(MISSING_TARGETS "${pcl_out_products}" PARENT_SCOPE)
endfunction()

check_missing_pcl_targets(${PCL_TARGETS})

if(MISSING_TARGETS)
    STRING(REPLACE ";" " " missing_targets_formatted "${MISSING_TARGETS}")
    MESSAGE(STATUS "There are missing targets: ${missing_targets_formatted}")

    execute_process(
        COMMAND ${CMAKE_COMMAND} --build ${PCL_BUILD_FOLDER} --config ${PCL_BUILD_CONFIG} --target ${MISSING_TARGETS}
    )
else()
    message(STATUS "All requested targets have been built already. Nothing to do.")
endif()