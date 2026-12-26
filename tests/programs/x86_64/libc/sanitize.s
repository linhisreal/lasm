	.file	"sanitize.c"
	.text
	.p2align 4
	.globl	takes
	.type	takes, @function
takes:
.LFB0:
	.cfi_startproc
	endbr64
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	leaq	takes(%rip), %rbx
	movq	8(%rsp), %rsi
	movq	%rbx, %rdi
	call	__cyg_profile_func_enter@PLT
	movq	8(%rsp), %rsi
	movq	%rbx, %rdi
	call	__cyg_profile_func_exit@PLT
	movl	$1, %eax
	popq	%rbx
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE0:
	.size	takes, .-takes
	.p2align 4
	.globl	beyond
	.type	beyond, @function
beyond:
.LFB2:
	.cfi_startproc
	endbr64
	pushq	%r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	leaq	beyond(%rip), %r13
	pushq	%r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	pushq	%rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	pushq	%rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	movslq	%edi, %rbx
	movq	%r13, %rdi
	subq	$8, %rsp
	.cfi_def_cfa_offset 48
	movq	40(%rsp), %rsi
	call	__cyg_profile_func_enter@PLT
	cmpq	$4, %rbx
	jnb	.L12
.L5:
	leaq	0(,%rbx,4), %r12
	leaq	numbers(%rip), %rbp
	leaq	4(%r12), %rax
	leaq	0(%rbp,%r12), %rsi
	cmpq	$16, %rax
	ja	.L13
.L6:
	leaq	0(%rbp,%r12), %rdx
	testq	%r12, %r12
	js	.L8
	cmpq	%rbp, %rdx
	jb	.L10
.L9:
	movslq	0(%rbp,%rbx,4), %rax
	movq	40(%rsp), %rsi
	movq	%r13, %rdi
	movq	%rax, result(%rip)
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	popq	%rbx
	.cfi_def_cfa_offset 32
	popq	%rbp
	.cfi_def_cfa_offset 24
	popq	%r12
	.cfi_def_cfa_offset 16
	popq	%r13
	.cfi_def_cfa_offset 8
	jmp	__cyg_profile_func_exit@PLT
	.p2align 4,,10
	.p2align 3
.L8:
	.cfi_restore_state
	cmpq	%rdx, %rbp
	jnb	.L9
.L10:
	movq	%rbp, %rsi
	leaq	.Lubsan_data16(%rip), %rdi
	call	__ubsan_handle_pointer_overflow@PLT
	jmp	.L9
.L13:
	addq	%rsi, %rax
	jc	.L6
	leaq	.Lubsan_data15(%rip), %rdi
	call	__ubsan_handle_type_mismatch_v1@PLT
	jmp	.L6
.L12:
	movq	%rbx, %rsi
	leaq	.Lubsan_data14(%rip), %rdi
	call	__ubsan_handle_out_of_bounds@PLT
	jmp	.L5
	.cfi_endproc
.LFE2:
	.size	beyond, .-beyond
	.section	.text.unlikely,"ax",@progbits
.LCOLDB0:
	.text
.LHOTB0:
	.p2align 4
	.globl	gives
	.type	gives, @function
gives:
.LFB1:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	leaq	gives(%rip), %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	movq	%rdi, %rbx
	movq	%rbp, %rdi
	subq	$8, %rsp
	.cfi_def_cfa_offset 32
	movq	24(%rsp), %rsi
	call	__cyg_profile_func_enter@PLT
	movq	24(%rsp), %rsi
	movq	%rbp, %rdi
	call	__cyg_profile_func_exit@PLT
	testq	%rbx, %rbx
	je	.L16
.L15:
	addq	$8, %rsp
	.cfi_def_cfa_offset 24
	movq	%rbx, %rax
	popq	%rbx
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.type	gives.cold, @function
gives.cold:
.LFSB1:
.L16:
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -24
	.cfi_offset 6, -16
	leaq	.Lubsan_data10(%rip), %rsi
	leaq	.Lubsan_data9(%rip), %rdi
	call	__ubsan_handle_nonnull_return_v1@PLT
	jmp	.L15
	.cfi_endproc
.LFE1:
	.text
	.size	gives, .-gives
	.section	.text.unlikely
	.size	gives.cold, .-gives.cold
.LCOLDE0:
	.text
.LHOTE0:
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC5:
	.string	": runtime error: "
	.section	.text.unlikely
.LCOLDB6:
	.section	.text.startup,"ax",@progbits
.LHOTB6:
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB3:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	leaq	main(%rip), %rdi
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	subq	$344, %rsp
	.cfi_offset 15, -24
	.cfi_offset 14, -32
	.cfi_offset 13, -40
	.cfi_offset 12, -48
	.cfi_offset 3, -56
	movq	8(%rbp), %rsi
	movq	%fs:40, %rax
	movq	%rax, -56(%rbp)
	xorl	%eax, %eax
	call	__cyg_profile_func_enter@PLT
	leaq	-328(%rbp), %rdi
	call	pipe@PLT
	movl	-324(%rbp), %edi
	movl	$2, %esi
	call	dup2@PLT
	movl	-324(%rbp), %edi
	call	close@PLT
	movslq	zero(%rip), %r12
	movl	most(%rip), %eax
	movl	%eax, %ebx
	movq	%r12, %r13
	addl	$1, %ebx
	jo	.L141
.L19:
	movslq	%ebx, %rbx
	movq	%rbx, result(%rip)
	movl	minus(%rip), %eax
	movslq	most(%rip), %rdx
	movl	%eax, %ebx
	imull	%edx, %ebx
	jo	.L142
.L21:
	movslq	%ebx, %rbx
	movq	%rbx, result(%rip)
	movl	least(%rip), %eax
	movl	%eax, %ebx
	subl	$1, %ebx
	jo	.L143
.L23:
	movslq	%ebx, %rbx
	movq	%rbx, result(%rip)
	movl	least(%rip), %eax
	movl	%eax, %ebx
	negl	%ebx
	jo	.L144
.L25:
	movslq	%ebx, %rbx
	movq	%rbx, result(%rip)
	movl	forty(%rip), %ecx
	cmpb	$31, %cl
	je	.L99
	cmpl	$31, %ecx
	ja	.L99
.L27:
	movl	$1, %edx
	movl	%edx, %eax
	sall	%cl, %eax
	cltq
	movq	%rax, result(%rip)
	movl	minus(%rip), %ecx
	movl	$31, %eax
	subl	%ecx, %eax
	btl	%eax, %edx
	jc	.L100
	cmpl	$31, %ecx
	ja	.L100
.L29:
	movl	$1, %eax
	sall	%cl, %eax
	cltq
	movq	%rax, result(%rip)
	movl	minus(%rip), %ebx
	movl	%ebx, %eax
	shrl	$29, %eax
	jne	.L134
.L31:
	sall	$2, %ebx
	movslq	%ebx, %rbx
	movq	%rbx, result(%rip)
	movl	most(%rip), %ebx
	movl	%ebx, %eax
	shrl	$30, %eax
	jne	.L135
.L32:
	addl	%ebx, %ebx
	movslq	%ebx, %rbx
	movq	%rbx, result(%rip)
	movl	forty(%rip), %eax
	imull	$2, %eax, %ecx
	jo	.L145
.L33:
	movq	wide(%rip), %rbx
	cmpl	$63, %ecx
	ja	.L136
.L35:
	shrq	%cl, %rbx
	movq	%rbx, result(%rip)
	movq	lowest(%rip), %rsi
	movq	%rsi, %rbx
	subq	$1, %rbx
	jo	.L146
.L36:
	movq	%rbx, result(%rip)
	movl	five(%rip), %edi
	call	beyond
	movl	five(%rip), %edi
	call	beyond
	movl	five(%rip), %eax
	movl	%eax, %ebx
	subl	$5, %ebx
	jo	.L147
.L38:
	movl	%ebx, %r14d
	addl	$1, %r14d
	jo	.L148
.L40:
	testl	%r14d, %r14d
	movslq	%r14d, %r14
	jle	.L137
.L42:
	leaq	0(,%r14,4), %rbx
	movq	%rsp, %rcx
	leaq	15(%rbx), %rax
	movq	%rax, %rdx
	andq	$-4096, %rax
	subq	%rax, %rcx
	andq	$-16, %rdx
	cmpq	%rcx, %rsp
	je	.L44
.L149:
	subq	$4096, %rsp
	orq	$0, 4088(%rsp)
	cmpq	%rcx, %rsp
	jne	.L149
.L44:
	andl	$4095, %edx
	subq	%rdx, %rsp
	testq	%rdx, %rdx
	jne	.L150
.L45:
	leaq	3(%rsp), %r15
	movq	%r15, %rax
	andq	$-4, %r15
	shrq	$2, %rax
	testq	%r14, %r14
	je	.L151
.L46:
	testq	%r15, %r15
	je	.L152
.L47:
	cmpq	$4, %rbx
	jb	.L153
.L48:
	movl	$1, 0(,%rax,4)
	movl	five(%rip), %eax
	cmpl	$5, %eax
	jg	.L49
	movl	five(%rip), %eax
	movl	%eax, %ebx
	subl	$5, %ebx
	jo	.L154
.L50:
	testl	%ebx, %ebx
	jle	.L138
.L49:
	movl	$2, %esi
	leaq	.Lubsan_data11(%rip), %rdi
	movb	$2, bytes(%rip)
	call	__ubsan_handle_load_invalid_value@PLT
	movq	$0, result(%rip)
	movsd	huge(%rip), %xmm0
	ucomisd	.LC1(%rip), %xmm0
	jbe	.L101
	movsd	.LC2(%rip), %xmm1
	ucomisd	%xmm0, %xmm1
	jbe	.L101
.L52:
	cvttsd2sil	%xmm0, %eax
	cltq
	movq	%rax, result(%rip)
	movsd	odd(%rip), %xmm0
	ucomisd	.LC3(%rip), %xmm0
	jbe	.L102
	movsd	.LC4(%rip), %xmm1
	ucomisd	%xmm0, %xmm1
	jbe	.L102
.L54:
	cvttsd2siq	%xmm0, %rax
	movq	%rax, result(%rip)
	testl	%r13d, %r13d
	je	.L139
.L56:
	movq	%r12, %rdi
	movl	$1, %r15d
	leaq	-329(%rbp), %r14
	call	takes
	movq	%r12, %rdi
	leaq	.LC5(%rip), %rbx
	cltq
	movq	%rax, result(%rip)
	call	gives
	movl	$2, %esi
	movl	$1, %edi
	testq	%rax, %rax
	setne	%al
	xorl	%r12d, %r12d
	xorl	%r13d, %r13d
	movzbl	%al, %eax
	movq	%rax, result(%rip)
	call	dup2@PLT
	.p2align 4,,10
	.p2align 3
.L57:
	movl	-328(%rbp), %edi
	movl	$1, %edx
	movq	%r14, %rsi
	call	read@PLT
	cmpq	$1, %rax
	jne	.L155
	movzbl	-329(%rbp), %ecx
	cmpb	$10, %cl
	je	.L156
	testl	%r13d, %r13d
	js	.L57
	movslq	%r13d, %rax
	movq	%rbx, %rdx
	addq	%rax, %rdx
	jc	.L157
.L67:
	movq	%rbx, %r10
	addq	%rax, %r10
	je	.L158
.L68:
	leaq	1(%rax), %r8
	cmpq	$18, %r8
	ja	.L159
.L69:
	movzbl	(%r10), %r9d
	testb	%r9b, %r9b
	jne	.L71
	testl	%r15d, %r15d
	je	.L72
	cmpb	$120, %cl
	je	.L160
.L72:
	cmpb	$39, %cl
	je	.L98
	movslq	%r12d, %rax
	leaq	-320(%rbp), %r8
.L81:
	addl	$1, %r12d
	jo	.L161
.L82:
	cmpq	$256, %rax
	jnb	.L162
.L84:
	leaq	1(%rax), %rdx
	leaq	(%r8,%rax), %rsi
	cmpq	$256, %rdx
	ja	.L163
.L85:
	leaq	(%r8,%rax), %rdx
	testq	%rax, %rax
	js	.L87
	cmpq	%r8, %rdx
	jb	.L89
.L88:
	movb	%cl, -320(%rbp,%rax)
	jmp	.L57
	.p2align 4,,10
	.p2align 3
.L156:
	movslq	%r12d, %rax
	cmpq	$256, %rax
	jnb	.L164
.L59:
	leaq	-320(%rbp), %r8
	leaq	1(%rax), %rdx
	leaq	(%r8,%rax), %rsi
	cmpq	$256, %rdx
	ja	.L165
.L60:
	leaq	(%r8,%rax), %rdx
	testq	%rax, %rax
	js	.L62
	cmpq	%r8, %rdx
	jb	.L64
.L63:
	movb	$0, -320(%rbp,%rax)
	testl	%r12d, %r12d
	je	.L65
	testl	%r15d, %r15d
	je	.L65
	movq	%r8, %rdi
	call	puts@PLT
.L65:
	movl	$1, %r15d
	xorl	%r12d, %r12d
	xorl	%r13d, %r13d
	jmp	.L57
	.p2align 4,,10
	.p2align 3
.L62:
	cmpq	%rdx, %r8
	jnb	.L63
.L64:
	movq	%r8, %rsi
	leaq	.Lubsan_data23(%rip), %rdi
	movq	%rax, -352(%rbp)
	movq	%r8, -344(%rbp)
	call	__ubsan_handle_pointer_overflow@PLT
	movq	-344(%rbp), %r8
	movq	-352(%rbp), %rax
	jmp	.L63
	.p2align 4,,10
	.p2align 3
.L71:
	movq	%rbx, %rdx
	addq	%rax, %rdx
	jc	.L166
.L90:
	cmpq	$18, %r8
	ja	.L167
.L91:
	cmpb	%r9b, %cl
	je	.L168
	xorl	%r13d, %r13d
	cmpb	$58, %cl
	sete	%r13b
	jmp	.L57
	.p2align 4,,10
	.p2align 3
.L87:
	cmpq	%rdx, %r8
	jnb	.L88
.L89:
	movq	%r8, %rsi
	leaq	.Lubsan_data32(%rip), %rdi
	movq	%rax, -352(%rbp)
	movb	%cl, -344(%rbp)
	call	__ubsan_handle_pointer_overflow@PLT
	movzbl	-344(%rbp), %ecx
	movq	-352(%rbp), %rax
	jmp	.L88
	.p2align 4,,10
	.p2align 3
.L155:
	movq	8(%rbp), %rsi
	leaq	main(%rip), %rdi
	call	__cyg_profile_func_exit@PLT
	movq	-56(%rbp), %rax
	subq	%fs:40, %rax
	jne	.L169
	leaq	-40(%rbp), %rsp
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
.L98:
	.cfi_restore_state
	orl	$-1, %r13d
	jmp	.L57
.L168:
	addl	$1, %r13d
	jno	.L57
	movl	$1, %edx
	movq	%rax, %rsi
	leaq	.Lubsan_data47(%rip), %rdi
	call	__ubsan_handle_add_overflow@PLT
	jmp	.L57
.L160:
	movl	%r12d, %r15d
	subl	$1, %r15d
	jo	.L74
	movslq	%r12d, %rax
.L73:
	movslq	%r15d, %r15
	cmpq	$256, %r15
	jnb	.L170
.L75:
	leaq	-320(%rbp), %r8
	leaq	1(%r15), %rdx
	leaq	(%r8,%r15), %rsi
	cmpq	$256, %rdx
	ja	.L171
.L76:
	leaq	(%r8,%r15), %rdx
	testq	%r15, %r15
	jns	.L172
	cmpq	%rdx, %r8
	jb	.L80
.L79:
	cmpb	$48, -320(%rbp,%r15)
	setne	%r15b
	movzbl	%r15b, %r15d
	jmp	.L81
.L150:
	orq	$0, -8(%rsp,%rdx)
	jmp	.L45
.L172:
	cmpq	%r8, %rdx
	jnb	.L79
.L80:
	movq	%r8, %rsi
	leaq	.Lubsan_data29(%rip), %rdi
	movq	%rax, -360(%rbp)
	movb	%cl, -352(%rbp)
	movq	%r8, -344(%rbp)
	call	__ubsan_handle_pointer_overflow@PLT
	movq	-344(%rbp), %r8
	movzbl	-352(%rbp), %ecx
	movq	-360(%rbp), %rax
	jmp	.L79
.L165:
	addq	%rsi, %rdx
	jc	.L60
	leaq	.Lubsan_data22(%rip), %rdi
	movq	%r8, -352(%rbp)
	movq	%rax, -344(%rbp)
	call	__ubsan_handle_type_mismatch_v1@PLT
	movq	-352(%rbp), %r8
	movq	-344(%rbp), %rax
	jmp	.L60
.L159:
	movq	%r10, %rsi
	addq	%r8, %rsi
	jc	.L69
	movq	%r10, %rsi
	leaq	.Lubsan_data26(%rip), %rdi
	movq	%rax, -368(%rbp)
	movq	%r8, -360(%rbp)
	movb	%cl, -352(%rbp)
	movq	%r10, -344(%rbp)
	call	__ubsan_handle_type_mismatch_v1@PLT
	movq	-368(%rbp), %rax
	movq	-360(%rbp), %r8
	movzbl	-352(%rbp), %ecx
	movq	-344(%rbp), %r10
	jmp	.L69
.L164:
	movq	%rax, %rsi
	leaq	.Lubsan_data21(%rip), %rdi
	movq	%rax, -344(%rbp)
	call	__ubsan_handle_out_of_bounds@PLT
	movq	-344(%rbp), %rax
	jmp	.L59
.L157:
	movq	%rbx, %rsi
	leaq	.Lubsan_data24(%rip), %rdi
	movq	%rax, -352(%rbp)
	movb	%cl, -344(%rbp)
	call	__ubsan_handle_pointer_overflow@PLT
	movq	-352(%rbp), %rax
	movzbl	-344(%rbp), %ecx
	jmp	.L67
.L158:
	xorl	%esi, %esi
	leaq	.Lubsan_data25(%rip), %rdi
	movq	%rax, -360(%rbp)
	movq	%r10, -352(%rbp)
	movb	%cl, -344(%rbp)
	call	__ubsan_handle_type_mismatch_v1@PLT
	movq	-360(%rbp), %rax
	movq	-352(%rbp), %r10
	movzbl	-344(%rbp), %ecx
	jmp	.L68
.L167:
	addq	%r10, %r8
	jc	.L91
	movq	%r10, %rsi
	leaq	.Lubsan_data34(%rip), %rdi
	movq	%rax, -360(%rbp)
	movb	%r9b, -352(%rbp)
	movb	%cl, -344(%rbp)
	call	__ubsan_handle_type_mismatch_v1@PLT
	movq	-360(%rbp), %rax
	movzbl	-352(%rbp), %r9d
	movzbl	-344(%rbp), %ecx
	jmp	.L91
.L161:
	movq	%rax, %rsi
	movl	$1, %edx
	leaq	.Lubsan_data46(%rip), %rdi
	movq	%r8, -360(%rbp)
	movb	%cl, -352(%rbp)
	movq	%rax, -344(%rbp)
	call	__ubsan_handle_add_overflow@PLT
	movq	-360(%rbp), %r8
	movzbl	-352(%rbp), %ecx
	movq	-344(%rbp), %rax
	jmp	.L82
.L142:
	movslq	%eax, %rsi
	leaq	.Lubsan_data37(%rip), %rdi
	call	__ubsan_handle_mul_overflow@PLT
	jmp	.L21
.L141:
	movslq	%eax, %rsi
	movl	$1, %edx
	leaq	.Lubsan_data36(%rip), %rdi
	call	__ubsan_handle_add_overflow@PLT
	jmp	.L19
.L151:
	xorl	%esi, %esi
	leaq	.Lubsan_data17(%rip), %rdi
	movq	%rax, -344(%rbp)
	call	__ubsan_handle_out_of_bounds@PLT
	movq	-344(%rbp), %rax
	jmp	.L46
.L152:
	xorl	%esi, %esi
	leaq	.Lubsan_data18(%rip), %rdi
	movq	%rax, -344(%rbp)
	call	__ubsan_handle_type_mismatch_v1@PLT
	movq	-344(%rbp), %rax
	jmp	.L47
.L153:
	movq	%r15, %rsi
	leaq	.Lubsan_data19(%rip), %rdi
	movq	%rax, -344(%rbp)
	call	__ubsan_handle_type_mismatch_v1@PLT
	movq	-344(%rbp), %rax
	jmp	.L48
.L162:
	movq	%rax, %rsi
	leaq	.Lubsan_data30(%rip), %rdi
	movq	%r8, -360(%rbp)
	movb	%cl, -352(%rbp)
	movq	%rax, -344(%rbp)
	call	__ubsan_handle_out_of_bounds@PLT
	movq	-360(%rbp), %r8
	movzbl	-352(%rbp), %ecx
	movq	-344(%rbp), %rax
	jmp	.L84
.L163:
	addq	%rsi, %rdx
	jc	.L85
	leaq	.Lubsan_data31(%rip), %rdi
	movq	%r8, -360(%rbp)
	movq	%rax, -352(%rbp)
	movb	%cl, -344(%rbp)
	call	__ubsan_handle_type_mismatch_v1@PLT
	movq	-360(%rbp), %r8
	movq	-352(%rbp), %rax
	movzbl	-344(%rbp), %ecx
	jmp	.L85
.L166:
	movq	%rbx, %rsi
	leaq	.Lubsan_data33(%rip), %rdi
	movq	%rax, -376(%rbp)
	movq	%r8, -368(%rbp)
	movb	%r9b, -360(%rbp)
	movq	%r10, -352(%rbp)
	movb	%cl, -344(%rbp)
	call	__ubsan_handle_pointer_overflow@PLT
	movq	-376(%rbp), %rax
	movq	-368(%rbp), %r8
	movzbl	-360(%rbp), %r9d
	movq	-352(%rbp), %r10
	movzbl	-344(%rbp), %ecx
	jmp	.L90
.L147:
	movslq	%eax, %rsi
	movl	$5, %edx
	leaq	.Lubsan_data42(%rip), %rdi
	call	__ubsan_handle_sub_overflow@PLT
	jmp	.L38
.L146:
	movl	$1, %edx
	leaq	.Lubsan_data41(%rip), %rdi
	call	__ubsan_handle_sub_overflow@PLT
	jmp	.L36
.L145:
	movslq	%eax, %rsi
	movl	$2, %edx
	leaq	.Lubsan_data40(%rip), %rdi
	movl	%ecx, -344(%rbp)
	call	__ubsan_handle_mul_overflow@PLT
	movl	-344(%rbp), %ecx
	jmp	.L33
.L144:
	movslq	%eax, %rsi
	leaq	.Lubsan_data39(%rip), %rdi
	call	__ubsan_handle_negate_overflow@PLT
	jmp	.L25
.L148:
	movslq	%ebx, %rsi
	movl	$1, %edx
	leaq	.Lubsan_data43(%rip), %rdi
	call	__ubsan_handle_add_overflow@PLT
	jmp	.L40
.L143:
	movslq	%eax, %rsi
	movl	$1, %edx
	leaq	.Lubsan_data38(%rip), %rdi
	call	__ubsan_handle_sub_overflow@PLT
	jmp	.L23
.L154:
	movslq	%eax, %rsi
	movl	$5, %edx
	leaq	.Lubsan_data44(%rip), %rdi
	call	__ubsan_handle_sub_overflow@PLT
	jmp	.L50
.L169:
	call	__stack_chk_fail@PLT
.L74:
	movslq	%r12d, %rax
	movl	$1, %edx
	leaq	.Lubsan_data45(%rip), %rdi
	movb	%cl, -352(%rbp)
	movq	%rax, %rsi
	movq	%rax, -344(%rbp)
	call	__ubsan_handle_sub_overflow@PLT
	movzbl	-352(%rbp), %ecx
	movq	-344(%rbp), %rax
	jmp	.L73
.L170:
	movq	%r15, %rsi
	leaq	.Lubsan_data27(%rip), %rdi
	movq	%rax, -352(%rbp)
	movb	%cl, -344(%rbp)
	call	__ubsan_handle_out_of_bounds@PLT
	movq	-352(%rbp), %rax
	movzbl	-344(%rbp), %ecx
	jmp	.L75
.L171:
	addq	%rsi, %rdx
	jc	.L76
	leaq	.Lubsan_data28(%rip), %rdi
	movq	%r8, -360(%rbp)
	movq	%rax, -352(%rbp)
	movb	%cl, -344(%rbp)
	call	__ubsan_handle_type_mismatch_v1@PLT
	movq	-360(%rbp), %r8
	movq	-352(%rbp), %rax
	movzbl	-344(%rbp), %ecx
	jmp	.L76
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.type	main.cold, @function
main.cold:
.LFSB3:
.L101:
	.cfi_def_cfa 6, 16
	.cfi_offset 3, -56
	.cfi_offset 6, -16
	.cfi_offset 12, -48
	.cfi_offset 13, -40
	.cfi_offset 14, -32
	.cfi_offset 15, -24
	movq	%xmm0, %rsi
	leaq	.Lubsan_data7(%rip), %rdi
	movsd	%xmm0, -344(%rbp)
	call	__ubsan_handle_float_cast_overflow@PLT
	movsd	-344(%rbp), %xmm0
	jmp	.L52
.L102:
	movq	%xmm0, %rsi
	leaq	.Lubsan_data8(%rip), %rdi
	movsd	%xmm0, -344(%rbp)
	call	__ubsan_handle_float_cast_overflow@PLT
	movsd	-344(%rbp), %xmm0
	jmp	.L54
.L139:
	leaq	.Lubsan_data12(%rip), %rdi
	call	__ubsan_handle_nonnull_arg@PLT
	jmp	.L56
.L136:
	movslq	%ecx, %rdx
	movq	%rbx, %rsi
	leaq	.Lubsan_data4(%rip), %rdi
	movl	%ecx, -344(%rbp)
	call	__ubsan_handle_shift_out_of_bounds@PLT
	movl	-344(%rbp), %ecx
	jmp	.L35
.L135:
	movslq	%ebx, %rsi
	movl	$1, %edx
	leaq	.Lubsan_data3(%rip), %rdi
	call	__ubsan_handle_shift_out_of_bounds@PLT
	jmp	.L32
.L134:
	movslq	%ebx, %rsi
	movl	$2, %edx
	leaq	.Lubsan_data2(%rip), %rdi
	call	__ubsan_handle_shift_out_of_bounds@PLT
	jmp	.L31
.L138:
	movslq	%ebx, %rsi
	leaq	.Lubsan_data6(%rip), %rdi
	call	__ubsan_handle_vla_bound_not_positive@PLT
	jmp	.L49
.L137:
	movq	%r14, %rsi
	leaq	.Lubsan_data5(%rip), %rdi
	call	__ubsan_handle_vla_bound_not_positive@PLT
	jmp	.L42
.L100:
	movslq	%ecx, %rdx
	movl	$1, %esi
	leaq	.Lubsan_data1(%rip), %rdi
	movl	%ecx, -344(%rbp)
	call	__ubsan_handle_shift_out_of_bounds@PLT
	movl	-344(%rbp), %ecx
	jmp	.L29
.L99:
	movslq	%ecx, %rdx
	movl	$1, %esi
	leaq	.Lubsan_data0(%rip), %rdi
	movl	%ecx, -344(%rbp)
	call	__ubsan_handle_shift_out_of_bounds@PLT
	movl	-344(%rbp), %ecx
	jmp	.L27
	.cfi_endproc
.LFE3:
	.section	.text.startup
	.size	main, .-main
	.section	.text.unlikely
	.size	main.cold, .-main.cold
.LCOLDE6:
	.section	.text.startup
.LHOTE6:
	.section	.rodata.str1.1
.LC7:
	.string	"sanitize.c"
	.section	.data.rel.local,"aw"
	.align 16
	.type	.Lubsan_data47, @object
	.size	.Lubsan_data47, 24
.Lubsan_data47:
	.quad	.LC7
	.long	74
	.long	44
	.quad	.Lubsan_type0
	.align 16
	.type	.Lubsan_data46, @object
	.size	.Lubsan_data46, 24
.Lubsan_data46:
	.quad	.LC7
	.long	72
	.long	28
	.quad	.Lubsan_type0
	.align 16
	.type	.Lubsan_data45, @object
	.size	.Lubsan_data45, 24
.Lubsan_data45:
	.quad	.LC7
	.long	68
	.long	58
	.quad	.Lubsan_type0
	.align 16
	.type	.Lubsan_data44, @object
	.size	.Lubsan_data44, 24
.Lubsan_data44:
	.quad	.LC7
	.long	47
	.long	39
	.quad	.Lubsan_type0
	.align 16
	.type	.Lubsan_data43, @object
	.size	.Lubsan_data43, 24
.Lubsan_data43:
	.quad	.LC7
	.long	45
	.long	23
	.quad	.Lubsan_type0
	.align 16
	.type	.Lubsan_data42, @object
	.size	.Lubsan_data42, 24
.Lubsan_data42:
	.quad	.LC7
	.long	45
	.long	19
	.quad	.Lubsan_type0
	.align 16
	.type	.Lubsan_data41, @object
	.size	.Lubsan_data41, 24
.Lubsan_data41:
	.quad	.LC7
	.long	42
	.long	21
	.quad	.Lubsan_type3
	.align 16
	.type	.Lubsan_data40, @object
	.size	.Lubsan_data40, 24
.Lubsan_data40:
	.quad	.LC7
	.long	41
	.long	28
	.quad	.Lubsan_type0
	.align 16
	.type	.Lubsan_data39, @object
	.size	.Lubsan_data39, 24
.Lubsan_data39:
	.quad	.LC7
	.long	36
	.long	14
	.quad	.Lubsan_type0
	.align 16
	.type	.Lubsan_data38, @object
	.size	.Lubsan_data38, 24
.Lubsan_data38:
	.quad	.LC7
	.long	35
	.long	20
	.quad	.Lubsan_type0
	.align 16
	.type	.Lubsan_data37, @object
	.size	.Lubsan_data37, 24
.Lubsan_data37:
	.quad	.LC7
	.long	34
	.long	20
	.quad	.Lubsan_type0
	.align 16
	.type	.Lubsan_data36, @object
	.size	.Lubsan_data36, 24
.Lubsan_data36:
	.quad	.LC7
	.long	33
	.long	19
	.quad	.Lubsan_type0
	.align 32
	.type	.Lubsan_data34, @object
	.size	.Lubsan_data34, 32
.Lubsan_data34:
	.quad	.LC7
	.long	74
	.long	30
	.quad	.Lubsan_type11
	.byte	0
	.byte	0
	.zero	6
	.align 16
	.type	.Lubsan_data33, @object
	.size	.Lubsan_data33, 16
.Lubsan_data33:
	.quad	.LC7
	.long	74
	.long	30
	.align 16
	.type	.Lubsan_data32, @object
	.size	.Lubsan_data32, 16
.Lubsan_data32:
	.quad	.LC7
	.long	72
	.long	32
	.align 32
	.type	.Lubsan_data31, @object
	.size	.Lubsan_data31, 32
.Lubsan_data31:
	.quad	.LC7
	.long	72
	.long	32
	.quad	.Lubsan_type11
	.byte	0
	.byte	1
	.zero	6
	.align 32
	.type	.Lubsan_data30, @object
	.size	.Lubsan_data30, 32
.Lubsan_data30:
	.quad	.LC7
	.long	72
	.long	21
	.quad	.Lubsan_type10
	.quad	.Lubsan_type0
	.align 16
	.type	.Lubsan_data29, @object
	.size	.Lubsan_data29, 16
.Lubsan_data29:
	.quad	.LC7
	.long	68
	.long	50
	.align 32
	.type	.Lubsan_data28, @object
	.size	.Lubsan_data28, 32
.Lubsan_data28:
	.quad	.LC7
	.long	68
	.long	50
	.quad	.Lubsan_type11
	.byte	0
	.byte	0
	.zero	6
	.align 32
	.type	.Lubsan_data27, @object
	.size	.Lubsan_data27, 32
.Lubsan_data27:
	.quad	.LC7
	.long	68
	.long	50
	.quad	.Lubsan_type10
	.quad	.Lubsan_type0
	.align 32
	.type	.Lubsan_data26, @object
	.size	.Lubsan_data26, 32
.Lubsan_data26:
	.quad	.LC7
	.long	67
	.long	25
	.quad	.Lubsan_type11
	.byte	0
	.byte	0
	.zero	6
	.align 32
	.type	.Lubsan_data25, @object
	.size	.Lubsan_data25, 32
.Lubsan_data25:
	.quad	.LC7
	.long	67
	.long	25
	.quad	.Lubsan_type11
	.byte	0
	.byte	0
	.zero	6
	.align 16
	.type	.Lubsan_data24, @object
	.size	.Lubsan_data24, 16
.Lubsan_data24:
	.quad	.LC7
	.long	67
	.long	25
	.align 16
	.type	.Lubsan_data23, @object
	.size	.Lubsan_data23, 16
.Lubsan_data23:
	.quad	.LC7
	.long	61
	.long	26
	.align 32
	.type	.Lubsan_data22, @object
	.size	.Lubsan_data22, 32
.Lubsan_data22:
	.quad	.LC7
	.long	61
	.long	26
	.quad	.Lubsan_type11
	.byte	0
	.byte	1
	.zero	6
	.data
	.align 2
	.type	.Lubsan_type11, @object
	.size	.Lubsan_type11, 11
.Lubsan_type11:
	.value	-1
	.value	0
	.string	"'char'"
	.section	.data.rel.local
	.align 32
	.type	.Lubsan_data21, @object
	.size	.Lubsan_data21, 32
.Lubsan_data21:
	.quad	.LC7
	.long	61
	.long	17
	.quad	.Lubsan_type10
	.quad	.Lubsan_type0
	.data
	.align 2
	.type	.Lubsan_type10, @object
	.size	.Lubsan_type10, 17
.Lubsan_type10:
	.value	0
	.value	7
	.string	"'char [256]'"
	.section	.data.rel.local
	.align 32
	.type	.Lubsan_data19, @object
	.size	.Lubsan_data19, 32
.Lubsan_data19:
	.quad	.LC7
	.long	46
	.long	13
	.quad	.Lubsan_type6
	.byte	0
	.byte	1
	.zero	6
	.align 32
	.type	.Lubsan_data18, @object
	.size	.Lubsan_data18, 32
.Lubsan_data18:
	.quad	.LC7
	.long	46
	.long	13
	.quad	.Lubsan_type8
	.byte	2
	.byte	1
	.zero	6
	.data
	.align 2
	.type	.Lubsan_type8, @object
	.size	.Lubsan_type8, 10
.Lubsan_type8:
	.value	-1
	.value	0
	.string	"'int'"
	.section	.data.rel.local
	.align 32
	.type	.Lubsan_data17, @object
	.size	.Lubsan_data17, 32
.Lubsan_data17:
	.quad	.LC7
	.long	46
	.long	9
	.quad	.Lubsan_type7
	.quad	.Lubsan_type0
	.data
	.align 2
	.type	.Lubsan_type7, @object
	.size	.Lubsan_type7, 14
.Lubsan_type7:
	.value	0
	.value	11
	.string	"'int [*]'"
	.section	.data.rel.local
	.align 16
	.type	.Lubsan_data16, @object
	.size	.Lubsan_data16, 16
.Lubsan_data16:
	.quad	.LC7
	.long	24
	.long	65
	.align 32
	.type	.Lubsan_data15, @object
	.size	.Lubsan_data15, 32
.Lubsan_data15:
	.quad	.LC7
	.long	24
	.long	65
	.quad	.Lubsan_type6
	.byte	0
	.byte	0
	.zero	6
	.data
	.align 2
	.type	.Lubsan_type6, @object
	.size	.Lubsan_type6, 10
.Lubsan_type6:
	.value	-1
	.value	0
	.string	"'int'"
	.section	.data.rel.local
	.align 32
	.type	.Lubsan_data14, @object
	.size	.Lubsan_data14, 32
.Lubsan_data14:
	.quad	.LC7
	.long	24
	.long	65
	.quad	.Lubsan_type5
	.quad	.Lubsan_type0
	.data
	.align 2
	.type	.Lubsan_type5, @object
	.size	.Lubsan_type5, 14
.Lubsan_type5:
	.value	0
	.value	11
	.string	"'int [4]'"
	.section	.data.rel.local
	.align 32
	.type	.Lubsan_data12, @object
	.size	.Lubsan_data12, 40
.Lubsan_data12:
	.quad	.LC7
	.long	52
	.long	14
	.quad	0
	.long	0
	.long	0
	.long	1
	.zero	4
	.align 16
	.type	.Lubsan_data11, @object
	.size	.Lubsan_data11, 24
.Lubsan_data11:
	.quad	.LC7
	.long	49
	.long	14
	.quad	.Lubsan_type4
	.data
	.align 2
	.type	.Lubsan_type4, @object
	.size	.Lubsan_type4, 12
.Lubsan_type4:
	.value	0
	.value	6
	.string	"'_Bool'"
	.section	.data.rel.local
	.align 16
	.type	.Lubsan_data10, @object
	.size	.Lubsan_data10, 16
.Lubsan_data10:
	.quad	.LC7
	.long	22
	.long	62
	.local	.Lubsan_data9
	.comm	.Lubsan_data9,16,16
	.align 32
	.type	.Lubsan_data8, @object
	.size	.Lubsan_data8, 32
.Lubsan_data8:
	.quad	.LC7
	.long	51
	.long	5
	.quad	.Lubsan_type2
	.quad	.Lubsan_type3
	.data
	.align 2
	.type	.Lubsan_type3, @object
	.size	.Lubsan_type3, 20
.Lubsan_type3:
	.value	0
	.value	13
	.string	"'long long int'"
	.section	.data.rel.local
	.align 32
	.type	.Lubsan_data7, @object
	.size	.Lubsan_data7, 32
.Lubsan_data7:
	.quad	.LC7
	.long	50
	.long	5
	.quad	.Lubsan_type2
	.quad	.Lubsan_type0
	.data
	.align 2
	.type	.Lubsan_type2, @object
	.size	.Lubsan_type2, 13
.Lubsan_type2:
	.value	1
	.value	64
	.string	"'double'"
	.section	.data.rel.local
	.align 16
	.type	.Lubsan_data6, @object
	.size	.Lubsan_data6, 24
.Lubsan_data6:
	.quad	.LC7
	.long	47
	.long	10
	.quad	.Lubsan_type0
	.align 16
	.type	.Lubsan_data5, @object
	.size	.Lubsan_data5, 24
.Lubsan_data5:
	.quad	.LC7
	.long	45
	.long	9
	.quad	.Lubsan_type0
	.align 32
	.type	.Lubsan_data4, @object
	.size	.Lubsan_data4, 32
.Lubsan_data4:
	.quad	.LC7
	.long	41
	.long	19
	.quad	.Lubsan_type1
	.quad	.Lubsan_type0
	.data
	.align 2
	.type	.Lubsan_type1, @object
	.size	.Lubsan_type1, 29
.Lubsan_type1:
	.value	0
	.value	12
	.string	"'long long unsigned int'"
	.section	.data.rel.local
	.align 32
	.type	.Lubsan_data3, @object
	.size	.Lubsan_data3, 32
.Lubsan_data3:
	.quad	.LC7
	.long	40
	.long	19
	.quad	.Lubsan_type0
	.quad	.Lubsan_type0
	.align 32
	.type	.Lubsan_data2, @object
	.size	.Lubsan_data2, 32
.Lubsan_data2:
	.quad	.LC7
	.long	39
	.long	20
	.quad	.Lubsan_type0
	.quad	.Lubsan_type0
	.align 32
	.type	.Lubsan_data1, @object
	.size	.Lubsan_data1, 32
.Lubsan_data1:
	.quad	.LC7
	.long	38
	.long	17
	.quad	.Lubsan_type0
	.quad	.Lubsan_type0
	.align 32
	.type	.Lubsan_data0, @object
	.size	.Lubsan_data0, 32
.Lubsan_data0:
	.quad	.LC7
	.long	37
	.long	17
	.quad	.Lubsan_type0
	.quad	.Lubsan_type0
	.data
	.align 2
	.type	.Lubsan_type0, @object
	.size	.Lubsan_type0, 10
.Lubsan_type0:
	.value	0
	.value	11
	.string	"'int'"
	.globl	bytes
	.bss
	.align 8
	.type	bytes, @object
	.size	bytes, 16
bytes:
	.zero	16
	.globl	numbers
	.data
	.align 16
	.type	numbers, @object
	.size	numbers, 16
numbers:
	.long	1
	.long	2
	.long	3
	.long	4
	.globl	odd
	.align 8
	.type	odd, @object
	.size	odd, 8
odd:
	.long	2025163840
	.long	-1007309027
	.globl	huge
	.align 8
	.type	huge, @object
	.size	huge, 8
huge:
	.long	966823146
	.long	1177108057
	.globl	result
	.bss
	.align 8
	.type	result, @object
	.size	result, 8
result:
	.zero	8
	.globl	wide
	.data
	.align 8
	.type	wide, @object
	.size	wide, 8
wide:
	.quad	7
	.globl	lowest
	.align 8
	.type	lowest, @object
	.size	lowest, 8
lowest:
	.quad	-9223372036854775808
	.globl	five
	.align 4
	.type	five, @object
	.size	five, 4
five:
	.long	5
	.globl	minus
	.align 4
	.type	minus, @object
	.size	minus, 4
minus:
	.long	-5
	.globl	forty
	.align 4
	.type	forty, @object
	.size	forty, 4
forty:
	.long	40
	.globl	zero
	.bss
	.align 4
	.type	zero, @object
	.size	zero, 4
zero:
	.zero	4
	.globl	least
	.data
	.align 4
	.type	least, @object
	.size	least, 4
least:
	.long	-2147483648
	.globl	most
	.align 4
	.type	most, @object
	.size	most, 4
most:
	.long	2147483647
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC1:
	.long	2097152
	.long	-1042284544
	.align 8
.LC2:
	.long	0
	.long	1105199104
	.align 8
.LC3:
	.long	1
	.long	-1008730112
	.align 8
.LC4:
	.long	0
	.long	1138753536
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
