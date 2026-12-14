	.file	"flags.c"
	.text
	.type	look, @function
look:
.LFB43:
	.cfi_startproc
	endbr64
	pushq	%rax
	.cfi_def_cfa_offset 16
	popq	%rax
	.cfi_def_cfa_offset 8
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	movq	176(%rdx), %rax
	movl	%eax, seen(%rip)
	movl	$1, %esi
	leaq	back(%rip), %rdi
	call	__longjmp_chk@PLT
	.cfi_endproc
.LFE43:
	.size	look, .-look
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"add"
.LC1:
	.string	"%-10s %x\n"
.LC2:
	.string	"add carry"
.LC3:
	.string	"sub"
.LC4:
	.string	"cmp"
.LC5:
	.string	"cmpb"
.LC6:
	.string	"cmpq"
.LC7:
	.string	"and"
.LC8:
	.string	"xor"
.LC9:
	.string	"inc"
.LC10:
	.string	"dec"
.LC11:
	.string	"adc"
.LC12:
	.string	"sbb"
.LC13:
	.string	"neg"
.LC14:
	.string	"shl"
.LC15:
	.string	"shr"
.LC16:
	.string	"sar cl"
.LC17:
	.string	"shl by 0"
.LC18:
	.string	"ror"
.LC19:
	.string	"imul"
.LC20:
	.string	"mul"
.LC21:
	.string	"bt"
.LC22:
	.string	"bsf"
.LC23:
	.string	"ucomisd"
.LC24:
	.string	"comisd"
.LC25:
	.string	"std"
.LC26:
	.string	"mov keeps"
.LC27:
	.string	"add load"
.LC28:
	.string	"add store"
	.text
	.type	all, @function
all:
.LFB44:
	.cfi_startproc
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	movl	$1, %esi
	leaq	back(%rip), %rdi
	call	__sigsetjmp@PLT
	endbr64
	testl	%eax, %eax
	jne	.L5
#APP
# 33 "flags.c" 1
	movl $0x7fffffff, %eax
 movl $1, %ecx
 movl $-1, %edx
addl %ecx, %eax
 movl 16, %eax
# 0 "" 2
#NO_APP
.L5:
#APP
# 33 "flags.c" 1
	cld
# 0 "" 2
#NO_APP
	movl	seen(%rip), %ecx
	andl	$3285, %ecx
	leaq	.LC0(%rip), %rdx
	leaq	.LC1(%rip), %rsi
	movl	$2, %edi
	movl	$0, %eax
	call	__printf_chk@PLT
	movl	$1, %esi
	leaq	back(%rip), %rdi
	call	__sigsetjmp@PLT
	endbr64
	testl	%eax, %eax
	jne	.L6
#APP
# 34 "flags.c" 1
	movl $0x7fffffff, %eax
 movl $1, %ecx
 movl $-1, %edx
addl %edx, %ecx
 movl 16, %eax
# 0 "" 2
#NO_APP
.L6:
#APP
# 34 "flags.c" 1
	cld
# 0 "" 2
#NO_APP
	movl	seen(%rip), %ecx
	andl	$3285, %ecx
	leaq	.LC2(%rip), %rdx
	leaq	.LC1(%rip), %rsi
	movl	$2, %edi
	movl	$0, %eax
	call	__printf_chk@PLT
	movl	$1, %esi
	leaq	back(%rip), %rdi
	call	__sigsetjmp@PLT
	endbr64
	testl	%eax, %eax
	jne	.L7
#APP
# 35 "flags.c" 1
	movl $0x7fffffff, %eax
 movl $1, %ecx
 movl $-1, %edx
subl %edx, %eax
 movl 16, %eax
# 0 "" 2
#NO_APP
.L7:
#APP
# 35 "flags.c" 1
	cld
# 0 "" 2
#NO_APP
	movl	seen(%rip), %ecx
	andl	$3285, %ecx
	leaq	.LC3(%rip), %rdx
	leaq	.LC1(%rip), %rsi
	movl	$2, %edi
	movl	$0, %eax
	call	__printf_chk@PLT
	movl	$1, %esi
	leaq	back(%rip), %rdi
	call	__sigsetjmp@PLT
	endbr64
	testl	%eax, %eax
	jne	.L8
#APP
# 36 "flags.c" 1
	movl $0x7fffffff, %eax
 movl $1, %ecx
 movl $-1, %edx
cmpl %edx, %ecx
 movl 16, %eax
# 0 "" 2
#NO_APP
.L8:
#APP
# 36 "flags.c" 1
	cld
# 0 "" 2
#NO_APP
	movl	seen(%rip), %ecx
	andl	$3285, %ecx
	leaq	.LC4(%rip), %rdx
	leaq	.LC1(%rip), %rsi
	movl	$2, %edi
	movl	$0, %eax
	call	__printf_chk@PLT
	movl	$1, %esi
	leaq	back(%rip), %rdi
	call	__sigsetjmp@PLT
	endbr64
	testl	%eax, %eax
	jne	.L9
#APP
# 37 "flags.c" 1
	movl $0x7fffffff, %eax
 movl $1, %ecx
 movl $-1, %edx
cmpb $0x80, %al
 movl 16, %eax
# 0 "" 2
#NO_APP
.L9:
#APP
# 37 "flags.c" 1
	cld
# 0 "" 2
#NO_APP
	movl	seen(%rip), %ecx
	andl	$3285, %ecx
	leaq	.LC5(%rip), %rdx
	leaq	.LC1(%rip), %rsi
	movl	$2, %edi
	movl	$0, %eax
	call	__printf_chk@PLT
	movl	$1, %esi
	leaq	back(%rip), %rdi
	call	__sigsetjmp@PLT
	endbr64
	testl	%eax, %eax
	jne	.L10
#APP
# 38 "flags.c" 1
	movl $0x7fffffff, %eax
 movl $1, %ecx
 movl $-1, %edx
cmpq %rdx, %rax
 movl 16, %eax
# 0 "" 2
#NO_APP
.L10:
#APP
# 38 "flags.c" 1
	cld
# 0 "" 2
#NO_APP
	movl	seen(%rip), %ecx
	andl	$3285, %ecx
	leaq	.LC6(%rip), %rdx
	leaq	.LC1(%rip), %rsi
	movl	$2, %edi
	movl	$0, %eax
	call	__printf_chk@PLT
	movl	$1, %esi
	leaq	back(%rip), %rdi
	call	__sigsetjmp@PLT
	endbr64
	testl	%eax, %eax
	jne	.L11
#APP
# 39 "flags.c" 1
	movl $0x7fffffff, %eax
 movl $1, %ecx
 movl $-1, %edx
andl %edx, %edx
 movl 16, %eax
# 0 "" 2
#NO_APP
.L11:
#APP
# 39 "flags.c" 1
	cld
# 0 "" 2
#NO_APP
	movl	seen(%rip), %ecx
	andl	$3269, %ecx
	leaq	.LC7(%rip), %rdx
	leaq	.LC1(%rip), %rsi
	movl	$2, %edi
	movl	$0, %eax
	call	__printf_chk@PLT
	movl	$1, %esi
	leaq	back(%rip), %rdi
	call	__sigsetjmp@PLT
	endbr64
	testl	%eax, %eax
	jne	.L12
#APP
# 40 "flags.c" 1
	movl $0x7fffffff, %eax
 movl $1, %ecx
 movl $-1, %edx
xorl %eax, %eax
 movl 16, %eax
# 0 "" 2
#NO_APP
.L12:
#APP
# 40 "flags.c" 1
	cld
# 0 "" 2
#NO_APP
	movl	seen(%rip), %ecx
	andl	$3269, %ecx
	leaq	.LC8(%rip), %rdx
	leaq	.LC1(%rip), %rsi
	movl	$2, %edi
	movl	$0, %eax
	call	__printf_chk@PLT
	movl	$1, %esi
	leaq	back(%rip), %rdi
	call	__sigsetjmp@PLT
	endbr64
	testl	%eax, %eax
	jne	.L13
#APP
# 41 "flags.c" 1
	movl $0x7fffffff, %eax
 movl $1, %ecx
 movl $-1, %edx
stc
 incl %eax
 movl 16, %eax
# 0 "" 2
#NO_APP
.L13:
#APP
# 41 "flags.c" 1
	cld
# 0 "" 2
#NO_APP
	movl	seen(%rip), %ecx
	andl	$3285, %ecx
	leaq	.LC9(%rip), %rdx
	leaq	.LC1(%rip), %rsi
	movl	$2, %edi
	movl	$0, %eax
	call	__printf_chk@PLT
	movl	$1, %esi
	leaq	back(%rip), %rdi
	call	__sigsetjmp@PLT
	endbr64
	testl	%eax, %eax
	jne	.L14
#APP
# 42 "flags.c" 1
	movl $0x7fffffff, %eax
 movl $1, %ecx
 movl $-1, %edx
clc
 decl %ecx
 movl 16, %eax
# 0 "" 2
#NO_APP
.L14:
#APP
# 42 "flags.c" 1
	cld
# 0 "" 2
#NO_APP
	movl	seen(%rip), %ecx
	andl	$3285, %ecx
	leaq	.LC10(%rip), %rdx
	leaq	.LC1(%rip), %rsi
	movl	$2, %edi
	movl	$0, %eax
	call	__printf_chk@PLT
	movl	$1, %esi
	leaq	back(%rip), %rdi
	call	__sigsetjmp@PLT
	endbr64
	testl	%eax, %eax
	jne	.L15
#APP
# 43 "flags.c" 1
	movl $0x7fffffff, %eax
 movl $1, %ecx
 movl $-1, %edx
stc
 adcl %edx, %eax
 movl 16, %eax
# 0 "" 2
#NO_APP
.L15:
#APP
# 43 "flags.c" 1
	cld
# 0 "" 2
#NO_APP
	movl	seen(%rip), %ecx
	andl	$3285, %ecx
	leaq	.LC11(%rip), %rdx
	leaq	.LC1(%rip), %rsi
	movl	$2, %edi
	movl	$0, %eax
	call	__printf_chk@PLT
	movl	$1, %esi
	leaq	back(%rip), %rdi
	call	__sigsetjmp@PLT
	endbr64
	testl	%eax, %eax
	jne	.L16
#APP
# 44 "flags.c" 1
	movl $0x7fffffff, %eax
 movl $1, %ecx
 movl $-1, %edx
stc
 sbbl %ecx, %eax
 movl 16, %eax
# 0 "" 2
#NO_APP
.L16:
#APP
# 44 "flags.c" 1
	cld
# 0 "" 2
#NO_APP
	movl	seen(%rip), %ecx
	andl	$3285, %ecx
	leaq	.LC12(%rip), %rdx
	leaq	.LC1(%rip), %rsi
	movl	$2, %edi
	movl	$0, %eax
	call	__printf_chk@PLT
	movl	$1, %esi
	leaq	back(%rip), %rdi
	call	__sigsetjmp@PLT
	endbr64
	testl	%eax, %eax
	jne	.L17
#APP
# 45 "flags.c" 1
	movl $0x7fffffff, %eax
 movl $1, %ecx
 movl $-1, %edx
negl %ecx
 movl 16, %eax
# 0 "" 2
#NO_APP
.L17:
#APP
# 45 "flags.c" 1
	cld
# 0 "" 2
#NO_APP
	movl	seen(%rip), %ecx
	andl	$3285, %ecx
	leaq	.LC13(%rip), %rdx
	leaq	.LC1(%rip), %rsi
	movl	$2, %edi
	movl	$0, %eax
	call	__printf_chk@PLT
	movl	$1, %esi
	leaq	back(%rip), %rdi
	call	__sigsetjmp@PLT
	endbr64
	testl	%eax, %eax
	jne	.L18
#APP
# 46 "flags.c" 1
	movl $0x7fffffff, %eax
 movl $1, %ecx
 movl $-1, %edx
shll $1, %eax
 movl 16, %eax
# 0 "" 2
#NO_APP
.L18:
#APP
# 46 "flags.c" 1
	cld
# 0 "" 2
#NO_APP
	movl	seen(%rip), %ecx
	andl	$3269, %ecx
	leaq	.LC14(%rip), %rdx
	leaq	.LC1(%rip), %rsi
	movl	$2, %edi
	movl	$0, %eax
	call	__printf_chk@PLT
	movl	$1, %esi
	leaq	back(%rip), %rdi
	call	__sigsetjmp@PLT
	endbr64
	testl	%eax, %eax
	jne	.L19
#APP
# 47 "flags.c" 1
	movl $0x7fffffff, %eax
 movl $1, %ecx
 movl $-1, %edx
shrl $4, %eax
 movl 16, %eax
# 0 "" 2
#NO_APP
.L19:
#APP
# 47 "flags.c" 1
	cld
# 0 "" 2
#NO_APP
	movl	seen(%rip), %ecx
	andl	$1221, %ecx
	leaq	.LC15(%rip), %rdx
	leaq	.LC1(%rip), %rsi
	movl	$2, %edi
	movl	$0, %eax
	call	__printf_chk@PLT
	movl	$1, %esi
	leaq	back(%rip), %rdi
	call	__sigsetjmp@PLT
	endbr64
	testl	%eax, %eax
	jne	.L20
#APP
# 48 "flags.c" 1
	movl $0x7fffffff, %eax
 movl $1, %ecx
 movl $-1, %edx
sarl %cl, %edx
 movl 16, %eax
# 0 "" 2
#NO_APP
.L20:
#APP
# 48 "flags.c" 1
	cld
# 0 "" 2
#NO_APP
	movl	seen(%rip), %ecx
	andl	$3269, %ecx
	leaq	.LC16(%rip), %rdx
	leaq	.LC1(%rip), %rsi
	movl	$2, %edi
	movl	$0, %eax
	call	__printf_chk@PLT
	movl	$1, %esi
	leaq	back(%rip), %rdi
	call	__sigsetjmp@PLT
	endbr64
	testl	%eax, %eax
	jne	.L21
#APP
# 49 "flags.c" 1
	movl $0x7fffffff, %eax
 movl $1, %ecx
 movl $-1, %edx
addl %ecx, %eax
 movl $0, %ecx
 shll %cl, %edx
 movl 16, %eax
# 0 "" 2
#NO_APP
.L21:
#APP
# 49 "flags.c" 1
	cld
# 0 "" 2
#NO_APP
	movl	seen(%rip), %ecx
	andl	$3285, %ecx
	leaq	.LC17(%rip), %rdx
	leaq	.LC1(%rip), %rsi
	movl	$2, %edi
	movl	$0, %eax
	call	__printf_chk@PLT
	movl	$1, %esi
	leaq	back(%rip), %rdi
	call	__sigsetjmp@PLT
	endbr64
	testl	%eax, %eax
	jne	.L22
#APP
# 50 "flags.c" 1
	movl $0x7fffffff, %eax
 movl $1, %ecx
 movl $-1, %edx
cmpl %ecx, %ecx
 rorl $1, %eax
 movl 16, %eax
# 0 "" 2
#NO_APP
.L22:
#APP
# 50 "flags.c" 1
	cld
# 0 "" 2
#NO_APP
	movl	seen(%rip), %ecx
	andl	$3285, %ecx
	leaq	.LC18(%rip), %rdx
	leaq	.LC1(%rip), %rsi
	movl	$2, %edi
	movl	$0, %eax
	call	__printf_chk@PLT
	movl	$1, %esi
	leaq	back(%rip), %rdi
	call	__sigsetjmp@PLT
	endbr64
	testl	%eax, %eax
	jne	.L23
#APP
# 51 "flags.c" 1
	movl $0x7fffffff, %eax
 movl $1, %ecx
 movl $-1, %edx
imull %eax, %eax
 movl 16, %eax
# 0 "" 2
#NO_APP
.L23:
#APP
# 51 "flags.c" 1
	cld
# 0 "" 2
#NO_APP
	movl	seen(%rip), %ecx
	andl	$2049, %ecx
	leaq	.LC19(%rip), %rdx
	leaq	.LC1(%rip), %rsi
	movl	$2, %edi
	movl	$0, %eax
	call	__printf_chk@PLT
	movl	$1, %esi
	leaq	back(%rip), %rdi
	call	__sigsetjmp@PLT
	endbr64
	testl	%eax, %eax
	jne	.L24
#APP
# 52 "flags.c" 1
	movl $0x7fffffff, %eax
 movl $1, %ecx
 movl $-1, %edx
mull %ecx
 movl 16, %eax
# 0 "" 2
#NO_APP
.L24:
#APP
# 52 "flags.c" 1
	cld
# 0 "" 2
#NO_APP
	movl	seen(%rip), %ecx
	andl	$2049, %ecx
	leaq	.LC20(%rip), %rdx
	leaq	.LC1(%rip), %rsi
	movl	$2, %edi
	movl	$0, %eax
	call	__printf_chk@PLT
	movl	$1, %esi
	leaq	back(%rip), %rdi
	call	__sigsetjmp@PLT
	endbr64
	testl	%eax, %eax
	jne	.L25
#APP
# 53 "flags.c" 1
	movl $0x7fffffff, %eax
 movl $1, %ecx
 movl $-1, %edx
xorl %ecx, %ecx
 btl $31, %edx
 movl 16, %eax
# 0 "" 2
#NO_APP
.L25:
#APP
# 53 "flags.c" 1
	cld
# 0 "" 2
#NO_APP
	movl	seen(%rip), %ecx
	andl	$65, %ecx
	leaq	.LC21(%rip), %rdx
	leaq	.LC1(%rip), %rsi
	movl	$2, %edi
	movl	$0, %eax
	call	__printf_chk@PLT
	movl	$1, %esi
	leaq	back(%rip), %rdi
	call	__sigsetjmp@PLT
	endbr64
	testl	%eax, %eax
	jne	.L26
#APP
# 54 "flags.c" 1
	movl $0x7fffffff, %eax
 movl $1, %ecx
 movl $-1, %edx
xorl %ecx, %ecx
 bsfl %ecx, %eax
 movl 16, %eax
# 0 "" 2
#NO_APP
.L26:
#APP
# 54 "flags.c" 1
	cld
# 0 "" 2
#NO_APP
	movl	seen(%rip), %ecx
	andl	$64, %ecx
	leaq	.LC22(%rip), %rdx
	leaq	.LC1(%rip), %rsi
	movl	$2, %edi
	movl	$0, %eax
	call	__printf_chk@PLT
	movl	$1, %esi
	leaq	back(%rip), %rdi
	call	__sigsetjmp@PLT
	endbr64
	testl	%eax, %eax
	jne	.L27
#APP
# 55 "flags.c" 1
	xorpd %xmm0, %xmm0
 movapd %xmm0, %xmm1
 divsd %xmm1, %xmm1
 ucomisd %xmm1, %xmm0
 movl 16, %eax
# 0 "" 2
#NO_APP
.L27:
#APP
# 55 "flags.c" 1
	cld
# 0 "" 2
#NO_APP
	movl	seen(%rip), %ecx
	andl	$3285, %ecx
	leaq	.LC23(%rip), %rdx
	leaq	.LC1(%rip), %rsi
	movl	$2, %edi
	movl	$0, %eax
	call	__printf_chk@PLT
	movl	$1, %esi
	leaq	back(%rip), %rdi
	call	__sigsetjmp@PLT
	endbr64
	testl	%eax, %eax
	jne	.L28
#APP
# 56 "flags.c" 1
	xorpd %xmm0, %xmm0
 comisd %xmm0, %xmm0
 movl 16, %eax
# 0 "" 2
#NO_APP
.L28:
#APP
# 56 "flags.c" 1
	cld
# 0 "" 2
#NO_APP
	movl	seen(%rip), %ecx
	andl	$3285, %ecx
	leaq	.LC24(%rip), %rdx
	leaq	.LC1(%rip), %rsi
	movl	$2, %edi
	movl	$0, %eax
	call	__printf_chk@PLT
	movl	$1, %esi
	leaq	back(%rip), %rdi
	call	__sigsetjmp@PLT
	endbr64
	testl	%eax, %eax
	jne	.L29
#APP
# 57 "flags.c" 1
	movl $0x7fffffff, %eax
 movl $1, %ecx
 movl $-1, %edx
addl %ecx, %ecx
 std
 movl 16, %eax
# 0 "" 2
#NO_APP
.L29:
#APP
# 57 "flags.c" 1
	cld
# 0 "" 2
#NO_APP
	movl	seen(%rip), %ecx
	andl	$3285, %ecx
	leaq	.LC25(%rip), %rdx
	leaq	.LC1(%rip), %rsi
	movl	$2, %edi
	movl	$0, %eax
	call	__printf_chk@PLT
	movl	$1, %esi
	leaq	back(%rip), %rdi
	call	__sigsetjmp@PLT
	endbr64
	testl	%eax, %eax
	jne	.L30
#APP
# 58 "flags.c" 1
	movl $0x7fffffff, %eax
 movl $1, %ecx
 movl $-1, %edx
cmpl %eax, %ecx
 movl $5, %ecx
 leal 1(%rcx), %ecx
 jmp 1f
 1:
 movl 16, %eax
# 0 "" 2
#NO_APP
.L30:
#APP
# 58 "flags.c" 1
	cld
# 0 "" 2
#NO_APP
	movl	seen(%rip), %ecx
	andl	$3285, %ecx
	leaq	.LC26(%rip), %rdx
	leaq	.LC1(%rip), %rsi
	movl	$2, %edi
	movl	$0, %eax
	call	__printf_chk@PLT
	movl	$1, %esi
	leaq	back(%rip), %rdi
	call	__sigsetjmp@PLT
	endbr64
	testl	%eax, %eax
	jne	.L31
#APP
# 59 "flags.c" 1
	movl $0x7fffffff, %eax
 movl $1, %ecx
 movl $-1, %edx
cmpl %eax, %ecx
 addl 16, %eax
 movl 16, %eax
# 0 "" 2
#NO_APP
.L31:
#APP
# 59 "flags.c" 1
	cld
# 0 "" 2
#NO_APP
	movl	seen(%rip), %ecx
	andl	$3285, %ecx
	leaq	.LC27(%rip), %rdx
	leaq	.LC1(%rip), %rsi
	movl	$2, %edi
	movl	$0, %eax
	call	__printf_chk@PLT
	movl	$1, %esi
	leaq	back(%rip), %rdi
	call	__sigsetjmp@PLT
	endbr64
	testl	%eax, %eax
	jne	.L32
#APP
# 60 "flags.c" 1
	movl $0x7fffffff, %eax
 movl $1, %ecx
 movl $-1, %edx
cmpl %edx, %ecx
 addl %eax, 16
 movl 16, %eax
# 0 "" 2
#NO_APP
.L32:
#APP
# 60 "flags.c" 1
	cld
# 0 "" 2
#NO_APP
	movl	seen(%rip), %ecx
	andl	$3285, %ecx
	leaq	.LC28(%rip), %rdx
	leaq	.LC1(%rip), %rsi
	movl	$2, %edi
	movl	$0, %eax
	call	__printf_chk@PLT
	addq	$8, %rsp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE44:
	.size	all, .-all
	.globl	main
	.type	main, @function
main:
.LFB45:
	.cfi_startproc
	endbr64
	subq	$168, %rsp
	.cfi_def_cfa_offset 176
	movq	%fs:40, %rax
	movq	%rax, 152(%rsp)
	xorl	%eax, %eax
	leaq	8(%rsp), %rdi
	movl	$18, %ecx
	rep stosq
	leaq	look(%rip), %rax
	movq	%rax, (%rsp)
	movl	$4, 136(%rsp)
	movq	%rsp, %rsi
	movl	$0, %edx
	movl	$11, %edi
	call	sigaction@PLT
	call	all
	movq	152(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L37
	movl	$0, %eax
	addq	$168, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L37:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE45:
	.size	main, .-main
	.local	seen
	.comm	seen,4,4
	.local	back
	.comm	back,200,32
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
