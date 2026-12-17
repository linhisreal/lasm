# exit: 3
main:
    addi sp, sp, -16
    sw ra, 12(sp)
    li a0, 1
    call add_two
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

add_two:
    addi sp, sp, -16
    sw ra, 12(sp)
    call add_one
    call add_one
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

add_one:
    addi a0, a0, 1
    ret
