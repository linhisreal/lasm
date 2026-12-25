# exit: 3
	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"starts.c"
	.p2align	1                               # -- Begin function plain
	.type	plain,@function
plain:                                  # @plain
# %bb.0:
	lw	a2, 0(a1)
	mv	a3, a0
	beqz	a2, .LBB0_2
# %bb.1:
	lw	a0, 4(a1)
	seqz	a2, a0
.LBB0_2:
	lui	a0, %hi(.L.str)
	addi	a0, a0, %lo(.L.str)
	mv	a1, a3
	tail	printf
.Lfunc_end0:
	.size	plain, .Lfunc_end0-plain
                                        # -- End function
	.p2align	1                               # -- Begin function second
	.type	second,@function
second:                                 # @second
# %bb.0:
	lui	a0, %hi(ready)
	lw	a1, %lo(ready)(a0)
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	tail	printf
.Lfunc_end1:
	.size	second, .Lfunc_end1-second
                                        # -- End function
	.p2align	1                               # -- Begin function first
	.type	first,@function
first:                                  # @first
# %bb.0:
	lui	a1, %hi(ready)
	li	a2, 1
	lui	a0, %hi(.Lstr)
	addi	a0, a0, %lo(.Lstr)
	sw	a2, %lo(ready)(a1)
	tail	puts
.Lfunc_end2:
	.size	first, .Lfunc_end2-first
                                        # -- End function
	.p2align	1                               # -- Begin function bye
	.type	bye,@function
bye:                                    # @bye
# %bb.0:
	lui	a0, %hi(many)
	lw	a1, %lo(many)(a0)
	lui	a0, %hi(.L.str.3)
	addi	a0, a0, %lo(.L.str.3)
	tail	printf
.Lfunc_end3:
	.size	bye, .Lfunc_end3-bye
                                        # -- End function
	.p2align	1                               # -- Begin function last
	.type	last,@function
last:                                   # @last
# %bb.0:
	lui	a0, %hi(.Lstr.8)
	addi	a0, a0, %lo(.Lstr.8)
	tail	puts
.Lfunc_end4:
	.size	last, .Lfunc_end4-last
                                        # -- End function
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	sw	s1, 4(sp)                       # 4-byte Folded Spill
	lui	a0, %hi(hook)
	addi	a0, a0, %lo(hook)
	call	atexit
	li	s1, 100
	lui	a0, %hi(count)
	addi	s0, a0, %lo(count)
.LBB5_1:                                # =>This Inner Loop Header: Depth=1
	mv	a0, s0
	call	atexit
	bnez	a0, .LBB5_4
# %bb.2:                                #   in Loop: Header=BB5_1 Depth=1
	addi	s1, s1, -1
	bnez	s1, .LBB5_1
# %bb.3:
	lui	a0, %hi(ready)
	lw	a1, %lo(ready)(a0)
	lui	a0, %hi(.L.str.5)
	addi	a0, a0, %lo(.L.str.5)
	call	printf
	li	a0, 3
	j	.LBB5_5
.LBB5_4:
	li	a0, 1
.LBB5_5:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end5:
	.size	main, .Lfunc_end5-main
                                        # -- End function
	.p2align	1                               # -- Begin function hook
	.type	hook,@function
hook:                                   # @hook
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	lui	a0, %hi(.Lstr.9)
	addi	a0, a0, %lo(.Lstr.9)
	call	puts
	lui	a0, %hi(late)
	addi	a0, a0, %lo(late)
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	atexit
.Lfunc_end6:
	.size	hook, .Lfunc_end6-hook
                                        # -- End function
	.p2align	1                               # -- Begin function count
	.type	count,@function
count:                                  # @count
# %bb.0:
	lui	a0, %hi(many)
	lw	a1, %lo(many)(a0)
	addi	a1, a1, 1
	sw	a1, %lo(many)(a0)
	ret
.Lfunc_end7:
	.size	count, .Lfunc_end7-count
                                        # -- End function
	.p2align	1                               # -- Begin function late
	.type	late,@function
late:                                   # @late
# %bb.0:
	lui	a0, %hi(.Lstr.10)
	addi	a0, a0, %lo(.Lstr.10)
	tail	puts
.Lfunc_end8:
	.size	late, .Lfunc_end8-late
                                        # -- End function
	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"plain %d %d\n"
	.size	.L.str, 13

	.type	.L.str.1,@object                # @.str.1
.L.str.1:
	.asciz	"second %d\n"
	.size	.L.str.1, 11

	.type	ready,@object                   # @ready
	.section	.sbss,"aw",@nobits
	.globl	ready
	.p2align	2, 0x0
ready:
	.word	0                               # 0x0
	.size	ready, 4

	.type	.L.str.3,@object                # @.str.3
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.3:
	.asciz	"bye %d\n"
	.size	.L.str.3, 8

	.type	many,@object                    # @many
	.section	.sbss,"aw",@nobits
	.globl	many
	.p2align	2, 0x0
many:
	.word	0                               # 0x0
	.size	many, 4

	.type	.L.str.5,@object                # @.str.5
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.5:
	.asciz	"main %d\n"
	.size	.L.str.5, 9

	.section	.init_array.101,"aw",@init_array
	.p2align	2, 0x0
	.word	first
	.section	.init_array.200,"aw",@init_array
	.p2align	2, 0x0
	.word	second
	.section	.init_array,"aw",@init_array
	.p2align	2, 0x0
	.word	plain
	.section	.fini_array.101,"aw",@fini_array
	.p2align	2, 0x0
	.word	last
	.section	.fini_array,"aw",@fini_array
	.p2align	2, 0x0
	.word	bye
	.type	.Lstr,@object                   # @str
	.section	.rodata.str1.1,"aMS",@progbits,1
.Lstr:
	.asciz	"first"
	.size	.Lstr, 6

	.type	.Lstr.8,@object                 # @str.8
.Lstr.8:
	.asciz	"last"
	.size	.Lstr.8, 5

	.type	.Lstr.9,@object                 # @str.9
.Lstr.9:
	.asciz	"hook"
	.size	.Lstr.9, 5

	.type	.Lstr.10,@object                # @str.10
.Lstr.10:
	.asciz	"late"
	.size	.Lstr.10, 5

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym plain
	.addrsig_sym second
	.addrsig_sym first
	.addrsig_sym bye
	.addrsig_sym last
	.addrsig_sym hook
	.addrsig_sym count
	.addrsig_sym late
