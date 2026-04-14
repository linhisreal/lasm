# exit: 0
	.file	"structs.c"
	.intel_syntax noprefix
	.text
	.p2align 4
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
	.p2align 4
	.type	copy, @function
copy:
.LFB4:
	.cfi_startproc
	jmp	memcpy@PLT
	.cfi_endproc
.LFE4:
	.size	copy, .-copy
	.section	.rodata.str1.1,"aMS",@progbits,1
.LC0:
	.string	"\n"
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB5:
	.cfi_startproc
	endbr64
	sub	rsp, 152
	.cfi_def_cfa_offset 160
	movdqa	xmm0, XMMWORD PTR shapes[rip+48]
	mov	rdi, QWORD PTR shapes[rip+48]
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 136[rsp], rax
	xor	eax, eax
	movdqa	xmm1, XMMWORD PTR shapes[rip+64]
	movdqa	xmm2, XMMWORD PTR shapes[rip+80]
	movaps	XMMWORD PTR 16[rsp], xmm0
	mov	rsi, QWORD PTR 24[rsp]
	movaps	XMMWORD PTR 32[rsp], xmm1
	movaps	XMMWORD PTR 48[rsp], xmm2
	call	swap
	lea	rsi, 16[rsp]
	lea	rdi, 64[rsp]
	mov	QWORD PTR 8[rsp], 48
	mov	QWORD PTR 24[rsp], rdx
	mov	rdx, QWORD PTR 8[rsp]
	mov	QWORD PTR 16[rsp], rax
	call	copy
	mov	rax, QWORD PTR 72[rsp]
	mov	edi, 22
	imul	rdx, QWORD PTR 64[rsp], 1000
	mov	BYTE PTR 135[rsp], 10
	lea	rsi, 112[rsp]
	movabs	r9, -3689348814741910323
	lea	rax, [rax+rax*4]
	lea	rax, [rax+rax*4]
	lea	rdx, [rdx+rax*4]
	mov	rax, QWORD PTR 80[rsp]
	lea	rax, [rax+rax*4]
	lea	rcx, [rdx+rax*2]
	add	rcx, QWORD PTR 88[rsp]
	.p2align 4,,10
	.p2align 3
.L5:
	mov	rax, rcx
	mul	r9
	mov	rax, rcx
	shr	rdx, 3
	lea	r8, [rdx+rdx*4]
	add	r8, r8
	sub	rax, r8
	mov	r8, rdi
	add	eax, 48
	mov	BYTE PTR [rsi+rdi], al
	mov	rax, rcx
	sub	rdi, 1
	mov	rcx, rdx
	cmp	rax, 9
	ja	.L5
	mov	edx, 24
	movsx	rax, r8d
	mov	edi, 1
	sub	edx, r8d
	add	rsi, rax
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
	jne	.L9
	xor	eax, eax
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
