	.file	"profile.cpp"
	.text
	.p2align 4
	.globl	_Z3mixdid
	.type	_Z3mixdid, @function
_Z3mixdid:
.LFB76:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
1:	call	*mcount@GOTPCREL(%rip)
	movl	_ZL4work(%rip), %eax
	addl	$1, %eax
	popq	%rbp
	.cfi_def_cfa 7, 8
	movl	%eax, _ZL4work(%rip)
	movapd	%xmm0, %xmm2
	pxor	%xmm0, %xmm0
	cvtsi2sdl	%edi, %xmm0
	mulsd	%xmm2, %xmm0
	addsd	%xmm1, %xmm0
	ret
	.cfi_endproc
.LFE76:
	.size	_Z3mixdid, .-_Z3mixdid
	.p2align 4
	.globl	_Z5inneri
	.type	_Z5inneri, @function
_Z5inneri:
.LFB77:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
1:	call	*mcount@GOTPCREL(%rip)
	testl	%edi, %edi
	jle	.L3
	xorl	%eax, %eax
	.p2align 4,,10
	.p2align 3
.L5:
	movl	_ZL4work(%rip), %edx
	addl	%eax, %edx
	addl	$1, %eax
	movl	%edx, _ZL4work(%rip)
	cmpl	%eax, %edi
	jne	.L5
.L3:
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE77:
	.size	_Z5inneri, .-_Z5inneri
	.p2align 4
	.globl	_Z5outeri
	.type	_Z5outeri, @function
_Z5outeri:
.LFB78:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%rbx
	.cfi_offset 3, -24
1:	call	*mcount@GOTPCREL(%rip)
	movl	%edi, %ebx
	call	_Z5inneri
	movl	%ebx, %edi
	call	_Z5inneri
	movl	%ebx, %edi
	call	_Z5inneri
	movl	_ZL4work(%rip), %eax
	movq	-8(%rbp), %rbx
	addl	$1, %eax
	movl	%eax, _ZL4work(%rip)
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE78:
	.size	_Z5outeri, .-_Z5outeri
	.p2align 4
	.globl	_Z4manyPKcz
	.type	_Z4manyPKcz, @function
_Z4manyPKcz:
.LFB79:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$208, %rsp
1:	call	*mcount@GOTPCREL(%rip)
	movq	%rsi, -168(%rbp)
	movq	%rdx, -160(%rbp)
	movq	%rcx, -152(%rbp)
	movq	%r8, -144(%rbp)
	movq	%r9, -136(%rbp)
	testb	%al, %al
	je	.L9
	movaps	%xmm0, -128(%rbp)
	movaps	%xmm1, -112(%rbp)
	movaps	%xmm2, -96(%rbp)
	movaps	%xmm3, -80(%rbp)
	movaps	%xmm4, -64(%rbp)
	movaps	%xmm5, -48(%rbp)
	movaps	%xmm6, -32(%rbp)
	movaps	%xmm7, -16(%rbp)
.L9:
	movq	%fs:40, %rax
	movq	%rax, -184(%rbp)
	xorl	%eax, %eax
	leaq	16(%rbp), %rax
	movl	$8, -208(%rbp)
	movq	%rax, -200(%rbp)
	leaq	-176(%rbp), %rax
	movq	%rax, -192(%rbp)
	movzbl	(%rdi), %eax
	movl	$48, -204(%rbp)
	testb	%al, %al
	je	.L19
	movq	-192(%rbp), %r9
	movsd	.LC0(%rip), %xmm1
	leaq	16(%rbp), %rsi
	xorl	%edx, %edx
	movl	$48, %ecx
	movl	$8, %r8d
	jmp	.L17
	.p2align 4,,10
	.p2align 3
.L11:
	cmpl	$175, %ecx
	ja	.L15
	movl	%ecx, %eax
	addl	$16, %ecx
	addq	%r9, %rax
.L16:
	movsd	(%rax), %xmm0
	addq	$1, %rdi
	mulsd	%xmm1, %xmm0
	cvttsd2sil	%xmm0, %eax
	addl	%eax, %edx
	movzbl	(%rdi), %eax
	testb	%al, %al
	je	.L8
.L17:
	cmpb	$100, %al
	jne	.L11
	cmpl	$47, %r8d
	ja	.L12
	movl	%r8d, %eax
	addl	$8, %r8d
	addq	%r9, %rax
	movl	(%rax), %eax
.L22:
	addq	$1, %rdi
	addl	%eax, %edx
	movzbl	(%rdi), %eax
	testb	%al, %al
	jne	.L17
.L8:
	movq	-184(%rbp), %rax
	subq	%fs:40, %rax
	jne	.L21
	leave
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	movl	%edx, %eax
	ret
	.p2align 4,,10
	.p2align 3
.L15:
	.cfi_restore_state
	movq	%rsi, %rax
	addq	$8, %rsi
	jmp	.L16
	.p2align 4,,10
	.p2align 3
.L12:
	movq	%rsi, %rax
	addq	$8, %rsi
	movl	(%rax), %eax
	jmp	.L22
	.p2align 4,,10
	.p2align 3
.L19:
	xorl	%edx, %edx
	jmp	.L8
.L21:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE79:
	.size	_Z4manyPKcz, .-_Z4manyPKcz
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC1:
	.string	"dfdfdf"
.LC2:
	.string	"d"
.LC4:
	.string	"mix"
.LC5:
	.string	"inner"
.LC6:
	.string	"outer"
.LC7:
	.string	"many"
.LC13:
	.string	"%g %d\n"
.LC15:
	.string	"%g\n"
.LC16:
	.string	"/tmp"
.LC17:
	.string	"gmon.out"
.LC18:
	.string	"%.4s %d\n"
.LC19:
	.string	"times: %d %d %.7s %c\n"
.LC20:
	.string	"bad record %d\n"
.LC21:
	.string	"ticks: %d\n"
.LC22:
	.string	"%s: %u\n"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB82:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$136, %rsp
	.cfi_offset 15, -24
	.cfi_offset 14, -32
	.cfi_offset 13, -40
	.cfi_offset 12, -48
	.cfi_offset 3, -56
1:	call	*mcount@GOTPCREL(%rip)
	leaq	.LC2(%rip), %rdi
	movl	$5, %ecx
	movsd	.LC8(%rip), %xmm2
	movsd	.LC9(%rip), %xmm1
	movl	$3, %edx
	movl	$1, %esi
	movsd	.LC10(%rip), %xmm0
	movq	%fs:40, %rax
	movq	%rax, -56(%rbp)
	movl	_ZL4work(%rip), %eax
	testl	%eax, %eax
	leaq	.LC1(%rip), %rax
	cmovne	%rax, %rdi
	movl	$3, %eax
	call	_Z4manyPKcz
	movsd	.LC11(%rip), %xmm1
	movl	$2, %edi
	movsd	.LC12(%rip), %xmm0
	movl	%eax, %ebx
	call	_Z3mixdid
	movl	%ebx, %edx
	movl	$2, %edi
	xorl	%ebx, %ebx
	leaq	.LC13(%rip), %rsi
	movl	$1, %eax
	call	__printf_chk@PLT
	movq	$0x000000000, -168(%rbp)
	.p2align 4,,10
	.p2align 3
.L25:
	pxor	%xmm0, %xmm0
	movsd	.LC14(%rip), %xmm1
	movl	$2, %edi
	cvtsi2sdl	%ebx, %xmm0
	addl	$1, %ebx
	call	_Z3mixdid
	addsd	-168(%rbp), %xmm0
	movsd	%xmm0, -168(%rbp)
	cmpl	$1000, %ebx
	jne	.L25
	movl	$2, %edi
	movl	$1, %eax
	movl	$10, %ebx
	leaq	.LC15(%rip), %rsi
	call	__printf_chk@PLT
	.p2align 4,,10
	.p2align 3
.L26:
	movl	_ZL4work(%rip), %edi
	andl	$1, %edi
	addl	$20000, %edi
	call	_Z5outeri
	subl	$1, %ebx
	jne	.L26
	leaq	.LC16(%rip), %rdi
	leaq	.LC17(%rip), %r15
	call	chdir@PLT
	leaq	_ZZ4mainE3all(%rip), %r13
	call	_mcleanup@PLT
	xorl	%esi, %esi
	movq	%r15, %rdi
	xorl	%eax, %eax
	call	open@PLT
	movq	%r13, %rsi
	movl	$131072, %edx
	movl	%eax, %r12d
	movl	%eax, %edi
	call	read@PLT
	movl	%r12d, %edi
	movq	%rax, %r14
	call	close@PLT
	movq	%r15, %rdi
	addq	%r13, %r14
	call	unlink@PLT
	movq	%r13, %rdx
	movl	$2, %edi
	xorl	%eax, %eax
	movzbl	4+_ZZ4mainE3all(%rip), %ecx
	leaq	.LC18(%rip), %rsi
	addq	$20, %r13
	call	__printf_chk@PLT
	pxor	%xmm0, %xmm0
	leaq	.LC5(%rip), %rax
	leaq	.LC4(%rip), %rsi
	movq	%rax, %xmm4
	movaps	%xmm0, -160(%rbp)
	movq	%rsi, %xmm0
	leaq	.LC7(%rip), %rax
	punpcklqdq	%xmm4, %xmm0
	movq	%rax, %xmm5
	leaq	.LC6(%rip), %rsi
	movl	$0, -144(%rbp)
	movaps	%xmm0, -128(%rbp)
	movq	%rsi, %xmm0
	leaq	_Z5inneri(%rip), %rax
	leaq	_Z3mixdid(%rip), %rsi
	punpcklqdq	%xmm5, %xmm0
	movq	%rax, %xmm6
	leaq	_Z4manyPKcz(%rip), %rax
	movaps	%xmm0, -112(%rbp)
	movq	%rsi, %xmm0
	leaq	_Z5outeri(%rip), %rsi
	movq	%rax, %xmm7
	punpcklqdq	%xmm6, %xmm0
	leaq	main(%rip), %rax
	movaps	%xmm0, -96(%rbp)
	movq	%rsi, %xmm0
	punpcklqdq	%xmm7, %xmm0
	movq	%rax, -64(%rbp)
	movaps	%xmm0, -80(%rbp)
	cmpq	%r14, %r13
	jnb	.L27
	leaq	.LC19(%rip), %r12
	.p2align 4,,10
	.p2align 3
.L40:
	movzbl	0(%r13), %edx
	testl	%edx, %edx
	je	.L57
	cmpl	$1, %edx
	jne	.L31
	movq	9(%r13), %rdi
	xorl	%eax, %eax
	movq	$-1, %rcx
	leaq	-96(%rbp), %rsi
.L38:
	movq	(%rsi,%rax,8), %rdx
	cmpq	%rdx, %rdi
	jb	.L32
	movl	%eax, %r8d
	movslq	%ecx, %r9
	testl	%ecx, %ecx
	jns	.L33
	movslq	%eax, %rcx
.L32:
	addq	$1, %rax
	cmpq	$5, %rax
	jne	.L38
.L35:
	testl	%ecx, %ecx
	js	.L39
	movl	17(%r13), %eax
	addl	%eax, -160(%rbp,%rcx,4)
.L39:
	addq	$21, %r13
.L29:
	cmpq	%r14, %r13
	jb	.L40
.L27:
	xorl	%edx, %edx
	movl	$2, %edi
	cmpl	$9999, %ebx
	setbe	%dl
	leaq	.LC21(%rip), %rsi
	xorl	%eax, %eax
	xorl	%ebx, %ebx
	call	__printf_chk@PLT
	leaq	-160(%rbp), %r14
	leaq	-128(%rbp), %r13
	leaq	.LC22(%rip), %r12
.L41:
	movl	(%r14,%rbx,4), %ecx
	movq	0(%r13,%rbx,8), %rdx
	movq	%r12, %rsi
	xorl	%eax, %eax
	movl	$2, %edi
	addq	$1, %rbx
	call	__printf_chk@PLT
	cmpq	$4, %rbx
	jne	.L41
	movq	-56(%rbp), %rax
	subq	%fs:40, %rax
	jne	.L58
	addq	$136, %rsp
	xorl	%eax, %eax
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	ret
	.p2align 4,,10
	.p2align 3
.L34:
	.cfi_restore_state
	cmpq	$5, %rax
	je	.L35
	movq	(%rsi,%rax,8), %rdx
	cmpq	%rdx, %rdi
	jb	.L32
.L56:
	movl	%eax, %r8d
.L33:
	addq	$1, %rax
	cmpq	%rdx, -96(%rbp,%r9,8)
	jnb	.L34
	cmpq	$5, %rax
	je	.L46
	movq	(%rsi,%rax,8), %rdx
	cmpq	%rdx, %rdi
	jnb	.L36
	movslq	%r8d, %rcx
	jmp	.L32
	.p2align 4,,10
	.p2align 3
.L57:
	xorl	%ecx, %ecx
	cmpl	$99, 21(%r13)
	movq	9(%r13), %rax
	movq	%r12, %rsi
	seta	%cl
	movl	17(%r13), %r15d
	xorl	%edx, %edx
	movzbl	40(%r13), %r9d
	cmpq	%rax, 1(%r13)
	leaq	25(%r13), %r8
	movl	$2, %edi
	setb	%dl
	xorl	%eax, %eax
	call	__printf_chk@PLT
	leaq	41(%r13), %rsi
	testl	%r15d, %r15d
	je	.L44
	leaq	41(%r13,%r15,2), %rcx
	movq	%rsi, %rax
	.p2align 4,,10
	.p2align 3
.L30:
	movzwl	(%rax), %edx
	addq	$2, %rax
	addl	%edx, %ebx
	cmpq	%rcx, %rax
	jne	.L30
	leaq	(%rsi,%r15,2), %r13
	jmp	.L29
	.p2align 4,,10
	.p2align 3
.L36:
	movslq	%r8d, %r9
	movq	%r9, %rcx
	jmp	.L56
.L46:
	movslq	%r8d, %rcx
	jmp	.L35
.L31:
	leaq	.LC20(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	jmp	.L27
.L44:
	movq	%rsi, %r13
	jmp	.L29
.L58:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE82:
	.size	main, .-main
	.local	_ZZ4mainE3all
	.comm	_ZZ4mainE3all,131072,32
	.data
	.align 4
	.type	_ZL4work, @object
	.size	_ZL4work, 4
_ZL4work:
	.long	1
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC0:
	.long	0
	.long	1076101120
	.align 8
.LC8:
	.long	858993459
	.long	1071854387
	.align 8
.LC9:
	.long	-1717986918
	.long	1071225241
	.align 8
.LC10:
	.long	-1717986918
	.long	1070176665
	.align 8
.LC11:
	.long	0
	.long	1070596096
	.align 8
.LC12:
	.long	0
	.long	1073217536
	.align 8
.LC14:
	.long	0
	.long	1071644672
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
