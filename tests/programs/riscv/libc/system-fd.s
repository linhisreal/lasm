	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"system.c"
	.globl	through                         # -- Begin function through
	.p2align	1
	.type	through,@function
through:                                # @through
# %bb.0:
	addi	sp, sp, -32
	sw	ra, 4(sp)                       # 4-byte Folded Spill
	mv	t0, a2
	sw	a7, 28(sp)
	sw	a6, 24(sp)
	sw	a5, 20(sp)
	sw	a4, 16(sp)
	sw	a3, 12(sp)
	addi	a2, sp, 12
	sw	a2, 0(sp)
	beqz	a1, .LBB0_2
# %bb.1:
	mv	a0, a1
	mv	a1, t0
	call	vasprintf
	j	.LBB0_3
.LBB0_2:
	mv	a1, t0
	call	vdprintf
.LBB0_3:
	lw	ra, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.Lfunc_end0:
	.size	through, .Lfunc_end0-through
                                        # -- End function
	.section	.sdata,"aw",@progbits
	.p2align	3, 0x0                          # -- Begin function since
.LCPI1_0:
	.quad	0x41cdcd6500000000              # double 1.0E+9
	.text
	.globl	since
	.p2align	1
	.type	since,@function
since:                                  # @since
# %bb.0:
	addi	sp, sp, -32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	mv	s0, a0
	li	a0, 1
	addi	a1, sp, 8
	call	clock_gettime
	lw	a0, 12(sp)
	lw	a2, 8(sp)
	lw	a3, 0(s0)
	lw	a1, 4(s0)
	sltu	a4, a2, a3
	sub	a0, a0, a1
	sub	a1, a0, a4
	sub	a0, a2, a3
	call	__floatdidf
	lw	a0, 16(sp)
	lw	a1, 8(s0)
	lui	a2, %hi(.LCPI1_0)
	fld	fa5, %lo(.LCPI1_0)(a2)
	sub	a0, a0, a1
	fcvt.d.w	fa4, a0
	fdiv.d	fa5, fa4, fa5
	fadd.d	fa0, fa5, fa0
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.Lfunc_end1:
	.size	since, .Lfunc_end1-since
                                        # -- End function
	.section	.sdata,"aw",@progbits
	.p2align	3, 0x0                          # -- Begin function main
.LCPI2_0:
	.quad	0x41cdcd6500000000              # double 1.0E+9
.LCPI2_1:
	.quad	0x3f947ae147ae147b              # double 0.02
.LCPI2_2:
	.quad	0x3f9eb851eb851eb8              # double 0.029999999999999999
.LCPI2_3:
	.quad	0x3fa999999999999a              # double 0.050000000000000003
	.text
	.globl	main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -144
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
	fsd	fs0, 96(sp)                     # 8-byte Folded Spill
	li	a0, 0
	call	fflush
	lui	a0, %hi(.L.str.1)
	addi	a1, a0, %lo(.L.str.1)
	lui	a0, %hi(.L.str.2)
	addi	a2, a0, %lo(.L.str.2)
	lui	a0, 983480
	addi	a4, a0, 1646
	lui	a0, 262290
	addi	a5, a0, 505
	li	a0, 1
	call	dprintf
	mv	a1, a0
	lui	a0, %hi(.L.str)
	addi	s3, a0, %lo(.L.str)
	mv	a0, s3
	call	printf
	lui	a0, %hi(.L.str.3)
	addi	a1, a0, %lo(.L.str.3)
	lui	a0, %hi(.L.str.4)
	addi	a3, a0, %lo(.L.str.4)
	addi	a0, sp, 76
	li	a2, 42
	li	a4, 255
	call	asprintf
	lw	a2, 76(sp)
	mv	a1, a0
	lui	a0, %hi(.L.str.5)
	addi	a0, a0, %lo(.L.str.5)
	call	printf
	lw	a0, 76(sp)
	call	free
	lui	a0, %hi(.L.str.6)
	addi	a1, a0, %lo(.L.str.6)
	addi	a0, sp, 76
	li	a2, 7
	call	asprintf
	mv	a1, a0
	mv	a0, s3
	call	printf
	lw	s0, 76(sp)
	mv	a0, s0
	call	strlen
	lbu	a2, 299(s0)
	mv	a1, a0
	lui	a0, %hi(.L.str.7)
	addi	a0, a0, %lo(.L.str.7)
	call	printf
	lw	a0, 76(sp)
	call	free
	li	a0, 0
	call	fflush
	lui	a0, %hi(.L.str.8)
	addi	a2, a0, %lo(.L.str.8)
	li	a0, 1
	li	a3, 5
	li	a1, 0
	call	through
	mv	a1, a0
	mv	a0, s3
	call	printf
	lui	a0, %hi(.L.str.9)
	addi	a2, a0, %lo(.L.str.9)
	lui	a0, %hi(.L.str.10)
	addi	a3, a0, %lo(.L.str.10)
	addi	a1, sp, 76
	li	a0, 0
	call	through
	mv	a1, a0
	mv	a0, s3
	call	printf
	lw	a0, 76(sp)
	call	puts
	call	drand48
	fsd	fa0, 8(sp)
	lw	a2, 8(sp)
	lw	a3, 12(sp)
	lui	a0, %hi(.L.str.11)
	addi	s6, a0, %lo(.L.str.11)
	mv	a0, s6
	call	printf
	call	lrand48
	mv	a1, a0
	lui	a0, %hi(.L.str.12)
	addi	s1, a0, %lo(.L.str.12)
	mv	a0, s1
	call	printf
	call	mrand48
	mv	a1, a0
	lui	a0, %hi(.L.str.13)
	addi	s5, a0, %lo(.L.str.13)
	mv	a0, s5
	call	printf
	lui	a0, 1048573
	addi	s0, a0, -57
	mv	a0, s0
	call	srand48
	call	drand48
	fsd	fa0, 8(sp)
	lw	a2, 8(sp)
	lw	a3, 12(sp)
	mv	a0, s6
	call	printf
	call	lrand48
	mv	a1, a0
	mv	a0, s1
	call	printf
	call	mrand48
	mv	a1, a0
	mv	a0, s5
	call	printf
	mv	a0, s0
	call	srand48
	li	a0, 3
	sh	a0, 72(sp)
	lui	a0, 32
	addi	a0, a0, 1
	sw	a0, 68(sp)
	li	a0, 11
	sh	a0, 64(sp)
	lui	s7, 16
	sw	s7, 60(sp)
	lui	a0, 80
	addi	a0, a0, 7
	sw	a0, 56(sp)
	lui	a0, 128
	addi	a0, a0, 9
	sw	a0, 52(sp)
	addi	a0, sp, 68
	call	erand48
	fsd	fa0, 8(sp)
	lw	a2, 8(sp)
	lw	a3, 12(sp)
	mv	a0, s6
	call	printf
	addi	a0, sp, 68
	call	nrand48
	mv	a1, a0
	mv	a0, s1
	call	printf
	addi	a0, sp, 68
	call	jrand48
	mv	a1, a0
	mv	a0, s1
	call	printf
	lhu	a1, 70(sp)
	lui	a0, %hi(.L.str.14)
	addi	s4, a0, %lo(.L.str.14)
	mv	a0, s4
	call	printf
	addi	a0, sp, 68
	call	seed48
	lhu	a1, 0(a0)
	lhu	a2, 2(a0)
	lhu	a3, 4(a0)
	lui	a0, %hi(.L.str.15)
	addi	s2, a0, %lo(.L.str.15)
	mv	a0, s2
	call	printf
	addi	a0, sp, 52
	call	lcong48
	call	drand48
	fsd	fa0, 8(sp)
	lw	a2, 8(sp)
	lw	a3, 12(sp)
	mv	a0, s6
	call	printf
	call	mrand48
	mv	a1, a0
	mv	a0, s5
	call	printf
	li	a0, 2024
	sw	a0, 48(sp)
	addi	a0, sp, 48
	call	rand_r
	mv	a1, a0
	lui	a0, %hi(.L.str.16)
	addi	s0, a0, %lo(.L.str.16)
	mv	a0, s0
	call	printf
	addi	a0, sp, 48
	call	rand_r
	mv	a1, a0
	mv	a0, s0
	call	printf
	addi	a0, sp, 48
	call	rand_r
	mv	a1, a0
	mv	a0, s0
	call	printf
	addi	a0, sp, 48
	call	rand_r
	mv	a1, a0
	mv	a0, s0
	call	printf
	lw	a1, 48(sp)
	lui	a0, %hi(.L.str.17)
	addi	a0, a0, %lo(.L.str.17)
	call	printf
	li	a0, 30
	call	sysconf
	mv	s5, a0
	call	getpagesize
	mv	s1, a0
	li	a0, 2
	call	sysconf
	mv	s0, a0
	li	a0, 60
	call	sysconf
	mv	a4, a0
	lui	a0, %hi(.L.str.18)
	addi	a0, a0, %lo(.L.str.18)
	mv	a1, s5
	mv	a2, s1
	mv	a3, s0
	call	printf
	li	a0, 84
	call	sysconf
	sgtz	s0, a0
	li	a0, 85
	call	sysconf
	slti	a0, a0, 17
	xori	a2, a0, 1
	lui	a0, %hi(.L.str.19)
	addi	s6, a0, %lo(.L.str.19)
	mv	a0, s6
	mv	a1, s0
	call	printf
	call	__errno_location
	sw	zero, 0(a0)
	li	a0, -1
	call	sysconf
	mv	s0, a0
	call	__errno_location
	lw	a2, 0(a0)
	mv	a0, s6
	mv	a1, s0
	call	printf
	lui	a1, 2
	li	a2, 3
	li	a3, 34
	li	a4, -1
	lui	s8, 2
	li	a0, 0
	li	a5, 0
	li	a6, 0
	call	mmap64
	mv	s0, a0
	add	a0, a0, s8
	lw	a2, -4(a0)
	slli	a1, s0, 20
	srli	a1, a1, 20
	mv	a0, s6
	call	printf
	li	a0, 77
	sw	a0, 0(s0)
	lui	a1, 2
	lui	a2, 16
	li	a3, 1
	mv	a0, s0
	call	mremap
	mv	s0, a0
	lw	a1, 0(a0)
	add	s7, s7, a0
	lw	a2, -4(s7)
	mv	a0, s6
	call	printf
	lui	a1, 1
	li	a2, 1
	mv	a0, s0
	call	mprotect
	mv	a1, a0
	lui	a0, %hi(.L.str.20)
	addi	s5, a0, %lo(.L.str.20)
	mv	a0, s5
	call	printf
	lw	a1, 0(s0)
	lui	a0, %hi(.L.str.21)
	addi	s1, a0, %lo(.L.str.21)
	mv	a0, s1
	call	printf
	lui	a1, 1
	li	a2, 3
	mv	a0, s0
	call	mprotect
	mv	a1, a0
	mv	a0, s1
	call	printf
	lw	a1, 0(s0)
	addi	a1, a1, 1
	sw	a1, 0(s0)
	mv	a0, s1
	call	printf
	lui	a1, 16
	mv	a0, s0
	call	munmap
	mv	a1, a0
	mv	a0, s4
	call	printf
	lui	a1, 1
	li	a2, 3
	li	a3, 34
	li	a4, -1
	li	a5, 5
	li	a0, 0
	li	a6, 0
	call	mmap64
	addi	a0, a0, 1
	seqz	s0, a0
	call	__errno_location
	lw	a2, 0(a0)
	mv	a0, s6
	mv	a1, s0
	call	printf
	sw	zero, 28(sp)
	lui	a0, 4883
	addi	a0, a0, -768
	sw	a0, 24(sp)
	sw	zero, 20(sp)
	sw	zero, 16(sp)
	li	a0, 1
	addi	a1, sp, 32
	call	clock_gettime
	addi	a0, sp, 16
	li	a1, 0
	call	nanosleep
	mv	a1, a0
	mv	a0, s5
	call	printf
	lw	s0, 36(sp)
	lw	s1, 32(sp)
	lw	s6, 40(sp)
	li	a0, 1
	addi	a1, sp, 80
	call	clock_gettime
	lw	a0, 80(sp)
	lw	a1, 84(sp)
	sltu	a2, a0, s1
	sub	a1, a1, s0
	sub	a1, a1, a2
	sub	a0, a0, s1
	call	__floatdidf
	lw	a0, 88(sp)
	sub	a0, a0, s6
	lui	a1, %hi(.LCPI2_0)
	fld	fs0, %lo(.LCPI2_0)(a1)
	lui	a1, %hi(.LCPI2_1)
	fld	fa5, %lo(.LCPI2_1)(a1)
	fcvt.d.w	fa4, a0
	fdiv.d	fa4, fa4, fs0
	fadd.d	fa4, fa4, fa0
	fle.d	a1, fa5, fa4
	mv	a0, s4
	call	printf
	addi	a0, s8, 1808
	call	usleep
	mv	s0, a0
	li	a0, 0
	call	sleep
	mv	a2, a0
	lui	a0, %hi(.L.str.22)
	addi	a0, a0, %lo(.L.str.22)
	mv	a1, s0
	call	printf
	lw	s0, 36(sp)
	lw	s1, 32(sp)
	lw	s6, 40(sp)
	li	a0, 1
	addi	a1, sp, 80
	call	clock_gettime
	lw	a0, 80(sp)
	lw	a1, 84(sp)
	sltu	a2, a0, s1
	sub	a1, a1, s0
	sub	a1, a1, a2
	sub	a0, a0, s1
	call	__floatdidf
	lw	a0, 88(sp)
	sub	a0, a0, s6
	lui	a1, %hi(.LCPI2_2)
	fld	fa5, %lo(.LCPI2_2)(a1)
	fcvt.d.w	fa4, a0
	fdiv.d	fa4, fa4, fs0
	fadd.d	fa4, fa4, fa0
	fle.d	a1, fa5, fa4
	mv	a0, s4
	call	printf
	lw	a0, 32(sp)
	lw	a1, 36(sp)
	lw	a2, 44(sp)
	sw	a0, 16(sp)
	sw	a1, 20(sp)
	lw	a0, 40(sp)
	sw	a2, 28(sp)
	lui	a1, 12207
	addi	a1, a1, 128
	add	a1, a1, a0
	lui	a2, 231934
	addi	a2, a2, -1664
	sw	a1, 24(sp)
	blt	a0, a2, .LBB2_2
# %bb.1:
	lui	a1, 816642
	addi	a1, a1, 1664
	lw	a2, 16(sp)
	add	a0, a0, a1
	lw	a1, 20(sp)
	sw	a0, 24(sp)
	addi	a2, a2, 1
	seqz	a0, a2
	add	a0, a0, a1
	sw	a2, 16(sp)
	sw	a0, 20(sp)
.LBB2_2:
	li	a0, 1
	li	a1, 1
	addi	a2, sp, 16
	li	a3, 0
	call	clock_nanosleep
	mv	a1, a0
	mv	a0, s5
	call	printf
	lw	s0, 36(sp)
	lw	s1, 32(sp)
	lw	s5, 40(sp)
	li	a0, 1
	addi	a1, sp, 80
	call	clock_gettime
	lw	a0, 80(sp)
	lw	a1, 84(sp)
	sltu	a2, a0, s1
	sub	a1, a1, s0
	sub	a1, a1, a2
	sub	a0, a0, s1
	call	__floatdidf
	lw	a0, 88(sp)
	sub	a0, a0, s5
	lui	a1, %hi(.LCPI2_3)
	fld	fa5, %lo(.LCPI2_3)(a1)
	fcvt.d.w	fa4, a0
	fdiv.d	fa4, fa4, fs0
	fadd.d	fa4, fa4, fa0
	fle.d	a1, fa5, fa4
	mv	a0, s4
	call	printf
	addi	a1, sp, 16
	li	a0, 0
	call	clock_gettime
	li	a1, 1
	addi	a2, sp, 16
	li	a0, 0
	li	a3, 0
	call	clock_nanosleep
	mv	a1, a0
	mv	a0, s3
	call	printf
	lui	a0, 244141
	addi	a0, a0, -1536
	sw	a0, 24(sp)
	addi	a0, sp, 16
	li	a1, 0
	call	nanosleep
	mv	s0, a0
	call	__errno_location
	lw	s1, 0(a0)
	li	a0, 3
	addi	a2, sp, 16
	li	a1, 0
	li	a3, 0
	call	clock_nanosleep
	mv	a3, a0
	mv	a0, s2
	mv	a1, s0
	mv	a2, s1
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
	fld	fs0, 96(sp)                     # 8-byte Folded Reload
	addi	sp, sp, 144
	ret
.Lfunc_end2:
	.size	main, .Lfunc_end2-main
                                        # -- End function
	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"%d\n"
	.size	.L.str, 4

	.type	.L.str.1,@object                # @.str.1
.L.str.1:
	.asciz	"%s %5.2f\n"
	.size	.L.str.1, 10

	.type	.L.str.2,@object                # @.str.2
.L.str.2:
	.asciz	"direct"
	.size	.L.str.2, 7

	.type	.L.str.3,@object                # @.str.3
.L.str.3:
	.asciz	"%d-%s-%x"
	.size	.L.str.3, 9

	.type	.L.str.4,@object                # @.str.4
.L.str.4:
	.asciz	"answer"
	.size	.L.str.4, 7

	.type	.L.str.5,@object                # @.str.5
.L.str.5:
	.asciz	"%d %s\n"
	.size	.L.str.5, 7

	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"%0300d"
	.size	.L.str.6, 7

	.type	.L.str.7,@object                # @.str.7
.L.str.7:
	.asciz	"%d %c\n"
	.size	.L.str.7, 7

	.type	.L.str.8,@object                # @.str.8
.L.str.8:
	.asciz	"[%d]\n"
	.size	.L.str.8, 6

	.type	.L.str.9,@object                # @.str.9
.L.str.9:
	.asciz	"<%s>"
	.size	.L.str.9, 5

	.type	.L.str.10,@object               # @.str.10
.L.str.10:
	.zero	1
	.size	.L.str.10, 1

	.type	.L.str.11,@object               # @.str.11
.L.str.11:
	.asciz	"%.17g"
	.size	.L.str.11, 6

	.type	.L.str.12,@object               # @.str.12
.L.str.12:
	.asciz	" %ld"
	.size	.L.str.12, 5

	.type	.L.str.13,@object               # @.str.13
.L.str.13:
	.asciz	" %ld\n"
	.size	.L.str.13, 6

	.type	.L__const.main.own,@object      # @__const.main.own
	.section	.rodata,"a",@progbits
	.p2align	1, 0x0
.L__const.main.own:
	.half	1                               # 0x1
	.half	2                               # 0x2
	.half	3                               # 0x3
	.size	.L__const.main.own, 6

	.type	.L__const.main.rule,@object     # @__const.main.rule
	.p2align	1, 0x0
.L__const.main.rule:
	.half	9                               # 0x9
	.half	8                               # 0x8
	.half	7                               # 0x7
	.half	5                               # 0x5
	.half	0                               # 0x0
	.half	1                               # 0x1
	.half	11                              # 0xb
	.size	.L__const.main.rule, 14

	.type	.L.str.14,@object               # @.str.14
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.14:
	.asciz	" %d\n"
	.size	.L.str.14, 5

	.type	.L.str.15,@object               # @.str.15
.L.str.15:
	.asciz	"%d %d %d\n"
	.size	.L.str.15, 10

	.type	.L.str.16,@object               # @.str.16
.L.str.16:
	.asciz	"%d "
	.size	.L.str.16, 4

	.type	.L.str.17,@object               # @.str.17
.L.str.17:
	.asciz	"%u\n"
	.size	.L.str.17, 4

	.type	.L.str.18,@object               # @.str.18
.L.str.18:
	.asciz	"%d %d %d %d\n"
	.size	.L.str.18, 13

	.type	.L.str.19,@object               # @.str.19
.L.str.19:
	.asciz	"%d %d\n"
	.size	.L.str.19, 7

	.type	.L.str.20,@object               # @.str.20
.L.str.20:
	.asciz	"%d"
	.size	.L.str.20, 3

	.type	.L.str.21,@object               # @.str.21
.L.str.21:
	.asciz	" %d"
	.size	.L.str.21, 4

	.type	.L__const.main.wait,@object     # @__const.main.wait
	.section	.rodata.cst16,"aM",@progbits,16
	.p2align	3, 0x0
.L__const.main.wait:
	.quad	0                               # 0x0
	.word	20000000                        # 0x1312d00
	.zero	4
	.size	.L__const.main.wait, 16

	.type	.L.str.22,@object               # @.str.22
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.22:
	.asciz	"%d %d"
	.size	.L.str.22, 6

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
