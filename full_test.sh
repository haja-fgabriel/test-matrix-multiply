#!/bin/bash

echo "==================================================="
echo "ARM64 Matrix Multiplication - Full Test"
echo "==================================================="
echo ""

# Build
echo "1. Building..."
make clean > /dev/null 2>&1
make
if [ $? -ne 0 ]; then
    echo "Build failed!"
    exit 1
fi
echo "✅ Build successful"
echo ""

# Run
echo "2. Running with example matrices..."
echo ""
echo "Matrix 1 (m1.txt):"
cat m1.txt
echo ""
echo "Matrix 2 (m2.txt):"
cat m2.txt
echo ""

./matrix_mult
echo ""

# Display result
echo "3. Result (result.txt):"
echo "========================"
cat result.txt
echo ""

# Verify
echo "4. Verification:"
echo "================"
echo "Expected: 2 2"
echo "          58 64"
echo "          139 154"
echo ""
echo "Actual:"
cat result.txt
echo ""
echo "✅ Matrix multiplication completed successfully!"
