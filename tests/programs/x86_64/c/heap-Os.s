	.file	"heap.c"
	.text
	.type	print_num, @function
print_num:
.LFB2:
	.cfi_startproc
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
	movl	$22, %ecx
	movl	$10, %r9d
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
	movb	$10, 23(%rsp)
.L2:
	movq	%rdi, %rax
	xorl	%edx, %edx
	movq	%rcx, %r8
	movq	%rsp, %rsi
	divq	%r9
	addl	$48, %edx
	movb	%dl, (%rsp,%rcx)
	movq	%rdi, %rdx
	decq	%rcx
	movq	%rax, %rdi
	cmpq	$9, %rdx
	ja	.L2
	movslq	%r8d, %rdx
	movl	$1, %eax
	addq	%rdx, %rsi
	movl	$24, %edx
	movq	%rax, %rdi
	subl	%r8d, %edx
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	24(%rsp), %rax
	subq	%fs:40, %rax
	je	.L3
	call	__stack_chk_fail@PLT
.L3:
	addq	$40, %rsp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE2:
	.size	print_num, .-print_num
	.type	sum, @function
sum:
.LFB6:
	.cfi_startproc
	xorl	%edx, %edx
	xorl	%eax, %eax
.L8:
	imull	$31, %eax, %eax
	movzbl	(%rdi,%rdx), %ecx
	incq	%rdx
	addl	%ecx, %eax
	cmpq	%rdx, %rsi
	jne	.L8
	ret
	.cfi_endproc
.LFE6:
	.size	sum, .-sum
	.type	fill, @function
fill:
.LFB7:
	.cfi_startproc
	xorl	%ecx, %ecx
	movb	$7, %r8b
.L11:
	movl	%ecx, %eax
	imull	%r8d, %eax
	addl	%edx, %eax
	movb	%al, (%rdi,%rcx)
	incq	%rcx
	cmpq	%rcx, %rsi
	jne	.L11
	ret
	.cfi_endproc
.LFE7:
	.size	fill, .-fill
	.type	sys6.constprop.0, @function
sys6.constprop.0:
.LFB12:
	.cfi_startproc
	movq	%rdi, %rax
	movq	%r8, %r10
	movq	%rsi, %rdi
	movq	%r9, %r8
	movq	%rdx, %rsi
	xorl	%r9d, %r9d
	movq	%rcx, %rdx
#APP
# 18 "heap.c" 1
	syscall
# 0 "" 2
#NO_APP
	ret
	.cfi_endproc
.LFE12:
	.size	sys6.constprop.0, .-sys6.constprop.0
	.type	map, @function
map:
.LFB4:
	.cfi_startproc
	movq	%rdx, %r8
	orq	$-1, %r9
	movq	%rsi, %rdx
	movl	$3, %ecx
	movq	%rdi, %rsi
	movl	$9, %edi
	jmp	sys6.constprop.0
	.cfi_endproc
.LFE4:
	.size	map, .-map
	.section	.text.startup,"ax",@progbits
	.globl	main
	.type	main, @function
main:
.LFB11:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	movl	$34, %edx
	movl	$12288, %esi
	xorl	%edi, %edi
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	movl	$1, %r13d
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	movl	$11, %r12d
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	xorl	%ebp, %ebp
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$88, %rsp
	.cfi_def_cfa_offset 144
	movq	%fs:40, %rax
	movq	%rax, 72(%rsp)
	xorl	%eax, %eax
	call	map
	movq	%rax, %rdi
	movq	%rax, %rbx
	andl	$4095, %edi
	leaq	4096(%rbx), %r14
	call	print_num
	movl	$12288, %esi
	movq	%rbx, %rdi
	call	sum
	movl	%eax, %edi
	call	print_num
	movq	%rbx, %rdi
	movl	$1, %edx
	movl	$12288, %esi
	call	fill
	movq	%r12, %rax
	movq	%r14, %rdi
	movq	%r13, %rsi
	movq	%rbp, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	%rax, %rdi
	leaq	1(%rbx), %r15
	call	print_num
	movl	$50, %edx
	movl	$4096, %esi
	movq	%r14, %rdi
	call	map
	subq	%rbx, %rax
	movq	%rax, %rdi
	call	print_num
	movl	$12288, %esi
	movq	%rbx, %rdi
	call	sum
	movl	%eax, %edi
	call	print_num
	movl	$1048610, %edx
	movl	$4096, %esi
	movq	%r14, %rdi
	call	map
	movl	$4096, %r14d
	negq	%rax
	movq	%rax, %rdi
	call	print_num
	movl	$50, %edx
	movl	$4096, %esi
	movq	%r15, %rdi
	call	map
	negq	%rax
	movq	%rax, %rdi
	call	print_num
	xorl	%esi, %esi
	movl	$34, %edx
	xorl	%edi, %edi
	call	map
	negq	%rax
	movq	%rax, %rdi
	call	print_num
	movl	$32, %edx
	movl	$4096, %esi
	xorl	%edi, %edi
	call	map
	negq	%rax
	movq	%rax, %rdi
	call	print_num
	movl	$2, %edx
	movl	$4096, %esi
	xorl	%edi, %edi
	call	map
	negq	%rax
	movq	%rax, %rdi
	call	print_num
	movq	%r12, %rax
	movq	%r15, %rdi
	movq	%r14, %rsi
	movq	%rbp, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	negq	%rax
	movq	%rax, %rdi
	call	print_num
	movq	%r12, %rax
	movq	%rbx, %rdi
	movq	%rbp, %rsi
	movq	%rbp, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	negq	%rax
	movl	$10, %r12d
	movq	%rax, %rdi
	call	print_num
	movq	%r12, %rax
	movq	%rbx, %rdi
	movq	%r14, %rsi
	movq	%r13, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	%rax, %rdi
	call	print_num
	movl	$3, %edx
	movq	%r12, %rax
	movq	%rbx, %rdi
	movq	%r14, %rsi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movl	$12, %r13d
	movq	%rax, %rdi
	call	print_num
	movq	%r13, %rax
	movq	%rbp, %rdi
	movq	%rbp, %rsi
	movq	%rbp, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	%rax, %rdi
	movq	%rax, %r12
	andl	$4095, %edi
	call	print_num
	movq	%r13, %rax
	movq	%rbp, %rsi
	movq	%rbp, %rdx
	leaq	10000(%r12), %rdi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	subq	%r12, %rax
	movq	%rax, %rdi
	call	print_num
	movl	$10000, %esi
	movq	%r12, %rdi
	call	sum
	movl	%eax, %edi
	call	print_num
	movl	$3, %edx
	movl	$10000, %esi
	movq	%r12, %rdi
	call	fill
	call	sum
	movl	%eax, %edi
	call	print_num
	movq	%r13, %rax
	movq	%rbp, %rsi
	movq	%rbp, %rdx
	leaq	5000(%r12), %rdi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	subq	%r12, %rax
	movq	%rax, %rdi
	call	print_num
	movq	%r13, %rax
	movq	%rbp, %rsi
	movq	%rbp, %rdx
	leaq	20000(%r12), %rdi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	subq	%r12, %rax
	movq	%rax, %rdi
	call	print_num
	movl	$5000, %esi
	movq	%r12, %rdi
	call	sum
	movl	%eax, %edi
	call	print_num
	leaq	8192(%r12), %rdi
	movl	$11808, %esi
	call	sum
	movl	%eax, %edi
	call	print_num
	movq	%r13, %rax
	movq	%r14, %rdi
	movq	%rbp, %rsi
	movq	%rbp, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	subq	%r12, %rax
	movq	%rax, %rdi
	call	print_num
	movq	%r13, %rax
	movq	%r12, %rdi
	movq	%rbp, %rsi
	movq	%rbp, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	subq	%r12, %rax
	leaq	unused(%rip), %r14
	xorl	%r12d, %r12d
	movq	%rax, %rdi
	call	print_num
	leaq	8(%rsp), %rdi
	movl	$16, %ecx
	xorl	%eax, %eax
	rep stosl
.L21:
	imull	$37, %ebp, %eax
	movl	$500, %ecx
	leal	0(%rbp,%rbp,4), %r13d
	andl	$7, %r13d
	cltd
	idivl	%ecx
	movq	8(%rsp,%r13,8), %rax
	addl	$40, %edx
	movslq	%edx, %r10
	testq	%rax, %rax
	je	.L16
	movq	unused(%rip), %rdx
	subq	$16, %rax
	movq	%rdx, (%rax)
	movq	%rax, unused(%rip)
.L16:
	leaq	15(%r10), %r8
	movq	unused(%rip), %r9
	movq	%r14, %rax
	andq	$-16, %r8
.L17:
	testq	%r9, %r9
	je	.L30
	cmpq	8(%r9), %r8
	jg	.L18
	movq	(%r9), %rdx
	addq	$16, %r9
	movq	%rdx, (%rax)
	jmp	.L19
.L18:
	movq	%r9, %rax
	movq	(%r9), %r9
	jmp	.L17
.L30:
	movl	$12, %eax
	movq	%r9, %rdi
	movq	%r9, %rsi
	movq	%r9, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	%rax, %r15
	leaq	16(%r8,%rax), %rdi
	movl	$12, %eax
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	cmpq	%rax, %rdi
	jne	.L19
	movq	%r8, 8(%r15)
	leaq	16(%r15), %r9
.L19:
	movl	%ebp, %edx
	movq	%r10, %rsi
	movq	%r9, %rdi
	movq	%r9, 8(%rsp,%r13,8)
	call	fill
	incl	%ebp
	call	sum
	addl	%eax, %r12d
	cmpl	$400, %ebp
	jne	.L21
	movl	%r12d, %edi
	xorl	%ebp, %ebp
	xorl	%r12d, %r12d
	movl	$11, %r13d
	call	print_num
.L22:
	movl	$33, %edx
	xorl	%edi, %edi
	movl	$100000, %esi
	call	map
	movl	$100, %esi
	movq	%rax, %r9
	movq	%rax, %rdi
	call	sum
	leaq	99000(%r9), %r11
	movl	$1000, %esi
	movq	%r11, %rdi
	movl	%eax, %r10d
	call	sum
	movl	%r12d, %edx
	movq	%r9, %rdi
	movl	$100, %esi
	addl	%eax, %r10d
	call	fill
	movq	%r11, %rdi
	movl	$1000, %esi
	call	fill
	movl	$100000, %esi
	movq	%r9, %rdi
	call	sum
	xorl	%edx, %edx
	addl	%eax, %r10d
	movq	%r13, %rax
	addl	%r10d, %ebp
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	%rax, %rdi
	incl	%r12d
	call	print_num
	cmpl	$40, %r12d
	jne	.L22
	movl	%ebp, %edi
	call	print_num
	xorl	%edi, %edi
	movl	$34, %edx
	movl	$8192, %esi
	call	map
	movl	$9, %edx
	movl	$8192, %esi
	xorl	%r9d, %r9d
	movq	%rax, %rdi
	call	fill
	movl	$1, %r8d
	call	sum
	movl	$81920, %ecx
	movl	$8192, %edx
	movq	%rdi, %rsi
	movl	$25, %edi
	movl	%eax, %r12d
	call	sys6.constprop.0
	movl	$8192, %esi
	movq	%rax, %rdi
	movq	%rax, %rbp
	call	sum
	xorl	%edi, %edi
	cmpl	%r12d, %eax
	sete	%dil
	call	print_num
	movl	$73728, %esi
	leaq	8192(%rbp), %rdi
	call	sum
	movl	%eax, %edi
	call	print_num
	movl	$4096, %ecx
	xorl	%r9d, %r9d
	xorl	%r8d, %r8d
	movl	$81920, %edx
	movq	%rbp, %rsi
	movl	$25, %edi
	call	sys6.constprop.0
	subq	%rbp, %rax
	movq	%rax, %rdi
	call	print_num
	movl	$4096, %esi
	movq	%rbp, %rdi
	call	sum
	movl	%eax, %edi
	call	print_num
	movq	%rbx, %rdi
	movl	$12288, %esi
	call	sum
	movl	%eax, %edi
	call	print_num
	movq	72(%rsp), %rax
	subq	%fs:40, %rax
	je	.L23
	call	__stack_chk_fail@PLT
.L23:
	addq	$88, %rsp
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
