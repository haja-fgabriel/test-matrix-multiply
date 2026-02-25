.section __TEXT,__text
.global _main

.extern _printf

_main:
    stp x29, x30, [sp, #-16]!
    mov x29, sp

    adrp x0, _hello@PAGE
    add x0, x0, _hello@PAGEOFF
    bl _printf

    ldp x29, x30, [sp], #16
    mov x0, #0
    ret

.section __DATA,__data
_hello: .asciz "Hello World\n"
