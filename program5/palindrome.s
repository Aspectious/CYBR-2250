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
	.file	"palindrome.c"
	.text
	.syntax divided
	


@ ============================
@ Some glue logic for ARMsim
@ ============================
swi_open:        swi   0x66
                 mov   pc, lr

swi_close:       swi   68
                 mov   pc, lr

swi_read:        swi   0x6a
                 mov   pc, lr

swi_write:       swi   0x69
                 mov   pc, lr


	.arm
	.syntax unified
	.global	buffer
	.bss
	.align	2
	.type	buffer, %object
	.size	buffer, 100
buffer:
	.space	100
	.section	.rodata
	.align	2
.LC0:
	.ascii	"Z:\\home\\aspectious\\dev\\CYBR2250\\program5\\pali"
	.ascii	"ndrome_test_input.txt\000"
	.align	2
.LC1:
	.ascii	"I could not open the file...\012\000"
	.align	2
.LC2:
	.ascii	"Testing: \000"
	.align	2
.LC3:
	.ascii	"\012\000"
	.align	2
.LC4:
	.ascii	"Trimmed Buffer: \000"
	.align	2
.LC5:
	.ascii	"It IS!!!\012\012\000"
	.align	2
.LC6:
	.ascii	"Alas, no...\012\012\000"
	.text
	.align	2
	.global	main
	.syntax unified
	.arm
	.type	main, %function
main:
	@ Function supports interworking.
	@ args = 0, pretend = 0, frame = 152
	@ frame_needed = 1, uses_anonymous_args = 0
	push	{fp, lr}
	add	fp, sp, #4
	sub	sp, sp, #152
	str	r0, [fp, #-152]
	str	r1, [fp, #-156]
	mov	r1, #0
	ldr	r0, .L19
	bl	swi_open
	str	r0, [fp, #-24]
	ldr	r3, [fp, #-24]
	cmp	r3, #0
	bge	.L4
	ldr	r1, .L19+4
	mov	r0, #1
	bl	swi_write
	mov	r3, #1
	b	.L3
.L17:
	mov	r3, #1
	str	r3, [fp, #-8]
	ldr	r2, .L19+8
	ldr	r3, [fp, #-28]
	add	r3, r2, r3
	mov	r2, #0
	strb	r2, [r3]
	ldr	r1, .L19+12
	mov	r0, #1
	bl	swi_write
	ldr	r1, .L19+8
	mov	r0, #1
	bl	swi_write
	ldr	r1, .L19+16
	mov	r0, #1
	bl	swi_write
	mov	r3, #0
	str	r3, [fp, #-12]
	mov	r3, #0
	str	r3, [fp, #-16]
	b	.L5
.L10:
	ldr	r2, .L19+8
	ldr	r3, [fp, #-16]
	add	r3, r2, r3
	ldrb	r3, [r3]
	strb	r3, [fp, #-29]
	ldrb	r3, [fp, #-29]	@ zero_extendqisi2
	cmp	r3, #0
	bne	.L6
	sub	r2, fp, #144
	ldr	r3, [fp, #-12]
	add	r3, r2, r3
	mov	r2, #0
	strb	r2, [r3]
	b	.L7
.L6:
	ldrb	r3, [fp, #-29]	@ zero_extendqisi2
	cmp	r3, #96
	bls	.L8
	ldrb	r3, [fp, #-29]	@ zero_extendqisi2
	cmp	r3, #122
	bhi	.L8
	ldrb	r3, [fp, #-29]
	sub	r3, r3, #32
	and	r1, r3, #255
	sub	r2, fp, #144
	ldr	r3, [fp, #-12]
	add	r3, r2, r3
	mov	r2, r1
	strb	r2, [r3]
	ldr	r3, [fp, #-12]
	add	r3, r3, #1
	str	r3, [fp, #-12]
.L8:
	ldrb	r3, [fp, #-29]	@ zero_extendqisi2
	cmp	r3, #64
	bls	.L9
	ldrb	r3, [fp, #-29]	@ zero_extendqisi2
	cmp	r3, #90
	bhi	.L9
	sub	r2, fp, #144
	ldr	r3, [fp, #-12]
	add	r3, r2, r3
	ldrb	r2, [fp, #-29]
	strb	r2, [r3]
	ldr	r3, [fp, #-12]
	add	r3, r3, #1
	str	r3, [fp, #-12]
.L9:
	ldr	r3, [fp, #-16]
	add	r3, r3, #1
	str	r3, [fp, #-16]
.L5:
	ldr	r3, [fp, #-16]
	cmp	r3, #99
	ble	.L10
.L7:
	sub	r2, fp, #144
	ldr	r3, [fp, #-12]
	add	r3, r2, r3
	mov	r2, #0
	strb	r2, [r3]
	ldr	r1, .L19+20
	mov	r0, #1
	bl	swi_write
	sub	r3, fp, #144
	mov	r1, r3
	mov	r0, #1
	bl	swi_write
	ldr	r1, .L19+16
	mov	r0, #1
	bl	swi_write
	ldr	r3, [fp, #-12]
	lsr	r2, r3, #31
	add	r3, r2, r3
	asr	r3, r3, #1
	str	r3, [fp, #-36]
	mov	r3, #0
	str	r3, [fp, #-20]
	b	.L11
.L14:
	ldr	r3, [fp, #-12]
	sub	r2, r3, #1
	ldr	r3, [fp, #-20]
	sub	r3, r2, r3
	str	r3, [fp, #-40]
	sub	r2, fp, #144
	ldr	r3, [fp, #-20]
	add	r3, r2, r3
	ldrb	r3, [r3]
	strb	r3, [fp, #-41]
	sub	r2, fp, #144
	ldr	r3, [fp, #-40]
	add	r3, r2, r3
	ldrb	r3, [r3]
	strb	r3, [fp, #-42]
	ldrb	r2, [fp, #-41]	@ zero_extendqisi2
	ldrb	r3, [fp, #-42]	@ zero_extendqisi2
	cmp	r2, r3
	beq	.L18
	mov	r3, #0
	str	r3, [fp, #-8]
	b	.L13
.L18:
	nop
.L13:
	ldr	r3, [fp, #-20]
	add	r3, r3, #1
	str	r3, [fp, #-20]
.L11:
	ldr	r2, [fp, #-36]
	ldr	r3, [fp, #-20]
	cmp	r2, r3
	bge	.L14
	ldr	r3, [fp, #-8]
	cmp	r3, #0
	beq	.L15
	ldr	r3, .L19+24
	b	.L16
.L15:
	ldr	r3, .L19+28
.L16:
	mov	r1, r3
	mov	r0, #1
	bl	swi_write
.L4:
	mov	r2, #99
	ldr	r1, .L19+8
	ldr	r0, [fp, #-24]
	bl	swi_read
	str	r0, [fp, #-28]
	ldr	r3, [fp, #-28]
	cmp	r3, #0
	bgt	.L17
	ldr	r0, [fp, #-24]
	bl	swi_close
	mov	r3, #0
.L3:
	mov	r0, r3
	sub	sp, fp, #4
	@ sp needed
	pop	{fp, lr}
	bx	lr
.L20:
	.align	2
.L19:
	.word	.LC0
	.word	.LC1
	.word	buffer
	.word	.LC2
	.word	.LC3
	.word	.LC4
	.word	.LC5
	.word	.LC6
	.size	main, .-main
	.ident	"GCC: (Arch Repository) 14.2.0"
