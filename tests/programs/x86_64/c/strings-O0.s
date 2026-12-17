# exit: 3
	.file	"strings.c"
	.text
	.type	sys3, @function
sys3:
.LFB591:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movq	%rdi, -24(%rbp)
	movq	%rsi, -32(%rbp)
	movq	%rdx, -40(%rbp)
	movq	%rcx, -48(%rbp)
	movq	-24(%rbp), %rax
	movq	-32(%rbp), %rdi
	movq	-40(%rbp), %rsi
	movq	-48(%rbp), %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE591:
	.size	sys3, .-sys3
	.type	print, @function
print:
.LFB592:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$16, %rsp
	movq	%rdi, -8(%rbp)
	movq	%rsi, -16(%rbp)
	movq	-8(%rbp), %rax
	movq	-16(%rbp), %rdx
	movq	%rdx, %rcx
	movq	%rax, %rdx
	movl	$1, %esi
	movl	$1, %edi
	call	sys3
	nop
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE592:
	.size	print, .-print
	.type	print_num, @function
print_num:
.LFB593:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$64, %rsp
	movq	%rdi, -56(%rbp)
	movq	%fs:40, %rax
	movq	%rax, -8(%rbp)
	xorl	%eax, %eax
	movl	$23, -36(%rbp)
	movl	-36(%rbp), %eax
	cltq
	movb	$10, -32(%rbp,%rax)
.L5:
	movq	-56(%rbp), %rcx
	movabsq	$-3689348814741910323, %rdx
	movq	%rcx, %rax
	mulq	%rdx
	shrq	$3, %rdx
	movq	%rdx, %rax
	salq	$2, %rax
	addq	%rdx, %rax
	addq	%rax, %rax
	subq	%rax, %rcx
	movq	%rcx, %rdx
	movl	%edx, %eax
	addl	$48, %eax
	subl	$1, -36(%rbp)
	movl	%eax, %edx
	movl	-36(%rbp), %eax
	cltq
	movb	%dl, -32(%rbp,%rax)
	movq	-56(%rbp), %rax
	movabsq	$-3689348814741910323, %rdx
	mulq	%rdx
	movq	%rdx, %rax
	shrq	$3, %rax
	movq	%rax, -56(%rbp)
	cmpq	$0, -56(%rbp)
	jne	.L5
	movl	$24, %eax
	subl	-36(%rbp), %eax
	cltq
	movl	-36(%rbp), %edx
	movslq	%edx, %rdx
	leaq	-32(%rbp), %rcx
	addq	%rcx, %rdx
	movq	%rax, %rsi
	movq	%rdx, %rdi
	call	print
	nop
	movq	-8(%rbp), %rax
	subq	%fs:40, %rax
	je	.L6
	call	__stack_chk_fail@PLT
.L6:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE593:
	.size	print_num, .-print_num
	.section	.rodata
	.align 16
	.type	text, @object
	.size	text, 64
text:
	.string	"The quick brown fox jumps over the lazy dog, then naps."
	.zero	8
	.text
	.type	load, @function
load:
.LFB594:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movq	%rdi, -24(%rbp)
	movq	-24(%rbp), %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	movdqu	(%rax), %xmm0
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE594:
	.size	load, .-load
	.type	length, @function
length:
.LFB595:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$48, %rsp
	movq	%rdi, -40(%rbp)
	pxor	%xmm0, %xmm0
	movaps	%xmm0, -16(%rbp)
	movq	$0, -24(%rbp)
.L14:
	movq	-40(%rbp), %rdx
	movq	-24(%rbp), %rax
	addq	%rdx, %rax
	movq	%rax, %rdi
	call	load
	movdqa	%xmm0, %xmm1
	movdqa	-16(%rbp), %xmm0
	pcmpistri	$8, %xmm1, %xmm0
	movl	%ecx, %eax
	pcmpistrm	$8, %xmm1, %xmm0
	movl	%eax, -28(%rbp)
	movq	-40(%rbp), %rdx
	movq	-24(%rbp), %rax
	addq	%rdx, %rax
	movq	%rax, %rdi
	call	load
	movdqa	%xmm0, %xmm1
	movdqa	-16(%rbp), %xmm0
	pcmpistri	$8, %xmm1, %xmm0
	pcmpistrm	$8, %xmm1, %xmm0
	movl	$0, %eax
	sete	%al
	testl	%eax, %eax
	je	.L12
	movl	-28(%rbp), %eax
	movslq	%eax, %rdx
	movq	-24(%rbp), %rax
	addq	%rdx, %rax
	jmp	.L15
.L12:
	addq	$16, -24(%rbp)
	jmp	.L14
.L15:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE595:
	.size	length, .-length
	.type	find_any, @function
find_any:
.LFB596:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$64, %rsp
	movq	%rdi, -56(%rbp)
	movq	%rsi, -64(%rbp)
	movq	-64(%rbp), %rax
	movq	%rax, %rdi
	call	load
	movaps	%xmm0, -32(%rbp)
	movq	$0, -40(%rbp)
.L20:
	movq	-56(%rbp), %rdx
	movq	-40(%rbp), %rax
	addq	%rdx, %rax
	movq	%rax, %rdi
	call	load
	movaps	%xmm0, -16(%rbp)
	movdqa	-16(%rbp), %xmm1
	movdqa	-32(%rbp), %xmm0
	pcmpistri	$0, %xmm1, %xmm0
	pcmpistrm	$0, %xmm1, %xmm0
	movl	$0, %eax
	setc	%al
	testl	%eax, %eax
	je	.L17
	movdqa	-16(%rbp), %xmm1
	movdqa	-32(%rbp), %xmm0
	pcmpistri	$0, %xmm1, %xmm0
	movl	%ecx, %eax
	pcmpistrm	$0, %xmm1, %xmm0
	movslq	%eax, %rdx
	movq	-40(%rbp), %rax
	addq	%rdx, %rax
	jmp	.L18
.L17:
	movdqa	-16(%rbp), %xmm1
	movdqa	-32(%rbp), %xmm0
	pcmpistri	$0, %xmm1, %xmm0
	pcmpistrm	$0, %xmm1, %xmm0
	movl	$0, %eax
	sete	%al
	testl	%eax, %eax
	je	.L19
	movq	$-1, %rax
	jmp	.L18
.L19:
	addq	$16, -40(%rbp)
	jmp	.L20
.L18:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE596:
	.size	find_any, .-find_any
	.type	find, @function
find:
.LFB597:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$48, %rsp
	movq	%rdi, -40(%rbp)
	movq	%rsi, -48(%rbp)
	movq	-48(%rbp), %rax
	movq	%rax, %rdi
	call	load
	movaps	%xmm0, -16(%rbp)
	movq	$0, -24(%rbp)
.L25:
	movq	-40(%rbp), %rdx
	movq	-24(%rbp), %rax
	addq	%rdx, %rax
	movq	%rax, %rdi
	call	load
	movdqa	%xmm0, %xmm1
	movdqa	-16(%rbp), %xmm0
	pcmpistri	$12, %xmm1, %xmm0
	movl	%ecx, %eax
	pcmpistrm	$12, %xmm1, %xmm0
	movl	%eax, -28(%rbp)
	cmpl	$15, -28(%rbp)
	jg	.L22
	movq	-40(%rbp), %rdx
	movq	-24(%rbp), %rax
	addq	%rdx, %rax
	movq	%rax, %rdi
	call	load
	movdqa	%xmm0, %xmm1
	movdqa	-16(%rbp), %xmm0
	pcmpistri	$12, %xmm1, %xmm0
	pcmpistrm	$12, %xmm1, %xmm0
	movl	$0, %eax
	setc	%al
	testl	%eax, %eax
	je	.L22
	cmpl	$7, -28(%rbp)
	jg	.L22
	movl	-28(%rbp), %eax
	movslq	%eax, %rdx
	movq	-24(%rbp), %rax
	addq	%rdx, %rax
	jmp	.L23
.L22:
	movq	-40(%rbp), %rdx
	movq	-24(%rbp), %rax
	addq	%rdx, %rax
	movq	%rax, %rdi
	call	load
	movdqa	%xmm0, %xmm1
	movdqa	-16(%rbp), %xmm0
	pcmpistri	$12, %xmm1, %xmm0
	pcmpistrm	$12, %xmm1, %xmm0
	movl	$0, %eax
	sete	%al
	testl	%eax, %eax
	je	.L24
	movq	$-1, %rax
	jmp	.L23
.L24:
	addq	$8, -24(%rbp)
	jmp	.L25
.L23:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE597:
	.size	find, .-find
	.section	.rodata
.LC0:
	.string	"azAZ"
	.string	""
	.string	""
	.string	""
	.string	""
	.string	""
	.string	""
	.string	""
	.string	""
	.string	""
	.string	""
	.string	""
	.string	""
	.text
	.type	letters, @function
letters:
.LFB598:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$64, %rsp
	movq	%rdi, -56(%rbp)
	movl	%esi, -60(%rbp)
	leaq	.LC0(%rip), %rax
	movq	%rax, %rdi
	call	load
	movaps	%xmm0, -48(%rbp)
	movq	-56(%rbp), %rax
	movq	%rax, %rdi
	call	load
	movdqa	%xmm0, %xmm1
	movdqa	-48(%rbp), %xmm0
	movl	$4, %eax
	movl	-60(%rbp), %edx
	pcmpestri	$4, %xmm1, %xmm0
	pcmpestrm	$4, %xmm1, %xmm0
	movaps	%xmm0, -32(%rbp)
	movdqa	-32(%rbp), %xmm0
	movaps	%xmm0, -16(%rbp)
	movdqa	-16(%rbp), %xmm0
	movd	%xmm0, %eax
	movzwl	%ax, %eax
	popcntl	%eax, %eax
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE598:
	.size	letters, .-letters
	.type	differ, @function
differ:
.LFB599:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$32, %rsp
	movq	%rdi, -8(%rbp)
	movq	%rsi, -16(%rbp)
	movq	-16(%rbp), %rax
	movq	%rax, %rdi
	call	load
	movaps	%xmm0, -32(%rbp)
	movq	-8(%rbp), %rax
	movq	%rax, %rdi
	call	load
	movl	$16, %eax
	movl	$16, %edx
	movdqa	-32(%rbp), %xmm1
	pcmpestri	$24, %xmm1, %xmm0
	pcmpestrm	$24, %xmm1, %xmm0
	movl	%ecx, %eax
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE599:
	.size	differ, .-differ
	.section	.rodata
.LC1:
	.string	"same prefix: abd"
.LC2:
	.string	"same prefix: abc"
.LC3:
	.string	"abd"
.LC4:
	.string	"abc"
	.text
	.globl	main
	.type	main, @function
main:
.LFB600:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	leaq	text(%rip), %rax
	movq	%rax, %rdi
	call	length
	movq	%rax, %rdi
	call	print_num
	leaq	sets.1(%rip), %rax
	movq	%rax, %rsi
	leaq	text(%rip), %rax
	movq	%rax, %rdi
	call	find_any
	addq	$1, %rax
	movq	%rax, %rdi
	call	print_num
	leaq	16+sets.1(%rip), %rax
	movq	%rax, %rsi
	leaq	text(%rip), %rax
	movq	%rax, %rdi
	call	find_any
	addq	$1, %rax
	movq	%rax, %rdi
	call	print_num
	leaq	needles.0(%rip), %rax
	movq	%rax, %rsi
	leaq	text(%rip), %rax
	movq	%rax, %rdi
	call	find
	addq	$1, %rax
	movq	%rax, %rdi
	call	print_num
	leaq	16+needles.0(%rip), %rax
	movq	%rax, %rsi
	leaq	text(%rip), %rax
	movq	%rax, %rdi
	call	find
	addq	$1, %rax
	movq	%rax, %rdi
	call	print_num
	leaq	4+text(%rip), %rax
	movl	$12, %esi
	movq	%rax, %rdi
	call	letters
	cltq
	movq	%rax, %rdi
	call	print_num
	leaq	.LC1(%rip), %rax
	movq	%rax, %rsi
	leaq	.LC2(%rip), %rax
	movq	%rax, %rdi
	call	differ
	cltq
	movq	%rax, %rdi
	call	print_num
	leaq	.LC3(%rip), %rax
	movq	%rax, %rsi
	leaq	.LC4(%rip), %rax
	movq	%rax, %rdi
	call	differ
	cmpl	$2, %eax
	jne	.L32
	movl	$3, %eax
	jmp	.L34
.L32:
	movl	$0, %eax
.L34:
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE600:
	.size	main, .-main
	.section	.rodata
	.align 32
	.type	sets.1, @object
	.size	sets.1, 32
sets.1:
	.string	"xz"
	.zero	13
	.string	"!?"
	.zero	13
	.align 32
	.type	needles.0, @object
	.size	needles.0, 32
needles.0:
	.string	"lazy"
	.zero	11
	.string	"cat"
	.zero	12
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
