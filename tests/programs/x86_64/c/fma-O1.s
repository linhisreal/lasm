# exit: 3
	.file	"fma.c"
	.text
	.type	print_num, @function
print_num:
.LFB6449:
	.cfi_startproc
	subq	$40, %rsp
	.cfi_def_cfa_offset 48
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	xorl	%eax, %eax
	movb	$10, 23(%rsp)
	movl	$22, %ecx
	movabsq	$-3689348814741910323, %r9
.L2:
	movq	%rdi, %rax
	mulq	%r9
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rsi
	addq	%rsi, %rsi
	movq	%rdi, %rax
	subq	%rsi, %rax
	addl	$48, %eax
	movb	%al, (%rsp,%rcx)
	movq	%rdi, %rax
	movq	%rdx, %rdi
	movq	%rcx, %r8
	subq	$1, %rcx
	cmpq	$9, %rax
	ja	.L2
	movl	$1, %eax
	movslq	%r8d, %rdx
	leaq	(%rsp,%rdx), %rsi
	movl	$24, %edx
	subl	%r8d, %edx
	movslq	%edx, %rdx
	movq	%rax, %rdi
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	movq	24(%rsp), %rax
	subq	%fs:40, %rax
	jne	.L6
	addq	$40, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L6:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE6449:
	.size	print_num, .-print_num
	.globl	main
	.type	main, @function
main:
.LFB6452:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	andq	$-32, %rsp
	.cfi_offset 14, -24
	.cfi_offset 13, -32
	.cfi_offset 12, -40
	.cfi_offset 3, -48
	vxorps	%xmm3, %xmm3, %xmm3
	movl	$1, %eax
	vmovsd	.LC1(%rip), %xmm7
	leaq	-8+xs(%rip), %r9
	vmovsd	.LC2(%rip), %xmm6
	leaq	-8+ys(%rip), %r8
	leaq	-8+zs(%rip), %rdi
	vmovq	.LC3(%rip), %xmm5
	leaq	-4+fs(%rip), %rsi
	leaq	-4+gs(%rip), %rcx
	vmovss	.LC4(%rip), %xmm4
.L8:
	vmovsd	tenth(%rip), %xmm0
	vcvtsi2sdl	%eax, %xmm3, %xmm1
	vmulsd	%xmm0, %xmm1, %xmm1
	vsubsd	%xmm7, %xmm1, %xmm1
	vmovsd	%xmm1, (%r9,%rax,8)
	leal	2(%rax), %edx
	vcvtsi2sdl	%edx, %xmm3, %xmm0
	vdivsd	%xmm0, %xmm6, %xmm0
	vmovsd	%xmm0, (%r8,%rax,8)
	vxorpd	%xmm5, %xmm1, %xmm2
	vmulsd	%xmm0, %xmm2, %xmm2
	vmovsd	%xmm2, (%rdi,%rax,8)
	vcvtsd2ss	%xmm1, %xmm1, %xmm1
	vmovss	%xmm1, (%rsi,%rax,4)
	vcvtsd2ss	%xmm0, %xmm0, %xmm0
	vmulss	%xmm4, %xmm0, %xmm0
	vmovss	%xmm0, (%rcx,%rax,4)
	addq	$1, %rax
	cmpq	$33, %rax
	jne	.L8
	movl	$0, %eax
	movabsq	$-3750763034362895579, %rdi
	leaq	ys(%rip), %r9
	leaq	xs(%rip), %r8
	vmovsd	.LC5(%rip), %xmm5
	vmovsd	.LC6(%rip), %xmm4
	vmovsd	.LC7(%rip), %xmm3
	leaq	zs(%rip), %rsi
	movabsq	$1099511628211, %rcx
.L9:
	vmovsd	(%r9,%rax), %xmm1
	vmovsd	(%r8,%rax), %xmm2
	vmovsd	%xmm2, %xmm2, %xmm0
	vfmadd132sd	%xmm5, %xmm4, %xmm0
	vfmadd132sd	%xmm2, %xmm3, %xmm0
	vfmadd132sd	%xmm2, %xmm1, %xmm0
	vmovq	%xmm0, %rdx
	vfmadd213sd	(%rsi,%rax), %xmm2, %xmm1
	xorq	%rdx, %rdi
	imulq	%rcx, %rdi
	vmovq	%xmm1, %rbx
	xorq	%rbx, %rdi
	imulq	%rcx, %rdi
	addq	$8, %rax
	cmpq	$256, %rax
	jne	.L9
	call	print_num
	leaq	zs(%rip), %rax
	movq	%rax, %rcx
	movl	$0, %edx
	leaq	fs(%rip), %rsi
	leaq	gs(%rip), %r11
	vbroadcastsd	.LC6(%rip), %ymm2
	leaq	32+ys(%rip), %r10
	leaq	32+xs(%rip), %r9
	leaq	-32(%r10), %r8
	leaq	-32(%r9), %rdi
.L10:
	vmovaps	(%r11,%rdx), %ymm0
	vmovaps	(%rsi,%rdx), %ymm6
	vfmsub132ps	%ymm6, %ymm6, %ymm0
	vmovaps	%ymm0, (%rsi,%rdx)
	vmulpd	32(%rcx), %ymm2, %ymm0
	vmulpd	(%rcx), %ymm2, %ymm1
	vmovapd	(%r8,%rdx,2), %ymm7
	vfmadd231pd	(%rdi,%rdx,2), %ymm7, %ymm1
	vmovapd	(%r10,%rdx,2), %ymm6
	vfmadd231pd	(%r9,%rdx,2), %ymm6, %ymm0
	vmovapd	%ymm1, (%rcx)
	vmovapd	%ymm0, 32(%rcx)
	addq	$32, %rdx
	addq	$64, %rcx
	cmpq	$128, %rdx
	jne	.L10
	leaq	fs(%rip), %rdx
	leaq	128(%rdx), %rsi
	movq	%rdx, %rcx
	vxorps	%xmm1, %xmm1, %xmm1
.L11:
	vmovss	(%rcx), %xmm0
	vfmadd231ss	%xmm0, %xmm0, %xmm1
	addq	$4, %rcx
	cmpq	%rsi, %rcx
	jne	.L11
	movl	$0, %edi
	movabsq	$1099511628211, %r8
.L12:
	movl	(%rdx), %ecx
	xorq	%rcx, %rdi
	imulq	%r8, %rdi
	addq	$4, %rdx
	cmpq	%rsi, %rdx
	jne	.L12
	leaq	256+zs(%rip), %rcx
	movabsq	$1099511628211, %rdx
.L13:
	xorq	(%rax), %rdi
	imulq	%rdx, %rdi
	addq	$8, %rax
	cmpq	%rcx, %rax
	jne	.L13
	vcvtss2sd	%xmm1, %xmm1, %xmm1
	vmovq	%xmm1, %rax
	xorq	%rax, %rdi
	movabsq	$1099511628211, %rbx
	imulq	%rbx, %rdi
	call	print_num
	vmovapd	xs(%rip), %ymm0
	vmovapd	zs(%rip), %ymm6
	vfmaddsub132pd	ys(%rip), %ymm6, %ymm0
	vmovapd	xs(%rip), %ymm1
	vfmsubadd132pd	%ymm0, %ymm6, %ymm1
	vfnmadd132pd	ys(%rip), %ymm1, %ymm0
	vbroadcastss	.LC12(%rip), %xmm2
	vmovaps	fs(%rip), %xmm1
	vfnmsub132ss	gs(%rip), %xmm2, %xmm1
	vmovq	%xmm0, %r14
	vunpckhpd	%xmm0, %xmm0, %xmm6
	vmovq	%xmm6, %rax
	xorq	%rax, %r14
	imulq	%rbx, %r14
	vextractf128	$0x1, %ymm0, %xmm0
	vmovq	%xmm0, %rdx
	vunpckhpd	%xmm0, %xmm0, %xmm6
	vmovq	%xmm6, %rax
	xorq	%rdx, %rax
	imulq	%rbx, %rax
	xorq	%rax, %r14
	imulq	%rbx, %r14
	vcvtss2sd	%xmm1, %xmm1, %xmm0
	vmovq	%xmm0, %rax
	xorq	%rax, %r14
	imulq	%rbx, %r14
	leaq	modes.0(%rip), %rbx
	leaq	16(%rbx), %r13
	movabsq	$1099511628211, %r12
.L14:
	movl	(%rbx), %edi
	call	fesetround@PLT
	vmovsd	tenth(%rip), %xmm0
	vmovsd	.LC7(%rip), %xmm7
	vfmadd132sd	.LC13(%rip), %xmm7, %xmm0
	vmovq	%xmm0, %rax
	vmovsd	tenth(%rip), %xmm0
	vmovsd	tenth(%rip), %xmm1
	vfmadd213sd	.LC14(%rip), %xmm1, %xmm0
	vmovq	%xmm0, %rdx
	xorq	%r14, %rax
	imulq	%r12, %rax
	xorq	%rdx, %rax
	imulq	%r12, %rax
	movq	%rax, %r14
	addq	$4, %rbx
	cmpq	%r13, %rbx
	jne	.L14
	movl	$0, %edi
	call	fesetround@PLT
	movq	%r14, %rdi
	call	print_num
	movl	$3, %eax
	leaq	-32(%rbp), %rsp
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
