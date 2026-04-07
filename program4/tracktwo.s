	.cpu arm7tdmi
	.arch armv4t
	.fpu softvfp
	.eabi_attribute 20, 1
	.eabi_attribute 21, 1
	.eabi_attribute 23, 3
	.eabi_attribute 24, 1
	.eabi_attribute 25, 1
	.eabi_attribute 26, 1
	.eabi_attribute 30, 6
	.eabi_attribute 34, 0
	.eabi_attribute 18, 4
	.file	"tracktwo.c"
	.text
	.syntax divided
	


@ ============================
@ Some glue logic for ARMsim
@ ============================
swi_clear:       swi   0x206	@ Clears the LCD
                 mov   pc, lr

swi_lcd_string:  swi   0x204	@ Display at x, y, string
                 mov   pc, lr

swi_lcd_char:    swi   0x207	@ Display at x, y, character
                 mov   pc, lr

swi_button_wait: swi   0x202	@ Check button press
                 ands  r0, r0, r0
                 beq   swi_button_wait	@ Not yet!
_unpress:        swi   0x202	@ Wait for release
                 ands  r0, r0, r0
                 bne   _unpress	@ Wait for the release too
                 mov   pc, lr


	.arm
	.syntax unified
	.align	2
	.global	digits
	.syntax unified
	.arm
	.type	digits, %function
digits:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 24
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{fp, lr}
	add	fp, sp, #4
	sub	sp, sp, #24
	str	r0, [fp, #-16]
	str	r1, [fp, #-20]
	str	r2, [fp, #-24]
	b	.L2
.L6:
	ldr	r1, [fp, #-24]
	ldr	r0, [fp, #-16]
	bl	byte_at
	mov	r3, r0
	strb	r3, [fp, #-5]
	ldrb	r3, [fp, #-5]	@ zero_extendqisi2
	cmp	r3, #47
	bls	.L3
	ldrb	r3, [fp, #-5]	@ zero_extendqisi2
	cmp	r3, #57
	bls	.L4
.L3:
	mov	r3, #0
	b	.L5
.L4:
	ldr	r3, [fp, #-16]
	add	r3, r3, #5
	str	r3, [fp, #-16]
.L2:
	ldr	r3, [fp, #-20]
	sub	r2, r3, #1
	str	r2, [fp, #-20]
	cmp	r3, #0
	bne	.L6
	mov	r3, #1
.L5:
	mov	r0, r3
	sub	sp, fp, #4
	@ sp needed
	pop	{fp, lr}
	bx	lr
	.size	digits, .-digits
	.bss
	.align	2
expanded:
	.space	162
	.size	expanded, 162
	.section	.rodata
	.align	2
.LC0:
	.ascii	"B216114C95B1D1908A64AD8ED08A64AD8E2993E1\000"
	.align	2
.LC1:
	.ascii	"A5884214E739B484256B569084256B5AD6BF4924\000"
	.align	2
.LC2:
	.ascii	"52EB5AD484212739CC42109A2689A4212B5AFD24\000"
	.align	2
.LC3:
	.ascii	"54BAD6B5B5AD6AD6B5B5AD66885399084AD6AD24\000"
	.align	2
.LC4:
	.ascii	"A822990229902299022991B0B0AB39CC8427C924\000"
	.align	2
.LC5:
	.ascii	"4B210849CE7310842084216845326507CA0FF924\000"
	.align	2
.LC6:
	.ascii	"9AE68266A7387339C048A91A1CC2683E66727D16\000"
	.align	2
.LC7:
	.ascii	"A9C885CC95B1D02C9D04692B639113C8A1F21EA7\000"
	.align	2
.LC8:
	.ascii	"2556811CF580B33410F6CD50D14021393243CFF5\000"
	.data
	.align	2
	.type	data, %object
	.size	data, 36
data:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.word	.LC7
	.word	.LC8
	.section	.rodata
	.align	2
.LC10:
	.ascii	"No start sentinel\000"
	.align	2
.LC11:
	.ascii	"Bad account number\000"
	.align	2
.LC12:
	.ascii	"Missing seperator\000"
	.align	2
.LC13:
	.ascii	"Bad extra data\000"
	.align	2
.LC14:
	.ascii	"Missing end sentinel\000"
	.align	2
.LC15:
	.ascii	"Unknown error\000"
	.text
	.align	2
	.global	errStateCheck
	.syntax unified
	.arm
	.type	errStateCheck, %function
errStateCheck:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 16
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{fp, lr}
	add	fp, sp, #4
	sub	sp, sp, #16
	str	r0, [fp, #-16]
	mov	r3, #0
	str	r3, [fp, #-8]
	ldr	r3, [fp, #-16]
	cmp	r3, #0
	bne	.L8
	ldr	r3, [fp, #-8]
	b	.L9
.L8:
	ldr	r3, [fp, #-16]
	sub	r2, r3, #1
	ldr	r3, .L18
	cmp	r2, #4
	bhi	.L10
	ldr	pc, [r3, r2, lsl #2]
.Lrtx12:
	nop
	.section	.rodata
	.align	2
.L12:
	.word	.L16
	.word	.L15
	.word	.L14
	.word	.L13
	.word	.L11
	.text
	.p2align 2
.L16:
	ldr	r2, .L18+4
	mov	r1, #2
	mov	r0, #0
	bl	swi_lcd_string
	b	.L17
.L15:
	ldr	r2, .L18+8
	mov	r1, #2
	mov	r0, #0
	bl	swi_lcd_string
	b	.L17
.L14:
	ldr	r2, .L18+12
	mov	r1, #2
	mov	r0, #0
	bl	swi_lcd_string
	b	.L17
.L13:
	ldr	r2, .L18+16
	mov	r1, #2
	mov	r0, #0
	bl	swi_lcd_string
	b	.L17
.L11:
	ldr	r2, .L18+20
	mov	r1, #2
	mov	r0, #0
	bl	swi_lcd_string
	b	.L17
.L10:
	ldr	r2, .L18+24
	mov	r1, #2
	mov	r0, #0
	bl	swi_lcd_string
	nop
.L17:
	mov	r3, #1
	str	r3, [fp, #-8]
	ldr	r3, [fp, #-8]
.L9:
	mov	r0, r3
	sub	sp, fp, #4
	@ sp needed
	pop	{fp, lr}
	bx	lr
.L19:
	.align	2
.L18:
	.word	.L12
	.word	.LC10
	.word	.LC11
	.word	.LC12
	.word	.LC13
	.word	.LC14
	.word	.LC15
	.size	errStateCheck, .-errStateCheck
	.section	.rodata
	.align	2
.LC16:
	.ascii	"This was a good card.\000"
	.align	2
.LC17:
	.ascii	"Account:\000"
	.align	2
.LC18:
	.ascii	"YYMMAAABBB:\000"
	.align	2
.LC19:
	.ascii	"        \000"
	.text
	.align	2
	.global	main
	.syntax unified
	.arm
	.type	main, %function
main:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 96
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{fp, lr}
	add	fp, sp, #4
	sub	sp, sp, #96
	str	r0, [fp, #-96]
	str	r1, [fp, #-100]
	mov	r3, #0
	str	r3, [fp, #-8]
	b	.L21
.L47:
	ldr	r2, .L54
	ldr	r3, [fp, #-8]
	ldr	r3, [r2, r3, lsl #2]
	ldr	r1, .L54+4
	mov	r0, r3
	bl	expand
	mov	r3, #0
	str	r3, [fp, #-12]
	mvn	r3, #0
	str	r3, [fp, #-16]
	mov	r3, #0
	str	r3, [fp, #-20]
	b	.L22
.L25:
	ldr	r1, .L54+4
	ldr	r0, [fp, #-20]
	bl	byte_at
	mov	r3, r0
	strb	r3, [fp, #-41]
	ldrb	r3, [fp, #-41]	@ zero_extendqisi2
	cmp	r3, #59
	bne	.L23
	ldr	r3, [fp, #-20]
	str	r3, [fp, #-16]
	b	.L24
.L23:
	ldr	r3, [fp, #-20]
	add	r3, r3, #1
	str	r3, [fp, #-20]
.L22:
	ldr	r3, [fp, #-20]
	cmp	r3, #153
	ble	.L25
.L24:
	ldr	r3, [fp, #-16]
	cmn	r3, #1
	bne	.L26
	mov	r3, #1
	str	r3, [fp, #-12]
.L26:
	ldr	r3, [fp, #-12]
	mov	r0, r3
	bl	errStateCheck
	mov	r3, r0
	cmp	r3, #0
	bne	.L49
	ldr	r3, [fp, #-16]
	add	r3, r3, #85
	str	r3, [fp, #-48]
	ldr	r3, [fp, #-16]
	add	r3, r3, #5
	str	r3, [fp, #-24]
	b	.L29
.L32:
	ldr	r1, .L54+4
	ldr	r0, [fp, #-24]
	bl	byte_at
	mov	r3, r0
	strb	r3, [fp, #-63]
	ldrb	r3, [fp, #-63]	@ zero_extendqisi2
	cmp	r3, #57
	bls	.L30
	mov	r3, #2
	str	r3, [fp, #-12]
.L30:
	ldr	r3, [fp, #-12]
	mov	r0, r3
	bl	errStateCheck
	mov	r3, r0
	cmp	r3, #0
	bne	.L50
	ldr	r3, [fp, #-24]
	add	r3, r3, #5
	str	r3, [fp, #-24]
.L29:
	ldr	r2, [fp, #-24]
	ldr	r3, [fp, #-48]
	cmp	r2, r3
	blt	.L32
	ldr	r1, .L54+4
	ldr	r0, [fp, #-48]
	bl	byte_at
	mov	r3, r0
	cmp	r3, #61
	beq	.L33
	mov	r3, #3
	str	r3, [fp, #-12]
.L33:
	ldr	r3, [fp, #-12]
	mov	r0, r3
	bl	errStateCheck
	mov	r3, r0
	cmp	r3, #0
	bne	.L51
	ldr	r3, [fp, #-48]
	add	r3, r3, #5
	str	r3, [fp, #-28]
	b	.L35
.L37:
	ldr	r1, .L54+4
	ldr	r0, [fp, #-28]
	bl	byte_at
	mov	r3, r0
	strb	r3, [fp, #-62]
	ldrb	r3, [fp, #-62]	@ zero_extendqisi2
	cmp	r3, #57
	bls	.L36
	mov	r3, #4
	str	r3, [fp, #-12]
.L36:
	ldr	r3, [fp, #-28]
	add	r3, r3, #5
	str	r3, [fp, #-28]
.L35:
	ldr	r3, [fp, #-48]
	add	r3, r3, #54
	ldr	r2, [fp, #-28]
	cmp	r2, r3
	ble	.L37
	ldr	r3, [fp, #-12]
	mov	r0, r3
	bl	errStateCheck
	mov	r3, r0
	cmp	r3, #0
	bne	.L52
	ldr	r3, [fp, #-48]
	add	r3, r3, #55
	ldr	r1, .L54+4
	mov	r0, r3
	bl	byte_at
	mov	r3, r0
	cmp	r3, #63
	beq	.L39
	mov	r3, #5
	str	r3, [fp, #-12]
.L39:
	ldr	r3, [fp, #-12]
	mov	r0, r3
	bl	errStateCheck
	mov	r3, r0
	cmp	r3, #0
	bne	.L53
	ldr	r2, .L54+8
	mov	r1, #2
	mov	r0, #0
	bl	swi_lcd_string
	ldr	r2, .L54+12
	mov	r1, #3
	mov	r0, #0
	bl	swi_lcd_string
	ldr	r2, .L54+16
	mov	r1, #4
	mov	r0, #0
	bl	swi_lcd_string
	mov	r3, #0
	str	r3, [fp, #-32]
	b	.L41
.L42:
	ldr	r2, [fp, #-32]
	mov	r3, r2
	lsl	r3, r3, #2
	add	r2, r3, r2
	ldr	r3, [fp, #-16]
	add	r3, r2, r3
	add	r3, r3, #5
	str	r3, [fp, #-60]
	ldr	r1, .L54+4
	ldr	r0, [fp, #-60]
	bl	byte_at
	mov	r3, r0
	strb	r3, [fp, #-61]
	ldr	r3, [fp, #-32]
	add	r3, r3, #8
	ldrb	r2, [fp, #-61]	@ zero_extendqisi2
	mov	r1, #3
	mov	r0, r3
	bl	swi_lcd_char
	ldr	r3, [fp, #-32]
	add	r3, r3, #1
	str	r3, [fp, #-32]
.L41:
	ldr	r2, [fp, #-48]
	ldr	r3, [fp, #-16]
	sub	r3, r2, r3
	sub	r3, r3, #5
	ldr	r2, .L54+20
	smull	r1, r2, r3, r2
	asr	r2, r2, #1
	asr	r3, r3, #31
	sub	r3, r2, r3
	ldr	r2, [fp, #-32]
	cmp	r2, r3
	blt	.L42
	mov	r3, #0
	str	r3, [fp, #-36]
	b	.L43
.L44:
	ldr	r2, [fp, #-36]
	mov	r3, r2
	lsl	r3, r3, #2
	add	r2, r3, r2
	ldr	r3, [fp, #-48]
	add	r3, r2, r3
	add	r3, r3, #5
	str	r3, [fp, #-52]
	ldr	r1, .L54+4
	ldr	r0, [fp, #-52]
	bl	byte_at
	mov	r3, r0
	strb	r3, [fp, #-53]
	ldr	r3, [fp, #-36]
	add	r3, r3, #11
	ldrb	r2, [fp, #-53]	@ zero_extendqisi2
	mov	r1, #4
	mov	r0, r3
	bl	swi_lcd_char
	ldr	r3, [fp, #-36]
	add	r3, r3, #1
	str	r3, [fp, #-36]
.L43:
	ldr	r3, [fp, #-36]
	cmp	r3, #9
	ble	.L44
	b	.L28
.L49:
	nop
	b	.L28
.L50:
	nop
	b	.L28
.L51:
	nop
	b	.L28
.L52:
	nop
	b	.L28
.L53:
	nop
.L28:
	mov	r3, #0
	str	r3, [fp, #-40]
	b	.L45
.L46:
	ldr	r2, [fp, #-40]
	mov	r3, r2
	lsl	r3, r3, #2
	add	r2, r3, r2
	ldr	r3, [fp, #-16]
	add	r3, r2, r3
	ldr	r1, .L54+4
	mov	r0, r3
	bl	byte_at
	mov	r3, r0
	mov	r1, r3
	sub	r2, fp, #92
	ldr	r3, [fp, #-40]
	add	r3, r2, r3
	mov	r2, r1
	strb	r2, [r3]
	ldr	r3, [fp, #-40]
	add	r3, r3, #1
	str	r3, [fp, #-40]
.L45:
	ldr	r3, [fp, #-40]
	cmp	r3, #28
	ble	.L46
	sub	r3, fp, #92
	mov	r2, r3
	mov	r1, #0
	mov	r0, #0
	bl	swi_lcd_string
	ldr	r2, .L54+24
	mov	r1, #0
	mov	r0, #29
	bl	swi_lcd_string
	bl	swi_button_wait
	bl	swi_clear
	ldr	r3, [fp, #-8]
	add	r3, r3, #1
	str	r3, [fp, #-8]
.L21:
	ldr	r3, [fp, #-8]
	cmp	r3, #8
	bls	.L47
	mov	r3, #0
	mov	r0, r3
	sub	sp, fp, #4
	@ sp needed
	pop	{fp, lr}
	bx	lr
.L55:
	.align	2
.L54:
	.word	data
	.word	expanded
	.word	.LC16
	.word	.LC17
	.word	.LC18
	.word	1717986919
	.word	.LC19
	.size	main, .-main
	.ident	"GCC: (Arch Repository) 14.2.0"
