from conan import ConanFile

class PointCloudInjestConan(ConanFile):
    name = "PointCloudInjest"
    version = "0.0.1"
    settings = "os", "compiler", "build_type", "arch"
    generators = "CMakeDeps", "CMakeToolchain"
    requires = (
        "boost/1.88.0",
        "flann/1.9.1",
        "eigen/3.3.9"
    )

    default_options = {
        "boost*:without_fiber":True,
        "boost*:without_stacktrace":True,
        "boost/1.88.0:header_only": False,
        "boost/1.88.0:without_filesystem": False,
        "boost/1.88.0:without_system": False,
        "boost/1.88.0:without_date_time": False,
        "boost/1.88.0:without_iostreams": False,
        "boost/1.88.0:without_serialization": False,
    }
