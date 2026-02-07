# exit: 0
	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_c2p0"
	.file	"fenv.c"
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -64
	sw	ra, 60(sp)                      # 4-byte Folded Spill
	sw	s0, 56(sp)                      # 4-byte Folded Spill
	sw	s1, 52(sp)                      # 4-byte Folded Spill
	sw	s2, 48(sp)                      # 4-byte Folded Spill
	sw	s3, 44(sp)                      # 4-byte Folded Spill
	sw	s4, 40(sp)                      # 4-byte Folded Spill
	sw	s5, 36(sp)                      # 4-byte Folded Spill
	call	report
	lui	s5, %hi(one)
	lw	a1, %lo(one+4)(s5)
	lw	a0, %lo(one)(s5)
	lui	s0, %hi(zero)
	lw	a2, %lo(zero)(s0)
	lw	a3, %lo(zero+4)(s0)
	call	__divdf3
	lui	s1, %hi(sink)
	sw	a1, %lo(sink+4)(s1)
	sw	a0, %lo(sink)(s1)
	call	report
	lw	a1, %lo(zero+4)(s0)
	lw	a0, %lo(zero)(s0)
	lw	a2, %lo(zero)(s0)
	lw	a3, %lo(zero+4)(s0)
	call	__divdf3
	sw	a1, %lo(sink+4)(s1)
	sw	a0, %lo(sink)(s1)
	call	report
	lui	s0, %hi(big)
	lw	a1, %lo(big+4)(s0)
	lw	a0, %lo(big)(s0)
	lw	a2, %lo(big)(s0)
	lw	a3, %lo(big+4)(s0)
	call	__muldf3
	sw	a1, %lo(sink+4)(s1)
	sw	a0, %lo(sink)(s1)
	call	report
	lui	a3, %hi(small)
	lw	a1, %lo(small+4)(a3)
	lw	a0, %lo(small)(a3)
	lw	a2, %lo(small)(a3)
	lw	a3, %lo(small+4)(a3)
	call	__muldf3
	sw	a1, %lo(sink+4)(s1)
	sw	a0, %lo(sink)(s1)
	call	report
	lw	a1, %lo(one+4)(s5)
	lw	a0, %lo(one)(s5)
	lui	s3, %hi(third)
	lw	a2, %lo(third)(s3)
	lw	a3, %lo(third+4)(s3)
	call	__divdf3
	sw	a1, %lo(sink+4)(s1)
	sw	a0, %lo(sink)(s1)
	call	report
	lw	a0, %lo(one)(s5)
	lw	a1, %lo(one+4)(s5)
	lui	a2, 524288
	xor	a1, a1, a2
	call	sqrt
	sw	a1, %lo(sink+4)(s1)
	sw	a0, %lo(sink)(s1)
	call	report
	lw	a0, %lo(big)(s0)
	lw	a1, %lo(big+4)(s0)
	call	__truncdfsf2
	lui	a1, %hi(fsink)
	sw	a0, %lo(fsink)(a1)
	call	report
	lw	a0, %lo(big)(s0)
	lw	a1, %lo(big+4)(s0)
	lui	a2, 270378
	addi	a3, a2, 95
	lui	a2, 131072
	call	__muldf3
	call	lrint
	call	__floatsidf
	sw	a1, %lo(sink+4)(s1)
	sw	a0, %lo(sink)(s1)
	call	report
	lw	a1, %lo(one+4)(s5)
	lw	a0, %lo(one)(s5)
	lw	a2, %lo(one)(s5)
	lw	a3, %lo(one+4)(s5)
	call	__adddf3
	sw	a1, %lo(sink+4)(s1)
	sw	a0, %lo(sink)(s1)
	call	report
	li	a0, 3
	call	fesetround
	call	fegetround
	addi	a0, a0, -3
	seqz	a0, a0
	li	s4, 10
	sb	s4, 35(sp)
	addi	a0, a0, 48
	addi	s2, sp, 34
	sb	a0, 34(sp)
	li	a2, 2
	li	a7, 64
	li	a0, 1
	mv	a1, s2
	#APP
	ecall
	#NO_APP
	lw	a1, %lo(one+4)(s5)
	lw	a0, %lo(one)(s5)
	lw	a2, %lo(third)(s3)
	lw	a3, %lo(third+4)(s3)
	call	__divdf3
	sw	a1, %lo(sink+4)(s1)
	sw	a0, %lo(sink)(s1)
	call	report
	lui	a1, %hi(half)
	lw	a0, %lo(half)(a1)
	lw	a1, %lo(half+4)(a1)
	lui	a3, 262464
	li	a2, 0
	call	__muldf3
	call	lrint
	mv	s1, a0
	srai	s3, a0, 31
	sb	s4, 35(sp)
	li	s0, -23
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s1
	mv	a1, s3
	li	a3, 0
	call	__udivdi3
	seqz	a2, s3
	mul	a3, a0, s4
	sub	a3, s1, a3
	ori	a3, a3, 48
	sb	a3, 0(s2)
	sltiu	a3, s1, 10
	and	a2, a2, a3
	addi	s0, s0, 1
	addi	s2, s2, -1
	mv	s1, a0
	mv	s3, a1
	beqz	a2, .LBB0_1
# %bb.2:
	addi	a2, s0, 24
	addi	a1, sp, 12
	sub	a1, a1, s0
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	li	a0, 2
	call	fesetround
	lui	a1, %hi(half)
	lw	a0, %lo(half)(a1)
	lw	a1, %lo(half+4)(a1)
	lui	a3, 786752
	li	a2, 0
	call	__muldf3
	call	lrint
	mv	s0, a0
	srai	s2, a0, 31
	li	s3, 10
	sb	s3, 35(sp)
	li	s4, -23
	addi	s1, sp, 34
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s2
	li	a3, 0
	call	__udivdi3
	seqz	a2, s2
	mul	a3, a0, s3
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s4, s4, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s2, a1
	beqz	a2, .LBB0_3
# %bb.4:
	addi	a2, s4, 24
	addi	a0, sp, 12
	sub	a1, a0, s4
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	li	a0, 1
	call	fesetround
	lui	a1, %hi(half)
	lw	a0, %lo(half)(a1)
	lw	a1, %lo(half+4)(a1)
	lui	a3, 262464
	li	a2, 0
	call	__muldf3
	call	lrint
	mv	s0, a0
	srai	s2, a0, 31
	li	s3, 10
	sb	s3, 35(sp)
	li	s4, -23
	addi	s1, sp, 34
.LBB0_5:                                # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s2
	li	a3, 0
	call	__udivdi3
	seqz	a2, s2
	mul	a3, a0, s3
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s4, s4, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s2, a1
	beqz	a2, .LBB0_5
# %bb.6:
	addi	a2, s4, 24
	addi	a0, sp, 12
	sub	a1, a0, s4
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	li	a0, 0
	call	fesetround
	lui	a1, %hi(half)
	lw	a0, %lo(half)(a1)
	lw	a1, %lo(half+4)(a1)
	lui	a3, 262464
	li	a2, 0
	call	__muldf3
	call	lrint
	mv	s0, a0
	srai	s2, a0, 31
	li	s3, 10
	sb	s3, 35(sp)
	li	s4, -23
	addi	s1, sp, 34
.LBB0_7:                                # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s2
	li	a3, 0
	call	__udivdi3
	seqz	a2, s2
	mul	a3, a0, s3
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s4, s4, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s2, a1
	beqz	a2, .LBB0_7
# %bb.8:
	addi	a2, s4, 24
	addi	a0, sp, 12
	sub	a1, a0, s4
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	call	report
	li	a0, 0
	lw	ra, 60(sp)                      # 4-byte Folded Reload
	lw	s0, 56(sp)                      # 4-byte Folded Reload
	lw	s1, 52(sp)                      # 4-byte Folded Reload
	lw	s2, 48(sp)                      # 4-byte Folded Reload
	lw	s3, 44(sp)                      # 4-byte Folded Reload
	lw	s4, 40(sp)                      # 4-byte Folded Reload
	lw	s5, 36(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 64
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        # -- End function
	.p2align	1                               # -- Begin function report
	.type	report,@function
report:                                 # @report
# %bb.0:
	addi	sp, sp, -48
	sw	ra, 44(sp)                      # 4-byte Folded Spill
	sw	s0, 40(sp)                      # 4-byte Folded Spill
	sw	s1, 36(sp)                      # 4-byte Folded Spill
	sw	s2, 32(sp)                      # 4-byte Folded Spill
	sw	s3, 28(sp)                      # 4-byte Folded Spill
	sw	s4, 24(sp)                      # 4-byte Folded Spill
	li	a0, 31
	call	fetestexcept
	mv	s0, a0
	srai	s2, a0, 31
	li	s3, 10
	sb	s3, 23(sp)
	li	s4, -23
	addi	s1, sp, 22
.LBB1_1:                                # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s2
	li	a3, 0
	call	__udivdi3
	seqz	a2, s2
	mul	a3, a0, s3
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s4, s4, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s2, a1
	beqz	a2, .LBB1_1
# %bb.2:
	addi	a2, s4, 24
	mv	a0, sp
	sub	a1, a0, s4
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	li	a0, 31
	call	feclearexcept
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	lw	s0, 40(sp)                      # 4-byte Folded Reload
	lw	s1, 36(sp)                      # 4-byte Folded Reload
	lw	s2, 32(sp)                      # 4-byte Folded Reload
	lw	s3, 28(sp)                      # 4-byte Folded Reload
	lw	s4, 24(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.Lfunc_end1:
	.size	report, .Lfunc_end1-report
                                        # -- End function
	.type	one,@object                     # @one
	.section	.sdata,"aw",@progbits
	.p2align	3, 0x0
one:
	.quad	0x3ff0000000000000              # double 1
	.size	one, 8

	.type	zero,@object                    # @zero
	.section	.sbss,"aw",@nobits
	.p2align	3, 0x0
zero:
	.quad	0x0000000000000000              # double 0
	.size	zero, 8

	.type	sink,@object                    # @sink
	.p2align	3, 0x0
sink:
	.quad	0x0000000000000000              # double 0
	.size	sink, 8

	.type	big,@object                     # @big
	.section	.sdata,"aw",@progbits
	.p2align	3, 0x0
big:
	.quad	0x7fe1ccf385ebc8a0              # double 1.0E+308
	.size	big, 8

	.type	small,@object                   # @small
	.p2align	3, 0x0
small:
	.quad	0x01a56e1fc2f8f359              # double 1.0E-300
	.size	small, 8

	.type	third,@object                   # @third
	.p2align	3, 0x0
third:
	.quad	0x4008000000000000              # double 3
	.size	third, 8

	.type	fsink,@object                   # @fsink
	.section	.sbss,"aw",@nobits
	.p2align	2, 0x0
fsink:
	.word	0x00000000                      # float 0
	.size	fsink, 4

	.type	half,@object                    # @half
	.section	.sdata,"aw",@progbits
	.p2align	3, 0x0
half:
	.quad	0x3fe0000000000000              # double 0.5
	.size	half, 8

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym one
	.addrsig_sym zero
	.addrsig_sym sink
	.addrsig_sym big
	.addrsig_sym small
	.addrsig_sym third
	.addrsig_sym fsink
	.addrsig_sym half
