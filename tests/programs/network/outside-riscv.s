	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"outside.c"
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -368
	.cfi_def_cfa_offset 368
	sw	ra, 364(sp)                     # 4-byte Folded Spill
	sw	s0, 360(sp)                     # 4-byte Folded Spill
	sw	s1, 356(sp)                     # 4-byte Folded Spill
	sw	s2, 352(sp)                     # 4-byte Folded Spill
	sw	s3, 348(sp)                     # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	.cfi_offset s2, -16
	.cfi_offset s3, -20
	lui	a0, %hi(stdout)
	lw	a0, %lo(stdout)(a0)
	li	a2, 2
	li	a1, 0
	li	a3, 0
	call	setvbuf
	lui	a0, %hi(.L.str)
	addi	a0, a0, %lo(.L.str)
	lui	a1, %hi(.L.str.1)
	addi	a1, a1, %lo(.L.str.1)
	call	reach
	mv	s0, a0
	lui	a0, %hi(.L.str.2)
	addi	a1, a0, %lo(.L.str.2)
	li	a2, 5
	li	s1, 5
	mv	a0, s0
	li	a3, 0
	call	send
	addi	a1, sp, 148
	li	a2, 100
	mv	a0, s0
	li	a3, 0
	call	recv
	mv	a1, a0
	lui	a0, %hi(.L.str.3)
	addi	s2, a0, %lo(.L.str.3)
	addi	a2, sp, 148
	mv	a0, s2
	call	printf
	li	a0, 16
	sw	a0, 28(sp)
	addi	a1, sp, 32
	addi	a2, sp, 28
	mv	a0, s0
	call	getpeername
	lw	a1, 28(sp)
	addi	a0, sp, 32
	addi	a2, sp, 48
	li	a3, 100
	addi	a4, sp, 148
	li	a5, 100
	li	a6, 2
	call	getnameinfo
	lw	a0, 36(sp)
	call	inet_ntoa
	mv	a3, a0
	lui	a0, %hi(.L.str.4)
	addi	a0, a0, %lo(.L.str.4)
	addi	a1, sp, 48
	addi	a2, sp, 148
	call	printf
	addi	a1, sp, 148
	li	a2, 100
	li	a3, 64
	mv	a0, s0
	call	recv
	li	a1, 0
	bgez	a0, .LBB0_2
# %bb.1:
	call	__errno_location
	lw	a0, 0(a0)
	addi	a0, a0, -11
	seqz	a1, a0
.LBB0_2:
	lui	a0, %hi(.L.str.5)
	addi	a0, a0, %lo(.L.str.5)
	call	printf
	sw	s0, 20(sp)
	sw	s1, 24(sp)
	addi	a0, sp, 20
	li	a1, 1
	li	s3, 1
	li	a2, 0
	call	poll
	lh	a2, 26(sp)
	mv	a1, a0
	lui	a0, %hi(.L.str.6)
	addi	s1, a0, %lo(.L.str.6)
	mv	a0, s1
	call	printf
	lui	a0, %hi(.L.str.7)
	addi	a1, a0, %lo(.L.str.7)
	li	a2, 3
	mv	a0, s0
	li	a3, 0
	call	send
	sh	s3, 24(sp)
	addi	a0, sp, 20
	li	a1, 1
	li	a2, 2000
	call	poll
	lh	a2, 26(sp)
	mv	a1, a0
	mv	a0, s1
	call	printf
	addi	a1, sp, 148
	li	a2, 100
	mv	a0, s0
	li	a3, 0
	call	recv
	mv	a1, a0
	addi	a2, sp, 148
	mv	a0, s2
	call	printf
	li	a0, 0
	call	epoll_create1
	mv	s1, a0
	lui	a0, 524288
	addi	a0, a0, 1
	sw	a0, 0(sp)
	sw	s0, 8(sp)
	li	a1, 1
	mv	a3, sp
	mv	a0, s1
	mv	a2, s0
	call	epoll_ctl
	call	fork
	beqz	a0, .LBB0_16
# %bb.3:
	li	a0, 0
	call	wait
	mv	a1, sp
	li	a2, 1
	li	a3, 2000
	mv	a0, s1
	call	epoll_wait
	mv	a1, a0
	lui	a0, %hi(.L.str.9)
	addi	a0, a0, %lo(.L.str.9)
	call	printf
	addi	a1, sp, 148
	li	a2, 100
	mv	a0, s0
	li	a3, 0
	call	recv
	mv	a1, a0
	lui	a0, %hi(.L.str.3)
	addi	a0, a0, %lo(.L.str.3)
	addi	a2, sp, 148
	call	printf
	lui	a0, %hi(.L.str.10)
	addi	a1, a0, %lo(.L.str.10)
	li	a2, 3
	mv	a0, s0
	li	a3, 0
	call	send
	addi	a1, sp, 248
	li	a2, 100
	mv	a0, s0
	call	read
	blez	a0, .LBB0_6
# %bb.4:
	mv	a2, a0
	lui	s1, %hi(stdout)
.LBB0_5:                                # =>This Inner Loop Header: Depth=1
	lw	a3, %lo(stdout)(s1)
	addi	a0, sp, 248
	li	a1, 1
	call	fwrite
	addi	a1, sp, 248
	li	a2, 100
	mv	a0, s0
	call	read
	mv	a2, a0
	bgtz	a0, .LBB0_5
.LBB0_6:
	mv	a0, s0
	call	close
	li	a0, 10
	call	putchar
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	lui	a1, %hi(.L.str.13)
	addi	a1, a1, %lo(.L.str.13)
	call	reach
	mv	s0, a0
	lui	a0, %hi(.L.str.14)
	addi	a1, a0, %lo(.L.str.14)
	mv	a0, s0
	call	dprintf
	lui	a0, %hi(.L.str.15)
	addi	a1, a0, %lo(.L.str.15)
	mv	a0, s0
	call	dprintf
	lui	a0, %hi(.L.str.16)
	addi	a1, a0, %lo(.L.str.16)
	mv	a0, s0
	call	dprintf
	addi	a1, sp, 248
	li	a2, 100
	mv	a0, s0
	call	read
	blez	a0, .LBB0_9
# %bb.7:
	mv	a2, a0
	lui	s1, %hi(stdout)
.LBB0_8:                                # =>This Inner Loop Header: Depth=1
	lw	a3, %lo(stdout)(s1)
	addi	a0, sp, 248
	li	a1, 1
	call	fwrite
	addi	a1, sp, 248
	li	a2, 100
	mv	a0, s0
	call	read
	mv	a2, a0
	bgtz	a0, .LBB0_8
.LBB0_9:
	mv	a0, s0
	call	close
	lui	a0, %hi(.L.str.17)
	addi	a0, a0, %lo(.L.str.17)
	lui	a1, %hi(.L.str.18)
	addi	a1, a1, %lo(.L.str.18)
	call	reach
	mv	s0, a0
	lui	a0, %hi(.L.str.19)
	addi	a1, a0, %lo(.L.str.19)
	mv	a0, s0
	call	dprintf
	addi	a1, sp, 248
	li	a2, 100
	mv	a0, s0
	call	read
	blez	a0, .LBB0_12
# %bb.10:
	mv	a2, a0
	lui	s1, %hi(stdout)
.LBB0_11:                               # =>This Inner Loop Header: Depth=1
	lw	a3, %lo(stdout)(s1)
	addi	a0, sp, 248
	li	a1, 1
	call	fwrite
	addi	a1, sp, 248
	li	a2, 100
	mv	a0, s0
	call	read
	mv	a2, a0
	bgtz	a0, .LBB0_11
.LBB0_12:
	mv	a0, s0
	call	close
	lui	a0, %hi(.L.str.12)
	addi	a0, a0, %lo(.L.str.12)
	lui	a1, %hi(.L.str.20)
	addi	a1, a1, %lo(.L.str.20)
	call	reach
	mv	s0, a0
	lui	a0, %hi(.L.str.21)
	addi	a1, a0, %lo(.L.str.21)
	mv	a0, s0
	call	dprintf
	addi	a1, sp, 248
	li	a2, 100
	mv	a0, s0
	call	read
	blez	a0, .LBB0_15
# %bb.13:
	mv	a2, a0
	lui	s1, %hi(stdout)
.LBB0_14:                               # =>This Inner Loop Header: Depth=1
	lw	a3, %lo(stdout)(s1)
	addi	a0, sp, 248
	li	a1, 1
	call	fwrite
	addi	a1, sp, 248
	li	a2, 100
	mv	a0, s0
	call	read
	mv	a2, a0
	bgtz	a0, .LBB0_14
.LBB0_15:
	mv	a0, s0
	call	close
	lui	a0, %hi(.L.str.22)
	addi	a0, a0, %lo(.L.str.22)
	lui	a1, %hi(.L.str.13)
	addi	a1, a1, %lo(.L.str.13)
	call	reach
	lui	a0, %hi(.L.str.23)
	addi	a0, a0, %lo(.L.str.23)
	call	gethostbyname
	lw	a1, 16(a0)
	lw	a1, 0(a1)
	lw	s0, 0(a0)
	lw	a0, 0(a1)
	call	inet_ntoa
	mv	a2, a0
	lui	a0, %hi(.L.str.24)
	addi	a0, a0, %lo(.L.str.24)
	mv	a1, s0
	call	printf
	li	a0, 0
	lw	ra, 364(sp)                     # 4-byte Folded Reload
	lw	s0, 360(sp)                     # 4-byte Folded Reload
	lw	s1, 356(sp)                     # 4-byte Folded Reload
	lw	s2, 352(sp)                     # 4-byte Folded Reload
	lw	s3, 348(sp)                     # 4-byte Folded Reload
	addi	sp, sp, 368
	ret
.LBB0_16:
	lui	a0, %hi(.L.str.8)
	addi	a1, a0, %lo(.L.str.8)
	li	a2, 12
	mv	a0, s0
	li	a3, 0
	call	send
	li	a0, 0
	call	_exit
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
                                        # -- End function
	.p2align	1                               # -- Begin function reach
	.type	reach,@function
reach:                                  # @reach
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -48
	.cfi_def_cfa_offset 48
	sw	ra, 44(sp)                      # 4-byte Folded Spill
	sw	s0, 40(sp)                      # 4-byte Folded Spill
	sw	s1, 36(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	.cfi_offset s1, -12
	mv	s0, a0
	lui	a0, %hi(.L__const.reach.hints)
	lw	a2, %lo(.L__const.reach.hints)(a0)
	addi	a0, a0, %lo(.L__const.reach.hints)
	lw	a3, 28(a0)
	lw	a4, 24(a0)
	lw	a5, 20(a0)
	sw	a2, 4(sp)
	sw	a3, 32(sp)
	sw	a4, 28(sp)
	sw	a5, 24(sp)
	lw	a2, 16(a0)
	lw	a3, 12(a0)
	lw	a4, 8(a0)
	lw	a0, 4(a0)
	sw	a2, 20(sp)
	sw	a3, 16(sp)
	sw	a4, 12(sp)
	sw	a0, 8(sp)
	addi	a2, sp, 4
	mv	a3, sp
	mv	a0, s0
	call	getaddrinfo
	beqz	a0, .LBB1_2
# %bb.1:
	call	gai_strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.25)
	addi	a0, a0, %lo(.L.str.25)
	mv	a1, s0
	call	printf
	li	s1, -1
	j	.LBB1_5
.LBB1_2:
	lw	a2, 0(sp)
	lw	a0, 4(a2)
	lw	a1, 8(a2)
	lw	a2, 12(a2)
	call	socket
	lw	a2, 0(sp)
	lw	a1, 20(a2)
	lw	a2, 16(a2)
	mv	s1, a0
	call	connect
	beqz	a0, .LBB1_4
# %bb.3:
	call	__errno_location
	lw	a0, 0(a0)
	call	strerror
	mv	a2, a0
	lui	a0, %hi(.L.str.25)
	addi	a0, a0, %lo(.L.str.25)
	mv	a1, s0
	call	printf
	mv	a0, s1
	call	close
	li	s1, -1
.LBB1_4:
	lw	a0, 0(sp)
	call	freeaddrinfo
.LBB1_5:
	mv	a0, s1
	lw	ra, 44(sp)                      # 4-byte Folded Reload
	lw	s0, 40(sp)                      # 4-byte Folded Reload
	lw	s1, 36(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 48
	ret
.Lfunc_end1:
	.size	reach, .Lfunc_end1-reach
	.cfi_endproc
                                        # -- End function
	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"echo.test"
	.size	.L.str, 10

	.type	.L.str.1,@object                # @.str.1
.L.str.1:
	.asciz	"7"
	.size	.L.str.1, 2

	.type	.L.str.2,@object                # @.str.2
.L.str.2:
	.asciz	"hello"
	.size	.L.str.2, 6

	.type	.L.str.3,@object                # @.str.3
.L.str.3:
	.asciz	"%.*s\n"
	.size	.L.str.3, 6

	.type	.L.str.4,@object                # @.str.4
.L.str.4:
	.asciz	"%s %s %s\n"
	.size	.L.str.4, 10

	.type	.L.str.5,@object                # @.str.5
.L.str.5:
	.asciz	"again %d\n"
	.size	.L.str.5, 10

	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"poll %d %x\n"
	.size	.L.str.6, 12

	.type	.L.str.7,@object                # @.str.7
.L.str.7:
	.asciz	"one"
	.size	.L.str.7, 4

	.type	.L.str.8,@object                # @.str.8
.L.str.8:
	.asciz	"from a child"
	.size	.L.str.8, 13

	.type	.L.str.9,@object                # @.str.9
.L.str.9:
	.asciz	"epoll %d\n"
	.size	.L.str.9, 10

	.type	.L.str.10,@object               # @.str.10
.L.str.10:
	.asciz	"bye"
	.size	.L.str.10, 4

	.type	.L.str.12,@object               # @.str.12
.L.str.12:
	.asciz	"web.test"
	.size	.L.str.12, 9

	.type	.L.str.13,@object               # @.str.13
.L.str.13:
	.asciz	"80"
	.size	.L.str.13, 3

	.type	.L.str.14,@object               # @.str.14
.L.str.14:
	.asciz	"GET /a?b HTTP/1.1\r\nHost: web.test\r\nX-One: 1\r\nUser-Agent: me\r\n\r\nPOST /c HTTP/1.1\r\nHost: web.test\r\nContent-Length: 5\r\n\r\nab"
	.size	.L.str.14, 121

	.type	.L.str.15,@object               # @.str.15
.L.str.15:
	.asciz	"cdePUT /d HTTP/1.1\r\nHost: web.test\r\nTransfer-Encoding: chunked\r\n\r\n3\r\nxyz\r\n2\r\n12\r\n0\r\n\r\n"
	.size	.L.str.15, 87

	.type	.L.str.16,@object               # @.str.16
.L.str.16:
	.asciz	"HEAD /broken HTTP/1.1\r\nHost: web.test\r\nConnection: close\r\n\r\n"
	.size	.L.str.16, 61

	.type	.L.str.17,@object               # @.str.17
.L.str.17:
	.asciz	"10.1.2.3"
	.size	.L.str.17, 9

	.type	.L.str.18,@object               # @.str.18
.L.str.18:
	.asciz	"443"
	.size	.L.str.18, 4

	.type	.L.str.19,@object               # @.str.19
.L.str.19:
	.asciz	"GET / HTTP/1.0\n\n"
	.size	.L.str.19, 17

	.type	.L.str.20,@object               # @.str.20
.L.str.20:
	.asciz	"8080"
	.size	.L.str.20, 5

	.type	.L.str.21,@object               # @.str.21
.L.str.21:
	.asciz	"\026\003\001"
	.size	.L.str.21, 4

	.type	.L.str.22,@object               # @.str.22
.L.str.22:
	.asciz	"closed.test"
	.size	.L.str.22, 12

	.type	.L.str.23,@object               # @.str.23
.L.str.23:
	.asciz	"WEB.test"
	.size	.L.str.23, 9

	.type	.L.str.24,@object               # @.str.24
.L.str.24:
	.asciz	"%s %s\n"
	.size	.L.str.24, 7

	.type	.L__const.reach.hints,@object   # @__const.reach.hints
	.section	.rodata.cst32,"aM",@progbits,32
	.p2align	2, 0x0
.L__const.reach.hints:
	.word	0                               # 0x0
	.word	0                               # 0x0
	.word	1                               # 0x1
	.word	0                               # 0x0
	.word	0                               # 0x0
	.word	0
	.word	0
	.word	0
	.size	.L__const.reach.hints, 32

	.type	.L.str.25,@object               # @.str.25
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.25:
	.asciz	"%s: %s\n"
	.size	.L.str.25, 8

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
