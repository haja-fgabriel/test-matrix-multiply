// ARM64 Assembly - Matrix Multiplication (macOS / Apple Silicon)
// Build: clang -o matrix_mult matrix_mult.s
//
// This is a verbatim copy of clang -O0 output for matrix_mult.c.
// Only change: label names and section placement of strings.

.section __TEXT,__cstring,cstring_literals

l_str_alloc_err:  .asciz "Memory allocation failed\n"
l_str_m1:         .asciz "m1.txt"
l_str_r:          .asciz "r"
l_str_open_m1:    .asciz "Cannot open m1.txt\n"
l_str_fmt_dim:    .asciz "%ld %ld"
l_str_mat1:       .asciz "Matrix 1: %ld x %ld\n"
l_str_fmt_ld:     .asciz "%ld"
l_str_m2:         .asciz "m2.txt"
l_str_open_m2:    .asciz "Cannot open m2.txt\n"
l_str_mat2:       .asciz "Matrix 2: %ld x %ld\n"
l_str_dim_err:    .asciz "Dimension mismatch\n"
l_str_result:     .asciz "result.txt"
l_str_w:          .asciz "w"
l_str_fmt_dim_nl: .asciz "%ld %ld\n"
l_str_space:      .asciz " "
l_str_nl:         .asciz "\n"
l_str_done:       .asciz "Matrix multiplication completed successfully!\n"

.macro ADRX reg, label
    adrp  \reg, \label@PAGE
    add   \reg, \reg, \label@PAGEOFF
.endmacro

.section __TEXT,__text
.align 2
.global _main

_main:
    sub     sp,  sp,  #192
    stp     x29, x30, [sp, #176]
    add     x29, sp,  #176

    stur    wzr,  [x29, #-4]
    mov     w8,   #8192
    stur    w8,   [x29, #-8]
    mov     x0,   #65536
    str     x0,   [sp, #16]
    bl      _malloc
    mov     x8,   x0
    ldr     x0,   [sp, #16]
    stur    x8,   [x29, #-16]
    bl      _malloc
    mov     x8,   x0
    ldr     x0,   [sp, #16]
    stur    x8,   [x29, #-24]
    bl      _malloc
    stur    x0,   [x29, #-32]
    ldur    x8,   [x29, #-16]
    cbz     x8,   LBB0_3
    b       LBB0_1
LBB0_1:
    ldur    x8,   [x29, #-24]
    cbz     x8,   LBB0_3
    b       LBB0_2
LBB0_2:
    ldur    x8,   [x29, #-32]
    cbnz    x8,   LBB0_4
    b       LBB0_3
LBB0_3:
    ADRX    x0,   l_str_alloc_err
    bl      _printf
    mov     w8,   #1
    stur    w8,   [x29, #-4]
    b       LBB0_41
LBB0_4:
    ADRX    x0,   l_str_m1
    ADRX    x1,   l_str_r
    bl      _fopen
    stur    x0,   [x29, #-40]
    ldur    x8,   [x29, #-40]
    cbnz    x8,   LBB0_6
    b       LBB0_5
LBB0_5:
    ADRX    x0,   l_str_open_m1
    bl      _printf
    mov     w8,   #1
    stur    w8,   [x29, #-4]
    b       LBB0_41
LBB0_6:
    ldur    x0,   [x29, #-40]
    mov     x9,   sp
    sub     x8,   x29, #48
    str     x8,   [x9]
    sub     x8,   x29, #56
    str     x8,   [x9, #8]
    ADRX    x1,   l_str_fmt_dim
    bl      _fscanf
    ldur    x10,  [x29, #-48]
    ldur    x8,   [x29, #-56]
    mov     x9,   sp
    str     x10,  [x9]
    str     x8,   [x9, #8]
    ADRX    x0,   l_str_mat1
    bl      _printf
    stur    xzr,  [x29, #-64]
    b       LBB0_7
LBB0_7:
    ldur    x8,   [x29, #-64]
    ldur    x9,   [x29, #-48]
    ldur    x10,  [x29, #-56]
    mul     x9,   x9,  x10
    subs    x8,   x8,  x9
    b.ge    LBB0_10
    b       LBB0_8
LBB0_8:
    ldur    x0,   [x29, #-40]
    ldur    x8,   [x29, #-16]
    ldur    x9,   [x29, #-64]
    add     x8,   x8,  x9, lsl #3
    mov     x9,   sp
    str     x8,   [x9]
    ADRX    x1,   l_str_fmt_ld
    bl      _fscanf
    b       LBB0_9
LBB0_9:
    ldur    x8,   [x29, #-64]
    add     x8,   x8,  #1
    stur    x8,   [x29, #-64]
    b       LBB0_7
LBB0_10:
    ldur    x0,   [x29, #-40]
    bl      _fclose
    ADRX    x0,   l_str_m2
    ADRX    x1,   l_str_r
    bl      _fopen
    stur    x0,   [x29, #-72]
    ldur    x8,   [x29, #-72]
    cbnz    x8,   LBB0_12
    b       LBB0_11
LBB0_11:
    ADRX    x0,   l_str_open_m2
    bl      _printf
    mov     w8,   #1
    stur    w8,   [x29, #-4]
    b       LBB0_41
LBB0_12:
    ldur    x0,   [x29, #-72]
    mov     x9,   sp
    sub     x8,   x29, #80
    str     x8,   [x9]
    add     x8,   sp,  #88          // &m2c = sp+88 = x29-176+88 = x29-88
    str     x8,   [x9, #8]
    ADRX    x1,   l_str_fmt_dim
    bl      _fscanf
    ldur    x10,  [x29, #-80]
    ldr     x8,   [sp, #88]
    mov     x9,   sp
    str     x10,  [x9]
    str     x8,   [x9, #8]
    ADRX    x0,   l_str_mat2
    bl      _printf
    str     xzr,  [sp, #80]
    b       LBB0_13
LBB0_13:
    ldr     x8,   [sp, #80]
    ldur    x9,   [x29, #-80]
    ldr     x10,  [sp, #88]
    mul     x9,   x9,  x10
    subs    x8,   x8,  x9
    b.ge    LBB0_16
    b       LBB0_14
LBB0_14:
    ldur    x0,   [x29, #-72]
    ldur    x8,   [x29, #-24]
    ldr     x9,   [sp, #80]
    add     x8,   x8,  x9, lsl #3
    mov     x9,   sp
    str     x8,   [x9]
    ADRX    x1,   l_str_fmt_ld
    bl      _fscanf
    b       LBB0_15
LBB0_15:
    ldr     x8,   [sp, #80]
    add     x8,   x8,  #1
    str     x8,   [sp, #80]
    b       LBB0_13
LBB0_16:
    ldur    x0,   [x29, #-72]
    bl      _fclose
    ldur    x8,   [x29, #-56]
    ldur    x9,   [x29, #-80]
    subs    x8,   x8,  x9
    b.eq    LBB0_18
    b       LBB0_17
LBB0_17:
    ADRX    x0,   l_str_dim_err
    bl      _printf
    mov     w8,   #1
    stur    w8,   [x29, #-4]
    b       LBB0_41
LBB0_18:
    str     xzr,  [sp, #72]
    b       LBB0_19
LBB0_19:
    ldr     x8,   [sp, #72]
    ldur    x9,   [x29, #-48]
    subs    x8,   x8,  x9
    b.ge    LBB0_30
    b       LBB0_20
LBB0_20:
    str     xzr,  [sp, #64]
    b       LBB0_21
LBB0_21:
    ldr     x8,   [sp, #64]
    ldr     x9,   [sp, #88]
    subs    x8,   x8,  x9
    b.ge    LBB0_28
    b       LBB0_22
LBB0_22:
    str     xzr,  [sp, #56]
    str     xzr,  [sp, #48]
    b       LBB0_23
LBB0_23:
    ldr     x8,   [sp, #48]
    ldur    x9,   [x29, #-56]
    subs    x8,   x8,  x9
    b.ge    LBB0_26
    b       LBB0_24
LBB0_24:
    ldur    x8,   [x29, #-16]
    ldr     x9,   [sp, #72]
    ldur    x10,  [x29, #-56]
    mul     x9,   x9,  x10
    ldr     x10,  [sp, #48]
    add     x9,   x9,  x10
    ldr     x8,   [x8,  x9, lsl #3]
    ldur    x9,   [x29, #-24]
    ldr     x10,  [sp, #48]
    ldr     x11,  [sp, #88]
    mul     x10,  x10, x11
    ldr     x11,  [sp, #64]
    add     x10,  x10, x11
    ldr     x9,   [x9,  x10, lsl #3]
    mul     x9,   x8,  x9
    ldr     x8,   [sp, #56]
    add     x8,   x8,  x9
    str     x8,   [sp, #56]
    b       LBB0_25
LBB0_25:
    ldr     x8,   [sp, #48]
    add     x8,   x8,  #1
    str     x8,   [sp, #48]
    b       LBB0_23
LBB0_26:
    ldr     x8,   [sp, #56]
    ldur    x9,   [x29, #-32]
    ldr     x10,  [sp, #72]
    ldr     x11,  [sp, #88]
    mul     x10,  x10, x11
    ldr     x11,  [sp, #64]
    add     x10,  x10, x11
    str     x8,   [x9,  x10, lsl #3]
    b       LBB0_27
LBB0_27:
    ldr     x8,   [sp, #64]
    add     x8,   x8,  #1
    str     x8,   [sp, #64]
    b       LBB0_21
LBB0_28:
    b       LBB0_29
LBB0_29:
    ldr     x8,   [sp, #72]
    add     x8,   x8,  #1
    str     x8,   [sp, #72]
    b       LBB0_19
LBB0_30:
    ADRX    x0,   l_str_result
    ADRX    x1,   l_str_w
    bl      _fopen
    str     x0,   [sp, #40]
    ldr     x0,   [sp, #40]
    ldur    x10,  [x29, #-48]
    ldr     x8,   [sp, #88]
    mov     x9,   sp
    str     x10,  [x9]
    str     x8,   [x9, #8]
    ADRX    x1,   l_str_fmt_dim_nl
    bl      _fprintf
    str     xzr,  [sp, #32]
    b       LBB0_31
LBB0_31:
    ldr     x8,   [sp, #32]
    ldur    x9,   [x29, #-48]
    subs    x8,   x8,  x9
    b.ge    LBB0_40
    b       LBB0_32
LBB0_32:
    str     xzr,  [sp, #24]
    b       LBB0_33
LBB0_33:
    ldr     x8,   [sp, #24]
    ldr     x9,   [sp, #88]
    subs    x8,   x8,  x9
    b.ge    LBB0_38
    b       LBB0_34
LBB0_34:
    ldr     x8,   [sp, #24]
    subs    x8,   x8,  #0
    b.le    LBB0_36
    b       LBB0_35
LBB0_35:
    ldr     x0,   [sp, #40]
    ADRX    x1,   l_str_space
    bl      _fprintf
    b       LBB0_36
LBB0_36:
    ldr     x0,   [sp, #40]
    ldur    x8,   [x29, #-32]
    ldr     x9,   [sp, #32]
    ldr     x10,  [sp, #88]
    mul     x9,   x9,  x10
    ldr     x10,  [sp, #24]
    add     x9,   x9,  x10
    ldr     x8,   [x8,  x9, lsl #3]
    mov     x9,   sp
    str     x8,   [x9]
    ADRX    x1,   l_str_fmt_ld
    bl      _fprintf
    b       LBB0_37
LBB0_37:
    ldr     x8,   [sp, #24]
    add     x8,   x8,  #1
    str     x8,   [sp, #24]
    b       LBB0_33
LBB0_38:
    ldr     x0,   [sp, #40]
    ADRX    x1,   l_str_nl
    bl      _fprintf
    b       LBB0_39
LBB0_39:
    ldr     x8,   [sp, #32]
    add     x8,   x8,  #1
    str     x8,   [sp, #32]
    b       LBB0_31
LBB0_40:
    ldr     x0,   [sp, #40]
    bl      _fclose
    ADRX    x0,   l_str_done
    bl      _printf
    ldur    x0,   [x29, #-16]
    bl      _free
    ldur    x0,   [x29, #-24]
    bl      _free
    ldur    x0,   [x29, #-32]
    bl      _free
    stur    wzr,  [x29, #-4]
    b       LBB0_41
LBB0_41:
    ldur    w0,   [x29, #-4]
    ldp     x29,  x30, [sp, #176]
    add     sp,   sp,  #192
    ret
