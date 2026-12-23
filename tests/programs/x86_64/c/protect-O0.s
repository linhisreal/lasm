	.file	"protect.c"
	.text
	.type	call, @function
call:
.LFB0:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movq	%rdi, -24(%rbp)
	movq	%rsi, -32(%rbp)
	movq	%rdx, -40(%rbp)
	movq	%rcx, -48(%rbp)
	movq	%r8, -56(%rbp)
	movq	-56(%rbp), %r10
	movq	$-1, %r8
	movl	$0, %r9d
	movq	-24(%rbp), %rax
	movq	-32(%rbp), %rdi
	movq	-40(%rbp), %rsi
	movq	-48(%rbp), %rdx
#APP
# 7 "protect.c" 1
	syscall
# 0 "" 2
#NO_APP
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE0:
	.size	call, .-call
	.local	page
	.comm	page,8192,4096
	.section	.rodata
.LC0:
	.string	"%ld\n"
.LC1:
	.string	"%c%c%c\n"
.LC2:
	.string	"%ld %ld\n"
.LC3:
	.string	"%d\n"
.LC4:
	.string	"%d %c\n"
	.text
	.globl	main
	.type	main, @function
main:
.LFB1:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%rbx
	subq	$24, %rsp
	.cfi_offset 3, -24
	movl	$34, %r8d
	movl	$3, %ecx
	movl	$16384, %edx
	movl	$0, %esi
	movl	$9, %edi
	call	call
	movq	%rax, -24(%rbp)
	movl	$0, -28(%rbp)
	jmp	.L4
.L5:
	movl	-28(%rbp), %eax
	leal	4095(%rax), %edx
	testl	%eax, %eax
	cmovs	%edx, %eax
	sarl	$12, %eax
	leal	97(%rax), %ecx
	movl	-28(%rbp), %eax
	movslq	%eax, %rdx
	movq	-24(%rbp), %rax
	addq	%rdx, %rax
	movl	%ecx, %edx
	movb	%dl, (%rax)
	addl	$1, -28(%rbp)
.L4:
	cmpl	$16383, -28(%rbp)
	jle	.L5
	movq	-24(%rbp), %rax
	addq	$1, %rax
	movl	$0, %r8d
	movl	$1, %ecx
	movl	$4096, %edx
	movq	%rax, %rsi
	movl	$10, %edi
	call	call
	movq	%rax, %rsi
	leaq	.LC0(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	movq	-24(%rbp), %rax
	addq	$4096, %rax
	movl	$0, %r8d
	movl	$0, %ecx
	movl	$4096, %edx
	movq	%rax, %rsi
	movl	$10, %edi
	call	call
	movq	%rax, %rsi
	leaq	.LC0(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	movq	-24(%rbp), %rax
	addq	$4096, %rax
	movl	$0, %r8d
	movl	$3, %ecx
	movq	%rax, %rdx
	movl	$1, %esi
	movl	$1, %edi
	call	call
	movq	%rax, %rsi
	leaq	.LC0(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	movq	-24(%rbp), %rax
	addq	$4096, %rax
	movl	$0, %r8d
	movl	$1, %ecx
	movl	$4096, %edx
	movq	%rax, %rsi
	movl	$10, %edi
	call	call
	movq	%rax, %rsi
	leaq	.LC0(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	movq	-24(%rbp), %rax
	addq	$8192, %rax
	movzbl	(%rax), %eax
	movsbl	%al, %ecx
	movq	-24(%rbp), %rax
	addq	$4096, %rax
	movzbl	(%rax), %eax
	movsbl	%al, %edx
	movq	-24(%rbp), %rax
	addq	$4095, %rax
	movzbl	(%rax), %eax
	movsbl	%al, %eax
	movl	%eax, %esi
	leaq	.LC1(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	movq	-24(%rbp), %rax
	addq	$8192, %rax
	movl	$0, %r8d
	movl	$0, %ecx
	movl	$4096, %edx
	movq	%rax, %rsi
	movl	$11, %edi
	call	call
	movq	%rax, %rsi
	leaq	.LC0(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	movq	-24(%rbp), %rax
	addq	$12288, %rax
	movl	$0, %r8d
	movl	$3, %ecx
	movl	$5, %edx
	movq	%rax, %rsi
	movl	$10, %edi
	call	call
	movq	%rax, %rbx
	movq	-24(%rbp), %rax
	movl	$0, %r8d
	movl	$3, %ecx
	movl	$12288, %edx
	movq	%rax, %rsi
	movl	$10, %edi
	call	call
	movq	%rbx, %rdx
	movq	%rax, %rsi
	leaq	.LC2(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	movq	-24(%rbp), %rax
	addq	$4096, %rax
	movl	$0, %r8d
	movl	$3, %ecx
	movl	$1, %edx
	movq	%rax, %rsi
	movl	$10, %edi
	call	call
	movq	%rax, %rsi
	leaq	.LC0(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	movq	-24(%rbp), %rax
	addq	$4096, %rax
	movb	$122, (%rax)
	movq	-24(%rbp), %rax
	addq	$8192, %rax
	movl	$50, %r8d
	movl	$1, %ecx
	movl	$4096, %edx
	movq	%rax, %rsi
	movl	$9, %edi
	call	call
	movq	-24(%rbp), %rdx
	addq	$8192, %rdx
	cmpq	%rdx, %rax
	sete	%al
	movzbl	%al, %eax
	movl	%eax, %esi
	leaq	.LC3(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	movq	-24(%rbp), %rax
	addq	$4096, %rax
	movzbl	(%rax), %eax
	movsbl	%al, %edx
	movq	-24(%rbp), %rax
	addq	$8192, %rax
	movzbl	(%rax), %eax
	movsbl	%al, %eax
	movl	%eax, %esi
	leaq	.LC4(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	leaq	page(%rip), %rax
	movl	$0, %r8d
	movl	$1, %ecx
	movl	$1, %edx
	movq	%rax, %rsi
	movl	$10, %edi
	call	call
	movq	%rax, %rsi
	leaq	.LC0(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	movb	$7, 4096+page(%rip)
	movzbl	page(%rip), %eax
	movsbl	%al, %edx
	movzbl	4096+page(%rip), %eax
	movsbl	%al, %eax
	addl	%edx, %eax
	movl	%eax, %esi
	leaq	.LC3(%rip), %rax
	movq	%rax, %rdi
	movl	$0, %eax
	call	printf@PLT
	movl	$0, %eax
	movq	-8(%rbp), %rbx
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE1:
	.size	main, .-main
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
