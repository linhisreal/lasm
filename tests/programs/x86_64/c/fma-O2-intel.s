# exit: 3
	.file	"fma.c"
	.intel_syntax noprefix
	.text
	.p2align 4
	.type	print_num, @function
print_num:
.LFB6449:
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
.LFE6449:
	.size	print_num, .-print_num
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB6452:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	vmovsd	xmm7, QWORD PTR .LC1[rip]
	vxorps	xmm3, xmm3, xmm3
	mov	eax, 1
	vmovsd	xmm6, QWORD PTR .LC2[rip]
	vmovq	xmm5, QWORD PTR .LC3[rip]
	lea	r9, xs[rip-8]
	lea	r8, ys[rip-8]
	vmovss	xmm4, DWORD PTR .LC4[rip]
	lea	rdi, zs[rip-8]
	lea	rsi, fs[rip-4]
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	push	r14
	lea	rcx, gs[rip-4]
	push	r13
	push	r12
	push	rbx
	and	rsp, -32
	.cfi_offset 14, -24
	.cfi_offset 13, -32
	.cfi_offset 12, -40
	.cfi_offset 3, -48
	.p2align 4,,10
	.p2align 3
.L10:
	vcvtsi2sd	xmm1, xmm3, eax
	vmovsd	xmm0, QWORD PTR tenth[rip]
	lea	edx, 2[rax]
	vmulsd	xmm1, xmm1, xmm0
	vcvtsi2sd	xmm0, xmm3, edx
	vdivsd	xmm0, xmm6, xmm0
	vsubsd	xmm1, xmm1, xmm7
	vxorpd	xmm2, xmm1, xmm5
	vmovsd	QWORD PTR [r9+rax*8], xmm1
	vcvtsd2ss	xmm1, xmm1, xmm1
	vmovss	DWORD PTR [rsi+rax*4], xmm1
	vmulsd	xmm2, xmm2, xmm0
	vmovsd	QWORD PTR [r8+rax*8], xmm0
	vcvtsd2ss	xmm0, xmm0, xmm0
	vmulss	xmm0, xmm0, xmm4
	vmovsd	QWORD PTR [rdi+rax*8], xmm2
	vmovss	DWORD PTR [rcx+rax*4], xmm0
	add	rax, 1
	cmp	rax, 33
	jne	.L10
	xor	eax, eax
	lea	rbx, ys[rip]
	lea	r12, xs[rip]
	vmovsd	xmm5, QWORD PTR .LC5[rip]
	vmovsd	xmm4, QWORD PTR .LC6[rip]
	vmovsd	xmm3, QWORD PTR .LC7[rip]
	movabs	rdi, -3750763034362895579
	lea	rsi, zs[rip]
	movabs	rcx, 1099511628211
	.p2align 4,,10
	.p2align 3
.L11:
	vmovsd	xmm2, QWORD PTR [r12+rax]
	vmovsd	xmm1, QWORD PTR [rbx+rax]
	vmovsd	xmm0, xmm2, xmm2
	vfmadd132sd	xmm0, xmm4, xmm5
	vfmadd132sd	xmm0, xmm3, xmm2
	vfmadd132sd	xmm0, xmm1, xmm2
	vfmadd213sd	xmm1, xmm2, QWORD PTR [rsi+rax]
	add	rax, 8
	vmovq	rdx, xmm0
	xor	rdi, rdx
	vmovq	rdx, xmm1
	imul	rdi, rcx
	xor	rdi, rdx
	imul	rdi, rcx
	cmp	rax, 256
	jne	.L11
	call	print_num
	lea	rax, zs[rip]
	xor	edx, edx
	vbroadcastsd	ymm2, QWORD PTR .LC6[rip]
	mov	rcx, rax
	lea	rsi, fs[rip]
	lea	r9, gs[rip]
	lea	r8, ys[rip+32]
	lea	rdi, xs[rip+32]
.L12:
	vmovaps	ymm6, YMMWORD PTR [rsi+rdx]
	vmovaps	ymm0, YMMWORD PTR [r9+rdx]
	add	rcx, 64
	vmulpd	ymm1, ymm2, YMMWORD PTR -64[rcx]
	vmovapd	ymm7, YMMWORD PTR [r12+rdx*2]
	vfmsub132ps	ymm0, ymm6, ymm6
	vfmadd231pd	ymm1, ymm7, YMMWORD PTR [rbx+rdx*2]
	vmovapd	ymm6, YMMWORD PTR [rdi+rdx*2]
	vmovaps	YMMWORD PTR [rsi+rdx], ymm0
	vmulpd	ymm0, ymm2, YMMWORD PTR -32[rcx]
	vfmadd231pd	ymm0, ymm6, YMMWORD PTR [r8+rdx*2]
	add	rdx, 32
	vmovapd	YMMWORD PTR -64[rcx], ymm1
	vmovapd	YMMWORD PTR -32[rcx], ymm0
	cmp	rdx, 128
	jne	.L12
	lea	rdx, fs[rip]
	vxorps	xmm1, xmm1, xmm1
	lea	rsi, 128[rdx]
	mov	rcx, rdx
	.p2align 4,,10
	.p2align 3
.L13:
	vmovss	xmm0, DWORD PTR [rcx]
	add	rcx, 4
	vfmadd231ss	xmm1, xmm0, xmm0
	cmp	rsi, rcx
	jne	.L13
	movabs	r8, 1099511628211
	xor	edi, edi
	.p2align 4,,10
	.p2align 3
.L14:
	mov	ecx, DWORD PTR [rdx]
	add	rdx, 4
	xor	rdi, rcx
	imul	rdi, r8
	cmp	rdx, rsi
	jne	.L14
	lea	rdx, zs[rip+256]
	movabs	rbx, 1099511628211
	.p2align 4,,10
	.p2align 3
.L15:
	xor	rdi, QWORD PTR [rax]
	add	rax, 8
	imul	rdi, rbx
	cmp	rax, rdx
	jne	.L15
	vcvtss2sd	xmm1, xmm1, xmm1
	vmovq	rax, xmm1
	lea	r13, modes.0[rip]
	movabs	r14, 1099511628211
	xor	rdi, rax
	imul	rdi, rbx
	vzeroupper
	call	print_num
	vmovapd	ymm7, YMMWORD PTR zs[rip]
	vmovapd	ymm0, YMMWORD PTR xs[rip]
	vfmaddsub132pd	ymm0, ymm7, YMMWORD PTR ys[rip]
	vmovapd	ymm1, YMMWORD PTR xs[rip]
	vbroadcastss	xmm2, DWORD PTR .LC12[rip]
	vfmsubadd132pd	ymm1, ymm7, ymm0
	vfnmadd132pd	ymm0, ymm1, YMMWORD PTR ys[rip]
	vmovaps	xmm1, XMMWORD PTR fs[rip]
	vfnmsub132ss	xmm1, xmm2, DWORD PTR gs[rip]
	vunpckhpd	xmm7, xmm0, xmm0
	vmovq	r12, xmm0
	vextractf128	xmm0, ymm0, 0x1
	vmovq	rax, xmm7
	vunpckhpd	xmm7, xmm0, xmm0
	vmovq	rdx, xmm0
	vcvtss2sd	xmm1, xmm1, xmm1
	xor	r12, rax
	vmovq	rax, xmm7
	xor	rax, rdx
	imul	r12, rbx
	imul	rax, rbx
	xor	r12, rax
	vmovq	rax, xmm1
	imul	r12, rbx
	xor	r12, rax
	imul	r12, rbx
	lea	rbx, 16[r13]
	vzeroupper
.L16:
	mov	edi, DWORD PTR 0[r13]
	add	r13, 4
	call	fesetround@PLT
	vmovsd	xmm0, QWORD PTR tenth[rip]
	vmovsd	xmm3, QWORD PTR .LC7[rip]
	vfmadd132sd	xmm0, xmm3, QWORD PTR .LC13[rip]
	vmovq	rax, xmm0
	vmovsd	xmm0, QWORD PTR tenth[rip]
	vmovsd	xmm1, QWORD PTR tenth[rip]
	vfmadd213sd	xmm0, xmm1, QWORD PTR .LC14[rip]
	xor	rax, r12
	imul	rax, r14
	vmovq	rsi, xmm0
	xor	rax, rsi
	imul	rax, r14
	mov	r12, rax
	cmp	r13, rbx
	jne	.L16
	xor	edi, edi
	call	fesetround@PLT
	mov	rdi, r12
	call	print_num
	lea	rsp, -32[rbp]
	mov	eax, 3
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
