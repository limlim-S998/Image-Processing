#!/bin/bash
# Build script for compiling the C extension

set -e  # Exit on error

echo "Building parallel C extension..."

cd parallel

# Clean previous builds
if [ -f "parallel.so" ]; then
    echo "Removing old parallel.so..."
    rm parallel.so
fi

# Compile the C extension
echo "Compiling parallel.c..."
gcc -shared -fPIC -o parallel.so parallel.c -lm -O3

# Verify the build
if [ -f "parallel.so" ]; then
    echo "✓ Build successful! parallel.so created."
    ls -lh parallel.so
else
    echo "✗ Build failed! parallel.so not found."
    exit 1
fi

cd ..
echo "Build complete. You can now run: python image_processing.py <image_path>"
