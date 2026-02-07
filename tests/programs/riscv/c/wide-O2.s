# exit: 0
	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_c2p0"
	.file	"wide.c"
	.section	.rodata.cst32,"aM",@progbits,32
.LCPI0_0:                               # -- Begin function main
	.ascii	"\000\001\034\002\035\016\030\003\036\026\024\017\031\021\004\b\037\033\r\027\025\023\020\007\032\f\022\006\013\005\n\t"
	.text
	.globl	main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -48
	sw	ra, 44(sp)                      # 4-byte Folded Spill
	sw	s0, 40(sp)                      # 4-byte Folded Spill
	sw	s1, 36(sp)                      # 4-byte Folded Spill
	sw	s2, 32(sp)                      # 4-byte Folded Spill
	sw	s3, 28(sp)                      # 4-byte Folded Spill
	sw	s4, 24(sp)                      # 4-byte Folded Spill
	lui	a0, %hi(sa)
	lw	a1, %lo(sa)(a0)
	lw	a0, %lo(sa+4)(a0)
	lui	a2, %hi(sb)
	lw	a3, %lo(sb+4)(a2)
	lw	a4, %lo(sb)(a2)
	li	s3, 256
	li	s2, 435
	mul	a0, a4, a0
	mulhu	a2, a4, a1
	add	a5, a2, a0
	mul	a2, a3, a1
	lui	a3, %hi(h)
	lw	a0, %lo(h+4)(a3)
	lw	s1, %lo(h)(a3)
	add	s0, a5, a2
	mul	a7, a4, a1
	xor	a0, a0, s0
	xor	s1, s1, a7
	mul	a1, s1, s3
	mulhu	a4, s1, s2
	add	a1, a1, a4
	mul	a4, a0, s2
	add	a1, a1, a4
	mul	a4, s1, s2
	sw	a4, %lo(h)(a3)
	sw	a1, %lo(h+4)(a3)
	li	a1, 10
	sb	a1, 23(sp)
	li	t1, -23
	addi	a3, sp, 22
	lui	a0, 838861
	addi	t0, a0, -819
	addi	a6, a0, -820
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	srli	s1, a7, 1
	slli	a2, s0, 31
	or	a2, a2, s1
	srli	a5, s0, 1
	add	a0, a2, a5
	sltu	s1, a0, a2
	add	a0, a0, s1
	mulhu	s1, a0, t0
	srli	a4, s1, 2
	andi	s1, s1, -4
	add	a4, a4, s1
	sub	a0, a0, a4
	sub	a4, a2, a0
	mul	s1, a4, a6
	mulhu	a1, a4, t0
	add	a1, a1, s1
	sltu	a0, a2, a0
	sub	a5, a5, a0
	mul	a0, a5, t0
	seqz	a2, s0
	add	s0, a1, a0
	slli	a0, a4, 1
	sub	a0, a7, a0
	sltiu	a1, a7, 10
	mul	a7, a4, t0
	ori	a0, a0, 48
	sb	a0, 0(a3)
	and	a1, a1, a2
	addi	t1, t1, 1
	addi	a3, a3, -1
	beqz	a1, .LBB0_1
# %bb.2:
	addi	a2, t1, 24
	mv	a0, sp
	sub	a1, a0, t1
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(sa)
	lw	a1, %lo(sa+4)(a0)
	lw	a0, %lo(sa)(a0)
	lui	a3, %hi(sb)
	lw	a2, %lo(sb)(a3)
	lw	a3, %lo(sb+4)(a3)
	call	__divdi3
	lui	a2, %hi(h)
	lw	a3, %lo(h+4)(a2)
	lw	a4, %lo(h)(a2)
	xor	a3, a3, a1
	xor	a4, a4, a0
	mul	a5, a4, s3
	mulhu	s1, a4, s2
	add	a5, a5, s1
	mul	a3, a3, s2
	add	a3, a3, a5
	mul	a4, a4, s2
	sw	a4, %lo(h)(a2)
	sw	a3, %lo(h+4)(a2)
	li	a2, 10
	sb	a2, 23(sp)
	li	t0, -23
	addi	a2, sp, 22
	lui	a5, 838861
	addi	a7, a5, -819
	addi	a6, a5, -820
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	srli	s1, a0, 1
	slli	s0, a1, 31
	or	s0, s0, s1
	srli	a5, a1, 1
	add	s1, s0, a5
	sltu	a4, s1, s0
	add	a4, a4, s1
	mulhu	s1, a4, a7
	srli	a3, s1, 2
	andi	s1, s1, -4
	add	a3, a3, s1
	sub	a4, a4, a3
	sub	a3, s0, a4
	mul	t1, a3, a6
	mulhu	s1, a3, a7
	add	t1, t1, s1
	sltu	a4, s0, a4
	sub	a5, a5, a4
	mul	a4, a5, a7
	seqz	a1, a1
	add	a4, a4, t1
	slli	a5, a3, 1
	sub	a5, a0, a5
	sltiu	a0, a0, 10
	mul	a3, a3, a7
	ori	a5, a5, 48
	sb	a5, 0(a2)
	and	a5, a1, a0
	addi	t0, t0, 1
	addi	a2, a2, -1
	mv	a0, a3
	mv	a1, a4
	beqz	a5, .LBB0_3
# %bb.4:
	addi	a2, t0, 24
	mv	a0, sp
	sub	a1, a0, t0
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(sa)
	lw	a1, %lo(sa+4)(a0)
	lw	a0, %lo(sa)(a0)
	lui	a3, %hi(sb)
	lw	a2, %lo(sb)(a3)
	lw	a3, %lo(sb+4)(a3)
	call	__moddi3
	lui	a2, %hi(h)
	lw	a3, %lo(h+4)(a2)
	lw	a4, %lo(h)(a2)
	xor	a3, a3, a1
	xor	a4, a4, a0
	mul	a5, a4, s3
	mulhu	s1, a4, s2
	add	a5, a5, s1
	mul	a3, a3, s2
	add	a3, a3, a5
	mul	a4, a4, s2
	sw	a4, %lo(h)(a2)
	sw	a3, %lo(h+4)(a2)
	li	a2, 10
	sb	a2, 23(sp)
	li	t0, -23
	addi	a2, sp, 22
	lui	a5, 838861
	addi	a7, a5, -819
	addi	a6, a5, -820
.LBB0_5:                                # =>This Inner Loop Header: Depth=1
	srli	s1, a0, 1
	slli	s0, a1, 31
	or	s0, s0, s1
	srli	a5, a1, 1
	add	s1, s0, a5
	sltu	a4, s1, s0
	add	a4, a4, s1
	mulhu	s1, a4, a7
	srli	a3, s1, 2
	andi	s1, s1, -4
	add	a3, a3, s1
	sub	a4, a4, a3
	sub	a3, s0, a4
	mul	t1, a3, a6
	mulhu	s1, a3, a7
	add	t1, t1, s1
	sltu	a4, s0, a4
	sub	a5, a5, a4
	mul	a4, a5, a7
	seqz	a1, a1
	add	a4, a4, t1
	slli	a5, a3, 1
	sub	a5, a0, a5
	sltiu	a0, a0, 10
	mul	a3, a3, a7
	ori	a5, a5, 48
	sb	a5, 0(a2)
	and	a5, a1, a0
	addi	t0, t0, 1
	addi	a2, a2, -1
	mv	a0, a3
	mv	a1, a4
	beqz	a5, .LBB0_5
# %bb.6:
	addi	a2, t0, 24
	mv	a0, sp
	sub	a1, a0, t0
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(ua)
	lw	a1, %lo(ua+4)(a0)
	lw	a0, %lo(ua)(a0)
	lui	a3, %hi(ub)
	lw	a2, %lo(ub)(a3)
	lw	a3, %lo(ub+4)(a3)
	call	__udivdi3
	lui	a2, %hi(h)
	lw	a3, %lo(h+4)(a2)
	lw	a4, %lo(h)(a2)
	xor	a3, a3, a1
	xor	a4, a4, a0
	mul	a5, a4, s3
	mulhu	s1, a4, s2
	add	a5, a5, s1
	mul	a3, a3, s2
	add	a3, a3, a5
	mul	a4, a4, s2
	sw	a4, %lo(h)(a2)
	sw	a3, %lo(h+4)(a2)
	li	a2, 10
	sb	a2, 23(sp)
	li	t0, -23
	addi	a2, sp, 22
	lui	a5, 838861
	addi	a7, a5, -819
	addi	a6, a5, -820
.LBB0_7:                                # =>This Inner Loop Header: Depth=1
	srli	s1, a0, 1
	slli	s0, a1, 31
	or	s0, s0, s1
	srli	a5, a1, 1
	add	s1, s0, a5
	sltu	a4, s1, s0
	add	a4, a4, s1
	mulhu	s1, a4, a7
	srli	a3, s1, 2
	andi	s1, s1, -4
	add	a3, a3, s1
	sub	a4, a4, a3
	sub	a3, s0, a4
	mul	t1, a3, a6
	mulhu	s1, a3, a7
	add	t1, t1, s1
	sltu	a4, s0, a4
	sub	a5, a5, a4
	mul	a4, a5, a7
	seqz	a1, a1
	add	a4, a4, t1
	slli	a5, a3, 1
	sub	a5, a0, a5
	sltiu	a0, a0, 10
	mul	a3, a3, a7
	ori	a5, a5, 48
	sb	a5, 0(a2)
	and	a5, a1, a0
	addi	t0, t0, 1
	addi	a2, a2, -1
	mv	a0, a3
	mv	a1, a4
	beqz	a5, .LBB0_7
# %bb.8:
	addi	a2, t0, 24
	mv	a0, sp
	sub	a1, a0, t0
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(ua)
	lw	a1, %lo(ua+4)(a0)
	lw	a0, %lo(ua)(a0)
	lui	a3, %hi(ub)
	lw	a2, %lo(ub)(a3)
	lw	a3, %lo(ub+4)(a3)
	call	__umoddi3
	lui	a2, %hi(h)
	lw	a3, %lo(h+4)(a2)
	lw	a4, %lo(h)(a2)
	xor	a3, a3, a1
	xor	a4, a4, a0
	mul	a5, a4, s3
	mulhu	s1, a4, s2
	add	a5, a5, s1
	mul	a3, a3, s2
	add	a3, a3, a5
	mul	a4, a4, s2
	sw	a4, %lo(h)(a2)
	sw	a3, %lo(h+4)(a2)
	li	a2, 10
	sb	a2, 23(sp)
	li	t0, -23
	addi	a2, sp, 22
	lui	a5, 838861
	addi	a7, a5, -819
	addi	a6, a5, -820
.LBB0_9:                                # =>This Inner Loop Header: Depth=1
	srli	s1, a0, 1
	slli	s0, a1, 31
	or	s0, s0, s1
	srli	a5, a1, 1
	add	s1, s0, a5
	sltu	a4, s1, s0
	add	a4, a4, s1
	mulhu	s1, a4, a7
	srli	a3, s1, 2
	andi	s1, s1, -4
	add	a3, a3, s1
	sub	a4, a4, a3
	sub	a3, s0, a4
	mul	t1, a3, a6
	mulhu	s1, a3, a7
	add	t1, t1, s1
	sltu	a4, s0, a4
	sub	a5, a5, a4
	mul	a4, a5, a7
	seqz	a1, a1
	add	a4, a4, t1
	slli	a5, a3, 1
	sub	a5, a0, a5
	sltiu	a0, a0, 10
	mul	a3, a3, a7
	ori	a5, a5, 48
	sb	a5, 0(a2)
	and	a5, a1, a0
	addi	t0, t0, 1
	addi	a2, a2, -1
	mv	a0, a3
	mv	a1, a4
	beqz	a5, .LBB0_9
# %bb.10:
	addi	a2, t0, 24
	mv	a0, sp
	sub	a1, a0, t0
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(ua)
	lw	a1, %lo(ua)(a0)
	lw	a0, %lo(ua+4)(a0)
	lui	a2, %hi(ub)
	lw	a3, %lo(ub+4)(a2)
	lw	a4, %lo(ub)(a2)
	mul	a0, a4, a0
	mulhu	a2, a4, a1
	add	a5, a2, a0
	mul	a2, a3, a1
	lui	a3, %hi(h)
	lw	a0, %lo(h+4)(a3)
	lw	s1, %lo(h)(a3)
	add	s0, a5, a2
	mul	a7, a4, a1
	xor	a0, a0, s0
	xor	s1, s1, a7
	mul	a1, s1, s3
	mulhu	a4, s1, s2
	add	a1, a1, a4
	mul	a4, a0, s2
	add	a1, a1, a4
	mul	a4, s1, s2
	sw	a4, %lo(h)(a3)
	sw	a1, %lo(h+4)(a3)
	li	a1, 10
	sb	a1, 23(sp)
	li	t1, -23
	addi	a3, sp, 22
	lui	a0, 838861
	addi	t0, a0, -819
	addi	a6, a0, -820
.LBB0_11:                               # =>This Inner Loop Header: Depth=1
	srli	s1, a7, 1
	slli	a2, s0, 31
	or	a2, a2, s1
	srli	a5, s0, 1
	add	a0, a2, a5
	sltu	s1, a0, a2
	add	a0, a0, s1
	mulhu	s1, a0, t0
	srli	a4, s1, 2
	andi	s1, s1, -4
	add	a4, a4, s1
	sub	a0, a0, a4
	sub	a4, a2, a0
	mul	s1, a4, a6
	mulhu	a1, a4, t0
	add	a1, a1, s1
	sltu	a0, a2, a0
	sub	a5, a5, a0
	mul	a0, a5, t0
	seqz	a2, s0
	add	s0, a1, a0
	slli	a0, a4, 1
	sub	a0, a7, a0
	sltiu	a1, a7, 10
	mul	a7, a4, t0
	ori	a0, a0, 48
	sb	a0, 0(a3)
	and	a1, a1, a2
	addi	t1, t1, 1
	addi	a3, a3, -1
	beqz	a1, .LBB0_11
# %bb.12:
	addi	a2, t1, 24
	mv	a0, sp
	sub	a1, a0, t1
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(ua)
	lw	a2, %lo(ua+4)(a0)
	lw	a4, %lo(ua)(a0)
	lui	a0, %hi(si)
	lw	a3, %lo(si)(a0)
	andi	a0, a3, 63
	addi	a1, a0, -32
	bltz	a1, .LBB0_14
# %bb.13:
	srl	t0, a2, a0
	j	.LBB0_15
.LBB0_14:
	srl	a4, a4, a3
	slli	a5, a2, 1
	not	a0, a0
	sll	a0, a5, a0
	or	t0, a4, a0
.LBB0_15:
	srl	a2, a2, a3
	lui	a0, %hi(h)
	lw	s1, %lo(h)(a0)
	lw	a3, %lo(h+4)(a0)
	srai	a1, a1, 31
	and	a5, a1, a2
	xor	s1, t0, s1
	xor	a3, a3, a5
	mul	a1, s1, s3
	mulhu	a2, s1, s2
	add	a1, a1, a2
	mul	a2, a3, s2
	add	a1, a1, a2
	mul	a2, s1, s2
	sw	a2, %lo(h)(a0)
	sw	a1, %lo(h+4)(a0)
	li	a1, 10
	sb	a1, 23(sp)
	li	t1, -23
	addi	a2, sp, 22
	lui	a0, 838861
	addi	a7, a0, -819
	addi	a6, a0, -820
.LBB0_16:                               # =>This Inner Loop Header: Depth=1
	srli	a0, t0, 1
	slli	a3, a5, 31
	or	a0, a0, a3
	srli	s1, a5, 1
	add	a3, a0, s1
	sltu	s0, a3, a0
	add	a3, a3, s0
	mulhu	s0, a3, a7
	srli	a4, s0, 2
	andi	s0, s0, -4
	add	a4, a4, s0
	sub	a3, a3, a4
	sub	a4, a0, a3
	mul	s0, a4, a6
	mulhu	a1, a4, a7
	add	a1, a1, s0
	sltu	a0, a0, a3
	sub	s1, s1, a0
	mul	a0, s1, a7
	seqz	a3, a5
	add	a5, a1, a0
	slli	a0, a4, 1
	sub	a0, t0, a0
	sltiu	a1, t0, 10
	mul	t0, a4, a7
	ori	a0, a0, 48
	sb	a0, 0(a2)
	and	a1, a1, a3
	addi	t1, t1, 1
	addi	a2, a2, -1
	beqz	a1, .LBB0_16
# %bb.17:
	addi	a2, t1, 24
	mv	a0, sp
	sub	a1, a0, t1
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(sa)
	lw	a1, %lo(sa)(a0)
	lw	a3, %lo(sa+4)(a0)
	slli	a0, a3, 25
	srli	a1, a1, 7
	lui	a2, %hi(h)
	lw	a4, %lo(h+4)(a2)
	lw	s1, %lo(h)(a2)
	or	a6, a1, a0
	srai	a5, a3, 7
	xor	a4, a4, a5
	xor	a0, s1, a6
	mul	a1, a0, s3
	mulhu	s1, a0, s2
	add	a1, a1, s1
	mul	a4, a4, s2
	add	a1, a1, a4
	mul	a4, a0, s2
	sw	a4, %lo(h)(a2)
	sw	a1, %lo(h+4)(a2)
	li	a1, 10
	sb	a1, 23(sp)
	li	t1, -23
	addi	a2, sp, 22
	lui	a0, 838861
	addi	t0, a0, -819
	addi	a7, a0, -820
.LBB0_18:                               # =>This Inner Loop Header: Depth=1
	srli	a0, a6, 1
	slli	a3, a5, 31
	or	a0, a0, a3
	srli	s0, a5, 1
	add	a3, a0, s0
	sltu	s1, a3, a0
	add	a3, a3, s1
	mulhu	s1, a3, t0
	srli	a4, s1, 2
	andi	s1, s1, -4
	add	a4, a4, s1
	sub	a3, a3, a4
	sub	a4, a0, a3
	mul	s1, a4, a7
	mulhu	a1, a4, t0
	add	a1, a1, s1
	sltu	a0, a0, a3
	sub	s0, s0, a0
	mul	a0, s0, t0
	seqz	a3, a5
	add	a5, a1, a0
	slli	a0, a4, 1
	sub	a0, a6, a0
	sltiu	a1, a6, 10
	mul	a6, a4, t0
	ori	a0, a0, 48
	sb	a0, 0(a2)
	and	a1, a1, a3
	addi	t1, t1, 1
	addi	a2, a2, -1
	beqz	a1, .LBB0_18
# %bb.19:
	addi	a2, t1, 24
	mv	a0, sp
	sub	a1, a0, t1
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(ua)
	lw	a1, %lo(ua+4)(a0)
	lw	a0, %lo(ua)(a0)
	srli	a2, a0, 19
	slli	a1, a1, 13
	lui	a3, %hi(h)
	lw	a4, %lo(h+4)(a3)
	lw	s1, %lo(h)(a3)
	or	a5, a1, a2
	slli	a6, a0, 13
	xor	a4, a4, a5
	xor	a0, s1, a6
	mul	a1, a0, s3
	mulhu	s1, a0, s2
	add	a1, a1, s1
	mul	a4, a4, s2
	add	a1, a1, a4
	mul	a4, a0, s2
	sw	a4, %lo(h)(a3)
	sw	a1, %lo(h+4)(a3)
	li	a1, 10
	sb	a1, 23(sp)
	li	t1, -23
	addi	a3, sp, 22
	lui	a0, 838861
	addi	t0, a0, -819
	addi	a7, a0, -820
.LBB0_20:                               # =>This Inner Loop Header: Depth=1
	srli	a0, a6, 1
	slli	a2, a5, 31
	or	a0, a0, a2
	srli	s0, a5, 1
	add	a2, a0, s0
	sltu	s1, a2, a0
	add	a2, a2, s1
	mulhu	s1, a2, t0
	srli	a4, s1, 2
	andi	s1, s1, -4
	add	a4, a4, s1
	sub	a2, a2, a4
	sub	a4, a0, a2
	mul	s1, a4, a7
	mulhu	a1, a4, t0
	add	a1, a1, s1
	sltu	a0, a0, a2
	sub	s0, s0, a0
	mul	a0, s0, t0
	seqz	a2, a5
	add	a5, a1, a0
	slli	a0, a4, 1
	sub	a0, a6, a0
	sltiu	a1, a6, 10
	mul	a6, a4, t0
	ori	a0, a0, 48
	sb	a0, 0(a3)
	and	a1, a1, a2
	addi	t1, t1, 1
	addi	a3, a3, -1
	beqz	a1, .LBB0_20
# %bb.21:
	addi	a2, t1, 24
	mv	a0, sp
	sub	a1, a0, t1
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(sa)
	lw	a1, %lo(sa+4)(a0)
	lw	a0, %lo(sa)(a0)
	lui	a2, %hi(ui)
	lw	a2, %lo(ui)(a2)
	andi	a3, a2, 31
	srl	a5, a0, a2
	slli	a4, a1, 1
	xori	a3, a3, 31
	sll	a3, a4, a3
	lui	a4, %hi(h)
	lw	s1, %lo(h)(a4)
	lw	a0, %lo(h+4)(a4)
	or	t0, a5, a3
	sra	s0, a1, a2
	xor	s1, t0, s1
	xor	a0, a0, s0
	mul	a1, s1, s3
	mulhu	a2, s1, s2
	add	a1, a1, a2
	mul	a2, a0, s2
	add	a1, a1, a2
	mul	a2, s1, s2
	sw	a2, %lo(h)(a4)
	sw	a1, %lo(h+4)(a4)
	li	a1, 10
	sb	a1, 23(sp)
	li	t1, -23
	addi	a2, sp, 22
	lui	a0, 838861
	addi	a7, a0, -819
	addi	a6, a0, -820
.LBB0_22:                               # =>This Inner Loop Header: Depth=1
	srli	a0, t0, 1
	slli	a3, s0, 31
	or	a0, a0, a3
	srli	s1, s0, 1
	add	a3, a0, s1
	sltu	a4, a3, a0
	add	a3, a3, a4
	mulhu	a4, a3, a7
	srli	a5, a4, 2
	andi	a4, a4, -4
	add	a4, a4, a5
	sub	a3, a3, a4
	sub	a4, a0, a3
	mul	a5, a4, a6
	mulhu	a1, a4, a7
	add	a1, a1, a5
	sltu	a0, a0, a3
	sub	s1, s1, a0
	mul	a0, s1, a7
	seqz	a3, s0
	add	s0, a1, a0
	slli	a0, a4, 1
	sub	a0, t0, a0
	sltiu	a1, t0, 10
	mul	t0, a4, a7
	ori	a0, a0, 48
	sb	a0, 0(a2)
	and	a1, a1, a3
	addi	t1, t1, 1
	addi	a2, a2, -1
	beqz	a1, .LBB0_22
# %bb.23:
	addi	a2, t1, 24
	mv	a0, sp
	sub	a1, a0, t1
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(ui)
	lw	a1, %lo(ui)(a0)
	li	a6, 0
	srli	a2, a1, 3
	srli	a1, a1, 4
	or	a1, a1, a2
	srli	a2, a1, 2
	or	a1, a1, a2
	srli	a2, a1, 4
	or	a1, a1, a2
	srli	a2, a1, 8
	or	a1, a1, a2
	srli	a2, a1, 16
	or	a1, a1, a2
	not	a1, a1
	srli	a2, a1, 1
	lui	a3, 349525
	addi	a3, a3, 1365
	and	a2, a2, a3
	sub	a1, a1, a2
	lui	a2, 209715
	addi	a2, a2, 819
	and	a3, a1, a2
	srli	a1, a1, 2
	and	a1, a1, a2
	add	a1, a1, a3
	srli	a2, a1, 4
	add	a1, a1, a2
	lui	a2, 61681
	addi	a2, a2, -241
	and	a1, a1, a2
	lui	a2, 4112
	addi	a2, a2, 257
	lui	a3, %hi(h)
	lw	a4, %lo(h)(a3)
	mul	a1, a1, a2
	srli	a1, a1, 24
	lw	a2, %lo(h+4)(a3)
	xor	a4, a4, a1
	mul	a5, a4, s3
	mulhu	s1, a4, s2
	add	a5, a5, s1
	mul	a2, a2, s2
	add	a2, a2, a5
	mul	a4, a4, s2
	sw	a4, %lo(h)(a3)
	sw	a2, %lo(h+4)(a3)
	li	a2, 10
	sb	a2, 23(sp)
	li	a3, -23
	addi	a2, sp, 22
	lui	a7, 838861
.LBB0_24:                               # =>This Inner Loop Header: Depth=1
	srli	a5, a1, 1
	slli	a0, a6, 31
	or	a0, a0, a5
	srli	t0, a6, 1
	add	a5, a0, t0
	sltu	s1, a5, a0
	add	a5, a5, s1
	addi	s1, a7, -819
	mulhu	a4, a5, s1
	srli	s0, a4, 2
	andi	a4, a4, -4
	add	a4, a4, s0
	sub	a5, a5, a4
	sub	a4, a0, a5
	addi	s0, a7, -820
	mul	t1, a4, s0
	mulhu	s0, a4, s1
	add	t1, t1, s0
	sltu	a0, a0, a5
	sub	a0, t0, a0
	mul	a0, a0, s1
	seqz	a5, a6
	add	a6, t1, a0
	slli	a0, a4, 1
	sub	a0, a1, a0
	sltiu	a1, a1, 10
	mul	a4, a4, s1
	ori	a0, a0, 48
	sb	a0, 0(a2)
	and	a5, a5, a1
	addi	a3, a3, 1
	addi	a2, a2, -1
	mv	a1, a4
	beqz	a5, .LBB0_24
# %bb.25:
	addi	a2, a3, 24
	mv	a1, sp
	sub	a1, a1, a3
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(ui)
	lw	a0, %lo(ui)(a0)
	slli	a0, a0, 4
	neg	a1, a0
	and	a0, a0, a1
	lui	a1, 30667
	addi	a1, a1, 1329
	mul	a0, a0, a1
	srli	a0, a0, 27
	lui	a1, %hi(.LCPI0_0)
	addi	a1, a1, %lo(.LCPI0_0)
	add	a0, a0, a1
	lbu	t0, 0(a0)
	lui	a1, %hi(h)
	lw	a2, %lo(h)(a1)
	li	a5, 0
	lw	a4, %lo(h+4)(a1)
	xor	a2, a2, t0
	mul	a0, a2, s3
	mulhu	s1, a2, s2
	add	a0, a0, s1
	mul	a4, a4, s2
	add	a4, a4, a0
	mul	a2, a2, s2
	sw	a2, %lo(h)(a1)
	sw	a4, %lo(h+4)(a1)
	li	a1, 10
	sb	a1, 23(sp)
	li	a1, -23
	addi	a2, sp, 22
	lui	a0, 838861
	addi	a7, a0, -819
	addi	a6, a0, -820
.LBB0_26:                               # =>This Inner Loop Header: Depth=1
	srli	a0, t0, 1
	slli	a3, a5, 31
	or	a0, a0, a3
	srli	s1, a5, 1
	add	a3, a0, s1
	sltu	a4, a3, a0
	add	a3, a3, a4
	mulhu	a4, a3, a7
	srli	s0, a4, 2
	andi	a4, a4, -4
	add	a4, a4, s0
	sub	a3, a3, a4
	sub	a4, a0, a3
	mul	t1, a4, a6
	mulhu	s0, a4, a7
	add	t1, t1, s0
	sltu	a0, a0, a3
	sub	s1, s1, a0
	mul	a0, s1, a7
	seqz	a3, a5
	add	a5, t1, a0
	slli	a0, a4, 1
	sub	a0, t0, a0
	sltiu	s1, t0, 10
	mul	t0, a4, a7
	ori	a0, a0, 48
	sb	a0, 0(a2)
	and	a3, a3, s1
	addi	a1, a1, 1
	addi	a2, a2, -1
	beqz	a3, .LBB0_26
# %bb.27:
	addi	a2, a1, 24
	mv	a0, sp
	sub	a1, a0, a1
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(ui)
	lw	a1, %lo(ui)(a0)
	li	a7, 0
	lui	a2, 74565
	addi	a2, a2, 1656
	xor	a1, a1, a2
	srli	a2, a1, 1
	lui	a3, 349525
	addi	a3, a3, 1365
	and	a2, a2, a3
	sub	a1, a1, a2
	lui	a2, 209715
	addi	a2, a2, 819
	and	a3, a1, a2
	srli	a1, a1, 2
	and	a1, a1, a2
	add	a1, a1, a3
	srli	a2, a1, 4
	add	a1, a1, a2
	lui	a2, 61681
	addi	a2, a2, -241
	and	a1, a1, a2
	lui	a2, 4112
	addi	a2, a2, 257
	lui	a3, %hi(h)
	lw	a4, %lo(h)(a3)
	mul	a1, a1, a2
	srli	a1, a1, 24
	lw	a2, %lo(h+4)(a3)
	xor	a4, a4, a1
	mul	a0, a4, s3
	mulhu	s1, a4, s2
	add	a0, a0, s1
	mul	a2, a2, s2
	add	a2, a2, a0
	mul	a4, a4, s2
	sw	a4, %lo(h)(a3)
	sw	a2, %lo(h+4)(a3)
	li	a2, 10
	sb	a2, 23(sp)
	li	a3, -23
	addi	a2, sp, 22
	lui	a0, 838861
	addi	t0, a0, -819
	addi	a6, a0, -820
.LBB0_28:                               # =>This Inner Loop Header: Depth=1
	srli	s1, a1, 1
	slli	a0, a7, 31
	or	a0, a0, s1
	srli	a5, a7, 1
	add	s0, a0, a5
	sltu	s1, s0, a0
	add	s0, s0, s1
	mulhu	s1, s0, t0
	srli	a4, s1, 2
	andi	s1, s1, -4
	add	a4, a4, s1
	sub	s0, s0, a4
	sub	a4, a0, s0
	mul	t1, a4, a6
	mulhu	s1, a4, t0
	add	t1, t1, s1
	sltu	a0, a0, s0
	sub	a5, a5, a0
	mul	a0, a5, t0
	seqz	a5, a7
	add	a7, t1, a0
	slli	a0, a4, 1
	sub	a0, a1, a0
	sltiu	a1, a1, 10
	mul	a4, a4, t0
	ori	a0, a0, 48
	sb	a0, 0(a2)
	and	a5, a5, a1
	addi	a3, a3, 1
	addi	a2, a2, -1
	mv	a1, a4
	beqz	a5, .LBB0_28
# %bb.29:
	addi	a2, a3, 24
	mv	a1, sp
	sub	a1, a1, a3
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(ua)
	lw	s1, %lo(ua)(a0)
	lw	a2, %lo(ua+4)(a0)
	li	a6, 0
	srli	a3, a2, 1
	lui	a4, 349525
	addi	a4, a4, 1365
	and	a3, a3, a4
	sub	a2, a2, a3
	lui	a3, 209715
	addi	a3, a3, 819
	and	a5, a2, a3
	srli	a2, a2, 2
	and	a2, a2, a3
	add	a2, a2, a5
	srli	a5, a2, 4
	add	a2, a2, a5
	lui	a5, 61681
	addi	a5, a5, -241
	and	a2, a2, a5
	srli	a1, s1, 1
	and	a1, a1, a4
	lui	a4, 4112
	addi	a4, a4, 257
	mul	a2, a2, a4
	srli	a2, a2, 24
	sub	s1, s1, a1
	and	a1, s1, a3
	srli	s1, s1, 2
	and	a3, a3, s1
	add	a1, a1, a3
	srli	a3, a1, 4
	add	a1, a1, a3
	and	a1, a1, a5
	mul	a1, a1, a4
	lui	a3, %hi(h)
	lw	a4, %lo(h)(a3)
	srli	a1, a1, 24
	add	a1, a1, a2
	lw	a2, %lo(h+4)(a3)
	xor	a4, a4, a1
	mul	a5, a4, s3
	mulhu	s1, a4, s2
	add	a5, a5, s1
	mul	a2, a2, s2
	add	a2, a2, a5
	mul	a4, a4, s2
	sw	a4, %lo(h)(a3)
	sw	a2, %lo(h+4)(a3)
	li	a2, 10
	sb	a2, 23(sp)
	li	a3, -23
	addi	a2, sp, 22
	lui	a7, 838861
.LBB0_30:                               # =>This Inner Loop Header: Depth=1
	srli	a5, a1, 1
	slli	a0, a6, 31
	or	a0, a0, a5
	srli	t0, a6, 1
	add	a5, a0, t0
	sltu	s1, a5, a0
	add	a5, a5, s1
	addi	s1, a7, -819
	mulhu	a4, a5, s1
	srli	s0, a4, 2
	andi	a4, a4, -4
	add	a4, a4, s0
	sub	a5, a5, a4
	sub	a4, a0, a5
	addi	s0, a7, -820
	mul	t1, a4, s0
	mulhu	s0, a4, s1
	add	t1, t1, s0
	sltu	a0, a0, a5
	sub	a0, t0, a0
	mul	a0, a0, s1
	seqz	a5, a6
	add	a6, t1, a0
	slli	a0, a4, 1
	sub	a0, a1, a0
	sltiu	a1, a1, 10
	mul	a4, a4, s1
	ori	a0, a0, 48
	sb	a0, 0(a2)
	and	a5, a5, a1
	addi	a3, a3, 1
	addi	a2, a2, -1
	mv	a1, a4
	beqz	a5, .LBB0_30
# %bb.31:
	addi	a2, a3, 24
	mv	a1, sp
	sub	a1, a1, a3
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(ub)
	lw	a4, %lo(ub)(a0)
	lw	a5, %lo(ub+4)(a0)
	lui	a0, 349525
	addi	a3, a0, 1365
	lui	a0, 209715
	addi	a2, a0, 819
	lui	a0, 61681
	addi	a0, a0, -241
	lui	a1, 4112
	addi	a1, a1, 257
	bnez	a5, .LBB0_33
# %bb.32:
	srli	a5, a4, 1
	or	a4, a4, a5
	srli	a5, a4, 2
	or	a4, a4, a5
	srli	a5, a4, 4
	or	a4, a4, a5
	srli	a5, a4, 8
	or	a4, a4, a5
	srli	a5, a4, 16
	or	a4, a4, a5
	not	a4, a4
	srli	a5, a4, 1
	and	a3, a3, a5
	sub	a4, a4, a3
	and	a3, a4, a2
	srli	a4, a4, 2
	and	a2, a2, a4
	add	a2, a2, a3
	srli	a3, a2, 4
	add	a2, a2, a3
	and	a0, a0, a2
	mul	a0, a0, a1
	srli	a0, a0, 24
	addi	t0, a0, 32
	j	.LBB0_34
.LBB0_33:
	srli	a4, a5, 1
	or	a4, a4, a5
	srli	a5, a4, 2
	or	a4, a4, a5
	srli	a5, a4, 4
	or	a4, a4, a5
	srli	a5, a4, 8
	or	a4, a4, a5
	srli	a5, a4, 16
	or	a4, a4, a5
	not	a4, a4
	srli	a5, a4, 1
	and	a3, a3, a5
	sub	a4, a4, a3
	and	a3, a4, a2
	srli	a4, a4, 2
	and	a2, a2, a4
	add	a2, a2, a3
	srli	a3, a2, 4
	add	a2, a2, a3
	and	a0, a0, a2
	mul	a0, a0, a1
	srli	t0, a0, 24
.LBB0_34:
	lui	a1, %hi(h)
	lw	a2, %lo(h)(a1)
	li	a5, 0
	lw	a4, %lo(h+4)(a1)
	xor	a2, a2, t0
	mul	a0, a2, s3
	mulhu	s1, a2, s2
	add	a0, a0, s1
	mul	a4, a4, s2
	add	a4, a4, a0
	mul	a2, a2, s2
	sw	a2, %lo(h)(a1)
	sw	a4, %lo(h+4)(a1)
	li	a1, 10
	sb	a1, 23(sp)
	li	a1, -23
	addi	a2, sp, 22
	lui	a0, 838861
	addi	a7, a0, -819
	addi	a6, a0, -820
.LBB0_35:                               # =>This Inner Loop Header: Depth=1
	srli	a0, t0, 1
	slli	a3, a5, 31
	or	a0, a0, a3
	srli	s1, a5, 1
	add	a3, a0, s1
	sltu	a4, a3, a0
	add	a3, a3, a4
	mulhu	a4, a3, a7
	srli	s0, a4, 2
	andi	a4, a4, -4
	add	a4, a4, s0
	sub	a3, a3, a4
	sub	a4, a0, a3
	mul	t1, a4, a6
	mulhu	s0, a4, a7
	add	t1, t1, s0
	sltu	a0, a0, a3
	sub	s1, s1, a0
	mul	a0, s1, a7
	seqz	a3, a5
	add	a5, t1, a0
	slli	a0, a4, 1
	sub	a0, t0, a0
	sltiu	s1, t0, 10
	mul	t0, a4, a7
	ori	a0, a0, 48
	sb	a0, 0(a2)
	and	a3, a3, s1
	addi	a1, a1, 1
	addi	a2, a2, -1
	beqz	a3, .LBB0_35
# %bb.36:
	addi	a2, a1, 24
	mv	a0, sp
	sub	a1, a0, a1
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(ui)
	lw	a1, %lo(ui)(a0)
	li	a7, 0
	srli	a2, a1, 8
	lui	a3, 16
	addi	a3, a3, -256
	and	a2, a2, a3
	srli	a4, a1, 24
	or	a2, a2, a4
	and	a3, a3, a1
	slli	a3, a3, 8
	slli	a1, a1, 24
	lui	a4, %hi(h)
	lw	a0, %lo(h)(a4)
	or	a1, a1, a3
	or	a1, a1, a2
	lw	a2, %lo(h+4)(a4)
	xor	a0, a0, a1
	mul	a3, a0, s3
	mulhu	s1, a0, s2
	add	a3, a3, s1
	mul	a2, a2, s2
	add	a2, a2, a3
	mul	a3, a0, s2
	sw	a3, %lo(h)(a4)
	sw	a2, %lo(h+4)(a4)
	li	a2, 10
	sb	a2, 23(sp)
	li	a3, -23
	addi	a2, sp, 22
	lui	a0, 838861
	addi	t0, a0, -819
	addi	a6, a0, -820
.LBB0_37:                               # =>This Inner Loop Header: Depth=1
	srli	s1, a1, 1
	slli	a0, a7, 31
	or	a0, a0, s1
	srli	a5, a7, 1
	add	s0, a0, a5
	sltu	s1, s0, a0
	add	s0, s0, s1
	mulhu	s1, s0, t0
	srli	a4, s1, 2
	andi	s1, s1, -4
	add	a4, a4, s1
	sub	s0, s0, a4
	sub	a4, a0, s0
	mul	t1, a4, a6
	mulhu	s1, a4, t0
	add	t1, t1, s1
	sltu	a0, a0, s0
	sub	a5, a5, a0
	mul	a0, a5, t0
	seqz	a5, a7
	add	a7, t1, a0
	slli	a0, a4, 1
	sub	a0, a1, a0
	sltiu	a1, a1, 10
	mul	a4, a4, t0
	ori	a0, a0, 48
	sb	a0, 0(a2)
	and	a5, a5, a1
	addi	a3, a3, 1
	addi	a2, a2, -1
	mv	a1, a4
	beqz	a5, .LBB0_37
# %bb.38:
	addi	a2, a3, 24
	mv	a1, sp
	sub	a1, a1, a3
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(ua)
	lw	a1, %lo(ua)(a0)
	lw	a0, %lo(ua+4)(a0)
	srli	a2, a0, 8
	lui	a3, 16
	addi	a3, a3, -256
	and	a2, a2, a3
	srli	a4, a0, 24
	or	a2, a2, a4
	and	a4, a0, a3
	slli	a4, a4, 8
	slli	a0, a0, 24
	or	a0, a0, a4
	or	t0, a0, a2
	srli	a2, a1, 8
	and	a2, a2, a3
	srli	a4, a1, 24
	or	a2, a2, a4
	and	a3, a3, a1
	slli	a3, a3, 8
	slli	a1, a1, 24
	lui	a4, %hi(h)
	lw	a5, %lo(h+4)(a4)
	lw	a0, %lo(h)(a4)
	or	a1, a1, a3
	or	s0, a1, a2
	xor	a5, a5, s0
	xor	a0, a0, t0
	mul	a1, a0, s3
	mulhu	a2, a0, s2
	add	a1, a1, a2
	mul	a2, a5, s2
	add	a1, a1, a2
	mul	a2, a0, s2
	sw	a2, %lo(h)(a4)
	sw	a1, %lo(h+4)(a4)
	li	a1, 10
	sb	a1, 23(sp)
	li	t1, -23
	addi	a2, sp, 22
	lui	a0, 838861
	addi	a7, a0, -819
	addi	a6, a0, -820
.LBB0_39:                               # =>This Inner Loop Header: Depth=1
	srli	a0, t0, 1
	slli	a3, s0, 31
	or	a0, a0, a3
	srli	a5, s0, 1
	add	a3, a0, a5
	sltu	a4, a3, a0
	add	a3, a3, a4
	mulhu	a4, a3, a7
	srli	s1, a4, 2
	andi	a4, a4, -4
	add	a4, a4, s1
	sub	a3, a3, a4
	sub	a4, a0, a3
	mul	s1, a4, a6
	mulhu	a1, a4, a7
	add	a1, a1, s1
	sltu	a0, a0, a3
	sub	a5, a5, a0
	mul	a0, a5, a7
	seqz	a3, s0
	add	s0, a1, a0
	slli	a0, a4, 1
	sub	a0, t0, a0
	sltiu	a1, t0, 10
	mul	t0, a4, a7
	ori	a0, a0, 48
	sb	a0, 0(a2)
	and	a1, a1, a3
	addi	t1, t1, 1
	addi	a2, a2, -1
	beqz	a1, .LBB0_39
# %bb.40:
	addi	a2, t1, 24
	mv	a0, sp
	sub	a1, a0, t1
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a1, %hi(d)
	lw	a0, %lo(d)(a1)
	lw	a1, %lo(d+4)(a1)
	call	__fixdfdi
	lui	a2, %hi(h)
	lw	a3, %lo(h+4)(a2)
	lw	a4, %lo(h)(a2)
	xor	a3, a3, a1
	xor	a4, a4, a0
	mul	a5, a4, s3
	mulhu	s1, a4, s2
	add	a5, a5, s1
	mul	a3, a3, s2
	add	a3, a3, a5
	mul	a4, a4, s2
	sw	a4, %lo(h)(a2)
	sw	a3, %lo(h+4)(a2)
	li	a2, 10
	sb	a2, 23(sp)
	li	t0, -23
	addi	a2, sp, 22
	lui	a5, 838861
	addi	a7, a5, -819
	addi	a6, a5, -820
.LBB0_41:                               # =>This Inner Loop Header: Depth=1
	srli	s1, a0, 1
	slli	s0, a1, 31
	or	s0, s0, s1
	srli	a5, a1, 1
	add	s1, s0, a5
	sltu	a4, s1, s0
	add	a4, a4, s1
	mulhu	s1, a4, a7
	srli	a3, s1, 2
	andi	s1, s1, -4
	add	a3, a3, s1
	sub	a4, a4, a3
	sub	a3, s0, a4
	mul	t1, a3, a6
	mulhu	s1, a3, a7
	add	t1, t1, s1
	sltu	a4, s0, a4
	sub	a5, a5, a4
	mul	a4, a5, a7
	seqz	a1, a1
	add	a4, a4, t1
	slli	a5, a3, 1
	sub	a5, a0, a5
	sltiu	a0, a0, 10
	mul	a3, a3, a7
	ori	a5, a5, 48
	sb	a5, 0(a2)
	and	a5, a1, a0
	addi	t0, t0, 1
	addi	a2, a2, -1
	mv	a0, a3
	mv	a1, a4
	beqz	a5, .LBB0_41
# %bb.42:
	addi	a2, t0, 24
	mv	a0, sp
	sub	a1, a0, t0
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a1, %hi(big)
	lw	a0, %lo(big)(a1)
	lw	a1, %lo(big+4)(a1)
	call	__fixunsdfdi
	lui	a2, %hi(h)
	lw	a3, %lo(h+4)(a2)
	lw	a4, %lo(h)(a2)
	xor	a3, a3, a1
	xor	a4, a4, a0
	mul	a5, a4, s3
	mulhu	s1, a4, s2
	add	a5, a5, s1
	mul	a3, a3, s2
	add	a3, a3, a5
	mul	a4, a4, s2
	sw	a4, %lo(h)(a2)
	sw	a3, %lo(h+4)(a2)
	li	a2, 10
	sb	a2, 23(sp)
	li	t0, -23
	addi	a2, sp, 22
	lui	a5, 838861
	addi	a7, a5, -819
	addi	a6, a5, -820
.LBB0_43:                               # =>This Inner Loop Header: Depth=1
	srli	s1, a0, 1
	slli	s0, a1, 31
	or	s0, s0, s1
	srli	a5, a1, 1
	add	s1, s0, a5
	sltu	a4, s1, s0
	add	a4, a4, s1
	mulhu	s1, a4, a7
	srli	a3, s1, 2
	andi	s1, s1, -4
	add	a3, a3, s1
	sub	a4, a4, a3
	sub	a3, s0, a4
	mul	t1, a3, a6
	mulhu	s1, a3, a7
	add	t1, t1, s1
	sltu	a4, s0, a4
	sub	a5, a5, a4
	mul	a4, a5, a7
	seqz	a1, a1
	add	a4, a4, t1
	slli	a5, a3, 1
	sub	a5, a0, a5
	sltiu	a0, a0, 10
	mul	a3, a3, a7
	ori	a5, a5, 48
	sb	a5, 0(a2)
	and	a5, a1, a0
	addi	t0, t0, 1
	addi	a2, a2, -1
	mv	a0, a3
	mv	a1, a4
	beqz	a5, .LBB0_43
# %bb.44:
	addi	a2, t0, 24
	mv	a0, sp
	sub	a1, a0, t0
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a1, %hi(d)
	lw	a0, %lo(d)(a1)
	lw	a1, %lo(d+4)(a1)
	lui	a2, 524288
	xor	a1, a1, a2
	call	__fixunsdfsi
	lui	a1, %hi(h)
	lw	a2, %lo(h)(a1)
	li	s0, 0
	lw	a4, %lo(h+4)(a1)
	xor	a2, a2, a0
	mul	a5, a2, s3
	mulhu	s1, a2, s2
	add	a5, a5, s1
	mul	a4, a4, s2
	add	a4, a4, a5
	mul	a2, a2, s2
	sw	a2, %lo(h)(a1)
	sw	a4, %lo(h+4)(a1)
	li	a1, 10
	sb	a1, 23(sp)
	li	t1, -23
	addi	a2, sp, 22
	lui	a5, 838861
	addi	a7, a5, -819
	addi	a6, a5, -820
.LBB0_45:                               # =>This Inner Loop Header: Depth=1
	srli	s1, a0, 1
	slli	a3, s0, 31
	or	a3, a3, s1
	srli	a5, s0, 1
	add	s1, a3, a5
	sltu	a4, s1, a3
	add	a4, a4, s1
	mulhu	s1, a4, a7
	srli	t0, s1, 2
	andi	s1, s1, -4
	add	t0, t0, s1
	sub	a4, a4, t0
	sub	s1, a3, a4
	mul	t0, s1, a6
	mulhu	a1, s1, a7
	add	a1, a1, t0
	sltu	a3, a3, a4
	sub	a5, a5, a3
	mul	a3, a5, a7
	seqz	a4, s0
	add	s0, a1, a3
	slli	a1, s1, 1
	sub	a1, a0, a1
	sltiu	a0, a0, 10
	mul	a3, s1, a7
	ori	a1, a1, 48
	sb	a1, 0(a2)
	and	a4, a4, a0
	addi	t1, t1, 1
	addi	a2, a2, -1
	mv	a0, a3
	beqz	a4, .LBB0_45
# %bb.46:
	addi	a2, t1, 24
	mv	a0, sp
	sub	a1, a0, t1
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(f)
	lw	a0, %lo(f)(a0)
	call	__fixsfdi
	lui	a2, %hi(h)
	lw	a3, %lo(h+4)(a2)
	lw	a4, %lo(h)(a2)
	xor	a3, a3, a1
	xor	a4, a4, a0
	mul	a5, a4, s3
	mulhu	s1, a4, s2
	add	a5, a5, s1
	mul	a3, a3, s2
	add	a3, a3, a5
	mul	a4, a4, s2
	sw	a4, %lo(h)(a2)
	sw	a3, %lo(h+4)(a2)
	li	a2, 10
	sb	a2, 23(sp)
	li	t0, -23
	addi	a2, sp, 22
	lui	a5, 838861
	addi	a7, a5, -819
	addi	a6, a5, -820
.LBB0_47:                               # =>This Inner Loop Header: Depth=1
	srli	s1, a0, 1
	slli	s0, a1, 31
	or	s0, s0, s1
	srli	a5, a1, 1
	add	s1, s0, a5
	sltu	a4, s1, s0
	add	a4, a4, s1
	mulhu	s1, a4, a7
	srli	a3, s1, 2
	andi	s1, s1, -4
	add	a3, a3, s1
	sub	a4, a4, a3
	sub	a3, s0, a4
	mul	t1, a3, a6
	mulhu	s1, a3, a7
	add	t1, t1, s1
	sltu	a4, s0, a4
	sub	a5, a5, a4
	mul	a4, a5, a7
	seqz	a1, a1
	add	a4, a4, t1
	slli	a5, a3, 1
	sub	a5, a0, a5
	sltiu	a0, a0, 10
	mul	a3, a3, a7
	ori	a5, a5, 48
	sb	a5, 0(a2)
	and	a5, a1, a0
	addi	t0, t0, 1
	addi	a2, a2, -1
	mv	a0, a3
	mv	a1, a4
	beqz	a5, .LBB0_47
# %bb.48:
	addi	a2, t0, 24
	mv	a0, sp
	sub	a1, a0, t0
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(f)
	lw	a0, %lo(f)(a0)
	call	__fixsfsi
	lui	a1, %hi(h)
	lw	a2, %lo(h+4)(a1)
	lw	a4, %lo(h)(a1)
	srai	a7, a0, 31
	xor	a2, a2, a7
	xor	a4, a4, a0
	mul	a3, a4, s3
	mulhu	s1, a4, s2
	add	a3, a3, s1
	mul	a2, a2, s2
	add	a2, a2, a3
	mul	a4, a4, s2
	sw	a4, %lo(h)(a1)
	sw	a2, %lo(h+4)(a1)
	li	a1, 10
	sb	a1, 23(sp)
	li	t1, -23
	addi	a2, sp, 22
	lui	a3, 838861
	addi	t0, a3, -819
	addi	a6, a3, -820
.LBB0_49:                               # =>This Inner Loop Header: Depth=1
	srli	s1, a0, 1
	slli	a3, a7, 31
	or	a3, a3, s1
	srli	a5, a7, 1
	add	s0, a3, a5
	sltu	s1, s0, a3
	add	s0, s0, s1
	mulhu	s1, s0, t0
	srli	a4, s1, 2
	andi	s1, s1, -4
	add	a4, a4, s1
	sub	s0, s0, a4
	sub	a4, a3, s0
	mul	s1, a4, a6
	mulhu	a1, a4, t0
	add	a1, a1, s1
	sltu	a3, a3, s0
	sub	a5, a5, a3
	mul	a3, a5, t0
	seqz	a5, a7
	add	a7, a1, a3
	slli	a1, a4, 1
	sub	a1, a0, a1
	sltiu	a0, a0, 10
	mul	a3, a4, t0
	ori	a1, a1, 48
	sb	a1, 0(a2)
	and	a5, a5, a0
	addi	t1, t1, 1
	addi	a2, a2, -1
	mv	a0, a3
	beqz	a5, .LBB0_49
# %bb.50:
	addi	a2, t1, 24
	mv	a0, sp
	sub	a1, a0, t1
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a1, %hi(sa)
	lw	a0, %lo(sa)(a1)
	lw	a1, %lo(sa+4)(a1)
	call	__floatdidf
	lui	a3, %hi(ua)
	lw	a2, %lo(ua)(a3)
	lw	a3, %lo(ua+4)(a3)
	mv	s0, a0
	mv	s1, a1
	mv	a0, a2
	mv	a1, a3
	call	__floatundidf
	mv	a2, a0
	mv	a3, a1
	mv	a0, s0
	mv	a1, s1
	call	__adddf3
	lui	a2, 266984
	addi	a3, a2, 1152
	li	a2, 0
	call	__divdf3
	call	__fixdfdi
	lui	a2, %hi(h)
	lw	a3, %lo(h+4)(a2)
	lw	a4, %lo(h)(a2)
	xor	a3, a3, a1
	xor	a4, a4, a0
	mul	a5, a4, s3
	mulhu	s1, a4, s2
	add	a5, a5, s1
	mul	a3, a3, s2
	add	a3, a3, a5
	mul	a4, a4, s2
	sw	a4, %lo(h)(a2)
	sw	a3, %lo(h+4)(a2)
	li	a2, 10
	sb	a2, 23(sp)
	li	t0, -23
	addi	a2, sp, 22
	lui	a5, 838861
	addi	a7, a5, -819
	addi	a6, a5, -820
.LBB0_51:                               # =>This Inner Loop Header: Depth=1
	srli	s1, a0, 1
	slli	s0, a1, 31
	or	s0, s0, s1
	srli	a5, a1, 1
	add	s1, s0, a5
	sltu	a4, s1, s0
	add	a4, a4, s1
	mulhu	s1, a4, a7
	srli	a3, s1, 2
	andi	s1, s1, -4
	add	a3, a3, s1
	sub	a4, a4, a3
	sub	a3, s0, a4
	mul	t1, a3, a6
	mulhu	s1, a3, a7
	add	t1, t1, s1
	sltu	a4, s0, a4
	sub	a5, a5, a4
	mul	a4, a5, a7
	seqz	a1, a1
	add	a4, a4, t1
	slli	a5, a3, 1
	sub	a5, a0, a5
	sltiu	a0, a0, 10
	mul	a3, a3, a7
	ori	a5, a5, 48
	sb	a5, 0(a2)
	and	a5, a1, a0
	addi	t0, t0, 1
	addi	a2, a2, -1
	mv	a0, a3
	mv	a1, a4
	beqz	a5, .LBB0_51
# %bb.52:
	addi	a2, t0, 24
	mv	a0, sp
	sub	a1, a0, t0
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(ui)
	lw	a0, %lo(ui)(a0)
	call	__floatunsisf
	lui	a1, %hi(si)
	lw	a1, %lo(si)(a1)
	mv	s0, a0
	mv	a0, a1
	call	__floatsisf
	mv	a1, a0
	mv	a0, s0
	call	__addsf3
	call	__fixunssfsi
	lui	a1, %hi(h)
	lw	a2, %lo(h)(a1)
	li	s0, 0
	lw	a4, %lo(h+4)(a1)
	xor	a2, a2, a0
	mul	a5, a2, s3
	mulhu	s1, a2, s2
	add	a5, a5, s1
	mul	a4, a4, s2
	add	a4, a4, a5
	mul	a2, a2, s2
	sw	a2, %lo(h)(a1)
	sw	a4, %lo(h+4)(a1)
	li	a1, 10
	sb	a1, 23(sp)
	li	t1, -23
	addi	a2, sp, 22
	lui	a5, 838861
	addi	a7, a5, -819
	addi	a6, a5, -820
.LBB0_53:                               # =>This Inner Loop Header: Depth=1
	srli	s1, a0, 1
	slli	a3, s0, 31
	or	a3, a3, s1
	srli	a5, s0, 1
	add	s1, a3, a5
	sltu	a4, s1, a3
	add	a4, a4, s1
	mulhu	s1, a4, a7
	srli	t0, s1, 2
	andi	s1, s1, -4
	add	t0, t0, s1
	sub	a4, a4, t0
	sub	s1, a3, a4
	mul	t0, s1, a6
	mulhu	a1, s1, a7
	add	a1, a1, t0
	sltu	a3, a3, a4
	sub	a5, a5, a3
	mul	a3, a5, a7
	seqz	a4, s0
	add	s0, a1, a3
	slli	a1, s1, 1
	sub	a1, a0, a1
	sltiu	a0, a0, 10
	mul	a3, s1, a7
	ori	a1, a1, 48
	sb	a1, 0(a2)
	and	a4, a4, a0
	addi	t1, t1, 1
	addi	a2, a2, -1
	mv	a0, a3
	beqz	a4, .LBB0_53
# %bb.54:
	addi	a2, t1, 24
	mv	a0, sp
	sub	a1, a0, t1
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a1, %hi(ua)
	lw	a0, %lo(ua)(a1)
	lw	a1, %lo(ua+4)(a1)
	call	__floatundisf
	call	__fixunssfsi
	lui	a1, %hi(h)
	lw	a2, %lo(h)(a1)
	li	s0, 0
	lw	a4, %lo(h+4)(a1)
	xor	a2, a2, a0
	mul	a5, a2, s3
	mulhu	s1, a2, s2
	add	a5, a5, s1
	mul	a4, a4, s2
	add	a4, a4, a5
	mul	a2, a2, s2
	sw	a2, %lo(h)(a1)
	sw	a4, %lo(h+4)(a1)
	li	a1, 10
	sb	a1, 23(sp)
	li	t1, -23
	addi	a2, sp, 22
	lui	a5, 838861
	addi	a7, a5, -819
	addi	a6, a5, -820
.LBB0_55:                               # =>This Inner Loop Header: Depth=1
	srli	s1, a0, 1
	slli	a3, s0, 31
	or	a3, a3, s1
	srli	a5, s0, 1
	add	s1, a3, a5
	sltu	a4, s1, a3
	add	a4, a4, s1
	mulhu	s1, a4, a7
	srli	t0, s1, 2
	andi	s1, s1, -4
	add	t0, t0, s1
	sub	a4, a4, t0
	sub	s1, a3, a4
	mul	t0, s1, a6
	mulhu	a1, s1, a7
	add	a1, a1, t0
	sltu	a3, a3, a4
	sub	a5, a5, a3
	mul	a3, a5, a7
	seqz	a4, s0
	add	s0, a1, a3
	slli	a1, s1, 1
	sub	a1, a0, a1
	sltiu	a0, a0, 10
	mul	a3, s1, a7
	ori	a1, a1, 48
	sb	a1, 0(a2)
	and	a4, a4, a0
	addi	t1, t1, 1
	addi	a2, a2, -1
	mv	a0, a3
	beqz	a4, .LBB0_55
# %bb.56:
	addi	a2, t1, 24
	mv	a0, sp
	sub	a1, a0, t1
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	s0, %hi(d)
	lw	a1, %lo(d+4)(s0)
	lw	a0, %lo(d)(s0)
	lui	a3, %hi(big)
	lw	a2, %lo(big)(a3)
	lw	a3, %lo(big+4)(a3)
	call	__ltdf2
	lui	s1, %hi(h)
	lw	a1, %lo(h)(s1)
	slti	a0, a0, 0
	lw	a2, %lo(h+4)(s1)
	xor	a1, a1, a0
	mul	a3, a1, s3
	mulhu	a4, a1, s2
	add	a3, a3, a4
	mul	a2, a2, s2
	add	a2, a2, a3
	mul	a1, a1, s2
	sw	a1, %lo(h)(s1)
	sw	a2, %lo(h+4)(s1)
	li	s4, 10
	sb	s4, 23(sp)
	addi	a0, a0, 48
	addi	a1, sp, 22
	sb	a0, 22(sp)
	li	a2, 2
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(f)
	lw	a0, %lo(f)(a0)
	call	__extendsfdf2
	lw	a2, %lo(d)(s0)
	lw	a3, %lo(d+4)(s0)
	mv	a4, a0
	mv	a5, a1
	mv	a0, a2
	mv	a1, a3
	mv	a2, a4
	mv	a3, a5
	call	__ltdf2
	lw	a1, %lo(h)(s1)
	slti	a0, a0, 0
	lw	a2, %lo(h+4)(s1)
	xor	a1, a1, a0
	mul	a3, a1, s3
	mulhu	a4, a1, s2
	add	a3, a3, a4
	mul	a2, a2, s2
	add	a2, a2, a3
	mul	a1, a1, s2
	sw	a1, %lo(h)(s1)
	sw	a2, %lo(h+4)(s1)
	sb	s4, 23(sp)
	addi	a0, a0, 48
	addi	a1, sp, 22
	sb	a0, 22(sp)
	li	a2, 2
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a3, %hi(sa)
	lw	a0, %lo(sa+4)(a3)
	lw	a1, %lo(sa)(a3)
	lui	a2, %hi(si)
	lw	a2, %lo(si)(a2)
	srai	a4, a2, 31
	beq	a0, a4, .LBB0_58
# %bb.57:
	slt	a0, a0, a4
	j	.LBB0_59
.LBB0_58:
	sltu	a0, a1, a2
.LBB0_59:
	lw	a1, %lo(h)(s1)
	lw	a2, %lo(h+4)(s1)
	xor	a1, a1, a0
	mul	a4, a1, s3
	mulhu	a5, a1, s2
	add	a4, a4, a5
	mul	a2, a2, s2
	add	a2, a2, a4
	mul	a1, a1, s2
	sw	a1, %lo(h)(s1)
	sw	a2, %lo(h+4)(s1)
	sb	s4, 23(sp)
	addi	a0, a0, 48
	addi	a1, sp, 22
	sb	a0, 22(sp)
	li	a2, 2
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lui	a1, %hi(ua)
	lw	a0, %lo(ua)(a1)
	lw	a1, %lo(ua+4)(a1)
	lw	a2, %lo(sa)(a3)
	lw	a3, %lo(sa+4)(a3)
	beq	a1, a3, .LBB0_61
# %bb.60:
	sltu	a0, a3, a1
	j	.LBB0_62
.LBB0_61:
	sltu	a0, a2, a0
.LBB0_62:
	lw	a1, %lo(h)(s1)
	lw	a2, %lo(h+4)(s1)
	xor	a1, a1, a0
	mul	a3, a1, s3
	mulhu	a4, a1, s2
	add	a3, a3, a4
	mul	a2, a2, s2
	add	a2, a2, a3
	mul	a1, a1, s2
	sw	a1, %lo(h)(s1)
	sw	a2, %lo(h+4)(s1)
	sb	s4, 23(sp)
	addi	a0, a0, 48
	addi	a1, sp, 22
	sb	a0, 22(sp)
	li	a2, 2
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lw	s0, %lo(h+4)(s1)
	lw	a4, %lo(h)(s1)
	sb	s4, 23(sp)
	li	t0, -23
	lui	a3, 838861
	addi	a7, a3, -819
	addi	a6, a3, -820
.LBB0_63:                               # =>This Inner Loop Header: Depth=1
	srli	s1, a4, 1
	slli	a5, s0, 31
	or	a5, a5, s1
	srli	a3, s0, 1
	add	s1, a5, a3
	sltu	a2, s1, a5
	add	a2, a2, s1
	mulhu	s1, a2, a7
	srli	a0, s1, 2
	andi	s1, s1, -4
	add	a0, a0, s1
	sub	a2, a2, a0
	sub	a0, a5, a2
	mul	t1, a0, a6
	mulhu	s1, a0, a7
	add	t1, t1, s1
	sltu	a2, a5, a2
	sub	a3, a3, a2
	mul	a2, a3, a7
	seqz	a3, s0
	add	s0, t1, a2
	slli	a2, a0, 1
	sub	a2, a4, a2
	sltiu	a4, a4, 10
	mul	a0, a0, a7
	ori	a2, a2, 48
	sb	a2, 0(a1)
	and	a3, a3, a4
	addi	t0, t0, 1
	addi	a1, a1, -1
	mv	a4, a0
	beqz	a3, .LBB0_63
# %bb.64:
	addi	a2, t0, 24
	mv	a0, sp
	sub	a1, a0, t0
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	li	a0, 0
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	lw	s0, 40(sp)                      # 4-byte Folded Reload
	lw	s1, 36(sp)                      # 4-byte Folded Reload
	lw	s2, 32(sp)                      # 4-byte Folded Reload
	lw	s3, 28(sp)                      # 4-byte Folded Reload
	lw	s4, 24(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        # -- End function
	.type	sa,@object                      # @sa
	.section	.sdata,"aw",@progbits
	.p2align	3, 0x0
sa:
	.quad	-1234567890123                  # 0xfffffee08e04fb35
	.size	sa, 8

	.type	sb,@object                      # @sb
	.p2align	3, 0x0
sb:
	.quad	98765                           # 0x181cd
	.size	sb, 8

	.type	ua,@object                      # @ua
	.p2align	3, 0x0
ua:
	.quad	-81985529216486896              # 0xfedcba9876543210
	.size	ua, 8

	.type	ub,@object                      # @ub
	.p2align	3, 0x0
ub:
	.quad	74565                           # 0x12345
	.size	ub, 8

	.type	si,@object                      # @si
	.p2align	2, 0x0
si:
	.word	4294967219                      # 0xffffffb3
	.size	si, 4

	.type	ui,@object                      # @ui
	.p2align	2, 0x0
ui:
	.word	2147483649                      # 0x80000001
	.size	ui, 4

	.type	d,@object                       # @d
	.p2align	3, 0x0
d:
	.quad	0xc22176592e000000              # double -3.75E+10
	.size	d, 8

	.type	big,@object                     # @big
	.p2align	3, 0x0
big:
	.quad	0x43e158e460913d00              # double 1.0E+19
	.size	big, 8

	.type	f,@object                       # @f
	.p2align	2, 0x0
f:
	.word	0x47f12065                      # float 123456.789
	.size	f, 4

	.type	h,@object                       # @h
	.p2align	3, 0x0
h:
	.quad	1469598103934665603             # 0x14650fb0739d0383
	.size	h, 8

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym sa
	.addrsig_sym sb
	.addrsig_sym ua
	.addrsig_sym ub
	.addrsig_sym si
	.addrsig_sym ui
	.addrsig_sym d
	.addrsig_sym big
	.addrsig_sym f
