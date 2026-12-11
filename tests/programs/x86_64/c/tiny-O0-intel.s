	.file	"tiny.c"
	.intel_syntax noprefix
	.text
	.data
	.align 8
	.type	seed, @object
	.size	seed, 8
seed:
	.quad	88172645463325252
	.text
	.type	next, @function
next:
.LFB0:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	mov	rax, QWORD PTR seed[rip]
	sal	rax, 13
	mov	rdx, rax
	mov	rax, QWORD PTR seed[rip]
	xor	rax, rdx
	mov	QWORD PTR seed[rip], rax
	mov	rax, QWORD PTR seed[rip]
	shr	rax, 7
	mov	rdx, rax
	mov	rax, QWORD PTR seed[rip]
	xor	rax, rdx
	mov	QWORD PTR seed[rip], rax
	mov	rax, QWORD PTR seed[rip]
	sal	rax, 17
	mov	rdx, rax
	mov	rax, QWORD PTR seed[rip]
	xor	rax, rdx
	mov	QWORD PTR seed[rip], rax
	mov	rax, QWORD PTR seed[rip]
	pop	rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE0:
	.size	next, .-next
	.type	wide, @function
wide:
.LFB1:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 32
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR -8[rbp], rax
	xor	eax, eax
	call	next
	mov	QWORD PTR -16[rbp], rax
	mov	rax, QWORD PTR -16[rbp]
	shr	rax, 60
	lea	rdx, [rax+rax]
	lea	rax, powers.1[rip]
	movzx	eax, WORD PTR [rdx+rax]
	movsx	rax, ax
	sal	rax, 52
	mov	rdx, rax
	mov	rax, QWORD PTR -16[rbp]
	sal	rax, 63
	or	rax, rdx
	mov	QWORD PTR -32[rbp], rax
	mov	rax, QWORD PTR -16[rbp]
	and	eax, 2
	test	rax, rax
	je	.L4
	call	next
	shr	rax, 12
	mov	rdx, rax
	mov	rax, QWORD PTR -32[rbp]
	or	rax, rdx
	mov	QWORD PTR -32[rbp], rax
	jmp	.L5
.L4:
	mov	rax, QWORD PTR -16[rbp]
	and	eax, 4
	test	rax, rax
	je	.L5
	mov	rax, QWORD PTR -16[rbp]
	shr	rax, 5
	and	eax, 7
	mov	rdx, rax
	mov	rax, QWORD PTR -32[rbp]
	or	rax, rdx
	mov	QWORD PTR -32[rbp], rax
.L5:
	mov	rax, QWORD PTR -32[rbp]
	mov	QWORD PTR -24[rbp], rax
	vmovsd	xmm0, QWORD PTR -24[rbp]
	mov	rax, QWORD PTR -8[rbp]
	sub	rax, QWORD PTR fs:40
	je	.L7
	call	__stack_chk_fail@PLT
.L7:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE1:
	.size	wide, .-wide
	.type	narrow, @function
narrow:
.LFB2:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 32
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR -8[rbp], rax
	xor	eax, eax
	call	next
	mov	QWORD PTR -16[rbp], rax
	mov	rax, QWORD PTR -16[rbp]
	shr	rax, 60
	mov	rdx, rax
	lea	rax, powers.0[rip]
	movzx	eax, BYTE PTR [rdx+rax]
	movzx	eax, al
	sal	eax, 23
	mov	edx, eax
	mov	rax, QWORD PTR -16[rbp]
	sal	eax, 31
	or	eax, edx
	mov	DWORD PTR -24[rbp], eax
	mov	rax, QWORD PTR -16[rbp]
	and	eax, 2
	test	rax, rax
	je	.L9
	call	next
	shr	rax, 41
	mov	edx, eax
	mov	eax, DWORD PTR -24[rbp]
	or	eax, edx
	mov	DWORD PTR -24[rbp], eax
	jmp	.L10
.L9:
	mov	rax, QWORD PTR -16[rbp]
	and	eax, 4
	test	rax, rax
	je	.L10
	mov	rax, QWORD PTR -16[rbp]
	shr	rax, 5
	and	eax, 7
	mov	edx, eax
	mov	eax, DWORD PTR -24[rbp]
	or	eax, edx
	mov	DWORD PTR -24[rbp], eax
.L10:
	mov	eax, DWORD PTR -24[rbp]
	mov	DWORD PTR -20[rbp], eax
	vmovss	xmm0, DWORD PTR -20[rbp]
	mov	rax, QWORD PTR -8[rbp]
	sub	rax, QWORD PTR fs:40
	je	.L12
	call	__stack_chk_fail@PLT
.L12:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE2:
	.size	narrow, .-narrow
	.local	sums
	.comm	sums,80,32
	.type	wides, @function
wides:
.LFB3:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 32
	mov	DWORD PTR -20[rbp], edi
	vmovsd	QWORD PTR -32[rbp], xmm0
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR -8[rbp], rax
	xor	eax, eax
	mov	rax, QWORD PTR -32[rbp]
	mov	QWORD PTR -16[rbp], rax
	mov	eax, DWORD PTR -20[rbp]
	cdqe
	lea	rdx, 0[0+rax*8]
	lea	rax, sums[rip]
	mov	rdx, QWORD PTR [rdx+rax]
	mov	rax, rdx
	sal	rax, 5
	sub	rax, rdx
	mov	rcx, rax
	mov	rax, QWORD PTR -16[rbp]
	add	rcx, rax
	mov	eax, DWORD PTR -20[rbp]
	cdqe
	lea	rdx, 0[0+rax*8]
	lea	rax, sums[rip]
	mov	QWORD PTR [rdx+rax], rcx
	nop
	mov	rax, QWORD PTR -8[rbp]
	sub	rax, QWORD PTR fs:40
	je	.L14
	call	__stack_chk_fail@PLT
.L14:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE3:
	.size	wides, .-wides
	.type	narrows, @function
narrows:
.LFB4:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 32
	mov	DWORD PTR -20[rbp], edi
	vmovss	DWORD PTR -24[rbp], xmm0
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR -8[rbp], rax
	xor	eax, eax
	mov	eax, DWORD PTR -24[rbp]
	mov	DWORD PTR -12[rbp], eax
	mov	eax, DWORD PTR -20[rbp]
	cdqe
	lea	rdx, 0[0+rax*8]
	lea	rax, sums[rip]
	mov	rdx, QWORD PTR [rdx+rax]
	mov	rax, rdx
	sal	rax, 5
	sub	rax, rdx
	mov	edx, DWORD PTR -12[rbp]
	mov	edx, edx
	lea	rcx, [rax+rdx]
	mov	eax, DWORD PTR -20[rbp]
	cdqe
	lea	rdx, 0[0+rax*8]
	lea	rax, sums[rip]
	mov	QWORD PTR [rdx+rax], rcx
	nop
	mov	rax, QWORD PTR -8[rbp]
	sub	rax, QWORD PTR fs:40
	je	.L16
	call	__stack_chk_fail@PLT
.L16:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4:
	.size	narrows, .-narrows
	.section	.rodata
.LC3:
	.string	"%d %016llx\n"
.LC8:
	.string	"%g %g %g\n"
.LC13:
	.string	"%g %g\n"
	.text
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
	sub	rsp, 64
	mov	DWORD PTR -56[rbp], 0
	jmp	.L18
.L25:
	call	wide
	vmovq	rax, xmm0
	mov	QWORD PTR -24[rbp], rax
	call	wide
	vmovq	rax, xmm0
	mov	QWORD PTR -16[rbp], rax
	call	wide
	vmovq	rax, xmm0
	mov	QWORD PTR -8[rbp], rax
	vmovsd	xmm0, QWORD PTR -24[rbp]
	vaddsd	xmm4, xmm0, QWORD PTR -16[rbp]
	vmovq	rax, xmm4
	vmovq	xmm0, rax
	mov	edi, 0
	call	wides
	vmovsd	xmm0, QWORD PTR -24[rbp]
	vsubsd	xmm5, xmm0, QWORD PTR -16[rbp]
	vmovq	rax, xmm5
	vmovq	xmm0, rax
	mov	edi, 1
	call	wides
	vmovsd	xmm0, QWORD PTR -24[rbp]
	vmulsd	xmm6, xmm0, QWORD PTR -16[rbp]
	vmovq	rax, xmm6
	vmovq	xmm0, rax
	mov	edi, 2
	call	wides
	vxorpd	xmm0, xmm0, xmm0
	vucomisd	xmm0, QWORD PTR -16[rbp]
	jp	.L29
	vxorpd	xmm0, xmm0, xmm0
	vucomisd	xmm0, QWORD PTR -16[rbp]
	je	.L19
.L29:
	vmovsd	xmm0, QWORD PTR -24[rbp]
	vdivsd	xmm7, xmm0, QWORD PTR -16[rbp]
	vmovq	rax, xmm7
	vmovq	xmm0, rax
	mov	edi, 3
	call	wides
.L19:
	vmovsd	xmm3, QWORD PTR -24[rbp]
	vmovsd	xmm4, QWORD PTR -8[rbp]
	vfmadd132sd	xmm3, xmm4, QWORD PTR -16[rbp]
	vmovq	rax, xmm3
	vmovq	xmm0, rax
	mov	edi, 4
	call	wides
	vcvtsd2ss	xmm5, xmm5, QWORD PTR -24[rbp]
	vmovd	eax, xmm5
	vmovd	xmm0, eax
	mov	edi, 5
	call	narrows
	call	narrow
	vmovd	eax, xmm0
	mov	DWORD PTR -44[rbp], eax
	call	narrow
	vmovd	eax, xmm0
	mov	DWORD PTR -40[rbp], eax
	call	narrow
	vmovd	eax, xmm0
	mov	DWORD PTR -36[rbp], eax
	vmovss	xmm0, DWORD PTR -44[rbp]
	vaddss	xmm6, xmm0, DWORD PTR -40[rbp]
	vmovd	eax, xmm6
	vmovd	xmm0, eax
	mov	edi, 6
	call	narrows
	vmovss	xmm0, DWORD PTR -44[rbp]
	vmulss	xmm0, xmm0, DWORD PTR -40[rbp]
	vsubss	xmm7, xmm0, DWORD PTR -36[rbp]
	vmovd	eax, xmm7
	vmovd	xmm0, eax
	mov	edi, 7
	call	narrows
	vxorps	xmm0, xmm0, xmm0
	vucomiss	xmm0, DWORD PTR -40[rbp]
	jp	.L30
	vxorps	xmm0, xmm0, xmm0
	vucomiss	xmm0, DWORD PTR -40[rbp]
	je	.L21
.L30:
	vmovss	xmm0, DWORD PTR -44[rbp]
	vdivss	xmm3, xmm0, DWORD PTR -40[rbp]
	vmovd	eax, xmm3
	vmovd	xmm0, eax
	mov	edi, 8
	call	narrows
.L21:
	vmovss	xmm0, DWORD PTR -40[rbp]
	vmovss	xmm1, DWORD PTR .LC2[rip]
	vxorps	xmm0, xmm0, xmm1
	vmovss	xmm4, DWORD PTR -36[rbp]
	vfmadd132ss	xmm0, xmm4, DWORD PTR -44[rbp]
	vmovd	eax, xmm0
	vmovd	xmm0, eax
	mov	edi, 9
	call	narrows
	vmovsd	xmm0, QWORD PTR -16[rbp]
	vcomisd	xmm0, QWORD PTR -24[rbp]
	jbe	.L23
	mov	rax, QWORD PTR sums[rip+40]
	add	rax, 7
	mov	QWORD PTR sums[rip+40], rax
.L23:
	add	DWORD PTR -56[rbp], 1
.L18:
	cmp	DWORD PTR -56[rbp], 2999
	jle	.L25
	mov	DWORD PTR -52[rbp], 0
	jmp	.L26
.L27:
	mov	eax, DWORD PTR -52[rbp]
	cdqe
	lea	rdx, 0[0+rax*8]
	lea	rax, sums[rip]
	mov	rdx, QWORD PTR [rdx+rax]
	mov	eax, DWORD PTR -52[rbp]
	mov	esi, eax
	lea	rax, .LC3[rip]
	mov	rdi, rax
	mov	eax, 0
	call	printf@PLT
	add	DWORD PTR -52[rbp], 1
.L26:
	cmp	DWORD PTR -52[rbp], 9
	jle	.L27
	vmovsd	xmm0, QWORD PTR .LC4[rip]
	vmovsd	QWORD PTR -32[rbp], xmm0
	vmovsd	xmm0, QWORD PTR -32[rbp]
	vmovsd	xmm1, QWORD PTR .LC5[rip]
	vsubsd	xmm2, xmm0, xmm1
	vmovsd	xmm0, QWORD PTR -32[rbp]
	vmovsd	xmm1, QWORD PTR .LC6[rip]
	vdivsd	xmm5, xmm0, xmm1
	vmovq	rax, xmm5
	vmovsd	xmm0, QWORD PTR .LC7[rip]
	vmovsd	xmm1, xmm0, xmm0
	vmovq	xmm0, rax
	lea	rax, .LC8[rip]
	mov	rdi, rax
	mov	eax, 3
	call	printf@PLT
	vmovss	xmm0, DWORD PTR .LC9[rip]
	vmovss	DWORD PTR -48[rbp], xmm0
	vmovsd	xmm1, QWORD PTR -32[rbp]
	vmovsd	xmm0, QWORD PTR .LC10[rip]
	vmulsd	xmm1, xmm1, xmm0
	vmovsd	xmm0, QWORD PTR .LC11[rip]
	vmulsd	xmm0, xmm1, xmm0
	vcvtsd2ss	xmm0, xmm0, xmm0
	vcvtss2sd	xmm2, xmm0, xmm0
	vmovss	xmm0, DWORD PTR -48[rbp]
	vmovss	xmm1, DWORD PTR .LC12[rip]
	vdivss	xmm0, xmm0, xmm1
	vcvtss2sd	xmm6, xmm0, xmm0
	vmovq	rax, xmm6
	vmovsd	xmm1, xmm2, xmm2
	vmovq	xmm0, rax
	lea	rax, .LC13[rip]
	mov	rdi, rax
	mov	eax, 2
	call	printf@PLT
	mov	eax, 0
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE5:
	.size	main, .-main
	.section	.rodata
	.align 32
	.type	powers.1, @object
	.size	powers.1, 32
powers.1:
	.value	0
	.value	0
	.value	1
	.value	2
	.value	30
	.value	53
	.value	54
	.value	511
	.value	512
	.value	520
	.value	969
	.value	1022
	.value	1023
	.value	1024
	.value	1076
	.value	1534
	.align 16
	.type	powers.0, @object
	.size	powers.0, 16
powers.0:
	.string	""
	.string	""
	.ascii	"\001\002\f\030\031?@Fg~\177\200\227\276"
	.align 16
.LC2:
	.long	-2147483648
	.long	0
	.long	0
	.long	0
	.align 8
.LC4:
	.long	0
	.long	1048576
	.align 8
.LC5:
	.long	0
	.long	1572864
	.align 8
.LC6:
	.long	0
	.long	1074790400
	.align 8
.LC7:
	.long	3
	.long	0
	.align 4
.LC9:
	.long	8388608
	.align 8
.LC10:
	.long	0
	.long	2144337920
	.align 8
.LC11:
	.long	662132636
	.long	933325862
	.align 4
.LC12:
	.long	1073741824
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
