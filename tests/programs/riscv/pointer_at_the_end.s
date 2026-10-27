# exit: 7
	.text
	.globl main
main:
	addi sp, sp, -16
	la t0, thing
	sw t0, 12(sp)
	addi a0, sp, 12
	lw a0, 0(a0)
	lw a0, 8(a0)
	addi sp, sp, 16
	ret
	.data
thing:
	.word 1, 2, 7
