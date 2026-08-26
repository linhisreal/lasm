	.file	"protect.c"
	.text
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC7:
	.string	"%ld\n"
.LC8:
	.string	"%c%c%c\n"
.LC9:
	.string	"%ld %ld\n"
.LC10:
	.string	"%d\n"
.LC11:
	.string	"%d %c\n"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB1:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	movl	$34, %r10d
	xorl	%r9d, %r9d
	movl	$9, %eax
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	movq	$-1, %r8
	xorl	%edi, %edi
	movl	$16384, %esi
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	movl	$3, %edx
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$40, %rsp
	.cfi_def_cfa_offset 96
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	movdqa	.LC0(%rip), %xmm2
	movdqa	.LC2(%rip), %xmm7
	movq	%rax, %rbx
	leaq	16384(%rax), %rdx
	movdqa	.LC3(%rip), %xmm6
	movdqa	.LC4(%rip), %xmm5
	movdqa	.LC5(%rip), %xmm3
	movdqa	.LC6(%rip), %xmm4
	movdqa	.LC1(%rip), %xmm8
	.p2align 4,,10
	.p2align 3
.L2:
	movdqa	%xmm2, %xmm9
	addq	$16, %rax
	paddd	%xmm8, %xmm2
	movdqa	%xmm9, %xmm10
	movdqa	%xmm9, %xmm0
	movdqa	%xmm9, %xmm1
	paddd	%xmm7, %xmm10
	punpcklwd	%xmm10, %xmm0
	punpckhwd	%xmm10, %xmm1
	movdqa	%xmm0, %xmm10
	punpcklwd	%xmm1, %xmm0
	punpckhwd	%xmm1, %xmm10
	movdqa	%xmm9, %xmm1
	paddd	%xmm5, %xmm9
	paddd	%xmm6, %xmm1
	punpcklwd	%xmm10, %xmm0
	movdqa	%xmm1, %xmm10
	psrlw	$12, %xmm0
	punpcklwd	%xmm9, %xmm1
	punpckhwd	%xmm9, %xmm10
	movdqa	%xmm1, %xmm9
	pand	%xmm3, %xmm0
	punpckhwd	%xmm10, %xmm9
	punpcklwd	%xmm10, %xmm1
	punpcklwd	%xmm9, %xmm1
	psrlw	$12, %xmm1
	pand	%xmm3, %xmm1
	packuswb	%xmm1, %xmm0
	paddb	%xmm4, %xmm0
	movups	%xmm0, -16(%rax)
	cmpq	%rax, %rdx
	jne	.L2
	movl	$10, %ebp
	leaq	1(%rbx), %rdi
	xorl	%r10d, %r10d
	xorl	%r9d, %r9d
	movl	$4096, %r14d
	movl	$1, %r12d
	movq	$-1, %r8
	movq	%rbp, %rax
	movq	%r14, %rsi
	movq	%r12, %rdx
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	leaq	.LC7(%rip), %r13
	movq	%rax, %rsi
	xorl	%eax, %eax
	movq	%r13, %rdi
	call	printf@PLT
	xorl	%r10d, %r10d
	xorl	%r9d, %r9d
	movq	%rbp, %rax
	leaq	4096(%rbx), %rdi
	movq	$-1, %r8
	movq	%r14, %rsi
	xorl	%edx, %edx
	movq	%rdi, 8(%rsp)
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	movl	$3, %r15d
	movq	%rax, %rsi
	movq	%r13, %rdi
	xorl	%eax, %eax
	call	printf@PLT
	movq	8(%rsp), %rsi
	xorl	%r10d, %r10d
	xorl	%r9d, %r9d
	movq	$-1, %r8
	movq	%r12, %rax
	movq	%r12, %rdi
	movq	%r15, %rdx
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	movq	%rax, %rsi
	movq	%r13, %rdi
	xorl	%eax, %eax
	call	printf@PLT
	movq	8(%rsp), %rdi
	xorl	%r10d, %r10d
	xorl	%r9d, %r9d
	movq	$-1, %r8
	movq	%rbp, %rax
	movq	%r14, %rsi
	movq	%r12, %rdx
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	movq	%rax, %rsi
	movq	%r13, %rdi
	xorl	%eax, %eax
	call	printf@PLT
	movsbl	8192(%rbx), %ecx
	xorl	%eax, %eax
	movsbl	4096(%rbx), %edx
	movsbl	4095(%rbx), %esi
	leaq	.LC8(%rip), %rdi
	call	printf@PLT
	xorl	%r10d, %r10d
	xorl	%r9d, %r9d
	movq	%r14, %rsi
	leaq	8192(%rbx), %rax
	movq	$-1, %r8
	xorl	%edx, %edx
	movq	%rax, %rcx
	movl	$11, %eax
	movq	%rcx, 16(%rsp)
	movq	%rcx, %rdi
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	movq	%rax, %rsi
	movq	%r13, %rdi
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%r10d, %r10d
	xorl	%r9d, %r9d
	movl	$5, %esi
	leaq	12288(%rbx), %rdi
	movq	$-1, %r8
	movq	%rbp, %rax
	movq	%r15, %rdx
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	movl	$12288, %esi
	movq	%rax, 24(%rsp)
	movq	%rbx, %rdi
	movq	%rbp, %rax
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	movq	24(%rsp), %rdx
	movq	%rax, %rsi
	leaq	.LC9(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	movq	8(%rsp), %rdi
	xorl	%r10d, %r10d
	xorl	%r9d, %r9d
	movq	$-1, %r8
	movq	%rbp, %rax
	movq	%r12, %rsi
	movq	%r15, %rdx
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	movq	%rax, %rsi
	movq	%r13, %rdi
	xorl	%eax, %eax
	call	printf@PLT
	movq	16(%rsp), %rdi
	xorl	%r9d, %r9d
	movq	%r14, %rsi
	movb	$122, 4096(%rbx)
	movl	$50, %r10d
	movl	$9, %eax
	movq	%r12, %rdx
	movq	$-1, %r8
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	xorl	%esi, %esi
	leaq	.LC10(%rip), %r14
	cmpq	%rax, %rdi
	sete	%sil
	movq	%r14, %rdi
	xorl	%eax, %eax
	call	printf@PLT
	movsbl	4096(%rbx), %edx
	movsbl	8192(%rbx), %esi
	xorl	%eax, %eax
	leaq	.LC11(%rip), %rdi
	call	printf@PLT
	xorl	%r10d, %r10d
	xorl	%r9d, %r9d
	movq	%rbp, %rax
	movq	$-1, %r8
	leaq	page(%rip), %rdi
	movq	%r12, %rsi
	movq	%r12, %rdx
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	movq	%rax, %rsi
	movq	%r13, %rdi
	xorl	%eax, %eax
	call	printf@PLT
	movsbl	page(%rip), %esi
	movq	%r14, %rdi
	xorl	%eax, %eax
	movb	$7, 4096+page(%rip)
	addl	$7, %esi
	call	printf@PLT
	addq	$40, %rsp
	.cfi_def_cfa_offset 56
	xorl	%eax, %eax
	popq	%rbx
	.cfi_def_cfa_offset 48
	popq	%rbp
	.cfi_def_cfa_offset 40
	popq	%r12
	.cfi_def_cfa_offset 32
	popq	%r13
	.cfi_def_cfa_offset 24
	popq	%r14
	.cfi_def_cfa_offset 16
	popq	%r15
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.local	page
	.comm	page,8192,4096
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC0:
	.long	0
	.long	1
	.long	2
	.long	3
	.align 16
.LC1:
	.long	16
	.long	16
	.long	16
	.long	16
	.align 16
.LC2:
	.long	4
	.long	4
	.long	4
	.long	4
	.align 16
.LC3:
	.long	8
	.long	8
	.long	8
	.long	8
	.align 16
.LC4:
	.long	12
	.long	12
	.long	12
	.long	12
	.align 16
.LC5:
	.value	255
	.value	255
	.value	255
	.value	255
	.value	255
	.value	255
	.value	255
	.value	255
	.align 16
.LC6:
	.byte	97
	.byte	97
	.byte	97
	.byte	97
	.byte	97
	.byte	97
	.byte	97
	.byte	97
	.byte	97
	.byte	97
	.byte	97
	.byte	97
	.byte	97
	.byte	97
	.byte	97
	.byte	97
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.1) 13.3.0"
	.section	.note.GNU-stack,"",@progbits
	.section	.note.gnu.property,"a"
	.align 8
	.long	1f - 0f
	.long	4f - 1f
	.long	5
0:
	.string	"GNU"
1:
	.align 8
	.long	0xc0000002
	.long	3f - 2f
2:
	.long	0x3
3:
	.align 8
4:
