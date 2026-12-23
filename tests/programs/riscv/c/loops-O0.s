	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_c2p0"
	.file	"loops.c"
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -80
	sw	ra, 76(sp)                      # 4-byte Folded Spill
	sw	s0, 72(sp)                      # 4-byte Folded Spill
	addi	s0, sp, 80
	li	a0, 0
	sw	a0, -36(s0)                     # 4-byte Folded Spill
	sw	a0, -12(s0)
	call	fill
	li	a0, 203
	sw	a0, -68(s0)                     # 4-byte Folded Spill
	call	bytes
	lw	a1, -68(s0)                     # 4-byte Folded Reload
	lui	a0, %hi(b3)
	addi	a0, a0, %lo(b3)
	sw	a0, -80(s0)                     # 4-byte Folded Spill
	call	hash
	mv	a1, a0
	lui	a0, %hi(.L.str)
	addi	a0, a0, %lo(.L.str)
	call	hex
	li	a0, 198
	call	average
	lw	a0, -80(s0)                     # 4-byte Folded Reload
	lw	a1, -68(s0)                     # 4-byte Folded Reload
	call	hash
	mv	a1, a0
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	call	hex
	lw	a0, -68(s0)                     # 4-byte Folded Reload
	call	halves
	lui	a0, %hi(h3)
	addi	a0, a0, %lo(h3)
	sw	a0, -44(s0)                     # 4-byte Folded Spill
	li	a1, 406
	sw	a1, -48(s0)                     # 4-byte Folded Spill
	call	hash
	mv	a1, a0
	lui	a0, %hi(.L.str.2)
	addi	a0, a0, %lo(.L.str.2)
	call	hex
	lw	a0, -68(s0)                     # 4-byte Folded Reload
	call	dot
	mv	a1, a0
	lui	a0, %hi(.L.str.3)
	addi	a0, a0, %lo(.L.str.3)
	call	hex
	lw	a0, -68(s0)                     # 4-byte Folded Reload
	call	wide
	sw	a1, -20(s0)
	sw	a0, -24(s0)
	lw	a1, -24(s0)
	lw	a0, -20(s0)
	xor	a1, a1, a0
	lui	a0, %hi(.L.str.4)
	addi	a0, a0, %lo(.L.str.4)
	call	hex
	lw	a0, -68(s0)                     # 4-byte Folded Reload
	call	choose
	lui	a0, %hi(w3)
	addi	a0, a0, %lo(w3)
	sw	a0, -64(s0)                     # 4-byte Folded Spill
	lui	a1, 1
	addi	a1, a1, -1660
	sw	a1, -60(s0)                     # 4-byte Folded Spill
	call	hash
	mv	a1, a0
	lui	a0, %hi(.L.str.5)
	addi	a0, a0, %lo(.L.str.5)
	call	hex
	lw	a0, -68(s0)                     # 4-byte Folded Reload
	call	divide
	lw	a0, -64(s0)                     # 4-byte Folded Reload
	lw	a1, -60(s0)                     # 4-byte Folded Reload
	call	hash
	mv	a1, a0
	lui	a0, %hi(.L.str.6)
	addi	a0, a0, %lo(.L.str.6)
	call	hex
	lw	a0, -68(s0)                     # 4-byte Folded Reload
	call	spread
	lw	a0, -64(s0)                     # 4-byte Folded Reload
	lw	a1, -60(s0)                     # 4-byte Folded Reload
	call	hash
	mv	a1, a0
	lui	a0, %hi(.L.str.7)
	addi	a0, a0, %lo(.L.str.7)
	call	hex
	lw	a0, -68(s0)                     # 4-byte Folded Reload
	call	collect
	mv	a1, a0
	lui	a0, %hi(.L.str.8)
	addi	a0, a0, %lo(.L.str.8)
	call	hex
	lw	a0, -68(s0)                     # 4-byte Folded Reload
	call	lookup
	mv	a1, a0
	lui	a0, %hi(.L.str.9)
	addi	a0, a0, %lo(.L.str.9)
	call	hex
	lw	a0, -68(s0)                     # 4-byte Folded Reload
	call	longs
	lui	a0, %hi(d2)
	addi	a0, a0, %lo(d2)
	li	a1, 1624
	sw	a1, -56(s0)                     # 4-byte Folded Spill
	call	hash
	mv	a1, a0
	lui	a0, %hi(.L.str.10)
	addi	a0, a0, %lo(.L.str.10)
	call	hex
	lw	a0, -68(s0)                     # 4-byte Folded Reload
	call	largest
	mv	a1, a0
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
	call	hex
	lw	a0, -68(s0)                     # 4-byte Folded Reload
	call	backwards
	lw	a0, -64(s0)                     # 4-byte Folded Reload
	lw	a1, -60(s0)                     # 4-byte Folded Reload
	call	hash
	mv	a1, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	call	hex
	lui	a0, %hi(.L.str.14)
	addi	a0, a0, %lo(.L.str.14)
	call	length
	mv	a1, a0
	lui	a0, %hi(.L.str.13)
	addi	a0, a0, %lo(.L.str.13)
	call	hex
	lw	a0, -68(s0)                     # 4-byte Folded Reload
	lui	a1, 260608
	call	floats
	lui	a0, %hi(f3)
	addi	a0, a0, %lo(f3)
	sw	a0, -76(s0)                     # 4-byte Folded Spill
	li	a1, 812
	sw	a1, -72(s0)                     # 4-byte Folded Spill
	call	hash
	mv	a1, a0
	lui	a0, %hi(.L.str.15)
	addi	a0, a0, %lo(.L.str.15)
	call	hex
	lw	a0, -68(s0)                     # 4-byte Folded Reload
	call	roots
	lw	a0, -76(s0)                     # 4-byte Folded Reload
	lw	a1, -72(s0)                     # 4-byte Folded Reload
	call	hash
	mv	a1, a0
	lui	a0, %hi(.L.str.16)
	addi	a0, a0, %lo(.L.str.16)
	call	hex
	lw	a0, -68(s0)                     # 4-byte Folded Reload
	call	ordered
	sw	a1, -28(s0)
	sw	a0, -32(s0)
	addi	a0, s0, -32
	li	a1, 8
	call	hash
	mv	a1, a0
	lui	a0, %hi(.L.str.17)
	addi	a0, a0, %lo(.L.str.17)
	call	hex
	lw	a0, -68(s0)                     # 4-byte Folded Reload
	call	convert
	lw	a0, -64(s0)                     # 4-byte Folded Reload
	lw	a1, -60(s0)                     # 4-byte Folded Reload
	call	hash
	lw	a1, -56(s0)                     # 4-byte Folded Reload
	sw	a0, -52(s0)                     # 4-byte Folded Spill
	lui	a0, %hi(g2)
	addi	a0, a0, %lo(g2)
	call	hash
	lw	a2, -52(s0)                     # 4-byte Folded Reload
	lw	a1, -48(s0)                     # 4-byte Folded Reload
	mv	a3, a0
	lw	a0, -44(s0)                     # 4-byte Folded Reload
	xor	a2, a2, a3
	sw	a2, -40(s0)                     # 4-byte Folded Spill
	call	hash
	mv	a1, a0
	lw	a0, -40(s0)                     # 4-byte Folded Reload
	xor	a1, a1, a0
	lui	a0, %hi(.L.str.18)
	addi	a0, a0, %lo(.L.str.18)
	call	hex
	lw	a0, -36(s0)                     # 4-byte Folded Reload
	lw	ra, 76(sp)                      # 4-byte Folded Reload
	lw	s0, 72(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 80
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        # -- End function
	.p2align	1                               # -- Begin function fill
	.type	fill,@function
fill:                                   # @fill
# %bb.0:
	addi	sp, sp, -32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	addi	s0, sp, 32
	li	a0, 0
	sw	a0, -12(s0)
	j	.LBB1_1
.LBB1_1:                                # =>This Inner Loop Header: Depth=1
	lw	a1, -12(s0)
	li	a0, 202
	blt	a0, a1, .LBB1_4
	j	.LBB1_2
.LBB1_2:                                #   in Loop: Header=BB1_1 Depth=1
	call	next
	lw	a2, -12(s0)
	lui	a1, %hi(b1)
	addi	a1, a1, %lo(b1)
	add	a1, a1, a2
	sb	a0, 0(a1)
	call	next
	lw	a2, -12(s0)
	lui	a1, %hi(b2)
	addi	a1, a1, %lo(b2)
	add	a1, a1, a2
	sb	a0, 0(a1)
	call	next
	lw	a2, -12(s0)
	lui	a1, %hi(h1)
	addi	a1, a1, %lo(h1)
	slli	a2, a2, 1
	add	a1, a1, a2
	sh	a0, 0(a1)
	call	next
	lw	a2, -12(s0)
	lui	a1, %hi(h2)
	addi	a1, a1, %lo(h2)
	slli	a2, a2, 1
	add	a1, a1, a2
	sh	a0, 0(a1)
	call	next
	lw	a2, -12(s0)
	lui	a1, %hi(w1)
	addi	a1, a1, %lo(w1)
	slli	a2, a2, 2
	add	a1, a1, a2
	sw	a0, 0(a1)
	call	next
	lw	a2, -12(s0)
	lui	a1, %hi(w2)
	addi	a1, a1, %lo(w2)
	slli	a2, a2, 2
	add	a1, a1, a2
	sw	a0, 0(a1)
	call	next
	sw	a0, -24(s0)                     # 4-byte Folded Spill
	call	next
	lw	a2, -24(s0)                     # 4-byte Folded Reload
	lw	a3, -12(s0)
	lui	a1, %hi(d1)
	addi	a1, a1, %lo(d1)
	slli	a3, a3, 3
	add	a1, a1, a3
	sw	a2, 4(a1)
	sw	a0, 0(a1)
	call	next
	sw	a0, -20(s0)                     # 4-byte Folded Spill
	call	next
	lw	a2, -20(s0)                     # 4-byte Folded Reload
	lw	a3, -12(s0)
	lui	a1, %hi(d2)
	addi	a1, a1, %lo(d2)
	slli	a3, a3, 3
	add	a1, a1, a3
	sw	a2, 4(a1)
	sw	a0, 0(a1)
	call	next
	call	__floatsisf
	lui	a1, 292864
	call	__divsf3
	lw	a2, -12(s0)
	lui	a1, %hi(f1)
	addi	a1, a1, %lo(f1)
	slli	a2, a2, 2
	add	a1, a1, a2
	sw	a0, 0(a1)
	call	next
	call	__floatsisf
	lui	a1, 301056
	call	__divsf3
	lw	a2, -12(s0)
	lui	a1, %hi(f2)
	addi	a1, a1, %lo(f2)
	slli	a2, a2, 2
	add	a1, a1, a2
	sw	a0, 0(a1)
	call	next
	call	__floatsidf
	li	a2, 0
	sw	a2, -16(s0)                     # 4-byte Folded Spill
	lui	a3, 264448
	call	__divdf3
	mv	a2, a1
	lw	a3, -12(s0)
	lui	a1, %hi(g1)
	addi	a1, a1, %lo(g1)
	slli	a3, a3, 3
	add	a1, a1, a3
	sw	a2, 4(a1)
	sw	a0, 0(a1)
	call	next
	call	__floatsidf
	lw	a2, -16(s0)                     # 4-byte Folded Reload
	lui	a3, 262272
	call	__divdf3
	mv	a2, a1
	lw	a3, -12(s0)
	lui	a1, %hi(g2)
	addi	a1, a1, %lo(g2)
	slli	a3, a3, 3
	add	a1, a1, a3
	sw	a2, 4(a1)
	sw	a0, 0(a1)
	j	.LBB1_3
.LBB1_3:                                #   in Loop: Header=BB1_1 Depth=1
	lw	a0, -12(s0)
	addi	a0, a0, 1
	sw	a0, -12(s0)
	j	.LBB1_1
.LBB1_4:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.Lfunc_end1:
	.size	fill, .Lfunc_end1-fill
                                        # -- End function
	.p2align	1                               # -- Begin function bytes
	.type	bytes,@function
bytes:                                  # @bytes
# %bb.0:
	addi	sp, sp, -32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	addi	s0, sp, 32
	sw	a0, -12(s0)
	li	a0, 0
	sw	a0, -16(s0)
	j	.LBB2_1
.LBB2_1:                                # =>This Inner Loop Header: Depth=1
	lw	a0, -16(s0)
	lw	a1, -12(s0)
	bge	a0, a1, .LBB2_7
	j	.LBB2_2
.LBB2_2:                                #   in Loop: Header=BB2_1 Depth=1
	lw	a2, -16(s0)
	lui	a0, %hi(b1)
	addi	a0, a0, %lo(b1)
	add	a0, a0, a2
	lbu	a0, 0(a0)
	lui	a1, %hi(b2)
	addi	a1, a1, %lo(b2)
	add	a1, a1, a2
	lbu	a1, 0(a1)
	add	a0, a0, a1
	sw	a0, -20(s0)
	lw	a0, -20(s0)
	li	a1, 256
	blt	a0, a1, .LBB2_4
	j	.LBB2_3
.LBB2_3:                                #   in Loop: Header=BB2_1 Depth=1
	li	a0, 255
	sw	a0, -24(s0)                     # 4-byte Folded Spill
	j	.LBB2_5
.LBB2_4:                                #   in Loop: Header=BB2_1 Depth=1
	lw	a0, -20(s0)
	sw	a0, -24(s0)                     # 4-byte Folded Spill
	j	.LBB2_5
.LBB2_5:                                #   in Loop: Header=BB2_1 Depth=1
	lw	a0, -24(s0)                     # 4-byte Folded Reload
	lw	a2, -16(s0)
	lui	a1, %hi(b3)
	addi	a1, a1, %lo(b3)
	add	a1, a1, a2
	sb	a0, 0(a1)
	j	.LBB2_6
.LBB2_6:                                #   in Loop: Header=BB2_1 Depth=1
	lw	a0, -16(s0)
	addi	a0, a0, 1
	sw	a0, -16(s0)
	j	.LBB2_1
.LBB2_7:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.Lfunc_end2:
	.size	bytes, .Lfunc_end2-bytes
                                        # -- End function
	.p2align	1                               # -- Begin function hex
	.type	hex,@function
hex:                                    # @hex
# %bb.0:
	addi	sp, sp, -64
	sw	ra, 60(sp)                      # 4-byte Folded Spill
	sw	s0, 56(sp)                      # 4-byte Folded Spill
	addi	s0, sp, 64
	sw	a0, -12(s0)
	sw	a1, -16(s0)
	li	a0, 0
	sw	a0, -52(s0)
	j	.LBB3_1
.LBB3_1:                                # =>This Inner Loop Header: Depth=1
	lw	a0, -12(s0)
	lw	a1, -52(s0)
	add	a0, a0, a1
	lbu	a0, 0(a0)
	beqz	a0, .LBB3_3
	j	.LBB3_2
.LBB3_2:                                #   in Loop: Header=BB3_1 Depth=1
	lw	a0, -12(s0)
	lw	a2, -52(s0)
	add	a0, a0, a2
	lbu	a0, 0(a0)
	addi	a1, s0, -48
	add	a1, a1, a2
	sb	a0, 0(a1)
	lw	a0, -52(s0)
	addi	a0, a0, 1
	sw	a0, -52(s0)
	j	.LBB3_1
.LBB3_3:
	lw	a1, -52(s0)
	addi	a0, a1, 1
	sw	a0, -52(s0)
	addi	a0, s0, -48
	add	a1, a1, a0
	li	a0, 32
	sb	a0, 0(a1)
	li	a0, 28
	sw	a0, -56(s0)
	j	.LBB3_4
.LBB3_4:                                # =>This Inner Loop Header: Depth=1
	lw	a0, -56(s0)
	bltz	a0, .LBB3_7
	j	.LBB3_5
.LBB3_5:                                #   in Loop: Header=BB3_4 Depth=1
	lw	a0, -16(s0)
	lw	a1, -56(s0)
	srl	a0, a0, a1
	andi	a1, a0, 15
	lui	a0, %hi(.L.str.19)
	addi	a0, a0, %lo(.L.str.19)
	add	a0, a0, a1
	lbu	a0, 0(a0)
	lw	a2, -52(s0)
	addi	a1, a2, 1
	sw	a1, -52(s0)
	addi	a1, s0, -48
	add	a1, a1, a2
	sb	a0, 0(a1)
	j	.LBB3_6
.LBB3_6:                                #   in Loop: Header=BB3_4 Depth=1
	lw	a0, -56(s0)
	addi	a0, a0, -4
	sw	a0, -56(s0)
	j	.LBB3_4
.LBB3_7:
	lw	a1, -52(s0)
	addi	a0, a1, 1
	sw	a0, -52(s0)
	addi	a0, s0, -48
	add	a2, a0, a1
	li	a1, 10
	sb	a1, 0(a2)
	lw	a1, -52(s0)
	call	print
	lw	ra, 60(sp)                      # 4-byte Folded Reload
	lw	s0, 56(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 64
	ret
.Lfunc_end3:
	.size	hex, .Lfunc_end3-hex
                                        # -- End function
	.p2align	1                               # -- Begin function hash
	.type	hash,@function
hash:                                   # @hash
# %bb.0:
	addi	sp, sp, -32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	addi	s0, sp, 32
	sw	a0, -12(s0)
	sw	a1, -16(s0)
	lw	a0, -12(s0)
	sw	a0, -20(s0)
	lui	a0, 528842
	addi	a0, a0, -571
	sw	a0, -24(s0)
	li	a0, 0
	sw	a0, -28(s0)
	j	.LBB4_1
.LBB4_1:                                # =>This Inner Loop Header: Depth=1
	lw	a0, -28(s0)
	lw	a1, -16(s0)
	bge	a0, a1, .LBB4_4
	j	.LBB4_2
.LBB4_2:                                #   in Loop: Header=BB4_1 Depth=1
	lw	a0, -24(s0)
	lw	a1, -20(s0)
	lw	a2, -28(s0)
	add	a1, a1, a2
	lbu	a1, 0(a1)
	xor	a0, a0, a1
	lui	a1, 4096
	addi	a1, a1, 403
	mul	a0, a0, a1
	sw	a0, -24(s0)
	j	.LBB4_3
.LBB4_3:                                #   in Loop: Header=BB4_1 Depth=1
	lw	a0, -28(s0)
	addi	a0, a0, 1
	sw	a0, -28(s0)
	j	.LBB4_1
.LBB4_4:
	lw	a0, -24(s0)
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.Lfunc_end4:
	.size	hash, .Lfunc_end4-hash
                                        # -- End function
	.p2align	1                               # -- Begin function average
	.type	average,@function
average:                                # @average
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	addi	s0, sp, 16
	sw	a0, -12(s0)
	li	a0, 0
	sw	a0, -16(s0)
	j	.LBB5_1
.LBB5_1:                                # =>This Inner Loop Header: Depth=1
	lw	a0, -16(s0)
	lw	a1, -12(s0)
	bge	a0, a1, .LBB5_4
	j	.LBB5_2
.LBB5_2:                                #   in Loop: Header=BB5_1 Depth=1
	lw	a2, -16(s0)
	lui	a0, %hi(b1)
	addi	a0, a0, %lo(b1)
	add	a0, a0, a2
	lbu	a0, 0(a0)
	lui	a1, %hi(b2)
	addi	a1, a1, %lo(b2)
	add	a1, a1, a2
	lbu	a1, 0(a1)
	add	a0, a0, a1
	addi	a0, a0, 1
	srli	a0, a0, 1
	lui	a1, %hi(b3)
	addi	a1, a1, %lo(b3)
	add	a1, a1, a2
	sb	a0, 0(a1)
	j	.LBB5_3
.LBB5_3:                                #   in Loop: Header=BB5_1 Depth=1
	lw	a0, -16(s0)
	addi	a0, a0, 1
	sw	a0, -16(s0)
	j	.LBB5_1
.LBB5_4:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end5:
	.size	average, .Lfunc_end5-average
                                        # -- End function
	.p2align	1                               # -- Begin function halves
	.type	halves,@function
halves:                                 # @halves
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	addi	s0, sp, 16
	sw	a0, -12(s0)
	li	a0, 0
	sw	a0, -16(s0)
	j	.LBB6_1
.LBB6_1:                                # =>This Inner Loop Header: Depth=1
	lw	a0, -16(s0)
	lw	a1, -12(s0)
	bge	a0, a1, .LBB6_4
	j	.LBB6_2
.LBB6_2:                                #   in Loop: Header=BB6_1 Depth=1
	lw	a0, -16(s0)
	slli	a2, a0, 1
	lui	a0, %hi(h1)
	addi	a0, a0, %lo(h1)
	add	a0, a0, a2
	lh	a0, 0(a0)
	lui	a1, %hi(h2)
	addi	a1, a1, %lo(h2)
	add	a1, a1, a2
	lh	a1, 0(a1)
	mul	a0, a0, a1
	srli	a0, a0, 15
	lui	a1, %hi(h3)
	addi	a1, a1, %lo(h3)
	add	a1, a1, a2
	sh	a0, 0(a1)
	j	.LBB6_3
.LBB6_3:                                #   in Loop: Header=BB6_1 Depth=1
	lw	a0, -16(s0)
	addi	a0, a0, 1
	sw	a0, -16(s0)
	j	.LBB6_1
.LBB6_4:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end6:
	.size	halves, .Lfunc_end6-halves
                                        # -- End function
	.p2align	1                               # -- Begin function dot
	.type	dot,@function
dot:                                    # @dot
# %bb.0:
	addi	sp, sp, -32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	addi	s0, sp, 32
	sw	a0, -12(s0)
	li	a0, 0
	sw	a0, -16(s0)
	sw	a0, -20(s0)
	j	.LBB7_1
.LBB7_1:                                # =>This Inner Loop Header: Depth=1
	lw	a0, -20(s0)
	lw	a1, -12(s0)
	bge	a0, a1, .LBB7_4
	j	.LBB7_2
.LBB7_2:                                #   in Loop: Header=BB7_1 Depth=1
	lw	a0, -20(s0)
	slli	a2, a0, 1
	lui	a0, %hi(h1)
	addi	a0, a0, %lo(h1)
	add	a0, a0, a2
	lh	a0, 0(a0)
	lui	a1, %hi(h2)
	addi	a1, a1, %lo(h2)
	add	a1, a1, a2
	lh	a1, 0(a1)
	mul	a1, a0, a1
	lw	a0, -16(s0)
	add	a0, a0, a1
	sw	a0, -16(s0)
	j	.LBB7_3
.LBB7_3:                                #   in Loop: Header=BB7_1 Depth=1
	lw	a0, -20(s0)
	addi	a0, a0, 1
	sw	a0, -20(s0)
	j	.LBB7_1
.LBB7_4:
	lw	a0, -16(s0)
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.Lfunc_end7:
	.size	dot, .Lfunc_end7-dot
                                        # -- End function
	.p2align	1                               # -- Begin function wide
	.type	wide,@function
wide:                                   # @wide
# %bb.0:
	addi	sp, sp, -32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	addi	s0, sp, 32
	sw	a0, -12(s0)
	li	a0, 0
	sw	a0, -20(s0)
	sw	a0, -24(s0)
	sw	a0, -28(s0)
	j	.LBB8_1
.LBB8_1:                                # =>This Inner Loop Header: Depth=1
	lw	a0, -28(s0)
	lw	a1, -12(s0)
	bge	a0, a1, .LBB8_4
	j	.LBB8_2
.LBB8_2:                                #   in Loop: Header=BB8_1 Depth=1
	lw	a0, -28(s0)
	slli	a2, a0, 2
	lui	a0, %hi(w1)
	addi	a0, a0, %lo(w1)
	add	a0, a0, a2
	lw	a0, 0(a0)
	lui	a1, %hi(w2)
	addi	a1, a1, %lo(w2)
	add	a1, a1, a2
	lw	a2, 0(a1)
	mul	a1, a0, a2
	mulh	a3, a0, a2
	lw	a2, -24(s0)
	lw	a0, -20(s0)
	add	a0, a0, a3
	add	a1, a1, a2
	sltu	a2, a1, a2
	add	a0, a0, a2
	sw	a1, -24(s0)
	sw	a0, -20(s0)
	j	.LBB8_3
.LBB8_3:                                #   in Loop: Header=BB8_1 Depth=1
	lw	a0, -28(s0)
	addi	a0, a0, 1
	sw	a0, -28(s0)
	j	.LBB8_1
.LBB8_4:
	lw	a0, -24(s0)
	lw	a1, -20(s0)
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.Lfunc_end8:
	.size	wide, .Lfunc_end8-wide
                                        # -- End function
	.p2align	1                               # -- Begin function choose
	.type	choose,@function
choose:                                 # @choose
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	addi	s0, sp, 16
	sw	a0, -12(s0)
	li	a0, 0
	sw	a0, -16(s0)
	j	.LBB9_1
.LBB9_1:                                # =>This Inner Loop Header: Depth=1
	lw	a0, -16(s0)
	lw	a1, -12(s0)
	bge	a0, a1, .LBB9_9
	j	.LBB9_2
.LBB9_2:                                #   in Loop: Header=BB9_1 Depth=1
	lw	a0, -16(s0)
	slli	a2, a0, 2
	lui	a0, %hi(w1)
	addi	a0, a0, %lo(w1)
	add	a0, a0, a2
	lw	a1, 0(a0)
	lui	a0, %hi(w2)
	addi	a0, a0, %lo(w2)
	add	a0, a0, a2
	lw	a0, 0(a0)
	bge	a0, a1, .LBB9_4
	j	.LBB9_3
.LBB9_3:                                #   in Loop: Header=BB9_1 Depth=1
	lw	a0, -16(s0)
	slli	a2, a0, 2
	lui	a0, %hi(w1)
	addi	a0, a0, %lo(w1)
	add	a0, a0, a2
	lw	a0, 0(a0)
	lui	a1, %hi(w2)
	addi	a1, a1, %lo(w2)
	add	a1, a1, a2
	lw	a1, 0(a1)
	sub	a0, a0, a1
	lui	a1, %hi(w3)
	addi	a1, a1, %lo(w3)
	add	a1, a1, a2
	sw	a0, 0(a1)
	j	.LBB9_7
.LBB9_4:                                #   in Loop: Header=BB9_1 Depth=1
	lw	a0, -16(s0)
	slli	a1, a0, 2
	lui	a0, %hi(w2)
	addi	a0, a0, %lo(w2)
	add	a0, a0, a1
	lbu	a0, 0(a0)
	andi	a0, a0, 1
	beqz	a0, .LBB9_6
	j	.LBB9_5
.LBB9_5:                                #   in Loop: Header=BB9_1 Depth=1
	lw	a0, -16(s0)
	slli	a2, a0, 2
	lui	a0, %hi(w2)
	addi	a0, a0, %lo(w2)
	add	a0, a0, a2
	lw	a1, 0(a0)
	lui	a0, 599186
	addi	a0, a0, 1171
	mulh	a0, a1, a0
	add	a0, a0, a1
	srli	a1, a0, 31
	srai	a0, a0, 2
	add	a0, a0, a1
	lui	a1, %hi(w3)
	addi	a1, a1, %lo(w3)
	add	a1, a1, a2
	sw	a0, 0(a1)
	j	.LBB9_6
.LBB9_6:                                #   in Loop: Header=BB9_1 Depth=1
	j	.LBB9_7
.LBB9_7:                                #   in Loop: Header=BB9_1 Depth=1
	j	.LBB9_8
.LBB9_8:                                #   in Loop: Header=BB9_1 Depth=1
	lw	a0, -16(s0)
	addi	a0, a0, 1
	sw	a0, -16(s0)
	j	.LBB9_1
.LBB9_9:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end9:
	.size	choose, .Lfunc_end9-choose
                                        # -- End function
	.p2align	1                               # -- Begin function divide
	.type	divide,@function
divide:                                 # @divide
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	addi	s0, sp, 16
	sw	a0, -12(s0)
	li	a0, 0
	sw	a0, -16(s0)
	j	.LBB10_1
.LBB10_1:                               # =>This Inner Loop Header: Depth=1
	lw	a0, -16(s0)
	lw	a1, -12(s0)
	bge	a0, a1, .LBB10_4
	j	.LBB10_2
.LBB10_2:                               #   in Loop: Header=BB10_1 Depth=1
	lw	a3, -16(s0)
	slli	a2, a3, 2
	lui	a0, %hi(w1)
	addi	a0, a0, %lo(w1)
	add	a0, a0, a2
	lw	a1, 0(a0)
	lui	a0, %hi(w2)
	addi	a0, a0, %lo(w2)
	add	a0, a0, a2
	lw	a0, 0(a0)
	ori	a0, a0, 1
	div	a0, a1, a0
	slli	a4, a3, 1
	lui	a3, %hi(h1)
	addi	a3, a3, %lo(h1)
	add	a3, a3, a4
	lh	a3, 0(a3)
	ori	a3, a3, 1
	rem	a1, a1, a3
	add	a0, a0, a1
	lui	a1, %hi(w3)
	addi	a1, a1, %lo(w3)
	add	a1, a1, a2
	sw	a0, 0(a1)
	j	.LBB10_3
.LBB10_3:                               #   in Loop: Header=BB10_1 Depth=1
	lw	a0, -16(s0)
	addi	a0, a0, 1
	sw	a0, -16(s0)
	j	.LBB10_1
.LBB10_4:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end10:
	.size	divide, .Lfunc_end10-divide
                                        # -- End function
	.p2align	1                               # -- Begin function spread
	.type	spread,@function
spread:                                 # @spread
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	addi	s0, sp, 16
	sw	a0, -12(s0)
	li	a0, 0
	sw	a0, -16(s0)
	j	.LBB11_1
.LBB11_1:                               # =>This Inner Loop Header: Depth=1
	lw	a0, -16(s0)
	lw	a1, -12(s0)
	bge	a0, a1, .LBB11_4
	j	.LBB11_2
.LBB11_2:                               #   in Loop: Header=BB11_1 Depth=1
	lw	a2, -16(s0)
	slli	a1, a2, 2
	lui	a0, %hi(w1)
	addi	a0, a0, %lo(w1)
	add	a1, a1, a0
	lw	a1, 0(a1)
	li	a3, 12
	mul	a4, a2, a3
	lui	a2, %hi(w3)
	addi	a2, a2, %lo(w3)
	add	a4, a4, a2
	sw	a1, 0(a4)
	lw	a5, -16(s0)
	lui	a1, %hi(w2)
	addi	a4, a1, %lo(w2)
	slli	a1, a5, 2
	add	a1, a1, a4
	lw	a1, 0(a1)
	mul	a5, a5, a3
	add	a5, a5, a2
	sw	a1, 4(a5)
	lw	a1, -16(s0)
	slli	a5, a1, 2
	add	a0, a0, a5
	lw	a0, 0(a0)
	add	a4, a4, a5
	lw	a4, 0(a4)
	xor	a0, a0, a4
	mul	a1, a1, a3
	add	a1, a1, a2
	sw	a0, 8(a1)
	j	.LBB11_3
.LBB11_3:                               #   in Loop: Header=BB11_1 Depth=1
	lw	a0, -16(s0)
	addi	a0, a0, 1
	sw	a0, -16(s0)
	j	.LBB11_1
.LBB11_4:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end11:
	.size	spread, .Lfunc_end11-spread
                                        # -- End function
	.p2align	1                               # -- Begin function collect
	.type	collect,@function
collect:                                # @collect
# %bb.0:
	addi	sp, sp, -32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	addi	s0, sp, 32
	sw	a0, -12(s0)
	li	a0, 0
	sw	a0, -16(s0)
	sw	a0, -20(s0)
	sw	a0, -24(s0)
	sw	a0, -28(s0)
	j	.LBB12_1
.LBB12_1:                               # =>This Inner Loop Header: Depth=1
	lw	a0, -28(s0)
	lw	a1, -12(s0)
	bge	a0, a1, .LBB12_4
	j	.LBB12_2
.LBB12_2:                               #   in Loop: Header=BB12_1 Depth=1
	lw	a0, -28(s0)
	li	a2, 12
	mul	a0, a0, a2
	lui	a1, %hi(w3)
	addi	a1, a1, %lo(w3)
	add	a0, a0, a1
	lw	a3, 0(a0)
	lw	a0, -16(s0)
	add	a0, a0, a3
	sw	a0, -16(s0)
	lw	a0, -28(s0)
	mul	a0, a0, a2
	add	a0, a0, a1
	lw	a3, 4(a0)
	lw	a0, -20(s0)
	xor	a0, a0, a3
	sw	a0, -20(s0)
	lw	a0, -28(s0)
	mul	a0, a0, a2
	add	a0, a0, a1
	lw	a0, 8(a0)
	srai	a1, a0, 3
	lw	a0, -24(s0)
	add	a0, a0, a1
	sw	a0, -24(s0)
	j	.LBB12_3
.LBB12_3:                               #   in Loop: Header=BB12_1 Depth=1
	lw	a0, -28(s0)
	addi	a0, a0, 1
	sw	a0, -28(s0)
	j	.LBB12_1
.LBB12_4:
	lw	a0, -16(s0)
	lw	a1, -20(s0)
	xor	a0, a0, a1
	lw	a1, -24(s0)
	xor	a0, a0, a1
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.Lfunc_end12:
	.size	collect, .Lfunc_end12-collect
                                        # -- End function
	.p2align	1                               # -- Begin function lookup
	.type	lookup,@function
lookup:                                 # @lookup
# %bb.0:
	addi	sp, sp, -32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	addi	s0, sp, 32
	sw	a0, -12(s0)
	li	a0, 0
	sw	a0, -16(s0)
	sw	a0, -20(s0)
	j	.LBB13_1
.LBB13_1:                               # =>This Inner Loop Header: Depth=1
	lw	a0, -20(s0)
	lw	a1, -12(s0)
	bge	a0, a1, .LBB13_4
	j	.LBB13_2
.LBB13_2:                               #   in Loop: Header=BB13_1 Depth=1
	lw	a1, -20(s0)
	lui	a0, %hi(b1)
	addi	a0, a0, %lo(b1)
	add	a0, a0, a1
	lbu	a0, 0(a0)
	lui	a1, 5165
	addi	a1, a1, 1635
	mulhu	a1, a0, a1
	li	a2, 203
	mul	a1, a1, a2
	sub	a0, a0, a1
	slli	a1, a0, 2
	lui	a0, %hi(w1)
	addi	a0, a0, %lo(w1)
	add	a0, a0, a1
	lw	a1, 0(a0)
	lw	a0, -16(s0)
	add	a0, a0, a1
	sw	a0, -16(s0)
	j	.LBB13_3
.LBB13_3:                               #   in Loop: Header=BB13_1 Depth=1
	lw	a0, -20(s0)
	addi	a0, a0, 1
	sw	a0, -20(s0)
	j	.LBB13_1
.LBB13_4:
	lw	a0, -16(s0)
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.Lfunc_end13:
	.size	lookup, .Lfunc_end13-lookup
                                        # -- End function
	.p2align	1                               # -- Begin function longs
	.type	longs,@function
longs:                                  # @longs
# %bb.0:
	addi	sp, sp, -48
	sw	ra, 44(sp)                      # 4-byte Folded Spill
	sw	s0, 40(sp)                      # 4-byte Folded Spill
	addi	s0, sp, 48
	sw	a0, -12(s0)
	li	a0, 0
	sw	a0, -16(s0)
	j	.LBB14_1
.LBB14_1:                               # =>This Inner Loop Header: Depth=1
	lw	a0, -16(s0)
	lw	a1, -12(s0)
	bge	a0, a1, .LBB14_6
	j	.LBB14_2
.LBB14_2:                               #   in Loop: Header=BB14_1 Depth=1
	lw	a3, -16(s0)
	sw	a3, -40(s0)                     # 4-byte Folded Spill
	slli	a1, a3, 3
	sw	a1, -36(s0)                     # 4-byte Folded Spill
	lui	a0, %hi(d1)
	addi	a0, a0, %lo(d1)
	add	a0, a0, a1
	lw	a2, 0(a0)
	sw	a2, -32(s0)                     # 4-byte Folded Spill
	lw	a1, 4(a0)
	andi	a0, a3, 63
	sll	a1, a1, a3
	srli	a3, a2, 1
	not	a4, a0
	srl	a3, a3, a4
	or	a1, a1, a3
	sll	a2, a2, a0
	sw	a2, -28(s0)                     # 4-byte Folded Spill
	addi	a0, a0, -32
	sw	a0, -24(s0)                     # 4-byte Folded Spill
	sw	a1, -20(s0)                     # 4-byte Folded Spill
	bltz	a0, .LBB14_4
# %bb.3:                                #   in Loop: Header=BB14_1 Depth=1
	lw	a0, -28(s0)                     # 4-byte Folded Reload
	sw	a0, -20(s0)                     # 4-byte Folded Spill
.LBB14_4:                               #   in Loop: Header=BB14_1 Depth=1
	lw	a2, -36(s0)                     # 4-byte Folded Reload
	lw	a1, -24(s0)                     # 4-byte Folded Reload
	lw	a3, -32(s0)                     # 4-byte Folded Reload
	lw	a4, -40(s0)                     # 4-byte Folded Reload
	lw	a0, -20(s0)                     # 4-byte Folded Reload
	sll	a3, a3, a4
	srai	a1, a1, 31
	and	a3, a3, a1
	lui	a1, %hi(d2)
	addi	a1, a1, %lo(d2)
	add	a1, a1, a2
	lw	a4, 0(a1)
	lw	a2, 4(a1)
	slli	a5, a2, 25
	srli	a4, a4, 7
	or	a4, a4, a5
	srli	a6, a2, 7
	slli	a2, a4, 2
	add	a2, a2, a4
	slli	a5, a6, 2
	add	a5, a5, a6
	li	a6, 5
	mulhu	a4, a4, a6
	add	a4, a4, a5
	add	a0, a0, a4
	add	a2, a2, a3
	sltu	a3, a2, a3
	add	a0, a0, a3
	sw	a2, 0(a1)
	sw	a0, 4(a1)
	j	.LBB14_5
.LBB14_5:                               #   in Loop: Header=BB14_1 Depth=1
	lw	a0, -16(s0)
	addi	a0, a0, 1
	sw	a0, -16(s0)
	j	.LBB14_1
.LBB14_6:
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	lw	s0, 40(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.Lfunc_end14:
	.size	longs, .Lfunc_end14-longs
                                        # -- End function
	.p2align	1                               # -- Begin function largest
	.type	largest,@function
largest:                                # @largest
# %bb.0:
	addi	sp, sp, -32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	addi	s0, sp, 32
	sw	a0, -12(s0)
	lui	a0, 524288
	addi	a0, a0, 1
	sw	a0, -16(s0)
	li	a0, 0
	sw	a0, -20(s0)
	j	.LBB15_1
.LBB15_1:                               # =>This Inner Loop Header: Depth=1
	lw	a0, -20(s0)
	lw	a1, -12(s0)
	bge	a0, a1, .LBB15_7
	j	.LBB15_2
.LBB15_2:                               #   in Loop: Header=BB15_1 Depth=1
	lw	a0, -20(s0)
	slli	a1, a0, 2
	lui	a0, %hi(w1)
	addi	a0, a0, %lo(w1)
	add	a0, a0, a1
	lw	a1, 0(a0)
	lw	a0, -16(s0)
	bge	a0, a1, .LBB15_4
	j	.LBB15_3
.LBB15_3:                               #   in Loop: Header=BB15_1 Depth=1
	lw	a0, -20(s0)
	slli	a1, a0, 2
	lui	a0, %hi(w1)
	addi	a0, a0, %lo(w1)
	add	a0, a0, a1
	lw	a0, 0(a0)
	sw	a0, -24(s0)                     # 4-byte Folded Spill
	j	.LBB15_5
.LBB15_4:                               #   in Loop: Header=BB15_1 Depth=1
	lw	a0, -16(s0)
	sw	a0, -24(s0)                     # 4-byte Folded Spill
	j	.LBB15_5
.LBB15_5:                               #   in Loop: Header=BB15_1 Depth=1
	lw	a0, -24(s0)                     # 4-byte Folded Reload
	sw	a0, -16(s0)
	j	.LBB15_6
.LBB15_6:                               #   in Loop: Header=BB15_1 Depth=1
	lw	a0, -20(s0)
	addi	a0, a0, 1
	sw	a0, -20(s0)
	j	.LBB15_1
.LBB15_7:
	lw	a0, -16(s0)
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.Lfunc_end15:
	.size	largest, .Lfunc_end15-largest
                                        # -- End function
	.p2align	1                               # -- Begin function backwards
	.type	backwards,@function
backwards:                              # @backwards
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	addi	s0, sp, 16
	sw	a0, -12(s0)
	li	a0, 0
	sw	a0, -16(s0)
	j	.LBB16_1
.LBB16_1:                               # =>This Inner Loop Header: Depth=1
	lw	a0, -16(s0)
	lw	a1, -12(s0)
	bge	a0, a1, .LBB16_4
	j	.LBB16_2
.LBB16_2:                               #   in Loop: Header=BB16_1 Depth=1
	lw	a2, -12(s0)
	lw	a1, -16(s0)
	not	a0, a1
	add	a0, a0, a2
	slli	a2, a0, 2
	lui	a0, %hi(w1)
	addi	a0, a0, %lo(w1)
	add	a0, a0, a2
	lw	a0, 0(a0)
	slli	a2, a1, 2
	lui	a1, %hi(w3)
	addi	a1, a1, %lo(w3)
	add	a1, a1, a2
	sw	a0, 0(a1)
	j	.LBB16_3
.LBB16_3:                               #   in Loop: Header=BB16_1 Depth=1
	lw	a0, -16(s0)
	addi	a0, a0, 1
	sw	a0, -16(s0)
	j	.LBB16_1
.LBB16_4:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end16:
	.size	backwards, .Lfunc_end16-backwards
                                        # -- End function
	.p2align	1                               # -- Begin function length
	.type	length,@function
length:                                 # @length
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	addi	s0, sp, 16
	sw	a0, -12(s0)
	li	a0, 0
	sw	a0, -16(s0)
	j	.LBB17_1
.LBB17_1:                               # =>This Inner Loop Header: Depth=1
	lw	a0, -12(s0)
	lw	a1, -16(s0)
	add	a0, a0, a1
	lbu	a0, 0(a0)
	beqz	a0, .LBB17_3
	j	.LBB17_2
.LBB17_2:                               #   in Loop: Header=BB17_1 Depth=1
	lw	a0, -16(s0)
	addi	a0, a0, 1
	sw	a0, -16(s0)
	j	.LBB17_1
.LBB17_3:
	lw	a0, -16(s0)
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end17:
	.size	length, .Lfunc_end17-length
                                        # -- End function
	.p2align	1                               # -- Begin function floats
	.type	floats,@function
floats:                                 # @floats
# %bb.0:
	addi	sp, sp, -48
	sw	ra, 44(sp)                      # 4-byte Folded Spill
	sw	s0, 40(sp)                      # 4-byte Folded Spill
	addi	s0, sp, 48
                                        # kill: def $x12 killed $x11
	sw	a0, -12(s0)
	sw	a1, -16(s0)
	li	a0, 0
	sw	a0, -20(s0)
	j	.LBB18_1
.LBB18_1:                               # =>This Inner Loop Header: Depth=1
	lw	a0, -20(s0)
	lw	a1, -12(s0)
	bge	a0, a1, .LBB18_4
	j	.LBB18_2
.LBB18_2:                               #   in Loop: Header=BB18_1 Depth=1
	lw	a0, -20(s0)
	slli	a1, a0, 2
	sw	a1, -24(s0)                     # 4-byte Folded Spill
	lui	a0, %hi(f1)
	addi	a0, a0, %lo(f1)
	add	a0, a0, a1
	lw	a0, 0(a0)
	sw	a0, -36(s0)                     # 4-byte Folded Spill
	lw	a1, -16(s0)
	call	__mulsf3
	lw	a2, -24(s0)                     # 4-byte Folded Reload
	mv	a1, a0
	lw	a0, -36(s0)                     # 4-byte Folded Reload
	sw	a1, -28(s0)                     # 4-byte Folded Spill
	lui	a1, %hi(f2)
	addi	a1, a1, %lo(f2)
	add	a1, a1, a2
	lw	a1, 0(a1)
	sw	a1, -32(s0)                     # 4-byte Folded Spill
	lui	a1, 263168
	call	__addsf3
	mv	a1, a0
	lw	a0, -32(s0)                     # 4-byte Folded Reload
	call	__divsf3
	mv	a1, a0
	lw	a0, -28(s0)                     # 4-byte Folded Reload
	call	__addsf3
	lw	a2, -24(s0)                     # 4-byte Folded Reload
	lui	a1, %hi(f3)
	addi	a1, a1, %lo(f3)
	add	a1, a1, a2
	sw	a0, 0(a1)
	j	.LBB18_3
.LBB18_3:                               #   in Loop: Header=BB18_1 Depth=1
	lw	a0, -20(s0)
	addi	a0, a0, 1
	sw	a0, -20(s0)
	j	.LBB18_1
.LBB18_4:
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	lw	s0, 40(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.Lfunc_end18:
	.size	floats, .Lfunc_end18-floats
                                        # -- End function
	.p2align	1                               # -- Begin function roots
	.type	roots,@function
roots:                                  # @roots
# %bb.0:
	addi	sp, sp, -32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	addi	s0, sp, 32
	sw	a0, -12(s0)
	li	a0, 0
	sw	a0, -16(s0)
	j	.LBB19_1
.LBB19_1:                               # =>This Inner Loop Header: Depth=1
	lw	a0, -16(s0)
	lw	a1, -12(s0)
	bge	a0, a1, .LBB19_7
	j	.LBB19_2
.LBB19_2:                               #   in Loop: Header=BB19_1 Depth=1
	lw	a0, -16(s0)
	slli	a1, a0, 2
	lui	a0, %hi(f1)
	addi	a0, a0, %lo(f1)
	add	a0, a0, a1
	lw	a0, 0(a0)
	li	a1, 0
	call	__ltsf2
	bgez	a0, .LBB19_4
	j	.LBB19_3
.LBB19_3:                               #   in Loop: Header=BB19_1 Depth=1
	lw	a0, -16(s0)
	slli	a1, a0, 2
	lui	a0, %hi(f1)
	addi	a0, a0, %lo(f1)
	add	a0, a0, a1
	lw	a0, 0(a0)
	lui	a1, 524288
	xor	a0, a0, a1
	sw	a0, -20(s0)                     # 4-byte Folded Spill
	j	.LBB19_5
.LBB19_4:                               #   in Loop: Header=BB19_1 Depth=1
	lw	a0, -16(s0)
	slli	a1, a0, 2
	lui	a0, %hi(f1)
	addi	a0, a0, %lo(f1)
	add	a0, a0, a1
	lw	a0, 0(a0)
	call	sqrtf
	sw	a0, -20(s0)                     # 4-byte Folded Spill
	j	.LBB19_5
.LBB19_5:                               #   in Loop: Header=BB19_1 Depth=1
	lw	a0, -20(s0)                     # 4-byte Folded Reload
	lw	a1, -16(s0)
	slli	a2, a1, 2
	lui	a1, %hi(f3)
	addi	a1, a1, %lo(f3)
	add	a1, a1, a2
	sw	a0, 0(a1)
	j	.LBB19_6
.LBB19_6:                               #   in Loop: Header=BB19_1 Depth=1
	lw	a0, -16(s0)
	addi	a0, a0, 1
	sw	a0, -16(s0)
	j	.LBB19_1
.LBB19_7:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.Lfunc_end19:
	.size	roots, .Lfunc_end19-roots
                                        # -- End function
	.p2align	1                               # -- Begin function ordered
	.type	ordered,@function
ordered:                                # @ordered
# %bb.0:
	addi	sp, sp, -32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	addi	s0, sp, 32
	sw	a0, -12(s0)
	li	a0, 0
	sw	a0, -20(s0)
	sw	a0, -24(s0)
	sw	a0, -28(s0)
	j	.LBB20_1
.LBB20_1:                               # =>This Inner Loop Header: Depth=1
	lw	a0, -28(s0)
	lw	a1, -12(s0)
	bge	a0, a1, .LBB20_4
	j	.LBB20_2
.LBB20_2:                               #   in Loop: Header=BB20_1 Depth=1
	lw	a0, -28(s0)
	slli	a3, a0, 3
	lui	a0, %hi(g1)
	addi	a0, a0, %lo(g1)
	add	a1, a0, a3
	lw	a0, 0(a1)
	lw	a1, 4(a1)
	lui	a2, %hi(g2)
	addi	a2, a2, %lo(g2)
	add	a3, a3, a2
	lw	a2, 0(a3)
	lw	a3, 4(a3)
	call	__muldf3
	mv	a2, a0
	mv	a3, a1
	lw	a0, -24(s0)
	lw	a1, -20(s0)
	call	__adddf3
	sw	a1, -20(s0)
	sw	a0, -24(s0)
	j	.LBB20_3
.LBB20_3:                               #   in Loop: Header=BB20_1 Depth=1
	lw	a0, -28(s0)
	addi	a0, a0, 1
	sw	a0, -28(s0)
	j	.LBB20_1
.LBB20_4:
	lw	a0, -24(s0)
	lw	a1, -20(s0)
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.Lfunc_end20:
	.size	ordered, .Lfunc_end20-ordered
                                        # -- End function
	.p2align	1                               # -- Begin function convert
	.type	convert,@function
convert:                                # @convert
# %bb.0:
	addi	sp, sp, -48
	sw	ra, 44(sp)                      # 4-byte Folded Spill
	sw	s0, 40(sp)                      # 4-byte Folded Spill
	addi	s0, sp, 48
	sw	a0, -12(s0)
	li	a0, 0
	sw	a0, -16(s0)
	j	.LBB21_1
.LBB21_1:                               # =>This Inner Loop Header: Depth=1
	lw	a0, -16(s0)
	lw	a1, -12(s0)
	bge	a0, a1, .LBB21_4
	j	.LBB21_2
.LBB21_2:                               #   in Loop: Header=BB21_1 Depth=1
	lw	a0, -16(s0)
	slli	a1, a0, 2
	sw	a1, -40(s0)                     # 4-byte Folded Spill
	lui	a0, %hi(f1)
	addi	a0, a0, %lo(f1)
	add	a0, a0, a1
	lw	a0, 0(a0)
	call	__fixsfsi
	lw	a2, -40(s0)                     # 4-byte Folded Reload
	lui	a1, %hi(w3)
	addi	a1, a1, %lo(w3)
	add	a1, a1, a2
	sw	a0, 0(a1)
	lw	a1, -16(s0)
	sw	a1, -32(s0)                     # 4-byte Folded Spill
	lui	a0, %hi(f2)
	addi	a0, a0, %lo(f2)
	sw	a0, -28(s0)                     # 4-byte Folded Spill
	slli	a1, a1, 2
	add	a0, a0, a1
	lw	a0, 0(a0)
	sw	a0, -36(s0)                     # 4-byte Folded Spill
	lui	a0, %hi(w1)
	addi	a0, a0, %lo(w1)
	add	a0, a0, a1
	lw	a0, 0(a0)
	call	__floatsisf
	mv	a1, a0
	lw	a0, -36(s0)                     # 4-byte Folded Reload
	call	__addsf3
	call	__extendsfdf2
	lw	a4, -32(s0)                     # 4-byte Folded Reload
	mv	a2, a0
	lw	a0, -28(s0)                     # 4-byte Folded Reload
	sw	a2, -24(s0)                     # 4-byte Folded Spill
	mv	a3, a1
	lw	a1, -24(s0)                     # 4-byte Folded Reload
	lui	a2, %hi(g2)
	addi	a2, a2, %lo(g2)
	slli	a4, a4, 3
	add	a2, a2, a4
	sw	a3, 4(a2)
	sw	a1, 0(a2)
	lw	a1, -16(s0)
	sw	a1, -20(s0)                     # 4-byte Folded Spill
	slli	a1, a1, 2
	add	a0, a0, a1
	lw	a0, 0(a0)
	call	__fixsfsi
	lw	a2, -20(s0)                     # 4-byte Folded Reload
	lui	a1, %hi(h3)
	addi	a1, a1, %lo(h3)
	slli	a2, a2, 1
	add	a1, a1, a2
	sh	a0, 0(a1)
	j	.LBB21_3
.LBB21_3:                               #   in Loop: Header=BB21_1 Depth=1
	lw	a0, -16(s0)
	addi	a0, a0, 1
	sw	a0, -16(s0)
	j	.LBB21_1
.LBB21_4:
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	lw	s0, 40(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.Lfunc_end21:
	.size	convert, .Lfunc_end21-convert
                                        # -- End function
	.p2align	1                               # -- Begin function next
	.type	next,@function
next:                                   # @next
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	addi	s0, sp, 16
	lui	a0, %hi(seed)
	lw	a1, %lo(seed)(a0)
	slli	a2, a1, 13
	xor	a1, a1, a2
	sw	a1, %lo(seed)(a0)
	lw	a1, %lo(seed)(a0)
	srli	a2, a1, 17
	xor	a1, a1, a2
	sw	a1, %lo(seed)(a0)
	lw	a1, %lo(seed)(a0)
	slli	a2, a1, 5
	xor	a1, a1, a2
	sw	a1, %lo(seed)(a0)
	lw	a0, %lo(seed)(a0)
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end22:
	.size	next, .Lfunc_end22-next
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
.Lfunc_end23:
	.size	print, .Lfunc_end23-print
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
.Lfunc_end24:
	.size	sys3, .Lfunc_end24-sys3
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

	.type	.L.str.14,@object               # @.str.14
.L.str.14:
	.asciz	"a string of forty-three characters, or so it is"
	.size	.L.str.14, 48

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
	.addrsig_sym fill
	.addrsig_sym bytes
	.addrsig_sym hex
	.addrsig_sym hash
	.addrsig_sym average
	.addrsig_sym halves
	.addrsig_sym dot
	.addrsig_sym wide
	.addrsig_sym choose
	.addrsig_sym divide
	.addrsig_sym spread
	.addrsig_sym collect
	.addrsig_sym lookup
	.addrsig_sym longs
	.addrsig_sym largest
	.addrsig_sym backwards
	.addrsig_sym length
	.addrsig_sym floats
	.addrsig_sym roots
	.addrsig_sym ordered
	.addrsig_sym convert
	.addrsig_sym next
	.addrsig_sym print
	.addrsig_sym sys3
	.addrsig_sym sqrtf
	.addrsig_sym b3
	.addrsig_sym h3
	.addrsig_sym w3
	.addrsig_sym d2
	.addrsig_sym f3
	.addrsig_sym g2
	.addrsig_sym b1
	.addrsig_sym b2
	.addrsig_sym h1
	.addrsig_sym h2
	.addrsig_sym w1
	.addrsig_sym w2
	.addrsig_sym d1
	.addrsig_sym f1
	.addrsig_sym f2
	.addrsig_sym g1
	.addrsig_sym seed
