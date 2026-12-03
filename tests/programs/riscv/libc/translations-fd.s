	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"translations.cpp"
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
	sw	s2, 16(sp)                      # 4-byte Folded Spill
	sw	s3, 12(sp)                      # 4-byte Folded Spill
	sw	s4, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	lui	a0, %hi(.L.str)
	addi	s4, a0, %lo(.L.str)
	lui	a0, %hi(.L.str.1)
	addi	s2, a0, %lo(.L.str.1)
	lui	a0, %hi(.L.str.2)
	addi	s1, a0, %lo(.L.str.2)
	lui	a0, %hi(_ZL6french)
	addi	a3, a0, %lo(_ZL6french)
	li	a4, 5
	mv	a0, s4
	mv	a1, s2
	mv	a2, s1
	li	a5, 0
	call	_ZL9cataloguePKcS0_S0_S0_PK4textii
	lui	a0, %hi(.L.str.4)
	addi	a1, a0, %lo(.L.str.4)
	lui	a0, %hi(_ZL8canadian)
	addi	s3, a0, %lo(_ZL8canadian)
	li	a4, 2
	mv	a0, s4
	mv	a2, s1
	mv	a3, s3
	li	a5, 0
	call	_ZL9cataloguePKcS0_S0_S0_PK4textii
	lui	a0, %hi(.L.str.5)
	addi	a2, a0, %lo(.L.str.5)
	lui	a0, %hi(_ZL5times)
	addi	a3, a0, %lo(_ZL5times)
	li	a4, 2
	mv	a0, s4
	mv	a1, s2
	li	a5, 0
	call	_ZL9cataloguePKcS0_S0_S0_PK4textii
	lui	a0, %hi(.L.str.6)
	addi	a1, a0, %lo(.L.str.6)
	lui	a0, %hi(_ZL6polish)
	addi	a3, a0, %lo(_ZL6polish)
	li	a4, 2
	li	a5, 1
	mv	a0, s4
	mv	a2, s1
	call	_ZL9cataloguePKcS0_S0_S0_PK4textii
	lui	a0, %hi(.L.str.7)
	addi	a1, a0, %lo(.L.str.7)
	lui	a0, %hi(_ZL7slovene)
	addi	a3, a0, %lo(_ZL7slovene)
	li	a4, 3
	mv	a0, s4
	mv	a2, s1
	li	a5, 0
	call	_ZL9cataloguePKcS0_S0_S0_PK4textii
	lui	a0, %hi(.L.str.8)
	addi	a0, a0, %lo(.L.str.8)
	li	a4, 2
	mv	a1, s2
	mv	a2, s1
	mv	a3, s3
	li	a5, 0
	call	_ZL9cataloguePKcS0_S0_S0_PK4textii
	li	a0, 0
	call	textdomain
	mv	a1, a0
	lui	a0, %hi(.L.str.9)
	addi	s0, a0, %lo(.L.str.9)
	mv	a0, s0
	call	printf
	lui	a0, %hi(.L.str.3)
	addi	s1, a0, %lo(.L.str.3)
	mv	a0, s1
	li	a1, 0
	call	bindtextdomain
	call	puts
	mv	a0, s1
	mv	a1, s4
	call	bindtextdomain
	mv	a1, a0
	mv	a0, s0
	call	printf
	mv	a0, s1
	li	a1, 0
	call	bindtextdomain
	call	puts
	mv	a0, s1
	call	textdomain
	mv	a1, a0
	mv	a0, s0
	call	printf
	li	a0, 0
	call	textdomain
	call	puts
	mv	a0, s1
	li	a1, 0
	call	bind_textdomain_codeset
	beqz	a0, .LBB0_2
# %bb.1:
	lui	a0, %hi(.L.str.12)
	addi	a1, a0, %lo(.L.str.12)
	j	.LBB0_3
.LBB0_2:
	lui	a0, %hi(.L.str.13)
	addi	a1, a0, %lo(.L.str.13)
.LBB0_3:
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
	call	printf
	lui	a0, %hi(.L.str.14)
	addi	a1, a0, %lo(.L.str.14)
	mv	a0, s1
	call	bind_textdomain_codeset
	call	puts
	lui	a0, %hi(.L.str.15)
	addi	s0, a0, %lo(.L.str.15)
	mv	a0, s0
	call	gettext
	xor	a0, a0, s0
	seqz	s1, a0
	mv	a0, s0
	call	gettext
	mv	a2, a0
	lui	a0, %hi(.L.str.16)
	addi	a0, a0, %lo(.L.str.16)
	mv	a1, s1
	call	printf
	lui	a0, %hi(_ZZL6countsvE3all)
	addi	s1, a0, %lo(_ZZL6countsvE3all)
	lui	a0, %hi(.L.str.60)
	addi	s2, a0, %lo(.L.str.60)
	lui	a0, %hi(.L.str.61)
	addi	s3, a0, %lo(.L.str.61)
	addi	s4, s1, 60
.LBB0_4:                                # =>This Inner Loop Header: Depth=1
	lw	s0, 0(s1)
	mv	a0, s2
	mv	a1, s3
	mv	a2, s0
	call	ngettext
	mv	a1, s0
	call	printf
	li	a0, 124
	call	putchar
	addi	s1, s1, 4
	bne	s1, s4, .LBB0_4
# %bb.5:
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.17)
	addi	a1, a0, %lo(.L.str.17)
	li	a0, 6
	call	setlocale
	bnez	a0, .LBB0_7
# %bb.6:
	lui	a0, %hi(.L.str.18)
	addi	a0, a0, %lo(.L.str.18)
	call	puts
.LBB0_7:
	call	__errno_location
	mv	s0, a0
	li	a0, 5
	sw	a0, 0(s0)
	lui	a0, %hi(.L.str.15)
	addi	s1, a0, %lo(.L.str.15)
	mv	a0, s1
	call	gettext
	mv	s2, a0
	lui	a0, %hi(.L.str.20)
	addi	a0, a0, %lo(.L.str.20)
	call	gettext
	mv	s3, a0
	lui	a0, %hi(.L.str.21)
	addi	a0, a0, %lo(.L.str.21)
	call	gettext
	lw	a4, 0(s0)
	mv	a3, a0
	lui	a0, %hi(.L.str.19)
	addi	a0, a0, %lo(.L.str.19)
	mv	a1, s2
	mv	a2, s3
	call	printf
	lui	a0, %hi(.L.str.3)
	addi	s0, a0, %lo(.L.str.3)
	mv	a0, s0
	mv	a1, s1
	call	dgettext
	mv	s2, a0
	lui	a0, %hi(.L.str.23)
	addi	a0, a0, %lo(.L.str.23)
	mv	a1, s1
	call	dgettext
	mv	s3, a0
	li	a2, 2
	mv	a0, s0
	mv	a1, s1
	call	dcgettext
	mv	a3, a0
	lui	a0, %hi(.L.str.22)
	addi	a0, a0, %lo(.L.str.22)
	mv	a1, s2
	mv	a2, s3
	call	printf
	lui	a0, %hi(.L.str.24)
	addi	a0, a0, %lo(.L.str.24)
	call	gettext
	call	puts
	lui	a0, %hi(.L.str.26)
	addi	s0, a0, %lo(.L.str.26)
	mv	a0, s0
	call	gettext
	beqz	a0, .LBB0_9
# %bb.8:
	mv	a0, s0
	call	gettext
	lui	a1, %hi(.L.str.27)
	addi	a1, a1, %lo(.L.str.27)
	call	strstr
	snez	a1, a0
	j	.LBB0_10
.LBB0_9:
	li	a1, 0
.LBB0_10:
	lui	a0, %hi(.L.str.25)
	addi	a0, a0, %lo(.L.str.25)
	call	printf
	lui	a0, %hi(_ZZL6countsvE3all)
	addi	s1, a0, %lo(_ZZL6countsvE3all)
	lui	a0, %hi(.L.str.60)
	addi	s2, a0, %lo(.L.str.60)
	lui	a0, %hi(.L.str.61)
	addi	s3, a0, %lo(.L.str.61)
	addi	s4, s1, 60
.LBB0_11:                               # =>This Inner Loop Header: Depth=1
	lw	s0, 0(s1)
	mv	a0, s2
	mv	a1, s3
	mv	a2, s0
	call	ngettext
	mv	a1, s0
	call	printf
	li	a0, 124
	call	putchar
	addi	s1, s1, 4
	bne	s1, s4, .LBB0_11
# %bb.12:
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.23)
	addi	a0, a0, %lo(.L.str.23)
	lui	a1, %hi(.L.str.28)
	addi	a1, a1, %lo(.L.str.28)
	lui	a2, %hi(.L.str.29)
	addi	a2, a2, %lo(.L.str.29)
	li	a3, 2
	call	dngettext
	call	puts
	lui	a0, %hi(.L.str.30)
	addi	a1, a0, %lo(.L.str.30)
	li	a0, 5
	call	setlocale
	bnez	a0, .LBB0_14
# %bb.13:
	lui	a0, %hi(.L.str.31)
	addi	a0, a0, %lo(.L.str.31)
	call	puts
.LBB0_14:
	lui	a0, %hi(.L.str.15)
	addi	a0, a0, %lo(.L.str.15)
	call	gettext
	mv	s0, a0
	lui	a0, %hi(.L.str.21)
	addi	a0, a0, %lo(.L.str.21)
	call	gettext
	mv	a2, a0
	lui	a0, %hi(.L.str.32)
	addi	a0, a0, %lo(.L.str.32)
	mv	a1, s0
	call	printf
	lui	a0, %hi(.L.str.33)
	addi	a1, a0, %lo(.L.str.33)
	li	a0, 5
	call	setlocale
	bnez	a0, .LBB0_16
# %bb.15:
	lui	a0, %hi(.L.str.34)
	addi	a0, a0, %lo(.L.str.34)
	call	puts
.LBB0_16:
	lui	a0, %hi(_ZZL6countsvE3all)
	addi	s1, a0, %lo(_ZZL6countsvE3all)
	lui	a0, %hi(.L.str.60)
	addi	s2, a0, %lo(.L.str.60)
	lui	a0, %hi(.L.str.61)
	addi	s3, a0, %lo(.L.str.61)
	addi	s4, s1, 60
.LBB0_17:                               # =>This Inner Loop Header: Depth=1
	lw	s0, 0(s1)
	mv	a0, s2
	mv	a1, s3
	mv	a2, s0
	call	ngettext
	mv	a1, s0
	call	printf
	li	a0, 124
	call	putchar
	addi	s1, s1, 4
	bne	s1, s4, .LBB0_17
# %bb.18:
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.35)
	addi	a1, a0, %lo(.L.str.35)
	li	a0, 5
	call	setlocale
	bnez	a0, .LBB0_20
# %bb.19:
	lui	a0, %hi(.L.str.36)
	addi	a0, a0, %lo(.L.str.36)
	call	puts
.LBB0_20:
	lui	a0, %hi(_ZZL6countsvE3all)
	addi	s1, a0, %lo(_ZZL6countsvE3all)
	lui	a0, %hi(.L.str.60)
	addi	s2, a0, %lo(.L.str.60)
	lui	a0, %hi(.L.str.61)
	addi	s3, a0, %lo(.L.str.61)
	addi	s4, s1, 60
.LBB0_21:                               # =>This Inner Loop Header: Depth=1
	lw	s0, 0(s1)
	mv	a0, s2
	mv	a1, s3
	mv	a2, s0
	call	ngettext
	mv	a1, s0
	call	printf
	li	a0, 124
	call	putchar
	addi	s1, s1, 4
	bne	s1, s4, .LBB0_21
# %bb.22:
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.37)
	addi	a0, a0, %lo(.L.str.37)
	lui	a1, %hi(.L.str.38)
	addi	a1, a1, %lo(.L.str.38)
	li	a2, 1
	call	setenv
	lui	a0, %hi(.L.str.17)
	addi	a1, a0, %lo(.L.str.17)
	li	a0, 5
	call	setlocale
	lui	a0, %hi(.L.str.15)
	addi	a0, a0, %lo(.L.str.15)
	call	gettext
	mv	s0, a0
	lui	a0, %hi(.L.str.20)
	addi	a0, a0, %lo(.L.str.20)
	call	gettext
	mv	s1, a0
	lui	a0, %hi(.L.str.21)
	addi	a0, a0, %lo(.L.str.21)
	call	gettext
	mv	a3, a0
	lui	a0, %hi(.L.str.39)
	addi	a0, a0, %lo(.L.str.39)
	mv	a1, s0
	mv	a2, s1
	call	printf
	lui	a0, %hi(_ZZL6countsvE3all)
	addi	s1, a0, %lo(_ZZL6countsvE3all)
	lui	a0, %hi(.L.str.60)
	addi	s2, a0, %lo(.L.str.60)
	lui	a0, %hi(.L.str.61)
	addi	s3, a0, %lo(.L.str.61)
	addi	s4, s1, 60
.LBB0_23:                               # =>This Inner Loop Header: Depth=1
	lw	s0, 0(s1)
	mv	a0, s2
	mv	a1, s3
	mv	a2, s0
	call	ngettext
	mv	a1, s0
	call	printf
	li	a0, 124
	call	putchar
	addi	s1, s1, 4
	bne	s1, s4, .LBB0_23
# %bb.24:
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.37)
	addi	s2, a0, %lo(.L.str.37)
	lui	a0, %hi(.L.str.40)
	addi	a1, a0, %lo(.L.str.40)
	li	a2, 1
	mv	a0, s2
	call	setenv
	lui	a0, %hi(.L.str.3)
	addi	s4, a0, %lo(.L.str.3)
	lui	a0, %hi(.L.str.8)
	addi	s3, a0, %lo(.L.str.8)
	mv	a0, s4
	mv	a1, s3
	call	bindtextdomain
	lui	a0, %hi(.L.str)
	addi	a1, a0, %lo(.L.str)
	mv	a0, s4
	call	bindtextdomain
	lui	a0, %hi(.L.str.17)
	addi	s0, a0, %lo(.L.str.17)
	li	a0, 5
	mv	a1, s0
	call	setlocale
	lui	a0, %hi(.L.str.15)
	addi	s1, a0, %lo(.L.str.15)
	mv	a0, s1
	call	gettext
	call	puts
	mv	a0, s2
	call	unsetenv
	li	a0, 5
	mv	a1, s0
	call	setlocale
	mv	a0, s4
	mv	a1, s3
	call	bindtextdomain
	mv	a0, s1
	call	gettext
	call	puts
	lui	a0, %hi(.L.str.41)
	addi	a1, a0, %lo(.L.str.41)
	li	a0, 6
	call	setlocale
	mv	a0, s1
	call	gettext
	call	puts
	li	a0, 0
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL9cataloguePKcS0_S0_S0_PK4textii
	.type	_ZL9cataloguePKcS0_S0_S0_PK4textii,@function
_ZL9cataloguePKcS0_S0_S0_PK4textii:     # @_ZL9cataloguePKcS0_S0_S0_PK4textii
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -288
	.cfi_def_cfa_offset 288
	sw	ra, 284(sp)                     # 4-byte Folded Spill
	sw	s0, 280(sp)                     # 4-byte Folded Spill
	sw	s1, 276(sp)                     # 4-byte Folded Spill
	sw	s2, 272(sp)                     # 4-byte Folded Spill
	sw	s3, 268(sp)                     # 4-byte Folded Spill
	sw	s4, 264(sp)                     # 4-byte Folded Spill
	sw	s5, 260(sp)                     # 4-byte Folded Spill
	sw	s6, 256(sp)                     # 4-byte Folded Spill
	sw	s7, 252(sp)                     # 4-byte Folded Spill
	sw	s8, 248(sp)                     # 4-byte Folded Spill
	sw	s9, 244(sp)                     # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	.cfi_offset s5, -28
	.cfi_offset s6, -32
	.cfi_offset s7, -36
	.cfi_offset s8, -40
	.cfi_offset s9, -44
	mv	s6, a5
	mv	s3, a4
	mv	s2, a3
	mv	s4, a2
	mv	s5, a1
	mv	s1, a0
	li	a1, 493
	call	mkdir
	lui	a0, %hi(.L.str.42)
	addi	a1, a0, %lo(.L.str.42)
	addi	a0, sp, 44
	mv	a2, s1
	mv	a3, s5
	call	sprintf
	addi	a0, sp, 44
	li	a1, 493
	call	mkdir
	lui	a0, %hi(.L.str.43)
	addi	a1, a0, %lo(.L.str.43)
	addi	a0, sp, 44
	mv	a2, s1
	mv	a3, s5
	mv	a4, s4
	call	sprintf
	addi	a0, sp, 44
	li	a1, 493
	call	mkdir
	lui	a0, %hi(.L.str.44)
	addi	a1, a0, %lo(.L.str.44)
	lui	a0, %hi(.L.str.3)
	addi	a5, a0, %lo(.L.str.3)
	addi	a0, sp, 44
	mv	a2, s1
	mv	a3, s5
	mv	a4, s4
	call	sprintf
	lui	a0, %hi(.L.str.45)
	addi	a1, a0, %lo(.L.str.45)
	addi	a0, sp, 44
	call	fopen64
	mv	s5, a0
	slli	a0, s3, 3
	addi	a0, a0, 28
	slli	s4, s3, 4
	addi	s9, s4, 28
	beqz	s6, .LBB1_2
# %bb.1:
	lui	a1, 909600
	addi	a1, a1, 1173
	sw	a1, 16(sp)
	sw	zero, 20(sp)
	srli	a1, s3, 8
	lui	a2, 16
	addi	a2, a2, -256
	and	a1, a1, a2
	srli	a3, s3, 24
	or	a1, a1, a3
	and	a3, s3, a2
	slli	a3, a3, 8
	slli	a4, s3, 24
	or	a3, a3, a4
	or	a1, a1, a3
	sw	a1, 24(sp)
	lui	a1, 114688
	sw	a1, 28(sp)
	srli	a1, a0, 8
	and	a1, a1, a2
	srli	a3, a0, 24
	or	a1, a1, a3
	and	a3, a0, a2
	slli	a3, a3, 8
	slli	a0, a0, 24
	or	a0, a0, a3
	or	a0, a0, a1
	sw	a0, 32(sp)
	sw	zero, 36(sp)
	srli	a0, s9, 8
	and	a0, a0, a2
	srli	a1, s9, 24
	or	a0, a0, a1
	and	a1, s9, a2
	slli	a1, a1, 8
	slli	a2, s9, 24
	or	a1, a1, a2
	or	a0, a0, a1
	j	.LBB1_3
.LBB1_2:
	lui	a1, 610369
	addi	a1, a1, 734
	sw	a1, 16(sp)
	sw	zero, 20(sp)
	sw	s3, 24(sp)
	li	a1, 28
	sw	a1, 28(sp)
	sw	a0, 32(sp)
	sw	zero, 36(sp)
	mv	a0, s9
.LBB1_3:
	sw	a0, 40(sp)
	addi	a0, sp, 16
	li	a1, 4
	li	a2, 7
	mv	a3, s5
	call	fwrite
	blez	s3, .LBB1_23
# %bb.4:
	addi	s0, s2, 8
	add	s7, s0, s4
	lui	a0, 16
	addi	s8, a0, -256
	j	.LBB1_6
.LBB1_5:                                #   in Loop: Header=BB1_6 Depth=1
	sw	a0, 12(sp)
	addi	a0, sp, 8
	li	a1, 4
	li	a2, 2
	mv	a3, s5
	call	fwrite
	add	s1, s1, s9
	addi	s0, s0, 16
	addi	s9, s1, 1
	beq	s0, s7, .LBB1_10
.LBB1_6:                                # =>This Inner Loop Header: Depth=1
	lw	s1, 0(s0)
	mv	a0, s1
	beqz	s6, .LBB1_8
# %bb.7:                                #   in Loop: Header=BB1_6 Depth=1
	srli	a0, s1, 8
	and	a0, a0, s8
	srli	a1, s1, 24
	or	a0, a0, a1
	and	a1, s1, s8
	slli	a1, a1, 8
	slli	a2, s1, 24
	or	a1, a1, a2
	or	a0, a0, a1
.LBB1_8:                                #   in Loop: Header=BB1_6 Depth=1
	sw	a0, 8(sp)
	mv	a0, s9
	beqz	s6, .LBB1_5
# %bb.9:                                #   in Loop: Header=BB1_6 Depth=1
	srli	a0, s9, 8
	and	a0, a0, s8
	srli	a1, s9, 24
	or	a0, a0, a1
	and	a1, s9, s8
	slli	a1, a1, 8
	slli	a2, s9, 24
	or	a1, a1, a2
	or	a0, a0, a1
	j	.LBB1_5
.LBB1_10:
	blez	s3, .LBB1_23
# %bb.11:
	addi	s0, s2, 12
	add	s7, s0, s4
	lui	a0, 16
	addi	s8, a0, -256
	j	.LBB1_13
.LBB1_12:                               #   in Loop: Header=BB1_13 Depth=1
	sw	a0, 12(sp)
	addi	a0, sp, 8
	li	a1, 4
	li	a2, 2
	mv	a3, s5
	call	fwrite
	add	s1, s1, s9
	addi	s0, s0, 16
	addi	s9, s1, 1
	beq	s0, s7, .LBB1_17
.LBB1_13:                               # =>This Inner Loop Header: Depth=1
	lw	s1, 0(s0)
	mv	a0, s1
	beqz	s6, .LBB1_15
# %bb.14:                               #   in Loop: Header=BB1_13 Depth=1
	srli	a0, s1, 8
	and	a0, a0, s8
	srli	a1, s1, 24
	or	a0, a0, a1
	and	a1, s1, s8
	slli	a1, a1, 8
	slli	a2, s1, 24
	or	a1, a1, a2
	or	a0, a0, a1
.LBB1_15:                               #   in Loop: Header=BB1_13 Depth=1
	sw	a0, 8(sp)
	mv	a0, s9
	beqz	s6, .LBB1_12
# %bb.16:                               #   in Loop: Header=BB1_13 Depth=1
	srli	a0, s9, 8
	and	a0, a0, s8
	srli	a1, s9, 24
	or	a0, a0, a1
	and	a1, s9, s8
	slli	a1, a1, 8
	slli	a2, s9, 24
	or	a1, a1, a2
	or	a0, a0, a1
	j	.LBB1_12
.LBB1_17:
	blez	s3, .LBB1_23
# %bb.18:
	addi	s0, s2, 8
	add	s1, s0, s4
.LBB1_19:                               # =>This Inner Loop Header: Depth=1
	lw	a2, 0(s0)
	lw	a0, -8(s0)
	addi	a2, a2, 1
	li	a1, 1
	mv	a3, s5
	call	fwrite
	addi	s0, s0, 16
	bne	s0, s1, .LBB1_19
# %bb.20:
	blez	s3, .LBB1_23
# %bb.21:
	addi	s2, s2, 12
	add	s4, s4, s2
.LBB1_22:                               # =>This Inner Loop Header: Depth=1
	lw	a2, 0(s2)
	lw	a0, -8(s2)
	addi	a2, a2, 1
	li	a1, 1
	mv	a3, s5
	call	fwrite
	addi	s2, s2, 16
	bne	s2, s4, .LBB1_22
.LBB1_23:
	mv	a0, s5
	call	fclose
	lw	ra, 284(sp)                     # 4-byte Folded Reload
	lw	s0, 280(sp)                     # 4-byte Folded Reload
	lw	s1, 276(sp)                     # 4-byte Folded Reload
	lw	s2, 272(sp)                     # 4-byte Folded Reload
	lw	s3, 268(sp)                     # 4-byte Folded Reload
	lw	s4, 264(sp)                     # 4-byte Folded Reload
	lw	s5, 260(sp)                     # 4-byte Folded Reload
	lw	s6, 256(sp)                     # 4-byte Folded Reload
	lw	s7, 252(sp)                     # 4-byte Folded Reload
	lw	s8, 248(sp)                     # 4-byte Folded Reload
	lw	s9, 244(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 288
	ret
.Lfunc_end1:
	.size	_ZL9cataloguePKcS0_S0_S0_PK4textii, .Lfunc_end1-_ZL9cataloguePKcS0_S0_S0_PK4textii
	.cfi_endproc
                                        # -- End function
	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"texts"
	.size	.L.str, 6

	.type	.L.str.1,@object                # @.str.1
.L.str.1:
	.asciz	"fr"
	.size	.L.str.1, 3

	.type	.L.str.2,@object                # @.str.2
.L.str.2:
	.asciz	"LC_MESSAGES"
	.size	.L.str.2, 12

	.type	.L.str.3,@object                # @.str.3
.L.str.3:
	.asciz	"tool"
	.size	.L.str.3, 5

	.type	_ZL6french,@object              # @_ZL6french
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
_ZL6french:
	.word	.L.str.26
	.word	.L.str.46
	.word	0                               # 0x0
	.word	82                              # 0x52
	.word	.L.str.21
	.word	.L.str.47
	.word	11                              # 0xb
	.word	17                              # 0x11
	.word	.L.str.15
	.word	.L.str.48
	.word	4                               # 0x4
	.word	6                               # 0x6
	.word	.L.str.24
	.word	.L.str.49
	.word	9                               # 0x9
	.word	7                               # 0x7
	.word	.L.str.50
	.word	.L.str.51
	.word	17                              # 0x11
	.word	22                              # 0x16
	.size	_ZL6french, 80

	.type	.L.str.4,@object                # @.str.4
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.4:
	.asciz	"fr_CA"
	.size	.L.str.4, 6

	.type	_ZL8canadian,@object            # @_ZL8canadian
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
_ZL8canadian:
	.word	.L.str.26
	.word	.L.str.52
	.word	0                               # 0x0
	.word	40                              # 0x28
	.word	.L.str.15
	.word	.L.str.53
	.word	4                               # 0x4
	.word	11                              # 0xb
	.size	_ZL8canadian, 32

	.type	.L.str.5,@object                # @.str.5
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.5:
	.asciz	"LC_TIME"
	.size	.L.str.5, 8

	.type	_ZL5times,@object               # @_ZL5times
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
_ZL5times:
	.word	.L.str.26
	.word	.L.str.52
	.word	0                               # 0x0
	.word	40                              # 0x28
	.word	.L.str.15
	.word	.L.str.54
	.word	4                               # 0x4
	.word	5                               # 0x5
	.size	_ZL5times, 32

	.type	.L.str.6,@object                # @.str.6
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.6:
	.asciz	"pl.utf8"
	.size	.L.str.6, 8

	.type	_ZL6polish,@object              # @_ZL6polish
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
_ZL6polish:
	.word	.L.str.26
	.word	.L.str.55
	.word	0                               # 0x0
	.word	141                             # 0x8d
	.word	.L.str.50
	.word	.L.str.56
	.word	17                              # 0x11
	.word	24                              # 0x18
	.size	_ZL6polish, 32

	.type	.L.str.7,@object                # @.str.7
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.7:
	.asciz	"sl_SI"
	.size	.L.str.7, 6

	.type	_ZL7slovene,@object             # @_ZL7slovene
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
_ZL7slovene:
	.word	.L.str.26
	.word	.L.str.57
	.word	0                               # 0x0
	.word	135                             # 0x87
	.word	.L.str.20
	.word	.L.str.58
	.word	5                               # 0x5
	.word	5                               # 0x5
	.word	.L.str.50
	.word	.L.str.59
	.word	17                              # 0x11
	.word	46                              # 0x2e
	.size	_ZL7slovene, 48

	.type	.L.str.8,@object                # @.str.8
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.8:
	.asciz	"others"
	.size	.L.str.8, 7

	.type	.L.str.9,@object                # @.str.9
.L.str.9:
	.asciz	"%s, "
	.size	.L.str.9, 5

	.type	.L.str.11,@object               # @.str.11
.L.str.11:
	.asciz	"%s "
	.size	.L.str.11, 4

	.type	.L.str.12,@object               # @.str.12
.L.str.12:
	.asciz	"a set"
	.size	.L.str.12, 6

	.type	.L.str.13,@object               # @.str.13
.L.str.13:
	.asciz	"no set"
	.size	.L.str.13, 7

	.type	.L.str.14,@object               # @.str.14
.L.str.14:
	.asciz	"UTF-8"
	.size	.L.str.14, 6

	.type	.L.str.15,@object               # @.str.15
.L.str.15:
	.asciz	"Open"
	.size	.L.str.15, 5

	.type	.L.str.16,@object               # @.str.16
.L.str.16:
	.asciz	"%d %s\n"
	.size	.L.str.16, 7

	.type	.L.str.17,@object               # @.str.17
.L.str.17:
	.asciz	"fr_FR.UTF-8"
	.size	.L.str.17, 12

	.type	.L.str.18,@object               # @.str.18
.L.str.18:
	.asciz	"no French"
	.size	.L.str.18, 10

	.type	.L.str.19,@object               # @.str.19
.L.str.19:
	.asciz	"%s, %s, %s%d\n"
	.size	.L.str.19, 14

	.type	.L.str.20,@object               # @.str.20
.L.str.20:
	.asciz	"Close"
	.size	.L.str.20, 6

	.type	.L.str.21,@object               # @.str.21
.L.str.21:
	.asciz	"Good \"day\"\n"
	.size	.L.str.21, 12

	.type	.L.str.22,@object               # @.str.22
.L.str.22:
	.asciz	"%s, %s, %s\n"
	.size	.L.str.22, 12

	.type	.L.str.23,@object               # @.str.23
.L.str.23:
	.asciz	"none"
	.size	.L.str.23, 5

	.type	.L.str.24,@object               # @.str.24
.L.str.24:
	.asciz	"door\004Open"
	.size	.L.str.24, 10

	.type	.L.str.25,@object               # @.str.25
.L.str.25:
	.asciz	"%d\n"
	.size	.L.str.25, 4

	.type	.L.str.26,@object               # @.str.26
.L.str.26:
	.zero	1
	.size	.L.str.26, 1

	.type	.L.str.27,@object               # @.str.27
.L.str.27:
	.asciz	"Plural-Forms"
	.size	.L.str.27, 13

	.type	.L.str.28,@object               # @.str.28
.L.str.28:
	.asciz	"one"
	.size	.L.str.28, 4

	.type	.L.str.29,@object               # @.str.29
.L.str.29:
	.asciz	"many"
	.size	.L.str.29, 5

	.type	.L.str.30,@object               # @.str.30
.L.str.30:
	.asciz	"fr_CA.UTF-8"
	.size	.L.str.30, 12

	.type	.L.str.31,@object               # @.str.31
.L.str.31:
	.asciz	"no Canadian French"
	.size	.L.str.31, 19

	.type	.L.str.32,@object               # @.str.32
.L.str.32:
	.asciz	"%s, %s"
	.size	.L.str.32, 7

	.type	.L.str.33,@object               # @.str.33
.L.str.33:
	.asciz	"pl_PL.UTF-8"
	.size	.L.str.33, 12

	.type	.L.str.34,@object               # @.str.34
.L.str.34:
	.asciz	"no Polish"
	.size	.L.str.34, 10

	.type	.L.str.35,@object               # @.str.35
.L.str.35:
	.asciz	"sl_SI.UTF-8"
	.size	.L.str.35, 12

	.type	.L.str.36,@object               # @.str.36
.L.str.36:
	.asciz	"no Slovene"
	.size	.L.str.36, 11

	.type	.L.str.37,@object               # @.str.37
.L.str.37:
	.asciz	"LANGUAGE"
	.size	.L.str.37, 9

	.type	.L.str.38,@object               # @.str.38
.L.str.38:
	.asciz	"xx:pl:sl_SI:fr"
	.size	.L.str.38, 15

	.type	.L.str.39,@object               # @.str.39
.L.str.39:
	.asciz	"%s, %s, %s"
	.size	.L.str.39, 11

	.type	.L.str.40,@object               # @.str.40
.L.str.40:
	.asciz	"C:fr"
	.size	.L.str.40, 5

	.type	.L.str.41,@object               # @.str.41
.L.str.41:
	.asciz	"C"
	.size	.L.str.41, 2

	.type	.L.str.42,@object               # @.str.42
.L.str.42:
	.asciz	"%s/%s"
	.size	.L.str.42, 6

	.type	.L.str.43,@object               # @.str.43
.L.str.43:
	.asciz	"%s/%s/%s"
	.size	.L.str.43, 9

	.type	.L.str.44,@object               # @.str.44
.L.str.44:
	.asciz	"%s/%s/%s/%s.mo"
	.size	.L.str.44, 15

	.type	.L.str.45,@object               # @.str.45
.L.str.45:
	.asciz	"w"
	.size	.L.str.45, 2

	.type	.L.str.46,@object               # @.str.46
.L.str.46:
	.asciz	"Content-Type: text/plain; charset=UTF-8\nPlural-Forms: nplurals=2; plural=(n > 1);\n"
	.size	.L.str.46, 83

	.type	.L.str.47,@object               # @.str.47
.L.str.47:
	.asciz	"Bonne \"journ\303\251e\"\n"
	.size	.L.str.47, 18

	.type	.L.str.48,@object               # @.str.48
.L.str.48:
	.asciz	"Ouvrir"
	.size	.L.str.48, 7

	.type	.L.str.49,@object               # @.str.49
.L.str.49:
	.asciz	"Ouverte"
	.size	.L.str.49, 8

	.type	.L.str.50,@object               # @.str.50
	.section	.rodata,"a",@progbits
.L.str.50:
	.asciz	"one file\000%d files"
	.size	.L.str.50, 18

	.type	.L.str.51,@object               # @.str.51
.L.str.51:
	.asciz	"un fichier\000%d fichiers"
	.size	.L.str.51, 23

	.type	.L.str.52,@object               # @.str.52
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.52:
	.asciz	"Content-Type: text/plain; charset=UTF-8\n"
	.size	.L.str.52, 41

	.type	.L.str.53,@object               # @.str.53
.L.str.53:
	.asciz	"Ouvrir (CA)"
	.size	.L.str.53, 12

	.type	.L.str.54,@object               # @.str.54
.L.str.54:
	.asciz	"Heure"
	.size	.L.str.54, 6

	.type	.L.str.55,@object               # @.str.55
.L.str.55:
	.asciz	"Content-Type: text/plain; charset=UTF-8\nPlural-Forms: nplurals=3; plural=(n==1 ? 0 : n%10>=2 && n%10<=4 && (n%100<10 || n%100>=20) ? 1 : 2);\n"
	.size	.L.str.55, 142

	.type	.L.str.56,@object               # @.str.56
	.section	.rodata,"a",@progbits
.L.str.56:
	.asciz	"plik\000%d pliki\000%d plik\303\263w"
	.size	.L.str.56, 25

	.type	.L.str.57,@object               # @.str.57
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.57:
	.asciz	"Content-Type: text/plain; charset=UTF-8\nPlural-Forms: nplurals=4; plural=(n%100==1 ? 1 : n%100==2 ? 2 : n%100==3 || n%100==4 ? 3 : 0);\n"
	.size	.L.str.57, 136

	.type	.L.str.58,@object               # @.str.58
.L.str.58:
	.asciz	"Zapri"
	.size	.L.str.58, 6

	.type	.L.str.59,@object               # @.str.59
	.section	.rodata,"a",@progbits
.L.str.59:
	.asciz	"%d datotek\000%d datoteka\000%d datoteki\000%d datoteke"
	.size	.L.str.59, 47

	.type	_ZZL6countsvE3all,@object       # @_ZZL6countsvE3all
	.p2align	2, 0x0
_ZZL6countsvE3all:
	.word	0                               # 0x0
	.word	1                               # 0x1
	.word	2                               # 0x2
	.word	3                               # 0x3
	.word	4                               # 0x4
	.word	5                               # 0x5
	.word	11                              # 0xb
	.word	12                              # 0xc
	.word	21                              # 0x15
	.word	22                              # 0x16
	.word	25                              # 0x19
	.word	101                             # 0x65
	.word	103                             # 0x67
	.word	112                             # 0x70
	.word	122                             # 0x7a
	.size	_ZZL6countsvE3all, 60

	.type	.L.str.60,@object               # @.str.60
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.60:
	.asciz	"one file"
	.size	.L.str.60, 9

	.type	.L.str.61,@object               # @.str.61
.L.str.61:
	.asciz	"%d files"
	.size	.L.str.61, 9

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym _ZL6french
	.addrsig_sym _ZL8canadian
	.addrsig_sym _ZL5times
	.addrsig_sym _ZL6polish
	.addrsig_sym _ZL7slovene
