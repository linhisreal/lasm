# exit: 3
	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"stdlib.c"
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -576
	sw	ra, 572(sp)                     # 4-byte Folded Spill
	sw	s0, 568(sp)                     # 4-byte Folded Spill
	sw	s1, 564(sp)                     # 4-byte Folded Spill
	sw	s2, 560(sp)                     # 4-byte Folded Spill
	sw	s3, 556(sp)                     # 4-byte Folded Spill
	sw	s4, 552(sp)                     # 4-byte Folded Spill
	sw	s5, 548(sp)                     # 4-byte Folded Spill
	sw	s6, 544(sp)                     # 4-byte Folded Spill
	sw	s7, 540(sp)                     # 4-byte Folded Spill
	sw	s8, 536(sp)                     # 4-byte Folded Spill
	sw	s9, 532(sp)                     # 4-byte Folded Spill
	sw	s10, 528(sp)                    # 4-byte Folded Spill
	sw	s11, 524(sp)                    # 4-byte Folded Spill
	lui	a0, 515
	addi	a0, a0, -913
	sw	a0, 460(sp)
	lui	a0, 444102
	addi	a0, a0, 1352
	sw	a0, 456(sp)
	addi	a0, sp, 456
	addi	s4, sp, 456
	call	strlen
	add	a0, a0, s4
	li	a1, 87
	sb	a1, 0(a0)
	li	a1, 111
	sb	a1, 1(a0)
	li	a1, 114
	sb	a1, 2(a0)
	li	a1, 108
	sb	a1, 3(a0)
	li	a1, 100
	sb	a1, 4(a0)
	sb	zero, 5(a0)
	lui	a0, %hi(.L.str.2)
	addi	a1, a0, %lo(.L.str.2)
	addi	a0, sp, 456
	li	a2, 1
	call	strncat
	lui	a0, 1590
	addi	a0, a0, 609
	sw	a0, 392(sp)
	sw	zero, 396(sp)
	sh	zero, 400(sp)
	addi	a0, sp, 456
	call	strlen
	mv	a2, a0
	lui	a0, %hi(.L.str.4)
	addi	a0, a0, %lo(.L.str.4)
	addi	a1, sp, 456
	addi	a3, sp, 392
	li	a4, 0
	call	printf
	lui	a0, %hi(.L.str.6)
	addi	a0, a0, %lo(.L.str.6)
	lui	a1, %hi(.L.str.7)
	addi	a1, a1, %lo(.L.str.7)
	call	strcasecmp
	mv	a5, a0
	lui	a0, %hi(.L.str.5)
	addi	a0, a0, %lo(.L.str.5)
	li	a1, 1
	li	a2, 1
	li	a3, 0
	li	a4, 0
	call	printf
	addi	a0, sp, 456
	li	a1, 111
	call	strchr
	mv	s2, a0
	addi	a0, sp, 456
	li	a1, 111
	call	strrchr
	mv	s3, a0
	lui	a0, %hi(.L.str.9)
	addi	a1, a0, %lo(.L.str.9)
	addi	a0, sp, 456
	call	strstr
	mv	s0, a0
	lui	a0, %hi(.L.str.10)
	addi	a1, a0, %lo(.L.str.10)
	addi	a0, sp, 456
	call	strpbrk
	mv	s1, a0
	addi	a0, sp, 456
	li	a1, 113
	call	strchr
	seqz	a5, a0
	lui	a0, %hi(.L.str.8)
	addi	a0, a0, %lo(.L.str.8)
	mv	a1, s2
	mv	a2, s3
	mv	a3, s0
	mv	a4, s1
	call	printf
	addi	a0, sp, 456
	li	a1, 44
	li	a2, 20
	call	memchr
	sub	a3, a0, s4
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
	li	a1, 4
	li	a2, 4
	call	printf
	lui	a0, %hi(.L.str.15)
	addi	s0, a0, %lo(.L.str.15)
	addi	a0, sp, 456
	mv	a1, s0
	call	strtok
	beqz	a0, .LBB0_3
# %bb.1:
	mv	a1, a0
	lui	a0, %hi(.L.str.16)
	addi	s1, a0, %lo(.L.str.16)
.LBB0_2:                                # =>This Inner Loop Header: Depth=1
	mv	a0, s1
	call	printf
	li	a0, 0
	mv	a1, s0
	call	strtok
	mv	a1, a0
	bnez	a0, .LBB0_2
.LBB0_3:
	li	a0, 10
	li	s2, 10
	call	putchar
	lui	a0, 415111
	addi	a0, a0, -1715
	sw	a0, 392(sp)
	lui	a0, 205586
	addi	a0, a0, 100
	sw	a0, 396(sp)
	lui	a0, 406019
	addi	a0, a0, -973
	sw	a0, 400(sp)
	lui	a0, 190039
	addi	a0, a0, 865
	sw	a0, 404(sp)
	sb	zero, 408(sp)
	li	a1, 77
	addi	s1, sp, 393
	j	.LBB0_6
.LBB0_4:                                #   in Loop: Header=BB0_6 Depth=1
	mv	a0, s0
	call	toupper
.LBB0_5:                                #   in Loop: Header=BB0_6 Depth=1
	lbu	a1, 0(s1)
	sb	a0, -1(s1)
	addi	s1, s1, 1
	beqz	a1, .LBB0_13
.LBB0_6:                                # =>This Inner Loop Header: Depth=1
	andi	s0, a1, 255
	mv	a0, s0
	call	isalpha
	beqz	a0, .LBB0_9
# %bb.7:                                #   in Loop: Header=BB0_6 Depth=1
	andi	a0, s0, 32
	bnez	a0, .LBB0_4
# %bb.8:                                #   in Loop: Header=BB0_6 Depth=1
	mv	a0, s0
	call	tolower
	j	.LBB0_5
.LBB0_9:                                #   in Loop: Header=BB0_6 Depth=1
	addi	a1, s0, -48
	li	a0, 35
	bltu	a1, s2, .LBB0_5
# %bb.10:                               #   in Loop: Header=BB0_6 Depth=1
	mv	a0, s0
	call	ispunct
	beqz	a0, .LBB0_12
# %bb.11:                               #   in Loop: Header=BB0_6 Depth=1
	li	s0, 95
.LBB0_12:                               #   in Loop: Header=BB0_6 Depth=1
	mv	a0, s0
	j	.LBB0_5
.LBB0_13:
	addi	a0, sp, 392
	call	puts
	lui	a0, %hi(.L.str.20)
	addi	a0, a0, %lo(.L.str.20)
	addi	a1, sp, 388
	li	a2, 0
	call	strtol
	mv	s0, a0
	lui	a0, %hi(.L.str.23)
	addi	a0, a0, %lo(.L.str.23)
	li	a2, 10
	li	a1, 0
	call	strtoll
	mv	a4, a0
	mv	a5, a1
	lui	a0, %hi(.L.str.19)
	addi	a0, a0, %lo(.L.str.19)
	lui	a1, 976563
	addi	a3, a1, -2048
	li	a2, 511
	li	a6, 1295
	mv	a1, s0
	li	a7, 0
	call	printf
	lw	s0, 388(sp)
	lui	a0, %hi(.L.str.26)
	addi	a0, a0, %lo(.L.str.26)
	call	atoi
	mv	a2, a0
	lui	a0, %hi(.L.str.25)
	addi	a0, a0, %lo(.L.str.25)
	mv	a1, s0
	call	printf
	li	a0, 7
	call	srand
	addi	s0, sp, 148
	addi	s2, sp, 388
	lui	a0, 67109
	addi	s1, a0, -557
	li	s3, 500
.LBB0_14:                               # =>This Inner Loop Header: Depth=1
	call	rand
	mulh	a1, a0, s1
	srli	a2, a1, 31
	srai	a1, a1, 5
	add	a1, a1, a2
	mul	a1, a1, s3
	sub	a0, a0, a1
	sw	a0, 0(s0)
	addi	s0, s0, 4
	bne	s0, s2, .LBB0_14
# %bb.15:
	lui	a0, %hi(by_value)
	addi	a3, a0, %lo(by_value)
	addi	s1, sp, 148
	addi	a0, sp, 148
	li	a1, 60
	li	a2, 4
	li	s2, 60
	call	qsort
	li	s0, 0
	li	s4, -51
	li	s5, 12
	lui	a0, %hi(.L.str.27)
	addi	s3, a0, %lo(.L.str.27)
	j	.LBB0_17
.LBB0_16:                               #   in Loop: Header=BB0_17 Depth=1
	lw	a1, 0(s1)
	mv	a0, s3
	call	printf
	addi	s0, s0, 1
	addi	s1, s1, 4
	beq	s0, s2, .LBB0_19
.LBB0_17:                               # =>This Inner Loop Header: Depth=1
	mul	a0, s0, s4
	addi	a0, a0, -55
	slli	a1, a0, 6
	slli	a0, a0, 24
	srli	a0, a0, 26
	or	a0, a0, a1
	andi	a0, a0, 255
	li	a2, 10
	bltu	a0, s5, .LBB0_16
# %bb.18:                               #   in Loop: Header=BB0_17 Depth=1
	li	a2, 32
	j	.LBB0_16
.LBB0_19:
	lw	a0, 280(sp)
	sw	a0, 144(sp)
	lui	a0, %hi(by_value)
	addi	a4, a0, %lo(by_value)
	addi	a0, sp, 144
	addi	a1, sp, 148
	li	a2, 60
	li	a3, 4
	call	bsearch
	bnez	a0, .LBB0_21
# %bb.20:
	li	a1, 0
	j	.LBB0_22
.LBB0_21:
	lw	a0, 0(a0)
	lui	a1, 419430
	addi	a1, a1, 1639
	mulh	a0, a0, a1
	lw	a2, 144(sp)
	srli	a3, a0, 31
	srai	a0, a0, 2
	add	a0, a0, a3
	mulh	a1, a2, a1
	srli	a2, a1, 31
	srai	a1, a1, 2
	add	a1, a1, a2
	xor	a0, a0, a1
	seqz	a1, a0
.LBB0_22:
	lui	a0, %hi(.L.str.28)
	addi	a0, a0, %lo(.L.str.28)
	call	printf
	addi	a0, sp, 80
	li	a2, 64
	li	a1, 0
	call	memset
	addi	a0, sp, 16
	li	a2, 64
	addi	s5, sp, 16
	li	a1, 0
	call	memset
	li	s1, 0
	li	s10, 0
	lui	a0, 1048573
	addi	s6, a0, -819
	lui	s7, 16
	addi	s7, s7, -1
	lui	a0, 1
	addi	s8, a0, 904
	lui	a0, 2
	addi	s9, a0, -1638
	lui	a0, 1048571
	addi	a0, a0, -1365
	sw	a0, 12(sp)                      # 4-byte Folded Spill
	lui	a0, 5
	addi	a0, a0, 1366
	sw	a0, 8(sp)                       # 4-byte Folded Spill
	j	.LBB0_25
.LBB0_23:                               #   in Loop: Header=BB0_25 Depth=1
	add	s11, s11, s5
	mv	a1, s1
	mv	a2, s3
	call	memset
	sw	s3, 0(s11)
.LBB0_24:                               #   in Loop: Header=BB0_25 Depth=1
	addi	s1, s1, 1
	add	s10, s10, s2
	li	a0, 600
	beq	s1, a0, .LBB0_43
.LBB0_25:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_35 Depth 2
                                        #     Child Loop BB0_40 Depth 2
	call	rand
	mv	s0, a0
	call	rand
	mul	a1, s1, s6
	slli	a2, a1, 15
	slli	a1, a1, 16
	srli	a1, a1, 17
	or	a1, a1, a2
	and	a2, a1, s7
	mv	a1, s8
	bltu	a2, s9, .LBB0_27
# %bb.26:                               #   in Loop: Header=BB0_25 Depth=1
	li	a1, 200
.LBB0_27:                               #   in Loop: Header=BB0_25 Depth=1
	srai	a2, s0, 31
	srli	a2, a2, 28
	add	a2, a2, s0
	andi	a2, a2, -16
	sub	s0, s0, a2
	slli	s11, s0, 2
	addi	s4, sp, 80
	add	s4, s4, s11
	lw	s0, 0(s4)
	rem	s3, a0, a1
	addi	s3, s3, 1
	beqz	s0, .LBB0_31
# %bb.28:                               #   in Loop: Header=BB0_25 Depth=1
	call	rand
	andi	a0, a0, 1
	bnez	a0, .LBB0_33
# %bb.29:                               #   in Loop: Header=BB0_25 Depth=1
	mv	a0, s0
	mv	a1, s3
	call	realloc
	add	a2, s5, s11
	lw	a3, 0(a2)
	sw	a0, 0(s4)
	mv	a1, s3
	bltu	s3, a3, .LBB0_38
# %bb.30:                               #   in Loop: Header=BB0_25 Depth=1
	mv	a1, a3
	j	.LBB0_38
.LBB0_31:                               #   in Loop: Header=BB0_25 Depth=1
	lw	a0, 12(sp)                      # 4-byte Folded Reload
	mul	a0, s1, a0
	slli	a0, a0, 16
	srli	a0, a0, 16
	lw	a1, 8(sp)                       # 4-byte Folded Reload
	bltu	a0, a1, .LBB0_36
# %bb.32:                               #   in Loop: Header=BB0_25 Depth=1
	mv	a0, s3
	call	malloc
	li	a1, 0
	j	.LBB0_37
.LBB0_33:                               #   in Loop: Header=BB0_25 Depth=1
	add	s11, s11, s5
	lw	a0, 0(s11)
	beqz	a0, .LBB0_41
# %bb.34:                               #   in Loop: Header=BB0_25 Depth=1
	li	s2, 0
	add	a0, a0, s0
	mv	a1, s0
.LBB0_35:                               #   Parent Loop BB0_25 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lbu	a2, 0(a1)
	slli	a3, s2, 5
	sub	s2, a3, s2
	addi	a3, a1, 1
	add	s2, s2, a2
	mv	a1, a3
	bne	a3, a0, .LBB0_35
	j	.LBB0_42
.LBB0_36:                               #   in Loop: Header=BB0_25 Depth=1
	li	a1, 1
	mv	a0, s3
	call	calloc
	mv	a1, s3
.LBB0_37:                               #   in Loop: Header=BB0_25 Depth=1
	sw	a0, 0(s4)
	add	a2, s5, s11
.LBB0_38:                               #   in Loop: Header=BB0_25 Depth=1
	sw	a1, 0(a2)
	li	s2, 0
	beqz	a1, .LBB0_23
# %bb.39:                               #   in Loop: Header=BB0_25 Depth=1
	add	a1, a1, a0
	mv	a2, a0
.LBB0_40:                               #   Parent Loop BB0_25 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lbu	a3, 0(a2)
	slli	a4, s2, 5
	sub	s2, a4, s2
	addi	a4, a2, 1
	add	s2, s2, a3
	mv	a2, a4
	bne	a4, a1, .LBB0_40
	j	.LBB0_23
.LBB0_41:                               #   in Loop: Header=BB0_25 Depth=1
	li	s2, 0
.LBB0_42:                               #   in Loop: Header=BB0_25 Depth=1
	mv	a0, s0
	call	free
	sw	zero, 0(s4)
	j	.LBB0_24
.LBB0_43:
	lui	a0, %hi(.L.str.29)
	addi	a0, a0, %lo(.L.str.29)
	mv	a1, s10
	call	printf
	lui	a0, %hi(.L.str.30)
	addi	a0, a0, %lo(.L.str.30)
	call	strdup
	mv	a2, a0
	lui	a0, %hi(.L.str.31)
	addi	a0, a0, %lo(.L.str.31)
	li	a1, 0
	call	printf
	lui	a0, %hi(bye)
	addi	a0, a0, %lo(bye)
	call	atexit
	lui	a0, %hi(first)
	addi	a0, a0, %lo(first)
	call	atexit
	li	a0, 3
	call	exit
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        # -- End function
	.p2align	1                               # -- Begin function by_value
	.type	by_value,@function
by_value:                               # @by_value
# %bb.0:
	lw	a0, 0(a0)
	lui	a2, 419430
	addi	a2, a2, 1639
	mulh	a0, a0, a2
	srli	a2, a0, 31
	srai	a0, a0, 2
	lw	a1, 0(a1)
	add	a0, a0, a2
	lui	a2, 629146
	addi	a2, a2, -1639
	mulh	a1, a1, a2
	srli	a2, a1, 31
	srai	a1, a1, 2
	add	a1, a1, a2
	add	a0, a0, a1
	ret
.Lfunc_end1:
	.size	by_value, .Lfunc_end1-by_value
                                        # -- End function
	.p2align	1                               # -- Begin function bye
	.type	bye,@function
bye:                                    # @bye
# %bb.0:
	lui	a0, %hi(.L.str.32)
	addi	a0, a0, %lo(.L.str.32)
	tail	puts
.Lfunc_end2:
	.size	bye, .Lfunc_end2-bye
                                        # -- End function
	.p2align	1                               # -- Begin function first
	.type	first,@function
first:                                  # @first
# %bb.0:
	lui	a0, %hi(.L.str.33)
	addi	a0, a0, %lo(.L.str.33)
	tail	puts
.Lfunc_end3:
	.size	first, .Lfunc_end3-first
                                        # -- End function
	.type	.L.str.1,@object                # @.str.1
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.1:
	.asciz	"World"
	.size	.L.str.1, 6

	.type	.L.str.2,@object                # @.str.2
.L.str.2:
	.asciz	"!!!"
	.size	.L.str.2, 4

	.type	.L.str.4,@object                # @.str.4
.L.str.4:
	.asciz	"%s %d %s %d\n"
	.size	.L.str.4, 13

	.type	.L.str.5,@object                # @.str.5
.L.str.5:
	.asciz	"%d %d %d %d %d\n"
	.size	.L.str.5, 16

	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"HeLLo"
	.size	.L.str.6, 6

	.type	.L.str.7,@object                # @.str.7
.L.str.7:
	.asciz	"hEllO"
	.size	.L.str.7, 6

	.type	.L.str.8,@object                # @.str.8
.L.str.8:
	.asciz	"%s|%s|%s|%s|%d\n"
	.size	.L.str.8, 16

	.type	.L.str.9,@object                # @.str.9
.L.str.9:
	.asciz	"Wor"
	.size	.L.str.9, 4

	.type	.L.str.10,@object               # @.str.10
.L.str.10:
	.asciz	"xyzW"
	.size	.L.str.10, 5

	.type	.L.str.11,@object               # @.str.11
.L.str.11:
	.asciz	"%d %d %d\n"
	.size	.L.str.11, 10

	.type	.L.str.15,@object               # @.str.15
.L.str.15:
	.asciz	" ,!"
	.size	.L.str.15, 4

	.type	.L.str.16,@object               # @.str.16
.L.str.16:
	.asciz	"[%s]"
	.size	.L.str.16, 5

	.type	.L.str.18,@object               # @.str.18
.L.str.18:
	.asciz	"MiXed 123, case."
	.size	.L.str.18, 17

	.type	.L.str.19,@object               # @.str.19
.L.str.19:
	.asciz	"%ld %ld %lu %lld %llu\n"
	.size	.L.str.19, 23

	.type	.L.str.20,@object               # @.str.20
.L.str.20:
	.asciz	" -0x1fz"
	.size	.L.str.20, 8

	.type	.L.str.23,@object               # @.str.23
.L.str.23:
	.asciz	"-9223372036854775809"
	.size	.L.str.23, 21

	.type	.L.str.25,@object               # @.str.25
.L.str.25:
	.asciz	"%s %d\n"
	.size	.L.str.25, 7

	.type	.L.str.26,@object               # @.str.26
.L.str.26:
	.asciz	"42 is it"
	.size	.L.str.26, 9

	.type	.L.str.27,@object               # @.str.27
.L.str.27:
	.asciz	"%d%c"
	.size	.L.str.27, 5

	.type	.L.str.28,@object               # @.str.28
.L.str.28:
	.asciz	"%d\n"
	.size	.L.str.28, 4

	.type	.L.str.29,@object               # @.str.29
.L.str.29:
	.asciz	"%u\n"
	.size	.L.str.29, 4

	.type	.L.str.30,@object               # @.str.30
.L.str.30:
	.asciz	"copied"
	.size	.L.str.30, 7

	.type	.L.str.31,@object               # @.str.31
.L.str.31:
	.asciz	"%d %s\n"
	.size	.L.str.31, 7

	.type	.L.str.32,@object               # @.str.32
.L.str.32:
	.asciz	"bye"
	.size	.L.str.32, 4

	.type	.L.str.33,@object               # @.str.33
.L.str.33:
	.asciz	"first"
	.size	.L.str.33, 6

	.type	.Lstr,@object                   # @str
	.section	.rodata,"a",@progbits
.Lstr:
	.asciz	"abc\000\000\000\000\000\000\000"
	.size	.Lstr, 11

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym by_value
	.addrsig_sym bye
	.addrsig_sym first
