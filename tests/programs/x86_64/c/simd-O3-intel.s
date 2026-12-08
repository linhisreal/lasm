# exit: 5
	.file	"simd.c"
	.intel_syntax noprefix
	.text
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
	lea	r9, px[rip]
	lea	r10, py[rip]
	lea	rsi, sw[rip]
	lea	r8, si[rip]
	mov	rbp, rsp
	.cfi_def_cfa_register 6
	push	rbx
	and	rsp, -32
	sub	rsp, 32
	.cfi_offset 3, -24
	mov	rax, QWORD PTR fs:40
	mov	QWORD PTR 24[rsp], rax
	mov	eax, DWORD PTR seed[rip]
	.p2align 4,,10
	.p2align 3
.L2:
	imul	eax, eax, 1664525
	add	eax, 1013904223
	mov	ecx, eax
	shr	ecx, 24
	mov	BYTE PTR [r9+rdx], cl
	mov	ecx, eax
	shr	ecx, 16
	mov	BYTE PTR [r10+rdx], cl
	mov	ecx, eax
	shr	ecx, 8
	mov	WORD PTR [rsi+rdx*2], cx
	mov	ecx, eax
	sar	ecx, 7
	mov	DWORD PTR [r8+rdx*4], ecx
	add	rdx, 1
	cmp	rdx, 64
	jne	.L2
	vmovdqa	ymm7, YMMWORD PTR px[rip]
	mov	eax, 255
	xor	edx, edx
	xor	edi, edi
	vpmovzxbw	ymm0, XMMWORD PTR px[rip]
	vmovdqa	ymm6, YMMWORD PTR py[rip]
	vmovd	xmm2, eax
	vpabsd	ymm4, YMMWORD PTR si[rip]
	vpmovzxbw	ymm1, XMMWORD PTR py[rip]
	vpbroadcastw	ymm2, xmm2
	vpabsd	ymm5, YMMWORD PTR si[rip+64]
	movabs	rcx, -3750763034362895579
	vextracti128	xmm3, ymm6, 0x1
	vmovdqa	ymm6, YMMWORD PTR sw[rip+32]
	lea	rbx, sj[rip]
	movabs	rax, 1099511628211
	vpaddw	ymm0, ymm0, ymm1
	vextracti128	xmm1, ymm7, 0x1
	vpmovzxbw	ymm3, xmm3
	vmovdqa	ymm7, YMMWORD PTR sw[rip]
	vpmovzxbw	ymm1, xmm1
	vpminuw	ymm0, ymm0, ymm2
	vpaddw	ymm1, ymm1, ymm3
	vpsraw	ymm3, ymm6, 3
	vpand	ymm0, ymm2, ymm0
	vmovdqa	ymm6, YMMWORD PTR sw[rip+64]
	vpminuw	ymm1, ymm1, ymm2
	vpand	ymm1, ymm2, ymm1
	vpackuswb	ymm0, ymm0, ymm1
	vpermq	ymm0, ymm0, 216
	vmovdqa	YMMWORD PTR px[rip], ymm0
	vpsraw	ymm0, ymm7, 3
	vmovdqa	ymm7, YMMWORD PTR py[rip+32]
	vpsllw	ymm1, ymm0, 2
	vpaddw	ymm1, ymm1, ymm0
	vpsllw	ymm0, ymm3, 2
	vpaddw	ymm0, ymm0, ymm3
	vpmovsxwd	ymm3, xmm1
	vextracti128	xmm1, ymm1, 0x1
	vpmovsxwd	ymm1, xmm1
	vpaddd	ymm4, ymm4, ymm3
	vpabsd	ymm3, YMMWORD PTR si[rip+32]
	vpaddd	ymm1, ymm1, ymm3
	vpmovsxwd	ymm3, xmm0
	vextracti128	xmm0, ymm0, 0x1
	vmovdqa	YMMWORD PTR sj[rip], ymm4
	vpmovsxwd	ymm0, xmm0
	vpaddd	ymm3, ymm3, ymm5
	vpabsd	ymm5, YMMWORD PTR si[rip+96]
	vmovdqa	YMMWORD PTR sj[rip+32], ymm1
	vpaddd	ymm0, ymm0, ymm5
	vpmaxsd	ymm1, ymm1, YMMWORD PTR si[rip+32]
	vmovdqa	ymm5, YMMWORD PTR px[rip+32]
	vmovdqa	YMMWORD PTR sj[rip+64], ymm3
	vmovdqa	YMMWORD PTR sj[rip+96], ymm0
	vpmaxsd	ymm0, ymm0, YMMWORD PTR si[rip+96]
	vpmaxsd	ymm3, ymm3, YMMWORD PTR si[rip+64]
	vmovdqa	YMMWORD PTR si[rip+32], ymm1
	vpmovzxbw	ymm1, XMMWORD PTR px[rip+32]
	vpmaxsd	ymm4, ymm4, YMMWORD PTR si[rip]
	vmovdqa	YMMWORD PTR si[rip+96], ymm0
	vpmovzxbw	ymm0, XMMWORD PTR py[rip+32]
	vmovdqa	YMMWORD PTR si[rip+64], ymm3
	vextracti128	xmm3, ymm5, 0x1
	vpaddw	ymm0, ymm0, ymm1
	vextracti128	xmm1, ymm7, 0x1
	vpmovzxbw	ymm3, xmm3
	vmovdqa	ymm7, YMMWORD PTR sw[rip+96]
	vpmovzxbw	ymm1, xmm1
	vpminuw	ymm0, ymm0, ymm2
	vmovdqa	YMMWORD PTR si[rip], ymm4
	vpaddw	ymm1, ymm1, ymm3
	vpand	ymm0, ymm2, ymm0
	vpminuw	ymm1, ymm1, ymm2
	vpand	ymm2, ymm2, ymm1
	vpackuswb	ymm0, ymm0, ymm2
	vpsraw	ymm2, ymm7, 3
	vpermq	ymm0, ymm0, 216
	vmovdqa	YMMWORD PTR px[rip+32], ymm0
	vpsraw	ymm0, ymm6, 3
	vpsllw	ymm1, ymm0, 2
	vpaddw	ymm1, ymm1, ymm0
	vpsllw	ymm0, ymm2, 2
	vpmovsxwd	ymm3, xmm1
	vextracti128	xmm1, ymm1, 0x1
	vpaddw	ymm0, ymm0, ymm2
	vpabsd	ymm2, YMMWORD PTR si[rip+128]
	vpmovsxwd	ymm1, xmm1
	vpaddd	ymm3, ymm3, ymm2
	vpabsd	ymm2, YMMWORD PTR si[rip+160]
	vpabsd	ymm4, YMMWORD PTR si[rip+192]
	vpaddd	ymm1, ymm1, ymm2
	vpmovsxwd	ymm2, xmm0
	vextracti128	xmm0, ymm0, 0x1
	vmovdqa	YMMWORD PTR sj[rip+128], ymm3
	vpmovsxwd	ymm0, xmm0
	vpaddd	ymm2, ymm2, ymm4
	vpabsd	ymm4, YMMWORD PTR si[rip+224]
	vpmaxsd	ymm3, ymm3, YMMWORD PTR si[rip+128]
	vpaddd	ymm0, ymm0, ymm4
	vmovdqa	YMMWORD PTR sj[rip+160], ymm1
	vpmaxsd	ymm1, ymm1, YMMWORD PTR si[rip+160]
	vmovdqa	YMMWORD PTR sj[rip+192], ymm2
	vpmaxsd	ymm2, ymm2, YMMWORD PTR si[rip+192]
	vmovdqa	YMMWORD PTR sj[rip+224], ymm0
	vpmaxsd	ymm0, ymm0, YMMWORD PTR si[rip+224]
	vmovdqa	YMMWORD PTR si[rip+128], ymm3
	vmovdqa	YMMWORD PTR si[rip+160], ymm1
	vmovdqa	YMMWORD PTR si[rip+192], ymm2
	vmovdqa	YMMWORD PTR si[rip+224], ymm0
	.p2align 4,,10
	.p2align 3
.L3:
	movzx	esi, BYTE PTR [r9+rdx]
	movzx	r11d, BYTE PTR [r10+rdx]
	imul	esi, r11d
	add	edi, esi
	mov	esi, DWORD PTR [r8+rdx*4]
	xor	esi, DWORD PTR [rbx+rdx*4]
	add	rdx, 1
	xor	rcx, rsi
	imul	rcx, rax
	cmp	rdx, 64
	jne	.L3
	xor	rdi, rcx
	mov	BYTE PTR 23[rsp], 10
	mov	ecx, 22
	mov	r8, rsp
	movabs	r9, -3689348814741910323
	imul	rdi, rax
	.p2align 4,,10
	.p2align 3
.L4:
	mov	rax, rdi
	mul	r9
	mov	rax, rdi
	shr	rdx, 3
	lea	rsi, [rdx+rdx*4]
	add	rsi, rsi
	sub	rax, rsi
	add	eax, 48
	mov	BYTE PTR [r8+rcx], al
	mov	rax, rdi
	mov	rdi, rdx
	mov	rdx, rcx
	sub	rcx, 1
	cmp	rax, 9
	ja	.L4
	mov	ecx, 24
	mov	eax, 1
	movsx	rsi, edx
	sub	ecx, edx
	add	rsi, r8
	mov	rdi, rax
	movsx	rdx, ecx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	vmovdqa	xmm0, XMMWORD PTR px[rip]
	mov	BYTE PTR 23[rsp], 10
	mov	esi, 22
	movabs	rax, -8102099357864587377
	vmovdqa	xmm1, XMMWORD PTR py[rip]
	vmovq	xmm2, rax
	xor	eax, eax
	movabs	r9, -3689348814741910323
	vpunpcklqdq	xmm2, xmm2, xmm2
	vptest	xmm0, xmm1
	vpsadbw	xmm3, xmm0, xmm1
	vpmaddubsw	xmm4, xmm0, xmm1
	vpand	xmm2, xmm1, xmm2
	vpackuswb	xmm4, xmm4, xmm3
	vpshufb	xmm2, xmm0, xmm2
	vpcmpgtb	xmm3, xmm0, xmm1
	vphminposuw	xmm1, xmm1
	sete	al
	xor	edx, edx
	vptest	xmm2, xmm4
	vpblendvb	xmm3, xmm2, xmm4, xmm3
	vphaddsw	xmm0, xmm0, xmm3
	setb	dl
	lea	ecx, [rax+rdx*2]
	vpmovmskb	eax, xmm3
	movabs	rdx, 1099511628211
	imul	rax, rdx
	movsx	rcx, ecx
	xor	rcx, rax
	vpextrw	eax, xmm1, 0
	imul	rcx, rdx
	xor	rcx, rax
	vmovq	rax, xmm0
	imul	rcx, rdx
	xor	rcx, rax
	imul	rcx, rdx
	.p2align 4,,10
	.p2align 3
.L5:
	mov	rax, rcx
	mul	r9
	mov	rax, rcx
	shr	rdx, 3
	lea	rdi, [rdx+rdx*4]
	add	rdi, rdi
	sub	rax, rdi
	add	eax, 48
	mov	BYTE PTR [r8+rsi], al
	mov	rax, rcx
	mov	rcx, rdx
	mov	rdx, rsi
	sub	rsi, 1
	cmp	rax, 9
	ja	.L5
	mov	ecx, 24
	mov	eax, 1
	movsx	rsi, edx
	sub	ecx, edx
	add	rsi, r8
	mov	rdi, rax
	movsx	rdx, ecx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	vmovdqa	ymm2, YMMWORD PTR si[rip]
	mov	BYTE PTR 23[rsp], 10
	movabs	rax, 30064771079
	movabs	rdx, 1099511628211
	vmovdqa	ymm0, YMMWORD PTR sj[rip]
	vmovq	xmm3, rax
	mov	edi, 22
	movabs	r9, -3689348814741910323
	vpbroadcastq	ymm3, xmm3
	vpmuludq	ymm1, ymm2, ymm0
	vpand	ymm3, ymm0, ymm3
	vpunpckhwd	ymm4, ymm2, ymm0
	vpsravd	ymm5, ymm2, ymm3
	vpermd	ymm6, ymm3, ymm2
	vpackssdw	ymm2, ymm2, ymm0
	vpabsb	ymm2, ymm2
	vpaddq	ymm1, ymm1, ymm6
	vpxor	ymm1, ymm1, ymm5
	vpalignr	ymm1, ymm1, ymm4, 5
	vpsubb	ymm1, ymm1, ymm2
	vmovq	rcx, xmm1
	vpextrq	rax, xmm1, 1
	vextracti128	xmm1, ymm1, 0x1
	imul	rcx, rdx
	xor	rcx, rax
	vmovq	rax, xmm1
	imul	rcx, rdx
	xor	rcx, rax
	vpextrq	rax, xmm1, 1
	imul	rcx, rdx
	xor	rcx, rax
	imul	rcx, rdx
	.p2align 4,,10
	.p2align 3
.L6:
	mov	rax, rcx
	mul	r9
	mov	rax, rcx
	shr	rdx, 3
	lea	rsi, [rdx+rdx*4]
	add	rsi, rsi
	sub	rax, rsi
	add	eax, 48
	mov	BYTE PTR [r8+rdi], al
	mov	rax, rcx
	mov	rcx, rdx
	mov	rdx, rdi
	sub	rdi, 1
	cmp	rax, 9
	ja	.L6
	mov	ecx, 24
	mov	eax, 1
	movsx	rsi, edx
	sub	ecx, edx
	add	rsi, r8
	mov	rdi, rax
	movsx	rdx, ecx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	vcvtdq2ps	ymm0, ymm0
	vpermilps	ymm0, ymm0, ymm3
	mov	BYTE PTR 23[rsp], 10
	movabs	rsi, 1099511628211
	vmovq	rcx, xmm0
	vpextrq	rax, xmm0, 1
	vcvtdq2ps	xmm1, XMMWORD PTR si[rip]
	vhaddps	xmm2, xmm1, xmm1
	imul	rcx, rsi
	vextracti128	xmm0, ymm0, 0x1
	movabs	r9, -3689348814741910323
	vdpps	xmm1, xmm1, xmm2, 243
	xor	rcx, rax
	vmovq	rax, xmm0
	imul	rcx, rsi
	xor	rcx, rax
	vpextrq	rax, xmm0, 1
	vmovmskps	edi, xmm1
	imul	rcx, rsi
	vextractps	edx, xmm1, 1
	xor	rcx, rax
	mov	eax, edi
	mov	edi, 22
	imul	rcx, rsi
	xor	eax, edx
	xor	rcx, rax
	.p2align 4,,10
	.p2align 3
.L7:
	mov	rax, rcx
	mul	r9
	mov	rax, rcx
	shr	rdx, 3
	lea	rsi, [rdx+rdx*4]
	add	rsi, rsi
	sub	rax, rsi
	add	eax, 48
	mov	BYTE PTR [r8+rdi], al
	mov	rax, rcx
	mov	rcx, rdx
	mov	rdx, rdi
	sub	rdi, 1
	cmp	rax, 9
	ja	.L7
	movsx	rcx, edx
	mov	eax, 1
	lea	rsi, [r8+rcx]
	mov	ecx, 24
	mov	rdi, rax
	sub	ecx, edx
	movsx	rdx, ecx
#APP
# 4 "sys.h" 1
	syscall
# 0 "" 2
#NO_APP
	mov	rax, QWORD PTR 24[rsp]
	sub	rax, QWORD PTR fs:40
	jne	.L17
	vzeroupper
	mov	eax, 5
	mov	rbx, QWORD PTR -8[rbp]
	leave
	.cfi_remember_state
	.cfi_def_cfa 7, 8
	ret
.L17:
	.cfi_restore_state
	vzeroupper
	call	__stack_chk_fail@PLT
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
