# exit: 5
	.file	"simd.c"
	.intel_syntax noprefix
	.text
	.type	print_num, @function
print_num:
.LFB6430:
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
.LFE6430:
	.size	print_num, .-print_num
	.section	.text.startup,"ax",@progbits
	.globl	main
	.type	main, @function
main:
.LFB6433:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	xor	edx, edx
	lea	rsi, px[rip]
	lea	rdi, py[rip]
	lea	r8, sw[rip]
	lea	rcx, si[rip]
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	push	rbx
	and	rsp, -32
	sub	rsp, 64
	.cfi_offset 3, -24
	mov	eax, DWORD PTR seed[rip]
.L8:
	imul	eax, eax, 1664525
	add	eax, 1013904223
	mov	r9d, eax
	shr	r9d, 24
	mov	BYTE PTR [rsi+rdx], r9b
	mov	r9d, eax
	shr	r9d, 16
	mov	BYTE PTR [rdi+rdx], r9b
	mov	r9d, eax
	shr	r9d, 8
	mov	WORD PTR [r8+rdx*2], r9w
	mov	r9d, eax
	sar	r9d, 7
	mov	DWORD PTR [rcx+rdx*4], r9d
	inc	rdx
	cmp	rdx, 64
	jne	.L8
	xor	edx, edx
	lea	r9, sj[rip]
.L9:
	movzx	eax, BYTE PTR [rsi+rdx]
	movzx	r10d, BYTE PTR [rdi+rdx]
	vmovd	xmm1, DWORD PTR [rcx+rdx*4]
	vpabsd	xmm2, xmm1
	add	eax, r10d
	mov	r10d, 255
	cmp	eax, r10d
	cmovg	eax, r10d
	mov	BYTE PTR [rsi+rdx], al
	mov	ax, WORD PTR [r8+rdx*2]
	sar	ax, 3
	cwde
	lea	eax, [rax+rax*4]
	vmovd	xmm0, eax
	vpaddd	xmm0, xmm0, xmm2
	vpmaxsd	xmm1, xmm1, xmm0
	vmovd	DWORD PTR [r9+rdx*4], xmm0
	vmovd	DWORD PTR [rcx+rdx*4], xmm1
	inc	rdx
	cmp	rdx, 64
	jne	.L9
	movabs	r8, -3750763034362895579
	xor	edx, edx
	xor	eax, eax
	movabs	rbx, 1099511628211
.L10:
	movzx	r10d, BYTE PTR [rsi+rdx]
	movzx	r11d, BYTE PTR [rdi+rdx]
	imul	r10d, r11d
	add	eax, r10d
	mov	r10d, DWORD PTR [rcx+rdx*4]
	xor	r10d, DWORD PTR [r9+rdx*4]
	inc	rdx
	xor	r8, r10
	imul	r8, rbx
	cmp	rdx, 64
	jne	.L10
	mov	edi, eax
	xor	rdi, r8
	imul	rdi, rbx
	call	print_num
	vmovdqa	xmm0, XMMWORD PTR px[rip]
	vmovdqa	xmm1, XMMWORD PTR py[rip]
	movabs	rax, -8102099357864587377
	vmovq	xmm2, rax
	xor	eax, eax
	vpunpcklqdq	xmm2, xmm2, xmm2
	vptest	xmm0, xmm1
	vpsadbw	xmm3, xmm0, xmm1
	vpmaddubsw	xmm4, xmm0, xmm1
	vpand	xmm2, xmm1, xmm2
	vpshufb	xmm2, xmm0, xmm2
	vpackuswb	xmm4, xmm4, xmm3
	sete	al
	vpcmpgtb	xmm3, xmm0, xmm1
	vphminposuw	xmm1, xmm1
	xor	edx, edx
	vptest	xmm2, xmm4
	vpblendvb	xmm3, xmm2, xmm4, xmm3
	setb	dl
	vphaddsw	xmm0, xmm0, xmm3
	lea	edi, [rax+rdx*2]
	vpmovmskb	eax, xmm3
	imul	rax, rbx
	movsx	rdi, edi
	xor	rdi, rax
	vpextrw	eax, xmm1, 0
	imul	rdi, rbx
	xor	rdi, rax
	vmovq	rax, xmm0
	imul	rdi, rbx
	xor	rdi, rax
	imul	rdi, rbx
	call	print_num
	vmovdqa	ymm1, YMMWORD PTR sj[rip]
	vmovdqa	ymm0, YMMWORD PTR si[rip]
	movabs	rax, 30064771079
	vmovq	xmm7, rax
	vpmuludq	ymm2, ymm0, ymm1
	vpbroadcastq	ymm3, xmm7
	vpunpckhwd	ymm4, ymm0, ymm1
	vmovdqa	YMMWORD PTR 32[rsp], ymm1
	vpand	ymm3, ymm1, ymm3
	vpsravd	ymm5, ymm0, ymm3
	vpermd	ymm6, ymm3, ymm0
	vpackssdw	ymm0, ymm0, ymm1
	vmovdqa	YMMWORD PTR [rsp], ymm3
	vpabsb	ymm0, ymm0
	vpaddq	ymm2, ymm2, ymm6
	vpxor	ymm2, ymm2, ymm5
	vpalignr	ymm2, ymm2, ymm4, 5
	vpsubb	ymm2, ymm2, ymm0
	vmovq	rax, xmm2
	vpsrldq	xmm4, xmm2, 8
	vextracti128	xmm2, ymm2, 0x1
	imul	rax, rbx
	vmovq	rdx, xmm2
	vpsrldq	xmm2, xmm2, 8
	vmovq	xmm0, rax
	vpxor	xmm0, xmm0, xmm4
	vmovq	rax, xmm0
	imul	rax, rbx
	xor	rax, rdx
	imul	rax, rbx
	vmovq	xmm0, rax
	vpxor	xmm0, xmm0, xmm2
	vmovq	rdi, xmm0
	imul	rdi, rbx
	call	print_num
	vmovdqa	ymm1, YMMWORD PTR 32[rsp]
	vmovdqa	ymm3, YMMWORD PTR [rsp]
	vcvtdq2ps	xmm0, XMMWORD PTR si[rip]
	vhaddps	xmm2, xmm0, xmm0
	vcvtdq2ps	ymm1, ymm1
	vpermilps	ymm1, ymm1, ymm3
	vmovq	rax, xmm1
	vdpps	xmm0, xmm0, xmm2, 243
	imul	rax, rbx
	vpsrldq	xmm2, xmm1, 8
	vextracti128	xmm1, ymm1, 0x1
	vmovq	rsi, xmm1
	vpsrldq	xmm1, xmm1, 8
	vmovmskps	ecx, xmm0
	vextractps	edx, xmm0, 1
	vmovq	xmm0, rax
	vpxor	xmm0, xmm0, xmm2
	vmovq	rax, xmm0
	imul	rax, rbx
	xor	rax, rsi
	imul	rax, rbx
	vmovq	xmm0, rax
	mov	eax, ecx
	vpxor	xmm0, xmm0, xmm1
	xor	eax, edx
	vmovq	rdi, xmm0
	imul	rdi, rbx
	xor	rdi, rax
	call	print_num
	mov	rbx, QWORD PTR -8[rbp]
	mov	eax, 5
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE6433:
	.size	main, .-main
	.data
	.align 4
	.type	seed, @object
	.size	seed, 4
seed:
	.long	99
	.local	sj
	.comm	sj,256,32
	.local	si
	.comm	si,256,32
	.local	sw
	.comm	sw,128,32
	.local	py
	.comm	py,64,32
	.local	px
	.comm	px,64,32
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
