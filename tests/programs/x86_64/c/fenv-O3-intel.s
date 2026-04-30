# exit: 0
	.file	"fenv.c"
	.intel_syntax noprefix
	.text
	.p2align 4
	.type	report, @function
report:
.LFB540:
	.cfi_startproc
	sub	rsp, 40
	.cfi_def_cfa_offset 48
	mov	edi, 61
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 24[rsp], rax
	xor	eax, eax
	call	fetestexcept@PLT
	mov	BYTE PTR 23[rsp], 10
	mov	edi, 22
	mov	rsi, rsp
	movabs	r9, -3689348814741910323
	movsx	rcx, eax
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
	mov	edi, 61
	add	rsp, 40
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	jmp	feclearexcept@PLT
.L8:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE540:
	.size	report, .-report
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB541:
	.cfi_startproc
	endbr64
	push	r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	push	r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	push	rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	push	rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	sub	rsp, 56
	.cfi_def_cfa_offset 96
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 40[rsp], rax
	xor	eax, eax
	call	report
	movsd	xmm0, QWORD PTR one[rip]
	movsd	xmm1, QWORD PTR zero[rip]
	divsd	xmm0, xmm1
	movsd	QWORD PTR sink[rip], xmm0
	call	report
	movsd	xmm0, QWORD PTR zero[rip]
	movsd	xmm1, QWORD PTR zero[rip]
	divsd	xmm0, xmm1
	movsd	QWORD PTR sink[rip], xmm0
	call	report
	movsd	xmm0, QWORD PTR big[rip]
	movsd	xmm1, QWORD PTR big[rip]
	mulsd	xmm0, xmm1
	movsd	QWORD PTR sink[rip], xmm0
	call	report
	movsd	xmm0, QWORD PTR small[rip]
	movsd	xmm1, QWORD PTR small[rip]
	mulsd	xmm0, xmm1
	movsd	QWORD PTR sink[rip], xmm0
	call	report
	movsd	xmm0, QWORD PTR one[rip]
	movsd	xmm1, QWORD PTR third[rip]
	divsd	xmm0, xmm1
	movsd	QWORD PTR sink[rip], xmm0
	call	report
	movsd	xmm0, QWORD PTR one[rip]
	xorpd	xmm0, XMMWORD PTR .LC0[rip]
	sqrtsd	xmm0, xmm0
	movsd	QWORD PTR sink[rip], xmm0
	call	report
	movsd	xmm0, QWORD PTR big[rip]
	cvtsd2ss	xmm0, xmm0
	movss	DWORD PTR fsink[rip], xmm0
	call	report
	movsd	xmm0, QWORD PTR big[rip]
	mulsd	xmm0, QWORD PTR .LC1[rip]
	cvtsd2si	rax, xmm0
	pxor	xmm0, xmm0
	cvtsi2sd	xmm0, rax
	movsd	QWORD PTR sink[rip], xmm0
	call	report
	movsd	xmm0, QWORD PTR one[rip]
	movsd	xmm1, QWORD PTR one[rip]
	addsd	xmm0, xmm1
	movsd	QWORD PTR sink[rip], xmm0
	call	report
	stmxcsr	DWORD PTR 12[rsp]
	or	DWORD PTR 12[rsp], 32832
	ldmxcsr	DWORD PTR 12[rsp]
	movsd	xmm0, QWORD PTR small[rip]
	pxor	xmm1, xmm1
	mov	r13d, 0
	mov	ebx, 1
	mov	r12d, 2
	lea	rbp, 38[rsp]
	mov	BYTE PTR 39[rsp], 10
	mov	rdi, rbx
	mov	rdx, r12
	mulsd	xmm0, QWORD PTR .LC2[rip]
	mov	rsi, rbp
	movsd	QWORD PTR sink[rip], xmm0
	movsd	xmm0, QWORD PTR sink[rip]
	ucomisd	xmm0, xmm1
	setnp	al
	cmovne	eax, r13d
	add	eax, 48
	mov	BYTE PTR 38[rsp], al
	mov	rax, rbx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	call	report
	pxor	xmm1, xmm1
	mov	rdi, rbx
	mov	rsi, rbp
	movsd	xmm0, QWORD PTR small[rip]
	movsd	xmm2, QWORD PTR .LC4[rip]
	mov	BYTE PTR 39[rsp], 10
	mov	rdx, r12
	movsd	xmm3, QWORD PTR small[rip]
	mulsd	xmm0, xmm2
	mulsd	xmm0, xmm2
	divsd	xmm0, xmm3
	movsd	QWORD PTR sink[rip], xmm0
	movsd	xmm0, QWORD PTR sink[rip]
	ucomisd	xmm0, xmm1
	setnp	al
	cmovne	eax, r13d
	add	eax, 48
	mov	BYTE PTR 38[rsp], al
	mov	rax, rbx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	stmxcsr	DWORD PTR 12[rsp]
	and	DWORD PTR 12[rsp], -32833
	ldmxcsr	DWORD PTR 12[rsp]
	movsd	xmm0, QWORD PTR small[rip]
	mulsd	xmm0, QWORD PTR .LC2[rip]
	mov	BYTE PTR 39[rsp], 10
	movsd	QWORD PTR sink[rip], xmm0
	movsd	xmm0, QWORD PTR sink[rip]
	ucomisd	xmm0, xmm1
	setnp	al
	cmovne	eax, r13d
	add	eax, 48
	mov	BYTE PTR 38[rsp], al
	mov	rax, rbx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	call	report
	mov	rax, QWORD PTR 40[rsp]
	sub	rax, QWORD PTR fs:40
	jne	.L12
	add	rsp, 56
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	xor	eax, eax
	pop	rbx
	.cfi_def_cfa_offset 32
	pop	rbp
	.cfi_def_cfa_offset 24
	pop	r12
	.cfi_def_cfa_offset 16
	pop	r13
	.cfi_def_cfa_offset 8
	ret
.L12:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE541:
	.size	main, .-main
	.local	fsink
	.comm	fsink,4,4
	.local	sink
	.comm	sink,8,8
	.data
	.align 8
	.type	third, @object
	.size	third, 8
third:
	.long	0
	.long	1074266112
	.align 8
	.type	small, @object
	.size	small, 8
small:
	.long	-1023872167
	.long	27618847
	.align 8
	.type	big, @object
	.size	big, 8
big:
	.long	-2048145248
	.long	2145504499
	.align 8
	.type	one, @object
	.size	one, 8
one:
	.long	0
	.long	1072693248
	.local	zero
	.comm	zero,8,8
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC0:
	.long	0
	.long	-2147483648
	.long	0
	.long	0
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC1:
	.long	536870912
	.long	1107468383
	.align 8
.LC2:
	.long	210911779
	.long	1002937505
	.align 8
.LC4:
	.long	-640172613
	.long	1037794527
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
