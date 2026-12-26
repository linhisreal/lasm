# exit: 0
	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"late.cpp"
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	sw	s1, 4(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	lui	a0, %hi(_ZL3onePv)
	addi	s1, a0, %lo(_ZL3onePv)
	mv	a0, sp
	li	a1, 0
	mv	a2, s1
	li	a3, 0
	call	pthread_create
	lw	a0, 0(sp)
	li	a1, 0
	call	pthread_join
	mv	a0, sp
	li	a3, 1
	li	s0, 1
	li	a1, 0
	mv	a2, s1
	call	pthread_create
	lw	a0, 0(sp)
	li	a1, 0
	call	pthread_join
	mv	a0, sp
	li	a3, 2
	li	a1, 0
	mv	a2, s1
	call	pthread_create
	lw	a0, 0(sp)
	li	a1, 0
	call	pthread_join
	mv	a0, sp
	li	a3, 3
	li	a1, 0
	mv	a2, s1
	call	pthread_create
	lw	a0, 0(sp)
	li	a1, 0
	call	pthread_join
	mv	a0, sp
	li	a3, 4
	li	a1, 0
	mv	a2, s1
	call	pthread_create
	lw	a0, 0(sp)
	li	a1, 0
	call	pthread_join
	call	fork
	beqz	a0, .LBB0_6
# %bb.1:
	li	a0, 0
	call	wait
	call	fork
	beqz	a0, .LBB0_10
# %bb.2:
	li	a0, 0
	call	wait
	call	fork
	beqz	a0, .LBB0_7
# %bb.3:
	li	a0, 0
	call	wait
	call	fork
	beqz	a0, .LBB0_8
# %bb.4:
	li	a0, 0
	call	wait
	call	fork
	beqz	a0, .LBB0_9
# %bb.5:
	li	a0, 0
	call	wait
	li	a0, 0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB0_6:
	li	s0, 0
	j	.LBB0_10
.LBB0_7:
	li	s0, 2
	j	.LBB0_10
.LBB0_8:
	li	s0, 3
	j	.LBB0_10
.LBB0_9:
	li	s0, 4
.LBB0_10:
	mv	a0, s0
	call	_ZL3onePv
	li	a0, 0
	call	_exit
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL3onePv
	.type	_ZL3onePv,@function
_ZL3onePv:                              # @_ZL3onePv
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -144
	.cfi_def_cfa_offset 144
	sw	ra, 140(sp)                     # 4-byte Folded Spill
	sw	s0, 136(sp)                     # 4-byte Folded Spill
	sw	s1, 132(sp)                     # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	mv	s0, a0
	addi	a0, sp, 68
	li	a2, 64
	addi	s1, sp, 68
	li	a1, 0
	call	memset
	sw	s1, 64(sp)
	li	a0, 63
	li	a1, 4
	sw	a0, 60(sp)
	bltu	a1, s0, .LBB1_13
# %bb.1:
	slli	s0, s0, 2
	lui	a0, %hi(.LJTI1_0)
	addi	a0, a0, %lo(.LJTI1_0)
	add	a0, a0, s0
	lw	a0, 0(a0)
	jr	a0
.LBB1_2:
	sw	zero, 4(sp)
	sw	zero, 0(sp)
	li	a0, 3
	li	a1, 0
	call	eventfd
	mv	a1, sp
	call	eventfd_read
	lw	a1, 0(sp)
	lui	a0, %hi(.L.str)
	addi	a0, a0, %lo(.L.str)
	call	printf
	j	.LBB1_13
.LBB1_3:
	lui	a0, %hi(.L.str.14)
	addi	a0, a0, %lo(.L.str.14)
	lui	a1, %hi(.L.str.15)
	addi	a1, a1, %lo(.L.str.15)
	call	popen
	beqz	a0, .LBB1_13
# %bb.4:
	mv	s0, a0
	addi	a0, sp, 68
	li	a1, 60
	mv	a2, s0
	call	fgets
	beqz	a0, .LBB1_6
# %bb.5:
	lui	a0, %hi(.L.str.16)
	addi	a0, a0, %lo(.L.str.16)
	addi	a1, sp, 68
	call	printf
.LBB1_6:
	mv	a0, s0
	call	pclose
	j	.LBB1_13
.LBB1_7:
	lui	a0, %hi(.L.str.5)
	addi	a1, a0, %lo(.L.str.5)
	li	a0, 6
	call	setlocale
	beqz	a0, .LBB1_11
# %bb.8:
	lui	a0, %hi(.L.str.6)
	addi	a1, a0, %lo(.L.str.6)
	j	.LBB1_12
.LBB1_9:
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
	lui	a1, %hi(.L.str.12)
	addi	a1, a1, %lo(.L.str.12)
	li	a2, 1
	call	setenv
	call	tzset
	sw	zero, 52(sp)
	sw	zero, 48(sp)
	addi	a0, sp, 48
	mv	a1, sp
	call	localtime_r
	lw	a1, 8(sp)
	lui	a0, %hi(.L.str.13)
	addi	a0, a0, %lo(.L.str.13)
	call	printf
	j	.LBB1_13
.LBB1_10:
	lui	a0, 2088
	addi	a0, a0, 483
	sw	a0, 0(sp)
	mv	a0, sp
	sw	a0, 48(sp)
	li	a0, 3
	sw	a0, 56(sp)
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	lui	a1, %hi(.L.str.2)
	addi	a1, a1, %lo(.L.str.2)
	call	iconv_open
	addi	a1, sp, 48
	addi	a2, sp, 56
	addi	a3, sp, 64
	addi	a4, sp, 60
	call	iconv
	lbu	a1, 68(sp)
	lbu	a2, 69(sp)
	lui	a0, %hi(.L.str.3)
	addi	a0, a0, %lo(.L.str.3)
	call	printf
	j	.LBB1_13
.LBB1_11:
	lui	a0, %hi(.L.str.7)
	addi	a1, a0, %lo(.L.str.7)
.LBB1_12:
	lui	a0, %hi(.L.str.4)
	addi	a0, a0, %lo(.L.str.4)
	call	printf
	lui	a0, %hi(.L.str.9)
	addi	a0, a0, %lo(.L.str.9)
	lui	a1, %hi(.L.str.10)
	addi	a1, a1, %lo(.L.str.10)
	call	strcoll
	srli	a4, a0, 31
	lui	a0, %hi(.L.str.8)
	addi	a0, a0, %lo(.L.str.8)
	lui	a3, 262016
	li	a2, 0
	call	printf
.LBB1_13:
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	li	a0, 0
	lw	ra, 140(sp)                     # 4-byte Folded Reload
	lw	s0, 136(sp)                     # 4-byte Folded Reload
	lw	s1, 132(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 144
	ret
.Lfunc_end1:
	.size	_ZL3onePv, .Lfunc_end1-_ZL3onePv
	.cfi_endproc
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
.LJTI1_0:
	.word	.LBB1_2
	.word	.LBB1_10
	.word	.LBB1_7
	.word	.LBB1_9
	.word	.LBB1_3
                                        # -- End function
	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"event %d\n"
	.size	.L.str, 10

	.type	.L.str.1,@object                # @.str.1
.L.str.1:
	.asciz	"SHIFT_JIS"
	.size	.L.str.1, 10

	.type	.L.str.2,@object                # @.str.2
.L.str.2:
	.asciz	"UTF-8"
	.size	.L.str.2, 6

	.type	.L.str.3,@object                # @.str.3
.L.str.3:
	.asciz	"iconv %02x%02x\n"
	.size	.L.str.3, 16

	.type	.L.str.4,@object                # @.str.4
.L.str.4:
	.asciz	"locale %s\n"
	.size	.L.str.4, 11

	.type	.L.str.5,@object                # @.str.5
.L.str.5:
	.asciz	"de_DE.UTF-8"
	.size	.L.str.5, 12

	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"ok"
	.size	.L.str.6, 3

	.type	.L.str.7,@object                # @.str.7
.L.str.7:
	.asciz	"no"
	.size	.L.str.7, 3

	.type	.L.str.8,@object                # @.str.8
.L.str.8:
	.asciz	"%.2f %d\n"
	.size	.L.str.8, 9

	.type	.L.str.9,@object                # @.str.9
.L.str.9:
	.asciz	"a"
	.size	.L.str.9, 2

	.type	.L.str.10,@object               # @.str.10
.L.str.10:
	.asciz	"B"
	.size	.L.str.10, 2

	.type	.L.str.11,@object               # @.str.11
.L.str.11:
	.asciz	"TZ"
	.size	.L.str.11, 3

	.type	.L.str.12,@object               # @.str.12
.L.str.12:
	.asciz	"Asia/Tokyo"
	.size	.L.str.12, 11

	.type	.L.str.13,@object               # @.str.13
.L.str.13:
	.asciz	"hour %d\n"
	.size	.L.str.13, 9

	.type	.L.str.14,@object               # @.str.14
.L.str.14:
	.asciz	"echo hi | sed s/h/H/"
	.size	.L.str.14, 21

	.type	.L.str.15,@object               # @.str.15
.L.str.15:
	.asciz	"r"
	.size	.L.str.15, 2

	.type	.L.str.16,@object               # @.str.16
.L.str.16:
	.asciz	"pipe %s"
	.size	.L.str.16, 8

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym _ZL3onePv
