# exit: 0
	.file	"normalize.c"
	.intel_syntax noprefix
	.text
	.type	sys3, @function
sys3:
.LFB509:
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
.LFE509:
	.size	sys3, .-sys3
	.type	print, @function
print:
.LFB510:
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
.LFE510:
	.size	print, .-print
	.type	print_num, @function
print_num:
.LFB511:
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
.LFE511:
	.size	print_num, .-print_num
	.type	rsqrt_nr, @function
rsqrt_nr:
.LFB512:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 120
	movaps	XMMWORD PTR -240[rbp], xmm0
	movaps	xmm0, XMMWORD PTR -240[rbp]
	movaps	XMMWORD PTR -16[rbp], xmm0
	rsqrtps	xmm0, XMMWORD PTR -16[rbp]
	nop
	movaps	XMMWORD PTR -208[rbp], xmm0
	movaps	xmm0, XMMWORD PTR -240[rbp]
	movaps	XMMWORD PTR -48[rbp], xmm0
	movaps	xmm0, XMMWORD PTR -208[rbp]
	movaps	XMMWORD PTR -32[rbp], xmm0
	movaps	xmm0, XMMWORD PTR -48[rbp]
	mulps	xmm0, XMMWORD PTR -32[rbp]
	movaps	XMMWORD PTR -80[rbp], xmm0
	movaps	xmm0, XMMWORD PTR -208[rbp]
	movaps	XMMWORD PTR -64[rbp], xmm0
	movaps	xmm0, XMMWORD PTR -80[rbp]
	mulps	xmm0, XMMWORD PTR -64[rbp]
	movaps	XMMWORD PTR -192[rbp], xmm0
	movss	xmm0, DWORD PTR .LC0[rip]
	movss	DWORD PTR -212[rbp], xmm0
	movss	xmm0, DWORD PTR -212[rbp]
	shufps	xmm0, xmm0, 0
	movaps	XMMWORD PTR -112[rbp], xmm0
	movaps	xmm0, XMMWORD PTR -192[rbp]
	movaps	XMMWORD PTR -96[rbp], xmm0
	movaps	xmm0, XMMWORD PTR -112[rbp]
	subps	xmm0, XMMWORD PTR -96[rbp]
	movss	xmm1, DWORD PTR .LC1[rip]
	movss	DWORD PTR -216[rbp], xmm1
	movss	xmm1, DWORD PTR -216[rbp]
	shufps	xmm1, xmm1, 0
	movaps	XMMWORD PTR -144[rbp], xmm1
	movaps	xmm1, XMMWORD PTR -208[rbp]
	movaps	XMMWORD PTR -128[rbp], xmm1
	movaps	xmm1, XMMWORD PTR -144[rbp]
	mulps	xmm1, XMMWORD PTR -128[rbp]
	movaps	XMMWORD PTR -176[rbp], xmm1
	movaps	XMMWORD PTR -160[rbp], xmm0
	movaps	xmm0, XMMWORD PTR -176[rbp]
	mulps	xmm0, XMMWORD PTR -160[rbp]
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE512:
	.size	rsqrt_nr, .-rsqrt_nr
	.type	rcp_nr, @function
rcp_nr:
.LFB513:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 56
	movaps	XMMWORD PTR -176[rbp], xmm0
	movaps	xmm0, XMMWORD PTR -176[rbp]
	movaps	XMMWORD PTR -16[rbp], xmm0
	rcpps	xmm0, XMMWORD PTR -16[rbp]
	nop
	movaps	XMMWORD PTR -160[rbp], xmm0
	movaps	xmm0, XMMWORD PTR -176[rbp]
	movaps	XMMWORD PTR -48[rbp], xmm0
	movaps	xmm0, XMMWORD PTR -160[rbp]
	movaps	XMMWORD PTR -32[rbp], xmm0
	movaps	xmm0, XMMWORD PTR -48[rbp]
	mulps	xmm0, XMMWORD PTR -32[rbp]
	movaps	XMMWORD PTR -80[rbp], xmm0
	movaps	xmm0, XMMWORD PTR -160[rbp]
	movaps	XMMWORD PTR -64[rbp], xmm0
	movaps	xmm0, XMMWORD PTR -80[rbp]
	mulps	xmm0, XMMWORD PTR -64[rbp]
	movaps	xmm1, XMMWORD PTR -160[rbp]
	movaps	XMMWORD PTR -112[rbp], xmm1
	movaps	xmm1, XMMWORD PTR -160[rbp]
	movaps	XMMWORD PTR -96[rbp], xmm1
	movaps	xmm1, XMMWORD PTR -112[rbp]
	addps	xmm1, XMMWORD PTR -96[rbp]
	movaps	XMMWORD PTR -144[rbp], xmm1
	movaps	XMMWORD PTR -128[rbp], xmm0
	movaps	xmm0, XMMWORD PTR -144[rbp]
	subps	xmm0, XMMWORD PTR -128[rbp]
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE513:
	.size	rcp_nr, .-rcp_nr
	.globl	main
	.type	main, @function
main:
.LFB514:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	sub	rsp, 544
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR -8[rbp], rax
	xor	eax, eax
	movss	xmm0, DWORD PTR .LC0[rip]
	movss	DWORD PTR -472[rbp], xmm0
	movss	xmm0, DWORD PTR .LC2[rip]
	movss	DWORD PTR -468[rbp], xmm0
	movss	xmm0, DWORD PTR .LC3[rip]
	movss	DWORD PTR -464[rbp], xmm0
	movss	xmm0, DWORD PTR .LC4[rip]
	movss	DWORD PTR -460[rbp], xmm0
	movss	xmm0, DWORD PTR -460[rbp]
	movss	xmm1, DWORD PTR -464[rbp]
	movaps	xmm2, xmm1
	unpcklps	xmm2, xmm0
	movss	xmm1, DWORD PTR -468[rbp]
	movss	xmm0, DWORD PTR -472[rbp]
	unpcklps	xmm0, xmm1
	movlhps	xmm0, xmm2
	movaps	XMMWORD PTR -432[rbp], xmm0
	movss	xmm0, DWORD PTR .LC5[rip]
	movss	DWORD PTR -488[rbp], xmm0
	movss	xmm0, DWORD PTR .LC2[rip]
	movss	DWORD PTR -484[rbp], xmm0
	movss	xmm0, DWORD PTR .LC6[rip]
	movss	DWORD PTR -480[rbp], xmm0
	movss	xmm0, DWORD PTR .LC7[rip]
	movss	DWORD PTR -476[rbp], xmm0
	movss	xmm0, DWORD PTR -476[rbp]
	movss	xmm1, DWORD PTR -480[rbp]
	movaps	xmm2, xmm1
	unpcklps	xmm2, xmm0
	movss	xmm1, DWORD PTR -484[rbp]
	movss	xmm0, DWORD PTR -488[rbp]
	unpcklps	xmm0, xmm1
	movlhps	xmm0, xmm2
	movaps	XMMWORD PTR -416[rbp], xmm0
	pxor	xmm0, xmm0
	movss	DWORD PTR -504[rbp], xmm0
	movss	xmm0, DWORD PTR .LC2[rip]
	movss	DWORD PTR -500[rbp], xmm0
	movss	xmm0, DWORD PTR .LC1[rip]
	movss	DWORD PTR -496[rbp], xmm0
	movss	xmm0, DWORD PTR .LC9[rip]
	movss	DWORD PTR -492[rbp], xmm0
	movss	xmm0, DWORD PTR -492[rbp]
	movss	xmm1, DWORD PTR -496[rbp]
	movaps	xmm2, xmm1
	unpcklps	xmm2, xmm0
	movss	xmm1, DWORD PTR -500[rbp]
	movss	xmm0, DWORD PTR -504[rbp]
	unpcklps	xmm0, xmm1
	movlhps	xmm0, xmm2
	movaps	XMMWORD PTR -400[rbp], xmm0
	movaps	xmm0, XMMWORD PTR -400[rbp]
	movaps	XMMWORD PTR -96[rbp], xmm0
	movaps	xmm0, XMMWORD PTR -400[rbp]
	movaps	XMMWORD PTR -80[rbp], xmm0
	movaps	xmm0, XMMWORD PTR -96[rbp]
	mulps	xmm0, XMMWORD PTR -80[rbp]
	movaps	xmm1, XMMWORD PTR -416[rbp]
	movaps	XMMWORD PTR -128[rbp], xmm1
	movaps	xmm1, XMMWORD PTR -416[rbp]
	movaps	XMMWORD PTR -112[rbp], xmm1
	movaps	xmm1, XMMWORD PTR -128[rbp]
	mulps	xmm1, XMMWORD PTR -112[rbp]
	movaps	xmm2, XMMWORD PTR -432[rbp]
	movaps	XMMWORD PTR -160[rbp], xmm2
	movaps	xmm2, XMMWORD PTR -432[rbp]
	movaps	XMMWORD PTR -144[rbp], xmm2
	movaps	xmm2, XMMWORD PTR -160[rbp]
	mulps	xmm2, XMMWORD PTR -144[rbp]
	movaps	XMMWORD PTR -192[rbp], xmm2
	movaps	XMMWORD PTR -176[rbp], xmm1
	movaps	xmm1, XMMWORD PTR -192[rbp]
	addps	xmm1, XMMWORD PTR -176[rbp]
	movaps	XMMWORD PTR -224[rbp], xmm1
	movaps	XMMWORD PTR -208[rbp], xmm0
	movaps	xmm0, XMMWORD PTR -224[rbp]
	addps	xmm0, XMMWORD PTR -208[rbp]
	movaps	XMMWORD PTR -384[rbp], xmm0
	movaps	xmm0, XMMWORD PTR -384[rbp]
	call	rsqrt_nr
	movaps	XMMWORD PTR -368[rbp], xmm0
	movaps	xmm0, XMMWORD PTR -416[rbp]
	movaps	XMMWORD PTR -256[rbp], xmm0
	movaps	xmm0, XMMWORD PTR -368[rbp]
	movaps	XMMWORD PTR -240[rbp], xmm0
	movaps	xmm0, XMMWORD PTR -256[rbp]
	mulps	xmm0, XMMWORD PTR -240[rbp]
	lea	rax, -64[rbp]
	mov	QWORD PTR -440[rbp], rax
	movaps	XMMWORD PTR -272[rbp], xmm0
	movaps	xmm0, XMMWORD PTR -272[rbp]
	mov	rax, QWORD PTR -440[rbp]
	movups	XMMWORD PTR [rax], xmm0
	nop
	movaps	xmm0, XMMWORD PTR -384[rbp]
	movaps	XMMWORD PTR -288[rbp], xmm0
	rsqrtps	xmm0, XMMWORD PTR -288[rbp]
	nop
	lea	rax, -48[rbp]
	mov	QWORD PTR -448[rbp], rax
	movaps	XMMWORD PTR -304[rbp], xmm0
	movaps	xmm0, XMMWORD PTR -304[rbp]
	mov	rax, QWORD PTR -448[rbp]
	movups	XMMWORD PTR [rax], xmm0
	nop
	movss	xmm0, DWORD PTR .LC0[rip]
	movss	DWORD PTR -520[rbp], xmm0
	movss	xmm0, DWORD PTR .LC10[rip]
	movss	DWORD PTR -516[rbp], xmm0
	movss	xmm0, DWORD PTR .LC11[rip]
	movss	DWORD PTR -512[rbp], xmm0
	movss	xmm0, DWORD PTR .LC12[rip]
	movss	DWORD PTR -508[rbp], xmm0
	movss	xmm0, DWORD PTR -508[rbp]
	movss	xmm1, DWORD PTR -512[rbp]
	movaps	xmm2, xmm1
	unpcklps	xmm2, xmm0
	movss	xmm1, DWORD PTR -516[rbp]
	movss	xmm0, DWORD PTR -520[rbp]
	unpcklps	xmm0, xmm1
	movlhps	xmm0, xmm2
	call	rcp_nr
	movss	xmm1, DWORD PTR .LC13[rip]
	movss	DWORD PTR -524[rbp], xmm1
	movss	xmm1, DWORD PTR -524[rbp]
	shufps	xmm1, xmm1, 0
	movaps	XMMWORD PTR -336[rbp], xmm1
	movaps	XMMWORD PTR -320[rbp], xmm0
	movaps	xmm0, XMMWORD PTR -336[rbp]
	mulps	xmm0, XMMWORD PTR -320[rbp]
	lea	rax, -32[rbp]
	mov	QWORD PTR -456[rbp], rax
	movaps	XMMWORD PTR -352[rbp], xmm0
	movaps	xmm0, XMMWORD PTR -352[rbp]
	mov	rax, QWORD PTR -456[rbp]
	movups	XMMWORD PTR [rax], xmm0
	nop
	mov	DWORD PTR -528[rbp], 0
	jmp	.L38
.L39:
	lea	rax, -48[rbp]
	mov	edx, DWORD PTR -528[rbp]
	movsx	rdx, edx
	sal	rdx, 2
	add	rax, rdx
	mov	eax, DWORD PTR [rax]
	mov	DWORD PTR -532[rbp], eax
	mov	eax, DWORD PTR -532[rbp]
	mov	eax, eax
	mov	rdi, rax
	call	print_num
	mov	eax, DWORD PTR -528[rbp]
	cdqe
	movss	xmm1, DWORD PTR -64[rbp+rax*4]
	movss	xmm0, DWORD PTR .LC12[rip]
	mulss	xmm0, xmm1
	cvttss2si	rax, xmm0
	mov	eax, eax
	mov	rdi, rax
	call	print_num
	lea	rax, -32[rbp]
	mov	edx, DWORD PTR -528[rbp]
	movsx	rdx, edx
	sal	rdx, 2
	add	rax, rdx
	mov	eax, DWORD PTR [rax]
	mov	DWORD PTR -532[rbp], eax
	mov	eax, DWORD PTR -532[rbp]
	mov	eax, eax
	mov	rdi, rax
	call	print_num
	add	DWORD PTR -528[rbp], 1
.L38:
	cmp	DWORD PTR -528[rbp], 3
	jle	.L39
	mov	eax, 0
	mov	rdx, QWORD PTR -8[rbp]
	sub	rdx, QWORD PTR fs:40
	je	.L41
	call	__stack_chk_fail@PLT
.L41:
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE514:
	.size	main, .-main
	.section	.rodata
	.align 4
.LC0:
	.long	1077936128
	.align 4
.LC1:
	.long	1056964608
	.align 4
.LC2:
	.long	1065353216
	.align 4
.LC3:
	.long	-1071644672
	.align 4
.LC4:
	.long	1040187392
	.align 4
.LC5:
	.long	1082130432
	.align 4
.LC6:
	.long	1086324736
	.align 4
.LC7:
	.long	1091567616
	.align 4
.LC9:
	.long	-1059061760
	.align 4
.LC10:
	.long	1088421888
	.align 4
.LC11:
	.long	1048576000
	.align 4
.LC12:
	.long	1232348160
	.align 4
.LC13:
	.long	1120403456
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
