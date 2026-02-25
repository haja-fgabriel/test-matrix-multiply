# ARM64 Matrix Multiplication Program

This is an ARM64 assembly language program that reads two matrices from files, multiplies them, and outputs the result.

## Program Structure

The program consists of:
- **matrix_mult.s**: ARM64 assembly source code
- **m1.txt**: First input matrix
- **m2.txt**: Second input matrix
- **result.txt**: Output file (generated after running)
- **Makefile**: Build configuration

## Matrix File Format

Each matrix file contains:
- **First line**: Two integers `N M` where:
  - `N` = number of rows
  - `M` = number of columns
- **Following N lines**: Each line contains `M` space-separated integers representing the matrix elements

### Example (m1.txt - 2x3 matrix):
```
2 3
1 2 3
4 5 6
```

This represents the matrix:
```
[1  2  3]
[4  5  6]
```

## Building

To build the program:
```bash
make
```

This will compile the ARM64 assembly and create the executable `matrix_mult`.

## Running

To run the program:
```bash
make run
```

Or directly:
```bash
./matrix_mult
```

The program will:
1. Read `m1.txt` (dimensions and elements)
2. Read `m2.txt` (dimensions and elements)
3. Perform matrix multiplication
4. Write the result to `result.txt`
5. Print a success message

## Matrix Multiplication

For matrices m1 (n1 x m1) and m2 (n2 x m2):
- The number of columns in m1 must equal the number of rows in m2 (m1 == n2)
- The result will be a matrix of size (n1 x m2)
- result[i][j] = sum of (m1[i][k] * m2[k][j]) for k = 0 to m1-1

### Example:

m1.txt (2x3):
```
2 3
1 2 3
4 5 6
```

m2.txt (3x2):
```
3 2
7 8
9 10
11 12
```

result.txt (2x2):
```
2 2
58 64
139 154
```

Calculation:
```
[1  2  3]   [7  8]      [1*7+2*9+3*11  1*8+2*10+3*12]   [58  64]
[4  5  6] * [9  10]  =  [4*7+5*9+6*11  4*8+5*10+6*12] = [139 154]
            [11 12]
```

## Assembly Implementation Details

The program uses:
- **ARM64 calling convention** for macOS (ARM64 is the native architecture for modern Macs)
- **C library functions** for file I/O:
  - `fopen()`: Open files for reading/writing
  - `fclose()`: Close files
  - `fscanf()`: Read formatted input from files
  - `fprintf()`: Write formatted output to files
  - `printf()`: Print messages to console

### Key Functions in Assembly:

1. **main**: Orchestrates file reading, matrix multiplication, and result writing
2. **multiply_matrices**: Performs the core matrix multiplication algorithm using three nested loops

### Memory Layout:

- Stack allocation: 24KB total for three 1024-element matrices (8 bytes each)
  - m1 matrix: 0 - 8191 bytes
  - m2 matrix: 8192 - 16383 bytes
  - result matrix: 16384 - 24575 bytes

### Register Usage:

- x19: Pointer to m1 matrix data
- x20: Pointer to m2 matrix data
- x21: Pointer to result matrix data
- x22: n1 (rows of m1)
- x23: m1 (columns of m1 / rows of m2)
- x24: m2 (columns of m2)
- x25: FILE* pointer for current file
- x26-x29: Temporary values and loop counters

## Error Handling

The program handles the following errors:
1. **File open error**: Returns exit code 1
   - Message: "Error: Cannot open file\n"
2. **Dimension mismatch**: Returns exit code 2
   - Message: "Error: Incompatible matrix dimensions\n"
3. **Success**: Returns exit code 0
   - Message: "Matrix multiplication completed successfully!\n"

## Limitations

- Maximum matrix size: 1024 elements per matrix (can be extended by increasing stack allocation)
- Only supports positive integers
- Input matrices must have dimensions that are compatible for multiplication

## Cleaning Up

To remove generated files:
```bash
make clean
```

This will remove the executable and the result.txt file.
