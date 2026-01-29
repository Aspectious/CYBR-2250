	@ ======================================
	@
	@  CYBR 2250 - Program 1
	@  Written by Griffin Siebert
	@  1/29/2026
	@
	@ ======================================

	.text
	
_start:	
	ldr	r1, =dispvals	@ Load address of values into register

loop:	
	mov	r0, #0		@ Set and get number from stdin
	swi	0x6c
	
	add 	r2, r1, r0		@ add number to address to get offset for byte
	ldrb	r0, [r2]		@ load said byte to r0
	swi	0x200		@ Display 7-segment in formation from byte
	b	loop		@ Do not pass go do not collect two hundred dollars

	.data
	
	@ I did the math to figure out which combination of OR-ing bytes makes each number on the display
	@ This way I can just have a couple words of memory and iterate through each byte from an offset to
	@ display the right value.
	@ 0: 11101101 - 0xED
	@ 1: 01100000 - 0x60
	@ 2: 11001110 - 0xCE
	@ 3: 11101010 - 0xEA
	@ 4: 01100011 - 0x63
	@ 5: 10101011 - 0xAB
	@ 6: 10101111 - 0xAF
	@ 7: 11100001 - 0xE1
	@ 8: 11101111 - 0xEF
	@ 9: 11101011 - 0xEB
	@
	@ I did notice on my first run-through that I accidentally put the words in big endian order.
	@ Luckily it was a quick fix!

dispvals:	
	.word	0xEACE60ED
	.word	0xE1AFAB63
	.word	0x0000EBEF
