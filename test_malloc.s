.section __TEXT,__text
.global _main

.extern _malloc
.extern _free
.extern _printf

_main:
    stp x29, x30, [sp, #-16]!
    mov x29, sp
    sub sp, sp, #16

    ; Try to allocate 1024 bytes
    mov x0, #1024
    bl _malloc

    cmp x0, #0
    b.eq .malloc_failed

    ; Save pointer
    str x0, [sp]

    ; Print success
    adrp x0, _malloc_ok@PAGE
    add x0, x0, _malloc_ok@PAGEOFF
    bl _printf

    ; Free memory
    ldr x0, [sp]
    bl _free

    adrp x0, _free_ok@PAGE
    add x0, x0, _free_ok@PAGEOFF
    bl _printf

    add sp, sp, #16
    ldp x29, x30, [sp], #16
    mov x0, #0
    ret

.malloc_failed:
    adrp x0, _malloc_err@PAGE
    add x0, x0, _malloc_err@PAGEOFF
    bl _printf

    add sp, sp, #16
    ldp x29, x30, [sp], #16
    mov x0, #1
    ret

.section __DATA,__data
_malloc_ok: .asciz "Malloc OK\n"
_free_ok: .asciz "Free OK\n"
_malloc_err: .asciz "Malloc failed\n"
