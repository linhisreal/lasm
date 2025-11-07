# exit: 3
	.file	"fma.c"
	.text
	.type	print_num, @function
print_num:
.LFB6444:
	.cfi_startproc
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
	movl	$22, %ecx
	movl	$10, %r9d
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
	movb	$10, 23(%rsp)
.L2:
	movq	%rdi, %rax
	xorl	%edx, %edx
	movq	%rcx, %r8
	movq	%rsp, %rsi
	divq	%r9
	addl	$48, %edx
	movb	%dl, (%rsp,%rcx)
	movq	%rdi, %rdx
	decq	%rcx
	movq	%rax, %rdi
	cmpq	$9, %rdx
	ja	.L2
	movslq	%r8d, %rdx
	movl	$1, %eax
	addq	%rdx, %rsi
	movl	$24, %edx
	movq	%rax, %rdi
	subl	%r8d, %edx
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	24(%rsp), %rax
	subq	%fs:40, %rax
	je	.L3
	call	__stack_chk_fail@PLT
.L3:
	addq	$40, %rsp
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE6444:
	.size	print_num, .-print_num
	.section	.text.startup,"ax",@progbits
	.globl	main
	.type	main, @function
main:
.LFB6447:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	vmovsd	.LC1(%rip), %xmm6
	movl	$1, %eax
	leaq	-8+xs(%rip), %r9
	vmovsd	.LC2(%rip), %xmm5
	vmovq	.LC3(%rip), %xmm4
	leaq	-8+ys(%rip), %rdi
	leaq	-8+zs(%rip), %rsi
	vmovss	.LC4(%rip), %xmm3
	leaq	-4+fs(%rip), %rcx
	leaq	-4+gs(%rip), %rdx
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	andq	$-32, %rsp
	.cfi_offset 13, -24
	.cfi_offset 12, -32
	.cfi_offset 3, -40
.L8:
	vcvtsi2sdl	%eax, %xmm1, %xmm1
	vmovsd	tenth(%rip), %xmm0
	leal	2(%rax), %r8d
	vmulsd	%xmm0, %xmm1, %xmm1
	vcvtsi2sdl	%r8d, %xmm0, %xmm0
	vdivsd	%xmm0, %xmm5, %xmm0
	vsubsd	%xmm6, %xmm1, %xmm1
	vxorpd	%xmm4, %xmm1, %xmm2
	vmovsd	%xmm1, (%r9,%rax,8)
	vcvtsd2ss	%xmm1, %xmm1, %xmm1
	vmovss	%xmm1, (%rcx,%rax,4)
	vmulsd	%xmm0, %xmm2, %xmm2
	vmovsd	%xmm0, (%rdi,%rax,8)
	vcvtsd2ss	%xmm0, %xmm0, %xmm0
	vmulss	%xmm3, %xmm0, %xmm0
	vmovsd	%xmm2, (%rsi,%rax,8)
	vmovss	%xmm0, (%rdx,%rax,4)
	incq	%rax
	cmpq	$33, %rax
	jne	.L8
	xorl	%eax, %eax
	leaq	ys(%rip), %r13
	movabsq	$-3750763034362895579, %rdi
	leaq	xs(%rip), %r12
	leaq	zs(%rip), %rbx
.L9:
	vmovsd	(%r12,%rax), %xmm2
	vmovsd	.LC6(%rip), %xmm0
	vfmadd231sd	.LC5(%rip), %xmm2, %xmm0
	vmovsd	0(%r13,%rax), %xmm1
	vfmadd213sd	.LC7(%rip), %xmm2, %xmm0
	vfmadd132sd	%xmm2, %xmm1, %xmm0
	vfmadd213sd	(%rbx,%rax), %xmm2, %xmm1
	addq	$8, %rax
	vmovq	%xmm0, %rdx
	vmovq	%xmm1, %rsi
	xorq	%rdx, %rdi
	movabsq	$1099511628211, %rdx
	imulq	%rdx, %rdi
	xorq	%rsi, %rdi
	imulq	%rdx, %rdi
	cmpq	$256, %rax
	jne	.L9
	call	print_num
	xorl	%eax, %eax
	leaq	fs(%rip), %rdx
	leaq	gs(%rip), %rcx
.L10:
	vmovss	(%rdx,%rax), %xmm0
	vfmsub132ss	(%rcx,%rax), %xmm0, %xmm0
	vmovsd	.LC6(%rip), %xmm7
	vmovsd	0(%r13,%rax,2), %xmm3
	vmovss	%xmm0, (%rdx,%rax)
	vmulsd	(%rbx,%rax,2), %xmm7, %xmm0
	vfmadd231sd	(%r12,%rax,2), %xmm3, %xmm0
	vmovsd	%xmm0, (%rbx,%rax,2)
	addq	$4, %rax
	cmpq	$128, %rax
	jne	.L10
	leaq	fs(%rip), %rax
	vxorps	%xmm0, %xmm0, %xmm0
	leaq	128(%rax), %rcx
	movq	%rax, %rdx
.L11:
	vmovss	(%rdx), %xmm1
	addq	$4, %rdx
	vfmadd231ss	%xmm1, %xmm1, %xmm0
	cmpq	%rdx, %rcx
	jne	.L11
	movabsq	$1099511628211, %rdx
	xorl	%edi, %edi
.L12:
	movl	(%rax), %esi
	addq	$4, %rax
	xorq	%rsi, %rdi
	imulq	%rdx, %rdi
	cmpq	%rax, %rcx
	jne	.L12
	leaq	zs(%rip), %rax
	movabsq	$1099511628211, %r12
	leaq	256(%rax), %rdx
.L13:
	xorq	(%rax), %rdi
	addq	$8, %rax
	imulq	%r12, %rdi
	cmpq	%rax, %rdx
	jne	.L13
	vcvtss2sd	%xmm0, %xmm0, %xmm0
	vmovq	%xmm0, %rax
	leaq	modes.0(%rip), %r13
	xorq	%rax, %rdi
	imulq	%r12, %rdi
	call	print_num
	vmovapd	zs(%rip), %ymm4
	vmovapd	xs(%rip), %ymm0
	vfmaddsub132pd	ys(%rip), %ymm4, %ymm0
	vmovapd	xs(%rip), %ymm1
	vbroadcastss	.LC11(%rip), %xmm2
	vfmsubadd132pd	%ymm0, %ymm4, %ymm1
	vfnmadd132pd	ys(%rip), %ymm1, %ymm0
	vmovaps	fs(%rip), %xmm1
	vfnmsub132ss	gs(%rip), %xmm2, %xmm1
	vmovq	%xmm0, %rbx
	vunpckhpd	%xmm0, %xmm0, %xmm6
	vextractf128	$0x1, %ymm0, %xmm0
	vmovq	%xmm6, %rax
	vunpckhpd	%xmm0, %xmm0, %xmm3
	vmovq	%xmm0, %rdx
	vcvtss2sd	%xmm1, %xmm1, %xmm1
	xorq	%rax, %rbx
	vmovq	%xmm3, %rax
	xorq	%rdx, %rax
	imulq	%r12, %rbx
	imulq	%r12, %rax
	xorq	%rax, %rbx
	vmovq	%xmm1, %rax
	imulq	%r12, %rbx
	xorq	%rax, %rbx
	imulq	%r12, %rbx
	leaq	16(%r13), %r12
.L14:
	movl	0(%r13), %edi
	addq	$4, %r13
	call	fesetround@PLT
	vmovsd	tenth(%rip), %xmm0
	vmovsd	.LC7(%rip), %xmm4
	vfmadd132sd	.LC12(%rip), %xmm4, %xmm0
	vmovq	%xmm0, %rax
	vmovsd	tenth(%rip), %xmm0
	vmovsd	tenth(%rip), %xmm1
	vfmadd213sd	.LC13(%rip), %xmm1, %xmm0
	xorq	%rbx, %rax
	movabsq	$1099511628211, %rbx
	imulq	%rbx, %rax
	vmovq	%xmm0, %rdx
	xorq	%rdx, %rax
	imulq	%rax, %rbx
	cmpq	%r13, %r12
	jne	.L14
	xorl	%edi, %edi
	call	fesetround@PLT
	movq	%rbx, %rdi
	call	print_num
	leaq	-24(%rbp), %rsp
	movl	$3, %eax
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE6447:
	.size	main, .-main
	.section	.rodata
	.align 16
	.type	modes.0, @object
	.size	modes.0, 16
modes.0:
	.long	0
	.long	1024
	.long	2048
	.long	3072
	.data
	.align 8
	.type	tenth, @object
	.size	tenth, 8
tenth:
	.long	-1717986918
	.long	1069128089
	.local	gs
	.comm	gs,128,32
	.local	fs
	.comm	fs,128,32
	.local	zs
	.comm	zs,256,32
	.local	ys
	.comm	ys,256,32
	.local	xs
	.comm	xs,256,32
	.section	.rodata.cst8,"aM",@progbits,8
	.align 8
.LC1:
	.long	0
	.long	1073217536
	.align 8
.LC2:
	.long	0
	.long	1072693248
	.section	.rodata.cst16,"aM",@progbits,16
	.align 16
.LC3:
	.long	0
	.long	-2147483648
	.long	0
	.long	0
	.section	.rodata.cst4,"aM",@progbits,4
	.align 4
.LC4:
	.long	1077936128
	.section	.rodata.cst8
	.align 8
.LC5:
	.long	0
	.long	1070596096
	.align 8
.LC6:
	.long	0
	.long	1071644672
	.align 8
.LC7:
	.long	0
	.long	-1074790400
	.section	.rodata.cst4
	.align 4
.LC11:
	.long	1050253722
	.section	.rodata.cst8
	.align 8
.LC12:
	.long	0
	.long	1076101120
	.align 8
.LC13:
	.long	1179047063
	.long	1013386997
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
