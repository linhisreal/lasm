	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"locale.c"
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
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
	lui	a0, %hi(.L.str.13)
	addi	s1, a0, %lo(.L.str.13)
	lui	a0, %hi(.L.str.14)
	addi	a1, a0, %lo(.L.str.14)
	mv	a0, s1
	li	a2, 0
	call	setenv
	mv	a1, a0
	lui	a0, %hi(.L.str.12)
	addi	s5, a0, %lo(.L.str.12)
	mv	a0, s5
	call	printf
	mv	a0, s1
	call	getenv
	mv	a1, a0
	lui	a0, %hi(.L.str.15)
	addi	s4, a0, %lo(.L.str.15)
	mv	a0, s4
	call	printf
	lui	a0, %hi(.L.str.17)
	addi	a1, a0, %lo(.L.str.17)
	mv	a0, s1
	li	a2, 0
	call	setenv
	mv	a1, a0
	lui	a0, %hi(.L.str.16)
	addi	s6, a0, %lo(.L.str.16)
	mv	a0, s6
	call	printf
	mv	a0, s1
	call	getenv
	mv	a1, a0
	mv	a0, s4
	call	printf
	lui	a0, %hi(.L.str.18)
	addi	a1, a0, %lo(.L.str.18)
	li	a2, 1
	mv	a0, s1
	call	setenv
	mv	a1, a0
	mv	a0, s6
	call	printf
	mv	a0, s1
	call	getenv
	mv	a1, a0
	lui	a0, %hi(.L.str.4)
	addi	s3, a0, %lo(.L.str.4)
	mv	a0, s3
	call	printf
	lui	a0, %hi(.L.str.19)
	addi	a0, a0, %lo(.L.str.19)
	lui	a1, %hi(.L.str.10)
	addi	s2, a1, %lo(.L.str.10)
	li	a2, 1
	mv	a1, s2
	call	setenv
	mv	a1, a0
	mv	a0, s5
	call	printf
	lui	a0, %hi(.L.str.20)
	addi	a0, a0, %lo(.L.str.20)
	call	getenv
	seqz	a1, a0
	mv	a0, s6
	call	printf
	lui	a0, %hi(environment.own)
	addi	s0, a0, %lo(environment.own)
	mv	a0, s0
	call	putenv
	li	a0, 70
	sb	a0, 4(s0)
	lui	a0, %hi(.L.str.21)
	addi	s0, a0, %lo(.L.str.21)
	mv	a0, s0
	call	getenv
	mv	a1, a0
	mv	a0, s4
	call	printf
	mv	a0, s1
	call	unsetenv
	mv	a1, a0
	mv	a0, s6
	call	printf
	mv	a0, s1
	call	getenv
	seqz	a1, a0
	mv	a0, s6
	call	printf
	mv	a0, s0
	call	getenv
	mv	a1, a0
	mv	a0, s3
	call	printf
	li	a0, 6
	li	a1, 0
	call	setlocale
	mv	a1, a0
	lui	a0, %hi(.L.str)
	addi	s5, a0, %lo(.L.str)
	mv	a0, s5
	call	printf
	lui	a0, %hi(.L.str.2)
	addi	a1, a0, %lo(.L.str.2)
	li	a0, 6
	call	setlocale
	seqz	a1, a0
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	call	printf
	call	classes
	lui	a0, %hi(.L.str.3)
	addi	s4, a0, %lo(.L.str.3)
	li	a0, 0
	mv	a1, s4
	call	setlocale
	mv	a1, a0
	mv	a0, s5
	call	printf
	li	a0, 6
	li	a1, 0
	call	setlocale
	mv	a1, a0
	mv	a0, s3
	call	printf
	call	classes
	lui	a0, %hi(.L.str.5)
	addi	a1, a0, %lo(.L.str.5)
	li	a0, 6
	call	setlocale
	beqz	a0, .LBB0_2
# %bb.1:
	lui	a0, %hi(.L.str.6)
	addi	a1, a0, %lo(.L.str.6)
	j	.LBB0_3
.LBB0_2:
	lui	a0, %hi(.L.str.7)
	addi	a1, a0, %lo(.L.str.7)
.LBB0_3:
	mv	a0, s5
	call	printf
	lui	a0, %hi(.L.str.8)
	addi	s1, a0, %lo(.L.str.8)
	li	a0, 1
	mv	a1, s1
	call	setlocale
	mv	a1, a0
	mv	a0, s3
	call	printf
	lui	a0, %hi(.L.str.9)
	addi	s0, a0, %lo(.L.str.9)
	li	a2, 1
	mv	a0, s0
	mv	a1, s1
	call	setenv
	li	a0, 6
	mv	a1, s2
	call	setlocale
	mv	a1, a0
	mv	a0, s5
	call	printf
	mv	a0, s0
	call	unsetenv
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
	li	a2, 1
	mv	a1, s4
	call	setenv
	li	a0, 6
	mv	a1, s2
	call	setlocale
	mv	a1, a0
	mv	a0, s3
	call	printf
	li	a0, 0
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
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        # -- End function
	.p2align	1                               # -- Begin function classes
	.type	classes,@function
classes:                                # @classes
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
	sw	s8, 8(sp)                       # 4-byte Folded Spill
	lui	a0, %hi(picked)
	addi	s5, a0, %lo(picked)
	lui	a0, %hi(.L.str.22)
	addi	s2, a0, %lo(.L.str.22)
	addi	s6, s5, 200
.LBB1_1:                                # =>This Inner Loop Header: Depth=1
	lw	s1, 0(s5)
	mv	a0, s1
	call	iswalpha
	snez	s0, a0
	mv	a0, s1
	call	iswupper
	snez	a0, a0
	slli	a0, a0, 1
	or	s3, a0, s0
	mv	a0, s1
	call	iswlower
	snez	a0, a0
	slli	s0, a0, 2
	mv	a0, s1
	call	iswalnum
	snez	a0, a0
	slli	a0, a0, 3
	or	a0, a0, s0
	or	s3, s3, a0
	mv	a0, s1
	call	iswdigit
	snez	a0, a0
	slli	s0, a0, 4
	mv	a0, s1
	call	iswspace
	snez	a0, a0
	slli	a0, a0, 5
	or	s0, s0, a0
	mv	a0, s1
	call	iswblank
	snez	a0, a0
	slli	a0, a0, 6
	or	a0, a0, s0
	or	s3, s3, a0
	mv	a0, s1
	call	iswcntrl
	snez	a0, a0
	slli	s0, a0, 7
	mv	a0, s1
	call	iswgraph
	snez	a0, a0
	slli	a0, a0, 8
	or	s0, s0, a0
	mv	a0, s1
	call	iswprint
	snez	a0, a0
	slli	a0, a0, 9
	or	s0, s0, a0
	mv	a0, s1
	call	iswpunct
	snez	a0, a0
	slli	a0, a0, 10
	or	a0, a0, s0
	or	s0, s3, a0
	mv	a0, s1
	call	iswxdigit
	snez	a0, a0
	slli	a0, a0, 11
	or	s3, s0, a0
	mv	a0, s1
	call	towupper
	mv	s4, a0
	mv	a0, s1
	call	towlower
	mv	s0, a0
	mv	a0, s1
	call	wcwidth
	mv	a5, a0
	mv	a0, s2
	mv	a1, s1
	mv	a2, s3
	mv	a3, s4
	mv	a4, s0
	call	printf
	addi	s5, s5, 4
	bne	s5, s6, .LBB1_1
# %bb.2:
	li	s0, 0
	li	s7, 0
	li	s4, 0
	li	s5, 31
	lui	a0, %hi(.L.str.23)
	addi	s2, a0, %lo(.L.str.23)
	lui	a0, %hi(.L.str.24)
	addi	s3, a0, %lo(.L.str.24)
	li	s6, 592
.LBB1_3:                                # =>This Inner Loop Header: Depth=1
	mulhu	a0, s7, s5
	slli	a1, s4, 5
	sub	a1, a1, s4
	add	s4, a0, a1
	slli	a0, s7, 5
	sub	s7, a0, s7
	mv	a0, s2
	call	wctype
	mv	a1, a0
	mv	a0, s0
	call	iswctype
	seqz	a0, a0
	addi	a0, a0, -1
	andi	a0, a0, 3
	add	s8, s7, a0
	sltu	a0, s8, s7
	add	s4, s4, a0
	mv	a0, s3
	call	wctype
	mv	a1, a0
	mv	a0, s0
	call	iswctype
	snez	a0, a0
	add	s1, s8, a0
	sltu	a0, s1, s8
	add	s4, s4, a0
	mv	a0, s0
	call	towupper
	add	s7, s1, a0
	sltu	a0, s7, s1
	addi	s0, s0, 1
	add	s4, s4, a0
	bne	s0, s6, .LBB1_3
# %bb.4:
	lui	a0, %hi(.L.str.26)
	addi	a0, a0, %lo(.L.str.26)
	call	wctype
	mv	a1, a0
	li	a0, 97
	call	iswctype
	mv	a1, a0
	lui	a0, %hi(.L.str.25)
	addi	a0, a0, %lo(.L.str.25)
	mv	a2, s7
	mv	a3, s4
	call	printf
	lui	a0, %hi(.L.str.27)
	addi	a0, a0, %lo(.L.str.27)
	lui	a1, %hi(.L.str.28)
	addi	a1, a1, %lo(.L.str.28)
	call	wcscasecmp
	seqz	a1, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	call	printf
	lui	a0, %hi(.L.str.29)
	addi	a0, a0, %lo(.L.str.29)
	li	a1, 9
	call	wcswidth
	lui	a1, %hi(.L.str.1)
	addi	a1, a1, %lo(.L.str.1)
	mv	a2, a0
	mv	a0, a1
	mv	a1, a2
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	lw	s0, 40(sp)                      # 4-byte Folded Reload
	lw	s1, 36(sp)                      # 4-byte Folded Reload
	lw	s2, 32(sp)                      # 4-byte Folded Reload
	lw	s3, 28(sp)                      # 4-byte Folded Reload
	lw	s4, 24(sp)                      # 4-byte Folded Reload
	lw	s5, 20(sp)                      # 4-byte Folded Reload
	lw	s6, 16(sp)                      # 4-byte Folded Reload
	lw	s7, 12(sp)                      # 4-byte Folded Reload
	lw	s8, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 48
	tail	printf
.Lfunc_end1:
	.size	classes, .Lfunc_end1-classes
                                        # -- End function
	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"%s"
	.size	.L.str, 3

	.type	.L.str.1,@object                # @.str.1
.L.str.1:
	.asciz	" %d\n"
	.size	.L.str.1, 5

	.type	.L.str.2,@object                # @.str.2
.L.str.2:
	.asciz	"xx_XX"
	.size	.L.str.2, 6

	.type	.L.str.3,@object                # @.str.3
.L.str.3:
	.asciz	"C.UTF-8"
	.size	.L.str.3, 8

	.type	.L.str.4,@object                # @.str.4
.L.str.4:
	.asciz	" %s\n"
	.size	.L.str.4, 5

	.type	.L.str.5,@object                # @.str.5
.L.str.5:
	.asciz	"C.utf8"
	.size	.L.str.5, 7

	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"set"
	.size	.L.str.6, 4

	.type	.L.str.7,@object                # @.str.7
.L.str.7:
	.asciz	"not"
	.size	.L.str.7, 4

	.type	.L.str.8,@object                # @.str.8
.L.str.8:
	.asciz	"C"
	.size	.L.str.8, 2

	.type	.L.str.9,@object                # @.str.9
.L.str.9:
	.asciz	"LC_ALL"
	.size	.L.str.9, 7

	.type	.L.str.10,@object               # @.str.10
.L.str.10:
	.zero	1
	.size	.L.str.10, 1

	.type	.L.str.11,@object               # @.str.11
.L.str.11:
	.asciz	"LANG"
	.size	.L.str.11, 5

	.type	environment.own,@object         # @environment.own
	.data
environment.own:
	.asciz	"OWN=first"
	.size	environment.own, 10

	.type	.L.str.12,@object               # @.str.12
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.12:
	.asciz	"%d"
	.size	.L.str.12, 3

	.type	.L.str.13,@object               # @.str.13
.L.str.13:
	.asciz	"LASM_A"
	.size	.L.str.13, 7

	.type	.L.str.14,@object               # @.str.14
.L.str.14:
	.asciz	"one"
	.size	.L.str.14, 4

	.type	.L.str.15,@object               # @.str.15
.L.str.15:
	.asciz	" %s"
	.size	.L.str.15, 4

	.type	.L.str.16,@object               # @.str.16
.L.str.16:
	.asciz	" %d"
	.size	.L.str.16, 4

	.type	.L.str.17,@object               # @.str.17
.L.str.17:
	.asciz	"two"
	.size	.L.str.17, 4

	.type	.L.str.18,@object               # @.str.18
.L.str.18:
	.asciz	"three"
	.size	.L.str.18, 6

	.type	.L.str.19,@object               # @.str.19
.L.str.19:
	.asciz	"a=b"
	.size	.L.str.19, 4

	.type	.L.str.20,@object               # @.str.20
.L.str.20:
	.asciz	"LASM"
	.size	.L.str.20, 5

	.type	.L.str.21,@object               # @.str.21
.L.str.21:
	.asciz	"OWN"
	.size	.L.str.21, 4

	.type	picked,@object                  # @picked
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
picked:
	.word	0                               # 0x0
	.word	9                               # 0x9
	.word	32                              # 0x20
	.word	48                              # 0x30
	.word	65                              # 0x41
	.word	122                             # 0x7a
	.word	126                             # 0x7e
	.word	127                             # 0x7f
	.word	133                             # 0x85
	.word	160                             # 0xa0
	.word	170                             # 0xaa
	.word	201                             # 0xc9
	.word	223                             # 0xdf
	.word	233                             # 0xe9
	.word	255                             # 0xff
	.word	304                             # 0x130
	.word	305                             # 0x131
	.word	376                             # 0x178
	.word	452                             # 0x1c4
	.word	453                             # 0x1c5
	.word	454                             # 0x1c6
	.word	768                             # 0x300
	.word	913                             # 0x391
	.word	962                             # 0x3c2
	.word	969                             # 0x3c9
	.word	1046                            # 0x416
	.word	1078                            # 0x436
	.word	1488                            # 0x5d0
	.word	1632                            # 0x660
	.word	4256                            # 0x10a0
	.word	7838                            # 0x1e9e
	.word	8199                            # 0x2007
	.word	8201                            # 0x2009
	.word	8232                            # 0x2028
	.word	8364                            # 0x20ac
	.word	8544                            # 0x2160
	.word	11264                           # 0x2c00
	.word	12288                           # 0x3000
	.word	20013                           # 0x4e2d
	.word	42570                           # 0xa64a
	.word	44032                           # 0xac00
	.word	57344                           # 0xe000
	.word	65534                           # 0xfffe
	.word	66560                           # 0x10400
	.word	66600                           # 0x10428
	.word	119808                          # 0x1d400
	.word	125251                          # 0x1e943
	.word	128512                          # 0x1f600
	.word	131072                          # 0x20000
	.word	1114112                         # 0x110000
	.size	picked, 200

	.type	.L.str.22,@object               # @.str.22
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.22:
	.asciz	"%x %x %x %x %d\n"
	.size	.L.str.22, 16

	.type	.L.str.23,@object               # @.str.23
.L.str.23:
	.asciz	"upper"
	.size	.L.str.23, 6

	.type	.L.str.24,@object               # @.str.24
.L.str.24:
	.asciz	"punct"
	.size	.L.str.24, 6

	.type	.L.str.25,@object               # @.str.25
.L.str.25:
	.asciz	"%d %llx\n"
	.size	.L.str.25, 9

	.type	.L.str.26,@object               # @.str.26
.L.str.26:
	.asciz	"none"
	.size	.L.str.26, 5

	.type	.L.str.27,@object               # @.str.27
	.section	.rodata.str4.4,"aMS",@progbits,4
	.p2align	2, 0x0
.L.str.27:
	.word	201                             # 0xc9
	.word	84                              # 0x54
	.word	201                             # 0xc9
	.word	0                               # 0x0
	.size	.L.str.27, 16

	.type	.L.str.28,@object               # @.str.28
	.p2align	2, 0x0
.L.str.28:
	.word	233                             # 0xe9
	.word	116                             # 0x74
	.word	233                             # 0xe9
	.word	0                               # 0x0
	.size	.L.str.28, 16

	.type	.L.str.29,@object               # @.str.29
	.p2align	2, 0x0
.L.str.29:
	.word	97                              # 0x61
	.word	20013                           # 0x4e2d
	.word	101                             # 0x65
	.word	769                             # 0x301
	.word	0                               # 0x0
	.size	.L.str.29, 20

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym environment.own
