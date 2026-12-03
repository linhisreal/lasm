	.file	"processes.cpp"
	.text
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"%s: exit %d\n"
.LC1:
	.string	"%s: signal %d\n"
	.text
	.p2align 4
	.type	_ZL4tellPKci, @function
_ZL4tellPKci:
.LFB1853:
	.cfi_startproc
	movl	%esi, %eax
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	movq	%rdi, %rdx
	andl	$127, %eax
	jne	.L2
	movl	%esi, %eax
	movl	$2, %edi
	leaq	.LC0(%rip), %rsi
	movzbl	%ah, %ecx
	xorl	%eax, %eax
	call	__printf_chk@PLT
.L3:
	movq	stdout(%rip), %rdi
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	jmp	fflush@PLT
.L2:
	.cfi_restore_state
	movl	%eax, %ecx
	leaq	.LC1(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	jmp	.L3
	.cfi_endproc
.LFE1853:
	.size	_ZL4tellPKci, .-_ZL4tellPKci
	.section	.rodata.str1.1
.LC2:
	.string	"%ld %d\n"
	.text
	.p2align 4
	.type	_ZL6failedli, @function
_ZL6failedli:
.LFB1854:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movl	%esi, %ebp
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	movq	%rdi, %rbx
	subq	$8, %rsp
	.cfi_def_cfa_offset 32
	call	__errno_location@PLT
	xorl	%ecx, %ecx
	movq	%rbx, %rdx
	movl	$2, %edi
	cmpl	%ebp, (%rax)
	leaq	.LC2(%rip), %rsi
	sete	%cl
	addq	$8, %rsp
	.cfi_def_cfa_offset 24
	xorl	%eax, %eax
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	jmp	__printf_chk@PLT
	.cfi_endproc
.LFE1854:
	.size	_ZL6failedli, .-_ZL6failedli
	.section	.text._ZNSt7__cxx119to_stringEj,"axG",@progbits,_ZNSt7__cxx119to_stringEj,comdat
	.p2align 4
	.weak	_ZNSt7__cxx119to_stringEj
	.type	_ZNSt7__cxx119to_stringEj, @function
_ZNSt7__cxx119to_stringEj:
.LFB1199:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA1199
	endbr64
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movq	%rdi, %r12
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	movl	%esi, %ebp
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	subq	$224, %rsp
	.cfi_def_cfa_offset 256
	movq	%fs:40, %rax
	movq	%rax, 216(%rsp)
	xorl	%eax, %eax
	cmpl	$9, %esi
	jbe	.L9
	cmpl	$99, %esi
	jbe	.L10
	cmpl	$999, %esi
	jbe	.L26
	cmpl	$9999, %esi
	jbe	.L36
	movl	%esi, %ebx
	movl	$5, %esi
	cmpl	$99999, %ebp
	jbe	.L18
	cmpl	$999999, %ebp
	jbe	.L37
	movl	$7, %esi
	cmpl	$9999999, %ebp
	jbe	.L18
	cmpl	$99999999, %ebp
	jbe	.L28
	cmpq	$999999999, %rbx
	jbe	.L29
	movl	$9, %eax
.L20:
	leaq	16(%r12), %rdx
	leal	1(%rax), %esi
	movq	%rdx, (%r12)
.L35:
	xorl	%edx, %edx
	movq	%r12, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructEmc@PLT
	movl	8(%r12), %eax
	movq	(%r12), %rsi
	movdqa	.LC3(%rip), %xmm0
	leal	-1(%rax), %ecx
	movaps	%xmm0, (%rsp)
	movdqa	.LC4(%rip), %xmm0
	movaps	%xmm0, 16(%rsp)
	movdqa	.LC5(%rip), %xmm0
	movaps	%xmm0, 32(%rsp)
	movdqa	.LC6(%rip), %xmm0
	movaps	%xmm0, 48(%rsp)
	movdqa	.LC7(%rip), %xmm0
	movaps	%xmm0, 64(%rsp)
	movdqa	.LC8(%rip), %xmm0
	movaps	%xmm0, 80(%rsp)
	movdqa	.LC9(%rip), %xmm0
	movaps	%xmm0, 96(%rsp)
	movdqa	.LC10(%rip), %xmm0
	movaps	%xmm0, 112(%rsp)
	movdqa	.LC11(%rip), %xmm0
	movaps	%xmm0, 128(%rsp)
	movdqa	.LC12(%rip), %xmm0
	movaps	%xmm0, 144(%rsp)
	movdqa	.LC13(%rip), %xmm0
	movaps	%xmm0, 160(%rsp)
	movdqa	.LC14(%rip), %xmm0
	movaps	%xmm0, 176(%rsp)
	movdqa	.LC15(%rip), %xmm0
	movups	%xmm0, 185(%rsp)
	jmp	.L22
	.p2align 4,,10
	.p2align 3
.L38:
	movl	%ebp, %ebx
.L22:
	imulq	$1374389535, %rbx, %rax
	movl	%ebp, %edx
	shrq	$37, %rax
	imull	$100, %eax, %edi
	subl	%edi, %edx
	movl	%ebp, %edi
	movl	%eax, %ebp
	movl	%ecx, %eax
	addl	%edx, %edx
	leal	1(%rdx), %r8d
	movzbl	(%rsp,%rdx), %edx
	movzbl	(%rsp,%r8), %r8d
	movb	%r8b, (%rsi,%rax)
	leal	-1(%rcx), %eax
	subl	$2, %ecx
	movb	%dl, (%rsi,%rax)
	cmpl	$9999, %edi
	ja	.L38
	cmpl	$999, %edi
	ja	.L16
.L23:
	addl	$48, %ebp
.L24:
	movb	%bpl, (%rsi)
	movq	216(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L39
	addq	$224, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 32
	movq	%r12, %rax
	popq	%rbx
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
.L10:
	.cfi_restore_state
	leaq	16(%rdi), %rax
	movl	$2, %esi
	xorl	%edx, %edx
	movq	%rax, (%rdi)
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructEmc@PLT
	movdqa	.LC3(%rip), %xmm0
	movq	(%r12), %rsi
	movaps	%xmm0, (%rsp)
	movdqa	.LC4(%rip), %xmm0
	movaps	%xmm0, 16(%rsp)
	movdqa	.LC5(%rip), %xmm0
	movaps	%xmm0, 32(%rsp)
	movdqa	.LC6(%rip), %xmm0
	movaps	%xmm0, 48(%rsp)
	movdqa	.LC7(%rip), %xmm0
	movaps	%xmm0, 64(%rsp)
	movdqa	.LC8(%rip), %xmm0
	movaps	%xmm0, 80(%rsp)
	movdqa	.LC9(%rip), %xmm0
	movaps	%xmm0, 96(%rsp)
	movdqa	.LC10(%rip), %xmm0
	movaps	%xmm0, 112(%rsp)
	movdqa	.LC11(%rip), %xmm0
	movaps	%xmm0, 128(%rsp)
	movdqa	.LC12(%rip), %xmm0
	movaps	%xmm0, 144(%rsp)
	movdqa	.LC13(%rip), %xmm0
	movaps	%xmm0, 160(%rsp)
	movdqa	.LC14(%rip), %xmm0
	movaps	%xmm0, 176(%rsp)
	movdqa	.LC15(%rip), %xmm0
	movups	%xmm0, 185(%rsp)
	.p2align 4,,10
	.p2align 3
.L16:
	addl	%ebp, %ebp
	leal	1(%rbp), %eax
	movzbl	(%rsp,%rbp), %ebp
	movzbl	(%rsp,%rax), %eax
	movb	%al, 1(%rsi)
	jmp	.L24
	.p2align 4,,10
	.p2align 3
.L28:
	movl	$8, %esi
.L18:
	leaq	16(%r12), %rax
	movq	%rax, (%r12)
	jmp	.L35
	.p2align 4,,10
	.p2align 3
.L29:
	leaq	16(%r12), %rax
	movl	$9, %esi
	movq	%rax, (%r12)
	jmp	.L35
.L9:
	leaq	16(%rdi), %rax
	movl	$1, %esi
	xorl	%edx, %edx
	movq	%rax, (%rdi)
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructEmc@PLT
	movq	(%r12), %rsi
	jmp	.L23
.L26:
	movl	$3, %esi
	movl	%ebp, %ebx
	jmp	.L18
.L36:
	movl	$4, %esi
	movl	%ebp, %ebx
	jmp	.L18
.L37:
	movl	$5, %eax
	jmp	.L20
.L39:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE1199:
	.globl	__gxx_personality_v0
	.section	.gcc_except_table._ZNSt7__cxx119to_stringEj,"aG",@progbits,_ZNSt7__cxx119to_stringEj,comdat
.LLSDA1199:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE1199-.LLSDACSB1199
.LLSDACSB1199:
.LLSDACSE1199:
	.section	.text._ZNSt7__cxx119to_stringEj,"axG",@progbits,_ZNSt7__cxx119to_stringEj,comdat
	.size	_ZNSt7__cxx119to_stringEj, .-_ZNSt7__cxx119to_stringEj
	.section	.text._ZNSt6vectorIhSaIhEED2Ev,"axG",@progbits,_ZNSt6vectorIhSaIhEED5Ev,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt6vectorIhSaIhEED2Ev
	.type	_ZNSt6vectorIhSaIhEED2Ev, @function
_ZNSt6vectorIhSaIhEED2Ev:
.LFB2150:
	.cfi_startproc
	endbr64
	movq	(%rdi), %rax
	testq	%rax, %rax
	je	.L40
	movq	16(%rdi), %rsi
	movq	%rax, %rdi
	subq	%rax, %rsi
	jmp	_ZdlPvm@PLT
	.p2align 4,,10
	.p2align 3
.L40:
	ret
	.cfi_endproc
.LFE2150:
	.size	_ZNSt6vectorIhSaIhEED2Ev, .-_ZNSt6vectorIhSaIhEED2Ev
	.weak	_ZNSt6vectorIhSaIhEED1Ev
	.set	_ZNSt6vectorIhSaIhEED1Ev,_ZNSt6vectorIhSaIhEED2Ev
	.section	.text._ZNSt6vectorIiSaIiEED2Ev,"axG",@progbits,_ZNSt6vectorIiSaIiEED5Ev,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt6vectorIiSaIiEED2Ev
	.type	_ZNSt6vectorIiSaIiEED2Ev, @function
_ZNSt6vectorIiSaIiEED2Ev:
.LFB2173:
	.cfi_startproc
	endbr64
	movq	(%rdi), %rax
	testq	%rax, %rax
	je	.L42
	movq	16(%rdi), %rsi
	movq	%rax, %rdi
	subq	%rax, %rsi
	jmp	_ZdlPvm@PLT
	.p2align 4,,10
	.p2align 3
.L42:
	ret
	.cfi_endproc
.LFE2173:
	.size	_ZNSt6vectorIiSaIiEED2Ev, .-_ZNSt6vectorIiSaIiEED2Ev
	.weak	_ZNSt6vectorIiSaIiEED1Ev
	.set	_ZNSt6vectorIiSaIiEED1Ev,_ZNSt6vectorIiSaIiEED2Ev
	.section	.rodata._ZNSt6vectorIiSaIiEE17_M_realloc_insertIJiEEEvN9__gnu_cxx17__normal_iteratorIPiS1_EEDpOT_.str1.1,"aMS",@progbits,1
.LC16:
	.string	"vector::_M_realloc_insert"
	.section	.text._ZNSt6vectorIiSaIiEE17_M_realloc_insertIJiEEEvN9__gnu_cxx17__normal_iteratorIPiS1_EEDpOT_,"axG",@progbits,_ZNSt6vectorIiSaIiEE17_M_realloc_insertIJiEEEvN9__gnu_cxx17__normal_iteratorIPiS1_EEDpOT_,comdat
	.align 2
	.p2align 4
	.weak	_ZNSt6vectorIiSaIiEE17_M_realloc_insertIJiEEEvN9__gnu_cxx17__normal_iteratorIPiS1_EEDpOT_
	.type	_ZNSt6vectorIiSaIiEE17_M_realloc_insertIJiEEEvN9__gnu_cxx17__normal_iteratorIPiS1_EEDpOT_, @function
_ZNSt6vectorIiSaIiEE17_M_realloc_insertIJiEEEvN9__gnu_cxx17__normal_iteratorIPiS1_EEDpOT_:
.LFB2405:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	movq	%rdx, %r15
	movabsq	$2305843009213693951, %rdx
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$24, %rsp
	.cfi_def_cfa_offset 80
	movq	8(%rdi), %r12
	movq	(%rdi), %r13
	movq	%r12, %rax
	subq	%r13, %rax
	sarq	$2, %rax
	cmpq	%rdx, %rax
	je	.L66
	movq	%rsi, %rdx
	movq	%rdi, %rbp
	movq	%rsi, %r14
	subq	%r13, %rdx
	cmpq	%r12, %r13
	je	.L67
	leaq	(%rax,%rax), %rcx
	cmpq	%rax, %rcx
	jb	.L59
	testq	%rcx, %rcx
	jne	.L68
	xorl	%ebx, %ebx
	xorl	%ecx, %ecx
.L50:
	movl	(%r15), %eax
	leaq	4(%rcx,%rdx), %r8
	subq	%r14, %r12
	leaq	(%r8,%r12), %r15
	movl	%eax, (%rcx,%rdx)
	testq	%rdx, %rdx
	jg	.L69
	testq	%r12, %r12
	jle	.L54
	movq	%r12, %rdx
	movq	%r14, %rsi
	movq	%r8, %rdi
	movq	%rcx, (%rsp)
	call	memcpy@PLT
	movq	(%rsp), %rcx
.L54:
	testq	%r13, %r13
	jne	.L53
.L56:
	movq	%rcx, 0(%rbp)
	movq	%r15, 8(%rbp)
	movq	%rbx, 16(%rbp)
	addq	$24, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	popq	%rbx
	.cfi_def_cfa_offset 48
	popq	%rbp
	.cfi_def_cfa_offset 40
	popq	%r12
	.cfi_def_cfa_offset 32
	popq	%r13
	.cfi_def_cfa_offset 24
	popq	%r14
	.cfi_def_cfa_offset 16
	popq	%r15
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L59:
	.cfi_restore_state
	movabsq	$9223372036854775804, %rbx
.L49:
	movq	%rbx, %rdi
	movq	%rdx, (%rsp)
	call	_Znwm@PLT
	movq	(%rsp), %rdx
	movq	%rax, %rcx
	addq	%rax, %rbx
	jmp	.L50
	.p2align 4,,10
	.p2align 3
.L69:
	movq	%rcx, %rdi
	movq	%r13, %rsi
	movq	%r8, (%rsp)
	call	memmove@PLT
	movq	%rax, %rcx
	testq	%r12, %r12
	jg	.L70
.L53:
	movq	16(%rbp), %rsi
	movq	%r13, %rdi
	movq	%rcx, (%rsp)
	subq	%r13, %rsi
	call	_ZdlPvm@PLT
	movq	(%rsp), %rcx
	jmp	.L56
	.p2align 4,,10
	.p2align 3
.L67:
	addq	$1, %rax
	jc	.L59
	movabsq	$2305843009213693951, %rcx
	cmpq	%rcx, %rax
	movq	%rcx, %rbx
	cmovbe	%rax, %rbx
	salq	$2, %rbx
	jmp	.L49
	.p2align 4,,10
	.p2align 3
.L70:
	movq	(%rsp), %rdi
	movq	%r12, %rdx
	movq	%r14, %rsi
	movq	%rax, 8(%rsp)
	call	memcpy@PLT
	movq	8(%rsp), %rcx
	jmp	.L53
.L68:
	movabsq	$2305843009213693951, %rax
	cmpq	%rax, %rcx
	cmova	%rax, %rcx
	leaq	0(,%rcx,4), %rbx
	jmp	.L49
.L66:
	leaq	.LC16(%rip), %rdi
	call	_ZSt20__throw_length_errorPKc@PLT
	.cfi_endproc
.LFE2405:
	.size	_ZNSt6vectorIiSaIiEE17_M_realloc_insertIJiEEEvN9__gnu_cxx17__normal_iteratorIPiS1_EEDpOT_, .-_ZNSt6vectorIiSaIiEE17_M_realloc_insertIJiEEEvN9__gnu_cxx17__normal_iteratorIPiS1_EEDpOT_
	.section	.rodata.str1.1
.LC18:
	.string	"child has %d, a parent %d\n"
.LC19:
	.string	"%d\n"
.LC20:
	.string	"changed"
.LC21:
	.string	"parent has %d\n"
.LC22:
	.string	" bytes, "
.LC23:
	.string	"basic_string::append"
.LC33:
	.string	"wrote %zd\n"
.LC34:
	.string	"%zd %s\n"
.LC35:
	.string	"then %zd\n"
.LC36:
	.string	"sum"
.LC37:
	.string	"line %d\n"
.LC38:
	.string	"%d: %s"
.LC39:
	.string	"abort"
.LC40:
	.string	"fault"
.LC41:
	.string	"loop"
.LC42:
	.string	"x"
.LC43:
	.string	"not here"
.LC44:
	.string	"broken"
.LC45:
	.string	"/tmp/lasm-processes"
.LC46:
	.string	"before"
.LC47:
	.string	"%s %s %d\n"
.LC48:
	.string	"child "
.LC49:
	.string	"parent"
.LC50:
	.string	"%s %s %s\n"
	.section	.text.unlikely,"ax",@progbits
.LCOLDB52:
	.section	.text.startup,"ax",@progbits
.LHOTB52:
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB1856:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA1856
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$1320, %rsp
	.cfi_def_cfa_offset 1376
	movq	%fs:40, %rax
	movq	%rax, 1304(%rsp)
	xorl	%eax, %eax
	call	getpid@PLT
	movq	stdout(%rip), %rdi
	movl	%eax, %ebx
.LEHB0:
	call	fflush@PLT
	call	fork@PLT
	testl	%eax, %eax
	je	.L142
	leaq	24(%rsp), %rbx
	xorl	%edx, %edx
	movl	%eax, %edi
	movl	%eax, %ebp
	movq	%rbx, %rsi
	leaq	.LC19(%rip), %r12
	leaq	96(%rsp), %r14
	call	waitpid@PLT
	xorl	%edx, %edx
	movq	%r12, %rsi
	movl	$2, %edi
	cmpl	%ebp, %eax
	sete	%dl
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movl	24(%rsp), %esi
	leaq	.LC20(%rip), %rdi
	call	_ZL4tellPKci
	movl	_ZL6shared(%rip), %edx
	leaq	.LC21(%rip), %rsi
	xorl	%eax, %eax
	movl	$2, %edi
	call	__printf_chk@PLT
	movq	%rbx, %rdi
	call	wait@PLT
	movl	$10, %esi
	movslq	%eax, %rdi
	call	_ZL6failedli
	movq	%r14, %rdi
	call	pipe@PLT
	leaq	104(%rsp), %rdi
	call	pipe@PLT
	movq	stdout(%rip), %rdi
	call	fflush@PLT
	call	fork@PLT
	movl	%eax, %r13d
	testl	%eax, %eax
	je	.L143
	movl	96(%rsp), %edi
	call	close@PLT
	movl	108(%rsp), %edi
	call	close@PLT
	movl	$200000, %edi
	call	_Znwm@PLT
.LEHE0:
	movl	$199999, %edx
	xorl	%esi, %esi
	movb	$0, (%rax)
	leaq	200000(%rax), %rbp
	leaq	1(%rax), %rdi
	movq	%rax, %r15
	movq	%rax, 32(%rsp)
	movq	%rbp, 48(%rsp)
	call	memset@PLT
	movq	%rbp, 40(%rsp)
	movq	%r15, %rax
	movdqa	.LC17(%rip), %xmm4
	movdqa	.LC24(%rip), %xmm12
	movdqa	.LC25(%rip), %xmm11
	movdqa	.LC29(%rip), %xmm7
	movdqa	.LC30(%rip), %xmm6
	movdqa	.LC31(%rip), %xmm5
	movdqa	.LC32(%rip), %xmm3
	movdqa	.LC26(%rip), %xmm10
	movdqa	.LC27(%rip), %xmm9
	movdqa	.LC28(%rip), %xmm8
	.p2align 4,,10
	.p2align 3
.L97:
	movdqa	%xmm4, %xmm2
	addq	$16, %rax
	paddq	%xmm12, %xmm4
	movdqa	%xmm2, %xmm1
	movdqa	%xmm2, %xmm0
	movdqa	%xmm2, %xmm13
	paddq	%xmm11, %xmm1
	paddq	%xmm9, %xmm13
	shufps	$136, %xmm1, %xmm0
	movdqa	%xmm2, %xmm1
	paddq	%xmm10, %xmm1
	shufps	$136, %xmm13, %xmm1
	movdqa	%xmm0, %xmm13
	punpcklwd	%xmm1, %xmm0
	punpckhwd	%xmm1, %xmm13
	movdqa	%xmm0, %xmm1
	punpckhwd	%xmm13, %xmm1
	punpcklwd	%xmm13, %xmm0
	movdqa	%xmm2, %xmm13
	punpcklwd	%xmm1, %xmm0
	movdqa	%xmm2, %xmm1
	paddq	%xmm7, %xmm13
	paddq	%xmm8, %xmm1
	shufps	$136, %xmm13, %xmm1
	movdqa	%xmm2, %xmm13
	paddq	%xmm5, %xmm2
	paddq	%xmm6, %xmm13
	shufps	$136, %xmm2, %xmm13
	movdqa	%xmm1, %xmm2
	punpcklwd	%xmm13, %xmm1
	punpckhwd	%xmm13, %xmm2
	movdqa	%xmm1, %xmm13
	punpckhwd	%xmm2, %xmm13
	punpcklwd	%xmm2, %xmm1
	movdqa	%xmm0, %xmm2
	punpcklwd	%xmm13, %xmm1
	psrlw	$8, %xmm2
	pand	%xmm3, %xmm0
	movdqa	%xmm1, %xmm13
	pand	%xmm3, %xmm1
	pand	%xmm3, %xmm2
	packuswb	%xmm1, %xmm0
	psrlw	$8, %xmm13
	movdqa	%xmm0, %xmm1
	pand	%xmm3, %xmm13
	paddb	%xmm0, %xmm1
	packuswb	%xmm13, %xmm2
	paddb	%xmm1, %xmm1
	paddb	%xmm1, %xmm1
	psubb	%xmm0, %xmm1
	paddb	%xmm1, %xmm2
	movups	%xmm2, -16(%rax)
	cmpq	%rbp, %rax
	jne	.L97
	movl	100(%rsp), %edi
	movl	$200000, %edx
	movq	%r15, %rsi
.LEHB1:
	call	write@PLT
	movq	%rax, %rdx
	leaq	.LC33(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movl	100(%rsp), %edi
	call	close@PLT
	leaq	240(%rsp), %rbp
	movl	104(%rsp), %edi
	movl	$64, %edx
	movq	%rbp, %rsi
	call	read@PLT
	movq	%rax, %rdx
	movq	%rbp, %rcx
	movl	$2, %edi
	xorl	%eax, %eax
	leaq	.LC34(%rip), %rsi
	call	__printf_chk@PLT
	movl	104(%rsp), %edi
	movl	$64, %edx
	movq	%rbp, %rsi
	call	read@PLT
	movq	%rax, %rdx
	leaq	.LC35(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movl	104(%rsp), %edi
	call	close@PLT
	xorl	%edx, %edx
	movq	%rbx, %rsi
	movl	%r13d, %edi
	call	waitpid@PLT
	movl	24(%rsp), %esi
	leaq	.LC36(%rip), %rdi
	call	_ZL4tellPKci
	movq	%r14, %rdi
	call	pipe@PLT
	movq	stdout(%rip), %rdi
	call	fflush@PLT
	call	fork@PLT
	movl	%eax, %r13d
	movl	%eax, %r15d
	testl	%eax, %eax
	je	.L144
	movq	stdout(%rip), %rdi
	call	fflush@PLT
	call	fork@PLT
	movl	%eax, %r13d
	testl	%eax, %eax
	je	.L145
	movl	96(%rsp), %edi
	call	close@PLT
	movl	100(%rsp), %edi
	call	close@PLT
	xorl	%edx, %edx
	xorl	%esi, %esi
	movl	%r15d, %edi
	call	waitpid@PLT
	xorl	%edx, %edx
	xorl	%esi, %esi
	movl	%r13d, %edi
	call	waitpid@PLT
	movq	stdout(%rip), %rdi
	call	fflush@PLT
	call	fork@PLT
	movl	%eax, %edi
	testl	%eax, %eax
	je	.L137
	xorl	%edx, %edx
	movq	%rbx, %rsi
	call	waitpid@PLT
	movl	24(%rsp), %esi
	leaq	.LC39(%rip), %rdi
	call	_ZL4tellPKci
	movq	stdout(%rip), %rdi
	call	fflush@PLT
	call	fork@PLT
	testl	%eax, %eax
	je	.L146
	xorl	%edx, %edx
	movq	%rbx, %rsi
	movl	%eax, %edi
	call	waitpid@PLT
	movl	24(%rsp), %esi
	leaq	.LC40(%rip), %rdi
	call	_ZL4tellPKci
	movq	stdout(%rip), %rdi
	call	fflush@PLT
	call	fork@PLT
	movl	%eax, %r13d
	testl	%eax, %eax
	je	.L110
	movl	$1, %edx
	movq	%rbx, %rsi
	movl	%eax, %edi
	call	waitpid@PLT
	movl	%eax, %edx
	movq	%r12, %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	xorl	%esi, %esi
	movl	%r13d, %edi
	call	kill@PLT
	movq	%r12, %rsi
	movl	$2, %edi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movl	$9, %esi
	movl	%r13d, %edi
	call	kill@PLT
	movq	%r12, %rsi
	movl	$2, %edi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	xorl	%edx, %edx
	movq	%rbx, %rsi
	movl	%r13d, %edi
	call	waitpid@PLT
	movl	24(%rsp), %esi
	leaq	.LC41(%rip), %rdi
	call	_ZL4tellPKci
	movl	$9, %esi
	movl	%r13d, %edi
	call	kill@PLT
	movl	$3, %esi
	movslq	%eax, %rdi
	call	_ZL6failedli
	movq	%r14, %rdi
	call	pipe@PLT
	movq	stdout(%rip), %rdi
	call	fflush@PLT
	call	fork@PLT
	movl	96(%rsp), %edi
	movl	%eax, %r13d
	testl	%eax, %eax
	je	.L147
	call	close@PLT
	xorl	%edx, %edx
	movq	%rbx, %rsi
	movl	%r13d, %edi
	call	waitpid@PLT
	movl	24(%rsp), %esi
	leaq	.LC44(%rip), %rdi
	call	_ZL4tellPKci
	movl	$1, %esi
	movl	$13, %edi
	call	signal@PLT
	movl	100(%rsp), %edi
	movl	$1, %edx
	leaq	.LC42(%rip), %rsi
	call	write@PLT
	movq	%rax, %rdi
	movl	$32, %esi
	call	_ZL6failedli
	movl	100(%rsp), %edi
	call	close@PLT
	movl	$2048, %esi
	movq	%r14, %rdi
	call	pipe2@PLT
	movl	96(%rsp), %edi
	movl	$1, %edx
	movq	%rbp, %rsi
	call	read@PLT
	movq	%rax, %rdi
	movl	$11, %esi
	call	_ZL6failedli
	leaq	.LC45(%rip), %r15
	movl	$384, %edx
	movl	$578, %esi
	xorl	%eax, %eax
	movq	%r15, %rdi
	call	open@PLT
	leaq	.LC46(%rip), %rdi
	movl	%eax, %r14d
	call	strdup@PLT
	xorl	%edi, %edi
	xorl	%r9d, %r9d
	orl	$-1, %r8d
	movl	$34, %ecx
	movl	$3, %edx
	movl	$4096, %esi
	movq	%rax, 8(%rsp)
	call	mmap@PLT
	movl	$1886413165, (%rax)
	movq	%rax, %r13
	movl	$6579568, 3(%rax)
	movq	stdout(%rip), %rdi
	call	fflush@PLT
	call	fork@PLT
	testl	%eax, %eax
	je	.L148
	xorl	%edx, %edx
	xorl	%esi, %esi
	movl	%eax, %edi
	call	waitpid@PLT
	movl	$6, %edx
	leaq	.LC49(%rip), %rsi
	movl	%r14d, %edi
	call	write@PLT
	movl	$16, %ecx
	xorl	%eax, %eax
	movq	%rbp, %rdi
	rep stosl
	movl	%r14d, %edi
	call	close@PLT
	xorl	%esi, %esi
	movq	%r15, %rdi
	xorl	%eax, %eax
	call	open@PLT
	movl	%eax, %edi
	movl	$64, %edx
	movq	%rbp, %rsi
	call	read@PLT
	movq	8(%rsp), %rdx
	movq	%rbp, %r8
	movq	%r13, %rcx
	movl	$2, %edi
	leaq	.LC50(%rip), %rsi
	xorl	%eax, %eax
	call	__printf_chk@PLT
.LEHE1:
	movq	%r15, %rdi
	xorl	%ebp, %ebp
	leaq	64(%rsp), %r13
	call	unlink@PLT
	pxor	%xmm0, %xmm0
	xorl	%eax, %eax
	movq	%rax, 80(%rsp)
	movaps	%xmm0, 64(%rsp)
	jmp	.L119
.L151:
	movl	%eax, (%rsi)
	addq	$4, %rsi
	movq	%rsi, 72(%rsp)
.L118:
	addl	$1, %ebp
	cmpl	$5, %ebp
	je	.L149
.L119:
	movq	stdout(%rip), %rdi
	movq	%r13, %r14
.LEHB2:
	call	fflush@PLT
	call	fork@PLT
	testl	%eax, %eax
	je	.L150
	movl	%eax, 28(%rsp)
	movq	72(%rsp), %rsi
	cmpq	80(%rsp), %rsi
	jne	.L151
	leaq	28(%rsp), %rdx
	movq	%r13, %rdi
	call	_ZNSt6vectorIiSaIiEE17_M_realloc_insertIJiEEEvN9__gnu_cxx17__normal_iteratorIPiS1_EEDpOT_
.LEHE2:
	jmp	.L118
.L143:
	movl	100(%rsp), %edi
	xorl	%r12d, %r12d
	xorl	%ebx, %ebx
	leaq	304(%rsp), %rbp
.LEHB3:
	call	close@PLT
	movl	104(%rsp), %edi
	call	close@PLT
	.p2align 4,,10
	.p2align 3
.L78:
	movl	96(%rsp), %edi
	movl	$1000, %edx
	movq	%rbp, %rsi
	call	read@PLT
.LEHE3:
	testq	%rax, %rax
	jle	.L152
	movq	%rbp, %rdx
	leaq	0(%rbp,%rax), %rsi
	.p2align 4,,10
	.p2align 3
.L79:
	movl	%ebx, %ecx
	addq	$1, %rdx
	sall	$5, %ecx
	subl	%ebx, %ecx
	movzbl	-1(%rdx), %ebx
	addl	%ecx, %ebx
	cmpq	%rdx, %rsi
	jne	.L79
	addl	%eax, %r12d
	jmp	.L78
.L152:
	leaq	208(%rsp), %rbp
	movl	%ebx, %esi
	leaq	144(%rsp), %rbx
	movq	%rbp, %rdi
	call	_ZNSt7__cxx119to_stringEj
	movl	%r12d, %esi
	movq	%rbx, %rdi
	call	_ZNSt7__cxx119to_stringEj
	leaq	.LC22(%rip), %rsi
	movq	%rbx, %rdi
.LEHB4:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE6appendEPKc@PLT
.LEHE4:
	leaq	176(%rsp), %r12
	movq	%rax, %rsi
	movq	%r12, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEC1EOS4_@PLT
	movq	184(%rsp), %r8
	movq	216(%rsp), %rdx
	leaq	192(%rsp), %rsi
	movq	176(%rsp), %rcx
	leaq	(%r8,%rdx), %rax
	cmpq	%rsi, %rcx
	je	.L126
	movq	192(%rsp), %rdi
.L81:
	movq	208(%rsp), %rsi
	cmpq	%rax, %rdi
	jnb	.L82
	leaq	224(%rsp), %rdi
	cmpq	%rdi, %rsi
	je	.L127
	movq	224(%rsp), %rdi
.L83:
	cmpq	%rax, %rdi
	jb	.L82
	xorl	%edx, %edx
	xorl	%esi, %esi
	movq	%rbp, %rdi
.LEHB5:
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEmmPKcm@PLT
	leaq	128(%rsp), %r8
	leaq	16(%rax), %rdx
	movq	8(%rax), %rcx
	movq	%r8, 112(%rsp)
	movq	(%rax), %rsi
	cmpq	%rdx, %rsi
	je	.L153
	movq	%rsi, 112(%rsp)
	movq	16(%rax), %rsi
	movq	%rsi, 128(%rsp)
.L85:
	movq	%rcx, 120(%rsp)
	xorl	%ecx, %ecx
	movq	%rdx, (%rax)
	movq	%rcx, 8(%rax)
	movb	$0, 16(%rax)
	jmp	.L86
.L82:
	movabsq	$4611686018427387903, %rax
	subq	%r8, %rax
	cmpq	%rdx, %rax
	jb	.L154
	movq	%r12, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcm@PLT
.LEHE5:
	leaq	128(%rsp), %r8
	leaq	16(%rax), %rdx
	movq	8(%rax), %rsi
	movq	%r8, 112(%rsp)
	movq	(%rax), %rcx
	cmpq	%rdx, %rcx
	je	.L155
	movq	%rcx, 112(%rsp)
	movq	16(%rax), %rcx
	movq	%rcx, 128(%rsp)
.L90:
	movq	%rsi, 120(%rsp)
	movq	%rdx, (%rax)
	xorl	%edx, %edx
	movq	%rdx, 8(%rax)
	movb	$0, 16(%rax)
.L86:
	movq	%r12, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	movq	%rbp, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	movq	120(%rsp), %rax
	movq	112(%rsp), %rsi
	movl	108(%rsp), %edi
	leaq	1(%rax), %rdx
.LEHB6:
	call	write@PLT
.LEHE6:
	leaq	112(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	movq	stdout(%rip), %rdi
.LEHB7:
	call	fflush@PLT
	movq	1304(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L138
	xorl	%edi, %edi
	call	_exit@PLT
.LEHE7:
.L144:
	movl	100(%rsp), %edi
	movl	$1, %esi
	call	dup2@PLT
	movl	96(%rsp), %edi
.LEHB8:
	call	close@PLT
	movl	100(%rsp), %edi
	call	close@PLT
	leaq	.LC37(%rip), %rbx
	.p2align 4,,10
	.p2align 3
.L99:
	movl	%r13d, %edx
	movq	%rbx, %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	addl	$1, %r13d
	cmpl	$5, %r13d
	jne	.L99
	movq	stdout(%rip), %rdi
	call	fflush@PLT
	movq	1304(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L138
	xorl	%edi, %edi
	call	_exit@PLT
.L146:
	movl	$1, 16
	movq	stdout(%rip), %rdi
	call	fflush@PLT
	movq	1304(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L138
	xorl	%edi, %edi
	call	_exit@PLT
.L145:
	movl	96(%rsp), %edi
	xorl	%esi, %esi
	call	dup2@PLT
	movl	96(%rsp), %edi
	call	close@PLT
	movl	100(%rsp), %edi
	call	close@PLT
	movq	stdout(%rip), %rdi
	call	fflush@PLT
	call	fork@PLT
	movl	%eax, %edi
	testl	%eax, %eax
	je	.L156
	leaq	64(%rsp), %rsi
	xorl	%edx, %edx
	call	waitpid@PLT
	leaq	304(%rsp), %rbp
	leaq	.LC38(%rip), %rbx
	jmp	.L103
	.p2align 4,,10
	.p2align 3
.L104:
	movzbl	65(%rsp), %edx
	movq	%rbp, %rcx
	movq	%rbx, %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
.L103:
	movq	stdin(%rip), %rdx
	movl	$64, %esi
	movq	%rbp, %rdi
	call	fgets@PLT
	testq	%rax, %rax
	jne	.L104
	movq	stdout(%rip), %rdi
	call	fflush@PLT
	movq	1304(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L138
	xorl	%edi, %edi
	call	_exit@PLT
.LEHE8:
.L149:
	xorl	%ebp, %ebp
	leaq	64(%rsp), %r13
	jmp	.L120
.L121:
	movl	24(%rsp), %eax
	movzbl	%ah, %eax
	addl	%eax, %ebp
.L120:
	movq	%rbx, %rdi
	movq	%r13, %r14
.LEHB9:
	call	wait@PLT
	testl	%eax, %eax
	jg	.L121
	movl	%ebp, %edx
	movq	%r12, %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	leaq	64(%rsp), %r14
	call	__printf_chk@PLT
.LEHE9:
	movq	%r14, %rdi
	call	_ZNSt6vectorIiSaIiEED1Ev
	leaq	32(%rsp), %rdi
	call	_ZNSt6vectorIhSaIhEED1Ev
	movq	1304(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L138
	addq	$1320, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	xorl	%eax, %eax
	popq	%rbx
	.cfi_def_cfa_offset 48
	popq	%rbp
	.cfi_def_cfa_offset 40
	popq	%r12
	.cfi_def_cfa_offset 32
	popq	%r13
	.cfi_def_cfa_offset 24
	popq	%r14
	.cfi_def_cfa_offset 16
	popq	%r15
	.cfi_def_cfa_offset 8
	ret
.L147:
	.cfi_restore_state
.LEHB10:
	call	close@PLT
	movl	100(%rsp), %edi
	movl	$1, %edx
	leaq	.LC42(%rip), %rsi
	call	write@PLT
	leaq	.LC43(%rip), %rdi
	call	puts@PLT
	movq	stdout(%rip), %rdi
	call	fflush@PLT
	movq	1304(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L138
	xorl	%edi, %edi
	call	_exit@PLT
.L126:
	movl	$15, %edi
	jmp	.L81
.L127:
	movl	$15, %edi
	jmp	.L83
.L110:
	jmp	.L110
.L155:
	leal	1(%rsi), %ecx
	movq	%r8, %rdi
	movq	%rdx, %rsi
	rep movsb
	movq	8(%rax), %rsi
	jmp	.L90
.L148:
	movq	8(%rsp), %rbx
	movl	$100000, %edi
	movl	$1702127201, (%rbx)
	movw	$114, 4(%rbx)
	call	malloc@PLT
	xorl	%r8d, %r8d
	movq	%r13, %rcx
	movq	%rbx, %rdx
	testq	%rax, %rax
	leaq	.LC47(%rip), %rsi
	movl	$2, %edi
	setne	%r8b
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movl	$6, %edx
	leaq	.LC48(%rip), %rsi
	movl	%r14d, %edi
	call	write@PLT
	movq	%r13, %rdi
	movl	$4096, %esi
	call	munmap@PLT
	movq	stdout(%rip), %rdi
	call	fflush@PLT
	movq	1304(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L138
	xorl	%edi, %edi
	call	_exit@PLT
.LEHE10:
.L153:
	addl	$1, %ecx
	movq	%r8, %rdi
	movq	%rdx, %rsi
	rep movsb
	movq	8(%rax), %rcx
	jmp	.L85
.L156:
	movl	$7, %edi
	call	exit@PLT
.L150:
	movq	1304(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L138
	imull	$10, %ebp, %edi
	leaq	64(%rsp), %r14
.LEHB11:
	call	_exit@PLT
.LEHE11:
.L142:
	addl	$1, _ZL6shared(%rip)
	call	getppid@PLT
	cmpl	%eax, %ebx
	je	.L73
.L75:
	xorl	%eax, %eax
.L74:
	movl	_ZL6shared(%rip), %edx
	movzbl	%al, %ecx
	xorl	%eax, %eax
	movl	$2, %edi
	leaq	.LC18(%rip), %rsi
.LEHB12:
	call	__printf_chk@PLT
	movq	stdout(%rip), %rdi
	call	fflush@PLT
	movq	1304(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L138
	movl	$3, %edi
	call	_exit@PLT
.LEHE12:
.L154:
	movq	1304(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L138
	leaq	.LC23(%rip), %rdi
.LEHB13:
	call	_ZSt20__throw_length_errorPKc@PLT
.LEHE13:
.L138:
	call	__stack_chk_fail@PLT
.L73:
	call	getpid@PLT
	cmpl	%eax, %ebx
	je	.L75
	movl	$1, %eax
	jmp	.L74
.L128:
	endbr64
	movq	%rax, %rbx
	jmp	.L123
.L129:
	endbr64
	movq	%rax, %rbx
	jmp	.L122
.L130:
	endbr64
	movq	%rax, %rbx
	jmp	.L95
.L132:
	endbr64
	movq	%rax, %r13
	jmp	.L92
.L131:
	endbr64
	movq	%rax, %r13
	jmp	.L93
	.section	.gcc_except_table,"a",@progbits
.LLSDA1856:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE1856-.LLSDACSB1856
.LLSDACSB1856:
	.uleb128 .LEHB0-.LFB1856
	.uleb128 .LEHE0-.LEHB0
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB1-.LFB1856
	.uleb128 .LEHE1-.LEHB1
	.uleb128 .L128-.LFB1856
	.uleb128 0
	.uleb128 .LEHB2-.LFB1856
	.uleb128 .LEHE2-.LEHB2
	.uleb128 .L129-.LFB1856
	.uleb128 0
	.uleb128 .LEHB3-.LFB1856
	.uleb128 .LEHE3-.LEHB3
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB4-.LFB1856
	.uleb128 .LEHE4-.LEHB4
	.uleb128 .L131-.LFB1856
	.uleb128 0
	.uleb128 .LEHB5-.LFB1856
	.uleb128 .LEHE5-.LEHB5
	.uleb128 .L132-.LFB1856
	.uleb128 0
	.uleb128 .LEHB6-.LFB1856
	.uleb128 .LEHE6-.LEHB6
	.uleb128 .L130-.LFB1856
	.uleb128 0
	.uleb128 .LEHB7-.LFB1856
	.uleb128 .LEHE7-.LEHB7
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB8-.LFB1856
	.uleb128 .LEHE8-.LEHB8
	.uleb128 .L128-.LFB1856
	.uleb128 0
	.uleb128 .LEHB9-.LFB1856
	.uleb128 .LEHE9-.LEHB9
	.uleb128 .L129-.LFB1856
	.uleb128 0
	.uleb128 .LEHB10-.LFB1856
	.uleb128 .LEHE10-.LEHB10
	.uleb128 .L128-.LFB1856
	.uleb128 0
	.uleb128 .LEHB11-.LFB1856
	.uleb128 .LEHE11-.LEHB11
	.uleb128 .L129-.LFB1856
	.uleb128 0
	.uleb128 .LEHB12-.LFB1856
	.uleb128 .LEHE12-.LEHB12
	.uleb128 0
	.uleb128 0
	.uleb128 .LEHB13-.LFB1856
	.uleb128 .LEHE13-.LEHB13
	.uleb128 .L132-.LFB1856
	.uleb128 0
.LLSDACSE1856:
	.section	.text.startup
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDAC1856
	.type	main.cold, @function
main.cold:
.LFSB1856:
.L137:
	.cfi_def_cfa_offset 1376
	.cfi_offset 3, -56
	.cfi_offset 6, -48
	.cfi_offset 12, -40
	.cfi_offset 13, -32
	.cfi_offset 14, -24
	.cfi_offset 15, -16
	call	abort@PLT
.L122:
	movq	%r14, %rdi
	call	_ZNSt6vectorIiSaIiEED1Ev
.L123:
	leaq	32(%rsp), %rdi
	call	_ZNSt6vectorIhSaIhEED1Ev
	movq	1304(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L141
.L124:
	movq	%rbx, %rdi
.LEHB14:
	call	_Unwind_Resume@PLT
.L92:
	movq	%r12, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
.L93:
	movq	%rbx, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	movq	%rbp, %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	movq	1304(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L141
	movq	%r13, %rdi
	call	_Unwind_Resume@PLT
.LEHE14:
.L95:
	leaq	112(%rsp), %rdi
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_disposeEv@PLT
	movq	1304(%rsp), %rax
	subq	%fs:40, %rax
	je	.L124
.L141:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE1856:
	.section	.gcc_except_table
.LLSDAC1856:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSEC1856-.LLSDACSBC1856
.LLSDACSBC1856:
	.uleb128 .LEHB14-.LCOLDB52
	.uleb128 .LEHE14-.LEHB14
	.uleb128 0
	.uleb128 0
.LLSDACSEC1856:
	.section	.text.unlikely
	.section	.text.startup
	.size	main, .-main
	.section	.text.unlikely
	.size	main.cold, .-main.cold
.LCOLDE52:
	.section	.text.startup
.LHOTE52:
	.data
	.align 4
	.type	_ZL6shared, @object
	.size	_ZL6shared, 4
_ZL6shared:
	.long	5
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC3:
	.quad	3688503277381496880
	.quad	3976738051646829616
	.align 16
.LC4:
	.quad	3544667369688283184
	.quad	3832902143785906737
	.align 16
.LC5:
	.quad	4121136918051239473
	.quad	3689066235924983858
	.align 16
.LC6:
	.quad	3977301010190316594
	.quad	3545230328231770162
	.align 16
.LC7:
	.quad	3833465102329393715
	.quad	4121699876594726451
	.align 16
.LC8:
	.quad	3689629194468470836
	.quad	3977863968733803572
	.align 16
.LC9:
	.quad	3545793286775257140
	.quad	3834028060872880693
	.align 16
.LC10:
	.quad	4122262835138213429
	.quad	3690192153011957814
	.align 16
.LC11:
	.quad	3978426927277290550
	.quad	3546356245318744118
	.align 16
.LC12:
	.quad	3834591019416367671
	.quad	4122825793681700407
	.align 16
.LC13:
	.quad	3690755111555444792
	.quad	3978989885820777528
	.align 16
.LC14:
	.quad	3546919203862231096
	.quad	3835153977959854649
	.align 16
.LC15:
	.quad	4122263930388298034
	.quad	16106987313379638
	.align 16
.LC17:
	.quad	0
	.quad	1
	.align 16
.LC24:
	.quad	16
	.quad	16
	.align 16
.LC25:
	.quad	2
	.quad	2
	.align 16
.LC26:
	.quad	4
	.quad	4
	.align 16
.LC27:
	.quad	6
	.quad	6
	.align 16
.LC28:
	.quad	8
	.quad	8
	.align 16
.LC29:
	.quad	10
	.quad	10
	.align 16
.LC30:
	.quad	12
	.quad	12
	.align 16
.LC31:
	.quad	14
	.quad	14
	.align 16
.LC32:
	.value	255
	.value	255
	.value	255
	.value	255
	.value	255
	.value	255
	.value	255
	.value	255
	.hidden	DW.ref.__gxx_personality_v0
	.weak	DW.ref.__gxx_personality_v0
	.section	.data.rel.local.DW.ref.__gxx_personality_v0,"awG",@progbits,DW.ref.__gxx_personality_v0,comdat
	.align 8
	.type	DW.ref.__gxx_personality_v0, @object
	.size	DW.ref.__gxx_personality_v0, 8
DW.ref.__gxx_personality_v0:
	.quad	__gxx_personality_v0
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
