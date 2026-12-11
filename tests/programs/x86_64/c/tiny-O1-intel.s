	.file	"tiny.c"
	.intel_syntax noprefix
	.text
	.type	next, @function
next:
.LFB37:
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
	mov	QWORD PTR seed[rip], rax
	ret
	.cfi_endproc
.LFE37:
	.size	next, .-next
	.type	wide, @function
wide:
.LFB38:
	.cfi_startproc
	push	rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	call	next
	mov	rcx, rax
	shr	rcx, 60
	lea	rdx, powers.1[rip]
	movsx	rbx, WORD PTR [rdx+rcx*2]
	sal	rbx, 52
	mov	rdx, rax
	sal	rdx, 63
	or	rbx, rdx
	test	al, 2
	jne	.L6
	test	al, 4
	je	.L4
	shr	rax, 5
	and	eax, 7
	or	rbx, rax
.L4:
	vmovq	xmm0, rbx
	pop	rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L6:
	.cfi_restore_state
	call	next
	shr	rax, 12
	or	rbx, rax
	jmp	.L4
	.cfi_endproc
.LFE38:
	.size	wide, .-wide
	.type	narrow, @function
narrow:
.LFB39:
	.cfi_startproc
	push	rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	call	next
	mov	rdx, rax
	shr	rdx, 60
	lea	rcx, powers.0[rip]
	movzx	ebx, BYTE PTR [rcx+rdx]
	sal	ebx, 23
	mov	edx, eax
	sal	edx, 31
	or	ebx, edx
	test	al, 2
	jne	.L11
	test	al, 4
	je	.L9
	shr	rax, 5
	and	eax, 7
	or	ebx, eax
.L9:
	vmovd	xmm0, ebx
	pop	rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L11:
	.cfi_restore_state
	call	next
	shr	rax, 41
	or	ebx, eax
	jmp	.L9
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
	.text
	.globl	main
	.type	main, @function
main:
.LFB42:
	.cfi_startproc
	endbr64
	push	r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	push	rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	push	rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	sub	rsp, 32
	.cfi_def_cfa_offset 64
	mov	ebp, 3000
	jmp	.L19
.L21:
	mov	rdx, QWORD PTR sums[rip+24]
	mov	rax, rdx
	sal	rax, 5
	sub	rax, rdx
	vmovsd	xmm6, QWORD PTR 8[rsp]
	vdivsd	xmm1, xmm6, QWORD PTR 16[rsp]
	vmovq	rdx, xmm1
	add	rax, rdx
	mov	QWORD PTR sums[rip+24], rax
	jmp	.L13
.L22:
	mov	rdx, QWORD PTR sums[rip+64]
	mov	rax, rdx
	sal	rax, 5
	sub	rax, rdx
	vmovss	xmm2, DWORD PTR 24[rsp]
	vdivss	xmm1, xmm2, DWORD PTR 28[rsp]
	vmovd	edx, xmm1
	add	rax, rdx
	mov	QWORD PTR sums[rip+64], rax
	jmp	.L15
.L17:
	sub	ebp, 1
	je	.L27
.L19:
	call	wide
	vmovsd	QWORD PTR 8[rsp], xmm0
	call	wide
	vmovsd	QWORD PTR 16[rsp], xmm0
	call	wide
	mov	rdx, QWORD PTR sums[rip]
	mov	rax, rdx
	sal	rax, 5
	sub	rax, rdx
	vmovsd	xmm5, QWORD PTR 8[rsp]
	vmovsd	xmm3, QWORD PTR 16[rsp]
	vaddsd	xmm2, xmm5, xmm3
	vmovq	rdx, xmm2
	add	rax, rdx
	mov	QWORD PTR sums[rip], rax
	mov	rdx, QWORD PTR sums[rip+8]
	mov	rax, rdx
	sal	rax, 5
	sub	rax, rdx
	vsubsd	xmm7, xmm5, xmm3
	vmovq	rdx, xmm7
	add	rax, rdx
	mov	QWORD PTR sums[rip+8], rax
	mov	rdx, QWORD PTR sums[rip+16]
	mov	rax, rdx
	sal	rax, 5
	sub	rax, rdx
	vmulsd	xmm2, xmm3, xmm5
	vmovq	rdx, xmm2
	add	rax, rdx
	mov	QWORD PTR sums[rip+16], rax
	vxorpd	xmm6, xmm6, xmm6
	vucomisd	xmm3, xmm6
	jp	.L21
	jne	.L21
.L13:
	vmovsd	xmm7, QWORD PTR 8[rsp]
	vfmadd231sd	xmm0, xmm7, QWORD PTR 16[rsp]
	mov	rdx, QWORD PTR sums[rip+32]
	mov	rax, rdx
	sal	rax, 5
	sub	rax, rdx
	vmovq	rdi, xmm0
	add	rax, rdi
	mov	QWORD PTR sums[rip+32], rax
	mov	rax, QWORD PTR sums[rip+40]
	mov	rbx, rax
	sal	rbx, 5
	sub	rbx, rax
	vcvtsd2ss	xmm0, xmm7, xmm7
	vmovd	eax, xmm0
	add	rbx, rax
	mov	QWORD PTR sums[rip+40], rbx
	call	narrow
	vmovss	DWORD PTR 24[rsp], xmm0
	call	narrow
	vmovss	DWORD PTR 28[rsp], xmm0
	call	narrow
	mov	rdx, QWORD PTR sums[rip+48]
	mov	rax, rdx
	sal	rax, 5
	sub	rax, rdx
	vmovss	xmm6, DWORD PTR 24[rsp]
	vmovss	xmm4, DWORD PTR 28[rsp]
	vaddss	xmm1, xmm6, xmm4
	vmovd	edx, xmm1
	add	rax, rdx
	mov	QWORD PTR sums[rip+48], rax
	mov	rdx, QWORD PTR sums[rip+56]
	mov	rax, rdx
	sal	rax, 5
	sub	rax, rdx
	vmulss	xmm1, xmm4, xmm6
	vsubss	xmm1, xmm1, xmm0
	vmovd	edx, xmm1
	add	rax, rdx
	mov	QWORD PTR sums[rip+56], rax
	vxorps	xmm1, xmm1, xmm1
	vucomiss	xmm4, xmm1
	jp	.L22
	jne	.L22
.L15:
	vmovss	xmm2, DWORD PTR 24[rsp]
	vfnmadd132ss	xmm2, xmm0, DWORD PTR 28[rsp]
	mov	rcx, QWORD PTR sums[rip+72]
	mov	rax, rcx
	sal	rax, 5
	sub	rax, rcx
	mov	rdx, rax
	vmovd	eax, xmm2
	add	rax, rdx
	mov	QWORD PTR sums[rip+72], rax
	vmovsd	xmm6, QWORD PTR 16[rsp]
	vcomisd	xmm6, QWORD PTR 8[rsp]
	jbe	.L17
	add	rbx, 7
	mov	QWORD PTR sums[rip+40], rbx
	jmp	.L17
.L27:
	mov	ebx, 0
	lea	r12, sums[rip]
	lea	rbp, .LC2[rip]
.L20:
	mov	rcx, QWORD PTR [r12+rbx*8]
	mov	edx, ebx
	mov	rsi, rbp
	mov	edi, 2
	mov	eax, 0
	call	__printf_chk@PLT
	add	rbx, 1
	cmp	rbx, 10
	jne	.L20
	vmovsd	xmm2, QWORD PTR .LC3[rip]
	vmovsd	xmm1, QWORD PTR .LC4[rip]
	vmovsd	xmm0, QWORD PTR .LC5[rip]
	lea	rsi, .LC6[rip]
	mov	edi, 2
	mov	eax, 3
	call	__printf_chk@PLT
	vmovsd	xmm1, QWORD PTR .LC7[rip]
	vmovsd	xmm0, QWORD PTR .LC8[rip]
	lea	rsi, .LC9[rip]
	mov	edi, 2
	mov	eax, 2
	call	__printf_chk@PLT
	mov	eax, 0
	add	rsp, 32
	.cfi_def_cfa_offset 32
	pop	rbx
	.cfi_def_cfa_offset 24
	pop	rbp
	.cfi_def_cfa_offset 16
	pop	r12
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
