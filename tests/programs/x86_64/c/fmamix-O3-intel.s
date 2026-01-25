# exit: 0
	.file	"fmamix.c"
	.intel_syntax noprefix
	.text
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB21:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	xor	ecx, ecx
	lea	r10, as[rip]
	lea	r9, cs[rip]
	movabs	r11, -9218868437227405313
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	push	r15
	.cfi_offset 15, -24
	lea	r15, fb[rip]
	push	r14
	.cfi_offset 14, -32
	lea	r14, fa[rip]
	push	r13
	.cfi_offset 13, -40
	lea	r13, fc[rip]
	push	r12
	.cfi_offset 12, -48
	movabs	r12, -3689348814741910323
	push	rbx
	.cfi_offset 3, -56
	lea	rbx, bs[rip]
	and	rsp, -32
	sub	rsp, 64
	mov	rsi, QWORD PTR state[rip]
	vmovq	xmm4, QWORD PTR .LC0[rip]
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 56[rsp], rax
	xor	eax, eax
	vmovss	xmm3, DWORD PTR .LC1[rip]
	.p2align 4,,10
	.p2align 3
.L8:
	mov	rdx, rsi
	mov	DWORD PTR 28[rsp], ecx
	sal	rdx, 13
	xor	rdx, rsi
	mov	rax, rdx
	shr	rax, 7
	xor	rax, rdx
	mov	rsi, rax
	sal	rsi, 17
	xor	rsi, rax
	mov	rdi, rsi
	shr	rdi, 56
	mov	rax, rdi
	mul	r12
	shr	rdx, 6
	lea	rax, [rdx+rdx*4]
	mov	rdx, rsi
	sal	rax, 4
	sal	rdx, 13
	sub	rdi, rax
	mov	rax, rsi
	xor	rdx, rsi
	add	rdi, 983
	and	rax, r11
	sal	rdi, 52
	or	rdi, rax
	mov	rax, rdx
	shr	rax, 7
	mov	r8, rdi
	xor	rax, rdx
	mov	rsi, rax
	sal	rsi, 17
	xor	rsi, rax
	mov	rdi, rsi
	shr	rdi, 56
	mov	rax, rdi
	mul	r12
	shr	rdx, 6
	lea	rax, [rdx+rdx*4]
	mov	edx, 2863311531
	sal	rax, 4
	sub	rdi, rax
	mov	rax, rsi
	add	rdi, 983
	and	rax, r11
	sal	rdi, 52
	or	rdi, rax
	mov	eax, ecx
	imul	rax, rdx
	shr	rax, 33
	lea	edx, [rax+rax*2]
	mov	eax, ecx
	sub	eax, edx
	jne	.L2
	vmovq	xmm6, r8
	vmovq	xmm7, rdi
	vxorpd	xmm2, xmm6, xmm4
	vmulsd	xmm2, xmm2, xmm7
.L3:
	mov	rdx, rsi
	mov	QWORD PTR [rbx+rcx*8], rdi
	sal	rdx, 13
	mov	QWORD PTR [r10+rcx*8], r8
	xor	rdx, rsi
	mov	rax, rdx
	shr	rax, 7
	xor	rax, rdx
	mov	rsi, rax
	sal	rsi, 17
	xor	rsi, rax
	mov	rdi, rsi
	shr	rdi, 56
	mov	rax, rdi
	mul	r12
	shr	rdx, 5
	lea	rax, [rdx+rdx*4]
	mov	rdx, rsi
	sal	rax, 3
	sal	rdx, 13
	sub	rdi, rax
	mov	rax, rsi
	xor	rdx, rsi
	add	rdi, 1003
	and	rax, r11
	sal	rdi, 52
	or	rdi, rax
	mov	rax, rdx
	shr	rax, 7
	vmovq	xmm6, rdi
	xor	rax, rdx
	vcvtsd2ss	xmm0, xmm6, xmm6
	mov	rsi, rax
	sal	rsi, 17
	xor	rsi, rax
	mov	r8, rsi
	shr	r8, 56
	mov	rax, r8
	mul	r12
	shr	rdx, 5
	lea	rax, [rdx+rdx*4]
	sal	rax, 3
	sub	r8, rax
	mov	rax, rsi
	add	r8, 1003
	and	rax, r11
	sal	r8, 52
	or	r8, rax
	vmovq	xmm7, r8
	vcvtsd2ss	xmm1, xmm7, xmm7
	test	BYTE PTR 28[rsp], 1
	je	.L5
	mov	rdx, rsi
	vmovss	DWORD PTR [r14+rcx*4], xmm0
	sal	rdx, 13
	vmovsd	QWORD PTR [r9+rcx*8], xmm2
	xor	rdx, rsi
	vmovss	DWORD PTR [r15+rcx*4], xmm1
	mov	rax, rdx
	shr	rax, 7
	xor	rax, rdx
	mov	rsi, rax
	sal	rsi, 17
	xor	rsi, rax
	movabs	rax, 2951479051793528259
	mov	rdx, rsi
	mov	rdi, rsi
	shr	rdx, 58
	shr	rdi, 56
	mul	rdx
	mov	rax, rdx
	and	rdx, -4
	shr	rax, 2
	add	rdx, rax
	lea	rax, [rdx+rdx*4]
	sal	rax, 2
	sub	rdi, rax
	mov	rax, rsi
	add	rdi, 973
	and	rax, r11
	sal	rdi, 52
	or	rdi, rax
	vmovq	xmm5, rdi
	vcvtsd2ss	xmm0, xmm5, xmm5
	vmovss	DWORD PTR 0[r13+rcx*4], xmm0
	add	rcx, 1
	cmp	rcx, 600
	jne	.L8
.L7:
	mov	QWORD PTR state[rip], rsi
	xor	eax, eax
	vxorpd	xmm3, xmm3, xmm3
	movabs	rcx, -3750763034362895579
	movabs	rdx, 1099511628211
	.p2align 4,,10
	.p2align 3
.L9:
	vmovsd	xmm0, QWORD PTR [rbx+rax*2]
	vmovsd	xmm2, QWORD PTR [r10+rax*2]
	vmovsd	xmm1, QWORD PTR [r9+rax*2]
	vmovss	xmm4, DWORD PTR 0[r13+rax]
	vmovsd	xmm5, xmm0, xmm0
	vfmadd132sd	xmm5, xmm1, xmm2
	vfnmadd231sd	xmm1, xmm0, xmm2
	vfmadd132sd	xmm0, xmm3, xmm2
	vmovss	xmm2, DWORD PTR [r15+rax]
	vfmadd132ss	xmm2, xmm4, DWORD PTR [r14+rax]
	add	rax, 4
	vmovq	rsi, xmm5
	vmovq	rdi, xmm1
	xor	rcx, rsi
	vmovd	esi, xmm2
	imul	rcx, rdx
	xor	rcx, rdi
	vmovq	rdi, xmm0
	imul	rcx, rdx
	xor	rcx, rdi
	imul	rcx, rdx
	xor	rcx, rsi
	imul	rcx, rdx
	cmp	rax, 2400
	jne	.L9
	mov	BYTE PTR 55[rsp], 10
	mov	esi, 22
	lea	r8, 32[rsp]
	movabs	r11, -3689348814741910323
	.p2align 4,,10
	.p2align 3
.L10:
	mov	rax, rcx
	mul	r11
	mov	rax, rcx
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR [r8+rsi], al
	mov	rax, rcx
	mov	rcx, rdx
	mov	rdx, rsi
	sub	rsi, 1
	cmp	rax, 9
	ja	.L10
	mov	ecx, 24
	mov	eax, 1
	movsx	rsi, edx
	sub	ecx, edx
	add	rsi, r8
	mov	rdi, rax
	movsx	rdx, ecx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	vbroadcastsd	ymm1, QWORD PTR .LC4[rip]
	xor	eax, eax
	.p2align 4,,10
	.p2align 3
.L11:
	vmulpd	ymm0, ymm1, YMMWORD PTR [r9+rax]
	vmovapd	ymm3, YMMWORD PTR [r10+rax]
	vfmadd231pd	ymm0, ymm3, YMMWORD PTR [rbx+rax]
	vmovapd	YMMWORD PTR [r9+rax], ymm0
	add	rax, 32
	cmp	rax, 4800
	jne	.L11
	lea	rax, cs[rip]
	xor	ecx, ecx
	movabs	rdx, 1099511628211
	lea	rsi, 4800[rax]
	.p2align 4,,10
	.p2align 3
.L12:
	xor	rcx, QWORD PTR [rax]
	add	rax, 8
	imul	rcx, rdx
	cmp	rax, rsi
	jne	.L12
	mov	BYTE PTR 55[rsp], 10
	mov	esi, 22
	movabs	r9, -3689348814741910323
	.p2align 4,,10
	.p2align 3
.L13:
	mov	rax, rcx
	mul	r9
	mov	rax, rcx
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR [r8+rsi], al
	mov	rax, rcx
	mov	rcx, rdx
	mov	rdx, rsi
	sub	rsi, 1
	cmp	rax, 9
	ja	.L13
	movsx	rcx, edx
	mov	eax, 1
	lea	rsi, [r8+rcx]
	mov	ecx, 24
	mov	rdi, rax
	sub	ecx, edx
	movsx	rdx, ecx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rax, QWORD PTR 56[rsp]
	sub	rax, QWORD PTR fs:40
	jne	.L26
	xor	eax, eax
	vzeroupper
	lea	rsp, -40[rbp]
	pop	rbx
	pop	r12
	pop	r13
	pop	r14
	pop	r15
	pop	rbp
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	ret
	.p2align 4,,10
	.p2align 3
.L5:
	.cfi_restore_state
	vmovss	DWORD PTR [r14+rcx*4], xmm0
	vxorps	xmm0, xmm0, xmm3
	vmulss	xmm0, xmm0, xmm1
	vmovsd	QWORD PTR [r9+rcx*8], xmm2
	vmovss	DWORD PTR [r15+rcx*4], xmm1
	vmovss	DWORD PTR 0[r13+rcx*4], xmm0
	add	rcx, 1
	cmp	rcx, 600
	jne	.L8
	jmp	.L7
	.p2align 4,,10
	.p2align 3
.L2:
	cmp	eax, 1
	mov	edx, 180
	mov	eax, 8
	cmovne	rax, rdx
	mov	edx, 1019
	mov	QWORD PTR 8[rsp], rax
	mov	eax, 933
	cmovne	rdx, rax
	mov	rax, rsi
	sal	rax, 13
	xor	rax, rsi
	mov	QWORD PTR 16[rsp], rdx
	xor	edx, edx
	mov	rsi, rax
	shr	rsi, 7
	xor	rax, rsi
	mov	rsi, rax
	sal	rsi, 17
	xor	rsi, rax
	mov	rax, rsi
	shr	rax, 56
	div	QWORD PTR 8[rsp]
	mov	rax, QWORD PTR 16[rsp]
	add	rdx, rax
	mov	rax, rsi
	sal	rdx, 52
	and	rax, r11
	or	rdx, rax
	vmovq	xmm2, rdx
	jmp	.L3
.L26:
	vzeroupper
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE21:
	.size	main, .-main
	.local	fc
	.comm	fc,2400,32
	.local	fb
	.comm	fb,2400,32
	.local	fa
	.comm	fa,2400,32
	.local	cs
	.comm	cs,4800,32
	.local	bs
	.comm	bs,4800,32
	.local	as
	.comm	as,4800,32
	.data
	.align 8
	.type	state, @object
	.size	state, 8
state:
	.quad	-7046029254386353131
	.section	.rodata.cst16,"aM",@progbits,16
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
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC4:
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
