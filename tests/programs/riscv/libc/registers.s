	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_c2p0"
	.file	"registers.cpp"
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -304
	.cfi_def_cfa_offset 304
	sw	ra, 300(sp)                     # 4-byte Folded Spill
	sw	s0, 296(sp)                     # 4-byte Folded Spill
	sw	s1, 292(sp)                     # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	addi	a0, sp, 156
	li	a2, 136
	li	s0, 0
	li	a1, 0
	call	memset
	lui	a0, %hi(_ZL4lookiP9siginfo_tPv)
	addi	a0, a0, %lo(_ZL4lookiP9siginfo_tPv)
	sw	a0, 152(sp)
	li	a0, 4
	sw	a0, 284(sp)
	li	a0, 11
	addi	a1, sp, 152
	li	a2, 0
	call	sigaction
	addi	s1, sp, 24
	mv	a0, s1
	call	sigemptyset
	li	a1, 10
	mv	a0, s1
	call	sigaddset
	li	a0, 0
	mv	a1, s1
	li	a2, 0
	call	sigprocmask
	lui	a0, 261952
	sw	a0, 20(sp)
	sw	zero, 16(sp)
	lui	a0, %hi(_ZL5frame)
	addi	a1, sp, 16
	sw	a1, %lo(_ZL5frame)(a0)
	lui	a0, %hi(_ZL4back)
	addi	a0, a0, %lo(_ZL4back)
	li	a1, 1
	call	__sigsetjmp
	bnez	a0, .LBB0_2
# %bb.1:
	li	a1, 0
	#APP
	li	t0, 18
	li	t1, 34
	li	t2, -4
	li	t3, 16
	li	t4, 6
	lw	a0, 16(sp)
	.globl	fault_at
fault_at:
	lw	t0, 0(t3)
	li	t0, 0
	li	t1, 0
	li	t2, 0
	li	t3, 0
	li	t4, 0

	#NO_APP
.LBB0_2:
	sw	zero, 12(sp)
	lui	a0, %hi(.L__const.main.few)
	addi	a0, a0, %lo(.L__const.main.few)
	addi	a1, sp, 12
	call	_ZL4halfPdiPi
	lw	a4, 12(sp)
	mv	a2, a0
	lui	a0, %hi(.L.str)
	addi	a0, a0, %lo(.L.str)
	mv	a3, a1
	call	printf
	li	a0, 0
	lw	ra, 300(sp)                     # 4-byte Folded Reload
	lw	s0, 296(sp)                     # 4-byte Folded Reload
	lw	s1, 292(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 304
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL4lookiP9siginfo_tPv
	.type	_ZL4lookiP9siginfo_tPv,@function
_ZL4lookiP9siginfo_tPv:                 # @_ZL4lookiP9siginfo_tPv
# %bb.0:
	addi	sp, sp, -64
	sw	ra, 60(sp)                      # 4-byte Folded Spill
	sw	s0, 56(sp)                      # 4-byte Folded Spill
	sw	s1, 52(sp)                      # 4-byte Folded Spill
	sw	s2, 48(sp)                      # 4-byte Folded Spill
	sw	s3, 44(sp)                      # 4-byte Folded Spill
	sw	s4, 40(sp)                      # 4-byte Folded Spill
	sw	s5, 36(sp)                      # 4-byte Folded Spill
	sw	s6, 32(sp)                      # 4-byte Folded Spill
	sw	s7, 28(sp)                      # 4-byte Folded Spill
	sw	s8, 24(sp)                      # 4-byte Folded Spill
	sw	s9, 20(sp)                      # 4-byte Folded Spill
	mv	s1, a2
	lw	s8, 160(a2)
	lw	s9, 168(a2)
	lw	a2, 180(a2)
	lw	s7, 184(s1)
	lw	s3, 188(s1)
	lw	s4, 272(s1)
	lw	s5, 276(s1)
	mv	s6, a1
	mv	s2, a0
	lui	a0, %hi(.L.str.1)
	addi	s0, a0, %lo(.L.str.1)
	mv	a0, s0
	mv	a1, a2
	call	printf
	mv	a0, s0
	mv	a1, s7
	call	printf
	mv	a0, s0
	mv	a1, s3
	call	printf
	mv	a0, s0
	mv	a1, s4
	call	printf
	mv	a0, s0
	mv	a1, s5
	call	printf
	addi	a0, s1, 20
	lui	a1, %hi(fault_at)
	lui	a2, %hi(_ZL5frame)
	lw	a2, %lo(_ZL5frame)(a2)
	addi	a1, a1, %lo(fault_at)
	sub	s0, s8, a1
	lw	s3, 12(s6)
	sub	a1, a2, s9
	lui	a3, 1
	slt	a1, a1, a3
	sub	a2, s9, a2
	slt	s1, a2, a3
	and	s1, s1, a1
	li	a1, 10
	call	sigismember
	li	a1, 1
	sw	a1, 4(sp)
	lui	a1, %hi(.L.str.2)
	addi	a1, a1, %lo(.L.str.2)
	lui	a5, 262208
	sw	a0, 0(sp)
	mv	a0, a1
	mv	a1, s2
	mv	a2, s0
	li	a4, 0
	mv	a6, s3
	mv	a7, s1
	call	printf
	lui	a0, %hi(_ZL4back)
	addi	a0, a0, %lo(_ZL4back)
	li	a1, 1
	call	siglongjmp
.Lfunc_end1:
	.size	_ZL4lookiP9siginfo_tPv, .Lfunc_end1-_ZL4lookiP9siginfo_tPv
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL4halfPdiPi
	.type	_ZL4halfPdiPi,@function
_ZL4halfPdiPi:                          # @_ZL4halfPdiPi
# %bb.0:
	addi	sp, sp, -32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	sw	s2, 16(sp)                      # 4-byte Folded Spill
	sw	s3, 12(sp)                      # 4-byte Folded Spill
	sw	s4, 8(sp)                       # 4-byte Folded Spill
	mv	s2, a1
	mv	s1, a0
	lw	s4, 0(a1)
	lw	a0, 0(a0)
	lw	a1, 4(s1)
	lui	a3, 261632
	li	a2, 0
	call	__muldf3
	li	a2, 0
	li	a3, 0
	call	__adddf3
	lw	a2, 8(s1)
	lw	a4, 12(s1)
	mv	s0, a0
	mv	s3, a1
	lui	a3, 261632
	mv	a0, a2
	mv	a1, a4
	li	a2, 0
	call	__muldf3
	mv	a2, s0
	mv	a3, s3
	call	__adddf3
	lw	a2, 16(s1)
	lw	a4, 20(s1)
	mv	s0, a0
	mv	s3, a1
	lui	a3, 261632
	mv	a0, a2
	mv	a1, a4
	li	a2, 0
	call	__muldf3
	mv	a2, s0
	mv	a3, s3
	call	__adddf3
	lw	a2, 24(s1)
	lw	a4, 28(s1)
	mv	s0, a0
	mv	s1, a1
	lui	a3, 261632
	mv	a0, a2
	mv	a1, a4
	li	a2, 0
	call	__muldf3
	mv	a2, s0
	mv	a3, s1
	call	__adddf3
	addi	s4, s4, 6
	sw	s4, 0(s2)
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.Lfunc_end2:
	.size	_ZL4halfPdiPi, .Lfunc_end2-_ZL4halfPdiPi
                                        # -- End function
	.type	_ZL5frame,@object               # @_ZL5frame
	.section	.sbss,"aw",@nobits
	.p2align	2, 0x0
_ZL5frame:
	.word	0
	.size	_ZL5frame, 4

	.type	_ZL4back,@object                # @_ZL4back
	.local	_ZL4back
	.comm	_ZL4back,392,8
	.type	.L__const.main.few,@object      # @__const.main.few
	.section	.rodata.cst32,"aM",@progbits,32
	.p2align	3, 0x0
.L__const.main.few:
	.quad	0x3ff0000000000000              # double 1
	.quad	0x4000000000000000              # double 2
	.quad	0x4008000000000000              # double 3
	.quad	0x4010000000000000              # double 4
	.size	.L__const.main.few, 32

	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"%g %d\n"
	.size	.L.str, 7

	.type	.L.str.1,@object                # @.str.1
.L.str.1:
	.asciz	"%x "
	.size	.L.str.1, 4

	.type	.L.str.2,@object                # @.str.2
.L.str.2:
	.asciz	"signal %d at %d float %g address %d stack %d mask %d more %d\n"
	.size	.L.str.2, 62

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym _ZL4lookiP9siginfo_tPv
	.addrsig_sym _ZL4back
	.addrsig_sym fault_at
