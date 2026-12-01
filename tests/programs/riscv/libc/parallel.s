	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_c2p0"
	.file	"parallel.cpp"
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
.Lfunc_begin0:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception0
# %bb.0:
	addi	sp, sp, -64
	.cfi_def_cfa_offset 64
	sw	ra, 60(sp)                      # 4-byte Folded Spill
	sw	s0, 56(sp)                      # 4-byte Folded Spill
	sw	s1, 52(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	sw	zero, 36(sp)
	sw	zero, 40(sp)
	sw	zero, 44(sp)
	sw	zero, 12(sp)
	lui	a0, %hi(_ZL4worki)
	addi	s0, a0, %lo(_ZL4worki)
	li	s1, 3
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
.Ltmp0:
	addi	a0, sp, 36
	addi	a2, sp, 12
	mv	a1, s0
	call	_ZNSt6vectorISt6threadSaIS0_EE12emplace_backIJRFviERiEEERS0_DpOT_
.Ltmp1:
# %bb.2:                                #   in Loop: Header=BB0_1 Depth=1
	lw	a0, 12(sp)
	addi	a1, a0, 1
	sw	a1, 12(sp)
	blt	a0, s1, .LBB0_1
# %bb.3:
	lw	s0, 36(sp)
	lw	s1, 40(sp)
	beq	s0, s1, .LBB0_6
.LBB0_4:                                # =>This Inner Loop Header: Depth=1
.Ltmp3:
	mv	a0, s0
	call	_ZNSt6thread4joinEv
.Ltmp4:
# %bb.5:                                #   in Loop: Header=BB0_4 Depth=1
	addi	s0, s0, 4
	bne	s0, s1, .LBB0_4
.LBB0_6:
	fence	rw, rw
	lui	a0, %hi(_ZL6primes)
	lw	a1, %lo(_ZL6primes)(a0)
	fence	r, rw
	lui	a0, %hi(.L.str)
	addi	a0, a0, %lo(.L.str)
	call	printf
	lui	a0, %hi(_ZL4sums)
	lw	a3, %lo(_ZL4sums+4)(a0)
	lw	a2, %lo(_ZL4sums)(a0)
	addi	s1, a0, %lo(_ZL4sums)
	lui	a0, %hi(.L.str.1)
	addi	s0, a0, %lo(.L.str.1)
	mv	a0, s0
	call	printf
	lw	a3, 12(s1)
	lw	a2, 8(s1)
	mv	a0, s0
	call	printf
	lw	a3, 20(s1)
	lw	a2, 16(s1)
	mv	a0, s0
	call	printf
	lw	a3, 28(s1)
	lw	a2, 24(s1)
	mv	a0, s0
	call	printf
	addi	s1, sp, 20
	sw	s1, 12(sp)
	sw	zero, 16(sp)
	sb	zero, 20(sp)
	sw	zero, 8(sp)
.Ltmp6:
	li	a0, 8
	call	_Znwj
.Ltmp7:
# %bb.7:
	lui	a1, %hi(_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE+8)
	addi	a1, a1, %lo(_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE+8)
	sw	a1, 0(a0)
	addi	a1, sp, 12
	sw	a1, 4(a0)
	sw	a0, 48(sp)
.Ltmp9:
	lui	a0, %hi(_ZNSt6thread24_M_thread_deps_never_runEv)
	addi	a2, a0, %lo(_ZNSt6thread24_M_thread_deps_never_runEv)
	addi	a0, sp, 8
	addi	a1, sp, 48
	call	_ZNSt6thread15_M_start_threadESt10unique_ptrINS_6_StateESt14default_deleteIS1_EEPFvvE
.Ltmp10:
# %bb.8:
	lw	a0, 48(sp)
	beqz	a0, .LBB0_10
# %bb.9:
	lw	a1, 0(a0)
	lw	a1, 4(a1)
	jalr	a1
.LBB0_10:
.Ltmp12:
	addi	a0, sp, 8
	call	_ZNSt6thread4joinEv
.Ltmp13:
# %bb.11:
	lw	a0, 8(sp)
	bnez	a0, .LBB0_22
# %bb.12:
	lw	a0, 12(sp)
	lw	a1, 16(sp)
	lbu	a2, 1999(a0)
	lui	a0, %hi(.L.str.2)
	addi	a0, a0, %lo(.L.str.2)
	call	printf
	lw	a0, 12(sp)
	beq	a0, s1, .LBB0_14
# %bb.13:
	call	_ZdlPv
.LBB0_14:
	lw	a0, 36(sp)
	lw	a1, 40(sp)
	beq	a0, a1, .LBB0_18
# %bb.15:
	mv	a2, a0
.LBB0_16:                               # =>This Inner Loop Header: Depth=1
	lw	a3, 0(a2)
	bnez	a3, .LBB0_22
# %bb.17:                               #   in Loop: Header=BB0_16 Depth=1
	addi	a2, a2, 4
	bne	a2, a1, .LBB0_16
.LBB0_18:
	beqz	a0, .LBB0_20
# %bb.19:
	call	_ZdlPv
.LBB0_20:
	li	a0, 0
	lw	ra, 60(sp)                      # 4-byte Folded Reload
	lw	s0, 56(sp)                      # 4-byte Folded Reload
	lw	s1, 52(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 64
	ret
.LBB0_21:
.Ltmp14:
	lw	a1, 8(sp)
	beqz	a1, .LBB0_26
.LBB0_22:
	call	_ZSt9terminatev
.LBB0_23:
.Ltmp11:
	lw	a1, 48(sp)
	mv	s0, a0
	beqz	a1, .LBB0_27
# %bb.24:
	lw	a0, 0(a1)
	lw	a2, 4(a0)
	mv	a0, a1
	jalr	a2
	j	.LBB0_27
.LBB0_25:
.Ltmp8:
.LBB0_26:
	mv	s0, a0
.LBB0_27:
	lw	a0, 12(sp)
	beq	a0, s1, .LBB0_32
# %bb.28:
	call	_ZdlPv
	j	.LBB0_32
.LBB0_29:
.Ltmp5:
	j	.LBB0_31
.LBB0_30:
.Ltmp2:
.LBB0_31:
	mv	s0, a0
.LBB0_32:
	addi	a0, sp, 36
	call	_ZNSt6vectorISt6threadSaIS0_EED2Ev
	mv	a0, s0
	call	_Unwind_Resume
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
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
	.word	.Ltmp3-.Lfunc_begin0            # >> Call Site 2 <<
	.word	.Ltmp4-.Ltmp3                   #   Call between .Ltmp3 and .Ltmp4
	.word	.Ltmp5-.Lfunc_begin0            #     jumps to .Ltmp5
	.byte	0                               #   On action: cleanup
	.word	.Ltmp6-.Lfunc_begin0            # >> Call Site 3 <<
	.word	.Ltmp7-.Ltmp6                   #   Call between .Ltmp6 and .Ltmp7
	.word	.Ltmp8-.Lfunc_begin0            #     jumps to .Ltmp8
	.byte	0                               #   On action: cleanup
	.word	.Ltmp9-.Lfunc_begin0            # >> Call Site 4 <<
	.word	.Ltmp10-.Ltmp9                  #   Call between .Ltmp9 and .Ltmp10
	.word	.Ltmp11-.Lfunc_begin0           #     jumps to .Ltmp11
	.byte	0                               #   On action: cleanup
	.word	.Ltmp10-.Lfunc_begin0           # >> Call Site 5 <<
	.word	.Ltmp12-.Ltmp10                 #   Call between .Ltmp10 and .Ltmp12
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp12-.Lfunc_begin0           # >> Call Site 6 <<
	.word	.Ltmp13-.Ltmp12                 #   Call between .Ltmp12 and .Ltmp13
	.word	.Ltmp14-.Lfunc_begin0           #     jumps to .Ltmp14
	.byte	0                               #   On action: cleanup
	.word	.Ltmp13-.Lfunc_begin0           # >> Call Site 7 <<
	.word	.Lfunc_end0-.Ltmp13             #   Call between .Ltmp13 and .Lfunc_end0
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end0:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt6vectorISt6threadSaIS0_EE12emplace_backIJRFviERiEEERS0_DpOT_,"axG",@progbits,_ZNSt6vectorISt6threadSaIS0_EE12emplace_backIJRFviERiEEERS0_DpOT_,comdat
	.weak	_ZNSt6vectorISt6threadSaIS0_EE12emplace_backIJRFviERiEEERS0_DpOT_ # -- Begin function _ZNSt6vectorISt6threadSaIS0_EE12emplace_backIJRFviERiEEERS0_DpOT_
	.p2align	1
	.type	_ZNSt6vectorISt6threadSaIS0_EE12emplace_backIJRFviERiEEERS0_DpOT_,@function
_ZNSt6vectorISt6threadSaIS0_EE12emplace_backIJRFviERiEEERS0_DpOT_: # @_ZNSt6vectorISt6threadSaIS0_EE12emplace_backIJRFviERiEEERS0_DpOT_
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
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	mv	s0, a0
	lw	s1, 4(a0)
	lw	a0, 8(a0)
	mv	s3, a2
	mv	s2, a1
	beq	s1, a0, .LBB1_5
# %bb.1:
	sw	zero, 0(s1)
	li	a0, 12
	call	_Znwj
	lw	a1, 0(s3)
	lui	a2, %hi(_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE+8)
	addi	a2, a2, %lo(_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE+8)
	sw	a2, 0(a0)
	sw	a1, 4(a0)
	sw	s2, 8(a0)
	sw	a0, 8(sp)
.Ltmp15:
	lui	a0, %hi(_ZNSt6thread24_M_thread_deps_never_runEv)
	addi	a2, a0, %lo(_ZNSt6thread24_M_thread_deps_never_runEv)
	addi	a1, sp, 8
	mv	a0, s1
	call	_ZNSt6thread15_M_start_threadESt10unique_ptrINS_6_StateESt14default_deleteIS1_EEPFvvE
.Ltmp16:
# %bb.2:
	lw	a0, 8(sp)
	beqz	a0, .LBB1_4
# %bb.3:
	lw	a1, 0(a0)
	lw	a1, 4(a1)
	jalr	a1
.LBB1_4:
	lw	a0, 4(s0)
	addi	a0, a0, 4
	sw	a0, 4(s0)
	j	.LBB1_6
.LBB1_5:
	mv	a0, s0
	mv	a1, s1
	mv	a2, s2
	mv	a3, s3
	call	_ZNSt6vectorISt6threadSaIS0_EE17_M_realloc_insertIJRFviERiEEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_
	lw	a0, 4(s0)
.LBB1_6:
	addi	a0, a0, -4
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB1_7:
.Ltmp17:
	lw	a1, 8(sp)
	mv	s0, a0
	beqz	a1, .LBB1_9
# %bb.8:
	lw	a0, 0(a1)
	lw	a2, 4(a0)
	mv	a0, a1
	jalr	a2
.LBB1_9:
	mv	a0, s0
	call	_Unwind_Resume
.Lfunc_end1:
	.size	_ZNSt6vectorISt6threadSaIS0_EE12emplace_backIJRFviERiEEERS0_DpOT_, .Lfunc_end1-_ZNSt6vectorISt6threadSaIS0_EE12emplace_backIJRFviERiEEERS0_DpOT_
	.cfi_endproc
	.section	.gcc_except_table._ZNSt6vectorISt6threadSaIS0_EE12emplace_backIJRFviERiEEERS0_DpOT_,"aG",@progbits,_ZNSt6vectorISt6threadSaIS0_EE12emplace_backIJRFviERiEEERS0_DpOT_,comdat
	.p2align	2, 0x0
GCC_except_table1:
.Lexception1:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end1-.Lcst_begin1
.Lcst_begin1:
	.word	.Lfunc_begin1-.Lfunc_begin1     # >> Call Site 1 <<
	.word	.Ltmp15-.Lfunc_begin1           #   Call between .Lfunc_begin1 and .Ltmp15
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp15-.Lfunc_begin1           # >> Call Site 2 <<
	.word	.Ltmp16-.Ltmp15                 #   Call between .Ltmp15 and .Ltmp16
	.word	.Ltmp17-.Lfunc_begin1           #     jumps to .Ltmp17
	.byte	0                               #   On action: cleanup
	.word	.Ltmp16-.Lfunc_begin1           # >> Call Site 3 <<
	.word	.Lfunc_end1-.Ltmp16             #   Call between .Ltmp16 and .Lfunc_end1
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end1:
	.p2align	2, 0x0
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZL4worki
	.type	_ZL4worki,@function
_ZL4worki:                              # @_ZL4worki
	.cfi_startproc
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
	mv	s2, a0
	addi	a0, a0, 1
	lui	a1, %tprel_hi(state)
	add	a1, a1, tp, %tprel_add(state)
	addi	s3, a1, %tprel_lo(state)
	sw	a0, %tprel_lo(state)(a1)
	slli	a0, s2, 13
	lui	a1, %hi(_ZL5sieve)
	addi	a1, a1, %lo(_ZL5sieve)
	add	s9, a1, a0
	li	a0, 1000
	mul	s4, s2, a0
	mv	a0, s2
	call	__floatsidf
	mv	s10, a0
	mv	s8, a1
	li	a1, 0
	slli	s2, s2, 3
	lui	a0, %hi(_ZL4sums)
	addi	a0, a0, %lo(_ZL4sums)
	add	a0, a0, s2
	sw	a0, 20(sp)                      # 4-byte Folded Spill
	addi	a0, s9, 2
	sw	a0, 44(sp)                      # 4-byte Folded Spill
	lui	s0, 2
	add	a0, s9, s0
	sw	a0, 40(sp)                      # 4-byte Folded Spill
	li	s1, 4
	lui	a0, 406
	addi	s2, a0, 1549
	lui	a0, 247535
	addi	s5, a0, 863
	lui	a0, 864027
	addi	s7, a0, -1540
	lui	a0, 259334
	addi	s11, a0, 589
	lui	a0, 5
	addi	s6, a0, -480
	lui	a0, %hi(_ZL6primes)
	addi	a0, a0, %lo(_ZL6primes)
	sw	a0, 36(sp)                      # 4-byte Folded Spill
	lui	a0, %hi(_ZL4lock)
	addi	a0, a0, %lo(_ZL4lock)
	sw	a0, 32(sp)                      # 4-byte Folded Spill
	sw	s9, 28(sp)                      # 4-byte Folded Spill
	sw	s4, 24(sp)                      # 4-byte Folded Spill
	sw	s3, 16(sp)                      # 4-byte Folded Spill
	sw	s5, 56(sp)                      # 4-byte Folded Spill
	sw	s6, 12(sp)                      # 4-byte Folded Spill
	sw	s8, 52(sp)                      # 4-byte Folded Spill
.LBB2_1:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB2_4 Depth 2
                                        #       Child Loop BB2_6 Depth 3
                                        #     Child Loop BB2_9 Depth 2
                                        #     Child Loop BB2_11 Depth 2
	sw	a1, 48(sp)                      # 4-byte Folded Spill
	li	a1, 1
	lui	a2, 2
	mv	a0, s9
	call	memset
	li	a0, 2
	j	.LBB2_4
.LBB2_2:                                #   in Loop: Header=BB2_4 Depth=2
	li	a1, 0
.LBB2_3:                                #   in Loop: Header=BB2_4 Depth=2
	add	a2, s9, a0
	addi	a0, a0, 1
	sb	a1, 0(a2)
	beq	a0, s0, .LBB2_8
.LBB2_4:                                #   Parent Loop BB2_1 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB2_6 Depth 3
	add	a2, a0, s4
	slti	a1, a2, 2
	xori	a1, a1, 1
	blt	a2, s1, .LBB2_3
# %bb.5:                                #   in Loop: Header=BB2_4 Depth=2
	li	a3, 2
.LBB2_6:                                #   Parent Loop BB2_1 Depth=1
                                        #     Parent Loop BB2_4 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	remu	a4, a2, a3
	beqz	a4, .LBB2_2
# %bb.7:                                #   in Loop: Header=BB2_6 Depth=3
	addi	a3, a3, 1
	mul	a4, a3, a3
	bge	a2, a4, .LBB2_6
	j	.LBB2_3
.LBB2_8:                                #   in Loop: Header=BB2_1 Depth=1
	lw	s4, 0(s3)
	li	s9, 0
	li	s8, 0
	li	s0, 1
	mv	s5, s6
.LBB2_9:                                #   Parent Loop BB2_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	mul	a0, s4, s2
	lw	a1, 56(sp)                      # 4-byte Folded Reload
	add	a0, a0, a1
	sw	a0, 0(s3)
	mv	a0, s0
	call	__floatsidf
	mv	a2, s7
	mv	a3, s11
	call	__muldf3
	mv	a2, s10
	lw	a3, 52(sp)                      # 4-byte Folded Reload
	call	__muldf3
	call	sin
	lw	s4, 0(s3)
	mv	s1, a0
	mv	s6, s2
	mv	s2, s10
	mv	s10, a1
	srli	a0, s4, 20
	call	__floatunsidf
	mv	a2, a0
	mv	a3, a1
	mv	a0, s1
	mv	a1, s10
	mv	s10, s2
	mv	s2, s6
	call	__adddf3
	mv	a2, a0
	mv	a3, a1
	mv	a0, s9
	mv	a1, s8
	call	__adddf3
	addi	s0, s0, 1
	mv	s9, a0
	mv	s8, a1
	bne	s0, s5, .LBB2_9
# %bb.10:                               #   in Loop: Header=BB2_1 Depth=1
	li	a0, 0
	lw	a1, 44(sp)                      # 4-byte Folded Reload
	lw	a3, 40(sp)                      # 4-byte Folded Reload
.LBB2_11:                               #   Parent Loop BB2_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lbu	a2, 0(a1)
	addi	a1, a1, 1
	add	a0, a0, a2
	bne	a1, a3, .LBB2_11
# %bb.12:                               #   in Loop: Header=BB2_1 Depth=1
	lw	a1, 36(sp)                      # 4-byte Folded Reload
	amoadd.w.aqrl	zero, a0, (a1)
	lw	s1, 32(sp)                      # 4-byte Folded Reload
	mv	a0, s1
	call	pthread_mutex_lock
	lw	s2, 48(sp)                      # 4-byte Folded Reload
	bnez	a0, .LBB2_15
# %bb.13:                               #   in Loop: Header=BB2_1 Depth=1
	lw	s0, 20(sp)                      # 4-byte Folded Reload
	lw	a2, 0(s0)
	lw	a3, 4(s0)
	mv	a0, s9
	mv	a1, s8
	call	__adddf3
	sw	a0, 0(s0)
	sw	a1, 4(s0)
	mv	a0, s1
	call	pthread_mutex_unlock
	addi	a1, s2, 1
	lw	s9, 28(sp)                      # 4-byte Folded Reload
	lw	s4, 24(sp)                      # 4-byte Folded Reload
	lui	s0, 2
	li	s1, 4
	mv	s2, s6
	lw	s3, 16(sp)                      # 4-byte Folded Reload
	lw	s6, 12(sp)                      # 4-byte Folded Reload
	bne	a1, s1, .LBB2_1
# %bb.14:
	lw	ra, 108(sp)                     # 4-byte Folded Reload
	lw	s0, 104(sp)                     # 4-byte Folded Reload
	lw	s1, 100(sp)                     # 4-byte Folded Reload
	lw	s2, 96(sp)                      # 4-byte Folded Reload
	lw	s3, 92(sp)                      # 4-byte Folded Reload
	lw	s4, 88(sp)                      # 4-byte Folded Reload
	lw	s5, 84(sp)                      # 4-byte Folded Reload
	lw	s6, 80(sp)                      # 4-byte Folded Reload
	lw	s7, 76(sp)                      # 4-byte Folded Reload
	lw	s8, 72(sp)                      # 4-byte Folded Reload
	lw	s9, 68(sp)                      # 4-byte Folded Reload
	lw	s10, 64(sp)                     # 4-byte Folded Reload
	lw	s11, 60(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 112
	ret
.LBB2_15:
	call	_ZSt20__throw_system_errori
.Lfunc_end2:
	.size	_ZL4worki, .Lfunc_end2-_ZL4worki
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt6vectorISt6threadSaIS0_EED2Ev,"axG",@progbits,_ZNSt6vectorISt6threadSaIS0_EED2Ev,comdat
	.weak	_ZNSt6vectorISt6threadSaIS0_EED2Ev # -- Begin function _ZNSt6vectorISt6threadSaIS0_EED2Ev
	.p2align	1
	.type	_ZNSt6vectorISt6threadSaIS0_EED2Ev,@function
_ZNSt6vectorISt6threadSaIS0_EED2Ev:     # @_ZNSt6vectorISt6threadSaIS0_EED2Ev
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	mv	a1, a0
	lw	a0, 0(a0)
	lw	a1, 4(a1)
	beq	a0, a1, .LBB3_4
# %bb.1:
	mv	a2, a0
.LBB3_2:                                # =>This Inner Loop Header: Depth=1
	lw	a3, 0(a2)
	bnez	a3, .LBB3_7
# %bb.3:                                #   in Loop: Header=BB3_2 Depth=1
	addi	a2, a2, 4
	bne	a2, a1, .LBB3_2
.LBB3_4:
	beqz	a0, .LBB3_6
# %bb.5:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZdlPv
.LBB3_6:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB3_7:
	call	_ZSt9terminatev
.Lfunc_end3:
	.size	_ZNSt6vectorISt6threadSaIS0_EED2Ev, .Lfunc_end3-_ZNSt6vectorISt6threadSaIS0_EED2Ev
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt6vectorISt6threadSaIS0_EE17_M_realloc_insertIJRFviERiEEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_,"axG",@progbits,_ZNSt6vectorISt6threadSaIS0_EE17_M_realloc_insertIJRFviERiEEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_,comdat
	.weak	_ZNSt6vectorISt6threadSaIS0_EE17_M_realloc_insertIJRFviERiEEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_ # -- Begin function _ZNSt6vectorISt6threadSaIS0_EE17_M_realloc_insertIJRFviERiEEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_
	.p2align	1
	.type	_ZNSt6vectorISt6threadSaIS0_EE17_M_realloc_insertIJRFviERiEEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_,@function
_ZNSt6vectorISt6threadSaIS0_EE17_M_realloc_insertIJRFviERiEEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_: # @_ZNSt6vectorISt6threadSaIS0_EE17_M_realloc_insertIJRFviERiEEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_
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
	sw	s3, 28(sp)                      # 4-byte Folded Spill
	sw	s4, 24(sp)                      # 4-byte Folded Spill
	sw	s5, 20(sp)                      # 4-byte Folded Spill
	sw	s6, 16(sp)                      # 4-byte Folded Spill
	sw	s7, 12(sp)                      # 4-byte Folded Spill
	sw	s8, 8(sp)                       # 4-byte Folded Spill
	sw	s9, 4(sp)                       # 4-byte Folded Spill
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
	mv	s3, a0
	lw	s9, 4(a0)
	lw	s7, 0(a0)
	sub	a0, s9, s7
	lui	a4, 524288
	addi	a4, a4, -4
	beq	a0, a4, .LBB4_20
# %bb.1:
	mv	s6, a3
	mv	s5, a2
	mv	s0, a1
	srai	a0, a0, 2
	seqz	a1, a0
	add	a1, a1, a0
	add	a2, a1, a0
	lui	a0, 131072
	addi	a0, a0, -1
	mv	a3, a2
	bltu	a2, a0, .LBB4_3
# %bb.2:
	mv	a3, a0
.LBB4_3:
	bltu	a2, a1, .LBB4_5
# %bb.4:
	mv	a0, a3
.LBB4_5:
	sub	s1, s0, s7
	srai	s1, s1, 2
	slli	s4, a0, 2
	beqz	a0, .LBB4_7
# %bb.6:
	mv	a0, s4
	call	_Znwj
	mv	s2, a0
	j	.LBB4_8
.LBB4_7:
	li	s2, 0
.LBB4_8:
	slli	s1, s1, 2
	add	s8, s2, s1
	sw	zero, 0(s8)
.Ltmp18:
	li	a0, 12
	call	_Znwj
.Ltmp19:
# %bb.9:
	lw	a1, 0(s6)
	lui	a2, %hi(_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE+8)
	addi	a2, a2, %lo(_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE+8)
	sw	a2, 0(a0)
	sw	a1, 4(a0)
	sw	s5, 8(a0)
	sw	a0, 0(sp)
.Ltmp21:
	lui	a0, %hi(_ZNSt6thread24_M_thread_deps_never_runEv)
	addi	a2, a0, %lo(_ZNSt6thread24_M_thread_deps_never_runEv)
	mv	a1, sp
	mv	a0, s8
	call	_ZNSt6thread15_M_start_threadESt10unique_ptrINS_6_StateESt14default_deleteIS1_EEPFvvE
.Ltmp22:
# %bb.10:
	lw	a0, 0(sp)
	beqz	a0, .LBB4_12
# %bb.11:
	lw	a1, 0(a0)
	lw	a1, 4(a1)
	jalr	a1
.LBB4_12:
	mv	s1, s2
	beq	s7, s0, .LBB4_15
# %bb.13:
	mv	s1, s2
	mv	a0, s7
.LBB4_14:                               # =>This Inner Loop Header: Depth=1
	lw	a1, 0(a0)
	sw	a1, 0(s1)
	sw	zero, 0(a0)
	addi	a0, a0, 4
	addi	s1, s1, 4
	bne	a0, s0, .LBB4_14
.LBB4_15:
	addi	s1, s1, 4
	beq	s9, s0, .LBB4_17
.LBB4_16:                               # =>This Inner Loop Header: Depth=1
	lw	a0, 0(s0)
	sw	a0, 0(s1)
	sw	zero, 0(s0)
	addi	s0, s0, 4
	addi	s1, s1, 4
	bne	s0, s9, .LBB4_16
.LBB4_17:
	beqz	s7, .LBB4_19
# %bb.18:
	mv	a0, s7
	call	_ZdlPv
.LBB4_19:
	sw	s2, 0(s3)
	sw	s1, 4(s3)
	add	s2, s2, s4
	sw	s2, 8(s3)
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	lw	s0, 40(sp)                      # 4-byte Folded Reload
	lw	s1, 36(sp)                      # 4-byte Folded Reload
	lw	s2, 32(sp)                      # 4-byte Folded Reload
	lw	s3, 28(sp)                      # 4-byte Folded Reload
	lw	s4, 24(sp)                      # 4-byte Folded Reload
	lw	s5, 20(sp)                      # 4-byte Folded Reload
	lw	s6, 16(sp)                      # 4-byte Folded Reload
	lw	s7, 12(sp)                      # 4-byte Folded Reload
	lw	s8, 8(sp)                       # 4-byte Folded Reload
	lw	s9, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.LBB4_20:
	lui	a0, %hi(.L.str.3)
	addi	a0, a0, %lo(.L.str.3)
	call	_ZSt20__throw_length_errorPKc
.LBB4_21:
.Ltmp23:
	lw	a1, 0(sp)
	mv	s0, a0
	beqz	a1, .LBB4_24
# %bb.22:
	lw	a0, 0(a1)
	lw	a2, 4(a0)
	mv	a0, a1
	jalr	a2
	j	.LBB4_24
.LBB4_23:
.Ltmp20:
	mv	s0, a0
.LBB4_24:
	mv	a0, s0
	call	__cxa_begin_catch
	mv	a0, s2
	call	_ZdlPv
.Ltmp24:
	call	__cxa_rethrow
.Ltmp25:
# %bb.25:
.LBB4_26:
.Ltmp26:
	mv	s0, a0
.Ltmp27:
	call	__cxa_end_catch
.Ltmp28:
# %bb.27:
	mv	a0, s0
	call	_Unwind_Resume
.LBB4_28:
.Ltmp29:
	call	__clang_call_terminate
.Lfunc_end4:
	.size	_ZNSt6vectorISt6threadSaIS0_EE17_M_realloc_insertIJRFviERiEEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_, .Lfunc_end4-_ZNSt6vectorISt6threadSaIS0_EE17_M_realloc_insertIJRFviERiEEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_
	.cfi_endproc
	.section	.gcc_except_table._ZNSt6vectorISt6threadSaIS0_EE17_M_realloc_insertIJRFviERiEEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_,"aG",@progbits,_ZNSt6vectorISt6threadSaIS0_EE17_M_realloc_insertIJRFviERiEEEvN9__gnu_cxx17__normal_iteratorIPS0_S2_EEDpOT_,comdat
	.p2align	2, 0x0
GCC_except_table4:
.Lexception2:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase0-.Lttbaseref0
.Lttbaseref0:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end2-.Lcst_begin2
.Lcst_begin2:
	.word	.Lfunc_begin2-.Lfunc_begin2     # >> Call Site 1 <<
	.word	.Ltmp18-.Lfunc_begin2           #   Call between .Lfunc_begin2 and .Ltmp18
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp18-.Lfunc_begin2           # >> Call Site 2 <<
	.word	.Ltmp19-.Ltmp18                 #   Call between .Ltmp18 and .Ltmp19
	.word	.Ltmp20-.Lfunc_begin2           #     jumps to .Ltmp20
	.byte	1                               #   On action: 1
	.word	.Ltmp21-.Lfunc_begin2           # >> Call Site 3 <<
	.word	.Ltmp22-.Ltmp21                 #   Call between .Ltmp21 and .Ltmp22
	.word	.Ltmp23-.Lfunc_begin2           #     jumps to .Ltmp23
	.byte	1                               #   On action: 1
	.word	.Ltmp22-.Lfunc_begin2           # >> Call Site 4 <<
	.word	.Ltmp24-.Ltmp22                 #   Call between .Ltmp22 and .Ltmp24
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp24-.Lfunc_begin2           # >> Call Site 5 <<
	.word	.Ltmp25-.Ltmp24                 #   Call between .Ltmp24 and .Ltmp25
	.word	.Ltmp26-.Lfunc_begin2           #     jumps to .Ltmp26
	.byte	0                               #   On action: cleanup
	.word	.Ltmp27-.Lfunc_begin2           # >> Call Site 6 <<
	.word	.Ltmp28-.Ltmp27                 #   Call between .Ltmp27 and .Ltmp28
	.word	.Ltmp29-.Lfunc_begin2           #     jumps to .Ltmp29
	.byte	1                               #   On action: 1
	.word	.Ltmp28-.Lfunc_begin2           # >> Call Site 7 <<
	.word	.Lfunc_end4-.Ltmp28             #   Call between .Ltmp28 and .Lfunc_end4
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end2:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase0:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZNSt6thread24_M_thread_deps_never_runEv,"axG",@progbits,_ZNSt6thread24_M_thread_deps_never_runEv,comdat
	.weak	_ZNSt6thread24_M_thread_deps_never_runEv # -- Begin function _ZNSt6thread24_M_thread_deps_never_runEv
	.p2align	1
	.type	_ZNSt6thread24_M_thread_deps_never_runEv,@function
_ZNSt6thread24_M_thread_deps_never_runEv: # @_ZNSt6thread24_M_thread_deps_never_runEv
# %bb.0:
	ret
.Lfunc_end5:
	.size	_ZNSt6thread24_M_thread_deps_never_runEv, .Lfunc_end5-_ZNSt6thread24_M_thread_deps_never_runEv
                                        # -- End function
	.section	.text._ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED0Ev,"axG",@progbits,_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED0Ev,comdat
	.weak	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED0Ev # -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED0Ev
	.p2align	1
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED0Ev,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED0Ev: # @_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED0Ev
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	mv	s0, a0
	call	_ZNSt6thread6_StateD2Ev
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZdlPv
.Lfunc_end6:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED0Ev, .Lfunc_end6-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED0Ev
                                        # -- End function
	.section	.text._ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEE6_M_runEv,"axG",@progbits,_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEE6_M_runEv,comdat
	.weak	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEE6_M_runEv # -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEE6_M_runEv
	.p2align	1
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEE6_M_runEv,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEE6_M_runEv: # @_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEE6_M_runEv
	.cfi_startproc
# %bb.0:
	lw	a5, 8(a0)
	lw	a0, 4(a0)
	jr	a5
.Lfunc_end7:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEE6_M_runEv, .Lfunc_end7-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEE6_M_runEv
	.cfi_endproc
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
.Lfunc_end8:
	.size	__clang_call_terminate, .Lfunc_end8-__clang_call_terminate
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEED0Ev
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEED0Ev,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEED0Ev: # @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEED0Ev"
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	mv	s0, a0
	call	_ZNSt6thread6_StateD2Ev
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZdlPv
.Lfunc_end9:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEED0Ev, .Lfunc_end9-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEED0Ev
                                        # -- End function
	.p2align	1                               # -- Begin function _ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEE6_M_runEv
	.type	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEE6_M_runEv,@function
_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEE6_M_runEv: # @"_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEE6_M_runEv"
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
	mv	s2, a0
	li	s0, 0
	lui	a0, %hi(.L.str.6)
	addi	s4, a0, %lo(.L.str.6)
	li	s5, 2000
	j	.LBB10_2
.LBB10_1:                               #   in Loop: Header=BB10_2 Depth=1
	add	a0, a0, s3
	sb	s7, 0(a0)
	lw	a0, 0(s1)
	sw	s6, 4(s1)
	add	a0, a0, s6
	addi	s0, s0, 1
	sb	zero, 0(a0)
	beq	s0, s5, .LBB10_7
.LBB10_2:                               # =>This Inner Loop Header: Depth=1
	lw	s1, 4(s2)
	lw	a0, 0(s1)
	addi	a1, s1, 8
	bne	a0, a1, .LBB10_4
# %bb.3:                                #   in Loop: Header=BB10_2 Depth=1
	li	a1, 15
	j	.LBB10_5
.LBB10_4:                               #   in Loop: Header=BB10_2 Depth=1
	lw	a1, 8(s1)
.LBB10_5:                               #   in Loop: Header=BB10_2 Depth=1
	andi	a2, s0, 1
	lw	s3, 4(s1)
	add	a2, a2, s4
	lbu	s7, 0(a2)
	addi	s6, s3, 1
	bgeu	a1, s6, .LBB10_1
# %bb.6:                                #   in Loop: Header=BB10_2 Depth=1
	li	a4, 1
	mv	a0, s1
	mv	a1, s3
	li	a2, 0
	li	a3, 0
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj
	lw	a0, 0(s1)
	j	.LBB10_1
.LBB10_7:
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
.Lfunc_end10:
	.size	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEE6_M_runEv, .Lfunc_end10-_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEE6_M_runEv
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj,"axG",@progbits,_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj,comdat
	.weak	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj # -- Begin function _ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj
	.p2align	1
	.type	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj,@function
_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj: # @_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj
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
	sw	s8, 8(sp)                       # 4-byte Folded Spill
	sw	s9, 4(sp)                       # 4-byte Folded Spill
	sw	s10, 0(sp)                      # 4-byte Folded Spill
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
	mv	s7, a0
	lw	s9, 4(a0)
	lw	s4, 0(a0)
	mv	s3, a4
	mv	s5, a3
	mv	s2, a2
	mv	s10, a1
	sub	s0, a4, a2
	addi	s8, a0, 8
	add	s0, s0, s9
	bne	s4, s8, .LBB11_2
# %bb.1:
	li	a0, 15
	j	.LBB11_3
.LBB11_2:
	lw	a0, 8(s7)
.LBB11_3:
	bltz	s0, .LBB11_29
# %bb.4:
	bgeu	a0, s0, .LBB11_10
# %bb.5:
	slli	a0, a0, 1
	lui	a2, 524288
	addi	a2, a2, -1
	mv	a1, a0
	bltu	a0, a2, .LBB11_7
# %bb.6:
	mv	a1, a2
.LBB11_7:
	bltu	s0, a0, .LBB11_9
# %bb.8:
	mv	a1, s0
.LBB11_9:
	mv	s0, a1
.LBB11_10:
	addi	a0, s0, 1
	bltz	a0, .LBB11_28
# %bb.11:
	call	_Znwj
	mv	s6, a0
	beqz	s10, .LBB11_14
# %bb.12:
	li	a0, 1
	bne	s10, a0, .LBB11_15
# %bb.13:
	lbu	a0, 0(s4)
	sb	a0, 0(s6)
.LBB11_14:
	add	s1, s2, s10
	bnez	s5, .LBB11_16
	j	.LBB11_19
.LBB11_15:
	mv	a0, s6
	mv	a1, s4
	mv	a2, s10
	call	memcpy
	add	s1, s2, s10
	beqz	s5, .LBB11_19
.LBB11_16:
	beqz	s3, .LBB11_19
# %bb.17:
	li	a1, 1
	add	a0, s6, s10
	bne	s3, a1, .LBB11_23
# %bb.18:
	lbu	a1, 0(s5)
	sb	a1, 0(a0)
.LBB11_19:
	beq	s9, s1, .LBB11_24
.LBB11_20:
	sub	a2, s9, s1
	beqz	a2, .LBB11_24
# %bb.21:
	add	a0, s6, s10
	add	a0, a0, s3
	add	a1, s4, s10
	li	a3, 1
	add	a1, a1, s2
	bne	a2, a3, .LBB11_27
# %bb.22:
	lbu	a1, 0(a1)
	sb	a1, 0(a0)
	bne	s4, s8, .LBB11_25
	j	.LBB11_26
.LBB11_23:
	mv	a1, s5
	mv	a2, s3
	call	memcpy
	bne	s9, s1, .LBB11_20
.LBB11_24:
	beq	s4, s8, .LBB11_26
.LBB11_25:
	mv	a0, s4
	call	_ZdlPv
.LBB11_26:
	sw	s6, 0(s7)
	sw	s0, 8(s7)
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	lw	s0, 40(sp)                      # 4-byte Folded Reload
	lw	s1, 36(sp)                      # 4-byte Folded Reload
	lw	s2, 32(sp)                      # 4-byte Folded Reload
	lw	s3, 28(sp)                      # 4-byte Folded Reload
	lw	s4, 24(sp)                      # 4-byte Folded Reload
	lw	s5, 20(sp)                      # 4-byte Folded Reload
	lw	s6, 16(sp)                      # 4-byte Folded Reload
	lw	s7, 12(sp)                      # 4-byte Folded Reload
	lw	s8, 8(sp)                       # 4-byte Folded Reload
	lw	s9, 4(sp)                       # 4-byte Folded Reload
	lw	s10, 0(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.LBB11_27:
	call	memcpy
	bne	s4, s8, .LBB11_25
	j	.LBB11_26
.LBB11_28:
	call	_ZSt17__throw_bad_allocv
.LBB11_29:
	lui	a0, %hi(.L.str.7)
	addi	a0, a0, %lo(.L.str.7)
	call	_ZSt20__throw_length_errorPKc
.Lfunc_end11:
	.size	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj, .Lfunc_end11-_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_mutateEjjPKcj
	.cfi_endproc
                                        # -- End function
	.section	.text._ZTW5state,"axG",@progbits,_ZTW5state,comdat
	.hidden	_ZTW5state                      # -- Begin function _ZTW5state
	.weak	_ZTW5state
	.p2align	1
	.type	_ZTW5state,@function
_ZTW5state:                             # @_ZTW5state
	.cfi_startproc
# %bb.0:
	lui	a0, %tprel_hi(state)
	add	a0, a0, tp, %tprel_add(state)
	addi	a0, a0, %tprel_lo(state)
	ret
.Lfunc_end12:
	.size	_ZTW5state, .Lfunc_end12-_ZTW5state
	.cfi_endproc
                                        # -- End function
	.type	state,@object                   # @state
	.section	.tbss,"awT",@nobits
	.globl	state
	.p2align	2, 0x0
state:
	.word	0                               # 0x0
	.size	state, 4

	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"%d\n"
	.size	.L.str, 4

	.type	_ZL4sums,@object                # @_ZL4sums
	.local	_ZL4sums
	.comm	_ZL4sums,32,8
	.type	.L.str.1,@object                # @.str.1
.L.str.1:
	.asciz	"%.6f\n"
	.size	.L.str.1, 6

	.type	.L.str.2,@object                # @.str.2
.L.str.2:
	.asciz	"%zu %c\n"
	.size	.L.str.2, 8

	.type	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE,@object # @_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE
	.section	.rodata._ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE,"aG",@progbits,_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE,comdat
	.weak	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE
	.p2align	2, 0x0
_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE:
	.word	0
	.word	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE
	.word	_ZNSt6thread6_StateD2Ev
	.word	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEED0Ev
	.word	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEE6_M_runEv
	.size	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE, 20

	.type	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE,@object # @_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE
	.section	.rodata._ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE,"aG",@progbits,_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE,comdat
	.weak	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE
_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE:
	.asciz	"NSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE"
	.size	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE, 60

	.type	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE,@object # @_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE
	.section	.rodata._ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE,"aG",@progbits,_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE,comdat
	.weak	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE
	.p2align	2, 0x0
_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE:
	.word	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.word	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE
	.word	_ZTINSt6thread6_StateE
	.size	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE, 12

	.type	.L.str.3,@object                # @.str.3
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.3:
	.asciz	"vector::_M_realloc_insert"
	.size	.L.str.3, 26

	.type	_ZL5sieve,@object               # @_ZL5sieve
	.local	_ZL5sieve
	.comm	_ZL5sieve,32768,1
	.type	_ZL4lock,@object                # @_ZL4lock
	.local	_ZL4lock
	.comm	_ZL4lock,24,4
	.type	_ZL6primes,@object              # @_ZL6primes
	.section	.sbss,"aw",@nobits
	.p2align	2, 0x0
_ZL6primes:
	.zero	4
	.size	_ZL6primes, 4

	.type	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE,@object # @"_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE"
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE:
	.word	0
	.word	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE
	.word	_ZNSt6thread6_StateD2Ev
	.word	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEED0Ev
	.word	_ZNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEE6_M_runEv
	.size	_ZTVNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE, 20

	.type	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE,@object # @"_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE"
_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE:
	.asciz	"NSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE"
	.size	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE, 65

	.type	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE,@object # @"_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE"
	.p2align	2, 0x0
_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE:
	.word	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.word	_ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE
	.word	_ZTINSt6thread6_StateE
	.size	_ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE, 12

	.type	.L.str.6,@object                # @.str.6
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.6:
	.asciz	"ab"
	.size	.L.str.6, 3

	.type	.L.str.7,@object                # @.str.7
.L.str.7:
	.asciz	"basic_string::_M_create"
	.size	.L.str.7, 24

	.section	".linker-options","e",@llvm_linker_options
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
	.addrsig_sym _ZL4worki
	.addrsig_sym __gxx_personality_v0
	.addrsig_sym _ZNSt6thread24_M_thread_deps_never_runEv
	.addrsig_sym _Unwind_Resume
	.addrsig_sym _ZTVN10__cxxabiv120__si_class_type_infoE
	.addrsig_sym _ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE
	.addrsig_sym _ZTINSt6thread6_StateE
	.addrsig_sym _ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJPFviEiEEEEEE
	.addrsig_sym _ZL4lock
	.addrsig_sym _ZL6primes
	.addrsig_sym _ZTSNSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE
	.addrsig_sym _ZTINSt6thread11_State_implINS_8_InvokerISt5tupleIJZ4mainE3$_0EEEEEE
