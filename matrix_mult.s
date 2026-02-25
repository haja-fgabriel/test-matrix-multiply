.section __TEXT,__text
.global _main

.extern _fopen
.extern _fclose
.extern _fscanf
.extern _fprintf
.extern _printf
.extern _malloc
.extern _free

_main:
    stp x29, x30, [sp, #-16]!
    mov x29, sp

    ; Allocate heap for matrices
    mov x0, #24576
    bl _malloc
    cbz x0, .fail

    mov x19, x0
    add x20, x19, #8192
    add x21, x20, #8192

    adrp x0, _msg_start@PAGE
    add x0, x0, _msg_start@PAGEOFF
    bl _printf

    ; Open m1.txt
    adrp x0, _m1path@PAGE
    add x0, x0, _m1path@PAGEOFF
    adrp x1, _rmode@PAGE
    add x1, x1, _rmode@PAGEOFF
    bl _fopen

    cbz x0, .fail
    adrp x1, _f_m1@PAGE
    add x1, x1, _f_m1@PAGEOFF
    str x0, [x1]

    adrp x0, _msg_opened@PAGE
    add x0, x0, _msg_opened@PAGEOFF
    bl _printf

    ; Read dimensions from m1
    adrp x0, _f_m1@PAGE
    add x0, x0, _f_m1@PAGEOFF
    ldr x0, [x0]
    adrp x1, _fmt_2i@PAGE
    add x1, x1, _fmt_2i@PAGEOFF
    adrp x2, _g_n1@PAGE
    add x2, x2, _g_n1@PAGEOFF
    adrp x3, _g_m1@PAGE
    add x3, x3, _g_m1@PAGEOFF
    bl _fscanf

    adrp x0, _msg_dims@PAGE
    add x0, x0, _msg_dims@PAGEOFF
    bl _printf

    ; Read m1 elements
    adrp x0, _g_n1@PAGE
    add x0, x0, _g_n1@PAGEOFF
    ldr x22, [x0]
    adrp x0, _g_m1@PAGE
    add x0, x0, _g_m1@PAGEOFF
    ldr x23, [x0]

    mul x26, x22, x23
    mov x27, #0

.loop_m1:
    cmp x27, x26
    b.ge .end_m1

    adrp x0, _f_m1@PAGE
    add x0, x0, _f_m1@PAGEOFF
    ldr x0, [x0]
    adrp x1, _fmt_1i@PAGE
    add x1, x1, _fmt_1i@PAGEOFF
    add x2, x19, x27, lsl #3
    bl _fscanf

    add x27, x27, #1
    b .loop_m1

.end_m1:
    adrp x0, _f_m1@PAGE
    add x0, x0, _f_m1@PAGEOFF
    ldr x0, [x0]
    bl _fclose

    ; Open m2.txt
    adrp x0, _m2path@PAGE
    add x0, x0, _m2path@PAGEOFF
    adrp x1, _rmode@PAGE
    add x1, x1, _rmode@PAGEOFF
    bl _fopen

    cbz x0, .fail
    adrp x1, _f_m2@PAGE
    add x1, x1, _f_m2@PAGEOFF
    str x0, [x1]

    ; Read dimensions from m2
    adrp x0, _f_m2@PAGE
    add x0, x0, _f_m2@PAGEOFF
    ldr x0, [x0]
    adrp x1, _fmt_2i@PAGE
    add x1, x1, _fmt_2i@PAGEOFF
    adrp x2, _g_n2@PAGE
    add x2, x2, _g_n2@PAGEOFF
    adrp x3, _g_m2@PAGE
    add x3, x3, _g_m2@PAGEOFF
    bl _fscanf

    adrp x0, _g_n2@PAGE
    add x0, x0, _g_n2@PAGEOFF
    ldr x22, [x0]
    adrp x0, _g_m2@PAGE
    add x0, x0, _g_m2@PAGEOFF
    ldr x24, [x0]

    mul x26, x22, x24
    mov x27, #0

.loop_m2:
    cmp x27, x26
    b.ge .end_m2

    adrp x0, _f_m2@PAGE
    add x0, x0, _f_m2@PAGEOFF
    ldr x0, [x0]
    adrp x1, _fmt_1i@PAGE
    add x1, x1, _fmt_1i@PAGEOFF
    add x2, x20, x27, lsl #3
    bl _fscanf

    add x27, x27, #1
    b .loop_m2

.end_m2:
    adrp x0, _f_m2@PAGE
    add x0, x0, _f_m2@PAGEOFF
    ldr x0, [x0]
    bl _fclose

    ; Check dimensions
    adrp x0, _g_m1@PAGE
    add x0, x0, _g_m1@PAGEOFF
    ldr x23, [x0]
    adrp x0, _g_n2@PAGE
    add x0, x0, _g_n2@PAGEOFF
    ldr x26, [x0]
    cmp x23, x26
    b.ne .fail

    ; Multiply
    adrp x0, _g_n1@PAGE
    add x0, x0, _g_n1@PAGEOFF
    ldr x22, [x0]
    adrp x0, _g_m1@PAGE
    add x0, x0, _g_m1@PAGEOFF
    ldr x23, [x0]
    adrp x0, _g_m2@PAGE
    add x0, x0, _g_m2@PAGEOFF
    ldr x24, [x0]

    mov x6, #0
.i:
    cmp x6, x22
    b.ge .i_end
    mov x7, #0
.j:
    cmp x7, x24
    b.ge .j_end
    mov x8, #0
    mov x9, #0
.k:
    cmp x9, x23
    b.ge .k_end

    mov x10, x6
    mul x10, x10, x23
    add x10, x10, x9
    ldr x10, [x19, x10, lsl #3]

    mov x11, x9
    mul x11, x11, x24
    add x11, x11, x7
    ldr x11, [x20, x11, lsl #3]

    mul x12, x10, x11
    add x8, x8, x12
    add x9, x9, #1
    b .k

.k_end:
    mov x13, x6
    mul x13, x13, x24
    add x13, x13, x7
    str x8, [x21, x13, lsl #3]
    add x7, x7, #1
    b .j

.j_end:
    add x6, x6, #1
    b .i

.i_end:
    ; Write result
    adrp x0, _outpath@PAGE
    add x0, x0, _outpath@PAGEOFF
    adrp x1, _wmode@PAGE
    add x1, x1, _wmode@PAGEOFF
    bl _fopen
    cbz x0, .fail
    adrp x1, _f_out@PAGE
    add x1, x1, _f_out@PAGEOFF
    str x0, [x1]

    adrp x0, _f_out@PAGE
    add x0, x0, _f_out@PAGEOFF
    ldr x0, [x0]
    adrp x1, _fmt_2i_nl@PAGE
    add x1, x1, _fmt_2i_nl@PAGEOFF
    mov x2, x22
    mov x3, x24
    bl _fprintf

    mov x6, #0
.wr:
    cmp x6, x22
    b.ge .wr_end
    mov x7, #0
.wc:
    cmp x7, x24
    b.ge .wc_end

    mov x8, x6
    mul x8, x8, x24
    add x8, x8, x7
    ldr x2, [x21, x8, lsl #3]

    adrp x0, _f_out@PAGE
    add x0, x0, _f_out@PAGEOFF
    ldr x0, [x0]
    cmp x7, #0
    b.eq .wc_first
    adrp x1, _fmt_1i_sp@PAGE
    add x1, x1, _fmt_1i_sp@PAGEOFF
    b .wc_do
.wc_first:
    adrp x1, _fmt_1i@PAGE
    add x1, x1, _fmt_1i@PAGEOFF
.wc_do:
    bl _fprintf
    add x7, x7, #1
    b .wc

.wc_end:
    adrp x0, _f_out@PAGE
    add x0, x0, _f_out@PAGEOFF
    ldr x0, [x0]
    adrp x1, _nl@PAGE
    add x1, x1, _nl@PAGEOFF
    bl _fprintf
    add x6, x6, #1
    b .wr

.wr_end:
    adrp x0, _f_out@PAGE
    add x0, x0, _f_out@PAGEOFF
    ldr x0, [x0]
    bl _fclose

    adrp x0, _msg_done@PAGE
    add x0, x0, _msg_done@PAGEOFF
    bl _printf

    mov x0, x19
    bl _free

    ldp x29, x30, [sp], #16
    mov x0, #0
    ret

.fail:
    adrp x0, _msg_err@PAGE
    add x0, x0, _msg_err@PAGEOFF
    bl _printf
    ldp x29, x30, [sp], #16
    mov x0, #1
    ret

.section __DATA,__data

_m1path: .asciz "m1.txt"
_m2path: .asciz "m2.txt"
_outpath: .asciz "result.txt"
_rmode: .asciz "r"
_wmode: .asciz "w"

_fmt_2i: .asciz "%ld %ld"
_fmt_2i_nl: .asciz "%ld %ld\n"
_fmt_1i: .asciz "%ld"
_fmt_1i_sp: .asciz " %ld"
_nl: .asciz "\n"

_msg_start: .asciz "Start\n"
_msg_opened: .asciz "Opened m1.txt\n"
_msg_dims: .asciz "Read dims\n"
_msg_done: .asciz "Matrix multiplication completed successfully!\n"
_msg_err: .asciz "Error\n"

.section __DATA,__common
_f_m1: .quad 0
_f_m2: .quad 0
_f_out: .quad 0
_g_n1: .quad 0
_g_m1: .quad 0
_g_n2: .quad 0
_g_m2: .quad 0
