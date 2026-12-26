	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_c2p0"
	.file	"coverage.c"
	.globl	never                           # -- Begin function never
	.p2align	1
	.type	never,@function
never:                                  # @never
# %bb.0:
	lui	a1, %hi(__llvm_gcov_ctr)
	lw	a2, %lo(__llvm_gcov_ctr)(a1)
	lw	a3, %lo(__llvm_gcov_ctr+4)(a1)
	addi	a2, a2, 1
	seqz	a4, a2
	add	a3, a3, a4
	sw	a2, %lo(__llvm_gcov_ctr)(a1)
	slli	a0, a0, 1
	sw	a3, %lo(__llvm_gcov_ctr+4)(a1)
	ret
.Lfunc_end0:
	.size	never, .Lfunc_end0-never
                                        # -- End function
	.globl	count                           # -- Begin function count
	.p2align	1
	.type	count,@function
count:                                  # @count
# %bb.0:
	li	a1, 3
	bge	a1, a0, .LBB1_2
# %bb.1:
	lui	a0, %hi(__llvm_gcov_ctr.4)
	lw	a1, %lo(__llvm_gcov_ctr.4)(a0)
	lw	a2, %lo(__llvm_gcov_ctr.4+4)(a0)
	addi	a1, a1, 1
	seqz	a3, a1
	add	a2, a2, a3
	sw	a1, %lo(__llvm_gcov_ctr.4)(a0)
	sw	a2, %lo(__llvm_gcov_ctr.4+4)(a0)
	li	a0, 1
	ret
.LBB1_2:
	addi	sp, sp, -32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	sw	s2, 16(sp)                      # 4-byte Folded Spill
	sw	s3, 12(sp)                      # 4-byte Folded Spill
	sw	s4, 8(sp)                       # 4-byte Folded Spill
	sw	s5, 4(sp)                       # 4-byte Folded Spill
	mv	s5, a0
	blez	a0, .LBB1_7
# %bb.3:
	li	s3, 1
	lui	s4, %hi(__llvm_gcov_ctr.4)
	lui	a0, %hi(.Lstr)
	addi	s2, a0, %lo(.Lstr)
	addi	s1, s4, %lo(__llvm_gcov_ctr.4)
	li	s0, 1
	j	.LBB1_5
.LBB1_4:                                #   in Loop: Header=BB1_5 Depth=1
	lw	a0, 16(s1)
	lw	a1, 20(s1)
	addi	a0, a0, 1
	seqz	a2, a0
	add	a1, a1, a2
	sw	a0, 16(s1)
	addi	s0, s0, -1
	add	a0, s5, s0
	sw	a1, 20(s1)
	beq	a0, s3, .LBB1_7
.LBB1_5:                                # =>This Inner Loop Header: Depth=1
	bnez	s0, .LBB1_4
# %bb.6:                                #   in Loop: Header=BB1_5 Depth=1
	lw	a0, %lo(__llvm_gcov_ctr.4+8)(s4)
	lw	a1, %lo(__llvm_gcov_ctr.4+12)(s4)
	addi	a0, a0, 1
	seqz	a2, a0
	add	a1, a1, a2
	sw	a0, %lo(__llvm_gcov_ctr.4+8)(s4)
	sw	a1, %lo(__llvm_gcov_ctr.4+12)(s4)
	mv	a0, s2
	call	puts
	j	.LBB1_4
.LBB1_7:
	lui	a0, %hi(__llvm_gcov_ctr.4)
	addi	a1, a0, %lo(__llvm_gcov_ctr.4)
	lw	a2, 24(a1)
	lw	a3, 28(a1)
	li	a0, 0
	addi	a2, a2, 1
	seqz	a4, a2
	add	a3, a3, a4
	sw	a2, 24(a1)
	sw	a3, 28(a1)
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	lw	s5, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.Lfunc_end1:
	.size	count, .Lfunc_end1-count
                                        # -- End function
	.globl	show                            # -- Begin function show
	.p2align	1
	.type	show,@function
show:                                   # @show
# %bb.0:
	addi	sp, sp, -1072
	sw	ra, 1068(sp)                    # 4-byte Folded Spill
	sw	s0, 1064(sp)                    # 4-byte Folded Spill
	sw	s1, 1060(sp)                    # 4-byte Folded Spill
	sw	s2, 1056(sp)                    # 4-byte Folded Spill
	sw	s3, 1052(sp)                    # 4-byte Folded Spill
	sw	s4, 1048(sp)                    # 4-byte Folded Spill
	sw	s5, 1044(sp)                    # 4-byte Folded Spill
	sw	s6, 1040(sp)                    # 4-byte Folded Spill
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	li	a1, 0
	call	open
	mv	s1, a0
	addi	a1, sp, 16
	li	a2, 1024
	call	read
	mv	s0, a0
	mv	a0, s1
	call	close
	li	a0, 16
	blt	s0, a0, .LBB2_8
# %bb.1:
	srli	s3, s0, 2
	li	a0, 4
	blt	a0, s3, .LBB2_3
# %bb.2:
	li	s3, 4
.LBB2_3:
	li	s0, 3
	addi	s5, sp, 28
	lui	s4, %hi(__llvm_gcov_ctr.5)
	addi	s1, s4, %lo(__llvm_gcov_ctr.5)
	lui	a0, %hi(.L.str.2)
	addi	s2, a0, %lo(.L.str.2)
	li	s6, 15
	j	.LBB2_6
.LBB2_4:                                #   in Loop: Header=BB2_6 Depth=1
	lw	a0, 16(s1)
	lw	a1, 20(s1)
	addi	a0, a0, 1
	seqz	a3, a0
	add	a1, a1, a3
	sw	a0, 16(s1)
	sw	a1, 20(s1)
	mv	a0, s2
	mv	a1, s0
	call	printf
.LBB2_5:                                #   in Loop: Header=BB2_6 Depth=1
	lw	a0, 24(s1)
	lw	a1, 28(s1)
	addi	a0, a0, 1
	seqz	a2, a0
	add	a1, a1, a2
	sw	a0, 24(s1)
	sw	a1, 28(s1)
	addi	s0, s0, 1
	addi	s5, s5, 4
	beq	s3, s0, .LBB2_8
.LBB2_6:                                # =>This Inner Loop Header: Depth=1
	lw	a2, 0(s5)
	srli	a0, a2, 28
	beqz	a0, .LBB2_4
# %bb.7:                                #   in Loop: Header=BB2_6 Depth=1
	lw	a1, %lo(__llvm_gcov_ctr.5+8)(s4)
	lw	a3, %lo(__llvm_gcov_ctr.5+12)(s4)
	addi	a1, a1, 1
	seqz	a4, a1
	add	a3, a3, a4
	sw	a1, %lo(__llvm_gcov_ctr.5+8)(s4)
	sw	a3, %lo(__llvm_gcov_ctr.5+12)(s4)
	bgeu	a0, s6, .LBB2_4
	j	.LBB2_5
.LBB2_8:
	lui	a1, %hi(__llvm_gcov_ctr.5)
	lw	a0, %lo(__llvm_gcov_ctr.5)(a1)
	lw	a2, %lo(__llvm_gcov_ctr.5+4)(a1)
	addi	a0, a0, 1
	seqz	a3, a0
	add	a2, a2, a3
	sw	a0, %lo(__llvm_gcov_ctr.5)(a1)
	li	a0, 10
	sw	a2, %lo(__llvm_gcov_ctr.5+4)(a1)
	lw	ra, 1068(sp)                    # 4-byte Folded Reload
	lw	s0, 1064(sp)                    # 4-byte Folded Reload
	lw	s1, 1060(sp)                    # 4-byte Folded Reload
	lw	s2, 1056(sp)                    # 4-byte Folded Reload
	lw	s3, 1052(sp)                    # 4-byte Folded Reload
	lw	s4, 1048(sp)                    # 4-byte Folded Reload
	lw	s5, 1044(sp)                    # 4-byte Folded Reload
	lw	s6, 1040(sp)                    # 4-byte Folded Reload
	addi	sp, sp, 1072
	tail	putchar
.Lfunc_end2:
	.size	show, .Lfunc_end2-show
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
	sw	s3, 28(sp)                      # 4-byte Folded Spill
	sw	s4, 24(sp)                      # 4-byte Folded Spill
	sw	s5, 20(sp)                      # 4-byte Folded Spill
	sw	s6, 16(sp)                      # 4-byte Folded Spill
	sw	s7, 12(sp)                      # 4-byte Folded Spill
	sw	s8, 8(sp)                       # 4-byte Folded Spill
	sw	s9, 4(sp)                       # 4-byte Folded Spill
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	call	unlink
	li	s9, 0
	li	s4, 0
	li	s3, 3
	lui	s7, %hi(__llvm_gcov_ctr.4)
	lui	s5, %hi(__llvm_gcov_ctr.6)
	li	s6, 6
	addi	s1, s7, %lo(__llvm_gcov_ctr.4)
	lui	a0, %hi(.Lstr)
	addi	s2, a0, %lo(.Lstr)
	li	s8, 1
	j	.LBB3_3
.LBB3_1:                                #   in Loop: Header=BB3_3 Depth=1
	lw	a0, %lo(__llvm_gcov_ctr.4)(s7)
	lw	a1, %lo(__llvm_gcov_ctr.4+4)(s7)
	addi	a0, a0, 1
	seqz	a2, a0
	add	a1, a1, a2
	sw	a0, %lo(__llvm_gcov_ctr.4)(s7)
	sw	a1, %lo(__llvm_gcov_ctr.4+4)(s7)
	li	a0, 1
.LBB3_2:                                #   in Loop: Header=BB3_3 Depth=1
	lw	a1, %lo(__llvm_gcov_ctr.6+8)(s5)
	lw	a2, %lo(__llvm_gcov_ctr.6+12)(s5)
	add	s4, s4, a0
	addi	a1, a1, 1
	seqz	a0, a1
	add	a0, a0, a2
	sw	a1, %lo(__llvm_gcov_ctr.6+8)(s5)
	addi	s9, s9, 1
	sw	a0, %lo(__llvm_gcov_ctr.6+12)(s5)
	beq	s9, s6, .LBB3_10
.LBB3_3:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB3_7 Depth 2
	bltu	s3, s9, .LBB3_1
# %bb.4:                                #   in Loop: Header=BB3_3 Depth=1
	beqz	s9, .LBB3_9
# %bb.5:                                #   in Loop: Header=BB3_3 Depth=1
	li	s0, 1
	j	.LBB3_7
.LBB3_6:                                #   in Loop: Header=BB3_7 Depth=2
	lw	a0, 16(s1)
	lw	a1, 20(s1)
	addi	a0, a0, 1
	seqz	a2, a0
	add	a1, a1, a2
	sw	a0, 16(s1)
	addi	s0, s0, -1
	add	a0, s9, s0
	sw	a1, 20(s1)
	beq	a0, s8, .LBB3_9
.LBB3_7:                                #   Parent Loop BB3_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	bnez	s0, .LBB3_6
# %bb.8:                                #   in Loop: Header=BB3_7 Depth=2
	lw	a0, %lo(__llvm_gcov_ctr.4+8)(s7)
	lw	a1, %lo(__llvm_gcov_ctr.4+12)(s7)
	addi	a0, a0, 1
	seqz	a2, a0
	add	a1, a1, a2
	sw	a0, %lo(__llvm_gcov_ctr.4+8)(s7)
	sw	a1, %lo(__llvm_gcov_ctr.4+12)(s7)
	mv	a0, s2
	call	puts
	j	.LBB3_6
.LBB3_9:                                #   in Loop: Header=BB3_3 Depth=1
	lw	a1, 24(s1)
	lw	a2, 28(s1)
	li	a0, 0
	addi	a1, a1, 1
	seqz	a3, a1
	add	a2, a2, a3
	sw	a1, 24(s1)
	sw	a2, 28(s1)
	j	.LBB3_2
.LBB3_10:
	lui	a0, %hi(__llvm_gcov_ctr.6)
	lw	a1, %lo(__llvm_gcov_ctr.6)(a0)
	lw	a2, %lo(__llvm_gcov_ctr.6+4)(a0)
	addi	a1, a1, 1
	seqz	a3, a1
	add	a2, a2, a3
	sw	a1, %lo(__llvm_gcov_ctr.6)(a0)
	li	a1, 100
	sw	a2, %lo(__llvm_gcov_ctr.6+4)(a0)
	bgeu	a1, s4, .LBB3_12
# %bb.11:
	addi	a0, a0, %lo(__llvm_gcov_ctr.6)
	lw	a1, 16(a0)
	lw	a2, 20(a0)
	addi	a1, a1, 1
	seqz	a3, a1
	add	a2, a2, a3
	lui	a3, %hi(__llvm_gcov_ctr)
	lw	a4, %lo(__llvm_gcov_ctr)(a3)
	sw	a1, 16(a0)
	lw	a1, %lo(__llvm_gcov_ctr+4)(a3)
	sw	a2, 20(a0)
	addi	a4, a4, 1
	seqz	a0, a4
	add	a0, a0, a1
	sw	a4, %lo(__llvm_gcov_ctr)(a3)
	sw	a0, %lo(__llvm_gcov_ctr+4)(a3)
.LBB3_12:
	call	__gcov_dump
	call	show
	call	__gcov_reset
	lui	a0, %hi(__llvm_gcov_ctr.4)
	lw	a1, %lo(__llvm_gcov_ctr.4)(a0)
	lw	a2, %lo(__llvm_gcov_ctr.4+4)(a0)
	addi	a1, a1, 1
	seqz	a3, a1
	add	a2, a2, a3
	sw	a1, %lo(__llvm_gcov_ctr.4)(a0)
	sw	a2, %lo(__llvm_gcov_ctr.4+4)(a0)
	call	__gcov_dump
	call	show
	li	a0, 0
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	lw	s0, 40(sp)                      # 4-byte Folded Reload
	lw	s1, 36(sp)                      # 4-byte Folded Reload
	lw	s2, 32(sp)                      # 4-byte Folded Reload
	lw	s3, 28(sp)                      # 4-byte Folded Reload
	lw	s4, 24(sp)                      # 4-byte Folded Reload
	lw	s5, 20(sp)                      # 4-byte Folded Reload
	lw	s6, 16(sp)                      # 4-byte Folded Reload
	lw	s7, 12(sp)                      # 4-byte Folded Reload
	lw	s8, 8(sp)                       # 4-byte Folded Reload
	lw	s9, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.Lfunc_end3:
	.size	main, .Lfunc_end3-main
                                        # -- End function
	.p2align	1                               # -- Begin function __llvm_gcov_writeout
	.type	__llvm_gcov_writeout,@function
__llvm_gcov_writeout:                   # @__llvm_gcov_writeout
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	sw	s1, 4(sp)                       # 4-byte Folded Spill
	sw	s2, 0(sp)                       # 4-byte Folded Spill
	lui	a0, %hi(.L__unnamed_1)
	addi	a0, a0, %lo(.L__unnamed_1)
	lui	a1, 213764
	addi	a1, a1, -2006
	lui	a2, 264280
	addi	a2, a2, -952
	call	llvm_gcda_start_file
	lui	a0, %hi(__llvm_internal_gcov_emit_arcs_args.0)
	addi	a0, a0, %lo(__llvm_internal_gcov_emit_arcs_args.0)
	addi	s0, a0, 4
	lui	a1, %hi(__llvm_internal_gcov_emit_function_args.0+8)
	addi	s1, a1, %lo(__llvm_internal_gcov_emit_function_args.0+8)
	addi	s2, a0, 36
.LBB4_1:                                # =>This Inner Loop Header: Depth=1
	lw	a0, -8(s1)
	lw	a1, -4(s1)
	lw	a2, 0(s1)
	call	llvm_gcda_emit_function
	lw	a0, -4(s0)
	lw	a1, 0(s0)
	call	llvm_gcda_emit_arcs
	addi	s0, s0, 8
	addi	s1, s1, 12
	bne	s0, s2, .LBB4_1
# %bb.2:
	call	llvm_gcda_summary_info
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	lw	s2, 0(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	llvm_gcda_end_file
.Lfunc_end4:
	.size	__llvm_gcov_writeout, .Lfunc_end4-__llvm_gcov_writeout
                                        # -- End function
	.p2align	1                               # -- Begin function __llvm_gcov_reset
	.type	__llvm_gcov_reset,@function
__llvm_gcov_reset:                      # @__llvm_gcov_reset
# %bb.0:
	lui	a0, %hi(__llvm_gcov_ctr)
	sw	zero, %lo(__llvm_gcov_ctr+4)(a0)
	sw	zero, %lo(__llvm_gcov_ctr)(a0)
	lui	a0, %hi(__llvm_gcov_ctr.4)
	sw	zero, %lo(__llvm_gcov_ctr.4)(a0)
	sw	zero, %lo(__llvm_gcov_ctr.4+4)(a0)
	sw	zero, %lo(__llvm_gcov_ctr.4+8)(a0)
	sw	zero, %lo(__llvm_gcov_ctr.4+12)(a0)
	addi	a0, a0, %lo(__llvm_gcov_ctr.4)
	sw	zero, 16(a0)
	sw	zero, 20(a0)
	sw	zero, 24(a0)
	sw	zero, 28(a0)
	lui	a0, %hi(__llvm_gcov_ctr.5)
	sw	zero, %lo(__llvm_gcov_ctr.5)(a0)
	sw	zero, %lo(__llvm_gcov_ctr.5+4)(a0)
	sw	zero, %lo(__llvm_gcov_ctr.5+8)(a0)
	sw	zero, %lo(__llvm_gcov_ctr.5+12)(a0)
	addi	a0, a0, %lo(__llvm_gcov_ctr.5)
	sw	zero, 16(a0)
	sw	zero, 20(a0)
	sw	zero, 24(a0)
	sw	zero, 28(a0)
	lui	a0, %hi(__llvm_gcov_ctr.6)
	sw	zero, %lo(__llvm_gcov_ctr.6+12)(a0)
	sw	zero, %lo(__llvm_gcov_ctr.6+8)(a0)
	sw	zero, %lo(__llvm_gcov_ctr.6+4)(a0)
	sw	zero, %lo(__llvm_gcov_ctr.6)(a0)
	addi	a0, a0, %lo(__llvm_gcov_ctr.6)
	sw	zero, 20(a0)
	sw	zero, 16(a0)
	ret
.Lfunc_end5:
	.size	__llvm_gcov_reset, .Lfunc_end5-__llvm_gcov_reset
                                        # -- End function
	.p2align	1                               # -- Begin function __llvm_gcov_init
	.type	__llvm_gcov_init,@function
__llvm_gcov_init:                       # @__llvm_gcov_init
# %bb.0:
	lui	a0, %hi(__llvm_gcov_writeout)
	addi	a0, a0, %lo(__llvm_gcov_writeout)
	lui	a1, %hi(__llvm_gcov_reset)
	addi	a1, a1, %lo(__llvm_gcov_reset)
	tail	llvm_gcov_init
.Lfunc_end6:
	.size	__llvm_gcov_init, .Lfunc_end6-__llvm_gcov_init
                                        # -- End function
	.type	.L.str.1,@object                # @.str.1
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.1:
	.asciz	"/tmp/lasm/coverage.gcda"
	.size	.L.str.1, 24

	.type	.L.str.2,@object                # @.str.2
.L.str.2:
	.asciz	"%d:%d "
	.size	.L.str.2, 7

	.type	__llvm_gcov_ctr,@object         # @__llvm_gcov_ctr
	.section	.sbss,"aw",@nobits
	.p2align	3, 0x0
__llvm_gcov_ctr:
	.zero	8
	.size	__llvm_gcov_ctr, 8

	.type	__llvm_gcov_ctr.4,@object       # @__llvm_gcov_ctr.4
	.local	__llvm_gcov_ctr.4
	.comm	__llvm_gcov_ctr.4,32,16
	.type	__llvm_gcov_ctr.5,@object       # @__llvm_gcov_ctr.5
	.local	__llvm_gcov_ctr.5
	.comm	__llvm_gcov_ctr.5,32,16
	.type	__llvm_gcov_ctr.6,@object       # @__llvm_gcov_ctr.6
	.local	__llvm_gcov_ctr.6
	.comm	__llvm_gcov_ctr.6,24,16
	.type	.L__unnamed_1,@object           # @0
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__unnamed_1:
	.asciz	"/tmp/lasm/coverage.gcda"
	.size	.L__unnamed_1, 29

	.type	__llvm_internal_gcov_emit_function_args.0,@object # @__llvm_internal_gcov_emit_function_args.0
	.section	.rodata,"a",@progbits
	.p2align	4, 0x0
__llvm_internal_gcov_emit_function_args.0:
	.word	0                               # 0x0
	.word	2808070009                      # 0xa75fbf79
	.word	1082489928                      # 0x40857c48
	.word	1                               # 0x1
	.word	1741553015                      # 0x67cdfd77
	.word	1082489928                      # 0x40857c48
	.word	2                               # 0x2
	.word	693608376                       # 0x29579fb8
	.word	1082489928                      # 0x40857c48
	.word	3                               # 0x3
	.word	2057598286                      # 0x7aa4754e
	.word	1082489928                      # 0x40857c48
	.size	__llvm_internal_gcov_emit_function_args.0, 48

	.type	__llvm_internal_gcov_emit_arcs_args.0,@object # @__llvm_internal_gcov_emit_arcs_args.0
	.p2align	4, 0x0
__llvm_internal_gcov_emit_arcs_args.0:
	.word	1                               # 0x1
	.word	__llvm_gcov_ctr
	.word	4                               # 0x4
	.word	__llvm_gcov_ctr.4
	.word	4                               # 0x4
	.word	__llvm_gcov_ctr.5
	.word	3                               # 0x3
	.word	__llvm_gcov_ctr.6
	.size	__llvm_internal_gcov_emit_arcs_args.0, 32

	.section	.init_array.0,"aw",@init_array
	.p2align	2, 0x0
	.word	__llvm_gcov_init
	.type	.Lstr,@object                   # @str
	.section	.rodata.str1.1,"aMS",@progbits,1
.Lstr:
	.asciz	"one"
	.size	.Lstr, 4

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym __llvm_gcov_ctr
	.addrsig_sym __llvm_gcov_ctr.4
	.addrsig_sym __llvm_gcov_ctr.5
	.addrsig_sym __llvm_gcov_ctr.6
