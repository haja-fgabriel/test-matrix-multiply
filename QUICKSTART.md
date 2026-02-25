# Quick Start Guide

## Prerequisites
- macOS with Apple Silicon (ARM64)
- Xcode Command Line Tools (or clang installed)

## Quick Setup

1. **Navigate to the directory**
   ```bash
   cd /Users/fhaja/workspace/test-vibe-code-machine-code
   ```

2. **Build the program**
   ```bash
   make
   ```

3. **Run the program**
   ```bash
   ./matrix_mult
   ```

4. **View the result**
   ```bash
   cat result.txt
   ```

## Example Execution

```bash
$ make
clang -o matrix_mult matrix_mult.s

$ ./matrix_mult
Matrix multiplication completed successfully!

$ cat result.txt
2 2
58 64
139 154
```

## Testing with Custom Matrices

To use your own matrices:

1. **Edit m1.txt** with your first matrix (format: N M, then N lines of M numbers)
   ```bash
   nano m1.txt
   ```

2. **Edit m2.txt** with your second matrix
   ```bash
   nano m2.txt
   ```

3. **Run the program**
   ```bash
   ./matrix_mult
   ```

4. **Check the result**
   ```bash
   cat result.txt
   ```

## Example: 3×3 × 3×3 = 3×3

**m1.txt:**
```
3 3
1 2 3
4 5 6
7 8 9
```

**m2.txt:**
```
3 3
9 8 7
6 5 4
3 2 1
```

**After running `./matrix_mult`, result.txt will contain:**
```
3 3
30 24 18
84 69 54
138 114 90
```

## File Structure

```
matrix_mult.s        - ARM64 assembly source
m1.txt              - Input matrix 1
m2.txt              - Input matrix 2
result.txt          - Output matrix (generated)
Makefile            - Build configuration
test.sh             - Build and test script
README.md           - Detailed documentation
IMPLEMENTATION.md   - Technical details
QUICKSTART.md       - This file
```

## Troubleshooting

### Build fails with "command not found: clang"
Install Xcode Command Line Tools:
```bash
xcode-select --install
```

### Permission denied when running test.sh
Make it executable:
```bash
chmod +x test.sh
./test.sh
```

### Error: "Cannot open file"
Make sure m1.txt and m2.txt exist in the current directory with correct format.

### Error: "Incompatible matrix dimensions"
The number of columns in m1.txt must equal the number of rows in m2.txt.

## Cleanup

To remove build artifacts and results:
```bash
make clean
```

This removes the `matrix_mult` executable and `result.txt`.

## Performance Notes

- Maximum recommended matrix size: 32×32 (1024 elements total per matrix)
- For larger matrices, increase the stack allocation in matrix_mult.s
- Processing time is O(n₁ × m₂ × k) where k = columns of m1

## Key Commands Reference

| Command | Purpose |
|---------|---------|
| `make` | Compile the program |
| `make run` | Build and run |
| `make clean` | Remove build artifacts |
| `./matrix_mult` | Run directly |
| `./test.sh` | Run with verification |

## Files Format Reference

### Matrix File Format
```
N M
val[0,0] val[0,1] ... val[0,M-1]
val[1,0] val[1,1] ... val[1,M-1]
...
val[N-1,0] val[N-1,1] ... val[N-1,M-1]
```

Where N = rows, M = columns

## Support

For more detailed information:
- See **README.md** for comprehensive documentation
- See **IMPLEMENTATION.md** for technical details
- See **matrix_mult.s** for commented assembly code
