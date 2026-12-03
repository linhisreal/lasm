	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"zones_cpp.cpp"
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
.Lfunc_begin0:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception0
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
	addi	s7, sp, 16
	lui	a0, %hi(.Lconstinit)
	addi	s8, a0, %lo(.Lconstinit)
	li	s9, 28
	addi	s6, sp, 72
	li	s10, 16
	lui	a0, 419945
	addi	s2, a0, -320
	lui	a0, %hi(.L.str.24)
	addi	s3, a0, %lo(.L.str.24)
	li	s11, 1
	j	.LBB0_2
.LBB0_1:                                #   in Loop: Header=BB0_2 Depth=1
	addi	s9, s9, -4
	addi	s8, s8, 4
	beqz	s9, .LBB0_18
.LBB0_2:                                # =>This Inner Loop Header: Depth=1
	lw	s0, 0(s8)
	mv	a0, s0
	call	strlen
	mv	a1, s0
	call	_ZNSt6chrono11locate_zoneESt17basic_string_viewIcSt11char_traitsIcEE
	mv	s5, a0
	lw	s4, 0(a0)
	lw	s1, 4(a0)
	sw	s7, 8(sp)
	bnez	s4, .LBB0_4
# %bb.3:                                #   in Loop: Header=BB0_2 Depth=1
	bnez	s1, .LBB0_40
.LBB0_4:                                #   in Loop: Header=BB0_2 Depth=1
	mv	s0, s7
	bltu	s1, s10, .LBB0_9
# %bb.5:                                #   in Loop: Header=BB0_2 Depth=1
	bltz	s1, .LBB0_42
# %bb.6:                                #   in Loop: Header=BB0_2 Depth=1
	addi	a0, s1, 1
	bltz	a0, .LBB0_37
# %bb.7:                                #   in Loop: Header=BB0_2 Depth=1
.Ltmp0:
	call	_Znwj
.Ltmp1:
# %bb.8:                                #   in Loop: Header=BB0_2 Depth=1
	mv	s0, a0
	sw	a0, 8(sp)
	sw	s1, 16(sp)
.LBB0_9:                                #   in Loop: Header=BB0_2 Depth=1
	beqz	s1, .LBB0_13
# %bb.10:                               #   in Loop: Header=BB0_2 Depth=1
	bne	s1, s11, .LBB0_12
# %bb.11:                               #   in Loop: Header=BB0_2 Depth=1
	lbu	a0, 0(s4)
	sb	a0, 0(s0)
	j	.LBB0_13
.LBB0_12:                               #   in Loop: Header=BB0_2 Depth=1
	mv	a0, s0
	mv	a1, s4
	mv	a2, s1
	call	memcpy
.LBB0_13:                               #   in Loop: Header=BB0_2 Depth=1
	sw	s1, 12(sp)
	add	s0, s0, s1
	sb	zero, 0(s0)
	lw	s0, 8(sp)
.Ltmp3:
	addi	a0, sp, 32
	mv	a1, s5
	mv	a2, s2
	li	a3, 0
	call	_ZNKSt6chrono9time_zone15_M_get_sys_infoENS_10time_pointINS_3_V212system_clockENS_8durationIxSt5ratioILx1ELx1EEEEEE
.Ltmp4:
# %bb.14:                               #   in Loop: Header=BB0_2 Depth=1
	lw	a3, 36(sp)
	lw	a2, 32(sp)
	lw	a5, 44(sp)
	lw	a4, 40(sp)
	lw	a6, 48(sp)
	lw	a7, 56(sp)
	lw	a0, 64(sp)
	sw	a0, 0(sp)
	mv	a0, s3
	mv	a1, s0
	call	printf
	lw	a0, 64(sp)
	beq	a0, s6, .LBB0_16
# %bb.15:                               #   in Loop: Header=BB0_2 Depth=1
	call	_ZdlPv
.LBB0_16:                               #   in Loop: Header=BB0_2 Depth=1
	lw	a0, 8(sp)
	beq	a0, s7, .LBB0_1
# %bb.17:                               #   in Loop: Header=BB0_2 Depth=1
	call	_ZdlPv
	j	.LBB0_1
.LBB0_18:
	lui	a0, %hi(.L.str.8)
	addi	a1, a0, %lo(.L.str.8)
	li	a0, 12
	call	_ZNSt6chrono11locate_zoneESt17basic_string_viewIcSt11char_traitsIcEE
	mv	a1, a0
	lui	a0, 617124
	addi	a2, a0, 1792
	addi	a0, sp, 32
	li	a3, -1
	call	_ZNKSt6chrono9time_zone15_M_get_sys_infoENS_10time_pointINS_3_V212system_clockENS_8durationIxSt5ratioILx1ELx1EEEEEE
	lw	a3, 36(sp)
	lw	a2, 32(sp)
	lw	a5, 44(sp)
	lw	a4, 40(sp)
	lw	a6, 48(sp)
	lw	a7, 56(sp)
	lw	a0, 64(sp)
	lui	a1, %hi(.L.str.24)
	addi	s0, a1, %lo(.L.str.24)
	lui	a1, %hi(.L.str.7)
	addi	a1, a1, %lo(.L.str.7)
	sw	a0, 0(sp)
	mv	a0, s0
	call	printf
	lw	a0, 64(sp)
	beq	a0, s6, .LBB0_20
# %bb.19:
	call	_ZdlPv
.LBB0_20:
	lui	a0, %hi(.L.str.10)
	addi	a1, a0, %lo(.L.str.10)
	li	a0, 12
	call	_ZNSt6chrono11locate_zoneESt17basic_string_viewIcSt11char_traitsIcEE
	mv	a1, a0
	lui	a0, 106534
	addi	a2, a0, -64
	addi	a0, sp, 32
	li	a3, 0
	call	_ZNKSt6chrono9time_zone15_M_get_sys_infoENS_10time_pointINS_3_V212system_clockENS_8durationIxSt5ratioILx1ELx1EEEEEE
	lw	a3, 36(sp)
	lw	a2, 32(sp)
	lw	a5, 44(sp)
	lw	a4, 40(sp)
	lw	a6, 48(sp)
	lw	a7, 56(sp)
	lw	a0, 64(sp)
	lui	a1, %hi(.L.str.9)
	addi	a1, a1, %lo(.L.str.9)
	sw	a0, 0(sp)
	mv	a0, s0
	call	printf
	lw	a0, 64(sp)
	beq	a0, s6, .LBB0_22
# %bb.21:
	call	_ZdlPv
.LBB0_22:
	lui	a0, %hi(.L.str.12)
	addi	a1, a0, %lo(.L.str.12)
	li	a0, 30
	call	_ZNSt6chrono11locate_zoneESt17basic_string_viewIcSt11char_traitsIcEE
	mv	a1, a0
	lui	a0, 229228
	addi	a2, a0, 1712
	addi	a0, sp, 32
	li	a3, 0
	call	_ZNKSt6chrono9time_zone15_M_get_sys_infoENS_10time_pointINS_3_V212system_clockENS_8durationIxSt5ratioILx1ELx1EEEEEE
	lw	a3, 36(sp)
	lw	a2, 32(sp)
	lw	a5, 44(sp)
	lw	a4, 40(sp)
	lw	a6, 48(sp)
	lw	a7, 56(sp)
	lw	a0, 64(sp)
	lui	a1, %hi(.L.str.24)
	addi	s0, a1, %lo(.L.str.24)
	lui	a1, %hi(.L.str.11)
	addi	a1, a1, %lo(.L.str.11)
	sw	a0, 0(sp)
	mv	a0, s0
	call	printf
	lw	a0, 64(sp)
	beq	a0, s6, .LBB0_24
# %bb.23:
	call	_ZdlPv
.LBB0_24:
	lui	a0, %hi(.L.str.1)
	addi	a1, a0, %lo(.L.str.1)
	li	a0, 13
	call	_ZNSt6chrono11locate_zoneESt17basic_string_viewIcSt11char_traitsIcEE
	mv	a1, a0
	lui	a0, 124058
	addi	a2, a0, 128
	addi	a0, sp, 32
	li	a3, -1
	call	_ZNKSt6chrono9time_zone15_M_get_sys_infoENS_10time_pointINS_3_V212system_clockENS_8durationIxSt5ratioILx1ELx1EEEEEE
	lw	a3, 36(sp)
	lw	a2, 32(sp)
	lw	a5, 44(sp)
	lw	a4, 40(sp)
	lw	a6, 48(sp)
	lw	a7, 56(sp)
	lw	a0, 64(sp)
	lui	a1, %hi(.L.str.13)
	addi	a1, a1, %lo(.L.str.13)
	sw	a0, 0(sp)
	mv	a0, s0
	call	printf
	lw	a0, 64(sp)
	beq	a0, s6, .LBB0_26
# %bb.25:
	call	_ZdlPv
.LBB0_26:
	lui	a0, %hi(.L.str)
	addi	s0, a0, %lo(.L.str)
	lui	a0, 417490
	addi	a1, a0, -1240
	mv	a0, s0
	li	a2, 0
	call	_ZL5localPKcNSt6chrono10time_pointINS1_7local_tENS1_8durationIxSt5ratioILx1ELx1EEEEEE
	lui	a0, 422509
	addi	a1, a0, 536
	mv	a0, s0
	li	a2, 0
	call	_ZL5localPKcNSt6chrono10time_pointINS1_7local_tENS1_8durationIxSt5ratioILx1ELx1EEEEEE
	lui	a0, %hi(.L.str.14)
	addi	a0, a0, %lo(.L.str.14)
	lui	a1, 419238
	addi	a1, a1, 1152
	li	a2, 0
	call	_ZL5localPKcNSt6chrono10time_pointINS1_7local_tENS1_8durationIxSt5ratioILx1ELx1EEEEEE
.Ltmp6:
	lui	a0, %hi(.L.str.15)
	addi	a1, a0, %lo(.L.str.15)
	li	a0, 12
	call	_ZNSt6chrono11locate_zoneESt17basic_string_viewIcSt11char_traitsIcEE
.Ltmp7:
.LBB0_27:
	call	_ZNSt6chrono8get_tzdbEv
	mv	s0, a0
	lw	a0, 52(a0)
	lw	a1, 48(s0)
	lw	a3, -4(a0)
	lw	a2, -8(a0)
	sub	a0, a0, a1
	srai	a1, a0, 3
	bltz	a3, .LBB0_39
.LBB0_28:
	lui	a0, %hi(.L.str.16)
	addi	a0, a0, %lo(.L.str.16)
	call	printf
	lw	a0, 28(s0)
	lw	a1, 24(s0)
	sub	a0, a0, a1
	srai	a0, a0, 2
	lui	a1, 748983
	addi	a1, a1, -585
	mul	a0, a0, a1
	li	a1, 300
	bltu	a1, a0, .LBB0_30
# %bb.29:
	lui	a0, %hi(.L.str.19)
	addi	s1, a0, %lo(.L.str.19)
	j	.LBB0_31
.LBB0_30:
	lui	a0, %hi(.L.str.18)
	addi	s1, a0, %lo(.L.str.18)
.LBB0_31:
	call	_ZNSt6chrono13get_tzdb_listEv
	call	_ZNKSt6chrono9tzdb_list5frontEv
	beq	s0, a0, .LBB0_33
# %bb.32:
	lui	a0, %hi(.L.str.21)
	addi	a2, a0, %lo(.L.str.21)
	j	.LBB0_34
.LBB0_33:
	lui	a0, %hi(.L.str.20)
	addi	a2, a0, %lo(.L.str.20)
.LBB0_34:
	lui	a0, %hi(.L.str.17)
	addi	a0, a0, %lo(.L.str.17)
	mv	a1, s1
	call	printf
	lui	a0, %hi(.L.str.22)
	addi	a1, a0, %lo(.L.str.22)
	li	a0, 10
	call	_ZNSt6chrono11locate_zoneESt17basic_string_viewIcSt11char_traitsIcEE
	mv	a1, a0
	lui	a0, 419945
	addi	s0, a0, -320
	addi	a0, sp, 32
	mv	a2, s0
	li	a3, 0
	call	_ZNKSt6chrono9time_zone15_M_get_sys_infoENS_10time_pointINS_3_V212system_clockENS_8durationIxSt5ratioILx1ELx1EEEEEE
	lw	s2, 52(sp)
	lw	a0, 64(sp)
	lw	s1, 48(sp)
	beq	a0, s6, .LBB0_36
# %bb.35:
	call	_ZdlPv
.LBB0_36:
	add	a2, s1, s0
	sltu	a3, a2, s1
	add	a3, a3, s2
	lui	a0, %hi(.L.str.23)
	addi	a0, a0, %lo(.L.str.23)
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
	addi	sp, sp, 144
	ret
.LBB0_37:
.Ltmp9:
	call	_ZSt17__throw_bad_allocv
.Ltmp10:
# %bb.38:
.LBB0_39:
	snez	a0, a2
	neg	a2, a2
	neg	a3, a3
	sub	a3, a3, a0
	j	.LBB0_28
.LBB0_40:
.Ltmp13:
	lui	a0, %hi(.L.str.25)
	addi	a0, a0, %lo(.L.str.25)
	call	_ZSt19__throw_logic_errorPKc
.Ltmp14:
# %bb.41:
.LBB0_42:
.Ltmp11:
	lui	a0, %hi(.L.str.26)
	addi	a0, a0, %lo(.L.str.26)
	call	_ZSt20__throw_length_errorPKc
.Ltmp12:
# %bb.43:
.LBB0_44:
.Ltmp8:
	li	a2, 1
	bne	a1, a2, .LBB0_47
# %bb.45:
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lw	a1, 8(a1)
	jalr	a1
	call	puts
	call	__cxa_end_catch
	j	.LBB0_27
.LBB0_46:
.Ltmp2:
.LBB0_47:
	call	_Unwind_Resume
.LBB0_48:
.Ltmp5:
	lw	a1, 8(sp)
	mv	s0, a0
	beq	a1, s7, .LBB0_50
# %bb.49:
	mv	a0, a1
	call	_ZdlPv
.LBB0_50:
	mv	a0, s0
	call	_Unwind_Resume
.LBB0_51:
.Ltmp15:
	call	_Unwind_Resume
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table0:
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
	.word	.Ltmp1-.Ltmp0                   #   Call between .Ltmp0 and .Ltmp1
	.word	.Ltmp2-.Lfunc_begin0            #     jumps to .Ltmp2
	.byte	0                               #   On action: cleanup
	.word	.Ltmp1-.Lfunc_begin0            # >> Call Site 3 <<
	.word	.Ltmp3-.Ltmp1                   #   Call between .Ltmp1 and .Ltmp3
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp3-.Lfunc_begin0            # >> Call Site 4 <<
	.word	.Ltmp4-.Ltmp3                   #   Call between .Ltmp3 and .Ltmp4
	.word	.Ltmp5-.Lfunc_begin0            #     jumps to .Ltmp5
	.byte	0                               #   On action: cleanup
	.word	.Ltmp4-.Lfunc_begin0            # >> Call Site 5 <<
	.word	.Ltmp6-.Ltmp4                   #   Call between .Ltmp4 and .Ltmp6
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp6-.Lfunc_begin0            # >> Call Site 6 <<
	.word	.Ltmp7-.Ltmp6                   #   Call between .Ltmp6 and .Ltmp7
	.word	.Ltmp8-.Lfunc_begin0            #     jumps to .Ltmp8
	.byte	3                               #   On action: 2
	.word	.Ltmp7-.Lfunc_begin0            # >> Call Site 7 <<
	.word	.Ltmp9-.Ltmp7                   #   Call between .Ltmp7 and .Ltmp9
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp9-.Lfunc_begin0            # >> Call Site 8 <<
	.word	.Ltmp12-.Ltmp9                  #   Call between .Ltmp9 and .Ltmp12
	.word	.Ltmp15-.Lfunc_begin0           #     jumps to .Ltmp15
	.byte	0                               #   On action: cleanup
	.word	.Ltmp12-.Lfunc_begin0           # >> Call Site 9 <<
	.word	.Lfunc_end0-.Ltmp12             #   Call between .Ltmp12 and .Lfunc_end0
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end0:
	.byte	0                               # >> Action Record 1 <<
                                        #   Cleanup
	.byte	0                               #   No further actions
	.byte	1                               # >> Action Record 2 <<
                                        #   Catch TypeInfo 1
	.byte	125                             #   Continue to action 1
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
.Ltmp22:                                # TypeInfo 1
	.word	.L_ZTISt13runtime_error.DW.stub-.Ltmp22
.Lttbase0:
	.p2align	2, 0x0
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZL5localPKcNSt6chrono10time_pointINS1_7local_tENS1_8durationIxSt5ratioILx1ELx1EEEEEE
	.type	_ZL5localPKcNSt6chrono10time_pointINS1_7local_tENS1_8durationIxSt5ratioILx1ELx1EEEEEE,@function
_ZL5localPKcNSt6chrono10time_pointINS1_7local_tENS1_8durationIxSt5ratioILx1ELx1EEEEEE: # @_ZL5localPKcNSt6chrono10time_pointINS1_7local_tENS1_8durationIxSt5ratioILx1ELx1EEEEEE
.Lfunc_begin1:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception1
# %bb.0:
	addi	sp, sp, -288
	.cfi_def_cfa_offset 288
	sw	ra, 284(sp)                     # 4-byte Folded Spill
	sw	s0, 280(sp)                     # 4-byte Folded Spill
	sw	s1, 276(sp)                     # 4-byte Folded Spill
	sw	s2, 272(sp)                     # 4-byte Folded Spill
	sw	s3, 268(sp)                     # 4-byte Folded Spill
	sw	s4, 264(sp)                     # 4-byte Folded Spill
	sw	s5, 260(sp)                     # 4-byte Folded Spill
	sw	s6, 256(sp)                     # 4-byte Folded Spill
	sw	s7, 252(sp)                     # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	.cfi_offset s5, -28
	.cfi_offset s6, -32
	.cfi_offset s7, -36
	mv	s5, a2
	mv	s0, a1
	mv	s1, a0
	call	strlen
	mv	a1, s1
	call	_ZNSt6chrono11locate_zoneESt17basic_string_viewIcSt11char_traitsIcEE
	mv	s2, a0
	addi	a0, sp, 8
	mv	a1, s2
	mv	a2, s0
	mv	a3, s5
	call	_ZNKSt6chrono9time_zone17_M_get_local_infoENS_10time_pointINS_7local_tENS_8durationIxSt5ratioILx1ELx1EEEEEE
	lw	a0, 8(sp)
	li	a1, 2
	beq	a0, a1, .LBB1_2
# %bb.1:
	lui	a1, %hi(.L.str.30)
	addi	a4, a1, %lo(.L.str.30)
	beqz	a0, .LBB1_3
	j	.LBB1_4
.LBB1_2:
	lui	a1, %hi(.L.str.29)
	addi	a4, a1, %lo(.L.str.29)
	bnez	a0, .LBB1_4
.LBB1_3:
	lui	a0, %hi(.L.str.28)
	addi	a4, a0, %lo(.L.str.28)
.LBB1_4:
	lui	a0, %hi(.L.str.27)
	addi	a0, a0, %lo(.L.str.27)
	mv	a1, s1
	mv	a2, s0
	mv	a3, s5
	call	printf
	lw	a3, 20(sp)
	lw	a2, 16(sp)
	lw	a5, 28(sp)
	lw	a4, 24(sp)
	lw	a6, 32(sp)
	lw	a7, 40(sp)
	lw	a0, 48(sp)
	lui	a1, %hi(.L.str.24)
	addi	s1, a1, %lo(.L.str.24)
	lui	a1, %hi(.L.str.31)
	addi	a1, a1, %lo(.L.str.31)
	sw	a0, 0(sp)
	mv	a0, s1
	call	printf
	lw	a0, 8(sp)
	beqz	a0, .LBB1_6
# %bb.5:
	lw	a3, 76(sp)
	lw	a2, 72(sp)
	lw	a5, 84(sp)
	lw	a4, 80(sp)
	lw	a6, 88(sp)
	lw	a7, 96(sp)
	lw	a0, 104(sp)
	lui	a1, %hi(.L.str.32)
	addi	a1, a1, %lo(.L.str.32)
	sw	a0, 0(sp)
	mv	a0, s1
	call	printf
.LBB1_6:
.Ltmp16:
	addi	a0, sp, 128
	mv	a1, s2
	mv	a2, s0
	mv	a3, s5
	call	_ZNKSt6chrono9time_zone17_M_get_local_infoENS_10time_pointINS_7local_tENS_8durationIxSt5ratioILx1ELx1EEEEEE
.Ltmp17:
# %bb.7:
	lw	a0, 128(sp)
	li	a1, 1
	bne	a0, a1, .LBB1_9
# %bb.8:
	lw	s3, 148(sp)
	lw	s4, 144(sp)
	j	.LBB1_10
.LBB1_9:
	lw	a0, 152(sp)
	lw	a1, 156(sp)
	sltu	a2, s0, a0
	sub	a1, s5, a1
	sub	s3, a1, a2
	sub	s4, s0, a0
.LBB1_10:
	lw	a0, 224(sp)
	addi	s6, sp, 232
	beq	a0, s6, .LBB1_12
# %bb.11:
	call	_ZdlPv
.LBB1_12:
	lw	a0, 168(sp)
	addi	s7, sp, 176
	beq	a0, s7, .LBB1_14
# %bb.13:
	call	_ZdlPv
.LBB1_14:
.Ltmp19:
	addi	a0, sp, 128
	mv	a1, s2
	mv	a2, s0
	mv	a3, s5
	call	_ZNKSt6chrono9time_zone17_M_get_local_infoENS_10time_pointINS_7local_tENS_8durationIxSt5ratioILx1ELx1EEEEEE
.Ltmp20:
# %bb.15:
	lw	a0, 128(sp)
	li	a1, 2
	beq	a0, a1, .LBB1_18
# %bb.16:
	li	a1, 1
	bne	a0, a1, .LBB1_19
# %bb.17:
	lw	s1, 148(sp)
	lw	s0, 144(sp)
	lw	a0, 224(sp)
	bne	a0, s6, .LBB1_21
	j	.LBB1_22
.LBB1_18:
	lw	a0, 208(sp)
	lw	a1, 212(sp)
	j	.LBB1_20
.LBB1_19:
	lw	a0, 152(sp)
	lw	a1, 156(sp)
.LBB1_20:
	sltu	a2, s0, a0
	sub	s1, s5, a1
	sub	s1, s1, a2
	sub	s0, s0, a0
	lw	a0, 224(sp)
	beq	a0, s6, .LBB1_22
.LBB1_21:
	call	_ZdlPv
.LBB1_22:
	lw	a0, 168(sp)
	beq	a0, s7, .LBB1_24
# %bb.23:
	call	_ZdlPv
.LBB1_24:
	lui	a0, %hi(.L.str.33)
	addi	a0, a0, %lo(.L.str.33)
	mv	a2, s4
	mv	a3, s3
	mv	a4, s0
	mv	a5, s1
	call	printf
	lw	a0, 104(sp)
	addi	a1, sp, 112
	beq	a0, a1, .LBB1_26
# %bb.25:
	call	_ZdlPv
.LBB1_26:
	lw	a0, 48(sp)
	addi	a1, sp, 56
	beq	a0, a1, .LBB1_28
# %bb.27:
	call	_ZdlPv
.LBB1_28:
	lw	ra, 284(sp)                     # 4-byte Folded Reload
	lw	s0, 280(sp)                     # 4-byte Folded Reload
	lw	s1, 276(sp)                     # 4-byte Folded Reload
	lw	s2, 272(sp)                     # 4-byte Folded Reload
	lw	s3, 268(sp)                     # 4-byte Folded Reload
	lw	s4, 264(sp)                     # 4-byte Folded Reload
	lw	s5, 260(sp)                     # 4-byte Folded Reload
	lw	s6, 256(sp)                     # 4-byte Folded Reload
	lw	s7, 252(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 288
	ret
.LBB1_29:
.Ltmp21:
	j	.LBB1_31
.LBB1_30:
.Ltmp18:
.LBB1_31:
	mv	s0, a0
	addi	a0, sp, 8
	call	_ZNSt6chrono10local_infoD2Ev
	mv	a0, s0
	call	_Unwind_Resume
.Lfunc_end1:
	.size	_ZL5localPKcNSt6chrono10time_pointINS1_7local_tENS1_8durationIxSt5ratioILx1ELx1EEEEEE, .Lfunc_end1-_ZL5localPKcNSt6chrono10time_pointINS1_7local_tENS1_8durationIxSt5ratioILx1ELx1EEEEEE
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table1:
.Lexception1:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end1-.Lcst_begin1
.Lcst_begin1:
	.word	.Lfunc_begin1-.Lfunc_begin1     # >> Call Site 1 <<
	.word	.Ltmp16-.Lfunc_begin1           #   Call between .Lfunc_begin1 and .Ltmp16
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp16-.Lfunc_begin1           # >> Call Site 2 <<
	.word	.Ltmp17-.Ltmp16                 #   Call between .Ltmp16 and .Ltmp17
	.word	.Ltmp18-.Lfunc_begin1           #     jumps to .Ltmp18
	.byte	0                               #   On action: cleanup
	.word	.Ltmp19-.Lfunc_begin1           # >> Call Site 3 <<
	.word	.Ltmp20-.Ltmp19                 #   Call between .Ltmp19 and .Ltmp20
	.word	.Ltmp21-.Lfunc_begin1           #     jumps to .Ltmp21
	.byte	0                               #   On action: cleanup
	.word	.Ltmp20-.Lfunc_begin1           # >> Call Site 4 <<
	.word	.Lfunc_end1-.Ltmp20             #   Call between .Ltmp20 and .Lfunc_end1
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end1:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt6chrono10local_infoD2Ev,"axG",@progbits,_ZNSt6chrono10local_infoD2Ev,comdat
	.weak	_ZNSt6chrono10local_infoD2Ev    # -- Begin function _ZNSt6chrono10local_infoD2Ev
	.p2align	1
	.type	_ZNSt6chrono10local_infoD2Ev,@function
_ZNSt6chrono10local_infoD2Ev:           # @_ZNSt6chrono10local_infoD2Ev
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	mv	s0, a0
	lw	a0, 96(a0)
	addi	a1, s0, 104
	beq	a0, a1, .LBB2_2
# %bb.1:
	call	_ZdlPv
.LBB2_2:
	lw	a0, 40(s0)
	addi	a1, s0, 48
	beq	a0, a1, .LBB2_4
# %bb.3:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZdlPv
.LBB2_4:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end2:
	.size	_ZNSt6chrono10local_infoD2Ev, .Lfunc_end2-_ZNSt6chrono10local_infoD2Ev
	.cfi_endproc
                                        # -- End function
	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"America/New_York"
	.size	.L.str, 17

	.type	.L.str.1,@object                # @.str.1
.L.str.1:
	.asciz	"Europe/London"
	.size	.L.str.1, 14

	.type	.L.str.2,@object                # @.str.2
.L.str.2:
	.asciz	"Asia/Kolkata"
	.size	.L.str.2, 13

	.type	.L.str.3,@object                # @.str.3
.L.str.3:
	.asciz	"Australia/Lord_Howe"
	.size	.L.str.3, 20

	.type	.L.str.4,@object                # @.str.4
.L.str.4:
	.asciz	"Etc/UTC"
	.size	.L.str.4, 8

	.type	.L.str.5,@object                # @.str.5
.L.str.5:
	.asciz	"Asia/Ho_Chi_Minh"
	.size	.L.str.5, 17

	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"US/Pacific"
	.size	.L.str.6, 11

	.type	.Lconstinit,@object             # @constinit
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
.Lconstinit:
	.word	.L.str
	.word	.L.str.1
	.word	.L.str.2
	.word	.L.str.3
	.word	.L.str.4
	.word	.L.str.5
	.word	.L.str.6
	.size	.Lconstinit, 28

	.type	.L.str.7,@object                # @.str.7
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.7:
	.asciz	"Accra 1914"
	.size	.L.str.7, 11

	.type	.L.str.8,@object                # @.str.8
.L.str.8:
	.asciz	"Africa/Accra"
	.size	.L.str.8, 13

	.type	.L.str.9,@object                # @.str.9
.L.str.9:
	.asciz	"Adak 1983"
	.size	.L.str.9, 10

	.type	.L.str.10,@object               # @.str.10
.L.str.10:
	.asciz	"America/Adak"
	.size	.L.str.10, 13

	.type	.L.str.11,@object               # @.str.11
.L.str.11:
	.asciz	"Buenos Aires 1999"
	.size	.L.str.11, 18

	.type	.L.str.12,@object               # @.str.12
.L.str.12:
	.asciz	"America/Argentina/Buenos_Aires"
	.size	.L.str.12, 31

	.type	.L.str.13,@object               # @.str.13
.L.str.13:
	.asciz	"London 1850"
	.size	.L.str.13, 12

	.type	.L.str.14,@object               # @.str.14
.L.str.14:
	.asciz	"Europe/Paris"
	.size	.L.str.14, 13

	.type	.L.str.15,@object               # @.str.15
.L.str.15:
	.asciz	"Mars/Olympus"
	.size	.L.str.15, 13

	.type	.L.str.16,@object               # @.str.16
.L.str.16:
	.asciz	"%d leap seconds, the last on %lld\n"
	.size	.L.str.16, 35

	.type	.L.str.17,@object               # @.str.17
.L.str.17:
	.asciz	"%s, %s\n"
	.size	.L.str.17, 8

	.type	.L.str.18,@object               # @.str.18
.L.str.18:
	.asciz	"many zones"
	.size	.L.str.18, 11

	.type	.L.str.19,@object               # @.str.19
.L.str.19:
	.asciz	"few zones"
	.size	.L.str.19, 10

	.type	.L.str.20,@object               # @.str.20
.L.str.20:
	.asciz	"one list"
	.size	.L.str.20, 9

	.type	.L.str.21,@object               # @.str.21
.L.str.21:
	.asciz	"two lists"
	.size	.L.str.21, 10

	.type	.L.str.22,@object               # @.str.22
.L.str.22:
	.asciz	"Asia/Tokyo"
	.size	.L.str.22, 11

	.type	.L.str.23,@object               # @.str.23
.L.str.23:
	.asciz	"Tokyo %lld\n"
	.size	.L.str.23, 12

	.type	.L.str.24,@object               # @.str.24
.L.str.24:
	.asciz	"%s: %lld to %lld, %d s, saving %d min, %s\n"
	.size	.L.str.24, 43

	.type	.L.str.25,@object               # @.str.25
.L.str.25:
	.asciz	"basic_string: construction from null is not valid"
	.size	.L.str.25, 50

	.type	.L.str.26,@object               # @.str.26
.L.str.26:
	.asciz	"basic_string::_M_create"
	.size	.L.str.26, 24

	.type	.L.str.27,@object               # @.str.27
.L.str.27:
	.asciz	"%s %lld is %s\n"
	.size	.L.str.27, 15

	.type	.L.str.28,@object               # @.str.28
.L.str.28:
	.asciz	"unique"
	.size	.L.str.28, 7

	.type	.L.str.29,@object               # @.str.29
.L.str.29:
	.asciz	"ambiguous"
	.size	.L.str.29, 10

	.type	.L.str.30,@object               # @.str.30
.L.str.30:
	.asciz	"skipped"
	.size	.L.str.30, 8

	.type	.L.str.31,@object               # @.str.31
.L.str.31:
	.asciz	" first"
	.size	.L.str.31, 7

	.type	.L.str.32,@object               # @.str.32
.L.str.32:
	.asciz	" second"
	.size	.L.str.32, 8

	.type	.L.str.33,@object               # @.str.33
.L.str.33:
	.asciz	" earliest %lld, latest %lld\n"
	.size	.L.str.33, 29

	.section	".linker-options","e",@llvm_linker_options
	.data
	.p2align	2, 0x0
.L_ZTISt13runtime_error.DW.stub:
	.word	_ZTISt13runtime_error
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
	.addrsig_sym _Unwind_Resume
	.addrsig_sym _ZTISt13runtime_error
