	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"wide.c"
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -720
	sw	ra, 716(sp)                     # 4-byte Folded Spill
	sw	s0, 712(sp)                     # 4-byte Folded Spill
	sw	s1, 708(sp)                     # 4-byte Folded Spill
	sw	s2, 704(sp)                     # 4-byte Folded Spill
	sw	s3, 700(sp)                     # 4-byte Folded Spill
	sw	s4, 696(sp)                     # 4-byte Folded Spill
	sw	s5, 692(sp)                     # 4-byte Folded Spill
	sw	s6, 688(sp)                     # 4-byte Folded Spill
	lui	a0, %hi(.L.str.1)
	addi	a1, a0, %lo(.L.str.1)
	li	a0, 6
	call	setlocale
	call	puts
	lui	a0, %hi(.L.str.2)
	addi	a1, a0, %lo(.L.str.2)
	addi	a0, sp, 432
	li	a2, 64
	call	mbstowcs
	lw	a2, 436(sp)
	lw	a3, 456(sp)
	lw	a4, 464(sp)
	mv	a1, a0
	lui	a0, %hi(.L.str.3)
	addi	a0, a0, %lo(.L.str.3)
	call	printf
	addi	a0, sp, 44
	addi	a1, sp, 432
	li	a2, 128
	call	wcstombs
	mv	s0, a0
	sw	a0, 40(sp)
	addi	a0, sp, 432
	call	wcslen
	mv	a3, a0
	lui	a0, %hi(.L.str.4)
	addi	a0, a0, %lo(.L.str.4)
	addi	a2, sp, 44
	mv	a1, s0
	call	printf
	lui	a0, %hi(.L.str.6)
	addi	a1, a0, %lo(.L.str.6)
	addi	a0, sp, 176
	li	a2, 2
	call	mbtowc
	mv	s2, a0
	lui	a0, %hi(.L.str.7)
	addi	a1, a0, %lo(.L.str.7)
	addi	a0, sp, 176
	li	a2, 3
	call	mbtowc
	mv	s1, a0
	lui	a0, %hi(.L.str.8)
	addi	a1, a0, %lo(.L.str.8)
	addi	a0, sp, 176
	li	a2, 4
	call	mbtowc
	mv	s0, a0
	lui	a0, %hi(.L.str.9)
	addi	a1, a0, %lo(.L.str.9)
	addi	a0, sp, 176
	li	a2, 2
	call	mbtowc
	mv	a4, a0
	lui	a0, %hi(.L.str.5)
	addi	a0, a0, %lo(.L.str.5)
	mv	a1, s2
	mv	a2, s1
	mv	a3, s0
	call	printf
	sw	zero, 36(sp)
	sw	zero, 32(sp)
	lui	a0, %hi(.L.str.10)
	addi	a1, a0, %lo(.L.str.10)
	addi	a0, sp, 176
	li	a2, 1
	addi	a3, sp, 32
	call	mbrtowc
	mv	a1, a0
	lui	a0, %hi(.L.str.11)
	addi	s5, a0, %lo(.L.str.11)
	mv	a0, s5
	call	printf
	lui	a0, %hi(.L.str.12)
	addi	a1, a0, %lo(.L.str.12)
	addi	a0, sp, 176
	li	a2, 2
	addi	a3, sp, 32
	call	mbrtowc
	lw	a2, 176(sp)
	mv	a1, a0
	lui	a0, %hi(.L.str.13)
	addi	a0, a0, %lo(.L.str.13)
	call	printf
	lui	a1, 14
	addi	a1, a1, -1
	addi	a0, sp, 44
	call	wctomb
	mv	s0, a0
	addi	a0, sp, 44
	li	a1, 2047
	call	wctomb
	mv	a2, a0
	lui	a0, %hi(.L.str.14)
	addi	a0, a0, %lo(.L.str.14)
	mv	a1, s0
	call	printf
	lui	a0, %hi(.L.str.15)
	addi	a1, a0, %lo(.L.str.15)
	addi	a0, sp, 176
	call	wcscpy
	lui	a0, %hi(.L.str.16)
	addi	a1, a0, %lo(.L.str.16)
	addi	a0, sp, 176
	call	wcscat
	lui	a0, %hi(.L.str.17)
	addi	s1, a0, %lo(.L.str.17)
	addi	a0, sp, 176
	addi	a2, sp, 172
	mv	a1, s1
	call	wcstok
	beqz	a0, .LBB0_3
# %bb.1:
	mv	a1, a0
	lui	a0, %hi(.L.str.18)
	addi	s0, a0, %lo(.L.str.18)
.LBB0_2:                                # =>This Inner Loop Header: Depth=1
	mv	a0, s0
	call	printf
	addi	a2, sp, 172
	li	a0, 0
	mv	a1, s1
	call	wcstok
	mv	a1, a0
	bnez	a0, .LBB0_2
.LBB0_3:
	lui	a0, %hi(.L.str.20)
	addi	a0, a0, %lo(.L.str.20)
	li	a1, 120
	call	wcschr
	seqz	s0, a0
	lui	a0, %hi(.L.str.21)
	addi	a0, a0, %lo(.L.str.21)
	li	a1, 97
	call	wcsrchr
	mv	s1, a0
	lui	a0, %hi(.L.str.22)
	addi	a0, a0, %lo(.L.str.22)
	lui	a1, %hi(.L.str.23)
	addi	a1, a1, %lo(.L.str.23)
	call	wcsstr
	mv	a4, a0
	lui	a0, %hi(.L.str.19)
	addi	a0, a0, %lo(.L.str.19)
	li	a1, 1
	mv	a2, s0
	mv	a3, s1
	call	printf
	lui	a0, %hi(.L.str.24)
	addi	a0, a0, %lo(.L.str.24)
	addi	a1, sp, 172
	li	a2, 0
	call	wcstol
	lw	s0, 172(sp)
	mv	s1, a0
	sw	a0, 40(sp)
	lui	a0, %hi(.L.str.26)
	addi	a0, a0, %lo(.L.str.26)
	li	a1, 0
	call	wcstod
	fsd	fa0, 16(sp)
	lw	a4, 16(sp)
	lw	a5, 20(sp)
	lui	a0, %hi(.L.str.25)
	addi	a0, a0, %lo(.L.str.25)
	mv	a1, s1
	mv	a2, s0
	call	printf
	li	a0, 113
	call	towupper
	mv	s0, a0
	li	a0, 49
	call	iswalpha
	snez	a2, a0
	lui	a0, %hi(.L.str.27)
	addi	a0, a0, %lo(.L.str.27)
	mv	a1, s0
	call	printf
	lui	a0, %hi(.L.str.28)
	addi	a0, a0, %lo(.L.str.28)
	lui	a1, %hi(.L.str.29)
	addi	a1, a1, %lo(.L.str.29)
	lui	a2, %hi(.L.str.30)
	addi	a3, a2, %lo(.L.str.30)
	lui	a2, %hi(.L.str.31)
	addi	a4, a2, %lo(.L.str.31)
	li	a2, 233
	addi	a5, sp, 432
	call	printf
	mv	a1, a0
	mv	a0, s5
	call	printf
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.37)
	addi	s3, a0, %lo(.L.str.37)
	lui	a0, %hi(.L.str.33)
	addi	a2, a0, %lo(.L.str.33)
	lui	a0, %hi(.L.str.34)
	addi	s4, a0, %lo(.L.str.34)
	lui	a0, %hi(.L.str.35)
	addi	a5, a0, %lo(.L.str.35)
	lui	a0, %hi(.L.str.36)
	addi	a6, a0, %lo(.L.str.36)
	addi	a0, sp, 176
	li	a1, 64
	li	a4, 233
	li	a7, -42
	sw	s3, 0(sp)
	mv	a3, s4
	call	swprintf
	mv	a1, a0
	mv	a0, s5
	call	printf
	addi	a0, sp, 176
	call	wcslen
	mv	a1, a0
	lui	a0, %hi(.L.str.38)
	addi	a0, a0, %lo(.L.str.38)
	addi	a2, sp, 176
	call	printf
	lui	a0, %hi(.L.str.40)
	addi	a2, a0, %lo(.L.str.40)
	lui	a0, 3
	addi	a3, a0, 57
	addi	a0, sp, 176
	li	a1, 4
	call	swprintf
	mv	a1, a0
	lui	a0, %hi(.L.str.39)
	addi	s2, a0, %lo(.L.str.39)
	mv	a0, s2
	call	printf
	sw	zero, 28(sp)
	sw	zero, 24(sp)
	lui	a0, %hi(.L.str.41)
	addi	a0, a0, %lo(.L.str.41)
	lui	a1, %hi(.L.str.42)
	addi	a1, a1, %lo(.L.str.42)
	addi	a2, sp, 28
	addi	a3, sp, 176
	addi	a4, sp, 40
	addi	a5, sp, 44
	addi	a6, sp, 24
	call	swscanf
	mv	a1, a0
	mv	a0, s5
	call	printf
	lw	a1, 28(sp)
	lw	a3, 40(sp)
	lw	a5, 24(sp)
	lui	a0, %hi(.L.str.43)
	addi	a0, a0, %lo(.L.str.43)
	addi	a2, sp, 176
	addi	a4, sp, 44
	call	printf
	lui	a0, %hi(.L.str.44)
	addi	a0, a0, %lo(.L.str.44)
	lui	a1, %hi(.L.str.45)
	addi	a1, a1, %lo(.L.str.45)
	addi	a2, sp, 432
	addi	a3, sp, 176
	call	sscanf
	mv	a1, a0
	mv	a0, s5
	call	printf
	lw	s0, 432(sp)
	lw	s1, 436(sp)
	addi	a0, sp, 432
	call	wcslen
	mv	a3, a0
	lui	a0, %hi(.L.str.46)
	addi	a0, a0, %lo(.L.str.46)
	addi	a4, sp, 176
	mv	a1, s0
	mv	a2, s1
	call	printf
	lui	a0, %hi(.L.str.47)
	addi	s6, a0, %lo(.L.str.47)
	lui	a0, %hi(.L.str.48)
	addi	a1, a0, %lo(.L.str.48)
	mv	a0, s6
	call	fopen
	mv	s0, a0
	lui	a0, %hi(.L.str.49)
	addi	a1, a0, %lo(.L.str.49)
	li	a3, 7
	mv	a0, s0
	mv	a2, s3
	mv	a4, s4
	call	fwprintf
	mv	a1, a0
	mv	a0, s5
	call	printf
	lui	a0, %hi(.L.str.50)
	addi	a0, a0, %lo(.L.str.50)
	mv	a1, s0
	call	fputws
	lui	a0, 31
	addi	a0, a0, 1536
	mv	a1, s0
	call	fputwc
	mv	a0, s0
	call	fclose
	lui	a0, %hi(.L.str.51)
	addi	a1, a0, %lo(.L.str.51)
	mv	a0, s6
	call	fopen
	mv	s0, a0
	addi	a0, sp, 176
	li	a1, 64
	mv	a2, s0
	call	fgetws
	beqz	a0, .LBB0_5
# %bb.4:
	lui	a0, %hi(.L.str.52)
	addi	s1, a0, %lo(.L.str.52)
	j	.LBB0_6
.LBB0_5:
	lui	a0, %hi(.L.str.53)
	addi	s1, a0, %lo(.L.str.53)
.LBB0_6:
	addi	a0, sp, 176
	call	wcslen
	mv	a2, a0
	lui	a0, %hi(.L.str.54)
	addi	a0, a0, %lo(.L.str.54)
	addi	a3, sp, 176
	mv	a1, s1
	call	printf
	lui	a0, %hi(.L.str.55)
	addi	a1, a0, %lo(.L.str.55)
	addi	a2, sp, 432
	addi	a3, sp, 28
	mv	a0, s0
	call	fwscanf
	lw	a3, 28(sp)
	mv	a1, a0
	sw	a0, 40(sp)
	lui	a0, %hi(.L.str.56)
	addi	a0, a0, %lo(.L.str.56)
	addi	a2, sp, 432
	call	printf
	mv	a0, s0
	call	fgetwc
	mv	a1, a0
	sw	a0, 40(sp)
	lui	a0, %hi(.L.str.57)
	addi	a0, a0, %lo(.L.str.57)
	call	printf
	mv	a0, s0
	call	fgetwc
	addi	a0, a0, 1
	seqz	a1, a0
	mv	a0, s2
	call	printf
	mv	a0, s0
	call	fclose
	mv	a0, s6
	call	remove
	li	a0, 0
	lw	ra, 716(sp)                     # 4-byte Folded Reload
	lw	s0, 712(sp)                     # 4-byte Folded Reload
	lw	s1, 708(sp)                     # 4-byte Folded Reload
	lw	s2, 704(sp)                     # 4-byte Folded Reload
	lw	s3, 700(sp)                     # 4-byte Folded Reload
	lw	s4, 696(sp)                     # 4-byte Folded Reload
	lw	s5, 692(sp)                     # 4-byte Folded Reload
	lw	s6, 688(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 720
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        # -- End function
	.type	.L.str.1,@object                # @.str.1
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.1:
	.asciz	"C.UTF-8"
	.size	.L.str.1, 8

	.type	.L.str.2,@object                # @.str.2
.L.str.2:
	.asciz	"h\303\251llo \342\202\254 \360\237\230\200"
	.size	.L.str.2, 16

	.type	.L.str.3,@object                # @.str.3
.L.str.3:
	.asciz	"%d %x %x %x\n"
	.size	.L.str.3, 13

	.type	.L.str.4,@object                # @.str.4
.L.str.4:
	.asciz	"%d %s %d\n"
	.size	.L.str.4, 10

	.type	.L.str.5,@object                # @.str.5
.L.str.5:
	.asciz	"%d %d %d %d\n"
	.size	.L.str.5, 13

	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"\300\200"
	.size	.L.str.6, 3

	.type	.L.str.7,@object                # @.str.7
.L.str.7:
	.asciz	"\355\240\200"
	.size	.L.str.7, 4

	.type	.L.str.8,@object                # @.str.8
.L.str.8:
	.asciz	"\364\220\200\200"
	.size	.L.str.8, 5

	.type	.L.str.9,@object                # @.str.9
.L.str.9:
	.asciz	"\342\202"
	.size	.L.str.9, 3

	.type	.L.str.10,@object               # @.str.10
.L.str.10:
	.asciz	"\342"
	.size	.L.str.10, 2

	.type	.L.str.11,@object               # @.str.11
.L.str.11:
	.asciz	"%d"
	.size	.L.str.11, 3

	.type	.L.str.12,@object               # @.str.12
.L.str.12:
	.asciz	"\202\254"
	.size	.L.str.12, 3

	.type	.L.str.13,@object               # @.str.13
.L.str.13:
	.asciz	" %d %x\n"
	.size	.L.str.13, 8

	.type	.L.str.14,@object               # @.str.14
.L.str.14:
	.asciz	"%d %d\n"
	.size	.L.str.14, 7

	.type	.L.str.15,@object               # @.str.15
	.section	.rodata.str4.4,"aMS",@progbits,4
	.p2align	2, 0x0
.L.str.15:
	.word	111                             # 0x6f
	.word	110                             # 0x6e
	.word	101                             # 0x65
	.word	44                              # 0x2c
	.word	32                              # 0x20
	.word	116                             # 0x74
	.word	119                             # 0x77
	.word	111                             # 0x6f
	.word	0                               # 0x0
	.size	.L.str.15, 36

	.type	.L.str.16,@object               # @.str.16
	.p2align	2, 0x0
.L.str.16:
	.word	59                              # 0x3b
	.word	116                             # 0x74
	.word	104                             # 0x68
	.word	114                             # 0x72
	.word	101                             # 0x65
	.word	101                             # 0x65
	.word	0                               # 0x0
	.size	.L.str.16, 28

	.type	.L.str.17,@object               # @.str.17
	.p2align	2, 0x0
.L.str.17:
	.word	44                              # 0x2c
	.word	32                              # 0x20
	.word	59                              # 0x3b
	.word	0                               # 0x0
	.size	.L.str.17, 16

	.type	.L.str.18,@object               # @.str.18
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.18:
	.asciz	"[%ls]"
	.size	.L.str.18, 6

	.type	.L.str.19,@object               # @.str.19
.L.str.19:
	.asciz	" %d %d %ls %ls\n"
	.size	.L.str.19, 16

	.type	.L.str.20,@object               # @.str.20
	.section	.rodata.str4.4,"aMS",@progbits,4
	.p2align	2, 0x0
.L.str.20:
	.word	97                              # 0x61
	.word	98                              # 0x62
	.word	99                              # 0x63
	.word	0                               # 0x0
	.size	.L.str.20, 16

	.type	.L.str.21,@object               # @.str.21
	.p2align	2, 0x0
.L.str.21:
	.word	97                              # 0x61
	.word	98                              # 0x62
	.word	97                              # 0x61
	.word	98                              # 0x62
	.word	0                               # 0x0
	.size	.L.str.21, 20

	.type	.L.str.22,@object               # @.str.22
	.p2align	2, 0x0
.L.str.22:
	.word	110                             # 0x6e
	.word	101                             # 0x65
	.word	101                             # 0x65
	.word	100                             # 0x64
	.word	108                             # 0x6c
	.word	101                             # 0x65
	.word	32                              # 0x20
	.word	105                             # 0x69
	.word	110                             # 0x6e
	.word	32                              # 0x20
	.word	104                             # 0x68
	.word	97                              # 0x61
	.word	121                             # 0x79
	.word	0                               # 0x0
	.size	.L.str.22, 56

	.type	.L.str.23,@object               # @.str.23
	.p2align	2, 0x0
.L.str.23:
	.word	105                             # 0x69
	.word	110                             # 0x6e
	.word	0                               # 0x0
	.size	.L.str.23, 12

	.type	.L.str.24,@object               # @.str.24
	.p2align	2, 0x0
.L.str.24:
	.word	32                              # 0x20
	.word	45                              # 0x2d
	.word	48                              # 0x30
	.word	120                             # 0x78
	.word	49                              # 0x31
	.word	102                             # 0x66
	.word	122                             # 0x7a
	.word	0                               # 0x0
	.size	.L.str.24, 32

	.type	.L.str.25,@object               # @.str.25
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.25:
	.asciz	"%d %ls %g\n"
	.size	.L.str.25, 11

	.type	.L.str.26,@object               # @.str.26
	.section	.rodata.str4.4,"aMS",@progbits,4
	.p2align	2, 0x0
.L.str.26:
	.word	50                              # 0x32
	.word	46                              # 0x2e
	.word	53                              # 0x35
	.word	101                             # 0x65
	.word	51                              # 0x33
	.word	0                               # 0x0
	.size	.L.str.26, 24

	.type	.L.str.27,@object               # @.str.27
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.27:
	.asciz	"%c %d\n"
	.size	.L.str.27, 7

	.type	.L.str.28,@object               # @.str.28
.L.str.28:
	.asciz	"[%5ls|%-4lc|%.4ls|%.6ls|%S]"
	.size	.L.str.28, 28

	.type	.L.str.29,@object               # @.str.29
	.section	.rodata.str4.4,"aMS",@progbits,4
	.p2align	2, 0x0
.L.str.29:
	.word	233                             # 0xe9
	.word	0                               # 0x0
	.size	.L.str.29, 8

	.type	.L.str.30,@object               # @.str.30
	.p2align	2, 0x0
.L.str.30:
	.word	97                              # 0x61
	.word	8364                            # 0x20ac
	.word	98                              # 0x62
	.word	0                               # 0x0
	.size	.L.str.30, 16

	.type	.L.str.31,@object               # @.str.31
	.p2align	2, 0x0
.L.str.31:
	.word	97                              # 0x61
	.word	8364                            # 0x20ac
	.word	8364                            # 0x20ac
	.word	0                               # 0x0
	.size	.L.str.31, 16

	.type	.L.str.33,@object               # @.str.33
	.p2align	2, 0x0
.L.str.33:
	.word	91                              # 0x5b
	.word	37                              # 0x25
	.word	53                              # 0x35
	.word	115                             # 0x73
	.word	124                             # 0x7c
	.word	37                              # 0x25
	.word	45                              # 0x2d
	.word	52                              # 0x34
	.word	108                             # 0x6c
	.word	99                              # 0x63
	.word	124                             # 0x7c
	.word	37                              # 0x25
	.word	46                              # 0x2e
	.word	50                              # 0x32
	.word	108                             # 0x6c
	.word	115                             # 0x73
	.word	124                             # 0x7c
	.word	37                              # 0x25
	.word	46                              # 0x2e
	.word	51                              # 0x33
	.word	115                             # 0x73
	.word	124                             # 0x7c
	.word	37                              # 0x25
	.word	48                              # 0x30
	.word	53                              # 0x35
	.word	100                             # 0x64
	.word	124                             # 0x7c
	.word	37                              # 0x25
	.word	108                             # 0x6c
	.word	115                             # 0x73
	.word	93                              # 0x5d
	.word	0                               # 0x0
	.size	.L.str.33, 128

	.type	.L.str.34,@object               # @.str.34
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.34:
	.asciz	"\303\251"
	.size	.L.str.34, 3

	.type	.L.str.35,@object               # @.str.35
	.section	.rodata.str4.4,"aMS",@progbits,4
	.p2align	2, 0x0
.L.str.35:
	.word	8364                            # 0x20ac
	.word	8364                            # 0x20ac
	.word	8364                            # 0x20ac
	.word	0                               # 0x0
	.size	.L.str.35, 16

	.type	.L.str.36,@object               # @.str.36
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.36:
	.asciz	"\303\251\303\251\303\251\303\251"
	.size	.L.str.36, 9

	.type	.L.str.37,@object               # @.str.37
	.section	.rodata.str4.4,"aMS",@progbits,4
	.p2align	2, 0x0
.L.str.37:
	.word	8364                            # 0x20ac
	.word	0                               # 0x0
	.size	.L.str.37, 8

	.type	.L.str.38,@object               # @.str.38
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.38:
	.asciz	" %d %ls"
	.size	.L.str.38, 8

	.type	.L.str.39,@object               # @.str.39
.L.str.39:
	.asciz	" %d\n"
	.size	.L.str.39, 5

	.type	.L.str.40,@object               # @.str.40
	.section	.rodata.str4.4,"aMS",@progbits,4
	.p2align	2, 0x0
.L.str.40:
	.word	37                              # 0x25
	.word	100                             # 0x64
	.word	0                               # 0x0
	.size	.L.str.40, 12

	.type	.L.str.41,@object               # @.str.41
	.p2align	2, 0x0
.L.str.41:
	.word	49                              # 0x31
	.word	50                              # 0x32
	.word	32                              # 0x20
	.word	8364                            # 0x20ac
	.word	8364                            # 0x20ac
	.word	8364                            # 0x20ac
	.word	32                              # 0x20
	.word	120                             # 0x78
	.word	32                              # 0x20
	.word	48                              # 0x30
	.word	120                             # 0x78
	.word	49                              # 0x31
	.word	102                             # 0x66
	.word	0                               # 0x0
	.size	.L.str.41, 56

	.type	.L.str.42,@object               # @.str.42
	.p2align	2, 0x0
.L.str.42:
	.word	37                              # 0x25
	.word	100                             # 0x64
	.word	32                              # 0x20
	.word	37                              # 0x25
	.word	50                              # 0x32
	.word	108                             # 0x6c
	.word	115                             # 0x73
	.word	37                              # 0x25
	.word	110                             # 0x6e
	.word	37                              # 0x25
	.word	115                             # 0x73
	.word	32                              # 0x20
	.word	37                              # 0x25
	.word	42                              # 0x2a
	.word	99                              # 0x63
	.word	32                              # 0x20
	.word	37                              # 0x25
	.word	105                             # 0x69
	.word	0                               # 0x0
	.size	.L.str.42, 76

	.type	.L.str.43,@object               # @.str.43
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.43:
	.asciz	" %d %ls %d %s %d\n"
	.size	.L.str.43, 18

	.type	.L.str.44,@object               # @.str.44
.L.str.44:
	.asciz	"\303\251\303\250 abc"
	.size	.L.str.44, 9

	.type	.L.str.45,@object               # @.str.45
.L.str.45:
	.asciz	"%ls %l[a-b]"
	.size	.L.str.45, 12

	.type	.L.str.46,@object               # @.str.46
.L.str.46:
	.asciz	" %x %x %d %ls\n"
	.size	.L.str.46, 15

	.type	.L.str.47,@object               # @.str.47
.L.str.47:
	.asciz	"lasm-wide.txt"
	.size	.L.str.47, 14

	.type	.L.str.48,@object               # @.str.48
.L.str.48:
	.asciz	"w"
	.size	.L.str.48, 2

	.type	.L.str.49,@object               # @.str.49
	.section	.rodata.str4.4,"aMS",@progbits,4
	.p2align	2, 0x0
.L.str.49:
	.word	37                              # 0x25
	.word	108                             # 0x6c
	.word	115                             # 0x73
	.word	32                              # 0x20
	.word	37                              # 0x25
	.word	100                             # 0x64
	.word	32                              # 0x20
	.word	37                              # 0x25
	.word	115                             # 0x73
	.word	10                              # 0xa
	.word	0                               # 0x0
	.size	.L.str.49, 44

	.type	.L.str.50,@object               # @.str.50
	.p2align	2, 0x0
.L.str.50:
	.word	116                             # 0x74
	.word	119                             # 0x77
	.word	111                             # 0x6f
	.word	8364                            # 0x20ac
	.word	32                              # 0x20
	.word	56                              # 0x38
	.word	0                               # 0x0
	.size	.L.str.50, 28

	.type	.L.str.51,@object               # @.str.51
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.51:
	.asciz	"r"
	.size	.L.str.51, 2

	.type	.L.str.52,@object               # @.str.52
.L.str.52:
	.asciz	"read"
	.size	.L.str.52, 5

	.type	.L.str.53,@object               # @.str.53
.L.str.53:
	.asciz	"none"
	.size	.L.str.53, 5

	.type	.L.str.54,@object               # @.str.54
.L.str.54:
	.asciz	" %s %d %ls"
	.size	.L.str.54, 11

	.type	.L.str.55,@object               # @.str.55
	.section	.rodata.str4.4,"aMS",@progbits,4
	.p2align	2, 0x0
.L.str.55:
	.word	37                              # 0x25
	.word	108                             # 0x6c
	.word	115                             # 0x73
	.word	32                              # 0x20
	.word	37                              # 0x25
	.word	100                             # 0x64
	.word	0                               # 0x0
	.size	.L.str.55, 28

	.type	.L.str.56,@object               # @.str.56
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.56:
	.asciz	"%d %ls %d"
	.size	.L.str.56, 10

	.type	.L.str.57,@object               # @.str.57
.L.str.57:
	.asciz	" %x"
	.size	.L.str.57, 4

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
