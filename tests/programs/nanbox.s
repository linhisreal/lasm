# exit: 0
    .data
d_pi: .word 0x40490fdb, 0x12345678
s_pi: .float 3.14159274
s_neg: .float -1.0
    .bss
buf: .zero 16

    .text
main:
    addi sp, sp, -16
    sw ra, 12(sp)
    la s0, d_pi
    fld fs5, 0(s0)
    flw fs6, 12(s0)
    fadd.s fa2, fs5, fs5
    call print_s
    fmv.x.w a0, fs5
    call print_hex
    fsw fs5, 0(sp)
    lw a0, 0(sp)
    call print_hex
    fclass.s a0, fs5
    call print_hex
    feq.s a0, fs5, fs5
    call print_hex
    csrw fflags, zero
    fcvt.w.s a0, fs5
    call print_hex
    frflags a0
    call print_hex
    fsgnj.s fa2, fs6, fs5
    call print_s
    fsgnjn.s fa2, fs5, fs6
    call print_s
    fmin.s fa2, fs5, fs6
    call print_s
    fcvt.d.s fa2, fs5
    call print_d
    flw fs5, 8(s0)
    fadd.s fa2, fs5, fs5
    call print_s
    fclass.s a0, fs5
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
