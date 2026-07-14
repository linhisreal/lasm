	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_v1p0_zicsr2p0_zifencei2p0_zve32f1p0_zve32x1p0_zve64d1p0_zve64f1p0_zve64x1p0_zvl128b1p0_zvl32b1p0_zvl64b1p0"
	.file	"loops.c"
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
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
	fsd	fa0, 0(sp)
	mv	a0, sp
	addi	a2, sp, 8
	lui	a1, 528842
	addi	a1, a1, -571
.LBB0_21:                               # =>This Inner Loop Header: Depth=1
	lbu	a3, 0(a0)
	xor	a1, a1, a3
	addi	a0, a0, 1
	mul	a1, a1, s0
	bne	a0, a2, .LBB0_21
# %bb.22:
	lui	a0, %hi(.L.str.17)
	addi	a0, a0, %lo(.L.str.17)
	call	hex
	call	convert
	lui	a0, %hi(w3)
	addi	a1, a0, %lo(w3)
	lui	a0, 528842
	addi	a0, a0, -571
	addi	a2, a1, 2047
	addi	a2, a2, 389
.LBB0_23:                               # =>This Inner Loop Header: Depth=1
	lbu	a3, 0(a1)
	xor	a0, a0, a3
	addi	a1, a1, 1
	mul	a0, a0, s0
	bne	a1, a2, .LBB0_23
# %bb.24:
	lui	a1, %hi(g2)
	addi	a2, a1, %lo(g2)
	lui	a1, 528842
	addi	a1, a1, -571
	addi	a3, a2, 1624
.LBB0_25:                               # =>This Inner Loop Header: Depth=1
	lbu	a4, 0(a2)
	xor	a1, a1, a4
	addi	a2, a2, 1
	mul	a1, a1, s0
	bne	a2, a3, .LBB0_25
# %bb.26:
	lui	a2, %hi(h3)
	addi	a2, a2, %lo(h3)
	lui	a3, 528842
	addi	a3, a3, -571
	addi	a4, a2, 406
.LBB0_27:                               # =>This Inner Loop Header: Depth=1
	lbu	a5, 0(a2)
	xor	a3, a3, a5
	addi	a2, a2, 1
	mul	a3, a3, s0
	bne	a2, a4, .LBB0_27
# %bb.28:
	xor	a0, a0, a1
	xor	a1, a0, a3
	lui	a0, %hi(.L.str.18)
	addi	a0, a0, %lo(.L.str.18)
	call	hex
	li	a0, 0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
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
	addi	sp, sp, -16
	csrr	a0, vlenb
	slli	a0, a0, 3
	sub	sp, sp, a0
	li	a2, 0
	csrr	a1, vlenb
	slli	a1, a1, 1
	neg	a0, a1
	addi	a3, a1, 202
	and	t0, a3, a0
	vsetvli	a3, zero, e32, m8, ta, ma
	vid.v	v8
	addi	a0, sp, 16
	vs8r.v	v8, (a0)                        # Unknown-size Folded Spill
	li	a6, 203
	lui	a3, %hi(b1)
	addi	a4, a3, %lo(b1)
	lui	a3, %hi(b2)
	addi	a5, a3, %lo(b2)
	li	a7, 255
	lui	a3, %hi(b3)
	addi	a3, a3, %lo(b3)
.LBB2_1:                                # =>This Inner Loop Header: Depth=1
	vsetvli	zero, zero, e32, m8, ta, ma
	addi	a0, sp, 16
	vl8r.v	v8, (a0)                        # Unknown-size Folded Reload
	vsaddu.vx	v16, v8, a2
	vmsltu.vx	v0, v16, a6
	add	a0, a4, a2
	vle8.v	v16, (a0), v0.t
	add	a0, a5, a2
	vle8.v	v18, (a0), v0.t
	vzext.vf4	v24, v16
	vzext.vf4	v8, v18
	vadd.vv	v8, v8, v24
	vminu.vx	v8, v8, a7
	vsetvli	zero, zero, e16, m4, ta, ma
	vnsrl.wi	v16, v8, 0
	vsetvli	zero, zero, e8, m2, ta, ma
	vnsrl.wi	v8, v16, 0
	add	a0, a3, a2
	add	a2, a2, a1
	vse8.v	v8, (a0), v0.t
	bne	t0, a2, .LBB2_1
# %bb.2:
	csrr	a0, vlenb
	slli	a0, a0, 3
	add	sp, sp, a0
	addi	sp, sp, 16
	ret
.Lfunc_end2:
	.size	bytes, .Lfunc_end2-bytes
                                        # -- End function
	.p2align	1                               # -- Begin function hex
	.type	hex,@function
hex:                                    # @hex
# %bb.0:
	addi	sp, sp, -32
	lbu	a2, 0(a0)
	beqz	a2, .LBB3_3
# %bb.1:
	li	a5, 0
	addi	a0, a0, 1
	mv	a4, sp
.LBB3_2:                                # =>This Inner Loop Header: Depth=1
	add	a3, a4, a5
	sb	a2, 0(a3)
	add	a2, a0, a5
	lbu	a2, 0(a2)
	addi	a3, a5, 1
	mv	a5, a3
	bnez	a2, .LBB3_2
	j	.LBB3_4
.LBB3_3:
	li	a3, 0
.LBB3_4:
	mv	a0, sp
	add	a0, a0, a3
	li	a2, 32
	sb	a2, 0(a0)
	addi	a6, a3, 9
	li	a2, -2
	sub	a2, a2, a3
	addi	a3, a0, 1
	li	a4, 28
	lui	a0, %hi(.L.str.19)
	addi	a5, a0, %lo(.L.str.19)
	li	a7, -4
.LBB3_5:                                # =>This Inner Loop Header: Depth=1
	srl	a0, a1, a4
	andi	a0, a0, 15
	add	a0, a0, a5
	lbu	a0, 0(a0)
	sb	a0, 0(a3)
	addi	a4, a4, -4
	addi	a2, a2, -1
	addi	a3, a3, 1
	bne	a4, a7, .LBB3_5
# %bb.6:
	neg	a2, a2
	mv	a0, sp
	add	a0, a0, a6
	li	a1, 10
	sb	a1, 0(a0)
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
	li	a2, 0
	csrr	a1, vlenb
	slli	a1, a1, 1
	neg	a0, a1
	addi	a3, a1, 197
	and	a7, a3, a0
	vsetvli	a3, zero, e32, m8, ta, ma
	vid.v	v8
	li	a6, 198
	lui	a3, %hi(b1)
	addi	a4, a3, %lo(b1)
	lui	a3, %hi(b2)
	addi	a5, a3, %lo(b2)
	lui	a3, %hi(b3)
	addi	a3, a3, %lo(b3)
	csrwi	vxrm, 0
.LBB4_1:                                # =>This Inner Loop Header: Depth=1
	vsetvli	zero, zero, e32, m8, ta, ma
	vsaddu.vx	v16, v8, a2
	vmsltu.vx	v0, v16, a6
	add	a0, a4, a2
	vle8.v	v16, (a0), v0.t
	add	a0, a5, a2
	vle8.v	v18, (a0), v0.t
	vsetvli	zero, zero, e8, m2, ta, ma
	vaaddu.vv	v16, v16, v18
	add	a0, a3, a2
	add	a2, a2, a1
	vse8.v	v16, (a0), v0.t
	bne	a7, a2, .LBB4_1
# %bb.2:
	ret
.Lfunc_end4:
	.size	average, .Lfunc_end4-average
                                        # -- End function
	.p2align	1                               # -- Begin function halves
	.type	halves,@function
halves:                                 # @halves
# %bb.0:
	li	a0, 0
	csrr	t0, vlenb
	neg	a1, t0
	addi	a3, t0, 202
	and	a6, a3, a1
	lui	a1, %hi(h1)
	addi	a3, a1, %lo(h1)
	lui	a1, %hi(h2)
	addi	a4, a1, %lo(h2)
	lui	a1, %hi(h3)
	addi	a5, a1, %lo(h3)
	slli	a1, t0, 1
	vsetvli	a2, zero, e32, m4, ta, ma
	vid.v	v8
	li	a7, 203
.LBB5_1:                                # =>This Inner Loop Header: Depth=1
	vsetvli	zero, zero, e32, m4, ta, ma
	vsaddu.vx	v12, v8, a0
	vmsltu.vx	v0, v12, a7
	vle16.v	v12, (a3), v0.t
	vle16.v	v14, (a4), v0.t
	vsetvli	zero, zero, e16, m2, ta, ma
	vwmul.vv	v16, v14, v12
	vnsrl.wi	v12, v16, 15
	vse16.v	v12, (a5), v0.t
	add	a0, a0, t0
	add	a3, a3, a1
	add	a4, a4, a1
	add	a5, a5, a1
	bne	a6, a0, .LBB5_1
# %bb.2:
	ret
.Lfunc_end5:
	.size	halves, .Lfunc_end5-halves
                                        # -- End function
	.p2align	1                               # -- Begin function dot
	.type	dot,@function
dot:                                    # @dot
# %bb.0:
	li	a0, 0
	csrr	a1, vlenb
	srli	a2, a1, 1
	neg	a3, a2
	addi	a4, a2, 202
	and	a7, a4, a3
	lui	a4, %hi(h1)
	addi	a4, a4, %lo(h1)
	lui	a5, %hi(h2)
	addi	a5, a5, %lo(h2)
	vsetvli	a3, zero, e32, m2, ta, ma
	vmv.v.i	v8, 0
	vid.v	v10
	li	a6, 203
.LBB6_1:                                # =>This Inner Loop Header: Depth=1
	vsetvli	zero, zero, e32, m2, ta, ma
	vsaddu.vx	v12, v10, a0
	vmsltu.vx	v0, v12, a6
	vle16.v	v14, (a4), v0.t
	vle16.v	v15, (a5), v0.t
	vmv2r.v	v12, v8
	vsetvli	zero, zero, e16, m1, ta, ma
	vwmacc.vv	v8, v15, v14
	add	a0, a0, a2
	add	a4, a4, a1
	add	a5, a5, a1
	bne	a7, a0, .LBB6_1
# %bb.2:
	vsetvli	zero, zero, e32, m2, ta, ma
	vmerge.vvm	v8, v12, v8, v0
	vmv.s.x	v10, zero
	vredsum.vs	v8, v8, v10
	vmv.x.s	a0, v8
	ret
.Lfunc_end6:
	.size	dot, .Lfunc_end6-dot
                                        # -- End function
	.p2align	1                               # -- Begin function wide
	.type	wide,@function
wide:                                   # @wide
# %bb.0:
	li	a0, 0
	csrr	a1, vlenb
	srli	a2, a1, 2
	neg	a3, a2
	addi	a4, a2, 202
	and	a7, a4, a3
	lui	a4, %hi(w1)
	addi	a4, a4, %lo(w1)
	lui	a5, %hi(w2)
	addi	a5, a5, %lo(w2)
	vsetvli	a3, zero, e64, m2, ta, ma
	vmv.v.i	v8, 0
	vsetvli	zero, zero, e32, m1, ta, ma
	vid.v	v10
	li	a6, 203
.LBB7_1:                                # =>This Inner Loop Header: Depth=1
	vsaddu.vx	v11, v10, a0
	vmsltu.vx	v0, v11, a6
	vle32.v	v11, (a4), v0.t
	vle32.v	v14, (a5), v0.t
	vmv2r.v	v12, v8
	vwmacc.vv	v8, v14, v11
	add	a0, a0, a2
	add	a4, a4, a1
	add	a5, a5, a1
	bne	a7, a0, .LBB7_1
# %bb.2:
	vsetvli	zero, zero, e64, m2, ta, ma
	vmerge.vvm	v8, v12, v8, v0
	vmv.s.x	v10, zero
	vredsum.vs	v8, v8, v10
	vmv.x.s	a0, v8
	li	a1, 32
	vsetivli	zero, 1, e64, m1, ta, ma
	vsrl.vx	v8, v8, a1
	vmv.x.s	a1, v8
	ret
.Lfunc_end7:
	.size	wide, .Lfunc_end7-wide
                                        # -- End function
	.p2align	1                               # -- Begin function choose
	.type	choose,@function
choose:                                 # @choose
# %bb.0:
	li	a0, 0
	csrr	a2, vlenb
	srli	t0, a2, 1
	neg	a1, t0
	addi	a3, t0, 202
	and	a6, a3, a1
	lui	a1, %hi(w1)
	addi	a3, a1, %lo(w1)
	lui	a1, %hi(w2)
	addi	a4, a1, %lo(w2)
	lui	a1, %hi(w3)
	addi	a5, a1, %lo(w3)
	slli	a2, a2, 1
	vsetvli	a1, zero, e32, m2, ta, ma
	vid.v	v10
	li	a7, 203
	vmv.v.x	v12, a7
	lui	a1, 599186
	addi	a1, a1, 1171
.LBB8_1:                                # =>This Inner Loop Header: Depth=1
	vsetvli	zero, zero, e32, m2, ta, ma
	vsaddu.vx	v8, v10, a0
	vmsltu.vx	v0, v8, a7
	vle32.v	v14, (a3), v0.t
	vle32.v	v16, (a4), v0.t
	vmsleu.vv	v18, v12, v8
	vmslt.vv	v9, v16, v14
	vmsle.vv	v8, v14, v16
	vmand.mm	v8, v0, v8
	vand.vi	v20, v16, 1
	vmsne.vi	v19, v20, 0
	vmand.mm	v8, v8, v19
	vmulh.vx	v20, v16, a1
	vadd.vv	v20, v20, v16
	vsrl.vi	v22, v20, 31
	vsra.vi	v20, v20, 2
	vsub.vv	v14, v14, v16
	vmor.mm	v9, v8, v9
	vmand.mm	v9, v9, v0
	vmand.mm	v16, v8, v18
	vmor.mm	v9, v9, v16
	vsetvli	zero, zero, e32, m2, ta, mu
	vmv1r.v	v0, v8
	vadd.vv	v14, v20, v22, v0.t
	vmv1r.v	v0, v9
	vse32.v	v14, (a5), v0.t
	add	a0, a0, t0
	add	a3, a3, a2
	add	a4, a4, a2
	add	a5, a5, a2
	bne	a6, a0, .LBB8_1
# %bb.2:
	ret
.Lfunc_end8:
	.size	choose, .Lfunc_end8-choose
                                        # -- End function
	.p2align	1                               # -- Begin function divide
	.type	divide,@function
divide:                                 # @divide
# %bb.0:
	li	a0, 0
	csrr	a7, vlenb
	srli	t0, a7, 1
	neg	a1, t0
	addi	a2, t0, 202
	and	a6, a2, a1
	slli	t2, a7, 1
	lui	a1, %hi(w1)
	addi	a5, a1, %lo(w1)
	lui	a1, %hi(w2)
	addi	a4, a1, %lo(w2)
	lui	a1, %hi(h1)
	addi	a3, a1, %lo(h1)
	lui	a1, %hi(w3)
	addi	a1, a1, %lo(w3)
	vsetvli	a2, zero, e32, m2, ta, ma
	vid.v	v8
	li	t1, 203
	vmv.v.i	v10, 1
.LBB9_1:                                # =>This Inner Loop Header: Depth=1
	vsetvli	zero, zero, e32, m2, ta, ma
	vsaddu.vx	v12, v8, a0
	vmsltu.vx	v0, v12, t1
	vle32.v	v12, (a5), v0.t
	vle32.v	v14, (a4), v0.t
	vsetvli	zero, zero, e32, m2, ta, mu
	vmv2r.v	v16, v10
	vor.vi	v16, v14, 1, v0.t
	vdiv.vv	v14, v12, v16
	vsetvli	zero, zero, e16, m1, ta, ma
	vle16.v	v16, (a3), v0.t
	vor.vi	v16, v16, 1
	vsetvli	zero, zero, e32, m2, ta, mu
	vmv2r.v	v18, v10
	vsext.vf2	v18, v16, v0.t
	vrem.vv	v12, v12, v18
	vadd.vv	v12, v12, v14
	vse32.v	v12, (a1), v0.t
	add	a0, a0, t0
	add	a5, a5, t2
	add	a4, a4, t2
	add	a3, a3, a7
	add	a1, a1, t2
	bne	a6, a0, .LBB9_1
# %bb.2:
	ret
.Lfunc_end9:
	.size	divide, .Lfunc_end9-divide
                                        # -- End function
	.p2align	1                               # -- Begin function spread
	.type	spread,@function
spread:                                 # @spread
# %bb.0:
	li	a0, 0
	csrr	a1, vlenb
	srli	a7, a1, 1
	neg	a2, a7
	addi	a3, a7, 202
	and	a6, a3, a2
	slli	t2, a1, 1
	li	a3, 6
	mul	t1, a1, a3
	lui	a1, %hi(w1)
	addi	a5, a1, %lo(w1)
	lui	a1, %hi(w2)
	addi	a3, a1, %lo(w2)
	lui	a1, %hi(w3)
	addi	a2, a1, %lo(w3)
	vsetvli	a1, zero, e32, m2, ta, ma
	vid.v	v8
	li	t0, 203
	li	a1, 12
.LBB10_1:                               # =>This Inner Loop Header: Depth=1
	vsaddu.vx	v10, v8, a0
	vmsltu.vx	v0, v10, t0
	vle32.v	v10, (a5), v0.t
	vsse32.v	v10, (a2), a1, v0.t
	vle32.v	v12, (a3), v0.t
	addi	a4, a2, 4
	vsse32.v	v12, (a4), a1, v0.t
	vxor.vv	v10, v12, v10
	addi	a4, a2, 8
	vsse32.v	v10, (a4), a1, v0.t
	add	a0, a0, a7
	add	a5, a5, t2
	add	a3, a3, t2
	add	a2, a2, t1
	bne	a6, a0, .LBB10_1
# %bb.2:
	ret
.Lfunc_end10:
	.size	spread, .Lfunc_end10-spread
                                        # -- End function
	.p2align	1                               # -- Begin function collect
	.type	collect,@function
collect:                                # @collect
# %bb.0:
	li	a0, 0
	csrr	a3, vlenb
	srli	a1, a3, 1
	neg	a2, a1
	addi	a4, a1, 202
	and	a7, a4, a2
	li	a4, 6
	mul	a2, a3, a4
	lui	a4, %hi(w3)
	addi	a3, a4, %lo(w3)
	vsetvli	a5, zero, e32, m2, ta, ma
	vmv.v.i	v8, 0
	vid.v	v10
	li	a6, 203
	li	a5, 12
	vmv.v.i	v12, 0
	vmv.v.i	v14, 0
.LBB11_1:                               # =>This Inner Loop Header: Depth=1
	vsaddu.vx	v16, v10, a0
	vmsltu.vx	v0, v16, a6
	vlse32.v	v22, (a3), a5, v0.t
	addi	a4, a3, 4
	vlse32.v	v24, (a4), a5, v0.t
	addi	a4, a3, 8
	vlse32.v	v26, (a4), a5, v0.t
	vmv2r.v	v20, v14
	vmv2r.v	v18, v12
	vmv2r.v	v16, v8
	vadd.vv	v14, v22, v14
	vxor.vv	v12, v24, v12
	vsra.vi	v8, v26, 3
	vadd.vv	v8, v8, v16
	add	a0, a0, a1
	add	a3, a3, a2
	bne	a7, a0, .LBB11_1
# %bb.2:
	vmerge.vvm	v10, v20, v14, v0
	vmerge.vvm	v12, v18, v12, v0
	vmerge.vvm	v8, v16, v8, v0
	vmv.s.x	v14, zero
	vredsum.vs	v8, v8, v14
	vmv.x.s	a0, v8
	vredsum.vs	v8, v10, v14
	vredxor.vs	v8, v12, v8
	vmv.x.s	a1, v8
	xor	a0, a0, a1
	ret
.Lfunc_end11:
	.size	collect, .Lfunc_end11-collect
                                        # -- End function
	.p2align	1                               # -- Begin function lookup
	.type	lookup,@function
lookup:                                 # @lookup
# %bb.0:
	li	a0, 0
	csrr	a1, vlenb
	srli	a1, a1, 1
	neg	a2, a1
	addi	a3, a1, 202
	and	a2, a2, a3
	vsetvli	a3, zero, e32, m2, ta, ma
	vmv.v.i	v10, 0
	vid.v	v12
	li	a6, 203
	lui	a3, %hi(b1)
	addi	a3, a3, %lo(b1)
	li	a7, -53
	li	t0, 53
	lui	a5, %hi(w1)
	addi	a5, a5, %lo(w1)
.LBB12_1:                               # =>This Inner Loop Header: Depth=1
	vsaddu.vx	v14, v12, a0
	vmsltu.vx	v8, v14, a6
	add	a4, a3, a0
	vmv1r.v	v0, v8
	vle8.v	v9, (a4), v0.t
	vsetvli	zero, zero, e8, mf2, ta, ma
	vmsltu.vx	v0, v9, a7
	vadd.vx	v14, v9, t0
	vmerge.vvm	v9, v14, v9, v0
	vsetvli	zero, zero, e16, m1, ta, ma
	vzext.vf2	v14, v9
	vsll.vi	v9, v14, 2
	vsetvli	zero, zero, e32, m2, ta, ma
	vmv1r.v	v0, v8
	vluxei16.v	v16, (a5), v9, v0.t
	vmv2r.v	v14, v10
	add	a0, a0, a1
	vadd.vv	v10, v16, v10
	bne	a2, a0, .LBB12_1
# %bb.2:
	vmv1r.v	v0, v8
	vmerge.vvm	v8, v14, v10, v0
	vmv.s.x	v10, zero
	vredsum.vs	v8, v8, v10
	vmv.x.s	a0, v8
	ret
.Lfunc_end12:
	.size	lookup, .Lfunc_end12-lookup
                                        # -- End function
	.p2align	1                               # -- Begin function longs
	.type	longs,@function
longs:                                  # @longs
# %bb.0:
	li	a0, 0
	csrr	a5, vlenb
	srli	a1, a5, 2
	neg	a2, a1
	addi	a3, a1, 202
	and	a2, a2, a3
	vsetvli	a3, zero, e32, m1, ta, ma
	vid.v	v8
	lui	a3, %hi(d1)
	addi	a3, a3, %lo(d1)
	lui	a4, %hi(d2)
	addi	a4, a4, %lo(d2)
	slli	a5, a5, 1
	li	a6, 203
	li	a7, 63
	li	t0, 5
	vmv.v.v	v9, v8
.LBB13_1:                               # =>This Inner Loop Header: Depth=1
	vsaddu.vx	v10, v8, a0
	vmsltu.vx	v0, v10, a6
	vle64.v	v10, (a3), v0.t
	vand.vx	v12, v9, a7
	vsetvli	zero, zero, e64, m2, ta, ma
	vle64.v	v14, (a4), v0.t
	vzext.vf2	v16, v12
	vsll.vv	v10, v10, v16
	vsrl.vi	v12, v14, 7
	vmadd.vx	v12, t0, v10
	vse64.v	v12, (a4), v0.t
	add	a0, a0, a1
	vsetvli	zero, zero, e32, m1, ta, ma
	vadd.vx	v9, v9, a1
	add	a3, a3, a5
	add	a4, a4, a5
	bne	a2, a0, .LBB13_1
# %bb.2:
	ret
.Lfunc_end13:
	.size	longs, .Lfunc_end13-longs
                                        # -- End function
	.p2align	1                               # -- Begin function largest
	.type	largest,@function
largest:                                # @largest
# %bb.0:
	li	a0, 0
	csrr	a4, vlenb
	srli	a1, a4, 1
	neg	a2, a1
	addi	a3, a1, 202
	and	a2, a2, a3
	lui	a3, %hi(w1)
	addi	a3, a3, %lo(w1)
	slli	a4, a4, 1
	lui	a5, 524288
	addi	a6, a5, 1
	vsetvli	a5, zero, e32, m2, ta, ma
	vmv.v.x	v8, a6
	vid.v	v10
	li	a5, 203
.LBB14_1:                               # =>This Inner Loop Header: Depth=1
	vsaddu.vx	v12, v10, a0
	vmsltu.vx	v0, v12, a5
	vle32.v	v14, (a3), v0.t
	vmv2r.v	v12, v8
	vmax.vv	v8, v14, v8
	add	a0, a0, a1
	add	a3, a3, a4
	bne	a2, a0, .LBB14_1
# %bb.2:
	vmerge.vvm	v8, v12, v8, v0
	vredmax.vs	v8, v8, v8
	vmv.x.s	a0, v8
	ret
.Lfunc_end14:
	.size	largest, .Lfunc_end14-largest
                                        # -- End function
	.p2align	1                               # -- Begin function backwards
	.type	backwards,@function
backwards:                              # @backwards
# %bb.0:
	li	a0, 0
	lui	a1, %hi(w3)
	addi	a1, a1, %lo(w3)
	lui	a2, %hi(w1+780)
	addi	a2, a2, %lo(w1+780)
	vsetivli	zero, 8, e32, m2, ta, ma
	vid.v	v10
	li	a3, 203
	vsetvli	zero, zero, e8, mf2, ta, ma
	vmv.v.i	v9, 0
	vid.v	v8
	vrsub.vi	v12, v8, 7
	vsetvli	zero, zero, e16, m1, ta, ma
	vid.v	v8
	vrsub.vi	v13, v8, 7
	li	a4, 208
.LBB15_1:                               # =>This Inner Loop Header: Depth=1
	vsetvli	zero, zero, e32, m2, ta, ma
	vsaddu.vx	v14, v10, a0
	vmsltu.vx	v8, v14, a3
	vsetvli	zero, zero, e8, mf2, ta, ma
	vmv1r.v	v0, v8
	vmerge.vim	v14, v9, 1, v0
	vrgather.vv	v15, v14, v12
	vmsne.vi	v0, v15, 0
	vle32.v	v14, (a2), v0.t
	vsetvli	zero, zero, e32, m2, ta, ma
	vrgatherei16.vv	v16, v14, v13
	vmv1r.v	v0, v8
	vse32.v	v16, (a1), v0.t
	addi	a0, a0, 8
	addi	a2, a2, -32
	addi	a1, a1, 32
	bne	a0, a4, .LBB15_1
# %bb.2:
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
	li	a0, 0
	csrr	a2, vlenb
	srli	t0, a2, 1
	neg	a3, t0
	addi	a4, t0, 202
	and	a6, a4, a3
	lui	a3, %hi(f1)
	addi	a3, a3, %lo(f1)
	lui	a4, %hi(f2)
	addi	a4, a4, %lo(f2)
	lui	a5, %hi(f3)
	addi	a5, a5, %lo(f3)
	slli	a2, a2, 1
	vsetvli	a1, zero, e32, m2, ta, ma
	vid.v	v8
	lui	a1, 260608
	fmv.w.x	fa5, a1
	lui	a1, 263168
	fmv.w.x	fa4, a1
	li	a7, 203
.LBB17_1:                               # =>This Inner Loop Header: Depth=1
	vsaddu.vx	v10, v8, a0
	vmsltu.vx	v0, v10, a7
	vle32.v	v10, (a3), v0.t
	vle32.v	v12, (a4), v0.t
	vfmul.vf	v14, v10, fa5
	vfadd.vf	v10, v10, fa4
	vfdiv.vv	v10, v12, v10
	vfadd.vv	v10, v14, v10
	vse32.v	v10, (a5), v0.t
	add	a0, a0, t0
	add	a3, a3, a2
	add	a4, a4, a2
	add	a5, a5, a2
	bne	a6, a0, .LBB17_1
# %bb.2:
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
.LBB18_1:                               # =>This Inner Loop Header: Depth=1
	flw	fa0, 0(s1)
	flt.s	a0, fa0, fs0
	beqz	a0, .LBB18_3
# %bb.2:                                #   in Loop: Header=BB18_1 Depth=1
	fneg.s	fa5, fa0
	j	.LBB18_4
.LBB18_3:                               #   in Loop: Header=BB18_1 Depth=1
	fsqrt.s	fa5, fa0
	feq.s	a0, fa5, fa5
	beqz	a0, .LBB18_5
.LBB18_4:                               #   in Loop: Header=BB18_1 Depth=1
	fsw	fa5, 0(s0)
	addi	s0, s0, 4
	addi	s1, s1, 4
	bne	s0, s2, .LBB18_1
	j	.LBB18_6
.LBB18_5:                               #   in Loop: Header=BB18_1 Depth=1
	call	sqrtf
	fmv.s	fa5, fa0
	j	.LBB18_4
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
	li	a0, 0
	csrr	a5, vlenb
	srli	a1, a5, 2
	neg	a2, a1
	addi	a3, a1, 202
	and	a7, a3, a2
	vsetvli	a3, zero, e64, m1, ta, ma
	vmv.s.x	v8, zero
	lui	a3, %hi(g1)
	addi	a3, a3, %lo(g1)
	lui	a4, %hi(g2)
	addi	a4, a4, %lo(g2)
	slli	a5, a5, 1
	vsetvli	a2, zero, e32, m1, ta, ma
	vid.v	v9
	li	a6, 203
.LBB19_1:                               # =>This Inner Loop Header: Depth=1
	vsetvli	zero, zero, e32, m1, ta, ma
	vsaddu.vx	v10, v9, a0
	vmsltu.vx	v0, v10, a6
	vle64.v	v10, (a3), v0.t
	vle64.v	v12, (a4), v0.t
	fcvt.d.w	fa5, zero
	fneg.d	fa5, fa5
	vsetvli	zero, zero, e64, m2, ta, mu
	vfmv.v.f	v14, fa5
	vfmul.vv	v14, v10, v12, v0.t
	vfredosum.vs	v8, v14, v8
	add	a0, a0, a1
	add	a3, a3, a5
	add	a4, a4, a5
	bne	a7, a0, .LBB19_1
# %bb.2:
	vfmv.f.s	fa0, v8
	ret
.Lfunc_end19:
	.size	ordered, .Lfunc_end19-ordered
                                        # -- End function
	.p2align	1                               # -- Begin function convert
	.type	convert,@function
convert:                                # @convert
# %bb.0:
	li	a0, 0
	csrr	t1, vlenb
	srli	t0, t1, 2
	neg	a1, t0
	addi	a2, t0, 202
	and	a6, a2, a1
	slli	a7, t1, 1
	lui	a1, %hi(f1)
	addi	t2, a1, %lo(f1)
	lui	a1, %hi(w3)
	addi	t5, a1, %lo(w3)
	lui	a2, %hi(f2)
	addi	a2, a2, %lo(f2)
	lui	a3, %hi(w1)
	addi	a3, a3, %lo(w1)
	lui	a4, %hi(g2)
	addi	a4, a4, %lo(g2)
	lui	a5, %hi(h3)
	addi	a5, a5, %lo(h3)
	srli	t3, t1, 1
	vsetvli	a1, zero, e32, m1, ta, ma
	vid.v	v8
	li	t4, 203
.LBB20_1:                               # =>This Inner Loop Header: Depth=1
	vsetvli	zero, zero, e32, m1, ta, ma
	vsaddu.vx	v9, v8, a0
	vmsltu.vx	v0, v9, t4
	vle32.v	v9, (t2), v0.t
	vfcvt.rtz.x.f.v	v9, v9
	vse32.v	v9, (t5), v0.t
	vle32.v	v9, (a2), v0.t
	vle32.v	v10, (a3), v0.t
	vfcvt.f.x.v	v10, v10
	vfadd.vv	v10, v9, v10
	vfwcvt.f.f.v	v12, v10
	vse64.v	v12, (a4), v0.t
	vfcvt.rtz.x.f.v	v9, v9
	vsetvli	zero, zero, e16, mf2, ta, ma
	vnsrl.wi	v9, v9, 0
	vse16.v	v9, (a5), v0.t
	add	a0, a0, t0
	add	t2, t2, t1
	add	t5, t5, t1
	add	a2, a2, t1
	add	a3, a3, t1
	add	a4, a4, a7
	add	a5, a5, t3
	bne	a6, a0, .LBB20_1
# %bb.2:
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
	.comm	w3,2436,4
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
