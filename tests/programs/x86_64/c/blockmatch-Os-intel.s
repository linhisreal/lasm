# exit: 4
	.file	"blockmatch.c"
	.intel_syntax noprefix
	.text
	.type	print_num, @function
print_num:
.LFB650:
	.cfi_startproc
	sub	rsp, 40
	.cfi_def_cfa_offset 48
	mov	ecx, 22
	mov	r9d, 10
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 24[rsp], rax
	xor	eax, eax
	mov	BYTE PTR 23[rsp], 10
.L2:
	mov	rax, rdi
	xor	edx, edx
	mov	r8, rcx
	mov	rsi, rsp
	div	r9
	add	edx, 48
	mov	BYTE PTR [rsp+rcx], dl
	mov	rdx, rdi
	dec	rcx
	mov	rdi, rax
	cmp	rdx, 9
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
	je	.L3
	call	__stack_chk_fail@PLT
.L3:
	add	rsp, 40
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE650:
	.size	print_num, .-print_num
	.section	.text.startup,"ax",@progbits
	.globl	main
	.type	main, @function
main:
.LFB651:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	xor	eax, eax
	or	ebp, -1
	push	rbx
	.cfi_def_cfa_offset 24
	.cfi_offset 3, -24
	xor	ebx, ebx
	push	rcx
	.cfi_def_cfa_offset 32
	movaps	xmm1, XMMWORD PTR .LC0[rip]
	lea	rcx, frame[rip]
.L9:
	movups	xmm0, XMMWORD PTR [rcx+rax]
	mpsadbw	xmm0, xmm1, 0
	phminposuw	xmm0, xmm0
	pextrw	edx, xmm0, 0
	cmp	edx, ebp
	jnb	.L8
	pextrw	ebx, xmm0, 1
	mov	ebp, edx
	add	ebx, eax
.L8:
	add	rax, 8
	cmp	rax, 56
	jne	.L9
	mov	edi, ebx
	call	print_num
	mov	edi, ebp
	call	print_num
	mov	eax, ebx
	pop	rdx
	.cfi_def_cfa_offset 24
	pop	rbx
	.cfi_def_cfa_offset 16
	and	eax, 7
	pop	rbp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE651:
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
