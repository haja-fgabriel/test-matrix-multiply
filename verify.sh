#!/bin/bash

echo "ARM64 Matrix Multiplication - Compilation Verification"
echo "======================================================"
echo ""

# Check OS
if [[ "$OSTYPE" != "darwin"* ]]; then
    echo "❌ Error: This program requires macOS"
    exit 1
fi

echo "✅ macOS detected"

# Check for clang
if ! command -v clang &> /dev/null; then
    echo "❌ Error: clang not found"
    echo "   Install with: xcode-select --install"
    exit 1
fi

echo "✅ clang compiler found"

# Check for required files
if [ ! -f matrix_mult.s ]; then
    echo "❌ Error: matrix_mult.s not found"
    exit 1
fi

echo "✅ matrix_mult.s found"

if [ ! -f m1.txt ]; then
    echo "❌ Error: m1.txt not found"
    exit 1
fi

echo "✅ m1.txt found"

if [ ! -f m2.txt ]; then
    echo "❌ Error: m2.txt not found"
    exit 1
fi

echo "✅ m2.txt found"

echo ""
echo "Checking for compilation errors..."
echo ""

# Try to compile
if clang -o matrix_mult matrix_mult.s 2>&1 | grep -q "error:"; then
    echo "❌ Compilation failed!"
    echo ""
    clang -o matrix_mult matrix_mult.s
    exit 1
fi

echo "✅ Compilation successful!"
echo ""

# Check if executable was created
if [ ! -f matrix_mult ]; then
    echo "❌ Error: matrix_mult executable not created"
    exit 1
fi

echo "✅ Executable created"
echo ""
echo "Ready to run!"
echo ""
echo "Next step: ./matrix_mult"
