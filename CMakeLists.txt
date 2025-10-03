cmake_minimum_required(VERSION 3.14)

project(pointCloudToMesh)

set(CMAKE_CXX_STANDARD 17)

set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${CMAKE_SOURCE_DIR}/bin)
set(CMAKE_LIBRARY_OUTPUT_DIRECTORY ${CMAKE_SOURCE_DIR}/bin)
set(CMAKE_ARCHIVE_OUTPUT_DIRECTORY ${CMAKE_SOURCE_DIR}/lib)

# For VS and XCode
foreach(config Debug Release RelWithDebInfo MinSizeRel)
  string(TOUPPER "${config}" CONFIG)
  set(CMAKE_RUNTIME_OUTPUT_DIRECTORY_${CONFIG} "${CMAKE_RUNTIME_OUTPUT_DIRECTORY}")
endforeach()


include(${CMAKE_SOURCE_DIR}/cmake/pcl_config_variables.cmake)

#Path where PCL libs and headers are going to be installed
set(PCL_INSTALLATION_FOLDER ${CMAKE_BINARY_DIR}/pcl-install)

####### EXTERNAL PROJECT DISPLAY INFO
message (STATUS "PCL REPOSITORY: ${PCL_REPO}")
message (STATUS "PCL VERSION: ${PCL_VERSION}")
message (STATUS "PCL Build Config: ${PCL_BUILD_CONFIG}")
message (STATUS "PCL Targets: ${PCL_TARGETS}")
message (STATUS "PCL Prefix Folder: ${PCL_PREFIX_FOLDER}")
message (STATUS "PCL Source Folder: ${PCL_SOURCE_FOLDER}")
message (STATUS "PCL Build Folder: ${PCL_BUILD_FOLDER}")
message (STATUS "PCL Install Folder: ${PCL_INSTALLATION_FOLDER}")
message (STATUS "PCL Patch file: ${PCL_PATCH_FLANN_NAMESPACE_PATH}")
###########################################


##########################
# PCL
##########################
include(ExternalProject)
ExternalProject_Add(
    pcl
    GIT_REPOSITORY ${PCL_REPO}
    GIT_TAG ${PCL_VERSION}
    GIT_SHALLOW TRUE
    SOURCE_DIR ${PCL_SOURCE_FOLDER}
    BINARY_DIR ${PCL_BUILD_FOLDER}
    PREFIX ${PCL_PREFIX_FOLDER}
    PATCH_COMMAND ${CMAKE_COMMAND} -P ${CMAKE_SOURCE_DIR}/cmake/pcl_patch.cmake
    BUILD_COMMAND ${CMAKE_COMMAND} -DCMAKE_STATIC_LIBRARY_SUFFIX=${CMAKE_STATIC_LIBRARY_SUFFIX} -P ${CMAKE_SOURCE_DIR}/cmake/pcl_build.cmake
    INSTALL_COMMAND ${CMAKE_COMMAND} -DPCL_BUILD_FOLDER=${PCL_BUILD_FOLDER} -DPCL_INSTALLATION_FOLDER=${PCL_INSTALLATION_FOLDER} -DEXECUTABLES_FOLDER=${CMAKE_RUNTIME_OUTPUT_DIRECTORY} -DCMAKE_STATIC_LIBRARY_SUFFIX=${CMAKE_STATIC_LIBRARY_SUFFIX} -DCMAKE_SHARED_LIBRARY_SUFFIX=${CMAKE_SHARED_LIBRARY_SUFFIX} -P ${CMAKE_SOURCE_DIR}/cmake/pcl_install.cmake 
    CMAKE_ARGS
        -DCMAKE_INSTALL_PREFIX=${PCL_INSTALLATION_FOLDER}
        -DCMAKE_PREFIX_PATH=${CMAKE_BINARY_DIR}
        -DCMAKE_BUILD_TYPE=${PCL_BUILD_CONFIG}
)

##########################
# Argument Parser
##########################
add_library(
    argument_parser
    ${PROJECT_SOURCE_DIR}/src/argument_parser/argument_parser.cpp
)

target_include_directories(
    argument_parser PUBLIC 
    ${PROJECT_SOURCE_DIR}/include/argument_parser)

##########################
# Point Cloud to Mesh
##########################
add_executable(pointCloudToMesh src/main.cpp )

target_include_directories(pointCloudToMesh PUBLIC
    ${PROJECT_SOURCE_DIR}/include
)

target_include_directories(pointCloudToMesh PRIVATE ${PCL_INSTALLATION_FOLDER}/include)
target_link_directories(pointCloudToMesh PRIVATE 
    ${PCL_INSTALLATION_FOLDER}/lib
)
target_link_libraries(pointCloudToMesh PRIVATE ${PCL_TARGETS} argument_parser)
add_dependencies(pointCloudToMesh pcl argument_parser)

