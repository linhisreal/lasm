.data
msg: .ascii "ok\n"

.text
main:
    la t0, target
    jalr x0, 1(t0)

target:
    li a0, 1
    la a1, msg
    li a2, 3
    li a7, 64
    ecall
    li a0, 0
    ret
