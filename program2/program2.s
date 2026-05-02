
	@-----------------------------------------------
	@						
	@	CYBR 2250: Program 2			
	@	Written by Griffin S			
	@	2/10/2026				
	@						
	@	This program aims to simulate		
	@	a garage door in ARMSim via the		
	@	Embest board plug-in.			
	@						
	@-----------------------------------------------
	

@	I had a lot of different ways to approach this in my mind
@	I eventually sretettled with iterating through a block of memory
@	to match the buttons pressed with, while keeping track of
@	the current combination and number of buttons pressed.

	.text
RUN:
	@ Setups the Display and lights the right LED. 
	LDR	r2, =msg
	SWI	0x204
	MOV	r0, #1
	SWI	0x201
	
	@ Reset Registers for Main Loop
	MOV r2, #0
	MOV r0, #0

	@ r4 Holds the State of the Door. 
	@ 0x00 = Changing, 0x01 = Closed, 0x02 = Open
	@ Sets door as closed.
	MOV r4, #1

MainLoop:
	bl PollButton
	
	@ Here, r1 stores the number of digits pressed.
	@ If UP/DN is pressed, or the number of existing digits is 4,
	@ It resets back to zero.
	cmp r1, #4
	beq doCheckCode
	cmp r0, #9
	bhi doCheckCode


	@ Here, if the code is not checked, we add it to the existing code.
	@ We do this by multiplying the existing code (r2) by ten and adding
	@ the new button.

	MOV r3, #10
	MUL r2, r2, r3
	ADD r2, r0

	b MainLoop

@ doCheckCode (r2:code, r0:lastcharacter) -> void
@ Checks the garage door code. If it is too short or incorrect it does nothing.
@ If the user attempts to make the processor do what it has already done,
@ It throws a hissy fit.
@ Alternatively, if all is well, the processor does its job.
doCheckCode:
	stmfd sp!, {r1,r3,lr}
	
	cmp r4, #1	@ If door is currently down, check if user wants door to close
	beq checkDn
	cmp r4, #2	@ Same goes for if it is up.
	beq checkUp
checkUp:
	cmp r0, #10
	bleq throwHissyFit	@ Throw a hissy fit

	bl checkContinue
	
	@ Continues with Closing of Door
	mov r0, #0
	swi 0x201
	ldr r2, =waittime
	ldr r2, [r2]
	bl Wait
	mov r0, #1
	swi 0x201
	mov r4, #1
	b checkClear

checkDn:
	cmp r0, #11
	bleq throwHissyFit	@ Same for checkUp

	bl checkContinue
	
	@ Continues with Opening of Door
	mov r0, #0
	swi 0x201			@ Light up nothing
	ldr r2, =waittime
	ldr r2, [r2]
	bl Wait
	mov r0, #2
	swi 0x201
	mov r4, #2
	b checkClear


checkContinue:
	ldr r1, =code
	ldrh r1, [r1]	@ Loads the actual code from memory

	cmp r2, r1	@ Checks to see if the code does match
	bxeq lr		@ If true, jump back to filter address
			@ Otherwise, set r2 back to 0 alongside the saved r1
checkClear:
	ldmfd sp!, {r1,r3,lr}
			@ Load Saved values, overwrite r1, and return
	mov r1, #0
	mov r2, #0
	b MainLoop



@ throwHissyFit (void) -> void
@ Throws a hissy fit over the user not having the cognative ability to see
@ that they are trying to open or close a door that is already open or closed
@ (Respectfully)
@ Alternates lights every half second for a total of three seconds, then
@ proceeds to return to the previous state.
throwHissyFit:
	stmfd sp!, {r0-r3,lr}
	ldr r2, =flasht
	ldr r2, [r2]
	@ Preps waiting time to 500ms

	mov r0, #2
	swi 0x201
	@ R for 500ms
	bl Wait

	mov r0, #1
	swi 0x201
	bl Wait
	@ L for 500 ms

	mov r0, #2
	swi 0x201
	bl Wait

	mov r0, #1
	swi 0x201
	bl Wait

	mov r0, #2
	swi 0x201
	bl Wait

	mov r0, #1
	swi 0x201
	bl Wait

	@ Reload from stack
	ldmfd sp!, {r0-r3, lr}
	
	@ Fix from hissy fit
	mov r0, r4
	swi 0x201

	b checkClear
	@ Ignore all other checks and return back to blank


@ PollButton (void) -> int32:r0 
@ Waits for any button to be pressed on the keypad,
@ and then matches the resulting WORD against a block of memory.
@ The index of the match is returned as the index of the button pressed.
@ I got the idea to use the store/load multiples from the wait function
@ reference I "borrowed" from the ARMSim User Manual.
PollButton:
	stmfd sp!, {r1-r3,lr}
	@ Stores these four registers' values in the stack.
	@ These registers are used in this function and
	@ will be popped back upon exchange.
PollButtonLoopJump:
	@ Used in case the button cannot be decoded to jump back into the loop
	mov r0, #0
PollButtonLoop:
	swi	0x203	@ Stores Result in r0
	cmp r0, #0	@ Check if is equal to 0x00
	beq PollButtonLoop	@ If so, Branch and loop.
PollButtonEndLoop:
	ldr r1, =matches @ Loads address
	mov r2, #0	 @ Ensures that we start at the first word in the block
MatchLoop:
	@ Checks if pointer is outside of the block (+12 hwords)
	@ if so, branch back to the loop.
	cmp r2, #12
	bge	PollButtonLoop
	
	add r3, r1, r2
	add r3, r3, r2	@Ensures we are shifting by four bytes (One hword)
	ldrh r3, [r3, #0]
	@ Loads the value selected in the pointer
	cmp r0, r3 @ Compares the values to the values at the pointer
	beq MatchLoopEnd
	@ Jumps if there is a match
	add r2, #1
	b MatchLoop
	@ Otherwise Loops
MatchLoopEnd:
	mov r0, r2
	@ Saves our Index in r0

	ldmfd sp!, {r1-r3,pc}
	@ Loads registers from the stack pointers and loads 
	@ the lr stored to the program counter, saving us a branch.


@ Wait (Delay:r2) -> void 
@ Waits for a certain ms. Ripped from Documentation on ARMSim
Wait:
	stmfd sp!, {r0-r1,lr}
	swi	0x6d
	mov r1, r0
WaitLoop:
	swi 0x6d
	subs r0, r0, r1
	rsblt r0, r0, #0
	cmp r0, r2
	blt WaitLoop
WaitDone:
	ldmfd sp!, {r0-r1,pc}
HALT:	
	@SWI	0x11

	.data
code:	
	.word	0x10F4
	@ Serves as the actual combination to check against

waittime:
	.word	0x0bb8
	@ Address of the number 3000, used when I couldn't express it as an immediate value.
flasht:
	.word	0x01F4

matches:
	.word	0x00012000	@ 0 and 1 (2000, 0001)
	.word	0x00040002	@ 2 and 3 (0002, 0004)
	.word	0x00200010 	@ 4 and 5 (0010, 0020)
	.word	0x01000040 	@ 6 and 7 (0040, 0100)
	.word	0x04000200	@ 8 and 9 (0200, 0400)
	.word	0x40001000 	@ Up/Down (1000, 4000)
	@ Correponds to the desired buttons of 0,1,2,3,4,5,6,7,8,9,UP,DN.
msg:
	.ascii "Garage code: 4 3 4 0\n"
	@ Text to render

