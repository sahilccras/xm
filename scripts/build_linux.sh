#!/bin/bash

# Function to detect the Linux distribution
detect_distro() {
    if [ -f /etc/os-release ]; then
        . /etc/os-release
        DISTRO=$ID
    else
        echo "Cannot detect Linux distribution."
        exit 1
    fi
}

# Function to install dependencies
install_dependencies() {
    echo "Installing dependencies for $DISTRO..."
    case $DISTRO in
        ubuntu|debian)
            sudo apt-get update
            sudo apt-get install -y git build-essential cmake libuv1-dev libssl-dev libhwloc-dev
            ;;
        arch)
            sudo pacman -Syu --noconfirm git base-devel cmake libuv openssl hwloc
            ;;
        fedora)
            sudo dnf install -y git make automake gcc gcc-c++ kernel-devel cmake libuv-devel openssl-devel hwloc-devel
            ;;
        *)
            echo "Unsupported distribution: $DISTRO"
            echo "Please install dependencies manually: git, build-essential, cmake, libuv, openssl, hwloc"
            exit 1
            ;;
    esac
}

# Main script
detect_distro
install_dependencies

echo "Building XMRig..."

# Create build directory
if [ -d "build" ]; then
    rm -rf build
fi
mkdir build
cd build

# Configure and build
cmake ..
make -j$(nproc)

echo "Build complete. Executable is located in the 'build' directory."
