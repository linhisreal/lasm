# exit: 0
	.file	"gather.c"
	.text
	.p2align 4
	.type	print_num, @function
print_num:
.LFB6435:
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
	jne	.L8
	addq	$40, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L8:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE6435:
	.size	print_num, .-print_num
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
	leaq	table(%rip), %rdx
	vmovdqa	%ymm3, %ymm7
	vmovdqa	%ymm3, %ymm5
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%r12
	.cfi_offset 12, -24
	movl	$24, %r12d
	pushq	%rbx
	andq	$-32, %rsp
	subq	$160, %rsp
	.cfi_offset 3, -32
	vmovdqa	.LC0(%rip), %ymm0
	movq	%fs:40, %rax
	movq	%rax, 152(%rsp)
	xorl	%eax, %eax
	movl	$50, %eax
	leaq	96(%rsp), %rbx
	vmovd	%eax, %xmm4
	leaq	weights(%rip), %rax
	vpbroadcastd	%xmm4, %ymm4
	vpgatherdd	%ymm7, (%rdx,%ymm0,4), %ymm1
	vpcmpgtd	%ymm4, %ymm1, %ymm4
	vmovdqa	%ymm4, %ymm6
	vmovdqa	%ymm4, (%rsp)
	vpgatherdd	%ymm6, (%rdx,%ymm0,4), %ymm5
	vxorpd	%xmm0, %xmm0, %xmm0
	vmovdqa	.LC2(%rip), %ymm6
	vcmppd	$0, %ymm0, %ymm0, %ymm0
	vmovdqa	%ymm5, 32(%rsp)
	vgatherqpd	%ymm0, (%rax,%ymm6,8), %ymm2
	vpmaskmovd	%ymm1, %ymm3, 96(%rsp)
	vmovdqa	96(%rsp), %ymm7
	vmovapd	%ymm2, 64(%rsp)
	vextracti128	$0x1, %ymm7, %xmm1
	vpmovsxdq	%xmm7, %ymm0
	vpmovsxdq	%xmm1, %ymm1
	vpaddq	%ymm0, %ymm1, %ymm1
	vextracti128	$0x1, %ymm1, %xmm0
	vpaddq	%xmm1, %xmm0, %xmm0
	vpsrldq	$8, %xmm0, %xmm1
	vpaddq	%xmm1, %xmm0, %xmm0
	vmovq	%xmm0, %rdi
	vzeroupper
	call	print_num
	movq	%rbx, %r8
	vpxor	%xmm0, %xmm0, %xmm0
	vpcmpeqd	%ymm3, %ymm3, %ymm3
	vmovdqa	(%rsp), %ymm4
	movq	%r8, %r10
	movl	$1, %edi
	vmovdqa	32(%rsp), %ymm5
	vmovapd	64(%rsp), %ymm2
	leaq	128(%rsp), %rbx
	movabsq	$-3689348814741910323, %r9
	vpmaskmovd	%ymm0, %ymm4, 96(%rsp)
	vpmaskmovd	96(%rsp), %ymm3, %ymm3
	vmovdqa	%ymm3, 96(%rsp)
	.p2align 4,,10
	.p2align 3
.L11:
	movb	$10, 151(%rsp)
	movl	(%r10), %esi
	movl	$22, %ecx
	.p2align 4,,10
	.p2align 3
.L10:
	movq	%rsi, %rax
	mulq	%r9
	movq	%rsi, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %r11
	addq	%r11, %r11
	subq	%r11, %rax
	movq	%rcx, %r11
	addl	$48, %eax
	movb	%al, (%rbx,%rcx)
	movq	%rsi, %rax
	subq	$1, %rcx
	movq	%rdx, %rsi
	cmpq	$9, %rax
	ja	.L10
	movl	%r12d, %edx
	movslq	%r11d, %rsi
	movq	%rdi, %rax
	subl	%r11d, %edx
	addq	%rbx, %rsi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	addq	$4, %r10
	cmpq	%r10, %rbx
	jne	.L11
	vmovdqa	%ymm5, 96(%rsp)
	movl	$1, %edi
	movabsq	$-3689348814741910323, %r9
	movl	$24, %r10d
	.p2align 4,,10
	.p2align 3
.L13:
	movb	$10, 151(%rsp)
	movl	(%r8), %esi
	movl	$22, %ecx
	.p2align 4,,10
	.p2align 3
.L12:
	movq	%rsi, %rax
	mulq	%r9
	movq	%rsi, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %r11
	addq	%r11, %r11
	subq	%r11, %rax
	movq	%rcx, %r11
	addl	$48, %eax
	movb	%al, (%rbx,%rcx)
	movq	%rsi, %rax
	subq	$1, %rcx
	movq	%rdx, %rsi
	cmpq	$9, %rax
	ja	.L12
	movl	%r10d, %edx
	movslq	%r11d, %rsi
	movq	%rdi, %rax
	subl	%r11d, %edx
	addq	%rbx, %rsi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	addq	$4, %r8
	cmpq	%rbx, %r8
	jne	.L13
	vunpckhpd	%xmm2, %xmm2, %xmm1
	vaddsd	%xmm1, %xmm2, %xmm0
	vextractf128	$0x1, %ymm2, %xmm1
	vaddsd	%xmm1, %xmm0, %xmm0
	vunpckhpd	%xmm1, %xmm1, %xmm1
	vaddsd	%xmm1, %xmm0, %xmm0
	vmulsd	.LC3(%rip), %xmm0, %xmm0
	vmovsd	.LC4(%rip), %xmm1
	vcomisd	%xmm1, %xmm0
	jnb	.L14
	vcvttsd2siq	%xmm0, %rdi
.L15:
	vzeroupper
	call	print_num
	vpxor	%xmm0, %xmm0, %xmm0
	movl	$7, %eax
	vmovdqa	%xmm0, 128(%rsp)
	vmovd	%eax, %xmm0
	vmovdqa	.LC6(%rip), %xmm1
	movq	%rbx, %rdi
	vpbroadcastb	%xmm0, %xmm0
	leaq	144(%rsp), %rdx
	vmaskmovdqu	%xmm1, %xmm0
	xorl	%edi, %edi
	.p2align 4,,10
	.p2align 3
.L16:
	xorl	%eax, %eax
	cmpb	$7, (%rbx)
	sete	%al
	addq	$1, %rbx
	leaq	(%rax,%rdi,2), %rdi
	cmpq	%rbx, %rdx
	jne	.L16
	call	print_num
	movq	152(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L24
	leaq	-16(%rbp), %rsp
	xorl	%eax, %eax
	popq	%rbx
	popq	%r12
	popq	%rbp
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	ret
.L14:
	.cfi_restore_state
	vsubsd	%xmm1, %xmm0, %xmm0
	vcvttsd2siq	%xmm0, %rdi
	btcq	$63, %rdi
	jmp	.L15
.L24:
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
