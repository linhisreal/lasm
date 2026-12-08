# exit: 5
	.file	"simd.c"
	.text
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
	leaq	px(%rip), %r9
	leaq	py(%rip), %r10
	leaq	sw(%rip), %rsi
	leaq	si(%rip), %r8
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%rbx
	andq	$-32, %rsp
	subq	$32, %rsp
	.cfi_offset 3, -24
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	movl	seed(%rip), %eax
	.p2align 4,,10
	.p2align 3
.L2:
	imull	$1664525, %eax, %eax
	addl	$1013904223, %eax
	movl	%eax, %ecx
	shrl	$24, %ecx
	movb	%cl, (%r9,%rdx)
	movl	%eax, %ecx
	shrl	$16, %ecx
	movb	%cl, (%r10,%rdx)
	movl	%eax, %ecx
	shrl	$8, %ecx
	movw	%cx, (%rsi,%rdx,2)
	movl	%eax, %ecx
	sarl	$7, %ecx
	movl	%ecx, (%r8,%rdx,4)
	addq	$1, %rdx
	cmpq	$64, %rdx
	jne	.L2
	vmovdqa	px(%rip), %ymm7
	movl	$255, %eax
	xorl	%edx, %edx
	xorl	%edi, %edi
	vpmovzxbw	px(%rip), %ymm0
	vmovdqa	py(%rip), %ymm6
	vmovd	%eax, %xmm2
	vpabsd	si(%rip), %ymm4
	vpmovzxbw	py(%rip), %ymm1
	vpbroadcastw	%xmm2, %ymm2
	vpabsd	64+si(%rip), %ymm5
	movabsq	$-3750763034362895579, %rcx
	vextracti128	$0x1, %ymm6, %xmm3
	vmovdqa	32+sw(%rip), %ymm6
	leaq	sj(%rip), %rbx
	movabsq	$1099511628211, %rax
	vpaddw	%ymm1, %ymm0, %ymm0
	vextracti128	$0x1, %ymm7, %xmm1
	vpmovzxbw	%xmm3, %ymm3
	vmovdqa	sw(%rip), %ymm7
	vpmovzxbw	%xmm1, %ymm1
	vpminuw	%ymm2, %ymm0, %ymm0
	vpaddw	%ymm3, %ymm1, %ymm1
	vpsraw	$3, %ymm6, %ymm3
	vpand	%ymm0, %ymm2, %ymm0
	vmovdqa	64+sw(%rip), %ymm6
	vpminuw	%ymm2, %ymm1, %ymm1
	vpand	%ymm1, %ymm2, %ymm1
	vpackuswb	%ymm1, %ymm0, %ymm0
	vpermq	$216, %ymm0, %ymm0
	vmovdqa	%ymm0, px(%rip)
	vpsraw	$3, %ymm7, %ymm0
	vmovdqa	32+py(%rip), %ymm7
	vpsllw	$2, %ymm0, %ymm1
	vpaddw	%ymm0, %ymm1, %ymm1
	vpsllw	$2, %ymm3, %ymm0
	vpaddw	%ymm3, %ymm0, %ymm0
	vpmovsxwd	%xmm1, %ymm3
	vextracti128	$0x1, %ymm1, %xmm1
	vpmovsxwd	%xmm1, %ymm1
	vpaddd	%ymm3, %ymm4, %ymm4
	vpabsd	32+si(%rip), %ymm3
	vpaddd	%ymm3, %ymm1, %ymm1
	vpmovsxwd	%xmm0, %ymm3
	vextracti128	$0x1, %ymm0, %xmm0
	vmovdqa	%ymm4, sj(%rip)
	vpmovsxwd	%xmm0, %ymm0
	vpaddd	%ymm5, %ymm3, %ymm3
	vpabsd	96+si(%rip), %ymm5
	vmovdqa	%ymm1, 32+sj(%rip)
	vpaddd	%ymm5, %ymm0, %ymm0
	vpmaxsd	32+si(%rip), %ymm1, %ymm1
	vmovdqa	32+px(%rip), %ymm5
	vmovdqa	%ymm3, 64+sj(%rip)
	vmovdqa	%ymm0, 96+sj(%rip)
	vpmaxsd	96+si(%rip), %ymm0, %ymm0
	vpmaxsd	64+si(%rip), %ymm3, %ymm3
	vmovdqa	%ymm1, 32+si(%rip)
	vpmovzxbw	32+px(%rip), %ymm1
	vpmaxsd	si(%rip), %ymm4, %ymm4
	vmovdqa	%ymm0, 96+si(%rip)
	vpmovzxbw	32+py(%rip), %ymm0
	vmovdqa	%ymm3, 64+si(%rip)
	vextracti128	$0x1, %ymm5, %xmm3
	vpaddw	%ymm1, %ymm0, %ymm0
	vextracti128	$0x1, %ymm7, %xmm1
	vpmovzxbw	%xmm3, %ymm3
	vmovdqa	96+sw(%rip), %ymm7
	vpmovzxbw	%xmm1, %ymm1
	vpminuw	%ymm2, %ymm0, %ymm0
	vmovdqa	%ymm4, si(%rip)
	vpaddw	%ymm3, %ymm1, %ymm1
	vpand	%ymm0, %ymm2, %ymm0
	vpminuw	%ymm2, %ymm1, %ymm1
	vpand	%ymm1, %ymm2, %ymm2
	vpackuswb	%ymm2, %ymm0, %ymm0
	vpsraw	$3, %ymm7, %ymm2
	vpermq	$216, %ymm0, %ymm0
	vmovdqa	%ymm0, 32+px(%rip)
	vpsraw	$3, %ymm6, %ymm0
	vpsllw	$2, %ymm0, %ymm1
	vpaddw	%ymm0, %ymm1, %ymm1
	vpsllw	$2, %ymm2, %ymm0
	vpmovsxwd	%xmm1, %ymm3
	vextracti128	$0x1, %ymm1, %xmm1
	vpaddw	%ymm2, %ymm0, %ymm0
	vpabsd	128+si(%rip), %ymm2
	vpmovsxwd	%xmm1, %ymm1
	vpaddd	%ymm2, %ymm3, %ymm3
	vpabsd	160+si(%rip), %ymm2
	vpabsd	192+si(%rip), %ymm4
	vpaddd	%ymm2, %ymm1, %ymm1
	vpmovsxwd	%xmm0, %ymm2
	vextracti128	$0x1, %ymm0, %xmm0
	vmovdqa	%ymm3, 128+sj(%rip)
	vpmovsxwd	%xmm0, %ymm0
	vpaddd	%ymm4, %ymm2, %ymm2
	vpabsd	224+si(%rip), %ymm4
	vpmaxsd	128+si(%rip), %ymm3, %ymm3
	vpaddd	%ymm4, %ymm0, %ymm0
	vmovdqa	%ymm1, 160+sj(%rip)
	vpmaxsd	160+si(%rip), %ymm1, %ymm1
	vmovdqa	%ymm2, 192+sj(%rip)
	vpmaxsd	192+si(%rip), %ymm2, %ymm2
	vmovdqa	%ymm0, 224+sj(%rip)
	vpmaxsd	224+si(%rip), %ymm0, %ymm0
	vmovdqa	%ymm3, 128+si(%rip)
	vmovdqa	%ymm1, 160+si(%rip)
	vmovdqa	%ymm2, 192+si(%rip)
	vmovdqa	%ymm0, 224+si(%rip)
	.p2align 4,,10
	.p2align 3
.L3:
	movzbl	(%r9,%rdx), %esi
	movzbl	(%r10,%rdx), %r11d
	imull	%r11d, %esi
	addl	%esi, %edi
	movl	(%r8,%rdx,4), %esi
	xorl	(%rbx,%rdx,4), %esi
	addq	$1, %rdx
	xorq	%rsi, %rcx
	imulq	%rax, %rcx
	cmpq	$64, %rdx
	jne	.L3
	xorq	%rcx, %rdi
	movb	$10, 23(%rsp)
	movl	$22, %ecx
	movq	%rsp, %r8
	movabsq	$-3689348814741910323, %r9
	imulq	%rax, %rdi
	.p2align 4,,10
	.p2align 3
.L4:
	movq	%rdi, %rax
	mulq	%r9
	movq	%rdi, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rsi
	addq	%rsi, %rsi
	subq	%rsi, %rax
	addl	$48, %eax
	movb	%al, (%r8,%rcx)
	movq	%rdi, %rax
	movq	%rdx, %rdi
	movq	%rcx, %rdx
	subq	$1, %rcx
	cmpq	$9, %rax
	ja	.L4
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
	vmovdqa	px(%rip), %xmm0
	movb	$10, 23(%rsp)
	movl	$22, %esi
	movabsq	$-8102099357864587377, %rax
	vmovdqa	py(%rip), %xmm1
	vmovq	%rax, %xmm2
	xorl	%eax, %eax
	movabsq	$-3689348814741910323, %r9
	vpunpcklqdq	%xmm2, %xmm2, %xmm2
	vptest	%xmm1, %xmm0
	vpsadbw	%xmm1, %xmm0, %xmm3
	vpmaddubsw	%xmm1, %xmm0, %xmm4
	vpand	%xmm2, %xmm1, %xmm2
	vpackuswb	%xmm3, %xmm4, %xmm4
	vpshufb	%xmm2, %xmm0, %xmm2
	vpcmpgtb	%xmm1, %xmm0, %xmm3
	vphminposuw	%xmm1, %xmm1
	sete	%al
	xorl	%edx, %edx
	vptest	%xmm4, %xmm2
	vpblendvb	%xmm3, %xmm4, %xmm2, %xmm3
	vphaddsw	%xmm3, %xmm0, %xmm0
	setb	%dl
	leal	(%rax,%rdx,2), %ecx
	vpmovmskb	%xmm3, %eax
	movabsq	$1099511628211, %rdx
	imulq	%rdx, %rax
	movslq	%ecx, %rcx
	xorq	%rax, %rcx
	vpextrw	$0, %xmm1, %eax
	imulq	%rdx, %rcx
	xorq	%rax, %rcx
	vmovq	%xmm0, %rax
	imulq	%rdx, %rcx
	xorq	%rax, %rcx
	imulq	%rdx, %rcx
	.p2align 4,,10
	.p2align 3
.L5:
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
	ja	.L5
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
	vmovdqa	si(%rip), %ymm2
	movb	$10, 23(%rsp)
	movabsq	$30064771079, %rax
	movabsq	$1099511628211, %rdx
	vmovdqa	sj(%rip), %ymm0
	vmovq	%rax, %xmm3
	movl	$22, %edi
	movabsq	$-3689348814741910323, %r9
	vpbroadcastq	%xmm3, %ymm3
	vpmuludq	%ymm0, %ymm2, %ymm1
	vpand	%ymm3, %ymm0, %ymm3
	vpunpckhwd	%ymm0, %ymm2, %ymm4
	vpsravd	%ymm3, %ymm2, %ymm5
	vpermd	%ymm2, %ymm3, %ymm6
	vpackssdw	%ymm0, %ymm2, %ymm2
	vpabsb	%ymm2, %ymm2
	vpaddq	%ymm6, %ymm1, %ymm1
	vpxor	%ymm5, %ymm1, %ymm1
	vpalignr	$5, %ymm4, %ymm1, %ymm1
	vpsubb	%ymm2, %ymm1, %ymm1
	vmovq	%xmm1, %rcx
	vpextrq	$1, %xmm1, %rax
	vextracti128	$0x1, %ymm1, %xmm1
	imulq	%rdx, %rcx
	xorq	%rax, %rcx
	vmovq	%xmm1, %rax
	imulq	%rdx, %rcx
	xorq	%rax, %rcx
	vpextrq	$1, %xmm1, %rax
	imulq	%rdx, %rcx
	xorq	%rax, %rcx
	imulq	%rdx, %rcx
	.p2align 4,,10
	.p2align 3
.L6:
	movq	%rcx, %rax
	mulq	%r9
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rsi
	addq	%rsi, %rsi
	subq	%rsi, %rax
	addl	$48, %eax
	movb	%al, (%r8,%rdi)
	movq	%rcx, %rax
	movq	%rdx, %rcx
	movq	%rdi, %rdx
	subq	$1, %rdi
	cmpq	$9, %rax
	ja	.L6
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
	vcvtdq2ps	%ymm0, %ymm0
	vpermilps	%ymm3, %ymm0, %ymm0
	movb	$10, 23(%rsp)
	movabsq	$1099511628211, %rsi
	vmovq	%xmm0, %rcx
	vpextrq	$1, %xmm0, %rax
	vcvtdq2ps	si(%rip), %xmm1
	vhaddps	%xmm1, %xmm1, %xmm2
	imulq	%rsi, %rcx
	vextracti128	$0x1, %ymm0, %xmm0
	movabsq	$-3689348814741910323, %r9
	vdpps	$243, %xmm2, %xmm1, %xmm1
	xorq	%rax, %rcx
	vmovq	%xmm0, %rax
	imulq	%rsi, %rcx
	xorq	%rax, %rcx
	vpextrq	$1, %xmm0, %rax
	vmovmskps	%xmm1, %edi
	imulq	%rsi, %rcx
	vextractps	$1, %xmm1, %edx
	xorq	%rax, %rcx
	movl	%edi, %eax
	movl	$22, %edi
	imulq	%rsi, %rcx
	xorl	%edx, %eax
	xorq	%rax, %rcx
	.p2align 4,,10
	.p2align 3
.L7:
	movq	%rcx, %rax
	mulq	%r9
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rsi
	addq	%rsi, %rsi
	subq	%rsi, %rax
	addl	$48, %eax
	movb	%al, (%r8,%rdi)
	movq	%rcx, %rax
	movq	%rdx, %rcx
	movq	%rdi, %rdx
	subq	$1, %rdi
	cmpq	$9, %rax
	ja	.L7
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
	movq	24(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L17
	vzeroupper
	movl	$5, %eax
	movq	-8(%rbp), %rbx
	leave
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	ret
.L17:
	.cfi_restore_state
	vzeroupper
	call	__stack_chk_fail@PLT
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
