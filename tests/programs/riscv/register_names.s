	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_c2p0"
	.file	"register_names.c"
	.globl	d1                              # -- Begin function d1
	.p2align	1
	.type	d1,@function
d1:                                     # @d1
# %bb.0:
	lui	a1, %hi(x1)
	lw	a1, %lo(x1)(a1)
	mul	a0, a1, a0
	ret
.Lfunc_end0:
	.size	d1, .Lfunc_end0-d1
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
	lui	a0, %hi(s0)
	lw	s2, %lo(s0)(a0)
	lui	a2, %hi(x1)
	lw	s4, %lo(x1)(a2)
	lui	s6, %hi(d0)
	lw	a0, %lo(d0)(s6)
	lw	a1, %lo(d0+4)(s6)
	add	s4, s4, s2
	sw	s4, %lo(x1)(a2)
	mv	a2, a0
	mv	a3, a1
	call	__adddf3
	lui	a2, %hi(w3)
	lw	a2, %lo(w3)(a2)
	lui	a3, %hi(v2)
	lw	a3, %lo(v2)(a3)
	lui	a4, %hi(q1+4)
	lw	s5, %lo(q1+4)(a4)
	add	a2, a2, a3
	add	s5, s5, a2
	lui	a2, %hi(x7)
	lw	a2, %lo(x7)(a2)
	sw	s5, %lo(q1+4)(a4)
	lui	a3, %hi(lr)
	lw	s3, %lo(lr)(a3)
	lw	s7, 0(a2)
	mv	s1, a0
	mv	s0, a1
	sw	a0, %lo(d0)(s6)
	sw	a1, %lo(d0+4)(s6)
	li	a0, 3
	call	d1
	sw	a0, 4(sp)
	lui	a0, %hi(.L.str)
	addi	a0, a0, %lo(.L.str)
	sw	s7, 0(sp)
	mv	a1, s4
	mv	a2, s2
	mv	a4, s1
	mv	a5, s0
	mv	a6, s5
	mv	a7, s3
	call	printf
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
	addi	sp, sp, 48
	ret
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
                                        # -- End function
	.type	x1,@object                      # @x1
	.section	.sdata,"aw",@progbits
	.globl	x1
	.p2align	2, 0x0
x1:
	.word	4                               # 0x4
	.size	x1, 4

	.type	s0,@object                      # @s0
	.globl	s0
	.p2align	2, 0x0
s0:
	.word	5                               # 0x5
	.size	s0, 4

	.type	w3,@object                      # @w3
	.globl	w3
	.p2align	2, 0x0
w3:
	.word	7                               # 0x7
	.size	w3, 4

	.type	v2,@object                      # @v2
	.globl	v2
	.p2align	2, 0x0
v2:
	.word	9                               # 0x9
	.size	v2, 4

	.type	lr,@object                      # @lr
	.globl	lr
	.p2align	2, 0x0
lr:
	.word	8                               # 0x8
	.size	lr, 4

	.type	d0,@object                      # @d0
	.globl	d0
	.p2align	3, 0x0
d0:
	.quad	0x4004000000000000              # double 2.5
	.size	d0, 8

	.type	q1,@object                      # @q1
	.data
	.globl	q1
	.p2align	2, 0x0
q1:
	.word	1                               # 0x1
	.word	2                               # 0x2
	.word	3                               # 0x3
	.size	q1, 12

	.type	x7,@object                      # @x7
	.section	.sdata,"aw",@progbits
	.globl	x7
	.p2align	2, 0x0
x7:
	.word	q1+8
	.size	x7, 4

	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"%d %d %.1f %d %d %d %d\n"
	.size	.L.str, 24

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym q1
