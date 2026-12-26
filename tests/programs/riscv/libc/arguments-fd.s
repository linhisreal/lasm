# exit: 0
	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"arguments.cpp"
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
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
	lui	a1, %hi(stderr)
	lw	a2, %lo(stderr)(a1)
	mv	s2, a0
	lui	a0, %hi(.L.str.50)
	addi	a0, a0, %lo(.L.str.50)
	lui	a1, %hi(.L.str.51)
	addi	a1, a1, %lo(.L.str.51)
	call	freopen64
	lui	a0, %hi(.L__const.main.all)
	addi	s1, a0, %lo(.L__const.main.all)
	addi	s0, s1, 200
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	lw	a0, 0(s1)
	call	_ZL5wordsPKc
	addi	s1, s1, 4
	bne	s1, s0, .LBB0_1
# %bb.2:
	li	a0, 1
	bge	a0, s2, .LBB0_6
# %bb.3:
	lui	a0, %hi(.L.str.52)
	addi	a0, a0, %lo(.L.str.52)
	call	_ZL5wordsPKc
	lui	a0, %hi(.L.str.54)
	addi	a0, a0, %lo(.L.str.54)
	call	getenv
	bnez	a0, .LBB0_5
# %bb.4:
	lui	a0, %hi(.L.str.55)
	addi	a0, a0, %lo(.L.str.55)
.LBB0_5:
	call	puts
	j	.LBB0_7
.LBB0_6:
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	call	fflush
	lui	a0, %hi(.L.str.54)
	addi	a0, a0, %lo(.L.str.54)
	call	unsetenv
	lui	a0, %hi(.L.str.56)
	addi	a0, a0, %lo(.L.str.56)
	lui	a1, %hi(.L.str.57)
	addi	a1, a1, %lo(.L.str.57)
	lui	a2, %hi(.L.str.58)
	addi	a2, a2, %lo(.L.str.58)
	lui	a3, %hi(.L.str.59)
	addi	a3, a3, %lo(.L.str.59)
	lui	a4, %hi(.L.str.60)
	addi	a4, a4, %lo(.L.str.60)
	lui	a5, %hi(.L.str.61)
	addi	a5, a5, %lo(.L.str.61)
	li	a6, 0
	call	execl
.LBB0_7:
	li	a0, 0
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	lw	s2, 0(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL5wordsPKc
	.type	_ZL5wordsPKc,@function
_ZL5wordsPKc:                           # @_ZL5wordsPKc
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
	mv	s1, a0
	sw	zero, 8(sp)
	sw	zero, 4(sp)
	sw	zero, 0(sp)
	mv	a1, sp
	li	a2, 0
	call	wordexp
	mv	s2, a0
	lui	a0, %hi(.L.str.62)
	addi	a0, a0, %lo(.L.str.62)
	mv	a1, s1
	mv	a2, s2
	call	printf
	bnez	s2, .LBB1_4
# %bb.1:
	lw	a0, 0(sp)
	beqz	a0, .LBB1_4
# %bb.2:
	li	s0, 0
	li	s1, 0
	lui	a0, %hi(.L.str.63)
	addi	s3, a0, %lo(.L.str.63)
.LBB1_3:                                # =>This Inner Loop Header: Depth=1
	lw	a0, 4(sp)
	add	a0, a0, s0
	lw	a1, 0(a0)
	mv	a0, s3
	call	printf
	lw	a0, 0(sp)
	addi	s1, s1, 1
	addi	s0, s0, 4
	bltu	s1, a0, .LBB1_3
.LBB1_4:
	li	a0, 10
	call	putchar
	bnez	s2, .LBB1_6
# %bb.5:
	mv	a0, sp
	call	wordfree
.LBB1_6:
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.Lfunc_end1:
	.size	_ZL5wordsPKc, .Lfunc_end1-_ZL5wordsPKc
	.cfi_endproc
                                        # -- End function
	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"$1"
	.size	.L.str, 3

	.type	.L.str.1,@object                # @.str.1
.L.str.1:
	.asciz	"$2"
	.size	.L.str.1, 3

	.type	.L.str.2,@object                # @.str.2
.L.str.2:
	.asciz	"$9"
	.size	.L.str.2, 3

	.type	.L.str.3,@object                # @.str.3
.L.str.3:
	.asciz	"$#"
	.size	.L.str.3, 3

	.type	.L.str.4,@object                # @.str.4
.L.str.4:
	.asciz	"$@"
	.size	.L.str.4, 3

	.type	.L.str.5,@object                # @.str.5
.L.str.5:
	.asciz	"$*"
	.size	.L.str.5, 3

	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"\"$@\""
	.size	.L.str.6, 5

	.type	.L.str.7,@object                # @.str.7
.L.str.7:
	.asciz	"\"a$@b\""
	.size	.L.str.7, 7

	.type	.L.str.8,@object                # @.str.8
.L.str.8:
	.asciz	"${1}"
	.size	.L.str.8, 5

	.type	.L.str.9,@object                # @.str.9
.L.str.9:
	.asciz	"${#1}"
	.size	.L.str.9, 6

	.type	.L.str.10,@object               # @.str.10
.L.str.10:
	.asciz	"${#@}"
	.size	.L.str.10, 6

	.type	.L.str.11,@object               # @.str.11
.L.str.11:
	.asciz	"${#*}"
	.size	.L.str.11, 6

	.type	.L.str.12,@object               # @.str.12
.L.str.12:
	.asciz	"${##}"
	.size	.L.str.12, 6

	.type	.L.str.13,@object               # @.str.13
.L.str.13:
	.asciz	"${2:-x}"
	.size	.L.str.13, 8

	.type	.L.str.14,@object               # @.str.14
.L.str.14:
	.asciz	"${9:-x}"
	.size	.L.str.14, 8

	.type	.L.str.15,@object               # @.str.15
.L.str.15:
	.asciz	"${1#o}"
	.size	.L.str.15, 7

	.type	.L.str.16,@object               # @.str.16
.L.str.16:
	.asciz	"${@:-q}"
	.size	.L.str.16, 8

	.type	.L.str.17,@object               # @.str.17
.L.str.17:
	.asciz	"${10}"
	.size	.L.str.17, 6

	.type	.L.str.18,@object               # @.str.18
.L.str.18:
	.asciz	"\"${@}\""
	.size	.L.str.18, 7

	.type	.L.str.19,@object               # @.str.19
.L.str.19:
	.asciz	"a$@b"
	.size	.L.str.19, 5

	.type	.L.str.20,@object               # @.str.20
.L.str.20:
	.asciz	"${1:=z}"
	.size	.L.str.20, 8

	.type	.L.str.21,@object               # @.str.21
.L.str.21:
	.asciz	"${9:=z}"
	.size	.L.str.21, 8

	.type	.L.str.22,@object               # @.str.22
.L.str.22:
	.asciz	"${#}"
	.size	.L.str.22, 5

	.type	.L.str.23,@object               # @.str.23
.L.str.23:
	.asciz	"${*}"
	.size	.L.str.23, 5

	.type	.L.str.24,@object               # @.str.24
.L.str.24:
	.asciz	"${1+y}"
	.size	.L.str.24, 7

	.type	.L.str.25,@object               # @.str.25
.L.str.25:
	.asciz	"${#9}"
	.size	.L.str.25, 6

	.type	.L.str.26,@object               # @.str.26
.L.str.26:
	.asciz	"\"\"$9"
	.size	.L.str.26, 5

	.type	.L.str.27,@object               # @.str.27
.L.str.27:
	.asciz	"\"$9\""
	.size	.L.str.27, 5

	.type	.L.str.28,@object               # @.str.28
.L.str.28:
	.asciz	"${3%t*}"
	.size	.L.str.28, 8

	.type	.L.str.29,@object               # @.str.29
.L.str.29:
	.asciz	"${@:=z}"
	.size	.L.str.29, 8

	.type	.L.str.30,@object               # @.str.30
.L.str.30:
	.asciz	"${*=z}"
	.size	.L.str.30, 7

	.type	.L.str.31,@object               # @.str.31
.L.str.31:
	.asciz	"${#:-x}"
	.size	.L.str.31, 8

	.type	.L.str.32,@object               # @.str.32
.L.str.32:
	.asciz	"${#%4}"
	.size	.L.str.32, 7

	.type	.L.str.33,@object               # @.str.33
.L.str.33:
	.asciz	"${@#o}"
	.size	.L.str.33, 7

	.type	.L.str.34,@object               # @.str.34
.L.str.34:
	.asciz	"\"${@#o}\""
	.size	.L.str.34, 9

	.type	.L.str.35,@object               # @.str.35
.L.str.35:
	.asciz	"\"${@:-x}\""
	.size	.L.str.35, 10

	.type	.L.str.36,@object               # @.str.36
.L.str.36:
	.asciz	"${@%t}"
	.size	.L.str.36, 7

	.type	.L.str.37,@object               # @.str.37
.L.str.37:
	.asciz	"${##4}"
	.size	.L.str.37, 7

	.type	.L.str.38,@object               # @.str.38
.L.str.38:
	.asciz	"${1:?m}"
	.size	.L.str.38, 8

	.type	.L.str.39,@object               # @.str.39
.L.str.39:
	.asciz	"${9:?m}"
	.size	.L.str.39, 8

	.type	.L.str.40,@object               # @.str.40
.L.str.40:
	.asciz	"${@+k}"
	.size	.L.str.40, 7

	.type	.L.str.41,@object               # @.str.41
.L.str.41:
	.asciz	"${9=q}"
	.size	.L.str.41, 7

	.type	.L.str.42,@object               # @.str.42
.L.str.42:
	.asciz	"${09}"
	.size	.L.str.42, 6

	.type	.L.str.43,@object               # @.str.43
.L.str.43:
	.asciz	"${01}"
	.size	.L.str.43, 6

	.type	.L.str.44,@object               # @.str.44
.L.str.44:
	.asciz	"\"${1}\""
	.size	.L.str.44, 7

	.type	.L.str.45,@object               # @.str.45
.L.str.45:
	.asciz	"${#1:-x}"
	.size	.L.str.45, 9

	.type	.L.str.46,@object               # @.str.46
.L.str.46:
	.asciz	"${@:?m}"
	.size	.L.str.46, 8

	.type	.L.str.47,@object               # @.str.47
.L.str.47:
	.asciz	"${1"
	.size	.L.str.47, 4

	.type	.L.str.48,@object               # @.str.48
.L.str.48:
	.asciz	"${#*%x}"
	.size	.L.str.48, 8

	.type	.L.str.49,@object               # @.str.49
.L.str.49:
	.asciz	"$1$2"
	.size	.L.str.49, 5

	.type	.L__const.main.all,@object      # @__const.main.all
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
.L__const.main.all:
	.word	.L.str
	.word	.L.str.1
	.word	.L.str.2
	.word	.L.str.3
	.word	.L.str.4
	.word	.L.str.5
	.word	.L.str.6
	.word	.L.str.7
	.word	.L.str.8
	.word	.L.str.9
	.word	.L.str.10
	.word	.L.str.11
	.word	.L.str.12
	.word	.L.str.13
	.word	.L.str.14
	.word	.L.str.15
	.word	.L.str.16
	.word	.L.str.17
	.word	.L.str.18
	.word	.L.str.19
	.word	.L.str.20
	.word	.L.str.21
	.word	.L.str.22
	.word	.L.str.23
	.word	.L.str.24
	.word	.L.str.25
	.word	.L.str.26
	.word	.L.str.27
	.word	.L.str.28
	.word	.L.str.29
	.word	.L.str.30
	.word	.L.str.31
	.word	.L.str.32
	.word	.L.str.33
	.word	.L.str.34
	.word	.L.str.35
	.word	.L.str.36
	.word	.L.str.37
	.word	.L.str.38
	.word	.L.str.39
	.word	.L.str.40
	.word	.L.str.41
	.word	.L.str.42
	.word	.L.str.43
	.word	.L.str.44
	.word	.L.str.45
	.word	.L.str.46
	.word	.L.str.47
	.word	.L.str.48
	.word	.L.str.49
	.size	.L__const.main.all, 200

	.type	.L.str.50,@object               # @.str.50
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.50:
	.asciz	"/dev/null"
	.size	.L.str.50, 10

	.type	.L.str.51,@object               # @.str.51
.L.str.51:
	.asciz	"w"
	.size	.L.str.51, 2

	.type	.L.str.52,@object               # @.str.52
.L.str.52:
	.asciz	"\"$*\""
	.size	.L.str.52, 5

	.type	.L.str.54,@object               # @.str.54
.L.str.54:
	.asciz	"9"
	.size	.L.str.54, 2

	.type	.L.str.55,@object               # @.str.55
.L.str.55:
	.asciz	"unset"
	.size	.L.str.55, 6

	.type	.L.str.56,@object               # @.str.56
.L.str.56:
	.asciz	"/proc/self/exe"
	.size	.L.str.56, 15

	.type	.L.str.57,@object               # @.str.57
.L.str.57:
	.asciz	"again"
	.size	.L.str.57, 6

	.type	.L.str.58,@object               # @.str.58
.L.str.58:
	.asciz	"one"
	.size	.L.str.58, 4

	.type	.L.str.59,@object               # @.str.59
.L.str.59:
	.asciz	"two  words"
	.size	.L.str.59, 11

	.type	.L.str.60,@object               # @.str.60
.L.str.60:
	.zero	1
	.size	.L.str.60, 1

	.type	.L.str.61,@object               # @.str.61
.L.str.61:
	.asciz	"t*st"
	.size	.L.str.61, 5

	.type	.L.str.62,@object               # @.str.62
.L.str.62:
	.asciz	"%s %d:"
	.size	.L.str.62, 7

	.type	.L.str.63,@object               # @.str.63
.L.str.63:
	.asciz	" [%s]"
	.size	.L.str.63, 6

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
