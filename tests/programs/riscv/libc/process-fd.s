# exit: 21
	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"process.c"
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -1280
	sw	ra, 1276(sp)                    # 4-byte Folded Spill
	sw	s0, 1272(sp)                    # 4-byte Folded Spill
	sw	s1, 1268(sp)                    # 4-byte Folded Spill
	sw	s2, 1264(sp)                    # 4-byte Folded Spill
	sw	s3, 1260(sp)                    # 4-byte Folded Spill
	sw	s4, 1256(sp)                    # 4-byte Folded Spill
	sw	s5, 1252(sp)                    # 4-byte Folded Spill
	sw	s6, 1248(sp)                    # 4-byte Folded Spill
	li	a2, 2
	blt	a0, a2, .LBB0_2
# %bb.1:
	mv	s3, a1
	mv	s6, a0
	lw	a0, 4(a1)
	lui	a1, %hi(.L.str)
	addi	a1, a1, %lo(.L.str)
	call	strcmp
	bnez	a0, .LBB0_2
	j	.LBB0_138
.LBB0_2:
	lui	a0, %hi(.L__const.main.words)
	lw	a1, %lo(.L__const.main.words)(a0)
	addi	a0, a0, %lo(.L__const.main.words)
	lw	a2, 12(a0)
	lw	a3, 8(a0)
	lw	a0, 4(a0)
	sw	a1, 976(sp)
	sw	a2, 988(sp)
	sw	a3, 984(sp)
	sw	a0, 980(sp)
	sw	zero, 972(sp)
	lui	a0, %hi(.L.str.2)
	addi	a0, a0, %lo(.L.str.2)
	sw	a0, 960(sp)
	lui	a0, %hi(.L.str.5)
	addi	a0, a0, %lo(.L.str.5)
	sw	a0, 964(sp)
	sw	zero, 968(sp)
	lui	a0, %hi(environ)
	addi	a1, sp, 972
	sw	a1, %lo(environ)(a0)
	lui	a0, %hi(.L.str.6)
	addi	a0, a0, %lo(.L.str.6)
	lui	a1, %hi(.L.str.7)
	addi	a1, a1, %lo(.L.str.7)
	li	a2, 1
	call	setenv
	lui	a0, %hi(.L.str.8)
	addi	s2, a0, %lo(.L.str.8)
	li	a1, 493
	mv	a0, s2
	call	mkdir
	lui	a0, %hi(.L.str.9)
	addi	s1, a0, %lo(.L.str.9)
	mv	a0, s1
	mv	a1, s2
	call	fopen
	mv	s0, a0
	lui	a0, %hi(.L.str.10)
	addi	a0, a0, %lo(.L.str.10)
	li	a1, 21
	li	a2, 1
	mv	a3, s0
	call	fwrite
	mv	a0, s0
	call	fclose
	li	a1, 493
	mv	a0, s1
	call	chmod
	lui	a0, %hi(.L.str.11)
	addi	s0, a0, %lo(.L.str.11)
	mv	a0, s0
	mv	a1, s2
	call	fopen
	mv	s1, a0
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	li	a1, 46
	li	a2, 1
	mv	a3, s1
	call	fwrite
	mv	a0, s1
	call	fclose
	li	a1, 493
	mv	a0, s0
	call	chmod
	lui	a0, %hi(.L.str.13)
	addi	s0, a0, %lo(.L.str.13)
	mv	a0, s0
	mv	a1, s2
	call	fopen
	mv	s1, a0
	lui	a0, %hi(.L.str.14)
	addi	a0, a0, %lo(.L.str.14)
	li	a1, 2
	li	a2, 1
	mv	a3, s1
	call	fwrite
	mv	a0, s1
	call	fclose
	li	a1, 420
	mv	a0, s0
	call	chmod
	lui	a0, %hi(.L.str.15)
	addi	s0, a0, %lo(.L.str.15)
	mv	a0, s0
	mv	a1, s2
	call	fopen
	mv	s1, a0
	lui	a0, %hi(.L.str.16)
	addi	a0, a0, %lo(.L.str.16)
	li	a1, 11
	li	a2, 1
	mv	a3, s1
	call	fwrite
	mv	a0, s1
	call	fclose
	li	a1, 493
	mv	a0, s0
	call	chmod
	lui	a0, %hi(.L.str.17)
	addi	s0, a0, %lo(.L.str.17)
	mv	a0, s0
	mv	a1, s2
	call	fopen
	mv	s1, a0
	lui	a0, %hi(.L.str.18)
	addi	a0, a0, %lo(.L.str.18)
	li	a1, 20
	li	a2, 1
	mv	a3, s1
	call	fwrite
	mv	a0, s1
	call	fclose
	li	a1, 493
	mv	a0, s0
	call	chmod
	sw	zero, 192(sp)
	li	a0, 0
	call	fflush
	call	fork
	bnez	a0, .LBB0_3
	j	.LBB0_163
.LBB0_3:
	addi	a1, sp, 192
	li	a2, 0
	call	waitpid
	lw	a0, 192(sp)
	andi	a2, a0, 127
	beqz	a2, .LBB0_5
# %bb.4:
	lui	a0, %hi(.L.str.119)
	addi	a0, a0, %lo(.L.str.119)
	j	.LBB0_6
.LBB0_5:
	slli	a0, a0, 16
	srli	a2, a0, 24
	lui	a0, %hi(.L.str.118)
	addi	a0, a0, %lo(.L.str.118)
.LBB0_6:
	lui	a1, %hi(.L.str.20)
	addi	a1, a1, %lo(.L.str.20)
	call	printf
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	sw	zero, 192(sp)
	li	a0, 0
	call	fflush
	call	fork
	bnez	a0, .LBB0_7
	j	.LBB0_164
.LBB0_7:
	addi	a1, sp, 192
	li	a2, 0
	call	waitpid
	lw	a0, 192(sp)
	andi	a2, a0, 127
	beqz	a2, .LBB0_9
# %bb.8:
	lui	a0, %hi(.L.str.119)
	addi	a0, a0, %lo(.L.str.119)
	j	.LBB0_10
.LBB0_9:
	slli	a0, a0, 16
	srli	a2, a0, 24
	lui	a0, %hi(.L.str.118)
	addi	a0, a0, %lo(.L.str.118)
.LBB0_10:
	lui	a1, %hi(.L.str.21)
	addi	a1, a1, %lo(.L.str.21)
	call	printf
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	sw	zero, 192(sp)
	li	a0, 0
	call	fflush
	call	fork
	bnez	a0, .LBB0_11
	j	.LBB0_165
.LBB0_11:
	addi	a1, sp, 192
	li	a2, 0
	call	waitpid
	lw	a0, 192(sp)
	andi	a2, a0, 127
	beqz	a2, .LBB0_13
# %bb.12:
	lui	a0, %hi(.L.str.119)
	addi	a0, a0, %lo(.L.str.119)
	j	.LBB0_14
.LBB0_13:
	slli	a0, a0, 16
	srli	a2, a0, 24
	lui	a0, %hi(.L.str.118)
	addi	a0, a0, %lo(.L.str.118)
.LBB0_14:
	lui	a1, %hi(.L.str.22)
	addi	a1, a1, %lo(.L.str.22)
	call	printf
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	sw	zero, 192(sp)
	li	a0, 0
	call	fflush
	call	fork
	bnez	a0, .LBB0_15
	j	.LBB0_166
.LBB0_15:
	addi	a1, sp, 192
	li	a2, 0
	call	waitpid
	lw	a0, 192(sp)
	andi	a2, a0, 127
	beqz	a2, .LBB0_17
# %bb.16:
	lui	a0, %hi(.L.str.119)
	addi	a0, a0, %lo(.L.str.119)
	j	.LBB0_18
.LBB0_17:
	slli	a0, a0, 16
	srli	a2, a0, 24
	lui	a0, %hi(.L.str.118)
	addi	a0, a0, %lo(.L.str.118)
.LBB0_18:
	lui	a1, %hi(.L.str.26)
	addi	a1, a1, %lo(.L.str.26)
	call	printf
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	sw	zero, 192(sp)
	li	a0, 0
	call	fflush
	call	fork
	bnez	a0, .LBB0_19
	j	.LBB0_167
.LBB0_19:
	addi	a1, sp, 192
	li	a2, 0
	call	waitpid
	lw	a0, 192(sp)
	andi	a2, a0, 127
	beqz	a2, .LBB0_21
# %bb.20:
	lui	a0, %hi(.L.str.119)
	addi	a0, a0, %lo(.L.str.119)
	j	.LBB0_22
.LBB0_21:
	slli	a0, a0, 16
	srli	a2, a0, 24
	lui	a0, %hi(.L.str.118)
	addi	a0, a0, %lo(.L.str.118)
.LBB0_22:
	lui	a1, %hi(.L.str.28)
	addi	a1, a1, %lo(.L.str.28)
	call	printf
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	sw	zero, 192(sp)
	li	a0, 0
	call	fflush
	call	fork
	bnez	a0, .LBB0_23
	j	.LBB0_168
.LBB0_23:
	addi	a1, sp, 192
	li	a2, 0
	call	waitpid
	lw	a0, 192(sp)
	andi	a2, a0, 127
	beqz	a2, .LBB0_25
# %bb.24:
	lui	a0, %hi(.L.str.119)
	addi	a0, a0, %lo(.L.str.119)
	j	.LBB0_26
.LBB0_25:
	slli	a0, a0, 16
	srli	a2, a0, 24
	lui	a0, %hi(.L.str.118)
	addi	a0, a0, %lo(.L.str.118)
.LBB0_26:
	lui	a1, %hi(.L.str.33)
	addi	a1, a1, %lo(.L.str.33)
	call	printf
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	sw	zero, 192(sp)
	li	a0, 0
	call	fflush
	call	fork
	bnez	a0, .LBB0_27
	j	.LBB0_169
.LBB0_27:
	addi	a1, sp, 192
	li	a2, 0
	call	waitpid
	lw	a0, 192(sp)
	andi	a2, a0, 127
	beqz	a2, .LBB0_29
# %bb.28:
	lui	a0, %hi(.L.str.119)
	addi	a0, a0, %lo(.L.str.119)
	j	.LBB0_30
.LBB0_29:
	slli	a0, a0, 16
	srli	a2, a0, 24
	lui	a0, %hi(.L.str.118)
	addi	a0, a0, %lo(.L.str.118)
.LBB0_30:
	lui	a1, %hi(.L.str.36)
	addi	a1, a1, %lo(.L.str.36)
	call	printf
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	sw	zero, 192(sp)
	li	a0, 0
	call	fflush
	call	fork
	bnez	a0, .LBB0_31
	j	.LBB0_170
.LBB0_31:
	addi	a1, sp, 192
	li	a2, 0
	call	waitpid
	lw	a0, 192(sp)
	andi	a2, a0, 127
	beqz	a2, .LBB0_33
# %bb.32:
	lui	a0, %hi(.L.str.119)
	addi	a0, a0, %lo(.L.str.119)
	j	.LBB0_34
.LBB0_33:
	slli	a0, a0, 16
	srli	a2, a0, 24
	lui	a0, %hi(.L.str.118)
	addi	a0, a0, %lo(.L.str.118)
.LBB0_34:
	lui	a1, %hi(.L.str.38)
	addi	a1, a1, %lo(.L.str.38)
	call	printf
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	sw	zero, 192(sp)
	li	a0, 0
	call	fflush
	call	fork
	bnez	a0, .LBB0_35
	j	.LBB0_171
.LBB0_35:
	addi	a1, sp, 192
	li	a2, 0
	call	waitpid
	lw	a0, 192(sp)
	andi	a2, a0, 127
	beqz	a2, .LBB0_37
# %bb.36:
	lui	a0, %hi(.L.str.119)
	addi	a0, a0, %lo(.L.str.119)
	j	.LBB0_38
.LBB0_37:
	slli	a0, a0, 16
	srli	a2, a0, 24
	lui	a0, %hi(.L.str.118)
	addi	a0, a0, %lo(.L.str.118)
.LBB0_38:
	lui	a1, %hi(.L.str.41)
	addi	a1, a1, %lo(.L.str.41)
	call	printf
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	sw	zero, 192(sp)
	li	a0, 0
	call	fflush
	call	fork
	bnez	a0, .LBB0_39
	j	.LBB0_172
.LBB0_39:
	addi	a1, sp, 192
	li	a2, 0
	call	waitpid
	lw	a0, 192(sp)
	andi	a2, a0, 127
	beqz	a2, .LBB0_41
# %bb.40:
	lui	a0, %hi(.L.str.119)
	addi	a0, a0, %lo(.L.str.119)
	j	.LBB0_42
.LBB0_41:
	slli	a0, a0, 16
	srli	a2, a0, 24
	lui	a0, %hi(.L.str.118)
	addi	a0, a0, %lo(.L.str.118)
.LBB0_42:
	lui	a1, %hi(.L.str.42)
	addi	a1, a1, %lo(.L.str.42)
	call	printf
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	sw	zero, 192(sp)
	li	a0, 0
	call	fflush
	call	fork
	bnez	a0, .LBB0_43
	j	.LBB0_173
.LBB0_43:
	addi	a1, sp, 192
	li	a2, 0
	call	waitpid
	lw	a0, 192(sp)
	andi	a2, a0, 127
	beqz	a2, .LBB0_45
# %bb.44:
	lui	a0, %hi(.L.str.119)
	addi	a0, a0, %lo(.L.str.119)
	j	.LBB0_46
.LBB0_45:
	slli	a0, a0, 16
	srli	a2, a0, 24
	lui	a0, %hi(.L.str.118)
	addi	a0, a0, %lo(.L.str.118)
.LBB0_46:
	lui	a1, %hi(.L.str.43)
	addi	a1, a1, %lo(.L.str.43)
	call	printf
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	sw	zero, 192(sp)
	li	a0, 0
	call	fflush
	call	fork
	bnez	a0, .LBB0_47
	j	.LBB0_174
.LBB0_47:
	addi	a1, sp, 192
	li	a2, 0
	call	waitpid
	lw	a0, 192(sp)
	andi	a2, a0, 127
	beqz	a2, .LBB0_49
# %bb.48:
	lui	a0, %hi(.L.str.119)
	addi	a0, a0, %lo(.L.str.119)
	j	.LBB0_50
.LBB0_49:
	slli	a0, a0, 16
	srli	a2, a0, 24
	lui	a0, %hi(.L.str.118)
	addi	a0, a0, %lo(.L.str.118)
.LBB0_50:
	lui	a1, %hi(.L.str.45)
	addi	a1, a1, %lo(.L.str.45)
	call	printf
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	sw	zero, 192(sp)
	li	a0, 0
	call	fflush
	call	fork
	bnez	a0, .LBB0_51
	j	.LBB0_175
.LBB0_51:
	addi	a1, sp, 192
	li	a2, 0
	call	waitpid
	lw	a0, 192(sp)
	andi	a2, a0, 127
	beqz	a2, .LBB0_53
# %bb.52:
	lui	a0, %hi(.L.str.119)
	addi	a0, a0, %lo(.L.str.119)
	j	.LBB0_54
.LBB0_53:
	slli	a0, a0, 16
	srli	a2, a0, 24
	lui	a0, %hi(.L.str.118)
	addi	a0, a0, %lo(.L.str.118)
.LBB0_54:
	lui	a1, %hi(.L.str.46)
	addi	a1, a1, %lo(.L.str.46)
	call	printf
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	sw	zero, 192(sp)
	li	a0, 0
	call	fflush
	call	fork
	bnez	a0, .LBB0_55
	j	.LBB0_176
.LBB0_55:
	addi	a1, sp, 192
	li	a2, 0
	call	waitpid
	lw	a0, 192(sp)
	andi	a2, a0, 127
	beqz	a2, .LBB0_57
# %bb.56:
	lui	a0, %hi(.L.str.119)
	addi	a0, a0, %lo(.L.str.119)
	j	.LBB0_58
.LBB0_57:
	slli	a0, a0, 16
	srli	a2, a0, 24
	lui	a0, %hi(.L.str.118)
	addi	a0, a0, %lo(.L.str.118)
.LBB0_58:
	lui	a1, %hi(.L.str.47)
	addi	a1, a1, %lo(.L.str.47)
	call	printf
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	sw	zero, 192(sp)
	li	a0, 0
	call	fflush
	call	fork
	bnez	a0, .LBB0_59
	j	.LBB0_177
.LBB0_59:
	addi	a1, sp, 192
	li	a2, 0
	call	waitpid
	lw	a0, 192(sp)
	andi	a2, a0, 127
	beqz	a2, .LBB0_61
# %bb.60:
	lui	a0, %hi(.L.str.119)
	addi	a0, a0, %lo(.L.str.119)
	j	.LBB0_62
.LBB0_61:
	slli	a0, a0, 16
	srli	a2, a0, 24
	lui	a0, %hi(.L.str.118)
	addi	a0, a0, %lo(.L.str.118)
.LBB0_62:
	lui	a1, %hi(.L.str.48)
	addi	a1, a1, %lo(.L.str.48)
	call	printf
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	sw	zero, 192(sp)
	li	a0, 0
	call	fflush
	call	fork
	bnez	a0, .LBB0_63
	j	.LBB0_178
.LBB0_63:
	addi	a1, sp, 192
	li	a2, 0
	call	waitpid
	lw	a0, 192(sp)
	andi	a2, a0, 127
	beqz	a2, .LBB0_65
# %bb.64:
	lui	a0, %hi(.L.str.119)
	addi	a0, a0, %lo(.L.str.119)
	j	.LBB0_66
.LBB0_65:
	slli	a0, a0, 16
	srli	a2, a0, 24
	lui	a0, %hi(.L.str.118)
	addi	a0, a0, %lo(.L.str.118)
.LBB0_66:
	lui	a1, %hi(.L.str.50)
	addi	a1, a1, %lo(.L.str.50)
	call	printf
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	sw	zero, 192(sp)
	li	a0, 0
	call	fflush
	call	fork
	bnez	a0, .LBB0_67
	j	.LBB0_179
.LBB0_67:
	addi	a1, sp, 192
	li	a2, 0
	call	waitpid
	lw	a0, 192(sp)
	andi	a2, a0, 127
	beqz	a2, .LBB0_69
# %bb.68:
	lui	a0, %hi(.L.str.119)
	addi	a0, a0, %lo(.L.str.119)
	j	.LBB0_70
.LBB0_69:
	slli	a0, a0, 16
	srli	a2, a0, 24
	lui	a0, %hi(.L.str.118)
	addi	a0, a0, %lo(.L.str.118)
.LBB0_70:
	lui	a1, %hi(.L.str.51)
	addi	a1, a1, %lo(.L.str.51)
	call	printf
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	lui	a0, %hi(.L.str.6)
	addi	a0, a0, %lo(.L.str.6)
	lui	a1, %hi(.L.str.52)
	addi	a1, a1, %lo(.L.str.52)
	li	a2, 1
	call	setenv
	sw	zero, 192(sp)
	li	a0, 0
	call	fflush
	call	fork
	bnez	a0, .LBB0_71
	j	.LBB0_180
.LBB0_71:
	addi	a1, sp, 192
	li	a2, 0
	call	waitpid
	lw	a0, 192(sp)
	andi	a2, a0, 127
	beqz	a2, .LBB0_73
# %bb.72:
	lui	a0, %hi(.L.str.119)
	addi	a0, a0, %lo(.L.str.119)
	j	.LBB0_74
.LBB0_73:
	slli	a0, a0, 16
	srli	a2, a0, 24
	lui	a0, %hi(.L.str.118)
	addi	a0, a0, %lo(.L.str.118)
.LBB0_74:
	lui	a1, %hi(.L.str.54)
	addi	a1, a1, %lo(.L.str.54)
	call	printf
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	sw	zero, 192(sp)
	li	a0, 0
	call	fflush
	call	fork
	bnez	a0, .LBB0_75
	j	.LBB0_181
.LBB0_75:
	addi	a1, sp, 192
	li	a2, 0
	call	waitpid
	lw	a0, 192(sp)
	andi	a2, a0, 127
	beqz	a2, .LBB0_77
# %bb.76:
	lui	a0, %hi(.L.str.119)
	addi	a0, a0, %lo(.L.str.119)
	j	.LBB0_78
.LBB0_77:
	slli	a0, a0, 16
	srli	a2, a0, 24
	lui	a0, %hi(.L.str.118)
	addi	a0, a0, %lo(.L.str.118)
.LBB0_78:
	lui	a1, %hi(.L.str.56)
	addi	a1, a1, %lo(.L.str.56)
	call	printf
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	lui	a0, %hi(.L.str.6)
	addi	a0, a0, %lo(.L.str.6)
	lui	a1, %hi(.L.str.7)
	addi	a1, a1, %lo(.L.str.7)
	li	a2, 1
	call	setenv
	lui	a0, %hi(.L.str.58)
	addi	a0, a0, %lo(.L.str.58)
	call	system
	andi	a2, a0, 127
	beqz	a2, .LBB0_80
# %bb.79:
	lui	a0, %hi(.L.str.119)
	addi	a0, a0, %lo(.L.str.119)
	j	.LBB0_81
.LBB0_80:
	slli	a0, a0, 16
	srli	a2, a0, 24
	lui	a0, %hi(.L.str.118)
	addi	a0, a0, %lo(.L.str.118)
.LBB0_81:
	lui	a1, %hi(.L.str.57)
	addi	a1, a1, %lo(.L.str.57)
	call	printf
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	lui	a0, %hi(.L.str.59)
	addi	a0, a0, %lo(.L.str.59)
	call	system
	andi	a2, a0, 127
	beqz	a2, .LBB0_83
# %bb.82:
	lui	a0, %hi(.L.str.119)
	addi	a0, a0, %lo(.L.str.119)
	j	.LBB0_84
.LBB0_83:
	slli	a0, a0, 16
	srli	a2, a0, 24
	lui	a0, %hi(.L.str.118)
	addi	a0, a0, %lo(.L.str.118)
.LBB0_84:
	lui	a1, %hi(.L.str.57)
	addi	a1, a1, %lo(.L.str.57)
	call	printf
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	lui	a0, %hi(.L.str.60)
	addi	a0, a0, %lo(.L.str.60)
	call	system
	andi	a2, a0, 127
	beqz	a2, .LBB0_86
# %bb.85:
	lui	a0, %hi(.L.str.119)
	addi	a0, a0, %lo(.L.str.119)
	j	.LBB0_87
.LBB0_86:
	slli	a0, a0, 16
	srli	a2, a0, 24
	lui	a0, %hi(.L.str.118)
	addi	a0, a0, %lo(.L.str.118)
.LBB0_87:
	lui	a1, %hi(.L.str.57)
	addi	a1, a1, %lo(.L.str.57)
	call	printf
	lui	s0, %hi(stdout)
	lw	a0, %lo(stdout)(s0)
	call	fflush
	li	a0, 0
	call	system
	snez	a1, a0
	lui	a0, %hi(.L.str.61)
	addi	a0, a0, %lo(.L.str.61)
	call	printf
	lw	a0, %lo(stdout)(s0)
	call	fflush
	lui	a0, %hi(.L.str.62)
	addi	a0, a0, %lo(.L.str.62)
	call	system
	andi	a2, a0, 127
	beqz	a2, .LBB0_89
# %bb.88:
	lui	a0, %hi(.L.str.119)
	addi	a0, a0, %lo(.L.str.119)
	j	.LBB0_90
.LBB0_89:
	slli	a0, a0, 16
	srli	a2, a0, 24
	lui	a0, %hi(.L.str.118)
	addi	a0, a0, %lo(.L.str.118)
.LBB0_90:
	lui	a1, %hi(.L.str.57)
	addi	a1, a1, %lo(.L.str.57)
	call	printf
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	lui	a0, %hi(.L.str.63)
	addi	a0, a0, %lo(.L.str.63)
	lui	a1, %hi(.L.str.64)
	addi	a1, a1, %lo(.L.str.64)
	call	popen
	mv	s0, a0
	addi	a0, sp, 992
	li	a1, 256
	mv	a2, s0
	call	fgets
	beqz	a0, .LBB0_93
# %bb.91:
	lui	a0, %hi(.L.str.65)
	addi	s1, a0, %lo(.L.str.65)
.LBB0_92:                               # =>This Inner Loop Header: Depth=1
	addi	a1, sp, 992
	mv	a0, s1
	call	printf
	addi	a0, sp, 992
	li	a1, 256
	mv	a2, s0
	call	fgets
	bnez	a0, .LBB0_92
.LBB0_93:
	mv	a0, s0
	call	pclose
	andi	a2, a0, 127
	beqz	a2, .LBB0_95
# %bb.94:
	lui	a0, %hi(.L.str.119)
	addi	a0, a0, %lo(.L.str.119)
	j	.LBB0_96
.LBB0_95:
	slli	a0, a0, 16
	srli	a2, a0, 24
	lui	a0, %hi(.L.str.118)
	addi	a0, a0, %lo(.L.str.118)
.LBB0_96:
	lui	a1, %hi(.L.str.66)
	addi	a1, a1, %lo(.L.str.66)
	call	printf
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	lui	a0, %hi(.L.str.67)
	addi	a0, a0, %lo(.L.str.67)
	lui	a1, %hi(.L.str.8)
	addi	a1, a1, %lo(.L.str.8)
	call	popen
	mv	s0, a0
	lui	a0, %hi(.L.str.68)
	addi	a0, a0, %lo(.L.str.68)
	li	a1, 6
	li	a2, 1
	mv	a3, s0
	call	fwrite
	mv	a0, s0
	call	fflush
	mv	a0, s0
	call	pclose
	andi	a2, a0, 127
	beqz	a2, .LBB0_98
# %bb.97:
	lui	a0, %hi(.L.str.119)
	addi	a0, a0, %lo(.L.str.119)
	j	.LBB0_99
.LBB0_98:
	slli	a0, a0, 16
	srli	a2, a0, 24
	lui	a0, %hi(.L.str.118)
	addi	a0, a0, %lo(.L.str.118)
.LBB0_99:
	lui	a1, %hi(.L.str.66)
	addi	a1, a1, %lo(.L.str.66)
	call	printf
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	lui	a0, %hi(.L.str.69)
	addi	s0, a0, %lo(.L.str.69)
	lui	a0, %hi(.L.str.70)
	addi	a1, a0, %lo(.L.str.70)
	mv	a0, s0
	call	popen
	mv	s1, a0
	lui	a0, %hi(.L.str.8)
	addi	a1, a0, %lo(.L.str.8)
	mv	a0, s0
	call	popen
	mv	s0, a0
	lui	a0, %hi(.L.str.71)
	addi	a0, a0, %lo(.L.str.71)
	li	a1, 6
	li	a2, 1
	mv	a3, s1
	call	fwrite
	mv	a0, s1
	call	pclose
	andi	a2, a0, 127
	beqz	a2, .LBB0_101
# %bb.100:
	lui	a0, %hi(.L.str.119)
	addi	a0, a0, %lo(.L.str.119)
	j	.LBB0_102
.LBB0_101:
	slli	a0, a0, 16
	srli	a2, a0, 24
	lui	a0, %hi(.L.str.118)
	addi	a0, a0, %lo(.L.str.118)
.LBB0_102:
	lui	a1, %hi(.L.str.72)
	addi	a1, a1, %lo(.L.str.72)
	call	printf
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	lui	a0, %hi(.L.str.73)
	addi	a0, a0, %lo(.L.str.73)
	li	a1, 7
	li	a2, 1
	mv	a3, s0
	call	fwrite
	mv	a0, s0
	call	pclose
	andi	a2, a0, 127
	beqz	a2, .LBB0_104
# %bb.103:
	lui	a0, %hi(.L.str.119)
	addi	a0, a0, %lo(.L.str.119)
	j	.LBB0_105
.LBB0_104:
	slli	a0, a0, 16
	srli	a2, a0, 24
	lui	a0, %hi(.L.str.118)
	addi	a0, a0, %lo(.L.str.118)
.LBB0_105:
	lui	a1, %hi(.L.str.74)
	addi	a1, a1, %lo(.L.str.74)
	call	printf
	lui	s2, %hi(stdout)
	lw	a0, %lo(stdout)(s2)
	call	fflush
	call	__errno_location
	sw	zero, 0(a0)
	lui	a0, %hi(.L.str.75)
	addi	s0, a0, %lo(.L.str.75)
	lui	a0, %hi(.L.str.76)
	addi	a1, a0, %lo(.L.str.76)
	mv	a0, s0
	call	popen
	snez	s1, a0
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.77)
	addi	a0, a0, %lo(.L.str.77)
	mv	a1, s1
	call	printf
	call	__errno_location
	sw	zero, 0(a0)
	lui	a0, %hi(.L.str.44)
	addi	a1, a0, %lo(.L.str.44)
	mv	a0, s0
	call	popen
	snez	s0, a0
	call	__errno_location
	lw	a2, 0(a0)
	lui	a0, %hi(.L.str.78)
	addi	a0, a0, %lo(.L.str.78)
	mv	a1, s0
	call	printf
	lw	a0, %lo(stdout)(s2)
	call	fflush
	lui	a0, %hi(.L.str.79)
	addi	a0, a0, %lo(.L.str.79)
	lui	a1, %hi(.L.str.64)
	addi	a1, a1, %lo(.L.str.64)
	call	popen
	mv	s0, a0
	addi	a0, sp, 992
	li	a1, 9
	mv	a2, s0
	call	fgets
	lui	a0, %hi(.L.str.80)
	addi	a0, a0, %lo(.L.str.80)
	addi	a1, sp, 992
	call	printf
	mv	a0, s0
	call	pclose
	andi	a2, a0, 127
	beqz	a2, .LBB0_107
# %bb.106:
	lui	a0, %hi(.L.str.119)
	addi	a0, a0, %lo(.L.str.119)
	j	.LBB0_108
.LBB0_107:
	slli	a0, a0, 16
	srli	a2, a0, 24
	lui	a0, %hi(.L.str.118)
	addi	a0, a0, %lo(.L.str.118)
.LBB0_108:
	lui	a1, %hi(.L.str.66)
	addi	a1, a1, %lo(.L.str.66)
	call	printf
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	li	a0, 5
	sw	a0, 188(sp)
	addi	a0, sp, 704
	call	posix_spawn_file_actions_init
	lui	a0, %hi(.L.str.81)
	addi	a2, a0, %lo(.L.str.81)
	addi	a0, sp, 704
	li	a1, 1
	li	a3, 577
	li	a4, 420
	call	posix_spawn_file_actions_addopen
	addi	a0, sp, 704
	li	a1, 1
	li	a2, 2
	call	posix_spawn_file_actions_adddup2
	lui	a0, %hi(.L__const.main.sh)
	addi	a1, a0, %lo(.L__const.main.sh)
	lw	a2, 12(a1)
	sw	a2, 52(sp)
	lw	a2, 8(a1)
	lw	a1, 4(a1)
	lw	a0, %lo(.L__const.main.sh)(a0)
	lui	a3, %hi(environ)
	lw	a5, %lo(environ)(a3)
	sw	a2, 48(sp)
	sw	a1, 44(sp)
	sw	a0, 40(sp)
	lui	a0, %hi(.L.str.85)
	addi	a1, a0, %lo(.L.str.85)
	addi	a0, sp, 188
	addi	a2, sp, 704
	addi	a4, sp, 40
	li	a3, 0
	call	posix_spawn
	lw	a2, 188(sp)
	mv	s0, a0
	addi	a1, sp, 184
	mv	a0, a2
	li	a2, 0
	call	waitpid
	lui	a0, %hi(.L.str.86)
	addi	a0, a0, %lo(.L.str.86)
	mv	a1, s0
	call	printf
	lw	a0, 184(sp)
	andi	a2, a0, 127
	beqz	a2, .LBB0_110
# %bb.109:
	lui	a0, %hi(.L.str.119)
	addi	a0, a0, %lo(.L.str.119)
	j	.LBB0_111
.LBB0_110:
	slli	a0, a0, 16
	srli	a2, a0, 24
	lui	a0, %hi(.L.str.118)
	addi	a0, a0, %lo(.L.str.118)
.LBB0_111:
	lui	a1, %hi(.L.str.87)
	addi	a1, a1, %lo(.L.str.87)
	call	printf
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	lui	a0, %hi(.L.str.88)
	addi	a0, a0, %lo(.L.str.88)
	call	system
	addi	a0, sp, 704
	call	posix_spawn_file_actions_destroy
	addi	a0, sp, 704
	call	posix_spawn_file_actions_init
	lui	a0, %hi(.L.str.8)
	addi	a1, a0, %lo(.L.str.8)
	addi	a0, sp, 704
	call	posix_spawn_file_actions_addchdir_np
	lui	a0, %hi(.L__const.main.cat)
	addi	a1, a0, %lo(.L__const.main.cat)
	lw	a2, 8(a1)
	lw	a1, 4(a1)
	lw	a0, %lo(.L__const.main.cat)(a0)
	lui	a3, %hi(environ)
	lw	a5, %lo(environ)(a3)
	sw	a2, 36(sp)
	sw	a1, 32(sp)
	sw	a0, 28(sp)
	lui	a0, %hi(.L.str.69)
	addi	a1, a0, %lo(.L.str.69)
	addi	a0, sp, 188
	addi	a2, sp, 704
	addi	a4, sp, 28
	li	a3, 0
	call	posix_spawnp
	lw	a2, 188(sp)
	mv	s0, a0
	addi	a1, sp, 184
	mv	a0, a2
	li	a2, 0
	call	waitpid
	lui	a0, %hi(.L.str.89)
	addi	a0, a0, %lo(.L.str.89)
	mv	a1, s0
	call	printf
	lw	a0, 184(sp)
	andi	a2, a0, 127
	beqz	a2, .LBB0_113
# %bb.112:
	lui	a0, %hi(.L.str.119)
	addi	a0, a0, %lo(.L.str.119)
	j	.LBB0_114
.LBB0_113:
	slli	a0, a0, 16
	srli	a2, a0, 24
	lui	a0, %hi(.L.str.118)
	addi	a0, a0, %lo(.L.str.118)
.LBB0_114:
	lui	a1, %hi(.L.str.87)
	addi	a1, a1, %lo(.L.str.87)
	call	printf
	lui	s1, %hi(stdout)
	lw	a0, %lo(stdout)(s1)
	call	fflush
	lui	a0, %hi(.L.str.90)
	addi	a2, a0, %lo(.L.str.90)
	addi	a0, sp, 704
	li	a1, 0
	li	a3, 0
	li	a4, 0
	call	posix_spawn_file_actions_addopen
	lui	a0, %hi(environ)
	lw	a5, %lo(environ)(a0)
	li	a0, 5
	sw	a0, 188(sp)
	lui	a0, %hi(.L.str.69)
	addi	a1, a0, %lo(.L.str.69)
	addi	a0, sp, 188
	addi	a2, sp, 704
	addi	a4, sp, 28
	li	a3, 0
	call	posix_spawnp
	mv	a1, a0
	lui	a0, %hi(.L.str.91)
	addi	a0, a0, %lo(.L.str.91)
	call	printf
	lw	a1, 188(sp)
	lui	a0, %hi(.L.str.92)
	addi	a0, a0, %lo(.L.str.92)
	call	printf
	addi	a0, sp, 704
	call	posix_spawn_file_actions_destroy
	lui	a0, %hi(.L.str.94)
	addi	a1, a0, %lo(.L.str.94)
	addi	a0, sp, 188
	addi	a4, sp, 976
	li	a2, 0
	li	a3, 0
	li	a5, 0
	call	posix_spawn
	mv	s0, a0
	lui	a0, %hi(.L.str.13)
	addi	a1, a0, %lo(.L.str.13)
	addi	a0, sp, 188
	addi	a4, sp, 976
	li	a2, 0
	li	a3, 0
	li	a5, 0
	call	posix_spawnp
	mv	a2, a0
	lui	a0, %hi(.L.str.93)
	addi	a0, a0, %lo(.L.str.93)
	mv	a1, s0
	call	printf
	lui	a0, %hi(.L.str.9)
	addi	a1, a0, %lo(.L.str.9)
	addi	a0, sp, 188
	addi	a4, sp, 976
	li	a2, 0
	li	a3, 0
	li	a5, 0
	call	posix_spawnp
	mv	a1, a0
	lui	a0, %hi(.L.str.95)
	addi	a0, a0, %lo(.L.str.95)
	call	printf
	lw	a0, %lo(stdout)(s1)
	call	fflush
	addi	a0, sp, 192
	call	posix_spawnattr_init
	addi	a0, sp, 56
	call	sigemptyset
	addi	a0, sp, 56
	li	a1, 10
	call	sigaddset
	addi	a0, sp, 192
	addi	a1, sp, 56
	call	posix_spawnattr_setsigmask
	addi	a0, sp, 192
	li	a1, 8
	call	posix_spawnattr_setflags
	li	a0, 10
	li	a1, 1
	call	signal
	lui	a0, %hi(.L.str.1)
	addi	a1, a0, %lo(.L.str.1)
	addi	a0, sp, 188
	addi	a3, sp, 192
	addi	a4, sp, 976
	addi	a5, sp, 960
	li	a2, 0
	call	posix_spawn
	lw	a0, 188(sp)
	addi	a1, sp, 184
	li	a2, 0
	call	waitpid
	lw	a0, 184(sp)
	andi	a2, a0, 127
	beqz	a2, .LBB0_116
# %bb.115:
	lui	a0, %hi(.L.str.119)
	addi	a0, a0, %lo(.L.str.119)
	j	.LBB0_117
.LBB0_116:
	slli	a0, a0, 16
	srli	a2, a0, 24
	lui	a0, %hi(.L.str.118)
	addi	a0, a0, %lo(.L.str.118)
.LBB0_117:
	lui	a1, %hi(.L.str.96)
	addi	a1, a1, %lo(.L.str.96)
	call	printf
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	addi	a0, sp, 192
	addi	a1, sp, 56
	call	posix_spawnattr_setsigdefault
	addi	a0, sp, 192
	li	a1, 12
	call	posix_spawnattr_setflags
	lui	a0, %hi(.L.str.1)
	addi	a1, a0, %lo(.L.str.1)
	addi	a0, sp, 188
	addi	a3, sp, 192
	addi	a4, sp, 976
	addi	a5, sp, 960
	li	a2, 0
	call	posix_spawn
	lw	a0, 188(sp)
	addi	a1, sp, 184
	li	a2, 0
	call	waitpid
	lw	a0, 184(sp)
	andi	a2, a0, 127
	beqz	a2, .LBB0_119
# %bb.118:
	lui	a0, %hi(.L.str.119)
	addi	a0, a0, %lo(.L.str.119)
	j	.LBB0_120
.LBB0_119:
	slli	a0, a0, 16
	srli	a2, a0, 24
	lui	a0, %hi(.L.str.118)
	addi	a0, a0, %lo(.L.str.118)
.LBB0_120:
	lui	a1, %hi(.L.str.97)
	addi	a1, a1, %lo(.L.str.97)
	call	printf
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	addi	a0, sp, 56
	call	sigemptyset
	addi	a0, sp, 56
	li	a1, 12
	call	sigaddset
	addi	a1, sp, 56
	li	a0, 0
	li	a2, 0
	call	sigprocmask
	sw	zero, 4(sp)
	li	a0, 0
	call	fflush
	call	fork
	beqz	a0, .LBB0_163
# %bb.121:
	addi	a1, sp, 4
	li	a2, 0
	call	waitpid
	lw	a0, 4(sp)
	andi	a2, a0, 127
	beqz	a2, .LBB0_123
# %bb.122:
	lui	a0, %hi(.L.str.119)
	addi	a0, a0, %lo(.L.str.119)
	j	.LBB0_124
.LBB0_123:
	slli	a0, a0, 16
	srli	a2, a0, 24
	lui	a0, %hi(.L.str.118)
	addi	a0, a0, %lo(.L.str.118)
.LBB0_124:
	lui	a1, %hi(.L.str.20)
	addi	a1, a1, %lo(.L.str.20)
	call	printf
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	li	a0, 1
	addi	a1, sp, 56
	li	a2, 0
	call	sigprocmask
	li	a0, 10
	li	a1, 0
	call	signal
	lui	a0, %hi(.L.str.13)
	addi	a0, a0, %lo(.L.str.13)
	li	a1, 0
	call	open
	li	a1, 9
	call	dup2
	sw	zero, 4(sp)
	li	a0, 0
	call	fflush
	call	fork
	beqz	a0, .LBB0_163
# %bb.125:
	addi	a1, sp, 4
	li	a2, 0
	call	waitpid
	lw	a0, 4(sp)
	andi	a2, a0, 127
	beqz	a2, .LBB0_127
# %bb.126:
	lui	a0, %hi(.L.str.119)
	addi	a0, a0, %lo(.L.str.119)
	j	.LBB0_128
.LBB0_127:
	slli	a0, a0, 16
	srli	a2, a0, 24
	lui	a0, %hi(.L.str.118)
	addi	a0, a0, %lo(.L.str.118)
.LBB0_128:
	lui	a1, %hi(.L.str.20)
	addi	a1, a1, %lo(.L.str.20)
	call	printf
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	li	a0, 9
	li	a1, 2
	li	a2, 1
	call	fcntl
	li	a0, 9
	li	a1, 1
	call	fcntl
	mv	a1, a0
	lui	a0, %hi(.L.str.98)
	addi	a0, a0, %lo(.L.str.98)
	call	printf
	sw	zero, 4(sp)
	li	a0, 0
	call	fflush
	call	fork
	beqz	a0, .LBB0_163
# %bb.129:
	addi	a1, sp, 4
	li	a2, 0
	call	waitpid
	lw	a0, 4(sp)
	andi	a2, a0, 127
	beqz	a2, .LBB0_131
# %bb.130:
	lui	a0, %hi(.L.str.119)
	addi	a0, a0, %lo(.L.str.119)
	j	.LBB0_132
.LBB0_131:
	slli	a0, a0, 16
	srli	a2, a0, 24
	lui	a0, %hi(.L.str.118)
	addi	a0, a0, %lo(.L.str.118)
.LBB0_132:
	lui	a1, %hi(.L.str.20)
	addi	a1, a1, %lo(.L.str.20)
	call	printf
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	lui	a0, %hi(.L__const.main.more)
	addi	a1, a0, %lo(.L__const.main.more)
	lw	a2, 12(a1)
	lw	a3, 8(a1)
	lw	a1, 4(a1)
	lw	a0, %lo(.L__const.main.more)(a0)
	sw	a2, 16(sp)
	sw	a3, 12(sp)
	sw	a1, 8(sp)
	sw	a0, 4(sp)
	addi	a0, sp, 20
	call	pipe
	call	fork
	lw	a2, 24(sp)
	sw	a0, 188(sp)
	beqz	a0, .LBB0_183
# %bb.133:
	mv	a0, a2
	call	close
	lw	a0, 20(sp)
	addi	a1, sp, 992
	li	a2, 5
	call	read
	lw	a0, 20(sp)
	call	close
	lw	a0, 188(sp)
	addi	a1, sp, 184
	li	a2, 0
	call	waitpid
	lw	a0, 184(sp)
	andi	a2, a0, 127
	beqz	a2, .LBB0_135
# %bb.134:
	lui	a0, %hi(.L.str.119)
	addi	a0, a0, %lo(.L.str.119)
	j	.LBB0_136
.LBB0_135:
	slli	a0, a0, 16
	srli	a2, a0, 24
	lui	a0, %hi(.L.str.118)
	addi	a0, a0, %lo(.L.str.118)
.LBB0_136:
	lui	a1, %hi(.L.str.100)
	addi	a1, a1, %lo(.L.str.100)
	call	printf
	lui	s0, %hi(stdout)
	lw	a0, %lo(stdout)(s0)
	call	fflush
	lui	a0, %hi(.Lstr)
	addi	a0, a0, %lo(.Lstr)
	call	puts
	lw	a0, %lo(stdout)(s0)
	call	fflush
	lui	a0, %hi(.L.str.85)
	addi	a0, a0, %lo(.L.str.85)
	lui	a1, %hi(.L.str.82)
	addi	a1, a1, %lo(.L.str.82)
	lui	a2, %hi(.L.str.83)
	addi	a2, a2, %lo(.L.str.83)
	lui	a3, %hi(.L.str.102)
	addi	a3, a3, %lo(.L.str.102)
	lui	a4, %hi(.L.str.75)
	addi	a4, a4, %lo(.L.str.75)
	lui	a5, %hi(.L.str.103)
	addi	a5, a5, %lo(.L.str.103)
	li	a6, 0
	call	execl
	li	a0, 0
.LBB0_137:
	lw	ra, 1276(sp)                    # 4-byte Folded Reload
	lw	s0, 1272(sp)                    # 4-byte Folded Reload
	lw	s1, 1268(sp)                    # 4-byte Folded Reload
	lw	s2, 1264(sp)                    # 4-byte Folded Reload
	lw	s3, 1260(sp)                    # 4-byte Folded Reload
	lw	s4, 1256(sp)                    # 4-byte Folded Reload
	lw	s5, 1252(sp)                    # 4-byte Folded Reload
	lw	s6, 1248(sp)                    # 4-byte Folded Reload
	addi	sp, sp, 1280
	ret
.LBB0_138:
	addi	a0, sp, 192
	li	a2, 128
	li	a1, 0
	call	memset
	addi	a2, sp, 192
	li	a0, 0
	li	a1, 0
	call	sigprocmask
	lui	a0, %hi(.L.str.104)
	addi	a0, a0, %lo(.L.str.104)
	mv	a1, s6
	call	printf
	addi	s1, s3, 4
	slli	s2, s6, 2
	add	s2, s2, s3
	lui	a0, %hi(.L.str.105)
	addi	s0, a0, %lo(.L.str.105)
.LBB0_139:                              # =>This Inner Loop Header: Depth=1
	lw	a1, 0(s1)
	mv	a0, s0
	call	printf
	addi	s1, s1, 4
	bne	s1, s2, .LBB0_139
# %bb.140:
	lui	a0, %hi(.L.str.106)
	addi	a0, a0, %lo(.L.str.106)
	call	getenv
	lui	a1, %hi(environ)
	lw	a1, %lo(environ)(a1)
	mv	s4, a0
	li	s0, -1
.LBB0_141:                              # =>This Inner Loop Header: Depth=1
	lw	a0, 0(a1)
	addi	s0, s0, 1
	addi	a1, a1, 4
	bnez	a0, .LBB0_141
# %bb.142:
	bnez	s4, .LBB0_144
# %bb.143:
	lui	a0, %hi(.L.str.108)
	addi	s4, a0, %lo(.L.str.108)
.LBB0_144:
	addi	a0, sp, 192
	li	a1, 10
	call	sigismember
	lui	a1, %hi(.L.str.109)
	lui	a2, %hi(.L.str.110)
	addi	s2, a2, %lo(.L.str.110)
	addi	s1, a1, %lo(.L.str.109)
	mv	s5, s2
	beqz	a0, .LBB0_146
# %bb.145:
	mv	s5, s1
.LBB0_146:
	addi	a0, sp, 192
	li	a1, 12
	call	sigismember
	mv	a4, s2
	beqz	a0, .LBB0_148
# %bb.147:
	mv	a4, s1
.LBB0_148:
	lui	a0, %hi(.L.str.107)
	addi	a0, a0, %lo(.L.str.107)
	mv	a1, s4
	mv	a2, s0
	mv	a3, s5
	call	printf
	li	a0, 10
	li	a1, 0
	call	signal
	li	s0, 1
	beq	a0, s0, .LBB0_151
# %bb.149:
	lui	a0, %hi(.L.str.113)
	addi	s4, a0, %lo(.L.str.113)
	call	getpid
	bge	s0, a0, .LBB0_152
.LBB0_150:
	lui	a0, %hi(.L.str.114)
	addi	s0, a0, %lo(.L.str.114)
	j	.LBB0_153
.LBB0_151:
	lui	a0, %hi(.L.str.112)
	addi	s4, a0, %lo(.L.str.112)
	call	getpid
	blt	s0, a0, .LBB0_150
.LBB0_152:
	lui	a0, %hi(.L.str.115)
	addi	s0, a0, %lo(.L.str.115)
.LBB0_153:
	li	a0, 9
	li	a1, 1
	call	fcntl
	bgez	a0, .LBB0_155
# %bb.154:
	lui	a0, %hi(.L.str.116)
	addi	s2, a0, %lo(.L.str.116)
.LBB0_155:
	lui	a0, %hi(.L.str.111)
	addi	a0, a0, %lo(.L.str.111)
	mv	a1, s4
	mv	a2, s0
	mv	a3, s2
	call	printf
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	li	a1, 2
	li	a0, 0
	beq	s6, a1, .LBB0_137
# %bb.156:
	lw	s0, 8(s3)
	lui	a0, %hi(.L.str.27)
	addi	a1, a0, %lo(.L.str.27)
	mv	a0, s0
	call	strcmp
	bnez	a0, .LBB0_158
# %bb.157:
	li	a0, 11
	call	raise
	lw	s0, 8(s3)
.LBB0_158:
	lui	a0, %hi(.L.str.99)
	addi	a1, a0, %lo(.L.str.99)
	mv	a0, s0
	call	strcmp
	beqz	a0, .LBB0_160
# %bb.159:
	lui	a0, %hi(.L.str.4)
	addi	a1, a0, %lo(.L.str.4)
	mv	a0, s0
	call	strcmp
	snez	a0, a0
	addi	a0, a0, -1
	andi	a0, a0, 7
	j	.LBB0_137
.LBB0_160:
	lui	a0, %hi(.L.str.117)
	addi	s0, a0, %lo(.L.str.117)
.LBB0_161:                              # =>This Inner Loop Header: Depth=1
	li	a0, 1
	li	a2, 5
	mv	a1, s0
	call	write
	bgez	a0, .LBB0_161
# %bb.162:
	li	a0, 77
	j	.LBB0_137
.LBB0_163:
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	addi	a1, sp, 976
	call	execv
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.19)
	addi	a0, a0, %lo(.L.str.19)
	lui	a1, %hi(.L.str.20)
	addi	a1, a1, %lo(.L.str.20)
	j	.LBB0_182
.LBB0_164:
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	addi	a1, sp, 976
	addi	a2, sp, 960
	call	execve
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.19)
	addi	a0, a0, %lo(.L.str.19)
	lui	a1, %hi(.L.str.21)
	addi	a1, a1, %lo(.L.str.21)
	j	.LBB0_182
.LBB0_165:
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	addi	a1, sp, 976
	li	a2, 0
	call	execve
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.19)
	addi	a0, a0, %lo(.L.str.19)
	lui	a1, %hi(.L.str.22)
	addi	a1, a1, %lo(.L.str.22)
	j	.LBB0_182
.LBB0_166:
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	lui	a1, %hi(.L.str.3)
	addi	a1, a1, %lo(.L.str.3)
	lui	a2, %hi(.L.str)
	addi	a2, a2, %lo(.L.str)
	lui	a3, %hi(.L.str.23)
	addi	a3, a3, %lo(.L.str.23)
	lui	a4, %hi(.L.str.24)
	addi	a4, a4, %lo(.L.str.24)
	lui	a5, %hi(.L.str.25)
	addi	a5, a5, %lo(.L.str.25)
	li	a6, 0
	call	execl
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.19)
	addi	a0, a0, %lo(.L.str.19)
	lui	a1, %hi(.L.str.26)
	addi	a1, a1, %lo(.L.str.26)
	j	.LBB0_182
.LBB0_167:
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	lui	a1, %hi(.L.str.3)
	addi	a1, a1, %lo(.L.str.3)
	lui	a2, %hi(.L.str)
	addi	a2, a2, %lo(.L.str)
	lui	a3, %hi(.L.str.27)
	addi	a3, a3, %lo(.L.str.27)
	addi	a5, sp, 960
	li	a4, 0
	call	execle
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.19)
	addi	a0, a0, %lo(.L.str.19)
	lui	a1, %hi(.L.str.28)
	addi	a1, a1, %lo(.L.str.28)
	j	.LBB0_182
.LBB0_168:
	lui	a0, %hi(.L.str.29)
	addi	a0, a0, %lo(.L.str.29)
	lui	a1, %hi(.L.str.30)
	addi	a1, a1, %lo(.L.str.30)
	lui	a2, %hi(.L.str.31)
	addi	a2, a2, %lo(.L.str.31)
	lui	a3, %hi(.L.str.32)
	addi	a3, a3, %lo(.L.str.32)
	li	a4, 0
	call	execl
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.19)
	addi	a0, a0, %lo(.L.str.19)
	lui	a1, %hi(.L.str.33)
	addi	a1, a1, %lo(.L.str.33)
	j	.LBB0_182
.LBB0_169:
	lui	a0, %hi(.L.str.30)
	addi	a0, a0, %lo(.L.str.30)
	lui	a1, %hi(.L.str.34)
	addi	a2, a1, %lo(.L.str.34)
	lui	a1, %hi(.L.str.35)
	addi	a3, a1, %lo(.L.str.35)
	mv	a1, a0
	li	a4, 0
	call	execlp
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.19)
	addi	a0, a0, %lo(.L.str.19)
	lui	a1, %hi(.L.str.36)
	addi	a1, a1, %lo(.L.str.36)
	j	.LBB0_182
.LBB0_170:
	lui	a0, %hi(.L.str.37)
	addi	a0, a0, %lo(.L.str.37)
	mv	a1, a0
	li	a2, 0
	call	execlp
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.19)
	addi	a0, a0, %lo(.L.str.19)
	lui	a1, %hi(.L.str.38)
	addi	a1, a1, %lo(.L.str.38)
	j	.LBB0_182
.LBB0_171:
	lui	a0, %hi(.L.str.9)
	addi	a0, a0, %lo(.L.str.9)
	lui	a1, %hi(.L.str.39)
	addi	a1, a1, %lo(.L.str.39)
	lui	a2, %hi(.L.str.40)
	addi	a2, a2, %lo(.L.str.40)
	li	a3, 0
	call	execl
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.19)
	addi	a0, a0, %lo(.L.str.19)
	lui	a1, %hi(.L.str.41)
	addi	a1, a1, %lo(.L.str.41)
	j	.LBB0_182
.LBB0_172:
	lui	a0, %hi(.L.str.9)
	addi	a0, a0, %lo(.L.str.9)
	lui	a1, %hi(.L.str.39)
	addi	a1, a1, %lo(.L.str.39)
	lui	a2, %hi(.L.str.40)
	addi	a2, a2, %lo(.L.str.40)
	li	a3, 0
	call	execlp
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.19)
	addi	a0, a0, %lo(.L.str.19)
	lui	a1, %hi(.L.str.42)
	addi	a1, a1, %lo(.L.str.42)
	j	.LBB0_182
.LBB0_173:
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
	lui	a1, %hi(.L.str.39)
	addi	a1, a1, %lo(.L.str.39)
	lui	a2, %hi(.L.str.40)
	addi	a2, a2, %lo(.L.str.40)
	li	a3, 0
	call	execl
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.19)
	addi	a0, a0, %lo(.L.str.19)
	lui	a1, %hi(.L.str.43)
	addi	a1, a1, %lo(.L.str.43)
	j	.LBB0_182
.LBB0_174:
	lui	a0, %hi(.L.str.17)
	addi	a0, a0, %lo(.L.str.17)
	lui	a1, %hi(.L.str.39)
	addi	a1, a1, %lo(.L.str.39)
	lui	a2, %hi(.L.str.40)
	addi	a2, a2, %lo(.L.str.40)
	lui	a3, %hi(.L.str.44)
	addi	a3, a3, %lo(.L.str.44)
	li	a4, 0
	call	execl
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.19)
	addi	a0, a0, %lo(.L.str.19)
	lui	a1, %hi(.L.str.45)
	addi	a1, a1, %lo(.L.str.45)
	j	.LBB0_182
.LBB0_175:
	lui	a0, %hi(.L.str.15)
	addi	a0, a0, %lo(.L.str.15)
	lui	a1, %hi(.L.str.39)
	addi	a1, a1, %lo(.L.str.39)
	li	a2, 0
	call	execl
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.19)
	addi	a0, a0, %lo(.L.str.19)
	lui	a1, %hi(.L.str.46)
	addi	a1, a1, %lo(.L.str.46)
	j	.LBB0_182
.LBB0_176:
	lui	a0, %hi(.L.str.13)
	addi	a0, a0, %lo(.L.str.13)
	lui	a1, %hi(.L.str.39)
	addi	a1, a1, %lo(.L.str.39)
	li	a2, 0
	call	execl
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.19)
	addi	a0, a0, %lo(.L.str.19)
	lui	a1, %hi(.L.str.47)
	addi	a1, a1, %lo(.L.str.47)
	j	.LBB0_182
.LBB0_177:
	lui	a0, %hi(.L.str.8)
	addi	a0, a0, %lo(.L.str.8)
	lui	a1, %hi(.L.str.39)
	addi	a1, a1, %lo(.L.str.39)
	li	a2, 0
	call	execl
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.19)
	addi	a0, a0, %lo(.L.str.19)
	lui	a1, %hi(.L.str.48)
	addi	a1, a1, %lo(.L.str.48)
	j	.LBB0_182
.LBB0_178:
	lui	a0, %hi(.L.str.49)
	addi	a0, a0, %lo(.L.str.49)
	lui	a1, %hi(.L.str.39)
	addi	a1, a1, %lo(.L.str.39)
	li	a2, 0
	call	execl
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.19)
	addi	a0, a0, %lo(.L.str.19)
	lui	a1, %hi(.L.str.50)
	addi	a1, a1, %lo(.L.str.50)
	j	.LBB0_182
.LBB0_179:
	lui	a0, %hi(.L.str.24)
	addi	a0, a0, %lo(.L.str.24)
	addi	a1, sp, 976
	call	execvp
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.19)
	addi	a0, a0, %lo(.L.str.19)
	lui	a1, %hi(.L.str.51)
	addi	a1, a1, %lo(.L.str.51)
	j	.LBB0_182
.LBB0_180:
	lui	a0, %hi(.L.str.53)
	addi	a0, a0, %lo(.L.str.53)
	lui	a1, %hi(.L.str.39)
	addi	a1, a1, %lo(.L.str.39)
	lui	a2, %hi(.L.str.40)
	addi	a2, a2, %lo(.L.str.40)
	li	a3, 0
	call	execlp
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.19)
	addi	a0, a0, %lo(.L.str.19)
	lui	a1, %hi(.L.str.54)
	addi	a1, a1, %lo(.L.str.54)
	j	.LBB0_182
.LBB0_181:
	lui	a0, %hi(.L.str.55)
	addi	a0, a0, %lo(.L.str.55)
	lui	a1, %hi(.L.str.39)
	addi	a1, a1, %lo(.L.str.39)
	lui	a2, %hi(.L.str.40)
	addi	a2, a2, %lo(.L.str.40)
	li	a3, 0
	call	execlp
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.19)
	addi	a0, a0, %lo(.L.str.19)
	lui	a1, %hi(.L.str.56)
	addi	a1, a1, %lo(.L.str.56)
.LBB0_182:
	call	printf
	li	a0, 0
	call	fflush
	li	a0, 9
	call	_exit
.LBB0_183:
	li	a1, 1
	mv	a0, a2
	call	dup2
	lw	a0, 20(sp)
	call	close
	lw	a0, 24(sp)
	call	close
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	addi	a1, sp, 4
	call	execv
	li	a0, 1
	call	_exit
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        # -- End function
	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"again"
	.size	.L.str, 6

	.type	.L.str.1,@object                # @.str.1
.L.str.1:
	.asciz	"/proc/self/exe"
	.size	.L.str.1, 15

	.type	.L.str.2,@object                # @.str.2
.L.str.2:
	.asciz	"PATH=/bin:/usr/bin"
	.size	.L.str.2, 19

	.type	.L.str.3,@object                # @.str.3
.L.str.3:
	.asciz	"me"
	.size	.L.str.3, 3

	.type	.L.str.4,@object                # @.str.4
.L.str.4:
	.asciz	"seven"
	.size	.L.str.4, 6

	.type	.L__const.main.words,@object    # @__const.main.words
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
.L__const.main.words:
	.word	.L.str.3
	.word	.L.str
	.word	.L.str.4
	.word	0
	.size	.L__const.main.words, 16

	.type	.L.str.5,@object                # @.str.5
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.5:
	.asciz	"X=1"
	.size	.L.str.5, 4

	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"PATH"
	.size	.L.str.6, 5

	.type	.L.str.7,@object                # @.str.7
.L.str.7:
	.asciz	"/bin:/usr/bin"
	.size	.L.str.7, 14

	.type	.L.str.8,@object                # @.str.8
.L.str.8:
	.asciz	"w"
	.size	.L.str.8, 2

	.type	.L.str.9,@object                # @.str.9
.L.str.9:
	.asciz	"w/script"
	.size	.L.str.9, 9

	.type	.L.str.10,@object               # @.str.10
.L.str.10:
	.asciz	"echo script $0 $1 $#\n"
	.size	.L.str.10, 22

	.type	.L.str.11,@object               # @.str.11
.L.str.11:
	.asciz	"w/named"
	.size	.L.str.11, 8

	.type	.L.str.12,@object               # @.str.12
.L.str.12:
	.asciz	"#!/bin/sh -e\necho named $0 $1; false; echo no\n"
	.size	.L.str.12, 47

	.type	.L.str.13,@object               # @.str.13
.L.str.13:
	.asciz	"w/plain"
	.size	.L.str.13, 8

	.type	.L.str.14,@object               # @.str.14
.L.str.14:
	.asciz	"x\n"
	.size	.L.str.14, 3

	.type	.L.str.15,@object               # @.str.15
.L.str.15:
	.asciz	"w/bad"
	.size	.L.str.15, 6

	.type	.L.str.16,@object               # @.str.16
.L.str.16:
	.asciz	"#!/none/sh\n"
	.size	.L.str.16, 12

	.type	.L.str.17,@object               # @.str.17
.L.str.17:
	.asciz	"w/args"
	.size	.L.str.17, 7

	.type	.L.str.18,@object               # @.str.18
.L.str.18:
	.asciz	"#!/bin/echo one two\n"
	.size	.L.str.18, 21

	.type	.L.str.19,@object               # @.str.19
.L.str.19:
	.asciz	"%s failed: %s\n"
	.size	.L.str.19, 15

	.type	.L.str.20,@object               # @.str.20
.L.str.20:
	.asciz	"execv(self, words)"
	.size	.L.str.20, 19

	.type	.L.str.21,@object               # @.str.21
.L.str.21:
	.asciz	"execve(self, words, some)"
	.size	.L.str.21, 26

	.type	.L.str.22,@object               # @.str.22
.L.str.22:
	.asciz	"execve(self, words, 0)"
	.size	.L.str.22, 23

	.type	.L.str.23,@object               # @.str.23
.L.str.23:
	.asciz	"a b"
	.size	.L.str.23, 4

	.type	.L.str.24,@object               # @.str.24
.L.str.24:
	.zero	1
	.size	.L.str.24, 1

	.type	.L.str.25,@object               # @.str.25
.L.str.25:
	.asciz	"c"
	.size	.L.str.25, 2

	.type	.L.str.26,@object               # @.str.26
.L.str.26:
	.asciz	"execl(self, \"me\", \"again\", \"a b\", \"\", \"c\", (char *)0)"
	.size	.L.str.26, 54

	.type	.L.str.27,@object               # @.str.27
.L.str.27:
	.asciz	"crash"
	.size	.L.str.27, 6

	.type	.L.str.28,@object               # @.str.28
.L.str.28:
	.asciz	"execle(self, \"me\", \"again\", \"crash\", (char *)0, some)"
	.size	.L.str.28, 54

	.type	.L.str.29,@object               # @.str.29
.L.str.29:
	.asciz	"/bin/echo"
	.size	.L.str.29, 10

	.type	.L.str.30,@object               # @.str.30
.L.str.30:
	.asciz	"echo"
	.size	.L.str.30, 5

	.type	.L.str.31,@object               # @.str.31
.L.str.31:
	.asciz	"hello"
	.size	.L.str.31, 6

	.type	.L.str.32,@object               # @.str.32
.L.str.32:
	.asciz	"there"
	.size	.L.str.32, 6

	.type	.L.str.33,@object               # @.str.33
.L.str.33:
	.asciz	"execl(\"/bin/echo\", \"echo\", \"hello\", \"there\", (char *)0)"
	.size	.L.str.33, 56

	.type	.L.str.34,@object               # @.str.34
.L.str.34:
	.asciz	"by"
	.size	.L.str.34, 3

	.type	.L.str.35,@object               # @.str.35
.L.str.35:
	.asciz	"path"
	.size	.L.str.35, 5

	.type	.L.str.36,@object               # @.str.36
.L.str.36:
	.asciz	"execlp(\"echo\", \"echo\", \"by\", \"path\", (char *)0)"
	.size	.L.str.36, 48

	.type	.L.str.37,@object               # @.str.37
.L.str.37:
	.asciz	"nothing"
	.size	.L.str.37, 8

	.type	.L.str.38,@object               # @.str.38
.L.str.38:
	.asciz	"execlp(\"nothing\", \"nothing\", (char *)0)"
	.size	.L.str.38, 40

	.type	.L.str.39,@object               # @.str.39
.L.str.39:
	.asciz	"s"
	.size	.L.str.39, 2

	.type	.L.str.40,@object               # @.str.40
.L.str.40:
	.asciz	"p"
	.size	.L.str.40, 2

	.type	.L.str.41,@object               # @.str.41
.L.str.41:
	.asciz	"execl(\"w/script\", \"s\", \"p\", (char *)0)"
	.size	.L.str.41, 39

	.type	.L.str.42,@object               # @.str.42
.L.str.42:
	.asciz	"execlp(\"w/script\", \"s\", \"p\", (char *)0)"
	.size	.L.str.42, 40

	.type	.L.str.43,@object               # @.str.43
.L.str.43:
	.asciz	"execl(\"w/named\", \"s\", \"p\", (char *)0)"
	.size	.L.str.43, 38

	.type	.L.str.44,@object               # @.str.44
.L.str.44:
	.asciz	"q"
	.size	.L.str.44, 2

	.type	.L.str.45,@object               # @.str.45
.L.str.45:
	.asciz	"execl(\"w/args\", \"s\", \"p\", \"q\", (char *)0)"
	.size	.L.str.45, 42

	.type	.L.str.46,@object               # @.str.46
.L.str.46:
	.asciz	"execl(\"w/bad\", \"s\", (char *)0)"
	.size	.L.str.46, 31

	.type	.L.str.47,@object               # @.str.47
.L.str.47:
	.asciz	"execl(\"w/plain\", \"s\", (char *)0)"
	.size	.L.str.47, 33

	.type	.L.str.48,@object               # @.str.48
.L.str.48:
	.asciz	"execl(\"w\", \"s\", (char *)0)"
	.size	.L.str.48, 27

	.type	.L.str.49,@object               # @.str.49
.L.str.49:
	.asciz	"w/script/x"
	.size	.L.str.49, 11

	.type	.L.str.50,@object               # @.str.50
.L.str.50:
	.asciz	"execl(\"w/script/x\", \"s\", (char *)0)"
	.size	.L.str.50, 36

	.type	.L.str.51,@object               # @.str.51
.L.str.51:
	.asciz	"execvp(\"\", words)"
	.size	.L.str.51, 18

	.type	.L.str.52,@object               # @.str.52
.L.str.52:
	.asciz	"/none:w:/bin"
	.size	.L.str.52, 13

	.type	.L.str.53,@object               # @.str.53
.L.str.53:
	.asciz	"script"
	.size	.L.str.53, 7

	.type	.L.str.54,@object               # @.str.54
.L.str.54:
	.asciz	"execlp(\"script\", \"s\", \"p\", (char *)0)"
	.size	.L.str.54, 38

	.type	.L.str.55,@object               # @.str.55
.L.str.55:
	.asciz	"plain"
	.size	.L.str.55, 6

	.type	.L.str.56,@object               # @.str.56
.L.str.56:
	.asciz	"execlp(\"plain\", \"s\", \"p\", (char *)0)"
	.size	.L.str.56, 37

	.type	.L.str.57,@object               # @.str.57
.L.str.57:
	.asciz	"system"
	.size	.L.str.57, 7

	.type	.L.str.58,@object               # @.str.58
.L.str.58:
	.asciz	"echo from the shell; exit 4"
	.size	.L.str.58, 28

	.type	.L.str.59,@object               # @.str.59
.L.str.59:
	.asciz	"kill -9 $$"
	.size	.L.str.59, 11

	.type	.L.str.60,@object               # @.str.60
.L.str.60:
	.asciz	"nothing 2>/dev/null"
	.size	.L.str.60, 20

	.type	.L.str.61,@object               # @.str.61
.L.str.61:
	.asciz	"system(0) = %d\n"
	.size	.L.str.61, 16

	.type	.L.str.62,@object               # @.str.62
.L.str.62:
	.asciz	"X=5 /proc/self/exe again >/dev/null 2>&1; echo a > w/a; cat w/a; rm w/a; ls w"
	.size	.L.str.62, 78

	.type	.L.str.63,@object               # @.str.63
.L.str.63:
	.asciz	"echo one; echo two; exit 3"
	.size	.L.str.63, 27

	.type	.L.str.64,@object               # @.str.64
.L.str.64:
	.asciz	"r"
	.size	.L.str.64, 2

	.type	.L.str.65,@object               # @.str.65
.L.str.65:
	.asciz	"read %s"
	.size	.L.str.65, 8

	.type	.L.str.66,@object               # @.str.66
.L.str.66:
	.asciz	"pclose"
	.size	.L.str.66, 7

	.type	.L.str.67,@object               # @.str.67
.L.str.67:
	.asciz	"sort; exit 2"
	.size	.L.str.67, 13

	.type	.L.str.68,@object               # @.str.68
.L.str.68:
	.asciz	"c\na\nb\n"
	.size	.L.str.68, 7

	.type	.L.str.69,@object               # @.str.69
.L.str.69:
	.asciz	"cat"
	.size	.L.str.69, 4

	.type	.L.str.70,@object               # @.str.70
.L.str.70:
	.asciz	"we"
	.size	.L.str.70, 3

	.type	.L.str.71,@object               # @.str.71
.L.str.71:
	.asciz	"first\n"
	.size	.L.str.71, 7

	.type	.L.str.72,@object               # @.str.72
.L.str.72:
	.asciz	"pclose f"
	.size	.L.str.72, 9

	.type	.L.str.73,@object               # @.str.73
.L.str.73:
	.asciz	"second\n"
	.size	.L.str.73, 8

	.type	.L.str.74,@object               # @.str.74
.L.str.74:
	.asciz	"pclose g"
	.size	.L.str.74, 9

	.type	.L.str.75,@object               # @.str.75
.L.str.75:
	.asciz	"x"
	.size	.L.str.75, 2

	.type	.L.str.76,@object               # @.str.76
.L.str.76:
	.asciz	"rw"
	.size	.L.str.76, 3

	.type	.L.str.77,@object               # @.str.77
.L.str.77:
	.asciz	"popen rw: %d %d\n"
	.size	.L.str.77, 17

	.type	.L.str.78,@object               # @.str.78
.L.str.78:
	.asciz	"popen q: %d %d\n"
	.size	.L.str.78, 16

	.type	.L.str.79,@object               # @.str.79
.L.str.79:
	.asciz	"while :; do echo y; done"
	.size	.L.str.79, 25

	.type	.L.str.80,@object               # @.str.80
.L.str.80:
	.asciz	"got %s"
	.size	.L.str.80, 7

	.type	.L.str.81,@object               # @.str.81
.L.str.81:
	.asciz	"w/out"
	.size	.L.str.81, 6

	.type	.L.str.82,@object               # @.str.82
.L.str.82:
	.asciz	"sh"
	.size	.L.str.82, 3

	.type	.L.str.83,@object               # @.str.83
.L.str.83:
	.asciz	"-c"
	.size	.L.str.83, 3

	.type	.L.str.84,@object               # @.str.84
.L.str.84:
	.asciz	"echo to a file; echo and err >&2; exit 6"
	.size	.L.str.84, 41

	.type	.L__const.main.sh,@object       # @__const.main.sh
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
.L__const.main.sh:
	.word	.L.str.82
	.word	.L.str.83
	.word	.L.str.84
	.word	0
	.size	.L__const.main.sh, 16

	.type	.L.str.85,@object               # @.str.85
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.85:
	.asciz	"/bin/sh"
	.size	.L.str.85, 8

	.type	.L.str.86,@object               # @.str.86
.L.str.86:
	.asciz	"spawn %d\n"
	.size	.L.str.86, 10

	.type	.L.str.87,@object               # @.str.87
.L.str.87:
	.asciz	"spawned"
	.size	.L.str.87, 8

	.type	.L.str.88,@object               # @.str.88
.L.str.88:
	.asciz	"cat w/out"
	.size	.L.str.88, 10

	.type	.L__const.main.cat,@object      # @__const.main.cat
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
.L__const.main.cat:
	.word	.L.str.69
	.word	.L.str.53
	.word	0
	.size	.L__const.main.cat, 12

	.type	.L.str.89,@object               # @.str.89
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.89:
	.asciz	"spawnp %d\n"
	.size	.L.str.89, 11

	.type	.L.str.90,@object               # @.str.90
.L.str.90:
	.asciz	"missing"
	.size	.L.str.90, 8

	.type	.L.str.91,@object               # @.str.91
.L.str.91:
	.asciz	"spawnp %d"
	.size	.L.str.91, 10

	.type	.L.str.92,@object               # @.str.92
.L.str.92:
	.asciz	" id %d\n"
	.size	.L.str.92, 8

	.type	.L.str.93,@object               # @.str.93
.L.str.93:
	.asciz	"missing %d, plain %d\n"
	.size	.L.str.93, 22

	.type	.L.str.94,@object               # @.str.94
.L.str.94:
	.asciz	"/none"
	.size	.L.str.94, 6

	.type	.L.str.95,@object               # @.str.95
.L.str.95:
	.asciz	"script %d\n"
	.size	.L.str.95, 11

	.type	.L.str.96,@object               # @.str.96
.L.str.96:
	.asciz	"mask"
	.size	.L.str.96, 5

	.type	.L.str.97,@object               # @.str.97
.L.str.97:
	.asciz	"default"
	.size	.L.str.97, 8

	.type	.L.str.98,@object               # @.str.98
.L.str.98:
	.asciz	"cloexec %d\n"
	.size	.L.str.98, 12

	.type	.L.str.99,@object               # @.str.99
.L.str.99:
	.asciz	"pipe"
	.size	.L.str.99, 5

	.type	.L__const.main.more,@object     # @__const.main.more
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
.L__const.main.more:
	.word	.L.str.3
	.word	.L.str
	.word	.L.str.99
	.word	0
	.size	.L__const.main.more, 16

	.type	.L.str.100,@object              # @.str.100
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.100:
	.asciz	"broken pipe"
	.size	.L.str.100, 12

	.type	.L.str.102,@object              # @.str.102
.L.str.102:
	.asciz	"rm -rf w; echo replaced $1; exit 21"
	.size	.L.str.102, 36

	.type	.L.str.103,@object              # @.str.103
.L.str.103:
	.asciz	"y"
	.size	.L.str.103, 2

	.type	.L.str.104,@object              # @.str.104
.L.str.104:
	.asciz	"again: %d args"
	.size	.L.str.104, 15

	.type	.L.str.105,@object              # @.str.105
.L.str.105:
	.asciz	" [%s]"
	.size	.L.str.105, 6

	.type	.L.str.106,@object              # @.str.106
.L.str.106:
	.asciz	"X"
	.size	.L.str.106, 2

	.type	.L.str.107,@object              # @.str.107
.L.str.107:
	.asciz	", X=%s, %d variables, 10 %s, 12 %s"
	.size	.L.str.107, 35

	.type	.L.str.108,@object              # @.str.108
.L.str.108:
	.asciz	"none"
	.size	.L.str.108, 5

	.type	.L.str.109,@object              # @.str.109
.L.str.109:
	.asciz	"blocked"
	.size	.L.str.109, 8

	.type	.L.str.110,@object              # @.str.110
.L.str.110:
	.asciz	"open"
	.size	.L.str.110, 5

	.type	.L.str.111,@object              # @.str.111
.L.str.111:
	.asciz	", usr1 %s, pid %s, fd 9 %s\n"
	.size	.L.str.111, 28

	.type	.L.str.112,@object              # @.str.112
.L.str.112:
	.asciz	"ignored"
	.size	.L.str.112, 8

	.type	.L.str.113,@object              # @.str.113
.L.str.113:
	.asciz	"usual"
	.size	.L.str.113, 6

	.type	.L.str.114,@object              # @.str.114
.L.str.114:
	.asciz	"ok"
	.size	.L.str.114, 3

	.type	.L.str.115,@object              # @.str.115
.L.str.115:
	.asciz	"bad"
	.size	.L.str.115, 4

	.type	.L.str.116,@object              # @.str.116
.L.str.116:
	.asciz	"shut"
	.size	.L.str.116, 5

	.type	.L.str.117,@object              # @.str.117
.L.str.117:
	.asciz	"more\n"
	.size	.L.str.117, 6

	.type	.L.str.118,@object              # @.str.118
.L.str.118:
	.asciz	"%s: exit %d\n"
	.size	.L.str.118, 13

	.type	.L.str.119,@object              # @.str.119
.L.str.119:
	.asciz	"%s: signal %d\n"
	.size	.L.str.119, 15

	.type	.Lstr,@object                   # @str
.Lstr:
	.asciz	"last"
	.size	.Lstr, 5

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
