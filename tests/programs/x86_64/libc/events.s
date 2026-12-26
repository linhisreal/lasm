# exit: 0
	.file	"events.cpp"
	.text
	.p2align 4
	.type	_ZL7handleri, @function
_ZL7handleri:
.LFB103:
	.cfi_startproc
	endbr64
	addl	$1, _ZL6caught(%rip)
	ret
	.cfi_endproc
.LFE103:
	.size	_ZL7handleri, .-_ZL7handleri
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	" "
.LC1:
	.string	""
.LC2:
	.string	"%s: %ld%s%s\n"
	.text
	.p2align 4
	.type	_ZL3sayPKcl, @function
_ZL3sayPKcl:
.LFB95:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	leaq	.LC1(%rip), %r9
	movq	%rsi, %rbp
	pushq	%rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	movq	%r9, %r8
	movq	%rdi, %rbx
	subq	$8, %rsp
	.cfi_def_cfa_offset 32
	testq	%rsi, %rsi
	js	.L8
.L4:
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 24
	movq	%rbp, %rcx
	movq	%rbx, %rdx
	movl	$2, %edi
	popq	%rbx
	.cfi_def_cfa_offset 16
	leaq	.LC2(%rip), %rsi
	xorl	%eax, %eax
	popq	%rbp
	.cfi_def_cfa_offset 8
	jmp	__printf_chk@PLT
.L8:
	.cfi_restore_state
	call	__errno_location@PLT
	movl	(%rax), %edi
	call	strerror@PLT
	leaq	.LC0(%rip), %r8
	movq	%rax, %r9
	jmp	.L4
	.cfi_endproc
.LFE95:
	.size	_ZL3sayPKcl, .-_ZL3sayPKcl
	.section	.rodata.str1.1
.LC3:
	.string	"%s: %d"
.LC4:
	.string	" %llx=%x"
	.text
	.p2align 4
	.type	_ZL5readyPKciii, @function
_ZL5readyPKciii:
.LFB97:
	.cfi_startproc
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	movq	%rdi, %r12
	movl	%esi, %edi
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	subq	$112, %rsp
	.cfi_def_cfa_offset 144
	movq	%fs:40, %rax
	movq	%rax, 104(%rsp)
	xorl	%eax, %eax
	movq	%rsp, %rbx
	movq	%rbx, %rsi
	call	epoll_wait@PLT
	movq	%r12, %rdx
	movl	$2, %edi
	leaq	.LC3(%rip), %rsi
	movslq	%eax, %rbp
	xorl	%eax, %eax
	movl	%ebp, %ecx
	call	__printf_chk@PLT
	testl	%ebp, %ebp
	jle	.L10
	leaq	0(%rbp,%rbp,2), %rax
	leaq	.LC4(%rip), %rbp
	leaq	(%rbx,%rax,4), %r12
	.p2align 4,,10
	.p2align 3
.L11:
	movl	(%rbx), %ecx
	movq	4(%rbx), %rdx
	movq	%rbp, %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	addq	$12, %rbx
	call	__printf_chk@PLT
	cmpq	%r12, %rbx
	jne	.L11
.L10:
	leaq	.LC1(%rip), %rdi
	call	puts@PLT
	movq	104(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L15
	addq	$112, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 32
	popq	%rbx
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
.L15:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE97:
	.size	_ZL5readyPKciii, .-_ZL5readyPKciii
	.p2align 4
	.type	_ZL5otherPv, @function
_ZL5otherPv:
.LFB102:
	.cfi_startproc
	endbr64
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	movl	$10000, %edi
	call	usleep@PLT
	movl	_ZL4wake(%rip), %edi
	movl	$7, %esi
	call	eventfd_write@PLT
	xorl	%eax, %eax
	addq	$8, %rsp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE102:
	.size	_ZL5otherPv, .-_ZL5otherPv
	.section	.rodata.str1.1
.LC5:
	.string	"from"
.LC6:
	.string	"to"
.LC7:
	.string	"0123456789abcdef"
.LC8:
	.string	"sendfile"
.LC9:
	.string	"offset %ld, own %ld\n"
.LC10:
	.string	"its own"
.LC11:
	.string	"own %ld\n"
.LC12:
	.string	"from a pipe"
.LC13:
	.string	"tee"
.LC14:
	.string	"splice"
.LC15:
	.string	"no pipe"
.LC16:
	.string	"pipe offset"
.LC17:
	.string	"splice none"
.LC18:
	.string	"read %ld"
.LC19:
	.string	" %s\n"
.LC20:
	.string	"range"
.LC21:
	.string	"offsets %ld %ld\n"
.LC22:
	.string	"vmsplice"
.LC23:
	.string	"seals"
.LC24:
	.string	"seal"
.LC25:
	.string	"grow"
.LC26:
	.string	"shrink"
.LC27:
	.string	"Z"
.LC28:
	.string	"same"
.LC29:
	.string	"sealed"
.LC30:
	.string	"select"
.LC31:
	.string	"%d %d %d\n"
	.text
	.p2align 4
	.type	_ZL6copiesv, @function
_ZL6copiesv:
.LFB105:
	.cfi_startproc
	pushq	%r12
	.cfi_def_cfa_offset 16
	.cfi_offset 12, -16
	pxor	%xmm0, %xmm0
	movl	$3, %esi
	leaq	.LC5(%rip), %rdi
	pushq	%rbp
	.cfi_def_cfa_offset 24
	.cfi_offset 6, -24
	pushq	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	subq	$480, %rsp
	.cfi_def_cfa_offset 512
	movq	%fs:40, %rax
	movq	%rax, 472(%rsp)
	xorl	%eax, %eax
	movaps	%xmm0, 336(%rsp)
	leaq	8(%rsp), %r12
	movaps	%xmm0, 352(%rsp)
	movaps	%xmm0, 368(%rsp)
	movaps	%xmm0, 384(%rsp)
	call	memfd_create@PLT
	xorl	%esi, %esi
	leaq	.LC6(%rip), %rdi
	movl	%eax, %ebx
	call	memfd_create@PLT
	leaq	32(%rsp), %rdi
	movl	%eax, %ebp
	call	pipe@PLT
	movl	%ebx, %edi
	movl	$16, %edx
	leaq	.LC7(%rip), %rsi
	call	write@PLT
	movl	$6, %ecx
	movq	%rsp, %rdx
	movl	%ebx, %esi
	movl	%ebp, %edi
	movq	$4, (%rsp)
	call	sendfile@PLT
	leaq	.LC8(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	xorl	%esi, %esi
	movl	%ebx, %edi
	movl	$1, %edx
	call	lseek@PLT
	movq	(%rsp), %rdx
	movl	$2, %edi
	leaq	.LC9(%rip), %rsi
	movq	%rax, %rcx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	xorl	%edx, %edx
	movl	%ebx, %edi
	movl	$12, %esi
	call	lseek@PLT
	movl	36(%rsp), %edi
	movl	$100, %ecx
	xorl	%edx, %edx
	movl	%ebx, %esi
	call	sendfile@PLT
	leaq	.LC10(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	xorl	%esi, %esi
	movl	%ebx, %edi
	movl	$1, %edx
	call	lseek@PLT
	leaq	.LC11(%rip), %rsi
	movl	$2, %edi
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movl	32(%rsp), %esi
	xorl	%edx, %edx
	movl	$4, %ecx
	movl	%ebp, %edi
	call	sendfile@PLT
	leaq	.LC12(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	leaq	40(%rsp), %rdi
	call	pipe@PLT
	movl	44(%rsp), %esi
	movl	32(%rsp), %edi
	xorl	%ecx, %ecx
	movl	$100, %edx
	call	tee@PLT
	leaq	.LC13(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movl	32(%rsp), %edi
	movq	%r12, %rcx
	movl	%ebp, %edx
	xorl	%r9d, %r9d
	movl	$100, %r8d
	xorl	%esi, %esi
	movq	$1, 8(%rsp)
	call	splice@PLT
	leaq	.LC14(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	xorl	%r9d, %r9d
	xorl	%ecx, %ecx
	movl	%ebp, %edx
	movl	$10, %r8d
	xorl	%esi, %esi
	movl	%ebx, %edi
	call	splice@PLT
	leaq	.LC15(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movl	40(%rsp), %edi
	xorl	%r9d, %r9d
	xorl	%ecx, %ecx
	movl	%ebp, %edx
	movl	$10, %r8d
	movq	%r12, %rsi
	call	splice@PLT
	leaq	.LC16(%rip), %rdi
	leaq	336(%rsp), %r12
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movl	32(%rsp), %edi
	xorl	%ecx, %ecx
	movl	%ebp, %edx
	movl	$2, %r9d
	movl	$10, %r8d
	xorl	%esi, %esi
	call	splice@PLT
	leaq	.LC17(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	xorl	%ecx, %ecx
	movq	%r12, %rsi
	movl	%ebp, %edi
	movl	$63, %edx
	call	pread@PLT
	leaq	.LC18(%rip), %rsi
	movl	$2, %edi
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	%r12, %rdx
	movl	$2, %edi
	xorl	%eax, %eax
	leaq	.LC19(%rip), %rsi
	call	__printf_chk@PLT
	xorl	%r9d, %r9d
	movl	$3, %r8d
	movl	%ebp, %edx
	leaq	24(%rsp), %rcx
	movl	%ebx, %edi
	leaq	16(%rsp), %rsi
	movq	$0, 16(%rsp)
	movq	$6, 24(%rsp)
	call	copy_file_range@PLT
	leaq	.LC20(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movq	24(%rsp), %rcx
	movq	16(%rsp), %rdx
	xorl	%eax, %eax
	leaq	.LC21(%rip), %rsi
	movl	$2, %edi
	call	__printf_chk@PLT
	pxor	%xmm1, %xmm1
	xorl	%ecx, %ecx
	movq	%r12, %rsi
	movl	$63, %edx
	movl	%ebp, %edi
	movaps	%xmm1, 336(%rsp)
	movaps	%xmm1, 352(%rsp)
	movaps	%xmm1, 368(%rsp)
	movaps	%xmm1, 384(%rsp)
	call	pread@PLT
	movq	%r12, %rdi
	call	puts@PLT
	movl	36(%rsp), %edi
	xorl	%ecx, %ecx
	movl	$2, %edx
	leaq	340(%rsp), %rax
	leaq	48(%rsp), %rsi
	movq	%r12, 48(%rsp)
	movq	%rax, 64(%rsp)
	leaq	400(%rsp), %r12
	movq	$2, 56(%rsp)
	movq	$3, 72(%rsp)
	call	vmsplice@PLT
	leaq	.LC22(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movl	32(%rsp), %edi
	pxor	%xmm0, %xmm0
	movq	%r12, %rsi
	movl	$63, %edx
	movaps	%xmm0, 400(%rsp)
	movaps	%xmm0, 416(%rsp)
	movaps	%xmm0, 432(%rsp)
	movaps	%xmm0, 448(%rsp)
	call	read@PLT
	movq	%r12, %rdi
	leaq	208(%rsp), %r12
	call	puts@PLT
	movl	%ebx, %edi
	movl	$1034, %esi
	xorl	%eax, %eax
	call	fcntl@PLT
	leaq	.LC23(%rip), %rdi
	movslq	%eax, %rsi
	call	_ZL3sayPKcl
	movl	$6, %edx
	movl	%ebx, %edi
	xorl	%eax, %eax
	movl	$1033, %esi
	call	fcntl@PLT
	leaq	.LC24(%rip), %rdi
	movslq	%eax, %rsi
	call	_ZL3sayPKcl
	movl	%ebx, %edi
	movl	$100, %esi
	call	ftruncate@PLT
	leaq	.LC25(%rip), %rdi
	movslq	%eax, %rsi
	call	_ZL3sayPKcl
	movl	%ebx, %edi
	movl	$1, %esi
	call	ftruncate@PLT
	leaq	.LC26(%rip), %rdi
	movslq	%eax, %rsi
	call	_ZL3sayPKcl
	xorl	%ecx, %ecx
	movl	$1, %edx
	movl	%ebx, %edi
	leaq	.LC27(%rip), %rsi
	movl	$1, %ebx
	call	pwrite@PLT
	leaq	.LC28(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movl	$8, %edx
	movl	%ebp, %edi
	xorl	%eax, %eax
	movl	$1033, %esi
	leaq	80(%rsp), %rbp
	call	fcntl@PLT
	leaq	.LC29(%rip), %rdi
	movslq	%eax, %rsi
	call	_ZL3sayPKcl
	xorl	%eax, %eax
	movq	%rbp, %rdi
	movl	$16, %ecx
	rep stosq
	movq	%r12, %rdi
	movl	$16, %ecx
	rep stosq
	movslq	40(%rsp), %rdi
	call	__fdelt_chk@PLT
	movl	40(%rsp), %ecx
	movslq	32(%rsp), %rdi
	movq	%rbx, %rdx
	salq	%cl, %rdx
	orq	%rdx, 80(%rsp,%rax,8)
	call	__fdelt_chk@PLT
	movl	32(%rsp), %ecx
	movslq	36(%rsp), %rdi
	movq	%rbx, %rdx
	salq	%cl, %rdx
	orq	%rdx, 80(%rsp,%rax,8)
	call	__fdelt_chk@PLT
	movl	36(%rsp), %ecx
	movq	%rbx, %rdx
	xorl	%r8d, %r8d
	movq	%rbp, %rsi
	movl	$64, %edi
	salq	%cl, %rdx
	xorl	%ecx, %ecx
	orq	%rdx, 208(%rsp,%rax,8)
	movq	%r12, %rdx
	call	select@PLT
	leaq	.LC30(%rip), %rdi
	movslq	%eax, %rsi
	call	_ZL3sayPKcl
	movslq	36(%rsp), %rdi
	call	__fdelt_chk@PLT
	movl	36(%rsp), %ecx
	movslq	32(%rsp), %rdi
	movq	%rax, %rdx
	movq	%rbx, %rax
	salq	%cl, %rax
	xorl	%ebp, %ebp
	andq	208(%rsp,%rdx,8), %rax
	setne	%bpl
	xorl	%r12d, %r12d
	call	__fdelt_chk@PLT
	movl	32(%rsp), %ecx
	movslq	40(%rsp), %rdi
	movq	%rax, %rdx
	movq	%rbx, %rax
	salq	%cl, %rax
	andq	80(%rsp,%rdx,8), %rax
	setne	%r12b
	call	__fdelt_chk@PLT
	movl	40(%rsp), %ecx
	xorl	%edx, %edx
	movl	%ebp, %r8d
	leaq	.LC31(%rip), %rsi
	movl	$2, %edi
	salq	%cl, %rbx
	andq	80(%rsp,%rax,8), %rbx
	movl	%r12d, %ecx
	setne	%dl
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	472(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L21
	addq	$480, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 32
	popq	%rbx
	.cfi_def_cfa_offset 24
	popq	%rbp
	.cfi_def_cfa_offset 16
	popq	%r12
	.cfi_def_cfa_offset 8
	ret
.L21:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE105:
	.size	_ZL6copiesv, .-_ZL6copiesv
	.section	.rodata.str1.1
.LC32:
	.string	"read"
.LC33:
	.string	"value %llu\n"
.LC34:
	.string	"empty"
.LC35:
	.string	"sum %llx\n"
.LC36:
	.string	"most"
.LC37:
	.string	"one more"
.LC38:
	.string	"invalid"
.LC39:
	.string	"short"
.LC40:
	.string	"cloexec %d\n"
.LC41:
	.string	"semaphore %d %llu\n"
.LC42:
	.string	"bad flags"
.LC43:
	.string	"add"
.LC44:
	.string	"again"
.LC45:
	.string	"second"
.LC46:
	.string	"not there"
.LC47:
	.string	"itself"
.LC48:
	.string	"closed"
.LC49:
	.string	"file"
.LC50:
	.string	"a file"
.LC51:
	.string	"not a poll"
.LC52:
	.string	"nothing"
.LC53:
	.string	"b"
.LC54:
	.string	"a"
.LC55:
	.string	"both in order"
.LC56:
	.string	"one at a time"
.LC57:
	.string	"the other"
.LC58:
	.string	"the first again"
.LC59:
	.string	"one left"
.LC60:
	.string	"edge"
.LC61:
	.string	"no new edge"
.LC62:
	.string	"c"
.LC63:
	.string	"new edge"
.LC64:
	.string	"told"
.LC65:
	.string	"once"
.LC66:
	.string	"not twice"
.LC67:
	.string	"set again"
.LC68:
	.string	"remove"
.LC69:
	.string	"writable"
.LC70:
	.string	"blocks %d\n"
.LC71:
	.string	"full"
.LC72:
	.string	"room again"
.LC73:
	.string	"nobody reads"
.LC74:
	.string	"closed ones go"
.LC75:
	.string	"nested"
.LC76:
	.string	"a loop"
.LC77:
	.string	"through two"
.LC78:
	.string	"still open"
.LC79:
	.string	"gone"
.LC80:
	.string	"no room"
.LC81:
	.string	"negative"
.LC82:
	.string	"fresh"
.LC83:
	.string	"hello"
.LC84:
	.string	"arrived"
.LC85:
	.string	"half closed"
.LC86:
	.string	"not set"
.LC87:
	.string	"set"
.LC88:
	.string	"left %d every %ld\n"
.LC89:
	.string	"not yet"
.LC90:
	.string	"timer"
.LC91:
	.string	" %d\n"
.LC92:
	.string	"missed %d\n"
.LC93:
	.string	"was every %ld\n"
.LC94:
	.string	"off"
.LC96:
	.string	"waited %ld"
.LC97:
	.string	" %llu\n"
.LC98:
	.string	"past %ld\n"
.LC99:
	.string	"bad clock"
.LC100:
	.string	"bad time"
.LC101:
	.string	"no timer"
.LC102:
	.string	"write"
.LC104:
	.string	"pwait2"
.LC105:
	.string	"a thread"
.LC106:
	.string	"a process"
.LC107:
	.string	"from it %llu\n"
.LC108:
	.string	"a signal"
.LC109:
	.string	"caught %d %s\n"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB106:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	movl	$526336, %esi
	movl	$3, %edi
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	leaq	.LC41(%rip), %r13
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$344, %rsp
	.cfi_def_cfa_offset 400
	movq	%fs:40, %rax
	movq	%rax, 328(%rsp)
	xorl	%eax, %eax
	leaq	128(%rsp), %rbx
	call	eventfd@PLT
	movq	%rbx, %rsi
	movq	$0, 128(%rsp)
	movl	%eax, %edi
	movl	%eax, %ebp
	call	eventfd_read@PLT
	leaq	.LC32(%rip), %rdi
	movslq	%eax, %rsi
	call	_ZL3sayPKcl
	movq	128(%rsp), %rdx
	leaq	.LC33(%rip), %rsi
	xorl	%eax, %eax
	movl	$2, %edi
	call	__printf_chk@PLT
	movl	%ebp, %edi
	movq	%rbx, %rsi
	call	eventfd_read@PLT
	leaq	.LC34(%rip), %rdi
	movslq	%eax, %rsi
	call	_ZL3sayPKcl
	movl	%ebp, %edi
	movl	$4294967295, %esi
	call	eventfd_write@PLT
	movl	%ebp, %edi
	movabsq	$4294967297, %rsi
	call	eventfd_write@PLT
	movl	%ebp, %edi
	movq	%rbx, %rsi
	call	eventfd_read@PLT
	movq	128(%rsp), %rdx
	leaq	.LC35(%rip), %rsi
	xorl	%eax, %eax
	movl	$2, %edi
	call	__printf_chk@PLT
	movl	%ebp, %edi
	movq	$-2, %rsi
	call	eventfd_write@PLT
	leaq	.LC36(%rip), %rdi
	movslq	%eax, %rsi
	call	_ZL3sayPKcl
	movl	%ebp, %edi
	movl	$1, %esi
	call	eventfd_write@PLT
	leaq	.LC37(%rip), %rdi
	movslq	%eax, %rsi
	call	_ZL3sayPKcl
	movl	%ebp, %edi
	movq	$-1, %rsi
	call	eventfd_write@PLT
	leaq	.LC38(%rip), %rdi
	movslq	%eax, %rsi
	call	_ZL3sayPKcl
	movl	$4, %edx
	movl	%ebp, %edi
	movq	%rbx, %rsi
	call	read@PLT
	leaq	.LC39(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movl	%ebp, %edi
	movl	$1, %esi
	xorl	%eax, %eax
	call	fcntl@PLT
	leaq	.LC40(%rip), %rsi
	movl	$2, %edi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movl	%ebp, %edi
	movl	$3, %ebp
	call	close@PLT
	movl	$2049, %esi
	movl	$2, %edi
	call	eventfd@PLT
	movl	%eax, %r12d
.L23:
	movq	%rbx, %rsi
	movl	%r12d, %edi
	movq	$0, 128(%rsp)
	call	eventfd_read@PLT
	movq	128(%rsp), %rcx
	movq	%r13, %rsi
	movl	$2, %edi
	movl	%eax, %edx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	subl	$1, %ebp
	jne	.L23
	movl	%r12d, %edi
	leaq	96(%rsp), %r13
	leaq	_ZZL5pollsvE5block(%rip), %r14
	call	close@PLT
	xorl	%edi, %edi
	movl	$16, %esi
	call	eventfd@PLT
	leaq	.LC42(%rip), %rdi
	movslq	%eax, %rsi
	call	_ZL3sayPKcl
	movl	$524288, %edi
	call	epoll_create1@PLT
	leaq	168(%rsp), %rdi
	movl	%eax, %ebp
	call	pipe@PLT
	leaq	176(%rsp), %rax
	movq	%rax, %rdi
	movq	%rax, 8(%rsp)
	call	pipe@PLT
	movq	%rbx, %rcx
	movl	$1, %esi
	movl	%ebp, %edi
	movl	168(%rsp), %edx
	movabsq	$1311768464867721217, %rax
	movl	$1, 128(%rsp)
	movq	%rax, 132(%rsp)
	call	epoll_ctl@PLT
	leaq	.LC43(%rip), %rdi
	movslq	%eax, %rsi
	call	_ZL3sayPKcl
	movq	%rbx, %rcx
	movl	$1, %esi
	movl	%ebp, %edi
	movl	168(%rsp), %edx
	movl	$1, 128(%rsp)
	movq	$1, 132(%rsp)
	call	epoll_ctl@PLT
	leaq	.LC44(%rip), %rdi
	movslq	%eax, %rsi
	call	_ZL3sayPKcl
	movq	%rbx, %rcx
	movl	$1, %esi
	movl	%ebp, %edi
	movl	176(%rsp), %edx
	movl	$1, 128(%rsp)
	movq	$2, 132(%rsp)
	call	epoll_ctl@PLT
	leaq	.LC45(%rip), %rdi
	movslq	%eax, %rsi
	call	_ZL3sayPKcl
	movq	%rbx, %rcx
	movl	$3, %esi
	movl	%ebp, %edi
	movl	172(%rsp), %edx
	movl	$1, 128(%rsp)
	movq	$1, 132(%rsp)
	call	epoll_ctl@PLT
	leaq	.LC46(%rip), %rdi
	movslq	%eax, %rsi
	call	_ZL3sayPKcl
	movq	%rbx, %rcx
	movl	%ebp, %edx
	movl	$1, %esi
	movl	$1, 128(%rsp)
	movl	%ebp, %edi
	movq	$1, 132(%rsp)
	call	epoll_ctl@PLT
	leaq	.LC47(%rip), %rdi
	movslq	%eax, %rsi
	call	_ZL3sayPKcl
	movq	%rbx, %rcx
	movl	$99, %edx
	movl	%ebp, %edi
	movl	$1, 128(%rsp)
	movl	$1, %esi
	movq	$1, 132(%rsp)
	call	epoll_ctl@PLT
	leaq	.LC48(%rip), %rdi
	movslq	%eax, %rsi
	call	_ZL3sayPKcl
	xorl	%esi, %esi
	leaq	.LC49(%rip), %rdi
	call	memfd_create@PLT
	movq	%rbx, %rcx
	movl	$1, %esi
	movl	%ebp, %edi
	movl	%eax, %edx
	movl	%eax, 16(%rsp)
	movl	$1, 128(%rsp)
	movq	$1, 132(%rsp)
	call	epoll_ctl@PLT
	leaq	.LC50(%rip), %rdi
	movslq	%eax, %rsi
	call	_ZL3sayPKcl
	movl	176(%rsp), %edx
	movq	%rbx, %rcx
	movl	168(%rsp), %edi
	movl	$1, 128(%rsp)
	movl	$1, %esi
	movq	$1, 132(%rsp)
	call	epoll_ctl@PLT
	leaq	.LC51(%rip), %rdi
	movslq	%eax, %rsi
	call	_ZL3sayPKcl
	xorl	%ecx, %ecx
	movl	$8, %edx
	movl	%ebp, %esi
	leaq	.LC52(%rip), %rdi
	call	_ZL5readyPKciii
	movl	180(%rsp), %edi
	movl	$1, %edx
	leaq	.LC53(%rip), %rsi
	call	write@PLT
	movl	172(%rsp), %edi
	movl	$1, %edx
	leaq	.LC54(%rip), %rsi
	call	write@PLT
	xorl	%ecx, %ecx
	movl	$8, %edx
	movl	%ebp, %esi
	leaq	.LC55(%rip), %rdi
	call	_ZL5readyPKciii
	xorl	%ecx, %ecx
	movl	$1, %edx
	movl	%ebp, %esi
	leaq	.LC56(%rip), %rdi
	call	_ZL5readyPKciii
	xorl	%ecx, %ecx
	movl	$1, %edx
	movl	%ebp, %esi
	leaq	.LC57(%rip), %rdi
	call	_ZL5readyPKciii
	xorl	%ecx, %ecx
	movl	$1, %edx
	movl	%ebp, %esi
	leaq	.LC58(%rip), %rdi
	call	_ZL5readyPKciii
	movl	168(%rsp), %edi
	movl	$1, %edx
	movq	%r13, %rsi
	call	read@PLT
	xorl	%ecx, %ecx
	movl	$8, %edx
	movl	%ebp, %esi
	leaq	.LC59(%rip), %rdi
	call	_ZL5readyPKciii
	movq	%rbx, %rcx
	movl	$3, %esi
	movl	%ebp, %edi
	movl	176(%rsp), %edx
	movl	$-2147483647, 128(%rsp)
	movq	$2, 132(%rsp)
	call	epoll_ctl@PLT
	xorl	%ecx, %ecx
	movl	$8, %edx
	movl	%ebp, %esi
	leaq	.LC60(%rip), %rdi
	call	_ZL5readyPKciii
	xorl	%ecx, %ecx
	movl	$8, %edx
	movl	%ebp, %esi
	leaq	.LC61(%rip), %rdi
	call	_ZL5readyPKciii
	movl	180(%rsp), %edi
	movl	$1, %edx
	leaq	.LC62(%rip), %rsi
	call	write@PLT
	xorl	%ecx, %ecx
	movl	$8, %edx
	movl	%ebp, %esi
	leaq	.LC63(%rip), %rdi
	call	_ZL5readyPKciii
	xorl	%ecx, %ecx
	movl	$8, %edx
	movl	%ebp, %esi
	leaq	.LC64(%rip), %rdi
	call	_ZL5readyPKciii
	movq	%rbx, %rcx
	movl	$3, %esi
	movl	%ebp, %edi
	movl	176(%rsp), %edx
	movl	$1073741825, 128(%rsp)
	movq	$3, 132(%rsp)
	call	epoll_ctl@PLT
	xorl	%ecx, %ecx
	movl	$8, %edx
	movl	%ebp, %esi
	leaq	.LC65(%rip), %rdi
	call	_ZL5readyPKciii
	xorl	%ecx, %ecx
	movl	$8, %edx
	movl	%ebp, %esi
	leaq	.LC66(%rip), %rdi
	call	_ZL5readyPKciii
	movq	%rbx, %rcx
	movl	$3, %esi
	movl	%ebp, %edi
	movl	176(%rsp), %edx
	movl	$1073741825, 128(%rsp)
	movq	$4, 132(%rsp)
	call	epoll_ctl@PLT
	xorl	%ecx, %ecx
	movl	$8, %edx
	movl	%ebp, %esi
	leaq	.LC67(%rip), %rdi
	call	_ZL5readyPKciii
	movl	176(%rsp), %edx
	xorl	%ecx, %ecx
	movl	%ebp, %edi
	movl	$2, %esi
	call	epoll_ctl@PLT
	leaq	.LC68(%rip), %rdi
	movslq	%eax, %rsi
	call	_ZL3sayPKcl
	movq	%rbx, %rcx
	movl	$1, %esi
	movl	%ebp, %edi
	movl	172(%rsp), %edx
	movl	$-2147483644, 128(%rsp)
	movq	$5, 132(%rsp)
	call	epoll_ctl@PLT
	xorl	%ecx, %ecx
	movl	$8, %edx
	movl	%ebp, %esi
	leaq	.LC69(%rip), %rdi
	call	_ZL5readyPKciii
	movl	172(%rsp), %edi
	xorl	%eax, %eax
	movl	$2048, %edx
	movl	$4, %esi
	xorl	%r12d, %r12d
	call	fcntl@PLT
	jmp	.L24
	.p2align 4,,10
	.p2align 3
.L25:
	addl	$1, %r12d
.L24:
	movl	172(%rsp), %edi
	movl	$4096, %edx
	movq	%r14, %rsi
	call	write@PLT
	testq	%rax, %rax
	jg	.L25
	movl	%r12d, %edx
	movl	$2, %edi
	leal	-1(%r12), %r15d
	xorl	%eax, %eax
	leaq	.LC70(%rip), %rsi
	call	__printf_chk@PLT
	movq	%rbx, %rcx
	movl	$2, %esi
	movl	%ebp, %edi
	movl	168(%rsp), %edx
	movl	$0, 128(%rsp)
	movq	$0, 132(%rsp)
	call	epoll_ctl@PLT
	xorl	%ecx, %ecx
	movl	$8, %edx
	movl	%ebp, %esi
	leaq	.LC71(%rip), %rdi
	call	_ZL5readyPKciii
	testl	%r12d, %r12d
	je	.L26
	.p2align 4,,10
	.p2align 3
.L27:
	movl	168(%rsp), %edi
	movl	$4096, %edx
	movq	%r14, %rsi
	call	read@PLT
	subl	$1, %r15d
	jnb	.L27
.L26:
	xorl	%ecx, %ecx
	movl	%ebp, %esi
	leaq	.LC72(%rip), %rdi
	movl	$8, %edx
	call	_ZL5readyPKciii
	movl	168(%rsp), %edi
	leaq	40(%rsp), %r15
	call	close@PLT
	xorl	%ecx, %ecx
	movl	%ebp, %esi
	movl	$8, %edx
	leaq	.LC73(%rip), %rdi
	call	_ZL5readyPKciii
	movl	172(%rsp), %edi
	call	close@PLT
	xorl	%ecx, %ecx
	movl	%ebp, %esi
	movl	$8, %edx
	leaq	.LC74(%rip), %rdi
	call	_ZL5readyPKciii
	movl	$1, %edi
	call	epoll_create@PLT
	movl	%ebp, %edi
	movq	%rbx, %rcx
	movl	$1, %esi
	movl	176(%rsp), %edx
	movl	%eax, %r12d
	movl	$8193, 128(%rsp)
	movq	$6, 132(%rsp)
	call	epoll_ctl@PLT
	movl	%ebp, %edx
	movq	%rbx, %rcx
	movl	%r12d, %edi
	movl	$1, 128(%rsp)
	movl	$1, %esi
	movq	$7, 132(%rsp)
	call	epoll_ctl@PLT
	leaq	.LC75(%rip), %rdi
	movslq	%eax, %rsi
	call	_ZL3sayPKcl
	movl	%r12d, %edx
	movq	%rbx, %rcx
	movl	%ebp, %edi
	movl	$1, 128(%rsp)
	movl	$1, %esi
	movq	$8, 132(%rsp)
	call	epoll_ctl@PLT
	leaq	.LC76(%rip), %rdi
	movslq	%eax, %rsi
	call	_ZL3sayPKcl
	xorl	%ecx, %ecx
	movl	%r12d, %esi
	movl	$8, %edx
	leaq	.LC77(%rip), %rdi
	call	_ZL5readyPKciii
	movl	176(%rsp), %edi
	call	dup@PLT
	movl	176(%rsp), %edi
	movl	%eax, %r14d
	call	close@PLT
	xorl	%ecx, %ecx
	movl	%ebp, %esi
	movl	$8, %edx
	leaq	.LC78(%rip), %rdi
	call	_ZL5readyPKciii
	movl	%r14d, %edi
	call	close@PLT
	xorl	%ecx, %ecx
	movl	%ebp, %esi
	movl	$8, %edx
	leaq	.LC79(%rip), %rdi
	call	_ZL5readyPKciii
	xorl	%ecx, %ecx
	xorl	%edx, %edx
	xorl	%esi, %esi
	movl	%ebp, %edi
	call	epoll_wait@PLT
	leaq	.LC80(%rip), %rdi
	movslq	%eax, %rsi
	call	_ZL3sayPKcl
	movl	$-1, %edi
	call	epoll_create@PLT
	leaq	.LC81(%rip), %rdi
	movslq	%eax, %rsi
	call	_ZL3sayPKcl
	movl	%r12d, %edi
	call	close@PLT
	movl	%ebp, %edi
	call	close@PLT
	movl	180(%rsp), %edi
	call	close@PLT
	movl	16(%rsp), %edi
	call	close@PLT
	xorl	%edi, %edi
	call	epoll_create1@PLT
	movq	8(%rsp), %rcx
	xorl	%edx, %edx
	movl	$2049, %esi
	movl	$1, %edi
	movl	%eax, %ebp
	call	socketpair@PLT
	movl	%ebp, %edi
	movq	%rbx, %rcx
	movl	$1, %esi
	movl	176(%rsp), %edx
	movl	$-2147475451, 128(%rsp)
	movq	$1, 132(%rsp)
	call	epoll_ctl@PLT
	xorl	%ecx, %ecx
	movl	%ebp, %esi
	movl	$8, %edx
	leaq	.LC82(%rip), %rdi
	call	_ZL5readyPKciii
	movl	180(%rsp), %edi
	movl	$5, %edx
	leaq	.LC83(%rip), %rsi
	call	write@PLT
	xorl	%ecx, %ecx
	movl	$8, %edx
	movl	%ebp, %esi
	leaq	.LC84(%rip), %rdi
	call	_ZL5readyPKciii
	movl	180(%rsp), %edi
	movl	$1, %esi
	call	shutdown@PLT
	xorl	%ecx, %ecx
	movl	%ebp, %esi
	movl	$8, %edx
	leaq	.LC85(%rip), %rdi
	call	_ZL5readyPKciii
	movl	180(%rsp), %edi
	call	close@PLT
	xorl	%ecx, %ecx
	movl	$8, %edx
	movl	%ebp, %esi
	leaq	.LC48(%rip), %rdi
	call	_ZL5readyPKciii
	movl	176(%rsp), %edi
	call	close@PLT
	movl	%ebp, %edi
	call	close@PLT
	movl	$2048, %esi
	movl	$1, %edi
	call	timerfd_create@PLT
	xorl	%edi, %edi
	movl	%eax, %ebp
	call	epoll_create1@PLT
	pxor	%xmm0, %xmm0
	movl	$8, %edx
	movl	%ebp, %edi
	movq	%r15, %rsi
	movaps	%xmm0, 96(%rsp)
	movl	%eax, %r12d
	movaps	%xmm0, 112(%rsp)
	movq	$0, 40(%rsp)
	call	read@PLT
	leaq	.LC86(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	xorl	%ecx, %ecx
	movq	%r13, %rdx
	xorl	%esi, %esi
	movq	$30000000, 120(%rsp)
	movl	%ebp, %edi
	movq	$20000000, 104(%rsp)
	call	timerfd_settime@PLT
	leaq	.LC87(%rip), %rdi
	movslq	%eax, %rsi
	call	_ZL3sayPKcl
	movq	%rbx, %rsi
	movl	%ebp, %edi
	call	timerfd_gettime@PLT
	movq	136(%rsp), %rcx
	xorl	%edx, %edx
	cmpq	$0, 152(%rsp)
	setg	%dl
	leaq	.LC88(%rip), %rsi
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	leaq	80(%rsp), %rax
	movl	%ebp, %edx
	movl	%r12d, %edi
	movq	%rax, %rcx
	movl	$1, %esi
	movl	$1, 80(%rsp)
	movq	$9, 84(%rsp)
	movq	%rax, 24(%rsp)
	call	epoll_ctl@PLT
	xorl	%ecx, %ecx
	movl	$8, %edx
	movl	%r12d, %esi
	leaq	.LC89(%rip), %rdi
	call	_ZL5readyPKciii
	movl	$-1, %ecx
	movl	%r12d, %esi
	movl	$8, %edx
	leaq	.LC90(%rip), %rdi
	call	_ZL5readyPKciii
	movl	$8, %edx
	movq	%r15, %rsi
	movl	%ebp, %edi
	call	read@PLT
	leaq	.LC18(%rip), %rsi
	movl	$2, %edi
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	xorl	%edx, %edx
	cmpq	$0, 40(%rsp)
	leaq	.LC91(%rip), %rsi
	setne	%dl
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movl	$70000, %edi
	call	usleep@PLT
	movl	$8, %edx
	movq	%r15, %rsi
	movl	%ebp, %edi
	call	read@PLT
	xorl	%edx, %edx
	cmpq	$2, 40(%rsp)
	leaq	.LC92(%rip), %rsi
	seta	%dl
	movl	$2, %edi
	xorl	%eax, %eax
	call	__printf_chk@PLT
	pxor	%xmm0, %xmm0
	movq	%rbx, %rcx
	movq	%r13, %rdx
	xorl	%esi, %esi
	movl	%ebp, %edi
	movaps	%xmm0, 96(%rsp)
	movaps	%xmm0, 112(%rsp)
	call	timerfd_settime@PLT
	movq	136(%rsp), %rdx
	leaq	.LC93(%rip), %rsi
	xorl	%eax, %eax
	movl	$2, %edi
	call	__printf_chk@PLT
	movl	$30, %ecx
	movl	%r12d, %esi
	movl	$8, %edx
	leaq	.LC94(%rip), %rdi
	call	_ZL5readyPKciii
	xorl	%edx, %edx
	movl	$4, %esi
	movl	%ebp, %edi
	xorl	%eax, %eax
	call	fcntl@PLT
	leaq	64(%rsp), %rax
	movl	$1, %edi
	movq	%rax, %rsi
	movq	%rax, 16(%rsp)
	call	clock_gettime@PLT
	movdqa	64(%rsp), %xmm1
	movaps	%xmm1, 112(%rsp)
	movq	120(%rsp), %rdx
	leaq	20000000(%rdx), %rax
	movq	%rax, 120(%rsp)
	cmpq	$999999999, %rax
	jle	.L28
	movq	112(%rsp), %xmm0
	movq	%rdx, %xmm3
	punpcklqdq	%xmm3, %xmm0
	paddq	.LC95(%rip), %xmm0
	movaps	%xmm0, 112(%rsp)
.L28:
	xorl	%ecx, %ecx
	movl	%ebp, %edi
	movq	%r13, %rdx
	movl	$1, %esi
	call	timerfd_settime@PLT
	movl	%ebp, %edi
	movl	$8, %edx
	movq	%r15, %rsi
	movq	$0, 40(%rsp)
	call	read@PLT
	leaq	.LC96(%rip), %rsi
	movl	$2, %edi
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movq	40(%rsp), %rdx
	leaq	.LC97(%rip), %rsi
	xorl	%eax, %eax
	movl	$2, %edi
	call	__printf_chk@PLT
	xorl	%esi, %esi
	xorl	%edi, %edi
	call	timerfd_create@PLT
	movq	16(%rsp), %rsi
	xorl	%edi, %edi
	movl	%eax, %r14d
	call	clock_gettime@PLT
	movdqa	64(%rsp), %xmm2
	xorl	%ecx, %ecx
	movq	%r13, %rdx
	movl	$1, %esi
	movl	%r14d, %edi
	movaps	%xmm2, 112(%rsp)
	call	timerfd_settime@PLT
	movl	$8, %edx
	movq	%r15, %rsi
	movl	%r14d, %edi
	call	read@PLT
	leaq	.LC98(%rip), %rsi
	movl	$2, %edi
	movq	%rax, %rdx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	xorl	%esi, %esi
	movl	$3, %edi
	call	timerfd_create@PLT
	leaq	.LC99(%rip), %rdi
	movslq	%eax, %rsi
	call	_ZL3sayPKcl
	xorl	%ecx, %ecx
	movq	%r13, %rdx
	xorl	%esi, %esi
	movq	$1000000000, 120(%rsp)
	movl	%r14d, %edi
	call	timerfd_settime@PLT
	leaq	.LC100(%rip), %rdi
	movslq	%eax, %rsi
	call	_ZL3sayPKcl
	movq	%rbx, %rsi
	movl	%r12d, %edi
	call	timerfd_gettime@PLT
	leaq	.LC101(%rip), %rdi
	movslq	%eax, %rsi
	call	_ZL3sayPKcl
	movl	$8, %edx
	movq	%r15, %rsi
	movl	%r14d, %edi
	call	write@PLT
	leaq	.LC102(%rip), %rdi
	movq	%rax, %rsi
	call	_ZL3sayPKcl
	movq	24(%rsp), %rcx
	xorl	%r8d, %r8d
	movl	%r12d, %edi
	movdqa	.LC103(%rip), %xmm0
	movl	$1, %edx
	leaq	52(%rsp), %rsi
	movaps	%xmm0, 80(%rsp)
	call	epoll_pwait2@PLT
	leaq	.LC104(%rip), %rdi
	movslq	%eax, %rsi
	call	_ZL3sayPKcl
	movl	%r14d, %edi
	call	close@PLT
	movl	%ebp, %edi
	call	close@PLT
	movl	%r12d, %edi
	call	close@PLT
	xorl	%esi, %esi
	xorl	%edi, %edi
	call	eventfd@PLT
	xorl	%edi, %edi
	movl	%eax, _ZL4wake(%rip)
	call	epoll_create1@PLT
	movl	_ZL4wake(%rip), %edx
	movq	%rbx, %rcx
	movl	$1, %esi
	movl	$1, 128(%rsp)
	movl	%eax, %edi
	movl	%eax, %ebp
	movq	$10, 132(%rsp)
	call	epoll_ctl@PLT
	xorl	%ecx, %ecx
	xorl	%esi, %esi
	leaq	_ZL5otherPv(%rip), %rdx
	movq	%r13, %rdi
	call	pthread_create@PLT
	movl	$-1, %ecx
	movl	%ebp, %esi
	movl	$8, %edx
	leaq	.LC105(%rip), %rdi
	call	_ZL5readyPKciii
	movq	96(%rsp), %rdi
	xorl	%esi, %esi
	call	pthread_join@PLT
	movl	_ZL4wake(%rip), %edi
	movq	%rbx, %rsi
	call	eventfd_read@PLT
	movq	stdout(%rip), %rdi
	call	fflush@PLT
	call	fork@PLT
	testl	%eax, %eax
	jne	.L29
	movl	_ZL4wake(%rip), %edi
	movl	$11, %esi
	call	eventfd_write@PLT
	movq	328(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L38
	xorl	%edi, %edi
	call	_exit@PLT
.L29:
	orl	$-1, %ecx
	movl	$8, %edx
	movl	%ebp, %esi
	leaq	.LC106(%rip), %rdi
	call	_ZL5readyPKciii
	xorl	%edi, %edi
	call	wait@PLT
	movl	_ZL4wake(%rip), %edi
	movq	%rbx, %rsi
	call	eventfd_read@PLT
	movq	128(%rsp), %rdx
	leaq	.LC107(%rip), %rsi
	xorl	%eax, %eax
	movl	$2, %edi
	call	__printf_chk@PLT
	xorl	%eax, %eax
	movl	$36, %ecx
	xorl	%edx, %edx
	leaq	184(%rsp), %rdi
	movq	8(%rsp), %rsi
	rep stosl
	leaq	_ZL7handleri(%rip), %rax
	movl	$14, %edi
	movq	%rax, 176(%rsp)
	call	sigaction@PLT
	xorl	%esi, %esi
	movl	$10000, %edi
	call	ualarm@PLT
	orl	$-1, %ecx
	movl	$8, %edx
	movl	%ebp, %esi
	leaq	.LC108(%rip), %rdi
	call	_ZL5readyPKciii
	call	__errno_location@PLT
	movl	(%rax), %edi
	call	strerror@PLT
	movl	_ZL6caught(%rip), %edx
	movl	$2, %edi
	leaq	.LC109(%rip), %rsi
	movq	%rax, %rcx
	xorl	%eax, %eax
	call	__printf_chk@PLT
	movl	_ZL4wake(%rip), %edi
	call	close@PLT
	movl	%ebp, %edi
	call	close@PLT
	call	_ZL6copiesv
	movq	328(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L38
	addq	$344, %rsp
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
.L38:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE106:
	.size	main, .-main
	.local	_ZL6caught
	.comm	_ZL6caught,4,4
	.local	_ZL4wake
	.comm	_ZL4wake,4,4
	.local	_ZZL5pollsvE5block
	.comm	_ZZL5pollsvE5block,4096,32
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC95:
	.quad	1
	.quad	-980000000
	.align 16
.LC103:
	.quad	0
	.quad	1000000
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
