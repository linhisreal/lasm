	.file	"symbols.c"
	.text
	.p2align 4
	.type	add, @function
add:
.LFB0:
	.cfi_startproc
	endbr64
	leal	1(%rdi), %eax
	ret
	.cfi_endproc
.LFE0:
	.size	add, .-add
	.p2align 4
	.type	twice, @function
twice:
.LFB1:
	.cfi_startproc
	endbr64
	leal	(%rdi,%rdi), %eax
	ret
	.cfi_endproc
.LFE1:
	.size	twice, .-twice
	.p2align 4
	.type	square, @function
square:
.LFB2:
	.cfi_startproc
	endbr64
	imull	%edi, %edi
	movl	%edi, %eax
	ret
	.cfi_endproc
.LFE2:
	.size	square, .-square
	.p2align 4
	.type	choose, @function
choose:
.LFB6:
	.cfi_startproc
	endbr64
	leaq	second(%rip), %rax
	ret
	.cfi_endproc
.LFE6:
	.size	choose, .-choose
	.globl	chosen
	.type	chosen, @gnu_indirect_function
	.set	chosen,choose
	.p2align 4
	.type	second, @function
second:
.LFB5:
	.cfi_startproc
	endbr64
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	movl	%edi, %ebx
	movq	%rsi, %rdi
	subq	$16, %rsp
	.cfi_def_cfa_offset 32
	movsd	%xmm0, 8(%rsp)
	call	strlen@PLT
	pxor	%xmm0, %xmm0
	pxor	%xmm1, %xmm1
	cvtsi2sdl	%ebx, %xmm0
	mulsd	8(%rsp), %xmm0
	addq	$16, %rsp
	.cfi_def_cfa_offset 16
	cvtsi2sdq	%rax, %xmm1
	popq	%rbx
	.cfi_def_cfa_offset 8
	addsd	%xmm1, %xmm0
	ret
	.cfi_endproc
.LFE5:
	.size	second, .-second
	.p2align 4
	.type	first, @function
first:
.LFB4:
	.cfi_startproc
	endbr64
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	movl	%edi, %ebx
	movq	%rsi, %rdi
	subq	$16, %rsp
	.cfi_def_cfa_offset 32
	movsd	%xmm0, 8(%rsp)
	call	strlen@PLT
	pxor	%xmm1, %xmm1
	pxor	%xmm0, %xmm0
	cvtsi2sdq	%rax, %xmm1
	cvtsi2sdl	%ebx, %xmm0
	addsd	8(%rsp), %xmm0
	addq	$16, %rsp
	.cfi_def_cfa_offset 16
	popq	%rbx
	.cfi_def_cfa_offset 8
	addsd	%xmm1, %xmm0
	ret
	.cfi_endproc
.LFE4:
	.size	first, .-first
	.p2align 4
	.weak	given
	.type	given, @function
given:
.LFB3:
	.cfi_startproc
	endbr64
	movl	$7, %eax
	ret
	.cfi_endproc
.LFE3:
	.size	given, .-given
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"a"
.LC2:
	.string	"early %g\n"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.type	early, @function
early:
.LFB7:
	.cfi_startproc
	endbr64
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	movl	$1, %edi
	movsd	.LC1(%rip), %xmm0
	leaq	.LC0(%rip), %rsi
	call	chosen@PLT
	leaq	.LC2(%rip), %rdi
	movl	$1, %eax
	addq	$8, %rsp
	.cfi_def_cfa_offset 8
	jmp	printf@PLT
	.cfi_endproc
.LFE7:
	.size	early, .-early
	.section	.init_array,"aw"
	.align 8
	.quad	early
	.section	.rodata.str1.1
.LC3:
	.string	"%d %d %d\n"
.LC4:
	.string	"%d %d %d %d\n"
.LC5:
	.string	"%d\n"
.LC6:
	.string	"abc"
.LC8:
	.string	"ab"
.LC10:
	.string	"%g %g\n"
	.section	.text.startup
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB8:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	leaq	__start_commands(%rip), %r12
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	leaq	__stop_commands(%rip), %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	subq	$16, %rsp
	.cfi_def_cfa_offset 48
	cmpq	%rbp, %r12
	jnb	.L14
	movq	%r12, %rbx
	.p2align 4,,10
	.p2align 3
.L15:
	movl	$3, %edi
	call	*8(%rbx)
	addq	$32, %rbx
	addl	between(%rip), %eax
	movl	%eax, between(%rip)
	cmpq	%rbp, %rbx
	jb	.L15
	leaq	-1+__stop_commands(%rip), %rsi
	subq	%r12, %rsi
	shrq	$5, %rsi
	addl	$1, %esi
.L16:
	movq	__stop_nothing@GOTPCREL(%rip), %rcx
	subq	__start_nothing@GOTPCREL(%rip), %rcx
	movl	%eax, %edx
	leaq	.LC3(%rip), %rdi
	sarq	$5, %rcx
	xorl	%eax, %eax
	call	printf@PLT
	call	given
	movq	missing@GOTPCREL(%rip), %rbx
	xorl	%ecx, %ecx
	leaq	.LC4(%rip), %rdi
	movl	%eax, %r8d
	movq	kept(%rip), %rax
	testq	%rax, %rax
	sete	%cl
	xorl	%edx, %edx
	cmpq	$0, absent@GOTPCREL(%rip)
	sete	%dl
	xorl	%esi, %esi
	testq	%rbx, %rbx
	sete	%sil
	xorl	%eax, %eax
	call	printf@PLT
	testq	%rbx, %rbx
	je	.L19
	movl	$1, %edi
	call	missing@PLT
	leaq	.LC5(%rip), %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
.L19:
	movq	pointer(%rip), %rax
	leaq	.LC6(%rip), %rsi
	movl	$4, %edi
	movsd	.LC7(%rip), %xmm0
	call	*%rax
	leaq	.LC8(%rip), %rsi
	movl	$3, %edi
	movsd	%xmm0, 8(%rsp)
	movsd	.LC9(%rip), %xmm0
	call	chosen@PLT
	movsd	8(%rsp), %xmm1
	movl	$2, %eax
	leaq	.LC10(%rip), %rdi
	call	printf@PLT
	addq	$16, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 32
	xorl	%eax, %eax
	popq	%rbx
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
.L14:
	.cfi_restore_state
	movl	between(%rip), %eax
	xorl	%esi, %esi
	jmp	.L16
	.cfi_endproc
.LFE8:
	.size	main, .-main
	.globl	pointer
	.section	.data.rel.local,"aw"
	.align 8
	.type	pointer, @object
	.size	pointer, 8
pointer:
	.quad	chosen
	.globl	kept
	.section	.data.rel,"aw"
	.align 8
	.type	kept, @object
	.size	kept, 8
kept:
	.quad	missing
	.section	.rodata.str1.1
.LC11:
	.string	"square"
	.section	commands,"aw"
	.align 32
	.type	square_entry, @object
	.size	square_entry, 32
square_entry:
	.quad	.LC11
	.quad	square
	.zero	16
	.section	.rodata.str1.1
.LC12:
	.string	"twice"
	.section	commands
	.align 32
	.type	twice_entry, @object
	.size	twice_entry, 32
twice_entry:
	.quad	.LC12
	.quad	twice
	.zero	16
	.globl	between
	.data
	.align 4
	.type	between, @object
	.size	between, 4
between:
	.long	5
	.section	.rodata.str1.1
.LC13:
	.string	"add"
	.section	commands
	.align 32
	.type	add_entry, @object
	.size	add_entry, 32
add_entry:
	.quad	.LC13
	.quad	add
	.zero	16
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC1:
	.long	0
	.long	1073741824
	.align 8
.LC7:
	.long	0
	.long	1071644672
	.align 8
.LC9:
	.long	0
	.long	1074003968
	.weak	absent
	.weak	missing
	.weak	__start_nothing
	.weak	__stop_nothing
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
