# exit: 0
	.text
	.extern printf
	.extern first, second
	.globl main
main:
	addi sp, sp, -16
	sw ra, 12(sp)
	li a1, 3
	add a1, a1, 5
	and a2, a1, 12
	or a2, a2, 1
	xor a3, a2, 3
	sll a4, a3, 4
	srl a5, a4, 1
	li a6, -8
	sra a6, a6, 1
	slt t0, a6, -3
	sltu t1, a1, 9
	add a6, a6, t0
	add a7, t1, t0
	lui a0, %hi(text)
	add a0, a0, %lo(text)
	move a7, a6
	move a6, a7
	call printf
	li a0, 0
	lw ra, 12(sp)
	add sp, sp, 16
	ret
	.data
text:
	.asciz "%d %d %d %d %d %d\n"
