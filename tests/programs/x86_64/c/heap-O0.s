	.file	"heap.c"
	.text
	.type	sys3, @function
sys3:
.LFB0:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movq	%rdi, -24(%rbp)
	movq	%rsi, -32(%rbp)
	movq	%rdx, -40(%rbp)
	movq	%rcx, -48(%rbp)
	movq	-24(%rbp), %rax
	movq	-32(%rbp), %rdi
	movq	-40(%rbp), %rsi
	movq	-48(%rbp), %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE0:
	.size	sys3, .-sys3
	.type	print, @function
print:
.LFB1:
	.cfi_startproc
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$16, %rsp
	movq	%rdi, -8(%rbp)
	movq	%rsi, -16(%rbp)
	movq	-8(%rbp), %rax
	movq	-16(%rbp), %rdx
	movq	%rdx, %rcx
	movq	%rax, %rdx
	movl	$1, %esi
	movl	$1, %edi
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
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$64, %rsp
	movq	%rdi, -56(%rbp)
	movq	%fs:40, %rax
	movq	%rax, -8(%rbp)
	xorl	%eax, %eax
	movl	$23, -36(%rbp)
	movl	-36(%rbp), %eax
	cltq
	movb	$10, -32(%rbp,%rax)
.L5:
	movq	-56(%rbp), %rcx
	movabsq	$-3689348814741910323, %rdx
	movq	%rcx, %rax
	mulq	%rdx
	shrq	$3, %rdx
	movq	%rdx, %rax
	salq	$2, %rax
	addq	%rdx, %rax
	addq	%rax, %rax
	subq	%rax, %rcx
	movq	%rcx, %rdx
	movl	%edx, %eax
	addl	$48, %eax
	subl	$1, -36(%rbp)
	movl	%eax, %edx
	movl	-36(%rbp), %eax
	cltq
	movb	%dl, -32(%rbp,%rax)
	movq	-56(%rbp), %rax
	movabsq	$-3689348814741910323, %rdx
	mulq	%rdx
	movq	%rdx, %rax
	shrq	$3, %rax
	movq	%rax, -56(%rbp)
	cmpq	$0, -56(%rbp)
	jne	.L5
	movl	$24, %eax
	subl	-36(%rbp), %eax
	cltq
	movl	-36(%rbp), %edx
	movslq	%edx, %rdx
	leaq	-32(%rbp), %rcx
	addq	%rcx, %rdx
	movq	%rax, %rsi
	movq	%rdx, %rdi
	call	print
	nop
	movq	-8(%rbp), %rax
	subq	%fs:40, %rax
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
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movq	%rdi, -24(%rbp)
	movq	%rsi, -32(%rbp)
	movq	%rdx, -40(%rbp)
	movq	%rcx, -48(%rbp)
	movq	%r8, -56(%rbp)
	movq	%r9, -64(%rbp)
	movq	-56(%rbp), %r10
	movq	-64(%rbp), %r8
	movq	16(%rbp), %r9
	movq	-24(%rbp), %rax
	movq	-32(%rbp), %rdi
	movq	-40(%rbp), %rsi
	movq	-48(%rbp), %rdx
#APP
# 18 "heap.c" 1
	syscall
# 0 "" 2
#NO_APP
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	popq	%rbp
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
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$24, %rsp
	movq	%rdi, -8(%rbp)
	movq	%rsi, -16(%rbp)
	movq	%rdx, -24(%rbp)
	movq	-8(%rbp), %rax
	movq	-24(%rbp), %rcx
	movq	-16(%rbp), %rdx
	pushq	$0
	movq	$-1, %r9
	movq	%rcx, %r8
	movl	$3, %ecx
	movq	%rax, %rsi
	movl	$9, %edi
	call	sys6
	addq	$8, %rsp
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
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$8, %rsp
	movq	%rdi, -8(%rbp)
	movq	-8(%rbp), %rax
	movl	$0, %ecx
	movl	$0, %edx
	movq	%rax, %rsi
	movl	$12, %edi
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
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movq	%rdi, -24(%rbp)
	movq	%rsi, -32(%rbp)
	movl	$0, -12(%rbp)
	movq	$0, -8(%rbp)
	jmp	.L14
.L15:
	movl	-12(%rbp), %edx
	movl	%edx, %eax
	sall	$5, %eax
	subl	%edx, %eax
	movl	%eax, %ecx
	movq	-8(%rbp), %rdx
	movq	-24(%rbp), %rax
	addq	%rdx, %rax
	movzbl	(%rax), %eax
	movzbl	%al, %eax
	addl	%ecx, %eax
	movl	%eax, -12(%rbp)
	addq	$1, -8(%rbp)
.L14:
	movq	-8(%rbp), %rax
	cmpq	-32(%rbp), %rax
	jl	.L15
	movl	-12(%rbp), %eax
	popq	%rbp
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
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movq	%rdi, -24(%rbp)
	movq	%rsi, -32(%rbp)
	movl	%edx, -36(%rbp)
	movq	$0, -8(%rbp)
	jmp	.L18
.L19:
	movl	-36(%rbp), %eax
	movl	%eax, %ecx
	movq	-8(%rbp), %rax
	movl	%eax, %edx
	movl	%edx, %eax
	sall	$3, %eax
	subl	%edx, %eax
	addl	%eax, %ecx
	movq	-8(%rbp), %rdx
	movq	-24(%rbp), %rax
	addq	%rdx, %rax
	movl	%ecx, %edx
	movb	%dl, (%rax)
	addq	$1, -8(%rbp)
.L18:
	movq	-8(%rbp), %rax
	cmpq	-32(%rbp), %rax
	jl	.L19
	nop
	nop
	popq	%rbp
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
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$40, %rsp
	movq	%rdi, -40(%rbp)
	movq	-40(%rbp), %rax
	addq	$15, %rax
	andq	$-16, %rax
	movq	%rax, -40(%rbp)
	leaq	unused(%rip), %rax
	movq	%rax, -24(%rbp)
	jmp	.L21
.L24:
	movq	-24(%rbp), %rax
	movq	(%rax), %rax
	movq	8(%rax), %rax
	cmpq	%rax, -40(%rbp)
	jg	.L22
	movq	-24(%rbp), %rax
	movq	(%rax), %rax
	movq	%rax, -8(%rbp)
	movq	-8(%rbp), %rax
	movq	(%rax), %rdx
	movq	-24(%rbp), %rax
	movq	%rdx, (%rax)
	movq	-8(%rbp), %rax
	addq	$16, %rax
	jmp	.L23
.L22:
	movq	-24(%rbp), %rax
	movq	(%rax), %rax
	movq	%rax, -24(%rbp)
.L21:
	movq	-24(%rbp), %rax
	movq	(%rax), %rax
	testq	%rax, %rax
	jne	.L24
	movl	$0, %edi
	call	brk
	movq	%rax, -16(%rbp)
	movq	-40(%rbp), %rax
	leaq	16(%rax), %rdx
	movq	-16(%rbp), %rax
	addq	%rdx, %rax
	movq	%rax, %rdi
	call	brk
	movq	-40(%rbp), %rdx
	leaq	16(%rdx), %rcx
	movq	-16(%rbp), %rdx
	addq	%rcx, %rdx
	cmpq	%rdx, %rax
	je	.L25
	movl	$0, %eax
	jmp	.L23
.L25:
	movq	-16(%rbp), %rax
	movq	-40(%rbp), %rdx
	movq	%rdx, 8(%rax)
	movq	-16(%rbp), %rax
	addq	$16, %rax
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
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movq	%rdi, -24(%rbp)
	movq	-24(%rbp), %rax
	subq	$16, %rax
	movq	%rax, -8(%rbp)
	movq	unused(%rip), %rdx
	movq	-8(%rbp), %rax
	movq	%rdx, (%rax)
	movq	-8(%rbp), %rax
	movq	%rax, unused(%rip)
	nop
	popq	%rbp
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
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$112, %rsp
	movq	%fs:40, %rax
	movq	%rax, -8(%rbp)
	xorl	%eax, %eax
	movl	$0, %edi
	call	brk
	movq	%rax, -96(%rbp)
	movq	-96(%rbp), %rax
	andl	$4095, %eax
	movq	%rax, %rdi
	call	print_num
	movq	-96(%rbp), %rax
	addq	$10000, %rax
	movq	%rax, %rdi
	call	brk
	subq	-96(%rbp), %rax
	movq	%rax, %rdi
	call	print_num
	movq	-96(%rbp), %rax
	movl	$10000, %esi
	movq	%rax, %rdi
	call	sum
	movl	%eax, %eax
	movq	%rax, %rdi
	call	print_num
	movq	-96(%rbp), %rax
	movl	$3, %edx
	movl	$10000, %esi
	movq	%rax, %rdi
	call	fill
	movq	-96(%rbp), %rax
	movl	$10000, %esi
	movq	%rax, %rdi
	call	sum
	movl	%eax, %eax
	movq	%rax, %rdi
	call	print_num
	movq	-96(%rbp), %rax
	addq	$5000, %rax
	movq	%rax, %rdi
	call	brk
	subq	-96(%rbp), %rax
	movq	%rax, %rdi
	call	print_num
	movq	-96(%rbp), %rax
	addq	$20000, %rax
	movq	%rax, %rdi
	call	brk
	subq	-96(%rbp), %rax
	movq	%rax, %rdi
	call	print_num
	movq	-96(%rbp), %rax
	movl	$5000, %esi
	movq	%rax, %rdi
	call	sum
	movl	%eax, %eax
	movq	%rax, %rdi
	call	print_num
	movq	-96(%rbp), %rax
	addq	$8192, %rax
	movl	$11808, %esi
	movq	%rax, %rdi
	call	sum
	movl	%eax, %eax
	movq	%rax, %rdi
	call	print_num
	movl	$4096, %edi
	call	brk
	subq	-96(%rbp), %rax
	movq	%rax, %rdi
	call	print_num
	movq	-96(%rbp), %rax
	movq	%rax, %rdi
	call	brk
	subq	-96(%rbp), %rax
	movq	%rax, %rdi
	call	print_num
	movl	$0, -108(%rbp)
	pxor	%xmm0, %xmm0
	movaps	%xmm0, -80(%rbp)
	movaps	%xmm0, -64(%rbp)
	movaps	%xmm0, -48(%rbp)
	movaps	%xmm0, -32(%rbp)
	movl	$0, -104(%rbp)
	jmp	.L28
.L30:
	movl	-104(%rbp), %edx
	movl	%edx, %eax
	sall	$2, %eax
	addl	%eax, %edx
	movl	%edx, %eax
	sarl	$31, %eax
	shrl	$29, %eax
	addl	%eax, %edx
	andl	$7, %edx
	subl	%eax, %edx
	movl	%edx, -100(%rbp)
	movl	-104(%rbp), %edx
	movl	%edx, %eax
	sall	$3, %eax
	addl	%edx, %eax
	sall	$2, %eax
	addl	%eax, %edx
	movslq	%edx, %rax
	imulq	$274877907, %rax, %rax
	shrq	$32, %rax
	sarl	$5, %eax
	movl	%edx, %ecx
	sarl	$31, %ecx
	subl	%ecx, %eax
	imull	$500, %eax, %ecx
	movl	%edx, %eax
	subl	%ecx, %eax
	addl	$40, %eax
	cltq
	movq	%rax, -88(%rbp)
	movl	-100(%rbp), %eax
	cltq
	movq	-80(%rbp,%rax,8), %rax
	testq	%rax, %rax
	je	.L29
	movl	-100(%rbp), %eax
	cltq
	movq	-80(%rbp,%rax,8), %rax
	movq	%rax, %rdi
	call	give
.L29:
	movq	-88(%rbp), %rax
	movq	%rax, %rdi
	call	take
	movl	-100(%rbp), %edx
	movslq	%edx, %rdx
	movq	%rax, -80(%rbp,%rdx,8)
	movl	-100(%rbp), %eax
	cltq
	movq	-80(%rbp,%rax,8), %rax
	movl	-104(%rbp), %edx
	movq	-88(%rbp), %rcx
	movq	%rcx, %rsi
	movq	%rax, %rdi
	call	fill
	movl	-100(%rbp), %eax
	cltq
	movq	-80(%rbp,%rax,8), %rax
	movq	-88(%rbp), %rdx
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	sum
	addl	%eax, -108(%rbp)
	addl	$1, -104(%rbp)
.L28:
	cmpl	$399, -104(%rbp)
	jle	.L30
	movl	-108(%rbp), %eax
	movq	%rax, %rdi
	call	print_num
	nop
	movq	-8(%rbp), %rax
	subq	%fs:40, %rax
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
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%rbx
	subq	$56, %rsp
	.cfi_offset 3, -24
	movl	$34, %edx
	movl	$12288, %esi
	movl	$0, %edi
	call	map
	movq	%rax, -40(%rbp)
	movq	-40(%rbp), %rax
	andl	$4095, %eax
	movq	%rax, %rdi
	call	print_num
	movq	-40(%rbp), %rax
	movl	$12288, %esi
	movq	%rax, %rdi
	call	sum
	movl	%eax, %eax
	movq	%rax, %rdi
	call	print_num
	movq	-40(%rbp), %rax
	movl	$1, %edx
	movl	$12288, %esi
	movq	%rax, %rdi
	call	fill
	movq	-40(%rbp), %rax
	addq	$4096, %rax
	movl	$0, %ecx
	movl	$1, %edx
	movq	%rax, %rsi
	movl	$11, %edi
	call	sys3
	movq	%rax, %rdi
	call	print_num
	movq	-40(%rbp), %rax
	addq	$4096, %rax
	movl	$50, %edx
	movl	$4096, %esi
	movq	%rax, %rdi
	call	map
	subq	-40(%rbp), %rax
	movq	%rax, %rdi
	call	print_num
	movq	-40(%rbp), %rax
	movl	$12288, %esi
	movq	%rax, %rdi
	call	sum
	movl	%eax, %eax
	movq	%rax, %rdi
	call	print_num
	movq	-40(%rbp), %rax
	addq	$4096, %rax
	movl	$1048610, %edx
	movl	$4096, %esi
	movq	%rax, %rdi
	call	map
	negq	%rax
	movq	%rax, %rdi
	call	print_num
	movq	-40(%rbp), %rax
	addq	$1, %rax
	movl	$50, %edx
	movl	$4096, %esi
	movq	%rax, %rdi
	call	map
	negq	%rax
	movq	%rax, %rdi
	call	print_num
	movl	$34, %edx
	movl	$0, %esi
	movl	$0, %edi
	call	map
	negq	%rax
	movq	%rax, %rdi
	call	print_num
	movl	$32, %edx
	movl	$4096, %esi
	movl	$0, %edi
	call	map
	negq	%rax
	movq	%rax, %rdi
	call	print_num
	movl	$2, %edx
	movl	$4096, %esi
	movl	$0, %edi
	call	map
	negq	%rax
	movq	%rax, %rdi
	call	print_num
	movq	-40(%rbp), %rax
	addq	$1, %rax
	movl	$0, %ecx
	movl	$4096, %edx
	movq	%rax, %rsi
	movl	$11, %edi
	call	sys3
	negq	%rax
	movq	%rax, %rdi
	call	print_num
	movq	-40(%rbp), %rax
	movl	$0, %ecx
	movl	$0, %edx
	movq	%rax, %rsi
	movl	$11, %edi
	call	sys3
	negq	%rax
	movq	%rax, %rdi
	call	print_num
	movq	-40(%rbp), %rax
	movl	$1, %ecx
	movl	$4096, %edx
	movq	%rax, %rsi
	movl	$10, %edi
	call	sys3
	movq	%rax, %rdi
	call	print_num
	movq	-40(%rbp), %rax
	movl	$3, %ecx
	movl	$4096, %edx
	movq	%rax, %rsi
	movl	$10, %edi
	call	sys3
	movq	%rax, %rdi
	call	print_num
	call	heap
	movl	$0, -52(%rbp)
	movl	$0, -48(%rbp)
	jmp	.L33
.L34:
	movl	$33, %edx
	movl	$100000, %esi
	movl	$0, %edi
	call	map
	movq	%rax, -24(%rbp)
	movq	-24(%rbp), %rax
	movl	$100, %esi
	movq	%rax, %rdi
	call	sum
	movl	%eax, %ebx
	movq	-24(%rbp), %rax
	addq	$99000, %rax
	movl	$1000, %esi
	movq	%rax, %rdi
	call	sum
	addl	%ebx, %eax
	addl	%eax, -52(%rbp)
	movl	-48(%rbp), %edx
	movq	-24(%rbp), %rax
	movl	$100, %esi
	movq	%rax, %rdi
	call	fill
	movq	-24(%rbp), %rax
	leaq	99000(%rax), %rcx
	movl	-48(%rbp), %eax
	movl	%eax, %edx
	movl	$1000, %esi
	movq	%rcx, %rdi
	call	fill
	movq	-24(%rbp), %rax
	movl	$100000, %esi
	movq	%rax, %rdi
	call	sum
	addl	%eax, -52(%rbp)
	movq	-24(%rbp), %rax
	movl	$0, %ecx
	movl	$100000, %edx
	movq	%rax, %rsi
	movl	$11, %edi
	call	sys3
	movq	%rax, %rdi
	call	print_num
	addl	$1, -48(%rbp)
.L33:
	cmpl	$39, -48(%rbp)
	jle	.L34
	movl	-52(%rbp), %eax
	movq	%rax, %rdi
	call	print_num
	movl	$34, %edx
	movl	$8192, %esi
	movl	$0, %edi
	call	map
	movq	%rax, -32(%rbp)
	movq	-32(%rbp), %rax
	movl	$9, %edx
	movl	$8192, %esi
	movq	%rax, %rdi
	call	fill
	movq	-32(%rbp), %rax
	movl	$8192, %esi
	movq	%rax, %rdi
	call	sum
	movl	%eax, -44(%rbp)
	movq	-32(%rbp), %rax
	subq	$8, %rsp
	pushq	$0
	movl	$0, %r9d
	movl	$1, %r8d
	movl	$81920, %ecx
	movl	$8192, %edx
	movq	%rax, %rsi
	movl	$25, %edi
	call	sys6
	addq	$16, %rsp
	movq	%rax, -32(%rbp)
	movq	-32(%rbp), %rax
	movl	$8192, %esi
	movq	%rax, %rdi
	call	sum
	cmpl	%eax, -44(%rbp)
	sete	%al
	movzbl	%al, %eax
	movq	%rax, %rdi
	call	print_num
	movq	-32(%rbp), %rax
	addq	$8192, %rax
	movl	$73728, %esi
	movq	%rax, %rdi
	call	sum
	movl	%eax, %eax
	movq	%rax, %rdi
	call	print_num
	movq	-32(%rbp), %rax
	subq	$8, %rsp
	pushq	$0
	movl	$0, %r9d
	movl	$0, %r8d
	movl	$4096, %ecx
	movl	$81920, %edx
	movq	%rax, %rsi
	movl	$25, %edi
	call	sys6
	addq	$16, %rsp
	subq	-32(%rbp), %rax
	movq	%rax, %rdi
	call	print_num
	movq	-32(%rbp), %rax
	movl	$4096, %esi
	movq	%rax, %rdi
	call	sum
	movl	%eax, %eax
	movq	%rax, %rdi
	call	print_num
	movq	-40(%rbp), %rax
	movl	$12288, %esi
	movq	%rax, %rdi
	call	sum
	movl	%eax, %eax
	movq	%rax, %rdi
	call	print_num
	movl	$0, %eax
	movq	-8(%rbp), %rbx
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
