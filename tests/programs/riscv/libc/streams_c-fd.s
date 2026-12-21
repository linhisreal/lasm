# exit: 3
	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"streams_c.c"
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
	sw	zero, 76(sp)
	sw	zero, 72(sp)
	lui	a0, %hi(.L.str)
	addi	a0, a0, %lo(.L.str)
	li	a1, 511
	call	mkdir
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	lui	a1, %hi(.L.str.3)
	addi	a1, a1, %lo(.L.str.3)
	call	fopen
	mv	s4, a0
	call	flockfile
	snez	s1, s4
	mv	a0, s4
	call	ftrylockfile
	mv	a2, a0
	lui	a0, %hi(.L.str.4)
	addi	a0, a0, %lo(.L.str.4)
	mv	a1, s1
	call	printf
	lui	a0, %hi(.L.str.5)
	addi	s0, a0, %lo(.L.str.5)
	addi	s1, s0, 1
	li	a0, 102
	addi	s0, s0, 19
	j	.LBB0_3
.LBB0_1:                                #   in Loop: Header=BB0_3 Depth=1
	addi	a2, a1, 1
	sw	a2, 20(s4)
	sb	a0, 0(a1)
.LBB0_2:                                #   in Loop: Header=BB0_3 Depth=1
	lbu	a0, 0(s1)
	addi	s1, s1, 1
	beq	s1, s0, .LBB0_5
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	lw	a1, 20(s4)
	lw	a2, 24(s4)
	bltu	a1, a2, .LBB0_1
# %bb.4:                                #   in Loop: Header=BB0_3 Depth=1
	andi	a1, a0, 255
	mv	a0, s4
	call	__overflow
	j	.LBB0_2
.LBB0_5:
	li	a0, 116
	mv	a1, s4
	call	putc_unlocked
	lui	a0, %hi(.L.str.6)
	addi	a0, a0, %lo(.L.str.6)
	mv	a1, s4
	call	fputs_unlocked
	lui	a0, %hi(.L.str.7)
	addi	a0, a0, %lo(.L.str.7)
	li	a1, 1
	li	a2, 3
	mv	a3, s4
	call	fwrite_unlocked
	mv	a0, s4
	call	funlockfile
	mv	a0, s4
	call	ftell
	mv	a1, a0
	lui	a0, %hi(.L.str.8)
	addi	a0, a0, %lo(.L.str.8)
	call	printf
	mv	a0, s4
	li	a1, 0
	li	a2, 0
	call	fseek
	mv	a0, s4
	call	getc_unlocked
	lw	a1, 4(s4)
	lw	a2, 8(s4)
	mv	s1, a0
	bgeu	a1, a2, .LBB0_7
# %bb.6:
	addi	a0, a1, 1
	sw	a0, 4(s4)
	lbu	a2, 0(a1)
	j	.LBB0_8
.LBB0_7:
	mv	a0, s4
	call	__uflow
	mv	a2, a0
.LBB0_8:
	lw	a0, 0(s4)
	slli	a0, a0, 27
	srli	a3, a0, 31
	lui	a0, %hi(.L.str.9)
	addi	a0, a0, %lo(.L.str.9)
	mv	a1, s1
	call	printf
	addi	a0, sp, 76
	addi	a1, sp, 72
	li	a2, 10
	mv	a3, s4
	call	__getdelim
	mv	a1, a0
	lui	a0, %hi(.L.str.10)
	addi	s1, a0, %lo(.L.str.10)
	mv	a0, s1
	call	printf
	lw	a1, 76(sp)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
	call	printf
	addi	a0, sp, 76
	addi	a1, sp, 72
	li	a2, 58
	mv	a3, s4
	call	__getdelim
	mv	a1, a0
	mv	a0, s1
	call	printf
	lw	a0, 76(sp)
	call	puts
	addi	a0, sp, 80
	li	a1, 1
	li	a2, 50
	mv	a3, s4
	call	fread_unlocked
	mv	a1, a0
	lui	a0, %hi(.L.str.13)
	addi	a0, a0, %lo(.L.str.13)
	call	printf
	mv	a0, s4
	call	feof_unlocked
	lw	a1, 0(s4)
	snez	s2, a0
	slli	a1, a1, 27
	srli	s3, a1, 31
	mv	a0, s4
	call	ferror_unlocked
	lw	a1, 4(s4)
	lw	a2, 8(s4)
	mv	s1, a0
	bgeu	a1, a2, .LBB0_10
# %bb.9:
	addi	a0, a1, 1
	sw	a0, 4(s4)
	lbu	a4, 0(a1)
	j	.LBB0_11
.LBB0_10:
	mv	a0, s4
	call	__uflow
	mv	a4, a0
.LBB0_11:
	lui	a0, %hi(.L.str.14)
	addi	a0, a0, %lo(.L.str.14)
	mv	a1, s2
	mv	a2, s3
	mv	a3, s1
	call	printf
	mv	a0, s4
	call	clearerr_unlocked
	lw	a0, 0(s4)
	slli	a1, a0, 27
	srli	a1, a1, 31
	slli	a0, a0, 26
	srli	a2, a0, 31
	lui	a0, %hi(.L.str.4)
	addi	a0, a0, %lo(.L.str.4)
	call	printf
	li	a0, 122
	mv	a1, s4
	call	ungetc
	mv	a1, a0
	lui	a0, %hi(.L.str.15)
	addi	a0, a0, %lo(.L.str.15)
	call	printf
	lw	a0, 4(s4)
	lw	a1, 8(s4)
	bgeu	a0, a1, .LBB0_13
# %bb.12:
	addi	a1, a0, 1
	sw	a1, 4(s4)
	lbu	s2, 0(a0)
	j	.LBB0_14
.LBB0_13:
	mv	a0, s4
	call	__uflow
	mv	s2, a0
.LBB0_14:
	mv	a0, s4
	call	fileno_unlocked
	mv	s1, a0
	mv	a0, s4
	call	fileno
	xor	a0, a0, s1
	seqz	a2, a0
	lui	a0, %hi(.L.str.16)
	addi	a0, a0, %lo(.L.str.16)
	mv	a1, s2
	call	printf
	mv	a0, s4
	call	fclose
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	lui	a1, %hi(.L.str.17)
	addi	s4, a1, %lo(.L.str.17)
	mv	a1, s4
	call	fopen
	mv	s1, a0
	li	a0, 120
	mv	a1, s1
	call	fputc
	mv	a1, a0
	lui	a0, %hi(.L.str.13)
	addi	s3, a0, %lo(.L.str.13)
	mv	a0, s3
	call	printf
	lw	a0, 0(s1)
	slli	a0, a0, 26
	srli	s0, a0, 31
	mv	a0, s1
	call	ferror
	snez	a2, a0
	lui	a0, %hi(.L.str.4)
	addi	a0, a0, %lo(.L.str.4)
	mv	a1, s0
	call	printf
	lui	a0, %hi(.L.str.2)
	addi	s0, a0, %lo(.L.str.2)
	lui	a0, %hi(.L.str.18)
	addi	s2, a0, %lo(.L.str.18)
	mv	a0, s0
	mv	a1, s2
	mv	a2, s1
	call	freopen
	mv	s1, a0
	lui	a0, %hi(.L.str.19)
	addi	a1, a0, %lo(.L.str.19)
	lui	a0, %hi(.L.str.20)
	addi	a3, a0, %lo(.L.str.20)
	li	a2, 12
	mv	a0, s1
	call	fprintf
	mv	a0, s0
	mv	a1, s4
	mv	a2, s1
	call	freopen
	mv	s0, a0
	sw	zero, 68(sp)
	lui	a0, %hi(.L.str.21)
	addi	a1, a0, %lo(.L.str.21)
	addi	a2, sp, 68
	addi	a3, sp, 80
	mv	a0, s0
	call	fscanf
	mv	a1, a0
	mv	a0, s3
	call	printf
	lw	a1, 68(sp)
	lui	a0, %hi(.L.str.22)
	addi	a0, a0, %lo(.L.str.22)
	addi	a2, sp, 80
	call	printf
	lui	a0, %hi(.L.str.23)
	addi	a0, a0, %lo(.L.str.23)
	mv	a1, s4
	mv	a2, s0
	call	freopen
	seqz	a1, a0
	lui	a0, %hi(.L.str.15)
	addi	a0, a0, %lo(.L.str.15)
	call	printf
	sw	zero, 64(sp)
	li	a0, 101
	sw	a0, 60(sp)
	lui	a0, 468567
	addi	a0, a0, -2016
	sw	a0, 56(sp)
	lui	a0, 472647
	addi	a0, a0, 623
	sw	a0, 52(sp)
	lui	a0, 487939
	addi	a0, a0, 561
	sw	a0, 48(sp)
	addi	a0, sp, 48
	li	a1, 13
	mv	a2, s4
	call	fmemopen
	mv	s0, a0
	lui	a0, %hi(.L.str.24)
	addi	a1, a0, %lo(.L.str.24)
	addi	a2, sp, 68
	addi	a3, sp, 80
	mv	a0, s0
	call	fscanf
	mv	a1, a0
	mv	a0, s3
	call	printf
	lw	a1, 68(sp)
	lui	a0, %hi(.L.str.25)
	addi	a0, a0, %lo(.L.str.25)
	addi	a2, sp, 80
	call	printf
	addi	a0, sp, 80
	li	a1, 100
	li	s4, 100
	mv	a2, s0
	call	fgets
	mv	a0, s0
	call	fgetc
	mv	s1, a0
	mv	a0, s0
	call	ftell
	mv	a3, a0
	lui	a0, %hi(.L.str.26)
	addi	a0, a0, %lo(.L.str.26)
	addi	a1, sp, 80
	mv	a2, s1
	call	printf
	mv	a0, s0
	call	fclose
	addi	a0, sp, 48
	li	a1, 20
	mv	a2, s2
	call	fmemopen
	mv	s0, a0
	li	a2, 2
	li	a1, 0
	li	a3, 0
	call	setvbuf
	lui	a0, %hi(.L.str.27)
	addi	a1, a0, %lo(.L.str.27)
	li	a2, 42
	mv	a0, s0
	call	fprintf
	mv	a0, s0
	call	fflush
	mv	a0, s0
	call	ftell
	mv	a2, a0
	lui	a0, %hi(.L.str.28)
	addi	a0, a0, %lo(.L.str.28)
	addi	a1, sp, 48
	call	printf
	mv	a0, s0
	call	fclose
	lui	a0, %hi(.L.str.29)
	addi	a2, a0, %lo(.L.str.29)
	addi	a0, sp, 48
	li	a1, 20
	call	fmemopen
	mv	s0, a0
	lui	a0, %hi(.L.str.30)
	addi	a0, a0, %lo(.L.str.30)
	li	a1, 5
	li	a2, 1
	mv	a3, s0
	call	fwrite
	li	a1, 1
	mv	a0, s0
	li	a2, 0
	call	fseek
	addi	a0, sp, 80
	li	a1, 100
	mv	a2, s0
	call	fgets
	mv	a0, s0
	call	fclose
	lui	a0, %hi(.L.str.31)
	addi	a0, a0, %lo(.L.str.31)
	addi	a1, sp, 48
	addi	a2, sp, 80
	call	printf
	sw	zero, 44(sp)
	sw	zero, 40(sp)
	addi	a0, sp, 44
	addi	a1, sp, 40
	call	open_memstream
	mv	s3, a0
	li	s1, 0
	lui	a0, %hi(.L.str.32)
	addi	s0, a0, %lo(.L.str.32)
.LBB0_15:                               # =>This Inner Loop Header: Depth=1
	mv	a0, s3
	mv	a1, s0
	mv	a2, s1
	call	fprintf
	addi	s1, s1, 1
	bne	s1, s4, .LBB0_15
# %bb.16:
	mv	a0, s3
	call	fflush
	lw	a1, 40(sp)
	lw	a2, 44(sp)
	add	a3, a2, a1
	addi	a3, a3, -6
	lui	a0, %hi(.L.str.33)
	addi	a0, a0, %lo(.L.str.33)
	call	printf
	mv	a0, s3
	li	a1, 0
	li	a2, 0
	call	fseek
	lui	a0, %hi(.L.str.34)
	addi	a0, a0, %lo(.L.str.34)
	li	a1, 2
	li	a2, 1
	li	s2, 1
	mv	a3, s3
	call	fwrite
	mv	a0, s3
	call	fclose
	lw	a1, 40(sp)
	lw	a2, 44(sp)
	lui	a0, %hi(.L.str.35)
	addi	a0, a0, %lo(.L.str.35)
	call	printf
	lw	a0, 44(sp)
	call	free
	sw	zero, 36(sp)
	addi	a0, sp, 36
	addi	a1, sp, 40
	call	open_wmemstream
	mv	s0, a0
	lui	a0, %hi(.L.str.36)
	addi	a1, a0, %lo(.L.str.36)
	lui	a0, %hi(.L.str.37)
	addi	a3, a0, %lo(.L.str.37)
	li	a2, 7
	mv	a0, s0
	call	fwprintf
	mv	a0, s0
	call	fclose
	lw	a1, 40(sp)
	lw	a2, 36(sp)
	lui	a0, %hi(.L.str.38)
	addi	a0, a0, %lo(.L.str.38)
	call	printf
	lw	a0, 36(sp)
	call	free
	li	a0, 97
	sb	a0, 35(sp)
	sw	zero, 28(sp)
	sw	zero, 24(sp)
	lui	a0, %hi(give)
	addi	a0, a0, %lo(give)
	sw	a0, 8(sp)
	sw	zero, 12(sp)
	sw	zero, 16(sp)
	sw	zero, 20(sp)
	lui	a0, %hi(.L.str.17)
	addi	s3, a0, %lo(.L.str.17)
	addi	a0, sp, 35
	addi	a2, sp, 8
	mv	a1, s3
	call	fopencookie
	mv	s1, a0
	addi	a0, sp, 80
	li	a1, 100
	mv	a2, s1
	call	fgets
	mv	a1, a0
	lui	a0, %hi(.L.str.39)
	addi	a0, a0, %lo(.L.str.39)
	call	printf
	mv	a0, s1
	call	feof
	snez	a1, a0
	lui	a0, %hi(.L.str.15)
	addi	s4, a0, %lo(.L.str.15)
	mv	a0, s4
	call	printf
	mv	a0, s1
	call	fclose
	sw	zero, 8(sp)
	lui	a0, %hi(take)
	addi	a0, a0, %lo(take)
	sw	a0, 12(sp)
	sw	zero, 16(sp)
	lui	a0, %hi(end)
	addi	a0, a0, %lo(end)
	sw	a0, 20(sp)
	lui	a0, %hi(.L.str.18)
	addi	s5, a0, %lo(.L.str.18)
	addi	a0, sp, 24
	addi	a2, sp, 8
	mv	a1, s5
	call	fopencookie
	mv	s0, a0
	lui	a0, %hi(.L.str.40)
	addi	a0, a0, %lo(.L.str.40)
	li	a1, 5
	li	a2, 1
	mv	a3, s0
	call	fwrite
	mv	a0, s0
	call	fclose
	lw	a1, 24(sp)
	lw	a2, 28(sp)
	lui	a0, %hi(closed)
	lw	a3, %lo(closed)(a0)
	lui	a0, %hi(.L.str.41)
	addi	a0, a0, %lo(.L.str.41)
	call	printf
	lui	a0, %hi(stdin)
	lw	a0, %lo(stdin)(a0)
	snez	a1, a0
	lui	a0, %hi(.L.str.13)
	addi	a0, a0, %lo(.L.str.13)
	call	printf
	li	a0, 111
	call	putchar_unlocked
	li	a0, 107
	call	putchar_unlocked
	li	a0, 10
	call	putchar_unlocked
	call	getchar_unlocked
	mv	a1, a0
	mv	a0, s4
	call	printf
	lui	s1, %hi(stdout)
	lw	a0, %lo(stdout)(s1)
	call	fflush
	lw	a2, %lo(stdout)(s1)
	lui	a0, %hi(.L.str.1)
	addi	s0, a0, %lo(.L.str.1)
	mv	a0, s0
	mv	a1, s5
	call	freopen
	lui	a0, %hi(.L.str.42)
	addi	a0, a0, %lo(.L.str.42)
	call	printf
	lui	a0, %hi(.L.str.43)
	addi	a0, a0, %lo(.L.str.43)
	call	puts
	lw	a0, %lo(stdout)(s1)
	call	fflush
	mv	a0, s0
	mv	a1, s3
	call	fopen
	mv	a2, a0
	addi	a0, sp, 80
	li	a1, 100
	call	fgets
	lui	a0, %hi(stderr)
	lw	a1, %lo(stderr)(a0)
	addi	a0, sp, 80
	call	fputs
	lbu	a0, 80(sp)
	lbu	a1, 94(sp)
	xori	a0, a0, 105
	xori	a1, a1, 97
	or	a0, a0, a1
	seqz	a0, a0
	sw	a0, 68(sp)
	mv	a0, s0
	call	unlink
	lui	a0, %hi(.L.str.2)
	addi	a0, a0, %lo(.L.str.2)
	call	unlink
	lui	a0, %hi(.L.str)
	addi	a0, a0, %lo(.L.str)
	call	rmdir
	lw	a0, 68(sp)
	beqz	a0, .LBB0_18
# %bb.17:
	li	s2, 3
.LBB0_18:
	mv	a0, s2
	lw	ra, 204(sp)                     # 4-byte Folded Reload
	lw	s0, 200(sp)                     # 4-byte Folded Reload
	lw	s1, 196(sp)                     # 4-byte Folded Reload
	lw	s2, 192(sp)                     # 4-byte Folded Reload
	lw	s3, 188(sp)                     # 4-byte Folded Reload
	lw	s4, 184(sp)                     # 4-byte Folded Reload
	lw	s5, 180(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 208
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        # -- End function
	.p2align	1                               # -- Begin function give
	.type	give,@function
give:                                   # @give
# %bb.0:
	li	a3, 0
	beqz	a2, .LBB1_6
# %bb.1:
	lui	a4, %hi(left)
	lw	a4, %lo(left)(a4)
	beqz	a4, .LBB1_6
# %bb.2:
	addi	a3, a4, -1
	li	a6, 1
.LBB1_3:                                # =>This Inner Loop Header: Depth=1
	lbu	a4, 0(a0)
	mv	a5, a6
	add	a6, a4, a3
	add	a4, a1, a5
	sb	a6, -1(a4)
	addi	a4, a3, -1
	addi	a6, a5, 1
	bgeu	a5, a2, .LBB1_5
# %bb.4:                                #   in Loop: Header=BB1_3 Depth=1
	snez	a5, a3
	mv	a3, a4
	bnez	a5, .LBB1_3
.LBB1_5:
	addi	a4, a4, 1
	lui	a0, %hi(left)
	sw	a4, %lo(left)(a0)
	addi	a3, a6, -1
.LBB1_6:
	mv	a0, a3
	ret
.Lfunc_end1:
	.size	give, .Lfunc_end1-give
                                        # -- End function
	.p2align	1                               # -- Begin function take
	.type	take,@function
take:                                   # @take
# %bb.0:
	beqz	a2, .LBB2_3
# %bb.1:
	add	a3, a1, a2
.LBB2_2:                                # =>This Inner Loop Header: Depth=1
	lbu	a4, 0(a1)
	addi	a4, a4, -120
	seqz	a4, a4
	slli	a4, a4, 2
	add	a4, a4, a0
	lw	a5, 0(a4)
	addi	a5, a5, 1
	addi	a1, a1, 1
	sw	a5, 0(a4)
	bne	a1, a3, .LBB2_2
.LBB2_3:
	mv	a0, a2
	ret
.Lfunc_end2:
	.size	take, .Lfunc_end2-take
                                        # -- End function
	.p2align	1                               # -- Begin function end
	.type	end,@function
end:                                    # @end
# %bb.0:
	lui	a0, %hi(closed)
	lw	a1, %lo(closed)(a0)
	addi	a1, a1, 1
	sw	a1, %lo(closed)(a0)
	li	a0, 0
	ret
.Lfunc_end3:
	.size	end, .Lfunc_end3-end
                                        # -- End function
	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"/tmp/lasm-streams"
	.size	.L.str, 18

	.type	.L.str.1,@object                # @.str.1
.L.str.1:
	.asciz	"/tmp/lasm-streams/a"
	.size	.L.str.1, 20

	.type	.L.str.2,@object                # @.str.2
.L.str.2:
	.asciz	"/tmp/lasm-streams/b"
	.size	.L.str.2, 20

	.type	.L.str.3,@object                # @.str.3
.L.str.3:
	.asciz	"w+"
	.size	.L.str.3, 3

	.type	.L.str.4,@object                # @.str.4
.L.str.4:
	.asciz	"%d %d\n"
	.size	.L.str.4, 7

	.type	.L.str.5,@object                # @.str.5
.L.str.5:
	.asciz	"first line\nsecond\n"
	.size	.L.str.5, 19

	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"hird"
	.size	.L.str.6, 5

	.type	.L.str.7,@object                # @.str.7
.L.str.7:
	.asciz	":4\n"
	.size	.L.str.7, 4

	.type	.L.str.8,@object                # @.str.8
.L.str.8:
	.asciz	"%ld\n"
	.size	.L.str.8, 5

	.type	.L.str.9,@object                # @.str.9
.L.str.9:
	.asciz	"%c%c %d\n"
	.size	.L.str.9, 9

	.type	.L.str.10,@object               # @.str.10
.L.str.10:
	.asciz	"%ld "
	.size	.L.str.10, 5

	.type	.L.str.11,@object               # @.str.11
.L.str.11:
	.asciz	"%s"
	.size	.L.str.11, 3

	.type	.L.str.13,@object               # @.str.13
.L.str.13:
	.asciz	"%d "
	.size	.L.str.13, 4

	.type	.L.str.14,@object               # @.str.14
.L.str.14:
	.asciz	"%d %d %d %d\n"
	.size	.L.str.14, 13

	.type	.L.str.15,@object               # @.str.15
.L.str.15:
	.asciz	"%d\n"
	.size	.L.str.15, 4

	.type	.L.str.16,@object               # @.str.16
.L.str.16:
	.asciz	"%c %d\n"
	.size	.L.str.16, 7

	.type	.L.str.17,@object               # @.str.17
.L.str.17:
	.asciz	"r"
	.size	.L.str.17, 2

	.type	.L.str.18,@object               # @.str.18
.L.str.18:
	.asciz	"w"
	.size	.L.str.18, 2

	.type	.L.str.19,@object               # @.str.19
.L.str.19:
	.asciz	"%d-%s"
	.size	.L.str.19, 6

	.type	.L.str.20,@object               # @.str.20
.L.str.20:
	.asciz	"other"
	.size	.L.str.20, 6

	.type	.L.str.21,@object               # @.str.21
.L.str.21:
	.asciz	"%d-%99s"
	.size	.L.str.21, 8

	.type	.L.str.22,@object               # @.str.22
.L.str.22:
	.asciz	"%d %s\n"
	.size	.L.str.22, 7

	.type	.L.str.23,@object               # @.str.23
.L.str.23:
	.asciz	"/tmp/lasm-streams/none/x"
	.size	.L.str.23, 25

	.type	.L__const.main.memory,@object   # @__const.main.memory
	.section	.rodata,"a",@progbits
.L__const.main.memory:
	.asciz	"12 words here\000\000\000\000\000\000"
	.size	.L__const.main.memory, 20

	.type	.L.str.24,@object               # @.str.24
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.24:
	.asciz	"%d %s"
	.size	.L.str.24, 6

	.type	.L.str.25,@object               # @.str.25
.L.str.25:
	.asciz	"%d %s "
	.size	.L.str.25, 7

	.type	.L.str.26,@object               # @.str.26
.L.str.26:
	.asciz	"[%s] %d %ld\n"
	.size	.L.str.26, 13

	.type	.L.str.27,@object               # @.str.27
.L.str.27:
	.asciz	"%05d"
	.size	.L.str.27, 5

	.type	.L.str.28,@object               # @.str.28
.L.str.28:
	.asciz	"%s %ld\n"
	.size	.L.str.28, 8

	.type	.L.str.29,@object               # @.str.29
.L.str.29:
	.asciz	"a+"
	.size	.L.str.29, 3

	.type	.L.str.30,@object               # @.str.30
.L.str.30:
	.asciz	"+more"
	.size	.L.str.30, 6

	.type	.L.str.31,@object               # @.str.31
.L.str.31:
	.asciz	"%s %s\n"
	.size	.L.str.31, 7

	.type	.L.str.32,@object               # @.str.32
.L.str.32:
	.asciz	"%d,"
	.size	.L.str.32, 4

	.type	.L.str.33,@object               # @.str.33
.L.str.33:
	.asciz	"%d %.12s %s\n"
	.size	.L.str.33, 13

	.type	.L.str.34,@object               # @.str.34
.L.str.34:
	.asciz	"AB"
	.size	.L.str.34, 3

	.type	.L.str.35,@object               # @.str.35
.L.str.35:
	.asciz	"%d %.6s\n"
	.size	.L.str.35, 9

	.type	.L.str.36,@object               # @.str.36
	.section	.rodata.str4.4,"aMS",@progbits,4
	.p2align	2, 0x0
.L.str.36:
	.word	37                              # 0x25
	.word	100                             # 0x64
	.word	32                              # 0x20
	.word	37                              # 0x25
	.word	108                             # 0x6c
	.word	115                             # 0x73
	.word	0                               # 0x0
	.size	.L.str.36, 28

	.type	.L.str.37,@object               # @.str.37
	.p2align	2, 0x0
.L.str.37:
	.word	119                             # 0x77
	.word	105                             # 0x69
	.word	100                             # 0x64
	.word	101                             # 0x65
	.word	0                               # 0x0
	.size	.L.str.37, 20

	.type	.L.str.38,@object               # @.str.38
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.38:
	.asciz	"%d %ls\n"
	.size	.L.str.38, 8

	.type	.L.str.39,@object               # @.str.39
.L.str.39:
	.asciz	"%s "
	.size	.L.str.39, 4

	.type	.L.str.40,@object               # @.str.40
.L.str.40:
	.asciz	"xaxbx"
	.size	.L.str.40, 6

	.type	.L.str.41,@object               # @.str.41
.L.str.41:
	.asciz	"%d %d %d\n"
	.size	.L.str.41, 10

	.type	closed,@object                  # @closed
	.section	.sbss,"aw",@nobits
	.p2align	2, 0x0
closed:
	.word	0                               # 0x0
	.size	closed, 4

	.type	.L.str.42,@object               # @.str.42
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.42:
	.asciz	"into the file"
	.size	.L.str.42, 14

	.type	.L.str.43,@object               # @.str.43
.L.str.43:
	.asciz	" and more"
	.size	.L.str.43, 10

	.type	left,@object                    # @left
	.section	.sdata,"aw",@progbits
	.p2align	2, 0x0
left:
	.word	5                               # 0x5
	.size	left, 4

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym give
	.addrsig_sym take
	.addrsig_sym end
