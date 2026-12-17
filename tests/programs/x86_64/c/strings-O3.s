# exit: 3
	.file	"strings.c"
	.text
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC9:
	.string	"abc"
.LC10:
	.string	"abd"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB662:
	.cfi_startproc
	endbr64
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
	movdqa	.LC0(%rip), %xmm7
	pxor	%xmm1, %xmm1
	leaq	text(%rip), %r9
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
	pcmpistri	$8, %xmm7, %xmm1
	je	.L4
	.p2align 4,,10
	.p2align 3
.L2:
	addq	$16, %rax
	pcmpistri	$8, (%r9,%rax), %xmm1
	jne	.L2
.L4:
	movb	$10, 23(%rsp)
	movslq	%ecx, %rcx
	movl	$22, %esi
	movq	%rsp, %r8
	movabsq	$-3689348814741910323, %r11
	addq	%rax, %rcx
	.p2align 4,,10
	.p2align 3
.L3:
	movq	%rcx, %rax
	movq	%rsi, %r10
	mulq	%r11
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%r8,%rsi)
	movq	%rcx, %rax
	subq	$1, %rsi
	movq	%rdx, %rcx
	cmpq	$9, %rax
	ja	.L3
	movl	$24, %edx
	movl	$1, %eax
	movslq	%r10d, %rsi
	subl	%r10d, %edx
	addq	%r8, %rsi
	movq	%rax, %rdi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movdqa	.LC1(%rip), %xmm2
	movdqa	%xmm7, %xmm1
	movl	$0, %eax
	pcmpistrm	$0, %xmm7, %xmm2
	jnc	.L5
	jmp	.L7
	.p2align 4,,10
	.p2align 3
.L61:
	addq	$16, %rax
	movdqa	(%r9,%rax), %xmm1
	pcmpistrm	$0, %xmm1, %xmm2
	jc	.L7
.L5:
	pcmpistrm	$0, %xmm1, %xmm2
	jne	.L61
	orq	$-1, %rcx
	jmp	.L6
.L7:
	pcmpistri	$0, %xmm1, %xmm2
	movslq	%ecx, %rcx
	addq	%rax, %rcx
.L6:
	movb	$10, 23(%rsp)
	addq	$1, %rcx
	movl	$22, %esi
	movabsq	$-3689348814741910323, %r11
	.p2align 4,,10
	.p2align 3
.L8:
	movq	%rcx, %rax
	movq	%rsi, %r10
	mulq	%r11
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%r8,%rsi)
	movq	%rcx, %rax
	subq	$1, %rsi
	movq	%rdx, %rcx
	cmpq	$9, %rax
	ja	.L8
	movl	$24, %edx
	movl	$1, %eax
	movslq	%r10d, %rsi
	subl	%r10d, %edx
	addq	%r8, %rsi
	movq	%rax, %rdi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movdqa	.LC2(%rip), %xmm1
	movdqa	%xmm7, %xmm6
	movl	$0, %eax
	pcmpistrm	$0, %xmm7, %xmm1
	jnc	.L9
	jmp	.L11
	.p2align 4,,10
	.p2align 3
.L62:
	addq	$16, %rax
	movdqa	(%r9,%rax), %xmm6
	pcmpistrm	$0, %xmm6, %xmm1
	jc	.L11
.L9:
	pcmpistrm	$0, %xmm6, %xmm1
	jne	.L62
	orq	$-1, %rcx
	jmp	.L10
.L11:
	pcmpistri	$0, %xmm6, %xmm1
	movslq	%ecx, %rcx
	addq	%rax, %rcx
.L10:
	movb	$10, 23(%rsp)
	addq	$1, %rcx
	movl	$22, %esi
	movabsq	$-3689348814741910323, %r11
	.p2align 4,,10
	.p2align 3
.L12:
	movq	%rcx, %rax
	movq	%rsi, %r10
	mulq	%r11
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%r8,%rsi)
	movq	%rcx, %rax
	subq	$1, %rsi
	movq	%rdx, %rcx
	cmpq	$9, %rax
	ja	.L12
	movl	$24, %edx
	movl	$1, %eax
	movslq	%r10d, %rsi
	subl	%r10d, %edx
	addq	%r8, %rsi
	movq	%rax, %rdi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movdqa	.LC3(%rip), %xmm1
	xorl	%eax, %eax
	jmp	.L15
	.p2align 4,,10
	.p2align 3
.L64:
	addq	$8, %rax
.L15:
	movdqu	(%r9,%rax), %xmm5
	pcmpistri	$12, %xmm5, %xmm1
	cmpl	$15, %ecx
	jg	.L13
	pcmpistrm	$12, %xmm5, %xmm1
	movl	$0, %edx
	setc	%dl
	cmpl	$7, %ecx
	jg	.L13
	testl	%edx, %edx
	jne	.L63
.L13:
	pcmpistrm	$12, %xmm5, %xmm1
	jne	.L64
	xorl	%esi, %esi
.L14:
	movb	$10, 23(%rsp)
	movl	$22, %ecx
	movabsq	$-3689348814741910323, %r11
	.p2align 4,,10
	.p2align 3
.L16:
	movq	%rsi, %rax
	movq	%rcx, %r10
	mulq	%r11
	movq	%rsi, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%r8,%rcx)
	movq	%rsi, %rax
	subq	$1, %rcx
	movq	%rdx, %rsi
	cmpq	$9, %rax
	ja	.L16
	movl	$24, %edx
	movl	$1, %eax
	movslq	%r10d, %rsi
	subl	%r10d, %edx
	addq	%r8, %rsi
	movq	%rax, %rdi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movdqa	.LC4(%rip), %xmm1
	xorl	%eax, %eax
	jmp	.L19
	.p2align 4,,10
	.p2align 3
.L66:
	addq	$8, %rax
.L19:
	movdqu	(%r9,%rax), %xmm4
	pcmpistri	$12, %xmm4, %xmm1
	cmpl	$15, %ecx
	jg	.L17
	pcmpistrm	$12, %xmm4, %xmm1
	movl	$0, %edx
	setc	%dl
	cmpl	$7, %ecx
	jg	.L17
	testl	%edx, %edx
	jne	.L65
.L17:
	pcmpistrm	$12, %xmm4, %xmm1
	jne	.L66
	xorl	%esi, %esi
.L18:
	movb	$10, 23(%rsp)
	movl	$22, %ecx
	movabsq	$-3689348814741910323, %r10
	.p2align 4,,10
	.p2align 3
.L20:
	movq	%rsi, %rax
	movq	%rcx, %r9
	mulq	%r10
	movq	%rsi, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%r8,%rcx)
	movq	%rsi, %rax
	subq	$1, %rcx
	movq	%rdx, %rsi
	cmpq	$9, %rax
	ja	.L20
	movl	$24, %edx
	movl	$1, %eax
	movslq	%r9d, %rsi
	subl	%r9d, %edx
	addq	%r8, %rsi
	movq	%rax, %rdi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movl	$4, %eax
	movl	$12, %edx
	movb	$10, 23(%rsp)
	movdqa	.LC5(%rip), %xmm0
	pcmpestrm	$4, .LC6(%rip), %xmm0
	movl	$22, %esi
	movabsq	$-3689348814741910323, %r10
	movd	%xmm0, %ecx
	popcntw	%cx, %cx
	movzwl	%cx, %ecx
	.p2align 4,,10
	.p2align 3
.L21:
	movq	%rcx, %rax
	movq	%rsi, %r9
	mulq	%r10
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%r8,%rsi)
	movq	%rcx, %rax
	subq	$1, %rsi
	movq	%rdx, %rcx
	cmpq	$9, %rax
	ja	.L21
	movl	$24, %edx
	movl	$1, %eax
	movslq	%r9d, %rsi
	subl	%r9d, %edx
	addq	%r8, %rsi
	movq	%rax, %rdi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movl	$16, %eax
	movb	$10, 23(%rsp)
	movl	$22, %esi
	movdqa	.LC7(%rip), %xmm0
	movabsq	$-3689348814741910323, %r10
	movl	%eax, %edx
	pcmpestri	$24, .LC8(%rip), %xmm0
	movslq	%ecx, %rcx
	.p2align 4,,10
	.p2align 3
.L22:
	movq	%rcx, %rax
	movq	%rsi, %r9
	mulq	%r10
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%r8,%rsi)
	movq	%rcx, %rax
	subq	$1, %rsi
	movq	%rdx, %rcx
	cmpq	$9, %rax
	ja	.L22
	movslq	%r9d, %rdx
	movl	$1, %eax
	leaq	(%r8,%rdx), %rsi
	movl	$24, %edx
	movq	%rax, %rdi
	subl	%r9d, %edx
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movl	$16, %eax
	movdqu	.LC9(%rip), %xmm3
	movl	%eax, %edx
	pcmpestri	$24, .LC10(%rip), %xmm3
	xorl	%eax, %eax
	cmpl	$2, %ecx
	sete	%al
	leal	(%rax,%rax,2), %eax
	movq	24(%rsp), %rdx
	subq	%fs:40, %rdx
	jne	.L67
	addq	$40, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L65:
	.cfi_restore_state
	movslq	%ecx, %rcx
	leaq	1(%rax,%rcx), %rsi
	jmp	.L18
.L63:
	movslq	%ecx, %rcx
	leaq	1(%rax,%rcx), %rsi
	jmp	.L14
.L67:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE662:
	.size	main, .-main
	.section	.rodata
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
	.byte	108
	.byte	97
	.byte	122
	.byte	121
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
	.byte	99
	.byte	97
	.byte	116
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
.LC5:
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
.LC6:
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
.LC7:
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
.LC8:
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
