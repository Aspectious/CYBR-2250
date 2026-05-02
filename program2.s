
	@-----------------------------------------------@
	@						@
	@	CYBR 2250: Program 2			@
	@	Written by Griffin S			@
	@	2/10/2026				@
	@						@
	@	This program aims to simulate		@
	@	a garage door in ARMSim via the		@
	@	Embest board plug-in.			@
	@						@
	@-----------------------------------------------@
	
	.text
RUN:
	LDR	r2, =msg

	SWI	0x204

MainLoop:
	


@ Wait (Delay:r2) waiting for certain ms. Ripped from Documentation on ARMSim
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
	

pollbtn:



HALT:	
	SWI	0x11

	.data

msg:	.ascii	"Garage code: 4 3 4 0\n"

code:	.word	0x10F4

waittime:.word	0x0BB8

matches:.word	0x00200100 
	.word	0x00020004 
	.word	0x00100020
	.word	0x00400100
	.word	0x02000400
	.word	0x10004000 
	@ Correponds to the desired buttons of 0,1,2,3,4,5,6,7,8,9,UP,DuN


