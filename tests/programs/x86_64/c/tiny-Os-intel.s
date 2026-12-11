	.file	"tiny.c"
	.intel_syntax noprefix
	.text
	.type	next, @function
next:
.LFB27:
	.cfi_startproc
	vmovq	xmm1, QWORD PTR seed[rip]
	vpsllq	xmm0, xmm1, 13
	vpxor	xmm0, xmm0, xmm1
	vpsrlq	xmm1, xmm0, 7
	vpxor	xmm1, xmm1, xmm0
	vpsllq	xmm0, xmm1, 17
	vpxor	xmm0, xmm0, xmm1
	vmovq	rax, xmm0
	vmovq	QWORD PTR seed[rip], xmm0
	ret
	.cfi_endproc
.LFE27:
	.size	next, .-next
	.type	wide, @function
wide:
.LFB28:
	.cfi_startproc
	push	rdx
	.cfi_def_cfa_offset 16
	lea	rdx, powers.1[rip]
	call	next
	mov	rcx, rax
	shr	rcx, 60
	movsx	rdx, WORD PTR [rdx+rcx*2]
	mov	rcx, rax
	sal	rcx, 63
	sal	rdx, 52
	or	rdx, rcx
	test	al, 2
	je	.L3
	call	next
	shr	rax, 12
	jmp	.L9
.L3:
	test	al, 4
	je	.L4
	shr	rax, 5
	and	eax, 7
.L9:
	or	rdx, rax
.L4:
	vmovq	xmm0, rdx
	pop	rax
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE28:
	.size	wide, .-wide
	.type	narrow, @function
narrow:
.LFB29:
	.cfi_startproc
	push	rdx
	.cfi_def_cfa_offset 16
	lea	rcx, powers.0[rip]
	call	next
	mov	rdx, rax
	shr	rdx, 60
	movzx	edx, BYTE PTR [rcx+rdx]
	mov	ecx, eax
	sal	ecx, 31
	sal	edx, 23
	or	edx, ecx
	test	al, 2
	je	.L12
	call	next
	shr	rax, 41
	jmp	.L18
.L12:
	test	al, 4
	je	.L13
	shr	rax, 5
	and	eax, 7
.L18:
	or	edx, eax
.L13:
	vmovd	xmm0, edx
	pop	rax
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE29:
	.size	narrow, .-narrow
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC2:
	.string	"%d %016llx\n"
.LC6:
	.string	"%g %g %g\n"
.LC9:
	.string	"%g %g\n"
	.section	.text.startup,"ax",@progbits
	.globl	main
	.type	main, @function
main:
.LFB32:
	.cfi_startproc
	endbr64
	push	r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	mov	edi, 3000
	push	rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	push	rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	lea	rbx, sums[rip]
.L26:
	call	wide
	vmovsd	xmm3, xmm0, xmm0
	call	wide
	vmovsd	xmm4, xmm0, xmm0
	call	wide
	vaddsd	xmm6, xmm3, xmm4
	vsubsd	xmm7, xmm3, xmm4
	vxorpd	xmm1, xmm1, xmm1
	imul	rax, QWORD PTR [rbx], 31
	vmovq	rdx, xmm6
	vmulsd	xmm6, xmm3, xmm4
	add	rax, rdx
	vmovq	rdx, xmm7
	mov	QWORD PTR [rbx], rax
	imul	rax, QWORD PTR sums[rip+8], 31
	add	rax, rdx
	mov	QWORD PTR sums[rip+8], rax
	imul	rax, QWORD PTR sums[rip+16], 31
	vmovq	rdx, xmm6
	add	rax, rdx
	vucomisd	xmm4, xmm1
	mov	QWORD PTR sums[rip+16], rax
	jp	.L28
	je	.L20
.L28:
	vdivsd	xmm7, xmm3, xmm4
	imul	rax, QWORD PTR sums[rip+24], 31
	vmovq	rdx, xmm7
	add	rax, rdx
	mov	QWORD PTR sums[rip+24], rax
.L20:
	vfmadd231sd	xmm0, xmm3, xmm4
	imul	rax, QWORD PTR sums[rip+32], 31
	imul	rsi, QWORD PTR sums[rip+40], 31
	vmovq	rcx, xmm0
	vcvtsd2ss	xmm0, xmm3, xmm3
	add	rax, rcx
	mov	QWORD PTR sums[rip+32], rax
	vmovd	eax, xmm0
	add	rsi, rax
	mov	QWORD PTR sums[rip+40], rsi
	call	narrow
	vmovaps	xmm2, xmm0
	call	narrow
	vmovaps	xmm5, xmm0
	call	narrow
	vaddss	xmm1, xmm2, xmm5
	imul	rax, QWORD PTR sums[rip+48], 31
	vmovd	edx, xmm1
	vmulss	xmm1, xmm2, xmm5
	add	rax, rdx
	imul	rdx, QWORD PTR sums[rip+56], 31
	mov	QWORD PTR sums[rip+48], rax
	vsubss	xmm1, xmm1, xmm0
	vmovd	eax, xmm1
	vxorps	xmm1, xmm1, xmm1
	add	rax, rdx
	vucomiss	xmm5, xmm1
	mov	QWORD PTR sums[rip+56], rax
	jp	.L29
	je	.L22
.L29:
	vdivss	xmm1, xmm2, xmm5
	imul	rax, QWORD PTR sums[rip+64], 31
	vmovd	edx, xmm1
	add	rax, rdx
	mov	QWORD PTR sums[rip+64], rax
.L22:
	vfnmadd132ss	xmm2, xmm0, xmm5
	imul	rdx, QWORD PTR sums[rip+72], 31
	vmovd	eax, xmm2
	add	rax, rdx
	vcomisd	xmm4, xmm3
	mov	QWORD PTR sums[rip+72], rax
	jbe	.L24
	add	rsi, 7
	mov	QWORD PTR sums[rip+40], rsi
.L24:
	dec	edi
	jne	.L26
	xor	ebp, ebp
	lea	r12, .LC2[rip]
.L27:
	mov	rcx, QWORD PTR [rbx+rbp*8]
	mov	edx, ebp
	mov	rsi, r12
	mov	edi, 2
	xor	eax, eax
	inc	rbp
	call	__printf_chk@PLT
	cmp	rbp, 10
	jne	.L27
	vmovsd	xmm2, QWORD PTR .LC3[rip]
	lea	rsi, .LC6[rip]
	mov	al, 3
	vmovsd	xmm1, QWORD PTR .LC4[rip]
	vmovsd	xmm0, QWORD PTR .LC5[rip]
	mov	edi, 2
	call	__printf_chk@PLT
	vmovsd	xmm1, QWORD PTR .LC7[rip]
	mov	edi, 2
	mov	al, 2
	vmovsd	xmm0, QWORD PTR .LC8[rip]
	lea	rsi, .LC9[rip]
	call	__printf_chk@PLT
	pop	rbx
	.cfi_def_cfa_offset 24
	xor	eax, eax
	pop	rbp
	.cfi_def_cfa_offset 16
	pop	r12
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE32:
	.size	main, .-main
	.section	.rodata
	.align 16
	.type	powers.0, @object
	.size	powers.0, 16
powers.0:
	.string	""
	.string	""
	.ascii	"\001\002\f\030\031?@Fg~\177\200\227\276"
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
	.local	sums
	.comm	sums,80,32
	.data
	.align 8
	.type	seed, @object
	.size	seed, 8
seed:
	.quad	88172645463325252
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC3:
	.long	0
	.long	-2146959360
	.align 8
.LC4:
	.long	3
	.long	0
	.align 8
.LC5:
	.long	0
	.long	262144
	.align 8
.LC7:
	.long	0
	.long	933325856
	.align 8
.LC8:
	.long	0
	.long	939524096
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
