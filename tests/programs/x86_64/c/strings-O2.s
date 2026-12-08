# exit: 3
	.file	"strings.c"
	.text
	.p2align 4
	.type	print_num, @function
print_num:
.LFB655:
	.cfi_startproc
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
	movq	%rdi, %rcx
	movabsq	$-3689348814741910323, %r9
	movl	$22, %edi
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
	movb	$10, 23(%rsp)
	movq	%rsp, %rsi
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
	jne	.L7
	addq	$40, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L7:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE655:
	.size	print_num, .-print_num
	.p2align 4
	.type	find.constprop.0, @function
find.constprop.0:
.LFB663:
	.cfi_startproc
	movdqa	(%rdi), %xmm1
	xorl	%eax, %eax
	leaq	text(%rip), %rdx
	jmp	.L11
	.p2align 4,,10
	.p2align 3
.L20:
	addq	$8, %rax
.L11:
	movdqu	(%rdx,%rax), %xmm2
	pcmpistri	$12, %xmm2, %xmm1
	cmpl	$15, %ecx
	jg	.L9
	pcmpistrm	$12, %xmm2, %xmm1
	jnc	.L9
	cmpl	$7, %ecx
	jle	.L19
.L9:
	pcmpistrm	$12, %xmm2, %xmm1
	jne	.L20
	movq	$-1, %rax
	ret
.L19:
	movslq	%ecx, %rcx
	addq	%rcx, %rax
	ret
	.cfi_endproc
.LFE663:
	.size	find.constprop.0, .-find.constprop.0
	.p2align 4
	.type	find_any.constprop.0, @function
find_any.constprop.0:
.LFB664:
	.cfi_startproc
	movdqa	(%rdi), %xmm1
	movdqa	.LC0(%rip), %xmm3
	movl	$0, %edx
	leaq	text(%rip), %rax
	pcmpistrm	$0, %xmm3, %xmm1
	movdqa	%xmm3, %xmm2
	jnc	.L22
	jmp	.L24
	.p2align 4,,10
	.p2align 3
.L28:
	addq	$16, %rdx
	movdqa	(%rax,%rdx), %xmm2
	pcmpistrm	$0, %xmm2, %xmm1
	jc	.L24
.L22:
	pcmpistrm	$0, %xmm2, %xmm1
	jne	.L28
	orq	$-1, %rax
	ret
.L24:
	pcmpistri	$0, %xmm2, %xmm1
	movslq	%ecx, %rax
	addq	%rdx, %rax
	ret
	.cfi_endproc
.LFE664:
	.size	find_any.constprop.0, .-find_any.constprop.0
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC5:
	.string	"abc"
.LC6:
	.string	"abd"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB662:
	.cfi_startproc
	endbr64
	pxor	%xmm0, %xmm0
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	movl	$0, %eax
	pcmpistri	$8, .LC0(%rip), %xmm0
	je	.L32
	leaq	text(%rip), %rdx
	.p2align 4,,10
	.p2align 3
.L30:
	addq	$16, %rax
	pcmpistri	$8, (%rdx,%rax), %xmm0
	jne	.L30
.L32:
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
	movdqa	.LC1(%rip), %xmm0
	pcmpestrm	$4, .LC2(%rip), %xmm0
	movd	%xmm0, %edi
	popcntw	%di, %di
	movzwl	%di, %edi
	call	print_num
	movl	%ebx, %eax
	movl	%ebx, %edx
	movdqa	.LC3(%rip), %xmm0
	pcmpestri	$24, .LC4(%rip), %xmm0
	movslq	%ecx, %rdi
	call	print_num
	movl	%ebx, %eax
	movl	%ebx, %edx
	popq	%rbx
	.cfi_def_cfa_offset 8
	movdqu	.LC5(%rip), %xmm1
	pcmpestri	$24, .LC6(%rip), %xmm1
	xorl	%eax, %eax
	cmpl	$2, %ecx
	sete	%al
	leal	(%rax,%rax,2), %eax
	ret
	.cfi_endproc
.LFE662:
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
	.byte	84
	.byte	104
	.byte	101
	.byte	32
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
	.align 16
.LC1:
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
.LC2:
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
	.byte	99
	.align 16
.LC4:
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
