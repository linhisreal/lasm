# exit: 134
	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"overflow.c"
	.globl	si                              # -- Begin function si
	.p2align	1
	.type	si,@function
si:                                     # @si
# %bb.0:
	addi	sp, sp, -32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	sw	s2, 16(sp)                      # 4-byte Folded Spill
	sw	s3, 12(sp)                      # 4-byte Folded Spill
	sw	s4, 8(sp)                       # 4-byte Folded Spill
	mv	s2, a1
	mv	s3, a0
	li	a0, 5
	sw	a0, 4(sp)
	srli	a0, s3, 31
	add	a0, a0, s3
	srai	s0, a0, 1
	srli	a0, a1, 31
	add	a0, a0, a1
	srai	s1, a0, 1
	mv	a0, s0
	mv	a1, s1
	call	__addvsi3
	mv	s4, a0
	mv	a0, s0
	mv	a1, s1
	call	__subvsi3
	mv	s0, a0
	srai	a0, s3, 31
	srli	a0, a0, 16
	add	a0, a0, s3
	srai	a0, a0, 16
	lui	a1, 67109
	addi	a1, a1, -557
	mulh	a1, s2, a1
	srli	a2, a1, 31
	srai	a1, a1, 6
	add	a1, a1, a2
	li	a2, 1000
	mul	a1, a1, a2
	sub	a1, s2, a1
	call	__mulvsi3
	mv	a3, a0
	lui	a0, %hi(.L.str)
	addi	a0, a0, %lo(.L.str)
	mv	a1, s4
	mv	a2, s0
	call	printf
	lui	a0, 349525
	addi	s1, a0, 1366
	mulh	a0, s3, s1
	srli	a1, a0, 31
	add	a0, a0, a1
	call	__negvsi2
	mv	s0, a0
	mulh	a0, s2, s1
	srli	a1, a0, 31
	add	a0, a0, a1
	call	__absvsi2
	mv	a2, a0
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	mv	a1, s0
	call	printf
	addi	a2, sp, 4
	mv	a0, s3
	mv	a1, s2
	call	__mulosi4
	lw	a2, 4(sp)
	mv	a1, a0
	lui	a0, %hi(.L.str.2)
	addi	a0, a0, %lo(.L.str.2)
	call	printf
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.Lfunc_end0:
	.size	si, .Lfunc_end0-si
                                        # -- End function
	.globl	di                              # -- Begin function di
	.p2align	1
	.type	di,@function
di:                                     # @di
# %bb.0:
	addi	sp, sp, -48
	sw	ra, 44(sp)                      # 4-byte Folded Spill
	sw	s0, 40(sp)                      # 4-byte Folded Spill
	sw	s1, 36(sp)                      # 4-byte Folded Spill
	sw	s2, 32(sp)                      # 4-byte Folded Spill
	sw	s3, 28(sp)                      # 4-byte Folded Spill
	sw	s4, 24(sp)                      # 4-byte Folded Spill
	sw	s5, 20(sp)                      # 4-byte Folded Spill
	sw	s6, 16(sp)                      # 4-byte Folded Spill
	sw	s7, 12(sp)                      # 4-byte Folded Spill
	sw	s8, 8(sp)                       # 4-byte Folded Spill
	sw	s9, 4(sp)                       # 4-byte Folded Spill
	mv	s2, a3
	mv	s3, a2
	mv	s4, a1
	mv	s5, a0
	li	a0, 5
	sw	a0, 0(sp)
	srli	a0, a1, 31
	add	a0, a0, s5
	srli	a1, a0, 1
	sltu	a0, a0, s5
	add	a0, a0, s4
	slli	a2, a0, 31
	or	s6, a1, a2
	srai	s7, a0, 1
	srli	a0, a3, 31
	add	a0, a0, s3
	srli	a1, a0, 1
	sltu	a0, a0, s3
	add	a0, a0, a3
	slli	s0, a0, 31
	or	s0, s0, a1
	srai	s1, a0, 1
	mv	a0, s6
	mv	a1, s7
	mv	a2, s0
	mv	a3, s1
	call	__addvdi3
	mv	s8, a0
	mv	s9, a1
	mv	a0, s6
	mv	a1, s7
	mv	a2, s0
	mv	a3, s1
	call	__subvdi3
	mv	s6, a0
	mv	s7, a1
	srai	a0, s4, 31
	add	a0, a0, s5
	sltu	s0, a0, s5
	add	s0, s0, s4
	srai	s1, s0, 31
	li	a2, 1000
	mv	a0, s3
	mv	a1, s2
	li	a3, 0
	call	__moddi3
	mv	a2, a0
	mv	a3, a1
	mv	a0, s0
	mv	a1, s1
	call	__mulvdi3
	mv	a6, a0
	lui	a0, %hi(.L.str.3)
	addi	a0, a0, %lo(.L.str.3)
	mv	a2, s8
	mv	a3, s9
	mv	a4, s6
	mv	a5, s7
	mv	a7, a1
	call	printf
	li	a2, 3
	mv	a0, s5
	mv	a1, s4
	li	a3, 0
	call	__divdi3
	call	__negvdi2
	mv	s0, a0
	mv	s1, a1
	li	a2, 3
	mv	a0, s3
	mv	a1, s2
	li	a3, 0
	call	__divdi3
	call	__absvdi2
	mv	a4, a0
	lui	a0, %hi(.L.str.4)
	addi	a0, a0, %lo(.L.str.4)
	mv	a2, s0
	mv	a3, s1
	mv	a5, a1
	call	printf
	mv	a4, sp
	mv	a0, s5
	mv	a1, s4
	mv	a2, s3
	mv	a3, s2
	call	__mulodi4
	lw	a4, 0(sp)
	mv	a2, a0
	lui	a0, %hi(.L.str.5)
	addi	a0, a0, %lo(.L.str.5)
	mv	a3, a1
	call	printf
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	lw	s0, 40(sp)                      # 4-byte Folded Reload
	lw	s1, 36(sp)                      # 4-byte Folded Reload
	lw	s2, 32(sp)                      # 4-byte Folded Reload
	lw	s3, 28(sp)                      # 4-byte Folded Reload
	lw	s4, 24(sp)                      # 4-byte Folded Reload
	lw	s5, 20(sp)                      # 4-byte Folded Reload
	lw	s6, 16(sp)                      # 4-byte Folded Reload
	lw	s7, 12(sp)                      # 4-byte Folded Reload
	lw	s8, 8(sp)                       # 4-byte Folded Reload
	lw	s9, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.Lfunc_end1:
	.size	di, .Lfunc_end1-di
                                        # -- End function
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	sw	s2, 16(sp)                      # 4-byte Folded Spill
	sw	s3, 12(sp)                      # 4-byte Folded Spill
	sw	s4, 8(sp)                       # 4-byte Folded Spill
	sw	s5, 4(sp)                       # 4-byte Folded Spill
	sw	s6, 0(sp)                       # 4-byte Folded Spill
	lui	a0, %hi(main.v)
	addi	s0, a0, %lo(main.v)
	lui	s3, 524288
	addi	s3, s3, -1
	lui	a0, 563901
	addi	s4, a0, -529
	lui	a0, 4660
	addi	s2, a0, 1383
	addi	s6, s0, 88
.LBB2_1:                                # =>This Inner Loop Header: Depth=1
	lw	s5, 4(s0)
	lw	s1, 0(s0)
	mv	a0, s1
	li	a1, 0
	call	si
	mv	a0, s1
	mv	a1, s5
	li	a2, 0
	li	a3, 0
	call	di
	li	a1, -1
	mv	a0, s1
	call	si
	li	a2, -1
	li	a3, -1
	mv	a0, s1
	mv	a1, s5
	call	di
	mv	a0, s1
	mv	a1, s3
	call	si
	mv	a0, s1
	mv	a1, s5
	mv	a2, s3
	li	a3, 0
	call	di
	mv	a0, s1
	mv	a1, s4
	call	si
	mv	a0, s1
	mv	a1, s5
	mv	a2, s4
	mv	a3, s2
	call	di
	mv	a0, s1
	li	a1, 0
	call	si
	lui	a3, 524288
	mv	a0, s1
	mv	a1, s5
	li	a2, 0
	call	di
	lui	a1, 1048560
	mv	a0, s1
	call	si
	lui	a2, 1048560
	li	a3, -1
	mv	a0, s1
	mv	a1, s5
	call	di
	addi	s0, s0, 8
	bne	s0, s6, .LBB2_1
# %bb.2:
	lui	a0, %hi(main.v)
	addi	s1, a0, %lo(main.v)
	lui	a0, %hi(.L.str.6)
	addi	s2, a0, %lo(.L.str.6)
	addi	s6, s1, 88
.LBB2_3:                                # =>This Inner Loop Header: Depth=1
	lw	s5, 4(s1)
	lw	s0, 0(s1)
	mv	a0, s0
	call	__clrsbsi2
	mv	s3, a0
	mv	a0, s0
	mv	a1, s5
	call	__clrsbdi2
	mv	s4, a0
	srli	a0, s5, 31
	add	a0, a0, s0
	srli	a1, a0, 1
	sltu	a0, a0, s0
	add	s5, s5, a0
	slli	a0, s5, 31
	or	a0, a0, a1
	srai	a1, s5, 1
	call	__negdi2
	mv	a4, a0
	mv	a5, a1
	mv	a0, s2
	mv	a1, s3
	mv	a2, s4
	call	printf
	addi	s1, s1, 8
	bne	s1, s6, .LBB2_3
# %bb.4:
	li	a0, 0
	call	fflush
	lui	a0, 262144
	li	a1, 2
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	lw	s5, 4(sp)                       # 4-byte Folded Reload
	lw	s6, 0(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	tail	__mulvsi3
.Lfunc_end2:
	.size	main, .Lfunc_end2-main
                                        # -- End function
	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"%d %d %d "
	.size	.L.str, 10

	.type	.L.str.1,@object                # @.str.1
.L.str.1:
	.asciz	"%d %d "
	.size	.L.str.1, 7

	.type	.L.str.2,@object                # @.str.2
.L.str.2:
	.asciz	"%d %d\n"
	.size	.L.str.2, 7

	.type	.L.str.3,@object                # @.str.3
.L.str.3:
	.asciz	"%lld %lld %lld "
	.size	.L.str.3, 16

	.type	.L.str.4,@object                # @.str.4
.L.str.4:
	.asciz	"%lld %lld "
	.size	.L.str.4, 11

	.type	.L.str.5,@object                # @.str.5
.L.str.5:
	.asciz	"%lld %d\n"
	.size	.L.str.5, 9

	.type	main.v,@object                  # @main.v
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
main.v:
	.quad	0                               # 0x0
	.quad	1                               # 0x1
	.quad	-1                              # 0xffffffffffffffff
	.quad	7                               # 0x7
	.quad	2147483647                      # 0x7fffffff
	.quad	-2147483648                     # 0xffffffff80000000
	.quad	81985529216486895               # 0x123456789abcdef
	.quad	9223372036854775807             # 0x7fffffffffffffff
	.quad	-9223372036854775808            # 0x8000000000000000
	.quad	46341                           # 0xb505
	.quad	-65536                          # 0xffffffffffff0000
	.size	main.v, 88

	.type	.L.str.6,@object                # @.str.6
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.6:
	.asciz	"%d %d %lld\n"
	.size	.L.str.6, 12

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
