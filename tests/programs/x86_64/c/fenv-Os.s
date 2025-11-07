# exit: 0
	.file	"fenv.c"
	.text
	.type	print_num, @function
print_num:
.LFB534:
	.cfi_startproc
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
	movl	$22, %ecx
	movl	$10, %r9d
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
	movb	$10, 23(%rsp)
.L2:
	movq	%rdi, %rax
	xorl	%edx, %edx
	movq	%rcx, %r8
	movq	%rsp, %rsi
	divq	%r9
	addl	$48, %edx
	movb	%dl, (%rsp,%rcx)
	movq	%rdi, %rdx
	decq	%rcx
	movq	%rax, %rdi
	cmpq	$9, %rdx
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
	je	.L3
	call	__stack_chk_fail@PLT
.L3:
	addq	$40, %rsp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE534:
	.size	print_num, .-print_num
	.type	report, @function
report:
.LFB535:
	.cfi_startproc
	pushq	%rax
	.cfi_def_cfa_offset 16
	movl	$61, %edi
	call	fetestexcept@PLT
	movslq	%eax, %rdi
	call	print_num
	movl	$61, %edi
	popq	%rdx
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
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	subq	$16, %rsp
	.cfi_def_cfa_offset 32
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
	xorps	.LC0(%rip), %xmm0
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
	xorps	%xmm3, %xmm3
	movsd	small(%rip), %xmm0
	xorl	%edi, %edi
	movl	$0, %ebx
	mulsd	.LC2(%rip), %xmm0
	movsd	%xmm0, sink(%rip)
	movsd	sink(%rip), %xmm0
	ucomisd	%xmm3, %xmm0
	setnp	%dil
	cmovne	%rbx, %rdi
	call	print_num
	call	report
	movsd	small(%rip), %xmm0
	xorps	%xmm4, %xmm4
	xorl	%edi, %edi
	movsd	.LC4(%rip), %xmm1
	movsd	small(%rip), %xmm2
	mulsd	%xmm1, %xmm0
	mulsd	%xmm1, %xmm0
	divsd	%xmm2, %xmm0
	movsd	%xmm0, sink(%rip)
	movsd	sink(%rip), %xmm0
	ucomisd	%xmm4, %xmm0
	setnp	%dil
	cmovne	%rbx, %rdi
	call	print_num
	stmxcsr	12(%rsp)
	andl	$-32833, 12(%rsp)
	ldmxcsr	12(%rsp)
	xorps	%xmm5, %xmm5
	movsd	small(%rip), %xmm0
	mulsd	.LC2(%rip), %xmm0
	xorl	%edi, %edi
	movsd	%xmm0, sink(%rip)
	movsd	sink(%rip), %xmm0
	ucomisd	%xmm5, %xmm0
	setnp	%dil
	cmovne	%rbx, %rdi
	call	print_num
	call	report
	addq	$16, %rsp
	.cfi_def_cfa_offset 16
	xorl	%eax, %eax
	popq	%rbx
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
