# exit: 4
	.file	"blockmatch.c"
	.intel_syntax noprefix
	.text
	.p2align 4
	.type	print_num, @function
print_num:
.LFB655:
	.cfi_startproc
	sub	rsp, 40
	.cfi_def_cfa_offset 48
	mov	rcx, rdi
	movabs	r9, -3689348814741910323
	mov	edi, 22
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 24[rsp], rax
	xor	eax, eax
	mov	BYTE PTR 23[rsp], 10
	mov	rsi, rsp
	.p2align 4,,10
	.p2align 3
.L2:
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
	ja	.L2
	movsx	rdx, r8d
	mov	eax, 1
	add	rsi, rdx
	mov	edx, 24
	mov	rdi, rax
	sub	edx, r8d
	movsx	rdx, edx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rax, QWORD PTR 24[rsp]
	sub	rax, QWORD PTR fs:40
	jne	.L7
	add	rsp, 40
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L7:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE655:
	.size	print_num, .-print_num
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB656:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	xor	edx, edx
	mov	ebp, -1
	lea	rsi, frame[rip]
	push	rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	xor	ebx, ebx
	sub	rsp, 8
	.cfi_def_cfa_offset 32
	movdqa	xmm1, XMMWORD PTR .LC0[rip]
	.p2align 4,,10
	.p2align 3
.L10:
	movdqu	xmm0, XMMWORD PTR [rsi+rdx]
	mpsadbw	xmm0, xmm1, 0
	phminposuw	xmm0, xmm0
	pextrw	ecx, xmm0, 0
	cmp	ecx, ebp
	jnb	.L9
	pextrw	eax, xmm0, 1
	mov	ebp, ecx
	lea	ebx, [rax+rdx]
.L9:
	add	rdx, 8
	cmp	rdx, 56
	jne	.L10
	mov	edi, ebx
	call	print_num
	mov	edi, ebp
	call	print_num
	mov	eax, ebx
	add	rsp, 8
	.cfi_def_cfa_offset 24
	and	eax, 7
	pop	rbx
	.cfi_def_cfa_offset 16
	pop	rbp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE656:
	.size	main, .-main
	.section	.rodata
	.align 32
	.type	frame, @object
	.size	frame, 64
frame:
	.ascii	"\f\310%[\005\214B\022\372\003M\201,\276\b=c\027\264\007\227 "
	.ascii	"\322X\016\2527\357\002xI.\205\t\336@\021e\365\036\236Q\006\305"
	.ascii	"1q\032\246G\353\004\217:\275\013a\326#|O\242\001\3174"
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC0:
	.byte	-108
	.byte	35
	.byte	-46
	.byte	84
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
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
