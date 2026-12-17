# exit: 3
	.file	"strings.c"
	.text
	.type	print_num, @function
print_num:
.LFB650:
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
.LFE650:
	.size	print_num, .-print_num
	.type	find.constprop.0, @function
find.constprop.0:
.LFB658:
	.cfi_startproc
	movaps	(%rdi), %xmm2
	xorl	%eax, %eax
	leaq	text(%rip), %rdx
.L10:
	movups	(%rdx,%rax), %xmm1
	pcmpistri	$12, %xmm1, %xmm2
	cmpl	$15, %ecx
	jg	.L8
	pcmpistrm	$12, %xmm1, %xmm2
	jnc	.L8
	cmpl	$7, %ecx
	jg	.L8
	movslq	%ecx, %rcx
	addq	%rcx, %rax
	ret
.L8:
	pcmpistrm	$12, %xmm1, %xmm2
	je	.L11
	addq	$8, %rax
	jmp	.L10
.L11:
	orq	$-1, %rax
	ret
	.cfi_endproc
.LFE658:
	.size	find.constprop.0, .-find.constprop.0
	.type	find_any.constprop.0, @function
find_any.constprop.0:
.LFB659:
	.cfi_startproc
	movaps	(%rdi), %xmm2
	xorl	%edx, %edx
	leaq	text(%rip), %rax
.L21:
	movaps	(%rax,%rdx), %xmm1
	pcmpistri	$0, %xmm1, %xmm2
	jnc	.L19
	movslq	%ecx, %rax
	addq	%rdx, %rax
	ret
.L19:
	pcmpistrm	$0, %xmm1, %xmm2
	je	.L22
	addq	$16, %rdx
	jmp	.L21
.L22:
	orq	$-1, %rax
	ret
	.cfi_endproc
.LFE659:
	.size	find_any.constprop.0, .-find_any.constprop.0
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC4:
	.string	"abc"
.LC5:
	.string	"abd"
	.section	.text.startup,"ax",@progbits
	.globl	main
	.type	main, @function
main:
.LFB657:
	.cfi_startproc
	endbr64
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	xorl	%eax, %eax
	leaq	text(%rip), %rdx
	xorps	%xmm0, %xmm0
.L26:
	pcmpistri	$8, (%rdx,%rax), %xmm0
	je	.L29
	addq	$16, %rax
	jmp	.L26
.L29:
	movslq	%ecx, %rdi
	movl	$16, %ebx
	addq	%rax, %rdi
	call	print_num
	leaq	sets.1(%rip), %rdi
	call	find_any.constprop.0
	leaq	1(%rax), %rdi
	call	print_num
	leaq	16+sets.1(%rip), %rdi
	call	find_any.constprop.0
	leaq	1(%rax), %rdi
	call	print_num
	leaq	needles.0(%rip), %rdi
	call	find.constprop.0
	leaq	1(%rax), %rdi
	call	print_num
	leaq	16+needles.0(%rip), %rdi
	call	find.constprop.0
	leaq	1(%rax), %rdi
	call	print_num
	movl	$4, %eax
	movl	$12, %edx
	movaps	.LC0(%rip), %xmm0
	pcmpestrm	$4, .LC1(%rip), %xmm0
	movd	%xmm0, %edi
	popcntw	%di, %di
	movzwl	%di, %edi
	call	print_num
	movl	%ebx, %eax
	movl	%ebx, %edx
	movaps	.LC2(%rip), %xmm0
	pcmpestri	$24, .LC3(%rip), %xmm0
	movslq	%ecx, %rdi
	call	print_num
	movl	%ebx, %eax
	movl	%ebx, %edx
	movups	.LC4(%rip), %xmm1
	pcmpestri	$24, .LC5(%rip), %xmm1
	xorl	%eax, %eax
	popq	%rbx
	.cfi_def_cfa_offset 8
	cmpl	$2, %ecx
	sete	%al
	leal	(%rax,%rax,2), %eax
	ret
	.cfi_endproc
.LFE657:
	.size	main, .-main
	.section	.rodata
	.align 32
	.type	needles.0, @object
	.size	needles.0, 32
needles.0:
	.string	"lazy"
	.zero	11
	.string	"cat"
	.zero	12
	.align 32
	.type	sets.1, @object
	.size	sets.1, 32
sets.1:
	.string	"xz"
	.zero	13
	.string	"!?"
	.zero	13
	.align 16
	.type	text, @object
	.size	text, 64
text:
	.string	"The quick brown fox jumps over the lazy dog, then naps."
	.zero	8
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC0:
	.byte	97
	.byte	122
	.byte	65
	.byte	90
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.align 16
.LC1:
	.byte	113
	.byte	117
	.byte	105
	.byte	99
	.byte	107
	.byte	32
	.byte	98
	.byte	114
	.byte	111
	.byte	119
	.byte	110
	.byte	32
	.byte	102
	.byte	111
	.byte	120
	.byte	32
	.align 16
.LC2:
	.byte	115
	.byte	97
	.byte	109
	.byte	101
	.byte	32
	.byte	112
	.byte	114
	.byte	101
	.byte	102
	.byte	105
	.byte	120
	.byte	58
	.byte	32
	.byte	97
	.byte	98
	.byte	99
	.align 16
.LC3:
	.byte	115
	.byte	97
	.byte	109
	.byte	101
	.byte	32
	.byte	112
	.byte	114
	.byte	101
	.byte	102
	.byte	105
	.byte	120
	.byte	58
	.byte	32
	.byte	97
	.byte	98
	.byte	100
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
