# exit: 0
	.text
	.extern printf
	.globl main
main:
	subq $8, %rsp
	movl $5, %eax
	movl $9, %ecx
	lock; cmpxchgl %ecx, count(%rip)
	lock
	addl $1, count(%rip)
	leaq text(%rip), %rsi
	leaq copy(%rip), %rdi
	movl $6, %ecx
	rep; movsb
	leaq shape(%rip), %rdi
	movl count(%rip), %esi
	leaq copy(%rip), %rdx
	xorl %eax, %eax
	call printf
	xorl %eax, %eax
	addq $8, %rsp
	rep; ret
	.data
count:
	.long 5
text:
	.asciz "moved"
shape:
	.asciz "%d %s\n"
	.bss
copy:
	.zero 16
