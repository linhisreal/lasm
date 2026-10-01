	.file	"heap.c"
	.intel_syntax noprefix
	.text
	.type	print_num, @function
print_num:
.LFB2:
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
.LFE2:
	.size	print_num, .-print_num
	.type	sys6, @function
sys6:
.LFB3:
	.cfi_startproc
	mov	rax, rdi
	mov	rdi, rsi
	mov	rsi, rdx
	mov	rdx, rcx
	mov	r10, r8
	mov	r8, r9
	mov	r9, QWORD PTR 8[rsp]
#APP
# 18 "heap.c" 1
	syscall
# 0 "" 2
#NO_APP
	ret
	.cfi_endproc
.LFE3:
	.size	sys6, .-sys6
	.type	map, @function
map:
.LFB4:
	.cfi_startproc
	mov	r8, rdx
	push	0
	.cfi_def_cfa_offset 16
	mov	r9, -1
	mov	ecx, 3
	mov	rdx, rsi
	mov	rsi, rdi
	mov	edi, 9
	call	sys6
	add	rsp, 8
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE4:
	.size	map, .-map
	.type	sum, @function
sum:
.LFB6:
	.cfi_startproc
	test	rsi, rsi
	jle	.L12
	mov	rdx, rdi
	add	rdi, rsi
	mov	eax, 0
.L11:
	mov	ecx, eax
	sal	ecx, 5
	sub	ecx, eax
	movzx	eax, BYTE PTR [rdx]
	add	eax, ecx
	add	rdx, 1
	cmp	rdx, rdi
	jne	.L11
	ret
.L12:
	mov	eax, 0
	ret
	.cfi_endproc
.LFE6:
	.size	sum, .-sum
	.type	fill, @function
fill:
.LFB7:
	.cfi_startproc
	test	rsi, rsi
	jle	.L14
	mov	rax, rdi
	add	rdi, rsi
.L16:
	mov	BYTE PTR [rax], dl
	add	edx, 7
	add	rax, 1
	cmp	rax, rdi
	jne	.L16
.L14:
	ret
	.cfi_endproc
.LFE7:
	.size	fill, .-fill
	.globl	main
	.type	main, @function
main:
.LFB11:
	.cfi_startproc
	endbr64
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sub	rsp, 120
	.cfi_def_cfa_offset 176
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 104[rsp], rax
	xor	eax, eax
	mov	edx, 34
	mov	esi, 12288
	mov	edi, 0
	call	map
	mov	r15, rax
	mov	rdi, rax
	and	edi, 4095
	call	print_num
	mov	esi, 12288
	mov	rdi, r15
	call	sum
	mov	edi, eax
	call	print_num
	mov	edx, 1
	mov	esi, 12288
	mov	rdi, r15
	call	fill
	mov	ebp, 11
	lea	r13, 4096[r15]
	mov	r12d, 1
	mov	ebx, 0
	mov	rax, rbp
	mov	rdi, r13
	mov	rsi, r12
	mov	rdx, rbx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rdi, rax
	call	print_num
	mov	edx, 50
	mov	esi, 4096
	mov	rdi, r13
	call	map
	sub	rax, r15
	mov	rdi, rax
	call	print_num
	mov	esi, 12288
	mov	rdi, r15
	call	sum
	mov	edi, eax
	call	print_num
	mov	edx, 1048610
	mov	esi, 4096
	mov	rdi, r13
	call	map
	neg	rax
	mov	rdi, rax
	call	print_num
	lea	r14, 1[r15]
	mov	edx, 50
	mov	esi, 4096
	mov	rdi, r14
	call	map
	neg	rax
	mov	rdi, rax
	call	print_num
	mov	edx, 34
	mov	esi, 0
	mov	edi, 0
	call	map
	neg	rax
	mov	rdi, rax
	call	print_num
	mov	edx, 32
	mov	esi, 4096
	mov	edi, 0
	call	map
	neg	rax
	mov	rdi, rax
	call	print_num
	mov	edx, 2
	mov	esi, 4096
	mov	edi, 0
	call	map
	neg	rax
	mov	rdi, rax
	call	print_num
	mov	r13d, 4096
	mov	rax, rbp
	mov	rdi, r14
	mov	rsi, r13
	mov	rdx, rbx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	neg	rax
	mov	rdi, rax
	call	print_num
	mov	rax, rbp
	mov	QWORD PTR 8[rsp], r15
	mov	rdi, r15
	mov	rsi, rbx
	mov	rdx, rbx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	neg	rax
	mov	rdi, rax
	call	print_num
	mov	ebp, 10
	mov	rax, rbp
	mov	rdi, QWORD PTR 8[rsp]
	mov	rsi, r13
	mov	rdx, r12
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rdi, rax
	call	print_num
	mov	edx, 3
	mov	rax, rbp
	mov	rdi, QWORD PTR 8[rsp]
	mov	rsi, r13
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rdi, rax
	call	print_num
	mov	r12d, 12
	mov	rax, r12
	mov	rdi, rbx
	mov	rsi, rbx
	mov	rdx, rbx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rbp, rax
	mov	rdi, rax
	and	edi, 4095
	call	print_num
	lea	rdi, 10000[rbp]
	mov	rax, r12
	mov	rsi, rbx
	mov	rdx, rbx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	sub	rax, rbp
	mov	rdi, rax
	call	print_num
	mov	esi, 10000
	mov	rdi, rbp
	call	sum
	mov	edi, eax
	call	print_num
	mov	edx, 3
	mov	esi, 10000
	mov	rdi, rbp
	call	fill
	mov	esi, 10000
	mov	rdi, rbp
	call	sum
	mov	edi, eax
	call	print_num
	lea	rdi, 5000[rbp]
	mov	rax, r12
	mov	rsi, rbx
	mov	rdx, rbx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	sub	rax, rbp
	mov	rdi, rax
	call	print_num
	lea	rdi, 20000[rbp]
	mov	rax, r12
	mov	rsi, rbx
	mov	rdx, rbx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	sub	rax, rbp
	mov	rdi, rax
	call	print_num
	mov	esi, 5000
	mov	rdi, rbp
	call	sum
	mov	edi, eax
	call	print_num
	lea	rdi, 8192[rbp]
	mov	esi, 11808
	call	sum
	mov	edi, eax
	call	print_num
	mov	rax, r12
	mov	rdi, r13
	mov	rsi, rbx
	mov	rdx, rbx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	sub	rax, rbp
	mov	rdi, rax
	call	print_num
	mov	rax, r12
	mov	rdi, rbp
	mov	rsi, rbx
	mov	rdx, rbx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	sub	rax, rbp
	mov	rdi, rax
	call	print_num
	pxor	xmm0, xmm0
	movaps	XMMWORD PTR 16[rsp], xmm0
	movaps	XMMWORD PTR 32[rsp], xmm0
	movaps	XMMWORD PTR 48[rsp], xmm0
	movaps	XMMWORD PTR 64[rsp], xmm0
	mov	r12d, 0
	mov	ebp, 0
	lea	r13, unused[rip]
	jmp	.L25
.L19:
	lea	r9, 15[rbx]
	and	r9, -16
	mov	rax, QWORD PTR unused[rip]
	test	rax, rax
	jne	.L20
	jmp	.L21
.L36:
	mov	rcx, QWORD PTR [rax]
	mov	QWORD PTR [rdx], rcx
	lea	r14, 16[rax]
.L23:
	movsx	r8, r8d
	mov	QWORD PTR 16[rsp+r8*8], r14
	mov	edx, ebp
	mov	rsi, rbx
	mov	rdi, r14
	call	fill
	mov	rsi, rbx
	mov	rdi, r14
	call	sum
	add	r12d, eax
	add	ebp, 1
	cmp	ebp, 400
	je	.L35
.L25:
	lea	r8d, 0[rbp+rbp*4]
	mov	eax, r8d
	sar	eax, 31
	shr	eax, 29
	add	r8d, eax
	and	r8d, 7
	sub	r8d, eax
	lea	eax, 0[rbp+rbp*8]
	lea	ebx, 0[rbp+rax*4]
	movsx	rax, ebx
	imul	rax, rax, 274877907
	sar	rax, 37
	mov	edx, ebx
	sar	edx, 31
	sub	eax, edx
	imul	eax, eax, 500
	sub	ebx, eax
	add	ebx, 40
	movsx	rbx, ebx
	movsx	rax, r8d
	mov	rax, QWORD PTR 16[rsp+rax*8]
	test	rax, rax
	je	.L19
	mov	rdx, QWORD PTR unused[rip]
	mov	QWORD PTR -16[rax], rdx
	sub	rax, 16
	mov	QWORD PTR unused[rip], rax
	lea	r9, 15[rbx]
	and	r9, -16
.L20:
	mov	rdx, r13
.L24:
	cmp	r9, QWORD PTR 8[rax]
	jle	.L36
	mov	rdx, rax
	mov	rax, QWORD PTR [rax]
	test	rax, rax
	jne	.L24
.L21:
	mov	r14d, 12
	mov	edx, 0
	mov	rax, r14
	mov	rdi, rdx
	mov	rsi, rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	r10, rax
	lea	rdi, 16[r9+rax]
	mov	rax, r14
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	r14d, 0
	cmp	rdi, rax
	jne	.L23
	mov	QWORD PTR 8[r10], r9
	lea	r14, 16[r10]
	jmp	.L23
.L35:
	mov	edi, r12d
	call	print_num
	mov	r13d, 0
	mov	r14d, 0
	movabs	rbx, -3689348814741910323
.L27:
	mov	edx, 33
	mov	esi, 100000
	mov	edi, 0
	call	map
	mov	rbp, rax
	mov	esi, 100
	mov	rdi, rax
	call	sum
	mov	r12d, eax
	lea	r15, 99000[rbp]
	mov	esi, 1000
	mov	rdi, r15
	call	sum
	mov	edx, eax
	lea	eax, [r12+r14]
	lea	r14d, [rdx+rax]
	mov	edx, r13d
	mov	esi, 100
	mov	rdi, rbp
	call	fill
	mov	edx, r13d
	mov	esi, 1000
	mov	rdi, r15
	call	fill
	mov	esi, 100000
	mov	rdi, rbp
	call	sum
	add	r14d, eax
	mov	eax, 11
	mov	esi, 100000
	mov	edx, 0
	mov	rdi, rbp
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rcx, rax
	mov	BYTE PTR 103[rsp], 10
	mov	esi, 22
.L26:
	mov	rax, rcx
	mul	rbx
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	mov	rax, rcx
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR 80[rsp+rsi], al
	mov	rax, rcx
	mov	rcx, rdx
	mov	r8, rsi
	sub	rsi, 1
	cmp	rax, 9
	ja	.L26
	mov	eax, 1
	movsx	rdx, r8d
	lea	rsi, 80[rsp+rdx]
	mov	edx, 24
	sub	edx, r8d
	movsx	rdx, edx
	mov	rdi, rax
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	add	r13d, 1
	cmp	r13d, 40
	jne	.L27
	mov	edi, r14d
	call	print_num
	mov	edx, 34
	mov	esi, 8192
	mov	edi, 0
	call	map
	mov	rbx, rax
	mov	edx, 9
	mov	esi, 8192
	mov	rdi, rax
	call	fill
	mov	esi, 8192
	mov	rdi, rbx
	call	sum
	mov	ebp, eax
	sub	rsp, 8
	.cfi_def_cfa_offset 184
	push	0
	.cfi_def_cfa_offset 192
	mov	r9d, 0
	mov	r8d, 1
	mov	ecx, 81920
	mov	edx, 8192
	mov	rsi, rbx
	mov	edi, 25
	call	sys6
	mov	rbx, rax
	mov	esi, 8192
	mov	rdi, rax
	call	sum
	cmp	eax, ebp
	sete	dil
	movzx	edi, dil
	call	print_num
	lea	rdi, 8192[rbx]
	mov	esi, 73728
	call	sum
	mov	edi, eax
	call	print_num
	mov	QWORD PTR [rsp], 0
	mov	r9d, 0
	mov	r8d, 0
	mov	ecx, 4096
	mov	edx, 81920
	mov	rsi, rbx
	mov	edi, 25
	call	sys6
	sub	rax, rbx
	mov	rdi, rax
	call	print_num
	mov	esi, 4096
	mov	rdi, rbx
	call	sum
	mov	edi, eax
	call	print_num
	mov	esi, 12288
	mov	rdi, QWORD PTR 24[rsp]
	call	sum
	mov	edi, eax
	call	print_num
	add	rsp, 16
	.cfi_def_cfa_offset 176
	mov	rax, QWORD PTR 104[rsp]
	sub	rax, QWORD PTR fs:40
	jne	.L37
	mov	eax, 0
	add	rsp, 120
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	pop	rbx
	.cfi_def_cfa_offset 48
	pop	rbp
	.cfi_def_cfa_offset 40
	pop	r12
	.cfi_def_cfa_offset 32
	pop	r13
	.cfi_def_cfa_offset 24
	pop	r14
	.cfi_def_cfa_offset 16
	pop	r15
	.cfi_def_cfa_offset 8
	ret
.L37:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE11:
	.size	main, .-main
	.local	unused
	.comm	unused,8,8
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
