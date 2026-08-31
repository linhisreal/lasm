	.file	"threads.c"
	.text
	.p2align 4
	.globl	address
	.type	address, @function
address:
.LFB0:
	.cfi_startproc
	endbr64
	movq	%fs:0, %rax
	addq	$counter@tpoff, %rax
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
	movl	%fs:calls.0@tpoff, %eax
	movl	%fs:later@tpoff, %ecx
	addl	$1, %eax
	leal	1(%rcx), %edx
	movl	%eax, %fs:calls.0@tpoff
	imull	$100, %eax, %eax
	movl	%edx, %fs:later@tpoff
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
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	movl	%fs:counter@tpoff, %eax
	movsbl	%fs:blank@tpoff, %ecx
	movb	$9, %fs:39+blank@tpoff
	leaq	.LC0(%rip), %rdi
	addl	$2, %eax
	movl	%eax, %fs:counter@tpoff
	cltq
	imulq	%fs:8+table@tpoff, %rax
	movq	%rax, %fs:8+table@tpoff
	movl	%eax, %edx
	leal	9(%rcx,%rax), %eax
	movl	$9, %ecx
	movl	%eax, %fs:total@tpoff
	call	address
	addl	$1, (%rax)
	movl	%fs:counter@tpoff, %esi
	xorl	%eax, %eax
	movl	%fs:total@tpoff, %r8d
	call	printf@PLT
	leaq	.LC1(%rip), %rdi
	call	bump
	movl	%eax, %esi
	call	bump
	movl	%fs:later@tpoff, %ecx
	movl	%eax, %edx
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%esi, %esi
	movl	$1, %eax
	movsd	%fs:wide@tpoff, %xmm0
	leaq	.LC2(%rip), %rdi
	addsd	%xmm0, %xmm0
	call	printf@PLT
	movl	lr(%rip), %eax
	addl	%eax, fp(%rip)
	leaq	.LC3(%rip), %rdi
	movq	pairs(%rip), %rax
	movl	24+pairs(%rip), %edx
	addl	(%rax), %edx
	movq	16+pairs(%rip), %rax
	movl	(%rax), %esi
	xorl	%eax, %eax
	call	printf@PLT
	xorl	%eax, %eax
	addq	$8, %rsp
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
	.section	.data.rel.local,"aw"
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
