	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"options.c"
	.globl	walk                            # -- Begin function walk
	.p2align	1
	.type	walk,@function
walk:                                   # @walk
# %bb.0:
	addi	sp, sp, -64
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
	mv	s2, a2
	mv	s3, a1
	mv	s6, a0
	li	s1, -1
	mv	a0, a2
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
	lw	a1, 0(a0)
	addi	s1, s1, 1
	addi	a0, a0, 4
	bnez	a1, .LBB0_1
# %bb.2:
	lui	a0, %hi(.L.str.5)
	addi	a0, a0, %lo(.L.str.5)
	mv	a1, s3
	call	printf
	lui	a0, %hi(optind)
	sw	zero, %lo(optind)(a0)
	lui	s8, %hi(loud)
	sw	zero, %lo(loud)(s8)
	li	s9, -1
	lui	a0, %hi(names)
	addi	s4, a0, %lo(names)
	lui	s11, %hi(optarg)
	lui	a0, %hi(.L.str.7)
	addi	s7, a0, %lo(.L.str.7)
	lui	s10, %hi(optopt)
	lui	a0, %hi(.L.str.6)
	addi	s5, a0, %lo(.L.str.6)
	j	.LBB0_4
.LBB0_3:                                #   in Loop: Header=BB0_4 Depth=1
	addi	a0, s0, -63
	lw	a1, %lo(optopt)(s10)
	lw	a5, 8(sp)
	lw	a6, %lo(loud)(s8)
	snez	a0, a0
	addi	a0, a0, -1
	and	a4, a0, a1
	mv	a0, s5
	mv	a1, s0
	call	printf
	beq	s0, s9, .LBB0_11
.LBB0_4:                                # =>This Inner Loop Header: Depth=1
	sw	s9, 8(sp)
	li	a0, 0
	call	fflush
	li	a0, 1
	beq	s6, a0, .LBB0_7
# %bb.5:                                #   in Loop: Header=BB0_4 Depth=1
	bnez	s6, .LBB0_8
# %bb.6:                                #   in Loop: Header=BB0_4 Depth=1
	mv	a0, s1
	mv	a1, s2
	mv	a2, s3
	call	getopt
	j	.LBB0_9
.LBB0_7:                                #   in Loop: Header=BB0_4 Depth=1
	addi	a4, sp, 8
	mv	a0, s1
	mv	a1, s2
	mv	a2, s3
	mv	a3, s4
	call	getopt_long
	j	.LBB0_9
.LBB0_8:                                #   in Loop: Header=BB0_4 Depth=1
	addi	a4, sp, 8
	mv	a0, s1
	mv	a1, s2
	mv	a2, s3
	mv	a3, s4
	call	getopt_long_only
.LBB0_9:                                #   in Loop: Header=BB0_4 Depth=1
	mv	s0, a0
	lw	a0, %lo(optarg)(s11)
	lui	a1, %hi(optind)
	lw	a2, %lo(optind)(a1)
	mv	a3, s7
	beqz	a0, .LBB0_3
# %bb.10:                               #   in Loop: Header=BB0_4 Depth=1
	mv	a3, a0
	j	.LBB0_3
.LBB0_11:
	li	a0, 2
	bltu	s1, a0, .LBB0_14
# %bb.12:
	addi	s0, s2, 4
	slli	s1, s1, 2
	add	s2, s2, s1
	lui	a0, %hi(.L.str.8)
	addi	s1, a0, %lo(.L.str.8)
.LBB0_13:                               # =>This Inner Loop Header: Depth=1
	lw	a1, 0(s0)
	mv	a0, s1
	call	printf
	addi	s0, s0, 4
	bne	s0, s2, .LBB0_13
.LBB0_14:
	li	a0, 10
	call	putchar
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
.Lfunc_end0:
	.size	walk, .Lfunc_end0-walk
                                        # -- End function
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -256
	sw	ra, 252(sp)                     # 4-byte Folded Spill
	sw	s0, 248(sp)                     # 4-byte Folded Spill
	sw	s1, 244(sp)                     # 4-byte Folded Spill
	sw	s2, 240(sp)                     # 4-byte Folded Spill
	li	a0, 0
	call	fflush
	li	a0, 1
	li	a1, 2
	call	dup2
	lui	a0, %hi(.Lconstinit)
	addi	a1, a0, %lo(.Lconstinit)
	addi	a0, sp, 192
	li	a2, 48
	call	memcpy
	lui	a0, %hi(.L.str.9)
	addi	a1, a0, %lo(.L.str.9)
	addi	a2, sp, 192
	li	a0, 0
	call	walk
	lui	a0, %hi(.Lconstinit.21)
	addi	a1, a0, %lo(.Lconstinit.21)
	lw	a2, 16(a1)
	sw	a2, 188(sp)
	lw	a2, 12(a1)
	lw	a3, 8(a1)
	lw	a1, 4(a1)
	lw	a0, %lo(.Lconstinit.21)(a0)
	sw	a2, 184(sp)
	sw	a3, 180(sp)
	sw	a1, 176(sp)
	sw	a0, 172(sp)
	lui	a0, %hi(.L.str.20)
	addi	a1, a0, %lo(.L.str.20)
	addi	a2, sp, 172
	li	a0, 0
	call	walk
	lui	a0, %hi(.Lconstinit.23)
	addi	a1, a0, %lo(.Lconstinit.23)
	lw	a2, 16(a1)
	sw	a2, 168(sp)
	lw	a2, 12(a1)
	lw	a3, 8(a1)
	lw	a1, 4(a1)
	lw	a0, %lo(.Lconstinit.23)(a0)
	sw	a2, 164(sp)
	sw	a3, 160(sp)
	sw	a1, 156(sp)
	sw	a0, 152(sp)
	lui	a0, %hi(.L.str.22)
	addi	a1, a0, %lo(.L.str.22)
	addi	a2, sp, 152
	li	a0, 0
	call	walk
	lui	a0, %hi(.L.str.10)
	addi	s2, a0, %lo(.L.str.10)
	sw	s2, 136(sp)
	lui	a0, %hi(.L.str.25)
	addi	s1, a0, %lo(.L.str.25)
	sw	s1, 140(sp)
	lui	a0, %hi(.L.str.14)
	addi	s0, a0, %lo(.L.str.14)
	sw	s0, 144(sp)
	sw	zero, 148(sp)
	lui	a0, %hi(.L.str.24)
	addi	a1, a0, %lo(.L.str.24)
	addi	a2, sp, 136
	li	a0, 0
	call	walk
	sw	s2, 120(sp)
	sw	s1, 124(sp)
	sw	s0, 128(sp)
	sw	zero, 132(sp)
	lui	a0, %hi(.L.str.26)
	addi	a1, a0, %lo(.L.str.26)
	addi	a2, sp, 120
	li	a0, 0
	call	walk
	lui	a0, %hi(.Lconstinit.39)
	addi	a1, a0, %lo(.Lconstinit.39)
	addi	a0, sp, 68
	li	a2, 52
	call	memcpy
	lui	a0, %hi(.L.str.27)
	addi	a1, a0, %lo(.L.str.27)
	li	a0, 1
	addi	a2, sp, 68
	call	walk
	lui	a0, %hi(.Lconstinit.45)
	addi	a1, a0, %lo(.Lconstinit.45)
	lw	a2, 24(a1)
	lw	a3, 20(a1)
	lw	a4, 16(a1)
	sw	a2, 64(sp)
	sw	a3, 60(sp)
	sw	a4, 56(sp)
	lw	a2, 12(a1)
	lw	a3, 8(a1)
	lw	a1, 4(a1)
	lw	a0, %lo(.Lconstinit.45)(a0)
	sw	a2, 52(sp)
	sw	a3, 48(sp)
	sw	a1, 44(sp)
	sw	a0, 40(sp)
	lui	a0, %hi(.L.str.40)
	addi	a1, a0, %lo(.L.str.40)
	li	a0, 1
	addi	a2, sp, 40
	call	walk
	lui	a0, %hi(.Lconstinit.52)
	addi	a1, a0, %lo(.Lconstinit.52)
	addi	a0, sp, 4
	li	a2, 36
	call	memcpy
	lui	a0, %hi(.L.str.46)
	addi	a1, a0, %lo(.L.str.46)
	li	a0, 2
	addi	a2, sp, 4
	call	walk
	li	a0, 0
	lw	ra, 252(sp)                     # 4-byte Folded Reload
	lw	s0, 248(sp)                     # 4-byte Folded Reload
	lw	s1, 244(sp)                     # 4-byte Folded Reload
	lw	s2, 240(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 256
	ret
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
                                        # -- End function
	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"all"
	.size	.L.str, 4

	.type	.L.str.1,@object                # @.str.1
.L.str.1:
	.asciz	"also"
	.size	.L.str.1, 5

	.type	.L.str.2,@object                # @.str.2
.L.str.2:
	.asciz	"file"
	.size	.L.str.2, 5

	.type	.L.str.3,@object                # @.str.3
.L.str.3:
	.asciz	"level"
	.size	.L.str.3, 6

	.type	.L.str.4,@object                # @.str.4
.L.str.4:
	.asciz	"loud"
	.size	.L.str.4, 5

	.type	loud,@object                    # @loud
	.section	.sbss,"aw",@nobits
	.globl	loud
	.p2align	2, 0x0
loud:
	.word	0                               # 0x0
	.size	loud, 4

	.type	names,@object                   # @names
	.section	.rodata,"a",@progbits
	.globl	names
	.p2align	2, 0x0
names:
	.word	.L.str
	.word	0                               # 0x0
	.word	0
	.word	97                              # 0x61
	.word	.L.str.1
	.word	1                               # 0x1
	.word	0
	.word	65                              # 0x41
	.word	.L.str.2
	.word	1                               # 0x1
	.word	0
	.word	102                             # 0x66
	.word	.L.str.3
	.word	2                               # 0x2
	.word	0
	.word	108                             # 0x6c
	.word	.L.str.4
	.word	0                               # 0x0
	.word	loud
	.word	7                               # 0x7
	.zero	16
	.size	names, 96

	.type	.L.str.5,@object                # @.str.5
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.5:
	.asciz	"-- %s\n"
	.size	.L.str.5, 7

	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"%d %d '%s' %d %d %d\n"
	.size	.L.str.6, 21

	.type	.L.str.7,@object                # @.str.7
.L.str.7:
	.zero	1
	.size	.L.str.7, 1

	.type	.L.str.8,@object                # @.str.8
.L.str.8:
	.asciz	"[%s]"
	.size	.L.str.8, 5

	.type	.L.str.9,@object                # @.str.9
.L.str.9:
	.asciz	"ab:c::"
	.size	.L.str.9, 7

	.type	.L.str.10,@object               # @.str.10
.L.str.10:
	.asciz	"prog"
	.size	.L.str.10, 5

	.type	.L.str.11,@object               # @.str.11
.L.str.11:
	.asciz	"-a"
	.size	.L.str.11, 3

	.type	.L.str.12,@object               # @.str.12
.L.str.12:
	.asciz	"one"
	.size	.L.str.12, 4

	.type	.L.str.13,@object               # @.str.13
.L.str.13:
	.asciz	"-bval"
	.size	.L.str.13, 6

	.type	.L.str.14,@object               # @.str.14
.L.str.14:
	.asciz	"-b"
	.size	.L.str.14, 3

	.type	.L.str.15,@object               # @.str.15
.L.str.15:
	.asciz	"val"
	.size	.L.str.15, 4

	.type	.L.str.16,@object               # @.str.16
.L.str.16:
	.asciz	"-c"
	.size	.L.str.16, 3

	.type	.L.str.17,@object               # @.str.17
.L.str.17:
	.asciz	"-cx"
	.size	.L.str.17, 4

	.type	.L.str.18,@object               # @.str.18
.L.str.18:
	.asciz	"two"
	.size	.L.str.18, 4

	.type	.L.str.19,@object               # @.str.19
.L.str.19:
	.asciz	"--"
	.size	.L.str.19, 3

	.type	.Lconstinit,@object             # @constinit
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
.Lconstinit:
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
	.word	.L.str.11
	.word	0
	.size	.Lconstinit, 48

	.type	.L.str.20,@object               # @.str.20
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.20:
	.asciz	"+ab:"
	.size	.L.str.20, 5

	.type	.Lconstinit.21,@object          # @constinit.21
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
.Lconstinit.21:
	.word	.L.str.10
	.word	.L.str.11
	.word	.L.str.12
	.word	.L.str.11
	.word	0
	.size	.Lconstinit.21, 20

	.type	.L.str.22,@object               # @.str.22
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.22:
	.asciz	"-ab:"
	.size	.L.str.22, 5

	.type	.Lconstinit.23,@object          # @constinit.23
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
.Lconstinit.23:
	.word	.L.str.10
	.word	.L.str.12
	.word	.L.str.11
	.word	.L.str.18
	.word	0
	.size	.Lconstinit.23, 20

	.type	.L.str.24,@object               # @.str.24
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.24:
	.asciz	"ab:"
	.size	.L.str.24, 4

	.type	.L.str.25,@object               # @.str.25
.L.str.25:
	.asciz	"-x"
	.size	.L.str.25, 3

	.type	.L.str.26,@object               # @.str.26
.L.str.26:
	.asciz	":ab:"
	.size	.L.str.26, 5

	.type	.L.str.27,@object               # @.str.27
.L.str.27:
	.asciz	"af:l::"
	.size	.L.str.27, 7

	.type	.L.str.28,@object               # @.str.28
.L.str.28:
	.asciz	"rest"
	.size	.L.str.28, 5

	.type	.L.str.29,@object               # @.str.29
.L.str.29:
	.asciz	"--all"
	.size	.L.str.29, 6

	.type	.L.str.30,@object               # @.str.30
.L.str.30:
	.asciz	"--file"
	.size	.L.str.30, 7

	.type	.L.str.31,@object               # @.str.31
.L.str.31:
	.asciz	"x"
	.size	.L.str.31, 2

	.type	.L.str.32,@object               # @.str.32
.L.str.32:
	.asciz	"--file=y"
	.size	.L.str.32, 9

	.type	.L.str.33,@object               # @.str.33
.L.str.33:
	.asciz	"--level"
	.size	.L.str.33, 8

	.type	.L.str.34,@object               # @.str.34
.L.str.34:
	.asciz	"--level=3"
	.size	.L.str.34, 10

	.type	.L.str.35,@object               # @.str.35
.L.str.35:
	.asciz	"--loud"
	.size	.L.str.35, 7

	.type	.L.str.36,@object               # @.str.36
.L.str.36:
	.asciz	"-f"
	.size	.L.str.36, 3

	.type	.L.str.37,@object               # @.str.37
.L.str.37:
	.asciz	"z"
	.size	.L.str.37, 2

	.type	.L.str.38,@object               # @.str.38
.L.str.38:
	.asciz	"-l9"
	.size	.L.str.38, 4

	.type	.Lconstinit.39,@object          # @constinit.39
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
.Lconstinit.39:
	.word	.L.str.10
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
	.word	0
	.size	.Lconstinit.39, 52

	.type	.L.str.40,@object               # @.str.40
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.40:
	.asciz	"a"
	.size	.L.str.40, 2

	.type	.L.str.41,@object               # @.str.41
.L.str.41:
	.asciz	"--al"
	.size	.L.str.41, 5

	.type	.L.str.42,@object               # @.str.42
.L.str.42:
	.asciz	"--fi=1"
	.size	.L.str.42, 7

	.type	.L.str.43,@object               # @.str.43
.L.str.43:
	.asciz	"--none"
	.size	.L.str.43, 7

	.type	.L.str.44,@object               # @.str.44
.L.str.44:
	.asciz	"--all=1"
	.size	.L.str.44, 8

	.type	.Lconstinit.45,@object          # @constinit.45
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
.Lconstinit.45:
	.word	.L.str.10
	.word	.L.str.41
	.word	.L.str.42
	.word	.L.str.43
	.word	.L.str.44
	.word	.L.str.30
	.word	0
	.size	.Lconstinit.45, 28

	.type	.L.str.46,@object               # @.str.46
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.46:
	.asciz	"af:"
	.size	.L.str.46, 4

	.type	.L.str.47,@object               # @.str.47
.L.str.47:
	.asciz	"-all"
	.size	.L.str.47, 5

	.type	.L.str.48,@object               # @.str.48
.L.str.48:
	.asciz	"-file"
	.size	.L.str.48, 6

	.type	.L.str.49,@object               # @.str.49
.L.str.49:
	.asciz	"-lo"
	.size	.L.str.49, 4

	.type	.L.str.50,@object               # @.str.50
.L.str.50:
	.asciz	"-zz"
	.size	.L.str.50, 4

	.type	.L.str.51,@object               # @.str.51
.L.str.51:
	.asciz	"end"
	.size	.L.str.51, 4

	.type	.Lconstinit.52,@object          # @constinit.52
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
.Lconstinit.52:
	.word	.L.str.10
	.word	.L.str.47
	.word	.L.str.48
	.word	.L.str.31
	.word	.L.str.11
	.word	.L.str.49
	.word	.L.str.50
	.word	.L.str.51
	.word	0
	.size	.Lconstinit.52, 36

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym loud
	.addrsig_sym names
