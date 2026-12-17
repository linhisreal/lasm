# exit: 3
	.file	"fma.c"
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
	.local	xs
	.comm	xs,256,32
	.local	ys
	.comm	ys,256,32
	.local	zs
	.comm	zs,256,32
	.local	fs
	.comm	fs,128,32
	.local	gs
	.comm	gs,128,32
	.data
	.align 8
	.type	tenth, @object
	.size	tenth, 8
tenth:
	.long	-1717986918
	.long	1069128089
	.text
	.type	bits, @function
bits:
.LFB4866:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$32, %rsp
	vmovsd	%xmm0, -24(%rbp)
	movq	%fs:40, %rax
	movq	%rax, -8(%rbp)
	xorl	%eax, %eax
	movq	-24(%rbp), %rax
	movq	%rax, -16(%rbp)
	movq	-16(%rbp), %rax
	movq	-8(%rbp), %rdx
	subq	%fs:40, %rdx
	je	.L9
	call	__stack_chk_fail@PLT
.L9:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4866:
	.size	bits, .-bits
	.type	mix, @function
mix:
.LFB4867:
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
.LFE4867:
	.size	mix, .-mix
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
	pushq	%r12
	pushq	%r10
	.cfi_escape 0xf,0x3,0x76,0x70,0x6
	.cfi_escape 0x10,0xc,0x2,0x76,0x78
	pushq	%rbx
	subq	$760, %rsp
	.cfi_escape 0x10,0x3,0x2,0x76,0x68
	movq	%fs:40, %rax
	movq	%rax, -56(%rbp)
	xorl	%eax, %eax
	movl	$0, -756(%rbp)
	jmp	.L13
.L14:
	movl	-756(%rbp), %eax
	addl	$1, %eax
	vcvtsi2sdl	%eax, %xmm1, %xmm1
	vmovsd	tenth(%rip), %xmm0
	vmulsd	%xmm0, %xmm1, %xmm0
	vmovsd	.LC0(%rip), %xmm1
	vsubsd	%xmm1, %xmm0, %xmm0
	movl	-756(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	xs(%rip), %rax
	vmovsd	%xmm0, (%rdx,%rax)
	movl	-756(%rbp), %eax
	addl	$3, %eax
	vcvtsi2sdl	%eax, %xmm1, %xmm1
	vmovsd	.LC1(%rip), %xmm0
	vdivsd	%xmm1, %xmm0, %xmm0
	movl	-756(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	ys(%rip), %rax
	vmovsd	%xmm0, (%rdx,%rax)
	movl	-756(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	xs(%rip), %rax
	vmovsd	(%rdx,%rax), %xmm0
	vmovq	.LC2(%rip), %xmm1
	vxorpd	%xmm1, %xmm0, %xmm1
	movl	-756(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	ys(%rip), %rax
	vmovsd	(%rdx,%rax), %xmm0
	vmulsd	%xmm0, %xmm1, %xmm0
	movl	-756(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	zs(%rip), %rax
	vmovsd	%xmm0, (%rdx,%rax)
	movl	-756(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	xs(%rip), %rax
	vmovsd	(%rdx,%rax), %xmm0
	vcvtsd2ss	%xmm0, %xmm0, %xmm0
	movl	-756(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	leaq	fs(%rip), %rax
	vmovss	%xmm0, (%rdx,%rax)
	movl	-756(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	ys(%rip), %rax
	vmovsd	(%rdx,%rax), %xmm0
	vcvtsd2ss	%xmm0, %xmm0, %xmm1
	vmovss	.LC3(%rip), %xmm0
	vmulss	%xmm0, %xmm1, %xmm0
	movl	-756(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	leaq	gs(%rip), %rax
	vmovss	%xmm0, (%rdx,%rax)
	addl	$1, -756(%rbp)
.L13:
	cmpl	$31, -756(%rbp)
	jle	.L14
	movabsq	$-3750763034362895579, %rax
	movq	%rax, -720(%rbp)
	movl	$0, -752(%rbp)
	jmp	.L15
.L16:
	movl	-752(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	ys(%rip), %rax
	vmovsd	(%rdx,%rax), %xmm3
	vmovsd	%xmm3, -776(%rbp)
	movl	-752(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	xs(%rip), %rax
	movq	(%rdx,%rax), %rbx
	movl	-752(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	xs(%rip), %rax
	movq	(%rdx,%rax), %r12
	movl	-752(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	xs(%rip), %rax
	movq	(%rdx,%rax), %rax
	vmovsd	.LC4(%rip), %xmm1
	vmovsd	.LC5(%rip), %xmm0
	vmovsd	%xmm1, %xmm1, %xmm2
	vmovsd	%xmm0, %xmm0, %xmm1
	vmovq	%rax, %xmm0
	call	fma@PLT
	vmovq	%xmm0, %rax
	vmovsd	.LC6(%rip), %xmm0
	vmovsd	%xmm0, %xmm0, %xmm2
	vmovq	%rax, %xmm1
	vmovq	%r12, %xmm0
	call	fma@PLT
	vmovq	%xmm0, %rax
	vmovsd	-776(%rbp), %xmm2
	vmovq	%rax, %xmm1
	vmovq	%rbx, %xmm0
	call	fma@PLT
	vmovq	%xmm0, %rax
	movq	%rax, -696(%rbp)
	movq	-696(%rbp), %rax
	vmovq	%rax, %xmm0
	call	bits
	movq	%rax, %rdx
	movq	-720(%rbp), %rax
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	mix
	movq	%rax, -720(%rbp)
	movl	-752(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	zs(%rip), %rax
	vmovsd	(%rdx,%rax), %xmm1
	movl	-752(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	ys(%rip), %rax
	movq	(%rdx,%rax), %rax
	movl	-752(%rbp), %edx
	movslq	%edx, %rdx
	leaq	0(,%rdx,8), %rcx
	leaq	xs(%rip), %rdx
	vmovsd	(%rcx,%rdx), %xmm0
	vmovsd	%xmm1, %xmm1, %xmm2
	vmovsd	%xmm0, %xmm0, %xmm1
	vmovq	%rax, %xmm0
	call	fma@PLT
	vmovq	%xmm0, %rax
	vmovq	%rax, %xmm0
	call	bits
	movq	%rax, %rdx
	movq	-720(%rbp), %rax
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	mix
	movq	%rax, -720(%rbp)
	addl	$1, -752(%rbp)
.L15:
	cmpl	$31, -752(%rbp)
	jle	.L16
	movq	-720(%rbp), %rax
	movq	%rax, %rdi
	call	print_num
	vxorps	%xmm0, %xmm0, %xmm0
	vmovss	%xmm0, -748(%rbp)
	movl	$0, -744(%rbp)
	jmp	.L17
.L18:
	movl	-744(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	leaq	fs(%rip), %rax
	vmovss	(%rdx,%rax), %xmm0
	vmovss	.LC8(%rip), %xmm1
	vxorps	%xmm1, %xmm0, %xmm1
	movl	-744(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	leaq	gs(%rip), %rax
	movl	(%rdx,%rax), %eax
	movl	-744(%rbp), %edx
	movslq	%edx, %rdx
	leaq	0(,%rdx,4), %rcx
	leaq	fs(%rip), %rdx
	vmovss	(%rcx,%rdx), %xmm0
	vmovaps	%xmm1, %xmm2
	vmovaps	%xmm0, %xmm1
	vmovd	%eax, %xmm0
	call	fmaf@PLT
	vmovd	%xmm0, %eax
	movl	-744(%rbp), %edx
	movslq	%edx, %rdx
	leaq	0(,%rdx,4), %rcx
	leaq	fs(%rip), %rdx
	movl	%eax, (%rcx,%rdx)
	movl	-744(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	zs(%rip), %rax
	vmovsd	(%rdx,%rax), %xmm1
	vmovsd	.LC4(%rip), %xmm0
	vmulsd	%xmm0, %xmm1, %xmm1
	movl	-744(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	ys(%rip), %rax
	movq	(%rdx,%rax), %rax
	movl	-744(%rbp), %edx
	movslq	%edx, %rdx
	leaq	0(,%rdx,8), %rcx
	leaq	xs(%rip), %rdx
	vmovsd	(%rcx,%rdx), %xmm0
	vmovsd	%xmm1, %xmm1, %xmm2
	vmovsd	%xmm0, %xmm0, %xmm1
	vmovq	%rax, %xmm0
	call	fma@PLT
	vmovq	%xmm0, %rax
	movl	-744(%rbp), %edx
	movslq	%edx, %rdx
	leaq	0(,%rdx,8), %rcx
	leaq	zs(%rip), %rdx
	movq	%rax, (%rcx,%rdx)
	addl	$1, -744(%rbp)
.L17:
	cmpl	$31, -744(%rbp)
	jle	.L18
	movl	$0, -740(%rbp)
	jmp	.L19
.L20:
	movl	-740(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	leaq	fs(%rip), %rax
	movl	(%rdx,%rax), %eax
	movl	-740(%rbp), %edx
	movslq	%edx, %rdx
	leaq	0(,%rdx,4), %rcx
	leaq	fs(%rip), %rdx
	vmovss	(%rcx,%rdx), %xmm0
	vmovss	-748(%rbp), %xmm1
	vmovaps	%xmm1, %xmm2
	vmovaps	%xmm0, %xmm1
	vmovd	%eax, %xmm0
	call	fmaf@PLT
	vmovd	%xmm0, %eax
	movl	%eax, -748(%rbp)
	addl	$1, -740(%rbp)
.L19:
	cmpl	$31, -740(%rbp)
	jle	.L20
	movq	$0, -712(%rbp)
	movl	$0, -736(%rbp)
	jmp	.L21
.L22:
	movl	-736(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	leaq	fs(%rip), %rax
	addq	%rdx, %rax
	movl	(%rax), %eax
	movl	%eax, -640(%rbp)
	movl	-640(%rbp), %eax
	movl	%eax, %edx
	movq	-712(%rbp), %rax
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	mix
	movq	%rax, -712(%rbp)
	addl	$1, -736(%rbp)
.L21:
	cmpl	$31, -736(%rbp)
	jle	.L22
	movl	$0, -732(%rbp)
	jmp	.L23
.L24:
	movl	-732(%rbp), %eax
	cltq
	leaq	0(,%rax,8), %rdx
	leaq	zs(%rip), %rax
	movq	(%rdx,%rax), %rax
	vmovq	%rax, %xmm0
	call	bits
	movq	%rax, %rdx
	movq	-712(%rbp), %rax
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	mix
	movq	%rax, -712(%rbp)
	addl	$1, -732(%rbp)
.L23:
	cmpl	$31, -732(%rbp)
	jle	.L24
	vcvtss2sd	-748(%rbp), %xmm4, %xmm4
	vmovq	%xmm4, %rax
	vmovq	%rax, %xmm0
	call	bits
	movq	%rax, %rdx
	movq	-712(%rbp), %rax
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	mix
	movq	%rax, %rdi
	call	print_num
	leaq	xs(%rip), %rax
	movq	%rax, -648(%rbp)
	movq	-648(%rbp), %rax
	vmovupd	(%rax), %ymm0
	vmovapd	%ymm0, -560(%rbp)
	leaq	ys(%rip), %rax
	movq	%rax, -656(%rbp)
	movq	-656(%rbp), %rax
	vmovupd	(%rax), %ymm0
	vmovapd	%ymm0, -528(%rbp)
	leaq	zs(%rip), %rax
	movq	%rax, -664(%rbp)
	movq	-664(%rbp), %rax
	vmovupd	(%rax), %ymm0
	vmovapd	%ymm0, -496(%rbp)
	vmovapd	-560(%rbp), %ymm0
	vmovapd	%ymm0, -208(%rbp)
	vmovapd	-528(%rbp), %ymm0
	vmovapd	%ymm0, -176(%rbp)
	vmovapd	-496(%rbp), %ymm0
	vmovapd	%ymm0, -144(%rbp)
	vmovapd	-176(%rbp), %ymm0
	vmovapd	-144(%rbp), %ymm1
	vfmaddsub132pd	-208(%rbp), %ymm1, %ymm0
	nop
	vmovapd	%ymm0, -464(%rbp)
	vmovapd	-560(%rbp), %ymm0
	vmovapd	%ymm0, -304(%rbp)
	vmovapd	-464(%rbp), %ymm0
	vmovapd	%ymm0, -272(%rbp)
	vmovapd	-496(%rbp), %ymm0
	vmovapd	%ymm0, -240(%rbp)
	vmovapd	-240(%rbp), %ymm1
	vbroadcastsd	.LC10(%rip), %ymm0
	vxorpd	%ymm0, %ymm1, %ymm1
	vmovapd	-272(%rbp), %ymm0
	vfmaddsub132pd	-304(%rbp), %ymm1, %ymm0
	nop
	vmovapd	-464(%rbp), %ymm1
	vmovapd	%ymm1, -400(%rbp)
	vmovapd	-528(%rbp), %ymm1
	vmovapd	%ymm1, -368(%rbp)
	vmovapd	%ymm0, -336(%rbp)
	vmovapd	-368(%rbp), %ymm1
	vmovapd	-336(%rbp), %ymm0
	vfnmadd231pd	-400(%rbp), %ymm1, %ymm0
	nop
	vmovapd	%ymm0, -464(%rbp)
	vmovss	.LC11(%rip), %xmm0
	vmovss	%xmm0, -724(%rbp)
	vbroadcastss	-724(%rbp), %xmm0
	vmovaps	%xmm0, %xmm1
	leaq	gs(%rip), %rax
	movq	%rax, -672(%rbp)
	movq	-672(%rbp), %rax
	vmovups	(%rax), %xmm0
	vmovaps	%xmm0, %xmm2
	leaq	fs(%rip), %rax
	movq	%rax, -680(%rbp)
	movq	-680(%rbp), %rax
	vmovups	(%rax), %xmm0
	vmovaps	%xmm0, -608(%rbp)
	vmovaps	%xmm2, -592(%rbp)
	vmovaps	%xmm1, -576(%rbp)
	vmovaps	-608(%rbp), %xmm0
	vmovaps	-592(%rbp), %xmm2
	vmovaps	-576(%rbp), %xmm1
	vfnmsub132ss	%xmm2, %xmm1, %xmm0
	nop
	vmovaps	%xmm0, -624(%rbp)
	leaq	-96(%rbp), %rax
	movq	%rax, -688(%rbp)
	vmovapd	-464(%rbp), %ymm0
	vmovapd	%ymm0, -432(%rbp)
	vmovapd	-432(%rbp), %ymm0
	movq	-688(%rbp), %rax
	vmovupd	%ymm0, (%rax)
	nop
	movq	-72(%rbp), %rax
	vmovq	%rax, %xmm0
	call	bits
	movq	%rax, %rbx
	movq	-80(%rbp), %rax
	vmovq	%rax, %xmm0
	call	bits
	movq	%rbx, %rsi
	movq	%rax, %rdi
	call	mix
	movq	%rax, %rbx
	movq	-88(%rbp), %rax
	vmovq	%rax, %xmm0
	call	bits
	movq	%rax, %r12
	movq	-96(%rbp), %rax
	vmovq	%rax, %xmm0
	call	bits
	movq	%r12, %rsi
	movq	%rax, %rdi
	call	mix
	movq	%rbx, %rsi
	movq	%rax, %rdi
	call	mix
	movq	%rax, -704(%rbp)
	vmovaps	-624(%rbp), %xmm0
	vmovaps	%xmm0, -640(%rbp)
	vmovss	-640(%rbp), %xmm0
	vcvtss2sd	%xmm0, %xmm0, %xmm5
	vmovq	%xmm5, %rax
	vmovq	%rax, %xmm0
	call	bits
	movq	%rax, %rdx
	movq	-704(%rbp), %rax
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	mix
	movq	%rax, -704(%rbp)
	movl	$0, -728(%rbp)
	jmp	.L36
.L37:
	movl	-728(%rbp), %eax
	cltq
	leaq	0(,%rax,4), %rdx
	leaq	modes.0(%rip), %rax
	movl	(%rdx,%rax), %eax
	movl	%eax, %edi
	call	fesetround@PLT
	movq	tenth(%rip), %rax
	vmovsd	.LC6(%rip), %xmm1
	vmovsd	.LC12(%rip), %xmm0
	vmovsd	%xmm1, %xmm1, %xmm2
	vmovsd	%xmm0, %xmm0, %xmm1
	vmovq	%rax, %xmm0
	call	fma@PLT
	vmovq	%xmm0, %rax
	vmovq	%rax, %xmm0
	call	bits
	movq	%rax, %rdx
	movq	-704(%rbp), %rax
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	mix
	movq	%rax, -704(%rbp)
	movq	tenth(%rip), %rax
	vmovsd	tenth(%rip), %xmm0
	vmovsd	.LC13(%rip), %xmm1
	vmovsd	%xmm1, %xmm1, %xmm2
	vmovsd	%xmm0, %xmm0, %xmm1
	vmovq	%rax, %xmm0
	call	fma@PLT
	vmovq	%xmm0, %rax
	vmovq	%rax, %xmm0
	call	bits
	movq	%rax, %rdx
	movq	-704(%rbp), %rax
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	mix
	movq	%rax, -704(%rbp)
	addl	$1, -728(%rbp)
.L36:
	cmpl	$3, -728(%rbp)
	jle	.L37
	movl	$0, %edi
	call	fesetround@PLT
	movq	-704(%rbp), %rax
	movq	%rax, %rdi
	call	print_num
	movl	$3, %eax
	movq	-56(%rbp), %rdx
	subq	%fs:40, %rdx
	je	.L39
	call	__stack_chk_fail@PLT
.L39:
	addq	$760, %rsp
	popq	%rbx
	popq	%r10
	.cfi_def_cfa 10, 0
	popq	%r12
	popq	%rbp
	leaq	-8(%r10), %rsp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4868:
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
	.align 8
.LC0:
	.long	0
	.long	1073217536
	.align 8
.LC1:
	.long	0
	.long	1072693248
	.align 16
.LC2:
	.long	0
	.long	-2147483648
	.long	0
	.long	0
	.align 4
.LC3:
	.long	1077936128
	.align 8
.LC4:
	.long	0
	.long	1071644672
	.align 8
.LC5:
	.long	0
	.long	1070596096
	.align 8
.LC6:
	.long	0
	.long	-1074790400
	.align 16
.LC8:
	.long	-2147483648
	.long	0
	.long	0
	.long	0
	.align 8
.LC10:
	.long	0
	.long	-2147483648
	.align 4
.LC11:
	.long	1050253722
	.align 8
.LC12:
	.long	0
	.long	1076101120
	.align 8
.LC13:
	.long	1179047063
	.long	1013386997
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
