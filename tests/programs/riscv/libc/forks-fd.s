	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"forks.cpp"
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -32
	.cfi_def_cfa_offset 32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	li	a0, 2
	call	fesetround
	lui	s1, %hi(stdout)
	lw	a0, %lo(stdout)(s1)
	call	fflush
	call	fork
	beqz	a0, .LBB0_3
# %bb.1:
	sw	zero, 16(sp)
	addi	a1, sp, 16
	li	a2, 0
	call	waitpid
	lw	a0, 16(sp)
	andi	a1, a0, 127
	seqz	a1, a1
	slli	a0, a0, 16
	srli	a2, a0, 24
	lui	a0, %hi(.L.str.3)
	addi	s0, a0, %lo(.L.str.3)
	mv	a0, s0
	call	printf
	lw	a0, %lo(stdout)(s1)
	call	fflush
	lui	a0, %hi(_ZL6beforev)
	addi	a0, a0, %lo(_ZL6beforev)
	lui	a1, %hi(_ZL6parentv)
	addi	a1, a1, %lo(_ZL6parentv)
	lui	a2, %hi(_ZL6insidev)
	addi	a2, a2, %lo(_ZL6insidev)
	call	pthread_atfork
	lui	a0, %hi(_ZL5outerv)
	addi	a2, a0, %lo(_ZL5outerv)
	li	a0, 0
	li	a1, 0
	call	pthread_atfork
	lui	a0, %hi(_ZL4tickPv)
	addi	a2, a0, %lo(_ZL4tickPv)
	addi	a0, sp, 12
	li	a1, 0
	li	a3, 0
	call	pthread_create
	lui	a0, %hi(_ZL4lock)
	addi	s1, a0, %lo(_ZL4lock)
	mv	a0, s1
	call	pthread_mutex_lock
	lui	a0, %hi(_ZL6workerPv)
	addi	a2, a0, %lo(_ZL6workerPv)
	addi	a0, sp, 8
	addi	a3, sp, 8
	li	a1, 0
	call	pthread_create
	lw	a0, 8(sp)
	li	a1, 0
	call	pthread_join
	mv	a0, s1
	call	pthread_mutex_unlock
	call	fork
	beqz	a0, .LBB0_4
# %bb.2:
	sw	zero, 16(sp)
	addi	a1, sp, 16
	li	a2, 0
	call	waitpid
	lw	a0, 16(sp)
	andi	a1, a0, 127
	seqz	a1, a1
	slli	a0, a0, 16
	srli	a2, a0, 24
	mv	a0, s0
	call	printf
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	lui	a0, %hi(_ZL5beats)
	li	a1, -1
	sw	a1, %lo(_ZL5beats)(a0)
	lw	a0, 12(sp)
	li	a1, 0
	call	pthread_join
	lui	a0, %hi(_ZL7parents)
	lw	a1, %lo(_ZL7parents)(a0)
	lui	a0, %hi(.L.str.2)
	addi	a0, a0, %lo(.L.str.2)
	call	printf
	li	a0, 0
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB0_3:
	call	fegetround
	addi	a0, a0, -2
	seqz	a1, a0
	lui	a0, %hi(.L.str)
	addi	a0, a0, %lo(.L.str)
	call	printf
	li	a0, 4
	call	exit
.LBB0_4:
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	call	puts
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	li	a0, 0
	call	pthread_exit
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL6beforev
	.type	_ZL6beforev,@function
_ZL6beforev:                            # @_ZL6beforev
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	lui	a0, %hi(.L.str.4)
	addi	a0, a0, %lo(.L.str.4)
	call	puts
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	fflush
.Lfunc_end1:
	.size	_ZL6beforev, .Lfunc_end1-_ZL6beforev
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL6parentv
	.type	_ZL6parentv,@function
_ZL6parentv:                            # @_ZL6parentv
# %bb.0:
	lui	a0, %hi(_ZL7parents)
	lw	a1, %lo(_ZL7parents)(a0)
	addi	a1, a1, 1
	sw	a1, %lo(_ZL7parents)(a0)
	ret
.Lfunc_end2:
	.size	_ZL6parentv, .Lfunc_end2-_ZL6parentv
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL6insidev
	.type	_ZL6insidev,@function
_ZL6insidev:                            # @_ZL6insidev
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	lui	a0, %hi(.L.str.5)
	addi	a0, a0, %lo(.L.str.5)
	call	puts
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	fflush
.Lfunc_end3:
	.size	_ZL6insidev, .Lfunc_end3-_ZL6insidev
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL5outerv
	.type	_ZL5outerv,@function
_ZL5outerv:                             # @_ZL5outerv
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	lui	a0, %hi(.L.str.6)
	addi	a0, a0, %lo(.L.str.6)
	call	puts
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	fflush
.Lfunc_end4:
	.size	_ZL5outerv, .Lfunc_end4-_ZL5outerv
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL4tickPv
	.type	_ZL4tickPv,@function
_ZL4tickPv:                             # @_ZL4tickPv
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	sw	s1, 4(sp)                       # 4-byte Folded Spill
	lui	s0, %hi(_ZL5beats)
	lw	a0, %lo(_ZL5beats)(s0)
	bltz	a0, .LBB5_5
# %bb.1:
	lui	a0, 244
	addi	s1, a0, 575
	j	.LBB5_3
.LBB5_2:                                #   in Loop: Header=BB5_3 Depth=1
	call	sched_yield
	lw	a0, %lo(_ZL5beats)(s0)
	bltz	a0, .LBB5_5
.LBB5_3:                                # =>This Inner Loop Header: Depth=1
	lw	a0, %lo(_ZL5beats)(s0)
	blt	s1, a0, .LBB5_2
# %bb.4:                                #   in Loop: Header=BB5_3 Depth=1
	lw	a0, %lo(_ZL5beats)(s0)
	addi	a0, a0, 1
	sw	a0, %lo(_ZL5beats)(s0)
	j	.LBB5_2
.LBB5_5:
	li	a0, 0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end5:
	.size	_ZL4tickPv, .Lfunc_end5-_ZL4tickPv
                                        # -- End function
	.section	.sdata,"aw",@progbits
	.p2align	3, 0x0                          # -- Begin function _ZL6workerPv
.LCPI6_0:
	.quad	0x3ff0000000000000              # double 1
.LCPI6_1:
	.quad	0x4008000000000000              # double 3
	.text
	.p2align	1
	.type	_ZL6workerPv,@function
_ZL6workerPv:                           # @_ZL6workerPv
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -64
	.cfi_def_cfa_offset 64
	sw	ra, 60(sp)                      # 4-byte Folded Spill
	sw	s0, 56(sp)                      # 4-byte Folded Spill
	sw	s1, 52(sp)                      # 4-byte Folded Spill
	sw	s2, 48(sp)                      # 4-byte Folded Spill
	sw	s3, 44(sp)                      # 4-byte Folded Spill
	sw	s4, 40(sp)                      # 4-byte Folded Spill
	fsd	fs0, 32(sp)                     # 8-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	.cfi_offset fs0, -32
	mv	s0, a0
	lui	a0, %tprel_hi(_ZL3own)
	add	a0, a0, tp, %tprel_add(_ZL3own)
	addi	s4, a0, %tprel_lo(_ZL3own)
	li	a1, 40
	sw	a1, %tprel_lo(_ZL3own)(a0)
	li	a0, 3
	call	fesetround
	call	fork
	beqz	a0, .LBB6_2
# %bb.1:
	sw	zero, 16(sp)
	addi	a1, sp, 16
	li	a2, 0
	call	waitpid
	lw	a0, 16(sp)
	andi	a1, a0, 127
	seqz	a1, a1
	slli	a0, a0, 16
	srli	a2, a0, 24
	lui	a0, %hi(.L.str.3)
	addi	a0, a0, %lo(.L.str.3)
	call	printf
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	lw	a1, 0(s4)
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	call	printf
	j	.LBB6_6
.LBB6_2:
	lui	a0, %hi(.LCPI6_0)
	fld	fs0, %lo(.LCPI6_0)(a0)
	lui	a0, %hi(.LCPI6_1)
	fld	fa5, %lo(.LCPI6_1)(a0)
	fsd	fs0, 16(sp)
	fsd	fa5, 8(sp)
	lw	s2, 0(s4)
	call	fegetround
	fld	fa5, 16(sp)
	fld	fa4, 8(sp)
	fld	fa3, 8(sp)
	addi	a0, a0, -3
	seqz	s3, a0
	fdiv.d	fa5, fa5, fa4
	fmul.d	fa5, fa5, fa3
	flt.d	s1, fs0, fa5
	call	pthread_self
	lw	a1, 0(s0)
	xor	a0, a0, a1
	seqz	s0, a0
	lui	a0, %hi(_ZL4lock)
	addi	a0, a0, %lo(_ZL4lock)
	call	pthread_mutex_trylock
	addi	a0, a0, -16
	seqz	a5, a0
	lui	a0, %hi(.L.str.7)
	addi	a0, a0, %lo(.L.str.7)
	mv	a1, s2
	mv	a2, s3
	mv	a3, s1
	mv	a4, s0
	call	printf
	lui	a0, %hi(_ZL5beats)
	lw	s0, %lo(_ZL5beats)(a0)
	li	s1, 1000
.LBB6_3:                                # =>This Inner Loop Header: Depth=1
	call	sched_yield
	addi	s1, s1, -1
	bnez	s1, .LBB6_3
# %bb.4:
	lui	a0, %hi(_ZL5beats)
	lw	a0, %lo(_ZL5beats)(a0)
	xor	a0, a0, s0
	seqz	a1, a0
	lui	a0, %hi(.L.str.8)
	addi	a0, a0, %lo(.L.str.8)
	call	printf
	lui	a0, %hi(_ZL10grandchildPv)
	addi	a2, a0, %lo(_ZL10grandchildPv)
	mv	a0, sp
	li	a1, 0
	li	a3, 0
	call	pthread_create
	lw	a0, 0(sp)
	addi	a1, sp, 4
	call	pthread_join
	lw	a1, 4(sp)
	lw	a2, 0(s4)
	lui	a0, %hi(.L.str.9)
	addi	a0, a0, %lo(.L.str.9)
	call	printf
	lui	a0, %hi(.L.str.10)
	addi	a0, a0, %lo(.L.str.10)
	li	a1, 1
	call	printf
	call	fork
	beqz	a0, .LBB6_7
# %bb.5:
	sw	zero, 28(sp)
	addi	a1, sp, 28
	li	a2, 0
	call	waitpid
	lw	a0, 28(sp)
	andi	a1, a0, 127
	seqz	a1, a1
	slli	a0, a0, 16
	srli	a2, a0, 24
	lui	a0, %hi(.L.str.3)
	addi	a0, a0, %lo(.L.str.3)
	call	printf
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
.LBB6_6:
	li	a0, 0
	lw	ra, 60(sp)                      # 4-byte Folded Reload
	lw	s0, 56(sp)                      # 4-byte Folded Reload
	lw	s1, 52(sp)                      # 4-byte Folded Reload
	lw	s2, 48(sp)                      # 4-byte Folded Reload
	lw	s3, 44(sp)                      # 4-byte Folded Reload
	lw	s4, 40(sp)                      # 4-byte Folded Reload
	fld	fs0, 32(sp)                     # 8-byte Folded Reload
	addi	sp, sp, 64
	ret
.LBB6_7:
	lw	a1, 0(s4)
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
	call	printf
	li	a0, 9
	call	exit
.Lfunc_end6:
	.size	_ZL6workerPv, .Lfunc_end6-_ZL6workerPv
	.cfi_endproc
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL10grandchildPv
	.type	_ZL10grandchildPv,@function
_ZL10grandchildPv:                      # @_ZL10grandchildPv
# %bb.0:
	lui	a0, %tprel_hi(_ZL3own)
	add	a1, a0, tp, %tprel_add(_ZL3own)
	lw	a0, %tprel_lo(_ZL3own)(a1)
	addi	a0, a0, 5
	sw	a0, %tprel_lo(_ZL3own)(a1)
	ret
.Lfunc_end7:
	.size	_ZL10grandchildPv, .Lfunc_end7-_ZL10grandchildPv
                                        # -- End function
	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"round %d\n"
	.size	.L.str, 10

	.type	_ZL4lock,@object                # @_ZL4lock
	.local	_ZL4lock
	.comm	_ZL4lock,24,4
	.type	.L.str.1,@object                # @.str.1
.L.str.1:
	.asciz	"from the first"
	.size	.L.str.1, 15

	.type	_ZL5beats,@object               # @_ZL5beats
	.section	.sbss,"aw",@nobits
	.p2align	2, 0x0
_ZL5beats:
	.word	0                               # 0x0
	.size	_ZL5beats, 4

	.type	.L.str.2,@object                # @.str.2
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.2:
	.asciz	"%d parents\n"
	.size	.L.str.2, 12

	.type	_ZL7parents,@object             # @_ZL7parents
	.section	.sbss,"aw",@nobits
	.p2align	2, 0x0
_ZL7parents:
	.word	0                               # 0x0
	.size	_ZL7parents, 4

	.type	.L.str.3,@object                # @.str.3
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.3:
	.asciz	"status %d %d\n"
	.size	.L.str.3, 14

	.type	.L.str.4,@object                # @.str.4
.L.str.4:
	.asciz	"before"
	.size	.L.str.4, 7

	.type	.L.str.5,@object                # @.str.5
.L.str.5:
	.asciz	"inside"
	.size	.L.str.5, 7

	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"outer"
	.size	.L.str.6, 6

	.type	_ZL3own,@object                 # @_ZL3own
	.section	.tdata,"awT",@progbits
	.p2align	2, 0x0
_ZL3own:
	.word	1                               # 0x1
	.size	_ZL3own, 4

	.type	.L.str.7,@object                # @.str.7
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.7:
	.asciz	"own %d round %d %d self %d busy %d\n"
	.size	.L.str.7, 36

	.type	.L.str.8,@object                # @.str.8
.L.str.8:
	.asciz	"still %d\n"
	.size	.L.str.8, 10

	.type	.L.str.9,@object                # @.str.9
.L.str.9:
	.asciz	"grandchild %ld own %d\n"
	.size	.L.str.9, 23

	.type	.L.str.10,@object               # @.str.10
.L.str.10:
	.asciz	"heap %d\n"
	.size	.L.str.10, 9

	.type	.L.str.11,@object               # @.str.11
.L.str.11:
	.asciz	"inner own %d\n"
	.size	.L.str.11, 14

	.type	.L.str.12,@object               # @.str.12
.L.str.12:
	.asciz	"parent own %d\n"
	.size	.L.str.12, 15

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym _ZL6beforev
	.addrsig_sym _ZL6parentv
	.addrsig_sym _ZL6insidev
	.addrsig_sym _ZL5outerv
	.addrsig_sym _ZL4tickPv
	.addrsig_sym _ZL6workerPv
	.addrsig_sym _ZL10grandchildPv
	.addrsig_sym _ZL4lock
	.addrsig_sym _ZL5beats
