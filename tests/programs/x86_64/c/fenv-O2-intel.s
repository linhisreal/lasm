# exit: 0
	.file	"fenv.c"
	.intel_syntax noprefix
	.text
	.p2align 4
	.type	print_num, @function
print_num:
.LFB539:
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
.LFE539:
	.size	print_num, .-print_num
	.p2align 4
	.type	report, @function
report:
.LFB540:
	.cfi_startproc
	sub	rsp, 8
	.cfi_def_cfa_offset 16
	mov	edi, 61
	call	fetestexcept@PLT
	movsx	rdi, eax
	call	print_num
	mov	edi, 61
	add	rsp, 8
	.cfi_def_cfa_offset 8
	jmp	feclearexcept@PLT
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
	push	rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	sub	rsp, 16
	.cfi_def_cfa_offset 32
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
	xor	edi, edi
	movsd	xmm0, QWORD PTR small[rip]
	pxor	xmm3, xmm3
	mov	ebx, 0
	mulsd	xmm0, QWORD PTR .LC2[rip]
	movsd	QWORD PTR sink[rip], xmm0
	movsd	xmm0, QWORD PTR sink[rip]
	ucomisd	xmm0, xmm3
	setnp	dil
	cmovne	rdi, rbx
	call	print_num
	call	report
	movsd	xmm0, QWORD PTR small[rip]
	pxor	xmm4, xmm4
	xor	edi, edi
	movsd	xmm1, QWORD PTR .LC4[rip]
	movsd	xmm2, QWORD PTR small[rip]
	mulsd	xmm0, xmm1
	mulsd	xmm0, xmm1
	divsd	xmm0, xmm2
	movsd	QWORD PTR sink[rip], xmm0
	movsd	xmm0, QWORD PTR sink[rip]
	ucomisd	xmm0, xmm4
	setnp	dil
	cmovne	rdi, rbx
	call	print_num
	stmxcsr	DWORD PTR 12[rsp]
	and	DWORD PTR 12[rsp], -32833
	ldmxcsr	DWORD PTR 12[rsp]
	xor	edi, edi
	movsd	xmm0, QWORD PTR small[rip]
	mulsd	xmm0, QWORD PTR .LC2[rip]
	pxor	xmm5, xmm5
	movsd	QWORD PTR sink[rip], xmm0
	movsd	xmm0, QWORD PTR sink[rip]
	ucomisd	xmm0, xmm5
	setnp	dil
	cmovne	rdi, rbx
	call	print_num
	call	report
	add	rsp, 16
	.cfi_def_cfa_offset 16
	xor	eax, eax
	pop	rbx
	.cfi_def_cfa_offset 8
	ret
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
