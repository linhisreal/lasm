# exit: 134
	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"signals.c"
	.globl	nested                          # -- Begin function nested
	.p2align	1
	.type	nested,@function
nested:                                 # @nested
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	sw	s1, 4(sp)                       # 4-byte Folded Spill
	sw	s2, 0(sp)                       # 4-byte Folded Spill
	lui	s2, %hi(level)
	lw	a1, %lo(level)(s2)
	mv	s0, a0
	addi	a0, a1, 1
	sw	a0, %lo(level)(s2)
	slli	a1, a1, 1
	lui	a0, %hi(.L.str)
	addi	a0, a0, %lo(.L.str)
	lui	a2, %hi(.L.str.1)
	addi	s1, a2, %lo(.L.str.1)
	mv	a2, s1
	mv	a3, s0
	call	printf
	li	a0, 10
	bne	s0, a0, .LBB0_3
# %bb.1:
	lui	a0, %hi(raised)
	lw	a1, %lo(raised)(a0)
	addi	a2, a1, 1
	li	a3, 1
	sw	a2, %lo(raised)(a0)
	blt	a3, a1, .LBB0_3
# %bb.2:
	li	a0, 10
	call	raise
	li	a0, 12
	call	raise
.LBB0_3:
	lw	a0, %lo(level)(s2)
	addi	a2, a0, -1
	slli	a1, a2, 1
	lui	a0, %hi(.L.str.2)
	addi	a0, a0, %lo(.L.str.2)
	sw	a2, %lo(level)(s2)
	mv	a2, s1
	mv	a3, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	lw	s2, 0(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	printf
.Lfunc_end0:
	.size	nested, .Lfunc_end0-nested
                                        # -- End function
	.globl	told                            # -- Begin function told
	.p2align	1
	.type	told,@function
told:                                   # @told
# %bb.0:
	lw	a3, 8(a1)
	lw	a2, 0(a1)
	addi	a3, a3, 6
	seqz	a3, a3
	lui	a1, %hi(.L.str.3)
	addi	a1, a1, %lo(.L.str.3)
	mv	a4, a0
	mv	a0, a1
	mv	a1, a4
	tail	printf
.Lfunc_end1:
	.size	told, .Lfunc_end1-told
                                        # -- End function
	.globl	last                            # -- Begin function last
	.p2align	1
	.type	last,@function
last:                                   # @last
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	mv	a1, a0
	lui	a0, %hi(.L.str.4)
	addi	a0, a0, %lo(.L.str.4)
	call	printf
	li	a0, 0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	fflush
.Lfunc_end2:
	.size	last, .Lfunc_end2-last
                                        # -- End function
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -704
	sw	ra, 700(sp)                     # 4-byte Folded Spill
	sw	s0, 696(sp)                     # 4-byte Folded Spill
	sw	s1, 692(sp)                     # 4-byte Folded Spill
	sw	s2, 688(sp)                     # 4-byte Folded Spill
	sw	s3, 684(sp)                     # 4-byte Folded Spill
	sw	s4, 680(sp)                     # 4-byte Folded Spill
	sw	s5, 676(sp)                     # 4-byte Folded Spill
	lui	a0, %hi(nested)
	addi	s5, a0, %lo(nested)
	li	a0, 10
	mv	a1, s5
	call	signal
	seqz	s0, a0
	li	a0, 12
	mv	a1, s5
	call	signal
	seqz	a2, a0
	lui	a0, %hi(.L.str.5)
	addi	s4, a0, %lo(.L.str.5)
	mv	a0, s4
	mv	a1, s0
	call	printf
	li	a0, 10
	mv	a1, s5
	call	signal
	xor	a0, a0, s5
	seqz	a1, a0
	lui	a0, %hi(.L.str.6)
	addi	s2, a0, %lo(.L.str.6)
	mv	a0, s2
	call	printf
	li	a0, 10
	call	raise
	lui	a0, %hi(.L__const.main.a)
	addi	a1, a0, %lo(.L__const.main.a)
	addi	a0, sp, 152
	li	a2, 140
	call	memcpy
	li	a0, 12
	addi	a1, sp, 152
	addi	a2, sp, 12
	call	sigaction
	mv	a1, a0
	lui	a0, %hi(.L.str.7)
	addi	a0, a0, %lo(.L.str.7)
	call	printf
	lw	a0, 12(sp)
	xor	a0, a0, s5
	seqz	a1, a0
	lui	a0, %hi(.L.str.8)
	addi	a0, a0, %lo(.L.str.8)
	call	printf
	li	a0, 12
	call	raise
	lui	a0, 524288
	addi	a0, a0, 4
	sw	a0, 284(sp)
	li	a0, 12
	addi	a1, sp, 152
	li	a2, 0
	call	sigaction
	call	getpid
	li	a1, 12
	call	kill
	li	a0, 12
	addi	a2, sp, 12
	li	a1, 0
	call	sigaction
	lw	a0, 12(sp)
	seqz	a1, a0
	mv	a0, s2
	call	printf
	addi	a0, sp, 548
	call	sigemptyset
	addi	a0, sp, 548
	li	a1, 10
	call	sigaddset
	addi	a0, sp, 548
	li	a1, 40
	call	sigaddset
	addi	a0, sp, 548
	li	a1, 10
	call	sigismember
	mv	s0, a0
	addi	a0, sp, 548
	li	a1, 11
	call	sigismember
	mv	s1, a0
	addi	a0, sp, 548
	li	a1, 40
	call	sigismember
	mv	a3, a0
	lui	a0, %hi(.L.str.9)
	addi	s3, a0, %lo(.L.str.9)
	mv	a0, s3
	mv	a1, s0
	mv	a2, s1
	call	printf
	addi	a0, sp, 548
	li	a1, 0
	call	sigaddset
	mv	s0, a0
	call	__errno_location
	lw	a2, 0(a0)
	mv	a0, s4
	mv	a1, s0
	call	printf
	li	a0, 40
	mv	a1, s5
	call	signal
	addi	a1, sp, 548
	li	a0, 0
	li	a2, 0
	call	sigprocmask
	mv	a1, a0
	mv	a0, s2
	call	printf
	li	a0, 10
	call	raise
	li	a0, 40
	call	raise
	li	a0, 10
	call	raise
	addi	a0, sp, 292
	call	sigpending
	addi	a0, sp, 292
	li	a1, 10
	call	sigismember
	mv	s0, a0
	addi	a0, sp, 292
	li	a1, 11
	call	sigismember
	mv	s1, a0
	addi	a0, sp, 292
	li	a1, 40
	call	sigismember
	mv	a3, a0
	lui	a0, %hi(.L.str.10)
	addi	a0, a0, %lo(.L.str.10)
	mv	a1, s0
	mv	a2, s1
	call	printf
	addi	a0, sp, 548
	li	a1, 40
	call	sigdelset
	li	a0, 1
	addi	a1, sp, 548
	addi	a2, sp, 420
	call	sigprocmask
	addi	a0, sp, 420
	li	a1, 10
	call	sigismember
	mv	s0, a0
	addi	a0, sp, 420
	li	a1, 40
	call	sigismember
	mv	a2, a0
	mv	a0, s4
	mv	a1, s0
	call	printf
	li	a0, 40
	li	a1, 1
	call	signal
	addi	a0, sp, 292
	call	sigpending
	addi	a0, sp, 292
	li	a1, 40
	call	sigismember
	mv	a1, a0
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
	call	printf
	li	a0, 9
	mv	a1, s5
	call	signal
	addi	a0, a0, 1
	seqz	s0, a0
	call	__errno_location
	lw	a2, 0(a0)
	mv	a0, s4
	mv	a1, s0
	call	printf
	li	a0, 17
	call	raise
	mv	s0, a0
	li	a0, 0
	call	raise
	mv	s1, a0
	li	a0, 99
	call	raise
	mv	a3, a0
	mv	a0, s3
	mv	a1, s0
	mv	a2, s1
	call	printf
	li	a0, 15
	li	a1, 1
	call	signal
	li	a0, 15
	call	raise
	mv	a1, a0
	mv	a0, s2
	call	printf
	lui	a0, %hi(last)
	addi	a1, a0, %lo(last)
	li	a0, 6
	call	signal
	call	abort
.Lfunc_end3:
	.size	main, .Lfunc_end3-main
                                        # -- End function
	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"%*s> %d\n"
	.size	.L.str, 9

	.type	level,@object                   # @level
	.section	.sbss,"aw",@nobits
	.globl	level
	.p2align	2, 0x0
level:
	.word	0                               # 0x0
	.size	level, 4

	.type	.L.str.1,@object                # @.str.1
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.1:
	.zero	1
	.size	.L.str.1, 1

	.type	raised,@object                  # @raised
	.section	.sbss,"aw",@nobits
	.globl	raised
	.p2align	2, 0x0
raised:
	.word	0                               # 0x0
	.size	raised, 4

	.type	.L.str.2,@object                # @.str.2
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.2:
	.asciz	"%*s< %d\n"
	.size	.L.str.2, 9

	.type	.L.str.3,@object                # @.str.3
.L.str.3:
	.asciz	"told %d %d %d\n"
	.size	.L.str.3, 15

	.type	.L.str.4,@object                # @.str.4
.L.str.4:
	.asciz	"last %d\n"
	.size	.L.str.4, 9

	.type	.L.str.5,@object                # @.str.5
.L.str.5:
	.asciz	"%d %d\n"
	.size	.L.str.5, 7

	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"%d\n"
	.size	.L.str.6, 4

	.type	.L__const.main.a,@object        # @__const.main.a
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
.L__const.main.a:
	.word	told
	.zero	128
	.word	4                               # 0x4
	.word	0
	.size	.L__const.main.a, 140

	.type	.L.str.7,@object                # @.str.7
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.7:
	.asciz	"%d"
	.size	.L.str.7, 3

	.type	.L.str.8,@object                # @.str.8
.L.str.8:
	.asciz	" %d\n"
	.size	.L.str.8, 5

	.type	.L.str.9,@object                # @.str.9
.L.str.9:
	.asciz	"%d %d %d\n"
	.size	.L.str.9, 10

	.type	.L.str.10,@object               # @.str.10
.L.str.10:
	.asciz	"waiting %d %d %d\n"
	.size	.L.str.10, 18

	.type	.L.str.11,@object               # @.str.11
.L.str.11:
	.asciz	"waiting %d\n"
	.size	.L.str.11, 12

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym nested
	.addrsig_sym told
	.addrsig_sym last
