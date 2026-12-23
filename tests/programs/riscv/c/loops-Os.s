	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_c2p0"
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
	sw	a1, 4(sp)
	sw	a0, 0(sp)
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
	.p2align	1                               # -- Begin function fill
	.type	fill,@function
fill:                                   # @fill
# %bb.0:
	addi	sp, sp, -64
	sw	ra, 60(sp)                      # 4-byte Folded Spill
	sw	s0, 56(sp)                      # 4-byte Folded Spill
	sw	s1, 52(sp)                      # 4-byte Folded Spill
	sw	s2, 48(sp)                      # 4-byte Folded Spill
	sw	s3, 44(sp)                      # 4-byte Folded Spill
	sw	s4, 40(sp)                      # 4-byte Folded Spill
	sw	s5, 36(sp)                      # 4-byte Folded Spill
	sw	s6, 32(sp)                      # 4-byte Folded Spill
	sw	s7, 28(sp)                      # 4-byte Folded Spill
	sw	s8, 24(sp)                      # 4-byte Folded Spill
	sw	s9, 20(sp)                      # 4-byte Folded Spill
	sw	s10, 16(sp)                     # 4-byte Folded Spill
	sw	s11, 12(sp)                     # 4-byte Folded Spill
	li	s1, 0
	lui	a0, %hi(f2)
	addi	s2, a0, %lo(f2)
	lui	a0, %hi(f1)
	addi	s3, a0, %lo(f1)
	lui	a0, %hi(w2)
	addi	s4, a0, %lo(w2)
	lui	a0, %hi(w1)
	addi	s5, a0, %lo(w1)
	lui	a0, %hi(h2)
	addi	s6, a0, %lo(h2)
	lui	a0, %hi(h1)
	addi	s7, a0, %lo(h1)
	lui	a0, %hi(b2)
	addi	s8, a0, %lo(b2)
	lui	a0, %hi(b1)
	addi	s9, a0, %lo(b1)
	lui	a0, %hi(seed)
	lw	s0, %lo(seed)(a0)
	lui	a0, %hi(d1)
	addi	a0, a0, %lo(d1)
	sw	a0, 8(sp)                       # 4-byte Folded Spill
	lui	a0, %hi(d2)
	addi	a0, a0, %lo(d2)
	sw	a0, 4(sp)                       # 4-byte Folded Spill
	lui	a0, %hi(g1)
	addi	s10, a0, %lo(g1)
	lui	a0, %hi(g2)
	addi	s11, a0, %lo(g2)
.LBB1_1:                                # =>This Inner Loop Header: Depth=1
	slli	a0, s0, 13
	xor	a0, a0, s0
	srli	a1, a0, 17
	xor	a0, a0, a1
	slli	a1, a0, 5
	xor	a0, a0, a1
	sb	a0, 0(s9)
	slli	a1, a0, 13
	xor	a0, a0, a1
	srli	a1, a0, 17
	xor	a0, a0, a1
	slli	a1, a0, 5
	xor	a0, a0, a1
	sb	a0, 0(s8)
	slli	a1, a0, 13
	xor	a0, a0, a1
	srli	a1, a0, 17
	xor	a0, a0, a1
	slli	a1, a0, 5
	xor	a0, a0, a1
	sh	a0, 0(s7)
	slli	a1, a0, 13
	xor	a0, a0, a1
	srli	a1, a0, 17
	xor	a0, a0, a1
	slli	a1, a0, 5
	xor	a0, a0, a1
	sh	a0, 0(s6)
	slli	a1, a0, 13
	xor	a0, a0, a1
	srli	a1, a0, 17
	xor	a0, a0, a1
	slli	a1, a0, 5
	xor	a0, a0, a1
	sw	a0, 0(s5)
	slli	a1, a0, 13
	xor	a0, a0, a1
	srli	a1, a0, 17
	xor	a0, a0, a1
	slli	a1, a0, 5
	xor	a0, a0, a1
	sw	a0, 0(s4)
	slli	a1, a0, 13
	xor	a0, a0, a1
	srli	a1, a0, 17
	xor	a0, a0, a1
	slli	a1, a0, 5
	xor	a0, a0, a1
	slli	a1, a0, 13
	xor	a1, a1, a0
	srli	a2, a1, 17
	xor	a1, a1, a2
	slli	a2, a1, 5
	xor	a1, a1, a2
	lw	a2, 8(sp)                       # 4-byte Folded Reload
	add	a2, a2, s1
	sw	a0, 4(a2)
	sw	a1, 0(a2)
	slli	a0, a1, 13
	xor	a0, a0, a1
	srli	a1, a0, 17
	xor	a0, a0, a1
	slli	a1, a0, 5
	xor	a0, a0, a1
	slli	a1, a0, 13
	xor	a1, a1, a0
	srli	a2, a1, 17
	xor	a1, a1, a2
	slli	a2, a1, 5
	xor	a1, a1, a2
	lw	a2, 4(sp)                       # 4-byte Folded Reload
	add	a2, a2, s1
	sw	a0, 4(a2)
	sw	a1, 0(a2)
	slli	a0, a1, 13
	xor	a0, a0, a1
	srli	a1, a0, 17
	xor	a0, a0, a1
	slli	s0, a0, 5
	xor	s0, s0, a0
	mv	a0, s0
	call	__floatsisf
	lui	a1, 227328
	call	__mulsf3
	sw	a0, 0(s3)
	slli	a0, s0, 13
	xor	a0, a0, s0
	srli	a1, a0, 17
	xor	a0, a0, a1
	slli	s0, a0, 5
	xor	s0, s0, a0
	mv	a0, s0
	call	__floatsisf
	lui	a1, 219136
	call	__mulsf3
	sw	a0, 0(s2)
	slli	a0, s0, 13
	xor	a0, a0, s0
	srli	a1, a0, 17
	xor	a0, a0, a1
	slli	s0, a0, 5
	xor	s0, s0, a0
	mv	a0, s0
	call	__floatsidf
	lui	a3, 259328
	li	a2, 0
	call	__muldf3
	add	a2, s10, s1
	sw	a1, 4(a2)
	sw	a0, 0(a2)
	slli	a0, s0, 13
	xor	a0, a0, s0
	srli	a1, a0, 17
	xor	a0, a0, a1
	slli	s0, a0, 5
	xor	s0, s0, a0
	mv	a0, s0
	call	__floatsidf
	lui	a3, 262272
	li	a2, 0
	call	__divdf3
	add	a2, s11, s1
	sw	a1, 4(a2)
	sw	a0, 0(a2)
	addi	s1, s1, 8
	addi	s2, s2, 4
	addi	s3, s3, 4
	addi	s4, s4, 4
	addi	s5, s5, 4
	addi	s6, s6, 2
	addi	s7, s7, 2
	addi	s8, s8, 1
	addi	s9, s9, 1
	li	a0, 1624
	bne	s1, a0, .LBB1_1
# %bb.2:
	lui	a0, %hi(seed)
	sw	s0, %lo(seed)(a0)
	lw	ra, 60(sp)                      # 4-byte Folded Reload
	lw	s0, 56(sp)                      # 4-byte Folded Reload
	lw	s1, 52(sp)                      # 4-byte Folded Reload
	lw	s2, 48(sp)                      # 4-byte Folded Reload
	lw	s3, 44(sp)                      # 4-byte Folded Reload
	lw	s4, 40(sp)                      # 4-byte Folded Reload
	lw	s5, 36(sp)                      # 4-byte Folded Reload
	lw	s6, 32(sp)                      # 4-byte Folded Reload
	lw	s7, 28(sp)                      # 4-byte Folded Reload
	lw	s8, 24(sp)                      # 4-byte Folded Reload
	lw	s9, 20(sp)                      # 4-byte Folded Reload
	lw	s10, 16(sp)                     # 4-byte Folded Reload
	lw	s11, 12(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 64
	ret
.Lfunc_end1:
	.size	fill, .Lfunc_end1-fill
                                        # -- End function
	.p2align	1                               # -- Begin function bytes
	.type	bytes,@function
bytes:                                  # @bytes
# %bb.0:
	lui	a0, %hi(b3)
	addi	a0, a0, %lo(b3)
	lui	a1, %hi(b2)
	addi	a1, a1, %lo(b2)
	lui	a2, %hi(b1)
	addi	a2, a2, %lo(b1)
	addi	a3, a0, 203
.LBB2_1:                                # =>This Inner Loop Header: Depth=1
	lbu	a4, 0(a2)
	lbu	a5, 0(a1)
	add	a4, a4, a5
	li	a5, 255
	bltu	a4, a5, .LBB2_3
# %bb.2:                                #   in Loop: Header=BB2_1 Depth=1
	li	a4, 255
.LBB2_3:                                #   in Loop: Header=BB2_1 Depth=1
	sb	a4, 0(a0)
	addi	a0, a0, 1
	addi	a1, a1, 1
	addi	a2, a2, 1
	bne	a0, a3, .LBB2_1
# %bb.4:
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
	lui	a0, %hi(b3)
	addi	a0, a0, %lo(b3)
	lui	a1, %hi(b2)
	addi	a1, a1, %lo(b2)
	lui	a2, %hi(b1)
	addi	a2, a2, %lo(b1)
	addi	a3, a0, 198
.LBB4_1:                                # =>This Inner Loop Header: Depth=1
	lbu	a4, 0(a2)
	lbu	a5, 0(a1)
	add	a4, a4, a5
	addi	a4, a4, 1
	srli	a4, a4, 1
	sb	a4, 0(a0)
	addi	a0, a0, 1
	addi	a1, a1, 1
	addi	a2, a2, 1
	bne	a0, a3, .LBB4_1
# %bb.2:
	ret
.Lfunc_end4:
	.size	average, .Lfunc_end4-average
                                        # -- End function
	.p2align	1                               # -- Begin function halves
	.type	halves,@function
halves:                                 # @halves
# %bb.0:
	lui	a0, %hi(h3)
	addi	a0, a0, %lo(h3)
	lui	a1, %hi(h2)
	addi	a1, a1, %lo(h2)
	lui	a2, %hi(h1)
	addi	a2, a2, %lo(h1)
	addi	a3, a0, 406
.LBB5_1:                                # =>This Inner Loop Header: Depth=1
	lh	a4, 0(a2)
	lh	a5, 0(a1)
	mul	a4, a5, a4
	srli	a4, a4, 15
	sh	a4, 0(a0)
	addi	a0, a0, 2
	addi	a1, a1, 2
	addi	a2, a2, 2
	bne	a0, a3, .LBB5_1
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
	lui	a1, %hi(h2)
	addi	a1, a1, %lo(h2)
	lui	a2, %hi(h1)
	addi	a2, a2, %lo(h1)
	addi	a3, a1, 406
.LBB6_1:                                # =>This Inner Loop Header: Depth=1
	lh	a4, 0(a2)
	lh	a5, 0(a1)
	mul	a4, a5, a4
	add	a0, a0, a4
	addi	a1, a1, 2
	addi	a2, a2, 2
	bne	a1, a3, .LBB6_1
# %bb.2:
	ret
.Lfunc_end6:
	.size	dot, .Lfunc_end6-dot
                                        # -- End function
	.p2align	1                               # -- Begin function wide
	.type	wide,@function
wide:                                   # @wide
# %bb.0:
	li	a0, 0
	li	a1, 0
	lui	a2, %hi(w2)
	addi	a2, a2, %lo(w2)
	lui	a3, %hi(w1)
	addi	a3, a3, %lo(w1)
	addi	a6, a2, 812
.LBB7_1:                                # =>This Inner Loop Header: Depth=1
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
	bne	a2, a6, .LBB7_1
# %bb.2:
	ret
.Lfunc_end7:
	.size	wide, .Lfunc_end7-wide
                                        # -- End function
	.p2align	1                               # -- Begin function choose
	.type	choose,@function
choose:                                 # @choose
# %bb.0:
	lui	a0, %hi(w3)
	addi	a0, a0, %lo(w3)
	lui	a1, %hi(w2)
	addi	a1, a1, %lo(w2)
	lui	a2, %hi(w1)
	addi	a2, a2, %lo(w1)
	addi	a3, a1, 812
	lui	a4, 599186
	addi	a6, a4, 1171
.LBB8_1:                                # =>This Inner Loop Header: Depth=1
	lw	a4, 0(a2)
	lw	a5, 0(a1)
	bge	a5, a4, .LBB8_3
# %bb.2:                                #   in Loop: Header=BB8_1 Depth=1
	sub	a5, a4, a5
	j	.LBB8_5
.LBB8_3:                                #   in Loop: Header=BB8_1 Depth=1
	andi	a4, a5, 1
	beqz	a4, .LBB8_6
# %bb.4:                                #   in Loop: Header=BB8_1 Depth=1
	mulh	a4, a5, a6
	add	a4, a4, a5
	srli	a5, a4, 31
	srai	a4, a4, 2
	add	a5, a5, a4
.LBB8_5:                                #   in Loop: Header=BB8_1 Depth=1
	sw	a5, 0(a0)
.LBB8_6:                                #   in Loop: Header=BB8_1 Depth=1
	addi	a0, a0, 4
	addi	a1, a1, 4
	addi	a2, a2, 4
	bne	a1, a3, .LBB8_1
# %bb.7:
	ret
.Lfunc_end8:
	.size	choose, .Lfunc_end8-choose
                                        # -- End function
	.p2align	1                               # -- Begin function divide
	.type	divide,@function
divide:                                 # @divide
# %bb.0:
	lui	a0, %hi(w3)
	addi	a0, a0, %lo(w3)
	lui	a1, %hi(h1)
	addi	a1, a1, %lo(h1)
	lui	a2, %hi(w2)
	addi	a2, a2, %lo(w2)
	lui	a3, %hi(w1)
	addi	a3, a3, %lo(w1)
	addi	a6, a0, 812
.LBB9_1:                                # =>This Inner Loop Header: Depth=1
	lw	a7, 0(a2)
	lw	a4, 0(a3)
	lh	t0, 0(a1)
	ori	a5, a7, 1
	div	a7, a4, a5
	ori	a5, t0, 1
	rem	a4, a4, a5
	add	a4, a4, a7
	sw	a4, 0(a0)
	addi	a0, a0, 4
	addi	a1, a1, 2
	addi	a2, a2, 4
	addi	a3, a3, 4
	bne	a0, a6, .LBB9_1
# %bb.2:
	ret
.Lfunc_end9:
	.size	divide, .Lfunc_end9-divide
                                        # -- End function
	.p2align	1                               # -- Begin function spread
	.type	spread,@function
spread:                                 # @spread
# %bb.0:
	lui	a0, %hi(w2)
	addi	a0, a0, %lo(w2)
	lui	a1, %hi(w1)
	addi	a1, a1, %lo(w1)
	lui	a2, %hi(w3+8)
	addi	a2, a2, %lo(w3+8)
	addi	a3, a0, 812
.LBB10_1:                               # =>This Inner Loop Header: Depth=1
	lw	a4, 0(a1)
	lw	a5, 0(a0)
	sw	a4, -8(a2)
	sw	a5, -4(a2)
	xor	a4, a4, a5
	sw	a4, 0(a2)
	addi	a0, a0, 4
	addi	a2, a2, 12
	addi	a1, a1, 4
	bne	a0, a3, .LBB10_1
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
	li	a1, 0
	li	a2, 0
	lui	a3, %hi(w3)
	addi	a4, a3, %lo(w3)
	addi	a3, a4, 8
	addi	a4, a4, 2047
	addi	a6, a4, 397
.LBB11_1:                               # =>This Inner Loop Header: Depth=1
	lw	a7, -8(a3)
	lw	a4, -4(a3)
	lw	a5, 0(a3)
	add	a2, a2, a7
	xor	a1, a1, a4
	srai	a5, a5, 3
	addi	a3, a3, 12
	add	a0, a0, a5
	bne	a3, a6, .LBB11_1
# %bb.2:
	xor	a1, a1, a2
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
	lui	a1, %hi(b1)
	addi	a1, a1, %lo(b1)
	lui	a2, %hi(w1)
	addi	a2, a2, %lo(w1)
	addi	a3, a1, 203
.LBB12_1:                               # =>This Inner Loop Header: Depth=1
	lbu	a4, 0(a1)
	andi	a5, a4, 255
	sltiu	a5, a5, 203
	addi	a5, a5, -1
	andi	a5, a5, 53
	add	a4, a4, a5
	andi	a4, a4, 255
	slli	a4, a4, 2
	add	a4, a4, a2
	lw	a4, 0(a4)
	addi	a1, a1, 1
	add	a0, a0, a4
	bne	a1, a3, .LBB12_1
# %bb.2:
	ret
.Lfunc_end12:
	.size	lookup, .Lfunc_end12-lookup
                                        # -- End function
	.p2align	1                               # -- Begin function longs
	.type	longs,@function
longs:                                  # @longs
# %bb.0:
	li	a0, 0
	lui	a1, %hi(d2)
	addi	a1, a1, %lo(d2)
	lui	a2, %hi(d1)
	addi	t3, a2, %lo(d1)
	li	a6, 5
	li	a7, 203
.LBB13_1:                               # =>This Inner Loop Header: Depth=1
	lw	t1, 0(t3)
	andi	a5, a0, 63
	addi	t0, a5, -32
	bltz	t0, .LBB13_3
# %bb.2:                                #   in Loop: Header=BB13_1 Depth=1
	sll	t2, t1, a5
	j	.LBB13_4
.LBB13_3:                               #   in Loop: Header=BB13_1 Depth=1
	lw	a3, 4(t3)
	sll	a3, a3, a0
	not	a5, a5
	srli	a4, t1, 1
	srl	a5, a4, a5
	or	t2, a3, a5
.LBB13_4:                               #   in Loop: Header=BB13_1 Depth=1
	sll	t1, t1, a0
	lw	a4, 4(a1)
	lw	a5, 0(a1)
	srai	a3, t0, 31
	and	t0, a3, t1
	slli	a3, a4, 25
	srli	a5, a5, 7
	or	a3, a3, a5
	srli	a2, a4, 7
	slli	a5, a3, 2
	add	a5, a5, a3
	slli	a4, a2, 2
	add	a2, a2, a4
	mulhu	a3, a3, a6
	add	a2, a2, a3
	add	a2, a2, t2
	add	t0, t0, a5
	sltu	a3, t0, a5
	add	a2, a2, a3
	sw	t0, 0(a1)
	sw	a2, 4(a1)
	addi	a0, a0, 1
	addi	a1, a1, 8
	addi	t3, t3, 8
	bne	a0, a7, .LBB13_1
# %bb.5:
	ret
.Lfunc_end13:
	.size	longs, .Lfunc_end13-longs
                                        # -- End function
	.p2align	1                               # -- Begin function largest
	.type	largest,@function
largest:                                # @largest
# %bb.0:
	lui	a0, %hi(w1)
	addi	a1, a0, %lo(w1)
	lui	a3, 524288
	addi	a3, a3, 1
	addi	a2, a1, 812
.LBB14_1:                               # =>This Inner Loop Header: Depth=1
	lw	a0, 0(a1)
	blt	a3, a0, .LBB14_3
# %bb.2:                                #   in Loop: Header=BB14_1 Depth=1
	mv	a0, a3
.LBB14_3:                               #   in Loop: Header=BB14_1 Depth=1
	addi	a1, a1, 4
	mv	a3, a0
	bne	a1, a2, .LBB14_1
# %bb.4:
	ret
.Lfunc_end14:
	.size	largest, .Lfunc_end14-largest
                                        # -- End function
	.p2align	1                               # -- Begin function backwards
	.type	backwards,@function
backwards:                              # @backwards
# %bb.0:
	lui	a0, %hi(w3)
	addi	a0, a0, %lo(w3)
	lui	a1, %hi(w1+808)
	addi	a1, a1, %lo(w1+808)
	addi	a2, a0, 812
.LBB15_1:                               # =>This Inner Loop Header: Depth=1
	lw	a3, 0(a1)
	sw	a3, 0(a0)
	addi	a0, a0, 4
	addi	a1, a1, -4
	bne	a0, a2, .LBB15_1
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
	addi	sp, sp, -32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	sw	s2, 16(sp)                      # 4-byte Folded Spill
	sw	s3, 12(sp)                      # 4-byte Folded Spill
	sw	s4, 8(sp)                       # 4-byte Folded Spill
	sw	s5, 4(sp)                       # 4-byte Folded Spill
	sw	s6, 0(sp)                       # 4-byte Folded Spill
	lui	a0, %hi(f3)
	addi	s1, a0, %lo(f3)
	lui	a0, %hi(f2)
	addi	s5, a0, %lo(f2)
	lui	a0, %hi(f1)
	addi	s0, a0, %lo(f1)
	addi	s6, s1, 812
.LBB17_1:                               # =>This Inner Loop Header: Depth=1
	lw	s4, 0(s0)
	lui	a1, 260608
	mv	a0, s4
	call	__mulsf3
	lw	s3, 0(s5)
	mv	s2, a0
	lui	a1, 263168
	mv	a0, s4
	call	__addsf3
	mv	a1, a0
	mv	a0, s3
	call	__divsf3
	mv	a1, a0
	mv	a0, s2
	call	__addsf3
	sw	a0, 0(s1)
	addi	s1, s1, 4
	addi	s5, s5, 4
	addi	s0, s0, 4
	bne	s1, s6, .LBB17_1
# %bb.2:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	lw	s5, 4(sp)                       # 4-byte Folded Reload
	lw	s6, 0(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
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
	sw	s3, 12(sp)                      # 4-byte Folded Spill
	sw	s4, 8(sp)                       # 4-byte Folded Spill
	lui	a0, %hi(f3)
	addi	s1, a0, %lo(f3)
	lui	a0, %hi(f1)
	addi	s0, a0, %lo(f1)
	lui	s3, 524288
	addi	s4, s1, 812
.LBB18_1:                               # =>This Inner Loop Header: Depth=1
	lw	s2, 0(s0)
	mv	a0, s2
	li	a1, 0
	call	__ltsf2
	bgez	a0, .LBB18_3
# %bb.2:                                #   in Loop: Header=BB18_1 Depth=1
	xor	a0, s2, s3
	j	.LBB18_4
.LBB18_3:                               #   in Loop: Header=BB18_1 Depth=1
	mv	a0, s2
	call	sqrtf
.LBB18_4:                               #   in Loop: Header=BB18_1 Depth=1
	sw	a0, 0(s1)
	addi	s1, s1, 4
	addi	s0, s0, 4
	bne	s1, s4, .LBB18_1
# %bb.5:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.Lfunc_end18:
	.size	roots, .Lfunc_end18-roots
                                        # -- End function
	.p2align	1                               # -- Begin function ordered
	.type	ordered,@function
ordered:                                # @ordered
# %bb.0:
	addi	sp, sp, -32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	sw	s2, 16(sp)                      # 4-byte Folded Spill
	sw	s3, 12(sp)                      # 4-byte Folded Spill
	sw	s4, 8(sp)                       # 4-byte Folded Spill
	li	s2, 0
	li	s3, 0
	lui	a0, %hi(g2)
	addi	s0, a0, %lo(g2)
	lui	a0, %hi(g1)
	addi	s1, a0, %lo(g1)
	addi	s4, s0, 1624
.LBB19_1:                               # =>This Inner Loop Header: Depth=1
	lw	a0, 0(s1)
	lw	a1, 4(s1)
	lw	a2, 0(s0)
	lw	a3, 4(s0)
	call	__muldf3
	mv	a2, a0
	mv	a3, a1
	mv	a0, s2
	mv	a1, s3
	call	__adddf3
	mv	s2, a0
	mv	s3, a1
	addi	s0, s0, 8
	addi	s1, s1, 8
	bne	s0, s4, .LBB19_1
# %bb.2:
	mv	a0, s2
	mv	a1, s3
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.Lfunc_end19:
	.size	ordered, .Lfunc_end19-ordered
                                        # -- End function
	.p2align	1                               # -- Begin function convert
	.type	convert,@function
convert:                                # @convert
# %bb.0:
	addi	sp, sp, -48
	sw	ra, 44(sp)                      # 4-byte Folded Spill
	sw	s0, 40(sp)                      # 4-byte Folded Spill
	sw	s1, 36(sp)                      # 4-byte Folded Spill
	sw	s2, 32(sp)                      # 4-byte Folded Spill
	sw	s3, 28(sp)                      # 4-byte Folded Spill
	sw	s4, 24(sp)                      # 4-byte Folded Spill
	sw	s5, 20(sp)                      # 4-byte Folded Spill
	sw	s6, 16(sp)                      # 4-byte Folded Spill
	sw	s7, 12(sp)                      # 4-byte Folded Spill
	lui	a0, %hi(h3)
	addi	s1, a0, %lo(h3)
	lui	a0, %hi(g2)
	addi	s0, a0, %lo(g2)
	lui	a0, %hi(w1)
	addi	s3, a0, %lo(w1)
	lui	a0, %hi(f2)
	addi	s4, a0, %lo(f2)
	lui	a0, %hi(w3)
	addi	s5, a0, %lo(w3)
	lui	a0, %hi(f1)
	addi	s6, a0, %lo(f1)
	addi	s7, s1, 406
.LBB20_1:                               # =>This Inner Loop Header: Depth=1
	lw	a0, 0(s6)
	call	__fixsfsi
	lw	s2, 0(s4)
	lw	a1, 0(s3)
	sw	a0, 0(s5)
	mv	a0, a1
	call	__floatsisf
	mv	a1, a0
	mv	a0, s2
	call	__addsf3
	call	__extendsfdf2
	sw	a1, 4(s0)
	sw	a0, 0(s0)
	mv	a0, s2
	call	__fixsfsi
	sh	a0, 0(s1)
	addi	s1, s1, 2
	addi	s0, s0, 8
	addi	s3, s3, 4
	addi	s4, s4, 4
	addi	s5, s5, 4
	addi	s6, s6, 4
	bne	s1, s7, .LBB20_1
# %bb.2:
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	lw	s0, 40(sp)                      # 4-byte Folded Reload
	lw	s1, 36(sp)                      # 4-byte Folded Reload
	lw	s2, 32(sp)                      # 4-byte Folded Reload
	lw	s3, 28(sp)                      # 4-byte Folded Reload
	lw	s4, 24(sp)                      # 4-byte Folded Reload
	lw	s5, 20(sp)                      # 4-byte Folded Reload
	lw	s6, 16(sp)                      # 4-byte Folded Reload
	lw	s7, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 48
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
