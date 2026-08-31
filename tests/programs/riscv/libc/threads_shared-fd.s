	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.file	"threads_shared.c"
	.globl	address                         # -- Begin function address
	.p2align	1
	.type	address,@function
address:                                # @address
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
.Lpcrel_hi0:
	auipc	a0, %tls_gd_pcrel_hi(counter)
	addi	a0, a0, %pcrel_lo(.Lpcrel_hi0)
	call	__tls_get_addr
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end0:
	.size	address, .Lfunc_end0-address
                                        # -- End function
	.globl	bump                            # -- Begin function bump
	.p2align	1
	.type	bump,@function
bump:                                   # @bump
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
.Lpcrel_hi1:
	auipc	a0, %tls_gd_pcrel_hi(bump.calls)
	addi	a0, a0, %pcrel_lo(.Lpcrel_hi1)
	call	__tls_get_addr
	lw	a1, 0(a0)
	addi	a1, a1, 1
	sw	a1, 0(a0)
	li	a0, 100
	mul	s0, a1, a0
.Lpcrel_hi2:
	auipc	a0, %tls_gd_pcrel_hi(later)
	addi	a0, a0, %pcrel_lo(.Lpcrel_hi2)
	call	__tls_get_addr
	lw	a1, 0(a0)
	addi	a2, a1, 1
	add	a1, a2, s0
	sw	a2, 0(a0)
	mv	a0, a1
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.Lfunc_end1:
	.size	bump, .Lfunc_end1-bump
                                        # -- End function
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	sw	s2, 16(sp)                      # 4-byte Folded Spill
	sw	s3, 12(sp)                      # 4-byte Folded Spill
	sw	s4, 8(sp)                       # 4-byte Folded Spill
.Lpcrel_hi3:
	auipc	a0, %tls_gd_pcrel_hi(counter)
	addi	a0, a0, %pcrel_lo(.Lpcrel_hi3)
	call	__tls_get_addr
	mv	s2, a0
	lw	a0, 0(a0)
	addi	s0, a0, 2
	sw	s0, 0(s2)
	srai	s1, s0, 31
.Lpcrel_hi4:
	auipc	a0, %tls_gd_pcrel_hi(table)
	addi	a0, a0, %pcrel_lo(.Lpcrel_hi4)
	call	__tls_get_addr
	lw	a1, 8(a0)
	lw	a2, 12(a0)
	mulhu	a3, a1, s0
	mul	a4, a1, s1
	mul	a2, a2, s0
	add	a2, a2, a3
	add	a2, a2, a4
	mul	s3, a1, s0
	sw	s3, 8(a0)
	sw	a2, 12(a0)
.Lpcrel_hi5:
	auipc	a0, %tls_gd_pcrel_hi(blank)
	addi	a0, a0, %pcrel_lo(.Lpcrel_hi5)
	call	__tls_get_addr
	mv	s0, a0
	lbu	a0, 0(a0)
	li	a1, 9
	sb	a1, 39(s0)
	add	a0, a0, s3
	addi	s4, a0, 9
.Lpcrel_hi6:
	auipc	a0, %tls_gd_pcrel_hi(total)
	addi	a0, a0, %pcrel_lo(.Lpcrel_hi6)
	call	__tls_get_addr
	mv	s1, a0
	sw	s4, 0(a0)
	call	address
	lw	a1, 0(a0)
	addi	a1, a1, 1
	sw	a1, 0(a0)
	lw	a1, 0(s2)
	lbu	a3, 39(s0)
	lw	a4, 0(s1)
.Lpcrel_hi7:
	auipc	a0, %pcrel_hi(.L.str)
	addi	a0, a0, %pcrel_lo(.Lpcrel_hi7)
	mv	a2, s3
	call	printf
	call	bump
	mv	s0, a0
	call	bump
	mv	s1, a0
.Lpcrel_hi8:
	auipc	a0, %tls_gd_pcrel_hi(later)
	addi	a0, a0, %pcrel_lo(.Lpcrel_hi8)
	call	__tls_get_addr
	lw	a3, 0(a0)
.Lpcrel_hi9:
	auipc	a0, %pcrel_hi(.L.str.1)
	addi	a0, a0, %pcrel_lo(.Lpcrel_hi9)
	mv	a1, s0
	mv	a2, s1
	call	printf
.Lpcrel_hi10:
	auipc	a0, %tls_gd_pcrel_hi(wide)
	addi	a0, a0, %pcrel_lo(.Lpcrel_hi10)
	call	__tls_get_addr
	fld	fa5, 0(a0)
	fadd.d	fa5, fa5, fa5
	fsd	fa5, 0(sp)
	lw	a2, 0(sp)
	lw	a3, 4(sp)
.Lpcrel_hi11:
	auipc	a0, %pcrel_hi(.L.str.2)
	addi	a0, a0, %pcrel_lo(.Lpcrel_hi11)
	li	a4, 0
	call	printf
.Lpcrel_hi12:
	auipc	a0, %got_pcrel_hi(lr)
	lw	a0, %pcrel_lo(.Lpcrel_hi12)(a0)
.Lpcrel_hi13:
	auipc	a1, %got_pcrel_hi(fp)
	lw	a1, %pcrel_lo(.Lpcrel_hi13)(a1)
	lw	a0, 0(a0)
.Lpcrel_hi14:
	auipc	a2, %got_pcrel_hi(pairs)
	lw	a2, %pcrel_lo(.Lpcrel_hi14)(a2)
	lw	a3, 0(a1)
	lw	a4, 0(a2)
	add	a0, a0, a3
	lw	a3, 8(a2)
	sw	a0, 0(a1)
	lw	a0, 0(a4)
	lw	a2, 12(a2)
	lw	a1, 0(a3)
	add	a2, a2, a0
.Lpcrel_hi15:
	auipc	a0, %pcrel_hi(.L.str.3)
	addi	a0, a0, %pcrel_lo(.Lpcrel_hi15)
	call	printf
	li	a0, 0
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	lw	s4, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 32
	ret
.Lfunc_end2:
	.size	main, .Lfunc_end2-main
                                        # -- End function
	.type	table,@object                   # @table
	.section	.tdata,"awT",@progbits
	.globl	table
	.p2align	3, 0x0
table:
	.quad	1                               # 0x1
	.quad	2                               # 0x2
	.quad	3                               # 0x3
	.size	table, 24

	.type	wide,@object                    # @wide
	.globl	wide
	.p2align	6, 0x0
wide:
	.quad	0x3ff8000000000000              # double 1.5
	.size	wide, 8

	.type	fp,@object                      # @fp
	.data
	.globl	fp
	.p2align	2, 0x0
fp:
	.word	40                              # 0x28
	.size	fp, 4

	.type	lr,@object                      # @lr
	.globl	lr
	.p2align	2, 0x0
lr:
	.word	2                               # 0x2
	.size	lr, 4

	.type	shared,@object                  # @shared
	.p2align	2, 0x0
shared:
	.word	7                               # 0x7
	.size	shared, 4

	.type	pairs,@object                   # @pairs
	.globl	pairs
	.p2align	2, 0x0
pairs:
	.word	shared
	.word	1                               # 0x1
	.word	fp
	.word	2                               # 0x2
	.size	pairs, 16

	.type	counter,@object                 # @counter
	.section	.tdata,"awT",@progbits
	.p2align	2, 0x0
counter:
	.word	5                               # 0x5
	.size	counter, 4

	.type	bump.calls,@object              # @bump.calls
	.section	.tbss,"awT",@nobits
	.p2align	2, 0x0
bump.calls:
	.word	0                               # 0x0
	.size	bump.calls, 4

	.type	later,@object                   # @later
	.section	.tdata,"awT",@progbits
	.globl	later
	.p2align	2, 0x0
later:
	.word	30                              # 0x1e
	.size	later, 4

	.type	blank,@object                   # @blank
	.section	.tbss,"awT",@nobits
blank:
	.zero	40
	.size	blank, 40

	.type	total,@object                   # @total
	.globl	total
	.p2align	2, 0x0
total:
	.word	0                               # 0x0
	.size	total, 4

	.type	.L.str,@object                  # @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"%d %d %d %d\n"
	.size	.L.str, 13

	.type	.L.str.1,@object                # @.str.1
.L.str.1:
	.asciz	"%d %d %d\n"
	.size	.L.str.1, 10

	.type	.L.str.2,@object                # @.str.2
.L.str.2:
	.asciz	"%g %d\n"
	.size	.L.str.2, 7

	.type	.L.str.3,@object                # @.str.3
.L.str.3:
	.asciz	"%d %d\n"
	.size	.L.str.3, 7

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym fp
	.addrsig_sym shared
