# exit: 142
	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"waits.c"
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -544
	sw	ra, 540(sp)                     # 4-byte Folded Spill
	sw	s0, 536(sp)                     # 4-byte Folded Spill
	sw	s1, 532(sp)                     # 4-byte Folded Spill
	sw	s2, 528(sp)                     # 4-byte Folded Spill
	sw	s3, 524(sp)                     # 4-byte Folded Spill
	sw	s4, 520(sp)                     # 4-byte Folded Spill
	sw	s5, 516(sp)                     # 4-byte Folded Spill
	sb	zero, 507(sp)
	addi	a0, sp, 508
	call	pipe
	lw	a0, 508(sp)
	lw	a1, 512(sp)
	sw	a0, 480(sp)
	li	s5, 1
	sw	s5, 484(sp)
	sw	a1, 488(sp)
	li	s0, 4
	sw	s0, 492(sp)
	li	a0, -1
	sw	a0, 496(sp)
	lui	a0, 144
	addi	a0, a0, 1
	sw	a0, 500(sp)
	addi	a0, sp, 480
	li	a1, 3
	li	a2, 0
	call	poll
	mv	a1, a0
	lui	a0, %hi(.L.str)
	addi	s4, a0, %lo(.L.str)
	mv	a0, s4
	call	printf
	lh	a1, 486(sp)
	lh	a2, 494(sp)
	lh	a3, 502(sp)
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	call	printf
	addi	a0, sp, 480
	li	a1, 1
	li	a2, 20
	call	poll
	mv	a1, a0
	lui	a0, %hi(.L.str.2)
	addi	s3, a0, %lo(.L.str.2)
	mv	a0, s3
	call	printf
	lw	a0, 512(sp)
	lui	a1, %hi(.L.str.3)
	addi	a1, a1, %lo(.L.str.3)
	li	a2, 1
	call	write
	addi	a0, sp, 480
	li	a1, 1
	li	a2, -1
	call	poll
	mv	a1, a0
	mv	a0, s4
	call	printf
	lh	a1, 486(sp)
	mv	a0, s3
	call	printf
	addi	a0, sp, 352
	li	a2, 128
	addi	s2, sp, 352
	li	a1, 0
	call	memset
	addi	a0, sp, 224
	li	a2, 128
	addi	s1, sp, 224
	li	a1, 0
	call	memset
	lw	a0, 508(sp)
	sll	a1, s5, a0
	srai	a2, a0, 31
	srli	a2, a2, 27
	add	a0, a0, a2
	srai	a0, a0, 5
	lw	a2, 512(sp)
	slli	a0, a0, 2
	add	a0, a0, s2
	lw	a3, 0(a0)
	srai	a4, a2, 31
	srli	a4, a4, 27
	add	a4, a4, a2
	srai	a4, a4, 5
	slli	a4, a4, 2
	add	a4, a4, s1
	lw	a5, 0(a4)
	or	a1, a1, a3
	sw	a1, 0(a0)
	sll	a0, s5, a2
	or	a0, a0, a5
	sw	a0, 0(a4)
	addi	a0, a2, 1
	addi	a1, sp, 352
	addi	a2, sp, 224
	li	a3, 0
	li	a4, 0
	call	select
	mv	a1, a0
	mv	a0, s4
	call	printf
	lw	a0, 508(sp)
	lw	a1, 352(sp)
	sll	a0, s5, a0
	lw	a2, 512(sp)
	lw	a3, 224(sp)
	xor	a0, a0, a1
	seqz	a1, a0
	sll	a0, s5, a2
	xor	a0, a0, a3
	seqz	a2, a0
	lui	a0, %hi(.L.str.4)
	addi	s2, a0, %lo(.L.str.4)
	mv	a0, s2
	call	printf
	lw	a0, 508(sp)
	addi	a1, sp, 507
	li	a2, 1
	call	read
	sw	zero, 220(sp)
	lui	a0, 2
	addi	a0, a0, 1808
	lw	a1, 508(sp)
	sw	a0, 216(sp)
	sw	zero, 212(sp)
	sw	zero, 208(sp)
	addi	a0, a1, 1
	addi	a1, sp, 352
	addi	a4, sp, 208
	li	a2, 0
	li	a3, 0
	call	select
	mv	a1, a0
	mv	a0, s4
	call	printf
	lw	a0, 352(sp)
	seqz	a1, a0
	mv	a0, s3
	call	printf
	li	a0, 0
	call	fflush
	call	fork
	beqz	a0, .LBB0_7
# %bb.1:
	mv	s1, a0
	sh	s5, 484(sp)
	addi	a0, sp, 480
	li	a1, 1
	li	a2, -1
	call	poll
	mv	a1, a0
	mv	a0, s4
	call	printf
	lw	a0, 508(sp)
	addi	a1, sp, 507
	li	a2, 1
	call	read
	lbu	a1, 507(sp)
	lui	a0, %hi(.L.str.6)
	addi	a0, a0, %lo(.L.str.6)
	call	printf
	mv	a0, s1
	li	a1, 0
	li	a2, 0
	call	waitpid
	lw	a0, 512(sp)
	call	close
	addi	a0, sp, 480
	li	a1, 1
	li	a2, -1
	call	poll
	mv	a1, a0
	mv	a0, s4
	call	printf
	lh	a1, 486(sp)
	mv	a0, s3
	call	printf
	lw	a0, 508(sp)
	call	close
	addi	a0, sp, 480
	li	a1, 1
	li	a2, 0
	call	poll
	mv	a1, a0
	mv	a0, s4
	call	printf
	lh	a1, 486(sp)
	mv	a0, s3
	call	printf
	lui	a0, %hi(ring)
	addi	a1, a0, %lo(ring)
	li	a0, 14
	call	signal
	li	a0, 100
	call	alarm
	mv	a1, a0
	mv	a0, s4
	call	printf
	li	a0, 50
	call	alarm
	mv	a1, a0
	mv	a0, s4
	call	printf
	li	a0, 0
	call	alarm
	mv	a1, a0
	mv	a0, s3
	call	printf
	lui	a0, 5
	addi	a0, a0, -480
	li	a1, 0
	call	ualarm
	call	pause
	mv	a1, a0
	mv	a0, s4
	call	printf
	call	__errno_location
	lw	a1, 0(a0)
	lui	s1, %hi(rang)
	lw	a2, %lo(rang)(s1)
	mv	a0, s2
	call	printf
	lui	a0, %hi(.L__const.main.often)
	addi	a1, a0, %lo(.L__const.main.often)
	li	a0, 0
	li	a2, 0
	call	setitimer
.LBB0_2:                                # =>This Inner Loop Header: Depth=1
	lw	a0, %lo(rang)(s1)
	blt	a0, s0, .LBB0_2
# %bb.3:
	addi	a1, sp, 176
	li	a0, 0
	call	getitimer
	lw	a0, 196(sp)
	lw	a2, 192(sp)
	lw	a1, 184(sp)
	or	a0, a0, a2
	lw	a2, 200(sp)
	seqz	a0, a0
	lui	s3, 1
	addi	a3, s3, 905
	slt	a2, a2, a3
	and	a2, a2, a0
	lui	a0, %hi(.L.str.4)
	addi	a0, a0, %lo(.L.str.4)
	call	printf
	sw	zero, 144(sp)
	sw	zero, 148(sp)
	sw	zero, 152(sp)
	sw	zero, 156(sp)
	sw	zero, 160(sp)
	sw	zero, 164(sp)
	sw	zero, 168(sp)
	sw	zero, 172(sp)
	addi	a1, sp, 144
	li	a0, 0
	li	a2, 0
	call	setitimer
	lui	s0, %hi(rang)
	lw	s1, %lo(rang)(s0)
	lui	a0, 4
	addi	a0, a0, -1384
	call	usleep
	lw	a0, %lo(rang)(s0)
	xor	a0, a0, s1
	seqz	a1, a0
	lui	a0, %hi(.L.str.2)
	addi	s0, a0, %lo(.L.str.2)
	mv	a0, s0
	call	printf
	lui	a0, 5
	addi	s1, a0, -480
	mv	a0, s1
	li	a1, 0
	call	ualarm
	li	a2, -1
	li	a0, 0
	li	a1, 0
	call	poll
	mv	a1, a0
	lui	a0, %hi(.L.str)
	addi	s2, a0, %lo(.L.str)
	mv	a0, s2
	call	printf
	call	__errno_location
	lw	a1, 0(a0)
	mv	a0, s0
	call	printf
	mv	a0, s1
	li	a1, 0
	call	ualarm
	addi	a2, s3, 904
	li	a0, 0
	li	a1, 0
	call	poll
	mv	a1, a0
	mv	a0, s0
	call	printf
	addi	a0, sp, 80
	li	a2, 64
	li	a1, 0
	call	memset
	lui	a0, %hi(.L.str.7)
	addi	a0, a0, %lo(.L.str.7)
	li	a1, 0
	call	open
	mv	s3, a0
	addi	a1, sp, 80
	li	a2, 64
	call	read
	mv	a1, a0
	mv	a0, s2
	call	printf
	lbu	a0, 80(sp)
	li	a1, 0
	addi	a2, sp, 81
	addi	a3, sp, 144
.LBB0_4:                                # =>This Inner Loop Header: Depth=1
	lbu	a4, 0(a2)
	xor	a4, a4, a0
	snez	a4, a4
	addi	a2, a2, 1
	or	a1, a1, a4
	bne	a2, a3, .LBB0_4
# %bb.5:
	lui	a0, %hi(.L.str.2)
	addi	s1, a0, %lo(.L.str.2)
	mv	a0, s1
	call	printf
	call	getuid
	mv	s0, a0
	mv	a0, sp
	li	a1, 80
	call	gethostname
	mv	a2, a0
	lui	a0, %hi(.L.str.8)
	addi	a0, a0, %lo(.L.str.8)
	mv	a1, s0
	call	printf
	mv	a0, s3
	call	isatty
	mv	a1, a0
	mv	a0, s1
	call	printf
	li	a0, 14
	li	a1, 0
	call	signal
	li	a0, 0
	call	fflush
	lui	a0, 2
	addi	a0, a0, 1808
	li	a1, 0
	call	ualarm
.LBB0_6:                                # =>This Inner Loop Header: Depth=1
	j	.LBB0_6
.LBB0_7:
	lui	a0, 5
	addi	a0, a0, -480
	call	usleep
	lw	a0, 512(sp)
	lui	a1, %hi(.L.str.5)
	addi	a1, a1, %lo(.L.str.5)
	li	a2, 1
	call	write
	li	a0, 0
	call	_exit
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        # -- End function
	.p2align	1                               # -- Begin function ring
	.type	ring,@function
ring:                                   # @ring
# %bb.0:
	lui	a1, %hi(rang)
	lw	a2, %lo(rang)(a1)
	addi	a0, a0, -14
	seqz	a0, a0
	add	a0, a0, a2
	sw	a0, %lo(rang)(a1)
	ret
.Lfunc_end1:
	.size	ring, .Lfunc_end1-ring
                                        # -- End function
	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"%d "
	.size	.L.str, 4

	.type	.L.str.1,@object                # @.str.1
.L.str.1:
	.asciz	"%d %d %d\n"
	.size	.L.str.1, 10

	.type	.L.str.2,@object                # @.str.2
.L.str.2:
	.asciz	"%d\n"
	.size	.L.str.2, 4

	.type	.L.str.3,@object                # @.str.3
.L.str.3:
	.asciz	"x"
	.size	.L.str.3, 2

	.type	.L.str.4,@object                # @.str.4
.L.str.4:
	.asciz	"%d %d\n"
	.size	.L.str.4, 7

	.type	.L__const.main.little,@object   # @__const.main.little
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	3, 0x0
.L__const.main.little:
	.quad	0                               # 0x0
	.word	10000                           # 0x2710
	.zero	4
	.size	.L__const.main.little, 16

	.type	.L.str.5,@object                # @.str.5
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.5:
	.asciz	"c"
	.size	.L.str.5, 2

	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"%c\n"
	.size	.L.str.6, 4

	.type	rang,@object                    # @rang
	.section	.sbss,"aw",@nobits
	.p2align	2, 0x0
rang:
	.word	0                               # 0x0
	.size	rang, 4

	.type	.L__const.main.often,@object    # @__const.main.often
	.section	.rodata.cst32,"aM",@progbits,32
	.p2align	3, 0x0
.L__const.main.often:
	.quad	0                               # 0x0
	.word	5000                            # 0x1388
	.zero	4
	.quad	0                               # 0x0
	.word	5000                            # 0x1388
	.zero	4
	.size	.L__const.main.often, 32

	.type	.L.str.7,@object                # @.str.7
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.7:
	.asciz	"/dev/urandom"
	.size	.L.str.7, 13

	.type	.L.str.8,@object                # @.str.8
.L.str.8:
	.asciz	"%u %d "
	.size	.L.str.8, 7

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym ring
	.addrsig_sym rang
