	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"streams.cpp"
                                        # Start of file scope inline assembly
	.globl	_ZSt21ios_base_library_initv

                                        # End of file scope inline assembly
	.globl	_ZlsRSoRK1P                     # -- Begin function _ZlsRSoRK1P
	.p2align	1
	.type	_ZlsRSoRK1P,@function
_ZlsRSoRK1P:                            # @_ZlsRSoRK1P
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
	lw	a2, 0(a0)
	lw	a2, -12(a2)
	add	a2, a2, a0
	lw	a2, 8(a2)
	mv	s0, a1
	li	a1, 40
	sb	a1, 2(sp)
	beqz	a2, .LBB0_2
# %bb.1:
	addi	a1, sp, 2
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
	j	.LBB0_3
.LBB0_2:
	li	a1, 40
	mv	s1, a0
	call	_ZNSo3putEc
	mv	a0, s1
.LBB0_3:
	lw	a1, 0(s0)
	call	_ZNSolsEi
	mv	s1, a0
	lui	a0, %hi(.L.str)
	addi	a1, a0, %lo(.L.str)
	li	a2, 2
	mv	a0, s1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
	lw	a1, 4(s0)
	mv	a0, s1
	call	_ZNSolsEi
	lw	a1, 0(a0)
	lw	a1, -12(a1)
	add	a1, a1, a0
	lw	a1, 8(a1)
	li	a2, 41
	sb	a2, 3(sp)
	beqz	a1, .LBB0_5
# %bb.4:
	addi	a1, sp, 3
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
	j	.LBB0_6
.LBB0_5:
	li	a1, 41
	mv	s0, a0
	call	_ZNSo3putEc
	mv	a0, s0
.LBB0_6:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end0:
	.size	_ZlsRSoRK1P, .Lfunc_end0-_ZlsRSoRK1P
	.cfi_endproc
                                        # -- End function
	.section	.sdata,"aw",@progbits
	.p2align	3, 0x0                          # -- Begin function main
.LCPI1_0:
	.quad	0x400921f9f01b866e              # double 3.1415899999999999
.LCPI1_1:
	.quad	0x3fe5555555555555              # double 0.66666666666666663
.LCPI1_2:
	.quad	0x40c81cd6c8b43958              # double 12345.678
.LCPI1_3:
	.quad	0x54b249ad2594c37d              # double 1.0E+100
.LCPI1_4:
	.quad	0x3fb99999a0000000              # double 0.10000000149011612
.LCPI1_5:
	.quad	0x4004000000000000              # double 2.5
.LCPI1_6:
	.quad	0x7fefffffffffffff              # double 1.7976931348623157E+308
.LCPI1_7:
	.quad	0x7ff0000000000000              # double +Inf
	.text
	.globl	main
	.p2align	1
	.type	main,@function
main:                                   # @main
.Lfunc_begin0:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception0
# %bb.0:
	addi	sp, sp, -1168
	.cfi_def_cfa_offset 1168
	sw	ra, 1164(sp)                    # 4-byte Folded Spill
	sw	s0, 1160(sp)                    # 4-byte Folded Spill
	sw	s1, 1156(sp)                    # 4-byte Folded Spill
	sw	s2, 1152(sp)                    # 4-byte Folded Spill
	sw	s3, 1148(sp)                    # 4-byte Folded Spill
	sw	s4, 1144(sp)                    # 4-byte Folded Spill
	sw	s5, 1140(sp)                    # 4-byte Folded Spill
	sw	s6, 1136(sp)                    # 4-byte Folded Spill
	sw	s7, 1132(sp)                    # 4-byte Folded Spill
	sw	s8, 1128(sp)                    # 4-byte Folded Spill
	sw	s9, 1124(sp)                    # 4-byte Folded Spill
	sw	s10, 1120(sp)                   # 4-byte Folded Spill
	sw	s11, 1116(sp)                   # 4-byte Folded Spill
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
	lui	a0, %hi(_ZSt4cout)
	addi	s0, a0, %lo(_ZSt4cout)
	lui	a0, %hi(.L.str.1)
	addi	a1, a0, %lo(.L.str.1)
	li	a2, 6
	mv	a0, s0
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
	li	a1, 42
	mv	a0, s0
	call	_ZNSolsEi
	li	a1, 32
	sb	a1, 816(sp)
	lw	a1, 0(a0)
	lw	a1, -12(a1)
	add	a1, a1, a0
	lw	a1, 8(a1)
	bnez	a1, .LBB1_2
# %bb.1:
	li	a1, 32
	mv	s0, a0
	call	_ZNSo3putEc
	mv	a0, s0
	j	.LBB1_3
.LBB1_2:
	addi	a1, sp, 816
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.LBB1_3:
	lui	a1, %hi(.LCPI1_0)
	fld	fa0, %lo(.LCPI1_0)(a1)
	call	_ZNSo9_M_insertIdEERSoT_
	li	a1, 32
	sb	a1, 816(sp)
	lw	a1, 0(a0)
	lw	a1, -12(a1)
	add	a1, a1, a0
	lw	a1, 8(a1)
	bnez	a1, .LBB1_5
# %bb.4:
	li	a1, 32
	mv	s0, a0
	call	_ZNSo3putEc
	mv	a0, s0
	j	.LBB1_6
.LBB1_5:
	addi	a1, sp, 816
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.LBB1_6:
	li	a1, 1
	call	_ZNSo9_M_insertIbEERSoT_
	lw	a1, 0(a0)
	lw	a1, -12(a1)
	add	a1, a1, a0
	lw	a2, 12(a1)
	ori	a2, a2, 1
	sw	a2, 12(a1)
	li	a1, 0
	call	_ZNSo9_M_insertIbEERSoT_
	lw	a1, 0(a0)
	lw	a1, -12(a1)
	add	a1, a1, a0
	lw	s0, 124(a1)
	bnez	s0, .LBB1_8
.LBB1_7:
	call	_ZSt16__throw_bad_castv
.LBB1_8:
	lbu	a1, 28(s0)
	bnez	a1, .LBB1_10
# %bb.9:
	mv	s1, a0
	mv	a0, s0
	call	_ZNKSt5ctypeIcE13_M_widen_initEv
	lw	a0, 0(s0)
	lw	a2, 24(a0)
	li	a1, 10
	mv	a0, s0
	jalr	a2
	mv	a1, a0
	mv	a0, s1
	j	.LBB1_11
.LBB1_10:
	lbu	a1, 39(s0)
.LBB1_11:
	call	_ZNSo3putEc
	call	_ZNSo5flushEv
	lui	a0, %hi(_ZSt4cout)
	lw	a1, %lo(_ZSt4cout)(a0)
	lw	a1, -12(a1)
	addi	a0, a0, %lo(_ZSt4cout)
	add	a1, a1, a0
	lw	a2, 12(a1)
	andi	a2, a2, -75
	addi	a2, a2, 8
	sw	a2, 12(a1)
	li	a1, 255
	call	_ZNSolsEi
	li	a1, 32
	sb	a1, 816(sp)
	lw	a1, 0(a0)
	lw	a1, -12(a1)
	add	a1, a1, a0
	lw	a1, 8(a1)
	bnez	a1, .LBB1_13
# %bb.12:
	li	a1, 32
	mv	s0, a0
	call	_ZNSo3putEc
	mv	a0, s0
	j	.LBB1_14
.LBB1_13:
	addi	a1, sp, 816
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.LBB1_14:
	lw	a1, 0(a0)
	lw	a1, -12(a1)
	add	a1, a1, a0
	lw	a2, 12(a1)
	ori	a2, a2, 512
	sw	a2, 12(a1)
	li	a1, 255
	call	_ZNSolsEi
	lw	a1, 0(a0)
	lw	a2, -12(a1)
	add	a2, a2, a0
	lw	a3, 12(a2)
	andi	a3, a3, -75
	addi	a3, a3, 64
	sw	a3, 12(a2)
	li	a2, 32
	sb	a2, 816(sp)
	lw	a1, -12(a1)
	add	a1, a1, a0
	lw	a1, 8(a1)
	bnez	a1, .LBB1_16
# %bb.15:
	li	a1, 32
	mv	s0, a0
	call	_ZNSo3putEc
	mv	a0, s0
	j	.LBB1_17
.LBB1_16:
	addi	a1, sp, 816
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.LBB1_17:
	li	a1, 8
	call	_ZNSolsEi
	lw	a1, 0(a0)
	lw	a2, -12(a1)
	add	a2, a2, a0
	lw	a3, 12(a2)
	andi	a3, a3, -75
	addi	a3, a3, 2
	sw	a3, 12(a2)
	li	a2, 32
	sb	a2, 816(sp)
	lw	a1, -12(a1)
	add	a1, a1, a0
	lw	a1, 8(a1)
	bnez	a1, .LBB1_19
# %bb.18:
	li	a1, 32
	mv	s0, a0
	call	_ZNSo3putEc
	mv	a0, s0
	j	.LBB1_20
.LBB1_19:
	addi	a1, sp, 816
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.LBB1_20:
	lw	a1, 0(a0)
	lw	a2, -12(a1)
	add	a2, a2, a0
	lw	a3, 12(a2)
	lui	a4, 4
	or	a3, a3, a4
	sw	a3, 12(a2)
	lw	a1, -12(a1)
	add	a1, a1, a0
	lw	a2, 12(a1)
	andi	a2, a2, -75
	addi	a2, a2, 8
	sw	a2, 12(a1)
	lui	a1, 12
	addi	a1, a1, -273
	call	_ZNSolsEi
	lw	a1, 0(a0)
	lw	a2, -12(a1)
	add	a2, a2, a0
	lw	a3, 12(a2)
	andi	a3, a3, -75
	addi	a3, a3, 2
	sw	a3, 12(a2)
	lw	a2, -12(a1)
	add	a2, a2, a0
	lw	a3, 12(a2)
	lui	a4, 1048572
	addi	a4, a4, -1
	and	a3, a3, a4
	sw	a3, 12(a2)
	lw	a2, -12(a1)
	add	a2, a2, a0
	lw	a3, 12(a2)
	andi	a3, a3, -513
	sw	a3, 12(a2)
	li	a2, 10
	sb	a2, 816(sp)
	lw	a1, -12(a1)
	add	a1, a1, a0
	lw	a1, 8(a1)
	bnez	a1, .LBB1_22
# %bb.21:
	li	a1, 10
	call	_ZNSo3putEc
	j	.LBB1_23
.LBB1_22:
	addi	a1, sp, 816
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.LBB1_23:
	lui	a0, %hi(_ZSt4cout)
	lw	a1, %lo(_ZSt4cout)(a0)
	lw	a1, -12(a1)
	addi	a0, a0, %lo(_ZSt4cout)
	add	a1, a1, a0
	li	a2, 8
	sw	a2, 8(a1)
	li	a1, 42
	call	_ZNSolsEi
	li	a1, 124
	sb	a1, 816(sp)
	lw	a1, 0(a0)
	lw	a1, -12(a1)
	add	a1, a1, a0
	lw	a1, 8(a1)
	bnez	a1, .LBB1_25
# %bb.24:
	li	a1, 124
	mv	s0, a0
	call	_ZNSo3putEc
	mv	a0, s0
	j	.LBB1_26
.LBB1_25:
	addi	a1, sp, 816
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.LBB1_26:
	lw	a1, 0(a0)
	lw	a2, -12(a1)
	add	a2, a2, a0
	lw	a3, 12(a2)
	andi	a3, a3, -177
	addi	a3, a3, 32
	sw	a3, 12(a2)
	lw	a1, -12(a1)
	add	a1, a1, a0
	li	a2, 8
	sw	a2, 8(a1)
	li	a1, 42
	call	_ZNSolsEi
	li	a1, 124
	sb	a1, 816(sp)
	lw	a1, 0(a0)
	lw	a1, -12(a1)
	add	a1, a1, a0
	lw	a1, 8(a1)
	bnez	a1, .LBB1_28
# %bb.27:
	li	a1, 124
	mv	s0, a0
	call	_ZNSo3putEc
	mv	a0, s0
	j	.LBB1_29
.LBB1_28:
	addi	a1, sp, 816
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.LBB1_29:
	lw	a1, 0(a0)
	lw	s1, -12(a1)
	add	s1, s1, a0
	lbu	a2, 117(s1)
	bnez	a2, .LBB1_34
# %bb.30:
	lw	s0, 124(s1)
	beqz	s0, .LBB1_7
# %bb.31:
	lbu	a2, 28(s0)
	bnez	a2, .LBB1_33
# %bb.32:
	mv	s2, a0
	mv	a0, s0
	call	_ZNKSt5ctypeIcE13_M_widen_initEv
	lw	a0, 0(s0)
	lw	a2, 24(a0)
	li	a1, 32
	mv	a0, s0
	jalr	a2
	mv	a0, s2
	lw	a1, 0(s2)
.LBB1_33:
	li	a2, 1
	sb	a2, 117(s1)
.LBB1_34:
	li	a2, 42
	sb	a2, 116(s1)
	lw	a2, -12(a1)
	add	a2, a2, a0
	lw	a3, 12(a2)
	andi	a3, a3, -177
	addi	a3, a3, 128
	sw	a3, 12(a2)
	lw	a1, -12(a1)
	add	a1, a1, a0
	li	a2, 8
	sw	a2, 8(a1)
	li	a1, -42
	call	_ZNSolsEi
	li	a1, 124
	sb	a1, 816(sp)
	lw	a1, 0(a0)
	lw	a1, -12(a1)
	add	a1, a1, a0
	lw	a1, 8(a1)
	bnez	a1, .LBB1_36
# %bb.35:
	li	a1, 124
	mv	s0, a0
	call	_ZNSo3putEc
	mv	a0, s0
	j	.LBB1_37
.LBB1_36:
	addi	a1, sp, 816
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.LBB1_37:
	lw	a1, 0(a0)
	lw	a2, -12(a1)
	add	a2, a2, a0
	lw	a3, 12(a2)
	andi	a3, a3, -177
	addi	a3, a3, 16
	sw	a3, 12(a2)
	lw	a1, -12(a1)
	add	a1, a1, a0
	li	a2, 8
	sw	a2, 8(a1)
	li	a1, -42
	call	_ZNSolsEi
	lw	a1, 0(a0)
	lw	s1, -12(a1)
	add	s1, s1, a0
	lbu	a2, 117(s1)
	bnez	a2, .LBB1_42
# %bb.38:
	lw	s0, 124(s1)
	beqz	s0, .LBB1_7
# %bb.39:
	lbu	a2, 28(s0)
	bnez	a2, .LBB1_41
# %bb.40:
	mv	s2, a0
	mv	a0, s0
	call	_ZNKSt5ctypeIcE13_M_widen_initEv
	lw	a0, 0(s0)
	lw	a2, 24(a0)
	li	a1, 32
	mv	a0, s0
	jalr	a2
	mv	a0, s2
	lw	a1, 0(s2)
.LBB1_41:
	li	a2, 1
	sb	a2, 117(s1)
.LBB1_42:
	li	a2, 32
	sb	a2, 116(s1)
	li	a2, 10
	sb	a2, 816(sp)
	lw	a1, -12(a1)
	add	a1, a1, a0
	lw	a1, 8(a1)
	bnez	a1, .LBB1_44
# %bb.43:
	li	a1, 10
	call	_ZNSo3putEc
	j	.LBB1_45
.LBB1_44:
	addi	a1, sp, 816
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.LBB1_45:
	lui	a0, %hi(_ZSt4cout)
	lw	a1, %lo(_ZSt4cout)(a0)
	lw	a2, -12(a1)
	addi	a0, a0, %lo(_ZSt4cout)
	add	a2, a2, a0
	lw	a3, 12(a2)
	andi	a3, a3, -261
	addi	a3, a3, 4
	sw	a3, 12(a2)
	lw	a1, -12(a1)
	add	a1, a1, a0
	li	a2, 3
	sw	a2, 4(a1)
	lui	a1, %hi(.LCPI1_1)
	fld	fa0, %lo(.LCPI1_1)(a1)
	call	_ZNSo9_M_insertIdEERSoT_
	li	a1, 32
	sb	a1, 816(sp)
	lw	a1, 0(a0)
	lw	a1, -12(a1)
	add	a1, a1, a0
	lw	a1, 8(a1)
	bnez	a1, .LBB1_47
# %bb.46:
	li	a1, 32
	mv	s0, a0
	call	_ZNSo3putEc
	mv	a0, s0
	j	.LBB1_48
.LBB1_47:
	addi	a1, sp, 816
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.LBB1_48:
	lw	a1, 0(a0)
	lw	a1, -12(a1)
	add	a1, a1, a0
	lw	a2, 12(a1)
	andi	a2, a2, -261
	addi	a2, a2, 256
	sw	a2, 12(a1)
	lui	a1, %hi(.LCPI1_2)
	fld	fa0, %lo(.LCPI1_2)(a1)
	call	_ZNSo9_M_insertIdEERSoT_
	li	a1, 32
	sb	a1, 816(sp)
	lw	a1, 0(a0)
	lw	a1, -12(a1)
	add	a1, a1, a0
	lw	a1, 8(a1)
	bnez	a1, .LBB1_50
# %bb.49:
	li	a1, 32
	mv	s0, a0
	call	_ZNSo3putEc
	mv	a0, s0
	j	.LBB1_51
.LBB1_50:
	addi	a1, sp, 816
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.LBB1_51:
	lw	a1, 0(a0)
	lw	a1, -12(a1)
	add	a1, a1, a0
	lw	a2, 12(a1)
	andi	a2, a2, -261
	sw	a2, 12(a1)
	lui	a1, %hi(.LCPI1_3)
	fld	fa0, %lo(.LCPI1_3)(a1)
	call	_ZNSo9_M_insertIdEERSoT_
	li	a1, 32
	sb	a1, 816(sp)
	lw	a1, 0(a0)
	lw	a1, -12(a1)
	add	a1, a1, a0
	lw	a1, 8(a1)
	bnez	a1, .LBB1_53
# %bb.52:
	li	a1, 32
	mv	s0, a0
	call	_ZNSo3putEc
	mv	a0, s0
	j	.LBB1_54
.LBB1_53:
	addi	a1, sp, 816
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.LBB1_54:
	lui	a1, %hi(.LCPI1_4)
	fld	fa0, %lo(.LCPI1_4)(a1)
	call	_ZNSo9_M_insertIdEERSoT_
	li	a1, 32
	sb	a1, 816(sp)
	lw	a1, 0(a0)
	lw	a1, -12(a1)
	add	a1, a1, a0
	lw	a1, 8(a1)
	bnez	a1, .LBB1_56
# %bb.55:
	li	a1, 32
	mv	s0, a0
	call	_ZNSo3putEc
	mv	a0, s0
	j	.LBB1_57
.LBB1_56:
	addi	a1, sp, 816
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.LBB1_57:
	lui	a1, 262101
	addi	a1, a1, 1365
	sw	a1, 28(sp)
	lui	a1, 349525
	addi	a2, a1, 1365
	sw	a2, 24(sp)
	sw	a2, 20(sp)
	addi	a1, sp, 16
	sw	a2, 16(sp)
	call	_ZNSo9_M_insertIeEERSoT_
	li	a1, 32
	sb	a1, 816(sp)
	lw	a1, 0(a0)
	lw	a1, -12(a1)
	add	a1, a1, a0
	lw	a1, 8(a1)
	bnez	a1, .LBB1_59
# %bb.58:
	li	a1, 32
	mv	s0, a0
	call	_ZNSo3putEc
	mv	a0, s0
	j	.LBB1_60
.LBB1_59:
	addi	a1, sp, 816
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.LBB1_60:
	lw	a1, 0(a0)
	lw	a1, -12(a1)
	add	a1, a1, a0
	lw	a2, 12(a1)
	li	a3, 1
	slli	a3, a3, 11
	or	a2, a2, a3
	sw	a2, 12(a1)
	li	a1, 5
	call	_ZNSolsEi
	lw	a1, 0(a0)
	lw	a2, -12(a1)
	add	a2, a2, a0
	lw	a3, 12(a2)
	lui	a4, 1048575
	addi	a4, a4, 2047
	and	a3, a3, a4
	sw	a3, 12(a2)
	li	a2, 10
	sb	a2, 816(sp)
	lw	a1, -12(a1)
	add	a1, a1, a0
	lw	a1, 8(a1)
	bnez	a1, .LBB1_62
# %bb.61:
	li	a1, 10
	call	_ZNSo3putEc
	j	.LBB1_63
.LBB1_62:
	addi	a1, sp, 816
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.LBB1_63:
	li	a0, 3
	sw	a0, 572(sp)
	li	a0, 4
	sw	a0, 576(sp)
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	addi	a1, sp, 572
	call	_ZlsRSoRK1P
	li	a1, 32
	sb	a1, 816(sp)
	lw	a1, 0(a0)
	lw	a1, -12(a1)
	add	a1, a1, a0
	lw	a1, 8(a1)
	bnez	a1, .LBB1_65
# %bb.64:
	li	a1, 32
	mv	s0, a0
	call	_ZNSo3putEc
	mv	a0, s0
	j	.LBB1_66
.LBB1_65:
	addi	a1, sp, 816
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.LBB1_66:
	lui	a1, 1
	addi	a1, a1, 564
	call	_ZNSo9_M_insertIPKvEERSoT_
	mv	s1, a0
	li	a0, 32
	sb	a0, 816(sp)
	lw	a0, 0(s1)
	lw	a0, -12(a0)
	add	a0, a0, s1
	lw	a0, 8(a0)
	bnez	a0, .LBB1_68
# %bb.67:
	li	a1, 32
	mv	a0, s1
	call	_ZNSo3putEc
	j	.LBB1_69
.LBB1_68:
	addi	a1, sp, 816
	li	a2, 1
	mv	a0, s1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
	mv	s1, a0
.LBB1_69:
	lui	a0, %hi(.L.str.2)
	addi	a1, a0, %lo(.L.str.2)
	li	a2, 2
	mv	a0, s1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
	li	a0, 32
	sb	a0, 816(sp)
	lw	a0, 0(s1)
	lw	a0, -12(a0)
	add	a0, a0, s1
	lw	a0, 8(a0)
	bnez	a0, .LBB1_71
# %bb.70:
	li	a1, 32
	mv	a0, s1
	call	_ZNSo3putEc
	j	.LBB1_72
.LBB1_71:
	addi	a1, sp, 816
	li	a2, 1
	mv	a0, s1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
	mv	s1, a0
.LBB1_72:
	addi	s2, sp, 824
	sw	s2, 816(sp)
	lui	a0, 1831
	addi	a0, a0, 1139
	sw	a0, 824(sp)
	li	a0, 3
	sw	a0, 820(sp)
.Ltmp0:
	li	a2, 3
	mv	a0, s1
	mv	a1, s2
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp1:
# %bb.73:
	li	a1, 32
	sb	a1, 336(sp)
	lw	a1, 0(a0)
	lw	a1, -12(a1)
	add	a1, a1, a0
	lw	a1, 8(a1)
	bnez	a1, .LBB1_75
# %bb.74:
.Ltmp4:
	li	a1, 32
	mv	s0, a0
	call	_ZNSo3putEc
	mv	a0, s0
.Ltmp5:
	j	.LBB1_76
.LBB1_75:
.Ltmp2:
	addi	a1, sp, 336
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp3:
.LBB1_76:
.Ltmp6:
	li	a1, -3
	call	_ZNSolsEs
.Ltmp7:
# %bb.77:
	li	a1, 32
	sb	a1, 336(sp)
	lw	a1, 0(a0)
	lw	a1, -12(a1)
	add	a1, a1, a0
	lw	a1, 8(a1)
	bnez	a1, .LBB1_79
# %bb.78:
.Ltmp10:
	li	a1, 32
	mv	s0, a0
	call	_ZNSo3putEc
.Ltmp11:
	j	.LBB1_81
.LBB1_79:
.Ltmp8:
	addi	a1, sp, 336
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp9:
# %bb.80:
	mv	s0, a0
.LBB1_81:
	li	a1, 117
	sb	a1, 336(sp)
	lw	a1, 0(s0)
	lw	a1, -12(a1)
	add	a1, a1, s0
	lw	a1, 8(a1)
	bnez	a1, .LBB1_83
# %bb.82:
.Ltmp14:
	li	a1, 117
	mv	a0, s0
	call	_ZNSo3putEc
.Ltmp15:
	j	.LBB1_85
.LBB1_83:
.Ltmp12:
	addi	a1, sp, 336
	li	a2, 1
	mv	a0, s0
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp13:
# %bb.84:
	mv	s0, a0
.LBB1_85:
	li	a1, 32
	sb	a1, 336(sp)
	lw	a1, 0(s0)
	lw	a1, -12(a1)
	add	a1, a1, s0
	lw	a1, 8(a1)
	bnez	a1, .LBB1_87
# %bb.86:
.Ltmp18:
	li	a1, 32
	mv	a0, s0
	call	_ZNSo3putEc
	mv	a0, s0
.Ltmp19:
	j	.LBB1_88
.LBB1_87:
.Ltmp16:
	addi	a1, sp, 336
	li	a2, 1
	mv	a0, s0
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp17:
.LBB1_88:
.Ltmp20:
	lui	a1, 549086
	addi	a1, a1, -135
	lui	a2, 7
	addi	a2, a2, 72
	call	_ZNSo9_M_insertIxEERSoT_
.Ltmp21:
# %bb.89:
	li	a1, 32
	sb	a1, 336(sp)
	lw	a1, 0(a0)
	lw	a1, -12(a1)
	add	a1, a1, a0
	lw	a1, 8(a1)
	bnez	a1, .LBB1_91
# %bb.90:
.Ltmp24:
	li	a1, 32
	mv	s0, a0
	call	_ZNSo3putEc
	mv	a0, s0
.Ltmp25:
	j	.LBB1_92
.LBB1_91:
.Ltmp22:
	addi	a1, sp, 336
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp23:
.LBB1_92:
.Ltmp26:
	li	a1, -1
	li	a2, -1
	call	_ZNSo9_M_insertIyEERSoT_
.Ltmp27:
# %bb.93:
	li	a1, 10
	sb	a1, 336(sp)
	lw	a1, 0(a0)
	lw	a1, -12(a1)
	add	a1, a1, a0
	lw	a1, 8(a1)
	bnez	a1, .LBB1_95
# %bb.94:
.Ltmp30:
	li	a1, 10
	call	_ZNSo3putEc
.Ltmp31:
	j	.LBB1_96
.LBB1_95:
.Ltmp28:
	addi	a1, sp, 336
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp29:
.LBB1_96:
	lw	a0, 816(sp)
	beq	a0, s2, .LBB1_98
# %bb.97:
	call	_ZdlPv
.LBB1_98:
	addi	s3, sp, 1092
	sw	zero, 1092(sp)
	sw	zero, 1096(sp)
	sw	s3, 1100(sp)
	sw	s3, 1104(sp)
	sw	zero, 1108(sp)
	lui	a0, %hi(.L.str.4)
	addi	a0, a0, %lo(.L.str.4)
	sw	a0, 572(sp)
	lui	a1, %hi(.L.str.5)
	addi	a1, a1, %lo(.L.str.5)
	sw	a1, 576(sp)
	sw	a0, 580(sp)
	lui	a0, %hi(.L.str.6)
	addi	a0, a0, %lo(.L.str.6)
	sw	a0, 584(sp)
	li	s4, 16
	addi	s5, sp, 572
	li	s6, 1
	li	s7, 16
	j	.LBB1_100
.LBB1_99:                               #   in Loop: Header=BB1_100 Depth=1
	addi	s7, s7, -4
	addi	s5, s5, 4
	beqz	s7, .LBB1_113
.LBB1_100:                              # =>This Inner Loop Header: Depth=1
	lw	s1, 0(s5)
	sw	s2, 816(sp)
	beqz	s1, .LBB1_111
# %bb.101:                              #   in Loop: Header=BB1_100 Depth=1
	mv	a0, s1
	call	strlen
	mv	s0, a0
	sw	a0, 336(sp)
	mv	a0, s2
	bltu	s0, s4, .LBB1_104
# %bb.102:                              #   in Loop: Header=BB1_100 Depth=1
.Ltmp33:
	addi	a0, sp, 816
	addi	a1, sp, 336
	li	a2, 0
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERjj
.Ltmp34:
# %bb.103:                              #   in Loop: Header=BB1_100 Depth=1
	lw	a1, 336(sp)
	sw	a0, 816(sp)
	sw	a1, 824(sp)
.LBB1_104:                              #   in Loop: Header=BB1_100 Depth=1
	beqz	s0, .LBB1_108
# %bb.105:                              #   in Loop: Header=BB1_100 Depth=1
	bne	s0, s6, .LBB1_107
# %bb.106:                              #   in Loop: Header=BB1_100 Depth=1
	lbu	a1, 0(s1)
	sb	a1, 0(a0)
	j	.LBB1_108
.LBB1_107:                              #   in Loop: Header=BB1_100 Depth=1
	mv	a1, s1
	mv	a2, s0
	call	memcpy
.LBB1_108:                              #   in Loop: Header=BB1_100 Depth=1
	lw	a0, 336(sp)
	lw	a1, 816(sp)
	sw	a0, 820(sp)
	add	a0, a0, a1
	sb	zero, 0(a0)
.Ltmp36:
	addi	a0, sp, 1088
	addi	a1, sp, 816
	call	_ZNSt3mapINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEiSt4lessIS5_ESaISt4pairIKS5_iEEEixEOS5_
.Ltmp37:
# %bb.109:                              #   in Loop: Header=BB1_100 Depth=1
	lw	a1, 0(a0)
	addi	a1, a1, 1
	sw	a1, 0(a0)
	lw	a0, 816(sp)
	beq	a0, s2, .LBB1_99
# %bb.110:                              #   in Loop: Header=BB1_100 Depth=1
	call	_ZdlPv
	j	.LBB1_99
.LBB1_111:
.Ltmp450:
	lui	a0, %hi(.L.str.30)
	addi	a0, a0, %lo(.L.str.30)
	call	_ZSt19__throw_logic_errorPKc
.Ltmp451:
# %bb.112:
.LBB1_113:
	lw	s0, 1100(sp)
	bne	s0, s3, .LBB1_124
.LBB1_114:
	addi	s9, sp, 824
	sw	s9, 816(sp)
	lui	a0, 1862
	lw	a1, 1096(sp)
	addi	a0, a0, 355
	sw	a0, 824(sp)
	li	a0, 3
	sw	a0, 820(sp)
	mv	a2, s3
	beqz	a1, .LBB1_146
# %bb.115:
	mv	s5, s3
	j	.LBB1_117
.LBB1_116:                              #   in Loop: Header=BB1_117 Depth=1
	srli	a1, a0, 29
	andi	a1, a1, 4
	add	a1, a1, s1
	lw	a1, 8(a1)
	beqz	a1, .LBB1_134
.LBB1_117:                              # =>This Inner Loop Header: Depth=1
	mv	s1, a1
	lw	s0, 20(a1)
	mv	s2, s5
	beqz	s0, .LBB1_121
# %bb.118:                              #   in Loop: Header=BB1_117 Depth=1
	li	a0, 3
	mv	a2, s0
	bltu	s0, a0, .LBB1_120
# %bb.119:                              #   in Loop: Header=BB1_117 Depth=1
	li	a2, 3
.LBB1_120:                              #   in Loop: Header=BB1_117 Depth=1
	lw	a0, 16(s1)
	mv	a1, s9
	call	memcmp
	bnez	a0, .LBB1_122
.LBB1_121:                              #   in Loop: Header=BB1_117 Depth=1
	addi	a0, s0, -3
.LBB1_122:                              #   in Loop: Header=BB1_117 Depth=1
	mv	s5, s2
	bltz	a0, .LBB1_116
# %bb.123:                              #   in Loop: Header=BB1_117 Depth=1
	mv	s5, s1
	j	.LBB1_116
.LBB1_124:
	lui	a0, %hi(_ZSt4cout)
	addi	s2, a0, %lo(_ZSt4cout)
	li	s4, 61
	li	s5, 32
	j	.LBB1_127
.LBB1_125:                              #   in Loop: Header=BB1_127 Depth=1
.Ltmp49:
	li	a1, 32
	call	_ZNSo3putEc
.Ltmp50:
.LBB1_126:                              #   in Loop: Header=BB1_127 Depth=1
	mv	a0, s0
	call	_ZSt18_Rb_tree_incrementPSt18_Rb_tree_node_base
	mv	s0, a0
	beq	a0, s3, .LBB1_114
.LBB1_127:                              # =>This Inner Loop Header: Depth=1
	lw	a1, 16(s0)
	lw	a2, 20(s0)
.Ltmp39:
	mv	a0, s2
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp40:
# %bb.128:                              #   in Loop: Header=BB1_127 Depth=1
	sb	s4, 816(sp)
	lw	a1, 0(a0)
	lw	a1, -12(a1)
	add	a1, a1, a0
	lw	a1, 8(a1)
	beqz	a1, .LBB1_130
# %bb.129:                              #   in Loop: Header=BB1_127 Depth=1
.Ltmp41:
	addi	a1, sp, 816
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp42:
	j	.LBB1_131
.LBB1_130:                              #   in Loop: Header=BB1_127 Depth=1
.Ltmp43:
	li	a1, 61
	mv	s1, a0
	call	_ZNSo3putEc
	mv	a0, s1
.Ltmp44:
.LBB1_131:                              #   in Loop: Header=BB1_127 Depth=1
	lw	a1, 40(s0)
.Ltmp45:
	call	_ZNSolsEi
.Ltmp46:
# %bb.132:                              #   in Loop: Header=BB1_127 Depth=1
	sb	s5, 816(sp)
	lw	a1, 0(a0)
	lw	a1, -12(a1)
	add	a1, a1, a0
	lw	a1, 8(a1)
	beqz	a1, .LBB1_125
# %bb.133:                              #   in Loop: Header=BB1_127 Depth=1
.Ltmp47:
	addi	a1, sp, 816
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp48:
	j	.LBB1_126
.LBB1_134:
	mv	a2, s3
	beq	s5, s3, .LBB1_146
# %bb.135:
	mv	a1, s2
	bltz	a0, .LBB1_137
# %bb.136:
	mv	a1, s1
.LBB1_137:
	lw	s4, 20(a1)
	beqz	s4, .LBB1_143
# %bb.138:
	li	a1, 3
	mv	a2, s4
	bltu	s4, a1, .LBB1_140
# %bb.139:
	li	a2, 3
.LBB1_140:
	bltz	a0, .LBB1_142
# %bb.141:
	mv	s2, s1
.LBB1_142:
	lw	a1, 16(s2)
	mv	a0, s9
	call	memcmp
	bnez	a0, .LBB1_144
.LBB1_143:
	li	a0, 3
	sub	a0, a0, s4
.LBB1_144:
	mv	a2, s3
	bltz	a0, .LBB1_146
# %bb.145:
	mv	a2, s5
.LBB1_146:
	xor	a0, a2, s3
	snez	a1, a0
.Ltmp52:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZNSo9_M_insertImEERSoT_
.Ltmp53:
# %bb.147:
	lw	a1, 1108(sp)
.Ltmp54:
	call	_ZNSo9_M_insertImEERSoT_
.Ltmp55:
# %bb.148:
	li	a1, 10
	sb	a1, 572(sp)
	lw	a1, 0(a0)
	lw	a1, -12(a1)
	add	a1, a1, a0
	lw	a1, 8(a1)
	bnez	a1, .LBB1_150
# %bb.149:
.Ltmp58:
	li	a1, 10
	call	_ZNSo3putEc
.Ltmp59:
	j	.LBB1_151
.LBB1_150:
.Ltmp56:
	addi	a1, sp, 572
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp57:
.LBB1_151:
	lw	a0, 816(sp)
	beq	a0, s9, .LBB1_153
# %bb.152:
	call	_ZdlPv
.LBB1_153:
	sw	s9, 816(sp)
	lui	a0, 1862
	addi	a0, a0, 355
	sw	a0, 824(sp)
	li	a0, 3
	sw	a0, 820(sp)
.Ltmp61:
	addi	a0, sp, 1088
	addi	a1, sp, 816
	call	_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE11equal_rangeERS7_
.Ltmp62:
# %bb.154:
.Ltmp63:
	mv	a2, a0
	mv	a3, a1
	addi	a0, sp, 1088
	mv	a1, a2
	mv	a2, a3
	call	_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE12_M_erase_auxESt23_Rb_tree_const_iteratorIS8_ESG_
.Ltmp64:
# %bb.155:
	lw	a0, 816(sp)
	beq	a0, s9, .LBB1_157
# %bb.156:
	call	_ZdlPv
.LBB1_157:
	li	a0, 5
	sw	a0, 816(sp)
	li	a0, 1
	sw	a0, 820(sp)
	li	a1, 3
	sw	a1, 824(sp)
	sw	a0, 828(sp)
.Ltmp66:
	addi	a0, sp, 1064
	addi	a1, sp, 816
	li	a2, 4
	addi	a3, sp, 572
	addi	a4, sp, 336
	call	_ZNSt3setIiSt4lessIiESaIiEEC2ESt16initializer_listIiERKS1_RKS2_
.Ltmp67:
# %bb.158:
	lw	s1, 1076(sp)
	addi	s0, sp, 1068
	beq	s1, s0, .LBB1_162
# %bb.159:
	lui	a0, %hi(_ZSt4cout)
	addi	s2, a0, %lo(_ZSt4cout)
.LBB1_160:                              # =>This Inner Loop Header: Depth=1
	lw	a1, 16(s1)
.Ltmp69:
	mv	a0, s2
	call	_ZNSolsEi
.Ltmp70:
# %bb.161:                              #   in Loop: Header=BB1_160 Depth=1
	mv	a0, s1
	call	_ZSt18_Rb_tree_incrementPKSt18_Rb_tree_node_base
	mv	s1, a0
	bne	a0, s0, .LBB1_160
.LBB1_162:
	lui	a0, %hi(_ZSt4cout)
	lw	a1, %lo(_ZSt4cout)(a0)
	li	a2, 10
	sb	a2, 816(sp)
	lw	a1, -12(a1)
	addi	a0, a0, %lo(_ZSt4cout)
	add	a1, a1, a0
	lw	a1, 8(a1)
	bnez	a1, .LBB1_164
# %bb.163:
.Ltmp74:
	li	a1, 10
	call	_ZNSo3putEc
.Ltmp75:
	j	.LBB1_165
.LBB1_164:
.Ltmp72:
	addi	a1, sp, 816
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp73:
.LBB1_165:
	li	s1, 0
	addi	s6, sp, 1060
	sw	s6, 1036(sp)
	li	a0, 1
	sw	a0, 1040(sp)
	sw	zero, 1044(sp)
	sw	zero, 1048(sp)
	lui	a0, 260096
	sw	a0, 1052(sp)
	sw	zero, 1056(sp)
	sw	zero, 1060(sp)
	addi	s2, sp, 580
	lui	a0, %hi(.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits+1)
	addi	s4, a0, %lo(.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits+1)
	li	s5, 2
	li	s7, 10
	lui	a0, %hi(.L.str.7)
	addi	s3, a0, %lo(.L.str.7)
	li	s8, 100
	j	.LBB1_167
.LBB1_166:                              #   in Loop: Header=BB1_167 Depth=1
	addi	s1, s1, 1
	addi	s4, s4, 2
	beq	s1, s8, .LBB1_180
.LBB1_167:                              # =>This Inner Loop Header: Depth=1
	sltiu	a0, s1, 10
	sub	a1, s5, a0
	sw	s2, 572(sp)
.Ltmp77:
	addi	a0, sp, 572
	li	a2, 45
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructEjc
.Ltmp78:
# %bb.168:                              #   in Loop: Header=BB1_167 Depth=1
	lw	a0, 572(sp)
	bltu	s1, s7, .LBB1_170
# %bb.169:                              #   in Loop: Header=BB1_167 Depth=1
	lbu	a1, 0(s4)
	sb	a1, 1(a0)
	lbu	a1, -1(s4)
	j	.LBB1_171
.LBB1_170:                              #   in Loop: Header=BB1_167 Depth=1
	ori	a1, s1, 48
.LBB1_171:                              #   in Loop: Header=BB1_167 Depth=1
	sb	a1, 0(a0)
.Ltmp80:
	addi	a0, sp, 572
	li	a4, 1
	li	a1, 0
	li	a2, 0
	mv	a3, s3
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj
.Ltmp81:
# %bb.172:                              #   in Loop: Header=BB1_167 Depth=1
	sw	s9, 816(sp)
	lw	a1, 0(a0)
	addi	s0, a0, 8
	beq	a1, s0, .LBB1_174
# %bb.173:                              #   in Loop: Header=BB1_167 Depth=1
	lw	a2, 8(a0)
	sw	a2, 824(sp)
	lw	s10, 4(a0)
	sw	a1, 816(sp)
	j	.LBB1_175
.LBB1_174:                              #   in Loop: Header=BB1_167 Depth=1
	lw	s10, 4(a0)
	addi	a2, s10, 1
	mv	s11, a0
	mv	a0, s9
	call	memcpy
	mv	a0, s11
.LBB1_175:                              #   in Loop: Header=BB1_167 Depth=1
	sw	s10, 820(sp)
	sw	s0, 0(a0)
	sw	zero, 4(a0)
	sb	zero, 8(a0)
.Ltmp83:
	addi	a0, sp, 1036
	addi	a1, sp, 816
	call	_ZNSt8__detail9_Map_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS6_iESaIS9_ENS_10_Select1stESt8equal_toIS6_ESt4hashIS6_ENS_18_Mod_range_hashingENS_20_Default_ranged_hashENS_20_Prime_rehash_policyENS_17_Hashtable_traitsILb1ELb0ELb1EEELb1EEixEOS6_
.Ltmp84:
# %bb.176:                              #   in Loop: Header=BB1_167 Depth=1
	sw	s1, 0(a0)
	lw	a0, 816(sp)
	beq	a0, s9, .LBB1_178
# %bb.177:                              #   in Loop: Header=BB1_167 Depth=1
	call	_ZdlPv
.LBB1_178:                              #   in Loop: Header=BB1_167 Depth=1
	lw	a0, 572(sp)
	beq	a0, s2, .LBB1_166
# %bb.179:                              #   in Loop: Header=BB1_167 Depth=1
	call	_ZdlPv
	j	.LBB1_166
.LBB1_180:
	lw	a0, 1044(sp)
	bnez	a0, .LBB1_182
# %bb.181:
	li	a1, 0
	j	.LBB1_184
.LBB1_182:
	li	a1, 0
.LBB1_183:                              # =>This Inner Loop Header: Depth=1
	lw	a2, 28(a0)
	lw	a0, 0(a0)
	add	a1, a1, a2
	bnez	a0, .LBB1_183
.LBB1_184:
.Ltmp86:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZNSolsEi
.Ltmp87:
# %bb.185:
	mv	s1, a0
	li	a0, 32
	sb	a0, 816(sp)
	lw	a0, 0(s1)
	lw	a0, -12(a0)
	add	a0, a0, s1
	lw	a0, 8(a0)
	bnez	a0, .LBB1_187
# %bb.186:
.Ltmp90:
	li	a1, 32
	mv	a0, s1
	call	_ZNSo3putEc
.Ltmp91:
	j	.LBB1_189
.LBB1_187:
.Ltmp88:
	addi	a1, sp, 816
	li	a2, 1
	mv	a0, s1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp89:
# %bb.188:
	mv	s1, a0
.LBB1_189:
	sw	s9, 816(sp)
	lui	a0, 3
	addi	a0, a0, 1899
	sh	a0, 824(sp)
	li	a0, 2
	sw	a0, 820(sp)
	sb	zero, 826(sp)
.Ltmp93:
	addi	a0, sp, 1036
	addi	a1, sp, 816
	call	_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE4findERS7_
.Ltmp94:
# %bb.190:
	bnez	a0, .LBB1_193
# %bb.191:
.Ltmp447:
	lui	a0, %hi(.L.str.31)
	addi	a0, a0, %lo(.L.str.31)
	call	_ZSt20__throw_out_of_rangePKc
.Ltmp448:
# %bb.192:
.LBB1_193:
	lw	a1, 28(a0)
.Ltmp95:
	mv	a0, s1
	call	_ZNSolsEi
.Ltmp96:
# %bb.194:
	mv	s1, a0
	li	a0, 32
	sb	a0, 572(sp)
	lw	a0, 0(s1)
	lw	a0, -12(a0)
	add	a0, a0, s1
	lw	a0, 8(a0)
	bnez	a0, .LBB1_196
# %bb.195:
.Ltmp99:
	li	a1, 32
	mv	a0, s1
	call	_ZNSo3putEc
.Ltmp100:
	j	.LBB1_198
.LBB1_196:
.Ltmp97:
	addi	a1, sp, 572
	li	a2, 1
	mv	a0, s1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp98:
# %bb.197:
	mv	s1, a0
.LBB1_198:
	sw	s2, 572(sp)
	li	a0, 120
	sh	a0, 580(sp)
	li	a0, 1
	sw	a0, 576(sp)
.Ltmp101:
	addi	a0, sp, 1036
	addi	a1, sp, 572
	call	_ZNKSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE4findERS7_
.Ltmp102:
# %bb.199:
	snez	a1, a0
.Ltmp103:
	mv	a0, s1
	call	_ZNSo9_M_insertImEERSoT_
.Ltmp104:
# %bb.200:
	li	a1, 10
	sb	a1, 336(sp)
	lw	a1, 0(a0)
	lw	a1, -12(a1)
	add	a1, a1, a0
	lw	a1, 8(a1)
	bnez	a1, .LBB1_202
# %bb.201:
.Ltmp107:
	li	a1, 10
	call	_ZNSo3putEc
.Ltmp108:
	j	.LBB1_203
.LBB1_202:
.Ltmp105:
	addi	a1, sp, 336
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp106:
.LBB1_203:
	lw	a0, 572(sp)
	beq	a0, s2, .LBB1_205
# %bb.204:
	call	_ZdlPv
.LBB1_205:
	lw	a0, 816(sp)
	beq	a0, s9, .LBB1_207
# %bb.206:
	call	_ZdlPv
.LBB1_207:
	addi	s0, sp, 1024
	sw	s0, 1028(sp)
	sw	s0, 1024(sp)
	sw	zero, 1032(sp)
.Ltmp110:
	li	a0, 12
	call	_Znwj
.Ltmp111:
# %bb.208:
	li	a1, 3
	sw	a1, 8(a0)
	addi	a1, sp, 1024
	call	_ZNSt8__detail15_List_node_base7_M_hookEPS0_
	lw	a0, 1032(sp)
	addi	a0, a0, 1
	sw	a0, 1032(sp)
.Ltmp112:
	li	a0, 12
	call	_Znwj
.Ltmp113:
# %bb.209:
	li	a1, 1
	sw	a1, 8(a0)
	addi	a1, sp, 1024
	call	_ZNSt8__detail15_List_node_base7_M_hookEPS0_
	lw	a0, 1032(sp)
	addi	a0, a0, 1
	sw	a0, 1032(sp)
.Ltmp114:
	li	a0, 12
	call	_Znwj
.Ltmp115:
# %bb.210:
	li	a1, 2
	sw	a1, 8(a0)
	addi	a1, sp, 1024
	addi	s0, sp, 1024
	call	_ZNSt8__detail15_List_node_base7_M_hookEPS0_
	lw	a0, 1032(sp)
	addi	a0, a0, 1
	sw	a0, 1032(sp)
.Ltmp117:
	addi	a0, sp, 1024
	call	_ZNSt7__cxx114listIiSaIiEE4sortEv
.Ltmp118:
# %bb.211:
	addi	a0, sp, 1024
	call	_ZNSt8__detail15_List_node_base10_M_reverseEv
	lw	s1, 1024(sp)
	bne	s1, s0, .LBB1_214
.LBB1_212:
	lui	a0, %hi(_ZSt4cout)
	lw	a1, %lo(_ZSt4cout)(a0)
	li	a2, 10
	sb	a2, 816(sp)
	lw	a1, -12(a1)
	addi	a0, a0, %lo(_ZSt4cout)
	add	a1, a1, a0
	lw	a1, 8(a1)
	bnez	a1, .LBB1_220
# %bb.213:
.Ltmp128:
	li	a1, 10
	call	_ZNSo3putEc
.Ltmp129:
	j	.LBB1_221
.LBB1_214:
	lui	a0, %hi(_ZSt4cout)
	addi	s0, a0, %lo(_ZSt4cout)
	li	s2, 44
	addi	s3, sp, 1024
	j	.LBB1_217
.LBB1_215:                              #   in Loop: Header=BB1_217 Depth=1
.Ltmp123:
	li	a1, 44
	call	_ZNSo3putEc
.Ltmp124:
.LBB1_216:                              #   in Loop: Header=BB1_217 Depth=1
	lw	s1, 0(s1)
	beq	s1, s3, .LBB1_212
.LBB1_217:                              # =>This Inner Loop Header: Depth=1
	lw	a1, 8(s1)
.Ltmp119:
	mv	a0, s0
	call	_ZNSolsEi
.Ltmp120:
# %bb.218:                              #   in Loop: Header=BB1_217 Depth=1
	sb	s2, 816(sp)
	lw	a1, 0(a0)
	lw	a1, -12(a1)
	add	a1, a1, a0
	lw	a1, 8(a1)
	beqz	a1, .LBB1_215
# %bb.219:                              #   in Loop: Header=BB1_217 Depth=1
.Ltmp121:
	addi	a1, sp, 816
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp122:
	j	.LBB1_216
.LBB1_220:
.Ltmp126:
	addi	a1, sp, 816
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp127:
.LBB1_221:
.Ltmp131:
	addi	a0, sp, 816
	call	_ZNSt7__cxx1118basic_stringstreamIcSt11char_traitsIcESaIcEEC1Ev
.Ltmp132:
# %bb.222:
	addi	a0, sp, 824
.Ltmp134:
	li	a1, 1
	call	_ZNSolsEi
.Ltmp135:
# %bb.223:
	mv	s0, a0
	li	a0, 32
	sb	a0, 572(sp)
	lw	a0, 0(s0)
	lw	a0, -12(a0)
	add	a0, a0, s0
	lw	a0, 8(a0)
	bnez	a0, .LBB1_225
# %bb.224:
.Ltmp138:
	li	a1, 32
	mv	a0, s0
	call	_ZNSo3putEc
.Ltmp139:
	j	.LBB1_227
.LBB1_225:
.Ltmp136:
	addi	a1, sp, 572
	li	a2, 1
	mv	a0, s0
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp137:
# %bb.226:
	mv	s0, a0
.LBB1_227:
.Ltmp140:
	lui	a0, %hi(.LCPI1_5)
	fld	fa0, %lo(.LCPI1_5)(a0)
	mv	a0, s0
	call	_ZNSo9_M_insertIdEERSoT_
.Ltmp141:
# %bb.228:
.Ltmp142:
	lui	a1, %hi(.L.str.10)
	addi	a1, a1, %lo(.L.str.10)
	li	a2, 5
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp143:
# %bb.229:
	addi	s7, sp, 784
	sw	s7, 776(sp)
	sw	zero, 780(sp)
	sb	zero, 784(sp)
.Ltmp145:
	addi	a0, sp, 816
	addi	a1, sp, 812
	call	_ZNSirsERi
.Ltmp146:
# %bb.230:
.Ltmp147:
	addi	a1, sp, 800
	call	_ZNSi10_M_extractIdEERSiRT_
.Ltmp148:
# %bb.231:
.Ltmp149:
	addi	a1, sp, 776
	call	_ZStrsIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EE
.Ltmp150:
# %bb.232:
	lw	a1, 812(sp)
.Ltmp151:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZNSolsEi
.Ltmp152:
# %bb.233:
	mv	s0, a0
	li	a0, 47
	sb	a0, 572(sp)
	lw	a0, 0(s0)
	lw	a0, -12(a0)
	add	a0, a0, s0
	lw	a0, 8(a0)
	bnez	a0, .LBB1_235
# %bb.234:
.Ltmp155:
	li	a1, 47
	mv	a0, s0
	call	_ZNSo3putEc
.Ltmp156:
	j	.LBB1_237
.LBB1_235:
.Ltmp153:
	addi	a1, sp, 572
	li	a2, 1
	mv	a0, s0
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp154:
# %bb.236:
	mv	s0, a0
.LBB1_237:
	fld	fa0, 800(sp)
.Ltmp157:
	mv	a0, s0
	call	_ZNSo9_M_insertIdEERSoT_
.Ltmp158:
# %bb.238:
	mv	s0, a0
	li	a0, 47
	sb	a0, 572(sp)
	lw	a0, 0(s0)
	lw	a0, -12(a0)
	add	a0, a0, s0
	lw	a0, 8(a0)
	bnez	a0, .LBB1_240
# %bb.239:
.Ltmp161:
	li	a1, 47
	mv	a0, s0
	call	_ZNSo3putEc
.Ltmp162:
	j	.LBB1_242
.LBB1_240:
.Ltmp159:
	addi	a1, sp, 572
	li	a2, 1
	mv	a0, s0
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp160:
# %bb.241:
	mv	s0, a0
.LBB1_242:
	lw	a1, 776(sp)
	lw	a2, 780(sp)
.Ltmp163:
	mv	a0, s0
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp164:
# %bb.243:
	mv	s0, a0
	li	a0, 32
	sb	a0, 572(sp)
	lw	a0, 0(s0)
	lw	a0, -12(a0)
	add	a0, a0, s0
	lw	a0, 8(a0)
	bnez	a0, .LBB1_245
# %bb.244:
.Ltmp167:
	li	a1, 32
	mv	a0, s0
	call	_ZNSo3putEc
.Ltmp168:
	j	.LBB1_247
.LBB1_245:
.Ltmp165:
	addi	a1, sp, 572
	li	a2, 1
	mv	a0, s0
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp166:
# %bb.246:
	mv	s0, a0
.LBB1_247:
	lw	a0, 816(sp)
	lw	a0, -12(a0)
	addi	a1, sp, 816
	add	a0, a0, a1
	lw	a0, 20(a0)
	slli	a0, a0, 30
	srli	a1, a0, 31
.Ltmp169:
	mv	a0, s0
	call	_ZNSo9_M_insertIbEERSoT_
.Ltmp170:
# %bb.248:
	li	a1, 10
	sb	a1, 572(sp)
	lw	a1, 0(a0)
	lw	a1, -12(a1)
	add	a1, a1, a0
	lw	a1, 8(a1)
	bnez	a1, .LBB1_250
# %bb.249:
.Ltmp173:
	li	a1, 10
	call	_ZNSo3putEc
.Ltmp174:
	j	.LBB1_251
.LBB1_250:
.Ltmp171:
	addi	a1, sp, 572
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp172:
.LBB1_251:
	addi	s2, sp, 344
	sw	s2, 336(sp)
	li	a0, 29
	sw	a0, 44(sp)
.Ltmp176:
	addi	a0, sp, 336
	addi	a1, sp, 44
	li	a2, 0
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERjj
.Ltmp177:
# %bb.252:
	mv	s0, a0
	lw	s1, 44(sp)
	sw	a0, 336(sp)
	sw	s1, 344(sp)
	lui	a0, %hi(.L.str.11)
	addi	a1, a0, %lo(.L.str.11)
	li	a2, 29
	mv	a0, s0
	call	memcpy
	sw	s1, 340(sp)
	add	s0, s0, s1
	sb	zero, 0(s0)
.Ltmp179:
	addi	a0, sp, 572
	addi	a1, sp, 336
	li	a2, 8
	call	_ZNSt7__cxx1119basic_istringstreamIcSt11char_traitsIcESaIcEEC1ERKNS_12basic_stringIcS2_S3_EESt13_Ios_Openmode
.Ltmp180:
# %bb.253:
	lw	a0, 336(sp)
	beq	a0, s2, .LBB1_255
# %bb.254:
	call	_ZdlPv
.LBB1_255:
.Ltmp182:
	addi	a0, sp, 572
	addi	a1, sp, 568
	call	_ZNSirsERi
.Ltmp183:
# %bb.256:
	lw	a1, 568(sp)
.Ltmp184:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZNSolsEi
.Ltmp185:
# %bb.257:
	lw	a0, 572(sp)
	lw	a0, -12(a0)
	addi	a1, sp, 572
	add	a0, a0, a1
	lw	a1, 12(a0)
	andi	a1, a1, -75
	addi	a1, a1, 8
	sw	a1, 12(a0)
.Ltmp186:
	addi	a0, sp, 572
	addi	a1, sp, 568
	call	_ZNSirsERi
.Ltmp187:
# %bb.258:
	lui	a0, %hi(_ZSt4cout)
	lw	a1, %lo(_ZSt4cout)(a0)
	li	a2, 32
	sb	a2, 336(sp)
	lw	a1, -12(a1)
	addi	s0, a0, %lo(_ZSt4cout)
	add	a1, a1, s0
	lw	a0, 8(a1)
	bnez	a0, .LBB1_260
# %bb.259:
.Ltmp190:
	li	a1, 32
	mv	a0, s0
	call	_ZNSo3putEc
.Ltmp191:
	j	.LBB1_262
.LBB1_260:
.Ltmp188:
	addi	a1, sp, 336
	li	a2, 1
	mv	a0, s0
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp189:
# %bb.261:
	mv	s0, a0
.LBB1_262:
	lw	a1, 568(sp)
.Ltmp192:
	mv	a0, s0
	call	_ZNSolsEi
.Ltmp193:
# %bb.263:
	lw	a1, 0(a0)
	lw	a1, -12(a1)
	add	a0, a0, a1
	lw	a1, 12(a0)
	andi	a1, a1, -75
	addi	a1, a1, 2
	sw	a1, 12(a0)
.Ltmp194:
	addi	a0, sp, 572
	addi	a1, sp, 776
	call	_ZStrsIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EE
.Ltmp195:
# %bb.264:
	lw	a1, 776(sp)
	lw	a2, 780(sp)
.Ltmp196:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp197:
# %bb.265:
	lw	a0, 572(sp)
	lw	a0, -12(a0)
	addi	a1, sp, 572
	add	a0, a0, a1
	lw	a1, 12(a0)
	andi	a1, a1, -75
	addi	a1, a1, 2
	sw	a1, 12(a0)
.Ltmp198:
	addi	a0, sp, 572
	addi	a1, sp, 568
	call	_ZNSirsERi
.Ltmp199:
# %bb.266:
.Ltmp201:
	addi	a0, sp, 572
	addi	a1, sp, 567
	call	_ZStrsIcSt11char_traitsIcEERSt13basic_istreamIT_T0_ES6_RS3_
.Ltmp202:
# %bb.267:
	lw	a1, 568(sp)
.Ltmp203:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZNSolsEi
.Ltmp204:
# %bb.268:
	lbu	a1, 567(sp)
	sb	a1, 336(sp)
	lw	a2, 0(a0)
	lw	a2, -12(a2)
	add	a2, a2, a0
	lw	a2, 8(a2)
	bnez	a2, .LBB1_270
# %bb.269:
.Ltmp207:
	call	_ZNSo3putEc
.Ltmp208:
	j	.LBB1_271
.LBB1_270:
.Ltmp205:
	addi	a1, sp, 336
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp206:
.LBB1_271:
	addi	s8, sp, 548
	lw	a0, 572(sp)
	sw	s8, 540(sp)
	sw	zero, 544(sp)
	sb	zero, 548(sp)
	lw	a0, -12(a0)
	addi	s2, sp, 696
	add	a0, a0, s2
	lw	s1, 0(a0)
	beqz	s1, .LBB1_288
# %bb.272:
	li	s3, 91
	lui	s4, %hi(_ZSt4cout)
	addi	s0, s4, %lo(_ZSt4cout)
	li	s5, 93
.LBB1_273:                              # =>This Inner Loop Header: Depth=1
	lbu	a0, 28(s1)
	beqz	a0, .LBB1_275
# %bb.274:                              #   in Loop: Header=BB1_273 Depth=1
	lbu	a2, 39(s1)
	j	.LBB1_278
.LBB1_275:                              #   in Loop: Header=BB1_273 Depth=1
.Ltmp210:
	mv	a0, s1
	call	_ZNKSt5ctypeIcE13_M_widen_initEv
.Ltmp211:
# %bb.276:                              #   in Loop: Header=BB1_273 Depth=1
	lw	a0, 0(s1)
	lw	a2, 24(a0)
.Ltmp212:
	li	a1, 10
	mv	a0, s1
	jalr	a2
.Ltmp213:
# %bb.277:                              #   in Loop: Header=BB1_273 Depth=1
	mv	a2, a0
.LBB1_278:                              #   in Loop: Header=BB1_273 Depth=1
.Ltmp214:
	addi	a0, sp, 572
	addi	a1, sp, 540
	call	_ZSt7getlineIcSt11char_traitsIcESaIcEERSt13basic_istreamIT_T0_ES7_RNSt7__cxx1112basic_stringIS4_S5_T1_EES4_
.Ltmp215:
# %bb.279:                              #   in Loop: Header=BB1_273 Depth=1
	lw	a1, 0(a0)
	lw	a1, -12(a1)
	add	a0, a0, a1
	lbu	a0, 20(a0)
	andi	a0, a0, 5
	bnez	a0, .LBB1_290
# %bb.280:                              #   in Loop: Header=BB1_273 Depth=1
	lw	a0, %lo(_ZSt4cout)(s4)
	sb	s3, 336(sp)
	lw	a0, -12(a0)
	add	a0, a0, s0
	lw	a0, 8(a0)
	beqz	a0, .LBB1_282
# %bb.281:                              #   in Loop: Header=BB1_273 Depth=1
.Ltmp433:
	addi	a1, sp, 336
	li	a2, 1
	mv	a0, s0
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp434:
	j	.LBB1_283
.LBB1_282:                              #   in Loop: Header=BB1_273 Depth=1
.Ltmp435:
	li	a1, 91
	mv	a0, s0
	call	_ZNSo3putEc
.Ltmp436:
	mv	a0, s0
.LBB1_283:                              #   in Loop: Header=BB1_273 Depth=1
	lw	a1, 540(sp)
	lw	a2, 544(sp)
.Ltmp437:
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp438:
# %bb.284:                              #   in Loop: Header=BB1_273 Depth=1
	sb	s5, 336(sp)
	lw	a1, 0(a0)
	lw	a1, -12(a1)
	add	a1, a1, a0
	lw	a1, 8(a1)
	beqz	a1, .LBB1_286
# %bb.285:                              #   in Loop: Header=BB1_273 Depth=1
.Ltmp439:
	addi	a1, sp, 336
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp440:
	j	.LBB1_287
.LBB1_286:                              #   in Loop: Header=BB1_273 Depth=1
.Ltmp441:
	li	a1, 93
	call	_ZNSo3putEc
.Ltmp442:
.LBB1_287:                              #   in Loop: Header=BB1_273 Depth=1
	lw	a0, 572(sp)
	lw	a0, -12(a0)
	add	a0, a0, s2
	lw	s1, 0(a0)
	bnez	s1, .LBB1_273
.LBB1_288:
.Ltmp444:
	call	_ZSt16__throw_bad_castv
.Ltmp445:
# %bb.289:
.LBB1_290:
	lui	a0, %hi(_ZSt4cout)
	lw	a1, %lo(_ZSt4cout)(a0)
	li	a2, 10
	sb	a2, 336(sp)
	lw	a1, -12(a1)
	addi	a0, a0, %lo(_ZSt4cout)
	add	a1, a1, a0
	lw	a1, 8(a1)
	bnez	a1, .LBB1_292
# %bb.291:
.Ltmp218:
	li	a1, 10
	call	_ZNSo3putEc
.Ltmp219:
	j	.LBB1_293
.LBB1_292:
.Ltmp216:
	addi	a1, sp, 336
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp217:
.LBB1_293:
	addi	s3, sp, 52
	sw	s3, 44(sp)
	lui	a0, 8
	addi	a0, a0, -1414
	sh	a0, 52(sp)
	li	a0, 2
	sw	a0, 48(sp)
	sb	zero, 54(sp)
.Ltmp220:
	addi	a0, sp, 336
	addi	a1, sp, 44
	li	a2, 8
	call	_ZNSt7__cxx1119basic_istringstreamIcSt11char_traitsIcESaIcEEC1ERKNS_12basic_stringIcS2_S3_EESt13_Ios_Openmode
.Ltmp221:
# %bb.294:
	lw	a0, 44(sp)
	beq	a0, s3, .LBB1_296
# %bb.295:
	call	_ZdlPv
.LBB1_296:
.Ltmp223:
	addi	a0, sp, 336
	addi	a1, sp, 568
	addi	s0, sp, 336
	call	_ZNSirsERi
.Ltmp224:
# %bb.297:
	lw	a0, 336(sp)
	lw	a0, -12(a0)
	add	a0, a0, s0
	lw	a0, 20(a0)
	andi	a0, a0, 5
	snez	a1, a0
.Ltmp225:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZNSo9_M_insertIbEERSoT_
.Ltmp226:
# %bb.298:
	lw	a1, 568(sp)
.Ltmp227:
	call	_ZNSolsEi
.Ltmp228:
# %bb.299:
	li	a1, 10
	sb	a1, 44(sp)
	lw	a1, 0(a0)
	lw	a1, -12(a1)
	add	a1, a1, a0
	lw	a1, 8(a1)
	bnez	a1, .LBB1_301
# %bb.300:
.Ltmp231:
	li	a1, 10
	call	_ZNSo3putEc
.Ltmp232:
	j	.LBB1_302
.LBB1_301:
.Ltmp229:
	addi	a1, sp, 44
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp230:
.LBB1_302:
	addi	s2, sp, 320
	sw	s2, 312(sp)
	lui	a0, %hi(.L.str.13)
	addi	a1, a0, %lo(.L.str.13)
	li	a2, 11
	li	s0, 11
	mv	a0, s2
	call	memcpy
	sw	s0, 316(sp)
	sb	zero, 331(sp)
.Ltmp234:
	lui	a0, %hi(.L.str.14)
	addi	a3, a0, %lo(.L.str.14)
	addi	a0, sp, 312
	li	a2, 5
	li	a4, 7
	li	a1, 0
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj
.Ltmp235:
# %bb.303:
	lw	a3, 316(sp)
	li	a2, 3
	bgeu	a3, a2, .LBB1_305
# %bb.304:
	lui	a0, %hi(.L.str.28)
	addi	a1, a0, %lo(.L.str.28)
	j	.LBB1_315
.LBB1_305:
.Ltmp236:
	lui	a0, %hi(.L.str.15)
	addi	a3, a0, %lo(.L.str.15)
	addi	a0, sp, 312
	li	a1, 3
	li	a4, 2
	li	a2, 0
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj
.Ltmp237:
# %bb.306:
	sw	s3, 44(sp)
.Ltmp238:
	addi	a0, sp, 44
	li	a1, 20
	li	a2, 120
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructEjc
.Ltmp239:
# %bb.307:
	lw	a0, 316(sp)
	lw	a2, 48(sp)
	lui	a1, 262144
	addi	a1, a1, -1
	sub	a1, a1, a0
	bgeu	a1, a2, .LBB1_310
# %bb.308:
.Ltmp427:
	lui	a0, %hi(.L.str.32)
	addi	a0, a0, %lo(.L.str.32)
	call	_ZSt20__throw_length_errorPKc
.Ltmp428:
# %bb.309:
.LBB1_310:
	lw	a1, 44(sp)
.Ltmp241:
	addi	a0, sp, 312
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcj
.Ltmp242:
# %bb.311:
	lw	a0, 44(sp)
	beq	a0, s3, .LBB1_313
# %bb.312:
	call	_ZdlPv
.LBB1_313:
	lw	a3, 316(sp)
	li	a0, 4
	bltu	a0, a3, .LBB1_317
# %bb.314:
	lui	a0, %hi(.L.str.33)
	addi	a1, a0, %lo(.L.str.33)
	li	a2, 5
.LBB1_315:
.Ltmp430:
	lui	a0, %hi(.L.str.29)
	addi	a0, a0, %lo(.L.str.29)
	call	_ZSt24__throw_out_of_range_fmtPKcz
.Ltmp431:
# %bb.316:
.LBB1_317:
	addi	a2, a3, -5
	li	a0, 2
	bltu	a2, a0, .LBB1_319
# %bb.318:
	li	a2, 2
.LBB1_319:
.Ltmp243:
	addi	a0, sp, 312
	li	a1, 5
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE8_M_eraseEjj
.Ltmp244:
# %bb.320:
	lw	a1, 312(sp)
	lw	a2, 316(sp)
.Ltmp245:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp246:
# %bb.321:
	mv	s0, a0
	li	a0, 32
	sb	a0, 44(sp)
	lw	a0, 0(s0)
	lw	a0, -12(a0)
	add	a0, a0, s0
	lw	a0, 8(a0)
	bnez	a0, .LBB1_323
# %bb.322:
.Ltmp249:
	li	a1, 32
	mv	a0, s0
	call	_ZNSo3putEc
.Ltmp250:
	j	.LBB1_325
.LBB1_323:
.Ltmp247:
	addi	a1, sp, 44
	li	a2, 1
	mv	a0, s0
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp248:
# %bb.324:
	mv	s0, a0
.LBB1_325:
	lui	a0, %hi(.L.str.16)
	addi	a1, a0, %lo(.L.str.16)
	addi	a0, sp, 312
	li	a3, 3
	li	a2, 0
	call	_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4findEPKcjj
	mv	a1, a0
.Ltmp251:
	mv	a0, s0
	call	_ZNSo9_M_insertImEERSoT_
.Ltmp252:
# %bb.326:
	mv	s0, a0
	li	a0, 32
	sb	a0, 44(sp)
	lw	a0, 0(s0)
	lw	a0, -12(a0)
	add	a0, a0, s0
	lw	a0, 8(a0)
	bnez	a0, .LBB1_328
# %bb.327:
.Ltmp255:
	li	a1, 32
	mv	a0, s0
	call	_ZNSo3putEc
.Ltmp256:
	j	.LBB1_330
.LBB1_328:
.Ltmp253:
	addi	a1, sp, 44
	li	a2, 1
	mv	a0, s0
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp254:
# %bb.329:
	mv	s0, a0
.LBB1_330:
	lw	a3, 316(sp)
	li	a0, 2
	bltu	a0, a3, .LBB1_333
# %bb.331:
.Ltmp424:
	lui	a0, %hi(.L.str.29)
	addi	a0, a0, %lo(.L.str.29)
	lui	a1, %hi(.L.str.34)
	addi	a1, a1, %lo(.L.str.34)
	li	a2, 3
	call	_ZSt24__throw_out_of_range_fmtPKcz
.Ltmp425:
# %bb.332:
.LBB1_333:
	addi	s1, a3, -3
	li	a0, 6
	sw	s3, 44(sp)
	bltu	s1, a0, .LBB1_335
# %bb.334:
	li	s1, 6
.LBB1_335:
	beqz	s1, .LBB1_339
# %bb.336:
	lw	a1, 312(sp)
	li	a0, 1
	addi	a1, a1, 3
	bne	s1, a0, .LBB1_338
# %bb.337:
	lbu	a0, 0(a1)
	sb	a0, 52(sp)
	j	.LBB1_339
.LBB1_338:
	mv	a0, s3
	mv	a2, s1
	call	memcpy
.LBB1_339:
	sw	s1, 48(sp)
	add	a0, s3, s1
	sb	zero, 0(a0)
.Ltmp257:
	mv	a0, s0
	mv	a1, s3
	mv	a2, s1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp258:
# %bb.340:
	mv	s0, a0
	li	a0, 32
	sb	a0, 288(sp)
	lw	a0, 0(s0)
	lw	a0, -12(a0)
	add	a0, a0, s0
	lw	a0, 8(a0)
	bnez	a0, .LBB1_342
# %bb.341:
.Ltmp261:
	li	a1, 32
	mv	a0, s0
	call	_ZNSo3putEc
.Ltmp262:
	j	.LBB1_344
.LBB1_342:
.Ltmp259:
	addi	a1, sp, 288
	li	a2, 1
	mv	a0, s0
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp260:
# %bb.343:
	mv	s0, a0
.LBB1_344:
	addi	a0, sp, 312
	li	a1, 120
	li	a2, -1
	call	_ZNKSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE5rfindEcj
	mv	a1, a0
.Ltmp263:
	mv	a0, s0
	call	_ZNSo9_M_insertImEERSoT_
.Ltmp264:
# %bb.345:
	mv	s0, a0
	li	a0, 32
	sb	a0, 288(sp)
	lw	a0, 0(s0)
	lw	a0, -12(a0)
	add	a0, a0, s0
	lw	a0, 8(a0)
	bnez	a0, .LBB1_347
# %bb.346:
.Ltmp267:
	li	a1, 32
	mv	a0, s0
	call	_ZNSo3putEc
.Ltmp268:
	j	.LBB1_349
.LBB1_347:
.Ltmp265:
	addi	a1, sp, 288
	li	a2, 1
	mv	a0, s0
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp266:
# %bb.348:
	mv	s0, a0
.LBB1_349:
	lw	a0, 316(sp)
	beqz	a0, .LBB1_351
# %bb.350:
	lw	a1, 312(sp)
	lbu	a1, 0(a1)
	addi	a1, a1, -122
	bnez	a1, .LBB1_352
.LBB1_351:
	addi	a1, a0, -1
.LBB1_352:
.Ltmp269:
	srli	a1, a1, 31
	mv	a0, s0
	call	_ZNSo9_M_insertIbEERSoT_
.Ltmp270:
# %bb.353:
	lw	a2, 316(sp)
	beqz	a2, .LBB1_355
# %bb.354:
	lw	a1, 312(sp)
	lbu	a1, 0(a1)
	addi	a1, a1, -97
	bnez	a1, .LBB1_356
.LBB1_355:
	addi	a1, a2, -1
.LBB1_356:
.Ltmp271:
	call	_ZNSolsEi
.Ltmp272:
# %bb.357:
	li	a1, 10
	sb	a1, 288(sp)
	lw	a1, 0(a0)
	lw	a1, -12(a1)
	add	a1, a1, a0
	lw	a1, 8(a1)
	bnez	a1, .LBB1_359
# %bb.358:
.Ltmp275:
	li	a1, 10
	call	_ZNSo3putEc
.Ltmp276:
	j	.LBB1_360
.LBB1_359:
.Ltmp273:
	addi	a1, sp, 288
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp274:
.LBB1_360:
	lw	a0, 44(sp)
	beq	a0, s3, .LBB1_362
# %bb.361:
	call	_ZdlPv
.LBB1_362:
	sw	s3, 44(sp)
	lui	a0, 3
	addi	a0, a0, 564
	sh	a0, 52(sp)
	li	a0, 2
	sw	a0, 48(sp)
	sb	zero, 54(sp)
	call	__errno_location
	mv	s5, a0
	lw	s0, 0(a0)
	sw	zero, 0(a0)
	addi	a1, sp, 288
	li	a2, 10
	mv	a0, s3
	call	__isoc23_strtol
	lw	a1, 288(sp)
	bne	a1, s3, .LBB1_365
# %bb.363:
.Ltmp421:
	lui	a0, %hi(.L.str.25)
	addi	a0, a0, %lo(.L.str.25)
	call	_ZSt24__throw_invalid_argumentPKc
.Ltmp422:
# %bb.364:
.LBB1_365:
	mv	s1, a0
	lw	a0, 0(s5)
	beqz	a0, .LBB1_369
# %bb.366:
	li	a1, 34
	bne	a0, a1, .LBB1_370
# %bb.367:
.Ltmp278:
	lui	a0, %hi(.L.str.25)
	addi	a0, a0, %lo(.L.str.25)
	call	_ZSt20__throw_out_of_rangePKc
.Ltmp279:
# %bb.368:
.LBB1_369:
	sw	s0, 0(s5)
.LBB1_370:
	addi	s4, sp, 296
	sw	s4, 288(sp)
	lui	a0, 851
	addi	a0, a0, -463
	sw	a0, 296(sp)
	li	a0, 3
	sw	a0, 292(sp)
	lw	s0, 0(s5)
	sw	zero, 0(s5)
	addi	a1, sp, 264
	mv	a0, s4
	call	strtod
	lw	a0, 264(sp)
	bne	a0, s4, .LBB1_373
# %bb.371:
.Ltmp418:
	lui	a0, %hi(.L.str.26)
	addi	a0, a0, %lo(.L.str.26)
	call	_ZSt24__throw_invalid_argumentPKc
.Ltmp419:
# %bb.372:
.LBB1_373:
	lw	a0, 0(s5)
	beqz	a0, .LBB1_377
# %bb.374:
	li	a1, 34
	bne	a0, a1, .LBB1_378
# %bb.375:
.Ltmp280:
	lui	a0, %hi(.L.str.26)
	addi	a0, a0, %lo(.L.str.26)
	call	_ZSt20__throw_out_of_rangePKc
.Ltmp281:
# %bb.376:
.LBB1_377:
	sw	s0, 0(s5)
.LBB1_378:
	fcvt.d.w	fa5, s1
	fadd.d	fa0, fa0, fa5
.Ltmp282:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZNSo9_M_insertIdEERSoT_
.Ltmp283:
# %bb.379:
	mv	s1, a0
	li	a0, 32
	sb	a0, 264(sp)
	lw	a0, 0(s1)
	lw	a0, -12(a0)
	add	a0, a0, s1
	lw	a0, 8(a0)
	bnez	a0, .LBB1_381
# %bb.380:
.Ltmp286:
	li	a1, 32
	mv	a0, s1
	call	_ZNSo3putEc
.Ltmp287:
	j	.LBB1_383
.LBB1_381:
.Ltmp284:
	addi	a1, sp, 264
	li	a2, 1
	mv	a0, s1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp285:
# %bb.382:
	mv	s1, a0
.LBB1_383:
.Ltmp289:
	lui	a0, %hi(vsnprintf)
	addi	a1, a0, %lo(vsnprintf)
	lui	a0, %hi(.L.str.27)
	addi	a3, a0, %lo(.L.str.27)
	addi	a0, sp, 264
	li	a2, 328
	lui	a5, 262336
	li	a4, 0
	call	_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEcEET_PFiPT0_jPKS8_PvEjSB_z
.Ltmp290:
# %bb.384:
	lw	a1, 264(sp)
	lw	a2, 268(sp)
.Ltmp292:
	mv	a0, s1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp293:
# %bb.385:
	mv	s1, a0
	li	a0, 32
	sb	a0, 248(sp)
	lw	a0, 0(s1)
	lw	a0, -12(a0)
	add	a0, a0, s1
	lw	a0, 8(a0)
	bnez	a0, .LBB1_387
# %bb.386:
.Ltmp296:
	li	a1, 32
	mv	a0, s1
	call	_ZNSo3putEc
.Ltmp297:
	j	.LBB1_389
.LBB1_387:
.Ltmp294:
	addi	a1, sp, 248
	li	a2, 1
	mv	a0, s1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp295:
# %bb.388:
	mv	s1, a0
.LBB1_389:
	lui	a0, 261888
	sw	a0, 252(sp)
	sw	zero, 248(sp)
	lui	a0, 262144
	sw	a0, 260(sp)
	sw	zero, 256(sp)
.Ltmp299:
	addi	a1, sp, 248
	mv	a0, s1
	call	_ZStlsIdcSt11char_traitsIcEERSt13basic_ostreamIT0_T1_ES6_RKSt7complexIT_E
.Ltmp300:
# %bb.390:
	mv	s1, a0
	li	a0, 32
	sb	a0, 244(sp)
	lw	a0, 0(s1)
	lw	a0, -12(a0)
	add	a0, a0, s1
	lw	a0, 8(a0)
	bnez	a0, .LBB1_392
# %bb.391:
.Ltmp303:
	li	a1, 32
	mv	a0, s1
	call	_ZNSo3putEc
.Ltmp304:
	j	.LBB1_394
.LBB1_392:
.Ltmp301:
	addi	a1, sp, 244
	li	a2, 1
	mv	a0, s1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp302:
# %bb.393:
	mv	s1, a0
.LBB1_394:
	li	a0, 77
	sw	a0, 244(sp)
.Ltmp306:
	addi	a1, sp, 244
	mv	a0, s1
	call	_ZStlsIcSt11char_traitsIcELj8EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE
.Ltmp307:
# %bb.395:
	lw	a1, 0(a0)
	lw	a1, -12(a1)
	add	a1, a1, a0
	lw	a1, 8(a1)
	li	a2, 10
	sb	a2, 1115(sp)
	bnez	a1, .LBB1_397
# %bb.396:
.Ltmp310:
	li	a1, 10
	call	_ZNSo3putEc
.Ltmp311:
	j	.LBB1_398
.LBB1_397:
.Ltmp308:
	addi	a1, sp, 1115
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp309:
.LBB1_398:
	lw	a0, 264(sp)
	addi	s9, sp, 272
	bne	a0, s9, .LBB1_407
# %bb.399:
	lw	a0, 288(sp)
	bne	a0, s4, .LBB1_408
.LBB1_400:
	lw	a0, 44(sp)
	beq	a0, s3, .LBB1_402
.LBB1_401:
	call	_ZdlPv
.LBB1_402:
.Ltmp313:
	addi	a0, sp, 44
	addi	s0, sp, 44
	call	_ZNSt7__cxx1119basic_ostringstreamIcSt11char_traitsIcESaIcEEC1Ev
.Ltmp314:
# %bb.403:
	lw	a0, 44(sp)
	lw	a0, -12(a0)
	add	a0, a0, s0
	li	s0, 5
	sw	s0, 8(a0)
.Ltmp316:
	lui	a0, %hi(.L.str.21)
	addi	a1, a0, %lo(.L.str.21)
	addi	a0, sp, 44
	li	a2, 2
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp317:
# %bb.404:
	lw	a0, 44(sp)
	lw	a1, -12(a0)
	addi	s1, sp, 44
	add	a1, a1, s1
	lw	a2, 12(a1)
	andi	a2, a2, -177
	addi	a2, a2, 32
	sw	a2, 12(a1)
	lw	a0, -12(a0)
	add	a0, a0, s1
	sw	s0, 8(a0)
.Ltmp318:
	lui	a0, %hi(.L.str.22)
	addi	a1, a0, %lo(.L.str.22)
	addi	a0, sp, 44
	li	a2, 2
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp319:
# %bb.405:
	lw	a0, 44(sp)
	li	a1, 46
	sb	a1, 288(sp)
	lw	a0, -12(a0)
	add	a0, a0, s1
	lw	a0, 8(a0)
	bnez	a0, .LBB1_409
# %bb.406:
.Ltmp322:
	addi	a0, sp, 44
	li	a1, 46
	call	_ZNSo3putEc
.Ltmp323:
	j	.LBB1_410
.LBB1_407:
	call	_ZdlPv
	lw	a0, 288(sp)
	beq	a0, s4, .LBB1_400
.LBB1_408:
	call	_ZdlPv
	lw	a0, 44(sp)
	bne	a0, s3, .LBB1_401
	j	.LBB1_402
.LBB1_409:
.Ltmp320:
	addi	a0, sp, 44
	addi	a1, sp, 288
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp321:
.LBB1_410:
	lw	a0, 68(sp)
	lw	a1, 60(sp)
	sw	s4, 288(sp)
	sw	zero, 292(sp)
	sb	zero, 296(sp)
	mv	a4, a0
	bltu	a1, a0, .LBB1_412
# %bb.411:
	mv	a4, a1
.LBB1_412:
	beqz	a0, .LBB1_415
# %bb.413:
	beqz	a4, .LBB1_415
# %bb.414:
	lw	a3, 64(sp)
	sub	a4, a4, a3
.Ltmp325:
	addi	a0, sp, 288
	li	a1, 0
	li	a2, 0
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj
.Ltmp326:
	j	.LBB1_416
.LBB1_415:
	addi	a1, sp, 84
.Ltmp327:
	addi	a0, sp, 288
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_assignERKS4_
.Ltmp328:
.LBB1_416:
	lw	a1, 288(sp)
	lw	a2, 292(sp)
.Ltmp330:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp331:
# %bb.417:
	mv	s1, a0
	lw	a0, 68(sp)
	lw	a1, 60(sp)
	sw	s9, 264(sp)
	sw	zero, 268(sp)
	sb	zero, 272(sp)
	mv	a4, a0
	bltu	a1, a0, .LBB1_419
# %bb.418:
	mv	a4, a1
.LBB1_419:
	beqz	a0, .LBB1_422
# %bb.420:
	beqz	a4, .LBB1_422
# %bb.421:
	lw	a3, 64(sp)
	sub	a4, a4, a3
.Ltmp333:
	addi	a0, sp, 264
	li	a1, 0
	li	a2, 0
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj
.Ltmp334:
	j	.LBB1_423
.LBB1_422:
	addi	a1, sp, 84
.Ltmp335:
	addi	a0, sp, 264
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_assignERKS4_
.Ltmp336:
.LBB1_423:
	lw	a1, 268(sp)
.Ltmp338:
	mv	a0, s1
	call	_ZNSo9_M_insertImEERSoT_
.Ltmp339:
# %bb.424:
	li	a1, 10
	sb	a1, 248(sp)
	lw	a1, 0(a0)
	lw	a1, -12(a1)
	add	a1, a1, a0
	lw	a1, 8(a1)
	bnez	a1, .LBB1_426
# %bb.425:
.Ltmp342:
	li	a1, 10
	call	_ZNSo3putEc
.Ltmp343:
	j	.LBB1_427
.LBB1_426:
.Ltmp340:
	addi	a1, sp, 248
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp341:
.LBB1_427:
	lw	a0, 264(sp)
	beq	a0, s9, .LBB1_429
# %bb.428:
	call	_ZdlPv
.LBB1_429:
	lw	a0, 288(sp)
	beq	a0, s4, .LBB1_431
# %bb.430:
	call	_ZdlPv
.LBB1_431:
	sw	s4, 288(sp)
	li	a0, 120
	sh	a0, 296(sp)
	li	a0, 1
	sw	a0, 292(sp)
	lw	s3, 0(s5)
	sw	zero, 0(s5)
	addi	a1, sp, 264
	li	a2, 10
	mv	a0, s4
	call	__isoc23_strtol
	lw	a0, 264(sp)
	bne	a0, s4, .LBB1_434
# %bb.432:
.Ltmp347:
	lui	a0, %hi(.L.str.25)
	addi	a0, a0, %lo(.L.str.25)
	call	_ZSt24__throw_invalid_argumentPKc
.Ltmp348:
# %bb.433:
.LBB1_434:
	lw	a0, 0(s5)
	beqz	a0, .LBB1_438
# %bb.435:
	li	a1, 34
	bne	a0, a1, .LBB1_439
# %bb.436:
.Ltmp345:
	lui	a0, %hi(.L.str.25)
	addi	a0, a0, %lo(.L.str.25)
	call	_ZSt20__throw_out_of_rangePKc
.Ltmp346:
# %bb.437:
.LBB1_438:
	sw	s3, 0(s5)
.LBB1_439:
	lw	a0, 288(sp)
	beq	a0, s4, .LBB1_449
# %bb.440:
	call	_ZdlPv
	j	.LBB1_449
.LBB1_441:
.Ltmp349:
	lw	a2, 0(s5)
	mv	s0, a1
	mv	s1, a0
	bnez	a2, .LBB1_444
# %bb.442:
	sw	s3, 0(s5)
	lw	a0, 288(sp)
	beq	a0, s4, .LBB1_445
.LBB1_443:
	call	_ZdlPv
	li	a0, 2
	bne	s0, a0, .LBB1_530
	j	.LBB1_446
.LBB1_444:
	lw	a0, 288(sp)
	bne	a0, s4, .LBB1_443
.LBB1_445:
	li	a0, 2
	bne	s0, a0, .LBB1_530
.LBB1_446:
	mv	a0, s1
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lw	a1, 8(a1)
	jalr	a1
	mv	a1, a0
.Ltmp350:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp351:
# %bb.447:
.Ltmp352:
	li	a1, 10
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp353:
# %bb.448:
.Ltmp357:
	call	__cxa_end_catch
.Ltmp358:
.LBB1_449:
	sw	s4, 288(sp)
	li	a0, 97
	sh	a0, 296(sp)
	li	a0, 1
	sw	a0, 292(sp)
.Ltmp360:
	lui	a0, %hi(.L.str.36)
	addi	a0, a0, %lo(.L.str.36)
	li	a1, 4
	li	a2, 1
	call	_ZSt24__throw_out_of_range_fmtPKcz
.Ltmp361:
# %bb.450:
.LBB1_451:
.Ltmp362:
	lw	a2, 288(sp)
	mv	s0, a1
	mv	s1, a0
	beq	a2, s4, .LBB1_453
# %bb.452:
	mv	a0, a2
	call	_ZdlPv
.LBB1_453:
	li	a0, 3
	bne	s0, a0, .LBB1_530
# %bb.454:
	mv	a0, s1
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lw	a1, 8(a1)
	jalr	a1
	mv	a1, a0
.Ltmp363:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_PKc
.Ltmp364:
# %bb.455:
.Ltmp365:
	li	a1, 10
	call	_ZStlsISt11char_traitsIcEERSt13basic_ostreamIcT_ES5_c
.Ltmp366:
# %bb.456:
.Ltmp371:
	call	__cxa_end_catch
.Ltmp372:
# %bb.457:
	li	s0, 0
	lui	a0, %hi(_ZSt3cin)
	addi	s1, a0, %lo(_ZSt3cin)
.LBB1_458:                              # =>This Inner Loop Header: Depth=1
.Ltmp374:
	addi	a1, sp, 288
	mv	a0, s1
	call	_ZNSirsERi
.Ltmp375:
# %bb.459:                              #   in Loop: Header=BB1_458 Depth=1
	lw	a1, 0(a0)
	lw	a1, -12(a1)
	add	a0, a0, a1
	lbu	a0, 20(a0)
	andi	a0, a0, 5
	bnez	a0, .LBB1_461
# %bb.460:                              #   in Loop: Header=BB1_458 Depth=1
	lw	a0, 288(sp)
	add	s0, s0, a0
	j	.LBB1_458
.LBB1_461:
.Ltmp377:
	lui	a0, %hi(_ZSt4cout)
	addi	s1, a0, %lo(_ZSt4cout)
	lui	a0, %hi(.L.str.23)
	addi	a1, a0, %lo(.L.str.23)
	li	a2, 4
	mv	a0, s1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp378:
# %bb.462:
.Ltmp379:
	mv	a0, s1
	mv	a1, s0
	call	_ZNSolsEi
.Ltmp380:
# %bb.463:
	mv	s0, a0
	li	a0, 32
	sb	a0, 264(sp)
	lw	a0, 0(s0)
	lw	a0, -12(a0)
	add	a0, a0, s0
	lw	a0, 8(a0)
	beqz	a0, .LBB1_466
# %bb.464:
.Ltmp381:
	addi	a1, sp, 264
	li	a2, 1
	mv	a0, s0
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp382:
# %bb.465:
	mv	s0, a0
	j	.LBB1_467
.LBB1_466:
.Ltmp383:
	li	a1, 32
	mv	a0, s0
	call	_ZNSo3putEc
.Ltmp384:
.LBB1_467:
	lui	a0, %hi(_ZSt3cin)
	lw	a1, %lo(_ZSt3cin)(a0)
	lw	a1, -12(a1)
	addi	a0, a0, %lo(_ZSt3cin)
	add	a0, a0, a1
	lw	a0, 20(a0)
	slli	a0, a0, 30
	srli	a1, a0, 31
.Ltmp385:
	mv	a0, s0
	call	_ZNSo9_M_insertIbEERSoT_
.Ltmp386:
# %bb.468:
	li	a1, 10
	sb	a1, 264(sp)
	lw	a1, 0(a0)
	lw	a1, -12(a1)
	add	a1, a1, a0
	lw	a1, 8(a1)
	beqz	a1, .LBB1_470
# %bb.469:
.Ltmp387:
	addi	a1, sp, 264
	li	a2, 1
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp388:
	j	.LBB1_471
.LBB1_470:
.Ltmp389:
	li	a1, 10
	call	_ZNSo3putEc
.Ltmp390:
.LBB1_471:
.Ltmp391:
	lui	a0, %hi(.LCPI1_6)
	fld	fa0, %lo(.LCPI1_6)(a0)
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	call	_ZNSo9_M_insertIdEERSoT_
.Ltmp392:
# %bb.472:
	mv	s0, a0
	li	a0, 32
	sb	a0, 264(sp)
	lw	a0, 0(s0)
	lw	a0, -12(a0)
	add	a0, a0, s0
	lw	a0, 8(a0)
	beqz	a0, .LBB1_475
# %bb.473:
.Ltmp393:
	addi	a1, sp, 264
	li	a2, 1
	mv	a0, s0
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp394:
# %bb.474:
	mv	s0, a0
	j	.LBB1_476
.LBB1_475:
.Ltmp395:
	li	a1, 32
	mv	a0, s0
	call	_ZNSo3putEc
.Ltmp396:
.LBB1_476:
.Ltmp397:
	lui	a0, %hi(.LCPI1_7)
	fld	fa0, %lo(.LCPI1_7)(a0)
	mv	a0, s0
	call	_ZNSo9_M_insertIdEERSoT_
.Ltmp398:
# %bb.477:
	mv	s0, a0
	li	a0, 32
	sb	a0, 264(sp)
	lw	a0, 0(s0)
	lw	a0, -12(a0)
	add	a0, a0, s0
	lw	a0, 8(a0)
	beqz	a0, .LBB1_480
# %bb.478:
.Ltmp399:
	addi	a1, sp, 264
	li	a2, 1
	mv	a0, s0
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp400:
# %bb.479:
	mv	s0, a0
	j	.LBB1_481
.LBB1_480:
.Ltmp401:
	li	a1, 32
	mv	a0, s0
	call	_ZNSo3putEc
.Ltmp402:
.LBB1_481:
.Ltmp403:
	fcvt.d.w	fa5, zero
	fneg.d	fa0, fa5
	mv	a0, s0
	call	_ZNSo9_M_insertIdEERSoT_
.Ltmp404:
# %bb.482:
.Ltmp405:
	call	_ZNSo5flushEv
.Ltmp406:
# %bb.483:
.Ltmp407:
	lui	a0, %hi(_ZSt4cout)
	addi	a0, a0, %lo(_ZSt4cout)
	li	a1, 10
	call	_ZNSo3putEc
.Ltmp408:
# %bb.484:
.Ltmp409:
	lui	a1, %hi(.L.str.24)
	addi	a1, a1, %lo(.L.str.24)
	li	a2, 4
	call	_ZNSo5writeEPKci
.Ltmp410:
# %bb.485:
	lui	a0, %hi(_ZTTNSt7__cxx1119basic_ostringstreamIcSt11char_traitsIcESaIcEEE)
	lw	a1, %lo(_ZTTNSt7__cxx1119basic_ostringstreamIcSt11char_traitsIcESaIcEEE)(a0)
	addi	a0, a0, %lo(_ZTTNSt7__cxx1119basic_ostringstreamIcSt11char_traitsIcESaIcEEE)
	sw	a1, 44(sp)
	lw	a1, -12(a1)
	lw	a0, 12(a0)
	addi	a2, sp, 44
	add	a1, a1, a2
	sw	a0, 0(a1)
	lw	a0, 84(sp)
	lui	a1, %hi(_ZTVNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEEE+8)
	addi	a1, a1, %lo(_ZTVNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEEE+8)
	addi	a2, sp, 92
	sw	a1, 48(sp)
	beq	a0, a2, .LBB1_487
# %bb.486:
	call	_ZdlPv
.LBB1_487:
	lui	a0, %hi(_ZTVSt15basic_streambufIcSt11char_traitsIcEE+8)
	addi	a0, a0, %lo(_ZTVSt15basic_streambufIcSt11char_traitsIcEE+8)
	sw	a0, 48(sp)
	addi	a0, sp, 76
	call	_ZNSt6localeD1Ev
	addi	a0, sp, 108
	call	_ZNSt8ios_baseD2Ev
	lw	a0, 312(sp)
	beq	a0, s2, .LBB1_489
# %bb.488:
	call	_ZdlPv
.LBB1_489:
	lui	a0, %hi(_ZTTNSt7__cxx1119basic_istringstreamIcSt11char_traitsIcESaIcEEE)
	lw	s4, %lo(_ZTTNSt7__cxx1119basic_istringstreamIcSt11char_traitsIcESaIcEEE)(a0)
	addi	s0, a0, %lo(_ZTTNSt7__cxx1119basic_istringstreamIcSt11char_traitsIcESaIcEEE)
	sw	s4, 336(sp)
	lw	a0, -12(s4)
	lw	s2, 12(s0)
	addi	s5, sp, 336
	add	a0, a0, s5
	sw	s2, 0(a0)
	lw	a0, 380(sp)
	lui	a1, %hi(_ZTVNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEEE+8)
	addi	a1, a1, %lo(_ZTVNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEEE+8)
	addi	a2, sp, 388
	sw	a1, 344(sp)
	beq	a0, a2, .LBB1_491
# %bb.490:
	call	_ZdlPv
.LBB1_491:
	lui	a0, %hi(_ZTVSt15basic_streambufIcSt11char_traitsIcEE+8)
	addi	a0, a0, %lo(_ZTVSt15basic_streambufIcSt11char_traitsIcEE+8)
	sw	a0, 344(sp)
	addi	a0, sp, 372
	call	_ZNSt6localeD1Ev
	lw	s1, 4(s0)
	sw	s1, 336(sp)
	lw	a0, -12(s1)
	lw	s3, 8(s0)
	add	a0, a0, s5
	sw	s3, 0(a0)
	sw	zero, 340(sp)
	addi	a0, sp, 404
	call	_ZNSt8ios_baseD2Ev
	lw	a0, 540(sp)
	beq	a0, s8, .LBB1_493
# %bb.492:
	call	_ZdlPv
.LBB1_493:
	sw	s4, 572(sp)
	lw	a0, -12(s4)
	addi	s0, sp, 572
	add	a0, a0, s0
	sw	s2, 0(a0)
	lw	a0, 616(sp)
	lui	a1, %hi(_ZTVNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEEE+8)
	addi	a1, a1, %lo(_ZTVNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEEE+8)
	addi	a2, sp, 624
	sw	a1, 580(sp)
	beq	a0, a2, .LBB1_495
# %bb.494:
	call	_ZdlPv
.LBB1_495:
	lui	a0, %hi(_ZTVSt15basic_streambufIcSt11char_traitsIcEE+8)
	addi	a0, a0, %lo(_ZTVSt15basic_streambufIcSt11char_traitsIcEE+8)
	sw	a0, 580(sp)
	addi	a0, sp, 608
	call	_ZNSt6localeD1Ev
	sw	s1, 572(sp)
	lw	a0, -12(s1)
	add	a0, a0, s0
	sw	s3, 0(a0)
	sw	zero, 576(sp)
	addi	a0, sp, 640
	call	_ZNSt8ios_baseD2Ev
	lw	a0, 776(sp)
	beq	a0, s7, .LBB1_497
# %bb.496:
	call	_ZdlPv
.LBB1_497:
	lui	a0, %hi(_ZTTNSt7__cxx1118basic_stringstreamIcSt11char_traitsIcESaIcEEE)
	lw	a1, %lo(_ZTTNSt7__cxx1118basic_stringstreamIcSt11char_traitsIcESaIcEEE)(a0)
	addi	s0, a0, %lo(_ZTTNSt7__cxx1118basic_stringstreamIcSt11char_traitsIcESaIcEEE)
	sw	a1, 816(sp)
	lw	a0, -12(a1)
	lw	a1, 32(s0)
	lw	a2, 36(s0)
	addi	s1, sp, 816
	add	a0, a0, s1
	sw	a1, 0(a0)
	sw	a2, 824(sp)
	lw	a0, 864(sp)
	lui	a1, %hi(_ZTVNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEEE+8)
	addi	a1, a1, %lo(_ZTVNSt7__cxx1115basic_stringbufIcSt11char_traitsIcESaIcEEE+8)
	addi	a2, sp, 872
	sw	a1, 828(sp)
	beq	a0, a2, .LBB1_499
# %bb.498:
	call	_ZdlPv
.LBB1_499:
	lui	a0, %hi(_ZTVSt15basic_streambufIcSt11char_traitsIcEE+8)
	addi	a0, a0, %lo(_ZTVSt15basic_streambufIcSt11char_traitsIcEE+8)
	sw	a0, 828(sp)
	addi	a0, sp, 856
	call	_ZNSt6localeD1Ev
	lw	a0, 8(s0)
	sw	a0, 816(sp)
	lw	a0, -12(a0)
	lw	a1, 12(s0)
	add	a0, a0, s1
	sw	a1, 0(a0)
	sw	zero, 820(sp)
	addi	a0, sp, 888
	call	_ZNSt8ios_baseD2Ev
	lw	a0, 1024(sp)
	addi	s0, sp, 1024
	beq	a0, s0, .LBB1_501
.LBB1_500:                              # =>This Inner Loop Header: Depth=1
	lw	s1, 0(a0)
	call	_ZdlPv
	mv	a0, s1
	bne	s1, s0, .LBB1_500
.LBB1_501:
	lw	s0, 1044(sp)
	beqz	s0, .LBB1_505
.LBB1_502:                              # =>This Inner Loop Header: Depth=1
	lw	a0, 4(s0)
	lw	s1, 0(s0)
	addi	a1, s0, 12
	beq	a0, a1, .LBB1_504
# %bb.503:                              #   in Loop: Header=BB1_502 Depth=1
	call	_ZdlPv
.LBB1_504:                              #   in Loop: Header=BB1_502 Depth=1
	mv	a0, s0
	call	_ZdlPv
	mv	s0, s1
	bnez	s1, .LBB1_502
.LBB1_505:
	lw	a2, 1040(sp)
	lw	a0, 1036(sp)
	slli	a2, a2, 2
	li	a1, 0
	call	memset
	lw	a0, 1036(sp)
	sw	zero, 1048(sp)
	sw	zero, 1044(sp)
	beq	s6, a0, .LBB1_507
# %bb.506:
	call	_ZdlPv
.LBB1_507:
	lw	a1, 1072(sp)
.Ltmp412:
	addi	a0, sp, 1064
	call	_ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEE8_M_eraseEPSt13_Rb_tree_nodeIiE
.Ltmp413:
# %bb.508:
	lw	a1, 1096(sp)
.Ltmp415:
	addi	a0, sp, 1088
	call	_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE8_M_eraseEPSt13_Rb_tree_nodeIS8_E
.Ltmp416:
# %bb.509:
	li	a0, 0
	lw	ra, 1164(sp)                    # 4-byte Folded Reload
	lw	s0, 1160(sp)                    # 4-byte Folded Reload
	lw	s1, 1156(sp)                    # 4-byte Folded Reload
	lw	s2, 1152(sp)                    # 4-byte Folded Reload
	lw	s3, 1148(sp)                    # 4-byte Folded Reload
	lw	s4, 1144(sp)                    # 4-byte Folded Reload
	lw	s5, 1140(sp)                    # 4-byte Folded Reload
	lw	s6, 1136(sp)                    # 4-byte Folded Reload
	lw	s7, 1132(sp)                    # 4-byte Folded Reload
	lw	s8, 1128(sp)                    # 4-byte Folded Reload
	lw	s9, 1124(sp)                    # 4-byte Folded Reload
	lw	s10, 1120(sp)                   # 4-byte Folded Reload
	lw	s11, 1116(sp)                   # 4-byte Folded Reload
	addi	sp, sp, 1168
	ret
.LBB1_510:
.Ltmp417:
	call	__clang_call_terminate
.LBB1_511:
.Ltmp414:
	call	__clang_call_terminate
.LBB1_512:
.Ltmp411:
	j	.LBB1_529
.LBB1_513:
.Ltmp376:
	j	.LBB1_529
.LBB1_514:
.Ltmp373:
	j	.LBB1_529
.LBB1_515:
.Ltmp367:
	mv	s1, a0
.Ltmp368:
	call	__cxa_end_catch
.Ltmp369:
	j	.LBB1_530
.LBB1_516:
.Ltmp359:
	j	.LBB1_529
.LBB1_517:
.Ltmp354:
	mv	s1, a0
.Ltmp355:
	call	__cxa_end_catch
.Ltmp356:
	j	.LBB1_530
.LBB1_518:
.Ltmp370:
	call	__clang_call_terminate
.LBB1_519:
.Ltmp344:
	j	.LBB1_521
.LBB1_520:
.Ltmp337:
.LBB1_521:
	lw	a1, 264(sp)
	mv	s1, a0
	beq	a1, s9, .LBB1_524
# %bb.522:
	mv	a0, a1
	call	_ZdlPv
	j	.LBB1_524
.LBB1_523:
.Ltmp332:
	mv	s1, a0
.LBB1_524:
	lw	a0, 288(sp)
	beq	a0, s4, .LBB1_530
# %bb.525:
	call	_ZdlPv
	j	.LBB1_530
.LBB1_526:
.Ltmp329:
	lw	a1, 288(sp)
	mv	s1, a0
	beq	a1, s4, .LBB1_530
# %bb.527:
	mv	a0, a1
	call	_ZdlPv
	j	.LBB1_530
.LBB1_528:
.Ltmp324:
.LBB1_529:
	mv	s1, a0
.LBB1_530:
	addi	a0, sp, 44
	call	_ZNSt7__cxx1119basic_ostringstreamIcSt11char_traitsIcESaIcEED1Ev
	j	.LBB1_555
.LBB1_531:
.Ltmp315:
	j	.LBB1_554
.LBB1_532:
.Ltmp312:
	j	.LBB1_535
.LBB1_533:
.Ltmp305:
	j	.LBB1_535
.LBB1_534:
.Ltmp298:
.LBB1_535:
	mv	s1, a0
	lw	a0, 264(sp)
	addi	a1, sp, 272
	beq	a0, a1, .LBB1_541
# %bb.536:
	call	_ZdlPv
	j	.LBB1_541
.LBB1_537:
.Ltmp291:
	mv	s1, a0
	j	.LBB1_541
.LBB1_538:
.Ltmp288:
	mv	s1, a0
	j	.LBB1_541
.LBB1_539:
.Ltmp420:
	lw	a1, 0(s5)
	mv	s1, a0
	bnez	a1, .LBB1_541
# %bb.540:
	sw	s0, 0(s5)
.LBB1_541:
	lw	a0, 288(sp)
	beq	a0, s4, .LBB1_545
# %bb.542:
	call	_ZdlPv
	j	.LBB1_545
.LBB1_543:
.Ltmp423:
	lw	a1, 0(s5)
	mv	s1, a0
	bnez	a1, .LBB1_545
# %bb.544:
	sw	s0, 0(s5)
.LBB1_545:
	lw	a0, 44(sp)
	beq	a0, s3, .LBB1_555
# %bb.546:
	call	_ZdlPv
	j	.LBB1_555
.LBB1_547:
.Ltmp277:
	j	.LBB1_551
.LBB1_548:
.Ltmp426:
	j	.LBB1_554
.LBB1_549:
.Ltmp432:
	j	.LBB1_554
.LBB1_550:
.Ltmp429:
.LBB1_551:
	lw	a1, 44(sp)
	mv	s1, a0
	beq	a1, s3, .LBB1_555
# %bb.552:
	mv	a0, a1
	call	_ZdlPv
	j	.LBB1_555
.LBB1_553:
.Ltmp240:
.LBB1_554:
	mv	s1, a0
.LBB1_555:
	lw	a0, 312(sp)
	beq	a0, s2, .LBB1_558
# %bb.556:
	call	_ZdlPv
	j	.LBB1_558
.LBB1_557:
.Ltmp233:
	mv	s1, a0
.LBB1_558:
	addi	a0, sp, 336
	call	_ZNSt7__cxx1119basic_istringstreamIcSt11char_traitsIcESaIcEED1Ev
	j	.LBB1_564
.LBB1_559:
.Ltmp222:
	lw	a1, 44(sp)
	mv	s1, a0
	beq	a1, s3, .LBB1_564
# %bb.560:
	mv	a0, a1
	call	_ZdlPv
	j	.LBB1_564
.LBB1_561:
.Ltmp446:
	j	.LBB1_563
.LBB1_562:
.Ltmp443:
.LBB1_563:
	mv	s1, a0
.LBB1_564:
	lw	a0, 540(sp)
	beq	a0, s8, .LBB1_569
# %bb.565:
	call	_ZdlPv
	j	.LBB1_569
.LBB1_566:
.Ltmp209:
	j	.LBB1_568
.LBB1_567:
.Ltmp200:
.LBB1_568:
	mv	s1, a0
.LBB1_569:
	addi	a0, sp, 572
	call	_ZNSt7__cxx1119basic_istringstreamIcSt11char_traitsIcESaIcEED1Ev
	j	.LBB1_575
.LBB1_570:
.Ltmp181:
	lw	a1, 336(sp)
	mv	s1, a0
	beq	a1, s2, .LBB1_575
# %bb.571:
	mv	a0, a1
	call	_ZdlPv
	j	.LBB1_575
.LBB1_572:
.Ltmp178:
	j	.LBB1_574
.LBB1_573:
.Ltmp175:
.LBB1_574:
	mv	s1, a0
.LBB1_575:
	lw	a0, 776(sp)
	beq	a0, s7, .LBB1_578
# %bb.576:
	call	_ZdlPv
	j	.LBB1_578
.LBB1_577:
.Ltmp144:
	mv	s1, a0
.LBB1_578:
	addi	a0, sp, 816
	call	_ZNSt7__cxx1118basic_stringstreamIcSt11char_traitsIcESaIcEED1Ev
	j	.LBB1_583
.LBB1_579:
.Ltmp133:
	j	.LBB1_582
.LBB1_580:
.Ltmp125:
	j	.LBB1_582
.LBB1_581:
.Ltmp130:
.LBB1_582:
	mv	s1, a0
.LBB1_583:
	lw	a0, 1024(sp)
	addi	s2, sp, 1024
	beq	a0, s2, .LBB1_598
.LBB1_584:                              # =>This Inner Loop Header: Depth=1
	lw	s0, 0(a0)
	call	_ZdlPv
	mv	a0, s0
	bne	s0, s2, .LBB1_584
	j	.LBB1_598
.LBB1_585:
.Ltmp116:
	lw	a1, 1024(sp)
	mv	s1, a0
	beq	a1, s0, .LBB1_598
# %bb.586:
	mv	a0, a1
	addi	s2, sp, 1024
.LBB1_587:                              # =>This Inner Loop Header: Depth=1
	lw	s0, 0(a0)
	call	_ZdlPv
	mv	a0, s0
	bne	s0, s2, .LBB1_587
	j	.LBB1_598
.LBB1_588:
.Ltmp109:
	lw	a1, 572(sp)
	mv	s1, a0
	beq	a1, s2, .LBB1_591
# %bb.589:
	mv	a0, a1
	call	_ZdlPv
	j	.LBB1_591
.LBB1_590:
.Ltmp449:
	mv	s1, a0
.LBB1_591:
	lw	a0, 816(sp)
	bne	a0, s9, .LBB1_597
	j	.LBB1_598
.LBB1_592:
.Ltmp92:
	mv	s1, a0
	j	.LBB1_598
.LBB1_593:
.Ltmp85:
	lw	a1, 816(sp)
	mv	s1, a0
	beq	a1, s9, .LBB1_596
# %bb.594:
	mv	a0, a1
	call	_ZdlPv
	j	.LBB1_596
.LBB1_595:
.Ltmp82:
	mv	s1, a0
.LBB1_596:
	lw	a0, 572(sp)
	beq	a0, s2, .LBB1_598
.LBB1_597:
	call	_ZdlPv
.LBB1_598:
	addi	a0, sp, 1036
	call	_ZNSt13unordered_mapINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEiSt4hashIS5_ESt8equal_toIS5_ESaISt4pairIKS5_iEEED2Ev
	j	.LBB1_603
.LBB1_599:
.Ltmp79:
	call	__clang_call_terminate
.LBB1_600:
.Ltmp71:
	j	.LBB1_602
.LBB1_601:
.Ltmp76:
.LBB1_602:
	mv	s1, a0
.LBB1_603:
	addi	a0, sp, 1064
	call	_ZNSt3setIiSt4lessIiESaIiEED2Ev
	j	.LBB1_614
.LBB1_604:
.Ltmp68:
	j	.LBB1_613
.LBB1_605:
.Ltmp65:
	j	.LBB1_609
.LBB1_606:
.Ltmp51:
	j	.LBB1_613
.LBB1_607:
.Ltmp35:
	j	.LBB1_613
.LBB1_608:
.Ltmp60:
.LBB1_609:
	lw	a1, 816(sp)
	mv	s1, a0
	bne	a1, s9, .LBB1_611
	j	.LBB1_614
.LBB1_610:
.Ltmp38:
	lw	a1, 816(sp)
	mv	s1, a0
	beq	a1, s2, .LBB1_614
.LBB1_611:
	mv	a0, a1
	call	_ZdlPv
	j	.LBB1_614
.LBB1_612:
.Ltmp452:
.LBB1_613:
	mv	s1, a0
.LBB1_614:
	addi	a0, sp, 1088
	call	_ZNSt3mapINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEiSt4lessIS5_ESaISt4pairIKS5_iEEED2Ev
	mv	a0, s1
	call	_Unwind_Resume
.LBB1_615:
.Ltmp32:
	lw	a1, 816(sp)
	bne	a1, s2, .LBB1_617
# %bb.616:
	call	_Unwind_Resume
.LBB1_617:
	mv	s0, a0
	mv	a0, a1
	call	_ZdlPv
	mv	a0, s0
	call	_Unwind_Resume
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table1:
.Lexception0:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase0-.Lttbaseref0
.Lttbaseref0:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end0-.Lcst_begin0
.Lcst_begin0:
	.word	.Lfunc_begin0-.Lfunc_begin0     # >> Call Site 1 <<
	.word	.Ltmp0-.Lfunc_begin0            #   Call between .Lfunc_begin0 and .Ltmp0
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp0-.Lfunc_begin0            # >> Call Site 2 <<
	.word	.Ltmp29-.Ltmp0                  #   Call between .Ltmp0 and .Ltmp29
	.word	.Ltmp32-.Lfunc_begin0           #     jumps to .Ltmp32
	.byte	0                               #   On action: cleanup
	.word	.Ltmp33-.Lfunc_begin0           # >> Call Site 3 <<
	.word	.Ltmp34-.Ltmp33                 #   Call between .Ltmp33 and .Ltmp34
	.word	.Ltmp35-.Lfunc_begin0           #     jumps to .Ltmp35
	.byte	0                               #   On action: cleanup
	.word	.Ltmp34-.Lfunc_begin0           # >> Call Site 4 <<
	.word	.Ltmp36-.Ltmp34                 #   Call between .Ltmp34 and .Ltmp36
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp36-.Lfunc_begin0           # >> Call Site 5 <<
	.word	.Ltmp37-.Ltmp36                 #   Call between .Ltmp36 and .Ltmp37
	.word	.Ltmp38-.Lfunc_begin0           #     jumps to .Ltmp38
	.byte	0                               #   On action: cleanup
	.word	.Ltmp450-.Lfunc_begin0          # >> Call Site 6 <<
	.word	.Ltmp451-.Ltmp450               #   Call between .Ltmp450 and .Ltmp451
	.word	.Ltmp452-.Lfunc_begin0          #     jumps to .Ltmp452
	.byte	0                               #   On action: cleanup
	.word	.Ltmp49-.Lfunc_begin0           # >> Call Site 7 <<
	.word	.Ltmp48-.Ltmp49                 #   Call between .Ltmp49 and .Ltmp48
	.word	.Ltmp51-.Lfunc_begin0           #     jumps to .Ltmp51
	.byte	0                               #   On action: cleanup
	.word	.Ltmp52-.Lfunc_begin0           # >> Call Site 8 <<
	.word	.Ltmp57-.Ltmp52                 #   Call between .Ltmp52 and .Ltmp57
	.word	.Ltmp60-.Lfunc_begin0           #     jumps to .Ltmp60
	.byte	0                               #   On action: cleanup
	.word	.Ltmp61-.Lfunc_begin0           # >> Call Site 9 <<
	.word	.Ltmp64-.Ltmp61                 #   Call between .Ltmp61 and .Ltmp64
	.word	.Ltmp65-.Lfunc_begin0           #     jumps to .Ltmp65
	.byte	0                               #   On action: cleanup
	.word	.Ltmp66-.Lfunc_begin0           # >> Call Site 10 <<
	.word	.Ltmp67-.Ltmp66                 #   Call between .Ltmp66 and .Ltmp67
	.word	.Ltmp68-.Lfunc_begin0           #     jumps to .Ltmp68
	.byte	0                               #   On action: cleanup
	.word	.Ltmp69-.Lfunc_begin0           # >> Call Site 11 <<
	.word	.Ltmp70-.Ltmp69                 #   Call between .Ltmp69 and .Ltmp70
	.word	.Ltmp71-.Lfunc_begin0           #     jumps to .Ltmp71
	.byte	0                               #   On action: cleanup
	.word	.Ltmp74-.Lfunc_begin0           # >> Call Site 12 <<
	.word	.Ltmp73-.Ltmp74                 #   Call between .Ltmp74 and .Ltmp73
	.word	.Ltmp76-.Lfunc_begin0           #     jumps to .Ltmp76
	.byte	0                               #   On action: cleanup
	.word	.Ltmp77-.Lfunc_begin0           # >> Call Site 13 <<
	.word	.Ltmp78-.Ltmp77                 #   Call between .Ltmp77 and .Ltmp78
	.word	.Ltmp79-.Lfunc_begin0           #     jumps to .Ltmp79
	.byte	7                               #   On action: 4
	.word	.Ltmp80-.Lfunc_begin0           # >> Call Site 14 <<
	.word	.Ltmp81-.Ltmp80                 #   Call between .Ltmp80 and .Ltmp81
	.word	.Ltmp82-.Lfunc_begin0           #     jumps to .Ltmp82
	.byte	0                               #   On action: cleanup
	.word	.Ltmp81-.Lfunc_begin0           # >> Call Site 15 <<
	.word	.Ltmp83-.Ltmp81                 #   Call between .Ltmp81 and .Ltmp83
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp83-.Lfunc_begin0           # >> Call Site 16 <<
	.word	.Ltmp84-.Ltmp83                 #   Call between .Ltmp83 and .Ltmp84
	.word	.Ltmp85-.Lfunc_begin0           #     jumps to .Ltmp85
	.byte	0                               #   On action: cleanup
	.word	.Ltmp86-.Lfunc_begin0           # >> Call Site 17 <<
	.word	.Ltmp89-.Ltmp86                 #   Call between .Ltmp86 and .Ltmp89
	.word	.Ltmp92-.Lfunc_begin0           #     jumps to .Ltmp92
	.byte	0                               #   On action: cleanup
	.word	.Ltmp93-.Lfunc_begin0           # >> Call Site 18 <<
	.word	.Ltmp98-.Ltmp93                 #   Call between .Ltmp93 and .Ltmp98
	.word	.Ltmp449-.Lfunc_begin0          #     jumps to .Ltmp449
	.byte	0                               #   On action: cleanup
	.word	.Ltmp101-.Lfunc_begin0          # >> Call Site 19 <<
	.word	.Ltmp106-.Ltmp101               #   Call between .Ltmp101 and .Ltmp106
	.word	.Ltmp109-.Lfunc_begin0          #     jumps to .Ltmp109
	.byte	0                               #   On action: cleanup
	.word	.Ltmp110-.Lfunc_begin0          # >> Call Site 20 <<
	.word	.Ltmp115-.Ltmp110               #   Call between .Ltmp110 and .Ltmp115
	.word	.Ltmp116-.Lfunc_begin0          #     jumps to .Ltmp116
	.byte	0                               #   On action: cleanup
	.word	.Ltmp117-.Lfunc_begin0          # >> Call Site 21 <<
	.word	.Ltmp129-.Ltmp117               #   Call between .Ltmp117 and .Ltmp129
	.word	.Ltmp130-.Lfunc_begin0          #     jumps to .Ltmp130
	.byte	0                               #   On action: cleanup
	.word	.Ltmp123-.Lfunc_begin0          # >> Call Site 22 <<
	.word	.Ltmp122-.Ltmp123               #   Call between .Ltmp123 and .Ltmp122
	.word	.Ltmp125-.Lfunc_begin0          #     jumps to .Ltmp125
	.byte	0                               #   On action: cleanup
	.word	.Ltmp126-.Lfunc_begin0          # >> Call Site 23 <<
	.word	.Ltmp127-.Ltmp126               #   Call between .Ltmp126 and .Ltmp127
	.word	.Ltmp130-.Lfunc_begin0          #     jumps to .Ltmp130
	.byte	0                               #   On action: cleanup
	.word	.Ltmp131-.Lfunc_begin0          # >> Call Site 24 <<
	.word	.Ltmp132-.Ltmp131               #   Call between .Ltmp131 and .Ltmp132
	.word	.Ltmp133-.Lfunc_begin0          #     jumps to .Ltmp133
	.byte	0                               #   On action: cleanup
	.word	.Ltmp134-.Lfunc_begin0          # >> Call Site 25 <<
	.word	.Ltmp143-.Ltmp134               #   Call between .Ltmp134 and .Ltmp143
	.word	.Ltmp144-.Lfunc_begin0          #     jumps to .Ltmp144
	.byte	0                               #   On action: cleanup
	.word	.Ltmp145-.Lfunc_begin0          # >> Call Site 26 <<
	.word	.Ltmp172-.Ltmp145               #   Call between .Ltmp145 and .Ltmp172
	.word	.Ltmp175-.Lfunc_begin0          #     jumps to .Ltmp175
	.byte	0                               #   On action: cleanup
	.word	.Ltmp176-.Lfunc_begin0          # >> Call Site 27 <<
	.word	.Ltmp177-.Ltmp176               #   Call between .Ltmp176 and .Ltmp177
	.word	.Ltmp178-.Lfunc_begin0          #     jumps to .Ltmp178
	.byte	0                               #   On action: cleanup
	.word	.Ltmp177-.Lfunc_begin0          # >> Call Site 28 <<
	.word	.Ltmp179-.Ltmp177               #   Call between .Ltmp177 and .Ltmp179
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp179-.Lfunc_begin0          # >> Call Site 29 <<
	.word	.Ltmp180-.Ltmp179               #   Call between .Ltmp179 and .Ltmp180
	.word	.Ltmp181-.Lfunc_begin0          #     jumps to .Ltmp181
	.byte	0                               #   On action: cleanup
	.word	.Ltmp182-.Lfunc_begin0          # >> Call Site 30 <<
	.word	.Ltmp199-.Ltmp182               #   Call between .Ltmp182 and .Ltmp199
	.word	.Ltmp200-.Lfunc_begin0          #     jumps to .Ltmp200
	.byte	0                               #   On action: cleanup
	.word	.Ltmp201-.Lfunc_begin0          # >> Call Site 31 <<
	.word	.Ltmp206-.Ltmp201               #   Call between .Ltmp201 and .Ltmp206
	.word	.Ltmp209-.Lfunc_begin0          #     jumps to .Ltmp209
	.byte	0                               #   On action: cleanup
	.word	.Ltmp210-.Lfunc_begin0          # >> Call Site 32 <<
	.word	.Ltmp442-.Ltmp210               #   Call between .Ltmp210 and .Ltmp442
	.word	.Ltmp443-.Lfunc_begin0          #     jumps to .Ltmp443
	.byte	0                               #   On action: cleanup
	.word	.Ltmp444-.Lfunc_begin0          # >> Call Site 33 <<
	.word	.Ltmp217-.Ltmp444               #   Call between .Ltmp444 and .Ltmp217
	.word	.Ltmp446-.Lfunc_begin0          #     jumps to .Ltmp446
	.byte	0                               #   On action: cleanup
	.word	.Ltmp220-.Lfunc_begin0          # >> Call Site 34 <<
	.word	.Ltmp221-.Ltmp220               #   Call between .Ltmp220 and .Ltmp221
	.word	.Ltmp222-.Lfunc_begin0          #     jumps to .Ltmp222
	.byte	0                               #   On action: cleanup
	.word	.Ltmp223-.Lfunc_begin0          # >> Call Site 35 <<
	.word	.Ltmp230-.Ltmp223               #   Call between .Ltmp223 and .Ltmp230
	.word	.Ltmp233-.Lfunc_begin0          #     jumps to .Ltmp233
	.byte	0                               #   On action: cleanup
	.word	.Ltmp230-.Lfunc_begin0          # >> Call Site 36 <<
	.word	.Ltmp234-.Ltmp230               #   Call between .Ltmp230 and .Ltmp234
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp234-.Lfunc_begin0          # >> Call Site 37 <<
	.word	.Ltmp237-.Ltmp234               #   Call between .Ltmp234 and .Ltmp237
	.word	.Ltmp432-.Lfunc_begin0          #     jumps to .Ltmp432
	.byte	0                               #   On action: cleanup
	.word	.Ltmp238-.Lfunc_begin0          # >> Call Site 38 <<
	.word	.Ltmp239-.Ltmp238               #   Call between .Ltmp238 and .Ltmp239
	.word	.Ltmp240-.Lfunc_begin0          #     jumps to .Ltmp240
	.byte	0                               #   On action: cleanup
	.word	.Ltmp427-.Lfunc_begin0          # >> Call Site 39 <<
	.word	.Ltmp242-.Ltmp427               #   Call between .Ltmp427 and .Ltmp242
	.word	.Ltmp429-.Lfunc_begin0          #     jumps to .Ltmp429
	.byte	0                               #   On action: cleanup
	.word	.Ltmp430-.Lfunc_begin0          # >> Call Site 40 <<
	.word	.Ltmp254-.Ltmp430               #   Call between .Ltmp430 and .Ltmp254
	.word	.Ltmp432-.Lfunc_begin0          #     jumps to .Ltmp432
	.byte	0                               #   On action: cleanup
	.word	.Ltmp424-.Lfunc_begin0          # >> Call Site 41 <<
	.word	.Ltmp425-.Ltmp424               #   Call between .Ltmp424 and .Ltmp425
	.word	.Ltmp426-.Lfunc_begin0          #     jumps to .Ltmp426
	.byte	0                               #   On action: cleanup
	.word	.Ltmp425-.Lfunc_begin0          # >> Call Site 42 <<
	.word	.Ltmp257-.Ltmp425               #   Call between .Ltmp425 and .Ltmp257
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp257-.Lfunc_begin0          # >> Call Site 43 <<
	.word	.Ltmp274-.Ltmp257               #   Call between .Ltmp257 and .Ltmp274
	.word	.Ltmp277-.Lfunc_begin0          #     jumps to .Ltmp277
	.byte	0                               #   On action: cleanup
	.word	.Ltmp421-.Lfunc_begin0          # >> Call Site 44 <<
	.word	.Ltmp279-.Ltmp421               #   Call between .Ltmp421 and .Ltmp279
	.word	.Ltmp423-.Lfunc_begin0          #     jumps to .Ltmp423
	.byte	0                               #   On action: cleanup
	.word	.Ltmp418-.Lfunc_begin0          # >> Call Site 45 <<
	.word	.Ltmp281-.Ltmp418               #   Call between .Ltmp418 and .Ltmp281
	.word	.Ltmp420-.Lfunc_begin0          #     jumps to .Ltmp420
	.byte	0                               #   On action: cleanup
	.word	.Ltmp282-.Lfunc_begin0          # >> Call Site 46 <<
	.word	.Ltmp285-.Ltmp282               #   Call between .Ltmp282 and .Ltmp285
	.word	.Ltmp288-.Lfunc_begin0          #     jumps to .Ltmp288
	.byte	0                               #   On action: cleanup
	.word	.Ltmp289-.Lfunc_begin0          # >> Call Site 47 <<
	.word	.Ltmp290-.Ltmp289               #   Call between .Ltmp289 and .Ltmp290
	.word	.Ltmp291-.Lfunc_begin0          #     jumps to .Ltmp291
	.byte	0                               #   On action: cleanup
	.word	.Ltmp292-.Lfunc_begin0          # >> Call Site 48 <<
	.word	.Ltmp295-.Ltmp292               #   Call between .Ltmp292 and .Ltmp295
	.word	.Ltmp298-.Lfunc_begin0          #     jumps to .Ltmp298
	.byte	0                               #   On action: cleanup
	.word	.Ltmp299-.Lfunc_begin0          # >> Call Site 49 <<
	.word	.Ltmp302-.Ltmp299               #   Call between .Ltmp299 and .Ltmp302
	.word	.Ltmp305-.Lfunc_begin0          #     jumps to .Ltmp305
	.byte	0                               #   On action: cleanup
	.word	.Ltmp306-.Lfunc_begin0          # >> Call Site 50 <<
	.word	.Ltmp309-.Ltmp306               #   Call between .Ltmp306 and .Ltmp309
	.word	.Ltmp312-.Lfunc_begin0          #     jumps to .Ltmp312
	.byte	0                               #   On action: cleanup
	.word	.Ltmp313-.Lfunc_begin0          # >> Call Site 51 <<
	.word	.Ltmp314-.Ltmp313               #   Call between .Ltmp313 and .Ltmp314
	.word	.Ltmp315-.Lfunc_begin0          #     jumps to .Ltmp315
	.byte	0                               #   On action: cleanup
	.word	.Ltmp316-.Lfunc_begin0          # >> Call Site 52 <<
	.word	.Ltmp321-.Ltmp316               #   Call between .Ltmp316 and .Ltmp321
	.word	.Ltmp324-.Lfunc_begin0          #     jumps to .Ltmp324
	.byte	0                               #   On action: cleanup
	.word	.Ltmp325-.Lfunc_begin0          # >> Call Site 53 <<
	.word	.Ltmp328-.Ltmp325               #   Call between .Ltmp325 and .Ltmp328
	.word	.Ltmp329-.Lfunc_begin0          #     jumps to .Ltmp329
	.byte	0                               #   On action: cleanup
	.word	.Ltmp330-.Lfunc_begin0          # >> Call Site 54 <<
	.word	.Ltmp331-.Ltmp330               #   Call between .Ltmp330 and .Ltmp331
	.word	.Ltmp332-.Lfunc_begin0          #     jumps to .Ltmp332
	.byte	0                               #   On action: cleanup
	.word	.Ltmp333-.Lfunc_begin0          # >> Call Site 55 <<
	.word	.Ltmp336-.Ltmp333               #   Call between .Ltmp333 and .Ltmp336
	.word	.Ltmp337-.Lfunc_begin0          #     jumps to .Ltmp337
	.byte	0                               #   On action: cleanup
	.word	.Ltmp338-.Lfunc_begin0          # >> Call Site 56 <<
	.word	.Ltmp341-.Ltmp338               #   Call between .Ltmp338 and .Ltmp341
	.word	.Ltmp344-.Lfunc_begin0          #     jumps to .Ltmp344
	.byte	0                               #   On action: cleanup
	.word	.Ltmp347-.Lfunc_begin0          # >> Call Site 57 <<
	.word	.Ltmp346-.Ltmp347               #   Call between .Ltmp347 and .Ltmp346
	.word	.Ltmp349-.Lfunc_begin0          #     jumps to .Ltmp349
	.byte	3                               #   On action: 2
	.word	.Ltmp346-.Lfunc_begin0          # >> Call Site 58 <<
	.word	.Ltmp350-.Ltmp346               #   Call between .Ltmp346 and .Ltmp350
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp350-.Lfunc_begin0          # >> Call Site 59 <<
	.word	.Ltmp353-.Ltmp350               #   Call between .Ltmp350 and .Ltmp353
	.word	.Ltmp354-.Lfunc_begin0          #     jumps to .Ltmp354
	.byte	0                               #   On action: cleanup
	.word	.Ltmp357-.Lfunc_begin0          # >> Call Site 60 <<
	.word	.Ltmp358-.Ltmp357               #   Call between .Ltmp357 and .Ltmp358
	.word	.Ltmp359-.Lfunc_begin0          #     jumps to .Ltmp359
	.byte	0                               #   On action: cleanup
	.word	.Ltmp360-.Lfunc_begin0          # >> Call Site 61 <<
	.word	.Ltmp361-.Ltmp360               #   Call between .Ltmp360 and .Ltmp361
	.word	.Ltmp362-.Lfunc_begin0          #     jumps to .Ltmp362
	.byte	5                               #   On action: 3
	.word	.Ltmp361-.Lfunc_begin0          # >> Call Site 62 <<
	.word	.Ltmp363-.Ltmp361               #   Call between .Ltmp361 and .Ltmp363
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp363-.Lfunc_begin0          # >> Call Site 63 <<
	.word	.Ltmp366-.Ltmp363               #   Call between .Ltmp363 and .Ltmp366
	.word	.Ltmp367-.Lfunc_begin0          #     jumps to .Ltmp367
	.byte	0                               #   On action: cleanup
	.word	.Ltmp371-.Lfunc_begin0          # >> Call Site 64 <<
	.word	.Ltmp372-.Ltmp371               #   Call between .Ltmp371 and .Ltmp372
	.word	.Ltmp373-.Lfunc_begin0          #     jumps to .Ltmp373
	.byte	0                               #   On action: cleanup
	.word	.Ltmp374-.Lfunc_begin0          # >> Call Site 65 <<
	.word	.Ltmp375-.Ltmp374               #   Call between .Ltmp374 and .Ltmp375
	.word	.Ltmp376-.Lfunc_begin0          #     jumps to .Ltmp376
	.byte	0                               #   On action: cleanup
	.word	.Ltmp377-.Lfunc_begin0          # >> Call Site 66 <<
	.word	.Ltmp410-.Ltmp377               #   Call between .Ltmp377 and .Ltmp410
	.word	.Ltmp411-.Lfunc_begin0          #     jumps to .Ltmp411
	.byte	0                               #   On action: cleanup
	.word	.Ltmp410-.Lfunc_begin0          # >> Call Site 67 <<
	.word	.Ltmp412-.Ltmp410               #   Call between .Ltmp410 and .Ltmp412
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp412-.Lfunc_begin0          # >> Call Site 68 <<
	.word	.Ltmp413-.Ltmp412               #   Call between .Ltmp412 and .Ltmp413
	.word	.Ltmp414-.Lfunc_begin0          #     jumps to .Ltmp414
	.byte	7                               #   On action: 4
	.word	.Ltmp415-.Lfunc_begin0          # >> Call Site 69 <<
	.word	.Ltmp416-.Ltmp415               #   Call between .Ltmp415 and .Ltmp416
	.word	.Ltmp417-.Lfunc_begin0          #     jumps to .Ltmp417
	.byte	7                               #   On action: 4
	.word	.Ltmp368-.Lfunc_begin0          # >> Call Site 70 <<
	.word	.Ltmp356-.Ltmp368               #   Call between .Ltmp368 and .Ltmp356
	.word	.Ltmp370-.Lfunc_begin0          #     jumps to .Ltmp370
	.byte	7                               #   On action: 4
	.word	.Ltmp356-.Lfunc_begin0          # >> Call Site 71 <<
	.word	.Lfunc_end1-.Ltmp356            #   Call between .Ltmp356 and .Lfunc_end1
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end0:
	.byte	0                               # >> Action Record 1 <<
                                        #   Cleanup
	.byte	0                               #   No further actions
	.byte	2                               # >> Action Record 2 <<
                                        #   Catch TypeInfo 2
	.byte	125                             #   Continue to action 1
	.byte	3                               # >> Action Record 3 <<
                                        #   Catch TypeInfo 3
	.byte	123                             #   Continue to action 1
	.byte	1                               # >> Action Record 4 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
.Ltmp510:                               # TypeInfo 3
	.word	.L_ZTISt12out_of_range.DW.stub-.Ltmp510
.Ltmp511:                               # TypeInfo 2
	.word	.L_ZTISt16invalid_argument.DW.stub-.Ltmp511
	.word	0                               # TypeInfo 1
.Lttbase0:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt3mapINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEiSt4lessIS5_ESaISt4pairIKS5_iEEEixEOS5_,"axG",@progbits,_ZNSt3mapINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEiSt4lessIS5_ESaISt4pairIKS5_iEEEixEOS5_,comdat
	.weak	_ZNSt3mapINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEiSt4lessIS5_ESaISt4pairIKS5_iEEEixEOS5_ # -- Begin function _ZNSt3mapINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEiSt4lessIS5_ESaISt4pairIKS5_iEEEixEOS5_
	.p2align	1
	.type	_ZNSt3mapINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEiSt4lessIS5_ESaISt4pairIKS5_iEEEixEOS5_,@function
_ZNSt3mapINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEiSt4lessIS5_ESaISt4pairIKS5_iEEEixEOS5_: # @_ZNSt3mapINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEiSt4lessIS5_ESaISt4pairIKS5_iEEEixEOS5_
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -48
	.cfi_def_cfa_offset 48
	sw	ra, 44(sp)                      # 4-byte Folded Spill
	sw	s0, 40(sp)                      # 4-byte Folded Spill
	sw	s1, 36(sp)                      # 4-byte Folded Spill
	sw	s2, 32(sp)                      # 4-byte Folded Spill
	sw	s3, 28(sp)                      # 4-byte Folded Spill
	sw	s4, 24(sp)                      # 4-byte Folded Spill
	sw	s5, 20(sp)                      # 4-byte Folded Spill
	sw	s6, 16(sp)                      # 4-byte Folded Spill
	sw	s7, 12(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	.cfi_offset s5, -28
	.cfi_offset s6, -32
	.cfi_offset s7, -36
	mv	s3, a0
	lw	s0, 8(a0)
	mv	s2, a1
	addi	s4, a0, 4
	beqz	s0, .LBB2_17
# %bb.1:
	lw	s7, 4(s2)
	lw	s6, 0(s2)
	mv	s5, s4
	j	.LBB2_3
.LBB2_2:                                #   in Loop: Header=BB2_3 Depth=1
	srli	a0, a0, 29
	andi	a0, a0, 4
	add	a0, a0, s0
	lw	s0, 8(a0)
	beqz	s0, .LBB2_10
.LBB2_3:                                # =>This Inner Loop Header: Depth=1
	lw	s1, 20(s0)
	mv	a2, s7
	bltu	s7, s1, .LBB2_5
# %bb.4:                                #   in Loop: Header=BB2_3 Depth=1
	mv	a2, s1
.LBB2_5:                                #   in Loop: Header=BB2_3 Depth=1
	beqz	a2, .LBB2_7
# %bb.6:                                #   in Loop: Header=BB2_3 Depth=1
	lw	a0, 16(s0)
	mv	a1, s6
	call	memcmp
	bnez	a0, .LBB2_8
.LBB2_7:                                #   in Loop: Header=BB2_3 Depth=1
	sub	a0, s1, s7
.LBB2_8:                                #   in Loop: Header=BB2_3 Depth=1
	bltz	a0, .LBB2_2
# %bb.9:                                #   in Loop: Header=BB2_3 Depth=1
	mv	s5, s0
	j	.LBB2_2
.LBB2_10:
	beq	s5, s4, .LBB2_17
# %bb.11:
	lw	s0, 20(s5)
	mv	a2, s0
	bltu	s0, s7, .LBB2_13
# %bb.12:
	mv	a2, s7
.LBB2_13:
	beqz	a2, .LBB2_15
# %bb.14:
	lw	a1, 16(s5)
	mv	a0, s6
	call	memcmp
	bnez	a0, .LBB2_16
.LBB2_15:
	sub	a0, s7, s0
.LBB2_16:
	mv	s4, s5
	bgez	a0, .LBB2_18
.LBB2_17:
	sw	s2, 8(sp)
	lui	a0, %hi(_ZSt19piecewise_construct)
	addi	a2, a0, %lo(_ZSt19piecewise_construct)
	addi	a3, sp, 8
	addi	a4, sp, 7
	mv	a0, s3
	mv	a1, s4
	call	_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE22_M_emplace_hint_uniqueIJRKSt21piecewise_construct_tSt5tupleIJOS5_EESJ_IJEEEEESt17_Rb_tree_iteratorIS8_ESt23_Rb_tree_const_iteratorIS8_EDpOT_
	mv	s5, a0
.LBB2_18:
	addi	a0, s5, 40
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
.Lfunc_end2:
	.size	_ZNSt3mapINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEiSt4lessIS5_ESaISt4pairIKS5_iEEEixEOS5_, .Lfunc_end2-_ZNSt3mapINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEiSt4lessIS5_ESaISt4pairIKS5_iEEEixEOS5_
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt3setIiSt4lessIiESaIiEEC2ESt16initializer_listIiERKS1_RKS2_,"axG",@progbits,_ZNSt3setIiSt4lessIiESaIiEEC2ESt16initializer_listIiERKS1_RKS2_,comdat
	.weak	_ZNSt3setIiSt4lessIiESaIiEEC2ESt16initializer_listIiERKS1_RKS2_ # -- Begin function _ZNSt3setIiSt4lessIiESaIiEEC2ESt16initializer_listIiERKS1_RKS2_
	.p2align	1
	.type	_ZNSt3setIiSt4lessIiESaIiEEC2ESt16initializer_listIiERKS1_RKS2_,@function
_ZNSt3setIiSt4lessIiESaIiEEC2ESt16initializer_listIiERKS1_RKS2_: # @_ZNSt3setIiSt4lessIiESaIiEEC2ESt16initializer_listIiERKS1_RKS2_
.Lfunc_begin1:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception1
# %bb.0:
	addi	sp, sp, -32
	.cfi_def_cfa_offset 32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	sw	s2, 16(sp)                      # 4-byte Folded Spill
	sw	s3, 12(sp)                      # 4-byte Folded Spill
	sw	s4, 8(sp)                       # 4-byte Folded Spill
	sw	s5, 4(sp)                       # 4-byte Folded Spill
	sw	s6, 0(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	.cfi_offset s5, -28
	.cfi_offset s6, -32
	addi	s2, a0, 4
	sw	zero, 4(a0)
	sw	zero, 8(a0)
	sw	s2, 12(a0)
	sw	s2, 16(a0)
	sw	zero, 20(a0)
	beqz	a2, .LBB3_10
# %bb.1:
	mv	s5, a1
	mv	s3, a0
	slli	s1, a2, 2
	j	.LBB3_3
.LBB3_2:                                #   in Loop: Header=BB3_3 Depth=1
	addi	s1, s1, -4
	addi	s5, s5, 4
	beqz	s1, .LBB3_10
.LBB3_3:                                # =>This Inner Loop Header: Depth=1
.Ltmp453:
	mv	a0, s3
	mv	a1, s2
	mv	a2, s5
	call	_ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorIiERKi
.Ltmp454:
# %bb.4:                                #   in Loop: Header=BB3_3 Depth=1
	mv	s0, a1
	beqz	a1, .LBB3_2
# %bb.5:                                #   in Loop: Header=BB3_3 Depth=1
	lw	s6, 0(s5)
	li	s4, 1
	bnez	a0, .LBB3_8
# %bb.6:                                #   in Loop: Header=BB3_3 Depth=1
	beq	s2, s0, .LBB3_8
# %bb.7:                                #   in Loop: Header=BB3_3 Depth=1
	lw	a0, 16(s0)
	slt	s4, s6, a0
.LBB3_8:                                #   in Loop: Header=BB3_3 Depth=1
.Ltmp455:
	li	a0, 20
	call	_Znwj
	mv	a1, a0
.Ltmp456:
# %bb.9:                                #   in Loop: Header=BB3_3 Depth=1
	sw	s6, 16(a1)
	mv	a0, s4
	mv	a2, s0
	mv	a3, s2
	call	_ZSt29_Rb_tree_insert_and_rebalancebPSt18_Rb_tree_node_baseS0_RS_
	lw	a0, 20(s3)
	addi	a0, a0, 1
	sw	a0, 20(s3)
	j	.LBB3_2
.LBB3_10:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	lw	s5, 4(sp)                       # 4-byte Folded Reload
	lw	s6, 0(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB3_11:
.Ltmp457:
	mv	s0, a0
	mv	a0, s3
	call	_ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEED2Ev
	mv	a0, s0
	call	_Unwind_Resume
.Lfunc_end3:
	.size	_ZNSt3setIiSt4lessIiESaIiEEC2ESt16initializer_listIiERKS1_RKS2_, .Lfunc_end3-_ZNSt3setIiSt4lessIiESaIiEEC2ESt16initializer_listIiERKS1_RKS2_
	.cfi_endproc
	.section	.gcc_except_table._ZNSt3setIiSt4lessIiESaIiEEC2ESt16initializer_listIiERKS1_RKS2_,"aG",@progbits,_ZNSt3setIiSt4lessIiESaIiEEC2ESt16initializer_listIiERKS1_RKS2_,comdat
	.p2align	2, 0x0
GCC_except_table3:
.Lexception1:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end1-.Lcst_begin1
.Lcst_begin1:
	.word	.Ltmp453-.Lfunc_begin1          # >> Call Site 1 <<
	.word	.Ltmp456-.Ltmp453               #   Call between .Ltmp453 and .Ltmp456
	.word	.Ltmp457-.Lfunc_begin1          #     jumps to .Ltmp457
	.byte	0                               #   On action: cleanup
	.word	.Ltmp456-.Lfunc_begin1          # >> Call Site 2 <<
	.word	.Lfunc_end3-.Ltmp456            #   Call between .Ltmp456 and .Lfunc_end3
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end1:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt7__cxx114listIiSaIiEE4sortEv,"axG",@progbits,_ZNSt7__cxx114listIiSaIiEE4sortEv,comdat
	.weak	_ZNSt7__cxx114listIiSaIiEE4sortEv # -- Begin function _ZNSt7__cxx114listIiSaIiEE4sortEv
	.p2align	1
	.type	_ZNSt7__cxx114listIiSaIiEE4sortEv,@function
_ZNSt7__cxx114listIiSaIiEE4sortEv:      # @_ZNSt7__cxx114listIiSaIiEE4sortEv
	.cfi_startproc
# %bb.0:
	lw	a1, 0(a0)
	beq	a1, a0, .LBB4_25
# %bb.1:
	addi	sp, sp, -560
	.cfi_def_cfa_offset 560
	sw	ra, 556(sp)                     # 4-byte Folded Spill
	sw	s0, 552(sp)                     # 4-byte Folded Spill
	sw	s1, 548(sp)                     # 4-byte Folded Spill
	sw	s2, 544(sp)                     # 4-byte Folded Spill
	sw	s3, 540(sp)                     # 4-byte Folded Spill
	sw	s4, 536(sp)                     # 4-byte Folded Spill
	sw	s5, 532(sp)                     # 4-byte Folded Spill
	sw	s6, 528(sp)                     # 4-byte Folded Spill
	sw	s7, 524(sp)                     # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	.cfi_offset s5, -28
	.cfi_offset s6, -32
	.cfi_offset s7, -36
	mv	s2, a0
	lw	a0, 0(a1)
	beq	a0, s2, .LBB4_24
# %bb.2:
	addi	a0, sp, 516
	sw	a0, 520(sp)
	sw	a0, 516(sp)
	addi	a0, sp, 4
	addi	a2, sp, 516
.LBB4_3:                                # =>This Inner Loop Header: Depth=1
	sw	a0, 4(a0)
	sw	a0, 0(a0)
	addi	a0, a0, 8
	bne	a0, a2, .LBB4_3
# %bb.4:
	li	s6, 0
	addi	s5, sp, 516
	j	.LBB4_8
.LBB4_5:                                #   in Loop: Header=BB4_8 Depth=1
	li	s0, 8
.LBB4_6:                                #   in Loop: Header=BB4_8 Depth=1
	seqz	s7, s6
	addi	a0, sp, 516
	mv	a1, s4
	call	_ZNSt8__detail15_List_node_base4swapERS0_S1_
.LBB4_7:                                #   in Loop: Header=BB4_8 Depth=1
	lw	a1, 0(s2)
	add	s6, s6, s0
	beq	a1, s2, .LBB4_22
.LBB4_8:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB4_11 Depth 2
                                        #       Child Loop BB4_14 Depth 3
	lw	a2, 0(a1)
	addi	s4, sp, 4
	add	s3, s4, s6
	addi	a0, sp, 516
	call	_ZNSt8__detail15_List_node_base11_M_transferEPS0_S1_
	beqz	s6, .LBB4_5
# %bb.9:                                #   in Loop: Header=BB4_8 Depth=1
	addi	a0, sp, 4
	j	.LBB4_11
.LBB4_10:                               #   in Loop: Header=BB4_11 Depth=2
	addi	a0, sp, 516
	mv	a1, s4
	call	_ZNSt8__detail15_List_node_base4swapERS0_S1_
	addi	a0, s4, 8
	beq	a0, s3, .LBB4_21
.LBB4_11:                               #   Parent Loop BB4_8 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB4_14 Depth 3
	mv	s4, a0
	lw	s7, 0(a0)
	beq	s7, a0, .LBB4_20
# %bb.12:                               #   in Loop: Header=BB4_11 Depth=2
	lw	a1, 516(sp)
	beq	a1, s5, .LBB4_10
# %bb.13:                               #   in Loop: Header=BB4_11 Depth=2
	mv	s0, s7
.LBB4_14:                               #   Parent Loop BB4_8 Depth=1
                                        #     Parent Loop BB4_11 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	lw	a0, 8(a1)
	lw	a2, 8(s0)
	bge	a0, a2, .LBB4_16
# %bb.15:                               #   in Loop: Header=BB4_14 Depth=3
	lw	s1, 0(a1)
	mv	a0, s0
	mv	a2, s1
	call	_ZNSt8__detail15_List_node_base11_M_transferEPS0_S1_
	mv	a1, s1
	bne	s1, s5, .LBB4_17
	j	.LBB4_18
.LBB4_16:                               #   in Loop: Header=BB4_14 Depth=3
	lw	s0, 0(s0)
	beq	a1, s5, .LBB4_18
.LBB4_17:                               #   in Loop: Header=BB4_14 Depth=3
	bne	s0, s4, .LBB4_14
.LBB4_18:                               #   in Loop: Header=BB4_11 Depth=2
	beq	a1, s5, .LBB4_10
# %bb.19:                               #   in Loop: Header=BB4_11 Depth=2
	addi	a2, sp, 516
	mv	a0, s4
	call	_ZNSt8__detail15_List_node_base11_M_transferEPS0_S1_
	j	.LBB4_10
.LBB4_20:                               #   in Loop: Header=BB4_8 Depth=1
	li	s0, 0
	j	.LBB4_6
.LBB4_21:                               #   in Loop: Header=BB4_8 Depth=1
	xor	a0, s7, s4
	snez	s7, a0
	snez	s0, a0
	addi	a0, sp, 516
	mv	a1, s3
	call	_ZNSt8__detail15_List_node_base4swapERS0_S1_
	slli	s0, s0, 3
	j	.LBB4_7
.LBB4_22:
	li	a0, 8
	bne	s6, a0, .LBB4_26
.LBB4_23:
	slli	s7, s7, 3
	add	a0, s7, s3
	addi	a0, a0, -8
	mv	a1, s2
	call	_ZNSt8__detail15_List_node_base4swapERS0_S1_
.LBB4_24:
	lw	ra, 556(sp)                     # 4-byte Folded Reload
	lw	s0, 552(sp)                     # 4-byte Folded Reload
	lw	s1, 548(sp)                     # 4-byte Folded Reload
	lw	s2, 544(sp)                     # 4-byte Folded Reload
	lw	s3, 540(sp)                     # 4-byte Folded Reload
	lw	s4, 536(sp)                     # 4-byte Folded Reload
	lw	s5, 532(sp)                     # 4-byte Folded Reload
	lw	s6, 528(sp)                     # 4-byte Folded Reload
	lw	s7, 524(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 560
.LBB4_25:
	ret
.LBB4_26:
	addi	s5, sp, 4
	add	s6, s6, s5
	addi	a0, sp, 12
	j	.LBB4_28
.LBB4_27:                               #   in Loop: Header=BB4_28 Depth=1
	addi	a0, s4, 8
	mv	s5, s4
	beq	a0, s6, .LBB4_23
.LBB4_28:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB4_30 Depth 2
	lw	a1, 0(s5)
	lw	s0, 8(s5)
	mv	s4, a0
	xor	a0, a1, s5
	snez	a0, a0
	beq	s0, s4, .LBB4_35
# %bb.29:                               #   in Loop: Header=BB4_28 Depth=1
	beq	a1, s5, .LBB4_35
.LBB4_30:                               #   Parent Loop BB4_28 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	a0, 8(a1)
	lw	a2, 8(s0)
	bge	a0, a2, .LBB4_32
# %bb.31:                               #   in Loop: Header=BB4_30 Depth=2
	lw	s1, 0(a1)
	mv	a0, s0
	mv	a2, s1
	call	_ZNSt8__detail15_List_node_base11_M_transferEPS0_S1_
	mv	a1, s1
	j	.LBB4_33
.LBB4_32:                               #   in Loop: Header=BB4_30 Depth=2
	lw	s0, 0(s0)
.LBB4_33:                               #   in Loop: Header=BB4_30 Depth=2
	xor	a0, a1, s5
	snez	a0, a0
	beq	a1, s5, .LBB4_35
# %bb.34:                               #   in Loop: Header=BB4_30 Depth=2
	bne	s0, s4, .LBB4_30
.LBB4_35:                               #   in Loop: Header=BB4_28 Depth=1
	beqz	a0, .LBB4_27
# %bb.36:                               #   in Loop: Header=BB4_28 Depth=1
	mv	a0, s4
	mv	a2, s5
	call	_ZNSt8__detail15_List_node_base11_M_transferEPS0_S1_
	j	.LBB4_27
.Lfunc_end4:
	.size	_ZNSt7__cxx114listIiSaIiEE4sortEv, .Lfunc_end4-_ZNSt7__cxx114listIiSaIiEE4sortEv
	.cfi_endproc
                                        # -- End function
	.section	.rodata.cst32,"aM",@progbits,32
.LCPI5_0:                               # -- Begin function _ZStlsIcSt11char_traitsIcELj8EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE
	.ascii	"\000\001\034\002\035\016\030\003\036\026\024\017\031\021\004\b\037\033\r\027\025\023\020\007\032\f\022\006\013\005\n\t"
	.section	.text._ZStlsIcSt11char_traitsIcELj8EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE,"axG",@progbits,_ZStlsIcSt11char_traitsIcELj8EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE,comdat
	.weak	_ZStlsIcSt11char_traitsIcELj8EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE
	.p2align	1
	.type	_ZStlsIcSt11char_traitsIcELj8EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE,@function
_ZStlsIcSt11char_traitsIcELj8EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE: # @_ZStlsIcSt11char_traitsIcELj8EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE
.Lfunc_begin2:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception2
# %bb.0:
	addi	sp, sp, -64
	.cfi_def_cfa_offset 64
	sw	ra, 60(sp)                      # 4-byte Folded Spill
	sw	s0, 56(sp)                      # 4-byte Folded Spill
	sw	s1, 52(sp)                      # 4-byte Folded Spill
	sw	s2, 48(sp)                      # 4-byte Folded Spill
	sw	s3, 44(sp)                      # 4-byte Folded Spill
	sw	s4, 40(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	mv	s2, a0
	addi	s4, sp, 24
	lw	a0, 0(a0)
	sw	s4, 16(sp)
	sw	zero, 20(sp)
	sb	zero, 24(sp)
	lw	a0, -12(a0)
	mv	s1, a1
	add	a0, a0, s2
	addi	a1, a0, 108
	addi	a0, sp, 12
	call	_ZNSt6localeC1ERKS_
	lui	a0, %hi(_ZNSt5ctypeIcE2idE)
	addi	a0, a0, %lo(_ZNSt5ctypeIcE2idE)
	call	_ZNKSt6locale2id5_M_idEv
	lw	a1, 12(sp)
	lw	a1, 4(a1)
	slli	a0, a0, 2
	add	a0, a0, a1
	lw	s0, 0(a0)
	beqz	s0, .LBB5_20
# %bb.1:
	addi	a0, sp, 12
	call	_ZNSt6localeD1Ev
	lbu	a0, 28(s0)
	beqz	a0, .LBB5_3
# %bb.2:
	lbu	s3, 77(s0)
	lbu	s0, 78(s0)
	j	.LBB5_10
.LBB5_3:
.Ltmp458:
	mv	a0, s0
	call	_ZNKSt5ctypeIcE13_M_widen_initEv
.Ltmp459:
# %bb.4:
	lw	a0, 0(s0)
	lw	a2, 24(a0)
.Ltmp460:
	li	a1, 48
	mv	a0, s0
	jalr	a2
.Ltmp461:
# %bb.5:
	mv	s3, a0
	lbu	a0, 28(s0)
	beqz	a0, .LBB5_7
# %bb.6:
	lbu	s0, 78(s0)
	j	.LBB5_10
.LBB5_7:
.Ltmp462:
	mv	a0, s0
	call	_ZNKSt5ctypeIcE13_M_widen_initEv
.Ltmp463:
# %bb.8:
	lw	a0, 0(s0)
	lw	a2, 24(a0)
.Ltmp464:
	li	a1, 49
	mv	a0, s0
	jalr	a2
.Ltmp465:
# %bb.9:
	mv	s0, a0
.LBB5_10:
	lw	a2, 20(sp)
.Ltmp466:
	addi	a0, sp, 16
	li	a3, 8
	li	a1, 0
	mv	a4, s3
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE14_M_replace_auxEjjjc
.Ltmp467:
# %bb.11:
	lw	a0, 0(s1)
	beqz	a0, .LBB5_16
# %bb.12:
	neg	a1, a0
	and	a0, a0, a1
	lui	a1, 30667
	addi	a1, a1, 1329
	mul	a0, a0, a1
	srli	a0, a0, 27
	lui	a1, %hi(.LCPI5_0)
	addi	a1, a1, %lo(.LCPI5_0)
	add	a0, a0, a1
	lbu	a3, 0(a0)
	li	a0, 7
	bltu	a0, a3, .LBB5_16
# %bb.13:
	lui	a0, 30667
	addi	a0, a0, 1329
	lui	a1, %hi(.LCPI5_0)
	addi	a1, a1, %lo(.LCPI5_0)
	li	a2, 8
.LBB5_14:                               # =>This Inner Loop Header: Depth=1
	lw	a4, 16(sp)
	xori	a5, a3, 7
	add	a4, a4, a5
	sb	s0, 0(a4)
	lw	a4, 0(s1)
	addi	a3, a3, 1
	srl	a4, a4, a3
	beqz	a4, .LBB5_16
# %bb.15:                               #   in Loop: Header=BB5_14 Depth=1
	neg	a5, a4
	and	a4, a4, a5
	mul	a4, a4, a0
	srli	a4, a4, 27
	add	a4, a4, a1
	lbu	a4, 0(a4)
	add	a3, a3, a4
	bltu	a3, a2, .LBB5_14
.LBB5_16:
	lw	a1, 16(sp)
	lw	a2, 20(sp)
.Ltmp468:
	mv	a0, s2
	call	_ZSt16__ostream_insertIcSt11char_traitsIcEERSt13basic_ostreamIT_T0_ES6_PKS3_i
.Ltmp469:
# %bb.17:
	lw	a1, 16(sp)
	beq	a1, s4, .LBB5_19
# %bb.18:
	mv	s0, a0
	mv	a0, a1
	call	_ZdlPv
	mv	a0, s0
.LBB5_19:
	lw	ra, 60(sp)                      # 4-byte Folded Reload
	lw	s0, 56(sp)                      # 4-byte Folded Reload
	lw	s1, 52(sp)                      # 4-byte Folded Reload
	lw	s2, 48(sp)                      # 4-byte Folded Reload
	lw	s3, 44(sp)                      # 4-byte Folded Reload
	lw	s4, 40(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 64
	ret
.LBB5_20:
.Ltmp471:
	call	_ZSt16__throw_bad_castv
.Ltmp472:
# %bb.21:
.LBB5_22:
.Ltmp473:
	mv	s0, a0
	addi	a0, sp, 12
	call	_ZNSt6localeD1Ev
	j	.LBB5_24
.LBB5_23:
.Ltmp470:
	mv	s0, a0
.LBB5_24:
	lw	a0, 16(sp)
	beq	a0, s4, .LBB5_26
# %bb.25:
	call	_ZdlPv
.LBB5_26:
	mv	a0, s0
	call	_Unwind_Resume
.Lfunc_end5:
	.size	_ZStlsIcSt11char_traitsIcELj8EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE, .Lfunc_end5-_ZStlsIcSt11char_traitsIcELj8EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE
	.cfi_endproc
	.section	.gcc_except_table._ZStlsIcSt11char_traitsIcELj8EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE,"aG",@progbits,_ZStlsIcSt11char_traitsIcELj8EERSt13basic_ostreamIT_T0_ES6_RKSt6bitsetIXT1_EE,comdat
	.p2align	2, 0x0
GCC_except_table5:
.Lexception2:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end2-.Lcst_begin2
.Lcst_begin2:
	.word	.Ltmp458-.Lfunc_begin2          # >> Call Site 1 <<
	.word	.Ltmp469-.Ltmp458               #   Call between .Ltmp458 and .Ltmp469
	.word	.Ltmp470-.Lfunc_begin2          #     jumps to .Ltmp470
	.byte	0                               #   On action: cleanup
	.word	.Ltmp471-.Lfunc_begin2          # >> Call Site 2 <<
	.word	.Ltmp472-.Ltmp471               #   Call between .Ltmp471 and .Ltmp472
	.word	.Ltmp473-.Lfunc_begin2          #     jumps to .Ltmp473
	.byte	0                               #   On action: cleanup
	.word	.Ltmp472-.Lfunc_begin2          # >> Call Site 3 <<
	.word	.Lfunc_end5-.Ltmp472            #   Call between .Ltmp472 and .Lfunc_end5
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end2:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text.__clang_call_terminate,"axG",@progbits,__clang_call_terminate,comdat
	.hidden	__clang_call_terminate          # -- Begin function __clang_call_terminate
	.weak	__clang_call_terminate
	.p2align	1
	.type	__clang_call_terminate,@function
__clang_call_terminate:                 # @__clang_call_terminate
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	call	__cxa_begin_catch
	call	_ZSt9terminatev
.Lfunc_end6:
	.size	__clang_call_terminate, .Lfunc_end6-__clang_call_terminate
                                        # -- End function
	.section	.text._ZNSt13unordered_mapINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEiSt4hashIS5_ESt8equal_toIS5_ESaISt4pairIKS5_iEEED2Ev,"axG",@progbits,_ZNSt13unordered_mapINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEiSt4hashIS5_ESt8equal_toIS5_ESaISt4pairIKS5_iEEED2Ev,comdat
	.weak	_ZNSt13unordered_mapINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEiSt4hashIS5_ESt8equal_toIS5_ESaISt4pairIKS5_iEEED2Ev # -- Begin function _ZNSt13unordered_mapINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEiSt4hashIS5_ESt8equal_toIS5_ESaISt4pairIKS5_iEEED2Ev
	.p2align	1
	.type	_ZNSt13unordered_mapINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEiSt4hashIS5_ESt8equal_toIS5_ESaISt4pairIKS5_iEEED2Ev,@function
_ZNSt13unordered_mapINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEiSt4hashIS5_ESt8equal_toIS5_ESaISt4pairIKS5_iEEED2Ev: # @_ZNSt13unordered_mapINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEiSt4hashIS5_ESt8equal_toIS5_ESaISt4pairIKS5_iEEED2Ev
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	sw	s1, 4(sp)                       # 4-byte Folded Spill
	sw	s2, 0(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	mv	s2, a0
	lw	s1, 8(a0)
	bnez	s1, .LBB7_4
.LBB7_1:
	lw	a2, 4(s2)
	lw	a0, 0(s2)
	slli	a2, a2, 2
	li	a1, 0
	call	memset
	lw	a0, 0(s2)
	sw	zero, 12(s2)
	addi	a1, s2, 24
	sw	zero, 8(s2)
	beq	a1, a0, .LBB7_6
# %bb.2:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	lw	s2, 0(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZdlPv
.LBB7_3:                                #   in Loop: Header=BB7_4 Depth=1
	mv	a0, s1
	call	_ZdlPv
	mv	s1, s0
	beqz	s0, .LBB7_1
.LBB7_4:                                # =>This Inner Loop Header: Depth=1
	lw	a0, 4(s1)
	lw	s0, 0(s1)
	addi	a1, s1, 12
	beq	a0, a1, .LBB7_3
# %bb.5:                                #   in Loop: Header=BB7_4 Depth=1
	call	_ZdlPv
	j	.LBB7_3
.LBB7_6:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	lw	s2, 0(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end7:
	.size	_ZNSt13unordered_mapINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEiSt4hashIS5_ESt8equal_toIS5_ESaISt4pairIKS5_iEEED2Ev, .Lfunc_end7-_ZNSt13unordered_mapINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEiSt4hashIS5_ESt8equal_toIS5_ESaISt4pairIKS5_iEEED2Ev
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt3setIiSt4lessIiESaIiEED2Ev,"axG",@progbits,_ZNSt3setIiSt4lessIiESaIiEED2Ev,comdat
	.weak	_ZNSt3setIiSt4lessIiESaIiEED2Ev # -- Begin function _ZNSt3setIiSt4lessIiESaIiEED2Ev
	.p2align	1
	.type	_ZNSt3setIiSt4lessIiESaIiEED2Ev,@function
_ZNSt3setIiSt4lessIiESaIiEED2Ev:        # @_ZNSt3setIiSt4lessIiESaIiEED2Ev
.Lfunc_begin3:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception3
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	lw	a1, 8(a0)
.Ltmp474:
	call	_ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEE8_M_eraseEPSt13_Rb_tree_nodeIiE
.Ltmp475:
# %bb.1:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB8_2:
.Ltmp476:
	call	__clang_call_terminate
.Lfunc_end8:
	.size	_ZNSt3setIiSt4lessIiESaIiEED2Ev, .Lfunc_end8-_ZNSt3setIiSt4lessIiESaIiEED2Ev
	.cfi_endproc
	.section	.gcc_except_table._ZNSt3setIiSt4lessIiESaIiEED2Ev,"aG",@progbits,_ZNSt3setIiSt4lessIiESaIiEED2Ev,comdat
	.p2align	2, 0x0
GCC_except_table8:
.Lexception3:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase1-.Lttbaseref1
.Lttbaseref1:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end3-.Lcst_begin3
.Lcst_begin3:
	.word	.Ltmp474-.Lfunc_begin3          # >> Call Site 1 <<
	.word	.Ltmp475-.Ltmp474               #   Call between .Ltmp474 and .Ltmp475
	.word	.Ltmp476-.Lfunc_begin3          #     jumps to .Ltmp476
	.byte	1                               #   On action: 1
.Lcst_end3:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase1:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt3mapINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEiSt4lessIS5_ESaISt4pairIKS5_iEEED2Ev,"axG",@progbits,_ZNSt3mapINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEiSt4lessIS5_ESaISt4pairIKS5_iEEED2Ev,comdat
	.weak	_ZNSt3mapINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEiSt4lessIS5_ESaISt4pairIKS5_iEEED2Ev # -- Begin function _ZNSt3mapINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEiSt4lessIS5_ESaISt4pairIKS5_iEEED2Ev
	.p2align	1
	.type	_ZNSt3mapINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEiSt4lessIS5_ESaISt4pairIKS5_iEEED2Ev,@function
_ZNSt3mapINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEiSt4lessIS5_ESaISt4pairIKS5_iEEED2Ev: # @_ZNSt3mapINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEiSt4lessIS5_ESaISt4pairIKS5_iEEED2Ev
.Lfunc_begin4:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception4
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	lw	a1, 8(a0)
.Ltmp477:
	call	_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE8_M_eraseEPSt13_Rb_tree_nodeIS8_E
.Ltmp478:
# %bb.1:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB9_2:
.Ltmp479:
	call	__clang_call_terminate
.Lfunc_end9:
	.size	_ZNSt3mapINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEiSt4lessIS5_ESaISt4pairIKS5_iEEED2Ev, .Lfunc_end9-_ZNSt3mapINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEiSt4lessIS5_ESaISt4pairIKS5_iEEED2Ev
	.cfi_endproc
	.section	.gcc_except_table._ZNSt3mapINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEiSt4lessIS5_ESaISt4pairIKS5_iEEED2Ev,"aG",@progbits,_ZNSt3mapINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEiSt4lessIS5_ESaISt4pairIKS5_iEEED2Ev,comdat
	.p2align	2, 0x0
GCC_except_table9:
.Lexception4:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase2-.Lttbaseref2
.Lttbaseref2:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end4-.Lcst_begin4
.Lcst_begin4:
	.word	.Ltmp477-.Lfunc_begin4          # >> Call Site 1 <<
	.word	.Ltmp478-.Ltmp477               #   Call between .Ltmp477 and .Ltmp478
	.word	.Ltmp479-.Lfunc_begin4          #     jumps to .Ltmp479
	.byte	1                               #   On action: 1
.Lcst_end4:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase2:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEcEET_PFiPT0_jPKS8_PvEjSB_z,"axG",@progbits,_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEcEET_PFiPT0_jPKS8_PvEjSB_z,comdat
	.weak	_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEcEET_PFiPT0_jPKS8_PvEjSB_z # -- Begin function _ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEcEET_PFiPT0_jPKS8_PvEjSB_z
	.p2align	1
	.type	_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEcEET_PFiPT0_jPKS8_PvEjSB_z,@function
_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEcEET_PFiPT0_jPKS8_PvEjSB_z: # @_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEcEET_PFiPT0_jPKS8_PvEjSB_z
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -48
	.cfi_def_cfa_offset 48
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	sw	s2, 16(sp)                      # 4-byte Folded Spill
	sw	s3, 12(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -20
	.cfi_offset s0, -24
	.cfi_offset s1, -28
	.cfi_offset s2, -32
	.cfi_offset s3, -36
	addi	s0, sp, 32
	.cfi_def_cfa s0, 16
	mv	t0, a3
	mv	s1, a1
	mv	s3, a0
	sw	a7, 12(s0)
	sw	a6, 8(s0)
	sw	a5, 4(s0)
	sw	a4, 0(s0)
	addi	a0, a2, 15
	andi	a0, a0, -16
	sub	s2, sp, a0
	mv	sp, s2
	mv	a0, s0
	sw	a0, -28(s0)
	mv	a3, s0
	mv	a0, s2
	mv	a1, a2
	mv	a2, t0
	jalr	s1
	mv	s1, a0
	addi	a0, s3, 8
	sw	a0, 0(s3)
	sw	zero, 4(s3)
	li	a1, 16
	sw	s1, -24(s0)
	bltu	s1, a1, .LBB10_2
# %bb.1:
	addi	a1, s0, -24
	mv	a0, s3
	li	a2, 0
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERjj
	lw	a1, -24(s0)
	sw	a0, 0(s3)
	sw	a1, 8(s3)
.LBB10_2:
	beqz	s1, .LBB10_6
# %bb.3:
	li	a1, 1
	bne	s1, a1, .LBB10_5
# %bb.4:
	lbu	a1, 0(s2)
	sb	a1, 0(a0)
	j	.LBB10_6
.LBB10_5:
	mv	a1, s2
	mv	a2, s1
	call	memcpy
.LBB10_6:
	lw	a0, -24(s0)
	lw	a1, 0(s3)
	sw	a0, 4(s3)
	add	a0, a0, a1
	sb	zero, 0(a0)
	addi	sp, s0, -32
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.Lfunc_end10:
	.size	_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEcEET_PFiPT0_jPKS8_PvEjSB_z, .Lfunc_end10-_ZN9__gnu_cxx12__to_xstringINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEEcEET_PFiPT0_jPKS8_PvEjSB_z
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEED2Ev,"axG",@progbits,_ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEED2Ev,comdat
	.weak	_ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEED2Ev # -- Begin function _ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEED2Ev
	.p2align	1
	.type	_ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEED2Ev,@function
_ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEED2Ev: # @_ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEED2Ev
.Lfunc_begin5:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception5
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	lw	a1, 8(a0)
.Ltmp480:
	call	_ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEE8_M_eraseEPSt13_Rb_tree_nodeIiE
.Ltmp481:
# %bb.1:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB11_2:
.Ltmp482:
	call	__clang_call_terminate
.Lfunc_end11:
	.size	_ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEED2Ev, .Lfunc_end11-_ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEED2Ev
	.cfi_endproc
	.section	.gcc_except_table._ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEED2Ev,"aG",@progbits,_ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEED2Ev,comdat
	.p2align	2, 0x0
GCC_except_table11:
.Lexception5:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase3-.Lttbaseref3
.Lttbaseref3:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end5-.Lcst_begin5
.Lcst_begin5:
	.word	.Ltmp480-.Lfunc_begin5          # >> Call Site 1 <<
	.word	.Ltmp481-.Ltmp480               #   Call between .Ltmp480 and .Ltmp481
	.word	.Ltmp482-.Lfunc_begin5          #     jumps to .Ltmp482
	.byte	1                               #   On action: 1
.Lcst_end5:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase3:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEE8_M_eraseEPSt13_Rb_tree_nodeIiE,"axG",@progbits,_ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEE8_M_eraseEPSt13_Rb_tree_nodeIiE,comdat
	.weak	_ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEE8_M_eraseEPSt13_Rb_tree_nodeIiE # -- Begin function _ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEE8_M_eraseEPSt13_Rb_tree_nodeIiE
	.p2align	1
	.type	_ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEE8_M_eraseEPSt13_Rb_tree_nodeIiE,@function
_ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEE8_M_eraseEPSt13_Rb_tree_nodeIiE: # @_ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEE8_M_eraseEPSt13_Rb_tree_nodeIiE
	.cfi_startproc
# %bb.0:
	beqz	a1, .LBB12_4
# %bb.1:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	sw	s1, 4(sp)                       # 4-byte Folded Spill
	sw	s2, 0(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	mv	s1, a1
	mv	s2, a0
.LBB12_2:                               # =>This Inner Loop Header: Depth=1
	lw	a1, 12(s1)
	mv	a0, s2
	call	_ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEE8_M_eraseEPSt13_Rb_tree_nodeIiE
	lw	s0, 8(s1)
	mv	a0, s1
	call	_ZdlPv
	mv	s1, s0
	bnez	s0, .LBB12_2
# %bb.3:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	lw	s2, 0(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
.LBB12_4:
	ret
.Lfunc_end12:
	.size	_ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEE8_M_eraseEPSt13_Rb_tree_nodeIiE, .Lfunc_end12-_ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEE8_M_eraseEPSt13_Rb_tree_nodeIiE
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE8_M_eraseEPSt13_Rb_tree_nodeIS8_E,"axG",@progbits,_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE8_M_eraseEPSt13_Rb_tree_nodeIS8_E,comdat
	.weak	_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE8_M_eraseEPSt13_Rb_tree_nodeIS8_E # -- Begin function _ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE8_M_eraseEPSt13_Rb_tree_nodeIS8_E
	.p2align	1
	.type	_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE8_M_eraseEPSt13_Rb_tree_nodeIS8_E,@function
_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE8_M_eraseEPSt13_Rb_tree_nodeIS8_E: # @_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE8_M_eraseEPSt13_Rb_tree_nodeIS8_E
	.cfi_startproc
# %bb.0:
	beqz	a1, .LBB13_6
# %bb.1:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	sw	s1, 4(sp)                       # 4-byte Folded Spill
	sw	s2, 0(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	mv	s1, a1
	mv	s2, a0
	j	.LBB13_3
.LBB13_2:                               #   in Loop: Header=BB13_3 Depth=1
	mv	a0, s1
	call	_ZdlPv
	mv	s1, s0
	beqz	s0, .LBB13_5
.LBB13_3:                               # =>This Inner Loop Header: Depth=1
	lw	a1, 12(s1)
	mv	a0, s2
	call	_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE8_M_eraseEPSt13_Rb_tree_nodeIS8_E
	lw	a0, 16(s1)
	lw	s0, 8(s1)
	addi	a1, s1, 24
	beq	a0, a1, .LBB13_2
# %bb.4:                                #   in Loop: Header=BB13_3 Depth=1
	call	_ZdlPv
	j	.LBB13_2
.LBB13_5:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	lw	s2, 0(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
.LBB13_6:
	ret
.Lfunc_end13:
	.size	_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE8_M_eraseEPSt13_Rb_tree_nodeIS8_E, .Lfunc_end13-_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE8_M_eraseEPSt13_Rb_tree_nodeIS8_E
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE22_M_emplace_hint_uniqueIJRKSt21piecewise_construct_tSt5tupleIJOS5_EESJ_IJEEEEESt17_Rb_tree_iteratorIS8_ESt23_Rb_tree_const_iteratorIS8_EDpOT_,"axG",@progbits,_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE22_M_emplace_hint_uniqueIJRKSt21piecewise_construct_tSt5tupleIJOS5_EESJ_IJEEEEESt17_Rb_tree_iteratorIS8_ESt23_Rb_tree_const_iteratorIS8_EDpOT_,comdat
	.weak	_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE22_M_emplace_hint_uniqueIJRKSt21piecewise_construct_tSt5tupleIJOS5_EESJ_IJEEEEESt17_Rb_tree_iteratorIS8_ESt23_Rb_tree_const_iteratorIS8_EDpOT_ # -- Begin function _ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE22_M_emplace_hint_uniqueIJRKSt21piecewise_construct_tSt5tupleIJOS5_EESJ_IJEEEEESt17_Rb_tree_iteratorIS8_ESt23_Rb_tree_const_iteratorIS8_EDpOT_
	.p2align	1
	.type	_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE22_M_emplace_hint_uniqueIJRKSt21piecewise_construct_tSt5tupleIJOS5_EESJ_IJEEEEESt17_Rb_tree_iteratorIS8_ESt23_Rb_tree_const_iteratorIS8_EDpOT_,@function
_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE22_M_emplace_hint_uniqueIJRKSt21piecewise_construct_tSt5tupleIJOS5_EESJ_IJEEEEESt17_Rb_tree_iteratorIS8_ESt23_Rb_tree_const_iteratorIS8_EDpOT_: # @_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE22_M_emplace_hint_uniqueIJRKSt21piecewise_construct_tSt5tupleIJOS5_EESJ_IJEEEEESt17_Rb_tree_iteratorIS8_ESt23_Rb_tree_const_iteratorIS8_EDpOT_
.Lfunc_begin6:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception6
# %bb.0:
	addi	sp, sp, -48
	.cfi_def_cfa_offset 48
	sw	ra, 44(sp)                      # 4-byte Folded Spill
	sw	s0, 40(sp)                      # 4-byte Folded Spill
	sw	s1, 36(sp)                      # 4-byte Folded Spill
	sw	s2, 32(sp)                      # 4-byte Folded Spill
	sw	s3, 28(sp)                      # 4-byte Folded Spill
	sw	s4, 24(sp)                      # 4-byte Folded Spill
	sw	s5, 20(sp)                      # 4-byte Folded Spill
	sw	s6, 16(sp)                      # 4-byte Folded Spill
	sw	s7, 12(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	.cfi_offset s5, -28
	.cfi_offset s6, -32
	.cfi_offset s7, -36
	mv	s0, a3
	mv	s4, a1
	mv	s3, a0
	sw	a0, 4(sp)
	li	a0, 44
	call	_Znwj
	lw	s1, 0(s0)
	mv	s0, a0
	addi	s5, a0, 24
	sw	s5, 16(a0)
	lw	a1, 0(s1)
	addi	s6, s1, 8
	addi	s2, a0, 16
	beq	a1, s6, .LBB14_2
# %bb.1:
	sw	a1, 0(s2)
	lw	a0, 8(s1)
	sw	a0, 0(s5)
	lw	s7, 4(s1)
	j	.LBB14_3
.LBB14_2:
	lw	s7, 4(s1)
	addi	a2, s7, 1
	mv	a0, s5
	call	memcpy
.LBB14_3:
	sw	s7, 20(s0)
	sw	s6, 0(s1)
	sw	zero, 4(s1)
	sb	zero, 8(s1)
	sw	zero, 40(s0)
	sw	s0, 8(sp)
.Ltmp483:
	mv	a0, s3
	mv	a1, s4
	mv	a2, s2
	call	_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorIS8_ERS7_
.Ltmp484:
# %bb.4:
	mv	a2, a0
	mv	s4, a1
	beqz	a1, .LBB14_14
# %bb.5:
	addi	a3, s3, 4
	li	a0, 1
	bnez	a2, .LBB14_13
# %bb.6:
	beq	a3, s4, .LBB14_13
# %bb.7:
	lw	s5, 20(s0)
	lw	s1, 20(s4)
	mv	a2, s1
	bltu	s1, s5, .LBB14_9
# %bb.8:
	mv	a2, s5
.LBB14_9:
	beqz	a2, .LBB14_11
# %bb.10:
	lw	a1, 16(s4)
	lw	a0, 0(s2)
	mv	s2, a3
	call	memcmp
	mv	a3, s2
	bnez	a0, .LBB14_12
.LBB14_11:
	sub	a0, s5, s1
.LBB14_12:
	srli	a0, a0, 31
.LBB14_13:
	mv	a1, s0
	mv	a2, s4
	call	_ZSt29_Rb_tree_insert_and_rebalancebPSt18_Rb_tree_node_baseS0_RS_
	lw	a0, 20(s3)
	addi	a0, a0, 1
	sw	a0, 20(s3)
	mv	a0, s0
	j	.LBB14_17
.LBB14_14:
	mv	s1, a2
	lw	a0, 0(s2)
	beq	a0, s5, .LBB14_16
# %bb.15:
	call	_ZdlPv
.LBB14_16:
	mv	a0, s0
	call	_ZdlPv
	mv	a0, s1
.LBB14_17:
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
.LBB14_18:
.Ltmp485:
	mv	s0, a0
	addi	a0, sp, 4
	call	_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE10_Auto_nodeD2Ev
	mv	a0, s0
	call	_Unwind_Resume
.Lfunc_end14:
	.size	_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE22_M_emplace_hint_uniqueIJRKSt21piecewise_construct_tSt5tupleIJOS5_EESJ_IJEEEEESt17_Rb_tree_iteratorIS8_ESt23_Rb_tree_const_iteratorIS8_EDpOT_, .Lfunc_end14-_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE22_M_emplace_hint_uniqueIJRKSt21piecewise_construct_tSt5tupleIJOS5_EESJ_IJEEEEESt17_Rb_tree_iteratorIS8_ESt23_Rb_tree_const_iteratorIS8_EDpOT_
	.cfi_endproc
	.section	.gcc_except_table._ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE22_M_emplace_hint_uniqueIJRKSt21piecewise_construct_tSt5tupleIJOS5_EESJ_IJEEEEESt17_Rb_tree_iteratorIS8_ESt23_Rb_tree_const_iteratorIS8_EDpOT_,"aG",@progbits,_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE22_M_emplace_hint_uniqueIJRKSt21piecewise_construct_tSt5tupleIJOS5_EESJ_IJEEEEESt17_Rb_tree_iteratorIS8_ESt23_Rb_tree_const_iteratorIS8_EDpOT_,comdat
	.p2align	2, 0x0
GCC_except_table14:
.Lexception6:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end6-.Lcst_begin6
.Lcst_begin6:
	.word	.Lfunc_begin6-.Lfunc_begin6     # >> Call Site 1 <<
	.word	.Ltmp483-.Lfunc_begin6          #   Call between .Lfunc_begin6 and .Ltmp483
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp483-.Lfunc_begin6          # >> Call Site 2 <<
	.word	.Ltmp484-.Ltmp483               #   Call between .Ltmp483 and .Ltmp484
	.word	.Ltmp485-.Lfunc_begin6          #     jumps to .Ltmp485
	.byte	0                               #   On action: cleanup
	.word	.Ltmp484-.Lfunc_begin6          # >> Call Site 3 <<
	.word	.Lfunc_end14-.Ltmp484           #   Call between .Ltmp484 and .Lfunc_end14
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end6:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorIS8_ERS7_,"axG",@progbits,_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorIS8_ERS7_,comdat
	.weak	_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorIS8_ERS7_ # -- Begin function _ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorIS8_ERS7_
	.p2align	1
	.type	_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorIS8_ERS7_,@function
_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorIS8_ERS7_: # @_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorIS8_ERS7_
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -48
	.cfi_def_cfa_offset 48
	sw	ra, 44(sp)                      # 4-byte Folded Spill
	sw	s0, 40(sp)                      # 4-byte Folded Spill
	sw	s1, 36(sp)                      # 4-byte Folded Spill
	sw	s2, 32(sp)                      # 4-byte Folded Spill
	sw	s3, 28(sp)                      # 4-byte Folded Spill
	sw	s4, 24(sp)                      # 4-byte Folded Spill
	sw	s5, 20(sp)                      # 4-byte Folded Spill
	sw	s6, 16(sp)                      # 4-byte Folded Spill
	sw	s7, 12(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	.cfi_offset s5, -28
	.cfi_offset s6, -32
	.cfi_offset s7, -36
	mv	s4, a0
	addi	a0, a0, 4
	mv	s2, a2
	beq	a0, a1, .LBB15_6
# %bb.1:
	mv	s7, a1
	lw	s6, 4(s2)
	lw	s0, 20(a1)
	mv	s1, s0
	bltu	s0, s6, .LBB15_3
# %bb.2:
	mv	s1, s6
.LBB15_3:
	beqz	s1, .LBB15_14
# %bb.4:
	lw	s3, 16(s7)
	lw	s5, 0(s2)
	mv	a0, s5
	mv	a1, s3
	mv	a2, s1
	call	memcmp
	beqz	a0, .LBB15_15
# %bb.5:
	bgez	a0, .LBB15_16
	j	.LBB15_19
.LBB15_6:
	lw	a0, 20(s4)
	beqz	a0, .LBB15_37
# %bb.7:
	lw	a1, 16(s4)
	lw	s0, 20(a1)
	lw	s1, 4(s2)
	mv	a2, s1
	bltu	s1, s0, .LBB15_9
# %bb.8:
	mv	a2, s0
.LBB15_9:
	beqz	a2, .LBB15_11
# %bb.10:
	lw	a3, 0(s2)
	lw	a0, 16(a1)
	mv	s3, a1
	mv	a1, a3
	call	memcmp
	mv	a1, s3
	bnez	a0, .LBB15_12
.LBB15_11:
	sub	a0, s0, s1
.LBB15_12:
	bgez	a0, .LBB15_37
# %bb.13:
	li	a0, 0
	j	.LBB15_38
.LBB15_14:
	sub	a0, s6, s0
	bgez	a0, .LBB15_29
	j	.LBB15_19
.LBB15_15:
	sub	a0, s6, s0
	bltz	a0, .LBB15_19
.LBB15_16:
	mv	a0, s3
	mv	a1, s5
	mv	a2, s1
	call	memcmp
	beqz	a0, .LBB15_29
# %bb.17:
	bltz	a0, .LBB15_30
.LBB15_18:
	li	a1, 0
	mv	a0, s7
	j	.LBB15_38
.LBB15_19:
	lw	a0, 12(s4)
	beq	a0, s7, .LBB15_39
# %bb.20:
	mv	a0, s7
	call	_ZSt18_Rb_tree_decrementPSt18_Rb_tree_node_base
	mv	a1, a0
	lw	s0, 20(a0)
	mv	a2, s6
	bltu	s6, s0, .LBB15_22
# %bb.21:
	mv	a2, s0
.LBB15_22:
	beqz	a2, .LBB15_24
# %bb.23:
	lw	a3, 0(s2)
	lw	a0, 16(a1)
	mv	s1, a1
	mv	a1, a3
	call	memcmp
	mv	a1, s1
	bnez	a0, .LBB15_25
.LBB15_24:
	sub	a0, s0, s6
.LBB15_25:
	bgez	a0, .LBB15_37
# %bb.26:
	lw	a2, 12(a1)
	seqz	a0, a2
	addi	a0, a0, -1
	beqz	a2, .LBB15_28
# %bb.27:
	mv	a1, s7
.LBB15_28:
	and	a0, a0, s7
	j	.LBB15_38
.LBB15_29:
	sub	a0, s0, s6
	bgez	a0, .LBB15_18
.LBB15_30:
	lw	a0, 16(s4)
	beq	a0, s7, .LBB15_40
# %bb.31:
	mv	a0, s7
	call	_ZSt18_Rb_tree_incrementPSt18_Rb_tree_node_base
	mv	s3, a0
	lw	s0, 20(a0)
	mv	a2, s0
	bltu	s0, s6, .LBB15_33
# %bb.32:
	mv	a2, s6
.LBB15_33:
	beqz	a2, .LBB15_35
# %bb.34:
	lw	a1, 16(s3)
	lw	a0, 0(s2)
	call	memcmp
	bnez	a0, .LBB15_36
.LBB15_35:
	sub	a0, s6, s0
.LBB15_36:
	bltz	a0, .LBB15_41
.LBB15_37:
	mv	a0, s4
	mv	a1, s2
	call	_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE24_M_get_insert_unique_posERS7_
.LBB15_38:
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
.LBB15_39:
	mv	a0, s7
	mv	a1, s7
	j	.LBB15_38
.LBB15_40:
	li	a0, 0
	mv	a1, s7
	j	.LBB15_38
.LBB15_41:
	lw	a1, 12(s7)
	seqz	a0, a1
	addi	a0, a0, -1
	beqz	a1, .LBB15_43
# %bb.42:
	mv	s7, s3
.LBB15_43:
	and	a0, a0, s3
	mv	a1, s7
	j	.LBB15_38
.Lfunc_end15:
	.size	_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorIS8_ERS7_, .Lfunc_end15-_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorIS8_ERS7_
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE10_Auto_nodeD2Ev,"axG",@progbits,_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE10_Auto_nodeD2Ev,comdat
	.weak	_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE10_Auto_nodeD2Ev # -- Begin function _ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE10_Auto_nodeD2Ev
	.p2align	1
	.type	_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE10_Auto_nodeD2Ev,@function
_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE10_Auto_nodeD2Ev: # @_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE10_Auto_nodeD2Ev
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	lw	s0, 4(a0)
	beqz	s0, .LBB16_4
# %bb.1:
	lw	a0, 16(s0)
	addi	a1, s0, 24
	beq	a0, a1, .LBB16_3
# %bb.2:
	call	_ZdlPv
.LBB16_3:
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZdlPv
.LBB16_4:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end16:
	.size	_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE10_Auto_nodeD2Ev, .Lfunc_end16-_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE10_Auto_nodeD2Ev
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE24_M_get_insert_unique_posERS7_,"axG",@progbits,_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE24_M_get_insert_unique_posERS7_,comdat
	.weak	_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE24_M_get_insert_unique_posERS7_ # -- Begin function _ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE24_M_get_insert_unique_posERS7_
	.p2align	1
	.type	_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE24_M_get_insert_unique_posERS7_,@function
_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE24_M_get_insert_unique_posERS7_: # @_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE24_M_get_insert_unique_posERS7_
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -32
	.cfi_def_cfa_offset 32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	sw	s2, 16(sp)                      # 4-byte Folded Spill
	sw	s3, 12(sp)                      # 4-byte Folded Spill
	sw	s4, 8(sp)                       # 4-byte Folded Spill
	sw	s5, 4(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	.cfi_offset s5, -28
	mv	s3, a0
	lw	a2, 8(a0)
	mv	s2, a1
	beqz	a2, .LBB17_17
# %bb.1:
	lw	s1, 4(s2)
	lw	s4, 0(s2)
	j	.LBB17_4
.LBB17_2:                               #   in Loop: Header=BB17_4 Depth=1
	sub	a0, s1, s0
.LBB17_3:                               #   in Loop: Header=BB17_4 Depth=1
	srai	a1, a0, 31
	andi	a1, a1, -4
	add	a1, a1, s5
	lw	a2, 12(a1)
	beqz	a2, .LBB17_8
.LBB17_4:                               # =>This Inner Loop Header: Depth=1
	mv	s5, a2
	lw	s0, 20(a2)
	mv	a2, s0
	bltu	s0, s1, .LBB17_6
# %bb.5:                                #   in Loop: Header=BB17_4 Depth=1
	mv	a2, s1
.LBB17_6:                               #   in Loop: Header=BB17_4 Depth=1
	beqz	a2, .LBB17_2
# %bb.7:                                #   in Loop: Header=BB17_4 Depth=1
	lw	a1, 16(s5)
	mv	a0, s4
	call	memcmp
	bnez	a0, .LBB17_3
	j	.LBB17_2
.LBB17_8:
	mv	s4, s5
	bgez	a0, .LBB17_11
# %bb.9:
	lw	a0, 12(s3)
	beq	s5, a0, .LBB17_18
.LBB17_10:
	mv	a0, s5
	call	_ZSt18_Rb_tree_decrementPSt18_Rb_tree_node_base
	mv	s4, a0
.LBB17_11:
	lw	s3, 20(s4)
	lw	s1, 4(s2)
	mv	a2, s1
	bltu	s1, s3, .LBB17_13
# %bb.12:
	mv	a2, s3
.LBB17_13:
	beqz	a2, .LBB17_15
# %bb.14:
	lw	a1, 0(s2)
	lw	a0, 16(s4)
	call	memcmp
	bnez	a0, .LBB17_16
.LBB17_15:
	sub	a0, s3, s1
.LBB17_16:
	slti	a1, a0, 0
	srai	a0, a0, 31
	and	s5, a0, s5
	addi	a1, a1, -1
	and	a0, a1, s4
	j	.LBB17_19
.LBB17_17:
	addi	s5, s3, 4
	lw	a0, 12(s3)
	bne	s5, a0, .LBB17_10
.LBB17_18:
	li	a0, 0
.LBB17_19:
	mv	a1, s5
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	lw	s5, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.Lfunc_end17:
	.size	_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE24_M_get_insert_unique_posERS7_, .Lfunc_end17-_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE24_M_get_insert_unique_posERS7_
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE11equal_rangeERS7_,"axG",@progbits,_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE11equal_rangeERS7_,comdat
	.weak	_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE11equal_rangeERS7_ # -- Begin function _ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE11equal_rangeERS7_
	.p2align	1
	.type	_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE11equal_rangeERS7_,@function
_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE11equal_rangeERS7_: # @_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE11equal_rangeERS7_
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -32
	.cfi_def_cfa_offset 32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	sw	s2, 16(sp)                      # 4-byte Folded Spill
	sw	s3, 12(sp)                      # 4-byte Folded Spill
	sw	s4, 8(sp)                       # 4-byte Folded Spill
	sw	s5, 4(sp)                       # 4-byte Folded Spill
	sw	s6, 0(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	.cfi_offset s5, -28
	.cfi_offset s6, -32
	lw	s6, 8(a0)
	addi	s4, a0, 4
	beqz	s6, .LBB18_14
# %bb.1:
	lw	s5, 4(a1)
	lw	s2, 0(a1)
	j	.LBB18_3
.LBB18_2:                               #   in Loop: Header=BB18_3 Depth=1
	addi	a0, s6, 12
	lw	s6, 0(a0)
	beqz	s6, .LBB18_14
.LBB18_3:                               # =>This Inner Loop Header: Depth=1
	lw	s0, 20(s6)
	mv	s1, s5
	bltu	s5, s0, .LBB18_5
# %bb.4:                                #   in Loop: Header=BB18_3 Depth=1
	mv	s1, s0
.LBB18_5:                               #   in Loop: Header=BB18_3 Depth=1
	beqz	s1, .LBB18_8
# %bb.6:                                #   in Loop: Header=BB18_3 Depth=1
	lw	s3, 16(s6)
	mv	a0, s3
	mv	a1, s2
	mv	a2, s1
	call	memcmp
	beqz	a0, .LBB18_9
# %bb.7:                                #   in Loop: Header=BB18_3 Depth=1
	bgez	a0, .LBB18_10
	j	.LBB18_2
.LBB18_8:                               #   in Loop: Header=BB18_3 Depth=1
	sub	a0, s0, s5
	bgez	a0, .LBB18_11
	j	.LBB18_2
.LBB18_9:                               #   in Loop: Header=BB18_3 Depth=1
	sub	a0, s0, s5
	bltz	a0, .LBB18_2
.LBB18_10:                              #   in Loop: Header=BB18_3 Depth=1
	mv	a0, s2
	mv	a1, s3
	mv	a2, s1
	call	memcmp
	bnez	a0, .LBB18_12
.LBB18_11:                              #   in Loop: Header=BB18_3 Depth=1
	sub	a0, s5, s0
.LBB18_12:                              #   in Loop: Header=BB18_3 Depth=1
	bgez	a0, .LBB18_17
# %bb.13:                               #   in Loop: Header=BB18_3 Depth=1
	addi	a0, s6, 8
	mv	s4, s6
	lw	s6, 0(a0)
	bnez	s6, .LBB18_3
.LBB18_14:
	mv	s6, s4
.LBB18_15:
	mv	a1, s4
.LBB18_16:
	mv	a0, s6
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	lw	s5, 4(sp)                       # 4-byte Folded Reload
	lw	s6, 0(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB18_17:
	lw	s1, 8(s6)
	lw	s3, 12(s6)
	bnez	s1, .LBB18_20
.LBB18_18:
	bnez	s3, .LBB18_28
	j	.LBB18_15
.LBB18_19:                              #   in Loop: Header=BB18_20 Depth=1
	srli	a0, a0, 29
	andi	a0, a0, 4
	add	a0, a0, s1
	lw	s1, 8(a0)
	beqz	s1, .LBB18_18
.LBB18_20:                              # =>This Inner Loop Header: Depth=1
	lw	s0, 20(s1)
	mv	a2, s5
	bltu	s5, s0, .LBB18_22
# %bb.21:                               #   in Loop: Header=BB18_20 Depth=1
	mv	a2, s0
.LBB18_22:                              #   in Loop: Header=BB18_20 Depth=1
	beqz	a2, .LBB18_24
# %bb.23:                               #   in Loop: Header=BB18_20 Depth=1
	lw	a0, 16(s1)
	mv	a1, s2
	call	memcmp
	bnez	a0, .LBB18_25
.LBB18_24:                              #   in Loop: Header=BB18_20 Depth=1
	sub	a0, s0, s5
.LBB18_25:                              #   in Loop: Header=BB18_20 Depth=1
	bltz	a0, .LBB18_19
# %bb.26:                               #   in Loop: Header=BB18_20 Depth=1
	mv	s6, s1
	j	.LBB18_19
.LBB18_27:                              #   in Loop: Header=BB18_28 Depth=1
	srai	a0, a0, 31
	andi	a0, a0, -4
	add	a0, a0, s3
	lw	s3, 12(a0)
	mv	s4, a1
	beqz	s3, .LBB18_16
.LBB18_28:                              # =>This Inner Loop Header: Depth=1
	lw	s0, 20(s3)
	mv	a2, s0
	bltu	s0, s5, .LBB18_30
# %bb.29:                               #   in Loop: Header=BB18_28 Depth=1
	mv	a2, s5
.LBB18_30:                              #   in Loop: Header=BB18_28 Depth=1
	beqz	a2, .LBB18_32
# %bb.31:                               #   in Loop: Header=BB18_28 Depth=1
	lw	a1, 16(s3)
	mv	a0, s2
	call	memcmp
	bnez	a0, .LBB18_33
.LBB18_32:                              #   in Loop: Header=BB18_28 Depth=1
	sub	a0, s5, s0
.LBB18_33:                              #   in Loop: Header=BB18_28 Depth=1
	mv	a1, s3
	bltz	a0, .LBB18_27
# %bb.34:                               #   in Loop: Header=BB18_28 Depth=1
	mv	a1, s4
	j	.LBB18_27
.Lfunc_end18:
	.size	_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE11equal_rangeERS7_, .Lfunc_end18-_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE11equal_rangeERS7_
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE12_M_erase_auxESt23_Rb_tree_const_iteratorIS8_ESG_,"axG",@progbits,_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE12_M_erase_auxESt23_Rb_tree_const_iteratorIS8_ESG_,comdat
	.weak	_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE12_M_erase_auxESt23_Rb_tree_const_iteratorIS8_ESG_ # -- Begin function _ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE12_M_erase_auxESt23_Rb_tree_const_iteratorIS8_ESG_
	.p2align	1
	.type	_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE12_M_erase_auxESt23_Rb_tree_const_iteratorIS8_ESG_,@function
_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE12_M_erase_auxESt23_Rb_tree_const_iteratorIS8_ESG_: # @_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE12_M_erase_auxESt23_Rb_tree_const_iteratorIS8_ESG_
.Lfunc_begin7:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception7
# %bb.0:
	addi	sp, sp, -32
	.cfi_def_cfa_offset 32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	sw	s2, 16(sp)                      # 4-byte Folded Spill
	sw	s3, 12(sp)                      # 4-byte Folded Spill
	sw	s4, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	mv	s4, a0
	lw	a0, 12(a0)
	mv	s2, a2
	mv	s1, a1
	addi	s3, s4, 4
	bne	a0, a1, .LBB19_4
# %bb.1:
	bne	s3, s2, .LBB19_4
# %bb.2:
	lw	a1, 8(s4)
.Ltmp486:
	mv	a0, s4
	call	_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE8_M_eraseEPSt13_Rb_tree_nodeIS8_E
.Ltmp487:
# %bb.3:
	sw	zero, 8(s4)
	sw	s2, 12(s4)
	sw	s2, 16(s4)
	sw	zero, 20(s4)
	j	.LBB19_5
.LBB19_4:
	bne	s1, s2, .LBB19_7
.LBB19_5:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB19_6:                               #   in Loop: Header=BB19_7 Depth=1
	call	_ZdlPv
	lw	a0, 20(s4)
	addi	a0, a0, -1
	sw	a0, 20(s4)
	mv	s1, s0
	beq	s0, s2, .LBB19_5
.LBB19_7:                               # =>This Inner Loop Header: Depth=1
	mv	a0, s1
	call	_ZSt18_Rb_tree_incrementPKSt18_Rb_tree_node_base
	mv	s0, a0
	mv	a0, s1
	mv	a1, s3
	call	_ZSt28_Rb_tree_rebalance_for_erasePSt18_Rb_tree_node_baseRS_
	lw	a1, 16(a0)
	addi	a2, a0, 24
	beq	a1, a2, .LBB19_6
# %bb.8:                                #   in Loop: Header=BB19_7 Depth=1
	mv	s1, a0
	mv	a0, a1
	call	_ZdlPv
	mv	a0, s1
	j	.LBB19_6
.LBB19_9:
.Ltmp488:
	call	__clang_call_terminate
.Lfunc_end19:
	.size	_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE12_M_erase_auxESt23_Rb_tree_const_iteratorIS8_ESG_, .Lfunc_end19-_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE12_M_erase_auxESt23_Rb_tree_const_iteratorIS8_ESG_
	.cfi_endproc
	.section	.gcc_except_table._ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE12_M_erase_auxESt23_Rb_tree_const_iteratorIS8_ESG_,"aG",@progbits,_ZNSt8_Rb_treeINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESt10_Select1stIS8_ESt4lessIS5_ESaIS8_EE12_M_erase_auxESt23_Rb_tree_const_iteratorIS8_ESG_,comdat
	.p2align	2, 0x0
GCC_except_table19:
.Lexception7:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase4-.Lttbaseref4
.Lttbaseref4:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end7-.Lcst_begin7
.Lcst_begin7:
	.word	.Ltmp486-.Lfunc_begin7          # >> Call Site 1 <<
	.word	.Ltmp487-.Ltmp486               #   Call between .Ltmp486 and .Ltmp487
	.word	.Ltmp488-.Lfunc_begin7          #     jumps to .Ltmp488
	.byte	1                               #   On action: 1
.Lcst_end7:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase4:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorIiERKi,"axG",@progbits,_ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorIiERKi,comdat
	.weak	_ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorIiERKi # -- Begin function _ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorIiERKi
	.p2align	1
	.type	_ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorIiERKi,@function
_ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorIiERKi: # @_ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorIiERKi
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -32
	.cfi_def_cfa_offset 32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	sw	s2, 16(sp)                      # 4-byte Folded Spill
	sw	s3, 12(sp)                      # 4-byte Folded Spill
	sw	s4, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	addi	s0, a0, 4
	mv	s1, a1
	beq	s0, a1, .LBB20_7
# %bb.1:
	lw	s2, 0(a2)
	lw	a1, 16(s1)
	bge	s2, a1, .LBB20_14
# %bb.2:
	lw	s3, 12(a0)
	beq	s3, s1, .LBB20_23
# %bb.3:
	mv	s4, a0
	mv	a0, s1
	call	_ZSt18_Rb_tree_decrementPSt18_Rb_tree_node_base
	mv	a1, a0
	lw	a0, 16(a0)
	bge	a0, s2, .LBB20_24
# %bb.4:
	lw	a2, 12(a1)
	seqz	a0, a2
	addi	a0, a0, -1
	beqz	a2, .LBB20_6
# %bb.5:
	mv	a1, s1
.LBB20_6:
	and	a0, a0, s1
	j	.LBB20_43
.LBB20_7:
	lw	a1, 20(a0)
	beqz	a1, .LBB20_9
# %bb.8:
	lw	a1, 16(a0)
	lw	a3, 16(a1)
	lw	a4, 0(a2)
	blt	a3, a4, .LBB20_33
.LBB20_9:
	lw	a3, 8(a0)
	beqz	a3, .LBB20_28
# %bb.10:
	lw	a4, 0(a2)
	j	.LBB20_12
.LBB20_11:                              #   in Loop: Header=BB20_12 Depth=1
	add	a3, a3, a1
	lw	a3, 0(a3)
	beqz	a3, .LBB20_20
.LBB20_12:                              # =>This Inner Loop Header: Depth=1
	mv	a1, a3
	lw	a5, 16(a3)
	li	a3, 8
	blt	a4, a5, .LBB20_11
# %bb.13:                               #   in Loop: Header=BB20_12 Depth=1
	li	a3, 12
	j	.LBB20_11
.LBB20_14:
	bge	a1, s2, .LBB20_22
# %bb.15:
	lw	a1, 16(a0)
	beq	a1, s1, .LBB20_34
# %bb.16:
	mv	s3, a0
	mv	a0, s1
	call	_ZSt18_Rb_tree_incrementPSt18_Rb_tree_node_base
	lw	a1, 16(a0)
	bge	s2, a1, .LBB20_35
# %bb.17:
	lw	a2, 12(s1)
	seqz	a1, a2
	addi	a1, a1, -1
	beqz	a2, .LBB20_19
# %bb.18:
	mv	s1, a0
.LBB20_19:
	and	a0, a0, a1
	mv	a1, s1
	j	.LBB20_43
.LBB20_20:
	mv	a3, a1
	bge	a4, a5, .LBB20_30
# %bb.21:
	lw	a0, 12(a0)
	bne	a1, a0, .LBB20_29
	j	.LBB20_33
.LBB20_22:
	li	a1, 0
	mv	a0, s1
	j	.LBB20_43
.LBB20_23:
	mv	a0, s1
	mv	a1, s1
	j	.LBB20_43
.LBB20_24:
	lw	a0, 8(s4)
	mv	a1, s3
	bnez	a0, .LBB20_26
	j	.LBB20_32
.LBB20_25:                              #   in Loop: Header=BB20_26 Depth=1
	add	a0, a0, s0
	lw	a0, 0(a0)
	beqz	a0, .LBB20_31
.LBB20_26:                              # =>This Inner Loop Header: Depth=1
	mv	s0, a0
	lw	a2, 16(a0)
	li	a0, 8
	blt	s2, a2, .LBB20_25
# %bb.27:                               #   in Loop: Header=BB20_26 Depth=1
	li	a0, 12
	j	.LBB20_25
.LBB20_28:
	mv	a1, s1
	lw	a0, 12(a0)
	beq	s1, a0, .LBB20_33
.LBB20_29:
	mv	a0, a1
	mv	s0, a1
	mv	s1, a2
	call	_ZSt18_Rb_tree_decrementPSt18_Rb_tree_node_base
	mv	a1, s0
	mv	a3, a0
	lw	a5, 16(a0)
	lw	a4, 0(s1)
.LBB20_30:
	slt	a0, a5, a4
	neg	a2, a0
	and	a1, a1, a2
	addi	a0, a0, -1
	and	a0, a0, a3
	j	.LBB20_43
.LBB20_31:
	mv	a0, s0
	bge	s2, a2, .LBB20_42
.LBB20_32:
	bne	s0, a1, .LBB20_41
.LBB20_33:
	li	a0, 0
	j	.LBB20_43
.LBB20_34:
	li	a0, 0
	mv	a1, s1
	j	.LBB20_43
.LBB20_35:
	mv	a1, s3
	lw	a0, 8(s3)
	bnez	a0, .LBB20_37
	j	.LBB20_40
.LBB20_36:                              #   in Loop: Header=BB20_37 Depth=1
	add	a0, a0, s0
	lw	a0, 0(a0)
	beqz	a0, .LBB20_39
.LBB20_37:                              # =>This Inner Loop Header: Depth=1
	mv	s0, a0
	lw	a2, 16(a0)
	li	a0, 8
	blt	s2, a2, .LBB20_36
# %bb.38:                               #   in Loop: Header=BB20_37 Depth=1
	li	a0, 12
	j	.LBB20_36
.LBB20_39:
	mv	a0, s0
	bge	s2, a2, .LBB20_42
.LBB20_40:
	lw	a0, 12(a1)
	beq	s0, a0, .LBB20_44
.LBB20_41:
	mv	a0, s0
	call	_ZSt18_Rb_tree_decrementPSt18_Rb_tree_node_base
	lw	a2, 16(a0)
.LBB20_42:
	slt	a2, a2, s2
	neg	a1, a2
	and	a1, a1, s0
	addi	a2, a2, -1
	and	a0, a0, a2
.LBB20_43:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB20_44:
	li	a0, 0
	mv	a1, s0
	j	.LBB20_43
.Lfunc_end20:
	.size	_ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorIiERKi, .Lfunc_end20-_ZNSt8_Rb_treeIiiSt9_IdentityIiESt4lessIiESaIiEE29_M_get_insert_hint_unique_posESt23_Rb_tree_const_iteratorIiERKi
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt8__detail9_Map_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS6_iESaIS9_ENS_10_Select1stESt8equal_toIS6_ESt4hashIS6_ENS_18_Mod_range_hashingENS_20_Default_ranged_hashENS_20_Prime_rehash_policyENS_17_Hashtable_traitsILb1ELb0ELb1EEELb1EEixEOS6_,"axG",@progbits,_ZNSt8__detail9_Map_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS6_iESaIS9_ENS_10_Select1stESt8equal_toIS6_ESt4hashIS6_ENS_18_Mod_range_hashingENS_20_Default_ranged_hashENS_20_Prime_rehash_policyENS_17_Hashtable_traitsILb1ELb0ELb1EEELb1EEixEOS6_,comdat
	.weak	_ZNSt8__detail9_Map_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS6_iESaIS9_ENS_10_Select1stESt8equal_toIS6_ESt4hashIS6_ENS_18_Mod_range_hashingENS_20_Default_ranged_hashENS_20_Prime_rehash_policyENS_17_Hashtable_traitsILb1ELb0ELb1EEELb1EEixEOS6_ # -- Begin function _ZNSt8__detail9_Map_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS6_iESaIS9_ENS_10_Select1stESt8equal_toIS6_ESt4hashIS6_ENS_18_Mod_range_hashingENS_20_Default_ranged_hashENS_20_Prime_rehash_policyENS_17_Hashtable_traitsILb1ELb0ELb1EEELb1EEixEOS6_
	.p2align	1
	.type	_ZNSt8__detail9_Map_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS6_iESaIS9_ENS_10_Select1stESt8equal_toIS6_ESt4hashIS6_ENS_18_Mod_range_hashingENS_20_Default_ranged_hashENS_20_Prime_rehash_policyENS_17_Hashtable_traitsILb1ELb0ELb1EEELb1EEixEOS6_,@function
_ZNSt8__detail9_Map_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS6_iESaIS9_ENS_10_Select1stESt8equal_toIS6_ESt4hashIS6_ENS_18_Mod_range_hashingENS_20_Default_ranged_hashENS_20_Prime_rehash_policyENS_17_Hashtable_traitsILb1ELb0ELb1EEELb1EEixEOS6_: # @_ZNSt8__detail9_Map_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS6_iESaIS9_ENS_10_Select1stESt8equal_toIS6_ESt4hashIS6_ENS_18_Mod_range_hashingENS_20_Default_ranged_hashENS_20_Prime_rehash_policyENS_17_Hashtable_traitsILb1ELb0ELb1EEELb1EEixEOS6_
.Lfunc_begin8:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception8
# %bb.0:
	addi	sp, sp, -48
	.cfi_def_cfa_offset 48
	sw	ra, 44(sp)                      # 4-byte Folded Spill
	sw	s0, 40(sp)                      # 4-byte Folded Spill
	sw	s1, 36(sp)                      # 4-byte Folded Spill
	sw	s2, 32(sp)                      # 4-byte Folded Spill
	sw	s3, 28(sp)                      # 4-byte Folded Spill
	sw	s4, 24(sp)                      # 4-byte Folded Spill
	sw	s5, 20(sp)                      # 4-byte Folded Spill
	sw	s6, 16(sp)                      # 4-byte Folded Spill
	sw	s7, 12(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	.cfi_offset s5, -28
	.cfi_offset s6, -32
	.cfi_offset s7, -36
	mv	s3, a1
	lw	a3, 0(a1)
	lw	a1, 4(a1)
	mv	s2, a0
.Ltmp489:
	lui	a0, 815351
	addi	a2, a0, -1785
	mv	a0, a3
	call	_ZSt11_Hash_bytesPKvjj
.Ltmp490:
# %bb.1:
	mv	s5, a0
	lw	s7, 4(s2)
	lw	a0, 0(s2)
	remu	s6, s5, s7
	slli	a1, s6, 2
	add	a0, a0, a1
	lw	a0, 0(a0)
	lw	s4, 0(s3)
	beqz	a0, .LBB21_9
# %bb.2:
	lw	s0, 0(a0)
	lw	s1, 4(s3)
	lw	a0, 32(s0)
.LBB21_3:                               # =>This Inner Loop Header: Depth=1
	bne	a0, s5, .LBB21_7
# %bb.4:                                #   in Loop: Header=BB21_3 Depth=1
	lw	a0, 8(s0)
	bne	s1, a0, .LBB21_7
# %bb.5:                                #   in Loop: Header=BB21_3 Depth=1
	beqz	s1, .LBB21_14
# %bb.6:                                #   in Loop: Header=BB21_3 Depth=1
	lw	a1, 4(s0)
	mv	a0, s4
	mv	a2, s1
	call	memcmp
	beqz	a0, .LBB21_14
.LBB21_7:                               #   in Loop: Header=BB21_3 Depth=1
	lw	s0, 0(s0)
	beqz	s0, .LBB21_9
# %bb.8:                                #   in Loop: Header=BB21_3 Depth=1
	lw	a0, 32(s0)
	remu	a1, a0, s7
	beq	a1, s6, .LBB21_3
.LBB21_9:
	sw	s2, 4(sp)
	li	a0, 36
	call	_Znwj
	mv	s0, a0
	sw	zero, 0(a0)
	addi	a0, a0, 12
	addi	s1, s3, 8
	sw	a0, 4(s0)
	beq	s4, s1, .LBB21_11
# %bb.10:
	lw	a0, 8(s3)
	lw	s7, 4(s3)
	sw	s4, 4(s0)
	sw	a0, 12(s0)
	j	.LBB21_12
.LBB21_11:
	lw	s7, 4(s3)
	addi	a2, s7, 1
	mv	a1, s4
	call	memcpy
.LBB21_12:
	sw	s7, 8(s0)
	sw	s1, 0(s3)
	sw	zero, 4(s3)
	sb	zero, 8(s3)
	sw	zero, 28(s0)
	sw	s0, 8(sp)
.Ltmp492:
	li	a4, 1
	mv	a0, s2
	mv	a1, s6
	mv	a2, s5
	mv	a3, s0
	call	_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE21_M_insert_unique_nodeEjjPNSA_10_Hash_nodeIS8_Lb1EEEj
.Ltmp493:
# %bb.13:
	mv	s0, a0
.LBB21_14:
	addi	a0, s0, 28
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
.LBB21_15:
.Ltmp494:
	mv	s0, a0
	addi	a0, sp, 4
	call	_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE12_Scoped_nodeD2Ev
	mv	a0, s0
	call	_Unwind_Resume
.LBB21_16:
.Ltmp491:
	call	__clang_call_terminate
.Lfunc_end21:
	.size	_ZNSt8__detail9_Map_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS6_iESaIS9_ENS_10_Select1stESt8equal_toIS6_ESt4hashIS6_ENS_18_Mod_range_hashingENS_20_Default_ranged_hashENS_20_Prime_rehash_policyENS_17_Hashtable_traitsILb1ELb0ELb1EEELb1EEixEOS6_, .Lfunc_end21-_ZNSt8__detail9_Map_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS6_iESaIS9_ENS_10_Select1stESt8equal_toIS6_ESt4hashIS6_ENS_18_Mod_range_hashingENS_20_Default_ranged_hashENS_20_Prime_rehash_policyENS_17_Hashtable_traitsILb1ELb0ELb1EEELb1EEixEOS6_
	.cfi_endproc
	.section	.gcc_except_table._ZNSt8__detail9_Map_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS6_iESaIS9_ENS_10_Select1stESt8equal_toIS6_ESt4hashIS6_ENS_18_Mod_range_hashingENS_20_Default_ranged_hashENS_20_Prime_rehash_policyENS_17_Hashtable_traitsILb1ELb0ELb1EEELb1EEixEOS6_,"aG",@progbits,_ZNSt8__detail9_Map_baseINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS6_iESaIS9_ENS_10_Select1stESt8equal_toIS6_ESt4hashIS6_ENS_18_Mod_range_hashingENS_20_Default_ranged_hashENS_20_Prime_rehash_policyENS_17_Hashtable_traitsILb1ELb0ELb1EEELb1EEixEOS6_,comdat
	.p2align	2, 0x0
GCC_except_table21:
.Lexception8:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase5-.Lttbaseref5
.Lttbaseref5:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end8-.Lcst_begin8
.Lcst_begin8:
	.word	.Ltmp489-.Lfunc_begin8          # >> Call Site 1 <<
	.word	.Ltmp490-.Ltmp489               #   Call between .Ltmp489 and .Ltmp490
	.word	.Ltmp491-.Lfunc_begin8          #     jumps to .Ltmp491
	.byte	1                               #   On action: 1
	.word	.Ltmp490-.Lfunc_begin8          # >> Call Site 2 <<
	.word	.Ltmp492-.Ltmp490               #   Call between .Ltmp490 and .Ltmp492
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp492-.Lfunc_begin8          # >> Call Site 3 <<
	.word	.Ltmp493-.Ltmp492               #   Call between .Ltmp492 and .Ltmp493
	.word	.Ltmp494-.Lfunc_begin8          #     jumps to .Ltmp494
	.byte	0                               #   On action: cleanup
	.word	.Ltmp493-.Lfunc_begin8          # >> Call Site 4 <<
	.word	.Lfunc_end21-.Ltmp493           #   Call between .Ltmp493 and .Lfunc_end21
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end8:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase5:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE21_M_insert_unique_nodeEjjPNSA_10_Hash_nodeIS8_Lb1EEEj,"axG",@progbits,_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE21_M_insert_unique_nodeEjjPNSA_10_Hash_nodeIS8_Lb1EEEj,comdat
	.weak	_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE21_M_insert_unique_nodeEjjPNSA_10_Hash_nodeIS8_Lb1EEEj # -- Begin function _ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE21_M_insert_unique_nodeEjjPNSA_10_Hash_nodeIS8_Lb1EEEj
	.p2align	1
	.type	_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE21_M_insert_unique_nodeEjjPNSA_10_Hash_nodeIS8_Lb1EEEj,@function
_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE21_M_insert_unique_nodeEjjPNSA_10_Hash_nodeIS8_Lb1EEEj: # @_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE21_M_insert_unique_nodeEjjPNSA_10_Hash_nodeIS8_Lb1EEEj
.Lfunc_begin9:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception9
# %bb.0:
	addi	sp, sp, -32
	.cfi_def_cfa_offset 32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	sw	s2, 16(sp)                      # 4-byte Folded Spill
	sw	s3, 12(sp)                      # 4-byte Folded Spill
	sw	s4, 8(sp)                       # 4-byte Folded Spill
	sw	s5, 4(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	.cfi_offset s5, -28
	mv	s0, a0
	lw	s5, 20(a0)
	lw	a5, 4(a0)
	lw	s1, 12(a0)
	mv	s4, a3
	mv	s2, a2
	mv	s3, a1
	addi	a0, a0, 16
	mv	a1, a5
	mv	a2, s1
	mv	a3, a4
	call	_ZNKSt8__detail20_Prime_rehash_policy14_M_need_rehashEjjj
	andi	a0, a0, 1
	beqz	a0, .LBB22_3
# %bb.1:
.Ltmp495:
	mv	a0, s0
	call	_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE13_M_rehash_auxEjSt17integral_constantIbLb1EE
.Ltmp496:
# %bb.2:
	lw	a0, 4(s0)
	remu	s3, s2, a0
.LBB22_3:
	lw	a0, 0(s0)
	slli	s3, s3, 2
	add	a1, a0, s3
	lw	a2, 0(a1)
	sw	s2, 32(s4)
	beqz	a2, .LBB22_5
# %bb.4:
	lw	a0, 0(a2)
	sw	a0, 0(s4)
	lw	a0, 0(a1)
	sw	s4, 0(a0)
	j	.LBB22_8
.LBB22_5:
	lw	a1, 8(s0)
	sw	a1, 0(s4)
	sw	s4, 8(s0)
	lw	a2, 0(s4)
	addi	a1, s0, 8
	beqz	a2, .LBB22_7
# %bb.6:
	lw	a3, 4(s0)
	lw	a2, 32(a2)
	remu	a2, a2, a3
	slli	a2, a2, 2
	add	a0, a0, a2
	sw	s4, 0(a0)
	lw	a0, 0(s0)
.LBB22_7:
	add	a0, a0, s3
	sw	a1, 0(a0)
.LBB22_8:
	lw	a0, 12(s0)
	addi	a0, a0, 1
	sw	a0, 12(s0)
	mv	a0, s4
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	lw	s5, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB22_9:
.Ltmp497:
	call	__cxa_begin_catch
	sw	s5, 20(s0)
.Ltmp498:
	call	__cxa_rethrow
.Ltmp499:
# %bb.10:
.LBB22_11:
.Ltmp500:
	mv	s0, a0
.Ltmp501:
	call	__cxa_end_catch
.Ltmp502:
# %bb.12:
	mv	a0, s0
	call	_Unwind_Resume
.LBB22_13:
.Ltmp503:
	call	__clang_call_terminate
.Lfunc_end22:
	.size	_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE21_M_insert_unique_nodeEjjPNSA_10_Hash_nodeIS8_Lb1EEEj, .Lfunc_end22-_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE21_M_insert_unique_nodeEjjPNSA_10_Hash_nodeIS8_Lb1EEEj
	.cfi_endproc
	.section	.gcc_except_table._ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE21_M_insert_unique_nodeEjjPNSA_10_Hash_nodeIS8_Lb1EEEj,"aG",@progbits,_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE21_M_insert_unique_nodeEjjPNSA_10_Hash_nodeIS8_Lb1EEEj,comdat
	.p2align	2, 0x0
GCC_except_table22:
.Lexception9:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase6-.Lttbaseref6
.Lttbaseref6:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end9-.Lcst_begin9
.Lcst_begin9:
	.word	.Lfunc_begin9-.Lfunc_begin9     # >> Call Site 1 <<
	.word	.Ltmp495-.Lfunc_begin9          #   Call between .Lfunc_begin9 and .Ltmp495
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp495-.Lfunc_begin9          # >> Call Site 2 <<
	.word	.Ltmp496-.Ltmp495               #   Call between .Ltmp495 and .Ltmp496
	.word	.Ltmp497-.Lfunc_begin9          #     jumps to .Ltmp497
	.byte	1                               #   On action: 1
	.word	.Ltmp496-.Lfunc_begin9          # >> Call Site 3 <<
	.word	.Ltmp498-.Ltmp496               #   Call between .Ltmp496 and .Ltmp498
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp498-.Lfunc_begin9          # >> Call Site 4 <<
	.word	.Ltmp499-.Ltmp498               #   Call between .Ltmp498 and .Ltmp499
	.word	.Ltmp500-.Lfunc_begin9          #     jumps to .Ltmp500
	.byte	0                               #   On action: cleanup
	.word	.Ltmp501-.Lfunc_begin9          # >> Call Site 5 <<
	.word	.Ltmp502-.Ltmp501               #   Call between .Ltmp501 and .Ltmp502
	.word	.Ltmp503-.Lfunc_begin9          #     jumps to .Ltmp503
	.byte	1                               #   On action: 1
	.word	.Ltmp502-.Lfunc_begin9          # >> Call Site 6 <<
	.word	.Lfunc_end22-.Ltmp502           #   Call between .Ltmp502 and .Lfunc_end22
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end9:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase6:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE12_Scoped_nodeD2Ev,"axG",@progbits,_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE12_Scoped_nodeD2Ev,comdat
	.weak	_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE12_Scoped_nodeD2Ev # -- Begin function _ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE12_Scoped_nodeD2Ev
	.p2align	1
	.type	_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE12_Scoped_nodeD2Ev,@function
_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE12_Scoped_nodeD2Ev: # @_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE12_Scoped_nodeD2Ev
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	lw	s0, 4(a0)
	beqz	s0, .LBB23_4
# %bb.1:
	lw	a0, 4(s0)
	addi	a1, s0, 12
	beq	a0, a1, .LBB23_3
# %bb.2:
	call	_ZdlPv
.LBB23_3:
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZdlPv
.LBB23_4:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end23:
	.size	_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE12_Scoped_nodeD2Ev, .Lfunc_end23-_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE12_Scoped_nodeD2Ev
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE13_M_rehash_auxEjSt17integral_constantIbLb1EE,"axG",@progbits,_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE13_M_rehash_auxEjSt17integral_constantIbLb1EE,comdat
	.weak	_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE13_M_rehash_auxEjSt17integral_constantIbLb1EE # -- Begin function _ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE13_M_rehash_auxEjSt17integral_constantIbLb1EE
	.p2align	1
	.type	_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE13_M_rehash_auxEjSt17integral_constantIbLb1EE,@function
_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE13_M_rehash_auxEjSt17integral_constantIbLb1EE: # @_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE13_M_rehash_auxEjSt17integral_constantIbLb1EE
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -32
	.cfi_def_cfa_offset 32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	sw	s2, 16(sp)                      # 4-byte Folded Spill
	sw	s3, 12(sp)                      # 4-byte Folded Spill
	sw	s4, 8(sp)                       # 4-byte Folded Spill
	sw	s5, 4(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	.cfi_offset s5, -28
	mv	s5, a1
	mv	s2, a0
	li	a0, 1
	addi	s4, s2, 24
	beq	a1, a0, .LBB24_14
# %bb.1:
	srli	a0, s5, 29
	bnez	a0, .LBB24_15
# %bb.2:
	slli	s3, s5, 2
	mv	a0, s3
	call	_Znwj
	mv	s1, a0
	li	a1, 0
	mv	a2, s3
	call	memset
.LBB24_3:
	lw	a0, 8(s2)
	sw	zero, 8(s2)
	beqz	a0, .LBB24_11
# %bb.4:
	li	a4, 0
	addi	a1, s2, 8
	j	.LBB24_8
.LBB24_5:                               #   in Loop: Header=BB24_8 Depth=1
	lw	a3, 0(s0)
	sw	a3, 0(a0)
	lw	a5, 0(a5)
	mv	a3, a4
.LBB24_6:                               #   in Loop: Header=BB24_8 Depth=1
	sw	a0, 0(a5)
.LBB24_7:                               #   in Loop: Header=BB24_8 Depth=1
	mv	a0, a2
	mv	a4, a3
	beqz	a2, .LBB24_11
.LBB24_8:                               # =>This Inner Loop Header: Depth=1
	lw	a2, 32(a0)
	remu	a3, a2, s5
	slli	a5, a3, 2
	add	a5, a5, s1
	lw	s0, 0(a5)
	lw	a2, 0(a0)
	bnez	s0, .LBB24_5
# %bb.9:                                #   in Loop: Header=BB24_8 Depth=1
	lw	s0, 0(a1)
	sw	s0, 0(a0)
	sw	a0, 0(a1)
	sw	a1, 0(a5)
	lw	a5, 0(a0)
	beqz	a5, .LBB24_7
# %bb.10:                               #   in Loop: Header=BB24_8 Depth=1
	slli	a4, a4, 2
	add	a5, s1, a4
	j	.LBB24_6
.LBB24_11:
	lw	a0, 0(s2)
	beq	s4, a0, .LBB24_13
# %bb.12:
	call	_ZdlPv
.LBB24_13:
	sw	s5, 4(s2)
	sw	s1, 0(s2)
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	lw	s5, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB24_14:
	sw	zero, 24(s2)
	mv	s1, s4
	j	.LBB24_3
.LBB24_15:
	srli	a0, s5, 30
	beqz	a0, .LBB24_17
# %bb.16:
	call	_ZSt28__throw_bad_array_new_lengthv
.LBB24_17:
	call	_ZSt17__throw_bad_allocv
.Lfunc_end24:
	.size	_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE13_M_rehash_auxEjSt17integral_constantIbLb1EE, .Lfunc_end24-_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE13_M_rehash_auxEjSt17integral_constantIbLb1EE
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE4findERS7_,"axG",@progbits,_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE4findERS7_,comdat
	.weak	_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE4findERS7_ # -- Begin function _ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE4findERS7_
	.p2align	1
	.type	_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE4findERS7_,@function
_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE4findERS7_: # @_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE4findERS7_
.Lfunc_begin10:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception10
# %bb.0:
	addi	sp, sp, -32
	.cfi_def_cfa_offset 32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	sw	s2, 16(sp)                      # 4-byte Folded Spill
	sw	s3, 12(sp)                      # 4-byte Folded Spill
	sw	s4, 8(sp)                       # 4-byte Folded Spill
	sw	s5, 4(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	.cfi_offset s5, -28
	mv	s0, a0
	lw	a0, 12(a0)
	li	a2, 20
	mv	s2, a1
	bgeu	a2, a0, .LBB25_11
# %bb.1:
	lw	a0, 0(s2)
	lw	a1, 4(s2)
.Ltmp504:
	lui	a2, 815351
	addi	a2, a2, -1785
	call	_ZSt11_Hash_bytesPKvjj
.Ltmp505:
# %bb.2:
	mv	s3, a0
	lw	s4, 4(s0)
	lw	a0, 0(s0)
	remu	s5, s3, s4
	slli	a1, s5, 2
	add	a0, a0, a1
	lw	a0, 0(a0)
	beqz	a0, .LBB25_10
# %bb.3:
	lw	s0, 0(a0)
	lw	s1, 4(s2)
	lw	s2, 0(s2)
	lw	a0, 32(s0)
.LBB25_4:                               # =>This Inner Loop Header: Depth=1
	bne	a0, s3, .LBB25_8
# %bb.5:                                #   in Loop: Header=BB25_4 Depth=1
	lw	a0, 8(s0)
	bne	s1, a0, .LBB25_8
# %bb.6:                                #   in Loop: Header=BB25_4 Depth=1
	beqz	s1, .LBB25_17
# %bb.7:                                #   in Loop: Header=BB25_4 Depth=1
	lw	a1, 4(s0)
	mv	a0, s2
	mv	a2, s1
	call	memcmp
	beqz	a0, .LBB25_17
.LBB25_8:                               #   in Loop: Header=BB25_4 Depth=1
	lw	s0, 0(s0)
	beqz	s0, .LBB25_17
# %bb.9:                                #   in Loop: Header=BB25_4 Depth=1
	lw	a0, 32(s0)
	remu	a1, a0, s4
	beq	a1, s5, .LBB25_4
.LBB25_10:
	li	s0, 0
	j	.LBB25_17
.LBB25_11:
	lw	s0, 8(s0)
	beqz	s0, .LBB25_17
# %bb.12:
	lw	s1, 4(s2)
	lw	s2, 0(s2)
	j	.LBB25_14
.LBB25_13:                              #   in Loop: Header=BB25_14 Depth=1
	lw	s0, 0(s0)
	beqz	s0, .LBB25_17
.LBB25_14:                              # =>This Inner Loop Header: Depth=1
	lw	a0, 8(s0)
	bne	s1, a0, .LBB25_13
# %bb.15:                               #   in Loop: Header=BB25_14 Depth=1
	beqz	s1, .LBB25_17
# %bb.16:                               #   in Loop: Header=BB25_14 Depth=1
	lw	a1, 4(s0)
	mv	a0, s2
	mv	a2, s1
	call	memcmp
	bnez	a0, .LBB25_13
.LBB25_17:
	mv	a0, s0
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	lw	s5, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB25_18:
.Ltmp506:
	call	__clang_call_terminate
.Lfunc_end25:
	.size	_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE4findERS7_, .Lfunc_end25-_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE4findERS7_
	.cfi_endproc
	.section	.gcc_except_table._ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE4findERS7_,"aG",@progbits,_ZNSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE4findERS7_,comdat
	.p2align	2, 0x0
GCC_except_table25:
.Lexception10:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase7-.Lttbaseref7
.Lttbaseref7:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end10-.Lcst_begin10
.Lcst_begin10:
	.word	.Ltmp504-.Lfunc_begin10         # >> Call Site 1 <<
	.word	.Ltmp505-.Ltmp504               #   Call between .Ltmp504 and .Ltmp505
	.word	.Ltmp506-.Lfunc_begin10         #     jumps to .Ltmp506
	.byte	1                               #   On action: 1
.Lcst_end10:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase7:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNKSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE4findERS7_,"axG",@progbits,_ZNKSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE4findERS7_,comdat
	.weak	_ZNKSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE4findERS7_ # -- Begin function _ZNKSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE4findERS7_
	.p2align	1
	.type	_ZNKSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE4findERS7_,@function
_ZNKSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE4findERS7_: # @_ZNKSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE4findERS7_
.Lfunc_begin11:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception11
# %bb.0:
	addi	sp, sp, -32
	.cfi_def_cfa_offset 32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	sw	s2, 16(sp)                      # 4-byte Folded Spill
	sw	s3, 12(sp)                      # 4-byte Folded Spill
	sw	s4, 8(sp)                       # 4-byte Folded Spill
	sw	s5, 4(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	.cfi_offset s5, -28
	mv	s0, a0
	lw	a0, 12(a0)
	li	a2, 20
	mv	s2, a1
	bgeu	a2, a0, .LBB26_11
# %bb.1:
	lw	a0, 0(s2)
	lw	a1, 4(s2)
.Ltmp507:
	lui	a2, 815351
	addi	a2, a2, -1785
	call	_ZSt11_Hash_bytesPKvjj
.Ltmp508:
# %bb.2:
	mv	s3, a0
	lw	s4, 4(s0)
	lw	a0, 0(s0)
	remu	s5, s3, s4
	slli	a1, s5, 2
	add	a0, a0, a1
	lw	a0, 0(a0)
	beqz	a0, .LBB26_10
# %bb.3:
	lw	s0, 0(a0)
	lw	s1, 4(s2)
	lw	s2, 0(s2)
	lw	a0, 32(s0)
.LBB26_4:                               # =>This Inner Loop Header: Depth=1
	bne	a0, s3, .LBB26_8
# %bb.5:                                #   in Loop: Header=BB26_4 Depth=1
	lw	a0, 8(s0)
	bne	s1, a0, .LBB26_8
# %bb.6:                                #   in Loop: Header=BB26_4 Depth=1
	beqz	s1, .LBB26_17
# %bb.7:                                #   in Loop: Header=BB26_4 Depth=1
	lw	a1, 4(s0)
	mv	a0, s2
	mv	a2, s1
	call	memcmp
	beqz	a0, .LBB26_17
.LBB26_8:                               #   in Loop: Header=BB26_4 Depth=1
	lw	s0, 0(s0)
	beqz	s0, .LBB26_17
# %bb.9:                                #   in Loop: Header=BB26_4 Depth=1
	lw	a0, 32(s0)
	remu	a1, a0, s4
	beq	a1, s5, .LBB26_4
.LBB26_10:
	li	s0, 0
	j	.LBB26_17
.LBB26_11:
	lw	s0, 8(s0)
	beqz	s0, .LBB26_17
# %bb.12:
	lw	s1, 4(s2)
	lw	s2, 0(s2)
	j	.LBB26_14
.LBB26_13:                              #   in Loop: Header=BB26_14 Depth=1
	lw	s0, 0(s0)
	beqz	s0, .LBB26_17
.LBB26_14:                              # =>This Inner Loop Header: Depth=1
	lw	a0, 8(s0)
	bne	s1, a0, .LBB26_13
# %bb.15:                               #   in Loop: Header=BB26_14 Depth=1
	beqz	s1, .LBB26_17
# %bb.16:                               #   in Loop: Header=BB26_14 Depth=1
	lw	a1, 4(s0)
	mv	a0, s2
	mv	a2, s1
	call	memcmp
	bnez	a0, .LBB26_13
.LBB26_17:
	mv	a0, s0
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	lw	s5, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB26_18:
.Ltmp509:
	call	__clang_call_terminate
.Lfunc_end26:
	.size	_ZNKSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE4findERS7_, .Lfunc_end26-_ZNKSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE4findERS7_
	.cfi_endproc
	.section	.gcc_except_table._ZNKSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE4findERS7_,"aG",@progbits,_ZNKSt10_HashtableINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt4pairIKS5_iESaIS8_ENSt8__detail10_Select1stESt8equal_toIS5_ESt4hashIS5_ENSA_18_Mod_range_hashingENSA_20_Default_ranged_hashENSA_20_Prime_rehash_policyENSA_17_Hashtable_traitsILb1ELb0ELb1EEEE4findERS7_,comdat
	.p2align	2, 0x0
GCC_except_table26:
.Lexception11:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase8-.Lttbaseref8
.Lttbaseref8:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end11-.Lcst_begin11
.Lcst_begin11:
	.word	.Ltmp507-.Lfunc_begin11         # >> Call Site 1 <<
	.word	.Ltmp508-.Ltmp507               #   Call between .Ltmp507 and .Ltmp508
	.word	.Ltmp509-.Lfunc_begin11         #     jumps to .Ltmp509
	.byte	1                               #   On action: 1
.Lcst_end11:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase8:
	.p2align	2, 0x0
                                        # -- End function
	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	", "
	.size	.L.str, 3

	.type	.L.str.1,@object                # @.str.1
.L.str.1:
	.asciz	"hello "
	.size	.L.str.1, 7

	.type	.L.str.2,@object                # @.str.2
.L.str.2:
	.asciz	"cs"
	.size	.L.str.2, 3

	.type	.L.str.3,@object                # @.str.3
.L.str.3:
	.asciz	"str"
	.size	.L.str.3, 4

	.type	.L.str.4,@object                # @.str.4
.L.str.4:
	.asciz	"the"
	.size	.L.str.4, 4

	.type	.L.str.5,@object                # @.str.5
.L.str.5:
	.asciz	"cat"
	.size	.L.str.5, 4

	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"dog"
	.size	.L.str.6, 4

	.type	.L.str.7,@object                # @.str.7
.L.str.7:
	.asciz	"k"
	.size	.L.str.7, 2

	.type	.L.str.10,@object               # @.str.10
.L.str.10:
	.asciz	" word"
	.size	.L.str.10, 6

	.type	.L.str.11,@object               # @.str.11
.L.str.11:
	.asciz	"10 0x1f abc 7,8\nline two\n\nend"
	.size	.L.str.11, 30

	.type	.L.str.13,@object               # @.str.13
.L.str.13:
	.asciz	"hello world"
	.size	.L.str.13, 12

	.type	.L.str.14,@object               # @.str.14
.L.str.14:
	.asciz	"HELLO!!"
	.size	.L.str.14, 8

	.type	.L.str.15,@object               # @.str.15
.L.str.15:
	.asciz	"--"
	.size	.L.str.15, 3

	.type	.L.str.16,@object               # @.str.16
.L.str.16:
	.asciz	"wor"
	.size	.L.str.16, 4

	.type	.L.str.20,@object               # @.str.20
.L.str.20:
	.asciz	"1.5"
	.size	.L.str.20, 4

	.type	.L.str.21,@object               # @.str.21
.L.str.21:
	.asciz	"ab"
	.size	.L.str.21, 3

	.type	.L.str.22,@object               # @.str.22
.L.str.22:
	.asciz	"cd"
	.size	.L.str.22, 3

	.type	.L.str.23,@object               # @.str.23
.L.str.23:
	.asciz	"sum "
	.size	.L.str.23, 5

	.type	.L.str.24,@object               # @.str.24
.L.str.24:
	.asciz	"abc\n"
	.size	.L.str.24, 5

	.type	.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits,@object # @__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits
.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits:
	.asciz	"00010203040506070809101112131415161718192021222324252627282930313233343536373839404142434445464748495051525354555657585960616263646566676869707172737475767778798081828384858687888990919293949596979899"
	.size	.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits, 201

	.type	.L.str.25,@object               # @.str.25
.L.str.25:
	.asciz	"stoi"
	.size	.L.str.25, 5

	.type	.L.str.26,@object               # @.str.26
.L.str.26:
	.asciz	"stod"
	.size	.L.str.26, 5

	.type	.L.str.27,@object               # @.str.27
.L.str.27:
	.asciz	"%f"
	.size	.L.str.27, 3

	.type	.L.str.28,@object               # @.str.28
.L.str.28:
	.asciz	"basic_string::replace"
	.size	.L.str.28, 22

	.type	.L.str.29,@object               # @.str.29
.L.str.29:
	.asciz	"%s: __pos (which is %zu) > this->size() (which is %zu)"
	.size	.L.str.29, 55

	.type	.L.str.30,@object               # @.str.30
.L.str.30:
	.asciz	"basic_string: construction from null is not valid"
	.size	.L.str.30, 50

	.type	_ZSt19piecewise_construct,@object # @_ZSt19piecewise_construct
	.section	.rodata._ZSt19piecewise_construct,"aG",@progbits,_ZSt19piecewise_construct,comdat
	.weak	_ZSt19piecewise_construct
_ZSt19piecewise_construct:
	.zero	1
	.size	_ZSt19piecewise_construct, 1

	.type	.L.str.31,@object               # @.str.31
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.31:
	.asciz	"unordered_map::at"
	.size	.L.str.31, 18

	.type	.L.str.32,@object               # @.str.32
.L.str.32:
	.asciz	"basic_string::append"
	.size	.L.str.32, 21

	.type	.L.str.33,@object               # @.str.33
.L.str.33:
	.asciz	"basic_string::erase"
	.size	.L.str.33, 20

	.type	.L.str.34,@object               # @.str.34
.L.str.34:
	.asciz	"basic_string::substr"
	.size	.L.str.34, 21

	.type	.L.str.36,@object               # @.str.36
.L.str.36:
	.asciz	"basic_string::at: __n (which is %zu) >= this->size() (which is %zu)"
	.size	.L.str.36, 68

	.data
	.p2align	2, 0x0
.L_ZTISt12out_of_range.DW.stub:
	.word	_ZTISt12out_of_range
.L_ZTISt16invalid_argument.DW.stub:
	.word	_ZTISt16invalid_argument
	.hidden	DW.ref.__gxx_personality_v0
	.weak	DW.ref.__gxx_personality_v0
	.section	.data.DW.ref.__gxx_personality_v0,"awG",@progbits,DW.ref.__gxx_personality_v0,comdat
	.p2align	2, 0x0
	.type	DW.ref.__gxx_personality_v0,@object
	.size	DW.ref.__gxx_personality_v0, 4
DW.ref.__gxx_personality_v0:
	.word	__gxx_personality_v0
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym __gxx_personality_v0
	.addrsig_sym vsnprintf
	.addrsig_sym _Unwind_Resume
	.addrsig_sym _ZSt4cout
	.addrsig_sym _ZTISt16invalid_argument
	.addrsig_sym _ZTISt12out_of_range
	.addrsig_sym _ZSt3cin
	.addrsig_sym _ZSt19piecewise_construct
	.addrsig_sym _ZNSt5ctypeIcE2idE
