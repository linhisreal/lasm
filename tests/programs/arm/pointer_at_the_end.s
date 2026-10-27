# exit: 7
	.text
	.globl main
main:
	sub sp, sp, #16
	ldr r1, =thing
	str r1, [sp, #12]
	add r0, sp, #12
	ldr r0, [r0]
	ldr r0, [r0, #8]
	add sp, sp, #16
	bx lr
	.data
thing:
	.word 1, 2, 7
