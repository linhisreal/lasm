# exit: 0
	.file	"fmamix.c"
	.intel_syntax noprefix
	.text
	.type	sys3, @function
sys3:
.LFB0:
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
.LFE0:
	.size	sys3, .-sys3
	.type	print, @function
print:
.LFB1:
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
.LFE1:
	.size	print, .-print
	.type	print_num, @function
print_num:
.LFB2:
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
.LFE2:
	.size	print_num, .-print_num
	.data
	.align 8
	.type	state, @object
	.size	state, 8
state:
	.quad	-7046029254386353131
	.local	as
	.comm	as,4800,32
	.local	bs
	.comm	bs,4800,32
	.local	cs
	.comm	cs,4800,32
	.local	fa
	.comm	fa,2400,32
	.local	fb
	.comm	fb,2400,32
	.local	fc
	.comm	fc,2400,32
	.text
	.type	next, @function
next:
.LFB3:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	mov	rax, QWORD PTR state[rip]
	sal	rax, 13
	mov	rdx, rax
	mov	rax, QWORD PTR state[rip]
	xor	rax, rdx
	mov	QWORD PTR state[rip], rax
	mov	rax, QWORD PTR state[rip]
	shr	rax, 7
	mov	rdx, rax
	mov	rax, QWORD PTR state[rip]
	xor	rax, rdx
	mov	QWORD PTR state[rip], rax
	mov	rax, QWORD PTR state[rip]
	sal	rax, 17
	mov	rdx, rax
	mov	rax, QWORD PTR state[rip]
	xor	rax, rdx
	mov	QWORD PTR state[rip], rax
	mov	rax, QWORD PTR state[rip]
	pop	rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE3:
	.size	next, .-next
	.type	pick, @function
pick:
.LFB4:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 64
	mov	DWORD PTR -52[rbp], edi
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR -8[rbp], rax
	xor	eax, eax
	call	next
	mov	QWORD PTR -24[rbp], rax
	mov	rax, QWORD PTR -24[rbp]
	shr	rax, 56
	mov	edx, DWORD PTR -52[rbp]
	add	edx, edx
	movsx	rsi, edx
	mov	edx, 0
	div	rsi
	mov	rcx, rdx
	mov	rdx, rcx
	mov	eax, DWORD PTR -52[rbp]
	cdqe
	sub	rdx, rax
	lea	rax, 1023[rdx]
	mov	QWORD PTR -16[rbp], rax
	movabs	rax, -9218868437227405313
	and	rax, QWORD PTR -24[rbp]
	mov	rdx, QWORD PTR -16[rbp]
	sal	rdx, 52
	or	rax, rdx
	mov	QWORD PTR -40[rbp], rax
	mov	rax, QWORD PTR -40[rbp]
	mov	QWORD PTR -32[rbp], rax
	vmovsd	xmm0, QWORD PTR -32[rbp]
	mov	rax, QWORD PTR -8[rbp]
	sub	rax, QWORD PTR fs:40
	je	.L11
	call	__stack_chk_fail@PLT
.L11:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4:
	.size	pick, .-pick
	.type	mix, @function
mix:
.LFB5:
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
.LFE5:
	.size	mix, .-mix
	.type	bits, @function
bits:
.LFB6:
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
	je	.L16
	call	__stack_chk_fail@PLT
.L16:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE6:
	.size	bits, .-bits
	.globl	main
	.type	main, @function
main:
.LFB7:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 48
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR -8[rbp], rax
	xor	eax, eax
	mov	DWORD PTR -40[rbp], 0
	jmp	.L18
.L25:
	mov	edi, 40
	call	pick
	vmovq	rax, xmm0
	mov	edx, DWORD PTR -40[rbp]
	movsx	rdx, edx
	lea	rcx, 0[0+rdx*8]
	lea	rdx, as[rip]
	mov	QWORD PTR [rcx+rdx], rax
	mov	edi, 40
	call	pick
	vmovq	rax, xmm0
	mov	edx, DWORD PTR -40[rbp]
	movsx	rdx, edx
	lea	rcx, 0[0+rdx*8]
	lea	rdx, bs[rip]
	mov	QWORD PTR [rcx+rdx], rax
	mov	ecx, DWORD PTR -40[rbp]
	movsx	rax, ecx
	imul	rax, rax, 1431655766
	shr	rax, 32
	mov	rdx, rax
	mov	eax, ecx
	sar	eax, 31
	sub	edx, eax
	mov	eax, edx
	add	eax, eax
	add	eax, edx
	sub	ecx, eax
	mov	edx, ecx
	test	edx, edx
	jne	.L19
	mov	eax, DWORD PTR -40[rbp]
	cdqe
	lea	rdx, 0[0+rax*8]
	lea	rax, as[rip]
	vmovsd	xmm0, QWORD PTR [rdx+rax]
	vmovq	xmm1, QWORD PTR .LC0[rip]
	vxorpd	xmm1, xmm0, xmm1
	mov	eax, DWORD PTR -40[rbp]
	cdqe
	lea	rdx, 0[0+rax*8]
	lea	rax, bs[rip]
	vmovsd	xmm0, QWORD PTR [rdx+rax]
	vmulsd	xmm3, xmm1, xmm0
	vmovq	rax, xmm3
	jmp	.L20
.L19:
	mov	ecx, DWORD PTR -40[rbp]
	movsx	rax, ecx
	imul	rax, rax, 1431655766
	shr	rax, 32
	mov	rdx, rax
	mov	eax, ecx
	sar	eax, 31
	sub	edx, eax
	mov	eax, edx
	add	eax, eax
	add	eax, edx
	sub	ecx, eax
	mov	edx, ecx
	cmp	edx, 1
	jne	.L21
	mov	eax, 4
	jmp	.L22
.L21:
	mov	eax, 90
.L22:
	mov	edi, eax
	call	pick
	vmovq	rax, xmm0
.L20:
	mov	edx, DWORD PTR -40[rbp]
	movsx	rdx, edx
	lea	rcx, 0[0+rdx*8]
	lea	rdx, cs[rip]
	mov	QWORD PTR [rcx+rdx], rax
	mov	edi, 20
	call	pick
	vcvtsd2ss	xmm0, xmm0, xmm0
	mov	eax, DWORD PTR -40[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	lea	rax, fa[rip]
	vmovss	DWORD PTR [rdx+rax], xmm0
	mov	edi, 20
	call	pick
	vcvtsd2ss	xmm0, xmm0, xmm0
	mov	eax, DWORD PTR -40[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	lea	rax, fb[rip]
	vmovss	DWORD PTR [rdx+rax], xmm0
	mov	eax, DWORD PTR -40[rbp]
	and	eax, 1
	test	eax, eax
	je	.L23
	mov	edi, 50
	call	pick
	vcvtsd2ss	xmm0, xmm0, xmm0
	jmp	.L24
.L23:
	mov	eax, DWORD PTR -40[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	lea	rax, fa[rip]
	vmovss	xmm0, DWORD PTR [rdx+rax]
	vmovss	xmm1, DWORD PTR .LC1[rip]
	vxorps	xmm1, xmm0, xmm1
	mov	eax, DWORD PTR -40[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	lea	rax, fb[rip]
	vmovss	xmm0, DWORD PTR [rdx+rax]
	vmulss	xmm0, xmm1, xmm0
.L24:
	mov	eax, DWORD PTR -40[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	lea	rax, fc[rip]
	vmovss	DWORD PTR [rdx+rax], xmm0
	add	DWORD PTR -40[rbp], 1
.L18:
	cmp	DWORD PTR -40[rbp], 599
	jle	.L25
	movabs	rax, -3750763034362895579
	mov	QWORD PTR -24[rbp], rax
	mov	DWORD PTR -36[rbp], 0
	jmp	.L26
.L27:
	mov	eax, DWORD PTR -36[rbp]
	cdqe
	lea	rdx, 0[0+rax*8]
	lea	rax, cs[rip]
	vmovsd	xmm1, QWORD PTR [rdx+rax]
	mov	eax, DWORD PTR -36[rbp]
	cdqe
	lea	rdx, 0[0+rax*8]
	lea	rax, bs[rip]
	mov	rax, QWORD PTR [rdx+rax]
	mov	edx, DWORD PTR -36[rbp]
	movsx	rdx, edx
	lea	rcx, 0[0+rdx*8]
	lea	rdx, as[rip]
	vmovsd	xmm0, QWORD PTR [rcx+rdx]
	vmovsd	xmm2, xmm1, xmm1
	vmovsd	xmm1, xmm0, xmm0
	vmovq	xmm0, rax
	call	fma@PLT
	vmovq	rax, xmm0
	vmovq	xmm0, rax
	call	bits
	mov	rdx, rax
	mov	rax, QWORD PTR -24[rbp]
	mov	rsi, rdx
	mov	rdi, rax
	call	mix
	mov	QWORD PTR -24[rbp], rax
	mov	eax, DWORD PTR -36[rbp]
	cdqe
	lea	rdx, 0[0+rax*8]
	lea	rax, cs[rip]
	vmovsd	xmm2, QWORD PTR [rdx+rax]
	mov	eax, DWORD PTR -36[rbp]
	cdqe
	lea	rdx, 0[0+rax*8]
	lea	rax, bs[rip]
	mov	rax, QWORD PTR [rdx+rax]
	mov	edx, DWORD PTR -36[rbp]
	movsx	rdx, edx
	lea	rcx, 0[0+rdx*8]
	lea	rdx, as[rip]
	vmovsd	xmm0, QWORD PTR [rcx+rdx]
	vmovq	xmm1, QWORD PTR .LC0[rip]
	vxorpd	xmm0, xmm0, xmm1
	vmovsd	xmm1, xmm0, xmm0
	vmovq	xmm0, rax
	call	fma@PLT
	vmovq	rax, xmm0
	vmovq	xmm0, rax
	call	bits
	mov	rdx, rax
	mov	rax, QWORD PTR -24[rbp]
	mov	rsi, rdx
	mov	rdi, rax
	call	mix
	mov	QWORD PTR -24[rbp], rax
	mov	eax, DWORD PTR -36[rbp]
	cdqe
	lea	rdx, 0[0+rax*8]
	lea	rax, bs[rip]
	mov	rax, QWORD PTR [rdx+rax]
	mov	edx, DWORD PTR -36[rbp]
	movsx	rdx, edx
	lea	rcx, 0[0+rdx*8]
	lea	rdx, as[rip]
	vmovsd	xmm0, QWORD PTR [rcx+rdx]
	vxorpd	xmm2, xmm2, xmm2
	vmovsd	xmm1, xmm0, xmm0
	vmovq	xmm0, rax
	call	fma@PLT
	vmovq	rax, xmm0
	vmovq	xmm0, rax
	call	bits
	mov	rdx, rax
	mov	rax, QWORD PTR -24[rbp]
	mov	rsi, rdx
	mov	rdi, rax
	call	mix
	mov	QWORD PTR -24[rbp], rax
	mov	eax, DWORD PTR -36[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	lea	rax, fc[rip]
	vmovss	xmm1, DWORD PTR [rdx+rax]
	mov	eax, DWORD PTR -36[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	lea	rax, fb[rip]
	mov	eax, DWORD PTR [rdx+rax]
	mov	edx, DWORD PTR -36[rbp]
	movsx	rdx, edx
	lea	rcx, 0[0+rdx*4]
	lea	rdx, fa[rip]
	vmovss	xmm0, DWORD PTR [rcx+rdx]
	vmovaps	xmm2, xmm1
	vmovaps	xmm1, xmm0
	vmovd	xmm0, eax
	call	fmaf@PLT
	vmovd	eax, xmm0
	mov	DWORD PTR -48[rbp], eax
	mov	eax, DWORD PTR -48[rbp]
	mov	DWORD PTR -44[rbp], eax
	mov	eax, DWORD PTR -44[rbp]
	mov	edx, eax
	mov	rax, QWORD PTR -24[rbp]
	mov	rsi, rdx
	mov	rdi, rax
	call	mix
	mov	QWORD PTR -24[rbp], rax
	add	DWORD PTR -36[rbp], 1
.L26:
	cmp	DWORD PTR -36[rbp], 599
	jle	.L27
	mov	rax, QWORD PTR -24[rbp]
	mov	rdi, rax
	call	print_num
	mov	DWORD PTR -32[rbp], 0
	jmp	.L28
.L29:
	mov	eax, DWORD PTR -32[rbp]
	cdqe
	lea	rdx, 0[0+rax*8]
	lea	rax, cs[rip]
	vmovsd	xmm1, QWORD PTR [rdx+rax]
	vmovsd	xmm0, QWORD PTR .LC3[rip]
	vmulsd	xmm1, xmm1, xmm0
	mov	eax, DWORD PTR -32[rbp]
	cdqe
	lea	rdx, 0[0+rax*8]
	lea	rax, bs[rip]
	mov	rax, QWORD PTR [rdx+rax]
	mov	edx, DWORD PTR -32[rbp]
	movsx	rdx, edx
	lea	rcx, 0[0+rdx*8]
	lea	rdx, as[rip]
	vmovsd	xmm0, QWORD PTR [rcx+rdx]
	vmovsd	xmm2, xmm1, xmm1
	vmovsd	xmm1, xmm0, xmm0
	vmovq	xmm0, rax
	call	fma@PLT
	vmovq	rax, xmm0
	mov	edx, DWORD PTR -32[rbp]
	movsx	rdx, edx
	lea	rcx, 0[0+rdx*8]
	lea	rdx, cs[rip]
	mov	QWORD PTR [rcx+rdx], rax
	add	DWORD PTR -32[rbp], 1
.L28:
	cmp	DWORD PTR -32[rbp], 599
	jle	.L29
	mov	QWORD PTR -16[rbp], 0
	mov	DWORD PTR -28[rbp], 0
	jmp	.L30
.L31:
	mov	eax, DWORD PTR -28[rbp]
	cdqe
	lea	rdx, 0[0+rax*8]
	lea	rax, cs[rip]
	mov	rax, QWORD PTR [rdx+rax]
	vmovq	xmm0, rax
	call	bits
	mov	rdx, rax
	mov	rax, QWORD PTR -16[rbp]
	mov	rsi, rdx
	mov	rdi, rax
	call	mix
	mov	QWORD PTR -16[rbp], rax
	add	DWORD PTR -28[rbp], 1
.L30:
	cmp	DWORD PTR -28[rbp], 599
	jle	.L31
	mov	rax, QWORD PTR -16[rbp]
	mov	rdi, rax
	call	print_num
	mov	eax, 0
	mov	rdx, QWORD PTR -8[rbp]
	sub	rdx, QWORD PTR fs:40
	je	.L33
	call	__stack_chk_fail@PLT
.L33:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE7:
	.size	main, .-main
	.section	.rodata
	.align 16
.LC0:
	.long	0
	.long	-2147483648
	.long	0
	.long	0
	.align 16
.LC1:
	.long	-2147483648
	.long	0
	.long	0
	.long	0
	.align 8
.LC3:
	.long	0
	.long	1071644672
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
