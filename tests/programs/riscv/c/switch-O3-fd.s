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
	addi	sp, sp, -48
	sw	s0, 44(sp)                      # 4-byte Folded Spill
	sw	s1, 40(sp)                      # 4-byte Folded Spill
	sw	s2, 36(sp)                      # 4-byte Folded Spill
	sw	s3, 32(sp)                      # 4-byte Folded Spill
	li	a0, 8
	sw	a0, 4(sp)
	lw	a0, 4(sp)
	blez	a0, .LBB0_7
# %bb.1:
	li	t5, 0
	li	t3, 0
	addi	t0, sp, 30
	li	a6, 6
	lui	a0, %hi(.Lswitch.table.main)
	addi	t2, a0, %lo(.Lswitch.table.main)
	li	t1, 10
	lui	a0, 838861
	addi	s2, a0, -819
	addi	t6, a0, -820
	addi	t4, sp, 8
.LBB0_2:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_5 Depth 2
	li	a0, -1
	bltu	a6, t5, .LBB0_4
# %bb.3:                                #   in Loop: Header=BB0_2 Depth=1
	slli	a0, t5, 2
	add	a0, a0, t2
	lw	a0, 0(a0)
.LBB0_4:                                #   in Loop: Header=BB0_2 Depth=1
	add	t3, t3, a0
	srai	a5, t3, 31
	sb	t1, 31(sp)
	li	s3, -23
	mv	a1, t0
	mv	a2, t3
.LBB0_5:                                #   Parent Loop BB0_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	srli	a4, a2, 1
	slli	a3, a5, 31
	or	a3, a3, a4
	srli	s0, a5, 1
	add	a4, a3, s0
	sltu	s1, a4, a3
	add	a4, a4, s1
	mulhu	s1, a4, s2
	srli	a7, s1, 2
	andi	s1, s1, -4
	add	a7, a7, s1
	sub	a4, a4, a7
	sub	s1, a3, a4
	mul	a7, s1, t6
	mulhu	a0, s1, s2
	add	a0, a0, a7
	sltu	a3, a3, a4
	sub	s0, s0, a3
	mul	a3, s0, s2
	seqz	a4, a5
	add	a5, a0, a3
	slli	a0, s1, 1
	sub	a0, a2, a0
	sltiu	a2, a2, 10
	mul	a3, s1, s2
	ori	a0, a0, 48
	sb	a0, 0(a1)
	and	a4, a4, a2
	addi	s3, s3, 1
	addi	a1, a1, -1
	mv	a2, a3
	beqz	a4, .LBB0_5
# %bb.6:                                #   in Loop: Header=BB0_2 Depth=1
	addi	a2, s3, 24
	sub	a1, t4, s3
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lw	a0, 4(sp)
	addi	t5, t5, 1
	blt	t5, a0, .LBB0_2
.LBB0_7:
	li	a0, 0
	lw	s0, 44(sp)                      # 4-byte Folded Reload
	lw	s1, 40(sp)                      # 4-byte Folded Reload
	lw	s2, 36(sp)                      # 4-byte Folded Reload
	lw	s3, 32(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 48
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
