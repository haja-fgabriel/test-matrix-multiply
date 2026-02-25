#!/bin/bash

echo "=== Testing minimal printf ==="
clang -o test_minimal test_minimal.s
./test_minimal
echo ""

echo "=== Testing malloc/free ==="
clang -o test_malloc test_malloc.s
./test_malloc
echo ""

echo "=== Testing C version ==="
clang -o matrix_mult_c matrix_mult.c
./matrix_mult_c
echo ""

echo "=== Testing assembly version ==="
clang -o matrix_mult matrix_mult.s
./matrix_mult
echo ""

echo "=== Result ==="
cat result.txt
