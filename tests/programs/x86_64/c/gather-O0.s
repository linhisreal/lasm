# exit: 0
	.file	"gather.c"
	.text
	.type	sys3, @function
sys3:
.LFB4863:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movq	%rdi, -24(%rbp)
	movq	%rsi, -32(%rbp)
	movq	%rdx, -40(%rbp)
	movq	%rcx, -48(%rbp)
	movq	-24(%rbp), %rax
	movq	-32(%rbp), %rdi
	movq	-40(%rbp), %rsi
	movq	-48(%rbp), %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4863:
	.size	sys3, .-sys3
	.type	print, @function
print:
.LFB4864:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$16, %rsp
	movq	%rdi, -8(%rbp)
	movq	%rsi, -16(%rbp)
	movq	-8(%rbp), %rax
	movq	-16(%rbp), %rdx
	movq	%rdx, %rcx
	movq	%rax, %rdx
	movl	$1, %esi
	movl	$1, %edi
	call	sys3
	nop
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4864:
	.size	print, .-print
	.type	print_num, @function
print_num:
.LFB4865:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$64, %rsp
	movq	%rdi, -56(%rbp)
	movq	%fs:40, %rax
	movq	%rax, -8(%rbp)
	xorl	%eax, %eax
	movl	$23, -36(%rbp)
	movl	-36(%rbp), %eax
	cltq
	movb	$10, -32(%rbp,%rax)
.L5:
	movq	-56(%rbp), %rcx
	movabsq	$-3689348814741910323, %rdx
	movq	%rcx, %rax
	mulq	%rdx
	shrq	$3, %rdx
	movq	%rdx, %rax
	salq	$2, %rax
	addq	%rdx, %rax
	addq	%rax, %rax
	subq	%rax, %rcx
	movq	%rcx, %rdx
	movl	%edx, %eax
	addl	$48, %eax
	subl	$1, -36(%rbp)
	movl	%eax, %edx
	movl	-36(%rbp), %eax
	cltq
	movb	%dl, -32(%rbp,%rax)
	movq	-56(%rbp), %rax
	movabsq	$-3689348814741910323, %rdx
	mulq	%rdx
	movq	%rdx, %rax
	shrq	$3, %rax
	movq	%rax, -56(%rbp)
	cmpq	$0, -56(%rbp)
	jne	.L5
	movl	$24, %eax
	subl	-36(%rbp), %eax
	cltq
	movl	-36(%rbp), %edx
	movslq	%edx, %rdx
	leaq	-32(%rbp), %rcx
	addq	%rcx, %rdx
	movq	%rax, %rsi
	movq	%rdx, %rdi
	call	print
	nop
	movq	-8(%rbp), %rax
	subq	%fs:40, %rax
	je	.L6
	call	__stack_chk_fail@PLT
.L6:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4865:
	.size	print_num, .-print_num
	.section	.rodata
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
	.text
	.globl	main
	.type	main, @function
main:
.LFB4866:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	andq	$-32, %rsp
	subq	$1056, %rsp
	.cfi_offset 15, -24
	.cfi_offset 14, -32
	.cfi_offset 13, -40
	.cfi_offset 12, -48
	.cfi_offset 3, -56
	movq	%fs:40, %rax
	movq	%rax, 1048(%rsp)
	xorl	%eax, %eax
	movl	$31, 116(%rsp)
	movl	$0, 120(%rsp)
	movl	$7, 124(%rsp)
	movl	$12, 128(%rsp)
	movl	$3, 132(%rsp)
	movl	$28, 136(%rsp)
	movl	$19, 140(%rsp)
	movl	$5, 144(%rsp)
	movl	144(%rsp), %eax
	movl	%eax, 148(%rsp)
	movl	140(%rsp), %eax
	movl	%eax, 152(%rsp)
	movl	136(%rsp), %eax
	movl	%eax, 156(%rsp)
	movl	132(%rsp), %eax
	movl	%eax, 160(%rsp)
	movl	128(%rsp), %eax
	movl	%eax, 164(%rsp)
	movl	124(%rsp), %eax
	movl	%eax, 168(%rsp)
	movl	120(%rsp), %eax
	movl	%eax, 172(%rsp)
	movl	116(%rsp), %eax
	movl	%eax, 176(%rsp)
	movl	148(%rsp), %eax
	vmovd	152(%rsp), %xmm0
	vpinsrd	$1, %eax, %xmm0, %xmm1
	movl	156(%rsp), %eax
	vmovd	160(%rsp), %xmm0
	vpinsrd	$1, %eax, %xmm0, %xmm0
	vpunpcklqdq	%xmm1, %xmm0, %xmm1
	movl	164(%rsp), %eax
	vmovd	168(%rsp), %xmm0
	vpinsrd	$1, %eax, %xmm0, %xmm2
	movl	172(%rsp), %eax
	vmovd	176(%rsp), %xmm0
	vpinsrd	$1, %eax, %xmm0, %xmm0
	vpunpcklqdq	%xmm2, %xmm0, %xmm0
	vinserti128	$0x1, %xmm1, %ymm0, %ymm0
	nop
	vmovdqa	%ymm0, 384(%rsp)
	movl	$-1, 112(%rsp)
	vpbroadcastd	112(%rsp), %ymm0
	vmovdqa	%ymm0, %ymm2
	vmovdqa	384(%rsp), %ymm1
	vpxor	%xmm0, %xmm0, %xmm0
	leaq	table(%rip), %rax
	vpgatherdd	%ymm2, (%rax,%ymm1,4), %ymm0
	vmovdqa	%ymm0, 416(%rsp)
	movl	$50, 108(%rsp)
	vpbroadcastd	108(%rsp), %ymm0
	vmovdqa	%ymm0, %ymm1
	vmovdqa	416(%rsp), %ymm0
	vmovdqa	%ymm0, 640(%rsp)
	vmovdqa	%ymm1, 672(%rsp)
	vmovdqa	640(%rsp), %ymm0
	vmovdqa	672(%rsp), %ymm1
	vpcmpgtd	%ymm1, %ymm0, %ymm0
	vmovdqa	%ymm0, 448(%rsp)
	vmovdqa	448(%rsp), %ymm0
	vmovdqa	384(%rsp), %ymm1
	movl	$-1, 104(%rsp)
	vpbroadcastd	104(%rsp), %ymm2
	leaq	table(%rip), %rax
	vpgatherdd	%ymm0, (%rax,%ymm1,4), %ymm2
	vmovdqa	%ymm2, %ymm0
	vmovdqa	%ymm0, 480(%rsp)
	vxorpd	%xmm1, %xmm1, %xmm1
	vxorpd	%xmm0, %xmm0, %xmm0
	vcmppd	$0, %ymm1, %ymm0, %ymm0
	movq	$6, 208(%rsp)
	movq	$1, 216(%rsp)
	movq	$5, 224(%rsp)
	movq	$3, 232(%rsp)
	movq	232(%rsp), %rax
	movq	%rax, 240(%rsp)
	movq	224(%rsp), %rax
	movq	%rax, 248(%rsp)
	movq	216(%rsp), %rax
	movq	%rax, 256(%rsp)
	movq	208(%rsp), %rax
	movq	%rax, 264(%rsp)
	movq	240(%rsp), %rax
	vmovq	248(%rsp), %xmm1
	vpinsrq	$1, %rax, %xmm1, %xmm2
	movq	256(%rsp), %rax
	vmovq	264(%rsp), %xmm1
	vpinsrq	$1, %rax, %xmm1, %xmm1
	vinserti128	$0x1, %xmm2, %ymm1, %ymm1
	vmovdqa	%ymm1, %ymm2
	nop
	vxorpd	%xmm1, %xmm1, %xmm1
	leaq	weights(%rip), %rax
	vgatherqpd	%ymm0, (%rax,%ymm2,8), %ymm1
	vmovapd	%ymm1, %ymm0
	vmovapd	%ymm0, 512(%rsp)
	movl	$-1, 100(%rsp)
	vpbroadcastd	100(%rsp), %ymm0
	leaq	960(%rsp), %rax
	movq	%rax, 200(%rsp)
	vmovdqa	%ymm0, 576(%rsp)
	vmovdqa	416(%rsp), %ymm0
	vmovdqa	%ymm0, 608(%rsp)
	vmovdqa	608(%rsp), %ymm0
	vmovdqa	576(%rsp), %ymm1
	movq	200(%rsp), %rax
	vpmaskmovd	%ymm0, %ymm1, (%rax)
	nop
	movq	$0, 184(%rsp)
	movl	$0, 84(%rsp)
	jmp	.L21
.L22:
	movl	84(%rsp), %eax
	cltq
	movl	960(%rsp,%rax,4), %eax
	cltq
	addq	%rax, 184(%rsp)
	addl	$1, 84(%rsp)
.L21:
	cmpl	$7, 84(%rsp)
	jle	.L22
	movq	184(%rsp), %rax
	movq	%rax, %rdi
	call	print_num
	movl	$0, 180(%rsp)
	vpbroadcastd	180(%rsp), %ymm0
	vmovdqa	%ymm0, %ymm1
	leaq	960(%rsp), %rax
	movq	%rax, 288(%rsp)
	vmovdqa	448(%rsp), %ymm0
	vmovdqa	%ymm0, 832(%rsp)
	vmovdqa	%ymm1, 864(%rsp)
	vmovdqa	864(%rsp), %ymm0
	vmovdqa	832(%rsp), %ymm1
	movq	288(%rsp), %rax
	vpmaskmovd	%ymm0, %ymm1, (%rax)
	nop
	vpxor	%xmm0, %xmm0, %xmm0
	vpxor	%xmm1, %xmm1, %xmm1
	vmovdqa	%ymm1, 768(%rsp)
	vmovdqa	%ymm0, 800(%rsp)
	vmovdqa	768(%rsp), %ymm1
	vmovdqa	800(%rsp), %ymm0
	vpcmpeqd	%ymm0, %ymm1, %ymm0
	leaq	960(%rsp), %rax
	movq	%rax, 280(%rsp)
	vmovdqa	%ymm0, 736(%rsp)
	vmovdqa	736(%rsp), %ymm0
	movq	280(%rsp), %rax
	vpmaskmovd	(%rax), %ymm0, %ymm0
	vmovdqa	%ymm0, 544(%rsp)
	leaq	960(%rsp), %rax
	movq	%rax, 272(%rsp)
	vmovdqa	544(%rsp), %ymm0
	vmovdqa	%ymm0, 704(%rsp)
	vmovdqa	704(%rsp), %ymm0
	movq	272(%rsp), %rax
	vmovdqu	%ymm0, (%rax)
	nop
	movl	$0, 88(%rsp)
	jmp	.L28
.L29:
	movl	88(%rsp), %eax
	cltq
	movl	960(%rsp,%rax,4), %eax
	movl	%eax, %eax
	movq	%rax, %rdi
	call	print_num
	addl	$1, 88(%rsp)
.L28:
	cmpl	$7, 88(%rsp)
	jle	.L29
	leaq	960(%rsp), %rax
	movq	%rax, 296(%rsp)
	vmovdqa	480(%rsp), %ymm0
	vmovdqa	%ymm0, 896(%rsp)
	vmovdqa	896(%rsp), %ymm0
	movq	296(%rsp), %rax
	vmovdqu	%ymm0, (%rax)
	nop
	movl	$0, 92(%rsp)
	jmp	.L30
.L31:
	movl	92(%rsp), %eax
	cltq
	movl	960(%rsp,%rax,4), %eax
	movl	%eax, %eax
	movq	%rax, %rdi
	call	print_num
	addl	$1, 92(%rsp)
.L30:
	cmpl	$7, 92(%rsp)
	jle	.L31
	leaq	992(%rsp), %rax
	movq	%rax, 312(%rsp)
	vmovapd	512(%rsp), %ymm0
	vmovapd	%ymm0, 928(%rsp)
	vmovapd	928(%rsp), %ymm0
	movq	312(%rsp), %rax
	vmovupd	%ymm0, (%rax)
	nop
	vmovsd	992(%rsp), %xmm1
	vmovsd	1000(%rsp), %xmm0
	vaddsd	%xmm0, %xmm1, %xmm1
	vmovsd	1008(%rsp), %xmm0
	vaddsd	%xmm0, %xmm1, %xmm1
	vmovsd	1016(%rsp), %xmm0
	vaddsd	%xmm0, %xmm1, %xmm1
	vmovsd	.LC0(%rip), %xmm0
	vmulsd	%xmm0, %xmm1, %xmm0
	vcomisd	.LC1(%rip), %xmm0
	jnb	.L32
	vcvttsd2siq	%xmm0, %rax
	jmp	.L33
.L32:
	vmovsd	.LC1(%rip), %xmm1
	vsubsd	%xmm1, %xmm0, %xmm0
	vcvttsd2siq	%xmm0, %rax
	movabsq	$-9223372036854775808, %rdx
	xorq	%rdx, %rax
.L33:
	movq	%rax, %rdi
	call	print_num
	movq	$0, 1024(%rsp)
	movq	$0, 1032(%rsp)
	movb	$7, 67(%rsp)
	movsbl	67(%rsp), %edx
	movsbl	67(%rsp), %ecx
	movsbl	67(%rsp), %esi
	movsbl	67(%rsp), %edi
	movsbl	67(%rsp), %r8d
	movsbl	67(%rsp), %r9d
	movsbl	67(%rsp), %r10d
	movsbl	67(%rsp), %r11d
	movsbl	67(%rsp), %ebx
	movsbl	67(%rsp), %r12d
	movsbl	67(%rsp), %r13d
	movsbl	67(%rsp), %r14d
	movsbl	67(%rsp), %r15d
	movsbl	67(%rsp), %eax
	movl	%eax, 28(%rsp)
	movsbl	67(%rsp), %eax
	movl	%eax, 24(%rsp)
	movsbl	67(%rsp), %eax
	movb	%al, 68(%rsp)
	movzbl	24(%rsp), %eax
	movb	%al, 69(%rsp)
	movzbl	28(%rsp), %eax
	movb	%al, 70(%rsp)
	movb	%r15b, 71(%rsp)
	movb	%r14b, 72(%rsp)
	movb	%r13b, 73(%rsp)
	movb	%r12b, 74(%rsp)
	movb	%bl, 75(%rsp)
	movb	%r11b, 76(%rsp)
	movb	%r10b, 77(%rsp)
	movb	%r9b, 78(%rsp)
	movb	%r8b, 79(%rsp)
	movb	%dil, 80(%rsp)
	movb	%sil, 81(%rsp)
	movb	%cl, 82(%rsp)
	movb	%dl, 83(%rsp)
	movzbl	83(%rsp), %eax
	vmovd	%eax, %xmm0
	movzbl	82(%rsp), %eax
	vpinsrb	$1, %eax, %xmm0, %xmm0
	vmovdqa	%xmm0, %xmm1
	movzbl	81(%rsp), %eax
	vmovd	%eax, %xmm0
	movzbl	80(%rsp), %eax
	vpinsrb	$1, %eax, %xmm0, %xmm0
	vmovdqa	%xmm0, %xmm8
	movzbl	79(%rsp), %eax
	vmovd	%eax, %xmm0
	movzbl	78(%rsp), %eax
	vpinsrb	$1, %eax, %xmm0, %xmm0
	vmovdqa	%xmm0, %xmm4
	movzbl	77(%rsp), %eax
	vmovd	%eax, %xmm0
	movzbl	76(%rsp), %eax
	vpinsrb	$1, %eax, %xmm0, %xmm0
	vmovdqa	%xmm0, %xmm7
	movzbl	75(%rsp), %eax
	vmovd	%eax, %xmm0
	movzbl	74(%rsp), %eax
	vpinsrb	$1, %eax, %xmm0, %xmm0
	vmovdqa	%xmm0, %xmm2
	movzbl	73(%rsp), %eax
	vmovd	%eax, %xmm0
	movzbl	72(%rsp), %eax
	vpinsrb	$1, %eax, %xmm0, %xmm0
	vmovdqa	%xmm0, %xmm6
	movzbl	71(%rsp), %eax
	vmovd	%eax, %xmm0
	movzbl	70(%rsp), %eax
	vpinsrb	$1, %eax, %xmm0, %xmm0
	vmovdqa	%xmm0, %xmm3
	movzbl	69(%rsp), %eax
	vmovd	%eax, %xmm0
	movzbl	68(%rsp), %eax
	vpinsrb	$1, %eax, %xmm0, %xmm0
	vmovdqa	%xmm0, %xmm5
	vpunpcklwd	%xmm8, %xmm1, %xmm0
	vmovdqa	%xmm0, %xmm1
	vpunpcklwd	%xmm7, %xmm4, %xmm0
	vmovdqa	%xmm0, %xmm4
	vpunpcklwd	%xmm6, %xmm2, %xmm0
	vmovdqa	%xmm0, %xmm2
	vpunpcklwd	%xmm5, %xmm3, %xmm0
	vmovdqa	%xmm0, %xmm3
	vpunpckldq	%xmm4, %xmm1, %xmm0
	vmovdqa	%xmm0, %xmm1
	vpunpckldq	%xmm3, %xmm2, %xmm0
	vpunpcklqdq	%xmm0, %xmm1, %xmm0
	nop
	vmovdqa	%xmm0, 320(%rsp)
	movb	$-1, 35(%rsp)
	movb	$0, 36(%rsp)
	movb	$-1, 37(%rsp)
	movb	$0, 38(%rsp)
	movb	$0, 39(%rsp)
	movb	$0, 40(%rsp)
	movb	$-1, 41(%rsp)
	movb	$-1, 42(%rsp)
	movb	$0, 43(%rsp)
	movb	$0, 44(%rsp)
	movb	$0, 45(%rsp)
	movb	$0, 46(%rsp)
	movb	$0, 47(%rsp)
	movb	$0, 48(%rsp)
	movb	$0, 49(%rsp)
	movb	$-1, 50(%rsp)
	movsbl	35(%rsp), %edx
	movsbl	36(%rsp), %ecx
	movsbl	37(%rsp), %esi
	movsbl	38(%rsp), %edi
	movsbl	39(%rsp), %r8d
	movsbl	40(%rsp), %r9d
	movsbl	41(%rsp), %r10d
	movsbl	42(%rsp), %r11d
	movsbl	43(%rsp), %ebx
	movsbl	44(%rsp), %r12d
	movsbl	45(%rsp), %r13d
	movsbl	46(%rsp), %r14d
	movsbl	47(%rsp), %r15d
	movsbl	48(%rsp), %eax
	movl	%eax, 28(%rsp)
	movsbl	49(%rsp), %eax
	movl	%eax, 24(%rsp)
	movsbl	50(%rsp), %eax
	movb	%al, 51(%rsp)
	movzbl	24(%rsp), %eax
	movb	%al, 52(%rsp)
	movzbl	28(%rsp), %eax
	movb	%al, 53(%rsp)
	movb	%r15b, 54(%rsp)
	movb	%r14b, 55(%rsp)
	movb	%r13b, 56(%rsp)
	movb	%r12b, 57(%rsp)
	movb	%bl, 58(%rsp)
	movb	%r11b, 59(%rsp)
	movb	%r10b, 60(%rsp)
	movb	%r9b, 61(%rsp)
	movb	%r8b, 62(%rsp)
	movb	%dil, 63(%rsp)
	movb	%sil, 64(%rsp)
	movb	%cl, 65(%rsp)
	movb	%dl, 66(%rsp)
	movzbl	66(%rsp), %eax
	vmovd	%eax, %xmm0
	movzbl	65(%rsp), %eax
	vpinsrb	$1, %eax, %xmm0, %xmm0
	vmovdqa	%xmm0, %xmm1
	movzbl	64(%rsp), %eax
	vmovd	%eax, %xmm0
	movzbl	63(%rsp), %eax
	vpinsrb	$1, %eax, %xmm0, %xmm0
	vmovdqa	%xmm0, %xmm8
	movzbl	62(%rsp), %eax
	vmovd	%eax, %xmm0
	movzbl	61(%rsp), %eax
	vpinsrb	$1, %eax, %xmm0, %xmm0
	vmovdqa	%xmm0, %xmm4
	movzbl	60(%rsp), %eax
	vmovd	%eax, %xmm0
	movzbl	59(%rsp), %eax
	vpinsrb	$1, %eax, %xmm0, %xmm0
	vmovdqa	%xmm0, %xmm7
	movzbl	58(%rsp), %eax
	vmovd	%eax, %xmm0
	movzbl	57(%rsp), %eax
	vpinsrb	$1, %eax, %xmm0, %xmm0
	vmovdqa	%xmm0, %xmm2
	movzbl	56(%rsp), %eax
	vmovd	%eax, %xmm0
	movzbl	55(%rsp), %eax
	vpinsrb	$1, %eax, %xmm0, %xmm0
	vmovdqa	%xmm0, %xmm6
	movzbl	54(%rsp), %eax
	vmovd	%eax, %xmm0
	movzbl	53(%rsp), %eax
	vpinsrb	$1, %eax, %xmm0, %xmm0
	vmovdqa	%xmm0, %xmm3
	movzbl	52(%rsp), %eax
	vmovd	%eax, %xmm0
	movzbl	51(%rsp), %eax
	vpinsrb	$1, %eax, %xmm0, %xmm0
	vmovdqa	%xmm0, %xmm5
	vpunpcklwd	%xmm8, %xmm1, %xmm0
	vmovdqa	%xmm0, %xmm1
	vpunpcklwd	%xmm7, %xmm4, %xmm0
	vmovdqa	%xmm0, %xmm4
	vpunpcklwd	%xmm6, %xmm2, %xmm0
	vmovdqa	%xmm0, %xmm2
	vpunpcklwd	%xmm5, %xmm3, %xmm0
	vmovdqa	%xmm0, %xmm3
	vpunpckldq	%xmm4, %xmm1, %xmm0
	vmovdqa	%xmm0, %xmm1
	vpunpckldq	%xmm3, %xmm2, %xmm0
	vpunpcklqdq	%xmm0, %xmm1, %xmm0
	nop
	vmovdqa	%xmm0, 336(%rsp)
	vmovdqa	320(%rsp), %xmm0
	vmovdqa	%xmm0, 352(%rsp)
	vmovdqa	336(%rsp), %xmm0
	vmovdqa	%xmm0, 368(%rsp)
	leaq	1024(%rsp), %rax
	movq	%rax, 304(%rsp)
	vmovdqa	368(%rsp), %xmm1
	vmovdqa	352(%rsp), %xmm0
	movq	304(%rsp), %rax
	movq	%rax, %rdi
	vmaskmovdqu	%xmm1, %xmm0
	nop
	movq	$0, 192(%rsp)
	movl	$0, 96(%rsp)
	jmp	.L38
.L39:
	movq	192(%rsp), %rax
	leaq	(%rax,%rax), %rdx
	movl	96(%rsp), %eax
	cltq
	movzbl	1024(%rsp,%rax), %eax
	cmpb	$7, %al
	sete	%al
	movzbl	%al, %eax
	addq	%rdx, %rax
	movq	%rax, 192(%rsp)
	addl	$1, 96(%rsp)
.L38:
	cmpl	$15, 96(%rsp)
	jle	.L39
	movq	192(%rsp), %rax
	movq	%rax, %rdi
	call	print_num
	movl	$0, %eax
	movq	1048(%rsp), %rdx
	subq	%fs:40, %rdx
	je	.L41
	call	__stack_chk_fail@PLT
.L41:
	leaq	-40(%rbp), %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4866:
	.size	main, .-main
	.section	.rodata
	.align 8
.LC0:
	.long	0
	.long	1079574528
	.align 8
.LC1:
	.long	0
	.long	1138753536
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
