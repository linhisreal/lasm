	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"regex.c"
	.globl	try                             # -- Begin function try
	.p2align	1
	.type	try,@function
try:                                    # @try
# %bb.0:
	addi	sp, sp, -96
	sw	ra, 92(sp)                      # 4-byte Folded Spill
	sw	s0, 88(sp)                      # 4-byte Folded Spill
	sw	s1, 84(sp)                      # 4-byte Folded Spill
	sw	s2, 80(sp)                      # 4-byte Folded Spill
	sw	s3, 76(sp)                      # 4-byte Folded Spill
	sw	s4, 72(sp)                      # 4-byte Folded Spill
	mv	s3, a3
	mv	s2, a2
	mv	s0, a1
	mv	s1, a0
	addi	a0, sp, 40
	mv	a1, s1
	mv	a2, s0
	call	regcomp
	mv	s4, a0
	lui	a0, %hi(.L.str)
	addi	a0, a0, %lo(.L.str)
	mv	a1, s1
	mv	a2, s0
	call	printf
	beqz	s4, .LBB0_2
# %bb.1:
	addi	a1, sp, 40
	mv	a2, sp
	li	a3, 24
	mv	a0, s4
	call	regerror
	mv	a2, a0
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	mv	a3, sp
	mv	a1, s4
	call	printf
	j	.LBB0_16
.LBB0_2:
	andi	a0, s3, 4
	beqz	a0, .LBB0_4
# %bb.3:
	li	a0, 2
	sw	a0, 0(sp)
	mv	a0, s2
	call	strlen
	addi	a0, a0, -1
	sw	a0, 4(sp)
.LBB0_4:
	andi	s1, s0, 8
	srli	a0, s1, 3
	addi	a0, a0, -1
	andi	a2, a0, 5
	addi	a0, sp, 40
	mv	a3, sp
	mv	a1, s2
	mv	a4, s3
	call	regexec
	lw	a1, 64(sp)
	mv	s0, a0
	lui	a0, %hi(.L.str.2)
	addi	a0, a0, %lo(.L.str.2)
	mv	a2, s2
	mv	a3, s0
	call	printf
	or	s0, s0, s1
	bnez	s0, .LBB0_15
# %bb.5:
	lw	a2, 0(sp)
	bltz	a2, .LBB0_7
# %bb.6:
	lw	a3, 4(sp)
	lui	a0, %hi(.L.str.3)
	addi	a0, a0, %lo(.L.str.3)
	li	a1, 0
	call	printf
.LBB0_7:
	lw	a2, 8(sp)
	bltz	a2, .LBB0_9
# %bb.8:
	lw	a3, 12(sp)
	lui	a0, %hi(.L.str.3)
	addi	a0, a0, %lo(.L.str.3)
	li	a1, 1
	call	printf
.LBB0_9:
	lw	a2, 16(sp)
	bltz	a2, .LBB0_11
# %bb.10:
	lw	a3, 20(sp)
	lui	a0, %hi(.L.str.3)
	addi	a0, a0, %lo(.L.str.3)
	li	a1, 2
	call	printf
.LBB0_11:
	lw	a2, 24(sp)
	bltz	a2, .LBB0_13
# %bb.12:
	lw	a3, 28(sp)
	lui	a0, %hi(.L.str.3)
	addi	a0, a0, %lo(.L.str.3)
	li	a1, 3
	call	printf
.LBB0_13:
	lw	a2, 32(sp)
	bltz	a2, .LBB0_15
# %bb.14:
	lw	a3, 36(sp)
	lui	a0, %hi(.L.str.3)
	addi	a0, a0, %lo(.L.str.3)
	li	a1, 4
	call	printf
.LBB0_15:
	li	a0, 10
	call	putchar
	addi	a0, sp, 40
	call	regfree
.LBB0_16:
	lw	ra, 92(sp)                      # 4-byte Folded Reload
	lw	s0, 88(sp)                      # 4-byte Folded Reload
	lw	s1, 84(sp)                      # 4-byte Folded Reload
	lw	s2, 80(sp)                      # 4-byte Folded Reload
	lw	s3, 76(sp)                      # 4-byte Folded Reload
	lw	s4, 72(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 96
	ret
.Lfunc_end0:
	.size	try, .Lfunc_end0-try
                                        # -- End function
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	sw	s1, 4(sp)                       # 4-byte Folded Spill
	lui	a0, %hi(.L__const.main.cases)
	addi	a0, a0, %lo(.L__const.main.cases)
	addi	s0, a0, 4
	addi	s1, a0, 244
.LBB1_1:                                # =>This Inner Loop Header: Depth=1
	lw	a0, -4(s0)
	lw	a2, 0(s0)
	li	a1, 1
	li	a3, 0
	call	try
	addi	s0, s0, 8
	bne	s0, s1, .LBB1_1
# %bb.2:
	lui	a0, %hi(.L.str.53)
	addi	a0, a0, %lo(.L.str.53)
	lui	a1, %hi(.L.str.54)
	addi	a2, a1, %lo(.L.str.54)
	li	a1, 0
	li	a3, 0
	call	try
	lui	a0, %hi(.L.str.55)
	addi	a0, a0, %lo(.L.str.55)
	lui	a1, %hi(.L.str.56)
	addi	a2, a1, %lo(.L.str.56)
	li	a1, 0
	li	a3, 0
	call	try
	lui	a0, %hi(.L.str.57)
	addi	a0, a0, %lo(.L.str.57)
	lui	a1, %hi(.L.str.58)
	addi	a2, a1, %lo(.L.str.58)
	li	a1, 0
	li	a3, 0
	call	try
	lui	a0, %hi(.L.str.59)
	addi	a0, a0, %lo(.L.str.59)
	lui	a1, %hi(.L.str.60)
	addi	a2, a1, %lo(.L.str.60)
	li	a1, 0
	li	a3, 0
	call	try
	lui	a0, %hi(.L.str.61)
	addi	a0, a0, %lo(.L.str.61)
	lui	a1, %hi(.L.str.4)
	addi	a2, a1, %lo(.L.str.4)
	li	a1, 0
	li	a3, 0
	call	try
	lui	a0, %hi(.L.str.62)
	addi	a0, a0, %lo(.L.str.62)
	lui	a1, %hi(.L.str.63)
	addi	a2, a1, %lo(.L.str.63)
	li	a1, 3
	li	a3, 0
	call	try
	lui	a0, %hi(.L.str.64)
	addi	a0, a0, %lo(.L.str.64)
	lui	a1, %hi(.L.str.65)
	addi	a2, a1, %lo(.L.str.65)
	li	a1, 5
	li	a3, 0
	call	try
	lui	a0, %hi(.L.str.66)
	addi	a0, a0, %lo(.L.str.66)
	lui	a1, %hi(.L.str.67)
	addi	a2, a1, %lo(.L.str.67)
	li	a1, 5
	li	a3, 0
	call	try
	lui	a0, %hi(.L.str.68)
	addi	a0, a0, %lo(.L.str.68)
	lui	a1, %hi(.L.str.5)
	addi	s0, a1, %lo(.L.str.5)
	li	a1, 9
	mv	a2, s0
	li	a3, 0
	call	try
	lui	a0, %hi(.L.str.69)
	addi	a0, a0, %lo(.L.str.69)
	li	a1, 1
	li	a3, 1
	mv	a2, s0
	call	try
	lui	a0, %hi(.L.str.70)
	addi	a0, a0, %lo(.L.str.70)
	li	a1, 1
	li	a3, 2
	mv	a2, s0
	call	try
	lui	a0, %hi(.L.str.71)
	addi	a0, a0, %lo(.L.str.71)
	lui	a1, %hi(.L.str.72)
	addi	a2, a1, %lo(.L.str.72)
	li	a1, 1
	li	a3, 4
	call	try
	lui	a0, %hi(.L.str.73)
	addi	a0, a0, %lo(.L.str.73)
	lui	a1, %hi(.L.str.74)
	addi	a2, a1, %lo(.L.str.74)
	li	a1, 1
	li	a3, 0
	call	try
	lui	a0, %hi(.L.str.75)
	addi	s0, a0, %lo(.L.str.75)
	lui	a0, %hi(.L.str.76)
	addi	s1, a0, %lo(.L.str.76)
	li	a1, 1
	mv	a0, s0
	mv	a2, s1
	li	a3, 0
	call	try
	lui	a0, %hi(.L.str.77)
	addi	a1, a0, %lo(.L.str.77)
	li	a0, 6
	call	setlocale
	li	a1, 1
	mv	a0, s0
	mv	a2, s1
	li	a3, 0
	call	try
	lui	a0, %hi(.L.str.78)
	addi	a0, a0, %lo(.L.str.78)
	lui	a1, %hi(.L.str.79)
	addi	a2, a1, %lo(.L.str.79)
	li	a1, 1
	li	a3, 0
	call	try
	lui	a0, %hi(.L.str.80)
	addi	a0, a0, %lo(.L.str.80)
	lui	a1, %hi(.L.str.81)
	addi	a2, a1, %lo(.L.str.81)
	li	a1, 3
	li	a3, 0
	call	try
	li	a0, 0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
                                        # -- End function
	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"/%s/ %d"
	.size	.L.str, 8

	.type	.L.str.1,@object                # @.str.1
.L.str.1:
	.asciz	" error %d %d %s\n"
	.size	.L.str.1, 17

	.type	.L.str.2,@object                # @.str.2
.L.str.2:
	.asciz	" (%d) '%s' %d"
	.size	.L.str.2, 14

	.type	.L.str.3,@object                # @.str.3
.L.str.3:
	.asciz	" %d:%d-%d"
	.size	.L.str.3, 10

	.type	.L.str.4,@object                # @.str.4
.L.str.4:
	.zero	1
	.size	.L.str.4, 1

	.type	.L.str.5,@object                # @.str.5
.L.str.5:
	.asciz	"abc"
	.size	.L.str.5, 4

	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"xxabcabc"
	.size	.L.str.6, 9

	.type	.L.str.7,@object                # @.str.7
.L.str.7:
	.asciz	"a*b"
	.size	.L.str.7, 4

	.type	.L.str.8,@object                # @.str.8
.L.str.8:
	.asciz	"caaab"
	.size	.L.str.8, 6

	.type	.L.str.9,@object                # @.str.9
.L.str.9:
	.asciz	"(a|ab)(c|bcd)(d*)"
	.size	.L.str.9, 18

	.type	.L.str.10,@object               # @.str.10
.L.str.10:
	.asciz	"abcd"
	.size	.L.str.10, 5

	.type	.L.str.11,@object               # @.str.11
.L.str.11:
	.asciz	"(a*)*"
	.size	.L.str.11, 6

	.type	.L.str.12,@object               # @.str.12
.L.str.12:
	.asciz	"aab"
	.size	.L.str.12, 4

	.type	.L.str.13,@object               # @.str.13
.L.str.13:
	.asciz	"(a*)+"
	.size	.L.str.13, 6

	.type	.L.str.14,@object               # @.str.14
.L.str.14:
	.asciz	"b"
	.size	.L.str.14, 2

	.type	.L.str.15,@object               # @.str.15
.L.str.15:
	.asciz	"x{2,3}"
	.size	.L.str.15, 7

	.type	.L.str.16,@object               # @.str.16
.L.str.16:
	.asciz	"axxxxb"
	.size	.L.str.16, 7

	.type	.L.str.17,@object               # @.str.17
.L.str.17:
	.asciz	"(foo|foobar|bar)+"
	.size	.L.str.17, 18

	.type	.L.str.18,@object               # @.str.18
.L.str.18:
	.asciz	"a foobarfoo"
	.size	.L.str.18, 12

	.type	.L.str.19,@object               # @.str.19
.L.str.19:
	.asciz	"^[^@]+@[^@]+\\.com$"
	.size	.L.str.19, 19

	.type	.L.str.20,@object               # @.str.20
.L.str.20:
	.asciz	"me@there.com"
	.size	.L.str.20, 13

	.type	.L.str.21,@object               # @.str.21
.L.str.21:
	.asciz	"([0-9]+)-([0-9]+)"
	.size	.L.str.21, 18

	.type	.L.str.22,@object               # @.str.22
.L.str.22:
	.asciz	"tel 555-1234"
	.size	.L.str.22, 13

	.type	.L.str.23,@object               # @.str.23
.L.str.23:
	.asciz	"[[:space:]]+$"
	.size	.L.str.23, 14

	.type	.L.str.24,@object               # @.str.24
.L.str.24:
	.asciz	"ends  "
	.size	.L.str.24, 7

	.type	.L.str.25,@object               # @.str.25
.L.str.25:
	.asciz	"(a)|(b)"
	.size	.L.str.25, 8

	.type	.L.str.26,@object               # @.str.26
.L.str.26:
	.asciz	"\\bword\\b"
	.size	.L.str.26, 9

	.type	.L.str.27,@object               # @.str.27
.L.str.27:
	.asciz	"a word."
	.size	.L.str.27, 8

	.type	.L.str.28,@object               # @.str.28
.L.str.28:
	.asciz	"([a-c]+)\\1"
	.size	.L.str.28, 11

	.type	.L.str.29,@object               # @.str.29
.L.str.29:
	.asciz	"xabcabc"
	.size	.L.str.29, 8

	.type	.L.str.30,@object               # @.str.30
.L.str.30:
	.asciz	"()"
	.size	.L.str.30, 3

	.type	.L.str.31,@object               # @.str.31
.L.str.31:
	.asciz	"z"
	.size	.L.str.31, 2

	.type	.L.str.32,@object               # @.str.32
.L.str.32:
	.asciz	"a{0}b"
	.size	.L.str.32, 6

	.type	.L.str.33,@object               # @.str.33
.L.str.33:
	.asciz	"ab"
	.size	.L.str.33, 3

	.type	.L.str.34,@object               # @.str.34
.L.str.34:
	.asciz	"[]a-]+"
	.size	.L.str.34, 7

	.type	.L.str.35,@object               # @.str.35
.L.str.35:
	.asciz	"x]-a"
	.size	.L.str.35, 5

	.type	.L.str.36,@object               # @.str.36
.L.str.36:
	.asciz	"(((a)b)?c)*"
	.size	.L.str.36, 12

	.type	.L.str.37,@object               # @.str.37
.L.str.37:
	.asciz	"abcc"
	.size	.L.str.37, 5

	.type	.L.str.38,@object               # @.str.38
.L.str.38:
	.asciz	".*"
	.size	.L.str.38, 3

	.type	.L.str.39,@object               # @.str.39
.L.str.39:
	.asciz	"all\nof it"
	.size	.L.str.39, 10

	.type	.L.str.40,@object               # @.str.40
.L.str.40:
	.asciz	"(a?){3}b"
	.size	.L.str.40, 9

	.type	.L.str.41,@object               # @.str.41
.L.str.41:
	.asciz	"((a|b)*c)*d"
	.size	.L.str.41, 12

	.type	.L.str.42,@object               # @.str.42
.L.str.42:
	.asciz	"abcacd"
	.size	.L.str.42, 7

	.type	.L.str.43,@object               # @.str.43
.L.str.43:
	.asciz	"("
	.size	.L.str.43, 2

	.type	.L.str.44,@object               # @.str.44
.L.str.44:
	.asciz	"a)"
	.size	.L.str.44, 3

	.type	.L.str.45,@object               # @.str.45
.L.str.45:
	.asciz	"[a"
	.size	.L.str.45, 3

	.type	.L.str.46,@object               # @.str.46
.L.str.46:
	.asciz	"a{2"
	.size	.L.str.46, 4

	.type	.L.str.47,@object               # @.str.47
.L.str.47:
	.asciz	"*a"
	.size	.L.str.47, 3

	.type	.L.str.48,@object               # @.str.48
.L.str.48:
	.asciz	"[[:none:]]"
	.size	.L.str.48, 11

	.type	.L.str.49,@object               # @.str.49
.L.str.49:
	.asciz	"\\"
	.size	.L.str.49, 2

	.type	.L.str.50,@object               # @.str.50
.L.str.50:
	.asciz	"[b-a]"
	.size	.L.str.50, 6

	.type	.L.str.51,@object               # @.str.51
.L.str.51:
	.asciz	"a{3,2}"
	.size	.L.str.51, 7

	.type	.L.str.52,@object               # @.str.52
.L.str.52:
	.asciz	"(a)\\2"
	.size	.L.str.52, 6

	.type	.L__const.main.cases,@object    # @__const.main.cases
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
.L__const.main.cases:
	.word	.L.str.5
	.word	.L.str.6
	.word	.L.str.7
	.word	.L.str.8
	.word	.L.str.9
	.word	.L.str.10
	.word	.L.str.11
	.word	.L.str.12
	.word	.L.str.13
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
	.word	.L.str.14
	.word	.L.str.26
	.word	.L.str.27
	.word	.L.str.28
	.word	.L.str.29
	.word	.L.str.30
	.word	.L.str.31
	.word	.L.str.32
	.word	.L.str.33
	.word	.L.str.34
	.word	.L.str.35
	.word	.L.str.36
	.word	.L.str.37
	.word	.L.str.38
	.word	.L.str.39
	.word	.L.str.40
	.word	.L.str.12
	.word	.L.str.41
	.word	.L.str.42
	.word	.L.str.43
	.word	.L.str.4
	.word	.L.str.44
	.word	.L.str.44
	.word	.L.str.45
	.word	.L.str.4
	.word	.L.str.46
	.word	.L.str.4
	.word	.L.str.47
	.word	.L.str.4
	.word	.L.str.48
	.word	.L.str.4
	.word	.L.str.49
	.word	.L.str.4
	.word	.L.str.50
	.word	.L.str.4
	.word	.L.str.51
	.word	.L.str.4
	.word	.L.str.52
	.word	.L.str.4
	.size	.L__const.main.cases, 240

	.type	.L.str.53,@object               # @.str.53
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.53:
	.asciz	"\\(a\\+\\)b\\|c"
	.size	.L.str.53, 12

	.type	.L.str.54,@object               # @.str.54
.L.str.54:
	.asciz	"xaab"
	.size	.L.str.54, 5

	.type	.L.str.55,@object               # @.str.55
.L.str.55:
	.asciz	"*a\\{1,2\\}"
	.size	.L.str.55, 10

	.type	.L.str.56,@object               # @.str.56
.L.str.56:
	.asciz	"x*aaa"
	.size	.L.str.56, 6

	.type	.L.str.57,@object               # @.str.57
.L.str.57:
	.asciz	"a+(b)"
	.size	.L.str.57, 6

	.type	.L.str.58,@object               # @.str.58
.L.str.58:
	.asciz	"aa+(b)"
	.size	.L.str.58, 7

	.type	.L.str.59,@object               # @.str.59
.L.str.59:
	.asciz	"x\\(^a\\|b$\\)"
	.size	.L.str.59, 12

	.type	.L.str.60,@object               # @.str.60
.L.str.60:
	.asciz	"xb"
	.size	.L.str.60, 3

	.type	.L.str.61,@object               # @.str.61
.L.str.61:
	.asciz	"\\(x"
	.size	.L.str.61, 4

	.type	.L.str.62,@object               # @.str.62
.L.str.62:
	.asciz	"HeLLo [w-z]+"
	.size	.L.str.62, 13

	.type	.L.str.63,@object               # @.str.63
.L.str.63:
	.asciz	"say HEllO WYz"
	.size	.L.str.63, 14

	.type	.L.str.64,@object               # @.str.64
.L.str.64:
	.asciz	"^b.*$"
	.size	.L.str.64, 6

	.type	.L.str.65,@object               # @.str.65
.L.str.65:
	.asciz	"abc\nbcd\nb"
	.size	.L.str.65, 10

	.type	.L.str.66,@object               # @.str.66
.L.str.66:
	.asciz	"b.c"
	.size	.L.str.66, 4

	.type	.L.str.67,@object               # @.str.67
.L.str.67:
	.asciz	"b\nc bxc"
	.size	.L.str.67, 8

	.type	.L.str.68,@object               # @.str.68
.L.str.68:
	.asciz	"(b)"
	.size	.L.str.68, 4

	.type	.L.str.69,@object               # @.str.69
.L.str.69:
	.asciz	"^a"
	.size	.L.str.69, 3

	.type	.L.str.70,@object               # @.str.70
.L.str.70:
	.asciz	"c$"
	.size	.L.str.70, 3

	.type	.L.str.71,@object               # @.str.71
.L.str.71:
	.asciz	"b*"
	.size	.L.str.71, 3

	.type	.L.str.72,@object               # @.str.72
.L.str.72:
	.asciz	"abbbbb"
	.size	.L.str.72, 7

	.type	.L.str.73,@object               # @.str.73
.L.str.73:
	.asciz	"(x+x+)+y"
	.size	.L.str.73, 9

	.type	.L.str.74,@object               # @.str.74
.L.str.74:
	.asciz	"xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx"
	.size	.L.str.74, 41

	.type	.L.str.75,@object               # @.str.75
.L.str.75:
	.asciz	"^.\303\251"
	.size	.L.str.75, 5

	.type	.L.str.76,@object               # @.str.76
.L.str.76:
	.asciz	"\303\251\303\251"
	.size	.L.str.76, 5

	.type	.L.str.77,@object               # @.str.77
.L.str.77:
	.asciz	"C.UTF-8"
	.size	.L.str.77, 8

	.type	.L.str.78,@object               # @.str.78
.L.str.78:
	.asciz	"[^\303\251]+"
	.size	.L.str.78, 7

	.type	.L.str.79,@object               # @.str.79
.L.str.79:
	.asciz	"\303\251ab\303\274"
	.size	.L.str.79, 7

	.type	.L.str.80,@object               # @.str.80
.L.str.80:
	.asciz	"\303\211\\w"
	.size	.L.str.80, 5

	.type	.L.str.81,@object               # @.str.81
.L.str.81:
	.asciz	"a\303\251\303\274"
	.size	.L.str.81, 6

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
