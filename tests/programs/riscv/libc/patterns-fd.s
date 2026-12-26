	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"patterns.cpp"
	.section	.text._ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev,"axG",@progbits,_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev,comdat
	.weak	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev # -- Begin function _ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev
	.p2align	1
	.type	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev,@function
_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev: # @_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	sw	s1, 4(sp)                       # 4-byte Folded Spill
	sw	s2, 0(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	mv	s2, a0
	lw	a0, 0(a0)
	lw	s1, 4(s2)
	bne	a0, s1, .LBB0_4
# %bb.1:
	beqz	a0, .LBB0_7
.LBB0_2:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	lw	s2, 0(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	_ZdlPv
.LBB0_3:                                #   in Loop: Header=BB0_4 Depth=1
	addi	a0, s0, 16
	beq	a0, s1, .LBB0_6
.LBB0_4:                                # =>This Inner Loop Header: Depth=1
	lw	a1, 0(a0)
	addi	s0, a0, 8
	beq	a1, s0, .LBB0_3
# %bb.5:                                #   in Loop: Header=BB0_4 Depth=1
	mv	a0, a1
	call	_ZdlPv
	j	.LBB0_3
.LBB0_6:
	lw	a0, 0(s2)
	bnez	a0, .LBB0_2
.LBB0_7:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	lw	s2, 0(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end0:
	.size	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev, .Lfunc_end0-_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev
	.cfi_endproc
                                        # -- End function
	.text
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
.Lfunc_begin0:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception0
# %bb.0:
	addi	sp, sp, -128
	.cfi_def_cfa_offset 128
	sw	ra, 124(sp)                     # 4-byte Folded Spill
	sw	s0, 120(sp)                     # 4-byte Folded Spill
	sw	s1, 116(sp)                     # 4-byte Folded Spill
	sw	s2, 112(sp)                     # 4-byte Folded Spill
	sw	s3, 108(sp)                     # 4-byte Folded Spill
	sw	s4, 104(sp)                     # 4-byte Folded Spill
	sw	s5, 100(sp)                     # 4-byte Folded Spill
	sw	s6, 96(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	.cfi_offset s5, -28
	.cfi_offset s6, -32
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	li	a2, 2
	li	s6, 2
	li	a1, 0
	li	a3, 0
	call	setvbuf
	sb	zero, 68(sp)
	lui	a0, 361862
	addi	a0, a0, -1960
	sw	a0, 64(sp)
	lui	a0, 361863
	addi	a0, a0, 878
	sw	a0, 60(sp)
	lui	a0, 468567
	addi	a0, a0, 1140
	sw	a0, 56(sp)
	lui	a0, 399107
	addi	a0, a0, -659
	sw	a0, 52(sp)
	lui	a0, 472599
	addi	a0, a0, -977
	sw	a0, 48(sp)
	lui	a0, 460503
	addi	a0, a0, 1071
	sw	a0, 44(sp)
	addi	a0, sp, 44
	call	mkdtemp
	addi	a0, sp, 44
	call	chdir
	lui	a0, %hi(_ZL3topB5cxx11)
	addi	s0, a0, %lo(_ZL3topB5cxx11)
	lw	s1, 4(s0)
	addi	a0, sp, 44
	call	strlen
	mv	a4, a0
	addi	a3, sp, 44
	mv	a0, s0
	li	a1, 0
	mv	a2, s1
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj
	lui	a0, %hi(.L.str)
	addi	s0, a0, %lo(.L.str)
	li	a1, 493
	mv	a0, s0
	call	mkdir
	lui	a0, %hi(.L.str.2)
	addi	a0, a0, %lo(.L.str.2)
	li	a1, 493
	call	mkdir
	lui	a0, %hi(.L.str.3)
	addi	s2, a0, %lo(.L.str.3)
	li	a1, 493
	mv	a0, s2
	call	mkdir
	lui	a0, %hi(.L.str.4)
	addi	a0, a0, %lo(.L.str.4)
	li	a1, 493
	call	mkdir
	lui	a0, %hi(.L.str.5)
	addi	a0, a0, %lo(.L.str.5)
	li	a1, 493
	call	mkdir
	lui	a0, %hi(.L.str.6)
	addi	a0, a0, %lo(.L.str.6)
	li	a1, 65
	li	a2, 420
	call	open64
	call	close
	lui	a0, %hi(.L.str.7)
	addi	a0, a0, %lo(.L.str.7)
	li	a1, 65
	li	a2, 420
	call	open64
	call	close
	lui	a0, %hi(.L.str.8)
	addi	a0, a0, %lo(.L.str.8)
	li	a1, 65
	li	a2, 420
	call	open64
	call	close
	lui	a0, %hi(.L.str.9)
	addi	a0, a0, %lo(.L.str.9)
	li	a1, 65
	li	a2, 420
	call	open64
	call	close
	lui	a0, %hi(.L.str.10)
	addi	a0, a0, %lo(.L.str.10)
	li	a1, 65
	li	a2, 420
	call	open64
	call	close
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
	li	a1, 65
	li	a2, 420
	call	open64
	call	close
	lui	a0, %hi(.L.str.12)
	addi	s1, a0, %lo(.L.str.12)
	li	a1, 65
	li	a2, 420
	mv	a0, s1
	call	open64
	call	close
	lui	a0, %hi(.L.str.13)
	addi	a0, a0, %lo(.L.str.13)
	li	a1, 65
	li	a2, 420
	call	open64
	call	close
	lui	a0, %hi(.L.str.14)
	addi	a0, a0, %lo(.L.str.14)
	li	a1, 65
	li	a2, 420
	call	open64
	call	close
	lui	a0, %hi(.L.str.15)
	addi	a0, a0, %lo(.L.str.15)
	li	a1, 65
	li	a2, 420
	call	open64
	call	close
	lui	a0, %hi(.L.str.17)
	addi	s4, a0, %lo(.L.str.17)
	mv	a0, s0
	mv	a1, s4
	call	symlink
	lui	a0, %hi(.L.str.18)
	addi	a0, a0, %lo(.L.str.18)
	lui	a1, %hi(.L.str.19)
	addi	s5, a1, %lo(.L.str.19)
	mv	a1, s5
	call	symlink
	lui	a0, %hi(.L.str.20)
	addi	a1, a0, %lo(.L.str.20)
	mv	a0, s1
	call	fopen64
	mv	s1, a0
	lui	a0, %hi(.L.str.21)
	addi	a0, a0, %lo(.L.str.21)
	li	a1, 10
	li	a2, 1
	li	s3, 1
	mv	a3, s1
	call	fwrite
	mv	a0, s1
	call	fclose
	lui	a0, %hi(.L.str.22)
	addi	s1, a0, %lo(.L.str.22)
	mv	a0, s1
	li	a1, 0
	call	_ZL5globsPKci
	li	a1, 2
	mv	a0, s1
	call	_ZL5globsPKci
	lui	a0, %hi(.L.str.23)
	addi	a0, a0, %lo(.L.str.23)
	li	a1, 0
	call	_ZL5globsPKci
	lui	a0, %hi(.L.str.24)
	addi	a0, a0, %lo(.L.str.24)
	li	a1, 0
	call	_ZL5globsPKci
	lui	a0, %hi(.L.str.25)
	addi	a0, a0, %lo(.L.str.25)
	li	a1, 0
	call	_ZL5globsPKci
	lui	a0, %hi(.L.str.26)
	addi	a0, a0, %lo(.L.str.26)
	li	a1, 0
	call	_ZL5globsPKci
	lui	a0, %hi(.L.str.27)
	addi	a0, a0, %lo(.L.str.27)
	li	a1, 1024
	call	_ZL5globsPKci
	lui	a0, %hi(.L.str.28)
	addi	a0, a0, %lo(.L.str.28)
	li	a1, 1024
	call	_ZL5globsPKci
	lui	a0, %hi(.L.str.29)
	addi	s1, a0, %lo(.L.str.29)
	mv	a0, s1
	li	a1, 0
	call	_ZL5globsPKci
	li	a1, 16
	mv	a0, s1
	call	_ZL5globsPKci
	lui	a0, %hi(.L.str.30)
	addi	a0, a0, %lo(.L.str.30)
	slli	a1, s3, 11
	call	_ZL5globsPKci
	lui	a0, %hi(.L.str.31)
	addi	a0, a0, %lo(.L.str.31)
	li	a1, 0
	call	_ZL5globsPKci
	lui	a0, %hi(.L.str.32)
	addi	a0, a0, %lo(.L.str.32)
	li	a1, 0
	call	_ZL5globsPKci
	lui	a0, %hi(.L.str.33)
	addi	a0, a0, %lo(.L.str.33)
	lui	a1, %hi(.L.str.34)
	addi	a1, a1, %lo(.L.str.34)
	li	a2, 1
	call	setenv
	lui	a0, %hi(.L.str.35)
	addi	a0, a0, %lo(.L.str.35)
	lui	a1, 1
	addi	a1, a1, 16
	call	_ZL5globsPKci
	sw	s6, 16(sp)
	lui	a0, %hi(.L.str.36)
	addi	a0, a0, %lo(.L.str.36)
	li	a1, 8
	addi	a3, sp, 8
	li	a2, 0
	call	glob64
	lui	a0, %hi(.L.str.37)
	addi	a0, a0, %lo(.L.str.37)
	li	a1, 40
	addi	a3, sp, 8
	li	a2, 0
	call	glob64
	lw	a0, 12(sp)
	lw	a1, 8(sp)
	lw	a2, 0(a0)
	lw	a3, 8(a0)
	lw	a4, 16(a0)
	seqz	a2, a2
	lui	a0, %hi(.L.str.38)
	addi	a0, a0, %lo(.L.str.38)
	call	printf
	addi	a0, sp, 8
	call	globfree64
	lui	a0, %hi(.L.str.39)
	addi	a0, a0, %lo(.L.str.39)
	lui	a1, %hi(.L.str.40)
	addi	a1, a1, %lo(.L.str.40)
	li	a2, 1
	call	setenv
	lui	a0, %hi(.L.str.41)
	addi	a0, a0, %lo(.L.str.41)
	call	unsetenv
	lui	a0, %hi(.L.str.42)
	addi	a0, a0, %lo(.L.str.42)
	li	a1, 0
	call	_ZL5wordsPKci
	lui	a0, %hi(.L.str.43)
	addi	a0, a0, %lo(.L.str.43)
	li	a1, 0
	call	_ZL5wordsPKci
	lui	a0, %hi(.L.str.44)
	addi	a0, a0, %lo(.L.str.44)
	li	a1, 0
	call	_ZL5wordsPKci
	lui	a0, %hi(.L.str.45)
	addi	a0, a0, %lo(.L.str.45)
	li	a1, 0
	call	_ZL5wordsPKci
	lui	a0, %hi(.L.str.46)
	addi	a0, a0, %lo(.L.str.46)
	li	a1, 4
	call	_ZL5wordsPKci
	lui	a0, %hi(.L.str.47)
	addi	a0, a0, %lo(.L.str.47)
	li	a1, 32
	call	_ZL5wordsPKci
	lui	a0, %hi(.L.str.48)
	addi	a0, a0, %lo(.L.str.48)
	li	a1, 0
	call	_ZL5wordsPKci
	lui	a0, %hi(.L.str.49)
	addi	a0, a0, %lo(.L.str.49)
	li	a1, 0
	call	_ZL5wordsPKci
	lui	a0, %hi(.L.str.50)
	addi	s3, a0, %lo(.L.str.50)
	mv	a0, s3
	li	a1, 0
	call	_ZL5wordsPKci
	lui	a0, %hi(.L.str.51)
	addi	a0, a0, %lo(.L.str.51)
	lui	a1, %hi(.L.str.52)
	addi	a1, a1, %lo(.L.str.52)
	call	symlink
	lui	a0, %hi(_ZL4tellPKcPK4statiP3FTW)
	addi	s1, a0, %lo(_ZL4tellPKcPK4statiP3FTW)
	li	a2, 8
	li	a3, 1
	mv	a0, s0
	mv	a1, s1
	call	nftw64
	mv	a1, a0
	lui	a0, %hi(.L.str.53)
	addi	a0, a0, %lo(.L.str.53)
	call	_ZL4showPKci
	lui	a0, %hi(.L.str.55)
	addi	a0, a0, %lo(.L.str.55)
	li	a2, 8
	li	a3, 13
	mv	a1, s1
	call	nftw64
	mv	a1, a0
	lui	a0, %hi(.L.str.54)
	addi	a0, a0, %lo(.L.str.54)
	call	_ZL4showPKci
	li	a2, 8
	li	a3, 5
	mv	a0, s0
	mv	a1, s1
	call	nftw64
	mv	a1, a0
	lui	a0, %hi(.L.str.56)
	addi	a0, a0, %lo(.L.str.56)
	call	_ZL4showPKci
	li	a2, 8
	mv	a0, s5
	mv	a1, s1
	li	a3, 0
	call	nftw64
	mv	a1, a0
	lui	a0, %hi(.L.str.57)
	addi	a0, a0, %lo(.L.str.57)
	call	_ZL4showPKci
	lui	a0, %hi(_ZL4skipPKcPK4statiP3FTW)
	addi	a1, a0, %lo(_ZL4skipPKcPK4statiP3FTW)
	li	a2, 8
	li	a3, 17
	mv	a0, s0
	call	nftw64
	mv	a1, a0
	lui	a0, %hi(.L.str.58)
	addi	a0, a0, %lo(.L.str.58)
	call	_ZL4showPKci
	lui	a0, %hi(_ZL5olderPKcPK4stati)
	addi	s1, a0, %lo(_ZL5olderPKcPK4stati)
	li	a2, 8
	mv	a0, s2
	mv	a1, s1
	call	ftw64
	mv	a1, a0
	lui	a0, %hi(.L.str.59)
	addi	a0, a0, %lo(.L.str.59)
	call	_ZL4showPKci
	li	a2, 8
	mv	a0, s4
	mv	a1, s1
	call	ftw64
	mv	a1, a0
	lui	a0, %hi(.L.str.60)
	addi	a0, a0, %lo(.L.str.60)
	call	_ZL4showPKci
	lui	a0, %hi(_ZL5stopsPKcPK4stati)
	addi	s1, a0, %lo(_ZL5stopsPKcPK4stati)
	li	a2, 8
	mv	a0, s0
	mv	a1, s1
	call	ftw64
	mv	a1, a0
	lui	a0, %hi(.L.str.61)
	addi	a0, a0, %lo(.L.str.61)
	call	_ZL4showPKci
	lui	a0, %hi(.L.str.63)
	addi	s2, a0, %lo(.L.str.63)
	li	a2, 8
	mv	a0, s2
	mv	a1, s1
	call	ftw64
	mv	a1, a0
	lui	a0, %hi(.L.str.62)
	addi	a0, a0, %lo(.L.str.62)
	call	_ZL4showPKci
	lui	a0, %hi(.L.str.64)
	addi	a0, a0, %lo(.L.str.64)
	call	chdir
	lui	a0, %hi(_ZZ4mainEN3$_08__invokeEPKcPK4statiP3FTW)
	addi	a1, a0, %lo(_ZZ4mainEN3$_08__invokeEPKcPK4statiP3FTW)
	addi	a0, sp, 44
	li	a2, 8
	li	a3, 9
	call	nftw64
	mv	a1, a0
	lui	a0, %hi(.L.str.65)
	addi	a0, a0, %lo(.L.str.65)
	call	printf
	addi	a0, sp, 44
	li	a1, 0
	call	access
	mv	a1, a0
	lui	a0, %hi(.L.str.66)
	addi	a0, a0, %lo(.L.str.66)
	call	printf
	lui	a0, %hi(.L.str.67)
	addi	s1, a0, %lo(.L.str.67)
	lui	a0, %hi(.L.str.68)
	addi	a1, a0, %lo(.L.str.68)
	lui	a0, %hi(.L.str.69)
	addi	a2, a0, %lo(.L.str.69)
	li	a3, 4
	li	a4, 100
	mv	a0, s1
	call	_ZL7convertPKcS0_S0_jj
	lui	a0, %hi(.L.str.70)
	addi	a0, a0, %lo(.L.str.70)
	lui	a1, %hi(.L.str.71)
	addi	s4, a1, %lo(.L.str.71)
	li	a3, 5
	li	a4, 100
	mv	a1, s1
	mv	a2, s4
	call	_ZL7convertPKcS0_S0_jj
	lui	a0, %hi(.L.str.72)
	addi	s0, a0, %lo(.L.str.72)
	lui	a0, %hi(.L.str.73)
	addi	a2, a0, %lo(.L.str.73)
	li	a3, 5
	li	a4, 100
	mv	a0, s0
	mv	a1, s1
	call	_ZL7convertPKcS0_S0_jj
	lui	a0, %hi(.L.str.74)
	addi	a2, a0, %lo(.L.str.74)
	li	a3, 8
	li	a4, 100
	mv	a0, s1
	mv	a1, s0
	call	_ZL7convertPKcS0_S0_jj
	lui	a0, %hi(.L.str.75)
	addi	a0, a0, %lo(.L.str.75)
	lui	a1, %hi(.L.str.76)
	addi	a2, a1, %lo(.L.str.76)
	li	a3, 3
	li	a4, 100
	mv	a1, s1
	call	_ZL7convertPKcS0_S0_jj
	lui	a0, %hi(.L.str.77)
	addi	a0, a0, %lo(.L.str.77)
	lui	a1, %hi(.L.str.78)
	addi	a2, a1, %lo(.L.str.78)
	li	a3, 6
	li	a4, 100
	mv	a1, s1
	call	_ZL7convertPKcS0_S0_jj
	lui	a0, %hi(.L.str.79)
	addi	a1, a0, %lo(.L.str.79)
	lui	a0, %hi(.L.str.80)
	addi	a2, a0, %lo(.L.str.80)
	li	a3, 3
	li	a4, 100
	mv	a0, s1
	call	_ZL7convertPKcS0_S0_jj
	lui	a0, %hi(.L.str.81)
	addi	a0, a0, %lo(.L.str.81)
	lui	a1, %hi(.L.str.82)
	addi	a2, a1, %lo(.L.str.82)
	li	a3, 6
	li	a4, 100
	mv	a1, s1
	call	_ZL7convertPKcS0_S0_jj
	lui	a0, %hi(.L.str.83)
	addi	s5, a0, %lo(.L.str.83)
	lui	a0, %hi(.L.str.84)
	addi	a2, a0, %lo(.L.str.84)
	li	a3, 15
	li	a4, 100
	mv	a0, s5
	mv	a1, s1
	call	_ZL7convertPKcS0_S0_jj
	lui	a0, %hi(.L.str.85)
	addi	a0, a0, %lo(.L.str.85)
	lui	a1, %hi(.L.str.86)
	addi	a2, a1, %lo(.L.str.86)
	li	a3, 5
	li	a4, 100
	mv	a1, s1
	call	_ZL7convertPKcS0_S0_jj
	lui	a0, %hi(.L.str.87)
	addi	s0, a0, %lo(.L.str.87)
	lui	a0, %hi(.L.str.88)
	addi	a2, a0, %lo(.L.str.88)
	li	a3, 3
	li	a4, 100
	mv	a0, s0
	mv	a1, s1
	call	_ZL7convertPKcS0_S0_jj
	lui	a0, %hi(.L.str.89)
	addi	a2, a0, %lo(.L.str.89)
	li	a3, 2
	li	a4, 100
	mv	a0, s0
	mv	a1, s1
	call	_ZL7convertPKcS0_S0_jj
	lui	a0, %hi(.L.str.90)
	addi	a2, a0, %lo(.L.str.90)
	li	a3, 6
	li	a4, 5
	mv	a0, s0
	mv	a1, s1
	call	_ZL7convertPKcS0_S0_jj
	lui	a0, %hi(.L.str.91)
	addi	a0, a0, %lo(.L.str.91)
	lui	a1, %hi(.L.str.92)
	addi	a1, a1, %lo(.L.str.92)
	lui	a2, %hi(.L.str.93)
	addi	a2, a2, %lo(.L.str.93)
	li	a3, 1
	li	a4, 100
	call	_ZL7convertPKcS0_S0_jj
	li	a4, 100
	mv	a0, s2
	mv	a1, s1
	mv	a2, s3
	li	a3, 0
	call	_ZL7convertPKcS0_S0_jj
	lui	a0, %hi(.L.str.94)
	addi	a1, a0, %lo(.L.str.94)
	li	a0, 6
	call	setlocale
	li	a3, 5
	li	a4, 100
	mv	a0, s5
	mv	a1, s1
	mv	a2, s4
	call	_ZL7convertPKcS0_S0_jj
	lui	a0, %hi(.L.str.114)
	addi	a0, a0, %lo(.L.str.114)
	li	a1, 32
	li	a2, 8
	call	openlog
	li	a0, 1
	li	a1, 2
	call	dup2
	lui	a0, %hi(.L.str.115)
	addi	a1, a0, %lo(.L.str.115)
	li	a0, 6
	li	a2, 5
	call	syslog
	li	a0, 31
	call	setlogmask
	mv	a1, a0
	lui	a0, %hi(.L.str.116)
	addi	a0, a0, %lo(.L.str.116)
	call	printf
	lui	a0, %hi(.L.str.117)
	addi	a1, a0, %lo(.L.str.117)
	li	a0, 6
	call	syslog
	call	__errno_location
	sw	s6, 0(a0)
	lui	a0, %hi(.L.str.118)
	addi	a1, a0, %lo(.L.str.118)
	li	a0, 3
	call	syslog
	addi	s1, sp, 80
	sw	s1, 72(sp)
	addi	a0, sp, 72
	li	a1, 1500
	li	a2, 120
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructEjc
	lw	a2, 72(sp)
	li	a0, 33
	sb	a0, 1499(a2)
.Ltmp0:
	lui	a0, %hi(.L.str.119)
	addi	a1, a0, %lo(.L.str.119)
	li	a0, 3
	call	syslog
.Ltmp1:
# %bb.1:
.Ltmp2:
	call	closelog
.Ltmp3:
# %bb.2:
	lw	a0, 72(sp)
	beq	a0, s1, .LBB1_4
# %bb.3:
	call	_ZdlPv
.LBB1_4:
	li	a0, 0
	lw	ra, 124(sp)                     # 4-byte Folded Reload
	lw	s0, 120(sp)                     # 4-byte Folded Reload
	lw	s1, 116(sp)                     # 4-byte Folded Reload
	lw	s2, 112(sp)                     # 4-byte Folded Reload
	lw	s3, 108(sp)                     # 4-byte Folded Reload
	lw	s4, 104(sp)                     # 4-byte Folded Reload
	lw	s5, 100(sp)                     # 4-byte Folded Reload
	lw	s6, 96(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 128
	ret
.LBB1_5:
.Ltmp4:
	lw	a1, 72(sp)
	mv	s0, a0
	beq	a1, s1, .LBB1_7
# %bb.6:
	mv	a0, a1
	call	_ZdlPv
.LBB1_7:
	mv	a0, s0
	call	_Unwind_Resume
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table1:
.Lexception0:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end0-.Lcst_begin0
.Lcst_begin0:
	.word	.Lfunc_begin0-.Lfunc_begin0     # >> Call Site 1 <<
	.word	.Ltmp0-.Lfunc_begin0            #   Call between .Lfunc_begin0 and .Ltmp0
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp0-.Lfunc_begin0            # >> Call Site 2 <<
	.word	.Ltmp3-.Ltmp0                   #   Call between .Ltmp0 and .Ltmp3
	.word	.Ltmp4-.Lfunc_begin0            #     jumps to .Ltmp4
	.byte	0                               #   On action: cleanup
	.word	.Ltmp3-.Lfunc_begin0            # >> Call Site 3 <<
	.word	.Lfunc_end1-.Ltmp3              #   Call between .Ltmp3 and .Lfunc_end1
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end0:
	.p2align	2, 0x0
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZL5globsPKci
	.type	_ZL5globsPKci,@function
_ZL5globsPKci:                          # @_ZL5globsPKci
# %bb.0:
	addi	sp, sp, -64
	sw	ra, 60(sp)                      # 4-byte Folded Spill
	sw	s0, 56(sp)                      # 4-byte Folded Spill
	sw	s1, 52(sp)                      # 4-byte Folded Spill
	sw	s2, 48(sp)                      # 4-byte Folded Spill
	sw	s3, 44(sp)                      # 4-byte Folded Spill
	mv	s0, a1
	mv	s1, a0
	addi	a0, sp, 8
	li	a2, 36
	li	a1, 0
	call	memset
	addi	a3, sp, 8
	mv	a0, s1
	mv	a1, s0
	li	a2, 0
	call	glob64
	mv	s2, a0
	lui	a0, %hi(.L.str.95)
	addi	a0, a0, %lo(.L.str.95)
	mv	a1, s1
	mv	a2, s2
	call	printf
	bnez	s2, .LBB2_4
# %bb.1:
	lw	a0, 8(sp)
	beqz	a0, .LBB2_4
# %bb.2:
	li	s0, 0
	li	s1, 0
	lui	a0, %hi(.L.str.96)
	addi	s3, a0, %lo(.L.str.96)
.LBB2_3:                                # =>This Inner Loop Header: Depth=1
	lw	a0, 12(sp)
	add	a0, a0, s0
	lw	a1, 0(a0)
	mv	a0, s3
	call	printf
	lw	a0, 8(sp)
	addi	s1, s1, 1
	addi	s0, s0, 4
	bltu	s1, a0, .LBB2_3
.LBB2_4:
	li	a0, 10
	call	putchar
	bnez	s2, .LBB2_6
# %bb.5:
	addi	a0, sp, 8
	call	globfree64
.LBB2_6:
	lw	ra, 60(sp)                      # 4-byte Folded Reload
	lw	s0, 56(sp)                      # 4-byte Folded Reload
	lw	s1, 52(sp)                      # 4-byte Folded Reload
	lw	s2, 48(sp)                      # 4-byte Folded Reload
	lw	s3, 44(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 64
	ret
.Lfunc_end2:
	.size	_ZL5globsPKci, .Lfunc_end2-_ZL5globsPKci
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL5wordsPKci
	.type	_ZL5wordsPKci,@function
_ZL5wordsPKci:                          # @_ZL5wordsPKci
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -32
	.cfi_def_cfa_offset 32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	sw	s2, 16(sp)                      # 4-byte Folded Spill
	sw	s3, 12(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	mv	a2, a1
	mv	s1, a0
	mv	a1, sp
	call	wordexp
	mv	s2, a0
	lui	a0, %hi(.L.str.95)
	addi	a0, a0, %lo(.L.str.95)
	mv	a1, s1
	mv	a2, s2
	call	printf
	bnez	s2, .LBB3_4
# %bb.1:
	lw	a0, 0(sp)
	beqz	a0, .LBB3_4
# %bb.2:
	li	s0, 0
	li	s1, 0
	lui	a0, %hi(.L.str.98)
	addi	s3, a0, %lo(.L.str.98)
.LBB3_3:                                # =>This Inner Loop Header: Depth=1
	lw	a0, 4(sp)
	add	a0, a0, s0
	lw	a1, 0(a0)
	mv	a0, s3
	call	printf
	lw	a0, 0(sp)
	addi	s1, s1, 1
	addi	s0, s0, 4
	bltu	s1, a0, .LBB3_3
.LBB3_4:
	li	a0, 10
	call	putchar
	bnez	s2, .LBB3_6
# %bb.5:
	mv	a0, sp
	call	wordfree
.LBB3_6:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.Lfunc_end3:
	.size	_ZL5wordsPKci, .Lfunc_end3-_ZL5wordsPKci
	.cfi_endproc
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL4showPKci
	.type	_ZL4showPKci,@function
_ZL4showPKci:                           # @_ZL4showPKci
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
	sw	s5, 4(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	.cfi_offset s5, -28
	mv	a2, a1
	mv	a1, a0
	lui	a0, %hi(.L.str.99)
	addi	a0, a0, %lo(.L.str.99)
	call	printf
	lui	s4, %hi(_ZL4seenB5cxx11)
	lw	s2, %lo(_ZL4seenB5cxx11)(s4)
	addi	s5, s4, %lo(_ZL4seenB5cxx11)
	lw	s3, 4(s5)
	beq	s2, s3, .LBB4_9
# %bb.1:
	sub	s0, s3, s2
	srai	a0, s0, 3
	lui	a1, 699051
	addi	a1, a1, -1365
	mul	a0, a0, a1
	beqz	a0, .LBB4_3
# %bb.2:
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
	lui	a2, 349525
	addi	a2, a2, 1365
	and	a1, a1, a2
	sub	a0, a0, a1
	lui	a1, 209715
	addi	a1, a1, 819
	and	a2, a0, a1
	srli	a0, a0, 2
	and	a0, a0, a1
	add	a0, a0, a2
	srli	a1, a0, 4
	add	a0, a0, a1
	lui	a1, 61681
	addi	a1, a1, -241
	and	a0, a0, a1
	lui	a1, 4112
	addi	a1, a1, 257
	mul	a0, a0, a1
	srli	a0, a0, 24
	j	.LBB4_4
.LBB4_3:
	li	a0, 32
.LBB4_4:
	slli	a0, a0, 1
	li	a2, 62
	sub	a2, a2, a0
	mv	a0, s2
	mv	a1, s3
	call	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_
	li	a0, 385
	blt	s0, a0, .LBB4_8
# %bb.5:
	addi	s1, s2, 384
	mv	a0, s2
	mv	a1, s1
	call	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_
	beq	s1, s3, .LBB4_9
# %bb.6:
	addi	s0, s2, 384
.LBB4_7:                                # =>This Inner Loop Header: Depth=1
	mv	a0, s0
	call	_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_
	addi	s1, s1, 24
	addi	s0, s0, 24
	bne	s1, s3, .LBB4_7
	j	.LBB4_9
.LBB4_8:
	mv	a0, s2
	mv	a1, s3
	call	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_
.LBB4_9:
	lw	s1, %lo(_ZL4seenB5cxx11)(s4)
	lw	s2, 4(s5)
	beq	s1, s2, .LBB4_18
# %bb.10:
	lui	a0, %hi(.L.str.100)
	addi	s0, a0, %lo(.L.str.100)
.LBB4_11:                               # =>This Inner Loop Header: Depth=1
	lw	a1, 0(s1)
	mv	a0, s0
	call	printf
	addi	s1, s1, 24
	bne	s1, s2, .LBB4_11
# %bb.12:
	lui	a0, %hi(_ZL4seenB5cxx11)
	lw	s2, %lo(_ZL4seenB5cxx11)(a0)
	addi	a0, a0, %lo(_ZL4seenB5cxx11)
	lw	s1, 4(a0)
	beq	s1, s2, .LBB4_18
# %bb.13:
	mv	s0, s2
	j	.LBB4_15
.LBB4_14:                               #   in Loop: Header=BB4_15 Depth=1
	addi	s0, s0, 16
	beq	s0, s1, .LBB4_17
.LBB4_15:                               # =>This Inner Loop Header: Depth=1
	lw	a0, 0(s0)
	addi	s0, s0, 8
	beq	a0, s0, .LBB4_14
# %bb.16:                               #   in Loop: Header=BB4_15 Depth=1
	call	_ZdlPv
	j	.LBB4_14
.LBB4_17:
	lui	a0, %hi(_ZL4seenB5cxx11+4)
	sw	s2, %lo(_ZL4seenB5cxx11+4)(a0)
.LBB4_18:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	lw	s5, 4(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.Lfunc_end4:
	.size	_ZL4showPKci, .Lfunc_end4-_ZL4showPKci
	.cfi_endproc
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL4tellPKcPK4statiP3FTW
	.type	_ZL4tellPKcPK4statiP3FTW,@function
_ZL4tellPKcPK4statiP3FTW:               # @_ZL4tellPKcPK4statiP3FTW
.Lfunc_begin1:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception1
# %bb.0:
	addi	sp, sp, -560
	.cfi_def_cfa_offset 560
	sw	ra, 556(sp)                     # 4-byte Folded Spill
	sw	s0, 552(sp)                     # 4-byte Folded Spill
	sw	s1, 548(sp)                     # 4-byte Folded Spill
	sw	s2, 544(sp)                     # 4-byte Folded Spill
	sw	s3, 540(sp)                     # 4-byte Folded Spill
	sw	s4, 536(sp)                     # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	mv	s0, a3
	mv	s2, a2
	mv	s1, a1
	mv	s3, a0
	addi	a0, sp, 32
	li	a1, 200
	addi	s4, sp, 32
	call	getcwd
	lw	a0, 16(s1)
	lw	a5, 0(s0)
	lw	a6, 4(s0)
	lui	a1, 15
	and	a0, a0, a1
	lui	a1, %hi(_ZL3topB5cxx11+4)
	lw	a1, %lo(_ZL3topB5cxx11+4)(a1)
	lui	a2, 4
	xor	a0, a0, a2
	seqz	a7, a0
	add	s4, s4, a1
	lui	a0, %hi(.L.str.101)
	addi	a2, a0, %lo(.L.str.101)
	addi	a0, sp, 232
	li	a1, 300
	sw	s4, 0(sp)
	mv	a3, s3
	mv	a4, s2
	call	snprintf
	addi	s2, sp, 16
	sw	s2, 8(sp)
	addi	a0, sp, 232
	call	strlen
	mv	s1, a0
	li	a1, 16
	sw	a0, 532(sp)
	mv	a0, s2
	bltu	s1, a1, .LBB5_2
# %bb.1:
	addi	a0, sp, 8
	addi	a1, sp, 532
	li	a2, 0
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERjj
	lw	a1, 532(sp)
	sw	a0, 8(sp)
	sw	a1, 16(sp)
.LBB5_2:
	beqz	s1, .LBB5_6
# %bb.3:
	li	a1, 1
	bne	s1, a1, .LBB5_5
# %bb.4:
	lbu	a1, 232(sp)
	sb	a1, 0(a0)
	j	.LBB5_6
.LBB5_5:
	addi	a1, sp, 232
	mv	a2, s1
	call	memcpy
.LBB5_6:
	lw	a0, 532(sp)
	lw	a1, 8(sp)
	sw	a0, 12(sp)
	add	a0, a0, a1
	sb	zero, 0(a0)
	lui	a0, %hi(_ZL4seenB5cxx11)
	addi	a0, a0, %lo(_ZL4seenB5cxx11)
	lw	s1, 4(a0)
	lw	a1, 8(a0)
	beq	s1, a1, .LBB5_9
# %bb.7:
	addi	a0, s1, 8
	sw	a0, 0(s1)
	lw	a1, 8(sp)
	beq	a1, s2, .LBB5_12
# %bb.8:
	sw	a1, 0(s1)
	lw	a0, 16(sp)
	lw	s0, 12(sp)
	sw	a0, 8(s1)
	j	.LBB5_13
.LBB5_9:
.Ltmp5:
	addi	a2, sp, 8
	mv	a1, s1
	call	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_
.Ltmp6:
# %bb.10:
	lw	a0, 8(sp)
	beq	a0, s2, .LBB5_14
# %bb.11:
	call	_ZdlPv
	j	.LBB5_14
.LBB5_12:
	lw	s0, 12(sp)
	addi	a2, s0, 1
	mv	a1, s2
	call	memcpy
.LBB5_13:
	sw	s0, 4(s1)
	sw	zero, 12(sp)
	addi	s1, s1, 24
	lui	a0, %hi(_ZL4seenB5cxx11+4)
	sw	s1, %lo(_ZL4seenB5cxx11+4)(a0)
.LBB5_14:
	li	a0, 0
	lw	ra, 556(sp)                     # 4-byte Folded Reload
	lw	s0, 552(sp)                     # 4-byte Folded Reload
	lw	s1, 548(sp)                     # 4-byte Folded Reload
	lw	s2, 544(sp)                     # 4-byte Folded Reload
	lw	s3, 540(sp)                     # 4-byte Folded Reload
	lw	s4, 536(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 560
	ret
.LBB5_15:
.Ltmp7:
	lw	a1, 8(sp)
	mv	s1, a0
	beq	a1, s2, .LBB5_17
# %bb.16:
	mv	a0, a1
	call	_ZdlPv
.LBB5_17:
	mv	a0, s1
	call	_Unwind_Resume
.Lfunc_end5:
	.size	_ZL4tellPKcPK4statiP3FTW, .Lfunc_end5-_ZL4tellPKcPK4statiP3FTW
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table5:
.Lexception1:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end1-.Lcst_begin1
.Lcst_begin1:
	.word	.Lfunc_begin1-.Lfunc_begin1     # >> Call Site 1 <<
	.word	.Ltmp5-.Lfunc_begin1            #   Call between .Lfunc_begin1 and .Ltmp5
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp5-.Lfunc_begin1            # >> Call Site 2 <<
	.word	.Ltmp6-.Ltmp5                   #   Call between .Ltmp5 and .Ltmp6
	.word	.Ltmp7-.Lfunc_begin1            #     jumps to .Ltmp7
	.byte	0                               #   On action: cleanup
	.word	.Ltmp6-.Lfunc_begin1            # >> Call Site 3 <<
	.word	.Lfunc_end5-.Ltmp6              #   Call between .Ltmp6 and .Lfunc_end5
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end1:
	.p2align	2, 0x0
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZL4skipPKcPK4statiP3FTW
	.type	_ZL4skipPKcPK4statiP3FTW,@function
_ZL4skipPKcPK4statiP3FTW:               # @_ZL4skipPKcPK4statiP3FTW
.Lfunc_begin2:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception2
# %bb.0:
	addi	sp, sp, -64
	.cfi_def_cfa_offset 64
	sw	ra, 60(sp)                      # 4-byte Folded Spill
	sw	s0, 56(sp)                      # 4-byte Folded Spill
	sw	s1, 52(sp)                      # 4-byte Folded Spill
	sw	s2, 48(sp)                      # 4-byte Folded Spill
	sw	s3, 44(sp)                      # 4-byte Folded Spill
	sw	s4, 40(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	addi	s3, sp, 20
	sw	s3, 12(sp)
	beqz	a0, .LBB6_16
# %bb.1:
	mv	s2, a3
	mv	s4, a0
	call	strlen
	mv	s1, a0
	li	a1, 16
	sw	a0, 36(sp)
	mv	a0, s3
	bltu	s1, a1, .LBB6_3
# %bb.2:
	addi	a0, sp, 12
	addi	a1, sp, 36
	li	a2, 0
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERjj
	lw	a1, 36(sp)
	sw	a0, 12(sp)
	sw	a1, 20(sp)
.LBB6_3:
	beqz	s1, .LBB6_7
# %bb.4:
	li	a1, 1
	bne	s1, a1, .LBB6_6
# %bb.5:
	lbu	a1, 0(s4)
	sb	a1, 0(a0)
	j	.LBB6_7
.LBB6_6:
	mv	a1, s4
	mv	a2, s1
	call	memcpy
.LBB6_7:
	lw	a0, 36(sp)
	lw	a1, 12(sp)
	sw	a0, 16(sp)
	add	a0, a0, a1
	sb	zero, 0(a0)
	lui	a0, %hi(_ZL4seenB5cxx11)
	addi	a0, a0, %lo(_ZL4seenB5cxx11)
	lw	s1, 4(a0)
	lw	a1, 8(a0)
	beq	s1, a1, .LBB6_10
# %bb.8:
	addi	a0, s1, 8
	sw	a0, 0(s1)
	lw	a1, 12(sp)
	beq	a1, s3, .LBB6_13
# %bb.9:
	sw	a1, 0(s1)
	lw	a0, 20(sp)
	lw	s0, 16(sp)
	sw	a0, 8(s1)
	j	.LBB6_14
.LBB6_10:
.Ltmp8:
	addi	a2, sp, 12
	mv	a1, s1
	call	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_
.Ltmp9:
# %bb.11:
	lw	a0, 12(sp)
	beq	a0, s3, .LBB6_15
# %bb.12:
	call	_ZdlPv
	j	.LBB6_15
.LBB6_13:
	lw	s0, 16(sp)
	addi	a2, s0, 1
	mv	a1, s3
	call	memcpy
.LBB6_14:
	sw	s0, 4(s1)
	sw	zero, 16(sp)
	addi	s1, s1, 24
	lui	a0, %hi(_ZL4seenB5cxx11+4)
	sw	s1, %lo(_ZL4seenB5cxx11+4)(a0)
.LBB6_15:
	lw	a0, 0(s2)
	add	a0, a0, s4
	lui	a1, %hi(.L.str.104)
	addi	a1, a1, %lo(.L.str.104)
	call	strcmp
	seqz	a0, a0
	slli	a0, a0, 1
	lw	ra, 60(sp)                      # 4-byte Folded Reload
	lw	s0, 56(sp)                      # 4-byte Folded Reload
	lw	s1, 52(sp)                      # 4-byte Folded Reload
	lw	s2, 48(sp)                      # 4-byte Folded Reload
	lw	s3, 44(sp)                      # 4-byte Folded Reload
	lw	s4, 40(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 64
	ret
.LBB6_16:
	lui	a0, %hi(.L.str.103)
	addi	a0, a0, %lo(.L.str.103)
	call	_ZSt19__throw_logic_errorPKc
.LBB6_17:
.Ltmp10:
	lw	a1, 12(sp)
	mv	s0, a0
	beq	a1, s3, .LBB6_19
# %bb.18:
	mv	a0, a1
	call	_ZdlPv
.LBB6_19:
	mv	a0, s0
	call	_Unwind_Resume
.Lfunc_end6:
	.size	_ZL4skipPKcPK4statiP3FTW, .Lfunc_end6-_ZL4skipPKcPK4statiP3FTW
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table6:
.Lexception2:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end2-.Lcst_begin2
.Lcst_begin2:
	.word	.Lfunc_begin2-.Lfunc_begin2     # >> Call Site 1 <<
	.word	.Ltmp8-.Lfunc_begin2            #   Call between .Lfunc_begin2 and .Ltmp8
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp8-.Lfunc_begin2            # >> Call Site 2 <<
	.word	.Ltmp9-.Ltmp8                   #   Call between .Ltmp8 and .Ltmp9
	.word	.Ltmp10-.Lfunc_begin2           #     jumps to .Ltmp10
	.byte	0                               #   On action: cleanup
	.word	.Ltmp9-.Lfunc_begin2            # >> Call Site 3 <<
	.word	.Lfunc_end6-.Ltmp9              #   Call between .Ltmp9 and .Lfunc_end6
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end2:
	.p2align	2, 0x0
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZL5olderPKcPK4stati
	.type	_ZL5olderPKcPK4stati,@function
_ZL5olderPKcPK4stati:                   # @_ZL5olderPKcPK4stati
.Lfunc_begin3:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception3
# %bb.0:
	addi	sp, sp, -224
	.cfi_def_cfa_offset 224
	sw	ra, 220(sp)                     # 4-byte Folded Spill
	sw	s0, 216(sp)                     # 4-byte Folded Spill
	sw	s1, 212(sp)                     # 4-byte Folded Spill
	sw	s2, 208(sp)                     # 4-byte Folded Spill
	sw	s3, 204(sp)                     # 4-byte Folded Spill
	sw	s4, 200(sp)                     # 4-byte Folded Spill
	sw	s5, 196(sp)                     # 4-byte Folded Spill
	sw	s6, 192(sp)                     # 4-byte Folded Spill
	sw	s7, 188(sp)                     # 4-byte Folded Spill
	sw	s8, 184(sp)                     # 4-byte Folded Spill
	sw	s9, 180(sp)                     # 4-byte Folded Spill
	sw	s10, 176(sp)                    # 4-byte Folded Spill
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
	.cfi_offset s10, -48
	addi	s7, sp, 64
	sw	s7, 56(sp)
	beqz	a0, .LBB7_99
# %bb.1:
	mv	s6, a2
	mv	s4, a1
	mv	s0, a0
	call	strlen
	mv	s1, a0
	li	a1, 16
	sw	a0, 32(sp)
	mv	a0, s7
	bltu	s1, a1, .LBB7_3
# %bb.2:
	addi	a0, sp, 56
	addi	a1, sp, 32
	li	a2, 0
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_createERjj
	lw	a1, 32(sp)
	sw	a0, 56(sp)
	sw	a1, 64(sp)
.LBB7_3:
	beqz	s1, .LBB7_7
# %bb.4:
	li	a1, 1
	bne	s1, a1, .LBB7_6
# %bb.5:
	lbu	a1, 0(s0)
	sb	a1, 0(a0)
	j	.LBB7_7
.LBB7_6:
	mv	a1, s0
	mv	a2, s1
	call	memcpy
.LBB7_7:
	lw	a0, 32(sp)
	lw	a1, 56(sp)
	sw	a0, 60(sp)
	add	a0, a0, a1
	sb	zero, 0(a0)
	lw	a0, 60(sp)
	lui	a1, 262144
	addi	a1, a1, -1
	beq	a0, a1, .LBB7_100
# %bb.8:
.Ltmp11:
	lui	a0, %hi(.L.str.105)
	addi	a1, a0, %lo(.L.str.105)
	addi	a0, sp, 56
	li	a2, 1
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcj
.Ltmp12:
# %bb.9:
	addi	s2, sp, 88
	sw	s2, 80(sp)
	lw	a1, 0(a0)
	addi	s0, a0, 8
	beq	a1, s0, .LBB7_11
# %bb.10:
	lw	a2, 8(a0)
	sw	a2, 88(sp)
	lw	s1, 4(a0)
	sw	a1, 80(sp)
	j	.LBB7_12
.LBB7_11:
	lw	s1, 4(a0)
	addi	a2, s1, 1
	mv	s3, a0
	mv	a0, s2
	call	memcpy
	mv	a0, s3
.LBB7_12:
	sw	s1, 84(sp)
	sw	s0, 0(a0)
	sw	zero, 4(a0)
	sb	zero, 8(a0)
	srai	a0, s6, 31
	xor	s1, s6, a0
	sub	s1, s1, a0
	li	a0, 10
	li	s0, 1
	bltu	s1, a0, .LBB7_21
# %bb.13:
	li	s0, 4
	li	a0, 99
	li	a1, 999
	li	a6, 625
	lui	a2, 858993
	addi	a3, a2, 1881
	lui	a2, 24
	addi	a4, a2, 1695
	mv	a2, s1
.LBB7_14:                               # =>This Inner Loop Header: Depth=1
	bgeu	a0, a2, .LBB7_19
# %bb.15:                               #   in Loop: Header=BB7_14 Depth=1
	mv	a5, a2
	bgeu	a1, a2, .LBB7_20
# %bb.16:                               #   in Loop: Header=BB7_14 Depth=1
	srli	a2, a5, 4
	bltu	a2, a6, .LBB7_21
# %bb.17:                               #   in Loop: Header=BB7_14 Depth=1
	mulhu	a2, a5, a3
	srli	a2, a2, 13
	addi	s0, s0, 4
	bltu	a4, a5, .LBB7_14
# %bb.18:
	addi	s0, s0, -3
	j	.LBB7_21
.LBB7_19:
	addi	s0, s0, -2
	j	.LBB7_21
.LBB7_20:
	addi	s0, s0, -1
.LBB7_21:
	srli	s3, s6, 31
	add	s0, s0, s3
	addi	s8, sp, 40
	sw	s8, 32(sp)
.Ltmp13:
	addi	a0, sp, 32
	li	a2, 45
	mv	a1, s0
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructEjc
.Ltmp14:
# %bb.22:
	lw	a6, 32(sp)
	li	a7, 100
	bltu	s1, a7, .LBB7_25
# %bb.23:
	add	a2, s0, a6
	addi	a2, a2, -1
	lui	a3, 335544
	addi	a4, a3, 1311
	lui	a3, %hi(.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits)
	addi	a5, a3, %lo(.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits)
	li	s0, 624
.LBB7_24:                               # =>This Inner Loop Header: Depth=1
	mulhu	a3, s1, a4
	srli	a3, a3, 5
	mul	a0, a3, a7
	sub	a0, s1, a0
	slli	a0, a0, 1
	add	a0, a0, a5
	lbu	a1, 1(a0)
	sb	a1, 0(a2)
	lbu	a0, 0(a0)
	sb	a0, -1(a2)
	srli	a0, s1, 4
	addi	a2, a2, -2
	mv	s1, a3
	bltu	s0, a0, .LBB7_24
	j	.LBB7_26
.LBB7_25:
	mv	a3, s1
.LBB7_26:
	li	a1, 10
	add	a0, a6, s3
	bltu	a3, a1, .LBB7_28
# %bb.27:
	slli	a3, a3, 1
	lui	a1, %hi(.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits)
	addi	a1, a1, %lo(.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits)
	add	a1, a1, a3
	lbu	a2, 1(a1)
	sb	a2, 1(a0)
	lbu	a1, 0(a1)
	j	.LBB7_29
.LBB7_28:
	ori	a1, a3, 48
.LBB7_29:
	sb	a1, 0(a0)
	lw	a4, 84(sp)
	lw	a2, 36(sp)
	lw	a3, 80(sp)
	add	a0, a2, a4
	lui	s9, 262144
	bne	a3, s2, .LBB7_31
# %bb.30:
	li	a1, 15
	j	.LBB7_32
.LBB7_31:
	lw	a1, 88(sp)
.LBB7_32:
	addi	s9, s9, -1
	addi	s3, sp, 112
	bgeu	a1, a0, .LBB7_37
# %bb.33:
	lw	a1, 32(sp)
	bne	a1, s8, .LBB7_36
# %bb.34:
	li	a1, 15
	bltu	a1, a0, .LBB7_37
.LBB7_35:
.Ltmp16:
	addi	a0, sp, 32
	li	a1, 0
	li	a2, 0
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj
.Ltmp17:
	j	.LBB7_39
.LBB7_36:
	lw	a1, 40(sp)
	bgeu	a1, a0, .LBB7_35
.LBB7_37:
	sub	a0, s9, a4
	bltu	a0, a2, .LBB7_104
# %bb.38:
	lw	a1, 32(sp)
.Ltmp18:
	addi	a0, sp, 80
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcj
.Ltmp19:
.LBB7_39:
	sw	s3, 104(sp)
	lw	a1, 0(a0)
	addi	s0, a0, 8
	beq	a1, s0, .LBB7_41
# %bb.40:
	lw	a2, 0(s0)
	sw	a1, 104(sp)
	sw	a2, 112(sp)
	j	.LBB7_42
.LBB7_41:
	lw	a2, 4(a0)
	addi	a2, a2, 1
	mv	s1, a0
	mv	a0, s3
	call	memcpy
	mv	a0, s1
.LBB7_42:
	lw	a2, 4(a0)
	addi	a1, a0, 4
	sw	a2, 108(sp)
	sw	s0, 0(a0)
	sw	zero, 0(a1)
	lw	a0, 108(sp)
	lui	a1, 262144
	addi	a1, a1, -1
	sb	zero, 0(s0)
	beq	a0, a1, .LBB7_102
# %bb.43:
.Ltmp20:
	lui	a0, %hi(.L.str.105)
	addi	a1, a0, %lo(.L.str.105)
	addi	a0, sp, 104
	li	a2, 1
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcj
.Ltmp21:
# %bb.44:
	addi	s5, sp, 136
	sw	s5, 128(sp)
	lw	a1, 0(a0)
	addi	s0, a0, 8
	beq	a1, s0, .LBB7_46
# %bb.45:
	lw	a2, 8(a0)
	sw	a2, 136(sp)
	lw	s1, 4(a0)
	sw	a1, 128(sp)
	j	.LBB7_47
.LBB7_46:
	lw	s1, 4(a0)
	addi	a2, s1, 1
	mv	s10, a0
	mv	a0, s5
	call	memcpy
	mv	a0, s10
.LBB7_47:
	li	a1, 0
	sw	s1, 132(sp)
	sw	s0, 0(a0)
	sw	zero, 4(a0)
	sb	zero, 8(a0)
	bnez	s6, .LBB7_49
# %bb.48:
	lw	a1, 40(s4)
.LBB7_49:
	srai	a0, a1, 31
	xor	s1, a1, a0
	sub	s1, s1, a0
	li	a0, 10
	li	s0, 1
	bltu	s1, a0, .LBB7_58
# %bb.50:
	li	s0, 4
	li	a0, 99
	li	a7, 999
	li	a6, 625
	lui	a2, 858993
	addi	a4, a2, 1881
	lui	a2, 24
	addi	a5, a2, 1695
	mv	a2, s1
.LBB7_51:                               # =>This Inner Loop Header: Depth=1
	bgeu	a0, a2, .LBB7_56
# %bb.52:                               #   in Loop: Header=BB7_51 Depth=1
	mv	a3, a2
	bgeu	a7, a2, .LBB7_57
# %bb.53:                               #   in Loop: Header=BB7_51 Depth=1
	srli	a2, a3, 4
	bltu	a2, a6, .LBB7_58
# %bb.54:                               #   in Loop: Header=BB7_51 Depth=1
	mulhu	a2, a3, a4
	srli	a2, a2, 13
	addi	s0, s0, 4
	bltu	a5, a3, .LBB7_51
# %bb.55:
	addi	s0, s0, -3
	j	.LBB7_58
.LBB7_56:
	addi	s0, s0, -2
	j	.LBB7_58
.LBB7_57:
	addi	s0, s0, -1
.LBB7_58:
	srli	s4, a1, 31
	add	s0, s0, s4
	addi	s6, sp, 16
	sw	s6, 8(sp)
.Ltmp22:
	addi	a0, sp, 8
	li	a2, 45
	mv	a1, s0
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE12_M_constructEjc
.Ltmp23:
# %bb.59:
	lw	a6, 8(sp)
	li	a7, 100
	bltu	s1, a7, .LBB7_62
# %bb.60:
	add	a2, s0, a6
	addi	a2, a2, -1
	lui	a3, 335544
	addi	a4, a3, 1311
	lui	a3, %hi(.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits)
	addi	a5, a3, %lo(.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits)
	li	s0, 624
.LBB7_61:                               # =>This Inner Loop Header: Depth=1
	mulhu	a3, s1, a4
	srli	a3, a3, 5
	mul	a0, a3, a7
	sub	a0, s1, a0
	slli	a0, a0, 1
	add	a0, a0, a5
	lbu	a1, 1(a0)
	sb	a1, 0(a2)
	lbu	a0, 0(a0)
	sb	a0, -1(a2)
	srli	a0, s1, 4
	addi	a2, a2, -2
	mv	s1, a3
	bltu	s0, a0, .LBB7_61
	j	.LBB7_63
.LBB7_62:
	mv	a3, s1
.LBB7_63:
	li	a1, 10
	add	a0, a6, s4
	bltu	a3, a1, .LBB7_65
# %bb.64:
	slli	a3, a3, 1
	lui	a1, %hi(.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits)
	addi	a1, a1, %lo(.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits)
	add	a1, a1, a3
	lbu	a2, 1(a1)
	sb	a2, 1(a0)
	lbu	a1, 0(a1)
	j	.LBB7_66
.LBB7_65:
	ori	a1, a3, 48
.LBB7_66:
	sb	a1, 0(a0)
	lw	a4, 132(sp)
	lw	a2, 12(sp)
	lw	a3, 128(sp)
	add	a0, a2, a4
	bne	a3, s5, .LBB7_68
# %bb.67:
	li	a1, 15
	addi	s10, sp, 160
	bltu	a1, a0, .LBB7_69
	j	.LBB7_73
.LBB7_68:
	lw	a1, 136(sp)
	addi	s10, sp, 160
	bgeu	a1, a0, .LBB7_73
.LBB7_69:
	lw	a1, 8(sp)
	bne	a1, s6, .LBB7_72
# %bb.70:
	li	a1, 15
	bltu	a1, a0, .LBB7_73
.LBB7_71:
.Ltmp25:
	addi	a0, sp, 8
	li	a1, 0
	li	a2, 0
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE10_M_replaceEjjPKcj
.Ltmp26:
	j	.LBB7_75
.LBB7_72:
	lw	a1, 16(sp)
	bgeu	a1, a0, .LBB7_71
.LBB7_73:
	sub	a0, s9, a4
	bltu	a0, a2, .LBB7_106
# %bb.74:
	lw	a1, 8(sp)
.Ltmp27:
	addi	a0, sp, 128
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE9_M_appendEPKcj
.Ltmp28:
.LBB7_75:
	sw	s10, 152(sp)
	lw	a1, 0(a0)
	addi	s1, a0, 8
	beq	a1, s1, .LBB7_77
# %bb.76:
	lw	a2, 0(s1)
	sw	a1, 152(sp)
	sw	a2, 160(sp)
	j	.LBB7_78
.LBB7_77:
	lw	a2, 4(a0)
	addi	a2, a2, 1
	mv	s0, a0
	mv	a0, s10
	call	memcpy
	mv	a0, s0
.LBB7_78:
	lw	a2, 4(a0)
	addi	a1, a0, 4
	sw	a2, 156(sp)
	sw	s1, 0(a0)
	lui	a0, %hi(_ZL4seenB5cxx11)
	addi	a0, a0, %lo(_ZL4seenB5cxx11)
	lw	s0, 4(a0)
	lw	a2, 8(a0)
	sw	zero, 0(a1)
	sb	zero, 0(s1)
	beq	s0, a2, .LBB7_81
# %bb.79:
	addi	a0, s0, 8
	sw	a0, 0(s0)
	lw	a1, 152(sp)
	beq	a1, s10, .LBB7_84
# %bb.80:
	sw	a1, 0(s0)
	lw	a0, 160(sp)
	lw	s1, 156(sp)
	sw	a0, 8(s0)
	j	.LBB7_85
.LBB7_81:
.Ltmp29:
	addi	a2, sp, 152
	mv	a1, s0
	call	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_
.Ltmp30:
# %bb.82:
	lw	a0, 152(sp)
	beq	a0, s10, .LBB7_86
# %bb.83:
	call	_ZdlPv
	j	.LBB7_86
.LBB7_84:
	lw	s1, 156(sp)
	addi	a2, s1, 1
	mv	a1, s10
	call	memcpy
.LBB7_85:
	sw	s1, 4(s0)
	sw	s10, 152(sp)
	sw	zero, 156(sp)
	sb	zero, 160(sp)
	addi	s0, s0, 24
	lui	a0, %hi(_ZL4seenB5cxx11+4)
	sw	s0, %lo(_ZL4seenB5cxx11+4)(a0)
.LBB7_86:
	lw	a0, 8(sp)
	beq	a0, s6, .LBB7_88
# %bb.87:
	call	_ZdlPv
.LBB7_88:
	lw	a0, 128(sp)
	beq	a0, s5, .LBB7_90
# %bb.89:
	call	_ZdlPv
.LBB7_90:
	lw	a0, 104(sp)
	beq	a0, s3, .LBB7_92
# %bb.91:
	call	_ZdlPv
.LBB7_92:
	lw	a0, 32(sp)
	beq	a0, s8, .LBB7_94
# %bb.93:
	call	_ZdlPv
.LBB7_94:
	lw	a0, 80(sp)
	beq	a0, s2, .LBB7_96
# %bb.95:
	call	_ZdlPv
.LBB7_96:
	lw	a0, 56(sp)
	beq	a0, s7, .LBB7_98
# %bb.97:
	call	_ZdlPv
.LBB7_98:
	li	a0, 0
	lw	ra, 220(sp)                     # 4-byte Folded Reload
	lw	s0, 216(sp)                     # 4-byte Folded Reload
	lw	s1, 212(sp)                     # 4-byte Folded Reload
	lw	s2, 208(sp)                     # 4-byte Folded Reload
	lw	s3, 204(sp)                     # 4-byte Folded Reload
	lw	s4, 200(sp)                     # 4-byte Folded Reload
	lw	s5, 196(sp)                     # 4-byte Folded Reload
	lw	s6, 192(sp)                     # 4-byte Folded Reload
	lw	s7, 188(sp)                     # 4-byte Folded Reload
	lw	s8, 184(sp)                     # 4-byte Folded Reload
	lw	s9, 180(sp)                     # 4-byte Folded Reload
	lw	s10, 176(sp)                    # 4-byte Folded Reload
	addi	sp, sp, 224
	ret
.LBB7_99:
	lui	a0, %hi(.L.str.103)
	addi	a0, a0, %lo(.L.str.103)
	call	_ZSt19__throw_logic_errorPKc
.LBB7_100:
.Ltmp41:
	lui	a0, %hi(.L.str.108)
	addi	a0, a0, %lo(.L.str.108)
	call	_ZSt20__throw_length_errorPKc
.Ltmp42:
# %bb.101:
.LBB7_102:
.Ltmp35:
	lui	a0, %hi(.L.str.108)
	addi	a0, a0, %lo(.L.str.108)
	call	_ZSt20__throw_length_errorPKc
.Ltmp36:
# %bb.103:
.LBB7_104:
.Ltmp38:
	lui	a0, %hi(.L.str.108)
	addi	a0, a0, %lo(.L.str.108)
	call	_ZSt20__throw_length_errorPKc
.Ltmp39:
# %bb.105:
.LBB7_106:
.Ltmp32:
	lui	a0, %hi(.L.str.108)
	addi	a0, a0, %lo(.L.str.108)
	call	_ZSt20__throw_length_errorPKc
.Ltmp33:
# %bb.107:
.LBB7_108:
.Ltmp31:
	lw	a1, 152(sp)
	mv	s4, a0
	bne	a1, s10, .LBB7_116
# %bb.109:
	lw	a0, 8(sp)
	bne	a0, s6, .LBB7_120
.LBB7_110:
	lw	a0, 128(sp)
	bne	a0, s5, .LBB7_121
.LBB7_111:
	lw	a0, 104(sp)
	bne	a0, s3, .LBB7_124
.LBB7_112:
	lw	a0, 32(sp)
	bne	a0, s8, .LBB7_125
.LBB7_113:
	lw	a0, 80(sp)
	bne	a0, s2, .LBB7_126
.LBB7_114:
	lw	a0, 56(sp)
	bne	a0, s7, .LBB7_128
.LBB7_115:
	mv	a0, s4
	call	_Unwind_Resume
.LBB7_116:
	mv	a0, a1
	call	_ZdlPv
	lw	a0, 8(sp)
	beq	a0, s6, .LBB7_110
	j	.LBB7_120
.LBB7_117:
.Ltmp24:
	call	__clang_call_terminate
.LBB7_118:
.Ltmp15:
	call	__clang_call_terminate
.LBB7_119:
.Ltmp34:
	mv	s4, a0
	lw	a0, 8(sp)
	beq	a0, s6, .LBB7_110
.LBB7_120:
	call	_ZdlPv
	lw	a0, 128(sp)
	beq	a0, s5, .LBB7_111
.LBB7_121:
	call	_ZdlPv
	lw	a0, 104(sp)
	beq	a0, s3, .LBB7_112
	j	.LBB7_124
.LBB7_122:
.Ltmp40:
	mv	s4, a0
	lw	a0, 32(sp)
	beq	a0, s8, .LBB7_113
	j	.LBB7_125
.LBB7_123:
.Ltmp37:
	mv	s4, a0
	lw	a0, 104(sp)
	beq	a0, s3, .LBB7_112
.LBB7_124:
	call	_ZdlPv
	lw	a0, 32(sp)
	beq	a0, s8, .LBB7_113
.LBB7_125:
	call	_ZdlPv
	lw	a0, 80(sp)
	beq	a0, s2, .LBB7_114
.LBB7_126:
	call	_ZdlPv
	lw	a0, 56(sp)
	beq	a0, s7, .LBB7_115
	j	.LBB7_128
.LBB7_127:
.Ltmp43:
	mv	s4, a0
	lw	a0, 56(sp)
	beq	a0, s7, .LBB7_115
.LBB7_128:
	call	_ZdlPv
	mv	a0, s4
	call	_Unwind_Resume
.Lfunc_end7:
	.size	_ZL5olderPKcPK4stati, .Lfunc_end7-_ZL5olderPKcPK4stati
	.cfi_endproc
	.section	.gcc_except_table,"a",@progbits
	.p2align	2, 0x0
GCC_except_table7:
.Lexception3:
	.byte	255                             # @LPStart Encoding = omit
	.byte	155                             # @TType Encoding = indirect pcrel sdata4
	.uleb128 .Lttbase0-.Lttbaseref0
.Lttbaseref0:
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end3-.Lcst_begin3
.Lcst_begin3:
	.word	.Lfunc_begin3-.Lfunc_begin3     # >> Call Site 1 <<
	.word	.Ltmp11-.Lfunc_begin3           #   Call between .Lfunc_begin3 and .Ltmp11
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp11-.Lfunc_begin3           # >> Call Site 2 <<
	.word	.Ltmp12-.Ltmp11                 #   Call between .Ltmp11 and .Ltmp12
	.word	.Ltmp43-.Lfunc_begin3           #     jumps to .Ltmp43
	.byte	0                               #   On action: cleanup
	.word	.Ltmp12-.Lfunc_begin3           # >> Call Site 3 <<
	.word	.Ltmp13-.Ltmp12                 #   Call between .Ltmp12 and .Ltmp13
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp13-.Lfunc_begin3           # >> Call Site 4 <<
	.word	.Ltmp14-.Ltmp13                 #   Call between .Ltmp13 and .Ltmp14
	.word	.Ltmp15-.Lfunc_begin3           #     jumps to .Ltmp15
	.byte	1                               #   On action: 1
	.word	.Ltmp16-.Lfunc_begin3           # >> Call Site 5 <<
	.word	.Ltmp19-.Ltmp16                 #   Call between .Ltmp16 and .Ltmp19
	.word	.Ltmp40-.Lfunc_begin3           #     jumps to .Ltmp40
	.byte	0                               #   On action: cleanup
	.word	.Ltmp19-.Lfunc_begin3           # >> Call Site 6 <<
	.word	.Ltmp20-.Ltmp19                 #   Call between .Ltmp19 and .Ltmp20
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp20-.Lfunc_begin3           # >> Call Site 7 <<
	.word	.Ltmp21-.Ltmp20                 #   Call between .Ltmp20 and .Ltmp21
	.word	.Ltmp37-.Lfunc_begin3           #     jumps to .Ltmp37
	.byte	0                               #   On action: cleanup
	.word	.Ltmp21-.Lfunc_begin3           # >> Call Site 8 <<
	.word	.Ltmp22-.Ltmp21                 #   Call between .Ltmp21 and .Ltmp22
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp22-.Lfunc_begin3           # >> Call Site 9 <<
	.word	.Ltmp23-.Ltmp22                 #   Call between .Ltmp22 and .Ltmp23
	.word	.Ltmp24-.Lfunc_begin3           #     jumps to .Ltmp24
	.byte	1                               #   On action: 1
	.word	.Ltmp25-.Lfunc_begin3           # >> Call Site 10 <<
	.word	.Ltmp28-.Ltmp25                 #   Call between .Ltmp25 and .Ltmp28
	.word	.Ltmp34-.Lfunc_begin3           #     jumps to .Ltmp34
	.byte	0                               #   On action: cleanup
	.word	.Ltmp28-.Lfunc_begin3           # >> Call Site 11 <<
	.word	.Ltmp29-.Ltmp28                 #   Call between .Ltmp28 and .Ltmp29
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp29-.Lfunc_begin3           # >> Call Site 12 <<
	.word	.Ltmp30-.Ltmp29                 #   Call between .Ltmp29 and .Ltmp30
	.word	.Ltmp31-.Lfunc_begin3           #     jumps to .Ltmp31
	.byte	0                               #   On action: cleanup
	.word	.Ltmp30-.Lfunc_begin3           # >> Call Site 13 <<
	.word	.Ltmp41-.Ltmp30                 #   Call between .Ltmp30 and .Ltmp41
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp41-.Lfunc_begin3           # >> Call Site 14 <<
	.word	.Ltmp42-.Ltmp41                 #   Call between .Ltmp41 and .Ltmp42
	.word	.Ltmp43-.Lfunc_begin3           #     jumps to .Ltmp43
	.byte	0                               #   On action: cleanup
	.word	.Ltmp35-.Lfunc_begin3           # >> Call Site 15 <<
	.word	.Ltmp36-.Ltmp35                 #   Call between .Ltmp35 and .Ltmp36
	.word	.Ltmp37-.Lfunc_begin3           #     jumps to .Ltmp37
	.byte	0                               #   On action: cleanup
	.word	.Ltmp38-.Lfunc_begin3           # >> Call Site 16 <<
	.word	.Ltmp39-.Ltmp38                 #   Call between .Ltmp38 and .Ltmp39
	.word	.Ltmp40-.Lfunc_begin3           #     jumps to .Ltmp40
	.byte	0                               #   On action: cleanup
	.word	.Ltmp32-.Lfunc_begin3           # >> Call Site 17 <<
	.word	.Ltmp33-.Ltmp32                 #   Call between .Ltmp32 and .Ltmp33
	.word	.Ltmp34-.Lfunc_begin3           #     jumps to .Ltmp34
	.byte	0                               #   On action: cleanup
	.word	.Ltmp33-.Lfunc_begin3           # >> Call Site 18 <<
	.word	.Lfunc_end7-.Ltmp33             #   Call between .Ltmp33 and .Lfunc_end7
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end3:
	.byte	1                               # >> Action Record 1 <<
                                        #   Catch TypeInfo 1
	.byte	0                               #   No further actions
	.p2align	2, 0x0
                                        # >> Catch TypeInfos <<
	.word	0                               # TypeInfo 1
.Lttbase0:
	.p2align	2, 0x0
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZL5stopsPKcPK4stati
	.type	_ZL5stopsPKcPK4stati,@function
_ZL5stopsPKcPK4stati:                   # @_ZL5stopsPKcPK4stati
# %bb.0:
	snez	a0, a2
	addi	a0, a0, -1
	andi	a0, a0, 42
	ret
.Lfunc_end8:
	.size	_ZL5stopsPKcPK4stati, .Lfunc_end8-_ZL5stopsPKcPK4stati
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL7convertPKcS0_S0_jj
	.type	_ZL7convertPKcS0_S0_jj,@function
_ZL7convertPKcS0_S0_jj:                 # @_ZL7convertPKcS0_S0_jj
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -144
	.cfi_def_cfa_offset 144
	sw	ra, 140(sp)                     # 4-byte Folded Spill
	sw	s0, 136(sp)                     # 4-byte Folded Spill
	sw	s1, 132(sp)                     # 4-byte Folded Spill
	sw	s2, 128(sp)                     # 4-byte Folded Spill
	sw	s3, 124(sp)                     # 4-byte Folded Spill
	sw	s4, 120(sp)                     # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	mv	s3, a2
	mv	s1, a1
	mv	s0, a0
	sw	a3, 116(sp)
	sw	a4, 112(sp)
	call	iconv_open
	mv	s2, a0
	lui	a0, %hi(.L.str.109)
	addi	a0, a0, %lo(.L.str.109)
	mv	a1, s1
	mv	a2, s0
	call	printf
	li	s4, -1
	beq	s2, s4, .LBB9_8
# %bb.1:
	sw	s3, 8(sp)
	addi	s3, sp, 12
	sw	s3, 4(sp)
	addi	a1, sp, 8
	addi	a2, sp, 116
	addi	a3, sp, 4
	addi	a4, sp, 112
	mv	a0, s2
	call	iconv
	mv	s1, a0
	lui	a0, %hi(.L.str.112)
	addi	s0, a0, %lo(.L.str.112)
	bne	s1, s4, .LBB9_4
# %bb.2:
	call	__errno_location
	lw	a0, 0(a0)
	beqz	a0, .LBB9_4
# %bb.3:
	call	strerror
	mv	s0, a0
.LBB9_4:
	lw	a3, 116(sp)
	lui	a0, %hi(.L.str.111)
	addi	a0, a0, %lo(.L.str.111)
	mv	a1, s1
	mv	a2, s0
	call	printf
	lw	a0, 4(sp)
	bgeu	s3, a0, .LBB9_7
# %bb.5:
	addi	s1, sp, 12
	lui	a0, %hi(.L.str.113)
	addi	s0, a0, %lo(.L.str.113)
.LBB9_6:                                # =>This Inner Loop Header: Depth=1
	lbu	a1, 0(s1)
	mv	a0, s0
	call	printf
	lw	a0, 4(sp)
	addi	s1, s1, 1
	bltu	s1, a0, .LBB9_6
.LBB9_7:
	li	a0, 10
	call	putchar
	mv	a0, s2
	call	iconv_close
	lw	ra, 140(sp)                     # 4-byte Folded Reload
	lw	s0, 136(sp)                     # 4-byte Folded Reload
	lw	s1, 132(sp)                     # 4-byte Folded Reload
	lw	s2, 128(sp)                     # 4-byte Folded Reload
	lw	s3, 124(sp)                     # 4-byte Folded Reload
	lw	s4, 120(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 144
	ret
.LBB9_8:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	lui	a1, %hi(.L.str.110)
	addi	a1, a1, %lo(.L.str.110)
	mv	a2, a0
	mv	a0, a1
	mv	a1, a2
	lw	ra, 140(sp)                     # 4-byte Folded Reload
	lw	s0, 136(sp)                     # 4-byte Folded Reload
	lw	s1, 132(sp)                     # 4-byte Folded Reload
	lw	s2, 128(sp)                     # 4-byte Folded Reload
	lw	s3, 124(sp)                     # 4-byte Folded Reload
	lw	s4, 120(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 144
	tail	printf
.Lfunc_end9:
	.size	_ZL7convertPKcS0_S0_jj, .Lfunc_end9-_ZL7convertPKcS0_S0_jj
	.cfi_endproc
                                        # -- End function
	.section	.text._ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_,"axG",@progbits,_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_,comdat
	.weak	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_ # -- Begin function _ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_
	.p2align	1
	.type	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_,@function
_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_: # @_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_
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
	sw	s5, 36(sp)                      # 4-byte Folded Spill
	sw	s6, 32(sp)                      # 4-byte Folded Spill
	sw	s7, 28(sp)                      # 4-byte Folded Spill
	sw	s8, 24(sp)                      # 4-byte Folded Spill
	sw	s9, 20(sp)                      # 4-byte Folded Spill
	sw	s10, 16(sp)                     # 4-byte Folded Spill
	sw	s11, 12(sp)                     # 4-byte Folded Spill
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
	.cfi_offset s10, -48
	.cfi_offset s11, -52
	mv	s2, a1
	mv	s5, a0
	sub	a0, a1, a0
	li	a1, 385
	blt	a0, a1, .LBB10_23
# %bb.1:
	mv	s4, a2
	addi	s3, s5, 24
	neg	s7, s5
	lui	a1, 699051
	addi	s8, a1, -1365
	j	.LBB10_3
.LBB10_2:                               #   in Loop: Header=BB10_3 Depth=1
	addi	s4, s4, -1
	mv	a0, s11
	mv	a1, s2
	mv	a2, s4
	call	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_
	add	a0, s7, s11
	mv	s2, s11
	li	a1, 384
	bge	a1, a0, .LBB10_23
.LBB10_3:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB10_5 Depth 2
                                        #       Child Loop BB10_8 Depth 3
                                        #       Child Loop BB10_15 Depth 3
	beqz	s4, .LBB10_21
# %bb.4:                                #   in Loop: Header=BB10_3 Depth=1
	mulhu	a0, a0, s8
	srli	a0, a0, 5
	li	a1, 24
	mul	a2, a0, a1
	add	a2, a2, s5
	addi	a3, s2, -24
	mv	a0, s5
	mv	a1, s3
	call	_ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_SF_T0_
	mv	s0, s3
	mv	s1, s2
.LBB10_5:                               #   Parent Loop BB10_3 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB10_8 Depth 3
                                        #       Child Loop BB10_15 Depth 3
	lw	s9, 4(s5)
	addi	s11, s0, -24
	j	.LBB10_8
.LBB10_6:                               #   in Loop: Header=BB10_8 Depth=3
	sub	a0, s6, s9
.LBB10_7:                               #   in Loop: Header=BB10_8 Depth=3
	addi	s0, s0, 24
	addi	s11, s11, 24
	bgez	a0, .LBB10_12
.LBB10_8:                               #   Parent Loop BB10_3 Depth=1
                                        #     Parent Loop BB10_5 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	lw	s6, 4(s0)
	mv	a2, s9
	bltu	s9, s6, .LBB10_10
# %bb.9:                                #   in Loop: Header=BB10_8 Depth=3
	mv	a2, s6
.LBB10_10:                              #   in Loop: Header=BB10_8 Depth=3
	beqz	a2, .LBB10_6
# %bb.11:                               #   in Loop: Header=BB10_8 Depth=3
	lw	a1, 0(s5)
	lw	a0, 0(s0)
	call	memcmp
	bnez	a0, .LBB10_7
	j	.LBB10_6
.LBB10_12:                              #   in Loop: Header=BB10_5 Depth=2
	addi	s6, s0, -24
	j	.LBB10_15
.LBB10_13:                              #   in Loop: Header=BB10_15 Depth=3
	sub	a0, s9, s10
.LBB10_14:                              #   in Loop: Header=BB10_15 Depth=3
	addi	s1, s1, -24
	bgez	a0, .LBB10_19
.LBB10_15:                              #   Parent Loop BB10_3 Depth=1
                                        #     Parent Loop BB10_5 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
	lw	s10, -20(s1)
	mv	a2, s10
	bltu	s10, s9, .LBB10_17
# %bb.16:                               #   in Loop: Header=BB10_15 Depth=3
	mv	a2, s9
.LBB10_17:                              #   in Loop: Header=BB10_15 Depth=3
	beqz	a2, .LBB10_13
# %bb.18:                               #   in Loop: Header=BB10_15 Depth=3
	lw	a1, -24(s1)
	lw	a0, 0(s5)
	call	memcmp
	bnez	a0, .LBB10_14
	j	.LBB10_13
.LBB10_19:                              #   in Loop: Header=BB10_5 Depth=2
	bgeu	s6, s1, .LBB10_2
# %bb.20:                               #   in Loop: Header=BB10_5 Depth=2
	mv	a0, s6
	mv	a1, s1
	call	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_
	j	.LBB10_5
.LBB10_21:
	addi	a2, sp, 11
	mv	a0, s5
	mv	a1, s2
	call	_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_
	sub	s0, s2, s5
	addi	s2, s2, -24
	li	s1, 24
.LBB10_22:                              # =>This Inner Loop Header: Depth=1
	addi	a3, sp, 10
	mv	a0, s5
	mv	a1, s2
	mv	a2, s2
	call	_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_
	addi	s0, s0, -24
	addi	s2, s2, -24
	blt	s1, s0, .LBB10_22
.LBB10_23:
	lw	ra, 60(sp)                      # 4-byte Folded Reload
	lw	s0, 56(sp)                      # 4-byte Folded Reload
	lw	s1, 52(sp)                      # 4-byte Folded Reload
	lw	s2, 48(sp)                      # 4-byte Folded Reload
	lw	s3, 44(sp)                      # 4-byte Folded Reload
	lw	s4, 40(sp)                      # 4-byte Folded Reload
	lw	s5, 36(sp)                      # 4-byte Folded Reload
	lw	s6, 32(sp)                      # 4-byte Folded Reload
	lw	s7, 28(sp)                      # 4-byte Folded Reload
	lw	s8, 24(sp)                      # 4-byte Folded Reload
	lw	s9, 20(sp)                      # 4-byte Folded Reload
	lw	s10, 16(sp)                     # 4-byte Folded Reload
	lw	s11, 12(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 64
	ret
.Lfunc_end10:
	.size	_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_, .Lfunc_end10-_ZSt16__introsort_loopIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiNS0_5__ops15_Iter_less_iterEEvT_SF_T0_T1_
	.cfi_endproc
                                        # -- End function
	.section	.text._ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_,"axG",@progbits,_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_,comdat
	.weak	_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_ # -- Begin function _ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_
	.p2align	1
	.type	_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_,@function
_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_: # @_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_
.Lfunc_begin4:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception4
# %bb.0:
	addi	sp, sp, -96
	.cfi_def_cfa_offset 96
	sw	ra, 92(sp)                      # 4-byte Folded Spill
	sw	s0, 88(sp)                      # 4-byte Folded Spill
	sw	s1, 84(sp)                      # 4-byte Folded Spill
	sw	s2, 80(sp)                      # 4-byte Folded Spill
	sw	s3, 76(sp)                      # 4-byte Folded Spill
	sw	s4, 72(sp)                      # 4-byte Folded Spill
	sw	s5, 68(sp)                      # 4-byte Folded Spill
	sw	s6, 64(sp)                      # 4-byte Folded Spill
	sw	s7, 60(sp)                      # 4-byte Folded Spill
	sw	s8, 56(sp)                      # 4-byte Folded Spill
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
	mv	s2, a0
	sub	a0, a1, a0
	li	a1, 48
	bge	a0, a1, .LBB11_2
.LBB11_1:
	lw	ra, 92(sp)                      # 4-byte Folded Reload
	lw	s0, 88(sp)                      # 4-byte Folded Reload
	lw	s1, 84(sp)                      # 4-byte Folded Reload
	lw	s2, 80(sp)                      # 4-byte Folded Reload
	lw	s3, 76(sp)                      # 4-byte Folded Reload
	lw	s4, 72(sp)                      # 4-byte Folded Reload
	lw	s5, 68(sp)                      # 4-byte Folded Reload
	lw	s6, 64(sp)                      # 4-byte Folded Reload
	lw	s7, 60(sp)                      # 4-byte Folded Reload
	lw	s8, 56(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 96
	ret
.LBB11_2:
	srai	a0, a0, 3
	lui	a1, 699051
	addi	a1, a1, -1365
	mul	s3, a0, a1
	addi	s1, s3, -2
	srli	s1, s1, 1
	addi	s5, sp, 40
	addi	s4, sp, 16
	li	a0, 24
	mul	a0, s1, a0
	add	a0, a0, s2
	addi	s0, a0, 4
	li	s6, -1
	j	.LBB11_4
.LBB11_3:                               #   in Loop: Header=BB11_4 Depth=1
	addi	s1, s1, -1
	addi	s0, s0, -24
	beq	s1, s6, .LBB11_1
.LBB11_4:                               # =>This Inner Loop Header: Depth=1
	sw	s5, 32(sp)
	lw	a1, -4(s0)
	addi	s8, s0, 4
	beq	s8, a1, .LBB11_6
# %bb.5:                                #   in Loop: Header=BB11_4 Depth=1
	sw	a1, 32(sp)
	lw	a0, 4(s0)
	sw	a0, 40(sp)
	lw	s7, 0(s0)
	j	.LBB11_7
.LBB11_6:                               #   in Loop: Header=BB11_4 Depth=1
	lw	s7, 0(s0)
	addi	a2, s7, 1
	mv	a0, s5
	call	memcpy
	mv	a1, s5
.LBB11_7:                               #   in Loop: Header=BB11_4 Depth=1
	sw	s8, -4(s0)
	sw	zero, 0(s0)
	sb	zero, 4(s0)
	sw	s4, 8(sp)
	beq	a1, s5, .LBB11_9
# %bb.8:                                #   in Loop: Header=BB11_4 Depth=1
	lw	a0, 40(sp)
	sw	a1, 8(sp)
	sw	a0, 16(sp)
	j	.LBB11_10
.LBB11_9:                               #   in Loop: Header=BB11_4 Depth=1
	addi	a2, s7, 1
	mv	a0, s4
	mv	a1, s5
	call	memcpy
.LBB11_10:                              #   in Loop: Header=BB11_4 Depth=1
	sw	s7, 12(sp)
	sw	s5, 32(sp)
	sw	zero, 36(sp)
	sb	zero, 40(sp)
.Ltmp44:
	addi	a3, sp, 8
	mv	a0, s2
	mv	a1, s1
	mv	a2, s3
	call	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_
.Ltmp45:
# %bb.11:                               #   in Loop: Header=BB11_4 Depth=1
	lw	a0, 8(sp)
	beq	a0, s4, .LBB11_13
# %bb.12:                               #   in Loop: Header=BB11_4 Depth=1
	call	_ZdlPv
.LBB11_13:                              #   in Loop: Header=BB11_4 Depth=1
	lw	a0, 32(sp)
	beq	a0, s5, .LBB11_3
# %bb.14:                               #   in Loop: Header=BB11_4 Depth=1
	call	_ZdlPv
	j	.LBB11_3
.LBB11_15:
.Ltmp46:
	lw	a1, 8(sp)
	mv	s1, a0
	bne	a1, s4, .LBB11_18
# %bb.16:
	lw	a0, 32(sp)
	bne	a0, s5, .LBB11_19
.LBB11_17:
	mv	a0, s1
	call	_Unwind_Resume
.LBB11_18:
	mv	a0, a1
	call	_ZdlPv
	lw	a0, 32(sp)
	beq	a0, s5, .LBB11_17
.LBB11_19:
	call	_ZdlPv
	mv	a0, s1
	call	_Unwind_Resume
.Lfunc_end11:
	.size	_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_, .Lfunc_end11-_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_
	.cfi_endproc
	.section	.gcc_except_table._ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_,"aG",@progbits,_ZSt11__make_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_RT0_,comdat
	.p2align	2, 0x0
GCC_except_table11:
.Lexception4:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end4-.Lcst_begin4
.Lcst_begin4:
	.word	.Lfunc_begin4-.Lfunc_begin4     # >> Call Site 1 <<
	.word	.Ltmp44-.Lfunc_begin4           #   Call between .Lfunc_begin4 and .Ltmp44
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp44-.Lfunc_begin4           # >> Call Site 2 <<
	.word	.Ltmp45-.Ltmp44                 #   Call between .Ltmp44 and .Ltmp45
	.word	.Ltmp46-.Lfunc_begin4           #     jumps to .Ltmp46
	.byte	0                               #   On action: cleanup
	.word	.Ltmp45-.Lfunc_begin4           # >> Call Site 3 <<
	.word	.Lfunc_end11-.Ltmp45            #   Call between .Ltmp45 and .Lfunc_end11
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end4:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_,"axG",@progbits,_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_,comdat
	.weak	_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_ # -- Begin function _ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_
	.p2align	1
	.type	_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_,@function
_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_: # @_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_
.Lfunc_begin5:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception5
# %bb.0:
	addi	sp, sp, -80
	.cfi_def_cfa_offset 80
	sw	ra, 76(sp)                      # 4-byte Folded Spill
	sw	s0, 72(sp)                      # 4-byte Folded Spill
	sw	s1, 68(sp)                      # 4-byte Folded Spill
	sw	s2, 64(sp)                      # 4-byte Folded Spill
	sw	s3, 60(sp)                      # 4-byte Folded Spill
	sw	s4, 56(sp)                      # 4-byte Folded Spill
	sw	s5, 52(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	.cfi_offset s5, -28
	mv	s0, a2
	addi	s2, sp, 36
	sw	s2, 28(sp)
	lw	a3, 0(a2)
	addi	s4, a2, 8
	mv	s3, a1
	mv	s1, a0
	beq	a3, s4, .LBB12_2
# %bb.1:
	lw	a0, 8(s0)
	sw	a0, 36(sp)
	lw	s5, 4(s0)
	sw	a3, 28(sp)
	j	.LBB12_3
.LBB12_2:
	lw	s5, 4(s0)
	addi	a2, s5, 1
	mv	a0, s2
	mv	a1, a3
	call	memcpy
.LBB12_3:
	sw	s4, 0(s0)
	sb	zero, 8(s0)
	lw	a1, 0(s1)
	sw	s5, 32(sp)
	addi	a0, s1, 8
	sw	zero, 4(s0)
	beq	a1, a0, .LBB12_5
# %bb.4:
	lw	a2, 4(s1)
	sw	a1, 0(s0)
	sw	a2, 4(s0)
	lw	a1, 8(s1)
	sw	a1, 8(s0)
	sw	a0, 0(s1)
	j	.LBB12_11
.LBB12_5:
	beq	s1, s0, .LBB12_20
# %bb.6:
	lw	a2, 4(s1)
	beqz	a2, .LBB12_10
# %bb.7:
	li	a0, 1
	bne	a2, a0, .LBB12_9
# %bb.8:
	lbu	a0, 0(a1)
	sb	a0, 0(s4)
	j	.LBB12_10
.LBB12_9:
	mv	a0, s4
	call	memcpy
.LBB12_10:
	lw	a0, 4(s1)
	sw	a0, 4(s0)
	add	a0, a0, s4
	sb	zero, 0(a0)
	lw	a0, 0(s1)
.LBB12_11:
	sw	zero, 4(s1)
	sb	zero, 0(a0)
	sub	a0, s3, s1
	srai	a1, a0, 3
	lui	a2, 699051
	lw	a0, 28(sp)
	addi	a2, a2, -1365
	mul	s4, a1, a2
	addi	s3, sp, 12
	sw	s3, 4(sp)
	beq	a0, s2, .LBB12_13
# %bb.12:
	lw	a1, 36(sp)
	lw	s0, 32(sp)
	sw	a0, 4(sp)
	sw	a1, 12(sp)
	j	.LBB12_14
.LBB12_13:
	lw	s0, 32(sp)
	addi	a2, s0, 1
	mv	a0, s3
	mv	a1, s2
	call	memcpy
.LBB12_14:
	sw	s0, 8(sp)
	sw	s2, 28(sp)
	sw	zero, 32(sp)
	sb	zero, 36(sp)
.Ltmp47:
	addi	a3, sp, 4
	mv	a0, s1
	li	a1, 0
	mv	a2, s4
	call	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_
.Ltmp48:
# %bb.15:
	lw	a0, 4(sp)
	beq	a0, s3, .LBB12_17
# %bb.16:
	call	_ZdlPv
.LBB12_17:
	lw	a0, 28(sp)
	beq	a0, s2, .LBB12_19
# %bb.18:
	call	_ZdlPv
.LBB12_19:
	lw	ra, 76(sp)                      # 4-byte Folded Reload
	lw	s0, 72(sp)                      # 4-byte Folded Reload
	lw	s1, 68(sp)                      # 4-byte Folded Reload
	lw	s2, 64(sp)                      # 4-byte Folded Reload
	lw	s3, 60(sp)                      # 4-byte Folded Reload
	lw	s4, 56(sp)                      # 4-byte Folded Reload
	lw	s5, 52(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 80
	ret
.LBB12_20:
	mv	a0, a1
	j	.LBB12_11
.LBB12_21:
.Ltmp49:
	lw	a1, 4(sp)
	mv	s0, a0
	bne	a1, s3, .LBB12_24
# %bb.22:
	lw	a0, 28(sp)
	bne	a0, s2, .LBB12_25
.LBB12_23:
	mv	a0, s0
	call	_Unwind_Resume
.LBB12_24:
	mv	a0, a1
	call	_ZdlPv
	lw	a0, 28(sp)
	beq	a0, s2, .LBB12_23
.LBB12_25:
	call	_ZdlPv
	mv	a0, s0
	call	_Unwind_Resume
.Lfunc_end12:
	.size	_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_, .Lfunc_end12-_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_
	.cfi_endproc
	.section	.gcc_except_table._ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_,"aG",@progbits,_ZSt10__pop_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_RT0_,comdat
	.p2align	2, 0x0
GCC_except_table12:
.Lexception5:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end5-.Lcst_begin5
.Lcst_begin5:
	.word	.Lfunc_begin5-.Lfunc_begin5     # >> Call Site 1 <<
	.word	.Ltmp47-.Lfunc_begin5           #   Call between .Lfunc_begin5 and .Ltmp47
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp47-.Lfunc_begin5           # >> Call Site 2 <<
	.word	.Ltmp48-.Ltmp47                 #   Call between .Ltmp47 and .Ltmp48
	.word	.Ltmp49-.Lfunc_begin5           #     jumps to .Ltmp49
	.byte	0                               #   On action: cleanup
	.word	.Ltmp48-.Lfunc_begin5           # >> Call Site 3 <<
	.word	.Lfunc_end12-.Ltmp48            #   Call between .Ltmp48 and .Lfunc_end12
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end5:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text._ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_,"axG",@progbits,_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_,comdat
	.weak	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_ # -- Begin function _ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_
	.p2align	1
	.type	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_,@function
_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_: # @_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_
.Lfunc_begin6:
	.cfi_startproc
	.cfi_personality 155, DW.ref.__gxx_personality_v0
	.cfi_lsda 27, .Lexception6
# %bb.0:
	addi	sp, sp, -80
	.cfi_def_cfa_offset 80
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
	sw	s9, 36(sp)                      # 4-byte Folded Spill
	sw	s10, 32(sp)                     # 4-byte Folded Spill
	sw	s11, 28(sp)                     # 4-byte Folded Spill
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
	.cfi_offset s10, -48
	.cfi_offset s11, -52
	mv	s3, a2
	addi	a2, a2, -1
	srli	a4, a2, 31
	add	a2, a2, a4
	srai	s4, a2, 1
	mv	s5, a3
	mv	s2, a1
	mv	s8, a0
	mv	s9, a1
	bge	a1, s4, .LBB13_25
# %bb.1:
	li	s6, 24
	li	s7, 1
	mv	s9, s2
	j	.LBB13_5
.LBB13_2:                               #   in Loop: Header=BB13_5 Depth=1
	call	memcpy
.LBB13_3:                               #   in Loop: Header=BB13_5 Depth=1
	addi	a0, s1, 4
	lw	a0, 0(a0)
	lw	a1, 0(s0)
	sw	a0, 4(s0)
	add	a0, a0, a1
	sb	zero, 0(a0)
	lw	a0, 0(s1)
.LBB13_4:                               #   in Loop: Header=BB13_5 Depth=1
	sw	zero, 4(s1)
	sb	zero, 0(a0)
	bge	s9, s4, .LBB13_25
.LBB13_5:                               # =>This Inner Loop Header: Depth=1
	mv	s10, s9
	slli	s9, s9, 1
	addi	s11, s9, 2
	addi	s9, s9, 1
	mul	a0, s11, s6
	add	a0, a0, s8
	lw	s1, 4(a0)
	mul	a1, s9, s6
	add	a1, a1, s8
	lw	s0, 4(a1)
	mv	a2, s0
	bltu	s0, s1, .LBB13_7
# %bb.6:                                #   in Loop: Header=BB13_5 Depth=1
	mv	a2, s1
.LBB13_7:                               #   in Loop: Header=BB13_5 Depth=1
	beqz	a2, .LBB13_9
# %bb.8:                                #   in Loop: Header=BB13_5 Depth=1
	lw	a1, 0(a1)
	lw	a0, 0(a0)
	call	memcmp
	bnez	a0, .LBB13_10
.LBB13_9:                               #   in Loop: Header=BB13_5 Depth=1
	sub	a0, s1, s0
.LBB13_10:                              #   in Loop: Header=BB13_5 Depth=1
	bltz	a0, .LBB13_12
# %bb.11:                               #   in Loop: Header=BB13_5 Depth=1
	mv	s9, s11
.LBB13_12:                              #   in Loop: Header=BB13_5 Depth=1
	mul	s0, s10, s6
	add	s0, s0, s8
	lw	a0, 0(s0)
	mul	s1, s9, s6
	addi	a2, s0, 8
	add	s1, s1, s8
	beq	a0, a2, .LBB13_16
# %bb.13:                               #   in Loop: Header=BB13_5 Depth=1
	lw	a1, 0(s1)
	addi	a3, s1, 8
	beq	a1, a3, .LBB13_18
# %bb.14:                               #   in Loop: Header=BB13_5 Depth=1
	lw	a5, 4(s1)
	lw	a4, 0(a2)
	sw	a1, 0(s0)
	sw	a5, 4(s0)
	lw	a1, 0(a3)
	sw	a1, 0(a2)
	beqz	a0, .LBB13_22
# %bb.15:                               #   in Loop: Header=BB13_5 Depth=1
	sw	a0, 0(s1)
	sw	a4, 0(a3)
	j	.LBB13_4
.LBB13_16:                              #   in Loop: Header=BB13_5 Depth=1
	lw	a2, 0(s1)
	addi	a1, s1, 8
	beq	a2, a1, .LBB13_18
# %bb.17:                               #   in Loop: Header=BB13_5 Depth=1
	sw	a2, 0(s0)
	lw	a2, 4(s1)
	lw	a3, 0(a1)
	addi	s0, s0, 4
	sw	a2, 0(s0)
	sw	a3, 0(a0)
	j	.LBB13_23
.LBB13_18:                              #   in Loop: Header=BB13_5 Depth=1
	beq	s9, s10, .LBB13_24
# %bb.19:                               #   in Loop: Header=BB13_5 Depth=1
	lw	a2, 4(s1)
	beqz	a2, .LBB13_3
# %bb.20:                               #   in Loop: Header=BB13_5 Depth=1
	bne	a2, s7, .LBB13_2
# %bb.21:                               #   in Loop: Header=BB13_5 Depth=1
	lbu	a1, 0(a1)
	sb	a1, 0(a0)
	j	.LBB13_3
.LBB13_22:                              #   in Loop: Header=BB13_5 Depth=1
	mv	a1, a3
.LBB13_23:                              #   in Loop: Header=BB13_5 Depth=1
	sw	a1, 0(s1)
.LBB13_24:                              #   in Loop: Header=BB13_5 Depth=1
	mv	a0, a1
	j	.LBB13_4
.LBB13_25:
	andi	a0, s3, 1
	bnez	a0, .LBB13_31
# %bb.26:
	addi	s3, s3, -2
	srai	a0, s3, 1
	bne	s9, a0, .LBB13_31
# %bb.27:
	slli	s3, s9, 1
	li	a1, 24
	mul	s1, s9, a1
	add	s1, s1, s8
	lw	a0, 0(s1)
	addi	s3, s3, 1
	mul	s4, s3, a1
	addi	a2, s1, 8
	add	s4, s4, s8
	beq	a0, a2, .LBB13_32
# %bb.28:
	lw	a1, 0(s4)
	addi	a3, s4, 8
	beq	a1, a3, .LBB13_34
# %bb.29:
	lw	a4, 0(a2)
	li	a5, 24
	mul	s0, s3, a5
	add	s0, s0, s8
	lw	s0, 4(s0)
	sw	a1, 0(s1)
	mul	a1, s9, a5
	add	a1, a1, s8
	sw	s0, 4(a1)
	lw	a1, 0(a3)
	sw	a1, 0(a2)
	beqz	a0, .LBB13_38
# %bb.30:
	sw	a0, 0(s4)
	sw	a4, 0(a3)
	j	.LBB13_43
.LBB13_31:
	mv	s3, s9
	j	.LBB13_44
.LBB13_32:
	lw	a2, 0(s4)
	addi	a1, s4, 8
	beq	a2, a1, .LBB13_34
# %bb.33:
	sw	a2, 0(s1)
	li	a2, 24
	mul	a2, s3, a2
	add	a2, a2, s8
	lw	a2, 4(a2)
	lw	a3, 0(a1)
	addi	s1, s1, 4
	sw	a2, 0(s1)
	sw	a3, 0(a0)
	j	.LBB13_39
.LBB13_34:
	beq	s3, s9, .LBB13_40
# %bb.35:
	li	a2, 24
	mul	a2, s3, a2
	add	s0, s8, a2
	lw	a2, 4(s0)
	addi	s0, s0, 4
	beqz	a2, .LBB13_42
# %bb.36:
	li	a3, 1
	bne	a2, a3, .LBB13_41
# %bb.37:
	lbu	a1, 0(a1)
	sb	a1, 0(a0)
	j	.LBB13_42
.LBB13_38:
	mv	a1, a3
.LBB13_39:
	sw	a1, 0(s4)
.LBB13_40:
	mv	a0, a1
	j	.LBB13_43
.LBB13_41:
	call	memcpy
.LBB13_42:
	lw	a0, 0(s0)
	li	a1, 24
	lw	a2, 0(s1)
	mul	a1, s9, a1
	add	a1, a1, s8
	sw	a0, 4(a1)
	add	a0, a0, a2
	sb	zero, 0(a0)
	lw	a0, 0(s4)
.LBB13_43:
	li	a1, 24
	mul	a1, s3, a1
	add	a1, a1, s8
	sw	zero, 4(a1)
	sb	zero, 0(a0)
.LBB13_44:
	lw	a1, 0(s5)
	addi	s4, sp, 8
	addi	s0, s5, 8
	sw	s4, 0(sp)
	beq	a1, s0, .LBB13_46
# %bb.45:
	lw	a0, 8(s5)
	lw	s1, 4(s5)
	sw	a1, 0(sp)
	sw	a0, 8(sp)
	j	.LBB13_47
.LBB13_46:
	lw	s1, 4(s5)
	addi	a2, s1, 1
	mv	a0, s4
	call	memcpy
.LBB13_47:
	sw	s1, 4(sp)
	sw	s0, 0(s5)
	sw	zero, 4(s5)
	sb	zero, 8(s5)
.Ltmp50:
	mv	a3, sp
	addi	a4, sp, 27
	mv	a0, s8
	mv	a1, s3
	mv	a2, s2
	call	_ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops14_Iter_less_valEEvT_T0_SG_T1_RT2_
.Ltmp51:
# %bb.48:
	lw	a0, 0(sp)
	beq	a0, s4, .LBB13_50
# %bb.49:
	call	_ZdlPv
.LBB13_50:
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
	lw	s9, 36(sp)                      # 4-byte Folded Reload
	lw	s10, 32(sp)                     # 4-byte Folded Reload
	lw	s11, 28(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 80
	ret
.LBB13_51:
.Ltmp52:
	lw	a1, 0(sp)
	mv	s0, a0
	beq	a1, s4, .LBB13_53
# %bb.52:
	mv	a0, a1
	call	_ZdlPv
.LBB13_53:
	mv	a0, s0
	call	_Unwind_Resume
.Lfunc_end13:
	.size	_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_, .Lfunc_end13-_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_
	.cfi_endproc
	.section	.gcc_except_table._ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_,"aG",@progbits,_ZSt13__adjust_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops15_Iter_less_iterEEvT_T0_SG_T1_T2_,comdat
	.p2align	2, 0x0
GCC_except_table13:
.Lexception6:
	.byte	255                             # @LPStart Encoding = omit
	.byte	255                             # @TType Encoding = omit
	.byte	3                               # Call site Encoding = udata4
	.uleb128 .Lcst_end6-.Lcst_begin6
.Lcst_begin6:
	.word	.Lfunc_begin6-.Lfunc_begin6     # >> Call Site 1 <<
	.word	.Ltmp50-.Lfunc_begin6           #   Call between .Lfunc_begin6 and .Ltmp50
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
	.word	.Ltmp50-.Lfunc_begin6           # >> Call Site 2 <<
	.word	.Ltmp51-.Ltmp50                 #   Call between .Ltmp50 and .Ltmp51
	.word	.Ltmp52-.Lfunc_begin6           #     jumps to .Ltmp52
	.byte	0                               #   On action: cleanup
	.word	.Ltmp51-.Lfunc_begin6           # >> Call Site 3 <<
	.word	.Lfunc_end13-.Ltmp51            #   Call between .Ltmp51 and .Lfunc_end13
	.word	0                               #     has no landing pad
	.byte	0                               #   On action: cleanup
.Lcst_end6:
	.p2align	2, 0x0
                                        # -- End function
	.section	.text.__clang_call_terminate,"axG",@progbits,__clang_call_terminate,comdat
	.hidden	__clang_call_terminate          # -- Begin function __clang_call_terminate
	.weak	__clang_call_terminate
	.p2align	1
	.type	__clang_call_terminate,@function
__clang_call_terminate:                 # @__clang_call_terminate
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	call	__cxa_begin_catch
	call	_ZSt9terminatev
.Lfunc_end14:
	.size	__clang_call_terminate, .Lfunc_end14-__clang_call_terminate
                                        # -- End function
	.section	.text._ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops14_Iter_less_valEEvT_T0_SG_T1_RT2_,"axG",@progbits,_ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops14_Iter_less_valEEvT_T0_SG_T1_RT2_,comdat
	.weak	_ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops14_Iter_less_valEEvT_T0_SG_T1_RT2_ # -- Begin function _ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops14_Iter_less_valEEvT_T0_SG_T1_RT2_
	.p2align	1
	.type	_ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops14_Iter_less_valEEvT_T0_SG_T1_RT2_,@function
_ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops14_Iter_less_valEEvT_T0_SG_T1_RT2_: # @_ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops14_Iter_less_valEEvT_T0_SG_T1_RT2_
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -48
	.cfi_def_cfa_offset 48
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
	sw	s10, 0(sp)                      # 4-byte Folded Spill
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
	.cfi_offset s10, -48
	mv	s2, a3
	mv	s7, a1
	mv	s4, a0
	bge	a2, a1, .LBB15_25
# %bb.1:
	mv	s3, a2
	li	s5, 24
	li	s6, 1
	j	.LBB15_5
.LBB15_2:                               #   in Loop: Header=BB15_5 Depth=1
	mv	a2, s10
	call	memcpy
.LBB15_3:                               #   in Loop: Header=BB15_5 Depth=1
	lw	a0, 0(s8)
	lw	a1, 0(s1)
	sw	a0, 4(s1)
	add	a0, a0, a1
	sb	zero, 0(a0)
	lw	a0, 0(s0)
.LBB15_4:                               #   in Loop: Header=BB15_5 Depth=1
	sw	zero, 0(s8)
	sb	zero, 0(a0)
	bge	s3, s7, .LBB15_25
.LBB15_5:                               # =>This Inner Loop Header: Depth=1
	mv	s9, s7
	addi	a0, s7, -1
	srli	a1, a0, 31
	add	a0, a0, a1
	srai	s7, a0, 1
	mul	s0, s7, s5
	add	s0, s0, s4
	lw	s10, 4(s0)
	lw	s1, 4(s2)
	mv	a2, s1
	bltu	s1, s10, .LBB15_7
# %bb.6:                                #   in Loop: Header=BB15_5 Depth=1
	mv	a2, s10
.LBB15_7:                               #   in Loop: Header=BB15_5 Depth=1
	beqz	a2, .LBB15_9
# %bb.8:                                #   in Loop: Header=BB15_5 Depth=1
	lw	a1, 0(s2)
	lw	a0, 0(s0)
	call	memcmp
	bnez	a0, .LBB15_10
.LBB15_9:                               #   in Loop: Header=BB15_5 Depth=1
	sub	a0, s10, s1
.LBB15_10:                              #   in Loop: Header=BB15_5 Depth=1
	bgez	a0, .LBB15_24
# %bb.11:                               #   in Loop: Header=BB15_5 Depth=1
	mul	s1, s9, s5
	add	s1, s1, s4
	lw	a0, 0(s1)
	addi	a2, s1, 8
	addi	s8, s0, 4
	beq	a0, a2, .LBB15_15
# %bb.12:                               #   in Loop: Header=BB15_5 Depth=1
	lw	a1, 0(s0)
	addi	a3, s0, 8
	beq	a1, a3, .LBB15_17
# %bb.13:                               #   in Loop: Header=BB15_5 Depth=1
	lw	a4, 0(a2)
	sw	a1, 0(s1)
	sw	s10, 4(s1)
	lw	a1, 0(a3)
	sw	a1, 0(a2)
	beqz	a0, .LBB15_21
# %bb.14:                               #   in Loop: Header=BB15_5 Depth=1
	sw	a0, 0(s0)
	sw	a4, 0(a3)
	j	.LBB15_4
.LBB15_15:                              #   in Loop: Header=BB15_5 Depth=1
	lw	a2, 0(s0)
	addi	a1, s0, 8
	beq	a2, a1, .LBB15_17
# %bb.16:                               #   in Loop: Header=BB15_5 Depth=1
	sw	a2, 0(s1)
	lw	a2, 0(a1)
	addi	s1, s1, 4
	sw	s10, 0(s1)
	sw	a2, 0(a0)
	j	.LBB15_22
.LBB15_17:                              #   in Loop: Header=BB15_5 Depth=1
	beq	s7, s9, .LBB15_23
# %bb.18:                               #   in Loop: Header=BB15_5 Depth=1
	beqz	s10, .LBB15_3
# %bb.19:                               #   in Loop: Header=BB15_5 Depth=1
	bne	s10, s6, .LBB15_2
# %bb.20:                               #   in Loop: Header=BB15_5 Depth=1
	lbu	a1, 0(a1)
	sb	a1, 0(a0)
	j	.LBB15_3
.LBB15_21:                              #   in Loop: Header=BB15_5 Depth=1
	mv	a1, a3
.LBB15_22:                              #   in Loop: Header=BB15_5 Depth=1
	sw	a1, 0(s0)
.LBB15_23:                              #   in Loop: Header=BB15_5 Depth=1
	mv	a0, a1
	j	.LBB15_4
.LBB15_24:
	mv	s7, s9
.LBB15_25:
	li	a0, 24
	mul	s0, s7, a0
	add	s0, s0, s4
	lw	a0, 0(s0)
	addi	a3, s0, 8
	beq	a0, a3, .LBB15_29
# %bb.26:
	lw	a1, 0(s2)
	addi	a2, s2, 8
	beq	a1, a2, .LBB15_33
# %bb.27:
	lw	a4, 0(a3)
	sw	a1, 0(s0)
	lw	a1, 4(s2)
	li	a5, 24
	mul	a5, s7, a5
	add	a5, a5, s4
	sw	a1, 4(a5)
	lw	a1, 8(s2)
	sw	a1, 0(a3)
	beqz	a0, .LBB15_31
# %bb.28:
	sw	a0, 0(s2)
	sw	a4, 8(s2)
	j	.LBB15_39
.LBB15_29:
	lw	a1, 0(s2)
	addi	a2, s2, 8
	beq	a1, a2, .LBB15_32
# %bb.30:
	lw	a3, 4(s2)
	addi	a4, s0, 4
	sw	a1, 0(s0)
	sw	a3, 0(a4)
	lw	a1, 8(s2)
	sw	a1, 0(a0)
.LBB15_31:
	sw	a2, 0(s2)
	mv	a0, a2
	j	.LBB15_39
.LBB15_32:
	mv	a1, a2
.LBB15_33:
	beq	s0, s2, .LBB15_40
# %bb.34:
	lw	a2, 4(s2)
	beqz	a2, .LBB15_38
# %bb.35:
	li	a3, 1
	bne	a2, a3, .LBB15_37
# %bb.36:
	lbu	a1, 0(a1)
	sb	a1, 0(a0)
	j	.LBB15_38
.LBB15_37:
	call	memcpy
.LBB15_38:
	lw	a0, 4(s2)
	li	a1, 24
	lw	a2, 0(s0)
	mul	a1, s7, a1
	add	a1, a1, s4
	sw	a0, 4(a1)
	add	a0, a0, a2
	sb	zero, 0(a0)
	lw	a0, 0(s2)
.LBB15_39:
	sw	zero, 4(s2)
	sb	zero, 0(a0)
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
	lw	s10, 0(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.LBB15_40:
	mv	a0, a1
	j	.LBB15_39
.Lfunc_end15:
	.size	_ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops14_Iter_less_valEEvT_T0_SG_T1_RT2_, .Lfunc_end15-_ZSt11__push_heapIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEEiS7_NS0_5__ops14_Iter_less_valEEvT_T0_SG_T1_RT2_
	.cfi_endproc
                                        # -- End function
	.section	.text._ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_SF_T0_,"axG",@progbits,_ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_SF_T0_,comdat
	.weak	_ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_SF_T0_ # -- Begin function _ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_SF_T0_
	.p2align	1
	.type	_ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_SF_T0_,@function
_ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_SF_T0_: # @_ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_SF_T0_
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
	sw	s5, 4(sp)                       # 4-byte Folded Spill
	sw	s6, 0(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	.cfi_offset s5, -28
	.cfi_offset s6, -32
	mv	s4, a2
	mv	s5, a1
	lw	s6, 4(a1)
	lw	s1, 4(a2)
	mv	s3, a3
	mv	s2, a0
	mv	a2, s1
	bltu	s1, s6, .LBB16_2
# %bb.1:
	mv	a2, s6
.LBB16_2:
	beqz	a2, .LBB16_4
# %bb.3:
	lw	a1, 0(s4)
	lw	a0, 0(s5)
	call	memcmp
	bnez	a0, .LBB16_5
.LBB16_4:
	sub	a0, s6, s1
.LBB16_5:
	lw	s0, 4(s3)
	mv	a2, s0
	bltz	a0, .LBB16_17
# %bb.6:
	bltu	s0, s6, .LBB16_8
# %bb.7:
	mv	a2, s6
.LBB16_8:
	beqz	a2, .LBB16_11
# %bb.9:
	lw	a1, 0(s3)
	lw	a0, 0(s5)
	call	memcmp
	beqz	a0, .LBB16_11
# %bb.10:
	bgez	a0, .LBB16_12
	j	.LBB16_30
.LBB16_11:
	sub	a0, s6, s0
	bltz	a0, .LBB16_30
.LBB16_12:
	mv	a2, s0
	bltu	s0, s1, .LBB16_14
# %bb.13:
	mv	a2, s1
.LBB16_14:
	beqz	a2, .LBB16_22
# %bb.15:
	lw	a1, 0(s3)
	lw	a0, 0(s4)
	call	memcmp
	beqz	a0, .LBB16_22
# %bb.16:
	bgez	a0, .LBB16_31
	j	.LBB16_32
.LBB16_17:
	bltu	s0, s1, .LBB16_19
# %bb.18:
	mv	a2, s1
.LBB16_19:
	beqz	a2, .LBB16_23
# %bb.20:
	lw	a1, 0(s3)
	lw	a0, 0(s4)
	call	memcmp
	beqz	a0, .LBB16_23
# %bb.21:
	bgez	a0, .LBB16_24
	j	.LBB16_31
.LBB16_22:
	sub	a0, s1, s0
	bgez	a0, .LBB16_31
	j	.LBB16_32
.LBB16_23:
	sub	a0, s1, s0
	bltz	a0, .LBB16_31
.LBB16_24:
	mv	a2, s0
	bltu	s0, s6, .LBB16_26
# %bb.25:
	mv	a2, s6
.LBB16_26:
	beqz	a2, .LBB16_28
# %bb.27:
	lw	a1, 0(s3)
	lw	a0, 0(s5)
	call	memcmp
	bnez	a0, .LBB16_29
.LBB16_28:
	sub	a0, s6, s0
.LBB16_29:
	bltz	a0, .LBB16_32
.LBB16_30:
	mv	a0, s2
	mv	a1, s5
	j	.LBB16_33
.LBB16_31:
	mv	a0, s2
	mv	a1, s4
	j	.LBB16_33
.LBB16_32:
	mv	a0, s2
	mv	a1, s3
.LBB16_33:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	lw	s5, 4(sp)                       # 4-byte Folded Reload
	lw	s6, 0(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	tail	_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEE4swapERS4_
.Lfunc_end16:
	.size	_ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_SF_T0_, .Lfunc_end16-_ZSt22__move_median_to_firstIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_SF_SF_T0_
	.cfi_endproc
                                        # -- End function
	.section	.text._ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_,"axG",@progbits,_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_,comdat
	.weak	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_ # -- Begin function _ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_
	.p2align	1
	.type	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_,@function
_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_: # @_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_
	.cfi_startproc
# %bb.0:
	beq	a0, a1, .LBB17_48
# %bb.1:
	addi	sp, sp, -96
	.cfi_def_cfa_offset 96
	sw	ra, 92(sp)                      # 4-byte Folded Spill
	sw	s0, 88(sp)                      # 4-byte Folded Spill
	sw	s1, 84(sp)                      # 4-byte Folded Spill
	sw	s2, 80(sp)                      # 4-byte Folded Spill
	sw	s3, 76(sp)                      # 4-byte Folded Spill
	sw	s4, 72(sp)                      # 4-byte Folded Spill
	sw	s5, 68(sp)                      # 4-byte Folded Spill
	sw	s6, 64(sp)                      # 4-byte Folded Spill
	sw	s7, 60(sp)                      # 4-byte Folded Spill
	sw	s8, 56(sp)                      # 4-byte Folded Spill
	sw	s9, 52(sp)                      # 4-byte Folded Spill
	sw	s10, 48(sp)                     # 4-byte Folded Spill
	sw	s11, 44(sp)                     # 4-byte Folded Spill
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
	.cfi_offset s10, -48
	.cfi_offset s11, -52
	mv	s3, a1
	mv	s4, a0
	addi	a0, a0, 24
	beq	a0, a1, .LBB17_47
# %bb.2:
	li	s9, 0
	addi	a1, s4, 8
	sw	a1, 12(sp)                      # 4-byte Folded Spill
	li	s6, 24
	addi	s2, s4, 32
	lui	a1, 699051
	addi	a1, a1, -1365
	sw	a1, 16(sp)                      # 4-byte Folded Spill
	mv	s0, s4
	j	.LBB17_5
.LBB17_3:                               #   in Loop: Header=BB17_5 Depth=1
	mv	a0, s10
	call	_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_
.LBB17_4:                               #   in Loop: Header=BB17_5 Depth=1
	addi	a0, s10, 24
	addi	s2, s2, 24
	addi	s9, s9, 1
	mv	s0, s10
	beq	a0, s3, .LBB17_47
.LBB17_5:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB17_21 Depth 2
	mul	s5, s9, s6
	add	a1, s6, s5
	lw	a2, 16(sp)                      # 4-byte Folded Reload
	mulhu	a1, a1, a2
	srli	s11, a1, 4
	mv	s10, a0
	mv	s7, s11
	blez	s11, .LBB17_7
# %bb.6:                                #   in Loop: Header=BB17_5 Depth=1
	li	s7, 1
.LBB17_7:                               #   in Loop: Header=BB17_5 Depth=1
	lw	s1, 28(s0)
	lw	s8, 4(s4)
	mv	a2, s8
	bltu	s8, s1, .LBB17_9
# %bb.8:                                #   in Loop: Header=BB17_5 Depth=1
	mv	a2, s1
.LBB17_9:                               #   in Loop: Header=BB17_5 Depth=1
	beqz	a2, .LBB17_12
# %bb.10:                               #   in Loop: Header=BB17_5 Depth=1
	lw	a1, 0(s4)
	lw	a0, 0(s10)
	call	memcmp
	beqz	a0, .LBB17_12
# %bb.11:                               #   in Loop: Header=BB17_5 Depth=1
	bgez	a0, .LBB17_3
	j	.LBB17_13
.LBB17_12:                              #   in Loop: Header=BB17_5 Depth=1
	sub	a0, s1, s8
	bgez	a0, .LBB17_3
.LBB17_13:                              #   in Loop: Header=BB17_5 Depth=1
	addi	a0, sp, 28
	sw	a0, 20(sp)
	lw	a1, 0(s10)
	addi	s8, s0, 32
	beq	a1, s8, .LBB17_15
# %bb.14:                               #   in Loop: Header=BB17_5 Depth=1
	lw	a0, 0(s8)
	sw	a1, 20(sp)
	sw	a0, 28(sp)
	j	.LBB17_16
.LBB17_15:                              #   in Loop: Header=BB17_5 Depth=1
	addi	a2, s1, 1
	call	memcpy
	lw	s1, 28(s0)
.LBB17_16:                              #   in Loop: Header=BB17_5 Depth=1
	sw	s1, 24(sp)
	sw	s8, 0(s10)
	sw	zero, 28(s0)
	sub	a0, s10, s4
	sb	zero, 32(s0)
	blez	a0, .LBB17_32
# %bb.17:                               #   in Loop: Header=BB17_5 Depth=1
	add	s5, s5, s4
	mul	a0, s7, s6
	mul	a1, s11, s6
	sub	a0, a0, a1
	add	a0, a0, s5
	addi	s0, a0, 8
	mv	s5, s2
	mv	s7, s10
	j	.LBB17_21
.LBB17_18:                              #   in Loop: Header=BB17_21 Depth=2
	lbu	a1, 0(a1)
	sb	a1, 0(a0)
.LBB17_19:                              #   in Loop: Header=BB17_21 Depth=2
	lw	a0, -28(s11)
	lw	a1, -8(s11)
	sw	a0, -4(s11)
	add	a0, a0, a1
	sb	zero, 0(a0)
	lw	a0, -32(s11)
.LBB17_20:                              #   in Loop: Header=BB17_21 Depth=2
	addi	s7, s7, -24
	sw	zero, -28(s11)
	sb	zero, 0(a0)
	beq	s5, s0, .LBB17_32
.LBB17_21:                              #   Parent Loop BB17_5 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	mv	s11, s5
	lw	a0, -8(s5)
	addi	s5, s5, -24
	beq	s11, a0, .LBB17_25
# %bb.22:                               #   in Loop: Header=BB17_21 Depth=2
	lw	a1, -32(s11)
	beq	s5, a1, .LBB17_27
# %bb.23:                               #   in Loop: Header=BB17_21 Depth=2
	lw	a3, -28(s11)
	lw	a4, -24(s11)
	lw	a2, 0(s11)
	sw	a1, -8(s11)
	sw	a3, -4(s11)
	sw	a4, 0(s11)
	beqz	a0, .LBB17_30
# %bb.24:                               #   in Loop: Header=BB17_21 Depth=2
	sw	a0, -32(s11)
	sw	a2, -24(s11)
	j	.LBB17_20
.LBB17_25:                              #   in Loop: Header=BB17_21 Depth=2
	lw	a2, -32(s11)
	addi	a1, s11, -24
	beq	a1, a2, .LBB17_27
# %bb.26:                               #   in Loop: Header=BB17_21 Depth=2
	lw	a3, -28(s11)
	lw	a4, -24(s11)
	sw	a2, -8(s11)
	sw	a3, -4(s11)
	sw	a4, 0(a0)
	j	.LBB17_31
.LBB17_27:                              #   in Loop: Header=BB17_21 Depth=2
	lw	a2, -28(s11)
	beqz	a2, .LBB17_19
# %bb.28:                               #   in Loop: Header=BB17_21 Depth=2
	li	a3, 1
	beq	a2, a3, .LBB17_18
# %bb.29:                               #   in Loop: Header=BB17_21 Depth=2
	call	memcpy
	j	.LBB17_19
.LBB17_30:                              #   in Loop: Header=BB17_21 Depth=2
	addi	a1, s7, -16
.LBB17_31:                              #   in Loop: Header=BB17_21 Depth=2
	sw	a1, -32(s11)
	mv	a0, a1
	j	.LBB17_20
.LBB17_32:                              #   in Loop: Header=BB17_5 Depth=1
	lw	a0, 0(s4)
	lw	a1, 12(sp)                      # 4-byte Folded Reload
	beq	a0, a1, .LBB17_36
# %bb.33:                               #   in Loop: Header=BB17_5 Depth=1
	lw	a1, 20(sp)
	lw	a2, 24(sp)
	addi	s0, sp, 28
	beq	a1, s0, .LBB17_39
# %bb.34:                               #   in Loop: Header=BB17_5 Depth=1
	sw	a1, 0(s4)
	sw	a2, 4(s4)
	lw	a2, 28(sp)
	lw	a1, 8(s4)
	sw	a2, 8(s4)
	beqz	a0, .LBB17_38
# %bb.35:                               #   in Loop: Header=BB17_5 Depth=1
	sw	a0, 20(sp)
	sw	a1, 28(sp)
	mv	a1, a0
	j	.LBB17_45
.LBB17_36:                              #   in Loop: Header=BB17_5 Depth=1
	lw	a1, 20(sp)
	lw	a2, 24(sp)
	addi	s0, sp, 28
	beq	a1, s0, .LBB17_39
# %bb.37:                               #   in Loop: Header=BB17_5 Depth=1
	sw	a1, 0(s4)
	sw	a2, 4(s4)
	lw	a0, 28(sp)
	sw	a0, 8(s4)
.LBB17_38:                              #   in Loop: Header=BB17_5 Depth=1
	sw	s0, 20(sp)
	mv	a1, s0
	j	.LBB17_45
.LBB17_39:                              #   in Loop: Header=BB17_5 Depth=1
	mv	a1, s0
	addi	a3, sp, 20
	beq	a3, s4, .LBB17_45
# %bb.40:                               #   in Loop: Header=BB17_5 Depth=1
	beqz	a2, .LBB17_44
# %bb.41:                               #   in Loop: Header=BB17_5 Depth=1
	li	a1, 1
	bne	a2, a1, .LBB17_43
# %bb.42:                               #   in Loop: Header=BB17_5 Depth=1
	lbu	a1, 28(sp)
	sb	a1, 0(a0)
	j	.LBB17_44
.LBB17_43:                              #   in Loop: Header=BB17_5 Depth=1
	mv	a1, s0
	call	memcpy
.LBB17_44:                              #   in Loop: Header=BB17_5 Depth=1
	lw	a0, 24(sp)
	lw	a1, 0(s4)
	sw	a0, 4(s4)
	add	a0, a0, a1
	sb	zero, 0(a0)
	lw	a1, 20(sp)
.LBB17_45:                              #   in Loop: Header=BB17_5 Depth=1
	sw	zero, 24(sp)
	sb	zero, 0(a1)
	lw	a0, 20(sp)
	beq	a0, s0, .LBB17_4
# %bb.46:                               #   in Loop: Header=BB17_5 Depth=1
	call	_ZdlPv
	j	.LBB17_4
.LBB17_47:
	lw	ra, 92(sp)                      # 4-byte Folded Reload
	lw	s0, 88(sp)                      # 4-byte Folded Reload
	lw	s1, 84(sp)                      # 4-byte Folded Reload
	lw	s2, 80(sp)                      # 4-byte Folded Reload
	lw	s3, 76(sp)                      # 4-byte Folded Reload
	lw	s4, 72(sp)                      # 4-byte Folded Reload
	lw	s5, 68(sp)                      # 4-byte Folded Reload
	lw	s6, 64(sp)                      # 4-byte Folded Reload
	lw	s7, 60(sp)                      # 4-byte Folded Reload
	lw	s8, 56(sp)                      # 4-byte Folded Reload
	lw	s9, 52(sp)                      # 4-byte Folded Reload
	lw	s10, 48(sp)                     # 4-byte Folded Reload
	lw	s11, 44(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 96
.LBB17_48:
	ret
.Lfunc_end17:
	.size	_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_, .Lfunc_end17-_ZSt16__insertion_sortIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops15_Iter_less_iterEEvT_SF_T0_
	.cfi_endproc
                                        # -- End function
	.section	.text._ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_,"axG",@progbits,_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_,comdat
	.weak	_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_ # -- Begin function _ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_
	.p2align	1
	.type	_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_,@function
_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_: # @_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_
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
	sw	s5, 36(sp)                      # 4-byte Folded Spill
	sw	s6, 32(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	.cfi_offset s4, -24
	.cfi_offset s5, -28
	.cfi_offset s6, -32
	mv	s3, a0
	addi	s2, sp, 16
	sw	s2, 8(sp)
	lw	a1, 0(a0)
	addi	s0, a0, 8
	beq	a1, s0, .LBB18_2
# %bb.1:
	lw	a0, 8(s3)
	sw	a0, 16(sp)
	lw	s4, 4(s3)
	sw	a1, 8(sp)
	j	.LBB18_3
.LBB18_2:
	lw	s4, 4(s3)
	addi	a2, s4, 1
	mv	a0, s2
	call	memcpy
.LBB18_3:
	sw	s4, 12(sp)
	sw	s0, 0(s3)
	sw	zero, 4(s3)
	sb	zero, 8(s3)
	li	s5, 1
	j	.LBB18_7
.LBB18_4:                               #   in Loop: Header=BB18_7 Depth=1
	lbu	a1, 0(a1)
	sb	a1, 0(a0)
.LBB18_5:                               #   in Loop: Header=BB18_7 Depth=1
	lw	a0, -28(s0)
	lw	a1, -8(s0)
	sw	a0, -4(s0)
	add	a0, a0, a1
	sb	zero, 0(a0)
	lw	a0, -32(s0)
.LBB18_6:                               #   in Loop: Header=BB18_7 Depth=1
	sw	zero, -28(s0)
	sb	zero, 0(a0)
	lw	s4, 12(sp)
	addi	s3, s3, -24
	mv	s0, s6
.LBB18_7:                               # =>This Inner Loop Header: Depth=1
	lw	s1, -28(s0)
	mv	a2, s1
	bltu	s1, s4, .LBB18_9
# %bb.8:                                #   in Loop: Header=BB18_7 Depth=1
	mv	a2, s4
.LBB18_9:                               #   in Loop: Header=BB18_7 Depth=1
	beqz	a2, .LBB18_11
# %bb.10:                               #   in Loop: Header=BB18_7 Depth=1
	lw	a1, -32(s0)
	lw	a0, 8(sp)
	call	memcmp
	mv	a1, a0
	bnez	a0, .LBB18_12
.LBB18_11:                              #   in Loop: Header=BB18_7 Depth=1
	sub	a1, s4, s1
.LBB18_12:                              #   in Loop: Header=BB18_7 Depth=1
	lw	a0, -8(s0)
	bgez	a1, .LBB18_24
# %bb.13:                               #   in Loop: Header=BB18_7 Depth=1
	addi	s6, s0, -24
	beq	s0, a0, .LBB18_17
# %bb.14:                               #   in Loop: Header=BB18_7 Depth=1
	lw	a1, -32(s0)
	beq	s6, a1, .LBB18_19
# %bb.15:                               #   in Loop: Header=BB18_7 Depth=1
	lw	a3, -24(s0)
	lw	a2, 0(s0)
	sw	a1, -8(s0)
	sw	s1, -4(s0)
	sw	a3, 0(s0)
	beqz	a0, .LBB18_22
# %bb.16:                               #   in Loop: Header=BB18_7 Depth=1
	sw	a0, -32(s0)
	sw	a2, -24(s0)
	j	.LBB18_6
.LBB18_17:                              #   in Loop: Header=BB18_7 Depth=1
	lw	a2, -32(s0)
	addi	a1, s0, -24
	beq	a1, a2, .LBB18_19
# %bb.18:                               #   in Loop: Header=BB18_7 Depth=1
	lw	a0, -24(s0)
	sw	a2, -8(s0)
	sw	s1, -4(s0)
	sw	a0, 0(s0)
	j	.LBB18_23
.LBB18_19:                              #   in Loop: Header=BB18_7 Depth=1
	beqz	s1, .LBB18_5
# %bb.20:                               #   in Loop: Header=BB18_7 Depth=1
	beq	s1, s5, .LBB18_4
# %bb.21:                               #   in Loop: Header=BB18_7 Depth=1
	mv	a2, s1
	call	memcpy
	j	.LBB18_5
.LBB18_22:                              #   in Loop: Header=BB18_7 Depth=1
	addi	a1, s3, -16
.LBB18_23:                              #   in Loop: Header=BB18_7 Depth=1
	sw	a1, -32(s0)
	mv	a0, a1
	j	.LBB18_6
.LBB18_24:
	beq	s0, a0, .LBB18_28
# %bb.25:
	lw	a1, 8(sp)
	beq	a1, s2, .LBB18_31
# %bb.26:
	sw	a1, -8(s0)
	sw	s4, -4(s0)
	lw	a2, 16(sp)
	lw	a1, 0(s0)
	sw	a2, 0(s0)
	beqz	a0, .LBB18_30
# %bb.27:
	sw	a0, 8(sp)
	sw	a1, 16(sp)
	mv	a1, a0
	j	.LBB18_37
.LBB18_28:
	lw	a1, 8(sp)
	beq	a1, s2, .LBB18_31
# %bb.29:
	sw	a1, -8(s0)
	sw	s4, -4(s0)
	lw	a1, 16(sp)
	sw	a1, 0(a0)
.LBB18_30:
	sw	s2, 8(sp)
	mv	a1, s2
	j	.LBB18_37
.LBB18_31:
	addi	a2, s0, -8
	addi	a3, sp, 8
	mv	a1, s2
	beq	a2, a3, .LBB18_37
# %bb.32:
	beqz	s4, .LBB18_36
# %bb.33:
	li	a1, 1
	bne	s4, a1, .LBB18_35
# %bb.34:
	lbu	a1, 16(sp)
	sb	a1, 0(a0)
	j	.LBB18_36
.LBB18_35:
	mv	a1, s2
	mv	a2, s4
	call	memcpy
.LBB18_36:
	lw	a0, 12(sp)
	lw	a1, -8(s0)
	sw	a0, -4(s0)
	add	a0, a0, a1
	sb	zero, 0(a0)
	lw	a1, 8(sp)
.LBB18_37:
	sw	zero, 12(sp)
	sb	zero, 0(a1)
	lw	a0, 8(sp)
	beq	a0, s2, .LBB18_39
# %bb.38:
	call	_ZdlPv
.LBB18_39:
	lw	ra, 60(sp)                      # 4-byte Folded Reload
	lw	s0, 56(sp)                      # 4-byte Folded Reload
	lw	s1, 52(sp)                      # 4-byte Folded Reload
	lw	s2, 48(sp)                      # 4-byte Folded Reload
	lw	s3, 44(sp)                      # 4-byte Folded Reload
	lw	s4, 40(sp)                      # 4-byte Folded Reload
	lw	s5, 36(sp)                      # 4-byte Folded Reload
	lw	s6, 32(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 64
	ret
.Lfunc_end18:
	.size	_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_, .Lfunc_end18-_ZSt25__unguarded_linear_insertIN9__gnu_cxx17__normal_iteratorIPNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESt6vectorIS7_SaIS7_EEEENS0_5__ops14_Val_less_iterEEvT_T0_
	.cfi_endproc
                                        # -- End function
	.section	.text._ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_,"axG",@progbits,_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_,comdat
	.weak	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_ # -- Begin function _ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_
	.p2align	1
	.type	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_,@function
_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_: # @_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_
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
	sw	s5, 36(sp)                      # 4-byte Folded Spill
	sw	s6, 32(sp)                      # 4-byte Folded Spill
	sw	s7, 28(sp)                      # 4-byte Folded Spill
	sw	s8, 24(sp)                      # 4-byte Folded Spill
	sw	s9, 20(sp)                      # 4-byte Folded Spill
	sw	s10, 16(sp)                     # 4-byte Folded Spill
	sw	s11, 12(sp)                     # 4-byte Folded Spill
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
	.cfi_offset s10, -48
	.cfi_offset s11, -52
	mv	s2, a0
	lw	s6, 4(a0)
	lw	s7, 0(a0)
	sub	a0, s6, s7
	lui	a3, 524288
	addi	a3, a3, -8
	beq	a0, a3, .LBB19_28
# %bb.1:
	mv	s4, a2
	mv	s8, a1
	srai	a1, a0, 3
	lui	a0, 699051
	addi	a0, a0, -1365
	mul	a2, a1, a0
	seqz	a1, a2
	add	a1, a1, a2
	add	a2, a2, a1
	lui	a3, 21845
	addi	s5, a3, 1365
	mv	a3, a2
	bltu	a2, s5, .LBB19_3
# %bb.2:
	mv	a3, s5
.LBB19_3:
	bltu	a2, a1, .LBB19_5
# %bb.4:
	mv	s5, a3
.LBB19_5:
	sub	a1, s8, s7
	srai	a1, a1, 3
	mul	s9, a1, a0
	beqz	s5, .LBB19_7
# %bb.6:
	li	a0, 24
	mul	a0, s5, a0
	call	_Znwj
	mv	s3, a0
	j	.LBB19_8
.LBB19_7:
	li	s3, 0
.LBB19_8:
	li	a0, 24
	mul	a2, s9, a0
	lw	a1, 0(s4)
	add	a2, a2, s3
	addi	a0, a2, 8
	addi	s0, s4, 8
	sw	a0, 0(a2)
	beq	a1, s0, .LBB19_10
# %bb.9:
	lw	a3, 8(s4)
	lw	s1, 4(s4)
	sw	a1, 0(a2)
	sw	a3, 0(a0)
	j	.LBB19_11
.LBB19_10:
	lw	s1, 4(s4)
	addi	a2, s1, 1
	call	memcpy
.LBB19_11:
	li	a0, 24
	mul	a0, s9, a0
	add	a0, a0, s3
	sw	s1, 4(a0)
	sw	s0, 0(s4)
	sw	zero, 4(s4)
	sb	zero, 8(s4)
	mv	s4, s3
	beq	s7, s8, .LBB19_18
# %bb.12:
	li	s1, 0
	j	.LBB19_15
.LBB19_13:                              #   in Loop: Header=BB19_15 Depth=1
	lw	a0, 0(s4)
	lw	s10, 4(s0)
	sw	a1, 0(s9)
	sw	a0, 8(s9)
.LBB19_14:                              #   in Loop: Header=BB19_15 Depth=1
	sw	s10, 4(s9)
	sw	s4, 0(s0)
	sw	zero, 4(s0)
	addi	s1, s1, 24
	add	a0, s7, s1
	sb	zero, 0(s4)
	beq	a0, s8, .LBB19_17
.LBB19_15:                              # =>This Inner Loop Header: Depth=1
	add	s0, s7, s1
	lw	a1, 0(s0)
	add	s9, s3, s1
	addi	a0, s9, 8
	addi	s4, s0, 8
	sw	a0, 0(s9)
	bne	s4, a1, .LBB19_13
# %bb.16:                               #   in Loop: Header=BB19_15 Depth=1
	lw	s10, 4(s0)
	addi	a2, s10, 1
	call	memcpy
	j	.LBB19_14
.LBB19_17:
	add	s4, s3, s1
.LBB19_18:
	beq	s6, s8, .LBB19_27
# %bb.19:
	li	s1, 0
	j	.LBB19_22
.LBB19_20:                              #   in Loop: Header=BB19_22 Depth=1
	lw	a0, 0(s9)
	lw	s11, 4(s0)
	sw	a1, 24(s10)
	sw	a0, 32(s10)
.LBB19_21:                              #   in Loop: Header=BB19_22 Depth=1
	sw	s11, 28(s10)
	sw	s9, 0(s0)
	sw	zero, 4(s0)
	addi	s1, s1, 24
	add	a0, s8, s1
	sb	zero, 0(s9)
	beq	a0, s6, .LBB19_24
.LBB19_22:                              # =>This Inner Loop Header: Depth=1
	add	s0, s8, s1
	lw	a1, 0(s0)
	add	s10, s4, s1
	addi	a0, s10, 32
	addi	s9, s0, 8
	sw	a0, 24(s10)
	bne	s9, a1, .LBB19_20
# %bb.23:                               #   in Loop: Header=BB19_22 Depth=1
	lw	s11, 4(s0)
	addi	a2, s11, 1
	call	memcpy
	j	.LBB19_21
.LBB19_24:
	add	s1, s1, s4
	addi	s4, s1, 24
	beqz	s7, .LBB19_26
.LBB19_25:
	mv	a0, s7
	call	_ZdlPv
.LBB19_26:
	sw	s3, 0(s2)
	sw	s4, 4(s2)
	li	a0, 24
	mul	a0, s5, a0
	add	a0, a0, s3
	sw	a0, 8(s2)
	lw	ra, 60(sp)                      # 4-byte Folded Reload
	lw	s0, 56(sp)                      # 4-byte Folded Reload
	lw	s1, 52(sp)                      # 4-byte Folded Reload
	lw	s2, 48(sp)                      # 4-byte Folded Reload
	lw	s3, 44(sp)                      # 4-byte Folded Reload
	lw	s4, 40(sp)                      # 4-byte Folded Reload
	lw	s5, 36(sp)                      # 4-byte Folded Reload
	lw	s6, 32(sp)                      # 4-byte Folded Reload
	lw	s7, 28(sp)                      # 4-byte Folded Reload
	lw	s8, 24(sp)                      # 4-byte Folded Reload
	lw	s9, 20(sp)                      # 4-byte Folded Reload
	lw	s10, 16(sp)                     # 4-byte Folded Reload
	lw	s11, 12(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 64
	ret
.LBB19_27:
	addi	s4, s4, 24
	bnez	s7, .LBB19_25
	j	.LBB19_26
.LBB19_28:
	lui	a0, %hi(.L.str.102)
	addi	a0, a0, %lo(.L.str.102)
	call	_ZSt20__throw_length_errorPKc
.Lfunc_end19:
	.size	_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_, .Lfunc_end19-_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EE17_M_realloc_insertIJS5_EEEvN9__gnu_cxx17__normal_iteratorIPS5_S7_EEDpOT_
	.cfi_endproc
                                        # -- End function
	.text
	.p2align	1                               # -- Begin function _ZZ4mainEN3$_08__invokeEPKcPK4statiP3FTW
	.type	_ZZ4mainEN3$_08__invokeEPKcPK4statiP3FTW,@function
_ZZ4mainEN3$_08__invokeEPKcPK4statiP3FTW: # @"_ZZ4mainEN3$_08__invokeEPKcPK4statiP3FTW"
# %bb.0:
	tail	remove
.Lfunc_end20:
	.size	_ZZ4mainEN3$_08__invokeEPKcPK4statiP3FTW, .Lfunc_end20-_ZZ4mainEN3$_08__invokeEPKcPK4statiP3FTW
                                        # -- End function
	.p2align	1                               # -- Begin function _GLOBAL__sub_I_patterns.cpp
	.type	_GLOBAL__sub_I_patterns.cpp,@function
_GLOBAL__sub_I_patterns.cpp:            # @_GLOBAL__sub_I_patterns.cpp
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	lui	a0, %hi(_ZL4seenB5cxx11)
	sw	zero, %lo(_ZL4seenB5cxx11)(a0)
	addi	a1, a0, %lo(_ZL4seenB5cxx11)
	sw	zero, 4(a1)
	sw	zero, 8(a1)
	lui	a0, %hi(_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev)
	addi	a0, a0, %lo(_ZNSt6vectorINSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEESaIS5_EED2Ev)
	lui	a2, %hi(__dso_handle)
	addi	s0, a2, %lo(__dso_handle)
	mv	a2, s0
	call	__cxa_atexit
	lui	a0, %hi(_ZL3topB5cxx11)
	addi	a1, a0, %lo(_ZL3topB5cxx11)
	addi	a2, a1, 8
	sw	a2, %lo(_ZL3topB5cxx11)(a0)
	sw	zero, 4(a1)
	lui	a0, %hi(_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev)
	addi	a0, a0, %lo(_ZNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEED2Ev)
	sb	zero, 8(a1)
	mv	a2, s0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	tail	__cxa_atexit
.Lfunc_end21:
	.size	_GLOBAL__sub_I_patterns.cpp, .Lfunc_end21-_GLOBAL__sub_I_patterns.cpp
	.cfi_endproc
                                        # -- End function
	.type	_ZL4seenB5cxx11,@object         # @_ZL4seenB5cxx11
	.local	_ZL4seenB5cxx11
	.comm	_ZL4seenB5cxx11,12,4
	.hidden	__dso_handle
	.type	_ZL3topB5cxx11,@object          # @_ZL3topB5cxx11
	.local	_ZL3topB5cxx11
	.comm	_ZL3topB5cxx11,24,4
	.type	.L__const.main.folder,@object   # @__const.main.folder
	.section	.rodata.str1.1,"aMS",@progbits,1
.L__const.main.folder:
	.asciz	"/tmp/lasm-patternsXXXXXX"
	.size	.L__const.main.folder, 25

	.type	.L.str,@object                  # @.str
.L.str:
	.asciz	"a"
	.size	.L.str, 2

	.type	.L.str.2,@object                # @.str.2
.L.str.2:
	.asciz	"a/x"
	.size	.L.str.2, 4

	.type	.L.str.3,@object                # @.str.3
.L.str.3:
	.asciz	"a/x/y"
	.size	.L.str.3, 6

	.type	.L.str.4,@object                # @.str.4
.L.str.4:
	.asciz	"b"
	.size	.L.str.4, 2

	.type	.L.str.5,@object                # @.str.5
.L.str.5:
	.asciz	".hid"
	.size	.L.str.5, 5

	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"a/f1"
	.size	.L.str.6, 5

	.type	.L.str.7,@object                # @.str.7
.L.str.7:
	.asciz	"a/f2.c"
	.size	.L.str.7, 7

	.type	.L.str.8,@object                # @.str.8
.L.str.8:
	.asciz	"a/x/f1"
	.size	.L.str.8, 7

	.type	.L.str.9,@object                # @.str.9
.L.str.9:
	.asciz	"a/x/y/z"
	.size	.L.str.9, 8

	.type	.L.str.10,@object               # @.str.10
.L.str.10:
	.asciz	"b/f1"
	.size	.L.str.10, 5

	.type	.L.str.11,@object               # @.str.11
.L.str.11:
	.asciz	".dot"
	.size	.L.str.11, 5

	.type	.L.str.12,@object               # @.str.12
.L.str.12:
	.asciz	"c.c"
	.size	.L.str.12, 4

	.type	.L.str.13,@object               # @.str.13
.L.str.13:
	.asciz	"d.c"
	.size	.L.str.13, 4

	.type	.L.str.14,@object               # @.str.14
.L.str.14:
	.asciz	"q s"
	.size	.L.str.14, 4

	.type	.L.str.15,@object               # @.str.15
.L.str.15:
	.asciz	"[x]"
	.size	.L.str.15, 4

	.type	.L.str.17,@object               # @.str.17
.L.str.17:
	.asciz	"la"
	.size	.L.str.17, 3

	.type	.L.str.18,@object               # @.str.18
.L.str.18:
	.asciz	"nowhere"
	.size	.L.str.18, 8

	.type	.L.str.19,@object               # @.str.19
.L.str.19:
	.asciz	"dang"
	.size	.L.str.19, 5

	.type	.L.str.20,@object               # @.str.20
.L.str.20:
	.asciz	"w"
	.size	.L.str.20, 2

	.type	.L.str.21,@object               # @.str.21
.L.str.21:
	.asciz	"int main;\n"
	.size	.L.str.21, 11

	.type	.L.str.22,@object               # @.str.22
.L.str.22:
	.asciz	"*"
	.size	.L.str.22, 2

	.type	.L.str.23,@object               # @.str.23
.L.str.23:
	.asciz	".*"
	.size	.L.str.23, 3

	.type	.L.str.24,@object               # @.str.24
.L.str.24:
	.asciz	"*/f?"
	.size	.L.str.24, 5

	.type	.L.str.25,@object               # @.str.25
.L.str.25:
	.asciz	"*/*/"
	.size	.L.str.25, 5

	.type	.L.str.26,@object               # @.str.26
.L.str.26:
	.asciz	"[a-c]*.c"
	.size	.L.str.26, 9

	.type	.L.str.27,@object               # @.str.27
.L.str.27:
	.asciz	"{d,c}.c"
	.size	.L.str.27, 8

	.type	.L.str.28,@object               # @.str.28
.L.str.28:
	.asciz	"{a,b}/{f1,x/*}"
	.size	.L.str.28, 15

	.type	.L.str.29,@object               # @.str.29
.L.str.29:
	.asciz	"none*"
	.size	.L.str.29, 6

	.type	.L.str.30,@object               # @.str.30
.L.str.30:
	.asciz	"none"
	.size	.L.str.30, 5

	.type	.L.str.31,@object               # @.str.31
.L.str.31:
	.asciz	"\\[x\\]"
	.size	.L.str.31, 6

	.type	.L.str.32,@object               # @.str.32
.L.str.32:
	.asciz	"./a/../b/*"
	.size	.L.str.32, 11

	.type	.L.str.33,@object               # @.str.33
.L.str.33:
	.asciz	"HOME"
	.size	.L.str.33, 5

	.type	.L.str.34,@object               # @.str.34
.L.str.34:
	.asciz	"/tmp/home"
	.size	.L.str.34, 10

	.type	.L.str.35,@object               # @.str.35
.L.str.35:
	.asciz	"~/nothing"
	.size	.L.str.35, 10

	.type	.L.str.36,@object               # @.str.36
.L.str.36:
	.asciz	"*.c"
	.size	.L.str.36, 4

	.type	.L.str.37,@object               # @.str.37
.L.str.37:
	.asciz	"b/*"
	.size	.L.str.37, 4

	.type	.L.str.38,@object               # @.str.38
.L.str.38:
	.asciz	"append %d %d %s %s\n"
	.size	.L.str.38, 20

	.type	.L.str.39,@object               # @.str.39
.L.str.39:
	.asciz	"X"
	.size	.L.str.39, 2

	.type	.L.str.40,@object               # @.str.40
.L.str.40:
	.asciz	"one two"
	.size	.L.str.40, 8

	.type	.L.str.41,@object               # @.str.41
.L.str.41:
	.asciz	"NO"
	.size	.L.str.41, 3

	.type	.L.str.42,@object               # @.str.42
.L.str.42:
	.asciz	"a 'b c' \"$X\" $X"
	.size	.L.str.42, 16

	.type	.L.str.43,@object               # @.str.43
.L.str.43:
	.asciz	"*.c \"*.c\""
	.size	.L.str.43, 10

	.type	.L.str.44,@object               # @.str.44
.L.str.44:
	.asciz	"~/bin ${NO:-other} ${X%% *} ${#X} $((2 * (3 + 4)))"
	.size	.L.str.44, 51

	.type	.L.str.45,@object               # @.str.45
.L.str.45:
	.asciz	"$(echo from; echo shell) `echo old`"
	.size	.L.str.45, 36

	.type	.L.str.46,@object               # @.str.46
.L.str.46:
	.asciz	"$(echo no)"
	.size	.L.str.46, 11

	.type	.L.str.47,@object               # @.str.47
.L.str.47:
	.asciz	"$NO"
	.size	.L.str.47, 4

	.type	.L.str.48,@object               # @.str.48
.L.str.48:
	.asciz	"a | b"
	.size	.L.str.48, 6

	.type	.L.str.49,@object               # @.str.49
.L.str.49:
	.asciz	"'open"
	.size	.L.str.49, 6

	.type	.L.str.50,@object               # @.str.50
.L.str.50:
	.zero	1
	.size	.L.str.50, 1

	.type	.L.str.51,@object               # @.str.51
.L.str.51:
	.asciz	"../.."
	.size	.L.str.51, 6

	.type	.L.str.52,@object               # @.str.52
.L.str.52:
	.asciz	"a/x/up"
	.size	.L.str.52, 7

	.type	.L.str.53,@object               # @.str.53
.L.str.53:
	.asciz	"nftw"
	.size	.L.str.53, 5

	.type	.L.str.54,@object               # @.str.54
.L.str.54:
	.asciz	"depth"
	.size	.L.str.54, 6

	.type	.L.str.55,@object               # @.str.55
.L.str.55:
	.asciz	"./a/"
	.size	.L.str.55, 5

	.type	.L.str.56,@object               # @.str.56
.L.str.56:
	.asciz	"moves"
	.size	.L.str.56, 6

	.type	.L.str.57,@object               # @.str.57
.L.str.57:
	.asciz	"follows"
	.size	.L.str.57, 8

	.type	.L.str.58,@object               # @.str.58
.L.str.58:
	.asciz	"skips"
	.size	.L.str.58, 6

	.type	.L.str.59,@object               # @.str.59
.L.str.59:
	.asciz	"ftw"
	.size	.L.str.59, 4

	.type	.L.str.60,@object               # @.str.60
.L.str.60:
	.asciz	"through links"
	.size	.L.str.60, 14

	.type	.L.str.61,@object               # @.str.61
.L.str.61:
	.asciz	"stops"
	.size	.L.str.61, 6

	.type	.L.str.62,@object               # @.str.62
.L.str.62:
	.asciz	"missing"
	.size	.L.str.62, 8

	.type	.L.str.63,@object               # @.str.63
.L.str.63:
	.asciz	"nothing"
	.size	.L.str.63, 8

	.type	.L.str.64,@object               # @.str.64
.L.str.64:
	.asciz	"/"
	.size	.L.str.64, 2

	.type	.L.str.65,@object               # @.str.65
.L.str.65:
	.asciz	"%d\n"
	.size	.L.str.65, 4

	.type	.L.str.66,@object               # @.str.66
.L.str.66:
	.asciz	"removed %d\n"
	.size	.L.str.66, 12

	.type	.L.str.67,@object               # @.str.67
.L.str.67:
	.asciz	"UTF-8"
	.size	.L.str.67, 6

	.type	.L.str.68,@object               # @.str.68
.L.str.68:
	.asciz	"ISO-8859-1"
	.size	.L.str.68, 11

	.type	.L.str.69,@object               # @.str.69
.L.str.69:
	.asciz	"caf\351"
	.size	.L.str.69, 5

	.type	.L.str.70,@object               # @.str.70
.L.str.70:
	.asciz	"latin1"
	.size	.L.str.70, 7

	.type	.L.str.71,@object               # @.str.71
.L.str.71:
	.asciz	"caf\303\251"
	.size	.L.str.71, 6

	.type	.L.str.72,@object               # @.str.72
.L.str.72:
	.asciz	"UTF-16"
	.size	.L.str.72, 7

	.type	.L.str.73,@object               # @.str.73
.L.str.73:
	.asciz	"a\360\237\230\200"
	.size	.L.str.73, 6

	.type	.L.str.74,@object               # @.str.74
	.section	.rodata,"a",@progbits
.L.str.74:
	.asciz	"\376\377\000a\330=\336\000"
	.size	.L.str.74, 9

	.type	.L.str.75,@object               # @.str.75
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.75:
	.asciz	"UTF-32LE"
	.size	.L.str.75, 9

	.type	.L.str.76,@object               # @.str.76
.L.str.76:
	.asciz	"\342\202\254"
	.size	.L.str.76, 4

	.type	.L.str.77,@object               # @.str.77
.L.str.77:
	.asciz	"CP1251"
	.size	.L.str.77, 7

	.type	.L.str.78,@object               # @.str.78
.L.str.78:
	.asciz	"\320\237\321\200\320\270"
	.size	.L.str.78, 7

	.type	.L.str.79,@object               # @.str.79
.L.str.79:
	.asciz	"KOI8-R"
	.size	.L.str.79, 7

	.type	.L.str.80,@object               # @.str.80
.L.str.80:
	.asciz	"\360\322\311"
	.size	.L.str.80, 4

	.type	.L.str.81,@object               # @.str.81
.L.str.81:
	.asciz	"ASCII"
	.size	.L.str.81, 6

	.type	.L.str.82,@object               # @.str.82
.L.str.82:
	.asciz	"caf\303\251!"
	.size	.L.str.82, 7

	.type	.L.str.83,@object               # @.str.83
.L.str.83:
	.asciz	"ASCII//TRANSLIT"
	.size	.L.str.83, 16

	.type	.L.str.84,@object               # @.str.84
.L.str.84:
	.asciz	"\342\200\234x\342\200\235 \342\202\254 \344\270\200"
	.size	.L.str.84, 16

	.type	.L.str.85,@object               # @.str.85
.L.str.85:
	.asciz	"ASCII//IGNORE"
	.size	.L.str.85, 14

	.type	.L.str.86,@object               # @.str.86
.L.str.86:
	.asciz	"a\344\270\200z"
	.size	.L.str.86, 6

	.type	.L.str.87,@object               # @.str.87
.L.str.87:
	.asciz	"UTF-16LE"
	.size	.L.str.87, 9

	.type	.L.str.88,@object               # @.str.88
.L.str.88:
	.asciz	"a\342\202"
	.size	.L.str.88, 4

	.type	.L.str.89,@object               # @.str.89
.L.str.89:
	.asciz	"a\377"
	.size	.L.str.89, 3

	.type	.L.str.90,@object               # @.str.90
.L.str.90:
	.asciz	"abcdef"
	.size	.L.str.90, 7

	.type	.L.str.91,@object               # @.str.91
.L.str.91:
	.asciz	"WCHAR_T"
	.size	.L.str.91, 8

	.type	.L.str.92,@object               # @.str.92
.L.str.92:
	.asciz	"WINDOWS-1252"
	.size	.L.str.92, 13

	.type	.L.str.93,@object               # @.str.93
.L.str.93:
	.asciz	"\200"
	.size	.L.str.93, 2

	.type	.L.str.94,@object               # @.str.94
.L.str.94:
	.asciz	"C.UTF-8"
	.size	.L.str.94, 8

	.type	.L.str.95,@object               # @.str.95
.L.str.95:
	.asciz	"%s %d:"
	.size	.L.str.95, 7

	.type	.L.str.96,@object               # @.str.96
.L.str.96:
	.asciz	" %s"
	.size	.L.str.96, 4

	.type	.L.str.98,@object               # @.str.98
.L.str.98:
	.asciz	" [%s]"
	.size	.L.str.98, 6

	.type	.L.str.99,@object               # @.str.99
.L.str.99:
	.asciz	"%s %d\n"
	.size	.L.str.99, 7

	.type	.L.str.100,@object              # @.str.100
.L.str.100:
	.asciz	"  %s\n"
	.size	.L.str.100, 6

	.type	.L.str.101,@object              # @.str.101
.L.str.101:
	.asciz	"%s kind %d base %d level %d folder %d in %s"
	.size	.L.str.101, 44

	.type	.L.str.102,@object              # @.str.102
.L.str.102:
	.asciz	"vector::_M_realloc_insert"
	.size	.L.str.102, 26

	.type	.L.str.103,@object              # @.str.103
.L.str.103:
	.asciz	"basic_string: construction from null is not valid"
	.size	.L.str.103, 50

	.type	.L.str.104,@object              # @.str.104
.L.str.104:
	.asciz	"x"
	.size	.L.str.104, 2

	.type	.L.str.105,@object              # @.str.105
.L.str.105:
	.asciz	" "
	.size	.L.str.105, 2

	.type	.L.str.108,@object              # @.str.108
.L.str.108:
	.asciz	"basic_string::append"
	.size	.L.str.108, 21

	.type	.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits,@object # @__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits
.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits:
	.asciz	"00010203040506070809101112131415161718192021222324252627282930313233343536373839404142434445464748495051525354555657585960616263646566676869707172737475767778798081828384858687888990919293949596979899"
	.size	.L__const._ZNSt8__detail18__to_chars_10_implIjEEvPcjT_.__digits, 201

	.type	.L.str.109,@object              # @.str.109
.L.str.109:
	.asciz	"%s>%s"
	.size	.L.str.109, 6

	.type	.L.str.110,@object              # @.str.110
.L.str.110:
	.asciz	" %s\n"
	.size	.L.str.110, 5

	.type	.L.str.111,@object              # @.str.111
.L.str.111:
	.asciz	" %d %s left %d:"
	.size	.L.str.111, 16

	.type	.L.str.112,@object              # @.str.112
.L.str.112:
	.asciz	"-"
	.size	.L.str.112, 2

	.type	.L.str.113,@object              # @.str.113
.L.str.113:
	.asciz	" %02x"
	.size	.L.str.113, 6

	.type	.L.str.114,@object              # @.str.114
.L.str.114:
	.asciz	"lasm"
	.size	.L.str.114, 5

	.type	.L.str.115,@object              # @.str.115
.L.str.115:
	.asciz	"hello %d"
	.size	.L.str.115, 9

	.type	.L.str.116,@object              # @.str.116
.L.str.116:
	.asciz	"mask %d\n"
	.size	.L.str.116, 9

	.type	.L.str.117,@object              # @.str.117
.L.str.117:
	.asciz	"not this"
	.size	.L.str.117, 9

	.type	.L.str.118,@object              # @.str.118
.L.str.118:
	.asciz	"why: %m"
	.size	.L.str.118, 8

	.type	.L.str.119,@object              # @.str.119
.L.str.119:
	.asciz	"%s"
	.size	.L.str.119, 3

	.section	.init_array,"aw",@init_array
	.p2align	2, 0x0
	.word	_GLOBAL__sub_I_patterns.cpp
	.hidden	DW.ref.__gxx_personality_v0
	.weak	DW.ref.__gxx_personality_v0
	.section	.data.DW.ref.__gxx_personality_v0,"awG",@progbits,DW.ref.__gxx_personality_v0,comdat
	.p2align	2, 0x0
	.type	DW.ref.__gxx_personality_v0,@object
	.size	DW.ref.__gxx_personality_v0, 4
DW.ref.__gxx_personality_v0:
	.word	__gxx_personality_v0
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym _ZL4tellPKcPK4statiP3FTW
	.addrsig_sym _ZL4skipPKcPK4statiP3FTW
	.addrsig_sym _ZL5olderPKcPK4stati
	.addrsig_sym _ZL5stopsPKcPK4stati
	.addrsig_sym __gxx_personality_v0
	.addrsig_sym _ZZ4mainEN3$_08__invokeEPKcPK4statiP3FTW
	.addrsig_sym _GLOBAL__sub_I_patterns.cpp
	.addrsig_sym _Unwind_Resume
	.addrsig_sym _ZL4seenB5cxx11
	.addrsig_sym __dso_handle
	.addrsig_sym _ZL3topB5cxx11
