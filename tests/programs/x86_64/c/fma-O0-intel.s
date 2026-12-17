# exit: 3
	.file	"fma.c"
	.intel_syntax noprefix
	.text
	.type	sys3, @function
sys3:
.LFB4863:
	.cfi_startproc
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	mov	QWORD PTR -24[rbp], rdi
	mov	QWORD PTR -32[rbp], rsi
	mov	QWORD PTR -40[rbp], rdx
	mov	QWORD PTR -48[rbp], rcx
	mov	rax, QWORD PTR -24[rbp]
	mov	rdi, QWORD PTR -32[rbp]
	mov	rsi, QWORD PTR -40[rbp]
	mov	rdx, QWORD PTR -48[rbp]
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	QWORD PTR -8[rbp], rax
	mov	rax, QWORD PTR -8[rbp]
	pop	rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4863:
	.size	sys3, .-sys3
	.type	print, @function
print:
.LFB4864:
	.cfi_startproc
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 16
	mov	QWORD PTR -8[rbp], rdi
	mov	QWORD PTR -16[rbp], rsi
	mov	rax, QWORD PTR -8[rbp]
	mov	rdx, QWORD PTR -16[rbp]
	mov	rcx, rdx
	mov	rdx, rax
	mov	esi, 1
	mov	edi, 1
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
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 64
	mov	QWORD PTR -56[rbp], rdi
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR -8[rbp], rax
	xor	eax, eax
	mov	DWORD PTR -36[rbp], 23
	mov	eax, DWORD PTR -36[rbp]
	cdqe
	mov	BYTE PTR -32[rbp+rax], 10
.L5:
	mov	rcx, QWORD PTR -56[rbp]
	movabs	rdx, -3689348814741910323
	mov	rax, rcx
	mul	rdx
	shr	rdx, 3
	mov	rax, rdx
	sal	rax, 2
	add	rax, rdx
	add	rax, rax
	sub	rcx, rax
	mov	rdx, rcx
	mov	eax, edx
	add	eax, 48
	sub	DWORD PTR -36[rbp], 1
	mov	edx, eax
	mov	eax, DWORD PTR -36[rbp]
	cdqe
	mov	BYTE PTR -32[rbp+rax], dl
	mov	rax, QWORD PTR -56[rbp]
	movabs	rdx, -3689348814741910323
	mul	rdx
	mov	rax, rdx
	shr	rax, 3
	mov	QWORD PTR -56[rbp], rax
	cmp	QWORD PTR -56[rbp], 0
	jne	.L5
	mov	eax, 24
	sub	eax, DWORD PTR -36[rbp]
	cdqe
	mov	edx, DWORD PTR -36[rbp]
	movsx	rdx, edx
	lea	rcx, -32[rbp]
	add	rdx, rcx
	mov	rsi, rax
	mov	rdi, rdx
	call	print
	nop
	mov	rax, QWORD PTR -8[rbp]
	sub	rax, QWORD PTR fs:40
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
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 32
	vmovsd	QWORD PTR -24[rbp], xmm0
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR -8[rbp], rax
	xor	eax, eax
	mov	rax, QWORD PTR -24[rbp]
	mov	QWORD PTR -16[rbp], rax
	mov	rax, QWORD PTR -16[rbp]
	mov	rdx, QWORD PTR -8[rbp]
	sub	rdx, QWORD PTR fs:40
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
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	mov	QWORD PTR -8[rbp], rdi
	mov	QWORD PTR -16[rbp], rsi
	mov	rax, QWORD PTR -8[rbp]
	xor	rax, QWORD PTR -16[rbp]
	movabs	rdx, 1099511628211
	imul	rax, rdx
	pop	rbp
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
	lea	r10, 8[rsp]
	.cfi_def_cfa 10, 0
	and	rsp, -32
	push	QWORD PTR -8[r10]
	push	rbp
	mov	rbp, rsp
	.cfi_escape 0x10,0x6,0x2,0x76,0
	push	r12
	push	r10
	.cfi_escape 0xf,0x3,0x76,0x70,0x6
	.cfi_escape 0x10,0xc,0x2,0x76,0x78
	push	rbx
	sub	rsp, 760
	.cfi_escape 0x10,0x3,0x2,0x76,0x68
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR -56[rbp], rax
	xor	eax, eax
	mov	DWORD PTR -756[rbp], 0
	jmp	.L13
.L14:
	mov	eax, DWORD PTR -756[rbp]
	add	eax, 1
	vcvtsi2sd	xmm1, xmm1, eax
	vmovsd	xmm0, QWORD PTR tenth[rip]
	vmulsd	xmm0, xmm1, xmm0
	vmovsd	xmm1, QWORD PTR .LC0[rip]
	vsubsd	xmm0, xmm0, xmm1
	mov	eax, DWORD PTR -756[rbp]
	cdqe
	lea	rdx, 0[0+rax*8]
	lea	rax, xs[rip]
	vmovsd	QWORD PTR [rdx+rax], xmm0
	mov	eax, DWORD PTR -756[rbp]
	add	eax, 3
	vcvtsi2sd	xmm1, xmm1, eax
	vmovsd	xmm0, QWORD PTR .LC1[rip]
	vdivsd	xmm0, xmm0, xmm1
	mov	eax, DWORD PTR -756[rbp]
	cdqe
	lea	rdx, 0[0+rax*8]
	lea	rax, ys[rip]
	vmovsd	QWORD PTR [rdx+rax], xmm0
	mov	eax, DWORD PTR -756[rbp]
	cdqe
	lea	rdx, 0[0+rax*8]
	lea	rax, xs[rip]
	vmovsd	xmm0, QWORD PTR [rdx+rax]
	vmovq	xmm1, QWORD PTR .LC2[rip]
	vxorpd	xmm1, xmm0, xmm1
	mov	eax, DWORD PTR -756[rbp]
	cdqe
	lea	rdx, 0[0+rax*8]
	lea	rax, ys[rip]
	vmovsd	xmm0, QWORD PTR [rdx+rax]
	vmulsd	xmm0, xmm1, xmm0
	mov	eax, DWORD PTR -756[rbp]
	cdqe
	lea	rdx, 0[0+rax*8]
	lea	rax, zs[rip]
	vmovsd	QWORD PTR [rdx+rax], xmm0
	mov	eax, DWORD PTR -756[rbp]
	cdqe
	lea	rdx, 0[0+rax*8]
	lea	rax, xs[rip]
	vmovsd	xmm0, QWORD PTR [rdx+rax]
	vcvtsd2ss	xmm0, xmm0, xmm0
	mov	eax, DWORD PTR -756[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	lea	rax, fs[rip]
	vmovss	DWORD PTR [rdx+rax], xmm0
	mov	eax, DWORD PTR -756[rbp]
	cdqe
	lea	rdx, 0[0+rax*8]
	lea	rax, ys[rip]
	vmovsd	xmm0, QWORD PTR [rdx+rax]
	vcvtsd2ss	xmm1, xmm0, xmm0
	vmovss	xmm0, DWORD PTR .LC3[rip]
	vmulss	xmm0, xmm1, xmm0
	mov	eax, DWORD PTR -756[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	lea	rax, gs[rip]
	vmovss	DWORD PTR [rdx+rax], xmm0
	add	DWORD PTR -756[rbp], 1
.L13:
	cmp	DWORD PTR -756[rbp], 31
	jle	.L14
	movabs	rax, -3750763034362895579
	mov	QWORD PTR -720[rbp], rax
	mov	DWORD PTR -752[rbp], 0
	jmp	.L15
.L16:
	mov	eax, DWORD PTR -752[rbp]
	cdqe
	lea	rdx, 0[0+rax*8]
	lea	rax, ys[rip]
	vmovsd	xmm3, QWORD PTR [rdx+rax]
	vmovsd	QWORD PTR -776[rbp], xmm3
	mov	eax, DWORD PTR -752[rbp]
	cdqe
	lea	rdx, 0[0+rax*8]
	lea	rax, xs[rip]
	mov	rbx, QWORD PTR [rdx+rax]
	mov	eax, DWORD PTR -752[rbp]
	cdqe
	lea	rdx, 0[0+rax*8]
	lea	rax, xs[rip]
	mov	r12, QWORD PTR [rdx+rax]
	mov	eax, DWORD PTR -752[rbp]
	cdqe
	lea	rdx, 0[0+rax*8]
	lea	rax, xs[rip]
	mov	rax, QWORD PTR [rdx+rax]
	vmovsd	xmm1, QWORD PTR .LC4[rip]
	vmovsd	xmm0, QWORD PTR .LC5[rip]
	vmovsd	xmm2, xmm1, xmm1
	vmovsd	xmm1, xmm0, xmm0
	vmovq	xmm0, rax
	call	fma@PLT
	vmovq	rax, xmm0
	vmovsd	xmm0, QWORD PTR .LC6[rip]
	vmovsd	xmm2, xmm0, xmm0
	vmovq	xmm1, rax
	vmovq	xmm0, r12
	call	fma@PLT
	vmovq	rax, xmm0
	vmovsd	xmm2, QWORD PTR -776[rbp]
	vmovq	xmm1, rax
	vmovq	xmm0, rbx
	call	fma@PLT
	vmovq	rax, xmm0
	mov	QWORD PTR -696[rbp], rax
	mov	rax, QWORD PTR -696[rbp]
	vmovq	xmm0, rax
	call	bits
	mov	rdx, rax
	mov	rax, QWORD PTR -720[rbp]
	mov	rsi, rdx
	mov	rdi, rax
	call	mix
	mov	QWORD PTR -720[rbp], rax
	mov	eax, DWORD PTR -752[rbp]
	cdqe
	lea	rdx, 0[0+rax*8]
	lea	rax, zs[rip]
	vmovsd	xmm1, QWORD PTR [rdx+rax]
	mov	eax, DWORD PTR -752[rbp]
	cdqe
	lea	rdx, 0[0+rax*8]
	lea	rax, ys[rip]
	mov	rax, QWORD PTR [rdx+rax]
	mov	edx, DWORD PTR -752[rbp]
	movsx	rdx, edx
	lea	rcx, 0[0+rdx*8]
	lea	rdx, xs[rip]
	vmovsd	xmm0, QWORD PTR [rcx+rdx]
	vmovsd	xmm2, xmm1, xmm1
	vmovsd	xmm1, xmm0, xmm0
	vmovq	xmm0, rax
	call	fma@PLT
	vmovq	rax, xmm0
	vmovq	xmm0, rax
	call	bits
	mov	rdx, rax
	mov	rax, QWORD PTR -720[rbp]
	mov	rsi, rdx
	mov	rdi, rax
	call	mix
	mov	QWORD PTR -720[rbp], rax
	add	DWORD PTR -752[rbp], 1
.L15:
	cmp	DWORD PTR -752[rbp], 31
	jle	.L16
	mov	rax, QWORD PTR -720[rbp]
	mov	rdi, rax
	call	print_num
	vxorps	xmm0, xmm0, xmm0
	vmovss	DWORD PTR -748[rbp], xmm0
	mov	DWORD PTR -744[rbp], 0
	jmp	.L17
.L18:
	mov	eax, DWORD PTR -744[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	lea	rax, fs[rip]
	vmovss	xmm0, DWORD PTR [rdx+rax]
	vmovss	xmm1, DWORD PTR .LC8[rip]
	vxorps	xmm1, xmm0, xmm1
	mov	eax, DWORD PTR -744[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	lea	rax, gs[rip]
	mov	eax, DWORD PTR [rdx+rax]
	mov	edx, DWORD PTR -744[rbp]
	movsx	rdx, edx
	lea	rcx, 0[0+rdx*4]
	lea	rdx, fs[rip]
	vmovss	xmm0, DWORD PTR [rcx+rdx]
	vmovaps	xmm2, xmm1
	vmovaps	xmm1, xmm0
	vmovd	xmm0, eax
	call	fmaf@PLT
	vmovd	eax, xmm0
	mov	edx, DWORD PTR -744[rbp]
	movsx	rdx, edx
	lea	rcx, 0[0+rdx*4]
	lea	rdx, fs[rip]
	mov	DWORD PTR [rcx+rdx], eax
	mov	eax, DWORD PTR -744[rbp]
	cdqe
	lea	rdx, 0[0+rax*8]
	lea	rax, zs[rip]
	vmovsd	xmm1, QWORD PTR [rdx+rax]
	vmovsd	xmm0, QWORD PTR .LC4[rip]
	vmulsd	xmm1, xmm1, xmm0
	mov	eax, DWORD PTR -744[rbp]
	cdqe
	lea	rdx, 0[0+rax*8]
	lea	rax, ys[rip]
	mov	rax, QWORD PTR [rdx+rax]
	mov	edx, DWORD PTR -744[rbp]
	movsx	rdx, edx
	lea	rcx, 0[0+rdx*8]
	lea	rdx, xs[rip]
	vmovsd	xmm0, QWORD PTR [rcx+rdx]
	vmovsd	xmm2, xmm1, xmm1
	vmovsd	xmm1, xmm0, xmm0
	vmovq	xmm0, rax
	call	fma@PLT
	vmovq	rax, xmm0
	mov	edx, DWORD PTR -744[rbp]
	movsx	rdx, edx
	lea	rcx, 0[0+rdx*8]
	lea	rdx, zs[rip]
	mov	QWORD PTR [rcx+rdx], rax
	add	DWORD PTR -744[rbp], 1
.L17:
	cmp	DWORD PTR -744[rbp], 31
	jle	.L18
	mov	DWORD PTR -740[rbp], 0
	jmp	.L19
.L20:
	mov	eax, DWORD PTR -740[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	lea	rax, fs[rip]
	mov	eax, DWORD PTR [rdx+rax]
	mov	edx, DWORD PTR -740[rbp]
	movsx	rdx, edx
	lea	rcx, 0[0+rdx*4]
	lea	rdx, fs[rip]
	vmovss	xmm0, DWORD PTR [rcx+rdx]
	vmovss	xmm1, DWORD PTR -748[rbp]
	vmovaps	xmm2, xmm1
	vmovaps	xmm1, xmm0
	vmovd	xmm0, eax
	call	fmaf@PLT
	vmovd	eax, xmm0
	mov	DWORD PTR -748[rbp], eax
	add	DWORD PTR -740[rbp], 1
.L19:
	cmp	DWORD PTR -740[rbp], 31
	jle	.L20
	mov	QWORD PTR -712[rbp], 0
	mov	DWORD PTR -736[rbp], 0
	jmp	.L21
.L22:
	mov	eax, DWORD PTR -736[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	lea	rax, fs[rip]
	add	rax, rdx
	mov	eax, DWORD PTR [rax]
	mov	DWORD PTR -640[rbp], eax
	mov	eax, DWORD PTR -640[rbp]
	mov	edx, eax
	mov	rax, QWORD PTR -712[rbp]
	mov	rsi, rdx
	mov	rdi, rax
	call	mix
	mov	QWORD PTR -712[rbp], rax
	add	DWORD PTR -736[rbp], 1
.L21:
	cmp	DWORD PTR -736[rbp], 31
	jle	.L22
	mov	DWORD PTR -732[rbp], 0
	jmp	.L23
.L24:
	mov	eax, DWORD PTR -732[rbp]
	cdqe
	lea	rdx, 0[0+rax*8]
	lea	rax, zs[rip]
	mov	rax, QWORD PTR [rdx+rax]
	vmovq	xmm0, rax
	call	bits
	mov	rdx, rax
	mov	rax, QWORD PTR -712[rbp]
	mov	rsi, rdx
	mov	rdi, rax
	call	mix
	mov	QWORD PTR -712[rbp], rax
	add	DWORD PTR -732[rbp], 1
.L23:
	cmp	DWORD PTR -732[rbp], 31
	jle	.L24
	vcvtss2sd	xmm4, xmm4, DWORD PTR -748[rbp]
	vmovq	rax, xmm4
	vmovq	xmm0, rax
	call	bits
	mov	rdx, rax
	mov	rax, QWORD PTR -712[rbp]
	mov	rsi, rdx
	mov	rdi, rax
	call	mix
	mov	rdi, rax
	call	print_num
	lea	rax, xs[rip]
	mov	QWORD PTR -648[rbp], rax
	mov	rax, QWORD PTR -648[rbp]
	vmovupd	ymm0, YMMWORD PTR [rax]
	vmovapd	YMMWORD PTR -560[rbp], ymm0
	lea	rax, ys[rip]
	mov	QWORD PTR -656[rbp], rax
	mov	rax, QWORD PTR -656[rbp]
	vmovupd	ymm0, YMMWORD PTR [rax]
	vmovapd	YMMWORD PTR -528[rbp], ymm0
	lea	rax, zs[rip]
	mov	QWORD PTR -664[rbp], rax
	mov	rax, QWORD PTR -664[rbp]
	vmovupd	ymm0, YMMWORD PTR [rax]
	vmovapd	YMMWORD PTR -496[rbp], ymm0
	vmovapd	ymm0, YMMWORD PTR -560[rbp]
	vmovapd	YMMWORD PTR -208[rbp], ymm0
	vmovapd	ymm0, YMMWORD PTR -528[rbp]
	vmovapd	YMMWORD PTR -176[rbp], ymm0
	vmovapd	ymm0, YMMWORD PTR -496[rbp]
	vmovapd	YMMWORD PTR -144[rbp], ymm0
	vmovapd	ymm0, YMMWORD PTR -176[rbp]
	vmovapd	ymm1, YMMWORD PTR -144[rbp]
	vfmaddsub132pd	ymm0, ymm1, YMMWORD PTR -208[rbp]
	nop
	vmovapd	YMMWORD PTR -464[rbp], ymm0
	vmovapd	ymm0, YMMWORD PTR -560[rbp]
	vmovapd	YMMWORD PTR -304[rbp], ymm0
	vmovapd	ymm0, YMMWORD PTR -464[rbp]
	vmovapd	YMMWORD PTR -272[rbp], ymm0
	vmovapd	ymm0, YMMWORD PTR -496[rbp]
	vmovapd	YMMWORD PTR -240[rbp], ymm0
	vmovapd	ymm1, YMMWORD PTR -240[rbp]
	vbroadcastsd	ymm0, QWORD PTR .LC10[rip]
	vxorpd	ymm1, ymm1, ymm0
	vmovapd	ymm0, YMMWORD PTR -272[rbp]
	vfmaddsub132pd	ymm0, ymm1, YMMWORD PTR -304[rbp]
	nop
	vmovapd	ymm1, YMMWORD PTR -464[rbp]
	vmovapd	YMMWORD PTR -400[rbp], ymm1
	vmovapd	ymm1, YMMWORD PTR -528[rbp]
	vmovapd	YMMWORD PTR -368[rbp], ymm1
	vmovapd	YMMWORD PTR -336[rbp], ymm0
	vmovapd	ymm1, YMMWORD PTR -368[rbp]
	vmovapd	ymm0, YMMWORD PTR -336[rbp]
	vfnmadd231pd	ymm0, ymm1, YMMWORD PTR -400[rbp]
	nop
	vmovapd	YMMWORD PTR -464[rbp], ymm0
	vmovss	xmm0, DWORD PTR .LC11[rip]
	vmovss	DWORD PTR -724[rbp], xmm0
	vbroadcastss	xmm0, DWORD PTR -724[rbp]
	vmovaps	xmm1, xmm0
	lea	rax, gs[rip]
	mov	QWORD PTR -672[rbp], rax
	mov	rax, QWORD PTR -672[rbp]
	vmovups	xmm0, XMMWORD PTR [rax]
	vmovaps	xmm2, xmm0
	lea	rax, fs[rip]
	mov	QWORD PTR -680[rbp], rax
	mov	rax, QWORD PTR -680[rbp]
	vmovups	xmm0, XMMWORD PTR [rax]
	vmovaps	XMMWORD PTR -608[rbp], xmm0
	vmovaps	XMMWORD PTR -592[rbp], xmm2
	vmovaps	XMMWORD PTR -576[rbp], xmm1
	vmovaps	xmm0, XMMWORD PTR -608[rbp]
	vmovaps	xmm2, XMMWORD PTR -592[rbp]
	vmovaps	xmm1, XMMWORD PTR -576[rbp]
	vfnmsub132ss	xmm0, xmm1, xmm2
	nop
	vmovaps	XMMWORD PTR -624[rbp], xmm0
	lea	rax, -96[rbp]
	mov	QWORD PTR -688[rbp], rax
	vmovapd	ymm0, YMMWORD PTR -464[rbp]
	vmovapd	YMMWORD PTR -432[rbp], ymm0
	vmovapd	ymm0, YMMWORD PTR -432[rbp]
	mov	rax, QWORD PTR -688[rbp]
	vmovupd	YMMWORD PTR [rax], ymm0
	nop
	mov	rax, QWORD PTR -72[rbp]
	vmovq	xmm0, rax
	call	bits
	mov	rbx, rax
	mov	rax, QWORD PTR -80[rbp]
	vmovq	xmm0, rax
	call	bits
	mov	rsi, rbx
	mov	rdi, rax
	call	mix
	mov	rbx, rax
	mov	rax, QWORD PTR -88[rbp]
	vmovq	xmm0, rax
	call	bits
	mov	r12, rax
	mov	rax, QWORD PTR -96[rbp]
	vmovq	xmm0, rax
	call	bits
	mov	rsi, r12
	mov	rdi, rax
	call	mix
	mov	rsi, rbx
	mov	rdi, rax
	call	mix
	mov	QWORD PTR -704[rbp], rax
	vmovaps	xmm0, XMMWORD PTR -624[rbp]
	vmovaps	XMMWORD PTR -640[rbp], xmm0
	vmovss	xmm0, DWORD PTR -640[rbp]
	vcvtss2sd	xmm5, xmm0, xmm0
	vmovq	rax, xmm5
	vmovq	xmm0, rax
	call	bits
	mov	rdx, rax
	mov	rax, QWORD PTR -704[rbp]
	mov	rsi, rdx
	mov	rdi, rax
	call	mix
	mov	QWORD PTR -704[rbp], rax
	mov	DWORD PTR -728[rbp], 0
	jmp	.L36
.L37:
	mov	eax, DWORD PTR -728[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	lea	rax, modes.0[rip]
	mov	eax, DWORD PTR [rdx+rax]
	mov	edi, eax
	call	fesetround@PLT
	mov	rax, QWORD PTR tenth[rip]
	vmovsd	xmm1, QWORD PTR .LC6[rip]
	vmovsd	xmm0, QWORD PTR .LC12[rip]
	vmovsd	xmm2, xmm1, xmm1
	vmovsd	xmm1, xmm0, xmm0
	vmovq	xmm0, rax
	call	fma@PLT
	vmovq	rax, xmm0
	vmovq	xmm0, rax
	call	bits
	mov	rdx, rax
	mov	rax, QWORD PTR -704[rbp]
	mov	rsi, rdx
	mov	rdi, rax
	call	mix
	mov	QWORD PTR -704[rbp], rax
	mov	rax, QWORD PTR tenth[rip]
	vmovsd	xmm0, QWORD PTR tenth[rip]
	vmovsd	xmm1, QWORD PTR .LC13[rip]
	vmovsd	xmm2, xmm1, xmm1
	vmovsd	xmm1, xmm0, xmm0
	vmovq	xmm0, rax
	call	fma@PLT
	vmovq	rax, xmm0
	vmovq	xmm0, rax
	call	bits
	mov	rdx, rax
	mov	rax, QWORD PTR -704[rbp]
	mov	rsi, rdx
	mov	rdi, rax
	call	mix
	mov	QWORD PTR -704[rbp], rax
	add	DWORD PTR -728[rbp], 1
.L36:
	cmp	DWORD PTR -728[rbp], 3
	jle	.L37
	mov	edi, 0
	call	fesetround@PLT
	mov	rax, QWORD PTR -704[rbp]
	mov	rdi, rax
	call	print_num
	mov	eax, 3
	mov	rdx, QWORD PTR -56[rbp]
	sub	rdx, QWORD PTR fs:40
	je	.L39
	call	__stack_chk_fail@PLT
.L39:
	add	rsp, 760
	pop	rbx
	pop	r10
	.cfi_def_cfa 10, 0
	pop	r12
	pop	rbp
	lea	rsp, -8[r10]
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
