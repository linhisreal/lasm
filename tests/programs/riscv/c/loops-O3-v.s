	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_v1p0_zicsr2p0_zifencei2p0_zve32f1p0_zve32x1p0_zve64d1p0_zve64f1p0_zve64x1p0_zvl128b1p0_zvl32b1p0_zvl64b1p0"
	.file	"loops.c"
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	lui	a0, 4096
	addi	s0, a0, 403
	call	fill
	call	bytes
	lui	a0, %hi(b3)
	addi	a0, a0, %lo(b3)
	lui	a1, 528842
	addi	a1, a1, -571
	addi	a2, a0, 203
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	lbu	a3, 0(a0)
	xor	a1, a1, a3
	addi	a0, a0, 1
	mul	a1, a1, s0
	bne	a0, a2, .LBB0_1
# %bb.2:
	lui	a0, %hi(.L.str)
	addi	a0, a0, %lo(.L.str)
	call	hex
	call	average
	lui	a0, %hi(b3)
	addi	a0, a0, %lo(b3)
	lui	a1, 528842
	addi	a1, a1, -571
	addi	a2, a0, 203
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	lbu	a3, 0(a0)
	xor	a1, a1, a3
	addi	a0, a0, 1
	mul	a1, a1, s0
	bne	a0, a2, .LBB0_3
# %bb.4:
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	call	hex
	call	halves
	lui	a0, %hi(h3)
	addi	a0, a0, %lo(h3)
	lui	a1, 528842
	addi	a1, a1, -571
	addi	a2, a0, 406
.LBB0_5:                                # =>This Inner Loop Header: Depth=1
	lbu	a3, 0(a0)
	xor	a1, a1, a3
	addi	a0, a0, 1
	mul	a1, a1, s0
	bne	a0, a2, .LBB0_5
# %bb.6:
	lui	a0, %hi(.L.str.2)
	addi	a0, a0, %lo(.L.str.2)
	call	hex
	call	dot
	mv	a1, a0
	lui	a0, %hi(.L.str.3)
	addi	a0, a0, %lo(.L.str.3)
	call	hex
	call	wide
	xor	a1, a1, a0
	lui	a0, %hi(.L.str.4)
	addi	a0, a0, %lo(.L.str.4)
	call	hex
	call	choose
	lui	a0, %hi(w3)
	addi	a0, a0, %lo(w3)
	lui	a1, 528842
	addi	a1, a1, -571
	addi	a2, a0, 2047
	addi	a2, a2, 389
.LBB0_7:                                # =>This Inner Loop Header: Depth=1
	lbu	a3, 0(a0)
	xor	a1, a1, a3
	addi	a0, a0, 1
	mul	a1, a1, s0
	bne	a0, a2, .LBB0_7
# %bb.8:
	lui	a0, %hi(.L.str.5)
	addi	a0, a0, %lo(.L.str.5)
	call	hex
	call	divide
	lui	a0, %hi(w3)
	addi	a0, a0, %lo(w3)
	lui	a1, 528842
	addi	a1, a1, -571
	addi	a2, a0, 2047
	addi	a2, a2, 389
.LBB0_9:                                # =>This Inner Loop Header: Depth=1
	lbu	a3, 0(a0)
	xor	a1, a1, a3
	addi	a0, a0, 1
	mul	a1, a1, s0
	bne	a0, a2, .LBB0_9
# %bb.10:
	lui	a0, %hi(.L.str.6)
	addi	a0, a0, %lo(.L.str.6)
	call	hex
	call	spread
	lui	a0, %hi(w3)
	addi	a0, a0, %lo(w3)
	lui	a1, 528842
	addi	a1, a1, -571
	addi	a2, a0, 2047
	addi	a2, a2, 389
.LBB0_11:                               # =>This Inner Loop Header: Depth=1
	lbu	a3, 0(a0)
	xor	a1, a1, a3
	addi	a0, a0, 1
	mul	a1, a1, s0
	bne	a0, a2, .LBB0_11
# %bb.12:
	lui	a0, %hi(.L.str.7)
	addi	a0, a0, %lo(.L.str.7)
	call	hex
	call	collect
	mv	a1, a0
	lui	a0, %hi(.L.str.8)
	addi	a0, a0, %lo(.L.str.8)
	call	hex
	call	lookup
	mv	a1, a0
	lui	a0, %hi(.L.str.9)
	addi	a0, a0, %lo(.L.str.9)
	call	hex
	call	longs
	lui	a0, %hi(d2)
	addi	a0, a0, %lo(d2)
	lui	a1, 528842
	addi	a1, a1, -571
	addi	a2, a0, 1624
.LBB0_13:                               # =>This Inner Loop Header: Depth=1
	lbu	a3, 0(a0)
	xor	a1, a1, a3
	addi	a0, a0, 1
	mul	a1, a1, s0
	bne	a0, a2, .LBB0_13
# %bb.14:
	lui	a0, %hi(.L.str.10)
	addi	a0, a0, %lo(.L.str.10)
	call	hex
	call	largest
	mv	a1, a0
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
	call	hex
	call	backwards
	lui	a0, %hi(w3)
	addi	a0, a0, %lo(w3)
	lui	a1, 528842
	addi	a1, a1, -571
	addi	a2, a0, 2047
	addi	a2, a2, 389
.LBB0_15:                               # =>This Inner Loop Header: Depth=1
	lbu	a3, 0(a0)
	xor	a1, a1, a3
	addi	a0, a0, 1
	mul	a1, a1, s0
	bne	a0, a2, .LBB0_15
# %bb.16:
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	call	hex
	call	length
	mv	a1, a0
	lui	a0, %hi(.L.str.13)
	addi	a0, a0, %lo(.L.str.13)
	call	hex
	call	floats
	lui	a0, %hi(f3)
	addi	a0, a0, %lo(f3)
	lui	a1, 528842
	addi	a1, a1, -571
	addi	a2, a0, 812
.LBB0_17:                               # =>This Inner Loop Header: Depth=1
	lbu	a3, 0(a0)
	xor	a1, a1, a3
	addi	a0, a0, 1
	mul	a1, a1, s0
	bne	a0, a2, .LBB0_17
# %bb.18:
	lui	a0, %hi(.L.str.15)
	addi	a0, a0, %lo(.L.str.15)
	call	hex
	call	roots
	lui	a0, %hi(f3)
	addi	a0, a0, %lo(f3)
	lui	a1, 528842
	addi	a1, a1, -571
	addi	a2, a0, 812
.LBB0_19:                               # =>This Inner Loop Header: Depth=1
	lbu	a3, 0(a0)
	xor	a1, a1, a3
	addi	a0, a0, 1
	mul	a1, a1, s0
	bne	a0, a2, .LBB0_19
# %bb.20:
	lui	a0, %hi(.L.str.16)
	addi	a0, a0, %lo(.L.str.16)
	call	hex
	call	ordered
	fsd	fa0, 8(sp)
	lw	a0, 8(sp)
	lw	a1, 12(sp)
	andi	a2, a0, 255
	lui	a3, 528842
	addi	s1, a3, -571
	xor	a2, a2, s1
	mul	a2, a2, s0
	slli	a3, a0, 16
	srli	a3, a3, 24
	xor	a2, a2, a3
	mul	a2, a2, s0
	slli	a3, a0, 8
	srli	a3, a3, 24
	xor	a2, a2, a3
	mul	a2, a2, s0
	srli	a0, a0, 24
	xor	a0, a0, a2
	mul	a0, a0, s0
	andi	a2, a1, 255
	xor	a0, a0, a2
	mul	a0, a0, s0
	slli	a2, a1, 16
	srli	a2, a2, 24
	xor	a0, a0, a2
	mul	a0, a0, s0
	slli	a2, a1, 8
	srli	a2, a2, 24
	xor	a0, a0, a2
	mul	a0, a0, s0
	srli	a1, a1, 24
	xor	a0, a0, a1
	mul	a1, a0, s0
	lui	a0, %hi(.L.str.17)
	addi	a0, a0, %lo(.L.str.17)
	call	hex
	call	convert
	lui	a0, %hi(w3)
	addi	a0, a0, %lo(w3)
	addi	a1, a0, 2047
	addi	a1, a1, 389
.LBB0_21:                               # =>This Inner Loop Header: Depth=1
	lbu	a2, 0(a0)
	xor	a2, a2, s1
	addi	a0, a0, 1
	mul	s1, a2, s0
	bne	a0, a1, .LBB0_21
# %bb.22:
	lui	a0, %hi(g2)
	addi	a1, a0, %lo(g2)
	lui	a0, 528842
	addi	a0, a0, -571
	addi	a2, a1, 1624
.LBB0_23:                               # =>This Inner Loop Header: Depth=1
	lbu	a3, 0(a1)
	xor	a0, a0, a3
	addi	a1, a1, 1
	mul	a0, a0, s0
	bne	a1, a2, .LBB0_23
# %bb.24:
	lui	a1, %hi(h3)
	addi	a1, a1, %lo(h3)
	lui	a2, 528842
	addi	a2, a2, -571
	addi	a3, a1, 406
.LBB0_25:                               # =>This Inner Loop Header: Depth=1
	lbu	a4, 0(a1)
	xor	a2, a2, a4
	addi	a1, a1, 1
	mul	a2, a2, s0
	bne	a1, a3, .LBB0_25
# %bb.26:
	xor	a0, a0, s1
	xor	a1, a0, a2
	lui	a0, %hi(.L.str.18)
	addi	a0, a0, %lo(.L.str.18)
	call	hex
	li	a0, 0
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        # -- End function
	.section	.sdata,"aw",@progbits
	.p2align	3, 0x0                          # -- Begin function fill
.LCPI1_0:
	.quad	0x3f50000000000000              # double 9.765625E-4
.LCPI1_1:
	.quad	0x4008000000000000              # double 3
	.text
	.p2align	1
	.type	fill,@function
fill:                                   # @fill
# %bb.0:
	addi	sp, sp, -16
	sw	s0, 12(sp)                      # 4-byte Folded Spill
	sw	s1, 8(sp)                       # 4-byte Folded Spill
	li	a0, 0
	lui	a1, %hi(f2)
	addi	a6, a1, %lo(f2)
	lui	a1, %hi(f1)
	addi	a7, a1, %lo(f1)
	lui	a1, %hi(w2)
	addi	t0, a1, %lo(w2)
	lui	a1, %hi(w1)
	addi	t6, a1, %lo(w1)
	lui	a1, %hi(h2)
	addi	s0, a1, %lo(h2)
	lui	a1, %hi(h1)
	addi	a1, a1, %lo(h1)
	lui	a2, %hi(b2)
	addi	a2, a2, %lo(b2)
	lui	a3, %hi(b1)
	addi	a3, a3, %lo(b1)
	lui	a4, %hi(seed)
	lw	a4, %lo(seed)(a4)
	lui	a5, %hi(d1)
	addi	t1, a5, %lo(d1)
	lui	a5, %hi(d2)
	addi	t2, a5, %lo(d2)
	lui	a5, 227328
	fmv.w.x	fa5, a5
	lui	a5, 219136
	fmv.w.x	fa4, a5
	lui	a5, %hi(.LCPI1_0)
	fld	fa3, %lo(.LCPI1_0)(a5)
	lui	a5, %hi(g1)
	addi	t3, a5, %lo(g1)
	lui	a5, %hi(.LCPI1_1)
	fld	fa2, %lo(.LCPI1_1)(a5)
	lui	a5, %hi(g2)
	addi	t4, a5, %lo(g2)
	li	t5, 1624
.LBB1_1:                                # =>This Inner Loop Header: Depth=1
	slli	a5, a4, 13
	xor	a4, a4, a5
	srli	a5, a4, 17
	xor	a4, a4, a5
	slli	a5, a4, 5
	xor	a4, a4, a5
	sb	a4, 0(a3)
	slli	a5, a4, 13
	xor	a4, a4, a5
	srli	a5, a4, 17
	xor	a4, a4, a5
	slli	a5, a4, 5
	xor	a4, a4, a5
	sb	a4, 0(a2)
	slli	a5, a4, 13
	xor	a4, a4, a5
	srli	a5, a4, 17
	xor	a4, a4, a5
	slli	a5, a4, 5
	xor	a4, a4, a5
	sh	a4, 0(a1)
	slli	a5, a4, 13
	xor	a4, a4, a5
	srli	a5, a4, 17
	xor	a4, a4, a5
	slli	a5, a4, 5
	xor	a4, a4, a5
	sh	a4, 0(s0)
	slli	a5, a4, 13
	xor	a4, a4, a5
	srli	a5, a4, 17
	xor	a4, a4, a5
	slli	a5, a4, 5
	xor	a4, a4, a5
	sw	a4, 0(t6)
	slli	a5, a4, 13
	xor	a4, a4, a5
	srli	a5, a4, 17
	xor	a4, a4, a5
	slli	a5, a4, 5
	xor	a4, a4, a5
	sw	a4, 0(t0)
	slli	a5, a4, 13
	xor	a4, a4, a5
	srli	a5, a4, 17
	xor	a4, a4, a5
	slli	a5, a4, 5
	xor	a4, a4, a5
	slli	a5, a4, 13
	xor	a5, a5, a4
	srli	s1, a5, 17
	xor	a5, a5, s1
	slli	s1, a5, 5
	xor	a5, a5, s1
	add	s1, t1, a0
	sw	a4, 4(s1)
	sw	a5, 0(s1)
	slli	a4, a5, 13
	xor	a4, a4, a5
	srli	a5, a4, 17
	xor	a4, a4, a5
	slli	a5, a4, 5
	xor	a4, a4, a5
	slli	a5, a4, 13
	xor	a5, a5, a4
	srli	s1, a5, 17
	xor	a5, a5, s1
	slli	s1, a5, 5
	xor	a5, a5, s1
	add	s1, t2, a0
	sw	a4, 4(s1)
	sw	a5, 0(s1)
	slli	a4, a5, 13
	xor	a4, a4, a5
	srli	a5, a4, 17
	xor	a4, a4, a5
	slli	a5, a4, 5
	xor	a4, a4, a5
	fcvt.s.w	fa1, a4
	fmul.s	fa1, fa1, fa5
	fsw	fa1, 0(a7)
	slli	a5, a4, 13
	xor	a4, a4, a5
	srli	a5, a4, 17
	xor	a4, a4, a5
	slli	a5, a4, 5
	xor	a4, a4, a5
	fcvt.s.w	fa1, a4
	fmul.s	fa1, fa1, fa4
	fsw	fa1, 0(a6)
	slli	a5, a4, 13
	xor	a4, a4, a5
	srli	a5, a4, 17
	xor	a4, a4, a5
	slli	a5, a4, 5
	xor	a4, a4, a5
	fcvt.d.w	fa1, a4
	fmul.d	fa1, fa1, fa3
	add	a5, t3, a0
	fsd	fa1, 0(a5)
	slli	a5, a4, 13
	xor	a4, a4, a5
	srli	a5, a4, 17
	xor	a4, a4, a5
	slli	a5, a4, 5
	xor	a4, a4, a5
	fcvt.d.w	fa1, a4
	fdiv.d	fa1, fa1, fa2
	add	a5, t4, a0
	fsd	fa1, 0(a5)
	addi	a0, a0, 8
	addi	a6, a6, 4
	addi	a7, a7, 4
	addi	t0, t0, 4
	addi	t6, t6, 4
	addi	s0, s0, 2
	addi	a1, a1, 2
	addi	a2, a2, 1
	addi	a3, a3, 1
	bne	a0, t5, .LBB1_1
# %bb.2:
	lui	a0, %hi(seed)
	sw	a4, %lo(seed)(a0)
	lw	s0, 12(sp)                      # 4-byte Folded Reload
	lw	s1, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end1:
	.size	fill, .Lfunc_end1-fill
                                        # -- End function
	.p2align	1                               # -- Begin function bytes
	.type	bytes,@function
bytes:                                  # @bytes
# %bb.0:
	csrr	a4, vlenb
	srli	a0, a4, 3
	li	a1, 13
	bltu	a0, a1, .LBB2_2
# %bb.1:
	li	a6, 0
	j	.LBB2_4
.LBB2_2:
	li	a0, 30
	mul	a0, a4, a0
	andi	a6, a0, 192
	lui	a0, %hi(b1)
	addi	a1, a0, %lo(b1)
	lui	a0, %hi(b2)
	addi	a2, a0, %lo(b2)
	lui	a0, %hi(b3)
	addi	a3, a0, %lo(b3)
	slli	a4, a4, 1
	li	a7, 255
	mv	a0, a6
.LBB2_3:                                # =>This Inner Loop Header: Depth=1
	vl2r.v	v8, (a1)
	vsetvli	a5, zero, e32, m8, ta, ma
	vl2r.v	v10, (a2)
	vzext.vf4	v16, v8
	vzext.vf4	v24, v10
	vadd.vv	v8, v24, v16
	vminu.vx	v8, v8, a7
	vsetvli	zero, zero, e16, m4, ta, ma
	vnsrl.wi	v16, v8, 0
	vsetvli	zero, zero, e8, m2, ta, ma
	vnsrl.wi	v8, v16, 0
	vs2r.v	v8, (a3)
	add	a1, a1, a4
	add	a2, a2, a4
	sub	a0, a0, a4
	add	a3, a3, a4
	bnez	a0, .LBB2_3
.LBB2_4:
	lui	a0, %hi(b3)
	addi	a2, a0, %lo(b3)
	add	a1, a2, a6
	lui	a0, %hi(b2)
	addi	a0, a0, %lo(b2)
	add	a0, a0, a6
	lui	a3, %hi(b1)
	addi	a3, a3, %lo(b1)
	add	a6, a6, a3
	addi	a2, a2, 203
	j	.LBB2_6
.LBB2_5:                                #   in Loop: Header=BB2_6 Depth=1
	sb	a3, 0(a1)
	addi	a1, a1, 1
	addi	a0, a0, 1
	addi	a6, a6, 1
	beq	a1, a2, .LBB2_8
.LBB2_6:                                # =>This Inner Loop Header: Depth=1
	lbu	a3, 0(a6)
	lbu	a4, 0(a0)
	add	a3, a3, a4
	li	a4, 255
	bltu	a3, a4, .LBB2_5
# %bb.7:                                #   in Loop: Header=BB2_6 Depth=1
	li	a3, 255
	j	.LBB2_5
.LBB2_8:
	ret
.Lfunc_end2:
	.size	bytes, .Lfunc_end2-bytes
                                        # -- End function
	.p2align	1                               # -- Begin function hex
	.type	hex,@function
hex:                                    # @hex
# %bb.0:
	addi	sp, sp, -32
	lbu	a3, 0(a0)
	beqz	a3, .LBB3_3
# %bb.1:
	li	a5, 0
	addi	a0, a0, 1
	mv	a4, sp
.LBB3_2:                                # =>This Inner Loop Header: Depth=1
	add	a2, a4, a5
	sb	a3, 0(a2)
	add	a2, a0, a5
	lbu	a3, 0(a2)
	addi	a2, a5, 1
	mv	a5, a2
	bnez	a3, .LBB3_2
	j	.LBB3_4
.LBB3_3:
	li	a2, 0
.LBB3_4:
	mv	a0, sp
	add	a0, a0, a2
	li	a3, 32
	sb	a3, 0(a0)
	srli	a3, a1, 28
	lui	a4, %hi(.L.str.19)
	addi	a4, a4, %lo(.L.str.19)
	add	a3, a3, a4
	lbu	a6, 0(a3)
	slli	a5, a1, 4
	srli	a5, a5, 28
	add	a5, a5, a4
	lbu	a7, 0(a5)
	slli	a3, a1, 8
	srli	a3, a3, 28
	add	a3, a3, a4
	lbu	a3, 0(a3)
	slli	a5, a1, 12
	srli	a5, a5, 28
	add	a5, a5, a4
	lbu	a5, 0(a5)
	sb	a6, 1(a0)
	sb	a7, 2(a0)
	sb	a3, 3(a0)
	sb	a5, 4(a0)
	slli	a3, a1, 16
	srli	a3, a3, 28
	add	a6, a4, a3
	slli	a5, a1, 20
	srli	a5, a5, 28
	add	a5, a5, a4
	slli	a3, a1, 24
	srli	a3, a3, 28
	add	a3, a3, a4
	andi	a1, a1, 15
	add	a1, a1, a4
	lbu	a4, 0(a6)
	lbu	a5, 0(a5)
	lbu	a3, 0(a3)
	lbu	a1, 0(a1)
	sb	a4, 5(a0)
	sb	a5, 6(a0)
	sb	a3, 7(a0)
	sb	a1, 8(a0)
	addi	a2, a2, 10
	li	a1, 10
	sb	a1, 9(a0)
	mv	a1, sp
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	addi	sp, sp, 32
	ret
.Lfunc_end3:
	.size	hex, .Lfunc_end3-hex
                                        # -- End function
	.p2align	1                               # -- Begin function average
	.type	average,@function
average:                                # @average
# %bb.0:
	csrr	a4, vlenb
	srli	a0, a4, 3
	li	a1, 13
	bltu	a0, a1, .LBB4_2
# %bb.1:
	li	a0, 0
	j	.LBB4_4
.LBB4_2:
	li	a0, 30
	mul	a0, a4, a0
	andi	a0, a0, 192
	lui	a1, %hi(b1)
	addi	a1, a1, %lo(b1)
	lui	a2, %hi(b2)
	addi	a2, a2, %lo(b2)
	lui	a3, %hi(b3)
	addi	a3, a3, %lo(b3)
	slli	a4, a4, 1
	vsetvli	a5, zero, e8, m2, ta, ma
	csrwi	vxrm, 0
	mv	a5, a0
.LBB4_3:                                # =>This Inner Loop Header: Depth=1
	vl2r.v	v8, (a1)
	vl2r.v	v10, (a2)
	vaaddu.vv	v8, v8, v10
	vs2r.v	v8, (a3)
	add	a1, a1, a4
	add	a2, a2, a4
	sub	a5, a5, a4
	add	a3, a3, a4
	bnez	a5, .LBB4_3
.LBB4_4:
	lui	a1, %hi(b3)
	addi	a3, a1, %lo(b3)
	add	a1, a3, a0
	lui	a2, %hi(b2)
	addi	a2, a2, %lo(b2)
	add	a2, a2, a0
	lui	a4, %hi(b1)
	addi	a4, a4, %lo(b1)
	add	a0, a0, a4
	addi	a3, a3, 198
.LBB4_5:                                # =>This Inner Loop Header: Depth=1
	lbu	a4, 0(a0)
	lbu	a5, 0(a2)
	add	a4, a4, a5
	addi	a4, a4, 1
	srli	a4, a4, 1
	sb	a4, 0(a1)
	addi	a1, a1, 1
	addi	a2, a2, 1
	addi	a0, a0, 1
	bne	a1, a3, .LBB4_5
# %bb.6:
	ret
.Lfunc_end4:
	.size	average, .Lfunc_end4-average
                                        # -- End function
	.p2align	1                               # -- Begin function halves
	.type	halves,@function
halves:                                 # @halves
# %bb.0:
	csrr	a0, vlenb
	srli	a1, a0, 3
	li	a2, 26
	bltu	a1, a2, .LBB5_2
# %bb.1:
	li	a6, 0
	j	.LBB5_4
.LBB5_2:
	neg	a1, a0
	andi	a6, a1, 192
	lui	a1, %hi(h1)
	addi	a2, a1, %lo(h1)
	lui	a1, %hi(h2)
	addi	a3, a1, %lo(h2)
	lui	a1, %hi(h3)
	addi	a4, a1, %lo(h3)
	slli	a5, a0, 1
	vsetvli	a1, zero, e16, m2, ta, ma
	mv	a1, a6
.LBB5_3:                                # =>This Inner Loop Header: Depth=1
	vl2re16.v	v8, (a2)
	vl2re16.v	v10, (a3)
	vwmul.vv	v12, v10, v8
	vnsrl.wi	v8, v12, 15
	vs2r.v	v8, (a4)
	add	a2, a2, a5
	add	a3, a3, a5
	sub	a1, a1, a0
	add	a4, a4, a5
	bnez	a1, .LBB5_3
.LBB5_4:
	slli	a2, a6, 1
	lui	a0, %hi(h3)
	addi	a3, a0, %lo(h3)
	add	a0, a3, a2
	lui	a1, %hi(h2)
	addi	a1, a1, %lo(h2)
	add	a1, a1, a2
	lui	a4, %hi(h1)
	addi	a4, a4, %lo(h1)
	add	a2, a2, a4
	addi	a3, a3, 406
.LBB5_5:                                # =>This Inner Loop Header: Depth=1
	lh	a4, 0(a2)
	lh	a5, 0(a1)
	mul	a4, a5, a4
	srli	a4, a4, 15
	sh	a4, 0(a0)
	addi	a0, a0, 2
	addi	a1, a1, 2
	addi	a2, a2, 2
	bne	a0, a3, .LBB5_5
# %bb.6:
	ret
.Lfunc_end5:
	.size	halves, .Lfunc_end5-halves
                                        # -- End function
	.p2align	1                               # -- Begin function dot
	.type	dot,@function
dot:                                    # @dot
# %bb.0:
	csrr	a0, vlenb
	srli	a1, a0, 3
	li	a2, 51
	bltu	a1, a2, .LBB6_2
# %bb.1:
	li	a1, 0
	li	a0, 0
	j	.LBB6_5
.LBB6_2:
	li	a2, 252
	mul	a1, a1, a2
	andi	a1, a1, 200
	srli	a2, a0, 1
	lui	a3, %hi(h1)
	addi	a3, a3, %lo(h1)
	lui	a4, %hi(h2)
	addi	a4, a4, %lo(h2)
	vsetvli	a5, zero, e32, m2, ta, ma
	vmv.v.i	v8, 0
	mv	a5, a1
.LBB6_3:                                # =>This Inner Loop Header: Depth=1
	vl1re16.v	v10, (a3)
	vl1re16.v	v11, (a4)
	vsetvli	zero, zero, e16, m1, ta, ma
	vwmacc.vv	v8, v11, v10
	add	a3, a3, a0
	sub	a5, a5, a2
	add	a4, a4, a0
	bnez	a5, .LBB6_3
# %bb.4:
	vsetvli	zero, zero, e32, m2, ta, ma
	vmv.s.x	v10, zero
	vredsum.vs	v8, v8, v10
	vmv.x.s	a0, v8
.LBB6_5:
	slli	a2, a1, 1
	lui	a1, %hi(h2)
	addi	a3, a1, %lo(h2)
	add	a1, a3, a2
	lui	a4, %hi(h1)
	addi	a4, a4, %lo(h1)
	add	a2, a2, a4
	addi	a3, a3, 406
.LBB6_6:                                # =>This Inner Loop Header: Depth=1
	lh	a4, 0(a2)
	lh	a5, 0(a1)
	mul	a4, a5, a4
	add	a0, a0, a4
	addi	a1, a1, 2
	addi	a2, a2, 2
	bne	a1, a3, .LBB6_6
# %bb.7:
	ret
.Lfunc_end6:
	.size	dot, .Lfunc_end6-dot
                                        # -- End function
	.p2align	1                               # -- Begin function wide
	.type	wide,@function
wide:                                   # @wide
# %bb.0:
	csrr	a0, vlenb
	srli	a1, a0, 3
	li	a2, 102
	bltu	a1, a2, .LBB7_2
# %bb.1:
	li	a2, 0
	li	a0, 0
	li	a1, 0
	j	.LBB7_5
.LBB7_2:
	li	a2, 254
	mul	a1, a1, a2
	andi	a2, a1, 200
	srli	a1, a0, 2
	lui	a3, %hi(w1)
	addi	a3, a3, %lo(w1)
	lui	a4, %hi(w2)
	addi	a4, a4, %lo(w2)
	vsetvli	a5, zero, e64, m2, ta, ma
	vmv.v.i	v8, 0
	mv	a5, a2
.LBB7_3:                                # =>This Inner Loop Header: Depth=1
	vl1re32.v	v10, (a3)
	vl1re32.v	v11, (a4)
	vsetvli	zero, zero, e32, m1, ta, ma
	vwmacc.vv	v8, v11, v10
	add	a3, a3, a0
	sub	a5, a5, a1
	add	a4, a4, a0
	bnez	a5, .LBB7_3
# %bb.4:
	vsetvli	zero, zero, e64, m2, ta, ma
	vmv.s.x	v10, zero
	vredsum.vs	v8, v8, v10
	vmv.x.s	a0, v8
	li	a1, 32
	vsetivli	zero, 1, e64, m1, ta, ma
	vsrl.vx	v8, v8, a1
	vmv.x.s	a1, v8
.LBB7_5:
	slli	a3, a2, 2
	lui	a2, %hi(w2)
	addi	a4, a2, %lo(w2)
	add	a2, a4, a3
	lui	a5, %hi(w1)
	addi	a5, a5, %lo(w1)
	add	a3, a3, a5
	addi	a6, a4, 812
.LBB7_6:                                # =>This Inner Loop Header: Depth=1
	lw	a5, 0(a3)
	lw	a4, 0(a2)
	mulh	a7, a4, a5
	mul	a4, a4, a5
	add	a0, a0, a4
	sltu	a4, a0, a4
	add	a1, a1, a7
	add	a1, a1, a4
	addi	a2, a2, 4
	addi	a3, a3, 4
	bne	a2, a6, .LBB7_6
# %bb.7:
	ret
.Lfunc_end7:
	.size	wide, .Lfunc_end7-wide
                                        # -- End function
	.p2align	1                               # -- Begin function choose
	.type	choose,@function
choose:                                 # @choose
# %bb.0:
	csrr	a5, vlenb
	srli	a0, a5, 3
	li	a1, 51
	bltu	a0, a1, .LBB8_2
# %bb.1:
	li	a6, 0
	j	.LBB8_4
.LBB8_2:
	li	a1, 252
	mul	a0, a0, a1
	andi	a6, a0, 200
	srli	a7, a5, 1
	lui	a0, %hi(w1)
	addi	a2, a0, %lo(w1)
	lui	a0, %hi(w2)
	addi	a3, a0, %lo(w2)
	lui	a0, %hi(w3)
	addi	a4, a0, %lo(w3)
	slli	a5, a5, 1
	lui	a0, 599186
	addi	a0, a0, 1171
	vsetvli	a1, zero, e32, m2, ta, mu
	mv	a1, a6
.LBB8_3:                                # =>This Inner Loop Header: Depth=1
	vl2re32.v	v8, (a2)
	vl2re32.v	v10, (a3)
	vmslt.vv	v12, v10, v8
	vmsle.vv	v13, v8, v10
	vand.vi	v14, v10, 1
	vmsne.vi	v16, v14, 0
	vmand.mm	v0, v13, v16
	vmulh.vx	v14, v10, a0
	vadd.vv	v14, v14, v10
	vsrl.vi	v18, v14, 31
	vsra.vi	v14, v14, 2
	vsub.vv	v10, v8, v10
	vmor.mm	v8, v12, v16
	vadd.vv	v10, v14, v18, v0.t
	vmv1r.v	v0, v8
	vse32.v	v10, (a4), v0.t
	add	a2, a2, a5
	add	a3, a3, a5
	sub	a1, a1, a7
	add	a4, a4, a5
	bnez	a1, .LBB8_3
.LBB8_4:
	slli	a2, a6, 2
	lui	a0, %hi(w3)
	addi	a0, a0, %lo(w3)
	add	a0, a0, a2
	lui	a1, %hi(w2)
	addi	a3, a1, %lo(w2)
	add	a1, a3, a2
	lui	a4, %hi(w1)
	addi	a4, a4, %lo(w1)
	add	a2, a2, a4
	addi	a3, a3, 812
	lui	a4, 599186
	addi	a6, a4, 1171
	j	.LBB8_8
.LBB8_5:                                #   in Loop: Header=BB8_8 Depth=1
	sub	a5, a4, a5
.LBB8_6:                                #   in Loop: Header=BB8_8 Depth=1
	sw	a5, 0(a0)
.LBB8_7:                                #   in Loop: Header=BB8_8 Depth=1
	addi	a0, a0, 4
	addi	a1, a1, 4
	addi	a2, a2, 4
	beq	a1, a3, .LBB8_11
.LBB8_8:                                # =>This Inner Loop Header: Depth=1
	lw	a4, 0(a2)
	lw	a5, 0(a1)
	blt	a5, a4, .LBB8_5
# %bb.9:                                #   in Loop: Header=BB8_8 Depth=1
	andi	a4, a5, 1
	beqz	a4, .LBB8_7
# %bb.10:                               #   in Loop: Header=BB8_8 Depth=1
	mulh	a4, a5, a6
	add	a4, a4, a5
	srli	a5, a4, 31
	srai	a4, a4, 2
	add	a5, a5, a4
	j	.LBB8_6
.LBB8_11:
	ret
.Lfunc_end8:
	.size	choose, .Lfunc_end8-choose
                                        # -- End function
	.p2align	1                               # -- Begin function divide
	.type	divide,@function
divide:                                 # @divide
# %bb.0:
	csrr	t0, vlenb
	srli	a0, t0, 3
	li	a1, 51
	bltu	a0, a1, .LBB9_2
# %bb.1:
	li	a6, 0
	j	.LBB9_4
.LBB9_2:
	li	a1, 252
	mul	a0, a0, a1
	andi	a6, a0, 200
	srli	a7, t0, 1
	slli	a2, t0, 1
	lui	a0, %hi(w1)
	addi	a4, a0, %lo(w1)
	lui	a0, %hi(w2)
	addi	a5, a0, %lo(w2)
	lui	a0, %hi(h1)
	addi	a1, a0, %lo(h1)
	lui	a0, %hi(w3)
	addi	a3, a0, %lo(w3)
	vsetvli	a0, zero, e32, m2, ta, ma
	mv	a0, a6
.LBB9_3:                                # =>This Inner Loop Header: Depth=1
	vl2re32.v	v8, (a5)
	vl2re32.v	v10, (a4)
	vl1re16.v	v12, (a1)
	vor.vi	v8, v8, 1
	vdiv.vv	v8, v10, v8
	vsetvli	zero, zero, e16, m1, ta, ma
	vor.vi	v12, v12, 1
	vsetvli	zero, zero, e32, m2, ta, ma
	vsext.vf2	v14, v12
	vrem.vv	v10, v10, v14
	vadd.vv	v8, v10, v8
	vs2r.v	v8, (a3)
	add	a4, a4, a2
	add	a5, a5, a2
	add	a1, a1, t0
	sub	a0, a0, a7
	add	a3, a3, a2
	bnez	a0, .LBB9_3
.LBB9_4:
	slli	a3, a6, 2
	lui	a0, %hi(w3)
	addi	a4, a0, %lo(w3)
	add	a1, a4, a3
	slli	a0, a6, 1
	lui	a2, %hi(h1)
	addi	a2, a2, %lo(h1)
	add	a0, a0, a2
	lui	a2, %hi(w2)
	addi	a2, a2, %lo(w2)
	add	a2, a2, a3
	lui	a5, %hi(w1)
	addi	a5, a5, %lo(w1)
	add	a3, a3, a5
	addi	a6, a4, 812
.LBB9_5:                                # =>This Inner Loop Header: Depth=1
	lw	a7, 0(a2)
	lw	a4, 0(a3)
	lh	t0, 0(a0)
	ori	a5, a7, 1
	div	a7, a4, a5
	ori	a5, t0, 1
	rem	a4, a4, a5
	add	a4, a4, a7
	sw	a4, 0(a1)
	addi	a1, a1, 4
	addi	a0, a0, 2
	addi	a2, a2, 4
	addi	a3, a3, 4
	bne	a1, a6, .LBB9_5
# %bb.6:
	ret
.Lfunc_end9:
	.size	divide, .Lfunc_end9-divide
                                        # -- End function
	.p2align	1                               # -- Begin function spread
	.type	spread,@function
spread:                                 # @spread
# %bb.0:
	csrr	a0, vlenb
	srli	a1, a0, 3
	li	a2, 51
	bltu	a1, a2, .LBB10_2
# %bb.1:
	li	a6, 0
	j	.LBB10_4
.LBB10_2:
	li	a2, 252
	mul	a1, a1, a2
	andi	a6, a1, 200
	srli	a7, a0, 1
	slli	a2, a0, 1
	li	a1, 6
	mul	t0, a0, a1
	lui	a0, %hi(w1)
	addi	a4, a0, %lo(w1)
	lui	a0, %hi(w2)
	addi	a5, a0, %lo(w2)
	lui	a0, %hi(w3)
	addi	a1, a0, %lo(w3)
	li	t1, 12
	vsetvli	a0, zero, e32, m2, ta, ma
	mv	a0, a6
.LBB10_3:                               # =>This Inner Loop Header: Depth=1
	vl2re32.v	v8, (a4)
	vl2re32.v	v10, (a5)
	vsse32.v	v8, (a1), t1
	addi	a3, a1, 4
	vsse32.v	v10, (a3), t1
	vxor.vv	v8, v10, v8
	addi	a3, a1, 8
	vsse32.v	v8, (a3), t1
	add	a4, a4, a2
	add	a5, a5, a2
	sub	a0, a0, a7
	add	a1, a1, t0
	bnez	a0, .LBB10_3
.LBB10_4:
	slli	a2, a6, 2
	lui	a0, %hi(w2)
	addi	a3, a0, %lo(w2)
	add	a1, a3, a2
	lui	a0, %hi(w1)
	addi	a0, a0, %lo(w1)
	add	a2, a2, a0
	li	a0, 12
	mul	a0, a6, a0
	lui	a4, %hi(w3)
	addi	a4, a4, %lo(w3)
	add	a0, a0, a4
	addi	a0, a0, 8
	addi	a3, a3, 812
.LBB10_5:                               # =>This Inner Loop Header: Depth=1
	lw	a4, 0(a2)
	lw	a5, 0(a1)
	sw	a4, -8(a0)
	sw	a5, -4(a0)
	xor	a4, a4, a5
	sw	a4, 0(a0)
	addi	a1, a1, 4
	addi	a2, a2, 4
	addi	a0, a0, 12
	bne	a1, a3, .LBB10_5
# %bb.6:
	ret
.Lfunc_end10:
	.size	spread, .Lfunc_end10-spread
                                        # -- End function
	.p2align	1                               # -- Begin function collect
	.type	collect,@function
collect:                                # @collect
# %bb.0:
	csrr	a2, vlenb
	srli	a0, a2, 3
	li	a1, 51
	bltu	a0, a1, .LBB11_2
# %bb.1:
	li	a6, 0
	li	a1, 0
	li	a2, 0
	li	a3, 0
	j	.LBB11_5
.LBB11_2:
	li	a1, 252
	mul	a0, a0, a1
	andi	a6, a0, 200
	srli	a1, a2, 1
	li	a3, 6
	mul	a0, a2, a3
	lui	a3, %hi(w3)
	addi	a2, a3, %lo(w3)
	vsetvli	a4, zero, e32, m2, ta, ma
	vmv.v.i	v8, 0
	li	a4, 12
	mv	a5, a6
	vmv.v.i	v12, 0
	vmv.v.i	v10, 0
.LBB11_3:                               # =>This Inner Loop Header: Depth=1
	vlse32.v	v14, (a2), a4
	addi	a3, a2, 4
	vlse32.v	v16, (a3), a4
	addi	a3, a2, 8
	vlse32.v	v18, (a3), a4
	vadd.vv	v10, v14, v10
	vxor.vv	v12, v16, v12
	vsra.vi	v14, v18, 3
	vadd.vv	v8, v14, v8
	sub	a5, a5, a1
	add	a2, a2, a0
	bnez	a5, .LBB11_3
# %bb.4:
	vmv.s.x	v14, zero
	vredsum.vs	v8, v8, v14
	vmv.x.s	a1, v8
	vredxor.vs	v8, v12, v14
	vmv.x.s	a2, v8
	vredsum.vs	v8, v10, v14
	vmv.x.s	a3, v8
.LBB11_5:
	li	a4, 12
	mul	a0, a6, a4
	lui	a4, %hi(w3)
	addi	a4, a4, %lo(w3)
	add	a0, a0, a4
	addi	a0, a0, 8
	addi	a4, a4, 2047
	addi	a6, a4, 397
.LBB11_6:                               # =>This Inner Loop Header: Depth=1
	lw	a7, -8(a0)
	lw	a4, -4(a0)
	lw	a5, 0(a0)
	add	a3, a3, a7
	xor	a2, a2, a4
	srai	a5, a5, 3
	addi	a0, a0, 12
	add	a1, a1, a5
	bne	a0, a6, .LBB11_6
# %bb.7:
	xor	a0, a2, a3
	xor	a0, a0, a1
	ret
.Lfunc_end11:
	.size	collect, .Lfunc_end11-collect
                                        # -- End function
	.p2align	1                               # -- Begin function lookup
	.type	lookup,@function
lookup:                                 # @lookup
# %bb.0:
	csrr	a2, vlenb
	srli	a0, a2, 3
	li	a1, 51
	bltu	a0, a1, .LBB12_2
# %bb.1:
	li	a6, 0
	li	a0, 0
	j	.LBB12_5
.LBB12_2:
	li	a1, 252
	mul	a0, a0, a1
	andi	a6, a0, 200
	lui	a0, %hi(b1)
	addi	a0, a0, %lo(b1)
	srli	a2, a2, 1
	vsetvli	a1, zero, e32, m2, ta, ma
	vmv.v.i	v8, 0
	li	a3, -53
	li	a4, 53
	lui	a1, %hi(w1)
	addi	a5, a1, %lo(w1)
	mv	a1, a6
.LBB12_3:                               # =>This Inner Loop Header: Depth=1
	vle8.v	v10, (a0)
	vsetvli	zero, zero, e8, mf2, ta, ma
	vmsltu.vx	v0, v10, a3
	vadd.vx	v11, v10, a4
	vmerge.vvm	v10, v11, v10, v0
	vsetvli	zero, zero, e16, m1, ta, ma
	vzext.vf2	v11, v10
	vsll.vi	v10, v11, 2
	vsetvli	zero, zero, e32, m2, ta, ma
	vluxei16.v	v12, (a5), v10
	vadd.vv	v8, v12, v8
	sub	a1, a1, a2
	add	a0, a0, a2
	bnez	a1, .LBB12_3
# %bb.4:
	vmv.s.x	v10, zero
	vredsum.vs	v8, v8, v10
	vmv.x.s	a0, v8
.LBB12_5:
	lui	a1, %hi(b1)
	addi	a2, a1, %lo(b1)
	add	a6, a6, a2
	lui	a1, %hi(w1)
	addi	a1, a1, %lo(w1)
	addi	a2, a2, 203
.LBB12_6:                               # =>This Inner Loop Header: Depth=1
	lbu	a3, 0(a6)
	andi	a4, a3, 255
	sltiu	a4, a4, 203
	addi	a4, a4, -1
	andi	a4, a4, 53
	add	a3, a3, a4
	andi	a3, a3, 255
	slli	a3, a3, 2
	add	a3, a3, a1
	lw	a3, 0(a3)
	addi	a6, a6, 1
	add	a0, a0, a3
	bne	a6, a2, .LBB12_6
# %bb.7:
	ret
.Lfunc_end12:
	.size	lookup, .Lfunc_end12-lookup
                                        # -- End function
	.p2align	1                               # -- Begin function longs
	.type	longs,@function
longs:                                  # @longs
# %bb.0:
	csrr	a4, vlenb
	srli	a0, a4, 3
	li	a1, 102
	bltu	a0, a1, .LBB13_2
# %bb.1:
	li	t1, 0
	j	.LBB13_4
.LBB13_2:
	li	a1, 254
	mul	a0, a0, a1
	andi	t1, a0, 200
	srli	a1, a4, 2
	vsetvli	a2, zero, e32, m1, ta, ma
	vid.v	v8
	lui	a2, %hi(d1)
	addi	a2, a2, %lo(d1)
	lui	a3, %hi(d2)
	addi	a3, a3, %lo(d2)
	slli	a4, a4, 1
	li	a6, 63
	li	a7, 5
	mv	a5, t1
.LBB13_3:                               # =>This Inner Loop Header: Depth=1
	vl2re64.v	v10, (a2)
	vand.vx	v9, v8, a6
	vsetvli	zero, zero, e64, m2, ta, ma
	vl2re64.v	v12, (a3)
	vzext.vf2	v14, v9
	vsll.vv	v10, v10, v14
	vsrl.vi	v12, v12, 7
	vmadd.vx	v12, a7, v10
	vs2r.v	v12, (a3)
	vsetvli	zero, zero, e32, m1, ta, ma
	vadd.vx	v8, v8, a1
	add	a2, a2, a4
	sub	a5, a5, a1
	add	a3, a3, a4
	bnez	a5, .LBB13_3
.LBB13_4:
	slli	a2, t1, 3
	lui	a1, %hi(d2)
	addi	a1, a1, %lo(d2)
	add	a1, a1, a2
	lui	a3, %hi(d1)
	addi	a3, a3, %lo(d1)
	add	a2, a2, a3
	li	a6, 5
	li	a7, 203
	j	.LBB13_7
.LBB13_5:                               #   in Loop: Header=BB13_7 Depth=1
	sll	t2, a0, a5
.LBB13_6:                               #   in Loop: Header=BB13_7 Depth=1
	sll	a0, a0, t1
	lw	a3, 4(a1)
	lw	a4, 0(a1)
	srai	a5, t0, 31
	and	t0, a5, a0
	slli	a5, a3, 25
	srli	a4, a4, 7
	or	a4, a4, a5
	srli	a0, a3, 7
	slli	a5, a4, 2
	add	a5, a5, a4
	slli	a3, a0, 2
	add	a0, a0, a3
	mulhu	a3, a4, a6
	add	a0, a0, a3
	add	a0, a0, t2
	add	t0, t0, a5
	sltu	a3, t0, a5
	add	a0, a0, a3
	sw	t0, 0(a1)
	sw	a0, 4(a1)
	addi	t1, t1, 1
	addi	a1, a1, 8
	addi	a2, a2, 8
	beq	t1, a7, .LBB13_9
.LBB13_7:                               # =>This Inner Loop Header: Depth=1
	lw	a0, 0(a2)
	andi	a5, t1, 63
	addi	t0, a5, -32
	bgez	t0, .LBB13_5
# %bb.8:                                #   in Loop: Header=BB13_7 Depth=1
	lw	a3, 4(a2)
	sll	a3, a3, t1
	not	a5, a5
	srli	a4, a0, 1
	srl	a5, a4, a5
	or	t2, a3, a5
	j	.LBB13_6
.LBB13_9:
	ret
.Lfunc_end13:
	.size	longs, .Lfunc_end13-longs
                                        # -- End function
	.p2align	1                               # -- Begin function largest
	.type	largest,@function
largest:                                # @largest
# %bb.0:
	csrr	a3, vlenb
	srli	a0, a3, 3
	li	a1, 51
	lui	a4, 524288
	bltu	a0, a1, .LBB14_2
# %bb.1:
	li	a0, 0
	addi	a1, a4, 1
	j	.LBB14_5
.LBB14_2:
	li	a1, 252
	mul	a0, a0, a1
	andi	a0, a0, 200
	srli	a1, a3, 1
	lui	a2, %hi(w1)
	addi	a2, a2, %lo(w1)
	slli	a3, a3, 1
	addi	a4, a4, 1
	vsetvli	a5, zero, e32, m2, ta, ma
	vmv.v.x	v8, a4
	mv	a4, a0
.LBB14_3:                               # =>This Inner Loop Header: Depth=1
	vl2re32.v	v10, (a2)
	vmax.vv	v8, v10, v8
	sub	a4, a4, a1
	add	a2, a2, a3
	bnez	a4, .LBB14_3
# %bb.4:
	vredmax.vs	v8, v8, v8
	vmv.x.s	a1, v8
.LBB14_5:
	slli	a0, a0, 2
	lui	a2, %hi(w1)
	addi	a3, a2, %lo(w1)
	add	a2, a3, a0
	addi	a3, a3, 812
	j	.LBB14_7
.LBB14_6:                               #   in Loop: Header=BB14_7 Depth=1
	addi	a2, a2, 4
	mv	a1, a0
	beq	a2, a3, .LBB14_9
.LBB14_7:                               # =>This Inner Loop Header: Depth=1
	lw	a0, 0(a2)
	blt	a1, a0, .LBB14_6
# %bb.8:                                #   in Loop: Header=BB14_7 Depth=1
	mv	a0, a1
	j	.LBB14_6
.LBB14_9:
	ret
.Lfunc_end14:
	.size	largest, .Lfunc_end14-largest
                                        # -- End function
	.p2align	1                               # -- Begin function backwards
	.type	backwards,@function
backwards:                              # @backwards
# %bb.0:
	lui	a0, %hi(w1)
	addi	a1, a0, %lo(w1)
	addi	a2, a1, 780
	vsetivli	zero, 8, e16, m1, ta, ma
	vle32.v	v8, (a2)
	vid.v	v10
	vrsub.vi	v10, v10, 7
	vsetvli	zero, zero, e32, m2, ta, ma
	addi	a2, a1, 748
	vle32.v	v12, (a2)
	vrgatherei16.vv	v14, v12, v10
	lui	a2, %hi(w3)
	addi	a2, a2, %lo(w3)
	addi	a3, a1, 716
	vle32.v	v12, (a3)
	addi	a3, a1, 684
	vle32.v	v16, (a3)
	addi	a3, a2, 32
	vse32.v	v14, (a3)
	vrgatherei16.vv	v14, v12, v10
	vrgatherei16.vv	v12, v16, v10
	addi	a3, a2, 64
	vse32.v	v14, (a3)
	addi	a3, a1, 652
	vle32.v	v14, (a3)
	addi	a3, a1, 620
	vle32.v	v16, (a3)
	addi	a3, a2, 96
	vse32.v	v12, (a3)
	vrgatherei16.vv	v12, v14, v10
	vrgatherei16.vv	v14, v16, v10
	addi	a3, a2, 128
	vse32.v	v12, (a3)
	addi	a3, a1, 588
	vle32.v	v12, (a3)
	addi	a3, a1, 556
	vle32.v	v16, (a3)
	addi	a3, a2, 160
	vse32.v	v14, (a3)
	vrgatherei16.vv	v14, v12, v10
	vrgatherei16.vv	v12, v16, v10
	addi	a3, a2, 192
	vse32.v	v14, (a3)
	addi	a3, a1, 524
	vle32.v	v14, (a3)
	addi	a3, a1, 492
	vle32.v	v16, (a3)
	addi	a3, a2, 224
	vse32.v	v12, (a3)
	vrgatherei16.vv	v12, v14, v10
	vrgatherei16.vv	v14, v16, v10
	addi	a3, a2, 256
	vse32.v	v12, (a3)
	addi	a3, a1, 460
	vle32.v	v12, (a3)
	addi	a3, a1, 428
	vle32.v	v16, (a3)
	addi	a3, a2, 288
	vse32.v	v14, (a3)
	vrgatherei16.vv	v14, v12, v10
	vrgatherei16.vv	v12, v16, v10
	addi	a3, a2, 320
	vse32.v	v14, (a3)
	addi	a3, a1, 396
	vle32.v	v14, (a3)
	addi	a3, a1, 364
	vle32.v	v16, (a3)
	addi	a3, a2, 352
	vse32.v	v12, (a3)
	vrgatherei16.vv	v12, v14, v10
	vrgatherei16.vv	v14, v16, v10
	addi	a3, a2, 384
	vse32.v	v12, (a3)
	addi	a3, a1, 332
	vle32.v	v12, (a3)
	addi	a3, a1, 300
	vle32.v	v16, (a3)
	addi	a3, a2, 416
	vse32.v	v14, (a3)
	vrgatherei16.vv	v14, v12, v10
	vrgatherei16.vv	v12, v16, v10
	addi	a3, a2, 448
	vse32.v	v14, (a3)
	addi	a3, a1, 268
	vle32.v	v14, (a3)
	addi	a3, a1, 236
	vle32.v	v16, (a3)
	addi	a3, a2, 480
	vse32.v	v12, (a3)
	vrgatherei16.vv	v12, v14, v10
	vrgatherei16.vv	v14, v16, v10
	addi	a3, a2, 512
	vse32.v	v12, (a3)
	addi	a3, a1, 204
	vle32.v	v12, (a3)
	addi	a3, a1, 172
	vle32.v	v16, (a3)
	addi	a3, a2, 544
	vse32.v	v14, (a3)
	vrgatherei16.vv	v14, v12, v10
	vrgatherei16.vv	v12, v16, v10
	addi	a3, a2, 576
	vse32.v	v14, (a3)
	addi	a3, a1, 140
	vle32.v	v14, (a3)
	addi	a3, a1, 108
	vle32.v	v16, (a3)
	addi	a3, a2, 608
	vse32.v	v12, (a3)
	vrgatherei16.vv	v12, v14, v10
	vrgatherei16.vv	v14, v16, v10
	addi	a3, a2, 640
	vse32.v	v12, (a3)
	addi	a3, a2, 672
	addi	a4, a1, 76
	vle32.v	v12, (a4)
	vse32.v	v14, (a3)
	addi	a3, a1, 44
	vle32.v	v14, (a3)
	vrgatherei16.vv	v16, v12, v10
	addi	a3, a2, 704
	vse32.v	v16, (a3)
	vrgatherei16.vv	v12, v14, v10
	addi	a3, a2, 736
	lw	a4, 40(a1)
	vse32.v	v12, (a3)
	lw	a3, 36(a1)
	lw	a5, 32(a1)
	sw	a4, 768(a2)
	lw	a4, 28(a1)
	sw	a3, 772(a2)
	sw	a5, 776(a2)
	lw	a3, 24(a1)
	sw	a4, 780(a2)
	lw	a4, 20(a1)
	lw	a5, 16(a1)
	sw	a3, 784(a2)
	lw	a3, 12(a1)
	sw	a4, 788(a2)
	sw	a5, 792(a2)
	vrgatherei16.vv	v12, v8, v10
	sw	a3, 796(a2)
	lw	a3, 8(a1)
	lw	a1, 4(a1)
	lw	a0, %lo(w1)(a0)
	vse32.v	v12, (a2)
	sw	a3, 800(a2)
	sw	a1, 804(a2)
	sw	a0, 808(a2)
	ret
.Lfunc_end15:
	.size	backwards, .Lfunc_end15-backwards
                                        # -- End function
	.p2align	1                               # -- Begin function length
	.type	length,@function
length:                                 # @length
# %bb.0:
	li	a0, 47
	ret
.Lfunc_end16:
	.size	length, .Lfunc_end16-length
                                        # -- End function
	.p2align	1                               # -- Begin function floats
	.type	floats,@function
floats:                                 # @floats
# %bb.0:
	csrr	a5, vlenb
	srli	a0, a5, 3
	li	a1, 51
	bltu	a0, a1, .LBB17_2
# %bb.1:
	li	a6, 0
	j	.LBB17_4
.LBB17_2:
	li	a1, 252
	mul	a0, a0, a1
	andi	a6, a0, 200
	srli	a1, a5, 1
	lui	a0, %hi(f1)
	addi	a2, a0, %lo(f1)
	lui	a0, %hi(f2)
	addi	a3, a0, %lo(f2)
	lui	a0, %hi(f3)
	addi	a4, a0, %lo(f3)
	slli	a5, a5, 1
	lui	a0, 260608
	fmv.w.x	fa5, a0
	lui	a0, 263168
	fmv.w.x	fa4, a0
	vsetvli	a0, zero, e32, m2, ta, ma
	mv	a0, a6
.LBB17_3:                               # =>This Inner Loop Header: Depth=1
	vl2re32.v	v8, (a2)
	vl2re32.v	v10, (a3)
	vfmul.vf	v12, v8, fa5
	vfadd.vf	v8, v8, fa4
	vfdiv.vv	v8, v10, v8
	vfadd.vv	v8, v12, v8
	vs2r.v	v8, (a4)
	add	a2, a2, a5
	add	a3, a3, a5
	sub	a0, a0, a1
	add	a4, a4, a5
	bnez	a0, .LBB17_3
.LBB17_4:
	slli	a2, a6, 2
	lui	a0, %hi(f3)
	addi	a3, a0, %lo(f3)
	add	a0, a3, a2
	lui	a1, %hi(f2)
	addi	a1, a1, %lo(f2)
	add	a1, a1, a2
	lui	a4, %hi(f1)
	addi	a4, a4, %lo(f1)
	add	a2, a2, a4
	lui	a4, 260608
	fmv.w.x	fa5, a4
	lui	a4, 263168
	fmv.w.x	fa4, a4
	addi	a3, a3, 812
.LBB17_5:                               # =>This Inner Loop Header: Depth=1
	flw	fa3, 0(a2)
	flw	fa2, 0(a1)
	fmul.s	fa1, fa3, fa5
	fadd.s	fa3, fa3, fa4
	fdiv.s	fa3, fa2, fa3
	fadd.s	fa3, fa1, fa3
	fsw	fa3, 0(a0)
	addi	a0, a0, 4
	addi	a1, a1, 4
	addi	a2, a2, 4
	bne	a0, a3, .LBB17_5
# %bb.6:
	ret
.Lfunc_end17:
	.size	floats, .Lfunc_end17-floats
                                        # -- End function
	.p2align	1                               # -- Begin function roots
	.type	roots,@function
roots:                                  # @roots
# %bb.0:
	addi	sp, sp, -32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	sw	s2, 16(sp)                      # 4-byte Folded Spill
	fsd	fs0, 8(sp)                      # 8-byte Folded Spill
	lui	a0, %hi(f3)
	addi	s0, a0, %lo(f3)
	lui	a0, %hi(f1)
	addi	s1, a0, %lo(f1)
	fmv.w.x	fs0, zero
	addi	s2, s0, 812
	j	.LBB18_3
.LBB18_1:                               #   in Loop: Header=BB18_3 Depth=1
	fneg.s	fa5, fa0
.LBB18_2:                               #   in Loop: Header=BB18_3 Depth=1
	fsw	fa5, 0(s0)
	addi	s0, s0, 4
	addi	s1, s1, 4
	beq	s0, s2, .LBB18_6
.LBB18_3:                               # =>This Inner Loop Header: Depth=1
	flw	fa0, 0(s1)
	flt.s	a0, fa0, fs0
	bnez	a0, .LBB18_1
# %bb.4:                                #   in Loop: Header=BB18_3 Depth=1
	fsqrt.s	fa5, fa0
	feq.s	a0, fa5, fa5
	bnez	a0, .LBB18_2
# %bb.5:                                #   in Loop: Header=BB18_3 Depth=1
	call	sqrtf
	fmv.s	fa5, fa0
	j	.LBB18_2
.LBB18_6:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	fld	fs0, 8(sp)                      # 8-byte Folded Reload
	addi	sp, sp, 32
	ret
.Lfunc_end18:
	.size	roots, .Lfunc_end18-roots
                                        # -- End function
	.p2align	1                               # -- Begin function ordered
	.type	ordered,@function
ordered:                                # @ordered
# %bb.0:
	csrr	a4, vlenb
	srli	a0, a4, 3
	li	a1, 102
	fcvt.d.w	fa0, zero
	bltu	a0, a1, .LBB19_2
# %bb.1:
	li	a6, 0
	j	.LBB19_5
.LBB19_2:
	li	a1, 254
	mul	a0, a0, a1
	andi	a6, a0, 200
	srli	a1, a4, 2
	vsetvli	a2, zero, e64, m1, ta, ma
	vmv.s.x	v8, zero
	lui	a2, %hi(g1)
	addi	a2, a2, %lo(g1)
	lui	a3, %hi(g2)
	addi	a3, a3, %lo(g2)
	slli	a4, a4, 1
	mv	a5, a6
.LBB19_3:                               # =>This Inner Loop Header: Depth=1
	vl2re64.v	v10, (a2)
	vl2re64.v	v12, (a3)
	vsetvli	a0, zero, e64, m2, ta, ma
	vfmul.vv	v10, v10, v12
	vfredosum.vs	v8, v10, v8
	add	a2, a2, a4
	sub	a5, a5, a1
	add	a3, a3, a4
	bnez	a5, .LBB19_3
# %bb.4:
	vfmv.f.s	fa0, v8
.LBB19_5:
	slli	a1, a6, 3
	lui	a0, %hi(g2)
	addi	a2, a0, %lo(g2)
	add	a0, a2, a1
	lui	a3, %hi(g1)
	addi	a3, a3, %lo(g1)
	add	a1, a1, a3
	addi	a2, a2, 1624
.LBB19_6:                               # =>This Inner Loop Header: Depth=1
	fld	fa5, 0(a1)
	fld	fa4, 0(a0)
	fmul.d	fa5, fa5, fa4
	fadd.d	fa0, fa0, fa5
	addi	a0, a0, 8
	addi	a1, a1, 8
	bne	a0, a2, .LBB19_6
# %bb.7:
	ret
.Lfunc_end19:
	.size	ordered, .Lfunc_end19-ordered
                                        # -- End function
	.p2align	1                               # -- Begin function convert
	.type	convert,@function
convert:                                # @convert
# %bb.0:
	csrr	t1, vlenb
	srli	a0, t1, 3
	li	a1, 102
	bltu	a0, a1, .LBB20_2
# %bb.1:
	li	a6, 0
	j	.LBB20_4
.LBB20_2:
	li	a1, 254
	mul	a0, a0, a1
	andi	a6, a0, 200
	srli	a7, t1, 2
	slli	t0, t1, 1
	lui	a0, %hi(f1)
	addi	t3, a0, %lo(f1)
	lui	a0, %hi(w3)
	addi	t4, a0, %lo(w3)
	lui	a0, %hi(f2)
	addi	a1, a0, %lo(f2)
	lui	a0, %hi(w1)
	addi	a2, a0, %lo(w1)
	lui	a0, %hi(g2)
	addi	a3, a0, %lo(g2)
	lui	a0, %hi(h3)
	addi	a0, a0, %lo(h3)
	srli	t2, t1, 1
	mv	a4, a6
.LBB20_3:                               # =>This Inner Loop Header: Depth=1
	vl1re32.v	v8, (t3)
	vsetvli	a5, zero, e32, m1, ta, ma
	vl1re32.v	v9, (a2)
	vl1re32.v	v10, (a1)
	vfcvt.rtz.x.f.v	v8, v8
	vs1r.v	v8, (t4)
	vfcvt.f.x.v	v8, v9
	vfadd.vv	v8, v10, v8
	vfwcvt.f.f.v	v12, v8
	vs2r.v	v12, (a3)
	vfcvt.rtz.x.f.v	v8, v10
	vsetvli	zero, zero, e16, mf2, ta, ma
	vnsrl.wi	v8, v8, 0
	vse16.v	v8, (a0)
	add	t3, t3, t1
	add	t4, t4, t1
	add	a1, a1, t1
	add	a2, a2, t1
	add	a3, a3, t0
	sub	a4, a4, a7
	add	a0, a0, t2
	bnez	a4, .LBB20_3
.LBB20_4:
	slli	a1, a6, 1
	lui	a0, %hi(h3)
	addi	a7, a0, %lo(h3)
	add	a1, a1, a7
	slli	a2, a6, 3
	lui	a0, %hi(g2)
	addi	a0, a0, %lo(g2)
	add	t0, a0, a2
	slli	a6, a6, 2
	lui	a0, %hi(w1)
	addi	a0, a0, %lo(w1)
	add	a0, a0, a6
	lui	a3, %hi(f2)
	addi	a3, a3, %lo(f2)
	add	a3, a3, a6
	lui	a4, %hi(w3)
	addi	a4, a4, %lo(w3)
	add	a4, a4, a6
	lui	a5, %hi(f1)
	addi	a5, a5, %lo(f1)
	add	a5, a5, a6
	addi	a6, a7, 406
.LBB20_5:                               # =>This Inner Loop Header: Depth=1
	flw	fa5, 0(a5)
	lw	a7, 0(a0)
	flw	fa4, 0(a3)
	fcvt.w.s	a2, fa5, rtz
	sw	a2, 0(a4)
	fcvt.s.w	fa5, a7
	fadd.s	fa5, fa4, fa5
	fcvt.d.s	fa5, fa5
	fsd	fa5, 0(t0)
	fcvt.w.s	a2, fa4, rtz
	sh	a2, 0(a1)
	addi	a1, a1, 2
	addi	t0, t0, 8
	addi	a0, a0, 4
	addi	a3, a3, 4
	addi	a4, a4, 4
	addi	a5, a5, 4
	bne	a1, a6, .LBB20_5
# %bb.6:
	ret
.Lfunc_end20:
	.size	convert, .Lfunc_end20-convert
                                        # -- End function
	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"bytes"
	.size	.L.str, 6

	.type	b3,@object                      # @b3
	.local	b3
	.comm	b3,203,1
	.type	.L.str.1,@object                # @.str.1
.L.str.1:
	.asciz	"average"
	.size	.L.str.1, 8

	.type	.L.str.2,@object                # @.str.2
.L.str.2:
	.asciz	"halves"
	.size	.L.str.2, 7

	.type	h3,@object                      # @h3
	.local	h3
	.comm	h3,406,2
	.type	.L.str.3,@object                # @.str.3
.L.str.3:
	.asciz	"dot"
	.size	.L.str.3, 4

	.type	.L.str.4,@object                # @.str.4
.L.str.4:
	.asciz	"wide"
	.size	.L.str.4, 5

	.type	.L.str.5,@object                # @.str.5
.L.str.5:
	.asciz	"choose"
	.size	.L.str.5, 7

	.type	w3,@object                      # @w3
	.local	w3
	.comm	w3,2436,32
	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"divide"
	.size	.L.str.6, 7

	.type	.L.str.7,@object                # @.str.7
.L.str.7:
	.asciz	"spread"
	.size	.L.str.7, 7

	.type	.L.str.8,@object                # @.str.8
.L.str.8:
	.asciz	"collect"
	.size	.L.str.8, 8

	.type	.L.str.9,@object                # @.str.9
.L.str.9:
	.asciz	"lookup"
	.size	.L.str.9, 7

	.type	.L.str.10,@object               # @.str.10
.L.str.10:
	.asciz	"longs"
	.size	.L.str.10, 6

	.type	d2,@object                      # @d2
	.local	d2
	.comm	d2,1624,8
	.type	.L.str.11,@object               # @.str.11
.L.str.11:
	.asciz	"largest"
	.size	.L.str.11, 8

	.type	.L.str.12,@object               # @.str.12
.L.str.12:
	.asciz	"backwards"
	.size	.L.str.12, 10

	.type	.L.str.13,@object               # @.str.13
.L.str.13:
	.asciz	"length"
	.size	.L.str.13, 7

	.type	.L.str.15,@object               # @.str.15
.L.str.15:
	.asciz	"floats"
	.size	.L.str.15, 7

	.type	f3,@object                      # @f3
	.local	f3
	.comm	f3,812,4
	.type	.L.str.16,@object               # @.str.16
.L.str.16:
	.asciz	"roots"
	.size	.L.str.16, 6

	.type	.L.str.17,@object               # @.str.17
.L.str.17:
	.asciz	"ordered"
	.size	.L.str.17, 8

	.type	.L.str.18,@object               # @.str.18
.L.str.18:
	.asciz	"convert"
	.size	.L.str.18, 8

	.type	g2,@object                      # @g2
	.local	g2
	.comm	g2,1624,8
	.type	b1,@object                      # @b1
	.local	b1
	.comm	b1,203,1
	.type	b2,@object                      # @b2
	.local	b2
	.comm	b2,203,1
	.type	h1,@object                      # @h1
	.local	h1
	.comm	h1,406,2
	.type	h2,@object                      # @h2
	.local	h2
	.comm	h2,406,2
	.type	w1,@object                      # @w1
	.local	w1
	.comm	w1,812,4
	.type	w2,@object                      # @w2
	.local	w2
	.comm	w2,812,4
	.type	d1,@object                      # @d1
	.local	d1
	.comm	d1,1624,8
	.type	f1,@object                      # @f1
	.local	f1
	.comm	f1,812,4
	.type	f2,@object                      # @f2
	.local	f2
	.comm	f2,812,4
	.type	g1,@object                      # @g1
	.local	g1
	.comm	g1,1624,8
	.type	seed,@object                    # @seed
	.section	.sdata,"aw",@progbits
	.p2align	2, 0x0
seed:
	.word	12345                           # 0x3039
	.size	seed, 4

	.type	.L.str.19,@object               # @.str.19
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.19:
	.asciz	"0123456789abcdef"
	.size	.L.str.19, 17

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
