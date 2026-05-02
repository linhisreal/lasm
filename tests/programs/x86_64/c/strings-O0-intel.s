# exit: 3
	.file	"strings.c"
	.intel_syntax noprefix
	.text
	.type	sys3, @function
sys3:
.LFB591:
	.cfi_startproc
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	mov	QWORD PTR -24[rbp], rdi
	mov	QWORD PTR -32[rbp], rsi
	mov	QWORD PTR -40[rbp], rdx
	mov	QWORD PTR -48[rbp], rcx
	mov	rax, QWORD PTR -24[rbp]
	mov	rdi, QWORD PTR -32[rbp]
	mov	rsi, QWORD PTR -40[rbp]
	mov	rdx, QWORD PTR -48[rbp]
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	QWORD PTR -8[rbp], rax
	mov	rax, QWORD PTR -8[rbp]
	pop	rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE591:
	.size	sys3, .-sys3
	.type	print, @function
print:
.LFB592:
	.cfi_startproc
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 16
	mov	QWORD PTR -8[rbp], rdi
	mov	QWORD PTR -16[rbp], rsi
	mov	rax, QWORD PTR -8[rbp]
	mov	rdx, QWORD PTR -16[rbp]
	mov	rcx, rdx
	mov	rdx, rax
	mov	esi, 1
	mov	edi, 1
	call	sys3
	nop
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE592:
	.size	print, .-print
	.type	print_num, @function
print_num:
.LFB593:
	.cfi_startproc
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 64
	mov	QWORD PTR -56[rbp], rdi
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR -8[rbp], rax
	xor	eax, eax
	mov	DWORD PTR -36[rbp], 23
	mov	eax, DWORD PTR -36[rbp]
	cdqe
	mov	BYTE PTR -32[rbp+rax], 10
.L5:
	mov	rcx, QWORD PTR -56[rbp]
	movabs	rdx, -3689348814741910323
	mov	rax, rcx
	mul	rdx
	shr	rdx, 3
	mov	rax, rdx
	sal	rax, 2
	add	rax, rdx
	add	rax, rax
	sub	rcx, rax
	mov	rdx, rcx
	mov	eax, edx
	add	eax, 48
	sub	DWORD PTR -36[rbp], 1
	mov	edx, eax
	mov	eax, DWORD PTR -36[rbp]
	cdqe
	mov	BYTE PTR -32[rbp+rax], dl
	mov	rax, QWORD PTR -56[rbp]
	movabs	rdx, -3689348814741910323
	mul	rdx
	mov	rax, rdx
	shr	rax, 3
	mov	QWORD PTR -56[rbp], rax
	cmp	QWORD PTR -56[rbp], 0
	jne	.L5
	mov	eax, 24
	sub	eax, DWORD PTR -36[rbp]
	cdqe
	mov	edx, DWORD PTR -36[rbp]
	movsx	rdx, edx
	lea	rcx, -32[rbp]
	add	rdx, rcx
	mov	rsi, rax
	mov	rdi, rdx
	call	print
	nop
	mov	rax, QWORD PTR -8[rbp]
	sub	rax, QWORD PTR fs:40
	je	.L6
	call	__stack_chk_fail@PLT
.L6:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE593:
	.size	print_num, .-print_num
	.section	.rodata
	.align 16
	.type	text, @object
	.size	text, 64
text:
	.string	"The quick brown fox jumps over the lazy dog, then naps."
	.zero	8
	.text
	.type	load, @function
load:
.LFB594:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	mov	QWORD PTR -24[rbp], rdi
	mov	rax, QWORD PTR -24[rbp]
	mov	QWORD PTR -8[rbp], rax
	mov	rax, QWORD PTR -8[rbp]
	movdqu	xmm0, XMMWORD PTR [rax]
	pop	rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE594:
	.size	load, .-load
	.type	length, @function
length:
.LFB595:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 48
	mov	QWORD PTR -40[rbp], rdi
	pxor	xmm0, xmm0
	movaps	XMMWORD PTR -16[rbp], xmm0
	mov	QWORD PTR -24[rbp], 0
.L14:
	mov	rdx, QWORD PTR -40[rbp]
	mov	rax, QWORD PTR -24[rbp]
	add	rax, rdx
	mov	rdi, rax
	call	load
	movdqa	xmm1, xmm0
	movdqa	xmm0, XMMWORD PTR -16[rbp]
	pcmpistri	xmm0, xmm1, 8
	mov	eax, ecx
	pcmpistrm	xmm0, xmm1, 8
	mov	DWORD PTR -28[rbp], eax
	mov	rdx, QWORD PTR -40[rbp]
	mov	rax, QWORD PTR -24[rbp]
	add	rax, rdx
	mov	rdi, rax
	call	load
	movdqa	xmm1, xmm0
	movdqa	xmm0, XMMWORD PTR -16[rbp]
	pcmpistri	xmm0, xmm1, 8
	pcmpistrm	xmm0, xmm1, 8
	mov	eax, 0
	sete	al
	test	eax, eax
	je	.L12
	mov	eax, DWORD PTR -28[rbp]
	movsx	rdx, eax
	mov	rax, QWORD PTR -24[rbp]
	add	rax, rdx
	jmp	.L15
.L12:
	add	QWORD PTR -24[rbp], 16
	jmp	.L14
.L15:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE595:
	.size	length, .-length
	.type	find_any, @function
find_any:
.LFB596:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 64
	mov	QWORD PTR -56[rbp], rdi
	mov	QWORD PTR -64[rbp], rsi
	mov	rax, QWORD PTR -64[rbp]
	mov	rdi, rax
	call	load
	movaps	XMMWORD PTR -32[rbp], xmm0
	mov	QWORD PTR -40[rbp], 0
.L20:
	mov	rdx, QWORD PTR -56[rbp]
	mov	rax, QWORD PTR -40[rbp]
	add	rax, rdx
	mov	rdi, rax
	call	load
	movaps	XMMWORD PTR -16[rbp], xmm0
	movdqa	xmm1, XMMWORD PTR -16[rbp]
	movdqa	xmm0, XMMWORD PTR -32[rbp]
	pcmpistri	xmm0, xmm1, 0
	pcmpistrm	xmm0, xmm1, 0
	mov	eax, 0
	setc	al
	test	eax, eax
	je	.L17
	movdqa	xmm1, XMMWORD PTR -16[rbp]
	movdqa	xmm0, XMMWORD PTR -32[rbp]
	pcmpistri	xmm0, xmm1, 0
	mov	eax, ecx
	pcmpistrm	xmm0, xmm1, 0
	movsx	rdx, eax
	mov	rax, QWORD PTR -40[rbp]
	add	rax, rdx
	jmp	.L18
.L17:
	movdqa	xmm1, XMMWORD PTR -16[rbp]
	movdqa	xmm0, XMMWORD PTR -32[rbp]
	pcmpistri	xmm0, xmm1, 0
	pcmpistrm	xmm0, xmm1, 0
	mov	eax, 0
	sete	al
	test	eax, eax
	je	.L19
	mov	rax, -1
	jmp	.L18
.L19:
	add	QWORD PTR -40[rbp], 16
	jmp	.L20
.L18:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE596:
	.size	find_any, .-find_any
	.type	find, @function
find:
.LFB597:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 48
	mov	QWORD PTR -40[rbp], rdi
	mov	QWORD PTR -48[rbp], rsi
	mov	rax, QWORD PTR -48[rbp]
	mov	rdi, rax
	call	load
	movaps	XMMWORD PTR -16[rbp], xmm0
	mov	QWORD PTR -24[rbp], 0
.L25:
	mov	rdx, QWORD PTR -40[rbp]
	mov	rax, QWORD PTR -24[rbp]
	add	rax, rdx
	mov	rdi, rax
	call	load
	movdqa	xmm1, xmm0
	movdqa	xmm0, XMMWORD PTR -16[rbp]
	pcmpistri	xmm0, xmm1, 12
	mov	eax, ecx
	pcmpistrm	xmm0, xmm1, 12
	mov	DWORD PTR -28[rbp], eax
	cmp	DWORD PTR -28[rbp], 15
	jg	.L22
	mov	rdx, QWORD PTR -40[rbp]
	mov	rax, QWORD PTR -24[rbp]
	add	rax, rdx
	mov	rdi, rax
	call	load
	movdqa	xmm1, xmm0
	movdqa	xmm0, XMMWORD PTR -16[rbp]
	pcmpistri	xmm0, xmm1, 12
	pcmpistrm	xmm0, xmm1, 12
	mov	eax, 0
	setc	al
	test	eax, eax
	je	.L22
	cmp	DWORD PTR -28[rbp], 7
	jg	.L22
	mov	eax, DWORD PTR -28[rbp]
	movsx	rdx, eax
	mov	rax, QWORD PTR -24[rbp]
	add	rax, rdx
	jmp	.L23
.L22:
	mov	rdx, QWORD PTR -40[rbp]
	mov	rax, QWORD PTR -24[rbp]
	add	rax, rdx
	mov	rdi, rax
	call	load
	movdqa	xmm1, xmm0
	movdqa	xmm0, XMMWORD PTR -16[rbp]
	pcmpistri	xmm0, xmm1, 12
	pcmpistrm	xmm0, xmm1, 12
	mov	eax, 0
	sete	al
	test	eax, eax
	je	.L24
	mov	rax, -1
	jmp	.L23
.L24:
	add	QWORD PTR -24[rbp], 8
	jmp	.L25
.L23:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE597:
	.size	find, .-find
	.section	.rodata
.LC0:
	.string	"azAZ"
	.string	""
	.string	""
	.string	""
	.string	""
	.string	""
	.string	""
	.string	""
	.string	""
	.string	""
	.string	""
	.string	""
	.string	""
	.text
	.type	letters, @function
letters:
.LFB598:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 64
	mov	QWORD PTR -56[rbp], rdi
	mov	DWORD PTR -60[rbp], esi
	lea	rax, .LC0[rip]
	mov	rdi, rax
	call	load
	movaps	XMMWORD PTR -48[rbp], xmm0
	mov	rax, QWORD PTR -56[rbp]
	mov	rdi, rax
	call	load
	movdqa	xmm1, xmm0
	movdqa	xmm0, XMMWORD PTR -48[rbp]
	mov	eax, 4
	mov	edx, DWORD PTR -60[rbp]
	pcmpestri	xmm0, xmm1, 4
	pcmpestrm	xmm0, xmm1, 4
	movaps	XMMWORD PTR -32[rbp], xmm0
	movdqa	xmm0, XMMWORD PTR -32[rbp]
	movaps	XMMWORD PTR -16[rbp], xmm0
	movdqa	xmm0, XMMWORD PTR -16[rbp]
	movd	eax, xmm0
	movzx	eax, ax
	popcnt	eax, eax
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE598:
	.size	letters, .-letters
	.type	differ, @function
differ:
.LFB599:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 32
	mov	QWORD PTR -8[rbp], rdi
	mov	QWORD PTR -16[rbp], rsi
	mov	rax, QWORD PTR -16[rbp]
	mov	rdi, rax
	call	load
	movaps	XMMWORD PTR -32[rbp], xmm0
	mov	rax, QWORD PTR -8[rbp]
	mov	rdi, rax
	call	load
	mov	eax, 16
	mov	edx, 16
	movdqa	xmm1, XMMWORD PTR -32[rbp]
	pcmpestri	xmm0, xmm1, 24
	pcmpestrm	xmm0, xmm1, 24
	mov	eax, ecx
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE599:
	.size	differ, .-differ
	.section	.rodata
.LC1:
	.string	"same prefix: abd"
.LC2:
	.string	"same prefix: abc"
.LC3:
	.string	"abd"
.LC4:
	.string	"abc"
	.text
	.globl	main
	.type	main, @function
main:
.LFB600:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	lea	rax, text[rip]
	mov	rdi, rax
	call	length
	mov	rdi, rax
	call	print_num
	lea	rax, sets.1[rip]
	mov	rsi, rax
	lea	rax, text[rip]
	mov	rdi, rax
	call	find_any
	add	rax, 1
	mov	rdi, rax
	call	print_num
	lea	rax, sets.1[rip+16]
	mov	rsi, rax
	lea	rax, text[rip]
	mov	rdi, rax
	call	find_any
	add	rax, 1
	mov	rdi, rax
	call	print_num
	lea	rax, needles.0[rip]
	mov	rsi, rax
	lea	rax, text[rip]
	mov	rdi, rax
	call	find
	add	rax, 1
	mov	rdi, rax
	call	print_num
	lea	rax, needles.0[rip+16]
	mov	rsi, rax
	lea	rax, text[rip]
	mov	rdi, rax
	call	find
	add	rax, 1
	mov	rdi, rax
	call	print_num
	lea	rax, text[rip+4]
	mov	esi, 12
	mov	rdi, rax
	call	letters
	cdqe
	mov	rdi, rax
	call	print_num
	lea	rax, .LC1[rip]
	mov	rsi, rax
	lea	rax, .LC2[rip]
	mov	rdi, rax
	call	differ
	cdqe
	mov	rdi, rax
	call	print_num
	lea	rax, .LC3[rip]
	mov	rsi, rax
	lea	rax, .LC4[rip]
	mov	rdi, rax
	call	differ
	cmp	eax, 2
	jne	.L32
	mov	eax, 3
	jmp	.L34
.L32:
	mov	eax, 0
.L34:
	pop	rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE600:
	.size	main, .-main
	.section	.rodata
	.align 32
	.type	sets.1, @object
	.size	sets.1, 32
sets.1:
	.string	"xz"
	.zero	13
	.string	"!?"
	.zero	13
	.align 32
	.type	needles.0, @object
	.size	needles.0, 32
needles.0:
	.string	"lazy"
	.zero	11
	.string	"cat"
	.zero	12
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
