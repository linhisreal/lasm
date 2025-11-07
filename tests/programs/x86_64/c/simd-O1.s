# exit: 5
	.file	"simd.c"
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
.LFB6438:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%rbx
	andq	$-32, %rsp
	subq	$64, %rsp
	.cfi_offset 3, -24
	movl	seed(%rip), %eax
	movl	$0, %edx
	leaq	px(%rip), %r9
	leaq	py(%rip), %r8
	leaq	sw(%rip), %rdi
	leaq	si(%rip), %rsi
.L8:
	imull	$1664525, %eax, %eax
	addl	$1013904223, %eax
	movl	%eax, %ecx
	shrl	$24, %ecx
	movb	%cl, (%r9,%rdx)
	movl	%eax, %ecx
	shrl	$16, %ecx
	movb	%cl, (%r8,%rdx)
	movl	%eax, %ecx
	shrl	$8, %ecx
	movw	%cx, (%rdi,%rdx,2)
	movl	%eax, %ecx
	sarl	$7, %ecx
	movl	%ecx, (%rsi,%rdx,4)
	addq	$1, %rdx
	cmpq	$64, %rdx
	jne	.L8
	leaq	si(%rip), %rax
	leaq	sj(%rip), %rcx
	movl	$0, %edx
	leaq	px(%rip), %rsi
	leaq	py(%rip), %r9
	movl	$255, %edi
	vmovd	%edi, %xmm2
	vpbroadcastw	%xmm2, %ymm2
	leaq	sw(%rip), %r8
	leaq	32(%r8), %rdi
.L9:
	vmovdqa	(%rsi,%rdx), %xmm0
	vpmovzxbw	%xmm0, %ymm0
	vmovdqa	(%r9,%rdx), %xmm1
	vpmovzxbw	%xmm1, %ymm1
	vpaddw	%ymm1, %ymm0, %ymm0
	vpminuw	%ymm2, %ymm0, %ymm0
	vmovdqa	(%r9,%rdx), %ymm7
	vextracti128	$0x1, %ymm7, %xmm1
	vpmovzxbw	%xmm1, %ymm1
	vmovdqa	(%rsi,%rdx), %ymm7
	vextracti128	$0x1, %ymm7, %xmm3
	vpmovzxbw	%xmm3, %ymm3
	vpaddw	%ymm3, %ymm1, %ymm1
	vpminuw	%ymm2, %ymm1, %ymm1
	vpand	%ymm0, %ymm2, %ymm0
	vpand	%ymm1, %ymm2, %ymm1
	vpackuswb	%ymm1, %ymm0, %ymm0
	vpermq	$216, %ymm0, %ymm0
	vmovdqa	%ymm0, (%rsi,%rdx)
	vmovdqa	(%r8,%rdx,2), %ymm7
	vpsraw	$3, %ymm7, %ymm0
	vpsllw	$2, %ymm0, %ymm1
	vpaddw	%ymm0, %ymm1, %ymm1
	vmovdqa	(%rdi,%rdx,2), %ymm5
	vpsraw	$3, %ymm5, %ymm3
	vpsllw	$2, %ymm3, %ymm0
	vpaddw	%ymm3, %ymm0, %ymm0
	vpabsd	(%rax), %ymm5
	vpmovsxwd	%xmm1, %ymm3
	vpaddd	%ymm3, %ymm5, %ymm5
	vpabsd	32(%rax), %ymm4
	vextracti128	$0x1, %ymm1, %xmm1
	vpmovsxwd	%xmm1, %ymm1
	vpaddd	%ymm1, %ymm4, %ymm4
	vpabsd	64(%rax), %ymm3
	vpmovsxwd	%xmm0, %ymm1
	vpaddd	%ymm1, %ymm3, %ymm3
	vpabsd	96(%rax), %ymm1
	vextracti128	$0x1, %ymm0, %xmm0
	vpmovsxwd	%xmm0, %ymm0
	vpaddd	%ymm0, %ymm1, %ymm0
	vmovdqa	%ymm5, (%rcx)
	vmovdqa	%ymm4, 32(%rcx)
	vmovdqa	%ymm3, 64(%rcx)
	vmovdqa	%ymm0, 96(%rcx)
	vpmaxsd	(%rax), %ymm5, %ymm1
	vmovdqa	%ymm1, (%rax)
	vpmaxsd	32(%rax), %ymm4, %ymm1
	vmovdqa	%ymm1, 32(%rax)
	vpmaxsd	64(%rax), %ymm3, %ymm1
	vmovdqa	%ymm1, 64(%rax)
	vpmaxsd	96(%rax), %ymm0, %ymm0
	vmovdqa	%ymm0, 96(%rax)
	addq	$32, %rdx
	subq	$-128, %rax
	subq	$-128, %rcx
	cmpq	$64, %rdx
	jne	.L9
	movl	$0, %eax
	movl	$0, %esi
	movabsq	$-3750763034362895579, %rdx
	leaq	px(%rip), %rbx
	leaq	py(%rip), %r11
	leaq	si(%rip), %r10
	leaq	sj(%rip), %r9
	movabsq	$1099511628211, %r8
.L10:
	movzbl	(%rbx,%rax), %ecx
	movzbl	(%r11,%rax), %edi
	imull	%edi, %ecx
	addl	%ecx, %esi
	movl	(%r10,%rax,4), %ecx
	xorl	(%r9,%rax,4), %ecx
	xorq	%rcx, %rdx
	imulq	%r8, %rdx
	addq	$1, %rax
	cmpq	$64, %rax
	jne	.L10
	movl	%esi, %edi
	xorq	%rdx, %rdi
	movabsq	$1099511628211, %rbx
	imulq	%rbx, %rdi
	call	print_num
	vmovdqa	px(%rip), %xmm0
	vmovdqa	py(%rip), %xmm1
	movabsq	$-8102099357864587377, %rax
	vmovq	%rax, %xmm2
	vpunpcklqdq	%xmm2, %xmm2, %xmm2
	vpand	%xmm2, %xmm1, %xmm2
	vpshufb	%xmm2, %xmm0, %xmm2
	vpsadbw	%xmm1, %xmm0, %xmm3
	vpmaddubsw	%xmm1, %xmm0, %xmm4
	vpackuswb	%xmm3, %xmm4, %xmm4
	vpcmpgtb	%xmm1, %xmm0, %xmm3
	vpblendvb	%xmm3, %xmm4, %xmm2, %xmm3
	movl	$0, %eax
	vptest	%xmm1, %xmm0
	sete	%al
	vptest	%xmm4, %xmm2
	setb	%dl
	movzbl	%dl, %edx
	vphminposuw	%xmm1, %xmm1
	vphaddsw	%xmm3, %xmm0, %xmm0
	leal	(%rax,%rdx,2), %edi
	movslq	%edi, %rdi
	vpmovmskb	%xmm3, %eax
	imulq	%rbx, %rax
	xorq	%rax, %rdi
	imulq	%rbx, %rdi
	vpextrw	$0, %xmm1, %eax
	xorq	%rax, %rdi
	imulq	%rbx, %rdi
	vmovq	%xmm0, %rax
	xorq	%rax, %rdi
	imulq	%rbx, %rdi
	call	print_num
	vmovdqa	si(%rip), %ymm1
	vmovdqa	sj(%rip), %ymm6
	movabsq	$30064771079, %rax
	vmovq	%rax, %xmm0
	vpbroadcastq	%xmm0, %ymm0
	vpand	%ymm6, %ymm0, %ymm7
	vpermd	%ymm1, %ymm7, %ymm4
	vpmuludq	%ymm6, %ymm1, %ymm0
	vmovdqa	%ymm7, (%rsp)
	vpsravd	(%rsp), %ymm1, %ymm3
	vpunpckhwd	%ymm6, %ymm1, %ymm2
	vpaddq	%ymm4, %ymm0, %ymm0
	vpxor	%ymm3, %ymm0, %ymm0
	vpalignr	$5, %ymm2, %ymm0, %ymm0
	vmovdqa	%ymm6, 32(%rsp)
	vpackssdw	32(%rsp), %ymm1, %ymm1
	vpabsb	%ymm1, %ymm1
	vpsubb	%ymm1, %ymm0, %ymm0
	vmovq	%xmm0, %rdi
	imulq	%rbx, %rdi
	vpextrq	$1, %xmm0, %rax
	xorq	%rax, %rdi
	imulq	%rbx, %rdi
	vextracti128	$0x1, %ymm0, %xmm0
	vmovq	%xmm0, %rax
	xorq	%rax, %rdi
	imulq	%rbx, %rdi
	vpextrq	$1, %xmm0, %rax
	xorq	%rax, %rdi
	imulq	%rbx, %rdi
	call	print_num
	vcvtdq2ps	si(%rip), %xmm0
	vhaddps	%xmm0, %xmm0, %xmm1
	vdpps	$243, %xmm1, %xmm0, %xmm1
	vcvtdq2ps	32(%rsp), %ymm0
	vpermilps	(%rsp), %ymm0, %ymm0
	vmovmskps	%xmm1, %ecx
	vextractps	$1, %xmm1, %edx
	vmovq	%xmm0, %rdi
	imulq	%rbx, %rdi
	vpextrq	$1, %xmm0, %rax
	xorq	%rax, %rdi
	imulq	%rbx, %rdi
	vextracti128	$0x1, %ymm0, %xmm0
	vmovq	%xmm0, %rax
	xorq	%rax, %rdi
	imulq	%rbx, %rdi
	vpextrq	$1, %xmm0, %rax
	xorq	%rax, %rdi
	imulq	%rbx, %rdi
	movl	%ecx, %eax
	xorl	%edx, %eax
	xorq	%rax, %rdi
	call	print_num
	movl	$5, %eax
	movq	-8(%rbp), %rbx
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
