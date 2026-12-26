# exit: 0
	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"objects.cpp"
	.globl	_Z4morev                        # -- Begin function _Z4morev
	.p2align	1
	.type	_Z4morev,@function
_Z4morev:                               # @_Z4morev
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	lui	a1, %hi(calls)
	lw	a2, %lo(calls)(a1)
	lui	s0, %hi(spare)
	lw	a0, %lo(spare)(s0)
	addi	a2, a2, 1
	sw	a2, %lo(calls)(a1)
	beqz	a0, .LBB0_2
# %bb.1:
	call	_ZdaPv
.LBB0_2:
	sw	zero, %lo(spare)(s0)
	li	a0, 0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZSt15set_new_handlerPFvvE
.Lfunc_end0:
	.size	_Z4morev, .Lfunc_end0-_Z4morev
                                        # -- End function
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
	sw	s2, 48(sp)                      # 4-byte Folded Spill
	sw	s3, 44(sp)                      # 4-byte Folded Spill
	sw	s4, 40(sp)                      # 4-byte Folded Spill
	sw	s5, 36(sp)                      # 4-byte Folded Spill
	sw	s6, 32(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	.cfi_offset s5, -28
	.cfi_offset s6, -32
	li	a0, 8
	call	_Znwj
	lui	s0, %hi(alive)
	lw	s1, %lo(alive)(s0)
	mv	s2, a0
	addi	a0, s1, 1
	sw	a0, %lo(alive)(s0)
	lui	a0, %hi(_ZTV6Square+8)
	addi	a0, a0, %lo(_ZTV6Square+8)
	sw	a0, 0(s2)
	li	a0, 3
	sw	a0, 4(s2)
	li	a0, 16
	call	_Znwj
	mv	s6, a0
	addi	a0, s1, 2
	sw	a0, %lo(alive)(s0)
	li	a0, 4
	sw	a0, 4(s6)
	lui	a0, %hi(.L.str)
	addi	a0, a0, %lo(.L.str)
	sw	a0, 12(s6)
	lui	a0, %hi(_ZTV5Label)
	addi	a0, a0, %lo(_ZTV5Label)
	addi	a1, a0, 8
	sw	a1, 0(s6)
	addi	a0, a0, 28
	sw	a0, 8(s6)
	li	a0, 4
	call	_Znwj
	mv	s3, a0
	addi	a2, s1, 3
	sw	a2, %lo(alive)(s0)
	lui	a0, %hi(_ZTV6Twice1+8)
	addi	a0, a0, %lo(_ZTV6Twice1+8)
	sw	a0, 0(s3)
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	li	a1, 26
	call	printf
	lui	a0, %hi(_ZTI5Shape)
	addi	s1, a0, %lo(_ZTI5Shape)
	lui	a0, %hi(_ZTI5Named)
	addi	a2, a0, %lo(_ZTI5Named)
	li	a3, -2
	mv	a0, s2
	mv	a1, s1
	call	__dynamic_cast
	mv	s4, a0
	lui	a0, %hi(_ZTI6Square)
	addi	a2, a0, %lo(_ZTI6Square)
	mv	a0, s2
	mv	a1, s1
	li	a3, 0
	call	__dynamic_cast
	mv	s0, a0
	lui	a0, %hi(_ZTI5Label)
	addi	a2, a0, %lo(_ZTI5Label)
	mv	a0, s2
	mv	a1, s1
	li	a3, 0
	call	__dynamic_cast
	beqz	s4, .LBB1_3
# %bb.1:
	lw	a1, 4(s4)
	beqz	s0, .LBB1_4
.LBB1_2:
	lw	a2, 4(s0)
	j	.LBB1_5
.LBB1_3:
	lui	a1, %hi(.L.str.3)
	addi	a1, a1, %lo(.L.str.3)
	bnez	s0, .LBB1_2
.LBB1_4:
	li	a2, 0
.LBB1_5:
	xor	a0, a0, s0
	seqz	a3, a0
	lui	a0, %hi(.L.str.2)
	addi	a0, a0, %lo(.L.str.2)
	li	a4, 0
	call	printf
	lui	a0, %hi(_ZTI5Shape)
	addi	s1, a0, %lo(_ZTI5Shape)
	lui	a0, %hi(_ZTI5Named)
	addi	a2, a0, %lo(_ZTI5Named)
	li	a3, -2
	mv	a0, s6
	mv	a1, s1
	call	__dynamic_cast
	mv	s4, a0
	lui	a0, %hi(_ZTI6Square)
	addi	a2, a0, %lo(_ZTI6Square)
	mv	a0, s6
	mv	a1, s1
	li	a3, 0
	call	__dynamic_cast
	mv	s0, a0
	lui	a0, %hi(_ZTI5Label)
	addi	a2, a0, %lo(_ZTI5Label)
	mv	a0, s6
	mv	a1, s1
	li	a3, 0
	call	__dynamic_cast
	beqz	s4, .LBB1_8
# %bb.6:
	lw	s4, 4(s4)
	beqz	s0, .LBB1_9
.LBB1_7:
	lw	s5, 4(s0)
	j	.LBB1_10
.LBB1_8:
	lui	a1, %hi(.L.str.3)
	addi	s4, a1, %lo(.L.str.3)
	bnez	s0, .LBB1_7
.LBB1_9:
	li	s5, 0
.LBB1_10:
	lw	a1, 0(s6)
	lw	a1, -4(a1)
	lw	a2, 4(a1)
	xor	a0, a0, s0
	lui	a1, %hi(_ZTS5Label)
	addi	a1, a1, %lo(_ZTS5Label)
	seqz	s0, a0
	beq	a2, a1, .LBB1_12
# %bb.11:
	mv	a0, a2
	call	strcmp
	seqz	a4, a0
	j	.LBB1_13
.LBB1_12:
	li	a4, 1
.LBB1_13:
	lui	a0, %hi(.L.str.2)
	addi	a0, a0, %lo(.L.str.2)
	mv	a1, s4
	mv	a2, s5
	mv	a3, s0
	call	printf
	lui	a0, %hi(_ZTI5Shape)
	addi	s1, a0, %lo(_ZTI5Shape)
	lui	a0, %hi(_ZTI5Named)
	addi	a2, a0, %lo(_ZTI5Named)
	li	a3, -2
	mv	a0, s3
	mv	a1, s1
	call	__dynamic_cast
	mv	s4, a0
	lui	a0, %hi(_ZTI6Square)
	addi	a2, a0, %lo(_ZTI6Square)
	mv	a0, s3
	mv	a1, s1
	li	a3, 0
	call	__dynamic_cast
	mv	s0, a0
	lui	a0, %hi(_ZTI5Label)
	addi	a2, a0, %lo(_ZTI5Label)
	mv	a0, s3
	mv	a1, s1
	li	a3, 0
	call	__dynamic_cast
	beqz	s4, .LBB1_16
# %bb.14:
	lw	s4, 4(s4)
	beqz	s0, .LBB1_17
.LBB1_15:
	lw	s5, 4(s0)
	j	.LBB1_18
.LBB1_16:
	lui	a1, %hi(.L.str.3)
	addi	s4, a1, %lo(.L.str.3)
	bnez	s0, .LBB1_15
.LBB1_17:
	li	s5, 0
.LBB1_18:
	lw	a1, 0(s3)
	lw	a1, -4(a1)
	lw	a2, 4(a1)
	xor	a0, a0, s0
	lui	a1, %hi(_ZTS5Label)
	addi	a1, a1, %lo(_ZTS5Label)
	seqz	s0, a0
	beq	a2, a1, .LBB1_20
# %bb.19:
	mv	a0, a2
	call	strcmp
	seqz	a4, a0
	j	.LBB1_21
.LBB1_20:
	li	a4, 1
.LBB1_21:
	lui	a0, %hi(.L.str.2)
	addi	a0, a0, %lo(.L.str.2)
	mv	a1, s4
	mv	a2, s5
	mv	a3, s0
	call	printf
	lui	a0, %hi(_ZTI5Shape)
	addi	s4, a0, %lo(_ZTI5Shape)
	lui	a0, %hi(_ZTI5Named)
	addi	s1, a0, %lo(_ZTI5Named)
	li	a3, -2
	mv	a0, s6
	mv	a1, s4
	mv	a2, s1
	call	__dynamic_cast
	beqz	a0, .LBB1_23
# %bb.22:
	li	a3, -2
	mv	s0, a0
	mv	a1, s1
	mv	a2, s4
	call	__dynamic_cast
	xor	a0, a0, s6
	seqz	a1, a0
	lui	a0, %hi(.L.str.4)
	addi	a0, a0, %lo(.L.str.4)
	call	printf
	lw	a0, 0(s0)
	lw	a0, -8(a0)
	add	s0, s0, a0
	j	.LBB1_24
.LBB1_23:
	lui	a0, %hi(.L.str.4)
	addi	a0, a0, %lo(.L.str.4)
	li	a1, 0
	call	printf
	li	s0, 0
.LBB1_24:
	xor	a0, s0, s6
	seqz	a1, a0
	lui	a0, %hi(.L.str.4)
	addi	s0, a0, %lo(.L.str.4)
	mv	a0, s0
	call	printf
	lw	a0, 0(s2)
	lw	a1, 4(a0)
	mv	a0, s2
	jalr	a1
	lw	a0, 0(s6)
	lw	a1, 4(a0)
	mv	a0, s6
	jalr	a1
	lw	a0, 0(s3)
	lw	a1, 4(a0)
	mv	a0, s3
	jalr	a1
	lui	s4, %hi(alive)
	lw	a1, %lo(alive)(s4)
	mv	a0, s0
	call	printf
	li	a0, 24
	call	_Znwj
	mv	s1, a0
	addi	s2, a0, 16
	li	a0, 7
	sw	a0, 20(s1)
	li	a0, 1
	sw	a0, 4(s1)
	li	a0, 2
	sw	a0, 12(s1)
	lui	a0, %hi(_ZTV4Both)
	addi	a0, a0, %lo(_ZTV4Both)
	addi	a1, a0, 12
	sw	a1, 0(s1)
	addi	a1, a0, 52
	sw	a1, 16(s1)
	addi	a0, a0, 32
	sw	a0, 8(s1)
	lui	a0, %hi(_ZTI4Root)
	addi	a1, a0, %lo(_ZTI4Root)
	lui	a0, %hi(_ZTI4Left)
	addi	s3, a0, %lo(_ZTI4Left)
	li	a3, -1
	mv	a0, s2
	mv	a2, s3
	call	__dynamic_cast
	mv	s0, a0
	beqz	a0, .LBB1_26
# %bb.25:
	lui	a0, %hi(_ZTI5Right)
	addi	a2, a0, %lo(_ZTI5Right)
	li	a3, -2
	mv	a0, s0
	mv	a1, s3
	call	__dynamic_cast
.LBB1_26:
	lw	s0, 4(s0)
	lw	s3, 4(a0)
	lui	a1, %hi(_ZTI5Right)
	addi	a1, a1, %lo(_ZTI5Right)
	lui	a2, %hi(_ZTI4Both)
	addi	a2, a2, %lo(_ZTI4Both)
	li	a3, 8
	call	__dynamic_cast
	xor	a0, a0, s1
	seqz	a3, a0
	lui	a0, %hi(.L.str.5)
	addi	a0, a0, %lo(.L.str.5)
	mv	a1, s0
	mv	a2, s3
	call	printf
	lw	a0, 16(s1)
	lw	a1, 4(a0)
	mv	a0, s2
	jalr	a1
	lw	a0, %lo(alive)(s4)
	addi	a0, a0, 2
	sw	a0, %lo(alive)(s4)
	lui	a0, %hi(_ZTV3Two)
	addi	a0, a0, %lo(_ZTV3Two)
	addi	a1, a0, 8
	sw	a1, 24(sp)
	addi	a0, a0, 28
	sw	a0, 28(sp)
	lui	a0, %hi(_ZTI5Shape)
	addi	s0, a0, %lo(_ZTI5Shape)
	lui	a0, %hi(_ZTI6Twice2)
	addi	a2, a0, %lo(_ZTI6Twice2)
	addi	a0, sp, 24
	mv	a1, s0
	li	a3, 0
	call	__dynamic_cast
	lw	a1, 0(a0)
	lw	a1, 8(a1)
.Ltmp0:
	jalr	a1
.Ltmp1:
# %bb.27:
	mv	s1, a0
	lui	a0, %hi(_ZTI6Square)
	addi	a2, a0, %lo(_ZTI6Square)
	addi	a0, sp, 24
	mv	a1, s0
	li	a3, 0
	call	__dynamic_cast
	seqz	a2, a0
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	mv	a1, s1
	call	printf
	li	a0, 7
	sw	a0, 16(sp)
	lui	a0, %hi(_ZTV6Hidden+8)
	addi	a0, a0, %lo(_ZTV6Hidden+8)
	sw	a0, 12(sp)
	li	a0, 3
	sw	a0, 20(sp)
	lui	a0, %hi(_ZTI4Root)
	addi	a1, a0, %lo(_ZTI4Root)
	lui	a0, %hi(_ZTI6Hidden)
	addi	a2, a0, %lo(_ZTI6Hidden)
	addi	a0, sp, 12
	li	a3, -2
	call	__dynamic_cast
	seqz	a1, a0
	lui	a0, %hi(.L.str.4)
	addi	a0, a0, %lo(.L.str.4)
	call	printf
	li	s0, 0
	li	s4, 0
	li	s3, 0
	li	s2, 100
	j	.LBB1_32
.LBB1_28:                               #   in Loop: Header=BB1_32 Depth=1
	beqz	s3, .LBB1_40
.LBB1_29:                               #   in Loop: Header=BB1_32 Depth=1
	mv	a0, s3
	call	_ZdaPv
.LBB1_30:                               #   in Loop: Header=BB1_32 Depth=1
	mv	s3, s1
.LBB1_31:                               #   in Loop: Header=BB1_32 Depth=1
	mul	a0, s0, s0
	addi	s0, s0, 1
	add	s5, s5, s3
	sw	a0, 0(s5)
	beq	s0, s2, .LBB1_41
.LBB1_32:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB1_39 Depth 2
	slli	s5, s0, 2
	bne	s0, s4, .LBB1_31
# %bb.33:                               #   in Loop: Header=BB1_32 Depth=1
	bnez	s0, .LBB1_35
# %bb.34:                               #   in Loop: Header=BB1_32 Depth=1
	li	s4, 2
	j	.LBB1_36
.LBB1_35:                               #   in Loop: Header=BB1_32 Depth=1
	slli	s4, s0, 1
.LBB1_36:                               #   in Loop: Header=BB1_32 Depth=1
	srli	a0, s4, 30
	seqz	a0, a0
	slli	a1, s4, 2
	addi	a0, a0, -1
	or	a0, a0, a1
.Ltmp3:
	call	_Znaj
.Ltmp4:
# %bb.37:                               #   in Loop: Header=BB1_32 Depth=1
	mv	s1, a0
	beqz	s0, .LBB1_28
# %bb.38:                               #   in Loop: Header=BB1_32 Depth=1
	add	a0, s1, s5
	mv	a1, s3
	mv	a2, s1
.LBB1_39:                               #   Parent Loop BB1_32 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	a3, 0(a1)
	sw	a3, 0(a2)
	addi	a2, a2, 4
	addi	a1, a1, 4
	bne	a2, a0, .LBB1_39
	j	.LBB1_29
.LBB1_40:                               #   in Loop: Header=BB1_32 Depth=1
	li	s4, 2
	j	.LBB1_30
.LBB1_41:
	lw	a1, 396(s3)
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	li	a2, 100
	call	printf
	lui	a0, %hi(.L.str.4)
	addi	s2, a0, %lo(.L.str.4)
	mv	a0, s2
	li	a1, 0
	call	printf
	lui	a0, %hi(_ZTIi+4)
	lw	s1, %lo(_ZTIi+4)(a0)
	lui	a0, %hi(_ZTIPKc+4)
	lw	a2, %lo(_ZTIPKc+4)(a0)
	lui	a0, %hi(.L.str.6)
	addi	a0, a0, %lo(.L.str.6)
	lui	a1, %hi(_ZTS4Both)
	addi	a3, a1, %lo(_ZTS4Both)
	mv	a1, s1
	call	printf
	lui	a0, %hi(_ZTIj+4)
	lw	a1, %lo(_ZTIj+4)(a0)
	beq	s1, a1, .LBB1_43
# %bb.42:
	mv	a0, s1
	call	strcmp
	seqz	a1, a0
	j	.LBB1_44
.LBB1_43:
	li	a1, 1
.LBB1_44:
	mv	a0, s2
	call	printf
	lui	a0, 524288
	addi	a0, a0, -101
	sw	a0, 8(sp)
	lw	a0, 8(sp)
	lui	a1, %hi(_ZSt7nothrow)
	addi	s1, a1, %lo(_ZSt7nothrow)
	mv	a1, s1
	call	_ZnajRKSt9nothrow_t
	sw	a0, 4(sp)
	lw	a0, 4(sp)
	seqz	a1, a0
	mv	a0, s2
	call	printf
.Ltmp6:
	li	a0, 100
	call	_Znaj
.Ltmp7:
# %bb.45:
	lui	a1, %hi(spare)
	sw	a0, %lo(spare)(a1)
	lui	a0, %hi(_Z4morev)
	addi	a0, a0, %lo(_Z4morev)
	call	_ZSt15set_new_handlerPFvvE
	lw	a0, 8(sp)
	mv	a1, s1
	call	_ZnajRKSt9nothrow_t
	sw	a0, 4(sp)
	lw	a0, 4(sp)
	lui	a1, %hi(calls)
	lw	a2, %lo(calls)(a1)
	seqz	a1, a0
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	call	printf
	mv	a0, s3
	call	_ZdaPv
	lui	a0, %hi(alive)
	lw	a1, %lo(alive)(a0)
	addi	a1, a1, -2
	sw	a1, %lo(alive)(a0)
	li	a0, 0
	lw	ra, 60(sp)                      # 4-byte Folded Reload
	lw	s0, 56(sp)                      # 4-byte Folded Reload
	lw	s1, 52(sp)                      # 4-byte Folded Reload
	lw	s2, 48(sp)                      # 4-byte Folded Reload
	lw	s3, 44(sp)                      # 4-byte Folded Reload
	lw	s4, 40(sp)                      # 4-byte Folded Reload
	lw	s5, 36(sp)                      # 4-byte Folded Reload
	lw	s6, 32(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 64
	ret
.LBB1_46:
.Ltmp8:
	mv	s1, a0
	j	.LBB1_49
.LBB1_47:
.Ltmp2:
	mv	s1, a0
	j	.LBB1_50
.LBB1_48:
.Ltmp5:
	mv	s1, a0
	beqz	s3, .LBB1_50
.LBB1_49:
	mv	a0, s3
	call	_ZdaPv
.LBB1_50:
	lui	a0, %hi(alive)
	lw	a1, %lo(alive)(a0)
	addi	a1, a1, -2
	sw	a1, %lo(alive)(a0)
	mv	a0, s1
	call	_Unwind_Resume
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table1:
.Lexception0:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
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
	.word	.Ltmp3-.Lfunc_begin0            # >> Call Site 3 <<
	.word	.Ltmp4-.Ltmp3                   #   Call between .Ltmp3 and .Ltmp4
	.word	.Ltmp5-.Lfunc_begin0            #     jumps to .Ltmp5
	.byte	0                               #   On action: cleanup
	.word	.Ltmp6-.Lfunc_begin0            # >> Call Site 4 <<
	.word	.Ltmp7-.Ltmp6                   #   Call between .Ltmp6 and .Ltmp7
	.word	.Ltmp8-.Lfunc_begin0            #     jumps to .Ltmp8
	.byte	0                               #   On action: cleanup
	.word	.Ltmp7-.Lfunc_begin0            # >> Call Site 5 <<
	.word	.Lfunc_end1-.Ltmp7              #   Call between .Ltmp7 and .Lfunc_end1
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end0:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZN4RootD2Ev,"axG",@progbits,_ZN4RootD2Ev,comdat
	.weak	_ZN4RootD2Ev                    # -- Begin function _ZN4RootD2Ev
	.p2align	1
	.type	_ZN4RootD2Ev,@function
_ZN4RootD2Ev:                           # @_ZN4RootD2Ev
# %bb.0:
	ret
.Lfunc_end2:
	.size	_ZN4RootD2Ev, .Lfunc_end2-_ZN4RootD2Ev
                                        # -- End function
	.section	.text._ZN3TwoD2Ev,"axG",@progbits,_ZN3TwoD2Ev,comdat
	.weak	_ZN3TwoD2Ev                     # -- Begin function _ZN3TwoD2Ev
	.p2align	1
	.type	_ZN3TwoD2Ev,@function
_ZN3TwoD2Ev:                            # @_ZN3TwoD2Ev
# %bb.0:
	lui	a1, %hi(_ZTV5Shape+8)
	lui	a2, %hi(alive)
	lw	a3, %lo(alive)(a2)
	addi	a1, a1, %lo(_ZTV5Shape+8)
	sw	a1, 4(a0)
	sw	a1, 0(a0)
	addi	a3, a3, -2
	sw	a3, %lo(alive)(a2)
	ret
.Lfunc_end3:
	.size	_ZN3TwoD2Ev, .Lfunc_end3-_ZN3TwoD2Ev
                                        # -- End function
	.section	.text._ZN6SquareD0Ev,"axG",@progbits,_ZN6SquareD0Ev,comdat
	.weak	_ZN6SquareD0Ev                  # -- Begin function _ZN6SquareD0Ev
	.p2align	1
	.type	_ZN6SquareD0Ev,@function
_ZN6SquareD0Ev:                         # @_ZN6SquareD0Ev
# %bb.0:
	lui	a1, %hi(alive)
	lw	a2, %lo(alive)(a1)
	addi	a2, a2, -1
	sw	a2, %lo(alive)(a1)
	tail	_ZdlPv
.Lfunc_end4:
	.size	_ZN6SquareD0Ev, .Lfunc_end4-_ZN6SquareD0Ev
                                        # -- End function
	.section	.text._ZNK6Square4areaEv,"axG",@progbits,_ZNK6Square4areaEv,comdat
	.weak	_ZNK6Square4areaEv              # -- Begin function _ZNK6Square4areaEv
	.p2align	1
	.type	_ZNK6Square4areaEv,@function
_ZNK6Square4areaEv:                     # @_ZNK6Square4areaEv
# %bb.0:
	lw	a0, 4(a0)
	mul	a0, a0, a0
	ret
.Lfunc_end5:
	.size	_ZNK6Square4areaEv, .Lfunc_end5-_ZNK6Square4areaEv
                                        # -- End function
	.section	.text._ZN5ShapeD0Ev,"axG",@progbits,_ZN5ShapeD0Ev,comdat
	.weak	_ZN5ShapeD0Ev                   # -- Begin function _ZN5ShapeD0Ev
	.p2align	1
	.type	_ZN5ShapeD0Ev,@function
_ZN5ShapeD0Ev:                          # @_ZN5ShapeD0Ev
# %bb.0:
	unimp
.Lfunc_end6:
	.size	_ZN5ShapeD0Ev, .Lfunc_end6-_ZN5ShapeD0Ev
                                        # -- End function
	.section	.text._ZN5LabelD2Ev,"axG",@progbits,_ZN5LabelD2Ev,comdat
	.weak	_ZN5LabelD2Ev                   # -- Begin function _ZN5LabelD2Ev
	.p2align	1
	.type	_ZN5LabelD2Ev,@function
_ZN5LabelD2Ev:                          # @_ZN5LabelD2Ev
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	mv	s0, a0
	lw	a1, 12(a0)
	lui	a0, %hi(_ZTV5Named+8)
	addi	a0, a0, %lo(_ZTV5Named+8)
	sw	a0, 8(s0)
	lui	a0, %hi(.L.str.7)
	addi	a0, a0, %lo(.L.str.7)
	call	printf
	lui	a0, %hi(alive)
	lw	a1, %lo(alive)(a0)
	lui	a2, %hi(_ZTV5Shape+8)
	addi	a2, a2, %lo(_ZTV5Shape+8)
	sw	a2, 0(s0)
	addi	a1, a1, -1
	sw	a1, %lo(alive)(a0)
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end7:
	.size	_ZN5LabelD2Ev, .Lfunc_end7-_ZN5LabelD2Ev
	.cfi_endproc
                                        # -- End function
	.section	.text._ZN5LabelD0Ev,"axG",@progbits,_ZN5LabelD0Ev,comdat
	.weak	_ZN5LabelD0Ev                   # -- Begin function _ZN5LabelD0Ev
	.p2align	1
	.type	_ZN5LabelD0Ev,@function
_ZN5LabelD0Ev:                          # @_ZN5LabelD0Ev
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	mv	s0, a0
	lw	a1, 12(a0)
	lui	a0, %hi(_ZTV5Named+8)
	addi	a0, a0, %lo(_ZTV5Named+8)
	sw	a0, 8(s0)
	lui	a0, %hi(.L.str.7)
	addi	a0, a0, %lo(.L.str.7)
	call	printf
	lui	a0, %hi(alive)
	lw	a1, %lo(alive)(a0)
	addi	a1, a1, -1
	sw	a1, %lo(alive)(a0)
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZdlPv
.Lfunc_end8:
	.size	_ZN5LabelD0Ev, .Lfunc_end8-_ZN5LabelD0Ev
	.cfi_endproc
                                        # -- End function
	.section	.text._ZThn8_N5LabelD1Ev,"axG",@progbits,_ZThn8_N5LabelD1Ev,comdat
	.weak	_ZThn8_N5LabelD1Ev              # -- Begin function _ZThn8_N5LabelD1Ev
	.p2align	1
	.type	_ZThn8_N5LabelD1Ev,@function
_ZThn8_N5LabelD1Ev:                     # @_ZThn8_N5LabelD1Ev
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	mv	s0, a0
	lw	a1, 4(a0)
	lui	a0, %hi(_ZTV5Named+8)
	addi	a0, a0, %lo(_ZTV5Named+8)
	sw	a0, 0(s0)
	lui	a0, %hi(.L.str.7)
	addi	a0, a0, %lo(.L.str.7)
	call	printf
	lui	a0, %hi(alive)
	lw	a1, %lo(alive)(a0)
	lui	a2, %hi(_ZTV5Shape+8)
	addi	a2, a2, %lo(_ZTV5Shape+8)
	sw	a2, -8(s0)
	addi	a1, a1, -1
	sw	a1, %lo(alive)(a0)
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end9:
	.size	_ZThn8_N5LabelD1Ev, .Lfunc_end9-_ZThn8_N5LabelD1Ev
	.cfi_endproc
                                        # -- End function
	.section	.text._ZThn8_N5LabelD0Ev,"axG",@progbits,_ZThn8_N5LabelD0Ev,comdat
	.weak	_ZThn8_N5LabelD0Ev              # -- Begin function _ZThn8_N5LabelD0Ev
	.p2align	1
	.type	_ZThn8_N5LabelD0Ev,@function
_ZThn8_N5LabelD0Ev:                     # @_ZThn8_N5LabelD0Ev
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	addi	s0, a0, -8
	lw	a1, 4(a0)
	lui	a2, %hi(_ZTV5Named+8)
	addi	a2, a2, %lo(_ZTV5Named+8)
	sw	a2, 0(a0)
	lui	a0, %hi(.L.str.7)
	addi	a0, a0, %lo(.L.str.7)
	call	printf
	lui	a0, %hi(alive)
	lw	a1, %lo(alive)(a0)
	addi	a1, a1, -1
	sw	a1, %lo(alive)(a0)
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZdlPv
.Lfunc_end10:
	.size	_ZThn8_N5LabelD0Ev, .Lfunc_end10-_ZThn8_N5LabelD0Ev
	.cfi_endproc
                                        # -- End function
	.section	.text._ZN5NamedD2Ev,"axG",@progbits,_ZN5NamedD2Ev,comdat
	.weak	_ZN5NamedD2Ev                   # -- Begin function _ZN5NamedD2Ev
	.p2align	1
	.type	_ZN5NamedD2Ev,@function
_ZN5NamedD2Ev:                          # @_ZN5NamedD2Ev
	.cfi_startproc
# %bb.0:
	lui	a2, %hi(_ZTV5Named+8)
	lw	a1, 4(a0)
	addi	a3, a2, %lo(_ZTV5Named+8)
	lui	a2, %hi(.L.str.7)
	addi	a2, a2, %lo(.L.str.7)
	sw	a3, 0(a0)
	mv	a0, a2
	tail	printf
.Lfunc_end11:
	.size	_ZN5NamedD2Ev, .Lfunc_end11-_ZN5NamedD2Ev
	.cfi_endproc
                                        # -- End function
	.section	.text._ZN5NamedD0Ev,"axG",@progbits,_ZN5NamedD0Ev,comdat
	.weak	_ZN5NamedD0Ev                   # -- Begin function _ZN5NamedD0Ev
	.p2align	1
	.type	_ZN5NamedD0Ev,@function
_ZN5NamedD0Ev:                          # @_ZN5NamedD0Ev
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	mv	s0, a0
	lw	a1, 4(a0)
	lui	a0, %hi(_ZTV5Named+8)
	addi	a0, a0, %lo(_ZTV5Named+8)
	sw	a0, 0(s0)
	lui	a0, %hi(.L.str.7)
	addi	a0, a0, %lo(.L.str.7)
	call	printf
	mv	a0, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZdlPv
.Lfunc_end12:
	.size	_ZN5NamedD0Ev, .Lfunc_end12-_ZN5NamedD0Ev
	.cfi_endproc
                                        # -- End function
	.section	.text._ZN6Twice1D0Ev,"axG",@progbits,_ZN6Twice1D0Ev,comdat
	.weak	_ZN6Twice1D0Ev                  # -- Begin function _ZN6Twice1D0Ev
	.p2align	1
	.type	_ZN6Twice1D0Ev,@function
_ZN6Twice1D0Ev:                         # @_ZN6Twice1D0Ev
# %bb.0:
	lui	a1, %hi(alive)
	lw	a2, %lo(alive)(a1)
	lui	a3, %hi(_ZTV5Shape+8)
	addi	a3, a3, %lo(_ZTV5Shape+8)
	sw	a3, 0(a0)
	addi	a2, a2, -1
	sw	a2, %lo(alive)(a1)
	tail	_ZdlPv
.Lfunc_end13:
	.size	_ZN6Twice1D0Ev, .Lfunc_end13-_ZN6Twice1D0Ev
                                        # -- End function
	.section	.text._ZNK6Twice14areaEv,"axG",@progbits,_ZNK6Twice14areaEv,comdat
	.weak	_ZNK6Twice14areaEv              # -- Begin function _ZNK6Twice14areaEv
	.p2align	1
	.type	_ZNK6Twice14areaEv,@function
_ZNK6Twice14areaEv:                     # @_ZNK6Twice14areaEv
# %bb.0:
	li	a0, 1
	ret
.Lfunc_end14:
	.size	_ZNK6Twice14areaEv, .Lfunc_end14-_ZNK6Twice14areaEv
                                        # -- End function
	.section	.text._ZN4BothD1Ev,"axG",@progbits,_ZN4BothD1Ev,comdat
	.weak	_ZN4BothD1Ev                    # -- Begin function _ZN4BothD1Ev
	.p2align	1
	.type	_ZN4BothD1Ev,@function
_ZN4BothD1Ev:                           # @_ZN4BothD1Ev
# %bb.0:
	ret
.Lfunc_end15:
	.size	_ZN4BothD1Ev, .Lfunc_end15-_ZN4BothD1Ev
                                        # -- End function
	.section	.text._ZN4BothD0Ev,"axG",@progbits,_ZN4BothD0Ev,comdat
	.weak	_ZN4BothD0Ev                    # -- Begin function _ZN4BothD0Ev
	.p2align	1
	.type	_ZN4BothD0Ev,@function
_ZN4BothD0Ev:                           # @_ZN4BothD0Ev
# %bb.0:
	tail	_ZdlPv
.Lfunc_end16:
	.size	_ZN4BothD0Ev, .Lfunc_end16-_ZN4BothD0Ev
                                        # -- End function
	.section	.text._ZThn8_N4BothD1Ev,"axG",@progbits,_ZThn8_N4BothD1Ev,comdat
	.weak	_ZThn8_N4BothD1Ev               # -- Begin function _ZThn8_N4BothD1Ev
	.p2align	1
	.type	_ZThn8_N4BothD1Ev,@function
_ZThn8_N4BothD1Ev:                      # @_ZThn8_N4BothD1Ev
# %bb.0:
	ret
.Lfunc_end17:
	.size	_ZThn8_N4BothD1Ev, .Lfunc_end17-_ZThn8_N4BothD1Ev
                                        # -- End function
	.section	.text._ZThn8_N4BothD0Ev,"axG",@progbits,_ZThn8_N4BothD0Ev,comdat
	.weak	_ZThn8_N4BothD0Ev               # -- Begin function _ZThn8_N4BothD0Ev
	.p2align	1
	.type	_ZThn8_N4BothD0Ev,@function
_ZThn8_N4BothD0Ev:                      # @_ZThn8_N4BothD0Ev
# %bb.0:
	addi	a0, a0, -8
	tail	_ZdlPv
.Lfunc_end18:
	.size	_ZThn8_N4BothD0Ev, .Lfunc_end18-_ZThn8_N4BothD0Ev
                                        # -- End function
	.section	.text._ZTv0_n12_N4BothD1Ev,"axG",@progbits,_ZTv0_n12_N4BothD1Ev,comdat
	.weak	_ZTv0_n12_N4BothD1Ev            # -- Begin function _ZTv0_n12_N4BothD1Ev
	.p2align	1
	.type	_ZTv0_n12_N4BothD1Ev,@function
_ZTv0_n12_N4BothD1Ev:                   # @_ZTv0_n12_N4BothD1Ev
# %bb.0:
	ret
.Lfunc_end19:
	.size	_ZTv0_n12_N4BothD1Ev, .Lfunc_end19-_ZTv0_n12_N4BothD1Ev
                                        # -- End function
	.section	.text._ZTv0_n12_N4BothD0Ev,"axG",@progbits,_ZTv0_n12_N4BothD0Ev,comdat
	.weak	_ZTv0_n12_N4BothD0Ev            # -- Begin function _ZTv0_n12_N4BothD0Ev
	.p2align	1
	.type	_ZTv0_n12_N4BothD0Ev,@function
_ZTv0_n12_N4BothD0Ev:                   # @_ZTv0_n12_N4BothD0Ev
# %bb.0:
	lw	a1, 0(a0)
	lw	a1, -12(a1)
	add	a0, a0, a1
	tail	_ZdlPv
.Lfunc_end20:
	.size	_ZTv0_n12_N4BothD0Ev, .Lfunc_end20-_ZTv0_n12_N4BothD0Ev
                                        # -- End function
	.section	.text._ZN3TwoD0Ev,"axG",@progbits,_ZN3TwoD0Ev,comdat
	.weak	_ZN3TwoD0Ev                     # -- Begin function _ZN3TwoD0Ev
	.p2align	1
	.type	_ZN3TwoD0Ev,@function
_ZN3TwoD0Ev:                            # @_ZN3TwoD0Ev
# %bb.0:
	lui	a1, %hi(alive)
	lw	a2, %lo(alive)(a1)
	addi	a2, a2, -2
	sw	a2, %lo(alive)(a1)
	tail	_ZdlPv
.Lfunc_end21:
	.size	_ZN3TwoD0Ev, .Lfunc_end21-_ZN3TwoD0Ev
                                        # -- End function
	.section	.text._ZThn4_N3TwoD1Ev,"axG",@progbits,_ZThn4_N3TwoD1Ev,comdat
	.weak	_ZThn4_N3TwoD1Ev                # -- Begin function _ZThn4_N3TwoD1Ev
	.p2align	1
	.type	_ZThn4_N3TwoD1Ev,@function
_ZThn4_N3TwoD1Ev:                       # @_ZThn4_N3TwoD1Ev
# %bb.0:
	lui	a1, %hi(_ZTV5Shape+8)
	lui	a2, %hi(alive)
	lw	a3, %lo(alive)(a2)
	addi	a1, a1, %lo(_ZTV5Shape+8)
	sw	a1, 0(a0)
	sw	a1, -4(a0)
	addi	a3, a3, -2
	sw	a3, %lo(alive)(a2)
	ret
.Lfunc_end22:
	.size	_ZThn4_N3TwoD1Ev, .Lfunc_end22-_ZThn4_N3TwoD1Ev
                                        # -- End function
	.section	.text._ZThn4_N3TwoD0Ev,"axG",@progbits,_ZThn4_N3TwoD0Ev,comdat
	.weak	_ZThn4_N3TwoD0Ev                # -- Begin function _ZThn4_N3TwoD0Ev
	.p2align	1
	.type	_ZThn4_N3TwoD0Ev,@function
_ZThn4_N3TwoD0Ev:                       # @_ZThn4_N3TwoD0Ev
# %bb.0:
	lui	a1, %hi(alive)
	lw	a2, %lo(alive)(a1)
	addi	a0, a0, -4
	addi	a2, a2, -2
	sw	a2, %lo(alive)(a1)
	tail	_ZdlPv
.Lfunc_end23:
	.size	_ZThn4_N3TwoD0Ev, .Lfunc_end23-_ZThn4_N3TwoD0Ev
                                        # -- End function
	.section	.text._ZNK6Twice24areaEv,"axG",@progbits,_ZNK6Twice24areaEv,comdat
	.weak	_ZNK6Twice24areaEv              # -- Begin function _ZNK6Twice24areaEv
	.p2align	1
	.type	_ZNK6Twice24areaEv,@function
_ZNK6Twice24areaEv:                     # @_ZNK6Twice24areaEv
# %bb.0:
	li	a0, 2
	ret
.Lfunc_end24:
	.size	_ZNK6Twice24areaEv, .Lfunc_end24-_ZNK6Twice24areaEv
                                        # -- End function
	.section	.text._ZN5ShapeD2Ev,"axG",@progbits,_ZN5ShapeD2Ev,comdat
	.weak	_ZN5ShapeD2Ev                   # -- Begin function _ZN5ShapeD2Ev
	.p2align	1
	.type	_ZN5ShapeD2Ev,@function
_ZN5ShapeD2Ev:                          # @_ZN5ShapeD2Ev
# %bb.0:
	lui	a1, %hi(alive)
	lw	a2, %lo(alive)(a1)
	lui	a3, %hi(_ZTV5Shape+8)
	addi	a3, a3, %lo(_ZTV5Shape+8)
	sw	a3, 0(a0)
	addi	a2, a2, -1
	sw	a2, %lo(alive)(a1)
	ret
.Lfunc_end25:
	.size	_ZN5ShapeD2Ev, .Lfunc_end25-_ZN5ShapeD2Ev
                                        # -- End function
	.section	.text._ZN6HiddenD0Ev,"axG",@progbits,_ZN6HiddenD0Ev,comdat
	.weak	_ZN6HiddenD0Ev                  # -- Begin function _ZN6HiddenD0Ev
	.p2align	1
	.type	_ZN6HiddenD0Ev,@function
_ZN6HiddenD0Ev:                         # @_ZN6HiddenD0Ev
# %bb.0:
	tail	_ZdlPv
.Lfunc_end26:
	.size	_ZN6HiddenD0Ev, .Lfunc_end26-_ZN6HiddenD0Ev
                                        # -- End function
	.section	.text._ZN6Hidden1fEv,"axG",@progbits,_ZN6Hidden1fEv,comdat
	.weak	_ZN6Hidden1fEv                  # -- Begin function _ZN6Hidden1fEv
	.p2align	1
	.type	_ZN6Hidden1fEv,@function
_ZN6Hidden1fEv:                         # @_ZN6Hidden1fEv
# %bb.0:
	ret
.Lfunc_end27:
	.size	_ZN6Hidden1fEv, .Lfunc_end27-_ZN6Hidden1fEv
                                        # -- End function
	.type	alive,@object                   # @alive
	.section	.sbss,"aw",@nobits
	.globl	alive
	.p2align	2, 0x0
alive:
	.word	0                               # 0x0
	.size	alive, 4

	.type	calls,@object                   # @calls
	.globl	calls
	.p2align	2, 0x0
calls:
	.word	0                               # 0x0
	.size	calls, 4

	.type	spare,@object                   # @spare
	.globl	spare
	.p2align	2, 0x0
spare:
	.word	0
	.size	spare, 4

	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"label"
	.size	.L.str, 6

	.type	.L.str.1,@object                # @.str.1
.L.str.1:
	.asciz	"%d %d\n"
	.size	.L.str.1, 7

	.type	_ZTS5Shape,@object              # @_ZTS5Shape
	.section	.rodata._ZTS5Shape,"aG",@progbits,_ZTS5Shape,comdat
	.weak	_ZTS5Shape
_ZTS5Shape:
	.asciz	"5Shape"
	.size	_ZTS5Shape, 7

	.type	_ZTI5Shape,@object              # @_ZTI5Shape
	.section	.rodata._ZTI5Shape,"aG",@progbits,_ZTI5Shape,comdat
	.weak	_ZTI5Shape
	.p2align	2, 0x0
_ZTI5Shape:
	.word	_ZTVN10__cxxabiv117__class_type_infoE+8
	.word	_ZTS5Shape
	.size	_ZTI5Shape, 8

	.type	_ZTS5Named,@object              # @_ZTS5Named
	.section	.rodata._ZTS5Named,"aG",@progbits,_ZTS5Named,comdat
	.weak	_ZTS5Named
_ZTS5Named:
	.asciz	"5Named"
	.size	_ZTS5Named, 7

	.type	_ZTI5Named,@object              # @_ZTI5Named
	.section	.rodata._ZTI5Named,"aG",@progbits,_ZTI5Named,comdat
	.weak	_ZTI5Named
	.p2align	2, 0x0
_ZTI5Named:
	.word	_ZTVN10__cxxabiv117__class_type_infoE+8
	.word	_ZTS5Named
	.size	_ZTI5Named, 8

	.type	_ZTS6Square,@object             # @_ZTS6Square
	.section	.rodata._ZTS6Square,"aG",@progbits,_ZTS6Square,comdat
	.weak	_ZTS6Square
_ZTS6Square:
	.asciz	"6Square"
	.size	_ZTS6Square, 8

	.type	_ZTI6Square,@object             # @_ZTI6Square
	.section	.rodata._ZTI6Square,"aG",@progbits,_ZTI6Square,comdat
	.weak	_ZTI6Square
	.p2align	2, 0x0
_ZTI6Square:
	.word	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.word	_ZTS6Square
	.word	_ZTI5Shape
	.size	_ZTI6Square, 12

	.type	_ZTS5Label,@object              # @_ZTS5Label
	.section	.rodata._ZTS5Label,"aG",@progbits,_ZTS5Label,comdat
	.weak	_ZTS5Label
_ZTS5Label:
	.asciz	"5Label"
	.size	_ZTS5Label, 7

	.type	_ZTI5Label,@object              # @_ZTI5Label
	.section	.rodata._ZTI5Label,"aG",@progbits,_ZTI5Label,comdat
	.weak	_ZTI5Label
	.p2align	2, 0x0
_ZTI5Label:
	.word	_ZTVN10__cxxabiv121__vmi_class_type_infoE+8
	.word	_ZTS5Label
	.word	0                               # 0x0
	.word	2                               # 0x2
	.word	_ZTI6Square
	.word	2                               # 0x2
	.word	_ZTI5Named
	.word	2050                            # 0x802
	.size	_ZTI5Label, 32

	.type	.L.str.2,@object                # @.str.2
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.2:
	.asciz	"%s %d %d %d\n"
	.size	.L.str.2, 13

	.type	.L.str.3,@object                # @.str.3
.L.str.3:
	.asciz	"-"
	.size	.L.str.3, 2

	.type	.L.str.4,@object                # @.str.4
.L.str.4:
	.asciz	"%d\n"
	.size	.L.str.4, 4

	.type	_ZTS4Root,@object               # @_ZTS4Root
	.section	.rodata._ZTS4Root,"aG",@progbits,_ZTS4Root,comdat
	.weak	_ZTS4Root
_ZTS4Root:
	.asciz	"4Root"
	.size	_ZTS4Root, 6

	.type	_ZTI4Root,@object               # @_ZTI4Root
	.section	.rodata._ZTI4Root,"aG",@progbits,_ZTI4Root,comdat
	.weak	_ZTI4Root
	.p2align	2, 0x0
_ZTI4Root:
	.word	_ZTVN10__cxxabiv117__class_type_infoE+8
	.word	_ZTS4Root
	.size	_ZTI4Root, 8

	.type	_ZTS4Left,@object               # @_ZTS4Left
	.section	.rodata._ZTS4Left,"aG",@progbits,_ZTS4Left,comdat
	.weak	_ZTS4Left
_ZTS4Left:
	.asciz	"4Left"
	.size	_ZTS4Left, 6

	.type	_ZTI4Left,@object               # @_ZTI4Left
	.section	.rodata._ZTI4Left,"aG",@progbits,_ZTI4Left,comdat
	.weak	_ZTI4Left
	.p2align	2, 0x0
_ZTI4Left:
	.word	_ZTVN10__cxxabiv121__vmi_class_type_infoE+8
	.word	_ZTS4Left
	.word	0                               # 0x0
	.word	1                               # 0x1
	.word	_ZTI4Root
	.word	4294964227                      # 0xfffff403
	.size	_ZTI4Left, 24

	.type	_ZTS5Right,@object              # @_ZTS5Right
	.section	.rodata._ZTS5Right,"aG",@progbits,_ZTS5Right,comdat
	.weak	_ZTS5Right
_ZTS5Right:
	.asciz	"5Right"
	.size	_ZTS5Right, 7

	.type	_ZTI5Right,@object              # @_ZTI5Right
	.section	.rodata._ZTI5Right,"aG",@progbits,_ZTI5Right,comdat
	.weak	_ZTI5Right
	.p2align	2, 0x0
_ZTI5Right:
	.word	_ZTVN10__cxxabiv121__vmi_class_type_infoE+8
	.word	_ZTS5Right
	.word	0                               # 0x0
	.word	1                               # 0x1
	.word	_ZTI4Root
	.word	4294964227                      # 0xfffff403
	.size	_ZTI5Right, 24

	.type	.L.str.5,@object                # @.str.5
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.5:
	.asciz	"%d %d %d\n"
	.size	.L.str.5, 10

	.type	_ZTS4Both,@object               # @_ZTS4Both
	.section	.rodata._ZTS4Both,"aG",@progbits,_ZTS4Both,comdat
	.weak	_ZTS4Both
_ZTS4Both:
	.asciz	"4Both"
	.size	_ZTS4Both, 6

	.type	_ZTI4Both,@object               # @_ZTI4Both
	.section	.rodata._ZTI4Both,"aG",@progbits,_ZTI4Both,comdat
	.weak	_ZTI4Both
	.p2align	2, 0x0
_ZTI4Both:
	.word	_ZTVN10__cxxabiv121__vmi_class_type_infoE+8
	.word	_ZTS4Both
	.word	2                               # 0x2
	.word	2                               # 0x2
	.word	_ZTI4Left
	.word	2                               # 0x2
	.word	_ZTI5Right
	.word	2050                            # 0x802
	.size	_ZTI4Both, 32

	.type	_ZTS6Twice2,@object             # @_ZTS6Twice2
	.section	.rodata._ZTS6Twice2,"aG",@progbits,_ZTS6Twice2,comdat
	.weak	_ZTS6Twice2
_ZTS6Twice2:
	.asciz	"6Twice2"
	.size	_ZTS6Twice2, 8

	.type	_ZTI6Twice2,@object             # @_ZTI6Twice2
	.section	.rodata._ZTI6Twice2,"aG",@progbits,_ZTI6Twice2,comdat
	.weak	_ZTI6Twice2
	.p2align	2, 0x0
_ZTI6Twice2:
	.word	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.word	_ZTS6Twice2
	.word	_ZTI5Shape
	.size	_ZTI6Twice2, 12

	.type	_ZTS6Hidden,@object             # @_ZTS6Hidden
	.section	.rodata._ZTS6Hidden,"aG",@progbits,_ZTS6Hidden,comdat
	.weak	_ZTS6Hidden
_ZTS6Hidden:
	.asciz	"6Hidden"
	.size	_ZTS6Hidden, 8

	.type	_ZTI6Hidden,@object             # @_ZTI6Hidden
	.section	.rodata._ZTI6Hidden,"aG",@progbits,_ZTI6Hidden,comdat
	.weak	_ZTI6Hidden
	.p2align	2, 0x0
_ZTI6Hidden:
	.word	_ZTVN10__cxxabiv121__vmi_class_type_infoE+8
	.word	_ZTS6Hidden
	.word	0                               # 0x0
	.word	1                               # 0x1
	.word	_ZTI4Root
	.word	0                               # 0x0
	.size	_ZTI6Hidden, 24

	.type	.L.str.6,@object                # @.str.6
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.6:
	.asciz	"%s %s %s\n"
	.size	.L.str.6, 10

	.type	_ZTV6Square,@object             # @_ZTV6Square
	.section	.rodata._ZTV6Square,"aG",@progbits,_ZTV6Square,comdat
	.weak	_ZTV6Square
	.p2align	2, 0x0
_ZTV6Square:
	.word	0
	.word	_ZTI6Square
	.word	_ZN5ShapeD2Ev
	.word	_ZN6SquareD0Ev
	.word	_ZNK6Square4areaEv
	.size	_ZTV6Square, 20

	.type	_ZTV5Shape,@object              # @_ZTV5Shape
	.section	.rodata._ZTV5Shape,"aG",@progbits,_ZTV5Shape,comdat
	.weak	_ZTV5Shape
	.p2align	2, 0x0
_ZTV5Shape:
	.word	0
	.word	_ZTI5Shape
	.word	_ZN5ShapeD2Ev
	.word	_ZN5ShapeD0Ev
	.word	__cxa_pure_virtual
	.size	_ZTV5Shape, 20

	.type	_ZTV5Label,@object              # @_ZTV5Label
	.section	.rodata._ZTV5Label,"aG",@progbits,_ZTV5Label,comdat
	.weak	_ZTV5Label
	.p2align	2, 0x0
_ZTV5Label:
	.word	0
	.word	_ZTI5Label
	.word	_ZN5LabelD2Ev
	.word	_ZN5LabelD0Ev
	.word	_ZNK6Square4areaEv
	.word	4294967288
	.word	_ZTI5Label
	.word	_ZThn8_N5LabelD1Ev
	.word	_ZThn8_N5LabelD0Ev
	.size	_ZTV5Label, 36

	.type	_ZTV5Named,@object              # @_ZTV5Named
	.section	.rodata._ZTV5Named,"aG",@progbits,_ZTV5Named,comdat
	.weak	_ZTV5Named
	.p2align	2, 0x0
_ZTV5Named:
	.word	0
	.word	_ZTI5Named
	.word	_ZN5NamedD2Ev
	.word	_ZN5NamedD0Ev
	.size	_ZTV5Named, 16

	.type	.L.str.7,@object                # @.str.7
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.7:
	.asciz	"bye %s\n"
	.size	.L.str.7, 8

	.type	_ZTV6Twice1,@object             # @_ZTV6Twice1
	.section	.rodata._ZTV6Twice1,"aG",@progbits,_ZTV6Twice1,comdat
	.weak	_ZTV6Twice1
	.p2align	2, 0x0
_ZTV6Twice1:
	.word	0
	.word	_ZTI6Twice1
	.word	_ZN5ShapeD2Ev
	.word	_ZN6Twice1D0Ev
	.word	_ZNK6Twice14areaEv
	.size	_ZTV6Twice1, 20

	.type	_ZTS6Twice1,@object             # @_ZTS6Twice1
	.section	.rodata._ZTS6Twice1,"aG",@progbits,_ZTS6Twice1,comdat
	.weak	_ZTS6Twice1
_ZTS6Twice1:
	.asciz	"6Twice1"
	.size	_ZTS6Twice1, 8

	.type	_ZTI6Twice1,@object             # @_ZTI6Twice1
	.section	.rodata._ZTI6Twice1,"aG",@progbits,_ZTI6Twice1,comdat
	.weak	_ZTI6Twice1
	.p2align	2, 0x0
_ZTI6Twice1:
	.word	_ZTVN10__cxxabiv120__si_class_type_infoE+8
	.word	_ZTS6Twice1
	.word	_ZTI5Shape
	.size	_ZTI6Twice1, 12

	.type	_ZTV4Both,@object               # @_ZTV4Both
	.section	.rodata._ZTV4Both,"aG",@progbits,_ZTV4Both,comdat
	.weak	_ZTV4Both
	.p2align	2, 0x0
_ZTV4Both:
	.word	16
	.word	0
	.word	_ZTI4Both
	.word	_ZN4BothD1Ev
	.word	_ZN4BothD0Ev
	.word	8
	.word	4294967288
	.word	_ZTI4Both
	.word	_ZThn8_N4BothD1Ev
	.word	_ZThn8_N4BothD0Ev
	.word	4294967280
	.word	4294967280
	.word	_ZTI4Both
	.word	_ZTv0_n12_N4BothD1Ev
	.word	_ZTv0_n12_N4BothD0Ev
	.size	_ZTV4Both, 60

	.type	_ZTV3Two,@object                # @_ZTV3Two
	.section	.rodata._ZTV3Two,"aG",@progbits,_ZTV3Two,comdat
	.weak	_ZTV3Two
	.p2align	2, 0x0
_ZTV3Two:
	.word	0
	.word	_ZTI3Two
	.word	_ZN3TwoD2Ev
	.word	_ZN3TwoD0Ev
	.word	_ZNK6Twice14areaEv
	.word	4294967292
	.word	_ZTI3Two
	.word	_ZThn4_N3TwoD1Ev
	.word	_ZThn4_N3TwoD0Ev
	.word	_ZNK6Twice24areaEv
	.size	_ZTV3Two, 40

	.type	_ZTS3Two,@object                # @_ZTS3Two
	.section	.rodata._ZTS3Two,"aG",@progbits,_ZTS3Two,comdat
	.weak	_ZTS3Two
_ZTS3Two:
	.asciz	"3Two"
	.size	_ZTS3Two, 5

	.type	_ZTI3Two,@object                # @_ZTI3Two
	.section	.rodata._ZTI3Two,"aG",@progbits,_ZTI3Two,comdat
	.weak	_ZTI3Two
	.p2align	2, 0x0
_ZTI3Two:
	.word	_ZTVN10__cxxabiv121__vmi_class_type_infoE+8
	.word	_ZTS3Two
	.word	1                               # 0x1
	.word	2                               # 0x2
	.word	_ZTI6Twice1
	.word	2                               # 0x2
	.word	_ZTI6Twice2
	.word	1026                            # 0x402
	.size	_ZTI3Two, 32

	.type	_ZTV6Hidden,@object             # @_ZTV6Hidden
	.section	.rodata._ZTV6Hidden,"aG",@progbits,_ZTV6Hidden,comdat
	.weak	_ZTV6Hidden
	.p2align	2, 0x0
_ZTV6Hidden:
	.word	0
	.word	_ZTI6Hidden
	.word	_ZN4RootD2Ev
	.word	_ZN6HiddenD0Ev
	.word	_ZN6Hidden1fEv
	.size	_ZTV6Hidden, 20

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
	.addrsig_sym _Z4morev
	.addrsig_sym __gxx_personality_v0
	.addrsig_sym _Unwind_Resume
	.addrsig_sym _ZTVN10__cxxabiv117__class_type_infoE
	.addrsig_sym _ZTS5Shape
	.addrsig_sym _ZTI5Shape
	.addrsig_sym _ZTS5Named
	.addrsig_sym _ZTI5Named
	.addrsig_sym _ZTVN10__cxxabiv120__si_class_type_infoE
	.addrsig_sym _ZTS6Square
	.addrsig_sym _ZTI6Square
	.addrsig_sym _ZTVN10__cxxabiv121__vmi_class_type_infoE
	.addrsig_sym _ZTS5Label
	.addrsig_sym _ZTI5Label
	.addrsig_sym _ZTS4Root
	.addrsig_sym _ZTI4Root
	.addrsig_sym _ZTS4Left
	.addrsig_sym _ZTI4Left
	.addrsig_sym _ZTS5Right
	.addrsig_sym _ZTI5Right
	.addrsig_sym _ZTS4Both
	.addrsig_sym _ZTI4Both
	.addrsig_sym _ZTS6Twice2
	.addrsig_sym _ZTI6Twice2
	.addrsig_sym _ZTS6Hidden
	.addrsig_sym _ZTI6Hidden
	.addrsig_sym _ZSt7nothrow
	.addrsig_sym _ZTS6Twice1
	.addrsig_sym _ZTI6Twice1
	.addrsig_sym _ZTS3Two
	.addrsig_sym _ZTI3Two
