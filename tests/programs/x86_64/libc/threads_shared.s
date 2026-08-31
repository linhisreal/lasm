	.file	"threads_shared.c"
	.text
	.p2align 4
	.globl	address
	.type	address, @function
address:
.LFB0:
	.cfi_startproc
	endbr64
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	leaq	counter@tlsld(%rip), %rdi
	call	__tls_get_addr@PLT
	addq	$8, %rsp
	.cfi_def_cfa_offset 8
	addq	$counter@dtpoff, %rax
	ret
	.cfi_endproc
.LFE0:
	.size	address, .-address
	.p2align 4
	.globl	bump
	.type	bump, @function
bump:
.LFB1:
	.cfi_startproc
	endbr64
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	leaq	calls.0@tlsld(%rip), %rdi
	call	__tls_get_addr@PLT
	movl	calls.0@dtpoff(%rax), %ecx
	leal	1(%rcx), %ebx
	movl	%ebx, calls.0@dtpoff(%rax)
	data16	leaq	later@tlsgd(%rip), %rdi
	.value	0x6666
	rex64
	call	__tls_get_addr@PLT
	movl	(%rax), %esi
	leal	1(%rsi), %edx
	movl	%edx, (%rax)
	imull	$100, %ebx, %eax
	popq	%rbx
	.cfi_def_cfa_offset 8
	addl	%edx, %eax
	ret
	.cfi_endproc
.LFE1:
	.size	bump, .-bump
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"%d %d %d %d\n"
.LC1:
	.string	"%d %d %d\n"
.LC2:
	.string	"%g %d\n"
.LC3:
	.string	"%d %d\n"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB2:
	.cfi_startproc
	endbr64
	pushq	%r14
	.cfi_def_cfa_offset 16
	.cfi_offset 14, -16
	pushq	%r13
	.cfi_def_cfa_offset 24
	.cfi_offset 13, -24
	pushq	%r12
	.cfi_def_cfa_offset 32
	.cfi_offset 12, -32
	pushq	%rbp
	.cfi_def_cfa_offset 40
	.cfi_offset 6, -40
	pushq	%rbx
	.cfi_def_cfa_offset 48
	.cfi_offset 3, -48
	leaq	counter@tlsld(%rip), %rdi
	call	__tls_get_addr@PLT
	movq	%rax, %rbp
	movl	counter@dtpoff(%rax), %eax
	leal	2(%rax), %ebx
	movl	%ebx, counter@dtpoff(%rbp)
	movslq	%ebx, %rbx
	data16	leaq	table@tlsgd(%rip), %rdi
	.value	0x6666
	rex64
	call	__tls_get_addr@PLT
	movb	$9, 39+blank@dtpoff(%rbp)
	imulq	8(%rax), %rbx
	movq	%rax, %r12
	movq	%rbx, 8(%rax)
	data16	leaq	total@tlsgd(%rip), %rdi
	.value	0x6666
	rex64
	call	__tls_get_addr@PLT
	movq	%rax, %r13
	movsbl	blank@dtpoff(%rbp), %eax
	leal	9(%rax,%rbx), %eax
	movl	%eax, 0(%r13)
	call	address@PLT
	movsbl	39+blank@dtpoff(%rbp), %ecx
	movl	8(%r12), %edx
	leaq	.LC0(%rip), %rdi
	addl	$1, (%rax)
	movl	0(%r13), %r8d
	xorl	%eax, %eax
	movl	counter@dtpoff(%rbp), %esi
	call	printf@PLT
	call	bump@PLT
	movl	%eax, %ebx
	call	bump@PLT
	movl	%eax, %ebp
	data16	leaq	later@tlsgd(%rip), %rdi
	.value	0x6666
	rex64
	call	__tls_get_addr@PLT
	movl	%ebp, %edx
	movl	%ebx, %esi
	leaq	.LC1(%rip), %rdi
	movl	(%rax), %ecx
	xorl	%eax, %eax
	call	printf@PLT
	data16	leaq	wide@tlsgd(%rip), %rdi
	.value	0x6666
	rex64
	call	__tls_get_addr@PLT
	xorl	%esi, %esi
	leaq	.LC2(%rip), %rdi
	movsd	(%rax), %xmm0
	movl	$1, %eax
	addsd	%xmm0, %xmm0
	call	printf@PLT
	movq	fp@GOTPCREL(%rip), %rax
	movq	lr@GOTPCREL(%rip), %rdx
	leaq	.LC3(%rip), %rdi
	movl	(%rdx), %edx
	addl	%edx, (%rax)
	movq	pairs@GOTPCREL(%rip), %rax
	movq	(%rax), %rcx
	movl	24(%rax), %edx
	movq	16(%rax), %rax
	addl	(%rcx), %edx
	movl	(%rax), %esi
	xorl	%eax, %eax
	call	printf@PLT
	popq	%rbx
	.cfi_def_cfa_offset 40
	xorl	%eax, %eax
	popq	%rbp
	.cfi_def_cfa_offset 32
	popq	%r12
	.cfi_def_cfa_offset 24
	popq	%r13
	.cfi_def_cfa_offset 16
	popq	%r14
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE2:
	.size	main, .-main
	.section	.tbss,"awT",@nobits
	.align 4
	.type	calls.0, @object
	.size	calls.0, 4
calls.0:
	.zero	4
	.globl	pairs
	.section	.data.rel,"aw"
	.align 32
	.type	pairs, @object
	.size	pairs, 32
pairs:
	.quad	shared
	.long	1
	.zero	4
	.quad	fp
	.long	2
	.zero	4
	.data
	.align 4
	.type	shared, @object
	.size	shared, 4
shared:
	.long	7
	.globl	lr
	.align 4
	.type	lr, @object
	.size	lr, 4
lr:
	.long	2
	.globl	fp
	.align 4
	.type	fp, @object
	.size	fp, 4
fp:
	.long	40
	.globl	wide
	.section	.tdata,"awT",@progbits
	.align 64
	.type	wide, @object
	.size	wide, 8
wide:
	.long	0
	.long	1073217536
	.globl	later
	.align 4
	.type	later, @object
	.size	later, 4
later:
	.long	30
	.globl	total
	.section	.tbss
	.align 4
	.type	total, @object
	.size	total, 4
total:
	.zero	4
	.type	blank, @object
	.size	blank, 40
blank:
	.zero	40
	.globl	table
	.section	.tdata
	.align 16
	.type	table, @object
	.size	table, 24
table:
	.quad	1
	.quad	2
	.quad	3
	.align 4
	.type	counter, @object
	.size	counter, 4
counter:
	.long	5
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
