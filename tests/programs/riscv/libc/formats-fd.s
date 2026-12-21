	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"formats.c"
	.globl	shown                           # -- Begin function shown
	.p2align	1
	.type	shown,@function
shown:                                  # @shown
# %bb.0:
	addi	sp, sp, -48
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	mv	s0, a0
	sw	a7, 44(sp)
	sw	a6, 40(sp)
	sw	a5, 36(sp)
	sw	a4, 32(sp)
	sw	a3, 28(sp)
	sw	a2, 24(sp)
	sw	a1, 20(sp)
	addi	a0, sp, 20
	sw	a0, 4(sp)
	sw	a0, 0(sp)
	addi	a1, sp, 20
	mv	a0, s0
	call	vprintf
	lw	a1, 0(sp)
	mv	a0, s0
	call	vprintf
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.Lfunc_end0:
	.size	shown, .Lfunc_end0-shown
                                        # -- End function
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -416
	sw	ra, 412(sp)                     # 4-byte Folded Spill
	sw	s0, 408(sp)                     # 4-byte Folded Spill
	sw	s1, 404(sp)                     # 4-byte Folded Spill
	sw	s2, 400(sp)                     # 4-byte Folded Spill
	sw	s3, 396(sp)                     # 4-byte Folded Spill
	sw	s4, 392(sp)                     # 4-byte Folded Spill
	sw	zero, 188(sp)
	lui	a0, %hi(.L.str)
	addi	a0, a0, %lo(.L.str)
	lui	a1, %hi(.L.str.1)
	addi	a1, a1, %lo(.L.str.1)
	lui	a2, %hi(.L.str.2)
	addi	a2, a2, %lo(.L.str.2)
	call	printf
	lui	a0, %hi(.L.str.3)
	addi	a0, a0, %lo(.L.str.3)
	li	s3, 1
	li	a1, 1
	li	a2, 2
	li	a3, 3
	li	s4, 2
	call	printf
	lui	a0, %hi(.L.str.4)
	addi	a0, a0, %lo(.L.str.4)
	li	a1, 42
	li	a2, 8
	li	s0, 8
	call	printf
	lui	a0, 262148
	sw	a0, 28(sp)
	sw	zero, 24(sp)
	sw	zero, 20(sp)
	lui	a0, %hi(.L.str.5)
	addi	a0, a0, %lo(.L.str.5)
	lui	a1, 345155
	addi	a2, a1, -751
	lui	a1, 262290
	addi	a3, a1, 507
	li	a1, 6
	addi	a4, sp, 16
	li	a5, 3
	sw	zero, 16(sp)
	call	printf
	li	a3, 16
	lui	a0, %hi(.L.str.6)
	addi	a0, a0, %lo(.L.str.6)
	lui	a1, %hi(.L.str.7)
	addi	a2, a1, %lo(.L.str.7)
	li	a1, 99
	lui	a5, 262016
	li	a7, 256
	sw	a3, 0(sp)
	li	a4, 0
	li	a6, 0
	call	printf
	li	a0, 9
	sw	a0, 8(sp)
	sw	s0, 4(sp)
	li	a1, 7
	lui	a0, %hi(.L.str.8)
	addi	a0, a0, %lo(.L.str.8)
	li	a2, 1
	li	a3, 2
	li	a4, 3
	li	a5, 4
	li	a6, 5
	li	a7, 6
	sw	a1, 0(sp)
	li	a1, 0
	call	printf
	lui	a0, %hi(.L.str.9)
	addi	a0, a0, %lo(.L.str.9)
	lui	a1, 633803
	addi	a4, a1, -184
	lui	a1, 255917
	addi	a5, a1, 2034
	lui	a3, 262716
	li	a6, 255
	li	a2, 0
	call	printf
	lui	a0, %hi(.L.str.10)
	addi	a0, a0, %lo(.L.str.10)
	lui	a1, %hi(.L.str.11)
	addi	a2, a1, %lo(.L.str.11)
	li	a1, 7
	lui	a5, 261632
	li	a4, 0
	call	shown
	sw	zero, 184(sp)
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	addi	a1, sp, 184
	li	a2, 5
	call	printf
	lui	a0, %hi(.L.str.14)
	addi	a2, a0, %lo(.L.str.14)
	lui	a0, %hi(.L.str.15)
	addi	a3, a0, %lo(.L.str.15)
	lui	a0, %hi(.L.str.16)
	addi	a4, a0, %lo(.L.str.16)
	addi	a0, sp, 192
	li	a1, 8
	call	snprintf
	lw	a2, 184(sp)
	mv	a1, a0
	lui	a0, %hi(.L.str.13)
	addi	s2, a0, %lo(.L.str.13)
	mv	a0, s2
	call	printf
	addi	a0, sp, 192
	call	puts
	lui	a0, %hi(.L.str.17)
	addi	a1, a0, %lo(.L.str.17)
	lui	a0, %hi(.L.str.18)
	addi	s1, a0, %lo(.L.str.18)
	lui	a0, %hi(.L.str.19)
	addi	s0, a0, %lo(.L.str.19)
	addi	a0, sp, 188
	mv	a2, s1
	mv	a3, s0
	call	asprintf
	lw	a0, 188(sp)
	call	puts
	lui	a0, %hi(.L.str.21)
	addi	a2, a0, %lo(.L.str.21)
	lui	a0, %hi(.L.str.22)
	addi	a4, a0, %lo(.L.str.22)
	addi	a0, sp, 64
	li	a1, 30
	li	a3, 12
	call	swprintf
	mv	a1, a0
	lui	a0, %hi(.L.str.20)
	addi	a0, a0, %lo(.L.str.20)
	call	printf
	lui	a0, %hi(.L.str.23)
	addi	a0, a0, %lo(.L.str.23)
	addi	a1, sp, 64
	call	printf
	call	__errno_location
	sw	s4, 0(a0)
	lui	a0, %hi(.L.str.24)
	addi	a0, a0, %lo(.L.str.24)
	call	printf
	call	__errno_location
	li	a1, 13
	sw	a1, 0(a0)
	lui	a0, %hi(.L.str.25)
	addi	a0, a0, %lo(.L.str.25)
	li	a1, 9
	call	printf
	lui	a0, %hi(.L.str.26)
	addi	a0, a0, %lo(.L.str.26)
	mv	a1, s0
	mv	a2, s1
	call	printf
	sw	s3, 60(sp)
	sw	s3, 56(sp)
	sw	s3, 52(sp)
	sw	zero, 48(sp)
	sw	zero, 44(sp)
	lui	a0, %hi(.L.str.28)
	addi	a0, a0, %lo(.L.str.28)
	lui	a1, %hi(.L.str.29)
	addi	a1, a1, %lo(.L.str.29)
	addi	a2, sp, 60
	addi	a3, sp, 56
	addi	a4, sp, 52
	addi	a5, sp, 44
	call	sscanf
	mv	a1, a0
	lui	a0, %hi(.L.str.27)
	addi	s1, a0, %lo(.L.str.27)
	mv	a0, s1
	call	printf
	lw	a1, 60(sp)
	lw	a2, 56(sp)
	lw	a3, 52(sp)
	lw	a4, 44(sp)
	lui	a0, %hi(.L.str.30)
	addi	a0, a0, %lo(.L.str.30)
	call	printf
	lw	a0, 60(sp)
	call	free
	lw	a0, 56(sp)
	call	free
	lw	a0, 52(sp)
	call	free
	lui	a0, %hi(.L.str.31)
	addi	a0, a0, %lo(.L.str.31)
	lui	a1, %hi(.L.str.32)
	addi	a1, a1, %lo(.L.str.32)
	addi	a2, sp, 60
	addi	a3, sp, 56
	call	sscanf
	mv	a1, a0
	mv	a0, s1
	call	printf
	lw	a0, 60(sp)
	lbu	a1, 0(a0)
	lbu	a2, 1(a0)
	lbu	a3, 2(a0)
	lw	a4, 56(sp)
	lui	a0, %hi(.L.str.33)
	addi	a0, a0, %lo(.L.str.33)
	call	printf
	lui	a0, %hi(.L.str.34)
	addi	a0, a0, %lo(.L.str.34)
	lui	a1, %hi(.L.str.35)
	addi	a1, a1, %lo(.L.str.35)
	addi	a2, sp, 48
	addi	a3, sp, 52
	call	sscanf
	mv	a1, a0
	mv	a0, s1
	call	printf
	lw	a0, 48(sp)
	call	wcslen
	lw	a2, 52(sp)
	mv	a1, a0
	seqz	a2, a2
	mv	a0, s2
	call	printf
	li	a0, 1001
	call	malloc
	mv	s0, a0
	li	a0, 0
	lui	a1, 322640
	li	a2, 26
	li	a3, 1000
.LBB1_1:                                # =>This Inner Loop Header: Depth=1
	slli	a4, a0, 16
	mulhu	a4, a4, a1
	srli	a4, a4, 19
	mul	a4, a4, a2
	sub	a4, a0, a4
	addi	a4, a4, 97
	add	a5, s0, a0
	addi	a0, a0, 1
	sb	a4, 0(a5)
	bne	a0, a3, .LBB1_1
# %bb.2:
	sb	zero, 1000(s0)
	lui	a0, %hi(.L.str.36)
	addi	a1, a0, %lo(.L.str.36)
	addi	a2, sp, 60
	mv	a0, s0
	call	sscanf
	mv	a1, a0
	lui	a0, %hi(.L.str.27)
	addi	a0, a0, %lo(.L.str.27)
	call	printf
	lw	a0, 60(sp)
	addi	a2, s0, 1001
	li	a1, 1
.LBB1_3:                                # =>This Inner Loop Header: Depth=1
	lbu	a3, 0(a0)
	lbu	a4, 0(s0)
	xor	a3, a3, a4
	snez	a3, a3
	addi	a3, a3, -1
	and	a1, a1, a3
	addi	s0, s0, 1
	addi	a0, a0, 1
	bne	s0, a2, .LBB1_3
# %bb.4:
	lui	a0, %hi(.L.str.20)
	addi	a0, a0, %lo(.L.str.20)
	call	printf
	sw	zero, 40(sp)
	sw	zero, 36(sp)
	lui	a0, %hi(.L.str.37)
	addi	a0, a0, %lo(.L.str.37)
	lui	a1, %hi(.L.str.38)
	addi	a1, a1, %lo(.L.str.38)
	addi	a2, sp, 40
	addi	a3, sp, 36
	call	sscanf
	mv	a1, a0
	lui	a0, %hi(.L.str.27)
	addi	a0, a0, %lo(.L.str.27)
	call	printf
	lw	a1, 40(sp)
	lw	a2, 36(sp)
	lui	a0, %hi(.L.str.13)
	addi	a0, a0, %lo(.L.str.13)
	call	printf
	li	a0, 0
	lw	ra, 412(sp)                     # 4-byte Folded Reload
	lw	s0, 408(sp)                     # 4-byte Folded Reload
	lw	s1, 404(sp)                     # 4-byte Folded Reload
	lw	s2, 400(sp)                     # 4-byte Folded Reload
	lw	s3, 396(sp)                     # 4-byte Folded Reload
	lw	s4, 392(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 416
	ret
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
                                        # -- End function
	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"%2$s, %1$s!\n"
	.size	.L.str, 13

	.type	.L.str.1,@object                # @.str.1
.L.str.1:
	.asciz	"world"
	.size	.L.str.1, 6

	.type	.L.str.2,@object                # @.str.2
.L.str.2:
	.asciz	"hello"
	.size	.L.str.2, 6

	.type	.L.str.3,@object                # @.str.3
.L.str.3:
	.asciz	"%3$d %1$d %2$d %1$d\n"
	.size	.L.str.3, 21

	.type	.L.str.4,@object                # @.str.4
.L.str.4:
	.asciz	"[%1$*2$d] [%1$-*2$d] [%1$0*2$d]\n"
	.size	.L.str.4, 33

	.type	.L.str.5,@object                # @.str.5
.L.str.5:
	.asciz	"[%2$.*1$f] [%3$*1$.*4$Lf]\n"
	.size	.L.str.5, 27

	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"%4$lld %3$g %2$s %1$c %5$p\n"
	.size	.L.str.6, 28

	.type	.L.str.7,@object                # @.str.7
.L.str.7:
	.asciz	"text"
	.size	.L.str.7, 5

	.type	.L.str.8,@object                # @.str.8
.L.str.8:
	.asciz	"%10$d%9$d%8$d%7$d%6$d%5$d%4$d%3$d%2$d%1$d\n"
	.size	.L.str.8, 43

	.type	.L.str.9,@object                # @.str.9
.L.str.9:
	.asciz	"%1$5.2f|%2$e|%3$x|%3$#o|%3$'d\n"
	.size	.L.str.9, 31

	.type	.L.str.10,@object               # @.str.10
.L.str.10:
	.asciz	"%2$s=%1$ld;%3$.1f\n"
	.size	.L.str.10, 19

	.type	.L.str.11,@object               # @.str.11
.L.str.11:
	.asciz	"seven"
	.size	.L.str.11, 6

	.type	.L.str.12,@object               # @.str.12
.L.str.12:
	.asciz	"abc%1$n%2$d\n"
	.size	.L.str.12, 13

	.type	.L.str.13,@object               # @.str.13
.L.str.13:
	.asciz	"%d %d\n"
	.size	.L.str.13, 7

	.type	.L.str.14,@object               # @.str.14
.L.str.14:
	.asciz	"%2$s%1$s"
	.size	.L.str.14, 9

	.type	.L.str.15,@object               # @.str.15
.L.str.15:
	.asciz	"tail"
	.size	.L.str.15, 5

	.type	.L.str.16,@object               # @.str.16
.L.str.16:
	.asciz	"front"
	.size	.L.str.16, 6

	.type	.L.str.17,@object               # @.str.17
.L.str.17:
	.asciz	"%2$s-%1$s"
	.size	.L.str.17, 10

	.type	.L.str.18,@object               # @.str.18
.L.str.18:
	.asciz	"b"
	.size	.L.str.18, 2

	.type	.L.str.19,@object               # @.str.19
.L.str.19:
	.asciz	"a"
	.size	.L.str.19, 2

	.type	.L.str.20,@object               # @.str.20
.L.str.20:
	.asciz	"%d\n"
	.size	.L.str.20, 4

	.type	.L.str.21,@object               # @.str.21
	.section	.rodata.str4.4,"aMS",@progbits,4
	.p2align	2, 0x0
.L.str.21:
	.word	37                              # 0x25
	.word	50                              # 0x32
	.word	36                              # 0x24
	.word	108                             # 0x6c
	.word	115                             # 0x73
	.word	124                             # 0x7c
	.word	37                              # 0x25
	.word	49                              # 0x31
	.word	36                              # 0x24
	.word	100                             # 0x64
	.word	0                               # 0x0
	.size	.L.str.21, 44

	.type	.L.str.22,@object               # @.str.22
	.p2align	2, 0x0
.L.str.22:
	.word	119                             # 0x77
	.word	105                             # 0x69
	.word	100                             # 0x64
	.word	101                             # 0x65
	.word	0                               # 0x0
	.size	.L.str.22, 20

	.type	.L.str.23,@object               # @.str.23
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.23:
	.asciz	"%ls\n"
	.size	.L.str.23, 5

	.type	.L.str.24,@object               # @.str.24
.L.str.24:
	.asciz	"%m\n"
	.size	.L.str.24, 4

	.type	.L.str.25,@object               # @.str.25
.L.str.25:
	.asciz	"[%25m] [%-20m] [%.4m] %d\n"
	.size	.L.str.25, 26

	.type	.L.str.26,@object               # @.str.26
.L.str.26:
	.asciz	"%s: %m: %s\n"
	.size	.L.str.26, 12

	.type	.L.str.27,@object               # @.str.27
.L.str.27:
	.asciz	"%d "
	.size	.L.str.27, 4

	.type	.L.str.28,@object               # @.str.28
.L.str.28:
	.asciz	"  first second:third 42"
	.size	.L.str.28, 24

	.type	.L.str.29,@object               # @.str.29
.L.str.29:
	.asciz	"%ms %m[^:]:%ms %d"
	.size	.L.str.29, 18

	.type	.L.str.30,@object               # @.str.30
.L.str.30:
	.asciz	"%s|%s|%s|%d\n"
	.size	.L.str.30, 13

	.type	.L.str.31,@object               # @.str.31
.L.str.31:
	.asciz	"abcdef"
	.size	.L.str.31, 7

	.type	.L.str.32,@object               # @.str.32
.L.str.32:
	.asciz	"%3mc%ms"
	.size	.L.str.32, 8

	.type	.L.str.33,@object               # @.str.33
.L.str.33:
	.asciz	"%c%c%c|%s\n"
	.size	.L.str.33, 11

	.type	.L.str.34,@object               # @.str.34
.L.str.34:
	.asciz	"wide text"
	.size	.L.str.34, 10

	.type	.L.str.35,@object               # @.str.35
.L.str.35:
	.asciz	"%mls%*[ ]%m[a-s]"
	.size	.L.str.35, 17

	.type	.L.str.36,@object               # @.str.36
.L.str.36:
	.asciz	"%ms"
	.size	.L.str.36, 4

	.type	.L.str.37,@object               # @.str.37
.L.str.37:
	.asciz	"10 20"
	.size	.L.str.37, 6

	.type	.L.str.38,@object               # @.str.38
.L.str.38:
	.asciz	"%2$d %1$d"
	.size	.L.str.38, 10

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
