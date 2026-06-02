# exit: 0
	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"wide.c"
	.section	.rodata.cst32,"aM",@progbits,32
.LCPI0_0:                               # -- Begin function main
	.ascii	"\000\001\034\002\035\016\030\003\036\026\024\017\031\021\004\b\037\033\r\027\025\023\020\007\032\f\022\006\013\005\n\t"
	.section	.sdata,"aw",@progbits
	.p2align	3, 0x0
.LCPI0_1:
	.quad	0x412e848000000000              # double 1.0E+6
	.text
	.globl	main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -80
	sw	ra, 76(sp)                      # 4-byte Folded Spill
	sw	s0, 72(sp)                      # 4-byte Folded Spill
	sw	s1, 68(sp)                      # 4-byte Folded Spill
	sw	s2, 64(sp)                      # 4-byte Folded Spill
	sw	s3, 60(sp)                      # 4-byte Folded Spill
	sw	s4, 56(sp)                      # 4-byte Folded Spill
	sw	s5, 52(sp)                      # 4-byte Folded Spill
	sw	s6, 48(sp)                      # 4-byte Folded Spill
	sw	s7, 44(sp)                      # 4-byte Folded Spill
	sw	s8, 40(sp)                      # 4-byte Folded Spill
	fsd	fs0, 32(sp)                     # 8-byte Folded Spill
	lui	s4, %hi(sa)
	lw	a0, %lo(sa)(s4)
	lw	a1, %lo(sa+4)(s4)
	lui	s0, %hi(sb)
	lw	a2, %lo(sb+4)(s0)
	lw	a3, %lo(sb)(s0)
	mul	a1, a3, a1
	mulhu	a4, a3, a0
	add	a1, a1, a4
	mul	a2, a2, a0
	add	a1, a1, a2
	mul	a0, a3, a0
	call	mix
	lw	a1, %lo(sa+4)(s4)
	lw	a0, %lo(sa)(s4)
	lw	a2, %lo(sb)(s0)
	lw	a3, %lo(sb+4)(s0)
	call	__divdi3
	call	mix
	lw	a1, %lo(sa+4)(s4)
	lw	a0, %lo(sa)(s4)
	lw	a2, %lo(sb)(s0)
	lw	a3, %lo(sb+4)(s0)
	call	__moddi3
	call	mix
	lui	s6, %hi(ua)
	lw	a1, %lo(ua+4)(s6)
	lw	a0, %lo(ua)(s6)
	lui	s5, %hi(ub)
	lw	a2, %lo(ub)(s5)
	lw	a3, %lo(ub+4)(s5)
	call	__udivdi3
	call	mix
	lw	a1, %lo(ua+4)(s6)
	lw	a0, %lo(ua)(s6)
	lw	a2, %lo(ub)(s5)
	lw	a3, %lo(ub+4)(s5)
	call	__umoddi3
	call	mix
	lw	a0, %lo(ua)(s6)
	lw	a1, %lo(ua+4)(s6)
	lw	a2, %lo(ub+4)(s5)
	lw	a3, %lo(ub)(s5)
	mul	a1, a3, a1
	mulhu	a4, a3, a0
	add	a1, a1, a4
	mul	a2, a2, a0
	add	a1, a1, a2
	mul	a0, a3, a0
	call	mix
	lw	a1, %lo(ua+4)(s6)
	lw	a4, %lo(ua)(s6)
	lui	s2, %hi(si)
	lw	a2, %lo(si)(s2)
	andi	a0, a2, 63
	addi	a3, a0, -32
	bltz	a3, .LBB0_2
# %bb.1:
	srl	a0, a1, a0
	j	.LBB0_3
.LBB0_2:
	srl	a4, a4, a2
	slli	a5, a1, 1
	not	a0, a0
	sll	a0, a5, a0
	or	a0, a0, a4
.LBB0_3:
	srl	a1, a1, a2
	srai	a3, a3, 31
	and	a1, a1, a3
	call	mix
	lw	a0, %lo(sa)(s4)
	lw	a1, %lo(sa+4)(s4)
	slli	a2, a1, 25
	srli	a0, a0, 7
	or	a0, a0, a2
	srai	a1, a1, 7
	call	mix
	lw	a0, %lo(ua+4)(s6)
	lw	a2, %lo(ua)(s6)
	srli	a1, a2, 19
	slli	a0, a0, 13
	or	a1, a1, a0
	slli	a0, a2, 13
	call	mix
	lw	a1, %lo(sa+4)(s4)
	lw	a0, %lo(sa)(s4)
	lui	s3, %hi(ui)
	lw	a2, %lo(ui)(s3)
	andi	a3, a2, 31
	srl	a0, a0, a2
	slli	a4, a1, 1
	xori	a3, a3, 31
	sll	a3, a4, a3
	or	a0, a0, a3
	sra	a1, a1, a2
	call	mix
	lw	a0, %lo(ui)(s3)
	srli	a1, a0, 3
	srli	a0, a0, 4
	or	a0, a0, a1
	srli	a1, a0, 2
	or	a0, a0, a1
	srli	a1, a0, 4
	or	a0, a0, a1
	srli	a1, a0, 8
	or	a0, a0, a1
	srli	a1, a0, 16
	or	a0, a0, a1
	not	a0, a0
	srli	a1, a0, 1
	lui	a2, 349525
	addi	s1, a2, 1365
	and	a1, a1, s1
	sub	a0, a0, a1
	lui	a1, 209715
	addi	s0, a1, 819
	and	a1, a0, s0
	srli	a0, a0, 2
	and	a0, a0, s0
	add	a0, a0, a1
	srli	a1, a0, 4
	add	a0, a0, a1
	lui	a1, 61681
	addi	s7, a1, -241
	and	a0, a0, s7
	lui	a1, 4112
	addi	s8, a1, 257
	mul	a0, a0, s8
	srli	a0, a0, 24
	li	a1, 0
	call	mix
	lw	a0, %lo(ui)(s3)
	slli	a0, a0, 4
	neg	a1, a0
	and	a0, a0, a1
	lui	a1, 30667
	addi	a1, a1, 1329
	mul	a0, a0, a1
	srli	a0, a0, 27
	lui	a1, %hi(.LCPI0_0)
	addi	a1, a1, %lo(.LCPI0_0)
	add	a0, a0, a1
	lbu	a0, 0(a0)
	li	a1, 0
	call	mix
	lw	a0, %lo(ui)(s3)
	lui	a1, 74565
	addi	a1, a1, 1656
	xor	a0, a0, a1
	srli	a1, a0, 1
	and	a1, a1, s1
	sub	a0, a0, a1
	and	a1, a0, s0
	srli	a0, a0, 2
	and	a0, a0, s0
	add	a0, a0, a1
	srli	a1, a0, 4
	add	a0, a0, a1
	and	a0, a0, s7
	mul	a0, a0, s8
	srli	a0, a0, 24
	li	a1, 0
	call	mix
	lw	a0, %lo(ua)(s6)
	lw	a1, %lo(ua+4)(s6)
	srli	a2, a1, 1
	and	a2, a2, s1
	sub	a1, a1, a2
	and	a2, a1, s0
	srli	a1, a1, 2
	and	a1, a1, s0
	add	a1, a1, a2
	srli	a2, a1, 4
	add	a1, a1, a2
	and	a1, a1, s7
	mul	a1, a1, s8
	srli	a1, a1, 24
	srli	a2, a0, 1
	and	a2, a2, s1
	sub	a0, a0, a2
	and	a2, a0, s0
	srli	a0, a0, 2
	and	a0, a0, s0
	add	a0, a0, a2
	srli	a2, a0, 4
	add	a0, a0, a2
	and	a0, a0, s7
	mul	a0, a0, s8
	srli	a0, a0, 24
	add	a0, a0, a1
	li	a1, 0
	call	mix
	lw	a0, %lo(ub)(s5)
	lw	a1, %lo(ub+4)(s5)
	bnez	a1, .LBB0_5
# %bb.4:
	srli	a1, a0, 1
	or	a0, a0, a1
	srli	a1, a0, 2
	or	a0, a0, a1
	srli	a1, a0, 4
	or	a0, a0, a1
	srli	a1, a0, 8
	or	a0, a0, a1
	srli	a1, a0, 16
	or	a0, a0, a1
	not	a0, a0
	srli	a1, a0, 1
	and	a1, a1, s1
	sub	a0, a0, a1
	and	a1, a0, s0
	srli	a0, a0, 2
	and	a0, a0, s0
	add	a0, a0, a1
	srli	a1, a0, 4
	add	a0, a0, a1
	and	a0, a0, s7
	mul	a0, a0, s8
	srli	a0, a0, 24
	addi	a0, a0, 32
	j	.LBB0_6
.LBB0_5:
	srli	a0, a1, 1
	or	a0, a0, a1
	srli	a1, a0, 2
	or	a0, a0, a1
	srli	a1, a0, 4
	or	a0, a0, a1
	srli	a1, a0, 8
	or	a0, a0, a1
	srli	a1, a0, 16
	or	a0, a0, a1
	not	a0, a0
	srli	a1, a0, 1
	and	a1, a1, s1
	sub	a0, a0, a1
	and	a1, a0, s0
	srli	a0, a0, 2
	and	a0, a0, s0
	add	a0, a0, a1
	srli	a1, a0, 4
	add	a0, a0, a1
	and	a0, a0, s7
	mul	a0, a0, s8
	srli	a0, a0, 24
.LBB0_6:
	li	a1, 0
	call	mix
	lw	a0, %lo(ui)(s3)
	srli	a1, a0, 8
	lui	a2, 16
	addi	s0, a2, -256
	and	a1, a1, s0
	srli	a2, a0, 24
	or	a1, a1, a2
	and	a2, a0, s0
	slli	a2, a2, 8
	slli	a0, a0, 24
	or	a0, a0, a2
	or	a0, a0, a1
	li	a1, 0
	call	mix
	lw	a1, %lo(ua)(s6)
	lw	a0, %lo(ua+4)(s6)
	srli	a2, a0, 8
	and	a2, a2, s0
	srli	a3, a0, 24
	or	a2, a2, a3
	and	a3, a0, s0
	slli	a3, a3, 8
	slli	a0, a0, 24
	or	a0, a0, a3
	or	a0, a0, a2
	srli	a2, a1, 8
	and	a2, a2, s0
	srli	a3, a1, 24
	or	a2, a2, a3
	and	s0, s0, a1
	slli	s0, s0, 8
	slli	a1, a1, 24
	or	a1, a1, s0
	or	a1, a1, a2
	call	mix
	lui	s0, %hi(d)
	fld	fa0, %lo(d)(s0)
	call	__fixdfdi
	call	mix
	lui	s5, %hi(big)
	fld	fa0, %lo(big)(s5)
	call	__fixunsdfdi
	call	mix
	fld	fa5, %lo(d)(s0)
	fneg.d	fa5, fa5
	fcvt.wu.d	a0, fa5, rtz
	li	a1, 0
	call	mix
	lui	s1, %hi(f)
	flw	fa0, %lo(f)(s1)
	call	__fixsfdi
	call	mix
	flw	fa5, %lo(f)(s1)
	fcvt.w.s	a0, fa5, rtz
	srai	a1, a0, 31
	call	mix
	lw	a0, %lo(sa)(s4)
	lw	a1, %lo(sa+4)(s4)
	call	__floatdidf
	lw	a0, %lo(ua)(s6)
	lw	a1, %lo(ua+4)(s6)
	fmv.d	fs0, fa0
	call	__floatundidf
	lui	a0, %hi(.LCPI0_1)
	fld	fa5, %lo(.LCPI0_1)(a0)
	fadd.d	fa4, fs0, fa0
	fdiv.d	fa0, fa4, fa5
	call	__fixdfdi
	call	mix
	lw	a0, %lo(ui)(s3)
	lw	a1, %lo(si)(s2)
	fcvt.s.wu	fa5, a0
	fcvt.s.w	fa4, a1
	fadd.s	fa5, fa5, fa4
	fcvt.wu.s	a0, fa5, rtz
	li	a1, 0
	call	mix
	lw	a0, %lo(ua)(s6)
	lw	a1, %lo(ua+4)(s6)
	call	__floatundisf
	fcvt.wu.s	a0, fa0, rtz
	li	a1, 0
	call	mix
	fld	fa5, %lo(d)(s0)
	fld	fa4, %lo(big)(s5)
	flt.d	a0, fa5, fa4
	li	a1, 0
	call	mix
	flw	fa5, %lo(f)(s1)
	fld	fa4, %lo(d)(s0)
	fcvt.d.s	fa5, fa5
	flt.d	a0, fa4, fa5
	li	a1, 0
	call	mix
	lw	a0, %lo(sa+4)(s4)
	lw	a1, %lo(sa)(s4)
	lw	a2, %lo(si)(s2)
	srai	a3, a2, 31
	beq	a0, a3, .LBB0_8
# %bb.7:
	slt	a0, a0, a3
	j	.LBB0_9
.LBB0_8:
	sltu	a0, a1, a2
.LBB0_9:
	li	a1, 0
	call	mix
	lw	a0, %lo(ua)(s6)
	lw	a1, %lo(ua+4)(s6)
	lw	a2, %lo(sa)(s4)
	lw	a3, %lo(sa+4)(s4)
	beq	a1, a3, .LBB0_11
# %bb.10:
	sltu	a0, a3, a1
	j	.LBB0_12
.LBB0_11:
	sltu	a0, a2, a0
.LBB0_12:
	li	a1, 0
	call	mix
	lui	a0, %hi(h)
	lw	s2, %lo(h+4)(a0)
	lw	s0, %lo(h)(a0)
	li	s3, 10
	sb	s3, 31(sp)
	li	s4, -23
	addi	s1, sp, 30
.LBB0_13:                               # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s0
	mv	a1, s2
	li	a3, 0
	call	__udivdi3
	seqz	a2, s2
	mul	a3, a0, s3
	sub	a3, s0, a3
	ori	a3, a3, 48
	sb	a3, 0(s1)
	sltiu	a3, s0, 10
	and	a2, a2, a3
	addi	s4, s4, 1
	addi	s1, s1, -1
	mv	s0, a0
	mv	s2, a1
	beqz	a2, .LBB0_13
# %bb.14:
	addi	a2, s4, 24
	addi	a0, sp, 8
	sub	a1, a0, s4
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	li	a0, 0
	lw	ra, 76(sp)                      # 4-byte Folded Reload
	lw	s0, 72(sp)                      # 4-byte Folded Reload
	lw	s1, 68(sp)                      # 4-byte Folded Reload
	lw	s2, 64(sp)                      # 4-byte Folded Reload
	lw	s3, 60(sp)                      # 4-byte Folded Reload
	lw	s4, 56(sp)                      # 4-byte Folded Reload
	lw	s5, 52(sp)                      # 4-byte Folded Reload
	lw	s6, 48(sp)                      # 4-byte Folded Reload
	lw	s7, 44(sp)                      # 4-byte Folded Reload
	lw	s8, 40(sp)                      # 4-byte Folded Reload
	fld	fs0, 32(sp)                     # 8-byte Folded Reload
	addi	sp, sp, 80
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        # -- End function
	.p2align	1                               # -- Begin function mix
	.type	mix,@function
mix:                                    # @mix
# %bb.0:
	addi	sp, sp, -48
	sw	ra, 44(sp)                      # 4-byte Folded Spill
	sw	s0, 40(sp)                      # 4-byte Folded Spill
	sw	s1, 36(sp)                      # 4-byte Folded Spill
	sw	s2, 32(sp)                      # 4-byte Folded Spill
	sw	s3, 28(sp)                      # 4-byte Folded Spill
	sw	s4, 24(sp)                      # 4-byte Folded Spill
	lui	a2, %hi(h)
	lw	a3, %lo(h+4)(a2)
	lw	a4, %lo(h)(a2)
	mv	s2, a1
	mv	s4, a0
	xor	a0, a3, a1
	xor	a1, a4, s4
	li	a3, 435
	mulhu	a4, a1, a3
	slli	a5, a1, 8
	add	a4, a4, a5
	mul	a0, a0, a3
	add	a0, a0, a4
	mul	a1, a1, a3
	sw	a1, %lo(h)(a2)
	sw	a0, %lo(h+4)(a2)
	li	s3, 10
	sb	s3, 23(sp)
	li	s1, -23
	addi	s0, sp, 22
.LBB1_1:                                # =>This Inner Loop Header: Depth=1
	li	a2, 10
	mv	a0, s4
	mv	a1, s2
	li	a3, 0
	call	__udivdi3
	seqz	a2, s2
	mul	a3, a0, s3
	sub	a3, s4, a3
	ori	a3, a3, 48
	sb	a3, 0(s0)
	sltiu	a3, s4, 10
	and	a2, a2, a3
	addi	s1, s1, 1
	addi	s0, s0, -1
	mv	s4, a0
	mv	s2, a1
	beqz	a2, .LBB1_1
# %bb.2:
	addi	a2, s1, 24
	mv	a1, sp
	sub	a1, a1, s1
	li	a7, 64
	li	a0, 1
	#APP
	ecall
	#NO_APP
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	lw	s0, 40(sp)                      # 4-byte Folded Reload
	lw	s1, 36(sp)                      # 4-byte Folded Reload
	lw	s2, 32(sp)                      # 4-byte Folded Reload
	lw	s3, 28(sp)                      # 4-byte Folded Reload
	lw	s4, 24(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.Lfunc_end1:
	.size	mix, .Lfunc_end1-mix
                                        # -- End function
	.type	sa,@object                      # @sa
	.section	.sdata,"aw",@progbits
	.p2align	3, 0x0
sa:
	.quad	-1234567890123                  # 0xfffffee08e04fb35
	.size	sa, 8

	.type	sb,@object                      # @sb
	.p2align	3, 0x0
sb:
	.quad	98765                           # 0x181cd
	.size	sb, 8

	.type	ua,@object                      # @ua
	.p2align	3, 0x0
ua:
	.quad	-81985529216486896              # 0xfedcba9876543210
	.size	ua, 8

	.type	ub,@object                      # @ub
	.p2align	3, 0x0
ub:
	.quad	74565                           # 0x12345
	.size	ub, 8

	.type	si,@object                      # @si
	.p2align	2, 0x0
si:
	.word	4294967219                      # 0xffffffb3
	.size	si, 4

	.type	ui,@object                      # @ui
	.p2align	2, 0x0
ui:
	.word	2147483649                      # 0x80000001
	.size	ui, 4

	.type	d,@object                       # @d
	.p2align	3, 0x0
d:
	.quad	0xc22176592e000000              # double -3.75E+10
	.size	d, 8

	.type	big,@object                     # @big
	.p2align	3, 0x0
big:
	.quad	0x43e158e460913d00              # double 1.0E+19
	.size	big, 8

	.type	f,@object                       # @f
	.p2align	2, 0x0
f:
	.word	0x47f12065                      # float 123456.789
	.size	f, 4

	.type	h,@object                       # @h
	.p2align	3, 0x0
h:
	.quad	1469598103934665603             # 0x14650fb0739d0383
	.size	h, 8

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym sa
	.addrsig_sym sb
	.addrsig_sym ua
	.addrsig_sym ub
	.addrsig_sym si
	.addrsig_sym ui
	.addrsig_sym d
	.addrsig_sym big
	.addrsig_sym f
