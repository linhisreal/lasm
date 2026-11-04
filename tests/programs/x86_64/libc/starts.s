# exit: 3
	.file	"starts.c"
	.text
	.p2align 4
	.type	count, @function
count:
.LFB7:
	.cfi_startproc
	endbr64
	addl	$1, many(%rip)
	ret
	.cfi_endproc
.LFE7:
	.size	count, .-count
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"late"
	.text
	.p2align 4
	.type	late, @function
late:
.LFB5:
	.cfi_startproc
	endbr64
	leaq	.LC0(%rip), %rdi
	jmp	puts@PLT
	.cfi_endproc
.LFE5:
	.size	late, .-late
	.section	.rodata.str1.1
.LC1:
	.string	"hook"
	.text
	.p2align 4
	.type	hook, @function
hook:
.LFB6:
	.cfi_startproc
	endbr64
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	leaq	.LC1(%rip), %rdi
	call	puts@PLT
	leaq	late(%rip), %rdi
	addq	$8, %rsp
	.cfi_def_cfa_offset 8
	jmp	atexit@PLT
	.cfi_endproc
.LFE6:
	.size	hook, .-hook
	.section	.rodata.str1.1
.LC2:
	.string	"plain %d %d\n"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.type	plain, @function
plain:
.LFB0:
	.cfi_startproc
	endbr64
	xorl	%edx, %edx
	cmpq	$0, (%rsi)
	je	.L7
	xorl	%edx, %edx
	cmpq	$0, 8(%rsi)
	sete	%dl
.L7:
	movl	%edi, %esi
	xorl	%eax, %eax
	leaq	.LC2(%rip), %rdi
	jmp	printf@PLT
	.cfi_endproc
.LFE0:
	.size	plain, .-plain
	.section	.init_array,"aw"
	.align 8
	.quad	plain
	.section	.rodata.str1.1
.LC3:
	.string	"second %d\n"
	.section	.text.startup
	.p2align 4
	.type	second, @function
second:
.LFB1:
	.cfi_startproc
	endbr64
	movl	ready(%rip), %esi
	leaq	.LC3(%rip), %rdi
	xorl	%eax, %eax
	jmp	printf@PLT
	.cfi_endproc
.LFE1:
	.size	second, .-second
	.section	.init_array.00200,"aw"
	.align 8
	.quad	second
	.section	.rodata.str1.1
.LC4:
	.string	"first"
	.section	.text.startup
	.p2align 4
	.type	first, @function
first:
.LFB2:
	.cfi_startproc
	endbr64
	leaq	.LC4(%rip), %rdi
	movl	$1, ready(%rip)
	jmp	puts@PLT
	.cfi_endproc
.LFE2:
	.size	first, .-first
	.section	.init_array.00101,"aw"
	.align 8
	.quad	first
	.section	.rodata.str1.1
.LC5:
	.string	"bye %d\n"
	.section	.text.exit,"ax",@progbits
	.p2align 4
	.type	bye, @function
bye:
.LFB3:
	.cfi_startproc
	endbr64
	movl	many(%rip), %esi
	leaq	.LC5(%rip), %rdi
	xorl	%eax, %eax
	jmp	printf@PLT
	.cfi_endproc
.LFE3:
	.size	bye, .-bye
	.section	.fini_array,"aw"
	.align 8
	.quad	bye
	.section	.rodata.str1.1
.LC6:
	.string	"last"
	.section	.text.exit
	.p2align 4
	.type	last, @function
last:
.LFB4:
	.cfi_startproc
	endbr64
	leaq	.LC6(%rip), %rdi
	jmp	puts@PLT
	.cfi_endproc
.LFE4:
	.size	last, .-last
	.section	.fini_array.00101,"aw"
	.align 8
	.quad	last
	.section	.rodata.str1.1
.LC7:
	.string	"main %d\n"
	.section	.text.startup
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB8:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	leaq	hook(%rip), %rdi
	leaq	count(%rip), %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	movl	$100, %ebx
	subq	$8, %rsp
	.cfi_def_cfa_offset 32
	call	atexit@PLT
	jmp	.L15
	.p2align 4,,10
	.p2align 3
.L20:
	subl	$1, %ebx
	je	.L19
.L15:
	movq	%rbp, %rdi
	call	atexit@PLT
	testl	%eax, %eax
	je	.L20
	movl	$1, %eax
.L13:
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
.L19:
	.cfi_restore_state
	movl	ready(%rip), %esi
	leaq	.LC7(%rip), %rdi
	call	printf@PLT
	movl	$3, %eax
	jmp	.L13
	.cfi_endproc
.LFE8:
	.size	main, .-main
	.globl	many
	.bss
	.align 4
	.type	many, @object
	.size	many, 4
many:
	.zero	4
	.globl	ready
	.align 4
	.type	ready, @object
	.size	ready, 4
ready:
	.zero	4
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
