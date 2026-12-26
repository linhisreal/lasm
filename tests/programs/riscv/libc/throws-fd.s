# exit: 3
	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"throws.cpp"
	.section	.sdata,"aw",@progbits
	.p2align	3, 0x0                          # -- Begin function _Z4deepi
.LCPI0_0:
	.quad	0x3ff8000000000000              # double 1.5
	.text
	.globl	_Z4deepi
	.p2align	1
	.type	_Z4deepi,@function
_Z4deepi:                               # @_Z4deepi
.Lfunc_begin0:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception0
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	mv	s0, a0
	lui	a0, %hi(.L.str.36)
	addi	a0, a0, %lo(.L.str.36)
	lui	a1, %hi(.L.str)
	addi	a1, a1, %lo(.L.str)
	call	printf
	lui	a0, %hi(.LCPI0_0)
	fld	fa5, %lo(.LCPI0_0)(a0)
	fcvt.d.w	fa4, s0
	fmul.d	fa5, fa4, fa5
	fsd	fa5, 0(sp)
	beqz	s0, .LBB0_3
# %bb.1:
	addi	a0, s0, -1
.Ltmp0:
	call	_Z4deepi
.Ltmp1:
# %bb.2:
	fld	fa5, 0(sp)
	fcvt.w.d	s0, fa5, rtz
	add	s0, s0, a0
	lui	a0, %hi(.L.str.37)
	addi	a0, a0, %lo(.L.str.37)
	lui	a1, %hi(.L.str)
	addi	a1, a1, %lo(.L.str)
	call	printf
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB0_3:
	li	a0, 4
	call	__cxa_allocate_exception
	li	a1, 7
	sw	a1, 0(a0)
.Ltmp3:
	lui	a1, %hi(_ZTIi)
	addi	a1, a1, %lo(_ZTIi)
	li	a2, 0
	call	__cxa_throw
.Ltmp4:
# %bb.4:
.LBB0_5:
.Ltmp2:
	j	.LBB0_7
.LBB0_6:
.Ltmp5:
.LBB0_7:
	mv	s0, a0
	lui	a0, %hi(.L.str.37)
	addi	a0, a0, %lo(.L.str.37)
	lui	a1, %hi(.L.str)
	addi	a1, a1, %lo(.L.str)
	call	printf
	mv	a0, s0
	call	_Unwind_Resume
.Lfunc_end0:
	.size	_Z4deepi, .Lfunc_end0-_Z4deepi
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table0:
.Lexception0:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end0-.Lcst_begin0
.Lcst_begin0:
	.word	.Ltmp0-.Lfunc_begin0            # >> Call Site 1 <<
	.word	.Ltmp1-.Ltmp0                   #   Call between .Ltmp0 and .Ltmp1
	.word	.Ltmp2-.Lfunc_begin0            #     jumps to .Ltmp2
	.byte	0                               #   On action: cleanup
	.word	.Ltmp1-.Lfunc_begin0            # >> Call Site 2 <<
	.word	.Ltmp3-.Ltmp1                   #   Call between .Ltmp1 and .Ltmp3
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp3-.Lfunc_begin0            # >> Call Site 3 <<
	.word	.Ltmp4-.Ltmp3                   #   Call between .Ltmp3 and .Ltmp4
	.word	.Ltmp5-.Lfunc_begin0            #     jumps to .Ltmp5
	.byte	0                               #   On action: cleanup
	.word	.Ltmp4-.Lfunc_begin0            # >> Call Site 4 <<
	.word	.Lfunc_end0-.Ltmp4              #   Call between .Ltmp4 and .Lfunc_end0
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end0:
	.p2align	2, 0x0
                                        # -- End function
	.text
	.globl	_Z2fnv                          # -- Begin function _Z2fnv
	.p2align	1
	.type	_Z2fnv,@function
_Z2fnv:                                 # @_Z2fnv
.Lfunc_begin1:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception1
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	sw	s1, 4(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	li	a0, 8
	call	__cxa_allocate_exception
	mv	s0, a0
.Ltmp6:
	lui	a0, %hi(.L.str.1)
	addi	a1, a0, %lo(.L.str.1)
	mv	a0, s0
	call	_ZNSt13runtime_errorC1EPKc
.Ltmp7:
# %bb.1:
	lui	a0, %hi(_ZTISt13runtime_error)
	addi	a1, a0, %lo(_ZTISt13runtime_error)
	lui	a0, %hi(_ZNSt13runtime_errorD1Ev)
	addi	a2, a0, %lo(_ZNSt13runtime_errorD1Ev)
	mv	a0, s0
	call	__cxa_throw
.LBB1_2:
.Ltmp8:
	mv	s1, a0
	mv	a0, s0
	call	__cxa_free_exception
	mv	a0, s1
	call	_Unwind_Resume
.Lfunc_end1:
	.size	_Z2fnv, .Lfunc_end1-_Z2fnv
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
	.word	.Ltmp6-.Lfunc_begin1            #   Call between .Lfunc_begin1 and .Ltmp6
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp6-.Lfunc_begin1            # >> Call Site 2 <<
	.word	.Ltmp7-.Ltmp6                   #   Call between .Ltmp6 and .Ltmp7
	.word	.Ltmp8-.Lfunc_begin1            #     jumps to .Ltmp8
	.byte	0                               #   On action: cleanup
	.word	.Ltmp7-.Lfunc_begin1            # >> Call Site 3 <<
	.word	.Lfunc_end1-.Ltmp7              #   Call between .Ltmp7 and .Lfunc_end1
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end1:
	.p2align	2, 0x0
                                        # -- End function
	.text
	.globl	_Z11with_floatsddi              # -- Begin function _Z11with_floatsddi
	.p2align	1
	.type	_Z11with_floatsddi,@function
_Z11with_floatsddi:                     # @_Z11with_floatsddi
.Lfunc_begin2:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception2
# %bb.0:
	addi	sp, sp, -48
	.cfi_def_cfa_offset 48
	sw	ra, 44(sp)                      # 4-byte Folded Spill
	sw	s0, 40(sp)                      # 4-byte Folded Spill
	sw	s1, 36(sp)                      # 4-byte Folded Spill
	sw	s2, 32(sp)                      # 4-byte Folded Spill
	fsd	fs0, 24(sp)                     # 8-byte Folded Spill
	fsd	fs1, 16(sp)                     # 8-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset fs0, -24
	.cfi_offset fs1, -32
	mv	s0, a0
	fmv.d	fs1, fa1
	fmv.d	fs0, fa0
	li	a0, 4
	call	__cxa_allocate_exception
	li	s1, 1
	sw	s1, 0(a0)
.Ltmp9:
	lui	a1, %hi(_ZTIi)
	addi	a1, a1, %lo(_ZTIi)
	li	a2, 0
	call	__cxa_throw
.Ltmp10:
	j	.LBB2_3
.LBB2_1:
.Ltmp11:
	bne	a1, s1, .LBB2_6
# %bb.2:
	call	__cxa_begin_catch
	lw	s2, 0(a0)
	call	__cxa_end_catch
	li	a0, 4
	call	__cxa_allocate_exception
	li	a1, 3
	sw	a1, 0(a0)
.Ltmp12:
	lui	a1, %hi(_ZTIi)
	addi	a1, a1, %lo(_ZTIi)
	li	a2, 0
	call	__cxa_throw
.Ltmp13:
.LBB2_3:
.LBB2_4:
.Ltmp14:
	li	a2, 1
	bne	a1, a2, .LBB2_6
# %bb.5:
	call	__cxa_begin_catch
	lw	s1, 0(a0)
	call	__cxa_end_catch
	li	a0, 10
	mul	a1, s1, a0
	fmul.d	fa5, fs0, fs1
	fadd.d	fa5, fa5, fs0
	fadd.d	fa5, fa5, fs0
	fadd.d	fa5, fa5, fs0
	mul	a0, s2, a0
	add	a0, a0, a1
	fadd.d	fa5, fa5, fs0
	lui	a1, 244141
	addi	a1, a1, -1529
	fsd	fa5, 8(sp)
	lw	a2, 8(sp)
	lw	a3, 12(sp)
	mul	a4, s0, a1
	mulh	a5, s0, a1
	addi	s0, a0, 2
	lui	a0, %hi(.L.str.2)
	addi	a0, a0, %lo(.L.str.2)
	call	printf
	mv	a0, s0
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	lw	s0, 40(sp)                      # 4-byte Folded Reload
	lw	s1, 36(sp)                      # 4-byte Folded Reload
	lw	s2, 32(sp)                      # 4-byte Folded Reload
	fld	fs0, 24(sp)                     # 8-byte Folded Reload
	fld	fs1, 16(sp)                     # 8-byte Folded Reload
	addi	sp, sp, 48
	ret
.LBB2_6:
	call	_Unwind_Resume
.Lfunc_end2:
	.size	_Z11with_floatsddi, .Lfunc_end2-_Z11with_floatsddi
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table2:
.Lexception2:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase0-.Lttbaseref0
.Lttbaseref0:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end2-.Lcst_begin2
.Lcst_begin2:
	.word	.Lfunc_begin2-.Lfunc_begin2     # >> Call Site 1 <<
	.word	.Ltmp9-.Lfunc_begin2            #   Call between .Lfunc_begin2 and .Ltmp9
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp9-.Lfunc_begin2            # >> Call Site 2 <<
	.word	.Ltmp10-.Ltmp9                  #   Call between .Ltmp9 and .Ltmp10
	.word	.Ltmp11-.Lfunc_begin2           #     jumps to .Ltmp11
	.byte	3                               #   On action: 2
	.word	.Ltmp10-.Lfunc_begin2           # >> Call Site 3 <<
	.word	.Ltmp12-.Ltmp10                 #   Call between .Ltmp10 and .Ltmp12
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp12-.Lfunc_begin2           # >> Call Site 4 <<
	.word	.Ltmp13-.Ltmp12                 #   Call between .Ltmp12 and .Ltmp13
	.word	.Ltmp14-.Lfunc_begin2           #     jumps to .Ltmp14
	.byte	3                               #   On action: 2
	.word	.Ltmp13-.Lfunc_begin2           # >> Call Site 5 <<
	.word	.Lfunc_end2-.Ltmp13             #   Call between .Ltmp13 and .Lfunc_end2
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end2:
	.byte	0                               # >> Action Record 1 <<
                                        #   Cleanup
	.byte	0                               #   No further actions
	.byte	1                               # >> Action Record 2 <<
                                        #   Catch TypeInfo 1
	.byte	125                             #   Continue to action 1
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
.Ltmp171:                               # TypeInfo 1
	.word	.L_ZTIi.DW.stub-.Ltmp171
.Lttbase0:
	.p2align	2, 0x0
                                        # -- End function
	.text
	.globl	_Z5climbi                       # -- Begin function _Z5climbi
	.p2align	1
	.type	_Z5climbi,@function
_Z5climbi:                              # @_Z5climbi
.Lfunc_begin3:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception3
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	mv	s0, a0
	lui	a0, %hi(.L.str.36)
	addi	a0, a0, %lo(.L.str.36)
	lui	a1, %hi(.L.str.3)
	addi	a1, a1, %lo(.L.str.3)
	call	printf
	li	a0, 5
	beq	s0, a0, .LBB3_4
# %bb.1:
	li	a0, 3
	beq	s0, a0, .LBB3_5
# %bb.2:
	addi	a0, s0, 1
.Ltmp20:
	call	_Z5climbi
.Ltmp21:
# %bb.3:
	lui	a0, %hi(.L.str.37)
	addi	a0, a0, %lo(.L.str.37)
	lui	a1, %hi(.L.str.3)
	addi	a1, a1, %lo(.L.str.3)
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	printf
.LBB3_4:
	li	a0, 4
	call	__cxa_allocate_exception
	li	a1, 42
	sw	a1, 0(a0)
.Ltmp15:
	lui	a1, %hi(_ZTIi)
	addi	a1, a1, %lo(_ZTIi)
	li	a2, 0
	call	__cxa_throw
.Ltmp16:
	j	.LBB3_6
.LBB3_5:
	li	a0, 8
	call	__cxa_allocate_exception
	li	a1, 9
	sw	a1, 4(a0)
	lui	a1, %hi(_ZTV5Worse+8)
	addi	a1, a1, %lo(_ZTV5Worse+8)
	sw	a1, 0(a0)
.Ltmp17:
	lui	a1, %hi(_ZTI5Worse)
	addi	a1, a1, %lo(_ZTI5Worse)
	lui	a2, %hi(_ZN5FaultD2Ev)
	addi	a2, a2, %lo(_ZN5FaultD2Ev)
	call	__cxa_throw
.Ltmp18:
.LBB3_6:
.LBB3_7:
.Ltmp19:
	j	.LBB3_9
.LBB3_8:
.Ltmp22:
.LBB3_9:
	mv	s0, a0
	lui	a0, %hi(.L.str.37)
	addi	a0, a0, %lo(.L.str.37)
	lui	a1, %hi(.L.str.3)
	addi	a1, a1, %lo(.L.str.3)
	call	printf
	mv	a0, s0
	call	_Unwind_Resume
.Lfunc_end3:
	.size	_Z5climbi, .Lfunc_end3-_Z5climbi
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table3:
.Lexception3:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end3-.Lcst_begin3
.Lcst_begin3:
	.word	.Ltmp20-.Lfunc_begin3           # >> Call Site 1 <<
	.word	.Ltmp21-.Ltmp20                 #   Call between .Ltmp20 and .Ltmp21
	.word	.Ltmp22-.Lfunc_begin3           #     jumps to .Ltmp22
	.byte	0                               #   On action: cleanup
	.word	.Ltmp21-.Lfunc_begin3           # >> Call Site 2 <<
	.word	.Ltmp15-.Ltmp21                 #   Call between .Ltmp21 and .Ltmp15
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp15-.Lfunc_begin3           # >> Call Site 3 <<
	.word	.Ltmp16-.Ltmp15                 #   Call between .Ltmp15 and .Ltmp16
	.word	.Ltmp22-.Lfunc_begin3           #     jumps to .Ltmp22
	.byte	0                               #   On action: cleanup
	.word	.Ltmp16-.Lfunc_begin3           # >> Call Site 4 <<
	.word	.Ltmp17-.Ltmp16                 #   Call between .Ltmp16 and .Ltmp17
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp17-.Lfunc_begin3           # >> Call Site 5 <<
	.word	.Ltmp18-.Ltmp17                 #   Call between .Ltmp17 and .Ltmp18
	.word	.Ltmp19-.Lfunc_begin3           #     jumps to .Ltmp19
	.byte	0                               #   On action: cleanup
	.word	.Ltmp18-.Lfunc_begin3           # >> Call Site 6 <<
	.word	.Lfunc_end3-.Ltmp18             #   Call between .Ltmp18 and .Lfunc_end3
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end3:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZN5FaultD2Ev,"axG",@progbits,_ZN5FaultD2Ev,comdat
	.weak	_ZN5FaultD2Ev                   # -- Begin function _ZN5FaultD2Ev
	.p2align	1
	.type	_ZN5FaultD2Ev,@function
_ZN5FaultD2Ev:                          # @_ZN5FaultD2Ev
# %bb.0:
	ret
.Lfunc_end4:
	.size	_ZN5FaultD2Ev, .Lfunc_end4-_ZN5FaultD2Ev
                                        # -- End function
	.section	.sdata,"aw",@progbits
	.p2align	3, 0x0                          # -- Begin function main
.LCPI5_0:
	.quad	0x3ff8000000000000              # double 1.5
.LCPI5_1:
	.quad	0x4004000000000000              # double 2.5
	.text
	.globl	main
	.p2align	1
	.type	main,@function
main:                                   # @main
.Lfunc_begin4:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception4
# %bb.0:
	addi	sp, sp, -112
	.cfi_def_cfa_offset 112
	sw	ra, 108(sp)                     # 4-byte Folded Spill
	sw	s0, 104(sp)                     # 4-byte Folded Spill
	sw	s1, 100(sp)                     # 4-byte Folded Spill
	sw	s2, 96(sp)                      # 4-byte Folded Spill
	sw	s3, 92(sp)                      # 4-byte Folded Spill
	sw	s4, 88(sp)                      # 4-byte Folded Spill
	sw	s5, 84(sp)                      # 4-byte Folded Spill
	sw	s6, 80(sp)                      # 4-byte Folded Spill
	sw	s7, 76(sp)                      # 4-byte Folded Spill
	sw	s8, 72(sp)                      # 4-byte Folded Spill
	sw	s9, 68(sp)                      # 4-byte Folded Spill
	sw	s10, 64(sp)                     # 4-byte Folded Spill
	sw	s11, 60(sp)                     # 4-byte Folded Spill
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
.Ltmp23:
	li	a0, 1
	li	s1, 1
	call	_Z5climbi
.Ltmp24:
	j	.LBB5_3
.LBB5_1:
.Ltmp25:
	mv	s0, a0
	beq	a1, s1, .LBB5_2
	j	.LBB5_453
.LBB5_2:
	mv	a0, s0
	call	__cxa_begin_catch
	lw	a1, 4(a0)
	lui	a0, %hi(.L.str.4)
	addi	a0, a0, %lo(.L.str.4)
	call	printf
	call	__cxa_end_catch
.LBB5_3:
	lui	a0, %hi(.L.str.40)
	addi	s0, a0, %lo(.L.str.40)
	lui	a0, %hi(.L.str.5)
	addi	a1, a0, %lo(.L.str.5)
	mv	a0, s0
	call	printf
.Ltmp26:
	li	a0, 4
	call	_Z5climbi
.Ltmp27:
	j	.LBB5_20
.LBB5_4:
.Ltmp28:
	li	a2, 9
	bne	a1, a2, .LBB5_6
# %bb.5:
	call	__cxa_begin_catch
	lw	a1, 4(a0)
	lui	a0, %hi(.L.str.48)
	addi	a0, a0, %lo(.L.str.48)
	call	printf
	j	.LBB5_19
.LBB5_6:
	li	a2, 8
	bne	a1, a2, .LBB5_8
# %bb.7:
	call	__cxa_begin_catch
	lw	a1, 4(a0)
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	call	printf
	j	.LBB5_19
.LBB5_8:
	li	a2, 7
	bne	a1, a2, .LBB5_10
# %bb.9:
	call	__cxa_begin_catch
	snez	a1, a0
	lui	a0, %hi(.L.str.46)
	addi	a0, a0, %lo(.L.str.46)
	call	printf
	j	.LBB5_19
.LBB5_10:
	li	a2, 6
	bne	a1, a2, .LBB5_12
# %bb.11:
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB5_19
.LBB5_12:
	li	a2, 5
	bne	a1, a2, .LBB5_14
# %bb.13:
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lui	a0, %hi(.L.str.44)
	addi	a0, a0, %lo(.L.str.44)
	call	printf
	j	.LBB5_19
.LBB5_14:
	li	a2, 4
	bne	a1, a2, .LBB5_16
# %bb.15:
	call	__cxa_begin_catch
	fld	fa5, 0(a0)
	fsd	fa5, 8(sp)
	lw	a2, 8(sp)
	lw	a3, 12(sp)
	lui	a0, %hi(.L.str.43)
	addi	a0, a0, %lo(.L.str.43)
	call	printf
	j	.LBB5_19
.LBB5_16:
	mv	s1, a1
	call	__cxa_begin_catch
	li	a1, 3
	bne	s1, a1, .LBB5_18
# %bb.17:
	lw	a1, 0(a0)
	lw	a1, 8(a1)
	jalr	a1
	mv	a1, a0
	lui	a0, %hi(.L.str.42)
	addi	a0, a0, %lo(.L.str.42)
	call	printf
	j	.LBB5_19
.LBB5_18:
	lui	a0, %hi(.L.str.41)
	addi	a0, a0, %lo(.L.str.41)
	call	printf
.LBB5_19:
	call	__cxa_end_catch
.LBB5_20:
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.6)
	addi	a1, a0, %lo(.L.str.6)
	mv	a0, s0
	call	printf
	lui	a0, %hi(.L.str.36)
	addi	a0, a0, %lo(.L.str.36)
	lui	a1, %hi(.L.str.50)
	addi	s1, a1, %lo(.L.str.50)
	mv	a1, s1
	call	printf
	li	a0, 20
	call	__cxa_allocate_exception
	li	a1, 1
	sw	a1, 4(a0)
	li	a1, 2
	sw	a1, 12(a0)
	lui	a1, %hi(_ZTV1C)
	addi	a1, a1, %lo(_ZTV1C)
	addi	a2, a1, 8
	sw	a2, 0(a0)
	addi	a1, a1, 24
	sw	a1, 8(a0)
	li	a1, 3
	sw	a1, 16(a0)
.Ltmp29:
	lui	a1, %hi(_ZTI1C)
	addi	a1, a1, %lo(_ZTI1C)
	lui	a2, %hi(_ZN1CD2Ev)
	addi	a2, a2, %lo(_ZN1CD2Ev)
	call	__cxa_throw
.Ltmp30:
# %bb.21:
.LBB5_22:
.Ltmp31:
	mv	s0, a1
	mv	s2, a0
	lui	a0, %hi(.L.str.37)
	addi	a0, a0, %lo(.L.str.37)
	mv	a1, s1
	call	printf
	li	s11, 9
	bne	s0, s11, .LBB5_24
# %bb.23:
	mv	a0, s2
	call	__cxa_begin_catch
	lw	a1, 4(a0)
	lui	a0, %hi(.L.str.48)
	addi	a0, a0, %lo(.L.str.48)
	call	printf
	j	.LBB5_37
.LBB5_24:
	li	a0, 8
	bne	s0, a0, .LBB5_26
# %bb.25:
	mv	a0, s2
	call	__cxa_begin_catch
	lw	a1, 4(a0)
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	call	printf
	j	.LBB5_37
.LBB5_26:
	li	a0, 7
	bne	s0, a0, .LBB5_28
# %bb.27:
	mv	a0, s2
	call	__cxa_begin_catch
	snez	a1, a0
	lui	a0, %hi(.L.str.46)
	addi	a0, a0, %lo(.L.str.46)
	call	printf
	j	.LBB5_37
.LBB5_28:
	li	a0, 6
	bne	s0, a0, .LBB5_30
# %bb.29:
	mv	a0, s2
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB5_37
.LBB5_30:
	li	a0, 5
	bne	s0, a0, .LBB5_32
# %bb.31:
	mv	a0, s2
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lui	a0, %hi(.L.str.44)
	addi	a0, a0, %lo(.L.str.44)
	call	printf
	j	.LBB5_37
.LBB5_32:
	li	a0, 4
	bne	s0, a0, .LBB5_34
# %bb.33:
	mv	a0, s2
	call	__cxa_begin_catch
	fld	fa5, 0(a0)
	fsd	fa5, 8(sp)
	lw	a2, 8(sp)
	lw	a3, 12(sp)
	lui	a0, %hi(.L.str.43)
	addi	a0, a0, %lo(.L.str.43)
	call	printf
	j	.LBB5_37
.LBB5_34:
	mv	a0, s2
	call	__cxa_begin_catch
	li	a1, 3
	bne	s0, a1, .LBB5_36
# %bb.35:
	lw	a1, 0(a0)
	lw	a1, 8(a1)
	jalr	a1
	mv	a1, a0
	lui	a0, %hi(.L.str.42)
	addi	a0, a0, %lo(.L.str.42)
	call	printf
	j	.LBB5_37
.LBB5_36:
	lui	a0, %hi(.L.str.41)
	addi	a0, a0, %lo(.L.str.41)
	call	printf
.LBB5_37:
	call	__cxa_end_catch
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.40)
	addi	a0, a0, %lo(.L.str.40)
	lui	a1, %hi(.L.str.7)
	addi	a1, a1, %lo(.L.str.7)
	call	printf
	lui	a0, %hi(.L.str.36)
	addi	a0, a0, %lo(.L.str.36)
	lui	a1, %hi(.L.str.50)
	addi	s1, a1, %lo(.L.str.50)
	mv	a1, s1
	call	printf
	li	a0, 24
	call	__cxa_allocate_exception
	li	a1, 1
	sw	a1, 20(a0)
	li	a1, 4
	sw	a1, 4(a0)
	li	a1, 5
	sw	a1, 12(a0)
	lui	a1, %hi(_ZTV1D)
	addi	a1, a1, %lo(_ZTV1D)
	addi	a2, a1, 12
	sw	a2, 0(a0)
	addi	a2, a1, 52
	sw	a2, 16(a0)
	addi	a1, a1, 32
	sw	a1, 8(a0)
.Ltmp32:
	lui	a1, %hi(_ZTI1D)
	addi	a1, a1, %lo(_ZTI1D)
	lui	a2, %hi(_ZN1DD1Ev)
	addi	a2, a2, %lo(_ZN1DD1Ev)
	call	__cxa_throw
.Ltmp33:
# %bb.38:
.LBB5_39:
.Ltmp34:
	mv	s0, a1
	mv	s2, a0
	lui	a0, %hi(.L.str.37)
	addi	a0, a0, %lo(.L.str.37)
	mv	a1, s1
	call	printf
	bne	s0, s11, .LBB5_41
# %bb.40:
	mv	a0, s2
	call	__cxa_begin_catch
	lw	a1, 4(a0)
	lui	a0, %hi(.L.str.48)
	addi	a0, a0, %lo(.L.str.48)
	call	printf
	j	.LBB5_54
.LBB5_41:
	li	a0, 8
	bne	s0, a0, .LBB5_43
# %bb.42:
	mv	a0, s2
	call	__cxa_begin_catch
	lw	a1, 4(a0)
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	call	printf
	j	.LBB5_54
.LBB5_43:
	li	a0, 7
	bne	s0, a0, .LBB5_45
# %bb.44:
	mv	a0, s2
	call	__cxa_begin_catch
	snez	a1, a0
	lui	a0, %hi(.L.str.46)
	addi	a0, a0, %lo(.L.str.46)
	call	printf
	j	.LBB5_54
.LBB5_45:
	li	a0, 6
	bne	s0, a0, .LBB5_47
# %bb.46:
	mv	a0, s2
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB5_54
.LBB5_47:
	li	a0, 5
	bne	s0, a0, .LBB5_49
# %bb.48:
	mv	a0, s2
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lui	a0, %hi(.L.str.44)
	addi	a0, a0, %lo(.L.str.44)
	call	printf
	j	.LBB5_54
.LBB5_49:
	li	a0, 4
	bne	s0, a0, .LBB5_51
# %bb.50:
	mv	a0, s2
	call	__cxa_begin_catch
	fld	fa5, 0(a0)
	fsd	fa5, 8(sp)
	lw	a2, 8(sp)
	lw	a3, 12(sp)
	lui	a0, %hi(.L.str.43)
	addi	a0, a0, %lo(.L.str.43)
	call	printf
	j	.LBB5_54
.LBB5_51:
	mv	a0, s2
	call	__cxa_begin_catch
	li	a1, 3
	bne	s0, a1, .LBB5_53
# %bb.52:
	lw	a1, 0(a0)
	lw	a1, 8(a1)
	jalr	a1
	mv	a1, a0
	lui	a0, %hi(.L.str.42)
	addi	a0, a0, %lo(.L.str.42)
	call	printf
	j	.LBB5_54
.LBB5_53:
	lui	a0, %hi(.L.str.41)
	addi	a0, a0, %lo(.L.str.41)
	call	printf
.LBB5_54:
	call	__cxa_end_catch
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.40)
	addi	a0, a0, %lo(.L.str.40)
	lui	a1, %hi(.L.str.8)
	addi	a1, a1, %lo(.L.str.8)
	call	printf
	lui	a0, %hi(.L.str.36)
	addi	a0, a0, %lo(.L.str.36)
	lui	a1, %hi(.L.str.50)
	addi	s0, a1, %lo(.L.str.50)
	mv	a1, s0
	call	printf
	li	a0, 8
	call	__cxa_allocate_exception
	li	a1, 1
	sw	a1, 4(a0)
	lui	a1, %hi(_ZTV1P+8)
	addi	a1, a1, %lo(_ZTV1P+8)
	sw	a1, 0(a0)
.Ltmp35:
	lui	a1, %hi(_ZTI1P)
	addi	a1, a1, %lo(_ZTI1P)
	lui	a2, %hi(_ZN1AD2Ev)
	addi	a2, a2, %lo(_ZN1AD2Ev)
	call	__cxa_throw
.Ltmp36:
# %bb.55:
.LBB5_56:
.Ltmp37:
	mv	s1, a1
	mv	s2, a0
	lui	a0, %hi(.L.str.37)
	addi	a0, a0, %lo(.L.str.37)
	mv	a1, s0
	call	printf
	bne	s1, s11, .LBB5_58
# %bb.57:
	mv	a0, s2
	call	__cxa_begin_catch
	lw	a1, 4(a0)
	lui	a0, %hi(.L.str.48)
	addi	a0, a0, %lo(.L.str.48)
	call	printf
	j	.LBB5_71
.LBB5_58:
	li	a0, 8
	bne	s1, a0, .LBB5_60
# %bb.59:
	mv	a0, s2
	call	__cxa_begin_catch
	lw	a1, 4(a0)
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	call	printf
	j	.LBB5_71
.LBB5_60:
	li	a0, 7
	bne	s1, a0, .LBB5_62
# %bb.61:
	mv	a0, s2
	call	__cxa_begin_catch
	snez	a1, a0
	lui	a0, %hi(.L.str.46)
	addi	a0, a0, %lo(.L.str.46)
	call	printf
	j	.LBB5_71
.LBB5_62:
	li	a0, 6
	bne	s1, a0, .LBB5_64
# %bb.63:
	mv	a0, s2
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB5_71
.LBB5_64:
	li	a0, 5
	bne	s1, a0, .LBB5_66
# %bb.65:
	mv	a0, s2
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lui	a0, %hi(.L.str.44)
	addi	a0, a0, %lo(.L.str.44)
	call	printf
	j	.LBB5_71
.LBB5_66:
	li	a0, 4
	bne	s1, a0, .LBB5_68
# %bb.67:
	mv	a0, s2
	call	__cxa_begin_catch
	fld	fa5, 0(a0)
	fsd	fa5, 8(sp)
	lw	a2, 8(sp)
	lw	a3, 12(sp)
	lui	a0, %hi(.L.str.43)
	addi	a0, a0, %lo(.L.str.43)
	call	printf
	j	.LBB5_71
.LBB5_68:
	mv	a0, s2
	call	__cxa_begin_catch
	li	a1, 3
	bne	s1, a1, .LBB5_70
# %bb.69:
	lw	a1, 0(a0)
	lw	a1, 8(a1)
	jalr	a1
	mv	a1, a0
	lui	a0, %hi(.L.str.42)
	addi	a0, a0, %lo(.L.str.42)
	call	printf
	j	.LBB5_71
.LBB5_70:
	lui	a0, %hi(.L.str.41)
	addi	a0, a0, %lo(.L.str.41)
	call	printf
.LBB5_71:
	call	__cxa_end_catch
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.40)
	addi	a0, a0, %lo(.L.str.40)
	lui	a1, %hi(.L.str.9)
	addi	a1, a1, %lo(.L.str.9)
	call	printf
	lui	a0, %hi(.L.str.36)
	addi	a0, a0, %lo(.L.str.36)
	lui	a1, %hi(.L.str.50)
	addi	s0, a1, %lo(.L.str.50)
	mv	a1, s0
	call	printf
	li	a0, 16
	call	__cxa_allocate_exception
	li	a1, 1
	sw	a1, 4(a0)
	sw	a1, 12(a0)
	lui	a1, %hi(_ZTV3Amb)
	addi	a1, a1, %lo(_ZTV3Amb)
	addi	a2, a1, 8
	sw	a2, 0(a0)
	addi	a1, a1, 24
	sw	a1, 8(a0)
.Ltmp38:
	lui	a1, %hi(_ZTI3Amb)
	addi	a1, a1, %lo(_ZTI3Amb)
	lui	a2, %hi(_ZN3AmbD2Ev)
	addi	a2, a2, %lo(_ZN3AmbD2Ev)
	call	__cxa_throw
.Ltmp39:
# %bb.72:
.LBB5_73:
.Ltmp40:
	mv	s1, a1
	mv	s2, a0
	lui	a0, %hi(.L.str.37)
	addi	a0, a0, %lo(.L.str.37)
	mv	a1, s0
	call	printf
	bne	s1, s11, .LBB5_75
# %bb.74:
	mv	a0, s2
	call	__cxa_begin_catch
	lw	a1, 4(a0)
	lui	a0, %hi(.L.str.48)
	addi	a0, a0, %lo(.L.str.48)
	call	printf
	j	.LBB5_88
.LBB5_75:
	li	a0, 8
	bne	s1, a0, .LBB5_77
# %bb.76:
	mv	a0, s2
	call	__cxa_begin_catch
	lw	a1, 4(a0)
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	call	printf
	j	.LBB5_88
.LBB5_77:
	li	a0, 7
	bne	s1, a0, .LBB5_79
# %bb.78:
	mv	a0, s2
	call	__cxa_begin_catch
	snez	a1, a0
	lui	a0, %hi(.L.str.46)
	addi	a0, a0, %lo(.L.str.46)
	call	printf
	j	.LBB5_88
.LBB5_79:
	li	a0, 6
	bne	s1, a0, .LBB5_81
# %bb.80:
	mv	a0, s2
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB5_88
.LBB5_81:
	li	a0, 5
	bne	s1, a0, .LBB5_83
# %bb.82:
	mv	a0, s2
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lui	a0, %hi(.L.str.44)
	addi	a0, a0, %lo(.L.str.44)
	call	printf
	j	.LBB5_88
.LBB5_83:
	li	a0, 4
	bne	s1, a0, .LBB5_85
# %bb.84:
	mv	a0, s2
	call	__cxa_begin_catch
	fld	fa5, 0(a0)
	fsd	fa5, 8(sp)
	lw	a2, 8(sp)
	lw	a3, 12(sp)
	lui	a0, %hi(.L.str.43)
	addi	a0, a0, %lo(.L.str.43)
	call	printf
	j	.LBB5_88
.LBB5_85:
	mv	a0, s2
	call	__cxa_begin_catch
	li	a1, 3
	bne	s1, a1, .LBB5_87
# %bb.86:
	lw	a1, 0(a0)
	lw	a1, 8(a1)
	jalr	a1
	mv	a1, a0
	lui	a0, %hi(.L.str.42)
	addi	a0, a0, %lo(.L.str.42)
	call	printf
	j	.LBB5_88
.LBB5_87:
	lui	a0, %hi(.L.str.41)
	addi	a0, a0, %lo(.L.str.41)
	call	printf
.LBB5_88:
	call	__cxa_end_catch
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.40)
	addi	a0, a0, %lo(.L.str.40)
	lui	a1, %hi(.L.str.10)
	addi	a1, a1, %lo(.L.str.10)
	call	printf
	lui	a0, %hi(.L.str.36)
	addi	a0, a0, %lo(.L.str.36)
	lui	a1, %hi(.L.str.50)
	addi	s0, a1, %lo(.L.str.50)
	mv	a1, s0
	call	printf
	li	a0, 4
	call	__cxa_allocate_exception
	sw	zero, 0(a0)
.Ltmp41:
	lui	a1, %hi(_ZTIP1C)
	addi	a1, a1, %lo(_ZTIP1C)
	li	a2, 0
	call	__cxa_throw
.Ltmp42:
# %bb.89:
.LBB5_90:
.Ltmp43:
	mv	s1, a1
	mv	s2, a0
	lui	a0, %hi(.L.str.37)
	addi	a0, a0, %lo(.L.str.37)
	mv	a1, s0
	call	printf
	bne	s1, s11, .LBB5_92
# %bb.91:
	mv	a0, s2
	call	__cxa_begin_catch
	lw	a1, 4(a0)
	lui	a0, %hi(.L.str.48)
	addi	a0, a0, %lo(.L.str.48)
	call	printf
	j	.LBB5_105
.LBB5_92:
	li	a0, 8
	bne	s1, a0, .LBB5_94
# %bb.93:
	mv	a0, s2
	call	__cxa_begin_catch
	lw	a1, 4(a0)
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	call	printf
	j	.LBB5_105
.LBB5_94:
	li	a0, 7
	bne	s1, a0, .LBB5_96
# %bb.95:
	mv	a0, s2
	call	__cxa_begin_catch
	snez	a1, a0
	lui	a0, %hi(.L.str.46)
	addi	a0, a0, %lo(.L.str.46)
	call	printf
	j	.LBB5_105
.LBB5_96:
	li	a0, 6
	bne	s1, a0, .LBB5_98
# %bb.97:
	mv	a0, s2
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB5_105
.LBB5_98:
	li	a0, 5
	bne	s1, a0, .LBB5_100
# %bb.99:
	mv	a0, s2
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lui	a0, %hi(.L.str.44)
	addi	a0, a0, %lo(.L.str.44)
	call	printf
	j	.LBB5_105
.LBB5_100:
	li	a0, 4
	bne	s1, a0, .LBB5_102
# %bb.101:
	mv	a0, s2
	call	__cxa_begin_catch
	fld	fa5, 0(a0)
	fsd	fa5, 8(sp)
	lw	a2, 8(sp)
	lw	a3, 12(sp)
	lui	a0, %hi(.L.str.43)
	addi	a0, a0, %lo(.L.str.43)
	call	printf
	j	.LBB5_105
.LBB5_102:
	mv	a0, s2
	call	__cxa_begin_catch
	li	a1, 3
	bne	s1, a1, .LBB5_104
# %bb.103:
	lw	a1, 0(a0)
	lw	a1, 8(a1)
	jalr	a1
	mv	a1, a0
	lui	a0, %hi(.L.str.42)
	addi	a0, a0, %lo(.L.str.42)
	call	printf
	j	.LBB5_105
.LBB5_104:
	lui	a0, %hi(.L.str.41)
	addi	a0, a0, %lo(.L.str.41)
	call	printf
.LBB5_105:
	call	__cxa_end_catch
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.40)
	addi	a0, a0, %lo(.L.str.40)
	lui	a1, %hi(.L.str.11)
	addi	a1, a1, %lo(.L.str.11)
	call	printf
	lui	a0, %hi(.L.str.36)
	addi	a0, a0, %lo(.L.str.36)
	lui	a1, %hi(.L.str.50)
	addi	s0, a1, %lo(.L.str.50)
	mv	a1, s0
	call	printf
	li	a0, 4
	call	__cxa_allocate_exception
	lui	a1, %hi(.L.str.51)
	addi	a1, a1, %lo(.L.str.51)
	sw	a1, 0(a0)
.Ltmp44:
	lui	a1, %hi(_ZTIPKc)
	addi	a1, a1, %lo(_ZTIPKc)
	li	a2, 0
	call	__cxa_throw
.Ltmp45:
# %bb.106:
.LBB5_107:
.Ltmp46:
	mv	s1, a1
	mv	s2, a0
	lui	a0, %hi(.L.str.37)
	addi	a0, a0, %lo(.L.str.37)
	mv	a1, s0
	call	printf
	bne	s1, s11, .LBB5_109
# %bb.108:
	mv	a0, s2
	call	__cxa_begin_catch
	lw	a1, 4(a0)
	lui	a0, %hi(.L.str.48)
	addi	a0, a0, %lo(.L.str.48)
	call	printf
	j	.LBB5_122
.LBB5_109:
	li	a0, 8
	bne	s1, a0, .LBB5_111
# %bb.110:
	mv	a0, s2
	call	__cxa_begin_catch
	lw	a1, 4(a0)
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	call	printf
	j	.LBB5_122
.LBB5_111:
	li	a0, 7
	bne	s1, a0, .LBB5_113
# %bb.112:
	mv	a0, s2
	call	__cxa_begin_catch
	snez	a1, a0
	lui	a0, %hi(.L.str.46)
	addi	a0, a0, %lo(.L.str.46)
	call	printf
	j	.LBB5_122
.LBB5_113:
	li	a0, 6
	bne	s1, a0, .LBB5_115
# %bb.114:
	mv	a0, s2
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB5_122
.LBB5_115:
	li	a0, 5
	bne	s1, a0, .LBB5_117
# %bb.116:
	mv	a0, s2
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lui	a0, %hi(.L.str.44)
	addi	a0, a0, %lo(.L.str.44)
	call	printf
	j	.LBB5_122
.LBB5_117:
	li	a0, 4
	bne	s1, a0, .LBB5_119
# %bb.118:
	mv	a0, s2
	call	__cxa_begin_catch
	fld	fa5, 0(a0)
	fsd	fa5, 8(sp)
	lw	a2, 8(sp)
	lw	a3, 12(sp)
	lui	a0, %hi(.L.str.43)
	addi	a0, a0, %lo(.L.str.43)
	call	printf
	j	.LBB5_122
.LBB5_119:
	mv	a0, s2
	call	__cxa_begin_catch
	li	a1, 3
	bne	s1, a1, .LBB5_121
# %bb.120:
	lw	a1, 0(a0)
	lw	a1, 8(a1)
	jalr	a1
	mv	a1, a0
	lui	a0, %hi(.L.str.42)
	addi	a0, a0, %lo(.L.str.42)
	call	printf
	j	.LBB5_122
.LBB5_121:
	lui	a0, %hi(.L.str.41)
	addi	a0, a0, %lo(.L.str.41)
	call	printf
.LBB5_122:
	call	__cxa_end_catch
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.40)
	addi	a0, a0, %lo(.L.str.40)
	lui	a1, %hi(.L.str.12)
	addi	a1, a1, %lo(.L.str.12)
	call	printf
	lui	a0, %hi(.L.str.36)
	addi	a0, a0, %lo(.L.str.36)
	lui	a1, %hi(.L.str.50)
	addi	s0, a1, %lo(.L.str.50)
	mv	a1, s0
	call	printf
	li	a0, 4
	call	__cxa_allocate_exception
	sw	zero, 0(a0)
.Ltmp47:
	lui	a1, %hi(_ZTIDn)
	addi	a1, a1, %lo(_ZTIDn)
	li	a2, 0
	call	__cxa_throw
.Ltmp48:
# %bb.123:
.LBB5_124:
.Ltmp49:
	mv	s1, a1
	mv	s2, a0
	lui	a0, %hi(.L.str.37)
	addi	a0, a0, %lo(.L.str.37)
	mv	a1, s0
	call	printf
	bne	s1, s11, .LBB5_126
# %bb.125:
	mv	a0, s2
	call	__cxa_begin_catch
	lw	a1, 4(a0)
	lui	a0, %hi(.L.str.48)
	addi	a0, a0, %lo(.L.str.48)
	call	printf
	j	.LBB5_139
.LBB5_126:
	li	a0, 8
	bne	s1, a0, .LBB5_128
# %bb.127:
	mv	a0, s2
	call	__cxa_begin_catch
	lw	a1, 4(a0)
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	call	printf
	j	.LBB5_139
.LBB5_128:
	li	a0, 7
	bne	s1, a0, .LBB5_130
# %bb.129:
	mv	a0, s2
	call	__cxa_begin_catch
	snez	a1, a0
	lui	a0, %hi(.L.str.46)
	addi	a0, a0, %lo(.L.str.46)
	call	printf
	j	.LBB5_139
.LBB5_130:
	li	a0, 6
	bne	s1, a0, .LBB5_132
# %bb.131:
	mv	a0, s2
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB5_139
.LBB5_132:
	li	a0, 5
	bne	s1, a0, .LBB5_134
# %bb.133:
	mv	a0, s2
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lui	a0, %hi(.L.str.44)
	addi	a0, a0, %lo(.L.str.44)
	call	printf
	j	.LBB5_139
.LBB5_134:
	li	a0, 4
	bne	s1, a0, .LBB5_136
# %bb.135:
	mv	a0, s2
	call	__cxa_begin_catch
	fld	fa5, 0(a0)
	fsd	fa5, 8(sp)
	lw	a2, 8(sp)
	lw	a3, 12(sp)
	lui	a0, %hi(.L.str.43)
	addi	a0, a0, %lo(.L.str.43)
	call	printf
	j	.LBB5_139
.LBB5_136:
	mv	a0, s2
	call	__cxa_begin_catch
	li	a1, 3
	bne	s1, a1, .LBB5_138
# %bb.137:
	lw	a1, 0(a0)
	lw	a1, 8(a1)
	jalr	a1
	mv	a1, a0
	lui	a0, %hi(.L.str.42)
	addi	a0, a0, %lo(.L.str.42)
	call	printf
	j	.LBB5_139
.LBB5_138:
	lui	a0, %hi(.L.str.41)
	addi	a0, a0, %lo(.L.str.41)
	call	printf
.LBB5_139:
	call	__cxa_end_catch
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.40)
	addi	a0, a0, %lo(.L.str.40)
	lui	a1, %hi(.L.str.13)
	addi	a1, a1, %lo(.L.str.13)
	call	printf
	lui	a0, %hi(.L.str.36)
	addi	a0, a0, %lo(.L.str.36)
	lui	a1, %hi(.L.str.50)
	addi	s0, a1, %lo(.L.str.50)
	mv	a1, s0
	call	printf
	li	a0, 4
	call	__cxa_allocate_exception
	li	a1, 5
	sw	a1, 0(a0)
.Ltmp50:
	lui	a1, %hi(_ZTIl)
	addi	a1, a1, %lo(_ZTIl)
	li	a2, 0
	call	__cxa_throw
.Ltmp51:
# %bb.140:
.LBB5_141:
.Ltmp52:
	mv	s1, a1
	mv	s2, a0
	lui	a0, %hi(.L.str.37)
	addi	a0, a0, %lo(.L.str.37)
	mv	a1, s0
	call	printf
	bne	s1, s11, .LBB5_143
# %bb.142:
	mv	a0, s2
	call	__cxa_begin_catch
	lw	a1, 4(a0)
	lui	a0, %hi(.L.str.48)
	addi	a0, a0, %lo(.L.str.48)
	call	printf
	j	.LBB5_156
.LBB5_143:
	li	a0, 8
	bne	s1, a0, .LBB5_145
# %bb.144:
	mv	a0, s2
	call	__cxa_begin_catch
	lw	a1, 4(a0)
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	call	printf
	j	.LBB5_156
.LBB5_145:
	li	a0, 7
	bne	s1, a0, .LBB5_147
# %bb.146:
	mv	a0, s2
	call	__cxa_begin_catch
	snez	a1, a0
	lui	a0, %hi(.L.str.46)
	addi	a0, a0, %lo(.L.str.46)
	call	printf
	j	.LBB5_156
.LBB5_147:
	li	a0, 6
	bne	s1, a0, .LBB5_149
# %bb.148:
	mv	a0, s2
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB5_156
.LBB5_149:
	li	a0, 5
	bne	s1, a0, .LBB5_151
# %bb.150:
	mv	a0, s2
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lui	a0, %hi(.L.str.44)
	addi	a0, a0, %lo(.L.str.44)
	call	printf
	j	.LBB5_156
.LBB5_151:
	li	a0, 4
	bne	s1, a0, .LBB5_153
# %bb.152:
	mv	a0, s2
	call	__cxa_begin_catch
	fld	fa5, 0(a0)
	fsd	fa5, 8(sp)
	lw	a2, 8(sp)
	lw	a3, 12(sp)
	lui	a0, %hi(.L.str.43)
	addi	a0, a0, %lo(.L.str.43)
	call	printf
	j	.LBB5_156
.LBB5_153:
	mv	a0, s2
	call	__cxa_begin_catch
	li	a1, 3
	bne	s1, a1, .LBB5_155
# %bb.154:
	lw	a1, 0(a0)
	lw	a1, 8(a1)
	jalr	a1
	mv	a1, a0
	lui	a0, %hi(.L.str.42)
	addi	a0, a0, %lo(.L.str.42)
	call	printf
	j	.LBB5_156
.LBB5_155:
	lui	a0, %hi(.L.str.41)
	addi	a0, a0, %lo(.L.str.41)
	call	printf
.LBB5_156:
	call	__cxa_end_catch
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.40)
	addi	a0, a0, %lo(.L.str.40)
	lui	a1, %hi(.L.str.14)
	addi	a1, a1, %lo(.L.str.14)
	call	printf
	lui	a0, %hi(.L.str.36)
	addi	a0, a0, %lo(.L.str.36)
	lui	a1, %hi(.L.str.50)
	addi	s0, a1, %lo(.L.str.50)
	mv	a1, s0
	call	printf
	li	a0, 4
	call	__cxa_allocate_exception
	li	a1, 5
	sw	a1, 0(a0)
.Ltmp53:
	lui	a1, %hi(_ZTI1E)
	addi	a1, a1, %lo(_ZTI1E)
	li	a2, 0
	call	__cxa_throw
.Ltmp54:
# %bb.157:
.LBB5_158:
.Ltmp55:
	mv	s1, a1
	mv	s2, a0
	lui	a0, %hi(.L.str.37)
	addi	a0, a0, %lo(.L.str.37)
	mv	a1, s0
	call	printf
	bne	s1, s11, .LBB5_160
# %bb.159:
	mv	a0, s2
	call	__cxa_begin_catch
	lw	a1, 4(a0)
	lui	a0, %hi(.L.str.48)
	addi	a0, a0, %lo(.L.str.48)
	call	printf
	j	.LBB5_173
.LBB5_160:
	li	a0, 8
	bne	s1, a0, .LBB5_162
# %bb.161:
	mv	a0, s2
	call	__cxa_begin_catch
	lw	a1, 4(a0)
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	call	printf
	j	.LBB5_173
.LBB5_162:
	li	a0, 7
	bne	s1, a0, .LBB5_164
# %bb.163:
	mv	a0, s2
	call	__cxa_begin_catch
	snez	a1, a0
	lui	a0, %hi(.L.str.46)
	addi	a0, a0, %lo(.L.str.46)
	call	printf
	j	.LBB5_173
.LBB5_164:
	li	a0, 6
	bne	s1, a0, .LBB5_166
# %bb.165:
	mv	a0, s2
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB5_173
.LBB5_166:
	li	a0, 5
	bne	s1, a0, .LBB5_168
# %bb.167:
	mv	a0, s2
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lui	a0, %hi(.L.str.44)
	addi	a0, a0, %lo(.L.str.44)
	call	printf
	j	.LBB5_173
.LBB5_168:
	li	a0, 4
	bne	s1, a0, .LBB5_170
# %bb.169:
	mv	a0, s2
	call	__cxa_begin_catch
	fld	fa5, 0(a0)
	fsd	fa5, 8(sp)
	lw	a2, 8(sp)
	lw	a3, 12(sp)
	lui	a0, %hi(.L.str.43)
	addi	a0, a0, %lo(.L.str.43)
	call	printf
	j	.LBB5_173
.LBB5_170:
	mv	a0, s2
	call	__cxa_begin_catch
	li	a1, 3
	bne	s1, a1, .LBB5_172
# %bb.171:
	lw	a1, 0(a0)
	lw	a1, 8(a1)
	jalr	a1
	mv	a1, a0
	lui	a0, %hi(.L.str.42)
	addi	a0, a0, %lo(.L.str.42)
	call	printf
	j	.LBB5_173
.LBB5_172:
	lui	a0, %hi(.L.str.41)
	addi	a0, a0, %lo(.L.str.41)
	call	printf
.LBB5_173:
	call	__cxa_end_catch
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.40)
	addi	a0, a0, %lo(.L.str.40)
	lui	a1, %hi(.L.str.15)
	addi	a1, a1, %lo(.L.str.15)
	call	printf
	lui	a0, %hi(.L.str.36)
	addi	a0, a0, %lo(.L.str.36)
	lui	a1, %hi(.L.str.50)
	addi	s0, a1, %lo(.L.str.50)
	mv	a1, s0
	call	printf
	li	a0, 1
	call	__cxa_allocate_exception
.Ltmp56:
	lui	a1, %hi(_ZTI1X)
	addi	a1, a1, %lo(_ZTI1X)
	li	a2, 0
	call	__cxa_throw
.Ltmp57:
# %bb.174:
.LBB5_175:
.Ltmp58:
	mv	s1, a1
	mv	s2, a0
	lui	a0, %hi(.L.str.37)
	addi	a0, a0, %lo(.L.str.37)
	mv	a1, s0
	call	printf
	bne	s1, s11, .LBB5_177
# %bb.176:
	mv	a0, s2
	call	__cxa_begin_catch
	lw	a1, 4(a0)
	lui	a0, %hi(.L.str.48)
	addi	a0, a0, %lo(.L.str.48)
	call	printf
	j	.LBB5_190
.LBB5_177:
	li	a0, 8
	bne	s1, a0, .LBB5_179
# %bb.178:
	mv	a0, s2
	call	__cxa_begin_catch
	lw	a1, 4(a0)
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	call	printf
	j	.LBB5_190
.LBB5_179:
	li	a0, 7
	bne	s1, a0, .LBB5_181
# %bb.180:
	mv	a0, s2
	call	__cxa_begin_catch
	snez	a1, a0
	lui	a0, %hi(.L.str.46)
	addi	a0, a0, %lo(.L.str.46)
	call	printf
	j	.LBB5_190
.LBB5_181:
	li	a0, 6
	bne	s1, a0, .LBB5_183
# %bb.182:
	mv	a0, s2
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB5_190
.LBB5_183:
	li	a0, 5
	bne	s1, a0, .LBB5_185
# %bb.184:
	mv	a0, s2
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lui	a0, %hi(.L.str.44)
	addi	a0, a0, %lo(.L.str.44)
	call	printf
	j	.LBB5_190
.LBB5_185:
	li	a0, 4
	bne	s1, a0, .LBB5_187
# %bb.186:
	mv	a0, s2
	call	__cxa_begin_catch
	fld	fa5, 0(a0)
	fsd	fa5, 8(sp)
	lw	a2, 8(sp)
	lw	a3, 12(sp)
	lui	a0, %hi(.L.str.43)
	addi	a0, a0, %lo(.L.str.43)
	call	printf
	j	.LBB5_190
.LBB5_187:
	mv	a0, s2
	call	__cxa_begin_catch
	li	a1, 3
	bne	s1, a1, .LBB5_189
# %bb.188:
	lw	a1, 0(a0)
	lw	a1, 8(a1)
	jalr	a1
	mv	a1, a0
	lui	a0, %hi(.L.str.42)
	addi	a0, a0, %lo(.L.str.42)
	call	printf
	j	.LBB5_190
.LBB5_189:
	lui	a0, %hi(.L.str.41)
	addi	a0, a0, %lo(.L.str.41)
	call	printf
.LBB5_190:
	call	__cxa_end_catch
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.40)
	addi	s0, a0, %lo(.L.str.40)
	lui	a0, %hi(.L.str.16)
	addi	a1, a0, %lo(.L.str.16)
	mv	a0, s0
	call	printf
.Ltmp59:
	li	a0, 5
	call	_Z4deepi
.Ltmp60:
	j	.LBB5_207
.LBB5_191:
.Ltmp61:
	bne	a1, s11, .LBB5_193
# %bb.192:
	call	__cxa_begin_catch
	lw	a1, 4(a0)
	lui	a0, %hi(.L.str.48)
	addi	a0, a0, %lo(.L.str.48)
	call	printf
	j	.LBB5_206
.LBB5_193:
	li	a2, 8
	bne	a1, a2, .LBB5_195
# %bb.194:
	call	__cxa_begin_catch
	lw	a1, 4(a0)
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	call	printf
	j	.LBB5_206
.LBB5_195:
	li	a2, 7
	bne	a1, a2, .LBB5_197
# %bb.196:
	call	__cxa_begin_catch
	snez	a1, a0
	lui	a0, %hi(.L.str.46)
	addi	a0, a0, %lo(.L.str.46)
	call	printf
	j	.LBB5_206
.LBB5_197:
	li	a2, 6
	bne	a1, a2, .LBB5_199
# %bb.198:
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB5_206
.LBB5_199:
	li	a2, 5
	bne	a1, a2, .LBB5_201
# %bb.200:
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lui	a0, %hi(.L.str.44)
	addi	a0, a0, %lo(.L.str.44)
	call	printf
	j	.LBB5_206
.LBB5_201:
	li	a2, 4
	bne	a1, a2, .LBB5_203
# %bb.202:
	call	__cxa_begin_catch
	fld	fa5, 0(a0)
	fsd	fa5, 8(sp)
	lw	a2, 8(sp)
	lw	a3, 12(sp)
	lui	a0, %hi(.L.str.43)
	addi	a0, a0, %lo(.L.str.43)
	call	printf
	j	.LBB5_206
.LBB5_203:
	mv	s1, a1
	call	__cxa_begin_catch
	li	a1, 3
	bne	s1, a1, .LBB5_205
# %bb.204:
	lw	a1, 0(a0)
	lw	a1, 8(a1)
	jalr	a1
	mv	a1, a0
	lui	a0, %hi(.L.str.42)
	addi	a0, a0, %lo(.L.str.42)
	call	printf
	j	.LBB5_206
.LBB5_205:
	lui	a0, %hi(.L.str.41)
	addi	a0, a0, %lo(.L.str.41)
	call	printf
.LBB5_206:
	call	__cxa_end_catch
.LBB5_207:
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.17)
	addi	a1, a0, %lo(.L.str.17)
	mv	a0, s0
	call	printf
	lui	a0, %hi(.L.str.36)
	addi	s0, a0, %lo(.L.str.36)
	lui	a0, %hi(.L.str.52)
	addi	s4, a0, %lo(.L.str.52)
	mv	a0, s0
	mv	a1, s4
	call	printf
	lui	a0, %hi(.L.str.53)
	addi	s1, a0, %lo(.L.str.53)
	mv	a0, s0
	mv	a1, s1
	call	printf
	li	a0, 8
	call	__cxa_allocate_exception
	lui	a1, 262016
	sw	a1, 4(a0)
	sw	zero, 0(a0)
.Ltmp62:
	lui	a1, %hi(_ZTId)
	addi	a1, a1, %lo(_ZTId)
	li	a2, 0
	call	__cxa_throw
.Ltmp63:
# %bb.208:
.LBB5_209:
.Ltmp64:
	mv	s3, a1
	mv	s2, a0
	lui	a0, %hi(.L.str.37)
	addi	s0, a0, %lo(.L.str.37)
	mv	a0, s0
	mv	a1, s1
	call	printf
	mv	a0, s0
	mv	a1, s4
	call	printf
	bne	s3, s11, .LBB5_211
# %bb.210:
	mv	a0, s2
	call	__cxa_begin_catch
	lw	a1, 4(a0)
	lui	a0, %hi(.L.str.48)
	addi	a0, a0, %lo(.L.str.48)
	call	printf
	j	.LBB5_224
.LBB5_211:
	li	a0, 8
	bne	s3, a0, .LBB5_213
# %bb.212:
	mv	a0, s2
	call	__cxa_begin_catch
	lw	a1, 4(a0)
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	call	printf
	j	.LBB5_224
.LBB5_213:
	li	a0, 7
	bne	s3, a0, .LBB5_215
# %bb.214:
	mv	a0, s2
	call	__cxa_begin_catch
	snez	a1, a0
	lui	a0, %hi(.L.str.46)
	addi	a0, a0, %lo(.L.str.46)
	call	printf
	j	.LBB5_224
.LBB5_215:
	li	a0, 6
	bne	s3, a0, .LBB5_217
# %bb.216:
	mv	a0, s2
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB5_224
.LBB5_217:
	li	a0, 5
	bne	s3, a0, .LBB5_219
# %bb.218:
	mv	a0, s2
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lui	a0, %hi(.L.str.44)
	addi	a0, a0, %lo(.L.str.44)
	call	printf
	j	.LBB5_224
.LBB5_219:
	li	a0, 4
	bne	s3, a0, .LBB5_221
# %bb.220:
	mv	a0, s2
	call	__cxa_begin_catch
	fld	fa5, 0(a0)
	fsd	fa5, 8(sp)
	lw	a2, 8(sp)
	lw	a3, 12(sp)
	lui	a0, %hi(.L.str.43)
	addi	a0, a0, %lo(.L.str.43)
	call	printf
	j	.LBB5_224
.LBB5_221:
	mv	a0, s2
	call	__cxa_begin_catch
	li	a1, 3
	bne	s3, a1, .LBB5_223
# %bb.222:
	lw	a1, 0(a0)
	lw	a1, 8(a1)
	jalr	a1
	mv	a1, a0
	lui	a0, %hi(.L.str.42)
	addi	a0, a0, %lo(.L.str.42)
	call	printf
	j	.LBB5_224
.LBB5_223:
	lui	a0, %hi(.L.str.41)
	addi	a0, a0, %lo(.L.str.41)
	call	printf
.LBB5_224:
	call	__cxa_end_catch
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.40)
	addi	a0, a0, %lo(.L.str.40)
	lui	a1, %hi(.L.str.18)
	addi	a1, a1, %lo(.L.str.18)
	call	printf
	li	a0, 8
	call	__cxa_allocate_exception
	mv	s1, a0
.Ltmp65:
	lui	a0, %hi(.L.str.1)
	addi	a1, a0, %lo(.L.str.1)
	mv	a0, s1
	call	_ZNSt13runtime_errorC1EPKc
.Ltmp66:
# %bb.225:
.Ltmp68:
	lui	a0, %hi(_ZTISt13runtime_error)
	addi	a1, a0, %lo(_ZTISt13runtime_error)
	lui	a0, %hi(_ZNSt13runtime_errorD1Ev)
	addi	a2, a0, %lo(_ZNSt13runtime_errorD1Ev)
	mv	a0, s1
	call	__cxa_throw
.Ltmp69:
# %bb.226:
.LBB5_227:
.Ltmp70:
	mv	s0, a1
	beq	a1, s11, .LBB5_242
.LBB5_228:
	li	a1, 8
	bne	s0, a1, .LBB5_230
# %bb.229:
	call	__cxa_begin_catch
	lw	a1, 4(a0)
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	j	.LBB5_243
.LBB5_230:
	li	a1, 7
	bne	s0, a1, .LBB5_232
# %bb.231:
	call	__cxa_begin_catch
	snez	a1, a0
	lui	a0, %hi(.L.str.46)
	addi	a0, a0, %lo(.L.str.46)
	j	.LBB5_243
.LBB5_232:
	li	a1, 6
	bne	s0, a1, .LBB5_234
# %bb.233:
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	j	.LBB5_243
.LBB5_234:
	li	a1, 5
	bne	s0, a1, .LBB5_236
# %bb.235:
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lui	a0, %hi(.L.str.44)
	addi	a0, a0, %lo(.L.str.44)
	j	.LBB5_243
.LBB5_236:
	li	a1, 4
	bne	s0, a1, .LBB5_238
# %bb.237:
	call	__cxa_begin_catch
	fld	fa5, 0(a0)
	fsd	fa5, 8(sp)
	lw	a2, 8(sp)
	lw	a3, 12(sp)
	lui	a0, %hi(.L.str.43)
	addi	a0, a0, %lo(.L.str.43)
	call	printf
	j	.LBB5_244
.LBB5_238:
	call	__cxa_begin_catch
	li	a1, 3
	bne	s0, a1, .LBB5_240
# %bb.239:
	lw	a1, 0(a0)
	lw	a1, 8(a1)
	jalr	a1
	mv	a1, a0
	lui	a0, %hi(.L.str.42)
	addi	a0, a0, %lo(.L.str.42)
	j	.LBB5_243
.LBB5_240:
	lui	a0, %hi(.L.str.41)
	addi	a0, a0, %lo(.L.str.41)
	call	printf
	j	.LBB5_244
.LBB5_241:
.Ltmp67:
	mv	s0, a1
	mv	s2, a0
	mv	a0, s1
	call	__cxa_free_exception
	mv	a0, s2
	bne	s0, s11, .LBB5_228
.LBB5_242:
	call	__cxa_begin_catch
	lw	a1, 4(a0)
	lui	a0, %hi(.L.str.48)
	addi	a0, a0, %lo(.L.str.48)
.LBB5_243:
	call	printf
.LBB5_244:
	call	__cxa_end_catch
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.40)
	addi	a0, a0, %lo(.L.str.40)
	lui	a1, %hi(.L.str.19)
	addi	a1, a1, %lo(.L.str.19)
	call	printf
	li	a0, 4
	call	__cxa_allocate_exception
	li	a1, 9
	sw	a1, 0(a0)
.Ltmp71:
	lui	a1, %hi(_ZTIi)
	addi	a1, a1, %lo(_ZTIi)
	li	a2, 0
	call	__cxa_throw
.Ltmp72:
# %bb.245:
.LBB5_246:
.Ltmp73:
	mv	s1, a1
	mv	s0, a0
.Ltmp74:
	addi	a0, sp, 32
	call	_ZN4DtorD2Ev
.Ltmp75:
# %bb.247:
	bne	s1, s11, .LBB5_249
# %bb.248:
	mv	a0, s0
	call	__cxa_begin_catch
	lw	a1, 4(a0)
	lui	a0, %hi(.L.str.48)
	addi	a0, a0, %lo(.L.str.48)
	call	printf
	j	.LBB5_262
.LBB5_249:
	li	a0, 8
	bne	s1, a0, .LBB5_251
# %bb.250:
	mv	a0, s0
	call	__cxa_begin_catch
	lw	a1, 4(a0)
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	call	printf
	j	.LBB5_262
.LBB5_251:
	li	a0, 7
	bne	s1, a0, .LBB5_253
# %bb.252:
	mv	a0, s0
	call	__cxa_begin_catch
	snez	a1, a0
	lui	a0, %hi(.L.str.46)
	addi	a0, a0, %lo(.L.str.46)
	call	printf
	j	.LBB5_262
.LBB5_253:
	li	a0, 6
	bne	s1, a0, .LBB5_255
# %bb.254:
	mv	a0, s0
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB5_262
.LBB5_255:
	li	a0, 5
	bne	s1, a0, .LBB5_257
# %bb.256:
	mv	a0, s0
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lui	a0, %hi(.L.str.44)
	addi	a0, a0, %lo(.L.str.44)
	call	printf
	j	.LBB5_262
.LBB5_257:
	li	a0, 4
	bne	s1, a0, .LBB5_259
# %bb.258:
	mv	a0, s0
	call	__cxa_begin_catch
	fld	fa5, 0(a0)
	fsd	fa5, 8(sp)
	lw	a2, 8(sp)
	lw	a3, 12(sp)
	lui	a0, %hi(.L.str.43)
	addi	a0, a0, %lo(.L.str.43)
	call	printf
	j	.LBB5_262
.LBB5_259:
	mv	a0, s0
	call	__cxa_begin_catch
	li	a1, 3
	bne	s1, a1, .LBB5_261
# %bb.260:
	lw	a1, 0(a0)
	lw	a1, 8(a1)
	jalr	a1
	mv	a1, a0
	lui	a0, %hi(.L.str.42)
	addi	a0, a0, %lo(.L.str.42)
	call	printf
	j	.LBB5_262
.LBB5_261:
	lui	a0, %hi(.L.str.41)
	addi	a0, a0, %lo(.L.str.41)
	call	printf
.LBB5_262:
	call	__cxa_end_catch
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.40)
	addi	a0, a0, %lo(.L.str.40)
	lui	a1, %hi(.L.str.20)
	addi	a1, a1, %lo(.L.str.20)
	call	printf
	li	a0, 4
	call	__cxa_allocate_exception
	li	a1, 8
	sw	a1, 0(a0)
.Ltmp77:
	lui	a1, %hi(_ZTIi)
	addi	a1, a1, %lo(_ZTIi)
	li	a2, 0
	call	__cxa_throw
.Ltmp78:
	j	.LBB5_265
.LBB5_263:
.Ltmp79:
	li	s8, 5
	bne	a1, s8, .LBB5_266
# %bb.264:
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	addi	a1, a1, 1
	sw	a1, 0(a0)
	lui	a0, %hi(.L.str.36)
	addi	a0, a0, %lo(.L.str.36)
	lui	a1, %hi(.L.str.56)
	addi	s1, a1, %lo(.L.str.56)
	mv	a1, s1
	call	printf
.Ltmp80:
	call	__cxa_rethrow
.Ltmp81:
.LBB5_265:
.LBB5_266:
	mv	s0, a0
	bne	a1, s11, .LBB5_269
.LBB5_267:
	call	__cxa_begin_catch
	lw	a1, 4(a0)
	lui	a0, %hi(.L.str.48)
	addi	a0, a0, %lo(.L.str.48)
	call	printf
	j	.LBB5_282
.LBB5_268:
.Ltmp82:
	mv	s2, a1
	mv	s0, a0
	lui	a0, %hi(.L.str.37)
	addi	a0, a0, %lo(.L.str.37)
	mv	a1, s1
	call	printf
	call	__cxa_end_catch
	mv	a1, s2
	mv	a0, s0
	beq	s2, s11, .LBB5_267
.LBB5_269:
	li	a2, 8
	bne	a1, a2, .LBB5_271
# %bb.270:
	call	__cxa_begin_catch
	lw	a1, 4(a0)
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	call	printf
	j	.LBB5_282
.LBB5_271:
	li	a2, 7
	bne	a1, a2, .LBB5_273
# %bb.272:
	call	__cxa_begin_catch
	snez	a1, a0
	lui	a0, %hi(.L.str.46)
	addi	a0, a0, %lo(.L.str.46)
	call	printf
	j	.LBB5_282
.LBB5_273:
	li	a2, 6
	bne	a1, a2, .LBB5_275
# %bb.274:
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB5_282
.LBB5_275:
	bne	a1, s8, .LBB5_277
# %bb.276:
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lui	a0, %hi(.L.str.44)
	addi	a0, a0, %lo(.L.str.44)
	call	printf
	j	.LBB5_282
.LBB5_277:
	li	a2, 4
	bne	a1, a2, .LBB5_279
# %bb.278:
	call	__cxa_begin_catch
	fld	fa5, 0(a0)
	fsd	fa5, 8(sp)
	lw	a2, 8(sp)
	lw	a3, 12(sp)
	lui	a0, %hi(.L.str.43)
	addi	a0, a0, %lo(.L.str.43)
	call	printf
	j	.LBB5_282
.LBB5_279:
	mv	s0, a1
	call	__cxa_begin_catch
	li	a1, 3
	bne	s0, a1, .LBB5_281
# %bb.280:
	lw	a1, 0(a0)
	lw	a1, 8(a1)
	jalr	a1
	mv	a1, a0
	lui	a0, %hi(.L.str.42)
	addi	a0, a0, %lo(.L.str.42)
	call	printf
	j	.LBB5_282
.LBB5_281:
	lui	a0, %hi(.L.str.41)
	addi	a0, a0, %lo(.L.str.41)
	call	printf
.LBB5_282:
	call	__cxa_end_catch
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.40)
	addi	a0, a0, %lo(.L.str.40)
	lui	a1, %hi(.L.str.21)
	addi	a1, a1, %lo(.L.str.21)
	call	printf
	li	a0, 4
	call	__cxa_allocate_exception
	li	a1, 1
	sw	a1, 0(a0)
.Ltmp83:
	lui	a1, %hi(_ZTIi)
	addi	a1, a1, %lo(_ZTIi)
	li	a2, 0
	call	__cxa_throw
.Ltmp84:
	j	.LBB5_287
.LBB5_283:
.Ltmp85:
	bne	a1, s8, .LBB5_290
# %bb.284:
	call	__cxa_begin_catch
	li	a0, 4
	call	__cxa_allocate_exception
	li	a1, 2
	sw	a1, 0(a0)
.Ltmp86:
	lui	a1, %hi(_ZTIi)
	addi	a1, a1, %lo(_ZTIi)
	li	a2, 0
	call	__cxa_throw
.Ltmp87:
	j	.LBB5_287
.LBB5_285:
.Ltmp88:
	bne	a1, s8, .LBB5_289
# %bb.286:
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lui	a0, %hi(.L.str.57)
	addi	a0, a0, %lo(.L.str.57)
	call	printf
	call	__cxa_end_catch
	li	a0, 8
	call	__cxa_allocate_exception
	lui	a1, 262336
	sw	a1, 4(a0)
	sw	zero, 0(a0)
.Ltmp89:
	lui	a1, %hi(_ZTId)
	addi	a1, a1, %lo(_ZTId)
	li	a2, 0
	call	__cxa_throw
.Ltmp90:
.LBB5_287:
.LBB5_288:
.Ltmp91:
.LBB5_289:
	mv	s0, a1
	mv	s1, a0
	call	__cxa_end_catch
	mv	a0, s1
	mv	a1, s0
.LBB5_290:
	bne	a1, s11, .LBB5_292
# %bb.291:
	call	__cxa_begin_catch
	lw	a1, 4(a0)
	lui	a0, %hi(.L.str.48)
	addi	a0, a0, %lo(.L.str.48)
	call	printf
	j	.LBB5_305
.LBB5_292:
	li	a2, 8
	bne	a1, a2, .LBB5_294
# %bb.293:
	call	__cxa_begin_catch
	lw	a1, 4(a0)
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	call	printf
	j	.LBB5_305
.LBB5_294:
	li	a2, 7
	bne	a1, a2, .LBB5_296
# %bb.295:
	call	__cxa_begin_catch
	snez	a1, a0
	lui	a0, %hi(.L.str.46)
	addi	a0, a0, %lo(.L.str.46)
	call	printf
	j	.LBB5_305
.LBB5_296:
	li	a2, 6
	bne	a1, a2, .LBB5_298
# %bb.297:
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB5_305
.LBB5_298:
	bne	a1, s8, .LBB5_300
# %bb.299:
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lui	a0, %hi(.L.str.44)
	addi	a0, a0, %lo(.L.str.44)
	call	printf
	j	.LBB5_305
.LBB5_300:
	li	a2, 4
	bne	a1, a2, .LBB5_302
# %bb.301:
	call	__cxa_begin_catch
	fld	fa5, 0(a0)
	fsd	fa5, 8(sp)
	lw	a2, 8(sp)
	lw	a3, 12(sp)
	lui	a0, %hi(.L.str.43)
	addi	a0, a0, %lo(.L.str.43)
	call	printf
	j	.LBB5_305
.LBB5_302:
	mv	s0, a1
	call	__cxa_begin_catch
	li	a1, 3
	bne	s0, a1, .LBB5_304
# %bb.303:
	lw	a1, 0(a0)
	lw	a1, 8(a1)
	jalr	a1
	mv	a1, a0
	lui	a0, %hi(.L.str.42)
	addi	a0, a0, %lo(.L.str.42)
	call	printf
	j	.LBB5_305
.LBB5_304:
	lui	a0, %hi(.L.str.41)
	addi	a0, a0, %lo(.L.str.41)
	call	printf
.LBB5_305:
	call	__cxa_end_catch
	li	a0, 10
	li	s1, 10
	call	putchar
	lui	a0, %hi(.L.str.40)
	addi	s0, a0, %lo(.L.str.40)
	lui	a0, %hi(.L.str.22)
	addi	a1, a0, %lo(.L.str.22)
	mv	a0, s0
	call	printf
.Ltmp92:
	lui	a0, 262144
	addi	a0, a0, -1
	call	_Znwj
.Ltmp93:
	j	.LBB5_327
.LBB5_306:
.Ltmp94:
	bne	a1, s1, .LBB5_311
# %bb.307:
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lw	a1, 8(a1)
	jalr	a1
	mv	a1, a0
	lui	a0, %hi(.L.str.58)
	addi	a0, a0, %lo(.L.str.58)
	call	printf
.Ltmp95:
	call	__cxa_rethrow
.Ltmp96:
# %bb.308:
.LBB5_309:
.Ltmp97:
	mv	s2, a1
	mv	s1, a0
.Ltmp98:
	call	__cxa_end_catch
.Ltmp99:
# %bb.310:
	mv	a0, s1
	mv	a1, s2
.LBB5_311:
	bne	a1, s11, .LBB5_313
# %bb.312:
	call	__cxa_begin_catch
	lw	a1, 4(a0)
	lui	a0, %hi(.L.str.48)
	addi	a0, a0, %lo(.L.str.48)
	call	printf
	j	.LBB5_326
.LBB5_313:
	li	a2, 8
	bne	a1, a2, .LBB5_315
# %bb.314:
	call	__cxa_begin_catch
	lw	a1, 4(a0)
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	call	printf
	j	.LBB5_326
.LBB5_315:
	li	a2, 7
	bne	a1, a2, .LBB5_317
# %bb.316:
	call	__cxa_begin_catch
	snez	a1, a0
	lui	a0, %hi(.L.str.46)
	addi	a0, a0, %lo(.L.str.46)
	call	printf
	j	.LBB5_326
.LBB5_317:
	li	a2, 6
	bne	a1, a2, .LBB5_319
# %bb.318:
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB5_326
.LBB5_319:
	bne	a1, s8, .LBB5_321
# %bb.320:
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lui	a0, %hi(.L.str.44)
	addi	a0, a0, %lo(.L.str.44)
	call	printf
	j	.LBB5_326
.LBB5_321:
	li	a2, 4
	bne	a1, a2, .LBB5_323
# %bb.322:
	call	__cxa_begin_catch
	fld	fa5, 0(a0)
	fsd	fa5, 8(sp)
	lw	a2, 8(sp)
	lw	a3, 12(sp)
	lui	a0, %hi(.L.str.43)
	addi	a0, a0, %lo(.L.str.43)
	call	printf
	j	.LBB5_326
.LBB5_323:
	mv	s1, a1
	call	__cxa_begin_catch
	li	a1, 3
	bne	s1, a1, .LBB5_325
# %bb.324:
	lw	a1, 0(a0)
	lw	a1, 8(a1)
	jalr	a1
	mv	a1, a0
	lui	a0, %hi(.L.str.42)
	addi	a0, a0, %lo(.L.str.42)
	call	printf
	j	.LBB5_326
.LBB5_325:
	lui	a0, %hi(.L.str.41)
	addi	a0, a0, %lo(.L.str.41)
	call	printf
.LBB5_326:
	call	__cxa_end_catch
.LBB5_327:
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.23)
	addi	a1, a0, %lo(.L.str.23)
	mv	a0, s0
	call	printf
	li	a0, 1
	sw	a0, 36(sp)
	li	a0, 2
	sw	a0, 44(sp)
	lui	a0, %hi(_ZTV1C)
	addi	a0, a0, %lo(_ZTV1C)
	addi	a1, a0, 8
	sw	a1, 32(sp)
	addi	a0, a0, 24
	sw	a0, 40(sp)
	li	a0, 3
	sw	a0, 48(sp)
	lui	a0, %hi(_ZTI1A)
	addi	a1, a0, %lo(_ZTI1A)
	lui	a0, %hi(_ZTI1V)
	addi	a2, a0, %lo(_ZTI1V)
	addi	a0, sp, 32
	li	a3, -1
	call	__dynamic_cast
	bnez	a0, .LBB5_347
# %bb.328:
.Ltmp101:
	call	__cxa_bad_cast
.Ltmp102:
# %bb.329:
.LBB5_330:
.Ltmp100:
	call	__clang_call_terminate
.LBB5_331:
.Ltmp103:
	bne	a1, s11, .LBB5_333
# %bb.332:
	call	__cxa_begin_catch
	lw	a1, 4(a0)
	lui	a0, %hi(.L.str.48)
	addi	a0, a0, %lo(.L.str.48)
	call	printf
	j	.LBB5_346
.LBB5_333:
	li	a2, 8
	bne	a1, a2, .LBB5_335
# %bb.334:
	call	__cxa_begin_catch
	lw	a1, 4(a0)
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	call	printf
	j	.LBB5_346
.LBB5_335:
	li	a2, 7
	bne	a1, a2, .LBB5_337
# %bb.336:
	call	__cxa_begin_catch
	snez	a1, a0
	lui	a0, %hi(.L.str.46)
	addi	a0, a0, %lo(.L.str.46)
	call	printf
	j	.LBB5_346
.LBB5_337:
	li	a2, 6
	bne	a1, a2, .LBB5_339
# %bb.338:
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB5_346
.LBB5_339:
	bne	a1, s8, .LBB5_341
# %bb.340:
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lui	a0, %hi(.L.str.44)
	addi	a0, a0, %lo(.L.str.44)
	call	printf
	j	.LBB5_346
.LBB5_341:
	li	a2, 4
	bne	a1, a2, .LBB5_343
# %bb.342:
	call	__cxa_begin_catch
	fld	fa5, 0(a0)
	fsd	fa5, 8(sp)
	lw	a2, 8(sp)
	lw	a3, 12(sp)
	lui	a0, %hi(.L.str.43)
	addi	a0, a0, %lo(.L.str.43)
	call	printf
	j	.LBB5_346
.LBB5_343:
	mv	s0, a1
	call	__cxa_begin_catch
	li	a1, 3
	bne	s0, a1, .LBB5_345
# %bb.344:
	lw	a1, 0(a0)
	lw	a1, 8(a1)
	jalr	a1
	mv	a1, a0
	lui	a0, %hi(.L.str.42)
	addi	a0, a0, %lo(.L.str.42)
	call	printf
	j	.LBB5_346
.LBB5_345:
	lui	a0, %hi(.L.str.41)
	addi	a0, a0, %lo(.L.str.41)
	call	printf
.LBB5_346:
	call	__cxa_end_catch
.LBB5_347:
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.40)
	addi	a0, a0, %lo(.L.str.40)
	lui	a1, %hi(.L.str.24)
	addi	a1, a1, %lo(.L.str.24)
	call	printf
.Ltmp104:
	call	__cxa_bad_typeid
.Ltmp105:
# %bb.348:
.LBB5_349:
.Ltmp106:
	bne	a1, s11, .LBB5_351
# %bb.350:
	call	__cxa_begin_catch
	lw	a1, 4(a0)
	lui	a0, %hi(.L.str.48)
	addi	a0, a0, %lo(.L.str.48)
	call	printf
	j	.LBB5_364
.LBB5_351:
	li	a2, 8
	bne	a1, a2, .LBB5_353
# %bb.352:
	call	__cxa_begin_catch
	lw	a1, 4(a0)
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	call	printf
	j	.LBB5_364
.LBB5_353:
	li	a2, 7
	bne	a1, a2, .LBB5_355
# %bb.354:
	call	__cxa_begin_catch
	snez	a1, a0
	lui	a0, %hi(.L.str.46)
	addi	a0, a0, %lo(.L.str.46)
	call	printf
	j	.LBB5_364
.LBB5_355:
	li	a2, 6
	bne	a1, a2, .LBB5_357
# %bb.356:
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB5_364
.LBB5_357:
	bne	a1, s8, .LBB5_359
# %bb.358:
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lui	a0, %hi(.L.str.44)
	addi	a0, a0, %lo(.L.str.44)
	call	printf
	j	.LBB5_364
.LBB5_359:
	li	a2, 4
	bne	a1, a2, .LBB5_361
# %bb.360:
	call	__cxa_begin_catch
	fld	fa5, 0(a0)
	fsd	fa5, 8(sp)
	lw	a2, 8(sp)
	lw	a3, 12(sp)
	lui	a0, %hi(.L.str.43)
	addi	a0, a0, %lo(.L.str.43)
	call	printf
	j	.LBB5_364
.LBB5_361:
	mv	s0, a1
	call	__cxa_begin_catch
	li	a1, 3
	bne	s0, a1, .LBB5_363
# %bb.362:
	lw	a1, 0(a0)
	lw	a1, 8(a1)
	jalr	a1
	mv	a1, a0
	lui	a0, %hi(.L.str.42)
	addi	a0, a0, %lo(.L.str.42)
	call	printf
	j	.LBB5_364
.LBB5_363:
	lui	a0, %hi(.L.str.41)
	addi	a0, a0, %lo(.L.str.41)
	call	printf
.LBB5_364:
	call	__cxa_end_catch
	li	a0, 10
	call	putchar
	lui	a0, %hi(.LCPI5_0)
	fld	fa0, %lo(.LCPI5_0)(a0)
	lui	a0, %hi(.LCPI5_1)
	fld	fa1, %lo(.LCPI5_1)(a0)
	li	a0, 77
	call	_Z11with_floatsddi
	mv	a1, a0
	lui	a0, %hi(.L.str.25)
	addi	a0, a0, %lo(.L.str.25)
	call	printf
	sw	zero, 28(sp)
	li	a0, 8
	call	__cxa_allocate_exception
	mv	s0, a0
.Ltmp107:
	lui	a0, %hi(.L.str.26)
	addi	a1, a0, %lo(.L.str.26)
	mv	a0, s0
	call	_ZNSt12out_of_rangeC1EPKc
.Ltmp108:
# %bb.365:
.Ltmp110:
	lui	a0, %hi(_ZTISt12out_of_range)
	addi	a1, a0, %lo(_ZTISt12out_of_range)
	lui	a0, %hi(_ZNSt12out_of_rangeD1Ev)
	addi	a2, a0, %lo(_ZNSt12out_of_rangeD1Ev)
	mv	a0, s0
	call	__cxa_throw
.Ltmp111:
	j	.LBB5_438
.LBB5_366:
.Ltmp112:
	j	.LBB5_368
.LBB5_367:
.Ltmp109:
	mv	s1, a0
	mv	a0, s0
	call	__cxa_free_exception
	mv	a0, s1
.LBB5_368:
	call	__cxa_begin_catch
	addi	a0, sp, 56
	call	_ZSt17current_exceptionv
	lw	a0, 28(sp)
	lw	a1, 56(sp)
	sw	zero, 56(sp)
	sw	a0, 20(sp)
	sw	a1, 28(sp)
	beqz	a0, .LBB5_371
# %bb.369:
	addi	a0, sp, 20
	call	_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
	lw	a0, 56(sp)
	beqz	a0, .LBB5_371
# %bb.370:
	addi	a0, sp, 56
	call	_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
.LBB5_371:
.Ltmp113:
	call	__cxa_end_catch
.Ltmp114:
# %bb.372:
	li	s7, 1
	lui	a0, %hi(.L.str.40)
	addi	s10, a0, %lo(.L.str.40)
	lui	a0, %hi(.L.str.27)
	addi	s1, a0, %lo(.L.str.27)
	lui	a0, %hi(.L.str.48)
	addi	s2, a0, %lo(.L.str.48)
	lui	a0, %hi(.L.str.47)
	addi	s3, a0, %lo(.L.str.47)
	lui	a0, %hi(.L.str.46)
	addi	s4, a0, %lo(.L.str.46)
	lui	a0, %hi(.L.str.45)
	addi	s5, a0, %lo(.L.str.45)
	lui	a0, %hi(.L.str.44)
	addi	s6, a0, %lo(.L.str.44)
	lui	a0, %hi(.L.str.43)
	addi	a0, a0, %lo(.L.str.43)
	sw	a0, 4(sp)                       # 4-byte Folded Spill
	lui	a0, %hi(.L.str.42)
	addi	a0, a0, %lo(.L.str.42)
	sw	a0, 0(sp)                       # 4-byte Folded Spill
	lui	a0, %hi(.L.str.41)
	addi	s9, a0, %lo(.L.str.41)
.LBB5_373:                              # =>This Inner Loop Header: Depth=1
	mv	a0, s10
	mv	a1, s1
	call	printf
	lw	a0, 28(sp)
	sw	a0, 56(sp)
	beqz	a0, .LBB5_375
# %bb.374:                              #   in Loop: Header=BB5_373 Depth=1
	addi	a0, sp, 56
	call	_ZNSt15__exception_ptr13exception_ptr9_M_addrefEv
.LBB5_375:                              #   in Loop: Header=BB5_373 Depth=1
.Ltmp115:
	addi	a0, sp, 56
	call	_ZSt17rethrow_exceptionNSt15__exception_ptr13exception_ptrE
.Ltmp116:
	j	.LBB5_400
.LBB5_376:                              #   in Loop: Header=BB5_373 Depth=1
.Ltmp117:
	lw	a2, 56(sp)
	mv	s0, a1
	beqz	a2, .LBB5_378
# %bb.377:                              #   in Loop: Header=BB5_373 Depth=1
	mv	s8, a0
	addi	a0, sp, 56
	call	_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
	mv	a0, s8
	li	s8, 5
.LBB5_378:                              #   in Loop: Header=BB5_373 Depth=1
	bne	s0, s11, .LBB5_380
# %bb.379:                              #   in Loop: Header=BB5_373 Depth=1
	call	__cxa_begin_catch
	lw	a1, 4(a0)
	mv	a0, s2
	j	.LBB5_382
.LBB5_380:                              #   in Loop: Header=BB5_373 Depth=1
	li	a1, 8
	bne	s0, a1, .LBB5_384
# %bb.381:                              #   in Loop: Header=BB5_373 Depth=1
	call	__cxa_begin_catch
	lw	a1, 4(a0)
	mv	a0, s3
.LBB5_382:                              #   in Loop: Header=BB5_373 Depth=1
	call	printf
.LBB5_383:                              #   in Loop: Header=BB5_373 Depth=1
.Ltmp118:
	call	__cxa_end_catch
.Ltmp119:
	j	.LBB5_392
.LBB5_384:                              #   in Loop: Header=BB5_373 Depth=1
	li	a1, 7
	bne	s0, a1, .LBB5_386
# %bb.385:                              #   in Loop: Header=BB5_373 Depth=1
	call	__cxa_begin_catch
	snez	a1, a0
	mv	a0, s4
	j	.LBB5_390
.LBB5_386:                              #   in Loop: Header=BB5_373 Depth=1
	li	a1, 6
	bne	s0, a1, .LBB5_388
# %bb.387:                              #   in Loop: Header=BB5_373 Depth=1
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	mv	a0, s5
	j	.LBB5_390
.LBB5_388:                              #   in Loop: Header=BB5_373 Depth=1
	bne	s0, s8, .LBB5_393
# %bb.389:                              #   in Loop: Header=BB5_373 Depth=1
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	mv	a0, s6
.LBB5_390:                              #   in Loop: Header=BB5_373 Depth=1
	call	printf
.LBB5_391:                              #   in Loop: Header=BB5_373 Depth=1
	call	__cxa_end_catch
.LBB5_392:                              #   in Loop: Header=BB5_373 Depth=1
	li	a0, 10
	call	putchar
	andi	a0, s7, 1
	li	s7, 0
	bnez	a0, .LBB5_373
	j	.LBB5_398
.LBB5_393:                              #   in Loop: Header=BB5_373 Depth=1
	li	a1, 4
	bne	s0, a1, .LBB5_395
# %bb.394:                              #   in Loop: Header=BB5_373 Depth=1
	call	__cxa_begin_catch
	fld	fa5, 0(a0)
	fsd	fa5, 8(sp)
	lw	a2, 8(sp)
	lw	a3, 12(sp)
	lw	a0, 4(sp)                       # 4-byte Folded Reload
	call	printf
	j	.LBB5_391
.LBB5_395:                              #   in Loop: Header=BB5_373 Depth=1
	call	__cxa_begin_catch
	li	a1, 3
	bne	s0, a1, .LBB5_397
# %bb.396:                              #   in Loop: Header=BB5_373 Depth=1
	lw	a1, 0(a0)
	lw	a1, 8(a1)
	jalr	a1
	mv	a1, a0
	lw	a0, 0(sp)                       # 4-byte Folded Reload
	j	.LBB5_382
.LBB5_397:                              #   in Loop: Header=BB5_373 Depth=1
	mv	a0, s9
	call	printf
	j	.LBB5_383
.LBB5_398:
	lui	a0, %hi(.L.str.40)
	addi	a0, a0, %lo(.L.str.40)
	lui	a1, %hi(.L.str.28)
	addi	a1, a1, %lo(.L.str.28)
	call	printf
	li	a0, 4
	call	__cxa_allocate_exception
	mv	s0, a0
	lui	a0, %hi(_ZTIi)
	addi	a1, a0, %lo(_ZTIi)
	lui	a0, %hi(_ZNSt15__exception_ptr12__dest_thunkIiEEvPv)
	addi	a2, a0, %lo(_ZNSt15__exception_ptr12__dest_thunkIiEEvPv)
	mv	a0, s0
	call	__cxa_init_primary_exception
	li	a0, 42
	sw	a0, 0(s0)
	addi	a0, sp, 52
	mv	a1, s0
	call	_ZNSt15__exception_ptr13exception_ptrC1EPv
.Ltmp121:
	addi	a0, sp, 52
	call	_ZSt17rethrow_exceptionNSt15__exception_ptr13exception_ptrE
.Ltmp122:
# %bb.399:
.LBB5_400:
.LBB5_401:
.Ltmp123:
	lw	a2, 52(sp)
	mv	s0, a1
	beqz	a2, .LBB5_403
# %bb.402:
	mv	s1, a0
	addi	a0, sp, 52
	call	_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
	mv	a0, s1
.LBB5_403:
	bne	s0, s11, .LBB5_405
# %bb.404:
	call	__cxa_begin_catch
	lw	a1, 4(a0)
	lui	a0, %hi(.L.str.48)
	addi	a0, a0, %lo(.L.str.48)
	j	.LBB5_407
.LBB5_405:
	li	a1, 8
	bne	s0, a1, .LBB5_409
# %bb.406:
	call	__cxa_begin_catch
	lw	a1, 4(a0)
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
.LBB5_407:
	call	printf
.LBB5_408:
.Ltmp124:
	call	__cxa_end_catch
.Ltmp125:
	j	.LBB5_418
.LBB5_409:
	li	a1, 7
	bne	s0, a1, .LBB5_411
# %bb.410:
	call	__cxa_begin_catch
	snez	a1, a0
	lui	a0, %hi(.L.str.46)
	addi	a0, a0, %lo(.L.str.46)
	call	printf
	j	.LBB5_417
.LBB5_411:
	li	a1, 6
	bne	s0, a1, .LBB5_413
# %bb.412:
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	call	printf
	j	.LBB5_417
.LBB5_413:
	bne	s0, s8, .LBB5_415
# %bb.414:
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lui	a0, %hi(.L.str.44)
	addi	a0, a0, %lo(.L.str.44)
	call	printf
	j	.LBB5_417
.LBB5_415:
	li	a1, 4
	bne	s0, a1, .LBB5_420
# %bb.416:
	call	__cxa_begin_catch
	fld	fa5, 0(a0)
	fsd	fa5, 8(sp)
	lw	a2, 8(sp)
	lw	a3, 12(sp)
	lui	a0, %hi(.L.str.43)
	addi	a0, a0, %lo(.L.str.43)
	call	printf
.LBB5_417:
	call	__cxa_end_catch
.LBB5_418:
	li	a0, 10
	call	putchar
	li	a0, 8
	call	__cxa_allocate_exception
	mv	s0, a0
.Ltmp127:
	lui	a0, %hi(.L.str.29)
	addi	a1, a0, %lo(.L.str.29)
	mv	a0, s0
	call	_ZNSt11logic_errorC1EPKc
.Ltmp128:
# %bb.419:
.Ltmp130:
	lui	a0, %hi(_ZTISt11logic_error)
	addi	a1, a0, %lo(_ZTISt11logic_error)
	lui	a0, %hi(_ZNSt11logic_errorD1Ev)
	addi	a2, a0, %lo(_ZNSt11logic_errorD1Ev)
	mv	a0, s0
	call	__cxa_throw
.Ltmp131:
	j	.LBB5_438
.LBB5_420:
	call	__cxa_begin_catch
	li	a1, 3
	bne	s0, a1, .LBB5_422
# %bb.421:
	lw	a1, 0(a0)
	lw	a1, 8(a1)
	jalr	a1
	mv	a1, a0
	lui	a0, %hi(.L.str.42)
	addi	a0, a0, %lo(.L.str.42)
	j	.LBB5_407
.LBB5_422:
	lui	a0, %hi(.L.str.41)
	addi	a0, a0, %lo(.L.str.41)
	call	printf
	j	.LBB5_408
.LBB5_423:
.Ltmp132:
	j	.LBB5_425
.LBB5_424:
.Ltmp129:
	mv	s1, a0
	mv	a0, s0
	call	__cxa_free_exception
	mv	a0, s1
.LBB5_425:
	call	__cxa_begin_catch
.Ltmp133:
	lui	a0, %hi(.L.str.30)
	addi	a1, a0, %lo(.L.str.30)
	addi	a0, sp, 20
	call	_ZNSt13runtime_errorC1EPKc
.Ltmp134:
# %bb.426:
.Ltmp136:
	addi	a0, sp, 20
	call	_ZSt17throw_with_nestedISt13runtime_errorEvOT_
.Ltmp137:
# %bb.427:
.LBB5_428:
.Ltmp138:
	mv	s1, a1
	mv	s0, a0
	addi	a0, sp, 20
	call	_ZNSt13runtime_errorD1Ev
	j	.LBB5_430
.LBB5_429:
.Ltmp135:
	mv	s1, a1
	mv	s0, a0
.LBB5_430:
.Ltmp139:
	call	__cxa_end_catch
.Ltmp140:
# %bb.431:
	li	s2, 3
	bne	s1, s2, .LBB5_451
# %bb.432:
	mv	a0, s0
	call	__cxa_begin_catch
	mv	s0, a0
	lw	a0, 0(a0)
	lw	a1, 8(a0)
	mv	a0, s0
	jalr	a1
	mv	a1, a0
	lui	a0, %hi(.L.str.31)
	addi	a0, a0, %lo(.L.str.31)
	call	printf
.Ltmp141:
	mv	a0, s0
	call	_ZSt17rethrow_if_nestedISt9exceptionEvRKT_
.Ltmp142:
.LBB5_433:
.Ltmp150:
	call	__cxa_end_catch
.Ltmp151:
# %bb.434:
	li	a0, 20
	call	__cxa_allocate_exception
	li	a1, 1
	sw	a1, 4(a0)
	li	a1, 2
	sw	a1, 12(a0)
	lui	a1, %hi(_ZTV1C)
	addi	a1, a1, %lo(_ZTV1C)
	addi	a2, a1, 8
	sw	a2, 0(a0)
	addi	a1, a1, 24
	sw	a1, 8(a0)
	li	a1, 3
	sw	a1, 16(a0)
.Ltmp153:
	lui	a1, %hi(_ZTI1C)
	addi	a1, a1, %lo(_ZTI1C)
	lui	a2, %hi(_ZN1CD2Ev)
	addi	a2, a2, %lo(_ZN1CD2Ev)
	call	__cxa_throw
.Ltmp154:
	j	.LBB5_438
.LBB5_435:
.Ltmp155:
	li	a2, 8
	mv	s0, a0
	bne	a1, a2, .LBB5_451
# %bb.436:
	mv	a0, s0
	call	__cxa_get_exception_ptr
	lw	s1, 4(a0)
	mv	a0, s0
	call	__cxa_begin_catch
	lui	a0, %hi(.L.str.33)
	addi	a0, a0, %lo(.L.str.33)
	mv	a1, s1
	call	printf
.Ltmp156:
	call	__cxa_end_catch
.Ltmp157:
# %bb.437:
	li	a0, 5
	sw	a0, 20(sp)
	li	a0, 4
	call	__cxa_allocate_exception
	addi	a1, sp, 20
	sw	a1, 0(a0)
.Ltmp159:
	lui	a1, %hi(_ZTIPi)
	addi	a1, a1, %lo(_ZTIPi)
	li	a2, 0
	call	__cxa_throw
.Ltmp160:
.LBB5_438:
.LBB5_439:
.Ltmp161:
	li	a2, 11
	mv	s0, a0
	bne	a1, a2, .LBB5_451
# %bb.440:
	mv	a0, s0
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lui	a0, %hi(.L.str.34)
	addi	a0, a0, %lo(.L.str.34)
	call	printf
	call	__cxa_end_catch
	call	_ZSt19uncaught_exceptionsv
	mv	a1, a0
	lui	a0, %hi(.L.str.35)
	addi	a0, a0, %lo(.L.str.35)
	call	printf
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	lui	a0, %hi(_ZZ4mainEN4$_228__invokeEv)
	addi	a0, a0, %lo(_ZZ4mainEN4$_228__invokeEv)
	call	_ZSt13set_terminatePFvvE
	call	_ZZ4mainENK4$_23clEv
.LBB5_441:
.Ltmp158:
	j	.LBB5_450
.LBB5_442:
.Ltmp152:
	j	.LBB5_450
.LBB5_443:
.Ltmp143:
	mv	s0, a0
	bne	a1, s2, .LBB5_446
# %bb.444:
	mv	a0, s0
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lw	a1, 8(a1)
	jalr	a1
	call	puts
.Ltmp144:
	call	__cxa_end_catch
.Ltmp145:
	j	.LBB5_433
.LBB5_445:
.Ltmp146:
	mv	s0, a0
.LBB5_446:
.Ltmp147:
	call	__cxa_end_catch
.Ltmp148:
	j	.LBB5_451
.LBB5_447:
.Ltmp149:
	call	__clang_call_terminate
.LBB5_448:
.Ltmp120:
	j	.LBB5_450
.LBB5_449:
.Ltmp126:
.LBB5_450:
	mv	s0, a0
.LBB5_451:
	lw	a0, 28(sp)
	beqz	a0, .LBB5_453
# %bb.452:
	addi	a0, sp, 28
	call	_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
.LBB5_453:
	mv	a0, s0
	call	_Unwind_Resume
.LBB5_454:
.Ltmp76:
	call	__clang_call_terminate
.Lfunc_end5:
	.size	main, .Lfunc_end5-main
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table5:
.Lexception4:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase1-.Lttbaseref1
.Lttbaseref1:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end4-.Lcst_begin4
.Lcst_begin4:
	.word	.Ltmp23-.Lfunc_begin4           # >> Call Site 1 <<
	.word	.Ltmp24-.Ltmp23                 #   Call between .Ltmp23 and .Ltmp24
	.word	.Ltmp25-.Lfunc_begin4           #     jumps to .Ltmp25
	.byte	9                               #   On action: 5
	.word	.Ltmp24-.Lfunc_begin4           # >> Call Site 2 <<
	.word	.Ltmp26-.Ltmp24                 #   Call between .Ltmp24 and .Ltmp26
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp26-.Lfunc_begin4           # >> Call Site 3 <<
	.word	.Ltmp27-.Ltmp26                 #   Call between .Ltmp26 and .Ltmp27
	.word	.Ltmp28-.Lfunc_begin4           #     jumps to .Ltmp28
	.byte	25                              #   On action: 13
	.word	.Ltmp27-.Lfunc_begin4           # >> Call Site 4 <<
	.word	.Ltmp29-.Ltmp27                 #   Call between .Ltmp27 and .Ltmp29
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp29-.Lfunc_begin4           # >> Call Site 5 <<
	.word	.Ltmp30-.Ltmp29                 #   Call between .Ltmp29 and .Ltmp30
	.word	.Ltmp31-.Lfunc_begin4           #     jumps to .Ltmp31
	.byte	25                              #   On action: 13
	.word	.Ltmp30-.Lfunc_begin4           # >> Call Site 6 <<
	.word	.Ltmp32-.Ltmp30                 #   Call between .Ltmp30 and .Ltmp32
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp32-.Lfunc_begin4           # >> Call Site 7 <<
	.word	.Ltmp33-.Ltmp32                 #   Call between .Ltmp32 and .Ltmp33
	.word	.Ltmp34-.Lfunc_begin4           #     jumps to .Ltmp34
	.byte	25                              #   On action: 13
	.word	.Ltmp33-.Lfunc_begin4           # >> Call Site 8 <<
	.word	.Ltmp35-.Ltmp33                 #   Call between .Ltmp33 and .Ltmp35
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp35-.Lfunc_begin4           # >> Call Site 9 <<
	.word	.Ltmp36-.Ltmp35                 #   Call between .Ltmp35 and .Ltmp36
	.word	.Ltmp37-.Lfunc_begin4           #     jumps to .Ltmp37
	.byte	25                              #   On action: 13
	.word	.Ltmp36-.Lfunc_begin4           # >> Call Site 10 <<
	.word	.Ltmp38-.Ltmp36                 #   Call between .Ltmp36 and .Ltmp38
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp38-.Lfunc_begin4           # >> Call Site 11 <<
	.word	.Ltmp39-.Ltmp38                 #   Call between .Ltmp38 and .Ltmp39
	.word	.Ltmp40-.Lfunc_begin4           #     jumps to .Ltmp40
	.byte	25                              #   On action: 13
	.word	.Ltmp39-.Lfunc_begin4           # >> Call Site 12 <<
	.word	.Ltmp41-.Ltmp39                 #   Call between .Ltmp39 and .Ltmp41
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp41-.Lfunc_begin4           # >> Call Site 13 <<
	.word	.Ltmp42-.Ltmp41                 #   Call between .Ltmp41 and .Ltmp42
	.word	.Ltmp43-.Lfunc_begin4           #     jumps to .Ltmp43
	.byte	25                              #   On action: 13
	.word	.Ltmp42-.Lfunc_begin4           # >> Call Site 14 <<
	.word	.Ltmp44-.Ltmp42                 #   Call between .Ltmp42 and .Ltmp44
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp44-.Lfunc_begin4           # >> Call Site 15 <<
	.word	.Ltmp45-.Ltmp44                 #   Call between .Ltmp44 and .Ltmp45
	.word	.Ltmp46-.Lfunc_begin4           #     jumps to .Ltmp46
	.byte	25                              #   On action: 13
	.word	.Ltmp45-.Lfunc_begin4           # >> Call Site 16 <<
	.word	.Ltmp47-.Ltmp45                 #   Call between .Ltmp45 and .Ltmp47
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp47-.Lfunc_begin4           # >> Call Site 17 <<
	.word	.Ltmp48-.Ltmp47                 #   Call between .Ltmp47 and .Ltmp48
	.word	.Ltmp49-.Lfunc_begin4           #     jumps to .Ltmp49
	.byte	25                              #   On action: 13
	.word	.Ltmp48-.Lfunc_begin4           # >> Call Site 18 <<
	.word	.Ltmp50-.Ltmp48                 #   Call between .Ltmp48 and .Ltmp50
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp50-.Lfunc_begin4           # >> Call Site 19 <<
	.word	.Ltmp51-.Ltmp50                 #   Call between .Ltmp50 and .Ltmp51
	.word	.Ltmp52-.Lfunc_begin4           #     jumps to .Ltmp52
	.byte	25                              #   On action: 13
	.word	.Ltmp51-.Lfunc_begin4           # >> Call Site 20 <<
	.word	.Ltmp53-.Ltmp51                 #   Call between .Ltmp51 and .Ltmp53
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp53-.Lfunc_begin4           # >> Call Site 21 <<
	.word	.Ltmp54-.Ltmp53                 #   Call between .Ltmp53 and .Ltmp54
	.word	.Ltmp55-.Lfunc_begin4           #     jumps to .Ltmp55
	.byte	25                              #   On action: 13
	.word	.Ltmp54-.Lfunc_begin4           # >> Call Site 22 <<
	.word	.Ltmp56-.Ltmp54                 #   Call between .Ltmp54 and .Ltmp56
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp56-.Lfunc_begin4           # >> Call Site 23 <<
	.word	.Ltmp57-.Ltmp56                 #   Call between .Ltmp56 and .Ltmp57
	.word	.Ltmp58-.Lfunc_begin4           #     jumps to .Ltmp58
	.byte	25                              #   On action: 13
	.word	.Ltmp57-.Lfunc_begin4           # >> Call Site 24 <<
	.word	.Ltmp59-.Ltmp57                 #   Call between .Ltmp57 and .Ltmp59
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp59-.Lfunc_begin4           # >> Call Site 25 <<
	.word	.Ltmp60-.Ltmp59                 #   Call between .Ltmp59 and .Ltmp60
	.word	.Ltmp61-.Lfunc_begin4           #     jumps to .Ltmp61
	.byte	25                              #   On action: 13
	.word	.Ltmp60-.Lfunc_begin4           # >> Call Site 26 <<
	.word	.Ltmp62-.Ltmp60                 #   Call between .Ltmp60 and .Ltmp62
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp62-.Lfunc_begin4           # >> Call Site 27 <<
	.word	.Ltmp63-.Ltmp62                 #   Call between .Ltmp62 and .Ltmp63
	.word	.Ltmp64-.Lfunc_begin4           #     jumps to .Ltmp64
	.byte	25                              #   On action: 13
	.word	.Ltmp63-.Lfunc_begin4           # >> Call Site 28 <<
	.word	.Ltmp65-.Ltmp63                 #   Call between .Ltmp63 and .Ltmp65
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp65-.Lfunc_begin4           # >> Call Site 29 <<
	.word	.Ltmp66-.Ltmp65                 #   Call between .Ltmp65 and .Ltmp66
	.word	.Ltmp67-.Lfunc_begin4           #     jumps to .Ltmp67
	.byte	25                              #   On action: 13
	.word	.Ltmp68-.Lfunc_begin4           # >> Call Site 30 <<
	.word	.Ltmp69-.Ltmp68                 #   Call between .Ltmp68 and .Ltmp69
	.word	.Ltmp70-.Lfunc_begin4           #     jumps to .Ltmp70
	.byte	25                              #   On action: 13
	.word	.Ltmp69-.Lfunc_begin4           # >> Call Site 31 <<
	.word	.Ltmp71-.Ltmp69                 #   Call between .Ltmp69 and .Ltmp71
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp71-.Lfunc_begin4           # >> Call Site 32 <<
	.word	.Ltmp72-.Ltmp71                 #   Call between .Ltmp71 and .Ltmp72
	.word	.Ltmp73-.Lfunc_begin4           #     jumps to .Ltmp73
	.byte	25                              #   On action: 13
	.word	.Ltmp74-.Lfunc_begin4           # >> Call Site 33 <<
	.word	.Ltmp75-.Ltmp74                 #   Call between .Ltmp74 and .Ltmp75
	.word	.Ltmp76-.Lfunc_begin4           #     jumps to .Ltmp76
	.byte	11                              #   On action: 6
	.word	.Ltmp75-.Lfunc_begin4           # >> Call Site 34 <<
	.word	.Ltmp77-.Ltmp75                 #   Call between .Ltmp75 and .Ltmp77
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp77-.Lfunc_begin4           # >> Call Site 35 <<
	.word	.Ltmp78-.Ltmp77                 #   Call between .Ltmp77 and .Ltmp78
	.word	.Ltmp79-.Lfunc_begin4           #     jumps to .Ltmp79
	.byte	37                              #   On action: 19
	.word	.Ltmp78-.Lfunc_begin4           # >> Call Site 36 <<
	.word	.Ltmp80-.Ltmp78                 #   Call between .Ltmp78 and .Ltmp80
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp80-.Lfunc_begin4           # >> Call Site 37 <<
	.word	.Ltmp81-.Ltmp80                 #   Call between .Ltmp80 and .Ltmp81
	.word	.Ltmp82-.Lfunc_begin4           #     jumps to .Ltmp82
	.byte	25                              #   On action: 13
	.word	.Ltmp81-.Lfunc_begin4           # >> Call Site 38 <<
	.word	.Ltmp83-.Ltmp81                 #   Call between .Ltmp81 and .Ltmp83
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp83-.Lfunc_begin4           # >> Call Site 39 <<
	.word	.Ltmp84-.Ltmp83                 #   Call between .Ltmp83 and .Ltmp84
	.word	.Ltmp85-.Lfunc_begin4           #     jumps to .Ltmp85
	.byte	37                              #   On action: 19
	.word	.Ltmp84-.Lfunc_begin4           # >> Call Site 40 <<
	.word	.Ltmp86-.Ltmp84                 #   Call between .Ltmp84 and .Ltmp86
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp86-.Lfunc_begin4           # >> Call Site 41 <<
	.word	.Ltmp87-.Ltmp86                 #   Call between .Ltmp86 and .Ltmp87
	.word	.Ltmp88-.Lfunc_begin4           #     jumps to .Ltmp88
	.byte	37                              #   On action: 19
	.word	.Ltmp87-.Lfunc_begin4           # >> Call Site 42 <<
	.word	.Ltmp89-.Ltmp87                 #   Call between .Ltmp87 and .Ltmp89
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp89-.Lfunc_begin4           # >> Call Site 43 <<
	.word	.Ltmp90-.Ltmp89                 #   Call between .Ltmp89 and .Ltmp90
	.word	.Ltmp91-.Lfunc_begin4           #     jumps to .Ltmp91
	.byte	25                              #   On action: 13
	.word	.Ltmp90-.Lfunc_begin4           # >> Call Site 44 <<
	.word	.Ltmp92-.Ltmp90                 #   Call between .Ltmp90 and .Ltmp92
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp92-.Lfunc_begin4           # >> Call Site 45 <<
	.word	.Ltmp93-.Ltmp92                 #   Call between .Ltmp92 and .Ltmp93
	.word	.Ltmp94-.Lfunc_begin4           #     jumps to .Ltmp94
	.byte	27                              #   On action: 14
	.word	.Ltmp93-.Lfunc_begin4           # >> Call Site 46 <<
	.word	.Ltmp95-.Ltmp93                 #   Call between .Ltmp93 and .Ltmp95
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp95-.Lfunc_begin4           # >> Call Site 47 <<
	.word	.Ltmp96-.Ltmp95                 #   Call between .Ltmp95 and .Ltmp96
	.word	.Ltmp97-.Lfunc_begin4           #     jumps to .Ltmp97
	.byte	25                              #   On action: 13
	.word	.Ltmp98-.Lfunc_begin4           # >> Call Site 48 <<
	.word	.Ltmp99-.Ltmp98                 #   Call between .Ltmp98 and .Ltmp99
	.word	.Ltmp100-.Lfunc_begin4          #     jumps to .Ltmp100
	.byte	11                              #   On action: 6
	.word	.Ltmp99-.Lfunc_begin4           # >> Call Site 49 <<
	.word	.Ltmp101-.Ltmp99                #   Call between .Ltmp99 and .Ltmp101
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp101-.Lfunc_begin4          # >> Call Site 50 <<
	.word	.Ltmp102-.Ltmp101               #   Call between .Ltmp101 and .Ltmp102
	.word	.Ltmp103-.Lfunc_begin4          #     jumps to .Ltmp103
	.byte	25                              #   On action: 13
	.word	.Ltmp102-.Lfunc_begin4          # >> Call Site 51 <<
	.word	.Ltmp104-.Ltmp102               #   Call between .Ltmp102 and .Ltmp104
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp104-.Lfunc_begin4          # >> Call Site 52 <<
	.word	.Ltmp105-.Ltmp104               #   Call between .Ltmp104 and .Ltmp105
	.word	.Ltmp106-.Lfunc_begin4          #     jumps to .Ltmp106
	.byte	25                              #   On action: 13
	.word	.Ltmp105-.Lfunc_begin4          # >> Call Site 53 <<
	.word	.Ltmp107-.Ltmp105               #   Call between .Ltmp105 and .Ltmp107
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp107-.Lfunc_begin4          # >> Call Site 54 <<
	.word	.Ltmp108-.Ltmp107               #   Call between .Ltmp107 and .Ltmp108
	.word	.Ltmp109-.Lfunc_begin4          #     jumps to .Ltmp109
	.byte	11                              #   On action: 6
	.word	.Ltmp110-.Lfunc_begin4          # >> Call Site 55 <<
	.word	.Ltmp111-.Ltmp110               #   Call between .Ltmp110 and .Ltmp111
	.word	.Ltmp112-.Lfunc_begin4          #     jumps to .Ltmp112
	.byte	11                              #   On action: 6
	.word	.Ltmp111-.Lfunc_begin4          # >> Call Site 56 <<
	.word	.Ltmp113-.Ltmp111               #   Call between .Ltmp111 and .Ltmp113
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp113-.Lfunc_begin4          # >> Call Site 57 <<
	.word	.Ltmp114-.Ltmp113               #   Call between .Ltmp113 and .Ltmp114
	.word	.Ltmp126-.Lfunc_begin4          #     jumps to .Ltmp126
	.byte	0                               #   On action: cleanup
	.word	.Ltmp115-.Lfunc_begin4          # >> Call Site 58 <<
	.word	.Ltmp116-.Ltmp115               #   Call between .Ltmp115 and .Ltmp116
	.word	.Ltmp117-.Lfunc_begin4          #     jumps to .Ltmp117
	.byte	25                              #   On action: 13
	.word	.Ltmp116-.Lfunc_begin4          # >> Call Site 59 <<
	.word	.Ltmp118-.Ltmp116               #   Call between .Ltmp116 and .Ltmp118
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp118-.Lfunc_begin4          # >> Call Site 60 <<
	.word	.Ltmp119-.Ltmp118               #   Call between .Ltmp118 and .Ltmp119
	.word	.Ltmp120-.Lfunc_begin4          #     jumps to .Ltmp120
	.byte	0                               #   On action: cleanup
	.word	.Ltmp119-.Lfunc_begin4          # >> Call Site 61 <<
	.word	.Ltmp121-.Ltmp119               #   Call between .Ltmp119 and .Ltmp121
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp121-.Lfunc_begin4          # >> Call Site 62 <<
	.word	.Ltmp122-.Ltmp121               #   Call between .Ltmp121 and .Ltmp122
	.word	.Ltmp123-.Lfunc_begin4          #     jumps to .Ltmp123
	.byte	25                              #   On action: 13
	.word	.Ltmp122-.Lfunc_begin4          # >> Call Site 63 <<
	.word	.Ltmp124-.Ltmp122               #   Call between .Ltmp122 and .Ltmp124
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp124-.Lfunc_begin4          # >> Call Site 64 <<
	.word	.Ltmp125-.Ltmp124               #   Call between .Ltmp124 and .Ltmp125
	.word	.Ltmp126-.Lfunc_begin4          #     jumps to .Ltmp126
	.byte	0                               #   On action: cleanup
	.word	.Ltmp125-.Lfunc_begin4          # >> Call Site 65 <<
	.word	.Ltmp127-.Ltmp125               #   Call between .Ltmp125 and .Ltmp127
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp127-.Lfunc_begin4          # >> Call Site 66 <<
	.word	.Ltmp128-.Ltmp127               #   Call between .Ltmp127 and .Ltmp128
	.word	.Ltmp129-.Lfunc_begin4          #     jumps to .Ltmp129
	.byte	11                              #   On action: 6
	.word	.Ltmp130-.Lfunc_begin4          # >> Call Site 67 <<
	.word	.Ltmp131-.Ltmp130               #   Call between .Ltmp130 and .Ltmp131
	.word	.Ltmp132-.Lfunc_begin4          #     jumps to .Ltmp132
	.byte	11                              #   On action: 6
	.word	.Ltmp131-.Lfunc_begin4          # >> Call Site 68 <<
	.word	.Ltmp133-.Ltmp131               #   Call between .Ltmp131 and .Ltmp133
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp133-.Lfunc_begin4          # >> Call Site 69 <<
	.word	.Ltmp134-.Ltmp133               #   Call between .Ltmp133 and .Ltmp134
	.word	.Ltmp135-.Lfunc_begin4          #     jumps to .Ltmp135
	.byte	3                               #   On action: 2
	.word	.Ltmp136-.Lfunc_begin4          # >> Call Site 70 <<
	.word	.Ltmp137-.Ltmp136               #   Call between .Ltmp136 and .Ltmp137
	.word	.Ltmp138-.Lfunc_begin4          #     jumps to .Ltmp138
	.byte	3                               #   On action: 2
	.word	.Ltmp139-.Lfunc_begin4          # >> Call Site 71 <<
	.word	.Ltmp140-.Ltmp139               #   Call between .Ltmp139 and .Ltmp140
	.word	.Ltmp149-.Lfunc_begin4          #     jumps to .Ltmp149
	.byte	11                              #   On action: 6
	.word	.Ltmp140-.Lfunc_begin4          # >> Call Site 72 <<
	.word	.Ltmp141-.Ltmp140               #   Call between .Ltmp140 and .Ltmp141
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp141-.Lfunc_begin4          # >> Call Site 73 <<
	.word	.Ltmp142-.Ltmp141               #   Call between .Ltmp141 and .Ltmp142
	.word	.Ltmp143-.Lfunc_begin4          #     jumps to .Ltmp143
	.byte	3                               #   On action: 2
	.word	.Ltmp150-.Lfunc_begin4          # >> Call Site 74 <<
	.word	.Ltmp151-.Ltmp150               #   Call between .Ltmp150 and .Ltmp151
	.word	.Ltmp152-.Lfunc_begin4          #     jumps to .Ltmp152
	.byte	0                               #   On action: cleanup
	.word	.Ltmp151-.Lfunc_begin4          # >> Call Site 75 <<
	.word	.Ltmp153-.Ltmp151               #   Call between .Ltmp151 and .Ltmp153
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp153-.Lfunc_begin4          # >> Call Site 76 <<
	.word	.Ltmp154-.Ltmp153               #   Call between .Ltmp153 and .Ltmp154
	.word	.Ltmp155-.Lfunc_begin4          #     jumps to .Ltmp155
	.byte	5                               #   On action: 3
	.word	.Ltmp154-.Lfunc_begin4          # >> Call Site 77 <<
	.word	.Ltmp156-.Ltmp154               #   Call between .Ltmp154 and .Ltmp156
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp156-.Lfunc_begin4          # >> Call Site 78 <<
	.word	.Ltmp157-.Ltmp156               #   Call between .Ltmp156 and .Ltmp157
	.word	.Ltmp158-.Lfunc_begin4          #     jumps to .Ltmp158
	.byte	0                               #   On action: cleanup
	.word	.Ltmp157-.Lfunc_begin4          # >> Call Site 79 <<
	.word	.Ltmp159-.Ltmp157               #   Call between .Ltmp157 and .Ltmp159
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp159-.Lfunc_begin4          # >> Call Site 80 <<
	.word	.Ltmp160-.Ltmp159               #   Call between .Ltmp159 and .Ltmp160
	.word	.Ltmp161-.Lfunc_begin4          #     jumps to .Ltmp161
	.byte	7                               #   On action: 4
	.word	.Ltmp160-.Lfunc_begin4          # >> Call Site 81 <<
	.word	.Ltmp144-.Ltmp160               #   Call between .Ltmp160 and .Ltmp144
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp144-.Lfunc_begin4          # >> Call Site 82 <<
	.word	.Ltmp145-.Ltmp144               #   Call between .Ltmp144 and .Ltmp145
	.word	.Ltmp146-.Lfunc_begin4          #     jumps to .Ltmp146
	.byte	0                               #   On action: cleanup
	.word	.Ltmp147-.Lfunc_begin4          # >> Call Site 83 <<
	.word	.Ltmp148-.Ltmp147               #   Call between .Ltmp147 and .Ltmp148
	.word	.Ltmp149-.Lfunc_begin4          #     jumps to .Ltmp149
	.byte	11                              #   On action: 6
	.word	.Ltmp148-.Lfunc_begin4          # >> Call Site 84 <<
	.word	.Lfunc_end5-.Ltmp148            #   Call between .Ltmp148 and .Lfunc_end5
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end4:
	.byte	0                               # >> Action Record 1 <<
                                        #   Cleanup
	.byte	0                               #   No further actions
	.byte	3                               # >> Action Record 2 <<
                                        #   Catch TypeInfo 3
	.byte	125                             #   Continue to action 1
	.byte	8                               # >> Action Record 3 <<
                                        #   Catch TypeInfo 8
	.byte	123                             #   Continue to action 1
	.byte	11                              # >> Action Record 4 <<
                                        #   Catch TypeInfo 11
	.byte	121                             #   Continue to action 1
	.byte	1                               # >> Action Record 5 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.byte	2                               # >> Action Record 6 <<
                                        #   Catch TypeInfo 2
	.byte	0                               #   No further actions
	.byte	3                               # >> Action Record 7 <<
                                        #   Catch TypeInfo 3
	.byte	125                             #   Continue to action 6
	.byte	4                               # >> Action Record 8 <<
                                        #   Catch TypeInfo 4
	.byte	125                             #   Continue to action 7
	.byte	5                               # >> Action Record 9 <<
                                        #   Catch TypeInfo 5
	.byte	125                             #   Continue to action 8
	.byte	6                               # >> Action Record 10 <<
                                        #   Catch TypeInfo 6
	.byte	125                             #   Continue to action 9
	.byte	7                               # >> Action Record 11 <<
                                        #   Catch TypeInfo 7
	.byte	125                             #   Continue to action 10
	.byte	8                               # >> Action Record 12 <<
                                        #   Catch TypeInfo 8
	.byte	125                             #   Continue to action 11
	.byte	9                               # >> Action Record 13 <<
                                        #   Catch TypeInfo 9
	.byte	125                             #   Continue to action 12
	.byte	10                              # >> Action Record 14 <<
                                        #   Catch TypeInfo 10
	.byte	125                             #   Continue to action 13
	.byte	6                               # >> Action Record 15 <<
                                        #   Catch TypeInfo 6
	.byte	113                             #   Continue to action 8
	.byte	7                               # >> Action Record 16 <<
                                        #   Catch TypeInfo 7
	.byte	125                             #   Continue to action 15
	.byte	8                               # >> Action Record 17 <<
                                        #   Catch TypeInfo 8
	.byte	125                             #   Continue to action 16
	.byte	9                               # >> Action Record 18 <<
                                        #   Catch TypeInfo 9
	.byte	125                             #   Continue to action 17
	.byte	5                               # >> Action Record 19 <<
                                        #   Catch TypeInfo 5
	.byte	125                             #   Continue to action 18
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
.Ltmp172:                               # TypeInfo 11
	.word	.L_ZTIPKi.DW.stub-.Ltmp172
.Ltmp173:                               # TypeInfo 10
	.word	.L_ZTISt9bad_alloc.DW.stub-.Ltmp173
.Ltmp174:                               # TypeInfo 9
	.word	.L_ZTI1B.DW.stub-.Ltmp174
.Ltmp175:                               # TypeInfo 8
	.word	.L_ZTI1A.DW.stub-.Ltmp175
.Ltmp176:                               # TypeInfo 7
	.word	.L_ZTIPKv.DW.stub-.Ltmp176
.Ltmp177:                               # TypeInfo 6
	.word	.L_ZTIl.DW.stub-.Ltmp177
.Ltmp178:                               # TypeInfo 5
	.word	.L_ZTIi.DW.stub-.Ltmp178
.Ltmp179:                               # TypeInfo 4
	.word	.L_ZTId.DW.stub-.Ltmp179
.Ltmp180:                               # TypeInfo 3
	.word	.L_ZTISt9exception.DW.stub-.Ltmp180
	.word	0                               # TypeInfo 2
.Ltmp181:                               # TypeInfo 1
	.word	.L_ZTI5Fault.DW.stub-.Ltmp181
.Lttbase1:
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
	.section	.text._ZSt17throw_with_nestedISt13runtime_errorEvOT_,"axG",@progbits,_ZSt17throw_with_nestedISt13runtime_errorEvOT_,comdat
	.weak	_ZSt17throw_with_nestedISt13runtime_errorEvOT_ # -- Begin function _ZSt17throw_with_nestedISt13runtime_errorEvOT_
	.p2align	1
	.type	_ZSt17throw_with_nestedISt13runtime_errorEvOT_,@function
_ZSt17throw_with_nestedISt13runtime_errorEvOT_: # @_ZSt17throw_with_nestedISt13runtime_errorEvOT_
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
	mv	s0, a0
	li	a0, 16
	call	__cxa_allocate_exception
	mv	s1, a0
	mv	a1, s0
	call	_ZNSt17_Nested_exceptionISt13runtime_errorEC2EOS0_
	lui	a0, %hi(_ZTISt17_Nested_exceptionISt13runtime_errorE)
	addi	a1, a0, %lo(_ZTISt17_Nested_exceptionISt13runtime_errorE)
	lui	a0, %hi(_ZNSt17_Nested_exceptionISt13runtime_errorED2Ev)
	addi	a2, a0, %lo(_ZNSt17_Nested_exceptionISt13runtime_errorED2Ev)
	mv	a0, s1
	call	__cxa_throw
.Lfunc_end7:
	.size	_ZSt17throw_with_nestedISt13runtime_errorEvOT_, .Lfunc_end7-_ZSt17throw_with_nestedISt13runtime_errorEvOT_
	.cfi_endproc
                                        # -- End function
	.section	.text._ZSt17rethrow_if_nestedISt9exceptionEvRKT_,"axG",@progbits,_ZSt17rethrow_if_nestedISt9exceptionEvRKT_,comdat
	.weak	_ZSt17rethrow_if_nestedISt9exceptionEvRKT_ # -- Begin function _ZSt17rethrow_if_nestedISt9exceptionEvRKT_
	.p2align	1
	.type	_ZSt17rethrow_if_nestedISt9exceptionEvRKT_,@function
_ZSt17rethrow_if_nestedISt9exceptionEvRKT_: # @_ZSt17rethrow_if_nestedISt9exceptionEvRKT_
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	lui	a1, %hi(_ZTISt9exception)
	addi	a1, a1, %lo(_ZTISt9exception)
	lui	a2, %hi(_ZTISt16nested_exception)
	addi	a2, a2, %lo(_ZTISt16nested_exception)
	li	a3, -2
	call	__dynamic_cast
	bnez	a0, .LBB8_2
# %bb.1:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB8_2:
	call	_ZNKSt16nested_exception14rethrow_nestedEv
.Lfunc_end8:
	.size	_ZSt17rethrow_if_nestedISt9exceptionEvRKT_, .Lfunc_end8-_ZSt17rethrow_if_nestedISt9exceptionEvRKT_
	.cfi_endproc
                                        # -- End function
	.section	.text._ZN1CD2Ev,"axG",@progbits,_ZN1CD2Ev,comdat
	.weak	_ZN1CD2Ev                       # -- Begin function _ZN1CD2Ev
	.p2align	1
	.type	_ZN1CD2Ev,@function
_ZN1CD2Ev:                              # @_ZN1CD2Ev
# %bb.0:
	ret
.Lfunc_end9:
	.size	_ZN1CD2Ev, .Lfunc_end9-_ZN1CD2Ev
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZZ4mainENK4$_23clEv
	.type	_ZZ4mainENK4$_23clEv,@function
_ZZ4mainENK4$_23clEv:                   # @"_ZZ4mainENK4$_23clEv"
.Lfunc_begin5:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception5
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	lui	a0, %hi(.L.str.36)
	addi	a0, a0, %lo(.L.str.36)
	lui	a1, %hi(.L.str.39)
	addi	a1, a1, %lo(.L.str.39)
	call	printf
	li	a0, 4
	call	__cxa_allocate_exception
	li	a1, 1
	sw	a1, 0(a0)
.Ltmp162:
	lui	a1, %hi(_ZTIi)
	addi	a1, a1, %lo(_ZTIi)
	li	a2, 0
	call	__cxa_throw
.Ltmp163:
# %bb.1:
.LBB10_2:
.Ltmp164:
	call	__clang_call_terminate
.Lfunc_end10:
	.size	_ZZ4mainENK4$_23clEv, .Lfunc_end10-_ZZ4mainENK4$_23clEv
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table10:
.Lexception5:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase2-.Lttbaseref2
.Lttbaseref2:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end5-.Lcst_begin5
.Lcst_begin5:
	.word	.Lfunc_begin5-.Lfunc_begin5     # >> Call Site 1 <<
	.word	.Ltmp162-.Lfunc_begin5          #   Call between .Lfunc_begin5 and .Ltmp162
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp162-.Lfunc_begin5          # >> Call Site 2 <<
	.word	.Ltmp163-.Ltmp162               #   Call between .Ltmp162 and .Ltmp163
	.word	.Ltmp164-.Lfunc_begin5          #     jumps to .Ltmp164
	.byte	1                               #   On action: 1
.Lcst_end5:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase2:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZN5WorseD0Ev,"axG",@progbits,_ZN5WorseD0Ev,comdat
	.weak	_ZN5WorseD0Ev                   # -- Begin function _ZN5WorseD0Ev
	.p2align	1
	.type	_ZN5WorseD0Ev,@function
_ZN5WorseD0Ev:                          # @_ZN5WorseD0Ev
# %bb.0:
	tail	_ZdlPv
.Lfunc_end11:
	.size	_ZN5WorseD0Ev, .Lfunc_end11-_ZN5WorseD0Ev
                                        # -- End function
	.section	.text._ZN1CD0Ev,"axG",@progbits,_ZN1CD0Ev,comdat
	.weak	_ZN1CD0Ev                       # -- Begin function _ZN1CD0Ev
	.p2align	1
	.type	_ZN1CD0Ev,@function
_ZN1CD0Ev:                              # @_ZN1CD0Ev
# %bb.0:
	tail	_ZdlPv
.Lfunc_end12:
	.size	_ZN1CD0Ev, .Lfunc_end12-_ZN1CD0Ev
                                        # -- End function
	.section	.text._ZThn8_N1CD1Ev,"axG",@progbits,_ZThn8_N1CD1Ev,comdat
	.weak	_ZThn8_N1CD1Ev                  # -- Begin function _ZThn8_N1CD1Ev
	.p2align	1
	.type	_ZThn8_N1CD1Ev,@function
_ZThn8_N1CD1Ev:                         # @_ZThn8_N1CD1Ev
# %bb.0:
	ret
.Lfunc_end13:
	.size	_ZThn8_N1CD1Ev, .Lfunc_end13-_ZThn8_N1CD1Ev
                                        # -- End function
	.section	.text._ZThn8_N1CD0Ev,"axG",@progbits,_ZThn8_N1CD0Ev,comdat
	.weak	_ZThn8_N1CD0Ev                  # -- Begin function _ZThn8_N1CD0Ev
	.p2align	1
	.type	_ZThn8_N1CD0Ev,@function
_ZThn8_N1CD0Ev:                         # @_ZThn8_N1CD0Ev
# %bb.0:
	addi	a0, a0, -8
	tail	_ZdlPv
.Lfunc_end14:
	.size	_ZThn8_N1CD0Ev, .Lfunc_end14-_ZThn8_N1CD0Ev
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZZ4mainEN4$_228__invokeEv
	.type	_ZZ4mainEN4$_228__invokeEv,@function
_ZZ4mainEN4$_228__invokeEv:             # @"_ZZ4mainEN4$_228__invokeEv"
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	lui	a0, %hi(.Lstr)
	addi	a0, a0, %lo(.Lstr)
	call	puts
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	li	a0, 3
	call	_Exit
.Lfunc_end15:
	.size	_ZZ4mainEN4$_228__invokeEv, .Lfunc_end15-_ZZ4mainEN4$_228__invokeEv
                                        # -- End function
	.section	.text._ZN1DD1Ev,"axG",@progbits,_ZN1DD1Ev,comdat
	.weak	_ZN1DD1Ev                       # -- Begin function _ZN1DD1Ev
	.p2align	1
	.type	_ZN1DD1Ev,@function
_ZN1DD1Ev:                              # @_ZN1DD1Ev
# %bb.0:
	ret
.Lfunc_end16:
	.size	_ZN1DD1Ev, .Lfunc_end16-_ZN1DD1Ev
                                        # -- End function
	.section	.text._ZN1DD0Ev,"axG",@progbits,_ZN1DD0Ev,comdat
	.weak	_ZN1DD0Ev                       # -- Begin function _ZN1DD0Ev
	.p2align	1
	.type	_ZN1DD0Ev,@function
_ZN1DD0Ev:                              # @_ZN1DD0Ev
# %bb.0:
	tail	_ZdlPv
.Lfunc_end17:
	.size	_ZN1DD0Ev, .Lfunc_end17-_ZN1DD0Ev
                                        # -- End function
	.section	.text._ZThn8_N1DD1Ev,"axG",@progbits,_ZThn8_N1DD1Ev,comdat
	.weak	_ZThn8_N1DD1Ev                  # -- Begin function _ZThn8_N1DD1Ev
	.p2align	1
	.type	_ZThn8_N1DD1Ev,@function
_ZThn8_N1DD1Ev:                         # @_ZThn8_N1DD1Ev
# %bb.0:
	ret
.Lfunc_end18:
	.size	_ZThn8_N1DD1Ev, .Lfunc_end18-_ZThn8_N1DD1Ev
                                        # -- End function
	.section	.text._ZThn8_N1DD0Ev,"axG",@progbits,_ZThn8_N1DD0Ev,comdat
	.weak	_ZThn8_N1DD0Ev                  # -- Begin function _ZThn8_N1DD0Ev
	.p2align	1
	.type	_ZThn8_N1DD0Ev,@function
_ZThn8_N1DD0Ev:                         # @_ZThn8_N1DD0Ev
# %bb.0:
	addi	a0, a0, -8
	tail	_ZdlPv
.Lfunc_end19:
	.size	_ZThn8_N1DD0Ev, .Lfunc_end19-_ZThn8_N1DD0Ev
                                        # -- End function
	.section	.text._ZTv0_n12_N1DD1Ev,"axG",@progbits,_ZTv0_n12_N1DD1Ev,comdat
	.weak	_ZTv0_n12_N1DD1Ev               # -- Begin function _ZTv0_n12_N1DD1Ev
	.p2align	1
	.type	_ZTv0_n12_N1DD1Ev,@function
_ZTv0_n12_N1DD1Ev:                      # @_ZTv0_n12_N1DD1Ev
# %bb.0:
	ret
.Lfunc_end20:
	.size	_ZTv0_n12_N1DD1Ev, .Lfunc_end20-_ZTv0_n12_N1DD1Ev
                                        # -- End function
	.section	.text._ZTv0_n12_N1DD0Ev,"axG",@progbits,_ZTv0_n12_N1DD0Ev,comdat
	.weak	_ZTv0_n12_N1DD0Ev               # -- Begin function _ZTv0_n12_N1DD0Ev
	.p2align	1
	.type	_ZTv0_n12_N1DD0Ev,@function
_ZTv0_n12_N1DD0Ev:                      # @_ZTv0_n12_N1DD0Ev
# %bb.0:
	lw	a1, 0(a0)
	lw	a1, -12(a1)
	add	a0, a0, a1
	tail	_ZdlPv
.Lfunc_end21:
	.size	_ZTv0_n12_N1DD0Ev, .Lfunc_end21-_ZTv0_n12_N1DD0Ev
                                        # -- End function
	.section	.text._ZN1PD0Ev,"axG",@progbits,_ZN1PD0Ev,comdat
	.weak	_ZN1PD0Ev                       # -- Begin function _ZN1PD0Ev
	.p2align	1
	.type	_ZN1PD0Ev,@function
_ZN1PD0Ev:                              # @_ZN1PD0Ev
# %bb.0:
	tail	_ZdlPv
.Lfunc_end22:
	.size	_ZN1PD0Ev, .Lfunc_end22-_ZN1PD0Ev
                                        # -- End function
	.section	.text._ZN3AmbD2Ev,"axG",@progbits,_ZN3AmbD2Ev,comdat
	.weak	_ZN3AmbD2Ev                     # -- Begin function _ZN3AmbD2Ev
	.p2align	1
	.type	_ZN3AmbD2Ev,@function
_ZN3AmbD2Ev:                            # @_ZN3AmbD2Ev
# %bb.0:
	ret
.Lfunc_end23:
	.size	_ZN3AmbD2Ev, .Lfunc_end23-_ZN3AmbD2Ev
                                        # -- End function
	.section	.text._ZN3AmbD0Ev,"axG",@progbits,_ZN3AmbD0Ev,comdat
	.weak	_ZN3AmbD0Ev                     # -- Begin function _ZN3AmbD0Ev
	.p2align	1
	.type	_ZN3AmbD0Ev,@function
_ZN3AmbD0Ev:                            # @_ZN3AmbD0Ev
# %bb.0:
	tail	_ZdlPv
.Lfunc_end24:
	.size	_ZN3AmbD0Ev, .Lfunc_end24-_ZN3AmbD0Ev
                                        # -- End function
	.section	.text._ZThn8_N3AmbD1Ev,"axG",@progbits,_ZThn8_N3AmbD1Ev,comdat
	.weak	_ZThn8_N3AmbD1Ev                # -- Begin function _ZThn8_N3AmbD1Ev
	.p2align	1
	.type	_ZThn8_N3AmbD1Ev,@function
_ZThn8_N3AmbD1Ev:                       # @_ZThn8_N3AmbD1Ev
# %bb.0:
	ret
.Lfunc_end25:
	.size	_ZThn8_N3AmbD1Ev, .Lfunc_end25-_ZThn8_N3AmbD1Ev
                                        # -- End function
	.section	.text._ZThn8_N3AmbD0Ev,"axG",@progbits,_ZThn8_N3AmbD0Ev,comdat
	.weak	_ZThn8_N3AmbD0Ev                # -- Begin function _ZThn8_N3AmbD0Ev
	.p2align	1
	.type	_ZThn8_N3AmbD0Ev,@function
_ZThn8_N3AmbD0Ev:                       # @_ZThn8_N3AmbD0Ev
# %bb.0:
	addi	a0, a0, -8
	tail	_ZdlPv
.Lfunc_end26:
	.size	_ZThn8_N3AmbD0Ev, .Lfunc_end26-_ZThn8_N3AmbD0Ev
                                        # -- End function
	.section	.text._ZN1AD2Ev,"axG",@progbits,_ZN1AD2Ev,comdat
	.weak	_ZN1AD2Ev                       # -- Begin function _ZN1AD2Ev
	.p2align	1
	.type	_ZN1AD2Ev,@function
_ZN1AD2Ev:                              # @_ZN1AD2Ev
# %bb.0:
	ret
.Lfunc_end27:
	.size	_ZN1AD2Ev, .Lfunc_end27-_ZN1AD2Ev
                                        # -- End function
	.section	.text._ZN4DtorD2Ev,"axG",@progbits,_ZN4DtorD2Ev,comdat
	.weak	_ZN4DtorD2Ev                    # -- Begin function _ZN4DtorD2Ev
	.p2align	1
	.type	_ZN4DtorD2Ev,@function
_ZN4DtorD2Ev:                           # @_ZN4DtorD2Ev
.Lfunc_begin6:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception6
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	call	_ZSt19uncaught_exceptionsv
	mv	a1, a0
	lui	a0, %hi(.L.str.54)
	addi	a0, a0, %lo(.L.str.54)
	call	printf
	li	a0, 4
	call	__cxa_allocate_exception
	li	a1, 3
	sw	a1, 0(a0)
.Ltmp165:
	lui	a1, %hi(_ZTIi)
	addi	a1, a1, %lo(_ZTIi)
	li	a2, 0
	call	__cxa_throw
.Ltmp166:
# %bb.1:
.LBB28_2:
.Ltmp167:
	call	__cxa_begin_catch
	lw	a1, 0(a0)
	lui	a0, %hi(.L.str.55)
	addi	a0, a0, %lo(.L.str.55)
	call	printf
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	__cxa_end_catch
.Lfunc_end28:
	.size	_ZN4DtorD2Ev, .Lfunc_end28-_ZN4DtorD2Ev
	.cfi_endproc
	.section	.gcc_except_table._ZN4DtorD2Ev,"aG",@progbits,_ZN4DtorD2Ev,comdat
	.p2align	2, 0x0
GCC_except_table28:
.Lexception6:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase3-.Lttbaseref3
.Lttbaseref3:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end6-.Lcst_begin6
.Lcst_begin6:
	.word	.Lfunc_begin6-.Lfunc_begin6     # >> Call Site 1 <<
	.word	.Ltmp165-.Lfunc_begin6          #   Call between .Lfunc_begin6 and .Ltmp165
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp165-.Lfunc_begin6          # >> Call Site 2 <<
	.word	.Ltmp166-.Ltmp165               #   Call between .Ltmp165 and .Ltmp166
	.word	.Ltmp167-.Lfunc_begin6          #     jumps to .Ltmp167
	.byte	1                               #   On action: 1
	.word	.Ltmp166-.Lfunc_begin6          # >> Call Site 3 <<
	.word	.Lfunc_end28-.Ltmp166           #   Call between .Ltmp166 and .Lfunc_end28
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end6:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
.Ltmp182:                               # TypeInfo 1
	.word	.L_ZTIi.DW.stub-.Ltmp182
.Lttbase3:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt15__exception_ptr12__dest_thunkIiEEvPv,"axG",@progbits,_ZNSt15__exception_ptr12__dest_thunkIiEEvPv,comdat
	.weak	_ZNSt15__exception_ptr12__dest_thunkIiEEvPv # -- Begin function _ZNSt15__exception_ptr12__dest_thunkIiEEvPv
	.p2align	1
	.type	_ZNSt15__exception_ptr12__dest_thunkIiEEvPv,@function
_ZNSt15__exception_ptr12__dest_thunkIiEEvPv: # @_ZNSt15__exception_ptr12__dest_thunkIiEEvPv
# %bb.0:
	ret
.Lfunc_end29:
	.size	_ZNSt15__exception_ptr12__dest_thunkIiEEvPv, .Lfunc_end29-_ZNSt15__exception_ptr12__dest_thunkIiEEvPv
                                        # -- End function
	.section	.text._ZNSt17_Nested_exceptionISt13runtime_errorEC2EOS0_,"axG",@progbits,_ZNSt17_Nested_exceptionISt13runtime_errorEC2EOS0_,comdat
	.weak	_ZNSt17_Nested_exceptionISt13runtime_errorEC2EOS0_ # -- Begin function _ZNSt17_Nested_exceptionISt13runtime_errorEC2EOS0_
	.p2align	1
	.type	_ZNSt17_Nested_exceptionISt13runtime_errorEC2EOS0_,@function
_ZNSt17_Nested_exceptionISt13runtime_errorEC2EOS0_: # @_ZNSt17_Nested_exceptionISt13runtime_errorEC2EOS0_
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	mv	s0, a0
	call	_ZNSt13runtime_errorC2EOS_
	lui	a0, %hi(_ZTVSt16nested_exception+8)
	addi	a0, a0, %lo(_ZTVSt16nested_exception+8)
	sw	a0, 8(s0)
	addi	a0, s0, 12
	call	_ZSt17current_exceptionv
	lui	a0, %hi(_ZTVSt17_Nested_exceptionISt13runtime_errorE)
	addi	a0, a0, %lo(_ZTVSt17_Nested_exceptionISt13runtime_errorE)
	addi	a1, a0, 8
	sw	a1, 0(s0)
	addi	a0, a0, 28
	sw	a0, 8(s0)
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end30:
	.size	_ZNSt17_Nested_exceptionISt13runtime_errorEC2EOS0_, .Lfunc_end30-_ZNSt17_Nested_exceptionISt13runtime_errorEC2EOS0_
                                        # -- End function
	.section	.text._ZNSt17_Nested_exceptionISt13runtime_errorED2Ev,"axG",@progbits,_ZNSt17_Nested_exceptionISt13runtime_errorED2Ev,comdat
	.weak	_ZNSt17_Nested_exceptionISt13runtime_errorED2Ev # -- Begin function _ZNSt17_Nested_exceptionISt13runtime_errorED2Ev
	.p2align	1
	.type	_ZNSt17_Nested_exceptionISt13runtime_errorED2Ev,@function
_ZNSt17_Nested_exceptionISt13runtime_errorED2Ev: # @_ZNSt17_Nested_exceptionISt13runtime_errorED2Ev
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	mv	s0, a0
	addi	a0, a0, 8
	call	_ZNSt16nested_exceptionD2Ev
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZNSt13runtime_errorD2Ev
.Lfunc_end31:
	.size	_ZNSt17_Nested_exceptionISt13runtime_errorED2Ev, .Lfunc_end31-_ZNSt17_Nested_exceptionISt13runtime_errorED2Ev
                                        # -- End function
	.section	.text._ZNSt17_Nested_exceptionISt13runtime_errorED0Ev,"axG",@progbits,_ZNSt17_Nested_exceptionISt13runtime_errorED0Ev,comdat
	.weak	_ZNSt17_Nested_exceptionISt13runtime_errorED0Ev # -- Begin function _ZNSt17_Nested_exceptionISt13runtime_errorED0Ev
	.p2align	1
	.type	_ZNSt17_Nested_exceptionISt13runtime_errorED0Ev,@function
_ZNSt17_Nested_exceptionISt13runtime_errorED0Ev: # @_ZNSt17_Nested_exceptionISt13runtime_errorED0Ev
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	mv	s0, a0
	addi	a0, a0, 8
	call	_ZNSt16nested_exceptionD2Ev
	mv	a0, s0
	call	_ZNSt13runtime_errorD2Ev
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZdlPv
.Lfunc_end32:
	.size	_ZNSt17_Nested_exceptionISt13runtime_errorED0Ev, .Lfunc_end32-_ZNSt17_Nested_exceptionISt13runtime_errorED0Ev
                                        # -- End function
	.section	.text._ZThn8_NSt17_Nested_exceptionISt13runtime_errorED1Ev,"axG",@progbits,_ZThn8_NSt17_Nested_exceptionISt13runtime_errorED1Ev,comdat
	.weak	_ZThn8_NSt17_Nested_exceptionISt13runtime_errorED1Ev # -- Begin function _ZThn8_NSt17_Nested_exceptionISt13runtime_errorED1Ev
	.p2align	1
	.type	_ZThn8_NSt17_Nested_exceptionISt13runtime_errorED1Ev,@function
_ZThn8_NSt17_Nested_exceptionISt13runtime_errorED1Ev: # @_ZThn8_NSt17_Nested_exceptionISt13runtime_errorED1Ev
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	addi	s0, a0, -8
	call	_ZNSt16nested_exceptionD2Ev
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZNSt13runtime_errorD2Ev
.Lfunc_end33:
	.size	_ZThn8_NSt17_Nested_exceptionISt13runtime_errorED1Ev, .Lfunc_end33-_ZThn8_NSt17_Nested_exceptionISt13runtime_errorED1Ev
                                        # -- End function
	.section	.text._ZThn8_NSt17_Nested_exceptionISt13runtime_errorED0Ev,"axG",@progbits,_ZThn8_NSt17_Nested_exceptionISt13runtime_errorED0Ev,comdat
	.weak	_ZThn8_NSt17_Nested_exceptionISt13runtime_errorED0Ev # -- Begin function _ZThn8_NSt17_Nested_exceptionISt13runtime_errorED0Ev
	.p2align	1
	.type	_ZThn8_NSt17_Nested_exceptionISt13runtime_errorED0Ev,@function
_ZThn8_NSt17_Nested_exceptionISt13runtime_errorED0Ev: # @_ZThn8_NSt17_Nested_exceptionISt13runtime_errorED0Ev
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	addi	s0, a0, -8
	call	_ZNSt16nested_exceptionD2Ev
	mv	a0, s0
	call	_ZNSt13runtime_errorD2Ev
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZdlPv
.Lfunc_end34:
	.size	_ZThn8_NSt17_Nested_exceptionISt13runtime_errorED0Ev, .Lfunc_end34-_ZThn8_NSt17_Nested_exceptionISt13runtime_errorED0Ev
                                        # -- End function
	.section	.text._ZNKSt16nested_exception14rethrow_nestedEv,"axG",@progbits,_ZNKSt16nested_exception14rethrow_nestedEv,comdat
	.weak	_ZNKSt16nested_exception14rethrow_nestedEv # -- Begin function _ZNKSt16nested_exception14rethrow_nestedEv
	.p2align	1
	.type	_ZNKSt16nested_exception14rethrow_nestedEv,@function
_ZNKSt16nested_exception14rethrow_nestedEv: # @_ZNKSt16nested_exception14rethrow_nestedEv
.Lfunc_begin7:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception7
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	lw	a0, 4(a0)
	bnez	a0, .LBB35_2
# %bb.1:
	call	_ZSt9terminatev
.LBB35_2:
	sw	a0, 4(sp)
	addi	a0, sp, 4
	call	_ZNSt15__exception_ptr13exception_ptr9_M_addrefEv
.Ltmp168:
	addi	a0, sp, 4
	call	_ZSt17rethrow_exceptionNSt15__exception_ptr13exception_ptrE
.Ltmp169:
# %bb.3:
.LBB35_4:
.Ltmp170:
	lw	a1, 4(sp)
	beqz	a1, .LBB35_6
# %bb.5:
	mv	s0, a0
	addi	a0, sp, 4
	call	_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
	mv	a0, s0
.LBB35_6:
	call	_Unwind_Resume
.Lfunc_end35:
	.size	_ZNKSt16nested_exception14rethrow_nestedEv, .Lfunc_end35-_ZNKSt16nested_exception14rethrow_nestedEv
	.cfi_endproc
	.section	.gcc_except_table._ZNKSt16nested_exception14rethrow_nestedEv,"aG",@progbits,_ZNKSt16nested_exception14rethrow_nestedEv,comdat
	.p2align	2, 0x0
GCC_except_table35:
.Lexception7:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end7-.Lcst_begin7
.Lcst_begin7:
	.word	.Lfunc_begin7-.Lfunc_begin7     # >> Call Site 1 <<
	.word	.Ltmp168-.Lfunc_begin7          #   Call between .Lfunc_begin7 and .Ltmp168
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp168-.Lfunc_begin7          # >> Call Site 2 <<
	.word	.Ltmp169-.Ltmp168               #   Call between .Ltmp168 and .Ltmp169
	.word	.Ltmp170-.Lfunc_begin7          #     jumps to .Ltmp170
	.byte	0                               #   On action: cleanup
	.word	.Ltmp169-.Lfunc_begin7          # >> Call Site 3 <<
	.word	.Lfunc_end35-.Ltmp169           #   Call between .Ltmp169 and .Lfunc_end35
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end7:
	.p2align	2, 0x0
                                        # -- End function
	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"d"
	.size	.L.str, 2

	.type	.L.str.1,@object                # @.str.1
.L.str.1:
	.asciz	"run"
	.size	.L.str.1, 4

	.type	.L.str.2,@object                # @.str.2
.L.str.2:
	.asciz	"k %g q %lld "
	.size	.L.str.2, 13

	.type	.L.str.3,@object                # @.str.3
.L.str.3:
	.asciz	"c"
	.size	.L.str.3, 2

	.type	_ZTS5Worse,@object              # @_ZTS5Worse
	.section	.rodata._ZTS5Worse,"aG",@progbits,_ZTS5Worse,comdat
	.weak	_ZTS5Worse
_ZTS5Worse:
	.asciz	"5Worse"
	.size	_ZTS5Worse, 7

	.type	_ZTS5Fault,@object              # @_ZTS5Fault
	.section	.rodata._ZTS5Fault,"aG",@progbits,_ZTS5Fault,comdat
	.weak	_ZTS5Fault
_ZTS5Fault:
	.asciz	"5Fault"
	.size	_ZTS5Fault, 7

	.type	_ZTI5Fault,@object              # @_ZTI5Fault
	.section	.rodata._ZTI5Fault,"aG",@progbits,_ZTI5Fault,comdat
	.weak	_ZTI5Fault
	.p2align	2, 0x0
_ZTI5Fault:
	.word	_ZTVN10__cxxabiv117__class_type_infoE+8
	.word	_ZTS5Fault
	.size	_ZTI5Fault, 8

	.type	_ZTI5Worse,@object              # @_ZTI5Worse
	.section	.rodata._ZTI5Worse,"aG",@progbits,_ZTI5Worse,comdat
	.weak	_ZTI5Worse
	.p2align	2, 0x0
_ZTI5Worse:
	.word	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.word	_ZTS5Worse
	.word	_ZTI5Fault
	.size	_ZTI5Worse, 12

	.type	.L.str.4,@object                # @.str.4
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.4:
	.asciz	"fault %d\n"
	.size	.L.str.4, 10

	.type	.L.str.5,@object                # @.str.5
.L.str.5:
	.asciz	"climb"
	.size	.L.str.5, 6

	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"B in C"
	.size	.L.str.6, 7

	.type	.L.str.7,@object                # @.str.7
.L.str.7:
	.asciz	"virt"
	.size	.L.str.7, 5

	.type	.L.str.8,@object                # @.str.8
.L.str.8:
	.asciz	"private"
	.size	.L.str.8, 8

	.type	.L.str.9,@object                # @.str.9
.L.str.9:
	.asciz	"ambiguous"
	.size	.L.str.9, 10

	.type	.L.str.10,@object               # @.str.10
.L.str.10:
	.asciz	"ptr"
	.size	.L.str.10, 4

	.type	.L.str.11,@object               # @.str.11
.L.str.11:
	.asciz	"cstr"
	.size	.L.str.11, 5

	.type	.L.str.12,@object               # @.str.12
.L.str.12:
	.asciz	"null"
	.size	.L.str.12, 5

	.type	.L.str.13,@object               # @.str.13
.L.str.13:
	.asciz	"long"
	.size	.L.str.13, 5

	.type	.L.str.14,@object               # @.str.14
.L.str.14:
	.asciz	"enum"
	.size	.L.str.14, 5

	.type	.L.str.15,@object               # @.str.15
.L.str.15:
	.asciz	"X"
	.size	.L.str.15, 2

	.type	.L.str.16,@object               # @.str.16
.L.str.16:
	.asciz	"deep"
	.size	.L.str.16, 5

	.type	.L.str.17,@object               # @.str.17
.L.str.17:
	.asciz	"ctor"
	.size	.L.str.17, 5

	.type	.L.str.18,@object               # @.str.18
.L.str.18:
	.asciz	"std"
	.size	.L.str.18, 4

	.type	.L.str.19,@object               # @.str.19
.L.str.19:
	.asciz	"dtor"
	.size	.L.str.19, 5

	.type	.L.str.20,@object               # @.str.20
.L.str.20:
	.asciz	"rethrow"
	.size	.L.str.20, 8

	.type	.L.str.21,@object               # @.str.21
.L.str.21:
	.asciz	"nested"
	.size	.L.str.21, 7

	.type	.L.str.22,@object               # @.str.22
.L.str.22:
	.asciz	"new"
	.size	.L.str.22, 4

	.type	.L.str.23,@object               # @.str.23
.L.str.23:
	.asciz	"cast"
	.size	.L.str.23, 5

	.type	.L.str.24,@object               # @.str.24
.L.str.24:
	.asciz	"typeid"
	.size	.L.str.24, 7

	.type	.L.str.25,@object               # @.str.25
.L.str.25:
	.asciz	"%d\n"
	.size	.L.str.25, 4

	.type	.L.str.26,@object               # @.str.26
.L.str.26:
	.asciz	"oor"
	.size	.L.str.26, 4

	.type	.L.str.27,@object               # @.str.27
.L.str.27:
	.asciz	"eptr"
	.size	.L.str.27, 5

	.type	.L.str.28,@object               # @.str.28
.L.str.28:
	.asciz	"make"
	.size	.L.str.28, 5

	.type	.L.str.29,@object               # @.str.29
.L.str.29:
	.asciz	"inner"
	.size	.L.str.29, 6

	.type	.L.str.30,@object               # @.str.30
.L.str.30:
	.asciz	"outer"
	.size	.L.str.30, 6

	.type	.L.str.31,@object               # @.str.31
.L.str.31:
	.asciz	"%s <- "
	.size	.L.str.31, 7

	.type	_ZTS1A,@object                  # @_ZTS1A
	.section	.rodata._ZTS1A,"aG",@progbits,_ZTS1A,comdat
	.weak	_ZTS1A
_ZTS1A:
	.asciz	"1A"
	.size	_ZTS1A, 3

	.type	_ZTI1A,@object                  # @_ZTI1A
	.section	.rodata._ZTI1A,"aG",@progbits,_ZTI1A,comdat
	.weak	_ZTI1A
	.p2align	2, 0x0
_ZTI1A:
	.word	_ZTVN10__cxxabiv117__class_type_infoE+8
	.word	_ZTS1A
	.size	_ZTI1A, 8

	.type	_ZTS1C,@object                  # @_ZTS1C
	.section	.rodata._ZTS1C,"aG",@progbits,_ZTS1C,comdat
	.weak	_ZTS1C
_ZTS1C:
	.asciz	"1C"
	.size	_ZTS1C, 3

	.type	_ZTS1B,@object                  # @_ZTS1B
	.section	.rodata._ZTS1B,"aG",@progbits,_ZTS1B,comdat
	.weak	_ZTS1B
_ZTS1B:
	.asciz	"1B"
	.size	_ZTS1B, 3

	.type	_ZTI1B,@object                  # @_ZTI1B
	.section	.rodata._ZTI1B,"aG",@progbits,_ZTI1B,comdat
	.weak	_ZTI1B
	.p2align	2, 0x0
_ZTI1B:
	.word	_ZTVN10__cxxabiv117__class_type_infoE+8
	.word	_ZTS1B
	.size	_ZTI1B, 8

	.type	_ZTI1C,@object                  # @_ZTI1C
	.section	.rodata._ZTI1C,"aG",@progbits,_ZTI1C,comdat
	.weak	_ZTI1C
	.p2align	2, 0x0
_ZTI1C:
	.word	_ZTVN10__cxxabiv121__vmi_class_type_infoE+8
	.word	_ZTS1C
	.word	0                               # 0x0
	.word	2                               # 0x2
	.word	_ZTI1A
	.word	2                               # 0x2
	.word	_ZTI1B
	.word	2050                            # 0x802
	.size	_ZTI1C, 32

	.type	.L.str.33,@object               # @.str.33
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.33:
	.asciz	"copy %d\n"
	.size	.L.str.33, 9

	.type	.L.str.34,@object               # @.str.34
.L.str.34:
	.asciz	"const %d\n"
	.size	.L.str.34, 10

	.type	.L.str.35,@object               # @.str.35
.L.str.35:
	.asciz	"left %d\n"
	.size	.L.str.35, 9

	.type	.L.str.36,@object               # @.str.36
.L.str.36:
	.asciz	"[%s"
	.size	.L.str.36, 4

	.type	.L.str.37,@object               # @.str.37
.L.str.37:
	.asciz	" %s]"
	.size	.L.str.37, 5

	.type	_ZTV5Worse,@object              # @_ZTV5Worse
	.section	.rodata._ZTV5Worse,"aG",@progbits,_ZTV5Worse,comdat
	.weak	_ZTV5Worse
	.p2align	2, 0x0
_ZTV5Worse:
	.word	0
	.word	_ZTI5Worse
	.word	_ZN5FaultD2Ev
	.word	_ZN5WorseD0Ev
	.size	_ZTV5Worse, 16

	.type	_ZTV1C,@object                  # @_ZTV1C
	.section	.rodata._ZTV1C,"aG",@progbits,_ZTV1C,comdat
	.weak	_ZTV1C
	.p2align	2, 0x0
_ZTV1C:
	.word	0
	.word	_ZTI1C
	.word	_ZN1CD2Ev
	.word	_ZN1CD0Ev
	.word	4294967288
	.word	_ZTI1C
	.word	_ZThn8_N1CD1Ev
	.word	_ZThn8_N1CD0Ev
	.size	_ZTV1C, 32

	.type	.L.str.39,@object               # @.str.39
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.39:
	.asciz	"n"
	.size	.L.str.39, 2

	.type	.L.str.40,@object               # @.str.40
.L.str.40:
	.asciz	"%s: "
	.size	.L.str.40, 5

	.type	.L.str.41,@object               # @.str.41
.L.str.41:
	.asciz	"any"
	.size	.L.str.41, 4

	.type	.L.str.42,@object               # @.str.42
.L.str.42:
	.asciz	"std %s"
	.size	.L.str.42, 7

	.type	.L.str.43,@object               # @.str.43
.L.str.43:
	.asciz	"double %g"
	.size	.L.str.43, 10

	.type	.L.str.44,@object               # @.str.44
.L.str.44:
	.asciz	"int %d"
	.size	.L.str.44, 7

	.type	.L.str.45,@object               # @.str.45
.L.str.45:
	.asciz	"long %ld"
	.size	.L.str.45, 9

	.type	.L.str.46,@object               # @.str.46
.L.str.46:
	.asciz	"ptr %d"
	.size	.L.str.46, 7

	.type	.L.str.47,@object               # @.str.47
.L.str.47:
	.asciz	"A %d"
	.size	.L.str.47, 5

	.type	.L.str.48,@object               # @.str.48
.L.str.48:
	.asciz	"B %d"
	.size	.L.str.48, 5

	.type	.L.str.50,@object               # @.str.50
.L.str.50:
	.asciz	"t"
	.size	.L.str.50, 2

	.type	_ZTS1D,@object                  # @_ZTS1D
	.section	.rodata._ZTS1D,"aG",@progbits,_ZTS1D,comdat
	.weak	_ZTS1D
_ZTS1D:
	.asciz	"1D"
	.size	_ZTS1D, 3

	.type	_ZTS1V,@object                  # @_ZTS1V
	.section	.rodata._ZTS1V,"aG",@progbits,_ZTS1V,comdat
	.weak	_ZTS1V
_ZTS1V:
	.asciz	"1V"
	.size	_ZTS1V, 3

	.type	_ZTI1V,@object                  # @_ZTI1V
	.section	.rodata._ZTI1V,"aG",@progbits,_ZTI1V,comdat
	.weak	_ZTI1V
	.p2align	2, 0x0
_ZTI1V:
	.word	_ZTVN10__cxxabiv121__vmi_class_type_infoE+8
	.word	_ZTS1V
	.word	0                               # 0x0
	.word	1                               # 0x1
	.word	_ZTI1A
	.word	4294964227                      # 0xfffff403
	.size	_ZTI1V, 24

	.type	_ZTS1W,@object                  # @_ZTS1W
	.section	.rodata._ZTS1W,"aG",@progbits,_ZTS1W,comdat
	.weak	_ZTS1W
_ZTS1W:
	.asciz	"1W"
	.size	_ZTS1W, 3

	.type	_ZTI1W,@object                  # @_ZTI1W
	.section	.rodata._ZTI1W,"aG",@progbits,_ZTI1W,comdat
	.weak	_ZTI1W
	.p2align	2, 0x0
_ZTI1W:
	.word	_ZTVN10__cxxabiv121__vmi_class_type_infoE+8
	.word	_ZTS1W
	.word	0                               # 0x0
	.word	1                               # 0x1
	.word	_ZTI1A
	.word	4294964227                      # 0xfffff403
	.size	_ZTI1W, 24

	.type	_ZTI1D,@object                  # @_ZTI1D
	.section	.rodata._ZTI1D,"aG",@progbits,_ZTI1D,comdat
	.weak	_ZTI1D
	.p2align	2, 0x0
_ZTI1D:
	.word	_ZTVN10__cxxabiv121__vmi_class_type_infoE+8
	.word	_ZTS1D
	.word	2                               # 0x2
	.word	2                               # 0x2
	.word	_ZTI1V
	.word	2                               # 0x2
	.word	_ZTI1W
	.word	2050                            # 0x802
	.size	_ZTI1D, 32

	.type	_ZTV1D,@object                  # @_ZTV1D
	.section	.rodata._ZTV1D,"aG",@progbits,_ZTV1D,comdat
	.weak	_ZTV1D
	.p2align	2, 0x0
_ZTV1D:
	.word	16
	.word	0
	.word	_ZTI1D
	.word	_ZN1DD1Ev
	.word	_ZN1DD0Ev
	.word	8
	.word	4294967288
	.word	_ZTI1D
	.word	_ZThn8_N1DD1Ev
	.word	_ZThn8_N1DD0Ev
	.word	4294967280
	.word	4294967280
	.word	_ZTI1D
	.word	_ZTv0_n12_N1DD1Ev
	.word	_ZTv0_n12_N1DD0Ev
	.size	_ZTV1D, 60

	.type	_ZTS1P,@object                  # @_ZTS1P
	.section	.rodata._ZTS1P,"aG",@progbits,_ZTS1P,comdat
	.weak	_ZTS1P
_ZTS1P:
	.asciz	"1P"
	.size	_ZTS1P, 3

	.type	_ZTI1P,@object                  # @_ZTI1P
	.section	.rodata._ZTI1P,"aG",@progbits,_ZTI1P,comdat
	.weak	_ZTI1P
	.p2align	2, 0x0
_ZTI1P:
	.word	_ZTVN10__cxxabiv121__vmi_class_type_infoE+8
	.word	_ZTS1P
	.word	0                               # 0x0
	.word	1                               # 0x1
	.word	_ZTI1A
	.word	0                               # 0x0
	.size	_ZTI1P, 24

	.type	_ZTV1P,@object                  # @_ZTV1P
	.section	.rodata._ZTV1P,"aG",@progbits,_ZTV1P,comdat
	.weak	_ZTV1P
	.p2align	2, 0x0
_ZTV1P:
	.word	0
	.word	_ZTI1P
	.word	_ZN1AD2Ev
	.word	_ZN1PD0Ev
	.size	_ZTV1P, 16

	.type	_ZTS3Amb,@object                # @_ZTS3Amb
	.section	.rodata._ZTS3Amb,"aG",@progbits,_ZTS3Amb,comdat
	.weak	_ZTS3Amb
_ZTS3Amb:
	.asciz	"3Amb"
	.size	_ZTS3Amb, 5

	.type	_ZTS2AA,@object                 # @_ZTS2AA
	.section	.rodata._ZTS2AA,"aG",@progbits,_ZTS2AA,comdat
	.weak	_ZTS2AA
_ZTS2AA:
	.asciz	"2AA"
	.size	_ZTS2AA, 4

	.type	_ZTI2AA,@object                 # @_ZTI2AA
	.section	.rodata._ZTI2AA,"aG",@progbits,_ZTI2AA,comdat
	.weak	_ZTI2AA
	.p2align	2, 0x0
_ZTI2AA:
	.word	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.word	_ZTS2AA
	.word	_ZTI1A
	.size	_ZTI2AA, 12

	.type	_ZTS2BB,@object                 # @_ZTS2BB
	.section	.rodata._ZTS2BB,"aG",@progbits,_ZTS2BB,comdat
	.weak	_ZTS2BB
_ZTS2BB:
	.asciz	"2BB"
	.size	_ZTS2BB, 4

	.type	_ZTI2BB,@object                 # @_ZTI2BB
	.section	.rodata._ZTI2BB,"aG",@progbits,_ZTI2BB,comdat
	.weak	_ZTI2BB
	.p2align	2, 0x0
_ZTI2BB:
	.word	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.word	_ZTS2BB
	.word	_ZTI1A
	.size	_ZTI2BB, 12

	.type	_ZTI3Amb,@object                # @_ZTI3Amb
	.section	.rodata._ZTI3Amb,"aG",@progbits,_ZTI3Amb,comdat
	.weak	_ZTI3Amb
	.p2align	2, 0x0
_ZTI3Amb:
	.word	_ZTVN10__cxxabiv121__vmi_class_type_infoE+8
	.word	_ZTS3Amb
	.word	1                               # 0x1
	.word	2                               # 0x2
	.word	_ZTI2AA
	.word	2                               # 0x2
	.word	_ZTI2BB
	.word	2050                            # 0x802
	.size	_ZTI3Amb, 32

	.type	_ZTV3Amb,@object                # @_ZTV3Amb
	.section	.rodata._ZTV3Amb,"aG",@progbits,_ZTV3Amb,comdat
	.weak	_ZTV3Amb
	.p2align	2, 0x0
_ZTV3Amb:
	.word	0
	.word	_ZTI3Amb
	.word	_ZN3AmbD2Ev
	.word	_ZN3AmbD0Ev
	.word	4294967288
	.word	_ZTI3Amb
	.word	_ZThn8_N3AmbD1Ev
	.word	_ZThn8_N3AmbD0Ev
	.size	_ZTV3Amb, 32

	.type	_ZTSP1C,@object                 # @_ZTSP1C
	.section	.rodata._ZTSP1C,"aG",@progbits,_ZTSP1C,comdat
	.weak	_ZTSP1C
_ZTSP1C:
	.asciz	"P1C"
	.size	_ZTSP1C, 4

	.type	_ZTIP1C,@object                 # @_ZTIP1C
	.section	.rodata._ZTIP1C,"aG",@progbits,_ZTIP1C,comdat
	.weak	_ZTIP1C
	.p2align	2, 0x0
_ZTIP1C:
	.word	_ZTVN10__cxxabiv119__pointer_type_infoE+8
	.word	_ZTSP1C
	.word	0                               # 0x0
	.word	_ZTI1C
	.size	_ZTIP1C, 16

	.type	.L.str.51,@object               # @.str.51
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.51:
	.asciz	"hi"
	.size	.L.str.51, 3

	.type	_ZTS1E,@object                  # @_ZTS1E
	.section	.rodata._ZTS1E,"aG",@progbits,_ZTS1E,comdat
	.weak	_ZTS1E
_ZTS1E:
	.asciz	"1E"
	.size	_ZTS1E, 3

	.type	_ZTI1E,@object                  # @_ZTI1E
	.section	.rodata._ZTI1E,"aG",@progbits,_ZTI1E,comdat
	.weak	_ZTI1E
	.p2align	2, 0x0
_ZTI1E:
	.word	_ZTVN10__cxxabiv116__enum_type_infoE+8
	.word	_ZTS1E
	.size	_ZTI1E, 8

	.type	_ZTS1X,@object                  # @_ZTS1X
	.section	.rodata._ZTS1X,"aG",@progbits,_ZTS1X,comdat
	.weak	_ZTS1X
_ZTS1X:
	.asciz	"1X"
	.size	_ZTS1X, 3

	.type	_ZTI1X,@object                  # @_ZTI1X
	.section	.rodata._ZTI1X,"aG",@progbits,_ZTI1X,comdat
	.weak	_ZTI1X
	.p2align	2, 0x0
_ZTI1X:
	.word	_ZTVN10__cxxabiv117__class_type_infoE+8
	.word	_ZTS1X
	.size	_ZTI1X, 8

	.type	.L.str.52,@object               # @.str.52
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.52:
	.asciz	"a"
	.size	.L.str.52, 2

	.type	.L.str.53,@object               # @.str.53
.L.str.53:
	.asciz	"b"
	.size	.L.str.53, 2

	.type	.L.str.54,@object               # @.str.54
.L.str.54:
	.asciz	"(un %d)"
	.size	.L.str.54, 8

	.type	.L.str.55,@object               # @.str.55
.L.str.55:
	.asciz	"in%d"
	.size	.L.str.55, 5

	.type	.L.str.56,@object               # @.str.56
.L.str.56:
	.asciz	"r"
	.size	.L.str.56, 2

	.type	.L.str.57,@object               # @.str.57
.L.str.57:
	.asciz	"%d "
	.size	.L.str.57, 4

	.type	.L.str.58,@object               # @.str.58
.L.str.58:
	.asciz	"%s "
	.size	.L.str.58, 4

	.type	_ZTSSt17_Nested_exceptionISt13runtime_errorE,@object # @_ZTSSt17_Nested_exceptionISt13runtime_errorE
	.section	.rodata._ZTSSt17_Nested_exceptionISt13runtime_errorE,"aG",@progbits,_ZTSSt17_Nested_exceptionISt13runtime_errorE,comdat
	.weak	_ZTSSt17_Nested_exceptionISt13runtime_errorE
_ZTSSt17_Nested_exceptionISt13runtime_errorE:
	.asciz	"St17_Nested_exceptionISt13runtime_errorE"
	.size	_ZTSSt17_Nested_exceptionISt13runtime_errorE, 41

	.type	_ZTISt17_Nested_exceptionISt13runtime_errorE,@object # @_ZTISt17_Nested_exceptionISt13runtime_errorE
	.section	.rodata._ZTISt17_Nested_exceptionISt13runtime_errorE,"aG",@progbits,_ZTISt17_Nested_exceptionISt13runtime_errorE,comdat
	.weak	_ZTISt17_Nested_exceptionISt13runtime_errorE
	.p2align	2, 0x0
_ZTISt17_Nested_exceptionISt13runtime_errorE:
	.word	_ZTVN10__cxxabiv121__vmi_class_type_infoE+8
	.word	_ZTSSt17_Nested_exceptionISt13runtime_errorE
	.word	0                               # 0x0
	.word	2                               # 0x2
	.word	_ZTISt13runtime_error
	.word	2                               # 0x2
	.word	_ZTISt16nested_exception
	.word	2050                            # 0x802
	.size	_ZTISt17_Nested_exceptionISt13runtime_errorE, 32

	.type	_ZTVSt17_Nested_exceptionISt13runtime_errorE,@object # @_ZTVSt17_Nested_exceptionISt13runtime_errorE
	.section	.rodata._ZTVSt17_Nested_exceptionISt13runtime_errorE,"aG",@progbits,_ZTVSt17_Nested_exceptionISt13runtime_errorE,comdat
	.weak	_ZTVSt17_Nested_exceptionISt13runtime_errorE
	.p2align	2, 0x0
_ZTVSt17_Nested_exceptionISt13runtime_errorE:
	.word	0
	.word	_ZTISt17_Nested_exceptionISt13runtime_errorE
	.word	_ZNSt17_Nested_exceptionISt13runtime_errorED2Ev
	.word	_ZNSt17_Nested_exceptionISt13runtime_errorED0Ev
	.word	_ZNKSt13runtime_error4whatEv
	.word	4294967288
	.word	_ZTISt17_Nested_exceptionISt13runtime_errorE
	.word	_ZThn8_NSt17_Nested_exceptionISt13runtime_errorED1Ev
	.word	_ZThn8_NSt17_Nested_exceptionISt13runtime_errorED0Ev
	.size	_ZTVSt17_Nested_exceptionISt13runtime_errorE, 36

	.type	.Lstr,@object                   # @str
	.section	.rodata.str1.1,"aMS",@progbits,1
.Lstr:
	.asciz	"bye"
	.size	.Lstr, 4

	.data
	.p2align	2, 0x0
.L_ZTI1A.DW.stub:
	.word	_ZTI1A
.L_ZTI1B.DW.stub:
	.word	_ZTI1B
.L_ZTI5Fault.DW.stub:
	.word	_ZTI5Fault
.L_ZTIPKi.DW.stub:
	.word	_ZTIPKi
.L_ZTIPKv.DW.stub:
	.word	_ZTIPKv
.L_ZTISt9bad_alloc.DW.stub:
	.word	_ZTISt9bad_alloc
.L_ZTISt9exception.DW.stub:
	.word	_ZTISt9exception
.L_ZTId.DW.stub:
	.word	_ZTId
.L_ZTIi.DW.stub:
	.word	_ZTIi
.L_ZTIl.DW.stub:
	.word	_ZTIl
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
	.addrsig_sym _ZZ4mainEN4$_228__invokeEv
	.addrsig_sym _ZNSt15__exception_ptr12__dest_thunkIiEEvPv
	.addrsig_sym _Unwind_Resume
	.addrsig_sym _ZTIi
	.addrsig_sym _ZTISt13runtime_error
	.addrsig_sym _ZTVN10__cxxabiv120__si_class_type_infoE
	.addrsig_sym _ZTS5Worse
	.addrsig_sym _ZTVN10__cxxabiv117__class_type_infoE
	.addrsig_sym _ZTS5Fault
	.addrsig_sym _ZTI5Fault
	.addrsig_sym _ZTI5Worse
	.addrsig_sym _ZTISt12out_of_range
	.addrsig_sym _ZTISt9exception
	.addrsig_sym _ZTISt11logic_error
	.addrsig_sym _ZTS1A
	.addrsig_sym _ZTI1A
	.addrsig_sym _ZTVN10__cxxabiv121__vmi_class_type_infoE
	.addrsig_sym _ZTS1C
	.addrsig_sym _ZTS1B
	.addrsig_sym _ZTI1B
	.addrsig_sym _ZTI1C
	.addrsig_sym _ZTIPKi
	.addrsig_sym _ZTIPi
	.addrsig_sym _ZTIPKv
	.addrsig_sym _ZTIl
	.addrsig_sym _ZTId
	.addrsig_sym _ZTS1D
	.addrsig_sym _ZTS1V
	.addrsig_sym _ZTI1V
	.addrsig_sym _ZTS1W
	.addrsig_sym _ZTI1W
	.addrsig_sym _ZTI1D
	.addrsig_sym _ZTS1P
	.addrsig_sym _ZTI1P
	.addrsig_sym _ZTS3Amb
	.addrsig_sym _ZTS2AA
	.addrsig_sym _ZTI2AA
	.addrsig_sym _ZTS2BB
	.addrsig_sym _ZTI2BB
	.addrsig_sym _ZTI3Amb
	.addrsig_sym _ZTVN10__cxxabiv119__pointer_type_infoE
	.addrsig_sym _ZTSP1C
	.addrsig_sym _ZTIP1C
	.addrsig_sym _ZTIPKc
	.addrsig_sym _ZTIDn
	.addrsig_sym _ZTVN10__cxxabiv116__enum_type_infoE
	.addrsig_sym _ZTS1E
	.addrsig_sym _ZTI1E
	.addrsig_sym _ZTS1X
	.addrsig_sym _ZTI1X
	.addrsig_sym _ZTISt9bad_alloc
	.addrsig_sym _ZTSSt17_Nested_exceptionISt13runtime_errorE
	.addrsig_sym _ZTISt16nested_exception
	.addrsig_sym _ZTISt17_Nested_exceptionISt13runtime_errorE
