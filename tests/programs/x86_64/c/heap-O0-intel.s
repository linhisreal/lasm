	.file	"heap.c"
	.intel_syntax noprefix
	.text
	.type	sys3, @function
sys3:
.LFB0:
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
.LFE0:
	.size	sys3, .-sys3
	.type	print, @function
print:
.LFB1:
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
.LFE1:
	.size	print, .-print
	.type	print_num, @function
print_num:
.LFB2:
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
.LFE2:
	.size	print_num, .-print_num
	.type	sys6, @function
sys6:
.LFB3:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	mov	QWORD PTR -24[rbp], rdi
	mov	QWORD PTR -32[rbp], rsi
	mov	QWORD PTR -40[rbp], rdx
	mov	QWORD PTR -48[rbp], rcx
	mov	QWORD PTR -56[rbp], r8
	mov	QWORD PTR -64[rbp], r9
	mov	r10, QWORD PTR -56[rbp]
	mov	r8, QWORD PTR -64[rbp]
	mov	r9, QWORD PTR 16[rbp]
	mov	rax, QWORD PTR -24[rbp]
	mov	rdi, QWORD PTR -32[rbp]
	mov	rsi, QWORD PTR -40[rbp]
	mov	rdx, QWORD PTR -48[rbp]
#APP
# 18 "heap.c" 1
	syscall
# 0 "" 2
#NO_APP
	mov	QWORD PTR -8[rbp], rax
	mov	rax, QWORD PTR -8[rbp]
	pop	rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE3:
	.size	sys6, .-sys6
	.type	map, @function
map:
.LFB4:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 24
	mov	QWORD PTR -8[rbp], rdi
	mov	QWORD PTR -16[rbp], rsi
	mov	QWORD PTR -24[rbp], rdx
	mov	rax, QWORD PTR -8[rbp]
	mov	rcx, QWORD PTR -24[rbp]
	mov	rdx, QWORD PTR -16[rbp]
	push	0
	mov	r9, -1
	mov	r8, rcx
	mov	ecx, 3
	mov	rsi, rax
	mov	edi, 9
	call	sys6
	add	rsp, 8
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4:
	.size	map, .-map
	.type	brk, @function
brk:
.LFB5:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 8
	mov	QWORD PTR -8[rbp], rdi
	mov	rax, QWORD PTR -8[rbp]
	mov	ecx, 0
	mov	edx, 0
	mov	rsi, rax
	mov	edi, 12
	call	sys3
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE5:
	.size	brk, .-brk
	.type	sum, @function
sum:
.LFB6:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	mov	QWORD PTR -24[rbp], rdi
	mov	QWORD PTR -32[rbp], rsi
	mov	DWORD PTR -12[rbp], 0
	mov	QWORD PTR -8[rbp], 0
	jmp	.L14
.L15:
	mov	edx, DWORD PTR -12[rbp]
	mov	eax, edx
	sal	eax, 5
	sub	eax, edx
	mov	ecx, eax
	mov	rdx, QWORD PTR -8[rbp]
	mov	rax, QWORD PTR -24[rbp]
	add	rax, rdx
	movzx	eax, BYTE PTR [rax]
	movzx	eax, al
	add	eax, ecx
	mov	DWORD PTR -12[rbp], eax
	add	QWORD PTR -8[rbp], 1
.L14:
	mov	rax, QWORD PTR -8[rbp]
	cmp	rax, QWORD PTR -32[rbp]
	jl	.L15
	mov	eax, DWORD PTR -12[rbp]
	pop	rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE6:
	.size	sum, .-sum
	.type	fill, @function
fill:
.LFB7:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	mov	QWORD PTR -24[rbp], rdi
	mov	QWORD PTR -32[rbp], rsi
	mov	DWORD PTR -36[rbp], edx
	mov	QWORD PTR -8[rbp], 0
	jmp	.L18
.L19:
	mov	eax, DWORD PTR -36[rbp]
	mov	ecx, eax
	mov	rax, QWORD PTR -8[rbp]
	mov	edx, eax
	mov	eax, edx
	sal	eax, 3
	sub	eax, edx
	add	ecx, eax
	mov	rdx, QWORD PTR -8[rbp]
	mov	rax, QWORD PTR -24[rbp]
	add	rax, rdx
	mov	edx, ecx
	mov	BYTE PTR [rax], dl
	add	QWORD PTR -8[rbp], 1
.L18:
	mov	rax, QWORD PTR -8[rbp]
	cmp	rax, QWORD PTR -32[rbp]
	jl	.L19
	nop
	nop
	pop	rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE7:
	.size	fill, .-fill
	.local	unused
	.comm	unused,8,8
	.type	take, @function
take:
.LFB8:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 40
	mov	QWORD PTR -40[rbp], rdi
	mov	rax, QWORD PTR -40[rbp]
	add	rax, 15
	and	rax, -16
	mov	QWORD PTR -40[rbp], rax
	lea	rax, unused[rip]
	mov	QWORD PTR -24[rbp], rax
	jmp	.L21
.L24:
	mov	rax, QWORD PTR -24[rbp]
	mov	rax, QWORD PTR [rax]
	mov	rax, QWORD PTR 8[rax]
	cmp	QWORD PTR -40[rbp], rax
	jg	.L22
	mov	rax, QWORD PTR -24[rbp]
	mov	rax, QWORD PTR [rax]
	mov	QWORD PTR -8[rbp], rax
	mov	rax, QWORD PTR -8[rbp]
	mov	rdx, QWORD PTR [rax]
	mov	rax, QWORD PTR -24[rbp]
	mov	QWORD PTR [rax], rdx
	mov	rax, QWORD PTR -8[rbp]
	add	rax, 16
	jmp	.L23
.L22:
	mov	rax, QWORD PTR -24[rbp]
	mov	rax, QWORD PTR [rax]
	mov	QWORD PTR -24[rbp], rax
.L21:
	mov	rax, QWORD PTR -24[rbp]
	mov	rax, QWORD PTR [rax]
	test	rax, rax
	jne	.L24
	mov	edi, 0
	call	brk
	mov	QWORD PTR -16[rbp], rax
	mov	rax, QWORD PTR -40[rbp]
	lea	rdx, 16[rax]
	mov	rax, QWORD PTR -16[rbp]
	add	rax, rdx
	mov	rdi, rax
	call	brk
	mov	rdx, QWORD PTR -40[rbp]
	lea	rcx, 16[rdx]
	mov	rdx, QWORD PTR -16[rbp]
	add	rdx, rcx
	cmp	rax, rdx
	je	.L25
	mov	eax, 0
	jmp	.L23
.L25:
	mov	rax, QWORD PTR -16[rbp]
	mov	rdx, QWORD PTR -40[rbp]
	mov	QWORD PTR 8[rax], rdx
	mov	rax, QWORD PTR -16[rbp]
	add	rax, 16
.L23:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE8:
	.size	take, .-take
	.type	give, @function
give:
.LFB9:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	mov	QWORD PTR -24[rbp], rdi
	mov	rax, QWORD PTR -24[rbp]
	sub	rax, 16
	mov	QWORD PTR -8[rbp], rax
	mov	rdx, QWORD PTR unused[rip]
	mov	rax, QWORD PTR -8[rbp]
	mov	QWORD PTR [rax], rdx
	mov	rax, QWORD PTR -8[rbp]
	mov	QWORD PTR unused[rip], rax
	nop
	pop	rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE9:
	.size	give, .-give
	.type	heap, @function
heap:
.LFB10:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 112
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR -8[rbp], rax
	xor	eax, eax
	mov	edi, 0
	call	brk
	mov	QWORD PTR -96[rbp], rax
	mov	rax, QWORD PTR -96[rbp]
	and	eax, 4095
	mov	rdi, rax
	call	print_num
	mov	rax, QWORD PTR -96[rbp]
	add	rax, 10000
	mov	rdi, rax
	call	brk
	sub	rax, QWORD PTR -96[rbp]
	mov	rdi, rax
	call	print_num
	mov	rax, QWORD PTR -96[rbp]
	mov	esi, 10000
	mov	rdi, rax
	call	sum
	mov	eax, eax
	mov	rdi, rax
	call	print_num
	mov	rax, QWORD PTR -96[rbp]
	mov	edx, 3
	mov	esi, 10000
	mov	rdi, rax
	call	fill
	mov	rax, QWORD PTR -96[rbp]
	mov	esi, 10000
	mov	rdi, rax
	call	sum
	mov	eax, eax
	mov	rdi, rax
	call	print_num
	mov	rax, QWORD PTR -96[rbp]
	add	rax, 5000
	mov	rdi, rax
	call	brk
	sub	rax, QWORD PTR -96[rbp]
	mov	rdi, rax
	call	print_num
	mov	rax, QWORD PTR -96[rbp]
	add	rax, 20000
	mov	rdi, rax
	call	brk
	sub	rax, QWORD PTR -96[rbp]
	mov	rdi, rax
	call	print_num
	mov	rax, QWORD PTR -96[rbp]
	mov	esi, 5000
	mov	rdi, rax
	call	sum
	mov	eax, eax
	mov	rdi, rax
	call	print_num
	mov	rax, QWORD PTR -96[rbp]
	add	rax, 8192
	mov	esi, 11808
	mov	rdi, rax
	call	sum
	mov	eax, eax
	mov	rdi, rax
	call	print_num
	mov	edi, 4096
	call	brk
	sub	rax, QWORD PTR -96[rbp]
	mov	rdi, rax
	call	print_num
	mov	rax, QWORD PTR -96[rbp]
	mov	rdi, rax
	call	brk
	sub	rax, QWORD PTR -96[rbp]
	mov	rdi, rax
	call	print_num
	mov	DWORD PTR -108[rbp], 0
	pxor	xmm0, xmm0
	movaps	XMMWORD PTR -80[rbp], xmm0
	movaps	XMMWORD PTR -64[rbp], xmm0
	movaps	XMMWORD PTR -48[rbp], xmm0
	movaps	XMMWORD PTR -32[rbp], xmm0
	mov	DWORD PTR -104[rbp], 0
	jmp	.L28
.L30:
	mov	edx, DWORD PTR -104[rbp]
	mov	eax, edx
	sal	eax, 2
	add	edx, eax
	mov	eax, edx
	sar	eax, 31
	shr	eax, 29
	add	edx, eax
	and	edx, 7
	sub	edx, eax
	mov	DWORD PTR -100[rbp], edx
	mov	edx, DWORD PTR -104[rbp]
	mov	eax, edx
	sal	eax, 3
	add	eax, edx
	sal	eax, 2
	add	edx, eax
	movsx	rax, edx
	imul	rax, rax, 274877907
	shr	rax, 32
	sar	eax, 5
	mov	ecx, edx
	sar	ecx, 31
	sub	eax, ecx
	imul	ecx, eax, 500
	mov	eax, edx
	sub	eax, ecx
	add	eax, 40
	cdqe
	mov	QWORD PTR -88[rbp], rax
	mov	eax, DWORD PTR -100[rbp]
	cdqe
	mov	rax, QWORD PTR -80[rbp+rax*8]
	test	rax, rax
	je	.L29
	mov	eax, DWORD PTR -100[rbp]
	cdqe
	mov	rax, QWORD PTR -80[rbp+rax*8]
	mov	rdi, rax
	call	give
.L29:
	mov	rax, QWORD PTR -88[rbp]
	mov	rdi, rax
	call	take
	mov	edx, DWORD PTR -100[rbp]
	movsx	rdx, edx
	mov	QWORD PTR -80[rbp+rdx*8], rax
	mov	eax, DWORD PTR -100[rbp]
	cdqe
	mov	rax, QWORD PTR -80[rbp+rax*8]
	mov	edx, DWORD PTR -104[rbp]
	mov	rcx, QWORD PTR -88[rbp]
	mov	rsi, rcx
	mov	rdi, rax
	call	fill
	mov	eax, DWORD PTR -100[rbp]
	cdqe
	mov	rax, QWORD PTR -80[rbp+rax*8]
	mov	rdx, QWORD PTR -88[rbp]
	mov	rsi, rdx
	mov	rdi, rax
	call	sum
	add	DWORD PTR -108[rbp], eax
	add	DWORD PTR -104[rbp], 1
.L28:
	cmp	DWORD PTR -104[rbp], 399
	jle	.L30
	mov	eax, DWORD PTR -108[rbp]
	mov	rdi, rax
	call	print_num
	nop
	mov	rax, QWORD PTR -8[rbp]
	sub	rax, QWORD PTR fs:40
	je	.L31
	call	__stack_chk_fail@PLT
.L31:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE10:
	.size	heap, .-heap
	.globl	main
	.type	main, @function
main:
.LFB11:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	push	rbx
	sub	rsp, 56
	.cfi_offset 3, -24
	mov	edx, 34
	mov	esi, 12288
	mov	edi, 0
	call	map
	mov	QWORD PTR -40[rbp], rax
	mov	rax, QWORD PTR -40[rbp]
	and	eax, 4095
	mov	rdi, rax
	call	print_num
	mov	rax, QWORD PTR -40[rbp]
	mov	esi, 12288
	mov	rdi, rax
	call	sum
	mov	eax, eax
	mov	rdi, rax
	call	print_num
	mov	rax, QWORD PTR -40[rbp]
	mov	edx, 1
	mov	esi, 12288
	mov	rdi, rax
	call	fill
	mov	rax, QWORD PTR -40[rbp]
	add	rax, 4096
	mov	ecx, 0
	mov	edx, 1
	mov	rsi, rax
	mov	edi, 11
	call	sys3
	mov	rdi, rax
	call	print_num
	mov	rax, QWORD PTR -40[rbp]
	add	rax, 4096
	mov	edx, 50
	mov	esi, 4096
	mov	rdi, rax
	call	map
	sub	rax, QWORD PTR -40[rbp]
	mov	rdi, rax
	call	print_num
	mov	rax, QWORD PTR -40[rbp]
	mov	esi, 12288
	mov	rdi, rax
	call	sum
	mov	eax, eax
	mov	rdi, rax
	call	print_num
	mov	rax, QWORD PTR -40[rbp]
	add	rax, 4096
	mov	edx, 1048610
	mov	esi, 4096
	mov	rdi, rax
	call	map
	neg	rax
	mov	rdi, rax
	call	print_num
	mov	rax, QWORD PTR -40[rbp]
	add	rax, 1
	mov	edx, 50
	mov	esi, 4096
	mov	rdi, rax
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
	mov	rax, QWORD PTR -40[rbp]
	add	rax, 1
	mov	ecx, 0
	mov	edx, 4096
	mov	rsi, rax
	mov	edi, 11
	call	sys3
	neg	rax
	mov	rdi, rax
	call	print_num
	mov	rax, QWORD PTR -40[rbp]
	mov	ecx, 0
	mov	edx, 0
	mov	rsi, rax
	mov	edi, 11
	call	sys3
	neg	rax
	mov	rdi, rax
	call	print_num
	mov	rax, QWORD PTR -40[rbp]
	mov	ecx, 1
	mov	edx, 4096
	mov	rsi, rax
	mov	edi, 10
	call	sys3
	mov	rdi, rax
	call	print_num
	mov	rax, QWORD PTR -40[rbp]
	mov	ecx, 3
	mov	edx, 4096
	mov	rsi, rax
	mov	edi, 10
	call	sys3
	mov	rdi, rax
	call	print_num
	call	heap
	mov	DWORD PTR -52[rbp], 0
	mov	DWORD PTR -48[rbp], 0
	jmp	.L33
.L34:
	mov	edx, 33
	mov	esi, 100000
	mov	edi, 0
	call	map
	mov	QWORD PTR -24[rbp], rax
	mov	rax, QWORD PTR -24[rbp]
	mov	esi, 100
	mov	rdi, rax
	call	sum
	mov	ebx, eax
	mov	rax, QWORD PTR -24[rbp]
	add	rax, 99000
	mov	esi, 1000
	mov	rdi, rax
	call	sum
	add	eax, ebx
	add	DWORD PTR -52[rbp], eax
	mov	edx, DWORD PTR -48[rbp]
	mov	rax, QWORD PTR -24[rbp]
	mov	esi, 100
	mov	rdi, rax
	call	fill
	mov	rax, QWORD PTR -24[rbp]
	lea	rcx, 99000[rax]
	mov	eax, DWORD PTR -48[rbp]
	mov	edx, eax
	mov	esi, 1000
	mov	rdi, rcx
	call	fill
	mov	rax, QWORD PTR -24[rbp]
	mov	esi, 100000
	mov	rdi, rax
	call	sum
	add	DWORD PTR -52[rbp], eax
	mov	rax, QWORD PTR -24[rbp]
	mov	ecx, 0
	mov	edx, 100000
	mov	rsi, rax
	mov	edi, 11
	call	sys3
	mov	rdi, rax
	call	print_num
	add	DWORD PTR -48[rbp], 1
.L33:
	cmp	DWORD PTR -48[rbp], 39
	jle	.L34
	mov	eax, DWORD PTR -52[rbp]
	mov	rdi, rax
	call	print_num
	mov	edx, 34
	mov	esi, 8192
	mov	edi, 0
	call	map
	mov	QWORD PTR -32[rbp], rax
	mov	rax, QWORD PTR -32[rbp]
	mov	edx, 9
	mov	esi, 8192
	mov	rdi, rax
	call	fill
	mov	rax, QWORD PTR -32[rbp]
	mov	esi, 8192
	mov	rdi, rax
	call	sum
	mov	DWORD PTR -44[rbp], eax
	mov	rax, QWORD PTR -32[rbp]
	sub	rsp, 8
	push	0
	mov	r9d, 0
	mov	r8d, 1
	mov	ecx, 81920
	mov	edx, 8192
	mov	rsi, rax
	mov	edi, 25
	call	sys6
	add	rsp, 16
	mov	QWORD PTR -32[rbp], rax
	mov	rax, QWORD PTR -32[rbp]
	mov	esi, 8192
	mov	rdi, rax
	call	sum
	cmp	DWORD PTR -44[rbp], eax
	sete	al
	movzx	eax, al
	mov	rdi, rax
	call	print_num
	mov	rax, QWORD PTR -32[rbp]
	add	rax, 8192
	mov	esi, 73728
	mov	rdi, rax
	call	sum
	mov	eax, eax
	mov	rdi, rax
	call	print_num
	mov	rax, QWORD PTR -32[rbp]
	sub	rsp, 8
	push	0
	mov	r9d, 0
	mov	r8d, 0
	mov	ecx, 4096
	mov	edx, 81920
	mov	rsi, rax
	mov	edi, 25
	call	sys6
	add	rsp, 16
	sub	rax, QWORD PTR -32[rbp]
	mov	rdi, rax
	call	print_num
	mov	rax, QWORD PTR -32[rbp]
	mov	esi, 4096
	mov	rdi, rax
	call	sum
	mov	eax, eax
	mov	rdi, rax
	call	print_num
	mov	rax, QWORD PTR -40[rbp]
	mov	esi, 12288
	mov	rdi, rax
	call	sum
	mov	eax, eax
	mov	rdi, rax
	call	print_num
	mov	eax, 0
	mov	rbx, QWORD PTR -8[rbp]
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE11:
	.size	main, .-main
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
