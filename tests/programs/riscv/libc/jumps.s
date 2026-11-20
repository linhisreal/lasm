	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_c2p0"
	.file	"jumps.c"
	.globl	climb                           # -- Begin function climb
	.p2align	1
	.type	climb,@function
climb:                                  # @climb
# %bb.0:
	addi	sp, sp, -96
	sw	ra, 92(sp)                      # 4-byte Folded Spill
	sw	s0, 88(sp)                      # 4-byte Folded Spill
	sw	s1, 84(sp)                      # 4-byte Folded Spill
	sw	s2, 80(sp)                      # 4-byte Folded Spill
	sw	s3, 76(sp)                      # 4-byte Folded Spill
	mv	s0, a1
	mv	s1, a0
	lui	a0, %hi(.L.str)
	addi	s2, a0, %lo(.L.str)
	addi	a0, sp, 12
	li	a1, 64
	mv	a2, s2
	mv	a3, s1
	call	snprintf
	lbu	a0, 12(sp)
	addi	a0, a0, -48
	call	__floatsidf
	lw	a2, 0(s0)
	lw	a3, 4(s0)
	mv	a4, a0
	mv	a5, a1
	mv	a0, a2
	mv	a1, a3
	mv	a2, a4
	mv	a3, a5
	call	__adddf3
	sw	a1, 4(s0)
	sw	a0, 0(s0)
	beqz	s1, .LBB0_3
# %bb.1:
	addi	s1, s1, -1
	li	s3, -1
.LBB0_2:                                # =>This Inner Loop Header: Depth=1
	addi	a0, sp, 12
	li	a1, 64
	mv	a2, s2
	mv	a3, s1
	call	snprintf
	lbu	a0, 12(sp)
	addi	a0, a0, -48
	call	__floatsidf
	lw	a2, 0(s0)
	lw	a3, 4(s0)
	mv	a4, a0
	mv	a5, a1
	mv	a0, a2
	mv	a1, a3
	mv	a2, a4
	mv	a3, a5
	call	__adddf3
	sw	a1, 4(s0)
	addi	s1, s1, -1
	sw	a0, 0(s0)
	bne	s1, s3, .LBB0_2
.LBB0_3:
	lui	a0, %hi(outer)
	addi	a0, a0, %lo(outer)
	li	a1, 42
	call	longjmp
.Lfunc_end0:
	.size	climb, .Lfunc_end0-climb
                                        # -- End function
	.globl	keep                            # -- Begin function keep
	.p2align	1
	.type	keep,@function
keep:                                   # @keep
# %bb.0:
	addi	sp, sp, -64
	sw	ra, 60(sp)                      # 4-byte Folded Spill
	sw	s0, 56(sp)                      # 4-byte Folded Spill
	sw	s1, 52(sp)                      # 4-byte Folded Spill
	sw	s2, 48(sp)                      # 4-byte Folded Spill
	sw	s3, 44(sp)                      # 4-byte Folded Spill
	sw	s4, 40(sp)                      # 4-byte Folded Spill
	sw	s5, 36(sp)                      # 4-byte Folded Spill
	sw	s6, 32(sp)                      # 4-byte Folded Spill
	sw	s7, 28(sp)                      # 4-byte Folded Spill
	sw	s8, 24(sp)                      # 4-byte Folded Spill
	sw	s9, 20(sp)                      # 4-byte Folded Spill
	sw	s10, 16(sp)                     # 4-byte Folded Spill
	sw	s11, 12(sp)                     # 4-byte Folded Spill
	mv	s7, a7
	mv	s6, a6
	mv	s5, a5
	mv	s4, a4
	mv	s3, a3
	mv	s2, a2
	mv	s1, a1
	mv	s0, a0
	sw	zero, 4(sp)
	sw	zero, 0(sp)
	lui	a0, %hi(outer)
	addi	a0, a0, %lo(outer)
	call	_setjmp
	beqz	a0, .LBB1_2
# %bb.1:
	lw	s8, 76(sp)
	lw	s9, 72(sp)
	lw	s10, 68(sp)
	lw	s11, 64(sp)
	mv	a2, s2
	mv	s2, a0
	mv	a0, a2
	mv	a1, s3
	mv	a3, s3
	call	__adddf3
	mv	a2, s0
	mv	a3, s1
	call	__adddf3
	mv	s3, a0
	mv	s1, a1
	lui	a3, 262272
	mv	a0, s4
	mv	a1, s5
	li	a2, 0
	call	__muldf3
	mv	a2, s3
	mv	a3, s1
	call	__adddf3
	mv	s1, a0
	mv	s3, a1
	lui	a3, 262400
	mv	a0, s6
	mv	a1, s7
	li	a2, 0
	call	__muldf3
	mv	a2, s1
	mv	a3, s3
	call	__adddf3
	mv	s0, a0
	mv	s1, a1
	slli	a0, s11, 2
	add	a0, a0, s11
	call	__floatsidf
	mv	a2, a0
	mv	a3, a1
	mv	a0, s0
	mv	a1, s1
	call	__adddf3
	mv	s0, a0
	mv	s1, a1
	li	a0, 6
	mul	a0, s10, a0
	call	__floatsidf
	mv	a2, a0
	mv	a3, a1
	mv	a0, s0
	mv	a1, s1
	call	__adddf3
	mv	s0, a0
	mv	s1, a1
	slli	a0, s9, 3
	sub	a0, a0, s9
	call	__floatsidf
	mv	a2, a0
	mv	a3, a1
	mv	a0, s0
	mv	a1, s1
	call	__adddf3
	mv	s0, a0
	mv	s1, a1
	slli	a0, s8, 3
	call	__floatsidf
	mv	a2, a0
	mv	a3, a1
	mv	a0, s0
	mv	a1, s1
	call	__adddf3
	mv	s0, a0
	mv	s1, a1
	mv	a0, s2
	call	__floatsidf
	mv	a2, a0
	mv	a3, a1
	mv	a0, s0
	mv	a1, s1
	call	__adddf3
	lw	a2, 0(sp)
	lw	a3, 4(sp)
	call	__adddf3
	lw	ra, 60(sp)                      # 4-byte Folded Reload
	lw	s0, 56(sp)                      # 4-byte Folded Reload
	lw	s1, 52(sp)                      # 4-byte Folded Reload
	lw	s2, 48(sp)                      # 4-byte Folded Reload
	lw	s3, 44(sp)                      # 4-byte Folded Reload
	lw	s4, 40(sp)                      # 4-byte Folded Reload
	lw	s5, 36(sp)                      # 4-byte Folded Reload
	lw	s6, 32(sp)                      # 4-byte Folded Reload
	lw	s7, 28(sp)                      # 4-byte Folded Reload
	lw	s8, 24(sp)                      # 4-byte Folded Reload
	lw	s9, 20(sp)                      # 4-byte Folded Reload
	lw	s10, 16(sp)                     # 4-byte Folded Reload
	lw	s11, 12(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 64
	ret
.LBB1_2:
	li	a0, 9
	mv	a1, sp
	call	climb
.Lfunc_end1:
	.size	keep, .Lfunc_end1-keep
                                        # -- End function
	.globl	fail                            # -- Begin function fail
	.p2align	1
	.type	fail,@function
fail:                                   # @fail
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	lui	a2, %hi(depth)
	lw	a3, %lo(depth)(a2)
	mv	a1, a0
	addi	a3, a3, 1
	li	a0, 2
	sw	a3, %lo(depth)(a2)
	blt	a0, a1, .LBB2_2
# %bb.1:
	lui	a0, %hi(inner)
	addi	a0, a0, %lo(inner)
	call	_longjmp
.LBB2_2:
	lui	a0, %hi(outer)
	addi	a0, a0, %lo(outer)
	call	longjmp
.Lfunc_end2:
	.size	fail, .Lfunc_end2-fail
                                        # -- End function
	.globl	leave                           # -- Begin function leave
	.p2align	1
	.type	leave,@function
leave:                                  # @leave
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	lui	a2, %hi(seen)
	lw	a3, %lo(seen)(a2)
	mv	a1, a0
	addi	a3, a3, 1
	sw	a3, %lo(seen)(a2)
	lui	a0, %hi(around)
	addi	a0, a0, %lo(around)
	call	siglongjmp
.Lfunc_end3:
	.size	leave, .Lfunc_end3-leave
                                        # -- End function
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -48
	sw	ra, 44(sp)                      # 4-byte Folded Spill
	sw	s0, 40(sp)                      # 4-byte Folded Spill
	sw	s1, 36(sp)                      # 4-byte Folded Spill
	sw	s2, 32(sp)                      # 4-byte Folded Spill
	mv	a0, sp
	li	s0, 0
	li	a1, 8
	sw	a1, 12(a0)
	li	a1, 7
	sw	a1, 8(a0)
	li	a1, 6
	sw	a1, 4(a0)
	li	s2, 5
	lui	a1, 262016
	lui	a3, 262208
	lui	a5, 262336
	lui	a7, 262432
	sw	s2, 0(a0)
	li	a0, 0
	li	a2, 0
	li	a4, 0
	li	a6, 0
	call	keep
	mv	a2, a0
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	mv	a3, a1
	call	printf
	sw	zero, 28(sp)
	lui	a0, %hi(outer)
	addi	s0, a0, %lo(outer)
	mv	a0, s0
	call	setjmp
	mv	s1, a0
	lui	a0, %hi(.L.str.2)
	addi	a0, a0, %lo(.L.str.2)
	mv	a1, s1
	call	printf
	blt	s1, s2, .LBB4_6
# %bb.1:
	sw	zero, 24(sp)
	mv	a0, s0
	call	setjmp
	lw	a1, 24(sp)
	addi	a2, a1, 1
	sw	a2, 24(sp)
	beqz	a1, .LBB4_7
# %bb.2:
	lw	a2, 24(sp)
	lui	a1, %hi(depth)
	lw	a3, %lo(depth)(a1)
	mv	a1, a0
	lui	a0, %hi(.L.str.4)
	addi	a0, a0, %lo(.L.str.4)
	call	printf
	lui	a0, %hi(leave)
	addi	a1, a0, %lo(leave)
	li	a0, 10
	call	signal
	lui	a0, %hi(around)
	addi	s0, a0, %lo(around)
	li	a1, 1
	mv	a0, s0
	call	__sigsetjmp
	lui	s1, %hi(seen)
	lw	a2, %lo(seen)(s1)
	mv	a1, a0
	lui	a0, %hi(.L.str.5)
	addi	a0, a0, %lo(.L.str.5)
	call	printf
	lw	a0, %lo(seen)(s1)
	li	a1, 2
	blt	a1, a0, .LBB4_4
# %bb.3:
	li	a0, 10
	call	raise
.LBB4_4:
	li	a1, 0
	mv	a0, s0
	call	__sigsetjmp
	beqz	a0, .LBB4_8
# %bb.5:
	lui	a0, %hi(.L.str.6)
	addi	a0, a0, %lo(.L.str.6)
	call	puts
	li	a0, 0
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	lw	s0, 40(sp)                      # 4-byte Folded Reload
	lw	s1, 36(sp)                      # 4-byte Folded Reload
	lw	s2, 32(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.LBB4_6:
	lui	a0, %hi(inner)
	addi	a0, a0, %lo(inner)
	call	_setjmp
	lw	a1, 28(sp)
	addi	a1, a1, 1
	sw	a1, 28(sp)
	lw	a2, 28(sp)
	mv	a1, a0
	lui	a0, %hi(.L.str.3)
	addi	a0, a0, %lo(.L.str.3)
	call	printf
	lw	a0, 28(sp)
	call	fail
.LBB4_7:
	lui	a0, %hi(outer)
	addi	a0, a0, %lo(outer)
	call	longjmp
.LBB4_8:
	lui	a0, %hi(around)
	addi	a0, a0, %lo(around)
	li	a1, 7
	call	__longjmp_chk
.Lfunc_end4:
	.size	main, .Lfunc_end4-main
                                        # -- End function
	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"%d"
	.size	.L.str, 3

	.type	outer,@object                   # @outer
	.bss
	.globl	outer
	.p2align	3, 0x0
outer:
	.zero	512
	.size	outer, 512

	.type	depth,@object                   # @depth
	.section	.sbss,"aw",@nobits
	.globl	depth
	.p2align	2, 0x0
depth:
	.word	0                               # 0x0
	.size	depth, 4

	.type	inner,@object                   # @inner
	.bss
	.globl	inner
	.p2align	3, 0x0
inner:
	.zero	512
	.size	inner, 512

	.type	seen,@object                    # @seen
	.section	.sbss,"aw",@nobits
	.globl	seen
	.p2align	2, 0x0
seen:
	.word	0                               # 0x0
	.size	seen, 4

	.type	around,@object                  # @around
	.bss
	.globl	around
	.p2align	3, 0x0
around:
	.zero	512
	.size	around, 512

	.type	.L.str.1,@object                # @.str.1
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.1:
	.asciz	"%g\n"
	.size	.L.str.1, 4

	.type	.L.str.2,@object                # @.str.2
.L.str.2:
	.asciz	"outer %d\n"
	.size	.L.str.2, 10

	.type	.L.str.3,@object                # @.str.3
.L.str.3:
	.asciz	"  inner %d turn %d\n"
	.size	.L.str.3, 20

	.type	.L.str.4,@object                # @.str.4
.L.str.4:
	.asciz	"%d %d %d\n"
	.size	.L.str.4, 10

	.type	.L.str.5,@object                # @.str.5
.L.str.5:
	.asciz	"signal %d seen %d\n"
	.size	.L.str.5, 19

	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"done"
	.size	.L.str.6, 5

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym leave
	.addrsig_sym outer
	.addrsig_sym inner
	.addrsig_sym seen
	.addrsig_sym around
