	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"process.c"
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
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
	lui	a0, %hi(.L__const.main.words)
	lw	a1, %lo(.L__const.main.words+4)(a0)
	lw	a0, %lo(.L__const.main.words)(a0)
	sw	a1, 12(sp)
	sw	a0, 8(sp)
	li	a0, 5
	sw	a0, 4(sp)
	li	a0, 7
	sw	a0, 0(sp)
	call	__errno_location
	sw	zero, 0(a0)
	lui	a0, %hi(.L.str.1)
	addi	s1, a0, %lo(.L.str.1)
	lui	a0, %hi(.L.str.2)
	addi	a1, a0, %lo(.L.str.2)
	mv	a0, s1
	call	popen
	snez	s0, a0
	call	__errno_location
	lw	a3, 0(a0)
	lui	a0, %hi(.L.str.3)
	addi	s10, a0, %lo(.L.str.3)
	lui	a0, %hi(.L.str.4)
	addi	a1, a0, %lo(.L.str.4)
	mv	a0, s10
	mv	a2, s0
	call	printf
	li	a0, 0
	call	fflush
	call	__errno_location
	sw	zero, 0(a0)
	lui	a0, %hi(.L.str.5)
	addi	s3, a0, %lo(.L.str.5)
	mv	a0, s1
	mv	a1, s3
	call	popen
	snez	s0, a0
	call	__errno_location
	lw	a3, 0(a0)
	lui	a0, %hi(.L.str.6)
	addi	a1, a0, %lo(.L.str.6)
	mv	a0, s10
	mv	a2, s0
	call	printf
	li	a0, 0
	call	fflush
	call	__errno_location
	sw	zero, 0(a0)
	lui	a0, %hi(.L.str.7)
	addi	a1, a0, %lo(.L.str.7)
	mv	a0, s1
	call	popen
	snez	s0, a0
	call	__errno_location
	lw	a3, 0(a0)
	lui	a0, %hi(.L.str.8)
	addi	a1, a0, %lo(.L.str.8)
	mv	a0, s10
	mv	a2, s0
	call	printf
	li	a0, 0
	call	fflush
	call	__errno_location
	sw	zero, 0(a0)
	lui	a0, %hi(.L.str.9)
	addi	a1, a0, %lo(.L.str.9)
	mv	a0, s1
	call	popen
	snez	s0, a0
	call	__errno_location
	lw	a3, 0(a0)
	lui	a0, %hi(.L.str.10)
	addi	a1, a0, %lo(.L.str.10)
	mv	a0, s10
	mv	a2, s0
	call	printf
	li	a0, 0
	call	fflush
	call	__errno_location
	sw	zero, 0(a0)
	lui	a0, %hi(.L.str.11)
	addi	s2, a0, %lo(.L.str.11)
	mv	a0, s1
	mv	a1, s2
	call	popen
	snez	s0, a0
	call	__errno_location
	lw	a3, 0(a0)
	lui	a0, %hi(.L.str.12)
	addi	a1, a0, %lo(.L.str.12)
	mv	a0, s10
	mv	a2, s0
	call	printf
	li	a0, 0
	call	fflush
	call	__errno_location
	sw	zero, 0(a0)
	lui	a0, %hi(.L.str)
	addi	s4, a0, %lo(.L.str)
	mv	a0, s1
	mv	a1, s4
	call	popen
	snez	s0, a0
	call	__errno_location
	lw	a3, 0(a0)
	lui	a0, %hi(.L.str.13)
	addi	a1, a0, %lo(.L.str.13)
	mv	a0, s10
	mv	a2, s0
	call	printf
	li	a0, 0
	call	fflush
	call	__errno_location
	sw	zero, 0(a0)
	mv	a0, s1
	call	system
	mv	s0, a0
	call	__errno_location
	lw	a3, 0(a0)
	lui	a0, %hi(.L.str.14)
	addi	a1, a0, %lo(.L.str.14)
	mv	a0, s10
	mv	a2, s0
	call	printf
	li	a0, 0
	call	fflush
	call	__errno_location
	sw	zero, 0(a0)
	li	a0, 0
	call	system
	mv	s0, a0
	call	__errno_location
	lw	a3, 0(a0)
	lui	a0, %hi(.L.str.15)
	addi	a1, a0, %lo(.L.str.15)
	mv	a0, s10
	mv	a2, s0
	call	printf
	li	a0, 0
	call	fflush
	call	__errno_location
	sw	zero, 0(a0)
	addi	a0, sp, 4
	call	wait
	mv	s0, a0
	call	__errno_location
	lw	a3, 0(a0)
	lui	a0, %hi(.L.str.16)
	addi	a1, a0, %lo(.L.str.16)
	mv	a0, s10
	mv	a2, s0
	call	printf
	li	a0, 0
	call	fflush
	call	__errno_location
	sw	zero, 0(a0)
	li	a0, -1
	addi	a1, sp, 4
	li	a2, 1
	call	waitpid
	mv	s0, a0
	call	__errno_location
	lw	a3, 0(a0)
	lui	a0, %hi(.L.str.17)
	addi	a1, a0, %lo(.L.str.17)
	mv	a0, s10
	mv	a2, s0
	call	printf
	li	a0, 0
	call	fflush
	call	__errno_location
	sw	zero, 0(a0)
	li	a0, 1
	li	a1, 0
	li	a2, 0
	call	waitpid
	mv	s0, a0
	call	__errno_location
	lw	a3, 0(a0)
	lui	a0, %hi(.L.str.18)
	addi	a1, a0, %lo(.L.str.18)
	mv	a0, s10
	mv	a2, s0
	call	printf
	li	a0, 0
	call	fflush
	lui	a0, %hi(.L.str.19)
	addi	a0, a0, %lo(.L.str.19)
	li	a1, 493
	call	mkdir
	lui	a0, %hi(.L.str.20)
	addi	s6, a0, %lo(.L.str.20)
	mv	a0, s6
	mv	a1, s3
	call	fopen
	mv	s0, a0
	lui	a0, %hi(.L.str.52)
	addi	s5, a0, %lo(.L.str.52)
	li	a1, 9
	li	a2, 1
	mv	a0, s5
	mv	a3, s0
	call	fwrite
	mv	a0, s0
	call	pclose
	mv	a1, a0
	lui	a0, %hi(.L.str.53)
	addi	s0, a0, %lo(.L.str.53)
	mv	a0, s0
	call	printf
	li	a1, 493
	mv	a0, s6
	call	chmod
	lui	a0, %hi(.L.str.21)
	addi	s9, a0, %lo(.L.str.21)
	mv	a0, s9
	mv	a1, s3
	call	fopen
	mv	s1, a0
	li	a1, 9
	li	a2, 1
	mv	a0, s5
	mv	a3, s1
	call	fwrite
	mv	a0, s1
	call	pclose
	mv	a1, a0
	mv	a0, s0
	call	printf
	li	a1, 420
	mv	a0, s9
	call	chmod
	call	__errno_location
	sw	zero, 0(a0)
	lui	a0, %hi(.L.str.22)
	addi	s3, a0, %lo(.L.str.22)
	addi	a1, sp, 8
	mv	a0, s3
	call	execv
	mv	s0, a0
	call	__errno_location
	lw	a3, 0(a0)
	lui	a0, %hi(.L.str.23)
	addi	a1, a0, %lo(.L.str.23)
	mv	a0, s10
	mv	a2, s0
	call	printf
	li	a0, 0
	call	fflush
	call	__errno_location
	sw	zero, 0(a0)
	lui	a0, %hi(.L.str.24)
	addi	a0, a0, %lo(.L.str.24)
	addi	a1, sp, 8
	call	execv
	mv	s0, a0
	call	__errno_location
	lw	a3, 0(a0)
	lui	a0, %hi(.L.str.25)
	addi	a1, a0, %lo(.L.str.25)
	mv	a0, s10
	mv	a2, s0
	call	printf
	li	a0, 0
	call	fflush
	call	__errno_location
	sw	zero, 0(a0)
	lui	a0, %hi(.L.str.26)
	addi	s5, a0, %lo(.L.str.26)
	addi	a1, sp, 8
	mv	a0, s5
	call	execv
	mv	s0, a0
	call	__errno_location
	lw	a3, 0(a0)
	lui	a0, %hi(.L.str.27)
	addi	a1, a0, %lo(.L.str.27)
	mv	a0, s10
	mv	a2, s0
	call	printf
	li	a0, 0
	call	fflush
	call	__errno_location
	sw	zero, 0(a0)
	lui	a0, %hi(.L.str.28)
	addi	a0, a0, %lo(.L.str.28)
	addi	a1, sp, 8
	call	execv
	mv	s0, a0
	call	__errno_location
	lw	a3, 0(a0)
	lui	a0, %hi(.L.str.29)
	addi	a1, a0, %lo(.L.str.29)
	mv	a0, s10
	mv	a2, s0
	call	printf
	li	a0, 0
	call	fflush
	call	__errno_location
	sw	zero, 0(a0)
	lui	a0, %hi(.L.str.30)
	addi	a0, a0, %lo(.L.str.30)
	addi	a1, sp, 8
	call	execv
	mv	s0, a0
	call	__errno_location
	lw	a3, 0(a0)
	lui	a0, %hi(.L.str.31)
	addi	a1, a0, %lo(.L.str.31)
	mv	a0, s10
	mv	a2, s0
	call	printf
	li	a0, 0
	call	fflush
	call	__errno_location
	sw	zero, 0(a0)
	mv	a0, s3
	mv	a1, s4
	li	a2, 0
	call	execl
	mv	s0, a0
	call	__errno_location
	lw	a3, 0(a0)
	lui	a0, %hi(.L.str.32)
	addi	a1, a0, %lo(.L.str.32)
	mv	a0, s10
	mv	a2, s0
	call	printf
	li	a0, 0
	call	fflush
	call	__errno_location
	lui	s1, %hi(environ)
	lw	a3, %lo(environ)(s1)
	sw	zero, 0(a0)
	mv	a0, s5
	mv	a1, s4
	li	a2, 0
	call	execle
	mv	s0, a0
	call	__errno_location
	lw	a3, 0(a0)
	lui	a0, %hi(.L.str.33)
	addi	a1, a0, %lo(.L.str.33)
	mv	a0, s10
	mv	a2, s0
	call	printf
	li	a0, 0
	call	fflush
	call	__errno_location
	sw	zero, 0(a0)
	addi	a1, sp, 8
	mv	a0, s4
	call	execvp
	mv	s0, a0
	call	__errno_location
	lw	a3, 0(a0)
	lui	a0, %hi(.L.str.34)
	addi	a1, a0, %lo(.L.str.34)
	mv	a0, s10
	mv	a2, s0
	call	printf
	li	a0, 0
	call	fflush
	call	__errno_location
	sw	zero, 0(a0)
	lui	a0, %hi(.L.str.35)
	addi	s7, a0, %lo(.L.str.35)
	addi	a1, sp, 8
	mv	a0, s7
	call	execvp
	mv	s0, a0
	call	__errno_location
	lw	a3, 0(a0)
	lui	a0, %hi(.L.str.36)
	addi	s8, a0, %lo(.L.str.36)
	mv	a0, s10
	mv	a1, s8
	mv	a2, s0
	call	printf
	li	a0, 0
	call	fflush
	call	__errno_location
	sw	zero, 0(a0)
	addi	a1, sp, 8
	mv	a0, s2
	call	execvp
	mv	s0, a0
	call	__errno_location
	lw	a3, 0(a0)
	lui	a0, %hi(.L.str.37)
	addi	a1, a0, %lo(.L.str.37)
	mv	a0, s10
	mv	a2, s0
	call	printf
	li	a0, 0
	call	fflush
	call	__errno_location
	sw	zero, 0(a0)
	addi	a1, sp, 8
	mv	a0, s9
	call	execvp
	mv	s0, a0
	call	__errno_location
	lw	a3, 0(a0)
	lui	a0, %hi(.L.str.38)
	addi	a1, a0, %lo(.L.str.38)
	mv	a0, s10
	mv	a2, s0
	call	printf
	li	a0, 0
	call	fflush
	call	__errno_location
	sw	zero, 0(a0)
	addi	a1, sp, 8
	mv	a0, s6
	call	execvp
	mv	s0, a0
	call	__errno_location
	lw	a3, 0(a0)
	lui	a0, %hi(.L.str.39)
	addi	a1, a0, %lo(.L.str.39)
	mv	a0, s10
	mv	a2, s0
	call	printf
	li	a0, 0
	call	fflush
	call	__errno_location
	sw	zero, 0(a0)
	lui	a0, %hi(.L.str.40)
	addi	s9, a0, %lo(.L.str.40)
	addi	a1, sp, 8
	mv	a0, s9
	call	execvp
	mv	s0, a0
	call	__errno_location
	lw	a3, 0(a0)
	lui	a0, %hi(.L.str.41)
	addi	s6, a0, %lo(.L.str.41)
	mv	a0, s10
	mv	a1, s6
	mv	a2, s0
	call	printf
	li	a0, 0
	call	fflush
	call	__errno_location
	sw	zero, 0(a0)
	lui	a0, %hi(.L.str.42)
	addi	a0, a0, %lo(.L.str.42)
	mv	a1, s4
	li	a2, 0
	call	execlp
	mv	s0, a0
	call	__errno_location
	lw	a3, 0(a0)
	lui	a0, %hi(.L.str.43)
	addi	a1, a0, %lo(.L.str.43)
	mv	a0, s10
	mv	a2, s0
	call	printf
	li	a0, 0
	call	fflush
	call	__errno_location
	lw	a5, %lo(environ)(s1)
	sw	zero, 0(a0)
	mv	a0, sp
	addi	a4, sp, 8
	mv	a1, s3
	li	a2, 0
	li	a3, 0
	call	posix_spawn
	mv	s0, a0
	call	__errno_location
	lw	a3, 0(a0)
	lui	a0, %hi(.L.str.44)
	addi	a1, a0, %lo(.L.str.44)
	mv	a0, s10
	mv	a2, s0
	call	printf
	li	a0, 0
	call	fflush
	call	__errno_location
	lw	a5, %lo(environ)(s1)
	sw	zero, 0(a0)
	mv	a0, sp
	addi	a4, sp, 8
	mv	a1, s5
	li	a2, 0
	li	a3, 0
	call	posix_spawn
	mv	s0, a0
	call	__errno_location
	lw	a3, 0(a0)
	lui	a0, %hi(.L.str.45)
	addi	a1, a0, %lo(.L.str.45)
	mv	a0, s10
	mv	a2, s0
	call	printf
	li	a0, 0
	call	fflush
	call	__errno_location
	lw	a5, %lo(environ)(s1)
	sw	zero, 0(a0)
	mv	a0, sp
	addi	a4, sp, 8
	mv	a1, s4
	li	a2, 0
	li	a3, 0
	call	posix_spawnp
	mv	s0, a0
	call	__errno_location
	lw	a3, 0(a0)
	lui	a0, %hi(.L.str.46)
	addi	a1, a0, %lo(.L.str.46)
	mv	a0, s10
	mv	a2, s0
	call	printf
	li	a0, 0
	call	fflush
	call	__errno_location
	lw	a5, %lo(environ)(s1)
	sw	zero, 0(a0)
	mv	a0, sp
	addi	a4, sp, 8
	mv	a1, s9
	li	a2, 0
	li	a3, 0
	call	posix_spawnp
	mv	s0, a0
	call	__errno_location
	lw	a3, 0(a0)
	lui	a0, %hi(.L.str.47)
	addi	a1, a0, %lo(.L.str.47)
	mv	a0, s10
	mv	a2, s0
	call	printf
	li	a0, 0
	call	fflush
	lui	a0, %hi(.L.str.48)
	addi	s1, a0, %lo(.L.str.48)
	lui	a0, %hi(.L.str.49)
	addi	a1, a0, %lo(.L.str.49)
	li	a2, 1
	mv	a0, s1
	call	setenv
	call	__errno_location
	sw	zero, 0(a0)
	addi	a1, sp, 8
	mv	a0, s7
	call	execvp
	mv	s0, a0
	call	__errno_location
	lw	a3, 0(a0)
	mv	a0, s10
	mv	a1, s8
	mv	a2, s0
	call	printf
	li	a0, 0
	call	fflush
	call	__errno_location
	sw	zero, 0(a0)
	addi	a1, sp, 8
	mv	a0, s9
	call	execvp
	mv	s0, a0
	call	__errno_location
	lw	a3, 0(a0)
	mv	a0, s10
	mv	a1, s6
	mv	a2, s0
	call	printf
	li	a0, 0
	call	fflush
	li	a2, 1
	mv	a0, s1
	mv	a1, s2
	call	setenv
	call	__errno_location
	sw	zero, 0(a0)
	addi	a1, sp, 8
	mv	a0, s7
	call	execvp
	mv	s0, a0
	call	__errno_location
	lw	a3, 0(a0)
	mv	a0, s10
	mv	a1, s8
	mv	a2, s0
	call	printf
	li	a0, 0
	call	fflush
	lw	a1, 4(sp)
	lw	a2, 0(sp)
	lui	a0, %hi(.L.str.50)
	addi	a0, a0, %lo(.L.str.50)
	call	printf
	call	__errno_location
	sw	zero, 0(a0)
	call	fork
	mv	s0, a0
	call	__errno_location
	lw	a3, 0(a0)
	lui	a0, %hi(.L.str.51)
	addi	a1, a0, %lo(.L.str.51)
	mv	a0, s10
	mv	a2, s0
	call	printf
	li	a0, 0
	call	fflush
	li	a0, 0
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
	addi	sp, sp, 64
	ret
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        # -- End function
	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"x"
	.size	.L.str, 2

	.type	.L__const.main.words,@object    # @__const.main.words
	.section	.rodata,"a",@progbits
	.p2align	3, 0x0
.L__const.main.words:
	.word	.L.str
	.word	0
	.size	.L__const.main.words, 8

	.type	.L.str.1,@object                # @.str.1
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.1:
	.asciz	"ls"
	.size	.L.str.1, 3

	.type	.L.str.2,@object                # @.str.2
.L.str.2:
	.asciz	"r"
	.size	.L.str.2, 2

	.type	.L.str.3,@object                # @.str.3
.L.str.3:
	.asciz	"%s = %d, errno %d\n"
	.size	.L.str.3, 19

	.type	.L.str.4,@object                # @.str.4
.L.str.4:
	.asciz	"popen(\"ls\", \"r\") != 0"
	.size	.L.str.4, 22

	.type	.L.str.5,@object                # @.str.5
.L.str.5:
	.asciz	"w"
	.size	.L.str.5, 2

	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"popen(\"ls\", \"w\") != 0"
	.size	.L.str.6, 22

	.type	.L.str.7,@object                # @.str.7
.L.str.7:
	.asciz	"re"
	.size	.L.str.7, 3

	.type	.L.str.8,@object                # @.str.8
.L.str.8:
	.asciz	"popen(\"ls\", \"re\") != 0"
	.size	.L.str.8, 23

	.type	.L.str.9,@object                # @.str.9
.L.str.9:
	.asciz	"rw"
	.size	.L.str.9, 3

	.type	.L.str.10,@object               # @.str.10
.L.str.10:
	.asciz	"popen(\"ls\", \"rw\") != 0"
	.size	.L.str.10, 23

	.type	.L.str.11,@object               # @.str.11
.L.str.11:
	.zero	1
	.size	.L.str.11, 1

	.type	.L.str.12,@object               # @.str.12
.L.str.12:
	.asciz	"popen(\"ls\", \"\") != 0"
	.size	.L.str.12, 21

	.type	.L.str.13,@object               # @.str.13
.L.str.13:
	.asciz	"popen(\"ls\", \"x\") != 0"
	.size	.L.str.13, 22

	.type	.L.str.14,@object               # @.str.14
.L.str.14:
	.asciz	"system(\"ls\")"
	.size	.L.str.14, 13

	.type	.L.str.15,@object               # @.str.15
.L.str.15:
	.asciz	"system(0)"
	.size	.L.str.15, 10

	.type	.L.str.16,@object               # @.str.16
.L.str.16:
	.asciz	"wait(&status)"
	.size	.L.str.16, 14

	.type	.L.str.17,@object               # @.str.17
.L.str.17:
	.asciz	"waitpid(-1, &status, 1)"
	.size	.L.str.17, 24

	.type	.L.str.18,@object               # @.str.18
.L.str.18:
	.asciz	"waitpid(1, 0, 0)"
	.size	.L.str.18, 17

	.type	.L.str.19,@object               # @.str.19
.L.str.19:
	.asciz	"bin"
	.size	.L.str.19, 4

	.type	.L.str.20,@object               # @.str.20
.L.str.20:
	.asciz	"bin/script"
	.size	.L.str.20, 11

	.type	.L.str.21,@object               # @.str.21
.L.str.21:
	.asciz	"bin/text"
	.size	.L.str.21, 9

	.type	.L.str.22,@object               # @.str.22
.L.str.22:
	.asciz	"/bin/x"
	.size	.L.str.22, 7

	.type	.L.str.23,@object               # @.str.23
.L.str.23:
	.asciz	"execv(\"/bin/x\", words)"
	.size	.L.str.23, 23

	.type	.L.str.24,@object               # @.str.24
.L.str.24:
	.asciz	"/bin/text"
	.size	.L.str.24, 10

	.type	.L.str.25,@object               # @.str.25
.L.str.25:
	.asciz	"execv(\"/bin/text\", words)"
	.size	.L.str.25, 26

	.type	.L.str.26,@object               # @.str.26
.L.str.26:
	.asciz	"/bin/script"
	.size	.L.str.26, 12

	.type	.L.str.27,@object               # @.str.27
.L.str.27:
	.asciz	"execv(\"/bin/script\", words)"
	.size	.L.str.27, 28

	.type	.L.str.28,@object               # @.str.28
.L.str.28:
	.asciz	"/bin"
	.size	.L.str.28, 5

	.type	.L.str.29,@object               # @.str.29
.L.str.29:
	.asciz	"execv(\"/bin\", words)"
	.size	.L.str.29, 21

	.type	.L.str.30,@object               # @.str.30
.L.str.30:
	.asciz	"/bin/text/x"
	.size	.L.str.30, 12

	.type	.L.str.31,@object               # @.str.31
.L.str.31:
	.asciz	"execv(\"/bin/text/x\", words)"
	.size	.L.str.31, 28

	.type	.L.str.32,@object               # @.str.32
.L.str.32:
	.asciz	"execl(\"/bin/x\", \"x\", (char *)0)"
	.size	.L.str.32, 32

	.type	.L.str.33,@object               # @.str.33
.L.str.33:
	.asciz	"execle(\"/bin/script\", \"x\", (char *)0, environ)"
	.size	.L.str.33, 47

	.type	.L.str.34,@object               # @.str.34
.L.str.34:
	.asciz	"execvp(\"x\", words)"
	.size	.L.str.34, 19

	.type	.L.str.35,@object               # @.str.35
.L.str.35:
	.asciz	"text"
	.size	.L.str.35, 5

	.type	.L.str.36,@object               # @.str.36
.L.str.36:
	.asciz	"execvp(\"text\", words)"
	.size	.L.str.36, 22

	.type	.L.str.37,@object               # @.str.37
.L.str.37:
	.asciz	"execvp(\"\", words)"
	.size	.L.str.37, 18

	.type	.L.str.38,@object               # @.str.38
.L.str.38:
	.asciz	"execvp(\"bin/text\", words)"
	.size	.L.str.38, 26

	.type	.L.str.39,@object               # @.str.39
.L.str.39:
	.asciz	"execvp(\"bin/script\", words)"
	.size	.L.str.39, 28

	.type	.L.str.40,@object               # @.str.40
.L.str.40:
	.asciz	"script"
	.size	.L.str.40, 7

	.type	.L.str.41,@object               # @.str.41
.L.str.41:
	.asciz	"execvp(\"script\", words)"
	.size	.L.str.41, 24

	.type	.L.str.42,@object               # @.str.42
.L.str.42:
	.asciz	"./x"
	.size	.L.str.42, 4

	.type	.L.str.43,@object               # @.str.43
.L.str.43:
	.asciz	"execlp(\"./x\", \"x\", (char *)0)"
	.size	.L.str.43, 30

	.type	.L.str.44,@object               # @.str.44
.L.str.44:
	.asciz	"posix_spawn(&id, \"/bin/x\", 0, 0, words, environ)"
	.size	.L.str.44, 49

	.type	.L.str.45,@object               # @.str.45
.L.str.45:
	.asciz	"posix_spawn(&id, \"/bin/script\", 0, 0, words, environ)"
	.size	.L.str.45, 54

	.type	.L.str.46,@object               # @.str.46
.L.str.46:
	.asciz	"posix_spawnp(&id, \"x\", 0, 0, words, environ)"
	.size	.L.str.46, 45

	.type	.L.str.47,@object               # @.str.47
.L.str.47:
	.asciz	"posix_spawnp(&id, \"script\", 0, 0, words, environ)"
	.size	.L.str.47, 50

	.type	.L.str.48,@object               # @.str.48
.L.str.48:
	.asciz	"PATH"
	.size	.L.str.48, 5

	.type	.L.str.49,@object               # @.str.49
.L.str.49:
	.asciz	"/none::bin/"
	.size	.L.str.49, 12

	.type	.L.str.50,@object               # @.str.50
.L.str.50:
	.asciz	"%d %d\n"
	.size	.L.str.50, 7

	.type	.L.str.51,@object               # @.str.51
.L.str.51:
	.asciz	"fork()"
	.size	.L.str.51, 7

	.type	.L.str.52,@object               # @.str.52
.L.str.52:
	.asciz	"a script\n"
	.size	.L.str.52, 10

	.type	.L.str.53,@object               # @.str.53
.L.str.53:
	.asciz	"pclose %d\n"
	.size	.L.str.53, 11

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
