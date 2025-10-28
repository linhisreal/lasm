# exit: 5
	.file	"simd.c"
	.intel_syntax noprefix
	.text
	.p2align 4
	.type	print_num, @function
print_num:
.LFB6435:
	.cfi_startproc
	sub	rsp, 40
	.cfi_def_cfa_offset 48
	mov	rcx, rdi
	movabs	r9, -3689348814741910323
	mov	edi, 22
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 24[rsp], rax
	xor	eax, eax
	mov	BYTE PTR 23[rsp], 10
	mov	rsi, rsp
	.p2align 4,,10
	.p2align 3
.L2:
	mov	rax, rcx
	mul	r9
	mov	rax, rcx
	shr	rdx, 3
	lea	r8, [rdx+rdx*4]
	add	r8, r8
	sub	rax, r8
	mov	r8, rdi
	add	eax, 48
	mov	BYTE PTR [rsi+rdi], al
	mov	rax, rcx
	sub	rdi, 1
	mov	rcx, rdx
	cmp	rax, 9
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
	jne	.L8
	add	rsp, 40
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L8:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE6435:
	.size	print_num, .-print_num
	.section	.text.startup,"ax",@progbits
	.p2align 4
	.globl	main
	.type	main, @function
main:
.LFB6438:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	xor	edx, edx
	lea	rdi, px[rip]
	lea	r8, py[rip]
	lea	rsi, sw[rip]
	lea	r9, si[rip]
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	push	rbx
	and	rsp, -32
	sub	rsp, 64
	.cfi_offset 3, -24
	mov	eax, DWORD PTR seed[rip]
	.p2align 4,,10
	.p2align 3
.L10:
	imul	eax, eax, 1664525
	add	eax, 1013904223
	mov	ecx, eax
	shr	ecx, 24
	mov	BYTE PTR [rdi+rdx], cl
	mov	ecx, eax
	shr	ecx, 16
	mov	BYTE PTR [r8+rdx], cl
	mov	ecx, eax
	shr	ecx, 8
	mov	WORD PTR [rsi+rdx*2], cx
	mov	ecx, eax
	sar	ecx, 7
	mov	DWORD PTR [r9+rdx*4], ecx
	add	rdx, 1
	cmp	rdx, 64
	jne	.L10
	mov	ebx, 255
	lea	r11, sj[rip]
	lea	rax, si[rip]
	xor	edx, edx
	vmovd	xmm2, ebx
	mov	rcx, r11
	lea	r10, sw[rip+32]
	vpbroadcastw	ymm2, xmm2
.L11:
	vpmovzxbw	ymm1, XMMWORD PTR [rdi+rdx]
	vmovdqa	ymm6, YMMWORD PTR [rdi+rdx]
	sub	rcx, -128
	sub	rax, -128
	vmovdqa	ymm7, YMMWORD PTR [r8+rdx]
	vpmovzxbw	ymm0, XMMWORD PTR [r8+rdx]
	vextracti128	xmm3, ymm6, 0x1
	vmovdqa	ymm6, YMMWORD PTR [r10+rdx*2]
	vpaddw	ymm0, ymm0, ymm1
	vextracti128	xmm1, ymm7, 0x1
	vpmovzxbw	ymm3, xmm3
	vmovdqa	ymm7, YMMWORD PTR [rsi+rdx*2]
	vpmovzxbw	ymm1, xmm1
	vpminuw	ymm0, ymm0, ymm2
	vpaddw	ymm1, ymm1, ymm3
	vpsraw	ymm3, ymm6, 3
	vpand	ymm0, ymm2, ymm0
	vpminuw	ymm1, ymm1, ymm2
	vpand	ymm1, ymm2, ymm1
	vpackuswb	ymm0, ymm0, ymm1
	vpermq	ymm0, ymm0, 216
	vmovdqa	YMMWORD PTR [rdi+rdx], ymm0
	vpsraw	ymm0, ymm7, 3
	vpabsd	ymm5, YMMWORD PTR -64[rax]
	add	rdx, 32
	vpsllw	ymm1, ymm0, 2
	vpaddw	ymm1, ymm1, ymm0
	vpsllw	ymm0, ymm3, 2
	vpmovsxwd	ymm4, xmm1
	vextracti128	xmm1, ymm1, 0x1
	vpaddw	ymm0, ymm0, ymm3
	vpabsd	ymm3, YMMWORD PTR -128[rax]
	vpmovsxwd	ymm1, xmm1
	vpaddd	ymm4, ymm4, ymm3
	vpabsd	ymm3, YMMWORD PTR -96[rax]
	vpaddd	ymm1, ymm1, ymm3
	vpmovsxwd	ymm3, xmm0
	vextracti128	xmm0, ymm0, 0x1
	vpmovsxwd	ymm0, xmm0
	vpaddd	ymm3, ymm3, ymm5
	vpabsd	ymm5, YMMWORD PTR -32[rax]
	vmovdqa	YMMWORD PTR -128[rcx], ymm4
	vpaddd	ymm0, ymm0, ymm5
	vmovdqa	YMMWORD PTR -96[rcx], ymm1
	vmovdqa	YMMWORD PTR -64[rcx], ymm3
	vmovdqa	YMMWORD PTR -32[rcx], ymm0
	vpmaxsd	ymm4, ymm4, YMMWORD PTR -128[rax]
	vpmaxsd	ymm1, ymm1, YMMWORD PTR -96[rax]
	vpmaxsd	ymm3, ymm3, YMMWORD PTR -64[rax]
	vpmaxsd	ymm0, ymm0, YMMWORD PTR -32[rax]
	vmovdqa	YMMWORD PTR -128[rax], ymm4
	vmovdqa	YMMWORD PTR -96[rax], ymm1
	vmovdqa	YMMWORD PTR -64[rax], ymm3
	vmovdqa	YMMWORD PTR -32[rax], ymm0
	cmp	rdx, 64
	jne	.L11
	movabs	rdx, -3750763034362895579
	xor	eax, eax
	xor	esi, esi
	movabs	rbx, 1099511628211
	.p2align 4,,10
	.p2align 3
.L12:
	movzx	ecx, BYTE PTR [rdi+rax]
	movzx	r10d, BYTE PTR [r8+rax]
	imul	ecx, r10d
	add	esi, ecx
	mov	ecx, DWORD PTR [r9+rax*4]
	xor	ecx, DWORD PTR [r11+rax*4]
	add	rax, 1
	xor	rdx, rcx
	imul	rdx, rbx
	cmp	rax, 64
	jne	.L12
	mov	edi, esi
	xor	rdi, rdx
	imul	rdi, rbx
	vzeroupper
	call	print_num
	vmovdqa	xmm0, XMMWORD PTR px[rip]
	vmovdqa	xmm1, XMMWORD PTR py[rip]
	movabs	rax, -8102099357864587377
	vmovq	xmm2, rax
	vpsadbw	xmm3, xmm0, xmm1
	vpmaddubsw	xmm4, xmm0, xmm1
	xor	eax, eax
	vpunpcklqdq	xmm2, xmm2, xmm2
	vptest	xmm0, xmm1
	vpackuswb	xmm4, xmm4, xmm3
	vpand	xmm2, xmm1, xmm2
	vpcmpgtb	xmm3, xmm0, xmm1
	vphminposuw	xmm1, xmm1
	vpshufb	xmm2, xmm0, xmm2
	sete	al
	xor	edx, edx
	vptest	xmm2, xmm4
	vpblendvb	xmm3, xmm2, xmm4, xmm3
	vphaddsw	xmm0, xmm0, xmm3
	setb	dl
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
	vmovdqa	ymm0, YMMWORD PTR sj[rip]
	vmovdqa	ymm2, YMMWORD PTR si[rip]
	movabs	rax, 30064771079
	vmovq	xmm3, rax
	vpmuludq	ymm1, ymm2, ymm0
	vpbroadcastq	ymm3, xmm3
	vpunpckhwd	ymm4, ymm2, ymm0
	vmovdqa	YMMWORD PTR 32[rsp], ymm0
	vpand	ymm3, ymm0, ymm3
	vpsravd	ymm5, ymm2, ymm3
	vpermd	ymm6, ymm3, ymm2
	vpackssdw	ymm2, ymm2, ymm0
	vmovdqa	YMMWORD PTR [rsp], ymm3
	vpabsb	ymm2, ymm2
	vpaddq	ymm1, ymm1, ymm6
	vpxor	ymm1, ymm1, ymm5
	vpalignr	ymm1, ymm1, ymm4, 5
	vpsubb	ymm1, ymm1, ymm2
	vmovq	rdi, xmm1
	vpextrq	rax, xmm1, 1
	vextracti128	xmm1, ymm1, 0x1
	imul	rdi, rbx
	xor	rdi, rax
	vmovq	rax, xmm1
	imul	rdi, rbx
	xor	rdi, rax
	vpextrq	rax, xmm1, 1
	imul	rdi, rbx
	xor	rdi, rax
	imul	rdi, rbx
	vzeroupper
	call	print_num
	vmovdqa	ymm3, YMMWORD PTR [rsp]
	vmovdqa	ymm0, YMMWORD PTR 32[rsp]
	vcvtdq2ps	xmm1, XMMWORD PTR si[rip]
	vhaddps	xmm2, xmm1, xmm1
	vcvtdq2ps	ymm0, ymm0
	vpermilps	ymm0, ymm0, ymm3
	vmovq	rdi, xmm0
	vpextrq	rax, xmm0, 1
	vextracti128	xmm0, ymm0, 0x1
	imul	rdi, rbx
	vdpps	xmm1, xmm1, xmm2, 243
	xor	rdi, rax
	vmovq	rax, xmm0
	imul	rdi, rbx
	vmovmskps	ecx, xmm1
	vextractps	edx, xmm1, 1
	xor	rdi, rax
	vpextrq	rax, xmm0, 1
	imul	rdi, rbx
	xor	rdi, rax
	mov	eax, ecx
	imul	rdi, rbx
	xor	eax, edx
	xor	rdi, rax
	vzeroupper
	call	print_num
	mov	rbx, QWORD PTR -8[rbp]
	mov	eax, 5
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE6438:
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
