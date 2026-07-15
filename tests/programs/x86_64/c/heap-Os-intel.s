	.file	"heap.c"
	.intel_syntax noprefix
	.text
	.type	print_num, @function
print_num:
.LFB2:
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
.LFE2:
	.size	print_num, .-print_num
	.type	sum, @function
sum:
.LFB6:
	.cfi_startproc
	xor	edx, edx
	xor	eax, eax
.L8:
	imul	eax, eax, 31
	movzx	ecx, BYTE PTR [rdi+rdx]
	inc	rdx
	add	eax, ecx
	cmp	rsi, rdx
	jne	.L8
	ret
	.cfi_endproc
.LFE6:
	.size	sum, .-sum
	.type	fill, @function
fill:
.LFB7:
	.cfi_startproc
	xor	ecx, ecx
	mov	r8b, 7
.L11:
	mov	eax, ecx
	imul	eax, r8d
	add	eax, edx
	mov	BYTE PTR [rdi+rcx], al
	inc	rcx
	cmp	rsi, rcx
	jne	.L11
	ret
	.cfi_endproc
.LFE7:
	.size	fill, .-fill
	.type	sys6.constprop.0, @function
sys6.constprop.0:
.LFB12:
	.cfi_startproc
	mov	rax, rdi
	mov	r10, r8
	mov	rdi, rsi
	mov	r8, r9
	mov	rsi, rdx
	xor	r9d, r9d
	mov	rdx, rcx
#APP
# 18 "heap.c" 1
	syscall
# 0 "" 2
#NO_APP
	ret
	.cfi_endproc
.LFE12:
	.size	sys6.constprop.0, .-sys6.constprop.0
	.type	map, @function
map:
.LFB4:
	.cfi_startproc
	mov	r8, rdx
	or	r9, -1
	mov	rdx, rsi
	mov	ecx, 3
	mov	rsi, rdi
	mov	edi, 9
	jmp	sys6.constprop.0
	.cfi_endproc
.LFE4:
	.size	map, .-map
	.section	.text.startup,"ax",@progbits
	.globl	main
	.type	main, @function
main:
.LFB11:
	.cfi_startproc
	endbr64
	push	r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	mov	edx, 34
	mov	esi, 12288
	xor	edi, edi
	push	r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	push	r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	mov	r13d, 1
	push	r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	mov	r12d, 11
	push	rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	xor	ebp, ebp
	push	rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	sub	rsp, 88
	.cfi_def_cfa_offset 144
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 72[rsp], rax
	xor	eax, eax
	call	map
	mov	rdi, rax
	mov	rbx, rax
	and	edi, 4095
	lea	r14, 4096[rbx]
	call	print_num
	mov	esi, 12288
	mov	rdi, rbx
	call	sum
	mov	edi, eax
	call	print_num
	mov	rdi, rbx
	mov	edx, 1
	mov	esi, 12288
	call	fill
	mov	rax, r12
	mov	rdi, r14
	mov	rsi, r13
	mov	rdx, rbp
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rdi, rax
	lea	r15, 1[rbx]
	call	print_num
	mov	edx, 50
	mov	esi, 4096
	mov	rdi, r14
	call	map
	sub	rax, rbx
	mov	rdi, rax
	call	print_num
	mov	esi, 12288
	mov	rdi, rbx
	call	sum
	mov	edi, eax
	call	print_num
	mov	edx, 1048610
	mov	esi, 4096
	mov	rdi, r14
	call	map
	mov	r14d, 4096
	neg	rax
	mov	rdi, rax
	call	print_num
	mov	edx, 50
	mov	esi, 4096
	mov	rdi, r15
	call	map
	neg	rax
	mov	rdi, rax
	call	print_num
	xor	esi, esi
	mov	edx, 34
	xor	edi, edi
	call	map
	neg	rax
	mov	rdi, rax
	call	print_num
	mov	edx, 32
	mov	esi, 4096
	xor	edi, edi
	call	map
	neg	rax
	mov	rdi, rax
	call	print_num
	mov	edx, 2
	mov	esi, 4096
	xor	edi, edi
	call	map
	neg	rax
	mov	rdi, rax
	call	print_num
	mov	rax, r12
	mov	rdi, r15
	mov	rsi, r14
	mov	rdx, rbp
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	neg	rax
	mov	rdi, rax
	call	print_num
	mov	rax, r12
	mov	rdi, rbx
	mov	rsi, rbp
	mov	rdx, rbp
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	neg	rax
	mov	r12d, 10
	mov	rdi, rax
	call	print_num
	mov	rax, r12
	mov	rdi, rbx
	mov	rsi, r14
	mov	rdx, r13
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rdi, rax
	call	print_num
	mov	edx, 3
	mov	rax, r12
	mov	rdi, rbx
	mov	rsi, r14
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	r13d, 12
	mov	rdi, rax
	call	print_num
	mov	rax, r13
	mov	rdi, rbp
	mov	rsi, rbp
	mov	rdx, rbp
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rdi, rax
	mov	r12, rax
	and	edi, 4095
	call	print_num
	mov	rax, r13
	mov	rsi, rbp
	mov	rdx, rbp
	lea	rdi, 10000[r12]
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	sub	rax, r12
	mov	rdi, rax
	call	print_num
	mov	esi, 10000
	mov	rdi, r12
	call	sum
	mov	edi, eax
	call	print_num
	mov	edx, 3
	mov	esi, 10000
	mov	rdi, r12
	call	fill
	call	sum
	mov	edi, eax
	call	print_num
	mov	rax, r13
	mov	rsi, rbp
	mov	rdx, rbp
	lea	rdi, 5000[r12]
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	sub	rax, r12
	mov	rdi, rax
	call	print_num
	mov	rax, r13
	mov	rsi, rbp
	mov	rdx, rbp
	lea	rdi, 20000[r12]
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	sub	rax, r12
	mov	rdi, rax
	call	print_num
	mov	esi, 5000
	mov	rdi, r12
	call	sum
	mov	edi, eax
	call	print_num
	lea	rdi, 8192[r12]
	mov	esi, 11808
	call	sum
	mov	edi, eax
	call	print_num
	mov	rax, r13
	mov	rdi, r14
	mov	rsi, rbp
	mov	rdx, rbp
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	sub	rax, r12
	mov	rdi, rax
	call	print_num
	mov	rax, r13
	mov	rdi, r12
	mov	rsi, rbp
	mov	rdx, rbp
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	sub	rax, r12
	lea	r14, unused[rip]
	xor	r12d, r12d
	mov	rdi, rax
	call	print_num
	lea	rdi, 8[rsp]
	mov	ecx, 16
	xor	eax, eax
	rep stosd
.L21:
	imul	eax, ebp, 37
	mov	ecx, 500
	lea	r13d, 0[rbp+rbp*4]
	and	r13d, 7
	cdq
	idiv	ecx
	mov	rax, QWORD PTR 8[rsp+r13*8]
	add	edx, 40
	movsx	r10, edx
	test	rax, rax
	je	.L16
	mov	rdx, QWORD PTR unused[rip]
	sub	rax, 16
	mov	QWORD PTR [rax], rdx
	mov	QWORD PTR unused[rip], rax
.L16:
	lea	r8, 15[r10]
	mov	r9, QWORD PTR unused[rip]
	mov	rax, r14
	and	r8, -16
.L17:
	test	r9, r9
	je	.L30
	cmp	r8, QWORD PTR 8[r9]
	jg	.L18
	mov	rdx, QWORD PTR [r9]
	add	r9, 16
	mov	QWORD PTR [rax], rdx
	jmp	.L19
.L18:
	mov	rax, r9
	mov	r9, QWORD PTR [r9]
	jmp	.L17
.L30:
	mov	eax, 12
	mov	rdi, r9
	mov	rsi, r9
	mov	rdx, r9
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	r15, rax
	lea	rdi, 16[r8+rax]
	mov	eax, 12
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	cmp	rdi, rax
	jne	.L19
	mov	QWORD PTR 8[r15], r8
	lea	r9, 16[r15]
.L19:
	mov	edx, ebp
	mov	rsi, r10
	mov	rdi, r9
	mov	QWORD PTR 8[rsp+r13*8], r9
	call	fill
	inc	ebp
	call	sum
	add	r12d, eax
	cmp	ebp, 400
	jne	.L21
	mov	edi, r12d
	xor	ebp, ebp
	xor	r12d, r12d
	mov	r13d, 11
	call	print_num
.L22:
	mov	edx, 33
	xor	edi, edi
	mov	esi, 100000
	call	map
	mov	esi, 100
	mov	r9, rax
	mov	rdi, rax
	call	sum
	lea	r11, 99000[r9]
	mov	esi, 1000
	mov	rdi, r11
	mov	r10d, eax
	call	sum
	mov	edx, r12d
	mov	rdi, r9
	mov	esi, 100
	add	r10d, eax
	call	fill
	mov	rdi, r11
	mov	esi, 1000
	call	fill
	mov	esi, 100000
	mov	rdi, r9
	call	sum
	xor	edx, edx
	add	r10d, eax
	mov	rax, r13
	add	ebp, r10d
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rdi, rax
	inc	r12d
	call	print_num
	cmp	r12d, 40
	jne	.L22
	mov	edi, ebp
	call	print_num
	xor	edi, edi
	mov	edx, 34
	mov	esi, 8192
	call	map
	mov	edx, 9
	mov	esi, 8192
	xor	r9d, r9d
	mov	rdi, rax
	call	fill
	mov	r8d, 1
	call	sum
	mov	ecx, 81920
	mov	edx, 8192
	mov	rsi, rdi
	mov	edi, 25
	mov	r12d, eax
	call	sys6.constprop.0
	mov	esi, 8192
	mov	rdi, rax
	mov	rbp, rax
	call	sum
	xor	edi, edi
	cmp	eax, r12d
	sete	dil
	call	print_num
	mov	esi, 73728
	lea	rdi, 8192[rbp]
	call	sum
	mov	edi, eax
	call	print_num
	mov	ecx, 4096
	xor	r9d, r9d
	xor	r8d, r8d
	mov	edx, 81920
	mov	rsi, rbp
	mov	edi, 25
	call	sys6.constprop.0
	sub	rax, rbp
	mov	rdi, rax
	call	print_num
	mov	esi, 4096
	mov	rdi, rbp
	call	sum
	mov	edi, eax
	call	print_num
	mov	rdi, rbx
	mov	esi, 12288
	call	sum
	mov	edi, eax
	call	print_num
	mov	rax, QWORD PTR 72[rsp]
	sub	rax, QWORD PTR fs:40
	je	.L23
	call	__stack_chk_fail@PLT
.L23:
	add	rsp, 88
	.cfi_def_cfa_offset 56
	xor	eax, eax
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
