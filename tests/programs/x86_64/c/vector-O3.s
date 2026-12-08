# exit: 3
	.file	"vector.c"
	.text
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB5:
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
	subq	$96, %rsp
	.cfi_escape 0x10,0x3,0x2,0x76,0x50
	movq	%fs:40, %rax
	movq	%rax, -56(%rbp)
	movl	seed(%rip), %eax
	imull	$1103515245, %eax, %ebx
	addl	$12345, %ebx
	imull	$1103515245, %ebx, %edi
	addl	$12345, %edi
	imull	$1103515245, %edi, %r12d
	addl	$12345, %r12d
	imull	$1103515245, %r12d, %ecx
	addl	$12345, %ecx
	imull	$1103515245, %ecx, %r13d
	vmovd	%ecx, %xmm4
	addl	$12345, %r13d
	imull	$1103515245, %r13d, %r8d
	vpinsrd	$1, %r13d, %xmm4, %xmm1
	vmovd	%eax, %xmm4
	movl	$1103515245, %eax
	addl	$12345, %r8d
	imull	$1103515245, %r8d, %r14d
	vmovd	%r8d, %xmm7
	addl	$12345, %r14d
	imull	$1103515245, %r14d, %edx
	vpinsrd	$1, %r14d, %xmm7, %xmm0
	vmovd	%edi, %xmm7
	vpunpcklqdq	%xmm0, %xmm1, %xmm1
	vpinsrd	$1, %r12d, %xmm7, %xmm2
	vpinsrd	$1, %ebx, %xmm4, %xmm0
	vpunpcklqdq	%xmm2, %xmm0, %xmm0
	vmovd	%eax, %xmm4
	movl	$12345, %eax
	leal	12345(%rdx), %esi
	vinserti128	$0x1, %xmm1, %ymm0, %ymm0
	vpbroadcastd	%xmm4, %ymm4
	imull	$1103515245, %esi, %r9d
	movl	%esi, -88(%rbp)
	vpmulld	%ymm4, %ymm0, %ymm0
	vmovd	%eax, %xmm3
	vpbroadcastd	%xmm3, %ymm3
	movl	$680390859, %eax
	addl	$12345, %r9d
	imull	$1103515245, %r9d, %edx
	vpaddd	%ymm3, %ymm0, %ymm0
	vpsrld	$16, %ymm0, %ymm0
	addl	$12345, %edx
	imull	$1103515245, %edx, %r10d
	movl	%edx, -96(%rbp)
	vmovd	-96(%rbp), %xmm6
	addl	$12345, %r10d
	imull	$1103515245, %r10d, %edx
	vpinsrd	$1, %r10d, %xmm6, %xmm5
	addl	$12345, %edx
	imull	$1103515245, %edx, %r11d
	addl	$12345, %r11d
	imull	$1103515245, %r11d, %esi
	addl	$12345, %esi
	imull	$1103515245, %esi, %r15d
	vmovd	%esi, %xmm7
	addl	$12345, %r15d
	vpinsrd	$1, %r15d, %xmm7, %xmm2
	vmovd	%edx, %xmm7
	vpinsrd	$1, %r11d, %xmm7, %xmm1
	vmovd	-88(%rbp), %xmm7
	vpunpcklqdq	%xmm2, %xmm1, %xmm1
	vpinsrd	$1, %r9d, %xmm7, %xmm2
	vpunpcklqdq	%xmm5, %xmm2, %xmm2
	vinserti128	$0x1, %xmm1, %ymm2, %ymm2
	vpmulld	%ymm4, %ymm2, %ymm2
	vpsrlq	$32, %ymm0, %ymm4
	vpaddd	%ymm3, %ymm2, %ymm2
	vmovd	%eax, %xmm3
	movl	$101, %eax
	vpbroadcastd	%xmm3, %ymm3
	vpsrld	$16, %ymm2, %ymm2
	vmovd	%eax, %xmm5
	movl	$-50, %eax
	vpmuldq	%ymm3, %ymm0, %ymm1
	vpmuldq	%ymm3, %ymm4, %ymm4
	vpbroadcastd	%xmm5, %ymm5
	vpsrlq	$32, %ymm2, %ymm6
	vpshufd	$245, %ymm1, %ymm1
	vpblendd	$170, %ymm4, %ymm1, %ymm1
	vmovd	%eax, %xmm4
	vpsrad	$4, %ymm1, %ymm1
	vpbroadcastd	%xmm4, %ymm4
	vpmulld	%ymm5, %ymm1, %ymm1
	vpsubd	%ymm1, %ymm0, %ymm0
	vpmuldq	%ymm3, %ymm2, %ymm1
	vpmuldq	%ymm3, %ymm6, %ymm3
	vpaddd	%ymm4, %ymm0, %ymm0
	vcvtdq2ps	%ymm0, %ymm11
	vmovdqa	%ymm0, k(%rip)
	vpshufd	$245, %ymm1, %ymm1
	vpblendd	$170, %ymm3, %ymm1, %ymm1
	vcvtdq2pd	%xmm0, %ymm3
	vextracti128	$0x1, %ymm0, %xmm0
	vpsrad	$4, %ymm1, %ymm1
	vcvtdq2pd	%xmm0, %ymm0
	vpmulld	%ymm5, %ymm1, %ymm1
	vmovapd	%xmm3, %xmm5
	vpsubd	%ymm1, %ymm2, %ymm2
	vbroadcastss	.LC7(%rip), %ymm1
	vpaddd	%ymm4, %ymm2, %ymm2
	vmovsd	%xmm3, %xmm3, %xmm4
	vdivps	%ymm1, %ymm11, %ymm11
	vcvtdq2ps	%ymm2, %ymm7
	vmovdqa	%ymm2, 32+k(%rip)
	vcvtdq2pd	%xmm2, %ymm12
	vextracti128	$0x1, %ymm2, %xmm2
	vcvtdq2pd	%xmm2, %ymm2
	vdivps	%ymm1, %ymm7, %ymm7
	vcvtps2pd	%xmm11, %ymm1
	vcomisd	%xmm3, %xmm1
	vmovaps	%ymm11, f(%rip)
	vmovapd	%xmm1, %xmm6
	vextractf128	$0x1, %ymm11, %xmm11
	vcvtps2pd	%xmm11, %ymm11
	vmovaps	%ymm7, 32+f(%rip)
	vcvtps2pd	%xmm7, %ymm14
	vextractf128	$0x1, %ymm7, %xmm7
	vmovapd	%ymm3, a(%rip)
	vcvtps2pd	%xmm7, %ymm7
	vmovapd	%ymm0, 32+a(%rip)
	vmovapd	%ymm1, b(%rip)
	vmovapd	%ymm11, 32+b(%rip)
	vmovapd	%ymm12, 64+a(%rip)
	vmovapd	%ymm2, 96+a(%rip)
	vmovapd	%ymm14, 64+b(%rip)
	vmovapd	%ymm7, 96+b(%rip)
	ja	.L2
	vmovsd	.LC8(%rip), %xmm10
	vdivsd	%xmm10, %xmm1, %xmm9
	vmovq	%xmm9, %rax
.L3:
	vmovq	%rax, %xmm9
	vunpckhpd	%xmm5, %xmm5, %xmm5
	vunpckhpd	%xmm6, %xmm6, %xmm6
	movq	%rax, c(%rip)
	vaddsd	%xmm9, %xmm4, %xmm4
	vcomisd	%xmm5, %xmm6
	vcvtsd2ss	%xmm4, %xmm4, %xmm4
	vmovss	%xmm4, g(%rip)
	ja	.L4
	vmovsd	.LC8(%rip), %xmm10
	vdivsd	%xmm10, %xmm6, %xmm6
	vmovq	%xmm6, %r9
.L5:
	vmovq	%r9, %xmm6
	vextractf128	$0x1, %ymm3, %xmm3
	vextractf128	$0x1, %ymm1, %xmm1
	movq	%r9, 8+c(%rip)
	vaddsd	%xmm5, %xmm6, %xmm5
	vcomisd	%xmm3, %xmm1
	vmovsd	%xmm3, %xmm3, %xmm6
	vcvtsd2ss	%xmm5, %xmm5, %xmm5
	vmovss	%xmm5, 4+g(%rip)
	ja	.L6
	vmovsd	.LC8(%rip), %xmm10
	vdivsd	%xmm10, %xmm1, %xmm9
	vmovq	%xmm9, %r10
.L7:
	vmovq	%r10, %xmm9
	vunpckhpd	%xmm3, %xmm3, %xmm3
	vunpckhpd	%xmm1, %xmm1, %xmm1
	movq	%r10, 16+c(%rip)
	vaddsd	%xmm6, %xmm9, %xmm6
	vcomisd	%xmm3, %xmm1
	vcvtsd2ss	%xmm6, %xmm6, %xmm6
	vmovd	%xmm6, %ecx
	vmovss	%xmm6, 8+g(%rip)
	ja	.L8
	vmovsd	.LC8(%rip), %xmm10
	vdivsd	%xmm10, %xmm1, %xmm6
	vmovq	%xmm6, %r11
.L9:
	vmovq	%r11, %xmm6
	vcomisd	%xmm0, %xmm11
	movq	%r11, 24+c(%rip)
	vmovsd	%xmm0, %xmm0, %xmm9
	vaddsd	%xmm3, %xmm6, %xmm3
	vmovapd	%xmm11, %xmm1
	vmovapd	%xmm0, %xmm6
	vcvtsd2ss	%xmm3, %xmm3, %xmm3
	vmovss	%xmm3, 12+g(%rip)
	ja	.L10
	vmovsd	.LC8(%rip), %xmm10
	vdivsd	%xmm10, %xmm11, %xmm8
	vmovq	%xmm8, %rbx
.L11:
	vmovq	%rbx, %xmm13
	vunpckhpd	%xmm6, %xmm6, %xmm6
	vunpckhpd	%xmm1, %xmm1, %xmm1
	movq	%rbx, 32+c(%rip)
	vaddsd	%xmm9, %xmm13, %xmm9
	vcomisd	%xmm6, %xmm1
	vcvtsd2ss	%xmm9, %xmm9, %xmm9
	vmovss	%xmm9, 16+g(%rip)
	ja	.L12
	vmovsd	.LC8(%rip), %xmm10
	vdivsd	%xmm10, %xmm1, %xmm1
	vmovq	%xmm1, %r12
.L13:
	vextractf128	$0x1, %ymm0, %xmm0
	vmovq	%r12, %xmm1
	vextractf128	$0x1, %ymm11, %xmm11
	movq	%r12, 40+c(%rip)
	vaddsd	%xmm6, %xmm1, %xmm6
	vcomisd	%xmm0, %xmm11
	vmovsd	%xmm0, %xmm0, %xmm8
	vcvtsd2ss	%xmm6, %xmm6, %xmm6
	vmovss	%xmm6, 20+g(%rip)
	ja	.L14
	vmovsd	.LC8(%rip), %xmm10
	vdivsd	%xmm10, %xmm11, %xmm1
	vmovsd	%xmm1, -88(%rbp)
.L15:
	vunpckhpd	%xmm0, %xmm0, %xmm0
	vunpckhpd	%xmm11, %xmm11, %xmm11
	vaddsd	%xmm1, %xmm8, %xmm8
	vmovsd	%xmm1, 48+c(%rip)
	vcomisd	%xmm0, %xmm11
	vcvtsd2ss	%xmm8, %xmm8, %xmm8
	vmovss	%xmm8, 24+g(%rip)
	ja	.L16
	vmovsd	.LC8(%rip), %xmm10
	vdivsd	%xmm10, %xmm11, %xmm1
	vmovsd	%xmm1, -96(%rbp)
.L17:
	vaddsd	%xmm1, %xmm0, %xmm0
	vcomisd	%xmm12, %xmm14
	vmovsd	%xmm1, 56+c(%rip)
	vmovapd	%xmm12, %xmm11
	vmovapd	%xmm14, %xmm13
	vcvtsd2ss	%xmm0, %xmm0, %xmm1
	vmovsd	%xmm12, %xmm12, %xmm0
	vmovss	%xmm1, 28+g(%rip)
	ja	.L18
	vmovsd	.LC8(%rip), %xmm10
	vdivsd	%xmm10, %xmm14, %xmm15
	vmovq	%xmm15, %r13
.L19:
	vmovq	%r13, %xmm15
	vunpckhpd	%xmm11, %xmm11, %xmm11
	vunpckhpd	%xmm13, %xmm13, %xmm13
	movq	%r13, 64+c(%rip)
	vaddsd	%xmm15, %xmm0, %xmm0
	vcomisd	%xmm11, %xmm13
	vcvtsd2ss	%xmm0, %xmm0, %xmm0
	vmovss	%xmm0, 32+g(%rip)
	ja	.L20
	vmovsd	.LC8(%rip), %xmm10
	vdivsd	%xmm10, %xmm13, %xmm13
	vmovq	%xmm13, %r14
.L21:
	vmovq	%r14, %xmm13
	vextractf128	$0x1, %ymm12, %xmm12
	vextractf128	$0x1, %ymm14, %xmm14
	movq	%r14, 72+c(%rip)
	vaddsd	%xmm13, %xmm11, %xmm11
	vcomisd	%xmm12, %xmm14
	vmovsd	%xmm12, %xmm12, %xmm13
	vcvtsd2ss	%xmm11, %xmm11, %xmm11
	vmovss	%xmm11, 36+g(%rip)
	ja	.L22
	vmovsd	.LC8(%rip), %xmm10
	vdivsd	%xmm10, %xmm14, %xmm15
	vmovq	%xmm15, %r15
.L23:
	vmovq	%r15, %xmm15
	vunpckhpd	%xmm12, %xmm12, %xmm12
	vunpckhpd	%xmm14, %xmm14, %xmm14
	movq	%r15, 80+c(%rip)
	vaddsd	%xmm15, %xmm13, %xmm13
	vcomisd	%xmm12, %xmm14
	vcvtsd2ss	%xmm13, %xmm13, %xmm13
	vmovss	%xmm13, 40+g(%rip)
	ja	.L24
	vmovsd	.LC8(%rip), %xmm10
	vdivsd	%xmm10, %xmm14, %xmm14
	vmovq	%xmm14, %rdi
.L25:
	vmovq	%rdi, %xmm14
	vcomisd	%xmm2, %xmm7
	vmovapd	%xmm2, -112(%rbp)
	vaddsd	%xmm14, %xmm12, %xmm12
	movq	%rdi, 88+c(%rip)
	vmovapd	%xmm7, %xmm14
	vcvtsd2ss	%xmm12, %xmm12, %xmm15
	vmovss	%xmm15, -120(%rbp)
	vmovss	%xmm15, 44+g(%rip)
	vmovsd	%xmm2, %xmm2, %xmm15
	ja	.L26
	vmovsd	.LC8(%rip), %xmm10
	vdivsd	%xmm10, %xmm7, %xmm10
	vmovq	%xmm10, %r8
.L27:
	vmovsd	-104(%rbp), %xmm12
	vmovq	%r8, %xmm10
	vunpckhpd	%xmm14, %xmm14, %xmm14
	movq	%r8, 96+c(%rip)
	vaddsd	%xmm10, %xmm15, %xmm15
	vcomisd	%xmm12, %xmm14
	vcvtsd2ss	%xmm15, %xmm15, %xmm15
	vmovss	%xmm15, -124(%rbp)
	vmovss	%xmm15, 48+g(%rip)
	ja	.L28
	vmovsd	.LC8(%rip), %xmm10
	vdivsd	%xmm10, %xmm14, %xmm14
	vmovsd	%xmm14, -112(%rbp)
.L29:
	vaddsd	%xmm14, %xmm12, %xmm12
	vextractf128	$0x1, %ymm2, %xmm2
	vmovsd	%xmm14, 104+c(%rip)
	vextractf128	$0x1, %ymm7, %xmm14
	vcomisd	%xmm2, %xmm14
	vcvtsd2ss	%xmm12, %xmm12, %xmm15
	vmovsd	%xmm2, %xmm2, %xmm12
	vmovss	%xmm15, 52+g(%rip)
	ja	.L30
	vmovsd	.LC8(%rip), %xmm10
	vdivsd	%xmm10, %xmm14, %xmm7
.L31:
	vunpckhpd	%xmm2, %xmm2, %xmm2
	vunpckhpd	%xmm14, %xmm14, %xmm14
	vaddsd	%xmm7, %xmm12, %xmm12
	vmovsd	%xmm7, 112+c(%rip)
	vcomisd	%xmm2, %xmm14
	vcvtsd2ss	%xmm12, %xmm12, %xmm12
	vmovss	%xmm12, 56+g(%rip)
	jbe	.L52
	vmovsd	.LC9(%rip), %xmm10
	vmulsd	%xmm10, %xmm2, %xmm10
.L34:
	vcvtss2sd	%xmm4, %xmm4, %xmm4
	vmovq	%xmm4, %rdx
	vcvtss2sd	%xmm5, %xmm5, %xmm5
	vmovd	%ecx, %xmm4
	vcvtss2sd	%xmm4, %xmm4, %xmm4
	vmovq	%xmm4, %rcx
	vcvtss2sd	%xmm3, %xmm3, %xmm4
	vcvtss2sd	%xmm9, %xmm9, %xmm9
	vcvtss2sd	%xmm6, %xmm6, %xmm6
	vcvtss2sd	%xmm8, %xmm8, %xmm8
	vcvtss2sd	%xmm1, %xmm1, %xmm1
	vcvtss2sd	%xmm0, %xmm0, %xmm0
	vcvtss2sd	%xmm11, %xmm11, %xmm11
	vcvtss2sd	%xmm13, %xmm13, %xmm13
	vcvtss2sd	%xmm15, %xmm15, %xmm15
	vcvtss2sd	%xmm12, %xmm12, %xmm12
	movabsq	$-3750763034362895579, %rsi
	vaddsd	%xmm2, %xmm10, %xmm2
	movb	$10, -57(%rbp)
	xorq	%rax, %rsi
	vmovsd	%xmm10, 120+c(%rip)
	movabsq	$1099511628211, %rax
	imulq	%rax, %rsi
	vcvtsd2ss	%xmm2, %xmm2, %xmm2
	vmovss	%xmm2, 60+g(%rip)
	vcvtss2sd	%xmm2, %xmm2, %xmm2
	xorq	%rsi, %rdx
	vmovq	%xmm5, %rsi
	imulq	%rax, %rdx
	xorq	%r9, %rdx
	movabsq	$-3689348814741910323, %r9
	imulq	%rax, %rdx
	xorq	%rsi, %rdx
	vmovq	%xmm13, %rsi
	imulq	%rax, %rdx
	xorq	%r10, %rdx
	leaq	-80(%rbp), %r10
	imulq	%rax, %rdx
	xorq	%rdx, %rcx
	vmovq	%xmm4, %rdx
	imulq	%rax, %rcx
	xorq	%r11, %rcx
	imulq	%rax, %rcx
	xorq	%rcx, %rdx
	vmovq	%xmm9, %rcx
	imulq	%rax, %rdx
	xorq	%rbx, %rdx
	imulq	%rax, %rdx
	xorq	%rcx, %rdx
	vmovq	%xmm6, %rcx
	vcvtss2sd	-120(%rbp), %xmm6, %xmm6
	imulq	%rax, %rdx
	xorq	%r12, %rdx
	imulq	%rax, %rdx
	xorq	%rcx, %rdx
	movq	-88(%rbp), %rcx
	imulq	%rax, %rdx
	xorq	%rcx, %rdx
	vmovq	%xmm8, %rcx
	imulq	%rax, %rdx
	xorq	%rcx, %rdx
	movq	-96(%rbp), %rcx
	imulq	%rax, %rdx
	xorq	%rcx, %rdx
	vmovq	%xmm1, %rcx
	imulq	%rax, %rdx
	xorq	%rcx, %rdx
	vmovq	%xmm0, %rcx
	imulq	%rax, %rdx
	xorq	%r13, %rdx
	imulq	%rax, %rdx
	xorq	%rcx, %rdx
	vmovq	%xmm11, %rcx
	imulq	%rax, %rdx
	xorq	%r14, %rdx
	imulq	%rax, %rdx
	xorq	%rdx, %rcx
	imulq	%rax, %rcx
	xorq	%r15, %rcx
	imulq	%rax, %rcx
	xorq	%rsi, %rcx
	imulq	%rax, %rcx
	xorq	%rdi, %rcx
	vmovq	%xmm6, %rdi
	vcvtss2sd	-124(%rbp), %xmm6, %xmm6
	imulq	%rax, %rcx
	xorq	%rdi, %rcx
	movq	-112(%rbp), %rdi
	imulq	%rax, %rcx
	xorq	%r8, %rcx
	vmovq	%xmm6, %r8
	imulq	%rax, %rcx
	xorq	%r8, %rcx
	imulq	%rax, %rcx
	xorq	%rdi, %rcx
	vmovq	%xmm15, %rdi
	imulq	%rax, %rcx
	xorq	%rdi, %rcx
	vmovq	%xmm7, %rdi
	imulq	%rax, %rcx
	xorq	%rdi, %rcx
	vmovq	%xmm12, %rdi
	imulq	%rax, %rcx
	xorq	%rdi, %rcx
	vmovq	%xmm10, %rdi
	imulq	%rax, %rcx
	xorq	%rdi, %rcx
	vmovq	%xmm2, %rdi
	imulq	%rax, %rcx
	xorq	%rdi, %rcx
	movl	$22, %edi
	imulq	%rax, %rcx
	.p2align 4,,10
	.p2align 3
.L35:
	movq	%rcx, %rax
	movq	%rdi, %r8
	mulq	%r9
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rsi
	addq	%rsi, %rsi
	subq	%rsi, %rax
	addl	$48, %eax
	movb	%al, (%r10,%rdi)
	movq	%rcx, %rax
	subq	$1, %rdi
	movq	%rdx, %rcx
	cmpq	$9, %rax
	ja	.L35
	movl	$24, %edx
	movl	$1, %eax
	movslq	%r8d, %rsi
	subl	%r8d, %edx
	addq	%r10, %rsi
	movq	%rax, %rdi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	leaq	modes.0(%rip), %rax
	movq	%r10, -96(%rbp)
	movq	%rax, -112(%rbp)
	vzeroupper
.L39:
	movq	-112(%rbp), %rax
	movl	(%rax), %ebx
	movl	%ebx, %edi
	call	fesetround@PLT
	testl	%eax, %eax
	jne	.L44
	call	fegetround@PLT
	cmpl	%eax, %ebx
	jne	.L44
	leaq	b(%rip), %rax
	xorl	%r14d, %r14d
	movabsq	$1099511628211, %r15
	movq	%rax, -120(%rbp)
	leaq	128(%rax), %r12
	movq	%rax, %r13
	.p2align 4,,10
	.p2align 3
.L37:
	vmovsd	0(%r13), %xmm1
	vmulsd	.LC10(%rip), %xmm1, %xmm0
	addq	$8, %r13
	vroundsd	$4, %xmm1, %xmm1, %xmm5
	vmovq	%xmm5, %rbx
	vmovsd	%xmm1, -88(%rbp)
	xorq	%r14, %rbx
	imulq	%r15, %rbx
	call	lrint@PLT
	vmovsd	-88(%rbp), %xmm1
	vdivsd	.LC11(%rip), %xmm1, %xmm0
	vaddsd	.LC9(%rip), %xmm0, %xmm0
	vdivsd	.LC8(%rip), %xmm1, %xmm1
	vcvtsd2ss	%xmm1, %xmm1, %xmm1
	vcvtss2sd	%xmm1, %xmm1, %xmm1
	vmovq	%xmm0, %rsi
	xorq	%rsi, %rbx
	imulq	%r15, %rbx
	xorq	%rax, %rbx
	vmovq	%xmm1, %rax
	imulq	%r15, %rbx
	xorq	%rax, %rbx
	imulq	%r15, %rbx
	movq	%rbx, %r14
	cmpq	%r13, %r12
	jne	.L37
	movb	$10, -57(%rbp)
	movl	$22, %ecx
	movabsq	$-3689348814741910323, %r8
	.p2align 4,,10
	.p2align 3
.L38:
	movq	%r14, %rax
	movq	-96(%rbp), %rsi
	movq	%rcx, %r9
	mulq	%r8
	movq	%r14, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%rsi,%rcx)
	movq	%r14, %rax
	subq	$1, %rcx
	movq	%rdx, %r14
	cmpq	$9, %rax
	ja	.L38
	movl	$24, %edx
	movq	%rsi, %rdi
	movl	$1, %eax
	movslq	%r9d, %rsi
	subl	%r9d, %edx
	addq	%rdi, %rsi
	movq	%rax, %rdi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	addq	$4, -112(%rbp)
	movq	-112(%rbp), %rax
	leaq	16+modes.0(%rip), %rdi
	cmpq	%rax, %rdi
	jne	.L39
	movq	-96(%rbp), %r10
	xorl	%edi, %edi
	movq	-120(%rbp), %r14
	movq	%r10, -88(%rbp)
	call	fesetround@PLT
	movq	-88(%rbp), %r10
	vxorpd	%xmm2, %xmm2, %xmm2
	.p2align 4,,10
	.p2align 3
.L40:
	vroundsd	$9, (%r14), %xmm0, %xmm0
	vroundsd	$10, (%r14), %xmm3, %xmm3
	vaddsd	%xmm3, %xmm0, %xmm0
	addq	$8, %r14
	vroundsd	$11, -8(%r14), %xmm1, %xmm1
	vaddsd	%xmm1, %xmm0, %xmm0
	vaddsd	%xmm0, %xmm2, %xmm2
	cmpq	%r14, %r12
	jne	.L40
	movb	$10, -57(%rbp)
	vmovq	%xmm2, %rcx
	movl	$22, %esi
	movabsq	$-3689348814741910323, %r8
	.p2align 4,,10
	.p2align 3
.L41:
	movq	%rcx, %rax
	mulq	%r8
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%r10,%rsi)
	movq	%rcx, %rax
	movq	%rdx, %rcx
	movq	%rsi, %rdx
	subq	$1, %rsi
	cmpq	$9, %rax
	ja	.L41
	movslq	%edx, %rcx
	movl	$1, %eax
	leaq	(%r10,%rcx), %rsi
	movl	$24, %ecx
	movq	%rax, %rdi
	subl	%edx, %ecx
	movslq	%ecx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movl	$3, %eax
.L1:
	movq	-56(%rbp), %rdx
	subq	%fs:40, %rdx
	jne	.L55
	addq	$96, %rsp
	popq	%rbx
	popq	%r10
	.cfi_remember_state
	.cfi_def_cfa 10, 0
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	leaq	-8(%r10), %rsp
	.cfi_def_cfa 7, 8
	ret
.L4:
	.cfi_restore_state
	vmovsd	.LC9(%rip), %xmm10
	vmulsd	%xmm10, %xmm5, %xmm6
	vmovq	%xmm6, %r9
	jmp	.L5
.L2:
	vmovsd	.LC9(%rip), %xmm10
	vmulsd	%xmm10, %xmm3, %xmm9
	vmovq	%xmm9, %rax
	jmp	.L3
.L8:
	vmovsd	.LC9(%rip), %xmm10
	vmulsd	%xmm10, %xmm3, %xmm6
	vmovq	%xmm6, %r11
	jmp	.L9
.L6:
	vmovsd	.LC9(%rip), %xmm10
	vmulsd	%xmm10, %xmm3, %xmm9
	vmovq	%xmm9, %r10
	jmp	.L7
.L16:
	vmovsd	.LC9(%rip), %xmm10
	vmulsd	%xmm10, %xmm0, %xmm1
	vmovsd	%xmm1, -96(%rbp)
	jmp	.L17
.L14:
	vmovsd	.LC9(%rip), %xmm10
	vmulsd	%xmm10, %xmm0, %xmm1
	vmovsd	%xmm1, -88(%rbp)
	jmp	.L15
.L12:
	vmovsd	.LC9(%rip), %xmm10
	vmulsd	%xmm10, %xmm6, %xmm1
	vmovq	%xmm1, %r12
	jmp	.L13
.L10:
	vmovsd	.LC9(%rip), %xmm10
	vmulsd	%xmm10, %xmm0, %xmm8
	vmovq	%xmm8, %rbx
	jmp	.L11
.L52:
	vmovsd	.LC8(%rip), %xmm10
	vdivsd	%xmm10, %xmm14, %xmm10
	jmp	.L34
.L30:
	vmovsd	.LC9(%rip), %xmm10
	vmulsd	%xmm10, %xmm2, %xmm7
	jmp	.L31
.L28:
	vmovsd	.LC9(%rip), %xmm10
	vmulsd	%xmm10, %xmm12, %xmm14
	vmovsd	%xmm14, -112(%rbp)
	jmp	.L29
.L26:
	vmovsd	.LC9(%rip), %xmm10
	vmulsd	%xmm10, %xmm2, %xmm12
	vmovq	%xmm12, %r8
	jmp	.L27
.L24:
	vmovsd	.LC9(%rip), %xmm10
	vmulsd	%xmm10, %xmm12, %xmm14
	vmovq	%xmm14, %rdi
	jmp	.L25
.L22:
	vmovsd	.LC9(%rip), %xmm10
	vmulsd	%xmm10, %xmm12, %xmm15
	vmovq	%xmm15, %r15
	jmp	.L23
.L20:
	vmovsd	.LC9(%rip), %xmm10
	vmulsd	%xmm10, %xmm11, %xmm13
	vmovq	%xmm13, %r14
	jmp	.L21
.L18:
	vmovsd	.LC9(%rip), %xmm10
	vmulsd	%xmm10, %xmm12, %xmm15
	vmovq	%xmm15, %r13
	jmp	.L19
.L44:
	movl	$1, %eax
	jmp	.L1
.L55:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE5:
	.size	main, .-main
	.section	.rodata
	.align 16
	.type	modes.0, @object
	.size	modes.0, 16
modes.0:
	.long	0
	.long	1024
	.long	2048
	.long	3072
	.local	k
	.comm	k,64,32
	.local	g
	.comm	g,64,32
	.local	f
	.comm	f,64,32
	.local	c
	.comm	c,128,32
	.local	b
	.comm	b,128,32
	.local	a
	.comm	a,128,32
	.data
	.align 4
	.type	seed, @object
	.size	seed, 4
seed:
	.long	7
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC7:
	.long	1077936128
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC8:
	.long	0
	.long	1075576832
	.align 8
.LC9:
	.long	-1717986918
	.long	1069128089
	.align 8
.LC10:
	.long	0
	.long	1073217536
	.align 8
.LC11:
	.long	0
	.long	1074266112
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
