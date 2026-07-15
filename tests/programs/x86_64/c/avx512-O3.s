	.file	"avx512.c"
	.text
	.p2align 4
	.type	dot.constprop.0, @function
dot.constprop.0:
.LFB6441:
	.cfi_startproc
	vmovups	f(%rip), %zmm3
	vxorps	%xmm0, %xmm0, %xmm0
	vmovups	64+f(%rip), %zmm4
	movl	$255, %eax
	vmovups	128+f(%rip), %zmm5
	vmovups	192+f(%rip), %zmm6
	kmovw	%eax, %k1
	vfmadd231ps	g(%rip), %zmm3, %zmm0
	vmovups	256+f(%rip), %zmm7
	vmovups	320+f(%rip), %zmm2
	vmovups	384+f(%rip), %zmm3
	vmovups	768+g(%rip), %zmm1{%k1}{z}
	vfmadd231ps	64+g(%rip), %zmm4, %zmm0
	vmovups	448+f(%rip), %zmm4
	vfmadd231ps	128+g(%rip), %zmm5, %zmm0
	vmovups	512+f(%rip), %zmm5
	vfmadd231ps	192+g(%rip), %zmm6, %zmm0
	vmovups	576+f(%rip), %zmm6
	vfmadd231ps	256+g(%rip), %zmm7, %zmm0
	vmovups	640+f(%rip), %zmm7
	vfmadd231ps	320+g(%rip), %zmm2, %zmm0
	vmovups	704+f(%rip), %zmm2
	vfmadd231ps	384+g(%rip), %zmm3, %zmm0
	vfmadd231ps	448+g(%rip), %zmm4, %zmm0
	vfmadd231ps	512+g(%rip), %zmm5, %zmm0
	vfmadd231ps	576+g(%rip), %zmm6, %zmm0
	vfmadd231ps	640+g(%rip), %zmm7, %zmm0
	vfmadd231ps	704+g(%rip), %zmm2, %zmm0
	vmovups	768+f(%rip), %zmm2{%k1}{z}
	vfmadd231ps	%zmm1, %zmm2, %zmm0{%k1}
	vextractf64x4	$0x1, %zmm0, %ymm1
	vaddps	%ymm0, %ymm1, %ymm0
	vextractf128	$0x1, %ymm0, %xmm1
	vaddps	%xmm0, %xmm1, %xmm0
	vpermilps	$78, %xmm0, %xmm1
	vaddps	%xmm0, %xmm1, %xmm1
	vmovaps	%xmm1, %xmm0
	vshufps	$85, %xmm1, %xmm1, %xmm1
	vaddss	%xmm1, %xmm0, %xmm0
	vzeroupper
	ret
	.cfi_endproc
.LFE6441:
	.size	dot.constprop.0, .-dot.constprop.0
	.p2align 4
	.type	keep_even.constprop.0, @function
keep_even.constprop.0:
.LFB6442:
	.cfi_startproc
	vmovdqu32	a(%rip), %zmm1
	movl	$1, %eax
	leaq	b(%rip), %rcx
	xorl	%esi, %esi
	vpbroadcastd	%eax, %zmm0
	vptestnmd	%zmm0, %zmm1, %k1
	vptestnmd	%zmm0, %zmm1, %k0
	vpcompressd	%zmm1, b(%rip){%k1}
	vmovdqu32	64+a(%rip), %zmm1
	kmovd	%k0, %edx
	popcntl	%edx, %esi
	movq	%rsi, %rdx
	vptestnmd	%zmm0, %zmm1, %k1
	vptestnmd	%zmm0, %zmm1, %k2
	vpcompressd	%zmm1, (%rcx,%rsi,4){%k1}
	vmovdqu32	128+a(%rip), %zmm1
	kmovd	%k2, %eax
	popcntl	%eax, %eax
	addl	%eax, %edx
	movslq	%edx, %rsi
	vptestnmd	%zmm0, %zmm1, %k1
	vptestnmd	%zmm0, %zmm1, %k3
	vpcompressd	%zmm1, (%rcx,%rsi,4){%k1}
	vmovdqu32	192+a(%rip), %zmm1
	kmovd	%k3, %eax
	popcntl	%eax, %eax
	addl	%eax, %edx
	movslq	%edx, %rsi
	vptestnmd	%zmm0, %zmm1, %k1
	vptestnmd	%zmm0, %zmm1, %k4
	vpcompressd	%zmm1, (%rcx,%rsi,4){%k1}
	vmovdqu32	256+a(%rip), %zmm1
	kmovd	%k4, %eax
	popcntl	%eax, %eax
	addl	%eax, %edx
	movslq	%edx, %rsi
	vptestnmd	%zmm0, %zmm1, %k1
	vptestnmd	%zmm0, %zmm1, %k5
	vpcompressd	%zmm1, (%rcx,%rsi,4){%k1}
	vmovdqu32	320+a(%rip), %zmm1
	kmovd	%k5, %eax
	popcntl	%eax, %eax
	addl	%eax, %edx
	movslq	%edx, %rsi
	vptestnmd	%zmm0, %zmm1, %k1
	vptestnmd	%zmm0, %zmm1, %k6
	vpcompressd	%zmm1, (%rcx,%rsi,4){%k1}
	vmovdqu32	384+a(%rip), %zmm1
	kmovd	%k6, %eax
	popcntl	%eax, %eax
	addl	%eax, %edx
	movslq	%edx, %rsi
	vptestnmd	%zmm0, %zmm1, %k1
	vptestnmd	%zmm0, %zmm1, %k7
	vpcompressd	%zmm1, (%rcx,%rsi,4){%k1}
	vmovdqu32	448+a(%rip), %zmm1
	kmovd	%k7, %eax
	popcntl	%eax, %eax
	addl	%eax, %edx
	movslq	%edx, %rsi
	vptestnmd	%zmm0, %zmm1, %k1
	vptestnmd	%zmm0, %zmm1, %k0
	vpcompressd	%zmm1, (%rcx,%rsi,4){%k1}
	vmovdqu32	512+a(%rip), %zmm1
	kmovd	%k0, %eax
	popcntl	%eax, %eax
	addl	%eax, %edx
	movslq	%edx, %rsi
	vptestnmd	%zmm0, %zmm1, %k1
	vptestnmd	%zmm0, %zmm1, %k2
	vpcompressd	%zmm1, (%rcx,%rsi,4){%k1}
	vmovdqu32	576+a(%rip), %zmm1
	kmovd	%k2, %eax
	popcntl	%eax, %eax
	addl	%eax, %edx
	movslq	%edx, %rsi
	vptestnmd	%zmm0, %zmm1, %k1
	vptestnmd	%zmm0, %zmm1, %k3
	vpcompressd	%zmm1, (%rcx,%rsi,4){%k1}
	vmovdqu32	640+a(%rip), %zmm1
	kmovd	%k3, %eax
	popcntl	%eax, %eax
	addl	%eax, %edx
	movslq	%edx, %rsi
	vptestnmd	%zmm0, %zmm1, %k1
	vptestnmd	%zmm0, %zmm1, %k4
	vpcompressd	%zmm1, (%rcx,%rsi,4){%k1}
	vmovdqu32	704+a(%rip), %zmm1
	kmovd	%k4, %eax
	popcntl	%eax, %eax
	addl	%eax, %edx
	vptestnmd	%zmm0, %zmm1, %k1
	movslq	%edx, %rsi
	vptestnmd	%zmm0, %zmm1, %k5
	vpcompressd	%zmm1, (%rcx,%rsi,4){%k1}
	kmovd	%k5, %eax
	popcntl	%eax, %eax
	addl	%eax, %edx
	movl	$255, %eax
	kmovw	%eax, %k1
	vmovdqu32	768+a(%rip), %zmm1{%k1}{z}
	movslq	%edx, %rsi
	vptestnmd	%zmm0, %zmm1, %k1{%k1}
	vpcompressd	%zmm1, (%rcx,%rsi,4){%k1}
	kmovw	%k1, %eax
	popcntl	%eax, %eax
	addl	%edx, %eax
	vzeroupper
	ret
	.cfi_endproc
.LFE6442:
	.size	keep_even.constprop.0, .-keep_even.constprop.0
	.p2align 4
	.type	below.constprop.0, @function
below.constprop.0:
.LFB6443:
	.cfi_startproc
	vmovdqa32	a(%rip), %zmm4
	movl	$16, %edx
	vmovdqa32	64+a(%rip), %zmm5
	movl	$1, %eax
	vpbroadcastd	%edx, %zmm1
	vmovdqa32	128+a(%rip), %zmm6
	vpternlogd	$0xFF, %zmm2, %zmm2, %zmm2
	vmovdqa32	192+a(%rip), %zmm7
	vpcmpd	$2, %zmm1, %zmm4, %k1
	vmovdqa32	256+a(%rip), %zmm4
	vpbroadcastd	%eax, %zmm0{%k1}{z}
	vpcmpd	$2, %zmm1, %zmm5, %k1
	vmovdqa32	320+a(%rip), %zmm5
	vmovdqa32	%zmm2, %zmm3{%k1}{z}
	vpcmpd	$2, %zmm1, %zmm6, %k1
	vmovdqa32	384+a(%rip), %zmm6
	vpsubd	%zmm3, %zmm0, %zmm0
	vmovdqa32	%zmm2, %zmm3{%k1}{z}
	vpcmpd	$2, %zmm1, %zmm7, %k1
	vmovdqa32	448+a(%rip), %zmm7
	vpsubd	%zmm3, %zmm0, %zmm0
	vmovdqa32	%zmm2, %zmm3{%k1}{z}
	vpcmpd	$2, %zmm1, %zmm4, %k1
	vmovdqa32	512+a(%rip), %zmm4
	vpsubd	%zmm3, %zmm0, %zmm0
	vmovdqa32	%zmm2, %zmm3{%k1}{z}
	vpcmpd	$2, %zmm1, %zmm5, %k1
	vmovdqa32	576+a(%rip), %zmm5
	vpsubd	%zmm3, %zmm0, %zmm0
	vmovdqa32	%zmm2, %zmm3{%k1}{z}
	vpcmpd	$2, %zmm1, %zmm6, %k1
	vmovdqa32	640+a(%rip), %zmm6
	vpsubd	%zmm3, %zmm0, %zmm0
	vmovdqa32	%zmm2, %zmm3{%k1}{z}
	vpcmpd	$2, %zmm1, %zmm7, %k1
	vmovdqa32	704+a(%rip), %zmm7
	vpsubd	%zmm3, %zmm0, %zmm0
	vmovdqa32	%zmm2, %zmm3{%k1}{z}
	vpcmpd	$2, %zmm1, %zmm4, %k1
	vpsubd	%zmm3, %zmm0, %zmm0
	vmovdqa32	%zmm2, %zmm3{%k1}{z}
	vpcmpd	$2, %zmm1, %zmm5, %k1
	vpsubd	%zmm3, %zmm0, %zmm0
	vmovdqa32	%zmm2, %zmm3{%k1}{z}
	vpcmpd	$2, %zmm1, %zmm6, %k1
	vpsubd	%zmm3, %zmm0, %zmm0
	vmovdqa32	%zmm2, %zmm3{%k1}{z}
	vpcmpd	$2, %zmm1, %zmm7, %k1
	vpsubd	%zmm3, %zmm0, %zmm0
	vmovdqa32	%zmm2, %zmm1{%k1}{z}
	vpsubd	%zmm1, %zmm0, %zmm0
	vmovdqa	%ymm0, %ymm1
	vextracti32x8	$0x1, %zmm0, %ymm0
	vpaddd	%ymm0, %ymm1, %ymm1
	vpbroadcastd	%edx, %ymm0
	vpminsd	768+a(%rip), %ymm0, %ymm0
	vpcmpeqd	768+a(%rip), %ymm0, %ymm0
	vpsubd	%ymm0, %ymm1, %ymm1
	vmovdqa	%xmm1, %xmm0
	vextracti128	$0x1, %ymm1, %xmm1
	vpaddd	%xmm1, %xmm0, %xmm0
	vpsrldq	$8, %xmm0, %xmm1
	vpaddd	%xmm1, %xmm0, %xmm0
	vpsrldq	$4, %xmm0, %xmm1
	vpaddd	%xmm1, %xmm0, %xmm0
	vmovd	%xmm0, %eax
	vzeroupper
	ret
	.cfi_endproc
.LFE6443:
	.size	below.constprop.0, .-below.constprop.0
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB6440:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	xorl	%edi, %edi
	leaq	a(%rip), %rcx
	leaq	at(%rip), %r10
	leaq	words(%rip), %r9
	leaq	longs(%rip), %rsi
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	andq	$-64, %rsp
	subq	$64, %rsp
	.cfi_offset 15, -24
	.cfi_offset 14, -32
	.cfi_offset 13, -40
	.cfi_offset 12, -48
	.cfi_offset 3, -56
	movq	%fs:40, %rax
	movq	%rax, 56(%rsp)
	xorl	%eax, %eax
	leaq	bytes(%rip), %rax
	movl	seed(%rip), %edx
	.p2align 4,,10
	.p2align 3
.L6:
	imull	$1103515245, %edx, %edx
	addl	$12345, %edx
	movl	%edx, %r11d
	shrl	$8, %r11d
	movl	%r11d, %r8d
	imulq	$274877907, %r8, %r8
	shrq	$38, %r8
	imull	$1000, %r8d, %r8d
	subl	%r8d, %r11d
	subl	$500, %r11d
	movl	%r11d, (%rcx,%rdi,4)
	movl	%edx, %r11d
	shrl	$16, %r11d
	movl	%r11d, %r8d
	imulq	$1374389535, %r8, %r8
	shrq	$38, %r8
	imull	$200, %r8d, %r8d
	subl	%r8d, %r11d
	movl	%edx, %r8d
	shrl	$11, %r8d
	movl	%r11d, (%r10,%rdi,4)
	movb	%r8b, (%rax,%rdi)
	movl	%edx, %r8d
	shrl	$13, %r8d
	movw	%r8w, (%r9,%rdi,2)
	movl	%edx, %r8d
	imulq	%r8, %r8
	movq	%r8, (%rsi,%rdi,8)
	incq	%rdi
	cmpq	$200, %rdi
	jne	.L6
	movl	$3, %edx
	leaq	longs(%rip), %r9
	leaq	f(%rip), %rdi
	vbroadcastss	.LC11(%rip), %zmm9
	kxnorw	%k1, %k1, %k1
	vpbroadcastd	%edx, %zmm7
	movl	$100, %edx
	movq	%r9, 24(%rsp)
	leaq	words(%rip), %r10
	vpbroadcastb	%edx, %zmm14
	movl	$90, %edx
	leaq	b(%rip), %r8
	movq	%rdi, %r15
	vpbroadcastb	%edx, %zmm13
	movl	$-100, %edx
	leaq	a(%rip), %r14
	movq	%r8, %r12
	vpbroadcastb	%edx, %zmm12
	movl	$9000, %edx
	leaq	at(%rip), %r13
	movq	%r10, %rbx
	vpbroadcastw	%edx, %zmm11
	movl	$-21845, %edx
	vpxor	%xmm8, %xmm8, %xmm8
	xorl	%r11d, %r11d
	vpbroadcastw	%edx, %zmm10
	movabsq	$-7046029254386353131, %rdx
	vpbroadcastq	%rdx, %zmm0
	movq	%r9, %rdx
.L7:
	vmovdqa32	0(%r13), %zmm4
	kmovw	%k1, %k3
	vmovdqa32	64(%r13), %zmm3
	kmovw	%k1, %k6
	kmovw	%k1, %k4
	kmovw	%k1, %k5
	vmovdqa32	128(%r13), %zmm2
	vmovdqa32	192(%r14), %zmm1
	leaq	other(%rip), %rsi
	addq	$256, %r15
	vpgatherdd	(%rcx,%zmm4,4), %zmm16{%k3}
	vmovdqa32	192(%r13), %zmm4
	vpgatherdd	(%rcx,%zmm3,4), %zmm15{%k4}
	vmovdqa32	64(%r14), %zmm3
	vpcmpd	$6, %zmm8, %zmm16, %k2
	vpgatherdd	(%rcx,%zmm2,4), %zmm6{%k5}
	vmovdqa32	128(%r14), %zmm2
	addq	$512, %rdx
	vpgatherdd	(%rcx,%zmm4,4), %zmm5{%k6}
	vmovdqa32	(%r14), %zmm4
	subq	$-128, %rbx
	addq	$256, %r12
	addq	$256, %r14
	addq	$256, %r13
	vpsrad	$2, %zmm4, %zmm17
	vcvtdq2ps	%zmm4, %zmm4
	vmulps	%zmm9, %zmm4, %zmm4
	vpmulld	%zmm7, %zmm16, %zmm17{%k2}
	vpcmpd	$6, %zmm8, %zmm15, %k2
	vpsrad	$2, %zmm3, %zmm16
	vcvtdq2ps	%zmm3, %zmm3
	vmulps	%zmm9, %zmm3, %zmm3
	vpmulld	%zmm7, %zmm15, %zmm16{%k2}
	vpcmpd	$6, %zmm8, %zmm6, %k2
	vpsrad	$2, %zmm2, %zmm15
	vmovdqa32	%zmm17, -256(%r12)
	vcvtdq2ps	%zmm2, %zmm2
	vmulps	%zmm9, %zmm2, %zmm2
	vpmulld	%zmm7, %zmm6, %zmm15{%k2}
	vpcmpd	$6, %zmm8, %zmm5, %k2
	vpsrad	$2, %zmm1, %zmm6
	vcvtdq2ps	%zmm1, %zmm1
	vmovdqa32	%zmm16, -192(%r12)
	vmulps	%zmm9, %zmm1, %zmm1
	vpmulld	%zmm7, %zmm5, %zmm6{%k2}
	vmovdqa32	%zmm15, -128(%r12)
	vmovdqa32	%zmm6, -64(%r12)
	vmovdqa64	(%rax,%r11), %zmm6
	vpcmpub	$6, %zmm14, %zmm6, %k2
	vpxorq	%zmm13, %zmm6, %zmm5
	vpaddb	%zmm12, %zmm6, %zmm5{%k2}
	vmovdqa64	%zmm5, (%rsi,%r11)
	addq	$64, %r11
	vmovdqa64	-128(%rbx), %zmm5
	vmovdqa64	-64(%rbx), %zmm15
	vpmulhuw	%zmm10, %zmm5, %zmm16
	vpcmpuw	$6, %zmm11, %zmm5, %k2
	vpsllw	$3, %zmm5, %zmm6
	vpsubw	%zmm5, %zmm6, %zmm6
	vpsllw	$3, %zmm15, %zmm5
	vpsubw	%zmm15, %zmm5, %zmm5
	vpsrlw	$1, %zmm16, %zmm6{%k2}
	vpmulhuw	%zmm10, %zmm15, %zmm16
	vpcmpuw	$6, %zmm11, %zmm15, %k2
	vmovdqa64	%zmm6, -128(%rbx)
	vpsrlq	$29, -512(%rdx), %zmm6
	vpsrlw	$1, %zmm16, %zmm5{%k2}
	vmovdqa64	%zmm5, -64(%rbx)
	vxorps	%xmm5, %xmm5, %xmm5
	vpmullq	-512(%rdx), %zmm0, %zmm5
	vpxorq	%zmm5, %zmm6, %zmm5
	vpsrlq	$29, -448(%rdx), %zmm6
	vmovdqa64	%zmm5, -512(%rdx)
	vxorps	%xmm5, %xmm5, %xmm5
	vpmullq	-448(%rdx), %zmm0, %zmm5
	vpxorq	%zmm5, %zmm6, %zmm5
	vpsrlq	$29, -384(%rdx), %zmm6
	vmovdqa64	%zmm5, -448(%rdx)
	vxorps	%xmm5, %xmm5, %xmm5
	vpmullq	-384(%rdx), %zmm0, %zmm5
	vpxorq	%zmm5, %zmm6, %zmm5
	vpsrlq	$29, -320(%rdx), %zmm6
	vmovdqa64	%zmm5, -384(%rdx)
	vxorps	%xmm5, %xmm5, %xmm5
	vpmullq	-320(%rdx), %zmm0, %zmm5
	vpxorq	%zmm5, %zmm6, %zmm5
	vpsrlq	$29, -256(%rdx), %zmm6
	vmovdqa64	%zmm5, -320(%rdx)
	vxorps	%xmm5, %xmm5, %xmm5
	vpmullq	-256(%rdx), %zmm0, %zmm5
	vpxorq	%zmm5, %zmm6, %zmm5
	vpsrlq	$29, -192(%rdx), %zmm6
	vmovdqa64	%zmm5, -256(%rdx)
	vxorps	%xmm5, %xmm5, %xmm5
	vpmullq	-192(%rdx), %zmm0, %zmm5
	vpxorq	%zmm5, %zmm6, %zmm5
	vpsrlq	$29, -128(%rdx), %zmm6
	vmovdqa64	%zmm5, -192(%rdx)
	vxorps	%xmm5, %xmm5, %xmm5
	vpmullq	-128(%rdx), %zmm0, %zmm5
	vpxorq	%zmm5, %zmm6, %zmm5
	vpsrlq	$29, -64(%rdx), %zmm6
	vmovdqa64	%zmm5, -128(%rdx)
	vxorps	%xmm5, %xmm5, %xmm5
	vpmullq	-64(%rdx), %zmm0, %zmm5
	vpxorq	%zmm5, %zmm6, %zmm5
	vmovdqa64	%zmm5, -64(%rdx)
	vmovaps	%zmm4, -256(%r15)
	vmovaps	%zmm3, -192(%r15)
	vmovaps	%zmm2, -128(%r15)
	vmovaps	%zmm1, -64(%r15)
	cmpq	$192, %r11
	jne	.L7
	movslq	768+at(%rip), %rax
	movl	768+a(%rip), %r11d
	movq	24(%rsp), %rsi
	movl	(%rcx,%rax,4), %edx
	movl	%r11d, %eax
	sarl	$2, %eax
	testl	%edx, %edx
	jle	.L9
	leal	(%rdx,%rdx,2), %eax
.L9:
	movzbl	192+bytes(%rip), %edx
	movl	%eax, 768+b(%rip)
	movl	%edx, %eax
	leal	-100(%rdx), %ebx
	xorl	$90, %eax
	cmpb	$101, %dl
	movzwl	384+words(%rip), %edx
	cmovnb	%ebx, %eax
	movb	%al, 192+other(%rip)
	imull	$7, %edx, %eax
	cmpw	$9000, %dx
	ja	.L113
.L13:
	vxorps	%xmm2, %xmm2, %xmm2
	movw	%ax, 384+words(%rip)
	movq	1536+longs(%rip), %rax
	movabsq	$-7046029254386353131, %rbx
	vcvtsi2ssl	%r11d, %xmm2, %xmm0
	movl	772+a(%rip), %r11d
	movq	%rax, %rdx
	imulq	%rbx, %rax
	shrq	$29, %rdx
	vmovaps	%xmm0, %xmm1
	vmovss	.LC11(%rip), %xmm0
	xorq	%rdx, %rax
	movq	%rax, 1536+longs(%rip)
	movslq	772+at(%rip), %rax
	vmulss	%xmm0, %xmm1, %xmm1
	movl	(%rcx,%rax,4), %edx
	movl	%r11d, %eax
	sarl	$2, %eax
	vmovss	%xmm1, 768+f(%rip)
	testl	%edx, %edx
	jle	.L15
	leal	(%rdx,%rdx,2), %eax
.L15:
	movzbl	193+bytes(%rip), %edx
	movl	%eax, 772+b(%rip)
	movl	%edx, %eax
	leal	-100(%rdx), %ebx
	xorl	$90, %eax
	cmpb	$101, %dl
	movzwl	386+words(%rip), %edx
	cmovnb	%ebx, %eax
	movb	%al, 193+other(%rip)
	imull	$7, %edx, %eax
	cmpw	$9000, %dx
	ja	.L114
.L19:
	movq	1544+longs(%rip), %rdx
	vcvtsi2ssl	%r11d, %xmm2, %xmm1
	movl	776+a(%rip), %r11d
	movw	%ax, 386+words(%rip)
	movabsq	$-7046029254386353131, %rax
	imulq	%rdx, %rax
	shrq	$29, %rdx
	vmulss	%xmm0, %xmm1, %xmm1
	xorq	%rdx, %rax
	movq	%rax, 1544+longs(%rip)
	movslq	776+at(%rip), %rax
	movl	(%rcx,%rax,4), %edx
	movl	%r11d, %eax
	vmovss	%xmm1, 772+f(%rip)
	sarl	$2, %eax
	testl	%edx, %edx
	jle	.L21
	leal	(%rdx,%rdx,2), %eax
.L21:
	movzbl	194+bytes(%rip), %edx
	movl	%eax, 776+b(%rip)
	movl	%edx, %eax
	leal	-100(%rdx), %ebx
	xorl	$90, %eax
	cmpb	$101, %dl
	movzwl	388+words(%rip), %edx
	cmovnb	%ebx, %eax
	movb	%al, 194+other(%rip)
	imull	$7, %edx, %eax
	cmpw	$9000, %dx
	ja	.L115
.L25:
	movq	1552+longs(%rip), %rdx
	vcvtsi2ssl	%r11d, %xmm2, %xmm1
	movl	780+a(%rip), %r11d
	movw	%ax, 388+words(%rip)
	movabsq	$-7046029254386353131, %rax
	imulq	%rdx, %rax
	shrq	$29, %rdx
	vmulss	%xmm0, %xmm1, %xmm1
	xorq	%rdx, %rax
	movq	%rax, 1552+longs(%rip)
	movslq	780+at(%rip), %rax
	movl	(%rcx,%rax,4), %edx
	movl	%r11d, %eax
	vmovss	%xmm1, 776+f(%rip)
	sarl	$2, %eax
	testl	%edx, %edx
	jle	.L27
	leal	(%rdx,%rdx,2), %eax
.L27:
	movzbl	195+bytes(%rip), %edx
	movl	%eax, 780+b(%rip)
	movl	%edx, %eax
	leal	-100(%rdx), %ebx
	xorl	$90, %eax
	cmpb	$101, %dl
	movzwl	390+words(%rip), %edx
	cmovnb	%ebx, %eax
	movb	%al, 195+other(%rip)
	imull	$7, %edx, %eax
	cmpw	$9000, %dx
	ja	.L116
.L31:
	movq	1560+longs(%rip), %rdx
	vcvtsi2ssl	%r11d, %xmm2, %xmm1
	movl	784+a(%rip), %r11d
	movw	%ax, 390+words(%rip)
	movabsq	$-7046029254386353131, %rax
	imulq	%rdx, %rax
	shrq	$29, %rdx
	vmulss	%xmm0, %xmm1, %xmm1
	xorq	%rdx, %rax
	movq	%rax, 1560+longs(%rip)
	movslq	784+at(%rip), %rax
	movl	(%rcx,%rax,4), %edx
	movl	%r11d, %eax
	vmovss	%xmm1, 780+f(%rip)
	sarl	$2, %eax
	testl	%edx, %edx
	jle	.L33
	leal	(%rdx,%rdx,2), %eax
.L33:
	movzbl	196+bytes(%rip), %edx
	movl	%eax, 784+b(%rip)
	movl	%edx, %eax
	leal	-100(%rdx), %ebx
	xorl	$90, %eax
	cmpb	$101, %dl
	movzwl	392+words(%rip), %edx
	cmovnb	%ebx, %eax
	movb	%al, 196+other(%rip)
	imull	$7, %edx, %eax
	cmpw	$9000, %dx
	ja	.L117
.L37:
	movw	%ax, 392+words(%rip)
	movq	1568+longs(%rip), %rax
	vcvtsi2ssl	%r11d, %xmm2, %xmm1
	movabsq	$-7046029254386353131, %rbx
	movl	788+a(%rip), %r11d
	movq	%rax, %rdx
	imulq	%rbx, %rax
	shrq	$29, %rdx
	vmulss	%xmm0, %xmm1, %xmm1
	xorq	%rdx, %rax
	movq	%rax, 1568+longs(%rip)
	movslq	788+at(%rip), %rax
	movl	(%rcx,%rax,4), %edx
	movl	%r11d, %eax
	vmovss	%xmm1, 784+f(%rip)
	sarl	$2, %eax
	testl	%edx, %edx
	jle	.L39
	leal	(%rdx,%rdx,2), %eax
.L39:
	movzbl	197+bytes(%rip), %edx
	movl	%eax, 788+b(%rip)
	movl	%edx, %eax
	leal	-100(%rdx), %ebx
	xorl	$90, %eax
	cmpb	$101, %dl
	movzwl	394+words(%rip), %edx
	cmovnb	%ebx, %eax
	movb	%al, 197+other(%rip)
	imull	$7, %edx, %eax
	cmpw	$9000, %dx
	ja	.L118
.L43:
	movw	%ax, 394+words(%rip)
	movq	1576+longs(%rip), %rax
	vcvtsi2ssl	%r11d, %xmm2, %xmm1
	movabsq	$-7046029254386353131, %rbx
	movl	792+a(%rip), %r11d
	movq	%rax, %rdx
	imulq	%rbx, %rax
	shrq	$29, %rdx
	vmulss	%xmm0, %xmm1, %xmm1
	xorq	%rdx, %rax
	movq	%rax, 1576+longs(%rip)
	movslq	792+at(%rip), %rax
	movl	(%rcx,%rax,4), %edx
	movl	%r11d, %eax
	vmovss	%xmm1, 788+f(%rip)
	sarl	$2, %eax
	testl	%edx, %edx
	jle	.L45
	leal	(%rdx,%rdx,2), %eax
.L45:
	movzbl	198+bytes(%rip), %edx
	movl	%eax, 792+b(%rip)
	movl	%edx, %eax
	leal	-100(%rdx), %ebx
	xorl	$90, %eax
	cmpb	$101, %dl
	movzwl	396+words(%rip), %edx
	cmovnb	%ebx, %eax
	movb	%al, 198+other(%rip)
	imull	$7, %edx, %eax
	cmpw	$9000, %dx
	jbe	.L49
	movl	%edx, %eax
	movl	$3, %ebx
	xorl	%edx, %edx
	divw	%bx
.L49:
	movq	1584+longs(%rip), %rdx
	movw	%ax, 396+words(%rip)
	movabsq	$-7046029254386353131, %rax
	vcvtsi2ssl	%r11d, %xmm2, %xmm1
	movl	796+a(%rip), %r11d
	imulq	%rdx, %rax
	shrq	$29, %rdx
	movl	%r11d, %ebx
	sarl	$2, %ebx
	vmulss	%xmm0, %xmm1, %xmm1
	xorq	%rdx, %rax
	movq	%rax, 1584+longs(%rip)
	movslq	796+at(%rip), %rax
	movl	(%rcx,%rax,4), %edx
	testl	%edx, %edx
	leal	(%rdx,%rdx,2), %eax
	movzbl	199+bytes(%rip), %edx
	vmovss	%xmm1, 792+f(%rip)
	cmovle	%ebx, %eax
	movl	%edx, %ebx
	xorl	$90, %ebx
	movl	%eax, 796+b(%rip)
	cmpb	$100, %dl
	leal	-100(%rdx), %eax
	cmovbe	%ebx, %eax
	movb	%al, 199+other(%rip)
	movzwl	398+words(%rip), %eax
	cmpw	$9000, %ax
	ja	.L54
	imull	$7, %eax, %eax
.L53:
	vcvtsi2ssl	%r11d, %xmm2, %xmm1
	movw	%ax, 398+words(%rip)
	movq	1592+longs(%rip), %rax
	movabsq	$-7046029254386353131, %rbx
	vmovsd	.LC14(%rip), %xmm5
	vmovw	.LC15(%rip), %xmm4
	leaq	d(%rip), %r11
	vxorps	%xmm3, %xmm3, %xmm3
	movq	%rax, %rdx
	imulq	%rbx, %rax
	vmovss	.LC16(%rip), %xmm7
	vmovss	.LC17(%rip), %xmm6
	shrq	$29, %rdx
	leaq	g(%rip), %rbx
	vmovss	.LC13(%rip), %xmm8
	vmulss	%xmm0, %xmm1, %xmm1
	xorq	%rdx, %rax
	leaq	h(%rip), %rdx
	movq	%rax, 1592+longs(%rip)
	xorl	%eax, %eax
	vmovss	%xmm1, 796+f(%rip)
	jmp	.L52
	.p2align 4,,10
	.p2align 3
.L110:
	vmovaps	%xmm0, %xmm1
	vfmadd132ss	%xmm7, %xmm6, %xmm1
.L112:
	vmovss	%xmm1, (%rbx,%rax,4)
	vcvtusi2sdq	(%rsi,%rax,8), %xmm2, %xmm1
	vcvtss2sh	%xmm0, %xmm0, %xmm0
	vdivsd	%xmm5, %xmm1, %xmm1
	vmovsd	%xmm1, (%r11,%rax,8)
	vcvtsi2shl	(%rcx,%rax,4), %xmm1, %xmm1
	vfmadd132sh	%xmm4, %xmm1, %xmm0
	vmovw	%xmm0, (%rdx,%rax,2)
	incq	%rax
	cmpq	$200, %rax
	je	.L119
.L52:
	vmovss	(%rdi,%rax,4), %xmm0
	vcomiss	%xmm0, %xmm3
	jbe	.L110
	vxorps	%xmm8, %xmm0, %xmm1
	jmp	.L112
.L54:
	movl	$3, %ebx
	xorl	%edx, %edx
	divw	%bx
	jmp	.L53
.L118:
	movl	%edx, %eax
	movl	$3, %ebx
	xorl	%edx, %edx
	divw	%bx
	jmp	.L43
.L117:
	movl	%edx, %eax
	movl	$3, %ebx
	xorl	%edx, %edx
	divw	%bx
	jmp	.L37
.L116:
	movl	%edx, %eax
	movl	$3, %ebx
	xorl	%edx, %edx
	divw	%bx
	jmp	.L31
.L115:
	movl	%edx, %eax
	movl	$3, %ebx
	xorl	%edx, %edx
	divw	%bx
	jmp	.L25
.L114:
	movl	%edx, %eax
	movl	$3, %ebx
	xorl	%edx, %edx
	divw	%bx
	jmp	.L19
.L113:
	movl	%edx, %eax
	movl	$3, %ebx
	xorl	%edx, %edx
	divw	%bx
	jmp	.L13
.L119:
	leaq	800+b(%rip), %rsi
	movabsq	$-3750763034362895579, %r12
	movabsq	$1099511628211, %rcx
	leaq	-800(%rsi), %rdx
	.p2align 4,,10
	.p2align 3
.L64:
	movzbl	(%rdx), %eax
	incq	%rdx
	xorq	%rax, %r12
	imulq	%rcx, %r12
	cmpq	%rdx, %rsi
	jne	.L64
	movb	$10, 55(%rsp)
	movl	$22, %edi
	leaq	32(%rsp), %rbx
	movabsq	$-3689348814741910323, %r11
	.p2align 4,,10
	.p2align 3
.L65:
	movq	%r12, %rax
	mulq	%r11
	movq	%r12, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rcx
	addq	%rcx, %rcx
	subq	%rcx, %rax
	addl	$48, %eax
	movb	%al, (%rbx,%rdi)
	movq	%r12, %rax
	movq	%rdx, %r12
	movq	%rdi, %rdx
	decq	%rdi
	cmpq	$9, %rax
	ja	.L65
	movl	$24, %ecx
	movl	$1, %eax
	movslq	%edx, %rsi
	subl	%edx, %ecx
	addq	%rbx, %rsi
	movq	%rax, %rdi
	movslq	%ecx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	leaq	other(%rip), %rdx
	movabsq	$-3750763034362895579, %r12
	movabsq	$1099511628211, %rcx
	leaq	200(%rdx), %rsi
	.p2align 4,,10
	.p2align 3
.L66:
	movzbl	(%rdx), %eax
	incq	%rdx
	xorq	%rax, %r12
	imulq	%rcx, %r12
	cmpq	%rdx, %rsi
	jne	.L66
	movb	$10, 55(%rsp)
	movl	$22, %edi
	movabsq	$-3689348814741910323, %r11
	.p2align 4,,10
	.p2align 3
.L67:
	movq	%r12, %rax
	mulq	%r11
	movq	%r12, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rcx
	addq	%rcx, %rcx
	subq	%rcx, %rax
	addl	$48, %eax
	movb	%al, (%rbx,%rdi)
	movq	%r12, %rax
	movq	%rdx, %r12
	movq	%rdi, %rdx
	decq	%rdi
	cmpq	$9, %rax
	ja	.L67
	movl	$24, %ecx
	movl	$1, %eax
	movslq	%edx, %rsi
	subl	%edx, %ecx
	addq	%rbx, %rsi
	movq	%rax, %rdi
	movslq	%ecx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	leaq	400+words(%rip), %rcx
	movabsq	$-3750763034362895579, %rdi
	movabsq	$1099511628211, %rdx
	.p2align 4,,10
	.p2align 3
.L68:
	movzbl	(%r10), %eax
	incq	%r10
	xorq	%rax, %rdi
	imulq	%rdx, %rdi
	cmpq	%r10, %rcx
	jne	.L68
	movb	$10, 55(%rsp)
	movl	$22, %r10d
	movabsq	$-3689348814741910323, %r11
	.p2align 4,,10
	.p2align 3
.L69:
	movq	%rdi, %rax
	mulq	%r11
	movq	%rdi, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rcx
	addq	%rcx, %rcx
	subq	%rcx, %rax
	addl	$48, %eax
	movb	%al, (%rbx,%r10)
	movq	%rdi, %rax
	movq	%rdx, %rdi
	movq	%r10, %rdx
	decq	%r10
	cmpq	$9, %rax
	ja	.L69
	movl	$24, %ecx
	movl	$1, %eax
	movslq	%edx, %rsi
	subl	%edx, %ecx
	addq	%rbx, %rsi
	movq	%rax, %rdi
	movslq	%ecx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	leaq	1600+longs(%rip), %rsi
	movabsq	$-3750763034362895579, %rcx
	movabsq	$1099511628211, %rdx
	.p2align 4,,10
	.p2align 3
.L70:
	movzbl	(%r9), %eax
	incq	%r9
	xorq	%rax, %rcx
	imulq	%rdx, %rcx
	cmpq	%r9, %rsi
	jne	.L70
	movb	$10, 55(%rsp)
	movl	$22, %esi
	movabsq	$-3689348814741910323, %r9
	.p2align 4,,10
	.p2align 3
.L71:
	movq	%rcx, %rax
	mulq	%r9
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%rbx,%rsi)
	movq	%rcx, %rax
	movq	%rdx, %rcx
	movq	%rsi, %rdx
	decq	%rsi
	cmpq	$9, %rax
	ja	.L71
	movl	$24, %ecx
	movl	$1, %eax
	movslq	%edx, %rsi
	subl	%edx, %ecx
	addq	%rbx, %rsi
	movq	%rax, %rdi
	movslq	%ecx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	leaq	g(%rip), %rax
	movabsq	$-3750763034362895579, %rcx
	movabsq	$1099511628211, %rsi
	leaq	800(%rax), %rdi
	.p2align 4,,10
	.p2align 3
.L72:
	movzbl	(%rax), %edx
	incq	%rax
	xorq	%rdx, %rcx
	imulq	%rsi, %rcx
	cmpq	%rax, %rdi
	jne	.L72
	movb	$10, 55(%rsp)
	movl	$22, %edi
	movabsq	$-3689348814741910323, %r9
	.p2align 4,,10
	.p2align 3
.L73:
	movq	%rcx, %rax
	mulq	%r9
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rsi
	addq	%rsi, %rsi
	subq	%rsi, %rax
	addl	$48, %eax
	movb	%al, (%rbx,%rdi)
	movq	%rcx, %rax
	movq	%rdx, %rcx
	movq	%rdi, %rdx
	decq	%rdi
	cmpq	$9, %rax
	ja	.L73
	movl	$24, %ecx
	movl	$1, %eax
	movslq	%edx, %rsi
	subl	%edx, %ecx
	addq	%rbx, %rsi
	movq	%rax, %rdi
	movslq	%ecx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	leaq	d(%rip), %rax
	movabsq	$-3750763034362895579, %rcx
	movabsq	$1099511628211, %rsi
	leaq	1600(%rax), %rdi
	.p2align 4,,10
	.p2align 3
.L74:
	movzbl	(%rax), %edx
	incq	%rax
	xorq	%rdx, %rcx
	imulq	%rsi, %rcx
	cmpq	%rax, %rdi
	jne	.L74
	movb	$10, 55(%rsp)
	movl	$22, %edi
	movabsq	$-3689348814741910323, %r9
	.p2align 4,,10
	.p2align 3
.L75:
	movq	%rcx, %rax
	mulq	%r9
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rsi
	addq	%rsi, %rsi
	subq	%rsi, %rax
	addl	$48, %eax
	movb	%al, (%rbx,%rdi)
	movq	%rcx, %rax
	movq	%rdx, %rcx
	movq	%rdi, %rdx
	decq	%rdi
	cmpq	$9, %rax
	ja	.L75
	movl	$24, %ecx
	movl	$1, %eax
	movslq	%edx, %rsi
	subl	%edx, %ecx
	addq	%rbx, %rsi
	movq	%rax, %rdi
	movslq	%ecx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	leaq	h(%rip), %rax
	movabsq	$-3750763034362895579, %rcx
	movabsq	$1099511628211, %rsi
	leaq	400(%rax), %rdi
	.p2align 4,,10
	.p2align 3
.L76:
	movzbl	(%rax), %edx
	incq	%rax
	xorq	%rdx, %rcx
	imulq	%rsi, %rcx
	cmpq	%rax, %rdi
	jne	.L76
	movb	$10, 55(%rsp)
	movl	$22, %edi
	movabsq	$-3689348814741910323, %r9
	.p2align 4,,10
	.p2align 3
.L77:
	movq	%rcx, %rax
	mulq	%r9
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rsi
	addq	%rsi, %rsi
	subq	%rsi, %rax
	addl	$48, %eax
	movb	%al, (%rbx,%rdi)
	movq	%rcx, %rax
	movq	%rdx, %rcx
	movq	%rdi, %rdx
	decq	%rdi
	cmpq	$9, %rax
	ja	.L77
	movl	$24, %ecx
	movl	$1, %eax
	movslq	%edx, %rsi
	subl	%edx, %ecx
	addq	%rbx, %rsi
	movq	%rax, %rdi
	movslq	%ecx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	vzeroupper
	call	below.constprop.0
	movb	$10, 55(%rsp)
	movl	$22, %edi
	movabsq	$-3689348814741910323, %r9
	movslq	%eax, %rsi
	.p2align 4,,10
	.p2align 3
.L78:
	movq	%rsi, %rax
	mulq	%r9
	movq	%rsi, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rcx
	addq	%rcx, %rcx
	subq	%rcx, %rax
	addl	$48, %eax
	movb	%al, (%rbx,%rdi)
	movq	%rsi, %rax
	movq	%rdx, %rsi
	movq	%rdi, %rdx
	decq	%rdi
	cmpq	$9, %rax
	ja	.L78
	movl	$24, %ecx
	movl	$1, %eax
	movslq	%edx, %rsi
	subl	%edx, %ecx
	addq	%rbx, %rsi
	movq	%rax, %rdi
	movslq	%ecx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	call	keep_even.constprop.0
	movb	$10, 55(%rsp)
	movl	$22, %esi
	movabsq	$-3689348814741910323, %r10
	movslq	%eax, %r9
	movq	%r9, %rdi
	.p2align 4,,10
	.p2align 3
.L79:
	movq	%rdi, %rax
	mulq	%r10
	movq	%rdi, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rcx
	addq	%rcx, %rcx
	subq	%rcx, %rax
	addl	$48, %eax
	movb	%al, (%rbx,%rsi)
	movq	%rdi, %rax
	movq	%rdx, %rdi
	movq	%rsi, %rdx
	decq	%rsi
	cmpq	$9, %rax
	ja	.L79
	movl	$24, %ecx
	movl	$1, %eax
	movslq	%edx, %rsi
	subl	%edx, %ecx
	addq	%rbx, %rsi
	movq	%rax, %rdi
	movslq	%ecx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	salq	$2, %r9
	movabsq	$-3750763034362895579, %rcx
	je	.L80
	leaq	(%r9,%r8), %rdx
	movabsq	$1099511628211, %rsi
	.p2align 4,,10
	.p2align 3
.L81:
	movzbl	(%r8), %eax
	incq	%r8
	xorq	%rax, %rcx
	imulq	%rsi, %rcx
	cmpq	%r8, %rdx
	jne	.L81
.L80:
	movb	$10, 55(%rsp)
	movl	$22, %esi
	movabsq	$-3689348814741910323, %r8
	.p2align 4,,10
	.p2align 3
.L82:
	movq	%rcx, %rax
	mulq	%r8
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%rbx,%rsi)
	movq	%rcx, %rax
	movq	%rdx, %rcx
	movq	%rsi, %rdx
	decq	%rsi
	cmpq	$9, %rax
	ja	.L82
	movl	$24, %ecx
	movl	$1, %eax
	movslq	%edx, %rsi
	subl	%edx, %ecx
	addq	%rbx, %rsi
	movq	%rax, %rdi
	movslq	%ecx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	call	dot.constprop.0
	movb	$10, 55(%rsp)
	movl	$22, %ecx
	movabsq	$-3689348814741910323, %r8
	vaddss	.LC18(%rip), %xmm0, %xmm0
	vcvttss2usi	%xmm0, %rsi
	.p2align 4,,10
	.p2align 3
.L83:
	movq	%rsi, %rax
	mulq	%r8
	movq	%rsi, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%rbx,%rcx)
	movq	%rsi, %rax
	movq	%rdx, %rsi
	movq	%rcx, %rdx
	decq	%rcx
	cmpq	$9, %rax
	ja	.L83
	movslq	%edx, %rcx
	movl	$1, %eax
	leaq	(%rbx,%rcx), %rsi
	movl	$24, %ecx
	movq	%rax, %rdi
	subl	%edx, %ecx
	movslq	%ecx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	56(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L120
	leaq	-40(%rbp), %rsp
	xorl	%eax, %eax
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	ret
.L120:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE6440:
	.size	main, .-main
	.local	h
	.comm	h,400,32
	.local	d
	.comm	d,1600,32
	.local	g
	.comm	g,800,32
	.local	f
	.comm	f,800,64
	.local	longs
	.comm	longs,1600,64
	.local	words
	.comm	words,400,64
	.local	other
	.comm	other,200,64
	.local	bytes
	.comm	bytes,200,64
	.local	at
	.comm	at,800,64
	.local	b
	.comm	b,800,64
	.local	a
	.comm	a,800,64
	.data
	.align 4
	.type	seed, @object
	.size	seed, 4
seed:
	.long	9
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC11:
	.long	1040187392
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC13:
	.long	-2147483648
	.long	0
	.long	0
	.long	0
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC14:
	.long	0
	.long	1074266112
	.set	.LC15,.LC11+2
	.section	.rodata.cst4
	.align 4
.LC16:
	.long	1056964608
	.align 4
.LC17:
	.long	1065353216
	.align 4
.LC18:
	.long	1203982336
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
