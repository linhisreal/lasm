# exit: 7
main:
    li a0, 1
    la t0, target
    addi t0, t0, 4
    jr t0
target:
    bnez a0, done
    li a0, 5
    addi a0, a0, 2
done:
    ret
