# Compiling XMRig

## Linux

### 1. Install Dependencies

**Ubuntu/Debian:**
```bash
sudo apt-get update
sudo apt-get install git build-essential cmake libuv1-dev libssl-dev libhwloc-dev
```

**Arch Linux:**
```bash
sudo pacman -S git base-devel cmake libuv openssl hwloc
```

**Fedora:**
```bash
sudo dnf install git make automake gcc gcc-c++ kernel-devel cmake libuv-devel openssl-devel hwloc-devel
```

### 2. Build

```bash
mkdir build
cd build
cmake ..
make -j$(nproc)
```

The executable will be located in the `build` directory.

## Windows

### 1. Install Dependencies

The easiest way to compile on Windows is using MSYS2.

1.  Download and install [MSYS2](https://www.msys2.org/).
2.  Open the `MSYS2 MinGW 64-bit` terminal.
3.  Update packages:
    ```bash
    pacman -Syu
    ```
4.  Install dependencies:
    ```bash
    pacman -S mingw-w64-x86_64-gcc mingw-w64-x86_64-cmake mingw-w64-x86_64-libuv mingw-w64-x86_64-openssl mingw-w64-x86_64-hwloc git make
    ```

### 2. Build

In the MSYS2 terminal:

```bash
mkdir build
cd build
cmake .. -G "Unix Makefiles"
make -j$(nproc)
```

The executable `xmrig.exe` will be in the `build` directory.
