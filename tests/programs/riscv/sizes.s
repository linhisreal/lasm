# exit: 0
# Writes how long pieces of code are, as data, constants and differences of addresses.
        .attribute 5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0"
        .option norelax
        .text
        .globl  _start
short:  addi    a0, a0, 1
        beqz    a0, 1f
        li      a1, 0x12345678
        lw      a2, 8(sp)
        .option push
        .option norvc
        lw      a2, 8(sp)
        .option pop
        lw      t0, 0(t1)
1:      ret
short_end:
        .p2align 4
wide:   j       far
        beqz    a0, far
        bne     a0, a1, far
        call    short
        .rept   600
        fmadd.d fa0, fa1, fa2, fa3
        .endr
        beq     a3, zero, wide
far:    ret
wide_end:
        .set    SHORT, short_end - short

_start: la      s0, table
1:      lw      a0, 0(s0)
        beqz    a0, 2f
        call    print
back:   addi    s0, s0, 4
        j       1b
2:      la      a0, wide_end
        la      a1, wide
        sub     a0, a0, a1
        call    print
        jal     3f
3:      la      a1, back
        sub     a0, ra, a1
        call    print
        li      a0, 0
        li      a7, 93
        ecall

print:  addi    a1, sp, -1
        li      a2, 10
        sb      a2, 0(a1)
1:      remu    a3, a0, a2
        divu    a0, a0, a2
        addi    a3, a3, '0'
        addi    a1, a1, -1
        sb      a3, 0(a1)
        bnez    a0, 1b
        sub     a2, sp, a1
        li      a0, 1
        li      a7, 64
        ecall
        ret
end:

        .section .rodata
table:  .word   SHORT, 1b - short, wide_end - wide, far - wide, _start - wide, end - _start, 0
