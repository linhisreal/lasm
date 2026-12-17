# exit: 0
	.file	"structs.c"
	.intel_syntax noprefix
	.text
	.type	swap, @function
swap:
.LFB3:
	.cfi_startproc
	mov	rdx, rdi
	mov	rax, rsi
	ret
	.cfi_endproc
.LFE3:
	.size	swap, .-swap
	.type	copy, @function
copy:
.LFB4:
	.cfi_startproc
	mov	rcx, rdx
	rep movsb
	ret
	.cfi_endproc
.LFE4:
	.size	copy, .-copy
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"\n"
	.section	.text.startup,"ax",@progbits
	.globl	main
	.type	main, @function
main:
.LFB5:
	.cfi_startproc
	endbr64
	sub	rsp, 152
	.cfi_def_cfa_offset 160
	lea	rsi, shapes[rip+48]
	mov	ecx, 12
	mov	r8d, 10
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 136[rsp], rax
	xor	eax, eax
	lea	rdi, 16[rsp]
	rep movsd
	mov	rdi, QWORD PTR 16[rsp]
	mov	rsi, QWORD PTR 24[rsp]
	call	swap
	lea	rdi, 64[rsp]
	lea	rsi, 16[rsp]
	mov	QWORD PTR 8[rsp], 48
	mov	QWORD PTR 24[rsp], rdx
	mov	rdx, QWORD PTR 8[rsp]
	mov	QWORD PTR 16[rsp], rax
	call	copy
	imul	rax, QWORD PTR 72[rsp], 100
	mov	edi, 22
	mov	BYTE PTR 135[rsp], 10
	imul	rcx, QWORD PTR 64[rsp], 1000
	add	rcx, rax
	imul	rax, QWORD PTR 80[rsp], 10
	add	rcx, rax
	add	rcx, QWORD PTR 88[rsp]
.L4:
	mov	rax, rcx
	xor	edx, edx
	lea	rsi, 112[rsp]
	div	r8
	add	edx, 48
	mov	BYTE PTR 112[rsp+rdi], dl
	mov	rdx, rcx
	mov	rcx, rax
	mov	rax, rdi
	dec	rdi
	cmp	rdx, 9
	ja	.L4
	movsx	rdx, eax
	mov	edi, 1
	add	rsi, rdx
	mov	edx, 24
	sub	edx, eax
	mov	rax, rdi
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	edx, 6
	lea	rsi, 96[rsp]
	mov	rax, rdi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	lea	rsi, .LC0[rip]
	mov	rax, rdi
	mov	rdx, rdi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rax, QWORD PTR 136[rsp]
	sub	rax, QWORD PTR fs:40
	je	.L5
	call	__stack_chk_fail@PLT
.L5:
	xor	eax, eax
	add	rsp, 152
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE5:
	.size	main, .-main
	.section	.rodata
	.align 32
	.type	shapes, @object
	.size	shapes, 96
shapes:
	.quad	1
	.quad	2
	.quad	3
	.quad	4
	.string	"first"
	.zero	10
	.quad	5
	.quad	6
	.quad	7
	.quad	8
	.string	"second"
	.zero	9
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
