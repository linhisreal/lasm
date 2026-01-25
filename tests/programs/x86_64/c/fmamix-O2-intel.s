# exit: 0
	.file	"fmamix.c"
	.intel_syntax noprefix
	.text
	.p2align 4
	.type	print_num, @function
print_num:
.LFB16:
	.cfi_startproc
	sub	rsp, 40
	.cfi_def_cfa_offset 48
	mov	rcx, rdi
	movabs	r9, -3689348814741910323
	mov	edi, 22
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 24[rsp], rax
	xor	eax, eax
	mov	BYTE PTR 23[rsp], 10
	mov	rsi, rsp
	.p2align 4,,10
	.p2align 3
.L2:
	mov	rax, rcx
	mul	r9
	mov	rax, rcx
	shr	rdx, 3
	lea	r8, [rdx+rdx*4]
	add	r8, r8
	sub	rax, r8
	mov	r8, rdi
	add	eax, 48
	mov	BYTE PTR [rsi+rdi], al
	mov	rax, rcx
	sub	rdi, 1
	mov	rcx, rdx
	cmp	rax, 9
	ja	.L2
	movsx	rdx, r8d
	mov	eax, 1
	add	rsi, rdx
	mov	edx, 24
	mov	rdi, rax
	sub	edx, r8d
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rax, QWORD PTR 24[rsp]
	sub	rax, QWORD PTR fs:40
	jne	.L8
	add	rsp, 40
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L8:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE16:
	.size	print_num, .-print_num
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
	lea	r11, fc[rip]
	movabs	r10, -3689348814741910323
	movabs	r9, -9218868437227405313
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
	lea	r13, as[rip]
	push	r12
	.cfi_offset 12, -48
	lea	r12, bs[rip]
	push	rbx
	.cfi_offset 3, -56
	lea	rbx, cs[rip]
	and	rsp, -32
	sub	rsp, 32
	mov	rdi, QWORD PTR state[rip]
	vmovq	xmm5, QWORD PTR .LC0[rip]
	vmovss	xmm4, DWORD PTR .LC1[rip]
	jmp	.L15
	.p2align 4,,10
	.p2align 3
.L27:
	vmovq	xmm6, r8
	vxorpd	xmm2, xmm6, xmm5
	vmovq	xmm6, rdi
	vmulsd	xmm2, xmm2, xmm6
.L11:
	mov	rdx, rsi
	mov	QWORD PTR [r12+rcx*8], rdi
	sal	rdx, 13
	mov	QWORD PTR 0[r13+rcx*8], r8
	xor	rdx, rsi
	mov	rax, rdx
	shr	rax, 7
	xor	rax, rdx
	mov	rdi, rax
	sal	rdi, 17
	xor	rdi, rax
	mov	rsi, rdi
	shr	rsi, 56
	mov	rax, rsi
	mul	r10
	shr	rdx, 5
	lea	rax, [rdx+rdx*4]
	mov	rdx, rdi
	sal	rax, 3
	sal	rdx, 13
	sub	rsi, rax
	mov	rax, rdi
	xor	rdx, rdi
	add	rsi, 1003
	and	rax, r9
	sal	rsi, 52
	or	rsi, rax
	mov	rax, rdx
	shr	rax, 7
	vmovq	xmm7, rsi
	xor	rax, rdx
	vcvtsd2ss	xmm1, xmm7, xmm7
	mov	rdi, rax
	sal	rdi, 17
	xor	rdi, rax
	mov	r8, rdi
	shr	r8, 56
	mov	rax, r8
	mul	r10
	shr	rdx, 5
	lea	rax, [rdx+rdx*4]
	sal	rax, 3
	sub	r8, rax
	mov	rax, rdi
	add	r8, 1003
	and	rax, r9
	sal	r8, 52
	or	r8, rax
	vmovq	xmm7, r8
	vcvtsd2ss	xmm0, xmm7, xmm7
	test	BYTE PTR 28[rsp], 1
	jne	.L25
	vxorps	xmm3, xmm1, xmm4
	vmulss	xmm3, xmm3, xmm0
.L14:
	vmovsd	QWORD PTR [rbx+rcx*8], xmm2
	vmovss	DWORD PTR [r14+rcx*4], xmm1
	vmovss	DWORD PTR [r15+rcx*4], xmm0
	vmovss	DWORD PTR [r11+rcx*4], xmm3
	add	rcx, 1
	cmp	rcx, 600
	je	.L26
.L15:
	mov	rdx, rdi
	mov	DWORD PTR 28[rsp], ecx
	sal	rdx, 13
	xor	rdx, rdi
	mov	rax, rdx
	shr	rax, 7
	xor	rax, rdx
	mov	rsi, rax
	sal	rsi, 17
	xor	rsi, rax
	mov	rdi, rsi
	shr	rdi, 56
	mov	rax, rdi
	mul	r10
	shr	rdx, 6
	lea	rax, [rdx+rdx*4]
	mov	rdx, rsi
	sal	rax, 4
	sal	rdx, 13
	sub	rdi, rax
	mov	rax, rsi
	xor	rdx, rsi
	add	rdi, 983
	and	rax, r9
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
	mul	r10
	shr	rdx, 6
	lea	rax, [rdx+rdx*4]
	mov	edx, 2863311531
	sal	rax, 4
	sub	rdi, rax
	mov	rax, rsi
	add	rdi, 983
	and	rax, r9
	sal	rdi, 52
	or	rdi, rax
	mov	eax, ecx
	imul	rax, rdx
	shr	rax, 33
	lea	edx, [rax+rax*2]
	mov	eax, ecx
	sub	eax, edx
	je	.L27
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
	and	rax, r9
	or	rdx, rax
	vmovq	xmm2, rdx
	jmp	.L11
	.p2align 4,,10
	.p2align 3
.L25:
	mov	rdx, rdi
	sal	rdx, 13
	xor	rdx, rdi
	mov	rax, rdx
	shr	rax, 7
	xor	rax, rdx
	mov	rdi, rax
	sal	rdi, 17
	xor	rdi, rax
	movabs	rax, 2951479051793528259
	mov	rdx, rdi
	mov	r8, rdi
	shr	rdx, 58
	shr	r8, 56
	mul	rdx
	mov	rax, rdx
	and	rdx, -4
	shr	rax, 2
	add	rdx, rax
	lea	rax, [rdx+rdx*4]
	sal	rax, 2
	sub	r8, rax
	mov	rax, rdi
	add	r8, 973
	and	rax, r9
	sal	r8, 52
	or	r8, rax
	vmovq	xmm7, r8
	vcvtsd2ss	xmm3, xmm7, xmm7
	jmp	.L14
.L26:
	mov	QWORD PTR state[rip], rdi
	xor	edx, edx
	vxorpd	xmm3, xmm3, xmm3
	movabs	rax, -3750763034362895579
	movabs	rcx, 1099511628211
	.p2align 4,,10
	.p2align 3
.L16:
	vmovsd	xmm0, QWORD PTR [r12+rdx*2]
	vmovsd	xmm2, QWORD PTR 0[r13+rdx*2]
	vmovsd	xmm1, QWORD PTR [rbx+rdx*2]
	vmovss	xmm5, DWORD PTR [r11+rdx]
	vmovsd	xmm6, xmm0, xmm0
	vfmadd132sd	xmm6, xmm1, xmm2
	vfnmadd231sd	xmm1, xmm0, xmm2
	vfmadd132sd	xmm0, xmm3, xmm2
	vmovss	xmm2, DWORD PTR [r15+rdx]
	vfmadd132ss	xmm2, xmm5, DWORD PTR [r14+rdx]
	add	rdx, 4
	vmovq	rsi, xmm6
	xor	rax, rsi
	vmovq	rsi, xmm1
	imul	rax, rcx
	xor	rax, rsi
	vmovq	rsi, xmm0
	imul	rax, rcx
	xor	rax, rsi
	vmovd	esi, xmm2
	imul	rax, rcx
	xor	rax, rsi
	imul	rax, rcx
	cmp	rdx, 2400
	jne	.L16
	mov	rdi, rax
	call	print_num
	xor	eax, eax
	vbroadcastsd	ymm1, QWORD PTR .LC4[rip]
	.p2align 4,,10
	.p2align 3
.L17:
	vmulpd	ymm0, ymm1, YMMWORD PTR [rbx+rax]
	vmovapd	ymm4, YMMWORD PTR 0[r13+rax]
	vfmadd231pd	ymm0, ymm4, YMMWORD PTR [r12+rax]
	vmovapd	YMMWORD PTR [rbx+rax], ymm0
	add	rax, 32
	cmp	rax, 4800
	jne	.L17
	lea	rax, cs[rip]
	xor	edi, edi
	movabs	rdx, 1099511628211
	lea	rcx, 4800[rax]
	.p2align 4,,10
	.p2align 3
.L18:
	xor	rdi, QWORD PTR [rax]
	add	rax, 8
	imul	rdi, rdx
	cmp	rax, rcx
	jne	.L18
	vzeroupper
	call	print_num
	lea	rsp, -40[rbp]
	xor	eax, eax
	pop	rbx
	pop	r12
	pop	r13
	pop	r14
	pop	r15
	pop	rbp
	.cfi_def_cfa 7, 8
	ret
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
