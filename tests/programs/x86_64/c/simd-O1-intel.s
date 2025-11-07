# exit: 5
	.file	"simd.c"
	.intel_syntax noprefix
	.text
	.type	print_num, @function
print_num:
.LFB6435:
	.cfi_startproc
	sub	rsp, 40
	.cfi_def_cfa_offset 48
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 24[rsp], rax
	xor	eax, eax
	mov	BYTE PTR 23[rsp], 10
	mov	ecx, 22
	movabs	r9, -3689348814741910323
.L2:
	mov	rax, rdi
	mul	r9
	shr	rdx, 3
	lea	rsi, [rdx+rdx*4]
	add	rsi, rsi
	mov	rax, rdi
	sub	rax, rsi
	add	eax, 48
	mov	BYTE PTR [rsp+rcx], al
	mov	rax, rdi
	mov	rdi, rdx
	mov	r8, rcx
	sub	rcx, 1
	cmp	rax, 9
	ja	.L2
	mov	eax, 1
	movsx	rdx, r8d
	lea	rsi, [rsp+rdx]
	mov	edx, 24
	sub	edx, r8d
	movsx	rdx, edx
	mov	rdi, rax
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rax, QWORD PTR 24[rsp]
	sub	rax, QWORD PTR fs:40
	jne	.L6
	add	rsp, 40
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L6:
	.cfi_restore_state
	call	__stack_chk_fail@PLT
	.cfi_endproc
.LFE6435:
	.size	print_num, .-print_num
	.globl	main
	.type	main, @function
main:
.LFB6438:
	.cfi_startproc
	endbr64
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	push	rbx
	and	rsp, -32
	sub	rsp, 64
	.cfi_offset 3, -24
	mov	eax, DWORD PTR seed[rip]
	mov	edx, 0
	lea	r9, px[rip]
	lea	r8, py[rip]
	lea	rdi, sw[rip]
	lea	rsi, si[rip]
.L8:
	imul	eax, eax, 1664525
	add	eax, 1013904223
	mov	ecx, eax
	shr	ecx, 24
	mov	BYTE PTR [r9+rdx], cl
	mov	ecx, eax
	shr	ecx, 16
	mov	BYTE PTR [r8+rdx], cl
	mov	ecx, eax
	shr	ecx, 8
	mov	WORD PTR [rdi+rdx*2], cx
	mov	ecx, eax
	sar	ecx, 7
	mov	DWORD PTR [rsi+rdx*4], ecx
	add	rdx, 1
	cmp	rdx, 64
	jne	.L8
	lea	rax, si[rip]
	lea	rcx, sj[rip]
	mov	edx, 0
	lea	rsi, px[rip]
	lea	r9, py[rip]
	mov	edi, 255
	vmovd	xmm2, edi
	vpbroadcastw	ymm2, xmm2
	lea	r8, sw[rip]
	lea	rdi, 32[r8]
.L9:
	vmovdqa	xmm0, XMMWORD PTR [rsi+rdx]
	vpmovzxbw	ymm0, xmm0
	vmovdqa	xmm1, XMMWORD PTR [r9+rdx]
	vpmovzxbw	ymm1, xmm1
	vpaddw	ymm0, ymm0, ymm1
	vpminuw	ymm0, ymm0, ymm2
	vmovdqa	ymm7, YMMWORD PTR [r9+rdx]
	vextracti128	xmm1, ymm7, 0x1
	vpmovzxbw	ymm1, xmm1
	vmovdqa	ymm7, YMMWORD PTR [rsi+rdx]
	vextracti128	xmm3, ymm7, 0x1
	vpmovzxbw	ymm3, xmm3
	vpaddw	ymm1, ymm1, ymm3
	vpminuw	ymm1, ymm1, ymm2
	vpand	ymm0, ymm2, ymm0
	vpand	ymm1, ymm2, ymm1
	vpackuswb	ymm0, ymm0, ymm1
	vpermq	ymm0, ymm0, 216
	vmovdqa	YMMWORD PTR [rsi+rdx], ymm0
	vmovdqa	ymm7, YMMWORD PTR [r8+rdx*2]
	vpsraw	ymm0, ymm7, 3
	vpsllw	ymm1, ymm0, 2
	vpaddw	ymm1, ymm1, ymm0
	vmovdqa	ymm5, YMMWORD PTR [rdi+rdx*2]
	vpsraw	ymm3, ymm5, 3
	vpsllw	ymm0, ymm3, 2
	vpaddw	ymm0, ymm0, ymm3
	vpabsd	ymm5, YMMWORD PTR [rax]
	vpmovsxwd	ymm3, xmm1
	vpaddd	ymm5, ymm5, ymm3
	vpabsd	ymm4, YMMWORD PTR 32[rax]
	vextracti128	xmm1, ymm1, 0x1
	vpmovsxwd	ymm1, xmm1
	vpaddd	ymm4, ymm4, ymm1
	vpabsd	ymm3, YMMWORD PTR 64[rax]
	vpmovsxwd	ymm1, xmm0
	vpaddd	ymm3, ymm3, ymm1
	vpabsd	ymm1, YMMWORD PTR 96[rax]
	vextracti128	xmm0, ymm0, 0x1
	vpmovsxwd	ymm0, xmm0
	vpaddd	ymm0, ymm1, ymm0
	vmovdqa	YMMWORD PTR [rcx], ymm5
	vmovdqa	YMMWORD PTR 32[rcx], ymm4
	vmovdqa	YMMWORD PTR 64[rcx], ymm3
	vmovdqa	YMMWORD PTR 96[rcx], ymm0
	vpmaxsd	ymm1, ymm5, YMMWORD PTR [rax]
	vmovdqa	YMMWORD PTR [rax], ymm1
	vpmaxsd	ymm1, ymm4, YMMWORD PTR 32[rax]
	vmovdqa	YMMWORD PTR 32[rax], ymm1
	vpmaxsd	ymm1, ymm3, YMMWORD PTR 64[rax]
	vmovdqa	YMMWORD PTR 64[rax], ymm1
	vpmaxsd	ymm0, ymm0, YMMWORD PTR 96[rax]
	vmovdqa	YMMWORD PTR 96[rax], ymm0
	add	rdx, 32
	sub	rax, -128
	sub	rcx, -128
	cmp	rdx, 64
	jne	.L9
	mov	eax, 0
	mov	esi, 0
	movabs	rdx, -3750763034362895579
	lea	rbx, px[rip]
	lea	r11, py[rip]
	lea	r10, si[rip]
	lea	r9, sj[rip]
	movabs	r8, 1099511628211
.L10:
	movzx	ecx, BYTE PTR [rbx+rax]
	movzx	edi, BYTE PTR [r11+rax]
	imul	ecx, edi
	add	esi, ecx
	mov	ecx, DWORD PTR [r10+rax*4]
	xor	ecx, DWORD PTR [r9+rax*4]
	xor	rdx, rcx
	imul	rdx, r8
	add	rax, 1
	cmp	rax, 64
	jne	.L10
	mov	edi, esi
	xor	rdi, rdx
	movabs	rbx, 1099511628211
	imul	rdi, rbx
	call	print_num
	vmovdqa	xmm0, XMMWORD PTR px[rip]
	vmovdqa	xmm1, XMMWORD PTR py[rip]
	movabs	rax, -8102099357864587377
	vmovq	xmm2, rax
	vpunpcklqdq	xmm2, xmm2, xmm2
	vpand	xmm2, xmm1, xmm2
	vpshufb	xmm2, xmm0, xmm2
	vpsadbw	xmm3, xmm0, xmm1
	vpmaddubsw	xmm4, xmm0, xmm1
	vpackuswb	xmm4, xmm4, xmm3
	vpcmpgtb	xmm3, xmm0, xmm1
	vpblendvb	xmm3, xmm2, xmm4, xmm3
	mov	eax, 0
	vptest	xmm0, xmm1
	sete	al
	vptest	xmm2, xmm4
	setb	dl
	movzx	edx, dl
	vphminposuw	xmm1, xmm1
	vphaddsw	xmm0, xmm0, xmm3
	lea	edi, [rax+rdx*2]
	movsx	rdi, edi
	vpmovmskb	eax, xmm3
	imul	rax, rbx
	xor	rdi, rax
	imul	rdi, rbx
	vpextrw	eax, xmm1, 0
	xor	rdi, rax
	imul	rdi, rbx
	vmovq	rax, xmm0
	xor	rdi, rax
	imul	rdi, rbx
	call	print_num
	vmovdqa	ymm1, YMMWORD PTR si[rip]
	vmovdqa	ymm6, YMMWORD PTR sj[rip]
	movabs	rax, 30064771079
	vmovq	xmm0, rax
	vpbroadcastq	ymm0, xmm0
	vpand	ymm7, ymm0, ymm6
	vpermd	ymm4, ymm7, ymm1
	vpmuludq	ymm0, ymm1, ymm6
	vmovdqa	YMMWORD PTR [rsp], ymm7
	vpsravd	ymm3, ymm1, YMMWORD PTR [rsp]
	vpunpckhwd	ymm2, ymm1, ymm6
	vpaddq	ymm0, ymm0, ymm4
	vpxor	ymm0, ymm0, ymm3
	vpalignr	ymm0, ymm0, ymm2, 5
	vmovdqa	YMMWORD PTR 32[rsp], ymm6
	vpackssdw	ymm1, ymm1, YMMWORD PTR 32[rsp]
	vpabsb	ymm1, ymm1
	vpsubb	ymm0, ymm0, ymm1
	vmovq	rdi, xmm0
	imul	rdi, rbx
	vpextrq	rax, xmm0, 1
	xor	rdi, rax
	imul	rdi, rbx
	vextracti128	xmm0, ymm0, 0x1
	vmovq	rax, xmm0
	xor	rdi, rax
	imul	rdi, rbx
	vpextrq	rax, xmm0, 1
	xor	rdi, rax
	imul	rdi, rbx
	call	print_num
	vcvtdq2ps	xmm0, XMMWORD PTR si[rip]
	vhaddps	xmm1, xmm0, xmm0
	vdpps	xmm1, xmm0, xmm1, 243
	vcvtdq2ps	ymm0, YMMWORD PTR 32[rsp]
	vpermilps	ymm0, ymm0, YMMWORD PTR [rsp]
	vmovmskps	ecx, xmm1
	vextractps	edx, xmm1, 1
	vmovq	rdi, xmm0
	imul	rdi, rbx
	vpextrq	rax, xmm0, 1
	xor	rdi, rax
	imul	rdi, rbx
	vextracti128	xmm0, ymm0, 0x1
	vmovq	rax, xmm0
	xor	rdi, rax
	imul	rdi, rbx
	vpextrq	rax, xmm0, 1
	xor	rdi, rax
	imul	rdi, rbx
	mov	eax, ecx
	xor	eax, edx
	xor	rdi, rax
	call	print_num
	mov	eax, 5
	mov	rbx, QWORD PTR -8[rbp]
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
