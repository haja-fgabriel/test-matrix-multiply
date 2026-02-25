	.section	__TEXT,__text,regular,pure_instructions
	.build_version macos, 15, 0	sdk_version 26, 0
	.globl	_main                           ; -- Begin function main
	.p2align	2
_main:                                  ; @main
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #192
	stp	x29, x30, [sp, #176]            ; 16-byte Folded Spill
	add	x29, sp, #176
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	stur	wzr, [x29, #-4]
	mov	w8, #8192                       ; =0x2000
	stur	w8, [x29, #-8]
	mov	x0, #65536                      ; =0x10000
	str	x0, [sp, #16]                   ; 8-byte Folded Spill
	bl	_malloc
	mov	x8, x0
	ldr	x0, [sp, #16]                   ; 8-byte Folded Reload
	stur	x8, [x29, #-16]
	bl	_malloc
	mov	x8, x0
	ldr	x0, [sp, #16]                   ; 8-byte Folded Reload
	stur	x8, [x29, #-24]
	bl	_malloc
	stur	x0, [x29, #-32]
	ldur	x8, [x29, #-16]
	cbz	x8, LBB0_3
	b	LBB0_1
LBB0_1:
	ldur	x8, [x29, #-24]
	cbz	x8, LBB0_3
	b	LBB0_2
LBB0_2:
	ldur	x8, [x29, #-32]
	cbnz	x8, LBB0_4
	b	LBB0_3
LBB0_3:
	adrp	x0, l_.str@PAGE
	add	x0, x0, l_.str@PAGEOFF
	bl	_printf
	mov	w8, #1                          ; =0x1
	stur	w8, [x29, #-4]
	b	LBB0_41
LBB0_4:
	adrp	x0, l_.str.1@PAGE
	add	x0, x0, l_.str.1@PAGEOFF
	adrp	x1, l_.str.2@PAGE
	add	x1, x1, l_.str.2@PAGEOFF
	bl	_fopen
	stur	x0, [x29, #-40]
	ldur	x8, [x29, #-40]
	cbnz	x8, LBB0_6
	b	LBB0_5
LBB0_5:
	adrp	x0, l_.str.3@PAGE
	add	x0, x0, l_.str.3@PAGEOFF
	bl	_printf
	mov	w8, #1                          ; =0x1
	stur	w8, [x29, #-4]
	b	LBB0_41
LBB0_6:
	ldur	x0, [x29, #-40]
	mov	x9, sp
	sub	x8, x29, #48
	str	x8, [x9]
	sub	x8, x29, #56
	str	x8, [x9, #8]
	adrp	x1, l_.str.4@PAGE
	add	x1, x1, l_.str.4@PAGEOFF
	bl	_fscanf
	ldur	x10, [x29, #-48]
	ldur	x8, [x29, #-56]
	mov	x9, sp
	str	x10, [x9]
	str	x8, [x9, #8]
	adrp	x0, l_.str.5@PAGE
	add	x0, x0, l_.str.5@PAGEOFF
	bl	_printf
	stur	xzr, [x29, #-64]
	b	LBB0_7
LBB0_7:                                 ; =>This Inner Loop Header: Depth=1
	ldur	x8, [x29, #-64]
	ldur	x9, [x29, #-48]
	ldur	x10, [x29, #-56]
	mul	x9, x9, x10
	subs	x8, x8, x9
	b.ge	LBB0_10
	b	LBB0_8
LBB0_8:                                 ;   in Loop: Header=BB0_7 Depth=1
	ldur	x0, [x29, #-40]
	ldur	x8, [x29, #-16]
	ldur	x9, [x29, #-64]
	add	x8, x8, x9, lsl #3
	mov	x9, sp
	str	x8, [x9]
	adrp	x1, l_.str.6@PAGE
	add	x1, x1, l_.str.6@PAGEOFF
	bl	_fscanf
	b	LBB0_9
LBB0_9:                                 ;   in Loop: Header=BB0_7 Depth=1
	ldur	x8, [x29, #-64]
	add	x8, x8, #1
	stur	x8, [x29, #-64]
	b	LBB0_7
LBB0_10:
	ldur	x0, [x29, #-40]
	bl	_fclose
	adrp	x0, l_.str.7@PAGE
	add	x0, x0, l_.str.7@PAGEOFF
	adrp	x1, l_.str.2@PAGE
	add	x1, x1, l_.str.2@PAGEOFF
	bl	_fopen
	stur	x0, [x29, #-72]
	ldur	x8, [x29, #-72]
	cbnz	x8, LBB0_12
	b	LBB0_11
LBB0_11:
	adrp	x0, l_.str.8@PAGE
	add	x0, x0, l_.str.8@PAGEOFF
	bl	_printf
	mov	w8, #1                          ; =0x1
	stur	w8, [x29, #-4]
	b	LBB0_41
LBB0_12:
	ldur	x0, [x29, #-72]
	mov	x9, sp
	sub	x8, x29, #80
	str	x8, [x9]
	add	x8, sp, #88
	str	x8, [x9, #8]
	adrp	x1, l_.str.4@PAGE
	add	x1, x1, l_.str.4@PAGEOFF
	bl	_fscanf
	ldur	x10, [x29, #-80]
	ldr	x8, [sp, #88]
	mov	x9, sp
	str	x10, [x9]
	str	x8, [x9, #8]
	adrp	x0, l_.str.9@PAGE
	add	x0, x0, l_.str.9@PAGEOFF
	bl	_printf
	str	xzr, [sp, #80]
	b	LBB0_13
LBB0_13:                                ; =>This Inner Loop Header: Depth=1
	ldr	x8, [sp, #80]
	ldur	x9, [x29, #-80]
	ldr	x10, [sp, #88]
	mul	x9, x9, x10
	subs	x8, x8, x9
	b.ge	LBB0_16
	b	LBB0_14
LBB0_14:                                ;   in Loop: Header=BB0_13 Depth=1
	ldur	x0, [x29, #-72]
	ldur	x8, [x29, #-24]
	ldr	x9, [sp, #80]
	add	x8, x8, x9, lsl #3
	mov	x9, sp
	str	x8, [x9]
	adrp	x1, l_.str.6@PAGE
	add	x1, x1, l_.str.6@PAGEOFF
	bl	_fscanf
	b	LBB0_15
LBB0_15:                                ;   in Loop: Header=BB0_13 Depth=1
	ldr	x8, [sp, #80]
	add	x8, x8, #1
	str	x8, [sp, #80]
	b	LBB0_13
LBB0_16:
	ldur	x0, [x29, #-72]
	bl	_fclose
	ldur	x8, [x29, #-56]
	ldur	x9, [x29, #-80]
	subs	x8, x8, x9
	b.eq	LBB0_18
	b	LBB0_17
LBB0_17:
	adrp	x0, l_.str.10@PAGE
	add	x0, x0, l_.str.10@PAGEOFF
	bl	_printf
	mov	w8, #1                          ; =0x1
	stur	w8, [x29, #-4]
	b	LBB0_41
LBB0_18:
	str	xzr, [sp, #72]
	b	LBB0_19
LBB0_19:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB0_21 Depth 2
                                        ;       Child Loop BB0_23 Depth 3
	ldr	x8, [sp, #72]
	ldur	x9, [x29, #-48]
	subs	x8, x8, x9
	b.ge	LBB0_30
	b	LBB0_20
LBB0_20:                                ;   in Loop: Header=BB0_19 Depth=1
	str	xzr, [sp, #64]
	b	LBB0_21
LBB0_21:                                ;   Parent Loop BB0_19 Depth=1
                                        ; =>  This Loop Header: Depth=2
                                        ;       Child Loop BB0_23 Depth 3
	ldr	x8, [sp, #64]
	ldr	x9, [sp, #88]
	subs	x8, x8, x9
	b.ge	LBB0_28
	b	LBB0_22
LBB0_22:                                ;   in Loop: Header=BB0_21 Depth=2
	str	xzr, [sp, #56]
	str	xzr, [sp, #48]
	b	LBB0_23
LBB0_23:                                ;   Parent Loop BB0_19 Depth=1
                                        ;     Parent Loop BB0_21 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
	ldr	x8, [sp, #48]
	ldur	x9, [x29, #-56]
	subs	x8, x8, x9
	b.ge	LBB0_26
	b	LBB0_24
LBB0_24:                                ;   in Loop: Header=BB0_23 Depth=3
	ldur	x8, [x29, #-16]
	ldr	x9, [sp, #72]
	ldur	x10, [x29, #-56]
	mul	x9, x9, x10
	ldr	x10, [sp, #48]
	add	x9, x9, x10
	ldr	x8, [x8, x9, lsl #3]
	ldur	x9, [x29, #-24]
	ldr	x10, [sp, #48]
	ldr	x11, [sp, #88]
	mul	x10, x10, x11
	ldr	x11, [sp, #64]
	add	x10, x10, x11
	ldr	x9, [x9, x10, lsl #3]
	mul	x9, x8, x9
	ldr	x8, [sp, #56]
	add	x8, x8, x9
	str	x8, [sp, #56]
	b	LBB0_25
LBB0_25:                                ;   in Loop: Header=BB0_23 Depth=3
	ldr	x8, [sp, #48]
	add	x8, x8, #1
	str	x8, [sp, #48]
	b	LBB0_23
LBB0_26:                                ;   in Loop: Header=BB0_21 Depth=2
	ldr	x8, [sp, #56]
	ldur	x9, [x29, #-32]
	ldr	x10, [sp, #72]
	ldr	x11, [sp, #88]
	mul	x10, x10, x11
	ldr	x11, [sp, #64]
	add	x10, x10, x11
	str	x8, [x9, x10, lsl #3]
	b	LBB0_27
LBB0_27:                                ;   in Loop: Header=BB0_21 Depth=2
	ldr	x8, [sp, #64]
	add	x8, x8, #1
	str	x8, [sp, #64]
	b	LBB0_21
LBB0_28:                                ;   in Loop: Header=BB0_19 Depth=1
	b	LBB0_29
LBB0_29:                                ;   in Loop: Header=BB0_19 Depth=1
	ldr	x8, [sp, #72]
	add	x8, x8, #1
	str	x8, [sp, #72]
	b	LBB0_19
LBB0_30:
	adrp	x0, l_.str.11@PAGE
	add	x0, x0, l_.str.11@PAGEOFF
	adrp	x1, l_.str.12@PAGE
	add	x1, x1, l_.str.12@PAGEOFF
	bl	_fopen
	str	x0, [sp, #40]
	ldr	x0, [sp, #40]
	ldur	x10, [x29, #-48]
	ldr	x8, [sp, #88]
	mov	x9, sp
	str	x10, [x9]
	str	x8, [x9, #8]
	adrp	x1, l_.str.13@PAGE
	add	x1, x1, l_.str.13@PAGEOFF
	bl	_fprintf
	str	xzr, [sp, #32]
	b	LBB0_31
LBB0_31:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB0_33 Depth 2
	ldr	x8, [sp, #32]
	ldur	x9, [x29, #-48]
	subs	x8, x8, x9
	b.ge	LBB0_40
	b	LBB0_32
LBB0_32:                                ;   in Loop: Header=BB0_31 Depth=1
	str	xzr, [sp, #24]
	b	LBB0_33
LBB0_33:                                ;   Parent Loop BB0_31 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x8, [sp, #24]
	ldr	x9, [sp, #88]
	subs	x8, x8, x9
	b.ge	LBB0_38
	b	LBB0_34
LBB0_34:                                ;   in Loop: Header=BB0_33 Depth=2
	ldr	x8, [sp, #24]
	subs	x8, x8, #0
	b.le	LBB0_36
	b	LBB0_35
LBB0_35:                                ;   in Loop: Header=BB0_33 Depth=2
	ldr	x0, [sp, #40]
	adrp	x1, l_.str.14@PAGE
	add	x1, x1, l_.str.14@PAGEOFF
	bl	_fprintf
	b	LBB0_36
LBB0_36:                                ;   in Loop: Header=BB0_33 Depth=2
	ldr	x0, [sp, #40]
	ldur	x8, [x29, #-32]
	ldr	x9, [sp, #32]
	ldr	x10, [sp, #88]
	mul	x9, x9, x10
	ldr	x10, [sp, #24]
	add	x9, x9, x10
	ldr	x8, [x8, x9, lsl #3]
	mov	x9, sp
	str	x8, [x9]
	adrp	x1, l_.str.6@PAGE
	add	x1, x1, l_.str.6@PAGEOFF
	bl	_fprintf
	b	LBB0_37
LBB0_37:                                ;   in Loop: Header=BB0_33 Depth=2
	ldr	x8, [sp, #24]
	add	x8, x8, #1
	str	x8, [sp, #24]
	b	LBB0_33
LBB0_38:                                ;   in Loop: Header=BB0_31 Depth=1
	ldr	x0, [sp, #40]
	adrp	x1, l_.str.15@PAGE
	add	x1, x1, l_.str.15@PAGEOFF
	bl	_fprintf
	b	LBB0_39
LBB0_39:                                ;   in Loop: Header=BB0_31 Depth=1
	ldr	x8, [sp, #32]
	add	x8, x8, #1
	str	x8, [sp, #32]
	b	LBB0_31
LBB0_40:
	ldr	x0, [sp, #40]
	bl	_fclose
	adrp	x0, l_.str.16@PAGE
	add	x0, x0, l_.str.16@PAGEOFF
	bl	_printf
	ldur	x0, [x29, #-16]
	bl	_free
	ldur	x0, [x29, #-24]
	bl	_free
	ldur	x0, [x29, #-32]
	bl	_free
	stur	wzr, [x29, #-4]
	b	LBB0_41
LBB0_41:
	ldur	w0, [x29, #-4]
	ldp	x29, x30, [sp, #176]            ; 16-byte Folded Reload
	add	sp, sp, #192
	ret
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"Memory allocation failed\n"

l_.str.1:                               ; @.str.1
	.asciz	"m1.txt"

l_.str.2:                               ; @.str.2
	.asciz	"r"

l_.str.3:                               ; @.str.3
	.asciz	"Cannot open m1.txt\n"

l_.str.4:                               ; @.str.4
	.asciz	"%ld %ld"

l_.str.5:                               ; @.str.5
	.asciz	"Matrix 1: %ld x %ld\n"

l_.str.6:                               ; @.str.6
	.asciz	"%ld"

l_.str.7:                               ; @.str.7
	.asciz	"m2.txt"

l_.str.8:                               ; @.str.8
	.asciz	"Cannot open m2.txt\n"

l_.str.9:                               ; @.str.9
	.asciz	"Matrix 2: %ld x %ld\n"

l_.str.10:                              ; @.str.10
	.asciz	"Dimension mismatch\n"

l_.str.11:                              ; @.str.11
	.asciz	"result.txt"

l_.str.12:                              ; @.str.12
	.asciz	"w"

l_.str.13:                              ; @.str.13
	.asciz	"%ld %ld\n"

l_.str.14:                              ; @.str.14
	.asciz	" "

l_.str.15:                              ; @.str.15
	.asciz	"\n"

l_.str.16:                              ; @.str.16
	.asciz	"Matrix multiplication completed successfully!\n"

.subsections_via_symbols
