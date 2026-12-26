	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"profile.cpp"
	.globl	_Z3mixdid                       # -- Begin function _Z3mixdid
	.p2align	1
	.type	_Z3mixdid,@function
_Z3mixdid:                              # @_Z3mixdid
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -32
	.cfi_def_cfa_offset 32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	fsd	fs0, 8(sp)                      # 8-byte Folded Spill
	fsd	fs1, 0(sp)                      # 8-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset fs0, -24
	.cfi_offset fs1, -32
	addi	s0, sp, 32
	.cfi_def_cfa s0, 0
	fmv.d	fs0, fa1
	mv	s1, a0
	fmv.d	fs1, fa0
	call	_mcount
.Lpcrel_hi0:
	auipc	a0, %pcrel_hi(_ZL4work)
	lw	a1, %pcrel_lo(.Lpcrel_hi0)(a0)
	addi	a1, a1, 1
	fcvt.d.w	fa5, s1
	fmul.d	fa5, fa5, fs1
	fadd.d	fa0, fa5, fs0
	sw	a1, %pcrel_lo(.Lpcrel_hi0)(a0)
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	fld	fs0, 8(sp)                      # 8-byte Folded Reload
	fld	fs1, 0(sp)                      # 8-byte Folded Reload
	addi	sp, sp, 32
	ret
.Lfunc_end0:
	.size	_Z3mixdid, .Lfunc_end0-_Z3mixdid
	.cfi_endproc
                                        # -- End function
	.globl	_Z5inneri                       # -- Begin function _Z5inneri
	.p2align	1
	.type	_Z5inneri,@function
_Z5inneri:                              # @_Z5inneri
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	sw	s1, 4(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	addi	s0, sp, 16
	.cfi_def_cfa s0, 0
	mv	s1, a0
	call	_mcount
	blez	s1, .LBB1_3
# %bb.1:
	li	a0, 0
.Lpcrel_hi1:
	auipc	a1, %pcrel_hi(_ZL4work)
.LBB1_2:                                # =>This Inner Loop Header: Depth=1
	lw	a2, %pcrel_lo(.Lpcrel_hi1)(a1)
	add	a2, a2, a0
	addi	a0, a0, 1
	sw	a2, %pcrel_lo(.Lpcrel_hi1)(a1)
	bne	s1, a0, .LBB1_2
.LBB1_3:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end1:
	.size	_Z5inneri, .Lfunc_end1-_Z5inneri
	.cfi_endproc
                                        # -- End function
	.globl	_Z5outeri                       # -- Begin function _Z5outeri
	.p2align	1
	.type	_Z5outeri,@function
_Z5outeri:                              # @_Z5outeri
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	sw	s1, 4(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	addi	s0, sp, 16
	.cfi_def_cfa s0, 0
	mv	s1, a0
	call	_mcount
	mv	a0, s1
	call	_Z5inneri
	mv	a0, s1
	call	_Z5inneri
	mv	a0, s1
	call	_Z5inneri
.Lpcrel_hi2:
	auipc	a0, %pcrel_hi(_ZL4work)
	lw	a1, %pcrel_lo(.Lpcrel_hi2)(a0)
	addi	a1, a1, 1
	sw	a1, %pcrel_lo(.Lpcrel_hi2)(a0)
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end2:
	.size	_Z5outeri, .Lfunc_end2-_Z5outeri
	.cfi_endproc
                                        # -- End function
	.section	.sdata,"aw",@progbits
	.p2align	3, 0x0                          # -- Begin function _Z4manyPKcz
.LCPI3_0:
	.quad	0x4024000000000000              # double 10
	.text
	.globl	_Z4manyPKcz
	.p2align	1
	.type	_Z4manyPKcz,@function
_Z4manyPKcz:                            # @_Z4manyPKcz
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -48
	.cfi_def_cfa_offset 48
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	sw	s1, 4(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -36
	.cfi_offset s0, -40
	.cfi_offset s1, -44
	addi	s0, sp, 16
	.cfi_def_cfa s0, 32
	mv	s1, a0
	sw	a7, 28(s0)
	sw	a6, 24(s0)
	sw	a5, 20(s0)
	sw	a4, 16(s0)
	sw	a3, 12(s0)
	sw	a2, 8(s0)
	sw	a1, 4(s0)
	call	_mcount
	li	a0, 0
.Lpcrel_hi3:
	auipc	a1, %pcrel_hi(.LCPI3_0)
	fld	fa5, %pcrel_lo(.Lpcrel_hi3)(a1)
	addi	a2, s0, 4
	sw	a2, -16(s0)
	li	a1, 100
	j	.LBB3_3
.LBB3_1:                                #   in Loop: Header=BB3_3 Depth=1
	addi	a4, a2, 4
	sw	a4, -16(s0)
	lw	a3, 0(a2)
	mv	a2, a4
.LBB3_2:                                #   in Loop: Header=BB3_3 Depth=1
	add	a0, a0, a3
	addi	s1, s1, 1
.LBB3_3:                                # =>This Inner Loop Header: Depth=1
	lbu	a3, 0(s1)
	beq	a3, a1, .LBB3_1
# %bb.4:                                #   in Loop: Header=BB3_3 Depth=1
	beqz	a3, .LBB3_6
# %bb.5:                                #   in Loop: Header=BB3_3 Depth=1
	addi	a2, a2, 7
	andi	a2, a2, -8
	fld	fa4, 0(a2)
	addi	a2, a2, 8
	sw	a2, -16(s0)
	fmul.d	fa4, fa4, fa5
	fcvt.w.d	a3, fa4, rtz
	j	.LBB3_2
.LBB3_6:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.Lfunc_end3:
	.size	_Z4manyPKcz, .Lfunc_end3-_Z4manyPKcz
	.cfi_endproc
                                        # -- End function
	.section	.sdata,"aw",@progbits
	.p2align	3, 0x0                          # -- Begin function main
.LCPI4_0:
	.quad	0x3ff8000000000000              # double 1.5
.LCPI4_1:
	.quad	0x3fd0000000000000              # double 0.25
.LCPI4_2:
	.quad	0x3fe0000000000000              # double 0.5
.LCPI4_3:
	.quad	0x3ff0000000000000              # double 1
	.text
	.globl	main
	.p2align	1
	.type	main,@function
main:                                   # @main
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -144
	.cfi_def_cfa_offset 144
	sw	ra, 140(sp)                     # 4-byte Folded Spill
	sw	s0, 136(sp)                     # 4-byte Folded Spill
	sw	s1, 132(sp)                     # 4-byte Folded Spill
	sw	s2, 128(sp)                     # 4-byte Folded Spill
	sw	s3, 124(sp)                     # 4-byte Folded Spill
	sw	s4, 120(sp)                     # 4-byte Folded Spill
	sw	s5, 116(sp)                     # 4-byte Folded Spill
	sw	s6, 112(sp)                     # 4-byte Folded Spill
	sw	s7, 108(sp)                     # 4-byte Folded Spill
	sw	s8, 104(sp)                     # 4-byte Folded Spill
	sw	s9, 100(sp)                     # 4-byte Folded Spill
	sw	s10, 96(sp)                     # 4-byte Folded Spill
	sw	s11, 92(sp)                     # 4-byte Folded Spill
	fsd	fs0, 80(sp)                     # 8-byte Folded Spill
	fsd	fs1, 72(sp)                     # 8-byte Folded Spill
	fsd	fs2, 64(sp)                     # 8-byte Folded Spill
	fsd	fs3, 56(sp)                     # 8-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	.cfi_offset s5, -28
	.cfi_offset s6, -32
	.cfi_offset s7, -36
	.cfi_offset s8, -40
	.cfi_offset s9, -44
	.cfi_offset s10, -48
	.cfi_offset s11, -52
	.cfi_offset fs0, -64
	.cfi_offset fs1, -72
	.cfi_offset fs2, -80
	.cfi_offset fs3, -88
	addi	s0, sp, 144
	.cfi_def_cfa s0, 0
	call	_mcount
.Lpcrel_hi4:
	auipc	a0, %pcrel_hi(.LCPI4_0)
	fld	fa0, %pcrel_lo(.Lpcrel_hi4)(a0)
.Lpcrel_hi5:
	auipc	a0, %pcrel_hi(.LCPI4_1)
	fld	fa1, %pcrel_lo(.Lpcrel_hi5)(a0)
	li	a0, 2
	call	_Z3mixdid
.Lpcrel_hi6:
	auipc	s2, %pcrel_hi(_ZL4work)
	lw	a0, %pcrel_lo(.Lpcrel_hi6)(s2)
	fmv.d	fs0, fa0
	beqz	a0, .LBB4_2
# %bb.1:
.Lpcrel_hi8:
	auipc	a0, %pcrel_hi(.L.str.1)
	addi	a0, a0, %pcrel_lo(.Lpcrel_hi8)
	j	.LBB4_3
.LBB4_2:
.Lpcrel_hi7:
	auipc	a0, %pcrel_hi(.L.str.2)
	addi	a0, a0, %pcrel_lo(.Lpcrel_hi7)
.LBB4_3:
	lui	a1, 261683
	addi	a1, a1, 819
	sw	a1, 12(sp)
	lui	a1, 209715
	addi	a1, a1, 819
	sw	a1, 8(sp)
	li	a5, 5
	lui	a1, 261274
	addi	a3, a1, -1639
	lui	a1, 629146
	addi	a2, a1, -1638
	lui	a1, 261530
	addi	a7, a1, -1639
	li	a1, 1
	li	a4, 3
	sw	a5, 0(sp)
	mv	a6, a2
	call	_Z4manyPKcz
	fsd	fs0, -120(s0)
	lw	a2, -120(s0)
	lw	a3, -116(s0)
	mv	a4, a0
.Lpcrel_hi9:
	auipc	a0, %pcrel_hi(.L.str)
	addi	a0, a0, %pcrel_lo(.Lpcrel_hi9)
	call	printf
.Lpcrel_hi10:
	auipc	a0, %pcrel_hi(.LCPI4_2)
	fld	fs0, %pcrel_lo(.Lpcrel_hi10)(a0)
.Lpcrel_hi11:
	auipc	a0, %pcrel_hi(.LCPI4_3)
	fld	fs3, %pcrel_lo(.Lpcrel_hi11)(a0)
	fcvt.d.w	fs2, zero
	li	s1, 1000
	fmv.d	fs1, fs2
.LBB4_4:                                # =>This Inner Loop Header: Depth=1
	li	a0, 2
	fmv.d	fa0, fs1
	fmv.d	fa1, fs0
	call	_Z3mixdid
	fadd.d	fs2, fs2, fa0
	addi	s1, s1, -1
	fadd.d	fs1, fs1, fs3
	bnez	s1, .LBB4_4
# %bb.5:
	fsd	fs2, -120(s0)
	lw	a2, -120(s0)
	lw	a3, -116(s0)
.Lpcrel_hi12:
	auipc	a0, %pcrel_hi(.L.str.3)
	addi	a0, a0, %pcrel_lo(.Lpcrel_hi12)
	call	printf
	lw	a0, %pcrel_lo(.Lpcrel_hi6)(s2)
	andi	a0, a0, 1
	lui	a1, 5
	addi	s1, a1, -480
	or	a0, a0, s1
	call	_Z5outeri
	lw	a0, %pcrel_lo(.Lpcrel_hi6)(s2)
	andi	a0, a0, 1
	or	a0, a0, s1
	call	_Z5outeri
	lw	a0, %pcrel_lo(.Lpcrel_hi6)(s2)
	andi	a0, a0, 1
	or	a0, a0, s1
	call	_Z5outeri
	lw	a0, %pcrel_lo(.Lpcrel_hi6)(s2)
	andi	a0, a0, 1
	or	a0, a0, s1
	call	_Z5outeri
	lw	a0, %pcrel_lo(.Lpcrel_hi6)(s2)
	andi	a0, a0, 1
	or	a0, a0, s1
	call	_Z5outeri
	lw	a0, %pcrel_lo(.Lpcrel_hi6)(s2)
	andi	a0, a0, 1
	or	a0, a0, s1
	call	_Z5outeri
	lw	a0, %pcrel_lo(.Lpcrel_hi6)(s2)
	andi	a0, a0, 1
	or	a0, a0, s1
	call	_Z5outeri
	lw	a0, %pcrel_lo(.Lpcrel_hi6)(s2)
	andi	a0, a0, 1
	or	a0, a0, s1
	call	_Z5outeri
	lw	a0, %pcrel_lo(.Lpcrel_hi6)(s2)
	andi	a0, a0, 1
	or	a0, a0, s1
	call	_Z5outeri
	lw	a0, %pcrel_lo(.Lpcrel_hi6)(s2)
	andi	a0, a0, 1
	or	a0, a0, s1
	call	_Z5outeri
.Lpcrel_hi13:
	auipc	a0, %pcrel_hi(.L.str.4)
	addi	a0, a0, %pcrel_lo(.Lpcrel_hi13)
	call	chdir
	call	_mcleanup
.Lpcrel_hi14:
	auipc	a0, %pcrel_hi(.L.str.5)
	addi	s4, a0, %pcrel_lo(.Lpcrel_hi14)
	mv	a0, s4
	li	a1, 0
	call	open64
	mv	s1, a0
.Lpcrel_hi15:
	auipc	a0, %pcrel_hi(_ZZ4mainE3all)
	addi	s3, a0, %pcrel_lo(.Lpcrel_hi15)
	lui	a2, 32
	mv	a0, s1
	mv	a1, s3
	call	read
	mv	s2, a0
	mv	a0, s1
	call	close
	mv	a0, s4
	call	unlink
	lbu	a2, 4(s3)
.Lpcrel_hi16:
	auipc	a0, %pcrel_hi(.L.str.6)
	addi	a0, a0, %pcrel_lo(.Lpcrel_hi16)
	mv	a1, s3
	call	printf
	li	s1, 0
	sw	zero, -92(s0)
	sw	zero, -96(s0)
	sw	zero, -100(s0)
	sw	zero, -104(s0)
	li	a0, 21
	sw	zero, -108(s0)
	blt	s2, a0, .LBB4_35
# %bb.6:
	li	s1, 0
	add	s2, s2, s3
	addi	s11, s3, 20
	li	s3, 1
.Lpcrel_hi17:
	auipc	a0, %pcrel_hi(_Z3mixdid)
	addi	s4, a0, %pcrel_lo(.Lpcrel_hi17)
.Lpcrel_hi18:
	auipc	a0, %pcrel_hi(_Z5inneri)
	addi	s5, a0, %pcrel_lo(.Lpcrel_hi18)
.Lpcrel_hi19:
	auipc	a0, %pcrel_hi(_Z5outeri)
	addi	s6, a0, %pcrel_lo(.Lpcrel_hi19)
.Lpcrel_hi20:
	auipc	a0, %pcrel_hi(_Z4manyPKcz)
	addi	s7, a0, %pcrel_lo(.Lpcrel_hi20)
.Lpcrel_hi21:
	auipc	a0, %pcrel_hi(main)
	addi	s8, a0, %pcrel_lo(.Lpcrel_hi21)
.Lpcrel_hi22:
	auipc	a0, %pcrel_hi(.L__const.main.starts)
	addi	s10, a0, %pcrel_lo(.Lpcrel_hi22)
	j	.LBB4_11
.LBB4_7:                                #   in Loop: Header=BB4_11 Depth=1
	li	a0, 4
.LBB4_8:                                #   in Loop: Header=BB4_11 Depth=1
	addi	a1, s11, 13
.LBB4_9:                                #   in Loop: Header=BB4_11 Depth=1
	slli	a5, a5, 8
	or	a3, a3, a5
	slli	a4, a4, 16
	slli	a0, a0, 2
	addi	a5, s0, -108
	add	a0, a0, a5
	lw	a5, 0(a0)
	slli	a2, a2, 24
	or	a2, a2, a4
	or	a2, a2, a3
	add	a2, a2, a5
	sw	a2, 0(a0)
.LBB4_10:                               #   in Loop: Header=BB4_11 Depth=1
	mv	s11, a1
	bgeu	a1, s2, .LBB4_35
.LBB4_11:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB4_15 Depth 2
	lbu	a1, 0(s11)
	beq	a1, s3, .LBB4_17
# %bb.12:                               #   in Loop: Header=BB4_11 Depth=1
	bnez	a1, .LBB4_34
# %bb.13:                               #   in Loop: Header=BB4_11 Depth=1
	lbu	a0, 2(s11)
	lbu	a1, 1(s11)
	lbu	a2, 3(s11)
	lbu	a3, 4(s11)
	slli	a0, a0, 8
	or	a0, a0, a1
	slli	a2, a2, 16
	slli	a3, a3, 24
	or	a2, a2, a3
	or	a0, a0, a2
	lbu	a1, 6(s11)
	lbu	a2, 5(s11)
	lbu	a3, 7(s11)
	lbu	a4, 8(s11)
	slli	a1, a1, 8
	or	a1, a1, a2
	slli	a3, a3, 16
	slli	a4, a4, 24
	or	a3, a3, a4
	or	a1, a1, a3
	lbu	a2, 10(s11)
	lbu	a3, 9(s11)
	lbu	a4, 11(s11)
	lbu	a5, 12(s11)
	slli	a2, a2, 8
	or	a2, a2, a3
	slli	a4, a4, 16
	slli	a5, a5, 24
	or	a4, a4, a5
	or	s9, a4, a2
	lbu	a2, 14(s11)
	lbu	a3, 13(s11)
	lbu	a4, 15(s11)
	lbu	a5, 16(s11)
	slli	a2, a2, 8
	or	a2, a2, a3
	slli	a4, a4, 16
	slli	a5, a5, 24
	or	a4, a4, a5
	or	a2, a2, a4
	addi	a3, s11, 17
	lbu	a4, 32(s11)
	sltu	a1, a0, a1
	sltiu	a0, a2, 100
	xori	a2, a0, 1
.Lpcrel_hi23:
	auipc	a0, %pcrel_hi(.L.str.11)
	addi	a0, a0, %pcrel_lo(.Lpcrel_hi23)
	call	printf
	addi	a1, s11, 33
	beqz	s9, .LBB4_10
# %bb.14:                               #   in Loop: Header=BB4_11 Depth=1
	slli	s9, s9, 1
	add	s11, s11, s9
	addi	a0, s11, 33
	mv	a2, a1
.LBB4_15:                               #   Parent Loop BB4_11 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lbu	a3, 1(a2)
	lbu	a4, 0(a2)
	slli	a3, a3, 8
	or	a3, a3, a4
	addi	a2, a2, 2
	add	s1, s1, a3
	bne	a2, a0, .LBB4_15
# %bb.16:                               #   in Loop: Header=BB4_11 Depth=1
	add	a1, a1, s9
	j	.LBB4_10
.LBB4_17:                               #   in Loop: Header=BB4_11 Depth=1
	lbu	a0, 6(s11)
	lbu	a1, 5(s11)
	lbu	a2, 7(s11)
	lbu	a3, 8(s11)
	slli	a0, a0, 8
	or	a0, a0, a1
	slli	a2, a2, 16
	slli	a3, a3, 24
	or	a1, a3, a2
	or	a1, a1, a0
	bgeu	a1, s4, .LBB4_20
# %bb.18:                               #   in Loop: Header=BB4_11 Depth=1
	bgeu	a1, s5, .LBB4_22
# %bb.19:                               #   in Loop: Header=BB4_11 Depth=1
	li	a0, -1
	bgeu	a1, s6, .LBB4_25
	j	.LBB4_26
.LBB4_20:                               #   in Loop: Header=BB4_11 Depth=1
	li	a0, 0
	bltu	a1, s5, .LBB4_23
# %bb.21:                               #   in Loop: Header=BB4_11 Depth=1
	bgeu	s4, s5, .LBB4_23
.LBB4_22:                               #   in Loop: Header=BB4_11 Depth=1
	li	a0, 1
.LBB4_23:                               #   in Loop: Header=BB4_11 Depth=1
	bltu	a1, s6, .LBB4_26
# %bb.24:                               #   in Loop: Header=BB4_11 Depth=1
	slli	a2, a0, 2
	add	a2, a2, s10
	lw	a2, 0(a2)
	bgeu	a2, s6, .LBB4_26
.LBB4_25:                               #   in Loop: Header=BB4_11 Depth=1
	li	a0, 2
	bgeu	a1, s7, .LBB4_28
	j	.LBB4_30
.LBB4_26:                               #   in Loop: Header=BB4_11 Depth=1
	bltu	a1, s7, .LBB4_30
# %bb.27:                               #   in Loop: Header=BB4_11 Depth=1
	bltz	a0, .LBB4_29
.LBB4_28:                               #   in Loop: Header=BB4_11 Depth=1
	slli	a2, a0, 2
	add	a2, a2, s10
	lw	a2, 0(a2)
	bgeu	a2, s7, .LBB4_30
.LBB4_29:                               #   in Loop: Header=BB4_11 Depth=1
	li	a0, 3
.LBB4_30:                               #   in Loop: Header=BB4_11 Depth=1
	lbu	a3, 9(s11)
	lbu	a5, 10(s11)
	lbu	a4, 11(s11)
	lbu	a2, 12(s11)
	bgeu	a1, s8, .LBB4_32
# %bb.31:                               #   in Loop: Header=BB4_11 Depth=1
	addi	a1, s11, 13
	bgez	a0, .LBB4_9
	j	.LBB4_10
.LBB4_32:                               #   in Loop: Header=BB4_11 Depth=1
	bltz	a0, .LBB4_7
# %bb.33:                               #   in Loop: Header=BB4_11 Depth=1
	slli	a1, a0, 2
	add	a1, a1, s10
	lw	a1, 0(a1)
	bltu	a1, s8, .LBB4_7
	j	.LBB4_8
.LBB4_34:
.Lpcrel_hi24:
	auipc	a0, %pcrel_hi(.L.str.12)
	addi	a0, a0, %pcrel_lo(.Lpcrel_hi24)
	call	printf
.LBB4_35:
	srli	s1, s1, 4
	sltiu	a1, s1, 625
.Lpcrel_hi25:
	auipc	a0, %pcrel_hi(.L.str.13)
	addi	a0, a0, %pcrel_lo(.Lpcrel_hi25)
	call	printf
	lw	a2, -108(s0)
.Lpcrel_hi26:
	auipc	a0, %pcrel_hi(.L.str.14)
	addi	s1, a0, %pcrel_lo(.Lpcrel_hi26)
.Lpcrel_hi27:
	auipc	a0, %pcrel_hi(.L.str.7)
	addi	a1, a0, %pcrel_lo(.Lpcrel_hi27)
	mv	a0, s1
	call	printf
	lw	a2, -104(s0)
.Lpcrel_hi28:
	auipc	a0, %pcrel_hi(.L.str.8)
	addi	a1, a0, %pcrel_lo(.Lpcrel_hi28)
	mv	a0, s1
	call	printf
	lw	a2, -100(s0)
.Lpcrel_hi29:
	auipc	a0, %pcrel_hi(.L.str.9)
	addi	a1, a0, %pcrel_lo(.Lpcrel_hi29)
	mv	a0, s1
	call	printf
	lw	a2, -96(s0)
.Lpcrel_hi30:
	auipc	a0, %pcrel_hi(.L.str.10)
	addi	a1, a0, %pcrel_lo(.Lpcrel_hi30)
	mv	a0, s1
	call	printf
	li	a0, 0
	lw	ra, 140(sp)                     # 4-byte Folded Reload
	lw	s0, 136(sp)                     # 4-byte Folded Reload
	lw	s1, 132(sp)                     # 4-byte Folded Reload
	lw	s2, 128(sp)                     # 4-byte Folded Reload
	lw	s3, 124(sp)                     # 4-byte Folded Reload
	lw	s4, 120(sp)                     # 4-byte Folded Reload
	lw	s5, 116(sp)                     # 4-byte Folded Reload
	lw	s6, 112(sp)                     # 4-byte Folded Reload
	lw	s7, 108(sp)                     # 4-byte Folded Reload
	lw	s8, 104(sp)                     # 4-byte Folded Reload
	lw	s9, 100(sp)                     # 4-byte Folded Reload
	lw	s10, 96(sp)                     # 4-byte Folded Reload
	lw	s11, 92(sp)                     # 4-byte Folded Reload
	fld	fs0, 80(sp)                     # 8-byte Folded Reload
	fld	fs1, 72(sp)                     # 8-byte Folded Reload
	fld	fs2, 64(sp)                     # 8-byte Folded Reload
	fld	fs3, 56(sp)                     # 8-byte Folded Reload
	addi	sp, sp, 144
	ret
.Lfunc_end4:
	.size	main, .Lfunc_end4-main
	.cfi_endproc
                                        # -- End function
	.type	_ZL4work,@object                # @_ZL4work
	.section	.sdata,"aw",@progbits
	.p2align	2, 0x0
_ZL4work:
	.word	1                               # 0x1
	.size	_ZL4work, 4

	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"%g %d\n"
	.size	.L.str, 7

	.type	.L.str.1,@object                # @.str.1
.L.str.1:
	.asciz	"dfdfdf"
	.size	.L.str.1, 7

	.type	.L.str.2,@object                # @.str.2
.L.str.2:
	.asciz	"d"
	.size	.L.str.2, 2

	.type	.L.str.3,@object                # @.str.3
.L.str.3:
	.asciz	"%g\n"
	.size	.L.str.3, 4

	.type	.L.str.4,@object                # @.str.4
.L.str.4:
	.asciz	"/tmp"
	.size	.L.str.4, 5

	.type	_ZZ4mainE3all,@object           # @_ZZ4mainE3all
	.local	_ZZ4mainE3all
	.comm	_ZZ4mainE3all,131072,1
	.type	.L.str.5,@object                # @.str.5
.L.str.5:
	.asciz	"gmon.out"
	.size	.L.str.5, 9

	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"%.4s %d\n"
	.size	.L.str.6, 9

	.type	.L.str.7,@object                # @.str.7
.L.str.7:
	.asciz	"mix"
	.size	.L.str.7, 4

	.type	.L.str.8,@object                # @.str.8
.L.str.8:
	.asciz	"inner"
	.size	.L.str.8, 6

	.type	.L.str.9,@object                # @.str.9
.L.str.9:
	.asciz	"outer"
	.size	.L.str.9, 6

	.type	.L.str.10,@object               # @.str.10
.L.str.10:
	.asciz	"many"
	.size	.L.str.10, 5

	.type	.L__const.main.starts,@object   # @__const.main.starts
	.section	.data.rel.ro,"aw",@progbits
	.p2align	2, 0x0
.L__const.main.starts:
	.word	_Z3mixdid
	.word	_Z5inneri
	.word	_Z5outeri
	.word	_Z4manyPKcz
	.word	main
	.size	.L__const.main.starts, 20

	.type	.L.str.11,@object               # @.str.11
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.11:
	.asciz	"times: %d %d %.7s %c\n"
	.size	.L.str.11, 22

	.type	.L.str.12,@object               # @.str.12
.L.str.12:
	.asciz	"bad record %d\n"
	.size	.L.str.12, 15

	.type	.L.str.13,@object               # @.str.13
.L.str.13:
	.asciz	"ticks: %d\n"
	.size	.L.str.13, 11

	.type	.L.str.14,@object               # @.str.14
.L.str.14:
	.asciz	"%s: %u\n"
	.size	.L.str.14, 8

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym _Z3mixdid
	.addrsig_sym _Z5inneri
	.addrsig_sym _Z5outeri
	.addrsig_sym _Z4manyPKcz
	.addrsig_sym main
	.addrsig_sym _mcount
	.addrsig_sym _ZL4work
	.addrsig_sym _ZZ4mainE3all
