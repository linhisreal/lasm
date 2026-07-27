	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"stdio.c"
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -288
	sw	ra, 284(sp)                     # 4-byte Folded Spill
	sw	s0, 280(sp)                     # 4-byte Folded Spill
	sw	s1, 276(sp)                     # 4-byte Folded Spill
	sw	s2, 272(sp)                     # 4-byte Folded Spill
	sw	s3, 268(sp)                     # 4-byte Folded Spill
	sw	s4, 264(sp)                     # 4-byte Folded Spill
	sw	s5, 260(sp)                     # 4-byte Folded Spill
	sw	s6, 256(sp)                     # 4-byte Folded Spill
	sw	s7, 252(sp)                     # 4-byte Folded Spill
	sw	s8, 248(sp)                     # 4-byte Folded Spill
	sw	s9, 244(sp)                     # 4-byte Folded Spill
	sw	s10, 240(sp)                    # 4-byte Folded Spill
	sw	s11, 236(sp)                    # 4-byte Folded Spill
	lui	a0, %hi(main.ints)
	addi	s1, a0, %lo(main.ints)
	lui	a0, 1048573
	addi	s2, a0, -57
	lui	s3, 524288
	addi	s3, s3, -1
	addi	s4, s1, 56
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	lw	s0, 0(s1)
	mv	a0, s0
	li	a1, 0
	call	printf
	li	a1, 1
	mv	a0, s0
	call	printf
	li	a1, -1
	mv	a0, s0
	call	printf
	li	a1, 42
	mv	a0, s0
	call	printf
	mv	a0, s0
	mv	a1, s2
	call	printf
	mv	a0, s0
	mv	a1, s3
	call	printf
	lui	a1, 524288
	mv	a0, s0
	call	printf
	li	a0, 10
	call	putchar
	addi	s1, s1, 4
	bne	s1, s4, .LBB0_1
# %bb.2:
	lui	a0, %hi(main.floats)
	addi	s7, a0, %lo(main.floats)
	lui	a0, 629146
	addi	a0, a0, -1638
	sw	a0, 164(sp)                     # 4-byte Folded Spill
	lui	a0, 261018
	addi	a0, a0, -1639
	sw	a0, 160(sp)                     # 4-byte Folded Spill
	lui	a0, 349525
	addi	a0, a0, 1365
	sw	a0, 156(sp)                     # 4-byte Folded Spill
	lui	a0, 785749
	addi	a0, a0, 1365
	sw	a0, 152(sp)                     # 4-byte Folded Spill
	lui	a0, 270378
	addi	a0, a0, 95
	sw	a0, 148(sp)                     # 4-byte Folded Spill
	lui	a0, 268759
	addi	a0, a0, -204
	sw	a0, 144(sp)                     # 4-byte Folded Spill
	lui	a0, 560695
	addi	a0, a0, -1807
	sw	a0, 140(sp)                     # 4-byte Folded Spill
	lui	a0, 257616
	addi	s9, a0, -1867
	lui	a0, 828796
	addi	s10, a0, 1303
	lui	a0, 282110
	addi	s11, a0, 389
	lui	s0, 524032
	addi	s0, s0, -1
	lui	a0, 963012
	addi	s1, a0, 813
	lui	a0, 258467
	addi	s2, a0, 1762
	lui	a0, 266984
	addi	s3, a0, 1151
	lui	a0, 671089
	addi	s4, a0, -1475
	lui	a0, 262720
	addi	s5, a0, -656
	mv	s8, s7
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	lw	s6, 0(s7)
	mv	a0, s6
	li	a2, 0
	li	a3, 0
	call	printf
	lui	a3, 524288
	mv	a0, s6
	li	a2, 0
	call	printf
	lui	a3, 261888
	mv	a0, s6
	li	a2, 0
	call	printf
	mv	a0, s6
	lw	a2, 164(sp)                     # 4-byte Folded Reload
	lw	a3, 160(sp)                     # 4-byte Folded Reload
	call	printf
	lui	a3, 262208
	mv	a0, s6
	li	a2, 0
	call	printf
	lui	a3, 262336
	mv	a0, s6
	li	a2, 0
	call	printf
	mv	a0, s6
	lw	a2, 156(sp)                     # 4-byte Folded Reload
	lw	a3, 152(sp)                     # 4-byte Folded Reload
	call	printf
	lui	a2, 131072
	mv	a0, s6
	lw	a3, 148(sp)                     # 4-byte Folded Reload
	call	printf
	lui	a2, 346112
	mv	a0, s6
	lw	a3, 144(sp)                     # 4-byte Folded Reload
	call	printf
	mv	a0, s6
	lw	a2, 140(sp)                     # 4-byte Folded Reload
	mv	a3, s9
	call	printf
	mv	a0, s6
	mv	a2, s10
	mv	a3, s11
	call	printf
	li	a2, 1
	mv	a0, s6
	li	a3, 0
	call	printf
	li	a2, -1
	mv	a0, s6
	mv	a3, s0
	call	printf
	lui	a3, 524032
	mv	a0, s6
	li	a2, 0
	call	printf
	lui	a3, 1048320
	mv	a0, s6
	li	a2, 0
	call	printf
	mv	a0, s6
	mv	a2, s1
	mv	a3, s2
	call	printf
	mv	a0, s6
	li	a2, 0
	mv	a3, s3
	call	printf
	mv	a0, s6
	mv	a2, s4
	mv	a3, s5
	call	printf
	li	a0, 10
	call	putchar
	addi	s7, s7, 4
	addi	a0, s8, 56
	bne	s7, a0, .LBB0_3
# %bb.4:
	lui	a0, 1
	addi	a0, a0, 564
	sw	a0, 8(sp)
	li	a0, 88
	sw	a0, 4(sp)
	li	a1, 77
	lui	a0, %hi(.L.str.28)
	addi	a0, a0, %lo(.L.str.28)
	lui	a2, 563901
	addi	a6, a2, -529
	lui	a2, 4660
	addi	a7, a2, 1383
	lui	a3, 524288
	li	a4, -1
	li	a5, -1
	sw	a1, 0(sp)
	li	a2, 0
	call	printf
	lui	a0, 262290
	addi	a0, a0, 505
	sw	a0, 20(sp)
	lui	a0, 983480
	addi	a0, a0, 1646
	sw	a0, 16(sp)
	li	a0, 2
	sw	a0, 8(sp)
	li	s1, 7
	sw	s1, 4(sp)
	li	s0, 5
	lui	a0, %hi(.L.str.29)
	addi	a0, a0, %lo(.L.str.29)
	lui	a1, %hi(.L.str.30)
	addi	a1, a1, %lo(.L.str.30)
	li	a5, 120
	li	a6, 5
	li	a7, 7
	sw	s0, 0(sp)
	mv	a2, a1
	mv	a3, a1
	mv	a4, a1
	call	printf
	lui	a0, 262336
	sw	a0, 12(sp)
	sw	zero, 8(sp)
	lui	a0, 262432
	sw	a0, 28(sp)
	sw	zero, 24(sp)
	lui	a0, 262496
	sw	a0, 44(sp)
	sw	zero, 40(sp)
	lui	a0, 262560
	sw	a0, 60(sp)
	sw	zero, 56(sp)
	lui	a0, 262624
	sw	a0, 76(sp)
	sw	zero, 72(sp)
	lui	a0, 262672
	sw	a0, 92(sp)
	sw	zero, 88(sp)
	lui	a0, 262704
	sw	a0, 108(sp)
	sw	zero, 104(sp)
	lui	a0, 262736
	sw	a0, 124(sp)
	sw	zero, 120(sp)
	li	a0, 10
	sw	a0, 112(sp)
	li	a0, 9
	sw	a0, 96(sp)
	li	a0, 8
	sw	a0, 80(sp)
	sw	s1, 64(sp)
	li	a0, 6
	sw	a0, 48(sp)
	sw	s0, 32(sp)
	li	a0, 4
	sw	a0, 16(sp)
	li	a2, 3
	lui	a0, %hi(.L.str.31)
	addi	a0, a0, %lo(.L.str.31)
	li	a1, 1
	lui	a3, 262016
	li	a4, 2
	lui	a7, 262208
	sw	a2, 0(sp)
	li	a2, 0
	li	a6, 0
	call	printf
	lui	a0, %hi(.L.str.32)
	addi	a1, a0, %lo(.L.str.32)
	lui	a0, %hi(.L.str.33)
	addi	a2, a0, %lo(.L.str.33)
	lui	a0, 301
	addi	a3, a0, 1671
	addi	a0, sp, 172
	call	rest
	lui	a0, %hi(.L.str.34)
	addi	a1, a0, %lo(.L.str.34)
	addi	a0, sp, 172
	li	a2, 5
	call	rest
	lui	a0, %hi(.L.str.35)
	addi	a0, a0, %lo(.L.str.35)
	li	a1, 7
	call	printf
	lui	a0, %hi(.L.str.38)
	addi	a0, a0, %lo(.L.str.38)
	addi	a1, sp, 168
	call	printf
	lw	a1, 168(sp)
	lui	a0, %hi(.L.str.39)
	addi	a0, a0, %lo(.L.str.39)
	call	printf
	lui	a0, %hi(.L.str.40)
	addi	a0, a0, %lo(.L.str.40)
	call	puts
	li	a0, 0
	lw	ra, 284(sp)                     # 4-byte Folded Reload
	lw	s0, 280(sp)                     # 4-byte Folded Reload
	lw	s1, 276(sp)                     # 4-byte Folded Reload
	lw	s2, 272(sp)                     # 4-byte Folded Reload
	lw	s3, 268(sp)                     # 4-byte Folded Reload
	lw	s4, 264(sp)                     # 4-byte Folded Reload
	lw	s5, 260(sp)                     # 4-byte Folded Reload
	lw	s6, 256(sp)                     # 4-byte Folded Reload
	lw	s7, 252(sp)                     # 4-byte Folded Reload
	lw	s8, 248(sp)                     # 4-byte Folded Reload
	lw	s9, 244(sp)                     # 4-byte Folded Reload
	lw	s10, 240(sp)                    # 4-byte Folded Reload
	lw	s11, 236(sp)                    # 4-byte Folded Reload
	addi	sp, sp, 288
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        # -- End function
	.p2align	1                               # -- Begin function rest
	.type	rest,@function
rest:                                   # @rest
# %bb.0:
	addi	sp, sp, -48
	sw	ra, 20(sp)                      # 4-byte Folded Spill
	sw	s0, 16(sp)                      # 4-byte Folded Spill
	mv	t0, a1
	mv	s0, a0
	sw	a7, 44(sp)
	sw	a6, 40(sp)
	sw	a5, 36(sp)
	sw	a4, 32(sp)
	sw	a3, 28(sp)
	sw	a2, 24(sp)
	addi	a0, sp, 24
	sw	a0, 12(sp)
	li	a1, 12
	addi	a3, sp, 24
	mv	a0, s0
	mv	a2, t0
	call	vsnprintf
	mv	a1, a0
	lui	a0, %hi(.L.str.41)
	addi	a0, a0, %lo(.L.str.41)
	mv	a2, s0
	call	printf
	lw	ra, 20(sp)                      # 4-byte Folded Reload
	lw	s0, 16(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.Lfunc_end1:
	.size	rest, .Lfunc_end1-rest
                                        # -- End function
	.type	main.ints,@object               # @main.ints
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
main.ints:
	.word	.L.str
	.word	.L.str.1
	.word	.L.str.2
	.word	.L.str.3
	.word	.L.str.4
	.word	.L.str.5
	.word	.L.str.6
	.word	.L.str.7
	.word	.L.str.8
	.word	.L.str.9
	.word	.L.str.10
	.word	.L.str.11
	.word	.L.str.12
	.word	.L.str.13
	.size	main.ints, 56

	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"[%d]"
	.size	.L.str, 5

	.type	.L.str.1,@object                # @.str.1
.L.str.1:
	.asciz	"[%8d]"
	.size	.L.str.1, 6

	.type	.L.str.2,@object                # @.str.2
.L.str.2:
	.asciz	"[%-8d]"
	.size	.L.str.2, 7

	.type	.L.str.3,@object                # @.str.3
.L.str.3:
	.asciz	"[%08d]"
	.size	.L.str.3, 7

	.type	.L.str.4,@object                # @.str.4
.L.str.4:
	.asciz	"[%+d]"
	.size	.L.str.4, 6

	.type	.L.str.5,@object                # @.str.5
.L.str.5:
	.asciz	"[% d]"
	.size	.L.str.5, 6

	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"[%.5d]"
	.size	.L.str.6, 7

	.type	.L.str.7,@object                # @.str.7
.L.str.7:
	.asciz	"[%10.4d]"
	.size	.L.str.7, 9

	.type	.L.str.8,@object                # @.str.8
.L.str.8:
	.asciz	"[%u]"
	.size	.L.str.8, 5

	.type	.L.str.9,@object                # @.str.9
.L.str.9:
	.asciz	"[%x]"
	.size	.L.str.9, 5

	.type	.L.str.10,@object               # @.str.10
.L.str.10:
	.asciz	"[%#X]"
	.size	.L.str.10, 6

	.type	.L.str.11,@object               # @.str.11
.L.str.11:
	.asciz	"[%#o]"
	.size	.L.str.11, 6

	.type	.L.str.12,@object               # @.str.12
.L.str.12:
	.asciz	"[%hhd]"
	.size	.L.str.12, 7

	.type	.L.str.13,@object               # @.str.13
.L.str.13:
	.asciz	"[%hu]"
	.size	.L.str.13, 6

	.type	main.floats,@object             # @main.floats
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
main.floats:
	.word	.L.str.14
	.word	.L.str.15
	.word	.L.str.16
	.word	.L.str.17
	.word	.L.str.18
	.word	.L.str.19
	.word	.L.str.20
	.word	.L.str.21
	.word	.L.str.22
	.word	.L.str.23
	.word	.L.str.24
	.word	.L.str.25
	.word	.L.str.26
	.word	.L.str.27
	.size	main.floats, 56

	.type	.L.str.14,@object               # @.str.14
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.14:
	.asciz	"[%f]"
	.size	.L.str.14, 5

	.type	.L.str.15,@object               # @.str.15
.L.str.15:
	.asciz	"[%.0f]"
	.size	.L.str.15, 7

	.type	.L.str.16,@object               # @.str.16
.L.str.16:
	.asciz	"[%12.3f]"
	.size	.L.str.16, 9

	.type	.L.str.17,@object               # @.str.17
.L.str.17:
	.asciz	"[%-12.1f]"
	.size	.L.str.17, 10

	.type	.L.str.18,@object               # @.str.18
.L.str.18:
	.asciz	"[%+012.2f]"
	.size	.L.str.18, 11

	.type	.L.str.19,@object               # @.str.19
.L.str.19:
	.asciz	"[%e]"
	.size	.L.str.19, 5

	.type	.L.str.20,@object               # @.str.20
.L.str.20:
	.asciz	"[%.12e]"
	.size	.L.str.20, 8

	.type	.L.str.21,@object               # @.str.21
.L.str.21:
	.asciz	"[%g]"
	.size	.L.str.21, 5

	.type	.L.str.22,@object               # @.str.22
.L.str.22:
	.asciz	"[%.3g]"
	.size	.L.str.22, 7

	.type	.L.str.23,@object               # @.str.23
.L.str.23:
	.asciz	"[%#.9g]"
	.size	.L.str.23, 8

	.type	.L.str.24,@object               # @.str.24
.L.str.24:
	.asciz	"[%.17g]"
	.size	.L.str.24, 8

	.type	.L.str.25,@object               # @.str.25
.L.str.25:
	.asciz	"[%a]"
	.size	.L.str.25, 5

	.type	.L.str.26,@object               # @.str.26
.L.str.26:
	.asciz	"[%.2A]"
	.size	.L.str.26, 7

	.type	.L.str.27,@object               # @.str.27
.L.str.27:
	.asciz	"[%G]"
	.size	.L.str.27, 5

	.type	.L.str.28,@object               # @.str.28
.L.str.28:
	.asciz	"%lld %llu %llx %zu %ld %p\n"
	.size	.L.str.28, 27

	.type	.L.str.29,@object               # @.str.29
.L.str.29:
	.asciz	"%s|%10s|%-10s|%.2s|%c|%%|%*d|%-*d|%.*f\n"
	.size	.L.str.29, 40

	.type	.L.str.30,@object               # @.str.30
.L.str.30:
	.asciz	"abc"
	.size	.L.str.30, 4

	.type	.L.str.31,@object               # @.str.31
.L.str.31:
	.asciz	"%d %f %d %f %d %f %d %f %d %f %d %f %d %f %d %f %d %f %d %f\n"
	.size	.L.str.31, 61

	.type	.L.str.32,@object               # @.str.32
.L.str.32:
	.asciz	"%s and %d"
	.size	.L.str.32, 10

	.type	.L.str.33,@object               # @.str.33
.L.str.33:
	.asciz	"some"
	.size	.L.str.33, 5

	.type	.L.str.34,@object               # @.str.34
.L.str.34:
	.asciz	"%d"
	.size	.L.str.34, 3

	.type	.L.str.35,@object               # @.str.35
.L.str.35:
	.asciz	"%d\n"
	.size	.L.str.35, 4

	.type	.L.str.38,@object               # @.str.38
.L.str.38:
	.asciz	"1234%n"
	.size	.L.str.38, 7

	.type	.L.str.39,@object               # @.str.39
.L.str.39:
	.asciz	" %d\n"
	.size	.L.str.39, 5

	.type	.L.str.40,@object               # @.str.40
.L.str.40:
	.asciz	"a line longer than the buffer that printf collects its output in, so that it goes out on its own: .............................................................................................................................................................................."
	.size	.L.str.40, 273

	.type	.L.str.41,@object               # @.str.41
.L.str.41:
	.asciz	"%d [%s]\n"
	.size	.L.str.41, 9

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
