# exit: 5
	.file	"simd.c"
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
	.local	px
	.comm	px,64,32
	.local	py
	.comm	py,64,32
	.local	sw
	.comm	sw,128,32
	.local	si
	.comm	si,256,32
	.local	sj
	.comm	sj,256,32
	.data
	.align 4
	.type	seed, @object
	.size	seed, 4
seed:
	.long	99
	.text
	.type	mix, @function
mix:
.LFB4866:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movq	%rdi, -8(%rbp)
	movq	%rsi, -16(%rbp)
	movq	-8(%rbp), %rax
	xorq	-16(%rbp), %rax
	movabsq	$1099511628211, %rdx
	imulq	%rdx, %rax
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4866:
	.size	mix, .-mix
	.type	fold, @function
fold:
.LFB4867:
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
	vmovdqa	%ymm0, (%rsp)
	movq	%fs:40, %rax
	movq	%rax, 152(%rsp)
	xorl	%eax, %eax
	leaq	112(%rsp), %rax
	movq	%rax, 56(%rsp)
	vmovdqa	(%rsp), %ymm0
	vmovdqa	%ymm0, 64(%rsp)
	vmovdqa	64(%rsp), %ymm0
	movq	56(%rsp), %rax
	vmovdqu	%ymm0, (%rax)
	nop
	movq	136(%rsp), %rbx
	movq	128(%rsp), %r12
	movq	120(%rsp), %r13
	movq	112(%rsp), %rax
	movq	%rax, %rsi
	movl	$0, %edi
	call	mix
	movq	%r13, %rsi
	movq	%rax, %rdi
	call	mix
	movq	%r12, %rsi
	movq	%rax, %rdi
	call	mix
	movq	%rbx, %rsi
	movq	%rax, %rdi
	call	mix
	movq	152(%rsp), %rdx
	subq	%fs:40, %rdx
	je	.L11
	call	__stack_chk_fail@PLT
.L11:
	leaq	-24(%rbp), %rsp
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4867:
	.size	fold, .-fold
	.globl	main
	.type	main, @function
main:
.LFB4868:
	.cfi_startproc
	endbr64
	leaq	8(%rsp), %r10
	.cfi_def_cfa 10, 0
	andq	$-32, %rsp
	pushq	-8(%r10)
	pushq	%rbp
	movq	%rsp, %rbp
	.cfi_escape 0x10,0x6,0x2,0x76,0
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%r10
	.cfi_escape 0xf,0x3,0x76,0x58,0x6
	.cfi_escape 0x10,0xf,0x2,0x76,0x78
	.cfi_escape 0x10,0xe,0x2,0x76,0x70
	.cfi_escape 0x10,0xd,0x2,0x76,0x68
	.cfi_escape 0x10,0xc,0x2,0x76,0x60
	pushq	%rbx
	subq	$1632, %rsp
	.cfi_escape 0x10,0x3,0x2,0x76,0x50
	movq	%fs:40, %rax
	movq	%rax, -56(%rbp)
	xorl	%eax, %eax
	movl	seed(%rip), %eax
	movl	%eax, -1620(%rbp)
	movl	$0, -1616(%rbp)
	jmp	.L13
.L14:
	movl	-1620(%rbp), %eax
	imull	$1664525, %eax, %eax
	addl	$1013904223, %eax
	movl	%eax, -1620(%rbp)
	movl	-1620(%rbp), %eax
	shrl	$24, %eax
	movl	%eax, %ecx
	movl	-1616(%rbp), %eax
	cltq
	leaq	px(%rip), %rdx
	movb	%cl, (%rax,%rdx)
	movl	-1620(%rbp), %eax
	shrl	$16, %eax
	movl	%eax, %ecx
	movl	-1616(%rbp), %eax
	cltq
	leaq	py(%rip), %rdx
	movb	%cl, (%rax,%rdx)
	movl	-1620(%rbp), %eax
	shrl	$8, %eax
	movl	%eax, %ecx
	movl	-1616(%rbp), %eax
	cltq
	leaq	(%rax,%rax), %rdx
	leaq	sw(%rip), %rax
	movw	%cx, (%rdx,%rax)
	movl	-1620(%rbp), %eax
	sarl	$7, %eax
	movl	%eax, %ecx
	movl	-1616(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	leaq	si(%rip), %rax
	movl	%ecx, (%rdx,%rax)
	addl	$1, -1616(%rbp)
.L13:
	cmpl	$63, -1616(%rbp)
	jle	.L14
	movl	$0, -1612(%rbp)
	jmp	.L15
.L16:
	movl	-1612(%rbp), %eax
	cltq
	leaq	px(%rip), %rdx
	movzbl	(%rax,%rdx), %eax
	movzbl	%al, %edx
	movl	-1612(%rbp), %eax
	cltq
	leaq	py(%rip), %rcx
	movzbl	(%rax,%rcx), %eax
	movzbl	%al, %eax
	addl	%edx, %eax
	movl	%eax, -1600(%rbp)
	movl	-1600(%rbp), %eax
	movl	$255, %edx
	cmpl	%edx, %eax
	cmovg	%edx, %eax
	movl	%eax, %ecx
	movl	-1612(%rbp), %eax
	cltq
	leaq	px(%rip), %rdx
	movb	%cl, (%rax,%rdx)
	movl	-1612(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	leaq	si(%rip), %rax
	movl	(%rdx,%rax), %eax
	movl	%eax, %edx
	negl	%edx
	cmovns	%edx, %eax
	movl	%eax, %ecx
	movl	-1612(%rbp), %eax
	cltq
	leaq	(%rax,%rax), %rdx
	leaq	sw(%rip), %rax
	movzwl	(%rdx,%rax), %eax
	sarw	$3, %ax
	movswl	%ax, %edx
	movl	%edx, %eax
	sall	$2, %eax
	addl	%edx, %eax
	addl	%eax, %ecx
	movl	-1612(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	leaq	sj(%rip), %rax
	movl	%ecx, (%rdx,%rax)
	movl	-1612(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	leaq	sj(%rip), %rax
	movl	(%rdx,%rax), %edx
	movl	-1612(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rcx
	leaq	si(%rip), %rax
	movl	(%rcx,%rax), %eax
	cmpl	%eax, %edx
	cmovge	%edx, %eax
	movl	-1612(%rbp), %edx
	movslq	%edx, %rdx
	leaq	0(,%rdx,4), %rcx
	leaq	si(%rip), %rdx
	movl	%eax, (%rcx,%rdx)
	addl	$1, -1612(%rbp)
.L15:
	cmpl	$63, -1612(%rbp)
	jle	.L16
	movabsq	$-3750763034362895579, %rax
	movq	%rax, -1592(%rbp)
	movl	$0, -1608(%rbp)
	movl	$0, -1604(%rbp)
	jmp	.L17
.L18:
	movl	-1604(%rbp), %eax
	cltq
	leaq	px(%rip), %rdx
	movzbl	(%rax,%rdx), %eax
	movzbl	%al, %edx
	movl	-1604(%rbp), %eax
	cltq
	leaq	py(%rip), %rcx
	movzbl	(%rax,%rcx), %eax
	movzbl	%al, %eax
	imull	%edx, %eax
	addl	%eax, -1608(%rbp)
	movl	-1604(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	leaq	si(%rip), %rax
	movl	(%rdx,%rax), %eax
	movl	%eax, %ecx
	movl	-1604(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	leaq	sj(%rip), %rax
	movl	(%rdx,%rax), %eax
	xorl	%ecx, %eax
	movl	%eax, %edx
	movq	-1592(%rbp), %rax
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	mix
	movq	%rax, -1592(%rbp)
	addl	$1, -1604(%rbp)
.L17:
	cmpl	$63, -1604(%rbp)
	jle	.L18
	movl	-1608(%rbp), %edx
	movq	-1592(%rbp), %rax
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	mix
	movq	%rax, -1592(%rbp)
	movq	-1592(%rbp), %rax
	movq	%rax, %rdi
	call	print_num
	leaq	px(%rip), %rax
	movq	%rax, -1544(%rbp)
	movq	-1544(%rbp), %rax
	vmovdqu	(%rax), %xmm0
	vmovdqa	%xmm0, -1520(%rbp)
	leaq	py(%rip), %rax
	movq	%rax, -1552(%rbp)
	movq	-1552(%rbp), %rax
	vmovdqu	(%rax), %xmm0
	vmovdqa	%xmm0, -1504(%rbp)
	movb	$-113, -1637(%rbp)
	movsbl	-1637(%rbp), %edx
	movsbl	-1637(%rbp), %ecx
	movsbl	-1637(%rbp), %esi
	movsbl	-1637(%rbp), %edi
	movsbl	-1637(%rbp), %r8d
	movsbl	-1637(%rbp), %r9d
	movsbl	-1637(%rbp), %r10d
	movsbl	-1637(%rbp), %r11d
	movsbl	-1637(%rbp), %ebx
	movsbl	-1637(%rbp), %r12d
	movsbl	-1637(%rbp), %r13d
	movsbl	-1637(%rbp), %r14d
	movsbl	-1637(%rbp), %r15d
	movsbl	-1637(%rbp), %eax
	movl	%eax, -1652(%rbp)
	movsbl	-1637(%rbp), %eax
	movl	%eax, -1656(%rbp)
	movsbl	-1637(%rbp), %eax
	movb	%al, -1636(%rbp)
	movzbl	-1656(%rbp), %eax
	movb	%al, -1635(%rbp)
	movzbl	-1652(%rbp), %eax
	movb	%al, -1634(%rbp)
	movb	%r15b, -1633(%rbp)
	movb	%r14b, -1632(%rbp)
	movb	%r13b, -1631(%rbp)
	movb	%r12b, -1630(%rbp)
	movb	%bl, -1629(%rbp)
	movb	%r11b, -1628(%rbp)
	movb	%r10b, -1627(%rbp)
	movb	%r9b, -1626(%rbp)
	movb	%r8b, -1625(%rbp)
	movb	%dil, -1624(%rbp)
	movb	%sil, -1623(%rbp)
	movb	%cl, -1622(%rbp)
	movb	%dl, -1621(%rbp)
	movzbl	-1621(%rbp), %eax
	vmovd	%eax, %xmm0
	movzbl	-1622(%rbp), %eax
	vpinsrb	$1, %eax, %xmm0, %xmm0
	vmovdqa	%xmm0, %xmm1
	movzbl	-1623(%rbp), %eax
	vmovd	%eax, %xmm0
	movzbl	-1624(%rbp), %eax
	vpinsrb	$1, %eax, %xmm0, %xmm0
	vmovdqa	%xmm0, %xmm8
	movzbl	-1625(%rbp), %eax
	vmovd	%eax, %xmm0
	movzbl	-1626(%rbp), %eax
	vpinsrb	$1, %eax, %xmm0, %xmm0
	vmovdqa	%xmm0, %xmm4
	movzbl	-1627(%rbp), %eax
	vmovd	%eax, %xmm0
	movzbl	-1628(%rbp), %eax
	vpinsrb	$1, %eax, %xmm0, %xmm0
	vmovdqa	%xmm0, %xmm7
	movzbl	-1629(%rbp), %eax
	vmovd	%eax, %xmm0
	movzbl	-1630(%rbp), %eax
	vpinsrb	$1, %eax, %xmm0, %xmm0
	vmovdqa	%xmm0, %xmm2
	movzbl	-1631(%rbp), %eax
	vmovd	%eax, %xmm0
	movzbl	-1632(%rbp), %eax
	vpinsrb	$1, %eax, %xmm0, %xmm0
	vmovdqa	%xmm0, %xmm6
	movzbl	-1633(%rbp), %eax
	vmovd	%eax, %xmm0
	movzbl	-1634(%rbp), %eax
	vpinsrb	$1, %eax, %xmm0, %xmm0
	vmovdqa	%xmm0, %xmm3
	movzbl	-1635(%rbp), %eax
	vmovd	%eax, %xmm0
	movzbl	-1636(%rbp), %eax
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
	vmovdqa	%xmm0, %xmm1
	nop
	vmovdqa	-1504(%rbp), %xmm0
	vmovdqa	%xmm0, -1008(%rbp)
	vmovdqa	%xmm1, -992(%rbp)
	vmovdqa	-1008(%rbp), %xmm1
	vmovdqa	-992(%rbp), %xmm0
	vpand	%xmm0, %xmm1, %xmm0
	vmovdqa	%xmm0, %xmm1
	vmovdqa	-1520(%rbp), %xmm0
	vmovdqa	%xmm0, -1040(%rbp)
	vmovdqa	%xmm1, -1024(%rbp)
	vmovdqa	-1024(%rbp), %xmm1
	vmovdqa	-1040(%rbp), %xmm0
	vpshufb	%xmm1, %xmm0, %xmm0
	vmovdqa	%xmm0, -1488(%rbp)
	vmovdqa	-1520(%rbp), %xmm0
	vmovdqa	%xmm0, -1072(%rbp)
	vmovdqa	-1504(%rbp), %xmm0
	vmovdqa	%xmm0, -1056(%rbp)
	vmovdqa	-1056(%rbp), %xmm1
	vmovdqa	-1072(%rbp), %xmm0
	vpsadbw	%xmm1, %xmm0, %xmm0
	nop
	vmovdqa	-1520(%rbp), %xmm1
	vmovdqa	%xmm1, -1104(%rbp)
	vmovdqa	-1504(%rbp), %xmm1
	vmovdqa	%xmm1, -1088(%rbp)
	vmovdqa	-1088(%rbp), %xmm2
	vmovdqa	-1104(%rbp), %xmm1
	vpmaddubsw	%xmm2, %xmm1, %xmm1
	vmovdqa	%xmm1, -1136(%rbp)
	vmovdqa	%xmm0, -1120(%rbp)
	vmovdqa	-1120(%rbp), %xmm1
	vmovdqa	-1136(%rbp), %xmm0
	vpackuswb	%xmm1, %xmm0, %xmm0
	vmovdqa	%xmm0, -1472(%rbp)
	vmovdqa	-1520(%rbp), %xmm0
	vmovdqa	%xmm0, -1168(%rbp)
	vmovdqa	-1504(%rbp), %xmm0
	vmovdqa	%xmm0, -1152(%rbp)
	vmovdqa	-1168(%rbp), %xmm0
	vmovdqa	-1152(%rbp), %xmm1
	vpcmpgtb	%xmm1, %xmm0, %xmm0
	vmovdqa	%xmm0, %xmm1
	vmovdqa	-1488(%rbp), %xmm0
	vmovdqa	%xmm0, -1216(%rbp)
	vmovdqa	-1472(%rbp), %xmm0
	vmovdqa	%xmm0, -1200(%rbp)
	vmovdqa	%xmm1, -1184(%rbp)
	vmovdqa	-1184(%rbp), %xmm0
	vmovdqa	-1200(%rbp), %xmm2
	vmovdqa	-1216(%rbp), %xmm1
	vpxor	%xmm3, %xmm3, %xmm3
	vpcmpgtb	%xmm0, %xmm3, %xmm0
	vpblendvb	%xmm0, %xmm2, %xmm1, %xmm0
	vmovdqa	%xmm0, -1456(%rbp)
	movq	$0, -1584(%rbp)
	vmovdqa	-1456(%rbp), %xmm0
	vmovdqa	%xmm0, -1232(%rbp)
	vmovdqa	-1232(%rbp), %xmm0
	vpmovmskb	%xmm0, %eax
	movslq	%eax, %rdx
	movq	-1584(%rbp), %rax
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	mix
	movq	%rax, -1584(%rbp)
	vmovdqa	-1520(%rbp), %xmm0
	vmovdqa	%xmm0, -1264(%rbp)
	vmovdqa	-1504(%rbp), %xmm0
	vmovdqa	%xmm0, -1248(%rbp)
	movl	$0, %eax
	vmovdqa	-1264(%rbp), %xmm0
	vptest	-1248(%rbp), %xmm0
	sete	%al
	movl	%eax, %edx
	vmovdqa	-1488(%rbp), %xmm0
	vmovdqa	%xmm0, -1296(%rbp)
	vmovdqa	-1472(%rbp), %xmm0
	vmovdqa	%xmm0, -1280(%rbp)
	movl	$0, %eax
	vmovdqa	-1296(%rbp), %xmm0
	vptest	-1280(%rbp), %xmm0
	setb	%al
	addl	%eax, %eax
	addl	%edx, %eax
	movslq	%eax, %rdx
	movq	-1584(%rbp), %rax
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	mix
	movq	%rax, -1584(%rbp)
	vmovdqa	-1504(%rbp), %xmm0
	vmovdqa	%xmm0, -1312(%rbp)
	vmovdqa	-1312(%rbp), %xmm0
	vphminposuw	%xmm0, %xmm0
	vpextrw	$0, %xmm0, %eax
	movzwl	%ax, %edx
	movq	-1584(%rbp), %rax
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	mix
	movq	%rax, -1584(%rbp)
	vmovdqa	-1520(%rbp), %xmm0
	vmovdqa	%xmm0, -1344(%rbp)
	vmovdqa	-1456(%rbp), %xmm0
	vmovdqa	%xmm0, -1328(%rbp)
	vmovdqa	-1328(%rbp), %xmm1
	vmovdqa	-1344(%rbp), %xmm0
	vphaddsw	%xmm1, %xmm0, %xmm0
	vmovdqa	%xmm0, -1536(%rbp)
	movq	-1536(%rbp), %rax
	movq	%rax, %rdx
	movq	-1584(%rbp), %rax
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	mix
	movq	%rax, -1584(%rbp)
	movq	-1584(%rbp), %rax
	movq	%rax, %rdi
	call	print_num
	leaq	si(%rip), %rax
	movq	%rax, -1560(%rbp)
	movq	-1560(%rbp), %rax
	vmovdqu	(%rax), %ymm0
	vmovdqa	%ymm0, -976(%rbp)
	leaq	sj(%rip), %rax
	movq	%rax, -1568(%rbp)
	movq	-1568(%rbp), %rax
	vmovdqu	(%rax), %ymm0
	vmovdqa	%ymm0, -944(%rbp)
	movl	$7, -1596(%rbp)
	vpbroadcastd	-1596(%rbp), %ymm0
	vmovdqa	%ymm0, %ymm1
	vmovdqa	-944(%rbp), %ymm0
	vmovdqa	%ymm0, -144(%rbp)
	vmovdqa	%ymm1, -112(%rbp)
	vmovdqa	-144(%rbp), %ymm1
	vmovdqa	-112(%rbp), %ymm0
	vpand	%ymm0, %ymm1, %ymm0
	vmovdqa	%ymm0, -912(%rbp)
	vmovdqa	-976(%rbp), %ymm0
	vmovdqa	%ymm0, -208(%rbp)
	vmovdqa	-912(%rbp), %ymm0
	vmovdqa	%ymm0, -176(%rbp)
	vmovdqa	-176(%rbp), %ymm0
	vmovdqa	-208(%rbp), %ymm1
	vpermd	%ymm1, %ymm0, %ymm0
	vmovdqa	%ymm0, -880(%rbp)
	vmovdqa	-976(%rbp), %ymm0
	vmovdqa	%ymm0, -272(%rbp)
	vmovdqa	-944(%rbp), %ymm0
	vmovdqa	%ymm0, -240(%rbp)
	vmovdqa	-240(%rbp), %ymm0
	vmovdqa	-272(%rbp), %ymm1
	vpmuludq	%ymm0, %ymm1, %ymm0
	nop
	vmovdqa	-880(%rbp), %ymm1
	vmovdqa	%ymm1, -336(%rbp)
	vmovdqa	%ymm0, -304(%rbp)
	vmovdqa	-336(%rbp), %ymm1
	vmovdqa	-304(%rbp), %ymm0
	vpaddq	%ymm0, %ymm1, %ymm0
	vmovdqa	%ymm0, -880(%rbp)
	vmovdqa	-976(%rbp), %ymm0
	vmovdqa	%ymm0, -400(%rbp)
	vmovdqa	-912(%rbp), %ymm0
	vmovdqa	%ymm0, -368(%rbp)
	vmovdqa	-368(%rbp), %ymm1
	vmovdqa	-400(%rbp), %ymm0
	vpsravd	%ymm1, %ymm0, %ymm0
	vmovdqa	%ymm0, %ymm1
	vmovdqa	-880(%rbp), %ymm0
	vmovdqa	%ymm0, -464(%rbp)
	vmovdqa	%ymm1, -432(%rbp)
	vmovdqa	-464(%rbp), %ymm1
	vmovdqa	-432(%rbp), %ymm0
	vpxor	%ymm0, %ymm1, %ymm0
	vmovdqa	%ymm0, -880(%rbp)
	vmovdqa	-976(%rbp), %ymm0
	vmovdqa	%ymm0, -528(%rbp)
	vmovdqa	-944(%rbp), %ymm0
	vmovdqa	%ymm0, -496(%rbp)
	vmovdqa	-496(%rbp), %ymm1
	vmovdqa	-528(%rbp), %ymm0
	vpunpckhwd	%ymm1, %ymm0, %ymm0
	vmovdqa	%ymm0, %ymm1
	vmovdqa	-880(%rbp), %ymm0
	vpalignr	$5, %ymm1, %ymm0, %ymm0
	vmovdqa	%ymm0, -880(%rbp)
	vmovdqa	-976(%rbp), %ymm0
	vmovdqa	%ymm0, -592(%rbp)
	vmovdqa	-944(%rbp), %ymm0
	vmovdqa	%ymm0, -560(%rbp)
	vmovdqa	-560(%rbp), %ymm1
	vmovdqa	-592(%rbp), %ymm0
	vpackssdw	%ymm1, %ymm0, %ymm0
	vmovdqa	%ymm0, -624(%rbp)
	vmovdqa	-624(%rbp), %ymm0
	vpabsb	%ymm0, %ymm0
	vmovdqa	%ymm0, %ymm1
	vmovdqa	-880(%rbp), %ymm0
	vmovdqa	%ymm0, -688(%rbp)
	vmovdqa	%ymm1, -656(%rbp)
	vmovdqa	-688(%rbp), %ymm0
	vmovdqa	-656(%rbp), %ymm1
	vpsubb	%ymm1, %ymm0, %ymm0
	vmovdqa	%ymm0, -880(%rbp)
	vmovdqa	-880(%rbp), %ymm0
	call	fold
	movq	%rax, %rdi
	call	print_num
	leaq	si(%rip), %rax
	movq	%rax, -1576(%rbp)
	movq	-1576(%rbp), %rax
	vmovdqu	(%rax), %xmm0
	vmovdqa	%xmm0, -1360(%rbp)
	vmovdqa	-1360(%rbp), %xmm0
	vcvtdq2ps	%xmm0, %xmm0
	nop
	vmovaps	%xmm0, -1440(%rbp)
	vmovaps	-1440(%rbp), %xmm0
	vmovaps	%xmm0, -1392(%rbp)
	vmovaps	-1440(%rbp), %xmm0
	vmovaps	%xmm0, -1376(%rbp)
	vmovaps	-1392(%rbp), %xmm0
	vhaddps	-1376(%rbp), %xmm0, %xmm0
	nop
	vdpps	$243, -1440(%rbp), %xmm0, %xmm0
	vmovaps	%xmm0, -1424(%rbp)
	vmovdqa	-944(%rbp), %ymm0
	vmovdqa	%ymm0, -720(%rbp)
	vmovdqa	-720(%rbp), %ymm0
	vcvtdq2ps	%ymm0, %ymm0
	nop
	vmovaps	%ymm0, -784(%rbp)
	vmovdqa	-912(%rbp), %ymm0
	vmovdqa	%ymm0, -752(%rbp)
	vmovdqa	-752(%rbp), %ymm1
	vmovaps	-784(%rbp), %ymm0
	vpermilps	%ymm1, %ymm0, %ymm0
	nop
	vmovaps	%ymm0, -848(%rbp)
	vmovaps	-848(%rbp), %ymm0
	vmovaps	%ymm0, -816(%rbp)
	vmovdqa	-816(%rbp), %ymm0
	call	fold
	vmovaps	-1424(%rbp), %xmm0
	vmovaps	%xmm0, -1408(%rbp)
	vmovaps	-1408(%rbp), %xmm0
	vmovmskps	%xmm0, %edx
	movl	%edx, %edx
	xorq	%rdx, %rax
	vmovaps	-1424(%rbp), %xmm0
	vshufps	$85, %xmm0, %xmm0, %xmm0
	vmovss	%xmm0, -1536(%rbp)
	movl	-1536(%rbp), %edx
	movl	%edx, %edx
	xorq	%rdx, %rax
	movq	%rax, %rdi
	call	print_num
	movl	$5, %eax
	movq	-56(%rbp), %rdx
	subq	%fs:40, %rdx
	je	.L57
	call	__stack_chk_fail@PLT
.L57:
	addq	$1632, %rsp
	popq	%rbx
	popq	%r10
	.cfi_def_cfa 10, 0
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	leaq	-8(%r10), %rsp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4868:
	.size	main, .-main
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
