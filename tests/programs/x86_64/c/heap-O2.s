	.file	"heap.c"
	.text
	.p2align 4
	.type	print_num, @function
print_num:
.LFB2:
	.cfi_startproc
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
	movq	%rdi, %rcx
	movabsq	$-3689348814741910323, %r9
	movl	$22, %edi
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
	movb	$10, 23(%rsp)
	movq	%rsp, %rsi
	.p2align 4,,10
	.p2align 3
.L2:
	movq	%rcx, %rax
	mulq	%r9
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %r8
	addq	%r8, %r8
	subq	%r8, %rax
	movq	%rdi, %r8
	addl	$48, %eax
	movb	%al, (%rsi,%rdi)
	movq	%rcx, %rax
	subq	$1, %rdi
	movq	%rdx, %rcx
	cmpq	$9, %rax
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
	jne	.L7
	addq	$40, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L7:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE2:
	.size	print_num, .-print_num
	.p2align 4
	.type	sys6.constprop.0, @function
sys6.constprop.0:
.LFB13:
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
.LFE13:
	.size	sys6.constprop.0, .-sys6.constprop.0
	.p2align 4
	.type	map, @function
map:
.LFB4:
	.cfi_startproc
	movq	%rdx, %r8
	movq	$-1, %r9
	movq	%rsi, %rdx
	movl	$3, %ecx
	movq	%rdi, %rsi
	movl	$9, %edi
	jmp	sys6.constprop.0
	.cfi_endproc
.LFE4:
	.size	map, .-map
	.section	.text.startup,"ax",@progbits
	.p2align 4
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
	call	map
	movq	%rax, %rdi
	movq	%rax, %rbx
	movq	%rax, (%rsp)
	andl	$4095, %edi
	leaq	12288(%rbx), %r14
	call	print_num
	movq	%rbx, %rdx
	xorl	%eax, %eax
.L11:
	movl	%eax, %ecx
	addq	$1, %rdx
	sall	$5, %ecx
	subl	%eax, %ecx
	movzbl	-1(%rdx), %eax
	addl	%ecx, %eax
	cmpq	%r14, %rdx
	jne	.L11
	movl	%eax, %edi
	call	print_num
	movdqa	.LC0(%rip), %xmm3
	movdqa	.LC10(%rip), %xmm4
	movq	%rbx, %rax
.L12:
	movdqa	.LC2(%rip), %xmm1
	movdqa	%xmm3, %xmm2
	movdqa	.LC4(%rip), %xmm5
	addq	$16, %rax
	movdqa	%xmm2, %xmm0
	paddq	.LC1(%rip), %xmm3
	paddq	%xmm2, %xmm1
	paddq	%xmm2, %xmm5
	shufps	$136, %xmm1, %xmm0
	movdqa	.LC3(%rip), %xmm1
	paddq	%xmm2, %xmm1
	shufps	$136, %xmm5, %xmm1
	movdqa	%xmm0, %xmm5
	punpcklwd	%xmm1, %xmm0
	punpckhwd	%xmm1, %xmm5
	movdqa	%xmm0, %xmm1
	punpckhwd	%xmm5, %xmm1
	punpcklwd	%xmm5, %xmm0
	movdqa	.LC6(%rip), %xmm5
	punpcklwd	%xmm1, %xmm0
	movdqa	.LC5(%rip), %xmm1
	pand	.LC9(%rip), %xmm0
	paddq	%xmm2, %xmm5
	paddq	%xmm2, %xmm1
	shufps	$136, %xmm5, %xmm1
	movdqa	.LC7(%rip), %xmm5
	paddq	%xmm2, %xmm5
	paddq	.LC8(%rip), %xmm2
	shufps	$136, %xmm2, %xmm5
	movdqa	%xmm1, %xmm2
	punpcklwd	%xmm5, %xmm1
	punpckhwd	%xmm5, %xmm2
	movdqa	%xmm1, %xmm5
	punpckhwd	%xmm2, %xmm5
	punpcklwd	%xmm2, %xmm1
	punpcklwd	%xmm5, %xmm1
	pand	.LC9(%rip), %xmm1
	packuswb	%xmm1, %xmm0
	movdqa	%xmm0, %xmm1
	paddb	%xmm0, %xmm1
	paddb	%xmm1, %xmm1
	paddb	%xmm1, %xmm1
	psubb	%xmm0, %xmm1
	movdqa	%xmm1, %xmm0
	paddb	%xmm4, %xmm0
	movups	%xmm0, -16(%rax)
	cmpq	%r14, %rax
	jne	.L12
	leaq	4096(%rbx), %rbp
	movl	$11, %eax
	movl	$1, %esi
	xorl	%edx, %edx
	movq	%rbp, %rdi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	%rax, %rdi
	call	print_num
	movl	$50, %edx
	movl	$4096, %esi
	movq	%rbp, %rdi
	call	map
	subq	%rbx, %rax
	movq	%rax, %rdi
	call	print_num
	movq	%rbx, %rdx
	xorl	%eax, %eax
.L13:
	movl	%eax, %ecx
	addq	$1, %rdx
	sall	$5, %ecx
	subl	%eax, %ecx
	movzbl	-1(%rdx), %eax
	addl	%ecx, %eax
	cmpq	%r14, %rdx
	jne	.L13
	movl	%eax, %edi
	leaq	1(%rbx), %r15
	movl	$4096, %r13d
	xorl	%r12d, %r12d
	call	print_num
	movl	$1048610, %edx
	movl	$4096, %esi
	movq	%rbp, %rdi
	call	map
	movl	$11, %ebp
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
	movq	%rbp, %rax
	movq	%r15, %rdi
	movq	%r13, %rsi
	movq	%r12, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	negq	%rax
	movq	%rax, %rdi
	call	print_num
	movq	%rbp, %rax
	movq	%rbx, %rdi
	movq	%r12, %rsi
	movq	%r12, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	negq	%rax
	movl	$10, %ebp
	movq	%rax, %rdi
	call	print_num
	movl	$1, %edx
	movq	%rbp, %rax
	movq	%rbx, %rdi
	movq	%r13, %rsi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	%rax, %rdi
	call	print_num
	movl	$3, %edx
	movq	%rbp, %rax
	movq	%rbx, %rdi
	movq	%r13, %rsi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movl	$12, %r13d
	movq	%rax, %rdi
	call	print_num
	movq	%r13, %rax
	movq	%r12, %rdi
	movq	%r12, %rsi
	movq	%r12, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	%rax, %rbx
	movq	%rax, %rdi
	andl	$4095, %edi
	leaq	10000(%rbx), %rbp
	call	print_num
	movq	%r13, %rax
	movq	%rbp, %rdi
	movq	%r12, %rsi
	movq	%r12, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	subq	%rbx, %rax
	movq	%rax, %rdi
	call	print_num
	movq	%rbx, %rdx
	xorl	%eax, %eax
.L14:
	movl	%eax, %ecx
	addq	$1, %rdx
	sall	$5, %ecx
	subl	%eax, %ecx
	movzbl	-1(%rdx), %eax
	addl	%ecx, %eax
	cmpq	%rbp, %rdx
	jne	.L14
	movl	%eax, %edi
	call	print_num
	movdqa	.LC0(%rip), %xmm3
	movdqa	.LC11(%rip), %xmm4
	movq	%rbx, %rax
.L15:
	movdqa	.LC2(%rip), %xmm1
	movdqa	%xmm3, %xmm2
	movdqa	.LC4(%rip), %xmm5
	addq	$16, %rax
	movdqa	%xmm2, %xmm0
	paddq	.LC1(%rip), %xmm3
	paddq	%xmm2, %xmm1
	paddq	%xmm2, %xmm5
	shufps	$136, %xmm1, %xmm0
	movdqa	.LC3(%rip), %xmm1
	paddq	%xmm2, %xmm1
	shufps	$136, %xmm5, %xmm1
	movdqa	%xmm0, %xmm5
	punpcklwd	%xmm1, %xmm0
	punpckhwd	%xmm1, %xmm5
	movdqa	%xmm0, %xmm1
	punpckhwd	%xmm5, %xmm1
	punpcklwd	%xmm5, %xmm0
	movdqa	.LC6(%rip), %xmm5
	punpcklwd	%xmm1, %xmm0
	movdqa	.LC5(%rip), %xmm1
	pand	.LC9(%rip), %xmm0
	paddq	%xmm2, %xmm5
	paddq	%xmm2, %xmm1
	shufps	$136, %xmm5, %xmm1
	movdqa	.LC7(%rip), %xmm5
	paddq	%xmm2, %xmm5
	paddq	.LC8(%rip), %xmm2
	shufps	$136, %xmm2, %xmm5
	movdqa	%xmm1, %xmm2
	punpcklwd	%xmm5, %xmm1
	punpckhwd	%xmm5, %xmm2
	movdqa	%xmm1, %xmm5
	punpckhwd	%xmm2, %xmm5
	punpcklwd	%xmm2, %xmm1
	punpcklwd	%xmm5, %xmm1
	pand	.LC9(%rip), %xmm1
	packuswb	%xmm1, %xmm0
	movdqa	%xmm0, %xmm1
	paddb	%xmm0, %xmm1
	paddb	%xmm1, %xmm1
	paddb	%xmm1, %xmm1
	psubb	%xmm0, %xmm1
	movdqa	%xmm1, %xmm0
	paddb	%xmm4, %xmm0
	movups	%xmm0, -16(%rax)
	cmpq	%rbp, %rax
	jne	.L15
	movq	%rbx, %rdx
	xorl	%eax, %eax
.L16:
	movl	%eax, %ecx
	addq	$1, %rdx
	sall	$5, %ecx
	subl	%eax, %ecx
	movzbl	-1(%rdx), %eax
	addl	%ecx, %eax
	cmpq	%rbp, %rdx
	jne	.L16
	movl	%eax, %edi
	xorl	%r15d, %r15d
	movl	$12, %r13d
	call	print_num
	movq	%r13, %rax
	movq	%r15, %rsi
	movq	%r15, %rdx
	leaq	5000(%rbx), %r12
	movq	%r12, %rdi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	subq	%rbx, %rax
	leaq	20000(%rbx), %rbp
	movq	%rax, %rdi
	call	print_num
	movq	%r13, %rax
	movq	%rbp, %rdi
	movq	%r15, %rsi
	movq	%r15, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	subq	%rbx, %rax
	movq	%rax, %rdi
	call	print_num
	movq	%rbx, %rdx
	xorl	%eax, %eax
.L17:
	movl	%eax, %ecx
	addq	$1, %rdx
	sall	$5, %ecx
	subl	%eax, %ecx
	movzbl	-1(%rdx), %eax
	addl	%ecx, %eax
	cmpq	%rdx, %r12
	jne	.L17
	movl	%eax, %edi
	call	print_num
	leaq	8192(%rbx), %rdx
	xorl	%eax, %eax
.L18:
	movl	%eax, %ecx
	addq	$1, %rdx
	sall	$5, %ecx
	subl	%eax, %ecx
	movzbl	-1(%rdx), %eax
	addl	%ecx, %eax
	cmpq	%rdx, %rbp
	jne	.L18
	movl	%eax, %edi
	xorl	%r12d, %r12d
	movl	$12, %ebp
	call	print_num
	movl	$4096, %edi
	movq	%rbp, %rax
	movq	%r12, %rsi
	movq	%r12, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	subq	%rbx, %rax
	movq	%rax, %rdi
	call	print_num
	movq	%rbp, %rax
	movq	%rbx, %rdi
	movq	%r12, %rsi
	movq	%r12, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	subq	%rbx, %rax
	xorl	%r13d, %r13d
	xorl	%ebx, %ebx
	xorl	%ebp, %ebp
	movq	%rax, %rdi
	leaq	unused(%rip), %r15
	call	print_num
	movq	%r14, 8(%rsp)
	pxor	%xmm0, %xmm0
	xorl	%ecx, %ecx
	movaps	%xmm0, 16(%rsp)
	xorl	%r10d, %r10d
	xorl	%edx, %edx
	movaps	%xmm0, 32(%rsp)
	movaps	%xmm0, 48(%rsp)
	movaps	%xmm0, 64(%rsp)
	.p2align 4,,10
	.p2align 3
.L28:
	movl	%r10d, %eax
	movl	%r10d, %r8d
	movl	%ebx, %r12d
	movq	unused(%rip), %rsi
	imulq	$274877907, %rax, %rax
	andl	$7, %r12d
	shrq	$37, %rax
	imull	$500, %eax, %eax
	subl	%eax, %r8d
	addl	$40, %r8d
	movslq	%r8d, %r8
	testq	%rcx, %rcx
	je	.L19
	leaq	-16(%rcx), %rax
	movq	%rsi, -16(%rcx)
	leaq	15(%r8), %r9
	movq	%rax, unused(%rip)
	andq	$-16, %r9
.L20:
	movq	%r15, %rcx
	jmp	.L24
	.p2align 4,,10
	.p2align 3
.L22:
	movq	%rax, %rcx
	movq	(%rax), %rax
	testq	%rax, %rax
	je	.L21
.L24:
	cmpq	%r9, 8(%rax)
	jl	.L22
	movq	(%rax), %rsi
	movq	%rsi, (%rcx)
	leaq	16(%rax), %rcx
.L23:
	movq	%rcx, 16(%rsp,%r12,8)
	movl	%ebp, %esi
	xorl	%eax, %eax
	.p2align 4,,10
	.p2align 3
.L25:
	movb	%sil, (%rcx,%rax)
	addq	$1, %rax
	addl	$7, %esi
	cmpq	%rax, %r8
	jg	.L25
	xorl	%esi, %esi
	xorl	%eax, %eax
	.p2align 4,,10
	.p2align 3
.L26:
	movl	%eax, %edi
	sall	$5, %edi
	subl	%eax, %edi
	movzbl	(%rcx,%rsi), %eax
	addq	$1, %rsi
	addl	%edi, %eax
	cmpq	%rsi, %r8
	jg	.L26
	addl	$1, %ebp
	addl	%eax, %r13d
	addl	$5, %ebx
	addl	$37, %r10d
	cmpl	$400, %ebp
	je	.L27
	movl	%ebx, %eax
	andl	$7, %eax
	movq	16(%rsp,%rax,8), %rcx
	jmp	.L28
	.p2align 4,,10
	.p2align 3
.L21:
	movl	$12, %eax
	movq	%rdx, %rdi
	movq	%rdx, %rsi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	%rax, %r14
	leaq	16(%r9,%rax), %rdi
	movl	$12, %eax
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	xorl	%ecx, %ecx
	cmpq	%rax, %rdi
	jne	.L23
	movq	%r9, 8(%r14)
	leaq	16(%r14), %rcx
	jmp	.L23
	.p2align 4,,10
	.p2align 3
.L19:
	leaq	15(%r8), %r9
	andq	$-16, %r9
	testq	%rsi, %rsi
	je	.L21
	movq	%rsi, %rax
	jmp	.L20
.L27:
	movl	%r13d, %edi
	movq	8(%rsp), %r14
	movl	$-68, %ebp
	xorl	%ebx, %ebx
	call	print_num
	leaq	80(%rsp), %r12
	movabsq	$-3689348814741910323, %r15
	movl	$1, %r13d
	.p2align 4,,10
	.p2align 3
.L35:
	movl	$33, %r8d
	movl	$100000, %edx
	xorl	%esi, %esi
	movl	$9, %edi
	movq	$-1, %r9
	movl	$3, %ecx
	call	sys6.constprop.0
	movq	%rax, %rdi
	movq	%rax, %rsi
	leaq	100(%rax), %r8
	movq	%rax, %rdx
	xorl	%eax, %eax
	.p2align 4,,10
	.p2align 3
.L29:
	movl	%eax, %ecx
	addq	$1, %rdx
	sall	$5, %ecx
	subl	%eax, %ecx
	movzbl	-1(%rdx), %eax
	addl	%ecx, %eax
	cmpq	%rdx, %r8
	jne	.L29
	leaq	99000(%rdi), %rcx
	leaq	100000(%rdi), %r8
	xorl	%edx, %edx
	movq	%rcx, %r9
	.p2align 4,,10
	.p2align 3
.L30:
	movl	%edx, %r10d
	addq	$1, %r9
	sall	$5, %r10d
	subl	%edx, %r10d
	movzbl	-1(%r9), %edx
	addl	%r10d, %edx
	cmpq	%r8, %r9
	jne	.L30
	addl	%ebx, %eax
	leal	68(%rbp), %r9d
	movq	%rdi, %r10
	addl	%edx, %eax
	movl	%r9d, %edx
	.p2align 4,,10
	.p2align 3
.L31:
	movb	%dl, (%r10)
	addl	$7, %edx
	addq	$1, %r10
	cmpb	%dl, %bpl
	jne	.L31
	.p2align 4,,10
	.p2align 3
.L32:
	movb	%r9b, (%rcx)
	addq	$1, %rcx
	addl	$7, %r9d
	cmpq	%r8, %rcx
	jne	.L32
	xorl	%ebx, %ebx
	.p2align 4,,10
	.p2align 3
.L33:
	movl	%ebx, %edx
	addq	$1, %rsi
	sall	$5, %edx
	subl	%ebx, %edx
	movzbl	-1(%rsi), %ebx
	addl	%edx, %ebx
	cmpq	%rsi, %r8
	jne	.L33
	addl	%eax, %ebx
	movl	$100000, %esi
	xorl	%edx, %edx
	movl	$11, %eax
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movb	$10, 103(%rsp)
	movq	%rax, %rcx
	movl	$22, %esi
	.p2align 4,,10
	.p2align 3
.L34:
	movq	%rcx, %rax
	mulq	%r15
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	movq	%rsi, %rdi
	addl	$48, %eax
	movb	%al, (%r12,%rsi)
	movq	%rcx, %rax
	subq	$1, %rsi
	movq	%rdx, %rcx
	cmpq	$9, %rax
	ja	.L34
	movl	$24, %edx
	movslq	%edi, %rsi
	movq	%r13, %rax
	subl	%edi, %edx
	addq	%r12, %rsi
	movq	%r13, %rdi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	addl	$1, %ebp
	cmpb	$-28, %bpl
	jne	.L35
	movl	%ebx, %edi
	call	print_num
	movl	$34, %edx
	movl	$8192, %esi
	xorl	%edi, %edi
	call	map
	movdqa	.LC0(%rip), %xmm3
	movdqa	.LC12(%rip), %xmm4
	movq	%rax, %rsi
	leaq	8192(%rax), %rcx
	movq	%rax, %rdx
.L36:
	movdqa	.LC2(%rip), %xmm1
	movdqa	%xmm3, %xmm2
	movdqa	.LC4(%rip), %xmm5
	addq	$16, %rdx
	movdqa	%xmm2, %xmm0
	paddq	.LC1(%rip), %xmm3
	paddq	%xmm2, %xmm1
	paddq	%xmm2, %xmm5
	shufps	$136, %xmm1, %xmm0
	movdqa	.LC3(%rip), %xmm1
	paddq	%xmm2, %xmm1
	shufps	$136, %xmm5, %xmm1
	movdqa	%xmm0, %xmm5
	punpcklwd	%xmm1, %xmm0
	punpckhwd	%xmm1, %xmm5
	movdqa	%xmm0, %xmm1
	punpckhwd	%xmm5, %xmm1
	punpcklwd	%xmm5, %xmm0
	movdqa	.LC6(%rip), %xmm5
	punpcklwd	%xmm1, %xmm0
	movdqa	.LC5(%rip), %xmm1
	pand	.LC9(%rip), %xmm0
	paddq	%xmm2, %xmm5
	paddq	%xmm2, %xmm1
	shufps	$136, %xmm5, %xmm1
	movdqa	.LC7(%rip), %xmm5
	paddq	%xmm2, %xmm5
	paddq	.LC8(%rip), %xmm2
	shufps	$136, %xmm2, %xmm5
	movdqa	%xmm1, %xmm2
	punpcklwd	%xmm5, %xmm1
	punpckhwd	%xmm5, %xmm2
	movdqa	%xmm1, %xmm5
	punpckhwd	%xmm2, %xmm5
	punpcklwd	%xmm2, %xmm1
	punpcklwd	%xmm5, %xmm1
	pand	.LC9(%rip), %xmm1
	packuswb	%xmm1, %xmm0
	movdqa	%xmm0, %xmm1
	paddb	%xmm0, %xmm1
	paddb	%xmm1, %xmm1
	paddb	%xmm1, %xmm1
	psubb	%xmm0, %xmm1
	movdqa	%xmm1, %xmm0
	paddb	%xmm4, %xmm0
	movups	%xmm0, -16(%rdx)
	cmpq	%rdx, %rcx
	jne	.L36
	xorl	%r12d, %r12d
.L37:
	movl	%r12d, %edx
	addq	$1, %rax
	sall	$5, %edx
	subl	%r12d, %edx
	movzbl	-1(%rax), %r12d
	addl	%edx, %r12d
	cmpq	%rax, %rcx
	jne	.L37
	movl	$8192, %edx
	xorl	%r9d, %r9d
	movl	$1, %r8d
	movl	$81920, %ecx
	movl	$25, %edi
	call	sys6.constprop.0
	movq	%rax, %rbp
	movq	%rax, %rbx
	leaq	8192(%rax), %r13
	movq	%rax, %rdx
	xorl	%eax, %eax
.L38:
	movl	%eax, %ecx
	addq	$1, %rdx
	sall	$5, %ecx
	subl	%eax, %ecx
	movzbl	-1(%rdx), %eax
	addl	%ecx, %eax
	cmpq	%rdx, %r13
	jne	.L38
	xorl	%edi, %edi
	cmpl	%r12d, %eax
	sete	%dil
	call	print_num
	leaq	81920(%rbp), %rcx
	xorl	%eax, %eax
.L39:
	movl	%eax, %edx
	addq	$1, %r13
	sall	$5, %edx
	subl	%eax, %edx
	movzbl	-1(%r13), %eax
	addl	%edx, %eax
	cmpq	%r13, %rcx
	jne	.L39
	movl	%eax, %edi
	call	print_num
	movq	%rbp, %rsi
	xorl	%r9d, %r9d
	xorl	%r8d, %r8d
	movl	$4096, %ecx
	movl	$81920, %edx
	movl	$25, %edi
	call	sys6.constprop.0
	subq	%rbp, %rax
	addq	$4096, %rbp
	movq	%rax, %rdi
	call	print_num
	xorl	%eax, %eax
.L40:
	movl	%eax, %edx
	addq	$1, %rbx
	sall	$5, %edx
	subl	%eax, %edx
	movzbl	-1(%rbx), %eax
	addl	%edx, %eax
	cmpq	%rbp, %rbx
	jne	.L40
	movl	%eax, %edi
	call	print_num
	movq	(%rsp), %rdx
	xorl	%eax, %eax
.L41:
	movl	%eax, %ecx
	addq	$1, %rdx
	sall	$5, %ecx
	subl	%eax, %ecx
	movzbl	-1(%rdx), %eax
	addl	%ecx, %eax
	cmpq	%r14, %rdx
	jne	.L41
	movl	%eax, %edi
	call	print_num
	movq	104(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L72
	addq	$120, %rsp
	.cfi_remember_state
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
.L72:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE11:
	.size	main, .-main
	.local	unused
	.comm	unused,8,8
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC0:
	.quad	0
	.quad	1
	.align 16
.LC1:
	.quad	16
	.quad	16
	.align 16
.LC2:
	.quad	2
	.quad	2
	.align 16
.LC3:
	.quad	4
	.quad	4
	.align 16
.LC4:
	.quad	6
	.quad	6
	.align 16
.LC5:
	.quad	8
	.quad	8
	.align 16
.LC6:
	.quad	10
	.quad	10
	.align 16
.LC7:
	.quad	12
	.quad	12
	.align 16
.LC8:
	.quad	14
	.quad	14
	.align 16
.LC9:
	.value	255
	.value	255
	.value	255
	.value	255
	.value	255
	.value	255
	.value	255
	.value	255
	.align 16
.LC10:
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.byte	1
	.align 16
.LC11:
	.byte	3
	.byte	3
	.byte	3
	.byte	3
	.byte	3
	.byte	3
	.byte	3
	.byte	3
	.byte	3
	.byte	3
	.byte	3
	.byte	3
	.byte	3
	.byte	3
	.byte	3
	.byte	3
	.align 16
.LC12:
	.byte	9
	.byte	9
	.byte	9
	.byte	9
	.byte	9
	.byte	9
	.byte	9
	.byte	9
	.byte	9
	.byte	9
	.byte	9
	.byte	9
	.byte	9
	.byte	9
	.byte	9
	.byte	9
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
