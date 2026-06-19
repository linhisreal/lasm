.data
digits: .space 24
.text
main:
    addi sp, sp, -16
    sw ra, 12(sp)
    li a0, 10
    call fib
    call print_u32
    lw ra, 12(sp)
    addi sp, sp, 16
    ret
fib:
    li t0, 2
    blt a0, t0, .Lsmall
    addi sp, sp, -16
    sw ra, 12(sp)
    sw a0, 8(sp)
    addi a0, a0, -1
    call fib
    lw t1, 8(sp)
    sw a0, 4(sp)
    addi a0, t1, -2
    call fib
    lw t1, 4(sp)
    add a0, a0, t1
    lw ra, 12(sp)
    addi sp, sp, 16
.Lsmall:
    ret
print_u32:
    la a1, digits
    li t0, 0x200000
    add a1, a1, t0
    sb a0, 23(a1)
    ret
