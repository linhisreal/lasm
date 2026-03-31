.bss
buf: .zero 16

.text
main:
    addi sp, sp, -16
    sw ra, 12(sp)
    li a0, 20
    call fib
    call print_u32
    lw ra, 12(sp)
    addi sp, sp, 16
    li a0, 0
    ret

fib:
    li t0, 0
    li t1, 1
fib_loop:
    beqz a0, fib_done
    add t2, t0, t1
    mv t0, t1
    mv t1, t2
    addi a0, a0, -1
    j fib_loop
fib_done:
    mv a0, t0
    ret

# Digits are written backwards from the end of buf, newline last.
print_u32:
    la t0, buf
    addi t0, t0, 15
    li t1, 10
    sb t1, 0(t0)
    li t2, 1
digit:
    addi t0, t0, -1
    remu t3, a0, t1
    addi t3, t3, 48
    sb t3, 0(t0)
    addi t2, t2, 1
    divu a0, a0, t1
    bnez a0, digit
    li a0, 1
    mv a1, t0
    mv a2, t2
    li a7, 64
    ecall
    ret
