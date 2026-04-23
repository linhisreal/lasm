# exit: 5
	.file	"simd.c"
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
.LFB6438:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	xorl	%edx, %edx
	leaq	px(%rip), %rdi
	leaq	py(%rip), %r8
	leaq	sw(%rip), %rsi
	leaq	si(%rip), %r9
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%rbx
	andq	$-32, %rsp
	subq	$64, %rsp
	.cfi_offset 3, -24
	movl	seed(%rip), %eax
	.p2align 4,,10
	.p2align 3
.L10:
	imull	$1664525, %eax, %eax
	addl	$1013904223, %eax
	movl	%eax, %ecx
	shrl	$24, %ecx
	movb	%cl, (%rdi,%rdx)
	movl	%eax, %ecx
	shrl	$16, %ecx
	movb	%cl, (%r8,%rdx)
	movl	%eax, %ecx
	shrl	$8, %ecx
	movw	%cx, (%rsi,%rdx,2)
	movl	%eax, %ecx
	sarl	$7, %ecx
	movl	%ecx, (%r9,%rdx,4)
	addq	$1, %rdx
	cmpq	$64, %rdx
	jne	.L10
	movl	$255, %ebx
	leaq	sj(%rip), %r11
	leaq	si(%rip), %rax
	xorl	%edx, %edx
	vmovd	%ebx, %xmm2
	movq	%r11, %rcx
	leaq	32+sw(%rip), %r10
	vpbroadcastw	%xmm2, %ymm2
.L11:
	vpmovzxbw	(%rdi,%rdx), %ymm1
	vmovdqa	(%rdi,%rdx), %ymm6
	subq	$-128, %rcx
	subq	$-128, %rax
	vmovdqa	(%r8,%rdx), %ymm7
	vpmovzxbw	(%r8,%rdx), %ymm0
	vextracti128	$0x1, %ymm6, %xmm3
	vmovdqa	(%r10,%rdx,2), %ymm6
	vpaddw	%ymm1, %ymm0, %ymm0
	vextracti128	$0x1, %ymm7, %xmm1
	vpmovzxbw	%xmm3, %ymm3
	vmovdqa	(%rsi,%rdx,2), %ymm7
	vpmovzxbw	%xmm1, %ymm1
	vpminuw	%ymm2, %ymm0, %ymm0
	vpaddw	%ymm3, %ymm1, %ymm1
	vpsraw	$3, %ymm6, %ymm3
	vpand	%ymm0, %ymm2, %ymm0
	vpminuw	%ymm2, %ymm1, %ymm1
	vpand	%ymm1, %ymm2, %ymm1
	vpackuswb	%ymm1, %ymm0, %ymm0
	vpermq	$216, %ymm0, %ymm0
	vmovdqa	%ymm0, (%rdi,%rdx)
	vpsraw	$3, %ymm7, %ymm0
	vpabsd	-64(%rax), %ymm5
	addq	$32, %rdx
	vpsllw	$2, %ymm0, %ymm1
	vpaddw	%ymm0, %ymm1, %ymm1
	vpsllw	$2, %ymm3, %ymm0
	vpmovsxwd	%xmm1, %ymm4
	vextracti128	$0x1, %ymm1, %xmm1
	vpaddw	%ymm3, %ymm0, %ymm0
	vpabsd	-128(%rax), %ymm3
	vpmovsxwd	%xmm1, %ymm1
	vpaddd	%ymm3, %ymm4, %ymm4
	vpabsd	-96(%rax), %ymm3
	vpaddd	%ymm3, %ymm1, %ymm1
	vpmovsxwd	%xmm0, %ymm3
	vextracti128	$0x1, %ymm0, %xmm0
	vpmovsxwd	%xmm0, %ymm0
	vpaddd	%ymm5, %ymm3, %ymm3
	vpabsd	-32(%rax), %ymm5
	vmovdqa	%ymm4, -128(%rcx)
	vpaddd	%ymm5, %ymm0, %ymm0
	vmovdqa	%ymm1, -96(%rcx)
	vmovdqa	%ymm3, -64(%rcx)
	vmovdqa	%ymm0, -32(%rcx)
	vpmaxsd	-128(%rax), %ymm4, %ymm4
	vpmaxsd	-96(%rax), %ymm1, %ymm1
	vpmaxsd	-64(%rax), %ymm3, %ymm3
	vpmaxsd	-32(%rax), %ymm0, %ymm0
	vmovdqa	%ymm4, -128(%rax)
	vmovdqa	%ymm1, -96(%rax)
	vmovdqa	%ymm3, -64(%rax)
	vmovdqa	%ymm0, -32(%rax)
	cmpq	$64, %rdx
	jne	.L11
	movabsq	$-3750763034362895579, %rdx
	xorl	%eax, %eax
	xorl	%esi, %esi
	movabsq	$1099511628211, %rbx
	.p2align 4,,10
	.p2align 3
.L12:
	movzbl	(%rdi,%rax), %ecx
	movzbl	(%r8,%rax), %r10d
	imull	%r10d, %ecx
	addl	%ecx, %esi
	movl	(%r9,%rax,4), %ecx
	xorl	(%r11,%rax,4), %ecx
	addq	$1, %rax
	xorq	%rcx, %rdx
	imulq	%rbx, %rdx
	cmpq	$64, %rax
	jne	.L12
	movl	%esi, %edi
	xorq	%rdx, %rdi
	imulq	%rbx, %rdi
	vzeroupper
	call	print_num
	vmovdqa	px(%rip), %xmm0
	vmovdqa	py(%rip), %xmm1
	movabsq	$-8102099357864587377, %rax
	vmovq	%rax, %xmm2
	vpsadbw	%xmm1, %xmm0, %xmm3
	vpmaddubsw	%xmm1, %xmm0, %xmm4
	xorl	%eax, %eax
	vpunpcklqdq	%xmm2, %xmm2, %xmm2
	vptest	%xmm1, %xmm0
	vpackuswb	%xmm3, %xmm4, %xmm4
	vpand	%xmm2, %xmm1, %xmm2
	vpcmpgtb	%xmm1, %xmm0, %xmm3
	vphminposuw	%xmm1, %xmm1
	vpshufb	%xmm2, %xmm0, %xmm2
	sete	%al
	xorl	%edx, %edx
	vptest	%xmm4, %xmm2
	vpblendvb	%xmm3, %xmm4, %xmm2, %xmm3
	vphaddsw	%xmm3, %xmm0, %xmm0
	setb	%dl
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
	vmovdqa	sj(%rip), %ymm0
	vmovdqa	si(%rip), %ymm2
	movabsq	$30064771079, %rax
	vmovq	%rax, %xmm3
	vpmuludq	%ymm0, %ymm2, %ymm1
	vpbroadcastq	%xmm3, %ymm3
	vpunpckhwd	%ymm0, %ymm2, %ymm4
	vmovdqa	%ymm0, 32(%rsp)
	vpand	%ymm3, %ymm0, %ymm3
	vpsravd	%ymm3, %ymm2, %ymm5
	vpermd	%ymm2, %ymm3, %ymm6
	vpackssdw	%ymm0, %ymm2, %ymm2
	vmovdqa	%ymm3, (%rsp)
	vpabsb	%ymm2, %ymm2
	vpaddq	%ymm6, %ymm1, %ymm1
	vpxor	%ymm5, %ymm1, %ymm1
	vpalignr	$5, %ymm4, %ymm1, %ymm1
	vpsubb	%ymm2, %ymm1, %ymm1
	vmovq	%xmm1, %rdi
	vpextrq	$1, %xmm1, %rax
	vextracti128	$0x1, %ymm1, %xmm1
	imulq	%rbx, %rdi
	xorq	%rax, %rdi
	vmovq	%xmm1, %rax
	imulq	%rbx, %rdi
	xorq	%rax, %rdi
	vpextrq	$1, %xmm1, %rax
	imulq	%rbx, %rdi
	xorq	%rax, %rdi
	imulq	%rbx, %rdi
	vzeroupper
	call	print_num
	vmovdqa	(%rsp), %ymm3
	vmovdqa	32(%rsp), %ymm0
	vcvtdq2ps	si(%rip), %xmm1
	vhaddps	%xmm1, %xmm1, %xmm2
	vcvtdq2ps	%ymm0, %ymm0
	vpermilps	%ymm3, %ymm0, %ymm0
	vmovq	%xmm0, %rdi
	vpextrq	$1, %xmm0, %rax
	vextracti128	$0x1, %ymm0, %xmm0
	imulq	%rbx, %rdi
	vdpps	$243, %xmm2, %xmm1, %xmm1
	xorq	%rax, %rdi
	vmovq	%xmm0, %rax
	imulq	%rbx, %rdi
	vmovmskps	%xmm1, %ecx
	vextractps	$1, %xmm1, %edx
	xorq	%rax, %rdi
	vpextrq	$1, %xmm0, %rax
	imulq	%rbx, %rdi
	xorq	%rax, %rdi
	movl	%ecx, %eax
	imulq	%rbx, %rdi
	xorl	%edx, %eax
	xorq	%rax, %rdi
	vzeroupper
	call	print_num
	movq	-8(%rbp), %rbx
	movl	$5, %eax
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE6438:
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
