# exit: 0
	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"alarms.cpp"
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -144
	.cfi_def_cfa_offset 144
	sw	ra, 140(sp)                     # 4-byte Folded Spill
	sw	s0, 136(sp)                     # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	addi	a0, sp, 128
	call	pipe
	call	fork
	beqz	a0, .LBB0_21
# %bb.1:
	mv	a1, a0
	lui	a0, %hi(.L.str)
	addi	a0, a0, %lo(.L.str)
	call	_ZL4tellPKci
	call	fork
	beqz	a0, .LBB0_17
# %bb.2:
	mv	a1, a0
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	call	_ZL4tellPKci
	call	fork
	beqz	a0, .LBB0_18
# %bb.3:
	mv	a1, a0
	lui	a0, %hi(.L.str.2)
	addi	a0, a0, %lo(.L.str.2)
	call	_ZL4tellPKci
	call	fork
	beqz	a0, .LBB0_19
# %bb.4:
	mv	a1, a0
	lui	a0, %hi(.L.str.3)
	addi	a0, a0, %lo(.L.str.3)
	call	_ZL4tellPKci
	call	fork
	beqz	a0, .LBB0_20
# %bb.5:
	mv	a1, a0
	lui	a0, %hi(.L.str.4)
	addi	a0, a0, %lo(.L.str.4)
	call	_ZL4tellPKci
	call	fork
	mv	s0, a0
	bnez	a0, .LBB0_7
# %bb.6:
	lui	a0, 5
	addi	a0, a0, -480
	li	a1, 0
	call	ualarm
	lui	a0, %hi(.L.str.5)
	addi	a0, a0, %lo(.L.str.5)
	lui	a1, %hi(.L.str.6)
	addi	a1, a1, %lo(.L.str.6)
	lui	a2, %hi(.L.str.7)
	addi	a2, a2, %lo(.L.str.7)
	li	a3, 0
	call	execl
.LBB0_7:
	lui	a0, %hi(.L.str.8)
	addi	a0, a0, %lo(.L.str.8)
	mv	a1, s0
	call	_ZL4tellPKci
	call	fork
	mv	s0, a0
	bnez	a0, .LBB0_9
# %bb.8:
	lw	a0, 128(sp)
	li	a1, 0
	call	dup2
	lui	a0, 5
	addi	a0, a0, -480
	li	a1, 0
	call	ualarm
	lui	a0, %hi(.L.str.9)
	addi	a0, a0, %lo(.L.str.9)
	lui	a1, %hi(.L.str.10)
	addi	a1, a1, %lo(.L.str.10)
	li	a2, 0
	call	execl
.LBB0_9:
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
	mv	a1, s0
	call	_ZL4tellPKci
	call	fork
	mv	s0, a0
	bnez	a0, .LBB0_11
# %bb.10:
	lui	a0, 5
	addi	a0, a0, -480
	li	a1, 0
	call	ualarm
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	lui	a1, %hi(.L.str.13)
	addi	a1, a1, %lo(.L.str.13)
	lui	a2, %hi(.L.str.14)
	addi	a2, a2, %lo(.L.str.14)
	lui	a3, %hi(.L.str.15)
	addi	a3, a3, %lo(.L.str.15)
	li	a4, 0
	call	execl
.LBB0_11:
	lui	a0, %hi(.L.str.16)
	addi	a0, a0, %lo(.L.str.16)
	mv	a1, s0
	call	_ZL4tellPKci
	call	fork
	mv	s0, a0
	bnez	a0, .LBB0_13
# %bb.12:
	li	a0, 14
	li	a1, 1
	call	signal
	lui	a0, 5
	addi	a0, a0, -480
	li	a1, 0
	call	ualarm
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	lui	a1, %hi(.L.str.13)
	addi	a1, a1, %lo(.L.str.13)
	lui	a2, %hi(.L.str.14)
	addi	a2, a2, %lo(.L.str.14)
	lui	a3, %hi(.L.str.17)
	addi	a3, a3, %lo(.L.str.17)
	li	a4, 0
	call	execl
.LBB0_13:
	lui	a0, %hi(.L.str.18)
	addi	a0, a0, %lo(.L.str.18)
	mv	a1, s0
	call	_ZL4tellPKci
	call	fork
	mv	s0, a0
	bnez	a0, .LBB0_15
# %bb.14:
	lui	a0, 5
	addi	a0, a0, -480
	li	a1, 0
	call	ualarm
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	lui	a1, %hi(.L.str.13)
	addi	a1, a1, %lo(.L.str.13)
	lui	a2, %hi(.L.str.14)
	addi	a2, a2, %lo(.L.str.14)
	lui	a3, %hi(.L.str.19)
	addi	a3, a3, %lo(.L.str.19)
	li	a4, 0
	call	execl
.LBB0_15:
	lui	a0, %hi(.L.str.20)
	addi	a0, a0, %lo(.L.str.20)
	mv	a1, s0
	call	_ZL4tellPKci
	li	a0, 100
	call	alarm
	call	fork
	beqz	a0, .LBB0_22
# %bb.16:
	mv	a1, a0
	lui	a0, %hi(.L.str.21)
	addi	a0, a0, %lo(.L.str.21)
	call	_ZL4tellPKci
	li	a0, 0
	call	alarm
	mv	a1, a0
	lui	a0, %hi(.L.str.22)
	addi	a0, a0, %lo(.L.str.22)
	call	printf
	li	a0, 0
	lw	ra, 140(sp)                     # 4-byte Folded Reload
	lw	s0, 136(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 144
	ret
.LBB0_17:
	lui	a0, %hi(_ZL2oni)
	addi	a1, a0, %lo(_ZL2oni)
	li	a0, 14
	call	signal
	j	.LBB0_21
.LBB0_18:
	lui	a0, 5
	addi	a0, a0, -480
	li	a1, 0
	call	ualarm
	lw	a0, 128(sp)
	mv	a1, sp
	li	a2, 1
	call	read
	li	a0, 7
	call	_exit
.LBB0_19:
	mv	a0, sp
	call	sigemptyset
	lui	a0, %hi(_ZL2oni)
	addi	a1, a0, %lo(_ZL2oni)
	li	a0, 14
	call	signal
	lui	a0, 5
	addi	a0, a0, -480
	li	a1, 0
	call	ualarm
	mv	a0, sp
	call	sigsuspend
	call	__errno_location
	lw	a0, 0(a0)
	addi	a0, a0, -4
	seqz	a0, a0
	call	_exit
.LBB0_20:
	call	fork
	bnez	a0, .LBB0_23
.LBB0_21:
	lui	a0, 5
	addi	a0, a0, -480
	li	a1, 0
	call	ualarm
	call	pause
	li	a0, 7
	call	_exit
.LBB0_22:
	call	alarm
	call	_exit
.LBB0_23:
	mv	a0, sp
	call	wait
	lw	a0, 0(sp)
	andi	a0, a0, 127
	call	_exit
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL4tellPKci
	.type	_ZL4tellPKci,@function
_ZL4tellPKci:                           # @_ZL4tellPKci
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -32
	.cfi_def_cfa_offset 32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	sw	s2, 16(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	mv	s0, a1
	mv	s2, a0
	li	a0, -1
	sw	a0, 12(sp)
	call	__errno_location
	mv	s1, a0
	sw	zero, 0(a0)
	addi	a1, sp, 12
	mv	a0, s0
	li	a2, 0
	call	waitpid
	lw	a3, 0(s1)
	xor	a0, a0, s0
	seqz	a2, a0
	lui	a0, %hi(.L.str.23)
	addi	a0, a0, %lo(.L.str.23)
	mv	a1, s2
	call	printf
	lw	a0, 12(sp)
	andi	a1, a0, 127
	slli	a2, a1, 24
	lui	a3, 4096
	add	a2, a2, a3
	lui	a3, 8192
	blt	a2, a3, .LBB1_2
# %bb.1:
	lui	a0, %hi(.L.str.24)
	addi	a0, a0, %lo(.L.str.24)
	j	.LBB1_3
.LBB1_2:
	slli	a0, a0, 16
	srli	a1, a0, 24
	lui	a0, %hi(.L.str.25)
	addi	a0, a0, %lo(.L.str.25)
.LBB1_3:
	call	printf
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.Lfunc_end1:
	.size	_ZL4tellPKci, .Lfunc_end1-_ZL4tellPKci
	.cfi_endproc
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL2oni
	.type	_ZL2oni,@function
_ZL2oni:                                # @_ZL2oni
# %bb.0:
	ret
.Lfunc_end2:
	.size	_ZL2oni, .Lfunc_end2-_ZL2oni
                                        # -- End function
	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"pause"
	.size	.L.str, 6

	.type	.L.str.1,@object                # @.str.1
.L.str.1:
	.asciz	"handled"
	.size	.L.str.1, 8

	.type	.L.str.2,@object                # @.str.2
.L.str.2:
	.asciz	"read"
	.size	.L.str.2, 5

	.type	.L.str.3,@object                # @.str.3
.L.str.3:
	.asciz	"sigsuspend"
	.size	.L.str.3, 11

	.type	.L.str.4,@object                # @.str.4
.L.str.4:
	.asciz	"grandchild"
	.size	.L.str.4, 11

	.type	.L.str.5,@object                # @.str.5
.L.str.5:
	.asciz	"/bin/sleep"
	.size	.L.str.5, 11

	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"sleep"
	.size	.L.str.6, 6

	.type	.L.str.7,@object                # @.str.7
.L.str.7:
	.asciz	"20"
	.size	.L.str.7, 3

	.type	.L.str.8,@object                # @.str.8
.L.str.8:
	.asciz	"exec sleep"
	.size	.L.str.8, 11

	.type	.L.str.9,@object                # @.str.9
.L.str.9:
	.asciz	"/bin/cat"
	.size	.L.str.9, 9

	.type	.L.str.10,@object               # @.str.10
.L.str.10:
	.asciz	"cat"
	.size	.L.str.10, 4

	.type	.L.str.11,@object               # @.str.11
.L.str.11:
	.asciz	"exec cat"
	.size	.L.str.11, 9

	.type	.L.str.12,@object               # @.str.12
.L.str.12:
	.asciz	"/bin/sh"
	.size	.L.str.12, 8

	.type	.L.str.13,@object               # @.str.13
.L.str.13:
	.asciz	"sh"
	.size	.L.str.13, 3

	.type	.L.str.14,@object               # @.str.14
.L.str.14:
	.asciz	"-c"
	.size	.L.str.14, 3

	.type	.L.str.15,@object               # @.str.15
.L.str.15:
	.asciz	"trap 'echo trapped; exit 3' ALRM; sleep 0.1; echo late"
	.size	.L.str.15, 55

	.type	.L.str.16,@object               # @.str.16
.L.str.16:
	.asciz	"exec sh"
	.size	.L.str.16, 8

	.type	.L.str.17,@object               # @.str.17
.L.str.17:
	.asciz	"sleep 0.05; echo ignored"
	.size	.L.str.17, 25

	.type	.L.str.18,@object               # @.str.18
.L.str.18:
	.asciz	"ignored"
	.size	.L.str.18, 8

	.type	.L.str.19,@object               # @.str.19
.L.str.19:
	.asciz	"while :; do :; done"
	.size	.L.str.19, 20

	.type	.L.str.20,@object               # @.str.20
.L.str.20:
	.asciz	"exec loop"
	.size	.L.str.20, 10

	.type	.L.str.21,@object               # @.str.21
.L.str.21:
	.asciz	"not inherited"
	.size	.L.str.21, 14

	.type	.L.str.22,@object               # @.str.22
.L.str.22:
	.asciz	"left %d\n"
	.size	.L.str.22, 9

	.type	.L.str.23,@object               # @.str.23
.L.str.23:
	.asciz	"%s: %d %d "
	.size	.L.str.23, 11

	.type	.L.str.24,@object               # @.str.24
.L.str.24:
	.asciz	"signal %d\n"
	.size	.L.str.24, 11

	.type	.L.str.25,@object               # @.str.25
.L.str.25:
	.asciz	"exit %d\n"
	.size	.L.str.25, 9

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym _ZL2oni
