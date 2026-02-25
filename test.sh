#!/bin/bash

echo "ARM64 Matrix Multiplication Program - Build and Test"
echo "===================================================="
echo ""

# Check if we're on macOS
if [[ "$OSTYPE" != "darwin"* ]]; then
    echo "Error: This program is designed for macOS (ARM64)"
    exit 1
fi

# Build the program
echo "1. Building the program..."
make clean > /dev/null 2>&1
make

if [ $? -ne 0 ]; then
    echo "Build failed!"
    exit 1
fi

echo "Build successful!"
echo ""

# Run the program
echo "2. Running the program..."
./matrix_mult

if [ $? -ne 0 ]; then
    echo "Program failed!"
    exit 1
fi

echo ""
echo "3. Result:"
echo "========="

if [ -f result.txt ]; then
    cat result.txt
    echo ""
    echo "Success! Results written to result.txt"
else
    echo "Error: result.txt not found!"
    exit 1
fi
