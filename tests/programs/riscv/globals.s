# exit: 3
	.text
	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_c2p0"
	.file	"globals.cpp"
	.section	.text._ZN1AD2Ev,"axG",@progbits,_ZN1AD2Ev,comdat
	.weak	_ZN1AD2Ev                       # -- Begin function _ZN1AD2Ev
	.p2align	1
	.type	_ZN1AD2Ev,@function
_ZN1AD2Ev:                              # @_ZN1AD2Ev
# %bb.0:
	lw	a1, 0(a0)
	lui	a0, %hi(.L.str.7)
	addi	a0, a0, %lo(.L.str.7)
	tail	printf
.Lfunc_end0:
	.size	_ZN1AD2Ev, .Lfunc_end0-_ZN1AD2Ev
                                        # -- End function
	.text
	.globl	_Z1fv                           # -- Begin function _Z1fv
	.p2align	1
	.type	_Z1fv,@function
_Z1fv:                                  # @_Z1fv
# %bb.0:
	lui	a0, %hi(_ZGVZ1fvE1l)
	lb	a1, %lo(_ZGVZ1fvE1l)(a0)
	fence	r, rw
	beqz	a1, .LBB1_2
.LBB1_1:
	lui	a0, %hi(_ZZ1fvE1l)
	lw	a0, %lo(_ZZ1fvE1l)(a0)
	ret
.LBB1_2:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	addi	a0, a0, %lo(_ZGVZ1fvE1l)
	call	__cxa_guard_acquire
	beqz	a0, .LBB1_4
# %bb.3:
	lui	a0, %hi(_ZZ1fvE1l)
	li	a1, 9
	sw	a1, %lo(_ZZ1fvE1l)(a0)
	addi	s0, a0, %lo(_ZZ1fvE1l)
	lui	a0, %hi(.L.str.6)
	addi	a0, a0, %lo(.L.str.6)
	li	a1, 9
	call	printf
	lui	a0, %hi(_ZN1AD2Ev)
	addi	a0, a0, %lo(_ZN1AD2Ev)
	lui	a1, %hi(__dso_handle)
	addi	a2, a1, %lo(__dso_handle)
	mv	a1, s0
	call	__cxa_atexit
	lui	a0, %hi(_ZGVZ1fvE1l)
	addi	a0, a0, %lo(_ZGVZ1fvE1l)
	call	__cxa_guard_release
.LBB1_4:
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	j	.LBB1_1
.Lfunc_end1:
	.size	_Z1fv, .Lfunc_end1-_Z1fv
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL5firstv
	.type	_ZL5firstv,@function
_ZL5firstv:                             # @_ZL5firstv
# %bb.0:
	lui	a0, %hi(.Lstr)
	addi	a0, a0, %lo(.Lstr)
	tail	puts
.Lfunc_end2:
	.size	_ZL5firstv, .Lfunc_end2-_ZL5firstv
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL5plainv
	.type	_ZL5plainv,@function
_ZL5plainv:                             # @_ZL5plainv
# %bb.0:
	lui	a0, %hi(.Lstr.8)
	addi	a0, a0, %lo(.Lstr.8)
	tail	puts
.Lfunc_end3:
	.size	_ZL5plainv, .Lfunc_end3-_ZL5plainv
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL3byev
	.type	_ZL3byev,@function
_ZL3byev:                               # @_ZL3byev
# %bb.0:
	lui	a0, %hi(.Lstr.9)
	addi	a0, a0, %lo(.Lstr.9)
	tail	puts
.Lfunc_end4:
	.size	_ZL3byev, .Lfunc_end4-_ZL3byev
                                        # -- End function
	.p2align	1                               # -- Begin function _ZL4lastv
	.type	_ZL4lastv,@function
_ZL4lastv:                              # @_ZL4lastv
# %bb.0:
	lui	a0, %hi(.Lstr.10)
	addi	a0, a0, %lo(.Lstr.10)
	tail	puts
.Lfunc_end5:
	.size	_ZL4lastv, .Lfunc_end5-_ZL4lastv
                                        # -- End function
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
# %bb.0:
	addi	sp, sp, -16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	sw	s1, 4(sp)                       # 4-byte Folded Spill
	sw	s2, 0(sp)                       # 4-byte Folded Spill
	lui	a0, %hi(a)
	lw	a1, %lo(a)(a0)
	lui	a0, %hi(_ZL1b)
	lw	a2, %lo(_ZL1b)(a0)
	lui	a0, %hi(_ZGVZ1fvE1l)
	lb	a3, %lo(_ZGVZ1fvE1l)(a0)
	fence	r, rw
	beqz	a3, .LBB6_2
.LBB6_1:
	lui	a0, %hi(_ZZ1fvE1l)
	lw	a3, %lo(_ZZ1fvE1l)(a0)
	lui	a0, %hi(.L.str.5)
	addi	a0, a0, %lo(.L.str.5)
	call	printf
	li	a0, 3
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	lw	s1, 4(sp)                       # 4-byte Folded Reload
	lw	s2, 0(sp)                       # 4-byte Folded Reload
	addi	sp, sp, 16
	ret
.LBB6_2:
	addi	a0, a0, %lo(_ZGVZ1fvE1l)
	mv	s1, a1
	mv	s0, a2
	call	__cxa_guard_acquire
	mv	a2, s0
	mv	a1, s1
	beqz	a0, .LBB6_1
# %bb.3:
	lui	a0, %hi(_ZZ1fvE1l)
	li	a1, 9
	sw	a1, %lo(_ZZ1fvE1l)(a0)
	addi	s2, a0, %lo(_ZZ1fvE1l)
	lui	a0, %hi(.L.str.6)
	addi	a0, a0, %lo(.L.str.6)
	li	a1, 9
	call	printf
	lui	a0, %hi(_ZN1AD2Ev)
	addi	a0, a0, %lo(_ZN1AD2Ev)
	lui	a1, %hi(__dso_handle)
	addi	a2, a1, %lo(__dso_handle)
	mv	a1, s2
	call	__cxa_atexit
	lui	a0, %hi(_ZGVZ1fvE1l)
	addi	a0, a0, %lo(_ZGVZ1fvE1l)
	call	__cxa_guard_release
	mv	a2, s0
	mv	a1, s1
	j	.LBB6_1
.Lfunc_end6:
	.size	main, .Lfunc_end6-main
                                        # -- End function
	.p2align	1                               # -- Begin function _GLOBAL__sub_I_globals.cpp
	.type	_GLOBAL__sub_I_globals.cpp,@function
_GLOBAL__sub_I_globals.cpp:             # @_GLOBAL__sub_I_globals.cpp
# %bb.0:
	addi	sp, sp, -32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	sw	s1, 20(sp)                      # 4-byte Folded Spill
	sw	s2, 16(sp)                      # 4-byte Folded Spill
	sw	s3, 12(sp)                      # 4-byte Folded Spill
	lui	a0, %hi(a)
	li	a1, 7
	sw	a1, %lo(a)(a0)
	addi	s2, a0, %lo(a)
	lui	a0, %hi(.L.str.6)
	addi	s3, a0, %lo(.L.str.6)
	li	a1, 7
	mv	a0, s3
	call	printf
	lui	a0, %hi(_ZN1AD2Ev)
	addi	s0, a0, %lo(_ZN1AD2Ev)
	lui	a0, %hi(__dso_handle)
	addi	s1, a0, %lo(__dso_handle)
	mv	a0, s0
	mv	a1, s2
	mv	a2, s1
	call	__cxa_atexit
	lui	a0, %hi(_ZL1b)
	li	a1, 8
	sw	a1, %lo(_ZL1b)(a0)
	addi	s2, a0, %lo(_ZL1b)
	li	a1, 8
	mv	a0, s3
	call	printf
	mv	a0, s0
	mv	a1, s2
	mv	a2, s1
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	lw	s1, 20(sp)                      # 4-byte Folded Reload
	lw	s2, 16(sp)                      # 4-byte Folded Reload
	lw	s3, 12(sp)                      # 4-byte Folded Reload
	addi	sp, sp, 32
	tail	__cxa_atexit
.Lfunc_end7:
	.size	_GLOBAL__sub_I_globals.cpp, .Lfunc_end7-_GLOBAL__sub_I_globals.cpp
                                        # -- End function
	.type	a,@object                       # @a
	.section	.sbss,"aw",@nobits
	.globl	a
	.p2align	2, 0x0
a:
	.zero	4
	.size	a, 4

	.hidden	__dso_handle
	.type	_ZL1b,@object                   # @_ZL1b
	.p2align	2, 0x0
_ZL1b:
	.zero	4
	.size	_ZL1b, 4

	.type	_ZZ1fvE1l,@object               # @_ZZ1fvE1l
	.p2align	2, 0x0
_ZZ1fvE1l:
	.zero	4
	.size	_ZZ1fvE1l, 4

	.type	_ZGVZ1fvE1l,@object             # @_ZGVZ1fvE1l
	.p2align	3, 0x0
_ZGVZ1fvE1l:
	.quad	0                               # 0x0
	.size	_ZGVZ1fvE1l, 8

	.type	.L.str.5,@object                # @.str.5
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str.5:
	.asciz	"main %d %d %d\n"
	.size	.L.str.5, 15

	.type	.L.str.6,@object                # @.str.6
.L.str.6:
	.asciz	"A%d\n"
	.size	.L.str.6, 5

	.type	.L.str.7,@object                # @.str.7
.L.str.7:
	.asciz	"~A%d\n"
	.size	.L.str.7, 6

	.section	.init_array.101,"aw",@init_array
	.p2align	2, 0x0
	.word	_ZL5firstv
	.section	.init_array,"aw",@init_array
	.p2align	2, 0x0
	.word	_ZL5plainv
	.word	_GLOBAL__sub_I_globals.cpp
	.section	.fini_array.101,"aw",@fini_array
	.p2align	2, 0x0
	.word	_ZL4lastv
	.section	.fini_array,"aw",@fini_array
	.p2align	2, 0x0
	.word	_ZL3byev
	.type	.Lstr,@object                   # @str
	.section	.rodata.str1.1,"aMS",@progbits,1
.Lstr:
	.asciz	"first"
	.size	.Lstr, 6

	.type	.Lstr.8,@object                 # @str.8
.Lstr.8:
	.asciz	"plain"
	.size	.Lstr.8, 6

	.type	.Lstr.9,@object                 # @str.9
.Lstr.9:
	.asciz	"bye"
	.size	.Lstr.9, 4

	.type	.Lstr.10,@object                # @str.10
.Lstr.10:
	.asciz	"last"
	.size	.Lstr.10, 5

	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym _ZL5firstv
	.addrsig_sym _ZL5plainv
	.addrsig_sym _ZL3byev
	.addrsig_sym _ZL4lastv
	.addrsig_sym _GLOBAL__sub_I_globals.cpp
	.addrsig_sym a
	.addrsig_sym __dso_handle
	.addrsig_sym _ZL1b
	.addrsig_sym _ZZ1fvE1l
	.addrsig_sym _ZGVZ1fvE1l
