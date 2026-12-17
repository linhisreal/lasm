# exit: 0
	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"structs.c"
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -96
	sw	ra, 92(sp)                      # 4-byte Folded Spill
	sw	s0, 88(sp)                      # 4-byte Folded Spill
	addi	s0, sp, 96
	li	a0, 0
	sw	a0, -92(s0)                     # 4-byte Folded Spill
	sw	a0, -12(s0)
	lui	a0, %hi(shapes)
	addi	a0, a0, %lo(shapes)
	lw	a1, 60(a0)
	sw	a1, -16(s0)
	lw	a1, 56(a0)
	sw	a1, -20(s0)
	lw	a1, 52(a0)
	sw	a1, -24(s0)
	lw	a1, 48(a0)
	sw	a1, -28(s0)
	lw	a1, 44(a0)
	sw	a1, -32(s0)
	lw	a1, 40(a0)
	sw	a1, -36(s0)
	lw	a1, 36(a0)
	sw	a1, -40(s0)
	lw	a0, 32(a0)
	sw	a0, -44(s0)
	lw	a1, -40(s0)
	lw	a0, -44(s0)
	call	swap
	sw	a1, -48(s0)
	sw	a0, -52(s0)
	lw	a0, -48(s0)
	sw	a0, -40(s0)
	lw	a0, -52(s0)
	sw	a0, -44(s0)
	li	a0, 32
	sw	a0, -56(s0)
	lw	a2, -56(s0)
	addi	a0, s0, -88
	addi	a1, s0, -44
	call	copy
	lw	a0, -88(s0)
	li	a1, 1000
	mul	a0, a0, a1
	lw	a1, -84(s0)
	li	a2, 100
	mul	a1, a1, a2
	add	a0, a0, a1
	lw	a1, -80(s0)
	li	a2, 10
	mul	a1, a1, a2
	add	a0, a0, a1
	lw	a1, -76(s0)
	add	a0, a0, a1
	srai	a1, a0, 31
	call	print_num
	addi	a0, s0, -72
	li	a1, 6
	call	print
	lui	a0, %hi(.L.str)
	addi	a0, a0, %lo(.L.str)
	li	a1, 1
	call	print
	lw	a0, -92(s0)                     # 4-byte Folded Reload
	lw	ra, 92(sp)                      # 4-byte Folded Reload
	lw	s0, 88(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 96
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        # -- End function
	.p2align	1                               # -- Begin function swap
	.type	swap,@function
swap:                                   # @swap
# %bb.0:
	addi	sp, sp, -32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	addi	s0, sp, 32
                                        # kill: def $x12 killed $x11
                                        # kill: def $x12 killed $x10
	sw	a1, -20(s0)
	sw	a0, -24(s0)
	lw	a0, -20(s0)
	sw	a0, -16(s0)
	lw	a0, -24(s0)
	sw	a0, -12(s0)
	lw	a0, -16(s0)
	lw	a1, -12(s0)
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.Lfunc_end1:
	.size	swap, .Lfunc_end1-swap
                                        # -- End function
	.p2align	1                               # -- Begin function copy
	.type	copy,@function
copy:                                   # @copy
# %bb.0:
	addi	sp, sp, -32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	addi	s0, sp, 32
	sw	a0, -12(s0)
	sw	a1, -16(s0)
	sw	a2, -20(s0)
	lw	a0, -12(s0)
	lw	a1, -16(s0)
	lw	a2, -20(s0)
	call	memcpy
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.Lfunc_end2:
	.size	copy, .Lfunc_end2-copy
                                        # -- End function
	.p2align	1                               # -- Begin function print_num
	.type	print_num,@function
print_num:                              # @print_num
# %bb.0:
	addi	sp, sp, -48
	sw	ra, 44(sp)                      # 4-byte Folded Spill
	sw	s0, 40(sp)                      # 4-byte Folded Spill
	addi	s0, sp, 48
                                        # kill: def $x12 killed $x11
                                        # kill: def $x12 killed $x10
	sw	a1, -12(s0)
	sw	a0, -16(s0)
	li	a0, 23
	sw	a0, -44(s0)
	lw	a1, -44(s0)
	addi	a0, s0, -40
	add	a1, a1, a0
	li	a0, 10
	sb	a0, 0(a1)
	j	.LBB3_1
.LBB3_1:                                # =>This Inner Loop Header: Depth=1
	lw	a3, -16(s0)
	lw	a0, -12(s0)
	slli	a2, a0, 31
	srli	a1, a3, 1
	or	a1, a1, a2
	srli	a0, a0, 1
	add	a0, a0, a1
	sltu	a1, a0, a1
	add	a1, a1, a0
	lui	a0, 838861
	addi	a2, a0, -819
	mulhu	a4, a1, a2
	srli	a5, a4, 2
	andi	a4, a4, 124
	add	a4, a4, a5
	sub	a1, a1, a4
	slli	a1, a1, 1
	andi	a3, a3, 1
	or	a1, a1, a3
	ori	a1, a1, 48
	lw	a3, -44(s0)
	addi	a4, a3, -1
	sw	a4, -44(s0)
	addi	a3, s0, -40
	add	a3, a3, a4
	sb	a1, 0(a3)
	lw	a3, -16(s0)
	lw	a1, -12(s0)
	slli	a4, a1, 31
	srli	a3, a3, 1
	or	a4, a4, a3
	srli	a3, a1, 1
	add	a1, a4, a3
	sltu	a5, a1, a4
	add	a1, a1, a5
	mulhu	a5, a1, a2
	srli	a6, a5, 2
	andi	a5, a5, -4
	add	a5, a5, a6
	sub	a5, a1, a5
	sub	a1, a4, a5
	addi	a0, a0, -820
	mul	a6, a1, a0
	mulhu	a0, a1, a2
	add	a0, a0, a6
	sltu	a4, a4, a5
	sub	a3, a3, a4
	mul	a3, a3, a2
	add	a0, a0, a3
	mul	a1, a1, a2
	sw	a1, -16(s0)
	sw	a0, -12(s0)
	j	.LBB3_2
.LBB3_2:                                #   in Loop: Header=BB3_1 Depth=1
	lw	a1, -12(s0)
	lw	a0, -16(s0)
	or	a0, a0, a1
	bnez	a0, .LBB3_1
	j	.LBB3_3
.LBB3_3:
	lw	a2, -44(s0)
	addi	a0, s0, -40
	add	a0, a0, a2
	li	a1, 24
	sub	a1, a1, a2
	call	print
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	lw	s0, 40(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.Lfunc_end3:
	.size	print_num, .Lfunc_end3-print_num
                                        # -- End function
	.p2align	1                               # -- Begin function print
	.type	print,@function
print:                                  # @print
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	addi	s0, sp, 16
	sw	a0, -12(s0)
	sw	a1, -16(s0)
	lw	a2, -12(s0)
	lw	a3, -16(s0)
	li	a0, 64
	li	a1, 1
	call	sys3
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end4:
	.size	print, .Lfunc_end4-print
                                        # -- End function
	.p2align	1                               # -- Begin function sys3
	.type	sys3,@function
sys3:                                   # @sys3
# %bb.0:
	addi	sp, sp, -48
	sw	ra, 44(sp)                      # 4-byte Folded Spill
	sw	s0, 40(sp)                      # 4-byte Folded Spill
	addi	s0, sp, 48
	sw	a0, -12(s0)
	sw	a1, -16(s0)
	sw	a2, -20(s0)
	sw	a3, -24(s0)
	lw	a0, -16(s0)
	sw	a0, -28(s0)
	lw	a0, -20(s0)
	sw	a0, -32(s0)
	lw	a0, -24(s0)
	sw	a0, -36(s0)
	lw	a0, -12(s0)
	sw	a0, -40(s0)
	lw	a0, -28(s0)
	lw	a1, -32(s0)
	lw	a2, -36(s0)
	lw	a7, -40(s0)
	#APP
	ecall
	#NO_APP
	sw	a0, -28(s0)
	lw	a0, -28(s0)
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	lw	s0, 40(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.Lfunc_end5:
	.size	sys3, .Lfunc_end5-sys3
                                        # -- End function
	.type	shapes,@object                  # @shapes
	.data
	.p2align	2, 0x0
shapes:
	.word	1                               # 0x1
	.word	2                               # 0x2
	.word	3                               # 0x3
	.word	4                               # 0x4
	.asciz	"first\000\000\000\000\000\000\000\000\000\000"
	.word	5                               # 0x5
	.word	6                               # 0x6
	.word	7                               # 0x7
	.word	8                               # 0x8
	.asciz	"second\000\000\000\000\000\000\000\000\000"
	.size	shapes, 64

	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"\n"
	.size	.L.str, 2

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym swap
	.addrsig_sym copy
	.addrsig_sym print_num
	.addrsig_sym print
	.addrsig_sym sys3
	.addrsig_sym shapes
