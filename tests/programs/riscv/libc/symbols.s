	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_c2p0"
	.file	"symbols.c"
	.p2align	1                               # -- Begin function add
	.type	add,@function
add:                                    # @add
# %bb.0:
	addi	a0, a0, 1
	ret
.Lfunc_end0:
	.size	add, .Lfunc_end0-add
                                        # -- End function
	.p2align	1                               # -- Begin function twice
	.type	twice,@function
twice:                                  # @twice
# %bb.0:
	slli	a0, a0, 1
	ret
.Lfunc_end1:
	.size	twice, .Lfunc_end1-twice
                                        # -- End function
	.p2align	1                               # -- Begin function square
	.type	square,@function
square:                                 # @square
# %bb.0:
	mul	a0, a0, a0
	ret
.Lfunc_end2:
	.size	square, .Lfunc_end2-square
                                        # -- End function
	.weak	given                           # -- Begin function given
	.p2align	1
	.type	given,@function
given:                                  # @given
# %bb.0:
	li	a0, 7
	ret
.Lfunc_end3:
	.size	given, .Lfunc_end3-given
                                        # -- End function
	.p2align	1                               # -- Begin function choose
	.type	choose,@function
choose:                                 # @choose
# %bb.0:
	lui	a0, %hi(second)
	addi	a0, a0, %lo(second)
	ret
.Lfunc_end4:
	.size	choose, .Lfunc_end4-choose
                                        # -- End function
	.p2align	1                               # -- Begin function early
	.type	early,@function
early:                                  # @early
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	lui	a0, %hi(.L.str.4)
	addi	a3, a0, %lo(.L.str.4)
	li	a0, 1
	lui	a2, 262144
	li	a1, 0
	call	chosen
	lui	a2, %hi(.L.str.3)
	addi	a2, a2, %lo(.L.str.3)
	mv	a3, a0
	mv	a0, a2
	mv	a2, a3
	mv	a3, a1
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	printf
.Lfunc_end5:
	.size	early, .Lfunc_end5-early
                                        # -- End function
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	sw	s2, 16(sp)                      # 4-byte Folded Spill
	sw	s3, 12(sp)                      # 4-byte Folded Spill
	lui	a0, %hi(__stop_commands)
	addi	s2, a0, %lo(__stop_commands)
	lui	a0, %hi(__start_commands)
	addi	s1, a0, %lo(__start_commands)
	bgeu	s1, s2, .LBB6_3
# %bb.1:
	li	s0, 0
	lui	s3, %hi(between)
.LBB6_2:                                # =>This Inner Loop Header: Depth=1
	lw	a1, 4(s1)
	addi	s0, s0, 1
	li	a0, 3
	jalr	a1
	lw	a2, %lo(between)(s3)
	add	a2, a2, a0
	addi	s1, s1, 32
	sw	a2, %lo(between)(s3)
	bltu	s1, s2, .LBB6_2
	j	.LBB6_4
.LBB6_3:
	lui	a0, %hi(between)
	lw	a2, %lo(between)(a0)
	li	s0, 0
.LBB6_4:
	lui	a0, %hi(__start_nothing)
	addi	a0, a0, %lo(__start_nothing)
	lui	a1, %hi(__stop_nothing)
	addi	a1, a1, %lo(__stop_nothing)
	sub	a1, a1, a0
	srai	a3, a1, 5
	lui	a0, %hi(.L.str.5)
	addi	a0, a0, %lo(.L.str.5)
	mv	a1, s0
	call	printf
	lui	a0, %hi(missing)
	addi	s0, a0, %lo(missing)
	seqz	s2, s0
	lui	a0, %hi(kept)
	lw	a0, %lo(kept)(a0)
	lui	a1, %hi(absent)
	addi	a1, a1, %lo(absent)
	seqz	s1, a1
	seqz	s3, a0
	call	given
	mv	a4, a0
	lui	a0, %hi(.L.str.6)
	addi	a0, a0, %lo(.L.str.6)
	mv	a1, s2
	mv	a2, s1
	mv	a3, s3
	call	printf
	beqz	s0, .LBB6_6
# %bb.5:
	li	a0, 1
	call	missing
	mv	a1, a0
	lui	a0, %hi(.L.str.7)
	addi	a0, a0, %lo(.L.str.7)
	call	printf
.LBB6_6:
	lui	a0, %hi(.L.str.9)
	addi	a3, a0, %lo(.L.str.9)
	li	a0, 3
	lui	a2, 262208
	li	a1, 0
	call	chosen
	lui	a2, %hi(pointer)
	lw	a4, %lo(pointer)(a2)
	mv	s0, a0
	mv	s1, a1
	lui	a0, %hi(.L.str.10)
	addi	a3, a0, %lo(.L.str.10)
	li	a0, 4
	lui	a2, 261632
	li	a1, 0
	jalr	a4
	mv	a4, a0
	lui	a0, %hi(.L.str.8)
	addi	a0, a0, %lo(.L.str.8)
	mv	a2, s0
	mv	a3, s1
	mv	a5, a1
	call	printf
	li	a0, 0
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.Lfunc_end6:
	.size	main, .Lfunc_end6-main
                                        # -- End function
	.p2align	1                               # -- Begin function second
	.type	second,@function
second:                                 # @second
# %bb.0:
	addi	sp, sp, -32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	sw	s2, 16(sp)                      # 4-byte Folded Spill
	sw	s3, 12(sp)                      # 4-byte Folded Spill
	sw	s4, 8(sp)                       # 4-byte Folded Spill
	sw	s5, 4(sp)                       # 4-byte Folded Spill
	mv	s0, a3
	mv	s2, a2
	mv	s3, a1
	call	__floatsidf
	mv	s1, a0
	mv	s4, a1
	mv	a0, s0
	call	strlen
	call	__floatunsidf
	mv	s0, a0
	mv	s5, a1
	mv	a0, s1
	mv	a1, s4
	mv	a2, s3
	mv	a3, s2
	call	__muldf3
	mv	a2, s0
	mv	a3, s5
	call	__adddf3
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	lw	s5, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.Lfunc_end7:
	.size	second, .Lfunc_end7-second
                                        # -- End function
	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"add"
	.size	.L.str, 4

	.type	add_entry,@object               # @add_entry
	.section	commands,"aw",@progbits
	.p2align	5, 0x0
add_entry:
	.word	.L.str
	.word	add
	.zero	24
	.size	add_entry, 32

	.type	between,@object                 # @between
	.section	.sdata,"aw",@progbits
	.globl	between
	.p2align	2, 0x0
between:
	.word	5                               # 0x5
	.size	between, 4

	.type	.L.str.1,@object                # @.str.1
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.1:
	.asciz	"twice"
	.size	.L.str.1, 6

	.type	twice_entry,@object             # @twice_entry
	.section	commands,"aw",@progbits
	.p2align	5, 0x0
twice_entry:
	.word	.L.str.1
	.word	twice
	.zero	24
	.size	twice_entry, 32

	.type	.L.str.2,@object                # @.str.2
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.2:
	.asciz	"square"
	.size	.L.str.2, 7

	.type	square_entry,@object            # @square_entry
	.section	commands,"aw",@progbits
	.p2align	5, 0x0
square_entry:
	.word	.L.str.2
	.word	square
	.zero	24
	.size	square_entry, 32

	.type	kept,@object                    # @kept
	.section	.sdata,"aw",@progbits
	.globl	kept
	.p2align	2, 0x0
kept:
	.word	missing
	.size	kept, 4

	.type	pointer,@object                 # @pointer
	.globl	pointer
	.p2align	2, 0x0
pointer:
	.word	chosen
	.size	pointer, 4

	.type	.L.str.3,@object                # @.str.3
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.3:
	.asciz	"early %g\n"
	.size	.L.str.3, 10

	.type	.L.str.4,@object                # @.str.4
.L.str.4:
	.asciz	"a"
	.size	.L.str.4, 2

	.type	.L.str.5,@object                # @.str.5
.L.str.5:
	.asciz	"%d %d %d\n"
	.size	.L.str.5, 10

	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"%d %d %d %d\n"
	.size	.L.str.6, 13

	.type	.L.str.7,@object                # @.str.7
.L.str.7:
	.asciz	"%d\n"
	.size	.L.str.7, 4

	.type	.L.str.8,@object                # @.str.8
.L.str.8:
	.asciz	"%g %g\n"
	.size	.L.str.8, 7

	.type	.L.str.9,@object                # @.str.9
.L.str.9:
	.asciz	"ab"
	.size	.L.str.9, 3

	.type	.L.str.10,@object               # @.str.10
.L.str.10:
	.asciz	"abc"
	.size	.L.str.10, 4

	.section	.init_array,"aw",@init_array
	.p2align	2, 0x0
	.word	early
	.globl	chosen
	.type	chosen,@gnu_indirect_function
.set chosen, choose
	.weak	missing
	.weak	__stop_nothing
	.weak	__start_nothing
	.weak	absent
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym add
	.addrsig_sym twice
	.addrsig_sym square
	.addrsig_sym missing
	.addrsig_sym choose
	.addrsig_sym early
	.addrsig_sym second
	.addrsig_sym add_entry
	.addrsig_sym twice_entry
	.addrsig_sym square_entry
	.addrsig_sym kept
	.addrsig_sym pointer
	.addrsig_sym __start_commands
	.addrsig_sym __stop_commands
	.addrsig_sym __stop_nothing
	.addrsig_sym __start_nothing
	.addrsig_sym absent
	.addrsig_sym chosen
