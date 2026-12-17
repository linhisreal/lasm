# exit: 0
	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"switch.c"
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -80
	sw	ra, 76(sp)                      # 4-byte Folded Spill
	sw	s0, 72(sp)                      # 4-byte Folded Spill
	sw	s1, 68(sp)                      # 4-byte Folded Spill
	sw	s2, 64(sp)                      # 4-byte Folded Spill
	sw	s3, 60(sp)                      # 4-byte Folded Spill
	sw	s4, 56(sp)                      # 4-byte Folded Spill
	sw	s5, 52(sp)                      # 4-byte Folded Spill
	sw	s6, 48(sp)                      # 4-byte Folded Spill
	sw	s7, 44(sp)                      # 4-byte Folded Spill
	sw	s8, 40(sp)                      # 4-byte Folded Spill
	sw	s9, 36(sp)                      # 4-byte Folded Spill
	sw	s10, 32(sp)                     # 4-byte Folded Spill
	li	a0, 8
	sw	a0, 4(sp)
	lw	a0, 4(sp)
	blez	a0, .LBB0_7
# %bb.1:
	li	s2, 0
	li	s3, 0
	addi	s4, sp, 30
	li	s5, 6
	lui	a0, %hi(.Lswitch.table.main)
	addi	s6, a0, %lo(.Lswitch.table.main)
	li	s7, 10
	addi	s8, sp, 8
.LBB0_2:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_5 Depth 2
	li	a0, -1
	bltu	s5, s2, .LBB0_4
# %bb.3:                                #   in Loop: Header=BB0_2 Depth=1
	slli	a0, s2, 2
	add	a0, a0, s6
	lw	a0, 0(a0)
.LBB0_4:                                #   in Loop: Header=BB0_2 Depth=1
	add	s3, s3, a0
	srai	s9, s3, 31
	sb	s7, 31(sp)
	li	s10, -23
	mv	s1, s4
	mv	s0, s3
.LBB0_5:                                #   Parent Loop BB0_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	a2, 10
	mv	a0, s0
	mv	a1, s9
	li	a3, 0
	call	__udivdi3
	seqz	a2, s9
	mul	a3, a0, s7
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s10, s10, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s9, a1
	beqz	a2, .LBB0_5
# %bb.6:                                #   in Loop: Header=BB0_2 Depth=1
	addi	a2, s10, 24
	sub	a1, s8, s10
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lw	a0, 4(sp)
	addi	s2, s2, 1
	blt	s2, a0, .LBB0_2
.LBB0_7:
	li	a0, 0
	lw	ra, 76(sp)                      # 4-byte Folded Reload
	lw	s0, 72(sp)                      # 4-byte Folded Reload
	lw	s1, 68(sp)                      # 4-byte Folded Reload
	lw	s2, 64(sp)                      # 4-byte Folded Reload
	lw	s3, 60(sp)                      # 4-byte Folded Reload
	lw	s4, 56(sp)                      # 4-byte Folded Reload
	lw	s5, 52(sp)                      # 4-byte Folded Reload
	lw	s6, 48(sp)                      # 4-byte Folded Reload
	lw	s7, 44(sp)                      # 4-byte Folded Reload
	lw	s8, 40(sp)                      # 4-byte Folded Reload
	lw	s9, 36(sp)                      # 4-byte Folded Reload
	lw	s10, 32(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 80
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        # -- End function
	.type	.Lswitch.table.main,@object     # @switch.table.main
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
.Lswitch.table.main:
	.word	11                              # 0xb
	.word	23                              # 0x17
	.word	37                              # 0x25
	.word	41                              # 0x29
	.word	59                              # 0x3b
	.word	67                              # 0x43
	.word	73                              # 0x49
	.size	.Lswitch.table.main, 28

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
