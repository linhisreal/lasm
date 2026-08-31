	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_c2p0"
	.file	"threads.c"
	.globl	address                         # -- Begin function address
	.p2align	1
	.type	address,@function
address:                                # @address
# %bb.0:
	lui	a0, %tprel_hi(counter)
	add	a0, a0, tp, %tprel_add(counter)
	addi	a0, a0, %tprel_lo(counter)
	ret
.Lfunc_end0:
	.size	address, .Lfunc_end0-address
                                        # -- End function
	.globl	bump                            # -- Begin function bump
	.p2align	1
	.type	bump,@function
bump:                                   # @bump
# %bb.0:
	lui	a0, %tprel_hi(bump.calls)
	add	a0, a0, tp, %tprel_add(bump.calls)
	lw	a1, %tprel_lo(bump.calls)(a0)
	addi	a1, a1, 1
	sw	a1, %tprel_lo(bump.calls)(a0)
	lui	a0, %tprel_hi(later)
	add	a2, a0, tp, %tprel_add(later)
	lw	a0, %tprel_lo(later)(a2)
	li	a3, 100
	mul	a1, a1, a3
	addi	a3, a0, 1
	add	a0, a3, a1
	sw	a3, %tprel_lo(later)(a2)
	ret
.Lfunc_end1:
	.size	bump, .Lfunc_end1-bump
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
	lui	a0, %tprel_hi(counter)
	add	s2, a0, tp, %tprel_add(counter)
	lw	a0, %tprel_lo(counter)(s2)
	addi	a0, a0, 2
	lui	a1, %tprel_hi(table)
	add	a1, a1, tp, %tprel_add(table)
	addi	a1, a1, %tprel_lo(table)
	lw	a2, 8(a1)
	sw	a0, %tprel_lo(counter)(s2)
	lw	a3, 12(a1)
	srai	a4, a0, 31
	mulhu	a5, a2, a0
	mul	a4, a2, a4
	mul	a3, a3, a0
	add	a3, a3, a5
	add	a3, a3, a4
	mul	s3, a2, a0
	sw	s3, 8(a1)
	sw	a3, 12(a1)
	lui	a0, %tprel_hi(blank)
	add	a0, a0, tp, %tprel_add(blank)
	lbu	a1, %tprel_lo(blank)(a0)
	addi	s1, a0, %tprel_lo(blank)
	li	a0, 9
	sb	a0, 39(s1)
	add	a1, a1, s3
	addi	a1, a1, 9
	lui	a0, %tprel_hi(total)
	add	s0, a0, tp, %tprel_add(total)
	sw	a1, %tprel_lo(total)(s0)
	call	address
	lw	a1, 0(a0)
	addi	a1, a1, 1
	sw	a1, 0(a0)
	lw	a1, %tprel_lo(counter)(s2)
	lbu	a3, 39(s1)
	lw	a4, %tprel_lo(total)(s0)
	lui	a0, %hi(.L.str)
	addi	a0, a0, %lo(.L.str)
	mv	a2, s3
	call	printf
	call	bump
	mv	s0, a0
	call	bump
	lui	a1, %tprel_hi(later)
	add	a1, a1, tp, %tprel_add(later)
	lw	a3, %tprel_lo(later)(a1)
	mv	a2, a0
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	mv	a1, s0
	call	printf
	lui	a0, %tprel_hi(wide)
	add	a1, a0, tp, %tprel_add(wide)
	lw	a0, %tprel_lo(wide)(a1)
	lw	a1, %tprel_lo(wide+4)(a1)
	mv	a2, a0
	mv	a3, a1
	call	__adddf3
	mv	a2, a0
	lui	a0, %hi(.L.str.2)
	addi	a0, a0, %lo(.L.str.2)
	mv	a3, a1
	li	a4, 0
	call	printf
	lui	a0, %hi(lr)
	lw	a0, %lo(lr)(a0)
	lui	a1, %hi(fp)
	lw	a2, %lo(fp)(a1)
	add	a0, a0, a2
	lui	a2, %hi(pairs)
	lw	a3, %lo(pairs)(a2)
	addi	a2, a2, %lo(pairs)
	lw	a4, 8(a2)
	sw	a0, %lo(fp)(a1)
	lw	a0, 0(a3)
	lw	a2, 12(a2)
	lw	a1, 0(a4)
	add	a2, a2, a0
	lui	a0, %hi(.L.str.3)
	addi	a0, a0, %lo(.L.str.3)
	call	printf
	li	a0, 0
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.Lfunc_end2:
	.size	main, .Lfunc_end2-main
                                        # -- End function
	.type	table,@object                   # @table
	.section	.tdata,"awT",@progbits
	.globl	table
	.p2align	3, 0x0
table:
	.quad	1                               # 0x1
	.quad	2                               # 0x2
	.quad	3                               # 0x3
	.size	table, 24

	.type	wide,@object                    # @wide
	.globl	wide
	.p2align	6, 0x0
wide:
	.quad	0x3ff8000000000000              # double 1.5
	.size	wide, 8

	.type	fp,@object                      # @fp
	.section	.sdata,"aw",@progbits
	.globl	fp
	.p2align	2, 0x0
fp:
	.word	40                              # 0x28
	.size	fp, 4

	.type	lr,@object                      # @lr
	.globl	lr
	.p2align	2, 0x0
lr:
	.word	2                               # 0x2
	.size	lr, 4

	.type	shared,@object                  # @shared
	.p2align	2, 0x0
shared:
	.word	7                               # 0x7
	.size	shared, 4

	.type	pairs,@object                   # @pairs
	.data
	.globl	pairs
	.p2align	2, 0x0
pairs:
	.word	shared
	.word	1                               # 0x1
	.word	fp
	.word	2                               # 0x2
	.size	pairs, 16

	.type	counter,@object                 # @counter
	.section	.tdata,"awT",@progbits
	.p2align	2, 0x0
counter:
	.word	5                               # 0x5
	.size	counter, 4

	.type	bump.calls,@object              # @bump.calls
	.section	.tbss,"awT",@nobits
	.p2align	2, 0x0
bump.calls:
	.word	0                               # 0x0
	.size	bump.calls, 4

	.type	later,@object                   # @later
	.section	.tdata,"awT",@progbits
	.globl	later
	.p2align	2, 0x0
later:
	.word	30                              # 0x1e
	.size	later, 4

	.type	blank,@object                   # @blank
	.section	.tbss,"awT",@nobits
blank:
	.zero	40
	.size	blank, 40

	.type	total,@object                   # @total
	.globl	total
	.p2align	2, 0x0
total:
	.word	0                               # 0x0
	.size	total, 4

	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"%d %d %d %d\n"
	.size	.L.str, 13

	.type	.L.str.1,@object                # @.str.1
.L.str.1:
	.asciz	"%d %d %d\n"
	.size	.L.str.1, 10

	.type	.L.str.2,@object                # @.str.2
.L.str.2:
	.asciz	"%g %d\n"
	.size	.L.str.2, 7

	.type	.L.str.3,@object                # @.str.3
.L.str.3:
	.asciz	"%d %d\n"
	.size	.L.str.3, 7

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym fp
	.addrsig_sym shared
