# exit: 0
	.file	"inexact.c"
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
	.type	run, @function
run:
.LFB536:
	.cfi_startproc
	sub	rsp, 24
	.cfi_def_cfa_offset 32
	movsd	xmm0, QWORD PTR a[rip]
	movsd	xmm1, QWORD PTR b[rip]
	mulsd	xmm0, xmm1
	movsd	QWORD PTR sink[rip], xmm0
	call	report
	movsd	xmm0, QWORD PTR c[rip]
	movsd	xmm1, QWORD PTR b[rip]
	divsd	xmm0, xmm1
	movsd	QWORD PTR sink[rip], xmm0
	call	report
	movsd	xmm0, QWORD PTR a[rip]
	movsd	xmm1, QWORD PTR neg[rip]
	addsd	xmm0, xmm1
	movsd	QWORD PTR sink[rip], xmm0
	call	report
	movsd	xmm0, QWORD PTR a[rip]
	movsd	xmm1, QWORD PTR b[rip]
	subsd	xmm0, xmm1
	movsd	QWORD PTR sink[rip], xmm0
	call	report
	movsd	xmm0, QWORD PTR two25[rip]
	sqrtsd	xmm0, xmm0
	movsd	QWORD PTR sink[rip], xmm0
	call	report
	movsd	xmm0, QWORD PTR one[rip]
	movsd	xmm1, QWORD PTR c[rip]
	divsd	xmm0, xmm1
	movsd	QWORD PTR sink[rip], xmm0
	call	report
	movsd	xmm0, QWORD PTR d[rip]
	movsd	xmm1, QWORD PTR e[rip]
	addsd	xmm0, xmm1
	movsd	QWORD PTR sink[rip], xmm0
	call	report
	movsd	xmm0, QWORD PTR big[rip]
	movsd	xmm1, QWORD PTR one[rip]
	addsd	xmm0, xmm1
	movsd	QWORD PTR sink[rip], xmm0
	call	report
	movsd	xmm0, QWORD PTR d[rip]
	movsd	xmm1, QWORD PTR e[rip]
	mulsd	xmm0, xmm1
	movsd	QWORD PTR sink[rip], xmm0
	call	report
	movsd	xmm0, QWORD PTR two[rip]
	sqrtsd	xmm0, xmm0
	movsd	QWORD PTR sink[rip], xmm0
	call	report
	movsd	xmm0, QWORD PTR big[rip]
	movsd	xmm1, QWORD PTR one[rip]
	subsd	xmm0, xmm1
	movsd	QWORD PTR sink[rip], xmm0
	call	report
	movsd	xmm0, QWORD PTR tiny[rip]
	movsd	xmm1, QWORD PTR tiny[rip]
	mulsd	xmm0, xmm1
	movsd	QWORD PTR sink[rip], xmm0
	call	report
	movsd	xmm0, QWORD PTR tiny[rip]
	movsd	xmm1, QWORD PTR big[rip]
	divsd	xmm0, xmm1
	movsd	QWORD PTR sink[rip], xmm0
	call	report
	movsd	xmm0, QWORD PTR a[rip]
	movsd	xmm1, QWORD PTR tiny[rip]
	mulsd	xmm0, xmm1
	movsd	QWORD PTR sink[rip], xmm0
	call	report
	movsd	xmm2, QWORD PTR .LC1[rip]
	mov	eax, 1
	xorps	xmm0, xmm0
.L10:
	cvtsi2sd	xmm1, eax
	inc	eax
	mulsd	xmm1, xmm2
	addsd	xmm0, xmm1
	cmp	eax, 51
	jne	.L10
	movsd	xmm1, QWORD PTR .LC2[rip]
	comisd	xmm0, xmm1
	jnb	.L11
	cvttsd2si	rdi, xmm0
	jmp	.L12
.L11:
	movaps	xmm2, xmm0
	subsd	xmm2, xmm1
	cvttsd2si	rdi, xmm2
	btc	rdi, 63
.L12:
	movsd	QWORD PTR 8[rsp], xmm0
	call	print_num
	call	report
	movsd	xmm0, QWORD PTR 8[rsp]
	mov	eax, 1
	movsd	xmm1, QWORD PTR .LC2[rip]
.L13:
	cvtsi2sd	xmm3, eax
	movsd	xmm2, QWORD PTR one[rip]
	inc	eax
	divsd	xmm2, xmm3
	addsd	xmm0, xmm2
	cmp	eax, 51
	jne	.L13
	comisd	xmm0, xmm1
	jnb	.L14
	cvttsd2si	rdi, xmm0
	jmp	.L15
.L14:
	subsd	xmm0, xmm1
	cvttsd2si	rdi, xmm0
	btc	rdi, 63
.L15:
	call	print_num
	add	rsp, 24
	.cfi_def_cfa_offset 8
	jmp	report
	.cfi_endproc
.LFE536:
	.size	run, .-run
	.section	.text.startup,"ax",@progbits
	.globl	main
	.type	main, @function
main:
.LFB537:
	.cfi_startproc
	endbr64
	sub	rsp, 24
	.cfi_def_cfa_offset 32
	mov	edi, 61
	call	feclearexcept@PLT
	call	run
	stmxcsr	DWORD PTR 12[rsp]
	or	DWORD PTR 12[rsp], 32832
	ldmxcsr	DWORD PTR 12[rsp]
	call	run
	stmxcsr	DWORD PTR 12[rsp]
	and	DWORD PTR 12[rsp], -32833
	ldmxcsr	DWORD PTR 12[rsp]
	mov	edi, 2048
	call	fesetround@PLT
	call	run
	xor	edi, edi
	call	fesetround@PLT
	xor	eax, eax
	add	rsp, 24
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE537:
	.size	main, .-main
	.local	sink
	.comm	sink,8,8
	.data
	.align 8
	.type	neg, @object
	.size	neg, 8
neg:
	.long	0
	.long	-1075838976
	.align 8
	.type	tiny, @object
	.size	tiny, 8
tiny:
	.long	-1023872167
	.long	27618847
	.align 8
	.type	two, @object
	.size	two, 8
two:
	.long	0
	.long	1073741824
	.align 8
	.type	two25, @object
	.size	two25, 8
two25:
	.long	0
	.long	1073872896
	.align 8
	.type	one, @object
	.size	one, 8
one:
	.long	0
	.long	1072693248
	.align 8
	.type	big, @object
	.size	big, 8
big:
	.long	937459712
	.long	1128383353
	.align 8
	.type	e, @object
	.size	e, 8
e:
	.long	-1717986918
	.long	1070176665
	.align 8
	.type	d, @object
	.size	d, 8
d:
	.long	-1717986918
	.long	1069128089
	.align 8
	.type	c, @object
	.size	c, 8
c:
	.long	0
	.long	1074266112
	.align 8
	.type	b, @object
	.size	b, 8
b:
	.long	0
	.long	1073741824
	.align 8
	.type	a, @object
	.size	a, 8
a:
	.long	0
	.long	1073217536
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC1:
	.long	0
	.long	1071644672
	.align 8
.LC2:
	.long	0
	.long	1138753536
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
