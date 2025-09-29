# 📦 PointCloudToMesh

**PointCloudToMesh** is a C++ project that uses the [Point Cloud Library (PCL)](https://pointclouds.org/) to process 3D point clouds and generate polygonal meshes.  
The goal is to explore and utilize various features of PCL, with the core functionality being the transformation of point clouds into mesh representations.

> ⚠️ **Work in Progress**  
This project is under active development. Expect breaking changes and incomplete features.

---

## 🚀 Features

- Load 3D point cloud files (e.g. `.pcd`, `.ply`)
- Apply surface reconstruction algorithms
- Export generated mesh to common formats
- Modular design for experimenting with different mesh algorithms

---

## 🔧 Installation & Build

This project uses [Conan 2.x](https://docs.conan.io/2/) as its package manager and requires **CMake** for building.

### Prerequisites

- [Conan 2.x](https://docs.conan.io/2/installation.html)
- [CMake](https://cmake.org/download/)
- A C++17 compatible compiler

### Build Steps

```bash
# Clone the repository
git clone https://github.com/your-username/PointCloudToMesh.git
cd PointCloudToMesh

# Install dependencies with Conan
conan install . -of build -b missing

# Configure the project using CMake
cmake --preset conan-default

# Build the project
cmake --build --preset conan-release
```

> 💡 If you're using custom Conan profiles, add `--profile <your-profile>` to the `conan install` command.

---

## 🧪 Usage

Usage examples and CLI documentation will be added soon.  
Expected behavior:

```bash
# Example (to be implemented)
./PointCloudToMesh input.pcd output.obj
```

---

## 📄 License

This project is licensed under the **MIT License**.

You are free to use, modify, and distribute this software, provided that:

- The original license and copyright notice are included.
- You acknowledge the use of external libraries, such as PCL.

See the [LICENSE](./LICENSE) file for full license details.

> 📌 **Note:** This project uses the [Point Cloud Library (PCL)](https://pointclouds.org/), which is licensed under the [BSD 3-Clause License](https://opensource.org/licenses/BSD-3-Clause). You must also comply with its terms when distributing your software.

---

## 📌 TODO

- [ ] Add CLI interface
- [ ] Support more reconstruction algorithms
- [ ] Add sample point clouds
- [ ] Improve documentation and usage examples
