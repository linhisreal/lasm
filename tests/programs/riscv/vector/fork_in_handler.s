	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_v1p0_zicsr2p0_zve32f1p0_zve32x1p0_zve64d1p0_zve64f1p0_zve64x1p0_zvl128b1p0_zvl32b1p0_zvl64b1p0"
	.file	"v.c"
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -192
	sw	ra, 188(sp)                     # 4-byte Folded Spill
	sw	s0, 184(sp)                     # 4-byte Folded Spill
	sw	s1, 180(sp)                     # 4-byte Folded Spill
	sw	s2, 176(sp)                     # 4-byte Folded Spill
	addi	a0, sp, 36
	li	a2, 140
	li	a1, 0
	call	memset
	lui	a0, %hi(splits)
	addi	a0, a0, %lo(splits)
	sw	a0, 36(sp)
	li	a0, 10
	addi	a1, sp, 36
	li	a2, 0
	call	sigaction
	call	fork
	beqz	a0, .LBB0_3
# %bb.1:
	mv	s1, a0
	vsetivli	zero, 2, e64, m1, ta, ma
	vmv.v.i	v8, 0
	addi	a0, sp, 16
	vse64.v	v8, (a0)
	lui	a1, %hi(count)
	#APP
	li	a5, 4
	vsetvli	zero, a5, e32, m1, ta, ma
	vid.v	v8
	vadd.vi	v8, v8, 5
	csrwi	vxrm, 2
.Ltmp0:
	lw	a5, %lo(count)(a1)
	beqz	a5, .Ltmp0
	vse32.v	v8, (a0)
	csrr	s0, vl
	csrr	a6, vxrm
	#NO_APP
	lw	a1, 16(sp)
	lw	a2, 20(sp)
	lw	a3, 24(sp)
	lw	a4, 28(sp)
	lui	s2, %hi(copy)
	lw	a7, %lo(copy)(s2)
	lui	a0, %hi(status)
	lw	a5, %lo(status)(a0)
	lui	a0, %hi(.L.str)
	addi	a0, a0, %lo(.L.str)
	sw	a5, 0(sp)
	mv	a5, s0
	call	printf
	lw	a0, %lo(copy)(s2)
	bnez	a0, .LBB0_4
# %bb.2:
	addi	a1, sp, 12
	mv	a0, s1
	li	a2, 0
	li	a3, 0
	call	wait4
	li	a0, 0
	lw	ra, 188(sp)                     # 4-byte Folded Reload
	lw	s0, 184(sp)                     # 4-byte Folded Reload
	lw	s1, 180(sp)                     # 4-byte Folded Reload
	lw	s2, 176(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 192
	ret
.LBB0_3:
	li	a0, 40
	call	nap
	call	getppid
	li	a1, 10
	call	kill
	li	a0, 10
	call	nap
	li	a0, 0
	call	_exit
.LBB0_4:
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	li	a0, 3
	call	_exit
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        # -- End function
	.p2align	1                               # -- Begin function splits
	.type	splits,@function
splits:                                 # @splits
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	lui	a0, %hi(count)
	li	s0, 1
	sw	s0, %lo(count)(a0)
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	#APP
	li	a5, 3
	vsetvli	zero, a5, e8, m1, ta, ma
	vmv.v.i	v8, 1
	csrwi	vxrm, 1
	#NO_APP
	call	fork
	beqz	a0, .LBB1_2
# %bb.1:
	lui	a1, %hi(status)
	addi	a1, a1, %lo(status)
	li	a2, 0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	waitpid
.LBB1_2:
	lui	a0, %hi(copy)
	sw	s0, %lo(copy)(a0)
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end1:
	.size	splits, .Lfunc_end1-splits
                                        # -- End function
	.p2align	1                               # -- Begin function nap
	.type	nap,@function
nap:                                    # @nap
# %bb.0:
	addi	sp, sp, -32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	zero, 12(sp)
	sw	zero, 8(sp)
	lui	a1, 244
	addi	a1, a1, 576
	mul	a0, a0, a1
	sw	a0, 16(sp)
	addi	a0, sp, 8
	li	a1, 0
	call	nanosleep
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.Lfunc_end2:
	.size	nap, .Lfunc_end2-nap
                                        # -- End function
	.type	count,@object                   # @count
	.section	.sbss,"aw",@nobits
	.p2align	2, 0x0
count:
	.word	0                               # 0x0
	.size	count, 4

	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"vec %d %d %d %d vl %d rm %d, copy %d status %d\n"
	.size	.L.str, 48

	.type	copy,@object                    # @copy
	.section	.sbss,"aw",@nobits
	.p2align	2, 0x0
copy:
	.word	0                               # 0x0
	.size	copy, 4

	.type	status,@object                  # @status
	.p2align	2, 0x0
status:
	.word	0                               # 0x0
	.size	status, 4


	.section	".note.GNU-stack","",@progbits
