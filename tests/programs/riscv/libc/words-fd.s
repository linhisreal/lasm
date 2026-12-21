# exit: 4
	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"words.c"
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -176
	sw	ra, 172(sp)                     # 4-byte Folded Spill
	sw	s0, 168(sp)                     # 4-byte Folded Spill
	sw	s1, 164(sp)                     # 4-byte Folded Spill
	sw	s2, 160(sp)                     # 4-byte Folded Spill
	sw	s3, 156(sp)                     # 4-byte Folded Spill
	sw	s4, 152(sp)                     # 4-byte Folded Spill
	sw	s5, 148(sp)                     # 4-byte Folded Spill
	sw	s6, 144(sp)                     # 4-byte Folded Spill
	sw	s7, 140(sp)                     # 4-byte Folded Spill
	sw	s8, 136(sp)                     # 4-byte Folded Spill
	sw	s9, 132(sp)                     # 4-byte Folded Spill
	sw	s10, 128(sp)                    # 4-byte Folded Spill
	sw	s11, 124(sp)                    # 4-byte Folded Spill
	lui	a0, 269413
	addi	s3, a0, -403
	lui	a0, 3
	addi	s4, a0, 57
	lui	s5, 8
	addi	s5, s5, -1
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	lui	a1, %hi(.L.str.2)
	addi	a1, a1, %lo(.L.str.2)
	call	strcasestr
	mv	s0, a0
	lui	a0, %hi(.L.str.3)
	addi	a0, a0, %lo(.L.str.3)
	lui	a1, %hi(.L.str.4)
	addi	a1, a1, %lo(.L.str.4)
	call	strcasestr
	seqz	s1, a0
	lui	a0, %hi(.L.str.5)
	addi	a0, a0, %lo(.L.str.5)
	lui	a1, %hi(.L.str.6)
	addi	a1, a1, %lo(.L.str.6)
	call	strcasestr
	mv	a3, a0
	lui	a0, %hi(.L.str)
	addi	a0, a0, %lo(.L.str)
	mv	a1, s0
	mv	a2, s1
	call	printf
	li	s8, 0
	li	s11, 0
	lui	s2, %hi(seed)
	lui	a0, 5
	addi	s6, a0, -315
	li	s7, 13
	addi	s10, sp, 84
	li	s9, 400
	lui	a0, 6
	addi	s0, a0, 1639
	lui	a0, %hi(.L.str.7)
	addi	s1, a0, %lo(.L.str.7)
	j	.LBB0_3
.LBB0_1:                                #   in Loop: Header=BB0_3 Depth=1
	li	a0, 99
.LBB0_2:                                #   in Loop: Header=BB0_3 Depth=1
	slli	a1, s8, 5
	sub	s8, a0, s8
	addi	s11, s11, 1
	add	s8, s8, a1
	beq	s11, s9, .LBB0_13
.LBB0_3:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_5 Depth 2
                                        #     Child Loop BB0_9 Depth 2
	lw	a0, %lo(seed)(s2)
	mul	a0, a0, s3
	add	a0, a0, s4
	srli	a1, a0, 16
	and	a1, a1, s5
	mul	a2, a1, s6
	srli	a2, a2, 18
	mul	a2, a2, s7
	sub	a1, a1, a2
	slli	a1, a1, 16
	beqz	a1, .LBB0_6
# %bb.4:                                #   in Loop: Header=BB0_3 Depth=1
	srli	a1, a1, 16
	addi	a2, sp, 84
	add	a1, a1, a2
.LBB0_5:                                #   Parent Loop BB0_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	mul	a0, a0, s3
	add	a0, a0, s4
	srli	a3, a0, 16
	and	a3, a3, s5
	mul	a4, a3, s0
	srli	a4, a4, 17
	slli	a5, a4, 2
	sub	a3, a3, a4
	sub	a3, a3, a5
	slli	a3, a3, 16
	srli	a3, a3, 16
	add	a3, a3, s1
	lbu	a4, 0(a3)
	addi	a3, a2, 1
	sb	a4, 0(a2)
	mv	a2, a3
	bne	a3, a1, .LBB0_5
	j	.LBB0_7
.LBB0_6:                                #   in Loop: Header=BB0_3 Depth=1
	addi	a3, sp, 84
.LBB0_7:                                #   in Loop: Header=BB0_3 Depth=1
	sb	zero, 0(a3)
	mul	a1, a0, s3
	add	a1, a1, s4
	slli	a2, a1, 14
	srli	a2, a2, 30
	sw	a1, %lo(seed)(s2)
	addi	a0, sp, 44
	beqz	a2, .LBB0_11
# %bb.8:                                #   in Loop: Header=BB0_3 Depth=1
	add	a2, a2, a0
.LBB0_9:                                #   Parent Loop BB0_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	mul	a1, a1, s3
	add	a1, a1, s4
	srli	a3, a1, 16
	and	a3, a3, s5
	mul	a4, a3, s0
	srli	a4, a4, 17
	slli	a5, a4, 2
	sub	a3, a3, a4
	sub	a3, a3, a5
	slli	a3, a3, 16
	srli	a3, a3, 16
	add	a3, a3, s1
	lbu	a3, 0(a3)
	mv	a4, a0
	addi	a0, a0, 1
	sb	a3, 0(a4)
	bne	a0, a2, .LBB0_9
# %bb.10:                               #   in Loop: Header=BB0_3 Depth=1
	sw	a1, %lo(seed)(s2)
.LBB0_11:                               #   in Loop: Header=BB0_3 Depth=1
	sb	zero, 0(a0)
	addi	a0, sp, 84
	addi	a1, sp, 44
	call	strcasestr
	beqz	a0, .LBB0_1
# %bb.12:                               #   in Loop: Header=BB0_3 Depth=1
	sub	a0, a0, s10
	j	.LBB0_2
.LBB0_13:
	lui	a0, %hi(.L.str.8)
	addi	a0, a0, %lo(.L.str.8)
	mv	a1, s8
	call	printf
	li	s7, 0
	lui	s6, %hi(seed)
	li	s2, 1500
	lui	a0, 3
	addi	s1, a0, -1365
	li	s9, 6
	lui	a0, %hi(.L.str.9)
	addi	s0, a0, %lo(.L.str.9)
	j	.LBB0_15
.LBB0_14:                               #   in Loop: Header=BB0_15 Depth=1
	sb	zero, 0(a0)
	slli	a0, s8, 5
	sub	s8, a0, s8
	addi	a0, sp, 84
	addi	a1, sp, 44
	call	strverscmp
	srai	a1, a0, 31
	snez	a0, a0
	or	a0, a0, a1
	add	a0, a0, s8
	addi	s7, s7, 1
	addi	s8, a0, 1
	beq	s7, s2, .LBB0_23
.LBB0_15:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_17 Depth 2
                                        #     Child Loop BB0_21 Depth 2
	lw	a0, %lo(seed)(s6)
	mul	a0, a0, s3
	add	a0, a0, s4
	slli	a1, a0, 13
	srli	a1, a1, 29
	beqz	a1, .LBB0_18
# %bb.16:                               #   in Loop: Header=BB0_15 Depth=1
	addi	a2, sp, 84
	add	a1, a1, a2
.LBB0_17:                               #   Parent Loop BB0_15 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	mul	a0, a0, s3
	add	a0, a0, s4
	srli	a3, a0, 16
	and	a3, a3, s5
	mul	a4, a3, s1
	srli	a4, a4, 16
	mul	a4, a4, s9
	sub	a3, a3, a4
	slli	a3, a3, 16
	srli	a3, a3, 16
	add	a3, a3, s0
	lbu	a4, 0(a3)
	addi	a3, a2, 1
	sb	a4, 0(a2)
	mv	a2, a3
	bne	a3, a1, .LBB0_17
	j	.LBB0_19
.LBB0_18:                               #   in Loop: Header=BB0_15 Depth=1
	addi	a3, sp, 84
.LBB0_19:                               #   in Loop: Header=BB0_15 Depth=1
	sb	zero, 0(a3)
	mul	a1, a0, s3
	add	a1, a1, s4
	slli	a2, a1, 13
	srli	a2, a2, 29
	sw	a1, %lo(seed)(s6)
	addi	a0, sp, 44
	beqz	a2, .LBB0_14
# %bb.20:                               #   in Loop: Header=BB0_15 Depth=1
	add	a2, a2, a0
.LBB0_21:                               #   Parent Loop BB0_15 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	mul	a1, a1, s3
	add	a1, a1, s4
	srli	a3, a1, 16
	and	a3, a3, s5
	mul	a4, a3, s1
	srli	a4, a4, 16
	mul	a4, a4, s9
	sub	a3, a3, a4
	slli	a3, a3, 16
	srli	a3, a3, 16
	add	a3, a3, s0
	lbu	a3, 0(a3)
	mv	a4, a0
	addi	a0, a0, 1
	sb	a3, 0(a4)
	bne	a0, a2, .LBB0_21
# %bb.22:                               #   in Loop: Header=BB0_15 Depth=1
	sw	a1, %lo(seed)(s6)
	j	.LBB0_14
.LBB0_23:
	lui	a0, %hi(.L.str.8)
	addi	a0, a0, %lo(.L.str.8)
	mv	a1, s8
	call	printf
	li	s6, 0
	lui	s2, %hi(seed)
	lui	a0, 6
	addi	a0, a0, 1639
	sw	a0, 8(sp)                       # 4-byte Folded Spill
	lui	a0, %hi(main.ways)
	addi	a0, a0, %lo(main.ways)
	sw	a0, 4(sp)                       # 4-byte Folded Spill
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
	sw	a0, 0(sp)                       # 4-byte Folded Spill
	lui	a0, %hi(.L.str.10)
	addi	s10, a0, %lo(.L.str.10)
	lui	a0, 1
	addi	s7, a0, -96
	lui	a0, 5
	addi	s9, a0, -1755
	lui	a0, %hi(.L.str.12)
	addi	s11, a0, %lo(.L.str.12)
	j	.LBB0_25
.LBB0_24:                               #   in Loop: Header=BB0_25 Depth=1
	sb	zero, 0(a0)
	addi	a0, sp, 84
	addi	a1, sp, 44
	call	fnmatch
	slli	a1, s8, 5
	sub	s8, a1, s8
	addi	s6, s6, 1
	add	s8, s8, a0
	beq	s6, s7, .LBB0_35
.LBB0_25:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_29 Depth 2
                                        #     Child Loop BB0_33 Depth 2
	lw	a0, %lo(seed)(s2)
	mul	a1, a0, s3
	add	a1, a1, s4
	srli	a0, a1, 16
	and	a0, a0, s5
	lw	a2, 8(sp)                       # 4-byte Folded Reload
	mul	a2, a0, a2
	srli	a2, a2, 18
	li	a3, 10
	mul	a2, a2, a3
	sub	a0, a0, a2
	andi	a3, a0, 14
	mv	a2, s10
	li	a4, 8
	beq	a3, a4, .LBB0_27
# %bb.26:                               #   in Loop: Header=BB0_25 Depth=1
	lw	a2, 0(sp)                       # 4-byte Folded Reload
.LBB0_27:                               #   in Loop: Header=BB0_25 Depth=1
	mul	a1, a1, s3
	add	a1, a1, s4
	slli	s0, a1, 13
	srli	s0, s0, 29
	beqz	s0, .LBB0_30
# %bb.28:                               #   in Loop: Header=BB0_25 Depth=1
	addi	a3, a3, -8
	seqz	a3, a3
	xori	a3, a3, 11
	addi	a4, sp, 84
	add	s0, s0, a4
.LBB0_29:                               #   Parent Loop BB0_25 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	mul	a1, a1, s3
	add	a1, a1, s4
	slli	a5, a1, 1
	srli	a5, a5, 17
	remu	a5, a5, a3
	add	a5, a5, a2
	lbu	s1, 0(a5)
	addi	a5, a4, 1
	sb	s1, 0(a4)
	mv	a4, a5
	bne	a5, s0, .LBB0_29
	j	.LBB0_31
.LBB0_30:                               #   in Loop: Header=BB0_25 Depth=1
	addi	a5, sp, 84
.LBB0_31:                               #   in Loop: Header=BB0_25 Depth=1
	slli	a0, a0, 16
	srli	a0, a0, 16
	slli	a0, a0, 2
	lw	a2, 4(sp)                       # 4-byte Folded Reload
	add	a0, a0, a2
	lw	a2, 0(a0)
	sb	zero, 0(a5)
	mul	a1, a1, s3
	add	a1, a1, s4
	slli	a3, a1, 13
	srli	a3, a3, 29
	sw	a1, %lo(seed)(s2)
	addi	a0, sp, 44
	beqz	a3, .LBB0_24
# %bb.32:                               #   in Loop: Header=BB0_25 Depth=1
	add	a3, a3, a0
.LBB0_33:                               #   Parent Loop BB0_25 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	mul	a1, a1, s3
	add	a1, a1, s4
	srli	a4, a1, 16
	and	a4, a4, s5
	mul	a5, a4, s9
	srli	a5, a5, 17
	slli	s1, a5, 3
	add	a4, a4, a5
	sub	a4, a4, s1
	slli	a4, a4, 16
	srli	a4, a4, 16
	add	a4, a4, s11
	lbu	a4, 0(a4)
	mv	a5, a0
	addi	a0, a0, 1
	sb	a4, 0(a5)
	bne	a0, a3, .LBB0_33
# %bb.34:                               #   in Loop: Header=BB0_25 Depth=1
	sw	a1, %lo(seed)(s2)
	j	.LBB0_24
.LBB0_35:
	lui	a0, %hi(.L.str.8)
	addi	a0, a0, %lo(.L.str.8)
	mv	a1, s8
	call	printf
	lui	a0, %hi(.L.str.14)
	addi	a0, a0, %lo(.L.str.14)
	lui	a1, %hi(.L.str.15)
	addi	a1, a1, %lo(.L.str.15)
	li	a2, 0
	call	fnmatch
	mv	s2, a0
	lui	a0, %hi(.L.str.16)
	addi	a0, a0, %lo(.L.str.16)
	lui	a1, %hi(.L.str.17)
	addi	a1, a1, %lo(.L.str.17)
	li	a2, 0
	call	fnmatch
	mv	s1, a0
	lui	a0, %hi(.L.str.18)
	addi	a0, a0, %lo(.L.str.18)
	lui	a1, %hi(.L.str.19)
	addi	a1, a1, %lo(.L.str.19)
	li	a2, 1
	call	fnmatch
	mv	s0, a0
	lui	a0, %hi(.L.str.20)
	addi	a0, a0, %lo(.L.str.20)
	lui	a1, %hi(.L.str.21)
	addi	a1, a1, %lo(.L.str.21)
	li	a2, 32
	call	fnmatch
	mv	a4, a0
	lui	a0, %hi(.L.str.13)
	addi	a0, a0, %lo(.L.str.13)
	mv	a1, s2
	mv	a2, s1
	mv	a3, s0
	call	printf
	addi	a0, sp, 88
	li	a2, 36
	li	a1, 0
	call	memset
	lui	a0, 239191
	addi	a0, a0, -401
	sw	a0, 84(sp)
	lui	a0, %hi(.L.str.22)
	addi	a0, a0, %lo(.L.str.22)
	li	a1, 4
	addi	a2, sp, 84
	call	printf
	lui	a0, %hi(.L.str.25)
	addi	s0, a0, %lo(.L.str.25)
	li	a1, 46
	mv	a0, s0
	call	index
	mv	s1, a0
	li	a1, 46
	mv	a0, s0
	call	rindex
	mv	a2, a0
	lui	a0, %hi(.L.str.24)
	addi	a0, a0, %lo(.L.str.24)
	mv	a1, s1
	call	printf
	lui	a0, %hi(main.paths)
	addi	s0, a0, %lo(main.paths)
	lui	a0, %hi(.L.str.33)
	addi	s2, a0, %lo(.L.str.33)
	addi	s6, s0, 32
.LBB0_36:                               # =>This Inner Loop Header: Depth=1
	lw	s1, 0(s0)
	mv	a0, s1
	call	basename
	mv	a1, a0
	mv	a0, s2
	call	printf
	addi	a0, sp, 84
	mv	a1, s1
	call	strcpy
	addi	a0, sp, 84
	call	__xpg_basename
	mv	a1, a0
	mv	a0, s2
	call	printf
	addi	a0, sp, 84
	mv	a1, s1
	call	strcpy
	addi	a0, sp, 84
	call	dirname
	call	puts
	addi	s0, s0, 4
	bne	s0, s6, .LBB0_36
# %bb.37:
	li	a0, 11
	call	strsignal
	mv	s0, a0
	li	a0, 14
	call	strsignal
	mv	s1, a0
	li	a0, 99
	call	strsignal
	mv	a3, a0
	lui	a0, %hi(.L.str.35)
	addi	a0, a0, %lo(.L.str.35)
	mv	a1, s0
	mv	a2, s1
	call	printf
	li	a0, 13
	addi	a1, sp, 44
	li	a2, 40
	call	__xpg_strerror_r
	mv	s0, a0
	li	a0, 13
	addi	a1, sp, 84
	li	a2, 4
	call	__xpg_strerror_r
	mv	a3, a0
	lui	a0, %hi(.L.str.36)
	addi	a0, a0, %lo(.L.str.36)
	addi	a2, sp, 44
	addi	a4, sp, 84
	mv	a1, s0
	call	printf
	li	a0, 2
	addi	a1, sp, 84
	li	a2, 40
	call	strerror_r
	call	puts
	li	a0, -17
	li	a1, 5
	call	div
	mv	s0, a0
	li	a0, -17
	li	a1, 5
	call	div
	mv	a2, a1
	lui	a0, %hi(.L.str.37)
	addi	a0, a0, %lo(.L.str.37)
	mv	a1, s0
	call	printf
	lui	a0, %hi(.L.str.39)
	addi	a0, a0, %lo(.L.str.39)
	li	a2, 10
	li	a1, 0
	call	strtoimax
	mv	s0, a0
	mv	s1, a1
	lui	a0, %hi(.L.str.40)
	addi	a0, a0, %lo(.L.str.40)
	li	a2, 16
	li	a1, 0
	call	strtoumax
	mv	a4, a0
	lui	a0, %hi(.L.str.38)
	addi	a0, a0, %lo(.L.str.38)
	mv	a2, s0
	mv	a3, s1
	mv	a5, a1
	call	printf
	lui	a1, 524288
	addi	a1, a1, -1
	li	a2, 4
	li	a0, 0
	call	reallocarray
	seqz	a1, a0
	lui	a0, %hi(.L.str.41)
	addi	a0, a0, %lo(.L.str.41)
	call	printf
	li	s0, 0
	sw	zero, 40(sp)
	lui	a0, %hi(main.numbers)
	addi	s1, a0, %lo(main.numbers)
	lui	s6, %hi(seed)
	lui	a0, 1
	addi	s7, a0, 1147
	li	s8, 400
	lui	a0, %hi(by_number)
	addi	s2, a0, %lo(by_number)
	addi	s9, s1, 2000
.LBB0_38:                               # =>This Inner Loop Header: Depth=1
	lw	a0, %lo(seed)(s6)
	mul	a0, a0, s3
	add	a0, a0, s4
	sw	a0, %lo(seed)(s6)
	srli	a0, a0, 16
	and	a0, a0, s5
	mul	a1, a0, s7
	srli	a1, a1, 21
	mul	a1, a1, s8
	sub	a0, a0, a1
	slli	a0, a0, 16
	srli	a0, a0, 16
	sw	a0, 0(s1)
	addi	a1, sp, 40
	mv	a0, s1
	mv	a2, s2
	call	tsearch
	lw	a0, 0(a0)
	xor	a0, a0, s1
	seqz	a0, a0
	addi	s1, s1, 4
	add	s0, s0, a0
	bne	s1, s9, .LBB0_38
# %bb.39:
	sw	zero, 16(sp)
	lui	a0, %hi(by_number)
	addi	s1, a0, %lo(by_number)
	li	s2, 397
.LBB0_40:                               # =>This Inner Loop Header: Depth=1
	addi	a0, sp, 16
	addi	a1, sp, 40
	mv	a2, s1
	call	tdelete
	lw	a1, 16(sp)
	snez	a0, a0
	sub	s0, s0, a0
	addi	a0, a1, 3
	sw	a0, 16(sp)
	blt	a1, s2, .LBB0_40
# %bb.41:
	lw	a0, 40(sp)
	lui	a1, %hi(visit)
	addi	a1, a1, %lo(visit)
	call	twalk
	lui	a0, %hi(seen)
	lw	s2, %lo(seen)(a0)
	lui	a0, %hi(ordered)
	lw	s3, %lo(ordered)(a0)
	li	a0, 3
	sw	a0, 36(sp)
	lui	a0, %hi(by_number)
	addi	s1, a0, %lo(by_number)
	addi	a0, sp, 36
	addi	a1, sp, 40
	mv	a2, s1
	call	tfind
	seqz	a4, a0
	lui	a0, %hi(.L.str.13)
	addi	a0, a0, %lo(.L.str.13)
	mv	a1, s0
	mv	a2, s2
	mv	a3, s3
	call	printf
	li	a0, 2
	sw	a0, 32(sp)
	sw	zero, 28(sp)
	sw	zero, 24(sp)
	li	a0, 6
	sw	a0, 20(sp)
	li	a0, 5
	sw	a0, 16(sp)
	li	a0, 9
	sw	a0, 36(sp)
	addi	a0, sp, 36
	addi	a1, sp, 16
	addi	a2, sp, 32
	li	a3, 4
	mv	a4, s1
	call	lfind
	seqz	a1, a0
	lui	a0, %hi(.L.str.42)
	addi	a0, a0, %lo(.L.str.42)
	call	printf
	addi	a0, sp, 36
	addi	a1, sp, 16
	addi	a2, sp, 32
	li	a3, 4
	mv	a4, s1
	call	lsearch
	addi	a0, sp, 36
	addi	a1, sp, 16
	addi	a2, sp, 32
	li	a3, 4
	mv	a4, s1
	call	lsearch
	lw	a1, 32(sp)
	lw	a2, 24(sp)
	lui	a0, %hi(.L.str.37)
	addi	a0, a0, %lo(.L.str.37)
	call	printf
	li	a0, 50
	li	s4, 50
	call	hcreate
	li	s0, 0
	lui	a0, %hi(main.keys)
	addi	s3, a0, %lo(main.keys)
	lui	a0, %hi(.L.str.43)
	addi	s2, a0, %lo(.L.str.43)
	mv	s1, s3
.LBB0_42:                               # =>This Inner Loop Header: Depth=1
	mv	a0, s3
	mv	a1, s2
	mv	a2, s0
	call	sprintf
	li	a2, 1
	mv	a0, s1
	mv	a1, s0
	call	hsearch
	addi	s0, s0, 1
	addi	s1, s1, 8
	addi	s3, s3, 8
	bne	s0, s4, .LBB0_42
# %bb.43:
	lui	a0, %hi(.L.str.44)
	addi	a0, a0, %lo(.L.str.44)
	li	a1, 0
	li	a2, 0
	call	hsearch
	lw	s0, 4(a0)
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	li	a1, 0
	li	a2, 0
	call	hsearch
	seqz	a2, a0
	lui	a0, %hi(.L.str.37)
	addi	a0, a0, %lo(.L.str.37)
	mv	a1, s0
	call	printf
	call	hdestroy
	li	a0, -1
	sw	a0, 12(sp)
	lui	s1, %hi(main.numbers)
	addi	s0, s1, %lo(main.numbers)
	lui	a0, %hi(by_way)
	addi	a3, a0, %lo(by_way)
	li	a1, 500
	li	a2, 4
	addi	a4, sp, 12
	mv	a0, s0
	call	qsort_r
	lw	a2, %lo(main.numbers)(s1)
	lw	a0, 4(s0)
	li	a1, 0
	blt	a2, a0, .LBB0_47
# %bb.44:
	lw	a1, 1000(s0)
	bge	a0, a1, .LBB0_46
# %bb.45:
	li	a1, 0
	j	.LBB0_47
.LBB0_46:
	lui	a0, %hi(main.numbers+1996)
	lw	a0, %lo(main.numbers+1996)(a0)
	slt	a0, a1, a0
	xori	a1, a0, 1
.LBB0_47:
	lui	a0, %hi(.L.str.41)
	addi	a0, a0, %lo(.L.str.41)
	call	printf
	lui	a0, %hi(never)
	addi	a0, a0, %lo(never)
	call	atexit
	lui	a0, %hi(bye)
	addi	a0, a0, %lo(bye)
	call	at_quick_exit
	li	a0, 4
	call	quick_exit
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        # -- End function
	.p2align	1                               # -- Begin function by_number
	.type	by_number,@function
by_number:                              # @by_number
# %bb.0:
	lw	a0, 0(a0)
	lw	a1, 0(a1)
	sub	a0, a0, a1
	ret
.Lfunc_end1:
	.size	by_number, .Lfunc_end1-by_number
                                        # -- End function
	.p2align	1                               # -- Begin function visit
	.type	visit,@function
visit:                                  # @visit
# %bb.0:
	andi	a1, a1, -3
	li	a2, 1
	bne	a1, a2, .LBB2_2
# %bb.1:
	lw	a0, 0(a0)
	lw	a0, 0(a0)
	lui	a6, %hi(last)
	lw	a2, %lo(last)(a6)
	lui	a3, %hi(ordered)
	lw	a4, %lo(ordered)(a3)
	slt	a2, a2, a0
	lui	a5, %hi(seen)
	lw	a1, %lo(seen)(a5)
	and	a2, a2, a4
	sw	a2, %lo(ordered)(a3)
	sw	a0, %lo(last)(a6)
	addi	a1, a1, 1
	sw	a1, %lo(seen)(a5)
.LBB2_2:
	ret
.Lfunc_end2:
	.size	visit, .Lfunc_end2-visit
                                        # -- End function
	.p2align	1                               # -- Begin function by_way
	.type	by_way,@function
by_way:                                 # @by_way
# %bb.0:
	lw	a0, 0(a0)
	lw	a1, 0(a1)
	lw	a2, 0(a2)
	sub	a0, a0, a1
	mul	a0, a0, a2
	ret
.Lfunc_end3:
	.size	by_way, .Lfunc_end3-by_way
                                        # -- End function
	.p2align	1                               # -- Begin function never
	.type	never,@function
never:                                  # @never
# %bb.0:
	lui	a0, %hi(.Lstr)
	addi	a0, a0, %lo(.Lstr)
	tail	puts
.Lfunc_end4:
	.size	never, .Lfunc_end4-never
                                        # -- End function
	.p2align	1                               # -- Begin function bye
	.type	bye,@function
bye:                                    # @bye
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	lui	a0, %hi(.Lstr.48)
	addi	a0, a0, %lo(.Lstr.48)
	call	puts
	li	a0, 0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	fflush
.Lfunc_end5:
	.size	bye, .Lfunc_end5-bye
                                        # -- End function
	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"%s|%d|%s\n"
	.size	.L.str, 10

	.type	.L.str.1,@object                # @.str.1
.L.str.1:
	.asciz	"Hello World"
	.size	.L.str.1, 12

	.type	.L.str.2,@object                # @.str.2
.L.str.2:
	.asciz	"WORLD"
	.size	.L.str.2, 6

	.type	.L.str.3,@object                # @.str.3
.L.str.3:
	.asciz	"abc"
	.size	.L.str.3, 4

	.type	.L.str.4,@object                # @.str.4
.L.str.4:
	.asciz	"x"
	.size	.L.str.4, 2

	.type	.L.str.5,@object                # @.str.5
.L.str.5:
	.asciz	"q"
	.size	.L.str.5, 2

	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.zero	1
	.size	.L.str.6, 1

	.type	.L.str.7,@object                # @.str.7
.L.str.7:
	.asciz	"aAbB1"
	.size	.L.str.7, 6

	.type	.L.str.8,@object                # @.str.8
.L.str.8:
	.asciz	"%u\n"
	.size	.L.str.8, 4

	.type	.L.str.9,@object                # @.str.9
.L.str.9:
	.asciz	"0012a."
	.size	.L.str.9, 7

	.type	main.ways,@object               # @main.ways
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
main.ways:
	.word	0                               # 0x0
	.word	1                               # 0x1
	.word	2                               # 0x2
	.word	4                               # 0x4
	.word	5                               # 0x5
	.word	8                               # 0x8
	.word	16                              # 0x10
	.word	7                               # 0x7
	.word	32                              # 0x20
	.word	32                              # 0x20
	.size	main.ways, 40

	.type	.L.str.10,@object               # @.str.10
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.10:
	.asciz	"ab*?@(|)+!"
	.size	.L.str.10, 11

	.type	.L.str.11,@object               # @.str.11
.L.str.11:
	.asciz	"ab/.*?[]!-\\"
	.size	.L.str.11, 12

	.type	.L.str.12,@object               # @.str.12
.L.str.12:
	.asciz	"ab/.Aab"
	.size	.L.str.12, 8

	.type	.L.str.13,@object               # @.str.13
.L.str.13:
	.asciz	"%d %d %d %d\n"
	.size	.L.str.13, 13

	.type	.L.str.14,@object               # @.str.14
.L.str.14:
	.asciz	"*.[ch]"
	.size	.L.str.14, 7

	.type	.L.str.15,@object               # @.str.15
.L.str.15:
	.asciz	"file.c"
	.size	.L.str.15, 7

	.type	.L.str.16,@object               # @.str.16
.L.str.16:
	.asciz	"[[:upper:]]*"
	.size	.L.str.16, 13

	.type	.L.str.17,@object               # @.str.17
.L.str.17:
	.asciz	"Abc"
	.size	.L.str.17, 4

	.type	.L.str.18,@object               # @.str.18
.L.str.18:
	.asciz	"src/*"
	.size	.L.str.18, 6

	.type	.L.str.19,@object               # @.str.19
.L.str.19:
	.asciz	"src/a/b"
	.size	.L.str.19, 8

	.type	.L.str.20,@object               # @.str.20
.L.str.20:
	.asciz	"@(a|bc)+(d)"
	.size	.L.str.20, 12

	.type	.L.str.21,@object               # @.str.21
.L.str.21:
	.asciz	"bcdd"
	.size	.L.str.21, 5

	.type	.L.str.22,@object               # @.str.22
.L.str.22:
	.asciz	"%d %s\n"
	.size	.L.str.22, 7

	.type	.L.str.24,@object               # @.str.24
.L.str.24:
	.asciz	"%s %s\n"
	.size	.L.str.24, 7

	.type	.L.str.25,@object               # @.str.25
.L.str.25:
	.asciz	"a.b.c"
	.size	.L.str.25, 6

	.type	main.paths,@object              # @main.paths
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
main.paths:
	.word	.L.str.26
	.word	.L.str.27
	.word	.L.str.28
	.word	.L.str.29
	.word	.L.str.30
	.word	.L.str.6
	.word	.L.str.31
	.word	.L.str.32
	.size	main.paths, 32

	.type	.L.str.26,@object               # @.str.26
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.26:
	.asciz	"/usr/lib/x.c"
	.size	.L.str.26, 13

	.type	.L.str.27,@object               # @.str.27
.L.str.27:
	.asciz	"/usr/"
	.size	.L.str.27, 6

	.type	.L.str.28,@object               # @.str.28
.L.str.28:
	.asciz	"usr"
	.size	.L.str.28, 4

	.type	.L.str.29,@object               # @.str.29
.L.str.29:
	.asciz	"/"
	.size	.L.str.29, 2

	.type	.L.str.30,@object               # @.str.30
.L.str.30:
	.asciz	"a//b//"
	.size	.L.str.30, 7

	.type	.L.str.31,@object               # @.str.31
.L.str.31:
	.asciz	"."
	.size	.L.str.31, 2

	.type	.L.str.32,@object               # @.str.32
.L.str.32:
	.asciz	"//"
	.size	.L.str.32, 3

	.type	.L.str.33,@object               # @.str.33
.L.str.33:
	.asciz	"%s "
	.size	.L.str.33, 4

	.type	.L.str.35,@object               # @.str.35
.L.str.35:
	.asciz	"%s|%s|%s\n"
	.size	.L.str.35, 10

	.type	.L.str.36,@object               # @.str.36
.L.str.36:
	.asciz	"%d %s|%d %s\n"
	.size	.L.str.36, 13

	.type	.L.str.37,@object               # @.str.37
.L.str.37:
	.asciz	"%d %d\n"
	.size	.L.str.37, 7

	.type	.L.str.38,@object               # @.str.38
.L.str.38:
	.asciz	"%lld %llu\n"
	.size	.L.str.38, 11

	.type	.L.str.39,@object               # @.str.39
.L.str.39:
	.asciz	"-9223372036854775808"
	.size	.L.str.39, 21

	.type	.L.str.40,@object               # @.str.40
.L.str.40:
	.asciz	"ffffffffffffffff"
	.size	.L.str.40, 17

	.type	.L.str.41,@object               # @.str.41
.L.str.41:
	.asciz	"%d\n"
	.size	.L.str.41, 4

	.type	main.numbers,@object            # @main.numbers
	.local	main.numbers
	.comm	main.numbers,2000,4
	.type	seen,@object                    # @seen
	.section	.sbss,"aw",@nobits
	.p2align	2, 0x0
seen:
	.word	0                               # 0x0
	.size	seen, 4

	.type	ordered,@object                 # @ordered
	.section	.sdata,"aw",@progbits
	.p2align	2, 0x0
ordered:
	.word	1                               # 0x1
	.size	ordered, 4

	.type	.L__const.main.list,@object     # @__const.main.list
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	2, 0x0
.L__const.main.list:
	.word	5                               # 0x5
	.word	6                               # 0x6
	.word	0                               # 0x0
	.word	0                               # 0x0
	.size	.L__const.main.list, 16

	.type	.L.str.42,@object               # @.str.42
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.42:
	.asciz	"%d "
	.size	.L.str.42, 4

	.type	main.keys,@object               # @main.keys
	.local	main.keys
	.comm	main.keys,400,1
	.type	.L.str.43,@object               # @.str.43
.L.str.43:
	.asciz	"key%d"
	.size	.L.str.43, 6

	.type	.L.str.44,@object               # @.str.44
.L.str.44:
	.asciz	"key37"
	.size	.L.str.44, 6

	.type	.L.str.45,@object               # @.str.45
.L.str.45:
	.asciz	"none"
	.size	.L.str.45, 5

	.type	seed,@object                    # @seed
	.section	.sdata,"aw",@progbits
	.p2align	2, 0x0
seed:
	.word	7                               # 0x7
	.size	seed, 4

	.type	last,@object                    # @last
	.p2align	2, 0x0
last:
	.word	4294967295                      # 0xffffffff
	.size	last, 4

	.type	.Lstr,@object                   # @str
	.section	.rodata.str1.1,"aMS",@progbits,1
.Lstr:
	.asciz	"never"
	.size	.Lstr, 6

	.type	.Lstr.48,@object                # @str.48
.Lstr.48:
	.asciz	"quick"
	.size	.Lstr.48, 6

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym by_number
	.addrsig_sym visit
	.addrsig_sym by_way
	.addrsig_sym never
	.addrsig_sym bye
	.addrsig_sym main.numbers
	.addrsig_sym main.keys
