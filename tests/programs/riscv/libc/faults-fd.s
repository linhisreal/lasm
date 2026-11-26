# exit: 7
	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"faults.cpp"
	.globl	_Z4loadPV1N                     # -- Begin function _Z4loadPV1N
	.p2align	1
	.type	_Z4loadPV1N,@function
_Z4loadPV1N:                            # @_Z4loadPV1N
# %bb.0:
	lw	a0, 16(a0)
	ret
.Lfunc_end0:
	.size	_Z4loadPV1N, .Lfunc_end0-_Z4loadPV1N
                                        # -- End function
	.globl	_Z4deepP1Ni                     # -- Begin function _Z4deepP1Ni
	.p2align	1
	.type	_Z4deepP1Ni,@function
_Z4deepP1Ni:                            # @_Z4deepP1Ni
# %bb.0:
	addi	sp, sp, -320
	sw	ra, 316(sp)                     # 4-byte Folded Spill
	sw	s0, 312(sp)                     # 4-byte Folded Spill
	sw	s1, 308(sp)                     # 4-byte Folded Spill
	sw	s2, 304(sp)                     # 4-byte Folded Spill
	mv	s0, a1
	mv	s1, a0
	addi	a0, sp, 4
	li	a2, 300
	addi	s2, sp, 4
	call	memset
	beqz	s0, .LBB1_2
# %bb.1:
	addi	a1, s0, -1
	mv	a0, s1
	call	_Z4deepP1Ni
	add	s0, s0, s2
	lbu	a1, 0(s0)
	add	a0, a0, a1
	lw	ra, 316(sp)                     # 4-byte Folded Reload
	lw	s0, 312(sp)                     # 4-byte Folded Reload
	lw	s1, 308(sp)                     # 4-byte Folded Reload
	lw	s2, 304(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 320
	ret
.LBB1_2:
	mv	a0, s1
	lw	ra, 316(sp)                     # 4-byte Folded Reload
	lw	s0, 312(sp)                     # 4-byte Folded Reload
	lw	s1, 308(sp)                     # 4-byte Folded Reload
	lw	s2, 304(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 320
	tail	_Z4loadPV1N
.Lfunc_end1:
	.size	_Z4deepP1Ni, .Lfunc_end1-_Z4deepP1Ni
                                        # -- End function
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -176
	.cfi_def_cfa_offset 176
	sw	ra, 172(sp)                     # 4-byte Folded Spill
	sw	s0, 168(sp)                     # 4-byte Folded Spill
	sw	s1, 164(sp)                     # 4-byte Folded Spill
	sw	s2, 160(sp)                     # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	addi	a0, sp, 24
	li	a2, 136
	li	s0, 0
	li	a1, 0
	call	memset
	lui	a0, %hi(_ZL4telliP9siginfo_tPv)
	addi	a0, a0, %lo(_ZL4telliP9siginfo_tPv)
	sw	a0, 20(sp)
	li	s2, 4
	sw	s2, 152(sp)
	li	a0, 11
	addi	s1, sp, 20
	mv	a1, s1
	li	a2, 0
	call	sigaction
	mv	a0, s2
	mv	a1, s1
	li	a2, 0
	call	sigaction
	li	a0, 5
	mv	a1, s1
	li	a2, 0
	call	sigaction
	li	a0, 8
	mv	a1, s1
	li	a2, 0
	call	sigaction
	lui	a0, %hi(_ZL4back)
	addi	a0, a0, %lo(_ZL4back)
	li	a1, 1
	call	__sigsetjmp
	beqz	a0, .LBB2_2
# %bb.1:
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	li	a1, 5
	j	.LBB2_3
.LBB2_2:
	call	_Z4loadPV1N.specialized.1
	mv	a1, a0
	lui	a0, %hi(.L.str)
	addi	a0, a0, %lo(.L.str)
.LBB2_3:
	call	printf
	lui	a0, %hi(_ZL4back)
	addi	a0, a0, %lo(_ZL4back)
	li	a1, 1
	call	__sigsetjmp
	beqz	a0, .LBB2_5
# %bb.4:
	lui	a0, %hi(.L.str.2)
	addi	a0, a0, %lo(.L.str.2)
	call	puts
	j	.LBB2_6
.LBB2_5:
	li	a1, 9
	call	_Z4deepP1Ni
	mv	a1, a0
	lui	a0, %hi(.L.str)
	addi	a0, a0, %lo(.L.str)
	call	printf
.LBB2_6:
	lui	a0, %hi(_ZL4back)
	addi	a0, a0, %lo(_ZL4back)
	li	a1, 1
	call	__sigsetjmp
	beqz	a0, .LBB2_8
# %bb.7:
	lui	a0, %hi(.L.str.3)
	addi	a0, a0, %lo(.L.str.3)
	call	puts
	j	.LBB2_9
.LBB2_8:
	li	a0, 16
	jalr	a0
.LBB2_9:
	li	s0, 300
	j	.LBB2_11
.LBB2_10:                               #   in Loop: Header=BB2_11 Depth=1
	addi	a0, s0, -1
	mv	s0, a0
	beqz	a0, .LBB2_13
.LBB2_11:                               # =>This Inner Loop Header: Depth=1
	lui	a0, %hi(_ZL4back)
	addi	a0, a0, %lo(_ZL4back)
	li	a1, 1
	call	__sigsetjmp
	bnez	a0, .LBB2_10
# %bb.12:                               #   in Loop: Header=BB2_11 Depth=1
	lui	a0, %hi(_ZZ4mainEN3$_08__invokeEi)
	addi	a1, a0, %lo(_ZZ4mainEN3$_08__invokeEi)
	li	a0, 11
	call	signal
	call	_Z4loadPV1N.specialized.1
	j	.LBB2_10
.LBB2_13:
	lui	a0, %hi(_ZL5count)
	lw	a1, %lo(_ZL5count)(a0)
	lui	a0, %hi(.L.str)
	addi	a0, a0, %lo(.L.str)
	call	printf
	lui	s0, 16
	mv	a0, s0
	call	malloc
	li	s1, 0
	sw	zero, 12(sp)
	sw	a0, 8(sp)
	sw	s0, 16(sp)
	addi	a0, sp, 8
	li	a1, 0
	call	sigaltstack
	lui	a0, %hi(_ZZ4mainEN3$_18__invokeEiP9siginfo_tPv)
	addi	a0, a0, %lo(_ZZ4mainEN3$_18__invokeEiP9siginfo_tPv)
	sw	a0, 20(sp)
	lui	a0, 32768
	addi	a0, a0, 4
	sw	a0, 152(sp)
	li	a0, 11
	addi	a1, sp, 20
	li	a2, 0
	call	sigaction
	lui	a0, %hi(_ZL4back)
	addi	a0, a0, %lo(_ZL4back)
	li	a1, 1
	call	__sigsetjmp
	bnez	a0, .LBB2_15
# %bb.14:
	call	_Z4loadPV1N.specialized.1
.LBB2_15:
	lui	a0, %hi(_ZL4lasti)
	addi	a1, a0, %lo(_ZL4lasti)
	li	a0, 6
	call	signal
	lui	a0, %hi(_ZZ4mainEN3$_28__invokeEi)
	addi	a1, a0, %lo(_ZZ4mainEN3$_28__invokeEi)
	li	a0, 11
	call	signal
	call	_Z4loadPV1N.specialized.1
	lui	a0, %hi(.L.str.4)
	addi	a0, a0, %lo(.L.str.4)
	call	puts
	li	a0, 0
	lw	ra, 172(sp)                     # 4-byte Folded Reload
	lw	s0, 168(sp)                     # 4-byte Folded Reload
	lw	s1, 164(sp)                     # 4-byte Folded Reload
	lw	s2, 160(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 176
	ret
.Lfunc_end2:
	.size	main, .Lfunc_end2-main
	.cfi_endproc
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL4telliP9siginfo_tPv
	.type	_ZL4telliP9siginfo_tPv,@function
_ZL4telliP9siginfo_tPv:                 # @_ZL4telliP9siginfo_tPv
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	lw	a2, 8(a1)
	li	a3, 11
	mv	s0, a0
	bne	a0, a3, .LBB3_3
# %bb.1:
	lw	a0, 12(a1)
	li	a1, 16
	beq	a0, a1, .LBB3_4
# %bb.2:
	lui	a0, %hi(.L.str.7)
	addi	a3, a0, %lo(.L.str.7)
	j	.LBB3_5
.LBB3_3:
	lui	a0, %hi(.L.str.8)
	addi	a3, a0, %lo(.L.str.8)
	j	.LBB3_5
.LBB3_4:
	lui	a0, %hi(.L.str.6)
	addi	a3, a0, %lo(.L.str.6)
.LBB3_5:
	lui	a0, %hi(.L.str.5)
	addi	a0, a0, %lo(.L.str.5)
	mv	a1, s0
	call	printf
	lui	a0, %hi(_ZL5count)
	lw	a1, %lo(_ZL5count)(a0)
	addi	a1, a1, 1
	sw	a1, %lo(_ZL5count)(a0)
	lui	a0, %hi(_ZL4back)
	addi	a0, a0, %lo(_ZL4back)
	mv	a1, s0
	call	siglongjmp
.Lfunc_end3:
	.size	_ZL4telliP9siginfo_tPv, .Lfunc_end3-_ZL4telliP9siginfo_tPv
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL4lasti
	.type	_ZL4lasti,@function
_ZL4lasti:                              # @_ZL4lasti
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	lui	a0, %hi(.L.str.10)
	addi	a0, a0, %lo(.L.str.10)
	call	puts
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	li	a0, 7
	call	_Exit
.Lfunc_end4:
	.size	_ZL4lasti, .Lfunc_end4-_ZL4lasti
                                        # -- End function
	.p2align	1                               # -- Begin function _ZZ4mainEN3$_08__invokeEi
	.type	_ZZ4mainEN3$_08__invokeEi,@function
_ZZ4mainEN3$_08__invokeEi:              # @"_ZZ4mainEN3$_08__invokeEi"
# %bb.0:
	lui	a0, %hi(_ZL5count)
	lw	a1, %lo(_ZL5count)(a0)
	addi	a1, a1, 1
	sw	a1, %lo(_ZL5count)(a0)
	lui	a0, %hi(_ZL4back)
	addi	a0, a0, %lo(_ZL4back)
	li	a1, 1
	call	siglongjmp
.Lfunc_end5:
	.size	_ZZ4mainEN3$_08__invokeEi, .Lfunc_end5-_ZZ4mainEN3$_08__invokeEi
                                        # -- End function
	.p2align	1                               # -- Begin function _ZZ4mainEN3$_18__invokeEiP9siginfo_tPv
	.type	_ZZ4mainEN3$_18__invokeEiP9siginfo_tPv,@function
_ZZ4mainEN3$_18__invokeEiP9siginfo_tPv: # @"_ZZ4mainEN3$_18__invokeEiP9siginfo_tPv"
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	mv	a1, a0
	lui	a0, %hi(.L.str.9)
	addi	a0, a0, %lo(.L.str.9)
	call	printf
	lui	a0, %hi(_ZL4back)
	addi	a0, a0, %lo(_ZL4back)
	li	a1, 2
	call	siglongjmp
.Lfunc_end6:
	.size	_ZZ4mainEN3$_18__invokeEiP9siginfo_tPv, .Lfunc_end6-_ZZ4mainEN3$_18__invokeEiP9siginfo_tPv
                                        # -- End function
	.p2align	1                               # -- Begin function _ZZ4mainEN3$_28__invokeEi
	.type	_ZZ4mainEN3$_28__invokeEi,@function
_ZZ4mainEN3$_28__invokeEi:              # @"_ZZ4mainEN3$_28__invokeEi"
# %bb.0:
	call	abort
.Lfunc_end7:
	.size	_ZZ4mainEN3$_28__invokeEi, .Lfunc_end7-_ZZ4mainEN3$_28__invokeEi
                                        # -- End function
	.p2align	1                               # -- Begin function _Z4loadPV1N.specialized.1
	.type	_Z4loadPV1N.specialized.1,@function
_Z4loadPV1N.specialized.1:              # @_Z4loadPV1N.specialized.1
# %bb.0:
	lw	a0, 16(zero)
	ret
.Lfunc_end8:
	.size	_Z4loadPV1N.specialized.1, .Lfunc_end8-_Z4loadPV1N.specialized.1
                                        # -- End function
	.type	_ZL4back,@object                # @_ZL4back
	.local	_ZL4back
	.comm	_ZL4back,392,8
	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"%d\n"
	.size	.L.str, 4

	.type	.L.str.1,@object                # @.str.1
.L.str.1:
	.asciz	"back %d\n"
	.size	.L.str.1, 9

	.type	.L.str.2,@object                # @.str.2
.L.str.2:
	.asciz	"deep"
	.size	.L.str.2, 5

	.type	.L.str.3,@object                # @.str.3
.L.str.3:
	.asciz	"jump"
	.size	.L.str.3, 5

	.type	_ZL5count,@object               # @_ZL5count
	.section	.sbss,"aw",@nobits
	.p2align	2, 0x0
_ZL5count:
	.word	0                               # 0x0
	.size	_ZL5count, 4

	.type	.L.str.4,@object                # @.str.4
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.4:
	.asciz	"no"
	.size	.L.str.4, 3

	.type	.L.str.5,@object                # @.str.5
.L.str.5:
	.asciz	"signal %d code %d %s\n"
	.size	.L.str.5, 22

	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"16"
	.size	.L.str.6, 3

	.type	.L.str.7,@object                # @.str.7
.L.str.7:
	.asciz	"other"
	.size	.L.str.7, 6

	.type	.L.str.8,@object                # @.str.8
.L.str.8:
	.asciz	"-"
	.size	.L.str.8, 2

	.type	.L.str.9,@object                # @.str.9
.L.str.9:
	.asciz	"own %d\n"
	.size	.L.str.9, 8

	.type	.L.str.10,@object               # @.str.10
.L.str.10:
	.asciz	"bye"
	.size	.L.str.10, 4

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym _ZL4telliP9siginfo_tPv
	.addrsig_sym _ZL4lasti
	.addrsig_sym _ZZ4mainEN3$_08__invokeEi
	.addrsig_sym _ZZ4mainEN3$_18__invokeEiP9siginfo_tPv
	.addrsig_sym _ZZ4mainEN3$_28__invokeEi
	.addrsig_sym _ZL4back
	.addrsig_sym _ZL5count
