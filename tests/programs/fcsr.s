# exit: 0
    .data
d_one: .double 1.0
d_three: .double 3.0
d_zero: .double 0.0
d_huge: .double 1e300
d_tiny: .double 1e-300
d_big: .double 3e9
d_nan: .word 0, 0x7ff80000
d_snan: .word 0, 0x7ff00001
d_half: .double 2.5
d_sub: .word 1, 0
    .bss
buf: .zero 16

    .text
main:
    addi sp, sp, -16
    sw ra, 12(sp)
    la s0, d_one
    fld fs0, 0(s0)
    fld fs1, 8(s0)
    fld fs2, 16(s0)
    fld fs3, 24(s0)
    fld fs4, 32(s0)
    fld fs5, 40(s0)
    fld fs6, 48(s0)
    fld fs7, 56(s0)
    fld fs8, 64(s0)
    fld fs9, 72(s0)

    frflags a0
    call print_hex
    fdiv.d fa2, fs0, fs1
    frflags a0
    call print_hex
    call print_d
    fsflags zero
    fdiv.d fa2, fs0, fs2
    frflags a0
    call print_hex
    fsflags zero
    fmul.d fa2, fs3, fs3
    frflags a0
    call print_hex
    fsflags zero
    fmul.d fa2, fs4, fs4
    frflags a0
    call print_hex
    fsflags zero
    fneg.d ft0, fs0
    fsqrt.d fa2, ft0
    frflags a0
    call print_hex
    fsflags zero
    fcvt.w.d a0, fs5, rtz
    frflags a0
    call print_hex
    fsflags zero
    fcvt.wu.d a0, fs5, rtz
    frflags a0
    call print_hex
    fsflags zero
    feq.d a0, fs6, fs6
    frflags a0
    call print_hex
    flt.d a0, fs6, fs6
    frflags a0
    call print_hex
    fsflags zero
    feq.d a0, fs7, fs0
    frflags a0
    call print_hex
    fsflags zero
    fmin.d fa2, fs6, fs0
    frflags a0
    call print_hex
    fmin.d fa2, fs7, fs0
    frflags a0
    call print_hex
    call print_d
    fsflags zero
    fmul.d fa2, fs9, fs0
    frflags a0
    call print_hex
    fmul.d fa2, fs9, fs1
    frflags a0
    call print_hex
    fsflags zero
    fadd.d fa2, fs0, fs1
    fcvt.w.d a0, fs8
    frflags a0
    call print_hex

    li s1, 1
    fsrm s1
    fdiv.d fa2, fs0, fs1
    call print_d
    frrm a0
    call print_hex
    fsrmi 3
    fdiv.d fa2, fs0, fs1
    call print_d
    fcvt.w.d a0, fs8
    call print_hex
    fsrmi 2
    fdiv.d fa2, fs0, fs1
    call print_d
    fneg.d ft1, fs8
    fcvt.w.d a0, ft1
    call print_hex
    fsrmi a0, 4
    call print_hex
    fcvt.w.d a0, fs8
    call print_hex
    fcvt.w.d a0, ft1
    call print_hex
    fdiv.d fa2, fs0, fs1
    call print_d
    fcvt.w.d a0, fs8, rne
    call print_hex
    frcsr a0
    call print_hex
    li s1, 0xff
    fscsr a0, s1
    call print_hex
    frcsr a0
    call print_hex
    frrm a0
    call print_hex
    frflags a0
    call print_hex
    csrrci a0, fflags, 0x11
    call print_hex
    csrr a0, fcsr
    call print_hex
    csrrsi a0, 1, 0x4
    csrr a0, 3
    call print_hex
    csrw fcsr, zero
    csrr a0, fcsr
    call print_hex
    fsflagsi 9
    frflags a0
    call print_hex
    fsflags a0, zero
    call print_hex

    fsflags zero
    li s2, 16777217
    fcvt.s.w fa2, s2
    frflags a0
    call print_hex
    fsflags zero
    flw ft2, 0(s0)
    fcvt.s.d ft3, fs3
    frflags a0
    call print_hex
    fmadd.d fa2, fs0, fs1, fs0
    frflags a0
    call print_hex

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
