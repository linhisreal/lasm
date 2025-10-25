# exit: 3
	.file	"vector.c"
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
	.align 4
	.type	seed, @object
	.size	seed, 4
seed:
	.long	7
	.local	a
	.comm	a,128,32
	.local	b
	.comm	b,128,32
	.local	c
	.comm	c,128,32
	.local	f
	.comm	f,64,32
	.local	g
	.comm	g,64,32
	.local	k
	.comm	k,64,32
	.text
	.type	bits, @function
bits:
.LFB3:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	vmovsd	QWORD PTR -24[rbp], xmm0
	vmovsd	xmm0, QWORD PTR -24[rbp]
	vmovsd	QWORD PTR -8[rbp], xmm0
	mov	rax, QWORD PTR -8[rbp]
	pop	rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE3:
	.size	bits, .-bits
	.type	mix, @function
mix:
.LFB4:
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
.LFE4:
	.size	mix, .-mix
	.globl	main
	.type	main, @function
main:
.LFB5:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	push	rbx
	sub	rsp, 88
	.cfi_offset 3, -24
	mov	eax, DWORD PTR seed[rip]
	mov	DWORD PTR -76[rbp], eax
	mov	DWORD PTR -72[rbp], 0
	jmp	.L12
.L13:
	mov	eax, DWORD PTR -76[rbp]
	imul	eax, eax, 1103515245
	add	eax, 12345
	mov	DWORD PTR -76[rbp], eax
	mov	eax, DWORD PTR -76[rbp]
	shr	eax, 16
	mov	edx, eax
	movsx	rax, edx
	imul	rax, rax, 680390859
	shr	rax, 32
	sar	eax, 4
	mov	ecx, edx
	sar	ecx, 31
	sub	eax, ecx
	imul	ecx, eax, 101
	mov	eax, edx
	sub	eax, ecx
	lea	ecx, -50[rax]
	mov	eax, DWORD PTR -72[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	lea	rax, k[rip]
	mov	DWORD PTR [rdx+rax], ecx
	add	DWORD PTR -72[rbp], 1
.L12:
	cmp	DWORD PTR -72[rbp], 15
	jle	.L13
	mov	DWORD PTR -68[rbp], 0
	jmp	.L14
.L15:
	mov	eax, DWORD PTR -68[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	lea	rax, k[rip]
	mov	eax, DWORD PTR [rdx+rax]
	vcvtsi2ss	xmm0, xmm0, eax
	vmovss	xmm1, DWORD PTR .LC0[rip]
	vdivss	xmm0, xmm0, xmm1
	mov	eax, DWORD PTR -68[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	lea	rax, f[rip]
	vmovss	DWORD PTR [rdx+rax], xmm0
	add	DWORD PTR -68[rbp], 1
.L14:
	cmp	DWORD PTR -68[rbp], 15
	jle	.L15
	mov	DWORD PTR -64[rbp], 0
	jmp	.L16
.L17:
	mov	eax, DWORD PTR -64[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	lea	rax, k[rip]
	mov	eax, DWORD PTR [rdx+rax]
	vcvtsi2sd	xmm0, xmm0, eax
	mov	eax, DWORD PTR -64[rbp]
	cdqe
	lea	rdx, 0[0+rax*8]
	lea	rax, a[rip]
	vmovsd	QWORD PTR [rdx+rax], xmm0
	mov	eax, DWORD PTR -64[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	lea	rax, f[rip]
	vmovss	xmm0, DWORD PTR [rdx+rax]
	vcvtss2sd	xmm0, xmm0, xmm0
	mov	eax, DWORD PTR -64[rbp]
	cdqe
	lea	rdx, 0[0+rax*8]
	lea	rax, b[rip]
	vmovsd	QWORD PTR [rdx+rax], xmm0
	add	DWORD PTR -64[rbp], 1
.L16:
	cmp	DWORD PTR -64[rbp], 15
	jle	.L17
	mov	DWORD PTR -60[rbp], 0
	jmp	.L18
.L22:
	mov	eax, DWORD PTR -60[rbp]
	cdqe
	lea	rdx, 0[0+rax*8]
	lea	rax, a[rip]
	vmovsd	xmm1, QWORD PTR [rdx+rax]
	mov	eax, DWORD PTR -60[rbp]
	cdqe
	lea	rdx, 0[0+rax*8]
	lea	rax, b[rip]
	vmovsd	xmm0, QWORD PTR [rdx+rax]
	vcomisd	xmm0, xmm1
	jbe	.L35
	mov	eax, DWORD PTR -60[rbp]
	cdqe
	lea	rdx, 0[0+rax*8]
	lea	rax, a[rip]
	vmovsd	xmm1, QWORD PTR [rdx+rax]
	vmovsd	xmm0, QWORD PTR .LC1[rip]
	vmulsd	xmm0, xmm1, xmm0
	jmp	.L21
.L35:
	mov	eax, DWORD PTR -60[rbp]
	cdqe
	lea	rdx, 0[0+rax*8]
	lea	rax, b[rip]
	vmovsd	xmm0, QWORD PTR [rdx+rax]
	vmovsd	xmm1, QWORD PTR .LC2[rip]
	vdivsd	xmm0, xmm0, xmm1
.L21:
	mov	eax, DWORD PTR -60[rbp]
	cdqe
	lea	rdx, 0[0+rax*8]
	lea	rax, c[rip]
	vmovsd	QWORD PTR [rdx+rax], xmm0
	mov	eax, DWORD PTR -60[rbp]
	cdqe
	lea	rdx, 0[0+rax*8]
	lea	rax, c[rip]
	vmovsd	xmm1, QWORD PTR [rdx+rax]
	mov	eax, DWORD PTR -60[rbp]
	cdqe
	lea	rdx, 0[0+rax*8]
	lea	rax, a[rip]
	vmovsd	xmm0, QWORD PTR [rdx+rax]
	vaddsd	xmm0, xmm1, xmm0
	vcvtsd2ss	xmm0, xmm0, xmm0
	mov	eax, DWORD PTR -60[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	lea	rax, g[rip]
	vmovss	DWORD PTR [rdx+rax], xmm0
	add	DWORD PTR -60[rbp], 1
.L18:
	cmp	DWORD PTR -60[rbp], 15
	jle	.L22
	movabs	rax, -3750763034362895579
	mov	QWORD PTR -40[rbp], rax
	mov	DWORD PTR -56[rbp], 0
	jmp	.L23
.L24:
	mov	eax, DWORD PTR -56[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	lea	rax, g[rip]
	vmovss	xmm0, DWORD PTR [rdx+rax]
	vcvtss2sd	xmm2, xmm0, xmm0
	vmovq	rax, xmm2
	vmovq	xmm0, rax
	call	bits
	mov	rbx, rax
	mov	eax, DWORD PTR -56[rbp]
	cdqe
	lea	rdx, 0[0+rax*8]
	lea	rax, c[rip]
	mov	rax, QWORD PTR [rdx+rax]
	vmovq	xmm0, rax
	call	bits
	mov	rdx, rax
	mov	rax, QWORD PTR -40[rbp]
	mov	rsi, rdx
	mov	rdi, rax
	call	mix
	mov	rsi, rbx
	mov	rdi, rax
	call	mix
	mov	QWORD PTR -40[rbp], rax
	add	DWORD PTR -56[rbp], 1
.L23:
	cmp	DWORD PTR -56[rbp], 15
	jle	.L24
	mov	rax, QWORD PTR -40[rbp]
	mov	rdi, rax
	call	print_num
	mov	DWORD PTR -52[rbp], 0
	jmp	.L25
.L31:
	mov	eax, DWORD PTR -52[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	lea	rax, modes.0[rip]
	mov	eax, DWORD PTR [rdx+rax]
	mov	edi, eax
	call	fesetround@PLT
	test	eax, eax
	jne	.L26
	call	fegetround@PLT
	mov	edx, eax
	mov	eax, DWORD PTR -52[rbp]
	cdqe
	lea	rcx, 0[0+rax*4]
	lea	rax, modes.0[rip]
	mov	eax, DWORD PTR [rcx+rax]
	cmp	edx, eax
	je	.L27
.L26:
	mov	eax, 1
	jmp	.L28
.L27:
	mov	QWORD PTR -32[rbp], 0
	mov	DWORD PTR -48[rbp], 0
	jmp	.L29
.L30:
	mov	eax, DWORD PTR -48[rbp]
	cdqe
	lea	rdx, 0[0+rax*8]
	lea	rax, b[rip]
	mov	rax, QWORD PTR [rdx+rax]
	vmovq	xmm0, rax
	call	rint@PLT
	vmovq	rax, xmm0
	vmovq	xmm0, rax
	call	bits
	mov	rdx, rax
	mov	rax, QWORD PTR -32[rbp]
	mov	rsi, rdx
	mov	rdi, rax
	call	mix
	mov	QWORD PTR -32[rbp], rax
	mov	eax, DWORD PTR -48[rbp]
	cdqe
	lea	rdx, 0[0+rax*8]
	lea	rax, b[rip]
	vmovsd	xmm0, QWORD PTR [rdx+rax]
	vmovsd	xmm1, QWORD PTR .LC3[rip]
	vdivsd	xmm1, xmm0, xmm1
	vmovsd	xmm0, QWORD PTR .LC1[rip]
	vaddsd	xmm3, xmm1, xmm0
	vmovq	rax, xmm3
	vmovq	xmm0, rax
	call	bits
	mov	rdx, rax
	mov	rax, QWORD PTR -32[rbp]
	mov	rsi, rdx
	mov	rdi, rax
	call	mix
	mov	QWORD PTR -32[rbp], rax
	mov	eax, DWORD PTR -48[rbp]
	cdqe
	lea	rdx, 0[0+rax*8]
	lea	rax, b[rip]
	vmovsd	xmm1, QWORD PTR [rdx+rax]
	vmovsd	xmm0, QWORD PTR .LC4[rip]
	vmulsd	xmm4, xmm1, xmm0
	vmovq	rax, xmm4
	vmovq	xmm0, rax
	call	lrint@PLT
	mov	rdx, rax
	mov	rax, QWORD PTR -32[rbp]
	mov	rsi, rdx
	mov	rdi, rax
	call	mix
	mov	QWORD PTR -32[rbp], rax
	mov	eax, DWORD PTR -48[rbp]
	cdqe
	lea	rdx, 0[0+rax*8]
	lea	rax, b[rip]
	vmovsd	xmm0, QWORD PTR [rdx+rax]
	vmovsd	xmm1, QWORD PTR .LC2[rip]
	vdivsd	xmm0, xmm0, xmm1
	vcvtsd2ss	xmm0, xmm0, xmm0
	vcvtss2sd	xmm5, xmm0, xmm0
	vmovq	rax, xmm5
	vmovq	xmm0, rax
	call	bits
	mov	rdx, rax
	mov	rax, QWORD PTR -32[rbp]
	mov	rsi, rdx
	mov	rdi, rax
	call	mix
	mov	QWORD PTR -32[rbp], rax
	add	DWORD PTR -48[rbp], 1
.L29:
	cmp	DWORD PTR -48[rbp], 15
	jle	.L30
	mov	rax, QWORD PTR -32[rbp]
	mov	rdi, rax
	call	print_num
	add	DWORD PTR -52[rbp], 1
.L25:
	cmp	DWORD PTR -52[rbp], 3
	jle	.L31
	mov	edi, 0
	call	fesetround@PLT
	vxorpd	xmm0, xmm0, xmm0
	vmovsd	QWORD PTR -24[rbp], xmm0
	mov	DWORD PTR -44[rbp], 0
	jmp	.L32
.L33:
	mov	eax, DWORD PTR -44[rbp]
	cdqe
	lea	rdx, 0[0+rax*8]
	lea	rax, b[rip]
	mov	rax, QWORD PTR [rdx+rax]
	vmovq	xmm0, rax
	call	floor@PLT
	vmovsd	QWORD PTR -88[rbp], xmm0
	mov	eax, DWORD PTR -44[rbp]
	cdqe
	lea	rdx, 0[0+rax*8]
	lea	rax, b[rip]
	mov	rax, QWORD PTR [rdx+rax]
	vmovq	xmm0, rax
	call	ceil@PLT
	vaddsd	xmm6, xmm0, QWORD PTR -88[rbp]
	vmovsd	QWORD PTR -88[rbp], xmm6
	mov	eax, DWORD PTR -44[rbp]
	cdqe
	lea	rdx, 0[0+rax*8]
	lea	rax, b[rip]
	mov	rax, QWORD PTR [rdx+rax]
	vmovq	xmm0, rax
	call	trunc@PLT
	vaddsd	xmm0, xmm0, QWORD PTR -88[rbp]
	vmovsd	xmm1, QWORD PTR -24[rbp]
	vaddsd	xmm0, xmm1, xmm0
	vmovsd	QWORD PTR -24[rbp], xmm0
	add	DWORD PTR -44[rbp], 1
.L32:
	cmp	DWORD PTR -44[rbp], 15
	jle	.L33
	mov	rax, QWORD PTR -24[rbp]
	vmovq	xmm0, rax
	call	bits
	mov	rdi, rax
	call	print_num
	mov	eax, 3
.L28:
	mov	rbx, QWORD PTR -8[rbp]
	leave
	.cfi_def_cfa 7, 8
	ret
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
	.align 4
.LC0:
	.long	1077936128
	.align 8
.LC1:
	.long	-1717986918
	.long	1069128089
	.align 8
.LC2:
	.long	0
	.long	1075576832
	.align 8
.LC3:
	.long	0
	.long	1074266112
	.align 8
.LC4:
	.long	0
	.long	1073217536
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
