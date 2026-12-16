	.file	"variadic.c"
	.text
	.p2align 4
	.globl	sum
	.type	sum, @function
sum:
.LFB0:
	.cfi_startproc
	endbr64
	subq	$168, %rsp
	.cfi_def_cfa_offset 176
	testb	%al, %al
	je	.L2
	movaps	%xmm0, 32(%rsp)
	movaps	%xmm1, 48(%rsp)
	movaps	%xmm2, 64(%rsp)
	movaps	%xmm3, 80(%rsp)
	movaps	%xmm4, 96(%rsp)
	movaps	%xmm5, 112(%rsp)
	movaps	%xmm6, 128(%rsp)
	movaps	%xmm7, 144(%rsp)
.L2:
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
	leaq	-16(%rsp), %r8
	leaq	176(%rsp), %rax
	movl	$48, 4(%rsp)
	movq	%rax, 8(%rsp)
	movq	%r8, 16(%rsp)
	testl	%edi, %edi
	jle	.L8
	movq	%rax, %rsi
	movl	$48, %ecx
	pxor	%xmm0, %xmm0
	xorl	%eax, %eax
	jmp	.L6
	.p2align 4,,10
	.p2align 3
.L12:
	movl	%ecx, %edx
	addl	$1, %eax
	addl	$16, %ecx
	addq	%r8, %rdx
	addsd	(%rdx), %xmm0
	cmpl	%eax, %edi
	je	.L1
.L6:
	cmpl	$175, %ecx
	jbe	.L12
	movq	%rsi, %rdx
	addl	$1, %eax
	addq	$8, %rsi
	addsd	(%rdx), %xmm0
	cmpl	%eax, %edi
	jne	.L6
.L1:
	movq	24(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L13
	addq	$168, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L8:
	.cfi_restore_state
	pxor	%xmm0, %xmm0
	jmp	.L1
.L13:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE0:
	.size	sum, .-sum
	.p2align 4
	.globl	mixed
	.type	mixed, @function
mixed:
.LFB1:
	.cfi_startproc
	endbr64
	movzbl	(%rdi), %edx
	movq	%rdi, %rcx
	testb	%dl, %dl
	je	.L26
	movl	$1, %eax
	pxor	%xmm1, %xmm1
	jmp	.L25
	.p2align 4,,10
	.p2align 3
.L16:
	movl	(%rsi), %edi
	cmpb	$108, %dl
	je	.L28
	cmpl	$47, %edi
	ja	.L23
	movl	%edi, %edx
	addl	$8, %edi
	addq	16(%rsi), %rdx
	movl	%edi, (%rsi)
.L24:
	pxor	%xmm2, %xmm2
	cvtsi2sdl	(%rdx), %xmm2
.L19:
	mulsd	%xmm2, %xmm0
	movzbl	1(%rcx), %edx
	addq	$1, %rcx
	leal	(%rax,%rax,2), %eax
	addsd	%xmm0, %xmm1
	testb	%dl, %dl
	je	.L14
.L25:
	pxor	%xmm0, %xmm0
	cvtsi2sdl	%eax, %xmm0
	cmpb	$100, %dl
	jne	.L16
	movl	4(%rsi), %edx
	cmpl	$175, %edx
	ja	.L17
	movl	%edx, %edi
	addl	$16, %edx
	addq	16(%rsi), %rdi
	movl	%edx, 4(%rsi)
.L18:
	movsd	(%rdi), %xmm2
	jmp	.L19
	.p2align 4,,10
	.p2align 3
.L28:
	cmpl	$47, %edi
	ja	.L21
	movl	%edi, %edx
	addl	$8, %edi
	addq	16(%rsi), %rdx
	movl	%edi, (%rsi)
.L22:
	pxor	%xmm2, %xmm2
	cvtsi2sdq	(%rdx), %xmm2
	jmp	.L19
	.p2align 4,,10
	.p2align 3
.L23:
	movq	8(%rsi), %rdx
	leaq	8(%rdx), %rdi
	movq	%rdi, 8(%rsi)
	jmp	.L24
	.p2align 4,,10
	.p2align 3
.L17:
	movq	8(%rsi), %rdi
	leaq	8(%rdi), %rdx
	movq	%rdx, 8(%rsi)
	jmp	.L18
	.p2align 4,,10
	.p2align 3
.L26:
	pxor	%xmm1, %xmm1
.L14:
	movapd	%xmm1, %xmm0
	ret
	.p2align 4,,10
	.p2align 3
.L21:
	movq	8(%rsi), %rdx
	leaq	8(%rdx), %rdi
	movq	%rdi, 8(%rsi)
	jmp	.L22
	.cfi_endproc
.LFE1:
	.size	mixed, .-mixed
	.p2align 4
	.globl	told
	.type	told, @function
told:
.LFB2:
	.cfi_startproc
	endbr64
	subq	$248, %rsp
	.cfi_def_cfa_offset 256
	movq	%rdi, %r10
	movq	%rsi, 72(%rsp)
	movq	%rdx, 80(%rsp)
	movq	%rcx, 88(%rsp)
	movq	%r8, 96(%rsp)
	movq	%r9, 104(%rsp)
	testb	%al, %al
	je	.L30
	movaps	%xmm0, 112(%rsp)
	movaps	%xmm1, 128(%rsp)
	movaps	%xmm2, 144(%rsp)
	movaps	%xmm3, 160(%rsp)
	movaps	%xmm4, 176(%rsp)
	movaps	%xmm5, 192(%rsp)
	movaps	%xmm6, 208(%rsp)
	movaps	%xmm7, 224(%rsp)
.L30:
	movq	%fs:40, %rax
	movq	%rax, 56(%rsp)
	xorl	%eax, %eax
	leaq	8(%rsp), %rsi
	movq	%r10, %rdi
	leaq	32(%rsp), %r8
	leaq	256(%rsp), %rax
	movl	$8, 8(%rsp)
	movq	%rax, 16(%rsp)
	leaq	64(%rsp), %rax
	movl	$48, 12(%rsp)
	movdqu	8(%rsp), %xmm1
	movq	%rax, 24(%rsp)
	movq	%rax, 48(%rsp)
	movups	%xmm1, 32(%rsp)
	call	mixed
	movq	%r8, %rsi
	movq	%r10, %rdi
	movapd	%xmm0, %xmm3
	call	mixed
	addsd	%xmm0, %xmm0
	subsd	%xmm0, %xmm3
	movq	56(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L33
	movapd	%xmm3, %xmm0
	addq	$248, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L33:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE2:
	.size	told, .-told
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC4:
	.string	"%.3f\n"
.LC19:
	.string	"idld"
.LC24:
	.string	"ddididlldidd"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB3:
	.cfi_startproc
	endbr64
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	movsd	.LC1(%rip), %xmm2
	leaq	.LC4(%rip), %rbx
	movl	$3, %edi
	movsd	.LC2(%rip), %xmm1
	movsd	.LC3(%rip), %xmm0
	movl	$3, %eax
	call	sum
	movq	%rbx, %rdi
	movl	$1, %eax
	call	printf@PLT
	movsd	.LC5(%rip), %xmm7
	movabsq	$4621819117588971520, %rcx
	movabsq	$4622382067542392832, %rdx
	movabsq	$4621256167635550208, %rsi
	movsd	.LC6(%rip), %xmm6
	movabsq	$4623226492472524800, %rax
	movsd	.LC7(%rip), %xmm5
	pushq	%rax
	.cfi_def_cfa_offset 24
	movsd	.LC8(%rip), %xmm4
	movl	$12, %edi
	movl	$8, %eax
	pushq	%rdx
	.cfi_def_cfa_offset 32
	movsd	.LC9(%rip), %xmm3
	pushq	%rcx
	.cfi_def_cfa_offset 40
	movsd	.LC10(%rip), %xmm2
	pushq	%rsi
	.cfi_def_cfa_offset 48
	movsd	.LC11(%rip), %xmm1
	movsd	.LC12(%rip), %xmm0
	call	sum
	addq	$32, %rsp
	.cfi_def_cfa_offset 16
	movq	%rbx, %rdi
	movl	$1, %eax
	call	printf@PLT
	movl	$3, %edx
	movl	$1, %esi
	movsd	.LC17(%rip), %xmm1
	movsd	.LC18(%rip), %xmm0
	leaq	.LC19(%rip), %rdi
	movl	$2, %eax
	call	told
	movq	%rbx, %rdi
	movl	$1, %eax
	call	printf@PLT
	movsd	.LC20(%rip), %xmm6
	movsd	.LC21(%rip), %xmm5
	movl	$10, %r9d
	movsd	.LC22(%rip), %xmm4
	movsd	.LC23(%rip), %xmm3
	movl	$8, %r8d
	movl	$7, %ecx
	movl	$5, %edx
	movl	$3, %esi
	movl	$7, %eax
	movsd	.LC17(%rip), %xmm2
	movsd	.LC18(%rip), %xmm1
	movsd	.LC3(%rip), %xmm0
	leaq	.LC24(%rip), %rdi
	call	told
	movq	%rbx, %rdi
	movl	$1, %eax
	call	printf@PLT
	xorl	%eax, %eax
	popq	%rbx
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE3:
	.size	main, .-main
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC1:
	.long	0
	.long	-1072660480
	.align 8
.LC2:
	.long	0
	.long	1073872896
	.align 8
.LC3:
	.long	0
	.long	1073217536
	.align 8
.LC5:
	.long	0
	.long	1075838976
	.align 8
.LC6:
	.long	0
	.long	1075576832
	.align 8
.LC7:
	.long	0
	.long	1075314688
	.align 8
.LC8:
	.long	0
	.long	1075052544
	.align 8
.LC9:
	.long	0
	.long	1074790400
	.align 8
.LC10:
	.long	0
	.long	1074266112
	.align 8
.LC11:
	.long	0
	.long	1073741824
	.align 8
.LC12:
	.long	0
	.long	1072693248
	.align 8
.LC17:
	.long	0
	.long	1074921472
	.align 8
.LC18:
	.long	0
	.long	1074003968
	.align 8
.LC20:
	.long	0
	.long	1076396032
	.align 8
.LC21:
	.long	0
	.long	1076297728
	.align 8
.LC22:
	.long	0
	.long	1076035584
	.align 8
.LC23:
	.long	0
	.long	1075445760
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
