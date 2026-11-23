	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_c2p0"
	.file	"complex.c"
	.globl	show                            # -- Begin function show
	.p2align	1
	.type	show,@function
show:                                   # @show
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
	lw	s3, 0(a2)
	lw	s6, 4(a2)
	lw	s5, 8(a2)
	lw	s0, 12(a2)
	mv	s2, a1
	mv	s4, a0
	mv	a0, s3
	mv	a1, s6
	mv	a2, s3
	mv	a3, s6
	call	__unorddf2
	mv	s1, a0
	mv	s7, s6
	beqz	a0, .LBB0_2
# %bb.1:
	lui	s7, 524160
.LBB0_2:
	mv	a0, s5
	mv	a1, s0
	mv	a2, s5
	mv	a3, s0
	call	__unorddf2
	mv	a1, s0
	beqz	a0, .LBB0_4
# %bb.3:
	lui	a1, 524160
.LBB0_4:
	lui	a2, 524288
	addi	a2, a2, -1
	beqz	s1, .LBB0_6
# %bb.5:
	snez	a3, s1
	addi	a3, a3, -1
	and	s3, a3, s3
	and	s6, s7, a2
.LBB0_6:
	beqz	a0, .LBB0_8
# %bb.7:
	snez	a0, a0
	addi	a0, a0, -1
	and	s5, a0, s5
	and	s0, a1, a2
.LBB0_8:
	sw	s0, 4(sp)
	lui	a0, %hi(.L.str.17)
	addi	a0, a0, %lo(.L.str.17)
	sw	s5, 0(sp)
	mv	a1, s4
	mv	a2, s2
	mv	a4, s3
	mv	a5, s6
	mv	a6, s2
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
	addi	sp, sp, 48
	ret
.Lfunc_end0:
	.size	show, .Lfunc_end0-show
                                        # -- End function
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -1200
	sw	ra, 1196(sp)                    # 4-byte Folded Spill
	sw	s0, 1192(sp)                    # 4-byte Folded Spill
	sw	s1, 1188(sp)                    # 4-byte Folded Spill
	sw	s2, 1184(sp)                    # 4-byte Folded Spill
	sw	s3, 1180(sp)                    # 4-byte Folded Spill
	sw	s4, 1176(sp)                    # 4-byte Folded Spill
	sw	s5, 1172(sp)                    # 4-byte Folded Spill
	sw	s6, 1168(sp)                    # 4-byte Folded Spill
	sw	s7, 1164(sp)                    # 4-byte Folded Spill
	sw	s8, 1160(sp)                    # 4-byte Folded Spill
	sw	s9, 1156(sp)                    # 4-byte Folded Spill
	sw	s10, 1152(sp)                   # 4-byte Folded Spill
	sw	s11, 1148(sp)                   # 4-byte Folded Spill
	li	a3, 0
	lui	a0, 261632
	sw	a0, 908(sp)
	sw	zero, 904(sp)
	lui	a0, 261376
	sw	a0, 916(sp)
	sw	zero, 912(sp)
	lui	a0, 786304
	sw	a0, 924(sp)
	sw	zero, 920(sp)
	lui	a0, 262144
	sw	a0, 932(sp)
	sw	zero, 928(sp)
	lui	a0, 262272
	sw	a0, 940(sp)
	sw	zero, 936(sp)
	lui	a0, 786688
	sw	a0, 948(sp)
	sw	zero, 944(sp)
	lui	a0, 785971
	addi	a0, a0, 819
	sw	a0, 956(sp)
	lui	a0, 209715
	addi	a0, a0, 819
	sw	a0, 952(sp)
	lui	a0, 786074
	addi	a0, a0, -1639
	sw	a0, 964(sp)
	lui	a0, 849048
	addi	a0, a0, -305
	sw	a0, 960(sp)
	lui	a0, 254227
	addi	a0, a0, -501
	sw	a0, 972(sp)
	lui	a0, 950893
	addi	a0, a0, 1685
	sw	a0, 968(sp)
	lui	a0, 261888
	sw	a0, 980(sp)
	sw	zero, 976(sp)
	lui	a1, 264291
	sw	a1, 988(sp)
	sw	zero, 984(sp)
	sw	a0, 996(sp)
	sw	zero, 992(sp)
	lui	a1, 786432
	sw	a1, 1004(sp)
	sw	zero, 1000(sp)
	sw	zero, 1012(sp)
	sw	zero, 1008(sp)
	sw	a1, 1020(sp)
	sw	zero, 1016(sp)
	lui	s3, 524288
	sw	s3, 1028(sp)
	sw	zero, 1024(sp)
	sw	zero, 1036(sp)
	sw	zero, 1032(sp)
	sw	s3, 1044(sp)
	sw	zero, 1040(sp)
	sw	a0, 1052(sp)
	sw	zero, 1048(sp)
	sw	zero, 1060(sp)
	sw	zero, 1056(sp)
	lui	a1, 431950
	addi	a1, a1, 1816
	sw	a1, 1068(sp)
	lui	a1, 884086
	addi	a1, a1, 602
	sw	a1, 1064(sp)
	lui	a2, 956238
	addi	a2, a2, 1816
	sw	a2, 1076(sp)
	sw	a1, 1072(sp)
	lui	a1, 524032
	sw	a1, 1084(sp)
	sw	zero, 1080(sp)
	sw	a0, 1092(sp)
	sw	zero, 1088(sp)
	lui	a0, 1048320
	sw	a0, 1100(sp)
	sw	zero, 1096(sp)
	sw	a1, 1108(sp)
	sw	zero, 1104(sp)
	sw	zero, 1116(sp)
	sw	zero, 1112(sp)
	lui	a0, 524160
	sw	a0, 1124(sp)
	sw	zero, 1120(sp)
	sw	a0, 1132(sp)
	sw	zero, 1128(sp)
	sw	zero, 1140(sp)
	sw	zero, 1136(sp)
	addi	s3, s3, -1
	sw	s3, 76(sp)                      # 4-byte Folded Spill
	lui	a0, %hi(.L.str.17)
	addi	a0, a0, %lo(.L.str.17)
	sw	a0, 72(sp)                      # 4-byte Folded Spill
	lui	a0, %hi(.L.str.18)
	addi	a0, a0, %lo(.L.str.18)
	sw	a0, 68(sp)                      # 4-byte Folded Spill
	lui	a0, %hi(.L.str.19)
	addi	a0, a0, %lo(.L.str.19)
	sw	a0, 16(sp)                      # 4-byte Folded Spill
	lui	a0, %hi(all)
	addi	a0, a0, %lo(all)
	sw	a0, 24(sp)                      # 4-byte Folded Spill
	addi	a0, a0, 8
	sw	a0, 12(sp)                      # 4-byte Folded Spill
	j	.LBB1_2
.LBB1_1:                                #   in Loop: Header=BB1_2 Depth=1
	lw	a3, 20(sp)                      # 4-byte Folded Reload
	addi	a3, a3, 1
	li	a0, 15
	beq	a3, a0, .LBB1_40
.LBB1_2:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB1_16 Depth 2
	sw	a3, 20(sp)                      # 4-byte Folded Spill
	slli	a0, a3, 4
	addi	a1, sp, 904
	add	a0, a0, a1
	lw	s6, 4(a0)
	lw	s5, 0(a0)
	lw	s0, 12(a0)
	lw	s1, 8(a0)
	mv	a0, s5
	mv	a1, s6
	mv	a2, s5
	mv	a3, s6
	call	__unorddf2
	mv	s4, a0
	mv	s2, s6
	beqz	a0, .LBB1_4
# %bb.3:                                #   in Loop: Header=BB1_2 Depth=1
	lui	s2, 524160
.LBB1_4:                                #   in Loop: Header=BB1_2 Depth=1
	mv	a0, s1
	mv	a1, s0
	mv	a2, s1
	mv	a3, s0
	call	__unorddf2
	mv	a1, s0
	beqz	a0, .LBB1_6
# %bb.5:                                #   in Loop: Header=BB1_2 Depth=1
	lui	a1, 524160
.LBB1_6:                                #   in Loop: Header=BB1_2 Depth=1
	bnez	s4, .LBB1_9
# %bb.7:                                #   in Loop: Header=BB1_2 Depth=1
	mv	a5, s6
	mv	a4, s5
	beqz	a0, .LBB1_10
.LBB1_8:                                #   in Loop: Header=BB1_2 Depth=1
	snez	a0, a0
	addi	a0, a0, -1
	and	a0, a0, s1
	lw	a2, 76(sp)                      # 4-byte Folded Reload
	and	a1, a1, a2
	j	.LBB1_11
.LBB1_9:                                #   in Loop: Header=BB1_2 Depth=1
	snez	a2, s4
	addi	a2, a2, -1
	and	a4, a2, s5
	lw	a2, 76(sp)                      # 4-byte Folded Reload
	and	a5, s2, a2
	bnez	a0, .LBB1_8
.LBB1_10:                               #   in Loop: Header=BB1_2 Depth=1
	mv	a0, s1
	mv	a1, s0
.LBB1_11:                               #   in Loop: Header=BB1_2 Depth=1
	sw	a1, 4(sp)
	li	a2, 6
	li	a6, 6
	sw	a0, 0(sp)
	lw	a0, 72(sp)                      # 4-byte Folded Reload
	lw	a1, 68(sp)                      # 4-byte Folded Reload
	call	printf
	sw	s6, 892(sp)
	sw	s5, 888(sp)
	sw	s0, 900(sp)
	sw	s1, 896(sp)
	addi	a0, sp, 888
	call	cabs
	mv	s7, a0
	mv	s8, a1
	sw	s6, 876(sp)
	sw	s5, 872(sp)
	sw	s0, 884(sp)
	sw	s1, 880(sp)
	addi	a0, sp, 872
	call	carg
	mv	s4, a0
	mv	s2, a1
	sw	s6, 860(sp)
	sw	s5, 856(sp)
	sw	s0, 868(sp)
	sw	s1, 864(sp)
	addi	a0, sp, 856
	call	carg
	mv	a2, a0
	mv	a3, a1
	mv	a0, s4
	mv	a1, s2
	call	__nedf2
	beqz	a0, .LBB1_13
# %bb.12:                               #   in Loop: Header=BB1_2 Depth=1
	li	s2, 0
	li	s4, 0
	j	.LBB1_14
.LBB1_13:                               #   in Loop: Header=BB1_2 Depth=1
	sw	s5, 840(sp)
	sw	s6, 844(sp)
	sw	s1, 848(sp)
	sw	s0, 852(sp)
	addi	a0, sp, 840
	call	carg
	mv	s2, a0
	mv	s4, a1
.LBB1_14:                               #   in Loop: Header=BB1_2 Depth=1
	mv	a0, s1
	mv	a1, s0
	mv	a2, s1
	mv	a3, s0
	call	__unorddf2
	snez	s3, a0
	mv	a0, s5
	mv	a1, s6
	mv	a2, s5
	mv	a3, s6
	call	__unorddf2
	snez	a0, a0
	addi	a0, a0, -1
	and	a6, a0, s5
	and	a7, a0, s6
	addi	a1, s3, -1
	and	a0, a1, s1
	and	a1, a1, s0
	sw	a1, 4(sp)
	sw	a0, 0(sp)
	lw	a0, 16(sp)                      # 4-byte Folded Reload
	mv	a2, s7
	mv	a3, s8
	mv	a4, s2
	mv	a5, s4
	call	printf
	mv	a0, s5
	mv	a1, s6
	call	__truncdfsf2
	sw	a0, 64(sp)                      # 4-byte Folded Spill
	mv	a0, s1
	mv	a1, s0
	call	__truncdfsf2
	sw	a0, 60(sp)                      # 4-byte Folded Spill
	addi	a0, sp, 432
	mv	a1, s5
	mv	a2, s6
	call	__extenddftf2
	lw	a0, 444(sp)
	sw	a0, 56(sp)                      # 4-byte Folded Spill
	lw	a0, 440(sp)
	sw	a0, 52(sp)                      # 4-byte Folded Spill
	lw	a0, 436(sp)
	sw	a0, 48(sp)                      # 4-byte Folded Spill
	lw	a0, 432(sp)
	sw	a0, 44(sp)                      # 4-byte Folded Spill
	addi	a0, sp, 448
	mv	a1, s1
	mv	a2, s0
	call	__extenddftf2
	lw	a0, 460(sp)
	sw	a0, 40(sp)                      # 4-byte Folded Spill
	lw	a0, 456(sp)
	sw	a0, 36(sp)                      # 4-byte Folded Spill
	lw	a0, 452(sp)
	sw	a0, 32(sp)                      # 4-byte Folded Spill
	lw	a0, 448(sp)
	sw	a0, 28(sp)                      # 4-byte Folded Spill
	lw	s8, 12(sp)                      # 4-byte Folded Reload
	j	.LBB1_16
.LBB1_15:                               #   in Loop: Header=BB1_16 Depth=2
	sw	s0, 4(sp)
	li	a2, 12
	li	a6, 12
	sw	s6, 0(sp)
	lw	a0, 72(sp)                      # 4-byte Folded Reload
	lw	a1, 68(sp)                      # 4-byte Folded Reload
	mv	a4, s2
	mv	a5, s4
	call	printf
	li	a0, 10
	call	putchar
	addi	s8, s8, 16
	lw	a0, 24(sp)                      # 4-byte Folded Reload
	addi	a0, a0, 280
	mv	s6, s7
	mv	s0, s3
	mv	s1, s10
	beq	s8, a0, .LBB1_1
.LBB1_16:                               #   Parent Loop BB1_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	s11, -8(s8)
	lw	a2, -4(s8)
	mv	s9, s5
	sw	s5, 808(sp)
	mv	s7, s6
	sw	s6, 812(sp)
	mv	s10, s1
	sw	s1, 816(sp)
	mv	s3, s0
	sw	s0, 820(sp)
	addi	a0, sp, 824
	addi	a1, sp, 808
	jalr	a2
	lw	s0, 824(sp)
	lw	s1, 828(sp)
	lw	s2, 832(sp)
	lw	s4, 836(sp)
	mv	a0, s0
	mv	a1, s1
	mv	a2, s0
	mv	a3, s1
	call	__unorddf2
	mv	s6, a0
	mv	s5, s1
	beqz	a0, .LBB1_18
# %bb.17:                               #   in Loop: Header=BB1_16 Depth=2
	lui	s5, 524160
.LBB1_18:                               #   in Loop: Header=BB1_16 Depth=2
	mv	a0, s2
	mv	a1, s4
	mv	a2, s2
	mv	a3, s4
	call	__unorddf2
	mv	a1, s4
	bnez	a0, .LBB1_33
# %bb.19:                               #   in Loop: Header=BB1_16 Depth=2
	bnez	s6, .LBB1_34
.LBB1_20:                               #   in Loop: Header=BB1_16 Depth=2
	beqz	a0, .LBB1_22
.LBB1_21:                               #   in Loop: Header=BB1_16 Depth=2
	snez	a0, a0
	addi	a0, a0, -1
	and	s2, a0, s2
	lw	a0, 76(sp)                      # 4-byte Folded Reload
	and	s4, a1, a0
.LBB1_22:                               #   in Loop: Header=BB1_16 Depth=2
	sw	s4, 4(sp)
	li	a2, 12
	li	a6, 12
	sw	s2, 0(sp)
	lw	a0, 72(sp)                      # 4-byte Folded Reload
	mv	a1, s11
	mv	a4, s0
	mv	a5, s1
	call	printf
	lw	a2, 0(s8)
	lw	a0, 64(sp)                      # 4-byte Folded Reload
	lw	a1, 60(sp)                      # 4-byte Folded Reload
	jalr	a2
	mv	s0, a0
	mv	s1, a1
	call	__extendsfdf2
	mv	s2, a0
	mv	s11, a1
	mv	a0, s1
	call	__extendsfdf2
	mv	s4, a0
	mv	s6, a1
	mv	a0, s0
	mv	a1, s0
	call	__unordsf2
	mv	s0, a0
	mv	s5, s11
	beqz	a0, .LBB1_24
# %bb.23:                               #   in Loop: Header=BB1_16 Depth=2
	lui	s5, 524160
.LBB1_24:                               #   in Loop: Header=BB1_16 Depth=2
	mv	a0, s1
	mv	a1, s1
	call	__unordsf2
	mv	a1, s6
	bnez	a0, .LBB1_35
# %bb.25:                               #   in Loop: Header=BB1_16 Depth=2
	bnez	s0, .LBB1_36
.LBB1_26:                               #   in Loop: Header=BB1_16 Depth=2
	beqz	a0, .LBB1_28
.LBB1_27:                               #   in Loop: Header=BB1_16 Depth=2
	snez	a0, a0
	addi	a0, a0, -1
	and	s4, a0, s4
	lw	a0, 76(sp)                      # 4-byte Folded Reload
	and	s6, a1, a0
.LBB1_28:                               #   in Loop: Header=BB1_16 Depth=2
	sw	s6, 4(sp)
	li	a2, 5
	li	a6, 5
	sw	s4, 0(sp)
	lw	a0, 72(sp)                      # 4-byte Folded Reload
	lw	a1, 68(sp)                      # 4-byte Folded Reload
	mv	a4, s2
	mv	a5, s11
	call	printf
	lw	a2, 4(s8)
	lw	a0, 56(sp)                      # 4-byte Folded Reload
	sw	a0, 748(sp)
	lw	a0, 52(sp)                      # 4-byte Folded Reload
	sw	a0, 744(sp)
	lw	a0, 48(sp)                      # 4-byte Folded Reload
	sw	a0, 740(sp)
	lw	a0, 44(sp)                      # 4-byte Folded Reload
	sw	a0, 736(sp)
	lw	a0, 40(sp)                      # 4-byte Folded Reload
	sw	a0, 764(sp)
	lw	a0, 36(sp)                      # 4-byte Folded Reload
	sw	a0, 760(sp)
	lw	a0, 32(sp)                      # 4-byte Folded Reload
	sw	a0, 756(sp)
	lw	a0, 28(sp)                      # 4-byte Folded Reload
	sw	a0, 752(sp)
	addi	a0, sp, 768
	addi	a1, sp, 736
	jalr	a2
	lw	a1, 768(sp)
	lw	a0, 772(sp)
	lw	a2, 776(sp)
	lw	a3, 780(sp)
	lw	s5, 784(sp)
	lw	s6, 788(sp)
	lw	s0, 792(sp)
	lw	s1, 796(sp)
	sw	a3, 428(sp)
	sw	a2, 424(sp)
	sw	a0, 420(sp)
	addi	a0, sp, 416
	sw	a1, 416(sp)
	call	__trunctfdf2
	mv	s2, a0
	mv	s4, a1
	sw	s1, 412(sp)
	sw	s0, 408(sp)
	sw	s6, 404(sp)
	addi	a0, sp, 400
	sw	s5, 400(sp)
	call	__trunctfdf2
	mv	s6, a0
	mv	s0, a1
	mv	a0, s2
	mv	a1, s4
	mv	a2, s2
	mv	a3, s4
	call	__unorddf2
	mv	s1, a0
	mv	s5, s4
	beqz	a0, .LBB1_30
# %bb.29:                               #   in Loop: Header=BB1_16 Depth=2
	lui	s5, 524160
.LBB1_30:                               #   in Loop: Header=BB1_16 Depth=2
	mv	a0, s6
	mv	a1, s0
	mv	a2, s6
	mv	a3, s0
	call	__unorddf2
	mv	a1, s0
	bnez	a0, .LBB1_37
# %bb.31:                               #   in Loop: Header=BB1_16 Depth=2
	bnez	s1, .LBB1_38
.LBB1_32:                               #   in Loop: Header=BB1_16 Depth=2
	mv	s5, s9
	beqz	a0, .LBB1_15
	j	.LBB1_39
.LBB1_33:                               #   in Loop: Header=BB1_16 Depth=2
	lui	a1, 524160
	beqz	s6, .LBB1_20
.LBB1_34:                               #   in Loop: Header=BB1_16 Depth=2
	snez	a2, s6
	addi	a2, a2, -1
	and	s0, s0, a2
	lw	a2, 76(sp)                      # 4-byte Folded Reload
	and	s1, s5, a2
	bnez	a0, .LBB1_21
	j	.LBB1_22
.LBB1_35:                               #   in Loop: Header=BB1_16 Depth=2
	lui	a1, 524160
	beqz	s0, .LBB1_26
.LBB1_36:                               #   in Loop: Header=BB1_16 Depth=2
	snez	a2, s0
	addi	a2, a2, -1
	and	s2, a2, s2
	lw	a2, 76(sp)                      # 4-byte Folded Reload
	and	s11, s5, a2
	bnez	a0, .LBB1_27
	j	.LBB1_28
.LBB1_37:                               #   in Loop: Header=BB1_16 Depth=2
	lui	a1, 524160
	beqz	s1, .LBB1_32
.LBB1_38:                               #   in Loop: Header=BB1_16 Depth=2
	snez	a2, s1
	addi	a2, a2, -1
	and	s2, a2, s2
	lw	a2, 76(sp)                      # 4-byte Folded Reload
	and	s4, s5, a2
	mv	s5, s9
	beqz	a0, .LBB1_15
.LBB1_39:                               #   in Loop: Header=BB1_16 Depth=2
	snez	a0, a0
	addi	a0, a0, -1
	and	s6, a0, s6
	lw	s0, 76(sp)                      # 4-byte Folded Reload
	and	s0, s0, a1
	j	.LBB1_15
.LBB1_40:
	lui	a0, 262016
	sw	a0, 708(sp)
	sw	zero, 704(sp)
	lui	a0, 262208
	sw	a0, 716(sp)
	sw	zero, 712(sp)
	lui	a0, 785920
	sw	a0, 692(sp)
	sw	zero, 688(sp)
	lui	a0, 261888
	sw	a0, 700(sp)
	sw	zero, 696(sp)
	addi	a0, sp, 720
	addi	a1, sp, 704
	addi	a2, sp, 688
	call	cpow
	lw	s2, 720(sp)
	lw	s5, 724(sp)
	lw	s4, 728(sp)
	lw	s1, 732(sp)
	mv	a0, s2
	mv	a1, s5
	mv	a2, s2
	mv	a3, s5
	call	__unorddf2
	mv	s0, a0
	mv	s3, s5
	beqz	a0, .LBB1_42
# %bb.41:
	lui	s3, 524160
.LBB1_42:
	mv	a0, s4
	mv	a1, s1
	mv	a2, s4
	mv	a3, s1
	call	__unorddf2
	mv	a1, s1
	beqz	a0, .LBB1_44
# %bb.43:
	lui	a1, 524160
.LBB1_44:
	lui	s7, 524288
	addi	s7, s7, -1
	beqz	s0, .LBB1_46
# %bb.45:
	snez	a2, s0
	addi	a2, a2, -1
	and	s2, a2, s2
	and	s5, s3, s7
.LBB1_46:
	beqz	a0, .LBB1_48
# %bb.47:
	snez	a0, a0
	addi	a0, a0, -1
	and	s4, a0, s4
	and	s1, a1, s7
.LBB1_48:
	sw	s1, 4(sp)
	lui	a0, %hi(.L.str.17)
	addi	s3, a0, %lo(.L.str.17)
	lui	a0, %hi(.L.str.20)
	addi	a1, a0, %lo(.L.str.20)
	li	a2, 11
	li	a6, 11
	sw	s4, 0(sp)
	mv	a0, s3
	mv	a4, s2
	mv	a5, s5
	call	printf
	lui	a0, 261120
	lui	a1, 262656
	lui	a2, 782336
	lui	a3, 260096
	call	cpowf
	mv	s0, a0
	mv	s1, a1
	call	__extendsfdf2
	mv	s4, a0
	mv	s6, a1
	mv	a0, s1
	call	__extendsfdf2
	mv	s5, a0
	mv	s2, a1
	mv	a0, s0
	mv	a1, s0
	call	__unordsf2
	mv	s0, a0
	mv	s8, s6
	beqz	a0, .LBB1_50
# %bb.49:
	lui	s8, 524160
.LBB1_50:
	mv	a0, s1
	mv	a1, s1
	call	__unordsf2
	mv	a1, s2
	bnez	a0, .LBB1_73
# %bb.51:
	bnez	s0, .LBB1_74
.LBB1_52:
	beqz	a0, .LBB1_54
.LBB1_53:
	snez	a0, a0
	addi	a0, a0, -1
	and	s5, a0, s5
	and	s2, a1, s7
.LBB1_54:
	sw	s2, 4(sp)
	lui	a0, %hi(.L.str.18)
	addi	s2, a0, %lo(.L.str.18)
	li	a2, 5
	li	a6, 5
	sw	s5, 0(sp)
	mv	a0, s3
	mv	a1, s2
	mv	a4, s4
	mv	a5, s6
	call	printf
	lui	s10, 262136
	sw	s10, 636(sp)
	sw	zero, 632(sp)
	sw	zero, 628(sp)
	sw	zero, 624(sp)
	lui	s11, 262148
	sw	s11, 652(sp)
	sw	zero, 648(sp)
	sw	zero, 644(sp)
	sw	zero, 640(sp)
	lui	a0, 786400
	sw	a0, 604(sp)
	sw	zero, 600(sp)
	sw	zero, 596(sp)
	sw	zero, 592(sp)
	lui	s9, 262128
	sw	s9, 620(sp)
	sw	zero, 616(sp)
	sw	zero, 612(sp)
	sw	zero, 608(sp)
	addi	a0, sp, 656
	addi	a1, sp, 624
	addi	a2, sp, 592
	call	cpowl
	lw	a1, 656(sp)
	lw	a0, 660(sp)
	lw	a2, 664(sp)
	lw	a3, 668(sp)
	lw	s6, 672(sp)
	lw	s8, 676(sp)
	lw	s0, 680(sp)
	lw	s1, 684(sp)
	sw	a3, 236(sp)
	sw	a2, 232(sp)
	sw	a0, 228(sp)
	addi	a0, sp, 224
	sw	a1, 224(sp)
	call	__trunctfdf2
	mv	s4, a0
	mv	s5, a1
	sw	s1, 220(sp)
	sw	s0, 216(sp)
	sw	s8, 212(sp)
	addi	a0, sp, 208
	sw	s6, 208(sp)
	call	__trunctfdf2
	mv	s6, a0
	mv	s0, a1
	mv	a0, s4
	mv	a1, s5
	mv	a2, s4
	mv	a3, s5
	call	__unorddf2
	mv	s1, a0
	mv	s8, s5
	beqz	a0, .LBB1_56
# %bb.55:
	lui	s8, 524160
.LBB1_56:
	mv	a0, s6
	mv	a1, s0
	mv	a2, s6
	mv	a3, s0
	call	__unorddf2
	mv	a1, s0
	bnez	a0, .LBB1_75
# %bb.57:
	bnez	s1, .LBB1_76
.LBB1_58:
	beqz	a0, .LBB1_60
.LBB1_59:
	snez	a0, a0
	addi	a0, a0, -1
	and	s6, a0, s6
	and	s0, a1, s7
.LBB1_60:
	sw	s0, 4(sp)
	li	a2, 11
	li	a6, 11
	sw	s6, 0(sp)
	mv	a0, s3
	mv	a1, s2
	mv	a4, s4
	mv	a5, s5
	call	printf
	lui	a0, 262448
	sw	a0, 4(sp)
	lui	a0, %hi(.L.str.21)
	addi	a1, a0, %lo(.L.str.21)
	lui	a0, 419430
	addi	a4, a0, 1638
	lui	a0, 786902
	addi	a5, a0, 1638
	li	a2, 12
	li	a6, 12
	sw	zero, 0(sp)
	mv	a0, s3
	call	printf
	lui	a0, 802360
	addi	a0, a0, -445
	sw	a0, 348(sp)
	lui	a0, 821248
	addi	a0, a0, 1881
	sw	a0, 344(sp)
	lui	a0, 763292
	addi	a0, a0, 142
	sw	a0, 340(sp)
	lui	a0, 85117
	addi	a0, a0, -645
	sw	a0, 336(sp)
	lui	a0, 262152
	sw	a0, 364(sp)
	sw	zero, 360(sp)
	sw	zero, 356(sp)
	sw	zero, 352(sp)
	sw	s11, 380(sp)
	sw	zero, 376(sp)
	sw	zero, 372(sp)
	sw	zero, 368(sp)
	sw	s10, 396(sp)
	sw	zero, 392(sp)
	sw	zero, 388(sp)
	addi	a0, sp, 560
	addi	a1, sp, 384
	addi	a2, sp, 368
	addi	a3, sp, 352
	addi	a4, sp, 336
	sw	zero, 384(sp)
	call	__divtc3
	lw	a1, 560(sp)
	lw	a0, 564(sp)
	lw	a2, 568(sp)
	lw	a3, 572(sp)
	lw	s6, 576(sp)
	lw	s8, 580(sp)
	lw	s0, 584(sp)
	lw	s1, 588(sp)
	sw	a3, 204(sp)
	sw	a2, 200(sp)
	sw	a0, 196(sp)
	addi	a0, sp, 192
	sw	a1, 192(sp)
	call	__trunctfdf2
	mv	s4, a0
	mv	s5, a1
	sw	s1, 188(sp)
	sw	s0, 184(sp)
	sw	s8, 180(sp)
	addi	a0, sp, 176
	sw	s6, 176(sp)
	call	__trunctfdf2
	mv	s6, a0
	mv	s0, a1
	mv	a0, s4
	mv	a1, s5
	mv	a2, s4
	mv	a3, s5
	call	__unorddf2
	mv	s1, a0
	mv	s8, s5
	beqz	a0, .LBB1_62
# %bb.61:
	lui	s8, 524160
.LBB1_62:
	mv	a0, s6
	mv	a1, s0
	mv	a2, s6
	mv	a3, s0
	call	__unorddf2
	mv	a1, s0
	bnez	a0, .LBB1_77
# %bb.63:
	bnez	s1, .LBB1_78
.LBB1_64:
	beqz	a0, .LBB1_66
.LBB1_65:
	snez	a0, a0
	addi	a0, a0, -1
	and	s6, a0, s6
	and	s0, a1, s7
.LBB1_66:
	sw	s0, 4(sp)
	li	a2, 12
	li	a6, 12
	sw	s6, 0(sp)
	mv	a0, s3
	mv	a1, s2
	mv	a4, s4
	mv	a5, s5
	call	printf
	lui	a0, 834251
	addi	a0, a0, -1493
	sw	a0, 284(sp)
	lui	a0, 558730
	addi	a0, a0, -1987
	sw	a0, 280(sp)
	lui	a0, 122450
	addi	a0, a0, 688
	sw	a0, 276(sp)
	lui	a0, 800879
	addi	a0, a0, -523
	sw	a0, 272(sp)
	lui	a0, 294043
	addi	a0, a0, -998
	sw	a0, 300(sp)
	lui	a0, 807880
	addi	a0, a0, -900
	sw	a0, 296(sp)
	lui	a0, 989043
	addi	a0, a0, 1551
	sw	a0, 292(sp)
	lui	a0, 602053
	addi	a0, a0, -970
	sw	a0, 288(sp)
	sw	s11, 316(sp)
	sw	zero, 312(sp)
	sw	zero, 308(sp)
	sw	zero, 304(sp)
	sw	s10, 332(sp)
	sw	zero, 328(sp)
	sw	zero, 324(sp)
	addi	a0, sp, 528
	addi	a1, sp, 320
	addi	a2, sp, 304
	addi	a3, sp, 288
	addi	a4, sp, 272
	sw	zero, 320(sp)
	call	__divtc3
	lw	a1, 528(sp)
	lw	a0, 532(sp)
	lw	a2, 536(sp)
	lw	a3, 540(sp)
	lw	s6, 544(sp)
	lw	s8, 548(sp)
	lw	s0, 552(sp)
	lw	s1, 556(sp)
	sw	a3, 172(sp)
	sw	a2, 168(sp)
	sw	a0, 164(sp)
	addi	a0, sp, 160
	sw	a1, 160(sp)
	call	__trunctfdf2
	mv	s4, a0
	mv	s5, a1
	sw	s1, 156(sp)
	sw	s0, 152(sp)
	sw	s8, 148(sp)
	addi	a0, sp, 144
	sw	s6, 144(sp)
	call	__trunctfdf2
	mv	s6, a0
	mv	s0, a1
	mv	a0, s4
	mv	a1, s5
	mv	a2, s4
	mv	a3, s5
	call	__unorddf2
	mv	s1, a0
	mv	s8, s5
	beqz	a0, .LBB1_68
# %bb.67:
	lui	s8, 524160
.LBB1_68:
	mv	a0, s6
	mv	a1, s0
	mv	a2, s6
	mv	a3, s0
	call	__unorddf2
	mv	a1, s0
	bnez	a0, .LBB1_79
# %bb.69:
	bnez	s1, .LBB1_80
.LBB1_70:
	beqz	a0, .LBB1_72
.LBB1_71:
	snez	a0, a0
	addi	a0, a0, -1
	and	s6, a0, s6
	and	s0, a1, s7
.LBB1_72:
	sw	s0, 4(sp)
	li	a2, 12
	li	a6, 12
	sw	s6, 0(sp)
	mv	a0, s3
	mv	a1, s2
	mv	a4, s4
	mv	a5, s5
	call	printf
	lui	a0, 263168
	lui	a1, 264192
	call	cabsf
	call	__extendsfdf2
	mv	s2, a0
	mv	s3, a1
	lui	a1, 260096
	li	a0, 0
	call	cargf
	call	__extendsfdf2
	mv	s4, a0
	mv	s5, a1
	sw	s10, 508(sp)
	sw	zero, 504(sp)
	sw	zero, 500(sp)
	sw	zero, 496(sp)
	sw	s11, 524(sp)
	sw	zero, 520(sp)
	sw	zero, 516(sp)
	sw	zero, 512(sp)
	addi	a0, sp, 256
	addi	a1, sp, 496
	call	cabsl
	lw	s6, 256(sp)
	lw	s7, 260(sp)
	lw	s0, 264(sp)
	lw	s1, 268(sp)
	lui	a0, 786400
	sw	a0, 476(sp)
	sw	zero, 472(sp)
	sw	zero, 468(sp)
	sw	zero, 464(sp)
	sw	s9, 492(sp)
	sw	zero, 488(sp)
	sw	zero, 484(sp)
	sw	zero, 480(sp)
	addi	a0, sp, 240
	addi	a1, sp, 464
	call	cargl
	lw	a3, 240(sp)
	lw	a0, 244(sp)
	lw	a1, 248(sp)
	lw	a2, 252(sp)
	sw	s1, 124(sp)
	sw	s0, 120(sp)
	sw	s7, 116(sp)
	sw	s6, 112(sp)
	sw	a2, 108(sp)
	sw	a1, 104(sp)
	sw	a0, 100(sp)
	addi	a0, sp, 128
	addi	a1, sp, 112
	addi	a2, sp, 96
	sw	a3, 96(sp)
	call	__addtf3
	lw	a1, 128(sp)
	lw	a0, 132(sp)
	lw	a2, 136(sp)
	lw	a3, 140(sp)
	sw	a3, 92(sp)
	sw	a2, 88(sp)
	sw	a0, 84(sp)
	addi	a0, sp, 80
	sw	a1, 80(sp)
	call	__trunctfdf2
	sw	a1, 4(sp)
	lui	a1, %hi(.L.str.22)
	addi	a1, a1, %lo(.L.str.22)
	lui	a7, 262400
	sw	a0, 0(sp)
	mv	a0, a1
	mv	a2, s2
	mv	a3, s3
	mv	a4, s4
	mv	a5, s5
	li	a6, 0
	call	printf
	li	a0, 0
	lw	ra, 1196(sp)                    # 4-byte Folded Reload
	lw	s0, 1192(sp)                    # 4-byte Folded Reload
	lw	s1, 1188(sp)                    # 4-byte Folded Reload
	lw	s2, 1184(sp)                    # 4-byte Folded Reload
	lw	s3, 1180(sp)                    # 4-byte Folded Reload
	lw	s4, 1176(sp)                    # 4-byte Folded Reload
	lw	s5, 1172(sp)                    # 4-byte Folded Reload
	lw	s6, 1168(sp)                    # 4-byte Folded Reload
	lw	s7, 1164(sp)                    # 4-byte Folded Reload
	lw	s8, 1160(sp)                    # 4-byte Folded Reload
	lw	s9, 1156(sp)                    # 4-byte Folded Reload
	lw	s10, 1152(sp)                   # 4-byte Folded Reload
	lw	s11, 1148(sp)                   # 4-byte Folded Reload
	addi	sp, sp, 1200
	ret
.LBB1_73:
	lui	a1, 524160
	beqz	s0, .LBB1_52
.LBB1_74:
	snez	a2, s0
	addi	a2, a2, -1
	and	s4, a2, s4
	and	s6, s8, s7
	bnez	a0, .LBB1_53
	j	.LBB1_54
.LBB1_75:
	lui	a1, 524160
	beqz	s1, .LBB1_58
.LBB1_76:
	snez	a2, s1
	addi	a2, a2, -1
	and	s4, a2, s4
	and	s5, s8, s7
	bnez	a0, .LBB1_59
	j	.LBB1_60
.LBB1_77:
	lui	a1, 524160
	beqz	s1, .LBB1_64
.LBB1_78:
	snez	a2, s1
	addi	a2, a2, -1
	and	s4, a2, s4
	and	s5, s8, s7
	bnez	a0, .LBB1_65
	j	.LBB1_66
.LBB1_79:
	lui	a1, 524160
	beqz	s1, .LBB1_70
.LBB1_80:
	snez	a2, s1
	addi	a2, a2, -1
	and	s4, a2, s4
	and	s5, s8, s7
	bnez	a0, .LBB1_71
	j	.LBB1_72
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
                                        # -- End function
	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"cexp"
	.size	.L.str, 5

	.type	.L.str.1,@object                # @.str.1
.L.str.1:
	.asciz	"clog"
	.size	.L.str.1, 5

	.type	.L.str.2,@object                # @.str.2
.L.str.2:
	.asciz	"csqrt"
	.size	.L.str.2, 6

	.type	.L.str.3,@object                # @.str.3
.L.str.3:
	.asciz	"csin"
	.size	.L.str.3, 5

	.type	.L.str.4,@object                # @.str.4
.L.str.4:
	.asciz	"ccos"
	.size	.L.str.4, 5

	.type	.L.str.5,@object                # @.str.5
.L.str.5:
	.asciz	"ctan"
	.size	.L.str.5, 5

	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"csinh"
	.size	.L.str.6, 6

	.type	.L.str.7,@object                # @.str.7
.L.str.7:
	.asciz	"ccosh"
	.size	.L.str.7, 6

	.type	.L.str.8,@object                # @.str.8
.L.str.8:
	.asciz	"ctanh"
	.size	.L.str.8, 6

	.type	.L.str.9,@object                # @.str.9
.L.str.9:
	.asciz	"casin"
	.size	.L.str.9, 6

	.type	.L.str.10,@object               # @.str.10
.L.str.10:
	.asciz	"cacos"
	.size	.L.str.10, 6

	.type	.L.str.11,@object               # @.str.11
.L.str.11:
	.asciz	"catan"
	.size	.L.str.11, 6

	.type	.L.str.12,@object               # @.str.12
.L.str.12:
	.asciz	"casinh"
	.size	.L.str.12, 7

	.type	.L.str.13,@object               # @.str.13
.L.str.13:
	.asciz	"cacosh"
	.size	.L.str.13, 7

	.type	.L.str.14,@object               # @.str.14
.L.str.14:
	.asciz	"catanh"
	.size	.L.str.14, 7

	.type	.L.str.15,@object               # @.str.15
.L.str.15:
	.asciz	"conj"
	.size	.L.str.15, 5

	.type	.L.str.16,@object               # @.str.16
.L.str.16:
	.asciz	"cproj"
	.size	.L.str.16, 6

	.type	all,@object                     # @all
	.data
	.globl	all
	.p2align	2, 0x0
all:
	.word	.L.str
	.word	cexp
	.word	cexpf
	.word	cexpl
	.word	.L.str.1
	.word	clog
	.word	clogf
	.word	clogl
	.word	.L.str.2
	.word	csqrt
	.word	csqrtf
	.word	csqrtl
	.word	.L.str.3
	.word	csin
	.word	csinf
	.word	csinl
	.word	.L.str.4
	.word	ccos
	.word	ccosf
	.word	ccosl
	.word	.L.str.5
	.word	ctan
	.word	ctanf
	.word	ctanl
	.word	.L.str.6
	.word	csinh
	.word	csinhf
	.word	csinhl
	.word	.L.str.7
	.word	ccosh
	.word	ccoshf
	.word	ccoshl
	.word	.L.str.8
	.word	ctanh
	.word	ctanhf
	.word	ctanhl
	.word	.L.str.9
	.word	casin
	.word	casinf
	.word	casinl
	.word	.L.str.10
	.word	cacos
	.word	cacosf
	.word	cacosl
	.word	.L.str.11
	.word	catan
	.word	catanf
	.word	catanl
	.word	.L.str.12
	.word	casinh
	.word	casinhf
	.word	casinhl
	.word	.L.str.13
	.word	cacosh
	.word	cacoshf
	.word	cacoshl
	.word	.L.str.14
	.word	catanh
	.word	catanhf
	.word	catanhl
	.word	.L.str.15
	.word	conj
	.word	conjf
	.word	conjl
	.word	.L.str.16
	.word	cproj
	.word	cprojf
	.word	cprojl
	.size	all, 272

	.type	.L.str.17,@object               # @.str.17
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.17:
	.asciz	" %s(%.*g, %.*g)"
	.size	.L.str.17, 16

	.type	.L.str.18,@object               # @.str.18
.L.str.18:
	.zero	1
	.size	.L.str.18, 1

	.type	.L.str.19,@object               # @.str.19
.L.str.19:
	.asciz	" %.12g %.12g %g %g\n"
	.size	.L.str.19, 20

	.type	.L.str.20,@object               # @.str.20
.L.str.20:
	.asciz	"cpow"
	.size	.L.str.20, 5

	.type	.L.str.21,@object               # @.str.21
.L.str.21:
	.asciz	"\n"
	.size	.L.str.21, 2

	.type	.L.str.22,@object               # @.str.22
.L.str.22:
	.asciz	"\n%g %g %g %.12g\n"
	.size	.L.str.22, 17

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym cexp
	.addrsig_sym cexpf
	.addrsig_sym cexpl
	.addrsig_sym clog
	.addrsig_sym clogf
	.addrsig_sym clogl
	.addrsig_sym csqrt
	.addrsig_sym csqrtf
	.addrsig_sym csqrtl
	.addrsig_sym csin
	.addrsig_sym csinf
	.addrsig_sym csinl
	.addrsig_sym ccos
	.addrsig_sym ccosf
	.addrsig_sym ccosl
	.addrsig_sym ctan
	.addrsig_sym ctanf
	.addrsig_sym ctanl
	.addrsig_sym csinh
	.addrsig_sym csinhf
	.addrsig_sym csinhl
	.addrsig_sym ccosh
	.addrsig_sym ccoshf
	.addrsig_sym ccoshl
	.addrsig_sym ctanh
	.addrsig_sym ctanhf
	.addrsig_sym ctanhl
	.addrsig_sym casin
	.addrsig_sym casinf
	.addrsig_sym casinl
	.addrsig_sym cacos
	.addrsig_sym cacosf
	.addrsig_sym cacosl
	.addrsig_sym catan
	.addrsig_sym catanf
	.addrsig_sym catanl
	.addrsig_sym casinh
	.addrsig_sym casinhf
	.addrsig_sym casinhl
	.addrsig_sym cacosh
	.addrsig_sym cacoshf
	.addrsig_sym cacoshl
	.addrsig_sym catanh
	.addrsig_sym catanhf
	.addrsig_sym catanhl
	.addrsig_sym conj
	.addrsig_sym conjf
	.addrsig_sym conjl
	.addrsig_sym cproj
	.addrsig_sym cprojf
	.addrsig_sym cprojl
