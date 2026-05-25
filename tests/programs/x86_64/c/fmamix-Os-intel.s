# exit: 0
	.file	"fmamix.c"
	.intel_syntax noprefix
	.text
	.type	print_num, @function
print_num:
.LFB16:
	.cfi_startproc
	sub	rsp, 40
	.cfi_def_cfa_offset 48
	mov	ecx, 22
	mov	r9d, 10
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 24[rsp], rax
	xor	eax, eax
	mov	BYTE PTR 23[rsp], 10
.L2:
	mov	rax, rdi
	xor	edx, edx
	mov	r8, rcx
	mov	rsi, rsp
	div	r9
	add	edx, 48
	mov	BYTE PTR [rsp+rcx], dl
	mov	rdx, rdi
	dec	rcx
	mov	rdi, rax
	cmp	rdx, 9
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
	je	.L3
	call	__stack_chk_fail@PLT
.L3:
	add	rsp, 40
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE16:
	.size	print_num, .-print_num
	.type	pick, @function
pick:
.LFB18:
	.cfi_startproc
	mov	rax, QWORD PTR state[rip]
	lea	esi, [rdi+rdi]
	movsx	rdi, edi
	movsx	rsi, esi
	mov	rdx, rax
	sal	rdx, 13
	xor	rdx, rax
	mov	rax, rdx
	shr	rax, 7
	xor	rax, rdx
	xor	edx, edx
	mov	rcx, rax
	sal	rcx, 17
	xor	rcx, rax
	mov	rax, rcx
	mov	QWORD PTR state[rip], rcx
	shr	rax, 56
	div	rsi
	sub	rdx, rdi
	lea	rax, 1023[rdx]
	movabs	rdx, -9218868437227405313
	sal	rax, 52
	and	rcx, rdx
	or	rax, rcx
	vmovq	xmm0, rax
	ret
	.cfi_endproc
.LFE18:
	.size	pick, .-pick
	.section	.text.startup,"ax",@progbits
	.globl	main
	.type	main, @function
main:
.LFB21:
	.cfi_startproc
	endbr64
	vmovq	xmm3, QWORD PTR .LC0[rip]
	push	r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	xor	r10d, r10d
	vmovss	xmm4, DWORD PTR .LC1[rip]
	push	rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	lea	rbp, bs[rip]
	push	rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	lea	rbx, as[rip]
.L14:
	mov	edi, 40
	mov	r11d, r10d
	call	pick
	mov	edi, 40
	vmovsd	xmm1, xmm0, xmm0
	vmovsd	QWORD PTR [rbx+r10*8], xmm0
	call	pick
	mov	eax, r10d
	mov	ecx, 3
	cdq
	vmovsd	QWORD PTR 0[rbp+r10*8], xmm0
	idiv	ecx
	test	edx, edx
	jne	.L9
	vxorpd	xmm1, xmm1, xmm3
	vmulsd	xmm0, xmm1, xmm0
	jmp	.L10
.L9:
	dec	edx
	mov	edi, 90
	mov	eax, 4
	cmove	edi, eax
	call	pick
.L10:
	mov	edi, 20
	lea	r12, cs[rip]
	lea	r8, fa[rip]
	vmovsd	QWORD PTR [r12+r10*8], xmm0
	lea	r9, fb[rip]
	call	pick
	mov	edi, 20
	vcvtsd2ss	xmm1, xmm0, xmm0
	vmovss	DWORD PTR [r8+r10*4], xmm1
	call	pick
	and	r11d, 1
	vcvtsd2ss	xmm2, xmm0, xmm0
	vmovss	DWORD PTR [r9+r10*4], xmm2
	je	.L12
	mov	edi, 50
	call	pick
	vcvtsd2ss	xmm0, xmm0, xmm0
	jmp	.L13
.L12:
	vxorps	xmm0, xmm1, xmm4
	vmulss	xmm0, xmm0, xmm2
.L13:
	lea	rcx, fc[rip]
	vmovss	DWORD PTR [rcx+r10*4], xmm0
	inc	r10
	cmp	r10, 600
	jne	.L14
	movabs	rdi, -3750763034362895579
	xor	eax, eax
	vxorpd	xmm3, xmm3, xmm3
	movabs	rdx, 1099511628211
.L15:
	vmovsd	xmm0, QWORD PTR 0[rbp+rax*2]
	vmovsd	xmm2, QWORD PTR [rbx+rax*2]
	vmovsd	xmm1, QWORD PTR [r12+rax*2]
	vmovss	xmm6, DWORD PTR [rcx+rax]
	vmovsd	xmm5, xmm0, xmm0
	vfmadd132sd	xmm5, xmm1, xmm2
	vfnmadd231sd	xmm1, xmm0, xmm2
	vfmadd132sd	xmm0, xmm3, xmm2
	vmovss	xmm2, DWORD PTR [r9+rax]
	vfmadd132ss	xmm2, xmm6, DWORD PTR [r8+rax]
	add	rax, 4
	vmovq	rsi, xmm5
	xor	rdi, rsi
	vmovq	rsi, xmm1
	imul	rdi, rdx
	xor	rdi, rsi
	vmovq	rsi, xmm0
	imul	rdi, rdx
	xor	rdi, rsi
	vmovd	esi, xmm2
	imul	rdi, rdx
	xor	rdi, rsi
	imul	rdi, rdx
	cmp	rax, 2400
	jne	.L15
	call	print_num
	vmovsd	xmm1, QWORD PTR .LC3[rip]
	xor	eax, eax
.L16:
	vmulsd	xmm0, xmm1, QWORD PTR [r12+rax]
	vmovsd	xmm7, QWORD PTR 0[rbp+rax]
	vfmadd231sd	xmm0, xmm7, QWORD PTR [rbx+rax]
	vmovsd	QWORD PTR [r12+rax], xmm0
	add	rax, 8
	cmp	rax, 4800
	jne	.L16
	lea	rax, cs[rip]
	xor	edi, edi
	movabs	rcx, 1099511628211
	lea	rdx, 4800[rax]
.L17:
	xor	rdi, QWORD PTR [rax]
	add	rax, 8
	imul	rdi, rcx
	cmp	rdx, rax
	jne	.L17
	call	print_num
	pop	rbx
	.cfi_def_cfa_offset 24
	xor	eax, eax
	pop	rbp
	.cfi_def_cfa_offset 16
	pop	r12
	.cfi_def_cfa_offset 8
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
