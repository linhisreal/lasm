# exit: 0
	.file	"normalize.c"
	.text
	.type	sys3, @function
sys3:
.LFB509:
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
.LFE509:
	.size	sys3, .-sys3
	.type	print, @function
print:
.LFB510:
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
.LFE510:
	.size	print, .-print
	.type	print_num, @function
print_num:
.LFB511:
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
.LFE511:
	.size	print_num, .-print_num
	.type	rsqrt_nr, @function
rsqrt_nr:
.LFB512:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$120, %rsp
	movaps	%xmm0, -240(%rbp)
	movaps	-240(%rbp), %xmm0
	movaps	%xmm0, -16(%rbp)
	rsqrtps	-16(%rbp), %xmm0
	nop
	movaps	%xmm0, -208(%rbp)
	movaps	-240(%rbp), %xmm0
	movaps	%xmm0, -48(%rbp)
	movaps	-208(%rbp), %xmm0
	movaps	%xmm0, -32(%rbp)
	movaps	-48(%rbp), %xmm0
	mulps	-32(%rbp), %xmm0
	movaps	%xmm0, -80(%rbp)
	movaps	-208(%rbp), %xmm0
	movaps	%xmm0, -64(%rbp)
	movaps	-80(%rbp), %xmm0
	mulps	-64(%rbp), %xmm0
	movaps	%xmm0, -192(%rbp)
	movss	.LC0(%rip), %xmm0
	movss	%xmm0, -212(%rbp)
	movss	-212(%rbp), %xmm0
	shufps	$0, %xmm0, %xmm0
	movaps	%xmm0, -112(%rbp)
	movaps	-192(%rbp), %xmm0
	movaps	%xmm0, -96(%rbp)
	movaps	-112(%rbp), %xmm0
	subps	-96(%rbp), %xmm0
	movss	.LC1(%rip), %xmm1
	movss	%xmm1, -216(%rbp)
	movss	-216(%rbp), %xmm1
	shufps	$0, %xmm1, %xmm1
	movaps	%xmm1, -144(%rbp)
	movaps	-208(%rbp), %xmm1
	movaps	%xmm1, -128(%rbp)
	movaps	-144(%rbp), %xmm1
	mulps	-128(%rbp), %xmm1
	movaps	%xmm1, -176(%rbp)
	movaps	%xmm0, -160(%rbp)
	movaps	-176(%rbp), %xmm0
	mulps	-160(%rbp), %xmm0
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE512:
	.size	rsqrt_nr, .-rsqrt_nr
	.type	rcp_nr, @function
rcp_nr:
.LFB513:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$56, %rsp
	movaps	%xmm0, -176(%rbp)
	movaps	-176(%rbp), %xmm0
	movaps	%xmm0, -16(%rbp)
	rcpps	-16(%rbp), %xmm0
	nop
	movaps	%xmm0, -160(%rbp)
	movaps	-176(%rbp), %xmm0
	movaps	%xmm0, -48(%rbp)
	movaps	-160(%rbp), %xmm0
	movaps	%xmm0, -32(%rbp)
	movaps	-48(%rbp), %xmm0
	mulps	-32(%rbp), %xmm0
	movaps	%xmm0, -80(%rbp)
	movaps	-160(%rbp), %xmm0
	movaps	%xmm0, -64(%rbp)
	movaps	-80(%rbp), %xmm0
	mulps	-64(%rbp), %xmm0
	movaps	-160(%rbp), %xmm1
	movaps	%xmm1, -112(%rbp)
	movaps	-160(%rbp), %xmm1
	movaps	%xmm1, -96(%rbp)
	movaps	-112(%rbp), %xmm1
	addps	-96(%rbp), %xmm1
	movaps	%xmm1, -144(%rbp)
	movaps	%xmm0, -128(%rbp)
	movaps	-144(%rbp), %xmm0
	subps	-128(%rbp), %xmm0
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE513:
	.size	rcp_nr, .-rcp_nr
	.globl	main
	.type	main, @function
main:
.LFB514:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$544, %rsp
	movq	%fs:40, %rax
	movq	%rax, -8(%rbp)
	xorl	%eax, %eax
	movss	.LC0(%rip), %xmm0
	movss	%xmm0, -472(%rbp)
	movss	.LC2(%rip), %xmm0
	movss	%xmm0, -468(%rbp)
	movss	.LC3(%rip), %xmm0
	movss	%xmm0, -464(%rbp)
	movss	.LC4(%rip), %xmm0
	movss	%xmm0, -460(%rbp)
	movss	-460(%rbp), %xmm0
	movss	-464(%rbp), %xmm1
	movaps	%xmm1, %xmm2
	unpcklps	%xmm0, %xmm2
	movss	-468(%rbp), %xmm1
	movss	-472(%rbp), %xmm0
	unpcklps	%xmm1, %xmm0
	movlhps	%xmm2, %xmm0
	movaps	%xmm0, -432(%rbp)
	movss	.LC5(%rip), %xmm0
	movss	%xmm0, -488(%rbp)
	movss	.LC2(%rip), %xmm0
	movss	%xmm0, -484(%rbp)
	movss	.LC6(%rip), %xmm0
	movss	%xmm0, -480(%rbp)
	movss	.LC7(%rip), %xmm0
	movss	%xmm0, -476(%rbp)
	movss	-476(%rbp), %xmm0
	movss	-480(%rbp), %xmm1
	movaps	%xmm1, %xmm2
	unpcklps	%xmm0, %xmm2
	movss	-484(%rbp), %xmm1
	movss	-488(%rbp), %xmm0
	unpcklps	%xmm1, %xmm0
	movlhps	%xmm2, %xmm0
	movaps	%xmm0, -416(%rbp)
	pxor	%xmm0, %xmm0
	movss	%xmm0, -504(%rbp)
	movss	.LC2(%rip), %xmm0
	movss	%xmm0, -500(%rbp)
	movss	.LC1(%rip), %xmm0
	movss	%xmm0, -496(%rbp)
	movss	.LC9(%rip), %xmm0
	movss	%xmm0, -492(%rbp)
	movss	-492(%rbp), %xmm0
	movss	-496(%rbp), %xmm1
	movaps	%xmm1, %xmm2
	unpcklps	%xmm0, %xmm2
	movss	-500(%rbp), %xmm1
	movss	-504(%rbp), %xmm0
	unpcklps	%xmm1, %xmm0
	movlhps	%xmm2, %xmm0
	movaps	%xmm0, -400(%rbp)
	movaps	-400(%rbp), %xmm0
	movaps	%xmm0, -96(%rbp)
	movaps	-400(%rbp), %xmm0
	movaps	%xmm0, -80(%rbp)
	movaps	-96(%rbp), %xmm0
	mulps	-80(%rbp), %xmm0
	movaps	-416(%rbp), %xmm1
	movaps	%xmm1, -128(%rbp)
	movaps	-416(%rbp), %xmm1
	movaps	%xmm1, -112(%rbp)
	movaps	-128(%rbp), %xmm1
	mulps	-112(%rbp), %xmm1
	movaps	-432(%rbp), %xmm2
	movaps	%xmm2, -160(%rbp)
	movaps	-432(%rbp), %xmm2
	movaps	%xmm2, -144(%rbp)
	movaps	-160(%rbp), %xmm2
	mulps	-144(%rbp), %xmm2
	movaps	%xmm2, -192(%rbp)
	movaps	%xmm1, -176(%rbp)
	movaps	-192(%rbp), %xmm1
	addps	-176(%rbp), %xmm1
	movaps	%xmm1, -224(%rbp)
	movaps	%xmm0, -208(%rbp)
	movaps	-224(%rbp), %xmm0
	addps	-208(%rbp), %xmm0
	movaps	%xmm0, -384(%rbp)
	movaps	-384(%rbp), %xmm0
	call	rsqrt_nr
	movaps	%xmm0, -368(%rbp)
	movaps	-416(%rbp), %xmm0
	movaps	%xmm0, -256(%rbp)
	movaps	-368(%rbp), %xmm0
	movaps	%xmm0, -240(%rbp)
	movaps	-256(%rbp), %xmm0
	mulps	-240(%rbp), %xmm0
	leaq	-64(%rbp), %rax
	movq	%rax, -440(%rbp)
	movaps	%xmm0, -272(%rbp)
	movaps	-272(%rbp), %xmm0
	movq	-440(%rbp), %rax
	movups	%xmm0, (%rax)
	nop
	movaps	-384(%rbp), %xmm0
	movaps	%xmm0, -288(%rbp)
	rsqrtps	-288(%rbp), %xmm0
	nop
	leaq	-48(%rbp), %rax
	movq	%rax, -448(%rbp)
	movaps	%xmm0, -304(%rbp)
	movaps	-304(%rbp), %xmm0
	movq	-448(%rbp), %rax
	movups	%xmm0, (%rax)
	nop
	movss	.LC0(%rip), %xmm0
	movss	%xmm0, -520(%rbp)
	movss	.LC10(%rip), %xmm0
	movss	%xmm0, -516(%rbp)
	movss	.LC11(%rip), %xmm0
	movss	%xmm0, -512(%rbp)
	movss	.LC12(%rip), %xmm0
	movss	%xmm0, -508(%rbp)
	movss	-508(%rbp), %xmm0
	movss	-512(%rbp), %xmm1
	movaps	%xmm1, %xmm2
	unpcklps	%xmm0, %xmm2
	movss	-516(%rbp), %xmm1
	movss	-520(%rbp), %xmm0
	unpcklps	%xmm1, %xmm0
	movlhps	%xmm2, %xmm0
	call	rcp_nr
	movss	.LC13(%rip), %xmm1
	movss	%xmm1, -524(%rbp)
	movss	-524(%rbp), %xmm1
	shufps	$0, %xmm1, %xmm1
	movaps	%xmm1, -336(%rbp)
	movaps	%xmm0, -320(%rbp)
	movaps	-336(%rbp), %xmm0
	mulps	-320(%rbp), %xmm0
	leaq	-32(%rbp), %rax
	movq	%rax, -456(%rbp)
	movaps	%xmm0, -352(%rbp)
	movaps	-352(%rbp), %xmm0
	movq	-456(%rbp), %rax
	movups	%xmm0, (%rax)
	nop
	movl	$0, -528(%rbp)
	jmp	.L38
.L39:
	leaq	-48(%rbp), %rax
	movl	-528(%rbp), %edx
	movslq	%edx, %rdx
	salq	$2, %rdx
	addq	%rdx, %rax
	movl	(%rax), %eax
	movl	%eax, -532(%rbp)
	movl	-532(%rbp), %eax
	movl	%eax, %eax
	movq	%rax, %rdi
	call	print_num
	movl	-528(%rbp), %eax
	cltq
	movss	-64(%rbp,%rax,4), %xmm1
	movss	.LC12(%rip), %xmm0
	mulss	%xmm1, %xmm0
	cvttss2siq	%xmm0, %rax
	movl	%eax, %eax
	movq	%rax, %rdi
	call	print_num
	leaq	-32(%rbp), %rax
	movl	-528(%rbp), %edx
	movslq	%edx, %rdx
	salq	$2, %rdx
	addq	%rdx, %rax
	movl	(%rax), %eax
	movl	%eax, -532(%rbp)
	movl	-532(%rbp), %eax
	movl	%eax, %eax
	movq	%rax, %rdi
	call	print_num
	addl	$1, -528(%rbp)
.L38:
	cmpl	$3, -528(%rbp)
	jle	.L39
	movl	$0, %eax
	movq	-8(%rbp), %rdx
	subq	%fs:40, %rdx
	je	.L41
	call	__stack_chk_fail@PLT
.L41:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE514:
	.size	main, .-main
	.section	.rodata
	.align 4
.LC0:
	.long	1077936128
	.align 4
.LC1:
	.long	1056964608
	.align 4
.LC2:
	.long	1065353216
	.align 4
.LC3:
	.long	-1071644672
	.align 4
.LC4:
	.long	1040187392
	.align 4
.LC5:
	.long	1082130432
	.align 4
.LC6:
	.long	1086324736
	.align 4
.LC7:
	.long	1091567616
	.align 4
.LC9:
	.long	-1059061760
	.align 4
.LC10:
	.long	1088421888
	.align 4
.LC11:
	.long	1048576000
	.align 4
.LC12:
	.long	1232348160
	.align 4
.LC13:
	.long	1120403456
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
