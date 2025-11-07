# exit: 3
	.file	"fma.c"
	.text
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
	vxorps	%xmm3, %xmm3, %xmm3
	leaq	-8+xs(%rip), %r9
	leaq	-8+ys(%rip), %r8
	leaq	-8+zs(%rip), %rdi
	leaq	-4+fs(%rip), %rsi
	leaq	-4+gs(%rip), %rcx
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%r15
	pushq	%r14
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	andq	$-32, %rsp
	subq	$32, %rsp
	.cfi_offset 15, -24
	.cfi_offset 14, -32
	.cfi_offset 13, -40
	.cfi_offset 12, -48
	.cfi_offset 3, -56
	vmovsd	.LC1(%rip), %xmm7
	vmovsd	.LC2(%rip), %xmm6
	movq	%fs:40, %rax
	movq	%rax, 24(%rsp)
	movl	$1, %eax
	vmovq	.LC3(%rip), %xmm5
	vmovss	.LC4(%rip), %xmm4
	.p2align 4,,10
	.p2align 3
.L2:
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
	jne	.L2
	xorl	%edx, %edx
	leaq	ys(%rip), %r9
	leaq	xs(%rip), %r8
	vmovsd	.LC5(%rip), %xmm5
	vmovsd	.LC6(%rip), %xmm4
	vmovsd	.LC7(%rip), %xmm3
	movabsq	$-3750763034362895579, %rcx
	leaq	zs(%rip), %rdi
	movabsq	$1099511628211, %rsi
	.p2align 4,,10
	.p2align 3
.L3:
	vmovsd	(%r8,%rdx), %xmm2
	vmovsd	(%r9,%rdx), %xmm1
	vmovsd	%xmm2, %xmm2, %xmm0
	vfmadd132sd	%xmm5, %xmm4, %xmm0
	vfmadd132sd	%xmm2, %xmm3, %xmm0
	vfmadd132sd	%xmm2, %xmm1, %xmm0
	vfmadd213sd	(%rdi,%rdx), %xmm2, %xmm1
	addq	$8, %rdx
	vmovq	%xmm0, %rax
	vmovq	%xmm1, %rbx
	xorq	%rcx, %rax
	imulq	%rsi, %rax
	xorq	%rbx, %rax
	imulq	%rsi, %rax
	movq	%rax, %rcx
	cmpq	$256, %rdx
	jne	.L3
	movb	$10, 23(%rsp)
	movl	$22, %esi
	movq	%rsp, %rbx
	movabsq	$-3689348814741910323, %r9
	.p2align 4,,10
	.p2align 3
.L4:
	movq	%rcx, %rax
	movq	%rsi, %r8
	mulq	%r9
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%rbx,%rsi)
	movq	%rcx, %rax
	subq	$1, %rsi
	movq	%rdx, %rcx
	cmpq	$9, %rax
	ja	.L4
	movl	$24, %edx
	movl	$1, %eax
	movslq	%r8d, %rsi
	subl	%r8d, %edx
	addq	%rbx, %rsi
	movq	%rax, %rdi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	vmovaps	fs(%rip), %ymm0
	vmovapd	32+xs(%rip), %ymm6
	leaq	fs(%rip), %rax
	vfmsub132ps	gs(%rip), %ymm0, %ymm0
	vmovapd	xs(%rip), %ymm7
	leaq	128(%rax), %rcx
	movq	%rax, %rdx
	vmovaps	%ymm0, fs(%rip)
	vbroadcastsd	.LC6(%rip), %ymm0
	vmulpd	32+zs(%rip), %ymm0, %ymm1
	vfmadd231pd	32+ys(%rip), %ymm6, %ymm1
	vmovapd	64+xs(%rip), %ymm6
	vmulpd	zs(%rip), %ymm0, %ymm2
	vfmadd231pd	ys(%rip), %ymm7, %ymm2
	vmovaps	32+fs(%rip), %ymm7
	vmovapd	%ymm1, 32+zs(%rip)
	vmovaps	32+gs(%rip), %ymm1
	vfmsub132ps	%ymm7, %ymm7, %ymm1
	vmovapd	96+xs(%rip), %ymm7
	vmovapd	%ymm2, zs(%rip)
	vmulpd	64+zs(%rip), %ymm0, %ymm2
	vfmadd231pd	64+ys(%rip), %ymm6, %ymm2
	vmovaps	64+fs(%rip), %ymm6
	vmovaps	%ymm1, 32+fs(%rip)
	vmulpd	96+zs(%rip), %ymm0, %ymm1
	vfmadd231pd	96+ys(%rip), %ymm7, %ymm1
	vmovapd	128+xs(%rip), %ymm7
	vmovapd	%ymm2, 64+zs(%rip)
	vmulpd	128+zs(%rip), %ymm0, %ymm2
	vfmadd231pd	128+ys(%rip), %ymm7, %ymm2
	vmovapd	%ymm1, 96+zs(%rip)
	vmovaps	64+gs(%rip), %ymm1
	vfmsub132ps	%ymm6, %ymm6, %ymm1
	vmovapd	160+xs(%rip), %ymm6
	vmovaps	%ymm1, 64+fs(%rip)
	vmulpd	160+zs(%rip), %ymm0, %ymm1
	vfmadd231pd	160+ys(%rip), %ymm6, %ymm1
	vmovapd	%ymm2, 128+zs(%rip)
	vmovaps	96+fs(%rip), %ymm7
	vmovapd	192+xs(%rip), %ymm6
	vmovapd	%ymm1, 160+zs(%rip)
	vmovaps	96+gs(%rip), %ymm1
	vfmsub132ps	%ymm7, %ymm7, %ymm1
	vmovapd	224+xs(%rip), %ymm7
	vmovaps	%ymm1, 96+fs(%rip)
	vmulpd	224+zs(%rip), %ymm0, %ymm1
	vmulpd	192+zs(%rip), %ymm0, %ymm0
	vfmadd231pd	224+ys(%rip), %ymm7, %ymm1
	vfmadd231pd	192+ys(%rip), %ymm6, %ymm0
	vmovapd	%ymm1, 224+zs(%rip)
	vxorps	%xmm1, %xmm1, %xmm1
	vmovapd	%ymm0, 192+zs(%rip)
	.p2align 4,,10
	.p2align 3
.L5:
	vmovss	(%rdx), %xmm0
	addq	$4, %rdx
	vfmadd231ss	%xmm0, %xmm0, %xmm1
	cmpq	%rdx, %rcx
	jne	.L5
	movabsq	$1099511628211, %rdi
	xorl	%edx, %edx
	.p2align 4,,10
	.p2align 3
.L6:
	movl	(%rax), %esi
	addq	$4, %rax
	xorq	%rsi, %rdx
	imulq	%rdi, %rdx
	cmpq	%rax, %rcx
	jne	.L6
	leaq	zs(%rip), %rax
	movabsq	$1099511628211, %rcx
	leaq	256(%rax), %rsi
	.p2align 4,,10
	.p2align 3
.L7:
	xorq	(%rax), %rdx
	addq	$8, %rax
	imulq	%rcx, %rdx
	cmpq	%rax, %rsi
	jne	.L7
	vcvtss2sd	%xmm1, %xmm1, %xmm1
	vmovq	%xmm1, %rax
	movb	$10, 23(%rsp)
	movl	$22, %esi
	movabsq	$-3689348814741910323, %r9
	xorq	%rax, %rdx
	imulq	%rdx, %rcx
	.p2align 4,,10
	.p2align 3
.L8:
	movq	%rcx, %rax
	movq	%rsi, %r8
	mulq	%r9
	movq	%rcx, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rdi
	addq	%rdi, %rdi
	subq	%rdi, %rax
	addl	$48, %eax
	movb	%al, (%rbx,%rsi)
	movq	%rcx, %rax
	subq	$1, %rsi
	movq	%rdx, %rcx
	cmpq	$9, %rax
	ja	.L8
	movl	$24, %edx
	movl	$1, %eax
	movslq	%r8d, %rsi
	subl	%r8d, %edx
	addq	%rbx, %rsi
	movq	%rax, %rdi
	movslq	%edx, %rdx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	vmovapd	zs(%rip), %ymm6
	vmovapd	xs(%rip), %ymm0
	movabsq	$1099511628211, %r15
	leaq	modes.0(%rip), %r14
	vfmaddsub132pd	ys(%rip), %ymm6, %ymm0
	vmovapd	xs(%rip), %ymm1
	leaq	16(%r14), %r13
	vbroadcastss	.LC12(%rip), %xmm2
	vfmsubadd132pd	%ymm0, %ymm6, %ymm1
	vfnmadd132pd	ys(%rip), %ymm1, %ymm0
	vmovaps	fs(%rip), %xmm1
	vfnmsub132ss	gs(%rip), %xmm2, %xmm1
	vunpckhpd	%xmm0, %xmm0, %xmm6
	vmovq	%xmm0, %r12
	vextractf128	$0x1, %ymm0, %xmm0
	vmovq	%xmm6, %rax
	vunpckhpd	%xmm0, %xmm0, %xmm6
	vmovq	%xmm0, %rdx
	vcvtss2sd	%xmm1, %xmm1, %xmm1
	xorq	%rax, %r12
	vmovq	%xmm6, %rax
	xorq	%rdx, %rax
	imulq	%r15, %r12
	imulq	%r15, %rax
	xorq	%rax, %r12
	vmovq	%xmm1, %rax
	imulq	%r15, %r12
	xorq	%rax, %r12
	imulq	%r15, %r12
	vzeroupper
.L9:
	movl	(%r14), %edi
	addq	$4, %r14
	call	fesetround@PLT
	vmovsd	tenth(%rip), %xmm0
	vmovsd	.LC7(%rip), %xmm3
	vfmadd132sd	.LC13(%rip), %xmm3, %xmm0
	vmovq	%xmm0, %rax
	vmovsd	tenth(%rip), %xmm0
	vmovsd	tenth(%rip), %xmm1
	vfmadd213sd	.LC14(%rip), %xmm1, %xmm0
	xorq	%r12, %rax
	imulq	%r15, %rax
	vmovq	%xmm0, %rdi
	xorq	%rdi, %rax
	imulq	%r15, %rax
	movq	%rax, %r12
	cmpq	%r14, %r13
	jne	.L9
	xorl	%edi, %edi
	call	fesetround@PLT
	movb	$10, 23(%rsp)
	movl	$22, %ecx
	movabsq	$-3689348814741910323, %rdi
	.p2align 4,,10
	.p2align 3
.L10:
	movq	%r12, %rax
	movq	%rcx, %r8
	mulq	%rdi
	movq	%r12, %rax
	shrq	$3, %rdx
	leaq	(%rdx,%rdx,4), %rsi
	addq	%rsi, %rsi
	subq	%rsi, %rax
	addl	$48, %eax
	movb	%al, (%rbx,%rcx)
	movq	%r12, %rax
	subq	$1, %rcx
	movq	%rdx, %r12
	cmpq	$9, %rax
	ja	.L10
	movslq	%r8d, %rdx
	movl	$1, %eax
	leaq	(%rbx,%rdx), %rsi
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
	jne	.L23
	leaq	-40(%rbp), %rsp
	movl	$3, %eax
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%r14
	popq	%r15
	popq	%rbp
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	ret
.L23:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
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
