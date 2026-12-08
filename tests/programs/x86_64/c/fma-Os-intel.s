# exit: 3
	.file	"fma.c"
	.intel_syntax noprefix
	.text
	.type	print_num, @function
print_num:
.LFB6444:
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
.LFE6444:
	.size	print_num, .-print_num
	.section	.text.startup,"ax",@progbits
	.globl	main
	.type	main, @function
main:
.LFB6447:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	vmovsd	xmm6, QWORD PTR .LC1[rip]
	mov	eax, 1
	lea	r9, xs[rip-8]
	vmovsd	xmm5, QWORD PTR .LC2[rip]
	vmovq	xmm4, QWORD PTR .LC3[rip]
	lea	rdi, ys[rip-8]
	lea	rsi, zs[rip-8]
	vmovss	xmm3, DWORD PTR .LC4[rip]
	lea	rcx, fs[rip-4]
	lea	rdx, gs[rip-4]
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	push	r13
	push	r12
	push	rbx
	and	rsp, -32
	.cfi_offset 13, -24
	.cfi_offset 12, -32
	.cfi_offset 3, -40
.L8:
	vcvtsi2sd	xmm1, xmm1, eax
	vmovsd	xmm0, QWORD PTR tenth[rip]
	lea	r8d, 2[rax]
	vmulsd	xmm1, xmm1, xmm0
	vcvtsi2sd	xmm0, xmm0, r8d
	vdivsd	xmm0, xmm5, xmm0
	vsubsd	xmm1, xmm1, xmm6
	vxorpd	xmm2, xmm1, xmm4
	vmovsd	QWORD PTR [r9+rax*8], xmm1
	vcvtsd2ss	xmm1, xmm1, xmm1
	vmovss	DWORD PTR [rcx+rax*4], xmm1
	vmulsd	xmm2, xmm2, xmm0
	vmovsd	QWORD PTR [rdi+rax*8], xmm0
	vcvtsd2ss	xmm0, xmm0, xmm0
	vmulss	xmm0, xmm0, xmm3
	vmovsd	QWORD PTR [rsi+rax*8], xmm2
	vmovss	DWORD PTR [rdx+rax*4], xmm0
	inc	rax
	cmp	rax, 33
	jne	.L8
	xor	eax, eax
	lea	r13, ys[rip]
	movabs	rdi, -3750763034362895579
	lea	r12, xs[rip]
	lea	rbx, zs[rip]
.L9:
	vmovsd	xmm2, QWORD PTR [r12+rax]
	vmovsd	xmm0, QWORD PTR .LC6[rip]
	vfmadd231sd	xmm0, xmm2, QWORD PTR .LC5[rip]
	vmovsd	xmm1, QWORD PTR 0[r13+rax]
	vfmadd213sd	xmm0, xmm2, QWORD PTR .LC7[rip]
	vfmadd132sd	xmm0, xmm1, xmm2
	vfmadd213sd	xmm1, xmm2, QWORD PTR [rbx+rax]
	add	rax, 8
	vmovq	rdx, xmm0
	vmovq	rsi, xmm1
	xor	rdi, rdx
	movabs	rdx, 1099511628211
	imul	rdi, rdx
	xor	rdi, rsi
	imul	rdi, rdx
	cmp	rax, 256
	jne	.L9
	call	print_num
	xor	eax, eax
	lea	rdx, fs[rip]
	lea	rcx, gs[rip]
.L10:
	vmovss	xmm0, DWORD PTR [rdx+rax]
	vfmsub132ss	xmm0, xmm0, DWORD PTR [rcx+rax]
	vmovsd	xmm7, QWORD PTR .LC6[rip]
	vmovsd	xmm3, QWORD PTR 0[r13+rax*2]
	vmovss	DWORD PTR [rdx+rax], xmm0
	vmulsd	xmm0, xmm7, QWORD PTR [rbx+rax*2]
	vfmadd231sd	xmm0, xmm3, QWORD PTR [r12+rax*2]
	vmovsd	QWORD PTR [rbx+rax*2], xmm0
	add	rax, 4
	cmp	rax, 128
	jne	.L10
	lea	rax, fs[rip]
	vxorps	xmm0, xmm0, xmm0
	lea	rcx, 128[rax]
	mov	rdx, rax
.L11:
	vmovss	xmm1, DWORD PTR [rdx]
	add	rdx, 4
	vfmadd231ss	xmm0, xmm1, xmm1
	cmp	rcx, rdx
	jne	.L11
	movabs	rdx, 1099511628211
	xor	edi, edi
.L12:
	mov	esi, DWORD PTR [rax]
	add	rax, 4
	xor	rdi, rsi
	imul	rdi, rdx
	cmp	rcx, rax
	jne	.L12
	lea	rax, zs[rip]
	movabs	r12, 1099511628211
	lea	rdx, 256[rax]
.L13:
	xor	rdi, QWORD PTR [rax]
	add	rax, 8
	imul	rdi, r12
	cmp	rdx, rax
	jne	.L13
	vcvtss2sd	xmm0, xmm0, xmm0
	vmovq	rax, xmm0
	lea	r13, modes.0[rip]
	xor	rdi, rax
	imul	rdi, r12
	call	print_num
	vmovapd	ymm4, YMMWORD PTR zs[rip]
	vmovapd	ymm0, YMMWORD PTR xs[rip]
	vfmaddsub132pd	ymm0, ymm4, YMMWORD PTR ys[rip]
	vmovapd	ymm1, YMMWORD PTR xs[rip]
	vbroadcastss	xmm2, DWORD PTR .LC11[rip]
	vfmsubadd132pd	ymm1, ymm4, ymm0
	vfnmadd132pd	ymm0, ymm1, YMMWORD PTR ys[rip]
	vmovaps	xmm1, XMMWORD PTR fs[rip]
	vfnmsub132ss	xmm1, xmm2, DWORD PTR gs[rip]
	vmovq	rbx, xmm0
	vunpckhpd	xmm6, xmm0, xmm0
	vextractf128	xmm0, ymm0, 0x1
	vmovq	rax, xmm6
	vunpckhpd	xmm3, xmm0, xmm0
	vmovq	rdx, xmm0
	vcvtss2sd	xmm1, xmm1, xmm1
	xor	rbx, rax
	vmovq	rax, xmm3
	xor	rax, rdx
	imul	rbx, r12
	imul	rax, r12
	xor	rbx, rax
	vmovq	rax, xmm1
	imul	rbx, r12
	xor	rbx, rax
	imul	rbx, r12
	lea	r12, 16[r13]
.L14:
	mov	edi, DWORD PTR 0[r13]
	add	r13, 4
	call	fesetround@PLT
	vmovsd	xmm0, QWORD PTR tenth[rip]
	vmovsd	xmm4, QWORD PTR .LC7[rip]
	vfmadd132sd	xmm0, xmm4, QWORD PTR .LC12[rip]
	vmovq	rax, xmm0
	vmovsd	xmm0, QWORD PTR tenth[rip]
	vmovsd	xmm1, QWORD PTR tenth[rip]
	vfmadd213sd	xmm0, xmm1, QWORD PTR .LC13[rip]
	xor	rax, rbx
	movabs	rbx, 1099511628211
	imul	rax, rbx
	vmovq	rdx, xmm0
	xor	rax, rdx
	imul	rbx, rax
	cmp	r12, r13
	jne	.L14
	xor	edi, edi
	call	fesetround@PLT
	mov	rdi, rbx
	call	print_num
	lea	rsp, -24[rbp]
	mov	eax, 3
	pop	rbx
	pop	r12
	pop	r13
	pop	rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE6447:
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
.LC11:
	.long	1050253722
	.section	.rodata.cst8
	.align 8
.LC12:
	.long	0
	.long	1076101120
	.align 8
.LC13:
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
