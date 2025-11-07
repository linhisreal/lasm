# exit: 5
	.file	"simd.c"
	.text
	.type	print_num, @function
print_num:
.LFB6430:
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
.LFE6430:
	.size	print_num, .-print_num
	.section	.text.startup,"ax",@progbits
	.globl	main
	.type	main, @function
main:
.LFB6433:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	xorl	%edx, %edx
	leaq	px(%rip), %rsi
	leaq	py(%rip), %rdi
	leaq	sw(%rip), %r8
	leaq	si(%rip), %rcx
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%rbx
	andq	$-32, %rsp
	subq	$64, %rsp
	.cfi_offset 3, -24
	movl	seed(%rip), %eax
.L8:
	imull	$1664525, %eax, %eax
	addl	$1013904223, %eax
	movl	%eax, %r9d
	shrl	$24, %r9d
	movb	%r9b, (%rsi,%rdx)
	movl	%eax, %r9d
	shrl	$16, %r9d
	movb	%r9b, (%rdi,%rdx)
	movl	%eax, %r9d
	shrl	$8, %r9d
	movw	%r9w, (%r8,%rdx,2)
	movl	%eax, %r9d
	sarl	$7, %r9d
	movl	%r9d, (%rcx,%rdx,4)
	incq	%rdx
	cmpq	$64, %rdx
	jne	.L8
	xorl	%edx, %edx
	leaq	sj(%rip), %r9
.L9:
	movzbl	(%rsi,%rdx), %eax
	movzbl	(%rdi,%rdx), %r10d
	vmovd	(%rcx,%rdx,4), %xmm1
	vpabsd	%xmm1, %xmm2
	addl	%r10d, %eax
	movl	$255, %r10d
	cmpl	%r10d, %eax
	cmovg	%r10d, %eax
	movb	%al, (%rsi,%rdx)
	movw	(%r8,%rdx,2), %ax
	sarw	$3, %ax
	cwtl
	leal	(%rax,%rax,4), %eax
	vmovd	%eax, %xmm0
	vpaddd	%xmm2, %xmm0, %xmm0
	vpmaxsd	%xmm0, %xmm1, %xmm1
	vmovd	%xmm0, (%r9,%rdx,4)
	vmovd	%xmm1, (%rcx,%rdx,4)
	incq	%rdx
	cmpq	$64, %rdx
	jne	.L9
	movabsq	$-3750763034362895579, %r8
	xorl	%edx, %edx
	xorl	%eax, %eax
	movabsq	$1099511628211, %rbx
.L10:
	movzbl	(%rsi,%rdx), %r10d
	movzbl	(%rdi,%rdx), %r11d
	imull	%r11d, %r10d
	addl	%r10d, %eax
	movl	(%rcx,%rdx,4), %r10d
	xorl	(%r9,%rdx,4), %r10d
	incq	%rdx
	xorq	%r10, %r8
	imulq	%rbx, %r8
	cmpq	$64, %rdx
	jne	.L10
	movl	%eax, %edi
	xorq	%r8, %rdi
	imulq	%rbx, %rdi
	call	print_num
	vmovdqa	px(%rip), %xmm0
	vmovdqa	py(%rip), %xmm1
	movabsq	$-8102099357864587377, %rax
	vmovq	%rax, %xmm2
	xorl	%eax, %eax
	vpunpcklqdq	%xmm2, %xmm2, %xmm2
	vptest	%xmm1, %xmm0
	vpsadbw	%xmm1, %xmm0, %xmm3
	vpmaddubsw	%xmm1, %xmm0, %xmm4
	vpand	%xmm2, %xmm1, %xmm2
	vpshufb	%xmm2, %xmm0, %xmm2
	vpackuswb	%xmm3, %xmm4, %xmm4
	sete	%al
	vpcmpgtb	%xmm1, %xmm0, %xmm3
	vphminposuw	%xmm1, %xmm1
	xorl	%edx, %edx
	vptest	%xmm4, %xmm2
	vpblendvb	%xmm3, %xmm4, %xmm2, %xmm3
	setb	%dl
	vphaddsw	%xmm3, %xmm0, %xmm0
	leal	(%rax,%rdx,2), %edi
	vpmovmskb	%xmm3, %eax
	imulq	%rbx, %rax
	movslq	%edi, %rdi
	xorq	%rax, %rdi
	vpextrw	$0, %xmm1, %eax
	imulq	%rbx, %rdi
	xorq	%rax, %rdi
	vmovq	%xmm0, %rax
	imulq	%rbx, %rdi
	xorq	%rax, %rdi
	imulq	%rbx, %rdi
	call	print_num
	vmovdqa	sj(%rip), %ymm1
	vmovdqa	si(%rip), %ymm0
	movabsq	$30064771079, %rax
	vmovq	%rax, %xmm7
	vpmuludq	%ymm1, %ymm0, %ymm2
	vpbroadcastq	%xmm7, %ymm3
	vpunpckhwd	%ymm1, %ymm0, %ymm4
	vmovdqa	%ymm1, 32(%rsp)
	vpand	%ymm3, %ymm1, %ymm3
	vpsravd	%ymm3, %ymm0, %ymm5
	vpermd	%ymm0, %ymm3, %ymm6
	vpackssdw	%ymm1, %ymm0, %ymm0
	vmovdqa	%ymm3, (%rsp)
	vpabsb	%ymm0, %ymm0
	vpaddq	%ymm6, %ymm2, %ymm2
	vpxor	%ymm5, %ymm2, %ymm2
	vpalignr	$5, %ymm4, %ymm2, %ymm2
	vpsubb	%ymm0, %ymm2, %ymm2
	vmovq	%xmm2, %rax
	vpsrldq	$8, %xmm2, %xmm4
	vextracti128	$0x1, %ymm2, %xmm2
	imulq	%rbx, %rax
	vmovq	%xmm2, %rdx
	vpsrldq	$8, %xmm2, %xmm2
	vmovq	%rax, %xmm0
	vpxor	%xmm4, %xmm0, %xmm0
	vmovq	%xmm0, %rax
	imulq	%rbx, %rax
	xorq	%rdx, %rax
	imulq	%rbx, %rax
	vmovq	%rax, %xmm0
	vpxor	%xmm2, %xmm0, %xmm0
	vmovq	%xmm0, %rdi
	imulq	%rbx, %rdi
	call	print_num
	vmovdqa	32(%rsp), %ymm1
	vmovdqa	(%rsp), %ymm3
	vcvtdq2ps	si(%rip), %xmm0
	vhaddps	%xmm0, %xmm0, %xmm2
	vcvtdq2ps	%ymm1, %ymm1
	vpermilps	%ymm3, %ymm1, %ymm1
	vmovq	%xmm1, %rax
	vdpps	$243, %xmm2, %xmm0, %xmm0
	imulq	%rbx, %rax
	vpsrldq	$8, %xmm1, %xmm2
	vextracti128	$0x1, %ymm1, %xmm1
	vmovq	%xmm1, %rsi
	vpsrldq	$8, %xmm1, %xmm1
	vmovmskps	%xmm0, %ecx
	vextractps	$1, %xmm0, %edx
	vmovq	%rax, %xmm0
	vpxor	%xmm2, %xmm0, %xmm0
	vmovq	%xmm0, %rax
	imulq	%rbx, %rax
	xorq	%rsi, %rax
	imulq	%rbx, %rax
	vmovq	%rax, %xmm0
	movl	%ecx, %eax
	vpxor	%xmm1, %xmm0, %xmm0
	xorl	%edx, %eax
	vmovq	%xmm0, %rdi
	imulq	%rbx, %rdi
	xorq	%rax, %rdi
	call	print_num
	movq	-8(%rbp), %rbx
	movl	$5, %eax
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE6433:
	.size	main, .-main
	.data
	.align 4
	.type	seed, @object
	.size	seed, 4
seed:
	.long	99
	.local	sj
	.comm	sj,256,32
	.local	si
	.comm	si,256,32
	.local	sw
	.comm	sw,128,32
	.local	py
	.comm	py,64,32
	.local	px
	.comm	px,64,32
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
