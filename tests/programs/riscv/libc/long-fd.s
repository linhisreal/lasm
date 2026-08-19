	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"long.c"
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
	sw	s3, 236(sp)                     # 4-byte Folded Spill
	sw	s4, 232(sp)                     # 4-byte Folded Spill
	sw	s5, 228(sp)                     # 4-byte Folded Spill
	sw	s6, 224(sp)                     # 4-byte Folded Spill
	sw	s7, 220(sp)                     # 4-byte Folded Spill
	sw	s8, 216(sp)                     # 4-byte Folded Spill
	sw	s9, 212(sp)                     # 4-byte Folded Spill
	sw	s10, 208(sp)                    # 4-byte Folded Spill
	sw	s11, 204(sp)                    # 4-byte Folded Spill
	fsd	fs0, 192(sp)                    # 8-byte Folded Spill
	addi	sp, sp, -2032
	li	s4, 0
	addi	s5, sp, 1932
	lui	a0, %hi(one)
	addi	a0, a0, %lo(one)
	sw	a0, 20(sp)                      # 4-byte Folded Spill
	lui	a0, %hi(.L.str)
	addi	s3, a0, %lo(.L.str)
	lui	a0, %hi(main.in)
	addi	s6, a0, %lo(main.in)
	lui	a0, %hi(.L.str.42)
	addi	a0, a0, %lo(.L.str.42)
	sw	a0, 16(sp)                      # 4-byte Folded Spill
	addi	s7, s6, 176
	lui	a0, %hi(.L.str.43)
	addi	s9, a0, %lo(.L.str.43)
	j	.LBB0_2
.LBB0_1:                                #   in Loop: Header=BB0_2 Depth=1
	li	a0, 10
	call	putchar
	addi	s4, s4, 1
	li	a0, 34
	beq	s4, a0, .LBB0_7
.LBB0_2:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_3 Depth 2
	slli	a0, s4, 3
	lw	s0, 20(sp)                      # 4-byte Folded Reload
	add	s0, s0, a0
	lw	a1, 0(s0)
	mv	a0, s3
	call	printf
	lw	s10, 4(s0)
	mv	s1, s6
.LBB0_3:                                #   Parent Loop BB0_2 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	lw	a0, 12(s1)
	sw	a0, 144(s5)
	lw	a0, 8(s1)
	sw	a0, 140(s5)
	lw	a0, 4(s1)
	sw	a0, 136(s5)
	lw	a2, 0(s1)
	addi	a0, sp, 2047
	addi	a0, a0, 33
	addi	a1, sp, 2047
	addi	a1, a1, 17
	sw	a2, 132(s5)
	jalr	s10
	lw	s0, 160(s5)
	lw	s2, 156(s5)
	lw	s8, 152(s5)
	lw	s11, 148(s5)
	sw	s0, 112(s5)
	sw	s2, 108(s5)
	sw	s8, 104(s5)
	sw	s11, 100(s5)
	sw	s0, 128(s5)
	sw	s2, 124(s5)
	sw	s8, 120(s5)
	addi	a0, sp, 2047
	addi	a0, a0, 1
	addi	a1, sp, 2032
	sw	s11, 116(s5)
	call	__unordtf2
	bnez	a0, .LBB0_6
# %bb.4:                                #   in Loop: Header=BB0_3 Depth=2
	sw	s11, 84(s5)
	sw	s8, 88(s5)
	sw	s2, 92(s5)
	addi	a1, sp, 2016
	sw	s0, 96(s5)
	mv	a0, s9
	call	printf
.LBB0_5:                                #   in Loop: Header=BB0_3 Depth=2
	addi	s1, s1, 16
	bne	s1, s7, .LBB0_3
	j	.LBB0_1
.LBB0_6:                                #   in Loop: Header=BB0_3 Depth=2
	lw	a0, 16(sp)                      # 4-byte Folded Reload
	call	printf
	j	.LBB0_5
.LBB0_7:
	li	a1, 0
	lui	a0, %hi(two)
	addi	a0, a0, %lo(two)
	sw	a0, 16(sp)                      # 4-byte Folded Spill
	lui	a0, %hi(.L.str)
	addi	a0, a0, %lo(.L.str)
	sw	a0, 12(sp)                      # 4-byte Folded Spill
	lui	a0, %hi(main.in)
	addi	s2, a0, %lo(main.in)
	li	s7, 117
	li	s8, 11
	lui	a0, %hi(.L.str.42)
	addi	a0, a0, %lo(.L.str.42)
	sw	a0, 8(sp)                       # 4-byte Folded Spill
	lui	a0, %hi(.L.str.43)
	addi	s10, a0, %lo(.L.str.43)
	j	.LBB0_9
.LBB0_8:                                #   in Loop: Header=BB0_9 Depth=1
	li	a0, 10
	call	putchar
	lw	a1, 20(sp)                      # 4-byte Folded Reload
	addi	a1, a1, 1
	li	a0, 9
	beq	a1, a0, .LBB0_14
.LBB0_9:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_10 Depth 2
	sw	a1, 20(sp)                      # 4-byte Folded Spill
	slli	a0, a1, 3
	lw	s0, 16(sp)                      # 4-byte Folded Reload
	add	s0, s0, a0
	lw	a1, 0(s0)
	lw	a0, 12(sp)                      # 4-byte Folded Reload
	call	printf
	lw	s11, 4(s0)
	li	s1, 0
	mv	s6, s2
.LBB0_10:                               #   Parent Loop BB0_9 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	slli	a0, s1, 1
	add	a0, a0, s1
	addi	a0, a0, 5
	andi	a1, a0, 255
	mul	a1, a1, s7
	srli	a1, a1, 8
	sub	a2, a0, a1
	slli	a2, a2, 24
	srli	a2, a2, 25
	add	a1, a1, a2
	srli	a1, a1, 3
	mul	a1, a1, s8
	sub	a0, a0, a1
	andi	a0, a0, 255
	slli	a0, a0, 4
	add	a0, a0, s2
	lw	a1, 12(s6)
	sw	a1, 64(s5)
	lw	a1, 8(s6)
	sw	a1, 60(s5)
	lw	a1, 4(s6)
	sw	a1, 56(s5)
	lw	a1, 0(s6)
	sw	a1, 52(s5)
	lw	a1, 12(a0)
	sw	a1, 48(s5)
	lw	a1, 8(a0)
	sw	a1, 44(s5)
	lw	a1, 4(a0)
	sw	a1, 40(s5)
	lw	a3, 0(a0)
	addi	a0, sp, 2000
	addi	a1, sp, 1984
	addi	a2, sp, 1968
	sw	a3, 36(s5)
	jalr	s11
	lw	s9, 80(s5)
	lw	s0, 76(s5)
	lw	s3, 72(s5)
	lw	s4, 68(s5)
	sw	s9, 16(s5)
	sw	s0, 12(s5)
	sw	s3, 8(s5)
	sw	s4, 1936(sp)
	sw	s9, 32(s5)
	sw	s0, 28(s5)
	sw	s3, 24(s5)
	addi	a0, sp, 1952
	addi	a1, sp, 1936
	sw	s4, 20(s5)
	call	__unordtf2
	bnez	a0, .LBB0_13
# %bb.11:                               #   in Loop: Header=BB0_10 Depth=2
	sw	s4, 1920(sp)
	sw	s3, 1924(sp)
	sw	s0, 1928(sp)
	addi	a1, sp, 1920
	sw	s9, 0(s5)
	mv	a0, s10
	call	printf
.LBB0_12:                               #   in Loop: Header=BB0_10 Depth=2
	addi	s1, s1, 1
	addi	s6, s6, 16
	bne	s1, s8, .LBB0_10
	j	.LBB0_8
.LBB0_13:                               #   in Loop: Header=BB0_10 Depth=2
	lw	a0, 8(sp)                       # 4-byte Folded Reload
	call	printf
	j	.LBB0_12
.LBB0_14:
	sw	zero, 284(s5)
	sw	zero, 280(s5)
	sw	zero, 276(s5)
	lui	a0, 262213
	addi	a0, a0, -1024
	sw	a0, 288(s5)
	lui	a0, 262152
	sw	a0, 272(s5)
	sw	zero, 268(s5)
	sw	zero, 264(s5)
	sw	zero, 260(s5)
	lui	a0, 262173
	sw	a0, 256(s5)
	sw	zero, 252(s5)
	sw	zero, 248(s5)
	sw	zero, 244(s5)
	lui	a0, 262128
	sw	a0, 240(s5)
	sw	zero, 236(s5)
	sw	zero, 232(s5)
	sw	zero, 228(s5)
	lw	a3, 228(s5)
	lw	a0, 232(s5)
	lw	a1, 236(s5)
	lw	a2, 240(s5)
	lui	a4, 786400
	sw	a4, 1820(sp)
	sw	zero, 1816(sp)
	sw	zero, 1812(sp)
	sw	zero, 1808(sp)
	sw	a2, 1836(sp)
	sw	a1, 1832(sp)
	sw	a0, 1828(sp)
	addi	a0, sp, 1840
	addi	a1, sp, 1824
	addi	a2, sp, 1808
	sw	a3, 1824(sp)
	call	__multf3
	lw	a2, 1840(sp)
	lw	a0, 1844(sp)
	lw	a1, 1848(sp)
	lw	a3, 1852(sp)
	sw	a3, 1900(sp)
	sw	a1, 1896(sp)
	sw	a0, 1892(sp)
	addi	a0, sp, 1904
	addi	a1, sp, 1888
	sw	a2, 1888(sp)
	call	lgammal
	lui	a0, %hi(signgam)
	lw	a1, %lo(signgam)(a0)
	lui	a0, %hi(.L.str.2)
	addi	a0, a0, %lo(.L.str.2)
	call	printf
	lw	a3, 276(s5)
	lw	a0, 280(s5)
	lw	a1, 284(s5)
	lw	a2, 288(s5)
	lui	a4, 524288
	xor	a2, a2, a4
	sw	a2, 1868(sp)
	sw	a1, 1864(sp)
	sw	a0, 1860(sp)
	addi	a0, sp, 1872
	addi	a1, sp, 1856
	addi	a2, sp, 2047
	addi	a2, a2, 109
	sw	a3, 1856(sp)
	call	frexpl
	lw	s2, 1884(sp)
	lw	s3, 1880(sp)
	lw	s1, 1876(sp)
	lw	s0, 1872(sp)
	sw	s2, 1788(sp)
	sw	s3, 1784(sp)
	sw	s1, 1780(sp)
	sw	s0, 1776(sp)
	sw	s2, 1804(sp)
	sw	s3, 1800(sp)
	sw	s1, 1796(sp)
	addi	a0, sp, 1792
	addi	a1, sp, 1776
	sw	s0, 1792(sp)
	call	__unordtf2
	bnez	a0, .LBB0_41
# %bb.15:
	sw	s0, 1760(sp)
	sw	s1, 1764(sp)
	sw	s3, 1768(sp)
	lui	a0, %hi(.L.str.43)
	addi	a0, a0, %lo(.L.str.43)
	addi	a1, sp, 1760
	sw	s2, 1772(sp)
	call	printf
.LBB0_16:
	lw	a3, 276(s5)
	lw	a0, 280(s5)
	lw	a1, 284(s5)
	lw	a2, 288(s5)
	lui	a4, 524288
	xor	a2, a2, a4
	sw	a2, 1740(sp)
	sw	a1, 1736(sp)
	sw	a0, 1732(sp)
	addi	a0, sp, 1744
	addi	a1, sp, 1728
	addi	a2, sp, 2047
	addi	a2, a2, 81
	sw	a3, 1728(sp)
	call	modfl
	lw	s2, 1756(sp)
	lw	s3, 1752(sp)
	lw	s1, 1748(sp)
	lw	s0, 1744(sp)
	sw	s2, 1708(sp)
	sw	s3, 1704(sp)
	sw	s1, 1700(sp)
	sw	s0, 1696(sp)
	sw	s2, 1724(sp)
	sw	s3, 1720(sp)
	sw	s1, 1716(sp)
	addi	a0, sp, 1712
	addi	a1, sp, 1696
	sw	s0, 1712(sp)
	call	__unordtf2
	bnez	a0, .LBB0_42
# %bb.17:
	sw	s0, 1680(sp)
	sw	s1, 1684(sp)
	sw	s3, 1688(sp)
	lui	a0, %hi(.L.str.43)
	addi	a0, a0, %lo(.L.str.43)
	addi	a1, sp, 1680
	sw	s2, 1692(sp)
	call	printf
.LBB0_18:
	lw	s2, 208(s5)
	lw	s3, 204(s5)
	lw	s1, 200(s5)
	lw	s0, 196(s5)
	sw	s2, 1660(sp)
	sw	s3, 1656(sp)
	sw	s1, 1652(sp)
	sw	s0, 1648(sp)
	sw	s2, 1676(sp)
	sw	s3, 1672(sp)
	sw	s1, 1668(sp)
	addi	a0, sp, 1664
	addi	a1, sp, 1648
	sw	s0, 1664(sp)
	call	__unordtf2
	bnez	a0, .LBB0_43
# %bb.19:
	sw	s0, 1632(sp)
	sw	s1, 1636(sp)
	sw	s3, 1640(sp)
	lui	a0, %hi(.L.str.43)
	addi	a0, a0, %lo(.L.str.43)
	addi	a1, sp, 1632
	sw	s2, 1644(sp)
	call	printf
.LBB0_20:
	lw	s1, 224(s5)
	lw	a3, 260(s5)
	lw	a0, 264(s5)
	lw	a1, 268(s5)
	lw	a2, 272(s5)
	lui	a4, 262080
	sw	a4, 1548(sp)
	sw	zero, 1544(sp)
	sw	zero, 1540(sp)
	sw	zero, 1536(sp)
	sw	a2, 1564(sp)
	sw	a1, 1560(sp)
	sw	a0, 1556(sp)
	addi	a0, sp, 1568
	addi	a1, sp, 1552
	addi	a2, sp, 1536
	sw	a3, 1552(sp)
	call	__multf3
	lw	a1, 1568(sp)
	lw	a0, 1572(sp)
	lw	a2, 1576(sp)
	lw	a3, 1580(sp)
	sw	a3, 1628(sp)
	sw	a2, 1624(sp)
	sw	a0, 1620(sp)
	addi	a0, sp, 1616
	sw	a1, 1616(sp)
	call	ilogbl
	mv	a2, a0
	lui	a0, %hi(.L.str.3)
	addi	a0, a0, %lo(.L.str.3)
	mv	a1, s1
	call	printf
	lw	a3, 260(s5)
	lw	a0, 264(s5)
	lw	a1, 268(s5)
	lw	a2, 272(s5)
	lui	a4, 262112
	sw	a4, 1500(sp)
	sw	zero, 1496(sp)
	sw	zero, 1492(sp)
	sw	zero, 1488(sp)
	sw	a2, 1516(sp)
	sw	a1, 1512(sp)
	sw	a0, 1508(sp)
	addi	a0, sp, 1520
	addi	a1, sp, 1504
	addi	a2, sp, 1488
	sw	a3, 1504(sp)
	call	__multf3
	lw	a3, 1520(sp)
	lw	a0, 1524(sp)
	lw	a1, 1528(sp)
	lw	a2, 1532(sp)
	sw	a2, 1596(sp)
	sw	a1, 1592(sp)
	sw	a0, 1588(sp)
	addi	a0, sp, 1600
	addi	a1, sp, 1584
	li	a2, -900
	sw	a3, 1584(sp)
	call	ldexpl
	lw	s2, 1612(sp)
	lw	s3, 1608(sp)
	lw	s1, 1604(sp)
	lw	s0, 1600(sp)
	sw	s2, 1468(sp)
	sw	s3, 1464(sp)
	sw	s1, 1460(sp)
	sw	s0, 1456(sp)
	sw	s2, 1484(sp)
	sw	s3, 1480(sp)
	sw	s1, 1476(sp)
	addi	a0, sp, 1472
	addi	a1, sp, 1456
	sw	s0, 1472(sp)
	call	__unordtf2
	bnez	a0, .LBB0_44
# %bb.21:
	sw	s0, 1440(sp)
	sw	s1, 1444(sp)
	sw	s3, 1448(sp)
	lui	a0, %hi(.L.str.43)
	addi	a0, a0, %lo(.L.str.43)
	addi	a1, sp, 1440
	sw	s2, 1452(sp)
	call	printf
.LBB0_22:
	lw	a3, 260(s5)
	lw	a0, 264(s5)
	lw	a1, 268(s5)
	lw	a2, 272(s5)
	lui	a4, 262112
	sw	a4, 1372(sp)
	sw	zero, 1368(sp)
	sw	zero, 1364(sp)
	sw	zero, 1360(sp)
	sw	a2, 1388(sp)
	sw	a1, 1384(sp)
	sw	a0, 1380(sp)
	addi	a0, sp, 1392
	addi	a1, sp, 1376
	addi	a2, sp, 1360
	sw	a3, 1376(sp)
	call	__multf3
	lw	a3, 1392(sp)
	lw	a0, 1396(sp)
	lw	a1, 1400(sp)
	lw	a2, 1404(sp)
	sw	a2, 1420(sp)
	sw	a1, 1416(sp)
	sw	a0, 1412(sp)
	addi	a0, sp, 1424
	addi	a1, sp, 1408
	li	a2, 100
	sw	a3, 1408(sp)
	call	scalblnl
	lw	s2, 1436(sp)
	lw	s3, 1432(sp)
	lw	s1, 1428(sp)
	lw	s0, 1424(sp)
	sw	s2, 1340(sp)
	sw	s3, 1336(sp)
	sw	s1, 1332(sp)
	sw	s0, 1328(sp)
	sw	s2, 1356(sp)
	sw	s3, 1352(sp)
	sw	s1, 1348(sp)
	addi	a0, sp, 1344
	addi	a1, sp, 1328
	sw	s0, 1344(sp)
	call	__unordtf2
	bnez	a0, .LBB0_45
# %bb.23:
	sw	s0, 1312(sp)
	sw	s1, 1316(sp)
	sw	s3, 1320(sp)
	lui	a0, %hi(.L.str.43)
	addi	a0, a0, %lo(.L.str.43)
	addi	a1, sp, 1312
	sw	s2, 1324(sp)
	call	printf
.LBB0_24:
	lw	a4, 276(s5)
	lw	a0, 280(s5)
	lw	a1, 284(s5)
	lw	a2, 288(s5)
	lw	a3, 260(s5)
	lw	a5, 264(s5)
	lw	s1, 268(s5)
	lw	s0, 272(s5)
	sw	s0, 1276(sp)
	sw	s1, 1272(sp)
	sw	a5, 1268(sp)
	sw	a3, 1264(sp)
	sw	a2, 1292(sp)
	sw	a1, 1288(sp)
	sw	a0, 1284(sp)
	addi	a0, sp, 1296
	addi	a1, sp, 1280
	addi	a2, sp, 1264
	addi	a3, sp, 2047
	addi	a3, a3, 105
	sw	a4, 1280(sp)
	call	remquol
	lw	s2, 1308(sp)
	lw	s3, 1304(sp)
	lw	s1, 1300(sp)
	lw	s0, 1296(sp)
	sw	s2, 1244(sp)
	sw	s3, 1240(sp)
	sw	s1, 1236(sp)
	sw	s0, 1232(sp)
	sw	s2, 1260(sp)
	sw	s3, 1256(sp)
	sw	s1, 1252(sp)
	addi	a0, sp, 1248
	addi	a1, sp, 1232
	sw	s0, 1248(sp)
	call	__unordtf2
	bnez	a0, .LBB0_46
# %bb.25:
	sw	s0, 1216(sp)
	sw	s1, 1220(sp)
	sw	s3, 1224(sp)
	lui	a0, %hi(.L.str.43)
	addi	a0, a0, %lo(.L.str.43)
	addi	a1, sp, 1216
	sw	s2, 1228(sp)
	call	printf
.LBB0_26:
	lw	a1, 220(s5)
	lui	a0, %hi(.L.str.4)
	addi	a0, a0, %lo(.L.str.4)
	call	printf
	lw	a3, 228(s5)
	lw	a0, 232(s5)
	lw	a1, 236(s5)
	lw	a2, 240(s5)
	sw	zero, 1160(sp)
	sw	zero, 1156(sp)
	sw	zero, 1152(sp)
	lui	a4, 262392
	addi	a4, a4, 1696
	sw	a4, 1164(sp)
	sw	a2, 1180(sp)
	sw	a1, 1176(sp)
	sw	a0, 1172(sp)
	addi	a0, sp, 1184
	addi	a1, sp, 1168
	addi	a2, sp, 1152
	sw	a3, 1168(sp)
	call	__multf3
	lw	a3, 1184(sp)
	lw	a0, 1188(sp)
	lw	a1, 1192(sp)
	lw	a2, 1196(sp)
	sw	a2, 1212(sp)
	sw	a1, 1208(sp)
	sw	a0, 1204(sp)
	addi	a0, sp, 1200
	addi	a1, sp, 2047
	addi	a1, a1, 65
	addi	a2, sp, 2047
	addi	a2, a2, 49
	sw	a3, 1200(sp)
	call	sincosl
	lw	s2, 192(s5)
	lw	s3, 188(s5)
	lw	s1, 184(s5)
	lw	s0, 180(s5)
	sw	s2, 1132(sp)
	sw	s3, 1128(sp)
	sw	s1, 1124(sp)
	sw	s0, 1120(sp)
	sw	s2, 1148(sp)
	sw	s3, 1144(sp)
	sw	s1, 1140(sp)
	addi	a0, sp, 1136
	addi	a1, sp, 1120
	sw	s0, 1136(sp)
	call	__unordtf2
	bnez	a0, .LBB0_47
# %bb.27:
	sw	s0, 1104(sp)
	sw	s1, 1108(sp)
	sw	s3, 1112(sp)
	lui	a0, %hi(.L.str.43)
	addi	a0, a0, %lo(.L.str.43)
	addi	a1, sp, 1104
	sw	s2, 1116(sp)
	call	printf
.LBB0_28:
	lw	s2, 176(s5)
	lw	s3, 172(s5)
	lw	s1, 168(s5)
	lw	s0, 164(s5)
	sw	s2, 1084(sp)
	sw	s3, 1080(sp)
	sw	s1, 1076(sp)
	sw	s0, 1072(sp)
	sw	s2, 1100(sp)
	sw	s3, 1096(sp)
	sw	s1, 1092(sp)
	addi	a0, sp, 1088
	addi	a1, sp, 1072
	sw	s0, 1088(sp)
	call	__unordtf2
	bnez	a0, .LBB0_48
# %bb.29:
	sw	s0, 1056(sp)
	sw	s1, 1060(sp)
	sw	s3, 1064(sp)
	lui	a0, %hi(.L.str.43)
	addi	a0, a0, %lo(.L.str.43)
	addi	a1, sp, 1056
	sw	s2, 1068(sp)
	call	printf
.LBB0_30:
	lw	a3, 228(s5)
	lw	a0, 232(s5)
	lw	a1, 236(s5)
	lw	a2, 240(s5)
	sw	a2, 1036(sp)
	sw	a1, 1032(sp)
	sw	a0, 1028(sp)
	addi	a0, sp, 1040
	addi	a1, sp, 1024
	li	a2, 1000
	sw	a3, 1024(sp)
	call	ldexpl
	lw	a2, 1040(sp)
	lw	a0, 1044(sp)
	lw	a1, 1048(sp)
	lw	a3, 1052(sp)
	sw	a3, 1004(sp)
	sw	a1, 1000(sp)
	sw	a0, 996(sp)
	addi	a0, sp, 1008
	addi	a1, sp, 992
	sw	a2, 992(sp)
	call	sinl
	lw	s2, 1020(sp)
	lw	s3, 1016(sp)
	lw	s1, 1012(sp)
	lw	s0, 1008(sp)
	sw	s2, 972(sp)
	sw	s3, 968(sp)
	sw	s1, 964(sp)
	sw	s0, 960(sp)
	sw	s2, 988(sp)
	sw	s3, 984(sp)
	sw	s1, 980(sp)
	addi	a0, sp, 976
	addi	a1, sp, 960
	sw	s0, 976(sp)
	call	__unordtf2
	bnez	a0, .LBB0_49
# %bb.31:
	sw	s0, 944(sp)
	sw	s1, 948(sp)
	sw	s3, 952(sp)
	lui	a0, %hi(.L.str.43)
	addi	a0, a0, %lo(.L.str.43)
	addi	a1, sp, 944
	sw	s2, 956(sp)
	call	printf
.LBB0_32:
	lw	a3, 244(s5)
	lw	a0, 248(s5)
	lw	a1, 252(s5)
	lw	a2, 256(s5)
	sw	a2, 924(sp)
	sw	a1, 920(sp)
	sw	a0, 916(sp)
	addi	a0, sp, 928
	li	a1, 3
	addi	a2, sp, 912
	sw	a3, 912(sp)
	call	jnl
	lw	s2, 940(sp)
	lw	s3, 936(sp)
	lw	s1, 932(sp)
	lw	s0, 928(sp)
	sw	s2, 892(sp)
	sw	s3, 888(sp)
	sw	s1, 884(sp)
	sw	s0, 880(sp)
	sw	s2, 908(sp)
	sw	s3, 904(sp)
	sw	s1, 900(sp)
	addi	a0, sp, 896
	addi	a1, sp, 880
	sw	s0, 896(sp)
	call	__unordtf2
	bnez	a0, .LBB0_50
# %bb.33:
	sw	s0, 864(sp)
	sw	s1, 868(sp)
	sw	s3, 872(sp)
	lui	a0, %hi(.L.str.43)
	addi	a0, a0, %lo(.L.str.43)
	addi	a1, sp, 864
	sw	s2, 876(sp)
	call	printf
.LBB0_34:
	lw	a3, 244(s5)
	lw	a0, 248(s5)
	lw	a1, 252(s5)
	lw	a2, 256(s5)
	sw	a2, 844(sp)
	sw	a1, 840(sp)
	sw	a0, 836(sp)
	addi	a0, sp, 848
	li	a1, 20
	addi	a2, sp, 832
	sw	a3, 832(sp)
	call	jnl
	lw	s2, 860(sp)
	lw	s3, 856(sp)
	lw	s1, 852(sp)
	lw	s0, 848(sp)
	sw	s2, 812(sp)
	sw	s3, 808(sp)
	sw	s1, 804(sp)
	sw	s0, 800(sp)
	sw	s2, 828(sp)
	sw	s3, 824(sp)
	sw	s1, 820(sp)
	addi	a0, sp, 816
	addi	a1, sp, 800
	sw	s0, 816(sp)
	call	__unordtf2
	bnez	a0, .LBB0_51
# %bb.35:
	sw	s0, 784(sp)
	sw	s1, 788(sp)
	sw	s3, 792(sp)
	lui	a0, %hi(.L.str.43)
	addi	a0, a0, %lo(.L.str.43)
	addi	a1, sp, 784
	sw	s2, 796(sp)
	call	printf
.LBB0_36:
	lw	a3, 244(s5)
	lw	a0, 248(s5)
	lw	a1, 252(s5)
	lw	a2, 256(s5)
	sw	a2, 764(sp)
	sw	a1, 760(sp)
	sw	a0, 756(sp)
	addi	a0, sp, 768
	li	a1, 4
	addi	a2, sp, 752
	sw	a3, 752(sp)
	call	ynl
	lw	s2, 780(sp)
	lw	s3, 776(sp)
	lw	s1, 772(sp)
	lw	s0, 768(sp)
	sw	s2, 732(sp)
	sw	s3, 728(sp)
	sw	s1, 724(sp)
	sw	s0, 720(sp)
	sw	s2, 748(sp)
	sw	s3, 744(sp)
	sw	s1, 740(sp)
	addi	a0, sp, 736
	addi	a1, sp, 720
	sw	s0, 736(sp)
	call	__unordtf2
	bnez	a0, .LBB0_52
# %bb.37:
	sw	s0, 704(sp)
	sw	s1, 708(sp)
	sw	s3, 712(sp)
	lui	a0, %hi(.L.str.43)
	addi	a0, a0, %lo(.L.str.43)
	addi	a1, sp, 704
	sw	s2, 716(sp)
	call	printf
.LBB0_38:
	sw	zero, 680(sp)
	sw	zero, 676(sp)
	sw	zero, 672(sp)
	lui	a0, 262222
	addi	a3, a0, 1024
	addi	a0, sp, 688
	li	a1, -3
	addi	a2, sp, 672
	sw	a3, 684(sp)
	call	ynl
	lw	s2, 700(sp)
	lw	s3, 696(sp)
	lw	s1, 692(sp)
	lw	s0, 688(sp)
	sw	s2, 652(sp)
	sw	s3, 648(sp)
	sw	s1, 644(sp)
	sw	s0, 640(sp)
	sw	s2, 668(sp)
	sw	s3, 664(sp)
	sw	s1, 660(sp)
	addi	a0, sp, 656
	addi	a1, sp, 640
	sw	s0, 656(sp)
	call	__unordtf2
	bnez	a0, .LBB0_53
# %bb.39:
	sw	s0, 624(sp)
	sw	s1, 628(sp)
	sw	s3, 632(sp)
	lui	a0, %hi(.L.str.43)
	addi	a0, a0, %lo(.L.str.43)
	addi	a1, sp, 624
	sw	s2, 636(sp)
	call	printf
.LBB0_40:
	lw	a3, 228(s5)
	lw	a0, 232(s5)
	lw	a1, 236(s5)
	lw	a2, 240(s5)
	lui	s2, 262144
	sw	s2, 588(sp)
	sw	zero, 584(sp)
	sw	zero, 580(sp)
	sw	zero, 576(sp)
	sw	a2, 604(sp)
	sw	a1, 600(sp)
	sw	a0, 596(sp)
	addi	a0, sp, 608
	addi	a1, sp, 592
	addi	a2, sp, 576
	sw	a3, 592(sp)
	call	nextafterl
	lw	a2, 608(sp)
	lw	a0, 612(sp)
	lw	a1, 616(sp)
	lw	a3, 620(sp)
	lui	s3, 262128
	sw	s3, 332(sp)
	sw	zero, 328(sp)
	sw	zero, 324(sp)
	sw	zero, 320(sp)
	sw	a3, 348(sp)
	sw	a1, 344(sp)
	sw	a0, 340(sp)
	addi	a0, sp, 336
	addi	a1, sp, 320
	sw	a2, 336(sp)
	call	__gttf2
	lw	a3, 228(s5)
	lw	a1, 232(s5)
	lw	a2, 236(s5)
	lw	a4, 240(s5)
	sgtz	s1, a0
	sw	s2, 540(sp)
	sw	zero, 536(sp)
	sw	zero, 532(sp)
	sw	zero, 528(sp)
	sw	a4, 556(sp)
	sw	a2, 552(sp)
	sw	a1, 548(sp)
	addi	a0, sp, 560
	addi	a1, sp, 544
	addi	a2, sp, 528
	sw	a3, 544(sp)
	call	nextafterl
	lw	a3, 560(sp)
	lw	a0, 564(sp)
	lw	a1, 568(sp)
	lw	a2, 572(sp)
	sw	zero, 492(sp)
	sw	zero, 488(sp)
	sw	zero, 484(sp)
	sw	zero, 480(sp)
	sw	a2, 508(sp)
	sw	a1, 504(sp)
	sw	a0, 500(sp)
	addi	a0, sp, 512
	addi	a1, sp, 496
	addi	a2, sp, 480
	sw	a3, 496(sp)
	call	nextafterl
	lw	a2, 512(sp)
	lw	a0, 516(sp)
	lw	a1, 520(sp)
	lw	a3, 524(sp)
	sw	s3, 300(sp)
	sw	zero, 296(sp)
	sw	zero, 292(sp)
	sw	zero, 288(sp)
	sw	a3, 316(sp)
	sw	a1, 312(sp)
	sw	a0, 308(sp)
	addi	a0, sp, 304
	addi	a1, sp, 288
	sw	a2, 304(sp)
	call	__eqtf2
	seqz	a2, a0
	lui	a0, %hi(.L.str.5)
	addi	a0, a0, %lo(.L.str.5)
	mv	a1, s1
	call	printf
	lw	a1, 228(s5)
	lw	a0, 232(s5)
	lw	a2, 236(s5)
	lw	a3, 240(s5)
	sw	a3, 284(sp)
	sw	a2, 280(sp)
	sw	a0, 276(sp)
	addi	a0, sp, 272
	sw	a1, 272(sp)
	call	__trunctfdf2
	sw	s2, 476(sp)
	sw	zero, 472(sp)
	sw	zero, 468(sp)
	addi	a0, sp, 464
	sw	zero, 464(sp)
	call	nexttoward
	lw	a1, 228(s5)
	lw	a0, 232(s5)
	lw	a2, 236(s5)
	lw	a3, 240(s5)
	fmv.d	fs0, fa0
	sw	a3, 268(sp)
	sw	a2, 264(sp)
	sw	a0, 260(sp)
	addi	a0, sp, 256
	sw	a1, 256(sp)
	call	__trunctfsf2
	lui	s3, 262112
	sw	s3, 460(sp)
	sw	zero, 456(sp)
	sw	zero, 452(sp)
	addi	a0, sp, 448
	sw	zero, 448(sp)
	call	nexttowardf
	fcvt.d.s	fa5, fa0
	fsd	fs0, 24(sp)
	lw	a2, 24(sp)
	lw	a3, 28(sp)
	fsd	fa5, 24(sp)
	lw	a4, 24(sp)
	lw	a5, 28(sp)
	lui	a0, %hi(.L.str.6)
	addi	a0, a0, %lo(.L.str.6)
	call	printf
	lw	a3, 228(s5)
	lw	a0, 232(s5)
	lw	a1, 236(s5)
	lw	a2, 240(s5)
	lui	a4, 261488
	sw	a4, 220(sp)
	sw	zero, 216(sp)
	sw	zero, 212(sp)
	sw	zero, 208(sp)
	sw	a2, 236(sp)
	sw	a1, 232(sp)
	sw	a0, 228(sp)
	addi	a0, sp, 240
	addi	a1, sp, 224
	addi	a2, sp, 208
	sw	a3, 224(sp)
	call	__addtf3
	lw	s2, 240(sp)
	lw	s4, 244(sp)
	lw	s0, 248(sp)
	lw	s1, 252(sp)
	lw	a3, 228(s5)
	lw	a0, 232(s5)
	lw	a1, 236(s5)
	lw	a2, 240(s5)
	lui	a4, 785776
	sw	a4, 172(sp)
	sw	zero, 168(sp)
	sw	zero, 164(sp)
	sw	zero, 160(sp)
	sw	a2, 188(sp)
	sw	a1, 184(sp)
	sw	a0, 180(sp)
	addi	a0, sp, 192
	addi	a1, sp, 176
	addi	a2, sp, 160
	sw	a3, 176(sp)
	call	__addtf3
	lw	a4, 192(sp)
	lw	a0, 196(sp)
	lw	a1, 200(sp)
	lw	a2, 204(sp)
	lui	a3, 786416
	sw	a3, 396(sp)
	sw	zero, 392(sp)
	sw	zero, 388(sp)
	sw	zero, 384(sp)
	sw	s1, 428(sp)
	sw	s0, 424(sp)
	sw	s4, 420(sp)
	sw	s2, 416(sp)
	sw	a2, 412(sp)
	sw	a1, 408(sp)
	sw	a0, 404(sp)
	addi	a0, sp, 432
	addi	a1, sp, 416
	addi	a2, sp, 400
	addi	a3, sp, 384
	sw	a4, 400(sp)
	call	fmal
	lw	a2, 432(sp)
	lw	a0, 436(sp)
	lw	a1, 440(sp)
	lw	a3, 444(sp)
	lui	a4, 785136
	sw	a4, 140(sp)
	sw	zero, 136(sp)
	sw	zero, 132(sp)
	sw	zero, 128(sp)
	sw	a3, 156(sp)
	sw	a1, 152(sp)
	sw	a0, 148(sp)
	addi	a0, sp, 144
	addi	a1, sp, 128
	sw	a2, 144(sp)
	call	__eqtf2
	lw	a3, 260(s5)
	lw	a1, 264(s5)
	lw	a2, 268(s5)
	lw	a4, 272(s5)
	seqz	s2, a0
	lui	a0, 786400
	sw	a0, 92(sp)
	sw	zero, 88(sp)
	sw	zero, 84(sp)
	sw	zero, 80(sp)
	sw	a4, 108(sp)
	sw	a2, 104(sp)
	sw	a1, 100(sp)
	addi	a0, sp, 112
	addi	a1, sp, 96
	addi	a2, sp, 80
	sw	a3, 96(sp)
	call	__multf3
	lw	a1, 112(sp)
	lw	a0, 116(sp)
	lw	a2, 120(sp)
	lw	a3, 124(sp)
	sw	a3, 380(sp)
	sw	a2, 376(sp)
	sw	a0, 372(sp)
	addi	a0, sp, 368
	sw	a1, 368(sp)
	call	lroundl
	lw	a3, 260(s5)
	lw	a1, 264(s5)
	lw	a2, 268(s5)
	lw	a4, 272(s5)
	mv	s1, a0
	sw	s3, 44(sp)
	sw	zero, 40(sp)
	sw	zero, 36(sp)
	sw	zero, 32(sp)
	sw	a4, 60(sp)
	sw	a2, 56(sp)
	sw	a1, 52(sp)
	addi	a0, sp, 64
	addi	a1, sp, 48
	addi	a2, sp, 32
	sw	a3, 48(sp)
	call	__multf3
	lw	a1, 64(sp)
	lw	a0, 68(sp)
	lw	a2, 72(sp)
	lw	a3, 76(sp)
	sw	a3, 364(sp)
	sw	a2, 360(sp)
	sw	a0, 356(sp)
	addi	a0, sp, 352
	sw	a1, 352(sp)
	call	lrintl
	mv	a3, a0
	lui	a0, %hi(.L.str.7)
	addi	a0, a0, %lo(.L.str.7)
	mv	a1, s2
	mv	a2, s1
	call	printf
	li	a0, 0
	addi	sp, sp, 2032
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
	fld	fs0, 192(sp)                    # 8-byte Folded Reload
	addi	sp, sp, 256
	ret
.LBB0_41:
	lui	a0, %hi(.L.str.42)
	addi	a0, a0, %lo(.L.str.42)
	call	printf
	j	.LBB0_16
.LBB0_42:
	lui	a0, %hi(.L.str.42)
	addi	a0, a0, %lo(.L.str.42)
	call	printf
	j	.LBB0_18
.LBB0_43:
	lui	a0, %hi(.L.str.42)
	addi	a0, a0, %lo(.L.str.42)
	call	printf
	j	.LBB0_20
.LBB0_44:
	lui	a0, %hi(.L.str.42)
	addi	a0, a0, %lo(.L.str.42)
	call	printf
	j	.LBB0_22
.LBB0_45:
	lui	a0, %hi(.L.str.42)
	addi	a0, a0, %lo(.L.str.42)
	call	printf
	j	.LBB0_24
.LBB0_46:
	lui	a0, %hi(.L.str.42)
	addi	a0, a0, %lo(.L.str.42)
	call	printf
	j	.LBB0_26
.LBB0_47:
	lui	a0, %hi(.L.str.42)
	addi	a0, a0, %lo(.L.str.42)
	call	printf
	j	.LBB0_28
.LBB0_48:
	lui	a0, %hi(.L.str.42)
	addi	a0, a0, %lo(.L.str.42)
	call	printf
	j	.LBB0_30
.LBB0_49:
	lui	a0, %hi(.L.str.42)
	addi	a0, a0, %lo(.L.str.42)
	call	printf
	j	.LBB0_32
.LBB0_50:
	lui	a0, %hi(.L.str.42)
	addi	a0, a0, %lo(.L.str.42)
	call	printf
	j	.LBB0_34
.LBB0_51:
	lui	a0, %hi(.L.str.42)
	addi	a0, a0, %lo(.L.str.42)
	call	printf
	j	.LBB0_36
.LBB0_52:
	lui	a0, %hi(.L.str.42)
	addi	a0, a0, %lo(.L.str.42)
	call	printf
	j	.LBB0_38
.LBB0_53:
	lui	a0, %hi(.L.str.42)
	addi	a0, a0, %lo(.L.str.42)
	call	printf
	j	.LBB0_40
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
                                        # -- End function
	.type	main.in,@object                 # @main.in
	.section	.rodata,"a",@progbits
	.p2align	4, 0x0
main.in:
	.quad	0x0000000000000000              # fp128 0
	.quad	0x0000000000000000
	.quad	0x0000000000000000              # fp128 -0
	.quad	0x8000000000000000
	.quad	0x0000000000000000              # fp128 0.375
	.quad	0x3ffd800000000000
	.quad	0x0000000000000000              # fp128 -0.75
	.quad	0xbffe800000000000
	.quad	0x0000000000000000              # fp128 1
	.quad	0x3fff000000000000
	.quad	0x0000000000000000              # fp128 1.0625
	.quad	0x3fff100000000000
	.quad	0x0000000000000000              # fp128 -2.5
	.quad	0xc000400000000000
	.quad	0x0000000000000000              # fp128 7.25
	.quad	0x4001d00000000000
	.quad	0x0000000000000000              # fp128 20.5
	.quad	0x4003480000000000
	.quad	0x0000000000000000              # fp128 8.47032947254300339068322500679641962E-22
	.quad	0x3fb9000000000000
	.quad	0x0000000000000000              # fp128 +Inf
	.quad	0x7fff000000000000
	.size	main.in, 176

	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"%s"
	.size	.L.str, 3

	.type	one,@object                     # @one
	.section	.rodata,"a",@progbits
	.p2align	2, 0x0
one:
	.word	.L.str.8
	.word	expl
	.word	.L.str.9
	.word	expm1l
	.word	.L.str.10
	.word	exp2l
	.word	.L.str.11
	.word	logl
	.word	.L.str.12
	.word	log2l
	.word	.L.str.13
	.word	log10l
	.word	.L.str.14
	.word	log1pl
	.word	.L.str.15
	.word	sinl
	.word	.L.str.16
	.word	cosl
	.word	.L.str.17
	.word	tanl
	.word	.L.str.18
	.word	asinl
	.word	.L.str.19
	.word	acosl
	.word	.L.str.20
	.word	atanl
	.word	.L.str.21
	.word	sinhl
	.word	.L.str.22
	.word	coshl
	.word	.L.str.23
	.word	tanhl
	.word	.L.str.24
	.word	asinhl
	.word	.L.str.25
	.word	acoshl
	.word	.L.str.26
	.word	atanhl
	.word	.L.str.27
	.word	cbrtl
	.word	.L.str.28
	.word	erfl
	.word	.L.str.29
	.word	erfcl
	.word	.L.str.30
	.word	tgammal
	.word	.L.str.31
	.word	lgammal
	.word	.L.str.32
	.word	sqrtl
	.word	.L.str.33
	.word	j0l
	.word	.L.str.34
	.word	j1l
	.word	.L.str.35
	.word	y0l
	.word	.L.str.36
	.word	y1l
	.word	.L.str.37
	.word	rintl
	.word	.L.str.38
	.word	nearbyintl
	.word	.L.str.39
	.word	roundl
	.word	.L.str.40
	.word	roundevenl
	.word	.L.str.41
	.word	logbl
	.size	one, 272

	.type	two,@object                     # @two
	.p2align	2, 0x0
two:
	.word	.L.str.44
	.word	atan2l
	.word	.L.str.45
	.word	powl
	.word	.L.str.46
	.word	hypotl
	.word	.L.str.47
	.word	fmodl
	.word	.L.str.48
	.word	remainderl
	.word	.L.str.49
	.word	fdiml
	.word	.L.str.50
	.word	fminl
	.word	.L.str.51
	.word	fmaxl
	.word	.L.str.52
	.word	copysignl
	.size	two, 72

	.type	.L.str.2,@object                # @.str.2
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.2:
	.asciz	"signgam %d\n"
	.size	.L.str.2, 12

	.type	.L.str.3,@object                # @.str.3
.L.str.3:
	.asciz	" %d %d"
	.size	.L.str.3, 7

	.type	.L.str.4,@object                # @.str.4
.L.str.4:
	.asciz	" %d\n"
	.size	.L.str.4, 5

	.type	.L.str.5,@object                # @.str.5
.L.str.5:
	.asciz	" %d %d\n"
	.size	.L.str.5, 8

	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"%a %a\n"
	.size	.L.str.6, 7

	.type	.L.str.7,@object                # @.str.7
.L.str.7:
	.asciz	"%d %ld %ld\n"
	.size	.L.str.7, 12

	.type	.L.str.8,@object                # @.str.8
.L.str.8:
	.asciz	"expl"
	.size	.L.str.8, 5

	.type	.L.str.9,@object                # @.str.9
.L.str.9:
	.asciz	"expm1l"
	.size	.L.str.9, 7

	.type	.L.str.10,@object               # @.str.10
.L.str.10:
	.asciz	"exp2l"
	.size	.L.str.10, 6

	.type	.L.str.11,@object               # @.str.11
.L.str.11:
	.asciz	"logl"
	.size	.L.str.11, 5

	.type	.L.str.12,@object               # @.str.12
.L.str.12:
	.asciz	"log2l"
	.size	.L.str.12, 6

	.type	.L.str.13,@object               # @.str.13
.L.str.13:
	.asciz	"log10l"
	.size	.L.str.13, 7

	.type	.L.str.14,@object               # @.str.14
.L.str.14:
	.asciz	"log1pl"
	.size	.L.str.14, 7

	.type	.L.str.15,@object               # @.str.15
.L.str.15:
	.asciz	"sinl"
	.size	.L.str.15, 5

	.type	.L.str.16,@object               # @.str.16
.L.str.16:
	.asciz	"cosl"
	.size	.L.str.16, 5

	.type	.L.str.17,@object               # @.str.17
.L.str.17:
	.asciz	"tanl"
	.size	.L.str.17, 5

	.type	.L.str.18,@object               # @.str.18
.L.str.18:
	.asciz	"asinl"
	.size	.L.str.18, 6

	.type	.L.str.19,@object               # @.str.19
.L.str.19:
	.asciz	"acosl"
	.size	.L.str.19, 6

	.type	.L.str.20,@object               # @.str.20
.L.str.20:
	.asciz	"atanl"
	.size	.L.str.20, 6

	.type	.L.str.21,@object               # @.str.21
.L.str.21:
	.asciz	"sinhl"
	.size	.L.str.21, 6

	.type	.L.str.22,@object               # @.str.22
.L.str.22:
	.asciz	"coshl"
	.size	.L.str.22, 6

	.type	.L.str.23,@object               # @.str.23
.L.str.23:
	.asciz	"tanhl"
	.size	.L.str.23, 6

	.type	.L.str.24,@object               # @.str.24
.L.str.24:
	.asciz	"asinhl"
	.size	.L.str.24, 7

	.type	.L.str.25,@object               # @.str.25
.L.str.25:
	.asciz	"acoshl"
	.size	.L.str.25, 7

	.type	.L.str.26,@object               # @.str.26
.L.str.26:
	.asciz	"atanhl"
	.size	.L.str.26, 7

	.type	.L.str.27,@object               # @.str.27
.L.str.27:
	.asciz	"cbrtl"
	.size	.L.str.27, 6

	.type	.L.str.28,@object               # @.str.28
.L.str.28:
	.asciz	"erfl"
	.size	.L.str.28, 5

	.type	.L.str.29,@object               # @.str.29
.L.str.29:
	.asciz	"erfcl"
	.size	.L.str.29, 6

	.type	.L.str.30,@object               # @.str.30
.L.str.30:
	.asciz	"tgammal"
	.size	.L.str.30, 8

	.type	.L.str.31,@object               # @.str.31
.L.str.31:
	.asciz	"lgammal"
	.size	.L.str.31, 8

	.type	.L.str.32,@object               # @.str.32
.L.str.32:
	.asciz	"sqrtl"
	.size	.L.str.32, 6

	.type	.L.str.33,@object               # @.str.33
.L.str.33:
	.asciz	"j0l"
	.size	.L.str.33, 4

	.type	.L.str.34,@object               # @.str.34
.L.str.34:
	.asciz	"j1l"
	.size	.L.str.34, 4

	.type	.L.str.35,@object               # @.str.35
.L.str.35:
	.asciz	"y0l"
	.size	.L.str.35, 4

	.type	.L.str.36,@object               # @.str.36
.L.str.36:
	.asciz	"y1l"
	.size	.L.str.36, 4

	.type	.L.str.37,@object               # @.str.37
.L.str.37:
	.asciz	"rintl"
	.size	.L.str.37, 6

	.type	.L.str.38,@object               # @.str.38
.L.str.38:
	.asciz	"nearbyintl"
	.size	.L.str.38, 11

	.type	.L.str.39,@object               # @.str.39
.L.str.39:
	.asciz	"roundl"
	.size	.L.str.39, 7

	.type	.L.str.40,@object               # @.str.40
.L.str.40:
	.asciz	"roundevenl"
	.size	.L.str.40, 11

	.type	.L.str.41,@object               # @.str.41
.L.str.41:
	.asciz	"logbl"
	.size	.L.str.41, 6

	.type	.L.str.42,@object               # @.str.42
.L.str.42:
	.asciz	" nan"
	.size	.L.str.42, 5

	.type	.L.str.43,@object               # @.str.43
.L.str.43:
	.asciz	" %.13Lg"
	.size	.L.str.43, 8

	.type	.L.str.44,@object               # @.str.44
.L.str.44:
	.asciz	"atan2l"
	.size	.L.str.44, 7

	.type	.L.str.45,@object               # @.str.45
.L.str.45:
	.asciz	"powl"
	.size	.L.str.45, 5

	.type	.L.str.46,@object               # @.str.46
.L.str.46:
	.asciz	"hypotl"
	.size	.L.str.46, 7

	.type	.L.str.47,@object               # @.str.47
.L.str.47:
	.asciz	"fmodl"
	.size	.L.str.47, 6

	.type	.L.str.48,@object               # @.str.48
.L.str.48:
	.asciz	"remainderl"
	.size	.L.str.48, 11

	.type	.L.str.49,@object               # @.str.49
.L.str.49:
	.asciz	"fdiml"
	.size	.L.str.49, 6

	.type	.L.str.50,@object               # @.str.50
.L.str.50:
	.asciz	"fminl"
	.size	.L.str.50, 6

	.type	.L.str.51,@object               # @.str.51
.L.str.51:
	.asciz	"fmaxl"
	.size	.L.str.51, 6

	.type	.L.str.52,@object               # @.str.52
.L.str.52:
	.asciz	"copysignl"
	.size	.L.str.52, 10

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym lgammal
	.addrsig_sym sinl
	.addrsig_sym expl
	.addrsig_sym expm1l
	.addrsig_sym exp2l
	.addrsig_sym logl
	.addrsig_sym log2l
	.addrsig_sym log10l
	.addrsig_sym log1pl
	.addrsig_sym cosl
	.addrsig_sym tanl
	.addrsig_sym asinl
	.addrsig_sym acosl
	.addrsig_sym atanl
	.addrsig_sym sinhl
	.addrsig_sym coshl
	.addrsig_sym tanhl
	.addrsig_sym asinhl
	.addrsig_sym acoshl
	.addrsig_sym atanhl
	.addrsig_sym cbrtl
	.addrsig_sym erfl
	.addrsig_sym erfcl
	.addrsig_sym tgammal
	.addrsig_sym sqrtl
	.addrsig_sym j0l
	.addrsig_sym j1l
	.addrsig_sym y0l
	.addrsig_sym y1l
	.addrsig_sym rintl
	.addrsig_sym nearbyintl
	.addrsig_sym roundl
	.addrsig_sym roundevenl
	.addrsig_sym logbl
	.addrsig_sym atan2l
	.addrsig_sym powl
	.addrsig_sym hypotl
	.addrsig_sym fmodl
	.addrsig_sym remainderl
	.addrsig_sym fdiml
	.addrsig_sym fminl
	.addrsig_sym fmaxl
	.addrsig_sym copysignl
