	.file	"coverage.c"
	.text
	.globl	never
	.type	never, @function
never:
.LFB0:
	.cfi_startproc
	endbr64
	addq	$1, __gcov0.never(%rip)
	leal	(%rdi,%rdi), %eax
	ret
	.cfi_endproc
.LFE0:
	.size	never, .-never
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"one"
	.text
	.globl	count
	.type	count, @function
count:
.LFB1:
	.cfi_startproc
	endbr64
	addq	$1, __gcov0.count(%rip)
	cmpl	$3, %edi
	jg	.L3
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	subq	$8, %rsp
	.cfi_def_cfa_offset 32
	movl	%edi, %ebp
	movl	$0, %ebx
	movl	$0, %eax
	testl	%edi, %edi
	jle	.L2
.L4:
	addl	$1, %ebx
	addq	$1, 32+__gcov0.count(%rip)
	cmpl	%ebx, %ebp
	je	.L14
	cmpl	$1, %ebx
	jne	.L4
	addq	$1, 16+__gcov0.count(%rip)
	leaq	.LC0(%rip), %rdi
	call	puts@PLT
	addq	$1, 24+__gcov0.count(%rip)
	jmp	.L4
.L3:
	.cfi_def_cfa_offset 8
	.cfi_restore 3
	.cfi_restore 6
	addq	$1, 8+__gcov0.count(%rip)
	movl	$1, %eax
	ret
.L14:
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -24
	.cfi_offset 6, -16
	movl	$0, %eax
.L2:
	addq	$8, %rsp
	.cfi_def_cfa_offset 24
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE1:
	.size	count, .-count
	.section	.rodata.str1.1
.LC1:
	.string	"/tmp/lasm/coverage.gcda"
.LC2:
	.string	"%d:%d "
	.text
	.globl	show
	.type	show, @function
show:
.LFB2:
	.cfi_startproc
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	subq	$1040, %rsp
	.cfi_def_cfa_offset 1072
	movq	%fs:40, %rax
	movq	%rax, 1032(%rsp)
	xorl	%eax, %eax
	addq	$1, __gcov0.show(%rip)
	movl	$0, %esi
	leaq	.LC1(%rip), %rdi
	call	open@PLT
	movl	%eax, %ebp
	addq	$1, 8+__gcov0.show(%rip)
	movq	%rsp, %rsi
	movl	$1024, %edx
	movl	%eax, %edi
	call	read@PLT
	addq	$1, 16+__gcov0.show(%rip)
	leaq	3(%rax), %rbx
	testq	%rax, %rax
	cmovns	%rax, %rbx
	sarq	$2, %rbx
	movl	%ebp, %edi
	call	close@PLT
	addq	$1, 24+__gcov0.show(%rip)
	cmpl	$3, %ebx
	jle	.L16
	leal	-4(%rbx), %ebp
	addq	$4, %rbp
	movl	$3, %ebx
	leaq	.LC2(%rip), %r12
	jmp	.L18
.L17:
	addq	$1, 40+__gcov0.show(%rip)
	addq	$1, %rbx
	cmpq	%rbp, %rbx
	je	.L16
.L18:
	movl	(%rsp,%rbx,4), %edx
	movl	%edx, %eax
	shrl	$28, %eax
	movl	$32769, %ecx
	btq	%rax, %rcx
	jnc	.L17
	addq	$1, 32+__gcov0.show(%rip)
	movl	%ebx, %esi
	movq	%r12, %rdi
	movl	$0, %eax
	call	printf@PLT
	jmp	.L17
.L16:
	addq	$1, 48+__gcov0.show(%rip)
	movl	$10, %edi
	call	putchar@PLT
	addq	$1, 56+__gcov0.show(%rip)
	movq	1032(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L22
	addq	$1040, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 32
	popq	%rbx
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
.L22:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE2:
	.size	show, .-show
	.globl	main
	.type	main, @function
main:
.LFB3:
	.cfi_startproc
	endbr64
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	addq	$1, __gcov0.main(%rip)
	leaq	.LC1(%rip), %rdi
	call	unlink@PLT
	addq	$1, 8+__gcov0.main(%rip)
	movl	$0, %ebx
.L24:
	movl	%ebx, %edi
	call	count
	addq	$1, 16+__gcov0.main(%rip)
	addl	$1, %ebx
	cmpl	$6, %ebx
	jne	.L24
	addq	$1, 24+__gcov0.main(%rip)
	call	__gcov_dump@PLT
	addq	$1, 32+__gcov0.main(%rip)
	call	show
	addq	$1, 40+__gcov0.main(%rip)
	call	__gcov_reset@PLT
	addq	$1, 48+__gcov0.main(%rip)
	movl	$9, %edi
	call	count
	addq	$1, 56+__gcov0.main(%rip)
	call	__gcov_dump@PLT
	addq	$1, 64+__gcov0.main(%rip)
	call	show
	addq	$1, 72+__gcov0.main(%rip)
	movl	$0, %eax
	popq	%rbx
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE3:
	.size	main, .-main
	.type	_sub_I_00100_0, @function
_sub_I_00100_0:
.LFB4:
	.cfi_startproc
	endbr64
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	leaq	.LPBX0(%rip), %rdi
	call	__gcov_init@PLT
	addq	$8, %rsp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE4:
	.size	_sub_I_00100_0, .-_sub_I_00100_0
	.section	.init_array.00100,"aw"
	.align 8
	.quad	_sub_I_00100_0
	.text
	.type	_sub_D_00100_1, @function
_sub_D_00100_1:
.LFB5:
	.cfi_startproc
	endbr64
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	call	__gcov_exit@PLT
	addq	$8, %rsp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE5:
	.size	_sub_D_00100_1, .-_sub_D_00100_1
	.section	.fini_array.00100,"aw"
	.align 8
	.quad	_sub_D_00100_1
	.section	.data.rel.local,"aw"
	.align 32
	.type	.LPBX1, @object
	.size	.LPBX1, 32
.LPBX1:
	.quad	__gcov_.main
	.quad	__gcov_.show
	.quad	__gcov_.count
	.quad	__gcov_.never
	.align 32
	.type	__gcov_.never, @object
	.size	__gcov_.never, 40
__gcov_.never:
	.quad	.LPBX0
	.long	1105352530
	.long	204243291
	.long	-1540324424
	.zero	4
	.long	1
	.zero	4
	.quad	__gcov0.never
	.align 32
	.type	__gcov_.count, @object
	.size	__gcov_.count, 40
__gcov_.count:
	.quad	.LPBX0
	.long	903106671
	.long	-1074968409
	.long	360320565
	.zero	4
	.long	5
	.zero	4
	.quad	__gcov0.count
	.align 32
	.type	__gcov_.show, @object
	.size	__gcov_.show, 40
__gcov_.show:
	.quad	.LPBX0
	.long	535938890
	.long	1469194411
	.long	-516645838
	.zero	4
	.long	8
	.zero	4
	.quad	__gcov0.show
	.section	.rodata.str1.1
.LC3:
	.string	"/tmp/lasm/coverage.gcda"
	.section	.data.rel,"aw"
	.align 32
	.type	.LPBX0, @object
	.size	.LPBX0, 112
.LPBX0:
	.long	1110651690
	.zero	4
	.quad	0
	.long	-1315626969
	.long	1909185125
	.quad	.LC3
	.quad	__gcov_merge_add
	.quad	0
	.quad	0
	.quad	0
	.quad	0
	.quad	0
	.quad	0
	.quad	0
	.long	4
	.zero	4
	.quad	.LPBX1
	.section	.data.rel.local
	.align 32
	.type	__gcov_.main, @object
	.size	__gcov_.main, 40
__gcov_.main:
	.quad	.LPBX0
	.long	108032747
	.long	57757990
	.long	756687484
	.zero	4
	.long	10
	.zero	4
	.quad	__gcov0.main
	.local	__gcov0.never
	.comm	__gcov0.never,8,8
	.local	__gcov0.count
	.comm	__gcov0.count,40,32
	.local	__gcov0.show
	.comm	__gcov0.show,64,32
	.local	__gcov0.main
	.comm	__gcov0.main,80,32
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
