# ARM64 Assembly Matrix Multiplication Program

## Overview

This is a complete ARM64 assembly language program for macOS that performs matrix multiplication. The program reads two matrices from input files (`m1.txt` and `m2.txt`), multiplies them using the standard algorithm, and writes the result to `result.txt`.

## Files Included

### Source Code
- **matrix_mult.s** - The main ARM64 assembly program

### Input/Output
- **m1.txt** - First input matrix (example: 2×3 matrix)
- **m2.txt** - Second input matrix (example: 3×2 matrix)
- **result.txt** - Output file with the result matrix (generated after running)

### Build Files
- **Makefile** - Build configuration
- **test.sh** - Test and build script

### Documentation
- **README.md** - Detailed documentation
- **IMPLEMENTATION.md** - This file

## Program Architecture

### Main Components

1. **Input Reading Phase**
   - Opens `m1.txt` and reads dimensions (n1, m1)
   - Reads all n1×m1 elements into matrix buffer at sp
   - Opens `m2.txt` and reads dimensions (n2, m2)
   - Reads all n2×m2 elements into matrix buffer at sp+8192

2. **Validation Phase**
   - Verifies that m1 (columns of matrix 1) equals n2 (rows of matrix 2)
   - This ensures the matrices can be multiplied

3. **Computation Phase**
   - Calls `matrix_multiply` subroutine
   - Performs standard triple-nested loop multiplication
   - Stores result in buffer at sp+16384

4. **Output Phase**
   - Opens `result.txt` for writing
   - Writes result dimensions (n1, m2)
   - Writes all result elements with proper formatting
   - Closes file and displays success message

### Memory Layout

Stack allocation: 24,576 bytes total
```
sp         +--------------------+
           | Matrix 1 (8192 B)  |
sp+8192    +--------------------+
           | Matrix 2 (8192 B)  |
sp+16384   +--------------------+
           | Result (8192 B)    |
sp+24576   +--------------------+
```

Each matrix can hold up to 1024 elements (8 bytes each for 64-bit integers).

## Key Functions

### _main
- **Purpose**: Program entry point
- **Responsibilities**:
  - Allocate stack memory
  - Coordinate file I/O operations
  - Call matrix multiplication
  - Handle errors
  - Clean up and exit

### matrix_multiply(x0, x1, x2, x3, x4, x5)
- **Parameters**:
  - x0 = pointer to matrix 1
  - x1 = n1 (rows of matrix 1)
  - x2 = k (columns of matrix 1 / rows of matrix 2)
  - x3 = pointer to matrix 2
  - x4 = m2 (columns of matrix 2)
  - x5 = pointer to result matrix
- **Algorithm**: Triple nested loop for standard matrix multiplication
- **Time Complexity**: O(n1 × m2 × k)

## Register Usage

| Register | Usage |
|----------|-------|
| x0-x3    | Function arguments (fscanf, fprintf, printf) |
| x6-x9    | Loop counters (i, j, k, temporary) |
| x10-x13  | Temporary values for calculations |
| x19      | Matrix 1 buffer pointer |
| x20      | Matrix 2 buffer pointer |
| x21      | Result buffer pointer |
| x22      | n1 (rows of matrix 1) |
| x23      | m1 (columns of matrix 1) |
| x24      | m2 (columns of matrix 2) |
| x25      | FILE* pointer |
| x26      | Total element count |
| x27      | Current element index |
| x29      | Frame pointer |
| x30      | Link register |

## External C Library Functions Used

The program uses the following standard C library functions:

- **_fopen(filename, mode)**: Opens a file (returns FILE* pointer)
- **_fclose(FILE\*)**: Closes a file
- **_fscanf(FILE\*, format, ...)**: Reads formatted input from file
- **_fprintf(FILE\*, format, ...)**: Writes formatted output to file
- **_printf(format, ...)**: Prints to console

These are linked from the standard C library on macOS.

## Building and Running

### Build
```bash
make
```

### Run
```bash
./matrix_mult
```

### Build and Test
```bash
chmod +x test.sh
./test.sh
```

### Clean
```bash
make clean
```

## Input File Format

Each matrix file must follow this format:
```
N M
element[0][0] element[0][1] ... element[0][M-1]
element[1][0] element[1][1] ... element[1][M-1]
...
element[N-1][0] element[N-1][1] ... element[N-1][M-1]
```

Where:
- **N** = number of rows
- **M** = number of columns
- Elements are space-separated integers

### Example (m1.txt - 2×3 matrix)
```
2 3
1 2 3
4 5 6
```

### Example (m2.txt - 3×2 matrix)
```
3 2
7 8
9 10
11 12
```

## Output File Format

The result file has the same format:
```
N M
element[0][0] element[0][1] ... element[0][M-1]
element[1][0] element[1][1] ... element[1][M-1]
...
```

### Example (result.txt - 2×2 matrix)
```
2 2
58 64
139 154
```

## Mathematical Verification

For the example inputs:
```
m1 = [1  2  3]    m2 = [7  8]     result = [1*7+2*9+3*11  1*8+2*10+3*12]
     [4  5  6]         [9  10]            [4*7+5*9+6*11  4*8+5*10+6*12]
                       [11 12]
                     
                   = [58  64]
                     [139 154]
```

## Error Handling

The program handles three categories of errors:

1. **File Open Errors** (Exit Code 1)
   - Message: "Error: Cannot open file\n"
   - Occurs when unable to open m1.txt, m2.txt, or result.txt

2. **Dimension Mismatch** (Exit Code 2)
   - Message: "Error: Incompatible matrix dimensions\n"
   - Occurs when columns of m1 ≠ rows of m2

3. **Success** (Exit Code 0)
   - Message: "Matrix multiplication completed successfully!\n"
   - Program completed successfully

## Technical Details

### ARM64 Calling Convention (macOS)
- First 8 integer arguments: x0-x7
- Results returned in x0-x7
- Callee-saved registers: x19-x28, x29-x30
- Stack must be 16-byte aligned

### Addressing Modes Used
- Direct (adr): Load addresses of data
- Register offset with lsl: matrix[i*m+j] accessed as [base, index, lsl #3]
- MADD (multiply-accumulate): Efficient index calculation

## Performance Characteristics

- **Time Complexity**: O(n₁ × m₂ × k) where k = m₁ = n₂
- **Space Complexity**: O(n₁ × m₁ + n₂ × m₂ + n₁ × m₂)
- **Matrix Size Limit**: 1024 elements per matrix (adjustable)

For a typical 32×32 matrix multiplication, ~32KB of stack is used.

## Limitations and Future Improvements

### Current Limitations
- Only supports positive integers
- Fixed maximum matrix size (1024 elements)
- No support for negative numbers
- Stack allocation not checked for overflow

### Possible Improvements
- Add support for negative integers
- Implement Strassen's algorithm for faster multiplication of large matrices
- Add input validation and better error messages
- Support for floating-point numbers
- Dynamic memory allocation instead of stack
- Parallel processing using SIMD instructions

## Testing

The program includes example matrices:
- **m1.txt**: 2×3 matrix
- **m2.txt**: 3×2 matrix
- **Expected result**: 2×2 matrix with values [58, 64; 139, 154]

To verify the implementation:
```bash
./test.sh
cat result.txt
```

## Assembly Code Highlights

### Efficient Index Calculation
Using MADD instruction for better performance:
```assembly
mov x10, x6         ; i
ldr x2, [sp, #16]   ; k (cols of m1)
madd x10, x10, x2, x9  ; x10 = i*k + k (index into flattened matrix)
```

### Loop Structure
Follows standard triple-nested loop pattern for matrix multiplication:
```assembly
i=0; while i < n1 {
    j=0; while j < m2 {
        sum=0; k=0; while k < k {
            sum += m1[i*k+k] * m2[k*m2+j]
            k++
        }
        result[i*m2+j] = sum
        j++
    }
    i++
}
```

## Compilation Notes

The program is compiled with:
```bash
clang matrix_mult.s -o matrix_mult
```

The `-o` flag specifies the output filename. On macOS ARM64 systems, the system automatically links against the standard C library.

## Conclusion

This ARM64 assembly program demonstrates low-level programming concepts including:
- Direct file I/O using system library functions
- Memory management on the stack
- Efficient matrix operations using nested loops
- Register allocation and optimization
- Function calls and stack frames
- Error handling and validation

It serves as both a functional matrix multiplication tool and an educational example of ARM64 assembly on modern Apple Silicon Macs.
