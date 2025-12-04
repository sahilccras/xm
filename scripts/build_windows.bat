@echo off
setlocal

echo This script is intended to be run in a MSYS2 MinGW 64-bit environment.

where pacman >nul 2>nul
if %errorlevel% equ 0 (
    echo Pacman detected. Installing/Updating dependencies...
    pacman -Syu --noconfirm
    pacman -S --needed --noconfirm mingw-w64-x86_64-gcc mingw-w64-x86_64-cmake mingw-w64-x86_64-libuv mingw-w64-x86_64-openssl mingw-w64-x86_64-hwloc git make
) else (
    echo Pacman not found. Assuming dependencies are manually installed or this is not MSYS2.
    echo If the build fails, please ensure you have cmake, gcc, libuv, openssl, and hwloc installed.
)

where cmake >nul 2>nul
if %errorlevel% neq 0 (
    echo CMake not found. Please install CMake and add it to your PATH.
    exit /b 1
)

if not exist build (
    mkdir build
)

cd build
cmake .. -G "Unix Makefiles"
if %errorlevel% neq 0 (
    echo CMake configuration failed with Unix Makefiles. Trying MinGW Makefiles...
    cmake .. -G "MinGW Makefiles"
)

if %errorlevel% neq 0 (
    echo CMake configuration failed.
    exit /b 1
)

make -j%NUMBER_OF_PROCESSORS%
if %errorlevel% neq 0 (
    echo Make failed. Trying mingw32-make...
    mingw32-make -j%NUMBER_OF_PROCESSORS%
)

if %errorlevel% neq 0 (
    echo Build failed.
    exit /b 1
)

echo Build complete. Executable is located in the 'build' directory.
endlocal
