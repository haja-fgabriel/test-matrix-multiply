; =============================================================================
; ARM64 Assembly Matrix Multiplication Program for macOS
; =============================================================================
; This program reads two matrices from files, multiplies them, and writes the
; result to a file. It demonstrates ARM64 calling conventions, register usage,
; and interaction with C library functions on macOS.
;
; Author: GitHub Copilot
; Target: macOS on ARM64 (Apple Silicon)
; Compilation: clang matrix_mult.s -o matrix_mult
; =============================================================================

.section __TEXT,__text
.global _main

; External C library functions we use
.extern _fopen          ; FILE* fopen(const char *filename, const char *mode)
.extern _fclose         ; int fclose(FILE *stream)
.extern _fscanf         ; int fscanf(FILE *stream, const char *format, ...)
.extern _fprintf        ; int fprintf(FILE *stream, const char *format, ...)
.extern _printf         ; int printf(const char *format, ...)

; =============================================================================
; MAIN PROGRAM
; =============================================================================
_main:
    ; Prologue: Save return address and frame pointer
    stp x29, x30, [sp, #-16]!
    mov x29, sp

    ; Allocate 24KB on stack for three matrices
    ; - Matrix 1: 1024 elements × 8 bytes = 8192 bytes (indices 0-8191)
    ; - Matrix 2: 1024 elements × 8 bytes = 8192 bytes (indices 8192-16383)
    ; - Result:   1024 elements × 8 bytes = 8192 bytes (indices 16384-24575)
    sub sp, sp, #24576

    ; Initialize matrix buffer pointers
    mov x19, sp                    ; x19 = base address of matrix 1
    add x20, x19, #8192            ; x20 = base address of matrix 2
    add x21, x20, #8192            ; x21 = base address of result matrix

    ; =========================================================================
    ; PHASE 1: READ MATRIX 1
    ; =========================================================================

    ; Open m1.txt for reading
    adr x0, fname_m1               ; x0 = address of "m1.txt"
    adr x1, mode_read              ; x1 = address of "r"
    bl _fopen                      ; call fopen("m1.txt", "r")

    ; Check if file opened successfully (if x0 is NULL, jump to error)
    cbz x0, .file_error
    mov x25, x0                    ; x25 = FILE* pointer for m1

    ; Read matrix dimensions (N and M)
    mov x0, x25                    ; x0 = FILE* (first arg to fscanf)
    adr x1, fmt_two_int            ; x1 = format string "%ld %ld"
    adr x2, dim_n1                 ; x2 = &n1 (address where to store rows)
    adr x3, dim_m1                 ; x3 = &m1 (address where to store cols)
    bl _fscanf                     ; fscanf reads two integers

    ; Load the dimensions we just read
    ldr x22, [x29, #-24560]        ; x22 = n1 (number of rows)
    ldr x23, [x29, #-24544]        ; x23 = m1 (number of columns)
    mul x26, x22, x23              ; x26 = total number of elements
    mov x27, #0                    ; x27 = element counter (starts at 0)

    ; Read all matrix elements (loop)
.loop_read_m1:
    cmp x27, x26                   ; while element_index < total_elements
    b.ge .end_read_m1              ; if done, break

    mov x0, x25                    ; x0 = FILE*
    adr x1, fmt_int_in             ; x1 = format string "%ld"
    add x2, x19, x27, lsl #3       ; x2 = address of matrix[element_index]
                                   ;      (note: lsl #3 multiplies by 8)
    bl _fscanf                     ; read one integer into matrix
    add x27, x27, #1               ; element_index++
    b .loop_read_m1                ; continue loop

.end_read_m1:
    ; Close the file
    mov x0, x25
    bl _fclose

    ; =========================================================================
    ; PHASE 2: READ MATRIX 2
    ; =========================================================================

    ; Same process as matrix 1, but reading into different buffer
    adr x0, fname_m2
    adr x1, mode_read
    bl _fopen
    cbz x0, .file_error
    mov x25, x0

    ; Read dimensions
    mov x0, x25
    adr x1, fmt_two_int
    adr x2, dim_n2
    adr x3, dim_m2
    bl _fscanf

    ; Read elements
    ldr x22, [x29, #-24528]        ; x22 = n2
    ldr x24, [x29, #-24512]        ; x24 = m2
    mul x26, x22, x24
    mov x27, #0

.loop_read_m2:
    cmp x27, x26
    b.ge .end_read_m2
    mov x0, x25
    adr x1, fmt_int_in
    add x2, x20, x27, lsl #3       ; Store in matrix 2 buffer
    bl _fscanf
    add x27, x27, #1
    b .loop_read_m2

.end_read_m2:
    mov x0, x25
    bl _fclose

    ; =========================================================================
    ; PHASE 3: VALIDATE MATRIX DIMENSIONS
    ; =========================================================================

    ; Reload all dimensions
    ldr x22, [x29, #-24560]        ; x22 = n1 (rows of matrix 1)
    ldr x23, [x29, #-24544]        ; x23 = m1 (cols of matrix 1)
    ldr x26, [x29, #-24528]        ; x26 = n2 (rows of matrix 2)
    ldr x24, [x29, #-24512]        ; x24 = m2 (cols of matrix 2)

    ; For valid multiplication: cols_of_m1 must equal rows_of_m2
    ; That is: m1 == n2
    cmp x23, x26
    b.ne .dim_error                ; If not equal, error

    ; =========================================================================
    ; PHASE 4: MULTIPLY MATRICES
    ; =========================================================================

    ; Call multiply_matrices subroutine
    mov x0, x19                    ; x0 = m1 (first matrix)
    mov x1, x22                    ; x1 = n1 (rows of result)
    mov x2, x23                    ; x2 = k (inner dimension)
    mov x3, x20                    ; x3 = m2 (second matrix)
    mov x4, x24                    ; x4 = m2_cols (cols of result)
    mov x5, x21                    ; x5 = result (output matrix)
    bl matrix_multiply

    ; =========================================================================
    ; PHASE 5: WRITE RESULT TO FILE
    ; =========================================================================

    ; Open result.txt for writing
    adr x0, fname_result
    adr x1, mode_write
    bl _fopen
    cbz x0, .file_error
    mov x25, x0

    ; Write result dimensions
    mov x0, x25
    adr x1, fmt_dims_out           ; Format: "%ld %ld\n"
    mov x2, x22                    ; result rows = n1
    mov x3, x24                    ; result cols = m2
    bl _fprintf

    ; Write result elements with formatting
    mul x26, x22, x24              ; total elements in result
    mov x6, #0                     ; row counter

.loop_write:
    cmp x6, x22
    b.ge .end_write

    mov x7, #0                     ; column counter

.loop_write_col:
    cmp x7, x24
    b.ge .write_newline

    ; Get element at result[row][col]
    mov x8, x6                     ; x8 = row
    mul x8, x8, x24                ; x8 = row * cols
    add x8, x8, x7                 ; x8 = row * cols + col
    ldr x2, [x21, x8, lsl #3]      ; x2 = result[row][col]

    ; Write element with space separator (except first column)
    mov x0, x25
    cmp x7, #0
    b.eq .first_col
    adr x1, fmt_elem_space         ; Format: " %ld"
    b .do_write_elem

.first_col:
    adr x1, fmt_elem               ; Format: "%ld"

.do_write_elem:
    bl _fprintf
    add x7, x7, #1
    b .loop_write_col

.write_newline:
    mov x0, x25
    adr x1, fmt_newline
    bl _fprintf
    add x6, x6, #1
    b .loop_write

.end_write:
    mov x0, x25
    bl _fclose

    ; =========================================================================
    ; SUCCESS: PRINT MESSAGE AND EXIT
    ; =========================================================================

    adr x0, msg_success
    bl _printf

    ; Epilogue: Restore stack and return
    add sp, sp, #24576             ; Deallocate stack
    ldp x29, x30, [sp], #16        ; Restore frame pointer and link register
    mov x0, #0                     ; Return code 0 (success)
    ret

    ; =========================================================================
    ; ERROR HANDLERS
    ; =========================================================================

.file_error:
    adr x0, msg_error_file
    bl _printf
    add sp, sp, #24576
    ldp x29, x30, [sp], #16
    mov x0, #1                     ; Return code 1 (file error)
    ret

.dim_error:
    adr x0, msg_error_dims
    bl _printf
    add sp, sp, #24576
    ldp x29, x30, [sp], #16
    mov x0, #2                     ; Return code 2 (dimension error)
    ret

; =============================================================================
; MATRIX MULTIPLICATION SUBROUTINE
; =============================================================================
; Computes: result = m1 * m2
;
; Arguments (ARM64 calling convention):
;   x0 = pointer to m1 matrix
;   x1 = n1 (number of rows in m1 and result)
;   x2 = k (number of columns in m1 = number of rows in m2)
;   x3 = pointer to m2 matrix
;   x4 = m2_cols (number of columns in m2 and result)
;   x5 = pointer to result matrix
;
; The algorithm:
;   for i = 0 to n1-1:
;       for j = 0 to m2_cols-1:
;           sum = 0
;           for k_iter = 0 to k-1:
;               sum += m1[i][k_iter] * m2[k_iter][j]
;           result[i][j] = sum
; =============================================================================
matrix_multiply:
    ; Prologue
    stp x29, x30, [sp, #-16]!
    mov x29, sp

    ; Allocate space on stack to save parameters
    sub sp, sp, #48
    str x0, [sp]                   ; m1 at sp+0
    str x1, [sp, #8]               ; n1 at sp+8
    str x2, [sp, #16]              ; k at sp+16
    str x3, [sp, #24]              ; m2 at sp+24
    str x4, [sp, #32]              ; m2_cols at sp+32
    str x5, [sp, #40]              ; result at sp+40

    mov x6, #0                     ; i = 0 (row counter)

.m_loop_i:
    ldr x1, [sp, #8]
    cmp x6, x1                     ; while i < n1
    b.ge .m_end

    mov x7, #0                     ; j = 0 (column counter)

.m_loop_j:
    ldr x4, [sp, #32]
    cmp x7, x4                     ; while j < m2_cols
    b.ge .m_next_i

    mov x8, #0                     ; sum = 0
    mov x9, #0                     ; k_iter = 0 (inner dimension counter)

.m_loop_k:
    ldr x2, [sp, #16]
    cmp x9, x2                     ; while k_iter < k
    b.ge .m_store

    ; Load m1[i*k + k_iter]
    ldr x0, [sp]                   ; x0 = m1
    mov x10, x6                    ; x10 = i
    ldr x2, [sp, #16]              ; x2 = k
    madd x10, x10, x2, x9          ; x10 = i*k + k_iter
    ldr x10, [x0, x10, lsl #3]     ; x10 = m1[i][k_iter] (lsl #3 = *8 bytes)

    ; Load m2[k_iter*m2_cols + j]
    ldr x3, [sp, #24]              ; x3 = m2
    mov x11, x9                    ; x11 = k_iter
    ldr x4, [sp, #32]              ; x4 = m2_cols
    madd x11, x11, x4, x7          ; x11 = k_iter*m2_cols + j
    ldr x11, [x3, x11, lsl #3]     ; x11 = m2[k_iter][j]

    ; Accumulate: sum += m1[i][k_iter] * m2[k_iter][j]
    mul x12, x10, x11              ; x12 = m1[i][k_iter] * m2[k_iter][j]
    add x8, x8, x12                ; x8 (sum) += product

    add x9, x9, #1                 ; k_iter++
    b .m_loop_k

.m_store:
    ; Store result[i*m2_cols + j] = sum
    ldr x5, [sp, #40]              ; x5 = result
    mov x13, x6                    ; x13 = i
    ldr x4, [sp, #32]              ; x4 = m2_cols
    madd x13, x13, x4, x7          ; x13 = i*m2_cols + j
    str x8, [x5, x13, lsl #3]      ; result[i][j] = sum

    add x7, x7, #1                 ; j++
    b .m_loop_j

.m_next_i:
    add x6, x6, #1                 ; i++
    b .m_loop_i

.m_end:
    ; Epilogue
    add sp, sp, #48
    ldp x29, x30, [sp], #16
    ret

; =============================================================================
; DATA SECTION
; =============================================================================
.section __DATA,__data

; File names
fname_m1: .asciz "m1.txt"
fname_m2: .asciz "m2.txt"
fname_result: .asciz "result.txt"

; File modes
mode_read: .asciz "r"
mode_write: .asciz "w"

; Format strings for fscanf and fprintf
fmt_two_int: .asciz "%ld %ld"      ; Read/write two integers
fmt_int_in: .asciz "%ld"            ; Read one integer
fmt_elem: .asciz "%ld"              ; Write first element (no space before)
fmt_elem_space: .asciz " %ld"       ; Write element (space before)
fmt_newline: .asciz "\n"            ; Newline
fmt_dims_out: .asciz "%ld %ld\n"    ; Write dimensions and newline

; Messages
msg_success: .asciz "Matrix multiplication completed successfully!\n"
msg_error_file: .asciz "Error: Cannot open file\n"
msg_error_dims: .asciz "Error: Incompatible matrix dimensions\n"

; =============================================================================
; COMMON DATA SECTION (BSS) - Initialized to zero
; =============================================================================
.section __DATA,__common

; Matrix dimensions stored here by fscanf
dim_n1: .quad 0                    ; Rows of matrix 1
dim_m1: .quad 0                    ; Columns of matrix 1
dim_n2: .quad 0                    ; Rows of matrix 2
dim_m2: .quad 0                    ; Columns of matrix 2

; =============================================================================
; END OF PROGRAM
; =============================================================================
