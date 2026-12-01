	.file	"pthreads.cpp"
	.text
	.p2align 4
	.type	_ZL3c11Pv, @function
_ZL3c11Pv:
.LFB115:
	.cfi_startproc
	endbr64
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	movq	%rdi, %rbx
	call	mtx_lock@PLT
	movq	%rbx, %rdi
	movl	$-1, _ZL5count(%rip)
	call	mtx_unlock@PLT
	movl	$12, %eax
	popq	%rbx
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE115:
	.size	_ZL3c11Pv, .-_ZL3c11Pv
	.p2align 4
	.type	_ZL5adderPv, @function
_ZL5adderPv:
.LFB112:
	.cfi_startproc
	endbr64
	pushq	%r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	leaq	_ZL3big(%rip), %r13
	pushq	%r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	xorl	%r12d, %r12d
	pushq	%rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	movl	$3518437209, %ebp
	pushq	%rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	leaq	_ZL4spin(%rip), %rbx
	subq	$8, %rsp
	.cfi_def_cfa_offset 48
	.p2align 4,,10
	.p2align 3
.L5:
	movl	%r12d, %eax
	movq	%rbx, %rdi
	imulq	%rbp, %rax
	shrq	$44, %rax
	imull	$5000, %eax, %edx
	movl	%r12d, %eax
	addl	$1, %r12d
	subl	%edx, %eax
	cltq
	addl	$1, 0(%r13,%rax,4)
	call	pthread_spin_lock@PLT
	movq	%rbx, %rdi
	addl	$1, _ZL5count(%rip)
	call	pthread_spin_unlock@PLT
	cmpl	$20000, %r12d
	jne	.L5
	addq	$8, %rsp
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
	.cfi_endproc
.LFE112:
	.size	_ZL5adderPv, .-_ZL5adderPv
	.p2align 4
	.type	_ZL4gonePv, @function
_ZL4gonePv:
.LFB110:
	.cfi_startproc
	endbr64
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	movq	%rdi, %rbx
	call	strlen@PLT
	lock addl	%eax, _ZL5freed(%rip)
	movq	%rbx, %rdi
	popq	%rbx
	.cfi_def_cfa_offset 8
	jmp	free@PLT
	.cfi_endproc
.LFE110:
	.size	_ZL4gonePv, .-_ZL4gonePv
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"clean %s\n"
	.text
	.p2align 4
	.type	_ZL5cleanPv, @function
_ZL5cleanPv:
.LFB113:
	.cfi_startproc
	endbr64
	movq	%rdi, %rdx
	leaq	.LC0(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	jmp	__printf_chk@PLT
	.cfi_endproc
.LFE113:
	.size	_ZL5cleanPv, .-_ZL5cleanPv
	.section	.rodata.str1.1
.LC1:
	.string	"one"
.LC2:
	.string	"zero"
.LC3:
	.string	"turn %ld own %d\n"
.LC4:
	.string	"x%d"
	.text
	.p2align 4
	.type	_ZL6playerPv, @function
_ZL6playerPv:
.LFB111:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	leaq	.LC1(%rip), %rax
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	leaq	.LC3(%rip), %r14
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	movl	$3, %r13d
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	leaq	_ZL1c(%rip), %r12
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	leaq	_ZL1m(%rip), %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	movq	%rdi, %rbx
	subq	$8, %rsp
	.cfi_def_cfa_offset 64
	testq	%rdi, %rdi
	leaq	.LC2(%rip), %rdi
	cmovne	%rax, %rdi
	xorl	%r15d, %r15d
	call	strdup@PLT
	movl	_ZL3key(%rip), %edi
	movq	%rax, %rsi
	call	pthread_setspecific@PLT
	testq	%rbx, %rbx
	sete	%r15b
.L14:
	movq	%rbp, %rdi
	call	pthread_mutex_lock@PLT
	movslq	_ZL4turn(%rip), %rax
	cmpq	%rax, %rbx
	je	.L16
	.p2align 4,,10
	.p2align 3
.L13:
	movq	%rbp, %rsi
	movq	%r12, %rdi
	call	pthread_cond_wait@PLT
	movslq	_ZL4turn(%rip), %rax
	cmpq	%rbx, %rax
	jne	.L13
.L16:
	movl	%fs:_ZL3own@tpoff, %ecx
	movq	%rbx, %rdx
	movq	%r14, %rsi
	movl	$2, %edi
	leal	1(%rcx), %eax
	movl	%eax, %fs:_ZL3own@tpoff
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	%r12, %rdi
	addl	$1, _ZL5games(%rip)
	movl	%r15d, _ZL4turn(%rip)
	call	pthread_cond_signal@PLT
	movq	%rbp, %rdi
	call	pthread_mutex_unlock@PLT
	subl	$1, %r13d
	jne	.L14
	testq	%rbx, %rbx
	jne	.L17
	jmp	.L34
	.p2align 4,,10
	.p2align 3
.L19:
	movl	$100, %edi
	call	usleep@PLT
.L17:
	movl	_ZL4turn(%rip), %eax
	cmpl	$5, %eax
	jne	.L19
	leaq	_ZL3bar(%rip), %rdi
	call	pthread_barrier_wait@PLT
	cmpl	$-1, %eax
	je	.L24
	movl	%fs:_ZL3own@tpoff, %eax
.L22:
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	addl	$40, %eax
	popq	%rbx
	.cfi_def_cfa_offset 48
	cltq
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
.L34:
	.cfi_restore_state
	movq	%fs:0, %rax
	movl	$100, %edx
	movl	$2, %esi
	movl	%fs:_ZL3own@tpoff, %r8d
	leaq	.LC4(%rip), %rcx
	leaq	_ZL3buf@tpoff(%rax), %rdi
	xorl	%eax, %eax
	call	__sprintf_chk@PLT
	leaq	_ZL3bar(%rip), %rdi
	call	pthread_barrier_wait@PLT
	cmpl	$-1, %eax
	je	.L21
.L23:
	movslq	%fs:_ZL3own@tpoff, %rdi
	call	pthread_exit@PLT
.L24:
	lock addl	$100, _ZL5count(%rip)
	movl	%fs:_ZL3own@tpoff, %eax
	jmp	.L22
.L21:
	lock addl	$100, _ZL5count(%rip)
	jmp	.L23
	.cfi_endproc
.LFE111:
	.size	_ZL6playerPv, .-_ZL6playerPv
	.section	.rodata.str1.1
.LC5:
	.string	"last"
	.text
	.p2align 4
	.type	_ZZ4mainENUlPvE0_4_FUNES_, @function
_ZZ4mainENUlPvE0_4_FUNES_:
.LFB121:
	.cfi_startproc
	endbr64
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	movl	$1000, %edi
	call	usleep@PLT
	leaq	.LC5(%rip), %rdi
	call	puts@PLT
	xorl	%eax, %eax
	addq	$8, %rsp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE121:
	.size	_ZZ4mainENUlPvE0_4_FUNES_, .-_ZZ4mainENUlPvE0_4_FUNES_
	.section	.rodata.str1.1
.LC6:
	.string	"up"
	.section	.text.unlikely,"ax",@progbits
.LCOLDB7:
	.text
.LHOTB7:
	.p2align 4
	.type	_ZL5waitsPv, @function
_ZL5waitsPv:
.LFB114:
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDA114
	endbr64
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	leaq	_ZL3sem(%rip), %rbx
	movq	%rbx, %rdi
.LEHB0:
	call	sem_wait@PLT
	movq	%rbx, %rdi
	call	sem_post@PLT
	.p2align 4,,10
	.p2align 3
.L38:
	movl	$1, %edi
	call	sleep@PLT
.LEHE0:
	jmp	.L38
.L40:
	endbr64
	movq	%rax, %rbx
	jmp	.L39
	.globl	__gxx_personality_v0
	.section	.gcc_except_table,"a",@progbits
.LLSDA114:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSE114-.LLSDACSB114
.LLSDACSB114:
	.uleb128 .LEHB0-.LFB114
	.uleb128 .LEHE0-.LEHB0
	.uleb128 .L40-.LFB114
	.uleb128 0
.LLSDACSE114:
	.text
	.cfi_endproc
	.section	.text.unlikely
	.cfi_startproc
	.cfi_personality 0x9b,DW.ref.__gxx_personality_v0
	.cfi_lsda 0x1b,.LLSDAC114
	.type	_ZL5waitsPv.cold, @function
_ZL5waitsPv.cold:
.LFSB114:
.L39:
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	leaq	.LC6(%rip), %rdi
	call	_ZL5cleanPv
	movq	%rbx, %rdi
.LEHB1:
	call	_Unwind_Resume@PLT
.LEHE1:
	.cfi_endproc
.LFE114:
	.section	.gcc_except_table
.LLSDAC114:
	.byte	0xff
	.byte	0xff
	.byte	0x1
	.uleb128 .LLSDACSEC114-.LLSDACSBC114
.LLSDACSBC114:
	.uleb128 .LEHB1-.LCOLDB7
	.uleb128 .LEHE1-.LEHB1
	.uleb128 0
	.uleb128 0
.LLSDACSEC114:
	.section	.text.unlikely
	.text
	.size	_ZL5waitsPv, .-_ZL5waitsPv
	.section	.text.unlikely
	.size	_ZL5waitsPv.cold, .-_ZL5waitsPv.cold
.LCOLDE7:
	.text
.LHOTE7:
	.p2align 4
	.type	_ZZ4mainENUlPvE_4_FUNES_, @function
_ZZ4mainENUlPvE_4_FUNES_:
.LFB118:
	.cfi_startproc
	endbr64
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset 3, -16
	movq	%rdi, %rbx
	call	pthread_mutex_unlock@PLT
	movl	%eax, %edx
	xorl	%eax, %eax
	cmpl	$1, %edx
	je	.L47
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L47:
	.cfi_restore_state
	movq	%rbx, %rdi
	call	pthread_mutex_trylock@PLT
	popq	%rbx
	.cfi_def_cfa_offset 8
	cmpl	$16, %eax
	sete	%al
	movzbl	%al, %eax
	ret
	.cfi_endproc
.LFE118:
	.size	_ZZ4mainENUlPvE_4_FUNES_, .-_ZZ4mainENUlPvE_4_FUNES_
	.section	.rodata.str1.1
.LC8:
	.string	"%ld %ld %d own %d freed %d\n"
.LC9:
	.string	"%d\n"
.LC10:
	.string	"cancel %d\n"
.LC11:
	.string	"%ld\n"
.LC13:
	.string	"%d %d\n"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB116:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	xorl	%ecx, %ecx
	movl	$2, %edx
	xorl	%esi, %esi
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	leaq	_ZL1m(%rip), %r12
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	leaq	_ZL6playerPv(%rip), %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	leaq	_ZL3bar(%rip), %rbx
	subq	$248, %rsp
	.cfi_def_cfa_offset 304
	movq	stdout(%rip), %rdi
	movq	%fs:40, %rax
	movq	%rax, 232(%rsp)
	xorl	%eax, %eax
	call	setvbuf@PLT
	leaq	_ZL4gonePv(%rip), %rsi
	leaq	_ZL3key(%rip), %rdi
	call	pthread_key_create@PLT
	xorl	%esi, %esi
	movq	%rbx, %rdi
	movl	$3, %edx
	call	pthread_barrier_init@PLT
	leaq	24(%rsp), %rdi
	xorl	%ecx, %ecx
	movq	%rbp, %rdx
	xorl	%esi, %esi
	call	pthread_create@PLT
	movl	$1, %ecx
	movq	%rbp, %rdx
	xorl	%esi, %esi
	leaq	32(%rsp), %rdi
	call	pthread_create@PLT
	movq	%r12, %rdi
	call	pthread_mutex_lock@PLT
	leaq	80(%rsp), %rax
	xorl	%edi, %edi
	movq	%rax, %rsi
	movq	%rax, 8(%rsp)
	call	clock_gettime@PLT
	movq	%r12, %rdi
	call	pthread_mutex_unlock@PLT
	movl	$3000, %edi
	call	usleep@PLT
	jmp	.L49
	.p2align 4,,10
	.p2align 3
.L50:
	movl	$300, %edi
	call	usleep@PLT
.L49:
	movl	_ZL5games(%rip), %eax
	cmpl	$6, %eax
	jne	.L50
	movl	$5, %eax
	xchgl	_ZL4turn(%rip), %eax
	movq	%rbx, %rdi
	call	pthread_barrier_wait@PLT
	cmpl	$-1, %eax
	je	.L60
.L51:
	movq	24(%rsp), %rdi
	leaq	40(%rsp), %r15
	leaq	_ZL5adderPv(%rip), %r13
	movq	%r15, %rsi
	call	pthread_join@PLT
	movq	32(%rsp), %rdi
	leaq	48(%rsp), %rsi
	call	pthread_join@PLT
	movl	_ZL5freed(%rip), %eax
	subq	$8, %rsp
	.cfi_def_cfa_offset 312
	movl	%fs:_ZL3own@tpoff, %r9d
	movl	_ZL5count(%rip), %r8d
	leaq	.LC8(%rip), %rsi
	movl	$2, %edi
	pushq	%rax
	.cfi_def_cfa_offset 320
	movq	64(%rsp), %rcx
	xorl	%eax, %eax
	movq	56(%rsp), %rdx
	leaq	128(%rsp), %rbx
	leaq	160(%rsp), %rbp
	call	__printf_chk@PLT
	xorl	%esi, %esi
	leaq	_ZL4spin(%rip), %rdi
	movq	%rbx, %r14
	movl	$0, _ZL5count(%rip)
	call	pthread_spin_init@PLT
	popq	%rax
	.cfi_def_cfa_offset 312
	popq	%rdx
	.cfi_def_cfa_offset 304
.L52:
	movq	%r14, %rdi
	xorl	%ecx, %ecx
	movq	%r13, %rdx
	xorl	%esi, %esi
	call	pthread_create@PLT
	addq	$8, %r14
	cmpq	%rbp, %r14
	jne	.L52
.L53:
	movq	(%rbx), %rdi
	xorl	%esi, %esi
	addq	$8, %rbx
	call	pthread_join@PLT
	cmpq	%rbp, %rbx
	jne	.L53
	leaq	.LC9(%rip), %rbp
	movl	_ZL5count(%rip), %edx
	leaq	_ZL3sem(%rip), %r13
	xorl	%eax, %eax
	movq	%rbp, %rsi
	movl	$2, %edi
	call	__printf_chk@PLT
	xorl	%edx, %edx
	xorl	%esi, %esi
	movq	%r13, %rdi
	call	sem_init@PLT
	xorl	%ecx, %ecx
	xorl	%esi, %esi
	leaq	_ZL5waitsPv(%rip), %rdx
	leaq	56(%rsp), %rdi
	call	pthread_create@PLT
	movq	%r13, %rdi
	leaq	108(%rsp), %r13
	call	sem_post@PLT
	movl	$500, %edi
	call	usleep@PLT
	movq	56(%rsp), %rdi
	call	pthread_cancel@PLT
	leaq	.LC10(%rip), %rsi
	movl	$2, %edi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	56(%rsp), %rdi
	movq	%r15, %rsi
	call	pthread_join@PLT
	xorl	%edx, %edx
	cmpq	$-1, 40(%rsp)
	movq	%rbp, %rsi
	sete	%dl
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	%r13, %rdi
	call	pthread_mutexattr_init@PLT
	movq	%r13, %rdi
	movl	$2, %esi
	call	pthread_mutexattr_settype@PLT
	movq	%r13, %rsi
	movq	%rbx, %rdi
	leaq	64(%rsp), %r13
	call	pthread_mutex_init@PLT
	movq	%rbx, %rdi
	call	pthread_mutex_lock@PLT
	movq	%rbx, %rdi
	call	pthread_mutex_lock@PLT
	xorl	%edx, %edx
	movq	%rbp, %rsi
	movl	$2, %edi
	cmpl	$35, %eax
	sete	%dl
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	%rbx, %rcx
	xorl	%esi, %esi
	movq	%r13, %rdi
	leaq	_ZZ4mainENUlPvE_4_FUNES_(%rip), %rdx
	call	pthread_create@PLT
	movq	64(%rsp), %rdi
	movq	%r15, %rsi
	call	pthread_join@PLT
	movq	40(%rsp), %rdx
	leaq	.LC11(%rip), %rsi
	xorl	%eax, %eax
	movl	$2, %edi
	call	__printf_chk@PLT
	movq	8(%rsp), %rsi
	xorl	%edi, %edi
	call	clock_gettime@PLT
	movq	88(%rsp), %rdx
	leaq	2000000(%rdx), %rax
	movq	%rax, 88(%rsp)
	cmpq	$999999999, %rax
	jle	.L54
	movq	80(%rsp), %xmm0
	movq	%rdx, %xmm1
	punpcklqdq	%xmm1, %xmm0
	paddq	.LC12(%rip), %xmm0
	movaps	%xmm0, 80(%rsp)
.L54:
	movq	%r12, %rdi
	leaq	192(%rsp), %rbx
	call	pthread_mutex_lock@PLT
	movq	8(%rsp), %rdx
	movq	%r12, %rsi
	leaq	_ZL1c(%rip), %rdi
	call	pthread_cond_timedwait@PLT
	xorl	%edx, %edx
	movq	%rbp, %rsi
	movl	$2, %edi
	cmpl	$110, %eax
	sete	%dl
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	%r12, %rdi
	call	pthread_mutex_unlock@PLT
	xorl	%esi, %esi
	movq	%rbx, %rdi
	call	mtx_init@PLT
	movq	%rbx, %rdx
	leaq	72(%rsp), %rdi
	leaq	_ZL3c11Pv(%rip), %rsi
	call	thrd_create@PLT
	movq	72(%rsp), %rdi
	leaq	20(%rsp), %rsi
	call	thrd_join@PLT
	movl	20(%rsp), %edx
	movl	$2, %edi
	xorl	%eax, %eax
	movl	_ZL5count(%rip), %ecx
	leaq	.LC13(%rip), %rsi
	call	__printf_chk@PLT
	xorl	%ecx, %ecx
	xorl	%esi, %esi
	movq	%r13, %rdi
	leaq	_ZZ4mainENUlPvE0_4_FUNES_(%rip), %rdx
	call	pthread_create@PLT
	movq	64(%rsp), %rdi
	call	pthread_detach@PLT
	movq	232(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L61
	xorl	%edi, %edi
	call	pthread_exit@PLT
.L60:
	lock addl	$100, _ZL5count(%rip)
	jmp	.L51
.L61:
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE116:
	.size	main, .-main
	.local	_ZL5freed
	.comm	_ZL5freed,4,4
	.section	.tbss,"awT",@nobits
	.type	_ZL3buf, @object
	.size	_ZL3buf, 100
_ZL3buf:
	.zero	100
	.section	.tdata,"awT",@progbits
	.align 4
	.type	_ZL3own, @object
	.size	_ZL3own, 4
_ZL3own:
	.long	3
	.local	_ZL3big
	.comm	_ZL3big,20000,32
	.local	_ZL5games
	.comm	_ZL5games,4,4
	.local	_ZL5count
	.comm	_ZL5count,4,4
	.local	_ZL4turn
	.comm	_ZL4turn,4,4
	.local	_ZL3sem
	.comm	_ZL3sem,32,32
	.local	_ZL4spin
	.comm	_ZL4spin,4,4
	.local	_ZL3bar
	.comm	_ZL3bar,32,32
	.local	_ZL3key
	.comm	_ZL3key,4,4
	.local	_ZL1c
	.comm	_ZL1c,48,32
	.local	_ZL1m
	.comm	_ZL1m,40,32
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC12:
	.quad	1
	.quad	-998000000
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
