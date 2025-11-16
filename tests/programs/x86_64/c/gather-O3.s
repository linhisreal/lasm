# exit: 0
	.file	"gather.c"
	.text
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB6436:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	vpcmpeqd	%ymm3, %ymm3, %ymm3
	movl	$22, %esi
	leaq	table(%rip), %rdx
	vmovdqa	%ymm3, %ymm7
	vmovdqa	%ymm3, %ymm4
	movabsq	$-3689348814741910323, %r9
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	andq	$-32, %rsp
	subq	$96, %rsp
	.cfi_offset 13, -24
	.cfi_offset 12, -32
	.cfi_offset 3, -40
	vmovdqa	.LC0(%rip), %ymm0
	movq	%fs:40, %rax
	movq	%rax, 88(%rsp)
	xorl	%eax, %eax
	movl	$50, %eax
	leaq	64(%rsp), %r8
	vmovd	%eax, %xmm2
	leaq	weights(%rip), %rax
	vpbroadcastd	%xmm2, %ymm2
	vpgatherdd	%ymm7, (%rdx,%ymm0,4), %ymm5
	vpcmpgtd	%ymm2, %ymm5, %ymm2
	vmovdqa	%ymm2, %ymm6
	vpgatherdd	%ymm6, (%rdx,%ymm0,4), %ymm4
	vxorpd	%xmm0, %xmm0, %xmm0
	vmovdqa	.LC2(%rip), %ymm6
	vcmppd	$0, %ymm0, %ymm0, %ymm0
	vgatherqpd	%ymm0, (%rax,%ymm6,8), %ymm1
	vpmaskmovd	%ymm5, %ymm3, (%rsp)
	vmovdqa	(%rsp), %ymm7
	movb	$10, 87(%rsp)
	vextracti128	$0x1, %ymm7, %xmm0
	vpmovsxdq	%xmm7, %ymm3
	vpmovsxdq	%xmm0, %ymm0
	vpaddq	%ymm3, %ymm0, %ymm0
	vextracti128	$0x1, %ymm0, %xmm3
	vpaddq	%xmm0, %xmm3, %xmm0
	vpsrldq	$8, %xmm0, %xmm3
	vpaddq	%xmm3, %xmm0, %xmm0
	vmovq	%xmm0, %rcx
	.p2align 4,,10
	.p2align 3
.L2:
	movq	%rcx, %rax
	mulq	%r9
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%r8,%rsi)
	movq	%rcx, %rax
	movq	%rdx, %rcx
	movq	%rsi, %rdx
	subq	$1, %rsi
	cmpq	$9, %rax
	ja	.L2
	movl	$24, %ecx
	movl	$1, %eax
	movslq	%edx, %rsi
	subl	%edx, %ecx
	addq	%r8, %rsi
	movq	%rax, %rdi
	movslq	%ecx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	vpxor	%xmm0, %xmm0, %xmm0
	movq	%rsp, %r10
	leaq	32(%rsp), %rbx
	movabsq	$-3689348814741910323, %r9
	vpmaskmovd	%ymm0, %ymm2, (%rsp)
	movq	%r10, %r12
	vpcmpeqd	%ymm0, %ymm0, %ymm0
	movl	$24, %r13d
	vpmaskmovd	(%rsp), %ymm0, %ymm0
	vmovdqa	%ymm0, (%rsp)
	.p2align 4,,10
	.p2align 3
.L4:
	movb	$10, 87(%rsp)
	movl	(%r12), %esi
	movl	$22, %ecx
	.p2align 4,,10
	.p2align 3
.L3:
	movq	%rsi, %rax
	mulq	%r9
	movq	%rsi, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %r11
	addq	%r11, %r11
	subq	%r11, %rax
	movq	%rcx, %r11
	addl	$48, %eax
	movb	%al, (%r8,%rcx)
	movq	%rsi, %rax
	subq	$1, %rcx
	movq	%rdx, %rsi
	cmpq	$9, %rax
	ja	.L3
	movl	%r13d, %edx
	movslq	%r11d, %rsi
	movq	%rdi, %rax
	subl	%r11d, %edx
	addq	%r8, %rsi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	addq	$4, %r12
	cmpq	%r12, %rbx
	jne	.L4
	vmovdqa	%ymm4, (%rsp)
	movl	$1, %edi
	movabsq	$-3689348814741910323, %r9
	movl	$24, %r12d
	.p2align 4,,10
	.p2align 3
.L6:
	movb	$10, 87(%rsp)
	movl	(%r10), %esi
	movl	$22, %ecx
	.p2align 4,,10
	.p2align 3
.L5:
	movq	%rsi, %rax
	mulq	%r9
	movq	%rsi, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %r11
	addq	%r11, %r11
	subq	%r11, %rax
	movq	%rcx, %r11
	addl	$48, %eax
	movb	%al, (%r8,%rcx)
	movq	%rsi, %rax
	subq	$1, %rcx
	movq	%rdx, %rsi
	cmpq	$9, %rax
	ja	.L5
	movl	%r12d, %edx
	movslq	%r11d, %rsi
	movq	%rdi, %rax
	subl	%r11d, %edx
	addq	%r8, %rsi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	addq	$4, %r10
	cmpq	%r10, %rbx
	jne	.L6
	vunpckhpd	%xmm1, %xmm1, %xmm2
	vaddsd	%xmm2, %xmm1, %xmm0
	vextractf128	$0x1, %ymm1, %xmm1
	vaddsd	%xmm1, %xmm0, %xmm0
	vunpckhpd	%xmm1, %xmm1, %xmm1
	vaddsd	%xmm1, %xmm0, %xmm0
	vmulsd	.LC3(%rip), %xmm0, %xmm0
	vmovsd	.LC4(%rip), %xmm1
	vcomisd	%xmm1, %xmm0
	jnb	.L7
	vcvttsd2siq	%xmm0, %rcx
.L8:
	movb	$10, 87(%rsp)
	movl	$22, %esi
	movabsq	$-3689348814741910323, %r9
	.p2align 4,,10
	.p2align 3
.L9:
	movq	%rcx, %rax
	mulq	%r9
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%r8,%rsi)
	movq	%rcx, %rax
	movq	%rdx, %rcx
	movq	%rsi, %rdx
	subq	$1, %rsi
	cmpq	$9, %rax
	ja	.L9
	movl	$24, %ecx
	movl	$1, %eax
	movslq	%edx, %rsi
	subl	%edx, %ecx
	addq	%r8, %rsi
	movq	%rax, %rdi
	movslq	%ecx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	vpxor	%xmm0, %xmm0, %xmm0
	movl	$7, %eax
	leaq	48(%rsp), %rdi
	xorl	%edx, %edx
	vmovdqa	%xmm0, 48(%rsp)
	vmovd	%eax, %xmm0
	vmovdqa	.LC6(%rip), %xmm1
	movl	$22, %ecx
	movabsq	$-3689348814741910323, %r9
	vpbroadcastb	%xmm0, %xmm0
	vmaskmovdqu	%xmm1, %xmm0
	cmpb	$7, 48(%rsp)
	movb	$10, 87(%rsp)
	sete	%dl
	xorl	%eax, %eax
	cmpb	$7, 49(%rsp)
	sete	%al
	leaq	(%rax,%rdx,2), %rdx
	xorl	%eax, %eax
	cmpb	$7, 50(%rsp)
	sete	%al
	leaq	(%rax,%rdx,2), %rdx
	xorl	%eax, %eax
	cmpb	$7, 51(%rsp)
	sete	%al
	leaq	(%rax,%rdx,2), %rdx
	xorl	%eax, %eax
	cmpb	$7, 52(%rsp)
	sete	%al
	leaq	(%rax,%rdx,2), %rdx
	xorl	%eax, %eax
	cmpb	$7, 53(%rsp)
	sete	%al
	leaq	(%rax,%rdx,2), %rdx
	xorl	%eax, %eax
	cmpb	$7, 54(%rsp)
	sete	%al
	leaq	(%rax,%rdx,2), %rdx
	xorl	%eax, %eax
	cmpb	$7, 55(%rsp)
	sete	%al
	leaq	(%rax,%rdx,2), %rdx
	xorl	%eax, %eax
	cmpb	$7, 56(%rsp)
	sete	%al
	leaq	(%rax,%rdx,2), %rdx
	xorl	%eax, %eax
	cmpb	$7, 57(%rsp)
	sete	%al
	leaq	(%rax,%rdx,2), %rdx
	xorl	%eax, %eax
	cmpb	$7, 58(%rsp)
	sete	%al
	leaq	(%rax,%rdx,2), %rdx
	xorl	%eax, %eax
	cmpb	$7, 59(%rsp)
	sete	%al
	leaq	(%rax,%rdx,2), %rdx
	xorl	%eax, %eax
	cmpb	$7, 60(%rsp)
	sete	%al
	leaq	(%rax,%rdx,2), %rdx
	xorl	%eax, %eax
	cmpb	$7, 61(%rsp)
	sete	%al
	leaq	(%rax,%rdx,2), %rdx
	xorl	%eax, %eax
	cmpb	$7, 62(%rsp)
	sete	%al
	leaq	(%rax,%rdx,2), %rdx
	xorl	%eax, %eax
	cmpb	$7, 63(%rsp)
	sete	%al
	leaq	(%rax,%rdx,2), %rsi
	.p2align 4,,10
	.p2align 3
.L10:
	movq	%rsi, %rax
	mulq	%r9
	movq	%rsi, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%r8,%rcx)
	movq	%rsi, %rax
	movq	%rdx, %rsi
	movq	%rcx, %rdx
	subq	$1, %rcx
	cmpq	$9, %rax
	ja	.L10
	movslq	%edx, %rcx
	movl	$1, %eax
	leaq	(%r8,%rcx), %rsi
	movl	$24, %ecx
	movq	%rax, %rdi
	subl	%edx, %ecx
	movslq	%ecx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	88(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L21
	xorl	%eax, %eax
	vzeroupper
	leaq	-24(%rbp), %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%rbp
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	ret
.L7:
	.cfi_restore_state
	vsubsd	%xmm1, %xmm0, %xmm0
	vcvttsd2siq	%xmm0, %rcx
	btcq	$63, %rcx
	jmp	.L8
.L21:
	vzeroupper
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE6436:
	.size	main, .-main
	.section	.rodata
	.align 32
	.type	weights, @object
	.size	weights, 64
weights:
	.long	0
	.long	1071644672
	.long	0
	.long	1072955392
	.long	0
	.long	1073741824
	.long	0
	.long	1072168960
	.long	0
	.long	1073217536
	.long	0
	.long	1074266112
	.long	0
	.long	1070596096
	.long	0
	.long	1072693248
	.align 32
	.type	table, @object
	.size	table, 128
table:
	.long	3
	.long	141
	.long	59
	.long	26
	.long	53
	.long	58
	.long	97
	.long	93
	.long	23
	.long	84
	.long	62
	.long	64
	.long	33
	.long	83
	.long	27
	.long	95
	.long	2
	.long	88
	.long	41
	.long	97
	.long	16
	.long	93
	.long	99
	.long	37
	.long	51
	.long	5
	.long	82
	.long	9
	.long	74
	.long	94
	.long	45
	.long	92
	.section	.rodata.cst32,"aM",@progbits,32
	.align 32
.LC0:
	.long	31
	.long	0
	.long	7
	.long	12
	.long	3
	.long	28
	.long	19
	.long	5
	.align 32
.LC2:
	.quad	6
	.quad	1
	.quad	5
	.quad	3
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC3:
	.long	0
	.long	1079574528
	.align 8
.LC4:
	.long	0
	.long	1138753536
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC6:
	.byte	-1
	.byte	0
	.byte	-1
	.byte	0
	.byte	0
	.byte	0
	.byte	-1
	.byte	-1
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	-1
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
