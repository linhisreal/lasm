	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"places.c"
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -224
	sw	ra, 220(sp)                     # 4-byte Folded Spill
	sw	s0, 216(sp)                     # 4-byte Folded Spill
	sw	s1, 212(sp)                     # 4-byte Folded Spill
	sw	s2, 208(sp)                     # 4-byte Folded Spill
	sw	s3, 204(sp)                     # 4-byte Folded Spill
	sw	s4, 200(sp)                     # 4-byte Folded Spill
	sw	s5, 196(sp)                     # 4-byte Folded Spill
	sw	s6, 192(sp)                     # 4-byte Folded Spill
	sw	s7, 188(sp)                     # 4-byte Folded Spill
	sw	s8, 184(sp)                     # 4-byte Folded Spill
	sw	s9, 180(sp)                     # 4-byte Folded Spill
	sw	s10, 176(sp)                    # 4-byte Folded Spill
	sw	s11, 172(sp)                    # 4-byte Folded Spill
	li	a2, 0
	lui	a0, %hi(zones)
	addi	a0, a0, %lo(zones)
	sw	a0, 36(sp)                      # 4-byte Folded Spill
	lui	a0, %hi(.L.str)
	addi	a0, a0, %lo(.L.str)
	sw	a0, 32(sp)                      # 4-byte Folded Spill
	lui	s2, %hi(tzname)
	addi	s3, s2, %lo(tzname)
	lui	s4, %hi(timezone)
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	sw	a0, 24(sp)                      # 4-byte Folded Spill
	lui	a0, %hi(times)
	addi	a1, a0, %lo(times)
	lui	a0, %hi(.L.str.23)
	addi	s9, a0, %lo(.L.str.23)
	lui	a0, %hi(.L.str.24)
	addi	s6, a0, %lo(.L.str.24)
	lui	a0, %hi(.L.str.2)
	addi	s5, a0, %lo(.L.str.2)
	lui	a0, %hi(.L.str.3)
	addi	s7, a0, %lo(.L.str.3)
	sw	a1, 20(sp)                      # 4-byte Folded Spill
	addi	s8, a1, 88
	lui	a0, %hi(dates)
	addi	a0, a0, %lo(dates)
	addi	a1, a0, 12
	sw	a1, 4(sp)                       # 4-byte Folded Spill
	lui	a1, %hi(.L.str.4)
	addi	a1, a1, %lo(.L.str.4)
	sw	a1, 52(sp)                      # 4-byte Folded Spill
	addi	a0, a0, 228
	sw	a0, 44(sp)                      # 4-byte Folded Spill
	lui	a0, %hi(.L.str.5)
	addi	a0, a0, %lo(.L.str.5)
	sw	a0, 48(sp)                      # 4-byte Folded Spill
	sw	s3, 28(sp)                      # 4-byte Folded Spill
	sw	s5, 16(sp)                      # 4-byte Folded Spill
	sw	s7, 12(sp)                      # 4-byte Folded Spill
	sw	s8, 8(sp)                       # 4-byte Folded Spill
	j	.LBB0_2
.LBB0_1:                                #   in Loop: Header=BB0_2 Depth=1
	lw	a2, 40(sp)                      # 4-byte Folded Reload
	addi	a2, a2, 1
	lui	s2, %hi(tzname)
	lw	s3, 28(sp)                      # 4-byte Folded Reload
	lui	s4, %hi(timezone)
	lw	s5, 16(sp)                      # 4-byte Folded Reload
	lw	s7, 12(sp)                      # 4-byte Folded Reload
	lw	s8, 8(sp)                       # 4-byte Folded Reload
	li	a0, 16
	beq	a2, a0, .LBB0_12
.LBB0_2:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_3 Depth 2
                                        #     Child Loop BB0_6 Depth 2
	sw	a2, 40(sp)                      # 4-byte Folded Spill
	slli	a0, a2, 2
	lw	a1, 36(sp)                      # 4-byte Folded Reload
	add	a0, a0, a1
	lw	s0, 0(a0)
	li	a2, 1
	lw	a0, 32(sp)                      # 4-byte Folded Reload
	mv	a1, s0
	call	setenv
	call	tzset
	lw	a2, %lo(tzname)(s2)
	lw	a3, 4(s3)
	lui	a0, %hi(daylight)
	lw	a0, %lo(daylight)(a0)
	lw	a4, %lo(timezone)(s4)
	snez	a5, a0
	lw	a0, 24(sp)                      # 4-byte Folded Reload
	mv	a1, s0
	call	printf
	lw	s0, 20(sp)                      # 4-byte Folded Reload
.LBB0_3:                                #   Parent Loop BB0_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	a0, 0(s0)
	srai	a1, a0, 31
	sw	a0, 56(sp)
	sw	a1, 60(sp)
	addi	a0, sp, 56
	call	localtime
	mv	s1, a0
	addi	a0, sp, 92
	li	a1, 80
	mv	a2, s9
	mv	a3, s1
	call	strftime
	lw	a3, 32(s1)
	addi	a2, sp, 92
	mv	a0, s6
	mv	a1, s5
	call	printf
	lw	a1, %lo(tzname)(s2)
	lw	a2, 4(s3)
	lw	a3, %lo(timezone)(s4)
	mv	a0, s7
	call	printf
	addi	s0, s0, 4
	bne	s0, s8, .LBB0_3
# %bb.4:                                #   in Loop: Header=BB0_2 Depth=1
	lw	s11, 4(sp)                      # 4-byte Folded Reload
	j	.LBB0_6
.LBB0_5:                                #   in Loop: Header=BB0_6 Depth=2
	li	a0, 10
	call	putchar
	addi	s11, s11, 24
	lw	a0, 44(sp)                      # 4-byte Folded Reload
	beq	s11, a0, .LBB0_1
.LBB0_6:                                #   Parent Loop BB0_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	mv	s10, s9
	lw	s4, 8(s11)
	lw	s3, 4(s11)
	lw	s7, -8(s11)
	lw	a0, -12(s11)
	lw	s5, 0(s11)
	lw	s8, -4(s11)
	addi	s7, s7, -1
	addi	s2, a0, -1900
	sw	s4, 56(sp)
	sw	s3, 60(sp)
	sw	s5, 64(sp)
	sw	s8, 68(sp)
	sw	s7, 72(sp)
	sw	s2, 76(sp)
	sw	zero, 80(sp)
	sw	zero, 84(sp)
	li	s9, -1
	sw	s9, 88(sp)
	addi	a0, sp, 56
	call	mktime
	mv	s1, a0
	mv	s0, a1
	lw	a0, 52(sp)                      # 4-byte Folded Reload
	mv	a2, s1
	mv	a3, a1
	call	printf
	and	s0, s0, s1
	beq	s0, s9, .LBB0_8
# %bb.7:                                #   in Loop: Header=BB0_6 Depth=2
	addi	a0, sp, 92
	li	a1, 80
	addi	a3, sp, 56
	mv	a2, s10
	call	strftime
	lw	a3, 88(sp)
	addi	a2, sp, 92
	mv	a0, s6
	lw	a1, 48(sp)                      # 4-byte Folded Reload
	call	printf
.LBB0_8:                                #   in Loop: Header=BB0_6 Depth=2
	li	a0, 10
	call	putchar
	sw	s4, 56(sp)
	sw	s3, 60(sp)
	sw	s5, 64(sp)
	sw	s8, 68(sp)
	sw	s7, 72(sp)
	sw	s2, 76(sp)
	sw	zero, 80(sp)
	sw	zero, 84(sp)
	sw	zero, 88(sp)
	addi	a0, sp, 56
	call	mktime
	mv	s0, a0
	mv	s1, a1
	lw	a0, 52(sp)                      # 4-byte Folded Reload
	mv	a2, s0
	mv	a3, a1
	call	printf
	and	s0, s0, s1
	mv	s9, s10
	li	a0, -1
	beq	s0, a0, .LBB0_10
# %bb.9:                                #   in Loop: Header=BB0_6 Depth=2
	addi	a0, sp, 92
	li	a1, 80
	addi	a3, sp, 56
	mv	a2, s9
	call	strftime
	lw	a3, 88(sp)
	addi	a2, sp, 92
	mv	a0, s6
	lw	a1, 48(sp)                      # 4-byte Folded Reload
	call	printf
.LBB0_10:                               #   in Loop: Header=BB0_6 Depth=2
	li	a0, 10
	call	putchar
	sw	s4, 56(sp)
	sw	s3, 60(sp)
	sw	s5, 64(sp)
	sw	s8, 68(sp)
	sw	s7, 72(sp)
	sw	s2, 76(sp)
	sw	zero, 80(sp)
	sw	zero, 84(sp)
	li	a0, 1
	sw	a0, 88(sp)
	addi	a0, sp, 56
	call	mktime
	mv	s0, a0
	mv	s1, a1
	lw	a0, 52(sp)                      # 4-byte Folded Reload
	mv	a2, s0
	mv	a3, a1
	call	printf
	and	s0, s0, s1
	li	a0, -1
	beq	s0, a0, .LBB0_5
# %bb.11:                               #   in Loop: Header=BB0_6 Depth=2
	addi	a0, sp, 92
	li	a1, 80
	addi	a3, sp, 56
	mv	a2, s9
	call	strftime
	lw	a3, 88(sp)
	addi	a2, sp, 92
	mv	a0, s6
	lw	a1, 48(sp)                      # 4-byte Folded Reload
	call	printf
	j	.LBB0_5
.LBB0_12:
	li	a0, 0
	lw	ra, 220(sp)                     # 4-byte Folded Reload
	lw	s0, 216(sp)                     # 4-byte Folded Reload
	lw	s1, 212(sp)                     # 4-byte Folded Reload
	lw	s2, 208(sp)                     # 4-byte Folded Reload
	lw	s3, 204(sp)                     # 4-byte Folded Reload
	lw	s4, 200(sp)                     # 4-byte Folded Reload
	lw	s5, 196(sp)                     # 4-byte Folded Reload
	lw	s6, 192(sp)                     # 4-byte Folded Reload
	lw	s7, 188(sp)                     # 4-byte Folded Reload
	lw	s8, 184(sp)                     # 4-byte Folded Reload
	lw	s9, 180(sp)                     # 4-byte Folded Reload
	lw	s10, 176(sp)                    # 4-byte Folded Reload
	lw	s11, 172(sp)                    # 4-byte Folded Reload
	addi	sp, sp, 224
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        # -- End function
	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"TZ"
	.size	.L.str, 3

	.type	zones,@object                   # @zones
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
zones:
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
	.size	zones, 64

	.type	.L.str.1,@object                # @.str.1
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.1:
	.asciz	"%s: %s %s %ld %d\n"
	.size	.L.str.1, 18

	.type	times,@object                   # @times
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
times:
	.word	2147483648                      # 0x80000000
	.word	2661686896                      # 0x9ea61e70
	.word	3294967296                      # 0xc4653600
	.word	3414749296                      # 0xcb88f070
	.word	0                               # 0x0
	.word	9972000                         # 0x982920
	.word	120000000                       # 0x7270e00
	.word	467596800                       # 0x1bdef600
	.word	828234000                       # 0x315dd910
	.word	1000000000                      # 0x3b9aca00
	.word	1111885199                      # 0x4246058f
	.word	1325239200                      # 0x4efd8ba0
	.word	1325325600                      # 0x4efedd20
	.word	1552201199                      # 0x5c84b5ef
	.word	1552201200                      # 0x5c84b5f0
	.word	1583000000                      # 0x5e5aa9c0
	.word	1711846800                      # 0x6608b590
	.word	1720000000                      # 0x66851e00
	.word	1730611799                      # 0x67270a57
	.word	1730615400                      # 0x67271868
	.word	2000000000                      # 0x77359400
	.word	2147483647                      # 0x7fffffff
	.size	times, 88

	.type	.L.str.2,@object                # @.str.2
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.2:
	.asciz	" "
	.size	.L.str.2, 2

	.type	.L.str.3,@object                # @.str.3
.L.str.3:
	.asciz	" %s %s %ld\n"
	.size	.L.str.3, 12

	.type	dates,@object                   # @dates
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
dates:
	.word	2024                            # 0x7e8
	.word	3                               # 0x3
	.word	10                              # 0xa
	.word	2                               # 0x2
	.word	30                              # 0x1e
	.word	0                               # 0x0
	.word	2024                            # 0x7e8
	.word	7                               # 0x7
	.word	4                               # 0x4
	.word	12                              # 0xc
	.word	0                               # 0x0
	.word	0                               # 0x0
	.word	2024                            # 0x7e8
	.word	1                               # 0x1
	.word	31                              # 0x1f
	.word	23                              # 0x17
	.word	59                              # 0x3b
	.word	59                              # 0x3b
	.word	2011                            # 0x7db
	.word	12                              # 0xc
	.word	30                              # 0x1e
	.word	12                              # 0xc
	.word	0                               # 0x0
	.word	0                               # 0x0
	.word	1969                            # 0x7b1
	.word	7                               # 0x7
	.word	20                              # 0x14
	.word	20                              # 0x14
	.word	17                              # 0x11
	.word	40                              # 0x28
	.word	1995                            # 0x7cb
	.word	14                              # 0xe
	.word	40                              # 0x28
	.word	25                              # 0x19
	.word	61                              # 0x3d
	.word	61                              # 0x3d
	.word	1943                            # 0x797
	.word	6                               # 0x6
	.word	1                               # 0x1
	.word	0                               # 0x0
	.word	0                               # 0x0
	.word	0                               # 0x0
	.word	2024                            # 0x7e8
	.word	3                               # 0x3
	.word	31                              # 0x1f
	.word	1                               # 0x1
	.word	30                              # 0x1e
	.word	0                               # 0x0
	.word	2090                            # 0x82a
	.word	7                               # 0x7
	.word	1                               # 0x1
	.word	0                               # 0x0
	.word	0                               # 0x0
	.word	0                               # 0x0
	.size	dates, 216

	.type	.L.str.4,@object                # @.str.4
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.4:
	.asciz	" %lld"
	.size	.L.str.4, 6

	.type	.L.str.5,@object                # @.str.5
.L.str.5:
	.zero	1
	.size	.L.str.5, 1

	.type	.L.str.7,@object                # @.str.7
.L.str.7:
	.asciz	"America/New_York"
	.size	.L.str.7, 17

	.type	.L.str.8,@object                # @.str.8
.L.str.8:
	.asciz	"Europe/London"
	.size	.L.str.8, 14

	.type	.L.str.9,@object                # @.str.9
.L.str.9:
	.asciz	"Europe/Dublin"
	.size	.L.str.9, 14

	.type	.L.str.10,@object               # @.str.10
.L.str.10:
	.asciz	"Asia/Ho_Chi_Minh"
	.size	.L.str.10, 17

	.type	.L.str.11,@object               # @.str.11
.L.str.11:
	.asciz	"Asia/Kolkata"
	.size	.L.str.11, 13

	.type	.L.str.12,@object               # @.str.12
.L.str.12:
	.asciz	"Australia/Lord_Howe"
	.size	.L.str.12, 20

	.type	.L.str.13,@object               # @.str.13
.L.str.13:
	.asciz	"America/Sao_Paulo"
	.size	.L.str.13, 18

	.type	.L.str.14,@object               # @.str.14
.L.str.14:
	.asciz	"Africa/Casablanca"
	.size	.L.str.14, 18

	.type	.L.str.15,@object               # @.str.15
.L.str.15:
	.asciz	"Pacific/Apia"
	.size	.L.str.15, 13

	.type	.L.str.16,@object               # @.str.16
.L.str.16:
	.asciz	":Asia/Tokyo"
	.size	.L.str.16, 12

	.type	.L.str.17,@object               # @.str.17
.L.str.17:
	.asciz	"EST5EDT"
	.size	.L.str.17, 8

	.type	.L.str.18,@object               # @.str.18
.L.str.18:
	.asciz	"UTC"
	.size	.L.str.18, 4

	.type	.L.str.19,@object               # @.str.19
.L.str.19:
	.asciz	"Etc/GMT+5"
	.size	.L.str.19, 10

	.type	.L.str.20,@object               # @.str.20
.L.str.20:
	.asciz	"Asia/Tehran"
	.size	.L.str.20, 12

	.type	.L.str.21,@object               # @.str.21
.L.str.21:
	.asciz	"America/St_Johns"
	.size	.L.str.21, 17

	.type	.L.str.22,@object               # @.str.22
.L.str.22:
	.asciz	"/no/such/file"
	.size	.L.str.22, 14

	.type	.L.str.23,@object               # @.str.23
.L.str.23:
	.asciz	"%Y-%m-%d %H:%M:%S %Z %z %j"
	.size	.L.str.23, 27

	.type	.L.str.24,@object               # @.str.24
.L.str.24:
	.asciz	"%s %s %d"
	.size	.L.str.24, 9

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
