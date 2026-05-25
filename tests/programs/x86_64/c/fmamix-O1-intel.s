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
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 24[rsp], rax
	xor	eax, eax
	mov	BYTE PTR 23[rsp], 10
	mov	ecx, 22
	movabs	r9, -3689348814741910323
.L2:
	mov	rax, rdi
	mul	r9
	shr	rdx, 3
	lea	rsi, [rdx+rdx*4]
	add	rsi, rsi
	mov	rax, rdi
	sub	rax, rsi
	add	eax, 48
	mov	BYTE PTR [rsp+rcx], al
	mov	rax, rdi
	mov	rdi, rdx
	mov	r8, rcx
	sub	rcx, 1
	cmp	rax, 9
	ja	.L2
	mov	eax, 1
	movsx	rdx, r8d
	lea	rsi, [rsp+rdx]
	mov	edx, 24
	sub	edx, r8d
	movsx	rdx, edx
	mov	rdi, rax
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rax, QWORD PTR 24[rsp]
	sub	rax, QWORD PTR fs:40
	jne	.L6
	add	rsp, 40
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L6:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE16:
	.size	print_num, .-print_num
	.type	pick, @function
pick:
.LFB18:
	.cfi_startproc
	mov	rax, QWORD PTR state[rip]
	mov	rdx, rax
	sal	rdx, 13
	xor	rdx, rax
	mov	rax, rdx
	shr	rax, 7
	xor	rax, rdx
	mov	rcx, rax
	sal	rcx, 17
	xor	rcx, rax
	mov	QWORD PTR state[rip], rcx
	mov	rax, rcx
	shr	rax, 56
	lea	esi, [rdi+rdi]
	movsx	rsi, esi
	mov	edx, 0
	div	rsi
	movsx	rdi, edi
	sub	rdx, rdi
	lea	rax, 1023[rdx]
	sal	rax, 52
	movabs	rdx, -9218868437227405313
	and	rcx, rdx
	or	rax, rcx
	vmovq	xmm0, rax
	ret
	.cfi_endproc
.LFE18:
	.size	pick, .-pick
	.globl	main
	.type	main, @function
main:
.LFB21:
	.cfi_startproc
	endbr64
	push	r14
	.cfi_def_cfa_offset 16
	.cfi_offset 14, -16
	push	r13
	.cfi_def_cfa_offset 24
	.cfi_offset 13, -24
	push	r12
	.cfi_def_cfa_offset 32
	.cfi_offset 12, -32
	push	rbp
	.cfi_def_cfa_offset 40
	.cfi_offset 6, -40
	push	rbx
	.cfi_def_cfa_offset 48
	.cfi_offset 3, -48
	mov	ebx, 0
	lea	r14, as[rip]
	lea	r13, bs[rip]
	jmp	.L14
.L9:
	cmp	eax, 1
	mov	edi, 90
	mov	eax, 4
	cmove	edi, eax
	call	pick
.L10:
	lea	rax, cs[rip]
	vmovsd	QWORD PTR [rax+rbx*8], xmm0
	mov	edi, 20
	call	pick
	vcvtsd2ss	xmm5, xmm0, xmm0
	vmovd	ebp, xmm5
	lea	rax, fa[rip]
	vmovss	DWORD PTR [rax+rbx*4], xmm5
	mov	edi, 20
	call	pick
	vcvtsd2ss	xmm0, xmm0, xmm0
	lea	rax, fb[rip]
	vmovss	DWORD PTR [rax+rbx*4], xmm0
	test	r12b, 1
	jne	.L24
	vmovd	xmm3, ebp
	vxorps	xmm1, xmm3, XMMWORD PTR .LC1[rip]
	vmulss	xmm0, xmm1, xmm0
.L13:
	lea	rax, fc[rip]
	vmovss	DWORD PTR [rax+rbx*4], xmm0
	add	rbx, 1
	cmp	rbx, 600
	je	.L25
.L14:
	mov	r12d, ebx
	mov	edi, 40
	call	pick
	vmovq	rbp, xmm0
	vmovsd	QWORD PTR [r14+rbx*8], xmm0
	mov	edi, 40
	call	pick
	vmovsd	QWORD PTR 0[r13+rbx*8], xmm0
	movsx	rax, ebx
	imul	rax, rax, 1431655766
	shr	rax, 32
	mov	edx, ebx
	sar	edx, 31
	sub	eax, edx
	lea	edx, [rax+rax*2]
	mov	eax, ebx
	sub	eax, edx
	jne	.L9
	vmovq	xmm5, rbp
	vxorpd	xmm1, xmm5, XMMWORD PTR .LC0[rip]
	vmulsd	xmm0, xmm1, xmm0
	jmp	.L10
.L24:
	mov	edi, 50
	call	pick
	vcvtsd2ss	xmm0, xmm0, xmm0
	jmp	.L13
.L25:
	mov	eax, 0
	movabs	rdi, -3750763034362895579
	lea	r11, cs[rip]
	lea	r10, bs[rip]
	lea	r9, as[rip]
	vxorpd	xmm3, xmm3, xmm3
	lea	r8, fb[rip]
	lea	rsi, fa[rip]
	lea	rcx, fc[rip]
	movabs	rdx, 1099511628211
.L15:
	vmovsd	xmm1, QWORD PTR [r11+rax*2]
	vmovsd	xmm0, QWORD PTR [r10+rax*2]
	vmovsd	xmm2, QWORD PTR [r9+rax*2]
	vmovsd	xmm4, xmm0, xmm0
	vfmadd132sd	xmm4, xmm1, xmm2
	vmovq	rbx, xmm4
	vfnmadd231sd	xmm1, xmm0, xmm2
	vfmadd132sd	xmm0, xmm3, xmm2
	vmovss	xmm2, DWORD PTR [r8+rax]
	vmovss	xmm6, DWORD PTR [rcx+rax]
	vfmadd132ss	xmm2, xmm6, DWORD PTR [rsi+rax]
	xor	rdi, rbx
	imul	rdi, rdx
	vmovq	rbx, xmm1
	xor	rdi, rbx
	imul	rdi, rdx
	vmovq	rbx, xmm0
	xor	rdi, rbx
	imul	rdi, rdx
	vmovd	ebx, xmm2
	xor	rdi, rbx
	imul	rdi, rdx
	add	rax, 4
	cmp	rax, 2400
	jne	.L15
	call	print_num
	lea	rdx, cs[rip]
	lea	rsi, bs[rip]
	lea	rcx, as[rip]
	lea	r8, 4800[rdx]
	mov	rax, rdx
	vmovsd	xmm1, QWORD PTR .LC3[rip]
.L16:
	vmulsd	xmm0, xmm1, QWORD PTR [rax]
	vmovsd	xmm7, QWORD PTR [rsi]
	vfmadd231sd	xmm0, xmm7, QWORD PTR [rcx]
	vmovsd	QWORD PTR [rax], xmm0
	add	rax, 8
	add	rsi, 8
	add	rcx, 8
	cmp	rax, r8
	jne	.L16
	mov	edi, 0
	movabs	rax, 1099511628211
.L17:
	xor	rdi, QWORD PTR [rdx]
	imul	rdi, rax
	add	rdx, 8
	cmp	rdx, r8
	jne	.L17
	call	print_num
	mov	eax, 0
	pop	rbx
	.cfi_def_cfa_offset 40
	pop	rbp
	.cfi_def_cfa_offset 32
	pop	r12
	.cfi_def_cfa_offset 24
	pop	r13
	.cfi_def_cfa_offset 16
	pop	r14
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
