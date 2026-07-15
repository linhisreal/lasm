	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"heap.c"
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -112
	sw	ra, 108(sp)                     # 4-byte Folded Spill
	sw	s0, 104(sp)                     # 4-byte Folded Spill
	sw	s1, 100(sp)                     # 4-byte Folded Spill
	sw	s2, 96(sp)                      # 4-byte Folded Spill
	sw	s3, 92(sp)                      # 4-byte Folded Spill
	sw	s4, 88(sp)                      # 4-byte Folded Spill
	sw	s5, 84(sp)                      # 4-byte Folded Spill
	sw	s6, 80(sp)                      # 4-byte Folded Spill
	sw	s7, 76(sp)                      # 4-byte Folded Spill
	sw	s8, 72(sp)                      # 4-byte Folded Spill
	sw	s9, 68(sp)                      # 4-byte Folded Spill
	sw	s10, 64(sp)                     # 4-byte Folded Spill
	sw	s11, 60(sp)                     # 4-byte Folded Spill
	lui	s4, 1
	addi	s4, s4, -1
	li	a0, 222
	lui	a2, 3
	li	a3, 3
	li	a4, 34
	li	a5, -1
	li	a1, 0
	call	sys6
	mv	s2, a0
	li	s6, 0
	and	s0, a0, s4
	li	s5, 10
	sb	s5, 27(sp)
	li	s3, -23
	addi	s1, sp, 26
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s6
	li	a3, 0
	call	__udivdi3
	seqz	a2, s6
	mul	a3, a0, s5
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s3, s3, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s6, a1
	beqz	a2, .LBB0_1
# %bb.2:
	addi	a2, s3, 24
	addi	a0, sp, 4
	sub	a1, a0, s3
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	li	s0, 0
	lui	a0, 3
	add	a0, a0, s2
	mv	a1, s2
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	lbu	a2, 0(a1)
	slli	a3, s0, 5
	sub	a3, a3, s0
	addi	a1, a1, 1
	add	s0, a3, a2
	bne	a1, a0, .LBB0_3
# %bb.4:
	li	s6, 0
	li	s5, 10
	sb	s5, 27(sp)
	li	s3, -23
	addi	s1, sp, 26
.LBB0_5:                                # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s6
	li	a3, 0
	call	__udivdi3
	seqz	a2, s6
	mul	a3, a0, s5
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s3, s3, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s6, a1
	beqz	a2, .LBB0_5
# %bb.6:
	addi	a2, s3, 24
	addi	a0, sp, 4
	sub	a1, a0, s3
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	li	a0, 0
	lui	a1, 3
.LBB0_7:                                # =>This Inner Loop Header: Depth=1
	slli	a2, a0, 3
	sub	a2, a2, a0
	addi	a2, a2, 1
	add	a3, s2, a0
	addi	a0, a0, 1
	sb	a2, 0(a3)
	bne	a0, a1, .LBB0_7
# %bb.8:
	lui	a0, 1
	add	a0, a0, s2
	li	a1, 1
	li	a7, 215
	li	a2, 0
	#APP
	ecall
	#NO_APP
	mv	s0, a0
	srai	s3, a0, 31
	li	s5, 10
	sb	s5, 27(sp)
	li	s6, -23
	addi	s1, sp, 26
.LBB0_9:                                # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s3
	li	a3, 0
	call	__udivdi3
	seqz	a2, s3
	mul	a3, a0, s5
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s6, s6, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s3, a1
	beqz	a2, .LBB0_9
# %bb.10:
	addi	a2, s6, 24
	addi	a0, sp, 4
	sub	a1, a0, s6
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	s3, 1
	add	s3, s3, s2
	li	a0, 222
	lui	a2, 1
	li	a3, 3
	li	a4, 50
	li	a5, -1
	mv	a1, s3
	call	sys6
	sub	s0, a0, s2
	srai	s7, s0, 31
	li	s6, 10
	sb	s6, 27(sp)
	li	s5, -23
	addi	s1, sp, 26
.LBB0_11:                               # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s7
	li	a3, 0
	call	__udivdi3
	seqz	a2, s7
	mul	a3, a0, s6
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s5, s5, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s7, a1
	beqz	a2, .LBB0_11
# %bb.12:
	addi	a2, s5, 24
	addi	a0, sp, 4
	sub	a1, a0, s5
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	li	s0, 0
	lui	a0, 3
	add	a0, a0, s2
	mv	a1, s2
.LBB0_13:                               # =>This Inner Loop Header: Depth=1
	lbu	a2, 0(a1)
	slli	a3, s0, 5
	sub	a3, a3, s0
	addi	a1, a1, 1
	add	s0, a3, a2
	bne	a1, a0, .LBB0_13
# %bb.14:
	li	s7, 0
	li	s6, 10
	sb	s6, 27(sp)
	li	s5, -23
	addi	s1, sp, 26
.LBB0_15:                               # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s7
	li	a3, 0
	call	__udivdi3
	seqz	a2, s7
	mul	a3, a0, s6
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s5, s5, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s7, a1
	beqz	a2, .LBB0_15
# %bb.16:
	addi	a2, s5, 24
	addi	a0, sp, 4
	sub	a1, a0, s5
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, 256
	addi	a4, a0, 34
	li	a0, 222
	lui	a2, 1
	li	a3, 3
	li	a5, -1
	mv	a1, s3
	call	sys6
	neg	s0, a0
	srai	s3, s0, 31
	li	s5, 10
	sb	s5, 27(sp)
	li	s6, -23
	addi	s1, sp, 26
.LBB0_17:                               # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s3
	li	a3, 0
	call	__udivdi3
	seqz	a2, s3
	mul	a3, a0, s5
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s6, s6, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s3, a1
	beqz	a2, .LBB0_17
# %bb.18:
	addi	a2, s6, 24
	addi	a0, sp, 4
	sub	a1, a0, s6
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	addi	s3, s2, 1
	li	a0, 222
	lui	a2, 1
	li	a3, 3
	li	a4, 50
	li	a5, -1
	mv	a1, s3
	call	sys6
	neg	s0, a0
	srai	s5, s0, 31
	li	s6, 10
	sb	s6, 27(sp)
	li	s7, -23
	addi	s1, sp, 26
.LBB0_19:                               # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s5
	li	a3, 0
	call	__udivdi3
	seqz	a2, s5
	mul	a3, a0, s6
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s7, s7, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s5, a1
	beqz	a2, .LBB0_19
# %bb.20:
	addi	a2, s7, 24
	addi	a0, sp, 4
	sub	a1, a0, s7
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	li	a0, 222
	li	a3, 3
	li	a4, 34
	li	a5, -1
	li	a1, 0
	li	a2, 0
	call	sys6
	neg	s0, a0
	srai	s5, s0, 31
	li	s6, 10
	sb	s6, 27(sp)
	li	s7, -23
	addi	s1, sp, 26
.LBB0_21:                               # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s5
	li	a3, 0
	call	__udivdi3
	seqz	a2, s5
	mul	a3, a0, s6
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s7, s7, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s5, a1
	beqz	a2, .LBB0_21
# %bb.22:
	addi	a2, s7, 24
	addi	a0, sp, 4
	sub	a1, a0, s7
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	li	a0, 222
	lui	a2, 1
	li	a3, 3
	li	a4, 32
	li	a5, -1
	li	a1, 0
	call	sys6
	neg	s0, a0
	srai	s5, s0, 31
	li	s6, 10
	sb	s6, 27(sp)
	li	s7, -23
	addi	s1, sp, 26
.LBB0_23:                               # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s5
	li	a3, 0
	call	__udivdi3
	seqz	a2, s5
	mul	a3, a0, s6
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s7, s7, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s5, a1
	beqz	a2, .LBB0_23
# %bb.24:
	addi	a2, s7, 24
	addi	a0, sp, 4
	sub	a1, a0, s7
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	li	a0, 222
	lui	a2, 1
	li	a3, 3
	li	a4, 2
	li	a5, -1
	li	a1, 0
	call	sys6
	neg	s0, a0
	srai	s5, s0, 31
	li	s6, 10
	sb	s6, 27(sp)
	li	s7, -23
	addi	s1, sp, 26
.LBB0_25:                               # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s5
	li	a3, 0
	call	__udivdi3
	seqz	a2, s5
	mul	a3, a0, s6
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s7, s7, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s5, a1
	beqz	a2, .LBB0_25
# %bb.26:
	addi	a2, s7, 24
	addi	a0, sp, 4
	sub	a1, a0, s7
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a1, 1
	li	a7, 215
	li	a2, 0
	mv	a0, s3
	#APP
	ecall
	#NO_APP
	neg	s0, a0
	srai	s3, s0, 31
	li	s5, 10
	sb	s5, 27(sp)
	li	s6, -23
	addi	s1, sp, 26
.LBB0_27:                               # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s3
	li	a3, 0
	call	__udivdi3
	seqz	a2, s3
	mul	a3, a0, s5
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s6, s6, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s3, a1
	beqz	a2, .LBB0_27
# %bb.28:
	addi	a2, s6, 24
	addi	a0, sp, 4
	sub	a1, a0, s6
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	li	a7, 215
	li	a1, 0
	li	a2, 0
	mv	a0, s2
	#APP
	ecall
	#NO_APP
	neg	s0, a0
	srai	s3, s0, 31
	li	s5, 10
	sb	s5, 27(sp)
	li	s6, -23
	addi	s1, sp, 26
.LBB0_29:                               # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s3
	li	a3, 0
	call	__udivdi3
	seqz	a2, s3
	mul	a3, a0, s5
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s6, s6, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s3, a1
	beqz	a2, .LBB0_29
# %bb.30:
	addi	a2, s6, 24
	addi	a0, sp, 4
	sub	a1, a0, s6
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a1, 1
	li	a2, 1
	li	a7, 226
	mv	a0, s2
	#APP
	ecall
	#NO_APP
	mv	s0, a0
	srai	s3, a0, 31
	li	s5, 10
	sb	s5, 27(sp)
	li	s6, -23
	addi	s1, sp, 26
.LBB0_31:                               # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s3
	li	a3, 0
	call	__udivdi3
	seqz	a2, s3
	mul	a3, a0, s5
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s6, s6, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s3, a1
	beqz	a2, .LBB0_31
# %bb.32:
	addi	a2, s6, 24
	addi	a0, sp, 4
	sub	a1, a0, s6
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a1, 1
	li	a2, 3
	li	a7, 226
	mv	a0, s2
	#APP
	ecall
	#NO_APP
	mv	s0, a0
	srai	s6, a0, 31
	li	s5, 10
	sb	s5, 27(sp)
	li	s3, -23
	addi	s1, sp, 26
.LBB0_33:                               # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s6
	li	a3, 0
	call	__udivdi3
	seqz	a2, s6
	mul	a3, a0, s5
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s3, s3, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s6, a1
	beqz	a2, .LBB0_33
# %bb.34:
	li	s5, 0
	addi	a2, s3, 24
	addi	a0, sp, 4
	sub	a1, a0, s3
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	li	a7, 214
	li	a1, 0
	li	a2, 0
	li	a0, 0
	#APP
	ecall
	#NO_APP
	mv	s3, a0
	and	s1, a0, s4
	li	s4, 10
	sb	s4, 27(sp)
	li	s6, -23
	addi	s0, sp, 26
.LBB0_35:                               # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s1
	mv	a1, s5
	li	a3, 0
	call	__udivdi3
	seqz	a2, s5
	mul	a3, a0, s4
	sub	a3, s1, a3
	ori	a3, a3, 48
	sb	a3, 0(s0)
	sltiu	a3, s1, 10
	and	a2, a2, a3
	addi	s6, s6, 1
	addi	s0, s0, -1
	mv	s1, a0
	mv	s5, a1
	beqz	a2, .LBB0_35
# %bb.36:
	addi	a2, s6, 24
	addi	a0, sp, 4
	sub	a1, a0, s6
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, 2
	addi	a0, a0, 1808
	add	a0, a0, s3
	li	a7, 214
	li	a1, 0
	li	a2, 0
	#APP
	ecall
	#NO_APP
	sub	s0, a0, s3
	srai	s6, s0, 31
	li	s5, 10
	sb	s5, 27(sp)
	li	s4, -23
	addi	s1, sp, 26
.LBB0_37:                               # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s6
	li	a3, 0
	call	__udivdi3
	seqz	a2, s6
	mul	a3, a0, s5
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s4, s4, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s6, a1
	beqz	a2, .LBB0_37
# %bb.38:
	li	s0, 0
	addi	a2, s4, 24
	addi	a0, sp, 4
	sub	a1, a0, s4
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, 2
	addi	a0, a0, 1808
	add	a0, a0, s3
	mv	a1, s3
.LBB0_39:                               # =>This Inner Loop Header: Depth=1
	lbu	a2, 0(a1)
	slli	a3, s0, 5
	sub	a3, a3, s0
	addi	a1, a1, 1
	add	s0, a3, a2
	bne	a1, a0, .LBB0_39
# %bb.40:
	li	s6, 0
	li	s5, 10
	sb	s5, 27(sp)
	li	s4, -23
	addi	s1, sp, 26
.LBB0_41:                               # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s6
	li	a3, 0
	call	__udivdi3
	seqz	a2, s6
	mul	a3, a0, s5
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s4, s4, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s6, a1
	beqz	a2, .LBB0_41
# %bb.42:
	addi	a2, s4, 24
	addi	a0, sp, 4
	sub	a1, a0, s4
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	li	a0, 0
	lui	a1, 2
	addi	a1, a1, 1808
.LBB0_43:                               # =>This Inner Loop Header: Depth=1
	slli	a2, a0, 3
	sub	a2, a2, a0
	addi	a2, a2, 3
	add	a3, s3, a0
	addi	a0, a0, 1
	sb	a2, 0(a3)
	bne	a0, a1, .LBB0_43
# %bb.44:
	li	s0, 0
	lui	a0, 2
	addi	a0, a0, 1808
	add	a0, a0, s3
	mv	a1, s3
.LBB0_45:                               # =>This Inner Loop Header: Depth=1
	lbu	a2, 0(a1)
	slli	a3, s0, 5
	sub	a3, a3, s0
	addi	a1, a1, 1
	add	s0, a3, a2
	bne	a1, a0, .LBB0_45
# %bb.46:
	li	s6, 0
	li	s5, 10
	sb	s5, 27(sp)
	li	s4, -23
	addi	s1, sp, 26
.LBB0_47:                               # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s6
	li	a3, 0
	call	__udivdi3
	seqz	a2, s6
	mul	a3, a0, s5
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s4, s4, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s6, a1
	beqz	a2, .LBB0_47
# %bb.48:
	addi	a2, s4, 24
	addi	a0, sp, 4
	sub	a1, a0, s4
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, 1
	addi	a0, a0, 904
	add	a0, a0, s3
	li	a7, 214
	li	a1, 0
	li	a2, 0
	#APP
	ecall
	#NO_APP
	sub	s0, a0, s3
	srai	s4, s0, 31
	li	s5, 10
	sb	s5, 27(sp)
	li	s6, -23
	addi	s1, sp, 26
.LBB0_49:                               # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s4
	li	a3, 0
	call	__udivdi3
	seqz	a2, s4
	mul	a3, a0, s5
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s6, s6, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s4, a1
	beqz	a2, .LBB0_49
# %bb.50:
	addi	a2, s6, 24
	addi	a0, sp, 4
	sub	a1, a0, s6
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, 5
	addi	a0, a0, -480
	add	a0, a0, s3
	li	a7, 214
	li	a1, 0
	li	a2, 0
	#APP
	ecall
	#NO_APP
	sub	s0, a0, s3
	srai	s6, s0, 31
	li	s5, 10
	sb	s5, 27(sp)
	li	s4, -23
	addi	s1, sp, 26
.LBB0_51:                               # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s6
	li	a3, 0
	call	__udivdi3
	seqz	a2, s6
	mul	a3, a0, s5
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s4, s4, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s6, a1
	beqz	a2, .LBB0_51
# %bb.52:
	li	s0, 0
	addi	a2, s4, 24
	addi	a0, sp, 4
	sub	a1, a0, s4
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, 1
	addi	a0, a0, 904
	add	a0, a0, s3
	mv	a1, s3
.LBB0_53:                               # =>This Inner Loop Header: Depth=1
	lbu	a2, 0(a1)
	slli	a3, s0, 5
	sub	a3, a3, s0
	addi	a1, a1, 1
	add	s0, a3, a2
	bne	a1, a0, .LBB0_53
# %bb.54:
	li	s6, 0
	li	s5, 10
	sb	s5, 27(sp)
	li	s4, -23
	addi	s1, sp, 26
.LBB0_55:                               # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s6
	li	a3, 0
	call	__udivdi3
	seqz	a2, s6
	mul	a3, a0, s5
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s4, s4, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s6, a1
	beqz	a2, .LBB0_55
# %bb.56:
	li	s0, 0
	addi	a2, s4, 24
	addi	a0, sp, 4
	sub	a1, a0, s4
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, 2
	add	a0, a0, s3
	lui	a1, 5
	addi	a1, a1, -480
	add	a1, a1, s3
.LBB0_57:                               # =>This Inner Loop Header: Depth=1
	lbu	a2, 0(a0)
	slli	a3, s0, 5
	sub	a3, a3, s0
	addi	a0, a0, 1
	add	s0, a3, a2
	bne	a0, a1, .LBB0_57
# %bb.58:
	li	s6, 0
	li	s5, 10
	sb	s5, 27(sp)
	li	s4, -23
	addi	s1, sp, 26
.LBB0_59:                               # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s6
	li	a3, 0
	call	__udivdi3
	seqz	a2, s6
	mul	a3, a0, s5
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s4, s4, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s6, a1
	beqz	a2, .LBB0_59
# %bb.60:
	addi	a2, s4, 24
	addi	a0, sp, 4
	sub	a1, a0, s4
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	li	a7, 214
	lui	a0, 1
	li	a1, 0
	li	a2, 0
	#APP
	ecall
	#NO_APP
	sub	s0, a0, s3
	srai	s4, s0, 31
	li	s5, 10
	sb	s5, 27(sp)
	li	s6, -23
	addi	s1, sp, 26
.LBB0_61:                               # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s4
	li	a3, 0
	call	__udivdi3
	seqz	a2, s4
	mul	a3, a0, s5
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s6, s6, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s4, a1
	beqz	a2, .LBB0_61
# %bb.62:
	addi	a2, s6, 24
	addi	a0, sp, 4
	sub	a1, a0, s6
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	li	a7, 214
	li	a1, 0
	li	a2, 0
	mv	a0, s3
	#APP
	ecall
	#NO_APP
	sub	s0, a0, s3
	srai	s3, s0, 31
	li	s4, 10
	sb	s4, 27(sp)
	li	s5, -23
	addi	s1, sp, 26
.LBB0_63:                               # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s3
	li	a3, 0
	call	__udivdi3
	seqz	a2, s3
	mul	a3, a0, s4
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s5, s5, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s3, a1
	beqz	a2, .LBB0_63
# %bb.64:
	addi	a2, s5, 24
	addi	s3, sp, 4
	sub	a1, s3, s5
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	addi	a0, sp, 4
	li	a2, 32
	li	a1, 0
	call	memset
	li	s7, 0
	li	s6, 0
	li	s0, 0
	li	a3, 40
	lui	a0, 2
	addi	t0, a0, 197
	li	t1, 500
	lui	t2, 16
	addi	t2, t2, -1
	li	t3, 37
	lui	t4, %hi(unused)
	addi	t5, t4, %lo(unused)
	li	t6, 400
.LBB0_65:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_68 Depth 2
                                        #     Child Loop BB0_74 Depth 2
                                        #     Child Loop BB0_76 Depth 2
	slli	a0, s0, 2
	add	a0, a0, s0
	andi	a0, a0, 7
	slli	a0, a0, 2
	add	s4, s3, a0
	lw	a0, 0(s4)
	beqz	a0, .LBB0_67
# %bb.66:                               #   in Loop: Header=BB0_65 Depth=1
	lw	a1, %lo(unused)(t4)
	addi	a2, a0, -8
	sw	a1, -8(a0)
	sw	a2, %lo(unused)(t4)
.LBB0_67:                               #   in Loop: Header=BB0_65 Depth=1
	slli	a0, s7, 16
	srli	a0, a0, 18
	mul	a0, a0, t0
	srli	a0, a0, 20
	mul	a0, a0, t1
	sub	a0, a3, a0
	and	s5, a0, t2
	mul	a0, s0, t3
	slli	a1, a0, 16
	srli	a1, a1, 18
	mul	a1, a1, t0
	srli	a1, a1, 20
	mul	a1, a1, t1
	sub	a0, a0, a1
	addi	a0, a0, 40
	and	a0, a0, t2
	addi	a0, a0, 15
	andi	a4, a0, 2032
	mv	s1, t5
.LBB0_68:                               #   Parent Loop BB0_65 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	mv	a0, s1
	lw	s1, 0(s1)
	beqz	s1, .LBB0_71
# %bb.69:                               #   in Loop: Header=BB0_68 Depth=2
	lw	a1, 4(s1)
	blt	a1, a4, .LBB0_68
# %bb.70:                               #   in Loop: Header=BB0_65 Depth=1
	lw	a1, 0(s1)
	sw	a1, 0(a0)
	addi	s1, s1, 8
	j	.LBB0_73
.LBB0_71:                               #   in Loop: Header=BB0_65 Depth=1
	li	a7, 214
	li	a1, 0
	li	a2, 0
	li	a0, 0
	#APP
	ecall
	#NO_APP
	mv	a6, a0
	addi	s8, a0, 8
	add	a5, s8, a4
	li	a7, 214
	li	a1, 0
	li	a2, 0
	mv	a0, a5
	#APP
	ecall
	#NO_APP
	bne	a5, a0, .LBB0_73
# %bb.72:                               #   in Loop: Header=BB0_65 Depth=1
	sw	a4, 4(a6)
	mv	s1, s8
.LBB0_73:                               #   in Loop: Header=BB0_65 Depth=1
	sw	s1, 0(s4)
	add	s5, s5, s1
	mv	a0, s0
	mv	a1, s1
.LBB0_74:                               #   Parent Loop BB0_65 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	sb	a0, 0(a1)
	addi	a1, a1, 1
	addi	a0, a0, 7
	bne	a1, s5, .LBB0_74
# %bb.75:                               #   in Loop: Header=BB0_65 Depth=1
	li	a0, 0
.LBB0_76:                               #   Parent Loop BB0_65 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lbu	a1, 0(s1)
	slli	a2, a0, 5
	sub	a0, a2, a0
	addi	s1, s1, 1
	add	a0, a0, a1
	bne	s1, s5, .LBB0_76
# %bb.77:                               #   in Loop: Header=BB0_65 Depth=1
	add	s6, s6, a0
	addi	s0, s0, 1
	addi	a3, a3, 37
	addi	s7, s7, 37
	bne	s0, t6, .LBB0_65
# %bb.78:
	li	s0, 0
	li	s3, 10
	sb	s3, 59(sp)
	li	s7, -23
	addi	s1, sp, 58
.LBB0_79:                               # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s6
	mv	a1, s0
	li	a3, 0
	call	__udivdi3
	seqz	a2, s0
	mul	a3, a0, s3
	sub	a3, s6, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s6, 10
	and	a2, a2, a3
	addi	s7, s7, 1
	addi	s1, s1, -1
	mv	s6, a0
	mv	s0, a1
	beqz	a2, .LBB0_79
# %bb.80:
	li	s5, 0
	li	s4, 0
	addi	a2, s7, 24
	addi	a0, sp, 36
	sub	a1, a0, s7
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, 24
	addi	s3, a0, 1696
	addi	s6, a0, 696
	li	s7, 10
	li	s9, 40
.LBB0_81:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_82 Depth 2
                                        #     Child Loop BB0_84 Depth 2
                                        #     Child Loop BB0_86 Depth 2
                                        #     Child Loop BB0_88 Depth 2
                                        #     Child Loop BB0_90 Depth 2
                                        #     Child Loop BB0_92 Depth 2
	li	a0, 222
	li	a3, 3
	li	a4, 33
	li	a5, -1
	li	a1, 0
	mv	a2, s3
	call	sys6
	li	a1, 0
	addi	a3, a0, 100
	mv	a2, a0
.LBB0_82:                               #   Parent Loop BB0_81 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lbu	a4, 0(a2)
	slli	a5, a1, 5
	sub	a1, a5, a1
	addi	a2, a2, 1
	add	a1, a1, a4
	bne	a2, a3, .LBB0_82
# %bb.83:                               #   in Loop: Header=BB0_81 Depth=1
	li	s11, 0
	add	a4, a0, s6
	add	a2, a0, s3
	mv	a5, a4
.LBB0_84:                               #   Parent Loop BB0_81 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lbu	s1, 0(a5)
	slli	s0, s11, 5
	sub	s11, s0, s11
	addi	a5, a5, 1
	add	s11, s11, s1
	bne	a5, a2, .LBB0_84
# %bb.85:                               #   in Loop: Header=BB0_81 Depth=1
	mv	a5, s4
	mv	s1, a0
.LBB0_86:                               #   Parent Loop BB0_81 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	sb	a5, 0(s1)
	addi	s1, s1, 1
	addi	a5, a5, 7
	bne	s1, a3, .LBB0_86
# %bb.87:                               #   in Loop: Header=BB0_81 Depth=1
	mv	a3, s4
.LBB0_88:                               #   Parent Loop BB0_81 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	sb	a3, 0(a4)
	addi	a4, a4, 1
	addi	a3, a3, 7
	bne	a4, a2, .LBB0_88
# %bb.89:                               #   in Loop: Header=BB0_81 Depth=1
	li	s10, 0
	mv	a3, a0
.LBB0_90:                               #   Parent Loop BB0_81 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lbu	a4, 0(a3)
	slli	a5, s10, 5
	sub	s10, a5, s10
	addi	a3, a3, 1
	add	s10, s10, a4
	bne	a3, a2, .LBB0_90
# %bb.91:                               #   in Loop: Header=BB0_81 Depth=1
	add	a1, a1, s5
	add	s11, s11, a1
	li	a7, 215
	mv	a1, s3
	li	a2, 0
	#APP
	ecall
	#NO_APP
	mv	s0, a0
	srai	s1, a0, 31
	sb	s7, 27(sp)
	li	s5, -23
	addi	s8, sp, 26
.LBB0_92:                               #   Parent Loop BB0_81 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	li	a2, 10
	mv	a0, s0
	mv	a1, s1
	li	a3, 0
	call	__udivdi3
	seqz	a2, s1
	mul	a3, a0, s7
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s8)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s5, s5, 1
	addi	s8, s8, -1
	mv	s0, a0
	mv	s1, a1
	beqz	a2, .LBB0_92
# %bb.93:                               #   in Loop: Header=BB0_81 Depth=1
	addi	a2, s5, 24
	addi	a0, sp, 4
	sub	a1, a0, s5
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	addi	s4, s4, 1
	add	s5, s11, s10
	bne	s4, s9, .LBB0_81
# %bb.94:
	li	s1, 0
	li	s3, 10
	sb	s3, 27(sp)
	li	s4, -23
	addi	s0, sp, 26
.LBB0_95:                               # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s5
	mv	a1, s1
	li	a3, 0
	call	__udivdi3
	seqz	a2, s1
	mul	a3, a0, s3
	sub	a3, s5, a3
	ori	a3, a3, 48
	sb	a3, 0(s0)
	sltiu	a3, s5, 10
	and	a2, a2, a3
	addi	s4, s4, 1
	addi	s0, s0, -1
	mv	s5, a0
	mv	s1, a1
	beqz	a2, .LBB0_95
# %bb.96:
	addi	a2, s4, 24
	addi	a0, sp, 4
	sub	a1, a0, s4
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	li	a0, 222
	lui	a2, 2
	li	a3, 3
	li	a4, 34
	li	a5, -1
	lui	s0, 2
	li	a1, 0
	call	sys6
	mv	a1, a0
	li	a0, 0
.LBB0_97:                               # =>This Inner Loop Header: Depth=1
	slli	a2, a0, 3
	sub	a2, a2, a0
	addi	a2, a2, 9
	add	a3, a1, a0
	addi	a0, a0, 1
	sb	a2, 0(a3)
	bne	a0, s0, .LBB0_97
# %bb.98:
	li	s0, 0
	lui	a0, 2
	add	a0, a0, a1
	mv	a2, a1
.LBB0_99:                               # =>This Inner Loop Header: Depth=1
	lbu	a3, 0(a2)
	slli	a4, s0, 5
	sub	a4, a4, s0
	addi	a2, a2, 1
	add	s0, a4, a3
	bne	a2, a0, .LBB0_99
# %bb.100:
	li	a0, 216
	lui	a2, 2
	lui	a3, 20
	li	a4, 1
	lui	s1, 2
	li	a5, 0
	call	sys6
	mv	s3, a0
	li	a0, 0
	add	a1, s3, s1
	mv	a2, s3
.LBB0_101:                              # =>This Inner Loop Header: Depth=1
	lbu	a3, 0(a2)
	slli	a4, a0, 5
	sub	a0, a4, a0
	addi	a2, a2, 1
	add	a0, a0, a3
	bne	a2, a1, .LBB0_101
# %bb.102:
	li	s1, 0
	xor	a0, a0, s0
	seqz	a0, a0
	li	a1, 10
	sb	a1, 27(sp)
	addi	a0, a0, 48
	addi	s4, sp, 26
	sb	a0, 26(sp)
	li	a2, 2
	li	a7, 64
	li	a0, 1
	mv	a1, s4
	#APP
	ecall
	#NO_APP
	lui	a0, 2
	add	a0, a0, s3
	lui	a1, 20
	add	a1, a1, s3
.LBB0_103:                              # =>This Inner Loop Header: Depth=1
	lbu	a2, 0(a0)
	slli	a3, s1, 5
	sub	a3, a3, s1
	addi	a0, a0, 1
	add	s1, a3, a2
	bne	a0, a1, .LBB0_103
# %bb.104:
	li	s0, 0
	li	s6, 10
	sb	s6, 27(sp)
	li	s5, -23
.LBB0_105:                              # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s1
	mv	a1, s0
	li	a3, 0
	call	__udivdi3
	seqz	a2, s0
	mul	a3, a0, s6
	sub	a3, s1, a3
	ori	a3, a3, 48
	sb	a3, 0(s4)
	sltiu	a3, s1, 10
	and	a2, a2, a3
	addi	s5, s5, 1
	addi	s4, s4, -1
	mv	s1, a0
	mv	s0, a1
	beqz	a2, .LBB0_105
# %bb.106:
	addi	a2, s5, 24
	addi	a0, sp, 4
	sub	a1, a0, s5
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	li	a0, 216
	lui	a2, 20
	lui	a3, 1
	mv	a1, s3
	li	a4, 0
	li	a5, 0
	call	sys6
	sub	s0, a0, s3
	srai	s6, s0, 31
	li	s5, 10
	sb	s5, 27(sp)
	li	s4, -23
	addi	s1, sp, 26
.LBB0_107:                              # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s6
	li	a3, 0
	call	__udivdi3
	seqz	a2, s6
	mul	a3, a0, s5
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s4, s4, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s6, a1
	beqz	a2, .LBB0_107
# %bb.108:
	addi	a2, s4, 24
	addi	a0, sp, 4
	sub	a1, a0, s4
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	li	s0, 0
	lui	a0, 1
	add	a0, a0, s3
.LBB0_109:                              # =>This Inner Loop Header: Depth=1
	lbu	a1, 0(s3)
	slli	a2, s0, 5
	sub	a2, a2, s0
	addi	s3, s3, 1
	add	s0, a2, a1
	bne	s3, a0, .LBB0_109
# %bb.110:
	li	s5, 0
	li	s4, 10
	sb	s4, 27(sp)
	li	s3, -23
	addi	s1, sp, 26
.LBB0_111:                              # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s5
	li	a3, 0
	call	__udivdi3
	seqz	a2, s5
	mul	a3, a0, s4
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s3, s3, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s5, a1
	beqz	a2, .LBB0_111
# %bb.112:
	addi	a2, s3, 24
	addi	a0, sp, 4
	sub	a1, a0, s3
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	li	s0, 0
	lui	a0, 3
	add	a0, a0, s2
.LBB0_113:                              # =>This Inner Loop Header: Depth=1
	lbu	a1, 0(s2)
	slli	a2, s0, 5
	sub	a2, a2, s0
	addi	s2, s2, 1
	add	s0, a2, a1
	bne	s2, a0, .LBB0_113
# %bb.114:
	li	s4, 0
	li	s3, 10
	sb	s3, 27(sp)
	li	s2, -23
	addi	s1, sp, 26
.LBB0_115:                              # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s4
	li	a3, 0
	call	__udivdi3
	seqz	a2, s4
	mul	a3, a0, s3
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s2, s2, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s4, a1
	beqz	a2, .LBB0_115
# %bb.116:
	addi	a2, s2, 24
	addi	a0, sp, 4
	sub	a1, a0, s2
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	li	a0, 0
	lw	ra, 108(sp)                     # 4-byte Folded Reload
	lw	s0, 104(sp)                     # 4-byte Folded Reload
	lw	s1, 100(sp)                     # 4-byte Folded Reload
	lw	s2, 96(sp)                      # 4-byte Folded Reload
	lw	s3, 92(sp)                      # 4-byte Folded Reload
	lw	s4, 88(sp)                      # 4-byte Folded Reload
	lw	s5, 84(sp)                      # 4-byte Folded Reload
	lw	s6, 80(sp)                      # 4-byte Folded Reload
	lw	s7, 76(sp)                      # 4-byte Folded Reload
	lw	s8, 72(sp)                      # 4-byte Folded Reload
	lw	s9, 68(sp)                      # 4-byte Folded Reload
	lw	s10, 64(sp)                     # 4-byte Folded Reload
	lw	s11, 60(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 112
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        # -- End function
	.p2align	1                               # -- Begin function sys6
	.type	sys6,@function
sys6:                                   # @sys6
# %bb.0:
	mv	a6, a1
	mv	a7, a0
	mv	a1, a2
	mv	a2, a3
	mv	a3, a4
	mv	a4, a5
	li	a5, 0
	mv	a0, a6
	#APP
	ecall
	#NO_APP
	ret
.Lfunc_end1:
	.size	sys6, .Lfunc_end1-sys6
                                        # -- End function
	.type	unused,@object                  # @unused
	.section	.sbss,"aw",@nobits
	.p2align	2, 0x0
unused:
	.word	0
	.size	unused, 4

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
