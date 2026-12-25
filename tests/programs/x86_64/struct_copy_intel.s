# exit: 0
	.text
	.intel_syntax noprefix
	.file	"struct_copy.c"
	.globl	mk                              # -- Begin function mk
	.p2align	4, 0x90
	.type	mk,@function
mk:                                     # @mk
	.cfi_startproc
# %bb.0:
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset rbp, -16
	mov	rbp, rsp
	.cfi_def_cfa_register rbp
	sub	rsp, 16
	mov	rax, rdi
	mov	qword ptr [rbp - 8], rax        # 8-byte Spill
	lea	rsi, [rbp + 16]
	mov	rax, qword ptr [rsi + 24]
	add	rax, 1
	mov	qword ptr [rsi + 24], rax
	mov	edx, 400
	call	memcpy@PLT
	mov	rax, qword ptr [rbp - 8]        # 8-byte Reload
	add	rsp, 16
	pop	rbp
	.cfi_def_cfa rsp, 8
	ret
.Lfunc_end0:
	.size	mk, .Lfunc_end0-mk
	.cfi_endproc
                                        # -- End function
	.globl	main                            # -- Begin function main
	.p2align	4, 0x90
	.type	main,@function
main:                                   # @main
	.cfi_startproc
# %bb.0:
	push	rbp
	.cfi_def_cfa_offset 16
	.cfi_offset rbp, -16
	mov	rbp, rsp
	.cfi_def_cfa_register rbp
	sub	rsp, 816
	mov	dword ptr [rbp - 4], 0
	mov	dword ptr [rbp - 8], 0
.LBB1_1:                                # =>This Inner Loop Header: Depth=1
	cmp	dword ptr [rbp - 8], 50
	jge	.LBB1_4
# %bb.2:                                #   in Loop: Header=BB1_1 Depth=1
	imul	eax, dword ptr [rbp - 8], 3
	movsxd	rdx, eax
	movsxd	rcx, dword ptr [rbp - 8]
	lea	rax, [rip + g]
	mov	qword ptr [rax + 8*rcx], rdx
# %bb.3:                                #   in Loop: Header=BB1_1 Depth=1
	mov	eax, dword ptr [rbp - 8]
	add	eax, 1
	mov	dword ptr [rbp - 8], eax
	jmp	.LBB1_1
.LBB1_4:
	lea	rdi, [rip + h]
	lea	rsi, [rip + g]
	mov	edx, 400
	call	memcpy@PLT
	lea	rsi, [rip + h]
	mov	rdi, rsp
	mov	ecx, 50
	rep movsq es:[rdi], [rsi]
	lea	rdi, [rbp - 408]
	call	mk
	mov	dword ptr [rbp - 412], 0
	mov	dword ptr [rbp - 416], 0
.LBB1_5:                                # =>This Inner Loop Header: Depth=1
	cmp	dword ptr [rbp - 416], 50
	jge	.LBB1_8
# %bb.6:                                #   in Loop: Header=BB1_5 Depth=1
	movsxd	rax, dword ptr [rbp - 416]
	mov	rcx, qword ptr [rbp + 8*rax - 408]
	movsxd	rax, dword ptr [rbp - 416]
	xor	rcx, rax
	movsxd	rax, dword ptr [rbp - 412]
	add	rax, rcx
                                        # kill: def $eax killed $eax killed $rax
	mov	dword ptr [rbp - 412], eax
# %bb.7:                                #   in Loop: Header=BB1_5 Depth=1
	mov	eax, dword ptr [rbp - 416]
	add	eax, 1
	mov	dword ptr [rbp - 416], eax
	jmp	.LBB1_5
.LBB1_8:
	mov	esi, dword ptr [rbp - 412]
	lea	rdi, [rip + .L.str]
	mov	al, 0
	call	printf@PLT
	xor	eax, eax
	add	rsp, 816
	pop	rbp
	.cfi_def_cfa rsp, 8
	ret
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
	.cfi_endproc
                                        # -- End function
	.type	g,@object                       # @g
	.bss
	.globl	g
	.p2align	3, 0x0
g:
	.zero	400
	.size	g, 400

	.type	h,@object                       # @h
	.globl	h
	.p2align	3, 0x0
h:
	.zero	400
	.size	h, 400

	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"%d\n"
	.size	.L.str, 4

	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym mk
	.addrsig_sym printf
	.addrsig_sym g
	.addrsig_sym h
