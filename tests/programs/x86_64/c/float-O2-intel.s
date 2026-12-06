# exit: 4
	.file	"float.c"
	.intel_syntax noprefix
	.text
	.p2align 4
	.type	print_num, @function
print_num:
.LFB2:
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
	jne	.L7
	add	rsp, 40
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L7:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE2:
	.size	print_num, .-print_num
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB6:
	.cfi_startproc
	endbr64
	push	rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	xor	eax, eax
	pxor	xmm1, xmm1
	lea	rbx, dv[rip]
	.p2align 4,,10
	.p2align 3
.L9:
	movsx	rdx, eax
	add	eax, 1
	movsd	xmm0, QWORD PTR [rbx+rdx*8]
	movsd	xmm2, QWORD PTR [rbx+rdx*8]
	mulsd	xmm0, xmm2
	addsd	xmm1, xmm0
	cmp	eax, 5
	jne	.L9
	movq	rdi, xmm1
	call	print_num
	movss	xmm2, DWORD PTR .LC2[rip]
	xor	eax, eax
	pxor	xmm1, xmm1
	lea	rcx, fv[rip]
.L10:
	movsx	rdx, eax
	add	eax, 1
	movss	xmm0, DWORD PTR [rcx+rdx*4]
	divss	xmm0, xmm2
	addss	xmm1, xmm0
	cmp	eax, 4
	jne	.L10
	movd	edi, xmm1
	call	print_num
	movsd	xmm1, QWORD PTR dv[rip+16]
	movapd	xmm0, xmm1
	addsd	xmm0, xmm1
	subsd	xmm0, QWORD PTR .LC3[rip]
	mulsd	xmm0, xmm1
	addsd	xmm0, QWORD PTR .LC4[rip]
	divsd	xmm0, QWORD PTR .LC5[rip]
	movq	rdi, xmm0
	call	print_num
	movsd	xmm0, QWORD PTR dv[rip+24]
	pxor	xmm1, xmm1
	ucomisd	xmm1, xmm0
	ja	.L32
	sqrtsd	xmm0, xmm0
.L13:
	movq	rdi, xmm0
	call	print_num
	movss	xmm0, DWORD PTR fv[rip+4]
	pxor	xmm1, xmm1
	ucomiss	xmm1, xmm0
	ja	.L33
	sqrtss	xmm0, xmm0
.L16:
	movd	edi, xmm0
	call	print_num
	movsd	xmm0, QWORD PTR dv[rip+8]
	andpd	xmm0, XMMWORD PTR .LC6[rip]
	movq	rdi, xmm0
	call	print_num
	movsd	xmm0, QWORD PTR dv[rip+8]
	movsd	xmm1, QWORD PTR dv[rip]
	call	fmin@PLT
	movq	rdi, xmm0
	call	print_num
	movsd	xmm0, QWORD PTR dv[rip+8]
	movsd	xmm1, QWORD PTR dv[rip]
	call	fmax@PLT
	movq	rdi, xmm0
	call	print_num
	movsd	xmm0, QWORD PTR dv[rip+24]
	divsd	xmm0, QWORD PTR .LC3[rip]
	cvttsd2si	rdi, xmm0
	call	print_num
	movss	xmm0, DWORD PTR fv[rip+8]
	cvttss2si	rdi, xmm0
	call	print_num
	movss	xmm0, DWORD PTR fv[rip+4]
	cvttss2si	edi, xmm0
	mov	edi, edi
	call	print_num
	mov	rax, QWORD PTR iv[rip]
	pxor	xmm3, xmm3
	cvtsi2sd	xmm3, rax
	movq	rdi, xmm3
	call	print_num
	mov	rax, QWORD PTR iv[rip+8]
	pxor	xmm0, xmm0
	cvtsi2ss	xmm0, rax
	movd	edi, xmm0
	call	print_num
	mov	rax, QWORD PTR iv[rip+16]
	pxor	xmm4, xmm4
	cvtsi2sd	xmm4, rax
	movq	rdi, xmm4
	call	print_num
	movss	xmm0, DWORD PTR fv[rip]
	pxor	xmm5, xmm5
	cvtss2sd	xmm5, xmm0
	movq	rdi, xmm5
	call	print_num
	movsd	xmm0, QWORD PTR dv[rip+16]
	cvtsd2ss	xmm0, xmm0
	movd	edi, xmm0
	call	print_num
	xor	eax, eax
	lea	rdx, scaled[rip]
	.p2align 4,,10
	.p2align 3
.L17:
	pxor	xmm0, xmm0
	movsd	xmm2, QWORD PTR [rbx]
	movsd	xmm1, QWORD PTR dv[rip+32]
	cvtsi2sd	xmm0, eax
	mulsd	xmm0, xmm2
	addsd	xmm0, xmm1
	movsd	QWORD PTR [rdx+rax*8], xmm0
	add	rax, 1
	cmp	rax, 8
	jne	.L17
	mov	rdi, QWORD PTR scaled[rip+56]
	call	print_num
	movsd	xmm1, QWORD PTR .LC7[rip]
	xor	edx, edx
	xor	eax, eax
	.p2align 4,,10
	.p2align 3
.L20:
	movsx	rcx, edx
	movsd	xmm0, QWORD PTR [rbx+rcx*8]
	xor	ecx, ecx
	comisd	xmm0, xmm1
	seta	cl
	add	edx, 1
	add	eax, ecx
	cmp	edx, 6
	jne	.L20
	movsd	xmm0, QWORD PTR dv[rip+40]
	movsd	xmm1, QWORD PTR dv[rip+40]
	divsd	xmm0, xmm1
	ucomisd	xmm0, xmm0
	jnp	.L34
	add	eax, 1
	pop	rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L34:
	.cfi_restore_state
	add	eax, 10
	pop	rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L32:
	.cfi_restore_state
	call	sqrt@PLT
	jmp	.L13
.L33:
	call	sqrtf@PLT
	jmp	.L16
	.cfi_endproc
.LFE6:
	.size	main, .-main
	.local	scaled
	.comm	scaled,64,32
	.data
	.align 16
	.type	iv, @object
	.size	iv, 24
iv:
	.quad	-7
	.quad	9007199254740993
	.quad	123456789
	.align 16
	.type	fv, @object
	.size	fv, 16
fv:
	.long	1036831949
	.long	1075838976
	.long	-1057488896
	.long	981668463
	.align 32
	.type	dv, @object
	.size	dv, 48
dv:
	.long	0
	.long	1073217536
	.long	0
	.long	-1073610752
	.long	-1717986918
	.long	1069128089
	.long	536870912
	.long	1107468383
	.long	0
	.long	1074266112
	.long	0
	.long	0
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC2:
	.long	1077936128
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC3:
	.long	0
	.long	1074266112
	.align 8
.LC4:
	.long	0
	.long	1071644672
	.align 8
.LC5:
	.long	0
	.long	1075576832
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC6:
	.long	-1
	.long	2147483647
	.long	0
	.long	0
	.section	.rodata.cst8
	.align 8
.LC7:
	.long	0
	.long	1072693248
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
