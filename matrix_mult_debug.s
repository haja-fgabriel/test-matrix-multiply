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

    adrp x0, _debug1@PAGE
    add x0, x0, _debug1@PAGEOFF
    bl _printf

    ; Allocate 3 * 8KB = 24KB on heap
    mov x0, #24576
    bl _malloc
    cbz x0, .fail

    adrp x0, _debug2@PAGE
    add x0, x0, _debug2@PAGEOFF
    bl _printf

    mov x19, x0                    ; m1 base
    add x20, x19, #8192            ; m2 base
    add x21, x20, #8192            ; result base

    ; Allocate space on stack for dimensions
    sub sp, sp, #64

    ; ===== READ M1 =====
    adrp x0, _debug3@PAGE
    add x0, x0, _debug3@PAGEOFF
    bl _printf

    adrp x0, _m1path@PAGE
    add x0, x0, _m1path@PAGEOFF
    adrp x1, _rmode@PAGE
    add x1, x1, _rmode@PAGEOFF
    bl _fopen
    cbz x0, .fail
    str x0, [sp, #32]

    adrp x0, _debug4@PAGE
    add x0, x0, _debug4@PAGEOFF
    bl _printf

    ldr x0, [sp, #32]
    adrp x1, _f2i@PAGE
    add x1, x1, _f2i@PAGEOFF
    add x2, sp, #0
    add x3, sp, #8
    bl _fscanf

    adrp x0, _debug5@PAGE
    add x0, x0, _debug5@PAGEOFF
    bl _printf

    ldr x22, [sp]
    ldr x23, [sp, #8]
    mul x26, x22, x23
    mov x27, #0

.read_m1:
    cmp x27, x26
    b.ge .close_m1
    ldr x0, [sp, #32]
    adrp x1, _f1i@PAGE
    add x1, x1, _f1i@PAGEOFF
    add x2, x19, x27, lsl #3
    bl _fscanf
    add x27, x27, #1
    b .read_m1

.close_m1:
    ldr x0, [sp, #32]
    bl _fclose

    adrp x0, _debug6@PAGE
    add x0, x0, _debug6@PAGEOFF
    bl _printf

    ; ===== READ M2 =====
    adrp x0, _m2path@PAGE
    add x0, x0, _m2path@PAGEOFF
    adrp x1, _rmode@PAGE
    add x1, x1, _rmode@PAGEOFF
    bl _fopen
    cbz x0, .fail
    str x0, [sp, #40]

    ldr x0, [sp, #40]
    adrp x1, _f2i@PAGE
    add x1, x1, _f2i@PAGEOFF
    add x2, sp, #16
    add x3, sp, #24
    bl _fscanf

    ldr x22, [sp, #16]
    ldr x24, [sp, #24]
    mul x26, x22, x24
    mov x27, #0

.read_m2:
    cmp x27, x26
    b.ge .close_m2
    ldr x0, [sp, #40]
    adrp x1, _f1i@PAGE
    add x1, x1, _f1i@PAGEOFF
    add x2, x20, x27, lsl #3
    bl _fscanf
    add x27, x27, #1
    b .read_m2

.close_m2:
    ldr x0, [sp, #40]
    bl _fclose

    adrp x0, _debug7@PAGE
    add x0, x0, _debug7@PAGEOFF
    bl _printf

    ; ===== CHECK DIMS =====
    ldr x23, [sp, #8]
    ldr x26, [sp, #16]
    cmp x23, x26
    b.ne .fail

    adrp x0, _debug8@PAGE
    add x0, x0, _debug8@PAGEOFF
    bl _printf

    ; ===== MULTIPLY =====
    ldr x22, [sp]
    ldr x23, [sp, #8]
    ldr x24, [sp, #24]

    mov x6, #0
.mi:
    cmp x6, x22
    b.ge .mi_end
    mov x7, #0
.mj:
    cmp x7, x24
    b.ge .mj_end
    mov x8, #0
    mov x9, #0
.mk:
    cmp x9, x23
    b.ge .mk_end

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
    b .mk

.mk_end:
    mov x13, x6
    mul x13, x13, x24
    add x13, x13, x7
    str x8, [x21, x13, lsl #3]

    add x7, x7, #1
    b .mj

.mj_end:
    add x6, x6, #1
    b .mi

.mi_end:
    adrp x0, _debug9@PAGE
    add x0, x0, _debug9@PAGEOFF
    bl _printf

    ; ===== WRITE RESULT =====
    adrp x0, _outpath@PAGE
    add x0, x0, _outpath@PAGEOFF
    adrp x1, _wmode@PAGE
    add x1, x1, _wmode@PAGEOFF
    bl _fopen
    cbz x0, .fail
    str x0, [sp, #48]

    ldr x0, [sp, #48]
    adrp x1, _f2i_nl@PAGE
    add x1, x1, _f2i_nl@PAGEOFF
    mov x2, x22
    mov x3, x24
    bl _fprintf

    mov x6, #0
.wi:
    cmp x6, x22
    b.ge .wi_end
    mov x7, #0
.wj:
    cmp x7, x24
    b.ge .wj_end

    mov x8, x6
    mul x8, x8, x24
    add x8, x8, x7
    ldr x2, [x21, x8, lsl #3]

    ldr x0, [sp, #48]
    cmp x7, #0
    b.eq .wj0
    adrp x1, _f1i_sp@PAGE
    add x1, x1, _f1i_sp@PAGEOFF
    b .wj_pr
.wj0:
    adrp x1, _f1i@PAGE
    add x1, x1, _f1i@PAGEOFF
.wj_pr:
    bl _fprintf
    add x7, x7, #1
    b .wj

.wj_end:
    ldr x0, [sp, #48]
    adrp x1, _nl@PAGE
    add x1, x1, _nl@PAGEOFF
    bl _fprintf
    add x6, x6, #1
    b .wi

.wi_end:
    ldr x0, [sp, #48]
    bl _fclose

    adrp x0, _debug10@PAGE
    add x0, x0, _debug10@PAGEOFF
    bl _printf

    adrp x0, _msg@PAGE
    add x0, x0, _msg@PAGEOFF
    bl _printf

    mov x0, x19
    bl _free

    add sp, sp, #64
    ldp x29, x30, [sp], #16
    mov x0, #0
    ret

.fail:
    adrp x0, _err@PAGE
    add x0, x0, _err@PAGEOFF
    bl _printf

    add sp, sp, #64
    ldp x29, x30, [sp], #16
    mov x0, #1
    ret

.section __DATA,__data

_m1path: .asciz "m1.txt"
_m2path: .asciz "m2.txt"
_outpath: .asciz "result.txt"
_rmode: .asciz "r"
_wmode: .asciz "w"

_f2i: .asciz "%ld %ld"
_f2i_nl: .asciz "%ld %ld\n"
_f1i: .asciz "%ld"
_f1i_sp: .asciz " %ld"
_nl: .asciz "\n"

_debug1: .asciz "DEBUG: Start\n"
_debug2: .asciz "DEBUG: Malloc OK\n"
_debug3: .asciz "DEBUG: Opening m1\n"
_debug4: .asciz "DEBUG: Reading m1 dims\n"
_debug5: .asciz "DEBUG: Reading m1 data\n"
_debug6: .asciz "DEBUG: M1 done, opening m2\n"
_debug7: .asciz "DEBUG: M2 done\n"
_debug8: .asciz "DEBUG: Multiplying\n"
_debug9: .asciz "DEBUG: Writing result\n"
_debug10: .asciz "DEBUG: Done\n"

_msg: .asciz "Matrix multiplication completed successfully!\n"
_err: .asciz "Error\n"
