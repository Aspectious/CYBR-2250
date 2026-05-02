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
	stmfd sp!, {r2-r5,lr} @ Store important registers

	@ My approach involves parsing the four bytes afterwards by addition, and incrementing a counter for a count. 
	@ Then I can just check the least significant bit to see if they are odd or even.
	mov r2, #0 @ Going to handle the int representation of the four bytes
	mov r3, #0 @ Buffer to load into
	mov r4, #0 @ Going to store the count of how many bits are set.
	add r5, r0, r1 @ Create a pointer that is offset by r0 from the address in r1

	ldrb r3, [r5, #1] @Load first byte after (8ths place)
	cmp r3, #0x31 @ Check if byte is a one
	addeq r2, r2, #8 @ Add 8 to r2 if so
	addeq r4, r4, #1 @ And increment r4 if the bit is set

	@ And now we repeat for the remaining bytes.

	ldrb r3, [r5, #2]
	cmp r3, #0x31
	addeq r2, r2, #4
	addeq r4, r4, #1

	ldrb r3, [r5, #3]
	cmp r3, #0x31
	addeq r2, r2, #2
	addeq r4, r4, #1
	
	ldrb r3, [r5, #4]
	cmp r3, #0x31
	addeq r2, r2, #1
	addeq r4, r4, #1

	@ Now we can use that byte's value, given that the value of the byte at [r5] is correct.

	@ Also, Now we can just AND the r4 register by 1 to check if the number of bits are even or not. 

	@ If the value of the first bit does not match then we return "E". Otherwise keep going.
	AND r4, r4, #1 @ Sets r3 to whether r3 is even or not
	@ Note: This sets the value to 0 if they are even and 1 if not, which is the inverse of what we want
	@ I fixed this by just using a compare and two move instructions
	cmp r4, #0
	moveq r4, #1
	movne r4, #0

	mov r3, #0
	ldrb r3, [r5] @ Now Lets check what the bit is set to (Stored as one or zero in r3)
	cmp r3, #0x31
	moveq r3, #1
	movne r3, #0

	cmp r3, r4    @ And finally we check the two bits to see if they match
	beq vat_noerr 	@ Jump to finishing instructions if they match, otherwise set r3 to ascii "e" and jump to end

	mov r0, #0x45  @ Set r0 to error letter
	b vat_end    @ Jump to end
	
vat_noerr:
	@ Lets add thirty (in hex) to our parsed value so that they match with an ascii value, and we can return it safely.
	add r2, r2, #0x30
	mov r0, r2
vat_end:
	ldmfd sp!, {r2-r5,pc}
	





	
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
