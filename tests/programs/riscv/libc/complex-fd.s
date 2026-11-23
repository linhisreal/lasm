	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"complex.c"
	.section	.sdata,"aw",@progbits
	.p2align	3, 0x0                          # -- Begin function show
.LCPI0_0:
	.quad	0x7ff8000000000000              # double NaN
	.text
	.globl	show
	.p2align	1
	.type	show,@function
show:                                   # @show
# %bb.0:
	lui	a2, %hi(.LCPI0_0)
	fld	fa5, %lo(.LCPI0_0)(a2)
	feq.d	a3, fa0, fa0
	mv	a2, a1
	mv	a1, a0
	fmv.d	fa4, fa5
	bnez	a3, .LBB0_6
# %bb.1:
	feq.d	a0, fa1, fa1
	bnez	a0, .LBB0_7
.LBB0_2:
	beqz	a3, .LBB0_8
.LBB0_3:
	bnez	a0, .LBB0_5
.LBB0_4:
	fabs.d	fa1, fa5
.LBB0_5:
	addi	sp, sp, -32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	fsd	fa1, 0(sp)
	fsd	fa0, 16(sp)
	lw	a4, 16(sp)
	lw	a5, 20(sp)
	lui	a0, %hi(.L.str.17)
	addi	a0, a0, %lo(.L.str.17)
	mv	a6, a2
	call	printf
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.LBB0_6:
	fmv.d	fa4, fa0
	feq.d	a0, fa1, fa1
	beqz	a0, .LBB0_2
.LBB0_7:
	fmv.d	fa5, fa1
	bnez	a3, .LBB0_3
.LBB0_8:
	fabs.d	fa0, fa4
	beqz	a0, .LBB0_4
	j	.LBB0_5
.Lfunc_end0:
	.size	show, .Lfunc_end0-show
                                        # -- End function
	.section	.sdata,"aw",@progbits
	.p2align	3, 0x0                          # -- Begin function main
.LCPI1_0:
	.quad	0x7ff8000000000000              # double NaN
.LCPI1_1:
	.quad	0x3ff8000000000000              # double 1.5
.LCPI1_2:
	.quad	0x4004000000000000              # double 2.5
.LCPI1_3:
	.quad	0xbfe0000000000000              # double -0.5
.LCPI1_4:
	.quad	0x3ff0000000000000              # double 1
	.text
	.globl	main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -1072
	sw	ra, 1068(sp)                    # 4-byte Folded Spill
	sw	s0, 1064(sp)                    # 4-byte Folded Spill
	sw	s1, 1060(sp)                    # 4-byte Folded Spill
	sw	s2, 1056(sp)                    # 4-byte Folded Spill
	sw	s3, 1052(sp)                    # 4-byte Folded Spill
	sw	s4, 1048(sp)                    # 4-byte Folded Spill
	sw	s5, 1044(sp)                    # 4-byte Folded Spill
	sw	s6, 1040(sp)                    # 4-byte Folded Spill
	sw	s7, 1036(sp)                    # 4-byte Folded Spill
	sw	s8, 1032(sp)                    # 4-byte Folded Spill
	sw	s9, 1028(sp)                    # 4-byte Folded Spill
	sw	s10, 1024(sp)                   # 4-byte Folded Spill
	sw	s11, 1020(sp)                   # 4-byte Folded Spill
	fsd	fs0, 1008(sp)                   # 8-byte Folded Spill
	fsd	fs1, 1000(sp)                   # 8-byte Folded Spill
	fsd	fs2, 992(sp)                    # 8-byte Folded Spill
	fsd	fs3, 984(sp)                    # 8-byte Folded Spill
	fsd	fs4, 976(sp)                    # 8-byte Folded Spill
	fsd	fs5, 968(sp)                    # 8-byte Folded Spill
	li	a3, 0
	lui	a0, 261632
	sw	a0, 732(sp)
	sw	zero, 728(sp)
	lui	a0, 261376
	sw	a0, 740(sp)
	sw	zero, 736(sp)
	lui	a0, 786304
	sw	a0, 748(sp)
	sw	zero, 744(sp)
	lui	a0, 262144
	sw	a0, 756(sp)
	sw	zero, 752(sp)
	lui	a0, 262272
	sw	a0, 764(sp)
	sw	zero, 760(sp)
	lui	a0, 786688
	sw	a0, 772(sp)
	sw	zero, 768(sp)
	lui	a0, 785971
	addi	a0, a0, 819
	sw	a0, 780(sp)
	lui	a0, 209715
	addi	a0, a0, 819
	sw	a0, 776(sp)
	lui	a0, 786074
	addi	a0, a0, -1639
	sw	a0, 788(sp)
	lui	a0, 849048
	addi	a0, a0, -305
	sw	a0, 784(sp)
	lui	a0, 254227
	addi	a0, a0, -501
	sw	a0, 796(sp)
	lui	a0, 950893
	addi	a0, a0, 1685
	sw	a0, 792(sp)
	lui	a0, 261888
	sw	a0, 804(sp)
	sw	zero, 800(sp)
	lui	a1, 264291
	sw	a1, 812(sp)
	sw	zero, 808(sp)
	sw	a0, 820(sp)
	sw	zero, 816(sp)
	lui	a1, 786432
	sw	a1, 828(sp)
	sw	zero, 824(sp)
	fcvt.d.w	fa5, zero
	fsd	fa5, 832(sp)
	sw	a1, 844(sp)
	sw	zero, 840(sp)
	fneg.d	fa4, fa5
	fsd	fa4, 848(sp)
	fsd	fa5, 856(sp)
	fsd	fa4, 864(sp)
	sw	a0, 876(sp)
	sw	zero, 872(sp)
	fsd	fa5, 880(sp)
	lui	a1, 431950
	addi	a1, a1, 1816
	sw	a1, 892(sp)
	lui	a1, 884086
	addi	a1, a1, 602
	sw	a1, 888(sp)
	lui	a2, 956238
	addi	a2, a2, 1816
	sw	a2, 900(sp)
	sw	a1, 896(sp)
	lui	a1, 524032
	sw	a1, 908(sp)
	sw	zero, 904(sp)
	sw	a0, 916(sp)
	sw	zero, 912(sp)
	lui	a0, 1048320
	sw	a0, 924(sp)
	sw	zero, 920(sp)
	sw	a1, 932(sp)
	sw	zero, 928(sp)
	fsd	fa5, 936(sp)
	lui	a0, 524160
	sw	a0, 948(sp)
	sw	zero, 944(sp)
	sw	a0, 956(sp)
	sw	zero, 952(sp)
	fsd	fa5, 960(sp)
	lui	a0, %hi(.LCPI1_0)
	fld	fs5, %lo(.LCPI1_0)(a0)
	lui	a0, %hi(.L.str.17)
	addi	s0, a0, %lo(.L.str.17)
	lui	a0, %hi(.L.str.18)
	addi	s3, a0, %lo(.L.str.18)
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
	beq	a3, a0, .LBB1_43
.LBB1_2:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB1_19 Depth 2
	slli	a0, a3, 4
	addi	a1, sp, 728
	add	a0, a0, a1
	fld	fs0, 0(a0)
	feq.d	s2, fs0, fs0
	fmv.d	fa5, fs5
	beqz	s2, .LBB1_4
# %bb.3:                                #   in Loop: Header=BB1_2 Depth=1
	fmv.d	fa5, fs0
.LBB1_4:                                #   in Loop: Header=BB1_2 Depth=1
	fld	fs1, 8(a0)
	feq.d	s1, fs1, fs1
	fmv.d	fa4, fs5
	beqz	s1, .LBB1_6
# %bb.5:                                #   in Loop: Header=BB1_2 Depth=1
	fmv.d	fa4, fs1
.LBB1_6:                                #   in Loop: Header=BB1_2 Depth=1
	beqz	s2, .LBB1_9
# %bb.7:                                #   in Loop: Header=BB1_2 Depth=1
	fmv.d	fa5, fs0
	sw	a3, 20(sp)                      # 4-byte Folded Spill
	bnez	s1, .LBB1_10
.LBB1_8:                                #   in Loop: Header=BB1_2 Depth=1
	fabs.d	fa4, fa4
	j	.LBB1_11
.LBB1_9:                                #   in Loop: Header=BB1_2 Depth=1
	fabs.d	fa5, fa5
	sw	a3, 20(sp)                      # 4-byte Folded Spill
	beqz	s1, .LBB1_8
.LBB1_10:                               #   in Loop: Header=BB1_2 Depth=1
	fmv.d	fa4, fs1
.LBB1_11:                               #   in Loop: Header=BB1_2 Depth=1
	fsd	fa4, 0(sp)
	fsd	fa5, 40(sp)
	lw	a4, 40(sp)
	lw	a5, 44(sp)
	li	a2, 6
	li	a6, 6
	mv	a0, s0
	mv	a1, s3
	call	printf
	fmv.d	fa0, fs0
	fmv.d	fa1, fs1
	call	cabs
	fmv.d	fs2, fa0
	fmv.d	fa0, fs0
	fmv.d	fa1, fs1
	call	carg
	fmv.d	fs3, fa0
	fmv.d	fa0, fs0
	fmv.d	fa1, fs1
	call	carg
	feq.d	a0, fs3, fa0
	fcvt.d.w	fa0, zero
	beqz	a0, .LBB1_13
# %bb.12:                               #   in Loop: Header=BB1_2 Depth=1
	fmv.d	fa0, fs0
	fmv.d	fa1, fs1
	call	carg
.LBB1_13:                               #   in Loop: Header=BB1_2 Depth=1
	fcvt.d.w	fa4, zero
	fmv.d	fa5, fa4
	beqz	s2, .LBB1_15
# %bb.14:                               #   in Loop: Header=BB1_2 Depth=1
	fmv.d	fa5, fs0
.LBB1_15:                               #   in Loop: Header=BB1_2 Depth=1
	beqz	s1, .LBB1_17
# %bb.16:                               #   in Loop: Header=BB1_2 Depth=1
	fmv.d	fa4, fs1
.LBB1_17:                               #   in Loop: Header=BB1_2 Depth=1
	fsd	fa4, 0(sp)
	fsd	fa5, 40(sp)
	lw	a6, 40(sp)
	lw	a7, 44(sp)
	fsd	fs2, 40(sp)
	lw	a2, 40(sp)
	lw	a3, 44(sp)
	fsd	fa0, 40(sp)
	lw	a4, 40(sp)
	lw	a5, 44(sp)
	lw	a0, 16(sp)                      # 4-byte Folded Reload
	call	printf
	fcvt.s.d	fs2, fs0
	fcvt.s.d	fs3, fs1
	addi	a0, sp, 400
	fmv.d	fa0, fs0
	call	__extenddftf2
	lw	a0, 412(sp)
	sw	a0, 36(sp)                      # 4-byte Folded Spill
	lw	a0, 408(sp)
	sw	a0, 32(sp)                      # 4-byte Folded Spill
	lw	a0, 404(sp)
	sw	a0, 28(sp)                      # 4-byte Folded Spill
	lw	s5, 400(sp)
	addi	a0, sp, 416
	fmv.d	fa0, fs1
	call	__extenddftf2
	lw	s8, 428(sp)
	lw	s2, 424(sp)
	lw	s7, 420(sp)
	lw	s4, 416(sp)
	lw	s6, 12(sp)                      # 4-byte Folded Reload
	j	.LBB1_19
.LBB1_18:                               #   in Loop: Header=BB1_19 Depth=2
	fsd	fa0, 0(sp)
	fsd	fs4, 40(sp)
	lw	a4, 40(sp)
	lw	a5, 44(sp)
	li	a2, 12
	li	a6, 12
	mv	a0, s0
	mv	a1, s3
	call	printf
	li	a0, 10
	call	putchar
	addi	s6, s6, 16
	lw	a0, 24(sp)                      # 4-byte Folded Reload
	addi	a0, a0, 280
	beq	s6, a0, .LBB1_1
.LBB1_19:                               #   Parent Loop BB1_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	s1, -8(s6)
	lw	a0, -4(s6)
	fmv.d	fa0, fs0
	fmv.d	fa1, fs1
	jalr	a0
	feq.d	a1, fa0, fa0
	fmv.d	fa4, fs5
	beqz	a1, .LBB1_21
# %bb.20:                               #   in Loop: Header=BB1_19 Depth=2
	fmv.d	fa4, fa0
.LBB1_21:                               #   in Loop: Header=BB1_19 Depth=2
	feq.d	a0, fa1, fa1
	fmv.d	fa5, fs5
	bnez	a0, .LBB1_36
# %bb.22:                               #   in Loop: Header=BB1_19 Depth=2
	beqz	a1, .LBB1_37
.LBB1_23:                               #   in Loop: Header=BB1_19 Depth=2
	bnez	a0, .LBB1_25
.LBB1_24:                               #   in Loop: Header=BB1_19 Depth=2
	fabs.d	fa1, fa5
.LBB1_25:                               #   in Loop: Header=BB1_19 Depth=2
	fsd	fa1, 0(sp)
	fsd	fa0, 40(sp)
	lw	a4, 40(sp)
	lw	a5, 44(sp)
	li	a2, 12
	li	a6, 12
	mv	a0, s0
	mv	a1, s1
	call	printf
	lw	a0, 0(s6)
	fmv.s	fa0, fs2
	fmv.s	fa1, fs3
	jalr	a0
	feq.s	a0, fa0, fa0
	fcvt.d.s	fa5, fa0
	fmv.d	fa3, fs5
	beqz	a0, .LBB1_27
# %bb.26:                               #   in Loop: Header=BB1_19 Depth=2
	fmv.d	fa3, fa5
.LBB1_27:                               #   in Loop: Header=BB1_19 Depth=2
	feq.s	a1, fa1, fa1
	fcvt.d.s	fa4, fa1
	fmv.d	fa2, fs5
	bnez	a1, .LBB1_38
# %bb.28:                               #   in Loop: Header=BB1_19 Depth=2
	beqz	a0, .LBB1_39
.LBB1_29:                               #   in Loop: Header=BB1_19 Depth=2
	bnez	a1, .LBB1_31
.LBB1_30:                               #   in Loop: Header=BB1_19 Depth=2
	fabs.d	fa4, fa2
.LBB1_31:                               #   in Loop: Header=BB1_19 Depth=2
	fsd	fa4, 0(sp)
	fsd	fa5, 40(sp)
	lw	a4, 40(sp)
	lw	a5, 44(sp)
	li	a2, 5
	li	a6, 5
	mv	a0, s0
	mv	a1, s3
	call	printf
	lw	a2, 4(s6)
	lw	a0, 36(sp)                      # 4-byte Folded Reload
	sw	a0, 668(sp)
	lw	a0, 32(sp)                      # 4-byte Folded Reload
	sw	a0, 664(sp)
	lw	a0, 28(sp)                      # 4-byte Folded Reload
	sw	a0, 660(sp)
	sw	s5, 656(sp)
	sw	s8, 684(sp)
	sw	s2, 680(sp)
	sw	s7, 676(sp)
	sw	s4, 672(sp)
	addi	a0, sp, 688
	addi	a1, sp, 656
	jalr	a2
	lw	a1, 688(sp)
	lw	a0, 692(sp)
	lw	a2, 696(sp)
	lw	a3, 700(sp)
	lw	s1, 704(sp)
	lw	s9, 708(sp)
	lw	s10, 712(sp)
	lw	s11, 716(sp)
	sw	a3, 396(sp)
	sw	a2, 392(sp)
	sw	a0, 388(sp)
	addi	a0, sp, 384
	sw	a1, 384(sp)
	call	__trunctfdf2
	fmv.d	fs4, fa0
	sw	s11, 380(sp)
	sw	s10, 376(sp)
	sw	s9, 372(sp)
	addi	a0, sp, 368
	sw	s1, 368(sp)
	call	__trunctfdf2
	feq.d	a1, fs4, fs4
	fmv.d	fa4, fs5
	beqz	a1, .LBB1_33
# %bb.32:                               #   in Loop: Header=BB1_19 Depth=2
	fmv.d	fa4, fs4
.LBB1_33:                               #   in Loop: Header=BB1_19 Depth=2
	feq.d	a0, fa0, fa0
	fmv.d	fa5, fs5
	bnez	a0, .LBB1_40
# %bb.34:                               #   in Loop: Header=BB1_19 Depth=2
	beqz	a1, .LBB1_41
.LBB1_35:                               #   in Loop: Header=BB1_19 Depth=2
	bnez	a0, .LBB1_18
	j	.LBB1_42
.LBB1_36:                               #   in Loop: Header=BB1_19 Depth=2
	fmv.d	fa5, fa1
	bnez	a1, .LBB1_23
.LBB1_37:                               #   in Loop: Header=BB1_19 Depth=2
	fabs.d	fa0, fa4
	beqz	a0, .LBB1_24
	j	.LBB1_25
.LBB1_38:                               #   in Loop: Header=BB1_19 Depth=2
	fmv.d	fa2, fa4
	bnez	a0, .LBB1_29
.LBB1_39:                               #   in Loop: Header=BB1_19 Depth=2
	fabs.d	fa5, fa3
	beqz	a1, .LBB1_30
	j	.LBB1_31
.LBB1_40:                               #   in Loop: Header=BB1_19 Depth=2
	fmv.d	fa5, fa0
	bnez	a1, .LBB1_35
.LBB1_41:                               #   in Loop: Header=BB1_19 Depth=2
	fabs.d	fs4, fa4
	bnez	a0, .LBB1_18
.LBB1_42:                               #   in Loop: Header=BB1_19 Depth=2
	fabs.d	fa0, fa5
	j	.LBB1_18
.LBB1_43:
	lui	a0, %hi(.LCPI1_1)
	fld	fa0, %lo(.LCPI1_1)(a0)
	lui	a0, %hi(.LCPI1_2)
	fld	fa1, %lo(.LCPI1_2)(a0)
	lui	a0, %hi(.LCPI1_3)
	fld	fa2, %lo(.LCPI1_3)(a0)
	lui	a0, %hi(.LCPI1_4)
	fld	fa3, %lo(.LCPI1_4)(a0)
	call	cpow
	lui	a0, %hi(.LCPI1_0)
	fld	fs2, %lo(.LCPI1_0)(a0)
	feq.d	a1, fa0, fa0
	fmv.d	fa4, fs2
	beqz	a1, .LBB1_45
# %bb.44:
	fmv.d	fa4, fa0
.LBB1_45:
	feq.d	a0, fa1, fa1
	fmv.d	fa5, fs2
	bnez	a0, .LBB1_73
# %bb.46:
	beqz	a1, .LBB1_74
.LBB1_47:
	bnez	a0, .LBB1_49
.LBB1_48:
	fabs.d	fa1, fa5
.LBB1_49:
	fsd	fa1, 0(sp)
	fsd	fa0, 40(sp)
	lw	a4, 40(sp)
	lw	a5, 44(sp)
	lui	a0, %hi(.L.str.17)
	addi	s7, a0, %lo(.L.str.17)
	lui	a0, %hi(.L.str.20)
	addi	a1, a0, %lo(.L.str.20)
	li	a2, 11
	li	a6, 11
	mv	a0, s7
	call	printf
	lui	a0, 261120
	fmv.w.x	fa0, a0
	lui	a0, 262656
	fmv.w.x	fa1, a0
	lui	a0, 782336
	fmv.w.x	fa2, a0
	lui	a0, 260096
	fmv.w.x	fs0, a0
	fmv.s	fa3, fs0
	call	cpowf
	feq.s	a0, fa0, fa0
	fcvt.d.s	fa5, fa0
	fmv.d	fa3, fs2
	beqz	a0, .LBB1_51
# %bb.50:
	fmv.d	fa3, fa5
.LBB1_51:
	feq.s	a1, fa1, fa1
	fcvt.d.s	fa4, fa1
	fmv.d	fa2, fs2
	bnez	a1, .LBB1_75
# %bb.52:
	beqz	a0, .LBB1_76
.LBB1_53:
	bnez	a1, .LBB1_55
.LBB1_54:
	fabs.d	fa4, fa2
.LBB1_55:
	fsd	fa4, 0(sp)
	fsd	fa5, 40(sp)
	lw	a4, 40(sp)
	lw	a5, 44(sp)
	lui	a0, %hi(.L.str.18)
	addi	s6, a0, %lo(.L.str.18)
	li	a2, 5
	li	a6, 5
	mv	a0, s7
	mv	a1, s6
	call	printf
	lui	s4, 262136
	sw	s4, 604(sp)
	sw	zero, 600(sp)
	sw	zero, 596(sp)
	sw	zero, 592(sp)
	lui	s5, 262148
	sw	s5, 620(sp)
	sw	zero, 616(sp)
	sw	zero, 612(sp)
	sw	zero, 608(sp)
	lui	s2, 786400
	sw	s2, 572(sp)
	sw	zero, 568(sp)
	sw	zero, 564(sp)
	sw	zero, 560(sp)
	lui	s3, 262128
	sw	s3, 588(sp)
	sw	zero, 584(sp)
	sw	zero, 580(sp)
	sw	zero, 576(sp)
	addi	a0, sp, 624
	addi	a1, sp, 592
	addi	a2, sp, 560
	call	cpowl
	lw	a1, 624(sp)
	lw	a0, 628(sp)
	lw	a2, 632(sp)
	lw	a3, 636(sp)
	lw	s8, 640(sp)
	lw	s9, 644(sp)
	lw	s1, 648(sp)
	lw	s0, 652(sp)
	sw	a3, 204(sp)
	sw	a2, 200(sp)
	sw	a0, 196(sp)
	addi	a0, sp, 192
	sw	a1, 192(sp)
	call	__trunctfdf2
	fmv.d	fs1, fa0
	sw	s0, 188(sp)
	sw	s1, 184(sp)
	sw	s9, 180(sp)
	addi	a0, sp, 176
	sw	s8, 176(sp)
	call	__trunctfdf2
	feq.d	a1, fs1, fs1
	fmv.d	fa4, fs2
	beqz	a1, .LBB1_57
# %bb.56:
	fmv.d	fa4, fs1
.LBB1_57:
	feq.d	a0, fa0, fa0
	fmv.d	fa5, fs2
	bnez	a0, .LBB1_77
# %bb.58:
	beqz	a1, .LBB1_78
.LBB1_59:
	bnez	a0, .LBB1_61
.LBB1_60:
	fabs.d	fa0, fa5
.LBB1_61:
	fsd	fa0, 0(sp)
	fsd	fs1, 40(sp)
	lw	a4, 40(sp)
	lw	a5, 44(sp)
	li	a2, 11
	li	a6, 11
	mv	a0, s7
	mv	a1, s6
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
	mv	a0, s7
	call	printf
	lui	a0, 802360
	addi	a0, a0, -445
	sw	a0, 316(sp)
	lui	a0, 821248
	addi	a0, a0, 1881
	sw	a0, 312(sp)
	lui	a0, 763292
	addi	a0, a0, 142
	sw	a0, 308(sp)
	lui	a0, 85117
	addi	a0, a0, -645
	sw	a0, 304(sp)
	lui	a0, 262152
	sw	a0, 332(sp)
	sw	zero, 328(sp)
	sw	zero, 324(sp)
	sw	zero, 320(sp)
	sw	s5, 348(sp)
	sw	zero, 344(sp)
	sw	zero, 340(sp)
	sw	zero, 336(sp)
	sw	s4, 364(sp)
	sw	zero, 360(sp)
	sw	zero, 356(sp)
	addi	a0, sp, 528
	addi	a1, sp, 352
	addi	a2, sp, 336
	addi	a3, sp, 320
	addi	a4, sp, 304
	sw	zero, 352(sp)
	call	__divtc3
	lw	a1, 528(sp)
	lw	a0, 532(sp)
	lw	a2, 536(sp)
	lw	a3, 540(sp)
	lw	s8, 544(sp)
	lw	s9, 548(sp)
	lw	s0, 552(sp)
	lw	s1, 556(sp)
	sw	a3, 172(sp)
	sw	a2, 168(sp)
	sw	a0, 164(sp)
	addi	a0, sp, 160
	sw	a1, 160(sp)
	call	__trunctfdf2
	fmv.d	fs1, fa0
	sw	s1, 156(sp)
	sw	s0, 152(sp)
	sw	s9, 148(sp)
	addi	a0, sp, 144
	sw	s8, 144(sp)
	call	__trunctfdf2
	feq.d	a1, fs1, fs1
	fmv.d	fa4, fs2
	beqz	a1, .LBB1_63
# %bb.62:
	fmv.d	fa4, fs1
.LBB1_63:
	feq.d	a0, fa0, fa0
	fmv.d	fa5, fs2
	bnez	a0, .LBB1_79
# %bb.64:
	beqz	a1, .LBB1_80
.LBB1_65:
	bnez	a0, .LBB1_67
.LBB1_66:
	fabs.d	fa0, fa5
.LBB1_67:
	fsd	fa0, 0(sp)
	fsd	fs1, 40(sp)
	lw	a4, 40(sp)
	lw	a5, 44(sp)
	li	a2, 12
	li	a6, 12
	mv	a0, s7
	mv	a1, s6
	call	printf
	lui	a0, 834251
	addi	a0, a0, -1493
	sw	a0, 252(sp)
	lui	a0, 558730
	addi	a0, a0, -1987
	sw	a0, 248(sp)
	lui	a0, 122450
	addi	a0, a0, 688
	sw	a0, 244(sp)
	lui	a0, 800879
	addi	a0, a0, -523
	sw	a0, 240(sp)
	lui	a0, 294043
	addi	a0, a0, -998
	sw	a0, 268(sp)
	lui	a0, 807880
	addi	a0, a0, -900
	sw	a0, 264(sp)
	lui	a0, 989043
	addi	a0, a0, 1551
	sw	a0, 260(sp)
	lui	a0, 602053
	addi	a0, a0, -970
	sw	a0, 256(sp)
	sw	s5, 284(sp)
	sw	zero, 280(sp)
	sw	zero, 276(sp)
	sw	zero, 272(sp)
	sw	s4, 300(sp)
	sw	zero, 296(sp)
	sw	zero, 292(sp)
	addi	a0, sp, 496
	addi	a1, sp, 288
	addi	a2, sp, 272
	addi	a3, sp, 256
	addi	a4, sp, 240
	sw	zero, 288(sp)
	call	__divtc3
	lw	a1, 496(sp)
	lw	a0, 500(sp)
	lw	a2, 504(sp)
	lw	a3, 508(sp)
	lw	s8, 512(sp)
	lw	s9, 516(sp)
	lw	s0, 520(sp)
	lw	s1, 524(sp)
	sw	a3, 140(sp)
	sw	a2, 136(sp)
	sw	a0, 132(sp)
	addi	a0, sp, 128
	sw	a1, 128(sp)
	call	__trunctfdf2
	fmv.d	fs1, fa0
	sw	s1, 124(sp)
	sw	s0, 120(sp)
	sw	s9, 116(sp)
	addi	a0, sp, 112
	sw	s8, 112(sp)
	call	__trunctfdf2
	feq.d	a1, fs1, fs1
	fmv.d	fa5, fs2
	bnez	a1, .LBB1_81
# %bb.68:
	feq.d	a0, fa0, fa0
	bnez	a0, .LBB1_82
.LBB1_69:
	beqz	a1, .LBB1_83
.LBB1_70:
	bnez	a0, .LBB1_72
.LBB1_71:
	fabs.d	fa0, fs2
.LBB1_72:
	fsd	fa0, 0(sp)
	fsd	fs1, 40(sp)
	lw	a4, 40(sp)
	lw	a5, 44(sp)
	li	a2, 12
	li	a6, 12
	mv	a0, s7
	mv	a1, s6
	call	printf
	lui	a0, 263168
	fmv.w.x	fa0, a0
	lui	a0, 264192
	fmv.w.x	fa1, a0
	call	cabsf
	fcvt.d.s	fs1, fa0
	fmv.w.x	fa0, zero
	fmv.s	fa1, fs0
	call	cargf
	fcvt.d.s	fs0, fa0
	sw	s4, 476(sp)
	sw	zero, 472(sp)
	sw	zero, 468(sp)
	sw	zero, 464(sp)
	sw	s5, 492(sp)
	sw	zero, 488(sp)
	sw	zero, 484(sp)
	sw	zero, 480(sp)
	addi	a0, sp, 224
	addi	a1, sp, 464
	call	cabsl
	lw	s4, 224(sp)
	lw	s5, 228(sp)
	lw	s0, 232(sp)
	lw	s1, 236(sp)
	sw	s2, 444(sp)
	sw	zero, 440(sp)
	sw	zero, 436(sp)
	sw	zero, 432(sp)
	sw	s3, 460(sp)
	sw	zero, 456(sp)
	sw	zero, 452(sp)
	sw	zero, 448(sp)
	addi	a0, sp, 208
	addi	a1, sp, 432
	call	cargl
	lw	a3, 208(sp)
	lw	a0, 212(sp)
	lw	a1, 216(sp)
	lw	a2, 220(sp)
	sw	s1, 92(sp)
	sw	s0, 88(sp)
	sw	s5, 84(sp)
	sw	s4, 80(sp)
	sw	a2, 76(sp)
	sw	a1, 72(sp)
	sw	a0, 68(sp)
	addi	a0, sp, 96
	addi	a1, sp, 80
	addi	a2, sp, 64
	sw	a3, 64(sp)
	call	__addtf3
	lw	a1, 96(sp)
	lw	a0, 100(sp)
	lw	a2, 104(sp)
	lw	a3, 108(sp)
	sw	a3, 60(sp)
	sw	a2, 56(sp)
	sw	a0, 52(sp)
	addi	a0, sp, 48
	sw	a1, 48(sp)
	call	__trunctfdf2
	fsd	fa0, 0(sp)
	fsd	fs1, 40(sp)
	lw	a2, 40(sp)
	lw	a3, 44(sp)
	fsd	fs0, 40(sp)
	lw	a4, 40(sp)
	lw	a5, 44(sp)
	lui	a0, %hi(.L.str.22)
	addi	a0, a0, %lo(.L.str.22)
	lui	a7, 262400
	li	a6, 0
	call	printf
	li	a0, 0
	lw	ra, 1068(sp)                    # 4-byte Folded Reload
	lw	s0, 1064(sp)                    # 4-byte Folded Reload
	lw	s1, 1060(sp)                    # 4-byte Folded Reload
	lw	s2, 1056(sp)                    # 4-byte Folded Reload
	lw	s3, 1052(sp)                    # 4-byte Folded Reload
	lw	s4, 1048(sp)                    # 4-byte Folded Reload
	lw	s5, 1044(sp)                    # 4-byte Folded Reload
	lw	s6, 1040(sp)                    # 4-byte Folded Reload
	lw	s7, 1036(sp)                    # 4-byte Folded Reload
	lw	s8, 1032(sp)                    # 4-byte Folded Reload
	lw	s9, 1028(sp)                    # 4-byte Folded Reload
	lw	s10, 1024(sp)                   # 4-byte Folded Reload
	lw	s11, 1020(sp)                   # 4-byte Folded Reload
	fld	fs0, 1008(sp)                   # 8-byte Folded Reload
	fld	fs1, 1000(sp)                   # 8-byte Folded Reload
	fld	fs2, 992(sp)                    # 8-byte Folded Reload
	fld	fs3, 984(sp)                    # 8-byte Folded Reload
	fld	fs4, 976(sp)                    # 8-byte Folded Reload
	fld	fs5, 968(sp)                    # 8-byte Folded Reload
	addi	sp, sp, 1072
	ret
.LBB1_73:
	fmv.d	fa5, fa1
	bnez	a1, .LBB1_47
.LBB1_74:
	fabs.d	fa0, fa4
	beqz	a0, .LBB1_48
	j	.LBB1_49
.LBB1_75:
	fmv.d	fa2, fa4
	bnez	a0, .LBB1_53
.LBB1_76:
	fabs.d	fa5, fa3
	beqz	a1, .LBB1_54
	j	.LBB1_55
.LBB1_77:
	fmv.d	fa5, fa0
	bnez	a1, .LBB1_59
.LBB1_78:
	fabs.d	fs1, fa4
	beqz	a0, .LBB1_60
	j	.LBB1_61
.LBB1_79:
	fmv.d	fa5, fa0
	bnez	a1, .LBB1_65
.LBB1_80:
	fabs.d	fs1, fa4
	beqz	a0, .LBB1_66
	j	.LBB1_67
.LBB1_81:
	fmv.d	fa5, fs1
	feq.d	a0, fa0, fa0
	beqz	a0, .LBB1_69
.LBB1_82:
	fmv.d	fs2, fa0
	bnez	a1, .LBB1_70
.LBB1_83:
	fabs.d	fs1, fa5
	beqz	a0, .LBB1_71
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
