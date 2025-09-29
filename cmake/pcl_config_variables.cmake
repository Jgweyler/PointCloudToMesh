# Point Cloud Library repo.
set(PCL_REPO "https://github.com/PointCloudLibrary/pcl.git")
# Point Cloud Library version to use.
set(PCL_VERSION "pcl-1.15.1")
set(PCL_BUILD_CONFIG Release)
set(PCL_PATCH_FLANN_NAMESPACE_PATH ${CMAKE_CURRENT_LIST_DIR}/../patches/flann_namespace.patch)
#Prefix path of PCL (Where External Project is going to create its structure)
set (PCL_PREFIX_FOLDER ${CMAKE_CURRENT_LIST_DIR}/../externals/pcl)
#Path to the PCL's source code
set(PCL_SOURCE_FOLDER ${PCL_PREFIX_FOLDER}/src/pcl)
set(PCL_BUILD_FOLDER ${PCL_PREFIX_FOLDER}/src/pcl-build)

set(PCL_TARGETS pcl_common pcl_io pcl_filters)
