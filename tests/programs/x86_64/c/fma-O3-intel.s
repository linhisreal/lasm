# exit: 3
	.file	"fma.c"
	.intel_syntax noprefix
	.text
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
	vxorps	xmm3, xmm3, xmm3
	lea	r9, xs[rip-8]
	lea	r8, ys[rip-8]
	lea	rdi, zs[rip-8]
	lea	rsi, fs[rip-4]
	lea	rcx, gs[rip-4]
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	push	r15
	push	r14
	push	r13
	push	r12
	push	rbx
	and	rsp, -32
	sub	rsp, 32
	.cfi_offset 15, -24
	.cfi_offset 14, -32
	.cfi_offset 13, -40
	.cfi_offset 12, -48
	.cfi_offset 3, -56
	vmovsd	xmm7, QWORD PTR .LC1[rip]
	vmovsd	xmm6, QWORD PTR .LC2[rip]
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 24[rsp], rax
	mov	eax, 1
	vmovq	xmm5, QWORD PTR .LC3[rip]
	vmovss	xmm4, DWORD PTR .LC4[rip]
	.p2align 4,,10
	.p2align 3
.L2:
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
	jne	.L2
	xor	edx, edx
	lea	r9, ys[rip]
	lea	r8, xs[rip]
	vmovsd	xmm5, QWORD PTR .LC5[rip]
	vmovsd	xmm4, QWORD PTR .LC6[rip]
	vmovsd	xmm3, QWORD PTR .LC7[rip]
	movabs	rcx, -3750763034362895579
	lea	rdi, zs[rip]
	movabs	rsi, 1099511628211
	.p2align 4,,10
	.p2align 3
.L3:
	vmovsd	xmm2, QWORD PTR [r8+rdx]
	vmovsd	xmm1, QWORD PTR [r9+rdx]
	vmovsd	xmm0, xmm2, xmm2
	vfmadd132sd	xmm0, xmm4, xmm5
	vfmadd132sd	xmm0, xmm3, xmm2
	vfmadd132sd	xmm0, xmm1, xmm2
	vfmadd213sd	xmm1, xmm2, QWORD PTR [rdi+rdx]
	add	rdx, 8
	vmovq	rax, xmm0
	vmovq	rbx, xmm1
	xor	rax, rcx
	imul	rax, rsi
	xor	rax, rbx
	imul	rax, rsi
	mov	rcx, rax
	cmp	rdx, 256
	jne	.L3
	mov	BYTE PTR 23[rsp], 10
	mov	esi, 22
	mov	rbx, rsp
	movabs	r9, -3689348814741910323
	.p2align 4,,10
	.p2align 3
.L4:
	mov	rax, rcx
	mov	r8, rsi
	mul	r9
	mov	rax, rcx
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR [rbx+rsi], al
	mov	rax, rcx
	sub	rsi, 1
	mov	rcx, rdx
	cmp	rax, 9
	ja	.L4
	mov	edx, 24
	mov	eax, 1
	movsx	rsi, r8d
	sub	edx, r8d
	add	rsi, rbx
	mov	rdi, rax
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	vmovaps	ymm0, YMMWORD PTR fs[rip]
	vmovapd	ymm6, YMMWORD PTR xs[rip+32]
	lea	rax, fs[rip]
	vfmsub132ps	ymm0, ymm0, YMMWORD PTR gs[rip]
	vmovapd	ymm7, YMMWORD PTR xs[rip]
	lea	rcx, 128[rax]
	mov	rdx, rax
	vmovaps	YMMWORD PTR fs[rip], ymm0
	vbroadcastsd	ymm0, QWORD PTR .LC6[rip]
	vmulpd	ymm1, ymm0, YMMWORD PTR zs[rip+32]
	vfmadd231pd	ymm1, ymm6, YMMWORD PTR ys[rip+32]
	vmovapd	ymm6, YMMWORD PTR xs[rip+64]
	vmulpd	ymm2, ymm0, YMMWORD PTR zs[rip]
	vfmadd231pd	ymm2, ymm7, YMMWORD PTR ys[rip]
	vmovaps	ymm7, YMMWORD PTR fs[rip+32]
	vmovapd	YMMWORD PTR zs[rip+32], ymm1
	vmovaps	ymm1, YMMWORD PTR gs[rip+32]
	vfmsub132ps	ymm1, ymm7, ymm7
	vmovapd	ymm7, YMMWORD PTR xs[rip+96]
	vmovapd	YMMWORD PTR zs[rip], ymm2
	vmulpd	ymm2, ymm0, YMMWORD PTR zs[rip+64]
	vfmadd231pd	ymm2, ymm6, YMMWORD PTR ys[rip+64]
	vmovaps	ymm6, YMMWORD PTR fs[rip+64]
	vmovaps	YMMWORD PTR fs[rip+32], ymm1
	vmulpd	ymm1, ymm0, YMMWORD PTR zs[rip+96]
	vfmadd231pd	ymm1, ymm7, YMMWORD PTR ys[rip+96]
	vmovapd	ymm7, YMMWORD PTR xs[rip+128]
	vmovapd	YMMWORD PTR zs[rip+64], ymm2
	vmulpd	ymm2, ymm0, YMMWORD PTR zs[rip+128]
	vfmadd231pd	ymm2, ymm7, YMMWORD PTR ys[rip+128]
	vmovapd	YMMWORD PTR zs[rip+96], ymm1
	vmovaps	ymm1, YMMWORD PTR gs[rip+64]
	vfmsub132ps	ymm1, ymm6, ymm6
	vmovapd	ymm6, YMMWORD PTR xs[rip+160]
	vmovaps	YMMWORD PTR fs[rip+64], ymm1
	vmulpd	ymm1, ymm0, YMMWORD PTR zs[rip+160]
	vfmadd231pd	ymm1, ymm6, YMMWORD PTR ys[rip+160]
	vmovapd	YMMWORD PTR zs[rip+128], ymm2
	vmovaps	ymm7, YMMWORD PTR fs[rip+96]
	vmovapd	ymm6, YMMWORD PTR xs[rip+192]
	vmovapd	YMMWORD PTR zs[rip+160], ymm1
	vmovaps	ymm1, YMMWORD PTR gs[rip+96]
	vfmsub132ps	ymm1, ymm7, ymm7
	vmovapd	ymm7, YMMWORD PTR xs[rip+224]
	vmovaps	YMMWORD PTR fs[rip+96], ymm1
	vmulpd	ymm1, ymm0, YMMWORD PTR zs[rip+224]
	vmulpd	ymm0, ymm0, YMMWORD PTR zs[rip+192]
	vfmadd231pd	ymm1, ymm7, YMMWORD PTR ys[rip+224]
	vfmadd231pd	ymm0, ymm6, YMMWORD PTR ys[rip+192]
	vmovapd	YMMWORD PTR zs[rip+224], ymm1
	vxorps	xmm1, xmm1, xmm1
	vmovapd	YMMWORD PTR zs[rip+192], ymm0
	.p2align 4,,10
	.p2align 3
.L5:
	vmovss	xmm0, DWORD PTR [rdx]
	add	rdx, 4
	vfmadd231ss	xmm1, xmm0, xmm0
	cmp	rcx, rdx
	jne	.L5
	movabs	rdi, 1099511628211
	xor	edx, edx
	.p2align 4,,10
	.p2align 3
.L6:
	mov	esi, DWORD PTR [rax]
	add	rax, 4
	xor	rdx, rsi
	imul	rdx, rdi
	cmp	rcx, rax
	jne	.L6
	lea	rax, zs[rip]
	movabs	rcx, 1099511628211
	lea	rsi, 256[rax]
	.p2align 4,,10
	.p2align 3
.L7:
	xor	rdx, QWORD PTR [rax]
	add	rax, 8
	imul	rdx, rcx
	cmp	rsi, rax
	jne	.L7
	vcvtss2sd	xmm1, xmm1, xmm1
	vmovq	rax, xmm1
	mov	BYTE PTR 23[rsp], 10
	mov	esi, 22
	movabs	r9, -3689348814741910323
	xor	rdx, rax
	imul	rcx, rdx
	.p2align 4,,10
	.p2align 3
.L8:
	mov	rax, rcx
	mov	r8, rsi
	mul	r9
	mov	rax, rcx
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR [rbx+rsi], al
	mov	rax, rcx
	sub	rsi, 1
	mov	rcx, rdx
	cmp	rax, 9
	ja	.L8
	mov	edx, 24
	mov	eax, 1
	movsx	rsi, r8d
	sub	edx, r8d
	add	rsi, rbx
	mov	rdi, rax
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	vmovapd	ymm6, YMMWORD PTR zs[rip]
	vmovapd	ymm0, YMMWORD PTR xs[rip]
	movabs	r15, 1099511628211
	lea	r14, modes.0[rip]
	vfmaddsub132pd	ymm0, ymm6, YMMWORD PTR ys[rip]
	vmovapd	ymm1, YMMWORD PTR xs[rip]
	lea	r13, 16[r14]
	vbroadcastss	xmm2, DWORD PTR .LC12[rip]
	vfmsubadd132pd	ymm1, ymm6, ymm0
	vfnmadd132pd	ymm0, ymm1, YMMWORD PTR ys[rip]
	vmovaps	xmm1, XMMWORD PTR fs[rip]
	vfnmsub132ss	xmm1, xmm2, DWORD PTR gs[rip]
	vunpckhpd	xmm6, xmm0, xmm0
	vmovq	r12, xmm0
	vextractf128	xmm0, ymm0, 0x1
	vmovq	rax, xmm6
	vunpckhpd	xmm6, xmm0, xmm0
	vmovq	rdx, xmm0
	vcvtss2sd	xmm1, xmm1, xmm1
	xor	r12, rax
	vmovq	rax, xmm6
	xor	rax, rdx
	imul	r12, r15
	imul	rax, r15
	xor	r12, rax
	vmovq	rax, xmm1
	imul	r12, r15
	xor	r12, rax
	imul	r12, r15
	vzeroupper
.L9:
	mov	edi, DWORD PTR [r14]
	add	r14, 4
	call	fesetround@PLT
	vmovsd	xmm0, QWORD PTR tenth[rip]
	vmovsd	xmm3, QWORD PTR .LC7[rip]
	vfmadd132sd	xmm0, xmm3, QWORD PTR .LC13[rip]
	vmovq	rax, xmm0
	vmovsd	xmm0, QWORD PTR tenth[rip]
	vmovsd	xmm1, QWORD PTR tenth[rip]
	vfmadd213sd	xmm0, xmm1, QWORD PTR .LC14[rip]
	xor	rax, r12
	imul	rax, r15
	vmovq	rdi, xmm0
	xor	rax, rdi
	imul	rax, r15
	mov	r12, rax
	cmp	r13, r14
	jne	.L9
	xor	edi, edi
	call	fesetround@PLT
	mov	BYTE PTR 23[rsp], 10
	mov	ecx, 22
	movabs	rdi, -3689348814741910323
	.p2align 4,,10
	.p2align 3
.L10:
	mov	rax, r12
	mov	r8, rcx
	mul	rdi
	mov	rax, r12
	shr	rdx, 3
	lea	rsi, [rdx+rdx*4]
	add	rsi, rsi
	sub	rax, rsi
	add	eax, 48
	mov	BYTE PTR [rbx+rcx], al
	mov	rax, r12
	sub	rcx, 1
	mov	r12, rdx
	cmp	rax, 9
	ja	.L10
	movsx	rdx, r8d
	mov	eax, 1
	lea	rsi, [rbx+rdx]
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
	jne	.L23
	lea	rsp, -40[rbp]
	mov	eax, 3
	pop	rbx
	pop	r12
	pop	r13
	pop	r14
	pop	r15
	pop	rbp
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	ret
.L23:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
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
