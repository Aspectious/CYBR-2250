	@ ------------------------------------- @
	@	support.s			@
	@	Written by Griffin Siebert	@

	@---------------------------------------@

	.text


@ void lcd(const int col, const int row, const char ch)
@ Prints a single character to the display at the given coordinates.
	.global lcd
	.type lcd, %function
lcd:
	SWI 0x207
	mov pc, lr







@ void expand(const char[] hex, char[] binstring) 
@ Converts any 40-character ascii string into its' 160-character binary counterpart, returned as an ascii string.
@ Takes in Registers r0 and r1 for hex and binstring.
	.global expand 
	.type expand, %function
expand:
	stmfd	sp!,	{r2-r6,lr}	@ Saves other values in these registers that we will be using
	
	@ r2 handles the pointer offset for memory operations. LSL it by two for the offset for the binstring.
	mov r2, #0

	@ ------------------------------------------------------- @
	@ Fun fact, initially I had planned my expand code around @
	@ handling both halves of the byte at the same time,	  @
	@ which set me back miles during implementation, A 	  @
	@ Major contributor to this assignments tardiness.	  @
	@							  @
	@ Sometimes, the best solution to a problem is the        @
	@ easiest one. 						  @
	@ ------------------------------------------------------- @

exp_loop:
	cmp r2, #40 @ Check for loop condition
	beq exp_loop_end


	@ Load the half-byte into r3 (Offset by r2), then LSR by 4
	ldrb r3, [r0, r2]
	@lsr r3, #4

	@ Now subtract the value in r3 by 0x30 to convert its ascii representation into roughly a numerical one
	sub r3, #0x30

	@ From here, we index the number against the magical WORDS OF MEMORY in data section
	@ (Also a quick loading of its address into r4, as we cant use immediate addressing)
	ldr r4, =bitstring_map

	@ And now, we just reload our entire word value into r3 with the former r3 as an offset away from the address in r4. Magical!
	lsl r3, #2
	ldr r3, [r4, r3]

	@ And Lastly, we combine all our previous work to write the word into its corresponding position in the array, offset from r1.
	@ Make sure to re-use r4 as the result of the new shifted change, as we need to with a shift by value BEFORE storing the word.
	lsl r4, r2, #2 @ Mult by 4, effectively
	str r3, [r1, r4]
	
	@ Tada! Now we check if we are at position 40 (Actually 39), and if not, then loop.
	Add r2, #1
	b exp_loop

exp_loop_end:
	@ Wow! We are done! Now let's restore our registers and continue execution.
	ldmfd sp!,	{r2-r6,pc}	@ Reloads saved values and jumps to lr. 






@ char byte_at

	.global byte_at
	.type byte_at, %function
byte_at:
	stmfd sp!, {r2-r4,lr} @ Store important registers

	@ Load the byte value of the array pointer shifted to the index position. ldrb does not require alignment, so this works 
	ldrb r2, [r1, r0]
	
	@ Now bit-shift it right by three so that we have the data inside the byte aligned properly
	lsr r2, #3

	@ I thought about multiple ways to check each bit, but ultimately decided on using TST and a mask for the four bits and counting the number on.
	MOV	r3, #0
	addne	r3, r3, #1
	tst	r2, #1
	addne	r3, r3, #1
	tst	r2, #2
	addne	r3, r3, #1
	tst	r2, #4
	addne	r3, r3, #1
	TST r2, #8

	@ Now we can just AND the r3 register by 1 to check if the number of bits are even or not. 
	@ If the value of the fifth bit does not match then we return "E". Otherwise keep going.
	AND r3, r3, #1 @ Sets r3 to whether r3 is even or not
	LSL r3, #4     @ Shift left by 4 to align with value in r2
	AND r4, r2, #16 @ Get the masked value of the fifth bit
	cmp r3, r4	@ Check whether they are equal
	beq vat_noerr 	@ Jump to finishing instructions if they match, otherwise set r3 to ascii "e" and jump to end

	mov r0, #69 @ Set r0 to error letter
	b vat_end    @ Jump to end
	
vat_noerr:
	@ Lets parse the value of those four bits into an integer, as then we can add thirty to it and its offsets matches the ascii table.
	@ Saves us the step of hardcoding values, but we need to test each bit again.
	@ Correction, I am just going to AND the register with a mask of 0x0F as it should let the register should just be an integer
	AND r2, r2, #15
	ADD r2, r2, #0x30
	mov r0, r2
vat_end:
	ldmfd sp!, {r2-r4,pc}
	





	
	@ == WORDS OF MEMORY (The most powerful kind) ==
	.data
	
	@ I decided to just use an ascii table subtracted by 30 (hex) and with a gap 
	@ It took an embarassingly long time to come to this solution after rethinking
	@ the entire project.
bitstring_map:
	.byte 0x30, 0x30, 0x30, 0x30 @	x00
	.byte 0x30, 0x30, 0x30, 0x31 @	x01
	.byte 0x30, 0x30, 0x31, 0x30 @	x02
	.byte 0x30, 0x30, 0x31, 0x31 @	x03
	.byte 0x30, 0x31, 0x30, 0x30 @	x04
	.byte 0x30, 0x31, 0x30, 0x31 @	x05
	.byte 0x30, 0x31, 0x31, 0x30 @	x06
	.byte 0x30, 0x31, 0x31, 0x31 @	x07
	.byte 0x31, 0x30, 0x30, 0x30 @	x08
	.byte 0x31, 0x30, 0x30, 0x31 @	x09
	.word 0x00000000 @	x0A
	.word 0x00000000 @ 	x0B
	.word 0x00000000 @	x0C
	.word 0x00000000 @	x0D
	.word 0x00000000 @	x0E
	.word 0x00000000 @	x0F
	.word 0x00000000 @	x10
	.byte 0x31, 0x30, 0x31, 0x30 @	x11
	.byte 0x31, 0x30, 0x31, 0x31 @	x12
	.byte 0x31, 0x31, 0x30, 0x30 @	x13
	.byte 0x31, 0x31, 0x30, 0x31 @	x14
	.byte 0x31, 0x31, 0x31, 0x30 @ 	x15
	.byte 0x31, 0x31, 0x31, 0x31 @	x16
