# exit: 0
	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_c2p0"
	.file	"wide.c"
	.section	.rodata.cst32,"aM",@progbits,32
.LCPI0_0:                               # -- Begin function main
	.ascii	"\000\001\034\002\035\016\030\003\036\026\024\017\031\021\004\b\037\033\r\027\025\023\020\007\032\f\022\006\013\005\n\t"
	.text
	.globl	main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -144
	sw	ra, 140(sp)                     # 4-byte Folded Spill
	sw	s0, 136(sp)                     # 4-byte Folded Spill
	addi	s0, sp, 144
	li	a0, 0
	sw	a0, -72(s0)                     # 4-byte Folded Spill
	sw	a0, -12(s0)
	lui	a0, %hi(sa)
	sw	a0, -68(s0)                     # 4-byte Folded Spill
	lw	a3, %lo(sa+4)(a0)
	lw	a0, %lo(sa)(a0)
	lui	a1, %hi(sb)
	sw	a1, -64(s0)                     # 4-byte Folded Spill
	lw	a2, %lo(sb)(a1)
	lw	a1, %lo(sb+4)(a1)
	mul	a4, a0, a1
	mulhu	a1, a0, a2
	add	a1, a1, a4
	mul	a3, a3, a2
	add	a1, a1, a3
	mul	a0, a0, a2
	call	mix
	lw	a0, -68(s0)                     # 4-byte Folded Reload
	lw	a3, -64(s0)                     # 4-byte Folded Reload
	lw	a1, %lo(sa+4)(a0)
	lw	a0, %lo(sa)(a0)
	lw	a2, %lo(sb)(a3)
	lw	a3, %lo(sb+4)(a3)
	call	__divdi3
	call	mix
	lw	a0, -68(s0)                     # 4-byte Folded Reload
	lw	a3, -64(s0)                     # 4-byte Folded Reload
	lw	a1, %lo(sa+4)(a0)
	lw	a0, %lo(sa)(a0)
	lw	a2, %lo(sb)(a3)
	lw	a3, %lo(sb+4)(a3)
	call	__moddi3
	call	mix
	lui	a0, %hi(ua)
	sw	a0, -56(s0)                     # 4-byte Folded Spill
	lw	a1, %lo(ua+4)(a0)
	lw	a0, %lo(ua)(a0)
	lui	a3, %hi(ub)
	sw	a3, -60(s0)                     # 4-byte Folded Spill
	lw	a2, %lo(ub)(a3)
	lw	a3, %lo(ub+4)(a3)
	call	__udivdi3
	call	mix
	lw	a3, -60(s0)                     # 4-byte Folded Reload
	lw	a0, -56(s0)                     # 4-byte Folded Reload
	lw	a1, %lo(ua+4)(a0)
	lw	a0, %lo(ua)(a0)
	lw	a2, %lo(ub)(a3)
	lw	a3, %lo(ub+4)(a3)
	call	__umoddi3
	call	mix
	lw	a1, -60(s0)                     # 4-byte Folded Reload
	lw	a0, -56(s0)                     # 4-byte Folded Reload
	lw	a3, %lo(ua+4)(a0)
	lw	a0, %lo(ua)(a0)
	lw	a2, %lo(ub)(a1)
	lw	a1, %lo(ub+4)(a1)
	mul	a4, a0, a1
	mulhu	a1, a0, a2
	add	a1, a1, a4
	mul	a3, a3, a2
	add	a1, a1, a3
	mul	a0, a0, a2
	call	mix
	lw	a0, -56(s0)                     # 4-byte Folded Reload
	lw	a2, %lo(ua+4)(a0)
	sw	a2, -52(s0)                     # 4-byte Folded Spill
	lw	a1, %lo(ua)(a0)
	lui	a0, %hi(si)
	sw	a0, -48(s0)                     # 4-byte Folded Spill
	lw	a3, %lo(si)(a0)
	sw	a3, -44(s0)                     # 4-byte Folded Spill
	andi	a0, a3, 63
	srl	a1, a1, a3
	slli	a3, a2, 1
	not	a4, a0
	sll	a3, a3, a4
	or	a1, a1, a3
	srl	a2, a2, a0
	sw	a2, -40(s0)                     # 4-byte Folded Spill
	addi	a0, a0, -32
	sw	a0, -36(s0)                     # 4-byte Folded Spill
	sw	a1, -32(s0)                     # 4-byte Folded Spill
	bltz	a0, .LBB0_2
# %bb.1:
	lw	a0, -40(s0)                     # 4-byte Folded Reload
	sw	a0, -32(s0)                     # 4-byte Folded Spill
.LBB0_2:
	lw	a1, -36(s0)                     # 4-byte Folded Reload
	lw	a2, -52(s0)                     # 4-byte Folded Reload
	lw	a3, -44(s0)                     # 4-byte Folded Reload
	lw	a0, -32(s0)                     # 4-byte Folded Reload
	srl	a2, a2, a3
	srai	a1, a1, 31
	and	a1, a1, a2
	call	mix
	lw	a1, -68(s0)                     # 4-byte Folded Reload
	lw	a0, %lo(sa)(a1)
	lw	a1, %lo(sa+4)(a1)
	slli	a2, a1, 25
	srli	a0, a0, 7
	or	a0, a0, a2
	srai	a1, a1, 7
	call	mix
	lw	a0, -56(s0)                     # 4-byte Folded Reload
	lw	a1, %lo(ua+4)(a0)
	lw	a0, %lo(ua)(a0)
	srli	a2, a0, 19
	slli	a1, a1, 13
	or	a1, a1, a2
	slli	a0, a0, 13
	call	mix
	lw	a0, -68(s0)                     # 4-byte Folded Reload
	lw	a1, %lo(sa+4)(a0)
	lw	a0, %lo(sa)(a0)
	lui	a2, %hi(ui)
	sw	a2, -100(s0)                    # 4-byte Folded Spill
	lw	a2, %lo(ui)(a2)
	andi	a4, a2, 31
	srl	a0, a0, a2
	slli	a3, a1, 1
	xori	a4, a4, 31
	sll	a3, a3, a4
	or	a0, a0, a3
	sra	a1, a1, a2
	call	mix
	lw	a0, -100(s0)                    # 4-byte Folded Reload
	lw	a1, -72(s0)                     # 4-byte Folded Reload
	lw	a2, %lo(ui)(a0)
	srli	a0, a2, 3
	srli	a2, a2, 4
	or	a0, a0, a2
	srli	a2, a0, 2
	or	a0, a0, a2
	srli	a2, a0, 4
	or	a0, a0, a2
	srli	a2, a0, 8
	or	a0, a0, a2
	srli	a2, a0, 16
	or	a0, a0, a2
	not	a0, a0
	srli	a2, a0, 1
	lui	a3, 349525
	addi	a3, a3, 1365
	sw	a3, -96(s0)                     # 4-byte Folded Spill
	and	a2, a2, a3
	sub	a2, a0, a2
	lui	a0, 209715
	addi	a3, a0, 819
	sw	a3, -92(s0)                     # 4-byte Folded Spill
	and	a0, a2, a3
	srli	a2, a2, 2
	and	a2, a2, a3
	add	a0, a0, a2
	srli	a2, a0, 4
	add	a0, a0, a2
	lui	a2, 61681
	addi	a2, a2, -241
	sw	a2, -88(s0)                     # 4-byte Folded Spill
	and	a0, a0, a2
	lui	a2, 4112
	addi	a2, a2, 257
	sw	a2, -84(s0)                     # 4-byte Folded Spill
	mul	a0, a0, a2
	srli	a0, a0, 24
	call	mix
	lw	a0, -100(s0)                    # 4-byte Folded Reload
	lw	a1, -72(s0)                     # 4-byte Folded Reload
	lw	a0, %lo(ui)(a0)
	slli	a0, a0, 4
	sub	a2, a1, a0
	and	a0, a0, a2
	lui	a2, 30667
	addi	a2, a2, 1329
	mul	a0, a0, a2
	srli	a2, a0, 27
	lui	a0, %hi(.LCPI0_0)
	addi	a0, a0, %lo(.LCPI0_0)
	add	a0, a0, a2
	lbu	a0, 0(a0)
	call	mix
	lw	a0, -100(s0)                    # 4-byte Folded Reload
	lw	a1, -72(s0)                     # 4-byte Folded Reload
	lw	a6, -96(s0)                     # 4-byte Folded Reload
	lw	a5, -92(s0)                     # 4-byte Folded Reload
	lw	a3, -88(s0)                     # 4-byte Folded Reload
	lw	a2, -84(s0)                     # 4-byte Folded Reload
	lw	a0, %lo(ui)(a0)
	lui	a4, 74565
	addi	a4, a4, 1656
	xor	a0, a0, a4
	srli	a4, a0, 1
	and	a4, a4, a6
	sub	a4, a0, a4
	and	a0, a4, a5
	srli	a4, a4, 2
	and	a4, a4, a5
	add	a0, a0, a4
	srli	a4, a0, 4
	add	a0, a0, a4
	and	a0, a0, a3
	mul	a0, a0, a2
	srli	a0, a0, 24
	call	mix
	lw	a2, -56(s0)                     # 4-byte Folded Reload
	lw	a1, -72(s0)                     # 4-byte Folded Reload
	lw	a7, -96(s0)                     # 4-byte Folded Reload
	lw	a6, -92(s0)                     # 4-byte Folded Reload
	lw	a4, -88(s0)                     # 4-byte Folded Reload
	lw	a3, -84(s0)                     # 4-byte Folded Reload
	lw	a0, %lo(ua)(a2)
	lw	a2, %lo(ua+4)(a2)
	srli	a5, a2, 1
	and	a5, a5, a7
	sub	a5, a2, a5
	and	a2, a5, a6
	srli	a5, a5, 2
	and	a5, a5, a6
	add	a2, a2, a5
	srli	a5, a2, 4
	add	a2, a2, a5
	and	a2, a2, a4
	mul	a2, a2, a3
	srli	a2, a2, 24
	srli	a5, a0, 1
	and	a5, a5, a7
	sub	a5, a0, a5
	and	a0, a5, a6
	srli	a5, a5, 2
	and	a5, a5, a6
	add	a0, a0, a5
	srli	a5, a0, 4
	add	a0, a0, a5
	and	a0, a0, a4
	mul	a0, a0, a3
	srli	a0, a0, 24
	add	a0, a0, a2
	call	mix
	lw	a0, -60(s0)                     # 4-byte Folded Reload
	lw	a7, -96(s0)                     # 4-byte Folded Reload
	lw	a6, -92(s0)                     # 4-byte Folded Reload
	lw	a4, -88(s0)                     # 4-byte Folded Reload
	lw	a3, -84(s0)                     # 4-byte Folded Reload
	lw	a2, %lo(ub)(a0)
	lw	a0, %lo(ub+4)(a0)
	srli	a1, a0, 1
	or	a1, a1, a0
	srli	a5, a1, 2
	or	a1, a1, a5
	srli	a5, a1, 4
	or	a1, a1, a5
	srli	a5, a1, 8
	or	a1, a1, a5
	srli	a5, a1, 16
	or	a1, a1, a5
	not	a1, a1
	srli	a5, a1, 1
	and	a5, a5, a7
	sub	a5, a1, a5
	and	a1, a5, a6
	srli	a5, a5, 2
	and	a5, a5, a6
	add	a1, a1, a5
	srli	a5, a1, 4
	add	a1, a1, a5
	and	a1, a1, a4
	mul	a1, a1, a3
	srli	a1, a1, 24
	srli	a5, a2, 1
	or	a2, a2, a5
	srli	a5, a2, 2
	or	a2, a2, a5
	srli	a5, a2, 4
	or	a2, a2, a5
	srli	a5, a2, 8
	or	a2, a2, a5
	srli	a5, a2, 16
	or	a2, a2, a5
	not	a2, a2
	srli	a5, a2, 1
	and	a5, a5, a7
	sub	a5, a2, a5
	and	a2, a5, a6
	srli	a5, a5, 2
	and	a5, a5, a6
	add	a2, a2, a5
	srli	a5, a2, 4
	add	a2, a2, a5
	and	a2, a2, a4
	mul	a2, a2, a3
	srli	a2, a2, 24
	addi	a2, a2, 32
	sw	a2, -80(s0)                     # 4-byte Folded Spill
	sw	a1, -76(s0)                     # 4-byte Folded Spill
	bnez	a0, .LBB0_4
# %bb.3:
	lw	a0, -80(s0)                     # 4-byte Folded Reload
	sw	a0, -76(s0)                     # 4-byte Folded Spill
.LBB0_4:
	lw	a1, -72(s0)                     # 4-byte Folded Reload
	lw	a0, -76(s0)                     # 4-byte Folded Reload
	call	mix
	lw	a0, -100(s0)                    # 4-byte Folded Reload
	lw	a1, -72(s0)                     # 4-byte Folded Reload
	lw	a0, %lo(ui)(a0)
	srli	a2, a0, 8
	lui	a3, 16
	addi	a3, a3, -256
	sw	a3, -136(s0)                    # 4-byte Folded Spill
	and	a2, a2, a3
	srli	a4, a0, 24
	or	a2, a2, a4
	and	a3, a3, a0
	slli	a3, a3, 8
	slli	a0, a0, 24
	or	a0, a0, a3
	or	a0, a0, a2
	call	mix
	lw	a3, -136(s0)                    # 4-byte Folded Reload
	lw	a0, -56(s0)                     # 4-byte Folded Reload
	lw	a1, %lo(ua)(a0)
	lw	a0, %lo(ua+4)(a0)
	srli	a2, a0, 8
	and	a2, a2, a3
	srli	a4, a0, 24
	or	a2, a2, a4
	and	a4, a0, a3
	slli	a4, a4, 8
	slli	a0, a0, 24
	or	a0, a0, a4
	or	a0, a0, a2
	srli	a2, a1, 8
	and	a2, a2, a3
	srli	a4, a1, 24
	or	a2, a2, a4
	and	a3, a3, a1
	slli	a3, a3, 8
	slli	a1, a1, 24
	or	a1, a1, a3
	or	a1, a1, a2
	call	mix
	lui	a1, %hi(d)
	sw	a1, -112(s0)                    # 4-byte Folded Spill
	lw	a0, %lo(d)(a1)
	lw	a1, %lo(d+4)(a1)
	call	__fixdfdi
	call	mix
	lui	a1, %hi(big)
	sw	a1, -120(s0)                    # 4-byte Folded Spill
	lw	a0, %lo(big)(a1)
	lw	a1, %lo(big+4)(a1)
	call	__fixunsdfdi
	call	mix
	lw	a1, -112(s0)                    # 4-byte Folded Reload
	lw	a0, %lo(d)(a1)
	lw	a1, %lo(d+4)(a1)
	lui	a2, 524288
	xor	a1, a1, a2
	call	__fixunsdfsi
	lw	a1, -72(s0)                     # 4-byte Folded Reload
	call	mix
	lui	a0, %hi(f)
	sw	a0, -116(s0)                    # 4-byte Folded Spill
	lw	a0, %lo(f)(a0)
	call	__fixsfdi
	call	mix
	lw	a0, -116(s0)                    # 4-byte Folded Reload
	lw	a0, %lo(f)(a0)
	call	__fixsfsi
	srai	a1, a0, 31
	call	mix
	lw	a1, -68(s0)                     # 4-byte Folded Reload
	lw	a0, %lo(sa)(a1)
	lw	a1, %lo(sa+4)(a1)
	call	__floatdidf
	sw	a0, -132(s0)                    # 4-byte Folded Spill
	mv	a0, a1
	lw	a1, -56(s0)                     # 4-byte Folded Reload
	sw	a0, -128(s0)                    # 4-byte Folded Spill
	lw	a0, %lo(ua)(a1)
	lw	a1, %lo(ua+4)(a1)
	call	__floatundidf
	mv	a2, a0
	lw	a0, -132(s0)                    # 4-byte Folded Reload
	mv	a3, a1
	lw	a1, -128(s0)                    # 4-byte Folded Reload
	call	__adddf3
	lw	a2, -72(s0)                     # 4-byte Folded Reload
	sw	a1, -20(s0)
	sw	a0, -24(s0)
	lw	a0, -24(s0)
	lw	a1, -20(s0)
	lui	a3, 266984
	addi	a3, a3, 1152
	call	__divdf3
	call	__fixdfdi
	call	mix
	lw	a0, -100(s0)                    # 4-byte Folded Reload
	lw	a0, %lo(ui)(a0)
	call	__floatunsisf
	mv	a1, a0
	lw	a0, -48(s0)                     # 4-byte Folded Reload
	sw	a1, -124(s0)                    # 4-byte Folded Spill
	lw	a0, %lo(si)(a0)
	call	__floatsisf
	mv	a1, a0
	lw	a0, -124(s0)                    # 4-byte Folded Reload
	call	__addsf3
	sw	a0, -28(s0)
	lw	a0, -28(s0)
	call	__fixunssfsi
	lw	a1, -72(s0)                     # 4-byte Folded Reload
	call	mix
	lw	a1, -56(s0)                     # 4-byte Folded Reload
	lw	a0, %lo(ua)(a1)
	lw	a1, %lo(ua+4)(a1)
	call	__floatundisf
	call	__fixunssfsi
	lw	a1, -72(s0)                     # 4-byte Folded Reload
	call	mix
	lw	a3, -120(s0)                    # 4-byte Folded Reload
	lw	a0, -112(s0)                    # 4-byte Folded Reload
	lw	a1, %lo(d+4)(a0)
	lw	a0, %lo(d)(a0)
	lw	a2, %lo(big)(a3)
	lw	a3, %lo(big+4)(a3)
	call	__ltdf2
	lw	a1, -72(s0)                     # 4-byte Folded Reload
	slti	a0, a0, 0
	call	mix
	lw	a0, -116(s0)                    # 4-byte Folded Reload
	lw	a0, %lo(f)(a0)
	call	__extendsfdf2
	lw	a3, -112(s0)                    # 4-byte Folded Reload
	lw	a2, %lo(d)(a3)
	lw	a3, %lo(d+4)(a3)
	call	__gtdf2
	lw	a1, -72(s0)                     # 4-byte Folded Reload
	slt	a0, a1, a0
	call	mix
	lw	a2, -68(s0)                     # 4-byte Folded Reload
	lw	a1, -48(s0)                     # 4-byte Folded Reload
	lw	a0, %lo(sa+4)(a2)
	lw	a2, %lo(sa)(a2)
	lw	a3, %lo(si)(a1)
	srai	a1, a3, 31
	sltu	a2, a2, a3
	slt	a3, a0, a1
	sw	a3, -108(s0)                    # 4-byte Folded Spill
	sw	a2, -104(s0)                    # 4-byte Folded Spill
	beq	a0, a1, .LBB0_6
# %bb.5:
	lw	a0, -108(s0)                    # 4-byte Folded Reload
	sw	a0, -104(s0)                    # 4-byte Folded Spill
.LBB0_6:
	lw	a1, -72(s0)                     # 4-byte Folded Reload
	lw	a0, -104(s0)                    # 4-byte Folded Reload
	call	mix
	lw	a0, -56(s0)                     # 4-byte Folded Reload
	lw	a1, -68(s0)                     # 4-byte Folded Reload
	lw	a3, %lo(ua)(a0)
	lw	a0, %lo(ua+4)(a0)
	lw	a2, %lo(sa)(a1)
	lw	a1, %lo(sa+4)(a1)
	sltu	a4, a1, a0
	sw	a4, -144(s0)                    # 4-byte Folded Spill
	sltu	a2, a2, a3
	sw	a2, -140(s0)                    # 4-byte Folded Spill
	beq	a0, a1, .LBB0_8
# %bb.7:
	lw	a0, -144(s0)                    # 4-byte Folded Reload
	sw	a0, -140(s0)                    # 4-byte Folded Spill
.LBB0_8:
	lw	a1, -72(s0)                     # 4-byte Folded Reload
	lw	a0, -140(s0)                    # 4-byte Folded Reload
	call	mix
	lui	a0, %hi(h)
	lw	a1, %lo(h+4)(a0)
	lw	a0, %lo(h)(a0)
	call	print_num
	lw	a0, -72(s0)                     # 4-byte Folded Reload
	lw	ra, 140(sp)                     # 4-byte Folded Reload
	lw	s0, 136(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 144
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        # -- End function
	.p2align	1                               # -- Begin function mix
	.type	mix,@function
mix:                                    # @mix
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	addi	s0, sp, 16
                                        # kill: def $x12 killed $x11
                                        # kill: def $x12 killed $x10
	sw	a1, -12(s0)
	sw	a0, -16(s0)
	lui	a1, %hi(h)
	lw	a0, %lo(h)(a1)
	lw	a3, %lo(h+4)(a1)
	lw	a2, -16(s0)
	lw	a4, -12(s0)
	xor	a4, a4, a3
	xor	a2, a2, a0
	li	a3, 435
	mulhu	a0, a2, a3
	slli	a5, a2, 8
	add	a0, a0, a5
	mul	a4, a4, a3
	add	a0, a0, a4
	mul	a2, a2, a3
	sw	a2, %lo(h)(a1)
	sw	a0, %lo(h+4)(a1)
	lw	a1, -12(s0)
	lw	a0, -16(s0)
	call	print_num
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end1:
	.size	mix, .Lfunc_end1-mix
                                        # -- End function
	.p2align	1                               # -- Begin function print_num
	.type	print_num,@function
print_num:                              # @print_num
# %bb.0:
	addi	sp, sp, -48
	sw	ra, 44(sp)                      # 4-byte Folded Spill
	sw	s0, 40(sp)                      # 4-byte Folded Spill
	addi	s0, sp, 48
                                        # kill: def $x12 killed $x11
                                        # kill: def $x12 killed $x10
	sw	a1, -12(s0)
	sw	a0, -16(s0)
	li	a0, 23
	sw	a0, -44(s0)
	lw	a1, -44(s0)
	addi	a0, s0, -40
	add	a1, a1, a0
	li	a0, 10
	sb	a0, 0(a1)
	j	.LBB2_1
.LBB2_1:                                # =>This Inner Loop Header: Depth=1
	lw	a3, -16(s0)
	lw	a0, -12(s0)
	slli	a2, a0, 31
	srli	a1, a3, 1
	or	a1, a1, a2
	srli	a0, a0, 1
	add	a0, a0, a1
	sltu	a1, a0, a1
	add	a1, a1, a0
	lui	a0, 838861
	addi	a2, a0, -819
	mulhu	a4, a1, a2
	srli	a5, a4, 2
	andi	a4, a4, 124
	add	a4, a4, a5
	sub	a1, a1, a4
	slli	a1, a1, 1
	andi	a3, a3, 1
	or	a1, a1, a3
	ori	a1, a1, 48
	lw	a3, -44(s0)
	addi	a4, a3, -1
	sw	a4, -44(s0)
	addi	a3, s0, -40
	add	a3, a3, a4
	sb	a1, 0(a3)
	lw	a3, -16(s0)
	lw	a1, -12(s0)
	slli	a4, a1, 31
	srli	a3, a3, 1
	or	a4, a4, a3
	srli	a3, a1, 1
	add	a1, a4, a3
	sltu	a5, a1, a4
	add	a1, a1, a5
	mulhu	a5, a1, a2
	srli	a6, a5, 2
	andi	a5, a5, -4
	add	a5, a5, a6
	sub	a5, a1, a5
	sub	a1, a4, a5
	addi	a0, a0, -820
	mul	a6, a1, a0
	mulhu	a0, a1, a2
	add	a0, a0, a6
	sltu	a4, a4, a5
	sub	a3, a3, a4
	mul	a3, a3, a2
	add	a0, a0, a3
	mul	a1, a1, a2
	sw	a1, -16(s0)
	sw	a0, -12(s0)
	j	.LBB2_2
.LBB2_2:                                #   in Loop: Header=BB2_1 Depth=1
	lw	a1, -12(s0)
	lw	a0, -16(s0)
	or	a0, a0, a1
	bnez	a0, .LBB2_1
	j	.LBB2_3
.LBB2_3:
	lw	a2, -44(s0)
	addi	a0, s0, -40
	add	a0, a0, a2
	li	a1, 24
	sub	a1, a1, a2
	call	print
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	lw	s0, 40(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.Lfunc_end2:
	.size	print_num, .Lfunc_end2-print_num
                                        # -- End function
	.p2align	1                               # -- Begin function print
	.type	print,@function
print:                                  # @print
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	addi	s0, sp, 16
	sw	a0, -12(s0)
	sw	a1, -16(s0)
	lw	a2, -12(s0)
	lw	a3, -16(s0)
	li	a0, 64
	li	a1, 1
	call	sys3
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end3:
	.size	print, .Lfunc_end3-print
                                        # -- End function
	.p2align	1                               # -- Begin function sys3
	.type	sys3,@function
sys3:                                   # @sys3
# %bb.0:
	addi	sp, sp, -48
	sw	ra, 44(sp)                      # 4-byte Folded Spill
	sw	s0, 40(sp)                      # 4-byte Folded Spill
	addi	s0, sp, 48
	sw	a0, -12(s0)
	sw	a1, -16(s0)
	sw	a2, -20(s0)
	sw	a3, -24(s0)
	lw	a0, -16(s0)
	sw	a0, -28(s0)
	lw	a0, -20(s0)
	sw	a0, -32(s0)
	lw	a0, -24(s0)
	sw	a0, -36(s0)
	lw	a0, -12(s0)
	sw	a0, -40(s0)
	lw	a0, -28(s0)
	lw	a1, -32(s0)
	lw	a2, -36(s0)
	lw	a7, -40(s0)
	#APP
	ecall
	#NO_APP
	sw	a0, -28(s0)
	lw	a0, -28(s0)
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	lw	s0, 40(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.Lfunc_end4:
	.size	sys3, .Lfunc_end4-sys3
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
	.addrsig_sym mix
	.addrsig_sym print_num
	.addrsig_sym print
	.addrsig_sym sys3
	.addrsig_sym sa
	.addrsig_sym sb
	.addrsig_sym ua
	.addrsig_sym ub
	.addrsig_sym si
	.addrsig_sym ui
	.addrsig_sym d
	.addrsig_sym big
	.addrsig_sym f
	.addrsig_sym h
