	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_c2p0"
	.file	"usage.c"
	.globl	argc_of                         # -- Begin function argc_of
	.p2align	1
	.type	argc_of,@function
argc_of:                                # @argc_of
# %bb.0:
	slli	a2, a0, 2
	add	a1, a1, a2
	lw	a1, 0(a1)
	snez	a1, a1
	add	a0, a0, a1
	ret
.Lfunc_end0:
	.size	argc_of, .Lfunc_end0-argc_of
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
	sw	s2, 0(sp)                       # 4-byte Folded Spill
	li	a3, 1
	mv	s2, a2
	mv	s1, a1
	mv	s0, a0
	blt	a3, a0, .LBB1_2
# %bb.1:
	lw	a1, 0(s1)
	lui	a0, %hi(.L.str)
	addi	a0, a0, %lo(.L.str)
	call	printf
.LBB1_2:
	slli	a0, s0, 2
	add	a0, a0, s1
	lw	a0, 0(a0)
	lw	a2, 0(s2)
	snez	a1, a0
	add	a1, a1, s0
	seqz	a2, a2
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	call	printf
	li	a0, 0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	lw	s2, 0(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
                                        # -- End function
	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"usage: %s <name>\n"
	.size	.L.str, 18

	.type	.L.str.1,@object                # @.str.1
.L.str.1:
	.asciz	"%d %d\n"
	.size	.L.str.1, 7

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
