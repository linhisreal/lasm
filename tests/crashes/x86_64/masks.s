.globl main
main:
    mov $0x5555, %eax
    kmovw %eax, %k1
    vpbroadcastd %eax, %zmm17
    vcvtdq2ps %zmm17, %zmm3{%k1}{z}
    vaddps %zmm3, %zmm3, %zmm4
    mov $0, %rbx
    vmovaps %zmm3, (%rbx)
    ret
