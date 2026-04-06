# exit: 0
	.file	"bits.c"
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
	.data
	.align 32
	.type	values, @object
	.size	values, 48
values:
	.quad	0
	.quad	1
	.quad	-9223372036854775808
	.quad	-81985529216486896
	.quad	67553994410561280
	.quad	4294967295
	.align 16
	.type	small, @object
	.size	small, 20
small:
	.long	0
	.long	1
	.long	-2147483648
	.long	305419896
	.long	61680
	.align 8
	.type	h, @object
	.size	h, 8
h:
	.quad	1469598103934665603
	.text
	.type	mix, @function
mix:
.LFB3:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	mov	QWORD PTR -8[rbp], rdi
	mov	rax, QWORD PTR h[rip]
	xor	rax, QWORD PTR -8[rbp]
	movabs	rdx, 1099511628211
	imul	rax, rdx
	mov	QWORD PTR h[rip], rax
	nop
	pop	rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE3:
	.size	mix, .-mix
	.type	rotr, @function
rotr:
.LFB4:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	mov	QWORD PTR -8[rbp], rdi
	mov	DWORD PTR -12[rbp], esi
	mov	eax, DWORD PTR -12[rbp]
	mov	rdx, QWORD PTR -8[rbp]
	mov	ecx, eax
	ror	rdx, cl
	mov	rax, rdx
	pop	rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4:
	.size	rotr, .-rotr
	.globl	main
	.type	main, @function
main:
.LFB5:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	push	rbx
	sub	rsp, 88
	.cfi_offset 3, -24
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR -24[rbp], rax
	xor	eax, eax
	mov	DWORD PTR -84[rbp], 6
	mov	DWORD PTR -88[rbp], 0
	jmp	.L11
.L19:
	mov	eax, DWORD PTR -88[rbp]
	cdqe
	lea	rdx, 0[0+rax*8]
	lea	rax, values[rip]
	mov	rax, QWORD PTR [rdx+rax]
	mov	QWORD PTR -64[rbp], rax
	mov	eax, DWORD PTR -88[rbp]
	add	eax, 1
	cdq
	idiv	DWORD PTR -84[rbp]
	mov	eax, edx
	cdqe
	lea	rdx, 0[0+rax*8]
	lea	rax, values[rip]
	mov	rax, QWORD PTR [rdx+rax]
	mov	QWORD PTR -56[rbp], rax
	mov	ecx, DWORD PTR -88[rbp]
	movsx	rax, ecx
	imul	rax, rax, 1717986919
	shr	rax, 32
	mov	edx, eax
	sar	edx
	mov	eax, ecx
	sar	eax, 31
	sub	edx, eax
	mov	eax, edx
	sal	eax, 2
	add	eax, edx
	sub	ecx, eax
	mov	edx, ecx
	movsx	rax, edx
	lea	rdx, 0[0+rax*4]
	lea	rax, small[rip]
	mov	eax, DWORD PTR [rdx+rax]
	mov	DWORD PTR -80[rbp], eax
	mov	rax, QWORD PTR -56[rbp]
	and	eax, 63
	mov	DWORD PTR -76[rbp], eax
	cmp	QWORD PTR -64[rbp], 0
	je	.L12
	xor	eax, eax
	lzcnt	rax, QWORD PTR -64[rbp]
	cdqe
	jmp	.L13
.L12:
	mov	eax, 64
.L13:
	mov	rdi, rax
	call	mix
	cmp	QWORD PTR -64[rbp], 0
	je	.L14
	xor	eax, eax
	tzcnt	rax, QWORD PTR -64[rbp]
	cdqe
	jmp	.L15
.L14:
	mov	eax, 64
.L15:
	mov	rdi, rax
	call	mix
	cmp	DWORD PTR -80[rbp], 0
	je	.L16
	xor	eax, eax
	lzcnt	eax, DWORD PTR -80[rbp]
	cdqe
	jmp	.L17
.L16:
	mov	eax, 32
.L17:
	mov	rdi, rax
	call	mix
	mov	rax, QWORD PTR -64[rbp]
	not	rax
	and	rax, QWORD PTR -56[rbp]
	mov	rdi, rax
	call	mix
	mov	rax, QWORD PTR -64[rbp]
	neg	rax
	and	rax, QWORD PTR -64[rbp]
	mov	rdi, rax
	call	mix
	mov	rax, QWORD PTR -64[rbp]
	sub	rax, 1
	xor	rax, QWORD PTR -64[rbp]
	mov	rdi, rax
	call	mix
	mov	rax, QWORD PTR -64[rbp]
	sub	rax, 1
	and	rax, QWORD PTR -64[rbp]
	mov	rdi, rax
	call	mix
	mov	eax, DWORD PTR -76[rbp]
	mov	rdx, QWORD PTR -64[rbp]
	shlx	rax, rdx, rax
	mov	rdi, rax
	call	mix
	mov	eax, DWORD PTR -76[rbp]
	mov	rdx, QWORD PTR -64[rbp]
	shrx	rax, rdx, rax
	mov	rdi, rax
	call	mix
	mov	rdx, QWORD PTR -64[rbp]
	mov	eax, DWORD PTR -76[rbp]
	sarx	rax, rdx, rax
	mov	rdi, rax
	call	mix
	mov	rax, QWORD PTR -64[rbp]
	mov	esi, 13
	mov	rdi, rax
	call	rotr
	mov	rdi, rax
	call	mix
	mov	rax, QWORD PTR -64[rbp]
	mov	rdx, QWORD PTR -56[rbp]
	pdep	rax, rax, rdx
	mov	rdi, rax
	call	mix
	mov	rax, QWORD PTR -64[rbp]
	mov	rdx, QWORD PTR -56[rbp]
	pext	rax, rax, rdx
	mov	rdi, rax
	call	mix
	mov	eax, DWORD PTR -80[rbp]
	mov	edx, 267390960
	pdep	eax, eax, edx
	mov	eax, eax
	mov	rdi, rax
	call	mix
	mov	eax, DWORD PTR -80[rbp]
	mov	edx, 267390960
	pext	eax, eax, edx
	mov	eax, eax
	mov	rdi, rax
	call	mix
	mov	eax, DWORD PTR -76[rbp]
	add	eax, 3
	mov	eax, eax
	bzhi	rax, QWORD PTR -64[rbp], rax
	mov	rdi, rax
	call	mix
	mov	eax, DWORD PTR -76[rbp]
	or	ah, 16
	mov	eax, eax
	bextr	rax, QWORD PTR -64[rbp], rax
	mov	rdi, rax
	call	mix
	mov	rax, QWORD PTR -56[rbp]
	mov	edx, 0
	mov	rdx, rax
	xor	eax, eax
	mov	rcx, QWORD PTR -64[rbp]
	mov	ebx, 0
	or	rax, rcx
	or	rdx, rbx
	mov	ecx, DWORD PTR -76[rbp]
	or	ecx, 1
	shrd	rax, rdx, cl
	shrx	rdx, rdx, rcx
	test	cl, 64
	je	.L22
	mov	rax, rdx
	xor	edx, edx
.L22:
	mov	rdi, rax
	call	mix
	mov	rax, QWORD PTR -64[rbp]
	mov	edx, 0
	mov	rdx, rax
	xor	eax, eax
	mov	rcx, QWORD PTR -56[rbp]
	mov	ebx, 0
	or	rax, rcx
	or	rdx, rbx
	mov	ecx, DWORD PTR -76[rbp]
	or	ecx, 1
	shld	rdx, rax, cl
	shlx	rax, rax, rcx
	test	cl, 64
	je	.L23
	mov	rdx, rax
	xor	eax, eax
.L23:
	mov	rax, rdx
	xor	edx, edx
	mov	rdi, rax
	call	mix
	mov	eax, DWORD PTR -76[rbp]
	and	eax, 63
	mov	rdx, QWORD PTR -64[rbp]
	shrx	rax, rdx, rax
	and	eax, 1
	test	rax, rax
	je	.L18
	mov	edi, 7
	call	mix
.L18:
	mov	rax, QWORD PTR -64[rbp]
	bswap	rax
	mov	rdi, rax
	call	mix
	xor	eax, eax
	popcnt	rax, QWORD PTR -64[rbp]
	cdqe
	mov	rdi, rax
	call	mix
	mov	rcx, QWORD PTR -64[rbp]
	mov	ebx, 0
	mov	rax, QWORD PTR -56[rbp]
	mov	edx, 0
	mov	rdi, rbx
	imul	rdi, rax
	mov	rsi, rdx
	imul	rsi, rcx
	add	rsi, rdi
	mul	rcx
	lea	rcx, [rsi+rdx]
	mov	rdx, rcx
	mov	QWORD PTR -48[rbp], rax
	mov	QWORD PTR -40[rbp], rdx
	mov	QWORD PTR -48[rbp], rax
	mov	QWORD PTR -40[rbp], rdx
	mov	rax, QWORD PTR -48[rbp]
	mov	rdi, rax
	call	mix
	mov	rax, QWORD PTR -48[rbp]
	mov	rdx, QWORD PTR -40[rbp]
	mov	rax, rdx
	xor	edx, edx
	mov	rdi, rax
	call	mix
	mov	rax, QWORD PTR -64[rbp]
	mov	rcx, QWORD PTR -56[rbp]
	lea	rdx, -72[rbp]
	add	rax, rcx
	setc	BYTE PTR -89[rbp]
	mov	QWORD PTR [rdx], rax
	mov	rcx, QWORD PTR -72[rbp]
	movzx	eax, BYTE PTR -89[rbp]
	mov	esi, eax
	mov	rax, QWORD PTR -64[rbp]
	lea	rdx, -72[rbp]
	add	sil, -1
	adc	rax, rcx
	setc	BYTE PTR -89[rbp]
	mov	QWORD PTR [rdx], rax
	movzx	edx, BYTE PTR -89[rbp]
	mov	rax, QWORD PTR -72[rbp]
	add	rax, rdx
	mov	rdi, rax
	call	mix
	mov	rax, QWORD PTR h[rip]
	mov	rdi, rax
	call	print_num
	add	DWORD PTR -88[rbp], 1
.L11:
	mov	eax, DWORD PTR -88[rbp]
	cmp	eax, DWORD PTR -84[rbp]
	jl	.L19
	mov	eax, 0
	mov	rdx, QWORD PTR -24[rbp]
	sub	rdx, QWORD PTR fs:40
	je	.L21
	call	__stack_chk_fail@PLT
.L21:
	mov	rbx, QWORD PTR -8[rbp]
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE5:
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
