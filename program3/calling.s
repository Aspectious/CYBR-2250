	.cpu arm7tdmi
	.eabi_attribute 20, 1
	.eabi_attribute 21, 1
	.eabi_attribute 23, 3
	.eabi_attribute 24, 1
	.eabi_attribute 25, 1
	.eabi_attribute 26, 1
	.eabi_attribute 30, 6
	.eabi_attribute 34, 0
	.eabi_attribute 18, 4
	.file	"calling.c"
	.text
	.comm	expanded,161,4
	.align	2
	.global	main
	.arch armv4t
	.syntax unified
	.arm
	.fpu softvfp
	.type	main, %function
main:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 8
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{r4, r5, fp, lr}
	add	fp, sp, #12
	sub	sp, sp, #8
	str	r0, [fp, #-16]
	str	r1, [fp, #-20]
	ldr	r3, .L7
	mov	r2, #0
	str	r2, [r3]
	b	.L2
.L5:
	ldr	r3, .L7
	ldr	r3, [r3]
	ldr	r2, .L7+4
	ldr	r3, [r2, r3, lsl #2]
	ldr	r1, .L7+8
	mov	r0, r3
	bl	expand
	ldr	r3, .L7+12
	mov	r2, #0
	str	r2, [r3]
	b	.L3
.L4:
	ldr	r3, .L7+12
	ldr	r4, [r3]
	ldr	r3, .L7
	ldr	r3, [r3]
	lsl	r5, r3, #1
	ldr	r3, .L7+12
	ldr	r3, [r3]
	lsl	r3, r3, #2
	ldr	r1, .L7+8
	mov	r0, r3
	bl	byte_at
	mov	r3, r0
	mov	r2, r3
	mov	r1, r5
	mov	r0, r4
	bl	lcd
	ldr	r3, .L7+12
	ldr	r3, [r3]
	add	r3, r3, #1
	ldr	r2, .L7+12
	str	r3, [r2]
.L3:
	ldr	r3, .L7+12
	ldr	r3, [r3]
	cmp	r3, #38
	ble	.L4
	ldr	r3, .L7
	ldr	r3, [r3]
	add	r3, r3, #1
	ldr	r2, .L7
	str	r3, [r2]
.L2:
	ldr	r3, .L7
	ldr	r3, [r3]
	cmp	r3, #4
	ble	.L5
	mov	r3, #0
	mov	r0, r3
	sub	sp, fp, #12
	@ sp needed
	pop	{r4, r5, fp, lr}
	bx	lr
.L8:
	.align	2
.L7:
	.word	i.4035
	.word	data.4037
	.word	expanded
	.word	j.4036
	.size	main, .-main
	.bss
	.align	2
i.4035:
	.space	4
	.size	i.4035, 4
	.section	.rodata
	.align	2
.LC0:
	.ascii	"4B210849CE7310842084216845326507CA0FF924\000"
	.align	2
.LC1:
	.ascii	"9AE68266A7387339C048A91A1CC2683E66727D16\000"
	.align	2
.LC2:
	.ascii	"A9C885CC95B1D02C9D04692B639113C8A1F21EA7\000"
	.align	2
.LC3:
	.ascii	"2556811CF580B33410F6CD50D14021393243CFF5\000"
	.align	2
.LC4:
	.ascii	"B216114C95B1D1908A64AD8ED08A64AD8E2993E1\000"
	.data
	.align	2
	.type	data.4037, %object
	.size	data.4037, 20
data.4037:
	.word	.LC0
	.word	.LC1
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.bss
	.align	2
j.4036:
	.space	4
	.size	j.4036, 4
	.ident	"GCC: (GNU Tools for Arm Embedded Processors 8-2018-q4-major) 8.2.1 20181213 (release) [gcc-8-branch revision 267074]"
