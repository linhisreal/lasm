	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"date.c"
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -304
	sw	ra, 300(sp)                     # 4-byte Folded Spill
	sw	s0, 296(sp)                     # 4-byte Folded Spill
	sw	s1, 292(sp)                     # 4-byte Folded Spill
	sw	s2, 288(sp)                     # 4-byte Folded Spill
	sw	s3, 284(sp)                     # 4-byte Folded Spill
	sw	s4, 280(sp)                     # 4-byte Folded Spill
	sw	s5, 276(sp)                     # 4-byte Folded Spill
	sw	s6, 272(sp)                     # 4-byte Folded Spill
	sw	s7, 268(sp)                     # 4-byte Folded Spill
	sw	s8, 264(sp)                     # 4-byte Folded Spill
	sw	s9, 260(sp)                     # 4-byte Folded Spill
	sw	s10, 256(sp)                    # 4-byte Folded Spill
	sw	s11, 252(sp)                    # 4-byte Folded Spill
	lui	a0, %hi(main.times)
	addi	s0, a0, %lo(main.times)
	lui	a0, %hi(.L.str)
	addi	a0, a0, %lo(.L.str)
	sw	a0, 8(sp)                       # 4-byte Folded Spill
	lui	a0, %hi(.L.str.1)
	addi	s3, a0, %lo(.L.str.1)
	lui	a0, %hi(.L.str.2)
	addi	s4, a0, %lo(.L.str.2)
	addi	s11, s0, 64
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	mv	a0, s0
	call	gmtime
	mv	a1, a0
	addi	a0, sp, 12
	li	a2, 36
	call	memcpy
	lw	s1, 32(sp)
	lw	s5, 28(sp)
	lw	s6, 24(sp)
	lw	s7, 20(sp)
	lw	s8, 16(sp)
	lw	s9, 12(sp)
	lw	s10, 36(sp)
	lw	s2, 40(sp)
	addi	a0, sp, 12
	call	timegm
	lw	a2, 4(s0)
	lw	a3, 0(s0)
	xor	a1, a1, a2
	xor	a0, a0, a3
	or	a0, a0, a1
	seqz	a0, a0
	sw	s2, 0(sp)
	sw	a0, 4(sp)
	lw	a0, 8(sp)                       # 4-byte Folded Reload
	mv	a1, s1
	mv	a2, s5
	mv	a3, s6
	mv	a4, s7
	mv	a5, s8
	mv	a6, s9
	mv	a7, s10
	call	printf
	addi	a0, sp, 52
	li	a1, 200
	addi	a3, sp, 12
	mv	a2, s3
	call	strftime
	addi	a0, sp, 52
	call	puts
	addi	a0, sp, 52
	li	a1, 200
	addi	a3, sp, 12
	mv	a2, s4
	call	strftime
	addi	a0, sp, 52
	call	puts
	addi	s0, s0, 8
	bne	s0, s11, .LBB0_1
# %bb.2:
	sw	zero, 44(sp)
	sw	zero, 40(sp)
	sw	zero, 36(sp)
	li	a0, 75
	sw	a0, 12(sp)
	li	a0, -3
	sw	a0, 16(sp)
	li	a0, 50
	sw	a0, 20(sp)
	li	a0, 31
	sw	a0, 24(sp)
	li	a0, 13
	sw	a0, 28(sp)
	li	a0, 123
	sw	a0, 32(sp)
	addi	a0, sp, 12
	call	mktime
	mv	s0, a0
	addi	a0, sp, 12
	call	asctime
	mv	a2, a0
	lui	a0, %hi(.L.str.3)
	addi	a0, a0, %lo(.L.str.3)
	mv	a1, s0
	call	printf
	lui	a0, %hi(main.times+24)
	addi	s0, a0, %lo(main.times+24)
	mv	a0, s0
	call	ctime
	mv	a1, a0
	lui	a0, %hi(.L.str.4)
	addi	a0, a0, %lo(.L.str.4)
	call	printf
	addi	a1, sp, 12
	mv	a0, s0
	call	localtime_r
	lui	a0, %hi(.L.str.6)
	addi	a2, a0, %lo(.L.str.6)
	addi	a0, sp, 52
	li	a1, 200
	addi	a3, sp, 12
	call	strftime
	mv	a1, a0
	lui	a0, %hi(.L.str.5)
	addi	a0, a0, %lo(.L.str.5)
	call	printf
	lui	a0, %hi(.L.str.8)
	addi	a2, a0, %lo(.L.str.8)
	addi	a0, sp, 48
	li	a1, 4
	addi	a3, sp, 12
	call	strftime
	mv	a2, a0
	lui	a0, %hi(.L.str.7)
	addi	a0, a0, %lo(.L.str.7)
	addi	a1, sp, 52
	call	printf
	li	a0, 0
	lw	ra, 300(sp)                     # 4-byte Folded Reload
	lw	s0, 296(sp)                     # 4-byte Folded Reload
	lw	s1, 292(sp)                     # 4-byte Folded Reload
	lw	s2, 288(sp)                     # 4-byte Folded Reload
	lw	s3, 284(sp)                     # 4-byte Folded Reload
	lw	s4, 280(sp)                     # 4-byte Folded Reload
	lw	s5, 276(sp)                     # 4-byte Folded Reload
	lw	s6, 272(sp)                     # 4-byte Folded Reload
	lw	s7, 268(sp)                     # 4-byte Folded Reload
	lw	s8, 264(sp)                     # 4-byte Folded Reload
	lw	s9, 260(sp)                     # 4-byte Folded Reload
	lw	s10, 256(sp)                    # 4-byte Folded Reload
	lw	s11, 252(sp)                    # 4-byte Folded Reload
	addi	sp, sp, 304
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        # -- End function
	.type	main.times,@object              # @main.times
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
main.times:
	.quad	0                               # 0x0
	.quad	-1                              # 0xffffffffffffffff
	.quad	951782400                       # 0x38bb0c00
	.quad	1709210096                      # 0x65e079f0
	.quad	1735603200                      # 0x67733400
	.quad	2147483647                      # 0x7fffffff
	.quad	-2147483648                     # 0xffffffff80000000
	.quad	-1234567890                     # 0xffffffffb669fd2e
	.size	main.times, 64

	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"%d-%d-%d %d:%d:%d %d %d %d\n"
	.size	.L.str, 28

	.type	.L.str.1,@object                # @.str.1
.L.str.1:
	.asciz	"%a %A %b %B %C %d %D %e %F %g %G %H %I %j %k %l %m %M %p %P %r"
	.size	.L.str.1, 63

	.type	.L.str.2,@object                # @.str.2
.L.str.2:
	.asciz	"%R %s %S %T %u %U %V %w %W %x %X %y %Y %z %% %c"
	.size	.L.str.2, 48

	.type	.L.str.3,@object                # @.str.3
.L.str.3:
	.asciz	"%ld %s"
	.size	.L.str.3, 7

	.type	.L.str.4,@object                # @.str.4
.L.str.4:
	.asciz	"%s"
	.size	.L.str.4, 3

	.type	.L.str.5,@object                # @.str.5
.L.str.5:
	.asciz	"%d"
	.size	.L.str.5, 3

	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"[%-d|%_m|%5Y|%^a|%#p|%010j|%Ey]"
	.size	.L.str.6, 32

	.type	.L.str.7,@object                # @.str.7
.L.str.7:
	.asciz	" %s %d\n"
	.size	.L.str.7, 8

	.type	.L.str.8,@object                # @.str.8
.L.str.8:
	.asciz	"%Y"
	.size	.L.str.8, 3

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym main.times
