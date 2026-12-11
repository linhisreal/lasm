	.file	"tiny.c"
	.intel_syntax noprefix
	.text
	.p2align 4
	.type	wide, @function
wide:
.LFB38:
	.cfi_startproc
	mov	rdx, QWORD PTR seed[rip]
	mov	rax, rdx
	sal	rax, 13
	xor	rax, rdx
	mov	rdx, rax
	shr	rdx, 7
	xor	rdx, rax
	mov	rax, rdx
	sal	rax, 17
	xor	rax, rdx
	lea	rdx, powers.1[rip]
	mov	rcx, rax
	mov	QWORD PTR seed[rip], rax
	shr	rcx, 60
	movsx	rdx, WORD PTR [rdx+rcx*2]
	mov	rcx, rax
	sal	rcx, 63
	sal	rdx, 52
	or	rdx, rcx
	test	al, 2
	je	.L2
	mov	rcx, rax
	sal	rcx, 13
	xor	rax, rcx
	mov	rcx, rax
	shr	rcx, 7
	xor	rcx, rax
	mov	rax, rcx
	sal	rax, 17
	xor	rax, rcx
	mov	QWORD PTR seed[rip], rax
	shr	rax, 12
	or	rdx, rax
.L3:
	vmovq	xmm0, rdx
	ret
	.p2align 4,,10
	.p2align 3
.L2:
	test	al, 4
	je	.L3
	shr	rax, 5
	and	eax, 7
	or	rdx, rax
	vmovq	xmm0, rdx
	ret
	.cfi_endproc
.LFE38:
	.size	wide, .-wide
	.p2align 4
	.type	narrow, @function
narrow:
.LFB39:
	.cfi_startproc
	mov	rdx, QWORD PTR seed[rip]
	lea	rcx, powers.0[rip]
	mov	rax, rdx
	sal	rax, 13
	xor	rax, rdx
	mov	rdx, rax
	shr	rdx, 7
	xor	rdx, rax
	mov	rax, rdx
	sal	rax, 17
	xor	rax, rdx
	mov	rdx, rax
	mov	QWORD PTR seed[rip], rax
	shr	rdx, 60
	movzx	edx, BYTE PTR [rcx+rdx]
	mov	ecx, eax
	sal	ecx, 31
	sal	edx, 23
	or	edx, ecx
	test	al, 2
	je	.L9
	mov	rcx, rax
	sal	rcx, 13
	xor	rax, rcx
	mov	rcx, rax
	shr	rcx, 7
	xor	rcx, rax
	mov	rax, rcx
	sal	rax, 17
	xor	rax, rcx
	mov	QWORD PTR seed[rip], rax
	shr	rax, 41
	or	edx, eax
.L10:
	vmovd	xmm0, edx
	ret
	.p2align 4,,10
	.p2align 3
.L9:
	test	al, 4
	je	.L10
	shr	rax, 5
	and	eax, 7
	or	edx, eax
	vmovd	xmm0, edx
	ret
	.cfi_endproc
.LFE39:
	.size	narrow, .-narrow
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC2:
	.string	"%d %016llx\n"
.LC6:
	.string	"%g %g %g\n"
.LC9:
	.string	"%g %g\n"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB42:
	.cfi_startproc
	endbr64
	push	r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	vxorpd	xmm6, xmm6, xmm6
	push	r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	mov	r12d, 3000
	push	rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	push	rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	lea	rbx, sums[rip]
	sub	rsp, 8
	.cfi_def_cfa_offset 48
	mov	rbp, QWORD PTR sums[rip+16]
	mov	r11, QWORD PTR sums[rip+8]
	mov	r10, QWORD PTR sums[rip]
	mov	r9, QWORD PTR sums[rip+56]
	mov	rsi, QWORD PTR sums[rip+48]
	mov	r8, QWORD PTR sums[rip+32]
	mov	r13, QWORD PTR sums[rip+72]
	.p2align 4,,10
	.p2align 3
.L21:
	call	wide
	vmovsd	xmm2, xmm0, xmm0
	call	wide
	vmovsd	xmm3, xmm0, xmm0
	call	wide
	vaddsd	xmm7, xmm2, xmm3
	mov	rax, r10
	sal	rax, 5
	sub	rax, r10
	vmovq	rdx, xmm7
	vsubsd	xmm7, xmm2, xmm3
	lea	r10, [rax+rdx]
	mov	rax, r11
	sal	rax, 5
	mov	QWORD PTR [rbx], r10
	vmovq	rdx, xmm7
	sub	rax, r11
	vmulsd	xmm7, xmm2, xmm3
	lea	r11, [rax+rdx]
	mov	rax, rbp
	sal	rax, 5
	mov	QWORD PTR sums[rip+8], r11
	sub	rax, rbp
	vucomisd	xmm3, xmm6
	vmovq	rdx, xmm7
	lea	rbp, [rax+rdx]
	mov	QWORD PTR sums[rip+16], rbp
	jp	.L23
	je	.L15
.L23:
	vdivsd	xmm4, xmm2, xmm3
	mov	rdx, QWORD PTR sums[rip+24]
	mov	rax, rdx
	sal	rax, 5
	sub	rax, rdx
	vmovq	rdx, xmm4
	add	rax, rdx
	mov	QWORD PTR sums[rip+24], rax
.L15:
	vfmadd231sd	xmm0, xmm2, xmm3
	mov	rax, r8
	sal	rax, 5
	sub	rax, r8
	vmovq	r8, xmm0
	vcvtsd2ss	xmm0, xmm2, xmm2
	add	r8, rax
	mov	rax, QWORD PTR sums[rip+40]
	mov	QWORD PTR sums[rip+32], r8
	mov	rdi, rax
	sal	rdi, 5
	sub	rdi, rax
	vmovd	eax, xmm0
	add	rdi, rax
	mov	QWORD PTR sums[rip+40], rdi
	call	narrow
	vmovaps	xmm1, xmm0
	call	narrow
	vmovaps	xmm4, xmm0
	call	narrow
	vaddss	xmm5, xmm1, xmm4
	mov	rax, rsi
	mov	rdx, r9
	sal	rax, 5
	sal	rdx, 5
	sub	rax, rsi
	sub	rdx, r9
	vmovd	esi, xmm5
	vmulss	xmm5, xmm1, xmm4
	add	rsi, rax
	mov	QWORD PTR sums[rip+48], rsi
	vsubss	xmm5, xmm5, xmm0
	vmovd	eax, xmm5
	vxorps	xmm5, xmm5, xmm5
	vucomiss	xmm4, xmm5
	lea	r9, [rax+rdx]
	mov	QWORD PTR sums[rip+56], r9
	jp	.L24
	je	.L17
.L24:
	vdivss	xmm5, xmm1, xmm4
	mov	rdx, QWORD PTR sums[rip+64]
	mov	rax, rdx
	sal	rax, 5
	sub	rax, rdx
	vmovd	edx, xmm5
	add	rax, rdx
	mov	QWORD PTR sums[rip+64], rax
.L17:
	vfnmadd132ss	xmm1, xmm0, xmm4
	mov	rdx, r13
	sal	rdx, 5
	sub	rdx, r13
	vcomisd	xmm3, xmm2
	vmovd	eax, xmm1
	lea	r13, [rdx+rax]
	mov	QWORD PTR sums[rip+72], r13
	jbe	.L19
	add	rdi, 7
	mov	QWORD PTR sums[rip+40], rdi
.L19:
	sub	r12d, 1
	jne	.L21
	xor	ebp, ebp
	lea	r12, .LC2[rip]
	.p2align 4,,10
	.p2align 3
.L22:
	mov	rcx, QWORD PTR [rbx+rbp*8]
	mov	edx, ebp
	mov	rsi, r12
	mov	edi, 2
	xor	eax, eax
	add	rbp, 1
	call	__printf_chk@PLT
	cmp	rbp, 10
	jne	.L22
	vmovsd	xmm2, QWORD PTR .LC3[rip]
	vmovsd	xmm1, QWORD PTR .LC4[rip]
	lea	rsi, .LC6[rip]
	mov	edi, 2
	vmovsd	xmm0, QWORD PTR .LC5[rip]
	mov	eax, 3
	call	__printf_chk@PLT
	mov	edi, 2
	mov	eax, 2
	vmovsd	xmm1, QWORD PTR .LC7[rip]
	vmovsd	xmm0, QWORD PTR .LC8[rip]
	lea	rsi, .LC9[rip]
	call	__printf_chk@PLT
	add	rsp, 8
	.cfi_def_cfa_offset 40
	xor	eax, eax
	pop	rbx
	.cfi_def_cfa_offset 32
	pop	rbp
	.cfi_def_cfa_offset 24
	pop	r12
	.cfi_def_cfa_offset 16
	pop	r13
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE42:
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
