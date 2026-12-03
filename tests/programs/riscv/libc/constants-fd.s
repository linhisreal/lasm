	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"constants.cpp"
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	lui	a0, %hi(_ZL6caughti)
	addi	a1, a0, %lo(_ZL6caughti)
	li	a0, 11
	call	signal
	lui	a0, %hi(_ZL5table)
	addi	a0, a0, %lo(_ZL5table)
	sw	a0, 20(sp)
	lui	a0, %hi(_ZL4kept)
	addi	a0, a0, %lo(_ZL4kept)
	sw	a0, 16(sp)
	lui	a0, %hi(.L.str)
	addi	a0, a0, %lo(.L.str)
	sw	a0, 12(sp)
	addi	a0, sp, 20
	call	_ZL7attemptIZ4mainE3$_0EvPKcT_
	addi	a0, sp, 12
	call	_ZL7attemptIZ4mainE3$_1EvPKcT_
	addi	a0, sp, 20
	addi	a1, sp, 16
	call	_ZL7attemptIZ4mainE3$_2EvPKcT_
	addi	a0, sp, 16
	addi	a1, sp, 20
	call	_ZL7attemptIZ4mainE3$_3EvPKcT_
	lw	a0, 20(sp)
	lw	a1, 8(a0)
	lw	a2, 12(sp)
	lw	a0, 16(sp)
	lw	a3, 8(a0)
	lui	a0, %hi(.L.str.5)
	addi	a0, a0, %lo(.L.str.5)
	call	printf
	lw	a0, 20(sp)
	lui	a1, 1
	li	a2, 3
	call	mprotect
	mv	a1, a0
	lui	a0, %hi(.L.str.6)
	addi	s0, a0, %lo(.L.str.6)
	mv	a0, s0
	call	printf
	lui	a0, %hi(_ZL5other)
	addi	a0, a0, %lo(_ZL5other)
	sw	a0, 8(sp)
	addi	a0, sp, 20
	call	_ZL7attemptIZ4mainE3$_4EvPKcT_
	addi	a0, sp, 8
	call	_ZL7attemptIZ4mainE3$_5EvPKcT_
	lw	a0, 20(sp)
	lw	a1, 8(a0)
	lw	a0, 8(sp)
	lw	a2, 4(a0)
	lui	a0, %hi(.L.str.8)
	addi	a0, a0, %lo(.L.str.8)
	call	printf
	lw	a0, 20(sp)
	lui	a1, 1
	li	a2, 1
	call	mprotect
	mv	a1, a0
	mv	a0, s0
	call	printf
	addi	a0, sp, 20
	call	_ZL7attemptIZ4mainE3$_6EvPKcT_
	li	a0, 0
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL6caughti
	.type	_ZL6caughti,@function
_ZL6caughti:                            # @_ZL6caughti
# %bb.0:
	lui	a0, %hi(_ZL4back)
	addi	a0, a0, %lo(_ZL4back)
	li	a1, 1
	call	siglongjmp
.Lfunc_end1:
	.size	_ZL6caughti, .Lfunc_end1-_ZL6caughti
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL7attemptIZ4mainE3$_0EvPKcT_
	.type	_ZL7attemptIZ4mainE3$_0EvPKcT_,@function
_ZL7attemptIZ4mainE3$_0EvPKcT_:         # @"_ZL7attemptIZ4mainE3$_0EvPKcT_"
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	mv	s0, a0
	lui	a0, %hi(_ZL4back)
	addi	a0, a0, %lo(_ZL4back)
	li	a1, 1
	call	__sigsetjmp
	beqz	a0, .LBB2_2
# %bb.1:
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB2_3
.LBB2_2:
	lw	a0, 0(s0)
	li	a1, 9
	lui	a2, %hi(.L.str.11)
	addi	a2, a2, %lo(.L.str.11)
	sw	a1, 8(a0)
	mv	a0, a2
.LBB2_3:
	lui	a1, %hi(.L.str.1)
	addi	a1, a1, %lo(.L.str.1)
	call	printf
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end2:
	.size	_ZL7attemptIZ4mainE3$_0EvPKcT_, .Lfunc_end2-_ZL7attemptIZ4mainE3$_0EvPKcT_
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL7attemptIZ4mainE3$_1EvPKcT_
	.type	_ZL7attemptIZ4mainE3$_1EvPKcT_,@function
_ZL7attemptIZ4mainE3$_1EvPKcT_:         # @"_ZL7attemptIZ4mainE3$_1EvPKcT_"
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	mv	s0, a0
	lui	a0, %hi(_ZL4back)
	addi	a0, a0, %lo(_ZL4back)
	li	a1, 1
	call	__sigsetjmp
	beqz	a0, .LBB3_2
# %bb.1:
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB3_3
.LBB3_2:
	lw	a0, 0(s0)
	li	a1, 87
	lui	a2, %hi(.L.str.11)
	addi	a2, a2, %lo(.L.str.11)
	sb	a1, 0(a0)
	mv	a0, a2
.LBB3_3:
	lui	a1, %hi(.L.str.2)
	addi	a1, a1, %lo(.L.str.2)
	call	printf
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end3:
	.size	_ZL7attemptIZ4mainE3$_1EvPKcT_, .Lfunc_end3-_ZL7attemptIZ4mainE3$_1EvPKcT_
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL7attemptIZ4mainE3$_2EvPKcT_
	.type	_ZL7attemptIZ4mainE3$_2EvPKcT_,@function
_ZL7attemptIZ4mainE3$_2EvPKcT_:         # @"_ZL7attemptIZ4mainE3$_2EvPKcT_"
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	sw	s1, 4(sp)                       # 4-byte Folded Spill
	mv	s1, a1
	mv	s0, a0
	lui	a0, %hi(_ZL4back)
	addi	a0, a0, %lo(_ZL4back)
	li	a1, 1
	call	__sigsetjmp
	beqz	a0, .LBB4_2
# %bb.1:
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB4_3
.LBB4_2:
	lw	a0, 0(s0)
	lw	a1, 0(s1)
	lw	a2, 12(a1)
	sw	a2, 12(a0)
	lw	a2, 8(a1)
	sw	a2, 8(a0)
	lw	a2, 4(a1)
	sw	a2, 4(a0)
	lw	a1, 0(a1)
	lui	a2, %hi(.L.str.11)
	addi	a2, a2, %lo(.L.str.11)
	sw	a1, 0(a0)
	mv	a0, a2
.LBB4_3:
	lui	a1, %hi(.L.str.3)
	addi	a1, a1, %lo(.L.str.3)
	call	printf
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end4:
	.size	_ZL7attemptIZ4mainE3$_2EvPKcT_, .Lfunc_end4-_ZL7attemptIZ4mainE3$_2EvPKcT_
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL7attemptIZ4mainE3$_3EvPKcT_
	.type	_ZL7attemptIZ4mainE3$_3EvPKcT_,@function
_ZL7attemptIZ4mainE3$_3EvPKcT_:         # @"_ZL7attemptIZ4mainE3$_3EvPKcT_"
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	sw	s1, 4(sp)                       # 4-byte Folded Spill
	mv	s1, a1
	mv	s0, a0
	lui	a0, %hi(_ZL4back)
	addi	a0, a0, %lo(_ZL4back)
	li	a1, 1
	call	__sigsetjmp
	beqz	a0, .LBB5_2
# %bb.1:
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB5_3
.LBB5_2:
	lw	a0, 0(s1)
	lw	a0, 8(a0)
	lw	a1, 0(s0)
	lw	a2, 8(a1)
	add	a0, a0, a2
	lui	a2, %hi(.L.str.11)
	addi	a2, a2, %lo(.L.str.11)
	sw	a0, 8(a1)
	mv	a0, a2
.LBB5_3:
	lui	a1, %hi(.L.str.4)
	addi	a1, a1, %lo(.L.str.4)
	call	printf
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end5:
	.size	_ZL7attemptIZ4mainE3$_3EvPKcT_, .Lfunc_end5-_ZL7attemptIZ4mainE3$_3EvPKcT_
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL7attemptIZ4mainE3$_4EvPKcT_
	.type	_ZL7attemptIZ4mainE3$_4EvPKcT_,@function
_ZL7attemptIZ4mainE3$_4EvPKcT_:         # @"_ZL7attemptIZ4mainE3$_4EvPKcT_"
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	mv	s0, a0
	lui	a0, %hi(_ZL4back)
	addi	a0, a0, %lo(_ZL4back)
	li	a1, 1
	call	__sigsetjmp
	beqz	a0, .LBB6_2
# %bb.1:
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB6_3
.LBB6_2:
	lw	a0, 0(s0)
	li	a1, 9
	lui	a2, %hi(.L.str.11)
	addi	a2, a2, %lo(.L.str.11)
	sw	a1, 8(a0)
	mv	a0, a2
.LBB6_3:
	lui	a1, %hi(.L.str.1)
	addi	a1, a1, %lo(.L.str.1)
	call	printf
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end6:
	.size	_ZL7attemptIZ4mainE3$_4EvPKcT_, .Lfunc_end6-_ZL7attemptIZ4mainE3$_4EvPKcT_
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL7attemptIZ4mainE3$_5EvPKcT_
	.type	_ZL7attemptIZ4mainE3$_5EvPKcT_,@function
_ZL7attemptIZ4mainE3$_5EvPKcT_:         # @"_ZL7attemptIZ4mainE3$_5EvPKcT_"
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	mv	s0, a0
	lui	a0, %hi(_ZL4back)
	addi	a0, a0, %lo(_ZL4back)
	li	a1, 1
	call	__sigsetjmp
	beqz	a0, .LBB7_2
# %bb.1:
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB7_3
.LBB7_2:
	lw	a0, 0(s0)
	li	a1, 9
	lui	a2, %hi(.L.str.11)
	addi	a2, a2, %lo(.L.str.11)
	sw	a1, 4(a0)
	mv	a0, a2
.LBB7_3:
	lui	a1, %hi(.L.str.7)
	addi	a1, a1, %lo(.L.str.7)
	call	printf
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end7:
	.size	_ZL7attemptIZ4mainE3$_5EvPKcT_, .Lfunc_end7-_ZL7attemptIZ4mainE3$_5EvPKcT_
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL7attemptIZ4mainE3$_6EvPKcT_
	.type	_ZL7attemptIZ4mainE3$_6EvPKcT_,@function
_ZL7attemptIZ4mainE3$_6EvPKcT_:         # @"_ZL7attemptIZ4mainE3$_6EvPKcT_"
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	mv	s0, a0
	lui	a0, %hi(_ZL4back)
	addi	a0, a0, %lo(_ZL4back)
	li	a1, 1
	call	__sigsetjmp
	beqz	a0, .LBB8_2
# %bb.1:
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	j	.LBB8_3
.LBB8_2:
	lw	a0, 0(s0)
	li	a1, 10
	lui	a2, %hi(.L.str.11)
	addi	a2, a2, %lo(.L.str.11)
	sw	a1, 8(a0)
	mv	a0, a2
.LBB8_3:
	lui	a1, %hi(.L.str.1)
	addi	a1, a1, %lo(.L.str.1)
	call	printf
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end8:
	.size	_ZL7attemptIZ4mainE3$_6EvPKcT_, .Lfunc_end8-_ZL7attemptIZ4mainE3$_6EvPKcT_
                                        # -- End function
	.type	_ZL4kept,@object                # @_ZL4kept
	.data
	.p2align	2, 0x0
_ZL4kept:
	.word	5                               # 0x5
	.word	6                               # 0x6
	.word	7                               # 0x7
	.word	8                               # 0x8
	.size	_ZL4kept, 16

	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"words"
	.size	.L.str, 6

	.type	.L.str.1,@object                # @.str.1
.L.str.1:
	.asciz	"table"
	.size	.L.str.1, 6

	.type	.L.str.2,@object                # @.str.2
.L.str.2:
	.asciz	"text"
	.size	.L.str.2, 5

	.type	.L.str.3,@object                # @.str.3
.L.str.3:
	.asciz	"memcpy"
	.size	.L.str.3, 7

	.type	.L.str.4,@object                # @.str.4
.L.str.4:
	.asciz	"data"
	.size	.L.str.4, 5

	.type	.L.str.5,@object                # @.str.5
.L.str.5:
	.asciz	"%d %s %d\n"
	.size	.L.str.5, 10

	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"%d\n"
	.size	.L.str.6, 4

	.type	.L.str.7,@object                # @.str.7
.L.str.7:
	.asciz	"other"
	.size	.L.str.7, 6

	.type	.L.str.8,@object                # @.str.8
.L.str.8:
	.asciz	"%d %d\n"
	.size	.L.str.8, 7

	.type	_ZL4back,@object                # @_ZL4back
	.local	_ZL4back
	.comm	_ZL4back,392,8
	.type	_ZL5table,@object               # @_ZL5table
	.section	.rodata,"a",@progbits
	.p2align	12, 0x0
_ZL5table:
	.word	1                               # 0x1
	.word	2                               # 0x2
	.word	3                               # 0x3
	.word	4                               # 0x4
	.zero	4080
	.size	_ZL5table, 4096

	.type	_ZL5other,@object               # @_ZL5other
	.p2align	12, 0x0
_ZL5other:
	.word	10                              # 0xa
	.word	20                              # 0x14
	.zero	4088
	.size	_ZL5other, 4096

	.type	.L.str.11,@object               # @.str.11
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.11:
	.asciz	"%s: written\n"
	.size	.L.str.11, 13

	.type	.L.str.12,@object               # @.str.12
.L.str.12:
	.asciz	"%s: fault\n"
	.size	.L.str.12, 11

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym _ZL6caughti
	.addrsig_sym _ZL4kept
	.addrsig_sym _ZL4back
	.addrsig_sym _ZL5table
	.addrsig_sym _ZL5other
