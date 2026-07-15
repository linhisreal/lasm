	.file	"heap.c"
	.text
	.type	print_num, @function
print_num:
.LFB2:
	.cfi_startproc
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
	movb	$10, 23(%rsp)
	movl	$22, %ecx
	movabsq	$-3689348814741910323, %r9
.L2:
	movq	%rdi, %rax
	mulq	%r9
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rsi
	addq	%rsi, %rsi
	movq	%rdi, %rax
	subq	%rsi, %rax
	addl	$48, %eax
	movb	%al, (%rsp,%rcx)
	movq	%rdi, %rax
	movq	%rdx, %rdi
	movq	%rcx, %r8
	subq	$1, %rcx
	cmpq	$9, %rax
	ja	.L2
	movl	$1, %eax
	movslq	%r8d, %rdx
	leaq	(%rsp,%rdx), %rsi
	movl	$24, %edx
	subl	%r8d, %edx
	movslq	%edx, %rdx
	movq	%rax, %rdi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	24(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L6
	addq	$40, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L6:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE2:
	.size	print_num, .-print_num
	.type	sys6, @function
sys6:
.LFB3:
	.cfi_startproc
	movq	%rdi, %rax
	movq	%rsi, %rdi
	movq	%rdx, %rsi
	movq	%rcx, %rdx
	movq	%r8, %r10
	movq	%r9, %r8
	movq	8(%rsp), %r9
#APP
# 18 "heap.c" 1
	syscall
# 0 "" 2
#NO_APP
	ret
	.cfi_endproc
.LFE3:
	.size	sys6, .-sys6
	.type	map, @function
map:
.LFB4:
	.cfi_startproc
	movq	%rdx, %r8
	pushq	$0
	.cfi_def_cfa_offset 16
	movq	$-1, %r9
	movl	$3, %ecx
	movq	%rsi, %rdx
	movq	%rdi, %rsi
	movl	$9, %edi
	call	sys6
	addq	$8, %rsp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE4:
	.size	map, .-map
	.type	sum, @function
sum:
.LFB6:
	.cfi_startproc
	testq	%rsi, %rsi
	jle	.L12
	movq	%rdi, %rdx
	addq	%rsi, %rdi
	movl	$0, %eax
.L11:
	movl	%eax, %ecx
	sall	$5, %ecx
	subl	%eax, %ecx
	movzbl	(%rdx), %eax
	addl	%ecx, %eax
	addq	$1, %rdx
	cmpq	%rdi, %rdx
	jne	.L11
	ret
.L12:
	movl	$0, %eax
	ret
	.cfi_endproc
.LFE6:
	.size	sum, .-sum
	.type	fill, @function
fill:
.LFB7:
	.cfi_startproc
	testq	%rsi, %rsi
	jle	.L14
	movq	%rdi, %rax
	addq	%rsi, %rdi
.L16:
	movb	%dl, (%rax)
	addl	$7, %edx
	addq	$1, %rax
	cmpq	%rdi, %rax
	jne	.L16
.L14:
	ret
	.cfi_endproc
.LFE7:
	.size	fill, .-fill
	.globl	main
	.type	main, @function
main:
.LFB11:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$120, %rsp
	.cfi_def_cfa_offset 176
	movq	%fs:40, %rax
	movq	%rax, 104(%rsp)
	xorl	%eax, %eax
	movl	$34, %edx
	movl	$12288, %esi
	movl	$0, %edi
	call	map
	movq	%rax, %r15
	movq	%rax, %rdi
	andl	$4095, %edi
	call	print_num
	movl	$12288, %esi
	movq	%r15, %rdi
	call	sum
	movl	%eax, %edi
	call	print_num
	movl	$1, %edx
	movl	$12288, %esi
	movq	%r15, %rdi
	call	fill
	movl	$11, %ebp
	leaq	4096(%r15), %r13
	movl	$1, %r12d
	movl	$0, %ebx
	movq	%rbp, %rax
	movq	%r13, %rdi
	movq	%r12, %rsi
	movq	%rbx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	%rax, %rdi
	call	print_num
	movl	$50, %edx
	movl	$4096, %esi
	movq	%r13, %rdi
	call	map
	subq	%r15, %rax
	movq	%rax, %rdi
	call	print_num
	movl	$12288, %esi
	movq	%r15, %rdi
	call	sum
	movl	%eax, %edi
	call	print_num
	movl	$1048610, %edx
	movl	$4096, %esi
	movq	%r13, %rdi
	call	map
	negq	%rax
	movq	%rax, %rdi
	call	print_num
	leaq	1(%r15), %r14
	movl	$50, %edx
	movl	$4096, %esi
	movq	%r14, %rdi
	call	map
	negq	%rax
	movq	%rax, %rdi
	call	print_num
	movl	$34, %edx
	movl	$0, %esi
	movl	$0, %edi
	call	map
	negq	%rax
	movq	%rax, %rdi
	call	print_num
	movl	$32, %edx
	movl	$4096, %esi
	movl	$0, %edi
	call	map
	negq	%rax
	movq	%rax, %rdi
	call	print_num
	movl	$2, %edx
	movl	$4096, %esi
	movl	$0, %edi
	call	map
	negq	%rax
	movq	%rax, %rdi
	call	print_num
	movl	$4096, %r13d
	movq	%rbp, %rax
	movq	%r14, %rdi
	movq	%r13, %rsi
	movq	%rbx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	negq	%rax
	movq	%rax, %rdi
	call	print_num
	movq	%rbp, %rax
	movq	%r15, 8(%rsp)
	movq	%r15, %rdi
	movq	%rbx, %rsi
	movq	%rbx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	negq	%rax
	movq	%rax, %rdi
	call	print_num
	movl	$10, %ebp
	movq	%rbp, %rax
	movq	8(%rsp), %rdi
	movq	%r13, %rsi
	movq	%r12, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	%rax, %rdi
	call	print_num
	movl	$3, %edx
	movq	%rbp, %rax
	movq	8(%rsp), %rdi
	movq	%r13, %rsi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	%rax, %rdi
	call	print_num
	movl	$12, %r12d
	movq	%r12, %rax
	movq	%rbx, %rdi
	movq	%rbx, %rsi
	movq	%rbx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	%rax, %rbp
	movq	%rax, %rdi
	andl	$4095, %edi
	call	print_num
	leaq	10000(%rbp), %rdi
	movq	%r12, %rax
	movq	%rbx, %rsi
	movq	%rbx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	subq	%rbp, %rax
	movq	%rax, %rdi
	call	print_num
	movl	$10000, %esi
	movq	%rbp, %rdi
	call	sum
	movl	%eax, %edi
	call	print_num
	movl	$3, %edx
	movl	$10000, %esi
	movq	%rbp, %rdi
	call	fill
	movl	$10000, %esi
	movq	%rbp, %rdi
	call	sum
	movl	%eax, %edi
	call	print_num
	leaq	5000(%rbp), %rdi
	movq	%r12, %rax
	movq	%rbx, %rsi
	movq	%rbx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	subq	%rbp, %rax
	movq	%rax, %rdi
	call	print_num
	leaq	20000(%rbp), %rdi
	movq	%r12, %rax
	movq	%rbx, %rsi
	movq	%rbx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	subq	%rbp, %rax
	movq	%rax, %rdi
	call	print_num
	movl	$5000, %esi
	movq	%rbp, %rdi
	call	sum
	movl	%eax, %edi
	call	print_num
	leaq	8192(%rbp), %rdi
	movl	$11808, %esi
	call	sum
	movl	%eax, %edi
	call	print_num
	movq	%r12, %rax
	movq	%r13, %rdi
	movq	%rbx, %rsi
	movq	%rbx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	subq	%rbp, %rax
	movq	%rax, %rdi
	call	print_num
	movq	%r12, %rax
	movq	%rbp, %rdi
	movq	%rbx, %rsi
	movq	%rbx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	subq	%rbp, %rax
	movq	%rax, %rdi
	call	print_num
	pxor	%xmm0, %xmm0
	movaps	%xmm0, 16(%rsp)
	movaps	%xmm0, 32(%rsp)
	movaps	%xmm0, 48(%rsp)
	movaps	%xmm0, 64(%rsp)
	movl	$0, %r12d
	movl	$0, %ebp
	leaq	unused(%rip), %r13
	jmp	.L25
.L19:
	leaq	15(%rbx), %r9
	andq	$-16, %r9
	movq	unused(%rip), %rax
	testq	%rax, %rax
	jne	.L20
	jmp	.L21
.L36:
	movq	(%rax), %rcx
	movq	%rcx, (%rdx)
	leaq	16(%rax), %r14
.L23:
	movslq	%r8d, %r8
	movq	%r14, 16(%rsp,%r8,8)
	movl	%ebp, %edx
	movq	%rbx, %rsi
	movq	%r14, %rdi
	call	fill
	movq	%rbx, %rsi
	movq	%r14, %rdi
	call	sum
	addl	%eax, %r12d
	addl	$1, %ebp
	cmpl	$400, %ebp
	je	.L35
.L25:
	leal	0(%rbp,%rbp,4), %r8d
	movl	%r8d, %eax
	sarl	$31, %eax
	shrl	$29, %eax
	addl	%eax, %r8d
	andl	$7, %r8d
	subl	%eax, %r8d
	leal	0(%rbp,%rbp,8), %eax
	leal	0(%rbp,%rax,4), %ebx
	movslq	%ebx, %rax
	imulq	$274877907, %rax, %rax
	sarq	$37, %rax
	movl	%ebx, %edx
	sarl	$31, %edx
	subl	%edx, %eax
	imull	$500, %eax, %eax
	subl	%eax, %ebx
	addl	$40, %ebx
	movslq	%ebx, %rbx
	movslq	%r8d, %rax
	movq	16(%rsp,%rax,8), %rax
	testq	%rax, %rax
	je	.L19
	movq	unused(%rip), %rdx
	movq	%rdx, -16(%rax)
	subq	$16, %rax
	movq	%rax, unused(%rip)
	leaq	15(%rbx), %r9
	andq	$-16, %r9
.L20:
	movq	%r13, %rdx
.L24:
	cmpq	8(%rax), %r9
	jle	.L36
	movq	%rax, %rdx
	movq	(%rax), %rax
	testq	%rax, %rax
	jne	.L24
.L21:
	movl	$12, %r14d
	movl	$0, %edx
	movq	%r14, %rax
	movq	%rdx, %rdi
	movq	%rdx, %rsi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	%rax, %r10
	leaq	16(%r9,%rax), %rdi
	movq	%r14, %rax
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movl	$0, %r14d
	cmpq	%rax, %rdi
	jne	.L23
	movq	%r9, 8(%r10)
	leaq	16(%r10), %r14
	jmp	.L23
.L35:
	movl	%r12d, %edi
	call	print_num
	movl	$0, %r13d
	movl	$0, %r14d
	movabsq	$-3689348814741910323, %rbx
.L27:
	movl	$33, %edx
	movl	$100000, %esi
	movl	$0, %edi
	call	map
	movq	%rax, %rbp
	movl	$100, %esi
	movq	%rax, %rdi
	call	sum
	movl	%eax, %r12d
	leaq	99000(%rbp), %r15
	movl	$1000, %esi
	movq	%r15, %rdi
	call	sum
	movl	%eax, %edx
	leal	(%r12,%r14), %eax
	leal	(%rdx,%rax), %r14d
	movl	%r13d, %edx
	movl	$100, %esi
	movq	%rbp, %rdi
	call	fill
	movl	%r13d, %edx
	movl	$1000, %esi
	movq	%r15, %rdi
	call	fill
	movl	$100000, %esi
	movq	%rbp, %rdi
	call	sum
	addl	%eax, %r14d
	movl	$11, %eax
	movl	$100000, %esi
	movl	$0, %edx
	movq	%rbp, %rdi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	%rax, %rcx
	movb	$10, 103(%rsp)
	movl	$22, %esi
.L26:
	movq	%rcx, %rax
	mulq	%rbx
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	movq	%rcx, %rax
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, 80(%rsp,%rsi)
	movq	%rcx, %rax
	movq	%rdx, %rcx
	movq	%rsi, %r8
	subq	$1, %rsi
	cmpq	$9, %rax
	ja	.L26
	movl	$1, %eax
	movslq	%r8d, %rdx
	leaq	80(%rsp,%rdx), %rsi
	movl	$24, %edx
	subl	%r8d, %edx
	movslq	%edx, %rdx
	movq	%rax, %rdi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	addl	$1, %r13d
	cmpl	$40, %r13d
	jne	.L27
	movl	%r14d, %edi
	call	print_num
	movl	$34, %edx
	movl	$8192, %esi
	movl	$0, %edi
	call	map
	movq	%rax, %rbx
	movl	$9, %edx
	movl	$8192, %esi
	movq	%rax, %rdi
	call	fill
	movl	$8192, %esi
	movq	%rbx, %rdi
	call	sum
	movl	%eax, %ebp
	subq	$8, %rsp
	.cfi_def_cfa_offset 184
	pushq	$0
	.cfi_def_cfa_offset 192
	movl	$0, %r9d
	movl	$1, %r8d
	movl	$81920, %ecx
	movl	$8192, %edx
	movq	%rbx, %rsi
	movl	$25, %edi
	call	sys6
	movq	%rax, %rbx
	movl	$8192, %esi
	movq	%rax, %rdi
	call	sum
	cmpl	%ebp, %eax
	sete	%dil
	movzbl	%dil, %edi
	call	print_num
	leaq	8192(%rbx), %rdi
	movl	$73728, %esi
	call	sum
	movl	%eax, %edi
	call	print_num
	movq	$0, (%rsp)
	movl	$0, %r9d
	movl	$0, %r8d
	movl	$4096, %ecx
	movl	$81920, %edx
	movq	%rbx, %rsi
	movl	$25, %edi
	call	sys6
	subq	%rbx, %rax
	movq	%rax, %rdi
	call	print_num
	movl	$4096, %esi
	movq	%rbx, %rdi
	call	sum
	movl	%eax, %edi
	call	print_num
	movl	$12288, %esi
	movq	24(%rsp), %rdi
	call	sum
	movl	%eax, %edi
	call	print_num
	addq	$16, %rsp
	.cfi_def_cfa_offset 176
	movq	104(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L37
	movl	$0, %eax
	addq	$120, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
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
.L37:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE11:
	.size	main, .-main
	.local	unused
	.comm	unused,8,8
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
