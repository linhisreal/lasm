# exit: 5
	.file	"simd.c"
	.intel_syntax noprefix
	.text
	.type	sys3, @function
sys3:
.LFB4863:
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
.LFE4863:
	.size	sys3, .-sys3
	.type	print, @function
print:
.LFB4864:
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
.LFE4864:
	.size	print, .-print
	.type	print_num, @function
print_num:
.LFB4865:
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
.LFE4865:
	.size	print_num, .-print_num
	.local	px
	.comm	px,64,32
	.local	py
	.comm	py,64,32
	.local	sw
	.comm	sw,128,32
	.local	si
	.comm	si,256,32
	.local	sj
	.comm	sj,256,32
	.data
	.align 4
	.type	seed, @object
	.size	seed, 4
seed:
	.long	99
	.text
	.type	mix, @function
mix:
.LFB4866:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	mov	QWORD PTR -8[rbp], rdi
	mov	QWORD PTR -16[rbp], rsi
	mov	rax, QWORD PTR -8[rbp]
	xor	rax, QWORD PTR -16[rbp]
	movabs	rdx, 1099511628211
	imul	rax, rdx
	pop	rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4866:
	.size	mix, .-mix
	.type	fold, @function
fold:
.LFB4867:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	push	r13
	push	r12
	push	rbx
	and	rsp, -32
	sub	rsp, 160
	.cfi_offset 13, -24
	.cfi_offset 12, -32
	.cfi_offset 3, -40
	vmovdqa	YMMWORD PTR [rsp], ymm0
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 152[rsp], rax
	xor	eax, eax
	lea	rax, 112[rsp]
	mov	QWORD PTR 56[rsp], rax
	vmovdqa	ymm0, YMMWORD PTR [rsp]
	vmovdqa	YMMWORD PTR 64[rsp], ymm0
	vmovdqa	ymm0, YMMWORD PTR 64[rsp]
	mov	rax, QWORD PTR 56[rsp]
	vmovdqu	YMMWORD PTR [rax], ymm0
	nop
	mov	rbx, QWORD PTR 136[rsp]
	mov	r12, QWORD PTR 128[rsp]
	mov	r13, QWORD PTR 120[rsp]
	mov	rax, QWORD PTR 112[rsp]
	mov	rsi, rax
	mov	edi, 0
	call	mix
	mov	rsi, r13
	mov	rdi, rax
	call	mix
	mov	rsi, r12
	mov	rdi, rax
	call	mix
	mov	rsi, rbx
	mov	rdi, rax
	call	mix
	mov	rdx, QWORD PTR 152[rsp]
	sub	rdx, QWORD PTR fs:40
	je	.L11
	call	__stack_chk_fail@PLT
.L11:
	lea	rsp, -24[rbp]
	pop	rbx
	pop	r12
	pop	r13
	pop	rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4867:
	.size	fold, .-fold
	.globl	main
	.type	main, @function
main:
.LFB4868:
	.cfi_startproc
	endbr64
	lea	r10, 8[rsp]
	.cfi_def_cfa 10, 0
	and	rsp, -32
	push	QWORD PTR -8[r10]
	push	rbp
	mov	rbp, rsp
	.cfi_escape 0x10,0x6,0x2,0x76,0
	push	r15
	push	r14
	push	r13
	push	r12
	push	r10
	.cfi_escape 0xf,0x3,0x76,0x58,0x6
	.cfi_escape 0x10,0xf,0x2,0x76,0x78
	.cfi_escape 0x10,0xe,0x2,0x76,0x70
	.cfi_escape 0x10,0xd,0x2,0x76,0x68
	.cfi_escape 0x10,0xc,0x2,0x76,0x60
	push	rbx
	sub	rsp, 1632
	.cfi_escape 0x10,0x3,0x2,0x76,0x50
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR -56[rbp], rax
	xor	eax, eax
	mov	eax, DWORD PTR seed[rip]
	mov	DWORD PTR -1620[rbp], eax
	mov	DWORD PTR -1616[rbp], 0
	jmp	.L13
.L14:
	mov	eax, DWORD PTR -1620[rbp]
	imul	eax, eax, 1664525
	add	eax, 1013904223
	mov	DWORD PTR -1620[rbp], eax
	mov	eax, DWORD PTR -1620[rbp]
	shr	eax, 24
	mov	ecx, eax
	mov	eax, DWORD PTR -1616[rbp]
	cdqe
	lea	rdx, px[rip]
	mov	BYTE PTR [rax+rdx], cl
	mov	eax, DWORD PTR -1620[rbp]
	shr	eax, 16
	mov	ecx, eax
	mov	eax, DWORD PTR -1616[rbp]
	cdqe
	lea	rdx, py[rip]
	mov	BYTE PTR [rax+rdx], cl
	mov	eax, DWORD PTR -1620[rbp]
	shr	eax, 8
	mov	ecx, eax
	mov	eax, DWORD PTR -1616[rbp]
	cdqe
	lea	rdx, [rax+rax]
	lea	rax, sw[rip]
	mov	WORD PTR [rdx+rax], cx
	mov	eax, DWORD PTR -1620[rbp]
	sar	eax, 7
	mov	ecx, eax
	mov	eax, DWORD PTR -1616[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	lea	rax, si[rip]
	mov	DWORD PTR [rdx+rax], ecx
	add	DWORD PTR -1616[rbp], 1
.L13:
	cmp	DWORD PTR -1616[rbp], 63
	jle	.L14
	mov	DWORD PTR -1612[rbp], 0
	jmp	.L15
.L16:
	mov	eax, DWORD PTR -1612[rbp]
	cdqe
	lea	rdx, px[rip]
	movzx	eax, BYTE PTR [rax+rdx]
	movzx	edx, al
	mov	eax, DWORD PTR -1612[rbp]
	cdqe
	lea	rcx, py[rip]
	movzx	eax, BYTE PTR [rax+rcx]
	movzx	eax, al
	add	eax, edx
	mov	DWORD PTR -1600[rbp], eax
	mov	eax, DWORD PTR -1600[rbp]
	mov	edx, 255
	cmp	eax, edx
	cmovg	eax, edx
	mov	ecx, eax
	mov	eax, DWORD PTR -1612[rbp]
	cdqe
	lea	rdx, px[rip]
	mov	BYTE PTR [rax+rdx], cl
	mov	eax, DWORD PTR -1612[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	lea	rax, si[rip]
	mov	eax, DWORD PTR [rdx+rax]
	mov	edx, eax
	neg	edx
	cmovns	eax, edx
	mov	ecx, eax
	mov	eax, DWORD PTR -1612[rbp]
	cdqe
	lea	rdx, [rax+rax]
	lea	rax, sw[rip]
	movzx	eax, WORD PTR [rdx+rax]
	sar	ax, 3
	movsx	edx, ax
	mov	eax, edx
	sal	eax, 2
	add	eax, edx
	add	ecx, eax
	mov	eax, DWORD PTR -1612[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	lea	rax, sj[rip]
	mov	DWORD PTR [rdx+rax], ecx
	mov	eax, DWORD PTR -1612[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	lea	rax, sj[rip]
	mov	edx, DWORD PTR [rdx+rax]
	mov	eax, DWORD PTR -1612[rbp]
	cdqe
	lea	rcx, 0[0+rax*4]
	lea	rax, si[rip]
	mov	eax, DWORD PTR [rcx+rax]
	cmp	edx, eax
	cmovge	eax, edx
	mov	edx, DWORD PTR -1612[rbp]
	movsx	rdx, edx
	lea	rcx, 0[0+rdx*4]
	lea	rdx, si[rip]
	mov	DWORD PTR [rcx+rdx], eax
	add	DWORD PTR -1612[rbp], 1
.L15:
	cmp	DWORD PTR -1612[rbp], 63
	jle	.L16
	movabs	rax, -3750763034362895579
	mov	QWORD PTR -1592[rbp], rax
	mov	DWORD PTR -1608[rbp], 0
	mov	DWORD PTR -1604[rbp], 0
	jmp	.L17
.L18:
	mov	eax, DWORD PTR -1604[rbp]
	cdqe
	lea	rdx, px[rip]
	movzx	eax, BYTE PTR [rax+rdx]
	movzx	edx, al
	mov	eax, DWORD PTR -1604[rbp]
	cdqe
	lea	rcx, py[rip]
	movzx	eax, BYTE PTR [rax+rcx]
	movzx	eax, al
	imul	eax, edx
	add	DWORD PTR -1608[rbp], eax
	mov	eax, DWORD PTR -1604[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	lea	rax, si[rip]
	mov	eax, DWORD PTR [rdx+rax]
	mov	ecx, eax
	mov	eax, DWORD PTR -1604[rbp]
	cdqe
	lea	rdx, 0[0+rax*4]
	lea	rax, sj[rip]
	mov	eax, DWORD PTR [rdx+rax]
	xor	eax, ecx
	mov	edx, eax
	mov	rax, QWORD PTR -1592[rbp]
	mov	rsi, rdx
	mov	rdi, rax
	call	mix
	mov	QWORD PTR -1592[rbp], rax
	add	DWORD PTR -1604[rbp], 1
.L17:
	cmp	DWORD PTR -1604[rbp], 63
	jle	.L18
	mov	edx, DWORD PTR -1608[rbp]
	mov	rax, QWORD PTR -1592[rbp]
	mov	rsi, rdx
	mov	rdi, rax
	call	mix
	mov	QWORD PTR -1592[rbp], rax
	mov	rax, QWORD PTR -1592[rbp]
	mov	rdi, rax
	call	print_num
	lea	rax, px[rip]
	mov	QWORD PTR -1544[rbp], rax
	mov	rax, QWORD PTR -1544[rbp]
	vmovdqu	xmm0, XMMWORD PTR [rax]
	vmovdqa	XMMWORD PTR -1520[rbp], xmm0
	lea	rax, py[rip]
	mov	QWORD PTR -1552[rbp], rax
	mov	rax, QWORD PTR -1552[rbp]
	vmovdqu	xmm0, XMMWORD PTR [rax]
	vmovdqa	XMMWORD PTR -1504[rbp], xmm0
	mov	BYTE PTR -1637[rbp], -113
	movsx	edx, BYTE PTR -1637[rbp]
	movsx	ecx, BYTE PTR -1637[rbp]
	movsx	esi, BYTE PTR -1637[rbp]
	movsx	edi, BYTE PTR -1637[rbp]
	movsx	r8d, BYTE PTR -1637[rbp]
	movsx	r9d, BYTE PTR -1637[rbp]
	movsx	r10d, BYTE PTR -1637[rbp]
	movsx	r11d, BYTE PTR -1637[rbp]
	movsx	ebx, BYTE PTR -1637[rbp]
	movsx	r12d, BYTE PTR -1637[rbp]
	movsx	r13d, BYTE PTR -1637[rbp]
	movsx	r14d, BYTE PTR -1637[rbp]
	movsx	r15d, BYTE PTR -1637[rbp]
	movsx	eax, BYTE PTR -1637[rbp]
	mov	DWORD PTR -1652[rbp], eax
	movsx	eax, BYTE PTR -1637[rbp]
	mov	DWORD PTR -1656[rbp], eax
	movsx	eax, BYTE PTR -1637[rbp]
	mov	BYTE PTR -1636[rbp], al
	movzx	eax, BYTE PTR -1656[rbp]
	mov	BYTE PTR -1635[rbp], al
	movzx	eax, BYTE PTR -1652[rbp]
	mov	BYTE PTR -1634[rbp], al
	mov	BYTE PTR -1633[rbp], r15b
	mov	BYTE PTR -1632[rbp], r14b
	mov	BYTE PTR -1631[rbp], r13b
	mov	BYTE PTR -1630[rbp], r12b
	mov	BYTE PTR -1629[rbp], bl
	mov	BYTE PTR -1628[rbp], r11b
	mov	BYTE PTR -1627[rbp], r10b
	mov	BYTE PTR -1626[rbp], r9b
	mov	BYTE PTR -1625[rbp], r8b
	mov	BYTE PTR -1624[rbp], dil
	mov	BYTE PTR -1623[rbp], sil
	mov	BYTE PTR -1622[rbp], cl
	mov	BYTE PTR -1621[rbp], dl
	movzx	eax, BYTE PTR -1621[rbp]
	vmovd	xmm0, eax
	movzx	eax, BYTE PTR -1622[rbp]
	vpinsrb	xmm0, xmm0, eax, 1
	vmovdqa	xmm1, xmm0
	movzx	eax, BYTE PTR -1623[rbp]
	vmovd	xmm0, eax
	movzx	eax, BYTE PTR -1624[rbp]
	vpinsrb	xmm0, xmm0, eax, 1
	vmovdqa	xmm8, xmm0
	movzx	eax, BYTE PTR -1625[rbp]
	vmovd	xmm0, eax
	movzx	eax, BYTE PTR -1626[rbp]
	vpinsrb	xmm0, xmm0, eax, 1
	vmovdqa	xmm4, xmm0
	movzx	eax, BYTE PTR -1627[rbp]
	vmovd	xmm0, eax
	movzx	eax, BYTE PTR -1628[rbp]
	vpinsrb	xmm0, xmm0, eax, 1
	vmovdqa	xmm7, xmm0
	movzx	eax, BYTE PTR -1629[rbp]
	vmovd	xmm0, eax
	movzx	eax, BYTE PTR -1630[rbp]
	vpinsrb	xmm0, xmm0, eax, 1
	vmovdqa	xmm2, xmm0
	movzx	eax, BYTE PTR -1631[rbp]
	vmovd	xmm0, eax
	movzx	eax, BYTE PTR -1632[rbp]
	vpinsrb	xmm0, xmm0, eax, 1
	vmovdqa	xmm6, xmm0
	movzx	eax, BYTE PTR -1633[rbp]
	vmovd	xmm0, eax
	movzx	eax, BYTE PTR -1634[rbp]
	vpinsrb	xmm0, xmm0, eax, 1
	vmovdqa	xmm3, xmm0
	movzx	eax, BYTE PTR -1635[rbp]
	vmovd	xmm0, eax
	movzx	eax, BYTE PTR -1636[rbp]
	vpinsrb	xmm0, xmm0, eax, 1
	vmovdqa	xmm5, xmm0
	vpunpcklwd	xmm0, xmm1, xmm8
	vmovdqa	xmm1, xmm0
	vpunpcklwd	xmm0, xmm4, xmm7
	vmovdqa	xmm4, xmm0
	vpunpcklwd	xmm0, xmm2, xmm6
	vmovdqa	xmm2, xmm0
	vpunpcklwd	xmm0, xmm3, xmm5
	vmovdqa	xmm3, xmm0
	vpunpckldq	xmm0, xmm1, xmm4
	vmovdqa	xmm1, xmm0
	vpunpckldq	xmm0, xmm2, xmm3
	vpunpcklqdq	xmm0, xmm1, xmm0
	vmovdqa	xmm1, xmm0
	nop
	vmovdqa	xmm0, XMMWORD PTR -1504[rbp]
	vmovdqa	XMMWORD PTR -1008[rbp], xmm0
	vmovdqa	XMMWORD PTR -992[rbp], xmm1
	vmovdqa	xmm1, XMMWORD PTR -1008[rbp]
	vmovdqa	xmm0, XMMWORD PTR -992[rbp]
	vpand	xmm0, xmm1, xmm0
	vmovdqa	xmm1, xmm0
	vmovdqa	xmm0, XMMWORD PTR -1520[rbp]
	vmovdqa	XMMWORD PTR -1040[rbp], xmm0
	vmovdqa	XMMWORD PTR -1024[rbp], xmm1
	vmovdqa	xmm1, XMMWORD PTR -1024[rbp]
	vmovdqa	xmm0, XMMWORD PTR -1040[rbp]
	vpshufb	xmm0, xmm0, xmm1
	vmovdqa	XMMWORD PTR -1488[rbp], xmm0
	vmovdqa	xmm0, XMMWORD PTR -1520[rbp]
	vmovdqa	XMMWORD PTR -1072[rbp], xmm0
	vmovdqa	xmm0, XMMWORD PTR -1504[rbp]
	vmovdqa	XMMWORD PTR -1056[rbp], xmm0
	vmovdqa	xmm1, XMMWORD PTR -1056[rbp]
	vmovdqa	xmm0, XMMWORD PTR -1072[rbp]
	vpsadbw	xmm0, xmm0, xmm1
	nop
	vmovdqa	xmm1, XMMWORD PTR -1520[rbp]
	vmovdqa	XMMWORD PTR -1104[rbp], xmm1
	vmovdqa	xmm1, XMMWORD PTR -1504[rbp]
	vmovdqa	XMMWORD PTR -1088[rbp], xmm1
	vmovdqa	xmm2, XMMWORD PTR -1088[rbp]
	vmovdqa	xmm1, XMMWORD PTR -1104[rbp]
	vpmaddubsw	xmm1, xmm1, xmm2
	vmovdqa	XMMWORD PTR -1136[rbp], xmm1
	vmovdqa	XMMWORD PTR -1120[rbp], xmm0
	vmovdqa	xmm1, XMMWORD PTR -1120[rbp]
	vmovdqa	xmm0, XMMWORD PTR -1136[rbp]
	vpackuswb	xmm0, xmm0, xmm1
	vmovdqa	XMMWORD PTR -1472[rbp], xmm0
	vmovdqa	xmm0, XMMWORD PTR -1520[rbp]
	vmovdqa	XMMWORD PTR -1168[rbp], xmm0
	vmovdqa	xmm0, XMMWORD PTR -1504[rbp]
	vmovdqa	XMMWORD PTR -1152[rbp], xmm0
	vmovdqa	xmm0, XMMWORD PTR -1168[rbp]
	vmovdqa	xmm1, XMMWORD PTR -1152[rbp]
	vpcmpgtb	xmm0, xmm0, xmm1
	vmovdqa	xmm1, xmm0
	vmovdqa	xmm0, XMMWORD PTR -1488[rbp]
	vmovdqa	XMMWORD PTR -1216[rbp], xmm0
	vmovdqa	xmm0, XMMWORD PTR -1472[rbp]
	vmovdqa	XMMWORD PTR -1200[rbp], xmm0
	vmovdqa	XMMWORD PTR -1184[rbp], xmm1
	vmovdqa	xmm0, XMMWORD PTR -1184[rbp]
	vmovdqa	xmm2, XMMWORD PTR -1200[rbp]
	vmovdqa	xmm1, XMMWORD PTR -1216[rbp]
	vpxor	xmm3, xmm3, xmm3
	vpcmpgtb	xmm0, xmm3, xmm0
	vpblendvb	xmm0, xmm1, xmm2, xmm0
	vmovdqa	XMMWORD PTR -1456[rbp], xmm0
	mov	QWORD PTR -1584[rbp], 0
	vmovdqa	xmm0, XMMWORD PTR -1456[rbp]
	vmovdqa	XMMWORD PTR -1232[rbp], xmm0
	vmovdqa	xmm0, XMMWORD PTR -1232[rbp]
	vpmovmskb	eax, xmm0
	movsx	rdx, eax
	mov	rax, QWORD PTR -1584[rbp]
	mov	rsi, rdx
	mov	rdi, rax
	call	mix
	mov	QWORD PTR -1584[rbp], rax
	vmovdqa	xmm0, XMMWORD PTR -1520[rbp]
	vmovdqa	XMMWORD PTR -1264[rbp], xmm0
	vmovdqa	xmm0, XMMWORD PTR -1504[rbp]
	vmovdqa	XMMWORD PTR -1248[rbp], xmm0
	mov	eax, 0
	vmovdqa	xmm0, XMMWORD PTR -1264[rbp]
	vptest	xmm0, XMMWORD PTR -1248[rbp]
	sete	al
	mov	edx, eax
	vmovdqa	xmm0, XMMWORD PTR -1488[rbp]
	vmovdqa	XMMWORD PTR -1296[rbp], xmm0
	vmovdqa	xmm0, XMMWORD PTR -1472[rbp]
	vmovdqa	XMMWORD PTR -1280[rbp], xmm0
	mov	eax, 0
	vmovdqa	xmm0, XMMWORD PTR -1296[rbp]
	vptest	xmm0, XMMWORD PTR -1280[rbp]
	setb	al
	add	eax, eax
	add	eax, edx
	movsx	rdx, eax
	mov	rax, QWORD PTR -1584[rbp]
	mov	rsi, rdx
	mov	rdi, rax
	call	mix
	mov	QWORD PTR -1584[rbp], rax
	vmovdqa	xmm0, XMMWORD PTR -1504[rbp]
	vmovdqa	XMMWORD PTR -1312[rbp], xmm0
	vmovdqa	xmm0, XMMWORD PTR -1312[rbp]
	vphminposuw	xmm0, xmm0
	vpextrw	eax, xmm0, 0
	movzx	edx, ax
	mov	rax, QWORD PTR -1584[rbp]
	mov	rsi, rdx
	mov	rdi, rax
	call	mix
	mov	QWORD PTR -1584[rbp], rax
	vmovdqa	xmm0, XMMWORD PTR -1520[rbp]
	vmovdqa	XMMWORD PTR -1344[rbp], xmm0
	vmovdqa	xmm0, XMMWORD PTR -1456[rbp]
	vmovdqa	XMMWORD PTR -1328[rbp], xmm0
	vmovdqa	xmm1, XMMWORD PTR -1328[rbp]
	vmovdqa	xmm0, XMMWORD PTR -1344[rbp]
	vphaddsw	xmm0, xmm0, xmm1
	vmovdqa	XMMWORD PTR -1536[rbp], xmm0
	mov	rax, QWORD PTR -1536[rbp]
	mov	rdx, rax
	mov	rax, QWORD PTR -1584[rbp]
	mov	rsi, rdx
	mov	rdi, rax
	call	mix
	mov	QWORD PTR -1584[rbp], rax
	mov	rax, QWORD PTR -1584[rbp]
	mov	rdi, rax
	call	print_num
	lea	rax, si[rip]
	mov	QWORD PTR -1560[rbp], rax
	mov	rax, QWORD PTR -1560[rbp]
	vmovdqu	ymm0, YMMWORD PTR [rax]
	vmovdqa	YMMWORD PTR -976[rbp], ymm0
	lea	rax, sj[rip]
	mov	QWORD PTR -1568[rbp], rax
	mov	rax, QWORD PTR -1568[rbp]
	vmovdqu	ymm0, YMMWORD PTR [rax]
	vmovdqa	YMMWORD PTR -944[rbp], ymm0
	mov	DWORD PTR -1596[rbp], 7
	vpbroadcastd	ymm0, DWORD PTR -1596[rbp]
	vmovdqa	ymm1, ymm0
	vmovdqa	ymm0, YMMWORD PTR -944[rbp]
	vmovdqa	YMMWORD PTR -144[rbp], ymm0
	vmovdqa	YMMWORD PTR -112[rbp], ymm1
	vmovdqa	ymm1, YMMWORD PTR -144[rbp]
	vmovdqa	ymm0, YMMWORD PTR -112[rbp]
	vpand	ymm0, ymm1, ymm0
	vmovdqa	YMMWORD PTR -912[rbp], ymm0
	vmovdqa	ymm0, YMMWORD PTR -976[rbp]
	vmovdqa	YMMWORD PTR -208[rbp], ymm0
	vmovdqa	ymm0, YMMWORD PTR -912[rbp]
	vmovdqa	YMMWORD PTR -176[rbp], ymm0
	vmovdqa	ymm0, YMMWORD PTR -176[rbp]
	vmovdqa	ymm1, YMMWORD PTR -208[rbp]
	vpermd	ymm0, ymm0, ymm1
	vmovdqa	YMMWORD PTR -880[rbp], ymm0
	vmovdqa	ymm0, YMMWORD PTR -976[rbp]
	vmovdqa	YMMWORD PTR -272[rbp], ymm0
	vmovdqa	ymm0, YMMWORD PTR -944[rbp]
	vmovdqa	YMMWORD PTR -240[rbp], ymm0
	vmovdqa	ymm0, YMMWORD PTR -240[rbp]
	vmovdqa	ymm1, YMMWORD PTR -272[rbp]
	vpmuludq	ymm0, ymm1, ymm0
	nop
	vmovdqa	ymm1, YMMWORD PTR -880[rbp]
	vmovdqa	YMMWORD PTR -336[rbp], ymm1
	vmovdqa	YMMWORD PTR -304[rbp], ymm0
	vmovdqa	ymm1, YMMWORD PTR -336[rbp]
	vmovdqa	ymm0, YMMWORD PTR -304[rbp]
	vpaddq	ymm0, ymm1, ymm0
	vmovdqa	YMMWORD PTR -880[rbp], ymm0
	vmovdqa	ymm0, YMMWORD PTR -976[rbp]
	vmovdqa	YMMWORD PTR -400[rbp], ymm0
	vmovdqa	ymm0, YMMWORD PTR -912[rbp]
	vmovdqa	YMMWORD PTR -368[rbp], ymm0
	vmovdqa	ymm1, YMMWORD PTR -368[rbp]
	vmovdqa	ymm0, YMMWORD PTR -400[rbp]
	vpsravd	ymm0, ymm0, ymm1
	vmovdqa	ymm1, ymm0
	vmovdqa	ymm0, YMMWORD PTR -880[rbp]
	vmovdqa	YMMWORD PTR -464[rbp], ymm0
	vmovdqa	YMMWORD PTR -432[rbp], ymm1
	vmovdqa	ymm1, YMMWORD PTR -464[rbp]
	vmovdqa	ymm0, YMMWORD PTR -432[rbp]
	vpxor	ymm0, ymm1, ymm0
	vmovdqa	YMMWORD PTR -880[rbp], ymm0
	vmovdqa	ymm0, YMMWORD PTR -976[rbp]
	vmovdqa	YMMWORD PTR -528[rbp], ymm0
	vmovdqa	ymm0, YMMWORD PTR -944[rbp]
	vmovdqa	YMMWORD PTR -496[rbp], ymm0
	vmovdqa	ymm1, YMMWORD PTR -496[rbp]
	vmovdqa	ymm0, YMMWORD PTR -528[rbp]
	vpunpckhwd	ymm0, ymm0, ymm1
	vmovdqa	ymm1, ymm0
	vmovdqa	ymm0, YMMWORD PTR -880[rbp]
	vpalignr	ymm0, ymm0, ymm1, 5
	vmovdqa	YMMWORD PTR -880[rbp], ymm0
	vmovdqa	ymm0, YMMWORD PTR -976[rbp]
	vmovdqa	YMMWORD PTR -592[rbp], ymm0
	vmovdqa	ymm0, YMMWORD PTR -944[rbp]
	vmovdqa	YMMWORD PTR -560[rbp], ymm0
	vmovdqa	ymm1, YMMWORD PTR -560[rbp]
	vmovdqa	ymm0, YMMWORD PTR -592[rbp]
	vpackssdw	ymm0, ymm0, ymm1
	vmovdqa	YMMWORD PTR -624[rbp], ymm0
	vmovdqa	ymm0, YMMWORD PTR -624[rbp]
	vpabsb	ymm0, ymm0
	vmovdqa	ymm1, ymm0
	vmovdqa	ymm0, YMMWORD PTR -880[rbp]
	vmovdqa	YMMWORD PTR -688[rbp], ymm0
	vmovdqa	YMMWORD PTR -656[rbp], ymm1
	vmovdqa	ymm0, YMMWORD PTR -688[rbp]
	vmovdqa	ymm1, YMMWORD PTR -656[rbp]
	vpsubb	ymm0, ymm0, ymm1
	vmovdqa	YMMWORD PTR -880[rbp], ymm0
	vmovdqa	ymm0, YMMWORD PTR -880[rbp]
	call	fold
	mov	rdi, rax
	call	print_num
	lea	rax, si[rip]
	mov	QWORD PTR -1576[rbp], rax
	mov	rax, QWORD PTR -1576[rbp]
	vmovdqu	xmm0, XMMWORD PTR [rax]
	vmovdqa	XMMWORD PTR -1360[rbp], xmm0
	vmovdqa	xmm0, XMMWORD PTR -1360[rbp]
	vcvtdq2ps	xmm0, xmm0
	nop
	vmovaps	XMMWORD PTR -1440[rbp], xmm0
	vmovaps	xmm0, XMMWORD PTR -1440[rbp]
	vmovaps	XMMWORD PTR -1392[rbp], xmm0
	vmovaps	xmm0, XMMWORD PTR -1440[rbp]
	vmovaps	XMMWORD PTR -1376[rbp], xmm0
	vmovaps	xmm0, XMMWORD PTR -1392[rbp]
	vhaddps	xmm0, xmm0, XMMWORD PTR -1376[rbp]
	nop
	vdpps	xmm0, xmm0, XMMWORD PTR -1440[rbp], 243
	vmovaps	XMMWORD PTR -1424[rbp], xmm0
	vmovdqa	ymm0, YMMWORD PTR -944[rbp]
	vmovdqa	YMMWORD PTR -720[rbp], ymm0
	vmovdqa	ymm0, YMMWORD PTR -720[rbp]
	vcvtdq2ps	ymm0, ymm0
	nop
	vmovaps	YMMWORD PTR -784[rbp], ymm0
	vmovdqa	ymm0, YMMWORD PTR -912[rbp]
	vmovdqa	YMMWORD PTR -752[rbp], ymm0
	vmovdqa	ymm1, YMMWORD PTR -752[rbp]
	vmovaps	ymm0, YMMWORD PTR -784[rbp]
	vpermilps	ymm0, ymm0, ymm1
	nop
	vmovaps	YMMWORD PTR -848[rbp], ymm0
	vmovaps	ymm0, YMMWORD PTR -848[rbp]
	vmovaps	YMMWORD PTR -816[rbp], ymm0
	vmovdqa	ymm0, YMMWORD PTR -816[rbp]
	call	fold
	vmovaps	xmm0, XMMWORD PTR -1424[rbp]
	vmovaps	XMMWORD PTR -1408[rbp], xmm0
	vmovaps	xmm0, XMMWORD PTR -1408[rbp]
	vmovmskps	edx, xmm0
	mov	edx, edx
	xor	rax, rdx
	vmovaps	xmm0, XMMWORD PTR -1424[rbp]
	vshufps	xmm0, xmm0, xmm0, 85
	vmovss	DWORD PTR -1536[rbp], xmm0
	mov	edx, DWORD PTR -1536[rbp]
	mov	edx, edx
	xor	rax, rdx
	mov	rdi, rax
	call	print_num
	mov	eax, 5
	mov	rdx, QWORD PTR -56[rbp]
	sub	rdx, QWORD PTR fs:40
	je	.L57
	call	__stack_chk_fail@PLT
.L57:
	add	rsp, 1632
	pop	rbx
	pop	r10
	.cfi_def_cfa 10, 0
	pop	r12
	pop	r13
	pop	r14
	pop	r15
	pop	rbp
	lea	rsp, -8[r10]
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE4868:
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
