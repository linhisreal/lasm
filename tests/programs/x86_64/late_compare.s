# exit: 5
	.text
	.globl main
main:
	subq $24, %rsp
	movl $5, %esi
	cmpl $1, %edi
	jne .L8
	movabsq $4607182418800017408, %rax
	movq %rax, %xmm0
	jmp .L69
.L8:
	movq %rsi, %xmm0
.L69:
	ucomisd .LC0(%rip), %xmm0
	movsd .LC1(%rip), %xmm2
	jb .L72
	movsd .LC2(%rip), %xmm1
	ucomisd %xmm0, %xmm1
	jb .L72
	xorpd %xmm2, %xmm2
	addsd %xmm0, %xmm2
.L72:
	cvttsd2si %xmm2, %eax
	addl $4, %eax
	addq $24, %rsp
	ret
	.data
.LC0: .quad 0xc33eb208c2dc0000
.LC1: .quad 0x4008000000000000
.LC2: .quad 0x433eb208c2dc0000
