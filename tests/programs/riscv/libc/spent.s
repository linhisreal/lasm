# exit: 0
	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_c2p0"
	.file	"spent.cpp"
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -256
	.cfi_def_cfa_offset 256
	sw	ra, 252(sp)                     # 4-byte Folded Spill
	sw	s0, 248(sp)                     # 4-byte Folded Spill
	sw	s1, 244(sp)                     # 4-byte Folded Spill
	sw	s2, 240(sp)                     # 4-byte Folded Spill
	sw	s3, 236(sp)                     # 4-byte Folded Spill
	sw	s4, 232(sp)                     # 4-byte Folded Spill
	sw	s5, 228(sp)                     # 4-byte Folded Spill
	sw	s6, 224(sp)                     # 4-byte Folded Spill
	sw	s7, 220(sp)                     # 4-byte Folded Spill
	sw	s8, 216(sp)                     # 4-byte Folded Spill
	sw	s9, 212(sp)                     # 4-byte Folded Spill
	sw	s10, 208(sp)                    # 4-byte Folded Spill
	sw	s11, 204(sp)                    # 4-byte Folded Spill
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
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	li	a2, 2
	li	a1, 0
	li	a3, 0
	call	setvbuf
	li	a0, 1
	addi	a1, sp, 16
	call	clock_gettime
	lw	a0, 16(sp)
	lw	a1, 20(sp)
	call	__floatdidf
	lw	a2, 24(sp)
	mv	s0, a0
	mv	s1, a1
	mv	a0, a2
	call	__floatsidf
	lui	a2, 269533
	addi	s6, a2, -667
	li	a2, 0
	mv	a3, s6
	call	__divdf3
	mv	a2, s0
	mv	a3, s1
	call	__adddf3
	mv	s7, a0
	mv	s4, a1
	li	a0, 2
	addi	a1, sp, 16
	call	clock_gettime
	lw	a0, 16(sp)
	lw	a1, 20(sp)
	call	__floatdidf
	lw	a2, 24(sp)
	mv	s0, a0
	mv	s1, a1
	mv	a0, a2
	call	__floatsidf
	li	a2, 0
	mv	a3, s6
	call	__divdf3
	mv	a2, s0
	mv	a3, s1
	call	__adddf3
	mv	s3, a0
	mv	s2, a1
	call	clock
	mv	s5, a0
	lui	a0, 37
	addi	a0, a0, -1552
	call	usleep
	li	a0, 1
	addi	a1, sp, 16
	call	clock_gettime
	lw	a0, 16(sp)
	lw	a1, 20(sp)
	call	__floatdidf
	lw	a2, 24(sp)
	mv	s0, a0
	mv	s1, a1
	mv	a0, a2
	call	__floatsidf
	li	a2, 0
	mv	a3, s6
	call	__divdf3
	mv	a2, s0
	mv	a3, s1
	call	__adddf3
	mv	a2, s7
	mv	a3, s4
	call	__subdf3
	lui	s9, 209715
	addi	a2, s9, 819
	lui	a3, 261171
	addi	s4, a3, 819
	mv	a3, s4
	call	__gedf2
	slti	a0, a0, 0
	xori	s7, a0, 1
	li	a0, 2
	addi	a1, sp, 16
	call	clock_gettime
	lw	a0, 16(sp)
	lw	a1, 20(sp)
	call	__floatdidf
	lw	a2, 24(sp)
	mv	s1, a0
	mv	s0, a1
	mv	a0, a2
	call	__floatsidf
	li	a2, 0
	mv	a3, s6
	call	__divdf3
	mv	a2, s1
	mv	a3, s0
	call	__adddf3
	mv	a2, s3
	mv	a3, s2
	call	__subdf3
	lui	a2, 629146
	addi	s8, a2, -1638
	lui	a2, 261018
	addi	a3, a2, -1639
	mv	a2, s8
	call	__ltdf2
	slti	s0, a0, 0
	call	clock
	sub	a0, a0, s5
	lui	a1, 24
	addi	a1, a1, 1696
	slt	a3, a0, a1
	lui	a0, %hi(.L.str)
	addi	a0, a0, %lo(.L.str)
	mv	a1, s7
	mv	a2, s0
	call	printf
	lui	a0, 260762
	addi	s5, a0, -1639
	mv	a0, s8
	mv	a1, s5
	call	_ZL4spind
	li	a0, 2
	addi	a1, sp, 16
	call	clock_gettime
	lw	a0, 16(sp)
	lw	a1, 20(sp)
	call	__floatdidf
	lw	a2, 24(sp)
	mv	s0, a0
	mv	s1, a1
	mv	a0, a2
	call	__floatsidf
	li	a2, 0
	mv	a3, s6
	call	__divdf3
	mv	a2, s0
	mv	a3, s1
	call	__adddf3
	mv	a2, s3
	mv	a3, s2
	call	__subdf3
	mv	s0, a0
	mv	s1, a1
	lui	a0, 125829
	addi	a2, a0, 492
	lui	a0, 260639
	addi	a3, a0, -1147
	mv	a0, s0
	call	__gtdf2
	sgtz	s7, a0
	addi	a2, s9, 820
	mv	a0, s0
	mv	a1, s1
	mv	a3, s4
	call	__ltdf2
	slti	a0, a0, 0
	and	a0, s7, a0
	bnez	a0, .LBB0_2
# %bb.1:
	lui	a0, %hi(.L.str.25)
	addi	a1, a0, %lo(.L.str.25)
	j	.LBB0_3
.LBB0_2:
	lui	a0, %hi(.L.str.24)
	addi	a1, a0, %lo(.L.str.24)
.LBB0_3:
	lui	a0, %hi(.L.str.1)
	addi	a0, a0, %lo(.L.str.1)
	call	printf
	li	a0, 3
	addi	a1, sp, 16
	call	clock_gettime
	lw	a0, 16(sp)
	lw	a1, 20(sp)
	call	__floatdidf
	lw	a2, 24(sp)
	mv	s0, a0
	mv	s1, a1
	mv	a0, a2
	call	__floatsidf
	li	a2, 0
	mv	a3, s6
	call	__divdf3
	mv	a2, s0
	mv	a3, s1
	call	__adddf3
	mv	a2, s3
	mv	a3, s2
	call	__subdf3
	mv	a2, s8
	mv	a3, s5
	call	__gedf2
	slti	a0, a0, 0
	xori	a1, a0, 1
	lui	a0, %hi(.L.str.2)
	addi	a0, a0, %lo(.L.str.2)
	call	printf
	lui	a0, %hi(_ZL4ringi)
	addi	a1, a0, %lo(_ZL4ringi)
	sw	a1, 12(sp)                      # 4-byte Folded Spill
	li	a0, 26
	call	signal
	sw	zero, 44(sp)
	lui	a0, 7
	addi	a0, a0, 1328
	sw	a0, 8(sp)                       # 4-byte Folded Spill
	sw	a0, 40(sp)
	sw	zero, 36(sp)
	sw	zero, 32(sp)
	sw	zero, 28(sp)
	sw	zero, 24(sp)
	sw	zero, 20(sp)
	sw	zero, 16(sp)
	li	a0, 1
	addi	a1, sp, 16
	li	a2, 0
	call	setitimer
	mv	a1, a0
	lui	a0, %hi(.L.str.3)
	addi	s3, a0, %lo(.L.str.3)
	mv	a0, s3
	call	printf
	li	a0, 1
	addi	a1, sp, 168
	call	getitimer
	lw	a0, 192(sp)
	lw	a1, 196(sp)
	seqz	a2, a0
	sub	a1, a1, a2
	addi	a0, a0, -1
	srli	a2, a1, 6
	seqz	a2, a2
	slli	a1, a1, 26
	srli	a0, a0, 6
	or	a0, a0, a1
	sltiu	a1, a0, 625
	and	a1, a1, a2
	lui	a0, %hi(.L.str.4)
	addi	s4, a0, %lo(.L.str.4)
	mv	a0, s4
	call	printf
	lui	a0, 15
	addi	s5, a0, -1440
	mv	a0, s5
	call	usleep
	lui	a0, %hi(_ZL4rung)
	addi	s1, a0, %lo(_ZL4rung)
	lw	a1, 104(s1)
	lui	a0, %hi(.L.str.5)
	addi	s6, a0, %lo(.L.str.5)
	mv	a0, s6
	call	printf
	lui	a0, 964690
	addi	s7, a0, -328
	lui	a0, 260844
	addi	s8, a0, -1967
	mv	a0, s7
	mv	a1, s8
	call	_ZL4spind
	li	a0, 1
	addi	a1, sp, 168
	call	getitimer
	lw	a1, 104(s1)
	lw	a2, 192(sp)
	lui	a0, %hi(.L.str.6)
	addi	s9, a0, %lo(.L.str.6)
	mv	a0, s9
	call	printf
	sw	zero, 164(sp)
	lui	a0, 2
	addi	s2, a0, 1808
	sw	s2, 160(sp)
	sw	zero, 156(sp)
	sw	zero, 152(sp)
	sw	zero, 148(sp)
	sw	s2, 144(sp)
	sw	zero, 140(sp)
	sw	zero, 136(sp)
	sw	zero, 132(sp)
	sw	zero, 128(sp)
	sw	zero, 124(sp)
	sw	zero, 120(sp)
	sw	zero, 116(sp)
	sw	zero, 112(sp)
	sw	zero, 108(sp)
	sw	zero, 104(sp)
	li	a0, 1
	addi	a1, sp, 136
	li	a2, 0
	call	setitimer
	lui	a0, 293601
	addi	s10, a0, 1147
	lui	a0, 260936
	addi	s11, a0, -1311
	mv	a0, s10
	mv	a1, s11
	call	_ZL4spind
	li	a0, 1
	addi	a1, sp, 104
	addi	a2, sp, 168
	call	setitimer
	lw	a0, 104(s1)
	lw	a2, 176(sp)
	slti	a0, a0, 4
	xori	a1, a0, 1
	lui	a0, %hi(.L.str.7)
	addi	s0, a0, %lo(.L.str.7)
	mv	a0, s0
	call	printf
	li	a0, 27
	lw	a1, 12(sp)                      # 4-byte Folded Reload
	call	signal
	sw	zero, 44(sp)
	lw	a0, 8(sp)                       # 4-byte Folded Reload
	sw	a0, 40(sp)
	sw	zero, 36(sp)
	sw	zero, 32(sp)
	sw	zero, 28(sp)
	sw	zero, 24(sp)
	sw	zero, 20(sp)
	sw	zero, 16(sp)
	li	a0, 2
	addi	a1, sp, 16
	li	a2, 0
	call	setitimer
	mv	a1, a0
	mv	a0, s3
	call	printf
	li	a0, 2
	addi	a1, sp, 168
	call	getitimer
	lw	a0, 192(sp)
	lw	a1, 196(sp)
	seqz	a2, a0
	sub	a1, a1, a2
	addi	a0, a0, -1
	srli	a2, a1, 6
	seqz	a2, a2
	slli	a1, a1, 26
	srli	a0, a0, 6
	or	a0, a0, a1
	sltiu	a1, a0, 625
	and	a1, a1, a2
	mv	a0, s4
	call	printf
	mv	a0, s5
	call	usleep
	lw	a1, 108(s1)
	mv	a0, s6
	call	printf
	mv	a0, s7
	mv	a1, s8
	call	_ZL4spind
	li	a0, 2
	addi	a1, sp, 168
	call	getitimer
	lw	a1, 108(s1)
	lw	a2, 192(sp)
	mv	a0, s9
	call	printf
	sw	zero, 164(sp)
	sw	s2, 160(sp)
	sw	zero, 156(sp)
	sw	zero, 152(sp)
	sw	zero, 148(sp)
	sw	s2, 144(sp)
	sw	zero, 140(sp)
	sw	zero, 136(sp)
	sw	zero, 132(sp)
	sw	zero, 128(sp)
	sw	zero, 124(sp)
	sw	zero, 120(sp)
	sw	zero, 116(sp)
	sw	zero, 112(sp)
	sw	zero, 108(sp)
	sw	zero, 104(sp)
	li	a0, 2
	addi	a1, sp, 136
	li	a2, 0
	call	setitimer
	mv	a0, s10
	mv	a1, s11
	call	_ZL4spind
	li	a0, 2
	addi	a1, sp, 104
	addi	a2, sp, 168
	call	setitimer
	lw	a0, 108(s1)
	lw	a2, 176(sp)
	slti	a0, a0, 4
	xori	a1, a0, 1
	mv	a0, s0
	call	printf
	li	a0, 3
	li	a1, 0
	li	a2, 0
	call	setitimer
	mv	a1, a0
	lui	a0, %hi(.L.str.8)
	addi	a0, a0, %lo(.L.str.8)
	call	printf
	call	__errno_location
	mv	s2, a0
	lw	a0, 0(a0)
	addi	a0, a0, -22
	seqz	a1, a0
	lui	a0, %hi(.L.str.9)
	addi	a0, a0, %lo(.L.str.9)
	call	printf
	call	fork
	beqz	a0, .LBB0_13
# %bb.4:
	li	a0, -1
	addi	a1, sp, 16
	call	getrusage
	lw	a0, 16(sp)
	lw	a1, 20(sp)
	lw	s1, 24(sp)
	lw	s0, 28(sp)
	call	__floatdidf
	mv	s3, a0
	mv	s4, a1
	mv	a0, s1
	mv	a1, s0
	call	__floatdidf
	lui	a2, 266984
	addi	s5, a2, 1152
	li	a2, 0
	mv	a3, s5
	call	__divdf3
	mv	a2, s3
	mv	a3, s4
	call	__adddf3
	lui	a3, 263568
	li	a2, 0
	call	__muldf3
	call	__fixdfsi
	mv	a1, a0
	lui	a0, %hi(.L.str.11)
	addi	a0, a0, %lo(.L.str.11)
	call	printf
	li	a0, 0
	call	wait
	li	a0, -1
	addi	a1, sp, 16
	call	getrusage
	lw	a0, 16(sp)
	lw	a1, 20(sp)
	lw	s0, 24(sp)
	lw	s1, 28(sp)
	call	__floatdidf
	mv	s3, a0
	mv	s4, a1
	mv	a0, s0
	mv	a1, s1
	call	__floatdidf
	li	a2, 0
	mv	a3, s5
	call	__divdf3
	mv	a2, s3
	mv	a3, s4
	call	__adddf3
	lw	a2, 32(sp)
	lw	a3, 36(sp)
	lw	s0, 40(sp)
	lw	s1, 44(sp)
	mv	s3, a0
	mv	s4, a1
	mv	a0, a2
	mv	a1, a3
	call	__floatdidf
	mv	s6, a0
	mv	s7, a1
	mv	a0, s0
	mv	a1, s1
	call	__floatdidf
	li	a2, 0
	mv	a3, s5
	call	__divdf3
	mv	a2, s6
	mv	a3, s7
	call	__adddf3
	mv	a2, a0
	mv	a3, a1
	mv	a0, s3
	mv	a1, s4
	call	__adddf3
	mv	s0, a0
	mv	s1, a1
	lui	a0, 125829
	addi	a2, a0, 492
	lui	a0, 260639
	addi	a3, a0, -1147
	mv	a0, s0
	call	__gtdf2
	sgtz	s3, a0
	lui	a0, 209715
	addi	a2, a0, 820
	lui	a0, 261171
	addi	a3, a0, 819
	mv	a0, s0
	mv	a1, s1
	call	__ltdf2
	slti	a0, a0, 0
	and	a0, s3, a0
	bnez	a0, .LBB0_6
# %bb.5:
	lui	a0, %hi(.L.str.25)
	addi	a1, a0, %lo(.L.str.25)
	j	.LBB0_7
.LBB0_6:
	lui	a0, %hi(.L.str.24)
	addi	a1, a0, %lo(.L.str.24)
.LBB0_7:
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	call	printf
	addi	a1, sp, 16
	li	a0, 0
	call	getrusage
	lw	a0, 16(sp)
	lw	a1, 20(sp)
	lw	s0, 24(sp)
	lw	s1, 28(sp)
	call	__floatdidf
	mv	s3, a0
	mv	s4, a1
	mv	a0, s0
	mv	a1, s1
	call	__floatdidf
	li	a2, 0
	mv	a3, s5
	call	__divdf3
	mv	a2, s3
	mv	a3, s4
	call	__adddf3
	lw	a2, 32(sp)
	lw	a3, 36(sp)
	lw	s0, 40(sp)
	lw	s1, 44(sp)
	mv	s3, a0
	mv	s4, a1
	mv	a0, a2
	mv	a1, a3
	call	__floatdidf
	mv	s6, a0
	mv	s7, a1
	mv	a0, s0
	mv	a1, s1
	call	__floatdidf
	li	a2, 0
	mv	a3, s5
	call	__divdf3
	mv	a2, s6
	mv	a3, s7
	call	__adddf3
	mv	a2, a0
	mv	a3, a1
	mv	a0, s3
	mv	a1, s4
	call	__adddf3
	lui	a3, 261376
	li	a2, 0
	call	__gtdf2
	sgtz	a1, a0
	lui	a0, %hi(.L.str.13)
	addi	a0, a0, %lo(.L.str.13)
	call	printf
	addi	a0, sp, 136
	call	times
	lw	a2, 136(sp)
	lw	a3, 140(sp)
	sgtz	a1, a0
	lw	a0, 144(sp)
	lw	a4, 148(sp)
	add	a2, a2, a3
	slti	a2, a2, 25
	xori	a2, a2, 1
	add	a0, a0, a4
	slti	a0, a0, 4
	xori	a3, a0, 1
	lui	a0, %hi(.L.str.14)
	addi	a0, a0, %lo(.L.str.14)
	call	printf
	li	a0, 7
	addi	a1, sp, 16
	call	getrusage
	lw	a2, 0(s2)
	mv	a1, a0
	addi	a2, a2, -22
	seqz	a2, a2
	lui	a0, %hi(.L.str.15)
	addi	a0, a0, %lo(.L.str.15)
	call	printf
	li	a0, 27
	li	s0, 27
	li	a1, 0
	call	signal
	call	fork
	bnez	a0, .LBB0_9
# %bb.8:
	sw	zero, 196(sp)
	sw	zero, 188(sp)
	sw	zero, 184(sp)
	sw	zero, 180(sp)
	sw	zero, 176(sp)
	sw	zero, 172(sp)
	sw	zero, 168(sp)
	lui	a0, 5
	addi	a0, a0, -480
	sw	a0, 192(sp)
	li	a0, 2
	addi	a1, sp, 168
	li	a2, 0
	call	setitimer
	lui	a0, %hi(.L.str.17)
	addi	a0, a0, %lo(.L.str.17)
	lui	a1, %hi(.L.str.18)
	addi	a1, a1, %lo(.L.str.18)
	lui	a2, %hi(.L.str.19)
	addi	a2, a2, %lo(.L.str.19)
	lui	a3, %hi(.L.str.20)
	addi	a3, a3, %lo(.L.str.20)
	li	a4, 0
	call	execl
.LBB0_9:
	addi	a0, sp, 168
	call	wait
	lw	a0, 168(sp)
	andi	a0, a0, 127
	beq	a0, s0, .LBB0_11
# %bb.10:
	lui	a0, %hi(.L.str.23)
	addi	a1, a0, %lo(.L.str.23)
	j	.LBB0_12
.LBB0_11:
	lui	a0, %hi(.L.str.22)
	addi	a1, a0, %lo(.L.str.22)
.LBB0_12:
	lui	a0, %hi(.L.str.21)
	addi	a0, a0, %lo(.L.str.21)
	call	printf
	li	a0, 0
	lw	ra, 252(sp)                     # 4-byte Folded Reload
	lw	s0, 248(sp)                     # 4-byte Folded Reload
	lw	s1, 244(sp)                     # 4-byte Folded Reload
	lw	s2, 240(sp)                     # 4-byte Folded Reload
	lw	s3, 236(sp)                     # 4-byte Folded Reload
	lw	s4, 232(sp)                     # 4-byte Folded Reload
	lw	s5, 228(sp)                     # 4-byte Folded Reload
	lw	s6, 224(sp)                     # 4-byte Folded Reload
	lw	s7, 220(sp)                     # 4-byte Folded Reload
	lw	s8, 216(sp)                     # 4-byte Folded Reload
	lw	s9, 212(sp)                     # 4-byte Folded Reload
	lw	s10, 208(sp)                    # 4-byte Folded Reload
	lw	s11, 204(sp)                    # 4-byte Folded Reload
	addi	sp, sp, 256
	ret
.LBB0_13:
	li	a0, 2
	call	_ZL2ati
	lui	a2, 629146
	addi	s0, a2, -1638
	lui	a2, 260762
	addi	s1, a2, -1639
	mv	a2, s0
	mv	a3, s1
	call	__ltdf2
	slti	a1, a0, 0
	lui	a0, %hi(.L.str.10)
	addi	a0, a0, %lo(.L.str.10)
	call	printf
	mv	a0, s0
	mv	a1, s1
	call	_ZL4spind
	li	a0, 0
	call	_exit
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL2ati
	.type	_ZL2ati,@function
_ZL2ati:                                # @_ZL2ati
# %bb.0:
	addi	sp, sp, -32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	mv	a1, sp
	call	clock_gettime
	lw	a0, 0(sp)
	lw	a1, 4(sp)
	call	__floatdidf
	lw	a2, 8(sp)
	mv	s0, a0
	mv	s1, a1
	mv	a0, a2
	call	__floatsidf
	lui	a2, 269533
	addi	a3, a2, -667
	li	a2, 0
	call	__divdf3
	mv	a2, s0
	mv	a3, s1
	call	__adddf3
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.Lfunc_end1:
	.size	_ZL2ati, .Lfunc_end1-_ZL2ati
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL4spind
	.type	_ZL4spind,@function
_ZL4spind:                              # @_ZL4spind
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
	mv	s2, a1
	mv	s3, a0
	li	a0, 2
	addi	a1, sp, 8
	call	clock_gettime
	lw	a0, 8(sp)
	lw	a1, 12(sp)
	call	__floatdidf
	lw	a2, 16(sp)
	mv	s0, a0
	mv	s1, a1
	mv	a0, a2
	call	__floatsidf
	lui	a2, 269533
	addi	s4, a2, -667
	li	a2, 0
	mv	a3, s4
	call	__divdf3
	mv	a2, s0
	mv	a3, s1
	call	__adddf3
	mv	s5, a0
	mv	s6, a1
	lui	s0, %hi(_ZL4work)
	li	s1, 500
.LBB2_1:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB2_3 Depth 2
	li	a0, 2
	addi	a1, sp, 8
	call	clock_gettime
	lw	a0, 8(sp)
	lw	a1, 12(sp)
	call	__floatdidf
	lw	a2, 16(sp)
	mv	s8, a0
	mv	s7, a1
	mv	a0, a2
	call	__floatsidf
	li	a2, 0
	mv	a3, s4
	call	__divdf3
	mv	a2, s8
	mv	a3, s7
	call	__adddf3
	mv	a2, s5
	mv	a3, s6
	call	__subdf3
	mv	a2, s3
	mv	a3, s2
	call	__ltdf2
	bgez	a0, .LBB2_4
# %bb.2:                                #   in Loop: Header=BB2_1 Depth=1
	li	a0, 0
.LBB2_3:                                #   Parent Loop BB2_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	a1, %lo(_ZL4work)(s0)
	add	a1, a1, a0
	addi	a0, a0, 1
	sw	a1, %lo(_ZL4work)(s0)
	bne	a0, s1, .LBB2_3
	j	.LBB2_1
.LBB2_4:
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
	addi	sp, sp, 64
	ret
.Lfunc_end2:
	.size	_ZL4spind, .Lfunc_end2-_ZL4spind
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL4ringi
	.type	_ZL4ringi,@function
_ZL4ringi:                              # @_ZL4ringi
# %bb.0:
	slli	a0, a0, 2
	lui	a1, %hi(_ZL4rung)
	addi	a1, a1, %lo(_ZL4rung)
	add	a0, a0, a1
	lw	a1, 0(a0)
	addi	a1, a1, 1
	sw	a1, 0(a0)
	ret
.Lfunc_end3:
	.size	_ZL4ringi, .Lfunc_end3-_ZL4ringi
                                        # -- End function
	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"asleep: %d, used %d, clock %d\n"
	.size	.L.str, 31

	.type	.L.str.1,@object                # @.str.1
.L.str.1:
	.asciz	"busy: %s\n"
	.size	.L.str.1, 10

	.type	.L.str.2,@object                # @.str.2
.L.str.2:
	.asciz	"thread: %d\n"
	.size	.L.str.2, 12

	.type	.L__const.main.once,@object     # @__const.main.once
	.section	.rodata.cst32,"aM",@progbits,32
	.p2align	3, 0x0
.L__const.main.once:
	.zero	16
	.quad	0                               # 0x0
	.quad	30000                           # 0x7530
	.size	.L__const.main.once, 32

	.type	.L.str.3,@object                # @.str.3
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.3:
	.asciz	"set: %d\n"
	.size	.L.str.3, 9

	.type	.L.str.4,@object                # @.str.4
.L.str.4:
	.asciz	"left: %d\n"
	.size	.L.str.4, 10

	.type	.L.str.5,@object                # @.str.5
.L.str.5:
	.asciz	"asleep: %d\n"
	.size	.L.str.5, 12

	.type	_ZL4rung,@object                # @_ZL4rung
	.local	_ZL4rung
	.comm	_ZL4rung,128,4
	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"awake: %d, left %d\n"
	.size	.L.str.6, 20

	.type	.L__const.main.often,@object    # @__const.main.often
	.section	.rodata.cst32,"aM",@progbits,32
	.p2align	3, 0x0
.L__const.main.often:
	.quad	0                               # 0x0
	.quad	10000                           # 0x2710
	.quad	0                               # 0x0
	.quad	10000                           # 0x2710
	.size	.L__const.main.often, 32

	.type	.L.str.7,@object                # @.str.7
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.7:
	.asciz	"often: %d, every %d\n"
	.size	.L.str.7, 21

	.type	.L.str.8,@object                # @.str.8
.L.str.8:
	.asciz	"fourth: %d"
	.size	.L.str.8, 11

	.type	.L.str.9,@object                # @.str.9
.L.str.9:
	.asciz	" %d\n"
	.size	.L.str.9, 5

	.type	.L.str.10,@object               # @.str.10
.L.str.10:
	.asciz	"child starts at %d\n"
	.size	.L.str.10, 20

	.type	.L.str.11,@object               # @.str.11
.L.str.11:
	.asciz	"before wait: %d\n"
	.size	.L.str.11, 17

	.type	.L.str.12,@object               # @.str.12
.L.str.12:
	.asciz	"after: %s\n"
	.size	.L.str.12, 11

	.type	.L.str.13,@object               # @.str.13
.L.str.13:
	.asciz	"own: %d\n"
	.size	.L.str.13, 9

	.type	.L.str.14,@object               # @.str.14
.L.str.14:
	.asciz	"times: %d %d %d\n"
	.size	.L.str.14, 17

	.type	.L.str.15,@object               # @.str.15
.L.str.15:
	.asciz	"bad: %d %d\n"
	.size	.L.str.15, 12

	.type	.L__const.main.once.16,@object  # @__const.main.once.16
	.section	.rodata.cst32,"aM",@progbits,32
	.p2align	3, 0x0
.L__const.main.once.16:
	.zero	16
	.quad	0                               # 0x0
	.quad	20000                           # 0x4e20
	.size	.L__const.main.once.16, 32

	.type	.L.str.17,@object               # @.str.17
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.17:
	.asciz	"/bin/sh"
	.size	.L.str.17, 8

	.type	.L.str.18,@object               # @.str.18
.L.str.18:
	.asciz	"sh"
	.size	.L.str.18, 3

	.type	.L.str.19,@object               # @.str.19
.L.str.19:
	.asciz	"-c"
	.size	.L.str.19, 3

	.type	.L.str.20,@object               # @.str.20
.L.str.20:
	.asciz	"while :; do :; done"
	.size	.L.str.20, 20

	.type	.L.str.21,@object               # @.str.21
.L.str.21:
	.asciz	"ended by %s\n"
	.size	.L.str.21, 13

	.type	.L.str.22,@object               # @.str.22
.L.str.22:
	.asciz	"SIGPROF"
	.size	.L.str.22, 8

	.type	.L.str.23,@object               # @.str.23
.L.str.23:
	.asciz	"something else"
	.size	.L.str.23, 15

	.type	_ZL4work,@object                # @_ZL4work
	.section	.sbss,"aw",@nobits
	.p2align	2, 0x0
_ZL4work:
	.word	0                               # 0x0
	.size	_ZL4work, 4

	.type	.L.str.24,@object               # @.str.24
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.24:
	.asciz	"right"
	.size	.L.str.24, 6

	.type	.L.str.25,@object               # @.str.25
.L.str.25:
	.asciz	"wrong"
	.size	.L.str.25, 6

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym _ZL4ringi
	.addrsig_sym _ZL4rung
	.addrsig_sym _ZL4work
