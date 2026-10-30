	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"files.c"
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -144
	sw	ra, 140(sp)                     # 4-byte Folded Spill
	sw	s0, 136(sp)                     # 4-byte Folded Spill
	sw	s1, 132(sp)                     # 4-byte Folded Spill
	sw	s2, 128(sp)                     # 4-byte Folded Spill
	sw	s3, 124(sp)                     # 4-byte Folded Spill
	sw	s4, 120(sp)                     # 4-byte Folded Spill
	sw	s5, 116(sp)                     # 4-byte Folded Spill
	sw	s6, 112(sp)                     # 4-byte Folded Spill
	sw	s7, 108(sp)                     # 4-byte Folded Spill
	li	a0, 0
	call	fflush
	lui	a0, %hi(main.hello)
	addi	s0, a0, %lo(main.hello)
	li	a0, 64
	li	a1, 1
	li	a3, 13
	mv	a2, s0
	call	syscall
	mv	a1, a0
	lui	a0, %hi(.L.str)
	addi	s5, a0, %lo(.L.str)
	mv	a0, s5
	call	printf
	li	a0, 64
	li	a1, 99
	li	a3, 1
	mv	a2, s0
	call	syscall
	mv	a1, a0
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	call	printf
	sw	zero, 16(sp)
	sw	zero, 12(sp)
	sw	zero, 96(sp)
	sw	zero, 84(sp)
	lui	a0, %hi(.L.str.24)
	addi	a0, a0, %lo(.L.str.24)
	addi	a1, sp, 104
	addi	a2, sp, 100
	addi	a3, sp, 88
	call	scanf
	mv	a1, a0
	mv	a0, s5
	call	printf
	lw	a1, 104(sp)
	lw	a2, 100(sp)
	fld	fa5, 88(sp)
	fsd	fa5, 0(sp)
	lw	a4, 0(sp)
	lw	a5, 4(sp)
	lui	a0, %hi(.L.str.25)
	addi	a0, a0, %lo(.L.str.25)
	call	printf
	lui	a0, %hi(.L.str.26)
	addi	a0, a0, %lo(.L.str.26)
	addi	a1, sp, 20
	call	scanf
	mv	a1, a0
	mv	a0, s5
	call	printf
	lui	a0, %hi(.L.str.27)
	addi	a0, a0, %lo(.L.str.27)
	addi	a1, sp, 20
	call	printf
	call	getchar
	mv	a1, a0
	lui	a0, %hi(.L.str.28)
	addi	a0, a0, %lo(.L.str.28)
	call	printf
	lui	s0, %hi(stdin)
	lw	a1, %lo(stdin)(s0)
	li	a0, 33
	call	ungetc
	mv	a1, a0
	lui	a0, %hi(.L.str.21)
	addi	a0, a0, %lo(.L.str.21)
	call	printf
	call	getchar
	mv	a1, a0
	lui	a0, %hi(.L.str.29)
	addi	a0, a0, %lo(.L.str.29)
	call	printf
	lw	a2, %lo(stdin)(s0)
	addi	a0, sp, 96
	addi	a1, sp, 84
	call	getline
	lw	a2, 96(sp)
	mv	a1, a0
	lui	a0, %hi(.L.str.30)
	addi	a0, a0, %lo(.L.str.30)
	call	printf
	lw	a2, %lo(stdin)(s0)
	addi	a0, sp, 96
	addi	a1, sp, 84
	call	getline
	lw	a2, 96(sp)
	mv	a1, a0
	add	a2, a2, a0
	lbu	a0, -1(a2)
	addi	a0, a0, -121
	seqz	a2, a0
	lui	a0, %hi(.L.str.8)
	addi	s6, a0, %lo(.L.str.8)
	mv	a0, s6
	call	printf
	call	getchar
	li	s1, -1
	beq	a0, s1, .LBB0_2
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	call	putchar
	call	getchar
	bne	a0, s1, .LBB0_1
.LBB0_2:
	lw	a0, %lo(stdin)(s0)
	call	feof
	snez	s0, a0
	addi	a1, sp, 104
	mv	a0, s5
	call	scanf
	mv	a2, a0
	lui	a0, %hi(.L.str.22)
	addi	s2, a0, %lo(.L.str.22)
	mv	a0, s2
	mv	a1, s0
	call	printf
	lw	a0, 96(sp)
	call	free
	lui	a0, %hi(.L.str.2)
	addi	s7, a0, %lo(.L.str.2)
	mv	a0, s7
	call	remove
	lui	a0, %hi(.L.str.3)
	addi	s3, a0, %lo(.L.str.3)
	mv	a0, s7
	mv	a1, s3
	call	fopen
	seqz	s1, a0
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.4)
	addi	a0, a0, %lo(.L.str.4)
	mv	a1, s1
	call	printf
	lui	a0, %hi(.L.str.5)
	addi	a1, a0, %lo(.L.str.5)
	mv	a0, s7
	call	fopen
	mv	s1, a0
	lui	a0, %hi(.L.str.7)
	addi	a1, a0, %lo(.L.str.7)
	li	a2, 42
	li	a3, 255
	mv	a0, s1
	call	fprintf
	mv	a1, a0
	lui	a0, %hi(.L.str.6)
	addi	s4, a0, %lo(.L.str.6)
	mv	a0, s4
	call	printf
	mv	a0, s1
	call	fflush
	mv	a0, s1
	call	ftell
	mv	s0, a0
	mv	a0, s1
	call	fgetc
	mv	a2, a0
	mv	a0, s6
	mv	a1, s0
	call	printf
	mv	a0, s1
	call	rewind
	addi	a0, sp, 20
	li	a1, 64
	mv	a2, s1
	call	fgets
	mv	a1, a0
	lui	a0, %hi(.L.str.9)
	addi	a0, a0, %lo(.L.str.9)
	call	printf
	lui	a0, %hi(.L.str.10)
	addi	a1, a0, %lo(.L.str.10)
	addi	a2, sp, 16
	addi	a3, sp, 12
	mv	a0, s1
	call	fscanf
	mv	a1, a0
	mv	a0, s5
	call	printf
	lw	s0, 16(sp)
	lw	s6, 12(sp)
	mv	a0, s1
	call	ftell
	mv	a3, a0
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
	mv	a1, s0
	mv	a2, s6
	call	printf
	li	a1, -4
	li	a2, 2
	mv	a0, s1
	call	fseek
	addi	a0, sp, 20
	li	a2, 64
	li	a1, 0
	call	memset
	addi	a0, sp, 20
	li	a1, 1
	li	a2, 10
	mv	a3, s1
	call	fread
	mv	a1, a0
	mv	a0, s5
	call	printf
	mv	a0, s1
	call	feof
	snez	s0, a0
	mv	a0, s1
	call	ferror
	snez	a3, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	addi	a1, sp, 20
	mv	a2, s0
	call	printf
	li	a1, 6
	mv	a0, s1
	li	a2, 0
	call	fseek
	lui	a0, %hi(.L.str.13)
	addi	a0, a0, %lo(.L.str.13)
	li	a1, 1
	li	a2, 4
	mv	a3, s1
	call	fwrite
	mv	a0, s1
	call	fclose
	lui	a0, %hi(.L.str.14)
	addi	a1, a0, %lo(.L.str.14)
	mv	a0, s7
	call	fopen
	mv	s0, a0
	lui	a0, %hi(.L.str.15)
	addi	a0, a0, %lo(.L.str.15)
	li	a1, 2
	li	a2, 1
	mv	a3, s0
	call	fwrite
	mv	a0, s0
	call	fflush
	mv	a0, s0
	call	ftell
	mv	a1, a0
	lui	a0, %hi(.L.str.16)
	addi	a0, a0, %lo(.L.str.16)
	call	printf
	mv	a0, s0
	call	fclose
	lui	a0, %hi(.L.str.17)
	addi	s5, a0, %lo(.L.str.17)
	mv	a0, s7
	mv	a1, s5
	call	rename
	mv	a0, s7
	mv	a1, s3
	call	fopen
	seqz	a1, a0
	mv	a0, s4
	call	printf
	mv	a0, s5
	mv	a1, s3
	call	fopen
	mv	s0, a0
	addi	a0, sp, 20
	li	a1, 8
	mv	a2, s0
	call	fgets
	beqz	a0, .LBB0_5
# %bb.3:
	lui	a0, %hi(.L.str.18)
	addi	s1, a0, %lo(.L.str.18)
.LBB0_4:                                # =>This Inner Loop Header: Depth=1
	addi	a1, sp, 20
	mv	a0, s1
	call	printf
	addi	a0, sp, 20
	li	a1, 8
	mv	a2, s0
	call	fgets
	bnez	a0, .LBB0_4
.LBB0_5:
	lui	a0, %hi(.L.str.20)
	addi	a0, a0, %lo(.L.str.20)
	li	a1, 1
	li	a2, 1
	mv	a3, s0
	call	fwrite
	mv	a1, a0
	lui	a0, %hi(.L.str.19)
	addi	a0, a0, %lo(.L.str.19)
	call	printf
	mv	a0, s0
	call	ferror
	snez	a1, a0
	lui	a0, %hi(.L.str.21)
	addi	a0, a0, %lo(.L.str.21)
	call	printf
	mv	a0, s0
	call	clearerr
	mv	a0, s0
	call	ferror
	snez	a1, a0
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	call	printf
	mv	a0, s0
	call	fclose
	mv	a0, s5
	call	remove
	mv	s0, a0
	sw	a0, 16(sp)
	mv	a0, s5
	call	remove
	mv	a2, a0
	mv	a0, s2
	mv	a1, s0
	call	printf
	li	a0, 22
	call	strerror
	mv	s0, a0
	li	a0, 0
	call	strerror
	mv	s1, a0
	li	a0, 1234
	call	strerror
	mv	a3, a0
	lui	a0, %hi(.L.str.23)
	addi	a0, a0, %lo(.L.str.23)
	mv	a1, s0
	mv	a2, s1
	call	printf
	li	a0, 0
	lw	ra, 140(sp)                     # 4-byte Folded Reload
	lw	s0, 136(sp)                     # 4-byte Folded Reload
	lw	s1, 132(sp)                     # 4-byte Folded Reload
	lw	s2, 128(sp)                     # 4-byte Folded Reload
	lw	s3, 124(sp)                     # 4-byte Folded Reload
	lw	s4, 120(sp)                     # 4-byte Folded Reload
	lw	s5, 116(sp)                     # 4-byte Folded Reload
	lw	s6, 112(sp)                     # 4-byte Folded Reload
	lw	s7, 108(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 144
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        # -- End function
	.type	main.hello,@object              # @main.hello
	.section	.rodata,"a",@progbits
main.hello:
	.asciz	"from syscall\n"
	.size	main.hello, 14

	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"%d"
	.size	.L.str, 3

	.type	.L.str.1,@object                # @.str.1
.L.str.1:
	.asciz	" %d\n"
	.size	.L.str.1, 5

	.type	.L.str.2,@object                # @.str.2
.L.str.2:
	.asciz	"lasm-test.txt"
	.size	.L.str.2, 14

	.type	.L.str.3,@object                # @.str.3
.L.str.3:
	.asciz	"r"
	.size	.L.str.3, 2

	.type	.L.str.4,@object                # @.str.4
.L.str.4:
	.asciz	"%d %s\n"
	.size	.L.str.4, 7

	.type	.L.str.5,@object                # @.str.5
.L.str.5:
	.asciz	"w+"
	.size	.L.str.5, 3

	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"%d\n"
	.size	.L.str.6, 4

	.type	.L.str.7,@object                # @.str.7
.L.str.7:
	.asciz	"first line\nsecond %d %x\nlast"
	.size	.L.str.7, 29

	.type	.L.str.8,@object                # @.str.8
.L.str.8:
	.asciz	"%ld %d\n"
	.size	.L.str.8, 8

	.type	.L.str.9,@object                # @.str.9
.L.str.9:
	.asciz	"%s"
	.size	.L.str.9, 3

	.type	.L.str.10,@object               # @.str.10
.L.str.10:
	.asciz	"second %d %x"
	.size	.L.str.10, 13

	.type	.L.str.11,@object               # @.str.11
.L.str.11:
	.asciz	" %d %d %ld\n"
	.size	.L.str.11, 12

	.type	.L.str.12,@object               # @.str.12
.L.str.12:
	.asciz	" %s %d %d\n"
	.size	.L.str.12, 11

	.type	.L.str.13,@object               # @.str.13
.L.str.13:
	.asciz	"LINE"
	.size	.L.str.13, 5

	.type	.L.str.14,@object               # @.str.14
.L.str.14:
	.asciz	"a"
	.size	.L.str.14, 2

	.type	.L.str.15,@object               # @.str.15
.L.str.15:
	.asciz	"!\n"
	.size	.L.str.15, 3

	.type	.L.str.16,@object               # @.str.16
.L.str.16:
	.asciz	"%ld\n"
	.size	.L.str.16, 5

	.type	.L.str.17,@object               # @.str.17
.L.str.17:
	.asciz	"lasm-test-2.txt"
	.size	.L.str.17, 16

	.type	.L.str.18,@object               # @.str.18
.L.str.18:
	.asciz	"[%s]"
	.size	.L.str.18, 5

	.type	.L.str.19,@object               # @.str.19
.L.str.19:
	.asciz	"\n%d"
	.size	.L.str.19, 4

	.type	.L.str.20,@object               # @.str.20
.L.str.20:
	.asciz	"x"
	.size	.L.str.20, 2

	.type	.L.str.21,@object               # @.str.21
.L.str.21:
	.asciz	" %d"
	.size	.L.str.21, 4

	.type	.L.str.22,@object               # @.str.22
.L.str.22:
	.asciz	"%d %d\n"
	.size	.L.str.22, 7

	.type	.L.str.23,@object               # @.str.23
.L.str.23:
	.asciz	"%s, %s, %s\n"
	.size	.L.str.23, 12

	.type	.L.str.24,@object               # @.str.24
.L.str.24:
	.asciz	"%d + %d = %lf"
	.size	.L.str.24, 14

	.type	.L.str.25,@object               # @.str.25
.L.str.25:
	.asciz	" %d %d %g\n"
	.size	.L.str.25, 11

	.type	.L.str.26,@object               # @.str.26
.L.str.26:
	.asciz	"%5s"
	.size	.L.str.26, 4

	.type	.L.str.27,@object               # @.str.27
.L.str.27:
	.asciz	" %s"
	.size	.L.str.27, 4

	.type	.L.str.28,@object               # @.str.28
.L.str.28:
	.asciz	" %c"
	.size	.L.str.28, 4

	.type	.L.str.29,@object               # @.str.29
.L.str.29:
	.asciz	" %c\n"
	.size	.L.str.29, 5

	.type	.L.str.30,@object               # @.str.30
.L.str.30:
	.asciz	"%ld %s"
	.size	.L.str.30, 7

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym main.hello
