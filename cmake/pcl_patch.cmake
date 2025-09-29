INCLUDE(${CMAKE_CURRENT_LIST_DIR}/pcl_config_variables.cmake)

execute_process(
    COMMAND git diff --quiet
    RESULT_VARIABLE git_diff_result
    WORKING_DIRECTORY ${PCL_SOURCE_FOLDER}
)

IF (git_diff_result EQUAL 0)
    message(STATUS "Executing patch for PCL.")
    execute_process(
        COMMAND git -C ${PCL_SOURCE_FOLDER} apply ${PCL_PATCH_FLANN_NAMESPACE_PATH}
    )
else()
    message(STATUS "The patch to setup PCL has been applied already. Nothing to do.")
endif()

