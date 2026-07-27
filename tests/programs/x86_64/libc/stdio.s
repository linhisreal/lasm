	.file	"stdio.c"
	.text
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"%d [%s]\n"
	.text
	.p2align 4
	.type	rest, @function
rest:
.LFB0:
	.cfi_startproc
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	movq	%rdi, %rbx
	subq	$208, %rsp
	.cfi_def_cfa_offset 224
	movq	%rdx, 48(%rsp)
	movq	%rcx, 56(%rsp)
	movq	%r8, 64(%rsp)
	movq	%r9, 72(%rsp)
	testb	%al, %al
	je	.L2
	movaps	%xmm0, 80(%rsp)
	movaps	%xmm1, 96(%rsp)
	movaps	%xmm2, 112(%rsp)
	movaps	%xmm3, 128(%rsp)
	movaps	%xmm4, 144(%rsp)
	movaps	%xmm5, 160(%rsp)
	movaps	%xmm6, 176(%rsp)
	movaps	%xmm7, 192(%rsp)
.L2:
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
	leaq	224(%rsp), %rax
	movq	%rsi, %rdx
	movq	%rbx, %rdi
	movq	%rax, 8(%rsp)
	movl	$12, %esi
	movq	%rsp, %rcx
	leaq	32(%rsp), %rax
	movl	$16, (%rsp)
	movl	$48, 4(%rsp)
	movq	%rax, 16(%rsp)
	call	vsnprintf@PLT
	movq	%rbx, %rdx
	leaq	.LC0(%rip), %rdi
	movl	%eax, %esi
	xorl	%eax, %eax
	call	printf@PLT
	movq	24(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L6
	addq	$208, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 16
	popq	%rbx
	.cfi_def_cfa_offset 8
	ret
.L6:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE0:
	.size	rest, .-rest
	.section	.rodata.str1.1
.LC1:
	.string	"%lld %llu %llx %zu %ld %p\n"
.LC3:
	.string	"abc"
	.section	.rodata.str1.8,"aMS",@progbits,1
	.align 8
.LC4:
	.string	"%s|%10s|%-10s|%.2s|%c|%%|%*d|%-*d|%.*f\n"
	.align 8
.LC13:
	.string	"%d %f %d %f %d %f %d %f %d %f %d %f %d %f %d %f %d %f %d %f\n"
	.section	.rodata.str1.1
.LC16:
	.string	"some"
.LC17:
	.string	"%s and %d"
.LC18:
	.string	"%d"
.LC19:
	.string	"%d\n"
.LC20:
	.string	"1234%n"
.LC21:
	.string	" %d\n"
	.section	.rodata.str1.8
	.align 8
.LC22:
	.ascii	"a line longer th"
	.string	"an the buffer that printf collects its output in, so that it goes out on its own: .............................................................................................................................................................................."
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB1:
	.cfi_startproc
	endbr64
	pushq	%r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	pushq	%r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	leaq	28+values.3(%rip), %r12
	pushq	%rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	leaq	ints.2(%rip), %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	leaq	112(%rbp), %r13
	subq	$104, %rsp
	.cfi_def_cfa_offset 144
	movq	%fs:40, %rax
	movq	%rax, 88(%rsp)
	xorl	%eax, %eax
	.p2align 4,,10
	.p2align 3
.L8:
	leaq	values.3(%rip), %rbx
	.p2align 4,,10
	.p2align 3
.L9:
	movl	(%rbx), %esi
	movq	0(%rbp), %rdi
	xorl	%eax, %eax
	addq	$4, %rbx
	call	printf@PLT
	cmpq	%r12, %rbx
	jne	.L9
	movl	$10, %edi
	addq	$8, %rbp
	call	putchar@PLT
	cmpq	%r13, %rbp
	jne	.L8
	leaq	floats.0(%rip), %rbp
	leaq	144+doubles.1(%rip), %r12
	leaq	112(%rbp), %r13
	.p2align 4,,10
	.p2align 3
.L10:
	leaq	doubles.1(%rip), %rbx
	.p2align 4,,10
	.p2align 3
.L11:
	movsd	(%rbx), %xmm0
	movq	0(%rbp), %rdi
	movl	$1, %eax
	addq	$8, %rbx
	call	printf@PLT
	cmpq	%r12, %rbx
	jne	.L11
	movl	$10, %edi
	addq	$8, %rbp
	call	putchar@PLT
	cmpq	%r13, %rbp
	jne	.L10
	subq	$8, %rsp
	.cfi_def_cfa_offset 152
	movl	$88, %r9d
	xorl	%eax, %eax
	movl	$77, %r8d
	pushq	$4660
	.cfi_def_cfa_offset 160
	movabsq	$81985529216486895, %rcx
	movq	$-1, %rdx
	movabsq	$-9223372036854775808, %rsi
	leaq	.LC1(%rip), %rdi
	call	printf@PLT
	movl	$120, %r9d
	movl	$1, %eax
	movl	$2, (%rsp)
	pushq	$7
	.cfi_def_cfa_offset 168
	leaq	.LC3(%rip), %r8
	movsd	.LC2(%rip), %xmm0
	leaq	.LC4(%rip), %rdi
	pushq	$5
	.cfi_def_cfa_offset 176
	movq	%r8, %rsi
	movq	%r8, %rcx
	movq	%r8, %rdx
	pushq	$7
	.cfi_def_cfa_offset 184
	pushq	$5
	.cfi_def_cfa_offset 192
	call	printf@PLT
	addq	$40, %rsp
	.cfi_def_cfa_offset 152
	movabsq	$4622100592565682176, %rax
	movabsq	$4621537642612260864, %rdx
	pushq	%rax
	.cfi_def_cfa_offset 160
	movsd	.LC5(%rip), %xmm7
	movl	$5, %r9d
	movl	$4, %r8d
	pushq	$10
	.cfi_def_cfa_offset 168
	movsd	.LC6(%rip), %xmm6
	movl	$3, %ecx
	movl	$1, %esi
	pushq	%rdx
	.cfi_def_cfa_offset 176
	movsd	.LC7(%rip), %xmm5
	movl	$2, %edx
	leaq	.LC13(%rip), %rdi
	pushq	$9
	.cfi_def_cfa_offset 184
	movsd	.LC8(%rip), %xmm4
	movl	$8, %eax
	pushq	$8
	.cfi_def_cfa_offset 192
	movsd	.LC9(%rip), %xmm3
	pushq	$7
	.cfi_def_cfa_offset 200
	movsd	.LC10(%rip), %xmm2
	pushq	$6
	.cfi_def_cfa_offset 208
	movsd	.LC11(%rip), %xmm1
	movsd	.LC12(%rip), %xmm0
	call	printf@PLT
	addq	$64, %rsp
	.cfi_def_cfa_offset 144
	movl	$1234567, %ecx
	xorl	%eax, %eax
	leaq	16(%rsp), %rbx
	leaq	.LC16(%rip), %rdx
	leaq	.LC17(%rip), %rsi
	movq	%rbx, %rdi
	call	rest
	movl	$5, %edx
	xorl	%eax, %eax
	movq	%rbx, %rdi
	leaq	.LC18(%rip), %rsi
	call	rest
	movl	$7, %esi
	leaq	.LC19(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	leaq	12(%rsp), %rsi
	leaq	.LC20(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	movl	12(%rsp), %esi
	leaq	.LC21(%rip), %rdi
	xorl	%eax, %eax
	call	printf@PLT
	leaq	.LC22(%rip), %rdi
	call	puts@PLT
	movq	88(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L18
	addq	$104, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	xorl	%eax, %eax
	popq	%rbx
	.cfi_def_cfa_offset 32
	popq	%rbp
	.cfi_def_cfa_offset 24
	popq	%r12
	.cfi_def_cfa_offset 16
	popq	%r13
	.cfi_def_cfa_offset 8
	ret
.L18:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE1:
	.size	main, .-main
	.section	.rodata.str1.1
.LC23:
	.string	"[%f]"
.LC24:
	.string	"[%.0f]"
.LC25:
	.string	"[%12.3f]"
.LC26:
	.string	"[%-12.1f]"
.LC27:
	.string	"[%+012.2f]"
.LC28:
	.string	"[%e]"
.LC29:
	.string	"[%.12e]"
.LC30:
	.string	"[%g]"
.LC31:
	.string	"[%.3g]"
.LC32:
	.string	"[%#.9g]"
.LC33:
	.string	"[%.17g]"
.LC34:
	.string	"[%a]"
.LC35:
	.string	"[%.2A]"
.LC36:
	.string	"[%G]"
	.section	.data.rel.ro.local,"aw"
	.align 32
	.type	floats.0, @object
	.size	floats.0, 112
floats.0:
	.quad	.LC23
	.quad	.LC24
	.quad	.LC25
	.quad	.LC26
	.quad	.LC27
	.quad	.LC28
	.quad	.LC29
	.quad	.LC30
	.quad	.LC31
	.quad	.LC32
	.quad	.LC33
	.quad	.LC34
	.quad	.LC35
	.quad	.LC36
	.section	.rodata
	.align 32
	.type	doubles.1, @object
	.size	doubles.1, 144
doubles.1:
	.long	0
	.long	0
	.long	0
	.long	-2147483648
	.long	0
	.long	1072693248
	.long	-1717986918
	.long	1069128089
	.long	0
	.long	1074003968
	.long	0
	.long	1074528256
	.long	1431655765
	.long	-1076538027
	.long	536870912
	.long	1107468383
	.long	1417674752
	.long	1100836660
	.long	-1998362383
	.long	1055193269
	.long	-900217577
	.long	1155522949
	.long	1
	.long	0
	.long	-1
	.long	2146435071
	.long	0
	.long	2146435072
	.long	0
	.long	-1048576
	.long	-350469331
	.long	1058682594
	.long	0
	.long	1093567615
	.long	-1546188227
	.long	1076100464
	.section	.rodata.str1.1
.LC37:
	.string	"[%d]"
.LC38:
	.string	"[%8d]"
.LC39:
	.string	"[%-8d]"
.LC40:
	.string	"[%08d]"
.LC41:
	.string	"[%+d]"
.LC42:
	.string	"[% d]"
.LC43:
	.string	"[%.5d]"
.LC44:
	.string	"[%10.4d]"
.LC45:
	.string	"[%u]"
.LC46:
	.string	"[%x]"
.LC47:
	.string	"[%#X]"
.LC48:
	.string	"[%#o]"
.LC49:
	.string	"[%hhd]"
.LC50:
	.string	"[%hu]"
	.section	.data.rel.ro.local
	.align 32
	.type	ints.2, @object
	.size	ints.2, 112
ints.2:
	.quad	.LC37
	.quad	.LC38
	.quad	.LC39
	.quad	.LC40
	.quad	.LC41
	.quad	.LC42
	.quad	.LC43
	.quad	.LC44
	.quad	.LC45
	.quad	.LC46
	.quad	.LC47
	.quad	.LC48
	.quad	.LC49
	.quad	.LC50
	.section	.rodata
	.align 16
	.type	values.3, @object
	.size	values.3, 28
values.3:
	.long	0
	.long	1
	.long	-1
	.long	42
	.long	-12345
	.long	2147483647
	.long	-2147483648
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC2:
	.long	-266631570
	.long	1074340345
	.align 8
.LC5:
	.long	0
	.long	1075904512
	.align 8
.LC6:
	.long	0
	.long	1075707904
	.align 8
.LC7:
	.long	0
	.long	1075445760
	.align 8
.LC8:
	.long	0
	.long	1075183616
	.align 8
.LC9:
	.long	0
	.long	1074921472
	.align 8
.LC10:
	.long	0
	.long	1074528256
	.align 8
.LC11:
	.long	0
	.long	1074003968
	.align 8
.LC12:
	.long	0
	.long	1073217536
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
