# exit: 3
	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"raw_calls.c"
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -112
	li	a7, 174
	li	a1, 0
	li	a2, 0
	li	a3, 0
	li	a4, 0
	li	a5, 0
	li	a0, 0
	#APP
	ecall
	#NO_APP
	slti	a0, a0, 0
	xori	a0, a0, 1
	li	a6, 10
	sb	a6, 111(sp)
	addi	a0, a0, 48
	addi	t0, sp, 110
	sb	a0, 110(sp)
	lui	a0, %hi(.L.str)
	addi	a0, a0, %lo(.L.str)
	sw	a0, 64(sp)
	li	a0, 13
	sw	a0, 68(sp)
	lui	a0, %hi(.L.str.36)
	addi	a0, a0, %lo(.L.str.36)
	sw	a0, 72(sp)
	li	a0, 1
	sw	a0, 76(sp)
	sw	t0, 80(sp)
	li	a0, 2
	sw	a0, 84(sp)
	li	a7, 66
	addi	a1, sp, 64
	li	a2, 3
	li	a0, 1
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(big)
	addi	a0, a0, %lo(big)
	li	a7, 160
	li	a1, 0
	li	a2, 0
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	srai	a1, a0, 31
	xor	a2, a0, a1
	sub	a2, a2, a1
	sb	a6, 111(sp)
	li	t2, 22
	lui	a3, 838861
	addi	a3, a3, -819
	addi	a7, sp, 88
	li	t1, 9
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	mv	a4, a2
	mulhu	a2, a2, a3
	srli	a2, a2, 3
	mul	a5, a2, a6
	sub	a5, a4, a5
	ori	a5, a5, 48
	add	a1, a7, t2
	sb	a5, 0(a1)
	addi	t2, t2, -1
	bltu	t1, a4, .LBB0_1
# %bb.2:
	bltz	a0, .LBB0_4
# %bb.3:
	addi	t2, t2, 1
	j	.LBB0_5
.LBB0_4:
	addi	a0, sp, 88
	add	a0, a0, t2
	li	a1, 45
	sb	a1, 0(a0)
.LBB0_5:
	li	a6, 0
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	sw	a0, 64(sp)
	li	a0, 5
	sw	a0, 68(sp)
	lui	a0, %hi(.L.str.36)
	addi	a0, a0, %lo(.L.str.36)
	sw	a0, 72(sp)
	li	a0, 1
	sw	a0, 76(sp)
	addi	a0, sp, 88
	add	a0, a0, t2
	sw	a0, 80(sp)
	li	a0, 24
	sub	a0, a0, t2
	sw	a0, 84(sp)
	li	a7, 66
	addi	a1, sp, 64
	li	a2, 3
	li	a0, 1
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	li	a0, 10
	sb	a0, 111(sp)
	li	a0, 48
	sb	a0, 110(sp)
	lui	a0, %hi(big)
	addi	a0, a0, %lo(big)
	sw	a0, 64(sp)
.LBB0_6:                                # =>This Inner Loop Header: Depth=1
	add	a1, a0, a6
	lbu	a1, 0(a1)
	addi	a6, a6, 1
	bnez	a1, .LBB0_6
# %bb.7:
	addi	a6, a6, -1
	sw	a6, 68(sp)
	lui	a0, %hi(.L.str.36)
	addi	a0, a0, %lo(.L.str.36)
	sw	a0, 72(sp)
	li	a0, 1
	sw	a0, 76(sp)
	sw	t0, 80(sp)
	li	a0, 2
	sw	a0, 84(sp)
	li	a7, 66
	addi	a1, sp, 64
	li	a2, 3
	li	a0, 1
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	li	a7, 59
	addi	a0, sp, 56
	li	a1, 0
	li	a2, 0
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	srai	a1, a0, 31
	xor	a3, a0, a1
	sub	a5, a3, a1
	li	a6, 10
	sb	a6, 111(sp)
	li	a4, 22
	lui	a2, 838861
	addi	t2, a2, -819
	addi	a7, sp, 88
	li	t1, 9
.LBB0_8:                                # =>This Inner Loop Header: Depth=1
	mv	a3, a5
	mulhu	a5, a5, t2
	srli	a5, a5, 3
	mul	a2, a5, a6
	sub	a2, a3, a2
	ori	a2, a2, 48
	add	a1, a7, a4
	sb	a2, 0(a1)
	addi	a4, a4, -1
	bltu	t1, a3, .LBB0_8
# %bb.9:
	bltz	a0, .LBB0_11
# %bb.10:
	addi	a4, a4, 1
	j	.LBB0_12
.LBB0_11:
	addi	a0, sp, 88
	add	a0, a0, a4
	li	a1, 45
	sb	a1, 0(a0)
.LBB0_12:
	lui	a0, %hi(.L.str.2)
	addi	a0, a0, %lo(.L.str.2)
	sw	a0, 64(sp)
	li	t2, 4
	sw	t2, 68(sp)
	lui	a0, %hi(.L.str.36)
	addi	t3, a0, %lo(.L.str.36)
	sw	t3, 72(sp)
	li	t4, 1
	sw	t4, 76(sp)
	addi	t1, sp, 88
	add	a0, t1, a4
	sw	a0, 80(sp)
	li	a0, 24
	sub	a0, a0, a4
	sw	a0, 84(sp)
	li	a7, 66
	addi	a1, sp, 64
	li	a2, 3
	li	a0, 1
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	li	a7, 220
	li	a0, 17
	li	a1, 0
	li	a2, 0
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	mv	a6, a0
	bnez	a0, .LBB0_19
# %bb.13:
	lui	a0, %hi(.L__const.main.w)
	lw	a1, %lo(.L__const.main.w)(a0)
	addi	a0, a0, %lo(.L__const.main.w)
	lw	a2, 12(a0)
	lw	a3, 8(a0)
	sw	a1, 40(sp)
	lw	a1, 4(a0)
	sw	a2, 52(sp)
	sw	a3, 48(sp)
	lw	a0, 60(sp)
	sw	a1, 44(sp)
	li	a7, 66
	addi	a1, sp, 40
	li	a2, 2
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	srai	a1, a0, 31
	xor	a3, a0, a1
	sub	a3, a3, a1
	li	a7, 10
	sb	a7, 111(sp)
	li	t6, 22
	lui	a4, 838861
	addi	a4, a4, -819
	li	t5, 9
.LBB0_14:                               # =>This Inner Loop Header: Depth=1
	mv	a2, a3
	mulhu	a3, a3, a4
	srli	a3, a3, 3
	mul	a5, a3, a7
	sub	a5, a2, a5
	ori	a5, a5, 48
	add	a1, t1, t6
	sb	a5, 0(a1)
	addi	t6, t6, -1
	bltu	t5, a2, .LBB0_14
# %bb.15:
	bltz	a0, .LBB0_17
# %bb.16:
	addi	t6, t6, 1
	j	.LBB0_18
.LBB0_17:
	addi	a0, sp, 88
	add	a0, a0, t6
	li	a1, 45
	sb	a1, 0(a0)
.LBB0_18:
	lui	a0, %hi(.L.str.5)
	addi	a0, a0, %lo(.L.str.5)
	sw	a0, 64(sp)
	li	a0, 12
	sw	a0, 68(sp)
	lui	a0, %hi(.L.str.36)
	addi	a0, a0, %lo(.L.str.36)
	sw	a0, 72(sp)
	li	a0, 1
	sw	a0, 76(sp)
	addi	a0, sp, 88
	add	a0, a0, t6
	sw	a0, 80(sp)
	li	a0, 24
	sub	a0, a0, t6
	sw	a0, 84(sp)
	li	a7, 66
	addi	a1, sp, 64
	li	a2, 3
	li	a0, 1
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	li	a7, 94
	li	a0, 7
	li	a1, 0
	li	a2, 0
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
.LBB0_19:
	sw	zero, 36(sp)
	li	a7, 260
	addi	a1, sp, 36
	li	a2, 0
	li	a3, 0
	li	a4, 0
	li	a5, 0
	mv	a0, a6
	#APP
	ecall
	#NO_APP
	xor	a0, a0, a6
	seqz	a0, a0
	li	a6, 10
	sb	a6, 111(sp)
	addi	a0, a0, 48
	sb	a0, 110(sp)
	lui	a0, %hi(.L.str.6)
	addi	a0, a0, %lo(.L.str.6)
	sw	a0, 64(sp)
	sw	t2, 68(sp)
	sw	t3, 72(sp)
	sw	t4, 76(sp)
	sw	t0, 80(sp)
	li	a0, 2
	sw	a0, 84(sp)
	li	a7, 66
	addi	a1, sp, 64
	li	a2, 3
	li	a0, 1
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	lw	a7, 36(sp)
	srai	a0, a7, 31
	xor	a2, a7, a0
	sub	a2, a2, a0
	sb	a6, 111(sp)
	li	a4, 22
	lui	a3, 838861
	addi	a3, a3, -819
	li	t2, 9
.LBB0_20:                               # =>This Inner Loop Header: Depth=1
	mv	a5, a2
	mulhu	a2, a2, a3
	srli	a2, a2, 3
	mul	a1, a2, a6
	sub	a1, a5, a1
	ori	a1, a1, 48
	add	a0, t1, a4
	sb	a1, 0(a0)
	addi	a4, a4, -1
	bltu	t2, a5, .LBB0_20
# %bb.21:
	bltz	a7, .LBB0_23
# %bb.22:
	addi	a4, a4, 1
	j	.LBB0_24
.LBB0_23:
	addi	a0, sp, 88
	add	a0, a0, a4
	li	a1, 45
	sb	a1, 0(a0)
.LBB0_24:
	lui	a0, %hi(.L.str.7)
	addi	a0, a0, %lo(.L.str.7)
	sw	a0, 64(sp)
	li	a0, 6
	sw	a0, 68(sp)
	lui	a0, %hi(.L.str.36)
	addi	a0, a0, %lo(.L.str.36)
	sw	a0, 72(sp)
	li	a0, 1
	sw	a0, 76(sp)
	addi	a6, sp, 88
	add	a0, a6, a4
	sw	a0, 80(sp)
	li	a0, 24
	sub	a0, a0, a4
	sw	a0, 84(sp)
	li	t1, 3
	li	a7, 66
	addi	a1, sp, 64
	li	a2, 3
	li	a0, 1
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	sw	zero, 32(sp)
	sh	zero, 28(sp)
	sw	zero, 24(sp)
	sw	zero, 20(sp)
	addi	a0, sp, 32
	sw	a0, 40(sp)
	sw	t1, 44(sp)
	addi	a1, sp, 20
	lw	a0, 60(sp)
	sw	a1, 48(sp)
	li	t1, 9
	sw	t1, 52(sp)
	li	a7, 57
	li	a1, 0
	li	a2, 0
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	lw	a0, 56(sp)
	li	a7, 65
	addi	a1, sp, 40
	li	a2, 2
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	srai	a1, a0, 31
	xor	a3, a0, a1
	sub	a3, a3, a1
	li	a7, 10
	sb	a7, 111(sp)
	li	t2, 22
	lui	a4, 838861
	addi	a4, a4, -819
.LBB0_25:                               # =>This Inner Loop Header: Depth=1
	mv	a5, a3
	mulhu	a3, a3, a4
	srli	a3, a3, 3
	mul	a2, a3, a7
	sub	a2, a5, a2
	ori	a2, a2, 48
	add	a1, a6, t2
	sb	a2, 0(a1)
	addi	t2, t2, -1
	bltu	t1, a5, .LBB0_25
# %bb.26:
	bltz	a0, .LBB0_28
# %bb.27:
	addi	t2, t2, 1
	j	.LBB0_29
.LBB0_28:
	addi	a0, sp, 88
	add	a0, a0, t2
	li	a1, 45
	sb	a1, 0(a0)
.LBB0_29:
	li	a6, 0
	lui	a0, %hi(.L.str.8)
	addi	a0, a0, %lo(.L.str.8)
	sw	a0, 64(sp)
	li	a0, 5
	sw	a0, 68(sp)
	lui	a0, %hi(.L.str.36)
	addi	a0, a0, %lo(.L.str.36)
	sw	a0, 72(sp)
	li	a0, 1
	sw	a0, 76(sp)
	addi	a0, sp, 88
	add	a0, a0, t2
	sw	a0, 80(sp)
	li	a0, 24
	sub	a0, a0, t2
	sw	a0, 84(sp)
	li	a7, 66
	addi	a1, sp, 64
	li	a2, 3
	li	a0, 1
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	li	a0, 10
	sb	a0, 111(sp)
	li	a0, 49
	sb	a0, 110(sp)
	addi	a0, sp, 32
	sw	a0, 64(sp)
.LBB0_30:                               # =>This Inner Loop Header: Depth=1
	add	a1, a0, a6
	lbu	a1, 0(a1)
	addi	a6, a6, 1
	bnez	a1, .LBB0_30
# %bb.31:
	li	t1, 0
	addi	a6, a6, -1
	sw	a6, 68(sp)
	lui	a0, %hi(.L.str.36)
	addi	a0, a0, %lo(.L.str.36)
	sw	a0, 72(sp)
	li	a0, 1
	sw	a0, 76(sp)
	sw	t0, 80(sp)
	li	a0, 2
	sw	a0, 84(sp)
	li	a7, 66
	addi	a1, sp, 64
	li	a2, 3
	li	a0, 1
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	li	a0, 10
	sb	a0, 111(sp)
	li	a0, 50
	sb	a0, 110(sp)
	addi	a0, sp, 20
	sw	a0, 64(sp)
.LBB0_32:                               # =>This Inner Loop Header: Depth=1
	add	a1, a0, t1
	lbu	a1, 0(a1)
	addi	t1, t1, 1
	bnez	a1, .LBB0_32
# %bb.33:
	addi	t1, t1, -1
	sw	t1, 68(sp)
	lui	a0, %hi(.L.str.36)
	addi	a0, a0, %lo(.L.str.36)
	sw	a0, 72(sp)
	li	a0, 1
	sw	a0, 76(sp)
	sw	t0, 80(sp)
	li	a0, 2
	sw	a0, 84(sp)
	li	a7, 66
	addi	a1, sp, 64
	li	a2, 3
	li	a0, 1
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	lw	a0, 56(sp)
	li	a7, 65
	addi	a1, sp, 40
	li	a2, 2
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	srai	a1, a0, 31
	xor	a3, a0, a1
	sub	a5, a3, a1
	li	a6, 10
	sb	a6, 111(sp)
	li	a4, 22
	lui	a2, 838861
	addi	t2, a2, -819
	addi	a7, sp, 88
	li	t1, 9
.LBB0_34:                               # =>This Inner Loop Header: Depth=1
	mv	a3, a5
	mulhu	a5, a5, t2
	srli	a5, a5, 3
	mul	a2, a5, a6
	sub	a2, a3, a2
	ori	a2, a2, 48
	add	a1, a7, a4
	sb	a2, 0(a1)
	addi	a4, a4, -1
	bltu	t1, a3, .LBB0_34
# %bb.35:
	bltz	a0, .LBB0_37
# %bb.36:
	addi	a4, a4, 1
	j	.LBB0_38
.LBB0_37:
	addi	a0, sp, 88
	add	a0, a0, a4
	li	a1, 45
	sb	a1, 0(a0)
.LBB0_38:
	lui	a0, %hi(.L.str.9)
	addi	a0, a0, %lo(.L.str.9)
	sw	a0, 64(sp)
	li	a0, 3
	sw	a0, 68(sp)
	lui	a0, %hi(.L.str.36)
	addi	t1, a0, %lo(.L.str.36)
	sw	t1, 72(sp)
	li	t2, 1
	sw	t2, 76(sp)
	addi	a6, sp, 88
	add	a0, a6, a4
	sw	a0, 80(sp)
	li	a0, 24
	sub	a0, a0, a4
	sw	a0, 84(sp)
	li	a7, 66
	addi	a1, sp, 64
	li	a2, 3
	li	a0, 1
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	li	a7, 220
	li	a0, 17
	li	a1, 0
	li	a2, 0
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	bnez	a0, .LBB0_40
# %bb.39:
	li	a7, 172
	li	a1, 0
	li	a2, 0
	li	a3, 0
	li	a4, 0
	li	a5, 0
	mv	t3, a0
	#APP
	ecall
	#NO_APP
	li	a7, 129
	li	a1, 15
	li	a2, 0
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	li	a0, 10
	sb	a0, 111(sp)
	li	a0, 48
	sb	a0, 110(sp)
	lui	a0, %hi(.L.str.10)
	addi	a0, a0, %lo(.L.str.10)
	sw	a0, 64(sp)
	li	a0, 8
	sw	a0, 68(sp)
	sw	t1, 72(sp)
	sw	t2, 76(sp)
	sw	t0, 80(sp)
	li	a0, 2
	sw	a0, 84(sp)
	li	a7, 66
	addi	a1, sp, 64
	li	a2, 3
	li	a0, 1
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	mv	a0, t3
.LBB0_40:
	li	a7, 260
	addi	a1, sp, 36
	li	a2, 0
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	lw	a7, 36(sp)
	srai	a0, a7, 31
	xor	a3, a7, a0
	sub	a3, a3, a0
	li	t1, 10
	sb	t1, 111(sp)
	li	a5, 22
	lui	a4, 838861
	addi	a4, a4, -819
	li	t2, 9
.LBB0_41:                               # =>This Inner Loop Header: Depth=1
	mv	a1, a3
	mulhu	a3, a3, a4
	srli	a3, a3, 3
	mul	a2, a3, t1
	sub	a2, a1, a2
	ori	a2, a2, 48
	add	a0, a6, a5
	sb	a2, 0(a0)
	addi	a5, a5, -1
	bltu	t2, a1, .LBB0_41
# %bb.42:
	bltz	a7, .LBB0_44
# %bb.43:
	addi	a5, a5, 1
	j	.LBB0_45
.LBB0_44:
	addi	a0, sp, 88
	add	a0, a0, a5
	li	a1, 45
	sb	a1, 0(a0)
.LBB0_45:
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
	sw	a0, 64(sp)
	li	a6, 9
	sw	a6, 68(sp)
	lui	a0, %hi(.L.str.36)
	addi	a0, a0, %lo(.L.str.36)
	sw	a0, 72(sp)
	li	a0, 1
	sw	a0, 76(sp)
	addi	t1, sp, 88
	add	a0, t1, a5
	sw	a0, 80(sp)
	li	a0, 24
	sub	a0, a0, a5
	sw	a0, 84(sp)
	li	a7, 66
	addi	a1, sp, 64
	li	a2, 3
	li	a0, 1
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	sw	zero, 100(sp)
	sw	zero, 96(sp)
	lui	a0, %hi(on)
	addi	a0, a0, %lo(on)
	sw	a0, 88(sp)
	li	a0, 4
	sw	a0, 92(sp)
	li	t2, 10
	li	a7, 134
	addi	a1, sp, 88
	li	a3, 8
	li	a0, 10
	li	a2, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	srai	a1, a0, 31
	xor	a2, a0, a1
	sub	a2, a2, a1
	sb	t2, 111(sp)
	li	a7, 22
	lui	a3, 838861
	addi	a3, a3, -819
.LBB0_46:                               # =>This Inner Loop Header: Depth=1
	mv	a4, a2
	mulhu	a2, a2, a3
	srli	a2, a2, 3
	mul	a5, a2, t2
	sub	a5, a4, a5
	ori	a5, a5, 48
	add	a1, t1, a7
	sb	a5, 0(a1)
	addi	a7, a7, -1
	bltu	a6, a4, .LBB0_46
# %bb.47:
	bltz	a0, .LBB0_49
# %bb.48:
	addi	a7, a7, 1
	j	.LBB0_50
.LBB0_49:
	addi	a0, sp, 88
	add	a0, a0, a7
	li	a1, 45
	sb	a1, 0(a0)
.LBB0_50:
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	sw	a0, 64(sp)
	li	a6, 9
	sw	a6, 68(sp)
	lui	a0, %hi(.L.str.36)
	addi	a0, a0, %lo(.L.str.36)
	sw	a0, 72(sp)
	li	a0, 1
	sw	a0, 76(sp)
	addi	t1, sp, 88
	add	a0, t1, a7
	sw	a0, 80(sp)
	li	a0, 24
	sub	a0, a0, a7
	sw	a0, 84(sp)
	li	a7, 66
	addi	a1, sp, 64
	li	a2, 3
	li	a0, 1
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	li	a7, 172
	li	a1, 0
	li	a2, 0
	li	a3, 0
	li	a4, 0
	li	a5, 0
	li	a0, 0
	#APP
	ecall
	#NO_APP
	li	a7, 129
	li	a1, 10
	li	a2, 0
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(hits)
	lw	a7, %lo(hits)(a0)
	li	t2, 10
	srai	a0, a7, 31
	xor	a3, a7, a0
	sub	a3, a3, a0
	sb	t2, 111(sp)
	li	a2, 22
	lui	a4, 838861
	addi	a4, a4, -819
.LBB0_51:                               # =>This Inner Loop Header: Depth=1
	mv	a5, a3
	mulhu	a3, a3, a4
	srli	a3, a3, 3
	mul	a1, a3, t2
	sub	a1, a5, a1
	ori	a1, a1, 48
	add	a0, t1, a2
	sb	a1, 0(a0)
	addi	a2, a2, -1
	bltu	a6, a5, .LBB0_51
# %bb.52:
	bltz	a7, .LBB0_54
# %bb.53:
	addi	a2, a2, 1
	j	.LBB0_55
.LBB0_54:
	addi	a0, sp, 88
	add	a0, a0, a2
	li	a1, 45
	sb	a1, 0(a0)
.LBB0_55:
	lui	a0, %hi(.L.str.13)
	addi	a0, a0, %lo(.L.str.13)
	sw	a0, 64(sp)
	li	a0, 4
	sw	a0, 68(sp)
	lui	a0, %hi(.L.str.36)
	addi	a0, a0, %lo(.L.str.36)
	sw	a0, 72(sp)
	li	a0, 1
	sw	a0, 76(sp)
	addi	a6, sp, 88
	add	a0, a6, a2
	sw	a0, 80(sp)
	li	a0, 24
	sub	a0, a0, a2
	sw	a0, 84(sp)
	li	a7, 66
	addi	a1, sp, 64
	li	a2, 3
	li	a0, 1
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(last)
	lw	a7, %lo(last)(a0)
	srai	a0, a7, 31
	xor	a3, a7, a0
	sub	a3, a3, a0
	li	t1, 10
	sb	t1, 111(sp)
	li	a5, 22
	lui	a4, 838861
	addi	a4, a4, -819
	li	t2, 9
.LBB0_56:                               # =>This Inner Loop Header: Depth=1
	mv	a1, a3
	mulhu	a3, a3, a4
	srli	a3, a3, 3
	mul	a2, a3, t1
	sub	a2, a1, a2
	ori	a2, a2, 48
	add	a0, a6, a5
	sb	a2, 0(a0)
	addi	a5, a5, -1
	bltu	t2, a1, .LBB0_56
# %bb.57:
	bltz	a7, .LBB0_59
# %bb.58:
	addi	a5, a5, 1
	j	.LBB0_60
.LBB0_59:
	addi	a0, sp, 88
	add	a0, a0, a5
	li	a1, 45
	sb	a1, 0(a0)
.LBB0_60:
	lui	a0, %hi(.L.str.14)
	addi	a0, a0, %lo(.L.str.14)
	sw	a0, 64(sp)
	li	a0, 4
	sw	a0, 68(sp)
	lui	a0, %hi(.L.str.36)
	addi	a0, a0, %lo(.L.str.36)
	sw	a0, 72(sp)
	li	a0, 1
	sw	a0, 76(sp)
	addi	a6, sp, 88
	add	a0, a6, a5
	sw	a0, 80(sp)
	li	a0, 24
	sub	a0, a0, a5
	sw	a0, 84(sp)
	li	a7, 66
	addi	a1, sp, 64
	li	a2, 3
	li	a0, 1
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	sw	zero, 12(sp)
	li	a0, 512
	sw	a0, 8(sp)
	li	t1, 9
	sw	t1, 4(sp)
	sw	t1, 0(sp)
	li	a7, 135
	addi	a1, sp, 8
	mv	a2, sp
	li	a3, 8
	li	a4, 0
	li	a5, 0
	li	a0, 0
	#APP
	ecall
	#NO_APP
	srai	a1, a0, 31
	xor	a3, a0, a1
	sub	a3, a3, a1
	li	a7, 10
	sb	a7, 111(sp)
	li	t2, 22
	lui	a4, 838861
	addi	a4, a4, -819
.LBB0_61:                               # =>This Inner Loop Header: Depth=1
	mv	a5, a3
	mulhu	a3, a3, a4
	srli	a3, a3, 3
	mul	a2, a3, a7
	sub	a2, a5, a2
	ori	a2, a2, 48
	add	a1, a6, t2
	sb	a2, 0(a1)
	addi	t2, t2, -1
	bltu	t1, a5, .LBB0_61
# %bb.62:
	bltz	a0, .LBB0_64
# %bb.63:
	addi	t2, t2, 1
	j	.LBB0_65
.LBB0_64:
	addi	a0, sp, 88
	add	a0, a0, t2
	li	a1, 45
	sb	a1, 0(a0)
.LBB0_65:
	lui	a0, %hi(.L.str.15)
	addi	a0, a0, %lo(.L.str.15)
	sw	a0, 64(sp)
	li	a0, 4
	sw	a0, 68(sp)
	lui	a0, %hi(.L.str.36)
	addi	a0, a0, %lo(.L.str.36)
	sw	a0, 72(sp)
	li	a0, 1
	sw	a0, 76(sp)
	addi	a6, sp, 88
	add	a0, a6, t2
	sw	a0, 80(sp)
	li	a0, 24
	sub	a0, a0, t2
	sw	a0, 84(sp)
	li	a7, 66
	addi	a1, sp, 64
	li	a2, 3
	li	a0, 1
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	lw	a7, 0(sp)
	srai	a0, a7, 31
	xor	a3, a7, a0
	sub	a3, a3, a0
	li	t1, 10
	sb	t1, 111(sp)
	li	a5, 22
	lui	a4, 838861
	addi	a4, a4, -819
	li	t2, 9
.LBB0_66:                               # =>This Inner Loop Header: Depth=1
	mv	a1, a3
	mulhu	a3, a3, a4
	srli	a3, a3, 3
	mul	a2, a3, t1
	sub	a2, a1, a2
	ori	a2, a2, 48
	add	a0, a6, a5
	sb	a2, 0(a0)
	addi	a5, a5, -1
	bltu	t2, a1, .LBB0_66
# %bb.67:
	bltz	a7, .LBB0_69
# %bb.68:
	addi	a5, a5, 1
	j	.LBB0_70
.LBB0_69:
	addi	a0, sp, 88
	add	a0, a0, a5
	li	a1, 45
	sb	a1, 0(a0)
.LBB0_70:
	lui	a0, %hi(.L.str.16)
	addi	a0, a0, %lo(.L.str.16)
	sw	a0, 64(sp)
	li	a0, 3
	sw	a0, 68(sp)
	lui	a0, %hi(.L.str.36)
	addi	a0, a0, %lo(.L.str.36)
	sw	a0, 72(sp)
	li	a0, 1
	sw	a0, 76(sp)
	addi	a6, sp, 88
	add	a0, a6, a5
	sw	a0, 80(sp)
	li	a0, 24
	sub	a0, a0, a5
	sw	a0, 84(sp)
	li	a7, 66
	addi	a1, sp, 64
	li	a2, 3
	li	a0, 1
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	li	a7, 172
	li	a1, 0
	li	a2, 0
	li	a3, 0
	li	a4, 0
	li	a5, 0
	li	a0, 0
	#APP
	ecall
	#NO_APP
	li	a7, 129
	li	a1, 10
	li	a2, 0
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(hits)
	lw	a7, %lo(hits)(a0)
	li	t1, 10
	srai	a0, a7, 31
	xor	a3, a7, a0
	sub	a3, a3, a0
	sb	t1, 111(sp)
	li	a5, 22
	lui	a4, 838861
	addi	a4, a4, -819
	li	t2, 9
.LBB0_71:                               # =>This Inner Loop Header: Depth=1
	mv	a1, a3
	mulhu	a3, a3, a4
	srli	a3, a3, 3
	mul	a2, a3, t1
	sub	a2, a1, a2
	ori	a2, a2, 48
	add	a0, a6, a5
	sb	a2, 0(a0)
	addi	a5, a5, -1
	bltu	t2, a1, .LBB0_71
# %bb.72:
	bltz	a7, .LBB0_74
# %bb.73:
	addi	a5, a5, 1
	j	.LBB0_75
.LBB0_74:
	addi	a0, sp, 88
	add	a0, a0, a5
	li	a1, 45
	sb	a1, 0(a0)
.LBB0_75:
	lui	a0, %hi(.L.str.17)
	addi	a0, a0, %lo(.L.str.17)
	sw	a0, 64(sp)
	li	a0, 4
	sw	a0, 68(sp)
	lui	a0, %hi(.L.str.36)
	addi	a0, a0, %lo(.L.str.36)
	sw	a0, 72(sp)
	li	a0, 1
	sw	a0, 76(sp)
	addi	a6, sp, 88
	add	a0, a6, a5
	sw	a0, 80(sp)
	li	a0, 24
	sub	a0, a0, a5
	sw	a0, 84(sp)
	li	a7, 66
	addi	a1, sp, 64
	li	a2, 3
	li	a0, 1
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	li	a7, 135
	addi	a1, sp, 8
	mv	a2, sp
	li	a3, 8
	li	a0, 1
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	lw	a7, 0(sp)
	srai	a0, a7, 31
	xor	a3, a7, a0
	sub	a3, a3, a0
	li	t1, 10
	sb	t1, 111(sp)
	li	a5, 22
	lui	a4, 838861
	addi	a4, a4, -819
	li	t2, 9
.LBB0_76:                               # =>This Inner Loop Header: Depth=1
	mv	a1, a3
	mulhu	a3, a3, a4
	srli	a3, a3, 3
	mul	a2, a3, t1
	sub	a2, a1, a2
	ori	a2, a2, 48
	add	a0, a6, a5
	sb	a2, 0(a0)
	addi	a5, a5, -1
	bltu	t2, a1, .LBB0_76
# %bb.77:
	bltz	a7, .LBB0_79
# %bb.78:
	addi	a5, a5, 1
	j	.LBB0_80
.LBB0_79:
	addi	a0, sp, 88
	add	a0, a0, a5
	li	a1, 45
	sb	a1, 0(a0)
.LBB0_80:
	lui	a0, %hi(.L.str.16)
	addi	a0, a0, %lo(.L.str.16)
	sw	a0, 64(sp)
	li	a0, 3
	sw	a0, 68(sp)
	lui	a0, %hi(.L.str.36)
	addi	a0, a0, %lo(.L.str.36)
	sw	a0, 72(sp)
	li	a0, 1
	sw	a0, 76(sp)
	addi	a6, sp, 88
	add	a0, a6, a5
	sw	a0, 80(sp)
	li	a0, 24
	sub	a0, a0, a5
	sw	a0, 84(sp)
	li	a7, 66
	addi	a1, sp, 64
	li	a2, 3
	li	a0, 1
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(hits)
	lw	a7, %lo(hits)(a0)
	srai	a0, a7, 31
	xor	a3, a7, a0
	sub	a3, a3, a0
	li	t1, 10
	sb	t1, 111(sp)
	li	a5, 22
	lui	a4, 838861
	addi	a4, a4, -819
	li	t2, 9
.LBB0_81:                               # =>This Inner Loop Header: Depth=1
	mv	a1, a3
	mulhu	a3, a3, a4
	srli	a3, a3, 3
	mul	a2, a3, t1
	sub	a2, a1, a2
	ori	a2, a2, 48
	add	a0, a6, a5
	sb	a2, 0(a0)
	addi	a5, a5, -1
	bltu	t2, a1, .LBB0_81
# %bb.82:
	bltz	a7, .LBB0_84
# %bb.83:
	addi	a5, a5, 1
	j	.LBB0_85
.LBB0_84:
	addi	a0, sp, 88
	add	a0, a0, a5
	li	a1, 45
	sb	a1, 0(a0)
.LBB0_85:
	lui	a0, %hi(.L.str.18)
	addi	a0, a0, %lo(.L.str.18)
	sw	a0, 64(sp)
	li	a0, 4
	sw	a0, 68(sp)
	lui	a0, %hi(.L.str.36)
	addi	a0, a0, %lo(.L.str.36)
	sw	a0, 72(sp)
	li	t1, 1
	sw	t1, 76(sp)
	addi	a6, sp, 88
	add	a0, a6, a5
	sw	a0, 80(sp)
	li	a0, 24
	sub	a0, a0, a5
	sw	a0, 84(sp)
	li	a7, 66
	addi	a1, sp, 64
	li	a2, 3
	li	a0, 1
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	sw	zero, 100(sp)
	sw	zero, 96(sp)
	sw	t1, 88(sp)
	sw	zero, 92(sp)
	li	a7, 134
	addi	a1, sp, 88
	li	a3, 8
	li	a0, 12
	li	a2, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	srai	a1, a0, 31
	xor	a3, a0, a1
	sub	a3, a3, a1
	li	a7, 10
	sb	a7, 111(sp)
	li	t2, 22
	lui	a4, 838861
	addi	a4, a4, -819
	li	t1, 9
.LBB0_86:                               # =>This Inner Loop Header: Depth=1
	mv	a2, a3
	mulhu	a3, a3, a4
	srli	a3, a3, 3
	mul	a5, a3, a7
	sub	a5, a2, a5
	ori	a5, a5, 48
	add	a1, a6, t2
	sb	a5, 0(a1)
	addi	t2, t2, -1
	bltu	t1, a2, .LBB0_86
# %bb.87:
	bltz	a0, .LBB0_89
# %bb.88:
	addi	t2, t2, 1
	j	.LBB0_90
.LBB0_89:
	addi	a0, sp, 88
	add	a0, a0, t2
	li	a1, 45
	sb	a1, 0(a0)
.LBB0_90:
	lui	a0, %hi(.L.str.19)
	addi	a0, a0, %lo(.L.str.19)
	sw	a0, 64(sp)
	li	a0, 6
	sw	a0, 68(sp)
	lui	a0, %hi(.L.str.36)
	addi	a0, a0, %lo(.L.str.36)
	sw	a0, 72(sp)
	li	a0, 1
	sw	a0, 76(sp)
	addi	a6, sp, 88
	add	a0, a6, t2
	sw	a0, 80(sp)
	li	a0, 24
	sub	a0, a0, t2
	sw	a0, 84(sp)
	li	a7, 66
	addi	a1, sp, 64
	li	a2, 3
	li	a0, 1
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	li	a7, 172
	li	a1, 0
	li	a2, 0
	li	a3, 0
	li	a4, 0
	li	a5, 0
	li	a0, 0
	#APP
	ecall
	#NO_APP
	li	a7, 129
	li	a1, 12
	li	a2, 0
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	sw	zero, 100(sp)
	sw	zero, 96(sp)
	lui	a0, %hi(on)
	addi	a0, a0, %lo(on)
	sw	a0, 88(sp)
	sw	zero, 92(sp)
	li	t1, 9
	li	a7, 134
	addi	a1, sp, 88
	li	a3, 8
	li	a0, 9
	li	a2, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	srai	a1, a0, 31
	xor	a3, a0, a1
	sub	a3, a3, a1
	li	a7, 10
	sb	a7, 111(sp)
	li	t2, 22
	lui	a4, 838861
	addi	a4, a4, -819
.LBB0_91:                               # =>This Inner Loop Header: Depth=1
	mv	a5, a3
	mulhu	a3, a3, a4
	srli	a3, a3, 3
	mul	a2, a3, a7
	sub	a2, a5, a2
	ori	a2, a2, 48
	add	a1, a6, t2
	sb	a2, 0(a1)
	addi	t2, t2, -1
	bltu	t1, a5, .LBB0_91
# %bb.92:
	bltz	a0, .LBB0_94
# %bb.93:
	addi	t2, t2, 1
	j	.LBB0_95
.LBB0_94:
	addi	a0, sp, 88
	add	a0, a0, t2
	li	a1, 45
	sb	a1, 0(a0)
.LBB0_95:
	lui	a0, %hi(.L.str.20)
	addi	a0, a0, %lo(.L.str.20)
	sw	a0, 64(sp)
	li	a0, 3
	sw	a0, 68(sp)
	lui	a0, %hi(.L.str.36)
	addi	a0, a0, %lo(.L.str.36)
	sw	a0, 72(sp)
	li	a0, 1
	sw	a0, 76(sp)
	addi	a6, sp, 88
	add	a0, a6, t2
	sw	a0, 80(sp)
	li	a0, 24
	sub	a0, a0, t2
	sw	a0, 84(sp)
	li	a7, 66
	addi	a1, sp, 64
	li	a2, 3
	li	a0, 1
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	li	a7, 172
	li	a1, 0
	li	a2, 0
	li	a3, 0
	li	a4, 0
	li	a5, 0
	li	a0, 0
	#APP
	ecall
	#NO_APP
	li	a7, 129
	li	a1, 99
	li	a2, 0
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	srai	a1, a0, 31
	xor	a3, a0, a1
	sub	a3, a3, a1
	li	a7, 10
	sb	a7, 111(sp)
	li	t2, 22
	lui	a4, 838861
	addi	a4, a4, -819
	li	t1, 9
.LBB0_96:                               # =>This Inner Loop Header: Depth=1
	mv	a2, a3
	mulhu	a3, a3, a4
	srli	a3, a3, 3
	mul	a5, a3, a7
	sub	a5, a2, a5
	ori	a5, a5, 48
	add	a1, a6, t2
	sb	a5, 0(a1)
	addi	t2, t2, -1
	bltu	t1, a2, .LBB0_96
# %bb.97:
	bltz	a0, .LBB0_99
# %bb.98:
	addi	t2, t2, 1
	j	.LBB0_100
.LBB0_99:
	addi	a0, sp, 88
	add	a0, a0, t2
	li	a1, 45
	sb	a1, 0(a0)
.LBB0_100:
	lui	a0, %hi(.L.str.21)
	addi	a0, a0, %lo(.L.str.21)
	sw	a0, 64(sp)
	li	a0, 6
	sw	a0, 68(sp)
	lui	a0, %hi(.L.str.36)
	addi	a0, a0, %lo(.L.str.36)
	sw	a0, 72(sp)
	li	a0, 1
	sw	a0, 76(sp)
	addi	a6, sp, 88
	add	a0, a6, t2
	sw	a0, 80(sp)
	li	a0, 24
	sub	a0, a0, t2
	sw	a0, 84(sp)
	li	a7, 66
	addi	a1, sp, 64
	li	a2, 3
	li	a0, 1
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	lui	a0, 24414
	addi	a0, a0, 255
	li	a7, 129
	li	a1, 0
	li	a2, 0
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	srai	a1, a0, 31
	xor	a3, a0, a1
	sub	a3, a3, a1
	li	a7, 10
	sb	a7, 111(sp)
	li	t4, 22
	lui	a4, 838861
	addi	a4, a4, -819
	li	t1, 9
.LBB0_101:                              # =>This Inner Loop Header: Depth=1
	mv	a2, a3
	mulhu	a3, a3, a4
	srli	a3, a3, 3
	mul	a5, a3, a7
	sub	a5, a2, a5
	ori	a5, a5, 48
	add	a1, a6, t4
	sb	a5, 0(a1)
	addi	t4, t4, -1
	bltu	t1, a2, .LBB0_101
# %bb.102:
	bltz	a0, .LBB0_104
# %bb.103:
	addi	t4, t4, 1
	j	.LBB0_105
.LBB0_104:
	addi	a0, sp, 88
	add	a0, a0, t4
	li	a1, 45
	sb	a1, 0(a0)
.LBB0_105:
	lui	a0, %hi(.L.str.22)
	addi	a0, a0, %lo(.L.str.22)
	sw	a0, 64(sp)
	li	t3, 4
	sw	t3, 68(sp)
	lui	a0, %hi(.L.str.36)
	addi	t1, a0, %lo(.L.str.36)
	sw	t1, 72(sp)
	li	t2, 1
	sw	t2, 76(sp)
	addi	a6, sp, 88
	add	a0, a6, t4
	sw	a0, 80(sp)
	li	a0, 24
	sub	a0, a0, t4
	sw	a0, 84(sp)
	li	a7, 66
	addi	a1, sp, 64
	li	a2, 3
	li	a0, 1
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	li	a7, 220
	li	a0, 17
	li	a1, 0
	li	a2, 0
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	bnez	a0, .LBB0_107
# %bb.106:
	lui	a1, 4
	sw	a1, 8(sp)
	li	t5, 8
	li	a7, 135
	addi	a1, sp, 8
	li	a3, 8
	li	a2, 0
	li	a4, 0
	li	a5, 0
	mv	t4, a0
	#APP
	ecall
	#NO_APP
	li	a7, 172
	li	a1, 0
	li	a2, 0
	li	a3, 0
	li	a4, 0
	li	a5, 0
	li	a0, 0
	#APP
	ecall
	#NO_APP
	li	a7, 129
	li	a1, 15
	li	a2, 0
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	li	t6, 10
	sb	t6, 111(sp)
	li	a0, 49
	sb	a0, 110(sp)
	lui	a0, %hi(.L.str.23)
	addi	a0, a0, %lo(.L.str.23)
	sw	a0, 64(sp)
	sw	t3, 68(sp)
	sw	t1, 72(sp)
	sw	t2, 76(sp)
	sw	t0, 80(sp)
	li	t3, 2
	sw	t3, 84(sp)
	li	a7, 66
	addi	a1, sp, 64
	li	a2, 3
	li	a0, 1
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	li	a7, 135
	addi	a1, sp, 8
	li	a3, 8
	li	a0, 1
	li	a2, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	sb	t6, 111(sp)
	li	a0, 48
	sb	a0, 110(sp)
	lui	a0, %hi(.L.str.10)
	addi	a0, a0, %lo(.L.str.10)
	sw	a0, 64(sp)
	sw	t5, 68(sp)
	sw	t1, 72(sp)
	sw	t2, 76(sp)
	sw	t0, 80(sp)
	sw	t3, 84(sp)
	li	a7, 66
	addi	a1, sp, 64
	li	a2, 3
	li	a0, 1
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	mv	a0, t4
.LBB0_107:
	li	a7, 260
	addi	a1, sp, 36
	li	a2, 0
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	lw	a7, 36(sp)
	srai	a0, a7, 31
	xor	a3, a7, a0
	sub	a3, a3, a0
	li	t1, 10
	sb	t1, 111(sp)
	li	a5, 22
	lui	a4, 838861
	addi	a4, a4, -819
	li	t2, 9
.LBB0_108:                              # =>This Inner Loop Header: Depth=1
	mv	a1, a3
	mulhu	a3, a3, a4
	srli	a3, a3, 3
	mul	a2, a3, t1
	sub	a2, a1, a2
	ori	a2, a2, 48
	add	a0, a6, a5
	sb	a2, 0(a0)
	addi	a5, a5, -1
	bltu	t2, a1, .LBB0_108
# %bb.109:
	bltz	a7, .LBB0_111
# %bb.110:
	addi	a5, a5, 1
	j	.LBB0_112
.LBB0_111:
	addi	a0, sp, 88
	add	a0, a0, a5
	li	a1, 45
	sb	a1, 0(a0)
.LBB0_112:
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
	sw	a0, 64(sp)
	li	t1, 9
	sw	t1, 68(sp)
	lui	a0, %hi(.L.str.36)
	addi	t4, a0, %lo(.L.str.36)
	sw	t4, 72(sp)
	li	t5, 1
	sw	t5, 76(sp)
	addi	t2, sp, 88
	add	a0, t2, a5
	sw	a0, 80(sp)
	li	a0, 24
	sub	a0, a0, a5
	sw	a0, 84(sp)
	li	a7, 66
	addi	a1, sp, 64
	li	a2, 3
	li	a0, 1
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(.L.str.24)
	addi	a1, a0, %lo(.L.str.24)
	li	a7, 56
	li	a2, 578
	li	a3, 384
	li	a0, -100
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	mv	a6, a0
	slti	a0, a0, 3
	xori	a0, a0, 1
	li	t3, 10
	sb	t3, 111(sp)
	addi	a0, a0, 48
	sb	a0, 110(sp)
	lui	a0, %hi(.L.str.25)
	addi	a0, a0, %lo(.L.str.25)
	sw	a0, 64(sp)
	li	a0, 4
	sw	a0, 68(sp)
	sw	t4, 72(sp)
	sw	t5, 76(sp)
	sw	t0, 80(sp)
	li	a0, 2
	sw	a0, 84(sp)
	li	a7, 66
	addi	a1, sp, 64
	li	a2, 3
	li	a0, 1
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(.L.str.27)
	addi	a1, a0, %lo(.L.str.27)
	li	a7, 68
	li	a2, 8
	li	a3, 4
	li	a4, 0
	li	a5, 0
	mv	a0, a6
	#APP
	ecall
	#NO_APP
	srai	a1, a0, 31
	xor	a2, a0, a1
	sub	a2, a2, a1
	sb	t3, 111(sp)
	li	a7, 22
	lui	a3, 838861
	addi	a3, a3, -819
.LBB0_113:                              # =>This Inner Loop Header: Depth=1
	mv	a4, a2
	mulhu	a2, a2, a3
	srli	a2, a2, 3
	mul	a5, a2, t3
	sub	a5, a4, a5
	ori	a5, a5, 48
	add	a1, t2, a7
	sb	a5, 0(a1)
	addi	a7, a7, -1
	bltu	t1, a4, .LBB0_113
# %bb.114:
	bltz	a0, .LBB0_116
# %bb.115:
	addi	a7, a7, 1
	j	.LBB0_117
.LBB0_116:
	addi	a0, sp, 88
	add	a0, a0, a7
	li	a1, 45
	sb	a1, 0(a0)
.LBB0_117:
	lui	a0, %hi(.L.str.26)
	addi	a0, a0, %lo(.L.str.26)
	sw	a0, 64(sp)
	li	a0, 6
	sw	a0, 68(sp)
	lui	a0, %hi(.L.str.36)
	addi	a0, a0, %lo(.L.str.36)
	sw	a0, 72(sp)
	li	a0, 1
	sw	a0, 76(sp)
	addi	t1, sp, 88
	add	a0, t1, a7
	sw	a0, 80(sp)
	li	a0, 24
	sub	a0, a0, a7
	sw	a0, 84(sp)
	li	a7, 66
	addi	a1, sp, 64
	li	a2, 3
	li	a0, 1
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	li	a7, 67
	addi	a1, sp, 20
	li	a2, 4
	li	a3, 6
	li	a4, 0
	li	a5, 0
	mv	a0, a6
	#APP
	ecall
	#NO_APP
	srai	a1, a0, 31
	xor	a3, a0, a1
	sub	a3, a3, a1
	li	a7, 10
	sb	a7, 111(sp)
	li	t3, 22
	lui	a4, 838861
	addi	a4, a4, -819
	li	t2, 9
.LBB0_118:                              # =>This Inner Loop Header: Depth=1
	mv	a2, a3
	mulhu	a3, a3, a4
	srli	a3, a3, 3
	mul	a5, a3, a7
	sub	a5, a2, a5
	ori	a5, a5, 48
	add	a1, t1, t3
	sb	a5, 0(a1)
	addi	t3, t3, -1
	bltu	t2, a2, .LBB0_118
# %bb.119:
	bltz	a0, .LBB0_121
# %bb.120:
	addi	t3, t3, 1
	j	.LBB0_122
.LBB0_121:
	addi	a0, sp, 88
	add	a0, a0, t3
	li	a1, 45
	sb	a1, 0(a0)
.LBB0_122:
	li	t1, 0
	lui	a0, %hi(.L.str.28)
	addi	a0, a0, %lo(.L.str.28)
	sw	a0, 64(sp)
	li	a0, 5
	sw	a0, 68(sp)
	lui	a0, %hi(.L.str.36)
	addi	a0, a0, %lo(.L.str.36)
	sw	a0, 72(sp)
	li	a0, 1
	sw	a0, 76(sp)
	addi	a0, sp, 88
	add	a0, a0, t3
	sw	a0, 80(sp)
	li	a0, 24
	sub	a0, a0, t3
	sw	a0, 84(sp)
	li	a7, 66
	addi	a1, sp, 64
	li	a2, 3
	li	a0, 1
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	sb	zero, 24(sp)
	sb	zero, 22(sp)
	li	a0, 10
	sb	a0, 111(sp)
	li	a0, 48
	sb	a0, 110(sp)
	addi	a0, sp, 20
	sw	a0, 64(sp)
.LBB0_123:                              # =>This Inner Loop Header: Depth=1
	add	a1, a0, t1
	lbu	a1, 0(a1)
	addi	t1, t1, 1
	bnez	a1, .LBB0_123
# %bb.124:
	addi	t1, t1, -1
	sw	t1, 68(sp)
	lui	a0, %hi(.L.str.36)
	addi	a0, a0, %lo(.L.str.36)
	sw	a0, 72(sp)
	li	a0, 1
	sw	a0, 76(sp)
	sw	t0, 80(sp)
	li	a0, 2
	sw	a0, 84(sp)
	li	a7, 66
	addi	a1, sp, 64
	li	a2, 3
	li	a0, 1
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(big)
	addi	a2, a0, %lo(big)
	lui	a0, 5
	addi	a1, a0, 1025
	li	a7, 29
	li	a3, 0
	li	a4, 0
	li	a5, 0
	mv	a0, a6
	#APP
	ecall
	#NO_APP
	srai	a1, a0, 31
	xor	a3, a0, a1
	sub	a5, a3, a1
	li	a7, 10
	sb	a7, 111(sp)
	li	a4, 22
	lui	a2, 838861
	addi	t2, a2, -819
	addi	t0, sp, 88
	li	t1, 9
.LBB0_125:                              # =>This Inner Loop Header: Depth=1
	mv	a3, a5
	mulhu	a5, a5, t2
	srli	a5, a5, 3
	mul	a2, a5, a7
	sub	a2, a3, a2
	ori	a2, a2, 48
	add	a1, t0, a4
	sb	a2, 0(a1)
	addi	a4, a4, -1
	bltu	t1, a3, .LBB0_125
# %bb.126:
	bltz	a0, .LBB0_128
# %bb.127:
	addi	a4, a4, 1
	j	.LBB0_129
.LBB0_128:
	addi	a0, sp, 88
	add	a0, a0, a4
	li	a1, 45
	sb	a1, 0(a0)
.LBB0_129:
	lui	a0, %hi(.L.str.29)
	addi	a0, a0, %lo(.L.str.29)
	sw	a0, 64(sp)
	li	a0, 5
	sw	a0, 68(sp)
	lui	a0, %hi(.L.str.36)
	addi	a0, a0, %lo(.L.str.36)
	sw	a0, 72(sp)
	li	a0, 1
	sw	a0, 76(sp)
	addi	t0, sp, 88
	add	a0, t0, a4
	sw	a0, 80(sp)
	li	a0, 24
	sub	a0, a0, a4
	sw	a0, 84(sp)
	li	a7, 66
	addi	a1, sp, 64
	li	a2, 3
	li	a0, 1
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(big)
	addi	a2, a0, %lo(big)
	lui	a0, 5
	addi	a1, a0, 1025
	li	a7, 29
	li	a0, 77
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	srai	a1, a0, 31
	xor	a3, a0, a1
	sub	a3, a3, a1
	li	a7, 10
	sb	a7, 111(sp)
	li	t2, 22
	lui	a4, 838861
	addi	a4, a4, -819
	li	t1, 9
.LBB0_130:                              # =>This Inner Loop Header: Depth=1
	mv	a2, a3
	mulhu	a3, a3, a4
	srli	a3, a3, 3
	mul	a5, a3, a7
	sub	a5, a2, a5
	ori	a5, a5, 48
	add	a1, t0, t2
	sb	a5, 0(a1)
	addi	t2, t2, -1
	bltu	t1, a2, .LBB0_130
# %bb.131:
	bltz	a0, .LBB0_133
# %bb.132:
	addi	t2, t2, 1
	j	.LBB0_134
.LBB0_133:
	addi	a0, sp, 88
	add	a0, a0, t2
	li	a1, 45
	sb	a1, 0(a0)
.LBB0_134:
	lui	a0, %hi(.L.str.29)
	addi	a0, a0, %lo(.L.str.29)
	sw	a0, 64(sp)
	li	a0, 5
	sw	a0, 68(sp)
	lui	a0, %hi(.L.str.36)
	addi	a0, a0, %lo(.L.str.36)
	sw	a0, 72(sp)
	li	a0, 1
	sw	a0, 76(sp)
	addi	t0, sp, 88
	add	a0, t0, t2
	sw	a0, 80(sp)
	li	a0, 24
	sub	a0, a0, t2
	sw	a0, 84(sp)
	li	a7, 66
	addi	a1, sp, 64
	li	a2, 3
	li	a0, 1
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	li	a7, 32
	li	a1, 2
	li	a2, 0
	li	a3, 0
	li	a4, 0
	li	a5, 0
	mv	a0, a6
	#APP
	ecall
	#NO_APP
	srai	a1, a0, 31
	xor	a3, a0, a1
	sub	a3, a3, a1
	li	a6, 10
	sb	a6, 111(sp)
	li	t1, 22
	lui	a4, 838861
	addi	a4, a4, -819
	li	a7, 9
.LBB0_135:                              # =>This Inner Loop Header: Depth=1
	mv	a2, a3
	mulhu	a3, a3, a4
	srli	a3, a3, 3
	mul	a5, a3, a6
	sub	a5, a2, a5
	ori	a5, a5, 48
	add	a1, t0, t1
	sb	a5, 0(a1)
	addi	t1, t1, -1
	bltu	a7, a2, .LBB0_135
# %bb.136:
	bltz	a0, .LBB0_138
# %bb.137:
	addi	t1, t1, 1
	j	.LBB0_139
.LBB0_138:
	addi	a0, sp, 88
	add	a0, a0, t1
	li	a1, 45
	sb	a1, 0(a0)
.LBB0_139:
	lui	a0, %hi(.L.str.30)
	addi	a0, a0, %lo(.L.str.30)
	sw	a0, 64(sp)
	li	a0, 4
	sw	a0, 68(sp)
	lui	a0, %hi(.L.str.36)
	addi	a0, a0, %lo(.L.str.36)
	sw	a0, 72(sp)
	li	a0, 1
	sw	a0, 76(sp)
	addi	a6, sp, 88
	add	a0, a6, t1
	sw	a0, 80(sp)
	li	a0, 24
	sub	a0, a0, t1
	sw	a0, 84(sp)
	li	a7, 66
	addi	a1, sp, 64
	li	a2, 3
	li	a0, 1
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(big)
	addi	a0, a0, %lo(big)
	li	a7, 99
	li	a1, 12
	li	a2, 0
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	srai	a1, a0, 31
	xor	a3, a0, a1
	sub	a3, a3, a1
	li	a7, 10
	sb	a7, 111(sp)
	li	t1, 22
	lui	a4, 838861
	addi	a4, a4, -819
	li	t0, 9
.LBB0_140:                              # =>This Inner Loop Header: Depth=1
	mv	a2, a3
	mulhu	a3, a3, a4
	srli	a3, a3, 3
	mul	a5, a3, a7
	sub	a5, a2, a5
	ori	a5, a5, 48
	add	a1, a6, t1
	sb	a5, 0(a1)
	addi	t1, t1, -1
	bltu	t0, a2, .LBB0_140
# %bb.141:
	bltz	a0, .LBB0_143
# %bb.142:
	addi	t1, t1, 1
	j	.LBB0_144
.LBB0_143:
	addi	a0, sp, 88
	add	a0, a0, t1
	li	a1, 45
	sb	a1, 0(a0)
.LBB0_144:
	lui	a0, %hi(.L.str.31)
	addi	a0, a0, %lo(.L.str.31)
	sw	a0, 64(sp)
	li	a0, 6
	sw	a0, 68(sp)
	lui	a0, %hi(.L.str.36)
	addi	a0, a0, %lo(.L.str.36)
	sw	a0, 72(sp)
	li	a0, 1
	sw	a0, 76(sp)
	addi	a6, sp, 88
	add	a0, a6, t1
	sw	a0, 80(sp)
	li	a0, 24
	sub	a0, a0, t1
	sw	a0, 84(sp)
	li	a7, 66
	addi	a1, sp, 64
	li	a2, 3
	li	a0, 1
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(.L.str.24)
	addi	a1, a0, %lo(.L.str.24)
	li	a7, 35
	li	a0, -100
	li	a2, 0
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(big)
	addi	a0, a0, %lo(big)
	li	a7, 179
	li	a1, 0
	li	a2, 0
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	srai	a1, a0, 31
	xor	a3, a0, a1
	sub	a3, a3, a1
	li	a7, 10
	sb	a7, 111(sp)
	li	t1, 22
	lui	a4, 838861
	addi	a4, a4, -819
	li	t0, 9
.LBB0_145:                              # =>This Inner Loop Header: Depth=1
	mv	a2, a3
	mulhu	a3, a3, a4
	srli	a3, a3, 3
	mul	a5, a3, a7
	sub	a5, a2, a5
	ori	a5, a5, 48
	add	a1, a6, t1
	sb	a5, 0(a1)
	addi	t1, t1, -1
	bltu	t0, a2, .LBB0_145
# %bb.146:
	bltz	a0, .LBB0_148
# %bb.147:
	addi	t1, t1, 1
	j	.LBB0_149
.LBB0_148:
	addi	a0, sp, 88
	add	a0, a0, t1
	li	a1, 45
	sb	a1, 0(a0)
.LBB0_149:
	lui	a0, %hi(.L.str.32)
	addi	a0, a0, %lo(.L.str.32)
	sw	a0, 64(sp)
	li	a0, 7
	sw	a0, 68(sp)
	lui	a0, %hi(.L.str.36)
	addi	a0, a0, %lo(.L.str.36)
	sw	a0, 72(sp)
	li	a0, 1
	sw	a0, 76(sp)
	addi	a6, sp, 88
	add	a0, a6, t1
	sw	a0, 80(sp)
	li	a0, 24
	sub	a0, a0, t1
	sw	a0, 84(sp)
	li	a7, 66
	addi	a1, sp, 64
	li	a2, 3
	li	a0, 1
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(big)
	addi	a1, a0, %lo(big)
	li	a7, 165
	li	a2, 0
	li	a3, 0
	li	a4, 0
	li	a5, 0
	li	a0, 0
	#APP
	ecall
	#NO_APP
	srai	a1, a0, 31
	xor	a3, a0, a1
	sub	a3, a3, a1
	li	a7, 10
	sb	a7, 111(sp)
	li	t1, 22
	lui	a4, 838861
	addi	a4, a4, -819
	li	t0, 9
.LBB0_150:                              # =>This Inner Loop Header: Depth=1
	mv	a2, a3
	mulhu	a3, a3, a4
	srli	a3, a3, 3
	mul	a5, a3, a7
	sub	a5, a2, a5
	ori	a5, a5, 48
	add	a1, a6, t1
	sb	a5, 0(a1)
	addi	t1, t1, -1
	bltu	t0, a2, .LBB0_150
# %bb.151:
	bltz	a0, .LBB0_153
# %bb.152:
	addi	t1, t1, 1
	j	.LBB0_154
.LBB0_153:
	addi	a0, sp, 88
	add	a0, a0, t1
	li	a1, 45
	sb	a1, 0(a0)
.LBB0_154:
	lui	a0, %hi(.L.str.33)
	addi	a0, a0, %lo(.L.str.33)
	sw	a0, 64(sp)
	li	a0, 5
	sw	a0, 68(sp)
	lui	a0, %hi(.L.str.36)
	addi	a0, a0, %lo(.L.str.36)
	sw	a0, 72(sp)
	li	a0, 1
	sw	a0, 76(sp)
	addi	a6, sp, 88
	add	a0, a6, t1
	sw	a0, 80(sp)
	li	a0, 24
	sub	a0, a0, t1
	sw	a0, 84(sp)
	li	a7, 66
	addi	a1, sp, 64
	li	a2, 3
	li	a0, 1
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(big)
	addi	a1, a0, %lo(big)
	li	a7, 406
	li	a0, 1
	li	a2, 0
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	srai	a1, a0, 31
	xor	a3, a0, a1
	sub	a3, a3, a1
	li	a7, 10
	sb	a7, 111(sp)
	li	t1, 22
	lui	a4, 838861
	addi	a4, a4, -819
	li	t0, 9
.LBB0_155:                              # =>This Inner Loop Header: Depth=1
	mv	a2, a3
	mulhu	a3, a3, a4
	srli	a3, a3, 3
	mul	a5, a3, a7
	sub	a5, a2, a5
	ori	a5, a5, 48
	add	a1, a6, t1
	sb	a5, 0(a1)
	addi	t1, t1, -1
	bltu	t0, a2, .LBB0_155
# %bb.156:
	bltz	a0, .LBB0_158
# %bb.157:
	addi	t1, t1, 1
	j	.LBB0_159
.LBB0_158:
	addi	a0, sp, 88
	add	a0, a0, t1
	li	a1, 45
	sb	a1, 0(a0)
.LBB0_159:
	lui	a0, %hi(.L.str.34)
	addi	a0, a0, %lo(.L.str.34)
	sw	a0, 64(sp)
	li	a0, 3
	sw	a0, 68(sp)
	lui	a0, %hi(.L.str.36)
	addi	a0, a0, %lo(.L.str.36)
	sw	a0, 72(sp)
	li	a0, 1
	sw	a0, 76(sp)
	addi	a6, sp, 88
	add	a0, a6, t1
	sw	a0, 80(sp)
	li	a0, 24
	sub	a0, a0, t1
	sw	a0, 84(sp)
	li	a7, 66
	addi	a1, sp, 64
	li	a2, 3
	li	a0, 1
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	lui	a0, %hi(big)
	addi	a3, a0, %lo(big)
	li	a7, 261
	li	a1, 7
	li	a2, 0
	li	a4, 0
	li	a5, 0
	li	a0, 0
	#APP
	ecall
	#NO_APP
	srai	a1, a0, 31
	xor	a3, a0, a1
	sub	a3, a3, a1
	li	a7, 10
	sb	a7, 111(sp)
	li	t1, 22
	lui	a4, 838861
	addi	a4, a4, -819
	li	t0, 9
.LBB0_160:                              # =>This Inner Loop Header: Depth=1
	mv	a2, a3
	mulhu	a3, a3, a4
	srli	a3, a3, 3
	mul	a5, a3, a7
	sub	a5, a2, a5
	ori	a5, a5, 48
	add	a1, a6, t1
	sb	a5, 0(a1)
	addi	t1, t1, -1
	bltu	t0, a2, .LBB0_160
# %bb.161:
	bltz	a0, .LBB0_163
# %bb.162:
	addi	t1, t1, 1
	j	.LBB0_164
.LBB0_163:
	addi	a0, sp, 88
	add	a0, a0, t1
	li	a1, 45
	sb	a1, 0(a0)
.LBB0_164:
	lui	a0, %hi(.L.str.35)
	addi	a0, a0, %lo(.L.str.35)
	sw	a0, 64(sp)
	li	a0, 5
	sw	a0, 68(sp)
	lui	a0, %hi(.L.str.36)
	addi	a0, a0, %lo(.L.str.36)
	sw	a0, 72(sp)
	li	a0, 1
	sw	a0, 76(sp)
	addi	a0, sp, 88
	add	a0, a0, t1
	sw	a0, 80(sp)
	li	a0, 24
	sub	a0, a0, t1
	sw	a0, 84(sp)
	li	a7, 66
	addi	a1, sp, 64
	li	a2, 3
	li	a0, 1
	li	a3, 0
	li	a4, 0
	li	a5, 0
	#APP
	ecall
	#NO_APP
	li	a0, 3
	addi	sp, sp, 112
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        # -- End function
	.p2align	1                               # -- Begin function on
	.type	on,@function
on:                                     # @on
# %bb.0:
	lui	a2, %hi(hits)
	lw	a3, %lo(hits)(a2)
	addi	a3, a3, 1
	sw	a3, %lo(hits)(a2)
	lui	a2, %hi(last)
	sw	a0, %lo(last)(a2)
	lw	a1, 0(a1)
	beq	a1, a0, .LBB1_2
# %bb.1:
	li	a0, -1
	sw	a0, %lo(last)(a2)
.LBB1_2:
	ret
.Lfunc_end1:
	.size	on, .Lfunc_end1-on
                                        # -- End function
	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"uid is number"
	.size	.L.str, 14

	.type	.L.str.1,@object                # @.str.1
.L.str.1:
	.asciz	"uname"
	.size	.L.str.1, 6

	.type	big,@object                     # @big
	.local	big
	.comm	big,512,1
	.type	.L.str.2,@object                # @.str.2
.L.str.2:
	.asciz	"pipe"
	.size	.L.str.2, 5

	.type	.L.str.3,@object                # @.str.3
.L.str.3:
	.asciz	"from "
	.size	.L.str.3, 6

	.type	.L.str.4,@object                # @.str.4
.L.str.4:
	.asciz	"child"
	.size	.L.str.4, 6

	.type	.L__const.main.w,@object        # @__const.main.w
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
.L__const.main.w:
	.word	.L.str.3
	.word	5                               # 0x5
	.word	.L.str.4
	.word	5                               # 0x5
	.size	.L__const.main.w, 16

	.type	.L.str.5,@object                # @.str.5
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.5:
	.asciz	"child writes"
	.size	.L.str.5, 13

	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"wait"
	.size	.L.str.6, 5

	.type	.L.str.7,@object                # @.str.7
.L.str.7:
	.asciz	"status"
	.size	.L.str.7, 7

	.type	.L.str.8,@object                # @.str.8
.L.str.8:
	.asciz	"readv"
	.size	.L.str.8, 6

	.type	.L.str.9,@object                # @.str.9
.L.str.9:
	.asciz	"end"
	.size	.L.str.9, 4

	.type	.L.str.10,@object               # @.str.10
.L.str.10:
	.asciz	"not here"
	.size	.L.str.10, 9

	.type	.L.str.11,@object               # @.str.11
.L.str.11:
	.asciz	"killed by"
	.size	.L.str.11, 10

	.type	.L.str.12,@object               # @.str.12
.L.str.12:
	.asciz	"sigaction"
	.size	.L.str.12, 10

	.type	.L.str.13,@object               # @.str.13
.L.str.13:
	.asciz	"hits"
	.size	.L.str.13, 5

	.type	hits,@object                    # @hits
	.section	.sbss,"aw",@nobits
	.p2align	2, 0x0
hits:
	.word	0                               # 0x0
	.size	hits, 4

	.type	.L.str.14,@object               # @.str.14
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.14:
	.asciz	"last"
	.size	.L.str.14, 5

	.type	last,@object                    # @last
	.section	.sbss,"aw",@nobits
	.p2align	2, 0x0
last:
	.word	0                               # 0x0
	.size	last, 4

	.type	.L.str.15,@object               # @.str.15
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.15:
	.asciz	"mask"
	.size	.L.str.15, 5

	.type	.L.str.16,@object               # @.str.16
.L.str.16:
	.asciz	"old"
	.size	.L.str.16, 4

	.type	.L.str.17,@object               # @.str.17
.L.str.17:
	.asciz	"kept"
	.size	.L.str.17, 5

	.type	.L.str.18,@object               # @.str.18
.L.str.18:
	.asciz	"then"
	.size	.L.str.18, 5

	.type	.L.str.19,@object               # @.str.19
.L.str.19:
	.asciz	"ignore"
	.size	.L.str.19, 7

	.type	.L.str.20,@object               # @.str.20
.L.str.20:
	.asciz	"bad"
	.size	.L.str.20, 4

	.type	.L.str.21,@object               # @.str.21
.L.str.21:
	.asciz	"badsig"
	.size	.L.str.21, 7

	.type	.L.str.22,@object               # @.str.22
.L.str.22:
	.asciz	"none"
	.size	.L.str.22, 5

	.type	.L.str.23,@object               # @.str.23
.L.str.23:
	.asciz	"held"
	.size	.L.str.23, 5

	.type	.L.str.24,@object               # @.str.24
.L.str.24:
	.asciz	"raw.tmp"
	.size	.L.str.24, 8

	.type	.L.str.25,@object               # @.str.25
.L.str.25:
	.asciz	"open"
	.size	.L.str.25, 5

	.type	.L.str.26,@object               # @.str.26
.L.str.26:
	.asciz	"pwrite"
	.size	.L.str.26, 7

	.type	.L.str.27,@object               # @.str.27
.L.str.27:
	.asciz	"abcdefgh"
	.size	.L.str.27, 9

	.type	.L.str.28,@object               # @.str.28
.L.str.28:
	.asciz	"pread"
	.size	.L.str.28, 6

	.type	.L.str.29,@object               # @.str.29
.L.str.29:
	.asciz	"ioctl"
	.size	.L.str.29, 6

	.type	.L.str.30,@object               # @.str.30
.L.str.30:
	.asciz	"lock"
	.size	.L.str.30, 5

	.type	.L.str.31,@object               # @.str.31
.L.str.31:
	.asciz	"robust"
	.size	.L.str.31, 7

	.type	.L.str.32,@object               # @.str.32
.L.str.32:
	.asciz	"sysinfo"
	.size	.L.str.32, 8

	.type	.L.str.33,@object               # @.str.33
.L.str.33:
	.asciz	"usage"
	.size	.L.str.33, 6

	.type	.L.str.34,@object               # @.str.34
.L.str.34:
	.asciz	"res"
	.size	.L.str.34, 4

	.type	.L.str.35,@object               # @.str.35
.L.str.35:
	.asciz	"limit"
	.size	.L.str.35, 6

	.type	.L.str.36,@object               # @.str.36
.L.str.36:
	.asciz	" "
	.size	.L.str.36, 2

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym on
	.addrsig_sym big
	.addrsig_sym hits
	.addrsig_sym last
