# exit: 0
	.file	"inexact.c"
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
	.p2align 4
	.type	run, @function
run:
.LFB541:
	.cfi_startproc
	push	rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	sub	rsp, 48
	.cfi_def_cfa_offset 64
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 40[rsp], rax
	xor	eax, eax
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
	mov	eax, 1
	pxor	xmm0, xmm0
	movsd	xmm2, QWORD PTR .LC1[rip]
	.p2align 4,,10
	.p2align 3
.L10:
	pxor	xmm1, xmm1
	cvtsi2sd	xmm1, eax
	add	eax, 1
	mulsd	xmm1, xmm2
	addsd	xmm0, xmm1
	cmp	eax, 51
	jne	.L10
	comisd	xmm0, QWORD PTR .LC2[rip]
	jnb	.L11
	cvttsd2si	rcx, xmm0
.L12:
	mov	BYTE PTR 39[rsp], 10
	mov	esi, 22
	lea	rbx, 16[rsp]
	movabs	r9, -3689348814741910323
	.p2align 4,,10
	.p2align 3
.L13:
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
	ja	.L13
	mov	edx, 24
	mov	eax, 1
	movsx	rsi, r8d
	movsd	QWORD PTR 8[rsp], xmm0
	sub	edx, r8d
	add	rsi, rbx
	mov	rdi, rax
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	call	report
	movsd	xmm0, QWORD PTR 8[rsp]
	mov	eax, 1
	.p2align 4,,10
	.p2align 3
.L14:
	pxor	xmm2, xmm2
	movsd	xmm1, QWORD PTR one[rip]
	cvtsi2sd	xmm2, eax
	add	eax, 1
	divsd	xmm1, xmm2
	addsd	xmm0, xmm1
	cmp	eax, 51
	jne	.L14
	comisd	xmm0, QWORD PTR .LC2[rip]
	jnb	.L15
	cvttsd2si	rcx, xmm0
.L16:
	mov	BYTE PTR 39[rsp], 10
	mov	esi, 22
	movabs	r9, -3689348814741910323
	.p2align 4,,10
	.p2align 3
.L17:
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
	ja	.L17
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
	mov	rax, QWORD PTR 40[rsp]
	sub	rax, QWORD PTR fs:40
	jne	.L25
	add	rsp, 48
	.cfi_remember_state
	.cfi_def_cfa_offset 16
	pop	rbx
	.cfi_def_cfa_offset 8
	jmp	report
.L15:
	.cfi_restore_state
	subsd	xmm0, QWORD PTR .LC2[rip]
	cvttsd2si	rcx, xmm0
	btc	rcx, 63
	jmp	.L16
.L11:
	movapd	xmm1, xmm0
	subsd	xmm1, QWORD PTR .LC2[rip]
	cvttsd2si	rcx, xmm1
	btc	rcx, 63
	jmp	.L12
.L25:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE541:
	.size	run, .-run
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB542:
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
.LFE542:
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
