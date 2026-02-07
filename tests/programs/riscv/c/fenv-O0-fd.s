# exit: 0
	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"fenv.c"
	.section	.sdata,"aw",@progbits
	.p2align	3, 0x0                          # -- Begin function main
.LCPI0_0:
	.quad	0x4202a05f20000000              # double 1.0E+10
.LCPI0_1:
	.quad	0x4014000000000000              # double 5
	.text
	.globl	main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -64
	sw	ra, 60(sp)                      # 4-byte Folded Spill
	sw	s0, 56(sp)                      # 4-byte Folded Spill
	addi	s0, sp, 64
	li	a0, 0
	sw	a0, -16(s0)                     # 4-byte Folded Spill
	sw	a0, -12(s0)
	call	report
	lui	a0, %hi(one)
	sw	a0, -44(s0)                     # 4-byte Folded Spill
	fld	fa5, %lo(one)(a0)
	lui	a0, %hi(zero)
	sw	a0, -52(s0)                     # 4-byte Folded Spill
	fld	fa4, %lo(zero)(a0)
	fdiv.d	fa5, fa5, fa4
	lui	a0, %hi(sink)
	sw	a0, -36(s0)                     # 4-byte Folded Spill
	fsd	fa5, %lo(sink)(a0)
	call	report
	lw	a1, -52(s0)                     # 4-byte Folded Reload
	lw	a0, -36(s0)                     # 4-byte Folded Reload
	fld	fa5, %lo(zero)(a1)
	fld	fa4, %lo(zero)(a1)
	fdiv.d	fa5, fa5, fa4
	fsd	fa5, %lo(sink)(a0)
	call	report
	lw	a0, -36(s0)                     # 4-byte Folded Reload
	lui	a1, %hi(big)
	sw	a1, -48(s0)                     # 4-byte Folded Spill
	fld	fa5, %lo(big)(a1)
	fld	fa4, %lo(big)(a1)
	fmul.d	fa5, fa5, fa4
	fsd	fa5, %lo(sink)(a0)
	call	report
	lw	a0, -36(s0)                     # 4-byte Folded Reload
	lui	a1, %hi(small)
	fld	fa5, %lo(small)(a1)
	fld	fa4, %lo(small)(a1)
	fmul.d	fa5, fa5, fa4
	fsd	fa5, %lo(sink)(a0)
	call	report
	lw	a1, -44(s0)                     # 4-byte Folded Reload
	lw	a0, -36(s0)                     # 4-byte Folded Reload
	fld	fa5, %lo(one)(a1)
	lui	a1, %hi(third)
	sw	a1, -40(s0)                     # 4-byte Folded Spill
	fld	fa4, %lo(third)(a1)
	fdiv.d	fa5, fa5, fa4
	fsd	fa5, %lo(sink)(a0)
	call	report
	lw	a1, -44(s0)                     # 4-byte Folded Reload
	lw	a0, -36(s0)                     # 4-byte Folded Reload
	fld	fa5, %lo(one)(a1)
	fneg.d	fa5, fa5
	fsqrt.d	fa5, fa5
	fsd	fa5, %lo(sink)(a0)
	call	report
	lw	a0, -48(s0)                     # 4-byte Folded Reload
	fld	fa5, %lo(big)(a0)
	fcvt.s.d	fa5, fa5
	lui	a0, %hi(fsink)
	fsw	fa5, %lo(fsink)(a0)
	call	report
	lw	a1, -48(s0)                     # 4-byte Folded Reload
	lw	a0, -36(s0)                     # 4-byte Folded Reload
	fld	fa5, %lo(big)(a1)
	lui	a1, %hi(.LCPI0_0)
	fld	fa4, %lo(.LCPI0_0)(a1)
	fmul.d	fa5, fa5, fa4
	fcvt.w.d	a1, fa5
	fcvt.d.w	fa5, a1
	fsd	fa5, %lo(sink)(a0)
	call	report
	lw	a1, -44(s0)                     # 4-byte Folded Reload
	lw	a0, -36(s0)                     # 4-byte Folded Reload
	fld	fa5, %lo(one)(a1)
	fld	fa4, %lo(one)(a1)
	fadd.d	fa5, fa5, fa4
	fsd	fa5, %lo(sink)(a0)
	call	report
	li	a0, 3
	call	fesetround
	call	fegetround
	lw	a1, -16(s0)                     # 4-byte Folded Reload
	addi	a0, a0, -3
	seqz	a0, a0
	call	print_num
	lw	a2, -44(s0)                     # 4-byte Folded Reload
	lw	a1, -40(s0)                     # 4-byte Folded Reload
	lw	a0, -36(s0)                     # 4-byte Folded Reload
	fld	fa5, %lo(one)(a2)
	fld	fa4, %lo(third)(a1)
	fdiv.d	fa5, fa5, fa4
	fsd	fa5, %lo(sink)(a0)
	call	report
	lui	a0, %hi(half)
	sw	a0, -20(s0)                     # 4-byte Folded Spill
	fld	fa5, %lo(half)(a0)
	lui	a0, %hi(.LCPI0_1)
	fld	fa4, %lo(.LCPI0_1)(a0)
	fsd	fa4, -32(s0)                    # 8-byte Folded Spill
	fmul.d	fa5, fa5, fa4
	fcvt.w.d	a0, fa5
	srai	a1, a0, 31
	call	print_num
	li	a0, 2
	call	fesetround
	fld	fa4, -32(s0)                    # 8-byte Folded Reload
                                        # kill: def $x11 killed $x10
	lw	a0, -20(s0)                     # 4-byte Folded Reload
	fld	fa5, %lo(half)(a0)
	fneg.d	fa5, fa5
	fmul.d	fa5, fa5, fa4
	fcvt.w.d	a0, fa5
	srai	a1, a0, 31
	call	print_num
	li	a0, 1
	call	fesetround
	fld	fa4, -32(s0)                    # 8-byte Folded Reload
                                        # kill: def $x11 killed $x10
	lw	a0, -20(s0)                     # 4-byte Folded Reload
	fld	fa5, %lo(half)(a0)
	fmul.d	fa5, fa5, fa4
	fcvt.w.d	a0, fa5
	srai	a1, a0, 31
	call	print_num
	lw	a0, -16(s0)                     # 4-byte Folded Reload
	call	fesetround
	fld	fa4, -32(s0)                    # 8-byte Folded Reload
                                        # kill: def $x11 killed $x10
	lw	a0, -20(s0)                     # 4-byte Folded Reload
	fld	fa5, %lo(half)(a0)
	fmul.d	fa5, fa5, fa4
	fcvt.w.d	a0, fa5
	srai	a1, a0, 31
	call	print_num
	call	report
	lw	a0, -16(s0)                     # 4-byte Folded Reload
	lw	ra, 60(sp)                      # 4-byte Folded Reload
	lw	s0, 56(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 64
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        # -- End function
	.p2align	1                               # -- Begin function report
	.type	report,@function
report:                                 # @report
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	addi	s0, sp, 16
	li	a0, 31
	sw	a0, -12(s0)                     # 4-byte Folded Spill
	call	fetestexcept
	srai	a1, a0, 31
	call	print_num
	lw	a0, -12(s0)                     # 4-byte Folded Reload
	call	feclearexcept
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end1:
	.size	report, .Lfunc_end1-report
                                        # -- End function
	.p2align	1                               # -- Begin function print_num
	.type	print_num,@function
print_num:                              # @print_num
# %bb.0:
	addi	sp, sp, -48
	sw	ra, 44(sp)                      # 4-byte Folded Spill
	sw	s0, 40(sp)                      # 4-byte Folded Spill
	addi	s0, sp, 48
                                        # kill: def $x12 killed $x11
                                        # kill: def $x12 killed $x10
	sw	a1, -12(s0)
	sw	a0, -16(s0)
	li	a0, 23
	sw	a0, -44(s0)
	lw	a1, -44(s0)
	addi	a0, s0, -40
	add	a1, a1, a0
	li	a0, 10
	sb	a0, 0(a1)
	j	.LBB2_1
.LBB2_1:                                # =>This Inner Loop Header: Depth=1
	lw	a3, -16(s0)
	lw	a0, -12(s0)
	slli	a2, a0, 31
	srli	a1, a3, 1
	or	a1, a1, a2
	srli	a0, a0, 1
	add	a0, a0, a1
	sltu	a1, a0, a1
	add	a1, a1, a0
	lui	a0, 838861
	addi	a2, a0, -819
	mulhu	a4, a1, a2
	srli	a5, a4, 2
	andi	a4, a4, 124
	add	a4, a4, a5
	sub	a1, a1, a4
	slli	a1, a1, 1
	andi	a3, a3, 1
	or	a1, a1, a3
	ori	a1, a1, 48
	lw	a3, -44(s0)
	addi	a4, a3, -1
	sw	a4, -44(s0)
	addi	a3, s0, -40
	add	a3, a3, a4
	sb	a1, 0(a3)
	lw	a3, -16(s0)
	lw	a1, -12(s0)
	slli	a4, a1, 31
	srli	a3, a3, 1
	or	a4, a4, a3
	srli	a3, a1, 1
	add	a1, a4, a3
	sltu	a5, a1, a4
	add	a1, a1, a5
	mulhu	a5, a1, a2
	srli	a6, a5, 2
	andi	a5, a5, -4
	add	a5, a5, a6
	sub	a5, a1, a5
	sub	a1, a4, a5
	addi	a0, a0, -820
	mul	a6, a1, a0
	mulhu	a0, a1, a2
	add	a0, a0, a6
	sltu	a4, a4, a5
	sub	a3, a3, a4
	mul	a3, a3, a2
	add	a0, a0, a3
	mul	a1, a1, a2
	sw	a1, -16(s0)
	sw	a0, -12(s0)
	j	.LBB2_2
.LBB2_2:                                #   in Loop: Header=BB2_1 Depth=1
	lw	a1, -12(s0)
	lw	a0, -16(s0)
	or	a0, a0, a1
	bnez	a0, .LBB2_1
	j	.LBB2_3
.LBB2_3:
	lw	a2, -44(s0)
	addi	a0, s0, -40
	add	a0, a0, a2
	li	a1, 24
	sub	a1, a1, a2
	call	print
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	lw	s0, 40(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.Lfunc_end2:
	.size	print_num, .Lfunc_end2-print_num
                                        # -- End function
	.p2align	1                               # -- Begin function print
	.type	print,@function
print:                                  # @print
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	addi	s0, sp, 16
	sw	a0, -12(s0)
	sw	a1, -16(s0)
	lw	a2, -12(s0)
	lw	a3, -16(s0)
	li	a0, 64
	li	a1, 1
	call	sys3
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end3:
	.size	print, .Lfunc_end3-print
                                        # -- End function
	.p2align	1                               # -- Begin function sys3
	.type	sys3,@function
sys3:                                   # @sys3
# %bb.0:
	addi	sp, sp, -48
	sw	ra, 44(sp)                      # 4-byte Folded Spill
	sw	s0, 40(sp)                      # 4-byte Folded Spill
	addi	s0, sp, 48
	sw	a0, -12(s0)
	sw	a1, -16(s0)
	sw	a2, -20(s0)
	sw	a3, -24(s0)
	lw	a0, -16(s0)
	sw	a0, -28(s0)
	lw	a0, -20(s0)
	sw	a0, -32(s0)
	lw	a0, -24(s0)
	sw	a0, -36(s0)
	lw	a0, -12(s0)
	sw	a0, -40(s0)
	lw	a0, -28(s0)
	lw	a1, -32(s0)
	lw	a2, -36(s0)
	lw	a7, -40(s0)
	#APP
	ecall
	#NO_APP
	sw	a0, -28(s0)
	lw	a0, -28(s0)
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	lw	s0, 40(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.Lfunc_end4:
	.size	sys3, .Lfunc_end4-sys3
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
	.addrsig_sym report
	.addrsig_sym fesetround
	.addrsig_sym print_num
	.addrsig_sym fegetround
	.addrsig_sym fetestexcept
	.addrsig_sym feclearexcept
	.addrsig_sym print
	.addrsig_sym sys3
	.addrsig_sym one
	.addrsig_sym zero
	.addrsig_sym sink
	.addrsig_sym big
	.addrsig_sym small
	.addrsig_sym third
	.addrsig_sym fsink
	.addrsig_sym half
