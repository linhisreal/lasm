# exit: 3
	.file	"strings.c"
	.text
	.type	print_num, @function
print_num:
.LFB655:
	.cfi_startproc
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
	movb	$10, 23(%rsp)
	movl	$22, %ecx
	movabsq	$-3689348814741910323, %r9
.L2:
	movq	%rdi, %rax
	mulq	%r9
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rsi
	addq	%rsi, %rsi
	movq	%rdi, %rax
	subq	%rsi, %rax
	addl	$48, %eax
	movb	%al, (%rsp,%rcx)
	movq	%rdi, %rax
	movq	%rdx, %rdi
	movq	%rcx, %r8
	subq	$1, %rcx
	cmpq	$9, %rax
	ja	.L2
	movl	$1, %eax
	movslq	%r8d, %rdx
	leaq	(%rsp,%rdx), %rsi
	movl	$24, %edx
	subl	%r8d, %edx
	movslq	%edx, %rdx
	movq	%rax, %rdi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	24(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L6
	addq	$40, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L6:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE655:
	.size	print_num, .-print_num
	.type	find, @function
find:
.LFB659:
	.cfi_startproc
	movl	$0, %eax
	movdqu	(%rsi), %xmm1
	jmp	.L10
.L8:
	pcmpistrm	$12, %xmm2, %xmm1
	je	.L11
	addq	$8, %rax
.L10:
	movdqu	(%rdi,%rax), %xmm2
	pcmpistri	$12, %xmm2, %xmm1
	cmpl	$15, %ecx
	jg	.L8
	pcmpistrm	$12, %xmm2, %xmm1
	jnc	.L8
	cmpl	$7, %ecx
	jg	.L8
	movslq	%ecx, %rcx
	addq	%rcx, %rax
	ret
.L11:
	movq	$-1, %rax
	ret
	.cfi_endproc
.LFE659:
	.size	find, .-find
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC7:
	.string	"abc"
.LC8:
	.string	"abd"
	.text
	.globl	main
	.type	main, @function
main:
.LFB662:
	.cfi_startproc
	endbr64
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	pxor	%xmm0, %xmm0
	pcmpistrm	$8, .LC0(%rip), %xmm0
	movl	$0, %eax
	leaq	text(%rip), %rdx
	pxor	%xmm1, %xmm1
	je	.L31
.L13:
	addq	$16, %rax
	movdqa	(%rdx,%rax), %xmm6
	pcmpistrm	$8, %xmm6, %xmm1
	jne	.L13
	pxor	%xmm1, %xmm1
	pcmpistri	$8, %xmm6, %xmm1
.L16:
	movslq	%ecx, %rdi
	addq	%rax, %rdi
	call	print_num
	movdqa	.LC1(%rip), %xmm0
	pcmpistrm	$0, .LC0(%rip), %xmm0
	jc	.L23
	movdqa	.LC0(%rip), %xmm5
	movl	$0, %eax
	movdqa	.LC1(%rip), %xmm1
	leaq	text(%rip), %rdx
	movdqa	%xmm1, %xmm2
.L15:
	pcmpistrm	$0, %xmm5, %xmm1
	je	.L24
	addq	$16, %rax
	movdqa	(%rdx,%rax), %xmm5
	pcmpistrm	$0, %xmm5, %xmm2
	jnc	.L15
.L14:
	movdqa	.LC1(%rip), %xmm1
	pcmpistri	$0, %xmm5, %xmm1
	movslq	%ecx, %rdi
	addq	%rax, %rdi
.L17:
	addq	$1, %rdi
	call	print_num
	movdqa	.LC2(%rip), %xmm0
	pcmpistrm	$0, .LC0(%rip), %xmm0
	jc	.L32
	movdqa	.LC0(%rip), %xmm4
	movl	$0, %eax
	movdqa	.LC2(%rip), %xmm1
	leaq	text(%rip), %rdx
	movdqa	%xmm1, %xmm2
.L18:
	pcmpistrm	$0, %xmm4, %xmm1
	je	.L26
	addq	$16, %rax
	movdqa	(%rdx,%rax), %xmm4
	pcmpistrm	$0, %xmm4, %xmm2
	jnc	.L18
.L20:
	movdqa	.LC2(%rip), %xmm1
	pcmpistri	$0, %xmm4, %xmm1
	movslq	%ecx, %rdi
	addq	%rax, %rdi
.L19:
	addq	$1, %rdi
	call	print_num
	leaq	needles.0(%rip), %rsi
	leaq	text(%rip), %rbx
	movq	%rbx, %rdi
	call	find
	leaq	1(%rax), %rdi
	call	print_num
	leaq	16+needles.0(%rip), %rsi
	movq	%rbx, %rdi
	call	find
	leaq	1(%rax), %rdi
	call	print_num
	movdqa	.LC3(%rip), %xmm0
	movl	$4, %eax
	movl	$12, %edx
	pcmpestrm	$4, .LC4(%rip), %xmm0
	movd	%xmm0, %edi
	movzwl	%di, %edi
	popcntl	%edi, %edi
	call	print_num
	movdqa	.LC5(%rip), %xmm0
	movl	$16, %ebx
	movl	%ebx, %eax
	movl	%ebx, %edx
	pcmpestri	$24, .LC6(%rip), %xmm0
	movslq	%ecx, %rdi
	call	print_num
	movdqu	.LC7(%rip), %xmm3
	movl	%ebx, %eax
	movl	%ebx, %edx
	pcmpestri	$24, .LC8(%rip), %xmm3
	cmpl	$2, %ecx
	sete	%al
	movzbl	%al, %eax
	leal	(%rax,%rax,2), %eax
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L31:
	.cfi_restore_state
	pcmpistri	$8, .LC0(%rip), %xmm1
	jmp	.L16
.L23:
	movdqa	.LC0(%rip), %xmm5
	movl	$0, %eax
	jmp	.L14
.L24:
	movq	$-1, %rdi
	jmp	.L17
.L32:
	movdqa	.LC0(%rip), %xmm4
	movl	$0, %eax
	jmp	.L20
.L26:
	movq	$-1, %rdi
	jmp	.L19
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
	.byte	120
	.byte	122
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
	.byte	0
	.byte	0
	.align 16
.LC2:
	.byte	33
	.byte	63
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
	.byte	0
	.byte	0
	.align 16
.LC3:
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
.LC4:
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
.LC5:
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
.LC6:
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
