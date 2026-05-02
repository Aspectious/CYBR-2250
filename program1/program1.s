	@ ======================================
	@
	@  CYBR 2250 - Program 1
	@  Written by Griffin Siebert
	@  1/29/2026
	@
	@  This program aims to update a single
	@  seven-segment display based on an
	@  integer read from stdin. Does not
	@  check for or handle invalid input.
	@  Designed for integers between 0-9.
	@
	@ ======================================


	.text
_start:
	ldr	r1, =dispvals	@ Load address of values into register

loop:
	mov	r0, #0		@ Set file handler to 0 and read number from stdin
	swi	0x6c

	add 	r2, r1, r0		@ add number to address to get the offset where byte is
	ldrb	r0, [r2]		@ load said byte from the offset to r0
	swi	0x200		@ Display 7-segment in formation from byte
	b	loop		@ Go directly to loop - Do not pass go and do not collect two hundred dollars

	.data

	@ I did the math to figure out which combination of OR-ing bytes makes each number on the display
	@ This way I can just have a couple words of memory and iterate through each byte by an offset to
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
	@ a: 11100111 - 0xE7
	@ b: 00101111 - 0x2F
	@ c: 10001101 - 0x8D
	@ d: 01101110 - 0x6E
	@ e: 10001111 - 0x8F
	@ f: 10000111 - 0x87
	@ I did notice on my first run-through that I accidentally put the words in big endian order.
	@ Luckily it was a quick fix!

dispvals:
	.word	0xEACE60ED
	.word	0xE1AFAB63
	.word	0x2FE7EBEF
	.word	0x878F6E8D
