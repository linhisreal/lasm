# exit: 0
	.file	"normalize.c"
	.intel_syntax noprefix
	.text
	.type	print_num, @function
print_num:
.LFB534:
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
.LFE534:
	.size	print_num, .-print_num
	.section	.text.startup,"ax",@progbits
	.globl	main
	.type	main, @function
main:
.LFB537:
	.cfi_startproc
	endbr64
	push	rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	xor	ebx, ebx
	sub	rsp, 64
	.cfi_def_cfa_offset 80
	movaps	xmm0, XMMWORD PTR .LC0[rip]
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 56[rsp], rax
	xor	eax, eax
	rsqrtps	xmm2, xmm0
	mulps	xmm0, xmm2
	movups	XMMWORD PTR 24[rsp], xmm2
	movaps	xmm1, xmm0
	movss	xmm0, DWORD PTR .LC2[rip]
	mulps	xmm1, xmm2
	shufps	xmm0, xmm0, 0
	subps	xmm0, xmm1
	movss	xmm1, DWORD PTR .LC4[rip]
	shufps	xmm1, xmm1, 0
	mulps	xmm1, xmm2
	mulps	xmm0, xmm1
	mulps	xmm0, XMMWORD PTR .LC5[rip]
	movups	XMMWORD PTR 8[rsp], xmm0
	movaps	xmm0, XMMWORD PTR .LC6[rip]
	rcpps	xmm2, xmm0
	mulps	xmm0, xmm2
	movaps	xmm1, xmm2
	addps	xmm1, xmm2
	mulps	xmm0, xmm2
	subps	xmm1, xmm0
	movss	xmm0, DWORD PTR .LC8[rip]
	shufps	xmm0, xmm0, 0
	mulps	xmm0, xmm1
	movups	XMMWORD PTR 40[rsp], xmm0
.L8:
	mov	edi, DWORD PTR 24[rsp+rbx]
	call	print_num
	movss	xmm0, DWORD PTR .LC9[rip]
	mulss	xmm0, DWORD PTR 8[rsp+rbx]
	cvttss2si	rdi, xmm0
	mov	edi, edi
	call	print_num
	mov	edi, DWORD PTR 40[rsp+rbx]
	add	rbx, 4
	call	print_num
	cmp	rbx, 16
	jne	.L8
	mov	rax, QWORD PTR 56[rsp]
	sub	rax, QWORD PTR fs:40
	je	.L9
	call	__stack_chk_fail@PLT
.L9:
	add	rsp, 64
	.cfi_def_cfa_offset 16
	xor	eax, eax
	pop	rbx
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE537:
	.size	main, .-main
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC0:
	.long	1103626240
	.long	1077936128
	.long	1110048768
	.long	1124205568
	.set	.LC2,.LC0+4
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC4:
	.long	1056964608
	.section	.rodata.cst16
	.align 16
.LC5:
	.long	1082130432
	.long	1065353216
	.long	1086324736
	.long	1091567616
	.align 16
.LC6:
	.long	1077936128
	.long	1088421888
	.long	1048576000
	.long	1232348160
	.section	.rodata.cst4
	.align 4
.LC8:
	.long	1120403456
	.set	.LC9,.LC6+12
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
