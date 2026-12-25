# exit: 0
	.text
	.intel_syntax noprefix
	.file	"lam.cpp"
	.globl	main                            # -- Begin function main
	.p2align	4, 0x90
	.type	main,@function
main:                                   # @main
	.cfi_startproc
# %bb.0:
	push	rbx
	.cfi_def_cfa_offset 16
	sub	rsp, 16
	.cfi_def_cfa_offset 32
	.cfi_offset rbx, -16
	mov	dword ptr [rsp + 12], 5
	lea	rdi, [rsp + 12]
	call	_Z2apIZ4mainE3$_0EiT_i
	mov	ebx, eax
	mov	edi, 9
	call	_Z2apIPFiiEEiT_i.specialized.1
	lea	rdi, [rip + .L.str]
	mov	esi, ebx
	mov	edx, eax
	xor	eax, eax
	call	printf@PLT
	xor	eax, eax
	add	rsp, 16
	.cfi_def_cfa_offset 16
	pop	rbx
	.cfi_def_cfa_offset 8
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
                                        # -- End function
	.p2align	4, 0x90                         # -- Begin function _Z2apIZ4mainE3$_0EiT_i
	.type	_Z2apIZ4mainE3$_0EiT_i,@function
_Z2apIZ4mainE3$_0EiT_i:                 # @"_Z2apIZ4mainE3$_0EiT_i"
	.cfi_startproc
# %bb.0:
	mov	ecx, dword ptr [rdi]
	lea	eax, [rcx + 2*rcx]
	lea	eax, [rax + 4*rcx]
	add	eax, 11
                                        # kill: def $ecx killed $ecx killed $rcx
	add	ecx, 2
	mov	dword ptr [rdi], ecx
	ret
.Lfunc_end1:
	.size	_Z2apIZ4mainE3$_0EiT_i, .Lfunc_end1-_Z2apIZ4mainE3$_0EiT_i
	.cfi_endproc
                                        # -- End function
	.p2align	4, 0x90                         # -- Begin function _Z2apIPFiiEEiT_i.specialized.1
	.type	_Z2apIPFiiEEiT_i.specialized.1,@function
_Z2apIPFiiEEiT_i.specialized.1:         # @_Z2apIPFiiEEiT_i.specialized.1
	.cfi_startproc
# %bb.0:
                                        # kill: def $edi killed $edi def $rdi
	lea	eax, [2*rdi - 1]
	ret
.Lfunc_end2:
	.size	_Z2apIPFiiEEiT_i.specialized.1, .Lfunc_end2-_Z2apIPFiiEEiT_i.specialized.1
	.cfi_endproc
                                        # -- End function
	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"%d %d\n"
	.size	.L.str, 7

	.section	".note.GNU-stack","",@progbits
	.addrsig
