# exit: 0
	.file	"fenv.c"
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
	.type	report, @function
report:
.LFB535:
	.cfi_startproc
	push	rax
	.cfi_def_cfa_offset 16
	mov	edi, 61
	call	fetestexcept@PLT
	movsx	rdi, eax
	call	print_num
	mov	edi, 61
	pop	rdx
	.cfi_def_cfa_offset 8
	jmp	feclearexcept@PLT
	.cfi_endproc
.LFE535:
	.size	report, .-report
	.section	.text.startup,"ax",@progbits
	.globl	main
	.type	main, @function
main:
.LFB536:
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
	xorps	xmm0, XMMWORD PTR .LC0[rip]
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
	xorps	xmm3, xmm3
	movsd	xmm0, QWORD PTR small[rip]
	xor	edi, edi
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
	xorps	xmm4, xmm4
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
	xorps	xmm5, xmm5
	movsd	xmm0, QWORD PTR small[rip]
	mulsd	xmm0, QWORD PTR .LC2[rip]
	xor	edi, edi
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
.LFE536:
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
