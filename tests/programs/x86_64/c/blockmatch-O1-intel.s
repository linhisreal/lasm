# exit: 4
	.file	"blockmatch.c"
	.intel_syntax noprefix
	.text
	.type	print_num, @function
print_num:
.LFB655:
	.cfi_startproc
	sub	rsp, 40
	.cfi_def_cfa_offset 48
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 24[rsp], rax
	xor	eax, eax
	mov	BYTE PTR 23[rsp], 10
	mov	ecx, 22
	movabs	r9, -3689348814741910323
.L2:
	mov	rax, rdi
	mul	r9
	shr	rdx, 3
	lea	rsi, [rdx+rdx*4]
	add	rsi, rsi
	mov	rax, rdi
	sub	rax, rsi
	add	eax, 48
	mov	BYTE PTR [rsp+rcx], al
	mov	rax, rdi
	mov	rdi, rdx
	mov	r8, rcx
	sub	rcx, 1
	cmp	rax, 9
	ja	.L2
	mov	eax, 1
	movsx	rdx, r8d
	lea	rsi, [rsp+rdx]
	mov	edx, 24
	sub	edx, r8d
	movsx	rdx, edx
	mov	rdi, rax
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rax, QWORD PTR 24[rsp]
	sub	rax, QWORD PTR fs:40
	jne	.L6
	add	rsp, 40
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L6:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE655:
	.size	print_num, .-print_num
	.globl	main
	.type	main, @function
main:
.LFB656:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	push	rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	sub	rsp, 8
	.cfi_def_cfa_offset 32
	mov	edx, 0
	mov	ebp, 0
	mov	ebx, -1
	lea	rsi, frame[rip]
	movdqa	xmm1, XMMWORD PTR .LC0[rip]
	jmp	.L9
.L8:
	add	rdx, 8
	cmp	rdx, 56
	je	.L12
.L9:
	movdqu	xmm0, XMMWORD PTR [rsi+rdx]
	mpsadbw	xmm0, xmm1, 0
	phminposuw	xmm0, xmm0
	pextrw	ecx, xmm0, 0
	cmp	ecx, ebx
	jnb	.L8
	pextrw	eax, xmm0, 1
	lea	ebp, [rax+rdx]
	mov	ebx, ecx
	jmp	.L8
.L12:
	mov	edi, ebp
	call	print_num
	mov	edi, ebx
	call	print_num
	mov	eax, ebp
	and	eax, 7
	add	rsp, 8
	.cfi_def_cfa_offset 24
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
