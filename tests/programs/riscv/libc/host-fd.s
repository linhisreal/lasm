# exit: 6
	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"host.c"
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -448
	sw	ra, 444(sp)                     # 4-byte Folded Spill
	sw	s0, 440(sp)                     # 4-byte Folded Spill
	sw	s1, 436(sp)                     # 4-byte Folded Spill
	sw	s2, 432(sp)                     # 4-byte Folded Spill
	sw	s3, 428(sp)                     # 4-byte Folded Spill
	sw	s4, 424(sp)                     # 4-byte Folded Spill
	sw	s5, 420(sp)                     # 4-byte Folded Spill
	lui	a0, %hi(.L.str)
	addi	a0, a0, %lo(.L.str)
	lui	a1, %hi(.L.str.1)
	addi	a1, a1, %lo(.L.str.1)
	call	show
	lui	a0, %hi(.L.str.2)
	addi	a0, a0, %lo(.L.str.2)
	lui	a1, %hi(.L.str.3)
	addi	a1, a1, %lo(.L.str.3)
	call	show
	lui	a0, %hi(.L.str.4)
	addi	a0, a0, %lo(.L.str.4)
	lui	a1, %hi(.L.str.5)
	addi	a1, a1, %lo(.L.str.5)
	call	show
	lui	a0, %hi(.L.str.6)
	addi	a0, a0, %lo(.L.str.6)
	lui	a1, %hi(.L.str.7)
	addi	a1, a1, %lo(.L.str.7)
	call	show
	lui	a0, %hi(.L.str.8)
	addi	a0, a0, %lo(.L.str.8)
	lui	a1, %hi(.L.str.9)
	addi	a1, a1, %lo(.L.str.9)
	call	show
	lui	a0, %hi(.L.str.10)
	addi	a0, a0, %lo(.L.str.10)
	lui	a1, %hi(.L.str.11)
	addi	a1, a1, %lo(.L.str.11)
	call	show
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	lui	a1, %hi(.L.str.13)
	addi	a1, a1, %lo(.L.str.13)
	call	show
	lui	a0, %hi(.L.str.14)
	addi	a0, a0, %lo(.L.str.14)
	lui	a1, %hi(.L.str.15)
	addi	a1, a1, %lo(.L.str.15)
	call	show
	lui	a0, %hi(.L.str.16)
	addi	a0, a0, %lo(.L.str.16)
	lui	a1, %hi(.L.str.17)
	addi	a1, a1, %lo(.L.str.17)
	call	show
	lui	a0, %hi(.L.str.18)
	addi	a0, a0, %lo(.L.str.18)
	lui	a1, %hi(.L.str.19)
	addi	a1, a1, %lo(.L.str.19)
	call	show
	lui	a0, %hi(.L.str.20)
	addi	a0, a0, %lo(.L.str.20)
	lui	a1, %hi(.L.str.21)
	addi	a1, a1, %lo(.L.str.21)
	call	show
	lui	a0, %hi(.L.str.22)
	addi	a0, a0, %lo(.L.str.22)
	lui	a1, %hi(.L.str.23)
	addi	a1, a1, %lo(.L.str.23)
	call	show
	lui	a0, %hi(.L.str.24)
	addi	a0, a0, %lo(.L.str.24)
	lui	a1, %hi(.L.str.25)
	addi	a1, a1, %lo(.L.str.25)
	call	show
	lui	a0, %hi(.L.str.26)
	addi	s0, a0, %lo(.L.str.26)
	lui	a0, %hi(.L.str.27)
	addi	s1, a0, %lo(.L.str.27)
	mv	a0, s0
	mv	a1, s1
	call	show
	lui	a0, %hi(unset)
	li	a1, 1
	sb	a1, %lo(unset)(a0)
	lui	a0, %hi(.L.str.28)
	addi	a0, a0, %lo(.L.str.28)
	lui	a1, %hi(.L.str.29)
	addi	a1, a1, %lo(.L.str.29)
	call	show
	mv	a0, s0
	mv	a1, s1
	call	show
	lui	a0, %hi(.L.str.30)
	addi	a0, a0, %lo(.L.str.30)
	lui	a1, %hi(.L.str.31)
	addi	a1, a1, %lo(.L.str.31)
	call	show
	lui	a0, %hi(.L.str.32)
	addi	a0, a0, %lo(.L.str.32)
	lui	a1, %hi(.L.str.33)
	addi	a1, a1, %lo(.L.str.33)
	call	show
	lui	a0, %hi(.L.str.34)
	addi	a0, a0, %lo(.L.str.34)
	lui	a1, %hi(.L.str.35)
	addi	a1, a1, %lo(.L.str.35)
	call	show
	addi	a0, sp, 30
	call	uname
	mv	a1, a0
	lui	a0, %hi(.L.str.36)
	addi	a0, a0, %lo(.L.str.36)
	addi	a2, sp, 30
	call	printf
	call	getuid
	mv	s0, a0
	call	geteuid
	mv	s1, a0
	call	getgid
	mv	a3, a0
	lui	a0, %hi(.L.str.37)
	addi	a0, a0, %lo(.L.str.37)
	mv	a1, s0
	mv	a2, s1
	call	printf
	lui	a0, 4128
	addi	a0, a0, 772
	call	htonl
	mv	s0, a0
	lui	a0, 1
	addi	a0, a0, 564
	call	ntohs
	mv	a2, a0
	lui	a0, %hi(.L.str.38)
	addi	a0, a0, %lo(.L.str.38)
	mv	a1, s0
	call	printf
	lui	a0, %hi(.L.str.39)
	addi	a0, a0, %lo(.L.str.39)
	li	a1, 2
	li	s5, 2
	call	open
	call	isatty
	mv	s0, a0
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.40)
	addi	s2, a0, %lo(.L.str.40)
	mv	a0, s2
	mv	a1, s0
	call	printf
	lui	a0, %hi(.L.str.41)
	addi	s3, a0, %lo(.L.str.41)
	li	a1, 66
	li	a2, 384
	mv	a0, s3
	call	open
	mv	s0, a0
	lui	a0, %hi(.L.str.43)
	addi	a1, a0, %lo(.L.str.43)
	li	a2, 10
	mv	a0, s0
	call	write
	mv	a1, a0
	lui	a0, %hi(.L.str.42)
	addi	a0, a0, %lo(.L.str.42)
	call	printf
	sw	zero, 24(sp)
	sw	zero, 20(sp)
	sw	zero, 16(sp)
	sw	zero, 12(sp)
	sw	zero, 8(sp)
	addi	a1, sp, 8
	li	a2, 4
	li	a3, 3
	li	a4, 20
	mv	a0, s0
	call	__pread_chk
	mv	s4, a0
	mv	a0, s0
	call	fsync
	mv	s1, a0
	li	a1, 2
	mv	a0, s0
	call	flock
	mv	a3, a0
	lui	a0, %hi(.L.str.44)
	addi	a0, a0, %lo(.L.str.44)
	mv	a1, s4
	mv	a2, s1
	call	printf
	addi	a0, sp, 8
	call	puts
	mv	a0, s0
	call	close
	li	a1, 4
	mv	a0, s3
	call	truncate
	mv	a0, s3
	li	a1, 0
	call	__open_2
	mv	s1, a0
	addi	a1, sp, 8
	li	a2, 20
	li	a3, 0
	call	pread
	mv	a1, a0
	lui	a0, %hi(.L.str.45)
	addi	s4, a0, %lo(.L.str.45)
	mv	a0, s4
	call	printf
	mv	a0, s1
	call	close
	mv	a0, s3
	call	unlink
	lui	a0, %hi(.L.str.46)
	addi	a0, a0, %lo(.L.str.46)
	lui	a1, %hi(.L.str.47)
	addi	a1, a1, %lo(.L.str.47)
	call	fopen
	mv	s1, a0
	snez	s0, a0
	call	fileno
	call	isatty
	mv	a2, a0
	mv	a0, s2
	mv	a1, s0
	call	printf
	mv	a0, s1
	call	fclose
	lui	a0, %hi(program_invocation_short_name)
	lw	a0, %lo(program_invocation_short_name)(a0)
	li	a1, 0
	beqz	a0, .LBB0_2
# %bb.1:
	lui	a1, %hi(__progname)
	lw	a1, %lo(__progname)(a1)
	call	strcmp
	seqz	a1, a0
.LBB0_2:
	mv	a0, s4
	call	printf
	li	a0, 0
	call	fflush
	lui	a0, %hi(.L.str.48)
	addi	a0, a0, %lo(.L.str.48)
	li	a1, 5
	call	warnx
	call	__errno_location
	sw	s5, 0(a0)
	lui	a0, %hi(.L.str.49)
	addi	a0, a0, %lo(.L.str.49)
	call	warn
	lui	a0, %hi(.L.str.50)
	addi	a1, a0, %lo(.L.str.50)
	li	a0, 6
	call	errx
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        # -- End function
	.p2align	1                               # -- Begin function show
	.type	show,@function
show:                                   # @show
# %bb.0:
	addi	sp, sp, -64
	sw	ra, 60(sp)                      # 4-byte Folded Spill
	sw	s0, 56(sp)                      # 4-byte Folded Spill
	sw	s1, 52(sp)                      # 4-byte Folded Spill
	lui	a2, %hi(unset)
	lbu	a2, %lo(unset)(a2)
	mv	s1, a1
	addi	a2, a2, -1
	sw	a2, 8(sp)
	sw	a2, 12(sp)
	sw	a2, 16(sp)
	sw	a2, 20(sp)
	sw	a2, 24(sp)
	sw	a2, 28(sp)
	sw	a2, 32(sp)
	sw	a2, 36(sp)
	sw	a2, 40(sp)
	sw	zero, 44(sp)
	sw	zero, 48(sp)
	addi	a2, sp, 8
	call	strptime
	mv	s0, a0
	lui	a0, %hi(.L.str.51)
	addi	a0, a0, %lo(.L.str.51)
	mv	a1, s1
	call	printf
	beqz	s0, .LBB1_2
# %bb.1:
	lw	a2, 28(sp)
	lw	a3, 24(sp)
	lw	a4, 20(sp)
	lw	a5, 16(sp)
	lw	a6, 12(sp)
	lw	a7, 8(sp)
	lw	a1, 32(sp)
	lw	a0, 36(sp)
	sw	a0, 4(sp)
	lui	a0, %hi(.L.str.52)
	addi	a0, a0, %lo(.L.str.52)
	sw	a1, 0(sp)
	mv	a1, s0
	call	printf
	j	.LBB1_3
.LBB1_2:
	lui	a0, %hi(.Lstr)
	addi	a0, a0, %lo(.Lstr)
	call	puts
.LBB1_3:
	lw	ra, 60(sp)                      # 4-byte Folded Reload
	lw	s0, 56(sp)                      # 4-byte Folded Reload
	lw	s1, 52(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 64
	ret
.Lfunc_end1:
	.size	show, .Lfunc_end1-show
                                        # -- End function
	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"2024-02-29 23:59:58 rest"
	.size	.L.str, 25

	.type	.L.str.1,@object                # @.str.1
.L.str.1:
	.asciz	"%Y-%m-%d %H:%M:%S"
	.size	.L.str.1, 18

	.type	.L.str.2,@object                # @.str.2
.L.str.2:
	.asciz	"2024-02-29T01:02"
	.size	.L.str.2, 17

	.type	.L.str.3,@object                # @.str.3
.L.str.3:
	.asciz	"%FT%R"
	.size	.L.str.3, 6

	.type	.L.str.4,@object                # @.str.4
.L.str.4:
	.asciz	"Tue, 05 Mar 2019 07:08:09"
	.size	.L.str.4, 26

	.type	.L.str.5,@object                # @.str.5
.L.str.5:
	.asciz	"%a, %d %b %Y %T"
	.size	.L.str.5, 16

	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"Wednesday December 31 99"
	.size	.L.str.6, 25

	.type	.L.str.7,@object                # @.str.7
.L.str.7:
	.asciz	"%A %B %d %y"
	.size	.L.str.7, 12

	.type	.L.str.8,@object                # @.str.8
.L.str.8:
	.asciz	"12:30:15 AM"
	.size	.L.str.8, 12

	.type	.L.str.9,@object                # @.str.9
.L.str.9:
	.asciz	"%I:%M:%S %p"
	.size	.L.str.9, 12

	.type	.L.str.10,@object               # @.str.10
.L.str.10:
	.asciz	"11 pm"
	.size	.L.str.10, 6

	.type	.L.str.11,@object               # @.str.11
.L.str.11:
	.asciz	"%I %p"
	.size	.L.str.11, 6

	.type	.L.str.12,@object               # @.str.12
.L.str.12:
	.asciz	"60 2023"
	.size	.L.str.12, 8

	.type	.L.str.13,@object               # @.str.13
.L.str.13:
	.asciz	"%j %Y"
	.size	.L.str.13, 6

	.type	.L.str.14,@object               # @.str.14
.L.str.14:
	.asciz	"03/04/05"
	.size	.L.str.14, 9

	.type	.L.str.15,@object               # @.str.15
.L.str.15:
	.asciz	"%D"
	.size	.L.str.15, 3

	.type	.L.str.16,@object               # @.str.16
.L.str.16:
	.asciz	"  7%  8"
	.size	.L.str.16, 8

	.type	.L.str.17,@object               # @.str.17
.L.str.17:
	.asciz	" %e%% %k"
	.size	.L.str.17, 9

	.type	.L.str.18,@object               # @.str.18
.L.str.18:
	.asciz	"Thu Jan  1 00:00:00 1970"
	.size	.L.str.18, 25

	.type	.L.str.19,@object               # @.str.19
.L.str.19:
	.asciz	"%c"
	.size	.L.str.19, 3

	.type	.L.str.20,@object               # @.str.20
.L.str.20:
	.asciz	"13"
	.size	.L.str.20, 3

	.type	.L.str.21,@object               # @.str.21
.L.str.21:
	.asciz	"%m"
	.size	.L.str.21, 3

	.type	.L.str.22,@object               # @.str.22
.L.str.22:
	.asciz	"2024/x"
	.size	.L.str.22, 7

	.type	.L.str.23,@object               # @.str.23
.L.str.23:
	.asciz	"%Y/%d"
	.size	.L.str.23, 6

	.type	.L.str.24,@object               # @.str.24
.L.str.24:
	.asciz	"20 69"
	.size	.L.str.24, 6

	.type	.L.str.25,@object               # @.str.25
.L.str.25:
	.asciz	"%C %y"
	.size	.L.str.25, 6

	.type	.L.str.26,@object               # @.str.26
.L.str.26:
	.asciz	"May 9"
	.size	.L.str.26, 6

	.type	.L.str.27,@object               # @.str.27
.L.str.27:
	.asciz	"%h%n%d"
	.size	.L.str.27, 7

	.type	unset,@object                   # @unset
	.section	.sbss,"aw",@nobits
	.p2align	2, 0x0
unset:
	.byte	0                               # 0x0
	.size	unset, 1

	.type	.L.str.28,@object               # @.str.28
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.28:
	.asciz	"7"
	.size	.L.str.28, 2

	.type	.L.str.29,@object               # @.str.29
.L.str.29:
	.asciz	"%e"
	.size	.L.str.29, 3

	.type	.L.str.30,@object               # @.str.30
.L.str.30:
	.asciz	"30 1999"
	.size	.L.str.30, 8

	.type	.L.str.31,@object               # @.str.31
.L.str.31:
	.asciz	"%U %Y"
	.size	.L.str.31, 6

	.type	.L.str.32,@object               # @.str.32
.L.str.32:
	.asciz	"31"
	.size	.L.str.32, 3

	.type	.L.str.33,@object               # @.str.33
.L.str.33:
	.asciz	"%y"
	.size	.L.str.33, 3

	.type	.L.str.34,@object               # @.str.34
.L.str.34:
	.asciz	"2020 10 3"
	.size	.L.str.34, 10

	.type	.L.str.35,@object               # @.str.35
.L.str.35:
	.asciz	"%Y %W %u"
	.size	.L.str.35, 9

	.type	.L.str.36,@object               # @.str.36
.L.str.36:
	.asciz	"%d %s\n"
	.size	.L.str.36, 7

	.type	.L.str.37,@object               # @.str.37
.L.str.37:
	.asciz	"%u %u %u\n"
	.size	.L.str.37, 10

	.type	.L.str.38,@object               # @.str.38
.L.str.38:
	.asciz	"%x %x\n"
	.size	.L.str.38, 7

	.type	.L.str.39,@object               # @.str.39
.L.str.39:
	.asciz	"/dev/null"
	.size	.L.str.39, 10

	.type	.L.str.40,@object               # @.str.40
.L.str.40:
	.asciz	"%d %d\n"
	.size	.L.str.40, 7

	.type	.L.str.41,@object               # @.str.41
.L.str.41:
	.asciz	"/tmp/lasm-host"
	.size	.L.str.41, 15

	.type	.L.str.42,@object               # @.str.42
.L.str.42:
	.asciz	"%d "
	.size	.L.str.42, 4

	.type	.L.str.43,@object               # @.str.43
.L.str.43:
	.asciz	"0123456789"
	.size	.L.str.43, 11

	.type	.L.str.44,@object               # @.str.44
.L.str.44:
	.asciz	"%d %d %d\n"
	.size	.L.str.44, 10

	.type	.L.str.45,@object               # @.str.45
.L.str.45:
	.asciz	"%d\n"
	.size	.L.str.45, 4

	.type	.L.str.46,@object               # @.str.46
.L.str.46:
	.asciz	"/dev/full"
	.size	.L.str.46, 10

	.type	.L.str.47,@object               # @.str.47
.L.str.47:
	.asciz	"w"
	.size	.L.str.47, 2

	.type	.L.str.48,@object               # @.str.48
.L.str.48:
	.asciz	"%d"
	.size	.L.str.48, 3

	.type	.L.str.49,@object               # @.str.49
.L.str.49:
	.asciz	"file"
	.size	.L.str.49, 5

	.type	.L.str.50,@object               # @.str.50
.L.str.50:
	.asciz	"done"
	.size	.L.str.50, 5

	.type	.L.str.51,@object               # @.str.51
.L.str.51:
	.asciz	"%s: "
	.size	.L.str.51, 5

	.type	.L.str.52,@object               # @.str.52
.L.str.52:
	.asciz	"[%s] %d-%d-%d %d:%d:%d %d %d\n"
	.size	.L.str.52, 30

	.type	.Lstr,@object                   # @str
.Lstr:
	.asciz	"no"
	.size	.Lstr, 3

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
