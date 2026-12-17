# exit: 3
	.file	"fma.c"
	.intel_syntax noprefix
	.text
	.type	print_num, @function
print_num:
.LFB6449:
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
.LFE6449:
	.size	print_num, .-print_num
	.globl	main
	.type	main, @function
main:
.LFB6452:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	push	r14
	push	r13
	push	r12
	push	rbx
	and	rsp, -32
	.cfi_offset 14, -24
	.cfi_offset 13, -32
	.cfi_offset 12, -40
	.cfi_offset 3, -48
	vxorps	xmm3, xmm3, xmm3
	mov	eax, 1
	vmovsd	xmm7, QWORD PTR .LC1[rip]
	lea	r9, xs[rip-8]
	vmovsd	xmm6, QWORD PTR .LC2[rip]
	lea	r8, ys[rip-8]
	lea	rdi, zs[rip-8]
	vmovq	xmm5, QWORD PTR .LC3[rip]
	lea	rsi, fs[rip-4]
	lea	rcx, gs[rip-4]
	vmovss	xmm4, DWORD PTR .LC4[rip]
.L8:
	vmovsd	xmm0, QWORD PTR tenth[rip]
	vcvtsi2sd	xmm1, xmm3, eax
	vmulsd	xmm1, xmm1, xmm0
	vsubsd	xmm1, xmm1, xmm7
	vmovsd	QWORD PTR [r9+rax*8], xmm1
	lea	edx, 2[rax]
	vcvtsi2sd	xmm0, xmm3, edx
	vdivsd	xmm0, xmm6, xmm0
	vmovsd	QWORD PTR [r8+rax*8], xmm0
	vxorpd	xmm2, xmm1, xmm5
	vmulsd	xmm2, xmm2, xmm0
	vmovsd	QWORD PTR [rdi+rax*8], xmm2
	vcvtsd2ss	xmm1, xmm1, xmm1
	vmovss	DWORD PTR [rsi+rax*4], xmm1
	vcvtsd2ss	xmm0, xmm0, xmm0
	vmulss	xmm0, xmm0, xmm4
	vmovss	DWORD PTR [rcx+rax*4], xmm0
	add	rax, 1
	cmp	rax, 33
	jne	.L8
	mov	eax, 0
	movabs	rdi, -3750763034362895579
	lea	r9, ys[rip]
	lea	r8, xs[rip]
	vmovsd	xmm5, QWORD PTR .LC5[rip]
	vmovsd	xmm4, QWORD PTR .LC6[rip]
	vmovsd	xmm3, QWORD PTR .LC7[rip]
	lea	rsi, zs[rip]
	movabs	rcx, 1099511628211
.L9:
	vmovsd	xmm1, QWORD PTR [r9+rax]
	vmovsd	xmm2, QWORD PTR [r8+rax]
	vmovsd	xmm0, xmm2, xmm2
	vfmadd132sd	xmm0, xmm4, xmm5
	vfmadd132sd	xmm0, xmm3, xmm2
	vfmadd132sd	xmm0, xmm1, xmm2
	vmovq	rdx, xmm0
	vfmadd213sd	xmm1, xmm2, QWORD PTR [rsi+rax]
	xor	rdi, rdx
	imul	rdi, rcx
	vmovq	rbx, xmm1
	xor	rdi, rbx
	imul	rdi, rcx
	add	rax, 8
	cmp	rax, 256
	jne	.L9
	call	print_num
	lea	rax, zs[rip]
	mov	rcx, rax
	mov	edx, 0
	lea	rsi, fs[rip]
	lea	r11, gs[rip]
	vbroadcastsd	ymm2, QWORD PTR .LC6[rip]
	lea	r10, ys[rip+32]
	lea	r9, xs[rip+32]
	lea	r8, -32[r10]
	lea	rdi, -32[r9]
.L10:
	vmovaps	ymm0, YMMWORD PTR [r11+rdx]
	vmovaps	ymm6, YMMWORD PTR [rsi+rdx]
	vfmsub132ps	ymm0, ymm6, ymm6
	vmovaps	YMMWORD PTR [rsi+rdx], ymm0
	vmulpd	ymm0, ymm2, YMMWORD PTR 32[rcx]
	vmulpd	ymm1, ymm2, YMMWORD PTR [rcx]
	vmovapd	ymm7, YMMWORD PTR [r8+rdx*2]
	vfmadd231pd	ymm1, ymm7, YMMWORD PTR [rdi+rdx*2]
	vmovapd	ymm6, YMMWORD PTR [r10+rdx*2]
	vfmadd231pd	ymm0, ymm6, YMMWORD PTR [r9+rdx*2]
	vmovapd	YMMWORD PTR [rcx], ymm1
	vmovapd	YMMWORD PTR 32[rcx], ymm0
	add	rdx, 32
	add	rcx, 64
	cmp	rdx, 128
	jne	.L10
	lea	rdx, fs[rip]
	lea	rsi, 128[rdx]
	mov	rcx, rdx
	vxorps	xmm1, xmm1, xmm1
.L11:
	vmovss	xmm0, DWORD PTR [rcx]
	vfmadd231ss	xmm1, xmm0, xmm0
	add	rcx, 4
	cmp	rcx, rsi
	jne	.L11
	mov	edi, 0
	movabs	r8, 1099511628211
.L12:
	mov	ecx, DWORD PTR [rdx]
	xor	rdi, rcx
	imul	rdi, r8
	add	rdx, 4
	cmp	rdx, rsi
	jne	.L12
	lea	rcx, zs[rip+256]
	movabs	rdx, 1099511628211
.L13:
	xor	rdi, QWORD PTR [rax]
	imul	rdi, rdx
	add	rax, 8
	cmp	rax, rcx
	jne	.L13
	vcvtss2sd	xmm1, xmm1, xmm1
	vmovq	rax, xmm1
	xor	rdi, rax
	movabs	rbx, 1099511628211
	imul	rdi, rbx
	call	print_num
	vmovapd	ymm0, YMMWORD PTR xs[rip]
	vmovapd	ymm6, YMMWORD PTR zs[rip]
	vfmaddsub132pd	ymm0, ymm6, YMMWORD PTR ys[rip]
	vmovapd	ymm1, YMMWORD PTR xs[rip]
	vfmsubadd132pd	ymm1, ymm6, ymm0
	vfnmadd132pd	ymm0, ymm1, YMMWORD PTR ys[rip]
	vbroadcastss	xmm2, DWORD PTR .LC12[rip]
	vmovaps	xmm1, XMMWORD PTR fs[rip]
	vfnmsub132ss	xmm1, xmm2, DWORD PTR gs[rip]
	vmovq	r14, xmm0
	vunpckhpd	xmm6, xmm0, xmm0
	vmovq	rax, xmm6
	xor	r14, rax
	imul	r14, rbx
	vextractf128	xmm0, ymm0, 0x1
	vmovq	rdx, xmm0
	vunpckhpd	xmm6, xmm0, xmm0
	vmovq	rax, xmm6
	xor	rax, rdx
	imul	rax, rbx
	xor	r14, rax
	imul	r14, rbx
	vcvtss2sd	xmm0, xmm1, xmm1
	vmovq	rax, xmm0
	xor	r14, rax
	imul	r14, rbx
	lea	rbx, modes.0[rip]
	lea	r13, 16[rbx]
	movabs	r12, 1099511628211
.L14:
	mov	edi, DWORD PTR [rbx]
	call	fesetround@PLT
	vmovsd	xmm0, QWORD PTR tenth[rip]
	vmovsd	xmm7, QWORD PTR .LC7[rip]
	vfmadd132sd	xmm0, xmm7, QWORD PTR .LC13[rip]
	vmovq	rax, xmm0
	vmovsd	xmm0, QWORD PTR tenth[rip]
	vmovsd	xmm1, QWORD PTR tenth[rip]
	vfmadd213sd	xmm0, xmm1, QWORD PTR .LC14[rip]
	vmovq	rdx, xmm0
	xor	rax, r14
	imul	rax, r12
	xor	rax, rdx
	imul	rax, r12
	mov	r14, rax
	add	rbx, 4
	cmp	rbx, r13
	jne	.L14
	mov	edi, 0
	call	fesetround@PLT
	mov	rdi, r14
	call	print_num
	mov	eax, 3
	lea	rsp, -32[rbp]
	pop	rbx
	pop	r12
	pop	r13
	pop	r14
	pop	rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE6452:
	.size	main, .-main
	.section	.rodata
	.align 16
	.type	modes.0, @object
	.size	modes.0, 16
modes.0:
	.long	0
	.long	1024
	.long	2048
	.long	3072
	.data
	.align 8
	.type	tenth, @object
	.size	tenth, 8
tenth:
	.long	-1717986918
	.long	1069128089
	.local	gs
	.comm	gs,128,32
	.local	fs
	.comm	fs,128,32
	.local	zs
	.comm	zs,256,32
	.local	ys
	.comm	ys,256,32
	.local	xs
	.comm	xs,256,32
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC1:
	.long	0
	.long	1073217536
	.align 8
.LC2:
	.long	0
	.long	1072693248
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC3:
	.long	0
	.long	-2147483648
	.long	0
	.long	0
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC4:
	.long	1077936128
	.section	.rodata.cst8
	.align 8
.LC5:
	.long	0
	.long	1070596096
	.align 8
.LC6:
	.long	0
	.long	1071644672
	.align 8
.LC7:
	.long	0
	.long	-1074790400
	.section	.rodata.cst4
	.align 4
.LC12:
	.long	1050253722
	.section	.rodata.cst8
	.align 8
.LC13:
	.long	0
	.long	1076101120
	.align 8
.LC14:
	.long	1179047063
	.long	1013386997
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
