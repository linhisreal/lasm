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
	sub	rsp, 8
	.cfi_def_cfa_offset 16
	call	memcpy@PLT
	add	rsp, 8
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE4:
	.size	copy, .-copy
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"\n"
	.text
	.globl	main
	.type	main, @function
main:
.LFB5:
	.cfi_startproc
	endbr64
	sub	rsp, 152
	.cfi_def_cfa_offset 160
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 136[rsp], rax
	xor	eax, eax
	mov	rax, QWORD PTR shapes[rip+48]
	mov	rdi, rax
	mov	QWORD PTR 16[rsp], rax
	mov	rax, QWORD PTR shapes[rip+56]
	mov	QWORD PTR 24[rsp], rax
	movdqa	xmm0, XMMWORD PTR shapes[rip+64]
	movaps	XMMWORD PTR 32[rsp], xmm0
	movdqa	xmm1, XMMWORD PTR shapes[rip+80]
	movaps	XMMWORD PTR 48[rsp], xmm1
	mov	rsi, rax
	call	swap
	mov	QWORD PTR 16[rsp], rax
	mov	QWORD PTR 24[rsp], rdx
	mov	QWORD PTR 8[rsp], 48
	mov	rdx, QWORD PTR 8[rsp]
	lea	rsi, 16[rsp]
	lea	rdi, 64[rsp]
	call	copy
	imul	rdx, QWORD PTR 64[rsp], 1000
	mov	rax, QWORD PTR 72[rsp]
	lea	rax, [rax+rax*4]
	lea	rax, [rax+rax*4]
	lea	rdx, [rdx+rax*4]
	mov	rax, QWORD PTR 80[rsp]
	lea	rax, [rax+rax*4]
	lea	rcx, [rdx+rax*2]
	add	rcx, QWORD PTR 88[rsp]
	mov	BYTE PTR 135[rsp], 10
	mov	esi, 22
	movabs	r9, -3689348814741910323
.L5:
	mov	rax, rcx
	mul	r9
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	mov	rax, rcx
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR 112[rsp+rsi], al
	mov	rax, rcx
	mov	rcx, rdx
	mov	r8, rsi
	sub	rsi, 1
	cmp	rax, 9
	ja	.L5
	mov	edi, 1
	movsx	rax, r8d
	lea	rsi, 112[rsp+rax]
	mov	edx, 24
	sub	edx, r8d
	movsx	rdx, edx
	mov	rax, rdi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	lea	rsi, 96[rsp]
	mov	edx, 6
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
	jne	.L9
	mov	eax, 0
	add	rsp, 152
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L9:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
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
