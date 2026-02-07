# exit: 0
	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"bigcopy.c"
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -528
	sw	ra, 524(sp)                     # 4-byte Folded Spill
	sw	s0, 520(sp)                     # 4-byte Folded Spill
	addi	s0, sp, 528
	li	a0, 0
	sw	a0, -496(s0)                    # 4-byte Folded Spill
	sw	a0, -12(s0)
	lui	a0, %hi(g)
	addi	a1, a0, %lo(g)
	sw	a1, -508(s0)                    # 4-byte Folded Spill
	addi	a0, s0, -172
	sw	a0, -516(s0)                    # 4-byte Folded Spill
	li	a2, 160
	sw	a2, -504(s0)                    # 4-byte Folded Spill
	call	memcpy
	lw	a1, -516(s0)                    # 4-byte Folded Reload
	lw	a2, -504(s0)                    # 4-byte Folded Reload
	li	a0, 7
	sw	a0, -16(s0)
	addi	a0, s0, -332
	sw	a0, -512(s0)                    # 4-byte Folded Spill
	call	memcpy
                                        # kill: def $x11 killed $x10
	lw	a0, -512(s0)                    # 4-byte Folded Reload
	call	ends
	srai	a1, a0, 31
	call	print_num
	lw	a1, -508(s0)                    # 4-byte Folded Reload
	lw	a2, -504(s0)                    # 4-byte Folded Reload
	addi	a0, s0, -492
	sw	a0, -500(s0)                    # 4-byte Folded Spill
	call	memcpy
                                        # kill: def $x11 killed $x10
	lw	a0, -500(s0)                    # 4-byte Folded Reload
	call	ends
	srai	a1, a0, 31
	call	print_num
	lw	a0, -496(s0)                    # 4-byte Folded Reload
	lw	ra, 524(sp)                     # 4-byte Folded Reload
	lw	s0, 520(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 528
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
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
	j	.LBB1_1
.LBB1_1:                                # =>This Inner Loop Header: Depth=1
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
	j	.LBB1_2
.LBB1_2:                                #   in Loop: Header=BB1_1 Depth=1
	lw	a1, -12(s0)
	lw	a0, -16(s0)
	or	a0, a0, a1
	bnez	a0, .LBB1_1
	j	.LBB1_3
.LBB1_3:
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
.Lfunc_end1:
	.size	print_num, .Lfunc_end1-print_num
                                        # -- End function
	.p2align	1                               # -- Begin function ends
	.type	ends,@function
ends:                                   # @ends
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	addi	s0, sp, 16
	mv	a1, a0
	sw	a1, -12(s0)
	lw	a0, 0(a1)
	li	a2, 100
	mul	a0, a0, a2
	lw	a2, 76(a1)
	li	a3, 10
	mul	a2, a2, a3
	add	a0, a0, a2
	lw	a1, 156(a1)
	add	a0, a0, a1
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end2:
	.size	ends, .Lfunc_end2-ends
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
.Lfunc_end3:
	.size	print, .Lfunc_end3-print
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
.Lfunc_end4:
	.size	sys3, .Lfunc_end4-sys3
                                        # -- End function
	.type	g,@object                       # @g
	.data
	.p2align	2, 0x0
g:
	.word	3                               # 0x3
	.word	1                               # 0x1
	.word	4                               # 0x4
	.word	1                               # 0x1
	.word	5                               # 0x5
	.word	9                               # 0x9
	.word	2                               # 0x2
	.word	6                               # 0x6
	.word	5                               # 0x5
	.word	3                               # 0x3
	.word	5                               # 0x5
	.word	8                               # 0x8
	.word	9                               # 0x9
	.word	7                               # 0x7
	.word	9                               # 0x9
	.word	3                               # 0x3
	.word	2                               # 0x2
	.word	3                               # 0x3
	.word	8                               # 0x8
	.word	4                               # 0x4
	.zero	80
	.size	g, 160

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym print_num
	.addrsig_sym ends
	.addrsig_sym print
	.addrsig_sym sys3
	.addrsig_sym g
