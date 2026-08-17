	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"zones.c"
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -208
	sw	ra, 204(sp)                     # 4-byte Folded Spill
	sw	s0, 200(sp)                     # 4-byte Folded Spill
	sw	s1, 196(sp)                     # 4-byte Folded Spill
	sw	s2, 192(sp)                     # 4-byte Folded Spill
	sw	s3, 188(sp)                     # 4-byte Folded Spill
	sw	s4, 184(sp)                     # 4-byte Folded Spill
	sw	s5, 180(sp)                     # 4-byte Folded Spill
	sw	s6, 176(sp)                     # 4-byte Folded Spill
	sw	s7, 172(sp)                     # 4-byte Folded Spill
	sw	s8, 168(sp)                     # 4-byte Folded Spill
	sw	s9, 164(sp)                     # 4-byte Folded Spill
	sw	s10, 160(sp)                    # 4-byte Folded Spill
	sw	s11, 156(sp)                    # 4-byte Folded Spill
	li	s10, 0
	lui	a0, %hi(zones)
	addi	a0, a0, %lo(zones)
	sw	a0, 24(sp)                      # 4-byte Folded Spill
	lui	a0, %hi(.L.str)
	addi	a0, a0, %lo(.L.str)
	sw	a0, 20(sp)                      # 4-byte Folded Spill
	lui	a0, %hi(tzname)
	addi	a0, a0, %lo(tzname)
	sw	a0, 16(sp)                      # 4-byte Folded Spill
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	sw	a0, 12(sp)                      # 4-byte Folded Spill
	lui	a0, %hi(times)
	addi	a1, a0, %lo(times)
	lui	a0, %hi(.L.str.19)
	addi	s5, a0, %lo(.L.str.19)
	lui	a0, %hi(.L.str.20)
	addi	s3, a0, %lo(.L.str.20)
	lui	a0, %hi(.L.str.2)
	addi	s4, a0, %lo(.L.str.2)
	lui	a0, %hi(.L.str.3)
	addi	s0, a0, %lo(.L.str.3)
	lui	a0, %hi(.L.str.4)
	addi	s6, a0, %lo(.L.str.4)
	sw	a1, 8(sp)                       # 4-byte Folded Spill
	addi	s2, a1, 56
	lui	a0, %hi(.L.str.5)
	addi	s7, a0, %lo(.L.str.5)
	lui	a0, 419922
	addi	s11, a0, -512
	lui	a0, %hi(.L.str.6)
	addi	s8, a0, %lo(.L.str.6)
.LBB0_1:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_2 Depth 2
	slli	a0, s10, 2
	lw	a1, 24(sp)                      # 4-byte Folded Reload
	add	a0, a0, a1
	lw	s9, 0(a0)
	li	a2, 1
	lw	a0, 20(sp)                      # 4-byte Folded Reload
	mv	a1, s9
	call	setenv
	call	tzset
	lui	a0, %hi(tzname)
	lw	a2, %lo(tzname)(a0)
	lw	a0, 16(sp)                      # 4-byte Folded Reload
	lw	a3, 4(a0)
	lui	a0, %hi(daylight)
	lw	a0, %lo(daylight)(a0)
	lui	a1, %hi(timezone)
	lw	a4, %lo(timezone)(a1)
	snez	a5, a0
	lw	a0, 12(sp)                      # 4-byte Folded Reload
	mv	a1, s9
	call	printf
	lw	s1, 8(sp)                       # 4-byte Folded Reload
.LBB0_2:                                #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	a0, 0(s1)
	srai	a1, a0, 31
	sw	a0, 64(sp)
	sw	a1, 68(sp)
	addi	a0, sp, 64
	call	localtime
	mv	a1, a0
	addi	a0, sp, 28
	li	a2, 36
	call	memcpy
	addi	a0, sp, 72
	li	a1, 80
	addi	a3, sp, 28
	mv	a2, s5
	call	strftime
	lw	a3, 60(sp)
	addi	a2, sp, 72
	mv	a0, s3
	mv	a1, s4
	call	printf
	lw	a0, 44(sp)
	addi	a0, a0, 5
	sw	a0, 44(sp)
	sw	zero, 60(sp)
	addi	a0, sp, 28
	call	mktime
	mv	a2, a0
	mv	a0, s0
	mv	a3, a1
	call	printf
	lw	a1, 36(sp)
	lw	a2, 60(sp)
	mv	a0, s6
	call	printf
	addi	s1, s1, 4
	bne	s1, s2, .LBB0_2
# %bb.3:                                #   in Loop: Header=BB0_1 Depth=1
	sw	zero, 56(sp)
	sw	zero, 52(sp)
	sw	zero, 28(sp)
	li	a0, 30
	sw	a0, 32(sp)
	li	s1, 12
	sw	s1, 36(sp)
	li	a0, 32
	sw	a0, 40(sp)
	li	a0, 6
	sw	a0, 44(sp)
	li	a0, 124
	sw	a0, 48(sp)
	li	a0, -1
	sw	a0, 60(sp)
	addi	a0, sp, 28
	call	mktime
	mv	a2, a0
	mv	a0, s0
	mv	a3, a1
	call	printf
	addi	a0, sp, 72
	li	a1, 80
	addi	a3, sp, 28
	mv	a2, s5
	call	strftime
	lw	a3, 60(sp)
	addi	a2, sp, 72
	mv	a0, s3
	mv	a1, s7
	call	printf
	sw	zero, 76(sp)
	sw	s11, 72(sp)
	addi	a0, sp, 72
	call	gmtime
	lw	a1, 8(a0)
	mv	a0, s8
	call	printf
	addi	s10, s10, 1
	bne	s10, s1, .LBB0_1
# %bb.4:
	li	a0, 0
	lw	ra, 204(sp)                     # 4-byte Folded Reload
	lw	s0, 200(sp)                     # 4-byte Folded Reload
	lw	s1, 196(sp)                     # 4-byte Folded Reload
	lw	s2, 192(sp)                     # 4-byte Folded Reload
	lw	s3, 188(sp)                     # 4-byte Folded Reload
	lw	s4, 184(sp)                     # 4-byte Folded Reload
	lw	s5, 180(sp)                     # 4-byte Folded Reload
	lw	s6, 176(sp)                     # 4-byte Folded Reload
	lw	s7, 172(sp)                     # 4-byte Folded Reload
	lw	s8, 168(sp)                     # 4-byte Folded Reload
	lw	s9, 164(sp)                     # 4-byte Folded Reload
	lw	s10, 160(sp)                    # 4-byte Folded Reload
	lw	s11, 156(sp)                    # 4-byte Folded Reload
	addi	sp, sp, 208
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
	.size	zones, 48

	.type	.L.str.1,@object                # @.str.1
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.1:
	.asciz	"%s: %s %s %ld %d\n"
	.size	.L.str.1, 18

	.type	times,@object                   # @times
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
times:
	.word	0                               # 0x0
	.word	951782400                       # 0x38bb0c00
	.word	1111885199                      # 0x4246058f
	.word	1111885200                      # 0x42460590
	.word	1711846799                      # 0x6608b58f
	.word	1711846800                      # 0x6608b590
	.word	1710053999                      # 0x65ed5a6f
	.word	1710054000                      # 0x65ed5a70
	.word	1730005200                      # 0x671dc8d0
	.word	1730611799                      # 0x67270a57
	.word	1730615400                      # 0x67271868
	.word	1712415600                      # 0x66116370
	.word	1728144000                      # 0x67016280
	.word	2000000000                      # 0x77359400
	.size	times, 56

	.type	.L.str.2,@object                # @.str.2
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.2:
	.asciz	" "
	.size	.L.str.2, 2

	.type	.L.str.3,@object                # @.str.3
.L.str.3:
	.asciz	"  %lld"
	.size	.L.str.3, 7

	.type	.L.str.4,@object                # @.str.4
.L.str.4:
	.asciz	" %d %d\n"
	.size	.L.str.4, 8

	.type	.L.str.5,@object                # @.str.5
.L.str.5:
	.zero	1
	.size	.L.str.5, 1

	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"  %d\n"
	.size	.L.str.6, 6

	.type	.L.str.7,@object                # @.str.7
.L.str.7:
	.asciz	"UTC0"
	.size	.L.str.7, 5

	.type	.L.str.8,@object                # @.str.8
.L.str.8:
	.asciz	"EST5EDT,M3.2.0,M11.1.0"
	.size	.L.str.8, 23

	.type	.L.str.9,@object                # @.str.9
.L.str.9:
	.asciz	"CET-1CEST,M3.5.0,M10.5.0/3"
	.size	.L.str.9, 27

	.type	.L.str.10,@object               # @.str.10
.L.str.10:
	.asciz	"AEST-10AEDT,M10.1.0,M4.1.0/3"
	.size	.L.str.10, 29

	.type	.L.str.11,@object               # @.str.11
.L.str.11:
	.asciz	"<+0330>-3:30"
	.size	.L.str.11, 13

	.type	.L.str.12,@object               # @.str.12
.L.str.12:
	.asciz	"NZST-12NZDT,M9.5.0,M4.1.0/3"
	.size	.L.str.12, 28

	.type	.L.str.13,@object               # @.str.13
.L.str.13:
	.asciz	"<-03>3<-02>,M3.5.0/-2,M10.5.0/-1"
	.size	.L.str.13, 33

	.type	.L.str.14,@object               # @.str.14
.L.str.14:
	.asciz	"GMT0BST,M3.5.0/1,M10.5.0"
	.size	.L.str.14, 25

	.type	.L.str.15,@object               # @.str.15
.L.str.15:
	.asciz	"ABC5:15:30DEF3,J60/0,300/12:30"
	.size	.L.str.15, 31

	.type	.L.str.16,@object               # @.str.16
.L.str.16:
	.asciz	":IST-5:30"
	.size	.L.str.16, 10

	.type	.L.str.17,@object               # @.str.17
.L.str.17:
	.asciz	"9bad"
	.size	.L.str.17, 5

	.type	.L.str.18,@object               # @.str.18
.L.str.18:
	.asciz	"Foo/Bar"
	.size	.L.str.18, 8

	.type	.L.str.19,@object               # @.str.19
.L.str.19:
	.asciz	"%Y-%m-%d %H:%M:%S %Z %z %j"
	.size	.L.str.19, 27

	.type	.L.str.20,@object               # @.str.20
.L.str.20:
	.asciz	"%s %s %d\n"
	.size	.L.str.20, 10

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
