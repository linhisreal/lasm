# exit: 0
	.file	"fenv.c"
	.text
	.p2align 4
	.type	report, @function
report:
.LFB540:
	.cfi_startproc
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
	movl	$61, %edi
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
	call	fetestexcept@PLT
	movb	$10, 23(%rsp)
	movl	$22, %edi
	movq	%rsp, %rsi
	movabsq	$-3689348814741910323, %r9
	movslq	%eax, %rcx
	.p2align 4,,10
	.p2align 3
.L2:
	movq	%rcx, %rax
	mulq	%r9
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %r8
	addq	%r8, %r8
	subq	%r8, %rax
	movq	%rdi, %r8
	addl	$48, %eax
	movb	%al, (%rsi,%rdi)
	movq	%rcx, %rax
	subq	$1, %rdi
	movq	%rdx, %rcx
	cmpq	$9, %rax
	ja	.L2
	movslq	%r8d, %rdx
	movl	$1, %eax
	addq	%rdx, %rsi
	movl	$24, %edx
	movq	%rax, %rdi
	subl	%r8d, %edx
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	24(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L8
	movl	$61, %edi
	addq	$40, %rsp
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
	pushq	%r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	pushq	%r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	pushq	%rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	pushq	%rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	subq	$56, %rsp
	.cfi_def_cfa_offset 96
	movq	%fs:40, %rax
	movq	%rax, 40(%rsp)
	xorl	%eax, %eax
	call	report
	movsd	one(%rip), %xmm0
	movsd	zero(%rip), %xmm1
	divsd	%xmm1, %xmm0
	movsd	%xmm0, sink(%rip)
	call	report
	movsd	zero(%rip), %xmm0
	movsd	zero(%rip), %xmm1
	divsd	%xmm1, %xmm0
	movsd	%xmm0, sink(%rip)
	call	report
	movsd	big(%rip), %xmm0
	movsd	big(%rip), %xmm1
	mulsd	%xmm1, %xmm0
	movsd	%xmm0, sink(%rip)
	call	report
	movsd	small(%rip), %xmm0
	movsd	small(%rip), %xmm1
	mulsd	%xmm1, %xmm0
	movsd	%xmm0, sink(%rip)
	call	report
	movsd	one(%rip), %xmm0
	movsd	third(%rip), %xmm1
	divsd	%xmm1, %xmm0
	movsd	%xmm0, sink(%rip)
	call	report
	movsd	one(%rip), %xmm0
	xorpd	.LC0(%rip), %xmm0
	sqrtsd	%xmm0, %xmm0
	movsd	%xmm0, sink(%rip)
	call	report
	movsd	big(%rip), %xmm0
	cvtsd2ss	%xmm0, %xmm0
	movss	%xmm0, fsink(%rip)
	call	report
	movsd	big(%rip), %xmm0
	mulsd	.LC1(%rip), %xmm0
	cvtsd2siq	%xmm0, %rax
	pxor	%xmm0, %xmm0
	cvtsi2sdq	%rax, %xmm0
	movsd	%xmm0, sink(%rip)
	call	report
	movsd	one(%rip), %xmm0
	movsd	one(%rip), %xmm1
	addsd	%xmm1, %xmm0
	movsd	%xmm0, sink(%rip)
	call	report
	stmxcsr	12(%rsp)
	orl	$32832, 12(%rsp)
	ldmxcsr	12(%rsp)
	movsd	small(%rip), %xmm0
	pxor	%xmm1, %xmm1
	movl	$0, %r13d
	movl	$1, %ebx
	movl	$2, %r12d
	leaq	38(%rsp), %rbp
	movb	$10, 39(%rsp)
	movq	%rbx, %rdi
	movq	%r12, %rdx
	mulsd	.LC2(%rip), %xmm0
	movq	%rbp, %rsi
	movsd	%xmm0, sink(%rip)
	movsd	sink(%rip), %xmm0
	ucomisd	%xmm1, %xmm0
	setnp	%al
	cmovne	%r13d, %eax
	addl	$48, %eax
	movb	%al, 38(%rsp)
	movq	%rbx, %rax
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	call	report
	pxor	%xmm1, %xmm1
	movq	%rbx, %rdi
	movq	%rbp, %rsi
	movsd	small(%rip), %xmm0
	movsd	.LC4(%rip), %xmm2
	movb	$10, 39(%rsp)
	movq	%r12, %rdx
	movsd	small(%rip), %xmm3
	mulsd	%xmm2, %xmm0
	mulsd	%xmm2, %xmm0
	divsd	%xmm3, %xmm0
	movsd	%xmm0, sink(%rip)
	movsd	sink(%rip), %xmm0
	ucomisd	%xmm1, %xmm0
	setnp	%al
	cmovne	%r13d, %eax
	addl	$48, %eax
	movb	%al, 38(%rsp)
	movq	%rbx, %rax
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	stmxcsr	12(%rsp)
	andl	$-32833, 12(%rsp)
	ldmxcsr	12(%rsp)
	movsd	small(%rip), %xmm0
	mulsd	.LC2(%rip), %xmm0
	movb	$10, 39(%rsp)
	movsd	%xmm0, sink(%rip)
	movsd	sink(%rip), %xmm0
	ucomisd	%xmm1, %xmm0
	setnp	%al
	cmovne	%r13d, %eax
	addl	$48, %eax
	movb	%al, 38(%rsp)
	movq	%rbx, %rax
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	call	report
	movq	40(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L12
	addq	$56, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	xorl	%eax, %eax
	popq	%rbx
	.cfi_def_cfa_offset 32
	popq	%rbp
	.cfi_def_cfa_offset 24
	popq	%r12
	.cfi_def_cfa_offset 16
	popq	%r13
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
