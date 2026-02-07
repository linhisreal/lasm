# exit: 0
    .data
d_one: .double 1.0
d_three: .double 3.0
d_a: .double 1.5
d_b: .double -2.25
d_half: .double 2.5
d_big: .double 3e9
d_nbig: .double -3e9
d_huge: .double 1e300
d_nzero: .double -0.0
d_two: .double 2.0
d_nan: .word 0x123, 0x7ff80000
d_snan: .word 0, 0x7ff00001
d_tiny: .word 1, 0
d_ninf: .word 0, 0xfff00000
d_tenth: .double 0.1
s_three: .float 3.0
s_tenth: .float 0.1
s_nan: .word 0xffc00123
s_snan: .word 0x7f800001
s_word: .word 0
    .bss
buf: .zero 16

    .text
main:
    addi sp, sp, -16
    sw ra, 12(sp)
    la s0, d_one
    fld fa0, 16(s0)
    fld fa1, 24(s0)
    fadd.d fa2, fa0, fa1
    call print_d
    fsub.d fa2, fa0, fa1
    call print_d
    fmul.d fa2, fa0, fa1
    call print_d
    fdiv.d fa2, fa0, fa1
    call print_d
    fld ft0, 0(s0)
    fld ft1, 8(s0)
    fdiv.d fa2, ft0, ft1, rup
    call print_d
    fdiv.d fa2, ft0, ft1, rdn
    call print_d
    fdiv.d fa2, ft0, ft1, rtz
    call print_d
    fld ft2, 72(s0)
    fsqrt.d fa2, ft2
    call print_d
    fmadd.d fa2, fa0, fa1, ft0
    call print_d
    fmsub.d fa2, fa0, fa1, ft0
    call print_d
    fnmsub.d fa2, fa0, fa1, ft0
    call print_d
    fnmadd.d fa2, fa0, fa1, ft0
    call print_d
    fsgnj.d fa2, fa0, fa1
    call print_d
    fsgnjn.d fa2, fa1, fa1
    call print_d
    fsgnjx.d fa2, fa1, fa1
    call print_d
    fneg.d fa2, fa0
    call print_d
    fabs.d fa2, fa1
    call print_d
    fmv.d fa2, fa1
    call print_d

    fld ft3, 80(s0)
    fld ft4, 88(s0)
    fld ft5, 64(s0)
    fmin.d fa2, ft3, fa0
    call print_d
    fmax.d fa2, fa0, ft3
    call print_d
    fmin.d fa2, ft3, ft4
    call print_d
    fmin.d fa2, ft5, ft2
    call print_d
    fmax.d fa2, ft5, ft2
    call print_d
    fcvt.d.w ft6, zero
    fmin.d fa2, ft6, ft5
    call print_d
    fmax.d fa2, ft5, ft6
    call print_d
    fmin.d fa2, fa0, fa1
    call print_d
    fadd.d fa2, ft3, fa0
    call print_d
    fadd.d fa2, ft4, fa0
    call print_d
    fsqrt.d fa2, fa1
    call print_d

    feq.d a0, fa0, fa0
    call print_hex
    feq.d a0, ft3, ft3
    call print_hex
    flt.d a0, fa1, fa0
    call print_hex
    fle.d a0, fa0, fa1
    call print_hex
    fle.d a0, ft5, ft6
    call print_hex
    fgt.d a0, fa0, fa1
    call print_hex
    fge.d a0, fa1, fa1
    call print_hex
    flt.d a0, ft3, fa0
    call print_hex

    fld ft7, 104(s0)
    fld ft8, 96(s0)
    fclass.d a0, fa0
    call print_hex
    fclass.d a0, fa1
    call print_hex
    fclass.d a0, ft5
    call print_hex
    fclass.d a0, ft6
    call print_hex
    fclass.d a0, ft8
    call print_hex
    fclass.d a0, ft7
    call print_hex
    fclass.d a0, ft3
    call print_hex
    fclass.d a0, ft4
    call print_hex
    fneg.d ft9, ft8
    fclass.d a0, ft9
    call print_hex
    fneg.d ft9, ft7
    fclass.d a0, ft9
    call print_hex

    fcvt.w.d a0, fa0, rtz
    call print_hex
    fcvt.w.d a0, fa1, rtz
    call print_hex
    fld ft10, 40(s0)
    fld ft11, 48(s0)
    fcvt.w.d a0, ft10, rtz
    call print_hex
    fcvt.w.d a0, ft11, rtz
    call print_hex
    fcvt.w.d a0, ft3, rtz
    call print_hex
    fcvt.w.d a0, ft7, rtz
    call print_hex
    fcvt.wu.d a0, ft10, rtz
    call print_hex
    fcvt.wu.d a0, fa1, rtz
    call print_hex
    fcvt.wu.d a0, ft3, rtz
    call print_hex
    fcvt.wu.d a0, ft11, rtz
    call print_hex
    fld fs0, 32(s0)
    fcvt.w.d a0, fs0
    call print_hex
    fcvt.w.d a0, fs0, rmm
    call print_hex
    fcvt.w.d a0, fa1, rup
    call print_hex
    fcvt.w.d a0, fa1, rdn
    call print_hex
    fcvt.wu.d a0, fs0, rne
    call print_hex
    fld fs1, 56(s0)
    fcvt.w.d a0, fs1, rtz
    call print_hex

    li s4, -7
    fcvt.d.w fa2, s4
    call print_d
    fcvt.d.wu fa2, s4
    call print_d
    fcvt.s.w fa2, s4
    call print_s
    fcvt.s.wu fa2, s4
    call print_s
    li s4, 16777217
    fcvt.s.w fa2, s4
    call print_s
    fcvt.s.w fa2, s4, rup
    call print_s
    fld fs2, 112(s0)
    fcvt.s.d fa2, fs2
    call print_s
    fcvt.s.d fa2, fs2, rup
    call print_s
    fcvt.s.d fa2, ft3
    call print_s
    fcvt.s.d fa2, fs1
    call print_s

    la s1, s_three
    flw fs3, 0(s1)
    flw fs4, 4(s1)
    flw fs5, 8(s1)
    flw fs6, 12(s1)
    fcvt.d.s fa2, fs3
    call print_d
    fcvt.d.s fa2, fs5
    call print_d
    fcvt.d.s fa2, fs6
    call print_d
    fmul.s fa2, fs3, fs4
    call print_s
    fadd.s fa2, fs3, fs4
    call print_s
    fdiv.s fa2, fs4, fs3
    call print_s
    fsub.s fa2, fs4, fs3
    call print_s
    fsqrt.s fa2, fs3
    call print_s
    fmadd.s fa2, fs3, fs4, fs4
    call print_s
    fadd.s fa2, fs5, fs3
    call print_s
    fmin.s fa2, fs5, fs3
    call print_s
    fmax.s fa2, fs6, fs5
    call print_s
    fsgnjn.s fa2, fs3, fs4
    call print_s
    fclass.s a0, fs5
    call print_hex
    fclass.s a0, fs6
    call print_hex
    fclass.s a0, fs4
    call print_hex
    feq.s a0, fs3, fs3
    call print_hex
    flt.s a0, fs4, fs3
    call print_hex
    fcvt.w.s a0, fs3, rtz
    call print_hex
    fcvt.wu.s a0, fs5, rtz
    call print_hex
    fsw fs4, 16(s1)
    lw a0, 16(s1)
    call print_hex
    li a1, 0x40490fdb
    fmv.w.x fa2, a1
    call print_s
    fmv.x.w a0, fa2
    call print_hex
    fsd fa2, 0(sp)
    lw a0, 4(sp)
    call print_hex
    fcvt.d.s fa2, fs3
    fmv.s fa2, fs4
    call print_d

    fround.d fa2, fa1, rdn
    call print_d
    fround.d fa2, fa1, rup
    call print_d
    fround.d fa2, fa1, rtz
    call print_d
    fround.d fa2, fs0
    call print_d
    fround.d fa2, fs0, rmm
    call print_d
    froundnx.d fa2, fa0
    call print_d
    fround.d fa2, ft8
    call print_d
    fround.d fa2, ft3
    call print_d
    fround.s fa2, fs4, rup
    call print_s
    froundnx.s fa2, fs3
    call print_s

    lw ra, 12(sp)
    addi sp, sp, 16
    li a0, 0
    ret
print_d:
    addi sp, sp, -16
    sw ra, 12(sp)
    fsd fa2, 0(sp)
    lw a0, 4(sp)
    call print_hex
    lw a0, 0(sp)
    call print_hex
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

print_s:
    fmv.x.w a0, fa2
    j print_hex

print_hex:
    la t0, buf
    li t1, 8
    addi t2, t0, 8
    li t3, 10
    sb t3, 0(t2)
hex_loop:
    addi t2, t2, -1
    andi t3, a0, 15
    li t4, 10
    blt t3, t4, hex_digit
    addi t3, t3, 39
hex_digit:
    addi t3, t3, 48
    sb t3, 0(t2)
    srli a0, a0, 4
    addi t1, t1, -1
    bnez t1, hex_loop
    li a0, 1
    mv a1, t0
    li a2, 9
    li a7, 64
    ecall
    ret
