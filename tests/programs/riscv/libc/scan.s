	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_c2p0"
	.file	"scan.c"
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -192
	sw	ra, 188(sp)                     # 4-byte Folded Spill
	sw	s0, 184(sp)                     # 4-byte Folded Spill
	sw	s1, 180(sp)                     # 4-byte Folded Spill
	sw	s2, 176(sp)                     # 4-byte Folded Spill
	sw	s3, 172(sp)                     # 4-byte Folded Spill
	sw	s4, 168(sp)                     # 4-byte Folded Spill
	sw	s5, 164(sp)                     # 4-byte Folded Spill
	sw	s6, 160(sp)                     # 4-byte Folded Spill
	sw	s7, 156(sp)                     # 4-byte Folded Spill
	sw	s8, 152(sp)                     # 4-byte Folded Spill
	sw	s9, 148(sp)                     # 4-byte Folded Spill
	lui	a0, %hi(numbers)
	addi	s8, a0, %lo(numbers)
	lui	a0, %hi(.L.str)
	addi	s4, a0, %lo(.L.str)
	lui	a0, %hi(.L.str.1)
	addi	s2, a0, %lo(.L.str.1)
	addi	s9, s8, 116
	lui	a0, %hi(.L.str.2)
	addi	s5, a0, %lo(.L.str.2)
	lui	a0, %hi(.L.str.4)
	addi	s3, a0, %lo(.L.str.4)
	j	.LBB0_3
.LBB0_1:                                #   in Loop: Header=BB0_3 Depth=1
	addi	a0, sp, 32
	mv	a1, s6
	li	a2, 0
	call	strtold
	lw	a0, 32(sp)
	lw	a1, 36(sp)
	lw	a2, 40(sp)
	lw	a3, 44(sp)
	sw	a3, 28(sp)
	sw	a2, 24(sp)
	sw	a1, 20(sp)
	addi	a1, sp, 16
	sw	a0, 16(sp)
	mv	a0, s3
	call	printf
.LBB0_2:                                #   in Loop: Header=BB0_3 Depth=1
	addi	s8, s8, 4
	beq	s8, s9, .LBB0_7
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	lw	s6, 0(s8)
	call	__errno_location
	sw	zero, 0(a0)
	addi	a1, sp, 116
	mv	a0, s6
	call	strtod
	mv	s1, a0
	mv	s0, a1
	call	__errno_location
	lw	a1, 116(sp)
	lw	s7, 0(a0)
	sub	a2, a1, s6
	mv	a0, s4
	mv	a1, s6
	mv	a3, s7
	call	printf
	mv	a0, s1
	mv	a1, s0
	mv	a2, s1
	mv	a3, s0
	call	__unorddf2
	bnez	a0, .LBB0_6
# %bb.4:                                #   in Loop: Header=BB0_3 Depth=1
	mv	a0, s6
	li	a1, 0
	call	strtof
	call	__extendsfdf2
	mv	a6, a0
	mv	a0, s5
	mv	a2, s1
	mv	a3, s0
	mv	a4, s1
	mv	a5, s0
	mv	a7, a1
	call	printf
	beqz	s7, .LBB0_1
# %bb.5:                                #   in Loop: Header=BB0_3 Depth=1
	li	a0, 10
	call	putchar
	j	.LBB0_2
.LBB0_6:                                #   in Loop: Header=BB0_3 Depth=1
	mv	a0, s2
	call	puts
	j	.LBB0_2
.LBB0_7:
	lui	a0, %hi(.L.str.6)
	addi	a0, a0, %lo(.L.str.6)
	call	atof
	mv	a2, a0
	lui	a0, %hi(.L.str.5)
	addi	a0, a0, %lo(.L.str.5)
	mv	a3, a1
	call	printf
	sw	zero, 144(sp)
	sw	zero, 140(sp)
	sw	zero, 136(sp)
	sw	zero, 128(sp)
	sw	zero, 124(sp)
	sw	zero, 120(sp)
	sw	zero, 116(sp)
	sw	zero, 112(sp)
	sw	zero, 108(sp)
	sw	zero, 104(sp)
	sw	zero, 100(sp)
	addi	s2, sp, 108
	lui	a0, %hi(.L.str.8)
	addi	a0, a0, %lo(.L.str.8)
	lui	a1, %hi(.L.str.9)
	addi	a1, a1, %lo(.L.str.9)
	addi	a2, sp, 144
	addi	a3, sp, 140
	addi	a4, sp, 136
	call	sscanf
	mv	a1, a0
	lui	a0, %hi(.L.str.7)
	addi	s4, a0, %lo(.L.str.7)
	mv	a0, s4
	call	printf
	lw	a1, 144(sp)
	lw	a2, 140(sp)
	lw	a3, 136(sp)
	lui	a0, %hi(.L.str.10)
	addi	a0, a0, %lo(.L.str.10)
	call	printf
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
	lui	a1, %hi(.L.str.12)
	addi	a1, a1, %lo(.L.str.12)
	addi	a2, sp, 116
	addi	a3, sp, 144
	addi	a4, sp, 76
	addi	a5, sp, 132
	addi	a6, sp, 100
	call	sscanf
	mv	a1, a0
	mv	a0, s4
	call	printf
	lw	s0, 144(sp)
	lw	a0, 76(sp)
	call	__extendsfdf2
	lw	a6, 132(sp)
	mv	a4, a0
	mv	a5, a1
	lui	a0, %hi(.L.str.13)
	addi	a0, a0, %lo(.L.str.13)
	addi	a1, sp, 116
	addi	a7, sp, 100
	mv	a2, s0
	call	printf
	lui	a0, %hi(.L.str.14)
	addi	a0, a0, %lo(.L.str.14)
	lui	a1, %hi(.L.str.15)
	addi	a1, a1, %lo(.L.str.15)
	addi	a2, sp, 144
	addi	a3, sp, 140
	addi	a4, sp, 98
	addi	a5, sp, 97
	addi	a6, sp, 92
	call	sscanf
	mv	a1, a0
	mv	a0, s4
	call	printf
	lw	a1, 144(sp)
	lw	a2, 140(sp)
	lh	a3, 98(sp)
	lb	a4, 97(sp)
	lw	a5, 92(sp)
	lui	a0, %hi(.L.str.16)
	addi	a0, a0, %lo(.L.str.16)
	call	printf
	lui	a0, %hi(.L.str.17)
	addi	a0, a0, %lo(.L.str.17)
	lui	a1, %hi(.L.str.18)
	addi	a1, a1, %lo(.L.str.18)
	addi	a2, sp, 80
	addi	a3, sp, 64
	addi	a4, sp, 48
	call	sscanf
	mv	a1, a0
	mv	a0, s4
	call	printf
	lw	a3, 84(sp)
	lw	a2, 80(sp)
	lw	a5, 68(sp)
	lw	a4, 64(sp)
	lw	a1, 48(sp)
	lw	a0, 52(sp)
	lw	s1, 56(sp)
	lw	s0, 60(sp)
	sw	s0, 12(sp)
	sw	s1, 8(sp)
	sw	a0, 4(sp)
	lui	a0, %hi(.L.str.19)
	addi	a0, a0, %lo(.L.str.19)
	mv	a6, sp
	sw	a1, 0(sp)
	call	printf
	lui	a0, %hi(.L.str.3)
	addi	a0, a0, %lo(.L.str.3)
	addi	a2, sp, 144
	mv	a1, s4
	call	sscanf
	mv	s3, a0
	lui	a0, %hi(.L.str.21)
	addi	a0, a0, %lo(.L.str.21)
	addi	a2, sp, 144
	mv	a1, s4
	call	sscanf
	mv	s0, a0
	lui	a0, %hi(.L.str.22)
	addi	a0, a0, %lo(.L.str.22)
	lui	a1, %hi(.L.str.23)
	addi	a1, a1, %lo(.L.str.23)
	addi	a2, sp, 144
	addi	a3, sp, 140
	call	sscanf
	mv	s1, a0
	lui	a0, %hi(.L.str.24)
	addi	a0, a0, %lo(.L.str.24)
	lui	a1, %hi(.L.str.25)
	addi	a1, a1, %lo(.L.str.25)
	addi	a2, sp, 64
	call	sscanf
	mv	a4, a0
	lui	a0, %hi(.L.str.20)
	addi	a0, a0, %lo(.L.str.20)
	mv	a1, s3
	mv	a2, s0
	mv	a3, s1
	call	printf
	sb	zero, 119(sp)
	lui	a0, %hi(.L.str.26)
	addi	a0, a0, %lo(.L.str.26)
	lui	a1, %hi(.L.str.27)
	addi	a1, a1, %lo(.L.str.27)
	addi	a2, sp, 116
	call	sscanf
	mv	a1, a0
	mv	a0, s4
	call	printf
	lui	a0, %hi(.L.str.28)
	addi	a0, a0, %lo(.L.str.28)
	addi	a1, sp, 116
	call	printf
	lui	a0, %hi(.L.str.29)
	addi	a0, a0, %lo(.L.str.29)
	lui	a1, %hi(.L.str.30)
	addi	a1, a1, %lo(.L.str.30)
	addi	a2, sp, 116
	addi	a3, sp, 100
	mv	a4, s2
	call	sscanf
	mv	a1, a0
	mv	a0, s4
	call	printf
	lui	a0, %hi(.L.str.31)
	addi	a0, a0, %lo(.L.str.31)
	addi	a1, sp, 116
	addi	a2, sp, 100
	mv	a3, s2
	call	printf
	li	a0, 0
	lw	ra, 188(sp)                     # 4-byte Folded Reload
	lw	s0, 184(sp)                     # 4-byte Folded Reload
	lw	s1, 180(sp)                     # 4-byte Folded Reload
	lw	s2, 176(sp)                     # 4-byte Folded Reload
	lw	s3, 172(sp)                     # 4-byte Folded Reload
	lw	s4, 168(sp)                     # 4-byte Folded Reload
	lw	s5, 164(sp)                     # 4-byte Folded Reload
	lw	s6, 160(sp)                     # 4-byte Folded Reload
	lw	s7, 156(sp)                     # 4-byte Folded Reload
	lw	s8, 152(sp)                     # 4-byte Folded Reload
	lw	s9, 148(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 192
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        # -- End function
	.type	numbers,@object                 # @numbers
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
numbers:
	.word	.L.str.32
	.word	.L.str.33
	.word	.L.str.34
	.word	.L.str.24
	.word	.L.str.35
	.word	.L.str.36
	.word	.L.str.37
	.word	.L.str.38
	.word	.L.str.39
	.word	.L.str.40
	.word	.L.str.41
	.word	.L.str.42
	.word	.L.str.43
	.word	.L.str.44
	.word	.L.str.45
	.word	.L.str.46
	.word	.L.str.47
	.word	.L.str.48
	.word	.L.str.49
	.word	.L.str.50
	.word	.L.str.51
	.word	.L.str.52
	.word	.L.str.53
	.word	.L.str.54
	.word	.L.str.55
	.word	.L.str.56
	.word	.L.str.57
	.word	.L.str.58
	.word	.L.str.59
	.size	numbers, 116

	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"%s: %d %d"
	.size	.L.str, 10

	.type	.L.str.1,@object                # @.str.1
.L.str.1:
	.asciz	" nan"
	.size	.L.str.1, 5

	.type	.L.str.2,@object                # @.str.2
.L.str.2:
	.asciz	" %.17g %a %.9g"
	.size	.L.str.2, 15

	.type	.L.str.3,@object                # @.str.3
.L.str.3:
	.zero	1
	.size	.L.str.3, 1

	.type	.L.str.4,@object                # @.str.4
.L.str.4:
	.asciz	" %.15Lg\n"
	.size	.L.str.4, 9

	.type	.L.str.5,@object                # @.str.5
.L.str.5:
	.asciz	"%g\n"
	.size	.L.str.5, 4

	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"-12.75abc"
	.size	.L.str.6, 10

	.type	.L.str.7,@object                # @.str.7
.L.str.7:
	.asciz	"%d"
	.size	.L.str.7, 3

	.type	.L.str.8,@object                # @.str.8
.L.str.8:
	.asciz	"12, -34 0x1f"
	.size	.L.str.8, 13

	.type	.L.str.9,@object                # @.str.9
.L.str.9:
	.asciz	"%d, %d %i"
	.size	.L.str.9, 10

	.type	.L.str.10,@object               # @.str.10
.L.str.10:
	.asciz	" %d %d %d\n"
	.size	.L.str.10, 11

	.type	.L.str.11,@object               # @.str.11
.L.str.11:
	.asciz	"part-07: 98.5% done"
	.size	.L.str.11, 20

	.type	.L.str.12,@object               # @.str.12
.L.str.12:
	.asciz	"%[a-z]-%2d: %f%% %n%15s"
	.size	.L.str.12, 24

	.type	.L.str.13,@object               # @.str.13
.L.str.13:
	.asciz	" %s %d %g %d %s\n"
	.size	.L.str.13, 17

	.type	.L.str.14,@object               # @.str.14
.L.str.14:
	.asciz	"077 ff 70000 300 -5"
	.size	.L.str.14, 20

	.type	.L.str.15,@object               # @.str.15
.L.str.15:
	.asciz	"%o %x %hd %hhd %ld"
	.size	.L.str.15, 19

	.type	.L.str.16,@object               # @.str.16
.L.str.16:
	.asciz	" %d %d %d %d %ld\n"
	.size	.L.str.16, 18

	.type	.L.str.17,@object               # @.str.17
.L.str.17:
	.asciz	"-9223372036854775808 1e-3 2.5e10 7"
	.size	.L.str.17, 35

	.type	.L.str.18,@object               # @.str.18
.L.str.18:
	.asciz	"%lld%lf%Lf%*d"
	.size	.L.str.18, 14

	.type	.L.str.19,@object               # @.str.19
.L.str.19:
	.asciz	" %lld %g %Lg\n"
	.size	.L.str.19, 14

	.type	.L.str.20,@object               # @.str.20
.L.str.20:
	.asciz	"%d %d %d %d\n"
	.size	.L.str.20, 13

	.type	.L.str.21,@object               # @.str.21
.L.str.21:
	.asciz	"x"
	.size	.L.str.21, 2

	.type	.L.str.22,@object               # @.str.22
.L.str.22:
	.asciz	"5 x"
	.size	.L.str.22, 4

	.type	.L.str.23,@object               # @.str.23
.L.str.23:
	.asciz	"%d %d"
	.size	.L.str.23, 6

	.type	.L.str.24,@object               # @.str.24
.L.str.24:
	.asciz	"1e+"
	.size	.L.str.24, 4

	.type	.L.str.25,@object               # @.str.25
.L.str.25:
	.asciz	"%lf"
	.size	.L.str.25, 4

	.type	.L.str.26,@object               # @.str.26
.L.str.26:
	.asciz	"a b"
	.size	.L.str.26, 4

	.type	.L.str.27,@object               # @.str.27
.L.str.27:
	.asciz	"%3c"
	.size	.L.str.27, 4

	.type	.L.str.28,@object               # @.str.28
.L.str.28:
	.asciz	" %s\n"
	.size	.L.str.28, 5

	.type	.L.str.29,@object               # @.str.29
.L.str.29:
	.asciz	"key=[v]alue"
	.size	.L.str.29, 12

	.type	.L.str.30,@object               # @.str.30
.L.str.30:
	.asciz	"%[^=]=%[][v]%s"
	.size	.L.str.30, 15

	.type	.L.str.31,@object               # @.str.31
.L.str.31:
	.asciz	" %s %s %s\n"
	.size	.L.str.31, 11

	.type	.L.str.32,@object               # @.str.32
.L.str.32:
	.asciz	"0"
	.size	.L.str.32, 2

	.type	.L.str.33,@object               # @.str.33
.L.str.33:
	.asciz	"-0"
	.size	.L.str.33, 3

	.type	.L.str.34,@object               # @.str.34
.L.str.34:
	.asciz	" 1.5x"
	.size	.L.str.34, 6

	.type	.L.str.35,@object               # @.str.35
.L.str.35:
	.asciz	"0x1.8p3"
	.size	.L.str.35, 8

	.type	.L.str.36,@object               # @.str.36
.L.str.36:
	.asciz	"0x.p1"
	.size	.L.str.36, 6

	.type	.L.str.37,@object               # @.str.37
.L.str.37:
	.asciz	"infinity"
	.size	.L.str.37, 9

	.type	.L.str.38,@object               # @.str.38
.L.str.38:
	.asciz	"-inF"
	.size	.L.str.38, 5

	.type	.L.str.39,@object               # @.str.39
.L.str.39:
	.asciz	"nan"
	.size	.L.str.39, 4

	.type	.L.str.40,@object               # @.str.40
.L.str.40:
	.asciz	"."
	.size	.L.str.40, 2

	.type	.L.str.41,@object               # @.str.41
.L.str.41:
	.asciz	"-.5e2"
	.size	.L.str.41, 6

	.type	.L.str.42,@object               # @.str.42
.L.str.42:
	.asciz	"1e400"
	.size	.L.str.42, 6

	.type	.L.str.43,@object               # @.str.43
.L.str.43:
	.asciz	"1e-400"
	.size	.L.str.43, 7

	.type	.L.str.44,@object               # @.str.44
.L.str.44:
	.asciz	"2.4703282292062327e-324"
	.size	.L.str.44, 24

	.type	.L.str.45,@object               # @.str.45
.L.str.45:
	.asciz	"2.4703282292062328e-324"
	.size	.L.str.45, 24

	.type	.L.str.46,@object               # @.str.46
.L.str.46:
	.asciz	"2.2250738585072011e-308"
	.size	.L.str.46, 24

	.type	.L.str.47,@object               # @.str.47
.L.str.47:
	.asciz	"1.7976931348623157e308"
	.size	.L.str.47, 23

	.type	.L.str.48,@object               # @.str.48
.L.str.48:
	.asciz	"9007199254740993"
	.size	.L.str.48, 17

	.type	.L.str.49,@object               # @.str.49
.L.str.49:
	.asciz	"9007199254740993.00000000000000000000000000000001"
	.size	.L.str.49, 50

	.type	.L.str.50,@object               # @.str.50
.L.str.50:
	.asciz	"3.1415926535897932384626433832795"
	.size	.L.str.50, 34

	.type	.L.str.51,@object               # @.str.51
.L.str.51:
	.asciz	"16777217"
	.size	.L.str.51, 9

	.type	.L.str.52,@object               # @.str.52
.L.str.52:
	.asciz	"16777217.0000000000001"
	.size	.L.str.52, 23

	.type	.L.str.53,@object               # @.str.53
.L.str.53:
	.asciz	"3.4028235677973366e38"
	.size	.L.str.53, 22

	.type	.L.str.54,@object               # @.str.54
.L.str.54:
	.asciz	"1.4e-45"
	.size	.L.str.54, 8

	.type	.L.str.55,@object               # @.str.55
.L.str.55:
	.asciz	"0x1.fffffefp0"
	.size	.L.str.55, 14

	.type	.L.str.56,@object               # @.str.56
.L.str.56:
	.asciz	"123456789012345678901234567890"
	.size	.L.str.56, 31

	.type	.L.str.57,@object               # @.str.57
.L.str.57:
	.asciz	"0.1"
	.size	.L.str.57, 4

	.type	.L.str.58,@object               # @.str.58
.L.str.58:
	.asciz	"1e23"
	.size	.L.str.58, 5

	.type	.L.str.59,@object               # @.str.59
.L.str.59:
	.asciz	"8.5e-5"
	.size	.L.str.59, 7

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
