# exit: 0
	.file	"gather.c"
	.text
	.type	print_num, @function
print_num:
.LFB6435:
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
.LFE6435:
	.size	print_num, .-print_num
	.globl	main
	.type	main, @function
main:
.LFB6436:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	andq	$-32, %rsp
	subq	$160, %rsp
	.cfi_offset 13, -24
	.cfi_offset 12, -32
	.cfi_offset 3, -40
	movq	%fs:40, %rax
	movq	%rax, 152(%rsp)
	xorl	%eax, %eax
	leaq	table(%rip), %rdx
	vmovdqa	.LC0(%rip), %ymm3
	vpcmpeqd	%ymm1, %ymm1, %ymm1
	vmovdqa	%ymm1, %ymm7
	vpgatherdd	%ymm7, (%rdx,%ymm3,4), %ymm2
	movl	$50, %eax
	vmovd	%eax, %xmm0
	vpbroadcastd	%xmm0, %ymm0
	vpcmpgtd	%ymm0, %ymm2, %ymm4
	vmovdqa	%ymm4, (%rsp)
	vmovdqa	%ymm1, %ymm5
	vpgatherdd	%ymm4, (%rdx,%ymm3,4), %ymm5
	vmovdqa	%ymm5, 64(%rsp)
	vxorpd	%xmm0, %xmm0, %xmm0
	vcmppd	$0, %ymm0, %ymm0, %ymm0
	leaq	weights(%rip), %rax
	vmovdqa	.LC2(%rip), %ymm3
	vgatherqpd	%ymm0, (%rax,%ymm3,8), %ymm7
	vmovapd	%ymm7, 32(%rsp)
	leaq	96(%rsp), %r13
	vpmaskmovd	%ymm2, %ymm1, 96(%rsp)
	movq	%r13, %rbx
	leaq	128(%rsp), %r12
	movq	%r13, %rax
	movl	$0, %edi
.L8:
	movslq	(%rax), %rdx
	addq	%rdx, %rdi
	addq	$4, %rax
	cmpq	%r12, %rax
	jne	.L8
	call	print_num
	vpxor	%xmm0, %xmm0, %xmm0
	vmovdqa	(%rsp), %ymm5
	vpmaskmovd	%ymm0, %ymm5, 96(%rsp)
	vpcmpeqd	%ymm0, %ymm0, %ymm0
	vpmaskmovd	96(%rsp), %ymm0, %ymm0
	vmovdqa	%ymm0, 96(%rsp)
	movq	%r13, %r9
	movabsq	$-3689348814741910323, %r8
	movl	$1, %edi
	movl	$24, %r10d
.L10:
	movl	(%r9), %esi
	movb	$10, 151(%rsp)
	movl	$22, %ecx
.L9:
	movq	%rsi, %rax
	mulq	%r8
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %r11
	addq	%r11, %r11
	movq	%rsi, %rax
	subq	%r11, %rax
	addl	$48, %eax
	movb	%al, 128(%rsp,%rcx)
	movq	%rsi, %rax
	movq	%rdx, %rsi
	movq	%rcx, %r11
	subq	$1, %rcx
	cmpq	$9, %rax
	ja	.L9
	movslq	%r11d, %rax
	leaq	128(%rsp,%rax), %rsi
	movl	%r10d, %edx
	subl	%r11d, %edx
	movslq	%edx, %rdx
	movq	%rdi, %rax
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	addq	$4, %r9
	cmpq	%r12, %r9
	jne	.L10
	vmovdqa	64(%rsp), %ymm7
	vmovdqa	%ymm7, 96(%rsp)
	movabsq	$-3689348814741910323, %r8
	movl	$1, %edi
	movl	$24, %r9d
.L12:
	movl	(%rbx), %esi
	movb	$10, 151(%rsp)
	movl	$22, %ecx
.L11:
	movq	%rsi, %rax
	mulq	%r8
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %r10
	addq	%r10, %r10
	movq	%rsi, %rax
	subq	%r10, %rax
	addl	$48, %eax
	movb	%al, 128(%rsp,%rcx)
	movq	%rsi, %rax
	movq	%rdx, %rsi
	movq	%rcx, %r10
	subq	$1, %rcx
	cmpq	$9, %rax
	ja	.L11
	movslq	%r10d, %rax
	leaq	128(%rsp,%rax), %rsi
	movl	%r9d, %edx
	subl	%r10d, %edx
	movslq	%edx, %rdx
	movq	%rdi, %rax
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	addq	$4, %rbx
	cmpq	%r12, %rbx
	jne	.L12
	vmovapd	32(%rsp), %ymm6
	vunpckhpd	%xmm6, %xmm6, %xmm0
	vaddsd	%xmm6, %xmm0, %xmm0
	vextractf128	$0x1, %ymm6, %xmm1
	vaddsd	%xmm1, %xmm0, %xmm0
	vunpckhpd	%xmm1, %xmm1, %xmm1
	vaddsd	%xmm1, %xmm0, %xmm0
	vmulsd	.LC3(%rip), %xmm0, %xmm0
	vcomisd	.LC4(%rip), %xmm0
	jnb	.L13
	vcvttsd2siq	%xmm0, %rdi
.L14:
	call	print_num
	movq	$0, 128(%rsp)
	movq	$0, 136(%rsp)
	leaq	128(%rsp), %rdi
	movl	$7, %eax
	vmovd	%eax, %xmm0
	vpbroadcastb	%xmm0, %xmm0
	vmovdqa	.LC6(%rip), %xmm1
	vmaskmovdqu	%xmm1, %xmm0
	leaq	144(%rsp), %rcx
	movl	$0, %eax
.L15:
	cmpb	$7, (%rdi)
	sete	%dl
	movzbl	%dl, %edx
	leaq	(%rdx,%rax,2), %rax
	addq	$1, %rdi
	cmpq	%rcx, %rdi
	jne	.L15
	movq	%rax, %rdi
	call	print_num
	movq	152(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L24
	movl	$0, %eax
	leaq	-24(%rbp), %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%rbp
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	ret
.L13:
	.cfi_restore_state
	vsubsd	.LC4(%rip), %xmm0, %xmm0
	vcvttsd2siq	%xmm0, %rdi
	btcq	$63, %rdi
	jmp	.L14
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
