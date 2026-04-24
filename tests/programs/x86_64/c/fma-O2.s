# exit: 3
	.file	"fma.c"
	.text
	.p2align 4
	.type	print_num, @function
print_num:
.LFB6449:
	.cfi_startproc
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
	movq	%rdi, %rcx
	movabsq	$-3689348814741910323, %r9
	movl	$22, %edi
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
	movb	$10, 23(%rsp)
	movq	%rsp, %rsi
	.p2align 4,,10
	.p2align 3
.L2:
	movq	%rcx, %rax
	mulq	%r9
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %r8
	addq	%r8, %r8
	subq	%r8, %rax
	movq	%rdi, %r8
	addl	$48, %eax
	movb	%al, (%rsi,%rdi)
	movq	%rcx, %rax
	subq	$1, %rdi
	movq	%rdx, %rcx
	cmpq	$9, %rax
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
	jne	.L8
	addq	$40, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L8:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE6449:
	.size	print_num, .-print_num
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB6452:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	vmovsd	.LC1(%rip), %xmm7
	vxorps	%xmm3, %xmm3, %xmm3
	movl	$1, %eax
	vmovsd	.LC2(%rip), %xmm6
	vmovq	.LC3(%rip), %xmm5
	leaq	-8+xs(%rip), %r9
	leaq	-8+ys(%rip), %r8
	vmovss	.LC4(%rip), %xmm4
	leaq	-8+zs(%rip), %rdi
	leaq	-4+fs(%rip), %rsi
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%r14
	leaq	-4+gs(%rip), %rcx
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	andq	$-32, %rsp
	.cfi_offset 14, -24
	.cfi_offset 13, -32
	.cfi_offset 12, -40
	.cfi_offset 3, -48
	.p2align 4,,10
	.p2align 3
.L10:
	vcvtsi2sdl	%eax, %xmm3, %xmm1
	vmovsd	tenth(%rip), %xmm0
	leal	2(%rax), %edx
	vmulsd	%xmm0, %xmm1, %xmm1
	vcvtsi2sdl	%edx, %xmm3, %xmm0
	vdivsd	%xmm0, %xmm6, %xmm0
	vsubsd	%xmm7, %xmm1, %xmm1
	vxorpd	%xmm5, %xmm1, %xmm2
	vmovsd	%xmm1, (%r9,%rax,8)
	vcvtsd2ss	%xmm1, %xmm1, %xmm1
	vmovss	%xmm1, (%rsi,%rax,4)
	vmulsd	%xmm0, %xmm2, %xmm2
	vmovsd	%xmm0, (%r8,%rax,8)
	vcvtsd2ss	%xmm0, %xmm0, %xmm0
	vmulss	%xmm4, %xmm0, %xmm0
	vmovsd	%xmm2, (%rdi,%rax,8)
	vmovss	%xmm0, (%rcx,%rax,4)
	addq	$1, %rax
	cmpq	$33, %rax
	jne	.L10
	xorl	%eax, %eax
	leaq	ys(%rip), %rbx
	leaq	xs(%rip), %r12
	vmovsd	.LC5(%rip), %xmm5
	vmovsd	.LC6(%rip), %xmm4
	vmovsd	.LC7(%rip), %xmm3
	movabsq	$-3750763034362895579, %rdi
	leaq	zs(%rip), %rsi
	movabsq	$1099511628211, %rcx
	.p2align 4,,10
	.p2align 3
.L11:
	vmovsd	(%r12,%rax), %xmm2
	vmovsd	(%rbx,%rax), %xmm1
	vmovsd	%xmm2, %xmm2, %xmm0
	vfmadd132sd	%xmm5, %xmm4, %xmm0
	vfmadd132sd	%xmm2, %xmm3, %xmm0
	vfmadd132sd	%xmm2, %xmm1, %xmm0
	vfmadd213sd	(%rsi,%rax), %xmm2, %xmm1
	addq	$8, %rax
	vmovq	%xmm0, %rdx
	xorq	%rdx, %rdi
	vmovq	%xmm1, %rdx
	imulq	%rcx, %rdi
	xorq	%rdx, %rdi
	imulq	%rcx, %rdi
	cmpq	$256, %rax
	jne	.L11
	call	print_num
	leaq	zs(%rip), %rax
	xorl	%edx, %edx
	vbroadcastsd	.LC6(%rip), %ymm2
	movq	%rax, %rcx
	leaq	fs(%rip), %rsi
	leaq	gs(%rip), %r9
	leaq	32+ys(%rip), %r8
	leaq	32+xs(%rip), %rdi
.L12:
	vmovaps	(%rsi,%rdx), %ymm6
	vmovaps	(%r9,%rdx), %ymm0
	addq	$64, %rcx
	vmulpd	-64(%rcx), %ymm2, %ymm1
	vmovapd	(%r12,%rdx,2), %ymm7
	vfmsub132ps	%ymm6, %ymm6, %ymm0
	vfmadd231pd	(%rbx,%rdx,2), %ymm7, %ymm1
	vmovapd	(%rdi,%rdx,2), %ymm6
	vmovaps	%ymm0, (%rsi,%rdx)
	vmulpd	-32(%rcx), %ymm2, %ymm0
	vfmadd231pd	(%r8,%rdx,2), %ymm6, %ymm0
	addq	$32, %rdx
	vmovapd	%ymm1, -64(%rcx)
	vmovapd	%ymm0, -32(%rcx)
	cmpq	$128, %rdx
	jne	.L12
	leaq	fs(%rip), %rdx
	vxorps	%xmm1, %xmm1, %xmm1
	leaq	128(%rdx), %rsi
	movq	%rdx, %rcx
	.p2align 4,,10
	.p2align 3
.L13:
	vmovss	(%rcx), %xmm0
	addq	$4, %rcx
	vfmadd231ss	%xmm0, %xmm0, %xmm1
	cmpq	%rcx, %rsi
	jne	.L13
	movabsq	$1099511628211, %r8
	xorl	%edi, %edi
	.p2align 4,,10
	.p2align 3
.L14:
	movl	(%rdx), %ecx
	addq	$4, %rdx
	xorq	%rcx, %rdi
	imulq	%r8, %rdi
	cmpq	%rsi, %rdx
	jne	.L14
	leaq	256+zs(%rip), %rdx
	movabsq	$1099511628211, %rbx
	.p2align 4,,10
	.p2align 3
.L15:
	xorq	(%rax), %rdi
	addq	$8, %rax
	imulq	%rbx, %rdi
	cmpq	%rdx, %rax
	jne	.L15
	vcvtss2sd	%xmm1, %xmm1, %xmm1
	vmovq	%xmm1, %rax
	leaq	modes.0(%rip), %r13
	movabsq	$1099511628211, %r14
	xorq	%rax, %rdi
	imulq	%rbx, %rdi
	vzeroupper
	call	print_num
	vmovapd	zs(%rip), %ymm7
	vmovapd	xs(%rip), %ymm0
	vfmaddsub132pd	ys(%rip), %ymm7, %ymm0
	vmovapd	xs(%rip), %ymm1
	vbroadcastss	.LC12(%rip), %xmm2
	vfmsubadd132pd	%ymm0, %ymm7, %ymm1
	vfnmadd132pd	ys(%rip), %ymm1, %ymm0
	vmovaps	fs(%rip), %xmm1
	vfnmsub132ss	gs(%rip), %xmm2, %xmm1
	vunpckhpd	%xmm0, %xmm0, %xmm7
	vmovq	%xmm0, %r12
	vextractf128	$0x1, %ymm0, %xmm0
	vmovq	%xmm7, %rax
	vunpckhpd	%xmm0, %xmm0, %xmm7
	vmovq	%xmm0, %rdx
	vcvtss2sd	%xmm1, %xmm1, %xmm1
	xorq	%rax, %r12
	vmovq	%xmm7, %rax
	xorq	%rdx, %rax
	imulq	%rbx, %r12
	imulq	%rbx, %rax
	xorq	%rax, %r12
	vmovq	%xmm1, %rax
	imulq	%rbx, %r12
	xorq	%rax, %r12
	imulq	%rbx, %r12
	leaq	16(%r13), %rbx
	vzeroupper
.L16:
	movl	0(%r13), %edi
	addq	$4, %r13
	call	fesetround@PLT
	vmovsd	tenth(%rip), %xmm0
	vmovsd	.LC7(%rip), %xmm3
	vfmadd132sd	.LC13(%rip), %xmm3, %xmm0
	vmovq	%xmm0, %rax
	vmovsd	tenth(%rip), %xmm0
	vmovsd	tenth(%rip), %xmm1
	vfmadd213sd	.LC14(%rip), %xmm1, %xmm0
	xorq	%r12, %rax
	imulq	%r14, %rax
	vmovq	%xmm0, %rsi
	xorq	%rsi, %rax
	imulq	%r14, %rax
	movq	%rax, %r12
	cmpq	%rbx, %r13
	jne	.L16
	xorl	%edi, %edi
	call	fesetround@PLT
	movq	%r12, %rdi
	call	print_num
	leaq	-32(%rbp), %rsp
	movl	$3, %eax
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE6452:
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
.LC12:
	.long	1050253722
	.section	.rodata.cst8
	.align 8
.LC13:
	.long	0
	.long	1076101120
	.align 8
.LC14:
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
