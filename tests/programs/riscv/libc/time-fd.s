	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"time.c"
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
	sw	zero, 12(sp)
	sw	zero, 8(sp)
	addi	a0, sp, 8
	call	time
	lw	a3, 12(sp)
	lw	a2, 8(sp)
	xor	a1, a1, a3
	xor	a0, a0, a2
	or	a0, a0, a1
	seqz	a1, a0
	beqz	a3, .LBB0_2
# %bb.1:
	sgtz	a2, a3
	j	.LBB0_3
.LBB0_2:
	lui	a0, 415039
	addi	a0, a0, 256
	sltu	a2, a0, a2
.LBB0_3:
	lui	a0, %hi(.L.str)
	addi	a0, a0, %lo(.L.str)
	call	printf
	addi	a1, sp, 48
	li	a0, 0
	call	clock_gettime
	mv	a1, a0
	lui	a0, %hi(.L.str.1)
	addi	s0, a0, %lo(.L.str.1)
	mv	a0, s0
	call	printf
	lw	a0, 48(sp)
	lw	a2, 52(sp)
	lw	a3, 12(sp)
	lw	a4, 8(sp)
	beq	a2, a3, .LBB0_5
# %bb.4:
	slt	a1, a2, a3
	j	.LBB0_6
.LBB0_5:
	sltu	a1, a0, a4
.LBB0_6:
	addi	a5, a4, 5
	sltu	a4, a5, a4
	add	a3, a3, a4
	beq	a2, a3, .LBB0_8
# %bb.7:
	slt	a0, a3, a2
	j	.LBB0_9
.LBB0_8:
	sltu	a0, a5, a0
.LBB0_9:
	or	a0, a0, a1
	lw	a2, 56(sp)
	xori	a1, a0, 1
	lui	a0, 244141
	addi	a0, a0, -1536
	sltu	a2, a2, a0
	lui	a0, %hi(.L.str.2)
	addi	s1, a0, %lo(.L.str.2)
	mv	a0, s1
	call	printf
	addi	a0, sp, 16
	li	a1, 0
	call	gettimeofday
	mv	a1, a0
	mv	a0, s0
	call	printf
	lw	a0, 16(sp)
	lw	a2, 20(sp)
	lw	a3, 52(sp)
	lw	a4, 48(sp)
	beq	a2, a3, .LBB0_11
# %bb.10:
	slt	a1, a2, a3
	j	.LBB0_12
.LBB0_11:
	sltu	a1, a0, a4
.LBB0_12:
	addi	a5, a4, 5
	sltu	a4, a5, a4
	add	a3, a3, a4
	beq	a2, a3, .LBB0_14
# %bb.13:
	slt	a0, a3, a2
	j	.LBB0_15
.LBB0_14:
	sltu	a0, a5, a0
.LBB0_15:
	or	a0, a0, a1
	lw	a2, 24(sp)
	xori	a1, a0, 1
	lui	a0, 244
	addi	a0, a0, 576
	sltu	a2, a2, a0
	mv	a0, s1
	call	printf
	li	a0, 1
	addi	a1, sp, 48
	call	clock_gettime
	li	s0, 0
	li	s1, 200
	j	.LBB0_17
.LBB0_16:                               #   in Loop: Header=BB0_17 Depth=1
	lw	a0, 44(sp)
	add	s0, s0, a4
	lw	a1, 40(sp)
	lw	a2, 36(sp)
	sw	a0, 60(sp)
	lw	a0, 32(sp)
	sw	a1, 56(sp)
	sw	a2, 52(sp)
	addi	s1, s1, -1
	sw	a0, 48(sp)
	beqz	s1, .LBB0_21
.LBB0_17:                               # =>This Inner Loop Header: Depth=1
	li	a0, 1
	addi	a1, sp, 32
	call	clock_gettime
	lw	a0, 36(sp)
	lw	a2, 32(sp)
	lw	a1, 52(sp)
	lw	a3, 48(sp)
	beq	a0, a1, .LBB0_19
# %bb.18:                               #   in Loop: Header=BB0_17 Depth=1
	slt	a5, a0, a1
	li	a4, 1
	bnez	a5, .LBB0_16
	j	.LBB0_20
.LBB0_19:                               #   in Loop: Header=BB0_17 Depth=1
	sltu	a5, a2, a3
	li	a4, 1
	bnez	a5, .LBB0_16
.LBB0_20:                               #   in Loop: Header=BB0_17 Depth=1
	xor	a2, a2, a3
	lw	a3, 40(sp)
	lw	a4, 56(sp)
	xor	a0, a0, a1
	or	a0, a0, a2
	seqz	a0, a0
	slt	a4, a3, a4
	and	a4, a4, a0
	j	.LBB0_16
.LBB0_21:
	li	a0, 99
	addi	a1, sp, 48
	call	clock_gettime
	mv	a2, a0
	lui	a0, %hi(.L.str)
	addi	s1, a0, %lo(.L.str)
	mv	a0, s1
	mv	a1, s0
	call	printf
	call	clock
	mv	s0, a0
	not	a0, a0
	srli	s2, a0, 31
	call	clock
	sub	a0, a0, s0
	lui	a1, 244
	addi	a1, a1, 576
	slt	a2, a0, a1
	mv	a0, s1
	mv	a1, s2
	call	printf
	addi	a0, sp, 48
	li	a1, 1
	call	timespec_get
	lw	a2, 8(sp)
	lw	a3, 12(sp)
	mv	s0, a0
	addi	a0, a2, 90
	sltu	a1, a0, a2
	add	a1, a1, a3
	call	difftime
	fsd	fa0, 0(sp)
	lw	a2, 0(sp)
	lw	a3, 4(sp)
	lui	a0, %hi(.L.str.3)
	addi	a0, a0, %lo(.L.str.3)
	mv	a1, s0
	call	printf
	li	a0, 0
	lw	ra, 76(sp)                      # 4-byte Folded Reload
	lw	s0, 72(sp)                      # 4-byte Folded Reload
	lw	s1, 68(sp)                      # 4-byte Folded Reload
	lw	s2, 64(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 80
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        # -- End function
	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"%d %d\n"
	.size	.L.str, 7

	.type	.L.str.1,@object                # @.str.1
.L.str.1:
	.asciz	"%d"
	.size	.L.str.1, 3

	.type	.L.str.2,@object                # @.str.2
.L.str.2:
	.asciz	" %d %d\n"
	.size	.L.str.2, 8

	.type	.L.str.3,@object                # @.str.3
.L.str.3:
	.asciz	"%d %g\n"
	.size	.L.str.3, 7

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
