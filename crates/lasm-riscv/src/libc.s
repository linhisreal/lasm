# Written by tools/prelude/build.py from the C files beside it.

strcmp:
    lbu a2, 0(a0)
    beqz a2, .l0_0
    addi a0, a0, 1
.l0_1:
    lbu a3, 0(a1)
    andi a4, a2, 255
    bne a4, a3, .l0_2
    lbu a2, 0(a0)
    addi a1, a1, 1
    addi a0, a0, 1
    bnez a2, .l0_1
.l0_2:
    andi a0, a2, 255
    j .l0_3
.l0_0:
    li a0, 0
.l0_3:
    lbu a1, 0(a1)
    sub a0, a0, a1
    ret

strncmp:
    beqz a2, .l1_0
.l1_1:
    lbu a3, 0(a0)
    lbu a4, 0(a1)
    beqz a3, .l1_2
    bne a3, a4, .l1_2
    addi a0, a0, 1
    addi a2, a2, -1
    addi a1, a1, 1
    bnez a2, .l1_1
.l1_0:
    li a0, 0
    ret
.l1_2:
    sub a0, a3, a4
    ret

strcoll:
    lbu a2, 0(a0)
    beqz a2, .l2_0
    addi a0, a0, 1
.l2_1:
    lbu a3, 0(a1)
    andi a4, a2, 255
    bne a4, a3, .l2_2
    lbu a2, 0(a0)
    addi a1, a1, 1
    addi a0, a0, 1
    bnez a2, .l2_1
.l2_2:
    andi a0, a2, 255
    j .l2_3
.l2_0:
    li a0, 0
.l2_3:
    lbu a1, 0(a1)
    sub a0, a0, a1
    ret

strncasecmp:
    beqz a2, .l3_0
.l3_1:
    lbu a3, 0(a0)
    addi a4, a3, -65
    lbu a5, 0(a1)
    sltiu a4, a4, 26
    slli a4, a4, 5
    add a3, a3, a4
    addi a4, a5, -65
    sltiu a4, a4, 26
    slli a4, a4, 5
    add a4, a5, a4
    beqz a3, .l3_2
    bne a3, a4, .l3_2
    addi a2, a2, -1
    addi a0, a0, 1
    addi a1, a1, 1
    bnez a2, .l3_1
.l3_0:
    li a0, 0
    ret
.l3_2:
    sub a0, a3, a4
    ret

strcasecmp:
    li a2, -1
.l4_0:
    lbu a3, 0(a0)
    addi a4, a3, -65
    lbu a5, 0(a1)
    sltiu a4, a4, 26
    slli a4, a4, 5
    add a3, a3, a4
    addi a4, a5, -65
    sltiu a4, a4, 26
    slli a4, a4, 5
    add a4, a5, a4
    beqz a3, .l4_1
    bne a3, a4, .l4_1
    addi a2, a2, -1
    addi a0, a0, 1
    addi a1, a1, 1
    bnez a2, .l4_0
    li a0, 0
    ret
.l4_1:
    sub a0, a3, a4
    ret

stpcpy:
    lbu a2, 0(a1)
    sb a2, 0(a0)
    beqz a2, .l5_0
    addi a2, a1, 1
.l5_1:
    lbu a3, 0(a2)
    addi a1, a0, 1
    sb a3, 1(a0)
    addi a2, a2, 1
    mv a0, a1
    bnez a3, .l5_1
    j .l5_2
.l5_0:
    mv a1, a0
.l5_2:
    mv a0, a1
    ret

strcpy:
    lbu a2, 0(a1)
    sb a2, 0(a0)
    beqz a2, .l6_0
    addi a1, a1, 1
    addi a2, a0, 1
.l6_1:
    lbu a3, 0(a1)
    sb a3, 0(a2)
    addi a1, a1, 1
    addi a2, a2, 1
    bnez a3, .l6_1
.l6_0:
    ret

stpncpy:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    sw s1, 4(sp)
    sw s2, 0(sp)
    mv s0, a2
    mv s1, a0
    li s2, 0
    beqz a2, .l7_0
.l7_1:
    add a0, a1, s2
    lbu a0, 0(a0)
    beqz a0, .l7_0
    addi s2, s2, 1
    bne s0, s2, .l7_1
    mv s2, s0
.l7_0:
    mv a0, s1
    mv a2, s2
    call memcpy
    add s1, s1, s2
    sub a2, s0, s2
    mv a0, s1
    li a1, 0
    call memset
    mv a0, s1
    lw ra, 12(sp)
    lw s0, 8(sp)
    lw s1, 4(sp)
    lw s2, 0(sp)
    addi sp, sp, 16
    ret

strnlen:
    beqz a1, .l8_0
    mv a2, a0
    li a0, 0
.l8_1:
    add a3, a2, a0
    lbu a3, 0(a3)
    beqz a3, .l8_2
    addi a0, a0, 1
    bne a1, a0, .l8_1
    mv a0, a1
.l8_2:
    ret
.l8_0:
    li a0, 0
    ret

strncpy:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    mv s0, a0
    call stpncpy
    mv a0, s0
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    ret

strcat:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    sw s1, 4(sp)
    mv s1, a1
    mv s0, a0
    call strlen
    lbu a1, 0(s1)
    add a0, s0, a0
    sb a1, 0(a0)
    beqz a1, .l10_0
    addi s1, s1, 1
    addi a0, a0, 1
.l10_1:
    lbu a1, 0(s1)
    sb a1, 0(a0)
    addi s1, s1, 1
    addi a0, a0, 1
    bnez a1, .l10_1
.l10_0:
    mv a0, s0
    lw ra, 12(sp)
    lw s0, 8(sp)
    lw s1, 4(sp)
    addi sp, sp, 16
    ret

strncat:
    addi sp, sp, -32
    sw ra, 28(sp)
    sw s0, 24(sp)
    sw s1, 20(sp)
    sw s2, 16(sp)
    sw s3, 12(sp)
    mv s3, a2
    mv s1, a1
    mv s0, a0
    call strlen
    li s2, 0
    beqz s3, .l11_0
.l11_1:
    add a1, s1, s2
    lbu a1, 0(a1)
    beqz a1, .l11_0
    addi s2, s2, 1
    bne s3, s2, .l11_1
    mv s2, s3
.l11_0:
    add s3, s0, a0
    mv a0, s3
    mv a1, s1
    mv a2, s2
    call memcpy
    add s2, s3, s2
    sb zero, 0(s2)
    mv a0, s0
    lw ra, 28(sp)
    lw s0, 24(sp)
    lw s1, 20(sp)
    lw s2, 16(sp)
    lw s3, 12(sp)
    addi sp, sp, 32
    ret

memchr:
    beqz a2, .l12_0
    andi a1, a1, 255
.l12_1:
    lbu a3, 0(a0)
    beq a3, a1, .l12_2
    addi a2, a2, -1
    addi a0, a0, 1
    bnez a2, .l12_1
.l12_0:
    li a0, 0
.l12_2:
    ret

memrchr:
    neg a3, a2
    add a2, a0, a2
    andi a1, a1, 255
.l13_0:
    beqz a3, .l13_1
    lbu a4, -1(a2)
    addi a0, a2, -1
    addi a3, a3, 1
    mv a2, a0
    bne a4, a1, .l13_0
    ret
.l13_1:
    li a0, 0
    ret

rawmemchr:
    addi a0, a0, -1
    andi a1, a1, 255
.l14_0:
    lbu a2, 1(a0)
    addi a0, a0, 1
    bne a2, a1, .l14_0
    ret

mempcpy:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    mv s0, a2
    call memcpy
    add a0, a0, s0
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    ret

bcmp:
    beqz a2, .l16_0
.l16_1:
    lbu a3, 0(a0)
    lbu a4, 0(a1)
    bne a3, a4, .l16_2
    addi a1, a1, 1
    addi a2, a2, -1
    addi a0, a0, 1
    bnez a2, .l16_1
.l16_0:
    li a0, 0
    ret
.l16_2:
    li a0, 1
    ret

bzero:
    mv a2, a1
    li a1, 0
    tail memset

bcopy:
    mv a3, a0
    mv a0, a1
    mv a1, a3
    tail memmove

strchrnul:
    addi a0, a0, -1
    andi a1, a1, 255
.l19_0:
    lbu a2, 1(a0)
    addi a0, a0, 1
    beqz a2, .l19_1
    bne a2, a1, .l19_0
.l19_1:
    ret

strchr:
    addi a0, a0, -1
    andi a1, a1, 255
.l20_0:
    lbu a2, 1(a0)
    addi a0, a0, 1
    beqz a2, .l20_1
    bne a2, a1, .l20_0
.l20_1:
    xor a1, a2, a1
    snez a1, a1
    addi a1, a1, -1
    and a0, a1, a0
    ret

strrchr:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    sw s1, 4(sp)
    mv s0, a1
    mv s1, a0
    call strlen
    addi a1, a0, 1
    add s1, s1, a1
    andi a2, s0, 255
.l21_0:
    beqz a1, .l21_1
    lbu a3, -1(s1)
    addi a0, s1, -1
    addi a1, a1, -1
    mv s1, a0
    bne a3, a2, .l21_0
    j .l21_2
.l21_1:
    li a0, 0
.l21_2:
    lw ra, 12(sp)
    lw s0, 8(sp)
    lw s1, 4(sp)
    addi sp, sp, 16
    ret

memmem:
    beqz a3, .l22_0
    bgeu a1, a3, .l22_1
    li a4, 0
    j .l22_2
.l22_1:
    mv a4, a0
    mv a5, a2
    mv a6, a3
.l22_3:
    lbu a7, 0(a4)
    lbu t0, 0(a5)
    bne a7, t0, .l22_4
    addi a6, a6, -1
    addi a5, a5, 1
    addi a4, a4, 1
    bnez a6, .l22_3
    j .l22_0
.l22_4:
    li a4, 0
    addi a1, a1, -1
    addi a0, a0, 1
    bgeu a1, a3, .l22_1
    j .l22_2
.l22_0:
    mv a4, a0
.l22_2:
    mv a0, a4
    ret

strstr:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    sw s1, 4(sp)
    sw s2, 0(sp)
    mv s1, a1
    mv s0, a0
    call strlen
    mv s2, a0
    mv a0, s1
    call strlen
    beqz a0, .l23_0
    bgeu s2, a0, .l23_1
    li a1, 0
    j .l23_2
.l23_1:
    mv a1, s0
    mv a2, s1
    mv a3, a0
.l23_3:
    lbu a4, 0(a1)
    lbu a5, 0(a2)
    bne a4, a5, .l23_4
    addi a3, a3, -1
    addi a2, a2, 1
    addi a1, a1, 1
    bnez a3, .l23_3
    j .l23_0
.l23_4:
    li a1, 0
    addi s2, s2, -1
    addi s0, s0, 1
    bgeu s2, a0, .l23_1
    j .l23_2
.l23_0:
    mv a1, s0
.l23_2:
    mv a0, a1
    lw ra, 12(sp)
    lw s0, 8(sp)
    lw s1, 4(sp)
    lw s2, 0(sp)
    addi sp, sp, 16
    ret

strspn:
    lbu a3, 0(a0)
    beqz a3, .l24_0
    li a2, 0
.l24_1:
    andi a3, a3, 255
    mv a4, a1
.l24_2:
    lbu a5, 0(a4)
    beqz a5, .l24_3
    addi a4, a4, 1
    bne a5, a3, .l24_2
.l24_3:
    bne a5, a3, .l24_4
    addi a2, a2, 1
    add a3, a0, a2
    lbu a3, 0(a3)
    bnez a3, .l24_1
    j .l24_4
.l24_0:
    li a2, 0
.l24_4:
    mv a0, a2
    ret

strcspn:
    lbu a3, 0(a0)
    beqz a3, .l25_0
    li a2, 0
.l25_1:
    andi a3, a3, 255
    mv a4, a1
.l25_2:
    lbu a5, 0(a4)
    beqz a5, .l25_3
    addi a4, a4, 1
    bne a5, a3, .l25_2
.l25_3:
    beq a5, a3, .l25_4
    addi a2, a2, 1
    add a3, a0, a2
    lbu a3, 0(a3)
    bnez a3, .l25_1
    j .l25_4
.l25_0:
    li a2, 0
.l25_4:
    mv a0, a2
    ret

strpbrk:
    lbu a3, 0(a0)
    beqz a3, .l26_0
    li a2, 0
.l26_1:
    andi a3, a3, 255
    mv a4, a1
.l26_2:
    lbu a5, 0(a4)
    beqz a5, .l26_3
    addi a4, a4, 1
    bne a5, a3, .l26_2
.l26_3:
    beq a5, a3, .l26_4
    addi a2, a2, 1
    add a3, a0, a2
    lbu a3, 0(a3)
    bnez a3, .l26_1
.l26_0:
    li a0, 0
    ret
.l26_4:
    add a0, a0, a2
    ret

strtok_r:
    bnez a0, .l27_0
    lw a0, 0(a2)
.l27_0:
    lbu a4, 0(a0)
    beqz a4, .l27_1
    li a5, 0
.l27_2:
    andi a3, a4, 255
    mv a6, a1
.l27_3:
    lbu a7, 0(a6)
    beqz a7, .l27_4
    addi a6, a6, 1
    bne a7, a3, .l27_3
.l27_4:
    bne a7, a3, .l27_5
    addi a5, a5, 1
    add a3, a0, a5
    lbu a4, 0(a3)
    bnez a4, .l27_2
    j .l27_6
.l27_1:
    li a5, 0
.l27_6:
    li a3, 0
    add a0, a0, a5
.l27_7:
    add a1, a0, a3
    lbu a4, 0(a1)
    snez a4, a4
    add a4, a1, a4
    sw a4, 0(a2)
    seqz a2, a3
    addi a2, a2, -1
    and a0, a2, a0
    sb zero, 0(a1)
    ret
.l27_5:
    li a3, 0
    add a0, a0, a5
.l27_8:
    andi a4, a4, 255
    mv a5, a1
.l27_9:
    lbu a6, 0(a5)
    beqz a6, .l27_10
    addi a5, a5, 1
    bne a6, a4, .l27_9
.l27_10:
    beq a6, a4, .l27_7
    addi a3, a3, 1
    add a4, a0, a3
    lbu a4, 0(a4)
    bnez a4, .l27_8
    j .l27_7

strtok:
    lui a2, %hi(__lasm_token)
    addi a2, a2, %lo(__lasm_token)
    tail strtok_r

strsep:
    mv a2, a0
    lw a0, 0(a0)
    beqz a0, .l29_0
    lbu a5, 0(a0)
    beqz a5, .l29_1
    li a3, 0
.l29_2:
    andi a4, a5, 255
    mv a5, a1
.l29_3:
    lbu a6, 0(a5)
    beqz a6, .l29_4
    addi a5, a5, 1
    bne a6, a4, .l29_3
.l29_4:
    beq a6, a4, .l29_5
    addi a3, a3, 1
    add a4, a0, a3
    lbu a5, 0(a4)
    bnez a5, .l29_2
    li a1, 0
    j .l29_6
.l29_1:
    li a1, 0
    mv a4, a0
    j .l29_6
.l29_5:
    add a4, a0, a3
    addi a1, a4, 1
.l29_6:
    sw a1, 0(a2)
    sb zero, 0(a4)
.l29_0:
    ret

strndup:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    sw s1, 4(sp)
    sw s2, 0(sp)
    mv s0, a0
    li s1, 0
    beqz a1, .l30_0
.l30_1:
    add a0, s0, s1
    lbu a0, 0(a0)
    beqz a0, .l30_0
    addi s1, s1, 1
    bne a1, s1, .l30_1
    mv s1, a1
.l30_0:
    addi a0, s1, 1
    call malloc
    mv s2, a0
    beqz a0, .l30_2
    mv a0, s2
    mv a1, s0
    mv a2, s1
    call memcpy
    add s1, s2, s1
    sb zero, 0(s1)
.l30_2:
    mv a0, s2
    lw ra, 12(sp)
    lw s0, 8(sp)
    lw s1, 4(sp)
    lw s2, 0(sp)
    addi sp, sp, 16
    ret

strdup:
    li a1, -1
    tail strndup

__stpcpy_chk:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    sw s1, 4(sp)
    sw s2, 0(sp)
    mv s2, a2
    mv s1, a1
    mv s0, a0
    mv a0, a1
    call strlen
    addi a0, a0, 1
    bltu s2, a0, .l32_0
    lbu a0, 0(s1)
    sb a0, 0(s0)
    beqz a0, .l32_1
    addi s1, s1, 1
.l32_2:
    lbu a1, 0(s1)
    addi a0, s0, 1
    sb a1, 1(s0)
    addi s1, s1, 1
    mv s0, a0
    bnez a1, .l32_2
    j .l32_3
.l32_1:
    mv a0, s0
.l32_3:
    lw ra, 12(sp)
    lw s0, 8(sp)
    lw s1, 4(sp)
    lw s2, 0(sp)
    addi sp, sp, 16
    ret
.l32_0:
    call __chk_fail

__strcpy_chk:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    sw s1, 4(sp)
    sw s2, 0(sp)
    mv s2, a2
    mv s1, a1
    mv s0, a0
    mv a0, a1
    call strlen
    addi a0, a0, 1
    bltu s2, a0, .l33_0
    lbu a0, 0(s1)
    sb a0, 0(s0)
    beqz a0, .l33_1
    addi s1, s1, 1
    addi a0, s0, 1
.l33_2:
    lbu a1, 0(s1)
    sb a1, 0(a0)
    addi s1, s1, 1
    addi a0, a0, 1
    bnez a1, .l33_2
.l33_1:
    mv a0, s0
    lw ra, 12(sp)
    lw s0, 8(sp)
    lw s1, 4(sp)
    lw s2, 0(sp)
    addi sp, sp, 16
    ret
.l33_0:
    call __chk_fail

__strncpy_chk:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    bltu a3, a2, .l34_0
    mv s0, a0
    call stpncpy
    mv a0, s0
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    ret
.l34_0:
    call __chk_fail

__strcat_chk:
    addi sp, sp, -32
    sw ra, 28(sp)
    sw s0, 24(sp)
    sw s1, 20(sp)
    sw s2, 16(sp)
    sw s3, 12(sp)
    mv s2, a2
    mv s1, a1
    mv s0, a0
    call strlen
    mv s3, a0
    mv a0, s1
    call strlen
    add a0, s3, a0
    addi a0, a0, 1
    bltu s2, a0, .l35_0
    mv a0, s0
    call strlen
    lbu a1, 0(s1)
    add a0, s0, a0
    sb a1, 0(a0)
    beqz a1, .l35_1
    addi s1, s1, 1
    addi a0, a0, 1
.l35_2:
    lbu a1, 0(s1)
    sb a1, 0(a0)
    addi s1, s1, 1
    addi a0, a0, 1
    bnez a1, .l35_2
.l35_1:
    mv a0, s0
    lw ra, 28(sp)
    lw s0, 24(sp)
    lw s1, 20(sp)
    lw s2, 16(sp)
    lw s3, 12(sp)
    addi sp, sp, 32
    ret
.l35_0:
    call __chk_fail

__strncat_chk:
    addi sp, sp, -32
    sw ra, 28(sp)
    sw s0, 24(sp)
    sw s1, 20(sp)
    sw s2, 16(sp)
    sw s3, 12(sp)
    mv s3, a3
    mv s0, a2
    mv s1, a1
    mv s2, a0
    call strlen
    li a1, 0
    beqz s0, .l36_0
.l36_1:
    add a2, s1, a1
    lbu a2, 0(a2)
    beqz a2, .l36_0
    addi a1, a1, 1
    bne s0, a1, .l36_1
    mv a1, s0
.l36_0:
    add a0, a0, a1
    addi a0, a0, 1
    bltu s3, a0, .l36_2
    mv a0, s2
    mv a1, s1
    mv a2, s0
    lw ra, 28(sp)
    lw s0, 24(sp)
    lw s1, 20(sp)
    lw s2, 16(sp)
    lw s3, 12(sp)
    addi sp, sp, 32
    tail strncat
.l36_2:
    call __chk_fail

isdigit:
    addi a0, a0, -48
    sltiu a0, a0, 10
    ret

islower:
    addi a0, a0, -97
    sltiu a0, a0, 26
    ret

isupper:
    addi a0, a0, -65
    sltiu a0, a0, 26
    ret

isalpha:
    ori a0, a0, 32
    addi a0, a0, -97
    sltiu a0, a0, 26
    ret

isalnum:
    ori a1, a0, 32
    addi a1, a1, -97
    sltiu a1, a1, 26
    addi a0, a0, -48
    sltiu a0, a0, 10
    or a0, a1, a0
    ret

isxdigit:
    addi a1, a0, -48
    sltiu a1, a1, 10
    ori a0, a0, 32
    addi a0, a0, -97
    sltiu a0, a0, 6
    or a0, a1, a0
    ret

isspace:
    addi a1, a0, -32
    seqz a1, a1
    addi a0, a0, -9
    sltiu a0, a0, 5
    or a0, a1, a0
    ret

isblank:
    addi a1, a0, -32
    seqz a1, a1
    addi a0, a0, -9
    seqz a0, a0
    or a0, a1, a0
    ret

iscntrl:
    sltiu a1, a0, 32
    addi a0, a0, -127
    seqz a0, a0
    or a0, a1, a0
    ret

isprint:
    addi a0, a0, -32
    sltiu a0, a0, 95
    ret

isgraph:
    addi a0, a0, -33
    sltiu a0, a0, 94
    ret

ispunct:
    addi a1, a0, -127
    li a2, -94
    bgeu a1, a2, .l48_0
    li a0, 0
    ret
.l48_0:
    ori a1, a0, 32
    addi a1, a1, -123
    sltiu a1, a1, -26
    addi a0, a0, -58
    sltiu a0, a0, -10
    and a0, a1, a0
    ret

tolower:
    addi a1, a0, -91
    sltiu a1, a1, -26
    xori a1, a1, 1
    slli a1, a1, 5
    add a0, a0, a1
    ret

toupper:
    addi a1, a0, -123
    sltiu a1, a1, -26
    addi a1, a1, -1
    andi a1, a1, -32
    add a0, a0, a1
    ret

__chk_fail:
    addi sp, sp, -16
    sw ra, 12(sp)
    call abort

__memcpy_chk:
    bltu a3, a2, .l52_0
    tail memcpy
.l52_0:
    call __chk_fail

__memmove_chk:
    bltu a3, a2, .l53_0
    tail memmove
.l53_0:
    call __chk_fail

__memset_chk:
    bltu a3, a2, .l54_0
    tail memset
.l54_0:
    call __chk_fail

__lasm_token:
    .word 0
    .balign 4

_exit:
    mv a3, a0
    li a7, 93
    li a1, 0
    li a2, 0
.l56_0:
    mv a0, a3
    ecall
    j .l56_0

_Exit:
    mv a3, a0
    li a7, 93
    li a1, 0
    li a2, 0
.l57_0:
    mv a0, a3
    ecall
    j .l57_0

atexit:
    lui a3, %hi(__lasm_hook_count)
    lw a2, %lo(__lasm_hook_count)(a3)
    li a4, 32
    li a1, -1
    beq a2, a4, .l58_0
    li a1, 0
    addi a4, a2, 1
    sw a4, %lo(__lasm_hook_count)(a3)
    slli a2, a2, 2
    lui a3, %hi(__lasm_hooks)
    addi a3, a3, %lo(__lasm_hooks)
    add a2, a3, a2
    sw a0, 0(a2)
.l58_0:
    mv a0, a1
    ret

exit:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    sw s1, 4(sp)
    sw s2, 0(sp)
    lui s1, %hi(__lasm_hook_count)
    lw a1, %lo(__lasm_hook_count)(s1)
    mv s0, a0
    beqz a1, .l59_0
    lui a0, %hi(__lasm_hooks)
    addi s2, a0, %lo(__lasm_hooks)
.l59_1:
    addi a1, a1, -1
    slli a0, a1, 2
    add a0, s2, a0
    lw a0, 0(a0)
    sw a1, %lo(__lasm_hook_count)(s1)
    jalr a0
    lw a1, %lo(__lasm_hook_count)(s1)
    bnez a1, .l59_1
.l59_0:
    li a7, 93
    li a1, 0
    li a2, 0
.l59_2:
    mv a0, s0
    ecall
    j .l59_2

abort:
    li a7, 93
    li a1, 0
    li a2, 0
.l60_0:
    li a0, 134
    ecall
    j .l60_0

__assert_fail:
    addi sp, sp, -16
    sw ra, 12(sp)
    mv a4, a0
    lui a0, %hi(.l61_0)
    addi a0, a0, %lo(.l61_0)
    call printf
    li a7, 93
    li a1, 0
    li a2, 0
.l61_1:
    li a0, 134
    ecall
    j .l61_1
    .section .rodata
.l61_0:
    .asciz "%s:%u: %s: Assertion `%s' failed.\n"
    .balign 4

__errno_location:
    lui a0, %hi(__lasm_errno)
    addi a0, a0, %lo(__lasm_errno)
    ret

__errno:
    lui a0, %hi(__lasm_errno)
    addi a0, a0, %lo(__lasm_errno)
    ret

__lasm_release:
    li a1, 0
    lui a2, %hi(__lasm_free)
    addi a3, a2, %lo(__lasm_free)
.l64_0:
    mv a2, a1
    lw a1, 0(a3)
    beqz a1, .l64_1
    addi a3, a1, 4
    bltu a1, a0, .l64_0
.l64_1:
    sw a1, 4(a0)
    beqz a1, .l64_2
    lw a3, 0(a0)
    add a4, a0, a3
    addi a4, a4, 16
    beq a4, a1, .l64_3
.l64_2:
    beqz a2, .l64_4
.l64_5:
    lw a3, 0(a2)
    add a4, a2, a3
    addi a4, a4, 16
    beq a4, a0, .l64_6
    sw a0, 4(a2)
    ret
.l64_3:
    lw a4, 0(a1)
    lw a1, 4(a1)
    add a3, a3, a4
    addi a3, a3, 16
    sw a3, 0(a0)
    sw a1, 4(a0)
    bnez a2, .l64_5
.l64_4:
    lui a1, %hi(__lasm_free)
    sw a0, %lo(__lasm_free)(a1)
    ret
.l64_6:
    lw a0, 0(a0)
    add a0, a3, a0
    addi a0, a0, 16
    sw a0, 0(a2)
    sw a1, 4(a2)
    ret

__lasm_grow:
    lui a4, %hi(__lasm_break)
    lw a1, %lo(__lasm_break)(a4)
    mv a3, a0
    bnez a1, .l65_0
    li a7, 214
    li a2, 0
    li a0, 0
    ecall
    addi a0, a0, 15
    andi a1, a0, -16
    sw a1, %lo(__lasm_break)(a4)
.l65_0:
    lui a0, 16
    addi a0, a0, 15
    add a0, a3, a0
    lui a2, 1048560
    and a6, a0, a2
    add a4, a1, a6
    li a7, 214
    li a1, 0
    li a2, 0
    mv a0, a4
    ecall
    beq a4, a0, .l65_1
    lui a0, %hi(__lasm_break)
    lw a4, %lo(__lasm_break)(a0)
    li a5, 0
    addi a6, a3, 16
    add a4, a4, a6
    li a7, 214
    li a1, 0
    li a2, 0
    mv a0, a4
    ecall
    bne a4, a0, .l65_2
.l65_1:
    addi sp, sp, -16
    sw ra, 12(sp)
    lui a1, %hi(__lasm_break)
    lw a0, %lo(__lasm_break)(a1)
    sw a4, %lo(__lasm_break)(a1)
    addi a6, a6, -16
    sw a6, 0(a0)
    call __lasm_release
    li a5, 1
    lw ra, 12(sp)
    addi sp, sp, 16
.l65_2:
    mv a0, a5
    ret

malloc:
    lui a1, 524288
    addi a2, a1, -15
    bltu a0, a2, .l66_0
    li a0, 0
    lui a1, %hi(__lasm_errno)
    li a2, 12
    sw a2, %lo(__lasm_errno)(a1)
    ret
.l66_0:
    addi sp, sp, -32
    sw ra, 28(sp)
    sw s0, 24(sp)
    sw s1, 20(sp)
    sw s2, 16(sp)
    sw s3, 12(sp)
    bnez a0, .l66_1
    li s0, 16
    j .l66_2
.l66_1:
    addi a0, a0, 15
    addi a1, a1, -16
    and s0, a0, a1
.l66_2:
    lui s3, %hi(__lasm_free)
    addi s2, s3, %lo(__lasm_free)
.l66_3:
    lw s1, %lo(__lasm_free)(s3)
    beqz s1, .l66_4
    lw a0, 0(s1)
    bgeu a0, s0, .l66_5
.l66_6:
    mv a1, s1
    lw s1, 4(s1)
    beqz s1, .l66_4
    lw a0, 0(s1)
    bltu a0, s0, .l66_6
    j .l66_7
.l66_4:
    mv a0, s0
    call __lasm_grow
    bnez a0, .l66_3
    lui a1, %hi(__lasm_errno)
    li a2, 12
    sw a2, %lo(__lasm_errno)(a1)
    j .l66_8
.l66_7:
    addi s2, a1, 4
.l66_5:
    lw a2, 4(s1)
    sub a1, a0, s0
    li a0, 32
    sw a2, 0(s2)
    bltu a1, a0, .l66_9
    add a2, s1, s0
    addi a0, a2, 16
    addi a1, a1, -16
    sw a1, 16(a2)
    sw s0, 0(s1)
    call __lasm_release
.l66_9:
    addi a0, s1, 16
.l66_8:
    lw ra, 28(sp)
    lw s0, 24(sp)
    lw s1, 20(sp)
    lw s2, 16(sp)
    lw s3, 12(sp)
    addi sp, sp, 32
    ret

free:
    beqz a0, .l67_0
    addi a0, a0, -16
    tail __lasm_release
.l67_0:
    ret

calloc:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    mul a2, a0, a1
    mulhu a0, a0, a1
    seqz a0, a0
    addi a0, a0, -1
    or s0, a0, a2
    mv a0, s0
    call malloc
    beqz a0, .l68_0
    li a1, 0
    mv a2, s0
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    tail memset
.l68_0:
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    ret

realloc:
    beqz a0, .l69_0
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    sw s1, 4(sp)
    sw s2, 0(sp)
    mv s0, a0
    addi s1, a0, -16
    beqz a1, .l69_1
    lw a0, 0(s1)
    bgeu a0, a1, .l69_2
    mv a0, a1
    call malloc
    beqz a0, .l69_3
    mv s2, a0
    lw a2, -16(s0)
    mv a1, s0
    call memcpy
    mv a0, s1
    call __lasm_release
    mv s0, s2
    j .l69_4
.l69_0:
    mv a0, a1
    tail malloc
.l69_1:
    mv a0, s1
    call __lasm_release
.l69_3:
    li s0, 0
    j .l69_4
.l69_2:
    addi a1, a1, 15
    andi a1, a1, -16
    sub a2, a0, a1
    li a0, 32
    bltu a2, a0, .l69_4
    add a0, s0, a1
    addi a2, a2, -16
    sw a2, 0(a0)
    sw a1, -16(s0)
    call __lasm_release
.l69_4:
    mv a0, s0
    lw ra, 12(sp)
    lw s0, 8(sp)
    lw s1, 4(sp)
    lw s2, 0(sp)
    addi sp, sp, 16
    ret

aligned_alloc:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    sw s1, 4(sp)
    sw s2, 0(sp)
    li a2, 16
    mv s1, a1
    bltu a2, a0, .l70_0
    mv a0, s1
    lw ra, 12(sp)
    lw s0, 8(sp)
    lw s1, 4(sp)
    lw s2, 0(sp)
    addi sp, sp, 16
    tail malloc
.l70_0:
    mv s2, a0
    add a0, a0, s1
    addi a0, a0, 32
    call malloc
    beqz a0, .l70_1
    mv s0, a0
    remu a0, a0, s2
    beqz a0, .l70_2
    add a0, s2, s0
    addi a0, a0, 31
    neg a1, s2
    lw a2, -16(s0)
    and s2, a0, a1
    addi a0, s0, -16
    sub a1, s0, s2
    add a1, a1, a2
    sw a1, -16(s2)
    sub a1, s2, s0
    addi a1, a1, -16
    sw a1, -16(s0)
    call __lasm_release
    mv s0, s2
.l70_2:
    lw a2, -16(s0)
    addi a1, s1, 15
    andi a1, a1, -16
    sub a2, a2, a1
    li a0, 32
    bltu a2, a0, .l70_3
    add a0, s0, a1
    addi a2, a2, -16
    sw a2, 0(a0)
    sw a1, -16(s0)
    call __lasm_release
    j .l70_3
.l70_1:
    li s0, 0
.l70_3:
    mv a0, s0
    lw ra, 12(sp)
    lw s0, 8(sp)
    lw s1, 4(sp)
    lw s2, 0(sp)
    addi sp, sp, 16
    ret

memalign:
    tail aligned_alloc

posix_memalign:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    mv s0, a0
    mv a0, a1
    mv a1, a2
    call aligned_alloc
    beqz a0, .l72_0
    li a1, 0
    sw a0, 0(s0)
    j .l72_1
.l72_0:
    li a1, 12
.l72_1:
    mv a0, a1
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    ret

abs:
    srai a1, a0, 31
    xor a0, a0, a1
    sub a0, a0, a1
    ret

labs:
    srai a1, a0, 31
    xor a0, a0, a1
    sub a0, a0, a1
    ret

llabs:
    bgez a1, .l75_0
    snez a2, a0
    neg a0, a0
    neg a1, a1
    sub a1, a1, a2
.l75_0:
    ret

__lasm_number:
    addi sp, sp, -32
    sw ra, 28(sp)
    sw s0, 24(sp)
    sw s1, 20(sp)
    sw s2, 16(sp)
    sw s3, 12(sp)
    sw s4, 8(sp)
    sw s5, 4(sp)
    sw s6, 0(sp)
    mv s4, a5
    mv s0, a4
    mv s1, a3
    mv s5, a2
    mv s2, a1
    mv s3, a0
    addi s6, a0, 1
.l76_0:
    lbu a0, -1(s6)
    call isspace
    addi s6, s6, 1
    bnez a0, .l76_0
    lbu a2, -2(s6)
    addi a0, a2, -43
    andi a0, a0, 253
    seqz a0, a0
    andi a1, s5, -17
    add a3, s6, a0
    bnez a1, .l76_1
    lbu a1, -2(a3)
    li a4, 48
    bne a1, a4, .l76_1
    add a0, s6, a0
    lbu a1, -1(a0)
    andi a1, a1, 223
    li a4, 88
    bne a1, a4, .l76_1
    lbu a4, 0(a0)
    addi a5, a4, -48
    li a6, 10
    li a1, 16
    bltu a5, a6, .l76_2
    ori a4, a4, 32
    addi a4, a4, -97
    li a5, 6
    bltu a4, a5, .l76_2
.l76_1:
    andi a0, s5, -3
    bnez a0, .l76_3
    andi a0, s4, 2
    beqz a0, .l76_3
    lbu a0, -2(a3)
    li a1, 48
    bne a0, a1, .l76_3
    lbu a0, -1(a3)
    andi a0, a0, 223
    li a1, 66
    bne a0, a1, .l76_3
    lbu a0, 0(a3)
    andi a0, a0, 254
    li a4, 48
    li a1, 2
    bne a0, a4, .l76_3
    mv a0, a3
    j .l76_2
.l76_3:
    addi a0, a3, -2
    beqz s5, .l76_4
    mv a1, s5
    j .l76_2
.l76_4:
    lbu a3, -2(a3)
    li a4, 48
    li a1, 8
    beq a3, a4, .l76_2
    li a1, 10
.l76_2:
    li a5, 0
    li a3, 0
    li a4, 0
    andi a6, s4, 1
    li a7, 10
    srai t0, a1, 31
    snez t1, t0
    li t2, 26
.l76_5:
    lbu t4, 0(a0)
    addi t3, t4, -48
    bltu t3, a7, .l76_6
    ori t3, t4, 32
    addi t4, t3, -97
    bltu t4, t2, .l76_7
    li t3, 99
.l76_6:
    bgeu t3, a1, .l76_8
.l76_9:
    mul t4, t0, a3
    mul t5, a4, a1
    add t4, t5, t4
    mulhu t5, a3, a1
    add t4, t5, t4
    sltu t5, t4, t5
    snez t6, a4
    and t6, t6, t1
    mulhu s3, a4, a1
    snez s3, s3
    or t6, t6, s3
    mulhu s3, t0, a3
    snez s3, s3
    or t6, t6, s3
    or t5, t6, t5
    mul t6, a3, a1
    add s3, t6, t3
    sltu t3, s3, t6
    add t6, t4, t3
    bnez t5, .l76_10
    mv a4, t6
    mv a3, s3
.l76_10:
    sltu t4, t6, t4
    and t3, t3, t4
    or a5, a5, t5
    addi s3, a0, 1
    or a5, a5, t3
    mv a0, s3
    j .l76_5
.l76_7:
    addi t3, t3, -87
    bltu t3, a1, .l76_9
.l76_8:
    beqz s2, .l76_11
    sw s3, 0(s2)
.l76_11:
    addi a0, a2, -45
    seqz a0, a0
    snez a1, a6
    and a6, a1, a0
    add a0, a6, s1
    sltu a1, a0, a6
    add a1, s0, a1
    bnez a5, .l76_12
    beq a4, a1, .l76_13
    sltu a5, a1, a4
    bnez a5, .l76_12
.l76_14:
    li a0, 45
    bne a2, a0, .l76_15
    snez a0, a3
    neg a4, a4
    sub a4, a4, a0
    neg a3, a3
.l76_15:
    mv a0, a3
    mv a1, a4
    j .l76_16
.l76_13:
    sltu a5, a0, a3
    beqz a5, .l76_14
.l76_12:
    lui a2, %hi(__lasm_errno)
    li a3, 34
    sw a3, %lo(__lasm_errno)(a2)
    beqz a6, .l76_16
    snez a2, a0
    neg a0, a0
    neg a2, a2
    sub a1, a2, a1
.l76_16:
    lw ra, 28(sp)
    lw s0, 24(sp)
    lw s1, 20(sp)
    lw s2, 16(sp)
    lw s3, 12(sp)
    lw s4, 8(sp)
    lw s5, 4(sp)
    lw s6, 0(sp)
    addi sp, sp, 32
    ret

strtoll:
    lui a4, 524288
    addi a4, a4, -1
    li a3, -1
    li a5, 1
    tail __lasm_number

__isoc23_strtoll:
    lui a4, 524288
    addi a4, a4, -1
    li a3, -1
    li a5, 3
    tail __lasm_number

strtoull:
    li a3, -1
    li a4, -1
    li a5, 0
    tail __lasm_number

__isoc23_strtoull:
    li a3, -1
    li a4, -1
    li a5, 2
    tail __lasm_number

strtol:
    addi sp, sp, -16
    sw ra, 12(sp)
    lui a3, 524288
    addi a3, a3, -1
    li a5, 1
    li a4, 0
    call __lasm_number
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

__isoc23_strtol:
    addi sp, sp, -16
    sw ra, 12(sp)
    lui a3, 524288
    addi a3, a3, -1
    li a5, 3
    li a4, 0
    call __lasm_number
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

strtoul:
    addi sp, sp, -16
    sw ra, 12(sp)
    li a3, -1
    li a4, 0
    li a5, 0
    call __lasm_number
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

__isoc23_strtoul:
    addi sp, sp, -16
    sw ra, 12(sp)
    li a3, -1
    li a5, 2
    li a4, 0
    call __lasm_number
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

atoi:
    addi sp, sp, -16
    sw ra, 12(sp)
    lui a3, 524288
    addi a3, a3, -1
    li a2, 10
    li a5, 1
    li a1, 0
    li a4, 0
    call __lasm_number
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

atol:
    addi sp, sp, -16
    sw ra, 12(sp)
    lui a3, 524288
    addi a3, a3, -1
    li a2, 10
    li a5, 1
    li a1, 0
    li a4, 0
    call __lasm_number
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

atoll:
    lui a4, 524288
    addi a4, a4, -1
    li a2, 10
    li a3, -1
    li a5, 1
    li a1, 0
    tail __lasm_number

qsort:
    addi sp, sp, -96
    sw ra, 92(sp)
    sw s0, 88(sp)
    sw s1, 84(sp)
    sw s2, 80(sp)
    sw s3, 76(sp)
    sw s4, 72(sp)
    sw s5, 68(sp)
    sw s6, 64(sp)
    sw s7, 60(sp)
    sw s8, 56(sp)
    sw s9, 52(sp)
    sw s10, 48(sp)
    sw s11, 44(sp)
    sw a3, 40(sp)
    mv s4, a2
    mv s7, a1
    mv s2, a0
    mul s0, a2, a1
    mv a0, s0
    call malloc
    li a1, 2
    mv s1, a0
    bltu s7, a1, .l88_0
    beqz s4, .l88_0
    beqz s1, .l88_0
    sw s0, 4(sp)
    slli a0, s4, 1
    sw a0, 16(sp)
    li a1, 1
    sw s2, 8(sp)
    sw s1, 12(sp)
    mv s8, s1
    sw s7, 20(sp)
.l88_1:
    li s1, 0
    mv s6, s8
    mv s8, s2
    slli a0, a1, 1
    sw a0, 32(sp)
    lw a0, 16(sp)
    mul a0, a0, a1
    sw a0, 24(sp)
    mv s0, s6
    sw a1, 28(sp)
.l88_2:
    add s5, s1, a1
    bltu s5, s7, .l88_3
    mv s5, s7
.l88_3:
    lw a0, 32(sp)
    add a0, s1, a0
    mv s3, a0
    sw a0, 36(sp)
    bltu a0, s7, .l88_4
    mv s3, s7
.l88_4:
    bgeu s1, s3, .l88_5
    mv s11, s0
    mv s10, s5
    mv s2, s1
.l88_6:
    bne s10, s3, .l88_7
    mul a0, s1, s4
    add a0, s6, a0
    addi s7, s2, 1
    mv s9, s3
    j .l88_8
.l88_7:
    bgeu s2, s5, .l88_9
    mul a0, s2, s4
    add a0, s8, a0
    mul a1, s10, s4
    add a1, s8, a1
    lw a2, 40(sp)
    jalr a2
    blez a0, .l88_10
    addi s9, s10, 1
    mv a0, s11
    j .l88_11
.l88_9:
    mul a0, s1, s4
    add a0, s6, a0
    addi s9, s10, 1
.l88_11:
    mv s7, s2
    mv s2, s10
.l88_8:
    mul a1, s2, s4
    add a1, s8, a1
    mv a2, s4
    call memcpy
    addi s1, s1, 1
    add s11, s11, s4
    mv s10, s9
    mv s2, s7
    bltu s1, s3, .l88_6
    j .l88_5
.l88_10:
    addi s7, s2, 1
    mv s9, s10
    mv a0, s11
    j .l88_8
.l88_5:
    lw a0, 24(sp)
    add s0, s0, a0
    lw s7, 20(sp)
    lw a1, 28(sp)
    lw s1, 36(sp)
    bltu s1, s7, .l88_2
    mv s2, s6
    lw a2, 32(sp)
    mv a1, a2
    bltu a2, s7, .l88_1
    lw s1, 12(sp)
    lw a0, 8(sp)
    beq s6, a0, .l88_12
    mv a1, s6
    lw a2, 4(sp)
    call memcpy
    j .l88_12
.l88_0:
    beqz s1, .l88_13
.l88_12:
    addi a0, s1, -16
    lw ra, 92(sp)
    lw s0, 88(sp)
    lw s1, 84(sp)
    lw s2, 80(sp)
    lw s3, 76(sp)
    lw s4, 72(sp)
    lw s5, 68(sp)
    lw s6, 64(sp)
    lw s7, 60(sp)
    lw s8, 56(sp)
    lw s9, 52(sp)
    lw s10, 48(sp)
    lw s11, 44(sp)
    addi sp, sp, 96
    tail __lasm_release
.l88_13:
    lw ra, 92(sp)
    lw s0, 88(sp)
    lw s1, 84(sp)
    lw s2, 80(sp)
    lw s3, 76(sp)
    lw s4, 72(sp)
    lw s5, 68(sp)
    lw s6, 64(sp)
    lw s7, 60(sp)
    lw s8, 56(sp)
    lw s9, 52(sp)
    lw s10, 48(sp)
    lw s11, 44(sp)
    addi sp, sp, 96
    ret

bsearch:
    addi sp, sp, -32
    sw ra, 28(sp)
    sw s0, 24(sp)
    sw s1, 20(sp)
    sw s2, 16(sp)
    sw s3, 12(sp)
    sw s4, 8(sp)
    sw s5, 4(sp)
    beqz a2, .l89_0
    mv s0, a4
    mv s1, a3
    mv s2, a2
    mv s4, a1
    mv s3, a0
.l89_1:
    srli a0, s2, 1
    mul s5, a0, s1
    add s5, s4, s5
    mv a0, s3
    mv a1, s5
    jalr s0
    beqz a0, .l89_2
    blez a0, .l89_3
    add s4, s5, s1
.l89_3:
    sgtz a0, a0
    sub a0, s2, a0
    srli s2, a0, 1
    bnez s2, .l89_1
.l89_0:
    li s5, 0
.l89_2:
    mv a0, s5
    lw ra, 28(sp)
    lw s0, 24(sp)
    lw s1, 20(sp)
    lw s2, 16(sp)
    lw s3, 12(sp)
    lw s4, 8(sp)
    lw s5, 4(sp)
    addi sp, sp, 32
    ret

srand:
    addi sp, sp, -32
    sw ra, 28(sp)
    sw s0, 24(sp)
    sw s1, 20(sp)
    sw s2, 16(sp)
    sw s3, 12(sp)
    seqz a1, a0
    add a1, a0, a1
    lui a0, %hi(__lasm_random)
    addi s1, a0, %lo(__lasm_random)
    lui a0, 4
    addi s2, a0, 423
    lui s0, 524288
    addi s0, s0, -1
    addi s3, s1, 124
.l90_0:
    sw a1, 0(s1)
    mul a0, a1, s2
    mulh a1, a1, s2
    mv a2, s0
    li a3, 0
    call __moddi3
    srai a1, a0, 31
    and a1, a1, s0
    addi s1, s1, 4
    add a1, a0, a1
    bne s1, s3, .l90_0
    lui a0, %hi(__lasm_random_at)
    li a1, 3
    sw a1, %lo(__lasm_random_at)(a0)
    li s0, 310
.l90_1:
    call rand
    addi s0, s0, -1
    bnez s0, .l90_1
    lw ra, 28(sp)
    lw s0, 24(sp)
    lw s1, 20(sp)
    lw s2, 16(sp)
    lw s3, 12(sp)
    addi sp, sp, 32
    ret

rand:
    lui a0, %hi(__lasm_random)
    lw a1, %lo(__lasm_random)(a0)
    addi a0, a0, %lo(__lasm_random)
    lw a0, 4(a0)
    or a0, a1, a0
    bnez a0, .l91_0
    addi sp, sp, -16
    sw ra, 12(sp)
    li a0, 1
    call srand
    lw ra, 12(sp)
    addi sp, sp, 16
.l91_0:
    lui a1, %hi(__lasm_random_at)
    lw a0, %lo(__lasm_random_at)(a1)
    li a3, 3
    li a2, 28
    bltu a0, a3, .l91_1
    li a2, -3
.l91_1:
    add a2, a2, a0
    slli a2, a2, 2
    lui a3, %hi(__lasm_random)
    addi a3, a3, %lo(__lasm_random)
    add a2, a3, a2
    lw a2, 0(a2)
    slli a4, a0, 2
    add a3, a3, a4
    lw a4, 0(a3)
    add a2, a4, a2
    sw a2, 0(a3)
    addi a3, a0, -30
    seqz a3, a3
    addi a0, a0, 1
    addi a3, a3, -1
    and a3, a3, a0
    srli a0, a2, 1
    sw a3, %lo(__lasm_random_at)(a1)
    ret

random:
    tail rand

srandom:
    tail srand

__lasm_hook_count:
    .word 0
    .balign 4

__lasm_hooks:
    .zero 128
    .balign 4

__lasm_errno:
    .word 0
    .balign 4

__lasm_free:
    .word 0
    .balign 4

__lasm_break:
    .word 0
    .balign 4

__lasm_random:
    .zero 124
    .balign 4

__lasm_random_at:
    .word 0
    .balign 4

__lasm_variable:
    lui a2, %hi(environ)
    lw a3, %lo(environ)(a2)
    bnez a3, .l101_0
    lui a3, %hi(__lasm_no_variables)
    addi a3, a3, %lo(__lasm_no_variables)
    sw a3, %lo(environ)(a2)
.l101_0:
    lw a5, 0(a3)
    beqz a5, .l101_1
    li a4, 61
.l101_2:
    li a2, 0
    beqz a1, .l101_3
.l101_4:
    add a6, a5, a2
    lbu a6, 0(a6)
    add a7, a0, a2
    lbu a7, 0(a7)
    bne a6, a7, .l101_3
    addi a2, a2, 1
    bne a1, a2, .l101_4
    j .l101_5
.l101_3:
    bne a2, a1, .l101_6
.l101_5:
    add a5, a5, a1
    lbu a2, 0(a5)
    beq a2, a4, .l101_1
.l101_6:
    lw a5, 4(a3)
    addi a2, a3, 4
    mv a3, a2
    bnez a5, .l101_2
    j .l101_7
.l101_1:
    mv a2, a3
.l101_7:
    mv a0, a2
    ret

getenv:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    sw s1, 4(sp)
    mv s0, a0
    call strlen
    mv s1, a0
    mv a0, s0
    mv a1, s1
    call __lasm_variable
    lw a0, 0(a0)
    snez a1, a0
    snez a2, s1
    and a1, a2, a1
    add a0, a0, s1
    addi a0, a0, 1
    neg a1, a1
    and a0, a1, a0
    lw ra, 12(sp)
    lw s0, 8(sp)
    lw s1, 4(sp)
    addi sp, sp, 16
    ret

secure_getenv:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    sw s1, 4(sp)
    mv s0, a0
    call strlen
    mv s1, a0
    mv a0, s0
    mv a1, s1
    call __lasm_variable
    lw a0, 0(a0)
    snez a1, a0
    snez a2, s1
    and a1, a2, a1
    add a0, a0, s1
    addi a0, a0, 1
    neg a1, a1
    and a0, a1, a0
    lw ra, 12(sp)
    lw s0, 8(sp)
    lw s1, 4(sp)
    addi sp, sp, 16
    ret

putenv:
    addi sp, sp, -32
    sw ra, 28(sp)
    sw s0, 24(sp)
    sw s1, 20(sp)
    sw s2, 16(sp)
    sw s3, 12(sp)
    mv s0, a0
    li a1, 0
    beqz a0, .l104_0
    li a0, 61
.l104_1:
    add a2, s0, a1
    lbu a2, 0(a2)
    beqz a2, .l104_0
    beq a2, a0, .l104_0
    addi a1, a1, 1
    j .l104_1
.l104_0:
    mv a0, s0
    call __lasm_variable
    lw a1, 0(a0)
    beqz a1, .l104_2
    li a1, 0
    sw s0, 0(a0)
    j .l104_3
.l104_2:
    lui s3, %hi(environ)
    lw a1, %lo(environ)(s3)
    sub s1, a0, a1
    addi a0, s1, 8
    call malloc
    beqz a0, .l104_4
    mv s2, a0
    lw a1, %lo(environ)(s3)
    mv a2, s1
    call memcpy
    li a1, 0
    add s1, s2, s1
    sw s0, 0(s1)
    sw zero, 4(s1)
    sw s2, %lo(environ)(s3)
    j .l104_3
.l104_4:
    lui a0, %hi(__lasm_errno)
    li a1, 12
    sw a1, %lo(__lasm_errno)(a0)
    li a1, -1
.l104_3:
    mv a0, a1
    lw ra, 28(sp)
    lw s0, 24(sp)
    lw s1, 20(sp)
    lw s2, 16(sp)
    lw s3, 12(sp)
    addi sp, sp, 32
    ret

setenv:
    addi sp, sp, -32
    sw ra, 28(sp)
    sw s0, 24(sp)
    sw s1, 20(sp)
    sw s2, 16(sp)
    sw s3, 12(sp)
    sw s4, 8(sp)
    sw s5, 4(sp)
    mv s0, a1
    beqz a0, .l105_0
    mv s3, a2
    mv s1, a0
    li s2, 0
    li a0, 61
.l105_1:
    add s5, s1, s2
    lbu a1, 0(s5)
    beqz a1, .l105_2
    beq a1, a0, .l105_2
    addi s2, s2, 1
    j .l105_1
.l105_2:
    mv a0, s0
    call strlen
    beqz s2, .l105_3
    mv s4, a0
    lbu a0, 0(s5)
    bnez a0, .l105_3
    beqz s3, .l105_4
.l105_5:
    add a0, s4, s2
    addi a0, a0, 2
    call malloc
    beqz a0, .l105_6
    mv s3, a0
    addi s4, s4, 1
    mv a1, s1
    mv a2, s2
    call memcpy
    add a0, s3, s2
    li a1, 61
    sb a1, 0(a0)
    addi a0, a0, 1
    mv a1, s0
    mv a2, s4
    call memcpy
    mv a0, s3
    lw ra, 28(sp)
    lw s0, 24(sp)
    lw s1, 20(sp)
    lw s2, 16(sp)
    lw s3, 12(sp)
    lw s4, 8(sp)
    lw s5, 4(sp)
    addi sp, sp, 32
    tail putenv
.l105_0:
    mv a0, s0
    call strlen
.l105_3:
    lui a0, %hi(__lasm_errno)
    li a1, 22
.l105_7:
    sw a1, %lo(__lasm_errno)(a0)
    li a0, -1
.l105_8:
    lw ra, 28(sp)
    lw s0, 24(sp)
    lw s1, 20(sp)
    lw s2, 16(sp)
    lw s3, 12(sp)
    lw s4, 8(sp)
    lw s5, 4(sp)
    addi sp, sp, 32
    ret
.l105_4:
    mv a0, s1
    mv a1, s2
    call __lasm_variable
    lw a0, 0(a0)
    beqz a0, .l105_5
    li a0, 0
    j .l105_8
.l105_6:
    lui a0, %hi(__lasm_errno)
    li a1, 12
    j .l105_7

unsetenv:
    beqz a0, .l106_0
    li a1, 0
    li a2, 61
.l106_1:
    add a3, a0, a1
    lbu a4, 0(a3)
    beqz a4, .l106_2
    beq a4, a2, .l106_2
    addi a1, a1, 1
    j .l106_1
.l106_2:
    beqz a1, .l106_0
    lbu a2, 0(a3)
    beqz a2, .l106_3
.l106_0:
    lui a0, %hi(__lasm_errno)
    li a1, 22
    sw a1, %lo(__lasm_errno)(a0)
    li a0, -1
    ret
.l106_3:
    addi sp, sp, -16
    sw ra, 12(sp)
    call __lasm_variable
    lw a1, 0(a0)
    beqz a1, .l106_4
    addi a0, a0, 4
.l106_5:
    lw a1, 0(a0)
    sw a1, -4(a0)
    addi a0, a0, 4
    bnez a1, .l106_5
.l106_4:
    li a0, 0
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

clearenv:
    lui a0, %hi(__lasm_no_variables)
    addi a0, a0, %lo(__lasm_no_variables)
    lui a1, %hi(environ)
    sw a0, %lo(environ)(a1)
    li a0, 0
    ret

__lasm_no_variables:
    .zero 4
    .balign 4

environ:
    .word __lasm_no_variables
    .balign 4

fwrite:
    mv a4, a1
    mul t0, a2, a1
    beqz t0, .l110_0
    mv a5, a0
    li a6, 0
    li a7, 64
.l110_1:
    add a1, a5, a6
    sub a2, t0, a6
    mv a0, a3
    ecall
    blez a0, .l110_2
    add a6, a0, a6
    bltu a6, t0, .l110_1
    j .l110_3
.l110_0:
    li a6, 0
    j .l110_3
.l110_2:
    li a0, 63
    bltu a0, a3, .l110_3
    li a0, 1
    sll a0, a0, a3
    addi a3, a3, -32
    slti a1, a3, 0
    neg a2, a1
    and a2, a2, a0
    lui a3, %hi(__lasm_unwritten)
    lw a5, %lo(__lasm_unwritten)(a3)
    lw a7, %lo(__lasm_unwritten+4)(a3)
    addi a1, a1, -1
    and a0, a1, a0
    or a2, a5, a2
    or a0, a7, a0
    sw a2, %lo(__lasm_unwritten)(a3)
    sw a0, %lo(__lasm_unwritten+4)(a3)
.l110_3:
    beqz a4, .l110_4
    divu a0, a6, a4
    ret
.l110_4:
    li a0, 0
    ret

fputc:
    addi sp, sp, -16
    mv a3, a1
    sb a0, 15(sp)
    li a4, 64
    li a7, 64
    addi a1, sp, 15
    li a2, 1
    mv a0, a3
    ecall
    bgeu a3, a4, .l111_0
    bgtz a0, .l111_0
    li a1, 1
    sll a1, a1, a3
    addi a3, a3, -32
    slti a2, a3, 0
    neg a3, a2
    and a3, a3, a1
    lui a4, %hi(__lasm_unwritten)
    lw a5, %lo(__lasm_unwritten)(a4)
    lw a6, %lo(__lasm_unwritten+4)(a4)
    addi a2, a2, -1
    and a1, a2, a1
    or a3, a5, a3
    or a1, a6, a1
    sw a3, %lo(__lasm_unwritten)(a4)
    sw a1, %lo(__lasm_unwritten+4)(a4)
.l111_0:
    lbu a1, 15(sp)
    slti a0, a0, 1
    neg a0, a0
    or a0, a0, a1
    addi sp, sp, 16
    ret

putc:
    tail fputc

putchar:
    addi sp, sp, -16
    sb a0, 15(sp)
    li a7, 64
    addi a1, sp, 15
    li a2, 1
    li a0, 1
    ecall
    bgtz a0, .l113_0
    lui a1, %hi(__lasm_unwritten)
    lw a2, %lo(__lasm_unwritten)(a1)
    ori a2, a2, 2
    sw a2, %lo(__lasm_unwritten)(a1)
.l113_0:
    lbu a1, 15(sp)
    slti a0, a0, 1
    neg a0, a0
    or a0, a0, a1
    addi sp, sp, 16
    ret

fputs:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    sw s1, 4(sp)
    sw s2, 0(sp)
    mv s0, a1
    mv s1, a0
    call strlen
    mv s2, a0
    li a1, 1
    mv a0, s1
    mv a2, s2
    mv a3, s0
    call fwrite
    xor a0, a0, s2
    seqz a0, a0
    addi a0, a0, -1
    ori a0, a0, 1
    lw ra, 12(sp)
    lw s0, 8(sp)
    lw s1, 4(sp)
    lw s2, 0(sp)
    addi sp, sp, 16
    ret

fflush:
    li a0, 0
    ret

__lasm_put:
    addi sp, sp, -32
    sw ra, 28(sp)
    sw s0, 24(sp)
    sw s1, 20(sp)
    sw s2, 16(sp)
    sw s3, 12(sp)
    mv s0, a0
    lw t1, 20(a0)
    mv s1, a2
    mv s2, a1
    beqz t1, .l116_0
    mv a0, s0
    mv a1, s2
    mv a2, s1
    lw ra, 28(sp)
    lw s0, 24(sp)
    lw s1, 20(sp)
    lw s2, 16(sp)
    lw s3, 12(sp)
    addi sp, sp, 32
    jr t1
.l116_0:
    lw a1, 12(s0)
    lw a0, 4(s0)
    add a1, a1, s1
    sw a1, 12(s0)
    beqz a0, .l116_1
    lw s3, 8(s0)
    bltu s3, s1, .l116_2
    mv s3, s1
.l116_2:
    mv a1, s2
    mv a2, s3
    call memcpy
    lw a0, 4(s0)
    lw a1, 8(s0)
    add a0, a0, s3
    sw a0, 4(s0)
    sub a0, a1, s3
    sw a0, 8(s0)
    j .l116_3
.l116_1:
    lw a2, 16(s0)
    add a0, a2, s1
    li s3, 257
    bltu a0, s3, .l116_4
    lw a3, 0(s0)
    addi a0, s0, 28
    li a1, 1
    call fwrite
    li a2, 0
    sw zero, 16(s0)
.l116_4:
    bltu s1, s3, .l116_5
    lw a3, 0(s0)
    li a1, 1
    mv a0, s2
    mv a2, s1
    lw ra, 28(sp)
    lw s0, 24(sp)
    lw s1, 20(sp)
    lw s2, 16(sp)
    lw s3, 12(sp)
    addi sp, sp, 32
    tail fwrite
.l116_5:
    add a0, s0, a2
    addi a0, a0, 28
    mv a1, s2
    mv a2, s1
    call memcpy
    lw a0, 16(s0)
    add a0, a0, s1
    sw a0, 16(s0)
.l116_3:
    lw ra, 28(sp)
    lw s0, 24(sp)
    lw s1, 20(sp)
    lw s2, 16(sp)
    lw s3, 12(sp)
    addi sp, sp, 32
    ret

__lasm_repeat:
    addi sp, sp, -32
    sw ra, 28(sp)
    sw s0, 24(sp)
    sw s1, 20(sp)
    sw s2, 16(sp)
    sb a1, 15(sp)
    blez a2, .l117_0
    mv s0, a0
    addi s1, a2, 1
    li s2, 1
.l117_1:
    addi a1, sp, 15
    li a2, 1
    mv a0, s0
    call __lasm_put
    addi s1, s1, -1
    bltu s2, s1, .l117_1
.l117_0:
    lw ra, 28(sp)
    lw s0, 24(sp)
    lw s1, 20(sp)
    lw s2, 16(sp)
    addi sp, sp, 32
    ret

puts:
    addi sp, sp, -304
    sw ra, 300(sp)
    sw s0, 296(sp)
    mv s0, a0
    li a0, 1
    sw a0, 12(sp)
    sw zero, 16(sp)
    sw zero, 28(sp)
    sw zero, 24(sp)
    sw zero, 32(sp)
    mv a0, s0
    call strlen
    mv a2, a0
    addi a0, sp, 12
    mv a1, s0
    call __lasm_put
    lui a0, %hi(.l118_0)
    addi a1, a0, %lo(.l118_0)
    addi a0, sp, 12
    li a2, 1
    call __lasm_put
    lw a2, 28(sp)
    lw a3, 12(sp)
    addi a0, sp, 40
    li a1, 1
    call fwrite
    lw a0, 24(sp)
    lw ra, 300(sp)
    lw s0, 296(sp)
    addi sp, sp, 304
    ret
    .section .rodata
.l118_0:
    .asciz "\n"
    .balign 4

__lasm_field:
    addi sp, sp, -48
    sw ra, 44(sp)
    sw s0, 40(sp)
    sw s1, 36(sp)
    sw s2, 32(sp)
    sw s3, 28(sp)
    sw s4, 24(sp)
    sw s5, 20(sp)
    sw s6, 16(sp)
    sw s7, 12(sp)
    mv s0, a6
    mv s2, a5
    mv s3, a4
    mv s5, a3
    mv s4, a2
    mv s7, a1
    mv s1, a0
    mv a0, a3
    call strlen
    lw a1, 20(s1)
    mv s6, a0
    add a0, s3, s0
    add a0, a0, s6
    sub s4, s4, a0
    beqz a1, .l119_0
    blez s0, .l119_0
    add a0, s2, s0
    mv a1, s2
.l119_1:
    lbu a2, 0(a1)
    andi a2, a2, 192
    addi a2, a2, -128
    seqz a2, a2
    addi a1, a1, 1
    add s4, s4, a2
    bne a1, a0, .l119_1
.l119_0:
    andi a0, s7, 1
    bnez a0, .l119_2
    li a1, 32
    mv a0, s1
    mv a2, s4
    call __lasm_repeat
    mv a0, s1
    mv a1, s5
    mv a2, s6
    call __lasm_put
    li a1, 48
    mv a0, s1
    mv a2, s3
    call __lasm_repeat
    mv a0, s1
    mv a1, s2
    mv a2, s0
    lw ra, 44(sp)
    lw s0, 40(sp)
    lw s1, 36(sp)
    lw s2, 32(sp)
    lw s3, 28(sp)
    lw s4, 24(sp)
    lw s5, 20(sp)
    lw s6, 16(sp)
    lw s7, 12(sp)
    addi sp, sp, 48
    tail __lasm_put
.l119_2:
    mv a0, s1
    mv a1, s5
    mv a2, s6
    call __lasm_put
    li a1, 48
    mv a0, s1
    mv a2, s3
    call __lasm_repeat
    mv a0, s1
    mv a1, s2
    mv a2, s0
    call __lasm_put
    li a1, 32
    mv a0, s1
    mv a2, s4
    lw ra, 44(sp)
    lw s0, 40(sp)
    lw s1, 36(sp)
    lw s2, 32(sp)
    lw s3, 28(sp)
    lw s4, 24(sp)
    lw s5, 20(sp)
    lw s6, 16(sp)
    lw s7, 12(sp)
    addi sp, sp, 48
    tail __lasm_repeat

__lasm_digits:
    addi sp, sp, -2032
    sw ra, 2028(sp)
    sw s0, 2024(sp)
    sw s1, 2020(sp)
    sw s2, 2016(sp)
    sw s3, 2012(sp)
    sw s4, 2008(sp)
    sw s5, 2004(sp)
    sw s6, 2000(sp)
    sw s7, 1996(sp)
    sw s8, 1992(sp)
    sw s9, 1988(sp)
    sw s10, 1984(sp)
    sw s11, 1980(sp)
    addi sp, sp, -2048
    addi sp, sp, -1232
    lw a3, 0(a0)
    mv s1, a1
    lw a1, 4(a0)
    lw a5, 8(a0)
    sw a3, 44(sp)
    lw a4, 12(a0)
    sw a1, 48(sp)
    sw a5, 52(sp)
    or a1, a1, a3
    or a5, a5, a4
    or a1, a1, a5
    sw a4, 56(sp)
    beqz a1, .l120_0
    lw a0, 16(a0)
    srli s4, a0, 31
    bgez a0, .l120_1
    andi a1, a3, 1
    bnez a1, .l120_1
    addi a1, sp, 48
    addi t0, sp, 60
    li a4, -2
.l120_2:
    mv a5, a1
.l120_3:
    lw a6, 0(a5)
    srli a3, a3, 1
    slli a7, a6, 31
    or a3, a7, a3
    sw a3, -4(a5)
    addi a5, a5, 4
    mv a3, a6
    bne a5, t0, .l120_3
    lw a3, 56(sp)
    srli a3, a3, 1
    sw a3, 56(sp)
    addi a6, a0, 1
    slti s4, a0, -1
    blt a4, a0, .l120_4
    lw a3, 44(sp)
    andi a5, a3, 1
    mv a0, a6
    beqz a5, .l120_2
    j .l120_4
.l120_0:
    li a0, 48
    sb a0, 0(s1)
    li a1, 1
    li a0, 1
    j .l120_5
.l120_1:
    mv a6, a0
.l120_4:
    sw a6, 28(sp)
    sw a2, 20(sp)
    li s8, 0
    li a0, 3
    lui a1, 244141
    addi s2, a1, -1536
    addi s5, sp, 44
    addi s6, sp, 60
.l120_6:
    mv s7, a0
    slli a0, a0, 2
    add a0, s5, a0
    lw s0, 0(a0)
    srli a0, s0, 16
    slli s9, s8, 2
    li a1, 0
    blez s8, .l120_7
    addi s11, sp, 60
    add s10, s11, s9
.l120_8:
    lw a2, 0(s11)
    slli a3, a2, 16
    srli a2, a2, 16
    add a1, a2, a1
    add s3, a3, a0
    sltu a0, s3, a3
    add a1, a1, a0
    mv a0, s3
    mv a2, s2
    li a3, 0
    call __udivdi3
    mul a2, a0, s2
    sub a2, s3, a2
    sw a2, 0(s11)
    addi s11, s11, 4
    bne s11, s10, .l120_8
.l120_7:
    or a2, a0, a1
    beqz a2, .l120_9
    mv a2, s2
    li a3, 0
    call __umoddi3
    addi s8, s8, 1
    add s9, s6, s9
    sw a0, 0(s9)
.l120_9:
    slli a0, s0, 16
    srli a0, a0, 16
    slli s0, s8, 2
    li a1, 0
    blez s8, .l120_10
    addi s10, sp, 60
    add s9, s10, s0
.l120_11:
    lw a2, 0(s10)
    slli a3, a2, 16
    srli a2, a2, 16
    add a1, a2, a1
    add s3, a3, a0
    sltu a0, s3, a3
    add a1, a1, a0
    mv a0, s3
    mv a2, s2
    li a3, 0
    call __udivdi3
    mul a2, a0, s2
    sub a2, s3, a2
    sw a2, 0(s10)
    addi s10, s10, 4
    bne s10, s9, .l120_11
.l120_10:
    or a2, a0, a1
    beqz a2, .l120_12
    mv a2, s2
    li a3, 0
    call __umoddi3
    addi s8, s8, 1
    add s0, s6, s0
    sw a0, 0(s0)
.l120_12:
    addi a0, s7, -1
    bnez s7, .l120_6
    beqz s4, .l120_13
    li a1, -12
    lw a2, 28(sp)
    neg a0, a2
    blt a1, a2, .l120_14
    lui a1, 59605
    addi s7, a1, -1455
    lui a1, 244141
    addi s3, a1, -1536
    lui a1, 56843
    addi s4, a1, 1715
.l120_15:
    mv s11, a0
    blez s8, .l120_16
    li a0, 0
    li a1, 0
    slli s0, s8, 2
    addi s9, sp, 60
    add s10, s9, s0
.l120_17:
    lw a2, 0(s9)
    mulhu a3, a2, s7
    mul a2, a2, s7
    add s5, a2, a0
    sltu s6, s5, a2
    add a1, a3, a1
    add s6, a1, s6
    mv a0, s5
    mv a1, s6
    mv a2, s3
    li a3, 0
    call __udivdi3
    mul a2, a0, s2
    sub a2, s5, a2
    sw a2, 0(s9)
    addi s9, s9, 4
    bne s9, s10, .l120_17
    sltu a2, s5, s3
    seqz a3, s6
    and a2, a3, a2
    bnez a2, .l120_16
    mv a2, s3
    li a3, 0
    call __umoddi3
    addi a1, sp, 60
    add s0, a1, s0
    sw a0, 0(s0)
    beq s6, s4, .l120_18
    sltu a0, s6, s4
    j .l120_19
.l120_18:
    lui a0, 685632
    sltu a0, s5, a0
.l120_19:
    addi s0, s8, 1
    bnez a0, .l120_20
    lui a2, 685632
    mv a0, s5
    mv a1, s6
    mv a3, s4
    call __udivdi3
    addi s8, s8, 2
    slli s0, s0, 2
    addi a1, sp, 60
    add s0, a1, s0
    sw a0, 0(s0)
    j .l120_16
.l120_20:
    mv s8, s0
.l120_16:
    addi a0, s11, -12
    li a1, 23
    blt a1, s11, .l120_15
.l120_14:
    li s0, 1
    beqz a0, .l120_21
    lw s7, 28(sp)
.l120_22:
    addi a0, a0, -1
    slli a1, s0, 2
    add s0, a1, s0
    bnez a0, .l120_22
    bgtz s8, .l120_23
    j .l120_24
.l120_13:
    li a0, 29
    lw a1, 28(sp)
    blt a1, a0, .l120_25
    lui a0, 244141
    addi s3, a0, -1536
    lui a0, 56843
    addi s4, a0, 1715
    li s11, 57
.l120_26:
    mv s0, a1
    blez s8, .l120_27
    li a0, 0
    li a1, 0
    slli s7, s8, 2
    addi s10, sp, 60
    add s9, s10, s7
.l120_28:
    lw a2, 0(s10)
    slli a3, a2, 29
    srli a2, a2, 3
    add a1, a2, a1
    add s5, a3, a0
    sltu s6, s5, a3
    add s6, a1, s6
    mv a0, s5
    mv a1, s6
    mv a2, s3
    li a3, 0
    call __udivdi3
    mul a2, a0, s2
    sub a2, s5, a2
    sw a2, 0(s10)
    addi s10, s10, 4
    bne s10, s9, .l120_28
    sltu a2, s5, s3
    seqz a3, s6
    and a2, a3, a2
    bnez a2, .l120_27
    mv a2, s3
    li a3, 0
    call __umoddi3
    addi a1, sp, 60
    add s7, a1, s7
    sw a0, 0(s7)
    beq s6, s4, .l120_29
    sltu a0, s6, s4
    j .l120_30
.l120_29:
    lui a0, 685632
    sltu a0, s5, a0
.l120_30:
    addi s7, s8, 1
    bnez a0, .l120_31
    lui a2, 685632
    mv a0, s5
    mv a1, s6
    mv a3, s4
    call __udivdi3
    addi s8, s8, 2
    slli s7, s7, 2
    addi a1, sp, 60
    add s7, a1, s7
    sw a0, 0(s7)
    j .l120_27
.l120_31:
    mv s8, s7
.l120_27:
    addi a1, s0, -29
    blt s11, s0, .l120_26
.l120_25:
    blez s8, .l120_32
    li s3, 0
    li s4, 0
    slli a0, s8, 2
    addi s10, sp, 60
    sw a0, 16(sp)
    add a0, s10, a0
    sw a0, 28(sp)
    not a0, a1
    sw a0, 24(sp)
    mv s9, a1
    addi s0, a1, -32
    srai s11, s0, 31
    lui a0, 244141
    addi s7, a0, -1536
.l120_33:
    lw a1, 0(s10)
    sll a0, a1, s9
    bltz s0, .l120_34
    mv a1, a0
    j .l120_35
.l120_34:
    srli a1, a1, 1
    lw a2, 24(sp)
    srl a1, a1, a2
.l120_35:
    and a0, s11, a0
    add s5, a0, s3
    sltu s6, s5, a0
    add a1, a1, s4
    add s6, a1, s6
    mv a0, s5
    mv a1, s6
    mv a2, s7
    li a3, 0
    call __udivdi3
    mv s3, a0
    mul a0, a0, s2
    sub a0, s5, a0
    sw a0, 0(s10)
    addi s10, s10, 4
    mv s4, a1
    lw a0, 28(sp)
    bne s10, a0, .l120_33
    lui a0, 244141
    addi a2, a0, -1536
    sltu a0, s5, a2
    seqz a1, s6
    and a0, a1, a0
    beqz a0, .l120_36
    li s7, 0
    j .l120_37
.l120_21:
    lw s7, 28(sp)
    blez s8, .l120_24
.l120_23:
    li s3, 0
    li s4, 0
    slli s9, s8, 2
    addi s11, sp, 60
    add s10, s11, s9
    lui a0, 244141
    addi s7, a0, -1536
.l120_38:
    lw a0, 0(s11)
    mulhu a1, a0, s0
    mul a0, a0, s0
    add s5, a0, s3
    sltu s6, s5, a0
    add a1, a1, s4
    add s6, a1, s6
    mv a0, s5
    mv a1, s6
    mv a2, s7
    li a3, 0
    call __udivdi3
    mv s3, a0
    mul a0, a0, s2
    sub a0, s5, a0
    sw a0, 0(s11)
    addi s11, s11, 4
    mv s4, a1
    bne s11, s10, .l120_38
    lui a0, 244141
    addi a2, a0, -1536
    sltu a0, s5, a2
    seqz a1, s6
    and a0, a1, a0
    lw s7, 28(sp)
    bnez a0, .l120_37
    mv a0, s3
    mv a1, s4
    li a3, 0
    call __umoddi3
    addi a1, sp, 60
    add a2, a1, s9
    lui a1, 56843
    addi a1, a1, 1715
    sw a0, 0(a2)
    beq s6, a1, .l120_39
    sltu a0, a1, s6
    j .l120_40
.l120_32:
    li s7, 0
.l120_24:
    li a0, 0
    lw a2, 20(sp)
.l120_41:
    add a1, a0, s7
.l120_5:
    sw a1, 0(a2)
    addi sp, sp, 2032
    addi sp, sp, 1248
    lw ra, 2028(sp)
    lw s0, 2024(sp)
    lw s1, 2020(sp)
    lw s2, 2016(sp)
    lw s3, 2012(sp)
    lw s4, 2008(sp)
    lw s5, 2004(sp)
    lw s6, 2000(sp)
    lw s7, 1996(sp)
    lw s8, 1992(sp)
    lw s9, 1988(sp)
    lw s10, 1984(sp)
    lw s11, 1980(sp)
    addi sp, sp, 2032
    ret
.l120_36:
    mv a0, s3
    mv a1, s4
    li a3, 0
    call __umoddi3
    addi a1, sp, 60
    lw a2, 16(sp)
    add a2, a1, a2
    lui a1, 56843
    addi a1, a1, 1715
    sw a0, 0(a2)
    beq s6, a1, .l120_42
    sltu a0, s6, a1
    j .l120_43
.l120_39:
    lui a0, 685632
    addi a0, a0, -1
    sltu a0, a0, s5
.l120_40:
    addi s2, s8, 1
    bnez a0, .l120_44
    j .l120_45
.l120_42:
    lui a0, 685632
    sltu a0, s5, a0
.l120_43:
    li s7, 0
    addi s2, s8, 1
    bnez a0, .l120_45
.l120_44:
    lui a0, 244141
    addi a2, a0, -1536
    mv a0, s3
    mv a1, s4
    li a3, 0
    call __udivdi3
    slli s2, s2, 2
    addi s8, s8, 2
    addi a1, sp, 60
    add a1, a1, s2
    sw a0, 0(a1)
.l120_37:
    mv s2, s8
.l120_45:
    li a0, 0
    addi a1, sp, 43
    addi s0, sp, 34
    addi a3, sp, 60
    lui a4, 838861
    addi a4, a4, -819
    li a5, 10
    addi a6, sp, 35
    li a7, 48
    li t0, 8
    li t1, 1
    lw a2, 20(sp)
.l120_46:
    mv t2, s2
    addi s2, s2, -1
    slli t3, s2, 2
    add t3, a3, t3
    lw t4, 0(t3)
    mv t3, a1
.l120_47:
    mulhu t5, t4, a4
    srli t5, t5, 3
    mul t6, t5, a5
    sub t4, t4, t6
    ori t4, t4, 48
    sb t4, 0(t3)
    addi t3, t3, -1
    mv t4, t5
    bne t3, s0, .l120_47
    beqz a0, .l120_48
    li t4, 0
.l120_49:
    add t3, a6, t4
    sub t4, a0, t4
    addi t4, t4, 9
    mv t5, a0
.l120_50:
    lbu t6, 0(t3)
    addi a0, t5, 1
    add t5, s1, t5
    sb t6, 0(t5)
    addi t3, t3, 1
    mv t5, a0
    bne a0, t4, .l120_50
.l120_51:
    blt t1, t2, .l120_46
    j .l120_41
.l120_48:
    li t3, 0
.l120_52:
    mv t4, t3
    add t3, a6, t3
    lbu t3, 0(t3)
    bne t3, a7, .l120_49
    addi t3, t4, 1
    bltu t4, t0, .l120_52
    j .l120_51

__lasm_float:
    addi sp, sp, -2032
    sw ra, 2028(sp)
    sw s0, 2024(sp)
    sw s1, 2020(sp)
    sw s2, 2016(sp)
    sw s3, 2012(sp)
    sw s4, 2008(sp)
    sw s5, 2004(sp)
    sw s6, 2000(sp)
    sw s7, 1996(sp)
    sw s8, 1992(sp)
    sw s9, 1988(sp)
    sw s10, 1984(sp)
    lui a6, 2
    addi a6, a6, 1552
    sub sp, sp, a6
    mv a6, a1
    lw a1, 20(a1)
    mv s4, a5
    mv s3, a4
    mv s1, a3
    mv s6, a2
    mv s0, a0
    beqz a1, .l121_0
    lui a0, %hi(.l121_1)
    addi s2, a0, %lo(.l121_1)
    j .l121_2
.l121_0:
    andi a0, s1, 2
    bnez a0, .l121_3
    andi a0, s1, 4
    beqz a0, .l121_4
    lui a0, %hi(.l121_5)
    addi s2, a0, %lo(.l121_5)
    j .l121_2
.l121_3:
    lui a0, %hi(.l121_6)
    addi s2, a0, %lo(.l121_6)
    j .l121_2
.l121_4:
    lui a0, %hi(.l121_7)
    addi s2, a0, %lo(.l121_7)
.l121_2:
    lw a1, 24(a6)
    beqz a1, .l121_8
    li a2, 1
    andi a0, s1, 32
    beq a1, a2, .l121_9
    lui a1, %hi(.l121_10)
    addi a1, a1, %lo(.l121_10)
    lui a2, %hi(.l121_11)
    addi a5, a2, %lo(.l121_11)
    bnez a0, .l121_12
    j .l121_13
.l121_8:
    bgez s4, .l121_14
    li s4, 6
.l121_14:
    addi a1, sp, 28
    addi a2, sp, 16
    mv a0, a6
    call __lasm_digits
    lbu a1, 28(sp)
    mv s5, a0
    li a2, 103
    andi a0, s1, 8
    bne s6, a2, .l121_15
    seqz a2, s4
    add a2, s4, a2
    bge a2, s5, .l121_16
    addi a3, sp, 28
    add a3, a3, a2
    lbu a4, 0(a3)
    li a5, 53
    bne a4, a5, .l121_17
    lbu a3, -1(a3)
    addi a4, a2, 1
    andi a3, a3, 1
    bgeu a4, s5, .l121_18
    bnez a3, .l121_18
    addi a3, sp, 29
    li a4, 48
    mv a5, a2
.l121_19:
    add a6, a3, a5
    lbu a6, 0(a6)
    addi a7, a5, 2
    bge a7, s5, .l121_20
    addi a5, a5, 1
    beq a6, a4, .l121_19
.l121_20:
    addi a3, a6, -48
    snez a3, a3
    j .l121_18
.l121_9:
    lui a1, %hi(.l121_21)
    addi a1, a1, %lo(.l121_21)
    lui a2, %hi(.l121_22)
    addi a5, a2, %lo(.l121_22)
    beqz a0, .l121_13
.l121_12:
    mv a5, a1
.l121_13:
    li a6, 3
    mv a0, s0
    mv a1, s1
    mv a2, s3
    mv a3, s2
    li a4, 0
    lui a7, 2
    addi a7, a7, 1552
    add sp, sp, a7
    lw ra, 2028(sp)
    lw s0, 2024(sp)
    lw s1, 2020(sp)
    lw s2, 2016(sp)
    lw s3, 2012(sp)
    lw s4, 2008(sp)
    lw s5, 2004(sp)
    lw s6, 2000(sp)
    lw s7, 1996(sp)
    lw s8, 1992(sp)
    lw s9, 1988(sp)
    lw s10, 1984(sp)
    addi sp, sp, 2032
    tail __lasm_field
.l121_15:
    lw s7, 16(sp)
    li a3, 101
    beq s6, a3, .l121_23
    li a2, 48
    bne a1, a2, .l121_23
    li s6, 0
    j .l121_24
.l121_23:
    addi a2, s4, 1
    mv a4, a2
    beq s6, a3, .l121_25
    add a4, s7, s4
.l121_25:
    mv a3, a4
    blt a4, s5, .l121_26
    mv a3, s5
.l121_26:
    bge a4, s5, .l121_27
    bltz a3, .l121_28
    addi a4, sp, 28
    add a4, a4, a3
    lbu a5, 0(a4)
    li a6, 53
    bne a5, a6, .l121_29
    beqz a3, .l121_30
    lbu a4, -1(a4)
    andi a4, a4, 1
    j .l121_31
.l121_27:
    mv a3, s5
    j .l121_32
.l121_17:
    sltiu a3, a4, 54
    xori a3, a3, 1
.l121_18:
    mv s5, a2
    beqz a3, .l121_16
    addi a3, sp, 28
    add a3, a2, a3
    addi a3, a3, -1
    li a4, 57
    li a5, 48
    mv a6, a2
.l121_33:
    lbu a7, 0(a3)
    bne a7, a4, .l121_34
    addi a6, a6, -1
    sb a5, 0(a3)
    addi a3, a3, -1
    bnez a6, .l121_33
    li a3, 49
    sb a3, 28(sp)
    blez a2, .l121_35
    addi a3, sp, 29
    add a4, a3, a2
    li a5, 48
.l121_36:
    sb a5, 0(a3)
    addi a3, a3, 1
    bne a3, a4, .l121_36
.l121_35:
    lw a3, 16(sp)
    addi s5, a2, 1
    addi a3, a3, 1
    sw a3, 16(sp)
    j .l121_16
.l121_34:
    addi a7, a7, 1
    sb a7, 0(a3)
    mv s5, a2
.l121_16:
    blt s5, a2, .l121_37
    mv s5, a2
.l121_37:
    bnez a0, .l121_38
    li a3, 2
    blt s5, a3, .l121_38
    addi a4, sp, 27
    li a5, 48
.l121_39:
    add a6, a4, s5
    lbu a6, 0(a6)
    bne a6, a5, .l121_38
    addi s5, s5, -1
    addi a6, s5, 1
    bltu a3, a6, .l121_39
    li s5, 1
.l121_38:
    mv a3, s5
    beqz a0, .l121_40
    mv a3, a2
.l121_40:
    lw s7, 16(sp)
    li a4, -3
    addi s4, a3, -1
    blt s7, a4, .l121_41
    blt a2, s7, .l121_41
    li s6, 0
    slt a1, s7, a3
    sub a2, a3, s7
    neg a1, a1
    and s4, a1, a2
    j .l121_24
.l121_28:
    li a3, 0
    li a4, 48
    sb a4, 28(sp)
    j .l121_32
.l121_29:
    sltiu a4, a5, 54
    xori a4, a4, 1
    j .l121_42
.l121_30:
    li a4, 0
.l121_31:
    addi a5, a3, 1
    bge a5, s5, .l121_42
    bnez a4, .l121_42
    addi a4, sp, 29
    li a5, 48
    mv a6, a3
.l121_43:
    add a7, a4, a6
    lbu a7, 0(a7)
    addi t0, a6, 2
    bge t0, s5, .l121_44
    addi a6, a6, 1
    beq a7, a5, .l121_43
.l121_44:
    addi a4, a7, -48
    snez a4, a4
.l121_42:
    beqz a4, .l121_32
    beqz a3, .l121_45
    addi a4, sp, 28
    add a4, a3, a4
    addi a4, a4, -1
    li a5, 57
    li a6, 48
    mv a7, a3
.l121_46:
    lbu t0, 0(a4)
    bne t0, a5, .l121_47
    addi a7, a7, -1
    sb a6, 0(a4)
    addi a4, a4, -1
    bnez a7, .l121_46
    li a4, 49
    sb a4, 28(sp)
    beqz a3, .l121_48
    mv a5, a3
    bgtz a3, .l121_49
    li a5, 1
.l121_49:
    addi a4, sp, 29
    add a5, a4, a5
    li a6, 48
.l121_50:
    sb a6, 0(a4)
    addi a4, a4, 1
    bne a4, a5, .l121_50
    j .l121_48
.l121_45:
    li a4, 49
    sb a4, 28(sp)
.l121_48:
    addi s7, s7, 1
    addi a3, a3, 1
    j .l121_32
.l121_47:
    addi t0, t0, 1
    sb t0, 0(a4)
.l121_32:
    li a4, 101
    bne s6, a4, .l121_51
    blt a3, a2, .l121_52
    mv a3, a2
.l121_52:
    mv s5, a3
.l121_41:
    addi a1, a1, -48
    seqz a1, a1
    addi s7, s7, -1
    addi a1, a1, -1
    and a1, a1, s7
    srai a2, a1, 31
    xor a3, a1, a2
    sub a2, a3, a2
    andi a3, s1, 32
    xori a3, a3, 101
    sb a3, 20(sp)
    srli a1, a1, 30
    andi a1, a1, 2
    addi a1, a1, 43
    sb a1, 21(sp)
    li a3, -1
    addi a1, sp, 9
    lui a4, 838861
    addi a4, a4, -819
    li a5, 10
    li a6, -19
.l121_53:
    mv a7, a2
    mulhu a2, a2, a4
    srli a2, a2, 3
    mul t0, a2, a5
    sub t0, a7, t0
    ori t0, t0, 48
    sb t0, 1(a1)
    addi a3, a3, 1
    addi a1, a1, 1
    beqz a3, .l121_53
    addi a7, a7, -10
    bltu a7, a6, .l121_53
    addi a3, a3, 3
    li s6, 2
    addi a2, sp, 20
.l121_54:
    lbu a4, 0(a1)
    add a5, a2, s6
    addi s6, s6, 1
    sb a4, 0(a5)
    addi a1, a1, -1
    bne s6, a3, .l121_54
    li s7, 1
    j .l121_24
.l121_51:
    li s6, 0
    mv s5, a3
.l121_24:
    or s8, s4, a0
    snez s9, s8
    mv s10, s7
    bgtz s7, .l121_55
    li s10, 1
.l121_55:
    mv a0, s2
    call strlen
    add a1, s6, s4
    add a1, a1, s9
    add a0, s10, a0
    andi s9, s1, 17
    sub a0, s3, a0
    sub s3, a0, a1
    bnez s9, .l121_56
    li a1, 32
    mv a0, s0
    mv a2, s3
    call __lasm_repeat
.l121_56:
    mv a0, s2
    call strlen
    mv a2, a0
    mv a0, s0
    mv a1, s2
    call __lasm_put
    li a0, 16
    bne s9, a0, .l121_57
    li a1, 48
    mv a0, s0
    mv a2, s3
    call __lasm_repeat
.l121_57:
    blez s7, .l121_58
    mv s2, s5
    blt s5, s7, .l121_59
    mv s2, s7
.l121_59:
    addi a1, sp, 28
    mv a0, s0
    mv a2, s2
    call __lasm_put
    sub a2, s7, s2
    li a1, 48
    mv a0, s0
    call __lasm_repeat
    beqz s8, .l121_60
.l121_61:
    lui a0, %hi(.l121_62)
    addi a1, a0, %lo(.l121_62)
    li a2, 1
    mv a0, s0
    call __lasm_put
.l121_60:
    neg a0, s7
    srai a1, s7, 31
    and s2, a1, a0
    blt s2, s4, .l121_63
    mv s2, s4
.l121_63:
    li a1, 48
    mv a0, s0
    mv a2, s2
    call __lasm_repeat
    sgtz a0, s7
    neg a0, a0
    and a1, a0, s7
    slt a0, a1, s5
    sub a2, s5, a1
    neg a0, a0
    and s5, a0, a2
    sub s2, s4, s2
    blt s5, s2, .l121_64
    mv s5, s2
.l121_64:
    addi a0, sp, 28
    add a1, a0, a1
    mv a0, s0
    mv a2, s5
    call __lasm_put
    sub a2, s2, s5
    li a1, 48
    mv a0, s0
    call __lasm_repeat
    addi a1, sp, 20
    mv a0, s0
    mv a2, s6
    call __lasm_put
    andi s1, s1, 1
    beqz s1, .l121_65
    li a1, 32
    mv a0, s0
    mv a2, s3
    call __lasm_repeat
.l121_65:
    lui a0, 2
    addi a0, a0, 1552
    add sp, sp, a0
    lw ra, 2028(sp)
    lw s0, 2024(sp)
    lw s1, 2020(sp)
    lw s2, 2016(sp)
    lw s3, 2012(sp)
    lw s4, 2008(sp)
    lw s5, 2004(sp)
    lw s6, 2000(sp)
    lw s7, 1996(sp)
    lw s8, 1992(sp)
    lw s9, 1988(sp)
    lw s10, 1984(sp)
    addi sp, sp, 2032
    ret
.l121_58:
    lui a0, %hi(.l121_66)
    addi a1, a0, %lo(.l121_66)
    li a2, 1
    mv a0, s0
    call __lasm_put
    bnez s8, .l121_61
    j .l121_60
    .section .rodata
.l121_1:
    .asciz "-"
.l121_5:
    .asciz " "
.l121_6:
    .asciz "+"
.l121_7:
    .zero 1
.l121_10:
    .asciz "NAN"
.l121_11:
    .asciz "nan"
.l121_21:
    .asciz "INF"
.l121_22:
    .asciz "inf"
.l121_62:
    .asciz "."
.l121_66:
    .asciz "0"
    .balign 4

__lasm_hexfloat:
    addi sp, sp, -128
    sw ra, 124(sp)
    sw s0, 120(sp)
    sw s1, 116(sp)
    sw s2, 112(sp)
    sw s3, 108(sp)
    sw s4, 104(sp)
    sw s5, 100(sp)
    sw s6, 96(sp)
    sw s7, 92(sp)
    mv s1, a2
    andi a2, a2, 32
    mv s0, a0
    beqz a2, .l122_0
    lui a0, %hi(.l122_1)
    addi a0, a0, %lo(.l122_1)
    j .l122_2
.l122_0:
    lui a0, %hi(.l122_3)
    addi a0, a0, %lo(.l122_3)
.l122_2:
    lw a5, 20(a1)
    andi a6, s1, 6
    or a6, a5, a6
    sw zero, 48(sp)
    beqz a6, .l122_4
    andi a7, s1, 2
    li a6, 32
    beqz a7, .l122_5
    li a6, 43
.l122_5:
    beqz a5, .l122_6
    li a6, 45
.l122_6:
    sb a6, 48(sp)
    li a5, 1
    j .l122_7
.l122_4:
    li a5, 0
.l122_7:
    addi a6, sp, 48
    or a5, a5, a6
    li a6, 48
    lw a7, 8(a1)
    lw t0, 12(a1)
    sb a6, 0(a5)
    xori a6, a2, 120
    sb a6, 1(a5)
    or a5, t0, a7
    li a6, 52
    beqz a5, .l122_8
    li a6, 112
.l122_8:
    srli a5, a6, 3
    andi a5, a5, 12
    add a5, a1, a5
    lw a5, 0(a5)
    li t0, 0
    srl t1, a5, a6
    andi a7, t1, 15
    addi a5, a1, 16
    mv t2, a1
.l122_9:
    lw t3, 0(t2)
    snez t3, t3
    addi t2, t2, 4
    or t0, t0, t3
    bne t2, a5, .l122_9
    srli a5, a6, 2
    addi t2, a6, -4
    addi t3, sp, 19
    add t4, t3, a5
.l122_10:
    srai t5, t2, 31
    srli t5, t5, 27
    add t5, t2, t5
    srai t5, t5, 5
    slli t5, t5, 2
    add t5, a1, t5
    lw t5, 0(t5)
    andi t6, t2, 28
    srl t5, t5, t6
    andi t5, t5, 15
    sb t5, 0(t3)
    addi t3, t3, 1
    addi t2, t2, -4
    bne t3, t4, .l122_10
    bltz a4, .l122_11
    bge a4, a5, .l122_12
    addi t2, sp, 19
    add t2, t2, a4
    beqz a4, .l122_13
    lbu t1, -1(t2)
.l122_13:
    andi t1, t1, 1
    lbu t2, 0(t2)
    addi t4, a4, 1
    bgeu t4, a5, .l122_14
    li t3, 0
    addi t5, sp, 19
    add t4, t5, t4
    add a5, t5, a5
.l122_15:
    lbu t5, 0(t4)
    addi t4, t4, 1
    or t3, t3, t5
    bne t4, a5, .l122_15
    snez a5, t3
    j .l122_16
.l122_11:
    addi t1, sp, 18
.l122_17:
    beqz a5, .l122_12
    add t2, t1, a5
    lbu t3, 0(t2)
    addi t2, a5, -1
    mv a5, t2
    beqz t3, .l122_17
    addi a5, t2, 1
.l122_12:
    beqz t0, .l122_18
.l122_19:
    lw a1, 16(a1)
    add a6, a1, a6
    j .l122_20
.l122_14:
    li a5, 0
.l122_16:
    li t3, 8
    bltu t3, t2, .l122_21
    bne t2, t3, .l122_22
    snez t1, t1
    or a5, a5, t1
    beqz a5, .l122_22
.l122_21:
    beqz a4, .l122_23
    addi t1, sp, 18
    li t2, 15
    mv a5, a4
.l122_24:
    add t3, t1, a5
    lbu t4, 0(t3)
    bne t4, t2, .l122_25
    addi a5, a5, -1
    sb zero, 0(t3)
    bnez a5, .l122_24
.l122_23:
    addi a7, a7, 1
    j .l122_22
.l122_25:
    addi t4, t4, 1
    addi t1, sp, 19
    add a5, t1, a5
    sb t4, -1(a5)
.l122_22:
    mv a5, a4
    bnez t0, .l122_19
.l122_18:
    li a6, 0
.l122_20:
    addi a1, a7, -16
    seqz t0, a1
    li t1, 16
    li a1, 1
    bne a7, t1, .l122_26
    li a7, 1
    j .l122_27
.l122_26:
    andi a7, a7, 15
.l122_27:
    add a7, a0, a7
    lbu t1, 0(a7)
    slli a7, t0, 2
    sb t1, 52(sp)
    bgtz a4, .l122_28
    andi t0, s1, 8
    or t0, a5, t0
    beqz t0, .l122_29
.l122_28:
    li a1, 46
    sb a1, 53(sp)
    li a1, 2
.l122_29:
    add a6, a6, a7
    blez a5, .l122_30
    add a7, a5, a1
    addi t0, sp, 19
    addi t1, sp, 52
.l122_31:
    lbu t2, 0(t0)
    add t2, a0, t2
    lbu t2, 0(t2)
    addi s2, a1, 1
    add a1, t1, a1
    sb t2, 0(a1)
    addi t0, t0, 1
    mv a1, s2
    bne s2, a7, .l122_31
    j .l122_32
.l122_30:
    mv s2, a1
.l122_32:
    srai a0, a6, 31
    xor a1, a6, a0
    sub a7, a1, a0
    xori a0, a2, 112
    sb a0, 11(sp)
    srli a0, a6, 30
    andi a0, a0, 2
    addi a0, a0, 43
    sb a0, 12(sp)
    li a1, -1
    addi a0, sp, 4
    lui a2, 838861
    addi a2, a2, -819
    li a6, 10
    li t0, 9
.l122_33:
    mv t1, a7
    mulhu a7, a7, a2
    srli a7, a7, 3
    mul t2, a7, a6
    sub t2, t1, t2
    ori t2, t2, 48
    sb t2, 1(a0)
    addi a0, a0, 1
    addi a1, a1, 1
    bltu t0, t1, .l122_33
    mv a2, a5
    blt a4, a5, .l122_34
    mv a2, a4
.l122_34:
    add a2, s2, a2
    add a3, a5, a3
    sub a2, a2, a3
    addi s4, a2, 2
    addi a1, a1, 3
    li s3, 2
    addi a2, sp, 11
.l122_35:
    lbu a3, 0(a0)
    add a6, a2, s3
    addi s3, s3, 1
    sb a3, 0(a6)
    addi a0, a0, -1
    addi s4, s4, 1
    bne s3, a1, .l122_35
    slt a0, a5, a4
    sub s5, a4, a5
    neg s7, a0
    addi a0, sp, 48
    call strlen
    neg a1, s4
    andi s6, s1, 17
    sub s4, a1, a0
    bnez s6, .l122_36
    li a1, 32
    mv a0, s0
    mv a2, s4
    call __lasm_repeat
.l122_36:
    and s5, s7, s5
    addi a0, sp, 48
    call strlen
    mv a2, a0
    addi a1, sp, 48
    mv a0, s0
    call __lasm_put
    li a0, 16
    bne s6, a0, .l122_37
    li a1, 48
    mv a0, s0
    mv a2, s4
    call __lasm_repeat
.l122_37:
    addi a1, sp, 52
    mv a0, s0
    mv a2, s2
    call __lasm_put
    li a1, 48
    mv a0, s0
    mv a2, s5
    call __lasm_repeat
    addi a1, sp, 11
    mv a0, s0
    mv a2, s3
    call __lasm_put
    andi s1, s1, 1
    beqz s1, .l122_38
    li a1, 32
    mv a0, s0
    mv a2, s4
    call __lasm_repeat
.l122_38:
    lw ra, 124(sp)
    lw s0, 120(sp)
    lw s1, 116(sp)
    lw s2, 112(sp)
    lw s3, 108(sp)
    lw s4, 104(sp)
    lw s5, 100(sp)
    lw s6, 96(sp)
    lw s7, 92(sp)
    addi sp, sp, 128
    ret
    .section .rodata
.l122_1:
    .asciz "0123456789ABCDEF"
.l122_3:
    .asciz "0123456789abcdef"
    .balign 4

__lasm_wide_text:
    addi sp, sp, -48
    sw ra, 44(sp)
    sw s0, 40(sp)
    sw s1, 36(sp)
    sw s2, 32(sp)
    sw s3, 28(sp)
    sw s4, 24(sp)
    sw s5, 20(sp)
    sw s6, 16(sp)
    sw s7, 12(sp)
    sw s8, 8(sp)
    mv s2, a4
    mv s1, a2
    mv s3, a1
    mv s0, a0
    beqz a3, .l123_0
    mv s4, a3
    li s5, 0
    li s8, 0
    mv s7, s2
.l123_1:
    lw a1, 0(s7)
    beqz a1, .l123_2
    addi a0, sp, 4
    li a2, 0
    call wcrtomb
    bltz a0, .l123_3
    lw a1, 20(s0)
    beqz a1, .l123_4
    li a0, 1
.l123_4:
    add s6, a0, s8
    bltz s4, .l123_5
    blt s4, s6, .l123_2
.l123_5:
    addi s5, s5, 1
    addi s7, s7, 4
    mv s8, s6
    bltz s4, .l123_1
    mv s8, s6
    blt s6, s4, .l123_1
    j .l123_6
.l123_0:
    li s6, 0
    li s5, 0
    j .l123_6
.l123_2:
    mv s6, s8
.l123_6:
    andi s3, s3, 1
    bnez s3, .l123_7
    sub a2, s1, s6
    li a1, 32
    mv a0, s0
    call __lasm_repeat
.l123_7:
    beqz s5, .l123_8
.l123_9:
    lw a1, 0(s2)
    addi a0, sp, 4
    li a2, 0
    call wcrtomb
    mv a2, a0
    addi a1, sp, 4
    mv a0, s0
    call __lasm_put
    addi s5, s5, -1
    addi s2, s2, 4
    bnez s5, .l123_9
.l123_8:
    beqz s3, .l123_10
    sub a2, s1, s6
    li a1, 32
    mv a0, s0
    call __lasm_repeat
    j .l123_10
.l123_3:
    li a0, 1
    sw a0, 24(s0)
.l123_10:
    lw ra, 44(sp)
    lw s0, 40(sp)
    lw s1, 36(sp)
    lw s2, 32(sp)
    lw s3, 28(sp)
    lw s4, 24(sp)
    lw s5, 20(sp)
    lw s6, 16(sp)
    lw s7, 12(sp)
    lw s8, 8(sp)
    addi sp, sp, 48
    ret

__lasm_print:
    addi sp, sp, -240
    sw ra, 236(sp)
    sw s0, 232(sp)
    sw s1, 228(sp)
    sw s2, 224(sp)
    sw s3, 220(sp)
    sw s4, 216(sp)
    sw s5, 212(sp)
    sw s6, 208(sp)
    sw s7, 204(sp)
    sw s8, 200(sp)
    sw s9, 196(sp)
    sw s10, 192(sp)
    sw s11, 188(sp)
    sw a2, 56(sp)
    mv s8, a1
    sw a0, 64(sp)
    li s2, 42
    li s6, 32
    li s1, 107
    li s0, 76
    li s3, 108
    li a2, 37
    lui a0, %hi(.l124_0)
    addi a0, a0, %lo(.l124_0)
    sw a0, 12(sp)
    lui a0, 8
    addi a0, a0, -1
    sw a0, 28(sp)
    lui a0, 1048572
    addi a0, a0, -111
    sw a0, 24(sp)
    lui a0, %hi(.l124_1)
    addi a0, a0, %lo(.l124_1)
    sw a0, 20(sp)
    lui a0, 838861
    addi a0, a0, -819
    sw a0, 32(sp)
    lui a0, 9
    addi a0, a0, 193
    sw a0, 44(sp)
    lui a0, %hi(.l124_2)
    addi a0, a0, %lo(.l124_2)
    sw a0, 4(sp)
    lui a0, %hi(.l124_3)
    addi a0, a0, %lo(.l124_3)
    sw a0, 8(sp)
    lui a0, 16
    addi a0, a0, -1
    sw a0, 36(sp)
    lui a0, %hi(.l124_4)
    addi a0, a0, %lo(.l124_4)
    sw a0, 16(sp)
    lui a0, %hi(.l124_5)
    addi a0, a0, %lo(.l124_5)
    sw a0, 40(sp)
    li s4, 115
    li s11, 116
.l124_6:
    li s10, 0
    addi s7, s8, 2
    mv s9, s8
.l124_7:
    lbu a0, 0(s9)
    beqz a0, .l124_8
    beq a0, a2, .l124_8
    addi s9, s9, 1
    addi s10, s10, 1
    addi s7, s7, 1
    j .l124_7
.l124_8:
    lw a0, 64(sp)
    mv a1, s8
    mv a2, s10
    call __lasm_put
    lbu a0, 0(s9)
    beqz a0, .l124_9
    li t0, 37
    li s5, 0
    li a2, 35
    li a7, 10
    li a5, 104
    li a6, 106
    li a3, 48
    li t2, 113
    li t3, 122
    li a4, 45
    li t1, 43
.l124_10:
    lbu a1, -1(s7)
    bge s2, a1, .l124_11
    beq a1, a3, .l124_12
    li a0, 1
    beq a1, a4, .l124_13
    bne a1, t1, .l124_14
    li a0, 2
    j .l124_13
.l124_11:
    beq a1, s6, .l124_15
    bne a1, a2, .l124_16
    li a0, 8
    j .l124_13
.l124_15:
    li a0, 4
    j .l124_13
.l124_12:
    li a0, 16
.l124_13:
    or s5, a0, s5
    addi s7, s7, 1
    j .l124_10
.l124_16:
    bne a1, s2, .l124_14
    li t1, 48
    lw a2, 56(sp)
    lw a0, 0(a2)
    addi a1, a0, 4
    sw a1, 0(a2)
    lw a0, 0(a0)
    srai a2, a0, 31
    xor a3, a0, a2
    lbu a1, 0(s7)
    sub s6, a3, a2
    srli a0, a0, 31
    or s5, a0, s5
    j .l124_17
.l124_14:
    li t1, 48
    li s6, 0
    addi s7, s7, -1
.l124_17:
    addi a0, a1, -48
    li a2, 9
    bltu a2, a0, .l124_18
.l124_19:
    mul a0, s6, a7
    add a2, a0, a1
    lbu a1, 1(s7)
    addi a0, s7, 1
    addi a3, a1, -48
    addi s6, a2, -48
    mv s7, a0
    bltu a3, a7, .l124_19
    j .l124_20
.l124_18:
    mv a0, s7
.l124_20:
    li s7, -1
    li a2, 46
    bne a1, a2, .l124_21
    lbu a1, 1(a0)
    bne a1, s2, .l124_22
    lw a3, 56(sp)
    lw a1, 0(a3)
    addi a2, a1, 4
    sw a2, 0(a3)
    lw s7, 0(a1)
    lbu a1, 2(a0)
    addi a2, a0, 2
    j .l124_23
.l124_22:
    li s7, 0
    addi a2, a0, 1
.l124_23:
    addi a0, a1, -48
    li a3, 9
    bltu a3, a0, .l124_24
.l124_25:
    mul a0, s7, a7
    add a3, a0, a1
    lbu a1, 1(a2)
    addi a0, a2, 1
    addi a4, a1, -48
    addi s7, a3, -48
    mv a2, a0
    bltu a4, a7, .l124_25
    j .l124_21
.l124_24:
    mv a0, a2
.l124_21:
    li a4, 0
    li a3, 4
.l124_26:
    andi a2, a1, 255
    bge s1, a2, .l124_27
    blt s4, a2, .l124_28
    beq a2, s3, .l124_29
    beq a2, t2, .l124_30
    j .l124_31
.l124_27:
    beq a2, s0, .l124_32
    beq a2, a5, .l124_33
    bne a2, a6, .l124_31
.l124_30:
    addi a1, a2, -108
    seqz a1, a1
    or a4, a4, a1
    li a3, 8
    beq a2, s3, .l124_34
    j .l124_35
.l124_28:
    beq a2, s11, .l124_36
    bne a2, t3, .l124_31
.l124_36:
    li a3, 4
    j .l124_35
.l124_29:
    li a1, 4
    beq a3, a1, .l124_37
    li a1, 8
.l124_37:
    li a4, 1
    mv a3, a1
.l124_34:
    lbu a1, 1(a0)
    bne a1, s3, .l124_38
    li a3, 8
.l124_38:
    bne a1, s3, .l124_35
    addi a0, a0, 1
    j .l124_35
.l124_33:
    srli a1, a3, 31
    add a1, a3, a1
    srai a3, a1, 1
    j .l124_35
.l124_32:
    li a3, 16
.l124_35:
    lbu a1, 1(a0)
    addi a0, a0, 1
    j .l124_26
.l124_31:
    sb zero, 134(sp)
    addi a2, a2, -65
    sh zero, 132(sp)
    li a6, 6
    bltu a6, a2, .l124_39
    srl a2, t2, a2
    andi a2, a2, 1
    beqz a2, .l124_39
    ori s5, s5, 32
    addi a1, a1, 32
.l124_39:
    andi a2, a1, 239
    li a6, 67
    bne a2, a6, .l124_40
    li a4, 1
.l124_40:
    addi a2, a2, -67
    seqz a2, a2
    slli a2, a2, 5
    or a1, a1, a2
    andi a2, a1, 255
    addi a6, a0, 1
    sw a6, 60(sp)
    blt a5, a2, .l124_41
    li a5, 98
    bge a5, a2, .l124_42
    addi a5, a2, -101
    li a6, 3
    bltu a5, a6, .l124_43
    li a5, 99
    beq a2, a5, .l124_44
    li a4, 100
    beq a2, a4, .l124_45
    j .l124_46
.l124_41:
    addi a5, a2, -105
    li a6, 15
    bltu a6, a5, .l124_46
    lw a6, 44(sp)
    srl a6, a6, a5
    andi a6, a6, 1
    beqz a6, .l124_47
.l124_45:
    li a0, 112
    bne a2, a0, .l124_48
    lw a5, 56(sp)
    lw a0, 0(a5)
    addi a4, a0, 4
    sw a4, 0(a5)
    lw a0, 0(a0)
    beqz a0, .l124_49
    lw a4, 36(sp)
    li a5, 2
    beq a3, a5, .l124_50
    li a4, 255
.l124_50:
    li s8, 0
    ori s5, s5, 8
    slti a3, a3, 4
    addi a3, a3, -1
    or a3, a3, a4
    and a0, a3, a0
    j .l124_51
.l124_42:
    li a4, 96
    blt a4, a2, .l124_52
    beq a2, t0, .l124_53
    li a4, 88
    beq a2, a4, .l124_45
    bnez a2, .l124_46
    j .l124_9
.l124_48:
    lw a5, 56(sp)
    lw a0, 0(a5)
    li a4, 8
    blt a3, a4, .l124_54
    addi a0, a0, 7
    andi a0, a0, -8
    addi a4, a0, 8
    sw a4, 0(a5)
    lw a4, 4(a0)
    lw a0, 0(a0)
    j .l124_55
.l124_47:
    li a1, 5
    beq a5, a1, .l124_56
    bne a5, a7, .l124_46
    lw a2, 56(sp)
    lw a0, 0(a2)
    addi a1, a0, 4
    sw a1, 0(a2)
    lw s8, 0(a0)
    beqz a4, .l124_57
    beqz s8, .l124_57
    lw a0, 64(sp)
    mv a1, s5
    mv a2, s6
    mv a3, s7
    mv a4, s8
    j .l124_58
.l124_52:
    li a4, 97
    beq a2, a4, .l124_43
    li a4, 98
    beq a2, a4, .l124_45
.l124_46:
    add s8, s8, s10
    sub a2, a0, s8
    addi a2, a2, 1
    lw a0, 64(sp)
    mv a1, s9
    j .l124_59
.l124_43:
    lw a4, 56(sp)
    lw a0, 0(a4)
    li a1, 16
    bne a3, a1, .l124_60
    addi a1, a0, 4
    sw a1, 0(a4)
    lw a1, 0(a0)
    lw a0, 12(a1)
    lw a4, 8(a1)
    lw a6, 4(a1)
    lw a5, 0(a1)
    sw a0, 172(sp)
    sw a4, 168(sp)
    sw a6, 164(sp)
    sw a5, 160(sp)
    slli a1, a0, 1
    srli a1, a1, 17
    slli a3, a0, 16
    srli a3, a3, 16
    addi a7, sp, 176
    lw t0, 28(sp)
    bne a1, t0, .l124_61
    or a4, a6, a4
    or a4, a4, a5
    or a4, a3, a4
    snez a4, a4
    addi a4, a4, 1
    j .l124_62
.l124_54:
    addi a4, a0, 4
    sw a4, 0(a5)
    lw a0, 0(a0)
    li a4, 0
.l124_55:
    li a5, 105
    beq a2, a5, .l124_63
    li a5, 100
    bne a2, a5, .l124_64
.l124_63:
    li a5, 7
    blt a5, a3, .l124_65
    li a4, 4
    beq a3, a4, .l124_66
    li a4, 2
    bne a3, a4, .l124_67
    slli a0, a0, 16
    srai a0, a0, 16
    j .l124_66
.l124_60:
    addi a0, a0, 7
    andi a0, a0, -8
    addi a1, a0, 8
    sw a1, 0(a4)
    lw a1, 4(a0)
    lw a3, 0(a0)
    slli a0, a1, 1
    srli a4, a0, 21
    snez a5, a4
    slli a0, a1, 12
    srli a6, a0, 12
    srli a1, a1, 31
    sw a1, 88(sp)
    addi a0, a4, -2047
    snez a0, a0
    or a1, a3, a6
    snez a1, a1
    addi a1, a1, 1
    addi a0, a0, -1
    and a0, a0, a1
    sw a0, 92(sp)
    slli a5, a5, 20
    or a1, a5, a6
    sw a3, 68(sp)
    sw a1, 72(sp)
    sw zero, 80(sp)
    sw zero, 76(sp)
    seqz a1, a4
    add a1, a4, a1
    addi a1, a1, -1075
    sw a1, 84(sp)
    j .l124_68
.l124_49:
    lui a0, %hi(.l124_3)
    addi a3, a0, %lo(.l124_3)
    li a6, 5
    lw a0, 64(sp)
    mv a1, s5
    mv a2, s6
    li a4, 0
    lw a5, 20(sp)
    j .l124_69
.l124_64:
    li a5, 2
    beq a3, a5, .l124_70
    li a5, 255
    j .l124_71
.l124_44:
    beqz a4, .l124_72
    lw a2, 56(sp)
    lw a0, 0(a2)
    addi a1, a0, 4
    sw a1, 0(a2)
    lw a0, 0(a0)
    sw a0, 68(sp)
    sw zero, 72(sp)
    beqz a0, .l124_73
    li a3, -1
    addi a4, sp, 68
    lw a0, 64(sp)
    mv a1, s5
    mv a2, s6
.l124_58:
    call __lasm_wide_text
    j .l124_74
.l124_53:
    li a2, 1
    lw a0, 64(sp)
    lw a1, 12(sp)
.l124_59:
    call __lasm_put
    j .l124_74
.l124_56:
    lw a2, 56(sp)
    lw a0, 0(a2)
    addi a1, a0, 4
    sw a1, 0(a2)
    lw a0, 0(a0)
    lw a1, 64(sp)
    lw a1, 12(a1)
    li s6, 32
    li a2, 37
    li a4, 2
    beq a3, a4, .l124_75
    li a4, 4
    beq a3, a4, .l124_76
    li a4, 8
    bne a3, a4, .l124_77
    sw zero, 4(a0)
.l124_76:
    sw a1, 0(a0)
    lw s8, 60(sp)
    j .l124_6
.l124_61:
    li a4, 0
.l124_62:
    sw a4, 92(sp)
    snez a4, a1
    slli a4, a4, 16
    or a3, a4, a3
    sw a3, 172(sp)
    seqz a3, a1
    lw a4, 24(sp)
    add a1, a1, a4
    add a1, a1, a3
    sw a1, 84(sp)
    srli a0, a0, 31
    sw a0, 88(sp)
    addi a0, sp, 160
    addi a1, sp, 68
.l124_78:
    lw a3, 0(a0)
    sw a3, 0(a1)
    addi a0, a0, 4
    addi a1, a1, 4
    bne a0, a7, .l124_78
    lw a0, 92(sp)
.l124_68:
    li a1, 97
    bne a2, a1, .l124_79
    bnez a0, .l124_79
    addi a1, sp, 68
    lw a0, 64(sp)
    mv a2, s5
    mv a3, s6
    mv a4, s7
    call __lasm_hexfloat
    j .l124_74
.l124_79:
    addi a1, sp, 68
    lw a0, 64(sp)
    mv a3, s5
    mv a4, s6
    mv a5, s7
    call __lasm_float
    j .l124_74
.l124_70:
    lui a5, 16
    addi a5, a5, -1
.l124_71:
    slti a3, a3, 4
    addi a3, a3, -1
    or a5, a3, a5
    and s8, a3, a4
    and a0, a0, a5
    li a3, 98
    beq a2, a3, .l124_80
    li a3, 111
    bne a2, a3, .l124_51
    li a3, 3
    li t0, 1
    j .l124_81
.l124_57:
    lw a0, 4(sp)
    li a1, 5
    bltu a1, s7, .l124_82
    lw a0, 8(sp)
.l124_82:
    bnez s8, .l124_83
    mv s8, a0
.l124_83:
    li a3, 128
    bltz s7, .l124_84
    lw a0, 64(sp)
    lw a0, 20(a0)
    beqz a0, .l124_85
    lbu a2, 0(s8)
    beqz a2, .l124_86
    li a0, 0
    addi a1, s8, 1
.l124_87:
    andi a2, a2, 192
    beq a2, a3, .l124_88
    beqz s7, .l124_89
    addi s7, s7, -1
.l124_88:
    add a2, a1, a0
    lbu a2, 0(a2)
    addi a6, a0, 1
    mv a0, a6
    bnez a2, .l124_87
    j .l124_90
.l124_67:
    slli a0, a0, 24
    srai a0, a0, 24
.l124_66:
    srai a4, a0, 31
.l124_65:
    bltz a4, .l124_91
    mv s8, a4
    bgez a4, .l124_92
    j .l124_93
.l124_91:
    snez a3, a0
    neg a0, a0
    neg a5, a4
    sub s8, a5, a3
    bltz a4, .l124_93
.l124_92:
    andi a3, s5, 6
    beqz a3, .l124_51
.l124_93:
    andi a5, s5, 2
    li a3, 32
    beqz a5, .l124_94
    li a3, 43
.l124_94:
    bgez a4, .l124_95
    li a3, 45
.l124_95:
    sb a3, 132(sp)
.l124_51:
    li t0, 0
    addi a3, a2, -112
    seqz a3, a3
    andi a4, a1, 223
    addi a4, a4, -88
    seqz a4, a4
    or a3, a3, a4
    slli a3, a3, 2
.l124_81:
    or a4, a0, s8
    andi t2, s5, 8
    beqz a4, .l124_96
    beqz t2, .l124_96
    beqz a3, .l124_97
    li a5, 4
    beq a3, a5, .l124_98
    li a5, 1
    bne a3, a5, .l124_99
.l124_98:
    sb t1, 132(sp)
    li a4, 112
    bne a2, a4, .l124_100
    li a1, 120
.l124_100:
    sb a1, 133(sp)
    li a1, 88
    addi a6, sp, 68
    beq a2, a1, .l124_101
    lui a1, %hi(.l124_4)
    addi a1, a1, %lo(.l124_4)
    j .l124_102
.l124_96:
    beqz a3, .l124_97
.l124_99:
    lw a1, 40(sp)
    li a5, 88
    beq a2, a5, .l124_103
    lw a1, 16(sp)
.l124_103:
    addi a6, sp, 68
    bnez a4, .l124_102
    li s9, 64
    j .l124_104
.l124_97:
    bnez s8, .l124_105
    li s10, 64
    j .l124_106
.l124_105:
    sw t2, 48(sp)
    sw t0, 52(sp)
    li s10, 63
.l124_107:
    mv s9, a0
    li a2, 10
    mv a1, s8
    li a3, 0
    call __udivdi3
    li a7, 10
    srli a2, s8, 1
    mul a3, a0, a7
    sub a3, s9, a3
    ori a3, a3, 48
    addi a4, sp, 68
    add a4, a4, s10
    sb a3, 0(a4)
    addi s10, s10, -1
    mv s8, a1
    li a1, 4
    bltu a1, a2, .l124_107
    addi s10, s10, 1
    lw t0, 52(sp)
    lw t2, 48(sp)
.l124_106:
    addi a3, sp, 67
    lw a4, 32(sp)
    beqz a0, .l124_108
.l124_109:
    mv a1, a0
    mulhu a0, a0, a4
    srli a0, a0, 3
    mul a2, a0, a7
    sub a2, a1, a2
    ori a2, a2, 48
    addi s9, s10, -1
    add s10, a3, s10
    sb a2, 0(s10)
    mv s10, s9
    bgeu a1, a7, .l124_109
    j .l124_104
.l124_101:
    lui a1, %hi(.l124_5)
    addi a1, a1, %lo(.l124_5)
.l124_102:
    li a2, -1
    sll a2, a2, a3
    not a2, a2
    li s9, 63
.l124_110:
    and a4, a0, a2
    add a4, a1, a4
    lbu a4, 0(a4)
    add a5, a6, s9
    sb a4, 0(a5)
    srl a0, a0, a3
    xori a4, a3, 31
    slli a5, s8, 1
    sll a4, a5, a4
    or a0, a0, a4
    srl s8, s8, a3
    or a4, a0, s8
    addi s9, s9, -1
    bnez a4, .l124_110
    addi s9, s9, 1
.l124_104:
    mv a0, s7
    bgez s7, .l124_111
    li a0, 1
.l124_111:
    li a1, 64
    sub s8, a1, s9
    sub s10, a0, s8
    bgez s7, .l124_112
    andi a0, s5, 17
    li a1, 16
    bne a0, a1, .l124_112
    sw t2, 48(sp)
    sw t0, 52(sp)
    add s7, s9, s6
    addi a0, sp, 132
    call strlen
    sub a0, s7, a0
    addi a0, a0, -64
    blt s10, a0, .l124_113
    mv a0, s10
.l124_113:
    mv s10, a0
    addi a5, sp, 68
    lw t0, 52(sp)
    lw t2, 48(sp)
    j .l124_114
.l124_112:
    addi a5, sp, 68
.l124_114:
    mv a1, s10
    bgtz s10, .l124_115
    li a1, 1
.l124_115:
    mv a0, s10
    beqz t2, .l124_116
    mv a0, a1
.l124_116:
    bnez t0, .l124_117
    mv a0, s10
.l124_117:
    sgtz a1, a0
    neg a4, a1
    and a4, a4, a0
    add a5, a5, s9
    addi a3, sp, 132
    lw a0, 64(sp)
    mv a1, s5
    mv a2, s6
    mv a6, s8
.l124_69:
    call __lasm_field
.l124_74:
    lw s8, 60(sp)
    li s6, 32
    li a2, 37
    j .l124_6
.l124_108:
    mv s9, s10
    j .l124_104
.l124_80:
    li t0, 0
    li a3, 1
    j .l124_81
.l124_72:
    lw a2, 56(sp)
    lw a0, 0(a2)
    addi a1, a0, 4
    sw a1, 0(a2)
    lw a0, 0(a0)
    sb a0, 136(sp)
    addi a5, sp, 136
    li a6, 1
    lw a0, 64(sp)
    mv a1, s5
    mv a2, s6
    lw a3, 8(sp)
    j .l124_69
.l124_75:
    sh a1, 0(a0)
    lw s8, 60(sp)
    j .l124_6
.l124_77:
    sb a1, 0(a0)
    lw s8, 60(sp)
    j .l124_6
.l124_73:
    sb zero, 136(sp)
    lui a0, %hi(.l124_3)
    addi a3, a0, %lo(.l124_3)
    addi a5, sp, 136
    li a6, 1
    lw a0, 64(sp)
    mv a1, s5
    mv a2, s6
    li a4, 0
    j .l124_69
.l124_84:
    mv a0, s8
    call strlen
    j .l124_89
.l124_85:
    mv a0, s8
    mv a1, s7
    call strnlen
.l124_89:
    mv a6, a0
.l124_90:
    lui a0, %hi(.l124_3)
    addi a3, a0, %lo(.l124_3)
    lw a0, 64(sp)
    mv a1, s5
    mv a2, s6
    li a4, 0
    mv a5, s8
    j .l124_69
.l124_86:
    li a6, 0
    j .l124_90
.l124_9:
    lw ra, 236(sp)
    lw s0, 232(sp)
    lw s1, 228(sp)
    lw s2, 224(sp)
    lw s3, 220(sp)
    lw s4, 216(sp)
    lw s5, 212(sp)
    lw s6, 208(sp)
    lw s7, 204(sp)
    lw s8, 200(sp)
    lw s9, 196(sp)
    lw s10, 192(sp)
    lw s11, 188(sp)
    addi sp, sp, 240
    ret
    .section .rodata
.l124_0:
    .asciz "%"
.l124_1:
    .asciz "(nil)"
.l124_2:
    .asciz "(null)"
.l124_3:
    .zero 1
.l124_4:
    .asciz "0123456789abcdef"
.l124_5:
    .asciz "0123456789ABCDEF"
    .balign 4

vfprintf:
    addi sp, sp, -304
    sw ra, 300(sp)
    sw s0, 296(sp)
    mv s0, a0
    sw a2, 292(sp)
    sw a0, 8(sp)
    sw zero, 12(sp)
    sw zero, 24(sp)
    sw zero, 20(sp)
    sw zero, 28(sp)
    sw zero, 32(sp)
    sw a2, 4(sp)
    addi a0, sp, 8
    addi a2, sp, 4
    call __lasm_print
    lw a2, 24(sp)
    addi a0, sp, 36
    li a1, 1
    mv a3, s0
    call fwrite
    lw a0, 32(sp)
    lw a1, 20(sp)
    seqz a0, a0
    addi a0, a0, -1
    or a0, a0, a1
    lw ra, 300(sp)
    lw s0, 296(sp)
    addi sp, sp, 304
    ret

vsnprintf:
    addi sp, sp, -304
    sw ra, 300(sp)
    mv a4, a2
    sw a3, 296(sp)
    addi a2, sp, 11
    beqz a1, .l126_0
    mv a2, a0
.l126_0:
    sw a2, 16(sp)
    addi a0, a1, -1
    sltu a1, a1, a0
    addi a1, a1, -1
    and a0, a1, a0
    sw a0, 20(sp)
    sw zero, 28(sp)
    sw zero, 24(sp)
    sw zero, 32(sp)
    sw zero, 36(sp)
    sw a3, 4(sp)
    addi a0, sp, 12
    addi a2, sp, 4
    mv a1, a4
    call __lasm_print
    lw a0, 16(sp)
    sb zero, 0(a0)
    lw a0, 36(sp)
    lw a1, 24(sp)
    seqz a0, a0
    addi a0, a0, -1
    or a0, a0, a1
    lw ra, 300(sp)
    addi sp, sp, 304
    ret

vsprintf:
    lui a3, 524288
    addi a3, a3, -1
    mv a4, a2
    mv a2, a1
    mv a1, a3
    mv a3, a4
    tail vsnprintf

vprintf:
    mv a2, a0
    li a0, 1
    mv a3, a1
    mv a1, a2
    mv a2, a3
    tail vfprintf

printf:
    addi sp, sp, -48
    sw ra, 12(sp)
    mv t0, a0
    sw a7, 44(sp)
    sw a6, 40(sp)
    sw a5, 36(sp)
    sw a4, 32(sp)
    sw a3, 28(sp)
    sw a2, 24(sp)
    sw a1, 20(sp)
    addi a0, sp, 20
    sw a0, 8(sp)
    li a0, 1
    addi a2, sp, 20
    mv a1, t0
    call vfprintf
    lw ra, 12(sp)
    addi sp, sp, 48
    ret

fprintf:
    addi sp, sp, -32
    sw ra, 4(sp)
    sw a7, 28(sp)
    sw a6, 24(sp)
    sw a5, 20(sp)
    sw a4, 16(sp)
    sw a3, 12(sp)
    sw a2, 8(sp)
    addi a2, sp, 8
    sw a2, 0(sp)
    call vfprintf
    lw ra, 4(sp)
    addi sp, sp, 32
    ret

sprintf:
    addi sp, sp, -32
    sw ra, 4(sp)
    mv t0, a1
    sw a7, 28(sp)
    sw a6, 24(sp)
    sw a5, 20(sp)
    sw a4, 16(sp)
    sw a3, 12(sp)
    sw a2, 8(sp)
    addi a1, sp, 8
    sw a1, 0(sp)
    lui a1, 524288
    addi a1, a1, -1
    addi a3, sp, 8
    mv a2, t0
    call vsnprintf
    lw ra, 4(sp)
    addi sp, sp, 32
    ret

snprintf:
    addi sp, sp, -32
    sw ra, 4(sp)
    sw a7, 28(sp)
    sw a6, 24(sp)
    sw a5, 20(sp)
    sw a4, 16(sp)
    sw a3, 12(sp)
    addi a3, sp, 12
    sw a3, 0(sp)
    call vsnprintf
    lw ra, 4(sp)
    addi sp, sp, 32
    ret

__printf_chk:
    addi sp, sp, -32
    sw ra, 4(sp)
    sw a7, 28(sp)
    sw a6, 24(sp)
    sw a5, 20(sp)
    sw a4, 16(sp)
    sw a3, 12(sp)
    sw a2, 8(sp)
    addi a0, sp, 8
    sw a0, 0(sp)
    li a0, 1
    addi a2, sp, 8
    call vfprintf
    lw ra, 4(sp)
    addi sp, sp, 32
    ret

__fprintf_chk:
    addi sp, sp, -32
    sw ra, 4(sp)
    mv a1, a2
    sw a7, 28(sp)
    sw a6, 24(sp)
    sw a5, 20(sp)
    sw a4, 16(sp)
    sw a3, 12(sp)
    addi a2, sp, 12
    sw a2, 0(sp)
    call vfprintf
    lw ra, 4(sp)
    addi sp, sp, 32
    ret

__vsnprintf_chk:
    bltu a3, a1, .l135_0
    mv a2, a4
    mv a3, a5
    tail vsnprintf
.l135_0:
    addi sp, sp, -16
    sw ra, 12(sp)
    call __chk_fail

__vsprintf_chk:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    lui a5, 524288
    addi a5, a5, -1
    mv s0, a2
    mv a1, a2
    bltu a2, a5, .l136_0
    mv a1, a5
.l136_0:
    mv a2, a3
    mv a3, a4
    call vsnprintf
    bgeu a0, s0, .l136_1
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    ret
.l136_1:
    call __chk_fail

__vprintf_chk:
    li a0, 1
    tail vfprintf

__vfprintf_chk:
    mv a1, a2
    mv a2, a3
    tail vfprintf

__snprintf_chk:
    addi sp, sp, -32
    sw ra, 12(sp)
    sw a7, 28(sp)
    sw a6, 24(sp)
    sw a5, 20(sp)
    addi a2, sp, 20
    sw a2, 8(sp)
    bltu a3, a1, .l139_0
    lw a3, 8(sp)
    mv a2, a4
    call vsnprintf
    lw ra, 12(sp)
    addi sp, sp, 32
    ret
.l139_0:
    call __chk_fail

__sprintf_chk:
    addi sp, sp, -32
    sw ra, 12(sp)
    sw s0, 8(sp)
    mv t0, a3
    mv s0, a2
    sw a7, 28(sp)
    sw a6, 24(sp)
    sw a5, 20(sp)
    sw a4, 16(sp)
    addi a1, sp, 16
    lui a2, 524288
    addi a2, a2, -1
    sw a1, 4(sp)
    mv a1, s0
    bltu s0, a2, .l140_0
    mv a1, a2
.l140_0:
    addi a3, sp, 16
    mv a2, t0
    call vsnprintf
    bgeu a0, s0, .l140_1
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 32
    ret
.l140_1:
    call __chk_fail

__lasm_wide_file:
    addi sp, sp, -32
    sw ra, 28(sp)
    sw s0, 24(sp)
    sw s1, 20(sp)
    sw s2, 16(sp)
    sw s3, 12(sp)
    mv s0, a0
    lw s3, 12(a0)
    mv s2, a2
    mv s1, a1
    sw zero, 20(a0)
    call __lasm_put
    lui a0, %hi(__lasm_wide_file)
    addi a0, a0, %lo(__lasm_wide_file)
    sw a0, 20(s0)
    beqz s2, .l141_0
    add s2, s1, s2
.l141_1:
    lbu a0, 0(s1)
    andi a0, a0, 192
    addi a0, a0, -128
    snez a0, a0
    addi s1, s1, 1
    add s3, s3, a0
    bne s1, s2, .l141_1
.l141_0:
    sw s3, 12(s0)
    lw ra, 28(sp)
    lw s0, 24(sp)
    lw s1, 20(sp)
    lw s2, 16(sp)
    lw s3, 12(sp)
    addi sp, sp, 32
    ret

__lasm_wide_memory:
    beqz a2, .l142_0
    addi sp, sp, -32
    sw ra, 28(sp)
    sw s0, 24(sp)
    sw s1, 20(sp)
    sw s2, 16(sp)
    sw s3, 12(sp)
    mv s0, a2
    mv s1, a1
    mv s2, a0
    li s3, 0
.l142_1:
    sw zero, 8(sp)
    add a1, s1, s3
    sub a2, s0, s3
    addi a0, sp, 8
    li a3, 0
    call mbrtowc
    bgtz a0, .l142_2
    li a0, 1
.l142_2:
    lw a1, 8(s2)
    beqz a1, .l142_3
    lw a1, 8(sp)
    lw a2, 4(s2)
    sw a1, 0(a2)
    lw a1, 8(s2)
    addi a2, a2, 4
    sw a2, 4(s2)
    addi a1, a1, -1
    sw a1, 8(s2)
.l142_3:
    lw a1, 12(s2)
    add s3, a0, s3
    addi a1, a1, 1
    sw a1, 12(s2)
    bltu s3, s0, .l142_1
    lw ra, 28(sp)
    lw s0, 24(sp)
    lw s1, 20(sp)
    lw s2, 16(sp)
    lw s3, 12(sp)
    addi sp, sp, 32
.l142_0:
    ret

__lasm_print_wide:
    addi sp, sp, -32
    sw ra, 28(sp)
    sw s0, 24(sp)
    sw s1, 20(sp)
    sw s2, 16(sp)
    sw s3, 12(sp)
    sw s4, 8(sp)
    addi s0, sp, 32
    mv s2, a2
    mv s1, a0
    sw a1, -28(s0)
    sw a1, -32(s0)
    addi a1, s0, -32
    li a2, -1
    li s3, -1
    li a0, 0
    li a3, 0
    li a4, 0
    call wcsnrtombs
    bltz a0, .l143_0
    mv s4, sp
    addi a3, a0, 1
    addi a0, a0, 16
    andi a0, a0, -16
    sub s3, sp, a0
    mv sp, s3
    addi a1, s0, -28
    li a2, -1
    mv a0, s3
    li a4, 0
    call wcsnrtombs
    sw zero, 24(s1)
    sw zero, 16(s1)
    sw zero, 12(s1)
    mv a0, s1
    mv a1, s3
    mv a2, s2
    call __lasm_print
    lw a0, 24(s1)
    seqz s3, a0
    addi s3, s3, -1
    mv sp, s4
.l143_0:
    mv a0, s3
    addi sp, s0, -32
    lw ra, 28(sp)
    lw s0, 24(sp)
    lw s1, 20(sp)
    lw s2, 16(sp)
    lw s3, 12(sp)
    lw s4, 8(sp)
    addi sp, sp, 32
    ret

vfwprintf:
    addi sp, sp, -304
    sw ra, 300(sp)
    sw s0, 296(sp)
    mv s0, a0
    sw a2, 292(sp)
    sw a0, 8(sp)
    sw zero, 12(sp)
    lui a0, %hi(__lasm_wide_file)
    addi a0, a0, %lo(__lasm_wide_file)
    sw a0, 28(sp)
    sw a2, 4(sp)
    addi a0, sp, 8
    addi a2, sp, 4
    call __lasm_print_wide
    mv a1, a0
    li a0, -1
    bnez a1, .l144_0
    lw a2, 24(sp)
    addi a0, sp, 36
    li a1, 1
    mv a3, s0
    call fwrite
    lw a0, 20(sp)
.l144_0:
    lw ra, 300(sp)
    lw s0, 296(sp)
    addi sp, sp, 304
    ret

vswprintf:
    addi sp, sp, -304
    sw ra, 300(sp)
    sw s0, 296(sp)
    sw a3, 292(sp)
    beqz a1, .l145_0
    mv a4, a2
    mv s0, a1
    sw a0, 12(sp)
    addi a0, a1, -1
    sw a0, 16(sp)
    lw a0, 292(sp)
    lui a1, %hi(__lasm_wide_memory)
    addi a1, a1, %lo(__lasm_wide_memory)
    sw a1, 28(sp)
    sw a0, 4(sp)
    addi a0, sp, 8
    addi a2, sp, 4
    mv a1, a4
    call __lasm_print_wide
    lw a1, 12(sp)
    sw zero, 0(a1)
    lw a1, 20(sp)
    seqz a0, a0
    sltu a2, a1, s0
    and a0, a0, a2
    addi a0, a0, -1
    or a0, a0, a1
    j .l145_1
.l145_0:
    li a0, -1
.l145_1:
    lw ra, 300(sp)
    lw s0, 296(sp)
    addi sp, sp, 304
    ret

vwprintf:
    mv a2, a0
    li a0, 1
    mv a3, a1
    mv a1, a2
    mv a2, a3
    tail vfwprintf

wprintf:
    addi sp, sp, -48
    sw ra, 12(sp)
    mv t0, a0
    sw a7, 44(sp)
    sw a6, 40(sp)
    sw a5, 36(sp)
    sw a4, 32(sp)
    sw a3, 28(sp)
    sw a2, 24(sp)
    sw a1, 20(sp)
    addi a0, sp, 20
    sw a0, 8(sp)
    li a0, 1
    addi a2, sp, 20
    mv a1, t0
    call vfwprintf
    lw ra, 12(sp)
    addi sp, sp, 48
    ret

fwprintf:
    addi sp, sp, -32
    sw ra, 4(sp)
    sw a7, 28(sp)
    sw a6, 24(sp)
    sw a5, 20(sp)
    sw a4, 16(sp)
    sw a3, 12(sp)
    sw a2, 8(sp)
    addi a2, sp, 8
    sw a2, 0(sp)
    call vfwprintf
    lw ra, 4(sp)
    addi sp, sp, 32
    ret

swprintf:
    addi sp, sp, -32
    sw ra, 4(sp)
    sw a7, 28(sp)
    sw a6, 24(sp)
    sw a5, 20(sp)
    sw a4, 16(sp)
    sw a3, 12(sp)
    addi a3, sp, 12
    sw a3, 0(sp)
    call vswprintf
    lw ra, 4(sp)
    addi sp, sp, 32
    ret

__wprintf_chk:
    addi sp, sp, -32
    sw ra, 4(sp)
    sw a7, 28(sp)
    sw a6, 24(sp)
    sw a5, 20(sp)
    sw a4, 16(sp)
    sw a3, 12(sp)
    sw a2, 8(sp)
    addi a0, sp, 8
    sw a0, 0(sp)
    li a0, 1
    addi a2, sp, 8
    call vfwprintf
    lw ra, 4(sp)
    addi sp, sp, 32
    ret

__fwprintf_chk:
    addi sp, sp, -32
    sw ra, 4(sp)
    mv a1, a2
    sw a7, 28(sp)
    sw a6, 24(sp)
    sw a5, 20(sp)
    sw a4, 16(sp)
    sw a3, 12(sp)
    addi a2, sp, 12
    sw a2, 0(sp)
    call vfwprintf
    lw ra, 4(sp)
    addi sp, sp, 32
    ret

__swprintf_chk:
    addi sp, sp, -32
    sw ra, 12(sp)
    sw a7, 28(sp)
    sw a6, 24(sp)
    sw a5, 20(sp)
    bltu a3, a1, .l152_0
    addi a2, sp, 20
    sw a2, 8(sp)
    addi a3, sp, 20
    mv a2, a4
    call vswprintf
    lw ra, 12(sp)
    addi sp, sp, 32
    ret
.l152_0:
    call __chk_fail

stdin:
    .word 0
    .balign 4

stdout:
    .word 1
    .balign 4

stderr:
    .word 2
    .balign 4

__lasm_unwritten:
    .quad 0
    .balign 4

syscall:
    addi sp, sp, -64
    sw a7, 60(sp)
    sw a6, 56(sp)
    sw a5, 52(sp)
    sw a4, 48(sp)
    sw a3, 44(sp)
    sw a2, 40(sp)
    sw a1, 36(sp)
    addi a1, sp, 40
    addi a2, sp, 36
    sw a2, 28(sp)
    addi a2, sp, 4
    addi a3, sp, 28
.l157_0:
    sw a1, 28(sp)
    lw a4, -4(a1)
    sw a4, 0(a2)
    addi a2, a2, 4
    addi a1, a1, 4
    bne a2, a3, .l157_0
    lw a6, 4(sp)
    lw a1, 8(sp)
    lw a2, 12(sp)
    lw a3, 16(sp)
    lw a4, 20(sp)
    lw a5, 24(sp)
    lui a7, 1048575
    addi t0, a7, 1
    mv a7, a0
    mv a0, a6
    ecall
    bltu a0, t0, .l157_1
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l157_1:
    addi sp, sp, 64
    ret

read:
    li a7, 63
    lui a3, 1048575
    addi a3, a3, 1
    ecall
    bltu a0, a3, .l158_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l158_0:
    ret

write:
    li a7, 64
    lui a3, 1048575
    addi a3, a3, 1
    ecall
    bltu a0, a3, .l159_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l159_0:
    ret

close:
    li a7, 57
    lui a1, 1048575
    addi a3, a1, 1
    li a1, 0
    li a2, 0
    ecall
    bltu a0, a3, .l160_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l160_0:
    ret

__lasm_openat:
    li a7, 56
    lui a4, 1048575
    addi a6, a4, 1
    li a4, 0
    li a5, 0
    ecall
    bltu a0, a6, .l161_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l161_0:
    ret

open:
    addi sp, sp, -32
    mv t0, a1
    mv a1, a0
    sw a7, 28(sp)
    sw a6, 24(sp)
    sw a5, 20(sp)
    sw a4, 16(sp)
    sw a3, 12(sp)
    sw a2, 8(sp)
    addi a0, sp, 8
    andi a2, t0, 64
    sw a0, 4(sp)
    bnez a2, .l162_0
    li a3, 0
    j .l162_1
.l162_0:
    lw a0, 4(sp)
    lw a3, 0(a0)
.l162_1:
    li a7, 56
    li a0, -100
    lui a2, 1048575
    addi a6, a2, 1
    mv a2, t0
    li a4, 0
    li a5, 0
    ecall
    bltu a0, a6, .l162_2
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l162_2:
    addi sp, sp, 32
    ret

openat:
    addi sp, sp, -32
    sw a7, 28(sp)
    sw a6, 24(sp)
    sw a5, 20(sp)
    sw a4, 16(sp)
    sw a3, 12(sp)
    addi a3, sp, 12
    andi a4, a2, 64
    sw a3, 4(sp)
    bnez a4, .l163_0
    li a3, 0
    j .l163_1
.l163_0:
    lw a3, 4(sp)
    lw a3, 0(a3)
.l163_1:
    li a7, 56
    lui a4, 1048575
    addi a6, a4, 1
    li a4, 0
    li a5, 0
    ecall
    bltu a0, a6, .l163_2
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l163_2:
    addi sp, sp, 32
    ret

open64:
    addi sp, sp, -32
    mv t0, a1
    mv a1, a0
    sw a7, 28(sp)
    sw a6, 24(sp)
    sw a5, 20(sp)
    sw a4, 16(sp)
    sw a3, 12(sp)
    sw a2, 8(sp)
    addi a0, sp, 8
    andi a2, t0, 64
    sw a0, 4(sp)
    bnez a2, .l164_0
    li a3, 0
    j .l164_1
.l164_0:
    lw a0, 4(sp)
    lw a3, 0(a0)
.l164_1:
    li a7, 56
    li a0, -100
    lui a2, 1048575
    addi a6, a2, 1
    mv a2, t0
    li a4, 0
    li a5, 0
    ecall
    bltu a0, a6, .l164_2
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l164_2:
    addi sp, sp, 32
    ret

openat64:
    addi sp, sp, -32
    sw a7, 28(sp)
    sw a6, 24(sp)
    sw a5, 20(sp)
    sw a4, 16(sp)
    sw a3, 12(sp)
    addi a3, sp, 12
    andi a4, a2, 64
    sw a3, 4(sp)
    bnez a4, .l165_0
    li a3, 0
    j .l165_1
.l165_0:
    lw a3, 4(sp)
    lw a3, 0(a3)
.l165_1:
    li a7, 56
    lui a4, 1048575
    addi a6, a4, 1
    li a4, 0
    li a5, 0
    ecall
    bltu a0, a6, .l165_2
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l165_2:
    addi sp, sp, 32
    ret

creat:
    mv a3, a1
    mv a1, a0
    li a7, 56
    li a2, 577
    li a0, -100
    lui a4, 1048575
    addi a6, a4, 1
    li a4, 0
    li a5, 0
    ecall
    bltu a0, a6, .l166_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l166_0:
    ret

creat64:
    mv a3, a1
    mv a1, a0
    li a7, 56
    li a2, 577
    li a0, -100
    lui a4, 1048575
    addi a6, a4, 1
    li a4, 0
    li a5, 0
    ecall
    bltu a0, a6, .l167_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l167_0:
    ret

lseek:
    addi sp, sp, -16
    mv a4, a2
    mv a2, a1
    srai a1, a1, 31
    li a7, 62
    addi a3, sp, 8
    lui a5, 1048575
    addi a6, a5, 1
    li a5, 0
    ecall
    bltu a0, a6, .l168_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
    j .l168_1
.l168_0:
    bltz a0, .l168_1
    lw a0, 8(sp)
.l168_1:
    addi sp, sp, 16
    ret

unlink:
    mv a1, a0
    li a7, 35
    li a0, -100
    lui a2, 1048575
    addi a3, a2, 1
    li a2, 0
    ecall
    bltu a0, a3, .l169_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l169_0:
    ret

remove:
    mv a1, a0
    li a7, 35
    li a0, -100
    lui a3, 1048575
    li a2, 0
    ecall
    bgeu a3, a0, .l170_0
    neg a2, a0
    lui a0, %hi(__lasm_errno)
    sw a2, %lo(__lasm_errno)(a0)
    li a0, -1
    bltz a0, .l170_1
    j .l170_2
.l170_0:
    lui a2, %hi(__lasm_errno)
    lw a2, %lo(__lasm_errno)(a2)
    bgez a0, .l170_2
.l170_1:
    li a3, 21
    bne a2, a3, .l170_2
    mv a0, a1
    tail rmdir
.l170_2:
    ret

rename:
    mv a3, a1
    mv a1, a0
    li a7, 276
    li a2, -100
    li a0, -100
    lui a4, 1048575
    addi a6, a4, 1
    li a4, 0
    li a5, 0
    ecall
    bltu a0, a6, .l171_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l171_0:
    ret

fdopen:
    li a2, 63
    bgeu a2, a0, .l172_0
.l172_1:
    li a0, 0
    lui a1, %hi(__lasm_errno)
    li a2, 22
    sw a2, %lo(__lasm_errno)(a1)
    ret
.l172_0:
    lbu a1, 0(a1)
    addi a1, a1, -97
    li a2, 22
    bltu a2, a1, .l172_1
    lui a2, 1056
    addi a2, a2, 1
    srl a1, a2, a1
    andi a1, a1, 1
    beqz a1, .l172_1
    li a1, 12
    mul a1, a0, a1
    lui a2, %hi(__lasm_streams)
    addi a2, a2, %lo(__lasm_streams)
    add a1, a2, a1
    sh zero, 10(a1)
    sh zero, 8(a1)
    li a1, 1
    sll a1, a1, a0
    addi a2, a0, -32
    slti a2, a2, 0
    neg a3, a2
    and a3, a3, a1
    addi a2, a2, -1
    and a1, a2, a1
    lui a2, %hi(__lasm_unwritten)
    lw a4, %lo(__lasm_unwritten)(a2)
    lw a5, %lo(__lasm_unwritten+4)(a2)
    not a3, a3
    not a1, a1
    and a3, a4, a3
    and a1, a5, a1
    sw a3, %lo(__lasm_unwritten)(a2)
    sw a1, %lo(__lasm_unwritten+4)(a2)
    ret

fopen:
    lbu a3, 0(a1)
    addi a2, a3, -97
    li a5, 22
    bltu a5, a2, .l173_0
    mv a4, a0
    lui a0, 1056
    addi a0, a0, 1
    srl a0, a0, a2
    andi a0, a0, 1
    beqz a0, .l173_0
    addi sp, sp, -16
    li a5, 0
    li a0, 0
    addi a1, a1, 1
    li a6, 44
.l173_1:
    lbu a7, 0(a1)
    beqz a7, .l173_2
    beq a7, a6, .l173_2
    addi t0, a7, -43
    seqz t0, t0
    or a5, a5, t0
    addi a7, a7, -120
    seqz a7, a7
    slli a7, a7, 7
    or a0, a7, a0
    addi a1, a1, 1
    j .l173_1
.l173_2:
    beqz a5, .l173_3
    li a1, 2
    j .l173_4
.l173_3:
    addi a1, a3, -114
    snez a1, a1
.l173_4:
    li a5, 119
    bne a3, a5, .l173_5
    li a2, 576
    j .l173_6
.l173_5:
    snez a2, a2
    addi a2, a2, -1
    andi a2, a2, 1088
.l173_6:
    or a0, a1, a0
    or a2, a2, a0
    li a7, 56
    li a3, 438
    li a0, -100
    lui a1, 1048575
    addi t0, a1, 1
    mv a1, a4
    li a4, 0
    li a5, 0
    ecall
    mv a6, a0
    bltu a0, t0, .l173_7
    neg a0, a6
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    j .l173_8
.l173_7:
    bltz a6, .l173_8
    li a0, 64
    bltu a6, a0, .l173_9
    li a7, 57
    li a1, 0
    li a2, 0
    mv a0, a6
    ecall
    lui a0, %hi(__lasm_errno)
    li a1, 24
    sw a1, %lo(__lasm_errno)(a0)
.l173_8:
    li a6, 0
.l173_10:
    addi sp, sp, 16
    j .l173_11
.l173_0:
    li a6, 0
    lui a0, %hi(__lasm_errno)
    sw a5, %lo(__lasm_errno)(a0)
.l173_11:
    mv a0, a6
    ret
.l173_9:
    andi a0, a2, 1024
    beqz a0, .l173_12
    li a7, 62
    addi a3, sp, 8
    li a4, 2
    lui a0, 1048575
    addi t0, a0, 1
    li a1, 0
    li a2, 0
    li a5, 0
    mv a0, a6
    ecall
    bltu a0, t0, .l173_12
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
.l173_12:
    li a0, 12
    mul a0, a6, a0
    lui a1, %hi(__lasm_streams)
    addi a1, a1, %lo(__lasm_streams)
    add a0, a1, a0
    sh zero, 10(a0)
    sh zero, 8(a0)
    li a0, 1
    sll a0, a0, a6
    addi a1, a6, -32
    slti a1, a1, 0
    neg a2, a1
    and a2, a2, a0
    addi a1, a1, -1
    and a0, a1, a0
    lui a1, %hi(__lasm_unwritten)
    lw a3, %lo(__lasm_unwritten)(a1)
    lw a4, %lo(__lasm_unwritten+4)(a1)
    not a2, a2
    not a0, a0
    and a2, a3, a2
    and a0, a4, a0
    sw a2, %lo(__lasm_unwritten)(a1)
    sw a0, %lo(__lasm_unwritten+4)(a1)
    j .l173_10

fopen64:
    tail fopen

fclose:
    li a7, 57
    lui a1, 1048575
    addi a3, a1, 1
    li a1, 0
    li a2, 0
    ecall
    bltu a0, a3, .l175_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l175_0:
    ret

fileno:
    ret

__lasm_take:
    mv a3, a2
    mv a5, a1
    mv a6, a0
    li a4, 0
    beqz a1, .l177_0
    li a0, 12
    mul a0, a3, a0
    lui a1, %hi(__lasm_streams)
    addi a1, a1, %lo(__lasm_streams)
    add a0, a1, a0
    addi a1, a0, 8
.l177_1:
    lhu a2, 0(a1)
    beqz a2, .l177_0
    addi a2, a2, -1
    sh a2, 0(a1)
    slli a2, a2, 16
    srai a2, a2, 16
    add a2, a0, a2
    lbu a2, 0(a2)
    addi a7, a4, 1
    add a4, a6, a4
    sb a2, 0(a4)
    mv a4, a7
    bne a5, a7, .l177_1
    mv a4, a5
    j .l177_2
.l177_0:
    bgeu a4, a5, .l177_2
    lui t0, 1048575
    addi t0, t0, 1
    li a7, 63
.l177_3:
    add a1, a6, a4
    sub a2, a5, a4
    mv a0, a3
    ecall
    bgeu a0, t0, .l177_4
    blez a0, .l177_5
    add a4, a0, a4
    bltu a4, a5, .l177_3
    j .l177_2
.l177_4:
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, 2
    j .l177_6
.l177_5:
    snez a0, a0
    addi a0, a0, 1
.l177_6:
    li a1, 12
    mul a1, a3, a1
    lui a2, %hi(__lasm_streams)
    addi a2, a2, %lo(__lasm_streams)
    add a1, a2, a1
    lh a2, 10(a1)
    or a0, a2, a0
    sh a0, 10(a1)
.l177_2:
    mv a0, a4
    ret

fread:
    beqz a1, .l178_0
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    mv s0, a1
    mulhu a1, a1, a2
    beqz a1, .l178_1
    li a0, 0
    j .l178_2
.l178_0:
    li a0, 0
    ret
.l178_1:
    mul a1, s0, a2
    mv a2, a3
    call __lasm_take
    divu a0, a0, s0
.l178_2:
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    ret

__fread_chk:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    mulhu a5, a2, a3
    bnez a5, .l179_0
    mv s0, a2
    mv a2, a1
    mul a1, s0, a3
    bltu a2, a1, .l179_0
    beqz s0, .l179_1
    mv a2, a4
    call __lasm_take
    divu a0, a0, s0
    j .l179_2
.l179_1:
    li a0, 0
.l179_2:
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    ret
.l179_0:
    call __chk_fail

fgetc:
    addi sp, sp, -16
    sw ra, 12(sp)
    mv a2, a0
    addi a0, sp, 11
    li a1, 1
    call __lasm_take
    lbu a1, 11(sp)
    snez a0, a0
    addi a0, a0, -1
    or a0, a0, a1
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

getc:
    addi sp, sp, -16
    sw ra, 12(sp)
    mv a2, a0
    addi a0, sp, 11
    li a1, 1
    call __lasm_take
    lbu a1, 11(sp)
    snez a0, a0
    addi a0, a0, -1
    or a0, a0, a1
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

_IO_getc:
    addi sp, sp, -16
    sw ra, 12(sp)
    mv a2, a0
    addi a0, sp, 11
    li a1, 1
    call __lasm_take
    lbu a1, 11(sp)
    snez a0, a0
    addi a0, a0, -1
    or a0, a0, a1
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

getchar:
    addi sp, sp, -16
    sw ra, 12(sp)
    addi a0, sp, 11
    li a1, 1
    li a2, 0
    call __lasm_take
    lbu a1, 11(sp)
    snez a0, a0
    addi a0, a0, -1
    or a0, a0, a1
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

ungetc:
    li a2, -1
    beq a0, a2, .l184_0
    li a3, 12
    mul a3, a1, a3
    lui a4, %hi(__lasm_streams)
    addi a4, a4, %lo(__lasm_streams)
    add a3, a4, a3
    lh a4, 8(a3)
    slli a5, a4, 16
    srli a5, a5, 16
    li a6, 8
    beq a5, a6, .l184_0
    addi a2, a3, 8
    addi a5, a5, 1
    sh a5, 0(a2)
    add a3, a3, a4
    sb a0, 0(a3)
    li a2, 12
    mul a1, a1, a2
    lui a2, %hi(__lasm_streams)
    addi a2, a2, %lo(__lasm_streams)
    add a1, a2, a1
    lhu a2, 10(a1)
    andi a2, a2, -2
    sh a2, 10(a1)
    andi a2, a0, 255
.l184_0:
    mv a0, a2
    ret

fgets:
    addi sp, sp, -32
    sw ra, 28(sp)
    sw s0, 24(sp)
    sw s1, 20(sp)
    sw s2, 16(sp)
    sw s3, 12(sp)
    sw s4, 8(sp)
    sw s5, 4(sp)
    blez a1, .l185_0
    mv s2, a2
    mv s1, a1
    mv s0, a0
    li s4, 0
    addi s3, a1, -1
    li s5, 10
.l185_1:
    beq s3, s4, .l185_2
    addi a0, sp, 3
    li a1, 1
    mv a2, s2
    call __lasm_take
    beqz a0, .l185_3
    lbu a1, 3(sp)
    addi a0, s4, 1
    add s4, s0, s4
    sb a1, 0(s4)
    mv s4, a0
    bne a1, s5, .l185_1
    j .l185_4
.l185_2:
    mv a0, s3
    j .l185_5
.l185_3:
    mv a0, s4
.l185_5:
    li a1, 1
    beq s1, a1, .l185_4
    bnez a0, .l185_4
.l185_0:
    li s0, 0
    j .l185_6
.l185_4:
    add a0, s0, a0
    sb zero, 0(a0)
.l185_6:
    mv a0, s0
    lw ra, 28(sp)
    lw s0, 24(sp)
    lw s1, 20(sp)
    lw s2, 16(sp)
    lw s3, 12(sp)
    lw s4, 8(sp)
    lw s5, 4(sp)
    addi sp, sp, 32
    ret

__fgets_chk:
    blez a2, .l186_0
    bltu a1, a2, .l186_1
.l186_0:
    mv a1, a2
    mv a2, a3
    tail fgets
.l186_1:
    addi sp, sp, -16
    sw ra, 12(sp)
    call __chk_fail

getdelim:
    addi sp, sp, -48
    sw ra, 44(sp)
    sw s0, 40(sp)
    sw s1, 36(sp)
    sw s2, 32(sp)
    sw s3, 28(sp)
    sw s4, 24(sp)
    sw s5, 20(sp)
    sw s6, 16(sp)
    sw s7, 12(sp)
    sw s8, 8(sp)
    sw s9, 4(sp)
    mv s1, a3
    mv s2, a2
    mv s3, a1
    mv s0, a0
    li s8, 0
    li s7, 59
.l187_0:
    addi a0, sp, 3
    li a1, 1
    mv a2, s1
    call __lasm_take
    mv s5, a0
    or a0, a0, s8
    li s4, -1
    beqz a0, .l187_1
    lw a0, 0(s0)
    lbu s9, 3(sp)
    beqz a0, .l187_2
    lw s6, 0(s3)
    addi a1, s8, 2
    bgeu s6, a1, .l187_3
    bltu s7, s6, .l187_4
.l187_2:
    li s6, 120
    j .l187_5
.l187_4:
    slli s6, s6, 1
.l187_5:
    mv a1, s6
    call realloc
    beqz a0, .l187_1
    sw a0, 0(s0)
    sw s6, 0(s3)
.l187_3:
    beqz s5, .l187_6
    addi s4, s8, 1
    add a0, a0, s8
    sb s9, 0(a0)
    beqz s5, .l187_7
    mv s8, s4
    bne s9, s2, .l187_0
    j .l187_7
.l187_6:
    mv s4, s8
.l187_7:
    lw a0, 0(s0)
    add a0, a0, s4
    sb zero, 0(a0)
.l187_1:
    mv a0, s4
    lw ra, 44(sp)
    lw s0, 40(sp)
    lw s1, 36(sp)
    lw s2, 32(sp)
    lw s3, 28(sp)
    lw s4, 24(sp)
    lw s5, 20(sp)
    lw s6, 16(sp)
    lw s7, 12(sp)
    lw s8, 8(sp)
    lw s9, 4(sp)
    addi sp, sp, 48
    ret

getline:
    mv a3, a2
    li a2, 10
    tail getdelim

fseek:
    li a3, 1
    mv a4, a2
    mv a2, a1
    mv a6, a0
    bne a4, a3, .l189_0
    li a0, 12
    mul a0, a6, a0
    lui a1, %hi(__lasm_streams)
    addi a1, a1, %lo(__lasm_streams)
    add a0, a1, a0
    lh a0, 8(a0)
    sub a2, a2, a0
.l189_0:
    addi sp, sp, -16
    srai a1, a2, 31
    li a7, 62
    addi a3, sp, 8
    lui a0, 1048575
    addi t0, a0, 1
    li a5, 0
    mv a0, a6
    ecall
    mv a1, a0
    bltu a0, t0, .l189_1
    neg a0, a1
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
    j .l189_2
.l189_1:
    li a0, -1
    bltz a1, .l189_2
    lw a1, 8(sp)
    lui a2, 524288
    and a1, a1, a2
    bnez a1, .l189_2
    li a0, 12
    mul a0, a6, a0
    lui a1, %hi(__lasm_streams)
    addi a1, a1, %lo(__lasm_streams)
    add a1, a1, a0
    lhu a2, 10(a1)
    li a0, 0
    sh zero, 8(a1)
    andi a2, a2, -2
    sh a2, 10(a1)
.l189_2:
    addi sp, sp, 16
    ret

ftell:
    addi sp, sp, -16
    mv a6, a0
    li a7, 62
    addi a3, sp, 8
    li a4, 1
    lui a0, 1048575
    addi t0, a0, 1
    li a1, 0
    li a2, 0
    li a5, 0
    mv a0, a6
    ecall
    bltu a0, t0, .l190_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
    j .l190_1
.l190_0:
    bltz a0, .l190_2
    lw a0, 8(sp)
.l190_2:
    bltz a0, .l190_1
    li a1, 12
    mul a1, a6, a1
    lui a2, %hi(__lasm_streams)
    addi a2, a2, %lo(__lasm_streams)
    add a1, a2, a1
    lh a1, 8(a1)
    sub a0, a0, a1
.l190_1:
    addi sp, sp, 16
    ret

fseeko:
    tail fseek

ftello:
    tail ftell

fgetpos:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    mv s0, a1
    call ftell
    srai a1, a0, 31
    sw a0, 0(s0)
    mv a0, a1
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    ret

fsetpos:
    lw a1, 0(a1)
    li a2, 0
    tail fseek

feof:
    li a1, 12
    mul a0, a0, a1
    lui a1, %hi(__lasm_streams)
    addi a1, a1, %lo(__lasm_streams)
    add a0, a1, a0
    lhu a0, 10(a0)
    andi a0, a0, 1
    ret

ferror:
    li a1, 12
    mul a1, a0, a1
    lui a2, %hi(__lasm_streams)
    addi a2, a2, %lo(__lasm_streams)
    add a1, a2, a1
    lbu a1, 10(a1)
    andi a2, a1, 2
    li a1, 1
    bnez a2, .l196_0
    lui a2, %hi(__lasm_unwritten)
    lw a1, %lo(__lasm_unwritten+4)(a2)
    addi a3, a0, -32
    bltz a3, .l196_1
    srl a1, a1, a0
    j .l196_2
.l196_1:
    lw a2, %lo(__lasm_unwritten)(a2)
    srl a2, a2, a0
    not a0, a0
    slli a1, a1, 1
    sll a1, a1, a0
    or a1, a2, a1
.l196_2:
    andi a1, a1, 1
.l196_0:
    mv a0, a1
    ret

clearerr:
    li a1, 12
    mul a1, a0, a1
    lui a2, %hi(__lasm_streams)
    addi a2, a2, %lo(__lasm_streams)
    add a1, a2, a1
    sh zero, 10(a1)
    li a1, 1
    sll a1, a1, a0
    addi a0, a0, -32
    slti a0, a0, 0
    neg a2, a0
    and a2, a2, a1
    addi a0, a0, -1
    and a0, a0, a1
    lui a1, %hi(__lasm_unwritten)
    lw a3, %lo(__lasm_unwritten)(a1)
    lw a4, %lo(__lasm_unwritten+4)(a1)
    not a2, a2
    not a0, a0
    and a2, a3, a2
    and a0, a4, a0
    sw a2, %lo(__lasm_unwritten)(a1)
    sw a0, %lo(__lasm_unwritten+4)(a1)
    ret

rewind:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    mv s0, a0
    li a1, 0
    li a2, 0
    call fseek
    li a0, 12
    mul a0, s0, a0
    lui a1, %hi(__lasm_streams)
    addi a1, a1, %lo(__lasm_streams)
    add a0, a1, a0
    sh zero, 10(a0)
    li a0, 1
    sll a0, a0, s0
    addi s0, s0, -32
    slti a1, s0, 0
    neg a2, a1
    and a2, a2, a0
    addi a1, a1, -1
    and a0, a1, a0
    lui a1, %hi(__lasm_unwritten)
    lw a3, %lo(__lasm_unwritten)(a1)
    lw a4, %lo(__lasm_unwritten+4)(a1)
    not a2, a2
    not a0, a0
    and a2, a3, a2
    and a0, a4, a0
    sw a2, %lo(__lasm_unwritten)(a1)
    sw a0, %lo(__lasm_unwritten+4)(a1)
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    ret

setvbuf:
    li a0, 0
    ret

setbuf:
    ret

setlinebuf:
    ret

strerror:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    mv a2, a0
    lui a0, %hi(__lasm_errors+1)
    addi s0, a0, %lo(__lasm_errors+1)
    li a0, 25
.l202_0:
    lbu a1, -1(s0)
    beq a1, a2, .l202_1
    addi a0, a0, -1
    addi s0, s0, 53
    bnez a0, .l202_0
    lui a0, %hi(__lasm_error_text)
    addi s0, a0, %lo(__lasm_error_text)
    lui a0, %hi(.l202_2)
    addi a1, a0, %lo(.l202_2)
    mv a0, s0
    call sprintf
.l202_1:
    mv a0, s0
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    ret
    .section .rodata
.l202_2:
    .asciz "Unknown error %d"
    .balign 4

perror:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    lui a1, %hi(__lasm_errno)
    lw a1, %lo(__lasm_errno)(a1)
    mv s0, a0
    mv a0, a1
    call strerror
    mv a3, a0
    beqz s0, .l203_0
    lbu a0, 0(s0)
    beqz a0, .l203_0
    lui a0, %hi(.l203_1)
    addi a1, a0, %lo(.l203_1)
    li a0, 2
    mv a2, s0
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    tail fprintf
.l203_0:
    lui a0, %hi(.l203_2)
    addi a1, a0, %lo(.l203_2)
    li a0, 2
    mv a2, a3
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    tail fprintf
    .section .rodata
.l203_1:
    .asciz "%s: %s\n"
.l203_2:
    .asciz "%s\n"
    .balign 4

__lasm_streams:
    .zero 768
    .balign 4

__lasm_errors:
    .byte 0
    .asciz "Success\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 1
    .asciz "Operation not permitted\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 2
    .asciz "No such file or directory\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 5
    .asciz "Input/output error\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 9
    .asciz "Bad file descriptor\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 11
    .asciz "Resource temporarily unavailable\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 12
    .asciz "Cannot allocate memory\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 13
    .asciz "Permission denied\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 14
    .asciz "Bad address\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 16
    .asciz "Device or resource busy\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 17
    .asciz "File exists\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 20
    .asciz "Not a directory\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 21
    .asciz "Is a directory\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 22
    .asciz "Invalid argument\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 24
    .asciz "Too many open files\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 27
    .asciz "File too large\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 28
    .asciz "No space left on device\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 29
    .asciz "Illegal seek\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 30
    .asciz "Read-only file system\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 32
    .asciz "Broken pipe\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 33
    .asciz "Numerical argument out of domain\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 34
    .asciz "Numerical result out of range\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 39
    .asciz "Directory not empty\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 75
    .asciz "Value too large for defined data type\000\000\000\000\000\000\000\000\000\000\000\000\000\000"
    .byte 84
    .asciz "Invalid or incomplete multibyte or wide character\000\000"
    .balign 4

__lasm_error_text:
    .zero 32
    .balign 4

__lasm_checked:
    lui a1, 1048575
    addi a1, a1, 1
    bltu a0, a1, .l207_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l207_0:
    ret

mkdirat:
    li a7, 34
    lui a3, 1048575
    addi a3, a3, 1
    ecall
    bltu a0, a3, .l208_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l208_0:
    ret

mkdir:
    mv a2, a1
    mv a1, a0
    li a7, 34
    li a0, -100
    lui a3, 1048575
    addi a3, a3, 1
    ecall
    bltu a0, a3, .l209_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l209_0:
    ret

unlinkat:
    li a7, 35
    lui a3, 1048575
    addi a3, a3, 1
    ecall
    bltu a0, a3, .l210_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l210_0:
    ret

rmdir:
    mv a1, a0
    li a7, 35
    li a2, 512
    li a0, -100
    lui a3, 1048575
    addi a3, a3, 1
    ecall
    bltu a0, a3, .l211_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l211_0:
    ret

renameat:
    li a7, 276
    lui a4, 1048575
    addi a6, a4, 1
    li a4, 0
    li a5, 0
    ecall
    bltu a0, a6, .l212_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l212_0:
    ret

chdir:
    li a7, 49
    lui a1, 1048575
    addi a3, a1, 1
    li a1, 0
    li a2, 0
    ecall
    bltu a0, a3, .l213_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l213_0:
    ret

fchdir:
    li a7, 50
    lui a1, 1048575
    addi a3, a1, 1
    li a1, 0
    li a2, 0
    ecall
    bltu a0, a3, .l214_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l214_0:
    ret

getcwd:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    sw s1, 4(sp)
    mv s1, a1
    beqz a0, .l215_0
    beqz s1, .l215_1
    mv a3, a0
    li s0, 0
    j .l215_2
.l215_0:
    bnez s1, .l215_3
    lui s1, 1
.l215_3:
    mv a0, s1
    call malloc
    mv a3, a0
    mv s0, a0
    beqz a0, .l215_4
.l215_2:
    li a7, 17
    lui a0, 1048575
    addi a4, a0, 1
    mv a1, s1
    li a2, 0
    mv a0, a3
    ecall
    bltu a0, a4, .l215_5
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    j .l215_6
.l215_5:
    bltz a0, .l215_6
    beqz s0, .l215_7
    mv a0, s0
    call strlen
    addi a1, a0, 1
    mv a0, s0
    lw ra, 12(sp)
    lw s0, 8(sp)
    lw s1, 4(sp)
    addi sp, sp, 16
    tail realloc
.l215_6:
    mv a0, s0
    call free
.l215_4:
    li a3, 0
    j .l215_7
.l215_1:
    li a3, 0
    lui a0, %hi(__lasm_errno)
    li a1, 22
    sw a1, %lo(__lasm_errno)(a0)
.l215_7:
    mv a0, a3
    lw ra, 12(sp)
    lw s0, 8(sp)
    lw s1, 4(sp)
    addi sp, sp, 16
    ret

faccessat:
    li a7, 48
    lui a3, 1048575
    addi a3, a3, 1
    ecall
    bltu a0, a3, .l216_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l216_0:
    ret

access:
    mv a2, a1
    mv a1, a0
    li a7, 48
    li a0, -100
    lui a3, 1048575
    addi a3, a3, 1
    ecall
    bltu a0, a3, .l217_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l217_0:
    ret

fchmodat:
    li a7, 53
    lui a3, 1048575
    addi a3, a3, 1
    ecall
    bltu a0, a3, .l218_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l218_0:
    ret

chmod:
    mv a2, a1
    mv a1, a0
    li a7, 53
    li a0, -100
    lui a3, 1048575
    addi a3, a3, 1
    ecall
    bltu a0, a3, .l219_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l219_0:
    ret

fchmod:
    li a7, 52
    lui a2, 1048575
    addi a3, a2, 1
    li a2, 0
    ecall
    bltu a0, a3, .l220_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l220_0:
    ret

umask:
    li a7, 166
    li a1, 0
    li a2, 0
    ecall
    ret

truncate:
    srai a2, a1, 31
    li a7, 45
    lui a3, 1048575
    addi a3, a3, 1
    ecall
    bltu a0, a3, .l222_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l222_0:
    ret

ftruncate:
    srai a2, a1, 31
    li a7, 46
    lui a3, 1048575
    addi a3, a3, 1
    ecall
    bltu a0, a3, .l223_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l223_0:
    ret

truncate64:
    srai a3, a1, 31
    xor a2, a3, a2
    seqz a2, a2
    addi a2, a2, -1
    or a1, a2, a1
    srai a2, a1, 31
    li a7, 45
    lui a3, 1048575
    addi a3, a3, 1
    ecall
    bltu a0, a3, .l224_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l224_0:
    ret

ftruncate64:
    srai a3, a1, 31
    xor a2, a3, a2
    seqz a2, a2
    addi a2, a2, -1
    or a1, a2, a1
    srai a2, a1, 31
    li a7, 46
    lui a3, 1048575
    addi a3, a3, 1
    ecall
    bltu a0, a3, .l225_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l225_0:
    ret

dup:
    li a7, 23
    lui a1, 1048575
    addi a3, a1, 1
    li a1, 0
    li a2, 0
    ecall
    bltu a0, a3, .l226_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l226_0:
    ret

dup3:
    li a7, 24
    lui a3, 1048575
    addi a3, a3, 1
    ecall
    bltu a0, a3, .l227_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l227_0:
    ret

dup2:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    mv s0, a0
    bne a0, a1, .l228_0
    li a7, 23
    lui a0, 1048575
    addi a3, a0, 1
    li a1, 0
    li a2, 0
    mv a0, s0
    ecall
    bltu a0, a3, .l228_1
    neg a0, a0
    j .l228_2
.l228_0:
    li a7, 24
    lui a0, 1048575
    addi a3, a0, 1
    li a2, 0
    mv a0, s0
    ecall
    mv s0, a0
    bltu a0, a3, .l228_3
    neg a0, s0
.l228_2:
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
.l228_4:
    li s0, -1
    j .l228_3
.l228_1:
    bltz a0, .l228_4
    call close
.l228_3:
    mv a0, s0
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    ret

__lasm_statx:
    mv a4, a3
    li a7, 291
    li a3, 2047
    lui a5, 1048575
    addi a6, a5, 1
    li a5, 0
    ecall
    bltu a0, a6, .l229_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l229_0:
    ret

fstatat:
    addi sp, sp, -272
    sw ra, 268(sp)
    sw s0, 264(sp)
    mv a4, a3
    mv s0, a2
    addi a3, sp, 8
    mv a2, a4
    call __lasm_statx
    bltz a0, .l230_0
    li a0, 0
    lw a1, 40(sp)
    lw a2, 44(sp)
    lhu a3, 36(sp)
    lw a4, 24(sp)
    lw a5, 28(sp)
    lw a6, 32(sp)
    lw a7, 48(sp)
    lw t0, 52(sp)
    lw t1, 12(sp)
    lw t2, 56(sp)
    li t3, 1
    sw t3, 0(s0)
    lw t3, 60(sp)
    sw zero, 4(s0)
    sw a2, 12(s0)
    sw a1, 8(s0)
    sw a3, 16(s0)
    sw a4, 20(s0)
    sw a5, 24(s0)
    sw a6, 28(s0)
    sw zero, 36(s0)
    sw zero, 32(s0)
    sw t0, 44(s0)
    sw a7, 40(s0)
    sw zero, 52(s0)
    sw t1, 48(s0)
    lw a1, 72(sp)
    lw a2, 76(sp)
    sw t3, 60(s0)
    sw t2, 56(s0)
    sw a1, 64(s0)
    sw a2, 68(s0)
    lw a1, 80(sp)
    lw a2, 120(sp)
    lw a3, 124(sp)
    sw zero, 76(s0)
    sw a1, 72(s0)
    sw a2, 80(s0)
    sw a3, 84(s0)
    lw a1, 128(sp)
    sw zero, 92(s0)
    lw a2, 108(sp)
    lw a3, 104(sp)
    sw a1, 88(s0)
    lw a1, 112(sp)
    sw a2, 100(s0)
    sw a3, 96(s0)
    sw zero, 108(s0)
    sw a1, 104(s0)
    j .l230_1
.l230_0:
    li a0, -1
.l230_1:
    lw ra, 268(sp)
    lw s0, 264(sp)
    addi sp, sp, 272
    ret

fstatat64:
    tail fstatat

stat:
    mv a2, a0
    li a0, -100
    mv a3, a1
    mv a1, a2
    mv a2, a3
    li a3, 0
    tail fstatat

lstat:
    mv a2, a0
    li a0, -100
    mv a3, a1
    mv a1, a2
    mv a2, a3
    li a3, 0
    tail fstatat

fstat:
    lui a2, %hi(.l234_0)
    addi a2, a2, %lo(.l234_0)
    lui a3, 1
    mv a4, a1
    mv a1, a2
    mv a2, a4
    tail fstatat
    .section .rodata
.l234_0:
    .zero 1
    .balign 4

__xstat:
    li a0, -100
    li a3, 0
    tail fstatat

__lxstat:
    li a0, -100
    li a3, 0
    tail fstatat

__fxstat:
    lui a0, %hi(.l237_0)
    addi a4, a0, %lo(.l237_0)
    lui a3, 1
    mv a0, a1
    mv a1, a4
    tail fstatat
    .section .rodata
.l237_0:
    .zero 1
    .balign 4

stat64:
    mv a2, a0
    li a0, -100
    mv a3, a1
    mv a1, a2
    mv a2, a3
    li a3, 0
    tail fstatat

lstat64:
    mv a2, a0
    li a0, -100
    mv a3, a1
    mv a1, a2
    mv a2, a3
    li a3, 0
    tail fstatat

fstat64:
    lui a2, %hi(.l240_0)
    addi a2, a2, %lo(.l240_0)
    lui a3, 1
    mv a4, a1
    mv a1, a2
    mv a2, a4
    tail fstatat
    .section .rodata
.l240_0:
    .zero 1
    .balign 4

isatty:
    addi sp, sp, -272
    sw ra, 268(sp)
    lui a1, %hi(.l241_0)
    addi a1, a1, %lo(.l241_0)
    lui a2, 1
    addi a3, sp, 8
    call __lasm_statx
    bltz a0, .l241_1
    lhu a0, 36(sp)
    srli a1, a0, 12
    li a2, 2
    li a0, 1
    beq a1, a2, .l241_2
    li a0, 0
    lui a1, %hi(__lasm_errno)
    li a2, 25
    sw a2, %lo(__lasm_errno)(a1)
    j .l241_2
.l241_1:
    li a0, 0
.l241_2:
    lw ra, 268(sp)
    addi sp, sp, 272
    ret
    .section .rodata
.l241_0:
    .zero 1
    .balign 4

fdopendir:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    mv s0, a0
    lui a0, 1
    addi a0, a0, -2032
    call malloc
    beqz a0, .l242_0
    sw s0, 0(a0)
    sw zero, 12(a0)
    sw zero, 8(a0)
    sw zero, 4(a0)
.l242_0:
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    ret

opendir:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    mv a1, a0
    li a0, -100
    lui a2, 16
    li a3, 0
    call __lasm_openat
    bltz a0, .l243_0
    mv s0, a0
    lui a0, 1
    addi a0, a0, -2032
    call malloc
    beqz a0, .l243_1
    sw s0, 0(a0)
    sw zero, 12(a0)
    sw zero, 8(a0)
    sw zero, 4(a0)
    j .l243_2
.l243_1:
    mv a0, s0
    call close
.l243_0:
    li a0, 0
.l243_2:
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    ret

closedir:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    lw s0, 0(a0)
    call free
    mv a0, s0
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    tail close

dirfd:
    lw a0, 0(a0)
    ret

readdir64:
    mv a3, a0
    lw a0, 4(a0)
    lw a1, 8(a3)
    blt a0, a1, .l246_0
    sw zero, 4(a3)
    lw a0, 0(a3)
    addi a1, a3, 16
    li a2, 1
    slli a2, a2, 11
    li a7, 61
    lui a4, 1048575
    addi a4, a4, 1
    ecall
    bltu a0, a4, .l246_1
    li a1, 0
    neg a0, a0
    lui a2, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a2)
    li a0, -1
    sw a0, 8(a3)
    j .l246_2
.l246_1:
    sw a0, 8(a3)
    blez a0, .l246_3
    lw a0, 4(a3)
.l246_0:
    add a1, a3, a0
    lhu a2, 32(a1)
    lw a4, 24(a1)
    addi a1, a1, 16
    add a0, a0, a2
    sw a0, 4(a3)
    sw a4, 12(a3)
.l246_2:
    mv a0, a1
    ret
.l246_3:
    li a1, 0
    j .l246_2

readdir:
    tail readdir64

telldir:
    lw a0, 12(a0)
    ret

seekdir:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    sw s1, 4(sp)
    mv s0, a0
    lw a0, 0(a0)
    mv s1, a1
    li a2, 0
    call lseek
    sw s1, 12(s0)
    sw zero, 8(s0)
    sw zero, 4(s0)
    lw ra, 12(sp)
    lw s0, 8(sp)
    lw s1, 4(sp)
    addi sp, sp, 16
    ret

rewinddir:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    mv s0, a0
    lw a0, 0(a0)
    li a1, 0
    li a2, 0
    call lseek
    sw zero, 12(s0)
    sw zero, 8(s0)
    sw zero, 4(s0)
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    ret

alphasort64:
    lw a0, 0(a0)
    lw a1, 0(a1)
    addi a0, a0, 19
    addi a1, a1, 19
    tail strcmp

scandir64:
    addi sp, sp, -48
    sw ra, 44(sp)
    sw s0, 40(sp)
    sw s1, 36(sp)
    sw s2, 32(sp)
    sw s3, 28(sp)
    sw s4, 24(sp)
    sw s5, 20(sp)
    sw s6, 16(sp)
    sw s7, 12(sp)
    mv s1, a3
    mv s4, a2
    mv s0, a1
    call opendir
    beqz a0, .l252_0
    mv s5, a0
    li s3, 0
    li s2, 0
    li s7, 0
.l252_1:
    mv a0, s5
    call readdir64
    beqz a0, .l252_2
    mv s6, a0
    beqz s4, .l252_3
    mv a0, s6
    jalr s4
    beqz a0, .l252_1
.l252_3:
    bne s2, s7, .l252_4
    bnez s2, .l252_5
    li s7, 16
    j .l252_6
.l252_5:
    slli s7, s2, 1
.l252_6:
    slli a1, s7, 2
    mv a0, s3
    call realloc
    mv s3, a0
.l252_4:
    lhu a0, 16(s6)
    call malloc
    slli a1, s2, 2
    lhu a2, 16(s6)
    add a1, s3, a1
    sw a0, 0(a1)
    addi s2, s2, 1
    mv a1, s6
    call memcpy
    j .l252_1
.l252_2:
    lw s4, 0(s5)
    mv a0, s5
    call free
    mv a0, s4
    call close
    beqz s1, .l252_7
    li a2, 4
    mv a0, s3
    mv a1, s2
    mv a3, s1
    call qsort
.l252_7:
    sw s3, 0(s0)
    j .l252_8
.l252_0:
    li s2, -1
.l252_8:
    mv a0, s2
    lw ra, 44(sp)
    lw s0, 40(sp)
    lw s1, 36(sp)
    lw s2, 32(sp)
    lw s3, 28(sp)
    lw s4, 24(sp)
    lw s5, 20(sp)
    lw s6, 16(sp)
    lw s7, 12(sp)
    addi sp, sp, 48
    ret

alphasort:
    lw a0, 0(a0)
    lw a1, 0(a1)
    addi a0, a0, 19
    addi a1, a1, 19
    tail strcmp

scandir:
    tail scandir64

__lasm_unique:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    sw s1, 4(sp)
    mv s1, a1
    mv s0, a0
    call strlen
    mv a1, a0
    li a0, 0
    bltz s1, .l255_0
    sub a1, a1, s1
    li a2, 6
    blt a1, a2, .l255_0
    add s0, s0, a1
    addi a0, s0, -6
    li a1, -6
    li a2, 88
.l255_1:
    add a3, s0, a1
    lbu a3, 0(a3)
    bne a3, a2, .l255_2
    addi a1, a1, 1
    bnez a1, .l255_1
    j .l255_0
.l255_2:
    li a0, 0
.l255_0:
    lw ra, 12(sp)
    lw s0, 8(sp)
    lw s1, 4(sp)
    addi sp, sp, 16
    ret

__lasm_letters:
    lui a1, %hi(__lasm_name_seed)
    lw a2, %lo(__lasm_name_seed)(a1)
    lui a3, 406
    addi a3, a3, 1549
    mul a4, a2, a3
    lui a2, 247535
    addi a2, a2, 863
    add a4, a4, a2
    sw a4, %lo(__lasm_name_seed)(a1)
    addi a1, a0, 6
    lui a2, 322639
    addi a2, a2, -945
    li a3, 26
.l256_0:
    mulhu a5, a4, a2
    srli a5, a5, 3
    mul a6, a5, a3
    sub a4, a4, a6
    addi a4, a4, 97
    sb a4, 0(a0)
    addi a0, a0, 1
    mv a4, a5
    bne a0, a1, .l256_0
    ret

mkostemps:
    addi sp, sp, -32
    sw ra, 28(sp)
    sw s0, 24(sp)
    sw s1, 20(sp)
    sw s2, 16(sp)
    sw s3, 12(sp)
    sw s4, 8(sp)
    mv s2, a2
    mv s0, a0
    call __lasm_unique
    beqz a0, .l257_0
    mv s1, a0
    ori s2, s2, 194
    lui s3, %hi(__lasm_errno)
    li s4, 17
.l257_1:
    mv a0, s1
    call __lasm_letters
    li a0, -100
    li a3, 384
    mv a1, s0
    mv a2, s2
    call __lasm_openat
    bgez a0, .l257_2
    lw a1, %lo(__lasm_errno)(s3)
    beq a1, s4, .l257_1
    j .l257_2
.l257_0:
    lui a0, %hi(__lasm_errno)
    li a1, 22
    sw a1, %lo(__lasm_errno)(a0)
    li a0, -1
.l257_2:
    lw ra, 28(sp)
    lw s0, 24(sp)
    lw s1, 20(sp)
    lw s2, 16(sp)
    lw s3, 12(sp)
    lw s4, 8(sp)
    addi sp, sp, 32
    ret

mkstemps:
    li a2, 0
    tail mkostemps

mkostemp:
    mv a2, a1
    li a1, 0
    tail mkostemps

mkstemp:
    li a1, 0
    li a2, 0
    tail mkostemps

mkstemp64:
    li a1, 0
    li a2, 0
    tail mkostemps

mkdtemp:
    addi sp, sp, -32
    sw ra, 28(sp)
    sw s0, 24(sp)
    sw s1, 20(sp)
    sw s2, 16(sp)
    sw s3, 12(sp)
    sw s4, 8(sp)
    mv s0, a0
    li a1, 0
    call __lasm_unique
    beqz a0, .l262_0
    mv s1, a0
    lui s2, 1048575
    addi s2, s2, 1
    lui s3, %hi(__lasm_errno)
    li s4, 17
.l262_1:
    mv a0, s1
    call __lasm_letters
    li a7, 34
    li a2, 448
    li a0, -100
    mv a1, s0
    ecall
    bltu a0, s2, .l262_2
    neg a0, a0
    sw a0, %lo(__lasm_errno)(s3)
    beq a0, s4, .l262_1
    j .l262_3
.l262_2:
    beqz a0, .l262_4
    lw a0, %lo(__lasm_errno)(s3)
    beq a0, s4, .l262_1
.l262_3:
    li s0, 0
    j .l262_4
.l262_0:
    li s0, 0
    lui a0, %hi(__lasm_errno)
    li a1, 22
    sw a1, %lo(__lasm_errno)(a0)
.l262_4:
    mv a0, s0
    lw ra, 28(sp)
    lw s0, 24(sp)
    lw s1, 20(sp)
    lw s2, 16(sp)
    lw s3, 12(sp)
    lw s4, 8(sp)
    addi sp, sp, 32
    ret

tmpnam:
    addi sp, sp, -32
    sw ra, 28(sp)
    sw s0, 24(sp)
    sw s1, 20(sp)
    sw s2, 16(sp)
    sw s3, 12(sp)
    beqz a0, .l263_0
    mv s0, a0
    j .l263_1
.l263_0:
    lui a0, %hi(__lasm_temporary)
    addi s0, a0, %lo(__lasm_temporary)
.l263_1:
    addi s1, s0, 9
    lui a0, %hi(.l263_2)
    addi s2, a0, %lo(.l263_2)
    lui s3, 1048575
    addi s3, s3, 1
.l263_3:
    li a2, 16
    mv a0, s0
    mv a1, s2
    call memcpy
    mv a0, s1
    call __lasm_letters
    li a7, 48
    li a0, -100
    mv a1, s0
    li a2, 0
    ecall
    bgeu a0, s3, .l263_4
    beqz a0, .l263_3
    j .l263_5
.l263_4:
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
.l263_5:
    mv a0, s0
    lw ra, 28(sp)
    lw s0, 24(sp)
    lw s1, 20(sp)
    lw s2, 16(sp)
    lw s3, 12(sp)
    addi sp, sp, 32
    ret
    .section .rodata
.l263_2:
    .asciz "/tmp/fileXXXXXX"
    .balign 4

tmpfile:
    addi sp, sp, -32
    sw ra, 28(sp)
    sw s0, 24(sp)
    lui a0, 1414
    addi a0, a0, -1960
    sw a0, 20(sp)
    lui a0, 361862
    addi a0, a0, -1947
    sw a0, 16(sp)
    lui a0, 444054
    addi a0, a0, 1583
    sw a0, 12(sp)
    lui a0, 460503
    addi a0, a0, 1071
    sw a0, 8(sp)
    addi a0, sp, 8
    li a1, 0
    li a2, 0
    call mkostemps
    bltz a0, .l264_0
    mv s0, a0
    addi a0, sp, 8
    call unlink
    lui a0, %hi(.l264_1)
    addi a1, a0, %lo(.l264_1)
    mv a0, s0
    call fdopen
    j .l264_2
.l264_0:
    li a0, 0
.l264_2:
    lw ra, 28(sp)
    lw s0, 24(sp)
    addi sp, sp, 32
    ret
    .section .rodata
.l264_1:
    .asciz "w+"
    .balign 4

tmpfile64:
    tail tmpfile

__lasm_name_seed:
    .word 0
    .balign 4

__lasm_temporary:
    .zero 20
    .balign 4

__lasm_fives:
    li a2, 13
    blt a1, a2, .l268_0
    addi a2, a0, 4
    lui a3, 298023
    addi a3, a3, 917
    li a4, 25
.l268_1:
    lw a6, 0(a0)
    mv a5, a1
    blez a6, .l268_2
    li a7, 0
    li t2, 0
    slli a1, a6, 2
    add t0, a2, a1
    mv t1, a2
.l268_3:
    lw t3, 0(t1)
    mulhu t4, t3, a3
    mul t3, t3, a3
    add a7, t3, a7
    sltu t3, a7, t3
    add t2, t4, t2
    sw a7, 0(t1)
    addi t1, t1, 4
    add a7, t2, t3
    li t2, 0
    bne t1, t0, .l268_3
    beqz a7, .l268_2
    addi a6, a6, 1
    sw a6, 0(a0)
    add a1, a0, a1
    sw a7, 4(a1)
.l268_2:
    addi a1, a5, -13
    blt a4, a5, .l268_1
.l268_0:
    li a2, 1
    beqz a1, .l268_4
.l268_5:
    addi a1, a1, -1
    slli a3, a2, 2
    add a2, a3, a2
    bnez a1, .l268_5
.l268_4:
    lw a1, 0(a0)
    blez a1, .l268_6
    li a4, 0
    li a7, 0
    addi a5, a0, 4
    slli a3, a1, 2
    add a6, a5, a3
.l268_7:
    lw t0, 0(a5)
    mulhu t1, t0, a2
    mul t0, t0, a2
    add a4, t0, a4
    sltu t0, a4, t0
    add a7, t1, a7
    sw a4, 0(a5)
    addi a5, a5, 4
    add a4, a7, t0
    li a7, 0
    bne a5, a6, .l268_7
    beqz a4, .l268_6
    addi a1, a1, 1
    sw a1, 0(a0)
    add a0, a0, a3
    sw a4, 4(a0)
.l268_6:
    ret

__lasm_raise:
    lw a2, 0(a0)
    slli a2, a2, 2
    add a2, a0, a2
    sw zero, 4(a2)
    lw a7, 0(a0)
    srai a2, a1, 31
    srli a2, a2, 27
    add a3, a1, a2
    srai a2, a3, 5
    bltz a7, .l269_0
    andi a3, a3, -32
    sub a3, a1, a3
    li a4, 32
    sub a4, a4, a3
    addi a5, a7, 1
    add a6, a7, a2
    slli a6, a6, 2
    add a6, a6, a0
    addi a6, a6, 4
    slli a7, a7, 2
    add a7, a7, a0
    addi a7, a7, 4
    li t0, 1
.l269_1:
    li t1, 0
    beqz a3, .l269_2
    beq a5, t0, .l269_2
    lw t1, -4(a7)
    srl t1, t1, a4
.l269_2:
    lw t2, 0(a7)
    sll t2, t2, a3
    or t1, t1, t2
    sw t1, 0(a6)
    addi a5, a5, -1
    addi a6, a6, -4
    addi a7, a7, -4
    bgtz a5, .l269_1
.l269_0:
    li a3, 32
    blt a1, a3, .l269_3
    addi a1, a0, 4
    slli a3, a2, 2
    add a3, a1, a3
.l269_4:
    sw zero, 0(a1)
    addi a1, a1, 4
    bne a1, a3, .l269_4
.l269_3:
    lw a1, 0(a0)
    add a1, a1, a2
    slli a2, a1, 2
    add a2, a0, a2
    lw a2, 4(a2)
    snez a2, a2
    add a1, a1, a2
    sw a1, 0(a0)
    ret

__lasm_round:
    addi sp, sp, -64
    sw ra, 60(sp)
    sw s0, 56(sp)
    sw s1, 52(sp)
    sw s2, 48(sp)
    sw s3, 44(sp)
    sw s4, 40(sp)
    sw s5, 36(sp)
    sw s6, 32(sp)
    sw s7, 28(sp)
    sw s8, 24(sp)
    sw s9, 20(sp)
    sw s10, 16(sp)
    sw s11, 12(sp)
    mv s1, a0
    lw a0, 0(a0)
    slli a5, a0, 2
    add a5, a5, s1
    lw a5, 0(a5)
    mv s3, a1
    slli a0, a0, 5
    srli a1, a5, 1
    or a1, a5, a1
    srli a5, a1, 2
    or a1, a1, a5
    srli a5, a1, 4
    or a1, a1, a5
    srli a5, a1, 8
    or a1, a1, a5
    srli a5, a1, 16
    or a1, a1, a5
    not a1, a1
    srli a5, a1, 1
    lui a6, 349525
    addi a6, a6, 1365
    and a5, a5, a6
    sub a1, a1, a5
    lui a5, 209715
    addi a5, a5, 819
    and a7, a1, a5
    srli a1, a1, 2
    and a1, a1, a5
    add a1, a7, a1
    srli a7, a1, 4
    add a1, a1, a7
    lui a7, 61681
    addi a7, a7, -241
    and a1, a1, a7
    lw t0, 0(s3)
    lui t1, 4112
    addi t1, t1, 257
    mul a1, a1, t1
    slli t2, t0, 2
    add t2, t2, s3
    lw t2, 0(t2)
    srli a1, a1, 24
    sub a0, a0, a1
    slli t0, t0, 5
    srli a1, t2, 1
    or a1, t2, a1
    srli t2, a1, 2
    or a1, a1, t2
    srli t2, a1, 4
    or a1, a1, t2
    srli t2, a1, 8
    or a1, a1, t2
    srli t2, a1, 16
    or a1, a1, t2
    not a1, a1
    srli t2, a1, 1
    and a6, t2, a6
    sub a1, a1, a6
    and a6, a1, a5
    srli a1, a1, 2
    and a1, a1, a5
    add a1, a6, a1
    srli a5, a1, 4
    add a1, a1, a5
    and a1, a1, a7
    mul a1, a1, t1
    srli a1, a1, 24
    sub s4, a1, t0
    add s4, s4, a0
    mv s2, a4
    mv s0, a3
    mv s5, a2
    bltz s4, .l270_0
    mv a0, s3
    mv a1, s4
    j .l270_1
.l270_0:
    neg a1, s4
    mv a0, s1
.l270_1:
    call __lasm_raise
    lw a2, 0(s1)
    lw a0, 0(s3)
    mv a1, a2
    blt a0, a2, .l270_2
    mv a1, a0
.l270_2:
    add a0, s4, s5
.l270_3:
    addi a3, a2, 1
    sw a3, 0(s1)
    slli a2, a2, 2
    add a2, s1, a2
    sw zero, 4(a2)
    lw a2, 0(s1)
    bge a1, a2, .l270_3
    j .l270_4
.l270_5:
    addi a3, a2, 1
    sw a3, 0(s3)
    slli a2, a2, 2
    add a2, s3, a2
    sw zero, 4(a2)
.l270_4:
    lw a2, 0(s3)
    bge a1, a2, .l270_5
    addi a2, a1, 1
    slti a3, a2, 1
    neg a5, a3
    and a5, a5, a1
    addi a7, a1, 2
    slli a4, a1, 2
    addi a4, a4, 4
    add t2, s3, a4
    add t1, s1, a4
    li t0, 1
.l270_6:
    addi a7, a7, -1
    bge t0, a7, .l270_7
    lw a3, 0(t1)
    lw a6, 0(t2)
    addi t2, t2, -4
    addi t1, t1, -4
    beq a3, a6, .l270_6
    bgez a1, .l270_8
    j .l270_9
.l270_7:
    slli a6, a5, 2
    add a3, s1, a6
    lw a3, 4(a3)
    add a6, s3, a6
    lw a6, 4(a6)
    bltz a1, .l270_9
.l270_8:
    li t0, 0
    li t3, 0
    addi a7, s1, 4
    addi t1, s3, 4
    mv t2, a2
.l270_10:
    lw t4, 0(a7)
    bltu a3, a6, .l270_11
    lw t5, 0(t1)
    add t5, t3, t5
    sltu t3, t5, t3
    sltu t6, t4, t5
    add t3, t3, t6
    neg t3, t3
    sub t4, t4, t5
    srli t3, t3, 31
.l270_11:
    slli t5, t4, 1
    or t0, t5, t0
    sw t0, 0(a7)
    srli t0, t4, 31
    addi t2, t2, -1
    addi a7, a7, 4
    addi t1, t1, 4
    bnez t2, .l270_10
.l270_9:
    bgeu a3, a6, .l270_12
    addi a7, a1, 2
    add t2, s3, a4
    add t1, s1, a4
    li t0, 1
.l270_13:
    addi a7, a7, -1
    bge t0, a7, .l270_14
    lw a3, 0(t1)
    lw a6, 0(t2)
    addi t2, t2, -4
    addi t1, t1, -4
    beq a3, a6, .l270_13
    bgez a1, .l270_15
    j .l270_16
.l270_14:
    slli a6, a5, 2
    add a3, s1, a6
    lw a3, 4(a3)
    add a6, s3, a6
    lw a6, 4(a6)
    bltz a1, .l270_16
.l270_15:
    li t0, 0
    li t3, 0
    addi a7, s1, 4
    addi t1, s3, 4
    mv t2, a2
.l270_17:
    lw t4, 0(a7)
    bltu a3, a6, .l270_18
    lw t5, 0(t1)
    add t5, t3, t5
    sltu t3, t5, t3
    sltu t6, t4, t5
    add t3, t3, t6
    neg t3, t3
    sub t4, t4, t5
    srli t3, t3, 31
.l270_18:
    slli t5, t4, 1
    or t0, t5, t0
    sw t0, 0(a7)
    srli t0, t4, 31
    addi t2, t2, -1
    addi a7, a7, 4
    addi t1, t1, 4
    bnez t2, .l270_17
.l270_16:
    addi a0, a0, -1
.l270_12:
    sw zero, 12(s2)
    sw zero, 8(s2)
    sw zero, 4(s2)
    sw zero, 0(s2)
    lw a3, 4(s0)
    lw a6, 0(s0)
    slt a7, a0, a3
    sub t0, a0, a3
    neg a7, a7
    and a7, a7, t0
    add a6, a7, a6
    bltz a6, .l270_19
    beqz a6, .l270_20
    li a7, 0
    slli t2, a5, 2
    addi a5, s1, 4
    add t0, a5, t2
    addi t1, s3, 4
    add t2, t1, t2
    addi t3, a1, 2
    add s3, s3, a4
    add a4, s1, a4
    li t4, 1
    li t5, 1
.l270_21:
    lw t6, 8(s2)
    lw s4, 12(s2)
    srli s5, t6, 31
    lw s6, 4(s2)
    slli s4, s4, 1
    or s4, s4, s5
    sw s4, 12(s2)
    srli s4, s6, 31
    lw s5, 0(s2)
    slli t6, t6, 1
    or t6, t6, s4
    sw t6, 8(s2)
    srli t6, s5, 31
    slli s6, s6, 1
    or t6, s6, t6
    sw t6, 4(s2)
    slli s5, s5, 1
    or t5, s5, t5
    sw t5, 0(s2)
    mv s4, a4
    mv s6, s3
    mv s5, t3
.l270_22:
    addi s5, s5, -1
    bge t4, s5, .l270_23
    lw t5, 0(s4)
    lw t6, 0(s6)
    addi s6, s6, -4
    addi s4, s4, -4
    beq t5, t6, .l270_22
    bgez a1, .l270_24
    j .l270_25
.l270_23:
    lw t5, 0(t0)
    lw t6, 0(t2)
    bltz a1, .l270_25
.l270_24:
    li s5, 0
    li s8, 0
    mv s4, t1
    mv s6, a5
    mv s7, a2
.l270_26:
    lw s9, 0(s6)
    bltu t5, t6, .l270_27
    lw s10, 0(s4)
    add s10, s8, s10
    sltu s8, s10, s8
    sltu s11, s9, s10
    add s8, s8, s11
    neg s8, s8
    sub s9, s9, s10
    srli s8, s8, 31
.l270_27:
    slli s10, s9, 1
    or s5, s10, s5
    sw s5, 0(s6)
    srli s5, s9, 31
    addi s7, s7, -1
    addi s6, s6, 4
    addi s4, s4, 4
    bnez s7, .l270_26
.l270_25:
    sltu t5, t5, t6
    addi a7, a7, 1
    xori t5, t5, 1
    blt a7, a6, .l270_21
    j .l270_28
.l270_19:
    lui a0, %hi(__lasm_errno)
    li a1, 34
    sw a1, %lo(__lasm_errno)(a0)
    mv a0, a3
    j .l270_29
.l270_20:
    li t5, 1
.l270_28:
    li a2, 0
    bltz a1, .l270_30
    addi a1, a1, 1
    addi s1, s1, 4
.l270_31:
    lw a4, 0(s1)
    or a2, a4, a2
    addi a1, a1, -1
    addi s1, s1, 4
    bnez a1, .l270_31
.l270_30:
    bge a0, a3, .l270_32
    or a1, t5, a2
    beqz a1, .l270_33
    lui a1, %hi(__lasm_errno)
    li a4, 34
    sw a4, %lo(__lasm_errno)(a1)
.l270_32:
    beqz t5, .l270_33
    bnez a2, .l270_34
    lbu a1, 0(s2)
    andi a1, a1, 1
    beqz a1, .l270_33
.l270_34:
    li a2, 3
    mv a1, s2
.l270_35:
    lw a5, 0(a1)
    addi a5, a5, 1
    sw a5, 0(a1)
    bnez a5, .l270_33
    mv a4, a2
    addi a2, a2, -1
    addi a1, a1, 4
    bnez a4, .l270_35
.l270_33:
    lw a1, 0(s0)
    srai a2, a1, 31
    srli a2, a2, 27
    add a2, a1, a2
    srai a2, a2, 5
    slli a2, a2, 2
    add a2, s2, a2
    lw a2, 0(a2)
    lw a4, 8(s0)
    srl a1, a2, a1
    andi a1, a1, 1
    add a1, a1, a0
    bge a4, a1, .l270_36
    lui a0, %hi(__lasm_errno)
    li a1, 34
    sw a1, %lo(__lasm_errno)(a0)
    lui a0, 524288
    addi a0, a0, -1
    j .l270_29
.l270_36:
    bge a0, a3, .l270_29
    lw a0, 4(s0)
.l270_29:
    lw ra, 60(sp)
    lw s0, 56(sp)
    lw s1, 52(sp)
    lw s2, 48(sp)
    lw s3, 44(sp)
    lw s4, 40(sp)
    lw s5, 36(sp)
    lw s6, 32(sp)
    lw s7, 28(sp)
    lw s8, 24(sp)
    lw s9, 20(sp)
    lw s10, 16(sp)
    lw s11, 12(sp)
    addi sp, sp, 64
    ret

__lasm_read:
    addi sp, sp, -2032
    sw ra, 2028(sp)
    sw s0, 2024(sp)
    sw s1, 2020(sp)
    sw s2, 2016(sp)
    sw s3, 2012(sp)
    sw s4, 2008(sp)
    sw s5, 2004(sp)
    sw s6, 2000(sp)
    sw s7, 1996(sp)
    sw s8, 1992(sp)
    sw s9, 1988(sp)
    sw s10, 1984(sp)
    sw s11, 1980(sp)
    lui a4, 2
    addi a4, a4, 240
    sub sp, sp, a4
    mv s0, a3
    mv s1, a2
    sw zero, 0(a3)
    sw a0, 28(a3)
    bgeu a0, a1, .l271_0
    lbu a2, 0(a0)
    addi a2, a2, -45
    seqz a2, a2
    sw a2, 4(s0)
    lbu a2, 0(a0)
    li a3, 43
    beq a2, a3, .l271_1
    li a3, 45
    bne a2, a3, .l271_2
.l271_1:
    addi a0, a0, 1
    j .l271_2
.l271_0:
    sw zero, 4(s0)
.l271_2:
    li a5, 0
    lui a2, 1
    addi a2, a2, 1112
    add a2, sp, a2
    sub a3, a1, a0
    sltu a4, a1, a3
    addi a4, a4, -1
    and a4, a4, a3
    li t0, 105
    lui a6, %hi(.l271_3)
    addi a6, a6, %lo(.l271_3)
    li a7, 8
.l271_4:
    beq a4, a5, .l271_5
    add t1, a0, a5
    lbu t1, 0(t1)
    addi t2, t1, -65
    sltiu t2, t2, 26
    slli t2, t2, 5
    add t1, t1, t2
    andi t0, t0, 255
    bne t1, t0, .l271_6
    add t0, a6, a5
    lbu t0, 1(t0)
    addi t1, a5, 1
    mv a5, t1
    bne t1, a7, .l271_4
    li a1, 2
    sw a1, 0(s0)
    j .l271_7
.l271_5:
    mv a5, a4
.l271_6:
    li a6, 2
    bgeu a6, a5, .l271_8
    sw a6, 0(s0)
    li a2, 8
    li a1, 3
    bne a5, a2, .l271_9
.l271_7:
    li a1, 8
.l271_9:
    add a0, a0, a1
.l271_10:
    sw a0, 28(s0)
.l271_11:
    lui a0, 2
    addi a0, a0, 240
    add sp, sp, a0
    lw ra, 2028(sp)
    lw s0, 2024(sp)
    lw s1, 2020(sp)
    lw s2, 2016(sp)
    lw s3, 2012(sp)
    lw s4, 2008(sp)
    lw s5, 2004(sp)
    lw s6, 2000(sp)
    lw s7, 1996(sp)
    lw s8, 1992(sp)
    lw s9, 1988(sp)
    lw s10, 1984(sp)
    lw s11, 1980(sp)
    addi sp, sp, 2032
    ret
.l271_8:
    li a5, 0
    li t0, 110
    lui a6, %hi(.l271_12)
    addi a6, a6, %lo(.l271_12)
    li a7, 3
.l271_13:
    beq a4, a5, .l271_14
    add t1, a0, a5
    lbu t1, 0(t1)
    addi t2, t1, -65
    sltiu t2, t2, 26
    slli t2, t2, 5
    add t1, t1, t2
    andi t0, t0, 255
    bne t1, t0, .l271_15
    add t0, a6, a5
    lbu t0, 1(t0)
    addi t1, a5, 1
    mv a5, t1
    bne t1, a7, .l271_13
    j .l271_16
.l271_15:
    mv a4, a5
.l271_14:
    li a5, 3
    bne a4, a5, .l271_17
.l271_16:
    li a2, 3
    sw a2, 0(s0)
    addi a2, a0, 3
    sw a2, 28(s0)
    bgeu a2, a1, .l271_11
    lbu a2, 3(a0)
    li a4, 40
    bne a2, a4, .l271_11
    addi a2, a0, 4
    bgeu a2, a1, .l271_11
    addi a0, a0, 5
    addi a3, a3, -4
    li a1, 95
    li a2, 10
    li a4, 25
.l271_18:
    lbu a5, -1(a0)
    beq a5, a1, .l271_19
    addi a6, a5, -48
    bltu a6, a2, .l271_19
    addi a6, a5, -65
    sltiu a6, a6, 26
    slli a6, a6, 5
    add a6, a5, a6
    addi a6, a6, -97
    bltu a4, a6, .l271_20
.l271_19:
    addi a3, a3, -1
    addi a0, a0, 1
    bnez a3, .l271_18
    j .l271_11
.l271_17:
    bgeu a0, a1, .l271_21
    lbu a3, 0(a0)
    li a4, 48
    bne a3, a4, .l271_21
    addi a3, a0, 1
    bgeu a3, a1, .l271_22
    lbu a3, 0(a3)
    j .l271_23
.l271_22:
    li a3, 0
.l271_23:
    addi a4, a3, -65
    sltiu a4, a4, 26
    slli a4, a4, 5
    add a3, a3, a4
    li a4, 120
    bne a3, a4, .l271_21
    addi a3, a0, 2
    bgeu a3, a1, .l271_24
    lbu a4, 2(a0)
    andi a4, a4, 255
    addi a4, a4, -46
    seqz a4, a4
    add a3, a3, a4
    bgeu a3, a1, .l271_24
    lbu a3, 0(a3)
    addi a4, a3, -48
    li a5, 10
    bgeu a4, a5, .l271_25
    j .l271_26
.l271_21:
    li a3, 0
.l271_27:
    sw zero, 0(a2)
    li t2, 10
    beqz a3, .l271_28
    li a6, 16
    lui t3, 65536
    j .l271_29
.l271_28:
    lui a4, 244141
    addi t3, a4, -1536
    li a6, 10
.l271_29:
    li a5, 0
    li a4, 0
    li a7, 0
    li t1, 0
    li t6, 0
    li s5, 0
    lui t0, 1
    addi t0, t0, 1116
    add t0, sp, t0
    li s3, 1
    li t4, 46
    lui t5, 3
    addi t5, t5, -717
    lui s2, 1
    addi s2, s2, 1112
    add s2, sp, s2
    li s4, 5
    bltu a0, a1, .l271_30
.l271_31:
    li s6, 0
    snez s7, t6
.l271_32:
    beqz a3, .l271_33
    addi s8, s6, -65
    sltiu s8, s8, 26
    slli s8, s8, 5
    add s6, s6, s8
    addi s8, s6, -97
    bltu s4, s8, .l271_33
    addi s8, s6, -87
.l271_34:
    or s5, s8, a5
    seqz s5, s5
    addi a5, a5, 1
    addi s5, s5, -1
    and s6, s5, a5
    blt s6, t5, .l271_35
    or a7, s8, a7
    xori s5, s7, 1
    add a4, a4, s5
.l271_36:
    li s5, 1
    j .l271_37
.l271_35:
    sub a4, a4, t6
    mul t1, t1, a6
    add t1, s8, t1
    mul s3, s3, a6
    li s5, 1
    bne s3, t3, .l271_38
    lw s5, 0(a2)
    slli a5, s5, 2
    blez s5, .l271_39
    li s8, 0
    add s3, t0, a5
    mv s7, t0
.l271_40:
    lw s10, 0(s7)
    li s9, 0
    mulhu s11, s10, t3
    mul s10, s10, t3
    add t1, s10, t1
    sltu s10, t1, s10
    add s8, s11, s8
    sw t1, 0(s7)
    addi s7, s7, 4
    add t1, s8, s10
    li s8, 0
    bne s7, s3, .l271_40
    j .l271_41
.l271_38:
    mv a5, s6
    j .l271_37
.l271_39:
    li s9, 0
.l271_41:
    or s7, t1, s9
    li s3, 1
    beqz s7, .l271_42
    addi s5, s5, 1
    sw s5, 0(a2)
    add a5, s2, a5
    sw t1, 4(a5)
    mv a5, s6
    li s5, 1
    li t1, 0
    j .l271_37
.l271_42:
    li t1, 0
    mv a5, s6
    j .l271_36
.l271_30:
    lbu s6, 0(a0)
    bne s6, t4, .l271_43
    bnez t6, .l271_43
    li t6, 1
.l271_37:
    addi a0, a0, 1
    bgeu a0, a1, .l271_31
    j .l271_30
.l271_43:
    addi s8, s6, -48
    snez s7, t6
    bgeu s8, t2, .l271_32
    j .l271_34
.l271_33:
    beqz s5, .l271_11
    li t2, 1
    beq s3, t2, .l271_44
    lw t3, 0(a2)
    slli t2, t3, 2
    blez t3, .l271_45
    li t5, 0
    add t4, t0, t2
    li t6, 0
.l271_46:
    lw s2, 0(t0)
    mulhu s4, s2, s3
    mul s2, s2, s3
    add t1, s2, t1
    sltu s2, t1, s2
    add t5, s4, t5
    sw t1, 0(t0)
    addi t0, t0, 4
    add t1, t5, s2
    li t5, 0
    bne t0, t4, .l271_46
    j .l271_47
.l271_45:
    li t6, 0
.l271_47:
    or t0, t1, t6
    beqz t0, .l271_44
    addi t3, t3, 1
    sw t3, 0(a2)
    lui t0, 1
    addi t0, t0, 1112
    add t0, sp, t0
    add t0, t0, t2
    sw t1, 4(t0)
.l271_44:
    beqz a7, .l271_48
    lw t0, 0(a2)
    slli a7, t0, 2
    blez t0, .l271_49
    li t4, 0
    lui t1, 1
    addi t1, t1, 1116
    add t2, sp, t1
    add t3, t2, a7
    li t1, 1
.l271_50:
    lw t5, 0(t2)
    mulhu t6, t5, a6
    mul t5, t5, a6
    add t1, t5, t1
    sltu t5, t1, t5
    add t4, t6, t4
    sw t1, 0(t2)
    addi t2, t2, 4
    add t1, t4, t5
    li t4, 0
    bne t2, t3, .l271_50
    bnez t1, .l271_51
    j .l271_52
.l271_49:
    li t1, 1
.l271_51:
    addi t0, t0, 1
    sw t0, 0(a2)
    lui a6, 1
    addi a6, a6, 1112
    add a6, sp, a6
    add a6, a6, a7
    sw t1, 4(a6)
.l271_52:
    addi a4, a4, -1
.l271_48:
    sw a0, 28(s0)
    bgeu a0, a1, .l271_53
    lbu a6, 0(a0)
    j .l271_54
.l271_53:
    li a6, 0
.l271_54:
    addi a7, a6, -65
    sltiu a7, a7, 26
    slli a7, a7, 5
    add a6, a6, a7
    li a7, 101
    beqz a3, .l271_55
    li a7, 112
.l271_55:
    bne a6, a7, .l271_56
    addi a7, a0, 1
    bgeu a7, a1, .l271_57
    lbu a6, 0(a7)
    li t0, 45
    beq a6, t0, .l271_58
    li t0, 43
    bne a6, t0, .l271_57
.l271_58:
    addi a6, a6, -45
    seqz a6, a6
    addi a7, a0, 2
    j .l271_59
.l271_56:
    li s2, 0
    j .l271_60
.l271_57:
    li a6, 0
.l271_59:
    bgeu a7, a1, .l271_61
    lbu t1, 0(a7)
    addi a0, t1, -58
    li s2, 0
    li t0, -10
    bltu a0, t0, .l271_62
    not t2, a7
    add t2, t2, a1
    li t3, 10
    lui t4, 24414
    addi t4, t4, 256
    li t5, 9
.l271_63:
    bge s2, t4, .l271_64
    mul t6, s2, t3
    add t1, t6, t1
    addi s2, t1, -48
.l271_64:
    beqz t2, .l271_65
    addi a7, a7, 1
    lbu t1, 0(a7)
    addi t6, t1, -48
    addi t2, t2, -1
    bgeu t5, t6, .l271_63
.l271_62:
    mv a1, a7
    bltu a0, t0, .l271_66
.l271_65:
    sw a1, 28(s0)
    j .l271_66
.l271_61:
    li s2, 0
.l271_66:
    beqz a6, .l271_60
    neg s2, s2
.l271_60:
    lw a1, 4(s1)
    li a0, 1
    sw a0, 0(s0)
    sw a1, 8(s0)
    lw a1, 0(a2)
    sw zero, 24(s0)
    sw zero, 20(s0)
    sw zero, 16(s0)
    sw zero, 12(s0)
    beqz a1, .l271_11
    sw a0, 8(sp)
    sw a0, 4(sp)
    slli a0, a3, 1
    sll a0, a4, a0
    add s2, s2, a0
    srai a1, s2, 31
    mv a0, s2
    beqz a3, .l271_67
    srli a0, a1, 30
    add a0, s2, a0
    srai a0, a0, 2
.l271_67:
    lw a2, 8(s1)
    add a5, a0, a5
    lui a0, 349525
    addi a0, a0, 1366
    mulh a2, a2, a0
    srli a4, a2, 31
    add a2, a2, a4
    bge a2, a5, .l271_68
    lui a0, %hi(__lasm_errno)
    li a1, 34
    sw a1, %lo(__lasm_errno)(a0)
    lui a0, 524288
    addi a0, a0, -1
    j .l271_69
.l271_68:
    lw a2, 4(s1)
    mulh a0, a2, a0
    srli a2, a0, 31
    add a0, a0, a2
    addi a0, a0, -20
    bge a5, a0, .l271_70
    lui a0, %hi(__lasm_errno)
    li a1, 34
    sw a1, %lo(__lasm_errno)(a0)
    j .l271_11
.l271_20:
    li a1, 41
    beq a5, a1, .l271_10
    j .l271_11
.l271_70:
    addi s3, s0, 12
    bnez a3, .l271_71
    beqz s2, .l271_71
    lui a0, 1
    addi a0, a0, 1112
    add a0, sp, a0
    bgtz s2, .l271_72
    addi a0, sp, 4
.l271_72:
    xor a2, s2, a1
    sub a1, a2, a1
    call __lasm_fives
.l271_71:
    lui a0, 1
    addi a0, a0, 1112
    add a0, sp, a0
    addi a1, sp, 4
    mv a2, s2
    mv a3, s1
    mv a4, s3
    call __lasm_round
.l271_69:
    sw a0, 8(s0)
    j .l271_11
.l271_24:
    li a3, 0
.l271_25:
    addi a4, a3, -65
    sltiu a4, a4, 26
    slli a4, a4, 5
    add a3, a3, a4
    addi a4, a3, -97
    sltiu a4, a4, 6
    addi a3, a3, -87
    addi a4, a4, -1
    or a4, a4, a3
.l271_26:
    not a4, a4
    srli a3, a4, 31
    srli a4, a4, 30
    andi a4, a4, 2
    add a0, a0, a4
    j .l271_27
    .section .rodata
.l271_3:
    .asciz "infinity"
.l271_12:
    .asciz "nan"
    .balign 4

strtof:
    addi sp, sp, -48
    sw ra, 44(sp)
    sw s0, 40(sp)
    sw s1, 36(sp)
    sw s2, 32(sp)
    mv s0, a1
    mv s1, a0
    addi s2, a0, -1
.l272_0:
    lbu a0, 1(s2)
    addi s2, s2, 1
    call isspace
    bnez a0, .l272_0
    lui a0, %hi(__lasm_formats)
    addi a2, a0, %lo(__lasm_formats)
    li a1, -1
    mv a3, sp
    mv a0, s2
    call __lasm_read
    lw a1, 0(sp)
    beqz s0, .l272_1
    beqz a1, .l272_2
    lw s1, 28(sp)
.l272_2:
    sw s1, 0(s0)
.l272_1:
    li a2, 1
    lui a0, 522240
    blt a2, a1, .l272_3
    beqz a1, .l272_4
    li a2, 1
    bne a1, a2, .l272_5
    lw a1, 8(sp)
    lui a2, 524288
    addi a2, a2, -1
    beq a1, a2, .l272_6
    lw a0, 12(sp)
    slli a1, a1, 23
    lui a2, 258048
    add a0, a0, a2
    add a0, a1, a0
    j .l272_6
.l272_3:
    li a2, 2
    beq a1, a2, .l272_6
    li a0, 3
    bne a1, a0, .l272_5
    lui a0, 523264
    j .l272_6
.l272_5:
    li a0, 0
.l272_6:
    lw a1, 4(sp)
    slli a1, a1, 31
    or a0, a1, a0
    fmv.w.x fa0, a0
.l272_7:
    lw ra, 44(sp)
    lw s0, 40(sp)
    lw s1, 36(sp)
    lw s2, 32(sp)
    addi sp, sp, 48
    ret
.l272_4:
    fmv.w.x fa0, zero
    j .l272_7

strtof.ilp32:
    addi sp, sp, -48
    sw ra, 44(sp)
    sw s0, 40(sp)
    sw s1, 36(sp)
    sw s2, 32(sp)
    mv s0, a1
    mv s1, a0
    addi s2, a0, -1
.l273_0:
    lbu a0, 1(s2)
    addi s2, s2, 1
    call isspace
    bnez a0, .l273_0
    lui a0, %hi(__lasm_formats)
    addi a2, a0, %lo(__lasm_formats)
    li a1, -1
    mv a3, sp
    mv a0, s2
    call __lasm_read
    lw a1, 0(sp)
    beqz s0, .l273_1
    beqz a1, .l273_2
    lw s1, 28(sp)
.l273_2:
    sw s1, 0(s0)
.l273_1:
    li a2, 1
    lui a0, 522240
    blt a2, a1, .l273_3
    beqz a1, .l273_4
    li a2, 1
    bne a1, a2, .l273_5
    lw a1, 8(sp)
    lui a2, 524288
    addi a2, a2, -1
    beq a1, a2, .l273_6
    lw a0, 12(sp)
    slli a1, a1, 23
    lui a2, 258048
    add a0, a0, a2
    add a0, a1, a0
    j .l273_6
.l273_3:
    li a2, 2
    beq a1, a2, .l273_6
    li a0, 3
    bne a1, a0, .l273_5
    lui a0, 523264
    j .l273_6
.l273_5:
    li a0, 0
.l273_6:
    lw a1, 4(sp)
    slli a1, a1, 31
    or a0, a1, a0
    fmv.w.x fa5, a0
.l273_7:
    fmv.x.w a0, fa5
    lw ra, 44(sp)
    lw s0, 40(sp)
    lw s1, 36(sp)
    lw s2, 32(sp)
    addi sp, sp, 48
    ret
.l273_4:
    fmv.w.x fa5, zero
    j .l273_7

strtod:
    addi sp, sp, -48
    sw ra, 44(sp)
    sw s0, 40(sp)
    sw s1, 36(sp)
    sw s2, 32(sp)
    mv s0, a1
    mv s1, a0
    addi s2, a0, -1
.l274_0:
    lbu a0, 1(s2)
    addi s2, s2, 1
    call isspace
    bnez a0, .l274_0
    lui a0, %hi(__lasm_formats+12)
    addi a2, a0, %lo(__lasm_formats+12)
    li a1, -1
    mv a3, sp
    mv a0, s2
    call __lasm_read
    lw a1, 0(sp)
    beqz s0, .l274_1
    beqz a1, .l274_2
    lw s1, 28(sp)
.l274_2:
    sw s1, 0(s0)
.l274_1:
    lui a0, 524032
    li a2, 1
    fcvt.d.w fa0, zero
    blt a2, a1, .l274_3
    beqz a1, .l274_4
    li a2, 1
    bne a1, a2, .l274_5
    lw a2, 8(sp)
    lui a1, 524288
    addi a1, a1, -1
    beq a2, a1, .l274_6
    lw a0, 16(sp)
    lw a1, 12(sp)
    addi a2, a2, 1022
    slli a2, a2, 20
    add a0, a0, a2
    j .l274_7
.l274_3:
    li a2, 2
    beq a1, a2, .l274_6
    li a0, 3
    bne a1, a0, .l274_5
    li a1, 0
    lui a0, 524160
    j .l274_7
.l274_6:
    li a1, 0
    j .l274_7
.l274_5:
    li a1, 0
    li a0, 0
.l274_7:
    lw a2, 4(sp)
    slli a2, a2, 31
    or a0, a2, a0
    fmvp.d.x fa0, a1, a0
.l274_4:
    lw ra, 44(sp)
    lw s0, 40(sp)
    lw s1, 36(sp)
    lw s2, 32(sp)
    addi sp, sp, 48
    ret

strtod.ilp32:
    addi sp, sp, -48
    sw ra, 44(sp)
    sw s0, 40(sp)
    sw s1, 36(sp)
    sw s2, 32(sp)
    mv s0, a1
    mv s1, a0
    addi s2, a0, -1
.l275_0:
    lbu a0, 1(s2)
    addi s2, s2, 1
    call isspace
    bnez a0, .l275_0
    lui a0, %hi(__lasm_formats+12)
    addi a2, a0, %lo(__lasm_formats+12)
    li a1, -1
    mv a3, sp
    mv a0, s2
    call __lasm_read
    lw a1, 0(sp)
    beqz s0, .l275_1
    beqz a1, .l275_2
    lw s1, 28(sp)
.l275_2:
    sw s1, 0(s0)
.l275_1:
    lui a0, 524032
    li a2, 1
    fcvt.d.w fa5, zero
    blt a2, a1, .l275_3
    beqz a1, .l275_4
    li a2, 1
    bne a1, a2, .l275_5
    lw a2, 8(sp)
    lui a1, 524288
    addi a1, a1, -1
    beq a2, a1, .l275_6
    lw a0, 16(sp)
    lw a1, 12(sp)
    addi a2, a2, 1022
    slli a2, a2, 20
    add a0, a0, a2
    j .l275_7
.l275_3:
    li a2, 2
    beq a1, a2, .l275_6
    li a0, 3
    bne a1, a0, .l275_5
    li a1, 0
    lui a0, 524160
    j .l275_7
.l275_6:
    li a1, 0
    j .l275_7
.l275_5:
    li a1, 0
    li a0, 0
.l275_7:
    lw a2, 4(sp)
    slli a2, a2, 31
    or a0, a2, a0
    fmvp.d.x fa5, a1, a0
.l275_4:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    lw ra, 44(sp)
    lw s0, 40(sp)
    lw s1, 36(sp)
    lw s2, 32(sp)
    addi sp, sp, 48
    ret

strtold:
    addi sp, sp, -80
    sw ra, 76(sp)
    sw s0, 72(sp)
    sw s1, 68(sp)
    sw s2, 64(sp)
    sw s3, 60(sp)
    mv s1, a2
    mv s2, a1
    mv s0, a0
    addi s3, a1, -1
.l276_0:
    lbu a0, 1(s3)
    addi s3, s3, 1
    call isspace
    bnez a0, .l276_0
    lui a0, %hi(__lasm_formats+24)
    addi a2, a0, %lo(__lasm_formats+24)
    li a1, -1
    mv a3, sp
    mv a0, s3
    call __lasm_read
    lw a0, 0(sp)
    beqz s1, .l276_1
    beqz a0, .l276_2
    lw s2, 28(sp)
.l276_2:
    sw s2, 0(s1)
.l276_1:
    beqz a0, .l276_3
    sw zero, 44(sp)
    sw zero, 40(sp)
    sw zero, 36(sp)
    li a1, 1
    sw zero, 32(sp)
    bne a0, a1, .l276_4
    lw a2, 8(sp)
    lui a3, 524288
    addi a3, a3, -1
    bne a2, a3, .l276_5
    lui a1, 524272
    beq a2, a3, .l276_4
.l276_6:
    addi a0, sp, 12
    addi a2, sp, 32
    addi a3, sp, 24
.l276_7:
    lw a4, 0(a0)
    sw a4, 0(a2)
    addi a0, a0, 4
    addi a2, a2, 4
    bne a0, a3, .l276_7
    lw a0, 24(sp)
    add a1, a0, a1
    j .l276_8
.l276_3:
    li a2, 0
    li a3, 0
    li a1, 0
    j .l276_9
.l276_5:
    slli a1, a2, 16
    lui a4, 262112
    add a1, a1, a4
    bne a2, a3, .l276_6
.l276_4:
    li a2, 3
    lui a1, 524280
    beq a0, a2, .l276_8
    lui a1, 524272
.l276_8:
    lw a4, 4(sp)
    lw a0, 40(sp)
    lw a3, 36(sp)
    lw a2, 32(sp)
    slli a4, a4, 31
    or a1, a4, a1
.l276_9:
    sw a3, 4(s0)
    sw a2, 0(s0)
    sw a0, 8(s0)
    sw a1, 12(s0)
    lw ra, 76(sp)
    lw s0, 72(sp)
    lw s1, 68(sp)
    lw s2, 64(sp)
    lw s3, 60(sp)
    addi sp, sp, 80
    ret

atof:
    li a1, 0
    tail strtod

__lasm_float_text:
    addi sp, sp, -48
    sw ra, 44(sp)
    sw s0, 40(sp)
    sw s1, 36(sp)
    sw s2, 32(sp)
    sw s3, 28(sp)
    sw s4, 24(sp)
    sw s5, 20(sp)
    sw s6, 16(sp)
    sw s7, 12(sp)
    sw s8, 8(sp)
    mv s0, a0
    li s5, 1
    li s4, 101
    beqz a1, .l278_0
    mv s2, a1
    lw a1, 20(s0)
    beqz a1, .l278_1
    lw a0, 4(s0)
    lw a2, 8(s0)
    bgeu a0, a2, .l278_2
    lw a1, 0(s0)
    add a0, a1, a0
    lbu a0, 0(a0)
    j .l278_3
.l278_1:
    lw a0, 0(s0)
    lw a1, 4(s0)
    add a0, a0, a1
    lbu a0, 0(a0)
    bnez a0, .l278_3
    j .l278_4
.l278_2:
    mv a0, s0
    jalr a1
    bltz a0, .l278_4
.l278_3:
    addi a1, a0, -65
    sltiu a1, a1, 26
    slli a1, a1, 5
    add a0, a0, a1
    li a1, 45
    beq a0, a1, .l278_5
    li a1, 43
    bne a0, a1, .l278_6
.l278_5:
    lw a0, 4(s0)
    addi a0, a0, 1
    addi s3, s2, -1
    sw a0, 4(s0)
    beqz s3, .l278_0
    lw a1, 20(s0)
    beqz a1, .l278_7
    lw a2, 8(s0)
    bgeu a0, a2, .l278_8
    lw a1, 0(s0)
    add a0, a1, a0
    lbu a0, 0(a0)
    j .l278_9
.l278_0:
    li s2, 0
.l278_4:
    li s1, 0
.l278_10:
    li s8, 0
    neg s2, s2
    li s3, 10
    li s6, 46
    li s7, 6
    beqz s2, .l278_11
.l278_12:
    lw a1, 20(s0)
    beqz a1, .l278_13
    lw a0, 4(s0)
    lw a2, 8(s0)
    bgeu a0, a2, .l278_14
    lw a1, 0(s0)
    add a0, a1, a0
    lbu a0, 0(a0)
    j .l278_15
.l278_11:
    li a0, 0
    j .l278_15
.l278_13:
    lw a0, 0(s0)
    lw a1, 4(s0)
    add a0, a0, a1
    lbu a0, 0(a0)
    bnez a0, .l278_15
    j .l278_16
.l278_14:
    mv a0, s0
    jalr a1
    bltz a0, .l278_17
.l278_15:
    addi a1, a0, -65
    sltiu a1, a1, 26
    slli a1, a1, 5
    add a0, a0, a1
    addi a1, a0, -48
    bltu a1, s3, .l278_18
.l278_16:
    bnez s5, .l278_19
.l278_20:
    addi a1, a0, -65
    sltiu a1, a1, 26
    slli a1, a1, 5
    add a1, a0, a1
    addi a1, a1, -97
    bgeu a1, s7, .l278_19
.l278_18:
    li s1, 1
    mv a1, s8
    j .l278_21
.l278_17:
    li a0, 0
    beqz s5, .l278_20
.l278_19:
    bne a0, s6, .l278_22
    li a1, 1
    bnez s8, .l278_22
.l278_21:
    lw a0, 4(s0)
    addi a0, a0, 1
    sw a0, 4(s0)
    addi s2, s2, 1
    mv s8, a1
    bnez s2, .l278_12
    j .l278_11
.l278_22:
    beqz s1, .l278_23
    bne a0, s4, .l278_23
    lw a0, 4(s0)
    addi a0, a0, 1
    li a1, -1
    sw a0, 4(s0)
    beq s2, a1, .l278_24
    lw a1, 20(s0)
    not s3, s2
    beqz a1, .l278_25
    lw a2, 8(s0)
    bgeu a0, a2, .l278_26
    lw a1, 0(s0)
    add a0, a1, a0
    lbu a0, 0(a0)
    j .l278_27
.l278_24:
    li s3, 0
    j .l278_28
.l278_6:
    mv s3, s2
    j .l278_29
.l278_25:
    lw a1, 0(s0)
    add a0, a1, a0
    lbu a0, 0(a0)
    bnez a0, .l278_27
    j .l278_28
.l278_26:
    mv a0, s0
    jalr a1
    bltz a0, .l278_28
.l278_27:
    addi a1, a0, -65
    sltiu a1, a1, 26
    slli a1, a1, 5
    add a0, a0, a1
    li a1, 43
    beq a0, a1, .l278_30
    li a1, 45
    bne a0, a1, .l278_28
.l278_30:
    lw a0, 4(s0)
    addi a0, a0, 1
    sw a0, 4(s0)
    li a0, -2
    sub s3, a0, s2
.l278_28:
    li s2, 9
    beqz s3, .l278_31
.l278_32:
    lw a1, 20(s0)
    beqz a1, .l278_33
    lw a0, 4(s0)
    lw a2, 8(s0)
    bgeu a0, a2, .l278_34
    lw a1, 0(s0)
    add a0, a1, a0
    lbu a0, 0(a0)
    j .l278_35
.l278_31:
    li a0, 0
    j .l278_35
.l278_33:
    lw a0, 0(s0)
    lw a1, 4(s0)
    add a0, a0, a1
    lbu a0, 0(a0)
    bnez a0, .l278_35
    j .l278_23
.l278_34:
    mv a0, s0
    jalr a1
    bltz a0, .l278_23
.l278_35:
    addi a1, a0, -65
    sltiu a1, a1, 26
    slli a1, a1, 5
    add a0, a0, a1
    addi a0, a0, -48
    bltu s2, a0, .l278_23
    lw a0, 4(s0)
    addi a0, a0, 1
    sw a0, 4(s0)
    addi s3, s3, -1
    bnez s3, .l278_32
    j .l278_31
.l278_7:
    lw a1, 0(s0)
    add a0, a1, a0
    lbu a0, 0(a0)
    bnez a0, .l278_9
    j .l278_36
.l278_8:
    mv a0, s0
    jalr a1
    bltz a0, .l278_36
.l278_9:
    addi a1, a0, -65
    sltiu a1, a1, 26
    slli a1, a1, 5
    add a0, a0, a1
.l278_29:
    li a1, 48
    beq a0, a1, .l278_37
    li s2, 110
    beq a0, s2, .l278_38
    li s6, 105
    bne a0, s6, .l278_36
    addi s2, s3, -3
    lui a0, %hi(.l278_39+1)
    addi s1, a0, %lo(.l278_39+1)
    li s4, 3
    li s5, 3
.l278_40:
    add a0, s3, s5
    bne a0, s4, .l278_41
    li a0, 0
    j .l278_42
.l278_41:
    lw a1, 20(s0)
    beqz a1, .l278_43
    lw a0, 4(s0)
    lw a2, 8(s0)
    bgeu a0, a2, .l278_44
    lw a1, 0(s0)
    add a0, a1, a0
    lbu a0, 0(a0)
    j .l278_42
.l278_43:
    lw a0, 0(s0)
    lw a1, 4(s0)
    add a0, a0, a1
    lbu a0, 0(a0)
    bnez a0, .l278_42
    j .l278_45
.l278_44:
    mv a0, s0
    jalr a1
    bltz a0, .l278_46
.l278_42:
    addi a1, a0, -65
    sltiu a1, a1, 26
    slli a1, a1, 5
    add a0, a0, a1
.l278_45:
    andi a1, s6, 255
    bne a0, a1, .l278_47
    lw a0, 4(s0)
    addi a0, a0, 1
    sw a0, 4(s0)
    lbu s6, 0(s1)
    addi s5, s5, -1
    addi s1, s1, 1
    bnez s5, .l278_40
    j .l278_48
.l278_46:
    li a0, 0
    j .l278_45
.l278_36:
    li s1, 0
    mv s2, s3
    j .l278_10
.l278_38:
    li s4, 0
    li s1, 0
    addi s5, s3, -3
    lui a0, %hi(.l278_49+1)
    addi s6, a0, %lo(.l278_49+1)
    li s7, -3
.l278_50:
    add s8, s3, s4
    beqz s8, .l278_51
    lw a1, 20(s0)
    beqz a1, .l278_52
    lw a0, 4(s0)
    lw a2, 8(s0)
    bgeu a0, a2, .l278_53
    lw a1, 0(s0)
    add a0, a1, a0
    lbu a0, 0(a0)
    j .l278_54
.l278_51:
    li a0, 0
    j .l278_54
.l278_52:
    lw a0, 0(s0)
    lw a1, 4(s0)
    add a0, a0, a1
    lbu a0, 0(a0)
    bnez a0, .l278_54
    j .l278_55
.l278_53:
    mv a0, s0
    jalr a1
    bltz a0, .l278_56
.l278_54:
    addi a1, a0, -65
    sltiu a1, a1, 26
    slli a1, a1, 5
    add a0, a0, a1
.l278_55:
    andi a1, s2, 255
    bne a0, a1, .l278_57
    lw a0, 4(s0)
    addi a0, a0, 1
    sw a0, 4(s0)
    lbu s2, 0(s6)
    seqz s1, s2
    addi s4, s4, -1
    addi s6, s6, 1
    bne s4, s7, .l278_50
    j .l278_58
.l278_56:
    li a0, 0
    j .l278_55
.l278_37:
    lw a0, 4(s0)
    addi a0, a0, 1
    addi s2, s3, -1
    sw a0, 4(s0)
    beqz s2, .l278_59
    lw a1, 20(s0)
    beqz a1, .l278_60
    lw a2, 8(s0)
    bgeu a0, a2, .l278_61
    lw a1, 0(s0)
    add a0, a1, a0
    lbu a0, 0(a0)
    j .l278_62
.l278_47:
    li s1, 0
    j .l278_23
.l278_58:
    mv s8, s5
.l278_57:
    sltiu a0, s8, -1
    and s1, s1, a0
.l278_23:
    mv a0, s1
    lw ra, 44(sp)
    lw s0, 40(sp)
    lw s1, 36(sp)
    lw s2, 32(sp)
    lw s3, 28(sp)
    lw s4, 24(sp)
    lw s5, 20(sp)
    lw s6, 16(sp)
    lw s7, 12(sp)
    lw s8, 8(sp)
    addi sp, sp, 48
    ret
.l278_48:
    li a1, 2
    li s1, 0
    beq s3, a1, .l278_23
    li a1, 3
    beq s3, a1, .l278_63
    lw a1, 20(s0)
    beqz a1, .l278_64
    lw a2, 8(s0)
    bgeu a0, a2, .l278_65
    lw a1, 0(s0)
    add a0, a1, a0
    lbu s1, 0(a0)
    j .l278_63
.l278_59:
    li a0, 0
    j .l278_62
.l278_60:
    lw a1, 0(s0)
    add a0, a1, a0
    lbu a0, 0(a0)
    beqz a0, .l278_66
.l278_62:
    addi a1, a0, -65
    sltiu a1, a1, 26
    slli a1, a1, 5
    add a0, a0, a1
    li s5, 1
    li a1, 120
    li s1, 1
    bne a0, a1, .l278_10
    lw a0, 4(s0)
    li s5, 0
    li s1, 0
    addi a0, a0, 1
    sw a0, 4(s0)
    addi s2, s3, -2
    li s4, 112
    j .l278_10
.l278_61:
    mv a0, s0
    jalr a1
    bgez a0, .l278_62
.l278_66:
    li s5, 1
    li s1, 1
    j .l278_10
.l278_64:
    lw a1, 0(s0)
    add a0, a1, a0
    lbu s1, 0(a0)
    beqz s1, .l278_67
.l278_63:
    addi a0, s1, -65
    sltiu a0, a0, 26
    slli a0, a0, 5
    add a0, s1, a0
    li s4, 105
    li s1, 1
    bne a0, s4, .l278_23
    li s5, 0
    li s1, 0
    addi s3, s3, -8
    lui a0, %hi(.l278_68+1)
    addi s6, a0, %lo(.l278_68+1)
    li s7, -5
.l278_69:
    add s8, s2, s5
    beqz s8, .l278_70
    lw a1, 20(s0)
    beqz a1, .l278_71
    lw a0, 4(s0)
    lw a2, 8(s0)
    bgeu a0, a2, .l278_72
    lw a1, 0(s0)
    add a0, a1, a0
    lbu a0, 0(a0)
    j .l278_73
.l278_70:
    li a0, 0
    j .l278_73
.l278_71:
    lw a0, 0(s0)
    lw a1, 4(s0)
    add a0, a0, a1
    lbu a0, 0(a0)
    bnez a0, .l278_73
    j .l278_74
.l278_72:
    mv a0, s0
    jalr a1
    bltz a0, .l278_75
.l278_73:
    addi a1, a0, -65
    sltiu a1, a1, 26
    slli a1, a1, 5
    add a0, a0, a1
.l278_74:
    andi a1, s4, 255
    bne a0, a1, .l278_57
    lw a0, 4(s0)
    addi a0, a0, 1
    sw a0, 4(s0)
    lbu s4, 0(s6)
    seqz s1, s4
    addi s5, s5, -1
    addi s6, s6, 1
    bne s5, s7, .l278_69
    j .l278_76
.l278_75:
    li a0, 0
    j .l278_74
.l278_76:
    mv s8, s3
    j .l278_57
.l278_65:
    mv a0, s0
    jalr a1
    mv s1, a0
    bgez a0, .l278_63
.l278_67:
    li s1, 1
    j .l278_23
    .section .rodata
.l278_39:
    .asciz "inf"
.l278_49:
    .asciz "nan"
.l278_68:
    .asciz "inity"
    .balign 4

__lasm_scan:
    addi sp, sp, -176
    sw ra, 172(sp)
    sw s0, 168(sp)
    sw s1, 164(sp)
    sw s2, 160(sp)
    sw s3, 156(sp)
    sw s4, 152(sp)
    sw s5, 148(sp)
    sw s6, 144(sp)
    sw s7, 140(sp)
    sw s8, 136(sp)
    sw s9, 132(sp)
    sw s10, 128(sp)
    sw s11, 124(sp)
    mv s10, a1
    lbu a1, 0(a1)
    sw a2, 52(sp)
    beqz a1, .l279_0
    mv s2, a0
    sw a3, 28(sp)
    li s3, 0
    li s1, 37
    li s5, 10
    li s9, 109
    li s0, 105
    lui a0, 524288
    addi a0, a0, -1
    sw a0, 40(sp)
    lui a0, 2316
    addi a0, a0, 266
    sw a0, 36(sp)
    lui a0, %hi(__lasm_formats)
    addi a0, a0, %lo(__lasm_formats)
    sw a0, 32(sp)
    lui a0, 4096
    addi a0, a0, 257
    sw a0, 44(sp)
    li s7, 115
.l279_1:
    andi a0, a1, 255
    call isspace
    beqz a0, .l279_2
.l279_3:
    lw a1, 20(s2)
    beqz a1, .l279_4
    lw a0, 4(s2)
    lw a2, 8(s2)
    bgeu a0, a2, .l279_5
    lw a1, 0(s2)
    add a0, a1, a0
    lbu a0, 0(a0)
    j .l279_6
.l279_4:
    lw a0, 0(s2)
    lw a1, 4(s2)
    add a0, a0, a1
    lbu a0, 0(a0)
    snez a1, a0
    addi a1, a1, -1
    or a0, a1, a0
    j .l279_6
.l279_5:
    mv a0, s2
    jalr a1
.l279_6:
    call isspace
    beqz a0, .l279_7
    lw a0, 4(s2)
    addi a0, a0, 1
    sw a0, 4(s2)
    j .l279_3
.l279_2:
    lbu a1, 0(s10)
    bne a1, s1, .l279_8
    lbu s8, 1(s10)
    addi s1, s10, 1
    addi s10, s8, -42
    seqz a0, s10
    add s1, s1, a0
    lbu a0, 0(s1)
    addi a1, a0, -48
    li a2, 9
    sw s3, 56(sp)
    li s4, 0
    bltu a2, a1, .l279_9
    mv a1, s1
    li a4, 76
    li a5, 104
    li a6, 106
    li a7, 108
    li t0, 113
    li t1, 116
    li t2, 122
.l279_10:
    mul a2, s4, s5
    add a2, a2, a0
    lbu a0, 1(a1)
    addi s1, a1, 1
    addi a3, a0, -48
    addi s4, a2, -48
    mv a1, s1
    bltu a3, s5, .l279_10
    j .l279_11
.l279_8:
    lw a2, 20(s2)
    beqz a2, .l279_12
    lw a0, 4(s2)
    lw a3, 8(s2)
    bgeu a0, a3, .l279_13
    lw a2, 0(s2)
    add a0, a2, a0
    lbu a0, 0(a0)
    beq a0, a1, .l279_14
    j .l279_15
.l279_9:
    li a4, 76
    li a5, 104
    li a6, 106
    li a7, 108
    li t0, 113
    li t1, 116
    li t2, 122
.l279_11:
    li s11, 0
    addi s3, s1, 1
    addi s1, s1, 2
    li s5, 4
.l279_16:
    andi a1, a0, 255
    blt s9, a1, .l279_17
    blt s0, a1, .l279_18
    beq a1, a4, .l279_19
    bne a1, a5, .l279_20
    srli a0, s5, 31
    add a0, s5, a0
    srai s5, a0, 1
    j .l279_21
.l279_17:
    bge s7, a1, .l279_22
    beq a1, t1, .l279_23
    bne a1, t2, .l279_20
.l279_23:
    li s5, 4
    j .l279_21
.l279_18:
    beq a1, a6, .l279_24
    bne a1, a7, .l279_20
    li s5, 4
    beqz s11, .l279_25
    li s5, 8
.l279_25:
    addi s11, s11, 1
    j .l279_21
.l279_22:
    bne a1, t0, .l279_26
.l279_24:
    li s5, 8
    j .l279_21
.l279_19:
    li s5, 16
.l279_21:
    lbu a0, 0(s3)
    addi s3, s3, 1
    addi s1, s1, 1
    j .l279_16
.l279_26:
    li a2, 110
    bne a1, a2, .l279_20
    addi s10, s3, -1
    li a0, 42
    bne s8, a0, .l279_27
    lw s3, 56(sp)
    j .l279_28
.l279_20:
    andi a0, a0, 239
    ori a2, a1, 32
    mv s6, a2
    sw a2, 60(sp)
    li a2, 67
    beq a0, a2, .l279_29
    sw a1, 60(sp)
.l279_29:
    li a1, 67
    bne a0, a1, .l279_30
    li s11, 1
.l279_30:
    li a0, 91
    lw a1, 60(sp)
    beq a1, a0, .l279_31
    li a0, 99
    lw a1, 60(sp)
    beq a1, a0, .l279_31
    j .l279_32
.l279_33:
    lw a0, 4(s2)
    addi a0, a0, 1
    sw a0, 4(s2)
.l279_32:
    lw a1, 20(s2)
    beqz a1, .l279_34
    lw a0, 4(s2)
    lw a2, 8(s2)
    bgeu a0, a2, .l279_35
    lw a1, 0(s2)
    add a0, a1, a0
    lbu a0, 0(a0)
    j .l279_36
.l279_34:
    lw a0, 0(s2)
    lw a1, 4(s2)
    add a0, a0, a1
    lbu a0, 0(a0)
    snez a1, a0
    addi a1, a1, -1
    or a0, a1, a0
    j .l279_36
.l279_35:
    mv a0, s2
    jalr a1
.l279_36:
    call isspace
    bnez a0, .l279_33
.l279_31:
    lw a1, 20(s2)
    beqz a1, .l279_37
    lw a0, 4(s2)
    lw a2, 8(s2)
    bgeu a0, a2, .l279_38
    lw a1, 0(s2)
    add a0, a1, a0
    lbu a0, 0(a0)
    j .l279_39
.l279_12:
    lw a0, 0(s2)
    lw a2, 4(s2)
    add a0, a0, a2
    lbu a0, 0(a0)
    snez a2, a0
    addi a2, a2, -1
    or a0, a2, a0
    beq a0, a1, .l279_14
    j .l279_15
.l279_13:
    mv a0, s2
    jalr a2
    lbu a1, 0(s10)
    bne a0, a1, .l279_15
.l279_14:
    lw a0, 4(s2)
    addi a0, a0, 1
    sw a0, 4(s2)
    j .l279_7
.l279_27:
    lw a2, 52(sp)
    lw a1, 0(a2)
    addi a0, a1, 4
    sw a0, 0(a2)
    lw a2, 24(s2)
    lw a0, 4(s2)
    lw s3, 56(sp)
    beqz a2, .l279_40
    beqz a0, .l279_40
    lw a2, 0(s2)
    add a3, a2, a0
.l279_41:
    lbu a4, 0(a2)
    andi a4, a4, 192
    addi a4, a4, -128
    seqz a4, a4
    addi a2, a2, 1
    sub a0, a0, a4
    bne a2, a3, .l279_41
.l279_40:
    lw a1, 0(a1)
    li a2, 8
    blt s5, a2, .l279_42
    li s5, 8
.l279_42:
    li a2, 2
    beq s5, a2, .l279_43
    li a2, 4
    beq s5, a2, .l279_44
    li a2, 8
    bne s5, a2, .l279_45
    sw zero, 4(a1)
.l279_44:
    sw a0, 0(a1)
    j .l279_28
.l279_37:
    lw a0, 0(s2)
    lw a1, 4(s2)
    add a0, a0, a1
    lbu a0, 0(a0)
    bnez a0, .l279_39
    j .l279_46
.l279_38:
    mv a0, s2
    jalr a1
    bltz a0, .l279_46
.l279_39:
    sw s10, 48(sp)
    li a2, 113
    addi s10, s3, -1
    li a1, 37
    lw a3, 60(sp)
    bne a3, a1, .l279_47
    li s1, 37
    bne a0, s1, .l279_48
    lw a0, 4(s2)
    addi a0, a0, 1
    sw a0, 4(s2)
    lw s3, 56(sp)
    j .l279_49
.l279_47:
    li a7, 1
    li a0, 99
    beq a3, a0, .l279_50
    lw a7, 40(sp)
.l279_50:
    beqz s4, .l279_51
    mv a7, s4
.l279_51:
    lw a3, 60(sp)
    addi a0, a3, -91
    li a1, 24
    bltu a1, a0, .l279_52
    lw a1, 44(sp)
    srl a0, a1, a0
    andi a0, a0, 1
    beqz a0, .l279_52
    li a0, 42
    bne s8, a0, .l279_53
    li s5, 0
    j .l279_54
.l279_53:
    lw a2, 52(sp)
    lw a0, 0(a2)
    addi a1, a0, 4
    sw a1, 0(a2)
    lw s5, 0(a0)
.l279_54:
    li a0, 91
    bne a3, a0, .l279_55
    lbu a0, 0(s3)
    addi a0, a0, -94
    seqz a0, a0
    add s10, s3, a0
    lbu a1, 0(s10)
    add a0, s1, a0
.l279_56:
    andi a1, a1, 255
    beqz a1, .l279_48
    lbu a1, 0(a0)
    addi s10, s10, 1
    addi a0, a0, 1
    li a2, 93
    bne a1, a2, .l279_56
.l279_55:
    sw zero, 68(sp)
    sw zero, 64(sp)
    li s4, 1
.l279_57:
    lw a1, 20(s2)
    beqz a1, .l279_58
    lw a0, 4(s2)
    lw a2, 8(s2)
    bgeu a0, a2, .l279_59
    lw a1, 0(s2)
    add a0, a1, a0
    lbu s6, 0(a0)
    j .l279_60
.l279_58:
    lw a0, 0(s2)
    lw a1, 4(s2)
    add a0, a0, a1
    lbu a0, 0(a0)
    snez a1, a0
    addi a1, a1, -1
    or s6, a1, a0
    j .l279_60
.l279_59:
    mv a0, s2
    mv s6, a7
    jalr a1
    mv a7, s6
    mv s6, a0
.l279_60:
    lw a0, 24(s2)
    beqz a0, .l279_61
    bltz s6, .l279_61
    andi a0, s6, 192
    li a1, 128
    bne a0, a1, .l279_62
    li s8, 0
    j .l279_63
.l279_61:
    bltz s6, .l279_64
.l279_62:
    beqz a7, .l279_64
    lw a1, 60(sp)
    bne a1, s7, .l279_65
    mv a0, s6
    mv s8, a7
    call isspace
    mv a7, s8
    li s8, -1
    beqz a0, .l279_63
    j .l279_64
.l279_65:
    li s8, -1
    li a0, 91
    bne a1, a0, .l279_63
    lbu a0, 0(s3)
    addi a1, a0, -94
    seqz a0, a1
    add a2, s3, a0
    bgeu a2, s10, .l279_66
    add a3, s1, a0
    mv a4, a2
.l279_67:
    lbu a5, 0(a4)
    li a6, 45
    bne a5, a6, .l279_68
    bgeu a2, a4, .l279_68
    bgeu a3, s10, .l279_68
    lbu a5, -1(a4)
    blt s6, a5, .l279_69
    lbu a5, 0(a3)
    bltu a5, s6, .l279_69
    j .l279_70
.l279_68:
    beq s6, a5, .l279_70
.l279_69:
    addi a4, a4, 1
    addi a3, a3, 1
    bltu a4, s10, .l279_67
.l279_66:
    beqz a0, .l279_64
.l279_63:
    beqz s5, .l279_71
    beqz s11, .l279_72
    mv s4, a7
    sb s6, 96(sp)
    addi a1, sp, 96
    li a2, 1
    addi a3, sp, 64
    mv a0, s5
    call mbrtowc
    li a1, -1
    beq a0, a1, .l279_73
    not a0, a0
    srli a0, a0, 29
    andi a0, a0, 4
    add s5, s5, a0
    mv a7, s4
    j .l279_71
.l279_72:
    addi a0, s5, 1
    sb s6, 0(s5)
    mv s5, a0
.l279_71:
    lw a0, 4(s2)
    li s4, 0
    add a7, s8, a7
    addi a0, a0, 1
    sw a0, 4(s2)
    j .l279_57
.l279_70:
    snez a0, a1
    bnez a0, .l279_63
.l279_64:
    andi a0, s4, 1
    li a1, 1
    beqz a0, .l279_74
    lw s3, 56(sp)
    mv a0, s3
    j .l279_75
.l279_43:
    sh a0, 0(a1)
    j .l279_28
.l279_45:
    sb a0, 0(a1)
    j .l279_28
.l279_52:
    addi a0, a3, -65
    li a1, 26
    mv s4, s6
    bltu a0, a1, .l279_76
    mv s4, a3
.l279_76:
    addi a0, s4, -97
    lw s3, 56(sp)
    li a1, 23
    bltu a1, a0, .l279_77
    lw a1, 36(sp)
    srl a1, a1, a0
    andi a1, a1, 1
    beqz a1, .l279_78
    li a0, 112
    bne s4, a0, .l279_79
    li s5, 4
.l279_79:
    lw a1, 20(s2)
    sw s8, 12(sp)
    beqz a1, .l279_80
    lw a0, 4(s2)
    lw a2, 8(s2)
    bgeu a0, a2, .l279_81
    lw a1, 0(s2)
    add a0, a1, a0
    lbu a0, 0(a0)
    j .l279_82
.l279_74:
    lw s3, 56(sp)
    li a0, 99
    lw a1, 60(sp)
    beq a1, a0, .l279_83
    beqz s5, .l279_83
    beqz s11, .l279_84
    sw zero, 0(s5)
    j .l279_83
.l279_73:
    lw s3, 56(sp)
    snez a0, s3
    addi a0, a0, -1
    or a0, a0, s3
    li a1, 1
    j .l279_75
.l279_78:
    srl a0, a2, a0
    andi a0, a0, 1
    beqz a0, .l279_77
    lw s1, 4(s2)
    mv a0, s2
    mv a1, a7
    call __lasm_float_text
    beqz a0, .l279_77
    li a0, 42
    beq s8, a0, .l279_28
    li a0, 16
    bne s5, a0, .l279_85
    li a2, 2
    j .l279_86
.l279_80:
    lw a0, 0(s2)
    lw a1, 4(s2)
    add a0, a0, a1
    lbu a0, 0(a0)
    beqz a0, .l279_87
.l279_82:
    addi a1, a0, -65
    sltiu a1, a1, 26
    slli a1, a1, 5
    add s8, a0, a1
    bne s4, s0, .l279_88
.l279_89:
    li s1, 0
    j .l279_90
.l279_81:
    mv a0, s2
    mv s1, a7
    jalr a1
    mv a7, s1
    bgez a0, .l279_82
.l279_87:
    li s8, 0
    beq s4, s0, .l279_89
.l279_88:
    li s1, 8
    li a0, 111
    beq s4, a0, .l279_90
    andi a0, s4, 247
    li s1, 16
    li a1, 112
    beq a0, a1, .l279_90
    li s1, 2
    li a0, 98
    beq s4, a0, .l279_90
    li s1, 10
.l279_90:
    li a0, 45
    beq s8, a0, .l279_91
    lw a1, 20(s2)
    beqz a1, .l279_92
    lw a0, 4(s2)
    lw a2, 8(s2)
    bgeu a0, a2, .l279_93
    lw a1, 0(s2)
    add a0, a1, a0
    lbu a0, 0(a0)
    j .l279_94
.l279_84:
    sb zero, 0(s5)
.l279_83:
    lw a0, 48(sp)
    snez a0, a0
    add s3, s3, a0
    li a1, 4
    lw a0, 24(sp)
.l279_75:
    li s1, 37
    li s5, 10
    sw a0, 24(sp)
    li a2, 4
    beq a1, a2, .l279_7
    j .l279_95
.l279_92:
    lw a0, 0(s2)
    lw a1, 4(s2)
    add a0, a0, a1
    lbu a0, 0(a0)
    bnez a0, .l279_94
    j .l279_96
.l279_93:
    mv a0, s2
    mv s6, s4
    mv s4, a7
    jalr a1
    mv a7, s4
    mv s4, s6
    bltz a0, .l279_96
.l279_94:
    addi a1, a0, -65
    sltiu a1, a1, 26
    slli a1, a1, 5
    add a0, a0, a1
    li a1, 43
    bne a0, a1, .l279_96
.l279_91:
    lw a0, 4(s2)
    addi a0, a0, 1
    addi a7, a7, -1
    sw a0, 4(s2)
    beqz a7, .l279_97
.l279_96:
    lw a1, 20(s2)
    beqz a1, .l279_98
    lw a0, 4(s2)
    lw a2, 8(s2)
    bgeu a0, a2, .l279_99
    lw a1, 0(s2)
    add a0, a1, a0
    lbu a0, 0(a0)
    j .l279_100
.l279_98:
    lw a0, 0(s2)
    lw a1, 4(s2)
    add a0, a0, a1
    lbu a0, 0(a0)
    bnez a0, .l279_100
    j .l279_101
.l279_97:
    li a0, 0
    j .l279_100
.l279_99:
    mv a0, s2
    mv s6, s4
    mv s4, a7
    jalr a1
    mv a7, s4
    mv s4, s6
    bltz a0, .l279_101
.l279_100:
    addi a1, a0, -65
    sltiu a1, a1, 26
    slli a1, a1, 5
    add a0, a0, a1
    li a1, 48
    bne a0, a1, .l279_101
    lw a0, 4(s2)
    addi a0, a0, 1
    addi s3, a7, -1
    sw a0, 4(s2)
    beqz s3, .l279_102
    lw a1, 20(s2)
    beqz a1, .l279_103
    lw a2, 8(s2)
    bgeu a0, a2, .l279_104
    lw a1, 0(s2)
    add a0, a1, a0
    lbu a0, 0(a0)
    j .l279_105
.l279_101:
    bnez s1, .l279_106
    li s1, 10
.l279_106:
    li a4, 0
    mv s3, a7
    j .l279_107
.l279_102:
    li a0, 0
    j .l279_105
.l279_85:
    snez a2, s11
.l279_86:
    lw a1, 0(s2)
    lw a3, 4(s2)
    add a0, a1, s1
    add a1, a1, a3
    li a3, 12
    mul a2, a2, a3
    lw a3, 32(sp)
    add a2, a3, a2
    addi a3, sp, 64
    call __lasm_read
    lw a2, 52(sp)
    lw a0, 0(a2)
    addi a1, a0, 4
    sw a1, 0(a2)
    lw a0, 0(a0)
    li a1, 16
    bne s5, a1, .l279_108
    lw a1, 64(sp)
    sw zero, 108(sp)
    sw zero, 104(sp)
    sw zero, 100(sp)
    sw zero, 96(sp)
    li a2, 1
    bne a1, a2, .l279_109
    lw a4, 72(sp)
    lui a5, 524288
    addi a5, a5, -1
    lui a3, 524272
    li s1, 37
    li s5, 10
    bne a4, a5, .l279_110
    lui a2, 524272
    j .l279_111
.l279_108:
    lw a2, 64(sp)
    li s1, 37
    li s5, 10
    li a1, 3
    beqz s11, .l279_112
    beq a2, a1, .l279_113
    lui a1, 524032
    li a3, 2
    beq a2, a3, .l279_114
    li a3, 1
    bne a2, a3, .l279_115
    lw a3, 72(sp)
    lui a2, 524288
    addi a2, a2, -1
    bne a3, a2, .l279_116
.l279_114:
    li a2, 0
    j .l279_117
.l279_103:
    lw a1, 0(s2)
    add a0, a1, a0
    lbu a0, 0(a0)
    bnez a0, .l279_105
    j .l279_118
.l279_104:
    mv a0, s2
    mv s6, s4
    mv s4, a7
    jalr a1
    mv a7, s4
    mv s4, s6
    bltz a0, .l279_118
.l279_105:
    addi a1, a0, -65
    sltiu a1, a1, 26
    slli a1, a1, 5
    andi a2, s1, 10
    add a0, a0, a1
    bnez a2, .l279_119
    li a1, 120
    bne a0, a1, .l279_119
    lw a0, 4(s2)
    addi a0, a0, 1
    sw a0, 4(s2)
    addi s3, a7, -2
    li s1, 16
    j .l279_120
.l279_119:
    li a1, 7
    bltu a1, s1, .l279_118
    lw a1, 28(sp)
    beqz a1, .l279_118
    li a1, 98
    bne a0, a1, .l279_118
    lw a0, 4(s2)
    addi a0, a0, 1
    sw a0, 4(s2)
    addi s3, a7, -2
    li s1, 2
    j .l279_120
.l279_118:
    bnez s1, .l279_120
    li s1, 8
.l279_120:
    li a4, 1
.l279_107:
    addi a0, s5, -8
    snez s6, a0
    addi s6, s6, -1
    li a0, -1
    sw a0, 60(sp)
    addi a1, s8, -45
    sw a1, 20(sp)
    beq s4, s0, .l279_121
    li a0, 100
    bne s4, a0, .l279_122
.l279_121:
    mv a3, s4
    seqz a0, a1
    li a1, -1
    srli a1, a1, 1
    slli a2, s6, 31
    or a1, a1, a2
    srli s6, s6, 1
    add a0, a1, a0
    sw a0, 60(sp)
    sltu a0, a0, a1
    add s6, s6, a0
    j .l279_123
.l279_122:
    mv a3, s4
.l279_123:
    li s8, 0
    li s11, 0
    li a5, 0
    addi a0, a3, -100
    seqz a0, a0
    addi a1, a3, -105
    seqz a1, a1
    or a0, a0, a1
    sw a0, 16(sp)
    sw s1, 48(sp)
    beqz s3, .l279_124
.l279_125:
    lw a1, 20(s2)
    beqz a1, .l279_126
    lw a0, 4(s2)
    lw a2, 8(s2)
    bgeu a0, a2, .l279_127
    lw a1, 0(s2)
    add a0, a1, a0
    lbu a0, 0(a0)
    j .l279_128
.l279_126:
    lw a0, 0(s2)
    lw a1, 4(s2)
    add a0, a0, a1
    lbu a0, 0(a0)
    bnez a0, .l279_128
    j .l279_129
.l279_127:
    mv a0, s2
    mv s4, s6
    mv s6, a4
    mv s1, s3
    mv s3, a5
    jalr a1
    mv a5, s3
    mv s3, s1
    lw s1, 48(sp)
    mv a4, s6
    mv s6, s4
    bgez a0, .l279_128
    li a0, 0
    j .l279_129
.l279_128:
    addi a1, a0, -65
    sltiu a1, a1, 26
    slli a1, a1, 5
    add a0, a0, a1
    addi a1, a0, -48
    li a2, 10
    bltu a1, a2, .l279_130
.l279_129:
    addi a1, a0, -65
    sltiu a1, a1, 26
    slli a1, a1, 5
    add a0, a0, a1
    addi a1, a0, -97
    li a2, 5
    bltu a2, a1, .l279_131
    addi a1, a0, -87
.l279_130:
    bgeu a1, s1, .l279_131
    mulhu a2, s8, s1
    mul a0, s11, s1
    add a0, a2, a0
    sltu a2, a0, a2
    mulhu a3, s11, s1
    snez a3, a3
    or a3, a3, a2
    mul a2, s8, s1
    li a4, 1
    beqz a3, .l279_132
    mv s8, a2
    mv s11, a0
    li a0, 1
    j .l279_133
.l279_132:
    add s8, a2, a1
    sltu a1, s8, a2
    add s11, a0, a1
    beq s11, s6, .l279_134
    sltu a2, s6, s11
    j .l279_135
.l279_134:
    lw a2, 60(sp)
    sltu a2, a2, s8
.l279_135:
    sltu a0, s11, a0
    and a0, a1, a0
    or a2, a0, a2
    li a0, 1
    bnez a2, .l279_133
    mv a0, a5
.l279_133:
    lw a1, 4(s2)
    addi a1, a1, 1
    sw a1, 4(s2)
    addi s3, s3, -1
    mv a5, a0
    bnez s3, .l279_125
.l279_124:
    li a0, 0
    j .l279_128
.l279_131:
    beqz a5, .l279_136
    lui a0, %hi(__lasm_errno)
    li a1, 34
    sw a1, %lo(__lasm_errno)(a0)
    lw s8, 60(sp)
    mv s11, s6
.l279_136:
    seqz a0, a5
    lw a1, 20(sp)
    seqz a1, a1
    lw a2, 16(sp)
    or a0, a2, a0
    and a0, a1, a0
    lw s3, 56(sp)
    beqz a0, .l279_137
    snez a0, s8
    neg s8, s8
    neg a1, s11
    sub s11, a1, a0
.l279_137:
    li a1, 1
    mv a0, s3
    beqz a4, .l279_138
    li a1, 4
    lw a0, 24(sp)
.l279_138:
    beqz a4, .l279_75
    li a2, 42
    lw a3, 12(sp)
    beq a3, a2, .l279_75
    lw a3, 52(sp)
    lw a0, 0(a3)
    addi a1, a0, 4
    li a2, 8
    sw a1, 0(a3)
    blt s5, a2, .l279_139
    li s5, 8
.l279_139:
    lw a0, 0(a0)
    li a1, 2
    beq s5, a1, .l279_140
    li a1, 4
    beq s5, a1, .l279_141
    li a1, 8
    bne s5, a1, .l279_142
    sw s8, 0(a0)
    sw s11, 4(a0)
    j .l279_143
.l279_141:
    sw s8, 0(a0)
    j .l279_143
.l279_140:
    sh s8, 0(a0)
    j .l279_143
.l279_142:
    sb s8, 0(a0)
.l279_143:
    addi s3, s3, 1
.l279_28:
    li s1, 37
.l279_49:
    li s5, 10
.l279_7:
    lbu a1, 1(s10)
    addi s10, s10, 1
    mv a0, s3
    bnez a1, .l279_1
    j .l279_95
.l279_109:
    seqz a2, a1
    addi a2, a2, -1
    lui a3, 524272
    and a3, a2, a3
    li s1, 37
    li s5, 10
    j .l279_144
.l279_112:
    beq a2, a1, .l279_145
    lui a1, 522240
    li a3, 2
    beq a2, a3, .l279_146
    li a3, 1
    bne a2, a3, .l279_147
    lw a2, 72(sp)
    lui a3, 524288
    addi a3, a3, -1
    beq a2, a3, .l279_146
    lw a1, 76(sp)
    slli a2, a2, 23
    lui a3, 258048
    add a1, a1, a3
    add a1, a2, a1
    j .l279_146
.l279_110:
    slli a2, a4, 16
    lui a6, 262112
    add a2, a2, a6
.l279_111:
    bne a4, a5, .l279_148
.l279_144:
    addi a1, a1, -3
    seqz a1, a1
    slli a1, a1, 15
    or a2, a3, a1
    j .l279_149
.l279_148:
    addi a1, sp, 96
    addi a3, sp, 76
    addi a5, sp, 88
.l279_150:
    lw a4, 0(a3)
    sw a4, 0(a1)
    addi a3, a3, 4
    addi a1, a1, 4
    bne a3, a5, .l279_150
    lw a1, 88(sp)
    add a2, a1, a2
.l279_149:
    lw a1, 68(sp)
    slli a1, a1, 31
    lw a3, 104(sp)
    lw a4, 100(sp)
    lw a5, 96(sp)
    or a1, a1, a2
    sw a3, 8(a0)
    sw a4, 4(a0)
    sw a5, 0(a0)
    sw a1, 12(a0)
    j .l279_151
.l279_113:
    li a2, 0
    lui a1, 524160
    j .l279_117
.l279_115:
    li a2, 0
    li a1, 0
    j .l279_117
.l279_145:
    lui a1, 523264
    j .l279_146
.l279_147:
    li a1, 0
.l279_146:
    lw a2, 68(sp)
    slli a2, a2, 31
    or a1, a2, a1
    sw a1, 0(a0)
    j .l279_151
.l279_116:
    lw a1, 80(sp)
    lw a2, 76(sp)
    addi a3, a3, 1022
    slli a3, a3, 20
    add a1, a1, a3
.l279_117:
    lw a3, 68(sp)
    slli a3, a3, 31
    or a1, a3, a1
    sw a2, 0(a0)
    sw a1, 4(a0)
.l279_151:
    addi s3, s3, 1
    j .l279_7
.l279_0:
    li a0, 0
    j .l279_95
.l279_48:
    lw a0, 56(sp)
    j .l279_95
.l279_15:
    slti a0, a0, 0
    xori a0, a0, 1
    snez a1, s3
    or a0, a0, a1
    addi a0, a0, -1
    or a0, a0, s3
    j .l279_95
.l279_46:
    lw a1, 56(sp)
    snez a0, a1
    addi a0, a0, -1
    or a0, a0, a1
.l279_95:
    lw ra, 172(sp)
    lw s0, 168(sp)
    lw s1, 164(sp)
    lw s2, 160(sp)
    lw s3, 156(sp)
    lw s4, 152(sp)
    lw s5, 148(sp)
    lw s6, 144(sp)
    lw s7, 140(sp)
    lw s8, 136(sp)
    lw s9, 132(sp)
    lw s10, 128(sp)
    lw s11, 124(sp)
    addi sp, sp, 176
    ret
.l279_77:
    mv a0, s3
    j .l279_95

__lasm_more:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    sw s1, 4(sp)
    sw s2, 0(sp)
    mv s1, a0
    lw a0, 16(a0)
    call fgetc
    mv s0, a0
    bltz a0, .l280_0
    lw a1, 8(s1)
    lw a2, 12(s1)
    lw a0, 0(s1)
    bne a1, a2, .l280_1
    bnez a1, .l280_2
    li s2, 256
    j .l280_3
.l280_2:
    slli s2, a1, 1
.l280_3:
    mv a1, s2
    call realloc
    beqz a0, .l280_4
    lw a1, 8(s1)
    sw a0, 0(s1)
    sw s2, 12(s1)
.l280_1:
    addi a2, a1, 1
    sw a2, 8(s1)
    add a0, a0, a1
    sb s0, 0(a0)
.l280_0:
    mv a0, s0
    lw ra, 12(sp)
    lw s0, 8(sp)
    lw s1, 4(sp)
    lw s2, 0(sp)
    addi sp, sp, 16
    ret
.l280_4:
    lw a1, 16(s1)
    mv a0, s0
    call ungetc
    li s0, -1
    j .l280_0

__lasm_scan_file:
    addi sp, sp, -48
    sw ra, 44(sp)
    sw s0, 40(sp)
    sw s1, 36(sp)
    mv s0, a0
    sw zero, 8(sp)
    sw zero, 12(sp)
    sw zero, 16(sp)
    sw zero, 20(sp)
    sw a0, 24(sp)
    lui a0, %hi(__lasm_more)
    addi a0, a0, %lo(__lasm_more)
    sw a0, 28(sp)
    sw a4, 32(sp)
    addi a0, sp, 8
    call __lasm_scan
    lw a1, 12(sp)
    lw a2, 16(sp)
    mv s1, a0
    bgeu a1, a2, .l281_0
    lw a0, 8(sp)
    add a0, a0, a1
    lbu a0, 0(a0)
    mv a1, s0
    call ungetc
.l281_0:
    lw a0, 8(sp)
    call free
    mv a0, s1
    lw ra, 44(sp)
    lw s0, 40(sp)
    lw s1, 36(sp)
    addi sp, sp, 48
    ret

vsscanf:
    addi sp, sp, -48
    sw ra, 44(sp)
    sw a2, 12(sp)
    sw a2, 8(sp)
    sw a0, 16(sp)
    sw zero, 20(sp)
    sw zero, 36(sp)
    sw zero, 40(sp)
    addi a0, sp, 16
    addi a2, sp, 8
    li a3, 0
    call __lasm_scan
    lw ra, 44(sp)
    addi sp, sp, 48
    ret

sscanf:
    addi sp, sp, -64
    sw ra, 36(sp)
    sw a7, 60(sp)
    sw a6, 56(sp)
    sw a5, 52(sp)
    sw a4, 48(sp)
    sw a3, 44(sp)
    sw a2, 40(sp)
    addi a2, sp, 40
    sw a2, 4(sp)
    sw a0, 8(sp)
    sw zero, 12(sp)
    sw zero, 28(sp)
    sw zero, 32(sp)
    addi a0, sp, 8
    addi a2, sp, 4
    li a3, 0
    call __lasm_scan
    lw ra, 36(sp)
    addi sp, sp, 64
    ret

vfscanf:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw a2, 8(sp)
    sw a2, 4(sp)
    addi a2, sp, 4
    li a3, 0
    li a4, 0
    call __lasm_scan_file
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

fscanf:
    addi sp, sp, -32
    sw ra, 4(sp)
    sw a7, 28(sp)
    sw a6, 24(sp)
    sw a5, 20(sp)
    sw a4, 16(sp)
    sw a3, 12(sp)
    sw a2, 8(sp)
    addi a2, sp, 8
    sw a2, 0(sp)
    mv a2, sp
    li a3, 0
    li a4, 0
    call __lasm_scan_file
    lw ra, 4(sp)
    addi sp, sp, 32
    ret

vscanf:
    addi sp, sp, -16
    sw ra, 12(sp)
    mv a3, a0
    sw a1, 8(sp)
    sw a1, 4(sp)
    addi a2, sp, 4
    li a0, 0
    mv a1, a3
    li a3, 0
    li a4, 0
    call __lasm_scan_file
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

scanf:
    addi sp, sp, -48
    sw ra, 12(sp)
    mv t0, a0
    sw a7, 44(sp)
    sw a6, 40(sp)
    sw a5, 36(sp)
    sw a4, 32(sp)
    sw a3, 28(sp)
    sw a2, 24(sp)
    sw a1, 20(sp)
    addi a0, sp, 20
    sw a0, 8(sp)
    addi a2, sp, 8
    li a0, 0
    mv a1, t0
    li a3, 0
    li a4, 0
    call __lasm_scan_file
    lw ra, 12(sp)
    addi sp, sp, 48
    ret

__isoc99_vsscanf:
    addi sp, sp, -48
    sw ra, 44(sp)
    sw a2, 12(sp)
    sw a2, 8(sp)
    sw a0, 16(sp)
    sw zero, 20(sp)
    sw zero, 36(sp)
    sw zero, 40(sp)
    addi a0, sp, 16
    addi a2, sp, 8
    li a3, 0
    call __lasm_scan
    lw ra, 44(sp)
    addi sp, sp, 48
    ret

__isoc99_sscanf:
    addi sp, sp, -64
    sw ra, 36(sp)
    sw a7, 60(sp)
    sw a6, 56(sp)
    sw a5, 52(sp)
    sw a4, 48(sp)
    sw a3, 44(sp)
    sw a2, 40(sp)
    addi a2, sp, 40
    sw a2, 4(sp)
    sw a0, 8(sp)
    sw zero, 12(sp)
    sw zero, 28(sp)
    sw zero, 32(sp)
    addi a0, sp, 8
    addi a2, sp, 4
    li a3, 0
    call __lasm_scan
    lw ra, 36(sp)
    addi sp, sp, 64
    ret

__isoc99_vfscanf:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw a2, 8(sp)
    sw a2, 4(sp)
    addi a2, sp, 4
    li a3, 0
    li a4, 0
    call __lasm_scan_file
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

__isoc99_fscanf:
    addi sp, sp, -32
    sw ra, 4(sp)
    sw a7, 28(sp)
    sw a6, 24(sp)
    sw a5, 20(sp)
    sw a4, 16(sp)
    sw a3, 12(sp)
    sw a2, 8(sp)
    addi a2, sp, 8
    sw a2, 0(sp)
    mv a2, sp
    li a3, 0
    li a4, 0
    call __lasm_scan_file
    lw ra, 4(sp)
    addi sp, sp, 32
    ret

__isoc99_vscanf:
    addi sp, sp, -16
    sw ra, 12(sp)
    mv a3, a0
    sw a1, 8(sp)
    sw a1, 4(sp)
    addi a2, sp, 4
    li a0, 0
    mv a1, a3
    li a3, 0
    li a4, 0
    call __lasm_scan_file
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

__isoc99_scanf:
    addi sp, sp, -48
    sw ra, 12(sp)
    mv t0, a0
    sw a7, 44(sp)
    sw a6, 40(sp)
    sw a5, 36(sp)
    sw a4, 32(sp)
    sw a3, 28(sp)
    sw a2, 24(sp)
    sw a1, 20(sp)
    addi a0, sp, 20
    sw a0, 8(sp)
    addi a2, sp, 8
    li a0, 0
    mv a1, t0
    li a3, 0
    li a4, 0
    call __lasm_scan_file
    lw ra, 12(sp)
    addi sp, sp, 48
    ret

__isoc23_vsscanf:
    addi sp, sp, -48
    sw ra, 44(sp)
    sw a2, 12(sp)
    sw a2, 8(sp)
    sw a0, 16(sp)
    sw zero, 20(sp)
    sw zero, 36(sp)
    sw zero, 40(sp)
    addi a0, sp, 16
    addi a2, sp, 8
    li a3, 1
    call __lasm_scan
    lw ra, 44(sp)
    addi sp, sp, 48
    ret

__isoc23_sscanf:
    addi sp, sp, -64
    sw ra, 36(sp)
    sw a7, 60(sp)
    sw a6, 56(sp)
    sw a5, 52(sp)
    sw a4, 48(sp)
    sw a3, 44(sp)
    sw a2, 40(sp)
    addi a2, sp, 40
    sw a2, 4(sp)
    sw a0, 8(sp)
    sw zero, 12(sp)
    sw zero, 28(sp)
    sw zero, 32(sp)
    addi a0, sp, 8
    addi a2, sp, 4
    li a3, 1
    call __lasm_scan
    lw ra, 36(sp)
    addi sp, sp, 64
    ret

__isoc23_vfscanf:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw a2, 8(sp)
    sw a2, 4(sp)
    addi a2, sp, 4
    li a3, 1
    li a4, 0
    call __lasm_scan_file
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

__isoc23_fscanf:
    addi sp, sp, -32
    sw ra, 4(sp)
    sw a7, 28(sp)
    sw a6, 24(sp)
    sw a5, 20(sp)
    sw a4, 16(sp)
    sw a3, 12(sp)
    sw a2, 8(sp)
    addi a2, sp, 8
    sw a2, 0(sp)
    mv a2, sp
    li a3, 1
    li a4, 0
    call __lasm_scan_file
    lw ra, 4(sp)
    addi sp, sp, 32
    ret

__isoc23_vscanf:
    addi sp, sp, -16
    sw ra, 12(sp)
    mv a4, a0
    sw a1, 8(sp)
    sw a1, 4(sp)
    addi a2, sp, 4
    li a3, 1
    li a0, 0
    mv a1, a4
    li a4, 0
    call __lasm_scan_file
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

__isoc23_scanf:
    addi sp, sp, -48
    sw ra, 12(sp)
    mv t0, a0
    sw a7, 44(sp)
    sw a6, 40(sp)
    sw a5, 36(sp)
    sw a4, 32(sp)
    sw a3, 28(sp)
    sw a2, 24(sp)
    sw a1, 20(sp)
    addi a0, sp, 20
    sw a0, 8(sp)
    addi a2, sp, 8
    li a3, 1
    li a0, 0
    mv a1, t0
    li a4, 0
    call __lasm_scan_file
    lw ra, 12(sp)
    addi sp, sp, 48
    ret

__lasm_scan_wide:
    addi sp, sp, -80
    sw ra, 76(sp)
    sw s0, 72(sp)
    sw s1, 68(sp)
    sw s2, 64(sp)
    sw s3, 60(sp)
    sw s4, 56(sp)
    sw s5, 52(sp)
    sw s6, 48(sp)
    sw s7, 44(sp)
    sw s8, 40(sp)
    addi s0, sp, 80
    mv s1, a4
    mv s2, a3
    mv s5, a1
    mv s3, a0
    sw a1, -44(s0)
    sw a2, -48(s0)
    sw a2, -76(s0)
    addi a1, s0, -76
    li a2, -1
    li s4, -1
    li a0, 0
    li a3, 0
    li a4, 0
    call wcsnrtombs
    mv s6, a0
    beqz s5, .l300_0
    sw s5, -76(s0)
    addi a1, s0, -76
    li a2, -1
    li a0, 0
    li a3, 0
    li a4, 0
    call wcsnrtombs
    mv s7, a0
    bgez s6, .l300_1
    j .l300_2
.l300_0:
    li s7, 0
    bltz s6, .l300_2
.l300_1:
    bltz s7, .l300_2
    mv s8, sp
    addi a3, s6, 1
    addi s6, s6, 16
    andi a0, s6, -16
    sub s6, sp, a0
    mv sp, s6
    addi a1, s0, -48
    li a2, -1
    li s4, -1
    mv a0, s6
    li a4, 0
    call wcsnrtombs
    beqz s5, .l300_3
    addi s7, s7, 1
    li a0, 0
    mv a1, s7
    call realloc
    beqz a0, .l300_4
    mv s3, a0
    addi a1, s0, -44
    li a2, -1
    mv a3, s7
    li a4, 0
    call wcsnrtombs
    sw s3, -76(s0)
    sw zero, -72(s0)
    sw zero, -68(s0)
    sw zero, -64(s0)
    sw zero, -60(s0)
    sw zero, -56(s0)
    li a0, 1
    sw a0, -52(s0)
    addi a0, s0, -76
    mv a1, s6
    mv a2, s2
    mv a3, s1
    call __lasm_scan
    mv s4, a0
    mv a0, s3
    call free
    j .l300_4
.l300_3:
    li a4, 1
    mv a0, s3
    mv a1, s6
    mv a2, s2
    mv a3, s1
    call __lasm_scan_file
    mv s4, a0
.l300_4:
    mv sp, s8
.l300_2:
    mv a0, s4
    addi sp, s0, -80
    lw ra, 76(sp)
    lw s0, 72(sp)
    lw s1, 68(sp)
    lw s2, 64(sp)
    lw s3, 60(sp)
    lw s4, 56(sp)
    lw s5, 52(sp)
    lw s6, 48(sp)
    lw s7, 44(sp)
    lw s8, 40(sp)
    addi sp, sp, 80
    ret

vswscanf:
    addi sp, sp, -16
    sw ra, 12(sp)
    mv a4, a1
    mv a1, a0
    sw a2, 8(sp)
    sw a2, 4(sp)
    addi a3, sp, 4
    li a0, 0
    mv a2, a4
    li a4, 0
    call __lasm_scan_wide
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

swscanf:
    addi sp, sp, -32
    sw ra, 4(sp)
    mv t0, a1
    mv a1, a0
    sw a7, 28(sp)
    sw a6, 24(sp)
    sw a5, 20(sp)
    sw a4, 16(sp)
    sw a3, 12(sp)
    sw a2, 8(sp)
    addi a0, sp, 8
    sw a0, 0(sp)
    mv a3, sp
    li a0, 0
    mv a2, t0
    li a4, 0
    call __lasm_scan_wide
    lw ra, 4(sp)
    addi sp, sp, 32
    ret

vfwscanf:
    addi sp, sp, -16
    sw ra, 12(sp)
    mv a4, a1
    sw a2, 8(sp)
    sw a2, 4(sp)
    addi a3, sp, 4
    li a1, 0
    mv a2, a4
    li a4, 0
    call __lasm_scan_wide
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

fwscanf:
    addi sp, sp, -32
    sw ra, 4(sp)
    mv t0, a1
    sw a7, 28(sp)
    sw a6, 24(sp)
    sw a5, 20(sp)
    sw a4, 16(sp)
    sw a3, 12(sp)
    sw a2, 8(sp)
    addi a1, sp, 8
    sw a1, 0(sp)
    mv a3, sp
    li a1, 0
    mv a2, t0
    li a4, 0
    call __lasm_scan_wide
    lw ra, 4(sp)
    addi sp, sp, 32
    ret

vwscanf:
    addi sp, sp, -16
    sw ra, 12(sp)
    mv a2, a0
    sw a1, 8(sp)
    sw a1, 4(sp)
    addi a3, sp, 4
    li a0, 0
    li a1, 0
    li a4, 0
    call __lasm_scan_wide
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

wscanf:
    addi sp, sp, -48
    sw ra, 12(sp)
    mv t0, a0
    sw a7, 44(sp)
    sw a6, 40(sp)
    sw a5, 36(sp)
    sw a4, 32(sp)
    sw a3, 28(sp)
    sw a2, 24(sp)
    sw a1, 20(sp)
    addi a0, sp, 20
    sw a0, 8(sp)
    addi a3, sp, 8
    li a0, 0
    li a1, 0
    mv a2, t0
    li a4, 0
    call __lasm_scan_wide
    lw ra, 12(sp)
    addi sp, sp, 48
    ret

__isoc99_vswscanf:
    addi sp, sp, -16
    sw ra, 12(sp)
    mv a4, a1
    mv a1, a0
    sw a2, 8(sp)
    sw a2, 4(sp)
    addi a3, sp, 4
    li a0, 0
    mv a2, a4
    li a4, 0
    call __lasm_scan_wide
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

__isoc99_swscanf:
    addi sp, sp, -32
    sw ra, 4(sp)
    mv t0, a1
    mv a1, a0
    sw a7, 28(sp)
    sw a6, 24(sp)
    sw a5, 20(sp)
    sw a4, 16(sp)
    sw a3, 12(sp)
    sw a2, 8(sp)
    addi a0, sp, 8
    sw a0, 0(sp)
    mv a3, sp
    li a0, 0
    mv a2, t0
    li a4, 0
    call __lasm_scan_wide
    lw ra, 4(sp)
    addi sp, sp, 32
    ret

__isoc99_vfwscanf:
    addi sp, sp, -16
    sw ra, 12(sp)
    mv a4, a1
    sw a2, 8(sp)
    sw a2, 4(sp)
    addi a3, sp, 4
    li a1, 0
    mv a2, a4
    li a4, 0
    call __lasm_scan_wide
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

__isoc99_fwscanf:
    addi sp, sp, -32
    sw ra, 4(sp)
    mv t0, a1
    sw a7, 28(sp)
    sw a6, 24(sp)
    sw a5, 20(sp)
    sw a4, 16(sp)
    sw a3, 12(sp)
    sw a2, 8(sp)
    addi a1, sp, 8
    sw a1, 0(sp)
    mv a3, sp
    li a1, 0
    mv a2, t0
    li a4, 0
    call __lasm_scan_wide
    lw ra, 4(sp)
    addi sp, sp, 32
    ret

__isoc99_vwscanf:
    addi sp, sp, -16
    sw ra, 12(sp)
    mv a2, a0
    sw a1, 8(sp)
    sw a1, 4(sp)
    addi a3, sp, 4
    li a0, 0
    li a1, 0
    li a4, 0
    call __lasm_scan_wide
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

__isoc99_wscanf:
    addi sp, sp, -48
    sw ra, 12(sp)
    mv t0, a0
    sw a7, 44(sp)
    sw a6, 40(sp)
    sw a5, 36(sp)
    sw a4, 32(sp)
    sw a3, 28(sp)
    sw a2, 24(sp)
    sw a1, 20(sp)
    addi a0, sp, 20
    sw a0, 8(sp)
    addi a3, sp, 8
    li a0, 0
    li a1, 0
    mv a2, t0
    li a4, 0
    call __lasm_scan_wide
    lw ra, 12(sp)
    addi sp, sp, 48
    ret

__isoc23_vswscanf:
    addi sp, sp, -16
    sw ra, 12(sp)
    mv a5, a1
    mv a1, a0
    sw a2, 8(sp)
    sw a2, 4(sp)
    addi a3, sp, 4
    li a4, 1
    li a0, 0
    mv a2, a5
    call __lasm_scan_wide
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

__isoc23_swscanf:
    addi sp, sp, -32
    sw ra, 4(sp)
    mv t0, a1
    mv a1, a0
    sw a7, 28(sp)
    sw a6, 24(sp)
    sw a5, 20(sp)
    sw a4, 16(sp)
    sw a3, 12(sp)
    sw a2, 8(sp)
    addi a0, sp, 8
    sw a0, 0(sp)
    mv a3, sp
    li a4, 1
    li a0, 0
    mv a2, t0
    call __lasm_scan_wide
    lw ra, 4(sp)
    addi sp, sp, 32
    ret

__isoc23_vfwscanf:
    addi sp, sp, -16
    sw ra, 12(sp)
    mv a5, a1
    sw a2, 8(sp)
    sw a2, 4(sp)
    addi a3, sp, 4
    li a4, 1
    li a1, 0
    mv a2, a5
    call __lasm_scan_wide
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

__isoc23_fwscanf:
    addi sp, sp, -32
    sw ra, 4(sp)
    mv t0, a1
    sw a7, 28(sp)
    sw a6, 24(sp)
    sw a5, 20(sp)
    sw a4, 16(sp)
    sw a3, 12(sp)
    sw a2, 8(sp)
    addi a1, sp, 8
    sw a1, 0(sp)
    mv a3, sp
    li a4, 1
    li a1, 0
    mv a2, t0
    call __lasm_scan_wide
    lw ra, 4(sp)
    addi sp, sp, 32
    ret

__isoc23_vwscanf:
    addi sp, sp, -16
    sw ra, 12(sp)
    mv a2, a0
    sw a1, 8(sp)
    sw a1, 4(sp)
    addi a3, sp, 4
    li a4, 1
    li a0, 0
    li a1, 0
    call __lasm_scan_wide
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

__isoc23_wscanf:
    addi sp, sp, -48
    sw ra, 12(sp)
    mv t0, a0
    sw a7, 44(sp)
    sw a6, 40(sp)
    sw a5, 36(sp)
    sw a4, 32(sp)
    sw a3, 28(sp)
    sw a2, 24(sp)
    sw a1, 20(sp)
    addi a0, sp, 20
    sw a0, 8(sp)
    addi a3, sp, 8
    li a4, 1
    li a0, 0
    li a1, 0
    mv a2, t0
    call __lasm_scan_wide
    lw ra, 12(sp)
    addi sp, sp, 48
    ret

__lasm_formats:
    .word 24, 4294967170, 127, 53, 4294966274, 1023, 113, 4294950914
    .word 16383
    .balign 4

mbrtowc:
    mv a4, a0
    beqz a3, .l320_0
    beqz a1, .l320_1
.l320_2:
    beqz a1, .l320_3
.l320_4:
    mv t0, a1
    j .l320_5
.l320_0:
    lui a0, %hi(__lasm_wide_state)
    addi a3, a0, %lo(__lasm_wide_state)
    bnez a1, .l320_2
.l320_1:
    li a2, 1
    bnez a1, .l320_4
.l320_3:
    lui a0, %hi(.l320_6)
    addi t0, a0, %lo(.l320_6)
.l320_5:
    li a0, -2
    beqz a2, .l320_7
    addi sp, sp, -32
    sw s0, 28(sp)
    sw s1, 24(sp)
    sw s2, 20(sp)
    sw s3, 16(sp)
    sw s4, 12(sp)
    lw a5, 4(a3)
    seqz a1, a1
    addi a1, a1, -1
    and a1, a1, a4
    beqz a5, .l320_8
    lw a4, 0(a3)
    li t2, 0
.l320_9:
    add a6, a5, t2
    sub a7, a6, a2
    li t1, 6
    mul t1, a5, t1
    addi t1, t1, -6
    sub a2, a2, t2
    add t0, t0, t2
    li t2, 128
    lui t3, 1044480
    li t4, 3
    lui t5, 1048304
    lui t6, 1048320
    li s0, 2
    li s1, 27
    slli s1, s1, 11
.l320_10:
    beqz a2, .l320_11
    lbu s2, 0(t0)
    andi s3, s2, 192
    bne s3, t2, .l320_12
    srli s3, a4, 24
    and s4, a4, t3
    slli a4, a4, 8
    srli a4, a4, 2
    or a4, a4, s4
    andi s2, s2, 63
    or a4, a4, s2
    slli s2, a4, 8
    srli s2, s2, 8
    bne a5, s3, .l320_13
    andi s4, a5, 255
    sll s3, s2, t1
    beq s4, t4, .l320_14
    bne s4, s0, .l320_13
    srli s4, s3, 11
    beqz s4, .l320_12
    andi s3, s3, -2048
    bne s3, s1, .l320_13
    j .l320_12
.l320_14:
    add s3, s3, t5
    bltu s3, t6, .l320_12
.l320_13:
    addi a5, a5, -1
    addi t1, t1, -6
    addi a2, a2, -1
    addi t0, t0, 1
    bnez a5, .l320_10
    sw zero, 4(a3)
    sw zero, 0(a3)
    beqz a1, .l320_15
    sw s2, 0(a1)
.l320_15:
    mv a0, a6
    j .l320_16
.l320_8:
    lb a5, 0(t0)
    andi a4, a5, 255
    bltz a5, .l320_17
    beqz a1, .l320_18
    sw a4, 0(a1)
.l320_18:
    snez a0, a4
    j .l320_16
.l320_11:
    sw a4, 0(a3)
    sw a7, 4(a3)
    j .l320_16
.l320_17:
    li a5, 194
    bgeu a4, a5, .l320_19
.l320_12:
    sw zero, 4(a3)
    sw zero, 0(a3)
    lui a0, %hi(__lasm_errno)
    li a1, 84
    sw a1, %lo(__lasm_errno)(a0)
    li a0, -1
.l320_16:
    lw s0, 28(sp)
    lw s1, 24(sp)
    lw s2, 20(sp)
    lw s3, 16(sp)
    lw s4, 12(sp)
    addi sp, sp, 32
.l320_7:
    ret
.l320_19:
    li t2, 1
    li a6, 224
    li a5, 1
    bltu a4, a6, .l320_20
    li a6, 240
    li a5, 2
    bltu a4, a6, .l320_20
    li a6, 244
    li a5, 3
    bltu a6, a4, .l320_12
.l320_20:
    li a6, 63
    srl a6, a6, a5
    and a4, a6, a4
    slli a6, a5, 24
    or a4, a4, a6
    j .l320_9
    .section .rodata
.l320_6:
    .zero 1
    .balign 4

wcrtomb:
    li a2, 1
    beqz a0, .l321_0
    li a3, 127
    bltu a3, a1, .l321_1
    sb a1, 0(a0)
    j .l321_0
.l321_1:
    srli a2, a1, 16
    li a3, 16
    bltu a3, a2, .l321_2
    lui a3, 512
    addi a3, a3, -2048
    and a3, a1, a3
    li a4, 27
    slli a4, a4, 11
    beq a3, a4, .l321_2
    srli a3, a1, 11
    bnez a3, .l321_3
    li a2, 1
    j .l321_4
.l321_2:
    lui a0, %hi(__lasm_errno)
    li a1, 84
    sw a1, %lo(__lasm_errno)(a0)
    li a2, -1
    j .l321_0
.l321_3:
    seqz a2, a2
    xori a2, a2, 3
.l321_4:
    lui a3, 8
    addi a3, a3, -128
    srl a3, a3, a2
    li a4, 6
    mul a4, a2, a4
    srl a5, a1, a4
    or a3, a5, a3
    sb a3, 0(a0)
    addi a2, a2, 1
    addi a3, a0, 1
    addi a4, a4, -6
    add a0, a0, a2
.l321_5:
    srl a5, a1, a4
    andi a5, a5, 63
    addi a5, a5, 128
    sb a5, 0(a3)
    addi a3, a3, 1
    addi a4, a4, -6
    bne a3, a0, .l321_5
.l321_0:
    mv a0, a2
    ret

mbrlen:
    mv a3, a2
    mv a2, a1
    mv a1, a0
    li a0, 0
    tail mbrtowc

mbsinit:
    beqz a0, .l323_0
    lw a0, 4(a0)
    seqz a0, a0
    ret
.l323_0:
    li a0, 1
    ret

__ctype_get_mb_cur_max:
    li a0, 4
    ret

mbtowc:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw zero, 4(sp)
    sw zero, 0(sp)
    beqz a1, .l325_0
    mv a3, sp
    call mbrtowc
    srai a1, a0, 31
    or a0, a1, a0
    j .l325_1
.l325_0:
    li a0, 0
.l325_1:
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

mblen:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw zero, 4(sp)
    sw zero, 0(sp)
    beqz a0, .l326_0
    mv a2, a1
    mv a1, a0
    mv a3, sp
    li a0, 0
    call mbrtowc
    srai a1, a0, 31
    or a0, a1, a0
.l326_0:
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

wctomb:
    beqz a0, .l327_0
    tail wcrtomb
.l327_0:
    ret

mbsnrtowcs:
    addi sp, sp, -48
    sw ra, 44(sp)
    sw s0, 40(sp)
    sw s1, 36(sp)
    sw s2, 32(sp)
    sw s3, 28(sp)
    sw s4, 24(sp)
    sw s5, 20(sp)
    sw s6, 16(sp)
    sw s7, 12(sp)
    sw s8, 8(sp)
    sw s9, 4(sp)
    mv s0, a1
    mv s3, a0
    lw s2, 0(a1)
    snez a0, a0
    seqz a1, a3
    and a0, a0, a1
    li s1, 0
    bnez a0, .l328_0
    add a0, s2, a2
    srai a2, a2, 31
    or s6, a2, a0
    bgeu s2, s6, .l328_0
    mv s4, a3
    mv s5, a4
    li s1, 0
    li s7, -2
    seqz s8, s3
    mv s9, s3
.l328_1:
    sub a2, s6, s2
    mv a0, sp
    mv a1, s2
    mv a3, s5
    call mbrtowc
    beq a0, s7, .l328_2
    bltz a0, .l328_3
    beqz s3, .l328_4
    lw a1, 0(sp)
    sw a1, 0(s9)
    bnez a0, .l328_5
    j .l328_6
.l328_4:
    beqz a0, .l328_7
.l328_5:
    addi s1, s1, 1
    sltu a1, s1, s4
    or a1, s8, a1
    add s2, s2, a0
    beqz a1, .l328_0
    addi s9, s9, 4
    bltu s2, s6, .l328_1
    j .l328_0
.l328_2:
    mv s2, s6
.l328_0:
    beqz s3, .l328_7
.l328_8:
    sw s2, 0(s0)
.l328_7:
    mv a0, s1
    lw ra, 44(sp)
    lw s0, 40(sp)
    lw s1, 36(sp)
    lw s2, 32(sp)
    lw s3, 28(sp)
    lw s4, 24(sp)
    lw s5, 20(sp)
    lw s6, 16(sp)
    lw s7, 12(sp)
    lw s8, 8(sp)
    lw s9, 4(sp)
    addi sp, sp, 48
    ret
.l328_3:
    li s1, -1
    bnez s3, .l328_8
    j .l328_7
.l328_6:
    li s2, 0
    j .l328_8

mbsrtowcs:
    mv a4, a3
    mv a3, a2
    bnez a4, .l329_0
    lui a2, %hi(__lasm_text_state)
    addi a4, a2, %lo(__lasm_text_state)
.l329_0:
    li a2, -1
    tail mbsnrtowcs

mbstowcs:
    addi sp, sp, -16
    sw ra, 12(sp)
    mv a3, a2
    sw a1, 8(sp)
    sw zero, 4(sp)
    sw zero, 0(sp)
    addi a1, sp, 8
    li a2, -1
    mv a4, sp
    call mbsnrtowcs
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

wcsnrtombs:
    addi sp, sp, -48
    sw ra, 44(sp)
    sw s0, 40(sp)
    sw s1, 36(sp)
    sw s2, 32(sp)
    sw s3, 28(sp)
    sw s4, 24(sp)
    sw s5, 20(sp)
    sw s6, 16(sp)
    mv s0, a1
    lw s5, 0(a1)
    mv s2, a0
    beqz a2, .l331_0
    mv s3, a3
    mv s4, a2
    li s1, 0
    addi s6, sp, 12
.l331_1:
    lw a1, 0(s5)
    addi a0, sp, 12
    call wcrtomb
    bltz a0, .l331_2
    add a1, a0, s1
    beqz s2, .l331_3
    bltu s3, a1, .l331_4
.l331_3:
    beqz s2, .l331_5
    beqz a0, .l331_5
    li a2, 0
    add a3, s2, s1
.l331_6:
    add a4, s6, a2
    lbu a4, 0(a4)
    add a5, a3, a2
    addi a2, a2, 1
    sb a4, 0(a5)
    blt a2, a0, .l331_6
.l331_5:
    lw a0, 0(s5)
    beqz a0, .l331_7
    addi s4, s4, -1
    addi s5, s5, 4
    mv s1, a1
    bnez s4, .l331_1
    j .l331_8
.l331_0:
    li a1, 0
.l331_8:
    mv s1, a1
    bnez s2, .l331_4
    j .l331_9
.l331_2:
    li s1, -1
    bnez s2, .l331_4
    j .l331_9
.l331_7:
    beqz s2, .l331_9
    li s5, 0
.l331_4:
    sw s5, 0(s0)
.l331_9:
    mv a0, s1
    lw ra, 44(sp)
    lw s0, 40(sp)
    lw s1, 36(sp)
    lw s2, 32(sp)
    lw s3, 28(sp)
    lw s4, 24(sp)
    lw s5, 20(sp)
    lw s6, 16(sp)
    addi sp, sp, 48
    ret

wcsrtombs:
    mv a3, a2
    li a2, -1
    tail wcsnrtombs

wcstombs:
    addi sp, sp, -16
    sw ra, 12(sp)
    mv a3, a2
    sw a1, 8(sp)
    addi a1, sp, 8
    li a2, -1
    call wcsnrtombs
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

btowc:
    sltiu a1, a0, 128
    addi a1, a1, -1
    or a0, a1, a0
    ret

wctob:
    sltiu a1, a0, 128
    addi a1, a1, -1
    or a0, a1, a0
    ret

__mbstowcs_chk:
    addi sp, sp, -16
    sw ra, 12(sp)
    mv a3, a2
    sw a1, 8(sp)
    sw zero, 4(sp)
    sw zero, 0(sp)
    addi a1, sp, 8
    li a2, -1
    mv a4, sp
    call mbsnrtowcs
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

__wcstombs_chk:
    addi sp, sp, -16
    sw ra, 12(sp)
    mv a3, a2
    sw a1, 8(sp)
    addi a1, sp, 8
    li a2, -1
    call wcsnrtombs
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

wcslen:
    mv a1, a0
    li a0, -1
.l338_0:
    lw a2, 0(a1)
    addi a0, a0, 1
    addi a1, a1, 4
    bnez a2, .l338_0
    ret

wcsnlen:
    beqz a1, .l339_0
    mv a2, a0
    li a0, 0
.l339_1:
    lw a3, 0(a2)
    beqz a3, .l339_2
    addi a0, a0, 1
    addi a2, a2, 4
    bne a1, a0, .l339_1
    mv a0, a1
    ret
.l339_0:
    li a0, 0
.l339_2:
    ret

wmemcpy:
    slli a2, a2, 2
    tail memcpy

wmemmove:
    slli a2, a2, 2
    tail memmove

wmemset:
    beqz a2, .l342_0
    mv a3, a0
.l342_1:
    sw a1, 0(a3)
    addi a2, a2, -1
    addi a3, a3, 4
    bnez a2, .l342_1
.l342_0:
    ret

wmemchr:
    beqz a2, .l343_0
.l343_1:
    lw a3, 0(a0)
    beq a3, a1, .l343_2
    addi a2, a2, -1
    addi a0, a0, 4
    bnez a2, .l343_1
.l343_0:
    li a0, 0
.l343_2:
    ret

wmemcmp:
    beqz a2, .l344_0
.l344_1:
    lw a3, 0(a0)
    lw a4, 0(a1)
    bne a3, a4, .l344_2
    addi a2, a2, -1
    addi a0, a0, 4
    addi a1, a1, 4
    bnez a2, .l344_1
.l344_0:
    li a0, 0
    ret
.l344_2:
    slt a0, a3, a4
    neg a0, a0
    ori a0, a0, 1
    ret

wcpcpy:
    lw a2, 0(a1)
    sw a2, 0(a0)
    beqz a2, .l345_0
    addi a2, a1, 4
.l345_1:
    lw a3, 0(a2)
    addi a1, a0, 4
    sw a3, 4(a0)
    addi a2, a2, 4
    mv a0, a1
    bnez a3, .l345_1
    j .l345_2
.l345_0:
    mv a1, a0
.l345_2:
    mv a0, a1
    ret

wcscpy:
    lw a2, 0(a1)
    sw a2, 0(a0)
    beqz a2, .l346_0
    addi a1, a1, 4
    addi a2, a0, 4
.l346_1:
    lw a3, 0(a1)
    sw a3, 0(a2)
    addi a1, a1, 4
    addi a2, a2, 4
    bnez a3, .l346_1
.l346_0:
    ret

wcsncpy:
    li a3, 0
    beqz a2, .l347_0
    mv a4, a0
.l347_1:
    lw a5, 0(a1)
    beqz a5, .l347_0
    sw a5, 0(a4)
    addi a3, a3, 1
    addi a4, a4, 4
    addi a1, a1, 4
    bne a2, a3, .l347_1
    j .l347_2
.l347_0:
    bgeu a3, a2, .l347_2
    sub a2, a2, a3
    slli a1, a3, 2
    add a1, a0, a1
.l347_3:
    sw zero, 0(a1)
    addi a2, a2, -1
    addi a1, a1, 4
    bnez a2, .l347_3
.l347_2:
    ret

wcscat:
    mv a2, a0
.l348_0:
    lw a3, 0(a2)
    addi a2, a2, 4
    bnez a3, .l348_0
    lw a3, 0(a1)
    sw a3, -4(a2)
    beqz a3, .l348_1
    addi a1, a1, 4
.l348_2:
    lw a3, 0(a1)
    sw a3, 0(a2)
    addi a1, a1, 4
    addi a2, a2, 4
    bnez a3, .l348_2
.l348_1:
    ret

wcsncat:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    sw s1, 4(sp)
    sw s2, 0(sp)
    mv s0, a0
    addi s1, a0, -4
.l349_0:
    lw a0, 4(s1)
    addi s1, s1, 4
    bnez a0, .l349_0
    li s2, 0
    beqz a2, .l349_1
    mv a0, a1
.l349_2:
    lw a3, 0(a0)
    beqz a3, .l349_1
    addi s2, s2, 1
    addi a0, a0, 4
    bne a2, s2, .l349_2
    mv s2, a2
.l349_1:
    slli s2, s2, 2
    mv a0, s1
    mv a2, s2
    call memcpy
    add s1, s1, s2
    sw zero, 0(s1)
    mv a0, s0
    lw ra, 12(sp)
    lw s0, 8(sp)
    lw s1, 4(sp)
    lw s2, 0(sp)
    addi sp, sp, 16
    ret

wcsncmp:
    beqz a2, .l350_0
    addi a3, a2, -1
.l350_1:
    lw a5, 0(a0)
    lw a2, 0(a1)
    bne a5, a2, .l350_2
    li a2, 0
    beqz a5, .l350_0
    mv a4, a3
    addi a0, a0, 4
    addi a1, a1, 4
    addi a3, a3, -1
    bnez a4, .l350_1
    j .l350_0
.l350_2:
    slt a0, a5, a2
    neg a0, a0
    ori a2, a0, 1
.l350_0:
    mv a0, a2
    ret

wcscmp:
    li a3, 2
.l351_0:
    lw a5, 0(a0)
    lw a2, 0(a1)
    bne a5, a2, .l351_1
    li a2, 0
    beqz a5, .l351_2
    mv a4, a3
    addi a0, a0, 4
    addi a1, a1, 4
    addi a3, a3, 1
    bnez a4, .l351_0
    j .l351_2
.l351_1:
    slt a0, a5, a2
    neg a0, a0
    ori a2, a0, 1
.l351_2:
    mv a0, a2
    ret

wcscoll:
    li a3, 2
.l352_0:
    lw a5, 0(a0)
    lw a2, 0(a1)
    bne a5, a2, .l352_1
    li a2, 0
    beqz a5, .l352_2
    mv a4, a3
    addi a0, a0, 4
    addi a1, a1, 4
    addi a3, a3, 1
    bnez a4, .l352_0
    j .l352_2
.l352_1:
    slt a0, a5, a2
    neg a0, a0
    ori a2, a0, 1
.l352_2:
    mv a0, a2
    ret

wcschr:
    lw a3, 0(a0)
    bne a3, a1, .l353_0
    mv a2, a0
    j .l353_1
.l353_0:
    beqz a3, .l353_2
    lw a3, 4(a0)
    addi a2, a0, 4
    mv a0, a2
    bne a3, a1, .l353_0
    j .l353_1
.l353_2:
    li a2, 0
.l353_1:
    mv a0, a2
    ret

wcsrchr:
    li a3, 0
.l354_0:
    lw a4, 0(a0)
    mv a2, a0
    beq a4, a1, .l354_1
    mv a2, a3
.l354_1:
    addi a0, a0, 4
    mv a3, a2
    bnez a4, .l354_0
    mv a0, a2
    ret

wcsspn:
    lw a4, 0(a0)
    beqz a4, .l355_0
    lw a3, 0(a1)
    li a2, 0
    addi a1, a1, 4
.l355_1:
    beq a3, a4, .l355_2
    mv a5, a1
    mv a6, a3
.l355_3:
    beqz a6, .l355_4
    lw a6, 0(a5)
    addi a5, a5, 4
    bne a6, a4, .l355_3
.l355_2:
    addi a2, a2, 1
    slli a4, a2, 2
    add a4, a0, a4
    lw a4, 0(a4)
    bnez a4, .l355_1
    j .l355_4
.l355_0:
    li a2, 0
.l355_4:
    mv a0, a2
    ret

wcscspn:
    lw a4, 0(a0)
    beqz a4, .l356_0
    lw a3, 0(a1)
    li a2, 0
    addi a1, a1, 4
.l356_1:
    beq a3, a4, .l356_2
    mv a5, a1
    mv a6, a3
.l356_3:
    beqz a6, .l356_4
    lw a6, 0(a5)
    addi a5, a5, 4
    bne a6, a4, .l356_3
    j .l356_2
.l356_4:
    addi a2, a2, 1
    slli a4, a2, 2
    add a4, a0, a4
    lw a4, 0(a4)
    bnez a4, .l356_1
    j .l356_2
.l356_0:
    li a2, 0
.l356_2:
    mv a0, a2
    ret

wcspbrk:
    lw a4, 0(a0)
    beqz a4, .l357_0
    lw a3, 0(a1)
    li a2, 0
    addi a1, a1, 4
.l357_1:
    beq a3, a4, .l357_2
    mv a5, a1
    mv a6, a3
.l357_3:
    beqz a6, .l357_4
    lw a6, 0(a5)
    addi a5, a5, 4
    bne a6, a4, .l357_3
    j .l357_2
.l357_4:
    addi a2, a2, 1
    slli a4, a2, 2
    add a4, a0, a4
    lw a4, 0(a4)
    bnez a4, .l357_1
    j .l357_2
.l357_0:
    li a2, 0
.l357_2:
    slli a2, a2, 2
    add a0, a0, a2
    lw a1, 0(a0)
    seqz a1, a1
    addi a1, a1, -1
    and a0, a1, a0
    ret

wcsstr:
    li a2, 2
    mv a3, a1
.l358_0:
    lw a4, 0(a3)
    addi a2, a2, -1
    addi a3, a3, 4
    bnez a4, .l358_0
    li a3, 1
    bne a2, a3, .l358_1
.l358_2:
    ret
.l358_1:
    mv a5, a2
    mv a3, a1
    mv a4, a0
.l358_3:
    lw a7, 0(a4)
    lw t0, 0(a3)
    bne a7, t0, .l358_4
    beqz a7, .l358_2
    mv a6, a5
    addi a4, a4, 4
    addi a3, a3, 4
    addi a5, a5, 1
    bnez a6, .l358_3
    j .l358_2
.l358_4:
    lw a3, 0(a0)
    beqz a3, .l358_5
    addi a0, a0, 4
    j .l358_1
.l358_5:
    li a0, 0
    ret

wcstok:
    bnez a0, .l359_0
    lw a0, 0(a2)
    beqz a0, .l359_1
.l359_0:
    lw a3, 0(a0)
    beqz a3, .l359_2
    lw a4, 0(a1)
    li a5, 0
    addi a6, a1, 4
.l359_3:
    beq a4, a3, .l359_4
    mv a7, a6
    mv t0, a4
.l359_5:
    beqz t0, .l359_6
    lw t0, 0(a7)
    addi a7, a7, 4
    bne t0, a3, .l359_5
.l359_4:
    addi a5, a5, 1
    slli a3, a5, 2
    add a3, a0, a3
    lw a3, 0(a3)
    bnez a3, .l359_3
.l359_2:
    li a0, 0
    sw zero, 0(a2)
    ret
.l359_6:
    li a4, 0
    lw a6, 0(a1)
    slli a5, a5, 2
    add a0, a0, a5
    addi a1, a1, 4
.l359_7:
    beq a6, a3, .l359_8
    mv a5, a1
    mv a7, a6
.l359_9:
    beqz a7, .l359_10
    lw a7, 0(a5)
    addi a5, a5, 4
    bne a7, a3, .l359_9
    j .l359_8
.l359_10:
    addi a4, a4, 1
    slli a3, a4, 2
    add a3, a0, a3
    lw a3, 0(a3)
    bnez a3, .l359_7
.l359_8:
    slli a4, a4, 2
    add a4, a0, a4
    lw a1, 0(a4)
    seqz a1, a1
    addi a3, a4, 4
    addi a1, a1, -1
    and a1, a1, a3
    sw a1, 0(a2)
    sw zero, 0(a4)
.l359_1:
    ret

wcsdup:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    sw s1, 4(sp)
    mv s0, a0
    li s1, 0
.l360_0:
    add a0, s0, s1
    lw a0, 0(a0)
    addi s1, s1, 4
    bnez a0, .l360_0
    mv a0, s1
    call malloc
    beqz a0, .l360_1
    mv a1, s0
    mv a2, s1
    lw ra, 12(sp)
    lw s0, 8(sp)
    lw s1, 4(sp)
    addi sp, sp, 16
    tail memcpy
.l360_1:
    lw ra, 12(sp)
    lw s0, 8(sp)
    lw s1, 4(sp)
    addi sp, sp, 16
    ret

__lasm_in_class:
    lui a3, %hi(__lasm_utf8)
    lw a4, %lo(__lasm_utf8)(a3)
    li a3, 0
    beqz a4, .l361_0
    blez a2, .l361_0
    li a3, 0
.l361_1:
    add a4, a3, a2
    srli a5, a4, 31
    add a4, a4, a5
    srai a4, a4, 1
    slli a5, a4, 2
    add a5, a1, a5
    lw a5, 0(a5)
    bltu a0, a5, .l361_2
    addi a3, a4, 1
    blt a3, a2, .l361_1
    j .l361_3
.l361_2:
    mv a2, a4
    blt a3, a4, .l361_1
.l361_3:
    andi a3, a3, 1
.l361_0:
    mv a0, a3
    ret

__lasm_other_case:
    lui a3, %hi(__lasm_utf8)
    lw a3, %lo(__lasm_utf8)(a3)
    beqz a3, .l362_0
    li a3, 0
    blez a2, .l362_1
    mv a4, a2
.l362_2:
    add a5, a4, a3
    srli a6, a5, 31
    add a5, a5, a6
    srai a5, a5, 1
    slli a6, a5, 4
    add a6, a1, a6
    lw a6, 4(a6)
    bltu a6, a0, .l362_3
    mv a4, a5
    blt a3, a5, .l362_2
    j .l362_1
.l362_3:
    addi a3, a5, 1
    blt a3, a4, .l362_2
.l362_1:
    bge a3, a2, .l362_0
    slli a3, a3, 4
    add a1, a1, a3
    lw a2, 0(a1)
    bltu a0, a2, .l362_0
    lw a3, 8(a1)
    sub a2, a0, a2
    remu a2, a2, a3
    beqz a2, .l362_4
.l362_0:
    ret
.l362_4:
    lw a1, 12(a1)
    add a0, a1, a0
    ret

towlower:
    li a1, 127
    bltu a1, a0, .l363_0
    addi a1, a0, -65
    sltiu a1, a1, 26
    slli a1, a1, 5
    add a0, a0, a1
    ret
.l363_0:
    lui a1, %hi(__lasm_to_lower)
    addi a1, a1, %lo(__lasm_to_lower)
    li a2, 182
    tail __lasm_other_case

towupper:
    li a1, 127
    bltu a1, a0, .l364_0
    addi a1, a0, -97
    sltiu a1, a1, 26
    neg a1, a1
    andi a1, a1, -32
    add a0, a0, a1
    ret
.l364_0:
    lui a1, %hi(__lasm_to_upper)
    addi a1, a1, %lo(__lasm_to_upper)
    li a2, 200
    tail __lasm_other_case

iswupper:
    li a1, 127
    bltu a1, a0, .l365_0
    addi a0, a0, -65
    sltiu a0, a0, 26
    ret
.l365_0:
    lui a1, %hi(__lasm_wide_upper)
    addi a1, a1, %lo(__lasm_wide_upper)
    li a2, 1308
    tail __lasm_in_class

iswlower:
    li a1, 127
    bltu a1, a0, .l366_0
    addi a0, a0, -97
    sltiu a0, a0, 26
    ret
.l366_0:
    lui a1, %hi(__lasm_wide_lower)
    addi a1, a1, %lo(__lasm_wide_lower)
    li a2, 1342
    tail __lasm_in_class

iswdigit:
    addi a0, a0, -48
    sltiu a0, a0, 10
    ret

iswalpha:
    li a1, 127
    bltu a1, a0, .l368_0
    ori a0, a0, 32
    addi a0, a0, -97
    sltiu a0, a0, 26
    ret
.l368_0:
    lui a1, %hi(__lasm_wide_alpha)
    addi a1, a1, %lo(__lasm_wide_alpha)
    li a2, 1544
    tail __lasm_in_class

iswalnum:
    addi a2, a0, -58
    li a3, -11
    li a1, 1
    bltu a3, a2, .l369_0
    li a1, 127
    bltu a1, a0, .l369_1
    ori a0, a0, 32
    addi a0, a0, -97
    sltiu a1, a0, 26
.l369_0:
    mv a0, a1
    ret
.l369_1:
    lui a1, %hi(__lasm_wide_alpha)
    addi a1, a1, %lo(__lasm_wide_alpha)
    li a2, 1544
    tail __lasm_in_class

iswxdigit:
    addi a1, a0, -48
    sltiu a1, a1, 10
    ori a0, a0, 32
    addi a0, a0, -97
    sltiu a0, a0, 6
    or a0, a1, a0
    ret

iswspace:
    li a2, 128
    mv a1, a0
    bltu a0, a2, .l371_0
    lui a0, %hi(__lasm_utf8)
    lw a0, %lo(__lasm_utf8)(a0)
    beqz a0, .l371_0
    lui a0, 1
    addi a2, a0, 1664
    li a0, 1
    beq a1, a2, .l371_1
    lui a2, 2
    addi a3, a2, 7
    lui a2, 1048574
    beq a1, a3, .l371_2
    add a3, a1, a2
    li a4, 11
    bgeu a3, a4, .l371_2
.l371_1:
    ret
.l371_0:
    addi a0, a1, -32
    seqz a0, a0
    addi a1, a1, -9
    sltiu a1, a1, 5
    or a0, a0, a1
    ret
.l371_2:
    addi a2, a2, -40
    add a2, a1, a2
    li a3, 2
    bltu a2, a3, .l371_1
    lui a2, 2
    addi a2, a2, 95
    beq a1, a2, .l371_1
    lui a2, 3
    beq a1, a2, .l371_1
    li a0, 0
    ret

iswblank:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    li a1, 127
    mv s0, a0
    bltu a1, a0, .l372_0
    addi a0, s0, -32
    seqz a0, a0
    addi s0, s0, -9
    seqz a1, s0
    or a0, a0, a1
    j .l372_1
.l372_0:
    mv a0, s0
    call iswspace
    snez a0, a0
    srli s0, s0, 1
    lui a1, 1
    addi a1, a1, 20
    xor a1, s0, a1
    snez a1, a1
    and a0, a1, a0
.l372_1:
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    ret

iswcntrl:
    li a2, 32
    li a1, 1
    bltu a0, a2, .l373_0
    li a2, 127
    beq a0, a2, .l373_0
    lui a1, %hi(__lasm_utf8)
    lw a1, %lo(__lasm_utf8)(a1)
    beqz a1, .l373_0
    andi a1, a0, -32
    addi a1, a1, -128
    seqz a1, a1
    srli a0, a0, 1
    lui a2, 1
    addi a2, a2, 20
    xor a0, a0, a2
    seqz a0, a0
    or a1, a1, a0
.l373_0:
    mv a0, a1
    ret

iswgraph:
    li a1, 127
    bltu a1, a0, .l374_0
    addi a0, a0, -33
    sltiu a0, a0, 94
    ret
.l374_0:
    lui a1, %hi(__lasm_wide_graph)
    addi a1, a1, %lo(__lasm_wide_graph)
    li a2, 1426
    tail __lasm_in_class

iswprint:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    li a1, 127
    mv s0, a0
    bltu a1, a0, .l375_0
    addi s0, s0, -32
    sltiu a0, s0, 95
    j .l375_1
.l375_0:
    lui a0, %hi(__lasm_wide_graph)
    addi a1, a0, %lo(__lasm_wide_graph)
    li a2, 1426
    mv a0, s0
    call __lasm_in_class
    mv a1, a0
    li a0, 1
    beqz a1, .l375_2
.l375_1:
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    ret
.l375_2:
    mv a0, s0
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    tail iswblank

iswpunct:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    li a1, 127
    mv s0, a0
    bltu a1, a0, .l376_0
    addi a0, s0, -33
    sltiu a0, a0, 94
    bnez a0, .l376_1
    j .l376_2
.l376_0:
    lui a0, %hi(__lasm_wide_graph)
    addi a1, a0, %lo(__lasm_wide_graph)
    li a2, 1426
    mv a0, s0
    call __lasm_in_class
    beqz a0, .l376_2
.l376_1:
    mv a0, s0
    call iswalnum
    xori a0, a0, 1
.l376_2:
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    ret

wcwidth:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    li a1, 127
    mv s0, a0
    bltu a1, a0, .l377_0
    addi a0, s0, -32
    li a1, 95
    bgeu a0, a1, .l377_1
    li a0, 1
    j .l377_2
.l377_0:
    lui a0, %hi(__lasm_wide_none)
    addi a1, a0, %lo(__lasm_wide_none)
    li a2, 712
    mv a0, s0
    call __lasm_in_class
    beqz a0, .l377_3
    li a0, 0
    j .l377_2
.l377_1:
    seqz a0, s0
    addi a0, a0, -1
    j .l377_2
.l377_3:
    lui a0, %hi(__lasm_wide_double)
    addi a1, a0, %lo(__lasm_wide_double)
    li a2, 254
    mv a0, s0
    call __lasm_in_class
    mv a1, a0
    li a0, 2
    bnez a1, .l377_2
    mv a0, s0
    call iswprint
    snez a0, a0
    addi a0, a0, -1
    ori a0, a0, 1
.l377_2:
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    ret

wcswidth:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    sw s1, 4(sp)
    sw s2, 0(sp)
    beqz a1, .l378_0
    mv s1, a1
    mv s2, a0
    li s0, 0
.l378_1:
    lw a0, 0(s2)
    beqz a0, .l378_2
    call wcwidth
    bltz a0, .l378_3
    addi s1, s1, -1
    add s0, a0, s0
    addi s2, s2, 4
    bnez s1, .l378_1
    j .l378_2
.l378_0:
    li s0, 0
    j .l378_2
.l378_3:
    li s0, -1
.l378_2:
    mv a0, s0
    lw ra, 12(sp)
    lw s0, 8(sp)
    lw s1, 4(sp)
    lw s2, 0(sp)
    addi sp, sp, 16
    ret

wctype:
    addi sp, sp, -32
    sw ra, 28(sp)
    sw s0, 24(sp)
    sw s1, 20(sp)
    sw s2, 16(sp)
    sw s3, 12(sp)
    mv s1, a0
    lui a0, %hi(__lasm_class_names)
    addi s2, a0, %lo(__lasm_class_names)
    li s0, 1
    li s3, 13
.l379_0:
    mv a0, s1
    mv a1, s2
    call strcmp
    beqz a0, .l379_1
    addi s0, s0, 1
    addi s2, s2, 8
    bne s0, s3, .l379_0
    li s0, 0
.l379_1:
    mv a0, s0
    lw ra, 28(sp)
    lw s0, 24(sp)
    lw s1, 20(sp)
    lw s2, 16(sp)
    lw s3, 12(sp)
    addi sp, sp, 32
    ret

iswctype:
    li a3, 6
    li a2, 0
    blt a3, a1, .l380_0
    li a3, 3
    blt a3, a1, .l380_1
    li a3, 1
    beq a1, a3, .l380_2
    li a3, 2
    beq a1, a3, .l380_3
    li a3, 3
    bne a1, a3, .l380_4
    tail iswblank
.l380_0:
    li a3, 9
    blt a3, a1, .l380_5
    li a3, 7
    beq a1, a3, .l380_6
    li a3, 8
    beq a1, a3, .l380_7
    li a3, 9
    bne a1, a3, .l380_4
    tail iswpunct
.l380_1:
    li a3, 4
    beq a1, a3, .l380_8
    li a3, 5
    beq a1, a3, .l380_9
    li a3, 6
    bne a1, a3, .l380_4
    li a1, 127
    bltu a1, a0, .l380_10
    addi a0, a0, -33
    sltiu a2, a0, 94
    j .l380_4
.l380_5:
    li a3, 10
    beq a1, a3, .l380_11
    li a3, 11
    beq a1, a3, .l380_12
    li a3, 12
    bne a1, a3, .l380_4
    addi a1, a0, -48
    sltiu a1, a1, 10
    ori a0, a0, 32
    addi a0, a0, -97
    sltiu a2, a0, 6
    j .l380_13
.l380_2:
    tail iswalnum
.l380_6:
    li a1, 127
    bgeu a1, a0, .l380_14
    lui a1, %hi(__lasm_wide_lower)
    addi a1, a1, %lo(__lasm_wide_lower)
    li a2, 1342
    tail __lasm_in_class
.l380_8:
    li a1, 32
    li a2, 1
    bltu a0, a1, .l380_4
    li a1, 127
    beq a0, a1, .l380_4
    lui a1, %hi(__lasm_utf8)
    lw a1, %lo(__lasm_utf8)(a1)
    beqz a1, .l380_15
    andi a1, a0, -32
    addi a1, a1, -128
    seqz a1, a1
    srli a0, a0, 1
    lui a2, 1
    addi a2, a2, 20
    xor a0, a0, a2
    seqz a2, a0
.l380_13:
    or a2, a1, a2
    j .l380_4
.l380_11:
    tail iswspace
.l380_3:
    li a1, 127
    bltu a1, a0, .l380_16
    ori a0, a0, 32
.l380_14:
    addi a0, a0, -97
    j .l380_17
.l380_7:
    tail iswprint
.l380_9:
    addi a0, a0, -48
    sltiu a2, a0, 10
    j .l380_4
.l380_12:
    li a1, 127
    bltu a1, a0, .l380_18
    addi a0, a0, -65
.l380_17:
    sltiu a2, a0, 26
.l380_4:
    mv a0, a2
    ret
.l380_10:
    lui a1, %hi(__lasm_wide_graph)
    addi a1, a1, %lo(__lasm_wide_graph)
    li a2, 1426
    tail __lasm_in_class
.l380_16:
    lui a1, %hi(__lasm_wide_alpha)
    addi a1, a1, %lo(__lasm_wide_alpha)
    li a2, 1544
    tail __lasm_in_class
.l380_18:
    lui a1, %hi(__lasm_wide_upper)
    addi a1, a1, %lo(__lasm_wide_upper)
    li a2, 1308
    tail __lasm_in_class
.l380_15:
    li a2, 0
    j .l380_4

wctrans:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    mv s0, a0
    lui a0, %hi(.l381_0)
    addi a1, a0, %lo(.l381_0)
    mv a0, s0
    call strcmp
    beqz a0, .l381_1
    lui a0, %hi(.l381_2)
    addi a1, a0, %lo(.l381_2)
    mv a0, s0
    call strcmp
    seqz a0, a0
    slli a0, a0, 1
    j .l381_3
.l381_1:
    li a0, 1
.l381_3:
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    ret
    .section .rodata
.l381_0:
    .asciz "tolower"
.l381_2:
    .asciz "toupper"
    .balign 4

towctrans:
    li a2, 2
    beq a1, a2, .l382_0
    li a2, 1
    bne a1, a2, .l382_1
    li a1, 127
    bltu a1, a0, .l382_2
    addi a1, a0, -65
    sltiu a1, a1, 26
    slli a1, a1, 5
    j .l382_3
.l382_0:
    li a1, 127
    bltu a1, a0, .l382_4
    addi a1, a0, -97
    sltiu a1, a1, 26
    neg a1, a1
    andi a1, a1, -32
.l382_3:
    add a0, a0, a1
.l382_1:
    ret
.l382_2:
    lui a1, %hi(__lasm_to_lower)
    addi a1, a1, %lo(__lasm_to_lower)
    li a2, 182
    tail __lasm_other_case
.l382_4:
    lui a1, %hi(__lasm_to_upper)
    addi a1, a1, %lo(__lasm_to_upper)
    li a2, 200
    tail __lasm_other_case

wcscasecmp:
    addi sp, sp, -32
    sw ra, 28(sp)
    sw s0, 24(sp)
    sw s1, 20(sp)
    sw s2, 16(sp)
    sw s3, 12(sp)
    sw s4, 8(sp)
    mv s0, a1
    mv s1, a0
    li s4, 127
    lui a0, %hi(__lasm_to_lower)
    addi s2, a0, %lo(__lasm_to_lower)
.l383_0:
    lw a0, 0(s1)
    bltu s4, a0, .l383_1
    addi a1, a0, -65
    sltiu a1, a1, 26
    slli a1, a1, 5
    add s3, a0, a1
    j .l383_2
.l383_1:
    li a2, 182
    mv a1, s2
    call __lasm_other_case
    mv s3, a0
.l383_2:
    lw a0, 0(s0)
    bltu s4, a0, .l383_3
    addi a1, a0, -65
    sltiu a1, a1, 26
    slli a1, a1, 5
    add a0, a0, a1
    beq s3, a0, .l383_4
    j .l383_5
.l383_3:
    li a2, 182
    mv a1, s2
    call __lasm_other_case
    bne s3, a0, .l383_5
.l383_4:
    beqz s3, .l383_6
    addi s1, s1, 4
    addi s0, s0, 4
    j .l383_0
.l383_5:
    sltu a0, s3, a0
    neg a0, a0
    ori a0, a0, 1
    j .l383_7
.l383_6:
    li a0, 0
.l383_7:
    lw ra, 28(sp)
    lw s0, 24(sp)
    lw s1, 20(sp)
    lw s2, 16(sp)
    lw s3, 12(sp)
    lw s4, 8(sp)
    addi sp, sp, 32
    ret

wcstol:
    addi sp, sp, -64
    sw ra, 60(sp)
    sw s0, 56(sp)
    sw s1, 52(sp)
    sw s2, 48(sp)
    sw s3, 44(sp)
    sw s4, 40(sp)
    sw s5, 36(sp)
    sw s6, 32(sp)
    sw s7, 28(sp)
    sw s8, 24(sp)
    sw s9, 20(sp)
    sw s10, 16(sp)
    sw s11, 12(sp)
    addi s0, sp, 64
    sw a2, -60(s0)
    mv s1, a1
    mv s3, a0
    li s5, 0
    li s6, 127
    li s7, -11
    li s8, -27
    li s9, 6
    li s10, 95
    li s11, 107
    mv s2, a0
.l384_0:
    lw s4, 0(s2)
    blt s6, s4, .l384_1
    addi a0, s4, -58
    bltu s7, a0, .l384_2
    ori a0, s4, 32
    addi a0, a0, -123
    bltu s8, a0, .l384_2
.l384_1:
    mv a0, s4
    call iswspace
    bnez a0, .l384_2
    addi a0, s4, -40
    bltu s9, a0, .l384_3
    srl a0, s11, a0
    andi a0, a0, 1
    beqz a0, .l384_3
.l384_2:
    addi s5, s5, 1
    addi s2, s2, 4
    j .l384_0
.l384_3:
    beq s4, s10, .l384_2
    addi a0, s5, 16
    andi a0, a0, -16
    sub s4, sp, a0
    mv sp, s4
    add a0, s4, s5
    beqz s5, .l384_4
    mv a1, s3
    mv a2, s4
.l384_5:
    lw a3, 0(a1)
    sb a3, 0(a2)
    addi a2, a2, 1
    addi a1, a1, 4
    bne a2, a0, .l384_5
.l384_4:
    sb zero, 0(a0)
    addi a1, s0, -56
    mv a0, s4
    lw a2, -60(s0)
    call strtol
    beqz s1, .l384_6
    lw a1, -56(s0)
    sub a1, a1, s4
    slli a1, a1, 2
    add a1, s3, a1
    sw a1, 0(s1)
.l384_6:
    addi sp, s0, -64
    lw ra, 60(sp)
    lw s0, 56(sp)
    lw s1, 52(sp)
    lw s2, 48(sp)
    lw s3, 44(sp)
    lw s4, 40(sp)
    lw s5, 36(sp)
    lw s6, 32(sp)
    lw s7, 28(sp)
    lw s8, 24(sp)
    lw s9, 20(sp)
    lw s10, 16(sp)
    lw s11, 12(sp)
    addi sp, sp, 64
    ret

__isoc23_wcstol:
    addi sp, sp, -64
    sw ra, 60(sp)
    sw s0, 56(sp)
    sw s1, 52(sp)
    sw s2, 48(sp)
    sw s3, 44(sp)
    sw s4, 40(sp)
    sw s5, 36(sp)
    sw s6, 32(sp)
    sw s7, 28(sp)
    sw s8, 24(sp)
    sw s9, 20(sp)
    sw s10, 16(sp)
    sw s11, 12(sp)
    addi s0, sp, 64
    sw a2, -60(s0)
    mv s1, a1
    mv s3, a0
    li s5, 0
    li s6, 127
    li s7, -11
    li s8, -27
    li s9, 6
    li s10, 95
    li s11, 107
    mv s2, a0
.l385_0:
    lw s4, 0(s2)
    blt s6, s4, .l385_1
    addi a0, s4, -58
    bltu s7, a0, .l385_2
    ori a0, s4, 32
    addi a0, a0, -123
    bltu s8, a0, .l385_2
.l385_1:
    mv a0, s4
    call iswspace
    bnez a0, .l385_2
    addi a0, s4, -40
    bltu s9, a0, .l385_3
    srl a0, s11, a0
    andi a0, a0, 1
    beqz a0, .l385_3
.l385_2:
    addi s5, s5, 1
    addi s2, s2, 4
    j .l385_0
.l385_3:
    beq s4, s10, .l385_2
    addi a0, s5, 16
    andi a0, a0, -16
    sub s4, sp, a0
    mv sp, s4
    add a0, s4, s5
    beqz s5, .l385_4
    mv a1, s3
    mv a2, s4
.l385_5:
    lw a3, 0(a1)
    sb a3, 0(a2)
    addi a2, a2, 1
    addi a1, a1, 4
    bne a2, a0, .l385_5
.l385_4:
    sb zero, 0(a0)
    addi a1, s0, -56
    mv a0, s4
    lw a2, -60(s0)
    call __isoc23_strtol
    beqz s1, .l385_6
    lw a1, -56(s0)
    sub a1, a1, s4
    slli a1, a1, 2
    add a1, s3, a1
    sw a1, 0(s1)
.l385_6:
    addi sp, s0, -64
    lw ra, 60(sp)
    lw s0, 56(sp)
    lw s1, 52(sp)
    lw s2, 48(sp)
    lw s3, 44(sp)
    lw s4, 40(sp)
    lw s5, 36(sp)
    lw s6, 32(sp)
    lw s7, 28(sp)
    lw s8, 24(sp)
    lw s9, 20(sp)
    lw s10, 16(sp)
    lw s11, 12(sp)
    addi sp, sp, 64
    ret

wcstoul:
    addi sp, sp, -64
    sw ra, 60(sp)
    sw s0, 56(sp)
    sw s1, 52(sp)
    sw s2, 48(sp)
    sw s3, 44(sp)
    sw s4, 40(sp)
    sw s5, 36(sp)
    sw s6, 32(sp)
    sw s7, 28(sp)
    sw s8, 24(sp)
    sw s9, 20(sp)
    sw s10, 16(sp)
    sw s11, 12(sp)
    addi s0, sp, 64
    sw a2, -60(s0)
    mv s1, a1
    mv s3, a0
    li s5, 0
    li s6, 127
    li s7, -11
    li s8, -27
    li s9, 6
    li s10, 95
    li s11, 107
    mv s2, a0
.l386_0:
    lw s4, 0(s2)
    blt s6, s4, .l386_1
    addi a0, s4, -58
    bltu s7, a0, .l386_2
    ori a0, s4, 32
    addi a0, a0, -123
    bltu s8, a0, .l386_2
.l386_1:
    mv a0, s4
    call iswspace
    bnez a0, .l386_2
    addi a0, s4, -40
    bltu s9, a0, .l386_3
    srl a0, s11, a0
    andi a0, a0, 1
    beqz a0, .l386_3
.l386_2:
    addi s5, s5, 1
    addi s2, s2, 4
    j .l386_0
.l386_3:
    beq s4, s10, .l386_2
    addi a0, s5, 16
    andi a0, a0, -16
    sub s4, sp, a0
    mv sp, s4
    add a0, s4, s5
    beqz s5, .l386_4
    mv a1, s3
    mv a2, s4
.l386_5:
    lw a3, 0(a1)
    sb a3, 0(a2)
    addi a2, a2, 1
    addi a1, a1, 4
    bne a2, a0, .l386_5
.l386_4:
    sb zero, 0(a0)
    addi a1, s0, -56
    mv a0, s4
    lw a2, -60(s0)
    call strtoul
    beqz s1, .l386_6
    lw a1, -56(s0)
    sub a1, a1, s4
    slli a1, a1, 2
    add a1, s3, a1
    sw a1, 0(s1)
.l386_6:
    addi sp, s0, -64
    lw ra, 60(sp)
    lw s0, 56(sp)
    lw s1, 52(sp)
    lw s2, 48(sp)
    lw s3, 44(sp)
    lw s4, 40(sp)
    lw s5, 36(sp)
    lw s6, 32(sp)
    lw s7, 28(sp)
    lw s8, 24(sp)
    lw s9, 20(sp)
    lw s10, 16(sp)
    lw s11, 12(sp)
    addi sp, sp, 64
    ret

__isoc23_wcstoul:
    addi sp, sp, -64
    sw ra, 60(sp)
    sw s0, 56(sp)
    sw s1, 52(sp)
    sw s2, 48(sp)
    sw s3, 44(sp)
    sw s4, 40(sp)
    sw s5, 36(sp)
    sw s6, 32(sp)
    sw s7, 28(sp)
    sw s8, 24(sp)
    sw s9, 20(sp)
    sw s10, 16(sp)
    sw s11, 12(sp)
    addi s0, sp, 64
    sw a2, -60(s0)
    mv s1, a1
    mv s3, a0
    li s5, 0
    li s6, 127
    li s7, -11
    li s8, -27
    li s9, 6
    li s10, 95
    li s11, 107
    mv s2, a0
.l387_0:
    lw s4, 0(s2)
    blt s6, s4, .l387_1
    addi a0, s4, -58
    bltu s7, a0, .l387_2
    ori a0, s4, 32
    addi a0, a0, -123
    bltu s8, a0, .l387_2
.l387_1:
    mv a0, s4
    call iswspace
    bnez a0, .l387_2
    addi a0, s4, -40
    bltu s9, a0, .l387_3
    srl a0, s11, a0
    andi a0, a0, 1
    beqz a0, .l387_3
.l387_2:
    addi s5, s5, 1
    addi s2, s2, 4
    j .l387_0
.l387_3:
    beq s4, s10, .l387_2
    addi a0, s5, 16
    andi a0, a0, -16
    sub s4, sp, a0
    mv sp, s4
    add a0, s4, s5
    beqz s5, .l387_4
    mv a1, s3
    mv a2, s4
.l387_5:
    lw a3, 0(a1)
    sb a3, 0(a2)
    addi a2, a2, 1
    addi a1, a1, 4
    bne a2, a0, .l387_5
.l387_4:
    sb zero, 0(a0)
    addi a1, s0, -56
    mv a0, s4
    lw a2, -60(s0)
    call __isoc23_strtoul
    beqz s1, .l387_6
    lw a1, -56(s0)
    sub a1, a1, s4
    slli a1, a1, 2
    add a1, s3, a1
    sw a1, 0(s1)
.l387_6:
    addi sp, s0, -64
    lw ra, 60(sp)
    lw s0, 56(sp)
    lw s1, 52(sp)
    lw s2, 48(sp)
    lw s3, 44(sp)
    lw s4, 40(sp)
    lw s5, 36(sp)
    lw s6, 32(sp)
    lw s7, 28(sp)
    lw s8, 24(sp)
    lw s9, 20(sp)
    lw s10, 16(sp)
    lw s11, 12(sp)
    addi sp, sp, 64
    ret

wcstoll:
    addi sp, sp, -64
    sw ra, 60(sp)
    sw s0, 56(sp)
    sw s1, 52(sp)
    sw s2, 48(sp)
    sw s3, 44(sp)
    sw s4, 40(sp)
    sw s5, 36(sp)
    sw s6, 32(sp)
    sw s7, 28(sp)
    sw s8, 24(sp)
    sw s9, 20(sp)
    sw s10, 16(sp)
    sw s11, 12(sp)
    addi s0, sp, 64
    sw a2, -60(s0)
    mv s1, a1
    mv s3, a0
    li s5, 0
    li s6, 127
    li s7, -11
    li s8, -27
    li s9, 6
    li s10, 95
    li s11, 107
    mv s2, a0
.l388_0:
    lw s4, 0(s2)
    blt s6, s4, .l388_1
    addi a0, s4, -58
    bltu s7, a0, .l388_2
    ori a0, s4, 32
    addi a0, a0, -123
    bltu s8, a0, .l388_2
.l388_1:
    mv a0, s4
    call iswspace
    bnez a0, .l388_2
    addi a0, s4, -40
    bltu s9, a0, .l388_3
    srl a0, s11, a0
    andi a0, a0, 1
    beqz a0, .l388_3
.l388_2:
    addi s5, s5, 1
    addi s2, s2, 4
    j .l388_0
.l388_3:
    beq s4, s10, .l388_2
    addi a0, s5, 16
    andi a0, a0, -16
    sub s4, sp, a0
    mv sp, s4
    add a0, s4, s5
    beqz s5, .l388_4
    mv a1, s3
    mv a2, s4
.l388_5:
    lw a3, 0(a1)
    sb a3, 0(a2)
    addi a2, a2, 1
    addi a1, a1, 4
    bne a2, a0, .l388_5
.l388_4:
    sb zero, 0(a0)
    addi a1, s0, -56
    mv a0, s4
    lw a2, -60(s0)
    call strtoll
    beqz s1, .l388_6
    lw a2, -56(s0)
    sub a2, a2, s4
    slli a2, a2, 2
    add a2, s3, a2
    sw a2, 0(s1)
.l388_6:
    addi sp, s0, -64
    lw ra, 60(sp)
    lw s0, 56(sp)
    lw s1, 52(sp)
    lw s2, 48(sp)
    lw s3, 44(sp)
    lw s4, 40(sp)
    lw s5, 36(sp)
    lw s6, 32(sp)
    lw s7, 28(sp)
    lw s8, 24(sp)
    lw s9, 20(sp)
    lw s10, 16(sp)
    lw s11, 12(sp)
    addi sp, sp, 64
    ret

__isoc23_wcstoll:
    addi sp, sp, -64
    sw ra, 60(sp)
    sw s0, 56(sp)
    sw s1, 52(sp)
    sw s2, 48(sp)
    sw s3, 44(sp)
    sw s4, 40(sp)
    sw s5, 36(sp)
    sw s6, 32(sp)
    sw s7, 28(sp)
    sw s8, 24(sp)
    sw s9, 20(sp)
    sw s10, 16(sp)
    sw s11, 12(sp)
    addi s0, sp, 64
    sw a2, -60(s0)
    mv s1, a1
    mv s3, a0
    li s5, 0
    li s6, 127
    li s7, -11
    li s8, -27
    li s9, 6
    li s10, 95
    li s11, 107
    mv s2, a0
.l389_0:
    lw s4, 0(s2)
    blt s6, s4, .l389_1
    addi a0, s4, -58
    bltu s7, a0, .l389_2
    ori a0, s4, 32
    addi a0, a0, -123
    bltu s8, a0, .l389_2
.l389_1:
    mv a0, s4
    call iswspace
    bnez a0, .l389_2
    addi a0, s4, -40
    bltu s9, a0, .l389_3
    srl a0, s11, a0
    andi a0, a0, 1
    beqz a0, .l389_3
.l389_2:
    addi s5, s5, 1
    addi s2, s2, 4
    j .l389_0
.l389_3:
    beq s4, s10, .l389_2
    addi a0, s5, 16
    andi a0, a0, -16
    sub s4, sp, a0
    mv sp, s4
    add a0, s4, s5
    beqz s5, .l389_4
    mv a1, s3
    mv a2, s4
.l389_5:
    lw a3, 0(a1)
    sb a3, 0(a2)
    addi a2, a2, 1
    addi a1, a1, 4
    bne a2, a0, .l389_5
.l389_4:
    sb zero, 0(a0)
    addi a1, s0, -56
    mv a0, s4
    lw a2, -60(s0)
    call __isoc23_strtoll
    beqz s1, .l389_6
    lw a2, -56(s0)
    sub a2, a2, s4
    slli a2, a2, 2
    add a2, s3, a2
    sw a2, 0(s1)
.l389_6:
    addi sp, s0, -64
    lw ra, 60(sp)
    lw s0, 56(sp)
    lw s1, 52(sp)
    lw s2, 48(sp)
    lw s3, 44(sp)
    lw s4, 40(sp)
    lw s5, 36(sp)
    lw s6, 32(sp)
    lw s7, 28(sp)
    lw s8, 24(sp)
    lw s9, 20(sp)
    lw s10, 16(sp)
    lw s11, 12(sp)
    addi sp, sp, 64
    ret

wcstoull:
    addi sp, sp, -64
    sw ra, 60(sp)
    sw s0, 56(sp)
    sw s1, 52(sp)
    sw s2, 48(sp)
    sw s3, 44(sp)
    sw s4, 40(sp)
    sw s5, 36(sp)
    sw s6, 32(sp)
    sw s7, 28(sp)
    sw s8, 24(sp)
    sw s9, 20(sp)
    sw s10, 16(sp)
    sw s11, 12(sp)
    addi s0, sp, 64
    sw a2, -60(s0)
    mv s1, a1
    mv s3, a0
    li s5, 0
    li s6, 127
    li s7, -11
    li s8, -27
    li s9, 6
    li s10, 95
    li s11, 107
    mv s2, a0
.l390_0:
    lw s4, 0(s2)
    blt s6, s4, .l390_1
    addi a0, s4, -58
    bltu s7, a0, .l390_2
    ori a0, s4, 32
    addi a0, a0, -123
    bltu s8, a0, .l390_2
.l390_1:
    mv a0, s4
    call iswspace
    bnez a0, .l390_2
    addi a0, s4, -40
    bltu s9, a0, .l390_3
    srl a0, s11, a0
    andi a0, a0, 1
    beqz a0, .l390_3
.l390_2:
    addi s5, s5, 1
    addi s2, s2, 4
    j .l390_0
.l390_3:
    beq s4, s10, .l390_2
    addi a0, s5, 16
    andi a0, a0, -16
    sub s4, sp, a0
    mv sp, s4
    add a0, s4, s5
    beqz s5, .l390_4
    mv a1, s3
    mv a2, s4
.l390_5:
    lw a3, 0(a1)
    sb a3, 0(a2)
    addi a2, a2, 1
    addi a1, a1, 4
    bne a2, a0, .l390_5
.l390_4:
    sb zero, 0(a0)
    addi a1, s0, -56
    mv a0, s4
    lw a2, -60(s0)
    call strtoull
    beqz s1, .l390_6
    lw a2, -56(s0)
    sub a2, a2, s4
    slli a2, a2, 2
    add a2, s3, a2
    sw a2, 0(s1)
.l390_6:
    addi sp, s0, -64
    lw ra, 60(sp)
    lw s0, 56(sp)
    lw s1, 52(sp)
    lw s2, 48(sp)
    lw s3, 44(sp)
    lw s4, 40(sp)
    lw s5, 36(sp)
    lw s6, 32(sp)
    lw s7, 28(sp)
    lw s8, 24(sp)
    lw s9, 20(sp)
    lw s10, 16(sp)
    lw s11, 12(sp)
    addi sp, sp, 64
    ret

__isoc23_wcstoull:
    addi sp, sp, -64
    sw ra, 60(sp)
    sw s0, 56(sp)
    sw s1, 52(sp)
    sw s2, 48(sp)
    sw s3, 44(sp)
    sw s4, 40(sp)
    sw s5, 36(sp)
    sw s6, 32(sp)
    sw s7, 28(sp)
    sw s8, 24(sp)
    sw s9, 20(sp)
    sw s10, 16(sp)
    sw s11, 12(sp)
    addi s0, sp, 64
    sw a2, -60(s0)
    mv s1, a1
    mv s3, a0
    li s5, 0
    li s6, 127
    li s7, -11
    li s8, -27
    li s9, 6
    li s10, 95
    li s11, 107
    mv s2, a0
.l391_0:
    lw s4, 0(s2)
    blt s6, s4, .l391_1
    addi a0, s4, -58
    bltu s7, a0, .l391_2
    ori a0, s4, 32
    addi a0, a0, -123
    bltu s8, a0, .l391_2
.l391_1:
    mv a0, s4
    call iswspace
    bnez a0, .l391_2
    addi a0, s4, -40
    bltu s9, a0, .l391_3
    srl a0, s11, a0
    andi a0, a0, 1
    beqz a0, .l391_3
.l391_2:
    addi s5, s5, 1
    addi s2, s2, 4
    j .l391_0
.l391_3:
    beq s4, s10, .l391_2
    addi a0, s5, 16
    andi a0, a0, -16
    sub s4, sp, a0
    mv sp, s4
    add a0, s4, s5
    beqz s5, .l391_4
    mv a1, s3
    mv a2, s4
.l391_5:
    lw a3, 0(a1)
    sb a3, 0(a2)
    addi a2, a2, 1
    addi a1, a1, 4
    bne a2, a0, .l391_5
.l391_4:
    sb zero, 0(a0)
    addi a1, s0, -56
    mv a0, s4
    lw a2, -60(s0)
    call __isoc23_strtoull
    beqz s1, .l391_6
    lw a2, -56(s0)
    sub a2, a2, s4
    slli a2, a2, 2
    add a2, s3, a2
    sw a2, 0(s1)
.l391_6:
    addi sp, s0, -64
    lw ra, 60(sp)
    lw s0, 56(sp)
    lw s1, 52(sp)
    lw s2, 48(sp)
    lw s3, 44(sp)
    lw s4, 40(sp)
    lw s5, 36(sp)
    lw s6, 32(sp)
    lw s7, 28(sp)
    lw s8, 24(sp)
    lw s9, 20(sp)
    lw s10, 16(sp)
    lw s11, 12(sp)
    addi sp, sp, 64
    ret

wcstof:
    addi sp, sp, -64
    sw ra, 60(sp)
    sw s0, 56(sp)
    sw s1, 52(sp)
    sw s2, 48(sp)
    sw s3, 44(sp)
    sw s4, 40(sp)
    sw s5, 36(sp)
    sw s6, 32(sp)
    sw s7, 28(sp)
    sw s8, 24(sp)
    sw s9, 20(sp)
    sw s10, 16(sp)
    sw s11, 12(sp)
    addi s0, sp, 64
    mv s1, a1
    mv s2, a0
    li s4, 0
    li s5, 127
    li s6, -11
    li s7, -27
    li s8, 6
    li s9, 95
    li s10, 107
    mv s11, a0
.l392_0:
    lw s3, 0(s11)
    blt s5, s3, .l392_1
    addi a0, s3, -58
    bltu s6, a0, .l392_2
    ori a0, s3, 32
    addi a0, a0, -123
    bltu s7, a0, .l392_2
.l392_1:
    mv a0, s3
    call iswspace
    bnez a0, .l392_2
    addi a0, s3, -40
    bltu s8, a0, .l392_3
    srl a0, s10, a0
    andi a0, a0, 1
    beqz a0, .l392_3
.l392_2:
    addi s4, s4, 1
    addi s11, s11, 4
    j .l392_0
.l392_3:
    beq s3, s9, .l392_2
    addi a0, s4, 16
    andi a0, a0, -16
    sub s3, sp, a0
    mv sp, s3
    add a0, s3, s4
    beqz s4, .l392_4
    mv a1, s2
    mv a2, s3
.l392_5:
    lw a3, 0(a1)
    sb a3, 0(a2)
    addi a2, a2, 1
    addi a1, a1, 4
    bne a2, a0, .l392_5
.l392_4:
    sb zero, 0(a0)
    addi a1, s0, -56
    mv a0, s3
    call strtof
    beqz s1, .l392_6
    lw a0, -56(s0)
    sub a0, a0, s3
    slli a0, a0, 2
    add a0, s2, a0
    sw a0, 0(s1)
.l392_6:
    addi sp, s0, -64
    lw ra, 60(sp)
    lw s0, 56(sp)
    lw s1, 52(sp)
    lw s2, 48(sp)
    lw s3, 44(sp)
    lw s4, 40(sp)
    lw s5, 36(sp)
    lw s6, 32(sp)
    lw s7, 28(sp)
    lw s8, 24(sp)
    lw s9, 20(sp)
    lw s10, 16(sp)
    lw s11, 12(sp)
    addi sp, sp, 64
    ret

wcstof.ilp32:
    addi sp, sp, -64
    sw ra, 60(sp)
    sw s0, 56(sp)
    sw s1, 52(sp)
    sw s2, 48(sp)
    sw s3, 44(sp)
    sw s4, 40(sp)
    sw s5, 36(sp)
    sw s6, 32(sp)
    sw s7, 28(sp)
    sw s8, 24(sp)
    sw s9, 20(sp)
    sw s10, 16(sp)
    sw s11, 12(sp)
    addi s0, sp, 64
    mv s1, a1
    mv s2, a0
    li s4, 0
    li s5, 127
    li s6, -11
    li s7, -27
    li s8, 6
    li s9, 95
    li s10, 107
    mv s11, a0
.l393_0:
    lw s3, 0(s11)
    blt s5, s3, .l393_1
    addi a0, s3, -58
    bltu s6, a0, .l393_2
    ori a0, s3, 32
    addi a0, a0, -123
    bltu s7, a0, .l393_2
.l393_1:
    mv a0, s3
    call iswspace
    bnez a0, .l393_2
    addi a0, s3, -40
    bltu s8, a0, .l393_3
    srl a0, s10, a0
    andi a0, a0, 1
    beqz a0, .l393_3
.l393_2:
    addi s4, s4, 1
    addi s11, s11, 4
    j .l393_0
.l393_3:
    beq s3, s9, .l393_2
    addi a0, s4, 16
    andi a0, a0, -16
    sub s3, sp, a0
    mv sp, s3
    add a0, s3, s4
    beqz s4, .l393_4
    mv a1, s2
    mv a2, s3
.l393_5:
    lw a3, 0(a1)
    sb a3, 0(a2)
    addi a2, a2, 1
    addi a1, a1, 4
    bne a2, a0, .l393_5
.l393_4:
    sb zero, 0(a0)
    addi a1, s0, -56
    mv a0, s3
    call strtof
    fmv.w.x fa5, a0
    beqz s1, .l393_6
    lw a0, -56(s0)
    sub a0, a0, s3
    slli a0, a0, 2
    add a0, s2, a0
    sw a0, 0(s1)
.l393_6:
    fmv.x.w a0, fa5
    addi sp, s0, -64
    lw ra, 60(sp)
    lw s0, 56(sp)
    lw s1, 52(sp)
    lw s2, 48(sp)
    lw s3, 44(sp)
    lw s4, 40(sp)
    lw s5, 36(sp)
    lw s6, 32(sp)
    lw s7, 28(sp)
    lw s8, 24(sp)
    lw s9, 20(sp)
    lw s10, 16(sp)
    lw s11, 12(sp)
    addi sp, sp, 64
    ret

wcstod:
    addi sp, sp, -64
    sw ra, 60(sp)
    sw s0, 56(sp)
    sw s1, 52(sp)
    sw s2, 48(sp)
    sw s3, 44(sp)
    sw s4, 40(sp)
    sw s5, 36(sp)
    sw s6, 32(sp)
    sw s7, 28(sp)
    sw s8, 24(sp)
    sw s9, 20(sp)
    sw s10, 16(sp)
    sw s11, 12(sp)
    addi s0, sp, 64
    mv s1, a1
    mv s2, a0
    li s4, 0
    li s5, 127
    li s6, -11
    li s7, -27
    li s8, 6
    li s9, 95
    li s10, 107
    mv s11, a0
.l394_0:
    lw s3, 0(s11)
    blt s5, s3, .l394_1
    addi a0, s3, -58
    bltu s6, a0, .l394_2
    ori a0, s3, 32
    addi a0, a0, -123
    bltu s7, a0, .l394_2
.l394_1:
    mv a0, s3
    call iswspace
    bnez a0, .l394_2
    addi a0, s3, -40
    bltu s8, a0, .l394_3
    srl a0, s10, a0
    andi a0, a0, 1
    beqz a0, .l394_3
.l394_2:
    addi s4, s4, 1
    addi s11, s11, 4
    j .l394_0
.l394_3:
    beq s3, s9, .l394_2
    addi a0, s4, 16
    andi a0, a0, -16
    sub s3, sp, a0
    mv sp, s3
    add a0, s3, s4
    beqz s4, .l394_4
    mv a1, s2
    mv a2, s3
.l394_5:
    lw a3, 0(a1)
    sb a3, 0(a2)
    addi a2, a2, 1
    addi a1, a1, 4
    bne a2, a0, .l394_5
.l394_4:
    sb zero, 0(a0)
    addi a1, s0, -56
    mv a0, s3
    call strtod
    beqz s1, .l394_6
    lw a0, -56(s0)
    sub a0, a0, s3
    slli a0, a0, 2
    add a0, s2, a0
    sw a0, 0(s1)
.l394_6:
    addi sp, s0, -64
    lw ra, 60(sp)
    lw s0, 56(sp)
    lw s1, 52(sp)
    lw s2, 48(sp)
    lw s3, 44(sp)
    lw s4, 40(sp)
    lw s5, 36(sp)
    lw s6, 32(sp)
    lw s7, 28(sp)
    lw s8, 24(sp)
    lw s9, 20(sp)
    lw s10, 16(sp)
    lw s11, 12(sp)
    addi sp, sp, 64
    ret

wcstod.ilp32:
    addi sp, sp, -64
    sw ra, 60(sp)
    sw s0, 56(sp)
    sw s1, 52(sp)
    sw s2, 48(sp)
    sw s3, 44(sp)
    sw s4, 40(sp)
    sw s5, 36(sp)
    sw s6, 32(sp)
    sw s7, 28(sp)
    sw s8, 24(sp)
    sw s9, 20(sp)
    sw s10, 16(sp)
    sw s11, 12(sp)
    addi s0, sp, 64
    mv s1, a1
    mv s2, a0
    li s4, 0
    li s5, 127
    li s6, -11
    li s7, -27
    li s8, 6
    li s9, 95
    li s10, 107
    mv s11, a0
.l395_0:
    lw s3, 0(s11)
    blt s5, s3, .l395_1
    addi a0, s3, -58
    bltu s6, a0, .l395_2
    ori a0, s3, 32
    addi a0, a0, -123
    bltu s7, a0, .l395_2
.l395_1:
    mv a0, s3
    call iswspace
    bnez a0, .l395_2
    addi a0, s3, -40
    bltu s8, a0, .l395_3
    srl a0, s10, a0
    andi a0, a0, 1
    beqz a0, .l395_3
.l395_2:
    addi s4, s4, 1
    addi s11, s11, 4
    j .l395_0
.l395_3:
    beq s3, s9, .l395_2
    addi a0, s4, 16
    andi a0, a0, -16
    sub s3, sp, a0
    mv sp, s3
    add a0, s3, s4
    beqz s4, .l395_4
    mv a1, s2
    mv a2, s3
.l395_5:
    lw a3, 0(a1)
    sb a3, 0(a2)
    addi a2, a2, 1
    addi a1, a1, 4
    bne a2, a0, .l395_5
.l395_4:
    sb zero, 0(a0)
    addi a1, s0, -56
    mv a0, s3
    call strtod
    fmvp.d.x fa5, a0, a1
    beqz s1, .l395_6
    lw a0, -56(s0)
    sub a0, a0, s3
    slli a0, a0, 2
    add a0, s2, a0
    sw a0, 0(s1)
.l395_6:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    addi sp, s0, -64
    lw ra, 60(sp)
    lw s0, 56(sp)
    lw s1, 52(sp)
    lw s2, 48(sp)
    lw s3, 44(sp)
    lw s4, 40(sp)
    lw s5, 36(sp)
    lw s6, 32(sp)
    lw s7, 28(sp)
    lw s8, 24(sp)
    lw s9, 20(sp)
    lw s10, 16(sp)
    lw s11, 12(sp)
    addi sp, sp, 64
    ret

wcstold:
    addi sp, sp, -96
    sw ra, 92(sp)
    sw s0, 88(sp)
    sw s1, 84(sp)
    sw s2, 80(sp)
    sw s3, 76(sp)
    sw s4, 72(sp)
    sw s5, 68(sp)
    sw s6, 64(sp)
    sw s7, 60(sp)
    sw s8, 56(sp)
    sw s9, 52(sp)
    sw s10, 48(sp)
    sw s11, 44(sp)
    addi s0, sp, 96
    sw a2, -84(s0)
    mv s2, a1
    mv s1, a0
    li s5, 0
    li s6, 127
    li s7, -11
    li s8, -27
    li s9, 6
    li s10, 95
    li s11, 107
    mv s3, a1
.l396_0:
    lw s4, 0(s3)
    blt s6, s4, .l396_1
    addi a0, s4, -58
    bltu s7, a0, .l396_2
    ori a0, s4, 32
    addi a0, a0, -123
    bltu s8, a0, .l396_2
.l396_1:
    mv a0, s4
    call iswspace
    bnez a0, .l396_2
    addi a0, s4, -40
    bltu s9, a0, .l396_3
    srl a0, s11, a0
    andi a0, a0, 1
    beqz a0, .l396_3
.l396_2:
    addi s5, s5, 1
    addi s3, s3, 4
    j .l396_0
.l396_3:
    beq s4, s10, .l396_2
    addi a0, s5, 16
    andi a0, a0, -16
    sub s4, sp, a0
    mv sp, s4
    add a0, s4, s5
    beqz s5, .l396_4
    mv a1, s2
    mv a2, s4
.l396_5:
    lw a3, 0(a1)
    sb a3, 0(a2)
    addi a2, a2, 1
    addi a1, a1, 4
    bne a2, a0, .l396_5
.l396_4:
    sb zero, 0(a0)
    addi a0, s0, -80
    addi a2, s0, -56
    mv a1, s4
    call strtold
    lw a0, -68(s0)
    lw a1, -72(s0)
    lw a3, -76(s0)
    lw a2, -80(s0)
    lw a5, -84(s0)
    beqz a5, .l396_6
    lw a4, -56(s0)
    sub a4, a4, s4
    slli a4, a4, 2
    add a4, s2, a4
    sw a4, 0(a5)
.l396_6:
    sw a3, 4(s1)
    sw a2, 0(s1)
    sw a1, 8(s1)
    sw a0, 12(s1)
    addi sp, s0, -96
    lw ra, 92(sp)
    lw s0, 88(sp)
    lw s1, 84(sp)
    lw s2, 80(sp)
    lw s3, 76(sp)
    lw s4, 72(sp)
    lw s5, 68(sp)
    lw s6, 64(sp)
    lw s7, 60(sp)
    lw s8, 56(sp)
    lw s9, 52(sp)
    lw s10, 48(sp)
    lw s11, 44(sp)
    addi sp, sp, 96
    ret

fgetwc:
    addi sp, sp, -32
    sw ra, 28(sp)
    sw s0, 24(sp)
    mv s0, a0
    sw zero, 20(sp)
    sw zero, 16(sp)
.l397_0:
    mv a0, s0
    call fgetc
    bltz a0, .l397_1
    sb a0, 11(sp)
    addi a0, sp, 12
    addi a1, sp, 11
    li a2, 1
    addi a3, sp, 16
    call mbrtowc
    bgez a0, .l397_2
    mv a1, a0
    li a0, -1
    bne a1, a0, .l397_0
    j .l397_3
.l397_1:
    lw a1, 20(sp)
    li a0, -1
    beqz a1, .l397_3
    lui a1, %hi(__lasm_errno)
    li a2, 84
    sw a2, %lo(__lasm_errno)(a1)
    j .l397_3
.l397_2:
    lw a0, 12(sp)
.l397_3:
    lw ra, 28(sp)
    lw s0, 24(sp)
    addi sp, sp, 32
    ret

getwc:
    tail fgetwc

getwchar:
    li a0, 0
    tail fgetwc

fgetws:
    addi sp, sp, -32
    sw ra, 28(sp)
    sw s0, 24(sp)
    sw s1, 20(sp)
    sw s2, 16(sp)
    sw s3, 12(sp)
    sw s4, 8(sp)
    sw s5, 4(sp)
    sw s6, 0(sp)
    mv s1, a2
    mv s0, a0
    li s2, 0
    addi a0, a1, -1
    slti a1, a1, 2
    addi a1, a1, -1
    and s3, a1, a0
    li s4, -1
    li s5, 10
    mv s6, s0
.l400_0:
    beq s3, s2, .l400_1
    mv a0, s1
    call fgetwc
    beq a0, s4, .l400_2
    addi s2, s2, 1
    sw a0, 0(s6)
    addi s6, s6, 4
    bne a0, s5, .l400_0
    j .l400_3
.l400_1:
    mv s2, s3
    beqz s3, .l400_4
.l400_3:
    slli s2, s2, 2
    add s2, s0, s2
    sw zero, 0(s2)
    j .l400_5
.l400_2:
    mv s3, s2
    bnez s2, .l400_3
.l400_4:
    li s0, 0
.l400_5:
    mv a0, s0
    lw ra, 28(sp)
    lw s0, 24(sp)
    lw s1, 20(sp)
    lw s2, 16(sp)
    lw s3, 12(sp)
    lw s4, 8(sp)
    lw s5, 4(sp)
    lw s6, 0(sp)
    addi sp, sp, 32
    ret

ungetwc:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    mv s0, a0
    li a2, 127
    li a0, -1
    bltu a2, s0, .l401_0
    mv a0, s0
    call ungetc
    srai a0, a0, 31
    or a0, a0, s0
.l401_0:
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    ret

fputwc:
    addi sp, sp, -32
    sw ra, 28(sp)
    sw s0, 24(sp)
    sw s1, 20(sp)
    sw s2, 16(sp)
    mv s1, a1
    mv s0, a0
    addi a0, sp, 12
    mv a1, s0
    call wcrtomb
    blez a0, .l402_0
    mv s2, a0
    addi a0, sp, 12
    li a1, 1
    mv a2, s2
    mv a3, s1
    call fwrite
    xor a0, a0, s2
    seqz a0, a0
    addi a0, a0, -1
    or a0, a0, s0
    j .l402_1
.l402_0:
    li a0, -1
.l402_1:
    lw ra, 28(sp)
    lw s0, 24(sp)
    lw s1, 20(sp)
    lw s2, 16(sp)
    addi sp, sp, 32
    ret

putwc:
    tail fputwc

putwchar:
    li a1, 1
    tail fputwc

fputws:
    addi sp, sp, -288
    sw ra, 284(sp)
    sw s0, 280(sp)
    sw s1, 276(sp)
    sw s2, 272(sp)
    sw a0, 268(sp)
    beqz a0, .l405_0
    mv s0, a1
    li s1, -1
.l405_1:
    addi a0, sp, 12
    addi a1, sp, 268
    li a2, -1
    li a3, 256
    call wcsnrtombs
    bltz a0, .l405_2
    mv s2, a0
    addi a0, sp, 12
    li a1, 1
    mv a2, s2
    mv a3, s0
    call fwrite
    bne a0, s2, .l405_2
    lw a0, 268(sp)
    bnez a0, .l405_1
.l405_0:
    li s1, 1
.l405_2:
    mv a0, s1
    lw ra, 284(sp)
    lw s0, 280(sp)
    lw s1, 276(sp)
    lw s2, 272(sp)
    addi sp, sp, 288
    ret

fwide:
    mv a0, a1
    ret

__lasm_wide_state:
    .zero 8
    .balign 4

__lasm_text_state:
    .zero 8
    .balign 4

__lasm_wide_alpha:
    .word 65, 91, 97, 123, 170, 171, 181, 182
    .word 186, 187, 192, 215, 216, 247, 248, 706
    .word 710, 722, 736, 741, 748, 749, 750, 751
    .word 837, 838, 880, 885, 886, 888, 890, 894
    .word 895, 896, 902, 903, 904, 907, 908, 909
    .word 910, 930, 931, 1014, 1015, 1154, 1162, 1328
    .word 1329, 1367, 1369, 1370, 1376, 1417, 1456, 1470
    .word 1471, 1472, 1473, 1475, 1476, 1478, 1479, 1480
    .word 1488, 1515, 1519, 1523, 1552, 1563, 1568, 1624
    .word 1625, 1642, 1646, 1748, 1749, 1757, 1761, 1769
    .word 1773, 1789, 1791, 1792, 1808, 1856, 1869, 1970
    .word 1984, 2027, 2036, 2038, 2042, 2043, 2048, 2072
    .word 2074, 2093, 2112, 2137, 2144, 2155, 2160, 2184
    .word 2185, 2191, 2208, 2250, 2260, 2272, 2275, 2282
    .word 2288, 2364, 2365, 2381, 2382, 2385, 2389, 2404
    .word 2406, 2416, 2417, 2436, 2437, 2445, 2447, 2449
    .word 2451, 2473, 2474, 2481, 2482, 2483, 2486, 2490
    .word 2493, 2501, 2503, 2505, 2507, 2509, 2510, 2511
    .word 2519, 2520, 2524, 2526, 2527, 2532, 2534, 2546
    .word 2556, 2557, 2561, 2564, 2565, 2571, 2575, 2577
    .word 2579, 2601, 2602, 2609, 2610, 2612, 2613, 2615
    .word 2616, 2618, 2622, 2627, 2631, 2633, 2635, 2637
    .word 2641, 2642, 2649, 2653, 2654, 2655, 2662, 2678
    .word 2689, 2692, 2693, 2702, 2703, 2706, 2707, 2729
    .word 2730, 2737, 2738, 2740, 2741, 2746, 2749, 2758
    .word 2759, 2762, 2763, 2765, 2768, 2769, 2784, 2788
    .word 2790, 2800, 2809, 2813, 2817, 2820, 2821, 2829
    .word 2831, 2833, 2835, 2857, 2858, 2865, 2866, 2868
    .word 2869, 2874, 2877, 2885, 2887, 2889, 2891, 2893
    .word 2902, 2904, 2908, 2910, 2911, 2916, 2918, 2928
    .word 2929, 2930, 2946, 2948, 2949, 2955, 2958, 2961
    .word 2962, 2966, 2969, 2971, 2972, 2973, 2974, 2976
    .word 2979, 2981, 2984, 2987, 2990, 3002, 3006, 3011
    .word 3014, 3017, 3018, 3021, 3024, 3025, 3031, 3032
    .word 3046, 3056, 3072, 3085, 3086, 3089, 3090, 3113
    .word 3114, 3130, 3133, 3141, 3142, 3145, 3146, 3149
    .word 3157, 3159, 3160, 3163, 3165, 3166, 3168, 3172
    .word 3174, 3184, 3200, 3204, 3205, 3213, 3214, 3217
    .word 3218, 3241, 3242, 3252, 3253, 3258, 3261, 3269
    .word 3270, 3273, 3274, 3277, 3285, 3287, 3293, 3295
    .word 3296, 3300, 3302, 3312, 3313, 3316, 3328, 3341
    .word 3342, 3345, 3346, 3387, 3389, 3397, 3398, 3401
    .word 3402, 3405, 3406, 3407, 3412, 3416, 3423, 3428
    .word 3430, 3440, 3450, 3456, 3457, 3460, 3461, 3479
    .word 3482, 3506, 3507, 3516, 3517, 3518, 3520, 3527
    .word 3535, 3541, 3542, 3543, 3544, 3552, 3558, 3568
    .word 3570, 3572, 3585, 3643, 3648, 3655, 3661, 3662
    .word 3664, 3674, 3713, 3715, 3716, 3717, 3718, 3723
    .word 3724, 3748, 3749, 3750, 3751, 3770, 3771, 3774
    .word 3776, 3781, 3782, 3783, 3789, 3790, 3792, 3802
    .word 3804, 3808, 3840, 3841, 3872, 3882, 3904, 3912
    .word 3913, 3949, 3953, 3972, 3976, 3992, 3993, 4029
    .word 4096, 4151, 4152, 4153, 4155, 4170, 4176, 4254
    .word 4256, 4294, 4295, 4296, 4301, 4302, 4304, 4347
    .word 4348, 4681, 4682, 4686, 4688, 4695, 4696, 4697
    .word 4698, 4702, 4704, 4745, 4746, 4750, 4752, 4785
    .word 4786, 4790, 4792, 4799, 4800, 4801, 4802, 4806
    .word 4808, 4823, 4824, 4881, 4882, 4886, 4888, 4955
    .word 4992, 5008, 5024, 5110, 5112, 5118, 5121, 5741
    .word 5743, 5760, 5761, 5787, 5792, 5867, 5870, 5881
    .word 5888, 5908, 5919, 5940, 5952, 5972, 5984, 5997
    .word 5998, 6001, 6002, 6004, 6016, 6068, 6070, 6089
    .word 6103, 6104, 6108, 6109, 6112, 6122, 6160, 6170
    .word 6176, 6265, 6272, 6315, 6320, 6390, 6400, 6431
    .word 6432, 6444, 6448, 6457, 6470, 6510, 6512, 6517
    .word 6528, 6572, 6576, 6602, 6608, 6618, 6656, 6684
    .word 6688, 6751, 6753, 6773, 6784, 6794, 6800, 6810
    .word 6823, 6824, 6847, 6849, 6860, 6863, 6912, 6964
    .word 6965, 6980, 6981, 6989, 6992, 7002, 7040, 7082
    .word 7084, 7142, 7143, 7154, 7168, 7223, 7232, 7242
    .word 7245, 7294, 7296, 7305, 7312, 7355, 7357, 7360
    .word 7401, 7405, 7406, 7412, 7413, 7415, 7418, 7419
    .word 7424, 7616, 7655, 7669, 7680, 7958, 7960, 7966
    .word 7968, 8006, 8008, 8014, 8016, 8024, 8025, 8026
    .word 8027, 8028, 8029, 8030, 8031, 8062, 8064, 8117
    .word 8118, 8125, 8126, 8127, 8130, 8133, 8134, 8141
    .word 8144, 8148, 8150, 8156, 8160, 8173, 8178, 8181
    .word 8182, 8189, 8305, 8306, 8319, 8320, 8336, 8349
    .word 8450, 8451, 8455, 8456, 8458, 8468, 8469, 8470
    .word 8473, 8478, 8484, 8485, 8486, 8487, 8488, 8489
    .word 8490, 8494, 8495, 8506, 8508, 8512, 8517, 8522
    .word 8526, 8527, 8544, 8585, 9398, 9450, 11264, 11493
    .word 11499, 11503, 11506, 11508, 11520, 11558, 11559, 11560
    .word 11565, 11566, 11568, 11624, 11631, 11632, 11648, 11671
    .word 11680, 11687, 11688, 11695, 11696, 11703, 11704, 11711
    .word 11712, 11719, 11720, 11727, 11728, 11735, 11736, 11743
    .word 11744, 11776, 11823, 11824, 12293, 12296, 12321, 12330
    .word 12337, 12342, 12344, 12349, 12353, 12439, 12445, 12448
    .word 12449, 12539, 12540, 12544, 12549, 12592, 12593, 12687
    .word 12704, 12736, 12784, 12800, 13312, 19904, 19968, 42125
    .word 42192, 42238, 42240, 42509, 42512, 42540, 42560, 42607
    .word 42612, 42620, 42623, 42736, 42775, 42784, 42786, 42889
    .word 42891, 42955, 42960, 42962, 42963, 42964, 42965, 42970
    .word 42994, 43014, 43015, 43048, 43072, 43124, 43136, 43204
    .word 43205, 43206, 43216, 43226, 43250, 43256, 43259, 43260
    .word 43261, 43307, 43312, 43347, 43360, 43389, 43392, 43443
    .word 43444, 43456, 43471, 43482, 43488, 43519, 43520, 43575
    .word 43584, 43598, 43600, 43610, 43616, 43639, 43642, 43711
    .word 43712, 43713, 43714, 43715, 43739, 43742, 43744, 43760
    .word 43762, 43766, 43777, 43783, 43785, 43791, 43793, 43799
    .word 43808, 43815, 43816, 43823, 43824, 43867, 43868, 43882
    .word 43888, 44011, 44016, 44026, 44032, 55204, 55216, 55239
    .word 55243, 55292, 63744, 64110, 64112, 64218, 64256, 64263
    .word 64275, 64280, 64285, 64297, 64298, 64311, 64312, 64317
    .word 64318, 64319, 64320, 64322, 64323, 64325, 64326, 64434
    .word 64467, 64830, 64848, 64912, 64914, 64968, 65008, 65020
    .word 65136, 65141, 65142, 65277, 65296, 65306, 65313, 65339
    .word 65345, 65371, 65382, 65471, 65474, 65480, 65482, 65488
    .word 65490, 65496, 65498, 65501, 65536, 65548, 65549, 65575
    .word 65576, 65595, 65596, 65598, 65599, 65614, 65616, 65630
    .word 65664, 65787, 65856, 65909, 66176, 66205, 66208, 66257
    .word 66304, 66336, 66349, 66379, 66384, 66427, 66432, 66462
    .word 66464, 66500, 66504, 66512, 66513, 66518, 66560, 66718
    .word 66720, 66730, 66736, 66772, 66776, 66812, 66816, 66856
    .word 66864, 66916, 66928, 66939, 66940, 66955, 66956, 66963
    .word 66964, 66966, 66967, 66978, 66979, 66994, 66995, 67002
    .word 67003, 67005, 67072, 67383, 67392, 67414, 67424, 67432
    .word 67456, 67462, 67463, 67505, 67506, 67515, 67584, 67590
    .word 67592, 67593, 67594, 67638, 67639, 67641, 67644, 67645
    .word 67647, 67670, 67680, 67703, 67712, 67743, 67808, 67827
    .word 67828, 67830, 67840, 67862, 67872, 67898, 67968, 68024
    .word 68030, 68032, 68096, 68100, 68101, 68103, 68108, 68116
    .word 68117, 68120, 68121, 68150, 68192, 68221, 68224, 68253
    .word 68288, 68296, 68297, 68325, 68352, 68406, 68416, 68438
    .word 68448, 68467, 68480, 68498, 68608, 68681, 68736, 68787
    .word 68800, 68851, 68864, 68904, 68912, 68922, 69248, 69290
    .word 69291, 69293, 69296, 69298, 69376, 69405, 69415, 69416
    .word 69424, 69446, 69488, 69506, 69552, 69573, 69600, 69623
    .word 69632, 69702, 69734, 69744, 69745, 69750, 69760, 69817
    .word 69826, 69827, 69840, 69865, 69872, 69882, 69888, 69939
    .word 69942, 69952, 69956, 69960, 69968, 70003, 70006, 70007
    .word 70016, 70080, 70081, 70085, 70094, 70107, 70108, 70109
    .word 70144, 70162, 70163, 70197, 70199, 70200, 70206, 70210
    .word 70272, 70279, 70280, 70281, 70282, 70286, 70287, 70302
    .word 70303, 70313, 70320, 70377, 70384, 70394, 70400, 70404
    .word 70405, 70413, 70415, 70417, 70419, 70441, 70442, 70449
    .word 70450, 70452, 70453, 70458, 70461, 70469, 70471, 70473
    .word 70475, 70477, 70480, 70481, 70487, 70488, 70493, 70500
    .word 70656, 70722, 70723, 70726, 70727, 70731, 70736, 70746
    .word 70751, 70754, 70784, 70850, 70852, 70854, 70855, 70856
    .word 70864, 70874, 71040, 71094, 71096, 71103, 71128, 71134
    .word 71168, 71231, 71232, 71233, 71236, 71237, 71248, 71258
    .word 71296, 71350, 71352, 71353, 71360, 71370, 71424, 71451
    .word 71453, 71467, 71472, 71482, 71488, 71495, 71680, 71737
    .word 71840, 71914, 71935, 71943, 71945, 71946, 71948, 71956
    .word 71957, 71959, 71960, 71990, 71991, 71993, 71995, 71997
    .word 71999, 72003, 72016, 72026, 72096, 72104, 72106, 72152
    .word 72154, 72160, 72161, 72162, 72163, 72165, 72192, 72243
    .word 72245, 72255, 72272, 72344, 72349, 72350, 72368, 72441
    .word 72704, 72713, 72714, 72759, 72760, 72767, 72768, 72769
    .word 72784, 72794, 72818, 72848, 72850, 72872, 72873, 72887
    .word 72960, 72967, 72968, 72970, 72971, 73015, 73018, 73019
    .word 73020, 73022, 73023, 73026, 73027, 73028, 73030, 73032
    .word 73040, 73050, 73056, 73062, 73063, 73065, 73066, 73103
    .word 73104, 73106, 73107, 73111, 73112, 73113, 73120, 73130
    .word 73440, 73463, 73472, 73489, 73490, 73531, 73534, 73537
    .word 73552, 73562, 73648, 73649, 73728, 74650, 74752, 74863
    .word 74880, 75076, 77712, 77809, 77824, 78896, 78913, 78919
    .word 82944, 83527, 92160, 92729, 92736, 92767, 92768, 92778
    .word 92784, 92863, 92864, 92874, 92880, 92910, 92928, 92976
    .word 92992, 92996, 93008, 93018, 93027, 93048, 93053, 93072
    .word 93760, 93824, 93952, 94027, 94031, 94088, 94095, 94112
    .word 94176, 94178, 94179, 94180, 94192, 94194, 94208, 100344
    .word 100352, 101590, 101632, 101641, 110576, 110580, 110581, 110588
    .word 110589, 110591, 110592, 110883, 110898, 110899, 110928, 110931
    .word 110933, 110934, 110948, 110952, 110960, 111356, 113664, 113771
    .word 113776, 113789, 113792, 113801, 113808, 113818, 113822, 113823
    .word 119808, 119893, 119894, 119965, 119966, 119968, 119970, 119971
    .word 119973, 119975, 119977, 119981, 119982, 119994, 119995, 119996
    .word 119997, 120004, 120005, 120070, 120071, 120075, 120077, 120085
    .word 120086, 120093, 120094, 120122, 120123, 120127, 120128, 120133
    .word 120134, 120135, 120138, 120145, 120146, 120486, 120488, 120513
    .word 120514, 120539, 120540, 120571, 120572, 120597, 120598, 120629
    .word 120630, 120655, 120656, 120687, 120688, 120713, 120714, 120745
    .word 120746, 120771, 120772, 120780, 120782, 120832, 122624, 122655
    .word 122661, 122667, 122880, 122887, 122888, 122905, 122907, 122914
    .word 122915, 122917, 122918, 122923, 122928, 122990, 123023, 123024
    .word 123136, 123181, 123191, 123198, 123200, 123210, 123214, 123215
    .word 123536, 123566, 123584, 123628, 123632, 123642, 124112, 124140
    .word 124144, 124154, 124896, 124903, 124904, 124908, 124909, 124911
    .word 124912, 124927, 124928, 125125, 125184, 125252, 125255, 125256
    .word 125259, 125260, 125264, 125274, 126464, 126468, 126469, 126496
    .word 126497, 126499, 126500, 126501, 126503, 126504, 126505, 126515
    .word 126516, 126520, 126521, 126522, 126523, 126524, 126530, 126531
    .word 126535, 126536, 126537, 126538, 126539, 126540, 126541, 126544
    .word 126545, 126547, 126548, 126549, 126551, 126552, 126553, 126554
    .word 126555, 126556, 126557, 126558, 126559, 126560, 126561, 126563
    .word 126564, 126565, 126567, 126571, 126572, 126579, 126580, 126584
    .word 126585, 126589, 126590, 126591, 126592, 126602, 126603, 126620
    .word 126625, 126628, 126629, 126634, 126635, 126652, 127280, 127306
    .word 127312, 127338, 127344, 127370, 130032, 130042, 131072, 173792
    .word 173824, 177978, 177984, 178206, 178208, 183970, 183984, 191457
    .word 191472, 192094, 194560, 195102, 196608, 201547, 201552, 205744
    .balign 4

__lasm_wide_upper:
    .word 65, 91, 192, 215, 216, 223, 256, 257
    .word 258, 259, 260, 261, 262, 263, 264, 265
    .word 266, 267, 268, 269, 270, 271, 272, 273
    .word 274, 275, 276, 277, 278, 279, 280, 281
    .word 282, 283, 284, 285, 286, 287, 288, 289
    .word 290, 291, 292, 293, 294, 295, 296, 297
    .word 298, 299, 300, 301, 302, 303, 304, 305
    .word 306, 307, 308, 309, 310, 311, 313, 314
    .word 315, 316, 317, 318, 319, 320, 321, 322
    .word 323, 324, 325, 326, 327, 328, 330, 331
    .word 332, 333, 334, 335, 336, 337, 338, 339
    .word 340, 341, 342, 343, 344, 345, 346, 347
    .word 348, 349, 350, 351, 352, 353, 354, 355
    .word 356, 357, 358, 359, 360, 361, 362, 363
    .word 364, 365, 366, 367, 368, 369, 370, 371
    .word 372, 373, 374, 375, 376, 378, 379, 380
    .word 381, 382, 385, 387, 388, 389, 390, 392
    .word 393, 396, 398, 402, 403, 405, 406, 409
    .word 412, 414, 415, 417, 418, 419, 420, 421
    .word 422, 424, 425, 426, 428, 429, 430, 432
    .word 433, 436, 437, 438, 439, 441, 444, 445
    .word 452, 454, 455, 457, 458, 460, 461, 462
    .word 463, 464, 465, 466, 467, 468, 469, 470
    .word 471, 472, 473, 474, 475, 476, 478, 479
    .word 480, 481, 482, 483, 484, 485, 486, 487
    .word 488, 489, 490, 491, 492, 493, 494, 495
    .word 497, 499, 500, 501, 502, 505, 506, 507
    .word 508, 509, 510, 511, 512, 513, 514, 515
    .word 516, 517, 518, 519, 520, 521, 522, 523
    .word 524, 525, 526, 527, 528, 529, 530, 531
    .word 532, 533, 534, 535, 536, 537, 538, 539
    .word 540, 541, 542, 543, 544, 545, 546, 547
    .word 548, 549, 550, 551, 552, 553, 554, 555
    .word 556, 557, 558, 559, 560, 561, 562, 563
    .word 570, 572, 573, 575, 577, 578, 579, 583
    .word 584, 585, 586, 587, 588, 589, 590, 591
    .word 880, 881, 882, 883, 886, 887, 895, 896
    .word 902, 903, 904, 907, 908, 909, 910, 912
    .word 913, 930, 931, 940, 975, 976, 978, 981
    .word 984, 985, 986, 987, 988, 989, 990, 991
    .word 992, 993, 994, 995, 996, 997, 998, 999
    .word 1000, 1001, 1002, 1003, 1004, 1005, 1006, 1007
    .word 1012, 1013, 1015, 1016, 1017, 1019, 1021, 1072
    .word 1120, 1121, 1122, 1123, 1124, 1125, 1126, 1127
    .word 1128, 1129, 1130, 1131, 1132, 1133, 1134, 1135
    .word 1136, 1137, 1138, 1139, 1140, 1141, 1142, 1143
    .word 1144, 1145, 1146, 1147, 1148, 1149, 1150, 1151
    .word 1152, 1153, 1162, 1163, 1164, 1165, 1166, 1167
    .word 1168, 1169, 1170, 1171, 1172, 1173, 1174, 1175
    .word 1176, 1177, 1178, 1179, 1180, 1181, 1182, 1183
    .word 1184, 1185, 1186, 1187, 1188, 1189, 1190, 1191
    .word 1192, 1193, 1194, 1195, 1196, 1197, 1198, 1199
    .word 1200, 1201, 1202, 1203, 1204, 1205, 1206, 1207
    .word 1208, 1209, 1210, 1211, 1212, 1213, 1214, 1215
    .word 1216, 1218, 1219, 1220, 1221, 1222, 1223, 1224
    .word 1225, 1226, 1227, 1228, 1229, 1230, 1232, 1233
    .word 1234, 1235, 1236, 1237, 1238, 1239, 1240, 1241
    .word 1242, 1243, 1244, 1245, 1246, 1247, 1248, 1249
    .word 1250, 1251, 1252, 1253, 1254, 1255, 1256, 1257
    .word 1258, 1259, 1260, 1261, 1262, 1263, 1264, 1265
    .word 1266, 1267, 1268, 1269, 1270, 1271, 1272, 1273
    .word 1274, 1275, 1276, 1277, 1278, 1279, 1280, 1281
    .word 1282, 1283, 1284, 1285, 1286, 1287, 1288, 1289
    .word 1290, 1291, 1292, 1293, 1294, 1295, 1296, 1297
    .word 1298, 1299, 1300, 1301, 1302, 1303, 1304, 1305
    .word 1306, 1307, 1308, 1309, 1310, 1311, 1312, 1313
    .word 1314, 1315, 1316, 1317, 1318, 1319, 1320, 1321
    .word 1322, 1323, 1324, 1325, 1326, 1327, 1329, 1367
    .word 4256, 4294, 4295, 4296, 4301, 4302, 5024, 5110
    .word 7312, 7355, 7357, 7360, 7680, 7681, 7682, 7683
    .word 7684, 7685, 7686, 7687, 7688, 7689, 7690, 7691
    .word 7692, 7693, 7694, 7695, 7696, 7697, 7698, 7699
    .word 7700, 7701, 7702, 7703, 7704, 7705, 7706, 7707
    .word 7708, 7709, 7710, 7711, 7712, 7713, 7714, 7715
    .word 7716, 7717, 7718, 7719, 7720, 7721, 7722, 7723
    .word 7724, 7725, 7726, 7727, 7728, 7729, 7730, 7731
    .word 7732, 7733, 7734, 7735, 7736, 7737, 7738, 7739
    .word 7740, 7741, 7742, 7743, 7744, 7745, 7746, 7747
    .word 7748, 7749, 7750, 7751, 7752, 7753, 7754, 7755
    .word 7756, 7757, 7758, 7759, 7760, 7761, 7762, 7763
    .word 7764, 7765, 7766, 7767, 7768, 7769, 7770, 7771
    .word 7772, 7773, 7774, 7775, 7776, 7777, 7778, 7779
    .word 7780, 7781, 7782, 7783, 7784, 7785, 7786, 7787
    .word 7788, 7789, 7790, 7791, 7792, 7793, 7794, 7795
    .word 7796, 7797, 7798, 7799, 7800, 7801, 7802, 7803
    .word 7804, 7805, 7806, 7807, 7808, 7809, 7810, 7811
    .word 7812, 7813, 7814, 7815, 7816, 7817, 7818, 7819
    .word 7820, 7821, 7822, 7823, 7824, 7825, 7826, 7827
    .word 7828, 7829, 7838, 7839, 7840, 7841, 7842, 7843
    .word 7844, 7845, 7846, 7847, 7848, 7849, 7850, 7851
    .word 7852, 7853, 7854, 7855, 7856, 7857, 7858, 7859
    .word 7860, 7861, 7862, 7863, 7864, 7865, 7866, 7867
    .word 7868, 7869, 7870, 7871, 7872, 7873, 7874, 7875
    .word 7876, 7877, 7878, 7879, 7880, 7881, 7882, 7883
    .word 7884, 7885, 7886, 7887, 7888, 7889, 7890, 7891
    .word 7892, 7893, 7894, 7895, 7896, 7897, 7898, 7899
    .word 7900, 7901, 7902, 7903, 7904, 7905, 7906, 7907
    .word 7908, 7909, 7910, 7911, 7912, 7913, 7914, 7915
    .word 7916, 7917, 7918, 7919, 7920, 7921, 7922, 7923
    .word 7924, 7925, 7926, 7927, 7928, 7929, 7930, 7931
    .word 7932, 7933, 7934, 7935, 7944, 7952, 7960, 7966
    .word 7976, 7984, 7992, 8000, 8008, 8014, 8025, 8026
    .word 8027, 8028, 8029, 8030, 8031, 8032, 8040, 8048
    .word 8072, 8080, 8088, 8096, 8104, 8112, 8120, 8125
    .word 8136, 8141, 8152, 8156, 8168, 8173, 8184, 8189
    .word 8450, 8451, 8455, 8456, 8459, 8462, 8464, 8467
    .word 8469, 8470, 8473, 8478, 8484, 8485, 8486, 8487
    .word 8488, 8489, 8490, 8494, 8496, 8500, 8510, 8512
    .word 8517, 8518, 8544, 8560, 8579, 8580, 9398, 9424
    .word 11264, 11312, 11360, 11361, 11362, 11365, 11367, 11368
    .word 11369, 11370, 11371, 11372, 11373, 11377, 11378, 11379
    .word 11381, 11382, 11390, 11393, 11394, 11395, 11396, 11397
    .word 11398, 11399, 11400, 11401, 11402, 11403, 11404, 11405
    .word 11406, 11407, 11408, 11409, 11410, 11411, 11412, 11413
    .word 11414, 11415, 11416, 11417, 11418, 11419, 11420, 11421
    .word 11422, 11423, 11424, 11425, 11426, 11427, 11428, 11429
    .word 11430, 11431, 11432, 11433, 11434, 11435, 11436, 11437
    .word 11438, 11439, 11440, 11441, 11442, 11443, 11444, 11445
    .word 11446, 11447, 11448, 11449, 11450, 11451, 11452, 11453
    .word 11454, 11455, 11456, 11457, 11458, 11459, 11460, 11461
    .word 11462, 11463, 11464, 11465, 11466, 11467, 11468, 11469
    .word 11470, 11471, 11472, 11473, 11474, 11475, 11476, 11477
    .word 11478, 11479, 11480, 11481, 11482, 11483, 11484, 11485
    .word 11486, 11487, 11488, 11489, 11490, 11491, 11499, 11500
    .word 11501, 11502, 11506, 11507, 42560, 42561, 42562, 42563
    .word 42564, 42565, 42566, 42567, 42568, 42569, 42570, 42571
    .word 42572, 42573, 42574, 42575, 42576, 42577, 42578, 42579
    .word 42580, 42581, 42582, 42583, 42584, 42585, 42586, 42587
    .word 42588, 42589, 42590, 42591, 42592, 42593, 42594, 42595
    .word 42596, 42597, 42598, 42599, 42600, 42601, 42602, 42603
    .word 42604, 42605, 42624, 42625, 42626, 42627, 42628, 42629
    .word 42630, 42631, 42632, 42633, 42634, 42635, 42636, 42637
    .word 42638, 42639, 42640, 42641, 42642, 42643, 42644, 42645
    .word 42646, 42647, 42648, 42649, 42650, 42651, 42786, 42787
    .word 42788, 42789, 42790, 42791, 42792, 42793, 42794, 42795
    .word 42796, 42797, 42798, 42799, 42802, 42803, 42804, 42805
    .word 42806, 42807, 42808, 42809, 42810, 42811, 42812, 42813
    .word 42814, 42815, 42816, 42817, 42818, 42819, 42820, 42821
    .word 42822, 42823, 42824, 42825, 42826, 42827, 42828, 42829
    .word 42830, 42831, 42832, 42833, 42834, 42835, 42836, 42837
    .word 42838, 42839, 42840, 42841, 42842, 42843, 42844, 42845
    .word 42846, 42847, 42848, 42849, 42850, 42851, 42852, 42853
    .word 42854, 42855, 42856, 42857, 42858, 42859, 42860, 42861
    .word 42862, 42863, 42873, 42874, 42875, 42876, 42877, 42879
    .word 42880, 42881, 42882, 42883, 42884, 42885, 42886, 42887
    .word 42891, 42892, 42893, 42894, 42896, 42897, 42898, 42899
    .word 42902, 42903, 42904, 42905, 42906, 42907, 42908, 42909
    .word 42910, 42911, 42912, 42913, 42914, 42915, 42916, 42917
    .word 42918, 42919, 42920, 42921, 42922, 42927, 42928, 42933
    .word 42934, 42935, 42936, 42937, 42938, 42939, 42940, 42941
    .word 42942, 42943, 42944, 42945, 42946, 42947, 42948, 42952
    .word 42953, 42954, 42960, 42961, 42966, 42967, 42968, 42969
    .word 42997, 42998, 65313, 65339, 66560, 66600, 66736, 66772
    .word 66928, 66939, 66940, 66955, 66956, 66963, 66964, 66966
    .word 68736, 68787, 71840, 71872, 93760, 93792, 119808, 119834
    .word 119860, 119886, 119912, 119938, 119964, 119965, 119966, 119968
    .word 119970, 119971, 119973, 119975, 119977, 119981, 119982, 119990
    .word 120016, 120042, 120068, 120070, 120071, 120075, 120077, 120085
    .word 120086, 120093, 120120, 120122, 120123, 120127, 120128, 120133
    .word 120134, 120135, 120138, 120145, 120172, 120198, 120224, 120250
    .word 120276, 120302, 120328, 120354, 120380, 120406, 120432, 120458
    .word 120488, 120513, 120546, 120571, 120604, 120629, 120662, 120687
    .word 120720, 120745, 120778, 120779, 125184, 125218, 127280, 127306
    .word 127312, 127338, 127344, 127370
    .balign 4

__lasm_wide_lower:
    .word 97, 123, 170, 171, 181, 182, 186, 187
    .word 223, 247, 248, 256, 257, 258, 259, 260
    .word 261, 262, 263, 264, 265, 266, 267, 268
    .word 269, 270, 271, 272, 273, 274, 275, 276
    .word 277, 278, 279, 280, 281, 282, 283, 284
    .word 285, 286, 287, 288, 289, 290, 291, 292
    .word 293, 294, 295, 296, 297, 298, 299, 300
    .word 301, 302, 303, 304, 305, 306, 307, 308
    .word 309, 310, 311, 313, 314, 315, 316, 317
    .word 318, 319, 320, 321, 322, 323, 324, 325
    .word 326, 327, 328, 330, 331, 332, 333, 334
    .word 335, 336, 337, 338, 339, 340, 341, 342
    .word 343, 344, 345, 346, 347, 348, 349, 350
    .word 351, 352, 353, 354, 355, 356, 357, 358
    .word 359, 360, 361, 362, 363, 364, 365, 366
    .word 367, 368, 369, 370, 371, 372, 373, 374
    .word 375, 376, 378, 379, 380, 381, 382, 385
    .word 387, 388, 389, 390, 392, 393, 396, 398
    .word 402, 403, 405, 406, 409, 412, 414, 415
    .word 417, 418, 419, 420, 421, 422, 424, 425
    .word 426, 428, 429, 430, 432, 433, 436, 437
    .word 438, 439, 441, 443, 445, 448, 453, 455
    .word 456, 458, 459, 461, 462, 463, 464, 465
    .word 466, 467, 468, 469, 470, 471, 472, 473
    .word 474, 475, 476, 478, 479, 480, 481, 482
    .word 483, 484, 485, 486, 487, 488, 489, 490
    .word 491, 492, 493, 494, 495, 497, 498, 500
    .word 501, 502, 505, 506, 507, 508, 509, 510
    .word 511, 512, 513, 514, 515, 516, 517, 518
    .word 519, 520, 521, 522, 523, 524, 525, 526
    .word 527, 528, 529, 530, 531, 532, 533, 534
    .word 535, 536, 537, 538, 539, 540, 541, 542
    .word 543, 544, 545, 546, 547, 548, 549, 550
    .word 551, 552, 553, 554, 555, 556, 557, 558
    .word 559, 560, 561, 562, 563, 570, 572, 573
    .word 575, 577, 578, 579, 583, 584, 585, 586
    .word 587, 588, 589, 590, 591, 660, 661, 697
    .word 704, 706, 736, 741, 837, 838, 881, 882
    .word 883, 884, 887, 888, 890, 894, 912, 913
    .word 940, 975, 976, 978, 981, 984, 985, 986
    .word 987, 988, 989, 990, 991, 992, 993, 994
    .word 995, 996, 997, 998, 999, 1000, 1001, 1002
    .word 1003, 1004, 1005, 1006, 1007, 1012, 1013, 1014
    .word 1016, 1017, 1019, 1021, 1072, 1120, 1121, 1122
    .word 1123, 1124, 1125, 1126, 1127, 1128, 1129, 1130
    .word 1131, 1132, 1133, 1134, 1135, 1136, 1137, 1138
    .word 1139, 1140, 1141, 1142, 1143, 1144, 1145, 1146
    .word 1147, 1148, 1149, 1150, 1151, 1152, 1153, 1154
    .word 1163, 1164, 1165, 1166, 1167, 1168, 1169, 1170
    .word 1171, 1172, 1173, 1174, 1175, 1176, 1177, 1178
    .word 1179, 1180, 1181, 1182, 1183, 1184, 1185, 1186
    .word 1187, 1188, 1189, 1190, 1191, 1192, 1193, 1194
    .word 1195, 1196, 1197, 1198, 1199, 1200, 1201, 1202
    .word 1203, 1204, 1205, 1206, 1207, 1208, 1209, 1210
    .word 1211, 1212, 1213, 1214, 1215, 1216, 1218, 1219
    .word 1220, 1221, 1222, 1223, 1224, 1225, 1226, 1227
    .word 1228, 1229, 1230, 1232, 1233, 1234, 1235, 1236
    .word 1237, 1238, 1239, 1240, 1241, 1242, 1243, 1244
    .word 1245, 1246, 1247, 1248, 1249, 1250, 1251, 1252
    .word 1253, 1254, 1255, 1256, 1257, 1258, 1259, 1260
    .word 1261, 1262, 1263, 1264, 1265, 1266, 1267, 1268
    .word 1269, 1270, 1271, 1272, 1273, 1274, 1275, 1276
    .word 1277, 1278, 1279, 1280, 1281, 1282, 1283, 1284
    .word 1285, 1286, 1287, 1288, 1289, 1290, 1291, 1292
    .word 1293, 1294, 1295, 1296, 1297, 1298, 1299, 1300
    .word 1301, 1302, 1303, 1304, 1305, 1306, 1307, 1308
    .word 1309, 1310, 1311, 1312, 1313, 1314, 1315, 1316
    .word 1317, 1318, 1319, 1320, 1321, 1322, 1323, 1324
    .word 1325, 1326, 1327, 1328, 1376, 1417, 4304, 4347
    .word 4348, 4352, 5112, 5118, 7296, 7305, 7424, 7616
    .word 7681, 7682, 7683, 7684, 7685, 7686, 7687, 7688
    .word 7689, 7690, 7691, 7692, 7693, 7694, 7695, 7696
    .word 7697, 7698, 7699, 7700, 7701, 7702, 7703, 7704
    .word 7705, 7706, 7707, 7708, 7709, 7710, 7711, 7712
    .word 7713, 7714, 7715, 7716, 7717, 7718, 7719, 7720
    .word 7721, 7722, 7723, 7724, 7725, 7726, 7727, 7728
    .word 7729, 7730, 7731, 7732, 7733, 7734, 7735, 7736
    .word 7737, 7738, 7739, 7740, 7741, 7742, 7743, 7744
    .word 7745, 7746, 7747, 7748, 7749, 7750, 7751, 7752
    .word 7753, 7754, 7755, 7756, 7757, 7758, 7759, 7760
    .word 7761, 7762, 7763, 7764, 7765, 7766, 7767, 7768
    .word 7769, 7770, 7771, 7772, 7773, 7774, 7775, 7776
    .word 7777, 7778, 7779, 7780, 7781, 7782, 7783, 7784
    .word 7785, 7786, 7787, 7788, 7789, 7790, 7791, 7792
    .word 7793, 7794, 7795, 7796, 7797, 7798, 7799, 7800
    .word 7801, 7802, 7803, 7804, 7805, 7806, 7807, 7808
    .word 7809, 7810, 7811, 7812, 7813, 7814, 7815, 7816
    .word 7817, 7818, 7819, 7820, 7821, 7822, 7823, 7824
    .word 7825, 7826, 7827, 7828, 7829, 7838, 7839, 7840
    .word 7841, 7842, 7843, 7844, 7845, 7846, 7847, 7848
    .word 7849, 7850, 7851, 7852, 7853, 7854, 7855, 7856
    .word 7857, 7858, 7859, 7860, 7861, 7862, 7863, 7864
    .word 7865, 7866, 7867, 7868, 7869, 7870, 7871, 7872
    .word 7873, 7874, 7875, 7876, 7877, 7878, 7879, 7880
    .word 7881, 7882, 7883, 7884, 7885, 7886, 7887, 7888
    .word 7889, 7890, 7891, 7892, 7893, 7894, 7895, 7896
    .word 7897, 7898, 7899, 7900, 7901, 7902, 7903, 7904
    .word 7905, 7906, 7907, 7908, 7909, 7910, 7911, 7912
    .word 7913, 7914, 7915, 7916, 7917, 7918, 7919, 7920
    .word 7921, 7922, 7923, 7924, 7925, 7926, 7927, 7928
    .word 7929, 7930, 7931, 7932, 7933, 7934, 7935, 7944
    .word 7952, 7958, 7968, 7976, 7984, 7992, 8000, 8006
    .word 8016, 8024, 8032, 8040, 8048, 8062, 8064, 8072
    .word 8080, 8088, 8096, 8104, 8112, 8117, 8118, 8120
    .word 8126, 8127, 8130, 8133, 8134, 8136, 8144, 8148
    .word 8150, 8152, 8160, 8168, 8178, 8181, 8182, 8184
    .word 8305, 8306, 8319, 8320, 8336, 8349, 8458, 8459
    .word 8462, 8464, 8467, 8468, 8495, 8496, 8500, 8501
    .word 8505, 8506, 8508, 8510, 8518, 8522, 8526, 8527
    .word 8560, 8576, 8580, 8581, 9424, 9450, 11312, 11360
    .word 11361, 11362, 11365, 11367, 11368, 11369, 11370, 11371
    .word 11372, 11373, 11377, 11378, 11379, 11381, 11382, 11390
    .word 11393, 11394, 11395, 11396, 11397, 11398, 11399, 11400
    .word 11401, 11402, 11403, 11404, 11405, 11406, 11407, 11408
    .word 11409, 11410, 11411, 11412, 11413, 11414, 11415, 11416
    .word 11417, 11418, 11419, 11420, 11421, 11422, 11423, 11424
    .word 11425, 11426, 11427, 11428, 11429, 11430, 11431, 11432
    .word 11433, 11434, 11435, 11436, 11437, 11438, 11439, 11440
    .word 11441, 11442, 11443, 11444, 11445, 11446, 11447, 11448
    .word 11449, 11450, 11451, 11452, 11453, 11454, 11455, 11456
    .word 11457, 11458, 11459, 11460, 11461, 11462, 11463, 11464
    .word 11465, 11466, 11467, 11468, 11469, 11470, 11471, 11472
    .word 11473, 11474, 11475, 11476, 11477, 11478, 11479, 11480
    .word 11481, 11482, 11483, 11484, 11485, 11486, 11487, 11488
    .word 11489, 11490, 11491, 11493, 11500, 11501, 11502, 11503
    .word 11507, 11508, 11520, 11558, 11559, 11560, 11565, 11566
    .word 42561, 42562, 42563, 42564, 42565, 42566, 42567, 42568
    .word 42569, 42570, 42571, 42572, 42573, 42574, 42575, 42576
    .word 42577, 42578, 42579, 42580, 42581, 42582, 42583, 42584
    .word 42585, 42586, 42587, 42588, 42589, 42590, 42591, 42592
    .word 42593, 42594, 42595, 42596, 42597, 42598, 42599, 42600
    .word 42601, 42602, 42603, 42604, 42605, 42606, 42625, 42626
    .word 42627, 42628, 42629, 42630, 42631, 42632, 42633, 42634
    .word 42635, 42636, 42637, 42638, 42639, 42640, 42641, 42642
    .word 42643, 42644, 42645, 42646, 42647, 42648, 42649, 42650
    .word 42651, 42654, 42787, 42788, 42789, 42790, 42791, 42792
    .word 42793, 42794, 42795, 42796, 42797, 42798, 42799, 42802
    .word 42803, 42804, 42805, 42806, 42807, 42808, 42809, 42810
    .word 42811, 42812, 42813, 42814, 42815, 42816, 42817, 42818
    .word 42819, 42820, 42821, 42822, 42823, 42824, 42825, 42826
    .word 42827, 42828, 42829, 42830, 42831, 42832, 42833, 42834
    .word 42835, 42836, 42837, 42838, 42839, 42840, 42841, 42842
    .word 42843, 42844, 42845, 42846, 42847, 42848, 42849, 42850
    .word 42851, 42852, 42853, 42854, 42855, 42856, 42857, 42858
    .word 42859, 42860, 42861, 42862, 42863, 42873, 42874, 42875
    .word 42876, 42877, 42879, 42880, 42881, 42882, 42883, 42884
    .word 42885, 42886, 42887, 42888, 42892, 42893, 42894, 42895
    .word 42897, 42898, 42899, 42902, 42903, 42904, 42905, 42906
    .word 42907, 42908, 42909, 42910, 42911, 42912, 42913, 42914
    .word 42915, 42916, 42917, 42918, 42919, 42920, 42921, 42922
    .word 42927, 42928, 42933, 42934, 42935, 42936, 42937, 42938
    .word 42939, 42940, 42941, 42942, 42943, 42944, 42945, 42946
    .word 42947, 42948, 42952, 42953, 42954, 42955, 42961, 42962
    .word 42963, 42964, 42965, 42966, 42967, 42968, 42969, 42970
    .word 42994, 42997, 42998, 42999, 43000, 43003, 43824, 43867
    .word 43868, 43882, 43888, 43968, 64256, 64263, 64275, 64280
    .word 65345, 65371, 66600, 66640, 66776, 66812, 66967, 66978
    .word 66979, 66994, 66995, 67002, 67003, 67005, 67456, 67457
    .word 67459, 67462, 67463, 67505, 67506, 67515, 68800, 68851
    .word 71872, 71904, 93792, 93824, 119834, 119860, 119886, 119893
    .word 119894, 119912, 119938, 119964, 119990, 119994, 119995, 119996
    .word 119997, 120004, 120005, 120016, 120042, 120068, 120094, 120120
    .word 120146, 120172, 120198, 120224, 120250, 120276, 120302, 120328
    .word 120354, 120380, 120406, 120432, 120458, 120486, 120514, 120539
    .word 120540, 120546, 120572, 120597, 120598, 120604, 120630, 120655
    .word 120656, 120662, 120688, 120713, 120714, 120720, 120746, 120771
    .word 120772, 120778, 120779, 120780, 122624, 122634, 122635, 122655
    .word 122661, 122667, 122928, 122990, 125218, 125252
    .balign 4

__lasm_wide_graph:
    .word 33, 127, 160, 888, 890, 896, 900, 907
    .word 908, 909, 910, 930, 931, 1328, 1329, 1367
    .word 1369, 1419, 1421, 1424, 1425, 1480, 1488, 1515
    .word 1519, 1525, 1536, 1806, 1807, 1867, 1869, 1970
    .word 1984, 2043, 2045, 2094, 2096, 2111, 2112, 2140
    .word 2142, 2143, 2144, 2155, 2160, 2191, 2192, 2194
    .word 2200, 2436, 2437, 2445, 2447, 2449, 2451, 2473
    .word 2474, 2481, 2482, 2483, 2486, 2490, 2492, 2501
    .word 2503, 2505, 2507, 2511, 2519, 2520, 2524, 2526
    .word 2527, 2532, 2534, 2559, 2561, 2564, 2565, 2571
    .word 2575, 2577, 2579, 2601, 2602, 2609, 2610, 2612
    .word 2613, 2615, 2616, 2618, 2620, 2621, 2622, 2627
    .word 2631, 2633, 2635, 2638, 2641, 2642, 2649, 2653
    .word 2654, 2655, 2662, 2679, 2689, 2692, 2693, 2702
    .word 2703, 2706, 2707, 2729, 2730, 2737, 2738, 2740
    .word 2741, 2746, 2748, 2758, 2759, 2762, 2763, 2766
    .word 2768, 2769, 2784, 2788, 2790, 2802, 2809, 2816
    .word 2817, 2820, 2821, 2829, 2831, 2833, 2835, 2857
    .word 2858, 2865, 2866, 2868, 2869, 2874, 2876, 2885
    .word 2887, 2889, 2891, 2894, 2901, 2904, 2908, 2910
    .word 2911, 2916, 2918, 2936, 2946, 2948, 2949, 2955
    .word 2958, 2961, 2962, 2966, 2969, 2971, 2972, 2973
    .word 2974, 2976, 2979, 2981, 2984, 2987, 2990, 3002
    .word 3006, 3011, 3014, 3017, 3018, 3022, 3024, 3025
    .word 3031, 3032, 3046, 3067, 3072, 3085, 3086, 3089
    .word 3090, 3113, 3114, 3130, 3132, 3141, 3142, 3145
    .word 3146, 3150, 3157, 3159, 3160, 3163, 3165, 3166
    .word 3168, 3172, 3174, 3184, 3191, 3213, 3214, 3217
    .word 3218, 3241, 3242, 3252, 3253, 3258, 3260, 3269
    .word 3270, 3273, 3274, 3278, 3285, 3287, 3293, 3295
    .word 3296, 3300, 3302, 3312, 3313, 3316, 3328, 3341
    .word 3342, 3345, 3346, 3397, 3398, 3401, 3402, 3408
    .word 3412, 3428, 3430, 3456, 3457, 3460, 3461, 3479
    .word 3482, 3506, 3507, 3516, 3517, 3518, 3520, 3527
    .word 3530, 3531, 3535, 3541, 3542, 3543, 3544, 3552
    .word 3558, 3568, 3570, 3573, 3585, 3643, 3647, 3676
    .word 3713, 3715, 3716, 3717, 3718, 3723, 3724, 3748
    .word 3749, 3750, 3751, 3774, 3776, 3781, 3782, 3783
    .word 3784, 3791, 3792, 3802, 3804, 3808, 3840, 3912
    .word 3913, 3949, 3953, 3992, 3993, 4029, 4030, 4045
    .word 4046, 4059, 4096, 4294, 4295, 4296, 4301, 4302
    .word 4304, 4681, 4682, 4686, 4688, 4695, 4696, 4697
    .word 4698, 4702, 4704, 4745, 4746, 4750, 4752, 4785
    .word 4786, 4790, 4792, 4799, 4800, 4801, 4802, 4806
    .word 4808, 4823, 4824, 4881, 4882, 4886, 4888, 4955
    .word 4957, 4989, 4992, 5018, 5024, 5110, 5112, 5118
    .word 5120, 5760, 5761, 5789, 5792, 5881, 5888, 5910
    .word 5919, 5943, 5952, 5972, 5984, 5997, 5998, 6001
    .word 6002, 6004, 6016, 6110, 6112, 6122, 6128, 6138
    .word 6144, 6170, 6176, 6265, 6272, 6315, 6320, 6390
    .word 6400, 6431, 6432, 6444, 6448, 6460, 6464, 6465
    .word 6468, 6510, 6512, 6517, 6528, 6572, 6576, 6602
    .word 6608, 6619, 6622, 6684, 6686, 6751, 6752, 6781
    .word 6783, 6794, 6800, 6810, 6816, 6830, 6832, 6863
    .word 6912, 6989, 6992, 7039, 7040, 7156, 7164, 7224
    .word 7227, 7242, 7245, 7305, 7312, 7355, 7357, 7368
    .word 7376, 7419, 7424, 7958, 7960, 7966, 7968, 8006
    .word 8008, 8014, 8016, 8024, 8025, 8026, 8027, 8028
    .word 8029, 8030, 8031, 8062, 8064, 8117, 8118, 8133
    .word 8134, 8148, 8150, 8156, 8157, 8176, 8178, 8181
    .word 8182, 8191, 8199, 8200, 8203, 8232, 8234, 8287
    .word 8288, 8293, 8294, 8306, 8308, 8335, 8336, 8349
    .word 8352, 8385, 8400, 8433, 8448, 8588, 8592, 9255
    .word 9280, 9291, 9312, 11124, 11126, 11158, 11159, 11508
    .word 11513, 11558, 11559, 11560, 11565, 11566, 11568, 11624
    .word 11631, 11633, 11647, 11671, 11680, 11687, 11688, 11695
    .word 11696, 11703, 11704, 11711, 11712, 11719, 11720, 11727
    .word 11728, 11735, 11736, 11743, 11744, 11870, 11904, 11930
    .word 11931, 12020, 12032, 12246, 12272, 12288, 12289, 12352
    .word 12353, 12439, 12441, 12544, 12549, 12592, 12593, 12687
    .word 12688, 12772, 12783, 12831, 12832, 42125, 42128, 42183
    .word 42192, 42540, 42560, 42744, 42752, 42955, 42960, 42962
    .word 42963, 42964, 42965, 42970, 42994, 43053, 43056, 43066
    .word 43072, 43128, 43136, 43206, 43214, 43226, 43232, 43348
    .word 43359, 43389, 43392, 43470, 43471, 43482, 43486, 43519
    .word 43520, 43575, 43584, 43598, 43600, 43610, 43612, 43715
    .word 43739, 43767, 43777, 43783, 43785, 43791, 43793, 43799
    .word 43808, 43815, 43816, 43823, 43824, 43884, 43888, 44014
    .word 44016, 44026, 44032, 55204, 55216, 55239, 55243, 55292
    .word 57344, 64110, 64112, 64218, 64256, 64263, 64275, 64280
    .word 64285, 64311, 64312, 64317, 64318, 64319, 64320, 64322
    .word 64323, 64325, 64326, 64451, 64467, 64912, 64914, 64968
    .word 64975, 64976, 65008, 65050, 65056, 65107, 65108, 65127
    .word 65128, 65132, 65136, 65141, 65142, 65277, 65279, 65280
    .word 65281, 65471, 65474, 65480, 65482, 65488, 65490, 65496
    .word 65498, 65501, 65504, 65511, 65512, 65519, 65529, 65534
    .word 65536, 65548, 65549, 65575, 65576, 65595, 65596, 65598
    .word 65599, 65614, 65616, 65630, 65664, 65787, 65792, 65795
    .word 65799, 65844, 65847, 65935, 65936, 65949, 65952, 65953
    .word 66000, 66046, 66176, 66205, 66208, 66257, 66272, 66300
    .word 66304, 66340, 66349, 66379, 66384, 66427, 66432, 66462
    .word 66463, 66500, 66504, 66518, 66560, 66718, 66720, 66730
    .word 66736, 66772, 66776, 66812, 66816, 66856, 66864, 66916
    .word 66927, 66939, 66940, 66955, 66956, 66963, 66964, 66966
    .word 66967, 66978, 66979, 66994, 66995, 67002, 67003, 67005
    .word 67072, 67383, 67392, 67414, 67424, 67432, 67456, 67462
    .word 67463, 67505, 67506, 67515, 67584, 67590, 67592, 67593
    .word 67594, 67638, 67639, 67641, 67644, 67645, 67647, 67670
    .word 67671, 67743, 67751, 67760, 67808, 67827, 67828, 67830
    .word 67835, 67868, 67871, 67898, 67903, 67904, 67968, 68024
    .word 68028, 68048, 68050, 68100, 68101, 68103, 68108, 68116
    .word 68117, 68120, 68121, 68150, 68152, 68155, 68159, 68169
    .word 68176, 68185, 68192, 68256, 68288, 68327, 68331, 68343
    .word 68352, 68406, 68409, 68438, 68440, 68467, 68472, 68498
    .word 68505, 68509, 68521, 68528, 68608, 68681, 68736, 68787
    .word 68800, 68851, 68858, 68904, 68912, 68922, 69216, 69247
    .word 69248, 69290, 69291, 69294, 69296, 69298, 69373, 69416
    .word 69424, 69466, 69488, 69514, 69552, 69580, 69600, 69623
    .word 69632, 69710, 69714, 69750, 69759, 69827, 69837, 69838
    .word 69840, 69865, 69872, 69882, 69888, 69941, 69942, 69960
    .word 69968, 70007, 70016, 70112, 70113, 70133, 70144, 70162
    .word 70163, 70210, 70272, 70279, 70280, 70281, 70282, 70286
    .word 70287, 70302, 70303, 70314, 70320, 70379, 70384, 70394
    .word 70400, 70404, 70405, 70413, 70415, 70417, 70419, 70441
    .word 70442, 70449, 70450, 70452, 70453, 70458, 70459, 70469
    .word 70471, 70473, 70475, 70478, 70480, 70481, 70487, 70488
    .word 70493, 70500, 70502, 70509, 70512, 70517, 70656, 70748
    .word 70749, 70754, 70784, 70856, 70864, 70874, 71040, 71094
    .word 71096, 71134, 71168, 71237, 71248, 71258, 71264, 71277
    .word 71296, 71354, 71360, 71370, 71424, 71451, 71453, 71468
    .word 71472, 71495, 71680, 71740, 71840, 71923, 71935, 71943
    .word 71945, 71946, 71948, 71956, 71957, 71959, 71960, 71990
    .word 71991, 71993, 71995, 72007, 72016, 72026, 72096, 72104
    .word 72106, 72152, 72154, 72165, 72192, 72264, 72272, 72355
    .word 72368, 72441, 72448, 72458, 72704, 72713, 72714, 72759
    .word 72760, 72774, 72784, 72813, 72816, 72848, 72850, 72872
    .word 72873, 72887, 72960, 72967, 72968, 72970, 72971, 73015
    .word 73018, 73019, 73020, 73022, 73023, 73032, 73040, 73050
    .word 73056, 73062, 73063, 73065, 73066, 73103, 73104, 73106
    .word 73107, 73113, 73120, 73130, 73440, 73465, 73472, 73489
    .word 73490, 73531, 73534, 73562, 73648, 73649, 73664, 73714
    .word 73727, 74650, 74752, 74863, 74864, 74869, 74880, 75076
    .word 77712, 77811, 77824, 78934, 82944, 83527, 92160, 92729
    .word 92736, 92767, 92768, 92778, 92782, 92863, 92864, 92874
    .word 92880, 92910, 92912, 92918, 92928, 92998, 93008, 93018
    .word 93019, 93026, 93027, 93048, 93053, 93072, 93760, 93851
    .word 93952, 94027, 94031, 94088, 94095, 94112, 94176, 94181
    .word 94192, 94194, 94208, 100344, 100352, 101590, 101632, 101641
    .word 110576, 110580, 110581, 110588, 110589, 110591, 110592, 110883
    .word 110898, 110899, 110928, 110931, 110933, 110934, 110948, 110952
    .word 110960, 111356, 113664, 113771, 113776, 113789, 113792, 113801
    .word 113808, 113818, 113820, 113828, 118528, 118574, 118576, 118599
    .word 118608, 118724, 118784, 119030, 119040, 119079, 119081, 119275
    .word 119296, 119366, 119488, 119508, 119520, 119540, 119552, 119639
    .word 119648, 119673, 119808, 119893, 119894, 119965, 119966, 119968
    .word 119970, 119971, 119973, 119975, 119977, 119981, 119982, 119994
    .word 119995, 119996, 119997, 120004, 120005, 120070, 120071, 120075
    .word 120077, 120085, 120086, 120093, 120094, 120122, 120123, 120127
    .word 120128, 120133, 120134, 120135, 120138, 120145, 120146, 120486
    .word 120488, 120780, 120782, 121484, 121499, 121504, 121505, 121520
    .word 122624, 122655, 122661, 122667, 122880, 122887, 122888, 122905
    .word 122907, 122914, 122915, 122917, 122918, 122923, 122928, 122990
    .word 123023, 123024, 123136, 123181, 123184, 123198, 123200, 123210
    .word 123214, 123216, 123536, 123567, 123584, 123642, 123647, 123648
    .word 124112, 124154, 124896, 124903, 124904, 124908, 124909, 124911
    .word 124912, 124927, 124928, 125125, 125127, 125143, 125184, 125260
    .word 125264, 125274, 125278, 125280, 126065, 126133, 126209, 126270
    .word 126464, 126468, 126469, 126496, 126497, 126499, 126500, 126501
    .word 126503, 126504, 126505, 126515, 126516, 126520, 126521, 126522
    .word 126523, 126524, 126530, 126531, 126535, 126536, 126537, 126538
    .word 126539, 126540, 126541, 126544, 126545, 126547, 126548, 126549
    .word 126551, 126552, 126553, 126554, 126555, 126556, 126557, 126558
    .word 126559, 126560, 126561, 126563, 126564, 126565, 126567, 126571
    .word 126572, 126579, 126580, 126584, 126585, 126589, 126590, 126591
    .word 126592, 126602, 126603, 126620, 126625, 126628, 126629, 126634
    .word 126635, 126652, 126704, 126706, 126976, 127020, 127024, 127124
    .word 127136, 127151, 127153, 127168, 127169, 127184, 127185, 127222
    .word 127232, 127406, 127462, 127491, 127504, 127548, 127552, 127561
    .word 127568, 127570, 127584, 127590, 127744, 128728, 128732, 128749
    .word 128752, 128765, 128768, 128887, 128891, 128986, 128992, 129004
    .word 129008, 129009, 129024, 129036, 129040, 129096, 129104, 129114
    .word 129120, 129160, 129168, 129198, 129200, 129202, 129280, 129620
    .word 129632, 129646, 129648, 129661, 129664, 129673, 129680, 129726
    .word 129727, 129734, 129742, 129756, 129760, 129769, 129776, 129785
    .word 129792, 129939, 129940, 129995, 130032, 130042, 131072, 173792
    .word 173824, 177978, 177984, 178206, 178208, 183970, 183984, 191457
    .word 191472, 192094, 194560, 195102, 196608, 201547, 201552, 205744
    .word 917505, 917506, 917536, 917632, 917760, 918000, 983040, 1048574
    .word 1048576, 1114110
    .balign 4

__lasm_wide_none:
    .word 0, 1, 768, 880, 1155, 1162, 1425, 1470
    .word 1471, 1472, 1473, 1475, 1476, 1478, 1479, 1480
    .word 1552, 1563, 1564, 1565, 1611, 1632, 1648, 1649
    .word 1750, 1757, 1759, 1765, 1767, 1769, 1770, 1774
    .word 1809, 1810, 1840, 1867, 1958, 1969, 2027, 2036
    .word 2045, 2046, 2070, 2074, 2075, 2084, 2085, 2088
    .word 2089, 2094, 2137, 2140, 2200, 2208, 2250, 2274
    .word 2275, 2307, 2362, 2363, 2364, 2365, 2369, 2377
    .word 2381, 2382, 2385, 2392, 2402, 2404, 2433, 2434
    .word 2492, 2493, 2497, 2501, 2509, 2510, 2530, 2532
    .word 2558, 2559, 2561, 2563, 2620, 2621, 2625, 2627
    .word 2631, 2633, 2635, 2638, 2641, 2642, 2672, 2674
    .word 2677, 2678, 2689, 2691, 2748, 2749, 2753, 2758
    .word 2759, 2761, 2765, 2766, 2786, 2788, 2810, 2816
    .word 2817, 2818, 2876, 2877, 2879, 2880, 2881, 2885
    .word 2893, 2894, 2901, 2903, 2914, 2916, 2946, 2947
    .word 3008, 3009, 3021, 3022, 3072, 3073, 3076, 3077
    .word 3132, 3133, 3134, 3137, 3142, 3145, 3146, 3150
    .word 3157, 3159, 3170, 3172, 3201, 3202, 3260, 3261
    .word 3263, 3264, 3270, 3271, 3276, 3278, 3298, 3300
    .word 3328, 3330, 3387, 3389, 3393, 3397, 3405, 3406
    .word 3426, 3428, 3457, 3458, 3530, 3531, 3538, 3541
    .word 3542, 3543, 3633, 3634, 3636, 3643, 3655, 3663
    .word 3761, 3762, 3764, 3773, 3784, 3791, 3864, 3866
    .word 3893, 3894, 3895, 3896, 3897, 3898, 3953, 3967
    .word 3968, 3973, 3974, 3976, 3981, 3992, 3993, 4029
    .word 4038, 4039, 4141, 4145, 4146, 4152, 4153, 4155
    .word 4157, 4159, 4184, 4186, 4190, 4193, 4209, 4213
    .word 4226, 4227, 4229, 4231, 4237, 4238, 4253, 4254
    .word 4448, 4608, 4957, 4960, 5906, 5909, 5938, 5940
    .word 5970, 5972, 6002, 6004, 6068, 6070, 6071, 6078
    .word 6086, 6087, 6089, 6100, 6109, 6110, 6155, 6160
    .word 6277, 6279, 6313, 6314, 6432, 6435, 6439, 6441
    .word 6450, 6451, 6457, 6460, 6679, 6681, 6683, 6684
    .word 6742, 6743, 6744, 6751, 6752, 6753, 6754, 6755
    .word 6757, 6765, 6771, 6781, 6783, 6784, 6832, 6863
    .word 6912, 6916, 6964, 6965, 6966, 6971, 6972, 6973
    .word 6978, 6979, 7019, 7028, 7040, 7042, 7074, 7078
    .word 7080, 7082, 7083, 7086, 7142, 7143, 7144, 7146
    .word 7149, 7150, 7151, 7154, 7212, 7220, 7222, 7224
    .word 7376, 7379, 7380, 7393, 7394, 7401, 7405, 7406
    .word 7412, 7413, 7416, 7418, 7616, 7680, 8203, 8208
    .word 8234, 8239, 8288, 8293, 8294, 8304, 8400, 8433
    .word 11503, 11506, 11647, 11648, 11744, 11776, 12330, 12334
    .word 12441, 12443, 42607, 42611, 42612, 42622, 42654, 42656
    .word 42736, 42738, 43010, 43011, 43014, 43015, 43019, 43020
    .word 43045, 43047, 43052, 43053, 43204, 43206, 43232, 43250
    .word 43263, 43264, 43302, 43310, 43335, 43346, 43392, 43395
    .word 43443, 43444, 43446, 43450, 43452, 43454, 43493, 43494
    .word 43561, 43567, 43569, 43571, 43573, 43575, 43587, 43588
    .word 43596, 43597, 43644, 43645, 43696, 43697, 43698, 43701
    .word 43703, 43705, 43710, 43712, 43713, 43714, 43756, 43758
    .word 43766, 43767, 44005, 44006, 44008, 44009, 44013, 44014
    .word 55216, 55239, 55243, 55292, 64286, 64287, 65024, 65040
    .word 65056, 65072, 65279, 65280, 65529, 65532, 66045, 66046
    .word 66272, 66273, 66422, 66427, 68097, 68100, 68101, 68103
    .word 68108, 68112, 68152, 68155, 68159, 68160, 68325, 68327
    .word 68900, 68904, 69291, 69293, 69373, 69376, 69446, 69457
    .word 69506, 69510, 69633, 69634, 69688, 69703, 69744, 69745
    .word 69747, 69749, 69759, 69762, 69811, 69815, 69817, 69819
    .word 69826, 69827, 69888, 69891, 69927, 69932, 69933, 69941
    .word 70003, 70004, 70016, 70018, 70070, 70079, 70089, 70093
    .word 70095, 70096, 70191, 70194, 70196, 70197, 70198, 70200
    .word 70206, 70207, 70209, 70210, 70367, 70368, 70371, 70379
    .word 70400, 70402, 70459, 70461, 70464, 70465, 70502, 70509
    .word 70512, 70517, 70712, 70720, 70722, 70725, 70726, 70727
    .word 70750, 70751, 70835, 70841, 70842, 70843, 70847, 70849
    .word 70850, 70852, 71090, 71094, 71100, 71102, 71103, 71105
    .word 71132, 71134, 71219, 71227, 71229, 71230, 71231, 71233
    .word 71339, 71340, 71341, 71342, 71344, 71350, 71351, 71352
    .word 71453, 71456, 71458, 71462, 71463, 71468, 71727, 71736
    .word 71737, 71739, 71995, 71997, 71998, 71999, 72003, 72004
    .word 72148, 72152, 72154, 72156, 72160, 72161, 72193, 72203
    .word 72243, 72249, 72251, 72255, 72263, 72264, 72273, 72279
    .word 72281, 72284, 72330, 72343, 72344, 72346, 72752, 72759
    .word 72760, 72766, 72767, 72768, 72850, 72872, 72874, 72881
    .word 72882, 72884, 72885, 72887, 73009, 73015, 73018, 73019
    .word 73020, 73022, 73023, 73030, 73031, 73032, 73104, 73106
    .word 73109, 73110, 73111, 73112, 73459, 73461, 73472, 73474
    .word 73526, 73531, 73536, 73537, 73538, 73539, 78896, 78913
    .word 78919, 78934, 92912, 92917, 92976, 92983, 94031, 94032
    .word 94095, 94099, 94180, 94181, 113821, 113823, 113824, 113828
    .word 118528, 118574, 118576, 118599, 119143, 119146, 119155, 119171
    .word 119173, 119180, 119210, 119214, 119362, 119365, 121344, 121399
    .word 121403, 121453, 121461, 121462, 121476, 121477, 121499, 121504
    .word 121505, 121520, 122880, 122887, 122888, 122905, 122907, 122914
    .word 122915, 122917, 122918, 122923, 123023, 123024, 123184, 123191
    .word 123566, 123567, 123628, 123632, 124140, 124144, 125136, 125143
    .word 125252, 125259, 917505, 917506, 917536, 917632, 917760, 918000
    .balign 4

__lasm_wide_double:
    .word 4352, 4448, 8986, 8988, 9001, 9003, 9193, 9197
    .word 9200, 9201, 9203, 9204, 9725, 9727, 9748, 9750
    .word 9800, 9812, 9855, 9856, 9875, 9876, 9889, 9890
    .word 9898, 9900, 9917, 9919, 9924, 9926, 9934, 9935
    .word 9940, 9941, 9962, 9963, 9970, 9972, 9973, 9974
    .word 9978, 9979, 9981, 9982, 9989, 9990, 9994, 9996
    .word 10024, 10025, 10060, 10061, 10062, 10063, 10067, 10070
    .word 10071, 10072, 10133, 10136, 10160, 10161, 10175, 10176
    .word 11035, 11037, 11088, 11089, 11093, 11094, 11904, 11930
    .word 11931, 12020, 12032, 12246, 12272, 12330, 12334, 12351
    .word 12353, 12439, 12443, 12544, 12549, 12592, 12593, 12687
    .word 12688, 12772, 12783, 12831, 12832, 42125, 42128, 42183
    .word 43360, 43389, 44032, 55204, 63744, 64110, 64112, 64218
    .word 65040, 65050, 65072, 65107, 65108, 65127, 65128, 65132
    .word 65281, 65377, 65504, 65511, 94176, 94180, 94192, 94194
    .word 94208, 100344, 100352, 101590, 101632, 101641, 110576, 110580
    .word 110581, 110588, 110589, 110591, 110592, 110883, 110898, 110899
    .word 110928, 110931, 110933, 110934, 110948, 110952, 110960, 111356
    .word 126980, 126981, 127183, 127184, 127374, 127375, 127377, 127387
    .word 127488, 127491, 127504, 127548, 127552, 127561, 127568, 127570
    .word 127584, 127590, 127744, 127777, 127789, 127798, 127799, 127869
    .word 127870, 127892, 127904, 127947, 127951, 127956, 127968, 127985
    .word 127988, 127989, 127992, 128063, 128064, 128065, 128066, 128253
    .word 128255, 128318, 128331, 128335, 128336, 128360, 128378, 128379
    .word 128405, 128407, 128420, 128421, 128507, 128592, 128640, 128710
    .word 128716, 128717, 128720, 128723, 128725, 128728, 128732, 128736
    .word 128747, 128749, 128756, 128765, 128992, 129004, 129008, 129009
    .word 129292, 129339, 129340, 129350, 129351, 129536, 129648, 129661
    .word 129664, 129673, 129680, 129726, 129727, 129734, 129742, 129756
    .word 129760, 129769, 129776, 129785, 131072, 173792, 173824, 177978
    .word 177984, 178206, 178208, 183970, 183984, 191457, 191472, 192094
    .word 194560, 195102, 196608, 201547, 201552, 205744
    .balign 4

__lasm_to_upper:
    .word 97, 122, 1, 4294967264, 181, 181, 1, 743
    .word 224, 246, 1, 4294967264, 248, 254, 1, 4294967264
    .word 255, 255, 1, 121, 257, 303, 2, 4294967295
    .word 305, 305, 1, 4294967064, 307, 311, 2, 4294967295
    .word 314, 328, 2, 4294967295, 331, 375, 2, 4294967295
    .word 378, 382, 2, 4294967295, 383, 383, 1, 4294966996
    .word 384, 384, 1, 195, 387, 389, 2, 4294967295
    .word 392, 392, 1, 4294967295, 396, 396, 1, 4294967295
    .word 402, 402, 1, 4294967295, 405, 405, 1, 97
    .word 409, 409, 1, 4294967295, 410, 410, 1, 163
    .word 414, 414, 1, 130, 417, 421, 2, 4294967295
    .word 424, 424, 1, 4294967295, 429, 429, 1, 4294967295
    .word 432, 432, 1, 4294967295, 436, 438, 2, 4294967295
    .word 441, 441, 1, 4294967295, 445, 445, 1, 4294967295
    .word 447, 447, 1, 56, 453, 453, 1, 4294967295
    .word 454, 454, 1, 4294967294, 456, 456, 1, 4294967295
    .word 457, 457, 1, 4294967294, 459, 459, 1, 4294967295
    .word 460, 460, 1, 4294967294, 462, 476, 2, 4294967295
    .word 477, 477, 1, 4294967217, 479, 495, 2, 4294967295
    .word 498, 498, 1, 4294967295, 499, 499, 1, 4294967294
    .word 501, 501, 1, 4294967295, 505, 543, 2, 4294967295
    .word 547, 563, 2, 4294967295, 572, 572, 1, 4294967295
    .word 575, 576, 1, 10815, 578, 578, 1, 4294967295
    .word 583, 591, 2, 4294967295, 592, 592, 1, 10783
    .word 593, 593, 1, 10780, 594, 594, 1, 10782
    .word 595, 595, 1, 4294967086, 596, 596, 1, 4294967090
    .word 598, 599, 1, 4294967091, 601, 601, 1, 4294967094
    .word 603, 603, 1, 4294967093, 604, 604, 1, 42319
    .word 608, 608, 1, 4294967091, 609, 609, 1, 42315
    .word 611, 611, 1, 4294967089, 613, 613, 1, 42280
    .word 614, 614, 1, 42308, 616, 616, 1, 4294967087
    .word 617, 617, 1, 4294967085, 618, 618, 1, 42308
    .word 619, 619, 1, 10743, 620, 620, 1, 42305
    .word 623, 623, 1, 4294967085, 625, 625, 1, 10749
    .word 626, 626, 1, 4294967083, 629, 629, 1, 4294967082
    .word 637, 637, 1, 10727, 640, 640, 1, 4294967078
    .word 642, 642, 1, 42307, 643, 643, 1, 4294967078
    .word 647, 647, 1, 42282, 648, 648, 1, 4294967078
    .word 649, 649, 1, 4294967227, 650, 651, 1, 4294967079
    .word 652, 652, 1, 4294967225, 658, 658, 1, 4294967077
    .word 669, 669, 1, 42261, 670, 670, 1, 42258
    .word 837, 837, 1, 84, 881, 883, 2, 4294967295
    .word 887, 887, 1, 4294967295, 891, 893, 1, 130
    .word 940, 940, 1, 4294967258, 941, 943, 1, 4294967259
    .word 945, 961, 1, 4294967264, 962, 962, 1, 4294967265
    .word 963, 971, 1, 4294967264, 972, 972, 1, 4294967232
    .word 973, 974, 1, 4294967233, 976, 976, 1, 4294967234
    .word 977, 977, 1, 4294967239, 981, 981, 1, 4294967249
    .word 982, 982, 1, 4294967242, 983, 983, 1, 4294967288
    .word 985, 1007, 2, 4294967295, 1008, 1008, 1, 4294967210
    .word 1009, 1009, 1, 4294967216, 1010, 1010, 1, 7
    .word 1011, 1011, 1, 4294967180, 1013, 1013, 1, 4294967200
    .word 1016, 1016, 1, 4294967295, 1019, 1019, 1, 4294967295
    .word 1072, 1103, 1, 4294967264, 1104, 1119, 1, 4294967216
    .word 1121, 1153, 2, 4294967295, 1163, 1215, 2, 4294967295
    .word 1218, 1230, 2, 4294967295, 1231, 1231, 1, 4294967281
    .word 1233, 1327, 2, 4294967295, 1377, 1414, 1, 4294967248
    .word 4304, 4346, 1, 3008, 4349, 4351, 1, 3008
    .word 5112, 5117, 1, 4294967288, 7296, 7296, 1, 4294961042
    .word 7297, 7297, 1, 4294961043, 7298, 7298, 1, 4294961052
    .word 7299, 7300, 1, 4294961054, 7301, 7301, 1, 4294961053
    .word 7302, 7302, 1, 4294961060, 7303, 7303, 1, 4294961115
    .word 7304, 7304, 1, 35266, 7545, 7545, 1, 35332
    .word 7549, 7549, 1, 3814, 7566, 7566, 1, 35384
    .word 7681, 7829, 2, 4294967295, 7835, 7835, 1, 4294967237
    .word 7841, 7935, 2, 4294967295, 7936, 7943, 1, 8
    .word 7952, 7957, 1, 8, 7968, 7975, 1, 8
    .word 7984, 7991, 1, 8, 8000, 8005, 1, 8
    .word 8017, 8023, 2, 8, 8032, 8039, 1, 8
    .word 8048, 8049, 1, 74, 8050, 8053, 1, 86
    .word 8054, 8055, 1, 100, 8056, 8057, 1, 128
    .word 8058, 8059, 1, 112, 8060, 8061, 1, 126
    .word 8064, 8071, 1, 8, 8080, 8087, 1, 8
    .word 8096, 8103, 1, 8, 8112, 8113, 1, 8
    .word 8115, 8115, 1, 9, 8126, 8126, 1, 4294960091
    .word 8131, 8131, 1, 9, 8144, 8145, 1, 8
    .word 8160, 8161, 1, 8, 8165, 8165, 1, 7
    .word 8179, 8179, 1, 9, 8526, 8526, 1, 4294967268
    .word 8560, 8575, 1, 4294967280, 8580, 8580, 1, 4294967295
    .word 9424, 9449, 1, 4294967270, 11312, 11359, 1, 4294967248
    .word 11361, 11361, 1, 4294967295, 11365, 11365, 1, 4294956501
    .word 11366, 11366, 1, 4294956504, 11368, 11372, 2, 4294967295
    .word 11379, 11379, 1, 4294967295, 11382, 11382, 1, 4294967295
    .word 11393, 11491, 2, 4294967295, 11500, 11502, 2, 4294967295
    .word 11507, 11507, 1, 4294967295, 11520, 11557, 1, 4294960032
    .word 11559, 11559, 1, 4294960032, 11565, 11565, 1, 4294960032
    .word 42561, 42605, 2, 4294967295, 42625, 42651, 2, 4294967295
    .word 42787, 42799, 2, 4294967295, 42803, 42863, 2, 4294967295
    .word 42874, 42876, 2, 4294967295, 42879, 42887, 2, 4294967295
    .word 42892, 42892, 1, 4294967295, 42897, 42899, 2, 4294967295
    .word 42900, 42900, 1, 48, 42903, 42921, 2, 4294967295
    .word 42933, 42947, 2, 4294967295, 42952, 42954, 2, 4294967295
    .word 42961, 42961, 1, 4294967295, 42967, 42969, 2, 4294967295
    .word 42998, 42998, 1, 4294967295, 43859, 43859, 1, 4294966368
    .word 43888, 43967, 1, 4294928432, 65345, 65370, 1, 4294967264
    .word 66600, 66639, 1, 4294967256, 66776, 66811, 1, 4294967256
    .word 66967, 66977, 1, 4294967257, 66979, 66993, 1, 4294967257
    .word 66995, 67001, 1, 4294967257, 67003, 67004, 1, 4294967257
    .word 68800, 68850, 1, 4294967232, 71872, 71903, 1, 4294967264
    .word 93792, 93823, 1, 4294967264, 125218, 125251, 1, 4294967262
    .balign 4

__lasm_to_lower:
    .word 65, 90, 1, 32, 192, 214, 1, 32
    .word 216, 222, 1, 32, 256, 302, 2, 1
    .word 304, 304, 1, 4294967097, 306, 310, 2, 1
    .word 313, 327, 2, 1, 330, 374, 2, 1
    .word 376, 376, 1, 4294967175, 377, 381, 2, 1
    .word 385, 385, 1, 210, 386, 388, 2, 1
    .word 390, 390, 1, 206, 391, 391, 1, 1
    .word 393, 394, 1, 205, 395, 395, 1, 1
    .word 398, 398, 1, 79, 399, 399, 1, 202
    .word 400, 400, 1, 203, 401, 401, 1, 1
    .word 403, 403, 1, 205, 404, 404, 1, 207
    .word 406, 406, 1, 211, 407, 407, 1, 209
    .word 408, 408, 1, 1, 412, 412, 1, 211
    .word 413, 413, 1, 213, 415, 415, 1, 214
    .word 416, 420, 2, 1, 422, 422, 1, 218
    .word 423, 423, 1, 1, 425, 425, 1, 218
    .word 428, 428, 1, 1, 430, 430, 1, 218
    .word 431, 431, 1, 1, 433, 434, 1, 217
    .word 435, 437, 2, 1, 439, 439, 1, 219
    .word 440, 440, 1, 1, 444, 444, 1, 1
    .word 452, 452, 1, 2, 453, 453, 1, 1
    .word 455, 455, 1, 2, 456, 456, 1, 1
    .word 458, 458, 1, 2, 459, 475, 2, 1
    .word 478, 494, 2, 1, 497, 497, 1, 2
    .word 498, 500, 2, 1, 502, 502, 1, 4294967199
    .word 503, 503, 1, 4294967240, 504, 542, 2, 1
    .word 544, 544, 1, 4294967166, 546, 562, 2, 1
    .word 570, 570, 1, 10795, 571, 571, 1, 1
    .word 573, 573, 1, 4294967133, 574, 574, 1, 10792
    .word 577, 577, 1, 1, 579, 579, 1, 4294967101
    .word 580, 580, 1, 69, 581, 581, 1, 71
    .word 582, 590, 2, 1, 880, 882, 2, 1
    .word 886, 886, 1, 1, 895, 895, 1, 116
    .word 902, 902, 1, 38, 904, 906, 1, 37
    .word 908, 908, 1, 64, 910, 911, 1, 63
    .word 913, 929, 1, 32, 931, 939, 1, 32
    .word 975, 975, 1, 8, 984, 1006, 2, 1
    .word 1012, 1012, 1, 4294967236, 1015, 1015, 1, 1
    .word 1017, 1017, 1, 4294967289, 1018, 1018, 1, 1
    .word 1021, 1023, 1, 4294967166, 1024, 1039, 1, 80
    .word 1040, 1071, 1, 32, 1120, 1152, 2, 1
    .word 1162, 1214, 2, 1, 1216, 1216, 1, 15
    .word 1217, 1229, 2, 1, 1232, 1326, 2, 1
    .word 1329, 1366, 1, 48, 4256, 4293, 1, 7264
    .word 4295, 4295, 1, 7264, 4301, 4301, 1, 7264
    .word 5024, 5103, 1, 38864, 5104, 5109, 1, 8
    .word 7312, 7354, 1, 4294964288, 7357, 7359, 1, 4294964288
    .word 7680, 7828, 2, 1, 7838, 7838, 1, 4294959681
    .word 7840, 7934, 2, 1, 7944, 7951, 1, 4294967288
    .word 7960, 7965, 1, 4294967288, 7976, 7983, 1, 4294967288
    .word 7992, 7999, 1, 4294967288, 8008, 8013, 1, 4294967288
    .word 8025, 8031, 2, 4294967288, 8040, 8047, 1, 4294967288
    .word 8072, 8079, 1, 4294967288, 8088, 8095, 1, 4294967288
    .word 8104, 8111, 1, 4294967288, 8120, 8121, 1, 4294967288
    .word 8122, 8123, 1, 4294967222, 8124, 8124, 1, 4294967287
    .word 8136, 8139, 1, 4294967210, 8140, 8140, 1, 4294967287
    .word 8152, 8153, 1, 4294967288, 8154, 8155, 1, 4294967196
    .word 8168, 8169, 1, 4294967288, 8170, 8171, 1, 4294967184
    .word 8172, 8172, 1, 4294967289, 8184, 8185, 1, 4294967168
    .word 8186, 8187, 1, 4294967170, 8188, 8188, 1, 4294967287
    .word 8486, 8486, 1, 4294959779, 8490, 8490, 1, 4294958913
    .word 8491, 8491, 1, 4294959034, 8498, 8498, 1, 28
    .word 8544, 8559, 1, 16, 8579, 8579, 1, 1
    .word 9398, 9423, 1, 26, 11264, 11311, 1, 48
    .word 11360, 11360, 1, 1, 11362, 11362, 1, 4294956553
    .word 11363, 11363, 1, 4294963482, 11364, 11364, 1, 4294956569
    .word 11367, 11371, 2, 1, 11373, 11373, 1, 4294956516
    .word 11374, 11374, 1, 4294956547, 11375, 11375, 1, 4294956513
    .word 11376, 11376, 1, 4294956514, 11378, 11378, 1, 1
    .word 11381, 11381, 1, 1, 11390, 11391, 1, 4294956481
    .word 11392, 11490, 2, 1, 11499, 11501, 2, 1
    .word 11506, 11506, 1, 1, 42560, 42604, 2, 1
    .word 42624, 42650, 2, 1, 42786, 42798, 2, 1
    .word 42802, 42862, 2, 1, 42873, 42875, 2, 1
    .word 42877, 42877, 1, 4294931964, 42878, 42886, 2, 1
    .word 42891, 42891, 1, 1, 42893, 42893, 1, 4294925016
    .word 42896, 42898, 2, 1, 42902, 42920, 2, 1
    .word 42922, 42922, 1, 4294924988, 42923, 42923, 1, 4294924977
    .word 42924, 42924, 1, 4294924981, 42925, 42925, 1, 4294924991
    .word 42926, 42926, 1, 4294924988, 42928, 42928, 1, 4294925038
    .word 42929, 42929, 1, 4294925014, 42930, 42930, 1, 4294925035
    .word 42931, 42931, 1, 928, 42932, 42946, 2, 1
    .word 42948, 42948, 1, 4294967248, 42949, 42949, 1, 4294924989
    .word 42950, 42950, 1, 4294931912, 42951, 42953, 2, 1
    .word 42960, 42960, 1, 1, 42966, 42968, 2, 1
    .word 42997, 42997, 1, 1, 65313, 65338, 1, 32
    .word 66560, 66599, 1, 40, 66736, 66771, 1, 40
    .word 66928, 66938, 1, 39, 66940, 66954, 1, 39
    .word 66956, 66962, 1, 39, 66964, 66965, 1, 39
    .word 68736, 68786, 1, 64, 71840, 71871, 1, 32
    .word 93760, 93791, 1, 32, 125184, 125217, 1, 34
    .balign 4

__lasm_class_names:
    .asciz "alnum\000\000"
    .asciz "alpha\000\000"
    .asciz "blank\000\000"
    .asciz "cntrl\000\000"
    .asciz "digit\000\000"
    .asciz "graph\000\000"
    .asciz "lower\000\000"
    .asciz "print\000\000"
    .asciz "punct\000\000"
    .asciz "space\000\000"
    .asciz "upper\000\000"
    .asciz "xdigit\000"
    .balign 4

localeconv:
    lui a0, %hi(__lasm_conventions)
    addi a0, a0, %lo(__lasm_conventions)
    ret

setlocale:
    addi sp, sp, -48
    sw ra, 44(sp)
    sw s0, 40(sp)
    sw s1, 36(sp)
    sw s2, 32(sp)
    sw s3, 28(sp)
    sw s4, 24(sp)
    sw s5, 20(sp)
    sw s6, 16(sp)
    sw s7, 12(sp)
    sw s8, 8(sp)
    sw s9, 4(sp)
    sw s10, 0(sp)
    li a2, 12
    bgeu a2, a0, .l419_0
.l419_1:
    li s0, 0
    j .l419_2
.l419_0:
    mv s1, a1
    mv s0, a0
    beqz a1, .l419_3
    li a0, 6
    bne s0, a0, .l419_4
    lui a0, 2
    addi s2, a0, -65
    j .l419_5
.l419_3:
    lui a0, %hi(__lasm_locale)
    lw s3, %lo(__lasm_locale)(a0)
    j .l419_6
.l419_4:
    li a0, 1
    sll s2, a0, s0
.l419_5:
    lbu a0, 0(s1)
    beqz a0, .l419_7
.l419_8:
    lui a0, %hi(.l419_9)
    addi a1, a0, %lo(.l419_9)
    mv a0, s1
    call strcmp
    beqz a0, .l419_10
    lui a0, %hi(.l419_11)
    addi a1, a0, %lo(.l419_11)
    mv a0, s1
    call strcmp
    beqz a0, .l419_10
    lui a0, %hi(.l419_12)
    addi a1, a0, %lo(.l419_12)
    mv a0, s1
    call strcmp
    beqz a0, .l419_13
    lui a0, %hi(.l419_14)
    addi a1, a0, %lo(.l419_14)
    mv a0, s1
    call strcmp
    bnez a0, .l419_1
.l419_13:
    lui a0, %hi(__lasm_locale)
    lw a0, %lo(__lasm_locale)(a0)
    or s3, a0, s2
    j .l419_15
.l419_10:
    lui a0, %hi(__lasm_locale)
    lw a0, %lo(__lasm_locale)(a0)
    not a1, s2
    and s3, a0, a1
.l419_15:
    lui a0, %hi(__lasm_locale)
    sw s3, %lo(__lasm_locale)(a0)
    andi a0, s3, 1
    lui a1, %hi(__lasm_utf8)
    sw a0, %lo(__lasm_utf8)(a1)
.l419_6:
    li a0, 6
    bne s0, a0, .l419_16
    beqz s3, .l419_17
    lui a0, 2
    addi a0, a0, -65
    bne s3, a0, .l419_18
.l419_17:
    bnez s3, .l419_19
.l419_20:
    lui a0, %hi(.l419_9)
    addi s0, a0, %lo(.l419_9)
    j .l419_2
.l419_16:
    srl a0, s3, s0
    andi a0, a0, 1
    beqz a0, .l419_20
.l419_19:
    lui a0, %hi(.l419_12)
    addi s0, a0, %lo(.l419_12)
    j .l419_2
.l419_7:
    lui a0, %hi(.l419_21)
    addi a0, a0, %lo(.l419_21)
    call getenv
    beqz a0, .l419_22
    mv s1, a0
    lbu a0, 0(a0)
    bnez a0, .l419_8
.l419_22:
    li a0, 18
    mul a0, s0, a0
    lui a1, %hi(__lasm_kinds)
    addi a1, a1, %lo(__lasm_kinds)
    add a0, a1, a0
    call getenv
    beqz a0, .l419_23
    mv s1, a0
    lbu a0, 0(a0)
    bnez a0, .l419_8
.l419_23:
    lui a0, %hi(.l419_24)
    addi a0, a0, %lo(.l419_24)
    call getenv
    mv s1, a0
    lui a0, %hi(.l419_12)
    beqz s1, .l419_25
    lbu a1, 0(s1)
    bnez a1, .l419_8
.l419_25:
    addi s1, a0, %lo(.l419_12)
    j .l419_8
.l419_18:
    li s4, 0
    lui a0, %hi(__lasm_locale_name)
    addi s0, a0, %lo(__lasm_locale_name)
    lui a0, %hi(__lasm_kinds)
    addi s1, a0, %lo(__lasm_kinds)
    li s5, 61
    lui a0, %hi(.l419_12)
    addi s6, a0, %lo(.l419_12)
    lui a0, %hi(.l419_9)
    addi s7, a0, %lo(.l419_9)
    li s8, 13
    li s9, 6
    li s10, 59
    mv s2, s0
.l419_26:
    beqz s4, .l419_27
    beq s4, s9, .l419_28
    addi a0, s2, 1
    sb s10, 0(s2)
    mv s2, a0
.l419_27:
    mv a0, s2
    mv a1, s1
    call strcpy
    call strlen
    add a0, s2, a0
    srl a1, s3, s4
    andi a2, a1, 1
    sb s5, 0(a0)
    mv a1, s7
    beqz a2, .l419_29
    mv a1, s6
.l419_29:
    addi s2, a0, 1
    mv a0, s2
    call strcpy
    call strlen
    add s2, s2, a0
.l419_28:
    addi s4, s4, 1
    addi s1, s1, 18
    bne s4, s8, .l419_26
.l419_2:
    mv a0, s0
    lw ra, 44(sp)
    lw s0, 40(sp)
    lw s1, 36(sp)
    lw s2, 32(sp)
    lw s3, 28(sp)
    lw s4, 24(sp)
    lw s5, 20(sp)
    lw s6, 16(sp)
    lw s7, 12(sp)
    lw s8, 8(sp)
    lw s9, 4(sp)
    lw s10, 0(sp)
    addi sp, sp, 48
    ret
    .section .rodata
.l419_9:
    .asciz "C"
.l419_11:
    .asciz "POSIX"
.l419_12:
    .asciz "C.UTF-8"
.l419_14:
    .asciz "C.utf8"
.l419_21:
    .asciz "LC_ALL"
.l419_24:
    .asciz "LANG"
    .balign 4

strcoll:
    tail strcmp

__lasm_conventions:
    .word .l421_0, .l421_1, .l421_1, .l421_1, .l421_1, .l421_1, .l421_1, .l421_1
    .word .l421_1, .l421_1
    .zero 14,127
    .zero 2
    .section .rodata
.l421_0:
    .asciz "."
.l421_1:
    .zero 1
    .balign 4

__lasm_kinds:
    .asciz "LC_CTYPE\000\000\000\000\000\000\000\000\000"
    .asciz "LC_NUMERIC\000\000\000\000\000\000\000"
    .asciz "LC_TIME\000\000\000\000\000\000\000\000\000\000"
    .asciz "LC_COLLATE\000\000\000\000\000\000\000"
    .asciz "LC_MONETARY\000\000\000\000\000\000"
    .asciz "LC_MESSAGES\000\000\000\000\000\000"
    .asciz "LC_ALL\000\000\000\000\000\000\000\000\000\000\000"
    .asciz "LC_PAPER\000\000\000\000\000\000\000\000\000"
    .asciz "LC_NAME\000\000\000\000\000\000\000\000\000\000"
    .asciz "LC_ADDRESS\000\000\000\000\000\000\000"
    .asciz "LC_TELEPHONE\000\000\000\000\000"
    .asciz "LC_MEASUREMENT\000\000\000"
    .asciz "LC_IDENTIFICATION"
    .balign 4

__lasm_locale:
    .word 0
    .balign 4

__lasm_utf8:
    .word 0
    .balign 4

__lasm_locale_name:
    .zero 256
    .balign 4

clock_gettime:
    li a7, 403
    li a2, 0
    ecall
    bgez a0, .l426_0
    neg a1, a0
    lui a2, %hi(__lasm_errno)
    sw a1, %lo(__lasm_errno)(a2)
.l426_0:
    srai a0, a0, 31
    ret

gettimeofday:
    addi sp, sp, -16
    mv a3, a0
    li a7, 403
    mv a1, sp
    li a2, 0
    li a0, 0
    ecall
    bgez a0, .l427_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
.l427_0:
    lw a0, 4(sp)
    lw a1, 0(sp)
    sw a0, 4(a3)
    lw a0, 8(sp)
    sw a1, 0(a3)
    lui a1, 67109
    addi a1, a1, -557
    mulhu a0, a0, a1
    srli a0, a0, 6
    sw a0, 8(a3)
    li a0, 0
    addi sp, sp, 16
    ret

time:
    addi sp, sp, -16
    mv a3, a0
    li a7, 403
    mv a1, sp
    li a2, 0
    li a0, 0
    ecall
    bgez a0, .l428_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
.l428_0:
    lw a1, 4(sp)
    lw a0, 0(sp)
    beqz a3, .l428_1
    sw a0, 0(a3)
    sw a1, 4(a3)
.l428_1:
    addi sp, sp, 16
    ret

clock:
    addi sp, sp, -16
    li a7, 403
    mv a1, sp
    li a0, 2
    li a2, 0
    ecall
    bgez a0, .l429_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
.l429_0:
    lw a0, 0(sp)
    lui a1, 244
    addi a1, a1, 576
    lw a2, 8(sp)
    mul a0, a0, a1
    lui a1, 67109
    addi a1, a1, -557
    mulhu a1, a2, a1
    srli a1, a1, 6
    add a0, a0, a1
    addi sp, sp, 16
    ret

timespec_get:
    li a3, 1
    bne a1, a3, .l430_0
    li a7, 403
    mv a1, a0
    li a2, 0
    li a0, 0
    ecall
    bgez a0, .l430_1
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    j .l430_1
.l430_0:
    li a3, 0
.l430_1:
    mv a0, a3
    ret

difftime:
    addi sp, sp, -16
    sw ra, 12(sp)
    sltu a4, a0, a2
    sub a1, a1, a3
    sub a1, a1, a4
    sub a0, a0, a2
    call __floatdidf
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

__lasm_split:
    addi sp, sp, -48
    sw ra, 44(sp)
    sw s0, 40(sp)
    sw s1, 36(sp)
    sw s2, 32(sp)
    sw s3, 28(sp)
    sw s4, 24(sp)
    sw s5, 20(sp)
    sw s6, 16(sp)
    sw s7, 12(sp)
    mv s0, a2
    mv s1, a0
    lui a0, 21
    addi a2, a0, 384
    mv a0, s1
    li a3, 0
    call __divdi3
    lui a2, 1048555
    addi a2, a2, -384
    mul s2, a0, a2
    add s2, s2, s1
    srai s3, s2, 31
    add a1, s3, a1
    add s4, s3, a0
    sltu s5, s4, s3
    add s5, a1, s5
    lui a0, 176
    li a1, -1
    addi s1, a0, -1428
    beq s5, a1, .l432_0
    slti a0, s5, 0
    xori a0, a0, 1
    j .l432_1
.l432_0:
    lui a0, 1048400
    addi a0, a0, 1427
    sltu a0, a0, s4
.l432_1:
    add s1, s4, s1
    bnez a0, .l432_2
    lui a0, 140
    addi a0, a0, -68
    add a0, s4, a0
    sltu a1, a0, s4
    add a1, s5, a1
    j .l432_3
.l432_2:
    sltu a1, s1, s4
    add a1, s5, a1
    mv a0, s1
.l432_3:
    lui a2, 36
    addi a2, a2, -1359
    li a3, 0
    call __divdi3
    lui a2, 1048540
    addi a2, a2, 1359
    mul a2, a0, a2
    add a2, a2, s1
    lui a3, 313136
    addi a3, a3, 1615
    mulh a4, a2, a3
    sub a4, a4, a2
    srli a5, a4, 31
    srai a4, a4, 10
    add a4, a4, a5
    add a4, a4, a2
    lui a5, 940744
    addi a5, a5, 507
    mulh a5, a2, a5
    add a5, a5, a2
    srli a6, a5, 31
    srai a5, a5, 15
    add a5, a5, a6
    lui a6, 107832
    addi a6, a6, -507
    mulh a6, a2, a6
    sub a6, a6, a2
    srli a7, a6, 31
    srai a6, a6, 17
    add a6, a6, a7
    add a5, a5, a6
    add a4, a4, a5
    lui a5, 735440
    addi a5, a5, -1615
    mulh a5, a4, a5
    add a5, a5, a4
    srli s1, a5, 31
    srai a5, a5, 8
    add s1, a5, s1
    li a5, -365
    mul s6, s1, a5
    mulh a3, a4, a3
    sub a3, a3, a4
    srli a5, a3, 31
    srai a3, a3, 10
    add a3, a3, a5
    lui a5, 29418
    addi a5, a5, -1703
    mulh a4, a4, a5
    srli a5, a4, 31
    srai a4, a4, 10
    add a4, a4, a5
    add a2, a2, a4
    add a2, a3, a2
    add s6, a2, s6
    li a2, 400
    mul a1, a1, a2
    mulhu a3, a0, a2
    add a1, a3, a1
    mul a0, a0, a2
    srai a2, s1, 31
    slti a3, s6, 306
    xori a3, a3, 1
    add a4, a0, s1
    sltu a0, a4, a0
    add a1, a1, a2
    add a0, a1, a0
    add a3, a4, a3
    sltu a1, a3, a4
    add a0, a0, a1
    addi s7, a3, -1900
    sltu a1, s7, a3
    add a0, a0, a1
    addi a0, a0, -1
    srai a1, s7, 31
    bne a0, a1, .l432_4
    addi a0, s4, 4
    sltu a1, a0, s4
    add a1, s5, a1
    li a2, 7
    li a3, 0
    call __moddi3
    lui a1, 21
    addi a1, a1, 384
    and a1, s3, a1
    add s2, s2, a1
    slli a1, s6, 2
    add a1, a1, s6
    addi a1, a1, 2
    lui a2, 877240
    addi a2, a2, 215
    mulh a2, a1, a2
    add a1, a2, a1
    srli a2, a1, 31
    srai a1, a1, 7
    add a1, a1, a2
    lui a2, 559241
    addi a2, a2, -1911
    mulh a3, s2, a2
    add a3, a3, s2
    srli a4, a3, 31
    srai a3, a3, 5
    add a3, a3, a4
    li a4, 60
    mul a5, a3, a4
    sub a5, s2, a5
    sw a5, 0(s0)
    mulh a2, a3, a2
    add a2, a2, a3
    srli a5, a2, 31
    srai a2, a2, 5
    add a2, a2, a5
    mul a2, a2, a4
    sub a3, a3, a2
    sw a3, 4(s0)
    lui a2, 596523
    addi a2, a2, 965
    mulh a2, s2, a2
    add a2, a2, s2
    srli a3, a2, 31
    srai a2, a2, 11
    add a2, a2, a3
    sw a2, 8(s0)
    li a2, 153
    mul a2, a1, a2
    addi a2, a2, 2
    lui a3, 629146
    addi a3, a3, -1639
    mulh a2, a2, a3
    srli a3, a2, 31
    srai a2, a2, 1
    add a2, a2, a3
    add a2, s6, a2
    addi a2, a2, 1
    sw a2, 12(s0)
    li a3, 306
    li a2, 2
    blt s6, a3, .l432_5
    li a2, -10
.l432_5:
    add a1, a1, a2
    sw a1, 16(s0)
    sw s7, 20(s0)
    srai a1, a0, 31
    andi a1, a1, 7
    add a0, a0, a1
    li a1, 305
    sw a0, 24(s0)
    blt a1, s6, .l432_6
    andi a1, s1, 3
    addi a0, s6, 59
    beqz a1, .l432_7
    li a1, 0
    j .l432_8
.l432_4:
    li s0, 0
    lui a0, %hi(__lasm_errno)
    li a1, 75
    sw a1, %lo(__lasm_errno)(a0)
    j .l432_9
.l432_6:
    addi a0, s6, -306
    j .l432_10
.l432_7:
    lui a1, 796918
    addi a1, a1, -983
    mul a1, s1, a1
    lui a2, 20972
    addi a2, a2, -1968
    add a1, a1, a2
    slli a2, a1, 30
    srli a1, a1, 2
    or a1, a1, a2
    lui a2, 10486
    addi a2, a2, -984
    sltu a1, a2, a1
    andi s1, s1, 12
    seqz a2, s1
    or a1, a1, a2
.l432_8:
    add a0, a0, a1
.l432_10:
    sw a0, 28(s0)
    sw zero, 32(s0)
.l432_9:
    mv a0, s0
    lw ra, 44(sp)
    lw s0, 40(sp)
    lw s1, 36(sp)
    lw s2, 32(sp)
    lw s3, 28(sp)
    lw s4, 24(sp)
    lw s5, 20(sp)
    lw s6, 16(sp)
    lw s7, 12(sp)
    addi sp, sp, 48
    ret

__lasm_zone_time:
    lw a3, 0(a0)
    lbu a2, 0(a3)
    li a1, 45
    beq a2, a1, .l433_0
    li a1, 43
    bne a2, a1, .l433_1
.l433_0:
    addi a3, a3, 1
    sw a3, 0(a0)
.l433_1:
    addi sp, sp, -16
    sw s0, 12(sp)
    sw s1, 8(sp)
    sw s2, 4(sp)
    li a4, 0
    lui a1, 1
    addi a5, a1, -496
    li a6, -10
    li a7, 10
    li t0, 9
    li t1, 1
    li t2, 58
    lui a1, 559241
    addi t3, a1, -1911
    li t4, 118
    mv t5, a5
.l433_2:
    li t6, 167
    beq t5, a5, .l433_3
    li t6, 59
.l433_3:
    lbu a1, 0(a3)
    addi s0, a1, -58
    lui a1, 262144
    bltu s0, a6, .l433_4
    li s0, 0
    addi a3, a3, 1
.l433_5:
    sw a3, 0(a0)
    lbu s2, -1(a3)
    lbu s1, 0(a3)
    mul s0, s0, a7
    add s0, s0, s2
    addi s0, s0, -48
    addi s2, s1, -48
    addi a3, a3, 1
    bltu t0, s2, .l433_6
    bge t6, s0, .l433_5
.l433_6:
    bltu t6, s0, .l433_4
    mul a1, s0, t5
    add a4, a1, a4
    beq t5, t1, .l433_7
    bne s1, t2, .l433_7
    mulh a1, t5, t3
    add a1, a1, t5
    srli t6, a1, 31
    srai a1, a1, 5
    addi s0, t5, 59
    add t5, a1, t6
    sw a3, 0(a0)
    bltu t4, s0, .l433_2
.l433_7:
    li a0, 45
    bne a2, a0, .l433_8
    neg a4, a4
.l433_8:
    mv a1, a4
.l433_4:
    mv a0, a1
    lw s0, 12(sp)
    lw s1, 8(sp)
    lw s2, 4(sp)
    addi sp, sp, 16
    ret

__lasm_zone_read:
    addi sp, sp, -32
    sw ra, 28(sp)
    sw s0, 24(sp)
    sw s1, 20(sp)
    mv s0, a1
    sw zero, 40(a1)
    sw zero, 36(a1)
    sw zero, 32(a1)
    lbu a1, 0(a0)
    li a2, 58
    bne a1, a2, .l434_0
    lbu a1, 1(a0)
    addi a0, a0, 1
.l434_0:
    bnez a1, .l434_1
    lui a0, %hi(.l434_2)
    addi a0, a0, %lo(.l434_2)
.l434_1:
    sb zero, 16(s0)
    sb zero, 0(s0)
    lbu a2, 0(a0)
    li a1, 0
    sw a0, 8(sp)
    addi s1, s0, 16
    addi a3, a2, -60
    seqz a3, a3
    add a0, a0, a3
    li a3, 26
    li a4, 14
    li a5, 60
    li a6, 10
    li a7, 45
    li t0, 43
.l434_3:
    lbu t1, 0(a0)
    andi t2, t1, 255
    ori t3, t2, 32
    addi t3, t3, -97
    bltu t3, a3, .l434_4
    bne a2, a5, .l434_5
    addi t3, t2, -48
    bltu t3, a6, .l434_4
    beq t2, a7, .l434_4
    bne t2, t0, .l434_6
.l434_4:
    blt a4, a1, .l434_7
    add t2, s0, a1
    addi a1, a1, 1
    sb t1, 0(t2)
.l434_7:
    addi a0, a0, 1
    j .l434_3
.l434_5:
    li a2, 2
    blt a2, a1, .l434_8
.l434_9:
    sb zero, 0(s0)
    j .l434_10
.l434_6:
    li a2, 3
    blt a1, a2, .l434_9
    li a2, 62
    bne t2, a2, .l434_9
    addi a0, a0, 1
.l434_8:
    add a1, s0, a1
    sb zero, 0(a1)
    sw a0, 8(sp)
    addi a0, sp, 8
    call __lasm_zone_time
    lui a1, 262144
    beq a0, a1, .l434_10
    lw a3, 8(sp)
    neg a0, a0
    sw a0, 36(s0)
    sw a0, 32(s0)
    lbu a2, 0(a3)
    li a1, 0
    addi a0, a2, -60
    seqz a0, a0
    add a0, a3, a0
    li a3, 26
    li a4, 14
    li a5, 60
    li a6, 10
    li a7, 45
    li t0, 43
.l434_11:
    lbu t1, 0(a0)
    andi t2, t1, 255
    ori t3, t2, 32
    addi t3, t3, -97
    bltu t3, a3, .l434_12
    bne a2, a5, .l434_13
    addi t3, t2, -48
    bltu t3, a6, .l434_12
    beq t2, a7, .l434_12
    bne t2, t0, .l434_14
.l434_12:
    blt a4, a1, .l434_15
    add t2, s1, a1
    addi a1, a1, 1
    sb t1, 0(t2)
.l434_15:
    addi a0, a0, 1
    j .l434_11
.l434_13:
    li a2, 2
    blt a2, a1, .l434_16
.l434_17:
    sb zero, 16(s0)
    addi a0, s0, 32
.l434_18:
    lbu a1, -16(s1)
    sb a1, 0(s1)
    addi s1, s1, 1
    bne s1, a0, .l434_18
    j .l434_10
.l434_14:
    li a2, 3
    blt a1, a2, .l434_17
    li a2, 62
    bne t2, a2, .l434_17
    addi a0, a0, 1
.l434_16:
    add a1, s1, a1
    sb zero, 0(a1)
    lw a1, 32(s0)
    sw a0, 8(sp)
    addi a1, a1, 2047
    addi a1, a1, 1553
    sw a1, 36(s0)
    lbu a0, 0(a0)
    beqz a0, .l434_19
    li a1, 44
    beq a0, a1, .l434_19
    addi a0, sp, 8
    call __lasm_zone_time
    lui a1, 262144
    beq a0, a1, .l434_19
    neg a0, a0
    sw a0, 36(s0)
.l434_19:
    lw a3, 8(sp)
    li s1, 1
    sw s1, 40(s0)
    lbu a0, 0(a3)
    beqz a0, .l434_20
    li a1, 44
    bne a0, a1, .l434_20
    sb zero, 44(s0)
    lui a0, 2
    addi a0, a0, -992
    sw a0, 52(s0)
    lbu a1, 1(a3)
    li a0, 74
    beq a1, a0, .l434_21
    li a0, 77
    bne a1, a0, .l434_22
    sb a0, 44(s0)
    lbu a0, 2(a3)
    addi a3, a3, 2
    addi a2, a0, -58
    li a4, -10
    li a1, -1
    bltu a2, a4, .l434_23
    li a5, 0
    li a1, 10
    li a2, 9
    li a4, 13
.l434_24:
    mul a5, a5, a1
    add a5, a5, a0
    lbu a0, 1(a3)
    addi a3, a3, 1
    addi a6, a0, -48
    addi a5, a5, -48
    bltu a2, a6, .l434_25
    blt a5, a4, .l434_24
.l434_25:
    slti a0, a5, 13
    addi a0, a0, -1
    or a1, a0, a5
.l434_23:
    sh a1, 46(s0)
    lbu a0, 0(a3)
    addi a3, a3, 1
    li a2, 46
    sw a3, 16(sp)
    bne a0, a2, .l434_20
    lbu a0, 0(a3)
    addi a4, a0, -58
    li a5, -10
    li a2, -1
    bltu a4, a5, .l434_26
    li a6, 0
    li a2, 10
    li a4, 9
    li a5, 6
.l434_27:
    mul a6, a6, a2
    add a6, a6, a0
    lbu a0, 1(a3)
    addi a3, a3, 1
    addi a7, a0, -48
    addi a6, a6, -48
    bltu a4, a7, .l434_28
    blt a6, a5, .l434_27
.l434_28:
    slti a0, a6, 6
    addi a0, a0, -1
    or a2, a0, a6
.l434_26:
    sh a2, 48(s0)
    addi a0, a3, 1
    sw a0, 16(sp)
    lbu a3, 0(a3)
    li a4, 46
    bne a3, a4, .l434_20
    lbu a4, 0(a0)
    addi a5, a4, -58
    li a6, -10
    li a3, -1
    bltu a5, a6, .l434_29
    li a6, 0
    li a3, 10
    li a5, 9
    li a7, 7
.l434_30:
    mul a6, a6, a3
    add a6, a6, a4
    lbu a4, 1(a0)
    addi a0, a0, 1
    addi t0, a4, -48
    addi a6, a6, -48
    bltu a5, t0, .l434_31
    blt a6, a7, .l434_30
.l434_31:
    sw a0, 16(sp)
    slti a3, a6, 7
    addi a3, a3, -1
    or a3, a3, a6
.l434_29:
    slli a1, a1, 16
    srai a1, a1, 16
    sh a3, 50(s0)
    blez a1, .l434_20
    slli a2, a2, 16
    srai a2, a2, 16
    bgtz a2, .l434_32
    j .l434_20
.l434_21:
    sb a0, 44(s0)
    lbu a1, 2(a3)
    addi a0, a3, 2
    li a2, 1
    j .l434_33
.l434_22:
    li a2, 0
    addi a0, a3, 1
.l434_33:
    addi a3, a1, -58
    li a4, -10
    bgeu a3, a4, .l434_34
    li a0, -1
    sh a0, 50(s0)
    j .l434_20
.l434_34:
    li a5, 0
    li a3, 10
    li a4, 9
    li a6, 366
.l434_35:
    mul a5, a5, a3
    add a5, a5, a1
    lbu a1, 1(a0)
    addi a0, a0, 1
    addi a7, a1, -48
    addi a5, a5, -48
    bltu a4, a7, .l434_36
    blt a5, a6, .l434_35
.l434_36:
    sw a0, 16(sp)
    slti a1, a5, 366
    addi a1, a1, -1
    or a3, a1, a5
    slli a1, a3, 16
    srli a1, a1, 16
    seqz a1, a1
    and a1, a2, a1
    sh a3, 50(s0)
    bnez a1, .l434_20
.l434_32:
    slli a3, a3, 16
    bltz a3, .l434_20
    lbu a1, 0(a0)
    li a2, 47
    bne a1, a2, .l434_37
    addi a0, a0, 1
    sw a0, 16(sp)
    addi a0, sp, 16
    call __lasm_zone_time
    lui a1, 262144
    sw a0, 52(s0)
    beq a0, a1, .l434_20
    lw a0, 16(sp)
.l434_37:
    sw a0, 8(sp)
    addi a1, a0, 1
    sw a1, 12(sp)
    lbu a2, 0(a0)
    li a3, 44
    bne a2, a3, .l434_20
    sb zero, 56(s0)
    lui a2, 2
    addi a2, a2, -992
    sw a2, 64(s0)
    lbu a3, 0(a1)
    li a2, 74
    beq a3, a2, .l434_38
    li a4, 77
    li a2, 0
    bne a3, a4, .l434_39
    addi a1, a0, 2
    sw a1, 12(sp)
    sb a4, 56(s0)
    lbu a0, 2(a0)
    addi a2, a0, -58
    li a3, -10
    bgeu a2, a3, .l434_40
    lui a0, 16
    addi a0, a0, -1
    j .l434_41
.l434_38:
    addi a1, a0, 2
    sw a1, 12(sp)
    sb a2, 56(s0)
    lbu a3, 2(a0)
    li a2, 1
.l434_39:
    addi a0, a3, -58
    li a4, -10
    bgeu a0, a4, .l434_42
    li a0, -1
    sh a0, 62(s0)
    j .l434_20
.l434_42:
    li a5, 0
    li a0, 10
    li a4, 9
    li a6, 366
.l434_43:
    mul a5, a5, a0
    add a5, a5, a3
    lbu a3, 1(a1)
    addi a1, a1, 1
    addi a7, a3, -48
    addi a5, a5, -48
    bltu a4, a7, .l434_44
    blt a5, a6, .l434_43
.l434_44:
    sw a1, 12(sp)
    slti a0, a5, 366
    addi a0, a0, -1
    or a3, a0, a5
    slli a0, a3, 16
    srli a0, a0, 16
    seqz a0, a0
    and a0, a2, a0
    sh a3, 62(s0)
    bnez a0, .l434_20
.l434_45:
    slli a3, a3, 16
    bltz a3, .l434_20
    lbu a0, 0(a1)
    li a2, 47
    bne a0, a2, .l434_10
    addi a1, a1, 1
    sw a1, 12(sp)
    addi a0, sp, 12
    call __lasm_zone_time
    lui a1, 262144
    sw a0, 64(s0)
    beq a0, a1, .l434_20
    j .l434_10
.l434_40:
    li a5, 0
    li a2, 10
    li a3, 9
    li a4, 13
.l434_46:
    mul a5, a5, a2
    add a5, a5, a0
    lbu a0, 1(a1)
    addi a1, a1, 1
    addi a6, a0, -48
    addi a5, a5, -48
    bltu a3, a6, .l434_47
    blt a5, a4, .l434_46
.l434_47:
    slti a0, a5, 13
    addi a0, a0, -1
    or a0, a0, a5
.l434_41:
    sh a0, 58(s0)
    addi a3, a1, 1
    sw a3, 12(sp)
    lbu a1, 0(a1)
    li a2, 46
    bne a1, a2, .l434_20
    lbu a1, 0(a3)
    addi a2, a1, -58
    li a4, -10
    bgeu a2, a4, .l434_48
    lui a2, 16
    addi a2, a2, -1
    j .l434_49
.l434_48:
    li a6, 0
    li a2, 10
    li a4, 9
    li a5, 6
.l434_50:
    mul a6, a6, a2
    add a6, a6, a1
    lbu a1, 1(a3)
    addi a3, a3, 1
    addi a7, a1, -48
    addi a6, a6, -48
    bltu a4, a7, .l434_51
    blt a6, a5, .l434_50
.l434_51:
    slti a1, a6, 6
    addi a1, a1, -1
    or a2, a1, a6
.l434_49:
    sh a2, 60(s0)
    addi a1, a3, 1
    sw a1, 12(sp)
    lbu a3, 0(a3)
    li a4, 46
    bne a3, a4, .l434_20
    lbu a3, 0(a1)
    addi a4, a3, -58
    li a5, -10
    bgeu a4, a5, .l434_52
    lui a3, 16
    addi a3, a3, -1
    j .l434_53
.l434_52:
    li a6, 0
    li a4, 10
    li a5, 9
    li a7, 7
.l434_54:
    mul a6, a6, a4
    add a6, a6, a3
    lbu a3, 1(a1)
    addi a1, a1, 1
    addi t0, a3, -48
    addi a6, a6, -48
    bltu a5, t0, .l434_55
    blt a6, a7, .l434_54
.l434_55:
    sw a1, 12(sp)
    slti a3, a6, 7
    addi a3, a3, -1
    or a3, a3, a6
.l434_53:
    slli a0, a0, 16
    srai a0, a0, 16
    sh a3, 62(s0)
    blez a0, .l434_20
    slli a2, a2, 16
    srai a2, a2, 16
    bgtz a2, .l434_45
.l434_20:
    li a0, 2
    sw a0, 48(s0)
    lui a0, 2
    addi a0, a0, -992
    sw a0, 52(s0)
    lui a1, 48
    addi a1, a1, 77
    sw a1, 44(s0)
    sw s1, 60(s0)
    lui a1, 176
    addi a1, a1, 77
    sw a1, 56(s0)
    sw a0, 64(s0)
.l434_10:
    lw ra, 28(sp)
    lw s0, 24(sp)
    lw s1, 20(sp)
    addi sp, sp, 32
    ret
    .section .rodata
.l434_2:
    .asciz "UTC0"
    .balign 4

tzset:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    lui a0, %hi(.l435_0)
    addi a0, a0, %lo(.l435_0)
    call getenv
    bnez a0, .l435_1
    lui a0, %hi(.l435_2)
    addi a0, a0, %lo(.l435_2)
.l435_1:
    lui a1, %hi(__lasm_zone_text)
    addi a1, a1, %lo(__lasm_zone_text)
    li a2, 63
    mv a3, a0
.l435_3:
    lbu a4, 0(a1)
    lbu a5, 0(a3)
    bne a4, a5, .l435_4
    beqz a5, .l435_4
    addi a2, a2, -1
    addi a3, a3, 1
    addi a1, a1, 1
    bnez a2, .l435_3
    lui a1, %hi(__lasm_zone_text+63)
    lbu a4, %lo(__lasm_zone_text+63)(a1)
    lbu a5, 63(a0)
.l435_4:
    beq a4, a5, .l435_5
    li a1, 0
    lui a2, %hi(__lasm_zone_text)
    addi a2, a2, %lo(__lasm_zone_text)
.l435_6:
    add a3, a0, a1
    lbu a4, 0(a3)
    beqz a4, .l435_7
    add a5, a2, a1
    addi a1, a1, 1
    li a3, 63
    sb a4, 0(a5)
    bne a1, a3, .l435_6
    j .l435_8
.l435_7:
    mv a3, a1
.l435_8:
    lui a1, %hi(__lasm_zone_text)
    addi a1, a1, %lo(__lasm_zone_text)
    add a1, a1, a3
    sb zero, 0(a1)
    lui a1, %hi(__lasm_zone)
    addi s0, a1, %lo(__lasm_zone)
    mv a1, s0
    call __lasm_zone_read
    lw a0, 32(s0)
    lw a1, 36(s0)
    neg a2, a0
    lui a3, %hi(timezone)
    sw a2, %lo(timezone)(a3)
    xor a0, a0, a1
    snez a0, a0
    lui a1, %hi(daylight)
    sw a0, %lo(daylight)(a1)
.l435_5:
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    ret
    .section .rodata
.l435_0:
    .asciz "TZ"
.l435_2:
    .zero 1
    .balign 4

__lasm_local:
    addi sp, sp, -64
    sw ra, 60(sp)
    sw s0, 56(sp)
    sw s1, 52(sp)
    sw s2, 48(sp)
    sw s3, 44(sp)
    sw s4, 40(sp)
    sw s5, 36(sp)
    sw s6, 32(sp)
    sw s7, 28(sp)
    sw s8, 24(sp)
    sw s9, 20(sp)
    sw s10, 16(sp)
    sw s11, 12(sp)
    mv s0, a2
    mv s1, a1
    mv s2, a0
    call __lasm_split
    beqz a0, .l436_0
    lui a0, %hi(__lasm_zone)
    addi t1, a0, %lo(__lasm_zone)
    lw a0, 40(t1)
    beqz a0, .l436_1
    lui a0, 1048400
    addi t4, a0, 1428
    lw a1, 20(s0)
    li t2, -400
    lui a0, 36
    li a2, 70
    addi s5, a0, -1359
    blt a2, a1, .l436_2
    li a1, 70
.l436_2:
    li a0, 0
    addi s7, a1, 1900
    addi a1, a1, 1899
    lui a2, 335544
    addi a2, a2, 1311
    mulhu a3, a1, a2
    srli a3, a3, 7
    mul a4, a3, t2
    add a1, a4, a1
    mulhu a4, a3, s5
    mul a3, a3, s5
    li a5, 365
    mul a5, a1, a5
    srai a6, a5, 31
    srai a7, a1, 31
    srli a7, a7, 30
    add a7, a1, a7
    lui t0, 713032
    addi t0, t0, -1311
    mulh a1, a1, t0
    srli t0, a1, 31
    srai a1, a1, 5
    add a1, a1, t0
    srai t0, a7, 2
    srai a7, a7, 31
    add a4, a4, a6
    srai a6, a1, 31
    add a5, a3, a5
    sltu a3, a5, a3
    add a3, a4, a3
    add a3, a3, a7
    add t0, a5, t0
    sltu a4, t0, a5
    add a1, t0, a1
    sltu a5, a1, t0
    add a3, a3, a6
    add a3, a3, a4
    add a3, a3, a5
    add a4, a1, t4
    sltu a1, a4, a1
    add a1, a3, a1
    addi s8, a4, 306
    sltu s9, s8, a4
    mulhu a2, s7, a2
    srli a2, a2, 7
    li a3, 400
    mul a2, a2, a3
    sub s11, s7, a2
    andi s6, s11, 3
    add s9, a1, s9
    bnez s6, .l436_3
    lui a0, 6
    addi a0, a0, -983
    mul a0, s11, a0
    slli a1, a0, 14
    slli a0, a0, 16
    srli a0, a0, 18
    or a0, a0, a1
    lui a1, 16
    addi a1, a1, -1
    and a0, a0, a1
    sltiu a0, a0, 656
    xori a0, a0, 1
    andi a1, s11, 12
    seqz a1, a1
    or a0, a1, a0
.l436_3:
    lui a1, %hi(__lasm_zone)
    addi a2, a1, %lo(__lasm_zone)
    lbu a1, 44(a2)
    li a6, -1
    li a3, 77
    addi s9, s9, -1
    beq a1, a3, .l436_4
    li a2, 74
    bne a1, a2, .l436_5
    lui a1, %hi(__lasm_zone+50)
    lh a2, %lo(__lasm_zone+50)(a1)
    srai a1, a2, 31
    beqz a1, .l436_6
    sgtz a3, a1
    j .l436_7
.l436_1:
    li s3, 0
    j .l436_8
.l436_4:
    sw t1, 8(sp)
    lh a1, 46(a2)
    slti a2, a1, 3
    li a4, 3
    li a3, 9
    blt a1, a4, .l436_9
    li a3, -3
.l436_9:
    add a3, a3, a1
    sub a2, s7, a2
    lui a4, 335544
    addi a4, a4, 1311
    mulhu a4, a2, a4
    srli a4, a4, 7
    mul a5, a4, t2
    add a2, a5, a2
    mulhu a5, a4, s5
    add a5, a5, a6
    mul a4, a4, s5
    li a6, 365
    mul a6, a2, a6
    srai a7, a6, 31
    srai t0, a2, 31
    srli t0, t0, 30
    add t0, a2, t0
    srai t1, t0, 2
    srai t0, t0, 31
    lui t2, 713032
    addi t2, t2, -1311
    mulh a2, a2, t2
    srli t2, a2, 31
    srai a2, a2, 5
    add a2, a2, t2
    srai t2, a2, 31
    li t3, 153
    mul a3, a3, t3
    addi a3, a3, 2
    lui t3, 419430
    addi t3, t3, 1639
    mulh a3, a3, t3
    srli t3, a3, 31
    srai a3, a3, 1
    add a3, a3, t3
    srai t3, a3, 31
    sw t4, 4(sp)
    add t4, a4, t4
    sltu a4, t4, a4
    add a4, a5, a4
    add a3, t4, a3
    sltu a5, a3, t4
    add a4, a4, t3
    add a6, a3, a6
    sltu a3, a6, a3
    add a5, a5, a7
    add a4, a4, a5
    add a3, a4, a3
    add a3, a3, t0
    add t1, a6, t1
    sltu a4, t1, a6
    add a3, a3, a4
    add a3, a3, t2
    add s3, t1, a2
    sltu s4, s3, t1
    li a2, 2
    add s4, a3, s4
    bne a1, a2, .l436_10
    addi s10, a0, 28
    j .l436_11
.l436_5:
    lui a0, %hi(__lasm_zone+50)
    lh a0, %lo(__lasm_zone+50)(a0)
    srai a1, a0, 31
    add a0, s8, a0
    sltu a2, a0, s8
    add a1, a1, a2
    add a2, s9, a1
    j .l436_12
.l436_6:
    sltiu a3, a2, 60
    xori a3, a3, 1
.l436_7:
    snez a0, a0
    and a0, a0, a3
    add a2, s8, a2
    sltu a3, a2, s8
    add a1, s9, a1
    add a0, a2, a0
    sltu a2, a0, a2
    add a2, a3, a2
    add a1, a1, a2
    seqz a2, a0
    sub a2, a1, a2
    addi a0, a0, -1
    j .l436_12
.l436_10:
    slti a0, a1, 8
    xor a0, a0, a1
    not a0, a0
    andi a0, a0, 1
    addi s10, a0, 30
.l436_11:
    addi a0, s3, 4
    sltu a1, a0, s3
    add a1, s4, a1
    li a2, 7
    li a3, 0
    call __moddi3
    lui a1, %hi(__lasm_zone)
    addi a1, a1, %lo(__lasm_zone)
    lh a2, 50(a1)
    srai a3, a0, 31
    andi a3, a3, 7
    sub a2, a2, a0
    sub a2, a2, a3
    addi a2, a2, 7
    lui a0, 599186
    addi a0, a0, 1171
    mulh a0, a2, a0
    add a0, a0, a2
    srli a3, a0, 31
    srai a0, a0, 2
    add a0, a0, a3
    lh a1, 48(a1)
    slli a3, a0, 3
    add a0, a2, a0
    sub a0, a0, a3
    slli a2, a1, 3
    sub a2, a2, a1
    add a0, a2, a0
    addi a0, a0, -7
    slt a1, a0, s10
    addi a1, a1, -1
    andi a1, a1, -7
    add a0, a0, a1
    srai a1, a0, 31
    add a0, s3, a0
    sltu a2, a0, s3
    add a1, s4, a1
    add a2, a1, a2
    lw t1, 8(sp)
    lw t4, 4(sp)
    li t2, -400
    li a6, -1
.l436_12:
    lui a1, 21
    addi s10, a1, 384
    lui a1, %hi(__lasm_zone)
    addi a1, a1, %lo(__lasm_zone)
    lw s4, 52(a1)
    mul a2, a2, s10
    mulhu a3, a0, s10
    mul a0, a0, s10
    srai a4, s4, 31
    add s4, a0, s4
    add a3, a3, a4
    lw s3, 32(a1)
    sltu a0, s4, a0
    add a0, a3, a0
    add a0, a0, a2
    srai a2, s3, 31
    sub a2, a0, a2
    sltu a3, s4, s3
    beqz s6, .l436_13
    li a0, 0
    j .l436_14
.l436_13:
    lui a0, 6
    addi a0, a0, -983
    mul a0, s11, a0
    slli a4, a0, 14
    slli a0, a0, 16
    srli a0, a0, 18
    or a0, a0, a4
    lui a4, 16
    addi a4, a4, -1
    and a0, a0, a4
    sltiu a0, a0, 656
    xori a0, a0, 1
    andi a4, s11, 12
    seqz a4, a4
    or a0, a4, a0
.l436_14:
    lbu a1, 56(a1)
    li a4, 77
    sub s11, a2, a3
    beq a1, a4, .l436_15
    li a2, 74
    bne a1, a2, .l436_16
    lui a1, %hi(__lasm_zone+62)
    lh a2, %lo(__lasm_zone+62)(a1)
    srai a1, a2, 31
    beqz a1, .l436_17
    sgtz a3, a1
    j .l436_18
.l436_15:
    mv s8, t1
    lui a1, %hi(__lasm_zone+58)
    lh a1, %lo(__lasm_zone+58)(a1)
    slti a2, a1, 3
    li a4, 3
    li a3, 9
    blt a1, a4, .l436_19
    li a3, -3
.l436_19:
    add a3, a3, a1
    sub a2, s7, a2
    lui a4, 335544
    addi a4, a4, 1311
    mulhu a4, a2, a4
    srli a4, a4, 7
    mul a5, a4, t2
    add a2, a5, a2
    mulhu a5, a4, s5
    add a5, a5, a6
    mul a4, a4, s5
    li a6, 365
    mul a6, a2, a6
    srai a7, a6, 31
    srai t0, a2, 31
    srli t0, t0, 30
    add t0, a2, t0
    srai t1, t0, 2
    srai t0, t0, 31
    lui t2, 713032
    addi t2, t2, -1311
    mulh a2, a2, t2
    srli t2, a2, 31
    srai a2, a2, 5
    add a2, a2, t2
    srai t2, a2, 31
    li t3, 153
    mul a3, a3, t3
    addi a3, a3, 2
    lui t3, 419430
    addi t3, t3, 1639
    mulh a3, a3, t3
    srli t3, a3, 31
    srai a3, a3, 1
    add a3, a3, t3
    srai t3, a3, 31
    add t4, a4, t4
    sltu a4, t4, a4
    add a4, a5, a4
    add a3, t4, a3
    sltu a5, a3, t4
    add a4, a4, t3
    add a6, a3, a6
    sltu a3, a6, a3
    add a5, a5, a7
    add a4, a4, a5
    add a3, a4, a3
    add a3, a3, t0
    add t1, a6, t1
    sltu a4, t1, a6
    add a3, a3, a4
    add a3, a3, t2
    add s5, t1, a2
    sltu s6, s5, t1
    li a2, 2
    add s6, a3, s6
    bne a1, a2, .l436_20
    addi s7, a0, 28
    j .l436_21
.l436_16:
    lui a0, %hi(__lasm_zone+62)
    lh a1, %lo(__lasm_zone+62)(a0)
    srai a0, a1, 31
    add a1, s8, a1
    sltu a2, a1, s8
    add a0, a0, a2
    add s9, s9, a0
    j .l436_22
.l436_17:
    sltiu a3, a2, 60
    xori a3, a3, 1
.l436_18:
    snez a0, a0
    and a0, a0, a3
    add a2, s8, a2
    sltu a3, a2, s8
    add a1, s9, a1
    add a1, a1, a3
    add a0, a2, a0
    sltu a2, a0, a2
    seqz a3, a0
    sub a2, a2, a3
    add s9, a1, a2
    addi a1, a0, -1
    j .l436_22
.l436_20:
    slti a0, a1, 8
    xor a0, a0, a1
    not a0, a0
    andi a0, a0, 1
    addi s7, a0, 30
.l436_21:
    addi a0, s5, 4
    sltu a1, a0, s5
    add a1, s6, a1
    li a2, 7
    li a3, 0
    call __moddi3
    lui a1, %hi(__lasm_zone)
    addi a1, a1, %lo(__lasm_zone)
    lh a2, 62(a1)
    srai a3, a0, 31
    andi a3, a3, 7
    sub a2, a2, a0
    sub a2, a2, a3
    addi a2, a2, 7
    lui a0, 599186
    addi a0, a0, 1171
    mulh a0, a2, a0
    add a0, a0, a2
    srli a3, a0, 31
    srai a0, a0, 2
    add a0, a0, a3
    lh a1, 60(a1)
    slli a3, a0, 3
    add a0, a2, a0
    sub a0, a0, a3
    slli a2, a1, 3
    sub a2, a2, a1
    add a0, a2, a0
    addi a0, a0, -7
    slt a1, a0, s7
    addi a1, a1, -1
    andi a1, a1, -7
    add a0, a0, a1
    srai a2, a0, 31
    add a1, s5, a0
    sltu s9, a1, s5
    add a2, s6, a2
    add s9, a2, s9
    mv t1, s8
.l436_22:
    sub a0, s4, s3
    lui a2, %hi(__lasm_zone)
    addi a2, a2, %lo(__lasm_zone)
    lw a3, 64(a2)
    mulhu a4, a1, s10
    mul a5, s9, s10
    mul a1, a1, s10
    srai a6, a3, 31
    add a3, a1, a3
    sltu a1, a3, a1
    lw a2, 36(a2)
    add a4, a4, a6
    add a1, a4, a1
    add a1, a1, a5
    srai a4, a2, 31
    sltu a5, a3, a2
    add a4, a4, a5
    sub a1, a1, a4
    sub a2, a3, a2
    beq s11, a1, .l436_23
    slt a3, a1, s11
    bnez a3, .l436_24
.l436_25:
    beq s11, s1, .l436_26
    slt a0, s1, s11
    j .l436_27
.l436_23:
    sltu a3, a2, a0
    beqz a3, .l436_25
.l436_24:
    beq a1, s1, .l436_28
    slt a1, s1, a1
    bne s11, s1, .l436_29
.l436_30:
    sltu a0, s2, a0
    j .l436_31
.l436_26:
    sltu a0, s2, a0
.l436_27:
    not a0, a0
    beq a1, s1, .l436_32
    slt a1, s1, a1
    j .l436_33
.l436_28:
    sltu a1, s2, a2
    beq s11, s1, .l436_30
.l436_29:
    slt a0, s1, s11
.l436_31:
    xori a0, a0, 1
    or s3, a1, a0
    j .l436_8
.l436_32:
    sltu a1, s2, a2
.l436_33:
    and s3, a0, a1
.l436_8:
    slli a0, s3, 2
    add a0, t1, a0
    lw a1, 32(a0)
    srai a2, a1, 31
    add a0, a1, s2
    sltu a1, a0, a1
    add a2, a2, s1
    add a1, a2, a1
    mv a2, s0
    call __lasm_split
    beqz a0, .l436_0
    sw s3, 32(s0)
    j .l436_34
.l436_0:
    li s0, 0
.l436_34:
    mv a0, s0
    lw ra, 60(sp)
    lw s0, 56(sp)
    lw s1, 52(sp)
    lw s2, 48(sp)
    lw s3, 44(sp)
    lw s4, 40(sp)
    lw s5, 36(sp)
    lw s6, 32(sp)
    lw s7, 28(sp)
    lw s8, 24(sp)
    lw s9, 20(sp)
    lw s10, 16(sp)
    lw s11, 12(sp)
    addi sp, sp, 64
    ret

gmtime_r:
    lw a2, 4(a0)
    lw a0, 0(a0)
    mv a3, a1
    mv a1, a2
    mv a2, a3
    tail __lasm_split

localtime_r:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    sw s1, 4(sp)
    mv s0, a1
    mv s1, a0
    call tzset
    lw a1, 4(s1)
    lw a0, 0(s1)
    mv a2, s0
    lw ra, 12(sp)
    lw s0, 8(sp)
    lw s1, 4(sp)
    addi sp, sp, 16
    tail __lasm_local

gmtime:
    lw a1, 4(a0)
    lw a0, 0(a0)
    lui a2, %hi(__lasm_date)
    addi a2, a2, %lo(__lasm_date)
    tail __lasm_split

localtime:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    mv s0, a0
    call tzset
    lw a1, 4(s0)
    lw a0, 0(s0)
    lui a2, %hi(__lasm_date)
    addi a2, a2, %lo(__lasm_date)
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    tail __lasm_local

__lasm_join:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    sw s1, 4(sp)
    sw s2, 0(sp)
    mv s0, a0
    lw a0, 16(a0)
    lui a1, 174763
    addi a1, a1, -1365
    mulh a1, a0, a1
    srli a2, a1, 31
    srai a1, a1, 1
    add a1, a1, a2
    li a2, 12
    mul a2, a1, a2
    sub a0, a0, a2
    srai a2, a0, 31
    lw a3, 20(s0)
    add a1, a2, a1
    andi a2, a2, 12
    add a0, a0, a2
    srai a2, a3, 31
    add a4, a3, a1
    sltu a3, a4, a3
    srai a1, a1, 31
    add a1, a2, a1
    add a1, a1, a3
    slti a2, a0, 2
    sltu a3, a4, a2
    sub a1, a1, a3
    sub a4, a4, a2
    addi s1, a4, 1900
    sltu a2, s1, a4
    add a1, a1, a2
    li a3, 2
    li a2, 10
    blt a0, a3, .l441_0
    lui a2, 16
    addi a2, a2, -2
.l441_0:
    add s2, a2, a0
    srai a0, a1, 31
    add a1, a1, a0
    andi a0, a0, -399
    add a0, s1, a0
    sltu a2, a0, s1
    add a1, a1, a2
    li a2, 400
    li a3, 0
    call __divdi3
    li a2, -400
    mul a2, a0, a2
    add a2, a2, s1
    lui a3, 36
    addi a3, a3, -1359
    mul a1, a1, a3
    mulhu a4, a0, a3
    add a1, a4, a1
    mul a0, a0, a3
    li a3, 365
    mul a3, a2, a3
    srai a4, a3, 31
    srai a5, a2, 31
    srli a5, a5, 30
    add a5, a2, a5
    srai a6, a5, 2
    srai a5, a5, 31
    lui a7, 713032
    addi a7, a7, -1311
    mulh a2, a2, a7
    srli a7, a2, 31
    srai a2, a2, 5
    add a2, a2, a7
    srai a7, a2, 31
    li t0, 153
    mul t0, s2, t0
    addi t0, t0, 2
    slli t0, t0, 16
    srai t0, t0, 16
    lui t1, 6
    addi t1, t1, 1639
    mul t0, t0, t1
    srli t1, t0, 31
    srai t0, t0, 16
    srli t0, t0, 1
    add t0, t0, t1
    lw t1, 12(s0)
    slli t0, t0, 16
    srai t2, t0, 31
    srai t0, t0, 16
    srai t3, t1, 31
    add a1, t3, a1
    add a0, t1, a0
    sltu t1, a0, t1
    add a1, a1, t1
    add t0, a0, t0
    sltu a0, t0, a0
    add a1, a1, t2
    add a0, a0, a4
    add a0, a1, a0
    add a3, t0, a3
    sltu a1, a3, t0
    add a0, a0, a1
    add a6, a3, a6
    sltu a1, a6, a3
    add a0, a0, a5
    add a0, a0, a1
    add a2, a6, a2
    sltu a1, a2, a6
    add a0, a0, a7
    add a0, a0, a1
    lui a1, 21
    addi a1, a1, 384
    mul a0, a0, a1
    mulhu a3, a2, a1
    lw a4, 8(s0)
    mul a1, a2, a1
    lui a2, 1
    addi a2, a2, -496
    mul a5, a4, a2
    lw a6, 4(s0)
    mulh a2, a4, a2
    lw a4, 0(s0)
    li a7, 60
    mul t0, a6, a7
    mulh a6, a6, a7
    srai a7, a4, 31
    add a2, a2, a6
    add t0, a5, t0
    sltu a5, t0, a5
    add a4, t0, a4
    sltu a6, a4, t0
    add a2, a2, a7
    add a2, a2, a5
    add a2, a2, a6
    add a2, a3, a2
    add a4, a1, a4
    sltu a1, a4, a1
    add a1, a2, a1
    add a0, a1, a0
    lui a1, 552341
    addi s1, a1, -896
    add s1, a4, s1
    sltu a1, s1, a4
    add a0, a0, a1
    addi s2, a0, -15
    mv a0, s1
    mv a1, s2
    mv a2, s0
    call __lasm_split
    snez a0, a0
    addi a0, a0, -1
    or a1, a0, s2
    or a0, a0, s1
    lw ra, 12(sp)
    lw s0, 8(sp)
    lw s1, 4(sp)
    lw s2, 0(sp)
    addi sp, sp, 16
    ret

__lasm_join_local:
    addi sp, sp, -64
    sw ra, 60(sp)
    sw s0, 56(sp)
    sw s1, 52(sp)
    sw s2, 48(sp)
    sw s3, 44(sp)
    sw s4, 40(sp)
    sw s5, 36(sp)
    mv s0, a0
    call tzset
    lw s5, 32(s0)
    mv a0, s0
    call __lasm_join
    mv s3, a0
    mv s4, a1
    and a1, a0, a1
    li a0, -1
    bne a1, a0, .l442_0
    lw a2, 0(s0)
    li a3, 59
    li a1, -1
    bne a2, a3, .l442_1
.l442_0:
    lui a0, %hi(__lasm_zone)
    addi a1, a0, %lo(__lasm_zone)
    lw a0, 40(a1)
    blez s5, .l442_2
    bnez a0, .l442_2
    lui a0, %hi(__lasm_zone+32)
    lw a0, %lo(__lasm_zone+32)(a0)
    srai a1, a0, 31
    sltu a2, s3, a0
    sub a1, s4, a1
    sub a1, a1, a2
    sub a0, s3, a0
    addi a2, a0, -2048
    addi s1, a2, -1552
    sltu a0, s1, a0
    add a0, a1, a0
    addi s2, a0, -1
    j .l442_3
.l442_2:
    sgtz a2, s5
    slli a2, a2, 2
    add a1, a1, a2
    lw a1, 32(a1)
    srai a2, a1, 31
    sltu a3, s3, a1
    sub a2, s4, a2
    sub s2, a2, a3
    sub s1, s3, a1
    bgez s5, .l442_3
    beqz a0, .l442_3
    mv a2, sp
    mv a0, s1
    mv a1, s2
    call __lasm_local
    lw a0, 32(sp)
    beqz a0, .l442_3
    lui a0, %hi(__lasm_zone+36)
    lw a0, %lo(__lasm_zone+36)(a0)
    srai a1, a0, 31
    sltu a2, s3, a0
    sub a1, s4, a1
    sub s4, a1, a2
    sub s3, s3, a0
    mv a2, sp
    mv a0, s3
    mv a1, s4
    call __lasm_local
    lw a1, 32(sp)
    snez a0, a0
    snez a1, a1
    and a0, a0, a1
    bnez a0, .l442_4
    mv s4, s2
    mv s3, s1
.l442_4:
    mv s1, s3
    mv s2, s4
.l442_3:
    mv a0, s1
    mv a1, s2
    mv a2, s0
    call __lasm_local
    snez a0, a0
    addi a0, a0, -1
    or a1, a0, s2
    or a0, a0, s1
.l442_1:
    lw ra, 60(sp)
    lw s0, 56(sp)
    lw s1, 52(sp)
    lw s2, 48(sp)
    lw s3, 44(sp)
    lw s4, 40(sp)
    lw s5, 36(sp)
    addi sp, sp, 64
    ret

mktime:
    tail __lasm_join_local

timegm:
    tail __lasm_join

__lasm_date_text:
    addi sp, sp, -224
    sw ra, 220(sp)
    sw s0, 216(sp)
    sw s1, 212(sp)
    sw s2, 208(sp)
    sw s3, 204(sp)
    sw s4, 200(sp)
    sw s5, 196(sp)
    sw s6, 192(sp)
    sw s7, 188(sp)
    sw s8, 184(sp)
    sw s9, 180(sp)
    sw s10, 176(sp)
    sw s11, 172(sp)
    sw a3, 132(sp)
    mv a6, a2
    mv s2, a0
    lui a0, 24414
    addi a7, a0, 256
    lui a0, %hi(.l445_0)
    addi a0, a0, %lo(.l445_0)
    sw a0, 68(sp)
    lui a0, %hi(.l445_1)
    addi a0, a0, %lo(.l445_1)
    sw a0, 96(sp)
    lui a0, %hi(.l445_2)
    addi a0, a0, %lo(.l445_2)
    sw a0, 64(sp)
    lui a0, %hi(.l445_3)
    addi a0, a0, %lo(.l445_3)
    sw a0, 60(sp)
    lui a0, %hi(.l445_4)
    addi a0, a0, %lo(.l445_4)
    sw a0, 56(sp)
    lui a0, %hi(.l445_5)
    addi a0, a0, %lo(.l445_5)
    sw a0, 92(sp)
    lui a0, 599186
    addi a0, a0, 1171
    sw a0, 100(sp)
    lui a0, %hi(tzname)
    addi a0, a0, %lo(tzname)
    sw a0, 52(sp)
    lui a0, %hi(__lasm_days)
    addi a0, a0, %lo(__lasm_days)
    sw a0, 48(sp)
    lui a0, %hi(__lasm_months)
    addi a0, a0, %lo(__lasm_months)
    sw a0, 80(sp)
    lui a0, %hi(.l445_6)
    addi a0, a0, %lo(.l445_6)
    sw a0, 88(sp)
    lui a0, 6
    addi a0, a0, -983
    sw a0, 76(sp)
    lui a0, 16
    addi a0, a0, -1
    sw a0, 72(sp)
    lui a0, 174763
    addi a0, a0, -1365
    sw a0, 84(sp)
    lui a0, %hi(.l445_7)
    addi a0, a0, %lo(.l445_7)
    sw a0, 44(sp)
    lui a0, %hi(.l445_8)
    addi a0, a0, %lo(.l445_8)
    sw a0, 40(sp)
    lui a0, %hi(.l445_9)
    addi a0, a0, %lo(.l445_9)
    sw a0, 36(sp)
    lui a0, %hi(.l445_10)
    addi a0, a0, %lo(.l445_10)
    sw a0, 32(sp)
    lui a0, %hi(__lasm_zone)
    addi a0, a0, %lo(__lasm_zone)
    sw a0, 20(sp)
    lui a0, 559241
    addi a0, a0, -1911
    sw a0, 16(sp)
    lui a0, 596523
    addi a0, a0, 965
    sw a0, 12(sp)
    lui a0, 34953
    addi a0, a0, -1911
    sw a0, 8(sp)
    lui a0, 838861
    addi t0, a0, -819
    li t1, 37
    li s9, 47
    li s10, 43
    li t2, 45
    li s8, 10
    lui a0, %hi(.l445_11)
    addi a0, a0, %lo(.l445_11)
    sw a0, 4(sp)
    lui a0, %hi(.l445_12)
    addi a0, a0, %lo(.l445_12)
    sw a0, 28(sp)
    li t3, 25
    lui a0, %hi(.l445_13)
    addi a0, a0, %lo(.l445_13)
    sw a0, 24(sp)
    addi t4, sp, 136
    li s1, 48
    li t5, 95
    sw a2, 112(sp)
    sw a7, 108(sp)
    sw t0, 104(sp)
.l445_14:
    lbu a0, 0(a1)
    beq a0, t1, .l445_15
    beqz a0, .l445_16
    lw a2, 8(s2)
    lw a3, 4(s2)
    bgeu a2, a3, .l445_17
    lw a3, 132(sp)
    snez a3, a3
    addi a4, a0, -97
    sltiu a4, a4, 26
    and a3, a3, a4
    lw a4, 0(s2)
    neg a3, a3
    andi a3, a3, 224
    add a0, a0, a3
    add a2, a4, a2
    sb a0, 0(a2)
    lw a2, 8(s2)
.l445_17:
    addi a2, a2, 1
    sw a2, 8(s2)
    mv s0, a1
    j .l445_18
.l445_15:
    li a3, 0
    li s6, 0
    li a4, 1
    lw s3, 132(sp)
    mv s0, a1
.l445_19:
    addi s0, s0, 1
.l445_20:
    lbu s4, 0(s0)
    blt s9, s4, .l445_21
    beq s4, s10, .l445_22
    beq s4, t2, .l445_22
    j .l445_23
.l445_21:
    beq s4, s1, .l445_22
    bne s4, t5, .l445_24
.l445_22:
    addi s0, s0, 1
    mv s6, s4
    j .l445_20
.l445_23:
    li a0, 35
    bne s4, a0, .l445_25
    li a4, 0
    li a3, 1
    j .l445_19
.l445_24:
    li a0, 94
    bne s4, a0, .l445_25
    li s3, 1
    j .l445_19
.l445_25:
    addi a0, s4, -48
    li s7, 0
    li a2, 9
    bltu a2, a0, .l445_26
    mv a0, s0
.l445_27:
    bge s7, a7, .l445_28
    mul a2, s7, s8
    add a2, s4, a2
    addi s7, a2, -48
.l445_28:
    lbu s4, 1(a0)
    addi s0, a0, 1
    addi a2, s4, -48
    mv a0, s0
    bltu a2, s8, .l445_27
.l445_26:
    li a0, 79
    beq s4, a0, .l445_29
    li a0, 69
    bne s4, a0, .l445_30
.l445_29:
    lbu s4, 1(s0)
    addi s0, s0, 1
.l445_30:
    lw s8, 20(a6)
    srai s11, s8, 31
    addi s5, s8, 1900
    sltu a0, s5, s8
    add t6, s11, a0
    li ra, 1
    li a5, 48
    li a0, 100
    li a2, 96
    blt a2, s4, .l445_31
    li a2, 76
    bge a2, s4, .l445_32
    li a2, 84
    bge a2, s4, .l445_33
    li a2, 87
    blt a2, s4, .l445_34
    li a0, 85
    beq s4, a0, .l445_35
    li a0, 86
    beq s4, a0, .l445_36
    li a0, 87
    bne s4, a0, .l445_37
    lw a0, 24(a6)
    lw a1, 28(a6)
    addi a0, a0, 6
    lw a4, 100(sp)
    mulh a2, a0, a4
    add a2, a2, a0
    srli a3, a2, 31
    srai a2, a2, 2
    add a2, a2, a3
    slli a3, a2, 3
    add a0, a2, a0
    sub a3, a3, a0
    add a1, a1, a3
    addi a1, a1, 7
    mulh a0, a1, a4
    add a0, a0, a1
    j .l445_38
.l445_31:
    li a2, 108
    bge a2, s4, .l445_39
    li s8, 10
    li a2, 115
    bge a2, s4, .l445_40
    li a2, 119
    blt a2, s4, .l445_41
    li a2, 116
    beq s4, a2, .l445_42
    li a0, 117
    beq s4, a0, .l445_43
    li a0, 119
    bne s4, a0, .l445_44
    lw s5, 24(a6)
    j .l445_45
.l445_32:
    li a2, 67
    blt a2, s4, .l445_46
    li s8, 10
    li a2, 64
    bge a2, s4, .l445_47
    li a2, 65
    beq s4, a2, .l445_48
    li a2, 66
    beq s4, a2, .l445_49
    li a0, 67
    bne s4, a0, .l445_44
    li a2, 100
    mv a0, s5
    mv a1, t6
    li a3, 0
    mv s4, t6
    call __divdi3
    mv s11, a0
    mv s3, a1
    li a2, 100
    mv a0, s5
    mv a1, s4
    li a3, 0
    call __moddi3
    li a5, 48
    srai a1, a1, 31
    add s3, a1, s3
    add s5, a1, s11
    sltu a0, s5, a1
    add t6, s3, a0
    j .l445_50
.l445_39:
    li a2, 102
    blt a2, s4, .l445_51
    li a2, 98
    bge a2, s4, .l445_52
    lw s5, 96(sp)
    li s8, 10
    li a0, 99
    beq s4, a0, .l445_53
    li a0, 100
    beq s4, a0, .l445_54
    li a0, 101
    bne s4, a0, .l445_44
    lw s5, 12(a6)
    srai t6, s5, 31
    li ra, 2
    j .l445_55
.l445_46:
    li a0, 70
    bge a0, s4, .l445_56
    li a0, 71
    beq s4, a0, .l445_36
    li s8, 10
    li a0, 72
    beq s4, a0, .l445_57
    li a0, 73
    beq s4, a0, .l445_58
    j .l445_44
.l445_51:
    li a2, 105
    bge a2, s4, .l445_59
    li a0, 106
    beq s4, a0, .l445_60
    li s8, 10
    li a0, 107
    beq s4, a0, .l445_61
    li a0, 108
    bne s4, a0, .l445_44
    li a5, 32
.l445_58:
    lw a0, 8(a6)
    lw a1, 84(sp)
    mulh a1, a0, a1
    srli a2, a1, 31
    srai a1, a1, 1
    add a1, a1, a2
    li a2, 12
    mul a1, a1, a2
    sub s5, a0, a1
    bnez s5, .l445_62
    li s5, 12
    j .l445_62
.l445_33:
    li s8, 10
    li a2, 81
    bge a2, s4, .l445_63
    li a0, 82
    beq s4, a0, .l445_64
    li a0, 83
    beq s4, a0, .l445_65
    li a0, 84
    beq s4, a0, .l445_66
    j .l445_44
.l445_40:
    li a2, 111
    bge a2, s4, .l445_67
    li a2, 112
    beq s4, a2, .l445_68
    li a0, 114
    beq s4, a0, .l445_69
    li a0, 115
    bne s4, a0, .l445_44
    addi a0, sp, 136
    li a2, 36
    mv a1, a6
    call memcpy
    addi a0, sp, 136
    call __lasm_join_local
    mv s5, a0
    mv t6, a1
    li ra, 1
.l445_55:
    li a5, 32
    j .l445_70
.l445_34:
    li s8, 10
    li a2, 88
    beq s4, a2, .l445_66
    li a2, 89
    beq s4, a2, .l445_70
    li a2, 90
    bne s4, a2, .l445_44
    lw a1, 32(a6)
    sgtz a1, a1
    slli a1, a1, 2
    lw a2, 52(sp)
    add a1, a2, a1
    lw a2, 0(a1)
    beqz a2, .l445_71
    slli a1, a4, 31
    srai a1, a1, 31
    and s3, a1, s3
    mv ra, a4
    j .l445_72
.l445_41:
    li a0, 120
    beq s4, a0, .l445_73
    li a0, 121
    beq s4, a0, .l445_74
    li a0, 122
    bne s4, a0, .l445_44
    lw a0, 32(a6)
    bltz a0, .l445_18
    snez a0, a0
    slli a0, a0, 2
    lw a1, 20(sp)
    add a0, a1, a0
    lw a0, 32(a0)
    srai a1, a0, 31
    xor a2, a0, a1
    sub a2, a2, a1
    lw a1, 16(sp)
    mulhu a1, a2, a1
    srli a1, a1, 5
    lw a3, 12(sp)
    mulhu a2, a2, a3
    srli a2, a2, 11
    li a3, 100
    mul a2, a2, a3
    lw a3, 8(sp)
    mulhu a3, a1, a3
    srli a3, a3, 1
    li a4, 60
    mul a3, a3, a4
    add a1, a2, a1
    sub a2, a1, a3
    srli a0, a0, 30
    andi a0, a0, 2
    addi a0, a0, 43
    sb a0, 136(sp)
    li a1, 4
.l445_75:
    mulhu a3, a2, t0
    srli a3, a3, 3
    mul a4, a3, s8
    sub a2, a2, a4
    ori a2, a2, 48
    add a4, t4, a1
    addi a1, a1, -1
    sb a2, 0(a4)
    mv a2, a3
    bnez a1, .l445_75
    lw a1, 8(s2)
    lw a2, 4(s2)
    sb zero, 141(sp)
    bgeu a1, a2, .l445_76
    lw a2, 0(s2)
    add a1, a2, a1
    sb a0, 0(a1)
    lw a1, 8(s2)
.l445_76:
    addi a0, a1, 1
    andi a1, s6, 255
    sw a0, 8(s2)
    beq a1, t5, .l445_77
    li a3, 1
    bne a1, t2, .l445_78
.l445_77:
    li a2, 1
.l445_79:
    add a3, t4, a2
    lbu a3, 0(a3)
    bne a3, s1, .l445_80
    bne a1, t5, .l445_81
    lw a3, 4(s2)
    bgeu a0, a3, .l445_82
    lw a3, 0(s2)
    add a0, a3, a0
    li a3, 32
    sb a3, 0(a0)
    lw a0, 8(s2)
.l445_82:
    addi a0, a0, 1
    sw a0, 8(s2)
.l445_81:
    addi a2, a2, 1
    li a3, 4
    bne a2, a3, .l445_79
    j .l445_78
.l445_47:
    beqz s4, .l445_83
    bne s4, t1, .l445_44
    lw a2, 64(sp)
    j .l445_72
.l445_52:
    li s8, 10
    li a2, 97
    beq s4, a2, .l445_48
    li a2, 98
    beq s4, a2, .l445_49
    j .l445_44
.l445_56:
    li s8, 10
    li a0, 68
    beq s4, a0, .l445_73
    li a0, 70
    bne s4, a0, .l445_44
    lw s5, 60(sp)
    j .l445_53
.l445_59:
    li a2, 103
    beq s4, a2, .l445_36
    li s8, 10
    li a2, 104
    bne s4, a2, .l445_44
.l445_49:
    lw a1, 16(a6)
    li a2, 12
    bltu a1, a2, .l445_84
    lui a1, %hi(.l445_13)
    addi a2, a1, %lo(.l445_13)
    j .l445_85
.l445_36:
    lw a0, 24(a6)
    lw s3, 28(a6)
    addi a0, a0, 6
    lw a1, 100(sp)
    mulh a1, a0, a1
    add a1, a1, a0
    srli a2, a1, 31
    srai a1, a1, 2
    add a1, a1, a2
    slli a2, a1, 3
    add a0, a1, a0
    sub a2, a2, a0
    add s3, s3, a2
    li a0, -4
    blt a0, s3, .l445_86
    addi s5, s8, 1899
    sltu a0, s5, s8
    add a1, s11, a0
    li a2, 400
    mv a0, s5
    mv s11, a1
    li a3, 0
    call __moddi3
    andi a2, a0, 3
    li a1, 0
    bnez a2, .l445_87
    lw a1, 76(sp)
    mul a1, a0, a1
    addi a1, a1, 1308
    slli a2, a1, 14
    slli a1, a1, 16
    srli a1, a1, 18
    or a1, a1, a2
    lw a2, 72(sp)
    and a1, a1, a2
    sltiu a1, a1, 655
    xori a1, a1, 1
    andi a0, a0, 12
    seqz a0, a0
    or a1, a1, a0
.l445_87:
    add a1, s3, a1
    addi a0, a1, 368
    li s8, 10
    li a5, 48
    mv t6, s11
    j .l445_88
.l445_63:
    li a2, 77
    beq s4, a2, .l445_89
    li a2, 80
    bne s4, a2, .l445_44
    lw a1, 8(a6)
    lw a2, 28(sp)
    li a3, 11
    blt a3, a1, .l445_90
    lw a2, 4(sp)
.l445_90:
    li s3, 0
    j .l445_72
.l445_67:
    li a2, 109
    beq s4, a2, .l445_91
    lw a2, 68(sp)
    li a3, 110
    beq s4, a3, .l445_72
    j .l445_44
.l445_48:
    lw a1, 24(a6)
    li a2, 7
    bltu a1, a2, .l445_92
    lw a2, 24(sp)
    j .l445_85
.l445_66:
    lw s5, 92(sp)
    j .l445_53
.l445_73:
    lw s5, 88(sp)
    j .l445_53
.l445_84:
    mul a2, a1, s8
    lw a1, 80(sp)
    j .l445_93
.l445_86:
    li a2, 400
    mv a0, s5
    sw t6, 128(sp)
    mv a1, t6
    li a3, 0
    call __moddi3
    andi a2, a0, 3
    li a1, 0
    bnez a2, .l445_94
    lw a1, 76(sp)
    mul a1, a0, a1
    addi a1, a1, 1308
    slli a2, a1, 14
    slli a1, a1, 16
    srli a1, a1, 18
    or a1, a1, a2
    lw a2, 72(sp)
    and a1, a1, a2
    sltiu a1, a1, 655
    xori a1, a1, 1
    andi a0, a0, 12
    seqz a0, a0
    or a1, a1, a0
.l445_94:
    addi a0, a1, 362
    lw t6, 128(sp)
    blt s3, a0, .l445_95
    addi s5, s8, 1901
    sltu a1, s5, s8
    add t6, s11, a1
.l445_95:
    addi a1, s3, 3
    slt a0, s3, a0
    neg a0, a0
    and a0, a0, a1
    li s8, 10
    li a5, 48
.l445_88:
    li a1, 71
    beq s4, a1, .l445_96
    li a1, 86
    bne s4, a1, .l445_97
    lw a1, 100(sp)
    mulh a1, a0, a1
    add a0, a1, a0
    srli a1, a0, 31
    srai a0, a0, 2
    add a0, a0, a1
    addi s5, a0, 1
    srai t6, s5, 31
    j .l445_96
.l445_60:
    lw s5, 28(a6)
    addi s5, s5, 1
    srai t6, s5, 31
    li ra, 3
    j .l445_98
.l445_92:
    mul a2, a1, s8
    lw a1, 48(sp)
.l445_93:
    add a2, a1, a2
.l445_85:
    addi a1, s4, -97
    or s3, s3, a3
    li a3, 7
    bltu a3, a1, .l445_72
    li a3, 131
    srl a1, a3, a1
    andi a1, a1, 1
    beqz a1, .l445_72
    li a0, 3
    j .l445_72
.l445_64:
    lw s5, 56(sp)
    j .l445_53
.l445_68:
    andi a4, a4, 1
    lw a2, 44(sp)
    lw a1, 40(sp)
    bnez a4, .l445_99
    lui a1, %hi(.l445_12)
    addi a2, a1, %lo(.l445_12)
    lui a1, %hi(.l445_11)
    addi a1, a1, %lo(.l445_11)
.l445_99:
    lw a3, 8(a6)
    li a4, 11
    blt a4, a3, .l445_72
    mv a2, a1
    j .l445_72
.l445_54:
    lw s5, 12(a6)
    j .l445_62
.l445_61:
    li a5, 32
.l445_57:
    lw s5, 8(a6)
    j .l445_62
.l445_35:
    lw a0, 28(a6)
    lw a1, 24(a6)
    sub a0, a0, a1
    addi a0, a0, 7
    lw a1, 100(sp)
    mulh a1, a0, a1
    add a0, a1, a0
.l445_38:
    srli s5, a0, 31
    srai a0, a0, 2
    add s5, a0, s5
    srai t6, s5, 31
    li ra, 2
.l445_98:
    li s8, 10
    j .l445_70
.l445_42:
    lw a2, 32(sp)
.l445_72:
    li a1, 0
.l445_100:
    add a3, a2, a1
    lbu a3, 0(a3)
    beqz a3, .l445_101
    addi a1, a1, 1
    bne a0, a1, .l445_100
    mv a1, a0
.l445_101:
    bge a1, s7, .l445_102
    andi a0, s6, 255
    addi a3, a0, -48
    seqz a3, a3
    addi a0, a0, -43
    seqz a0, a0
    or a3, a3, a0
    li a0, 48
    bnez a3, .l445_103
    li a0, 32
.l445_103:
    lw a4, 8(s2)
    sub a3, s7, a1
.l445_104:
    lw a5, 4(s2)
    bgeu a4, a5, .l445_105
    lw a5, 0(s2)
    add a4, a5, a4
    sb a0, 0(a4)
    lw a4, 8(s2)
.l445_105:
    addi a4, a4, 1
    addi a3, a3, -1
    sw a4, 8(s2)
    bnez a3, .l445_104
    j .l445_102
.l445_106:
    beqz s3, .l445_107
    lbu a0, 0(a2)
    addi a3, a0, -97
    bltu t3, a3, .l445_107
    addi a0, a0, -32
    j .l445_108
.l445_107:
    lbu a0, 0(a2)
    addi a3, a0, -91
    sltiu a3, a3, -26
    or a3, ra, a3
    andi a3, a3, 1
    addi a3, a3, -1
    andi a3, a3, 32
    or a0, a0, a3
.l445_108:
    lw a3, 8(s2)
    lw a4, 4(s2)
    bgeu a3, a4, .l445_109
    lw a4, 0(s2)
    add a3, a4, a3
    sb a0, 0(a3)
    lw a3, 8(s2)
.l445_109:
    addi a3, a3, 1
    sw a3, 8(s2)
    addi a1, a1, -1
    addi a2, a2, 1
.l445_102:
    bnez a1, .l445_106
    j .l445_18
.l445_83:
    addi s0, s0, -1
.l445_44:
    bltu s0, a1, .l445_18
.l445_110:
    lw a0, 8(s2)
.l445_111:
    lw a2, 4(s2)
    bgeu a0, a2, .l445_112
    lw a2, 0(s2)
    lbu a3, 0(a1)
    add a0, a2, a0
    sb a3, 0(a0)
    lw a0, 8(s2)
.l445_112:
    addi a0, a0, 1
    addi a1, a1, 1
    sw a0, 8(s2)
    bgeu s0, a1, .l445_111
    j .l445_18
.l445_65:
    lw s5, 0(a6)
    j .l445_62
.l445_69:
    lw s5, 36(sp)
.l445_53:
    sw zero, 144(sp)
    sw zero, 140(sp)
    sw zero, 136(sp)
    beqz s7, .l445_113
    addi a0, sp, 136
    mv a1, s5
    mv a2, a6
    mv a3, s3
    call __lasm_date_text
    li a4, 1
    lw a6, 112(sp)
    lw a0, 144(sp)
    sub a1, s7, a0
    blez a1, .l445_113
    andi a0, s6, 255
    addi a2, a0, -48
    seqz a2, a2
    addi a0, a0, -43
    seqz a0, a0
    or a2, a2, a0
    li a0, 48
    bnez a2, .l445_114
    li a0, 32
.l445_114:
    lw a2, 8(s2)
    addi a1, a1, 1
.l445_115:
    lw a3, 4(s2)
    bgeu a2, a3, .l445_116
    lw a3, 0(s2)
    add a2, a3, a2
    sb a0, 0(a2)
    lw a2, 8(s2)
.l445_116:
    addi a2, a2, 1
    addi a1, a1, -1
    sw a2, 8(s2)
    blt a4, a1, .l445_115
.l445_113:
    mv a0, s2
    mv a1, s5
    mv a2, a6
    mv a3, s3
    call __lasm_date_text
    lw a6, 112(sp)
    lw a7, 108(sp)
    lw t0, 104(sp)
    li t1, 37
    li t2, 45
    li t3, 25
    addi t4, sp, 136
    li t5, 95
    j .l445_18
.l445_43:
    lw a0, 24(a6)
    addi a0, a0, 6
    lw a1, 100(sp)
    mulh a1, a0, a1
    add a1, a1, a0
    srli a2, a1, 31
    srai a1, a1, 2
    add a1, a1, a2
    slli a2, a1, 3
    add a0, a0, a1
    sub a0, a0, a2
    addi s5, a0, 1
.l445_45:
    srai t6, s5, 31
.l445_50:
    li ra, 1
    j .l445_70
.l445_74:
    li a2, 100
    mv a0, s5
    mv a1, t6
    li a3, 0
    call __moddi3
    li a5, 48
    sltiu a2, a0, -100
    xori a2, a2, 1
    addi a3, a1, 1
    seqz a3, a3
    and a2, a3, a2
    neg a2, a2
    andi s5, a2, 100
    add s5, a0, s5
    sltu a0, s5, a0
    add t6, a1, a0
    j .l445_117
.l445_89:
    lw s5, 4(a6)
    j .l445_62
.l445_91:
    lw s5, 16(a6)
    addi s5, s5, 1
.l445_62:
    srai t6, s5, 31
.l445_117:
    li ra, 2
    j .l445_70
.l445_97:
    li a2, 100
    mv a0, s5
    mv a1, t6
    li a3, 0
    call __moddi3
    li a5, 48
    sltiu a2, a0, -100
    xori a2, a2, 1
    addi a3, a1, 1
    seqz a3, a3
    and a2, a3, a2
    neg a2, a2
    andi s5, a2, 100
    add s5, a0, s5
    sltu a0, s5, a0
    add t6, a1, a0
.l445_96:
    addi a0, s4, -71
    snez a0, a0
    addi ra, a0, 1
.l445_70:
    sw a5, 124(sp)
    sw ra, 120(sp)
    bltz t6, .l445_118
    mv s3, t6
    j .l445_119
.l445_118:
    snez a0, s5
    neg s5, s5
    neg a0, a0
    sub s3, a0, t6
.l445_119:
    li a2, 0
    sw t6, 128(sp)
    srai a0, t6, 31
    sw a0, 116(sp)
    addi a3, sp, 136
.l445_120:
    mv s11, a2
    mv s4, a3
    li a2, 10
    mv a0, s5
    mv a1, s3
    li a3, 0
    call __udivdi3
    addi t4, sp, 136
    seqz a3, s3
    mul a2, a0, s8
    sub a2, s5, a2
    ori a4, a2, 48
    addi a2, s11, 1
    add a5, t4, s11
    sb a4, 0(a5)
    sltiu a4, s5, 10
    and a4, a3, a4
    addi a3, s4, 1
    mv s5, a0
    mv s3, a1
    beqz a4, .l445_120
    andi a1, s6, 255
    addi a0, a1, -45
    seqz a0, a0
    addi a3, a1, -95
    seqz a3, a3
    or a4, a3, a0
    li a3, 32
    bnez a4, .l445_121
    li a3, 48
.l445_121:
    li t2, 45
    li a4, 1
    lw a5, 124(sp)
    lw a6, 120(sp)
    beqz a1, .l445_122
    mv a5, a3
.l445_122:
    addi a0, a0, -1
    and a0, a0, a6
    lw a7, 108(sp)
    lw t0, 104(sp)
    li t3, 25
    li t5, 95
    lw a3, 128(sp)
    blt a0, s7, .l445_123
    mv s7, a0
.l445_123:
    lw a0, 8(s2)
    lw a6, 112(sp)
    li t1, 37
    lw t6, 116(sp)
    bgez a3, .l445_124
    bne a5, s1, .l445_124
    lw a1, 4(s2)
    bgeu a0, a1, .l445_125
    lw a1, 0(s2)
    add a0, a1, a0
    sb t2, 0(a0)
    lw a0, 8(s2)
.l445_125:
    addi a0, a0, 1
    sw a0, 8(s2)
.l445_124:
    add a1, s7, t6
    sub a1, a1, a2
    blez a1, .l445_126
    sub a1, t6, s11
    add s7, s7, a1
.l445_127:
    lw a1, 4(s2)
    bgeu a0, a1, .l445_128
    lw a1, 0(s2)
    add a0, a1, a0
    sb a5, 0(a0)
    lw a0, 8(s2)
.l445_128:
    addi a0, a0, 1
    addi s7, s7, -1
    sw a0, 8(s2)
    bltu a4, s7, .l445_127
.l445_126:
    bgez a3, .l445_129
    beq a5, s1, .l445_129
    lw a1, 4(s2)
    bgeu a0, a1, .l445_130
    lw a1, 0(s2)
    add a0, a1, a0
    sb t2, 0(a0)
    lw a0, 8(s2)
.l445_130:
    addi a0, a0, 1
    sw a0, 8(s2)
.l445_129:
    not a1, s11
.l445_131:
    lw a2, 4(s2)
    bgeu a0, a2, .l445_132
    lw a2, 0(s2)
    lbu a3, 0(s4)
    add a0, a2, a0
    sb a3, 0(a0)
    lw a0, 8(s2)
.l445_132:
    addi a0, a0, 1
    sw a0, 8(s2)
    addi a1, a1, 1
    addi s4, s4, -1
    bnez a1, .l445_131
.l445_18:
    addi a1, s0, 1
    j .l445_14
.l445_71:
    li s5, 0
    li t6, 0
    j .l445_117
.l445_80:
    mv a3, a2
    li a1, 4
    bltu a1, a2, .l445_18
.l445_78:
    addi a1, a3, -5
    add a2, t4, a3
.l445_133:
    lw a3, 4(s2)
    bgeu a0, a3, .l445_134
    lw a3, 0(s2)
    lbu a4, 0(a2)
    add a0, a3, a0
    sb a4, 0(a0)
    lw a0, 8(s2)
.l445_134:
    addi a0, a0, 1
    sw a0, 8(s2)
    addi a1, a1, 1
    addi a2, a2, 1
    bnez a1, .l445_133
    j .l445_18
.l445_37:
    li s8, 10
    bgeu s0, a1, .l445_110
    j .l445_18
.l445_16:
    lw ra, 220(sp)
    lw s0, 216(sp)
    lw s1, 212(sp)
    lw s2, 208(sp)
    lw s3, 204(sp)
    lw s4, 200(sp)
    lw s5, 196(sp)
    lw s6, 192(sp)
    lw s7, 188(sp)
    lw s8, 184(sp)
    lw s9, 180(sp)
    lw s10, 176(sp)
    lw s11, 172(sp)
    addi sp, sp, 224
    ret
    .section .rodata
.l445_0:
    .asciz "\n"
.l445_1:
    .asciz "%a %b %e %H:%M:%S %Y"
.l445_2:
    .asciz "%"
.l445_3:
    .asciz "%Y-%m-%d"
.l445_4:
    .asciz "%H:%M"
.l445_5:
    .asciz "%H:%M:%S"
.l445_6:
    .asciz "%m/%d/%y"
.l445_7:
    .asciz "PM"
.l445_8:
    .asciz "AM"
.l445_9:
    .asciz "%I:%M:%S %p"
.l445_10:
    .asciz "\t"
.l445_11:
    .asciz "am"
.l445_12:
    .asciz "pm"
.l445_13:
    .asciz "?"
    .balign 4

strftime:
    addi sp, sp, -32
    sw ra, 28(sp)
    sw s0, 24(sp)
    sw s1, 20(sp)
    sw s2, 16(sp)
    sw s3, 12(sp)
    mv s1, a3
    mv s2, a2
    mv s3, a1
    mv s0, a0
    sw a0, 0(sp)
    sw a1, 4(sp)
    sw zero, 8(sp)
    call tzset
    mv a0, sp
    mv a1, s2
    mv a2, s1
    li a3, 0
    call __lasm_date_text
    lw a1, 8(sp)
    li a0, 0
    bgeu a1, s3, .l446_0
    add s0, s0, a1
    sb zero, 0(s0)
    mv a0, a1
.l446_0:
    lw ra, 28(sp)
    lw s0, 24(sp)
    lw s1, 20(sp)
    lw s2, 16(sp)
    lw s3, 12(sp)
    addi sp, sp, 32
    ret

asctime_r:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    mv s0, a1
    mv a3, a0
    lui a0, %hi(.l447_0)
    addi a2, a0, %lo(.l447_0)
    li a1, 26
    mv a0, s0
    call strftime
    mv a0, s0
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    ret
    .section .rodata
.l447_0:
    .asciz "%a %b %e %H:%M:%S %Y\n"
    .balign 4

asctime:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    mv a3, a0
    lui a0, %hi(__lasm_date_line)
    addi s0, a0, %lo(__lasm_date_line)
    lui a0, %hi(.l448_0)
    addi a2, a0, %lo(.l448_0)
    li a1, 26
    mv a0, s0
    call strftime
    mv a0, s0
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    ret
    .section .rodata
.l448_0:
    .asciz "%a %b %e %H:%M:%S %Y\n"
    .balign 4

ctime_r:
    addi sp, sp, -48
    sw ra, 44(sp)
    sw s0, 40(sp)
    sw s1, 36(sp)
    mv s0, a1
    mv s1, a0
    call tzset
    lw a1, 4(s1)
    lw a0, 0(s1)
    mv a2, sp
    call __lasm_local
    beqz a0, .l449_0
    lui a0, %hi(.l449_1)
    addi a2, a0, %lo(.l449_1)
    li a1, 26
    mv a3, sp
    mv a0, s0
    call strftime
    j .l449_2
.l449_0:
    li s0, 0
.l449_2:
    mv a0, s0
    lw ra, 44(sp)
    lw s0, 40(sp)
    lw s1, 36(sp)
    addi sp, sp, 48
    ret
    .section .rodata
.l449_1:
    .asciz "%a %b %e %H:%M:%S %Y\n"
    .balign 4

ctime:
    lui a1, %hi(__lasm_date_line)
    addi a1, a1, %lo(__lasm_date_line)
    tail ctime_r

__lasm_zone:
    .asciz "UTC\000\000\000\000\000\000\000\000\000\000\000\000"
    .asciz "UTC\000\000\000\000\000\000\000\000\000\000\000\000"
    .zero 8
    .word 0
    .zero 24
    .balign 4

tzname:
    .word __lasm_zone, __lasm_zone+16
    .balign 4

__lasm_zone_read.usual:
    .byte 77
    .zero 1
    .half 3, 2, 0
    .word 7200
    .byte 77
    .zero 1
    .half 11, 1, 0
    .word 7200
    .balign 4

__lasm_zone_text:
    .zero 64
    .balign 4

timezone:
    .word 0
    .balign 4

daylight:
    .word 0
    .balign 4

__lasm_date:
    .zero 36
    .balign 4

__lasm_days:
    .asciz "Sunday\000\000\000"
    .asciz "Monday\000\000\000"
    .asciz "Tuesday\000\000"
    .asciz "Wednesday"
    .asciz "Thursday\000"
    .asciz "Friday\000\000\000"
    .asciz "Saturday\000"
    .balign 4

__lasm_months:
    .asciz "January\000\000"
    .asciz "February\000"
    .asciz "March\000\000\000\000"
    .asciz "April\000\000\000\000"
    .asciz "May\000\000\000\000\000\000"
    .asciz "June\000\000\000\000\000"
    .asciz "July\000\000\000\000\000"
    .asciz "August\000\000\000"
    .asciz "September"
    .asciz "October\000\000"
    .asciz "November\000"
    .asciz "December\000"
    .balign 4

__lasm_date_line:
    .zero 32
    .balign 4

scalbn:
    li a1, 1024
    blt a0, a1, .l461_0
    li a1, 2046
    lui a3, %hi(.l461_1)
    mv a2, a0
    blt a0, a1, .l461_2
    li a2, 2046
.l461_2:
    fld fa5, %lo(.l461_1)(a3)
    bgeu a1, a0, .l461_3
    li a0, 1023
    j .l461_4
.l461_0:
    li a1, -1023
    blt a1, a0, .l461_5
    lui a1, %hi(.l461_6)
    fld fa5, %lo(.l461_6)(a1)
    li a1, -1992
    fmul.d fa0, fa0, fa5
    bltu a1, a0, .l461_7
    lui a1, 1048575
    addi a1, a1, 1136
    bgeu a0, a1, .l461_8
    li a0, -1022
    j .l461_4
.l461_3:
    addi a0, a2, -1023
.l461_4:
    fmul.d fa0, fa0, fa5
.l461_5:
    addi a0, a0, 1023
    slli a0, a0, 20
    fmvp.d.x fa5, zero, a0
    fmul.d fa0, fa0, fa5
    ret
.l461_7:
    addi a0, a0, 969
    j .l461_5
.l461_8:
    addi a0, a0, 1938
    j .l461_4
    .section .rodata
.l461_1:
    .quad 0x7fe0000000000000
    .balign 8
.l461_6:
    .quad 0x0360000000000000
    .balign 4

scalbn.ilp32:
    li a3, 1024
    fmvp.d.x fa5, a0, a1
    blt a2, a3, .l462_0
    li a0, 2046
    lui a3, %hi(.l462_1)
    mv a1, a2
    blt a2, a0, .l462_2
    li a1, 2046
.l462_2:
    fld fa4, %lo(.l462_1)(a3)
    bgeu a0, a2, .l462_3
    li a2, 1023
    j .l462_4
.l462_0:
    li a0, -1023
    blt a0, a2, .l462_5
    lui a0, %hi(.l462_6)
    fld fa4, %lo(.l462_6)(a0)
    li a0, -1992
    fmul.d fa5, fa5, fa4
    bltu a0, a2, .l462_7
    lui a0, 1048575
    addi a0, a0, 1136
    bgeu a2, a0, .l462_8
    li a2, -1022
    j .l462_4
.l462_3:
    addi a2, a1, -1023
.l462_4:
    fmul.d fa5, fa5, fa4
.l462_5:
    addi a0, a2, 1023
    slli a0, a0, 20
    fmvp.d.x fa4, zero, a0
    fmul.d fa5, fa5, fa4
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
.l462_7:
    addi a2, a2, 969
    j .l462_5
.l462_8:
    addi a2, a2, 1938
    j .l462_4
    .section .rodata
.l462_1:
    .quad 0x7fe0000000000000
    .balign 8
.l462_6:
    .quad 0x0360000000000000
    .balign 4

ldexp:
    tail scalbn

scalbln:
    lui a1, 1048574
    addi a1, a1, -1807
    blt a1, a0, .l464_0
    mv a0, a1
.l464_0:
    lui a1, 2
    addi a1, a1, 1807
    blt a0, a1, .l464_1
    mv a0, a1
.l464_1:
    tail scalbn

scalbln.ilp32:
    lui a3, 1048574
    addi a3, a3, -1807
    blt a3, a2, .l465_0
    mv a2, a3
.l465_0:
    lui a3, 2
    addi a3, a3, 1807
    blt a2, a3, .l465_1
    mv a2, a3
.l465_1:
    tail scalbn

scalbnf:
    addi sp, sp, -16
    sw ra, 12(sp)
    fcvt.d.s fa0, fa0
    call scalbn
    fcvt.s.d fa0, fa0
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

scalbnf.ilp32:
    addi sp, sp, -16
    sw ra, 12(sp)
    mv a2, a1
    fmv.w.x fa5, a0
    fcvt.d.s fa5, fa5
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    call scalbn
    fmvp.d.x fa5, a0, a1
    fcvt.s.d fa5, fa5
    fmv.x.w a0, fa5
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

ldexpf:
    addi sp, sp, -16
    sw ra, 12(sp)
    fcvt.d.s fa0, fa0
    call scalbn
    fcvt.s.d fa0, fa0
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

ldexpf.ilp32:
    addi sp, sp, -16
    sw ra, 12(sp)
    mv a2, a1
    fmv.w.x fa5, a0
    fcvt.d.s fa5, fa5
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    call scalbn
    fmvp.d.x fa5, a0, a1
    fcvt.s.d fa5, fa5
    fmv.x.w a0, fa5
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

__lasm_exp:
    feq.d a0, fa0, fa0
    beqz a0, .l470_0
    lui a0, %hi(.l470_1)
    fld fa5, %lo(.l470_1)(a0)
    flt.d a0, fa5, fa0
    fli.d fa5, inf
    bnez a0, .l470_2
    lui a0, %hi(.l470_3)
    fld fa5, %lo(.l470_3)(a0)
    flt.d a0, fa0, fa5
    fcvt.d.w fa5, zero
    beqz a0, .l470_4
.l470_2:
    fmv.d fa0, fa5
    ret
.l470_4:
    lui a0, %hi(.l470_5)
    fld fa5, %lo(.l470_5)(a0)
    fmul.d fa4, fa0, fa5
    fli.d fa5, 0.5
    fadd.d fa4, fa4, fa5
    fround.d fa3, fa4, rdn
    lui a0, %hi(.l470_6)
    fld fa2, %lo(.l470_6)(a0)
    lui a0, %hi(.l470_7)
    fld ft0, %lo(.l470_7)(a0)
    fcvt.w.d a0, fa4, rdn
    fmul.d fa4, fa3, fa2
    fadd.d fa4, fa0, fa4
    fmul.d fa2, fa3, ft0
    fadd.d fa0, fa2, fa4
    fsub.d ft0, fa0, fa4
    fsub.d ft1, fa0, ft0
    lui a1, %hi(.l470_8)
    fld ft2, %lo(.l470_8)(a1)
    fsub.d fa4, fa4, ft1
    fsub.d fa2, fa2, ft0
    fadd.d fa4, fa2, fa4
    fmul.d fa3, fa3, ft2
    fadd.d fa3, fa1, fa3
    fadd.d fa4, fa3, fa4
    fadd.d fa3, fa0, fa4
    fsub.d fa2, fa0, fa3
    fadd.d fa4, fa4, fa2
    fmul.d fa2, fa3, fa3
    lui a1, %hi(.l470_9)
    fld fa1, %lo(.l470_9)(a1)
    lui a1, %hi(.l470_10)
    fld fa0, %lo(.l470_10)(a1)
    lui a1, %hi(.l470_11)
    fld ft0, %lo(.l470_11)(a1)
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, ft0
    lui a1, %hi(.l470_12)
    fld fa0, %lo(.l470_12)(a1)
    lui a1, %hi(.l470_13)
    fld ft0, %lo(.l470_13)(a1)
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, ft0
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, fa5
    fmul.d fa2, fa2, fa1
    andi a1, a0, 31
    slli a1, a1, 4
    lui a2, %hi(__lasm_exp_table)
    addi a2, a2, %lo(__lasm_exp_table)
    add a1, a2, a1
    fld fa1, 0(a1)
    fld fa0, 8(a1)
    fadd.d fa4, fa4, fa2
    fadd.d fa2, fa3, fa4
    fsub.d fa3, fa3, fa2
    lui a1, %hi(.l470_14)
    fld ft0, %lo(.l470_14)(a1)
    fadd.d fa3, fa4, fa3
    srai a0, a0, 5
    fmul.d ft1, fa2, fa1
    fmul.d fa4, fa1, ft0
    fmul.d ft0, fa2, ft0
    fsub.d ft2, fa4, fa1
    fsub.d fa4, fa4, ft2
    fsub.d ft2, ft0, fa2
    fsub.d ft0, ft0, ft2
    fsub.d ft2, fa1, fa4
    fsub.d ft3, fa2, ft0
    fmul.d ft4, ft0, fa4
    fsub.d ft4, ft4, ft1
    fmul.d fa4, ft3, fa4
    fadd.d fa4, fa4, ft4
    fmul.d ft0, ft0, ft2
    fadd.d fa4, ft0, fa4
    fmul.d ft0, ft3, ft2
    fadd.d ft0, ft0, fa4
    fadd.d fa4, fa1, ft1
    fsub.d ft2, fa1, fa4
    fadd.d ft1, ft1, ft2
    fadd.d ft0, fa0, ft0
    fmul.d fa3, fa3, fa1
    fmul.d fa2, fa2, fa0
    fadd.d fa3, fa3, fa2
    fadd.d fa3, fa3, ft0
    fadd.d fa3, ft1, fa3
    li a1, -1022
    fadd.d fa0, fa4, fa3
    blt a1, a0, .l470_15
    fsub.d fa4, fa4, fa0
    fadd.d fa3, fa3, fa4
    li a1, 1
    sub a1, a1, a0
    slli a1, a1, 20
    fmvp.d.x fa1, zero, a1
    fadd.d fa4, fa0, fa1
    lui a1, %hi(.l470_16)
    fld ft0, %lo(.l470_16)(a1)
    fsub.d fa4, fa4, fa1
    fsub.d fa2, fa0, fa4
    fadd.d fa2, fa3, fa2
    fmul.d fa3, fa1, ft0
    fmul.d fa5, fa3, fa5
    flt.d a1, fa5, fa2
    beqz a1, .l470_17
    fadd.d fa0, fa3, fa4
    tail scalbn
.l470_17:
    fli.d fa5, 0.5
    fneg.d fa5, fa5
    fmul.d fa5, fa3, fa5
    flt.d a1, fa2, fa5
    beqz a1, .l470_18
    fsub.d fa0, fa4, fa3
.l470_15:
    tail scalbn
.l470_18:
    fmv.d fa0, fa4
    tail scalbn
.l470_0:
    fmv.d fa5, fa0
    j .l470_2
    .section .rodata
    .balign 8
.l470_1:
    .quad 0x4086300000000000
.l470_3:
    .quad 0xc087500000000000
.l470_5:
    .quad 0x40471547652b82fe
.l470_6:
    .quad 0xbf962e42fee00000
.l470_7:
    .quad 0xbd9a39ef35600000
.l470_8:
    .quad 0xbb993c7673007e5f
.l470_9:
    .quad 0x3f2a01a01a01a01a
.l470_10:
    .quad 0x3f56c16c16c16c17
.l470_11:
    .quad 0x3f81111111111111
.l470_12:
    .quad 0x3fa5555555555555
.l470_13:
    .quad 0x3fc5555555555555
.l470_14:
    .quad 0x41a0000002000000
.l470_16:
    .quad 0x3cb0000000000000
    .balign 4

__lasm_exp.ilp32:
    fmvp.d.x fa4, a0, a1
    feq.d a0, fa4, fa4
    beqz a0, .l471_0
    lui a0, %hi(.l471_1)
    fld fa5, %lo(.l471_1)(a0)
    flt.d a0, fa5, fa4
    fli.d fa5, inf
    bnez a0, .l471_2
    lui a0, %hi(.l471_3)
    fld fa5, %lo(.l471_3)(a0)
    flt.d a0, fa4, fa5
    fcvt.d.w fa5, zero
    beqz a0, .l471_4
.l471_2:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
.l471_4:
    lui a0, %hi(.l471_5)
    fld fa5, %lo(.l471_5)(a0)
    fmvp.d.x fa3, a2, a3
    fmul.d fa2, fa4, fa5
    fli.d fa5, 0.5
    fadd.d fa2, fa2, fa5
    fround.d fa1, fa2, rdn
    lui a0, %hi(.l471_6)
    fld fa0, %lo(.l471_6)(a0)
    lui a0, %hi(.l471_7)
    fld ft0, %lo(.l471_7)(a0)
    fcvt.w.d a2, fa2, rdn
    fmul.d fa2, fa1, fa0
    fadd.d fa4, fa4, fa2
    fmul.d fa2, fa1, ft0
    fadd.d fa0, fa2, fa4
    fsub.d ft0, fa0, fa4
    fsub.d ft1, fa0, ft0
    lui a0, %hi(.l471_8)
    fld ft2, %lo(.l471_8)(a0)
    fsub.d fa4, fa4, ft1
    fsub.d fa2, fa2, ft0
    fadd.d fa4, fa2, fa4
    fmul.d fa2, fa1, ft2
    fadd.d fa3, fa3, fa2
    fadd.d fa4, fa3, fa4
    fadd.d fa3, fa0, fa4
    fsub.d fa2, fa0, fa3
    fadd.d fa4, fa4, fa2
    fmul.d fa2, fa3, fa3
    lui a0, %hi(.l471_9)
    fld fa1, %lo(.l471_9)(a0)
    lui a0, %hi(.l471_10)
    fld fa0, %lo(.l471_10)(a0)
    lui a0, %hi(.l471_11)
    fld ft0, %lo(.l471_11)(a0)
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, ft0
    lui a0, %hi(.l471_12)
    fld fa0, %lo(.l471_12)(a0)
    lui a0, %hi(.l471_13)
    fld ft0, %lo(.l471_13)(a0)
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, ft0
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, fa5
    fmul.d fa2, fa2, fa1
    andi a0, a2, 31
    slli a0, a0, 4
    lui a1, %hi(__lasm_exp_table)
    addi a1, a1, %lo(__lasm_exp_table)
    add a0, a1, a0
    fld fa1, 0(a0)
    fld fa0, 8(a0)
    fadd.d fa4, fa4, fa2
    fadd.d fa2, fa3, fa4
    fsub.d fa3, fa3, fa2
    lui a0, %hi(.l471_14)
    fld ft0, %lo(.l471_14)(a0)
    fadd.d fa4, fa4, fa3
    srai a2, a2, 5
    fmul.d ft1, fa2, fa1
    fmul.d fa3, fa1, ft0
    fmul.d ft0, fa2, ft0
    fsub.d ft2, fa3, fa1
    fsub.d fa3, fa3, ft2
    fsub.d ft2, ft0, fa2
    fsub.d ft0, ft0, ft2
    fsub.d ft2, fa1, fa3
    fsub.d ft3, fa2, ft0
    fmul.d ft4, ft0, fa3
    fsub.d ft4, ft4, ft1
    fmul.d fa3, ft3, fa3
    fadd.d fa3, fa3, ft4
    fmul.d ft0, ft0, ft2
    fadd.d fa3, ft0, fa3
    fmul.d ft0, ft3, ft2
    fadd.d ft0, ft0, fa3
    fadd.d fa3, fa1, ft1
    fsub.d ft2, fa1, fa3
    fadd.d ft1, ft1, ft2
    fadd.d ft0, fa0, ft0
    fmul.d fa4, fa4, fa1
    fmul.d fa2, fa2, fa0
    fadd.d fa4, fa4, fa2
    fadd.d fa4, fa4, ft0
    fadd.d fa2, ft1, fa4
    li a0, -1022
    fadd.d fa4, fa3, fa2
    blt a0, a2, .l471_15
    fsub.d fa3, fa3, fa4
    fadd.d fa2, fa2, fa3
    li a0, 1
    sub a0, a0, a2
    slli a0, a0, 20
    fmvp.d.x fa1, zero, a0
    fadd.d fa3, fa4, fa1
    lui a0, %hi(.l471_16)
    fld fa0, %lo(.l471_16)(a0)
    fsub.d fa3, fa3, fa1
    fsub.d fa4, fa4, fa3
    fadd.d fa2, fa2, fa4
    fmul.d fa4, fa1, fa0
    fmul.d fa5, fa4, fa5
    flt.d a0, fa5, fa2
    beqz a0, .l471_17
    fadd.d fa4, fa4, fa3
    j .l471_15
.l471_17:
    fli.d fa5, 0.5
    fneg.d fa5, fa5
    fmul.d fa5, fa4, fa5
    flt.d a0, fa2, fa5
    beqz a0, .l471_18
    fsub.d fa4, fa3, fa4
    j .l471_15
.l471_18:
    fmv.d fa4, fa3
.l471_15:
    fmv.x.w a0, fa4
    fmvh.x.d a1, fa4
    tail scalbn
.l471_0:
    fmv.d fa5, fa4
    j .l471_2
    .section .rodata
    .balign 8
.l471_1:
    .quad 0x4086300000000000
.l471_3:
    .quad 0xc087500000000000
.l471_5:
    .quad 0x40471547652b82fe
.l471_6:
    .quad 0xbf962e42fee00000
.l471_7:
    .quad 0xbd9a39ef35600000
.l471_8:
    .quad 0xbb993c7673007e5f
.l471_9:
    .quad 0x3f2a01a01a01a01a
.l471_10:
    .quad 0x3f56c16c16c16c17
.l471_11:
    .quad 0x3f81111111111111
.l471_12:
    .quad 0x3fa5555555555555
.l471_13:
    .quad 0x3fc5555555555555
.l471_14:
    .quad 0x41a0000002000000
.l471_16:
    .quad 0x3cb0000000000000
    .balign 4

exp:
    fcvt.d.w fa1, zero
    tail __lasm_exp

exp.ilp32:
    li a2, 0
    li a3, 0
    tail __lasm_exp

exp2:
    addi sp, sp, -16
    sw ra, 12(sp)
    fsd fs0, 0(sp)
    lui a0, %hi(.l474_0)
    fld fa5, %lo(.l474_0)(a0)
    fabs.d fa4, fa0
    flt.d a0, fa5, fa4
    beqz a0, .l474_1
    fcvt.d.w fa1, zero
.l474_2:
    lw ra, 12(sp)
    fld fs0, 0(sp)
    addi sp, sp, 16
    tail __lasm_exp
.l474_1:
    fround.d fa5, fa0, rdn
    feq.d a0, fa5, fa0
    beqz a0, .l474_3
    fcvt.w.d a0, fa0, rtz
    fli.d fa0, 1.0
    j .l474_4
.l474_3:
    lui a0, %hi(.l474_5)
    fld fa5, %lo(.l474_5)(a0)
    fli.d fa4, 0.5
    fadd.d fa4, fa0, fa4
    fround.d fs0, fa4, rdn
    flt.d a0, fa5, fs0
    beqz a0, .l474_6
    lui a0, %hi(.l474_7)
    fld fa5, %lo(.l474_7)(a0)
    lui a0, %hi(.l474_8)
    fld fa4, %lo(.l474_8)(a0)
    fsub.d fa3, fa0, fs0
    fmul.d fa5, fa3, fa5
    fmul.d fa4, fa3, fa4
    fsub.d fa2, fa4, fa3
    lui a0, %hi(.l474_9)
    fld fa1, %lo(.l474_9)(a0)
    lui a0, %hi(.l474_10)
    fld fa0, %lo(.l474_10)(a0)
    fsub.d fa4, fa4, fa2
    fmul.d fa2, fa4, fa1
    fsub.d fa2, fa2, fa5
    fmul.d ft0, fa4, fa0
    fsub.d fa2, fa2, ft0
    fsub.d fa4, fa3, fa4
    fmul.d fa1, fa4, fa1
    lui a0, %hi(.l474_11)
    fld ft0, %lo(.l474_11)(a0)
    fadd.d fa2, fa1, fa2
    fmul.d fa4, fa4, fa0
    fsub.d fa4, fa2, fa4
    fmul.d fa3, fa3, ft0
    fcvt.d.w fa2, zero
    fadd.d fa3, fa3, fa2
    fadd.d fa4, fa3, fa4
    fadd.d fa0, fa5, fa4
    fsub.d fa5, fa5, fa0
    fadd.d fa1, fa4, fa5
    call __lasm_exp
    fcvt.w.d a0, fs0, rtz
.l474_4:
    lw ra, 12(sp)
    fld fs0, 0(sp)
    addi sp, sp, 16
    tail scalbn
.l474_6:
    lui a0, %hi(.l474_7)
    fld fa5, %lo(.l474_7)(a0)
    lui a0, %hi(.l474_8)
    fld fa4, %lo(.l474_8)(a0)
    fmul.d fa5, fa0, fa5
    fmul.d fa4, fa0, fa4
    fsub.d fa3, fa4, fa0
    fsub.d fa4, fa4, fa3
    lui a0, %hi(.l474_9)
    fld fa3, %lo(.l474_9)(a0)
    lui a0, %hi(.l474_10)
    fld fa2, %lo(.l474_10)(a0)
    fsub.d fa1, fa0, fa4
    fmul.d ft0, fa4, fa3
    fsub.d ft0, ft0, fa5
    fmul.d fa4, fa4, fa2
    fsub.d fa4, ft0, fa4
    fmul.d fa3, fa1, fa3
    lui a0, %hi(.l474_11)
    fld ft0, %lo(.l474_11)(a0)
    fadd.d fa4, fa3, fa4
    fmul.d fa3, fa1, fa2
    fsub.d fa4, fa4, fa3
    fmul.d fa3, fa0, ft0
    fcvt.d.w fa2, zero
    fadd.d fa3, fa3, fa2
    fadd.d fa4, fa3, fa4
    fadd.d fa0, fa5, fa4
    fsub.d fa5, fa5, fa0
    fadd.d fa1, fa4, fa5
    j .l474_2
    .section .rodata
    .balign 8
.l474_0:
    .quad 0x4091300000000000
.l474_5:
    .quad 0xc08fe00000000000
.l474_7:
    .quad 0x3fe62e42fefa39ef
.l474_8:
    .quad 0x41a0000002000000
.l474_9:
    .quad 0x3fe62e4300000000
.l474_10:
    .quad 0x3e205c6110000000
.l474_11:
    .quad 0x3c7abc9e3b39803f
    .balign 4

exp2.ilp32:
    lui a2, %hi(.l475_0)
    fld fa4, %lo(.l475_0)(a2)
    fmvp.d.x fa5, a0, a1
    fabs.d fa3, fa5
    flt.d a0, fa4, fa3
    beqz a0, .l475_1
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    li a2, 0
    li a3, 0
    tail __lasm_exp
.l475_1:
    fround.d fa4, fa5, rdn
    feq.d a0, fa4, fa5
    beqz a0, .l475_2
    fcvt.w.d a2, fa5, rtz
    lui a1, 261888
    li a0, 0
    tail scalbn
.l475_2:
    lui a0, %hi(.l475_3)
    fld fa4, %lo(.l475_3)(a0)
    fli.d fa3, 0.5
    fadd.d fa3, fa5, fa3
    fround.d fa2, fa3, rdn
    flt.d a0, fa4, fa2
    beqz a0, .l475_4
    addi sp, sp, -16
    sw ra, 12(sp)
    lui a0, %hi(.l475_5)
    fld fa4, %lo(.l475_5)(a0)
    lui a0, %hi(.l475_6)
    fld fa3, %lo(.l475_6)(a0)
    fsub.d fa5, fa5, fa2
    fmul.d fa4, fa5, fa4
    fmul.d fa3, fa5, fa3
    fsd fa2, 0(sp)
    fsub.d fa2, fa3, fa5
    lui a0, %hi(.l475_7)
    fld fa1, %lo(.l475_7)(a0)
    lui a0, %hi(.l475_8)
    fld fa0, %lo(.l475_8)(a0)
    fsub.d fa3, fa3, fa2
    fmul.d fa2, fa3, fa1
    fsub.d fa2, fa2, fa4
    fmul.d ft0, fa3, fa0
    fsub.d fa2, fa2, ft0
    fsub.d fa3, fa5, fa3
    fmul.d fa1, fa3, fa1
    lui a0, %hi(.l475_9)
    fld ft0, %lo(.l475_9)(a0)
    fadd.d fa2, fa1, fa2
    fmul.d fa3, fa3, fa0
    fsub.d fa3, fa2, fa3
    fmul.d fa5, fa5, ft0
    fcvt.d.w fa2, zero
    fadd.d fa5, fa5, fa2
    fadd.d fa5, fa5, fa3
    fadd.d fa3, fa4, fa5
    fsub.d fa4, fa4, fa3
    fadd.d fa5, fa5, fa4
    fmv.x.w a2, fa5
    fmvh.x.d a3, fa5
    fmv.x.w a0, fa3
    fmvh.x.d a1, fa3
    call __lasm_exp
    fld fa5, 0(sp)
    fcvt.w.d a2, fa5, rtz
    lw ra, 12(sp)
    addi sp, sp, 16
    tail scalbn
.l475_4:
    lui a0, %hi(.l475_5)
    fld fa4, %lo(.l475_5)(a0)
    lui a0, %hi(.l475_6)
    fld fa3, %lo(.l475_6)(a0)
    fmul.d fa4, fa5, fa4
    fmul.d fa3, fa5, fa3
    fsub.d fa2, fa3, fa5
    fsub.d fa3, fa3, fa2
    lui a0, %hi(.l475_7)
    fld fa2, %lo(.l475_7)(a0)
    lui a0, %hi(.l475_8)
    fld fa1, %lo(.l475_8)(a0)
    fsub.d fa0, fa5, fa3
    fmul.d ft0, fa3, fa2
    fsub.d ft0, ft0, fa4
    fmul.d fa3, fa3, fa1
    fsub.d fa3, ft0, fa3
    fmul.d fa2, fa0, fa2
    lui a0, %hi(.l475_9)
    fld ft0, %lo(.l475_9)(a0)
    fadd.d fa3, fa2, fa3
    fmul.d fa2, fa0, fa1
    fsub.d fa3, fa3, fa2
    fmul.d fa5, fa5, ft0
    fcvt.d.w fa2, zero
    fadd.d fa5, fa5, fa2
    fadd.d fa5, fa5, fa3
    fadd.d fa3, fa4, fa5
    fsub.d fa4, fa4, fa3
    fadd.d fa5, fa5, fa4
    fmv.x.w a2, fa5
    fmvh.x.d a3, fa5
    fmv.x.w a0, fa3
    fmvh.x.d a1, fa3
    tail __lasm_exp
    .section .rodata
    .balign 8
.l475_0:
    .quad 0x4091300000000000
.l475_3:
    .quad 0xc08fe00000000000
.l475_5:
    .quad 0x3fe62e42fefa39ef
.l475_6:
    .quad 0x41a0000002000000
.l475_7:
    .quad 0x3fe62e4300000000
.l475_8:
    .quad 0x3e205c6110000000
.l475_9:
    .quad 0x3c7abc9e3b39803f
    .balign 4

exp10:
    lui a0, %hi(.l476_0)
    fld fa5, %lo(.l476_0)(a0)
    fabs.d fa4, fa0
    flt.d a0, fa5, fa4
    beqz a0, .l476_1
    fli.d fa5, 3.0
    fmul.d fa0, fa0, fa5
    fcvt.d.w fa1, zero
    tail __lasm_exp
.l476_1:
    lui a0, %hi(.l476_2)
    fld fa5, %lo(.l476_2)(a0)
    lui a0, %hi(.l476_3)
    fld fa4, %lo(.l476_3)(a0)
    fmul.d fa5, fa0, fa5
    fmul.d fa4, fa0, fa4
    fsub.d fa3, fa4, fa0
    fsub.d fa4, fa4, fa3
    lui a0, %hi(.l476_4)
    fld fa3, %lo(.l476_4)(a0)
    lui a0, %hi(.l476_5)
    fld fa2, %lo(.l476_5)(a0)
    fsub.d fa1, fa0, fa4
    fmul.d ft0, fa4, fa3
    fsub.d ft0, ft0, fa5
    fmul.d fa4, fa4, fa2
    fadd.d fa4, fa4, ft0
    fmul.d fa3, fa1, fa3
    lui a0, %hi(.l476_6)
    fld ft0, %lo(.l476_6)(a0)
    fadd.d fa4, fa3, fa4
    fmul.d fa3, fa1, fa2
    fadd.d fa4, fa3, fa4
    fmul.d fa3, fa0, ft0
    fcvt.d.w fa2, zero
    fadd.d fa3, fa3, fa2
    fadd.d fa4, fa3, fa4
    fadd.d fa0, fa5, fa4
    fsub.d fa5, fa5, fa0
    fadd.d fa1, fa4, fa5
    tail __lasm_exp
    .section .rodata
    .balign 8
.l476_0:
    .quad 0x4079000000000000
.l476_2:
    .quad 0x40026bb1bbb55516
.l476_3:
    .quad 0x41a0000002000000
.l476_4:
    .quad 0x40026bb1b8000000
.l476_5:
    .quad 0x3e5daaa8b0000000
.l476_6:
    .quad 0xbcaf48ad494ea3e9
    .balign 4

exp10.ilp32:
    lui a2, %hi(.l477_0)
    fld fa4, %lo(.l477_0)(a2)
    fmvp.d.x fa5, a0, a1
    fabs.d fa3, fa5
    flt.d a0, fa4, fa3
    beqz a0, .l477_1
    fli.d fa4, 3.0
    fmul.d fa5, fa5, fa4
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    li a2, 0
    li a3, 0
    tail __lasm_exp
.l477_1:
    lui a0, %hi(.l477_2)
    fld fa4, %lo(.l477_2)(a0)
    lui a0, %hi(.l477_3)
    fld fa3, %lo(.l477_3)(a0)
    fmul.d fa4, fa5, fa4
    fmul.d fa3, fa5, fa3
    fsub.d fa2, fa3, fa5
    fsub.d fa3, fa3, fa2
    lui a0, %hi(.l477_4)
    fld fa2, %lo(.l477_4)(a0)
    lui a0, %hi(.l477_5)
    fld fa1, %lo(.l477_5)(a0)
    fsub.d fa0, fa5, fa3
    fmul.d ft0, fa3, fa2
    fsub.d ft0, ft0, fa4
    fmul.d fa3, fa3, fa1
    fadd.d fa3, fa3, ft0
    fmul.d fa2, fa0, fa2
    lui a0, %hi(.l477_6)
    fld ft0, %lo(.l477_6)(a0)
    fadd.d fa3, fa2, fa3
    fmul.d fa2, fa0, fa1
    fadd.d fa3, fa2, fa3
    fmul.d fa5, fa5, ft0
    fcvt.d.w fa2, zero
    fadd.d fa5, fa5, fa2
    fadd.d fa5, fa5, fa3
    fadd.d fa3, fa4, fa5
    fsub.d fa4, fa4, fa3
    fadd.d fa5, fa5, fa4
    fmv.x.w a2, fa5
    fmvh.x.d a3, fa5
    fmv.x.w a0, fa3
    fmvh.x.d a1, fa3
    tail __lasm_exp
    .section .rodata
    .balign 8
.l477_0:
    .quad 0x4079000000000000
.l477_2:
    .quad 0x40026bb1bbb55516
.l477_3:
    .quad 0x41a0000002000000
.l477_4:
    .quad 0x40026bb1b8000000
.l477_5:
    .quad 0x3e5daaa8b0000000
.l477_6:
    .quad 0xbcaf48ad494ea3e9
    .balign 4

__lasm_expm1:
    lui a0, %hi(.l478_0)
    fld fa5, %lo(.l478_0)(a0)
    fmul.d fa5, fa0, fa5
    fli.d fa4, 0.5
    fadd.d fa5, fa5, fa4
    fround.d fa3, fa5, rdn
    lui a0, %hi(.l478_1)
    fld fa2, %lo(.l478_1)(a0)
    lui a0, %hi(.l478_2)
    fld fa1, %lo(.l478_2)(a0)
    fcvt.w.d a0, fa5, rdn
    fmul.d fa5, fa3, fa2
    fadd.d fa5, fa0, fa5
    fmul.d fa2, fa3, fa1
    fadd.d fa1, fa2, fa5
    fsub.d fa0, fa1, fa5
    fsub.d ft0, fa1, fa0
    lui a1, %hi(.l478_3)
    fld ft1, %lo(.l478_3)(a1)
    fsub.d fa5, fa5, ft0
    fsub.d fa2, fa2, fa0
    fadd.d fa5, fa2, fa5
    fmul.d fa3, fa3, ft1
    fcvt.d.w fa2, zero
    fadd.d fa3, fa3, fa2
    fadd.d fa5, fa3, fa5
    fadd.d fa3, fa1, fa5
    fsub.d fa2, fa1, fa3
    fadd.d fa5, fa5, fa2
    fmul.d fa2, fa3, fa3
    lui a1, %hi(.l478_4)
    fld fa1, %lo(.l478_4)(a1)
    lui a1, %hi(.l478_5)
    fld fa0, %lo(.l478_5)(a1)
    lui a1, %hi(.l478_6)
    fld ft0, %lo(.l478_6)(a1)
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, ft0
    lui a1, %hi(.l478_7)
    fld fa0, %lo(.l478_7)(a1)
    lui a1, %hi(.l478_8)
    fld ft0, %lo(.l478_8)(a1)
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, ft0
    fmul.d fa1, fa3, fa1
    fadd.d fa4, fa1, fa4
    fmul.d fa4, fa2, fa4
    andi a1, a0, 31
    slli a1, a1, 4
    lui a2, %hi(__lasm_exp_table)
    addi a2, a2, %lo(__lasm_exp_table)
    add a1, a2, a1
    fld fa2, 0(a1)
    fld fa1, 8(a1)
    fadd.d fa5, fa5, fa4
    fadd.d fa4, fa3, fa5
    fsub.d fa3, fa3, fa4
    lui a1, %hi(.l478_9)
    fld fa0, %lo(.l478_9)(a1)
    fadd.d fa5, fa5, fa3
    srli a0, a0, 5
    fmul.d fa3, fa4, fa2
    fmul.d ft0, fa2, fa0
    fmul.d fa0, fa4, fa0
    fsub.d ft1, ft0, fa2
    fsub.d ft0, ft0, ft1
    fsub.d ft1, fa0, fa4
    fsub.d fa0, fa0, ft1
    fsub.d ft1, fa2, ft0
    fsub.d ft2, fa4, fa0
    fmul.d ft3, fa0, ft0
    fsub.d ft3, ft3, fa3
    fmul.d ft0, ft2, ft0
    fadd.d ft0, ft0, ft3
    fmul.d fa0, fa0, ft1
    fadd.d fa0, fa0, ft0
    fmul.d ft0, ft2, ft1
    fadd.d fa0, ft0, fa0
    fadd.d ft0, fa2, fa3
    fsub.d ft1, fa2, ft0
    fadd.d fa3, fa3, ft1
    fadd.d fa0, fa1, fa0
    fmul.d fa5, fa5, fa2
    fmul.d fa4, fa4, fa1
    fadd.d fa5, fa5, fa4
    fadd.d fa5, fa5, fa0
    fadd.d fa5, fa3, fa5
    addi a0, a0, 1023
    slli a0, a0, 20
    fmvp.d.x fa4, zero, a0
    fmul.d fa3, ft0, fa4
    fli.d fa2, -1.0
    fadd.d fa1, fa3, fa2
    fsub.d fa0, fa1, fa3
    fsub.d ft0, fa1, fa0
    fsub.d fa3, fa3, ft0
    fsub.d fa2, fa2, fa0
    fadd.d fa3, fa2, fa3
    fmul.d fa5, fa5, fa4
    fadd.d fa5, fa3, fa5
    fadd.d fa0, fa1, fa5
    fsub.d fa4, fa1, fa0
    fadd.d fa1, fa5, fa4
    ret
    .section .rodata
    .balign 8
.l478_0:
    .quad 0x40471547652b82fe
.l478_1:
    .quad 0xbf962e42fee00000
.l478_2:
    .quad 0xbd9a39ef35600000
.l478_3:
    .quad 0xbb993c7673007e5f
.l478_4:
    .quad 0x3f2a01a01a01a01a
.l478_5:
    .quad 0x3f56c16c16c16c17
.l478_6:
    .quad 0x3f81111111111111
.l478_7:
    .quad 0x3fa5555555555555
.l478_8:
    .quad 0x3fc5555555555555
.l478_9:
    .quad 0x41a0000002000000
    .balign 4

__lasm_expm1.ilp32:
    lui a3, %hi(.l479_0)
    fld fa5, %lo(.l479_0)(a3)
    fmvp.d.x fa4, a1, a2
    fmul.d fa5, fa4, fa5
    fli.d fa3, 0.5
    fadd.d fa5, fa5, fa3
    fround.d fa2, fa5, rdn
    lui a1, %hi(.l479_1)
    fld fa1, %lo(.l479_1)(a1)
    lui a1, %hi(.l479_2)
    fld fa0, %lo(.l479_2)(a1)
    fcvt.w.d a1, fa5, rdn
    fmul.d fa5, fa2, fa1
    fadd.d fa5, fa4, fa5
    fmul.d fa4, fa2, fa0
    fadd.d fa1, fa4, fa5
    fsub.d fa0, fa1, fa5
    fsub.d ft0, fa1, fa0
    lui a2, %hi(.l479_3)
    fld ft1, %lo(.l479_3)(a2)
    fsub.d fa5, fa5, ft0
    fsub.d fa4, fa4, fa0
    fadd.d fa5, fa4, fa5
    fmul.d fa4, fa2, ft1
    fcvt.d.w fa2, zero
    fadd.d fa4, fa4, fa2
    fadd.d fa5, fa4, fa5
    fadd.d fa4, fa1, fa5
    fsub.d fa2, fa1, fa4
    fadd.d fa5, fa5, fa2
    fmul.d fa2, fa4, fa4
    lui a2, %hi(.l479_4)
    fld fa1, %lo(.l479_4)(a2)
    lui a2, %hi(.l479_5)
    fld fa0, %lo(.l479_5)(a2)
    lui a2, %hi(.l479_6)
    fld ft0, %lo(.l479_6)(a2)
    fmul.d fa1, fa4, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa4, fa1
    fadd.d fa1, fa1, ft0
    lui a2, %hi(.l479_7)
    fld fa0, %lo(.l479_7)(a2)
    lui a2, %hi(.l479_8)
    fld ft0, %lo(.l479_8)(a2)
    fmul.d fa1, fa4, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa4, fa1
    fadd.d fa1, fa1, ft0
    fmul.d fa1, fa4, fa1
    fadd.d fa3, fa1, fa3
    fmul.d fa3, fa2, fa3
    andi a2, a1, 31
    slli a2, a2, 4
    lui a3, %hi(__lasm_exp_table)
    addi a3, a3, %lo(__lasm_exp_table)
    add a2, a3, a2
    fld fa2, 0(a2)
    fld fa1, 8(a2)
    fadd.d fa5, fa5, fa3
    fadd.d fa3, fa4, fa5
    fsub.d fa4, fa4, fa3
    lui a2, %hi(.l479_9)
    fld fa0, %lo(.l479_9)(a2)
    fadd.d fa5, fa5, fa4
    srli a1, a1, 5
    fmul.d fa4, fa3, fa2
    fmul.d ft0, fa2, fa0
    fmul.d fa0, fa3, fa0
    fsub.d ft1, ft0, fa2
    fsub.d ft0, ft0, ft1
    fsub.d ft1, fa0, fa3
    fsub.d fa0, fa0, ft1
    fsub.d ft1, fa2, ft0
    fsub.d ft2, fa3, fa0
    fmul.d ft3, fa0, ft0
    fsub.d ft3, ft3, fa4
    fmul.d ft0, ft2, ft0
    fadd.d ft0, ft0, ft3
    fmul.d fa0, fa0, ft1
    fadd.d fa0, fa0, ft0
    fmul.d ft0, ft2, ft1
    fadd.d fa0, ft0, fa0
    fadd.d ft0, fa2, fa4
    fsub.d ft1, fa2, ft0
    fadd.d fa4, fa4, ft1
    fadd.d fa0, fa1, fa0
    fmul.d fa5, fa5, fa2
    fmul.d fa3, fa3, fa1
    fadd.d fa5, fa5, fa3
    fadd.d fa5, fa5, fa0
    fadd.d fa5, fa4, fa5
    addi a1, a1, 1023
    slli a1, a1, 20
    fmvp.d.x fa4, zero, a1
    fmul.d fa3, ft0, fa4
    fli.d fa2, -1.0
    fadd.d fa1, fa3, fa2
    fsub.d fa0, fa1, fa3
    fsub.d ft0, fa1, fa0
    fsub.d fa3, fa3, ft0
    fsub.d fa2, fa2, fa0
    fadd.d fa3, fa2, fa3
    fmul.d fa5, fa5, fa4
    fadd.d fa5, fa3, fa5
    fadd.d fa4, fa1, fa5
    fsd fa4, 0(a0)
    fsub.d fa4, fa1, fa4
    fadd.d fa5, fa5, fa4
    fsd fa5, 8(a0)
    ret
    .section .rodata
    .balign 8
.l479_0:
    .quad 0x40471547652b82fe
.l479_1:
    .quad 0xbf962e42fee00000
.l479_2:
    .quad 0xbd9a39ef35600000
.l479_3:
    .quad 0xbb993c7673007e5f
.l479_4:
    .quad 0x3f2a01a01a01a01a
.l479_5:
    .quad 0x3f56c16c16c16c17
.l479_6:
    .quad 0x3f81111111111111
.l479_7:
    .quad 0x3fa5555555555555
.l479_8:
    .quad 0x3fc5555555555555
.l479_9:
    .quad 0x41a0000002000000
    .balign 4

expm1:
    fcvt.d.w fa5, zero
    flt.d a0, fa0, fa5
    flt.d a1, fa5, fa0
    or a0, a1, a0
    beqz a0, .l480_0
    lui a0, %hi(.l480_1)
    fld fa5, %lo(.l480_1)(a0)
    fabs.d fa4, fa0
    flt.d a0, fa4, fa5
    beqz a0, .l480_2
.l480_0:
    fmv.d fa5, fa0
.l480_3:
    fmv.d fa0, fa5
    ret
.l480_2:
    lui a0, %hi(.l480_4)
    fld fa5, %lo(.l480_4)(a0)
    flt.d a0, fa5, fa0
    beqz a0, .l480_5
    fcvt.d.w fa1, zero
    tail __lasm_exp
.l480_5:
    lui a0, %hi(.l480_6)
    fld fa5, %lo(.l480_6)(a0)
    flt.d a0, fa0, fa5
    fli.d fa5, -1.0
    bnez a0, .l480_3
    lui a0, %hi(.l480_7)
    fld fa5, %lo(.l480_7)(a0)
    flt.d a0, fa4, fa5
    beqz a0, .l480_8
    fmul.d fa5, fa0, fa0
    fli.d fa4, 0.5
    fmul.d fa4, fa5, fa4
    fadd.d fa3, fa4, fa0
    fsub.d fa2, fa0, fa3
    fadd.d fa4, fa4, fa2
    lui a0, %hi(.l480_9)
    fld fa2, %lo(.l480_9)(a0)
    lui a0, %hi(.l480_10)
    fld fa1, %lo(.l480_10)(a0)
    lui a0, %hi(.l480_11)
    fld ft0, %lo(.l480_11)(a0)
    fmul.d fa2, fa0, fa2
    fadd.d fa2, fa2, fa1
    fmul.d fa2, fa2, fa0
    fadd.d fa2, fa2, ft0
    lui a0, %hi(.l480_12)
    fld fa1, %lo(.l480_12)(a0)
    fmul.d fa2, fa2, fa0
    lui a0, %hi(.l480_13)
    fld ft0, %lo(.l480_13)(a0)
    fadd.d fa2, fa2, fa1
    fmul.d fa5, fa5, fa0
    fmul.d fa2, fa2, fa0
    fadd.d fa2, fa2, ft0
    fmul.d fa5, fa5, fa2
    fadd.d fa5, fa4, fa5
    fadd.d fa5, fa3, fa5
    j .l480_3
.l480_8:
    addi sp, sp, -16
    sw ra, 12(sp)
    call __lasm_expm1
    fmv.d fa5, fa0
    lw ra, 12(sp)
    addi sp, sp, 16
    j .l480_3
    .section .rodata
    .balign 8
.l480_1:
    .quad 0x3c90000000000000
.l480_4:
    .quad 0x4086280000000000
.l480_6:
    .quad 0xc044000000000000
.l480_7:
    .quad 0x3f761e4f765fd8ae
.l480_9:
    .quad 0x3f2a01a01a01a01a
.l480_10:
    .quad 0x3f56c16c16c16c17
.l480_11:
    .quad 0x3f81111111111111
.l480_12:
    .quad 0x3fa5555555555555
.l480_13:
    .quad 0x3fc5555555555555
    .balign 4

expm1.ilp32:
    fmvp.d.x fa5, a0, a1
    fcvt.d.w fa4, zero
    flt.d a0, fa5, fa4
    flt.d a1, fa4, fa5
    or a0, a1, a0
    beqz a0, .l481_0
    lui a0, %hi(.l481_1)
    fld fa3, %lo(.l481_1)(a0)
    fabs.d fa4, fa5
    flt.d a0, fa4, fa3
    beqz a0, .l481_2
.l481_0:
    fmv.d fa3, fa5
.l481_3:
    fmv.x.w a0, fa3
    fmvh.x.d a1, fa3
    ret
.l481_2:
    lui a0, %hi(.l481_4)
    fld fa3, %lo(.l481_4)(a0)
    flt.d a0, fa3, fa5
    beqz a0, .l481_5
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    li a2, 0
    li a3, 0
    tail __lasm_exp
.l481_5:
    lui a0, %hi(.l481_6)
    fld fa3, %lo(.l481_6)(a0)
    flt.d a0, fa5, fa3
    fli.d fa3, -1.0
    bnez a0, .l481_3
    lui a0, %hi(.l481_7)
    fld fa3, %lo(.l481_7)(a0)
    flt.d a0, fa4, fa3
    beqz a0, .l481_8
    fmul.d fa4, fa5, fa5
    fli.d fa3, 0.5
    fmul.d fa3, fa4, fa3
    fadd.d fa2, fa3, fa5
    fsub.d fa1, fa5, fa2
    fadd.d fa3, fa3, fa1
    lui a0, %hi(.l481_9)
    fld fa1, %lo(.l481_9)(a0)
    lui a0, %hi(.l481_10)
    fld fa0, %lo(.l481_10)(a0)
    lui a0, %hi(.l481_11)
    fld ft0, %lo(.l481_11)(a0)
    fmul.d fa1, fa5, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa1, fa5
    fadd.d fa1, fa1, ft0
    lui a0, %hi(.l481_12)
    fld fa0, %lo(.l481_12)(a0)
    fmul.d fa1, fa1, fa5
    lui a0, %hi(.l481_13)
    fld ft0, %lo(.l481_13)(a0)
    fadd.d fa1, fa1, fa0
    fmul.d fa4, fa4, fa5
    fmul.d fa5, fa1, fa5
    fadd.d fa5, fa5, ft0
    fmul.d fa5, fa4, fa5
    fadd.d fa5, fa3, fa5
    fadd.d fa3, fa2, fa5
    j .l481_3
.l481_8:
    addi sp, sp, -32
    sw ra, 28(sp)
    fmv.x.w a1, fa5
    fmvh.x.d a2, fa5
    addi a0, sp, 8
    call __lasm_expm1
    fld fa3, 8(sp)
    lw ra, 28(sp)
    addi sp, sp, 32
    j .l481_3
    .section .rodata
    .balign 8
.l481_1:
    .quad 0x3c90000000000000
.l481_4:
    .quad 0x4086280000000000
.l481_6:
    .quad 0xc044000000000000
.l481_7:
    .quad 0x3f761e4f765fd8ae
.l481_9:
    .quad 0x3f2a01a01a01a01a
.l481_10:
    .quad 0x3f56c16c16c16c17
.l481_11:
    .quad 0x3f81111111111111
.l481_12:
    .quad 0x3fa5555555555555
.l481_13:
    .quad 0x3fc5555555555555
    .balign 4

__lasm_log:
    fli.d fa5, min
    flt.d a0, fa0, fa5
    neg a1, a0
    andi a1, a1, -54
    beqz a0, .l482_0
    lui a0, %hi(.l482_1)
    fld fa5, %lo(.l482_1)(a0)
    fmul.d fa0, fa0, fa5
    fmul.d fa1, fa1, fa5
.l482_0:
    fmv.x.w a2, fa0
    fmvh.x.d a3, fa0
    lui a0, 786840
    add a4, a3, a0
    srai a0, a4, 20
    add a1, a1, a0
    lui a5, 1048320
    and a4, a4, a5
    sub a3, a3, a4
    fmvp.d.x fa5, a2, a3
    li a4, 1000
    fcvt.d.w fa4, zero
    blt a4, a0, .l482_2
    li a4, 1023
    sub a4, a4, a0
    slli a4, a4, 20
    fmvp.d.x fa4, zero, a4
    fmul.d fa4, fa1, fa4
.l482_2:
    fli.d fa3, 256.0
    fmul.d fa3, fa5, fa3
    fcvt.w.d a0, fa3, rtz
    addi a0, a0, -180
    li a4, 24
    mul a0, a0, a4
    lui a4, %hi(__lasm_log_table)
    addi a4, a4, %lo(__lasm_log_table)
    add a0, a4, a0
    fld fa3, 0(a0)
    lui a4, 1015808
    and a2, a2, a4
    fmvp.d.x fa2, a2, a3
    fmul.d fa1, fa3, fa2
    fli.d fa0, -1.0
    fadd.d fa1, fa1, fa0
    fsub.d fa5, fa5, fa2
    fmul.d fa5, fa5, fa3
    fadd.d fa2, fa5, fa1
    fsub.d fa0, fa2, fa1
    fsub.d ft0, fa0, fa2
    fadd.d fa1, fa1, ft0
    fsub.d fa5, fa5, fa0
    fadd.d fa5, fa5, fa1
    fmul.d fa4, fa4, fa3
    fadd.d fa4, fa4, fa5
    fadd.d fa5, fa2, fa4
    lui a2, %hi(.l482_3)
    fld fa3, %lo(.l482_3)(a2)
    fsub.d fa2, fa2, fa5
    fadd.d fa4, fa4, fa2
    fmul.d fa2, fa5, fa5
    fmul.d fa3, fa5, fa3
    fsub.d fa1, fa3, fa5
    fsub.d fa3, fa3, fa1
    fsub.d fa1, fa5, fa3
    fmul.d fa0, fa3, fa3
    fsub.d fa0, fa0, fa2
    fmul.d fa3, fa3, fa1
    fadd.d fa0, fa0, fa3
    fadd.d fa3, fa3, fa0
    lui a2, %hi(.l482_4)
    fld fa0, %lo(.l482_4)(a2)
    fmul.d fa1, fa1, fa1
    fadd.d fa3, fa1, fa3
    fmul.d fa1, fa5, fa2
    fmul.d fa0, fa5, fa0
    lui a2, %hi(.l482_5)
    fld ft0, %lo(.l482_5)(a2)
    fli.d ft1, 0.125
    fadd.d fa0, fa0, ft1
    fmul.d fa0, fa5, fa0
    fsub.d fa0, ft0, fa0
    lui a2, %hi(.l482_6)
    fld ft0, %lo(.l482_6)(a2)
    lui a2, %hi(.l482_7)
    fld ft1, %lo(.l482_7)(a2)
    fmul.d fa0, fa5, fa0
    fsub.d fa0, ft0, fa0
    fmul.d fa0, fa5, fa0
    fsub.d fa0, ft1, fa0
    fmul.d fa0, fa5, fa0
    lui a2, %hi(.l482_8)
    fld ft0, %lo(.l482_8)(a2)
    fli.d ft1, 0.25
    fsub.d fa0, ft1, fa0
    fmul.d fa0, fa5, fa0
    fsub.d fa0, ft0, fa0
    lui a2, %hi(.l482_9)
    fld ft0, %lo(.l482_9)(a2)
    fld ft1, 8(a0)
    fmul.d fa1, fa1, fa0
    fcvt.d.w fa0, a1
    fmul.d ft0, fa0, ft0
    fadd.d ft2, ft0, ft1
    fsub.d ft3, ft2, ft0
    fsub.d ft4, ft2, ft3
    fsub.d ft0, ft0, ft4
    fsub.d ft1, ft1, ft3
    fadd.d ft0, ft1, ft0
    fadd.d ft1, ft2, fa5
    fsub.d ft3, ft1, ft2
    fsub.d ft4, ft1, ft3
    fsub.d ft2, ft2, ft4
    fsub.d ft3, fa5, ft3
    fadd.d ft2, ft3, ft2
    fli.d ft3, 0.5
    fneg.d ft3, ft3
    fmul.d fa2, fa2, ft3
    fadd.d ft4, ft1, fa2
    fsub.d ft5, ft4, ft1
    fsub.d ft6, ft5, ft4
    fadd.d ft1, ft1, ft6
    fsub.d fa2, fa2, ft5
    fadd.d fa2, fa2, ft1
    lui a1, %hi(.l482_10)
    fld ft1, %lo(.l482_10)(a1)
    fld ft5, 16(a0)
    fadd.d ft0, ft0, ft2
    fadd.d fa2, ft0, fa2
    fmul.d fa0, fa0, ft1
    fadd.d fa0, fa0, ft5
    fadd.d fa0, fa0, fa4
    fmul.d fa5, fa5, fa4
    fsub.d fa5, fa0, fa5
    fmul.d fa4, fa3, ft3
    fadd.d fa5, fa5, fa4
    fadd.d fa5, fa2, fa5
    fadd.d fa4, ft4, fa1
    fsub.d fa3, fa4, ft4
    fsub.d fa2, fa3, fa4
    fadd.d fa2, ft4, fa2
    fsub.d fa3, fa1, fa3
    fadd.d fa3, fa3, fa2
    fadd.d fa5, fa5, fa3
    fadd.d fa0, fa4, fa5
    fsub.d fa4, fa4, fa0
    fadd.d fa1, fa5, fa4
    ret
    .section .rodata
    .balign 8
.l482_1:
    .quad 0x4350000000000000
.l482_3:
    .quad 0x41a0000002000000
.l482_4:
    .quad 0xbfbc71c71c71c71c
.l482_5:
    .quad 0x3fc2492492492492
.l482_6:
    .quad 0x3fc5555555555555
.l482_7:
    .quad 0x3fc999999999999a
.l482_8:
    .quad 0x3fd5555555555555
.l482_9:
    .quad 0x3fe62e42fefa2000
.l482_10:
    .quad 0x3d69ef35793c7673
    .balign 4

__lasm_log.ilp32:
    fmvp.d.x fa5, a3, a4
    fmvp.d.x fa4, a1, a2
    fli.d fa3, min
    flt.d a1, fa4, fa3
    neg a2, a1
    andi a2, a2, -54
    beqz a1, .l483_0
    lui a1, %hi(.l483_1)
    fld fa3, %lo(.l483_1)(a1)
    fmul.d fa4, fa4, fa3
    fmul.d fa5, fa5, fa3
.l483_0:
    fmv.x.w a3, fa4
    fmvh.x.d a4, fa4
    lui a1, 786840
    add a5, a4, a1
    srai a1, a5, 20
    add a2, a2, a1
    lui a6, 1048320
    and a5, a5, a6
    sub a4, a4, a5
    fmvp.d.x fa4, a3, a4
    li a5, 1000
    fcvt.d.w fa3, zero
    blt a5, a1, .l483_2
    li a5, 1023
    sub a5, a5, a1
    slli a5, a5, 20
    fmvp.d.x fa3, zero, a5
    fmul.d fa3, fa5, fa3
.l483_2:
    fli.d fa5, 256.0
    fmul.d fa5, fa4, fa5
    fcvt.w.d a1, fa5, rtz
    addi a1, a1, -180
    li a5, 24
    mul a1, a1, a5
    lui a5, %hi(__lasm_log_table)
    addi a5, a5, %lo(__lasm_log_table)
    add a1, a5, a1
    fld fa5, 0(a1)
    lui a5, 1015808
    and a3, a3, a5
    fmvp.d.x fa2, a3, a4
    fmul.d fa1, fa5, fa2
    fli.d fa0, -1.0
    fadd.d fa1, fa1, fa0
    fsub.d fa4, fa4, fa2
    fmul.d fa4, fa4, fa5
    fadd.d fa2, fa4, fa1
    fsub.d fa0, fa2, fa1
    fsub.d ft0, fa0, fa2
    fadd.d fa1, fa1, ft0
    fsub.d fa4, fa4, fa0
    fadd.d fa4, fa4, fa1
    fmul.d fa5, fa3, fa5
    fadd.d fa4, fa5, fa4
    fadd.d fa5, fa2, fa4
    lui a3, %hi(.l483_3)
    fld fa3, %lo(.l483_3)(a3)
    fsub.d fa2, fa2, fa5
    fadd.d fa4, fa4, fa2
    fmul.d fa2, fa5, fa5
    fmul.d fa3, fa5, fa3
    fsub.d fa1, fa3, fa5
    fsub.d fa3, fa3, fa1
    fsub.d fa1, fa5, fa3
    fmul.d fa0, fa3, fa3
    fsub.d fa0, fa0, fa2
    fmul.d fa3, fa3, fa1
    fadd.d fa0, fa0, fa3
    fadd.d fa3, fa3, fa0
    lui a3, %hi(.l483_4)
    fld fa0, %lo(.l483_4)(a3)
    fmul.d fa1, fa1, fa1
    fadd.d fa3, fa1, fa3
    fmul.d fa1, fa5, fa2
    fmul.d fa0, fa5, fa0
    lui a3, %hi(.l483_5)
    fld ft0, %lo(.l483_5)(a3)
    fli.d ft1, 0.125
    fadd.d fa0, fa0, ft1
    fmul.d fa0, fa5, fa0
    fsub.d fa0, ft0, fa0
    lui a3, %hi(.l483_6)
    fld ft0, %lo(.l483_6)(a3)
    lui a3, %hi(.l483_7)
    fld ft1, %lo(.l483_7)(a3)
    fmul.d fa0, fa5, fa0
    fsub.d fa0, ft0, fa0
    fmul.d fa0, fa5, fa0
    fsub.d fa0, ft1, fa0
    fmul.d fa0, fa5, fa0
    lui a3, %hi(.l483_8)
    fld ft0, %lo(.l483_8)(a3)
    fli.d ft1, 0.25
    fsub.d fa0, ft1, fa0
    fmul.d fa0, fa5, fa0
    fsub.d fa0, ft0, fa0
    lui a3, %hi(.l483_9)
    fld ft0, %lo(.l483_9)(a3)
    fld ft1, 8(a1)
    fmul.d fa1, fa1, fa0
    fcvt.d.w fa0, a2
    fmul.d ft0, fa0, ft0
    fadd.d ft2, ft0, ft1
    fsub.d ft3, ft2, ft0
    fsub.d ft4, ft2, ft3
    fsub.d ft0, ft0, ft4
    fsub.d ft1, ft1, ft3
    fadd.d ft0, ft1, ft0
    fadd.d ft1, ft2, fa5
    fsub.d ft3, ft1, ft2
    fsub.d ft4, ft1, ft3
    fsub.d ft2, ft2, ft4
    fsub.d ft3, fa5, ft3
    fadd.d ft2, ft3, ft2
    fli.d ft3, 0.5
    fneg.d ft3, ft3
    fmul.d fa2, fa2, ft3
    fadd.d ft4, ft1, fa2
    fsub.d ft5, ft4, ft1
    fsub.d ft6, ft5, ft4
    fadd.d ft1, ft1, ft6
    fsub.d fa2, fa2, ft5
    fadd.d fa2, fa2, ft1
    lui a2, %hi(.l483_10)
    fld ft1, %lo(.l483_10)(a2)
    fld ft5, 16(a1)
    fadd.d ft0, ft0, ft2
    fadd.d fa2, ft0, fa2
    fmul.d fa0, fa0, ft1
    fadd.d fa0, fa0, ft5
    fadd.d fa0, fa0, fa4
    fmul.d fa5, fa5, fa4
    fsub.d fa5, fa0, fa5
    fmul.d fa4, fa3, ft3
    fadd.d fa5, fa5, fa4
    fadd.d fa5, fa2, fa5
    fadd.d fa4, ft4, fa1
    fsub.d fa3, fa4, ft4
    fsub.d fa2, fa3, fa4
    fadd.d fa2, ft4, fa2
    fsub.d fa3, fa1, fa3
    fadd.d fa3, fa3, fa2
    fadd.d fa5, fa5, fa3
    fadd.d fa3, fa4, fa5
    fsd fa3, 0(a0)
    fsub.d fa4, fa4, fa3
    fadd.d fa5, fa5, fa4
    fsd fa5, 8(a0)
    ret
    .section .rodata
    .balign 8
.l483_1:
    .quad 0x4350000000000000
.l483_3:
    .quad 0x41a0000002000000
.l483_4:
    .quad 0xbfbc71c71c71c71c
.l483_5:
    .quad 0x3fc2492492492492
.l483_6:
    .quad 0x3fc5555555555555
.l483_7:
    .quad 0x3fc999999999999a
.l483_8:
    .quad 0x3fd5555555555555
.l483_9:
    .quad 0x3fe62e42fefa2000
.l483_10:
    .quad 0x3d69ef35793c7673
    .balign 4

log:
    fmv.d fa5, fa0
    fclass.d a0, fa0
    andi a0, a0, 96
    beqz a0, .l484_0
    addi sp, sp, -16
    sw ra, 12(sp)
    fcvt.d.w fa1, zero
    fmv.d fa0, fa5
    call __lasm_log
    lw ra, 12(sp)
    addi sp, sp, 16
    ret
.l484_0:
    fcvt.d.w fa4, zero
    feq.d a0, fa5, fa4
    flt.d a1, fa5, fa4
    fli.d fa0, nan
    bnez a1, .l484_1
    fmv.d fa0, fa5
.l484_1:
    bnez a0, .l484_2
    ret
.l484_2:
    fli.d fa5, inf
    fneg.d fa0, fa5
    ret

log.ilp32:
    fmvp.d.x fa4, a0, a1
    fclass.d a0, fa4
    andi a0, a0, 96
    beqz a0, .l485_0
    addi sp, sp, -32
    sw ra, 28(sp)
    fmv.x.w a1, fa4
    fmvh.x.d a2, fa4
    addi a0, sp, 8
    li a3, 0
    li a4, 0
    call __lasm_log
    fld fa5, 8(sp)
    lw ra, 28(sp)
    addi sp, sp, 32
    j .l485_1
.l485_0:
    fcvt.d.w fa5, zero
    feq.d a0, fa4, fa5
    flt.d a1, fa4, fa5
    fli.d fa5, nan
    bnez a1, .l485_2
    fmv.d fa5, fa4
.l485_2:
    beqz a0, .l485_1
    fli.d fa5, inf
    fneg.d fa5, fa5
.l485_1:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret

log2:
    fmv.d fa5, fa0
    fclass.d a0, fa0
    andi a0, a0, 96
    beqz a0, .l486_0
    addi sp, sp, -16
    sw ra, 12(sp)
    fcvt.d.w fa1, zero
    fmv.d fa0, fa5
    call __lasm_log
    lui a0, %hi(.l486_1)
    fld fa5, %lo(.l486_1)(a0)
    lui a0, %hi(.l486_2)
    fld fa4, %lo(.l486_2)(a0)
    fmul.d fa3, fa0, fa5
    fmul.d fa4, fa0, fa4
    fsub.d fa2, fa4, fa0
    fsub.d fa4, fa4, fa2
    lui a0, %hi(.l486_3)
    fld fa2, %lo(.l486_3)(a0)
    lui a0, %hi(.l486_4)
    fld ft0, %lo(.l486_4)(a0)
    fsub.d ft1, fa0, fa4
    fmul.d ft2, fa4, fa2
    fsub.d ft2, ft2, fa3
    fmul.d fa4, fa4, ft0
    fsub.d fa4, ft2, fa4
    fmul.d fa2, ft1, fa2
    lui a0, %hi(.l486_5)
    fld ft2, %lo(.l486_5)(a0)
    fadd.d fa4, fa2, fa4
    fmul.d fa2, ft1, ft0
    fsub.d fa4, fa4, fa2
    fmul.d fa2, fa0, ft2
    fmul.d fa5, fa1, fa5
    fadd.d fa5, fa2, fa5
    fadd.d fa5, fa5, fa4
    fadd.d fa0, fa3, fa5
    lw ra, 12(sp)
    addi sp, sp, 16
    ret
.l486_0:
    fcvt.d.w fa4, zero
    feq.d a0, fa5, fa4
    flt.d a1, fa5, fa4
    fli.d fa0, nan
    bnez a1, .l486_6
    fmv.d fa0, fa5
.l486_6:
    bnez a0, .l486_7
    ret
.l486_7:
    fli.d fa5, inf
    fneg.d fa0, fa5
    ret
    .section .rodata
    .balign 8
.l486_1:
    .quad 0x3ff71547652b82fe
.l486_2:
    .quad 0x41a0000002000000
.l486_3:
    .quad 0x3ff7154768000000
.l486_4:
    .quad 0x3e46a3e810000000
.l486_5:
    .quad 0x3c7777d0ffda0d24
    .balign 4

log2.ilp32:
    fmvp.d.x fa4, a0, a1
    fclass.d a0, fa4
    andi a0, a0, 96
    beqz a0, .l487_0
    addi sp, sp, -32
    sw ra, 28(sp)
    fmv.x.w a1, fa4
    fmvh.x.d a2, fa4
    addi a0, sp, 8
    li a3, 0
    li a4, 0
    call __lasm_log
    fld fa5, 8(sp)
    lui a0, %hi(.l487_1)
    fld fa4, %lo(.l487_1)(a0)
    lui a0, %hi(.l487_2)
    fld fa3, %lo(.l487_2)(a0)
    fmul.d fa2, fa5, fa4
    fmul.d fa3, fa5, fa3
    fsub.d fa1, fa3, fa5
    fsub.d fa3, fa3, fa1
    lui a0, %hi(.l487_3)
    fld fa1, %lo(.l487_3)(a0)
    lui a0, %hi(.l487_4)
    fld fa0, %lo(.l487_4)(a0)
    fsub.d ft0, fa5, fa3
    fmul.d ft1, fa3, fa1
    fsub.d ft1, ft1, fa2
    fmul.d fa3, fa3, fa0
    fsub.d fa3, ft1, fa3
    fmul.d fa1, ft0, fa1
    fadd.d fa3, fa1, fa3
    lui a0, %hi(.l487_5)
    fld fa1, %lo(.l487_5)(a0)
    fld ft1, 16(sp)
    fmul.d fa0, ft0, fa0
    fsub.d fa3, fa3, fa0
    fmul.d fa5, fa5, fa1
    fmul.d fa4, ft1, fa4
    fadd.d fa5, fa5, fa4
    fadd.d fa5, fa5, fa3
    fadd.d fa5, fa2, fa5
    lw ra, 28(sp)
    addi sp, sp, 32
    j .l487_6
.l487_0:
    fcvt.d.w fa5, zero
    feq.d a0, fa4, fa5
    flt.d a1, fa4, fa5
    fli.d fa5, nan
    bnez a1, .l487_7
    fmv.d fa5, fa4
.l487_7:
    beqz a0, .l487_6
    fli.d fa5, inf
    fneg.d fa5, fa5
.l487_6:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
    .section .rodata
    .balign 8
.l487_1:
    .quad 0x3ff71547652b82fe
.l487_2:
    .quad 0x41a0000002000000
.l487_3:
    .quad 0x3ff7154768000000
.l487_4:
    .quad 0x3e46a3e810000000
.l487_5:
    .quad 0x3c7777d0ffda0d24
    .balign 4

log10:
    fmv.d fa5, fa0
    fclass.d a0, fa0
    andi a0, a0, 96
    beqz a0, .l488_0
    addi sp, sp, -16
    sw ra, 12(sp)
    fcvt.d.w fa1, zero
    fmv.d fa0, fa5
    call __lasm_log
    lui a0, %hi(.l488_1)
    fld fa5, %lo(.l488_1)(a0)
    lui a0, %hi(.l488_2)
    fld fa4, %lo(.l488_2)(a0)
    fmul.d fa3, fa0, fa5
    fmul.d fa4, fa0, fa4
    fsub.d fa2, fa4, fa0
    fsub.d fa4, fa4, fa2
    lui a0, %hi(.l488_3)
    fld fa2, %lo(.l488_3)(a0)
    lui a0, %hi(.l488_4)
    fld ft0, %lo(.l488_4)(a0)
    fsub.d ft1, fa0, fa4
    fmul.d ft2, fa4, fa2
    fsub.d ft2, ft2, fa3
    fmul.d fa4, fa4, ft0
    fsub.d fa4, ft2, fa4
    fmul.d fa2, ft1, fa2
    lui a0, %hi(.l488_5)
    fld ft2, %lo(.l488_5)(a0)
    fadd.d fa4, fa2, fa4
    fmul.d fa2, ft1, ft0
    fsub.d fa4, fa4, fa2
    fmul.d fa2, fa0, ft2
    fmul.d fa5, fa1, fa5
    fadd.d fa5, fa2, fa5
    fadd.d fa5, fa5, fa4
    fadd.d fa0, fa3, fa5
    lw ra, 12(sp)
    addi sp, sp, 16
    ret
.l488_0:
    fcvt.d.w fa4, zero
    feq.d a0, fa5, fa4
    flt.d a1, fa5, fa4
    fli.d fa0, nan
    bnez a1, .l488_6
    fmv.d fa0, fa5
.l488_6:
    bnez a0, .l488_7
    ret
.l488_7:
    fli.d fa5, inf
    fneg.d fa0, fa5
    ret
    .section .rodata
    .balign 8
.l488_1:
    .quad 0x3fdbcb7b1526e50e
.l488_2:
    .quad 0x41a0000002000000
.l488_3:
    .quad 0x3fdbcb7b18000000
.l488_4:
    .quad 0x3e26c8d790000000
.l488_5:
    .quad 0x3c695355baaafad3
    .balign 4

log10.ilp32:
    fmvp.d.x fa4, a0, a1
    fclass.d a0, fa4
    andi a0, a0, 96
    beqz a0, .l489_0
    addi sp, sp, -32
    sw ra, 28(sp)
    fmv.x.w a1, fa4
    fmvh.x.d a2, fa4
    addi a0, sp, 8
    li a3, 0
    li a4, 0
    call __lasm_log
    fld fa5, 8(sp)
    lui a0, %hi(.l489_1)
    fld fa4, %lo(.l489_1)(a0)
    lui a0, %hi(.l489_2)
    fld fa3, %lo(.l489_2)(a0)
    fmul.d fa2, fa5, fa4
    fmul.d fa3, fa5, fa3
    fsub.d fa1, fa3, fa5
    fsub.d fa3, fa3, fa1
    lui a0, %hi(.l489_3)
    fld fa1, %lo(.l489_3)(a0)
    lui a0, %hi(.l489_4)
    fld fa0, %lo(.l489_4)(a0)
    fsub.d ft0, fa5, fa3
    fmul.d ft1, fa3, fa1
    fsub.d ft1, ft1, fa2
    fmul.d fa3, fa3, fa0
    fsub.d fa3, ft1, fa3
    fmul.d fa1, ft0, fa1
    fadd.d fa3, fa1, fa3
    lui a0, %hi(.l489_5)
    fld fa1, %lo(.l489_5)(a0)
    fld ft1, 16(sp)
    fmul.d fa0, ft0, fa0
    fsub.d fa3, fa3, fa0
    fmul.d fa5, fa5, fa1
    fmul.d fa4, ft1, fa4
    fadd.d fa5, fa5, fa4
    fadd.d fa5, fa5, fa3
    fadd.d fa5, fa2, fa5
    lw ra, 28(sp)
    addi sp, sp, 32
    j .l489_6
.l489_0:
    fcvt.d.w fa5, zero
    feq.d a0, fa4, fa5
    flt.d a1, fa4, fa5
    fli.d fa5, nan
    bnez a1, .l489_7
    fmv.d fa5, fa4
.l489_7:
    beqz a0, .l489_6
    fli.d fa5, inf
    fneg.d fa5, fa5
.l489_6:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
    .section .rodata
    .balign 8
.l489_1:
    .quad 0x3fdbcb7b1526e50e
.l489_2:
    .quad 0x41a0000002000000
.l489_3:
    .quad 0x3fdbcb7b18000000
.l489_4:
    .quad 0x3e26c8d790000000
.l489_5:
    .quad 0x3c695355baaafad3
    .balign 4

log1p:
    fli.d fa5, inf
    flt.d a0, fa0, fa5
    flt.d a1, fa5, fa0
    or a0, a1, a0
    beqz a0, .l490_0
    lui a0, %hi(.l490_1)
    fld fa5, %lo(.l490_1)(a0)
    fabs.d fa4, fa0
    flt.d a0, fa4, fa5
    bnez a0, .l490_0
    fli.d fa4, -1.0
    fle.d a0, fa0, fa4
    bnez a0, .l490_2
    addi sp, sp, -16
    sw ra, 12(sp)
    fli.d fa3, 1.0
    fadd.d fa5, fa0, fa3
    fadd.d fa4, fa5, fa4
    fsub.d fa2, fa4, fa5
    fadd.d fa3, fa2, fa3
    fsub.d fa4, fa0, fa4
    fadd.d fa1, fa4, fa3
    fmv.d fa0, fa5
    call __lasm_log
    lw ra, 12(sp)
    addi sp, sp, 16
.l490_0:
    ret
.l490_2:
    feq.d a0, fa0, fa4
    bnez a0, .l490_3
    fli.d fa0, nan
    ret
.l490_3:
    fli.d fa5, inf
    fneg.d fa0, fa5
    ret
    .section .rodata
    .balign 8
.l490_1:
    .quad 0x3c90000000000000
    .balign 4

log1p.ilp32:
    fmvp.d.x fa5, a0, a1
    fli.d fa4, inf
    flt.d a0, fa5, fa4
    flt.d a1, fa4, fa5
    or a0, a1, a0
    beqz a0, .l491_0
    lui a0, %hi(.l491_1)
    fld fa4, %lo(.l491_1)(a0)
    fabs.d fa3, fa5
    flt.d a0, fa3, fa4
    bnez a0, .l491_0
    fli.d fa4, -1.0
    fle.d a0, fa5, fa4
    bnez a0, .l491_2
    addi sp, sp, -32
    sw ra, 28(sp)
    fli.d fa3, 1.0
    fadd.d fa2, fa5, fa3
    fadd.d fa4, fa2, fa4
    fsub.d fa1, fa4, fa2
    fadd.d fa3, fa1, fa3
    fsub.d fa5, fa5, fa4
    fadd.d fa5, fa5, fa3
    fmv.x.w a3, fa5
    fmvh.x.d a4, fa5
    fmv.x.w a1, fa2
    fmvh.x.d a2, fa2
    addi a0, sp, 8
    call __lasm_log
    fld fa5, 8(sp)
    lw ra, 28(sp)
    addi sp, sp, 32
    j .l491_0
.l491_2:
    feq.d a0, fa5, fa4
    bnez a0, .l491_3
    fli.d fa5, nan
    j .l491_0
.l491_3:
    fli.d fa5, inf
    fneg.d fa5, fa5
.l491_0:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
    .section .rodata
    .balign 8
.l491_1:
    .quad 0x3c90000000000000
    .balign 4

pow:
    addi sp, sp, -48
    sw ra, 44(sp)
    sw s0, 40(sp)
    sw s1, 36(sp)
    fsd fs0, 24(sp)
    fsd fs1, 16(sp)
    fsd fs2, 8(sp)
    fmv.d fs0, fa0
    fli.d fa0, 1.0
    feq.d a0, fs0, fa0
    bnez a0, .l492_0
    fmv.d fs1, fa1
    fcvt.d.w fa5, zero
    feq.d a0, fa1, fa5
    bnez a0, .l492_0
    feq.d a0, fs1, fs1
    feq.d a1, fs0, fs0
    and a0, a1, a0
    beqz a0, .l492_1
    lui a0, %hi(.l492_2)
    fld fa5, %lo(.l492_2)(a0)
    li s0, 0
    fabs.d fs2, fs1
    fle.d a0, fa5, fs2
    fround.d fa4, fs1, rtz
    feq.d s1, fa4, fs1
    flt.d a1, fs2, fa5
    or s1, a0, s1
    beqz a1, .l492_3
    beqz s1, .l492_3
    fmv.d fa0, fs1
    call __fixdfdi
    andi s0, a0, 1
.l492_3:
    fli.d fa0, inf
    feq.d a0, fs2, fa0
    fabs.d fa5, fs0
    beqz a0, .l492_4
    fli.d fa3, 1.0
    feq.d a0, fa5, fa3
    fcvt.d.w fa4, zero
    bnez a0, .l492_5
    flt.d a0, fa3, fa5
    flt.d a1, fa4, fs1
    xori a1, a1, 1
    bne a0, a1, .l492_0
    fmv.d fa0, fa4
    j .l492_0
.l492_4:
    fcvt.d.w fa4, zero
    feq.d a0, fs0, fa4
    bnez a0, .l492_6
    fli.d fa4, inf
    feq.d a0, fa5, fa4
    bnez a0, .l492_6
    fcvt.d.w fa4, zero
    flt.d a0, fs0, fa4
    xori a1, s1, 1
    and a0, a0, a1
    fli.d fa0, nan
    bnez a0, .l492_0
    fli.d fa0, 1.0
    feq.d a0, fa5, fa0
    bnez a0, .l492_7
    lui a0, %hi(.l492_8)
    fld fa4, %lo(.l492_8)(a0)
    flt.d a0, fa4, fs2
    beqz a0, .l492_9
    fli.d fa4, 1.0
    flt.d a0, fa4, fa5
    fcvt.d.w fa5, zero
    flt.d a1, fa5, fs1
    xori a1, a1, 1
    fli.d fa0, inf
    bne a0, a1, .l492_7
    fmv.d fa0, fa5
    j .l492_7
.l492_5:
    fli.d fa0, 1.0
    j .l492_0
.l492_6:
    fcvt.d.w fa5, zero
    feq.d a0, fs0, fa5
    flt.d a1, fs1, fa5
    xori a1, a1, 1
    bne a0, a1, .l492_10
    fmv.d fa0, fa5
.l492_10:
    beqz s0, .l492_0
    fsgnj.d fa0, fa0, fs0
    j .l492_0
.l492_9:
    fcvt.d.w fs2, zero
    fmv.d fa0, fa5
    fmv.d fa1, fs2
    call __lasm_log
    lui a0, %hi(.l492_11)
    fld fa5, %lo(.l492_11)(a0)
    fmul.d fa4, fa0, fs1
    fmul.d fa3, fa0, fa5
    fmul.d fa5, fs1, fa5
    fsub.d fa2, fa3, fa0
    fsub.d fa3, fa3, fa2
    fsub.d fa2, fa5, fs1
    fsub.d fa5, fa5, fa2
    fsub.d fa2, fa0, fa3
    fsub.d ft0, fs1, fa5
    fmul.d ft1, fa5, fa3
    fsub.d ft1, ft1, fa4
    fmul.d fa3, ft0, fa3
    fadd.d fa3, fa3, ft1
    fmul.d fa5, fa5, fa2
    fadd.d fa5, fa5, fa3
    fmul.d fa3, ft0, fa2
    fadd.d fa5, fa3, fa5
    fmul.d fa3, fa0, fs2
    fmul.d fa2, fa1, fs1
    fadd.d fa3, fa3, fa2
    fadd.d fa5, fa3, fa5
    fadd.d fa0, fa4, fa5
    fsub.d fa4, fa4, fa0
    fadd.d fa1, fa5, fa4
    call __lasm_exp
.l492_7:
    fcvt.d.w fa5, zero
    flt.d a0, fs0, fa5
    and a0, a0, s0
    beqz a0, .l492_0
    fneg.d fa0, fa0
.l492_0:
    lw ra, 44(sp)
    lw s0, 40(sp)
    lw s1, 36(sp)
    fld fs0, 24(sp)
    fld fs1, 16(sp)
    fld fs2, 8(sp)
    addi sp, sp, 48
    ret
.l492_1:
    fadd.d fa0, fs0, fs1
    j .l492_0
    .section .rodata
    .balign 8
.l492_2:
    .quad 0x4340000000000000
.l492_8:
    .quad 0x4400000000000000
.l492_11:
    .quad 0x41a0000002000000
    .balign 4

pow.ilp32:
    fmvp.d.x fa3, a0, a1
    fli.d fa5, 1.0
    feq.d a0, fa3, fa5
    bnez a0, .l493_0
    fmvp.d.x fa1, a2, a3
    fcvt.d.w fa4, zero
    feq.d a0, fa1, fa4
    bnez a0, .l493_0
    feq.d a0, fa1, fa1
    feq.d a1, fa3, fa3
    and a0, a1, a0
    beqz a0, .l493_1
    addi sp, sp, -64
    sw ra, 60(sp)
    sw s0, 56(sp)
    sw s1, 52(sp)
    lui a0, %hi(.l493_2)
    fld fa5, %lo(.l493_2)(a0)
    li s0, 0
    fabs.d fa2, fa1
    fle.d a0, fa5, fa2
    fround.d fa4, fa1, rtz
    feq.d s1, fa4, fa1
    flt.d a1, fa2, fa5
    or s1, a0, s1
    beqz a1, .l493_3
    beqz s1, .l493_3
    fmv.x.w a0, fa1
    fmvh.x.d a1, fa1
    fsd fa3, 24(sp)
    fsd fa1, 16(sp)
    fsd fa2, 8(sp)
    call __fixdfdi
    fld fa2, 8(sp)
    fld fa1, 16(sp)
    fld fa3, 24(sp)
    andi s0, a0, 1
.l493_3:
    fli.d fa5, inf
    feq.d a0, fa2, fa5
    fabs.d fa4, fa3
    beqz a0, .l493_4
    fli.d fa2, 1.0
    feq.d a0, fa4, fa2
    fcvt.d.w fa3, zero
    bnez a0, .l493_5
    flt.d a0, fa2, fa4
    flt.d a1, fa3, fa1
    xori a1, a1, 1
    bne a0, a1, .l493_6
    fmv.d fa5, fa3
    j .l493_6
.l493_4:
    fcvt.d.w fa5, zero
    feq.d a0, fa3, fa5
    bnez a0, .l493_7
    fli.d fa5, inf
    feq.d a0, fa4, fa5
    bnez a0, .l493_7
    fcvt.d.w fa5, zero
    flt.d a0, fa3, fa5
    xori a1, s1, 1
    and a0, a0, a1
    fli.d fa5, nan
    bnez a0, .l493_6
    fli.d fa5, 1.0
    feq.d a0, fa4, fa5
    bnez a0, .l493_8
    lui a0, %hi(.l493_9)
    fld fa5, %lo(.l493_9)(a0)
    flt.d a0, fa5, fa2
    beqz a0, .l493_10
    fli.d fa5, 1.0
    flt.d a0, fa5, fa4
    fcvt.d.w fa4, zero
    flt.d a1, fa4, fa1
    xori a1, a1, 1
    fli.d fa5, inf
    bne a0, a1, .l493_8
    fmv.d fa5, fa4
    j .l493_8
.l493_5:
    fli.d fa5, 1.0
    j .l493_6
.l493_7:
    fcvt.d.w fa4, zero
    feq.d a0, fa3, fa4
    flt.d a1, fa1, fa4
    xori a1, a1, 1
    fli.d fa5, inf
    bne a0, a1, .l493_11
    fmv.d fa5, fa4
.l493_11:
    beqz s0, .l493_6
    fsgnj.d fa5, fa5, fa3
    j .l493_6
.l493_10:
    fmv.x.w a1, fa4
    fmvh.x.d a2, fa4
    addi a0, sp, 32
    li a3, 0
    li a4, 0
    fsd fa3, 24(sp)
    fsd fa1, 16(sp)
    call __lasm_log
    fld fa5, 32(sp)
    lui a0, %hi(.l493_12)
    fld fa4, %lo(.l493_12)(a0)
    fld ft0, 16(sp)
    fmul.d fa3, fa5, ft0
    fmul.d fa2, fa5, fa4
    fmul.d fa4, ft0, fa4
    fsub.d fa1, fa2, fa5
    fsub.d fa2, fa2, fa1
    fsub.d fa1, fa4, ft0
    fsub.d fa4, fa4, fa1
    fsub.d fa1, fa5, fa2
    fsub.d fa0, ft0, fa4
    fmv.d ft1, ft0
    fmul.d ft0, fa4, fa2
    fsub.d ft0, ft0, fa3
    fmul.d fa2, fa0, fa2
    fadd.d fa2, fa2, ft0
    fmul.d fa4, fa4, fa1
    fadd.d fa4, fa4, fa2
    fmul.d fa2, fa0, fa1
    fld fa1, 40(sp)
    fadd.d fa4, fa2, fa4
    fcvt.d.w fa2, zero
    fmul.d fa5, fa5, fa2
    fmul.d fa2, fa1, ft1
    fadd.d fa5, fa5, fa2
    fadd.d fa5, fa5, fa4
    fadd.d fa4, fa3, fa5
    fsub.d fa3, fa3, fa4
    fadd.d fa5, fa5, fa3
    fmv.x.w a2, fa5
    fmvh.x.d a3, fa5
    fmv.x.w a0, fa4
    fmvh.x.d a1, fa4
    call __lasm_exp
    fld fa3, 24(sp)
    fmvp.d.x fa5, a0, a1
.l493_8:
    fcvt.d.w fa4, zero
    flt.d a0, fa3, fa4
    and a0, a0, s0
    beqz a0, .l493_6
    fneg.d fa5, fa5
.l493_6:
    lw ra, 60(sp)
    lw s0, 56(sp)
    lw s1, 52(sp)
    addi sp, sp, 64
.l493_0:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
.l493_1:
    fadd.d fa5, fa3, fa1
    j .l493_0
    .section .rodata
    .balign 8
.l493_2:
    .quad 0x4340000000000000
.l493_9:
    .quad 0x4400000000000000
.l493_12:
    .quad 0x41a0000002000000
    .balign 4

cbrt:
    addi sp, sp, -16
    sw ra, 12(sp)
    fsd fs0, 0(sp)
    fmv.d fs0, fa0
    fcvt.d.w fa5, zero
    feq.d a0, fa0, fa5
    bnez a0, .l494_0
    fabs.d fa0, fs0
    fli.d fa5, inf
    flt.d a0, fa0, fa5
    beqz a0, .l494_0
    fcvt.d.w fa1, zero
    call __lasm_log
    lui a0, %hi(.l494_1)
    fld fa5, %lo(.l494_1)(a0)
    lui a0, %hi(.l494_2)
    fld fa4, %lo(.l494_2)(a0)
    fmul.d fa3, fa0, fa5
    fmul.d fa4, fa0, fa4
    fsub.d fa2, fa4, fa0
    fsub.d fa4, fa4, fa2
    lui a0, %hi(.l494_3)
    fld fa2, %lo(.l494_3)(a0)
    lui a0, %hi(.l494_4)
    fld ft0, %lo(.l494_4)(a0)
    fsub.d ft1, fa0, fa4
    fmul.d ft2, fa4, fa2
    fsub.d ft2, ft2, fa3
    fmul.d fa4, fa4, ft0
    fsub.d fa4, ft2, fa4
    fmul.d fa2, ft1, fa2
    lui a0, %hi(.l494_5)
    fld ft2, %lo(.l494_5)(a0)
    fadd.d fa4, fa2, fa4
    fmul.d fa2, ft1, ft0
    fsub.d fa4, fa4, fa2
    fmul.d fa2, fa0, ft2
    fmul.d fa5, fa1, fa5
    fadd.d fa5, fa2, fa5
    fadd.d fa5, fa5, fa4
    fadd.d fa0, fa3, fa5
    fsub.d fa4, fa3, fa0
    fadd.d fa1, fa5, fa4
    call __lasm_exp
    fsgnj.d fa0, fa0, fs0
    j .l494_6
.l494_0:
    fmv.d fa0, fs0
.l494_6:
    lw ra, 12(sp)
    fld fs0, 0(sp)
    addi sp, sp, 16
    ret
    .section .rodata
    .balign 8
.l494_1:
    .quad 0x3fd5555555555555
.l494_2:
    .quad 0x41a0000002000000
.l494_3:
    .quad 0x3fd5555558000000
.l494_4:
    .quad 0x3e25555558000000
.l494_5:
    .quad 0x3c75555555555555
    .balign 4

cbrt.ilp32:
    fmvp.d.x fa3, a0, a1
    fcvt.d.w fa5, zero
    feq.d a0, fa3, fa5
    bnez a0, .l495_0
    fabs.d fa5, fa3
    fli.d fa4, inf
    flt.d a0, fa5, fa4
    beqz a0, .l495_0
    addi sp, sp, -32
    sw ra, 28(sp)
    fmv.x.w a1, fa5
    fmvh.x.d a2, fa5
    addi a0, sp, 8
    li a3, 0
    li a4, 0
    fsd fa3, 0(sp)
    call __lasm_log
    fld fa5, 8(sp)
    lui a0, %hi(.l495_1)
    fld fa4, %lo(.l495_1)(a0)
    lui a0, %hi(.l495_2)
    fld fa3, %lo(.l495_2)(a0)
    fmul.d fa2, fa5, fa4
    fmul.d fa3, fa5, fa3
    fsub.d fa1, fa3, fa5
    fsub.d fa3, fa3, fa1
    lui a0, %hi(.l495_3)
    fld fa1, %lo(.l495_3)(a0)
    lui a0, %hi(.l495_4)
    fld fa0, %lo(.l495_4)(a0)
    fsub.d ft0, fa5, fa3
    fmul.d ft1, fa3, fa1
    fsub.d ft1, ft1, fa2
    fmul.d fa3, fa3, fa0
    fsub.d fa3, ft1, fa3
    fmul.d fa1, ft0, fa1
    fadd.d fa3, fa1, fa3
    lui a0, %hi(.l495_5)
    fld fa1, %lo(.l495_5)(a0)
    fld ft1, 16(sp)
    fmul.d fa0, ft0, fa0
    fsub.d fa3, fa3, fa0
    fmul.d fa5, fa5, fa1
    fmul.d fa4, ft1, fa4
    fadd.d fa5, fa5, fa4
    fadd.d fa5, fa5, fa3
    fadd.d fa4, fa2, fa5
    fsub.d fa3, fa2, fa4
    fadd.d fa5, fa5, fa3
    fmv.x.w a2, fa5
    fmvh.x.d a3, fa5
    fmv.x.w a0, fa4
    fmvh.x.d a1, fa4
    call __lasm_exp
    fmvp.d.x fa5, a0, a1
    fld fa4, 0(sp)
    fsgnj.d fa5, fa5, fa4
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    lw ra, 28(sp)
    addi sp, sp, 32
    ret
.l495_0:
    fmv.x.w a0, fa3
    fmvh.x.d a1, fa3
    ret
    .section .rodata
    .balign 8
.l495_1:
    .quad 0x3fd5555555555555
.l495_2:
    .quad 0x41a0000002000000
.l495_3:
    .quad 0x3fd5555558000000
.l495_4:
    .quad 0x3e25555558000000
.l495_5:
    .quad 0x3c75555555555555
    .balign 4

__lasm_half_exp:
    lui a0, %hi(.l496_0)
    fld fa5, %lo(.l496_0)(a0)
    fmul.d fa5, fa0, fa5
    fli.d fa4, 0.5
    fadd.d fa5, fa5, fa4
    fround.d fa3, fa5, rdn
    lui a0, %hi(.l496_1)
    fld fa2, %lo(.l496_1)(a0)
    lui a0, %hi(.l496_2)
    fld fa1, %lo(.l496_2)(a0)
    fcvt.w.d a0, fa5, rdn
    fmul.d fa5, fa3, fa2
    fadd.d fa5, fa0, fa5
    fmul.d fa2, fa3, fa1
    fadd.d fa1, fa2, fa5
    fsub.d fa0, fa1, fa5
    fsub.d ft0, fa1, fa0
    lui a1, %hi(.l496_3)
    fld ft1, %lo(.l496_3)(a1)
    fsub.d fa5, fa5, ft0
    fsub.d fa2, fa2, fa0
    fadd.d fa5, fa2, fa5
    fmul.d fa3, fa3, ft1
    fcvt.d.w fa2, zero
    fadd.d fa3, fa3, fa2
    fadd.d fa5, fa3, fa5
    fadd.d fa3, fa1, fa5
    fsub.d fa2, fa1, fa3
    fadd.d fa5, fa5, fa2
    fmul.d fa2, fa3, fa3
    lui a1, %hi(.l496_4)
    fld fa1, %lo(.l496_4)(a1)
    lui a1, %hi(.l496_5)
    fld fa0, %lo(.l496_5)(a1)
    lui a1, %hi(.l496_6)
    fld ft0, %lo(.l496_6)(a1)
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, ft0
    lui a1, %hi(.l496_7)
    fld fa0, %lo(.l496_7)(a1)
    lui a1, %hi(.l496_8)
    fld ft0, %lo(.l496_8)(a1)
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, ft0
    fmul.d fa1, fa3, fa1
    fadd.d fa4, fa1, fa4
    fmul.d fa4, fa2, fa4
    andi a1, a0, 31
    slli a1, a1, 4
    lui a2, %hi(__lasm_exp_table)
    addi a2, a2, %lo(__lasm_exp_table)
    add a1, a2, a1
    fld fa2, 0(a1)
    fld fa1, 8(a1)
    fadd.d fa5, fa5, fa4
    fadd.d fa4, fa3, fa5
    fsub.d fa3, fa3, fa4
    lui a1, %hi(.l496_9)
    fld fa0, %lo(.l496_9)(a1)
    fadd.d fa5, fa5, fa3
    srai a0, a0, 5
    fmul.d fa3, fa4, fa2
    fmul.d ft0, fa2, fa0
    fmul.d fa0, fa4, fa0
    fsub.d ft1, ft0, fa2
    fsub.d ft0, ft0, ft1
    fsub.d ft1, fa0, fa4
    fsub.d fa0, fa0, ft1
    fsub.d ft1, fa2, ft0
    fsub.d ft2, fa4, fa0
    fmul.d ft3, fa0, ft0
    fsub.d ft3, ft3, fa3
    fmul.d ft0, ft2, ft0
    fadd.d ft0, ft0, ft3
    fmul.d fa0, fa0, ft1
    fadd.d fa0, fa0, ft0
    fmul.d ft0, ft2, ft1
    fadd.d fa0, ft0, fa0
    fadd.d ft0, fa2, fa3
    fsub.d ft1, fa2, ft0
    fadd.d fa3, fa3, ft1
    fadd.d fa0, fa1, fa0
    fmul.d fa5, fa5, fa2
    fmul.d fa4, fa4, fa1
    fadd.d fa5, fa5, fa4
    fadd.d fa5, fa5, fa0
    fadd.d fa5, fa3, fa5
    fadd.d fa0, ft0, fa5
    addi a0, a0, -1
    tail scalbn
    .section .rodata
    .balign 8
.l496_0:
    .quad 0x40471547652b82fe
.l496_1:
    .quad 0xbf962e42fee00000
.l496_2:
    .quad 0xbd9a39ef35600000
.l496_3:
    .quad 0xbb993c7673007e5f
.l496_4:
    .quad 0x3f2a01a01a01a01a
.l496_5:
    .quad 0x3f56c16c16c16c17
.l496_6:
    .quad 0x3f81111111111111
.l496_7:
    .quad 0x3fa5555555555555
.l496_8:
    .quad 0x3fc5555555555555
.l496_9:
    .quad 0x41a0000002000000
    .balign 4

__lasm_half_exp.ilp32:
    lui a2, %hi(.l497_0)
    fld fa5, %lo(.l497_0)(a2)
    fmvp.d.x fa4, a0, a1
    fmul.d fa5, fa4, fa5
    fli.d fa3, 0.5
    fadd.d fa5, fa5, fa3
    fround.d fa2, fa5, rdn
    lui a0, %hi(.l497_1)
    fld fa1, %lo(.l497_1)(a0)
    lui a0, %hi(.l497_2)
    fld fa0, %lo(.l497_2)(a0)
    fcvt.w.d a0, fa5, rdn
    fmul.d fa5, fa2, fa1
    fadd.d fa5, fa4, fa5
    fmul.d fa4, fa2, fa0
    fadd.d fa1, fa4, fa5
    fsub.d fa0, fa1, fa5
    fsub.d ft0, fa1, fa0
    lui a1, %hi(.l497_3)
    fld ft1, %lo(.l497_3)(a1)
    fsub.d fa5, fa5, ft0
    fsub.d fa4, fa4, fa0
    fadd.d fa5, fa4, fa5
    fmul.d fa4, fa2, ft1
    fcvt.d.w fa2, zero
    fadd.d fa4, fa4, fa2
    fadd.d fa5, fa4, fa5
    fadd.d fa4, fa1, fa5
    fsub.d fa2, fa1, fa4
    fadd.d fa5, fa5, fa2
    fmul.d fa2, fa4, fa4
    lui a1, %hi(.l497_4)
    fld fa1, %lo(.l497_4)(a1)
    lui a1, %hi(.l497_5)
    fld fa0, %lo(.l497_5)(a1)
    lui a1, %hi(.l497_6)
    fld ft0, %lo(.l497_6)(a1)
    fmul.d fa1, fa4, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa4, fa1
    fadd.d fa1, fa1, ft0
    lui a1, %hi(.l497_7)
    fld fa0, %lo(.l497_7)(a1)
    lui a1, %hi(.l497_8)
    fld ft0, %lo(.l497_8)(a1)
    fmul.d fa1, fa4, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa4, fa1
    fadd.d fa1, fa1, ft0
    fmul.d fa1, fa4, fa1
    fadd.d fa3, fa1, fa3
    fmul.d fa3, fa2, fa3
    andi a1, a0, 31
    slli a1, a1, 4
    lui a2, %hi(__lasm_exp_table)
    addi a2, a2, %lo(__lasm_exp_table)
    add a1, a2, a1
    fld fa2, 0(a1)
    fld fa1, 8(a1)
    fadd.d fa5, fa5, fa3
    fadd.d fa3, fa4, fa5
    fsub.d fa4, fa4, fa3
    lui a1, %hi(.l497_9)
    fld fa0, %lo(.l497_9)(a1)
    fadd.d fa5, fa5, fa4
    srai a0, a0, 5
    fmul.d fa4, fa3, fa2
    fmul.d ft0, fa2, fa0
    fmul.d fa0, fa3, fa0
    fsub.d ft1, ft0, fa2
    fsub.d ft0, ft0, ft1
    fsub.d ft1, fa0, fa3
    fsub.d fa0, fa0, ft1
    fsub.d ft1, fa2, ft0
    fsub.d ft2, fa3, fa0
    fmul.d ft3, fa0, ft0
    fsub.d ft3, ft3, fa4
    fmul.d ft0, ft2, ft0
    fadd.d ft0, ft0, ft3
    fmul.d fa0, fa0, ft1
    fadd.d fa0, fa0, ft0
    fmul.d ft0, ft2, ft1
    fadd.d fa0, ft0, fa0
    fadd.d ft0, fa2, fa4
    fsub.d ft1, fa2, ft0
    fadd.d fa4, fa4, ft1
    fadd.d fa0, fa1, fa0
    fmul.d fa5, fa5, fa2
    fmul.d fa3, fa3, fa1
    fadd.d fa5, fa5, fa3
    fadd.d fa5, fa5, fa0
    fadd.d fa5, fa4, fa5
    fadd.d fa5, ft0, fa5
    addi a2, a0, -1
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    tail scalbn
    .section .rodata
    .balign 8
.l497_0:
    .quad 0x40471547652b82fe
.l497_1:
    .quad 0xbf962e42fee00000
.l497_2:
    .quad 0xbd9a39ef35600000
.l497_3:
    .quad 0xbb993c7673007e5f
.l497_4:
    .quad 0x3f2a01a01a01a01a
.l497_5:
    .quad 0x3f56c16c16c16c17
.l497_6:
    .quad 0x3f81111111111111
.l497_7:
    .quad 0x3fa5555555555555
.l497_8:
    .quad 0x3fc5555555555555
.l497_9:
    .quad 0x41a0000002000000
    .balign 4

sinh:
    addi sp, sp, -16
    sw ra, 12(sp)
    fsd fs0, 0(sp)
    fmv.d fs0, fa0
    fabs.d fa0, fa0
    fli.d fa5, inf
    flt.d a0, fa0, fa5
    beqz a0, .l498_0
    lui a0, %hi(.l498_1)
    fld fa5, %lo(.l498_1)(a0)
    flt.d a0, fa0, fa5
    bnez a0, .l498_0
    lui a0, %hi(.l498_2)
    fld fa5, %lo(.l498_2)(a0)
    flt.d a0, fa0, fa5
    beqz a0, .l498_3
    lui a0, %hi(.l498_4)
    fld fa5, %lo(.l498_4)(a0)
    lui a0, %hi(.l498_5)
    fld fa4, %lo(.l498_5)(a0)
    fmul.d fa3, fs0, fs0
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa4
    lui a0, %hi(.l498_6)
    fld fa4, %lo(.l498_6)(a0)
    fmul.d fa5, fa3, fa5
    lui a0, %hi(.l498_7)
    fld fa2, %lo(.l498_7)(a0)
    fadd.d fa5, fa5, fa4
    fmul.d fa4, fa3, fs0
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa2
    fmul.d fa5, fa4, fa5
    fadd.d fs0, fa5, fs0
.l498_0:
    fmv.d fa0, fs0
    j .l498_8
.l498_3:
    lui a0, %hi(.l498_9)
    fld fa5, %lo(.l498_9)(a0)
    flt.d a0, fa5, fa0
    beqz a0, .l498_10
    lui a0, %hi(.l498_11)
    fld fa5, %lo(.l498_11)(a0)
    flt.d a0, fa5, fa0
    fli.d fa5, inf
    bnez a0, .l498_12
    call __lasm_half_exp
    fmv.d fa5, fa0
    j .l498_12
.l498_10:
    call __lasm_expm1
    fli.d fa5, 1.0
    fadd.d fa4, fa0, fa5
    fsub.d fa3, fa4, fa0
    fsub.d fa2, fa4, fa3
    fsub.d fa2, fa0, fa2
    fsub.d fa5, fa5, fa3
    fadd.d fa5, fa5, fa2
    fcvt.d.w fa3, zero
    fadd.d fa3, fa1, fa3
    fadd.d fa5, fa3, fa5
    fadd.d fa3, fa4, fa5
    fsub.d fa4, fa4, fa3
    lui a0, %hi(.l498_13)
    fld fa2, %lo(.l498_13)(a0)
    fadd.d fa5, fa5, fa4
    fdiv.d fa4, fa0, fa3
    fmul.d ft0, fa3, fa4
    fmul.d ft1, fa4, fa2
    fmul.d fa2, fa3, fa2
    fsub.d ft2, ft1, fa4
    fsub.d ft1, ft1, ft2
    fsub.d ft2, fa2, fa3
    fsub.d fa2, fa2, ft2
    fsub.d ft2, fa4, ft1
    fsub.d ft3, fa3, fa2
    fmul.d ft4, fa2, ft1
    fsub.d ft4, ft4, ft0
    fmul.d ft1, ft1, ft3
    fadd.d ft1, ft1, ft4
    fmul.d fa2, fa2, ft2
    fadd.d fa2, fa2, ft1
    fmul.d ft1, ft3, ft2
    fadd.d fa2, ft1, fa2
    fsub.d ft0, fa0, ft0
    fsub.d fa2, ft0, fa2
    fadd.d fa2, fa1, fa2
    fmul.d fa5, fa4, fa5
    fsub.d fa5, fa2, fa5
    fdiv.d fa5, fa5, fa3
    fadd.d fa3, fa4, fa5
    fsub.d fa4, fa4, fa3
    fadd.d fa5, fa5, fa4
    fadd.d fa4, fa0, fa3
    fsub.d fa2, fa4, fa0
    fsub.d ft0, fa4, fa2
    fsub.d fa0, fa0, ft0
    fsub.d fa3, fa3, fa2
    fadd.d fa3, fa3, fa0
    fadd.d fa5, fa1, fa5
    fadd.d fa5, fa5, fa3
    fadd.d fa5, fa4, fa5
    fli.d fa4, 0.5
    fmul.d fa5, fa5, fa4
.l498_12:
    fsgnj.d fa0, fa5, fs0
.l498_8:
    lw ra, 12(sp)
    fld fs0, 0(sp)
    addi sp, sp, 16
    ret
    .section .rodata
    .balign 8
.l498_1:
    .quad 0x3e30000000000000
.l498_2:
    .quad 0x3f947ae147ae147b
.l498_4:
    .quad 0x3ec71de3a556c734
.l498_5:
    .quad 0x3f2a01a01a01a01a
.l498_6:
    .quad 0x3f81111111111111
.l498_7:
    .quad 0x3fc5555555555555
.l498_9:
    .quad 0x4044000000000000
.l498_11:
    .quad 0x4086380000000000
.l498_13:
    .quad 0x41a0000002000000
    .balign 4

sinh.ilp32:
    addi sp, sp, -32
    sw ra, 28(sp)
    fmvp.d.x fa1, a0, a1
    fabs.d fa5, fa1
    fli.d fa4, inf
    flt.d a0, fa5, fa4
    beqz a0, .l499_0
    lui a0, %hi(.l499_1)
    fld fa4, %lo(.l499_1)(a0)
    flt.d a0, fa5, fa4
    bnez a0, .l499_0
    lui a0, %hi(.l499_2)
    fld fa4, %lo(.l499_2)(a0)
    flt.d a0, fa5, fa4
    beqz a0, .l499_3
    lui a0, %hi(.l499_4)
    fld fa5, %lo(.l499_4)(a0)
    lui a0, %hi(.l499_5)
    fld fa4, %lo(.l499_5)(a0)
    fmul.d fa3, fa1, fa1
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa4
    lui a0, %hi(.l499_6)
    fld fa4, %lo(.l499_6)(a0)
    fmul.d fa5, fa3, fa5
    lui a0, %hi(.l499_7)
    fld fa2, %lo(.l499_7)(a0)
    fadd.d fa5, fa5, fa4
    fmul.d fa4, fa3, fa1
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa2
    fmul.d fa5, fa4, fa5
    fadd.d fa1, fa5, fa1
.l499_0:
    fmv.x.w a0, fa1
    fmvh.x.d a1, fa1
    j .l499_8
.l499_3:
    lui a0, %hi(.l499_9)
    fld fa4, %lo(.l499_9)(a0)
    flt.d a0, fa4, fa5
    beqz a0, .l499_10
    lui a0, %hi(.l499_11)
    fld fa4, %lo(.l499_11)(a0)
    flt.d a0, fa4, fa5
    fli.d fa4, inf
    bnez a0, .l499_12
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    fsd fa1, 0(sp)
    call __lasm_half_exp
    fld fa1, 0(sp)
    fmvp.d.x fa4, a0, a1
.l499_12:
    fsgnj.d fa5, fa4, fa1
    j .l499_13
.l499_10:
    fmv.x.w a1, fa5
    fmvh.x.d a2, fa5
    addi a0, sp, 8
    fsd fa1, 0(sp)
    call __lasm_expm1
    fld fa5, 8(sp)
    fld fa4, 16(sp)
    fli.d fa3, 1.0
    fadd.d fa2, fa5, fa3
    fsub.d fa1, fa2, fa5
    fsub.d fa0, fa2, fa1
    fsub.d fa0, fa5, fa0
    fsub.d fa3, fa3, fa1
    fadd.d fa3, fa3, fa0
    fcvt.d.w fa1, zero
    fadd.d fa1, fa4, fa1
    fadd.d fa3, fa1, fa3
    fadd.d fa1, fa2, fa3
    fsub.d fa2, fa2, fa1
    lui a0, %hi(.l499_14)
    fld fa0, %lo(.l499_14)(a0)
    fadd.d fa3, fa3, fa2
    fdiv.d fa2, fa5, fa1
    fmul.d ft0, fa1, fa2
    fmul.d ft1, fa2, fa0
    fmul.d fa0, fa1, fa0
    fsub.d ft2, ft1, fa2
    fsub.d ft1, ft1, ft2
    fsub.d ft2, fa0, fa1
    fsub.d fa0, fa0, ft2
    fsub.d ft2, fa2, ft1
    fsub.d ft3, fa1, fa0
    fmul.d ft4, fa0, ft1
    fsub.d ft4, ft4, ft0
    fmul.d ft1, ft1, ft3
    fadd.d ft1, ft1, ft4
    fmul.d fa0, fa0, ft2
    fadd.d fa0, fa0, ft1
    fmul.d ft1, ft3, ft2
    fadd.d fa0, ft1, fa0
    fsub.d ft0, fa5, ft0
    fsub.d fa0, ft0, fa0
    fadd.d fa0, fa4, fa0
    fmul.d fa3, fa2, fa3
    fsub.d fa3, fa0, fa3
    fdiv.d fa3, fa3, fa1
    fadd.d fa1, fa2, fa3
    fsub.d fa2, fa2, fa1
    fadd.d fa3, fa3, fa2
    fadd.d fa2, fa5, fa1
    fsub.d fa0, fa2, fa5
    fsub.d ft0, fa2, fa0
    fsub.d fa5, fa5, ft0
    fsub.d fa1, fa1, fa0
    fadd.d fa5, fa1, fa5
    fadd.d fa4, fa4, fa3
    fadd.d fa5, fa4, fa5
    fadd.d fa5, fa2, fa5
    fli.d fa4, 0.5
    fmul.d fa5, fa5, fa4
    fld fa4, 0(sp)
    fsgnj.d fa5, fa5, fa4
.l499_13:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
.l499_8:
    lw ra, 28(sp)
    addi sp, sp, 32
    ret
    .section .rodata
    .balign 8
.l499_1:
    .quad 0x3e30000000000000
.l499_2:
    .quad 0x3f947ae147ae147b
.l499_4:
    .quad 0x3ec71de3a556c734
.l499_5:
    .quad 0x3f2a01a01a01a01a
.l499_6:
    .quad 0x3f81111111111111
.l499_7:
    .quad 0x3fc5555555555555
.l499_9:
    .quad 0x4044000000000000
.l499_11:
    .quad 0x4086380000000000
.l499_14:
    .quad 0x41a0000002000000
    .balign 4

cosh:
    fabs.d fa0, fa0
    fli.d fa5, inf
    flt.d a0, fa0, fa5
    beqz a0, .l500_0
    lui a0, %hi(.l500_1)
    fld fa5, %lo(.l500_1)(a0)
    flt.d a0, fa5, fa0
    beqz a0, .l500_2
    lui a0, %hi(.l500_3)
    fld fa5, %lo(.l500_3)(a0)
    flt.d a0, fa5, fa0
    fli.d fa5, inf
    bnez a0, .l500_4
    tail __lasm_half_exp
.l500_0:
    fmv.d fa5, fa0
    j .l500_4
.l500_2:
    lui a0, %hi(.l500_5)
    fld fa5, %lo(.l500_5)(a0)
    fmul.d fa4, fa0, fa5
    fli.d fa5, 0.5
    fadd.d fa4, fa4, fa5
    fround.d fa3, fa4, rdn
    lui a0, %hi(.l500_6)
    fld fa2, %lo(.l500_6)(a0)
    lui a0, %hi(.l500_7)
    fld fa1, %lo(.l500_7)(a0)
    fcvt.w.d a0, fa4, rdn
    fmul.d fa4, fa3, fa2
    fadd.d fa4, fa0, fa4
    fmul.d fa2, fa3, fa1
    fadd.d fa1, fa2, fa4
    fsub.d fa0, fa1, fa4
    fsub.d ft0, fa0, fa1
    lui a1, %hi(.l500_8)
    fld ft1, %lo(.l500_8)(a1)
    fadd.d fa4, fa4, ft0
    fsub.d fa2, fa2, fa0
    fadd.d fa4, fa2, fa4
    fmul.d fa3, fa3, ft1
    fcvt.d.w fa2, zero
    fadd.d fa3, fa3, fa2
    fadd.d fa4, fa3, fa4
    fadd.d fa3, fa1, fa4
    fsub.d fa2, fa1, fa3
    fadd.d fa4, fa4, fa2
    fmul.d fa2, fa3, fa3
    lui a1, %hi(.l500_9)
    fld fa1, %lo(.l500_9)(a1)
    lui a1, %hi(.l500_10)
    fld fa0, %lo(.l500_10)(a1)
    lui a1, %hi(.l500_11)
    fld ft0, %lo(.l500_11)(a1)
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, ft0
    lui a1, %hi(.l500_12)
    fld fa0, %lo(.l500_12)(a1)
    lui a1, %hi(.l500_13)
    fld ft0, %lo(.l500_13)(a1)
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, ft0
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, fa5
    fmul.d fa2, fa2, fa1
    andi a1, a0, 31
    slli a1, a1, 4
    lui a2, %hi(__lasm_exp_table)
    addi a2, a2, %lo(__lasm_exp_table)
    add a1, a2, a1
    fld fa1, 0(a1)
    fld fa0, 8(a1)
    fadd.d fa4, fa4, fa2
    fadd.d fa2, fa3, fa4
    fsub.d fa3, fa3, fa2
    lui a1, %hi(.l500_14)
    fld ft0, %lo(.l500_14)(a1)
    fadd.d fa4, fa4, fa3
    srli a0, a0, 5
    fmul.d fa3, fa2, fa1
    fmul.d ft1, fa1, ft0
    fmul.d ft2, fa2, ft0
    fsub.d ft3, ft1, fa1
    fsub.d ft1, ft1, ft3
    fsub.d ft3, ft2, fa2
    fsub.d ft2, ft2, ft3
    fsub.d ft3, fa1, ft1
    fsub.d ft4, fa2, ft2
    fmul.d ft5, ft2, ft1
    fsub.d ft5, ft5, fa3
    fmul.d ft1, ft4, ft1
    fadd.d ft1, ft1, ft5
    fmul.d ft2, ft2, ft3
    fadd.d ft1, ft2, ft1
    fmul.d ft2, ft4, ft3
    fadd.d ft1, ft2, ft1
    fadd.d ft2, fa1, fa3
    fsub.d ft3, fa1, ft2
    fadd.d fa3, fa3, ft3
    fadd.d ft1, fa0, ft1
    fmul.d fa4, fa4, fa1
    fmul.d fa2, fa2, fa0
    fadd.d fa4, fa4, fa2
    fadd.d fa4, fa4, ft1
    fadd.d fa4, fa3, fa4
    addi a0, a0, 1023
    slli a0, a0, 20
    fmvp.d.x fa3, zero, a0
    fmul.d fa2, ft2, fa3
    fmul.d fa4, fa4, fa3
    fadd.d fa3, fa2, fa4
    fsub.d fa2, fa2, fa3
    fadd.d fa4, fa4, fa2
    fli.d fa2, 1.0
    fdiv.d fa1, fa2, fa3
    fmul.d fa0, fa3, fa1
    fmul.d ft1, fa1, ft0
    fmul.d ft0, fa3, ft0
    fsub.d ft2, ft1, fa1
    fsub.d ft1, ft1, ft2
    fsub.d ft2, ft0, fa3
    fsub.d ft0, ft0, ft2
    fsub.d ft2, fa1, ft1
    fsub.d ft3, fa3, ft0
    fmul.d ft4, ft0, ft1
    fsub.d ft4, ft4, fa0
    fmul.d ft1, ft1, ft3
    fadd.d ft1, ft1, ft4
    fmul.d ft0, ft0, ft2
    fadd.d ft0, ft0, ft1
    fmul.d ft1, ft3, ft2
    fadd.d ft0, ft1, ft0
    fsub.d fa2, fa2, fa0
    fsub.d fa2, fa2, ft0
    fmul.d fa0, fa1, fa4
    fsub.d fa2, fa2, fa0
    fdiv.d fa2, fa2, fa3
    fadd.d fa0, fa1, fa2
    fsub.d fa1, fa1, fa0
    fadd.d fa2, fa2, fa1
    fadd.d fa1, fa3, fa0
    fsub.d ft0, fa1, fa3
    fsub.d ft1, fa1, ft0
    fsub.d fa3, fa3, ft1
    fsub.d fa0, fa0, ft0
    fadd.d fa3, fa0, fa3
    fadd.d fa4, fa4, fa2
    fadd.d fa4, fa4, fa3
    fadd.d fa4, fa1, fa4
    fmul.d fa5, fa4, fa5
.l500_4:
    fmv.d fa0, fa5
    ret
    .section .rodata
    .balign 8
.l500_1:
    .quad 0x4044000000000000
.l500_3:
    .quad 0x4086380000000000
.l500_5:
    .quad 0x40471547652b82fe
.l500_6:
    .quad 0xbf962e42fee00000
.l500_7:
    .quad 0xbd9a39ef35600000
.l500_8:
    .quad 0xbb993c7673007e5f
.l500_9:
    .quad 0x3f2a01a01a01a01a
.l500_10:
    .quad 0x3f56c16c16c16c17
.l500_11:
    .quad 0x3f81111111111111
.l500_12:
    .quad 0x3fa5555555555555
.l500_13:
    .quad 0x3fc5555555555555
.l500_14:
    .quad 0x41a0000002000000
    .balign 4

cosh.ilp32:
    fmvp.d.x fa5, a0, a1
    fabs.d fa4, fa5
    fli.d fa5, inf
    flt.d a0, fa4, fa5
    beqz a0, .l501_0
    lui a0, %hi(.l501_1)
    fld fa5, %lo(.l501_1)(a0)
    flt.d a0, fa5, fa4
    beqz a0, .l501_2
    lui a0, %hi(.l501_3)
    fld fa5, %lo(.l501_3)(a0)
    flt.d a0, fa5, fa4
    fli.d fa5, inf
    bnez a0, .l501_4
    fmv.x.w a0, fa4
    fmvh.x.d a1, fa4
    tail __lasm_half_exp
.l501_0:
    fmv.d fa5, fa4
    j .l501_4
.l501_2:
    lui a0, %hi(.l501_5)
    fld fa5, %lo(.l501_5)(a0)
    fmul.d fa3, fa4, fa5
    fli.d fa5, 0.5
    fadd.d fa3, fa3, fa5
    fround.d fa2, fa3, rdn
    lui a0, %hi(.l501_6)
    fld fa1, %lo(.l501_6)(a0)
    lui a0, %hi(.l501_7)
    fld fa0, %lo(.l501_7)(a0)
    fcvt.w.d a0, fa3, rdn
    fmul.d fa3, fa2, fa1
    fadd.d fa4, fa4, fa3
    fmul.d fa3, fa2, fa0
    fadd.d fa1, fa3, fa4
    fsub.d fa0, fa1, fa4
    fsub.d ft0, fa0, fa1
    lui a1, %hi(.l501_8)
    fld ft1, %lo(.l501_8)(a1)
    fadd.d fa4, fa4, ft0
    fsub.d fa3, fa3, fa0
    fadd.d fa4, fa3, fa4
    fmul.d fa3, fa2, ft1
    fcvt.d.w fa2, zero
    fadd.d fa3, fa3, fa2
    fadd.d fa4, fa3, fa4
    fadd.d fa3, fa1, fa4
    fsub.d fa2, fa1, fa3
    fadd.d fa4, fa4, fa2
    fmul.d fa2, fa3, fa3
    lui a1, %hi(.l501_9)
    fld fa1, %lo(.l501_9)(a1)
    lui a1, %hi(.l501_10)
    fld fa0, %lo(.l501_10)(a1)
    lui a1, %hi(.l501_11)
    fld ft0, %lo(.l501_11)(a1)
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, ft0
    lui a1, %hi(.l501_12)
    fld fa0, %lo(.l501_12)(a1)
    lui a1, %hi(.l501_13)
    fld ft0, %lo(.l501_13)(a1)
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, ft0
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, fa5
    fmul.d fa2, fa2, fa1
    andi a1, a0, 31
    slli a1, a1, 4
    lui a2, %hi(__lasm_exp_table)
    addi a2, a2, %lo(__lasm_exp_table)
    add a1, a2, a1
    fld fa1, 0(a1)
    fld fa0, 8(a1)
    fadd.d fa4, fa4, fa2
    fadd.d fa2, fa3, fa4
    fsub.d fa3, fa3, fa2
    lui a1, %hi(.l501_14)
    fld ft0, %lo(.l501_14)(a1)
    fadd.d fa4, fa4, fa3
    srli a0, a0, 5
    fmul.d fa3, fa2, fa1
    fmul.d ft1, fa1, ft0
    fmul.d ft2, fa2, ft0
    fsub.d ft3, ft1, fa1
    fsub.d ft1, ft1, ft3
    fsub.d ft3, ft2, fa2
    fsub.d ft2, ft2, ft3
    fsub.d ft3, fa1, ft1
    fsub.d ft4, fa2, ft2
    fmul.d ft5, ft2, ft1
    fsub.d ft5, ft5, fa3
    fmul.d ft1, ft4, ft1
    fadd.d ft1, ft1, ft5
    fmul.d ft2, ft2, ft3
    fadd.d ft1, ft2, ft1
    fmul.d ft2, ft4, ft3
    fadd.d ft1, ft2, ft1
    fadd.d ft2, fa1, fa3
    fsub.d ft3, fa1, ft2
    fadd.d fa3, fa3, ft3
    fadd.d ft1, fa0, ft1
    fmul.d fa4, fa4, fa1
    fmul.d fa2, fa2, fa0
    fadd.d fa4, fa4, fa2
    fadd.d fa4, fa4, ft1
    fadd.d fa4, fa3, fa4
    addi a0, a0, 1023
    slli a0, a0, 20
    fmvp.d.x fa3, zero, a0
    fmul.d fa2, ft2, fa3
    fmul.d fa4, fa4, fa3
    fadd.d fa3, fa2, fa4
    fsub.d fa2, fa2, fa3
    fadd.d fa4, fa4, fa2
    fli.d fa2, 1.0
    fdiv.d fa1, fa2, fa3
    fmul.d fa0, fa3, fa1
    fmul.d ft1, fa1, ft0
    fmul.d ft0, fa3, ft0
    fsub.d ft2, ft1, fa1
    fsub.d ft1, ft1, ft2
    fsub.d ft2, ft0, fa3
    fsub.d ft0, ft0, ft2
    fsub.d ft2, fa1, ft1
    fsub.d ft3, fa3, ft0
    fmul.d ft4, ft0, ft1
    fsub.d ft4, ft4, fa0
    fmul.d ft1, ft1, ft3
    fadd.d ft1, ft1, ft4
    fmul.d ft0, ft0, ft2
    fadd.d ft0, ft0, ft1
    fmul.d ft1, ft3, ft2
    fadd.d ft0, ft1, ft0
    fsub.d fa2, fa2, fa0
    fsub.d fa2, fa2, ft0
    fmul.d fa0, fa1, fa4
    fsub.d fa2, fa2, fa0
    fdiv.d fa2, fa2, fa3
    fadd.d fa0, fa1, fa2
    fsub.d fa1, fa1, fa0
    fadd.d fa2, fa2, fa1
    fadd.d fa1, fa3, fa0
    fsub.d ft0, fa1, fa3
    fsub.d ft1, fa1, ft0
    fsub.d fa3, fa3, ft1
    fsub.d fa0, fa0, ft0
    fadd.d fa3, fa0, fa3
    fadd.d fa4, fa4, fa2
    fadd.d fa4, fa4, fa3
    fadd.d fa4, fa1, fa4
    fmul.d fa5, fa4, fa5
.l501_4:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
    .section .rodata
    .balign 8
.l501_1:
    .quad 0x4044000000000000
.l501_3:
    .quad 0x4086380000000000
.l501_5:
    .quad 0x40471547652b82fe
.l501_6:
    .quad 0xbf962e42fee00000
.l501_7:
    .quad 0xbd9a39ef35600000
.l501_8:
    .quad 0xbb993c7673007e5f
.l501_9:
    .quad 0x3f2a01a01a01a01a
.l501_10:
    .quad 0x3f56c16c16c16c17
.l501_11:
    .quad 0x3f81111111111111
.l501_12:
    .quad 0x3fa5555555555555
.l501_13:
    .quad 0x3fc5555555555555
.l501_14:
    .quad 0x41a0000002000000
    .balign 4

tanh:
    addi sp, sp, -16
    sw ra, 12(sp)
    fsd fs0, 0(sp)
    fmv.d fs0, fa0
    fabs.d fa5, fa0
    fli.d fa4, inf
    flt.d a0, fa5, fa4
    beqz a0, .l502_0
    lui a0, %hi(.l502_1)
    fld fa4, %lo(.l502_1)(a0)
    flt.d a0, fa5, fa4
    beqz a0, .l502_2
.l502_3:
    fmv.d fa0, fs0
    j .l502_4
.l502_0:
    feq.d a0, fs0, fs0
    bnez a0, .l502_5
    j .l502_3
.l502_2:
    lui a0, %hi(.l502_6)
    fld fa4, %lo(.l502_6)(a0)
    flt.d a0, fa4, fa5
    beqz a0, .l502_7
.l502_5:
    fli.d fa5, 1.0
.l502_8:
    fsgnj.d fa0, fa5, fs0
.l502_4:
    lw ra, 12(sp)
    fld fs0, 0(sp)
    addi sp, sp, 16
    ret
.l502_7:
    lui a0, %hi(.l502_9)
    fld fa4, %lo(.l502_9)(a0)
    flt.d a0, fa5, fa4
    beqz a0, .l502_10
    lui a0, %hi(.l502_11)
    fld fa5, %lo(.l502_11)(a0)
    lui a0, %hi(.l502_12)
    fld fa4, %lo(.l502_12)(a0)
    fmul.d fa3, fs0, fs0
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa4
    lui a0, %hi(.l502_13)
    fld fa4, %lo(.l502_13)(a0)
    fmul.d fa5, fa3, fa5
    lui a0, %hi(.l502_14)
    fld fa2, %lo(.l502_14)(a0)
    fsub.d fa5, fa4, fa5
    fmul.d fa4, fa3, fs0
    fmul.d fa5, fa3, fa5
    fsub.d fa5, fa2, fa5
    fmul.d fa5, fa4, fa5
    fsub.d fs0, fs0, fa5
    j .l502_3
.l502_10:
    fadd.d fa0, fa5, fa5
    call __lasm_expm1
    fli.d fa5, 2.0
    fadd.d fa4, fa0, fa5
    fsub.d fa3, fa4, fa0
    fsub.d fa2, fa4, fa3
    fsub.d fa2, fa0, fa2
    fsub.d fa5, fa5, fa3
    fadd.d fa5, fa5, fa2
    fcvt.d.w fa3, zero
    fadd.d fa3, fa1, fa3
    fadd.d fa5, fa3, fa5
    fadd.d fa3, fa4, fa5
    fsub.d fa4, fa4, fa3
    lui a0, %hi(.l502_15)
    fld fa2, %lo(.l502_15)(a0)
    fadd.d fa5, fa5, fa4
    fdiv.d fa4, fa0, fa3
    fmul.d ft0, fa3, fa4
    fmul.d ft1, fa4, fa2
    fmul.d fa2, fa3, fa2
    fsub.d ft2, ft1, fa4
    fsub.d ft1, ft1, ft2
    fsub.d ft2, fa2, fa3
    fsub.d fa2, fa2, ft2
    fsub.d ft2, fa4, ft1
    fsub.d ft3, fa3, fa2
    fmul.d ft4, fa2, ft1
    fsub.d ft4, ft4, ft0
    fmul.d ft1, ft1, ft3
    fadd.d ft1, ft1, ft4
    fmul.d fa2, fa2, ft2
    fadd.d fa2, fa2, ft1
    fmul.d ft1, ft3, ft2
    fadd.d fa2, ft1, fa2
    fsub.d fa0, fa0, ft0
    fsub.d fa2, fa0, fa2
    fadd.d fa2, fa1, fa2
    fmul.d fa5, fa4, fa5
    fsub.d fa5, fa2, fa5
    fdiv.d fa5, fa5, fa3
    fadd.d fa5, fa4, fa5
    j .l502_8
    .section .rodata
    .balign 8
.l502_1:
    .quad 0x3e30000000000000
.l502_6:
    .quad 0x4036000000000000
.l502_9:
    .quad 0x3f847ae147ae147b
.l502_11:
    .quad 0xbf9664f4882c10fa
.l502_12:
    .quad 0x3faba1ba1ba1ba1c
.l502_13:
    .quad 0x3fc1111111111111
.l502_14:
    .quad 0x3fd5555555555555
.l502_15:
    .quad 0x41a0000002000000
    .balign 4

tanh.ilp32:
    fmvp.d.x fa1, a0, a1
    fabs.d fa5, fa1
    fli.d fa4, inf
    flt.d a0, fa5, fa4
    beqz a0, .l503_0
    lui a0, %hi(.l503_1)
    fld fa4, %lo(.l503_1)(a0)
    flt.d a0, fa5, fa4
    beqz a0, .l503_2
.l503_3:
    fmv.x.w a0, fa1
    fmvh.x.d a1, fa1
    ret
.l503_0:
    feq.d a0, fa1, fa1
    bnez a0, .l503_4
    j .l503_3
.l503_2:
    lui a0, %hi(.l503_5)
    fld fa4, %lo(.l503_5)(a0)
    flt.d a0, fa4, fa5
    beqz a0, .l503_6
.l503_4:
    fli.d fa5, 1.0
    fsgnj.d fa5, fa5, fa1
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
.l503_6:
    lui a0, %hi(.l503_7)
    fld fa4, %lo(.l503_7)(a0)
    flt.d a0, fa5, fa4
    beqz a0, .l503_8
    lui a0, %hi(.l503_9)
    fld fa5, %lo(.l503_9)(a0)
    lui a0, %hi(.l503_10)
    fld fa4, %lo(.l503_10)(a0)
    fmul.d fa3, fa1, fa1
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa4
    lui a0, %hi(.l503_11)
    fld fa4, %lo(.l503_11)(a0)
    fmul.d fa5, fa3, fa5
    lui a0, %hi(.l503_12)
    fld fa2, %lo(.l503_12)(a0)
    fsub.d fa5, fa4, fa5
    fmul.d fa4, fa3, fa1
    fmul.d fa5, fa3, fa5
    fsub.d fa5, fa2, fa5
    fmul.d fa5, fa4, fa5
    fsub.d fa1, fa1, fa5
    j .l503_3
.l503_8:
    addi sp, sp, -32
    sw ra, 28(sp)
    fadd.d fa5, fa5, fa5
    fmv.x.w a1, fa5
    fmvh.x.d a2, fa5
    addi a0, sp, 8
    fsd fa1, 0(sp)
    call __lasm_expm1
    fld fa5, 8(sp)
    fld fa4, 16(sp)
    fli.d fa3, 2.0
    fadd.d fa2, fa5, fa3
    fsub.d fa1, fa2, fa5
    fsub.d fa0, fa2, fa1
    fsub.d fa0, fa5, fa0
    fsub.d fa3, fa3, fa1
    fadd.d fa3, fa3, fa0
    fcvt.d.w fa1, zero
    fadd.d fa1, fa4, fa1
    fadd.d fa3, fa1, fa3
    fadd.d fa1, fa2, fa3
    fsub.d fa2, fa2, fa1
    lui a0, %hi(.l503_13)
    fld fa0, %lo(.l503_13)(a0)
    fadd.d fa3, fa3, fa2
    fdiv.d fa2, fa5, fa1
    fmul.d ft0, fa1, fa2
    fmul.d ft1, fa2, fa0
    fmul.d fa0, fa1, fa0
    fsub.d ft2, ft1, fa2
    fsub.d ft1, ft1, ft2
    fsub.d ft2, fa0, fa1
    fsub.d fa0, fa0, ft2
    fsub.d ft2, fa2, ft1
    fsub.d ft3, fa1, fa0
    fmul.d ft4, fa0, ft1
    fsub.d ft4, ft4, ft0
    fmul.d ft1, ft1, ft3
    fadd.d ft1, ft1, ft4
    fmul.d fa0, fa0, ft2
    fadd.d fa0, fa0, ft1
    fmul.d ft1, ft3, ft2
    fadd.d fa0, ft1, fa0
    fsub.d fa5, fa5, ft0
    fsub.d fa5, fa5, fa0
    fadd.d fa5, fa4, fa5
    fmul.d fa4, fa2, fa3
    fsub.d fa5, fa5, fa4
    fdiv.d fa5, fa5, fa1
    fadd.d fa5, fa2, fa5
    fld fa4, 0(sp)
    fsgnj.d fa5, fa5, fa4
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    lw ra, 28(sp)
    addi sp, sp, 32
    ret
    .section .rodata
    .balign 8
.l503_1:
    .quad 0x3e30000000000000
.l503_5:
    .quad 0x4036000000000000
.l503_7:
    .quad 0x3f847ae147ae147b
.l503_9:
    .quad 0xbf9664f4882c10fa
.l503_10:
    .quad 0x3faba1ba1ba1ba1c
.l503_11:
    .quad 0x3fc1111111111111
.l503_12:
    .quad 0x3fd5555555555555
.l503_13:
    .quad 0x41a0000002000000
    .balign 4

asinh:
    addi sp, sp, -16
    sw ra, 12(sp)
    fsd fs0, 0(sp)
    fmv.d fs0, fa0
    fabs.d fa0, fa0
    fli.d fa5, inf
    flt.d a0, fa0, fa5
    beqz a0, .l504_0
    lui a0, %hi(.l504_1)
    fld fa5, %lo(.l504_1)(a0)
    flt.d a0, fa0, fa5
    bnez a0, .l504_0
    lui a0, %hi(.l504_2)
    fld fa5, %lo(.l504_2)(a0)
    flt.d a0, fa5, fa0
    beqz a0, .l504_3
    fcvt.d.w fa1, zero
    call __lasm_log
    lui a0, %hi(.l504_4)
    fld fa5, %lo(.l504_4)(a0)
    fadd.d fa4, fa0, fa5
    fsub.d fa3, fa4, fa0
    fsub.d fa2, fa4, fa3
    lui a0, %hi(.l504_5)
    fld ft0, %lo(.l504_5)(a0)
    fsub.d fa2, fa0, fa2
    fsub.d fa5, fa5, fa3
    fadd.d fa5, fa5, fa2
    fadd.d fa3, fa1, ft0
    fadd.d fa5, fa3, fa5
    fadd.d fa5, fa4, fa5
    fsgnj.d fa0, fa5, fs0
    j .l504_6
.l504_3:
    lui a0, %hi(.l504_7)
    fld fa5, %lo(.l504_7)(a0)
    flt.d a0, fa0, fa5
    fmul.d fa5, fs0, fs0
    beqz a0, .l504_8
    lui a0, %hi(.l504_9)
    fld fa4, %lo(.l504_9)(a0)
    lui a0, %hi(.l504_10)
    fld fa3, %lo(.l504_10)(a0)
    fmul.d fa4, fa5, fa4
    fadd.d fa4, fa4, fa3
    lui a0, %hi(.l504_11)
    fld fa3, %lo(.l504_11)(a0)
    fmul.d fa4, fa5, fa4
    lui a0, %hi(.l504_12)
    fld fa2, %lo(.l504_12)(a0)
    fsub.d fa4, fa3, fa4
    fmul.d fa3, fa5, fs0
    fmul.d fa5, fa5, fa4
    fsub.d fa5, fa2, fa5
    fmul.d fa5, fa3, fa5
    fsub.d fs0, fs0, fa5
.l504_0:
    fmv.d fa0, fs0
.l504_6:
    lw ra, 12(sp)
    fld fs0, 0(sp)
    addi sp, sp, 16
    ret
.l504_8:
    lui a0, %hi(.l504_13)
    fld fa3, %lo(.l504_13)(a0)
    fmul.d fa4, fa0, fa3
    fsub.d fa2, fa4, fa0
    fsub.d fa4, fa4, fa2
    fsub.d fa2, fa0, fa4
    fmul.d fa1, fa4, fa4
    fsub.d fa1, fa1, fa5
    fmul.d fa4, fa4, fa2
    fadd.d fa1, fa1, fa4
    fadd.d fa4, fa4, fa1
    fmul.d fa2, fa2, fa2
    fadd.d fa4, fa2, fa4
    fli.d fa2, 1.0
    fadd.d fa1, fa5, fa2
    fsub.d ft0, fa1, fa5
    fsub.d ft1, ft0, fa1
    fadd.d fa5, fa5, ft1
    fsub.d fa2, fa2, ft0
    fadd.d fa5, fa2, fa5
    fadd.d fa4, fa5, fa4
    fadd.d fa5, fa1, fa4
    fsub.d fa2, fa1, fa5
    fcvt.d.w fa1, zero
    feq.d a0, fa5, fa1
    fadd.d fa4, fa4, fa2
    bnez a0, .l504_14
    fsqrt.d fa2, fa5
    fmul.d fa1, fa2, fa2
    fmul.d fa3, fa2, fa3
    fsub.d ft0, fa3, fa2
    fsub.d fa3, fa3, ft0
    fsub.d ft0, fa2, fa3
    fmul.d ft1, fa3, fa3
    fsub.d ft1, ft1, fa1
    fmul.d fa3, fa3, ft0
    fadd.d ft1, ft1, fa3
    fadd.d fa3, fa3, ft1
    fmul.d ft0, ft0, ft0
    fadd.d fa3, ft0, fa3
    fsub.d fa5, fa5, fa1
    fsub.d fa5, fa5, fa3
    fadd.d fa5, fa4, fa5
    fadd.d fa4, fa2, fa2
    fdiv.d fa4, fa5, fa4
    fadd.d fa5, fa2, fa4
    fsub.d fa3, fa2, fa5
    fadd.d fa4, fa4, fa3
.l504_14:
    fadd.d fa3, fa0, fa5
    fsub.d fa2, fa3, fa5
    fsub.d fa1, fa3, fa2
    fsub.d fa5, fa5, fa1
    fsub.d fa2, fa0, fa2
    fadd.d fa5, fa2, fa5
    fadd.d fa5, fa4, fa5
    fadd.d fa0, fa3, fa5
    fsub.d fa4, fa3, fa0
    fadd.d fa1, fa5, fa4
    call __lasm_log
    fsgnj.d fa0, fa0, fs0
    j .l504_6
    .section .rodata
    .balign 8
.l504_1:
    .quad 0x3e30000000000000
.l504_2:
    .quad 0x41b0000000000000
.l504_4:
    .quad 0x3fe62e42fefa39ef
.l504_5:
    .quad 0x3c7abc9e3b39803f
.l504_7:
    .quad 0x3f847ae147ae147b
.l504_9:
    .quad 0xbf9f1c71c71c71c7
.l504_10:
    .quad 0x3fa6db6db6db6db7
.l504_11:
    .quad 0x3fb3333333333333
.l504_12:
    .quad 0x3fc5555555555555
.l504_13:
    .quad 0x41a0000002000000
    .balign 4

asinh.ilp32:
    addi sp, sp, -48
    sw ra, 44(sp)
    fmvp.d.x fa1, a0, a1
    fabs.d fa5, fa1
    fli.d fa4, inf
    flt.d a0, fa5, fa4
    beqz a0, .l505_0
    lui a0, %hi(.l505_1)
    fld fa4, %lo(.l505_1)(a0)
    flt.d a0, fa5, fa4
    bnez a0, .l505_0
    lui a0, %hi(.l505_2)
    fld fa4, %lo(.l505_2)(a0)
    flt.d a0, fa4, fa5
    beqz a0, .l505_3
    fmv.x.w a1, fa5
    fmvh.x.d a2, fa5
    addi a0, sp, 24
    li a3, 0
    li a4, 0
    fsd fa1, 0(sp)
    call __lasm_log
    fld fa5, 24(sp)
    lui a0, %hi(.l505_4)
    fld fa4, %lo(.l505_4)(a0)
    fadd.d fa3, fa5, fa4
    fsub.d fa2, fa3, fa5
    fsub.d fa1, fa3, fa2
    fld fa0, 32(sp)
    lui a0, %hi(.l505_5)
    fld ft0, %lo(.l505_5)(a0)
    fsub.d fa5, fa5, fa1
    fsub.d fa4, fa4, fa2
    fadd.d fa5, fa4, fa5
    fadd.d fa4, fa0, ft0
    fadd.d fa5, fa4, fa5
    fadd.d fa5, fa3, fa5
    j .l505_6
.l505_3:
    lui a0, %hi(.l505_7)
    fld fa4, %lo(.l505_7)(a0)
    flt.d a0, fa5, fa4
    fmul.d fa4, fa1, fa1
    beqz a0, .l505_8
    lui a0, %hi(.l505_9)
    fld fa5, %lo(.l505_9)(a0)
    lui a0, %hi(.l505_10)
    fld fa3, %lo(.l505_10)(a0)
    fmul.d fa5, fa4, fa5
    fadd.d fa5, fa5, fa3
    lui a0, %hi(.l505_11)
    fld fa3, %lo(.l505_11)(a0)
    fmul.d fa5, fa4, fa5
    lui a0, %hi(.l505_12)
    fld fa2, %lo(.l505_12)(a0)
    fsub.d fa5, fa3, fa5
    fmul.d fa3, fa4, fa1
    fmul.d fa5, fa4, fa5
    fsub.d fa5, fa2, fa5
    fmul.d fa5, fa3, fa5
    fsub.d fa1, fa1, fa5
.l505_0:
    fmv.x.w a0, fa1
    fmvh.x.d a1, fa1
    j .l505_13
.l505_8:
    fsd fa1, 0(sp)
    lui a0, %hi(.l505_14)
    fld fa2, %lo(.l505_14)(a0)
    fmul.d fa3, fa5, fa2
    fsub.d fa1, fa3, fa5
    fsub.d fa3, fa3, fa1
    fsub.d fa1, fa5, fa3
    fmul.d fa0, fa3, fa3
    fsub.d fa0, fa0, fa4
    fmul.d fa3, fa3, fa1
    fadd.d fa0, fa0, fa3
    fadd.d fa3, fa3, fa0
    fmul.d fa1, fa1, fa1
    fadd.d fa3, fa1, fa3
    fli.d fa1, 1.0
    fadd.d fa0, fa4, fa1
    fsub.d ft0, fa0, fa4
    fsub.d ft1, ft0, fa0
    fadd.d fa4, fa4, ft1
    fsub.d fa1, fa1, ft0
    fadd.d fa4, fa1, fa4
    fadd.d fa3, fa4, fa3
    fadd.d fa4, fa0, fa3
    fsub.d fa1, fa0, fa4
    fcvt.d.w fa0, zero
    feq.d a0, fa4, fa0
    fadd.d fa3, fa3, fa1
    bnez a0, .l505_15
    fsqrt.d fa1, fa4
    fmul.d fa0, fa1, fa1
    fmul.d fa2, fa1, fa2
    fsub.d ft0, fa2, fa1
    fsub.d fa2, fa2, ft0
    fsub.d ft0, fa1, fa2
    fmul.d ft1, fa2, fa2
    fsub.d ft1, ft1, fa0
    fmul.d fa2, fa2, ft0
    fadd.d ft1, ft1, fa2
    fadd.d fa2, fa2, ft1
    fmul.d ft0, ft0, ft0
    fadd.d fa2, ft0, fa2
    fsub.d fa4, fa4, fa0
    fsub.d fa4, fa4, fa2
    fadd.d fa4, fa3, fa4
    fadd.d fa3, fa1, fa1
    fdiv.d fa3, fa4, fa3
    fadd.d fa4, fa1, fa3
    fsub.d fa2, fa1, fa4
    fadd.d fa3, fa3, fa2
.l505_15:
    fadd.d fa2, fa5, fa4
    fsub.d fa1, fa2, fa4
    fsub.d fa0, fa2, fa1
    fsub.d fa4, fa4, fa0
    fsub.d fa5, fa5, fa1
    fadd.d fa5, fa5, fa4
    fadd.d fa5, fa3, fa5
    fadd.d fa4, fa2, fa5
    fsub.d fa3, fa2, fa4
    fadd.d fa5, fa5, fa3
    fmv.x.w a3, fa5
    fmvh.x.d a4, fa5
    fmv.x.w a1, fa4
    fmvh.x.d a2, fa4
    addi a0, sp, 8
    call __lasm_log
    fld fa5, 8(sp)
.l505_6:
    fld fa4, 0(sp)
    fsgnj.d fa5, fa5, fa4
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
.l505_13:
    lw ra, 44(sp)
    addi sp, sp, 48
    ret
    .section .rodata
    .balign 8
.l505_1:
    .quad 0x3e30000000000000
.l505_2:
    .quad 0x41b0000000000000
.l505_4:
    .quad 0x3fe62e42fefa39ef
.l505_5:
    .quad 0x3c7abc9e3b39803f
.l505_7:
    .quad 0x3f847ae147ae147b
.l505_9:
    .quad 0xbf9f1c71c71c71c7
.l505_10:
    .quad 0x3fa6db6db6db6db7
.l505_11:
    .quad 0x3fb3333333333333
.l505_12:
    .quad 0x3fc5555555555555
.l505_14:
    .quad 0x41a0000002000000
    .balign 4

acosh:
    fli.d fa5, 1.0
    fle.d a0, fa5, fa0
    bnez a0, .l506_0
    feq.d a0, fa0, fa0
    beqz a0, .l506_1
    fli.d fa0, nan
.l506_1:
    fmv.d fa5, fa0
    j .l506_2
.l506_0:
    fli.d fa5, inf
    feq.d a0, fa0, fa5
    bnez a0, .l506_2
    addi sp, sp, -16
    sw ra, 12(sp)
    lui a0, %hi(.l506_3)
    fld fa5, %lo(.l506_3)(a0)
    flt.d a0, fa5, fa0
    beqz a0, .l506_4
    fcvt.d.w fa1, zero
    call __lasm_log
    lui a0, %hi(.l506_5)
    fld fa5, %lo(.l506_5)(a0)
    fadd.d fa4, fa0, fa5
    fsub.d fa3, fa4, fa0
    fsub.d fa2, fa4, fa3
    lui a0, %hi(.l506_6)
    fld ft0, %lo(.l506_6)(a0)
    fsub.d fa2, fa0, fa2
    fsub.d fa5, fa5, fa3
    fadd.d fa5, fa5, fa2
    fadd.d fa3, fa1, ft0
    fadd.d fa5, fa3, fa5
    fadd.d fa5, fa4, fa5
    j .l506_7
.l506_4:
    lui a0, %hi(.l506_8)
    fld fa1, %lo(.l506_8)(a0)
    fli.d fa5, -1.0
    fadd.d fa4, fa0, fa5
    fmul.d fa3, fa4, fa4
    fmul.d fa2, fa4, fa1
    fsub.d fa0, fa2, fa4
    fsub.d fa2, fa2, fa0
    fsub.d fa0, fa4, fa2
    fmul.d ft0, fa2, fa2
    fsub.d ft0, ft0, fa3
    fmul.d fa2, fa2, fa0
    fadd.d ft0, ft0, fa2
    fadd.d fa2, fa2, ft0
    fmul.d fa0, fa0, fa0
    fadd.d fa2, fa0, fa2
    fadd.d fa0, fa4, fa4
    fadd.d ft0, fa3, fa0
    fsub.d ft1, ft0, fa3
    fsub.d ft2, ft1, ft0
    fadd.d fa3, fa3, ft2
    fsub.d fa0, fa0, ft1
    fadd.d fa3, fa0, fa3
    fadd.d fa2, fa3, fa2
    fadd.d fa3, ft0, fa2
    fsub.d fa0, ft0, fa3
    fcvt.d.w ft0, zero
    feq.d a0, fa3, ft0
    fadd.d fa2, fa2, fa0
    bnez a0, .l506_9
    fsqrt.d fa0, fa3
    fmul.d ft0, fa0, fa0
    fmul.d fa1, fa0, fa1
    fsub.d ft1, fa1, fa0
    fsub.d fa1, fa1, ft1
    fsub.d ft1, fa0, fa1
    fmul.d ft2, fa1, fa1
    fsub.d ft2, ft2, ft0
    fmul.d fa1, fa1, ft1
    fadd.d ft2, ft2, fa1
    fadd.d fa1, fa1, ft2
    fmul.d ft1, ft1, ft1
    fadd.d fa1, ft1, fa1
    fsub.d fa3, fa3, ft0
    fsub.d fa3, fa3, fa1
    fadd.d fa3, fa2, fa3
    fadd.d fa2, fa0, fa0
    fdiv.d fa2, fa3, fa2
    fadd.d fa3, fa0, fa2
    fsub.d fa1, fa0, fa3
    fadd.d fa2, fa2, fa1
.l506_9:
    fadd.d fa1, fa4, fa3
    fsub.d fa0, fa1, fa3
    fsub.d ft0, fa1, fa0
    fsub.d fa3, fa3, ft0
    fsub.d fa4, fa4, fa0
    fadd.d fa4, fa4, fa3
    fadd.d fa4, fa2, fa4
    fadd.d fa3, fa1, fa4
    fsub.d fa2, fa1, fa3
    fadd.d fa4, fa4, fa2
    fli.d fa2, 1.0
    fadd.d fa0, fa3, fa2
    fadd.d fa5, fa0, fa5
    fsub.d fa1, fa5, fa0
    fadd.d fa2, fa1, fa2
    fsub.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa2
    fadd.d fa1, fa4, fa5
    call __lasm_log
    fmv.d fa5, fa0
.l506_7:
    lw ra, 12(sp)
    addi sp, sp, 16
.l506_2:
    fmv.d fa0, fa5
    ret
    .section .rodata
    .balign 8
.l506_3:
    .quad 0x41b0000000000000
.l506_5:
    .quad 0x3fe62e42fefa39ef
.l506_6:
    .quad 0x3c7abc9e3b39803f
.l506_8:
    .quad 0x41a0000002000000
    .balign 4

acosh.ilp32:
    fmvp.d.x fa4, a0, a1
    fli.d fa5, 1.0
    fle.d a0, fa5, fa4
    bnez a0, .l507_0
    feq.d a0, fa4, fa4
    beqz a0, .l507_1
    fli.d fa4, nan
.l507_1:
    fmv.d fa5, fa4
    j .l507_2
.l507_0:
    fli.d fa5, inf
    feq.d a0, fa4, fa5
    bnez a0, .l507_2
    addi sp, sp, -48
    sw ra, 44(sp)
    lui a0, %hi(.l507_3)
    fld fa5, %lo(.l507_3)(a0)
    flt.d a0, fa5, fa4
    beqz a0, .l507_4
    fmv.x.w a1, fa4
    fmvh.x.d a2, fa4
    addi a0, sp, 24
    li a3, 0
    li a4, 0
    call __lasm_log
    fld fa5, 24(sp)
    lui a0, %hi(.l507_5)
    fld fa4, %lo(.l507_5)(a0)
    fadd.d fa3, fa5, fa4
    fsub.d fa2, fa3, fa5
    fsub.d fa1, fa3, fa2
    fld fa0, 32(sp)
    lui a0, %hi(.l507_6)
    fld ft0, %lo(.l507_6)(a0)
    fsub.d fa5, fa5, fa1
    fsub.d fa4, fa4, fa2
    fadd.d fa5, fa4, fa5
    fadd.d fa4, fa0, ft0
    fadd.d fa5, fa4, fa5
    fadd.d fa5, fa3, fa5
    j .l507_7
.l507_4:
    lui a0, %hi(.l507_8)
    fld fa1, %lo(.l507_8)(a0)
    fli.d fa5, -1.0
    fadd.d fa4, fa4, fa5
    fmul.d fa3, fa4, fa4
    fmul.d fa2, fa4, fa1
    fsub.d fa0, fa2, fa4
    fsub.d fa2, fa2, fa0
    fsub.d fa0, fa4, fa2
    fmul.d ft0, fa2, fa2
    fsub.d ft0, ft0, fa3
    fmul.d fa2, fa2, fa0
    fadd.d ft0, ft0, fa2
    fadd.d fa2, fa2, ft0
    fmul.d fa0, fa0, fa0
    fadd.d fa2, fa0, fa2
    fadd.d fa0, fa4, fa4
    fadd.d ft0, fa3, fa0
    fsub.d ft1, ft0, fa3
    fsub.d ft2, ft1, ft0
    fadd.d fa3, fa3, ft2
    fsub.d fa0, fa0, ft1
    fadd.d fa3, fa0, fa3
    fadd.d fa2, fa3, fa2
    fadd.d fa3, ft0, fa2
    fsub.d fa0, ft0, fa3
    fcvt.d.w ft0, zero
    feq.d a0, fa3, ft0
    fadd.d fa2, fa2, fa0
    bnez a0, .l507_9
    fsqrt.d fa0, fa3
    fmul.d ft0, fa0, fa0
    fmul.d fa1, fa0, fa1
    fsub.d ft1, fa1, fa0
    fsub.d fa1, fa1, ft1
    fsub.d ft1, fa0, fa1
    fmul.d ft2, fa1, fa1
    fsub.d ft2, ft2, ft0
    fmul.d fa1, fa1, ft1
    fadd.d ft2, ft2, fa1
    fadd.d fa1, fa1, ft2
    fmul.d ft1, ft1, ft1
    fadd.d fa1, ft1, fa1
    fsub.d fa3, fa3, ft0
    fsub.d fa3, fa3, fa1
    fadd.d fa3, fa2, fa3
    fadd.d fa2, fa0, fa0
    fdiv.d fa2, fa3, fa2
    fadd.d fa3, fa0, fa2
    fsub.d fa1, fa0, fa3
    fadd.d fa2, fa2, fa1
.l507_9:
    fadd.d fa1, fa4, fa3
    fsub.d fa0, fa1, fa3
    fsub.d ft0, fa1, fa0
    fsub.d fa3, fa3, ft0
    fsub.d fa4, fa4, fa0
    fadd.d fa4, fa4, fa3
    fadd.d fa4, fa2, fa4
    fadd.d fa3, fa1, fa4
    fsub.d fa2, fa1, fa3
    fadd.d fa4, fa4, fa2
    fli.d fa2, 1.0
    fadd.d fa1, fa3, fa2
    fadd.d fa5, fa1, fa5
    fsub.d fa0, fa5, fa1
    fadd.d fa2, fa0, fa2
    fsub.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa2
    fadd.d fa5, fa4, fa5
    fmv.x.w a3, fa5
    fmvh.x.d a4, fa5
    fmv.x.w a1, fa1
    fmvh.x.d a2, fa1
    addi a0, sp, 8
    call __lasm_log
    fld fa5, 8(sp)
.l507_7:
    lw ra, 44(sp)
    addi sp, sp, 48
.l507_2:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
    .section .rodata
    .balign 8
.l507_3:
    .quad 0x41b0000000000000
.l507_5:
    .quad 0x3fe62e42fefa39ef
.l507_6:
    .quad 0x3c7abc9e3b39803f
.l507_8:
    .quad 0x41a0000002000000
    .balign 4

atanh:
    addi sp, sp, -16
    sw ra, 12(sp)
    fsd fs0, 0(sp)
    fmv.d fs0, fa0
    fabs.d fa5, fa0
    fli.d fa4, 1.0
    flt.d a0, fa5, fa4
    beqz a0, .l508_0
    lui a0, %hi(.l508_1)
    fld fa4, %lo(.l508_1)(a0)
    flt.d a0, fa5, fa4
    bnez a0, .l508_2
    lui a0, %hi(.l508_3)
    fld fa4, %lo(.l508_3)(a0)
    flt.d a0, fa5, fa4
    beqz a0, .l508_4
    lui a0, %hi(.l508_5)
    fld fa5, %lo(.l508_5)(a0)
    lui a0, %hi(.l508_6)
    fld fa4, %lo(.l508_6)(a0)
    fmul.d fa3, fs0, fs0
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa4
    lui a0, %hi(.l508_7)
    fld fa4, %lo(.l508_7)(a0)
    fmul.d fa5, fa3, fa5
    lui a0, %hi(.l508_8)
    fld fa2, %lo(.l508_8)(a0)
    fadd.d fa5, fa5, fa4
    fmul.d fa4, fa3, fs0
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa2
    fmul.d fa5, fa4, fa5
    fadd.d fs0, fa5, fs0
    j .l508_2
.l508_0:
    feq.d a0, fa5, fa4
    beqz a0, .l508_9
    fli.d fa5, inf
    j .l508_10
.l508_9:
    feq.d a0, fs0, fs0
    beqz a0, .l508_2
    fli.d fs0, nan
.l508_2:
    fmv.d fa0, fs0
    j .l508_11
.l508_4:
    fli.d fa4, 1.0
    fadd.d fa3, fa5, fa4
    fli.d fa2, -1.0
    fadd.d fa1, fa3, fa2
    fsub.d fa0, fa1, fa3
    fadd.d fa0, fa0, fa4
    fsub.d fa1, fa5, fa1
    fadd.d fa1, fa1, fa0
    fneg.d fa0, fa5
    fsub.d fa5, fa4, fa5
    fadd.d fa2, fa5, fa2
    fsub.d ft0, fa2, fa5
    fadd.d fa4, ft0, fa4
    fsub.d fa2, fa0, fa2
    lui a0, %hi(.l508_12)
    fld fa0, %lo(.l508_12)(a0)
    fadd.d fa4, fa2, fa4
    fdiv.d fa2, fa3, fa5
    fmul.d ft0, fa5, fa2
    fmul.d ft1, fa2, fa0
    fmul.d fa0, fa5, fa0
    fsub.d ft2, ft1, fa2
    fsub.d ft1, ft1, ft2
    fsub.d ft2, fa0, fa5
    fsub.d fa0, fa0, ft2
    fsub.d ft2, fa2, ft1
    fsub.d ft3, fa5, fa0
    fmul.d ft4, fa0, ft1
    fsub.d ft4, ft4, ft0
    fmul.d ft1, ft1, ft3
    fadd.d ft1, ft1, ft4
    fmul.d fa0, fa0, ft2
    fadd.d fa0, fa0, ft1
    fmul.d ft1, ft3, ft2
    fadd.d fa0, ft1, fa0
    fsub.d fa3, fa3, ft0
    fsub.d fa3, fa3, fa0
    fadd.d fa3, fa1, fa3
    fmul.d fa4, fa2, fa4
    fsub.d fa4, fa3, fa4
    fdiv.d fa5, fa4, fa5
    fadd.d fa0, fa2, fa5
    fsub.d fa4, fa2, fa0
    fadd.d fa1, fa5, fa4
    call __lasm_log
    fli.d fa5, 0.5
    fmul.d fa5, fa0, fa5
.l508_10:
    fsgnj.d fa0, fa5, fs0
.l508_11:
    lw ra, 12(sp)
    fld fs0, 0(sp)
    addi sp, sp, 16
    ret
    .section .rodata
    .balign 8
.l508_1:
    .quad 0x3e30000000000000
.l508_3:
    .quad 0x3f847ae147ae147b
.l508_5:
    .quad 0x3fbc71c71c71c71c
.l508_6:
    .quad 0x3fc2492492492492
.l508_7:
    .quad 0x3fc999999999999a
.l508_8:
    .quad 0x3fd5555555555555
.l508_12:
    .quad 0x41a0000002000000
    .balign 4

atanh.ilp32:
    fmvp.d.x fa1, a0, a1
    fabs.d fa5, fa1
    fli.d fa4, 1.0
    flt.d a0, fa5, fa4
    beqz a0, .l509_0
    lui a0, %hi(.l509_1)
    fld fa4, %lo(.l509_1)(a0)
    flt.d a0, fa5, fa4
    bnez a0, .l509_2
    lui a0, %hi(.l509_3)
    fld fa4, %lo(.l509_3)(a0)
    flt.d a0, fa5, fa4
    beqz a0, .l509_4
    lui a0, %hi(.l509_5)
    fld fa5, %lo(.l509_5)(a0)
    lui a0, %hi(.l509_6)
    fld fa4, %lo(.l509_6)(a0)
    fmul.d fa3, fa1, fa1
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa4
    lui a0, %hi(.l509_7)
    fld fa4, %lo(.l509_7)(a0)
    fmul.d fa5, fa3, fa5
    lui a0, %hi(.l509_8)
    fld fa2, %lo(.l509_8)(a0)
    fadd.d fa5, fa5, fa4
    fmul.d fa4, fa3, fa1
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa2
    fmul.d fa5, fa4, fa5
    fadd.d fa1, fa5, fa1
    j .l509_2
.l509_0:
    feq.d a0, fa5, fa4
    beqz a0, .l509_9
    fli.d fa5, inf
    fsgnj.d fa5, fa5, fa1
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
.l509_9:
    feq.d a0, fa1, fa1
    beqz a0, .l509_2
    fli.d fa1, nan
.l509_2:
    fmv.x.w a0, fa1
    fmvh.x.d a1, fa1
    ret
.l509_4:
    addi sp, sp, -32
    sw ra, 28(sp)
    fli.d fa4, 1.0
    fadd.d fa3, fa5, fa4
    fli.d fa2, -1.0
    fsd fa1, 0(sp)
    fadd.d fa1, fa3, fa2
    fsub.d fa0, fa1, fa3
    fadd.d fa0, fa0, fa4
    fsub.d fa1, fa5, fa1
    fadd.d fa1, fa1, fa0
    fneg.d fa0, fa5
    fsub.d fa5, fa4, fa5
    fadd.d fa2, fa5, fa2
    fsub.d ft0, fa2, fa5
    fadd.d fa4, ft0, fa4
    fsub.d fa2, fa0, fa2
    lui a0, %hi(.l509_10)
    fld fa0, %lo(.l509_10)(a0)
    fadd.d fa4, fa2, fa4
    fdiv.d fa2, fa3, fa5
    fmul.d ft0, fa5, fa2
    fmul.d ft1, fa2, fa0
    fmul.d fa0, fa5, fa0
    fsub.d ft2, ft1, fa2
    fsub.d ft1, ft1, ft2
    fsub.d ft2, fa0, fa5
    fsub.d fa0, fa0, ft2
    fsub.d ft2, fa2, ft1
    fsub.d ft3, fa5, fa0
    fmul.d ft4, fa0, ft1
    fsub.d ft4, ft4, ft0
    fmul.d ft1, ft1, ft3
    fadd.d ft1, ft1, ft4
    fmul.d fa0, fa0, ft2
    fadd.d fa0, fa0, ft1
    fmul.d ft1, ft3, ft2
    fadd.d fa0, ft1, fa0
    fsub.d fa3, fa3, ft0
    fsub.d fa3, fa3, fa0
    fadd.d fa3, fa1, fa3
    fmul.d fa4, fa2, fa4
    fsub.d fa4, fa3, fa4
    fdiv.d fa5, fa4, fa5
    fadd.d fa4, fa2, fa5
    fsub.d fa3, fa2, fa4
    fadd.d fa5, fa5, fa3
    fmv.x.w a3, fa5
    fmvh.x.d a4, fa5
    fmv.x.w a1, fa4
    fmvh.x.d a2, fa4
    addi a0, sp, 8
    call __lasm_log
    fld fa5, 8(sp)
    fli.d fa4, 0.5
    fmul.d fa5, fa5, fa4
    fld fa4, 0(sp)
    fsgnj.d fa5, fa5, fa4
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    lw ra, 28(sp)
    addi sp, sp, 32
    ret
    .section .rodata
    .balign 8
.l509_1:
    .quad 0x3e30000000000000
.l509_3:
    .quad 0x3f847ae147ae147b
.l509_5:
    .quad 0x3fbc71c71c71c71c
.l509_6:
    .quad 0x3fc2492492492492
.l509_7:
    .quad 0x3fc999999999999a
.l509_8:
    .quad 0x3fd5555555555555
.l509_10:
    .quad 0x41a0000002000000
    .balign 4

__lasm_quarters:
    lui a1, %hi(.l510_0)
    fld fa4, %lo(.l510_0)(a1)
    fabs.d fa5, fa0
    fle.d a1, fa5, fa4
    bnez a1, .l510_1
    lui a1, %hi(.l510_2)
    fld fa4, %lo(.l510_2)(a1)
    flt.d a1, fa5, fa4
    beqz a1, .l510_3
    lui a1, %hi(.l510_4)
    fld fa5, %lo(.l510_4)(a1)
    fmul.d fa5, fa0, fa5
    fli.d fa4, 0.5
    fadd.d fa5, fa5, fa4
    lui a1, %hi(.l510_5)
    fld fa4, %lo(.l510_5)(a1)
    lui a1, %hi(.l510_6)
    fld fa3, %lo(.l510_6)(a1)
    fround.d fa2, fa5, rdn
    fmul.d fa4, fa2, fa4
    fadd.d fa4, fa0, fa4
    fmul.d fa3, fa2, fa3
    fadd.d fa1, fa3, fa4
    fsub.d fa0, fa1, fa4
    fsub.d ft0, fa1, fa0
    fsub.d fa4, fa4, ft0
    lui a1, %hi(.l510_7)
    fld ft0, %lo(.l510_7)(a1)
    lui a1, %hi(.l510_8)
    fld ft1, %lo(.l510_8)(a1)
    fsub.d fa3, fa3, fa0
    fadd.d fa4, fa3, fa4
    fmul.d fa3, fa2, ft0
    fmul.d fa0, fa2, ft1
    fsub.d ft0, fa0, fa2
    fsub.d fa0, fa0, ft0
    lui a1, %hi(.l510_9)
    fld ft0, %lo(.l510_9)(a1)
    lui a1, %hi(.l510_10)
    fld ft1, %lo(.l510_10)(a1)
    fsub.d fa2, fa2, fa0
    fmul.d ft2, fa0, ft0
    fsub.d ft2, ft2, fa3
    fmul.d fa0, fa0, ft1
    fsub.d fa0, ft2, fa0
    fmul.d ft0, fa2, ft0
    fadd.d fa0, ft0, fa0
    fmul.d fa2, fa2, ft1
    fsub.d fa2, fa0, fa2
    fneg.d fa0, fa3
    fsub.d fa3, fa1, fa3
    fsub.d ft0, fa3, fa1
    fsub.d ft1, fa3, ft0
    fsub.d fa1, fa1, ft1
    fsub.d fa0, fa0, ft0
    fadd.d fa1, fa0, fa1
    fadd.d fa4, fa4, fa1
    fsub.d fa4, fa4, fa2
    fadd.d fa2, fa3, fa4
    fsub.d fa3, fa3, fa2
    fadd.d fa4, fa4, fa3
    fsd fa2, 0(a0)
    fsd fa4, 8(a0)
    fcvt.w.d a1, fa5, rdn
    j .l510_11
.l510_1:
    li a1, 0
    fsd fa0, 0(a0)
    fcvt.d.w fa5, zero
    fsd fa5, 8(a0)
    j .l510_12
.l510_3:
    addi sp, sp, -96
    fmv.x.w a4, fa5
    fmvh.x.d a3, fa5
    srli a1, a3, 20
    sltiu a2, a1, 1078
    addi a5, a1, -1077
    srli a5, a5, 5
    addi a2, a2, -1
    and a2, a2, a5
    slli a3, a3, 12
    srli a3, a3, 12
    slli a5, a2, 2
    lui a6, %hi(__lasm_two_over_pi)
    addi a6, a6, %lo(__lasm_two_over_pi)
    add a5, a6, a5
    addi a6, sp, 68
    addi a7, sp, 96
    li t0, 37
    mv t1, a2
.l510_13:
    bltu t0, t1, .l510_14
    lw t2, 0(a5)
    j .l510_15
.l510_14:
    li t2, 0
.l510_15:
    sw t2, 0(a6)
    addi a6, a6, 4
    addi t1, t1, 1
    addi a5, a5, 4
    bne a6, a7, .l510_13
    li a5, 0
    li t1, 0
    addi a6, sp, 64
    addi a7, sp, 92
    addi t0, sp, 36
.l510_16:
    lw t2, 0(a7)
    mulhu t3, a4, t2
    add t1, t3, t1
    mul t2, a4, t2
    add t3, t2, a5
    sltu a5, t3, t2
    add a5, t1, a5
    sw t3, 0(a6)
    addi a6, a6, -4
    addi a7, a7, -4
    li t1, 0
    bne a6, t0, .l510_16
    li a4, 0
    li t0, 0
    lui a6, 256
    or a3, a3, a6
    sw a5, 36(sp)
    addi a5, sp, 60
    addi a6, sp, 92
    addi a7, sp, 32
.l510_17:
    lw t1, 0(a6)
    lw t2, 0(a5)
    mulhu t3, t1, a3
    mul t1, t1, a3
    add t2, a4, t2
    sltu a4, t2, a4
    add t1, t2, t1
    sltu t2, t1, t2
    add t0, t0, t3
    add a4, t0, a4
    add a4, a4, t2
    sw t1, 0(a5)
    addi a5, a5, -4
    addi a6, a6, -4
    li t0, 0
    bne a5, a7, .l510_17
    sw a4, 32(sp)
    slli a2, a2, 5
    sub a1, a1, a2
    addi a2, a1, -1043
    srai a1, a2, 31
    srli a1, a1, 27
    add a3, a2, a1
    srai a1, a3, 5
    andi a3, a3, -32
    sub a3, a2, a3
    slli a2, a1, 2
    addi a4, sp, 32
    add a2, a2, a4
    addi a4, a2, 4
    addi a5, sp, 12
    addi a2, sp, 32
    li a6, 8
.l510_18:
    blt a6, a1, .l510_19
    lw a7, -4(a4)
    li t0, 0
    bne a1, a6, .l510_20
    mv t1, t0
    j .l510_21
.l510_19:
    li t0, 0
    li a7, 0
    li t1, 0
    j .l510_21
.l510_20:
    lw t1, 0(a4)
.l510_21:
    addi t2, a3, -32
    or t0, t0, t1
    bltz t2, .l510_22
    sll a7, t0, a3
    j .l510_23
.l510_22:
    sll a7, a7, a3
    srli t0, t0, 1
    not t1, a3
    srl t0, t0, t1
    or a7, a7, t0
.l510_23:
    sw a7, 0(a5)
    addi a5, a5, 4
    addi a1, a1, 1
    addi a4, a4, 4
    bne a5, a2, .l510_18
    lw a3, 16(sp)
    lw a1, 12(sp)
    bltz a3, .l510_24
    mv a2, a3
    j .l510_25
.l510_24:
    addi a4, sp, 16
.l510_26:
    lw a5, 0(a4)
    not a5, a5
    sw a5, 0(a4)
    addi a4, a4, 4
    bne a4, a2, .l510_26
    lw a2, 16(sp)
    addi a1, a1, 1
.l510_25:
    fcvt.d.wu fa5, a2
    lui a2, %hi(.l510_27)
    fld fa4, %lo(.l510_27)(a2)
    lui a2, %hi(.l510_28)
    fld fa3, %lo(.l510_28)(a2)
    lw a4, 20(sp)
    slti a2, a3, 0
    xori a2, a2, 1
    fmul.d fa5, fa5, fa4
    fcvt.d.wu fa4, a4
    fmul.d fa4, fa4, fa3
    fadd.d fa3, fa5, fa4
    lw a3, 24(sp)
    fsub.d fa2, fa3, fa5
    fsub.d fa1, fa3, fa2
    fsub.d fa5, fa5, fa1
    fcvt.d.wu fa1, a3
    lui a3, %hi(.l510_29)
    fld ft0, %lo(.l510_29)(a3)
    lui a3, %hi(.l510_30)
    fld ft1, %lo(.l510_30)(a3)
    lw a3, 28(sp)
    fsub.d fa4, fa4, fa2
    fadd.d fa5, fa4, fa5
    fmul.d fa4, fa1, ft0
    fcvt.d.wu fa2, a3
    fmul.d fa2, fa2, ft1
    fadd.d fa1, fa4, fa2
    fsub.d ft0, fa1, fa4
    fsub.d ft1, fa1, ft0
    fsub.d fa4, fa4, ft1
    fsub.d fa2, fa2, ft0
    fadd.d fa4, fa2, fa4
    fadd.d fa2, fa3, fa1
    fsub.d ft0, fa2, fa3
    fsub.d ft1, fa2, ft0
    fsub.d fa3, fa3, ft1
    fsub.d fa1, fa1, ft0
    fadd.d fa3, fa1, fa3
    fadd.d fa5, fa5, fa4
    fadd.d fa5, fa3, fa5
    fadd.d fa4, fa2, fa5
    lui a3, %hi(.l510_31)
    fld fa3, %lo(.l510_31)(a3)
    lui a3, %hi(.l510_8)
    fld fa1, %lo(.l510_8)(a3)
    fsub.d fa2, fa2, fa4
    fadd.d fa5, fa5, fa2
    fmul.d fa2, fa4, fa3
    fmul.d fa1, fa4, fa1
    fsub.d ft0, fa1, fa4
    fsub.d fa1, fa1, ft0
    lui a3, %hi(.l510_32)
    fld ft0, %lo(.l510_32)(a3)
    lui a3, %hi(.l510_33)
    fld ft1, %lo(.l510_33)(a3)
    fsub.d ft2, fa4, fa1
    fmul.d ft3, fa1, ft0
    fsub.d ft3, ft3, fa2
    fmul.d fa1, fa1, ft1
    fsub.d fa1, ft3, fa1
    fmul.d ft0, ft2, ft0
    lui a3, %hi(.l510_34)
    fld ft3, %lo(.l510_34)(a3)
    fadd.d fa1, ft0, fa1
    fmul.d ft0, ft2, ft1
    fsub.d fa1, fa1, ft0
    fmul.d fa4, fa4, ft3
    fmul.d fa5, fa5, fa3
    fadd.d fa5, fa4, fa5
    fadd.d fa4, fa5, fa1
    fadd.d fa5, fa2, fa4
    fsub.d fa3, fa2, fa5
    fcvt.d.w fa2, zero
    flt.d a3, fa0, fa2
    fadd.d fa4, fa4, fa3
    addi sp, sp, 96
    bne a3, a2, .l510_35
    fneg.d fa5, fa5
    fneg.d fa4, fa4
.l510_35:
    fsd fa5, 0(a0)
    fsd fa4, 8(a0)
    beqz a3, .l510_11
    neg a1, a1
.l510_11:
    andi a1, a1, 3
.l510_12:
    mv a0, a1
    ret
    .section .rodata
    .balign 8
.l510_0:
    .quad 0x3fe921fb54442d18
.l510_2:
    .quad 0x4130000000000000
.l510_4:
    .quad 0x3fe45f306dc9c883
.l510_5:
    .quad 0xbff921fb54400000
.l510_6:
    .quad 0xbdd0b4611a600000
.l510_7:
    .quad 0x3ba3198a2e037073
.l510_8:
    .quad 0x41a0000002000000
.l510_9:
    .quad 0x3ba3198a30000000
.l510_10:
    .quad 0x39efc8f8d0000000
.l510_27:
    .quad 0x3df0000000000000
.l510_28:
    .quad 0x3bf0000000000000
.l510_29:
    .quad 0x39f0000000000000
.l510_30:
    .quad 0x37f0000000000000
.l510_31:
    .quad 0x3ff921fb54442d18
.l510_32:
    .quad 0x3ff921fb58000000
.l510_33:
    .quad 0x3e4dde9740000000
.l510_34:
    .quad 0x3c91a62633145c07
    .balign 4

__lasm_quarters.ilp32:
    lui a3, %hi(.l511_0)
    fld fa3, %lo(.l511_0)(a3)
    fmvp.d.x fa5, a0, a1
    fabs.d fa4, fa5
    fle.d a0, fa4, fa3
    bnez a0, .l511_1
    lui a0, %hi(.l511_2)
    fld fa3, %lo(.l511_2)(a0)
    flt.d a0, fa4, fa3
    beqz a0, .l511_3
    lui a0, %hi(.l511_4)
    fld fa4, %lo(.l511_4)(a0)
    fmul.d fa4, fa5, fa4
    fli.d fa3, 0.5
    fadd.d fa4, fa4, fa3
    lui a0, %hi(.l511_5)
    fld fa3, %lo(.l511_5)(a0)
    lui a0, %hi(.l511_6)
    fld fa2, %lo(.l511_6)(a0)
    fround.d fa1, fa4, rdn
    fmul.d fa3, fa1, fa3
    fadd.d fa5, fa5, fa3
    fmul.d fa3, fa1, fa2
    fadd.d fa2, fa3, fa5
    fsub.d fa0, fa2, fa5
    fsub.d ft0, fa2, fa0
    fsub.d fa5, fa5, ft0
    lui a0, %hi(.l511_7)
    fld ft0, %lo(.l511_7)(a0)
    lui a0, %hi(.l511_8)
    fld ft1, %lo(.l511_8)(a0)
    fsub.d fa3, fa3, fa0
    fadd.d fa5, fa3, fa5
    fmul.d fa3, fa1, ft0
    fmul.d fa0, fa1, ft1
    fsub.d ft0, fa0, fa1
    fsub.d fa0, fa0, ft0
    lui a0, %hi(.l511_9)
    fld ft0, %lo(.l511_9)(a0)
    lui a0, %hi(.l511_10)
    fld ft1, %lo(.l511_10)(a0)
    fsub.d fa1, fa1, fa0
    fmul.d ft2, fa0, ft0
    fsub.d ft2, ft2, fa3
    fmul.d fa0, fa0, ft1
    fsub.d fa0, ft2, fa0
    fmul.d ft0, fa1, ft0
    fadd.d fa0, ft0, fa0
    fmul.d fa1, fa1, ft1
    fsub.d fa1, fa0, fa1
    fneg.d fa0, fa3
    fsub.d fa3, fa2, fa3
    fsub.d ft0, fa3, fa2
    fsub.d ft1, fa3, ft0
    fsub.d fa2, fa2, ft1
    fsub.d fa0, fa0, ft0
    fadd.d fa2, fa0, fa2
    fadd.d fa5, fa5, fa2
    fsub.d fa5, fa5, fa1
    fadd.d fa2, fa3, fa5
    fsub.d fa3, fa3, fa2
    fadd.d fa5, fa5, fa3
    fsd fa2, 0(a2)
    fsd fa5, 8(a2)
    fcvt.w.d a0, fa4, rdn
    j .l511_11
.l511_1:
    li a0, 0
    fsd fa5, 0(a2)
    fcvt.d.w fa5, zero
    fsd fa5, 8(a2)
    ret
.l511_3:
    addi sp, sp, -96
    fmv.x.w a4, fa4
    fmvh.x.d a3, fa4
    srli a0, a3, 20
    sltiu a1, a0, 1078
    addi a5, a0, -1077
    srli a5, a5, 5
    addi a1, a1, -1
    and a1, a1, a5
    slli a3, a3, 12
    srli a3, a3, 12
    slli a5, a1, 2
    lui a6, %hi(__lasm_two_over_pi)
    addi a6, a6, %lo(__lasm_two_over_pi)
    add a5, a6, a5
    addi a6, sp, 68
    addi a7, sp, 96
    li t0, 37
    mv t1, a1
.l511_12:
    bltu t0, t1, .l511_13
    lw t2, 0(a5)
    j .l511_14
.l511_13:
    li t2, 0
.l511_14:
    sw t2, 0(a6)
    addi a6, a6, 4
    addi t1, t1, 1
    addi a5, a5, 4
    bne a6, a7, .l511_12
    li a5, 0
    li t1, 0
    addi a6, sp, 64
    addi a7, sp, 92
    addi t0, sp, 36
.l511_15:
    lw t2, 0(a7)
    mulhu t3, a4, t2
    add t1, t3, t1
    mul t2, a4, t2
    add t3, t2, a5
    sltu a5, t3, t2
    add a5, t1, a5
    sw t3, 0(a6)
    addi a6, a6, -4
    addi a7, a7, -4
    li t1, 0
    bne a6, t0, .l511_15
    li a4, 0
    li t0, 0
    lui a6, 256
    or a3, a3, a6
    sw a5, 36(sp)
    addi a5, sp, 60
    addi a6, sp, 92
    addi a7, sp, 32
.l511_16:
    lw t1, 0(a6)
    lw t2, 0(a5)
    mulhu t3, t1, a3
    mul t1, t1, a3
    add t2, a4, t2
    sltu a4, t2, a4
    add t1, t2, t1
    sltu t2, t1, t2
    add t0, t0, t3
    add a4, t0, a4
    add a4, a4, t2
    sw t1, 0(a5)
    addi a5, a5, -4
    addi a6, a6, -4
    li t0, 0
    bne a5, a7, .l511_16
    sw a4, 32(sp)
    slli a1, a1, 5
    sub a0, a0, a1
    addi a1, a0, -1043
    srai a0, a1, 31
    srli a0, a0, 27
    add a3, a1, a0
    srai a0, a3, 5
    andi a3, a3, -32
    sub a3, a1, a3
    slli a1, a0, 2
    addi a4, sp, 32
    add a1, a1, a4
    addi a4, a1, 4
    addi a5, sp, 12
    addi a1, sp, 32
    li a6, 8
.l511_17:
    blt a6, a0, .l511_18
    lw a7, -4(a4)
    li t0, 0
    bne a0, a6, .l511_19
    mv t1, t0
    j .l511_20
.l511_18:
    li t0, 0
    li a7, 0
    li t1, 0
    j .l511_20
.l511_19:
    lw t1, 0(a4)
.l511_20:
    addi t2, a3, -32
    or t0, t0, t1
    bltz t2, .l511_21
    sll a7, t0, a3
    j .l511_22
.l511_21:
    sll a7, a7, a3
    srli t0, t0, 1
    not t1, a3
    srl t0, t0, t1
    or a7, a7, t0
.l511_22:
    sw a7, 0(a5)
    addi a5, a5, 4
    addi a0, a0, 1
    addi a4, a4, 4
    bne a5, a1, .l511_17
    lw a3, 16(sp)
    lw a0, 12(sp)
    bltz a3, .l511_23
    mv a1, a3
    j .l511_24
.l511_23:
    addi a4, sp, 16
.l511_25:
    lw a5, 0(a4)
    not a5, a5
    sw a5, 0(a4)
    addi a4, a4, 4
    bne a4, a1, .l511_25
    lw a1, 16(sp)
    addi a0, a0, 1
.l511_24:
    fcvt.d.wu fa4, a1
    lui a1, %hi(.l511_26)
    fld fa3, %lo(.l511_26)(a1)
    lui a1, %hi(.l511_27)
    fld fa2, %lo(.l511_27)(a1)
    lw a4, 20(sp)
    slti a1, a3, 0
    xori a1, a1, 1
    fmul.d fa4, fa4, fa3
    fcvt.d.wu fa3, a4
    fmul.d fa3, fa3, fa2
    fadd.d fa2, fa4, fa3
    lw a3, 24(sp)
    fsub.d fa1, fa2, fa4
    fsub.d fa0, fa2, fa1
    fsub.d fa4, fa4, fa0
    fcvt.d.wu fa0, a3
    lui a3, %hi(.l511_28)
    fld ft0, %lo(.l511_28)(a3)
    lui a3, %hi(.l511_29)
    fld ft1, %lo(.l511_29)(a3)
    lw a3, 28(sp)
    fsub.d fa3, fa3, fa1
    fadd.d fa4, fa3, fa4
    fmul.d fa3, fa0, ft0
    fcvt.d.wu fa1, a3
    fmul.d fa1, fa1, ft1
    fadd.d fa0, fa3, fa1
    fsub.d ft0, fa0, fa3
    fsub.d ft1, fa0, ft0
    fsub.d fa3, fa3, ft1
    fsub.d fa1, fa1, ft0
    fadd.d fa3, fa1, fa3
    fadd.d fa1, fa2, fa0
    fsub.d ft0, fa1, fa2
    fsub.d ft1, fa1, ft0
    fsub.d fa2, fa2, ft1
    fsub.d fa0, fa0, ft0
    fadd.d fa2, fa0, fa2
    fadd.d fa4, fa4, fa3
    fadd.d fa4, fa2, fa4
    fadd.d fa3, fa1, fa4
    lui a3, %hi(.l511_30)
    fld fa2, %lo(.l511_30)(a3)
    lui a3, %hi(.l511_8)
    fld fa0, %lo(.l511_8)(a3)
    fsub.d fa1, fa1, fa3
    fadd.d fa4, fa4, fa1
    fmul.d fa1, fa3, fa2
    fmul.d fa0, fa3, fa0
    fsub.d ft0, fa0, fa3
    fsub.d fa0, fa0, ft0
    lui a3, %hi(.l511_31)
    fld ft0, %lo(.l511_31)(a3)
    lui a3, %hi(.l511_32)
    fld ft1, %lo(.l511_32)(a3)
    fsub.d ft2, fa3, fa0
    fmul.d ft3, fa0, ft0
    fsub.d ft3, ft3, fa1
    fmul.d fa0, fa0, ft1
    fsub.d fa0, ft3, fa0
    fmul.d ft0, ft2, ft0
    lui a3, %hi(.l511_33)
    fld ft3, %lo(.l511_33)(a3)
    fadd.d fa0, ft0, fa0
    fmul.d ft0, ft2, ft1
    fsub.d fa0, fa0, ft0
    fmul.d fa3, fa3, ft3
    fmul.d fa4, fa4, fa2
    fadd.d fa4, fa3, fa4
    fadd.d fa3, fa4, fa0
    fadd.d fa4, fa1, fa3
    fsub.d fa2, fa1, fa4
    fcvt.d.w fa1, zero
    flt.d a3, fa5, fa1
    fadd.d fa5, fa3, fa2
    addi sp, sp, 96
    bne a3, a1, .l511_34
    fneg.d fa4, fa4
    fneg.d fa5, fa5
.l511_34:
    fsd fa4, 0(a2)
    fsd fa5, 8(a2)
    beqz a3, .l511_11
    neg a0, a0
.l511_11:
    andi a0, a0, 3
    ret
    .section .rodata
    .balign 8
.l511_0:
    .quad 0x3fe921fb54442d18
.l511_2:
    .quad 0x4130000000000000
.l511_4:
    .quad 0x3fe45f306dc9c883
.l511_5:
    .quad 0xbff921fb54400000
.l511_6:
    .quad 0xbdd0b4611a600000
.l511_7:
    .quad 0x3ba3198a2e037073
.l511_8:
    .quad 0x41a0000002000000
.l511_9:
    .quad 0x3ba3198a30000000
.l511_10:
    .quad 0x39efc8f8d0000000
.l511_26:
    .quad 0x3df0000000000000
.l511_27:
    .quad 0x3bf0000000000000
.l511_28:
    .quad 0x39f0000000000000
.l511_29:
    .quad 0x37f0000000000000
.l511_30:
    .quad 0x3ff921fb54442d18
.l511_31:
    .quad 0x3ff921fb58000000
.l511_32:
    .quad 0x3e4dde9740000000
.l511_33:
    .quad 0x3c91a62633145c07
    .balign 4

__lasm_sin:
    lui a0, %hi(.l512_0)
    fld fa5, %lo(.l512_0)(a0)
    lui a0, %hi(.l512_1)
    fld fa4, %lo(.l512_1)(a0)
    fmul.d fa3, fa0, fa0
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa4
    lui a0, %hi(.l512_2)
    fld fa4, %lo(.l512_2)(a0)
    lui a0, %hi(.l512_3)
    fld fa2, %lo(.l512_3)(a0)
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa4
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa2
    lui a0, %hi(.l512_4)
    fld fa4, %lo(.l512_4)(a0)
    lui a0, %hi(.l512_5)
    fld fa2, %lo(.l512_5)(a0)
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa4
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa2
    lui a0, %hi(.l512_6)
    fld fa4, %lo(.l512_6)(a0)
    fmul.d fa5, fa3, fa5
    lui a0, %hi(.l512_7)
    fld fa2, %lo(.l512_7)(a0)
    fadd.d fa5, fa5, fa4
    fmul.d fa4, fa3, fa0
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa2
    fmul.d fa5, fa4, fa5
    fli.d fa4, 0.5
    fneg.d fa4, fa4
    fmul.d fa4, fa3, fa4
    fli.d fa3, 1.0
    fadd.d fa4, fa4, fa3
    fmul.d fa4, fa4, fa1
    fadd.d fa5, fa4, fa5
    fadd.d fa0, fa5, fa0
    ret
    .section .rodata
    .balign 8
.l512_0:
    .quad 0x3ce952c77030ad4a
.l512_1:
    .quad 0xbd6ae7f3e733b81f
.l512_2:
    .quad 0x3de6124613a86d09
.l512_3:
    .quad 0xbe5ae64567f544e4
.l512_4:
    .quad 0x3ec71de3a556c734
.l512_5:
    .quad 0xbf2a01a01a01a01a
.l512_6:
    .quad 0x3f81111111111111
.l512_7:
    .quad 0xbfc5555555555555
    .balign 4

__lasm_sin.ilp32:
    fld fa5, 0(a0)
    lui a1, %hi(.l513_0)
    fld fa4, %lo(.l513_0)(a1)
    lui a1, %hi(.l513_1)
    fld fa3, %lo(.l513_1)(a1)
    fmul.d fa2, fa5, fa5
    fmul.d fa4, fa2, fa4
    fadd.d fa4, fa4, fa3
    lui a1, %hi(.l513_2)
    fld fa3, %lo(.l513_2)(a1)
    lui a1, %hi(.l513_3)
    fld fa1, %lo(.l513_3)(a1)
    fmul.d fa4, fa2, fa4
    fadd.d fa4, fa4, fa3
    fmul.d fa4, fa2, fa4
    fadd.d fa4, fa4, fa1
    lui a1, %hi(.l513_4)
    fld fa3, %lo(.l513_4)(a1)
    lui a1, %hi(.l513_5)
    fld fa1, %lo(.l513_5)(a1)
    fmul.d fa4, fa2, fa4
    fadd.d fa4, fa4, fa3
    fmul.d fa4, fa2, fa4
    fadd.d fa4, fa4, fa1
    lui a1, %hi(.l513_6)
    fld fa3, %lo(.l513_6)(a1)
    fmul.d fa4, fa2, fa4
    lui a1, %hi(.l513_7)
    fld fa1, %lo(.l513_7)(a1)
    fadd.d fa4, fa4, fa3
    fmul.d fa3, fa5, fa2
    fmul.d fa4, fa2, fa4
    fadd.d fa4, fa4, fa1
    fmul.d fa4, fa3, fa4
    fld fa3, 8(a0)
    fli.d fa1, 0.5
    fneg.d fa1, fa1
    fmul.d fa2, fa2, fa1
    fli.d fa1, 1.0
    fadd.d fa2, fa2, fa1
    fmul.d fa3, fa3, fa2
    fadd.d fa4, fa3, fa4
    fadd.d fa5, fa5, fa4
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
    .section .rodata
    .balign 8
.l513_0:
    .quad 0x3ce952c77030ad4a
.l513_1:
    .quad 0xbd6ae7f3e733b81f
.l513_2:
    .quad 0x3de6124613a86d09
.l513_3:
    .quad 0xbe5ae64567f544e4
.l513_4:
    .quad 0x3ec71de3a556c734
.l513_5:
    .quad 0xbf2a01a01a01a01a
.l513_6:
    .quad 0x3f81111111111111
.l513_7:
    .quad 0xbfc5555555555555
    .balign 4

__lasm_cos:
    fmul.d fa5, fa0, fa0
    lui a0, %hi(.l514_0)
    fld fa4, %lo(.l514_0)(a0)
    lui a0, %hi(.l514_1)
    fld fa3, %lo(.l514_1)(a0)
    lui a0, %hi(.l514_2)
    fld fa2, %lo(.l514_2)(a0)
    fmul.d fa4, fa5, fa4
    fadd.d fa4, fa4, fa3
    fmul.d fa4, fa5, fa4
    fadd.d fa4, fa4, fa2
    lui a0, %hi(.l514_3)
    fld fa3, %lo(.l514_3)(a0)
    lui a0, %hi(.l514_4)
    fld fa2, %lo(.l514_4)(a0)
    fmul.d fa4, fa5, fa4
    fadd.d fa4, fa4, fa3
    fmul.d fa4, fa5, fa4
    fadd.d fa4, fa4, fa2
    lui a0, %hi(.l514_5)
    fld fa3, %lo(.l514_5)(a0)
    fmul.d fa4, fa5, fa4
    lui a0, %hi(.l514_6)
    fld fa2, %lo(.l514_6)(a0)
    fadd.d fa4, fa4, fa3
    fmul.d fa3, fa5, fa5
    fmul.d fa4, fa5, fa4
    fadd.d fa4, fa4, fa2
    fmul.d fa4, fa3, fa4
    fli.d fa3, 0.5
    fneg.d fa3, fa3
    fmul.d fa5, fa5, fa3
    fli.d fa3, 1.0
    fadd.d fa2, fa5, fa3
    fsub.d fa3, fa3, fa2
    fadd.d fa5, fa5, fa3
    fadd.d fa5, fa5, fa4
    fmul.d fa4, fa0, fa1
    fsub.d fa5, fa5, fa4
    fadd.d fa0, fa2, fa5
    ret
    .section .rodata
    .balign 8
.l514_0:
    .quad 0x3d2ae7f3e733b81f
.l514_1:
    .quad 0xbda93974a8c07c9d
.l514_2:
    .quad 0x3e21eed8eff8d898
.l514_3:
    .quad 0xbe927e4fb7789f5c
.l514_4:
    .quad 0x3efa01a01a01a01a
.l514_5:
    .quad 0xbf56c16c16c16c17
.l514_6:
    .quad 0x3fa5555555555555
    .balign 4

__lasm_cos.ilp32:
    fld fa5, 0(a0)
    fmul.d fa4, fa5, fa5
    fmul.d fa3, fa4, fa4
    lui a1, %hi(.l515_0)
    fld fa2, %lo(.l515_0)(a1)
    lui a1, %hi(.l515_1)
    fld fa1, %lo(.l515_1)(a1)
    lui a1, %hi(.l515_2)
    fld fa0, %lo(.l515_2)(a1)
    fmul.d fa2, fa4, fa2
    fadd.d fa2, fa2, fa1
    fmul.d fa2, fa4, fa2
    fadd.d fa2, fa2, fa0
    lui a1, %hi(.l515_3)
    fld fa1, %lo(.l515_3)(a1)
    lui a1, %hi(.l515_4)
    fld fa0, %lo(.l515_4)(a1)
    fmul.d fa2, fa4, fa2
    fadd.d fa2, fa2, fa1
    fmul.d fa2, fa4, fa2
    fadd.d fa2, fa2, fa0
    lui a1, %hi(.l515_5)
    fld fa1, %lo(.l515_5)(a1)
    lui a1, %hi(.l515_6)
    fld fa0, %lo(.l515_6)(a1)
    fmul.d fa2, fa4, fa2
    fadd.d fa2, fa2, fa1
    fmul.d fa2, fa4, fa2
    fadd.d fa2, fa2, fa0
    fmul.d fa3, fa3, fa2
    fli.d fa2, 0.5
    fneg.d fa2, fa2
    fmul.d fa4, fa4, fa2
    fli.d fa2, 1.0
    fadd.d fa1, fa4, fa2
    fld fa0, 8(a0)
    fsub.d fa2, fa2, fa1
    fadd.d fa4, fa4, fa2
    fadd.d fa4, fa4, fa3
    fmul.d fa5, fa5, fa0
    fsub.d fa5, fa4, fa5
    fadd.d fa5, fa1, fa5
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
    .section .rodata
    .balign 8
.l515_0:
    .quad 0x3d2ae7f3e733b81f
.l515_1:
    .quad 0xbda93974a8c07c9d
.l515_2:
    .quad 0x3e21eed8eff8d898
.l515_3:
    .quad 0xbe927e4fb7789f5c
.l515_4:
    .quad 0x3efa01a01a01a01a
.l515_5:
    .quad 0xbf56c16c16c16c17
.l515_6:
    .quad 0x3fa5555555555555
    .balign 4

sin:
    fabs.d fa5, fa0
    fli.d fa4, inf
    flt.d a0, fa5, fa4
    beqz a0, .l516_0
    lui a0, %hi(.l516_1)
    fld fa4, %lo(.l516_1)(a0)
    flt.d a0, fa5, fa4
    bnez a0, .l516_2
    addi sp, sp, -32
    sw ra, 28(sp)
    sw s0, 24(sp)
    addi a0, sp, 8
    call __lasm_quarters
    fld fa0, 8(sp)
    fld fa1, 16(sp)
    mv s0, a0
    andi a0, a0, 1
    bnez a0, .l516_3
    call __lasm_sin
    j .l516_4
.l516_0:
    feq.d a0, fa0, fa0
    beqz a0, .l516_2
    fli.d fa0, nan
    ret
.l516_3:
    call __lasm_cos
.l516_4:
    li a0, 2
    bltu s0, a0, .l516_5
    fneg.d fa0, fa0
.l516_5:
    lw ra, 28(sp)
    lw s0, 24(sp)
    addi sp, sp, 32
.l516_2:
    ret
    .section .rodata
    .balign 8
.l516_1:
    .quad 0x3e40000000000000
    .balign 4

sin.ilp32:
    fmvp.d.x fa5, a0, a1
    fabs.d fa4, fa5
    fli.d fa3, inf
    flt.d a0, fa4, fa3
    beqz a0, .l517_0
    lui a0, %hi(.l517_1)
    fld fa3, %lo(.l517_1)(a0)
    flt.d a0, fa4, fa3
    bnez a0, .l517_2
    addi sp, sp, -48
    sw ra, 44(sp)
    sw s0, 40(sp)
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    addi a2, sp, 24
    call __lasm_quarters
    mv s0, a0
    andi a0, a0, 1
    bnez a0, .l517_3
    lw a0, 36(sp)
    lw a1, 32(sp)
    lw a2, 28(sp)
    lw a3, 24(sp)
    sw a0, 20(sp)
    sw a1, 16(sp)
    sw a2, 12(sp)
    sw a3, 8(sp)
    addi a0, sp, 8
    call __lasm_sin
    j .l517_4
.l517_0:
    feq.d a0, fa5, fa5
    beqz a0, .l517_2
    fli.d fa5, nan
    j .l517_2
.l517_3:
    lw a0, 36(sp)
    lw a1, 32(sp)
    lw a2, 28(sp)
    lw a3, 24(sp)
    sw a0, 20(sp)
    sw a1, 16(sp)
    sw a2, 12(sp)
    sw a3, 8(sp)
    addi a0, sp, 8
    call __lasm_cos
.l517_4:
    fmvp.d.x fa5, a0, a1
    li a0, 2
    bltu s0, a0, .l517_5
    fneg.d fa5, fa5
.l517_5:
    lw ra, 44(sp)
    lw s0, 40(sp)
    addi sp, sp, 48
.l517_2:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
    .section .rodata
    .balign 8
.l517_1:
    .quad 0x3e40000000000000
    .balign 4

cos:
    fabs.d fa5, fa0
    fli.d fa4, inf
    flt.d a0, fa5, fa4
    beqz a0, .l518_0
    addi sp, sp, -32
    sw ra, 28(sp)
    sw s0, 24(sp)
    addi a0, sp, 8
    call __lasm_quarters
    fld fa0, 8(sp)
    fld fa1, 16(sp)
    andi a1, a0, 1
    addi s0, a0, 1
    bnez a1, .l518_1
    call __lasm_cos
    j .l518_2
.l518_0:
    feq.d a0, fa0, fa0
    beqz a0, .l518_3
    fli.d fa0, nan
    ret
.l518_1:
    call __lasm_sin
.l518_2:
    andi s0, s0, 2
    beqz s0, .l518_4
    fneg.d fa0, fa0
.l518_4:
    lw ra, 28(sp)
    lw s0, 24(sp)
    addi sp, sp, 32
.l518_3:
    ret

cos.ilp32:
    fmvp.d.x fa5, a0, a1
    fabs.d fa4, fa5
    fli.d fa3, inf
    flt.d a0, fa4, fa3
    beqz a0, .l519_0
    addi sp, sp, -48
    sw ra, 44(sp)
    sw s0, 40(sp)
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    addi a2, sp, 24
    call __lasm_quarters
    andi a1, a0, 1
    addi s0, a0, 1
    bnez a1, .l519_1
    lw a0, 36(sp)
    lw a1, 32(sp)
    lw a2, 28(sp)
    lw a3, 24(sp)
    sw a0, 20(sp)
    sw a1, 16(sp)
    sw a2, 12(sp)
    sw a3, 8(sp)
    addi a0, sp, 8
    call __lasm_cos
    j .l519_2
.l519_0:
    feq.d a0, fa5, fa5
    beqz a0, .l519_3
    fli.d fa5, nan
    j .l519_3
.l519_1:
    lw a0, 36(sp)
    lw a1, 32(sp)
    lw a2, 28(sp)
    lw a3, 24(sp)
    sw a0, 20(sp)
    sw a1, 16(sp)
    sw a2, 12(sp)
    sw a3, 8(sp)
    addi a0, sp, 8
    call __lasm_sin
.l519_2:
    fmvp.d.x fa5, a0, a1
    andi s0, s0, 2
    beqz s0, .l519_4
    fneg.d fa5, fa5
.l519_4:
    lw ra, 44(sp)
    lw s0, 40(sp)
    addi sp, sp, 48
.l519_3:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret

sincos:
    addi sp, sp, -64
    sw ra, 60(sp)
    sw s0, 56(sp)
    sw s1, 52(sp)
    sw s2, 48(sp)
    fsd fs0, 40(sp)
    fsd fs1, 32(sp)
    fsd fs2, 24(sp)
    fsd fs3, 16(sp)
    fmv.d fs0, fa0
    fabs.d fs3, fa0
    fli.d fa5, inf
    flt.d a2, fs3, fa5
    mv s0, a1
    mv s1, a0
    beqz a2, .l520_0
    mv a0, sp
    fmv.d fa0, fs0
    call __lasm_quarters
    lui a1, %hi(.l520_1)
    fld fa5, %lo(.l520_1)(a1)
    fld fs1, 0(sp)
    fld fs2, 8(sp)
    flt.d a1, fs3, fa5
    mv s2, a0
    bnez a1, .l520_2
    fmv.d fa0, fs1
    fmv.d fa1, fs2
    call __lasm_sin
    fmv.d fs0, fa0
.l520_2:
    fmv.d fa0, fs1
    fmv.d fa1, fs2
    call __lasm_cos
    andi a0, s2, 1
    beqz a0, .l520_3
    fmv.d fa5, fa0
    j .l520_4
.l520_0:
    feq.d a0, fs0, fs0
    beqz a0, .l520_5
    fli.d fs0, nan
.l520_5:
    fsd fs0, 0(s0)
    fsd fs0, 0(s1)
    j .l520_6
.l520_3:
    fmv.d fa5, fs0
    fmv.d fs0, fa0
.l520_4:
    li a0, 2
    bltu s2, a0, .l520_7
    fneg.d fa5, fa5
.l520_7:
    addi s2, s2, 1
    andi a0, s2, 2
    fsd fa5, 0(s1)
    beqz a0, .l520_8
    fneg.d fs0, fs0
.l520_8:
    fsd fs0, 0(s0)
.l520_6:
    lw ra, 60(sp)
    lw s0, 56(sp)
    lw s1, 52(sp)
    lw s2, 48(sp)
    fld fs0, 40(sp)
    fld fs1, 32(sp)
    fld fs2, 24(sp)
    fld fs3, 16(sp)
    addi sp, sp, 64
    ret
    .section .rodata
    .balign 8
.l520_1:
    .quad 0x3e40000000000000
    .balign 4

sincos.ilp32:
    addi sp, sp, -64
    sw ra, 60(sp)
    sw s0, 56(sp)
    sw s1, 52(sp)
    sw s2, 48(sp)
    fmvp.d.x fa4, a0, a1
    fabs.d fa3, fa4
    fli.d fa5, inf
    flt.d a0, fa3, fa5
    mv s0, a3
    mv s1, a2
    beqz a0, .l521_0
    fmv.x.w a0, fa4
    fsd fa4, 8(sp)
    fmvh.x.d a1, fa4
    addi a2, sp, 32
    fsd fa3, 0(sp)
    call __lasm_quarters
    lui a1, %hi(.l521_1)
    fld fa5, %lo(.l521_1)(a1)
    fld fa4, 0(sp)
    flt.d a1, fa4, fa5
    mv s2, a0
    bnez a1, .l521_2
    lw a0, 44(sp)
    lw a1, 40(sp)
    lw a2, 36(sp)
    lw a3, 32(sp)
    sw a0, 28(sp)
    sw a1, 24(sp)
    sw a2, 20(sp)
    sw a3, 16(sp)
    addi a0, sp, 16
    call __lasm_sin
    fmvp.d.x fa5, a0, a1
    fsd fa5, 8(sp)
.l521_2:
    addi a0, sp, 32
    call __lasm_cos
    andi a2, s2, 1
    fmvp.d.x fa4, a0, a1
    beqz a2, .l521_3
    fmv.d fa5, fa4
    fld fa4, 8(sp)
    j .l521_4
.l521_0:
    feq.d a0, fa4, fa4
    beqz a0, .l521_5
    fli.d fa4, nan
.l521_5:
    fsd fa4, 0(s0)
    fsd fa4, 0(s1)
    j .l521_6
.l521_3:
    fld fa5, 8(sp)
.l521_4:
    li a0, 2
    bltu s2, a0, .l521_7
    fneg.d fa5, fa5
.l521_7:
    addi s2, s2, 1
    andi a0, s2, 2
    fsd fa5, 0(s1)
    beqz a0, .l521_8
    fneg.d fa4, fa4
.l521_8:
    fsd fa4, 0(s0)
.l521_6:
    lw ra, 60(sp)
    lw s0, 56(sp)
    lw s1, 52(sp)
    lw s2, 48(sp)
    addi sp, sp, 64
    ret
    .section .rodata
    .balign 8
.l521_1:
    .quad 0x3e40000000000000
    .balign 4

tan:
    fabs.d fa5, fa0
    fli.d fa4, inf
    flt.d a0, fa5, fa4
    beqz a0, .l522_0
    lui a0, %hi(.l522_1)
    fld fa4, %lo(.l522_1)(a0)
    flt.d a0, fa5, fa4
    bnez a0, .l522_2
    addi sp, sp, -32
    sw ra, 28(sp)
    addi a0, sp, 8
    call __lasm_quarters
    fld fa4, 8(sp)
    lui a1, %hi(.l522_3)
    fld fa5, %lo(.l522_3)(a1)
    fmul.d fa3, fa4, fa4
    fmul.d fa2, fa4, fa5
    fsub.d fa1, fa2, fa4
    fsub.d fa1, fa2, fa1
    fsub.d fa0, fa4, fa1
    fmul.d fa2, fa1, fa1
    fsub.d fa2, fa2, fa3
    fmul.d ft0, fa1, fa0
    fadd.d fa2, fa2, ft0
    fadd.d fa2, ft0, fa2
    fmul.d ft0, fa0, fa0
    fadd.d fa2, ft0, fa2
    fmul.d ft0, fa4, fa3
    lui a1, %hi(.l522_4)
    fld ft1, %lo(.l522_4)(a1)
    lui a1, %hi(.l522_5)
    fld ft2, %lo(.l522_5)(a1)
    lui a1, %hi(.l522_6)
    fld ft3, %lo(.l522_6)(a1)
    fmul.d ft1, fa3, ft1
    fadd.d ft1, ft1, ft2
    fmul.d ft1, fa3, ft1
    fadd.d ft1, ft1, ft3
    lui a1, %hi(.l522_7)
    fld ft2, %lo(.l522_7)(a1)
    lui a1, %hi(.l522_8)
    fld ft3, %lo(.l522_8)(a1)
    fmul.d ft1, fa3, ft1
    fadd.d ft1, ft1, ft2
    fmul.d ft1, fa3, ft1
    fadd.d ft1, ft1, ft3
    lui a1, %hi(.l522_9)
    fld ft2, %lo(.l522_9)(a1)
    lui a1, %hi(.l522_10)
    fld ft3, %lo(.l522_10)(a1)
    fmul.d ft1, fa3, ft1
    fadd.d ft1, ft1, ft2
    fmul.d ft1, fa3, ft1
    fadd.d ft1, ft1, ft3
    fmul.d ft5, ft0, ft1
    fmul.d ft1, fa3, fa5
    fsub.d ft2, ft1, fa3
    fsub.d ft1, ft1, ft2
    fsub.d ft2, fa3, ft1
    fmul.d ft3, fa1, ft1
    fsub.d ft3, ft3, ft0
    fmul.d ft1, ft1, fa0
    fadd.d ft1, ft1, ft3
    fmul.d fa1, fa1, ft2
    fadd.d fa1, fa1, ft1
    fmul.d fa0, fa0, ft2
    fadd.d fa1, fa0, fa1
    fcvt.d.w fa0, zero
    fmul.d ft1, fa3, fa0
    fmul.d ft2, fa4, fa2
    fadd.d ft1, ft1, ft2
    fadd.d fa1, fa1, ft1
    lui a1, %hi(.l522_11)
    fld ft1, %lo(.l522_11)(a1)
    fadd.d ft2, ft0, fa1
    fsub.d ft0, ft0, ft2
    fadd.d fa1, fa1, ft0
    fdiv.d ft0, ft2, ft1
    fmul.d ft3, ft0, ft1
    fmul.d ft4, ft0, fa5
    fsub.d ft6, ft4, ft0
    fsub.d ft4, ft4, ft6
    fsub.d ft6, ft0, ft4
    fmul.d ft7, ft4, ft1
    fsub.d ft7, ft7, ft3
    fmul.d ft4, ft4, fa0
    fadd.d ft4, ft4, ft7
    fmul.d ft7, ft6, ft1
    fadd.d ft4, ft4, ft7
    fmul.d ft6, ft6, fa0
    fadd.d ft4, ft6, ft4
    fsub.d ft2, ft2, ft3
    fsub.d ft2, ft2, ft4
    fadd.d fa1, fa1, ft2
    fmul.d ft2, ft0, fa0
    fsub.d fa1, fa1, ft2
    fdiv.d fa1, fa1, ft1
    fadd.d ft6, ft0, fa1
    fsub.d ft0, ft0, ft6
    fadd.d fa1, fa1, ft0
    fld ft0, 16(sp)
    fli.d ft1, 0.5
    fneg.d ft2, ft1
    fmul.d ft3, fa3, ft2
    fli.d ft4, 1.0
    fadd.d ft1, ft3, ft4
    fmul.d ft7, ft0, ft1
    fmul.d ft5, fa3, ft5
    fadd.d fa6, ft5, ft6
    fsub.d fa7, fa6, ft6
    fsub.d ft8, fa6, fa7
    fsub.d ft6, ft6, ft8
    fsub.d ft5, ft5, fa7
    fadd.d ft5, ft5, ft6
    fadd.d fa1, fa1, fa0
    fadd.d fa1, fa1, ft5
    fadd.d fa0, fa6, fa1
    fsub.d ft5, fa6, fa0
    fadd.d fa1, fa1, ft5
    fadd.d ft5, fa4, fa0
    fsub.d ft6, ft5, fa4
    fsub.d fa6, ft5, ft6
    fsub.d fa6, fa4, fa6
    fsub.d fa0, fa0, ft6
    fadd.d fa0, fa0, fa6
    fadd.d fa1, ft7, fa1
    fadd.d fa0, fa1, fa0
    fadd.d fa1, ft5, fa0
    fsub.d ft5, ft5, fa1
    fadd.d fa0, fa0, ft5
    fmul.d ft5, fa3, fa3
    lui a1, %hi(.l522_12)
    fld ft6, %lo(.l522_12)(a1)
    lui a1, %hi(.l522_13)
    fld ft7, %lo(.l522_13)(a1)
    lui a1, %hi(.l522_14)
    fld fa6, %lo(.l522_14)(a1)
    fmul.d ft6, fa3, ft6
    fadd.d ft6, ft6, ft7
    fmul.d ft6, fa3, ft6
    fadd.d ft6, ft6, fa6
    lui a1, %hi(.l522_15)
    fld ft7, %lo(.l522_15)(a1)
    lui a1, %hi(.l522_16)
    fld fa6, %lo(.l522_16)(a1)
    fmul.d ft6, fa3, ft6
    fadd.d ft6, ft6, ft7
    fmul.d ft6, fa3, ft6
    fadd.d ft6, ft6, fa6
    lui a1, %hi(.l522_17)
    fld ft7, %lo(.l522_17)(a1)
    lui a1, %hi(.l522_18)
    fld fa6, %lo(.l522_18)(a1)
    fmul.d ft6, fa3, ft6
    fadd.d ft6, ft6, ft7
    fmul.d fa3, fa3, ft6
    fadd.d fa3, fa3, fa6
    fmul.d fa3, ft5, fa3
    fli.d ft5, -1.0
    fadd.d ft5, ft1, ft5
    fsub.d ft6, ft5, ft1
    fadd.d ft4, ft6, ft4
    fsub.d ft3, ft3, ft5
    fadd.d ft3, ft3, ft4
    fmul.d fa2, fa2, ft2
    fmul.d fa4, fa4, ft0
    fsub.d fa4, fa2, fa4
    fadd.d fa2, ft1, fa3
    fsub.d ft0, fa2, ft1
    fsub.d ft2, ft0, fa2
    fadd.d ft1, ft1, ft2
    fsub.d fa3, fa3, ft0
    fadd.d fa3, fa3, ft1
    fadd.d fa4, ft3, fa4
    fadd.d fa3, fa4, fa3
    fadd.d fa4, fa2, fa3
    fsub.d fa2, fa2, fa4
    andi a0, a0, 1
    fadd.d fa3, fa3, fa2
    lw ra, 28(sp)
    addi sp, sp, 32
    bnez a0, .l522_19
    fdiv.d fa2, fa1, fa4
    fmul.d ft0, fa4, fa2
    fmul.d ft1, fa2, fa5
    fmul.d fa5, fa4, fa5
    fsub.d ft2, ft1, fa2
    fsub.d ft1, ft1, ft2
    fsub.d ft2, fa5, fa4
    fsub.d fa5, fa5, ft2
    fsub.d ft2, fa2, ft1
    fsub.d ft3, fa4, fa5
    fmul.d ft4, fa5, ft1
    fsub.d ft4, ft4, ft0
    fmul.d ft1, ft3, ft1
    fadd.d ft1, ft1, ft4
    fmul.d fa5, fa5, ft2
    fadd.d fa5, fa5, ft1
    fmul.d ft1, ft3, ft2
    fadd.d fa5, ft1, fa5
    fsub.d fa1, fa1, ft0
    fsub.d fa5, fa1, fa5
    fadd.d fa5, fa0, fa5
    fmul.d fa3, fa3, fa2
    fsub.d fa5, fa5, fa3
    fdiv.d fa5, fa5, fa4
    fadd.d fa0, fa2, fa5
.l522_2:
    ret
.l522_0:
    feq.d a0, fa0, fa0
    beqz a0, .l522_2
    fli.d fa0, nan
    ret
.l522_19:
    fdiv.d fa2, fa4, fa1
    fmul.d ft0, fa1, fa2
    fmul.d ft1, fa2, fa5
    fmul.d fa5, fa1, fa5
    fsub.d ft2, ft1, fa2
    fsub.d ft1, ft1, ft2
    fsub.d ft2, fa5, fa1
    fsub.d fa5, fa5, ft2
    fsub.d ft2, fa2, ft1
    fsub.d ft3, fa1, fa5
    fmul.d ft4, fa5, ft1
    fsub.d ft4, ft4, ft0
    fmul.d ft1, ft1, ft3
    fadd.d ft1, ft1, ft4
    fmul.d fa5, fa5, ft2
    fadd.d fa5, fa5, ft1
    fmul.d ft1, ft3, ft2
    fadd.d fa5, ft1, fa5
    fsub.d fa4, fa4, ft0
    fsub.d fa5, fa4, fa5
    fadd.d fa5, fa3, fa5
    fmul.d fa4, fa2, fa0
    fsub.d fa5, fa5, fa4
    fdiv.d fa5, fa5, fa1
    fadd.d fa5, fa2, fa5
    fneg.d fa0, fa5
    ret
    .section .rodata
    .balign 8
.l522_1:
    .quad 0x3e40000000000000
.l522_3:
    .quad 0x41a0000002000000
.l522_4:
    .quad 0x3ce952c77030ad4a
.l522_5:
    .quad 0xbd6ae7f3e733b81f
.l522_6:
    .quad 0x3de6124613a86d09
.l522_7:
    .quad 0xbe5ae64567f544e4
.l522_8:
    .quad 0x3ec71de3a556c734
.l522_9:
    .quad 0xbf2a01a01a01a01a
.l522_10:
    .quad 0x3f81111111111111
.l522_11:
    .quad 0xc018000000000000
.l522_12:
    .quad 0x3d2ae7f3e733b81f
.l522_13:
    .quad 0xbda93974a8c07c9d
.l522_14:
    .quad 0x3e21eed8eff8d898
.l522_15:
    .quad 0xbe927e4fb7789f5c
.l522_16:
    .quad 0x3efa01a01a01a01a
.l522_17:
    .quad 0xbf56c16c16c16c17
.l522_18:
    .quad 0x3fa5555555555555
    .balign 4

tan.ilp32:
    fmvp.d.x fa5, a0, a1
    fabs.d fa4, fa5
    fli.d fa3, inf
    flt.d a0, fa4, fa3
    beqz a0, .l523_0
    lui a0, %hi(.l523_1)
    fld fa3, %lo(.l523_1)(a0)
    flt.d a0, fa4, fa3
    bnez a0, .l523_2
    addi sp, sp, -32
    sw ra, 28(sp)
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    addi a2, sp, 8
    call __lasm_quarters
    fld fa4, 8(sp)
    lui a1, %hi(.l523_3)
    fld fa5, %lo(.l523_3)(a1)
    fmul.d fa3, fa4, fa4
    fmul.d fa2, fa4, fa5
    fsub.d fa1, fa2, fa4
    fsub.d fa1, fa2, fa1
    fsub.d fa0, fa4, fa1
    fmul.d fa2, fa1, fa1
    fsub.d fa2, fa2, fa3
    fmul.d ft0, fa1, fa0
    fadd.d fa2, fa2, ft0
    fadd.d fa2, ft0, fa2
    fmul.d ft0, fa0, fa0
    fadd.d fa2, ft0, fa2
    fmul.d ft0, fa4, fa3
    lui a1, %hi(.l523_4)
    fld ft1, %lo(.l523_4)(a1)
    lui a1, %hi(.l523_5)
    fld ft2, %lo(.l523_5)(a1)
    lui a1, %hi(.l523_6)
    fld ft3, %lo(.l523_6)(a1)
    fmul.d ft1, fa3, ft1
    fadd.d ft1, ft1, ft2
    fmul.d ft1, fa3, ft1
    fadd.d ft1, ft1, ft3
    lui a1, %hi(.l523_7)
    fld ft2, %lo(.l523_7)(a1)
    lui a1, %hi(.l523_8)
    fld ft3, %lo(.l523_8)(a1)
    fmul.d ft1, fa3, ft1
    fadd.d ft1, ft1, ft2
    fmul.d ft1, fa3, ft1
    fadd.d ft1, ft1, ft3
    lui a1, %hi(.l523_9)
    fld ft2, %lo(.l523_9)(a1)
    lui a1, %hi(.l523_10)
    fld ft3, %lo(.l523_10)(a1)
    fmul.d ft1, fa3, ft1
    fadd.d ft1, ft1, ft2
    fmul.d ft1, fa3, ft1
    fadd.d ft1, ft1, ft3
    fmul.d ft5, ft0, ft1
    fmul.d ft1, fa3, fa5
    fsub.d ft2, ft1, fa3
    fsub.d ft1, ft1, ft2
    fsub.d ft2, fa3, ft1
    fmul.d ft3, fa1, ft1
    fsub.d ft3, ft3, ft0
    fmul.d ft1, ft1, fa0
    fadd.d ft1, ft1, ft3
    fmul.d fa1, fa1, ft2
    fadd.d fa1, fa1, ft1
    fmul.d fa0, fa0, ft2
    fadd.d fa1, fa0, fa1
    fcvt.d.w fa0, zero
    fmul.d ft1, fa3, fa0
    fmul.d ft2, fa4, fa2
    fadd.d ft1, ft1, ft2
    fadd.d fa1, fa1, ft1
    lui a1, %hi(.l523_11)
    fld ft1, %lo(.l523_11)(a1)
    fadd.d ft2, ft0, fa1
    fsub.d ft0, ft0, ft2
    fadd.d fa1, fa1, ft0
    fdiv.d ft0, ft2, ft1
    fmul.d ft3, ft0, ft1
    fmul.d ft4, ft0, fa5
    fsub.d ft6, ft4, ft0
    fsub.d ft4, ft4, ft6
    fsub.d ft6, ft0, ft4
    fmul.d ft7, ft4, ft1
    fsub.d ft7, ft7, ft3
    fmul.d ft4, ft4, fa0
    fadd.d ft4, ft4, ft7
    fmul.d ft7, ft6, ft1
    fadd.d ft4, ft4, ft7
    fmul.d ft6, ft6, fa0
    fadd.d ft4, ft6, ft4
    fsub.d ft2, ft2, ft3
    fsub.d ft2, ft2, ft4
    fadd.d fa1, fa1, ft2
    fmul.d ft2, ft0, fa0
    fsub.d fa1, fa1, ft2
    fdiv.d fa1, fa1, ft1
    fadd.d ft6, ft0, fa1
    fsub.d ft0, ft0, ft6
    fadd.d fa1, fa1, ft0
    fld ft0, 16(sp)
    fli.d ft1, 0.5
    fneg.d ft2, ft1
    fmul.d ft3, fa3, ft2
    fli.d ft4, 1.0
    fadd.d ft1, ft3, ft4
    fmul.d ft7, ft0, ft1
    fmul.d ft5, fa3, ft5
    fadd.d fa6, ft5, ft6
    fsub.d fa7, fa6, ft6
    fsub.d ft8, fa6, fa7
    fsub.d ft6, ft6, ft8
    fsub.d ft5, ft5, fa7
    fadd.d ft5, ft5, ft6
    fadd.d fa1, fa1, fa0
    fadd.d fa1, fa1, ft5
    fadd.d fa0, fa6, fa1
    fsub.d ft5, fa6, fa0
    fadd.d fa1, fa1, ft5
    fadd.d ft5, fa4, fa0
    fsub.d ft6, ft5, fa4
    fsub.d fa6, ft5, ft6
    fsub.d fa6, fa4, fa6
    fsub.d fa0, fa0, ft6
    fadd.d fa0, fa0, fa6
    fadd.d fa1, ft7, fa1
    fadd.d fa0, fa1, fa0
    fadd.d fa1, ft5, fa0
    fsub.d ft5, ft5, fa1
    fadd.d fa0, fa0, ft5
    fmul.d ft5, fa3, fa3
    lui a1, %hi(.l523_12)
    fld ft6, %lo(.l523_12)(a1)
    lui a1, %hi(.l523_13)
    fld ft7, %lo(.l523_13)(a1)
    lui a1, %hi(.l523_14)
    fld fa6, %lo(.l523_14)(a1)
    fmul.d ft6, fa3, ft6
    fadd.d ft6, ft6, ft7
    fmul.d ft6, fa3, ft6
    fadd.d ft6, ft6, fa6
    lui a1, %hi(.l523_15)
    fld ft7, %lo(.l523_15)(a1)
    lui a1, %hi(.l523_16)
    fld fa6, %lo(.l523_16)(a1)
    fmul.d ft6, fa3, ft6
    fadd.d ft6, ft6, ft7
    fmul.d ft6, fa3, ft6
    fadd.d ft6, ft6, fa6
    lui a1, %hi(.l523_17)
    fld ft7, %lo(.l523_17)(a1)
    lui a1, %hi(.l523_18)
    fld fa6, %lo(.l523_18)(a1)
    fmul.d ft6, fa3, ft6
    fadd.d ft6, ft6, ft7
    fmul.d fa3, fa3, ft6
    fadd.d fa3, fa3, fa6
    fmul.d fa3, ft5, fa3
    fli.d ft5, -1.0
    fadd.d ft5, ft1, ft5
    fsub.d ft6, ft5, ft1
    fadd.d ft4, ft6, ft4
    fsub.d ft3, ft3, ft5
    fadd.d ft3, ft3, ft4
    fmul.d fa2, fa2, ft2
    fmul.d fa4, fa4, ft0
    fsub.d fa4, fa2, fa4
    fadd.d fa2, ft1, fa3
    fsub.d ft0, fa2, ft1
    fsub.d ft2, ft0, fa2
    fadd.d ft1, ft1, ft2
    fsub.d fa3, fa3, ft0
    fadd.d fa3, fa3, ft1
    fadd.d fa4, ft3, fa4
    fadd.d fa3, fa4, fa3
    fadd.d fa4, fa2, fa3
    fsub.d fa2, fa2, fa4
    andi a0, a0, 1
    fadd.d fa3, fa3, fa2
    lw ra, 28(sp)
    addi sp, sp, 32
    bnez a0, .l523_19
    fdiv.d fa2, fa1, fa4
    fmul.d ft0, fa4, fa2
    fmul.d ft1, fa2, fa5
    fmul.d fa5, fa4, fa5
    fsub.d ft2, ft1, fa2
    fsub.d ft1, ft1, ft2
    fsub.d ft2, fa5, fa4
    fsub.d fa5, fa5, ft2
    fsub.d ft2, fa2, ft1
    fsub.d ft3, fa4, fa5
    fmul.d ft4, fa5, ft1
    fsub.d ft4, ft4, ft0
    fmul.d ft1, ft3, ft1
    fadd.d ft1, ft1, ft4
    fmul.d fa5, fa5, ft2
    fadd.d fa5, fa5, ft1
    fmul.d ft1, ft3, ft2
    fadd.d fa5, ft1, fa5
    fsub.d fa1, fa1, ft0
    fsub.d fa5, fa1, fa5
    fadd.d fa5, fa0, fa5
    fmul.d fa3, fa3, fa2
    fsub.d fa5, fa5, fa3
    fdiv.d fa5, fa5, fa4
    fadd.d fa5, fa2, fa5
    j .l523_2
.l523_0:
    feq.d a0, fa5, fa5
    beqz a0, .l523_2
    fli.d fa5, nan
    j .l523_2
.l523_19:
    fdiv.d fa2, fa4, fa1
    fmul.d ft0, fa1, fa2
    fmul.d ft1, fa2, fa5
    fmul.d fa5, fa1, fa5
    fsub.d ft2, ft1, fa2
    fsub.d ft1, ft1, ft2
    fsub.d ft2, fa5, fa1
    fsub.d fa5, fa5, ft2
    fsub.d ft2, fa2, ft1
    fsub.d ft3, fa1, fa5
    fmul.d ft4, fa5, ft1
    fsub.d ft4, ft4, ft0
    fmul.d ft1, ft1, ft3
    fadd.d ft1, ft1, ft4
    fmul.d fa5, fa5, ft2
    fadd.d fa5, fa5, ft1
    fmul.d ft1, ft3, ft2
    fadd.d fa5, ft1, fa5
    fsub.d fa4, fa4, ft0
    fsub.d fa5, fa4, fa5
    fadd.d fa5, fa3, fa5
    fmul.d fa4, fa2, fa0
    fsub.d fa5, fa5, fa4
    fdiv.d fa5, fa5, fa1
    fadd.d fa5, fa2, fa5
    fneg.d fa5, fa5
.l523_2:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
    .section .rodata
    .balign 8
.l523_1:
    .quad 0x3e40000000000000
.l523_3:
    .quad 0x41a0000002000000
.l523_4:
    .quad 0x3ce952c77030ad4a
.l523_5:
    .quad 0xbd6ae7f3e733b81f
.l523_6:
    .quad 0x3de6124613a86d09
.l523_7:
    .quad 0xbe5ae64567f544e4
.l523_8:
    .quad 0x3ec71de3a556c734
.l523_9:
    .quad 0xbf2a01a01a01a01a
.l523_10:
    .quad 0x3f81111111111111
.l523_11:
    .quad 0xc018000000000000
.l523_12:
    .quad 0x3d2ae7f3e733b81f
.l523_13:
    .quad 0xbda93974a8c07c9d
.l523_14:
    .quad 0x3e21eed8eff8d898
.l523_15:
    .quad 0xbe927e4fb7789f5c
.l523_16:
    .quad 0x3efa01a01a01a01a
.l523_17:
    .quad 0xbf56c16c16c16c17
.l523_18:
    .quad 0x3fa5555555555555
    .balign 4

__lasm_atan:
    fli.d fa5, 1.0
    flt.d a0, fa5, fa0
    beqz a0, .l524_0
    lui a0, %hi(.l524_1)
    fld fa4, %lo(.l524_1)(a0)
    fdiv.d fa3, fa5, fa0
    fmul.d fa2, fa3, fa0
    fmul.d ft0, fa3, fa4
    fmul.d fa4, fa0, fa4
    fsub.d ft1, ft0, fa3
    fsub.d ft0, ft0, ft1
    fsub.d ft1, fa4, fa0
    fsub.d fa4, fa4, ft1
    fsub.d ft1, fa3, ft0
    fsub.d ft2, fa0, fa4
    fmul.d ft3, fa4, ft0
    fsub.d ft3, ft3, fa2
    fmul.d ft0, ft0, ft2
    fadd.d ft0, ft0, ft3
    fmul.d fa4, fa4, ft1
    fadd.d fa4, fa4, ft0
    fmul.d ft0, ft2, ft1
    fadd.d fa4, ft0, fa4
    fsub.d fa5, fa5, fa2
    fsub.d fa5, fa5, fa4
    fmul.d fa4, fa3, fa1
    fsub.d fa5, fa5, fa4
    fdiv.d fa4, fa5, fa0
    fadd.d fa5, fa3, fa4
    fsub.d fa3, fa3, fa5
    fadd.d fa1, fa4, fa3
    j .l524_2
.l524_0:
    fmv.d fa5, fa0
.l524_2:
    fli.d fa4, 16.0
    fmul.d fa4, fa5, fa4
    fli.d fa3, 0.5
    fadd.d fa4, fa4, fa3
    fcvt.w.d a0, fa4, rtz
    beqz a0, .l524_3
    fcvt.d.w fa4, a0
    fli.d fa3, 0.0625
    fmul.d fa4, fa4, fa3
    fneg.d fa3, fa4
    fsub.d fa2, fa5, fa4
    fsub.d ft0, fa2, fa5
    fsub.d ft1, fa2, ft0
    fsub.d ft1, fa5, ft1
    fsub.d fa3, fa3, ft0
    fadd.d fa3, fa3, ft1
    fcvt.d.w ft0, zero
    fadd.d ft1, fa1, ft0
    fadd.d fa3, ft1, fa3
    fadd.d ft1, fa2, fa3
    fsub.d fa2, fa2, ft1
    fadd.d fa3, fa3, fa2
    fmul.d fa5, fa5, fa4
    fmul.d fa4, fa1, fa4
    fli.d fa2, 1.0
    fadd.d fa1, fa5, fa2
    fli.d ft2, -1.0
    fadd.d ft2, fa1, ft2
    fsub.d ft3, ft2, fa1
    fadd.d fa2, ft3, fa2
    fsub.d fa5, fa5, ft2
    fadd.d fa5, fa5, fa2
    fadd.d fa4, fa4, ft0
    fadd.d fa5, fa4, fa5
    fadd.d fa4, fa1, fa5
    fsub.d fa2, fa1, fa4
    lui a1, %hi(.l524_1)
    fld fa1, %lo(.l524_1)(a1)
    fadd.d fa5, fa5, fa2
    fdiv.d fa2, ft1, fa4
    fmul.d ft0, fa4, fa2
    fmul.d ft2, fa2, fa1
    fmul.d fa1, fa4, fa1
    fsub.d ft3, ft2, fa2
    fsub.d ft2, ft2, ft3
    fsub.d ft3, fa1, fa4
    fsub.d fa1, fa1, ft3
    fsub.d ft3, fa2, ft2
    fsub.d ft4, fa4, fa1
    fmul.d ft5, fa1, ft2
    fsub.d ft5, ft5, ft0
    fmul.d ft2, ft2, ft4
    fadd.d ft2, ft2, ft5
    fmul.d fa1, fa1, ft3
    fadd.d fa1, fa1, ft2
    fmul.d ft2, ft4, ft3
    fadd.d fa1, ft2, fa1
    fsub.d ft0, ft1, ft0
    fsub.d fa1, ft0, fa1
    fadd.d fa3, fa3, fa1
    fmul.d fa5, fa2, fa5
    fsub.d fa5, fa3, fa5
    fdiv.d fa4, fa5, fa4
    fadd.d fa5, fa2, fa4
    fsub.d fa3, fa2, fa5
    fadd.d fa1, fa4, fa3
.l524_3:
    fli.d fa4, 1.0
    flt.d a1, fa4, fa0
    fmul.d fa4, fa5, fa5
    fmul.d fa3, fa5, fa4
    lui a2, %hi(.l524_4)
    fld fa2, %lo(.l524_4)(a2)
    lui a2, %hi(.l524_5)
    fld fa0, %lo(.l524_5)(a2)
    lui a2, %hi(.l524_6)
    fld ft0, %lo(.l524_6)(a2)
    fmul.d fa2, fa4, fa2
    fadd.d fa2, fa2, fa0
    fmul.d fa2, fa4, fa2
    fadd.d fa2, fa2, ft0
    lui a2, %hi(.l524_7)
    fld fa0, %lo(.l524_7)(a2)
    lui a2, %hi(.l524_8)
    fld ft0, %lo(.l524_8)(a2)
    fmul.d fa2, fa4, fa2
    fadd.d fa2, fa2, fa0
    fmul.d fa4, fa4, fa2
    fadd.d fa4, fa4, ft0
    fmul.d fa4, fa3, fa4
    slli a0, a0, 4
    lui a2, %hi(__lasm_atan_table)
    addi a2, a2, %lo(__lasm_atan_table)
    add a0, a2, a0
    fld fa3, 0(a0)
    fld fa2, 8(a0)
    fadd.d fa4, fa1, fa4
    fadd.d fa1, fa5, fa4
    fsub.d fa5, fa5, fa1
    fadd.d fa5, fa4, fa5
    fadd.d fa4, fa3, fa1
    fsub.d fa0, fa4, fa3
    fsub.d ft0, fa4, fa0
    fsub.d fa3, fa3, ft0
    fsub.d fa1, fa1, fa0
    fadd.d fa3, fa1, fa3
    fadd.d fa5, fa2, fa5
    fadd.d fa5, fa5, fa3
    fadd.d fa0, fa4, fa5
    fsub.d fa4, fa4, fa0
    fadd.d fa1, fa5, fa4
    beqz a1, .l524_9
    lui a0, %hi(.l524_10)
    fld fa5, %lo(.l524_10)(a0)
    lui a0, %hi(.l524_11)
    fld fa4, %lo(.l524_11)(a0)
    fsub.d fa3, fa5, fa0
    fadd.d fa4, fa3, fa4
    fsub.d fa2, fa4, fa3
    fadd.d fa5, fa2, fa5
    lui a0, %hi(.l524_12)
    fld fa2, %lo(.l524_12)(a0)
    fneg.d fa0, fa0
    fsub.d fa4, fa0, fa4
    fadd.d fa5, fa4, fa5
    fsub.d fa4, fa2, fa1
    fadd.d fa5, fa4, fa5
    fadd.d fa0, fa3, fa5
    fsub.d fa4, fa3, fa0
    fadd.d fa1, fa5, fa4
.l524_9:
    ret
    .section .rodata
    .balign 8
.l524_1:
    .quad 0x41a0000002000000
.l524_4:
    .quad 0xbfb745d1745d1746
.l524_5:
    .quad 0x3fbc71c71c71c71c
.l524_6:
    .quad 0xbfc2492492492492
.l524_7:
    .quad 0x3fc999999999999a
.l524_8:
    .quad 0xbfd5555555555555
.l524_10:
    .quad 0x3ff921fb54442d18
.l524_11:
    .quad 0xbff921fb54442d18
.l524_12:
    .quad 0x3c91a62633145c07
    .balign 4

__lasm_atan.ilp32:
    fld fa5, 0(a1)
    fld fa4, 8(a1)
    fli.d fa3, 1.0
    flt.d a2, fa3, fa5
    beqz a2, .l525_0
    lui a2, %hi(.l525_1)
    fld fa2, %lo(.l525_1)(a2)
    fdiv.d fa1, fa3, fa5
    fmul.d fa0, fa5, fa1
    fmul.d ft0, fa1, fa2
    fmul.d fa2, fa5, fa2
    fsub.d ft1, ft0, fa1
    fsub.d ft0, ft0, ft1
    fsub.d ft1, fa2, fa5
    fsub.d fa2, fa2, ft1
    fsub.d ft1, fa1, ft0
    fsub.d ft2, fa5, fa2
    fmul.d ft3, fa2, ft0
    fsub.d ft3, ft3, fa0
    fmul.d ft0, ft0, ft2
    fadd.d ft0, ft0, ft3
    fmul.d fa2, fa2, ft1
    fadd.d fa2, fa2, ft0
    fmul.d ft0, ft2, ft1
    fadd.d fa2, ft0, fa2
    fsub.d fa3, fa3, fa0
    fsub.d fa3, fa3, fa2
    fmul.d fa4, fa1, fa4
    fsub.d fa4, fa3, fa4
    fdiv.d fa4, fa4, fa5
    fadd.d fa3, fa1, fa4
    fsub.d fa2, fa1, fa3
    fadd.d fa4, fa4, fa2
    fsd fa3, 0(a1)
    fsd fa4, 8(a1)
    j .l525_2
.l525_0:
    fmv.d fa3, fa5
.l525_2:
    fli.d fa2, 16.0
    fmul.d fa2, fa3, fa2
    fli.d fa1, 0.5
    fadd.d fa2, fa2, fa1
    fcvt.w.d a1, fa2, rtz
    beqz a1, .l525_3
    fcvt.d.w fa2, a1
    fli.d fa1, 0.0625
    fmul.d fa2, fa2, fa1
    fneg.d fa1, fa2
    fsub.d fa0, fa3, fa2
    fsub.d ft0, fa0, fa3
    fsub.d ft1, fa0, ft0
    fsub.d ft1, fa3, ft1
    fsub.d fa1, fa1, ft0
    fadd.d fa1, fa1, ft1
    fcvt.d.w ft0, zero
    fadd.d ft1, fa4, ft0
    fadd.d fa1, ft1, fa1
    fadd.d ft1, fa0, fa1
    fsub.d fa0, fa0, ft1
    fadd.d fa1, fa1, fa0
    fmul.d fa3, fa3, fa2
    fmul.d fa4, fa4, fa2
    fli.d fa2, 1.0
    fadd.d fa0, fa3, fa2
    fli.d ft2, -1.0
    fadd.d ft2, fa0, ft2
    fsub.d ft3, ft2, fa0
    fadd.d fa2, ft3, fa2
    fsub.d fa3, fa3, ft2
    fadd.d fa3, fa3, fa2
    fadd.d fa4, fa4, ft0
    fadd.d fa4, fa4, fa3
    fadd.d fa3, fa0, fa4
    fsub.d fa2, fa0, fa3
    lui a2, %hi(.l525_1)
    fld fa0, %lo(.l525_1)(a2)
    fadd.d fa4, fa4, fa2
    fdiv.d fa2, ft1, fa3
    fmul.d ft0, fa3, fa2
    fmul.d ft2, fa2, fa0
    fmul.d fa0, fa3, fa0
    fsub.d ft3, ft2, fa2
    fsub.d ft2, ft2, ft3
    fsub.d ft3, fa0, fa3
    fsub.d fa0, fa0, ft3
    fsub.d ft3, fa2, ft2
    fsub.d ft4, fa3, fa0
    fmul.d ft5, fa0, ft2
    fsub.d ft5, ft5, ft0
    fmul.d ft2, ft2, ft4
    fadd.d ft2, ft2, ft5
    fmul.d fa0, fa0, ft3
    fadd.d fa0, fa0, ft2
    fmul.d ft2, ft4, ft3
    fadd.d fa0, ft2, fa0
    fsub.d ft0, ft1, ft0
    fsub.d fa0, ft0, fa0
    fadd.d fa1, fa1, fa0
    fmul.d fa4, fa2, fa4
    fsub.d fa4, fa1, fa4
    fdiv.d fa4, fa4, fa3
    fadd.d fa3, fa2, fa4
    fsub.d fa2, fa2, fa3
    fadd.d fa4, fa4, fa2
.l525_3:
    fli.d fa2, 1.0
    flt.d a2, fa2, fa5
    fmul.d fa5, fa3, fa3
    fmul.d fa2, fa3, fa5
    lui a3, %hi(.l525_4)
    fld fa1, %lo(.l525_4)(a3)
    lui a3, %hi(.l525_5)
    fld fa0, %lo(.l525_5)(a3)
    lui a3, %hi(.l525_6)
    fld ft0, %lo(.l525_6)(a3)
    fmul.d fa1, fa5, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa5, fa1
    fadd.d fa1, fa1, ft0
    lui a3, %hi(.l525_7)
    fld fa0, %lo(.l525_7)(a3)
    lui a3, %hi(.l525_8)
    fld ft0, %lo(.l525_8)(a3)
    fmul.d fa1, fa5, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa5, fa5, fa1
    fadd.d fa5, fa5, ft0
    fmul.d fa5, fa2, fa5
    slli a1, a1, 4
    lui a3, %hi(__lasm_atan_table)
    addi a3, a3, %lo(__lasm_atan_table)
    add a1, a3, a1
    fld fa2, 0(a1)
    fld fa1, 8(a1)
    fadd.d fa5, fa4, fa5
    fadd.d fa4, fa3, fa5
    fsub.d fa3, fa3, fa4
    fadd.d fa5, fa5, fa3
    fadd.d fa3, fa2, fa4
    fsub.d fa0, fa3, fa2
    fsub.d ft0, fa3, fa0
    fsub.d fa2, fa2, ft0
    fsub.d fa4, fa4, fa0
    fadd.d fa4, fa4, fa2
    fadd.d fa5, fa1, fa5
    fadd.d fa4, fa5, fa4
    fadd.d fa5, fa3, fa4
    fsd fa5, 0(a0)
    fsub.d fa3, fa3, fa5
    fadd.d fa4, fa4, fa3
    fsd fa4, 8(a0)
    beqz a2, .l525_9
    lui a1, %hi(.l525_10)
    fld fa3, %lo(.l525_10)(a1)
    lui a1, %hi(.l525_11)
    fld fa2, %lo(.l525_11)(a1)
    fsub.d fa1, fa3, fa5
    fadd.d fa2, fa1, fa2
    fsub.d fa0, fa2, fa1
    fadd.d fa3, fa0, fa3
    lui a1, %hi(.l525_12)
    fld fa0, %lo(.l525_12)(a1)
    fneg.d fa5, fa5
    fsub.d fa5, fa5, fa2
    fadd.d fa5, fa5, fa3
    fsub.d fa4, fa0, fa4
    fadd.d fa5, fa4, fa5
    fadd.d fa4, fa1, fa5
    fsub.d fa3, fa1, fa4
    fadd.d fa5, fa5, fa3
    fsd fa4, 0(a0)
    fsd fa5, 8(a0)
.l525_9:
    ret
    .section .rodata
    .balign 8
.l525_1:
    .quad 0x41a0000002000000
.l525_4:
    .quad 0xbfb745d1745d1746
.l525_5:
    .quad 0x3fbc71c71c71c71c
.l525_6:
    .quad 0xbfc2492492492492
.l525_7:
    .quad 0x3fc999999999999a
.l525_8:
    .quad 0xbfd5555555555555
.l525_10:
    .quad 0x3ff921fb54442d18
.l525_11:
    .quad 0xbff921fb54442d18
.l525_12:
    .quad 0x3c91a62633145c07
    .balign 4

atan:
    addi sp, sp, -16
    sw ra, 12(sp)
    fsd fs0, 0(sp)
    fmv.d fs0, fa0
    feq.d a0, fa0, fa0
    beqz a0, .l526_0
    lui a0, %hi(.l526_1)
    fld fa5, %lo(.l526_1)(a0)
    fabs.d fa0, fs0
    flt.d a0, fa0, fa5
    bnez a0, .l526_0
    lui a0, %hi(.l526_2)
    fld fa5, %lo(.l526_2)(a0)
    flt.d a0, fa5, fa0
    beqz a0, .l526_3
    lui a0, %hi(.l526_4)
    fld fa5, %lo(.l526_4)(a0)
    fsgnj.d fa0, fa5, fs0
    j .l526_5
.l526_0:
    fmv.d fa0, fs0
    j .l526_5
.l526_3:
    fcvt.d.w fa1, zero
    call __lasm_atan
    fsgnj.d fa0, fa0, fs0
.l526_5:
    lw ra, 12(sp)
    fld fs0, 0(sp)
    addi sp, sp, 16
    ret
    .section .rodata
    .balign 8
.l526_1:
    .quad 0x3e40000000000000
.l526_2:
    .quad 0x43b0000000000000
.l526_4:
    .quad 0x3ff921fb54442d18
    .balign 4

atan.ilp32:
    fmvp.d.x fa3, a0, a1
    feq.d a0, fa3, fa3
    beqz a0, .l527_0
    lui a0, %hi(.l527_1)
    fld fa4, %lo(.l527_1)(a0)
    fabs.d fa5, fa3
    flt.d a0, fa5, fa4
    bnez a0, .l527_0
    lui a0, %hi(.l527_2)
    fld fa4, %lo(.l527_2)(a0)
    flt.d a0, fa4, fa5
    beqz a0, .l527_3
    lui a0, %hi(.l527_4)
    fld fa5, %lo(.l527_4)(a0)
    fsgnj.d fa5, fa5, fa3
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
.l527_0:
    fmv.x.w a0, fa3
    fmvh.x.d a1, fa3
    ret
.l527_3:
    addi sp, sp, -48
    sw ra, 44(sp)
    fsd fa5, 8(sp)
    fcvt.d.w fa5, zero
    fsd fa5, 16(sp)
    addi a0, sp, 24
    addi a1, sp, 8
    fsd fa3, 0(sp)
    call __lasm_atan
    fld fa5, 24(sp)
    fld fa4, 0(sp)
    fsgnj.d fa5, fa5, fa4
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    lw ra, 44(sp)
    addi sp, sp, 48
    ret
    .section .rodata
    .balign 8
.l527_1:
    .quad 0x3e40000000000000
.l527_2:
    .quad 0x43b0000000000000
.l527_4:
    .quad 0x3ff921fb54442d18
    .balign 4

atan2:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    fsd fs0, 0(sp)
    fmv.d fs0, fa0
    feq.d a0, fa0, fa0
    feq.d a1, fa1, fa1
    and a0, a1, a0
    beqz a0, .l528_0
    fcvt.d.w fa5, zero
    feq.d a0, fs0, fa5
    fmvh.x.d s0, fa1
    beqz a0, .l528_1
    bgez s0, .l528_2
    lui a0, %hi(.l528_3)
    fld fa5, %lo(.l528_3)(a0)
    fsgnj.d fs0, fa5, fs0
.l528_2:
    fmv.d fa0, fs0
    j .l528_4
.l528_1:
    fcvt.d.w fa5, zero
    feq.d a0, fa1, fa5
    beqz a0, .l528_5
    lui a0, %hi(.l528_6)
    fld fa5, %lo(.l528_6)(a0)
.l528_7:
    fsgnj.d fa0, fa5, fs0
    j .l528_4
.l528_5:
    fabs.d fa4, fs0
    fli.d fa3, inf
    feq.d a0, fa4, fa3
    fabs.d fa5, fa1
    bnez a0, .l528_8
    feq.d a1, fa5, fa3
    bnez a1, .l528_8
    lui a0, %hi(.l528_9)
    fld fa3, %lo(.l528_9)(a0)
    flt.d a0, fa3, fa4
    bnez a0, .l528_10
    flt.d a0, fa3, fa5
    bnez a0, .l528_10
    lui a0, %hi(.l528_11)
    fld fa3, %lo(.l528_11)(a0)
    flt.d a0, fa4, fa3
    bnez a0, .l528_12
    flt.d a0, fa5, fa3
    beqz a0, .l528_13
.l528_12:
    lui a0, %hi(.l528_9)
    fld fa3, %lo(.l528_9)(a0)
    j .l528_14
.l528_8:
    feq.d a1, fa5, fa3
    fcvt.d.w fa5, zero
    beqz a0, .l528_15
    xori a2, a1, 1
    slli a2, a2, 3
    lui a3, %hi(.l528_16)
    addi a3, a3, %lo(.l528_16)
    add a2, a3, a2
    fld fa5, 0(a2)
.l528_15:
    fmv.d fa4, fa5
    bnez a1, .l528_17
    beqz a0, .l528_18
.l528_19:
    bltz s0, .l528_20
.l528_21:
    fmv.d fa4, fa5
.l528_20:
    fsgnj.d fa0, fa4, fs0
    j .l528_4
.l528_17:
    lui a1, %hi(.l528_22)
    fld fa4, %lo(.l528_22)(a1)
    bnez a0, .l528_19
.l528_18:
    lui a0, %hi(.l528_3)
    fld fa4, %lo(.l528_3)(a0)
    bgez s0, .l528_21
    j .l528_20
.l528_10:
    lui a0, %hi(.l528_23)
    fld fa3, %lo(.l528_23)(a0)
.l528_14:
    fmul.d fa4, fa4, fa3
    fmul.d fa5, fa5, fa3
.l528_13:
    lui a0, %hi(.l528_24)
    fld fa3, %lo(.l528_24)(a0)
    fmul.d fa3, fa5, fa3
    flt.d a0, fa4, fa3
    beqz a0, .l528_25
    bltz s0, .l528_26
    fdiv.d fs0, fs0, fa1
    j .l528_2
.l528_25:
    lui a0, %hi(.l528_27)
    fld fa3, %lo(.l528_27)(a0)
    fmul.d fa3, fa5, fa3
    flt.d a0, fa3, fa4
    beqz a0, .l528_28
    lui a0, %hi(.l528_29)
    fld fa1, %lo(.l528_29)(a0)
    lui a0, %hi(.l528_6)
    fld fa0, %lo(.l528_6)(a0)
    j .l528_30
.l528_28:
    lui a0, %hi(.l528_31)
    fld fa3, %lo(.l528_31)(a0)
    fdiv.d fa2, fa4, fa5
    fmul.d fa1, fa5, fa2
    fmul.d fa0, fa2, fa3
    fmul.d fa3, fa5, fa3
    fsub.d ft0, fa0, fa2
    fsub.d fa0, fa0, ft0
    fsub.d ft0, fa3, fa5
    fsub.d fa3, fa3, ft0
    fsub.d ft0, fa2, fa0
    fsub.d ft1, fa5, fa3
    fmul.d ft2, fa3, fa0
    fsub.d ft2, ft2, fa1
    fmul.d fa0, ft1, fa0
    fadd.d fa0, fa0, ft2
    fmul.d fa3, fa3, ft0
    fadd.d fa3, fa3, fa0
    fmul.d fa0, ft1, ft0
    fadd.d fa3, fa0, fa3
    fsub.d fa4, fa4, fa1
    fsub.d fa4, fa4, fa3
    fcvt.d.w fa3, zero
    fadd.d fa4, fa4, fa3
    fmul.d fa3, fa2, fa3
    fsub.d fa4, fa4, fa3
    fdiv.d fa5, fa4, fa5
    fadd.d fa0, fa2, fa5
    fsub.d fa4, fa2, fa0
    fadd.d fa1, fa5, fa4
    call __lasm_atan
.l528_30:
    bgez s0, .l528_32
    lui a0, %hi(.l528_3)
    fld fa5, %lo(.l528_3)(a0)
    lui a0, %hi(.l528_33)
    fld fa4, %lo(.l528_33)(a0)
    fsub.d fa3, fa5, fa0
    fadd.d fa4, fa3, fa4
    fsub.d fa2, fa4, fa3
    fadd.d fa5, fa2, fa5
    lui a0, %hi(.l528_34)
    fld fa2, %lo(.l528_34)(a0)
    fneg.d fa0, fa0
    fsub.d fa4, fa0, fa4
    fadd.d fa5, fa4, fa5
    fsub.d fa4, fa2, fa1
    fadd.d fa5, fa4, fa5
    fadd.d fa0, fa3, fa5
.l528_32:
    fsgnj.d fa0, fa0, fs0
.l528_4:
    lw ra, 12(sp)
    lw s0, 8(sp)
    fld fs0, 0(sp)
    addi sp, sp, 16
    ret
.l528_26:
    lui a0, %hi(.l528_3)
    fld fa5, %lo(.l528_3)(a0)
    j .l528_7
.l528_0:
    fadd.d fs0, fs0, fa1
    j .l528_2
    .section .rodata
.l528_3:
    .quad 0x400921fb54442d18
.l528_6:
    .quad 0x3ff921fb54442d18
    .balign 8
.l528_9:
    .quad 0x5f30000000000000
.l528_11:
    .quad 0x26f0000000000000
    .balign 8
.l528_16:
    .quad 0x3fe921fb54442d18, 0x3ff921fb54442d18
.l528_22:
    .quad 0x4002d97c7f3321d2
.l528_23:
    .quad 0x1a70000000000000
.l528_24:
    .quad 0x3c30000000000000
.l528_27:
    .quad 0x43b0000000000000
.l528_29:
    .quad 0x3c91a62633145c07
.l528_31:
    .quad 0x41a0000002000000
.l528_33:
    .quad 0xc00921fb54442d18
.l528_34:
    .quad 0x3ca1a62633145c07
    .balign 4

atan2.ilp32:
    addi sp, sp, -48
    sw ra, 44(sp)
    sw s0, 40(sp)
    fmvp.d.x fa3, a2, a3
    fmvp.d.x ft0, a0, a1
    feq.d a0, ft0, ft0
    feq.d a1, fa3, fa3
    and a0, a1, a0
    beqz a0, .l529_0
    fcvt.d.w fa5, zero
    feq.d a0, ft0, fa5
    fmvh.x.d s0, fa3
    beqz a0, .l529_1
    bgez s0, .l529_2
    lui a0, %hi(.l529_3)
    fld fa5, %lo(.l529_3)(a0)
    fsgnj.d ft0, fa5, ft0
.l529_2:
    fmv.x.w a0, ft0
    fmvh.x.d a1, ft0
    j .l529_4
.l529_1:
    fcvt.d.w fa5, zero
    feq.d a0, fa3, fa5
    beqz a0, .l529_5
    lui a0, %hi(.l529_6)
    fld fa5, %lo(.l529_6)(a0)
.l529_7:
    fsgnj.d fa5, fa5, ft0
.l529_8:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
.l529_4:
    lw ra, 44(sp)
    lw s0, 40(sp)
    addi sp, sp, 48
    ret
.l529_5:
    fabs.d fa4, ft0
    fli.d fa2, inf
    feq.d a0, fa4, fa2
    fabs.d fa5, fa3
    bnez a0, .l529_9
    feq.d a1, fa5, fa2
    bnez a1, .l529_9
    lui a0, %hi(.l529_10)
    fld fa2, %lo(.l529_10)(a0)
    flt.d a0, fa2, fa4
    bnez a0, .l529_11
    flt.d a0, fa2, fa5
    bnez a0, .l529_11
    lui a0, %hi(.l529_12)
    fld fa2, %lo(.l529_12)(a0)
    flt.d a0, fa4, fa2
    bnez a0, .l529_13
    flt.d a0, fa5, fa2
    beqz a0, .l529_14
.l529_13:
    lui a0, %hi(.l529_10)
    fld fa2, %lo(.l529_10)(a0)
    j .l529_15
.l529_9:
    feq.d a1, fa5, fa2
    fcvt.d.w fa5, zero
    beqz a0, .l529_16
    xori a2, a1, 1
    slli a2, a2, 3
    lui a3, %hi(.l529_17)
    addi a3, a3, %lo(.l529_17)
    add a2, a3, a2
    fld fa5, 0(a2)
.l529_16:
    fmv.d fa4, fa5
    bnez a1, .l529_18
    beqz a0, .l529_19
.l529_20:
    bltz s0, .l529_21
.l529_22:
    fmv.d fa4, fa5
.l529_21:
    fsgnj.d fa5, fa4, ft0
    j .l529_8
.l529_18:
    lui a1, %hi(.l529_23)
    fld fa4, %lo(.l529_23)(a1)
    bnez a0, .l529_20
.l529_19:
    lui a0, %hi(.l529_3)
    fld fa4, %lo(.l529_3)(a0)
    bgez s0, .l529_22
    j .l529_21
.l529_11:
    lui a0, %hi(.l529_24)
    fld fa2, %lo(.l529_24)(a0)
.l529_15:
    fmul.d fa4, fa4, fa2
    fmul.d fa5, fa5, fa2
.l529_14:
    lui a0, %hi(.l529_25)
    fld fa2, %lo(.l529_25)(a0)
    fmul.d fa2, fa5, fa2
    flt.d a0, fa4, fa2
    beqz a0, .l529_26
    bltz s0, .l529_27
    fdiv.d ft0, ft0, fa3
    j .l529_2
.l529_26:
    lui a0, %hi(.l529_28)
    fld fa3, %lo(.l529_28)(a0)
    fmul.d fa3, fa5, fa3
    flt.d a0, fa3, fa4
    beqz a0, .l529_29
    lui a0, 248090
    addi a0, a0, 1574
    sw a0, 20(sp)
    lui a0, %hi(.l529_6)
    fld fa5, %lo(.l529_6)(a0)
    lui a0, 209222
    addi a0, a0, -1017
    sw a0, 16(sp)
    j .l529_30
.l529_29:
    lui a0, %hi(.l529_31)
    fld fa3, %lo(.l529_31)(a0)
    fdiv.d fa2, fa4, fa5
    fmul.d fa1, fa5, fa2
    fmul.d fa0, fa2, fa3
    fmul.d fa3, fa5, fa3
    fsd ft0, 0(sp)
    fsub.d ft0, fa0, fa2
    fsub.d fa0, fa0, ft0
    fsub.d ft0, fa3, fa5
    fsub.d fa3, fa3, ft0
    fsub.d ft0, fa2, fa0
    fsub.d ft1, fa5, fa3
    fmul.d ft2, fa3, fa0
    fsub.d ft2, ft2, fa1
    fmul.d fa0, ft1, fa0
    fadd.d fa0, fa0, ft2
    fmul.d fa3, fa3, ft0
    fadd.d fa3, fa3, fa0
    fmul.d fa0, ft1, ft0
    fadd.d fa3, fa0, fa3
    fsub.d fa4, fa4, fa1
    fsub.d fa4, fa4, fa3
    fcvt.d.w fa3, zero
    fadd.d fa4, fa4, fa3
    fmul.d fa3, fa2, fa3
    fsub.d fa4, fa4, fa3
    fdiv.d fa5, fa4, fa5
    fadd.d fa4, fa2, fa5
    fsd fa4, 24(sp)
    fsub.d fa4, fa2, fa4
    fadd.d fa5, fa5, fa4
    fsd fa5, 32(sp)
    addi a0, sp, 8
    addi a1, sp, 24
    call __lasm_atan
    fld ft0, 0(sp)
    fld fa5, 8(sp)
.l529_30:
    bgez s0, .l529_7
    lui a0, %hi(.l529_3)
    fld fa4, %lo(.l529_3)(a0)
    lui a0, %hi(.l529_32)
    fld fa3, %lo(.l529_32)(a0)
    fld fa2, 16(sp)
    fsub.d fa1, fa4, fa5
    fadd.d fa3, fa1, fa3
    fsub.d fa0, fa3, fa1
    fadd.d fa4, fa0, fa4
    lui a0, %hi(.l529_33)
    fld fa0, %lo(.l529_33)(a0)
    fneg.d fa5, fa5
    fsub.d fa5, fa5, fa3
    fadd.d fa5, fa5, fa4
    fsub.d fa4, fa0, fa2
    fadd.d fa5, fa4, fa5
    fadd.d fa5, fa1, fa5
    j .l529_7
.l529_27:
    lui a0, %hi(.l529_3)
    fld fa5, %lo(.l529_3)(a0)
    j .l529_7
.l529_0:
    fadd.d ft0, ft0, fa3
    j .l529_2
    .section .rodata
.l529_3:
    .quad 0x400921fb54442d18
.l529_6:
    .quad 0x3ff921fb54442d18
    .balign 8
.l529_10:
    .quad 0x5f30000000000000
.l529_12:
    .quad 0x26f0000000000000
    .balign 8
.l529_17:
    .quad 0x3fe921fb54442d18, 0x3ff921fb54442d18
.l529_23:
    .quad 0x4002d97c7f3321d2
.l529_24:
    .quad 0x1a70000000000000
.l529_25:
    .quad 0x3c30000000000000
.l529_28:
    .quad 0x43b0000000000000
.l529_31:
    .quad 0x41a0000002000000
.l529_32:
    .quad 0xc00921fb54442d18
.l529_33:
    .quad 0x3ca1a62633145c07
    .balign 4

asin:
    addi sp, sp, -16
    sw ra, 12(sp)
    fsd fs0, 0(sp)
    fmv.d fs0, fa0
    fabs.d fa5, fa0
    fli.d fa4, 1.0
    fle.d a0, fa5, fa4
    bnez a0, .l530_0
    feq.d a0, fs0, fs0
    beqz a0, .l530_1
    fli.d fs0, nan
    j .l530_1
.l530_0:
    lui a0, %hi(.l530_2)
    fld fa4, %lo(.l530_2)(a0)
    flt.d a0, fa5, fa4
    beqz a0, .l530_3
.l530_1:
    fmv.d fa0, fs0
    j .l530_4
.l530_3:
    lui a0, %hi(.l530_5)
    fld fa2, %lo(.l530_5)(a0)
    fmul.d fa4, fs0, fs0
    fmul.d fa3, fa5, fa2
    fsub.d fa1, fa3, fa5
    fsub.d fa3, fa3, fa1
    fsub.d fa1, fa5, fa3
    fmul.d fa0, fa3, fa3
    fsub.d fa0, fa0, fa4
    fmul.d fa3, fa3, fa1
    fadd.d fa0, fa0, fa3
    fadd.d fa3, fa3, fa0
    fmul.d fa1, fa1, fa1
    fadd.d fa3, fa1, fa3
    fneg.d fa1, fa4
    fli.d fa0, 1.0
    fsub.d ft0, fa0, fa4
    fli.d fa4, -1.0
    fadd.d fa4, ft0, fa4
    fsub.d ft1, fa4, ft0
    fadd.d fa0, ft1, fa0
    fsub.d fa4, fa1, fa4
    fadd.d fa4, fa4, fa0
    fcvt.d.w fa1, zero
    fsub.d fa3, fa1, fa3
    fadd.d fa3, fa4, fa3
    fadd.d fa4, ft0, fa3
    fsub.d fa0, ft0, fa4
    feq.d a0, fa4, fa1
    fadd.d fa3, fa3, fa0
    bnez a0, .l530_6
    fsqrt.d fa1, fa4
    fmul.d fa0, fa1, fa1
    fmul.d fa2, fa1, fa2
    fsub.d ft0, fa2, fa1
    fsub.d fa2, fa2, ft0
    fsub.d ft0, fa1, fa2
    fmul.d ft1, fa2, fa2
    fsub.d ft1, ft1, fa0
    fmul.d fa2, fa2, ft0
    fadd.d ft1, ft1, fa2
    fadd.d fa2, fa2, ft1
    fmul.d ft0, ft0, ft0
    fadd.d fa2, ft0, fa2
    fsub.d fa4, fa4, fa0
    fsub.d fa4, fa4, fa2
    fadd.d fa4, fa3, fa4
    fadd.d fa3, fa1, fa1
    fdiv.d fa3, fa4, fa3
    fadd.d fa4, fa1, fa3
    fsub.d fa2, fa1, fa4
    fadd.d fa3, fa3, fa2
.l530_6:
    lui a0, %hi(.l530_7)
    fld fa2, %lo(.l530_7)(a0)
    fmul.d fa2, fa4, fa2
    flt.d a0, fa2, fa5
    beqz a0, .l530_8
    lui a0, %hi(.l530_9)
    fld fa0, %lo(.l530_9)(a0)
    j .l530_10
.l530_8:
    lui a0, %hi(.l530_5)
    fld fa2, %lo(.l530_5)(a0)
    fdiv.d fa1, fa5, fa4
    fmul.d fa0, fa4, fa1
    fmul.d ft0, fa1, fa2
    fmul.d fa2, fa4, fa2
    fsub.d ft1, ft0, fa1
    fsub.d ft0, ft0, ft1
    fsub.d ft1, fa2, fa4
    fsub.d fa2, fa2, ft1
    fsub.d ft1, fa1, ft0
    fsub.d ft2, fa4, fa2
    fmul.d ft3, fa2, ft0
    fsub.d ft3, ft3, fa0
    fmul.d ft0, ft0, ft2
    fadd.d ft0, ft0, ft3
    fmul.d fa2, fa2, ft1
    fadd.d fa2, fa2, ft0
    fmul.d ft0, ft2, ft1
    fadd.d fa2, ft0, fa2
    fsub.d fa5, fa5, fa0
    fsub.d fa5, fa5, fa2
    fmul.d fa3, fa1, fa3
    fsub.d fa5, fa5, fa3
    fdiv.d fa5, fa5, fa4
    fadd.d fa0, fa1, fa5
    fsub.d fa4, fa1, fa0
    fadd.d fa1, fa5, fa4
    call __lasm_atan
.l530_10:
    fsgnj.d fa0, fa0, fs0
.l530_4:
    lw ra, 12(sp)
    fld fs0, 0(sp)
    addi sp, sp, 16
    ret
    .section .rodata
    .balign 8
.l530_2:
    .quad 0x3e40000000000000
.l530_5:
    .quad 0x41a0000002000000
.l530_7:
    .quad 0x43b0000000000000
.l530_9:
    .quad 0x3ff921fb54442d18
    .balign 4

asin.ilp32:
    fmvp.d.x ft2, a0, a1
    fabs.d fa5, ft2
    fli.d fa4, 1.0
    fle.d a0, fa5, fa4
    bnez a0, .l531_0
    feq.d a0, ft2, ft2
    beqz a0, .l531_1
    fli.d ft2, nan
    j .l531_1
.l531_0:
    lui a0, %hi(.l531_2)
    fld fa4, %lo(.l531_2)(a0)
    flt.d a0, fa5, fa4
    beqz a0, .l531_3
.l531_1:
    fmv.x.w a0, ft2
    fmvh.x.d a1, ft2
    ret
.l531_3:
    lui a0, %hi(.l531_4)
    fld fa2, %lo(.l531_4)(a0)
    fmul.d fa4, ft2, ft2
    fmul.d fa3, fa5, fa2
    fsub.d fa1, fa3, fa5
    fsub.d fa3, fa3, fa1
    fsub.d fa1, fa5, fa3
    fmul.d fa0, fa3, fa3
    fsub.d fa0, fa0, fa4
    fmul.d fa3, fa3, fa1
    fadd.d fa0, fa0, fa3
    fadd.d fa3, fa3, fa0
    fmul.d fa1, fa1, fa1
    fneg.d fa0, fa4
    fadd.d fa3, fa1, fa3
    fli.d fa1, 1.0
    fsub.d ft0, fa1, fa4
    fli.d fa4, -1.0
    fadd.d fa4, ft0, fa4
    fsub.d ft1, fa4, ft0
    fadd.d fa1, ft1, fa1
    fsub.d fa4, fa0, fa4
    fadd.d fa4, fa4, fa1
    fcvt.d.w fa1, zero
    fsub.d fa3, fa1, fa3
    fadd.d fa3, fa4, fa3
    fadd.d fa4, ft0, fa3
    fsub.d fa0, ft0, fa4
    feq.d a0, fa4, fa1
    fadd.d fa3, fa3, fa0
    bnez a0, .l531_5
    fsqrt.d fa1, fa4
    fmul.d fa0, fa1, fa1
    fmul.d fa2, fa1, fa2
    fsub.d ft0, fa2, fa1
    fsub.d fa2, fa2, ft0
    fsub.d ft0, fa1, fa2
    fmul.d ft1, fa2, fa2
    fsub.d ft1, ft1, fa0
    fmul.d fa2, fa2, ft0
    fadd.d ft1, ft1, fa2
    fadd.d fa2, fa2, ft1
    fmul.d ft0, ft0, ft0
    fadd.d fa2, ft0, fa2
    fsub.d fa4, fa4, fa0
    fsub.d fa4, fa4, fa2
    fadd.d fa4, fa3, fa4
    fadd.d fa3, fa1, fa1
    fdiv.d fa3, fa4, fa3
    fadd.d fa4, fa1, fa3
    fsub.d fa2, fa1, fa4
    fadd.d fa3, fa3, fa2
.l531_5:
    lui a0, %hi(.l531_6)
    fld fa2, %lo(.l531_6)(a0)
    fmul.d fa2, fa4, fa2
    flt.d a0, fa2, fa5
    beqz a0, .l531_7
    lui a0, %hi(.l531_8)
    fld fa5, %lo(.l531_8)(a0)
    j .l531_9
.l531_7:
    addi sp, sp, -48
    sw ra, 44(sp)
    lui a0, %hi(.l531_4)
    fld fa2, %lo(.l531_4)(a0)
    fdiv.d fa1, fa5, fa4
    fmul.d fa0, fa4, fa1
    fmul.d ft0, fa1, fa2
    fmul.d fa2, fa4, fa2
    fsub.d ft1, ft0, fa1
    fsub.d ft0, ft0, ft1
    fsub.d ft1, fa2, fa4
    fsub.d fa2, fa2, ft1
    fsub.d ft1, fa1, ft0
    fsd ft2, 0(sp)
    fsub.d ft2, fa4, fa2
    fmul.d ft3, fa2, ft0
    fsub.d ft3, ft3, fa0
    fmul.d ft0, ft0, ft2
    fadd.d ft0, ft0, ft3
    fmul.d fa2, fa2, ft1
    fadd.d fa2, fa2, ft0
    fmul.d ft0, ft2, ft1
    fadd.d fa2, ft0, fa2
    fsub.d fa5, fa5, fa0
    fsub.d fa5, fa5, fa2
    fmul.d fa3, fa1, fa3
    fsub.d fa5, fa5, fa3
    fdiv.d fa5, fa5, fa4
    fadd.d fa4, fa1, fa5
    fsd fa4, 24(sp)
    fsub.d fa4, fa1, fa4
    fadd.d fa5, fa5, fa4
    fsd fa5, 32(sp)
    addi a0, sp, 8
    addi a1, sp, 24
    call __lasm_atan
    fld ft2, 0(sp)
    fld fa5, 8(sp)
    lw ra, 44(sp)
    addi sp, sp, 48
.l531_9:
    fsgnj.d fa5, fa5, ft2
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
    .section .rodata
    .balign 8
.l531_2:
    .quad 0x3e40000000000000
.l531_4:
    .quad 0x41a0000002000000
.l531_6:
    .quad 0x43b0000000000000
.l531_8:
    .quad 0x3ff921fb54442d18
    .balign 4

acos:
    addi sp, sp, -16
    sw ra, 12(sp)
    fsd fs0, 0(sp)
    fmv.d fs0, fa0
    fabs.d fa5, fa0
    fli.d fa4, 1.0
    fle.d a0, fa5, fa4
    bnez a0, .l532_0
    feq.d a0, fs0, fs0
    beqz a0, .l532_1
    fli.d fs0, nan
.l532_1:
    fmv.d fa0, fs0
    j .l532_2
.l532_0:
    lui a0, %hi(.l532_3)
    fld fa4, %lo(.l532_3)(a0)
    flt.d a0, fa5, fa4
    beqz a0, .l532_4
    lui a0, %hi(.l532_5)
    fld fa0, %lo(.l532_5)(a0)
    j .l532_2
.l532_4:
    fli.d fa4, 0.5
    flt.d a0, fa4, fa5
    beqz a0, .l532_6
    fneg.d fa4, fa5
    fli.d fa3, 1.0
    fsub.d fa2, fa3, fa5
    fli.d fa1, -1.0
    fadd.d fa0, fa2, fa1
    fsub.d ft0, fa0, fa2
    fadd.d ft0, ft0, fa3
    fsub.d fa4, fa4, fa0
    fadd.d fa4, fa4, ft0
    fadd.d fa0, fa5, fa3
    fadd.d fa1, fa0, fa1
    fsub.d ft0, fa1, fa0
    fadd.d fa3, ft0, fa3
    lui a0, %hi(.l532_7)
    fld ft0, %lo(.l532_7)(a0)
    fsub.d fa1, fa5, fa1
    fadd.d fa3, fa1, fa3
    fmul.d fa1, fa2, fa0
    fmul.d ft1, fa2, ft0
    fmul.d ft0, fa0, ft0
    fsub.d ft2, ft1, fa2
    fsub.d ft1, ft1, ft2
    fsub.d ft2, ft0, fa0
    fsub.d ft0, ft0, ft2
    fsub.d ft2, fa2, ft1
    fsub.d ft3, fa0, ft0
    fmul.d ft4, ft1, ft0
    fsub.d ft4, ft4, fa1
    fmul.d ft1, ft1, ft3
    fadd.d ft1, ft4, ft1
    fmul.d ft0, ft0, ft2
    fadd.d ft0, ft0, ft1
    fmul.d ft1, ft2, ft3
    fadd.d ft0, ft1, ft0
    fmul.d fa3, fa2, fa3
    fmul.d fa4, fa0, fa4
    fadd.d fa4, fa3, fa4
    fadd.d fa3, fa4, ft0
    fadd.d fa4, fa1, fa3
    fsub.d fa2, fa1, fa4
    fadd.d fa3, fa3, fa2
    j .l532_8
.l532_6:
    lui a0, %hi(.l532_7)
    fld fa4, %lo(.l532_7)(a0)
    fmul.d fa3, fs0, fs0
    fmul.d fa4, fa5, fa4
    fsub.d fa2, fa4, fa5
    fsub.d fa4, fa4, fa2
    fsub.d fa2, fa5, fa4
    fmul.d fa1, fa4, fa4
    fsub.d fa1, fa1, fa3
    fmul.d fa4, fa4, fa2
    fadd.d fa1, fa1, fa4
    fadd.d fa4, fa4, fa1
    fmul.d fa2, fa2, fa2
    fadd.d fa4, fa2, fa4
    fneg.d fa2, fa3
    fli.d fa1, 1.0
    fsub.d fa3, fa1, fa3
    fli.d fa0, -1.0
    fadd.d fa0, fa3, fa0
    fsub.d ft0, fa0, fa3
    fadd.d fa1, ft0, fa1
    fsub.d fa2, fa2, fa0
    fadd.d fa2, fa2, fa1
    fcvt.d.w fa1, zero
    fsub.d fa4, fa1, fa4
    fadd.d fa2, fa2, fa4
    fadd.d fa4, fa3, fa2
    fsub.d fa3, fa3, fa4
    fadd.d fa3, fa2, fa3
.l532_8:
    fcvt.d.w fa2, zero
    feq.d a0, fa4, fa2
    bnez a0, .l532_9
    lui a0, %hi(.l532_7)
    fld fa2, %lo(.l532_7)(a0)
    fsqrt.d fa1, fa4
    fmul.d fa0, fa1, fa1
    fmul.d fa2, fa1, fa2
    fsub.d ft0, fa2, fa1
    fsub.d fa2, fa2, ft0
    fsub.d ft0, fa1, fa2
    fmul.d ft1, fa2, fa2
    fsub.d ft1, ft1, fa0
    fmul.d fa2, fa2, ft0
    fadd.d ft1, ft1, fa2
    fadd.d fa2, fa2, ft1
    fmul.d ft0, ft0, ft0
    fadd.d fa2, ft0, fa2
    fsub.d fa4, fa4, fa0
    fsub.d fa4, fa4, fa2
    fadd.d fa4, fa3, fa4
    fadd.d fa3, fa1, fa1
    fdiv.d fa3, fa4, fa3
    fadd.d fa4, fa1, fa3
    fsub.d fa2, fa1, fa4
    fadd.d fa3, fa3, fa2
.l532_9:
    lui a0, %hi(.l532_10)
    fld fa2, %lo(.l532_10)(a0)
    fmul.d fa2, fa5, fa2
    flt.d a0, fa2, fa4
    beqz a0, .l532_11
    lui a0, %hi(.l532_12)
    fld fa1, %lo(.l532_12)(a0)
    lui a0, %hi(.l532_5)
    fld fa0, %lo(.l532_5)(a0)
    j .l532_13
.l532_11:
    lui a0, %hi(.l532_7)
    fld fa2, %lo(.l532_7)(a0)
    fdiv.d fa1, fa4, fa5
    fmul.d fa0, fa5, fa1
    fmul.d ft0, fa1, fa2
    fmul.d fa2, fa5, fa2
    fsub.d ft1, ft0, fa1
    fsub.d ft0, ft0, ft1
    fsub.d ft1, fa2, fa5
    fsub.d fa2, fa2, ft1
    fsub.d ft1, fa1, ft0
    fsub.d ft2, fa5, fa2
    fmul.d ft3, fa2, ft0
    fsub.d ft3, ft3, fa0
    fmul.d ft0, ft2, ft0
    fadd.d ft0, ft0, ft3
    fmul.d fa2, fa2, ft1
    fadd.d fa2, fa2, ft0
    fmul.d ft0, ft2, ft1
    fadd.d fa2, ft0, fa2
    fsub.d fa4, fa4, fa0
    fsub.d fa4, fa4, fa2
    fadd.d fa4, fa3, fa4
    fcvt.d.w fa3, zero
    fneg.d fa3, fa3
    fmul.d fa3, fa1, fa3
    fadd.d fa4, fa4, fa3
    fdiv.d fa5, fa4, fa5
    fadd.d fa0, fa1, fa5
    fsub.d fa4, fa1, fa0
    fadd.d fa1, fa5, fa4
    call __lasm_atan
.l532_13:
    fcvt.d.w fa5, zero
    flt.d a0, fs0, fa5
    beqz a0, .l532_2
    lui a0, %hi(.l532_14)
    fld fa5, %lo(.l532_14)(a0)
    lui a0, %hi(.l532_15)
    fld fa4, %lo(.l532_15)(a0)
    fsub.d fa3, fa5, fa0
    fadd.d fa4, fa3, fa4
    fsub.d fa2, fa4, fa3
    fadd.d fa5, fa2, fa5
    lui a0, %hi(.l532_16)
    fld fa2, %lo(.l532_16)(a0)
    fneg.d fa0, fa0
    fsub.d fa4, fa0, fa4
    fadd.d fa5, fa4, fa5
    fsub.d fa4, fa2, fa1
    fadd.d fa5, fa4, fa5
    fadd.d fa0, fa3, fa5
.l532_2:
    lw ra, 12(sp)
    fld fs0, 0(sp)
    addi sp, sp, 16
    ret
    .section .rodata
    .balign 8
.l532_3:
    .quad 0x3c30000000000000
.l532_5:
    .quad 0x3ff921fb54442d18
.l532_7:
    .quad 0x41a0000002000000
.l532_10:
    .quad 0x43b0000000000000
.l532_12:
    .quad 0x3c91a62633145c07
.l532_14:
    .quad 0x400921fb54442d18
.l532_15:
    .quad 0xc00921fb54442d18
.l532_16:
    .quad 0x3ca1a62633145c07
    .balign 4

acos.ilp32:
    fmvp.d.x ft5, a0, a1
    fabs.d fa5, ft5
    fli.d fa4, 1.0
    fle.d a0, fa5, fa4
    bnez a0, .l533_0
    feq.d a0, ft5, ft5
    beqz a0, .l533_1
    fli.d ft5, nan
    j .l533_1
.l533_0:
    lui a0, %hi(.l533_2)
    fld fa4, %lo(.l533_2)(a0)
    flt.d a0, fa5, fa4
    beqz a0, .l533_3
    lui a0, %hi(.l533_4)
    fld ft5, %lo(.l533_4)(a0)
    j .l533_1
.l533_3:
    fli.d fa4, 0.5
    flt.d a0, fa4, fa5
    beqz a0, .l533_5
    fneg.d fa4, fa5
    fli.d fa3, 1.0
    fsub.d fa2, fa3, fa5
    fli.d fa1, -1.0
    fadd.d fa0, fa2, fa1
    fsub.d ft0, fa0, fa2
    fadd.d ft0, ft0, fa3
    fsub.d fa4, fa4, fa0
    fadd.d fa4, fa4, ft0
    fadd.d fa0, fa5, fa3
    fadd.d fa1, fa0, fa1
    fsub.d ft0, fa1, fa0
    fadd.d fa3, ft0, fa3
    lui a0, %hi(.l533_6)
    fld ft0, %lo(.l533_6)(a0)
    fsub.d fa1, fa5, fa1
    fadd.d fa3, fa1, fa3
    fmul.d fa1, fa2, fa0
    fmul.d ft1, fa2, ft0
    fmul.d ft0, fa0, ft0
    fsub.d ft2, ft1, fa2
    fsub.d ft1, ft1, ft2
    fsub.d ft2, ft0, fa0
    fsub.d ft0, ft0, ft2
    fsub.d ft2, fa2, ft1
    fsub.d ft3, fa0, ft0
    fmul.d ft4, ft1, ft0
    fsub.d ft4, ft4, fa1
    fmul.d ft1, ft1, ft3
    fadd.d ft1, ft4, ft1
    fmul.d ft0, ft0, ft2
    fadd.d ft0, ft0, ft1
    fmul.d ft1, ft2, ft3
    fadd.d ft0, ft1, ft0
    fmul.d fa3, fa2, fa3
    fmul.d fa4, fa0, fa4
    fadd.d fa4, fa3, fa4
    fadd.d fa3, fa4, ft0
    fadd.d fa4, fa1, fa3
    fsub.d fa2, fa1, fa4
    fadd.d fa3, fa3, fa2
    j .l533_7
.l533_5:
    lui a0, %hi(.l533_6)
    fld fa4, %lo(.l533_6)(a0)
    fmul.d fa3, ft5, ft5
    fmul.d fa4, fa5, fa4
    fsub.d fa2, fa4, fa5
    fsub.d fa4, fa4, fa2
    fsub.d fa2, fa5, fa4
    fmul.d fa1, fa4, fa4
    fsub.d fa1, fa1, fa3
    fmul.d fa4, fa4, fa2
    fadd.d fa1, fa1, fa4
    fadd.d fa4, fa4, fa1
    fmul.d fa2, fa2, fa2
    fneg.d fa1, fa3
    fadd.d fa4, fa2, fa4
    fli.d fa2, 1.0
    fsub.d fa3, fa2, fa3
    fli.d fa0, -1.0
    fadd.d fa0, fa3, fa0
    fsub.d ft0, fa0, fa3
    fadd.d fa2, ft0, fa2
    fsub.d fa1, fa1, fa0
    fadd.d fa2, fa1, fa2
    fcvt.d.w fa1, zero
    fsub.d fa4, fa1, fa4
    fadd.d fa2, fa2, fa4
    fadd.d fa4, fa3, fa2
    fsub.d fa3, fa3, fa4
    fadd.d fa3, fa2, fa3
.l533_7:
    fcvt.d.w fa2, zero
    feq.d a0, fa4, fa2
    bnez a0, .l533_8
    lui a0, %hi(.l533_6)
    fld fa2, %lo(.l533_6)(a0)
    fsqrt.d fa1, fa4
    fmul.d fa0, fa1, fa1
    fmul.d fa2, fa1, fa2
    fsub.d ft0, fa2, fa1
    fsub.d fa2, fa2, ft0
    fsub.d ft0, fa1, fa2
    fmul.d ft1, fa2, fa2
    fsub.d ft1, ft1, fa0
    fmul.d fa2, fa2, ft0
    fadd.d ft1, ft1, fa2
    fadd.d fa2, fa2, ft1
    fmul.d ft0, ft0, ft0
    fadd.d fa2, ft0, fa2
    fsub.d fa4, fa4, fa0
    fsub.d fa4, fa4, fa2
    fadd.d fa4, fa3, fa4
    fadd.d fa3, fa1, fa1
    fdiv.d fa3, fa4, fa3
    fadd.d fa4, fa1, fa3
    fsub.d fa2, fa1, fa4
    fadd.d fa3, fa3, fa2
.l533_8:
    addi sp, sp, -48
    sw ra, 44(sp)
    lui a0, %hi(.l533_9)
    fld fa2, %lo(.l533_9)(a0)
    fmul.d fa2, fa5, fa2
    flt.d a0, fa2, fa4
    beqz a0, .l533_10
    lui a0, 248090
    addi a0, a0, 1574
    sw a0, 20(sp)
    lui a0, %hi(.l533_4)
    fld fa5, %lo(.l533_4)(a0)
    lui a0, 209222
    addi a0, a0, -1017
    sw a0, 16(sp)
    j .l533_11
.l533_10:
    lui a0, %hi(.l533_6)
    fld fa2, %lo(.l533_6)(a0)
    fdiv.d fa1, fa4, fa5
    fmul.d fa0, fa5, fa1
    fmul.d ft0, fa1, fa2
    fmul.d fa2, fa5, fa2
    fsub.d ft1, ft0, fa1
    fsub.d ft0, ft0, ft1
    fsub.d ft1, fa2, fa5
    fsub.d fa2, fa2, ft1
    fsub.d ft1, fa1, ft0
    fsub.d ft2, fa5, fa2
    fmul.d ft3, fa2, ft0
    fsub.d ft3, ft3, fa0
    fmul.d ft0, ft2, ft0
    fadd.d ft0, ft0, ft3
    fmul.d fa2, fa2, ft1
    fadd.d fa2, fa2, ft0
    fmul.d ft0, ft2, ft1
    fadd.d fa2, ft0, fa2
    fsub.d fa4, fa4, fa0
    fsub.d fa4, fa4, fa2
    fadd.d fa4, fa3, fa4
    fcvt.d.w fa3, zero
    fneg.d fa3, fa3
    fmul.d fa3, fa1, fa3
    fadd.d fa4, fa4, fa3
    fdiv.d fa5, fa4, fa5
    fadd.d fa4, fa1, fa5
    fsd fa4, 24(sp)
    fsub.d fa4, fa1, fa4
    fadd.d fa5, fa5, fa4
    fsd fa5, 32(sp)
    addi a0, sp, 8
    addi a1, sp, 24
    fsd ft5, 0(sp)
    call __lasm_atan
    fld ft5, 0(sp)
    fld fa5, 8(sp)
.l533_11:
    fcvt.d.w fa4, zero
    flt.d a0, ft5, fa4
    beqz a0, .l533_12
    lui a0, %hi(.l533_13)
    fld fa4, %lo(.l533_13)(a0)
    lui a0, %hi(.l533_14)
    fld fa3, %lo(.l533_14)(a0)
    fld fa2, 16(sp)
    fsub.d fa1, fa4, fa5
    fadd.d fa3, fa1, fa3
    fsub.d fa0, fa3, fa1
    fadd.d fa4, fa0, fa4
    lui a0, %hi(.l533_15)
    fld fa0, %lo(.l533_15)(a0)
    fneg.d fa5, fa5
    fsub.d fa5, fa5, fa3
    fadd.d fa5, fa5, fa4
    fsub.d fa4, fa0, fa2
    fadd.d fa5, fa4, fa5
    fadd.d fa5, fa1, fa5
.l533_12:
    fmv.d ft5, fa5
    lw ra, 44(sp)
    addi sp, sp, 48
.l533_1:
    fmv.x.w a0, ft5
    fmvh.x.d a1, ft5
    ret
    .section .rodata
    .balign 8
.l533_2:
    .quad 0x3c30000000000000
.l533_4:
    .quad 0x3ff921fb54442d18
.l533_6:
    .quad 0x41a0000002000000
.l533_9:
    .quad 0x43b0000000000000
.l533_13:
    .quad 0x400921fb54442d18
.l533_14:
    .quad 0xc00921fb54442d18
.l533_15:
    .quad 0x3ca1a62633145c07
    .balign 4

hypot:
    fmv.d fa5, fa0
    fabs.d fa2, fa0
    fli.d fa0, inf
    feq.d a0, fa2, fa0
    bnez a0, .l534_0
    fabs.d ft0, fa1
    fli.d fa4, inf
    feq.d a0, ft0, fa4
    bnez a0, .l534_0
    feq.d a0, fa1, fa1
    feq.d a1, fa5, fa5
    and a0, a1, a0
    beqz a0, .l534_1
    flt.d a0, fa2, ft0
    fmv.d fa4, fa2
    fmv.d fa3, ft0
    bnez a0, .l534_2
    fmv.d fa4, ft0
    fmv.d fa3, fa2
.l534_2:
    lui a0, %hi(.l534_3)
    fld fa5, %lo(.l534_3)(a0)
    fmul.d fa5, fa3, fa5
    fle.d a0, fa4, fa5
    bnez a0, .l534_1
    lui a0, %hi(.l534_4)
    fld fa5, %lo(.l534_4)(a0)
    flt.d a0, fa5, fa3
    beqz a0, .l534_5
    lui a0, %hi(.l534_6)
    fld fa2, %lo(.l534_6)(a0)
    lui a0, %hi(.l534_7)
    fld fa5, %lo(.l534_7)(a0)
    j .l534_8
.l534_1:
    fadd.d fa0, fa2, ft0
.l534_0:
    ret
.l534_5:
    lui a0, %hi(.l534_9)
    fld fa5, %lo(.l534_9)(a0)
    flt.d a0, fa4, fa5
    fli.d fa5, 1.0
    beqz a0, .l534_10
    lui a0, %hi(.l534_7)
    fld fa2, %lo(.l534_7)(a0)
    lui a0, %hi(.l534_6)
    fld fa5, %lo(.l534_6)(a0)
.l534_8:
    fmul.d fa3, fa3, fa2
    fmul.d fa4, fa4, fa2
.l534_10:
    lui a0, %hi(.l534_11)
    fld fa2, %lo(.l534_11)(a0)
    fmul.d fa1, fa3, fa3
    fmul.d fa0, fa3, fa2
    fsub.d ft0, fa0, fa3
    fsub.d fa0, fa0, ft0
    fsub.d fa3, fa3, fa0
    fmul.d ft0, fa0, fa0
    fsub.d ft0, ft0, fa1
    fmul.d fa0, fa0, fa3
    fadd.d ft0, ft0, fa0
    fadd.d fa0, fa0, ft0
    fmul.d fa3, fa3, fa3
    fadd.d fa0, fa3, fa0
    fmul.d ft0, fa4, fa4
    fmul.d fa3, fa4, fa2
    fsub.d ft1, fa3, fa4
    fsub.d fa3, fa3, ft1
    fsub.d fa4, fa4, fa3
    fmul.d ft1, fa3, fa3
    fsub.d ft1, ft1, ft0
    fmul.d fa3, fa3, fa4
    fadd.d ft1, ft1, fa3
    fadd.d fa3, fa3, ft1
    fmul.d fa4, fa4, fa4
    fadd.d fa4, fa4, fa3
    fadd.d fa3, ft0, fa1
    fsub.d ft1, fa3, fa1
    fsub.d ft2, ft1, fa3
    fadd.d fa1, fa1, ft2
    fsub.d ft0, ft0, ft1
    fadd.d fa1, ft0, fa1
    fadd.d fa4, fa4, fa0
    fadd.d fa1, fa1, fa4
    fadd.d fa4, fa3, fa1
    fcvt.d.w fa0, zero
    feq.d a0, fa4, fa0
    bnez a0, .l534_12
    fsub.d fa3, fa3, fa4
    fadd.d fa3, fa1, fa3
    fsqrt.d fa1, fa4
    fmul.d fa0, fa1, fa1
    fmul.d fa2, fa1, fa2
    fsub.d ft0, fa2, fa1
    fsub.d fa2, fa2, ft0
    fsub.d ft0, fa1, fa2
    fmul.d ft1, fa2, fa2
    fsub.d ft1, ft1, fa0
    fmul.d fa2, fa2, ft0
    fadd.d ft1, ft1, fa2
    fadd.d fa2, fa2, ft1
    fmul.d ft0, ft0, ft0
    fadd.d fa2, ft0, fa2
    fsub.d fa4, fa4, fa0
    fsub.d fa4, fa4, fa2
    fadd.d fa4, fa3, fa4
    fadd.d fa3, fa1, fa1
    fdiv.d fa4, fa4, fa3
    fadd.d fa4, fa1, fa4
.l534_12:
    fmul.d fa0, fa5, fa4
    ret
    .section .rodata
    .balign 8
.l534_3:
    .quad 0x3c30000000000000
.l534_4:
    .quad 0x5f30000000000000
.l534_6:
    .quad 0x1a70000000000000
.l534_7:
    .quad 0x6570000000000000
.l534_9:
    .quad 0x26f0000000000000
.l534_11:
    .quad 0x41a0000002000000
    .balign 4

hypot.ilp32:
    fmvp.d.x fa3, a0, a1
    fabs.d fa5, fa3
    fli.d fa4, inf
    feq.d a0, fa5, fa4
    bnez a0, .l535_0
    fmvp.d.x fa1, a2, a3
    fabs.d fa2, fa1
    fli.d fa0, inf
    feq.d a0, fa2, fa0
    bnez a0, .l535_0
    feq.d a0, fa1, fa1
    feq.d a1, fa3, fa3
    and a0, a1, a0
    beqz a0, .l535_1
    flt.d a0, fa5, fa2
    fmv.d fa3, fa2
    fmv.d fa4, fa5
    bnez a0, .l535_2
    fmv.d fa3, fa5
    fmv.d fa4, fa2
.l535_2:
    lui a0, %hi(.l535_3)
    fld fa1, %lo(.l535_3)(a0)
    fmul.d fa1, fa3, fa1
    fle.d a0, fa4, fa1
    bnez a0, .l535_1
    lui a0, %hi(.l535_4)
    fld fa5, %lo(.l535_4)(a0)
    flt.d a0, fa5, fa3
    beqz a0, .l535_5
    lui a0, %hi(.l535_6)
    fld fa2, %lo(.l535_6)(a0)
    lui a0, %hi(.l535_7)
    fld fa5, %lo(.l535_7)(a0)
    j .l535_8
.l535_1:
    fadd.d fa4, fa5, fa2
    j .l535_0
.l535_5:
    lui a0, %hi(.l535_9)
    fld fa5, %lo(.l535_9)(a0)
    flt.d a0, fa4, fa5
    fli.d fa5, 1.0
    beqz a0, .l535_10
    lui a0, %hi(.l535_7)
    fld fa2, %lo(.l535_7)(a0)
    lui a0, %hi(.l535_6)
    fld fa5, %lo(.l535_6)(a0)
.l535_8:
    fmul.d fa3, fa3, fa2
    fmul.d fa4, fa4, fa2
.l535_10:
    lui a0, %hi(.l535_11)
    fld fa2, %lo(.l535_11)(a0)
    fmul.d fa1, fa3, fa3
    fmul.d fa0, fa3, fa2
    fsub.d ft0, fa0, fa3
    fsub.d fa0, fa0, ft0
    fsub.d fa3, fa3, fa0
    fmul.d ft0, fa0, fa0
    fsub.d ft0, ft0, fa1
    fmul.d fa0, fa0, fa3
    fadd.d ft0, ft0, fa0
    fadd.d fa0, fa0, ft0
    fmul.d fa3, fa3, fa3
    fadd.d fa0, fa3, fa0
    fmul.d ft0, fa4, fa4
    fmul.d fa3, fa4, fa2
    fsub.d ft1, fa3, fa4
    fsub.d fa3, fa3, ft1
    fsub.d fa4, fa4, fa3
    fmul.d ft1, fa3, fa3
    fsub.d ft1, ft1, ft0
    fmul.d fa3, fa3, fa4
    fadd.d ft1, ft1, fa3
    fadd.d fa3, fa3, ft1
    fmul.d fa4, fa4, fa4
    fadd.d fa4, fa4, fa3
    fadd.d fa3, fa1, ft0
    fsub.d ft1, fa3, fa1
    fsub.d ft2, ft1, fa3
    fadd.d fa1, fa1, ft2
    fsub.d ft0, ft0, ft1
    fadd.d fa1, ft0, fa1
    fadd.d fa4, fa0, fa4
    fadd.d fa1, fa1, fa4
    fadd.d fa4, fa3, fa1
    fcvt.d.w fa0, zero
    feq.d a0, fa4, fa0
    bnez a0, .l535_12
    fsub.d fa3, fa3, fa4
    fadd.d fa3, fa1, fa3
    fsqrt.d fa1, fa4
    fmul.d fa0, fa1, fa1
    fmul.d fa2, fa1, fa2
    fsub.d ft0, fa2, fa1
    fsub.d fa2, fa2, ft0
    fsub.d ft0, fa1, fa2
    fmul.d ft1, fa2, fa2
    fsub.d ft1, ft1, fa0
    fmul.d fa2, fa2, ft0
    fadd.d ft1, ft1, fa2
    fadd.d fa2, fa2, ft1
    fmul.d ft0, ft0, ft0
    fadd.d fa2, ft0, fa2
    fsub.d fa4, fa4, fa0
    fsub.d fa4, fa4, fa2
    fadd.d fa4, fa3, fa4
    fadd.d fa3, fa1, fa1
    fdiv.d fa4, fa4, fa3
    fadd.d fa4, fa1, fa4
.l535_12:
    fmul.d fa4, fa5, fa4
.l535_0:
    fmv.x.w a0, fa4
    fmvh.x.d a1, fa4
    ret
    .section .rodata
    .balign 8
.l535_3:
    .quad 0x3c30000000000000
.l535_4:
    .quad 0x5f30000000000000
.l535_6:
    .quad 0x1a70000000000000
.l535_7:
    .quad 0x6570000000000000
.l535_9:
    .quad 0x26f0000000000000
.l535_11:
    .quad 0x41a0000002000000
    .balign 4

hypotf:
    fcvt.d.s fa5, fa0
    fabs.d fa4, fa5
    fli.d fa3, inf
    feq.d a0, fa4, fa3
    fli.s fa0, inf
    beqz a0, .l536_0
.l536_1:
    ret
.l536_0:
    fcvt.d.s fa4, fa1
    fabs.d fa2, fa4
    feq.d a0, fa2, fa3
    bnez a0, .l536_1
    fmul.d fa5, fa5, fa5
    fmul.d fa4, fa4, fa4
    fadd.d fa5, fa5, fa4
    fsqrt.d fa5, fa5
    fcvt.s.d fa0, fa5
    ret

hypotf.ilp32:
    fmv.w.x fa5, a0
    fcvt.d.s fa4, fa5
    fabs.d fa5, fa4
    fli.d fa2, inf
    feq.d a0, fa5, fa2
    fli.s fa5, inf
    bnez a0, .l537_0
    fmv.w.x fa3, a1
    fcvt.d.s fa3, fa3
    fabs.d fa1, fa3
    feq.d a0, fa1, fa2
    bnez a0, .l537_0
    fmul.d fa5, fa4, fa4
    fmul.d fa4, fa3, fa3
    fadd.d fa5, fa5, fa4
    fsqrt.d fa5, fa5
    fcvt.s.d fa5, fa5
.l537_0:
    fmv.x.w a0, fa5
    ret

fmod:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    fsd fs0, 0(sp)
    fmv.d fs0, fa0
    feq.d a0, fa1, fa1
    feq.d a1, fa0, fa0
    and a0, a1, a0
    beqz a0, .l538_0
    fabs.d fa5, fs0
    fli.d fa4, inf
    feq.d a0, fa5, fa4
    fli.d fa0, nan
    bnez a0, .l538_1
    fcvt.d.w fa4, zero
    feq.d a0, fa1, fa4
    bnez a0, .l538_1
    fabs.d fa4, fa1
    fli.d fa3, inf
    flt.d a0, fa4, fa3
    beqz a0, .l538_2
    fmvh.x.d a3, fa5
    fmvh.x.d a4, fa4
    fmv.x.w a2, fa4
    beq a4, a3, .l538_3
    sltu a0, a3, a4
    beqz a0, .l538_4
    j .l538_2
.l538_3:
    fmv.x.w a0, fa5
    sltu a0, a0, a2
    bnez a0, .l538_2
.l538_4:
    fmv.x.w a0, fs0
    fmvh.x.d a1, fs0
    srli a3, a3, 20
    lui a5, 256
    addi a5, a5, -1
    and a1, a1, a5
    seqz t0, a3
    li a6, 1
    add a6, a6, a5
    addi a7, t0, -1
    and a7, a7, a6
    or a1, a1, a7
    seqz t1, a0
    sub t2, a1, t1
    srli a7, a4, 20
    beq t2, a5, .l538_5
    srli t1, t2, 20
    snez t1, t1
.l538_5:
    seqz s0, a7
    add a3, a3, t0
    bnez t1, .l538_6
    lui t0, 256
    addi t0, t0, -1
.l538_7:
    srli t1, a0, 31
    slli a1, a1, 1
    or a1, a1, t1
    slli a0, a0, 1
    seqz t1, a0
    sub t1, a1, t1
    beq t1, t0, .l538_8
    sltu t1, t1, t0
    j .l538_9
.l538_8:
    snez t1, a0
.l538_9:
    addi a3, a3, -1
    bnez t1, .l538_7
.l538_6:
    and a5, a4, a5
    add s0, a7, s0
    beqz a7, .l538_10
    or a4, a5, a6
    j .l538_11
.l538_10:
    srli a4, a2, 31
    slli a6, a5, 1
    or a4, a6, a4
    slli a2, a2, 1
    srli a6, a5, 19
    addi s0, s0, -1
    mv a5, a4
    beqz a6, .l538_10
.l538_11:
    bge a3, s0, .l538_12
.l538_2:
    fmv.d fa0, fs0
    j .l538_1
.l538_12:
    beq a1, a4, .l538_13
    sltu a5, a1, a4
    j .l538_14
.l538_13:
    sltu a5, a0, a2
.l538_14:
    addi a5, a5, -1
    and a6, a5, a4
    and a5, a5, a2
    sltu a7, a0, a5
    sub a1, a1, a6
    sub a1, a1, a7
    sub a0, a0, a5
    beq s0, a3, .l538_15
    sub a3, s0, a3
.l538_16:
    srli a5, a0, 31
    slli a1, a1, 1
    or a1, a1, a5
    slli a0, a0, 1
    beq a1, a4, .l538_17
    sltu a5, a1, a4
    j .l538_18
.l538_17:
    sltu a5, a0, a2
.l538_18:
    addi a5, a5, -1
    and a6, a5, a4
    and a5, a5, a2
    sltu a7, a0, a5
    sub a1, a1, a6
    sub a1, a1, a7
    addi a3, a3, 1
    sub a0, a0, a5
    bnez a3, .l538_16
.l538_15:
    call __floatundidf
    addi a0, s0, -1075
    call scalbn
    fli.d fa5, 1.0
    fsgnj.d fa5, fa5, fs0
    fmul.d fa0, fa5, fa0
.l538_1:
    lw ra, 12(sp)
    lw s0, 8(sp)
    fld fs0, 0(sp)
    addi sp, sp, 16
    ret
.l538_0:
    fadd.d fa0, fs0, fa1
    j .l538_1

fmod.ilp32:
    fmvp.d.x fa1, a0, a1
    fmvp.d.x fa3, a2, a3
    feq.d a0, fa3, fa3
    feq.d a1, fa1, fa1
    and a0, a1, a0
    beqz a0, .l539_0
    fabs.d fa4, fa1
    fli.d fa5, inf
    feq.d a0, fa4, fa5
    fli.d fa5, nan
    bnez a0, .l539_1
    fcvt.d.w fa2, zero
    feq.d a0, fa3, fa2
    bnez a0, .l539_1
    fabs.d fa5, fa3
    fli.d fa3, inf
    flt.d a0, fa5, fa3
    beqz a0, .l539_2
    fmvh.x.d a3, fa4
    fmvh.x.d a4, fa5
    fmv.x.w a2, fa5
    beq a4, a3, .l539_3
    sltu a0, a3, a4
    bnez a0, .l539_2
.l539_4:
    fmv.x.w a0, fa1
    fmvh.x.d a1, fa1
    srli a3, a3, 20
    lui a5, 256
    addi a5, a5, -1
    and a1, a1, a5
    seqz t0, a3
    li a6, 1
    add a6, a6, a5
    addi a7, t0, -1
    and a7, a7, a6
    or a1, a1, a7
    seqz t1, a0
    sub t2, a1, t1
    srli a7, a4, 20
    beq t2, a5, .l539_5
    srli t1, t2, 20
    snez t1, t1
.l539_5:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    seqz s0, a7
    add a3, a3, t0
    bnez t1, .l539_6
    lui t0, 256
    addi t0, t0, -1
.l539_7:
    srli t1, a0, 31
    slli a1, a1, 1
    or a1, a1, t1
    slli a0, a0, 1
    seqz t1, a0
    sub t1, a1, t1
    beq t1, t0, .l539_8
    sltu t1, t1, t0
    j .l539_9
.l539_8:
    snez t1, a0
.l539_9:
    addi a3, a3, -1
    bnez t1, .l539_7
.l539_6:
    and a5, a4, a5
    add s0, a7, s0
    beqz a7, .l539_10
    or a4, a5, a6
    j .l539_11
.l539_10:
    srli a4, a2, 31
    slli a6, a5, 1
    or a4, a6, a4
    slli a2, a2, 1
    srli a6, a5, 19
    addi s0, s0, -1
    mv a5, a4
    beqz a6, .l539_10
.l539_11:
    bge a3, s0, .l539_12
    fmv.d fa5, fa1
    j .l539_13
.l539_3:
    fmv.x.w a0, fa4
    sltu a0, a0, a2
    beqz a0, .l539_4
.l539_2:
    fmv.d fa5, fa1
    j .l539_1
.l539_12:
    beq a1, a4, .l539_14
    sltu a5, a1, a4
    j .l539_15
.l539_14:
    sltu a5, a0, a2
.l539_15:
    addi a5, a5, -1
    and a6, a5, a4
    and a5, a5, a2
    sltu a7, a0, a5
    sub a1, a1, a6
    sub a1, a1, a7
    sub a0, a0, a5
    fsd fa1, 0(sp)
    beq s0, a3, .l539_16
    sub a3, s0, a3
.l539_17:
    srli a5, a0, 31
    slli a1, a1, 1
    or a1, a1, a5
    slli a0, a0, 1
    beq a1, a4, .l539_18
    sltu a5, a1, a4
    j .l539_19
.l539_18:
    sltu a5, a0, a2
.l539_19:
    addi a5, a5, -1
    and a6, a5, a4
    and a5, a5, a2
    sltu a7, a0, a5
    sub a1, a1, a6
    sub a1, a1, a7
    addi a3, a3, 1
    sub a0, a0, a5
    bnez a3, .l539_17
.l539_16:
    call __floatundidf
    addi a2, s0, -1075
    call scalbn
    fmvp.d.x fa5, a0, a1
    fli.d fa4, 1.0
    fld fa3, 0(sp)
    fsgnj.d fa4, fa4, fa3
    fmul.d fa5, fa4, fa5
.l539_13:
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
.l539_1:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
.l539_0:
    fadd.d fa5, fa1, fa3
    j .l539_1

remquo:
    addi sp, sp, -48
    sw ra, 44(sp)
    sw s0, 40(sp)
    sw s1, 36(sp)
    sw s2, 32(sp)
    sw s3, 28(sp)
    sw s4, 24(sp)
    fsd fs0, 16(sp)
    fsd fs1, 8(sp)
    mv s0, a0
    fmv.d fs0, fa1
    fmv.d fs1, fa0
    feq.d a0, fa1, fa1
    feq.d a1, fa0, fa0
    and a0, a1, a0
    fmvh.x.d s1, fa0
    beqz a0, .l540_0
    li a0, 0
    fabs.d fa5, fs1
    fli.d fa4, inf
    feq.d a1, fa5, fa4
    fli.d fa0, nan
    bnez a1, .l540_1
    fcvt.d.w fa4, zero
    feq.d a1, fs0, fa4
    bnez a1, .l540_1
    fabs.d fa4, fs0
    fli.d fa3, inf
    flt.d a0, fa4, fa3
    beqz a0, .l540_2
    fmvh.x.d a0, fa4
    fmv.x.w a5, fs1
    fmvh.x.d a4, fa5
    srli a4, a4, 20
    lui a1, 256
    addi a1, a1, -1
    and a6, s1, a1
    seqz a2, a4
    li a3, 1
    add a3, a3, a1
    addi a7, a2, -1
    and a7, a7, a3
    or a6, a6, a7
    seqz t0, a5
    sub t1, a6, t0
    srli a7, a0, 20
    beq t1, a1, .l540_3
    srli t0, t1, 20
    snez t0, t0
.l540_3:
    seqz s2, a7
    add a4, a4, a2
    bnez t0, .l540_4
    lui a2, 256
    addi a2, a2, -1
.l540_5:
    srli t0, a5, 31
    slli a6, a6, 1
    or a6, a6, t0
    slli a5, a5, 1
    seqz t0, a5
    sub t0, a6, t0
    beq t0, a2, .l540_6
    sltu t0, t0, a2
    j .l540_7
.l540_6:
    snez t0, a5
.l540_7:
    addi a4, a4, -1
    bnez t0, .l540_5
.l540_4:
    fmv.x.w a2, fa4
    and a0, a0, a1
    add s2, a7, s2
    beqz a7, .l540_8
    or a3, a0, a3
    j .l540_9
.l540_8:
    srli a1, a2, 31
    slli a3, a0, 1
    or a3, a3, a1
    slli a2, a2, 1
    srli a1, a0, 19
    addi s2, s2, -1
    mv a0, a3
    beqz a1, .l540_8
.l540_9:
    bge a4, s2, .l540_10
    fadd.d fa3, fa5, fa5
    flt.d a1, fa4, fa3
    li a0, 0
    beqz a1, .l540_2
    addi a4, a4, 1
    blt a4, s2, .l540_2
    fli.d fa3, 1.0
    fsgnj.d fa3, fa3, fs1
    fsub.d fa5, fa5, fa4
    fmul.d fa0, fa3, fa5
    li a0, 1
    j .l540_1
.l540_2:
    fmv.d fa0, fs1
    j .l540_1
.l540_10:
    beq a6, a3, .l540_11
    sltu a0, a6, a3
    j .l540_12
.l540_11:
    sltu a0, a5, a2
.l540_12:
    xori a7, a0, 1
    neg a0, a7
    and a1, a0, a3
    and a0, a0, a2
    sltu t0, a5, a0
    sub a1, a6, a1
    sub a1, a1, t0
    sub a0, a5, a0
    bne s2, a4, .l540_13
    mv a5, a7
    j .l540_14
.l540_13:
    beq a6, a3, .l540_15
    sltu a5, a6, a3
    j .l540_16
.l540_15:
    sltu a5, a5, a2
.l540_16:
    li a6, 0
    xori a5, a5, 1
    sub a4, s2, a4
.l540_17:
    srli a7, a0, 31
    slli a1, a1, 1
    or a1, a1, a7
    slli a0, a0, 1
    beq a1, a3, .l540_18
    sltu a7, a1, a3
    j .l540_19
.l540_18:
    sltu a7, a0, a2
.l540_19:
    srli t0, a5, 31
    slli a6, a6, 1
    or a6, a6, t0
    slli a5, a5, 1
    xori a7, a7, 1
    or a5, a5, a7
    neg t0, a7
    and t1, t0, a3
    and t0, t0, a2
    sltu t2, a0, t0
    sub a1, a1, t1
    sub a1, a1, t2
    addi a4, a4, 1
    sub a0, a0, t0
    bnez a4, .l540_17
.l540_14:
    srli a4, a0, 31
    slli a6, a1, 1
    or a4, a6, a4
    slli t0, a0, 1
    beq a4, a3, .l540_20
    sltu a6, a3, a4
    j .l540_21
.l540_20:
    sltu a6, a2, t0
.l540_21:
    xor t0, t0, a2
    xor a4, a4, a3
    or a4, t0, a4
    seqz a4, a4
    and a4, a4, a7
    or s3, a6, a4
    beqz s3, .l540_22
    sltu a4, a2, a0
    sub a1, a3, a1
    sub a1, a1, a4
    sub a0, a2, a0
.l540_22:
    add s4, a5, s3
    call __floatundidf
    addi a0, s2, -1075
    call scalbn
    fli.d fa5, 1.0
    fsgnj.d fa5, fa5, fs1
    beqz s3, .l540_23
    fneg.d fa0, fa0
.l540_23:
    fmul.d fa0, fa5, fa0
    andi a0, s4, 7
.l540_1:
    srli s1, s1, 31
    fmvh.x.d a1, fs0
    srli a1, a1, 31
    beq s1, a1, .l540_24
    neg a0, a0
.l540_24:
    sw a0, 0(s0)
    lw ra, 44(sp)
    lw s0, 40(sp)
    lw s1, 36(sp)
    lw s2, 32(sp)
    lw s3, 28(sp)
    lw s4, 24(sp)
    fld fs0, 16(sp)
    fld fs1, 8(sp)
    addi sp, sp, 48
    ret
.l540_0:
    fadd.d fa0, fs1, fs0
    j .l540_1

remquo.ilp32:
    addi sp, sp, -48
    sw ra, 44(sp)
    sw s0, 40(sp)
    sw s1, 36(sp)
    sw s2, 32(sp)
    sw s3, 28(sp)
    sw s4, 24(sp)
    mv s0, a4
    fmvp.d.x fa1, a0, a1
    fmvp.d.x fa2, a2, a3
    feq.d a0, fa2, fa2
    feq.d a1, fa1, fa1
    and a0, a1, a0
    fmvh.x.d s1, fa1
    li a2, 0
    beqz a0, .l541_0
    fabs.d fa5, fa1
    fli.d fa4, inf
    feq.d a0, fa5, fa4
    fli.d fa4, nan
    bnez a0, .l541_1
    fcvt.d.w fa3, zero
    feq.d a0, fa2, fa3
    bnez a0, .l541_1
    fabs.d fa4, fa2
    fli.d fa3, inf
    flt.d a0, fa4, fa3
    beqz a0, .l541_2
    fmvh.x.d a0, fa4
    fmv.x.w a5, fa1
    fmvh.x.d a4, fa5
    srli a4, a4, 20
    lui a1, 256
    addi a1, a1, -1
    and a6, s1, a1
    seqz a2, a4
    li a3, 1
    add a3, a3, a1
    addi a7, a2, -1
    and a7, a7, a3
    or a6, a6, a7
    seqz t0, a5
    sub t1, a6, t0
    srli a7, a0, 20
    beq t1, a1, .l541_3
    srli t0, t1, 20
    snez t0, t0
.l541_3:
    seqz s2, a7
    add a4, a4, a2
    bnez t0, .l541_4
    lui a2, 256
    addi a2, a2, -1
.l541_5:
    srli t0, a5, 31
    slli a6, a6, 1
    or a6, a6, t0
    slli a5, a5, 1
    seqz t0, a5
    sub t0, a6, t0
    beq t0, a2, .l541_6
    sltu t0, t0, a2
    j .l541_7
.l541_6:
    snez t0, a5
.l541_7:
    addi a4, a4, -1
    bnez t0, .l541_5
.l541_4:
    fmv.x.w a2, fa4
    and a0, a0, a1
    add s2, a7, s2
    beqz a7, .l541_8
    or a3, a0, a3
    j .l541_9
.l541_8:
    srli a1, a2, 31
    slli a3, a0, 1
    or a3, a3, a1
    slli a2, a2, 1
    srli a1, a0, 19
    addi s2, s2, -1
    mv a0, a3
    beqz a1, .l541_8
.l541_9:
    bge a4, s2, .l541_10
    fadd.d fa3, fa5, fa5
    flt.d a0, fa4, fa3
    li a2, 0
    beqz a0, .l541_11
    addi a4, a4, 1
    blt a4, s2, .l541_11
    fli.d fa3, 1.0
    fsgnj.d fa3, fa3, fa1
    fsub.d fa5, fa5, fa4
    fmul.d fa4, fa3, fa5
    li a2, 1
    j .l541_1
.l541_2:
    li a2, 0
.l541_11:
    fmv.d fa4, fa1
    j .l541_1
.l541_10:
    beq a6, a3, .l541_12
    sltu a0, a6, a3
    j .l541_13
.l541_12:
    sltu a0, a5, a2
.l541_13:
    xori a7, a0, 1
    neg a0, a7
    and a1, a0, a3
    and a0, a0, a2
    sltu t0, a5, a0
    sub a1, a6, a1
    sub a1, a1, t0
    sub a0, a5, a0
    bne s2, a4, .l541_14
    mv a5, a7
    j .l541_15
.l541_14:
    beq a6, a3, .l541_16
    sltu a5, a6, a3
    j .l541_17
.l541_16:
    sltu a5, a5, a2
.l541_17:
    li a6, 0
    xori a5, a5, 1
    sub a4, s2, a4
.l541_18:
    srli a7, a0, 31
    slli a1, a1, 1
    or a1, a1, a7
    slli a0, a0, 1
    beq a1, a3, .l541_19
    sltu a7, a1, a3
    j .l541_20
.l541_19:
    sltu a7, a0, a2
.l541_20:
    srli t0, a5, 31
    slli a6, a6, 1
    or a6, a6, t0
    slli a5, a5, 1
    xori a7, a7, 1
    or a5, a5, a7
    neg t0, a7
    and t1, t0, a3
    and t0, t0, a2
    sltu t2, a0, t0
    sub a1, a1, t1
    sub a1, a1, t2
    addi a4, a4, 1
    sub a0, a0, t0
    bnez a4, .l541_18
.l541_15:
    srli a4, a0, 31
    slli a6, a1, 1
    or a4, a6, a4
    slli t0, a0, 1
    beq a4, a3, .l541_21
    sltu a6, a3, a4
    j .l541_22
.l541_21:
    sltu a6, a2, t0
.l541_22:
    xor t0, t0, a2
    xor a4, a4, a3
    or a4, t0, a4
    seqz a4, a4
    and a4, a4, a7
    or s3, a6, a4
    fsd fa2, 16(sp)
    fsd fa1, 8(sp)
    beqz s3, .l541_23
    sltu a4, a2, a0
    sub a1, a3, a1
    sub a1, a1, a4
    sub a0, a2, a0
.l541_23:
    add s4, a5, s3
    call __floatundidf
    addi a2, s2, -1075
    call scalbn
    fmvp.d.x fa5, a0, a1
    fli.d fa4, 1.0
    fld fa3, 8(sp)
    fsgnj.d fa4, fa4, fa3
    beqz s3, .l541_24
    fneg.d fa5, fa5
.l541_24:
    fld fa2, 16(sp)
    fmul.d fa4, fa4, fa5
    andi a2, s4, 7
.l541_1:
    srli s1, s1, 31
    fmvh.x.d a0, fa2
    srli a0, a0, 31
    beq s1, a0, .l541_25
    neg a2, a2
.l541_25:
    fmv.x.w a0, fa4
    fmvh.x.d a1, fa4
    sw a2, 0(s0)
    lw ra, 44(sp)
    lw s0, 40(sp)
    lw s1, 36(sp)
    lw s2, 32(sp)
    lw s3, 28(sp)
    lw s4, 24(sp)
    addi sp, sp, 48
    ret
.l541_0:
    fadd.d fa4, fa1, fa2
    j .l541_1

remainder:
    addi sp, sp, -16
    sw ra, 12(sp)
    addi a0, sp, 8
    call remquo
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

remainder.ilp32:
    addi sp, sp, -16
    sw ra, 12(sp)
    addi a4, sp, 8
    call remquo
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

drem:
    addi sp, sp, -16
    sw ra, 12(sp)
    addi a0, sp, 8
    call remquo
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

drem.ilp32:
    addi sp, sp, -16
    sw ra, 12(sp)
    addi a4, sp, 8
    call remquo
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

frexp:
    fcvt.d.w fa5, zero
    feq.d a1, fa0, fa5
    sw zero, 0(a0)
    beqz a1, .l546_0
.l546_1:
    ret
.l546_0:
    fabs.d fa5, fa0
    fli.d fa4, inf
    flt.d a1, fa5, fa4
    beqz a1, .l546_1
    fli.d fa4, min
    flt.d a1, fa5, fa4
    bnez a1, .l546_2
    li a1, -1022
    j .l546_3
.l546_2:
    lui a1, %hi(.l546_4)
    fld fa5, %lo(.l546_4)(a1)
    fmul.d fa0, fa0, fa5
    li a1, -1076
.l546_3:
    fmv.x.w a2, fa0
    fmvh.x.d a3, fa0
    slli a4, a3, 1
    srli a4, a4, 21
    add a1, a1, a4
    sw a1, 0(a0)
    lui a0, 524544
    addi a0, a0, -1
    and a0, a3, a0
    lui a1, 261632
    or a0, a0, a1
    fmvp.d.x fa0, a2, a0
    ret
    .section .rodata
    .balign 8
.l546_4:
    .quad 0x4350000000000000
    .balign 4

frexp.ilp32:
    fmvp.d.x fa5, a0, a1
    fcvt.d.w fa4, zero
    feq.d a0, fa5, fa4
    sw zero, 0(a2)
    bnez a0, .l547_0
    fabs.d fa4, fa5
    fli.d fa3, inf
    flt.d a0, fa4, fa3
    beqz a0, .l547_0
    fli.d fa3, min
    flt.d a0, fa4, fa3
    bnez a0, .l547_1
    li a0, -1022
    j .l547_2
.l547_1:
    lui a0, %hi(.l547_3)
    fld fa4, %lo(.l547_3)(a0)
    fmul.d fa5, fa5, fa4
    li a0, -1076
.l547_2:
    fmv.x.w a1, fa5
    fmvh.x.d a3, fa5
    slli a4, a3, 1
    srli a4, a4, 21
    add a0, a0, a4
    sw a0, 0(a2)
    lui a0, 524544
    addi a0, a0, -1
    and a0, a3, a0
    lui a2, 261632
    or a0, a0, a2
    fmvp.d.x fa5, a1, a0
.l547_0:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
    .section .rodata
    .balign 8
.l547_3:
    .quad 0x4350000000000000
    .balign 4

frexpf:
    fmv.w.x fa5, zero
    feq.s a1, fa0, fa5
    sw zero, 0(a0)
    beqz a1, .l548_0
.l548_1:
    ret
.l548_0:
    fcvt.d.s fa5, fa0
    fabs.d fa4, fa5
    fli.d fa3, inf
    flt.d a1, fa4, fa3
    beqz a1, .l548_1
    fli.d fa3, min
    flt.d a1, fa4, fa3
    bnez a1, .l548_2
    li a1, -1022
    j .l548_3
.l548_2:
    lui a1, %hi(.l548_4)
    fld fa4, %lo(.l548_4)(a1)
    fmul.d fa5, fa5, fa4
    li a1, -1076
.l548_3:
    fmv.x.w a2, fa5
    fmvh.x.d a3, fa5
    slli a4, a3, 1
    srli a4, a4, 21
    add a1, a4, a1
    sw a1, 0(a0)
    lui a0, 524544
    addi a0, a0, -1
    and a0, a3, a0
    lui a1, 261632
    or a0, a0, a1
    fmvp.d.x fa5, a2, a0
    fcvt.s.d fa0, fa5
    ret
    .section .rodata
    .balign 8
.l548_4:
    .quad 0x4350000000000000
    .balign 4

frexpf.ilp32:
    fmv.w.x fa4, a0
    fmv.w.x fa5, zero
    feq.s a0, fa4, fa5
    sw zero, 0(a1)
    bnez a0, .l549_0
    fcvt.d.s fa5, fa4
    fabs.d fa3, fa5
    fli.d fa2, inf
    flt.d a0, fa3, fa2
    beqz a0, .l549_0
    fli.d fa4, min
    flt.d a0, fa3, fa4
    bnez a0, .l549_1
    li a0, -1022
    j .l549_2
.l549_1:
    lui a0, %hi(.l549_3)
    fld fa4, %lo(.l549_3)(a0)
    fmul.d fa5, fa5, fa4
    li a0, -1076
.l549_2:
    fmv.x.w a2, fa5
    fmvh.x.d a3, fa5
    slli a4, a3, 1
    srli a4, a4, 21
    add a0, a4, a0
    sw a0, 0(a1)
    lui a0, 524544
    addi a0, a0, -1
    and a0, a3, a0
    lui a1, 261632
    or a0, a0, a1
    fmvp.d.x fa5, a2, a0
    fcvt.s.d fa4, fa5
.l549_0:
    fmv.x.w a0, fa4
    ret
    .section .rodata
    .balign 8
.l549_3:
    .quad 0x4350000000000000
    .balign 4

ilogb:
    fcvt.d.w fa5, zero
    feq.d a1, fa0, fa5
    lui a0, 524288
    beqz a1, .l550_0
    addi a0, a0, 1
    ret
.l550_0:
    fabs.d fa5, fa0
    fli.d fa4, inf
    flt.d a1, fa5, fa4
    beqz a1, .l550_1
    fli.d fa4, min
    flt.d a0, fa5, fa4
    beqz a0, .l550_2
    lui a1, %hi(.l550_3)
    fld fa5, %lo(.l550_3)(a1)
    fmul.d fa0, fa0, fa5
.l550_2:
    fmvh.x.d a1, fa0
    slli a1, a1, 1
    srli a1, a1, 21
    li a2, -1077
    bnez a0, .l550_4
    li a2, -1023
.l550_4:
    add a0, a2, a1
    ret
.l550_1:
    addi a0, a0, -1
    ret
    .section .rodata
    .balign 8
.l550_3:
    .quad 0x4350000000000000
    .balign 4

ilogb.ilp32:
    fmvp.d.x fa5, a0, a1
    fcvt.d.w fa4, zero
    feq.d a1, fa5, fa4
    lui a0, 524288
    beqz a1, .l551_0
    addi a0, a0, 1
    ret
.l551_0:
    fabs.d fa4, fa5
    fli.d fa3, inf
    flt.d a1, fa4, fa3
    beqz a1, .l551_1
    fli.d fa3, min
    flt.d a0, fa4, fa3
    beqz a0, .l551_2
    lui a1, %hi(.l551_3)
    fld fa4, %lo(.l551_3)(a1)
    fmul.d fa5, fa5, fa4
.l551_2:
    fmvh.x.d a1, fa5
    slli a1, a1, 1
    srli a1, a1, 21
    li a2, -1077
    bnez a0, .l551_4
    li a2, -1023
.l551_4:
    add a0, a2, a1
    ret
.l551_1:
    addi a0, a0, -1
    ret
    .section .rodata
    .balign 8
.l551_3:
    .quad 0x4350000000000000
    .balign 4

ilogbf:
    fmv.w.x fa5, zero
    feq.s a1, fa0, fa5
    lui a0, 524288
    beqz a1, .l552_0
    addi a0, a0, 1
    ret
.l552_0:
    fcvt.d.s fa5, fa0
    fabs.d fa4, fa5
    fli.d fa3, inf
    flt.d a1, fa4, fa3
    beqz a1, .l552_1
    fli.d fa3, min
    flt.d a0, fa4, fa3
    beqz a0, .l552_2
    lui a1, %hi(.l552_3)
    fld fa4, %lo(.l552_3)(a1)
    fmul.d fa5, fa5, fa4
.l552_2:
    fmvh.x.d a1, fa5
    slli a1, a1, 1
    srli a1, a1, 21
    li a2, -1077
    bnez a0, .l552_4
    li a2, -1023
.l552_4:
    add a0, a1, a2
    ret
.l552_1:
    addi a0, a0, -1
    ret
    .section .rodata
    .balign 8
.l552_3:
    .quad 0x4350000000000000
    .balign 4

ilogbf.ilp32:
    fmv.w.x fa5, a0
    fmv.w.x fa4, zero
    feq.s a1, fa5, fa4
    lui a0, 524288
    beqz a1, .l553_0
    addi a0, a0, 1
    ret
.l553_0:
    fcvt.d.s fa5, fa5
    fabs.d fa4, fa5
    fli.d fa3, inf
    flt.d a1, fa4, fa3
    beqz a1, .l553_1
    fli.d fa3, min
    flt.d a0, fa4, fa3
    beqz a0, .l553_2
    lui a1, %hi(.l553_3)
    fld fa4, %lo(.l553_3)(a1)
    fmul.d fa5, fa5, fa4
.l553_2:
    fmvh.x.d a1, fa5
    slli a1, a1, 1
    srli a1, a1, 21
    li a2, -1077
    bnez a0, .l553_4
    li a2, -1023
.l553_4:
    add a0, a1, a2
    ret
.l553_1:
    addi a0, a0, -1
    ret
    .section .rodata
    .balign 8
.l553_3:
    .quad 0x4350000000000000
    .balign 4

logb:
    fcvt.d.w fa5, zero
    feq.d a0, fa0, fa5
    fli.d fa4, inf
    beqz a0, .l554_0
    fneg.d fa0, fa4
    ret
.l554_0:
    fabs.d fa5, fa0
    flt.d a0, fa5, fa4
    beqz a0, .l554_1
    fli.d fa4, min
    flt.d a0, fa5, fa4
    beqz a0, .l554_2
    lui a1, %hi(.l554_3)
    fld fa5, %lo(.l554_3)(a1)
    fmul.d fa0, fa0, fa5
.l554_2:
    fmvh.x.d a1, fa0
    slli a1, a1, 1
    srli a1, a1, 21
    li a2, -1077
    bnez a0, .l554_4
    li a2, -1023
.l554_4:
    add a1, a1, a2
    fcvt.d.w fa0, a1
    ret
.l554_1:
    fmul.d fa0, fa0, fa0
    ret
    .section .rodata
    .balign 8
.l554_3:
    .quad 0x4350000000000000
    .balign 4

logb.ilp32:
    fmvp.d.x fa5, a0, a1
    fcvt.d.w fa4, zero
    feq.d a0, fa5, fa4
    fli.d fa3, inf
    beqz a0, .l555_0
    fneg.d fa5, fa3
    j .l555_1
.l555_0:
    fabs.d fa4, fa5
    flt.d a0, fa4, fa3
    beqz a0, .l555_2
    fli.d fa3, min
    flt.d a0, fa4, fa3
    beqz a0, .l555_3
    lui a1, %hi(.l555_4)
    fld fa4, %lo(.l555_4)(a1)
    fmul.d fa5, fa5, fa4
.l555_3:
    fmvh.x.d a1, fa5
    slli a1, a1, 1
    srli a1, a1, 21
    li a2, -1077
    bnez a0, .l555_5
    li a2, -1023
.l555_5:
    add a1, a1, a2
    fcvt.d.w fa5, a1
    j .l555_1
.l555_2:
    fmul.d fa5, fa5, fa5
.l555_1:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
    .section .rodata
    .balign 8
.l555_4:
    .quad 0x4350000000000000
    .balign 4

logbf:
    fmv.w.x fa5, zero
    feq.s a0, fa0, fa5
    fli.d fa4, inf
    beqz a0, .l556_0
    fneg.d fa5, fa4
    j .l556_1
.l556_0:
    fcvt.d.s fa5, fa0
    fabs.d fa3, fa5
    flt.d a0, fa3, fa4
    beqz a0, .l556_2
    fli.d fa4, min
    flt.d a0, fa3, fa4
    beqz a0, .l556_3
    lui a1, %hi(.l556_4)
    fld fa4, %lo(.l556_4)(a1)
    fmul.d fa5, fa5, fa4
.l556_3:
    fmvh.x.d a1, fa5
    slli a1, a1, 1
    srli a1, a1, 21
    li a2, -1077
    bnez a0, .l556_5
    li a2, -1023
.l556_5:
    add a1, a1, a2
    fcvt.d.w fa5, a1
    j .l556_1
.l556_2:
    fmul.d fa5, fa5, fa5
.l556_1:
    fcvt.s.d fa0, fa5
    ret
    .section .rodata
    .balign 8
.l556_4:
    .quad 0x4350000000000000
    .balign 4

logbf.ilp32:
    fmv.w.x fa5, a0
    fmv.w.x fa4, zero
    feq.s a0, fa5, fa4
    fli.d fa4, inf
    beqz a0, .l557_0
    fneg.d fa5, fa4
    j .l557_1
.l557_0:
    fcvt.d.s fa5, fa5
    fabs.d fa3, fa5
    flt.d a0, fa3, fa4
    beqz a0, .l557_2
    fli.d fa4, min
    flt.d a0, fa3, fa4
    beqz a0, .l557_3
    lui a1, %hi(.l557_4)
    fld fa4, %lo(.l557_4)(a1)
    fmul.d fa5, fa5, fa4
.l557_3:
    fmvh.x.d a1, fa5
    slli a1, a1, 1
    srli a1, a1, 21
    li a2, -1077
    bnez a0, .l557_5
    li a2, -1023
.l557_5:
    add a1, a1, a2
    fcvt.d.w fa5, a1
    j .l557_1
.l557_2:
    fmul.d fa5, fa5, fa5
.l557_1:
    fcvt.s.d fa5, fa5
    fmv.x.w a0, fa5
    ret
    .section .rodata
    .balign 8
.l557_4:
    .quad 0x4350000000000000
    .balign 4

modf:
    lui a1, %hi(.l558_0)
    fld fa4, %lo(.l558_0)(a1)
    fabs.d fa5, fa0
    flt.d a1, fa5, fa4
    bnez a1, .l558_1
    fmv.d fa4, fa0
    j .l558_2
.l558_1:
    fround.d fa4, fa0, rtz
.l558_2:
    feq.d a1, fa0, fa0
    fsd fa4, 0(a0)
    beqz a1, .l558_3
    fli.d fa3, inf
    feq.d a0, fa5, fa3
    beqz a0, .l558_4
    fcvt.d.w fa5, zero
    fsgnj.d fa0, fa5, fa0
    ret
.l558_4:
    fsub.d fa5, fa0, fa4
    fsgnj.d fa0, fa5, fa0
.l558_3:
    ret
    .section .rodata
    .balign 8
.l558_0:
    .quad 0x4330000000000000
    .balign 4

modf.ilp32:
    lui a3, %hi(.l559_0)
    fld fa3, %lo(.l559_0)(a3)
    fmvp.d.x fa5, a0, a1
    fabs.d fa4, fa5
    flt.d a0, fa4, fa3
    bnez a0, .l559_1
    fmv.d fa3, fa5
    j .l559_2
.l559_1:
    fround.d fa3, fa5, rtz
.l559_2:
    feq.d a0, fa5, fa5
    fsd fa3, 0(a2)
    beqz a0, .l559_3
    fli.d fa2, inf
    feq.d a0, fa4, fa2
    beqz a0, .l559_4
    fcvt.d.w fa4, zero
    j .l559_5
.l559_4:
    fsub.d fa4, fa5, fa3
.l559_5:
    fsgnj.d fa5, fa4, fa5
.l559_3:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
    .section .rodata
    .balign 8
.l559_0:
    .quad 0x4330000000000000
    .balign 4

modff:
    lui a1, %hi(.l560_0)
    fld fa4, %lo(.l560_0)(a1)
    fcvt.d.s fa5, fa0
    fabs.d fa3, fa5
    flt.d a1, fa3, fa4
    bnez a1, .l560_1
    fmv.d fa4, fa5
    j .l560_2
.l560_1:
    fround.d fa4, fa5, rtz
.l560_2:
    feq.s a1, fa0, fa0
    beqz a1, .l560_3
    fli.d fa2, inf
    feq.d a1, fa3, fa2
    beqz a1, .l560_4
    fcvt.d.w fa3, zero
    j .l560_5
.l560_4:
    fsub.d fa3, fa5, fa4
.l560_5:
    fsgnj.d fa5, fa3, fa5
.l560_3:
    fcvt.s.d fa0, fa5
    fcvt.s.d fa5, fa4
    fsw fa5, 0(a0)
    ret
    .section .rodata
    .balign 8
.l560_0:
    .quad 0x4330000000000000
    .balign 4

modff.ilp32:
    lui a2, %hi(.l561_0)
    fld fa4, %lo(.l561_0)(a2)
    fmv.w.x fa2, a0
    fcvt.d.s fa5, fa2
    fabs.d fa3, fa5
    flt.d a0, fa3, fa4
    bnez a0, .l561_1
    fmv.d fa4, fa5
    j .l561_2
.l561_1:
    fround.d fa4, fa5, rtz
.l561_2:
    feq.s a0, fa2, fa2
    beqz a0, .l561_3
    fli.d fa2, inf
    feq.d a0, fa3, fa2
    beqz a0, .l561_4
    fcvt.d.w fa3, zero
    j .l561_5
.l561_4:
    fsub.d fa3, fa5, fa4
.l561_5:
    fsgnj.d fa5, fa3, fa5
.l561_3:
    fcvt.s.d fa5, fa5
    fcvt.s.d fa4, fa4
    fmv.x.w a0, fa5
    fsw fa4, 0(a1)
    ret
    .section .rodata
    .balign 8
.l561_0:
    .quad 0x4330000000000000
    .balign 4

copysign:
    fsgnj.d fa0, fa0, fa1
    ret

copysign.ilp32:
    fmvp.d.x fa5, a2, a3
    fmvp.d.x fa4, a0, a1
    fsgnj.d fa5, fa4, fa5
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret

copysignf:
    fsgnj.s fa0, fa0, fa1
    ret

copysignf.ilp32:
    fmv.w.x fa5, a1
    fmv.w.x fa4, a0
    fsgnj.s fa5, fa4, fa5
    fmv.x.w a0, fa5
    ret

fdim:
    fmv.d fa5, fa0
    feq.d a0, fa1, fa1
    feq.d a1, fa0, fa0
    and a0, a1, a0
    fcvt.d.w fa0, zero
    beqz a0, .l566_0
    flt.d a0, fa1, fa5
    beqz a0, .l566_1
    fsub.d fa0, fa5, fa1
.l566_1:
    ret
.l566_0:
    fadd.d fa0, fa5, fa1
    ret

fdim.ilp32:
    fmvp.d.x fa4, a0, a1
    fmvp.d.x fa3, a2, a3
    feq.d a0, fa3, fa3
    feq.d a1, fa4, fa4
    and a0, a1, a0
    fcvt.d.w fa5, zero
    beqz a0, .l567_0
    flt.d a0, fa3, fa4
    beqz a0, .l567_1
    fsub.d fa5, fa4, fa3
    j .l567_1
.l567_0:
    fadd.d fa5, fa4, fa3
.l567_1:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret

fdimf:
    feq.s a0, fa1, fa1
    feq.s a1, fa0, fa0
    and a0, a1, a0
    beqz a0, .l568_0
    flt.s a0, fa1, fa0
    bnez a0, .l568_1
    fmv.w.x fa0, zero
    ret
.l568_0:
    fadd.s fa0, fa0, fa1
    ret
.l568_1:
    fsub.s fa0, fa0, fa1
    ret

fdimf.ilp32:
    fmv.w.x fa5, a0
    fmv.w.x fa4, a1
    feq.s a0, fa4, fa4
    feq.s a1, fa5, fa5
    and a0, a1, a0
    beqz a0, .l569_0
    flt.s a0, fa4, fa5
    bnez a0, .l569_1
    fmv.w.x fa5, zero
    j .l569_2
.l569_0:
    fadd.s fa5, fa5, fa4
    j .l569_2
.l569_1:
    fsub.s fa5, fa5, fa4
.l569_2:
    fmv.x.w a0, fa5
    ret

nextafter:
    feq.d a0, fa1, fa1
    feq.d a1, fa0, fa0
    and a0, a1, a0
    beqz a0, .l570_0
    feq.d a0, fa0, fa1
    beqz a0, .l570_1
.l570_2:
    fmv.d fa0, fa1
    ret
.l570_1:
    fcvt.d.w fa5, zero
    feq.d a0, fa0, fa5
    beqz a0, .l570_3
    lui a0, %hi(.l570_4)
    fld fa5, %lo(.l570_4)(a0)
    fsgnj.d fa0, fa5, fa1
    ret
.l570_3:
    fmvh.x.d a0, fa0
    fmv.x.w a1, fa0
    flt.d a2, fa0, fa1
    fcvt.d.w fa5, zero
    flt.d a3, fa5, fa0
    xor a2, a3, a2
    snez a3, a2
    neg a2, a2
    ori a2, a2, 1
    add a1, a2, a1
    sltu a2, a1, a2
    sub a0, a0, a3
    add a0, a0, a2
    fmvp.d.x fa1, a1, a0
    j .l570_2
.l570_0:
    fadd.d fa1, fa0, fa1
    j .l570_2
    .section .rodata
    .balign 8
.l570_4:
    .quad 0x0000000000000001
    .balign 4

nextafter.ilp32:
    fmvp.d.x fa4, a0, a1
    fmvp.d.x fa5, a2, a3
    feq.d a0, fa5, fa5
    feq.d a1, fa4, fa4
    and a0, a1, a0
    beqz a0, .l571_0
    feq.d a0, fa4, fa5
    bnez a0, .l571_1
    fcvt.d.w fa3, zero
    feq.d a0, fa4, fa3
    beqz a0, .l571_2
    lui a0, %hi(.l571_3)
    fld fa4, %lo(.l571_3)(a0)
    fsgnj.d fa5, fa4, fa5
    j .l571_1
.l571_2:
    fmvh.x.d a0, fa4
    fmv.x.w a1, fa4
    flt.d a2, fa4, fa5
    fcvt.d.w fa5, zero
    flt.d a3, fa5, fa4
    xor a2, a3, a2
    snez a3, a2
    neg a2, a2
    ori a2, a2, 1
    add a1, a2, a1
    sltu a2, a1, a2
    sub a0, a0, a3
    add a0, a0, a2
    fmvp.d.x fa5, a1, a0
.l571_1:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
.l571_0:
    fadd.d fa5, fa4, fa5
    j .l571_1
    .section .rodata
    .balign 8
.l571_3:
    .quad 0x0000000000000001
    .balign 4

nextafterf:
    feq.s a0, fa1, fa1
    feq.s a1, fa0, fa0
    and a0, a1, a0
    beqz a0, .l572_0
    feq.s a0, fa0, fa1
    beqz a0, .l572_1
.l572_2:
    fmv.s fa0, fa1
    ret
.l572_1:
    fmv.w.x fa5, zero
    feq.s a0, fa0, fa5
    beqz a0, .l572_3
    li a0, 1
    fmv.w.x fa5, a0
    fsgnj.s fa0, fa5, fa1
    ret
.l572_3:
    fmv.x.w a0, fa0
    flt.s a1, fa0, fa1
    flt.s a2, fa5, fa0
    xor a1, a2, a1
    neg a1, a1
    ori a1, a1, 1
    add a0, a1, a0
    fmv.w.x fa1, a0
    j .l572_2
.l572_0:
    fadd.s fa1, fa0, fa1
    j .l572_2

nextafterf.ilp32:
    fmv.w.x fa4, a0
    fmv.w.x fa5, a1
    feq.s a0, fa5, fa5
    feq.s a1, fa4, fa4
    and a0, a1, a0
    beqz a0, .l573_0
    feq.s a0, fa4, fa5
    beqz a0, .l573_1
.l573_2:
    fmv.x.w a0, fa5
    ret
.l573_1:
    fmv.w.x fa3, zero
    feq.s a0, fa4, fa3
    beqz a0, .l573_3
    fmv.x.w a0, fa5
    lui a1, 524288
    and a0, a0, a1
    addi a0, a0, 1
    ret
.l573_3:
    fmv.x.w a0, fa4
    flt.s a1, fa4, fa5
    flt.s a2, fa3, fa4
    xor a1, a2, a1
    neg a1, a1
    ori a1, a1, 1
    add a0, a1, a0
    fmv.w.x fa5, a0
    j .l573_2
.l573_0:
    fadd.s fa5, fa4, fa5
    j .l573_2

round:
    lui a0, %hi(.l574_0)
    fld fa5, %lo(.l574_0)(a0)
    fabs.d fa4, fa0
    flt.d a0, fa4, fa5
    beqz a0, .l574_1
    fround.d fa5, fa0, rtz
    fsub.d fa4, fa0, fa5
    fabs.d fa4, fa4
    fli.d fa3, 0.5
    fle.d a0, fa3, fa4
    fcvt.d.w fa4, zero
    beqz a0, .l574_2
    fli.d fa4, 1.0
    fsgnj.d fa4, fa4, fa0
    j .l574_3
.l574_2:
    fneg.d fa4, fa4
.l574_3:
    fadd.d fa5, fa5, fa4
    fsgnj.d fa0, fa5, fa0
.l574_1:
    ret
    .section .rodata
    .balign 8
.l574_0:
    .quad 0x4330000000000000
    .balign 4

round.ilp32:
    lui a2, %hi(.l575_0)
    fld fa4, %lo(.l575_0)(a2)
    fmvp.d.x fa5, a0, a1
    fabs.d fa3, fa5
    flt.d a0, fa3, fa4
    beqz a0, .l575_1
    fround.d fa4, fa5, rtz
    fsub.d fa3, fa5, fa4
    fabs.d fa3, fa3
    fli.d fa2, 0.5
    fle.d a0, fa2, fa3
    fcvt.d.w fa3, zero
    beqz a0, .l575_2
    fli.d fa3, 1.0
    fsgnj.d fa3, fa3, fa5
    j .l575_3
.l575_2:
    fneg.d fa3, fa3
.l575_3:
    fadd.d fa4, fa4, fa3
    fsgnj.d fa5, fa4, fa5
.l575_1:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
    .section .rodata
    .balign 8
.l575_0:
    .quad 0x4330000000000000
    .balign 4

roundf:
    lui a0, %hi(.l576_0)
    fld fa4, %lo(.l576_0)(a0)
    fcvt.d.s fa5, fa0
    fabs.d fa3, fa5
    flt.d a0, fa3, fa4
    beqz a0, .l576_1
    fround.d fa4, fa5, rtz
    fsub.d fa3, fa5, fa4
    fabs.d fa3, fa3
    fli.d fa2, 0.5
    fle.d a0, fa2, fa3
    fcvt.d.w fa3, zero
    beqz a0, .l576_2
    fli.d fa3, 1.0
    fsgnj.d fa3, fa3, fa5
    j .l576_3
.l576_2:
    fneg.d fa3, fa3
.l576_3:
    fadd.d fa4, fa4, fa3
    fcvt.s.d fa4, fa4
    fcvt.s.d fa5, fa5
    fsgnj.s fa0, fa4, fa5
.l576_1:
    ret
    .section .rodata
    .balign 8
.l576_0:
    .quad 0x4330000000000000
    .balign 4

roundf.ilp32:
    lui a1, %hi(.l577_0)
    fld fa3, %lo(.l577_0)(a1)
    fmv.w.x fa4, a0
    fcvt.d.s fa5, fa4
    fabs.d fa2, fa5
    flt.d a0, fa2, fa3
    beqz a0, .l577_1
    fround.d fa4, fa5, rtz
    fsub.d fa3, fa5, fa4
    fabs.d fa3, fa3
    fli.d fa2, 0.5
    fle.d a0, fa2, fa3
    fcvt.d.w fa3, zero
    beqz a0, .l577_2
    fli.d fa3, 1.0
    fsgnj.d fa3, fa3, fa5
    j .l577_3
.l577_2:
    fneg.d fa3, fa3
.l577_3:
    fadd.d fa4, fa4, fa3
    fcvt.s.d fa4, fa4
    fcvt.s.d fa5, fa5
    fsgnj.s fa4, fa4, fa5
.l577_1:
    fmv.x.w a0, fa4
    ret
    .section .rodata
    .balign 8
.l577_0:
    .quad 0x4330000000000000
    .balign 4

roundeven:
    lui a0, %hi(.l578_0)
    fld fa5, %lo(.l578_0)(a0)
    fabs.d fa4, fa0
    flt.d a0, fa4, fa5
    beqz a0, .l578_1
    fround.d fa5, fa0, rtz
    fsub.d fa4, fa0, fa5
    fabs.d fa3, fa4
    fli.d fa4, 0.5
    flt.d a0, fa4, fa3
    bnez a0, .l578_2
    feq.d a0, fa3, fa4
    beqz a0, .l578_3
    fmul.d fa4, fa5, fa4
    fround.d fa3, fa4, rtz
    feq.d a0, fa3, fa4
    bnez a0, .l578_3
.l578_2:
    fli.d fa4, 1.0
    fsgnj.d fa4, fa4, fa0
    fadd.d fa5, fa5, fa4
.l578_3:
    fsgnj.d fa0, fa5, fa0
.l578_1:
    ret
    .section .rodata
    .balign 8
.l578_0:
    .quad 0x4330000000000000
    .balign 4

roundeven.ilp32:
    lui a2, %hi(.l579_0)
    fld fa4, %lo(.l579_0)(a2)
    fmvp.d.x fa5, a0, a1
    fabs.d fa3, fa5
    flt.d a0, fa3, fa4
    beqz a0, .l579_1
    fround.d fa4, fa5, rtz
    fsub.d fa3, fa5, fa4
    fabs.d fa2, fa3
    fli.d fa3, 0.5
    flt.d a0, fa3, fa2
    bnez a0, .l579_2
    feq.d a0, fa2, fa3
    beqz a0, .l579_3
    fmul.d fa3, fa4, fa3
    fround.d fa2, fa3, rtz
    feq.d a0, fa2, fa3
    bnez a0, .l579_3
.l579_2:
    fli.d fa3, 1.0
    fsgnj.d fa3, fa3, fa5
    fadd.d fa4, fa4, fa3
.l579_3:
    fsgnj.d fa5, fa4, fa5
.l579_1:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
    .section .rodata
    .balign 8
.l579_0:
    .quad 0x4330000000000000
    .balign 4

roundevenf:
    addi sp, sp, -16
    sw ra, 12(sp)
    fcvt.d.s fa0, fa0
    call roundeven
    fcvt.s.d fa0, fa0
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

roundevenf.ilp32:
    addi sp, sp, -16
    sw ra, 12(sp)
    fmv.w.x fa5, a0
    fcvt.d.s fa5, fa5
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    call roundeven
    fmvp.d.x fa5, a0, a1
    fcvt.s.d fa5, fa5
    fmv.x.w a0, fa5
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

nearbyint:
    tail rint

floorf:
    addi sp, sp, -16
    sw ra, 12(sp)
    fcvt.d.s fa0, fa0
    call floor
    fcvt.s.d fa0, fa0
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

floorf.ilp32:
    addi sp, sp, -16
    sw ra, 12(sp)
    fmv.w.x fa5, a0
    fcvt.d.s fa5, fa5
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    call floor
    fmvp.d.x fa5, a0, a1
    fcvt.s.d fa5, fa5
    fmv.x.w a0, fa5
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

ceilf:
    addi sp, sp, -16
    sw ra, 12(sp)
    fcvt.d.s fa0, fa0
    call ceil
    fcvt.s.d fa0, fa0
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

ceilf.ilp32:
    addi sp, sp, -16
    sw ra, 12(sp)
    fmv.w.x fa5, a0
    fcvt.d.s fa5, fa5
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    call ceil
    fmvp.d.x fa5, a0, a1
    fcvt.s.d fa5, fa5
    fmv.x.w a0, fa5
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

truncf:
    addi sp, sp, -16
    sw ra, 12(sp)
    fcvt.d.s fa0, fa0
    call trunc
    fcvt.s.d fa0, fa0
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

truncf.ilp32:
    addi sp, sp, -16
    sw ra, 12(sp)
    fmv.w.x fa5, a0
    fcvt.d.s fa5, fa5
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    call trunc
    fmvp.d.x fa5, a0, a1
    fcvt.s.d fa5, fa5
    fmv.x.w a0, fa5
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

rintf:
    addi sp, sp, -16
    sw ra, 12(sp)
    fcvt.d.s fa0, fa0
    call rint
    fcvt.s.d fa0, fa0
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

rintf.ilp32:
    addi sp, sp, -16
    sw ra, 12(sp)
    fmv.w.x fa5, a0
    fcvt.d.s fa5, fa5
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    call rint
    fmvp.d.x fa5, a0, a1
    fcvt.s.d fa5, fa5
    fmv.x.w a0, fa5
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

nearbyintf:
    addi sp, sp, -16
    sw ra, 12(sp)
    fcvt.d.s fa0, fa0
    call rint
    fcvt.s.d fa0, fa0
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

nearbyintf.ilp32:
    addi sp, sp, -16
    sw ra, 12(sp)
    fmv.w.x fa5, a0
    fcvt.d.s fa5, fa5
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    call rint
    fmvp.d.x fa5, a0, a1
    fcvt.s.d fa5, fa5
    fmv.x.w a0, fa5
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

lround:
    lui a0, %hi(.l593_0)
    fld fa5, %lo(.l593_0)(a0)
    fabs.d fa4, fa0
    flt.d a0, fa4, fa5
    beqz a0, .l593_1
    fround.d fa5, fa0, rtz
    fsub.d fa4, fa0, fa5
    fabs.d fa4, fa4
    fli.d fa3, 0.5
    fle.d a0, fa3, fa4
    fcvt.d.w fa4, zero
    beqz a0, .l593_2
    fli.d fa4, 1.0
    fsgnj.d fa4, fa4, fa0
    j .l593_3
.l593_2:
    fneg.d fa4, fa4
.l593_3:
    fadd.d fa5, fa5, fa4
    fsgnj.d fa0, fa5, fa0
.l593_1:
    fcvt.w.d a0, fa0, rtz
    ret
    .section .rodata
    .balign 8
.l593_0:
    .quad 0x4330000000000000
    .balign 4

lround.ilp32:
    lui a2, %hi(.l594_0)
    fld fa4, %lo(.l594_0)(a2)
    fmvp.d.x fa5, a0, a1
    fabs.d fa3, fa5
    flt.d a0, fa3, fa4
    beqz a0, .l594_1
    fround.d fa4, fa5, rtz
    fsub.d fa3, fa5, fa4
    fabs.d fa3, fa3
    fli.d fa2, 0.5
    fle.d a0, fa2, fa3
    fcvt.d.w fa3, zero
    beqz a0, .l594_2
    fli.d fa3, 1.0
    fsgnj.d fa3, fa3, fa5
    j .l594_3
.l594_2:
    fneg.d fa3, fa3
.l594_3:
    fadd.d fa4, fa4, fa3
    fsgnj.d fa5, fa4, fa5
.l594_1:
    fcvt.w.d a0, fa5, rtz
    ret
    .section .rodata
    .balign 8
.l594_0:
    .quad 0x4330000000000000
    .balign 4

lroundf:
    lui a0, %hi(.l595_0)
    fld fa4, %lo(.l595_0)(a0)
    fcvt.d.s fa5, fa0
    fabs.d fa3, fa5
    flt.d a0, fa3, fa4
    beqz a0, .l595_1
    fround.d fa4, fa5, rtz
    fsub.d fa3, fa5, fa4
    fabs.d fa3, fa3
    fli.d fa2, 0.5
    fle.d a0, fa2, fa3
    fcvt.d.w fa3, zero
    beqz a0, .l595_2
    fli.d fa3, 1.0
    fsgnj.d fa3, fa3, fa5
    j .l595_3
.l595_2:
    fneg.d fa3, fa3
.l595_3:
    fadd.d fa4, fa4, fa3
    fsgnj.d fa5, fa4, fa5
.l595_1:
    fcvt.w.d a0, fa5, rtz
    ret
    .section .rodata
    .balign 8
.l595_0:
    .quad 0x4330000000000000
    .balign 4

lroundf.ilp32:
    lui a1, %hi(.l596_0)
    fld fa4, %lo(.l596_0)(a1)
    fmv.w.x fa5, a0
    fcvt.d.s fa5, fa5
    fabs.d fa3, fa5
    flt.d a0, fa3, fa4
    beqz a0, .l596_1
    fround.d fa4, fa5, rtz
    fsub.d fa3, fa5, fa4
    fabs.d fa3, fa3
    fli.d fa2, 0.5
    fle.d a0, fa2, fa3
    fcvt.d.w fa3, zero
    beqz a0, .l596_2
    fli.d fa3, 1.0
    fsgnj.d fa3, fa3, fa5
    j .l596_3
.l596_2:
    fneg.d fa3, fa3
.l596_3:
    fadd.d fa4, fa4, fa3
    fsgnj.d fa5, fa4, fa5
.l596_1:
    fcvt.w.d a0, fa5, rtz
    ret
    .section .rodata
    .balign 8
.l596_0:
    .quad 0x4330000000000000
    .balign 4

llround:
    lui a0, %hi(.l597_0)
    fld fa5, %lo(.l597_0)(a0)
    fabs.d fa4, fa0
    flt.d a0, fa4, fa5
    beqz a0, .l597_1
    fround.d fa5, fa0, rtz
    fsub.d fa4, fa0, fa5
    fabs.d fa4, fa4
    fli.d fa3, 0.5
    fle.d a0, fa3, fa4
    fcvt.d.w fa4, zero
    beqz a0, .l597_2
    fli.d fa4, 1.0
    fsgnj.d fa4, fa4, fa0
    j .l597_3
.l597_2:
    fneg.d fa4, fa4
.l597_3:
    fadd.d fa5, fa5, fa4
    fsgnj.d fa0, fa5, fa0
.l597_1:
    addi sp, sp, -16
    sw ra, 12(sp)
    call __fixdfdi
    lw ra, 12(sp)
    addi sp, sp, 16
    ret
    .section .rodata
    .balign 8
.l597_0:
    .quad 0x4330000000000000
    .balign 4

llround.ilp32:
    lui a2, %hi(.l598_0)
    fld fa4, %lo(.l598_0)(a2)
    fmvp.d.x fa5, a0, a1
    fabs.d fa3, fa5
    flt.d a0, fa3, fa4
    beqz a0, .l598_1
    fround.d fa4, fa5, rtz
    fsub.d fa3, fa5, fa4
    fabs.d fa3, fa3
    fli.d fa2, 0.5
    fle.d a0, fa2, fa3
    fcvt.d.w fa3, zero
    beqz a0, .l598_2
    fli.d fa3, 1.0
    fsgnj.d fa3, fa3, fa5
    j .l598_3
.l598_2:
    fneg.d fa3, fa3
.l598_3:
    fadd.d fa4, fa4, fa3
    fsgnj.d fa5, fa4, fa5
.l598_1:
    addi sp, sp, -16
    sw ra, 12(sp)
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    call __fixdfdi
    lw ra, 12(sp)
    addi sp, sp, 16
    ret
    .section .rodata
    .balign 8
.l598_0:
    .quad 0x4330000000000000
    .balign 4

llroundf:
    lui a0, %hi(.l599_0)
    fld fa5, %lo(.l599_0)(a0)
    fcvt.d.s fa0, fa0
    fabs.d fa4, fa0
    flt.d a0, fa4, fa5
    beqz a0, .l599_1
    fround.d fa5, fa0, rtz
    fsub.d fa4, fa0, fa5
    fabs.d fa4, fa4
    fli.d fa3, 0.5
    fle.d a0, fa3, fa4
    fcvt.d.w fa4, zero
    beqz a0, .l599_2
    fli.d fa4, 1.0
    fsgnj.d fa4, fa4, fa0
    j .l599_3
.l599_2:
    fneg.d fa4, fa4
.l599_3:
    fadd.d fa5, fa5, fa4
    fsgnj.d fa0, fa5, fa0
.l599_1:
    addi sp, sp, -16
    sw ra, 12(sp)
    call __fixdfdi
    lw ra, 12(sp)
    addi sp, sp, 16
    ret
    .section .rodata
    .balign 8
.l599_0:
    .quad 0x4330000000000000
    .balign 4

llroundf.ilp32:
    lui a1, %hi(.l600_0)
    fld fa4, %lo(.l600_0)(a1)
    fmv.w.x fa5, a0
    fcvt.d.s fa5, fa5
    fabs.d fa3, fa5
    flt.d a0, fa3, fa4
    beqz a0, .l600_1
    fround.d fa4, fa5, rtz
    fsub.d fa3, fa5, fa4
    fabs.d fa3, fa3
    fli.d fa2, 0.5
    fle.d a0, fa2, fa3
    fcvt.d.w fa3, zero
    beqz a0, .l600_2
    fli.d fa3, 1.0
    fsgnj.d fa3, fa3, fa5
    j .l600_3
.l600_2:
    fneg.d fa3, fa3
.l600_3:
    fadd.d fa4, fa4, fa3
    fsgnj.d fa5, fa4, fa5
.l600_1:
    addi sp, sp, -16
    sw ra, 12(sp)
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    call __fixdfdi
    lw ra, 12(sp)
    addi sp, sp, 16
    ret
    .section .rodata
    .balign 8
.l600_0:
    .quad 0x4330000000000000
    .balign 4

lrintf:
    addi sp, sp, -16
    sw ra, 12(sp)
    fcvt.d.s fa0, fa0
    call rint
    fcvt.w.d a0, fa0, rtz
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

lrintf.ilp32:
    addi sp, sp, -16
    sw ra, 12(sp)
    fmv.w.x fa5, a0
    fcvt.d.s fa5, fa5
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    call rint
    fmvp.d.x fa5, a0, a1
    fcvt.w.d a0, fa5, rtz
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

llrint:
    addi sp, sp, -16
    sw ra, 12(sp)
    call rint
    call __fixdfdi
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

llrintf:
    addi sp, sp, -16
    sw ra, 12(sp)
    fcvt.d.s fa0, fa0
    call rint
    call __fixdfdi
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

llrintf.ilp32:
    addi sp, sp, -16
    sw ra, 12(sp)
    fmv.w.x fa5, a0
    fcvt.d.s fa5, fa5
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    call rint
    call __fixdfdi
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

__powidf2:
    fmv.d fa5, fa0
    srai a1, a0, 31
    xor a2, a0, a1
    sub a1, a2, a1
    andi a2, a1, 1
    fli.d fa0, 1.0
    beqz a2, .l608_0
    fmv.d fa0, fa5
.l608_0:
    li a2, 2
    bltu a1, a2, .l608_1
    li a2, 3
.l608_2:
    mv a3, a1
    fmul.d fa5, fa5, fa5
    andi a1, a1, 2
    fli.d fa4, 1.0
    beqz a1, .l608_3
    fmv.d fa4, fa5
.l608_3:
    srli a1, a3, 1
    fmul.d fa0, fa0, fa4
    bltu a2, a3, .l608_2
.l608_1:
    bgez a0, .l608_4
    fli.d fa5, 1.0
    fdiv.d fa0, fa5, fa0
.l608_4:
    ret

__powidf2.ilp32:
    fmvp.d.x fa4, a0, a1
    srai a0, a2, 31
    xor a1, a2, a0
    sub a0, a1, a0
    andi a1, a0, 1
    fli.d fa5, 1.0
    beqz a1, .l609_0
    fmv.d fa5, fa4
.l609_0:
    li a1, 2
    bltu a0, a1, .l609_1
    li a1, 3
.l609_2:
    mv a3, a0
    fmul.d fa4, fa4, fa4
    andi a0, a0, 2
    fli.d fa3, 1.0
    beqz a0, .l609_3
    fmv.d fa3, fa4
.l609_3:
    srli a0, a3, 1
    fmul.d fa5, fa5, fa3
    bltu a1, a3, .l609_2
.l609_1:
    bgez a2, .l609_4
    fli.d fa4, 1.0
    fdiv.d fa5, fa4, fa5
.l609_4:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret

__powisf2:
    fmv.s fa5, fa0
    srai a1, a0, 31
    xor a2, a0, a1
    sub a1, a2, a1
    andi a2, a1, 1
    fli.s fa0, 1.0
    beqz a2, .l610_0
    fmv.s fa0, fa5
.l610_0:
    li a2, 2
    bltu a1, a2, .l610_1
    li a2, 3
.l610_2:
    mv a3, a1
    fmul.s fa5, fa5, fa5
    andi a1, a1, 2
    fli.s fa4, 1.0
    beqz a1, .l610_3
    fmv.s fa4, fa5
.l610_3:
    srli a1, a3, 1
    fmul.s fa0, fa0, fa4
    bltu a2, a3, .l610_2
.l610_1:
    bgez a0, .l610_4
    fli.s fa5, 1.0
    fdiv.s fa0, fa5, fa0
.l610_4:
    ret

__powisf2.ilp32:
    fmv.w.x fa4, a0
    srai a0, a1, 31
    xor a2, a1, a0
    sub a0, a2, a0
    andi a2, a0, 1
    fli.s fa5, 1.0
    beqz a2, .l611_0
    fmv.s fa5, fa4
.l611_0:
    li a2, 2
    bltu a0, a2, .l611_1
    li a2, 3
.l611_2:
    mv a3, a0
    fmul.s fa4, fa4, fa4
    andi a0, a0, 2
    fli.s fa3, 1.0
    beqz a0, .l611_3
    fmv.s fa3, fa4
.l611_3:
    srli a0, a3, 1
    fmul.s fa5, fa5, fa3
    bltu a2, a3, .l611_2
.l611_1:
    bgez a1, .l611_4
    fli.s fa4, 1.0
    fdiv.s fa5, fa4, fa5
.l611_4:
    fmv.x.w a0, fa5
    ret

__lasm_erfc:
    addi sp, sp, -32
    sw ra, 28(sp)
    fsd fs0, 16(sp)
    fsd fs1, 8(sp)
    fsd fs2, 0(sp)
    lui a0, %hi(.l612_0)
    fld fa5, %lo(.l612_0)(a0)
    fmul.d fa4, fa0, fa0
    fmul.d fa5, fa0, fa5
    fsub.d fa3, fa5, fa0
    fsub.d fa5, fa5, fa3
    fsub.d fa2, fa0, fa5
    fmul.d fa3, fa5, fa5
    fsub.d fa3, fa3, fa4
    fmul.d fa5, fa5, fa2
    fadd.d fa3, fa3, fa5
    fmul.d fa1, fa2, fa2
    lui a0, %hi(__lasm_erfc_steps+88)
    addi a0, a0, %lo(__lasm_erfc_steps+88)
    fcvt.d.w fa2, zero
    li a1, 12
    fli.d ft0, 0.25
.l612_1:
    fld ft1, 0(a0)
    mul a2, a1, a1
    fcvt.d.w ft2, a2
    fmul.d ft2, ft2, ft0
    fadd.d ft2, fa4, ft2
    fdiv.d ft1, ft1, ft2
    fadd.d fa2, fa2, ft1
    addi a1, a1, -1
    addi a0, a0, -8
    bnez a1, .l612_1
    fadd.d fa5, fa5, fa3
    fadd.d fa3, fa1, fa5
    lui a0, %hi(.l612_0)
    fld fa5, %lo(.l612_0)(a0)
    fli.d fa1, 1.0
    fdiv.d ft0, fa1, fa4
    fmul.d ft1, fa4, ft0
    fmul.d ft2, ft0, fa5
    fmul.d ft3, fa4, fa5
    fsub.d ft4, ft2, ft0
    fsub.d ft2, ft2, ft4
    fsub.d ft4, ft3, fa4
    fsub.d ft3, ft3, ft4
    fsub.d ft4, ft0, ft2
    fsub.d ft5, fa4, ft3
    fmul.d ft6, ft3, ft2
    fsub.d ft6, ft6, ft1
    fmul.d ft2, ft2, ft5
    fadd.d ft2, ft2, ft6
    fmul.d ft3, ft3, ft4
    fadd.d ft2, ft3, ft2
    fmul.d ft3, ft5, ft4
    fadd.d ft2, ft3, ft2
    fsub.d fa1, fa1, ft1
    fsub.d fa1, fa1, ft2
    fmul.d ft1, ft0, fa3
    fsub.d fa1, fa1, ft1
    fdiv.d fa1, fa1, fa4
    fadd.d ft1, ft0, fa1
    fsub.d ft0, ft0, ft1
    fadd.d fa1, fa1, ft0
    fadd.d fa2, fa2, fa2
    fadd.d ft0, ft1, fa2
    fsub.d ft2, ft0, ft1
    fsub.d ft3, ft2, ft0
    fadd.d ft1, ft1, ft3
    fsub.d fa2, fa2, ft2
    fadd.d fa2, fa2, ft1
    fadd.d fa2, fa1, fa2
    fadd.d fa1, ft0, fa2
    fsub.d ft0, ft0, fa1
    lui a0, %hi(.l612_2)
    fld ft1, %lo(.l612_2)(a0)
    fadd.d ft0, fa2, ft0
    fli.d fa2, 0.5
    fmul.d ft2, fa0, fa2
    fdiv.d ft3, ft2, ft1
    fmul.d ft4, ft3, ft1
    fmul.d ft5, ft3, fa5
    fsub.d ft6, ft5, ft3
    fsub.d ft5, ft5, ft6
    lui a0, %hi(.l612_3)
    fld ft6, %lo(.l612_3)(a0)
    lui a0, %hi(.l612_4)
    fld ft7, %lo(.l612_4)(a0)
    fsub.d fa6, ft3, ft5
    fmul.d fa7, ft5, ft6
    fsub.d fa7, fa7, ft4
    fmul.d ft5, ft5, ft7
    fsub.d ft5, fa7, ft5
    fmul.d ft6, fa6, ft6
    fadd.d ft5, ft6, ft5
    fmul.d ft6, fa6, ft7
    fsub.d ft5, ft5, ft6
    fsub.d ft2, ft2, ft4
    lui a0, %hi(.l612_5)
    fld ft4, %lo(.l612_5)(a0)
    fsub.d ft2, ft2, ft5
    fcvt.d.w ft5, zero
    fadd.d ft2, ft2, ft5
    fmul.d ft4, ft3, ft4
    fadd.d ft2, ft2, ft4
    fdiv.d ft1, ft2, ft1
    fadd.d ft2, ft3, ft1
    fsub.d ft3, ft3, ft2
    fadd.d ft1, ft1, ft3
    fmul.d ft3, ft2, fa1
    fmul.d ft4, fa1, fa5
    fmul.d ft5, ft2, fa5
    fsub.d ft6, ft4, fa1
    fsub.d ft4, ft4, ft6
    fsub.d ft6, ft5, ft2
    fsub.d ft5, ft5, ft6
    fsub.d ft6, fa1, ft4
    fsub.d ft7, ft2, ft5
    fmul.d fa6, ft5, ft4
    fsub.d fa6, fa6, ft3
    fmul.d ft4, ft7, ft4
    fadd.d ft4, ft4, fa6
    fmul.d ft5, ft5, ft6
    fadd.d ft4, ft5, ft4
    fmul.d ft5, ft7, ft6
    fadd.d ft4, ft5, ft4
    fmul.d fa1, ft1, fa1
    fmul.d ft0, ft2, ft0
    fadd.d fa1, fa1, ft0
    fadd.d fa1, fa1, ft4
    lui a0, %hi(.l612_6)
    fld ft1, %lo(.l612_6)(a0)
    fadd.d ft0, ft3, fa1
    fsub.d ft2, ft3, ft0
    fadd.d fa1, fa1, ft2
    fmul.d ft1, fa4, ft1
    fadd.d ft1, ft1, fa2
    fround.d ft2, ft1, rdn
    lui a0, %hi(.l612_7)
    fld ft3, %lo(.l612_7)(a0)
    lui a0, %hi(.l612_8)
    fld ft4, %lo(.l612_8)(a0)
    fcvt.w.d a0, ft1, rdn
    fmul.d ft1, ft2, ft3
    fsub.d fa4, ft1, fa4
    fmul.d ft1, ft2, ft4
    fadd.d ft3, ft1, fa4
    fsub.d ft4, ft3, fa4
    fsub.d ft5, ft3, ft4
    lui a1, %hi(.l612_9)
    fld ft6, %lo(.l612_9)(a1)
    fsub.d fa4, fa4, ft5
    fsub.d ft1, ft1, ft4
    fadd.d fa4, ft1, fa4
    fmul.d ft1, ft2, ft6
    fsub.d fa3, ft1, fa3
    fadd.d fa4, fa3, fa4
    fadd.d fa3, ft3, fa4
    fsub.d ft1, ft3, fa3
    fadd.d fa4, fa4, ft1
    fmul.d ft1, fa3, fa3
    lui a1, %hi(.l612_10)
    fld ft2, %lo(.l612_10)(a1)
    lui a1, %hi(.l612_11)
    fld ft3, %lo(.l612_11)(a1)
    lui a1, %hi(.l612_12)
    fld ft4, %lo(.l612_12)(a1)
    fmul.d ft2, fa3, ft2
    fadd.d ft2, ft2, ft3
    fmul.d ft2, fa3, ft2
    fadd.d ft2, ft2, ft4
    lui a1, %hi(.l612_13)
    fld ft3, %lo(.l612_13)(a1)
    lui a1, %hi(.l612_14)
    fld ft4, %lo(.l612_14)(a1)
    fmul.d ft2, fa3, ft2
    fadd.d ft2, ft2, ft3
    fmul.d ft2, fa3, ft2
    fadd.d ft2, ft2, ft4
    fmul.d ft2, fa3, ft2
    fadd.d fa2, ft2, fa2
    fmul.d fa2, ft1, fa2
    andi a1, a0, 31
    slli a1, a1, 4
    lui a2, %hi(__lasm_exp_table)
    addi a2, a2, %lo(__lasm_exp_table)
    add a1, a2, a1
    fld ft1, 0(a1)
    fld ft2, 8(a1)
    fadd.d fa4, fa4, fa2
    fadd.d fa2, fa3, fa4
    fsub.d fa3, fa3, fa2
    fadd.d fa4, fa4, fa3
    srai a0, a0, 5
    fmul.d fa3, fa2, ft1
    fmul.d ft3, ft1, fa5
    fmul.d ft4, fa2, fa5
    fsub.d ft5, ft3, ft1
    fsub.d ft3, ft3, ft5
    fsub.d ft5, ft4, fa2
    fsub.d ft4, ft4, ft5
    fsub.d ft5, ft1, ft3
    fsub.d ft6, fa2, ft4
    fmul.d ft7, ft4, ft3
    fsub.d ft7, ft7, fa3
    fmul.d ft3, ft6, ft3
    fadd.d ft3, ft3, ft7
    fmul.d ft4, ft4, ft5
    fadd.d ft3, ft4, ft3
    fmul.d ft4, ft6, ft5
    fadd.d ft3, ft4, ft3
    fadd.d ft4, ft1, fa3
    fsub.d ft5, ft1, ft4
    fadd.d fa3, fa3, ft5
    fadd.d ft3, ft2, ft3
    fmul.d fa4, fa4, ft1
    fmul.d fa2, fa2, ft2
    fadd.d fa4, fa4, fa2
    fadd.d fa4, fa4, ft3
    fadd.d fa3, fa3, fa4
    fmul.d fa4, ft0, ft4
    fmul.d fa2, ft0, fa5
    fmul.d fa5, ft4, fa5
    fsub.d ft1, fa2, ft0
    fsub.d fa2, fa2, ft1
    fsub.d ft1, fa5, ft4
    fsub.d fa5, fa5, ft1
    fsub.d ft1, ft0, fa2
    fsub.d ft2, ft4, fa5
    fmul.d ft3, fa2, fa5
    fsub.d ft3, ft3, fa4
    fmul.d fa2, fa2, ft2
    fadd.d fa2, ft3, fa2
    fmul.d fa5, ft1, fa5
    fadd.d fa5, fa5, fa2
    fmul.d fa2, ft1, ft2
    fadd.d fa5, fa2, fa5
    fmul.d fa3, ft0, fa3
    lui a1, %hi(.l612_15)
    fld fa2, %lo(.l612_15)(a1)
    fmul.d fa1, fa1, ft4
    fadd.d fa3, fa1, fa3
    fadd.d fa5, fa5, fa3
    flt.d a1, fa2, fa0
    fadd.d fs0, fa4, fa5
    beqz a1, .l612_16
    fmv.d fa0, fs0
    lw ra, 28(sp)
    fld fs0, 16(sp)
    fld fs1, 8(sp)
    fld fs2, 0(sp)
    addi sp, sp, 32
    tail scalbn
.l612_16:
    fsub.d fa4, fa4, fs0
    fadd.d fs1, fa5, fa4
    lui a1, %hi(.l612_17)
    fld fa5, %lo(.l612_17)(a1)
    addi a0, a0, 1023
    slli a0, a0, 20
    fmvp.d.x fs2, zero, a0
    fmul.d fa0, fa0, fa5
    fcvt.d.w fa1, zero
    call __lasm_exp
    fmul.d fa5, fs0, fs2
    fli.d fa4, -1.0
    fadd.d fa4, fa0, fa4
    fli.d fa3, 2.0
    fneg.d fa3, fa3
    fdiv.d fa4, fa3, fa4
    fadd.d fa5, fa5, fa4
    fmul.d fa4, fs1, fs2
    fadd.d fa0, fa4, fa5
    lw ra, 28(sp)
    fld fs0, 16(sp)
    fld fs1, 8(sp)
    fld fs2, 0(sp)
    addi sp, sp, 32
    ret
    .section .rodata
    .balign 8
.l612_0:
    .quad 0x41a0000002000000
.l612_2:
    .quad 0x400921fb54442d18
.l612_3:
    .quad 0x400921fb58000000
.l612_4:
    .quad 0x3e5dde9740000000
.l612_5:
    .quad 0xbca1a62633145c07
.l612_6:
    .quad 0xc0471547652b82fe
.l612_7:
    .quad 0xbf962e42fee00000
.l612_8:
    .quad 0xbd9a39ef35600000
.l612_9:
    .quad 0xbb993c7673007e5f
.l612_10:
    .quad 0x3f2a01a01a01a01a
.l612_11:
    .quad 0x3f56c16c16c16c17
.l612_12:
    .quad 0x3f81111111111111
.l612_13:
    .quad 0x3fa5555555555555
.l612_14:
    .quad 0x3fc5555555555555
.l612_15:
    .quad 0x4018000000000000
.l612_17:
    .quad 0x402921fb54442d18
    .balign 4

__lasm_erfc.ilp32:
    addi sp, sp, -32
    sw ra, 28(sp)
    lui a2, %hi(.l613_0)
    fld fa4, %lo(.l613_0)(a2)
    fmvp.d.x fa5, a0, a1
    fmul.d fa3, fa5, fa5
    fmul.d fa4, fa5, fa4
    fsub.d fa2, fa4, fa5
    fsub.d fa4, fa4, fa2
    fsub.d fa1, fa5, fa4
    fmul.d fa2, fa4, fa4
    fsub.d fa2, fa2, fa3
    fmul.d fa4, fa4, fa1
    fadd.d fa2, fa2, fa4
    fmul.d fa0, fa1, fa1
    lui a0, %hi(__lasm_erfc_steps+88)
    addi a0, a0, %lo(__lasm_erfc_steps+88)
    fcvt.d.w fa1, zero
    li a1, 12
    fli.d ft0, 0.25
.l613_1:
    fld ft1, 0(a0)
    mul a2, a1, a1
    fcvt.d.w ft2, a2
    fmul.d ft2, ft2, ft0
    fadd.d ft2, fa3, ft2
    fdiv.d ft1, ft1, ft2
    fadd.d fa1, fa1, ft1
    addi a1, a1, -1
    addi a0, a0, -8
    bnez a1, .l613_1
    fadd.d fa4, fa4, fa2
    fadd.d fa2, fa0, fa4
    lui a0, %hi(.l613_0)
    fld fa4, %lo(.l613_0)(a0)
    fli.d fa0, 1.0
    fdiv.d ft0, fa0, fa3
    fmul.d ft1, fa3, ft0
    fmul.d ft2, ft0, fa4
    fmul.d ft3, fa3, fa4
    fsub.d ft4, ft2, ft0
    fsub.d ft2, ft2, ft4
    fsub.d ft4, ft3, fa3
    fsub.d ft3, ft3, ft4
    fsub.d ft4, ft0, ft2
    fsub.d ft5, fa3, ft3
    fmul.d ft6, ft3, ft2
    fsub.d ft6, ft6, ft1
    fmul.d ft2, ft2, ft5
    fadd.d ft2, ft2, ft6
    fmul.d ft3, ft3, ft4
    fadd.d ft2, ft3, ft2
    fmul.d ft3, ft5, ft4
    fadd.d ft2, ft3, ft2
    fsub.d fa0, fa0, ft1
    fsub.d fa0, fa0, ft2
    fmul.d ft1, ft0, fa2
    fsub.d fa0, fa0, ft1
    fdiv.d fa0, fa0, fa3
    fadd.d ft1, ft0, fa0
    fsub.d ft0, ft0, ft1
    fadd.d fa0, fa0, ft0
    fadd.d fa1, fa1, fa1
    fadd.d ft0, ft1, fa1
    fsub.d ft2, ft0, ft1
    fsub.d ft3, ft2, ft0
    fadd.d ft1, ft1, ft3
    fsub.d fa1, fa1, ft2
    fadd.d fa1, fa1, ft1
    fadd.d fa1, fa0, fa1
    fadd.d fa0, ft0, fa1
    fsub.d ft0, ft0, fa0
    lui a0, %hi(.l613_2)
    fld ft1, %lo(.l613_2)(a0)
    fadd.d ft0, fa1, ft0
    fli.d fa1, 0.5
    fmul.d ft2, fa5, fa1
    fdiv.d ft3, ft2, ft1
    fmul.d ft4, ft3, ft1
    fmul.d ft5, ft3, fa4
    fsub.d ft6, ft5, ft3
    fsub.d ft5, ft5, ft6
    lui a0, %hi(.l613_3)
    fld ft6, %lo(.l613_3)(a0)
    lui a0, %hi(.l613_4)
    fld ft7, %lo(.l613_4)(a0)
    fsub.d fa6, ft3, ft5
    fmul.d fa7, ft5, ft6
    fsub.d fa7, fa7, ft4
    fmul.d ft5, ft5, ft7
    fsub.d ft5, fa7, ft5
    fmul.d ft6, fa6, ft6
    fadd.d ft5, ft6, ft5
    fmul.d ft6, fa6, ft7
    fsub.d ft5, ft5, ft6
    fsub.d ft2, ft2, ft4
    lui a0, %hi(.l613_5)
    fld ft4, %lo(.l613_5)(a0)
    fsub.d ft2, ft2, ft5
    fcvt.d.w ft5, zero
    fadd.d ft2, ft2, ft5
    fmul.d ft4, ft3, ft4
    fadd.d ft2, ft2, ft4
    fdiv.d ft1, ft2, ft1
    fadd.d ft2, ft3, ft1
    fsub.d ft3, ft3, ft2
    fadd.d ft1, ft1, ft3
    fmul.d ft3, ft2, fa0
    fmul.d ft4, fa0, fa4
    fmul.d ft5, ft2, fa4
    fsub.d ft6, ft4, fa0
    fsub.d ft4, ft4, ft6
    fsub.d ft6, ft5, ft2
    fsub.d ft5, ft5, ft6
    fsub.d ft6, fa0, ft4
    fsub.d ft7, ft2, ft5
    fmul.d fa6, ft5, ft4
    fsub.d fa6, fa6, ft3
    fmul.d ft4, ft7, ft4
    fadd.d ft4, ft4, fa6
    fmul.d ft5, ft5, ft6
    fadd.d ft4, ft5, ft4
    fmul.d ft5, ft7, ft6
    fadd.d ft4, ft5, ft4
    fmul.d fa0, ft1, fa0
    fmul.d ft0, ft2, ft0
    fadd.d fa0, fa0, ft0
    fadd.d fa0, fa0, ft4
    lui a0, %hi(.l613_6)
    fld ft1, %lo(.l613_6)(a0)
    fadd.d ft0, ft3, fa0
    fsub.d ft2, ft3, ft0
    fadd.d fa0, fa0, ft2
    fmul.d ft1, fa3, ft1
    fadd.d ft1, ft1, fa1
    fround.d ft2, ft1, rdn
    lui a0, %hi(.l613_7)
    fld ft3, %lo(.l613_7)(a0)
    lui a0, %hi(.l613_8)
    fld ft4, %lo(.l613_8)(a0)
    fcvt.w.d a2, ft1, rdn
    fmul.d ft1, ft2, ft3
    fsub.d fa3, ft1, fa3
    fmul.d ft1, ft2, ft4
    fadd.d ft3, ft1, fa3
    fsub.d ft4, ft3, fa3
    fsub.d ft5, ft3, ft4
    lui a0, %hi(.l613_9)
    fld ft6, %lo(.l613_9)(a0)
    fsub.d fa3, fa3, ft5
    fsub.d ft1, ft1, ft4
    fadd.d fa3, ft1, fa3
    fmul.d ft1, ft2, ft6
    fsub.d fa2, ft1, fa2
    fadd.d fa3, fa2, fa3
    fadd.d fa2, ft3, fa3
    fsub.d ft1, ft3, fa2
    fadd.d fa3, fa3, ft1
    fmul.d ft1, fa2, fa2
    lui a0, %hi(.l613_10)
    fld ft2, %lo(.l613_10)(a0)
    lui a0, %hi(.l613_11)
    fld ft3, %lo(.l613_11)(a0)
    lui a0, %hi(.l613_12)
    fld ft4, %lo(.l613_12)(a0)
    fmul.d ft2, fa2, ft2
    fadd.d ft2, ft2, ft3
    fmul.d ft2, fa2, ft2
    fadd.d ft2, ft2, ft4
    lui a0, %hi(.l613_13)
    fld ft3, %lo(.l613_13)(a0)
    lui a0, %hi(.l613_14)
    fld ft4, %lo(.l613_14)(a0)
    fmul.d ft2, fa2, ft2
    fadd.d ft2, ft2, ft3
    fmul.d ft2, fa2, ft2
    fadd.d ft2, ft2, ft4
    fmul.d ft2, fa2, ft2
    fadd.d fa1, ft2, fa1
    fmul.d fa1, ft1, fa1
    andi a0, a2, 31
    slli a0, a0, 4
    lui a1, %hi(__lasm_exp_table)
    addi a1, a1, %lo(__lasm_exp_table)
    add a0, a1, a0
    fld ft1, 0(a0)
    fld ft2, 8(a0)
    fadd.d fa3, fa3, fa1
    fadd.d fa1, fa2, fa3
    fsub.d fa2, fa2, fa1
    fadd.d fa3, fa3, fa2
    srai a2, a2, 5
    fmul.d fa2, fa1, ft1
    fmul.d ft3, ft1, fa4
    fmul.d ft4, fa1, fa4
    fsub.d ft5, ft3, ft1
    fsub.d ft3, ft3, ft5
    fsub.d ft5, ft4, fa1
    fsub.d ft4, ft4, ft5
    fsub.d ft5, ft1, ft3
    fsub.d ft6, fa1, ft4
    fmul.d ft7, ft4, ft3
    fsub.d ft7, ft7, fa2
    fmul.d ft3, ft6, ft3
    fadd.d ft3, ft3, ft7
    fmul.d ft4, ft4, ft5
    fadd.d ft3, ft4, ft3
    fmul.d ft4, ft6, ft5
    fadd.d ft3, ft4, ft3
    fadd.d ft4, ft1, fa2
    fsub.d ft5, ft1, ft4
    fadd.d fa2, fa2, ft5
    fadd.d ft3, ft2, ft3
    fmul.d fa3, fa3, ft1
    fmul.d fa1, fa1, ft2
    fadd.d fa3, fa3, fa1
    fadd.d fa3, fa3, ft3
    fadd.d fa2, fa2, fa3
    fmul.d fa3, ft0, ft4
    fmul.d fa1, ft0, fa4
    fmul.d fa4, ft4, fa4
    fsub.d ft1, fa1, ft0
    fsub.d fa1, fa1, ft1
    fsub.d ft1, fa4, ft4
    fsub.d fa4, fa4, ft1
    fsub.d ft1, ft0, fa1
    fsub.d ft2, ft4, fa4
    fmul.d ft3, fa1, fa4
    fsub.d ft3, ft3, fa3
    fmul.d fa1, fa1, ft2
    fadd.d fa1, ft3, fa1
    fmul.d fa4, ft1, fa4
    fadd.d fa4, fa4, fa1
    fmul.d fa1, ft1, ft2
    fadd.d fa4, fa1, fa4
    fmul.d fa2, ft0, fa2
    lui a0, %hi(.l613_15)
    fld fa1, %lo(.l613_15)(a0)
    fmul.d fa0, fa0, ft4
    fadd.d fa2, fa0, fa2
    fadd.d fa4, fa4, fa2
    flt.d a0, fa1, fa5
    fadd.d fa2, fa3, fa4
    beqz a0, .l613_16
    fmv.x.w a0, fa2
    fmvh.x.d a1, fa2
    lw ra, 28(sp)
    addi sp, sp, 32
    tail scalbn
.l613_16:
    fsub.d fa3, fa3, fa2
    fadd.d fa4, fa4, fa3
    fsd fa4, 16(sp)
    lui a0, %hi(.l613_17)
    fld fa4, %lo(.l613_17)(a0)
    addi a0, a2, 1023
    slli a0, a0, 20
    fmvp.d.x fa3, zero, a0
    fsd fa3, 8(sp)
    fmul.d fa5, fa5, fa4
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    li a2, 0
    li a3, 0
    fsd fa2, 0(sp)
    call __lasm_exp
    fmvp.d.x fa5, a0, a1
    fld fa2, 8(sp)
    fld fa4, 0(sp)
    fmul.d fa4, fa4, fa2
    fli.d fa3, -1.0
    fadd.d fa5, fa5, fa3
    fli.d fa3, 2.0
    fneg.d fa3, fa3
    fdiv.d fa5, fa3, fa5
    fadd.d fa5, fa4, fa5
    fld fa4, 16(sp)
    fmul.d fa4, fa4, fa2
    fadd.d fa5, fa4, fa5
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    lw ra, 28(sp)
    addi sp, sp, 32
    ret
    .section .rodata
    .balign 8
.l613_0:
    .quad 0x41a0000002000000
.l613_2:
    .quad 0x400921fb54442d18
.l613_3:
    .quad 0x400921fb58000000
.l613_4:
    .quad 0x3e5dde9740000000
.l613_5:
    .quad 0xbca1a62633145c07
.l613_6:
    .quad 0xc0471547652b82fe
.l613_7:
    .quad 0xbf962e42fee00000
.l613_8:
    .quad 0xbd9a39ef35600000
.l613_9:
    .quad 0xbb993c7673007e5f
.l613_10:
    .quad 0x3f2a01a01a01a01a
.l613_11:
    .quad 0x3f56c16c16c16c17
.l613_12:
    .quad 0x3f81111111111111
.l613_13:
    .quad 0x3fa5555555555555
.l613_14:
    .quad 0x3fc5555555555555
.l613_15:
    .quad 0x4018000000000000
.l613_17:
    .quad 0x402921fb54442d18
    .balign 4

__lasm_erf:
    addi sp, sp, -160
    fneg.d fa5, fa0
    fmul.d fa5, fa5, fa0
    fli.d fa4, 1.0
    li a0, 3
    addi a1, sp, 16
    li a2, 39
    fli.d fa3, 1.0
    fli.d fa2, 1.0
.l614_0:
    fdiv.d fa1, fa5, fa2
    fmul.d fa3, fa3, fa1
    fcvt.d.w fa1, a0
    fdiv.d fa1, fa3, fa1
    fsd fa1, 0(a1)
    fadd.d fa2, fa2, fa4
    addi a0, a0, 2
    addi a1, a1, 8
    bne a0, a2, .l614_0
    fcvt.d.w fa5, zero
    li a0, 144
    addi a1, sp, 8
.l614_1:
    add a2, a1, a0
    fld fa4, 0(a2)
    addi a0, a0, -8
    fadd.d fa5, fa5, fa4
    bnez a0, .l614_1
    lui a0, %hi(.l614_2)
    fld fa4, %lo(.l614_2)(a0)
    lui a0, %hi(.l614_3)
    fld fa3, %lo(.l614_3)(a0)
    fadd.d fa2, fa0, fa0
    fdiv.d fa1, fa2, fa4
    fmul.d fa0, fa1, fa4
    fmul.d ft0, fa1, fa3
    fsub.d ft1, ft0, fa1
    fsub.d ft0, ft0, ft1
    lui a0, %hi(.l614_4)
    fld ft1, %lo(.l614_4)(a0)
    lui a0, %hi(.l614_5)
    fld ft2, %lo(.l614_5)(a0)
    fsub.d ft3, fa1, ft0
    fmul.d ft4, ft0, ft1
    fsub.d ft4, ft4, fa0
    fmul.d ft0, ft0, ft2
    fadd.d ft0, ft0, ft4
    fmul.d ft1, ft3, ft1
    fadd.d ft0, ft1, ft0
    fmul.d ft1, ft3, ft2
    fadd.d ft0, ft1, ft0
    fsub.d fa2, fa2, fa0
    lui a0, %hi(.l614_6)
    fld fa0, %lo(.l614_6)(a0)
    fsub.d fa2, fa2, ft0
    fcvt.d.w ft0, zero
    fadd.d fa2, fa2, ft0
    fmul.d fa0, fa1, fa0
    fadd.d fa2, fa2, fa0
    fdiv.d fa4, fa2, fa4
    fadd.d fa2, fa1, fa4
    fsub.d fa1, fa1, fa2
    fadd.d fa4, fa4, fa1
    fmul.d fa1, fa2, fa5
    fmul.d fa0, fa2, fa3
    fmul.d fa3, fa5, fa3
    fsub.d ft0, fa0, fa2
    fsub.d fa0, fa0, ft0
    fsub.d ft0, fa3, fa5
    fsub.d fa3, fa3, ft0
    fsub.d ft0, fa2, fa0
    fsub.d fa5, fa5, fa3
    fmul.d ft1, fa0, fa3
    fsub.d ft1, ft1, fa1
    fmul.d fa0, fa0, fa5
    fadd.d fa0, ft1, fa0
    fmul.d fa3, ft0, fa3
    fadd.d fa3, fa3, fa0
    fmul.d fa5, ft0, fa5
    fadd.d fa5, fa5, fa3
    fadd.d fa3, fa2, fa1
    fsub.d fa0, fa3, fa2
    fsub.d ft0, fa3, fa0
    fsub.d fa2, fa2, ft0
    fsub.d fa1, fa1, fa0
    fadd.d fa2, fa1, fa2
    fadd.d fa5, fa4, fa5
    fadd.d fa5, fa2, fa5
    fadd.d fa0, fa3, fa5
    fsub.d fa4, fa3, fa0
    fadd.d fa1, fa5, fa4
    addi sp, sp, 160
    ret
    .section .rodata
    .balign 8
.l614_2:
    .quad 0x3ffc5bf891b4ef6b
.l614_3:
    .quad 0x41a0000002000000
.l614_4:
    .quad 0x3ffc5bf890000000
.l614_5:
    .quad 0x3e3b4ef6b0000000
.l614_6:
    .quad 0x3c9618f13eb7ca89
    .balign 4

__lasm_erf.ilp32:
    addi sp, sp, -160
    fmvp.d.x fa4, a1, a2
    fneg.d fa5, fa4
    fmul.d fa5, fa5, fa4
    fli.d fa3, 1.0
    li a1, 3
    addi a2, sp, 16
    li a3, 39
    fli.d fa2, 1.0
    fli.d fa1, 1.0
.l615_0:
    fdiv.d fa0, fa5, fa1
    fmul.d fa2, fa2, fa0
    fcvt.d.w fa0, a1
    fdiv.d fa0, fa2, fa0
    fsd fa0, 0(a2)
    fadd.d fa1, fa1, fa3
    addi a1, a1, 2
    addi a2, a2, 8
    bne a1, a3, .l615_0
    fcvt.d.w fa5, zero
    li a1, 144
    addi a2, sp, 8
.l615_1:
    add a3, a2, a1
    fld fa3, 0(a3)
    addi a1, a1, -8
    fadd.d fa5, fa5, fa3
    bnez a1, .l615_1
    lui a1, %hi(.l615_2)
    fld fa3, %lo(.l615_2)(a1)
    lui a1, %hi(.l615_3)
    fld fa2, %lo(.l615_3)(a1)
    fadd.d fa4, fa4, fa4
    fdiv.d fa1, fa4, fa3
    fmul.d fa0, fa1, fa3
    fmul.d ft0, fa1, fa2
    fsub.d ft1, ft0, fa1
    fsub.d ft0, ft0, ft1
    lui a1, %hi(.l615_4)
    fld ft1, %lo(.l615_4)(a1)
    lui a1, %hi(.l615_5)
    fld ft2, %lo(.l615_5)(a1)
    fsub.d ft3, fa1, ft0
    fmul.d ft4, ft0, ft1
    fsub.d ft4, ft4, fa0
    fmul.d ft0, ft0, ft2
    fadd.d ft0, ft0, ft4
    fmul.d ft1, ft3, ft1
    fadd.d ft0, ft1, ft0
    fmul.d ft1, ft3, ft2
    fadd.d ft0, ft1, ft0
    fsub.d fa4, fa4, fa0
    lui a1, %hi(.l615_6)
    fld fa0, %lo(.l615_6)(a1)
    fsub.d fa4, fa4, ft0
    fcvt.d.w ft0, zero
    fadd.d fa4, fa4, ft0
    fmul.d fa0, fa1, fa0
    fadd.d fa4, fa4, fa0
    fdiv.d fa4, fa4, fa3
    fadd.d fa3, fa1, fa4
    fsub.d fa1, fa1, fa3
    fadd.d fa4, fa4, fa1
    fmul.d fa1, fa3, fa5
    fmul.d fa0, fa3, fa2
    fmul.d fa2, fa5, fa2
    fsub.d ft0, fa0, fa3
    fsub.d fa0, fa0, ft0
    fsub.d ft0, fa2, fa5
    fsub.d fa2, fa2, ft0
    fsub.d ft0, fa3, fa0
    fsub.d fa5, fa5, fa2
    fmul.d ft1, fa0, fa2
    fsub.d ft1, ft1, fa1
    fmul.d fa0, fa0, fa5
    fadd.d fa0, ft1, fa0
    fmul.d fa2, ft0, fa2
    fadd.d fa2, fa2, fa0
    fmul.d fa5, ft0, fa5
    fadd.d fa5, fa5, fa2
    fadd.d fa2, fa3, fa1
    fsub.d fa0, fa2, fa3
    fsub.d ft0, fa2, fa0
    fsub.d fa3, fa3, ft0
    fsub.d fa1, fa1, fa0
    fadd.d fa3, fa1, fa3
    fadd.d fa5, fa4, fa5
    fadd.d fa5, fa3, fa5
    fadd.d fa4, fa2, fa5
    fsd fa4, 0(a0)
    fsub.d fa4, fa2, fa4
    fadd.d fa5, fa5, fa4
    fsd fa5, 8(a0)
    addi sp, sp, 160
    ret
    .section .rodata
    .balign 8
.l615_2:
    .quad 0x3ffc5bf891b4ef6b
.l615_3:
    .quad 0x41a0000002000000
.l615_4:
    .quad 0x3ffc5bf890000000
.l615_5:
    .quad 0x3e3b4ef6b0000000
.l615_6:
    .quad 0x3c9618f13eb7ca89
    .balign 4

erf:
    addi sp, sp, -16
    sw ra, 12(sp)
    fsd fs0, 0(sp)
    fmv.d fs0, fa0
    feq.d a0, fa0, fa0
    beqz a0, .l616_0
    fabs.d fa0, fs0
    fli.d fa5, 0.5
    flt.d a0, fa0, fa5
    beqz a0, .l616_1
    lui a0, %hi(.l616_2)
    fld fa5, %lo(.l616_2)(a0)
    flt.d a0, fa0, fa5
    beqz a0, .l616_3
    lui a0, %hi(.l616_4)
    fld fa5, %lo(.l616_4)(a0)
    fmul.d fs0, fs0, fa5
    j .l616_0
.l616_1:
    lui a0, %hi(.l616_5)
    fld fa5, %lo(.l616_5)(a0)
    flt.d a0, fa5, fa0
    fli.d fa5, 1.0
    bnez a0, .l616_6
    call __lasm_erfc
    fli.d fa5, 1.0
    fsub.d fa5, fa5, fa0
.l616_6:
    fsgnj.d fa0, fa5, fs0
    j .l616_7
.l616_3:
    fmv.d fa0, fs0
    call __lasm_erf
    fmv.d fs0, fa0
.l616_0:
    fmv.d fa0, fs0
.l616_7:
    lw ra, 12(sp)
    fld fs0, 0(sp)
    addi sp, sp, 16
    ret
    .section .rodata
.l616_2:
    .quad 0x0170000000000000
.l616_4:
    .quad 0x3ff20dd750429b6d
    .balign 8
.l616_5:
    .quad 0x4018000000000000
    .balign 4

erf.ilp32:
    addi sp, sp, -32
    sw ra, 28(sp)
    fmvp.d.x fa3, a0, a1
    feq.d a0, fa3, fa3
    beqz a0, .l617_0
    fabs.d fa5, fa3
    fli.d fa4, 0.5
    flt.d a0, fa5, fa4
    beqz a0, .l617_1
    lui a0, %hi(.l617_2)
    fld fa4, %lo(.l617_2)(a0)
    flt.d a0, fa5, fa4
    beqz a0, .l617_3
    lui a0, %hi(.l617_4)
    fld fa5, %lo(.l617_4)(a0)
    fmul.d fa3, fa3, fa5
    j .l617_0
.l617_1:
    lui a0, %hi(.l617_5)
    fld fa4, %lo(.l617_5)(a0)
    flt.d a0, fa4, fa5
    fli.d fa4, 1.0
    bnez a0, .l617_6
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    fsd fa3, 0(sp)
    call __lasm_erfc
    fld fa3, 0(sp)
    fmvp.d.x fa5, a0, a1
    fli.d fa4, 1.0
    fsub.d fa4, fa4, fa5
.l617_6:
    fsgnj.d fa5, fa4, fa3
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    j .l617_7
.l617_3:
    fmv.x.w a1, fa3
    fmvh.x.d a2, fa3
    addi a0, sp, 8
    call __lasm_erf
    fld fa3, 8(sp)
.l617_0:
    fmv.x.w a0, fa3
    fmvh.x.d a1, fa3
.l617_7:
    lw ra, 28(sp)
    addi sp, sp, 32
    ret
    .section .rodata
.l617_2:
    .quad 0x0170000000000000
.l617_4:
    .quad 0x3ff20dd750429b6d
    .balign 8
.l617_5:
    .quad 0x4018000000000000
    .balign 4

erfc:
    addi sp, sp, -16
    sw ra, 12(sp)
    feq.d a0, fa0, fa0
    beqz a0, .l618_0
    fabs.d fa5, fa0
    fli.d fa4, 0.5
    flt.d a0, fa5, fa4
    beqz a0, .l618_1
    fneg.d fa0, fa0
    call __lasm_erf
    fli.d fa5, 1.0
    fadd.d fa4, fa0, fa5
    fli.d fa3, -1.0
    fadd.d fa3, fa4, fa3
    fsub.d fa2, fa3, fa4
    fadd.d fa5, fa2, fa5
    fsub.d fa3, fa0, fa3
    fadd.d fa5, fa3, fa5
    fcvt.d.w fa3, zero
    fadd.d fa3, fa1, fa3
    fadd.d fa5, fa3, fa5
    fadd.d fa5, fa4, fa5
    j .l618_2
.l618_1:
    lui a0, %hi(.l618_3)
    fld fa5, %lo(.l618_3)(a0)
    flt.d a0, fa5, fa0
    fcvt.d.w fa5, zero
    beqz a0, .l618_4
.l618_2:
    fmv.d fa0, fa5
    lw ra, 12(sp)
    addi sp, sp, 16
    ret
.l618_4:
    fcvt.d.w fa5, zero
    flt.d a0, fa5, fa0
    beqz a0, .l618_5
    lw ra, 12(sp)
    addi sp, sp, 16
    tail __lasm_erfc
.l618_5:
    lui a0, %hi(.l618_6)
    fld fa5, %lo(.l618_6)(a0)
    flt.d a0, fa0, fa5
    fli.d fa5, 2.0
    bnez a0, .l618_2
    fneg.d fa0, fa0
    call __lasm_erfc
    fli.d fa5, 2.0
    fsub.d fa5, fa5, fa0
    j .l618_2
.l618_0:
    fmv.d fa5, fa0
    j .l618_2
    .section .rodata
    .balign 8
.l618_3:
    .quad 0x403b4ccccccccccd
.l618_6:
    .quad 0xc018000000000000
    .balign 4

erfc.ilp32:
    addi sp, sp, -32
    sw ra, 28(sp)
    fmvp.d.x fa5, a0, a1
    feq.d a0, fa5, fa5
    beqz a0, .l619_0
    fabs.d fa4, fa5
    fli.d fa3, 0.5
    flt.d a0, fa4, fa3
    beqz a0, .l619_1
    fmvh.x.d a0, fa5
    lui a2, 524288
    xor a2, a0, a2
    fmv.x.w a1, fa5
    addi a0, sp, 8
    call __lasm_erf
    fld fa5, 8(sp)
    fli.d fa4, 1.0
    fadd.d fa3, fa5, fa4
    fli.d fa2, -1.0
    fadd.d fa2, fa3, fa2
    fsub.d fa1, fa2, fa3
    fadd.d fa4, fa1, fa4
    fld fa1, 16(sp)
    fsub.d fa5, fa5, fa2
    fadd.d fa5, fa5, fa4
    fcvt.d.w fa4, zero
    fadd.d fa4, fa1, fa4
    fadd.d fa5, fa4, fa5
    fadd.d fa4, fa3, fa5
    j .l619_2
.l619_1:
    lui a0, %hi(.l619_3)
    fld fa4, %lo(.l619_3)(a0)
    flt.d a0, fa4, fa5
    fcvt.d.w fa4, zero
    beqz a0, .l619_4
.l619_2:
    fmv.x.w a0, fa4
    fmvh.x.d a1, fa4
    lw ra, 28(sp)
    addi sp, sp, 32
    ret
.l619_4:
    fcvt.d.w fa4, zero
    flt.d a0, fa4, fa5
    beqz a0, .l619_5
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    lw ra, 28(sp)
    addi sp, sp, 32
    tail __lasm_erfc
.l619_5:
    lui a0, %hi(.l619_6)
    fld fa4, %lo(.l619_6)(a0)
    flt.d a0, fa5, fa4
    fli.d fa4, 2.0
    bnez a0, .l619_2
    fmvh.x.d a0, fa5
    lui a1, 524288
    xor a1, a0, a1
    fmv.x.w a0, fa5
    call __lasm_erfc
    fmvp.d.x fa5, a0, a1
    fli.d fa4, 2.0
    fsub.d fa4, fa4, fa5
    j .l619_2
.l619_0:
    fmv.d fa4, fa5
    j .l619_2
    .section .rodata
    .balign 8
.l619_3:
    .quad 0x403b4ccccccccccd
.l619_6:
    .quad 0xc018000000000000
    .balign 4

__lasm_stirling:
    addi sp, sp, -48
    sw ra, 44(sp)
    fsd fs0, 32(sp)
    fsd fs1, 24(sp)
    fsd fs2, 16(sp)
    fsd fs3, 8(sp)
    fmv.d fs0, fa1
    fmv.d fs1, fa0
    fli.d fs2, 1.0
    fdiv.d fa5, fs2, fa0
    fmul.d fa4, fa5, fa5
    lui a0, %hi(.l620_0)
    fld fa3, %lo(.l620_0)(a0)
    lui a0, %hi(.l620_1)
    fld fa2, %lo(.l620_1)(a0)
    lui a0, %hi(.l620_2)
    fld fa1, %lo(.l620_2)(a0)
    fmul.d fa3, fa4, fa3
    fadd.d fa3, fa3, fa2
    fmul.d fa3, fa4, fa3
    fadd.d fa3, fa3, fa1
    lui a0, %hi(.l620_3)
    fld fa2, %lo(.l620_3)(a0)
    lui a0, %hi(.l620_4)
    fld fa1, %lo(.l620_4)(a0)
    fmul.d fa3, fa4, fa3
    fadd.d fa3, fa3, fa2
    fmul.d fa3, fa4, fa3
    fadd.d fa3, fa3, fa1
    lui a0, %hi(.l620_5)
    fld fa2, %lo(.l620_5)(a0)
    fmul.d fa3, fa4, fa3
    lui a0, %hi(.l620_6)
    fld fa1, %lo(.l620_6)(a0)
    fadd.d fa3, fa3, fa2
    fmul.d fa5, fa5, fa4
    fmul.d fa4, fa4, fa3
    fadd.d fa4, fa4, fa1
    fmul.d fs3, fa5, fa4
    fmv.d fa1, fs0
    call __lasm_log
    fli.d fa5, 0.5
    fneg.d fa5, fa5
    fadd.d fa3, fs1, fa5
    fsub.d fa4, fa3, fs1
    fsub.d fa2, fa3, fa4
    fsub.d fa2, fs1, fa2
    fsub.d fa5, fa5, fa4
    fadd.d fa4, fa5, fa2
    fcvt.d.w fa5, zero
    fadd.d fa2, fs0, fa5
    fadd.d fa2, fa2, fa4
    fadd.d ft0, fa3, fa2
    lui a0, %hi(.l620_7)
    fld fa4, %lo(.l620_7)(a0)
    fsub.d fa3, fa3, ft0
    fadd.d fa3, fa2, fa3
    fmul.d fa2, ft0, fa0
    fmul.d ft1, fa0, fa4
    fmul.d ft2, ft0, fa4
    fsub.d ft3, ft1, fa0
    fsub.d ft1, ft1, ft3
    fsub.d ft3, ft2, ft0
    fsub.d ft2, ft2, ft3
    fsub.d ft3, fa0, ft1
    fsub.d ft4, ft0, ft2
    fmul.d ft5, ft2, ft1
    fsub.d ft5, ft5, fa2
    fmul.d ft1, ft4, ft1
    fadd.d ft1, ft1, ft5
    fmul.d ft2, ft2, ft3
    fadd.d ft1, ft2, ft1
    fmul.d ft2, ft4, ft3
    fadd.d ft1, ft2, ft1
    fmul.d fa3, fa3, fa0
    fmul.d fa1, ft0, fa1
    fadd.d fa3, fa3, fa1
    fadd.d fa3, fa3, ft1
    fadd.d fa1, fa2, fa3
    fsub.d fa2, fa2, fa1
    fadd.d fa3, fa3, fa2
    fneg.d fa2, fs1
    fsub.d fa0, fa1, fs1
    fsub.d ft0, fa0, fa1
    fsub.d ft1, fa0, ft0
    fsub.d fa1, fa1, ft1
    fsub.d fa2, fa2, ft0
    fadd.d fa2, fa2, fa1
    fsub.d fa3, fa3, fs0
    fadd.d fa3, fa3, fa2
    lui a0, %hi(.l620_8)
    fld fa2, %lo(.l620_8)(a0)
    fadd.d fa1, fa0, fa3
    fsub.d fa0, fa0, fa1
    fadd.d fa3, fa3, fa0
    fadd.d fa0, fa1, fa2
    fsub.d ft0, fa0, fa1
    fsub.d ft1, fa0, ft0
    lui a0, %hi(.l620_9)
    fld ft2, %lo(.l620_9)(a0)
    fsub.d fa1, fa1, ft1
    fsub.d fa2, fa2, ft0
    fadd.d fa2, fa2, fa1
    fadd.d fa3, fa3, ft2
    fadd.d fa3, fa3, fa2
    lui a0, %hi(.l620_10)
    fld fa2, %lo(.l620_10)(a0)
    fadd.d fa1, fa0, fa3
    fsub.d fa0, fa0, fa1
    fadd.d fa3, fa3, fa0
    fmul.d fa0, fs1, fa2
    fmul.d ft0, fs1, fa4
    fsub.d ft1, ft0, fs1
    fsub.d ft0, ft0, ft1
    fsub.d ft1, fs1, ft0
    fmul.d ft2, ft0, fa2
    fsub.d ft2, ft2, fa0
    fmul.d ft0, ft0, fa5
    fadd.d ft0, ft0, ft2
    fmul.d ft2, ft1, fa2
    fadd.d ft0, ft2, ft0
    fmul.d ft1, ft1, fa5
    fadd.d ft0, ft1, ft0
    fmul.d ft1, fs1, fa5
    fmul.d fa2, fs0, fa2
    fadd.d fa2, ft1, fa2
    fadd.d fa2, fa2, ft0
    fadd.d ft0, fa0, fa2
    fsub.d fa0, fa0, ft0
    fadd.d fa2, fa2, fa0
    fdiv.d fa0, fs2, ft0
    fmul.d ft1, ft0, fa0
    fmul.d ft2, fa0, fa4
    fmul.d fa4, ft0, fa4
    fsub.d ft3, ft2, fa0
    fsub.d ft2, ft2, ft3
    fsub.d ft3, fa4, ft0
    fsub.d fa4, fa4, ft3
    fsub.d ft3, fa0, ft2
    fsub.d ft4, ft0, fa4
    fmul.d ft5, fa4, ft2
    fsub.d ft5, ft5, ft1
    fmul.d ft2, ft2, ft4
    fadd.d ft2, ft2, ft5
    fmul.d fa4, fa4, ft3
    fadd.d fa4, fa4, ft2
    fmul.d ft2, ft4, ft3
    fadd.d fa4, ft2, fa4
    fsub.d ft1, fs2, ft1
    fsub.d fa4, ft1, fa4
    fmul.d fa2, fa0, fa2
    fsub.d fa4, fa4, fa2
    fdiv.d fa4, fa4, ft0
    fadd.d fa2, fa0, fa4
    fsub.d fa0, fa0, fa2
    fadd.d fa4, fa4, fa0
    fadd.d fa0, fs3, fa2
    fsub.d ft0, fa0, fa2
    fsub.d ft1, fa0, ft0
    fsub.d fa2, fa2, ft1
    fsub.d ft0, fs3, ft0
    fadd.d fa2, ft0, fa2
    fadd.d fa5, fa4, fa5
    fadd.d fa5, fa5, fa2
    fadd.d fa4, fa0, fa5
    fsub.d fa2, fa0, fa4
    fadd.d fa5, fa5, fa2
    fadd.d fa2, fa4, fa1
    fsub.d fa0, fa2, fa1
    fsub.d ft0, fa0, fa2
    fadd.d fa1, fa1, ft0
    fsub.d fa4, fa4, fa0
    fadd.d fa4, fa4, fa1
    fadd.d fa5, fa5, fa3
    fadd.d fa5, fa5, fa4
    fadd.d fa0, fa2, fa5
    fsub.d fa4, fa2, fa0
    fadd.d fa1, fa5, fa4
    lw ra, 44(sp)
    fld fs0, 32(sp)
    fld fs1, 24(sp)
    fld fs2, 16(sp)
    fld fs3, 8(sp)
    addi sp, sp, 48
    ret
    .section .rodata
    .balign 8
.l620_0:
    .quad 0xbf9e4286cb0f5398
.l620_1:
    .quad 0x3f7a41a41a41a41a
.l620_2:
    .quad 0xbf5f6ab0d9993c7d
.l620_3:
    .quad 0x3f4b951e2b18ff23
.l620_4:
    .quad 0xbf43813813813814
.l620_5:
    .quad 0x3f4a01a01a01a01a
.l620_6:
    .quad 0xbf66c16c16c16c17
.l620_7:
    .quad 0x41a0000002000000
.l620_8:
    .quad 0x3fed67f1c864beb5
.l620_9:
    .quad 0xbc865b5a1b7ff5df
.l620_10:
    .quad 0x4028000000000000
    .balign 4

__lasm_stirling.ilp32:
    addi sp, sp, -48
    sw ra, 44(sp)
    sw s0, 40(sp)
    fld fa0, 0(a1)
    mv s0, a0
    fli.d fa5, 1.0
    fdiv.d fa5, fa5, fa0
    fmul.d fa4, fa5, fa5
    fmul.d fa5, fa5, fa4
    lui a0, %hi(.l621_0)
    fld fa3, %lo(.l621_0)(a0)
    lui a0, %hi(.l621_1)
    fld fa2, %lo(.l621_1)(a0)
    lui a0, %hi(.l621_2)
    fld fa1, %lo(.l621_2)(a0)
    fmul.d fa3, fa4, fa3
    fadd.d fa3, fa3, fa2
    fmul.d fa3, fa4, fa3
    fadd.d fa3, fa3, fa1
    lui a0, %hi(.l621_3)
    fld fa2, %lo(.l621_3)(a0)
    lui a0, %hi(.l621_4)
    fld fa1, %lo(.l621_4)(a0)
    fmul.d fa3, fa4, fa3
    fadd.d fa3, fa3, fa2
    fmul.d fa3, fa4, fa3
    fadd.d fa3, fa3, fa1
    lui a0, %hi(.l621_5)
    fld fa2, %lo(.l621_5)(a0)
    fmul.d fa3, fa4, fa3
    lui a0, %hi(.l621_6)
    fld fa1, %lo(.l621_6)(a0)
    fadd.d fa3, fa3, fa2
    fld fa2, 8(a1)
    fmul.d fa4, fa4, fa3
    fadd.d fa4, fa4, fa1
    fmul.d fa5, fa5, fa4
    fsd fa5, 16(sp)
    fsd fa0, 0(sp)
    fmv.x.w a1, fa0
    fmvh.x.d a2, fa0
    fsd fa2, 8(sp)
    fmv.x.w a3, fa2
    fmvh.x.d a4, fa2
    addi a0, sp, 24
    call __lasm_log
    fli.d fa5, 0.5
    fneg.d fa5, fa5
    fld ft5, 0(sp)
    fadd.d fa3, ft5, fa5
    fsub.d fa4, fa3, ft5
    fsub.d fa2, fa3, fa4
    fsub.d fa2, ft5, fa2
    fsub.d fa5, fa5, fa4
    fadd.d fa4, fa5, fa2
    fcvt.d.w fa5, zero
    fld ft6, 8(sp)
    fadd.d fa2, ft6, fa5
    fadd.d fa2, fa2, fa4
    fadd.d fa1, fa3, fa2
    fld fa0, 24(sp)
    lui a0, %hi(.l621_7)
    fld fa4, %lo(.l621_7)(a0)
    fsub.d fa3, fa3, fa1
    fadd.d fa3, fa2, fa3
    fmul.d fa2, fa0, fa1
    fmul.d ft0, fa0, fa4
    fmul.d ft1, fa1, fa4
    fsub.d ft2, ft0, fa0
    fsub.d ft0, ft0, ft2
    fsub.d ft2, ft1, fa1
    fsub.d ft1, ft1, ft2
    fsub.d ft2, fa0, ft0
    fsub.d ft3, fa1, ft1
    fmul.d ft4, ft0, ft1
    fsub.d ft4, ft4, fa2
    fmul.d ft0, ft0, ft3
    fadd.d ft0, ft4, ft0
    fmul.d ft1, ft2, ft1
    fadd.d ft0, ft1, ft0
    fld ft1, 32(sp)
    fmul.d ft2, ft2, ft3
    fadd.d ft0, ft2, ft0
    fmul.d fa3, fa0, fa3
    fmul.d fa1, ft1, fa1
    fadd.d fa3, fa1, fa3
    fadd.d fa3, fa3, ft0
    fadd.d fa1, fa2, fa3
    fsub.d fa2, fa2, fa1
    fadd.d fa3, fa3, fa2
    fneg.d fa2, ft5
    fsub.d fa0, fa1, ft5
    fsub.d ft0, fa0, fa1
    fsub.d ft1, fa0, ft0
    fsub.d fa1, fa1, ft1
    fsub.d fa2, fa2, ft0
    fadd.d fa2, fa2, fa1
    fsub.d fa3, fa3, ft6
    fadd.d fa3, fa3, fa2
    lui a0, %hi(.l621_8)
    fld fa2, %lo(.l621_8)(a0)
    fadd.d fa1, fa0, fa3
    fsub.d fa0, fa0, fa1
    fadd.d fa3, fa3, fa0
    fadd.d fa0, fa1, fa2
    fsub.d ft0, fa0, fa1
    fsub.d ft1, fa0, ft0
    lui a0, %hi(.l621_9)
    fld ft2, %lo(.l621_9)(a0)
    fsub.d fa1, fa1, ft1
    fsub.d fa2, fa2, ft0
    fadd.d fa2, fa2, fa1
    fadd.d fa3, fa3, ft2
    fadd.d fa3, fa3, fa2
    lui a0, %hi(.l621_10)
    fld fa2, %lo(.l621_10)(a0)
    fadd.d fa1, fa0, fa3
    fsub.d fa0, fa0, fa1
    fadd.d fa3, fa3, fa0
    fmul.d fa0, ft5, fa2
    fmul.d ft0, ft5, fa4
    fsub.d ft1, ft0, ft5
    fsub.d ft0, ft0, ft1
    fsub.d ft1, ft5, ft0
    fmul.d ft2, ft0, fa2
    fsub.d ft2, ft2, fa0
    fmul.d ft0, ft0, fa5
    fadd.d ft0, ft0, ft2
    fmul.d ft2, ft1, fa2
    fadd.d ft0, ft2, ft0
    fmul.d ft1, ft1, fa5
    fadd.d ft0, ft1, ft0
    fmul.d ft1, ft5, fa5
    fmul.d fa2, ft6, fa2
    fadd.d fa2, ft1, fa2
    fadd.d fa2, fa2, ft0
    fadd.d ft0, fa0, fa2
    fsub.d fa0, fa0, ft0
    fadd.d fa2, fa2, fa0
    fli.d ft6, 1.0
    fdiv.d fa0, ft6, ft0
    fmul.d ft1, ft0, fa0
    fmul.d ft2, fa0, fa4
    fmul.d fa4, ft0, fa4
    fsub.d ft3, ft2, fa0
    fsub.d ft2, ft2, ft3
    fsub.d ft3, fa4, ft0
    fsub.d fa4, fa4, ft3
    fsub.d ft3, fa0, ft2
    fsub.d ft4, ft0, fa4
    fmul.d ft5, fa4, ft2
    fsub.d ft5, ft5, ft1
    fmul.d ft2, ft2, ft4
    fadd.d ft2, ft2, ft5
    fmul.d fa4, fa4, ft3
    fadd.d fa4, fa4, ft2
    fmul.d ft2, ft4, ft3
    fadd.d fa4, ft2, fa4
    fsub.d ft1, ft6, ft1
    fsub.d fa4, ft1, fa4
    fmul.d fa2, fa0, fa2
    fsub.d fa4, fa4, fa2
    fdiv.d fa4, fa4, ft0
    fadd.d fa2, fa0, fa4
    fsub.d fa0, fa0, fa2
    fadd.d fa4, fa4, fa0
    fld ft2, 16(sp)
    fadd.d fa0, ft2, fa2
    fsub.d ft0, fa0, fa2
    fsub.d ft1, fa0, ft0
    fsub.d fa2, fa2, ft1
    fsub.d ft0, ft2, ft0
    fadd.d fa2, ft0, fa2
    fadd.d fa5, fa4, fa5
    fadd.d fa5, fa5, fa2
    fadd.d fa4, fa0, fa5
    fsub.d fa2, fa0, fa4
    fadd.d fa5, fa5, fa2
    fadd.d fa2, fa4, fa1
    fsub.d fa0, fa2, fa1
    fsub.d ft0, fa0, fa2
    fadd.d fa1, fa1, ft0
    fsub.d fa4, fa4, fa0
    fadd.d fa4, fa4, fa1
    fadd.d fa5, fa5, fa3
    fadd.d fa5, fa5, fa4
    fadd.d fa4, fa2, fa5
    fsd fa4, 0(s0)
    fsub.d fa4, fa2, fa4
    fadd.d fa5, fa5, fa4
    fsd fa5, 8(s0)
    lw ra, 44(sp)
    lw s0, 40(sp)
    addi sp, sp, 48
    ret
    .section .rodata
    .balign 8
.l621_0:
    .quad 0xbf9e4286cb0f5398
.l621_1:
    .quad 0x3f7a41a41a41a41a
.l621_2:
    .quad 0xbf5f6ab0d9993c7d
.l621_3:
    .quad 0x3f4b951e2b18ff23
.l621_4:
    .quad 0xbf43813813813814
.l621_5:
    .quad 0x3f4a01a01a01a01a
.l621_6:
    .quad 0xbf66c16c16c16c17
.l621_7:
    .quad 0x41a0000002000000
.l621_8:
    .quad 0x3fed67f1c864beb5
.l621_9:
    .quad 0xbc865b5a1b7ff5df
.l621_10:
    .quad 0x4028000000000000
    .balign 4

tgamma:
    addi sp, sp, -48
    sw ra, 44(sp)
    sw s0, 40(sp)
    fsd fs0, 32(sp)
    fsd fs1, 24(sp)
    fsd fs2, 16(sp)
    fsd fs3, 8(sp)
    fsd fs4, 0(sp)
    fmv.d fs0, fa0
    fli.d fa5, inf
    flt.d a0, fa0, fa5
    flt.d a1, fa5, fa0
    or a0, a1, a0
    beqz a0, .l622_0
    lui a0, %hi(.l622_1)
    fld fa5, %lo(.l622_1)(a0)
    fabs.d fa4, fs0
    flt.d a0, fa4, fa5
    beqz a0, .l622_2
    fli.d fa5, 1.0
    fdiv.d fa0, fa5, fs0
    j .l622_3
.l622_0:
    fmv.d fa0, fs0
.l622_3:
    lw ra, 44(sp)
    lw s0, 40(sp)
    fld fs0, 32(sp)
    fld fs1, 24(sp)
    fld fs2, 16(sp)
    fld fs3, 8(sp)
    fld fs4, 0(sp)
    addi sp, sp, 48
    ret
.l622_2:
    lui a0, %hi(.l622_4)
    fld fa5, %lo(.l622_4)(a0)
    flt.d a0, fs0, fa5
    beqz a0, .l622_5
    fround.d fa5, fs0, rdn
    feq.d a0, fa5, fs0
    beqz a0, .l622_5
    fcvt.d.w fa5, zero
    flt.d a0, fs0, fa5
    fli.d fa0, nan
    bnez a0, .l622_3
    fli.d fa5, 2.0
    flt.d a0, fa5, fs0
    fli.d fa0, 1.0
    beqz a0, .l622_3
    lui a0, %hi(.l622_6)
    fld fa4, %lo(.l622_6)(a0)
    fcvt.d.w fa3, zero
    li a0, 3
.l622_7:
    fmul.d fa2, fa0, fa5
    fmul.d fa1, fa0, fa4
    fmul.d ft0, fa5, fa4
    fsub.d ft1, fa1, fa0
    fsub.d fa1, fa1, ft1
    fsub.d ft1, ft0, fa5
    fsub.d ft0, ft0, ft1
    fsub.d ft1, fa0, fa1
    fsub.d ft2, fa5, ft0
    fmul.d ft3, fa1, ft0
    fsub.d ft3, ft3, fa2
    fmul.d fa1, fa1, ft2
    fadd.d fa1, ft3, fa1
    fmul.d ft0, ft0, ft1
    fadd.d fa1, ft0, fa1
    fmul.d ft0, ft1, ft2
    fadd.d fa1, ft0, fa1
    fcvt.d.w ft0, zero
    fmul.d fa0, fa0, ft0
    fmul.d fa5, fa5, fa3
    fadd.d fa5, fa0, fa5
    fadd.d fa5, fa5, fa1
    fadd.d fa0, fa2, fa5
    fsub.d fa3, fa2, fa0
    fadd.d fa3, fa5, fa3
    fcvt.d.w fa5, a0
    flt.d a1, fa5, fs0
    addi a0, a0, 1
    bnez a1, .l622_7
    j .l622_3
.l622_5:
    lui a0, %hi(.l622_8)
    fld fa5, %lo(.l622_8)(a0)
    flt.d a0, fa5, fs0
    fli.d fa0, inf
    bnez a0, .l622_3
    lui a0, %hi(.l622_9)
    fld fa5, %lo(.l622_9)(a0)
    flt.d a0, fs0, fa5
    beqz a0, .l622_10
    fmv.d fa0, fs0
    call rint
    fmv.d fs1, fa0
    fsub.d fs0, fs0, fa0
    fabs.d fa5, fs0
    fli.d fa4, 0.25
    flt.d a0, fa4, fa5
    beqz a0, .l622_11
    lui a0, %hi(.l622_12)
    fld fa4, %lo(.l622_12)(a0)
    lui a0, %hi(.l622_6)
    fld fa3, %lo(.l622_6)(a0)
    fli.d fa2, 0.5
    fsub.d fa5, fa2, fa5
    fmul.d fa4, fa5, fa4
    fmul.d fa3, fa5, fa3
    lui a0, %hi(.l622_13)
    fld fa2, %lo(.l622_13)(a0)
    fsub.d fa1, fa3, fa5
    fsub.d fa3, fa3, fa1
    fsub.d fa1, fa5, fa3
    fmul.d fa0, fa3, fa2
    lui a0, %hi(.l622_14)
    fld ft0, %lo(.l622_14)(a0)
    fsub.d fa0, fa0, fa4
    fmul.d fa2, fa1, fa2
    fadd.d fa2, fa0, fa2
    fmul.d fa3, fa3, ft0
    lui a0, %hi(.l622_15)
    fld fa0, %lo(.l622_15)(a0)
    fsub.d fa3, fa2, fa3
    fmul.d fa2, fa1, ft0
    fsub.d fa3, fa3, fa2
    fmul.d fa5, fa5, fa0
    fcvt.d.w fa2, zero
    fadd.d fa5, fa5, fa2
    fadd.d fa5, fa5, fa3
    fadd.d fa0, fa4, fa5
    fsub.d fa4, fa4, fa0
    fadd.d fa1, fa5, fa4
    call __lasm_cos
    j .l622_16
.l622_10:
    fcvt.d.w fa1, zero
    flt.d a0, fs0, fa1
    fmv.d fa0, fs0
    beqz a0, .l622_17
    fneg.d fa5, fs0
    fli.d fa4, 1.0
    fsub.d fa0, fa4, fs0
    fli.d fa3, -1.0
    fadd.d fa3, fa0, fa3
    fsub.d fa2, fa3, fa0
    fadd.d fa4, fa2, fa4
    fsub.d fa5, fa5, fa3
    fadd.d fa1, fa5, fa4
.l622_17:
    lui a0, %hi(.l622_18)
    fld fa5, %lo(.l622_18)(a0)
    flt.d a0, fa0, fa5
    fcvt.d.w fs2, zero
    fli.d fs1, 1.0
    beqz a0, .l622_19
    lui a0, %hi(.l622_6)
    fld fa4, %lo(.l622_6)(a0)
    fli.d fa3, 1.0
    fcvt.d.w fs2, zero
.l622_20:
    fmul.d fa2, fa0, fs1
    fmul.d ft0, fs1, fa4
    fmul.d ft1, fa0, fa4
    fsub.d ft2, ft0, fs1
    fsub.d ft0, ft0, ft2
    fsub.d ft2, ft1, fa0
    fsub.d ft1, ft1, ft2
    fsub.d ft2, fs1, ft0
    fsub.d ft3, fa0, ft1
    fmul.d ft4, ft1, ft0
    fsub.d ft4, ft4, fa2
    fmul.d ft0, ft3, ft0
    fadd.d ft0, ft0, ft4
    fmul.d ft1, ft1, ft2
    fadd.d ft0, ft1, ft0
    fmul.d ft1, ft3, ft2
    fadd.d ft0, ft1, ft0
    fmul.d ft1, fa1, fs1
    fmul.d ft2, fa0, fs2
    fadd.d ft1, ft1, ft2
    fadd.d ft0, ft1, ft0
    fadd.d fs1, fa2, ft0
    fsub.d fa2, fa2, fs1
    fadd.d fs2, ft0, fa2
    fadd.d fa2, fa0, fa3
    fsub.d ft0, fa2, fa0
    fsub.d ft1, fa2, ft0
    fsub.d fa0, fa0, ft1
    fsub.d ft0, fa3, ft0
    fadd.d fa0, ft0, fa0
    fcvt.d.w ft0, zero
    fadd.d fa1, fa1, ft0
    fadd.d fa1, fa1, fa0
    fadd.d fa0, fa2, fa1
    fsub.d fa2, fa2, fa0
    flt.d a0, fa0, fa5
    fadd.d fa1, fa1, fa2
    bnez a0, .l622_20
.l622_19:
    call __lasm_stirling
    lui a0, %hi(.l622_21)
    fld fa5, %lo(.l622_21)(a0)
    fmul.d fa5, fa0, fa5
    fli.d fa4, 0.5
    fadd.d fa5, fa5, fa4
    fround.d fa3, fa5, rdn
    lui a0, %hi(.l622_22)
    fld fa2, %lo(.l622_22)(a0)
    lui a0, %hi(.l622_23)
    fld ft0, %lo(.l622_23)(a0)
    fcvt.w.d s0, fa5, rdn
    fmul.d fa5, fa3, fa2
    fadd.d fa5, fa0, fa5
    fmul.d fa2, fa3, ft0
    fadd.d fa0, fa2, fa5
    fsub.d ft0, fa0, fa5
    fsub.d ft1, fa0, ft0
    lui a0, %hi(.l622_24)
    fld ft2, %lo(.l622_24)(a0)
    fsub.d fa5, fa5, ft1
    fsub.d fa2, fa2, ft0
    fadd.d fa5, fa2, fa5
    fmul.d fa3, fa3, ft2
    fadd.d fa3, fa1, fa3
    fadd.d fa5, fa3, fa5
    fadd.d fa3, fa0, fa5
    fsub.d fa2, fa0, fa3
    fadd.d fa5, fa5, fa2
    fmul.d fa2, fa3, fa3
    lui a0, %hi(.l622_25)
    fld fa1, %lo(.l622_25)(a0)
    lui a0, %hi(.l622_26)
    fld fa0, %lo(.l622_26)(a0)
    lui a0, %hi(.l622_27)
    fld ft0, %lo(.l622_27)(a0)
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, ft0
    lui a0, %hi(.l622_28)
    fld fa0, %lo(.l622_28)(a0)
    lui a0, %hi(.l622_29)
    fld ft0, %lo(.l622_29)(a0)
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, ft0
    fmul.d fa1, fa3, fa1
    fadd.d fa4, fa1, fa4
    fmul.d fa4, fa2, fa4
    andi a0, s0, 31
    slli a0, a0, 4
    lui a1, %hi(__lasm_exp_table)
    addi a1, a1, %lo(__lasm_exp_table)
    add a0, a1, a0
    fld fa2, 0(a0)
    fld fa1, 8(a0)
    fadd.d fa5, fa5, fa4
    fadd.d fa4, fa3, fa5
    fsub.d fa3, fa3, fa4
    lui a0, %hi(.l622_6)
    fld fa0, %lo(.l622_6)(a0)
    fadd.d fa5, fa5, fa3
    srai s0, s0, 5
    fmul.d fa3, fa2, fa4
    fmul.d ft0, fa2, fa0
    fmul.d ft1, fa4, fa0
    fsub.d ft2, ft0, fa2
    fsub.d ft0, ft0, ft2
    fsub.d ft2, ft1, fa4
    fsub.d ft1, ft1, ft2
    fsub.d ft2, fa2, ft0
    fsub.d ft3, fa4, ft1
    fmul.d ft4, ft0, ft1
    fsub.d ft4, ft4, fa3
    fmul.d ft0, ft0, ft3
    fadd.d ft0, ft4, ft0
    fmul.d ft1, ft2, ft1
    fadd.d ft0, ft1, ft0
    fmul.d ft1, ft2, ft3
    fadd.d ft0, ft1, ft0
    fadd.d ft1, fa2, fa3
    fsub.d ft2, fa2, ft1
    fadd.d fa3, fa3, ft2
    fadd.d ft0, fa1, ft0
    fmul.d fa5, fa2, fa5
    fmul.d fa4, fa1, fa4
    fadd.d fa5, fa4, fa5
    fadd.d fa5, fa5, ft0
    fadd.d fa4, fa3, fa5
    fdiv.d fa5, ft1, fs1
    fmul.d fa3, fs1, fa5
    fmul.d fa2, fa5, fa0
    fmul.d fa1, fs1, fa0
    fsub.d fa0, fa2, fa5
    fsub.d fa2, fa2, fa0
    fsub.d fa0, fa1, fs1
    fsub.d fa1, fa1, fa0
    fsub.d fa0, fa5, fa2
    fsub.d ft0, fs1, fa1
    fmul.d ft2, fa1, fa2
    fsub.d ft2, ft2, fa3
    fmul.d fa2, ft0, fa2
    fadd.d fa2, fa2, ft2
    fmul.d fa1, fa1, fa0
    fadd.d fa2, fa1, fa2
    fmul.d fa1, ft0, fa0
    fadd.d fa2, fa1, fa2
    fsub.d fa3, ft1, fa3
    fsub.d fa3, fa3, fa2
    fadd.d fa4, fa4, fa3
    fmul.d fa3, fs2, fa5
    fsub.d fa4, fa4, fa3
    fdiv.d fs3, fa4, fs1
    fcvt.d.w fa4, zero
    flt.d a0, fa4, fs0
    fadd.d fs1, fa5, fs3
    beqz a0, .l622_30
    fmv.d fa0, fs1
    mv a0, s0
    j .l622_31
.l622_11:
    lui a0, %hi(.l622_12)
    fld fa4, %lo(.l622_12)(a0)
    lui a0, %hi(.l622_6)
    fld fa3, %lo(.l622_6)(a0)
    fmul.d fa4, fa5, fa4
    fmul.d fa3, fa5, fa3
    lui a0, %hi(.l622_13)
    fld fa2, %lo(.l622_13)(a0)
    fsub.d fa1, fa3, fa5
    fsub.d fa3, fa3, fa1
    fsub.d fa1, fa5, fa3
    fmul.d fa0, fa3, fa2
    lui a0, %hi(.l622_14)
    fld ft0, %lo(.l622_14)(a0)
    fsub.d fa0, fa0, fa4
    fmul.d fa2, fa1, fa2
    fadd.d fa2, fa0, fa2
    fmul.d fa3, fa3, ft0
    lui a0, %hi(.l622_15)
    fld fa0, %lo(.l622_15)(a0)
    fsub.d fa3, fa2, fa3
    fmul.d fa2, fa1, ft0
    fsub.d fa3, fa3, fa2
    fmul.d fa5, fa5, fa0
    fcvt.d.w fa2, zero
    fadd.d fa5, fa5, fa2
    fadd.d fa5, fa5, fa3
    fadd.d fa0, fa4, fa5
    fsub.d fa4, fa4, fa0
    fadd.d fa1, fa5, fa4
    call __lasm_sin
.l622_16:
    fmv.d fa5, fa0
    fli.d fa4, 0.5
    fmul.d fa4, fs1, fa4
    fround.d fa3, fa4, rdn
    fcvt.d.w fa0, zero
    flt.d a0, fs0, fa0
    feq.d a1, fa4, fa3
    bne a0, a1, .l622_32
    fneg.d fa5, fa5
.l622_32:
    flt.d a0, fa5, fa0
    beqz a0, .l622_3
    fneg.d fa0, fa0
    j .l622_3
.l622_30:
    fsub.d fs4, fa5, fs1
    fmv.d fa0, fs0
    call rint
    fmv.d fs2, fa0
    fsub.d fs0, fs0, fa0
    fabs.d fa5, fs0
    fli.d fa4, 0.25
    flt.d a0, fa4, fa5
    beqz a0, .l622_33
    lui a0, %hi(.l622_12)
    fld fa4, %lo(.l622_12)(a0)
    lui a0, %hi(.l622_6)
    fld fa3, %lo(.l622_6)(a0)
    fli.d fa2, 0.5
    fsub.d fa5, fa2, fa5
    fmul.d fa4, fa5, fa4
    fmul.d fa3, fa5, fa3
    lui a0, %hi(.l622_13)
    fld fa2, %lo(.l622_13)(a0)
    fsub.d fa1, fa3, fa5
    fsub.d fa3, fa3, fa1
    fsub.d fa1, fa5, fa3
    fmul.d fa0, fa3, fa2
    lui a0, %hi(.l622_14)
    fld ft0, %lo(.l622_14)(a0)
    fsub.d fa0, fa0, fa4
    fmul.d fa2, fa1, fa2
    fadd.d fa2, fa0, fa2
    fmul.d fa3, fa3, ft0
    lui a0, %hi(.l622_15)
    fld fa0, %lo(.l622_15)(a0)
    fsub.d fa3, fa2, fa3
    fmul.d fa2, fa1, ft0
    fsub.d fa3, fa3, fa2
    fmul.d fa5, fa5, fa0
    fcvt.d.w fa2, zero
    fadd.d fa5, fa5, fa2
    fadd.d fa5, fa5, fa3
    fadd.d fa0, fa4, fa5
    fsub.d fa4, fa4, fa0
    fadd.d fa1, fa5, fa4
    call __lasm_cos
    j .l622_34
.l622_33:
    lui a0, %hi(.l622_12)
    fld fa4, %lo(.l622_12)(a0)
    lui a0, %hi(.l622_6)
    fld fa3, %lo(.l622_6)(a0)
    fmul.d fa4, fa5, fa4
    fmul.d fa3, fa5, fa3
    lui a0, %hi(.l622_13)
    fld fa2, %lo(.l622_13)(a0)
    fsub.d fa1, fa3, fa5
    fsub.d fa3, fa3, fa1
    fsub.d fa1, fa5, fa3
    fmul.d fa0, fa3, fa2
    lui a0, %hi(.l622_14)
    fld ft0, %lo(.l622_14)(a0)
    fsub.d fa0, fa0, fa4
    fmul.d fa2, fa1, fa2
    fadd.d fa2, fa0, fa2
    fmul.d fa3, fa3, ft0
    lui a0, %hi(.l622_15)
    fld fa0, %lo(.l622_15)(a0)
    fsub.d fa3, fa2, fa3
    fmul.d fa2, fa1, ft0
    fsub.d fa3, fa3, fa2
    fmul.d fa5, fa5, fa0
    fcvt.d.w fa2, zero
    fadd.d fa5, fa5, fa2
    fadd.d fa5, fa5, fa3
    fadd.d fa0, fa4, fa5
    fsub.d fa4, fa4, fa0
    fadd.d fa1, fa5, fa4
    call __lasm_sin
.l622_34:
    fli.d fa5, 0.5
    fmul.d fa4, fs2, fa5
    fround.d fa3, fa4, rdn
    fcvt.d.w fa5, zero
    flt.d a0, fs0, fa5
    feq.d a1, fa4, fa3
    fadd.d fa4, fs3, fs4
    bne a0, a1, .l622_35
    fneg.d fa0, fa0
.l622_35:
    lui a0, %hi(.l622_6)
    fld fa3, %lo(.l622_6)(a0)
    fmul.d fa2, fs1, fa0
    fmul.d fa1, fs1, fa3
    fmul.d ft0, fa0, fa3
    fsub.d ft1, fa1, fs1
    fsub.d fa1, fa1, ft1
    fsub.d ft1, ft0, fa0
    fsub.d ft0, ft0, ft1
    fsub.d ft1, fs1, fa1
    fsub.d ft2, fa0, ft0
    fmul.d ft3, fa1, ft0
    fsub.d ft3, ft3, fa2
    fmul.d fa1, fa1, ft2
    fadd.d fa1, ft3, fa1
    fmul.d ft0, ft1, ft0
    fadd.d fa1, ft0, fa1
    fmul.d ft0, ft1, ft2
    fadd.d fa1, ft0, fa1
    fmul.d fa5, fs1, fa5
    fmul.d fa4, fa4, fa0
    fadd.d fa5, fa5, fa4
    fadd.d fa5, fa5, fa1
    lui a0, %hi(.l622_12)
    fld fa4, %lo(.l622_12)(a0)
    fadd.d fa1, fa2, fa5
    fsub.d fa2, fa2, fa1
    fadd.d fa5, fa5, fa2
    fdiv.d fa2, fa4, fa1
    fmul.d fa0, fa1, fa2
    fmul.d ft0, fa2, fa3
    fmul.d fa3, fa1, fa3
    fsub.d ft1, ft0, fa2
    fsub.d ft0, ft0, ft1
    fsub.d ft1, fa3, fa1
    fsub.d fa3, fa3, ft1
    fsub.d ft1, fa2, ft0
    fsub.d ft2, fa1, fa3
    fmul.d ft3, fa3, ft0
    fsub.d ft3, ft3, fa0
    fmul.d ft0, ft0, ft2
    fadd.d ft0, ft0, ft3
    fmul.d fa3, fa3, ft1
    fadd.d fa3, fa3, ft0
    fmul.d ft0, ft2, ft1
    lui a0, %hi(.l622_15)
    fld ft1, %lo(.l622_15)(a0)
    fadd.d fa3, ft0, fa3
    fsub.d fa4, fa4, fa0
    fsub.d fa4, fa4, fa3
    fadd.d fa4, fa4, ft1
    fmul.d fa5, fa2, fa5
    fsub.d fa5, fa4, fa5
    fdiv.d fa5, fa5, fa1
    fadd.d fa0, fa2, fa5
    neg a0, s0
.l622_31:
    lw ra, 44(sp)
    lw s0, 40(sp)
    fld fs0, 32(sp)
    fld fs1, 24(sp)
    fld fs2, 16(sp)
    fld fs3, 8(sp)
    fld fs4, 0(sp)
    addi sp, sp, 48
    tail scalbn
    .section .rodata
    .balign 8
.l622_1:
    .quad 0x3c90000000000000
.l622_4:
    .quad 0x4039000000000000
.l622_6:
    .quad 0x41a0000002000000
.l622_8:
    .quad 0x4065800000000000
.l622_9:
    .quad 0xc067000000000000
.l622_12:
    .quad 0x400921fb54442d18
.l622_13:
    .quad 0x400921fb58000000
.l622_14:
    .quad 0x3e5dde9740000000
.l622_15:
    .quad 0x3ca1a62633145c07
.l622_18:
    .quad 0x402e000000000000
.l622_21:
    .quad 0x40471547652b82fe
.l622_22:
    .quad 0xbf962e42fee00000
.l622_23:
    .quad 0xbd9a39ef35600000
.l622_24:
    .quad 0xbb993c7673007e5f
.l622_25:
    .quad 0x3f2a01a01a01a01a
.l622_26:
    .quad 0x3f56c16c16c16c17
.l622_27:
    .quad 0x3f81111111111111
.l622_28:
    .quad 0x3fa5555555555555
.l622_29:
    .quad 0x3fc5555555555555
    .balign 4

tgamma.ilp32:
    fmvp.d.x ft4, a0, a1
    fli.d fa5, inf
    flt.d a0, ft4, fa5
    flt.d a1, fa5, ft4
    or a0, a1, a0
    beqz a0, .l623_0
    addi sp, sp, -80
    sw ra, 76(sp)
    sw s0, 72(sp)
    lui a0, %hi(.l623_1)
    fld fa5, %lo(.l623_1)(a0)
    fabs.d fa4, ft4
    flt.d a0, fa4, fa5
    beqz a0, .l623_2
    fli.d fa5, 1.0
    fdiv.d fa5, fa5, ft4
.l623_3:
    lw ra, 76(sp)
    lw s0, 72(sp)
    addi sp, sp, 80
    j .l623_4
.l623_0:
    fmv.d fa5, ft4
.l623_4:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
.l623_2:
    lui a0, %hi(.l623_5)
    fld fa5, %lo(.l623_5)(a0)
    flt.d a0, ft4, fa5
    beqz a0, .l623_6
    fround.d fa5, ft4, rdn
    feq.d a0, fa5, ft4
    beqz a0, .l623_6
    fcvt.d.w fa5, zero
    flt.d a0, ft4, fa5
    fli.d fa5, nan
    bnez a0, .l623_3
    fli.d fa4, 2.0
    flt.d a0, fa4, ft4
    fli.d fa5, 1.0
    beqz a0, .l623_3
    lui a0, %hi(.l623_7)
    fld fa3, %lo(.l623_7)(a0)
    fcvt.d.w fa2, zero
    li a0, 3
.l623_8:
    fmul.d fa1, fa5, fa4
    fmul.d fa0, fa5, fa3
    fmul.d ft0, fa4, fa3
    fsub.d ft1, fa0, fa5
    fsub.d fa0, fa0, ft1
    fsub.d ft1, ft0, fa4
    fsub.d ft0, ft0, ft1
    fsub.d ft1, fa5, fa0
    fsub.d ft2, fa4, ft0
    fmul.d ft3, fa0, ft0
    fsub.d ft3, ft3, fa1
    fmul.d fa0, fa0, ft2
    fadd.d fa0, ft3, fa0
    fmul.d ft0, ft0, ft1
    fadd.d fa0, ft0, fa0
    fmul.d ft0, ft1, ft2
    fadd.d fa0, ft0, fa0
    fcvt.d.w ft0, zero
    fmul.d fa5, fa5, ft0
    fmul.d fa4, fa4, fa2
    fadd.d fa5, fa5, fa4
    fadd.d fa4, fa5, fa0
    fadd.d fa5, fa1, fa4
    fsub.d fa2, fa1, fa5
    fadd.d fa2, fa4, fa2
    fcvt.d.w fa4, a0
    flt.d a1, fa4, ft4
    addi a0, a0, 1
    bnez a1, .l623_8
    j .l623_3
.l623_6:
    lui a0, %hi(.l623_9)
    fld fa5, %lo(.l623_9)(a0)
    flt.d a0, fa5, ft4
    fli.d fa5, inf
    bnez a0, .l623_3
    lui a0, %hi(.l623_10)
    fld fa5, %lo(.l623_10)(a0)
    flt.d a0, ft4, fa5
    fsd ft4, 32(sp)
    beqz a0, .l623_11
    fmv.x.w a0, ft4
    fmvh.x.d a1, ft4
    call rint
    fmvp.d.x fa5, a0, a1
    fsd fa5, 24(sp)
    fld fa4, 32(sp)
    fsub.d fa5, fa4, fa5
    fsd fa5, 32(sp)
    fabs.d fa5, fa5
    fli.d fa4, 0.25
    flt.d a0, fa4, fa5
    beqz a0, .l623_12
    lui a0, %hi(.l623_13)
    fld fa4, %lo(.l623_13)(a0)
    lui a0, %hi(.l623_7)
    fld fa3, %lo(.l623_7)(a0)
    fli.d fa2, 0.5
    fsub.d fa5, fa2, fa5
    fmul.d fa4, fa5, fa4
    fmul.d fa3, fa5, fa3
    lui a0, %hi(.l623_14)
    fld fa2, %lo(.l623_14)(a0)
    fsub.d fa1, fa3, fa5
    fsub.d fa3, fa3, fa1
    fsub.d fa1, fa5, fa3
    fmul.d fa0, fa3, fa2
    lui a0, %hi(.l623_15)
    fld ft0, %lo(.l623_15)(a0)
    fsub.d fa0, fa0, fa4
    fmul.d fa2, fa1, fa2
    fadd.d fa2, fa0, fa2
    fmul.d fa3, fa3, ft0
    lui a0, %hi(.l623_16)
    fld fa0, %lo(.l623_16)(a0)
    fsub.d fa3, fa2, fa3
    fmul.d fa2, fa1, ft0
    fsub.d fa3, fa3, fa2
    fmul.d fa5, fa5, fa0
    fcvt.d.w fa2, zero
    fadd.d fa5, fa5, fa2
    fadd.d fa5, fa5, fa3
    fadd.d fa3, fa4, fa5
    fsd fa3, 56(sp)
    fsub.d fa4, fa4, fa3
    fadd.d fa5, fa5, fa4
    fsd fa5, 64(sp)
    addi a0, sp, 56
    call __lasm_cos
    j .l623_17
.l623_11:
    fcvt.d.w fa4, zero
    flt.d a0, ft4, fa4
    fmv.d fa5, ft4
    beqz a0, .l623_18
    fneg.d fa4, ft4
    fli.d fa3, 1.0
    fsub.d fa5, fa3, ft4
    fli.d fa2, -1.0
    fadd.d fa2, fa5, fa2
    fsub.d fa1, fa2, fa5
    fadd.d fa3, fa1, fa3
    fsub.d fa4, fa4, fa2
    fadd.d fa4, fa4, fa3
.l623_18:
    lui a0, %hi(.l623_19)
    fld fa3, %lo(.l623_19)(a0)
    flt.d a0, fa5, fa3
    fcvt.d.w ft5, zero
    fli.d ft6, 1.0
    beqz a0, .l623_20
    lui a0, %hi(.l623_7)
    fld fa2, %lo(.l623_7)(a0)
    fli.d fa1, 1.0
    fcvt.d.w ft5, zero
.l623_21:
    fmul.d fa0, ft6, fa5
    fmul.d ft0, ft6, fa2
    fmul.d ft1, fa5, fa2
    fsub.d ft2, ft0, ft6
    fsub.d ft0, ft0, ft2
    fsub.d ft2, ft1, fa5
    fsub.d ft1, ft1, ft2
    fsub.d ft2, ft6, ft0
    fsub.d ft3, fa5, ft1
    fmul.d ft4, ft0, ft1
    fsub.d ft4, ft4, fa0
    fmul.d ft0, ft0, ft3
    fadd.d ft0, ft4, ft0
    fmul.d ft1, ft2, ft1
    fadd.d ft0, ft1, ft0
    fmul.d ft1, ft2, ft3
    fadd.d ft0, ft1, ft0
    fmul.d ft1, ft6, fa4
    fmul.d ft2, ft5, fa5
    fadd.d ft1, ft2, ft1
    fadd.d ft0, ft1, ft0
    fadd.d ft6, fa0, ft0
    fsub.d fa0, fa0, ft6
    fadd.d ft5, ft0, fa0
    fadd.d fa0, fa5, fa1
    fsub.d ft0, fa0, fa5
    fsub.d ft1, fa0, ft0
    fsub.d fa5, fa5, ft1
    fsub.d ft0, fa1, ft0
    fadd.d fa5, ft0, fa5
    fcvt.d.w ft0, zero
    fadd.d fa4, fa4, ft0
    fadd.d fa4, fa4, fa5
    fadd.d fa5, fa0, fa4
    fsub.d fa0, fa0, fa5
    flt.d a0, fa5, fa3
    fadd.d fa4, fa4, fa0
    bnez a0, .l623_21
.l623_20:
    fsd ft6, 16(sp)
    fsd ft5, 24(sp)
    fsd fa5, 56(sp)
    fsd fa4, 64(sp)
    addi a0, sp, 40
    addi a1, sp, 56
    call __lasm_stirling
    fld fa5, 40(sp)
    lui a0, %hi(.l623_22)
    fld fa4, %lo(.l623_22)(a0)
    fld fa3, 48(sp)
    fmul.d fa4, fa5, fa4
    fli.d fa2, 0.5
    fadd.d fa4, fa4, fa2
    fround.d fa1, fa4, rdn
    lui a0, %hi(.l623_23)
    fld fa0, %lo(.l623_23)(a0)
    lui a0, %hi(.l623_24)
    fld ft0, %lo(.l623_24)(a0)
    fcvt.w.d s0, fa4, rdn
    fmul.d fa4, fa1, fa0
    fadd.d fa5, fa5, fa4
    fmul.d fa4, fa1, ft0
    fadd.d fa0, fa4, fa5
    fsub.d ft0, fa0, fa5
    fsub.d ft1, fa0, ft0
    lui a0, %hi(.l623_25)
    fld ft2, %lo(.l623_25)(a0)
    fsub.d fa5, fa5, ft1
    fsub.d fa4, fa4, ft0
    fadd.d fa5, fa4, fa5
    fmul.d fa4, fa1, ft2
    fadd.d fa4, fa3, fa4
    fadd.d fa5, fa4, fa5
    fadd.d fa4, fa0, fa5
    fsub.d fa3, fa0, fa4
    fadd.d fa5, fa5, fa3
    fmul.d fa3, fa4, fa4
    lui a0, %hi(.l623_26)
    fld fa1, %lo(.l623_26)(a0)
    lui a0, %hi(.l623_27)
    fld fa0, %lo(.l623_27)(a0)
    lui a0, %hi(.l623_28)
    fld ft0, %lo(.l623_28)(a0)
    fmul.d fa1, fa4, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa4, fa1
    fadd.d fa1, fa1, ft0
    lui a0, %hi(.l623_29)
    fld fa0, %lo(.l623_29)(a0)
    lui a0, %hi(.l623_30)
    fld ft0, %lo(.l623_30)(a0)
    fmul.d fa1, fa4, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa4, fa1
    fadd.d fa1, fa1, ft0
    fmul.d fa1, fa4, fa1
    fadd.d fa2, fa1, fa2
    fmul.d fa3, fa3, fa2
    andi a0, s0, 31
    slli a0, a0, 4
    lui a1, %hi(__lasm_exp_table)
    addi a1, a1, %lo(__lasm_exp_table)
    add a0, a1, a0
    fld fa2, 0(a0)
    fld fa1, 8(a0)
    fadd.d fa5, fa5, fa3
    fadd.d fa3, fa4, fa5
    fsub.d fa4, fa4, fa3
    lui a0, %hi(.l623_7)
    fld fa0, %lo(.l623_7)(a0)
    fadd.d fa5, fa5, fa4
    srai s0, s0, 5
    fmul.d fa4, fa2, fa3
    fmul.d ft0, fa2, fa0
    fmul.d ft1, fa3, fa0
    fsub.d ft2, ft0, fa2
    fsub.d ft0, ft0, ft2
    fsub.d ft2, ft1, fa3
    fsub.d ft1, ft1, ft2
    fsub.d ft2, fa2, ft0
    fsub.d ft3, fa3, ft1
    fmul.d ft4, ft0, ft1
    fsub.d ft4, ft4, fa4
    fmul.d ft0, ft0, ft3
    fadd.d ft0, ft4, ft0
    fmul.d ft1, ft2, ft1
    fadd.d ft0, ft1, ft0
    fmul.d ft1, ft2, ft3
    fadd.d ft0, ft1, ft0
    fadd.d ft1, fa2, fa4
    fsub.d ft2, fa2, ft1
    fadd.d fa4, fa4, ft2
    fadd.d ft0, fa1, ft0
    fmul.d fa5, fa2, fa5
    fmul.d fa3, fa1, fa3
    fadd.d fa5, fa3, fa5
    fadd.d fa5, fa5, ft0
    fadd.d fa4, fa4, fa5
    fld ft2, 16(sp)
    fdiv.d fa5, ft1, ft2
    fmul.d fa3, ft2, fa5
    fmul.d fa2, fa5, fa0
    fmul.d fa1, ft2, fa0
    fsub.d fa0, fa2, fa5
    fsub.d fa2, fa2, fa0
    fsub.d fa0, fa1, ft2
    fsub.d fa1, fa1, fa0
    fsub.d fa0, fa5, fa2
    fsub.d ft0, ft2, fa1
    fmv.d ft3, ft2
    fmul.d ft2, fa1, fa2
    fsub.d ft2, ft2, fa3
    fmul.d fa2, ft0, fa2
    fadd.d fa2, fa2, ft2
    fmul.d fa1, fa1, fa0
    fadd.d fa2, fa1, fa2
    fmul.d fa1, ft0, fa0
    fadd.d fa2, fa1, fa2
    fsub.d fa3, ft1, fa3
    fsub.d fa3, fa3, fa2
    fadd.d fa4, fa4, fa3
    fld fa3, 24(sp)
    fmul.d fa3, fa3, fa5
    fsub.d fa4, fa4, fa3
    fdiv.d fa2, fa4, ft3
    fcvt.d.w fa4, zero
    fld fa3, 32(sp)
    flt.d a0, fa4, fa3
    fadd.d fa4, fa5, fa2
    beqz a0, .l623_31
    fmv.x.w a0, fa4
    fmvh.x.d a1, fa4
    mv a2, s0
    j .l623_32
.l623_12:
    lui a0, %hi(.l623_13)
    fld fa4, %lo(.l623_13)(a0)
    lui a0, %hi(.l623_7)
    fld fa3, %lo(.l623_7)(a0)
    fmul.d fa4, fa5, fa4
    fmul.d fa3, fa5, fa3
    lui a0, %hi(.l623_14)
    fld fa2, %lo(.l623_14)(a0)
    fsub.d fa1, fa3, fa5
    fsub.d fa3, fa3, fa1
    fsub.d fa1, fa5, fa3
    fmul.d fa0, fa3, fa2
    lui a0, %hi(.l623_15)
    fld ft0, %lo(.l623_15)(a0)
    fsub.d fa0, fa0, fa4
    fmul.d fa2, fa1, fa2
    fadd.d fa2, fa0, fa2
    fmul.d fa3, fa3, ft0
    lui a0, %hi(.l623_16)
    fld fa0, %lo(.l623_16)(a0)
    fsub.d fa3, fa2, fa3
    fmul.d fa2, fa1, ft0
    fsub.d fa3, fa3, fa2
    fmul.d fa5, fa5, fa0
    fcvt.d.w fa2, zero
    fadd.d fa5, fa5, fa2
    fadd.d fa5, fa5, fa3
    fadd.d fa3, fa4, fa5
    fsd fa3, 56(sp)
    fsub.d fa4, fa4, fa3
    fadd.d fa5, fa5, fa4
    fsd fa5, 64(sp)
    addi a0, sp, 56
    call __lasm_sin
.l623_17:
    fmvp.d.x fa4, a0, a1
    fli.d fa5, 0.5
    fld fa3, 24(sp)
    fmul.d fa3, fa3, fa5
    fround.d fa2, fa3, rdn
    fcvt.d.w fa5, zero
    fld fa1, 32(sp)
    flt.d a0, fa1, fa5
    feq.d a1, fa3, fa2
    bne a0, a1, .l623_33
    fneg.d fa4, fa4
.l623_33:
    flt.d a0, fa4, fa5
    beqz a0, .l623_3
    fneg.d fa5, fa5
    j .l623_3
.l623_31:
    fsd fa2, 16(sp)
    fsd fa4, 24(sp)
    fsub.d fa5, fa5, fa4
    fsd fa5, 8(sp)
    fmv.x.w a0, fa3
    fmvh.x.d a1, fa3
    call rint
    fmvp.d.x fa5, a0, a1
    fsd fa5, 0(sp)
    fld fa4, 32(sp)
    fsub.d fa5, fa4, fa5
    fsd fa5, 32(sp)
    fabs.d fa5, fa5
    fli.d fa4, 0.25
    flt.d a0, fa4, fa5
    beqz a0, .l623_34
    lui a0, %hi(.l623_13)
    fld fa4, %lo(.l623_13)(a0)
    lui a0, %hi(.l623_7)
    fld fa3, %lo(.l623_7)(a0)
    fli.d fa2, 0.5
    fsub.d fa5, fa2, fa5
    fmul.d fa4, fa5, fa4
    fmul.d fa3, fa5, fa3
    lui a0, %hi(.l623_14)
    fld fa2, %lo(.l623_14)(a0)
    fsub.d fa1, fa3, fa5
    fsub.d fa3, fa3, fa1
    fsub.d fa1, fa5, fa3
    fmul.d fa0, fa3, fa2
    lui a0, %hi(.l623_15)
    fld ft0, %lo(.l623_15)(a0)
    fsub.d fa0, fa0, fa4
    fmul.d fa2, fa1, fa2
    fadd.d fa2, fa0, fa2
    fmul.d fa3, fa3, ft0
    lui a0, %hi(.l623_16)
    fld fa0, %lo(.l623_16)(a0)
    fsub.d fa3, fa2, fa3
    fmul.d fa2, fa1, ft0
    fsub.d fa3, fa3, fa2
    fmul.d fa5, fa5, fa0
    fcvt.d.w fa2, zero
    fadd.d fa5, fa5, fa2
    fadd.d fa5, fa5, fa3
    fadd.d fa3, fa4, fa5
    fsd fa3, 56(sp)
    fsub.d fa4, fa4, fa3
    fadd.d fa5, fa5, fa4
    fsd fa5, 64(sp)
    addi a0, sp, 56
    call __lasm_cos
    j .l623_35
.l623_34:
    lui a0, %hi(.l623_13)
    fld fa4, %lo(.l623_13)(a0)
    lui a0, %hi(.l623_7)
    fld fa3, %lo(.l623_7)(a0)
    fmul.d fa4, fa5, fa4
    fmul.d fa3, fa5, fa3
    lui a0, %hi(.l623_14)
    fld fa2, %lo(.l623_14)(a0)
    fsub.d fa1, fa3, fa5
    fsub.d fa3, fa3, fa1
    fsub.d fa1, fa5, fa3
    fmul.d fa0, fa3, fa2
    lui a0, %hi(.l623_15)
    fld ft0, %lo(.l623_15)(a0)
    fsub.d fa0, fa0, fa4
    fmul.d fa2, fa1, fa2
    fadd.d fa2, fa0, fa2
    fmul.d fa3, fa3, ft0
    lui a0, %hi(.l623_16)
    fld fa0, %lo(.l623_16)(a0)
    fsub.d fa3, fa2, fa3
    fmul.d fa2, fa1, ft0
    fsub.d fa3, fa3, fa2
    fmul.d fa5, fa5, fa0
    fcvt.d.w fa2, zero
    fadd.d fa5, fa5, fa2
    fadd.d fa5, fa5, fa3
    fadd.d fa3, fa4, fa5
    fsd fa3, 56(sp)
    fsub.d fa4, fa4, fa3
    fadd.d fa5, fa5, fa4
    fsd fa5, 64(sp)
    addi a0, sp, 56
    call __lasm_sin
.l623_35:
    fmvp.d.x fa5, a0, a1
    fli.d fa4, 0.5
    fld fa3, 0(sp)
    fmul.d fa3, fa3, fa4
    fround.d fa2, fa3, rdn
    fcvt.d.w fa4, zero
    fld fa1, 32(sp)
    flt.d a0, fa1, fa4
    feq.d a1, fa3, fa2
    fld fa3, 16(sp)
    fld fa2, 8(sp)
    fadd.d fa3, fa3, fa2
    bne a0, a1, .l623_36
    fneg.d fa5, fa5
.l623_36:
    lui a0, %hi(.l623_7)
    fld fa2, %lo(.l623_7)(a0)
    fld ft4, 24(sp)
    fmul.d fa1, ft4, fa5
    fmul.d fa0, ft4, fa2
    fmul.d ft0, fa5, fa2
    fsub.d ft1, fa0, ft4
    fsub.d fa0, fa0, ft1
    fsub.d ft1, ft0, fa5
    fsub.d ft0, ft0, ft1
    fsub.d ft1, ft4, fa0
    fsub.d ft2, fa5, ft0
    fmul.d ft3, fa0, ft0
    fsub.d ft3, ft3, fa1
    fmul.d fa0, fa0, ft2
    fadd.d fa0, ft3, fa0
    fmul.d ft0, ft1, ft0
    fadd.d fa0, ft0, fa0
    fmul.d ft0, ft1, ft2
    fadd.d fa0, ft0, fa0
    fmul.d fa4, ft4, fa4
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa4, fa5
    fadd.d fa5, fa5, fa0
    lui a0, %hi(.l623_13)
    fld fa4, %lo(.l623_13)(a0)
    fadd.d fa3, fa1, fa5
    fsub.d fa1, fa1, fa3
    fadd.d fa5, fa5, fa1
    fdiv.d fa1, fa4, fa3
    fmul.d fa0, fa3, fa1
    fmul.d ft0, fa1, fa2
    fmul.d fa2, fa3, fa2
    fsub.d ft1, ft0, fa1
    fsub.d ft0, ft0, ft1
    fsub.d ft1, fa2, fa3
    fsub.d fa2, fa2, ft1
    fsub.d ft1, fa1, ft0
    fsub.d ft2, fa3, fa2
    fmul.d ft3, fa2, ft0
    fsub.d ft3, ft3, fa0
    fmul.d ft0, ft0, ft2
    fadd.d ft0, ft0, ft3
    fmul.d fa2, fa2, ft1
    fadd.d fa2, fa2, ft0
    fmul.d ft0, ft2, ft1
    lui a0, %hi(.l623_16)
    fld ft1, %lo(.l623_16)(a0)
    fadd.d fa2, ft0, fa2
    fsub.d fa4, fa4, fa0
    fsub.d fa4, fa4, fa2
    fadd.d fa4, fa4, ft1
    fmul.d fa5, fa1, fa5
    fsub.d fa5, fa4, fa5
    fdiv.d fa5, fa5, fa3
    fadd.d fa5, fa1, fa5
    neg a2, s0
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
.l623_32:
    call scalbn
    fmvp.d.x fa5, a0, a1
    j .l623_3
    .section .rodata
    .balign 8
.l623_1:
    .quad 0x3c90000000000000
.l623_5:
    .quad 0x4039000000000000
.l623_7:
    .quad 0x41a0000002000000
.l623_9:
    .quad 0x4065800000000000
.l623_10:
    .quad 0xc067000000000000
.l623_13:
    .quad 0x400921fb54442d18
.l623_14:
    .quad 0x400921fb58000000
.l623_15:
    .quad 0x3e5dde9740000000
.l623_16:
    .quad 0x3ca1a62633145c07
.l623_19:
    .quad 0x402e000000000000
.l623_22:
    .quad 0x40471547652b82fe
.l623_23:
    .quad 0xbf962e42fee00000
.l623_24:
    .quad 0xbd9a39ef35600000
.l623_25:
    .quad 0xbb993c7673007e5f
.l623_26:
    .quad 0x3f2a01a01a01a01a
.l623_27:
    .quad 0x3f56c16c16c16c17
.l623_28:
    .quad 0x3f81111111111111
.l623_29:
    .quad 0x3fa5555555555555
.l623_30:
    .quad 0x3fc5555555555555
    .balign 4

lgamma_r:
    addi sp, sp, -48
    sw ra, 44(sp)
    sw s0, 40(sp)
    fsd fs0, 32(sp)
    fsd fs1, 24(sp)
    fsd fs2, 16(sp)
    fsd fs3, 8(sp)
    mv s0, a0
    fmv.d fs0, fa0
    fabs.d fa0, fa0
    fcvt.d.w fa5, zero
    flt.d a1, fs0, fa5
    li a0, -1
    bnez a1, .l624_0
    fcvt.d.w fa5, zero
    feq.d a0, fs0, fa5
    beqz a0, .l624_1
    fmvh.x.d a0, fs0
    srai a0, a0, 31
    ori a0, a0, 1
    j .l624_0
.l624_1:
    li a0, 1
.l624_0:
    fli.d fa5, inf
    flt.d a1, fa0, fa5
    sw a0, 0(s0)
    beqz a1, .l624_2
    lui a0, %hi(.l624_3)
    fld fa5, %lo(.l624_3)(a0)
    flt.d a0, fa0, fa5
    beqz a0, .l624_4
    fcvt.d.w fa5, zero
    feq.d a0, fs0, fa5
    fli.d fs3, inf
    bnez a0, .l624_5
    fclass.d a0, fs0
    andi a0, a0, 102
    beqz a0, .l624_6
    fcvt.d.w fa1, zero
    call __lasm_log
.l624_6:
    fneg.d fs3, fa0
    j .l624_5
.l624_2:
    fmul.d fs3, fs0, fs0
    j .l624_5
.l624_4:
    lui a0, %hi(.l624_7)
    fld fa5, %lo(.l624_7)(a0)
    flt.d a0, fa5, fs0
    beqz a0, .l624_8
    fclass.d a0, fs0
    andi a0, a0, 96
    beqz a0, .l624_9
    fcvt.d.w fa1, zero
    fmv.d fa0, fs0
    call __lasm_log
    j .l624_10
.l624_8:
    fcvt.d.w fa5, zero
    flt.d a0, fs0, fa5
    beqz a0, .l624_11
    fround.d fa5, fs0, rdn
    feq.d a0, fa5, fs0
    beqz a0, .l624_12
    li a0, 1
    sw a0, 0(s0)
    fli.d fs3, inf
    j .l624_5
.l624_9:
    fcvt.d.w fa5, zero
    flt.d a1, fs0, fa5
    feq.d a0, fs0, fa5
    fli.d fa0, nan
    bnez a1, .l624_13
    fmv.d fa0, fs0
.l624_13:
    beqz a0, .l624_10
    fli.d fa5, inf
    fneg.d fa0, fa5
.l624_10:
    fli.d fa5, -1.0
    fadd.d fa5, fa0, fa5
    fmul.d fs3, fa5, fs0
    j .l624_5
.l624_11:
    fli.d fa5, 1.5
    flt.d a0, fs0, fa5
    fli.d fa5, -1.0
    bnez a0, .l624_14
    fli.d fa5, 2.0
    fneg.d fa5, fa5
.l624_14:
    lui a0, %hi(.l624_15)
    fld fa4, %lo(.l624_15)(a0)
    fadd.d fa5, fa5, fs0
    fabs.d fa3, fa5
    flt.d a0, fa3, fa4
    beqz a0, .l624_16
    lui a0, %hi(.l624_17)
    fld fa4, %lo(.l624_17)(a0)
    lui a0, %hi(.l624_18)
    fld fa3, %lo(.l624_18)(a0)
    fli.d fa2, 1.5
    flt.d a0, fs0, fa2
    fmul.d fa4, fa5, fa4
    fmul.d fa3, fa5, fa3
    fsub.d fa2, fa3, fa5
    fsub.d fa3, fa3, fa2
    lui a1, %hi(.l624_19)
    fld fa2, %lo(.l624_19)(a1)
    lui a1, %hi(.l624_20)
    fld fa1, %lo(.l624_20)(a1)
    fsub.d fa0, fa5, fa3
    fmul.d ft0, fa3, fa2
    fsub.d ft0, ft0, fa4
    fmul.d fa3, fa3, fa1
    fsub.d fa3, ft0, fa3
    fmul.d fa2, fa0, fa2
    lui a1, %hi(.l624_21)
    fld ft0, %lo(.l624_21)(a1)
    fadd.d fa3, fa2, fa3
    fmul.d fa2, fa0, fa1
    fsub.d fa3, fa3, fa2
    fmul.d fa2, fa5, ft0
    fadd.d fa3, fa3, fa2
    fmul.d fa2, fa5, fa5
    lui a1, %hi(.l624_22)
    fld fa1, %lo(.l624_22)(a1)
    lui a1, %hi(.l624_23)
    fld fa0, %lo(.l624_23)(a1)
    lui a1, %hi(.l624_24)
    fld ft0, %lo(.l624_24)(a1)
    fmul.d fa1, fa5, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa5, fa1
    fadd.d fa1, fa1, ft0
    lui a1, %hi(.l624_25)
    fld fa0, %lo(.l624_25)(a1)
    lui a1, %hi(.l624_26)
    fld ft0, %lo(.l624_26)(a1)
    fmul.d fa1, fa5, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa5, fa1
    fadd.d fa1, fa1, ft0
    fmul.d fa2, fa2, fa1
    fsub.d fa3, fa2, fa3
    fsub.d fs0, fa3, fa4
    beqz a0, .l624_27
    fmv.d fs3, fs0
    j .l624_5
.l624_16:
    lui a0, %hi(.l624_28)
    fld fs3, %lo(.l624_28)(a0)
    flt.d a0, fs0, fs3
    fcvt.d.w fa1, zero
    fli.d fs1, 1.0
    fmv.d fa0, fs0
    fmv.d fs2, fa1
    beqz a0, .l624_29
    lui a0, %hi(.l624_18)
    fld fa5, %lo(.l624_18)(a0)
    fli.d fa4, 1.0
    fcvt.d.w fs2, zero
    fmv.d fa0, fs0
    fmv.d fa1, fs2
.l624_30:
    fmul.d fa3, fa0, fs1
    fmul.d fa2, fs1, fa5
    fmul.d ft0, fa0, fa5
    fsub.d ft1, fa2, fs1
    fsub.d fa2, fa2, ft1
    fsub.d ft1, ft0, fa0
    fsub.d ft0, ft0, ft1
    fsub.d ft1, fs1, fa2
    fsub.d ft2, fa0, ft0
    fmul.d ft3, ft0, fa2
    fsub.d ft3, ft3, fa3
    fmul.d fa2, fa2, ft2
    fadd.d fa2, fa2, ft3
    fmul.d ft0, ft0, ft1
    fadd.d fa2, ft0, fa2
    fmul.d ft0, ft2, ft1
    fadd.d fa2, ft0, fa2
    fmul.d ft0, fa1, fs1
    fmul.d ft1, fa0, fs2
    fadd.d ft0, ft0, ft1
    fadd.d fa2, ft0, fa2
    fadd.d fs1, fa3, fa2
    fsub.d fa3, fa3, fs1
    fadd.d fs2, fa2, fa3
    fadd.d fa3, fa0, fa4
    fsub.d fa2, fa3, fa0
    fsub.d ft0, fa3, fa2
    fsub.d fa0, fa0, ft0
    fsub.d fa2, fa4, fa2
    fadd.d fa2, fa2, fa0
    fcvt.d.w fa0, zero
    fadd.d fa1, fa1, fa0
    fadd.d fa2, fa1, fa2
    fadd.d fa0, fa3, fa2
    fsub.d fa3, fa3, fa0
    flt.d a0, fa0, fs3
    fadd.d fa1, fa2, fa3
    bnez a0, .l624_30
.l624_29:
    call __lasm_stirling
    fle.d a0, fs3, fs0
    fmv.d fs3, fa0
    bnez a0, .l624_5
    fmv.d fs0, fa1
    fmv.d fa0, fs1
    fmv.d fa1, fs2
    call __lasm_log
    fneg.d fa5, fa0
    fsub.d fa4, fs3, fa0
    fsub.d fa3, fa4, fs3
    fsub.d fa2, fa4, fa3
    fsub.d fa2, fs3, fa2
    fsub.d fa5, fa5, fa3
    fadd.d fa5, fa5, fa2
    fsub.d fa3, fs0, fa1
    j .l624_31
.l624_12:
    fmv.d fa0, fs0
    call rint
    fmv.d fs1, fa0
    fsub.d fs2, fs0, fa0
    fabs.d fa5, fs2
    fli.d fa4, 0.25
    flt.d a0, fa4, fa5
    beqz a0, .l624_32
    lui a0, %hi(.l624_33)
    fld fa4, %lo(.l624_33)(a0)
    lui a0, %hi(.l624_18)
    fld fa3, %lo(.l624_18)(a0)
    fli.d fa2, 0.5
    fsub.d fa5, fa2, fa5
    fmul.d fa4, fa5, fa4
    fmul.d fa3, fa5, fa3
    lui a0, %hi(.l624_34)
    fld fa2, %lo(.l624_34)(a0)
    fsub.d fa1, fa3, fa5
    fsub.d fa3, fa3, fa1
    fsub.d fa1, fa5, fa3
    fmul.d fa0, fa3, fa2
    lui a0, %hi(.l624_35)
    fld ft0, %lo(.l624_35)(a0)
    fsub.d fa0, fa0, fa4
    fmul.d fa2, fa1, fa2
    fadd.d fa2, fa0, fa2
    fmul.d fa3, fa3, ft0
    lui a0, %hi(.l624_36)
    fld fa0, %lo(.l624_36)(a0)
    fsub.d fa3, fa2, fa3
    fmul.d fa2, fa1, ft0
    fsub.d fa3, fa3, fa2
    fmul.d fa5, fa5, fa0
    fcvt.d.w fa2, zero
    fadd.d fa5, fa5, fa2
    fadd.d fa5, fa5, fa3
    fadd.d fa0, fa4, fa5
    fsub.d fa4, fa4, fa0
    fadd.d fa1, fa5, fa4
    call __lasm_cos
    j .l624_37
.l624_27:
    fcvt.d.w fs3, zero
    feq.d a0, fa5, fs3
    bnez a0, .l624_5
    fneg.d fa4, fa4
    fsub.d fa4, fa4, fs0
    fadd.d fs1, fa3, fa4
    fli.d fa4, 1.0
    fadd.d fa0, fa5, fa4
    fli.d fa3, -1.0
    fadd.d fa3, fa0, fa3
    fsub.d fa2, fa3, fa0
    fadd.d fa4, fa2, fa4
    fsub.d fa5, fa5, fa3
    fadd.d fa1, fa5, fa4
    call __lasm_log
    fadd.d fa5, fs0, fa0
    fsub.d fa4, fa5, fs0
    fsub.d fa3, fa5, fa4
    fsub.d fa3, fs0, fa3
    fsub.d fa4, fa0, fa4
    fadd.d fa4, fa4, fa3
    fadd.d fa3, fs1, fa1
    fadd.d fa4, fa3, fa4
    fadd.d fs3, fa5, fa4
    j .l624_5
.l624_32:
    lui a0, %hi(.l624_33)
    fld fa4, %lo(.l624_33)(a0)
    lui a0, %hi(.l624_18)
    fld fa3, %lo(.l624_18)(a0)
    fmul.d fa4, fa5, fa4
    fmul.d fa3, fa5, fa3
    lui a0, %hi(.l624_34)
    fld fa2, %lo(.l624_34)(a0)
    fsub.d fa1, fa3, fa5
    fsub.d fa3, fa3, fa1
    fsub.d fa1, fa5, fa3
    fmul.d fa0, fa3, fa2
    lui a0, %hi(.l624_35)
    fld ft0, %lo(.l624_35)(a0)
    fsub.d fa0, fa0, fa4
    fmul.d fa2, fa1, fa2
    fadd.d fa2, fa0, fa2
    fmul.d fa3, fa3, ft0
    lui a0, %hi(.l624_36)
    fld fa0, %lo(.l624_36)(a0)
    fsub.d fa3, fa2, fa3
    fmul.d fa2, fa1, ft0
    fsub.d fa3, fa3, fa2
    fmul.d fa5, fa5, fa0
    fcvt.d.w fa2, zero
    fadd.d fa5, fa5, fa2
    fadd.d fa5, fa5, fa3
    fadd.d fa0, fa4, fa5
    fsub.d fa4, fa4, fa0
    fadd.d fa1, fa5, fa4
    call __lasm_sin
.l624_37:
    fli.d fa5, 0.5
    fmul.d fa5, fs1, fa5
    fround.d fa4, fa5, rdn
    fcvt.d.w fa3, zero
    flt.d a0, fs2, fa3
    feq.d a1, fa5, fa4
    fmv.d fa5, fa0
    bne a0, a1, .l624_38
    fneg.d fa5, fa0
.l624_38:
    flt.d a0, fa5, fa3
    neg a0, a0
    ori a0, a0, 1
    sw a0, 0(s0)
    fneg.d fa1, fs0
    fli.d fa4, 1.0
    fsub.d fa5, fa4, fs0
    fli.d fa2, -1.0
    fadd.d ft0, fa5, fa2
    lui a0, %hi(.l624_28)
    fld fa2, %lo(.l624_28)(a0)
    fsub.d fa1, fa1, ft0
    fsub.d ft0, ft0, fa5
    fadd.d ft0, ft0, fa4
    flt.d a0, fa5, fa2
    fadd.d fa1, fa1, ft0
    beqz a0, .l624_39
    lui a0, %hi(.l624_18)
    fld fa3, %lo(.l624_18)(a0)
    fli.d ft0, 1.0
    fcvt.d.w ft1, zero
.l624_40:
    fmul.d ft2, fa5, fa4
    fmul.d ft3, fa4, fa3
    fmul.d ft4, fa5, fa3
    fsub.d ft5, ft3, fa4
    fsub.d ft3, ft3, ft5
    fsub.d ft5, ft4, fa5
    fsub.d ft4, ft4, ft5
    fsub.d ft5, fa4, ft3
    fsub.d ft6, fa5, ft4
    fmul.d ft7, ft4, ft3
    fsub.d ft7, ft7, ft2
    fmul.d ft3, ft3, ft6
    fadd.d ft3, ft3, ft7
    fmul.d ft4, ft4, ft5
    fadd.d ft3, ft4, ft3
    fmul.d ft4, ft6, ft5
    fadd.d ft3, ft4, ft3
    fmul.d fa4, fa1, fa4
    fmul.d ft1, fa5, ft1
    fadd.d fa4, fa4, ft1
    fadd.d ft1, fa4, ft3
    fadd.d fa4, ft2, ft1
    fsub.d ft2, ft2, fa4
    fadd.d ft1, ft1, ft2
    fadd.d ft2, fa5, ft0
    fsub.d ft3, ft2, fa5
    fsub.d ft4, ft3, ft2
    fadd.d fa5, fa5, ft4
    fsub.d ft3, ft0, ft3
    fadd.d fa5, ft3, fa5
    fcvt.d.w ft3, zero
    fadd.d fa1, fa1, ft3
    fadd.d fa1, fa1, fa5
    fadd.d fa5, ft2, fa1
    fsub.d ft2, ft2, fa5
    flt.d a0, fa5, fa2
    fadd.d fa1, fa1, ft2
    bnez a0, .l624_40
    lui a0, %hi(.l624_33)
    fld fa3, %lo(.l624_33)(a0)
    fmul.d fa3, ft1, fa3
.l624_39:
    lui a0, %hi(.l624_33)
    fld fa2, %lo(.l624_33)(a0)
    lui a0, %hi(.l624_18)
    fld ft0, %lo(.l624_18)(a0)
    fmul.d fa2, fa4, fa2
    fmul.d ft1, fa4, ft0
    lui a0, %hi(.l624_34)
    fld ft2, %lo(.l624_34)(a0)
    fsub.d ft3, ft1, fa4
    fsub.d ft1, ft1, ft3
    fsub.d ft3, fa4, ft1
    fmul.d ft4, ft1, ft2
    lui a0, %hi(.l624_35)
    fld ft5, %lo(.l624_35)(a0)
    fsub.d ft4, ft4, fa2
    fmul.d ft2, ft3, ft2
    fadd.d ft2, ft4, ft2
    fmul.d ft1, ft1, ft5
    lui a0, %hi(.l624_36)
    fld ft4, %lo(.l624_36)(a0)
    fsub.d ft1, ft2, ft1
    fmul.d ft2, ft3, ft5
    fsub.d ft1, ft1, ft2
    fmul.d fa4, fa4, ft4
    fadd.d fa4, fa4, fa3
    fadd.d fa4, fa4, ft1
    fadd.d fa3, fa2, fa4
    fsub.d fa2, fa2, fa3
    fadd.d fa4, fa4, fa2
    fabs.d fa2, fa0
    fdiv.d fa0, fa3, fa2
    fmul.d ft1, fa2, fa0
    fmul.d ft2, fa0, ft0
    fmul.d ft0, fa2, ft0
    fsub.d ft3, ft2, fa0
    fsub.d ft2, ft2, ft3
    fsub.d ft3, ft0, fa2
    fsub.d ft0, ft0, ft3
    fsub.d ft3, fa0, ft2
    fsub.d ft4, fa2, ft0
    fmul.d ft5, ft0, ft2
    fsub.d ft5, ft5, ft1
    fmul.d ft2, ft4, ft2
    fadd.d ft2, ft2, ft5
    fmul.d ft0, ft0, ft3
    fadd.d ft0, ft0, ft2
    fmul.d ft2, ft4, ft3
    fadd.d ft0, ft2, ft0
    fsub.d fa3, fa3, ft1
    fsub.d fa3, fa3, ft0
    fadd.d fa4, fa4, fa3
    fcvt.d.w fa3, zero
    fneg.d fa3, fa3
    fmul.d fa3, fa0, fa3
    fadd.d fa4, fa4, fa3
    fdiv.d fa4, fa4, fa2
    fadd.d fs0, fa0, fa4
    fsub.d fa3, fa0, fs0
    fadd.d fs1, fa4, fa3
    fmv.d fa0, fa5
    call __lasm_stirling
    fmv.d fs2, fa0
    fmv.d fs3, fa1
    fmv.d fa0, fs0
    fmv.d fa1, fs1
    call __lasm_log
    fneg.d fa5, fs2
    fsub.d fa4, fa0, fs2
    fsub.d fa3, fa4, fa0
    fsub.d fa2, fa4, fa3
    fsub.d fa2, fa0, fa2
    fsub.d fa5, fa5, fa3
    fadd.d fa5, fa5, fa2
    fsub.d fa3, fa1, fs3
.l624_31:
    fadd.d fa5, fa3, fa5
    fadd.d fs3, fa4, fa5
.l624_5:
    fmv.d fa0, fs3
    lw ra, 44(sp)
    lw s0, 40(sp)
    fld fs0, 32(sp)
    fld fs1, 24(sp)
    fld fs2, 16(sp)
    fld fs3, 8(sp)
    addi sp, sp, 48
    ret
    .section .rodata
    .balign 8
.l624_3:
    .quad 0x3c90000000000000
.l624_7:
    .quad 0x43b0000000000000
.l624_15:
    .quad 0x3f60000000000000
.l624_17:
    .quad 0x3fe2788cfc6fb619
.l624_18:
    .quad 0x41a0000002000000
.l624_19:
    .quad 0x3fe2788d00000000
.l624_20:
    .quad 0x3e3c824f38000000
.l624_21:
    .quad 0xbc56cb90701fbfab
.l624_22:
    .quad 0x3fc5b40cb100c306
.l624_23:
    .quad 0xbfca8b9c17aa6149
.l624_24:
    .quad 0x3fd151322ac7d848
.l624_25:
    .quad 0xbfd9a4d55beab2d7
.l624_26:
    .quad 0x3fea51a6625307d3
.l624_28:
    .quad 0x402e000000000000
.l624_33:
    .quad 0x400921fb54442d18
.l624_34:
    .quad 0x400921fb58000000
.l624_35:
    .quad 0x3e5dde9740000000
.l624_36:
    .quad 0x3ca1a62633145c07
    .balign 4

lgamma_r.ilp32:
    addi sp, sp, -112
    sw ra, 108(sp)
    sw s0, 104(sp)
    mv s0, a2
    fmvp.d.x ft4, a0, a1
    fabs.d fa5, ft4
    fcvt.d.w fa4, zero
    flt.d a1, ft4, fa4
    li a0, -1
    bnez a1, .l625_0
    fcvt.d.w fa4, zero
    feq.d a0, ft4, fa4
    beqz a0, .l625_1
    fmvh.x.d a0, ft4
    srai a0, a0, 31
    ori a0, a0, 1
    j .l625_0
.l625_1:
    li a0, 1
.l625_0:
    fli.d fa4, inf
    flt.d a1, fa5, fa4
    sw a0, 0(s0)
    beqz a1, .l625_2
    lui a0, %hi(.l625_3)
    fld fa4, %lo(.l625_3)(a0)
    flt.d a0, fa5, fa4
    beqz a0, .l625_4
    fcvt.d.w fa4, zero
    feq.d a0, ft4, fa4
    fli.d fa2, inf
    bnez a0, .l625_5
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    call log
    fmvp.d.x fa5, a0, a1
    fneg.d fa2, fa5
    j .l625_5
.l625_2:
    fmul.d fa2, ft4, ft4
    j .l625_5
.l625_4:
    lui a0, %hi(.l625_6)
    fld fa5, %lo(.l625_6)(a0)
    flt.d a0, fa5, ft4
    beqz a0, .l625_7
    fmv.x.w a0, ft4
    fmvh.x.d a1, ft4
    fsd ft4, 32(sp)
    call log
    fmvp.d.x fa5, a0, a1
    fli.d fa4, -1.0
    fadd.d fa5, fa5, fa4
    fld fa4, 32(sp)
    fmul.d fa2, fa5, fa4
    j .l625_5
.l625_7:
    fcvt.d.w fa5, zero
    flt.d a0, ft4, fa5
    beqz a0, .l625_8
    fround.d fa5, ft4, rdn
    feq.d a0, fa5, ft4
    beqz a0, .l625_9
    li a0, 1
    sw a0, 0(s0)
    fli.d fa2, inf
    j .l625_5
.l625_8:
    fli.d fa5, 1.5
    flt.d a0, ft4, fa5
    fli.d fa5, -1.0
    bnez a0, .l625_10
    fli.d fa5, 2.0
    fneg.d fa5, fa5
.l625_10:
    lui a0, %hi(.l625_11)
    fld fa4, %lo(.l625_11)(a0)
    fadd.d fa5, fa5, ft4
    fabs.d fa3, fa5
    flt.d a0, fa3, fa4
    beqz a0, .l625_12
    lui a0, %hi(.l625_13)
    fld fa4, %lo(.l625_13)(a0)
    lui a0, %hi(.l625_14)
    fld fa3, %lo(.l625_14)(a0)
    fli.d fa2, 1.5
    flt.d a0, ft4, fa2
    fmul.d fa4, fa5, fa4
    fmul.d fa3, fa5, fa3
    fsub.d fa2, fa3, fa5
    fsub.d fa3, fa3, fa2
    lui a1, %hi(.l625_15)
    fld fa2, %lo(.l625_15)(a1)
    lui a1, %hi(.l625_16)
    fld fa1, %lo(.l625_16)(a1)
    fsub.d fa0, fa5, fa3
    fmul.d ft0, fa3, fa2
    fsub.d ft0, ft0, fa4
    fmul.d fa3, fa3, fa1
    fsub.d fa3, ft0, fa3
    fmul.d fa2, fa0, fa2
    lui a1, %hi(.l625_17)
    fld ft0, %lo(.l625_17)(a1)
    fadd.d fa3, fa2, fa3
    fmul.d fa2, fa0, fa1
    fsub.d fa3, fa3, fa2
    fmul.d fa2, fa5, ft0
    fadd.d fa3, fa3, fa2
    fmul.d fa2, fa5, fa5
    lui a1, %hi(.l625_18)
    fld fa1, %lo(.l625_18)(a1)
    lui a1, %hi(.l625_19)
    fld fa0, %lo(.l625_19)(a1)
    lui a1, %hi(.l625_20)
    fld ft0, %lo(.l625_20)(a1)
    fmul.d fa1, fa5, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa5, fa1
    fadd.d fa1, fa1, ft0
    lui a1, %hi(.l625_21)
    fld fa0, %lo(.l625_21)(a1)
    lui a1, %hi(.l625_22)
    fld ft0, %lo(.l625_22)(a1)
    fmul.d fa1, fa5, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa5, fa1
    fadd.d fa1, fa1, ft0
    fmul.d fa2, fa2, fa1
    fsub.d fa3, fa2, fa3
    fsub.d fa1, fa3, fa4
    beqz a0, .l625_23
    fmv.d fa2, fa1
    j .l625_5
.l625_12:
    lui a0, %hi(.l625_24)
    fld ft5, %lo(.l625_24)(a0)
    flt.d a0, ft4, ft5
    fcvt.d.w ft6, zero
    fli.d ft7, 1.0
    fmv.d fa2, ft4
    fmv.d fa5, ft6
    beqz a0, .l625_25
    lui a0, %hi(.l625_14)
    fld fa4, %lo(.l625_14)(a0)
    fli.d fa3, 1.0
    fcvt.d.w fa5, zero
    fmv.d fa2, ft4
    fmv.d ft6, fa5
.l625_26:
    fmul.d fa1, ft7, fa2
    fmul.d fa0, ft7, fa4
    fmul.d ft0, fa2, fa4
    fsub.d ft1, fa0, ft7
    fsub.d fa0, fa0, ft1
    fsub.d ft1, ft0, fa2
    fsub.d ft0, ft0, ft1
    fsub.d ft1, ft7, fa0
    fsub.d ft2, fa2, ft0
    fmul.d ft3, fa0, ft0
    fsub.d ft3, ft3, fa1
    fmul.d fa0, fa0, ft2
    fadd.d fa0, ft3, fa0
    fmul.d ft0, ft1, ft0
    fadd.d fa0, ft0, fa0
    fmul.d ft0, ft1, ft2
    fadd.d fa0, ft0, fa0
    fmul.d ft0, ft7, fa5
    fmul.d ft1, ft6, fa2
    fadd.d ft0, ft1, ft0
    fadd.d fa0, ft0, fa0
    fadd.d ft7, fa1, fa0
    fsub.d fa1, fa1, ft7
    fadd.d ft6, fa0, fa1
    fadd.d fa1, fa2, fa3
    fsub.d fa0, fa1, fa2
    fsub.d ft0, fa1, fa0
    fsub.d fa2, fa2, ft0
    fsub.d fa0, fa3, fa0
    fadd.d fa2, fa0, fa2
    fcvt.d.w fa0, zero
    fadd.d fa5, fa5, fa0
    fadd.d fa5, fa5, fa2
    fadd.d fa2, fa1, fa5
    fsub.d fa1, fa1, fa2
    flt.d a0, fa2, ft5
    fadd.d fa5, fa5, fa1
    bnez a0, .l625_26
.l625_25:
    fsd ft7, 8(sp)
    fsd ft6, 16(sp)
    fsd fa2, 72(sp)
    fsd fa5, 80(sp)
    addi a0, sp, 88
    addi a1, sp, 72
    fsd ft4, 32(sp)
    fsd ft5, 24(sp)
    call __lasm_stirling
    fld fa2, 88(sp)
    fld fa5, 32(sp)
    fld fa4, 24(sp)
    fle.d a0, fa4, fa5
    bnez a0, .l625_5
    fld fa5, 8(sp)
    fmv.x.w a1, fa5
    fmvh.x.d a2, fa5
    fld fa5, 16(sp)
    fmv.x.w a3, fa5
    fmvh.x.d a4, fa5
    addi a0, sp, 72
    fsd fa2, 32(sp)
    call __lasm_log
    fld fa5, 72(sp)
    fld fa4, 80(sp)
    fneg.d fa3, fa5
    fld fa2, 96(sp)
    fld fa0, 32(sp)
    fsub.d fa5, fa0, fa5
    fsub.d fa1, fa5, fa0
    fmv.d ft0, fa0
    fsub.d fa0, fa5, fa1
    fsub.d fa0, ft0, fa0
    fsub.d fa3, fa3, fa1
    fadd.d fa3, fa3, fa0
    fsub.d fa4, fa2, fa4
    fadd.d fa4, fa4, fa3
    j .l625_27
.l625_9:
    fmv.x.w a0, ft4
    fmvh.x.d a1, ft4
    fsd ft4, 32(sp)
    call rint
    fmvp.d.x fa5, a0, a1
    fsd fa5, 16(sp)
    fld fa4, 32(sp)
    fsub.d fa5, fa4, fa5
    fsd fa5, 24(sp)
    fabs.d fa5, fa5
    fli.d fa4, 0.25
    flt.d a0, fa4, fa5
    beqz a0, .l625_28
    lui a0, %hi(.l625_29)
    fld fa4, %lo(.l625_29)(a0)
    lui a0, %hi(.l625_14)
    fld fa3, %lo(.l625_14)(a0)
    fli.d fa2, 0.5
    fsub.d fa5, fa2, fa5
    fmul.d fa4, fa5, fa4
    fmul.d fa3, fa5, fa3
    lui a0, %hi(.l625_30)
    fld fa2, %lo(.l625_30)(a0)
    fsub.d fa1, fa3, fa5
    fsub.d fa3, fa3, fa1
    fsub.d fa1, fa5, fa3
    fmul.d fa0, fa3, fa2
    lui a0, %hi(.l625_31)
    fld ft0, %lo(.l625_31)(a0)
    fsub.d fa0, fa0, fa4
    fmul.d fa2, fa1, fa2
    fadd.d fa2, fa0, fa2
    fmul.d fa3, fa3, ft0
    lui a0, %hi(.l625_32)
    fld fa0, %lo(.l625_32)(a0)
    fsub.d fa3, fa2, fa3
    fmul.d fa2, fa1, ft0
    fsub.d fa3, fa3, fa2
    fmul.d fa5, fa5, fa0
    fcvt.d.w fa2, zero
    fadd.d fa5, fa5, fa2
    fadd.d fa5, fa5, fa3
    fadd.d fa3, fa4, fa5
    fsd fa3, 88(sp)
    fsub.d fa4, fa4, fa3
    fadd.d fa5, fa5, fa4
    fsd fa5, 96(sp)
    addi a0, sp, 88
    call __lasm_cos
    j .l625_33
.l625_23:
    fcvt.d.w fa2, zero
    feq.d a0, fa5, fa2
    bnez a0, .l625_5
    fneg.d fa4, fa4
    fsub.d fa4, fa4, fa1
    fadd.d fa4, fa3, fa4
    fsd fa4, 32(sp)
    fli.d fa4, 1.0
    fadd.d fa3, fa5, fa4
    fli.d fa2, -1.0
    fadd.d fa2, fa3, fa2
    fsd fa1, 24(sp)
    fsub.d fa1, fa2, fa3
    fadd.d fa4, fa1, fa4
    fsub.d fa5, fa5, fa2
    fadd.d fa5, fa5, fa4
    fmv.x.w a3, fa5
    fmvh.x.d a4, fa5
    fmv.x.w a1, fa3
    fmvh.x.d a2, fa3
    addi a0, sp, 40
    call __lasm_log
    fld fa5, 40(sp)
    fld fa2, 24(sp)
    fadd.d fa4, fa2, fa5
    fsub.d fa3, fa4, fa2
    fmv.d fa0, fa2
    fsub.d fa2, fa4, fa3
    fld fa1, 48(sp)
    fsub.d fa2, fa0, fa2
    fsub.d fa5, fa5, fa3
    fadd.d fa5, fa5, fa2
    fld fa3, 32(sp)
    fadd.d fa3, fa3, fa1
    fadd.d fa5, fa3, fa5
    fadd.d fa2, fa4, fa5
    j .l625_5
.l625_28:
    lui a0, %hi(.l625_29)
    fld fa4, %lo(.l625_29)(a0)
    lui a0, %hi(.l625_14)
    fld fa3, %lo(.l625_14)(a0)
    fmul.d fa4, fa5, fa4
    fmul.d fa3, fa5, fa3
    lui a0, %hi(.l625_30)
    fld fa2, %lo(.l625_30)(a0)
    fsub.d fa1, fa3, fa5
    fsub.d fa3, fa3, fa1
    fsub.d fa1, fa5, fa3
    fmul.d fa0, fa3, fa2
    lui a0, %hi(.l625_31)
    fld ft0, %lo(.l625_31)(a0)
    fsub.d fa0, fa0, fa4
    fmul.d fa2, fa1, fa2
    fadd.d fa2, fa0, fa2
    fmul.d fa3, fa3, ft0
    lui a0, %hi(.l625_32)
    fld fa0, %lo(.l625_32)(a0)
    fsub.d fa3, fa2, fa3
    fmul.d fa2, fa1, ft0
    fsub.d fa3, fa3, fa2
    fmul.d fa5, fa5, fa0
    fcvt.d.w fa2, zero
    fadd.d fa5, fa5, fa2
    fadd.d fa5, fa5, fa3
    fadd.d fa3, fa4, fa5
    fsd fa3, 88(sp)
    fsub.d fa4, fa4, fa3
    fadd.d fa5, fa5, fa4
    fsd fa5, 96(sp)
    addi a0, sp, 88
    call __lasm_sin
.l625_33:
    fmvp.d.x fa5, a0, a1
    fli.d fa4, 0.5
    fld fa3, 16(sp)
    fmul.d fa4, fa3, fa4
    fround.d fa3, fa4, rdn
    fcvt.d.w fa1, zero
    fld fa2, 24(sp)
    flt.d a0, fa2, fa1
    feq.d a1, fa4, fa3
    fmv.d fa4, fa5
    fld fa0, 32(sp)
    bne a0, a1, .l625_34
    fneg.d fa4, fa5
.l625_34:
    flt.d a0, fa4, fa1
    neg a0, a0
    ori a0, a0, 1
    sw a0, 0(s0)
    fneg.d fa3, fa0
    fli.d fa2, 1.0
    fsub.d fa4, fa2, fa0
    fli.d fa0, -1.0
    fadd.d ft0, fa4, fa0
    lui a0, %hi(.l625_24)
    fld fa0, %lo(.l625_24)(a0)
    fsub.d fa3, fa3, ft0
    fsub.d ft0, ft0, fa4
    fadd.d ft0, ft0, fa2
    flt.d a0, fa4, fa0
    fadd.d fa3, fa3, ft0
    beqz a0, .l625_35
    lui a0, %hi(.l625_14)
    fld fa1, %lo(.l625_14)(a0)
    fli.d ft0, 1.0
    fcvt.d.w ft1, zero
.l625_36:
    fmul.d ft2, fa2, fa4
    fmul.d ft3, fa2, fa1
    fmul.d ft4, fa4, fa1
    fsub.d ft5, ft3, fa2
    fsub.d ft3, ft3, ft5
    fsub.d ft5, ft4, fa4
    fsub.d ft4, ft4, ft5
    fsub.d ft5, fa2, ft3
    fsub.d ft6, fa4, ft4
    fmul.d ft7, ft3, ft4
    fsub.d ft7, ft7, ft2
    fmul.d ft3, ft3, ft6
    fadd.d ft3, ft7, ft3
    fmul.d ft4, ft5, ft4
    fadd.d ft3, ft4, ft3
    fmul.d ft4, ft5, ft6
    fadd.d ft3, ft4, ft3
    fmul.d fa2, fa2, fa3
    fmul.d ft1, ft1, fa4
    fadd.d fa2, ft1, fa2
    fadd.d ft1, fa2, ft3
    fadd.d fa2, ft2, ft1
    fsub.d ft2, ft2, fa2
    fadd.d ft1, ft1, ft2
    fadd.d ft2, fa4, ft0
    fsub.d ft3, ft2, fa4
    fsub.d ft4, ft3, ft2
    fadd.d fa4, fa4, ft4
    fsub.d ft3, ft0, ft3
    fadd.d fa4, ft3, fa4
    fcvt.d.w ft3, zero
    fadd.d fa3, fa3, ft3
    fadd.d fa3, fa3, fa4
    fadd.d fa4, ft2, fa3
    fsub.d ft2, ft2, fa4
    flt.d a0, fa4, fa0
    fadd.d fa3, fa3, ft2
    bnez a0, .l625_36
    lui a0, %hi(.l625_29)
    fld fa1, %lo(.l625_29)(a0)
    fmul.d fa1, ft1, fa1
.l625_35:
    lui a0, %hi(.l625_29)
    fld fa0, %lo(.l625_29)(a0)
    lui a0, %hi(.l625_14)
    fld ft0, %lo(.l625_14)(a0)
    fmul.d fa0, fa2, fa0
    fmul.d ft1, fa2, ft0
    lui a0, %hi(.l625_30)
    fld ft2, %lo(.l625_30)(a0)
    fsub.d ft3, ft1, fa2
    fsub.d ft1, ft1, ft3
    fsub.d ft3, fa2, ft1
    fmul.d ft4, ft1, ft2
    lui a0, %hi(.l625_31)
    fld ft5, %lo(.l625_31)(a0)
    fsub.d ft4, ft4, fa0
    fmul.d ft2, ft3, ft2
    fadd.d ft2, ft4, ft2
    fmul.d ft1, ft1, ft5
    lui a0, %hi(.l625_32)
    fld ft4, %lo(.l625_32)(a0)
    fsub.d ft1, ft2, ft1
    fmul.d ft2, ft3, ft5
    fsub.d ft1, ft1, ft2
    fmul.d fa2, fa2, ft4
    fadd.d fa2, fa2, fa1
    fadd.d fa2, fa2, ft1
    fadd.d fa1, fa0, fa2
    fsub.d fa0, fa0, fa1
    fadd.d fa2, fa2, fa0
    fabs.d fa5, fa5
    fdiv.d fa0, fa1, fa5
    fmul.d ft1, fa5, fa0
    fmul.d ft2, fa0, ft0
    fmul.d ft0, fa5, ft0
    fsub.d ft3, ft2, fa0
    fsub.d ft2, ft2, ft3
    fsub.d ft3, ft0, fa5
    fsub.d ft0, ft0, ft3
    fsub.d ft3, fa0, ft2
    fsub.d ft4, fa5, ft0
    fmul.d ft5, ft0, ft2
    fsub.d ft5, ft5, ft1
    fmul.d ft2, ft4, ft2
    fadd.d ft2, ft2, ft5
    fmul.d ft0, ft0, ft3
    fadd.d ft0, ft0, ft2
    fmul.d ft2, ft4, ft3
    fadd.d ft0, ft2, ft0
    fsub.d fa1, fa1, ft1
    fsub.d fa1, fa1, ft0
    fadd.d fa2, fa2, fa1
    fcvt.d.w fa1, zero
    fneg.d fa1, fa1
    fmul.d fa1, fa0, fa1
    fadd.d fa2, fa2, fa1
    fdiv.d fa5, fa2, fa5
    fadd.d fa2, fa0, fa5
    fsd fa2, 32(sp)
    fsub.d fa2, fa0, fa2
    fadd.d fa5, fa5, fa2
    fsd fa5, 24(sp)
    fsd fa4, 72(sp)
    fsd fa3, 80(sp)
    addi a0, sp, 88
    addi a1, sp, 72
    call __lasm_stirling
    fld fa5, 24(sp)
    fmv.x.w a3, fa5
    fmvh.x.d a4, fa5
    fld fa5, 32(sp)
    fmv.x.w a1, fa5
    fmvh.x.d a2, fa5
    addi a0, sp, 56
    call __lasm_log
    fld fa5, 88(sp)
    fld fa4, 56(sp)
    fneg.d fa3, fa5
    fld fa2, 96(sp)
    fsub.d fa5, fa4, fa5
    fsub.d fa1, fa5, fa4
    fsub.d fa0, fa5, fa1
    fld ft0, 64(sp)
    fsub.d fa4, fa4, fa0
    fsub.d fa3, fa3, fa1
    fadd.d fa4, fa3, fa4
    fsub.d fa3, ft0, fa2
    fadd.d fa4, fa3, fa4
.l625_27:
    fadd.d fa2, fa5, fa4
.l625_5:
    fmv.x.w a0, fa2
    fmvh.x.d a1, fa2
    lw ra, 108(sp)
    lw s0, 104(sp)
    addi sp, sp, 112
    ret
    .section .rodata
    .balign 8
.l625_3:
    .quad 0x3c90000000000000
.l625_6:
    .quad 0x43b0000000000000
.l625_11:
    .quad 0x3f60000000000000
.l625_13:
    .quad 0x3fe2788cfc6fb619
.l625_14:
    .quad 0x41a0000002000000
.l625_15:
    .quad 0x3fe2788d00000000
.l625_16:
    .quad 0x3e3c824f38000000
.l625_17:
    .quad 0xbc56cb90701fbfab
.l625_18:
    .quad 0x3fc5b40cb100c306
.l625_19:
    .quad 0xbfca8b9c17aa6149
.l625_20:
    .quad 0x3fd151322ac7d848
.l625_21:
    .quad 0xbfd9a4d55beab2d7
.l625_22:
    .quad 0x3fea51a6625307d3
.l625_24:
    .quad 0x402e000000000000
.l625_29:
    .quad 0x400921fb54442d18
.l625_30:
    .quad 0x400921fb58000000
.l625_31:
    .quad 0x3e5dde9740000000
.l625_32:
    .quad 0x3ca1a62633145c07
    .balign 4

lgamma:
    lui a0, %hi(signgam)
    addi a0, a0, %lo(signgam)
    tail lgamma_r

lgamma.ilp32:
    lui a2, %hi(signgam)
    addi a2, a2, %lo(signgam)
    tail lgamma_r

__lasm_bessel:
    addi sp, sp, -112
    sw ra, 108(sp)
    sw s0, 104(sp)
    sw s1, 100(sp)
    fsd fs0, 88(sp)
    fsd fs1, 80(sp)
    fsd fs2, 72(sp)
    fsd fs3, 64(sp)
    fsd fs4, 56(sp)
    fsd fs5, 48(sp)
    fsd fs6, 40(sp)
    fsd fs7, 32(sp)
    fsd fs8, 24(sp)
    lui a2, %hi(.l628_0)
    fld fa5, %lo(.l628_0)(a2)
    fmv.d fs0, fa0
    flt.d a2, fa0, fa5
    mv s1, a1
    mv s0, a0
    beqz a2, .l628_1
    lui a0, %hi(.l628_2)
    fld fa5, %lo(.l628_2)(a0)
    fli.d fa4, 0.5
    fmul.d fa0, fs0, fa4
    fmul.d fa4, fa0, fa0
    fmul.d fa3, fa0, fa5
    fsub.d fa2, fa3, fa0
    fsub.d fa3, fa3, fa2
    fsub.d fa1, fa0, fa3
    fmul.d fa2, fa3, fa3
    fsub.d fa2, fa2, fa4
    fmul.d fa3, fa3, fa1
    fadd.d fa2, fa2, fa3
    fadd.d fa2, fa3, fa2
    fmul.d fa1, fa1, fa1
    fli.d fa3, 1.0
    fcvt.d.w ft4, zero
    fli.d ft5, 1.0
    fmv.d fs2, ft4
    beqz s0, .l628_3
    fmv.d ft5, fa0
    fmv.d fs2, fa0
.l628_3:
    fadd.d fa2, fa1, fa2
    fmul.d fa1, fa4, fa5
    fsub.d ft0, fa1, fa4
    fsub.d fa1, fa1, ft0
    lui a0, %hi(.l628_4)
    fld ft0, %lo(.l628_4)(a0)
    fsub.d ft1, fa4, fa1
    li a2, 2
    li a0, 90
    fmv.d fs4, ft4
    fmv.d fs1, ft5
    fmv.d fs3, ft4
    fmv.d ft2, ft4
    fmv.d ft3, ft4
.l628_5:
    mv a1, a2
    addi a2, a2, -1
    fcvt.d.w ft7, a2
    fcvt.d.w ft6, zero
    fdiv.d fa6, fa3, ft7
    fmul.d fa7, fa6, ft7
    fmul.d ft8, fa6, fa5
    fmul.d ft9, ft7, fa5
    fsub.d ft10, ft8, fa6
    fsub.d ft8, ft8, ft10
    fsub.d ft10, ft9, ft7
    fsub.d ft9, ft9, ft10
    fsub.d ft10, fa6, ft8
    fsub.d ft11, ft7, ft9
    fmul.d fs5, ft9, ft8
    fsub.d fs5, fs5, fa7
    fmul.d ft8, ft8, ft11
    fadd.d ft8, ft8, fs5
    fmul.d ft9, ft9, ft10
    fadd.d ft8, ft9, ft8
    fmul.d ft9, ft11, ft10
    fadd.d ft8, ft9, ft8
    fsub.d fa7, fa3, fa7
    fsub.d fa7, fa7, ft8
    fmul.d ft8, fa6, ft6
    fsub.d fa7, fa7, ft8
    fdiv.d fa7, fa7, ft7
    fadd.d ft8, fa6, fa7
    fsub.d fa6, fa6, ft8
    fadd.d fa6, fa7, fa6
    fadd.d fa7, ft2, ft8
    fsub.d ft9, fa7, ft2
    fsub.d ft10, fa7, ft9
    fsub.d ft2, ft2, ft10
    fsub.d ft8, ft8, ft9
    fadd.d ft2, ft8, ft2
    fadd.d ft3, ft3, fa6
    fadd.d ft3, ft3, ft2
    fadd.d ft2, fa7, ft3
    fsub.d fa6, fa7, ft2
    fadd.d ft3, ft3, fa6
    fmv.d fa6, ft2
    fmv.d fa7, ft3
    beqz s0, .l628_6
    fadd.d fa6, ft2, ft2
    fsub.d fa7, fa6, ft2
    fsub.d ft8, fa6, fa7
    fsub.d ft8, ft2, ft8
    fsub.d fa7, ft2, fa7
    fadd.d fa7, fa7, ft8
    fadd.d ft8, ft3, ft3
    fadd.d fa7, ft8, fa7
    fadd.d ft8, fa6, fa7
    fsub.d fa6, fa6, ft8
    fadd.d fa6, fa7, fa6
    fcvt.d.w fa7, a1
    fdiv.d ft9, fa3, fa7
    fmul.d ft10, ft9, fa7
    fmul.d ft11, ft9, fa5
    fmul.d fs5, fa7, fa5
    fsub.d fs6, ft11, ft9
    fsub.d ft11, ft11, fs6
    fsub.d fs6, fs5, fa7
    fsub.d fs5, fs5, fs6
    fsub.d fs6, ft9, ft11
    fsub.d fs7, fa7, fs5
    fmul.d fs8, fs5, ft11
    fsub.d fs8, fs8, ft10
    fmul.d ft11, ft11, fs7
    fadd.d ft11, ft11, fs8
    fmul.d fs5, fs5, fs6
    fadd.d ft11, fs5, ft11
    fmul.d fs5, fs7, fs6
    fadd.d ft11, fs5, ft11
    fsub.d ft10, fa3, ft10
    fsub.d ft10, ft10, ft11
    fcvt.d.w ft11, zero
    fneg.d ft11, ft11
    fmul.d ft11, ft9, ft11
    fadd.d ft10, ft10, ft11
    fdiv.d fa7, ft10, fa7
    fadd.d ft10, ft9, fa7
    fsub.d ft9, ft9, ft10
    fadd.d fa7, fa7, ft9
    fadd.d ft9, ft10, ft8
    fsub.d ft11, ft9, ft8
    fsub.d fs5, ft9, ft11
    fsub.d ft8, ft8, fs5
    fsub.d ft10, ft10, ft11
    fadd.d ft8, ft10, ft8
    fadd.d fa6, fa7, fa6
    fadd.d fa7, fa6, ft8
    fadd.d fa6, ft9, fa7
    fsub.d ft8, ft9, fa6
    fadd.d fa7, fa7, ft8
.l628_6:
    fmul.d ft8, fa4, ft5
    fmul.d ft9, ft5, fa5
    fsub.d ft10, ft9, ft5
    fsub.d ft9, ft9, ft10
    fsub.d ft10, ft5, ft9
    fmul.d ft11, fa1, ft9
    fsub.d ft11, ft11, ft8
    fmul.d ft9, ft1, ft9
    fadd.d ft9, ft9, ft11
    fmul.d ft11, fa1, ft10
    fadd.d ft9, ft11, ft9
    fmul.d ft10, ft1, ft10
    fadd.d ft9, ft10, ft9
    fmul.d ft5, fa2, ft5
    fmul.d ft4, fa4, ft4
    fadd.d ft4, ft5, ft4
    fadd.d ft4, ft4, ft9
    fadd.d ft5, ft8, ft4
    fsub.d ft8, ft8, ft5
    fadd.d ft4, ft4, ft8
    fneg.d ft7, ft7
    add a2, a2, s0
    fcvt.d.w ft8, a2
    fmul.d ft7, ft7, ft8
    fdiv.d ft8, ft5, ft7
    fmul.d ft9, ft7, ft8
    fmul.d ft10, ft8, fa5
    fmul.d ft11, ft7, fa5
    fsub.d fs5, ft10, ft8
    fsub.d ft10, ft10, fs5
    fsub.d fs5, ft11, ft7
    fsub.d ft11, ft11, fs5
    fsub.d fs5, ft8, ft10
    fsub.d fs6, ft7, ft11
    fmul.d fs7, ft11, ft10
    fsub.d fs7, fs7, ft9
    fmul.d ft10, fs6, ft10
    fadd.d ft10, ft10, fs7
    fmul.d ft11, ft11, fs5
    fadd.d ft10, ft11, ft10
    fmul.d ft11, fs6, fs5
    fadd.d ft10, ft11, ft10
    fsub.d ft5, ft5, ft9
    fsub.d ft5, ft5, ft10
    fadd.d ft4, ft4, ft5
    fmul.d ft5, ft8, ft6
    fsub.d ft4, ft4, ft5
    fdiv.d ft4, ft4, ft7
    fadd.d ft5, ft8, ft4
    fsub.d ft6, ft8, ft5
    fadd.d ft4, ft4, ft6
    beqz s1, .l628_7
    fmul.d ft6, ft5, fa6
    fmul.d ft7, ft5, fa5
    fmul.d ft8, fa6, fa5
    fsub.d ft9, ft7, ft5
    fsub.d ft7, ft7, ft9
    fsub.d ft9, ft8, fa6
    fsub.d ft8, ft8, ft9
    fsub.d ft9, ft5, ft7
    fsub.d ft10, fa6, ft8
    fmul.d ft11, ft7, ft8
    fsub.d ft11, ft11, ft6
    fmul.d ft7, ft7, ft10
    fadd.d ft7, ft11, ft7
    fmul.d ft8, ft9, ft8
    fadd.d ft7, ft8, ft7
    fmul.d ft8, ft9, ft10
    fadd.d ft7, ft8, ft7
    fmul.d fa7, ft5, fa7
    fmul.d fa6, ft4, fa6
    fadd.d fa6, fa6, fa7
    fadd.d ft7, fa6, ft7
    fadd.d fa6, ft6, ft7
    fsub.d ft6, ft6, fa6
    fadd.d ft6, ft7, ft6
    fadd.d ft7, fs2, fa6
    fsub.d fa7, ft7, fs2
    fsub.d ft8, ft7, fa7
    fsub.d ft8, fs2, ft8
    fsub.d fa6, fa6, fa7
    fadd.d fa6, fa6, ft8
    fadd.d ft6, fs3, ft6
    fadd.d ft6, ft6, fa6
    fadd.d fs2, ft7, ft6
    fsub.d ft7, ft7, fs2
    fadd.d fs3, ft6, ft7
.l628_7:
    fadd.d ft6, fs1, ft5
    fsub.d ft7, ft6, fs1
    fsub.d fa6, ft6, ft7
    fsub.d fa6, fs1, fa6
    fsub.d ft7, ft5, ft7
    fadd.d ft7, ft7, fa6
    fadd.d fa6, fs4, ft4
    fadd.d ft7, fa6, ft7
    fadd.d fs1, ft6, ft7
    fsub.d ft6, ft6, fs1
    fabs.d fa6, ft5
    flt.d a2, fa6, ft0
    fadd.d fs4, ft7, ft6
    bnez a2, .l628_8
    addi a2, a1, 1
    bne a1, a0, .l628_5
.l628_8:
    beqz s1, .l628_9
    fcvt.d.w fa1, zero
    call __lasm_log
    lui a0, %hi(.l628_10)
    fld fa5, %lo(.l628_10)(a0)
    fadd.d fa4, fa0, fa5
    fsub.d fa3, fa4, fa0
    fsub.d fa2, fa4, fa3
    lui a0, %hi(.l628_11)
    fld ft0, %lo(.l628_11)(a0)
    fsub.d fa2, fa0, fa2
    fsub.d fa5, fa5, fa3
    fadd.d fa5, fa5, fa2
    fadd.d fa3, fa1, ft0
    fadd.d fa3, fa3, fa5
    fadd.d fa2, fa4, fa3
    lui a0, %hi(.l628_2)
    fld fa5, %lo(.l628_2)(a0)
    fsub.d fa4, fa4, fa2
    fadd.d fa4, fa3, fa4
    fmul.d fa1, fs1, fa2
    fmul.d fa3, fs1, fa5
    fmul.d fa0, fa2, fa5
    fsub.d ft0, fa3, fs1
    fsub.d fa3, fa3, ft0
    fsub.d ft0, fa0, fa2
    fsub.d fa0, fa0, ft0
    fsub.d ft0, fs1, fa3
    fsub.d ft1, fa2, fa0
    fmul.d ft2, fa3, fa0
    fsub.d ft2, ft2, fa1
    fmul.d fa3, fa3, ft1
    fadd.d fa3, ft2, fa3
    fmul.d fa0, ft0, fa0
    fadd.d fa3, fa0, fa3
    fmul.d fa0, ft0, ft1
    fadd.d fa3, fa0, fa3
    fmul.d fa4, fs1, fa4
    fmul.d fa2, fs4, fa2
    fadd.d fa4, fa2, fa4
    fadd.d fa4, fa4, fa3
    fadd.d fa3, fa1, fa4
    fsub.d fa2, fa1, fa3
    fadd.d fa4, fa4, fa2
    beqz s0, .l628_12
    fli.d fa2, 0.5
    fmul.d fa1, fs2, fa2
    fadd.d fa0, fa1, fa1
    fmul.d ft0, fa1, fa5
    fsub.d ft1, ft0, fa1
    fsub.d ft0, ft0, ft1
    fsub.d ft1, fa1, ft0
    fadd.d ft2, ft0, ft0
    fsub.d ft2, ft2, fa0
    fcvt.d.w ft3, zero
    fmul.d ft0, ft0, ft3
    fadd.d ft0, ft0, ft2
    fadd.d ft2, ft1, ft1
    fadd.d ft0, ft2, ft0
    fmul.d ft1, ft1, ft3
    fadd.d ft0, ft1, ft0
    fsub.d fa0, fs2, fa0
    fsub.d fa0, fa0, ft0
    fadd.d fa0, fs3, fa0
    fmul.d ft0, fa1, ft3
    fsub.d fa0, fa0, ft0
    fmul.d fa2, fa0, fa2
    fadd.d fa0, fa1, fa2
    fsub.d fa1, fa1, fa0
    fadd.d fa2, fa2, fa1
    fli.d fa1, 1.0
    fdiv.d ft0, fa1, fs0
    fmul.d ft1, ft0, fs0
    fmul.d ft2, ft0, fa5
    fmul.d ft4, fs0, fa5
    fsub.d ft5, ft2, ft0
    fsub.d ft2, ft2, ft5
    fsub.d ft5, ft4, fs0
    fsub.d ft4, ft4, ft5
    fsub.d ft5, ft0, ft2
    fsub.d ft6, fs0, ft4
    fmul.d ft7, ft4, ft2
    fsub.d ft7, ft7, ft1
    fmul.d ft2, ft2, ft6
    fadd.d ft2, ft2, ft7
    fmul.d ft4, ft4, ft5
    fadd.d ft2, ft4, ft2
    fmul.d ft4, ft6, ft5
    fadd.d ft2, ft4, ft2
    fsub.d fa1, fa1, ft1
    fsub.d fa1, fa1, ft2
    fmul.d ft1, ft0, ft3
    fsub.d fa1, fa1, ft1
    fdiv.d fa1, fa1, fs0
    fadd.d ft1, ft0, fa1
    fsub.d ft0, ft0, ft1
    fadd.d fa1, fa1, ft0
    fadd.d ft0, ft1, fa0
    fsub.d ft2, ft0, fa0
    fsub.d ft3, ft0, ft2
    fsub.d fa0, fa0, ft3
    fsub.d ft1, ft1, ft2
    fadd.d fa0, ft1, fa0
    fadd.d fa2, fa1, fa2
    fadd.d fa2, fa2, fa0
    fadd.d fs2, ft0, fa2
    fsub.d fa1, ft0, fs2
    fadd.d fs3, fa2, fa1
.l628_12:
    fneg.d fa2, fs2
    fsub.d fa1, fa3, fs2
    fsub.d fa0, fa1, fa3
    fsub.d ft0, fa1, fa0
    fsub.d fa3, fa3, ft0
    fsub.d fa2, fa2, fa0
    fadd.d fa3, fa2, fa3
    fsub.d fa4, fa4, fs3
    fadd.d fa4, fa4, fa3
    lui a0, %hi(.l628_13)
    fld fa3, %lo(.l628_13)(a0)
    fadd.d fa2, fa1, fa4
    fsub.d fa1, fa1, fa2
    fadd.d fa4, fa4, fa1
    fdiv.d fa1, fa2, fa3
    fmul.d fa0, fa1, fa3
    fmul.d fa5, fa1, fa5
    fsub.d ft0, fa5, fa1
    fsub.d fa5, fa5, ft0
    lui a0, %hi(.l628_14)
    fld ft0, %lo(.l628_14)(a0)
    lui a0, %hi(.l628_15)
    fld ft1, %lo(.l628_15)(a0)
    fsub.d ft2, fa1, fa5
    fmul.d ft3, fa5, ft0
    fsub.d ft3, ft3, fa0
    fmul.d fa5, fa5, ft1
    fsub.d fa5, ft3, fa5
    fmul.d ft0, ft2, ft0
    fadd.d fa5, ft0, fa5
    fmul.d ft0, ft2, ft1
    fsub.d fa5, fa5, ft0
    lui a0, %hi(.l628_16)
    fld ft0, %lo(.l628_16)(a0)
    fsub.d fa2, fa2, fa0
    fsub.d fa5, fa2, fa5
    fadd.d fa5, fa4, fa5
    fmul.d fa4, fa1, ft0
    fadd.d fa5, fa5, fa4
    fdiv.d fa5, fa5, fa3
    fadd.d fs1, fa1, fa5
    j .l628_9
.l628_1:
    lui a0, %hi(.l628_17)
    fld fa5, %lo(.l628_17)(a0)
    flt.d a0, fs0, fa5
    fcvt.d.w fs1, zero
    fli.d fs2, 1.0
    beqz a0, .l628_18
    slli a0, s0, 2
    fcvt.d.w fa5, a0
    fcvt.d.w fs1, zero
    fli.d fa3, 1.0
    li a0, 1
    li a1, 8
    lui a2, %hi(.l628_19)
    fld fa4, %lo(.l628_19)(a2)
    li a2, 60
    li a3, 1
.l628_20:
    fcvt.d.w fa2, a0
    fmul.d fa2, fa2, fa2
    fsub.d fa2, fa5, fa2
    fmul.d fa2, fa3, fa2
    fcvt.d.w fa1, a1
    fmul.d fa1, fa1, fs0
    fabs.d fa0, fa3
    fdiv.d fa3, fa2, fa1
    fabs.d fa2, fa3
    flt.d a4, fa0, fa2
    bnez a4, .l628_18
    flt.d a4, fa2, fa4
    bnez a4, .l628_18
    andi a4, a3, 2
    fmv.d fa2, fa3
    beqz a4, .l628_21
    fneg.d fa2, fa3
.l628_21:
    andi a4, a3, 1
    fcvt.d.w fa1, zero
    fneg.d fa1, fa1
    fmv.d fa0, fa2
    beqz a4, .l628_22
    fmv.d fa0, fa1
.l628_22:
    beqz a4, .l628_23
    fmv.d fa1, fa2
.l628_23:
    fadd.d fs2, fs2, fa0
    fadd.d fs1, fs1, fa1
    addi a3, a3, 1
    addi a0, a0, 2
    addi a1, a1, 8
    bne a3, a2, .l628_20
.l628_18:
    addi a0, sp, 16
    addi a1, sp, 8
    fmv.d fa0, fs0
    call sincos
    beqz s0, .l628_24
    fld fa4, 16(sp)
    fld fa3, 8(sp)
    fsub.d fa5, fa4, fa3
    fadd.d fa4, fa4, fa3
    fneg.d fa4, fa4
    beqz s1, .l628_25
.l628_26:
    fmul.d fa4, fs2, fa4
    fmul.d fa5, fs1, fa5
    fadd.d fa5, fa5, fa4
    j .l628_27
.l628_24:
    fld fa4, 8(sp)
    fld fa3, 16(sp)
    fadd.d fa5, fa4, fa3
    fsub.d fa4, fa3, fa4
    bnez s1, .l628_26
.l628_25:
    fmul.d fa5, fs2, fa5
    fmul.d fa4, fs1, fa4
    fsub.d fa5, fa5, fa4
.l628_27:
    lui a0, %hi(.l628_28)
    fld fa4, %lo(.l628_28)(a0)
    fmul.d fs1, fa5, fa4
    fmv.d fa0, fs0
    call sqrt
    fdiv.d fs1, fs1, fa0
.l628_9:
    fmv.d fa0, fs1
    lw ra, 108(sp)
    lw s0, 104(sp)
    lw s1, 100(sp)
    fld fs0, 88(sp)
    fld fs1, 80(sp)
    fld fs2, 72(sp)
    fld fs3, 64(sp)
    fld fs4, 56(sp)
    fld fs5, 48(sp)
    fld fs6, 40(sp)
    fld fs7, 32(sp)
    fld fs8, 24(sp)
    addi sp, sp, 112
    ret
    .section .rodata
    .balign 8
.l628_0:
    .quad 0x4039000000000000
.l628_2:
    .quad 0x41a0000002000000
.l628_4:
    .quad 0x3910000000000000
.l628_10:
    .quad 0x3fe2788cfc6fb619
.l628_11:
    .quad 0xbc56cb90701fbfab
.l628_13:
    .quad 0x3ff921fb54442d18
.l628_14:
    .quad 0x3ff921fb58000000
.l628_15:
    .quad 0x3e4dde9740000000
.l628_16:
    .quad 0xbc91a62633145c07
.l628_17:
    .quad 0x43b0000000000000
.l628_19:
    .quad 0x3c30000000000000
.l628_28:
    .quad 0x3fe20dd750429b6d
    .balign 4

__lasm_bessel.ilp32:
    addi sp, sp, -96
    sw ra, 92(sp)
    sw s0, 88(sp)
    sw s1, 84(sp)
    sw s2, 80(sp)
    sw s3, 76(sp)
    lui a4, %hi(.l629_0)
    fld fa5, %lo(.l629_0)(a4)
    fmvp.d.x fs4, a0, a1
    flt.d a0, fs4, fa5
    mv s1, a3
    mv s0, a2
    beqz a0, .l629_1
    lui a0, %hi(.l629_2)
    fld fa4, %lo(.l629_2)(a0)
    fli.d fa5, 0.5
    fmul.d fa5, fs4, fa5
    fmul.d fa3, fa5, fa5
    fmul.d fa2, fa5, fa4
    fsub.d fa1, fa2, fa5
    fsub.d fa2, fa2, fa1
    fsub.d fa0, fa5, fa2
    fmul.d fa1, fa2, fa2
    fsub.d fa1, fa1, fa3
    fmul.d fa2, fa2, fa0
    fadd.d fa1, fa1, fa2
    fadd.d fa1, fa2, fa1
    fmul.d fa0, fa0, fa0
    fli.d fa2, 1.0
    fcvt.d.w ft4, zero
    fli.d ft5, 1.0
    fmv.d fs5, ft4
    beqz s0, .l629_3
    fmv.d ft5, fa5
    fmv.d fs5, fa5
.l629_3:
    fadd.d fa1, fa0, fa1
    fmul.d fa0, fa3, fa4
    fsub.d ft0, fa0, fa3
    fsub.d fa0, fa0, ft0
    lui a0, %hi(.l629_4)
    fld ft0, %lo(.l629_4)(a0)
    fsub.d ft1, fa3, fa0
    li a2, 2
    li a0, 90
    fmv.d fs8, ft4
    fmv.d fs7, ft5
    fmv.d fs6, ft4
    fmv.d ft2, ft4
    fmv.d ft3, ft4
.l629_5:
    mv a1, a2
    addi a2, a2, -1
    fcvt.d.w ft7, a2
    fcvt.d.w ft6, zero
    fdiv.d fa6, fa2, ft7
    fmul.d fa7, fa6, ft7
    fmul.d ft8, fa6, fa4
    fmul.d ft9, ft7, fa4
    fsub.d ft10, ft8, fa6
    fsub.d ft8, ft8, ft10
    fsub.d ft10, ft9, ft7
    fsub.d ft9, ft9, ft10
    fsub.d ft10, fa6, ft8
    fsub.d ft11, ft7, ft9
    fmul.d fs0, ft9, ft8
    fsub.d fs0, fs0, fa7
    fmul.d ft8, ft8, ft11
    fadd.d ft8, ft8, fs0
    fmul.d ft9, ft9, ft10
    fadd.d ft8, ft9, ft8
    fmul.d ft9, ft11, ft10
    fadd.d ft8, ft9, ft8
    fsub.d fa7, fa2, fa7
    fsub.d fa7, fa7, ft8
    fmul.d ft8, fa6, ft6
    fsub.d fa7, fa7, ft8
    fdiv.d fa7, fa7, ft7
    fadd.d ft8, fa6, fa7
    fsub.d fa6, fa6, ft8
    fadd.d fa6, fa7, fa6
    fadd.d fa7, ft2, ft8
    fsub.d ft9, fa7, ft2
    fsub.d ft10, fa7, ft9
    fsub.d ft2, ft2, ft10
    fsub.d ft8, ft8, ft9
    fadd.d ft2, ft8, ft2
    fadd.d ft3, ft3, fa6
    fadd.d ft3, ft3, ft2
    fadd.d ft2, fa7, ft3
    fsub.d fa6, fa7, ft2
    fadd.d ft3, ft3, fa6
    fmv.d fa6, ft2
    fmv.d fa7, ft3
    beqz s0, .l629_6
    fadd.d fa6, ft2, ft2
    fsub.d fa7, fa6, ft2
    fsub.d ft8, fa6, fa7
    fsub.d ft8, ft2, ft8
    fsub.d fa7, ft2, fa7
    fadd.d fa7, fa7, ft8
    fadd.d ft8, ft3, ft3
    fadd.d fa7, ft8, fa7
    fadd.d ft8, fa6, fa7
    fsub.d fa6, fa6, ft8
    fadd.d fa6, fa7, fa6
    fcvt.d.w fa7, a1
    fdiv.d ft9, fa2, fa7
    fmul.d ft10, ft9, fa7
    fmul.d ft11, ft9, fa4
    fmul.d fs0, fa7, fa4
    fsub.d fs1, ft11, ft9
    fsub.d ft11, ft11, fs1
    fsub.d fs1, fs0, fa7
    fsub.d fs0, fs0, fs1
    fsub.d fs1, ft9, ft11
    fsub.d fs2, fa7, fs0
    fmul.d fs3, fs0, ft11
    fsub.d fs3, fs3, ft10
    fmul.d ft11, ft11, fs2
    fadd.d ft11, ft11, fs3
    fmul.d fs0, fs0, fs1
    fadd.d ft11, fs0, ft11
    fmul.d fs0, fs2, fs1
    fadd.d ft11, fs0, ft11
    fsub.d ft10, fa2, ft10
    fsub.d ft10, ft10, ft11
    fcvt.d.w ft11, zero
    fneg.d ft11, ft11
    fmul.d ft11, ft9, ft11
    fadd.d ft10, ft10, ft11
    fdiv.d fa7, ft10, fa7
    fadd.d ft10, ft9, fa7
    fsub.d ft9, ft9, ft10
    fadd.d fa7, fa7, ft9
    fadd.d ft9, ft10, ft8
    fsub.d ft11, ft9, ft8
    fsub.d fs0, ft9, ft11
    fsub.d ft8, ft8, fs0
    fsub.d ft10, ft10, ft11
    fadd.d ft8, ft10, ft8
    fadd.d fa6, fa7, fa6
    fadd.d fa7, fa6, ft8
    fadd.d fa6, ft9, fa7
    fsub.d ft8, ft9, fa6
    fadd.d fa7, fa7, ft8
.l629_6:
    fmul.d ft8, fa3, ft5
    fmul.d ft9, ft5, fa4
    fsub.d ft10, ft9, ft5
    fsub.d ft9, ft9, ft10
    fsub.d ft10, ft5, ft9
    fmul.d ft11, fa0, ft9
    fsub.d ft11, ft11, ft8
    fmul.d ft9, ft1, ft9
    fadd.d ft9, ft9, ft11
    fmul.d ft11, fa0, ft10
    fadd.d ft9, ft11, ft9
    fmul.d ft10, ft1, ft10
    fadd.d ft9, ft10, ft9
    fmul.d ft5, fa1, ft5
    fmul.d ft4, fa3, ft4
    fadd.d ft4, ft5, ft4
    fadd.d ft4, ft4, ft9
    fadd.d ft5, ft8, ft4
    fsub.d ft8, ft8, ft5
    fadd.d ft4, ft4, ft8
    fneg.d ft7, ft7
    add a2, a2, s0
    fcvt.d.w ft8, a2
    fmul.d ft7, ft7, ft8
    fdiv.d ft8, ft5, ft7
    fmul.d ft9, ft7, ft8
    fmul.d ft10, ft8, fa4
    fmul.d ft11, ft7, fa4
    fsub.d fs0, ft10, ft8
    fsub.d ft10, ft10, fs0
    fsub.d fs0, ft11, ft7
    fsub.d ft11, ft11, fs0
    fsub.d fs0, ft8, ft10
    fsub.d fs1, ft7, ft11
    fmul.d fs2, ft11, ft10
    fsub.d fs2, fs2, ft9
    fmul.d ft10, fs1, ft10
    fadd.d ft10, ft10, fs2
    fmul.d ft11, ft11, fs0
    fadd.d ft10, ft11, ft10
    fmul.d ft11, fs1, fs0
    fadd.d ft10, ft11, ft10
    fsub.d ft5, ft5, ft9
    fsub.d ft5, ft5, ft10
    fadd.d ft4, ft4, ft5
    fmul.d ft5, ft8, ft6
    fsub.d ft4, ft4, ft5
    fdiv.d ft4, ft4, ft7
    fadd.d ft5, ft8, ft4
    fsub.d ft6, ft8, ft5
    fadd.d ft4, ft4, ft6
    beqz s1, .l629_7
    fmul.d ft6, ft5, fa6
    fmul.d ft7, ft5, fa4
    fmul.d ft8, fa6, fa4
    fsub.d ft9, ft7, ft5
    fsub.d ft7, ft7, ft9
    fsub.d ft9, ft8, fa6
    fsub.d ft8, ft8, ft9
    fsub.d ft9, ft5, ft7
    fsub.d ft10, fa6, ft8
    fmul.d ft11, ft7, ft8
    fsub.d ft11, ft11, ft6
    fmul.d ft7, ft7, ft10
    fadd.d ft7, ft11, ft7
    fmul.d ft8, ft9, ft8
    fadd.d ft7, ft8, ft7
    fmul.d ft8, ft9, ft10
    fadd.d ft7, ft8, ft7
    fmul.d fa7, ft5, fa7
    fmul.d fa6, ft4, fa6
    fadd.d fa6, fa6, fa7
    fadd.d ft7, fa6, ft7
    fadd.d fa6, ft6, ft7
    fsub.d ft6, ft6, fa6
    fadd.d ft6, ft7, ft6
    fadd.d ft7, fs5, fa6
    fsub.d fa7, ft7, fs5
    fsub.d ft8, ft7, fa7
    fsub.d ft8, fs5, ft8
    fsub.d fa6, fa6, fa7
    fadd.d fa6, fa6, ft8
    fadd.d ft6, fs6, ft6
    fadd.d ft6, ft6, fa6
    fadd.d fs5, ft7, ft6
    fsub.d ft7, ft7, fs5
    fadd.d fs6, ft6, ft7
.l629_7:
    fadd.d ft6, fs7, ft5
    fsub.d ft7, ft6, fs7
    fsub.d fa6, ft6, ft7
    fsub.d fa6, fs7, fa6
    fsub.d ft7, ft5, ft7
    fadd.d ft7, ft7, fa6
    fadd.d fa6, fs8, ft4
    fadd.d ft7, fa6, ft7
    fadd.d fs7, ft6, ft7
    fsub.d ft6, ft6, fs7
    fabs.d fa6, ft5
    flt.d a2, fa6, ft0
    fadd.d fs8, ft7, ft6
    bnez a2, .l629_8
    addi a2, a1, 1
    bne a1, a0, .l629_5
.l629_8:
    beqz s1, .l629_9
    fsd fs6, 24(sp)
    fsd fs5, 32(sp)
    fsd fs4, 0(sp)
    fmv.x.w a1, fa5
    fmvh.x.d a2, fa5
    addi a0, sp, 56
    li a3, 0
    li a4, 0
    fsd fs7, 8(sp)
    fsd fs8, 16(sp)
    call __lasm_log
    fld fa5, 56(sp)
    lui a0, %hi(.l629_10)
    fld fa4, %lo(.l629_10)(a0)
    fadd.d fa3, fa5, fa4
    fsub.d fa2, fa3, fa5
    fsub.d fa1, fa3, fa2
    fld fa0, 64(sp)
    lui a0, %hi(.l629_11)
    fld ft0, %lo(.l629_11)(a0)
    fsub.d fa5, fa5, fa1
    fsub.d fa4, fa4, fa2
    fadd.d fa5, fa4, fa5
    fadd.d fa4, fa0, ft0
    fadd.d fa4, fa4, fa5
    fadd.d fa2, fa3, fa4
    lui a0, %hi(.l629_2)
    fld fa5, %lo(.l629_2)(a0)
    fsub.d fa3, fa3, fa2
    fadd.d fa4, fa4, fa3
    fld ft1, 8(sp)
    fmul.d fa1, ft1, fa2
    fmul.d fa3, ft1, fa5
    fmul.d fa0, fa2, fa5
    fsub.d ft0, fa3, ft1
    fsub.d fa3, fa3, ft0
    fsub.d ft0, fa0, fa2
    fsub.d fa0, fa0, ft0
    fsub.d ft0, ft1, fa3
    fmv.d ft3, ft1
    fsub.d ft1, fa2, fa0
    fmul.d ft2, fa3, fa0
    fsub.d ft2, ft2, fa1
    fmul.d fa3, fa3, ft1
    fadd.d fa3, ft2, fa3
    fmul.d fa0, ft0, fa0
    fadd.d fa3, fa0, fa3
    fmul.d fa0, ft0, ft1
    fadd.d fa3, fa0, fa3
    fmul.d fa4, ft3, fa4
    fld fa0, 16(sp)
    fmul.d fa2, fa0, fa2
    fadd.d fa4, fa2, fa4
    fadd.d fa4, fa4, fa3
    fadd.d fa3, fa1, fa4
    fsub.d fa2, fa1, fa3
    fadd.d fa4, fa4, fa2
    beqz s0, .l629_12
    fli.d fa2, 0.5
    fld ft4, 32(sp)
    fmul.d fa1, ft4, fa2
    fadd.d fa0, fa1, fa1
    fmul.d ft0, fa1, fa5
    fsub.d ft1, ft0, fa1
    fsub.d ft0, ft0, ft1
    fsub.d ft1, fa1, ft0
    fadd.d ft2, ft0, ft0
    fsub.d ft2, ft2, fa0
    fcvt.d.w ft3, zero
    fmul.d ft0, ft0, ft3
    fadd.d ft0, ft0, ft2
    fadd.d ft2, ft1, ft1
    fadd.d ft0, ft2, ft0
    fmul.d ft1, ft1, ft3
    fadd.d ft0, ft1, ft0
    fsub.d fa0, ft4, fa0
    fsub.d fa0, fa0, ft0
    fld ft0, 24(sp)
    fadd.d fa0, ft0, fa0
    fmul.d ft0, fa1, ft3
    fsub.d fa0, fa0, ft0
    fmul.d fa2, fa0, fa2
    fadd.d fa0, fa1, fa2
    fsub.d fa1, fa1, fa0
    fadd.d fa2, fa2, fa1
    fli.d fa1, 1.0
    fld fa6, 0(sp)
    fdiv.d ft0, fa1, fa6
    fmul.d ft1, ft0, fa6
    fmul.d ft2, ft0, fa5
    fmul.d ft4, fa6, fa5
    fsub.d ft5, ft2, ft0
    fsub.d ft2, ft2, ft5
    fsub.d ft5, ft4, fa6
    fsub.d ft4, ft4, ft5
    fsub.d ft5, ft0, ft2
    fsub.d ft6, fa6, ft4
    fmul.d ft7, ft4, ft2
    fsub.d ft7, ft7, ft1
    fmul.d ft2, ft2, ft6
    fadd.d ft2, ft2, ft7
    fmul.d ft4, ft4, ft5
    fadd.d ft2, ft4, ft2
    fmul.d ft4, ft6, ft5
    fadd.d ft2, ft4, ft2
    fsub.d fa1, fa1, ft1
    fsub.d fa1, fa1, ft2
    fmul.d ft1, ft0, ft3
    fsub.d fa1, fa1, ft1
    fdiv.d fa1, fa1, fa6
    fadd.d ft1, ft0, fa1
    fsub.d ft0, ft0, ft1
    fadd.d fa1, fa1, ft0
    fadd.d ft0, ft1, fa0
    fsub.d ft2, ft0, fa0
    fsub.d ft3, ft0, ft2
    fsub.d fa0, fa0, ft3
    fsub.d ft1, ft1, ft2
    fadd.d fa0, ft1, fa0
    fadd.d fa2, fa1, fa2
    fadd.d fa2, fa2, fa0
    fadd.d fa0, ft0, fa2
    fsub.d fa1, ft0, fa0
    fadd.d ft1, fa2, fa1
    j .l629_13
.l629_1:
    lui a0, %hi(.l629_14)
    fld fa5, %lo(.l629_14)(a0)
    flt.d a0, fs4, fa5
    fcvt.d.w ft0, zero
    fli.d ft1, 1.0
    beqz a0, .l629_15
    slli a0, s0, 2
    fcvt.d.w fa5, a0
    fcvt.d.w ft0, zero
    fli.d fa3, 1.0
    li a0, 1
    li a1, 8
    lui a2, %hi(.l629_16)
    fld fa4, %lo(.l629_16)(a2)
    li a2, 60
    li a3, 1
.l629_17:
    fcvt.d.w fa2, a0
    fmul.d fa2, fa2, fa2
    fsub.d fa2, fa5, fa2
    fmul.d fa2, fa3, fa2
    fcvt.d.w fa1, a1
    fmul.d fa1, fa1, fs4
    fabs.d fa0, fa3
    fdiv.d fa3, fa2, fa1
    fabs.d fa2, fa3
    flt.d a4, fa0, fa2
    bnez a4, .l629_15
    flt.d a4, fa2, fa4
    bnez a4, .l629_15
    andi a4, a3, 2
    fmv.d fa2, fa3
    beqz a4, .l629_18
    fneg.d fa2, fa3
.l629_18:
    andi a4, a3, 1
    fcvt.d.w fa1, zero
    fneg.d fa1, fa1
    fmv.d fa0, fa2
    beqz a4, .l629_19
    fmv.d fa0, fa1
.l629_19:
    beqz a4, .l629_20
    fmv.d fa1, fa2
.l629_20:
    fadd.d ft1, ft1, fa0
    fadd.d ft0, ft0, fa1
    addi a3, a3, 1
    addi a0, a0, 2
    addi a1, a1, 8
    bne a3, a2, .l629_17
.l629_15:
    fsd ft1, 24(sp)
    fsd ft0, 32(sp)
    fmv.x.w s2, fs4
    fmvh.x.d s3, fs4
    addi a2, sp, 48
    addi a3, sp, 40
    mv a0, s2
    mv a1, s3
    call sincos
    beqz s0, .l629_21
    fld fa4, 48(sp)
    fld fa3, 40(sp)
    fsub.d fa5, fa4, fa3
    fadd.d fa4, fa4, fa3
    fneg.d fa4, fa4
    j .l629_22
.l629_21:
    fld fa4, 40(sp)
    fld fa3, 48(sp)
    fadd.d fa5, fa4, fa3
    fsub.d fa4, fa3, fa4
.l629_22:
    fld fa3, 32(sp)
    fld fa2, 24(sp)
    beqz s1, .l629_23
    fmul.d fa4, fa2, fa4
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa4
    j .l629_24
.l629_23:
    fmul.d fa5, fa2, fa5
    fmul.d fa4, fa3, fa4
    fsub.d fa5, fa5, fa4
.l629_24:
    lui a0, %hi(.l629_25)
    fld fa4, %lo(.l629_25)(a0)
    fmul.d fa5, fa5, fa4
    fsd fa5, 32(sp)
    mv a0, s2
    mv a1, s3
    call sqrt
    fmvp.d.x fa5, a0, a1
    fld fa4, 32(sp)
    fdiv.d fs7, fa4, fa5
    j .l629_9
.l629_12:
    fld fa0, 32(sp)
    fld ft1, 24(sp)
.l629_13:
    fneg.d fa2, fa0
    fsub.d fa1, fa3, fa0
    fsub.d fa0, fa1, fa3
    fsub.d ft0, fa1, fa0
    fsub.d fa3, fa3, ft0
    fsub.d fa2, fa2, fa0
    fadd.d fa3, fa2, fa3
    fsub.d fa4, fa4, ft1
    fadd.d fa4, fa4, fa3
    lui a0, %hi(.l629_26)
    fld fa3, %lo(.l629_26)(a0)
    fadd.d fa2, fa1, fa4
    fsub.d fa1, fa1, fa2
    fadd.d fa4, fa4, fa1
    fdiv.d fa1, fa2, fa3
    fmul.d fa0, fa1, fa3
    fmul.d fa5, fa1, fa5
    fsub.d ft0, fa5, fa1
    fsub.d fa5, fa5, ft0
    lui a0, %hi(.l629_27)
    fld ft0, %lo(.l629_27)(a0)
    lui a0, %hi(.l629_28)
    fld ft1, %lo(.l629_28)(a0)
    fsub.d ft2, fa1, fa5
    fmul.d ft3, fa5, ft0
    fsub.d ft3, ft3, fa0
    fmul.d fa5, fa5, ft1
    fsub.d fa5, ft3, fa5
    fmul.d ft0, ft2, ft0
    fadd.d fa5, ft0, fa5
    fmul.d ft0, ft2, ft1
    fsub.d fa5, fa5, ft0
    lui a0, %hi(.l629_29)
    fld ft0, %lo(.l629_29)(a0)
    fsub.d fa2, fa2, fa0
    fsub.d fa5, fa2, fa5
    fadd.d fa5, fa4, fa5
    fmul.d fa4, fa1, ft0
    fadd.d fa5, fa5, fa4
    fdiv.d fa5, fa5, fa3
    fadd.d fs7, fa1, fa5
.l629_9:
    fmv.x.w a0, fs7
    fmvh.x.d a1, fs7
    lw ra, 92(sp)
    lw s0, 88(sp)
    lw s1, 84(sp)
    lw s2, 80(sp)
    lw s3, 76(sp)
    addi sp, sp, 96
    ret
    .section .rodata
    .balign 8
.l629_0:
    .quad 0x4039000000000000
.l629_2:
    .quad 0x41a0000002000000
.l629_4:
    .quad 0x3910000000000000
.l629_10:
    .quad 0x3fe2788cfc6fb619
.l629_11:
    .quad 0xbc56cb90701fbfab
.l629_14:
    .quad 0x43b0000000000000
.l629_16:
    .quad 0x3c30000000000000
.l629_25:
    .quad 0x3fe20dd750429b6d
.l629_26:
    .quad 0x3ff921fb54442d18
.l629_27:
    .quad 0x3ff921fb58000000
.l629_28:
    .quad 0x3e4dde9740000000
.l629_29:
    .quad 0xbc91a62633145c07
    .balign 4

j0:
    fabs.d fa5, fa0
    fli.d fa4, inf
    flt.d a0, fa5, fa4
    beqz a0, .l630_0
    fmv.d fa0, fa5
    li a0, 0
    li a1, 0
    tail __lasm_bessel
.l630_0:
    feq.d a0, fa0, fa0
    fcvt.d.w fa5, zero
    bnez a0, .l630_1
    fmv.d fa5, fa0
.l630_1:
    fmv.d fa0, fa5
    ret

j0.ilp32:
    fmvp.d.x fa5, a0, a1
    fabs.d fa4, fa5
    fli.d fa3, inf
    flt.d a0, fa4, fa3
    beqz a0, .l631_0
    fmv.x.w a0, fa4
    fmvh.x.d a1, fa4
    li a2, 0
    li a3, 0
    tail __lasm_bessel
.l631_0:
    feq.d a0, fa5, fa5
    fcvt.d.w fa4, zero
    bnez a0, .l631_1
    fmv.d fa4, fa5
.l631_1:
    fmv.x.w a0, fa4
    fmvh.x.d a1, fa4
    ret

j1:
    addi sp, sp, -16
    sw ra, 12(sp)
    fsd fs0, 0(sp)
    fmv.d fs0, fa0
    fabs.d fa0, fa0
    fli.d fa5, inf
    flt.d a0, fa0, fa5
    beqz a0, .l632_0
    lui a0, %hi(.l632_1)
    fld fa5, %lo(.l632_1)(a0)
    flt.d a0, fa0, fa5
    beqz a0, .l632_2
    fli.d fa5, 0.5
    fmul.d fs0, fs0, fa5
    j .l632_3
.l632_0:
    feq.d a0, fs0, fs0
    beqz a0, .l632_3
    fcvt.d.w fa5, zero
    fsgnj.d fa0, fa5, fs0
    j .l632_4
.l632_2:
    li a0, 1
    li a1, 0
    call __lasm_bessel
    fcvt.d.w fa5, zero
    flt.d a0, fs0, fa5
    fmv.d fs0, fa0
    beqz a0, .l632_3
    fneg.d fs0, fs0
.l632_3:
    fmv.d fa0, fs0
.l632_4:
    lw ra, 12(sp)
    fld fs0, 0(sp)
    addi sp, sp, 16
    ret
    .section .rodata
    .balign 8
.l632_1:
    .quad 0x3e40000000000000
    .balign 4

j1.ilp32:
    fmvp.d.x fa3, a0, a1
    fabs.d fa5, fa3
    fli.d fa4, inf
    flt.d a0, fa5, fa4
    beqz a0, .l633_0
    lui a0, %hi(.l633_1)
    fld fa4, %lo(.l633_1)(a0)
    flt.d a0, fa5, fa4
    beqz a0, .l633_2
    fli.d fa5, 0.5
    fmul.d fa3, fa3, fa5
    j .l633_3
.l633_0:
    feq.d a0, fa3, fa3
    beqz a0, .l633_3
    fcvt.d.w fa5, zero
    fsgnj.d fa5, fa5, fa3
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
.l633_2:
    addi sp, sp, -16
    sw ra, 12(sp)
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    li a2, 1
    li a3, 0
    fsd fa3, 0(sp)
    call __lasm_bessel
    fcvt.d.w fa5, zero
    fld fa4, 0(sp)
    flt.d a2, fa4, fa5
    fmvp.d.x fa5, a0, a1
    lw ra, 12(sp)
    addi sp, sp, 16
    beqz a2, .l633_4
    fneg.d fa5, fa5
.l633_4:
    fmv.d fa3, fa5
.l633_3:
    fmv.x.w a0, fa3
    fmvh.x.d a1, fa3
    ret
    .section .rodata
    .balign 8
.l633_1:
    .quad 0x3e40000000000000
    .balign 4

y0:
    fclass.d a0, fa0
    andi a0, a0, 96
    beqz a0, .l634_0
    li a1, 1
    li a0, 0
    tail __lasm_bessel
.l634_0:
    fcvt.d.w fa5, zero
    feq.d a0, fa0, fa5
    fli.d fa5, inf
    beqz a0, .l634_1
    fneg.d fa5, fa5
    j .l634_2
.l634_1:
    feq.d a0, fa0, fa5
    fcvt.d.w fa5, zero
    bnez a0, .l634_2
    fcvt.d.w fa5, zero
    flt.d a0, fa0, fa5
    fli.d fa5, nan
    bnez a0, .l634_2
    fmv.d fa5, fa0
.l634_2:
    fmv.d fa0, fa5
    ret

y0.ilp32:
    fmvp.d.x fa5, a0, a1
    fclass.d a0, fa5
    andi a0, a0, 96
    beqz a0, .l635_0
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    li a3, 1
    li a2, 0
    tail __lasm_bessel
.l635_0:
    fcvt.d.w fa4, zero
    feq.d a0, fa5, fa4
    fli.d fa4, inf
    beqz a0, .l635_1
    fneg.d fa4, fa4
    j .l635_2
.l635_1:
    feq.d a0, fa5, fa4
    fcvt.d.w fa4, zero
    bnez a0, .l635_2
    fcvt.d.w fa4, zero
    flt.d a0, fa5, fa4
    fli.d fa4, nan
    bnez a0, .l635_2
    fmv.d fa4, fa5
.l635_2:
    fmv.x.w a0, fa4
    fmvh.x.d a1, fa4
    ret

y1:
    fclass.d a0, fa0
    andi a0, a0, 96
    beqz a0, .l636_0
    lui a0, %hi(.l636_1)
    fld fa5, %lo(.l636_1)(a0)
    flt.d a0, fa0, fa5
    beqz a0, .l636_2
    lui a0, %hi(.l636_3)
    fld fa5, %lo(.l636_3)(a0)
    fmul.d fa5, fa0, fa5
    fli.d fa4, -1.0
    fdiv.d fa5, fa4, fa5
    j .l636_4
.l636_0:
    fcvt.d.w fa5, zero
    feq.d a0, fa0, fa5
    fli.d fa5, inf
    beqz a0, .l636_5
    fneg.d fa5, fa5
    j .l636_4
.l636_2:
    li a0, 1
    li a1, 1
    tail __lasm_bessel
.l636_5:
    feq.d a0, fa0, fa5
    fcvt.d.w fa5, zero
    bnez a0, .l636_4
    fcvt.d.w fa5, zero
    flt.d a0, fa0, fa5
    fli.d fa5, nan
    bnez a0, .l636_4
    fmv.d fa5, fa0
.l636_4:
    fmv.d fa0, fa5
    ret
    .section .rodata
    .balign 8
.l636_1:
    .quad 0x3c90000000000000
.l636_3:
    .quad 0x3ff921fb54442d18
    .balign 4

y1.ilp32:
    fmvp.d.x fa5, a0, a1
    fclass.d a0, fa5
    andi a0, a0, 96
    beqz a0, .l637_0
    lui a0, %hi(.l637_1)
    fld fa4, %lo(.l637_1)(a0)
    flt.d a0, fa5, fa4
    beqz a0, .l637_2
    lui a0, %hi(.l637_3)
    fld fa4, %lo(.l637_3)(a0)
    fmul.d fa5, fa5, fa4
    fli.d fa4, -1.0
    fdiv.d fa4, fa4, fa5
    j .l637_4
.l637_0:
    fcvt.d.w fa4, zero
    feq.d a0, fa5, fa4
    fli.d fa4, inf
    beqz a0, .l637_5
    fneg.d fa4, fa4
    j .l637_4
.l637_2:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    li a2, 1
    li a3, 1
    tail __lasm_bessel
.l637_5:
    feq.d a0, fa5, fa4
    fcvt.d.w fa4, zero
    bnez a0, .l637_4
    fcvt.d.w fa4, zero
    flt.d a0, fa5, fa4
    fli.d fa4, nan
    bnez a0, .l637_4
    fmv.d fa4, fa5
.l637_4:
    fmv.x.w a0, fa4
    fmvh.x.d a1, fa4
    ret
    .section .rodata
    .balign 8
.l637_1:
    .quad 0x3c90000000000000
.l637_3:
    .quad 0x3ff921fb54442d18
    .balign 4

jn:
    addi sp, sp, -64
    sw ra, 60(sp)
    sw s0, 56(sp)
    fsd fs0, 48(sp)
    fsd fs1, 40(sp)
    fsd fs2, 32(sp)
    fsd fs3, 24(sp)
    fsd fs4, 16(sp)
    fsd fs5, 8(sp)
    fsd fs6, 0(sp)
    feq.d a1, fa0, fa0
    beqz a1, .l638_0
    bltz a0, .l638_1
    fmv.d fs0, fa0
    j .l638_2
.l638_1:
    fneg.d fs0, fa0
.l638_2:
    srai a2, a0, 31
    xor s0, a0, a2
    sub s0, s0, a2
    li a2, 1
    bltu a2, s0, .l638_3
    beqz a0, .l638_4
    fmv.d fa0, fs0
    lw ra, 60(sp)
    lw s0, 56(sp)
    fld fs0, 48(sp)
    fld fs1, 40(sp)
    fld fs2, 32(sp)
    fld fs3, 24(sp)
    fld fs4, 16(sp)
    fld fs5, 8(sp)
    fld fs6, 0(sp)
    addi sp, sp, 64
    tail j1
.l638_3:
    fclass.d a0, fa0
    andi a0, a0, 153
    beqz a0, .l638_5
    andi s0, s0, 1
    fcvt.d.w fa0, zero
    beqz s0, .l638_0
    fsgnj.d fa0, fa0, fs0
    j .l638_0
.l638_5:
    fabs.d fs1, fa0
    fcvt.d.w fa5, s0
    fle.d a0, fa5, fs1
    bnez a0, .l638_6
    lui a0, %hi(.l638_7)
    fld fa4, %lo(.l638_7)(a0)
    fli.d fa3, 2.0
    fdiv.d fs2, fa3, fs1
    fmul.d fa0, fa5, fa4
    call sqrt
    fadd.d fa5, fa0, fa0
    fcvt.w.d a0, fa5, rtz
    add a0, s0, a0
    addi a1, a0, 60
    fcvt.d.w fs3, zero
    blt a1, s0, .l638_8
    addi a0, a0, 61
    fcvt.d.w fs3, zero
    fli.d fa5, 1.0
.l638_9:
    addi a0, a0, -1
    fcvt.d.w fa4, a0
    fmul.d fa4, fs2, fa4
    fsub.d fa4, fa4, fs3
    fdiv.d fs3, fa5, fa4
    blt s0, a0, .l638_9
.l638_8:
    addi a0, s0, 1
    fli.d fa5, 1.0
    lui a1, %hi(.l638_10)
    fld fa4, %lo(.l638_10)(a1)
    lui a1, %hi(.l638_11)
    fld fa3, %lo(.l638_11)(a1)
    lui a1, %hi(.l638_12)
    fld fa2, %lo(.l638_12)(a1)
    fcvt.d.w fs4, zero
    li a1, 2
    fli.d fs5, 1.0
    fmv.d fs6, fs3
.l638_13:
    addi a2, a0, -2
    fcvt.d.w fa1, a2
    fmul.d fa1, fs2, fa1
    fmul.d fa1, fs5, fa1
    fsub.d fa1, fa1, fs6
    flt.d a2, fa4, fa1
    flt.d a3, fa1, fa3
    or a2, a2, a3
    bnez a2, .l638_14
    fmv.d fs6, fs5
    fmv.d fs5, fa1
    j .l638_15
.l638_14:
    fmul.d fs6, fs5, fa2
    fmul.d fs5, fa1, fa2
    fadd.d fs4, fs4, fa5
.l638_15:
    addi a0, a0, -1
    blt a1, a0, .l638_13
    fmv.d fa0, fs1
    li a0, 0
    li a1, 0
    call __lasm_bessel
    lui a0, %hi(.l638_16)
    fld fa5, %lo(.l638_16)(a0)
    flt.d a0, fs1, fa5
    fmv.d fs2, fa0
    beqz a0, .l638_17
    fli.d fa5, 0.5
    fmul.d fa0, fs1, fa5
    j .l638_18
.l638_4:
    fabs.d fa5, fa0
    fli.d fa4, inf
    flt.d a0, fa5, fa4
    beqz a0, .l638_19
    fmv.d fa0, fa5
    li a0, 0
    li a1, 0
    lw ra, 60(sp)
    lw s0, 56(sp)
    fld fs0, 48(sp)
    fld fs1, 40(sp)
    fld fs2, 32(sp)
    fld fs3, 24(sp)
    fld fs4, 16(sp)
    fld fs5, 8(sp)
    fld fs6, 0(sp)
    addi sp, sp, 64
    tail __lasm_bessel
.l638_6:
    fmv.d fa0, fs1
    li a0, 0
    li a1, 0
    call __lasm_bessel
    fmv.d fs2, fa0
    li a0, 1
    fmv.d fa0, fs1
    li a1, 0
    call __lasm_bessel
    addi a0, s0, -1
    li a1, 2
.l638_20:
    fmv.d fa5, fa0
    fcvt.d.w fa4, a1
    fdiv.d fa4, fa4, fs1
    fmul.d fa4, fa0, fa4
    fsub.d fa0, fa4, fs2
    addi a0, a0, -1
    addi a1, a1, 2
    fmv.d fs2, fa5
    bnez a0, .l638_20
.l638_21:
    fcvt.d.w fa5, zero
    flt.d a0, fs0, fa5
    and a0, s0, a0
    beqz a0, .l638_0
    fneg.d fa0, fa0
    j .l638_0
.l638_19:
    fcvt.d.w fa5, zero
    bnez a1, .l638_22
    fmv.d fa5, fa0
.l638_22:
    fmv.d fa0, fa5
.l638_0:
    lw ra, 60(sp)
    lw s0, 56(sp)
    fld fs0, 48(sp)
    fld fs1, 40(sp)
    fld fs2, 32(sp)
    fld fs3, 24(sp)
    fld fs4, 16(sp)
    fld fs5, 8(sp)
    fld fs6, 0(sp)
    addi sp, sp, 64
    ret
.l638_17:
    li a0, 1
    fmv.d fa0, fs1
    li a1, 0
    call __lasm_bessel
.l638_18:
    fabs.d fa5, fs2
    fabs.d fa4, fa0
    fle.d a0, fa4, fa5
    bnez a0, .l638_23
    fdiv.d fa5, fa0, fs6
    j .l638_24
.l638_23:
    fdiv.d fa5, fs2, fs5
.l638_24:
    fcvt.d.w fa4, zero
    flt.d a0, fa4, fs4
    fmul.d fa0, fs3, fa5
    beqz a0, .l638_21
    fcvt.d.w fa5, zero
    feq.d a0, fa0, fa5
    bnez a0, .l638_21
    lui a0, %hi(.l638_12)
    fld fa5, %lo(.l638_12)(a0)
    fli.d fa4, -1.0
.l638_25:
    fadd.d fs4, fs4, fa4
    fcvt.d.w fa3, zero
    flt.d a0, fa3, fs4
    fmul.d fa0, fa0, fa5
    beqz a0, .l638_21
    fcvt.d.w fa3, zero
    feq.d a0, fa0, fa3
    beqz a0, .l638_25
    j .l638_21
    .section .rodata
    .balign 8
.l638_7:
    .quad 0x4044000000000000
.l638_10:
    .quad 0x52b0000000000000
.l638_11:
    .quad 0xd2b0000000000000
.l638_12:
    .quad 0x2d30000000000000
.l638_16:
    .quad 0x3e40000000000000
    .balign 4

jn.ilp32:
    addi sp, sp, -64
    sw ra, 60(sp)
    sw s0, 56(sp)
    sw s1, 52(sp)
    sw s2, 48(sp)
    fmvp.d.x fa5, a1, a2
    feq.d a1, fa5, fa5
    beqz a1, .l639_0
    bltz a0, .l639_1
    fmv.d fa4, fa5
    j .l639_2
.l639_1:
    fneg.d fa4, fa5
.l639_2:
    srai a2, a0, 31
    xor a3, a0, a2
    sub s2, a3, a2
    li a2, 1
    bltu a2, s2, .l639_3
    beqz a0, .l639_4
    fmv.x.w a0, fa4
    fmvh.x.d a1, fa4
    lw ra, 60(sp)
    lw s0, 56(sp)
    lw s1, 52(sp)
    lw s2, 48(sp)
    addi sp, sp, 64
    tail j1
.l639_3:
    fclass.d a0, fa5
    andi a0, a0, 153
    beqz a0, .l639_5
    andi a0, s2, 1
    fcvt.d.w fa5, zero
    beqz a0, .l639_0
    fsgnj.d fa5, fa5, fa4
    j .l639_0
.l639_5:
    fsd fa4, 32(sp)
    fabs.d fa2, fa5
    fcvt.d.w fa5, s2
    fle.d a0, fa5, fa2
    fsd fa2, 40(sp)
    bnez a0, .l639_6
    lui a0, %hi(.l639_7)
    fld fa4, %lo(.l639_7)(a0)
    fli.d fa3, 2.0
    fdiv.d fa3, fa3, fa2
    fsd fa3, 16(sp)
    fmul.d fa5, fa5, fa4
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    call sqrt
    fld ft0, 16(sp)
    fmvp.d.x fa5, a0, a1
    fadd.d fa5, fa5, fa5
    fcvt.w.d a0, fa5, rtz
    add a0, s2, a0
    addi a1, a0, 60
    fcvt.d.w fa1, zero
    blt a1, s2, .l639_8
    addi a0, a0, 61
    fcvt.d.w fa1, zero
    fli.d fa5, 1.0
.l639_9:
    addi a0, a0, -1
    fcvt.d.w fa4, a0
    fmul.d fa4, ft0, fa4
    fsub.d fa4, fa4, fa1
    fdiv.d fa1, fa5, fa4
    blt s2, a0, .l639_9
.l639_8:
    addi a0, s2, 1
    fli.d fa5, 1.0
    lui a1, %hi(.l639_10)
    fld fa4, %lo(.l639_10)(a1)
    lui a1, %hi(.l639_11)
    fld fa3, %lo(.l639_11)(a1)
    lui a1, %hi(.l639_12)
    fld fa2, %lo(.l639_12)(a1)
    fcvt.d.w fa0, zero
    li a1, 2
    fli.d ft1, 1.0
    fsd fa1, 24(sp)
    fmv.d ft2, fa1
.l639_13:
    addi a2, a0, -2
    fcvt.d.w fa1, a2
    fmul.d fa1, ft0, fa1
    fmul.d fa1, ft1, fa1
    fsub.d fa1, fa1, ft2
    flt.d a2, fa4, fa1
    flt.d a3, fa1, fa3
    or a2, a2, a3
    bnez a2, .l639_14
    fmv.d ft2, ft1
    fmv.d ft1, fa1
    j .l639_15
.l639_14:
    fmul.d ft2, ft1, fa2
    fmul.d ft1, fa1, fa2
    fadd.d fa0, fa0, fa5
.l639_15:
    addi a0, a0, -1
    blt a1, a0, .l639_13
    fsd ft2, 0(sp)
    fsd ft1, 8(sp)
    fsd fa0, 16(sp)
    fld fa5, 40(sp)
    fmv.x.w s0, fa5
    fmvh.x.d s1, fa5
    mv a0, s0
    mv a1, s1
    li a2, 0
    li a3, 0
    call __lasm_bessel
    fld fa4, 40(sp)
    lui a2, %hi(.l639_16)
    fld fa5, %lo(.l639_16)(a2)
    flt.d a2, fa4, fa5
    fmvp.d.x fa0, a0, a1
    beqz a2, .l639_17
    fli.d fa5, 0.5
    fmul.d fa5, fa4, fa5
    j .l639_18
.l639_4:
    fabs.d fa4, fa5
    fli.d fa3, inf
    flt.d a0, fa4, fa3
    beqz a0, .l639_19
    fmv.x.w a0, fa4
    fmvh.x.d a1, fa4
    li a2, 0
    li a3, 0
    lw ra, 60(sp)
    lw s0, 56(sp)
    lw s1, 52(sp)
    lw s2, 48(sp)
    addi sp, sp, 64
    tail __lasm_bessel
.l639_6:
    fmv.x.w s0, fa2
    fmvh.x.d s1, fa2
    mv a0, s0
    mv a1, s1
    li a2, 0
    li a3, 0
    call __lasm_bessel
    fmvp.d.x fa5, a0, a1
    fsd fa5, 24(sp)
    li a2, 1
    mv a0, s0
    mv a1, s1
    li a3, 0
    call __lasm_bessel
    fld fa2, 24(sp)
    fld fa3, 40(sp)
    fmvp.d.x fa5, a0, a1
    addi a0, s2, -1
    li a1, 2
.l639_20:
    fmv.d fa4, fa5
    fcvt.d.w fa5, a1
    fdiv.d fa5, fa5, fa3
    fmul.d fa5, fa4, fa5
    fsub.d fa5, fa5, fa2
    addi a0, a0, -1
    addi a1, a1, 2
    fmv.d fa2, fa4
    bnez a0, .l639_20
.l639_21:
    fcvt.d.w fa4, zero
    fld fa3, 32(sp)
    flt.d a0, fa3, fa4
    and a0, s2, a0
    beqz a0, .l639_0
    fneg.d fa5, fa5
    j .l639_0
.l639_19:
    fcvt.d.w fa4, zero
    bnez a1, .l639_22
    fmv.d fa4, fa5
.l639_22:
    fmv.d fa5, fa4
.l639_0:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    lw ra, 60(sp)
    lw s0, 56(sp)
    lw s1, 52(sp)
    lw s2, 48(sp)
    addi sp, sp, 64
    ret
.l639_17:
    li a2, 1
    mv a0, s0
    mv a1, s1
    li a3, 0
    fsd fa0, 40(sp)
    call __lasm_bessel
    fld fa0, 40(sp)
    fmvp.d.x fa5, a0, a1
.l639_18:
    fabs.d fa4, fa0
    fabs.d fa3, fa5
    fle.d a0, fa3, fa4
    fld fa3, 24(sp)
    fld fa1, 16(sp)
    fld fa4, 8(sp)
    fld fa2, 0(sp)
    bnez a0, .l639_23
    fdiv.d fa5, fa5, fa2
    j .l639_24
.l639_23:
    fdiv.d fa5, fa0, fa4
.l639_24:
    fcvt.d.w fa4, zero
    flt.d a0, fa4, fa1
    fmul.d fa5, fa3, fa5
    beqz a0, .l639_21
    fcvt.d.w fa4, zero
    feq.d a0, fa5, fa4
    bnez a0, .l639_21
    lui a0, %hi(.l639_12)
    fld fa4, %lo(.l639_12)(a0)
    fli.d fa3, -1.0
.l639_25:
    fadd.d fa1, fa1, fa3
    fcvt.d.w fa2, zero
    flt.d a0, fa2, fa1
    fmul.d fa5, fa5, fa4
    beqz a0, .l639_21
    fcvt.d.w fa2, zero
    feq.d a0, fa5, fa2
    beqz a0, .l639_25
    j .l639_21
    .section .rodata
    .balign 8
.l639_7:
    .quad 0x4044000000000000
.l639_10:
    .quad 0x52b0000000000000
.l639_11:
    .quad 0xd2b0000000000000
.l639_12:
    .quad 0x2d30000000000000
.l639_16:
    .quad 0x3e40000000000000
    .balign 4

yn:
    addi sp, sp, -32
    sw ra, 28(sp)
    sw s0, 24(sp)
    sw s1, 20(sp)
    fsd fs0, 8(sp)
    fsd fs1, 0(sp)
    fmv.d fs0, fa0
    mv s0, a0
    lui a0, 524288
    addi a0, a0, 1
    fclass.d a1, fa0
    andi a1, a1, 96
    and s1, s0, a0
    beqz a1, .l640_0
    fmv.d fa0, fs0
    call y0
    fmv.d fs1, fa0
    fmv.d fa0, fs0
    call y1
    beqz s0, .l640_1
    srai a0, s0, 31
    xor s0, s0, a0
    sub a0, s0, a0
    li a1, 2
    bltu a0, a1, .l640_2
    fli.d fa5, inf
    fneg.d fa5, fa5
    flt.d a1, fa5, fa0
    beqz a1, .l640_2
    li a1, 2
    li a2, 2
.l640_3:
    fmv.d fa4, fs1
    fmv.d fs1, fa0
    fcvt.d.w fa3, a1
    fdiv.d fa3, fa3, fs0
    fmul.d fa3, fa0, fa3
    fsub.d fa0, fa3, fa4
    bgeu a2, a0, .l640_2
    addi a2, a2, 1
    flt.d a3, fa5, fa0
    addi a1, a1, 2
    bnez a3, .l640_3
.l640_2:
    lui a0, 524288
    addi a0, a0, 1
    bne s1, a0, .l640_4
    fneg.d fa0, fa0
.l640_4:
    fmv.d fs1, fa0
    j .l640_1
.l640_0:
    fcvt.d.w fa5, zero
    feq.d a0, fs0, fa5
    fli.d fa5, inf
    beqz a0, .l640_5
    fneg.d fs1, fa5
    j .l640_6
.l640_5:
    feq.d a0, fs0, fa5
    fcvt.d.w fs1, zero
    bnez a0, .l640_6
    fcvt.d.w fa5, zero
    flt.d a0, fs0, fa5
    fli.d fs1, nan
    bnez a0, .l640_6
    fmv.d fs1, fs0
.l640_6:
    fcvt.d.w fa5, zero
    feq.d a0, fs0, fa5
    lui a1, 524288
    addi a1, a1, 1
    xor a1, s1, a1
    seqz a1, a1
    and a0, a0, a1
    beqz a0, .l640_1
    fneg.d fs1, fs1
.l640_1:
    fmv.d fa0, fs1
    lw ra, 28(sp)
    lw s0, 24(sp)
    lw s1, 20(sp)
    fld fs0, 8(sp)
    fld fs1, 0(sp)
    addi sp, sp, 32
    ret

yn.ilp32:
    addi sp, sp, -48
    sw ra, 44(sp)
    sw s0, 40(sp)
    sw s1, 36(sp)
    sw s2, 32(sp)
    sw s3, 28(sp)
    mv s0, a0
    fmvp.d.x fa4, a1, a2
    lui a0, 524288
    addi a0, a0, 1
    fclass.d a1, fa4
    andi a1, a1, 96
    and s3, s0, a0
    beqz a1, .l641_0
    fmv.x.w s1, fa4
    fsd fa4, 8(sp)
    fmvh.x.d s2, fa4
    mv a0, s1
    mv a1, s2
    call y0
    fmvp.d.x fa5, a0, a1
    fsd fa5, 16(sp)
    mv a0, s1
    mv a1, s2
    call y1
    beqz s0, .l641_1
    srai a2, s0, 31
    xor s0, s0, a2
    sub a2, s0, a2
    li a3, 2
    fmvp.d.x fa5, a0, a1
    bltu a2, a3, .l641_2
    fli.d fa4, inf
    fneg.d fa4, fa4
    flt.d a0, fa4, fa5
    beqz a0, .l641_2
    li a0, 2
    li a1, 2
    fld fa2, 8(sp)
    fld fa1, 16(sp)
.l641_3:
    fmv.d fa3, fa1
    fmv.d fa1, fa5
    fcvt.d.w fa5, a0
    fdiv.d fa5, fa5, fa2
    fmul.d fa5, fa1, fa5
    fsub.d fa5, fa5, fa3
    bgeu a1, a2, .l641_2
    addi a1, a1, 1
    flt.d a3, fa4, fa5
    addi a0, a0, 2
    bnez a3, .l641_3
.l641_2:
    lui a0, 524288
    addi a0, a0, 1
    bne s3, a0, .l641_4
    fneg.d fa5, fa5
.l641_4:
    fmv.d fa3, fa5
    j .l641_5
.l641_0:
    fcvt.d.w fa5, zero
    feq.d a0, fa4, fa5
    fli.d fa5, inf
    beqz a0, .l641_6
    fneg.d fa3, fa5
    j .l641_7
.l641_1:
    fld fa3, 16(sp)
    j .l641_5
.l641_6:
    feq.d a0, fa4, fa5
    fcvt.d.w fa3, zero
    bnez a0, .l641_7
    fcvt.d.w fa5, zero
    flt.d a0, fa4, fa5
    fli.d fa3, nan
    bnez a0, .l641_7
    fmv.d fa3, fa4
.l641_7:
    fcvt.d.w fa5, zero
    feq.d a0, fa4, fa5
    lui a1, 524288
    addi a1, a1, 1
    xor a1, s3, a1
    seqz a1, a1
    and a0, a0, a1
    beqz a0, .l641_5
    fneg.d fa3, fa3
.l641_5:
    fmv.x.w a0, fa3
    fmvh.x.d a1, fa3
    lw ra, 44(sp)
    lw s0, 40(sp)
    lw s1, 36(sp)
    lw s2, 32(sp)
    lw s3, 28(sp)
    addi sp, sp, 48
    ret

jnf:
    addi sp, sp, -16
    sw ra, 12(sp)
    fcvt.d.s fa0, fa0
    call jn
    fcvt.s.d fa0, fa0
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

jnf.ilp32:
    addi sp, sp, -16
    sw ra, 12(sp)
    fmv.w.x fa5, a1
    fcvt.d.s fa5, fa5
    fmv.x.w a1, fa5
    fmvh.x.d a2, fa5
    call jn
    fmvp.d.x fa5, a0, a1
    fcvt.s.d fa5, fa5
    fmv.x.w a0, fa5
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

ynf:
    addi sp, sp, -16
    sw ra, 12(sp)
    fcvt.d.s fa0, fa0
    call yn
    fcvt.s.d fa0, fa0
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

ynf.ilp32:
    addi sp, sp, -16
    sw ra, 12(sp)
    fmv.w.x fa5, a1
    fcvt.d.s fa5, fa5
    fmv.x.w a1, fa5
    fmvh.x.d a2, fa5
    call yn
    fmvp.d.x fa5, a0, a1
    fcvt.s.d fa5, fa5
    fmv.x.w a0, fa5
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

expf:
    addi sp, sp, -16
    sw ra, 12(sp)
    fcvt.d.s fa0, fa0
    fcvt.d.w fa1, zero
    call __lasm_exp
    fcvt.s.d fa0, fa0
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

expf.ilp32:
    addi sp, sp, -16
    sw ra, 12(sp)
    fmv.w.x fa5, a0
    fcvt.d.s fa5, fa5
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    li a2, 0
    li a3, 0
    call __lasm_exp
    fmvp.d.x fa5, a0, a1
    fcvt.s.d fa5, fa5
    fmv.x.w a0, fa5
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

exp2f:
    addi sp, sp, -16
    sw ra, 12(sp)
    fcvt.d.s fa0, fa0
    call exp2
    fcvt.s.d fa0, fa0
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

exp2f.ilp32:
    addi sp, sp, -16
    sw ra, 12(sp)
    fmv.w.x fa5, a0
    fcvt.d.s fa5, fa5
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    call exp2
    fmvp.d.x fa5, a0, a1
    fcvt.s.d fa5, fa5
    fmv.x.w a0, fa5
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

exp10f:
    addi sp, sp, -16
    sw ra, 12(sp)
    fcvt.d.s fa0, fa0
    call exp10
    fcvt.s.d fa0, fa0
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

exp10f.ilp32:
    addi sp, sp, -16
    sw ra, 12(sp)
    fmv.w.x fa5, a0
    fcvt.d.s fa5, fa5
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    call exp10
    fmvp.d.x fa5, a0, a1
    fcvt.s.d fa5, fa5
    fmv.x.w a0, fa5
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

expm1f:
    addi sp, sp, -16
    sw ra, 12(sp)
    fcvt.d.s fa0, fa0
    call expm1
    fcvt.s.d fa0, fa0
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

expm1f.ilp32:
    addi sp, sp, -16
    sw ra, 12(sp)
    fmv.w.x fa5, a0
    fcvt.d.s fa5, fa5
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    call expm1
    fmvp.d.x fa5, a0, a1
    fcvt.s.d fa5, fa5
    fmv.x.w a0, fa5
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

logf:
    fcvt.d.s fa5, fa0
    fclass.d a0, fa5
    slli a0, a0, 25
    bgez a0, .l654_0
    addi sp, sp, -16
    sw ra, 12(sp)
    fcvt.d.w fa1, zero
    fmv.d fa0, fa5
    call __lasm_log
    lw ra, 12(sp)
    addi sp, sp, 16
    j .l654_1
.l654_0:
    fmv.w.x fa4, zero
    feq.s a0, fa0, fa4
    flt.s a1, fa0, fa4
    fli.d fa0, nan
    bnez a1, .l654_2
    fmv.d fa0, fa5
.l654_2:
    beqz a0, .l654_1
    fli.d fa5, inf
    fneg.d fa0, fa5
.l654_1:
    fcvt.s.d fa0, fa0
    ret

logf.ilp32:
    addi sp, sp, -16
    sw ra, 12(sp)
    fmv.w.x fa5, a0
    fcvt.d.s fa5, fa5
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    call log
    fmvp.d.x fa5, a0, a1
    fcvt.s.d fa5, fa5
    fmv.x.w a0, fa5
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

log2f:
    addi sp, sp, -16
    sw ra, 12(sp)
    fcvt.d.s fa0, fa0
    call log2
    fcvt.s.d fa0, fa0
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

log2f.ilp32:
    addi sp, sp, -16
    sw ra, 12(sp)
    fmv.w.x fa5, a0
    fcvt.d.s fa5, fa5
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    call log2
    fmvp.d.x fa5, a0, a1
    fcvt.s.d fa5, fa5
    fmv.x.w a0, fa5
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

log10f:
    addi sp, sp, -16
    sw ra, 12(sp)
    fcvt.d.s fa0, fa0
    call log10
    fcvt.s.d fa0, fa0
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

log10f.ilp32:
    addi sp, sp, -16
    sw ra, 12(sp)
    fmv.w.x fa5, a0
    fcvt.d.s fa5, fa5
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    call log10
    fmvp.d.x fa5, a0, a1
    fcvt.s.d fa5, fa5
    fmv.x.w a0, fa5
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

log1pf:
    addi sp, sp, -16
    sw ra, 12(sp)
    fcvt.d.s fa0, fa0
    call log1p
    fcvt.s.d fa0, fa0
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

log1pf.ilp32:
    addi sp, sp, -16
    sw ra, 12(sp)
    fmv.w.x fa5, a0
    fcvt.d.s fa5, fa5
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    call log1p
    fmvp.d.x fa5, a0, a1
    fcvt.s.d fa5, fa5
    fmv.x.w a0, fa5
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

cbrtf:
    addi sp, sp, -16
    sw ra, 12(sp)
    fcvt.d.s fa0, fa0
    call cbrt
    fcvt.s.d fa0, fa0
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

cbrtf.ilp32:
    addi sp, sp, -16
    sw ra, 12(sp)
    fmv.w.x fa5, a0
    fcvt.d.s fa5, fa5
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    call cbrt
    fmvp.d.x fa5, a0, a1
    fcvt.s.d fa5, fa5
    fmv.x.w a0, fa5
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

sinhf:
    addi sp, sp, -16
    sw ra, 12(sp)
    fcvt.d.s fa0, fa0
    call sinh
    fcvt.s.d fa0, fa0
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

sinhf.ilp32:
    addi sp, sp, -16
    sw ra, 12(sp)
    fmv.w.x fa5, a0
    fcvt.d.s fa5, fa5
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    call sinh
    fmvp.d.x fa5, a0, a1
    fcvt.s.d fa5, fa5
    fmv.x.w a0, fa5
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

coshf:
    addi sp, sp, -16
    sw ra, 12(sp)
    fcvt.d.s fa0, fa0
    call cosh
    fcvt.s.d fa0, fa0
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

coshf.ilp32:
    addi sp, sp, -16
    sw ra, 12(sp)
    fmv.w.x fa5, a0
    fcvt.d.s fa5, fa5
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    call cosh
    fmvp.d.x fa5, a0, a1
    fcvt.s.d fa5, fa5
    fmv.x.w a0, fa5
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

tanhf:
    addi sp, sp, -16
    sw ra, 12(sp)
    fcvt.d.s fa0, fa0
    call tanh
    fcvt.s.d fa0, fa0
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

tanhf.ilp32:
    addi sp, sp, -16
    sw ra, 12(sp)
    fmv.w.x fa5, a0
    fcvt.d.s fa5, fa5
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    call tanh
    fmvp.d.x fa5, a0, a1
    fcvt.s.d fa5, fa5
    fmv.x.w a0, fa5
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

asinhf:
    addi sp, sp, -16
    sw ra, 12(sp)
    fcvt.d.s fa0, fa0
    call asinh
    fcvt.s.d fa0, fa0
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

asinhf.ilp32:
    addi sp, sp, -16
    sw ra, 12(sp)
    fmv.w.x fa5, a0
    fcvt.d.s fa5, fa5
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    call asinh
    fmvp.d.x fa5, a0, a1
    fcvt.s.d fa5, fa5
    fmv.x.w a0, fa5
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

acoshf:
    addi sp, sp, -16
    sw ra, 12(sp)
    fcvt.d.s fa0, fa0
    call acosh
    fcvt.s.d fa0, fa0
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

acoshf.ilp32:
    addi sp, sp, -16
    sw ra, 12(sp)
    fmv.w.x fa5, a0
    fcvt.d.s fa5, fa5
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    call acosh
    fmvp.d.x fa5, a0, a1
    fcvt.s.d fa5, fa5
    fmv.x.w a0, fa5
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

atanhf:
    addi sp, sp, -16
    sw ra, 12(sp)
    fcvt.d.s fa0, fa0
    call atanh
    fcvt.s.d fa0, fa0
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

atanhf.ilp32:
    addi sp, sp, -16
    sw ra, 12(sp)
    fmv.w.x fa5, a0
    fcvt.d.s fa5, fa5
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    call atanh
    fmvp.d.x fa5, a0, a1
    fcvt.s.d fa5, fa5
    fmv.x.w a0, fa5
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

sinf:
    addi sp, sp, -16
    sw ra, 12(sp)
    fcvt.d.s fa0, fa0
    call sin
    fcvt.s.d fa0, fa0
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

sinf.ilp32:
    addi sp, sp, -16
    sw ra, 12(sp)
    fmv.w.x fa5, a0
    fcvt.d.s fa5, fa5
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    call sin
    fmvp.d.x fa5, a0, a1
    fcvt.s.d fa5, fa5
    fmv.x.w a0, fa5
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

cosf:
    addi sp, sp, -16
    sw ra, 12(sp)
    fcvt.d.s fa0, fa0
    call cos
    fcvt.s.d fa0, fa0
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

cosf.ilp32:
    addi sp, sp, -16
    sw ra, 12(sp)
    fmv.w.x fa5, a0
    fcvt.d.s fa5, fa5
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    call cos
    fmvp.d.x fa5, a0, a1
    fcvt.s.d fa5, fa5
    fmv.x.w a0, fa5
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

tanf:
    addi sp, sp, -16
    sw ra, 12(sp)
    fcvt.d.s fa0, fa0
    call tan
    fcvt.s.d fa0, fa0
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

tanf.ilp32:
    addi sp, sp, -16
    sw ra, 12(sp)
    fmv.w.x fa5, a0
    fcvt.d.s fa5, fa5
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    call tan
    fmvp.d.x fa5, a0, a1
    fcvt.s.d fa5, fa5
    fmv.x.w a0, fa5
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

asinf:
    addi sp, sp, -16
    sw ra, 12(sp)
    fcvt.d.s fa0, fa0
    call asin
    fcvt.s.d fa0, fa0
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

asinf.ilp32:
    addi sp, sp, -16
    sw ra, 12(sp)
    fmv.w.x fa5, a0
    fcvt.d.s fa5, fa5
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    call asin
    fmvp.d.x fa5, a0, a1
    fcvt.s.d fa5, fa5
    fmv.x.w a0, fa5
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

acosf:
    addi sp, sp, -16
    sw ra, 12(sp)
    fcvt.d.s fa0, fa0
    call acos
    fcvt.s.d fa0, fa0
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

acosf.ilp32:
    addi sp, sp, -16
    sw ra, 12(sp)
    fmv.w.x fa5, a0
    fcvt.d.s fa5, fa5
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    call acos
    fmvp.d.x fa5, a0, a1
    fcvt.s.d fa5, fa5
    fmv.x.w a0, fa5
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

atanf:
    addi sp, sp, -16
    sw ra, 12(sp)
    fcvt.d.s fa0, fa0
    call atan
    fcvt.s.d fa0, fa0
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

atanf.ilp32:
    addi sp, sp, -16
    sw ra, 12(sp)
    fmv.w.x fa5, a0
    fcvt.d.s fa5, fa5
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    call atan
    fmvp.d.x fa5, a0, a1
    fcvt.s.d fa5, fa5
    fmv.x.w a0, fa5
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

erff:
    addi sp, sp, -16
    sw ra, 12(sp)
    fcvt.d.s fa0, fa0
    call erf
    fcvt.s.d fa0, fa0
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

erff.ilp32:
    addi sp, sp, -16
    sw ra, 12(sp)
    fmv.w.x fa5, a0
    fcvt.d.s fa5, fa5
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    call erf
    fmvp.d.x fa5, a0, a1
    fcvt.s.d fa5, fa5
    fmv.x.w a0, fa5
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

erfcf:
    addi sp, sp, -16
    sw ra, 12(sp)
    fcvt.d.s fa0, fa0
    call erfc
    fcvt.s.d fa0, fa0
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

erfcf.ilp32:
    addi sp, sp, -16
    sw ra, 12(sp)
    fmv.w.x fa5, a0
    fcvt.d.s fa5, fa5
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    call erfc
    fmvp.d.x fa5, a0, a1
    fcvt.s.d fa5, fa5
    fmv.x.w a0, fa5
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

tgammaf:
    addi sp, sp, -16
    sw ra, 12(sp)
    fcvt.d.s fa0, fa0
    call tgamma
    fcvt.s.d fa0, fa0
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

tgammaf.ilp32:
    addi sp, sp, -16
    sw ra, 12(sp)
    fmv.w.x fa5, a0
    fcvt.d.s fa5, fa5
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    call tgamma
    fmvp.d.x fa5, a0, a1
    fcvt.s.d fa5, fa5
    fmv.x.w a0, fa5
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

lgammaf:
    addi sp, sp, -16
    sw ra, 12(sp)
    fcvt.d.s fa0, fa0
    lui a0, %hi(signgam)
    addi a0, a0, %lo(signgam)
    call lgamma_r
    fcvt.s.d fa0, fa0
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

lgammaf.ilp32:
    addi sp, sp, -16
    sw ra, 12(sp)
    fmv.w.x fa5, a0
    fcvt.d.s fa5, fa5
    lui a0, %hi(signgam)
    addi a2, a0, %lo(signgam)
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    call lgamma_r
    fmvp.d.x fa5, a0, a1
    fcvt.s.d fa5, fa5
    fmv.x.w a0, fa5
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

j0f:
    fmv.s fa5, fa0
    fcvt.d.s fa4, fa0
    fabs.d fa0, fa4
    fli.d fa3, inf
    flt.d a0, fa0, fa3
    beqz a0, .l696_0
    addi sp, sp, -16
    sw ra, 12(sp)
    li a0, 0
    li a1, 0
    call __lasm_bessel
    lw ra, 12(sp)
    addi sp, sp, 16
    j .l696_1
.l696_0:
    feq.s a0, fa5, fa5
    fcvt.d.w fa0, zero
    bnez a0, .l696_1
    fmv.d fa0, fa4
.l696_1:
    fcvt.s.d fa0, fa0
    ret

j0f.ilp32:
    fmv.w.x fa3, a0
    fcvt.d.s fa5, fa3
    fabs.d fa4, fa5
    fli.d fa2, inf
    flt.d a0, fa4, fa2
    beqz a0, .l697_0
    addi sp, sp, -16
    sw ra, 12(sp)
    fmv.x.w a0, fa4
    fmvh.x.d a1, fa4
    li a2, 0
    li a3, 0
    call __lasm_bessel
    fmvp.d.x fa4, a0, a1
    lw ra, 12(sp)
    addi sp, sp, 16
    j .l697_1
.l697_0:
    feq.s a0, fa3, fa3
    fcvt.d.w fa4, zero
    bnez a0, .l697_1
    fmv.d fa4, fa5
.l697_1:
    fcvt.s.d fa5, fa4
    fmv.x.w a0, fa5
    ret

j1f:
    addi sp, sp, -16
    sw ra, 12(sp)
    fcvt.d.s fa0, fa0
    call j1
    fcvt.s.d fa0, fa0
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

j1f.ilp32:
    addi sp, sp, -16
    sw ra, 12(sp)
    fmv.w.x fa5, a0
    fcvt.d.s fa5, fa5
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    call j1
    fmvp.d.x fa5, a0, a1
    fcvt.s.d fa5, fa5
    fmv.x.w a0, fa5
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

y0f:
    addi sp, sp, -16
    sw ra, 12(sp)
    fcvt.d.s fa0, fa0
    call y0
    fcvt.s.d fa0, fa0
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

y0f.ilp32:
    addi sp, sp, -16
    sw ra, 12(sp)
    fmv.w.x fa5, a0
    fcvt.d.s fa5, fa5
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    call y0
    fmvp.d.x fa5, a0, a1
    fcvt.s.d fa5, fa5
    fmv.x.w a0, fa5
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

y1f:
    addi sp, sp, -16
    sw ra, 12(sp)
    fcvt.d.s fa0, fa0
    call y1
    fcvt.s.d fa0, fa0
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

y1f.ilp32:
    addi sp, sp, -16
    sw ra, 12(sp)
    fmv.w.x fa5, a0
    fcvt.d.s fa5, fa5
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    call y1
    fmvp.d.x fa5, a0, a1
    fcvt.s.d fa5, fa5
    fmv.x.w a0, fa5
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

atan2f:
    addi sp, sp, -16
    sw ra, 12(sp)
    fcvt.d.s fa0, fa0
    fcvt.d.s fa1, fa1
    call atan2
    fcvt.s.d fa0, fa0
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

atan2f.ilp32:
    addi sp, sp, -16
    sw ra, 12(sp)
    fmv.w.x fa5, a1
    fmv.w.x fa4, a0
    fcvt.d.s fa4, fa4
    fcvt.d.s fa5, fa5
    fmv.x.w a0, fa4
    fmvh.x.d a1, fa4
    fmv.x.w a2, fa5
    fmvh.x.d a3, fa5
    call atan2
    fmvp.d.x fa5, a0, a1
    fcvt.s.d fa5, fa5
    fmv.x.w a0, fa5
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

powf:
    addi sp, sp, -16
    sw ra, 12(sp)
    fcvt.d.s fa0, fa0
    fcvt.d.s fa1, fa1
    call pow
    fcvt.s.d fa0, fa0
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

powf.ilp32:
    addi sp, sp, -16
    sw ra, 12(sp)
    fmv.w.x fa5, a1
    fmv.w.x fa4, a0
    fcvt.d.s fa4, fa4
    fcvt.d.s fa5, fa5
    fmv.x.w a0, fa4
    fmvh.x.d a1, fa4
    fmv.x.w a2, fa5
    fmvh.x.d a3, fa5
    call pow
    fmvp.d.x fa5, a0, a1
    fcvt.s.d fa5, fa5
    fmv.x.w a0, fa5
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

fmodf:
    addi sp, sp, -16
    sw ra, 12(sp)
    fcvt.d.s fa0, fa0
    fcvt.d.s fa1, fa1
    call fmod
    fcvt.s.d fa0, fa0
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

fmodf.ilp32:
    addi sp, sp, -16
    sw ra, 12(sp)
    fmv.w.x fa5, a1
    fmv.w.x fa4, a0
    fcvt.d.s fa4, fa4
    fcvt.d.s fa5, fa5
    fmv.x.w a0, fa4
    fmvh.x.d a1, fa4
    fmv.x.w a2, fa5
    fmvh.x.d a3, fa5
    call fmod
    fmvp.d.x fa5, a0, a1
    fcvt.s.d fa5, fa5
    fmv.x.w a0, fa5
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

remainderf:
    addi sp, sp, -16
    sw ra, 12(sp)
    fcvt.d.s fa0, fa0
    fcvt.d.s fa1, fa1
    addi a0, sp, 8
    call remquo
    fcvt.s.d fa0, fa0
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

remainderf.ilp32:
    addi sp, sp, -16
    sw ra, 12(sp)
    fmv.w.x fa5, a1
    fmv.w.x fa4, a0
    fcvt.d.s fa4, fa4
    fcvt.d.s fa5, fa5
    fmv.x.w a0, fa4
    fmvh.x.d a1, fa4
    fmv.x.w a2, fa5
    fmvh.x.d a3, fa5
    addi a4, sp, 8
    call remquo
    fmvp.d.x fa5, a0, a1
    fcvt.s.d fa5, fa5
    fmv.x.w a0, fa5
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

remquof:
    addi sp, sp, -16
    sw ra, 12(sp)
    fcvt.d.s fa0, fa0
    fcvt.d.s fa1, fa1
    call remquo
    fcvt.s.d fa0, fa0
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

remquof.ilp32:
    addi sp, sp, -16
    sw ra, 12(sp)
    mv a4, a2
    fmv.w.x fa5, a1
    fmv.w.x fa4, a0
    fcvt.d.s fa4, fa4
    fcvt.d.s fa5, fa5
    fmv.x.w a0, fa4
    fmvh.x.d a1, fa4
    fmv.x.w a2, fa5
    fmvh.x.d a3, fa5
    call remquo
    fmvp.d.x fa5, a0, a1
    fcvt.s.d fa5, fa5
    fmv.x.w a0, fa5
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

sincosf:
    addi sp, sp, -32
    sw ra, 28(sp)
    sw s0, 24(sp)
    sw s1, 20(sp)
    mv s0, a1
    mv s1, a0
    fcvt.d.s fa0, fa0
    addi a0, sp, 8
    mv a1, sp
    call sincos
    fld fa5, 8(sp)
    fld fa4, 0(sp)
    fcvt.s.d fa5, fa5
    fsw fa5, 0(s1)
    fcvt.s.d fa5, fa4
    fsw fa5, 0(s0)
    lw ra, 28(sp)
    lw s0, 24(sp)
    lw s1, 20(sp)
    addi sp, sp, 32
    ret

sincosf.ilp32:
    addi sp, sp, -32
    sw ra, 28(sp)
    sw s0, 24(sp)
    sw s1, 20(sp)
    mv s0, a2
    mv s1, a1
    fmv.w.x fa5, a0
    fcvt.d.s fa5, fa5
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    addi a2, sp, 8
    mv a3, sp
    call sincos
    fld fa5, 8(sp)
    fld fa4, 0(sp)
    fcvt.s.d fa5, fa5
    fsw fa5, 0(s1)
    fcvt.s.d fa5, fa4
    fsw fa5, 0(s0)
    lw ra, 28(sp)
    lw s0, 24(sp)
    lw s1, 20(sp)
    addi sp, sp, 32
    ret

__lasm_exp_table:
    .quad 0x3ff0000000000000, 0x0000000000000000, 0x3ff059b0d3158574, 0x3c8d73e2a475b465, 0x3ff0b5586cf9890f, 0x3c98a62e4adc610b, 0x3ff11301d0125b51, 0xbc96c51039449b3a
    .quad 0x3ff172b83c7d517b, 0xbc819041b9d78a76, 0x3ff1d4873168b9aa, 0x3c9e016e00a2643c, 0x3ff2387a6e756238, 0x3c99b07eb6c70573, 0x3ff29e9df51fdee1, 0x3c8612e8afad1255
    .quad 0x3ff306fe0a31b715, 0x3c86f46ad23182e4, 0x3ff371a7373aa9cb, 0xbc963aeabf42eae2, 0x3ff3dea64c123422, 0x3c8ada0911f09ebc, 0x3ff44e086061892d, 0x3c489b7a04ef80d0
    .quad 0x3ff4bfdad5362a27, 0x3c7d4397afec42e2, 0x3ff5342b569d4f82, 0xbc807abe1db13cad, 0x3ff5ab07dd485429, 0x3c96324c054647ad, 0x3ff6247eb03a5585, 0xbc9383c17e40b497
    .quad 0x3ff6a09e667f3bcd, 0xbc9bdd3413b26456, 0x3ff71f75e8ec5f74, 0xbc816e4786887a99, 0x3ff7a11473eb0187, 0xbc841577ee04992f, 0x3ff82589994cce13, 0xbc9d4c1dd41532d8
    .quad 0x3ff8ace5422aa0db, 0x3c96e9f156864b27, 0x3ff93737b0cdc5e5, 0xbc675fc781b57ebc, 0x3ff9c49182a3f090, 0x3c7c7c46b071f2be, 0x3ffa5503b23e255d, 0xbc9d2f6edb8d41e1
    .quad 0x3ffae89f995ad3ad, 0x3c97a1cd345dcc81, 0x3ffb7f76f2fb5e47, 0xbc75584f7e54ac3b, 0x3ffc199bdd85529c, 0x3c811065895048dd, 0x3ffcb720dcef9069, 0x3c7503cbd1e949db
    .quad 0x3ffd5818dcfba487, 0x3c82ed02d75b3707, 0x3ffdfc97337b9b5f, 0xbc91a5cd4f184b5c, 0x3ffea4afa2a490da, 0xbc9e9c23179c2893, 0x3fff50765b6e4540, 0x3c99d3e12dd8a18b
    .balign 4

__lasm_log_table:
    .quad 0x3ff6b00000000000, 0xbfd659b57303e1f3, 0x3c7f893d41c411f1, 0x3ff6900000000000, 0xbfd5ff3070a793d4, 0x3c6bc60efafc6f6e, 0x3ff6700000000000, 0xbfd5a42ab0f4cfe2
    .quad 0x3c78ebcb7dee9a3d, 0x3ff6500000000000, 0xbfd548a2c3add263, 0x3c6819cf7e308ddb, 0x3ff6300000000000, 0xbfd4ec973260026a, 0x3c742a87d977dc5e, 0x3ff6180000000000
    .quad 0xbfd4a7373cecf997, 0xbc7cb140cabb6bdb, 0x3ff5f80000000000, 0xbfd44a41b463c47c, 0x3c7d70c8309edcfc, 0x3ff5d80000000000, 0xbfd3ecc460ef5f50, 0x3c54313e09807aff
    .quad 0x3ff5b80000000000, 0xbfd38ebdb38ed321, 0x3c73e8cc159afd10, 0x3ff5a00000000000, 0xbfd347dd9a987d55, 0x3c64dd4c580919f8, 0x3ff5800000000000, 0xbfd2e8e2bae11d31
    .quad 0x3c78f4cdb95ebdf9, 0x3ff5600000000000, 0xbfd2895a13de86a3, 0xbc77ad24c13f040e, 0x3ff5480000000000, 0xbfd241558bfd1404, 0x3be9bae06a5c872d, 0x3ff5280000000000
    .quad 0xbfd1e0d0c33716be, 0xbc6e55361a93fe61, 0x3ff5100000000000, 0xbfd1980d2dd4236f, 0xbc79d3d1b0e4d147, 0x3ff4f00000000000, 0xbfd136870293a8b0, 0xbc77b66298edd24a
    .quad 0x3ff4d80000000000, 0xbfd0ed005f657da4, 0xbc7c56bd2abfe82a, 0x3ff4c00000000000, 0xbfd0a324e27390e3, 0xbc77dcfde8061c03, 0x3ff4a00000000000, 0xbfd0402594b4d041
    .quad 0x3c628ec217a5022d, 0x3ff4880000000000, 0xbfcfeb0233e607cc, 0xbc66e32d5e8c707f, 0x3ff4700000000000, 0xbfcf550a564b7b37, 0xbc2c5f6dfd018c37, 0x3ff4500000000000
    .quad 0xbfce8c0252aa5a60, 0x3c46e03a39bfc89b, 0x3ff4380000000000, 0xbfcdf46c0c722d2f, 0xbc605616f20722e7, 0x3ff4200000000000, 0xbfcd5c216b4fbb91, 0xbc66e443597e4d40
    .quad 0x3ff4080000000000, 0xbfccc320c0176502, 0xbc6039a653793a85, 0x3ff3f00000000000, 0xbfcc2968558c18c1, 0x3c673dee38a3fb6b, 0x3ff3d80000000000, 0xbfcb8ef670420c3b
    .quad 0x3c6999bd0ee3fe88, 0x3ff3c00000000000, 0xbfcaf3c94e80bff3, 0x3c5398cff3641985, 0x3ff3a80000000000, 0xbfca57df28244dcd, 0x3c4b9af132a24e39, 0x3ff3900000000000
    .quad 0xbfc9bb362e7dfb83, 0xbc6575e31f003e0c, 0x3ff3780000000000, 0xbfc91dcc8c340bde, 0xbc5aaf77bfd17182, 0x3ff3600000000000, 0xbfc87fa06520c911, 0x3c6bf7fdbfa08d9a
    .quad 0x3ff3480000000000, 0xbfc7e0afd630c274, 0x3c583e270efcc373, 0x3ff3300000000000, 0xbfc740f8f54037a5, 0x3c5b264062a84cdb, 0x3ff3180000000000, 0xbfc6a079d0f7aad2
    .quad 0x3c1eedcbac2a7f18, 0x3ff3000000000000, 0xbfc5ff3070a793d4, 0x3c5bc60efafc6f6e, 0x3ff2e80000000000, 0xbfc55d1ad4232d6f, 0x3c5ac8966e060839, 0x3ff2d80000000000
    .quad 0xbfc4f099f4a230b2, 0xbc2a0a02a1b24794, 0x3ff2c00000000000, 0xbfc44d2b6ccb7d1e, 0xbc69f4f6543e1f88, 0x3ff2a80000000000, 0xbfc3a8eb2d31a376, 0x3c3220a8abf098f4
    .quad 0x3ff2900000000000, 0xbfc303d718e47fd3, 0x3c06b9c7d96091fa, 0x3ff2800000000000, 0xbfc29552f81ff523, 0xbc6301771c407dbf, 0x3ff2680000000000, 0xbfc1eed90e2dc2c3
    .quad 0x3c64e47b44db8540, 0x3ff2500000000000, 0xbfc14785846742ac, 0xbc6a28813e3a7f07, 0x3ff2400000000000, 0xbfc0d77e7cd08e59, 0xbc69a5dc5e9030ac, 0x3ff2280000000000
    .quad 0xbfc02ebb42bf3d4b, 0x3c4f4b9c01cb92c6, 0x3ff2180000000000, 0xbfbf7b79fec37ddf, 0x3c487e897ed01783, 0x3ff2000000000000, 0xbfbe27076e2af2e6, 0x3c361578001e0162
    .quad 0x3ff1f00000000000, 0xbfbd4313d66cb35d, 0xbc5790dd951d90fa, 0x3ff1d80000000000, 0xbfbbeba818146765, 0x3c5e2db7c7d5a130, 0x3ff1c80000000000, 0xbfbb05b49bee43fe
    .quad 0xbc5160c7c252f298, 0x3ff1b00000000000, 0xbfb9ab42462033ad, 0x3c42099e1c184e8e, 0x3ff1a00000000000, 0xbfb8c345d6319b21, 0x3c24a697ab3424a9, 0x3ff1880000000000
    .quad 0xbfb765bf23a6be13, 0xbc50ff28ef6a592f, 0x3ff1780000000000, 0xbfb67bb0726ec0fc, 0x3c5b692c214ddbec, 0x3ff1680000000000, 0xbfb590cafdf01c28, 0xbc53d5c8aaea76d2
    .quad 0x3ff1500000000000, 0xbfb42edcbea646f0, 0xbc4ddd4f935996c9, 0x3ff1400000000000, 0xbfb341d7961bd1d1, 0x3c5b599f227becbb, 0x3ff1300000000000, 0xbfb253f62f0a1417
    .quad 0x3c1c125963fc4cfd, 0x3ff1180000000000, 0xbfb0ed839b5526fe, 0xbc27256ea8988a68, 0x3ff1080000000000, 0xbfaffae9119b9303, 0xbc3ba13162a9c446, 0x3ff0f80000000000
    .quad 0xbfae19070c276016, 0x3c419918a7a17dc1, 0x3ff0e80000000000, 0xbfac355dd0921f2d, 0x3c39b2a03e3be3a7, 0x3ff0d00000000000, 0xbfa95c830ec8e3eb, 0xbc4f5a0e80520bf2
    .quad 0x3ff0c00000000000, 0xbfa77458f632dcfc, 0xbc418d3ca87b9296, 0x3ff0b00000000000, 0xbfa58a5bafc8e4d5, 0x3c4ce55c2b4e2b72, 0x3ff0a00000000000, 0xbfa39e87b9febd60
    .quad 0x3c45bfa937f551bb, 0x3ff0900000000000, 0xbfa1b0d98923d980, 0x3c3e9ae889bac481, 0x3ff0780000000000, 0xbf9d91a66c543cc4, 0x3c1d34e608cbdaab, 0x3ff0680000000000
    .quad 0xbf99ace7551cc514, 0xbc33409c1df8167f, 0x3ff0580000000000, 0xbf95c45a51b8d389, 0x3c3b10b6c3ec21b4, 0x3ff0480000000000, 0xbf91d7f7eb9eebe7, 0x3c2d41fe63d2dbf9
    .quad 0x3ff0380000000000, 0xbf8bcf712c74384c, 0x3c1f6842688f499a, 0x3ff0280000000000, 0xbf83e7295d25a7d9, 0x3beff29a11443a06, 0x3ff0180000000000, 0xbf77ee11ebd82e94
    .quad 0x3c161e96e2fc5d90, 0x3ff0000000000000, 0x0000000000000000, 0x0000000000000000, 0x3ff0000000000000, 0x0000000000000000, 0x0000000000000000, 0x3fefd00000000000
    .quad 0x3f78121214586b54, 0x3bec14b9f9377a1d, 0x3fefb00000000000, 0x3f841929f96832f0, 0xbc2c5517f64bc223, 0x3fef900000000000, 0x3f8c317384c75f06, 0x3c2806208c04c220
    .quad 0x3fef700000000000, 0x3f9228fb1fea2e28, 0xbc2cd7b66e01c26d, 0x3fef500000000000, 0x3f963d6178690bd6, 0xbbf8ed4d357c9c97, 0x3fef300000000000, 0x3f9a55f548c5c43f
    .quad 0x3c1ec1a5f86d41f9, 0x3fef100000000000, 0x3f9e72bf2813ce51, 0x3c375b44595cab18, 0x3fef000000000000, 0x3fa0415d89e74444, 0x3c4c05cf1d753622, 0x3feee00000000000
    .quad 0x3fa252f32f8d183f, 0xbc4947f792615916, 0x3feec00000000000, 0x3fa466aed42de3ea, 0xbc4cdd6f7f4a137e, 0x3feea00000000000, 0x3fa67c94f2d4bb58, 0x3c40413e6505e603
    .quad 0x3fee800000000000, 0x3fa894aa149fb343, 0x3c3a8be97660a23d, 0x3fee600000000000, 0x3faaaef2d0fb10fc, 0x3c2a353bb42e0add, 0x3fee500000000000, 0x3fabbcebfc68f420
    .quad 0x3c3e5cf3a0f56f72, 0x3fee300000000000, 0x3fadda8adc67ee4e, 0x3c44e6c986f44c55, 0x3fee100000000000, 0x3faffa6911ab9301, 0xbc4cd9f1f95c2eed, 0x3fedf00000000000
    .quad 0x3fb10e45b3cae831, 0xbc5a4a128d192686, 0x3fedd00000000000, 0x3fb2207b5c78549e, 0xbc5cc0fbce104eaa, 0x3fedc00000000000, 0x3fb2aa04a44717a5, 0xbc5d15d38d2fa3f7
    .quad 0x3feda00000000000, 0x3fb3bdf5a7d1ee64, 0x3c47a976d3b5b45f, 0x3fed800000000000, 0x3fb4d3115d207eac, 0x3c5769f42c7842cc, 0x3fed700000000000, 0x3fb55e10050e0384
    .quad 0xbc545f9d61c68c1b, 0x3fed500000000000, 0x3fb674f089365a7a, 0xbc59acd8b33f8fdc, 0x3fed300000000000, 0x3fb78d02263d82d3, 0x3c5abca5b4fdb880, 0x3fed200000000000
    .quad 0x3fb8197e2f40e3f0, 0x3c3b9f2dffbeed43, 0x3fed000000000000, 0x3fb9335e5d594989, 0xbc5478a85704ccb7, 0x3fece00000000000, 0x3fba4e7640b1bc38, 0xbc55b5ca203e4259
    .quad 0x3fecd00000000000, 0x3fbadc77ee5aea8c, 0x3c537d8f39bee659, 0x3fecb00000000000, 0x3fbbf968769fca11, 0xbc4cdc9f6f5f38c7, 0x3fec900000000000, 0x3fbd179788219364
    .quad 0x3c49daf7df76ad2a, 0x3fec800000000000, 0x3fbda727638446a2, 0x3c5401fa71733019, 0x3fec600000000000, 0x3fbec739830a1120, 0xbc4a2bf991780d3f, 0x3fec500000000000
    .quad 0x3fbf57bc7d9005db, 0xbc59361574fb24e2, 0x3fec300000000000, 0x3fc03cdc0a51ec0d, 0x3c639e2d3f8b7d10, 0x3fec200000000000, 0x3fc08598b59e3a07, 0xbc6dd7009902bf32
    .quad 0x3fec000000000000, 0x3fc1178e8227e47c, 0xbc50e63a5f01c691, 0x3febf00000000000, 0x3fc160c8024b27b1, 0xbc62d56ff61c2bfb, 0x3febd00000000000, 0x3fc1f3b925f25d41
    .quad 0x3c462c9ef939ac5d, 0x3febc00000000000, 0x3fc23d712a49c202, 0xbc66e38161051d69, 0x3feba00000000000, 0x3fc2d1610c86813a, 0xbc5499a3f25af95f, 0x3feb900000000000
    .quad 0x3fc31b994d3a4f85, 0xbc5c4716bdfc0cc9, 0x3feb700000000000, 0x3fc3b08b6757f2a9, 0x3c370d6cdf05266c, 0x3feb600000000000, 0x3fc3fb45a59928cc, 0xbc6d87e6a354d056
    .quad 0x3feb400000000000, 0x3fc4913d8333b561, 0xbc50d5604930f135, 0x3feb300000000000, 0x3fc4dc7b897bc1c8, 0xbc6927d47803c5f4, 0x3feb100000000000, 0x3fc5737cc9018cdd
    .quad 0x3c64f4d710fec38e, 0x3feb000000000000, 0x3fc5bf406b543db2, 0xbc21f5b44c0df7e7, 0x3feae00000000000, 0x3fc6574ebe8c133a, 0xbc3d34f0f4621bed, 0x3fead00000000000
    .quad 0x3fc6a399dabbd383, 0x3c696332bd4b341f, 0x3feac00000000000, 0x3fc6f0128b756abc, 0xbc68de59c21e166c, 0x3feaa00000000000, 0x3fc7898d85444c73, 0x3c5ef8f6ebcfb201
    .quad 0x3fea900000000000, 0x3fc7d6903caf5ad0, 0xbc4ac5f0c075b847, 0x3fea700000000000, 0x3fc871213750e994, 0x3c6d685f35eea2a0, 0x3fea600000000000, 0x3fc8beafeb38fe8c
    .quad 0x3c555aa8b6997a40, 0x3fea500000000000, 0x3fc90c6db9fcbcd9, 0x3c6054473941ad99, 0x3fea300000000000, 0x3fc9a8778debaa38, 0x3c6f47dfd871f87f, 0x3fea200000000000
    .quad 0x3fc9f6c407089664, 0x3c435a19605e67ef, 0x3fea100000000000, 0x3fca454082e6ab05, 0x3c5df207dc5c34c6, 0x3fe9f00000000000, 0x3fcae2ca6f672bd4, 0x3c6ab5ca9eaa088a
    .quad 0x3fe9e00000000000, 0x3fcb31d8575bce3d, 0xbc66353ab386a94d, 0x3fe9d00000000000, 0x3fcb811730b823d2, 0x3c3a0ee735d9f0ec, 0x3fe9c00000000000, 0x3fcbd087383bd8ad
    .quad 0x3c3dd355f6a516d7, 0x3fe9a00000000000, 0x3fcc6ffbc6f00f71, 0xbc68e58b2c57a4a5, 0x3fe9900000000000, 0x3fccc000c9db3c52, 0x3c653d154280394f, 0x3fe9800000000000
    .quad 0x3fcd1037f2655e7b, 0x3c660629242471a2, 0x3fe9600000000000, 0x3fcdb13db0d48940, 0x3c5aa11d49f96cb9, 0x3fe9500000000000, 0x3fce020cc6235ab5, 0x3c5fea48dd7b81d1
    .quad 0x3fe9400000000000, 0x3fce530effe71012, 0x3c42276041f43042, 0x3fe9300000000000, 0x3fcea4449f04aaf5, 0xbc6d33919ab94074, 0x3fe9100000000000, 0x3fcf474b134df229
    .quad 0xbc527c77ded76aad, 0x3fe9000000000000, 0x3fcf991c6cb3b379, 0x3c6f665066f980a2, 0x3fe8f00000000000, 0x3fcfeb2233ea07cd, 0x3c28de00938b4c40, 0x3fe8e00000000000
    .quad 0x3fd01eae5626c691, 0xbc418290bd2932e2, 0x3fe8d00000000000, 0x3fd047e60cde83b8, 0xbc70779634061cbc, 0x3fe8b00000000000, 0x3fd09aa572e6c6d4, 0x3c643c2e68684d53
    .quad 0x3fe8a00000000000, 0x3fd0c42d676162e3, 0x3c5162c79d5d11ee, 0x3fe8900000000000, 0x3fd0edd060b78081, 0xbc692b49ef282b09, 0x3fe8800000000000, 0x3fd1178e8227e47c
    .quad 0xbc60e63a5f01c691, 0x3fe8700000000000, 0x3fd14167ef367783, 0x3c1e0936abd4fa6e, 0x3fe8600000000000, 0x3fd16b5ccbacfb73, 0x3c766fbd28b40935, 0x3fe8400000000000
    .quad 0x3fd1bf99635a6b95, 0xbc612aeb84249223, 0x3fe8300000000000, 0x3fd1e9e1678899f4, 0x3c7512c3749a1e4e, 0x3fe8200000000000, 0x3fd214456d0eb8d4, 0x3c6f7ae91aeba60a
    .quad 0x3fe8100000000000, 0x3fd23ec5991eba49, 0x3c3bb75d1addf870, 0x3fe8000000000000, 0x3fd269621134db92, 0x3c7e0efadd9db02b, 0x3fe7f00000000000, 0x3fd2941afb186b7c
    .quad 0xbc6856e61c515740, 0x3fe7e00000000000, 0x3fd2bef07cdc9354, 0xbc782dad7fd86088, 0x3fe7c00000000000, 0x3fd314f1e1d35ce4, 0xbc73d69909e5c3dc, 0x3fe7b00000000000
    .quad 0x3fd3401e12aecba1, 0xbc5cd55b8a4746c0, 0x3fe7a00000000000, 0x3fd36b6776be1117, 0xbc5324f0e883858e, 0x3fe7900000000000, 0x3fd396ce359bbf54, 0xbc5ce2b31b31e8b0
    .quad 0x3fe7800000000000, 0x3fd3c25277333184, 0xbc72ad27e50a8ec6, 0x3fe7700000000000, 0x3fd3edf463c1683e, 0x3c783d680d3c1084, 0x3fe7600000000000, 0x3fd419b423d5e8c7
    .quad 0x3c60dbb243827392, 0x3fe7500000000000, 0x3fd44591e0539f49, 0xbc72b125247b0fa5, 0x3fe7400000000000, 0x3fd4718dc271c41b, 0x3c38fb4c14c56eef, 0x3fe7300000000000
    .quad 0x3fd49da7f3bcc41f, 0xbc69964a168ccaca, 0x3fe7200000000000, 0x3fd4c9e09e172c3c, 0xbc5123615b147a5d, 0x3fe7100000000000, 0x3fd4f637ebba9810, 0xbc758cb3124b9245
    .quad 0x3fe7000000000000, 0x3fd522ae0738a3d8, 0xbc68f7e9b38a6979, 0x3fe6f00000000000, 0x3fd54f431b7be1a9, 0xbc7aacfdbbdab914, 0x3fe6e00000000000, 0x3fd57bf753c8d1fb
    .quad 0xbc60908d15f88b63, 0x3fe6d00000000000, 0x3fd5a8cadbbedfa1, 0xbc5e6c2bdfb3e037
    .balign 4

__lasm_atan_table:
    .zero 16
    .quad 0x3faff55bb72cfdea, 0xbc3c934d86d23f1d, 0x3fbfd5ba9aac2f6e, 0xbc4cd37686760c17, 0x3fc7b97b4bce5b02, 0x3c5347b0b4f881ca, 0x3fcf5b75f92c80dd, 0x3c68ab6e3cf7afbd
    .quad 0x3fd362773707ebcc, 0xbc6963a544b672d8, 0x3fd6f61941e4def1, 0xbc7c63aae6f6e918, 0x3fda64eec3cc23fd, 0xbc724dec1b50b7ff, 0x3fddac670561bb4f, 0x3c7a2b7f222f65e2
    .quad 0x3fe0657e94db30d0, 0xbc7d5b495f6349e6, 0x3fe1e00babdefeb4, 0xbc5928df287a668f, 0x3fe345f01cce37bb, 0x3c81021137c71102, 0x3fe4978fa3269ee1, 0x3c72419a87f2a458
    .quad 0x3fe5d58987169b18, 0x3c60028e4bc5e7ca, 0x3fe700a7c5784634, 0xbc78c34d25aadef6, 0x3fe819d0b7158a4d, 0xbc7bf76229d3b917, 0x3fe921fb54442d18, 0x3c81a62633145c07
    .balign 4

__lasm_erfc_steps:
    .quad 0x3fe8ebef9eac820b, 0x3fd78b56362cef38, 0x3fbafb718e8457f7, 0x3f92c155b8213cf4, 0x3f5fa0e9586aebc7, 0x3f202cf22526545a, 0x3ed411fb0da07713, 0x3e7e355bbaee85cb
    .quad 0x3e1b93de1e27ca3b, 0x3dae8a37a45fc32e, 0x3d34835bd010a41b, 0x3cb0b6c3afdde064
    .balign 4

__lasm_two_over_pi:
    .word 2734261102, 1313084713, 4230436817, 4113882560, 3680671129, 1011060801, 4266746795, 3736847713
    .word 3072618042, 1112396512, 105459434, 164729372, 4263373596, 2972297022, 3900847605, 784024708
    .word 3919343654, 3026157121, 965858873, 2203269620, 2625920907, 3187222587, 536385535, 3724908559
    .word 4012839307, 1510632735, 1832287951, 667617719, 1330003814, 2657085997, 1965537991, 3957715323
    .word 1023883767, 2320667370, 1811636145, 529358088, 1443049542, 4235946923
    .balign 4

signgam:
    .word 0
    .balign 4

__muldc3:
    fmul.d ft3, fa0, fa2
    fmul.d ft2, fa1, fa3
    fmul.d ft1, fa0, fa3
    fmul.d ft0, fa1, fa2
    fsub.d fa5, ft3, ft2
    feq.d a0, fa5, fa5
    fadd.d fa4, ft0, ft1
    bnez a0, .l726_0
    feq.d a0, fa4, fa4
    bnez a0, .l726_0
    feq.d a0, fa0, fa0
    fsub.d ft4, fa0, fa0
    feq.d a1, ft4, ft4
    xori a1, a1, 1
    and a0, a0, a1
    feq.d a1, fa1, fa1
    beqz a0, .l726_1
    fsub.d ft4, fa1, fa1
    j .l726_2
.l726_1:
    li a2, 1
    beqz a1, .l726_3
    fsub.d ft4, fa1, fa1
    feq.d a3, ft4, ft4
    bnez a3, .l726_3
.l726_2:
    feq.d a2, ft4, ft4
    xori a2, a2, 1
    and a1, a1, a2
    feq.d a2, fa2, fa2
    fcvt.d.w ft6, zero
    bnez a2, .l726_4
    fsgnj.d fa2, ft6, fa2
.l726_4:
    fcvt.d.wu ft4, a0
    feq.d a0, fa3, fa3
    fcvt.d.wu ft5, a1
    bnez a0, .l726_5
    fsgnj.d fa3, ft6, fa3
.l726_5:
    li a2, 0
    fsgnj.d fa0, ft4, fa0
    fsgnj.d fa1, ft5, fa1
.l726_3:
    feq.d a0, fa2, fa2
    fsub.d ft4, fa2, fa2
    feq.d a1, fa3, fa3
    feq.d a3, ft4, ft4
    beqz a0, .l726_6
    bnez a3, .l726_6
    fsub.d ft4, fa3, fa3
    j .l726_7
.l726_6:
    beqz a1, .l726_8
    fsub.d ft4, fa3, fa3
    feq.d a4, ft4, ft4
    bnez a4, .l726_8
.l726_7:
    fcvt.d.w fa4, zero
    xori a2, a3, 1
    fmv.d fa5, fa4
    beqz a1, .l726_9
    feq.d a1, ft4, ft4
    xori a1, a1, 1
    fcvt.d.w fa5, a1
.l726_9:
    feq.d a1, fa0, fa0
    and a0, a0, a2
    bnez a1, .l726_10
    fsgnj.d fa0, fa4, fa0
.l726_10:
    feq.d a1, fa1, fa1
    fcvt.d.w ft0, a0
    bnez a1, .l726_11
    fsgnj.d fa1, fa4, fa1
.l726_11:
    fsgnj.d fa2, ft0, fa2
.l726_12:
    fsgnj.d fa3, fa5, fa3
.l726_13:
    fmul.d fa5, fa2, fa0
    fmul.d fa4, fa3, fa1
    fsub.d fa5, fa5, fa4
    fli.d fa4, inf
    fmul.d fa5, fa5, fa4
    fmul.d fa3, fa3, fa0
    fmul.d fa2, fa2, fa1
    fadd.d fa3, fa2, fa3
    fmul.d fa4, fa3, fa4
.l726_0:
    fmv.d fa0, fa5
    fmv.d fa1, fa4
    ret
.l726_8:
    beqz a2, .l726_13
    feq.d a2, ft3, ft3
    beqz a2, .l726_14
    fsub.d ft3, ft3, ft3
    feq.d a2, ft3, ft3
    beqz a2, .l726_15
.l726_14:
    feq.d a2, ft2, ft2
    beqz a2, .l726_16
    fsub.d ft2, ft2, ft2
    feq.d a2, ft2, ft2
    beqz a2, .l726_15
.l726_16:
    feq.d a2, ft1, ft1
    beqz a2, .l726_17
    fsub.d ft1, ft1, ft1
    feq.d a2, ft1, ft1
    beqz a2, .l726_15
.l726_17:
    feq.d a2, ft0, ft0
    beqz a2, .l726_0
    fsub.d ft0, ft0, ft0
    feq.d a2, ft0, ft0
    bnez a2, .l726_0
.l726_15:
    feq.d a2, fa0, fa0
    fcvt.d.w fa5, zero
    bnez a2, .l726_18
    fsgnj.d fa0, fa5, fa0
.l726_18:
    feq.d a2, fa1, fa1
    beqz a2, .l726_19
    beqz a0, .l726_20
.l726_21:
    beqz a1, .l726_12
    j .l726_13
.l726_19:
    fsgnj.d fa1, fa5, fa1
    bnez a0, .l726_21
.l726_20:
    fsgnj.d fa2, fa5, fa2
    beqz a1, .l726_12
    j .l726_13

__muldc3.ilp32:
    lw t0, 0(sp)
    fmvp.d.x fa5, a7, t0
    fmvp.d.x fa4, a3, a4
    fmvp.d.x fa3, a5, a6
    fmvp.d.x fa2, a1, a2
    fmul.d ft3, fa2, fa3
    fmul.d ft2, fa4, fa5
    fmul.d ft1, fa2, fa5
    fmul.d ft0, fa4, fa3
    fsub.d fa1, ft3, ft2
    feq.d a1, fa1, fa1
    fadd.d fa0, ft0, ft1
    bnez a1, .l727_0
    feq.d a1, fa0, fa0
    bnez a1, .l727_0
    feq.d a1, fa2, fa2
    fsub.d ft4, fa2, fa2
    feq.d a2, ft4, ft4
    xori a2, a2, 1
    and a1, a1, a2
    feq.d a2, fa4, fa4
    beqz a1, .l727_1
    fsub.d ft4, fa4, fa4
    j .l727_2
.l727_1:
    li a3, 1
    beqz a2, .l727_3
    fsub.d ft4, fa4, fa4
    feq.d a4, ft4, ft4
    bnez a4, .l727_3
.l727_2:
    feq.d a3, ft4, ft4
    xori a3, a3, 1
    and a2, a2, a3
    feq.d a3, fa3, fa3
    fcvt.d.w ft6, zero
    bnez a3, .l727_4
    fsgnj.d fa3, ft6, fa3
.l727_4:
    fcvt.d.wu ft4, a1
    feq.d a1, fa5, fa5
    fcvt.d.wu ft5, a2
    bnez a1, .l727_5
    fsgnj.d fa5, ft6, fa5
.l727_5:
    li a3, 0
    fsgnj.d fa2, ft4, fa2
    fsgnj.d fa4, ft5, fa4
.l727_3:
    feq.d a1, fa3, fa3
    fsub.d ft4, fa3, fa3
    feq.d a2, fa5, fa5
    feq.d a4, ft4, ft4
    beqz a1, .l727_6
    bnez a4, .l727_6
    fsub.d ft4, fa5, fa5
    j .l727_7
.l727_6:
    beqz a2, .l727_8
    fsub.d ft4, fa5, fa5
    feq.d a5, ft4, ft4
    bnez a5, .l727_8
.l727_7:
    fcvt.d.w fa0, zero
    xori a3, a4, 1
    fmv.d fa1, fa0
    beqz a2, .l727_9
    feq.d a2, ft4, ft4
    xori a2, a2, 1
    fcvt.d.w fa1, a2
.l727_9:
    feq.d a2, fa2, fa2
    and a1, a1, a3
    bnez a2, .l727_10
    fsgnj.d fa2, fa0, fa2
.l727_10:
    feq.d a2, fa4, fa4
    fcvt.d.w ft0, a1
    bnez a2, .l727_11
    fsgnj.d fa4, fa0, fa4
.l727_11:
    fsgnj.d fa3, ft0, fa3
.l727_12:
    fsgnj.d fa5, fa1, fa5
.l727_13:
    fmul.d fa1, fa3, fa2
    fmul.d fa0, fa5, fa4
    fsub.d fa1, fa1, fa0
    fli.d fa0, inf
    fmul.d fa1, fa1, fa0
    fmul.d fa5, fa5, fa2
    fmul.d fa4, fa3, fa4
    fadd.d fa5, fa4, fa5
    fmul.d fa0, fa5, fa0
.l727_0:
    fsd fa1, 0(a0)
    fsd fa0, 8(a0)
    ret
.l727_8:
    beqz a3, .l727_13
    feq.d a3, ft3, ft3
    beqz a3, .l727_14
    fsub.d ft3, ft3, ft3
    feq.d a3, ft3, ft3
    beqz a3, .l727_15
.l727_14:
    feq.d a3, ft2, ft2
    beqz a3, .l727_16
    fsub.d ft2, ft2, ft2
    feq.d a3, ft2, ft2
    beqz a3, .l727_15
.l727_16:
    feq.d a3, ft1, ft1
    beqz a3, .l727_17
    fsub.d ft1, ft1, ft1
    feq.d a3, ft1, ft1
    beqz a3, .l727_15
.l727_17:
    feq.d a3, ft0, ft0
    beqz a3, .l727_0
    fsub.d ft0, ft0, ft0
    feq.d a3, ft0, ft0
    bnez a3, .l727_0
.l727_15:
    feq.d a3, fa2, fa2
    fcvt.d.w fa1, zero
    bnez a3, .l727_18
    fsgnj.d fa2, fa1, fa2
.l727_18:
    feq.d a3, fa4, fa4
    beqz a3, .l727_19
    beqz a1, .l727_20
.l727_21:
    beqz a2, .l727_12
    j .l727_13
.l727_19:
    fsgnj.d fa4, fa1, fa4
    bnez a1, .l727_21
.l727_20:
    fsgnj.d fa3, fa1, fa3
    beqz a2, .l727_12
    j .l727_13

__divdc3:
    addi sp, sp, -80
    sw ra, 76(sp)
    fsd fs0, 64(sp)
    fsd fs1, 56(sp)
    fsd fs2, 48(sp)
    fsd fs3, 40(sp)
    fsd fs4, 32(sp)
    fsd fs5, 24(sp)
    fsd fs6, 16(sp)
    fsd fs7, 8(sp)
    fmv.d fs2, fa2
    fcvt.d.w fa5, zero
    flt.d a0, fa2, fa5
    fmv.d fs3, fa3
    fmv.d fs0, fa1
    fmv.d fs1, fa0
    bnez a0, .l728_0
    fmv.d fa0, fs2
    j .l728_1
.l728_0:
    fneg.d fa0, fs2
.l728_1:
    flt.d a0, fs3, fa5
    bnez a0, .l728_2
    fmv.d fa4, fs3
    j .l728_3
.l728_2:
    fneg.d fa4, fs3
.l728_3:
    flt.d a0, fs1, fa5
    bnez a0, .l728_4
    fmv.d fs6, fs1
    j .l728_5
.l728_4:
    fneg.d fs6, fs1
.l728_5:
    flt.d a0, fs0, fa5
    bnez a0, .l728_6
    fmv.d fs7, fs0
    j .l728_7
.l728_6:
    fneg.d fs7, fs0
.l728_7:
    sw zero, 4(sp)
    flt.d a0, fa4, fa0
    sw zero, 0(sp)
    bnez a0, .l728_8
    fmv.d fa0, fa4
.l728_8:
    flt.d a0, fa0, fa5
    flt.d a1, fa5, fa0
    or a0, a1, a0
    fmv.d fs4, fs3
    fmv.d fs5, fs2
    beqz a0, .l728_9
    fsub.d fa5, fa0, fa0
    feq.d a0, fa5, fa5
    fmv.d fs4, fs3
    fmv.d fs5, fs2
    beqz a0, .l728_9
    addi a0, sp, 4
    call frexp
    lw a0, 4(sp)
    neg a0, a0
    fmv.d fa0, fs2
    call scalbn
    lw a0, 4(sp)
    fmv.d fs5, fa0
    neg a0, a0
    fmv.d fa0, fs3
    call scalbn
    fmv.d fs4, fa0
.l728_9:
    flt.d a0, fs7, fs6
    bnez a0, .l728_10
    fmv.d fs6, fs7
.l728_10:
    fcvt.d.w fa5, zero
    flt.d a0, fs6, fa5
    flt.d a1, fa5, fs6
    or a0, a1, a0
    beqz a0, .l728_11
    fsub.d fa5, fs6, fs6
    feq.d a0, fa5, fa5
    beqz a0, .l728_11
    mv a0, sp
    fmv.d fa0, fs6
    call frexp
    lw a0, 0(sp)
    neg a0, a0
    fmv.d fa0, fs1
    call scalbn
    lw a0, 0(sp)
    fmv.d fs1, fa0
    neg a0, a0
    fmv.d fa0, fs0
    call scalbn
    fmv.d fs0, fa0
.l728_11:
    fmul.d fa5, fs5, fs5
    fmul.d fa4, fs4, fs4
    fadd.d fs7, fa4, fa5
    fcvt.d.w fa5, zero
    feq.d a0, fs7, fa5
    bnez a0, .l728_12
    fsub.d fa5, fs1, fs1
    feq.d a1, fa5, fa5
    fsub.d fa5, fs0, fs0
    feq.d a0, fa5, fa5
    beqz a1, .l728_13
    bnez a0, .l728_12
.l728_13:
    fcvt.d.w fa5, zero
    beqz a1, .l728_14
    fsgnj.d fs1, fa5, fs1
.l728_14:
    beqz a0, .l728_15
    fcvt.d.w fa5, zero
    fsgnj.d fs0, fa5, fs0
.l728_15:
    fmv.d fs4, fs3
    fmv.d fs5, fs2
.l728_12:
    fmul.d fa5, fs5, fs1
    lw a0, 0(sp)
    lw a1, 4(sp)
    fmul.d fa4, fs4, fs0
    fadd.d fa5, fa4, fa5
    fdiv.d fa0, fa5, fs7
    sub a0, a0, a1
    call scalbn
    fmv.d fs6, fa0
    fmul.d fa5, fs5, fs0
    lw a0, 0(sp)
    lw a1, 4(sp)
    fmul.d fa4, fs4, fs1
    fsub.d fa5, fa5, fa4
    fdiv.d fa0, fa5, fs7
    sub a0, a0, a1
    call scalbn
    feq.d a0, fs6, fs6
    fmv.d fa1, fa0
    bnez a0, .l728_16
    feq.d a0, fa1, fa1
    bnez a0, .l728_16
    fcvt.d.w fa5, zero
    feq.d a0, fs7, fa5
    feq.d a1, fs0, fs0
    feq.d a2, fs1, fs1
    beqz a0, .l728_17
    bnez a1, .l728_18
    bnez a2, .l728_18
.l728_17:
    fsub.d fa5, fs1, fs1
    feq.d a0, fa5, fa5
    beqz a2, .l728_19
    bnez a0, .l728_19
    fsub.d fa5, fs5, fs5
    feq.d a3, fa5, fa5
    bnez a3, .l728_20
    j .l728_21
.l728_19:
    fsub.d fa5, fs5, fs5
    feq.d a3, fa5, fa5
    and a3, a3, a1
    beqz a3, .l728_21
    fsub.d fa4, fs0, fs0
    feq.d a3, fa4, fa4
    bnez a3, .l728_21
.l728_20:
    fsub.d fa5, fs4, fs4
    feq.d a3, fa5, fa5
    beqz a3, .l728_22
    xori a0, a0, 1
    and a0, a2, a0
    fcvt.d.w fa5, a0
    fsgnj.d fa5, fa5, fs1
    fcvt.d.w fa4, zero
    beqz a1, .l728_23
    fsub.d fa4, fs0, fs0
    feq.d a0, fa4, fa4
    xori a0, a0, 1
    fcvt.d.w fa4, a0
.l728_23:
    fsgnj.d fa4, fa4, fs0
    fmul.d fa3, fa5, fs2
    fmul.d fa2, fa4, fs3
    fadd.d fa3, fa2, fa3
    fli.d fa2, inf
    fmul.d fs6, fa3, fa2
    fmul.d fa4, fa4, fs2
    fmul.d fa5, fa5, fs3
    fsub.d fa5, fa4, fa5
    fmul.d fa1, fa5, fa2
    j .l728_16
.l728_18:
    fli.d fa5, inf
    fsgnj.d fa5, fa5, fs5
    fmul.d fs6, fa5, fs1
    fmul.d fa1, fa5, fs0
    j .l728_16
.l728_22:
    fsub.d fa5, fs5, fs5
.l728_21:
    feq.d a2, fs5, fs5
    feq.d a1, fs4, fs4
    feq.d a3, fa5, fa5
    beqz a2, .l728_24
    beqz a3, .l728_25
.l728_24:
    fsub.d fa5, fs4, fs4
    feq.d a4, fa5, fa5
    bnez a4, .l728_16
    and a0, a0, a1
.l728_25:
    beqz a0, .l728_16
    fsub.d fa5, fs0, fs0
    feq.d a0, fa5, fa5
    beqz a0, .l728_16
    xori a0, a3, 1
    and a0, a2, a0
    fcvt.d.w fa4, a0
    fcvt.d.w fa5, zero
    fsgnj.d fa4, fa4, fs5
    fmv.d fa3, fa5
    beqz a1, .l728_26
    fsub.d fa3, fs4, fs4
    feq.d a0, fa3, fa3
    xori a0, a0, 1
    fcvt.d.w fa3, a0
.l728_26:
    fsgnj.d fa3, fa3, fs4
    fmul.d fa2, fs1, fa4
    fmul.d fa1, fs0, fa3
    fadd.d fa2, fa1, fa2
    fmul.d fs6, fa2, fa5
    fmul.d fa4, fs0, fa4
    fmul.d fa3, fs1, fa3
    fsub.d fa4, fa4, fa3
    fmul.d fa1, fa4, fa5
.l728_16:
    fmv.d fa0, fs6
    lw ra, 76(sp)
    fld fs0, 64(sp)
    fld fs1, 56(sp)
    fld fs2, 48(sp)
    fld fs3, 40(sp)
    fld fs4, 32(sp)
    fld fs5, 24(sp)
    fld fs6, 16(sp)
    fld fs7, 8(sp)
    addi sp, sp, 80
    ret

__divdc3.ilp32:
    addi sp, sp, -80
    sw ra, 76(sp)
    sw s0, 72(sp)
    mv s0, a0
    lw a0, 80(sp)
    fmvp.d.x fa0, a5, a6
    fcvt.d.w fa4, zero
    flt.d a5, fa0, fa4
    fmvp.d.x ft0, a7, a0
    bnez a5, .l729_0
    fmv.d fa5, fa0
    j .l729_1
.l729_0:
    fneg.d fa5, fa0
.l729_1:
    flt.d a0, ft0, fa4
    fmvp.d.x fa1, a1, a2
    bnez a0, .l729_2
    fmv.d fa3, ft0
    j .l729_3
.l729_2:
    fneg.d fa3, ft0
.l729_3:
    flt.d a0, fa1, fa4
    fmvp.d.x fa2, a3, a4
    bnez a0, .l729_4
    fmv.d ft3, fa1
    j .l729_5
.l729_4:
    fneg.d ft3, fa1
.l729_5:
    flt.d a0, fa2, fa4
    bnez a0, .l729_6
    fmv.d ft4, fa2
    j .l729_7
.l729_6:
    fneg.d ft4, fa2
.l729_7:
    sw zero, 68(sp)
    flt.d a0, fa3, fa5
    sw zero, 64(sp)
    bnez a0, .l729_8
    fmv.d fa5, fa3
.l729_8:
    flt.d a0, fa5, fa4
    flt.d a1, fa4, fa5
    or a0, a1, a0
    fmv.d ft1, ft0
    fmv.d fa3, fa0
    fsd fa0, 16(sp)
    fsd ft0, 8(sp)
    fsd fa2, 48(sp)
    fsd fa1, 56(sp)
    beqz a0, .l729_9
    fsub.d fa4, fa5, fa5
    feq.d a0, fa4, fa4
    fmv.d ft1, ft0
    fmv.d fa3, fa0
    beqz a0, .l729_9
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    addi a2, sp, 68
    fsd ft3, 32(sp)
    fsd ft4, 24(sp)
    call frexp
    lw a0, 68(sp)
    neg a2, a0
    fld fa5, 16(sp)
    fmv.x.w a0, fa5
    fld fa5, 16(sp)
    fmvh.x.d a1, fa5
    call scalbn
    lw a2, 68(sp)
    fmvp.d.x fa5, a0, a1
    fsd fa5, 40(sp)
    neg a2, a2
    fld fa5, 8(sp)
    fmv.x.w a0, fa5
    fld fa5, 8(sp)
    fmvh.x.d a1, fa5
    call scalbn
    fld ft4, 24(sp)
    fld ft3, 32(sp)
    fld fa3, 40(sp)
    fld ft0, 8(sp)
    fld fa0, 16(sp)
    fld fa2, 48(sp)
    fmvp.d.x ft1, a0, a1
.l729_9:
    flt.d a0, ft4, ft3
    bnez a0, .l729_10
    fmv.d ft3, ft4
.l729_10:
    fcvt.d.w fa5, zero
    flt.d a0, ft3, fa5
    flt.d a1, fa5, ft3
    or a0, a1, a0
    beqz a0, .l729_11
    fsub.d fa5, ft3, ft3
    feq.d a0, fa5, fa5
    beqz a0, .l729_11
    fmv.x.w a0, ft3
    fmvh.x.d a1, ft3
    addi a2, sp, 64
    fsd ft1, 24(sp)
    fsd fa3, 40(sp)
    call frexp
    lw a0, 64(sp)
    neg a2, a0
    fld fa5, 56(sp)
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    call scalbn
    lw a2, 64(sp)
    fmvp.d.x fa5, a0, a1
    fsd fa5, 56(sp)
    neg a2, a2
    fld fa5, 48(sp)
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    call scalbn
    fld fa3, 40(sp)
    fld ft1, 24(sp)
    fld ft0, 8(sp)
    fld fa0, 16(sp)
    fmvp.d.x fa2, a0, a1
.l729_11:
    fmul.d fa5, fa3, fa3
    fmul.d fa4, ft1, ft1
    fadd.d fa4, fa4, fa5
    fcvt.d.w fa5, zero
    fsd fa4, 32(sp)
    feq.d a0, fa4, fa5
    bnez a0, .l729_12
    fld fa4, 56(sp)
    fsub.d fa5, fa4, fa4
    feq.d a1, fa5, fa5
    fsub.d fa5, fa2, fa2
    feq.d a0, fa5, fa5
    beqz a1, .l729_13
    bnez a0, .l729_14
.l729_13:
    fcvt.d.w fa5, zero
    beqz a1, .l729_15
    fsgnj.d fa4, fa5, fa4
.l729_15:
    beqz a0, .l729_16
    fcvt.d.w fa5, zero
    fsgnj.d fa2, fa5, fa2
.l729_16:
    fmv.d ft1, ft0
    fmv.d fa3, fa0
    j .l729_14
.l729_12:
    fld fa4, 56(sp)
.l729_14:
    fsd fa3, 40(sp)
    fsd fa2, 48(sp)
    fsd fa4, 56(sp)
    fsd ft1, 24(sp)
    fmul.d fa5, fa3, fa4
    lw a0, 64(sp)
    lw a1, 68(sp)
    fmul.d fa4, ft1, fa2
    fadd.d fa5, fa4, fa5
    fld fa4, 32(sp)
    fdiv.d fa5, fa5, fa4
    sub a2, a0, a1
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    call scalbn
    fmvp.d.x fa5, a0, a1
    fsd fa5, 0(sp)
    fld fa5, 48(sp)
    fld fa4, 40(sp)
    fmul.d fa5, fa4, fa5
    lw a0, 64(sp)
    lw a1, 68(sp)
    fld fa3, 24(sp)
    fld fa4, 56(sp)
    fmul.d fa4, fa3, fa4
    fsub.d fa5, fa5, fa4
    fld fa4, 32(sp)
    fdiv.d fa5, fa5, fa4
    sub a2, a0, a1
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    call scalbn
    fld ft1, 0(sp)
    feq.d a2, ft1, ft1
    fmvp.d.x fa5, a0, a1
    bnez a2, .l729_17
    feq.d a0, fa5, fa5
    bnez a0, .l729_17
    fcvt.d.w fa4, zero
    fld fa3, 32(sp)
    feq.d a0, fa3, fa4
    fld fa0, 48(sp)
    feq.d a1, fa0, fa0
    fld ft0, 56(sp)
    feq.d a2, ft0, ft0
    beqz a0, .l729_18
    bnez a1, .l729_19
    bnez a2, .l729_19
.l729_18:
    fsub.d fa4, ft0, ft0
    feq.d a0, fa4, fa4
    fld fa1, 40(sp)
    beqz a2, .l729_20
    bnez a0, .l729_20
    fsub.d fa4, fa1, fa1
    feq.d a3, fa4, fa4
    fld fa2, 24(sp)
    bnez a3, .l729_21
    j .l729_22
.l729_20:
    fsub.d fa4, fa1, fa1
    feq.d a3, fa4, fa4
    and a3, a3, a1
    fld fa2, 24(sp)
    beqz a3, .l729_22
    fsub.d fa3, fa0, fa0
    feq.d a3, fa3, fa3
    bnez a3, .l729_22
.l729_21:
    fsub.d fa4, fa2, fa2
    feq.d a3, fa4, fa4
    beqz a3, .l729_23
    xori a0, a0, 1
    and a0, a2, a0
    fcvt.d.w fa5, a0
    fsgnj.d fa5, fa5, ft0
    fcvt.d.w fa4, zero
    beqz a1, .l729_24
    fsub.d fa4, fa0, fa0
    feq.d a0, fa4, fa4
    xori a0, a0, 1
    fcvt.d.w fa4, a0
.l729_24:
    fsgnj.d fa4, fa4, fa0
    fld fa1, 16(sp)
    fmul.d fa3, fa5, fa1
    fld fa0, 8(sp)
    fmul.d fa2, fa4, fa0
    fadd.d fa3, fa2, fa3
    fli.d fa2, inf
    fmul.d ft1, fa3, fa2
    fmul.d fa4, fa4, fa1
    fmul.d fa5, fa5, fa0
    fsub.d fa5, fa4, fa5
    fmul.d fa5, fa5, fa2
    j .l729_17
.l729_19:
    fli.d fa5, inf
    fld fa4, 40(sp)
    fsgnj.d fa5, fa5, fa4
    fmul.d ft1, fa5, ft0
    fmul.d fa5, fa5, fa0
    j .l729_17
.l729_23:
    fsub.d fa4, fa1, fa1
.l729_22:
    feq.d a2, fa1, fa1
    feq.d a1, fa2, fa2
    feq.d a3, fa4, fa4
    beqz a2, .l729_25
    beqz a3, .l729_26
.l729_25:
    fsub.d fa4, fa2, fa2
    feq.d a4, fa4, fa4
    bnez a4, .l729_17
    and a0, a0, a1
.l729_26:
    beqz a0, .l729_17
    fsub.d fa4, fa0, fa0
    feq.d a0, fa4, fa4
    beqz a0, .l729_17
    xori a0, a3, 1
    and a0, a2, a0
    fcvt.d.w fa4, a0
    fcvt.d.w fa5, zero
    fsgnj.d fa4, fa4, fa1
    fmv.d fa3, fa5
    beqz a1, .l729_27
    fsub.d fa3, fa2, fa2
    feq.d a0, fa3, fa3
    xori a0, a0, 1
    fcvt.d.w fa3, a0
.l729_27:
    fsgnj.d fa3, fa3, fa2
    fmul.d fa2, ft0, fa4
    fmul.d fa1, fa0, fa3
    fadd.d fa2, fa1, fa2
    fmul.d ft1, fa2, fa5
    fmul.d fa4, fa0, fa4
    fmul.d fa3, ft0, fa3
    fsub.d fa4, fa4, fa3
    fmul.d fa5, fa4, fa5
.l729_17:
    fsd ft1, 0(s0)
    fsd fa5, 8(s0)
    lw ra, 76(sp)
    lw s0, 72(sp)
    addi sp, sp, 80
    ret

__mulsc3:
    fmul.s ft3, fa0, fa2
    fmul.s ft2, fa1, fa3
    fmul.s ft1, fa0, fa3
    fmul.s ft0, fa1, fa2
    fsub.s fa5, ft3, ft2
    feq.s a0, fa5, fa5
    fadd.s fa4, ft0, ft1
    bnez a0, .l730_0
    feq.s a0, fa4, fa4
    bnez a0, .l730_0
    feq.s a0, fa0, fa0
    fsub.s ft4, fa0, fa0
    feq.s a1, ft4, ft4
    xori a1, a1, 1
    and a0, a0, a1
    feq.s a1, fa1, fa1
    beqz a0, .l730_1
    fsub.s ft4, fa1, fa1
    j .l730_2
.l730_1:
    li a2, 1
    beqz a1, .l730_3
    fsub.s ft4, fa1, fa1
    feq.s a3, ft4, ft4
    bnez a3, .l730_3
.l730_2:
    feq.s a2, ft4, ft4
    xori a2, a2, 1
    and a1, a1, a2
    feq.s a2, fa2, fa2
    fmv.w.x ft6, zero
    bnez a2, .l730_4
    fsgnj.s fa2, ft6, fa2
.l730_4:
    fcvt.s.wu ft4, a0
    feq.s a0, fa3, fa3
    fcvt.s.wu ft5, a1
    bnez a0, .l730_5
    fsgnj.s fa3, ft6, fa3
.l730_5:
    li a2, 0
    fsgnj.s fa0, ft4, fa0
    fsgnj.s fa1, ft5, fa1
.l730_3:
    feq.s a0, fa2, fa2
    fsub.s ft4, fa2, fa2
    feq.s a1, fa3, fa3
    feq.s a3, ft4, ft4
    beqz a0, .l730_6
    bnez a3, .l730_6
    fsub.s ft4, fa3, fa3
    j .l730_7
.l730_6:
    beqz a1, .l730_8
    fsub.s ft4, fa3, fa3
    feq.s a4, ft4, ft4
    bnez a4, .l730_8
.l730_7:
    fmv.w.x fa4, zero
    xori a2, a3, 1
    fmv.s fa5, fa4
    beqz a1, .l730_9
    feq.s a1, ft4, ft4
    xori a1, a1, 1
    fcvt.s.w fa5, a1
.l730_9:
    feq.s a1, fa0, fa0
    and a0, a0, a2
    bnez a1, .l730_10
    fsgnj.s fa0, fa4, fa0
.l730_10:
    feq.s a1, fa1, fa1
    fcvt.s.w ft0, a0
    bnez a1, .l730_11
    fsgnj.s fa1, fa4, fa1
.l730_11:
    fsgnj.s fa2, ft0, fa2
.l730_12:
    fsgnj.s fa3, fa5, fa3
.l730_13:
    fmul.s fa5, fa2, fa0
    fmul.s fa4, fa3, fa1
    fsub.s fa5, fa5, fa4
    fli.s fa4, inf
    fmul.s fa5, fa5, fa4
    fmul.s fa3, fa3, fa0
    fmul.s fa2, fa2, fa1
    fadd.s fa3, fa2, fa3
    fmul.s fa4, fa3, fa4
.l730_0:
    fmv.s fa0, fa5
    fmv.s fa1, fa4
    ret
.l730_8:
    beqz a2, .l730_13
    feq.s a2, ft3, ft3
    beqz a2, .l730_14
    fsub.s ft3, ft3, ft3
    feq.s a2, ft3, ft3
    beqz a2, .l730_15
.l730_14:
    feq.s a2, ft2, ft2
    beqz a2, .l730_16
    fsub.s ft2, ft2, ft2
    feq.s a2, ft2, ft2
    beqz a2, .l730_15
.l730_16:
    feq.s a2, ft1, ft1
    beqz a2, .l730_17
    fsub.s ft1, ft1, ft1
    feq.s a2, ft1, ft1
    beqz a2, .l730_15
.l730_17:
    feq.s a2, ft0, ft0
    beqz a2, .l730_0
    fsub.s ft0, ft0, ft0
    feq.s a2, ft0, ft0
    bnez a2, .l730_0
.l730_15:
    feq.s a2, fa0, fa0
    fmv.w.x fa5, zero
    bnez a2, .l730_18
    fsgnj.s fa0, fa5, fa0
.l730_18:
    feq.s a2, fa1, fa1
    beqz a2, .l730_19
    beqz a0, .l730_20
.l730_21:
    beqz a1, .l730_12
    j .l730_13
.l730_19:
    fsgnj.s fa1, fa5, fa1
    bnez a0, .l730_21
.l730_20:
    fsgnj.s fa2, fa5, fa2
    beqz a1, .l730_12
    j .l730_13

__mulsc3.ilp32:
    fmv.w.x fa5, a3
    fmv.w.x fa4, a1
    fmv.w.x fa3, a2
    fmv.w.x fa2, a0
    fmul.s ft3, fa2, fa3
    fmul.s ft2, fa4, fa5
    fmul.s ft1, fa2, fa5
    fmul.s ft0, fa4, fa3
    fsub.s fa1, ft3, ft2
    feq.s a0, fa1, fa1
    fadd.s fa0, ft0, ft1
    bnez a0, .l731_0
    feq.s a0, fa0, fa0
    bnez a0, .l731_0
    feq.s a0, fa2, fa2
    fsub.s ft4, fa2, fa2
    feq.s a1, ft4, ft4
    xori a1, a1, 1
    and a0, a0, a1
    feq.s a1, fa4, fa4
    beqz a0, .l731_1
    fsub.s ft4, fa4, fa4
    j .l731_2
.l731_1:
    li a2, 1
    beqz a1, .l731_3
    fsub.s ft4, fa4, fa4
    feq.s a3, ft4, ft4
    bnez a3, .l731_3
.l731_2:
    feq.s a2, ft4, ft4
    xori a2, a2, 1
    and a1, a1, a2
    feq.s a2, fa3, fa3
    fmv.w.x ft6, zero
    bnez a2, .l731_4
    fsgnj.s fa3, ft6, fa3
.l731_4:
    fcvt.s.wu ft4, a0
    feq.s a0, fa5, fa5
    fcvt.s.wu ft5, a1
    bnez a0, .l731_5
    fsgnj.s fa5, ft6, fa5
.l731_5:
    li a2, 0
    fsgnj.s fa2, ft4, fa2
    fsgnj.s fa4, ft5, fa4
.l731_3:
    feq.s a0, fa3, fa3
    fsub.s ft4, fa3, fa3
    feq.s a1, fa5, fa5
    feq.s a3, ft4, ft4
    beqz a0, .l731_6
    bnez a3, .l731_6
    fsub.s ft4, fa5, fa5
    j .l731_7
.l731_6:
    beqz a1, .l731_8
    fsub.s ft4, fa5, fa5
    feq.s a4, ft4, ft4
    bnez a4, .l731_8
.l731_7:
    fmv.w.x fa0, zero
    xori a2, a3, 1
    fmv.s fa1, fa0
    beqz a1, .l731_9
    feq.s a1, ft4, ft4
    xori a1, a1, 1
    fcvt.s.w fa1, a1
.l731_9:
    feq.s a1, fa2, fa2
    and a0, a0, a2
    bnez a1, .l731_10
    fsgnj.s fa2, fa0, fa2
.l731_10:
    feq.s a1, fa4, fa4
    fcvt.s.w ft0, a0
    bnez a1, .l731_11
    fsgnj.s fa4, fa0, fa4
.l731_11:
    fsgnj.s fa3, ft0, fa3
.l731_12:
    fsgnj.s fa5, fa1, fa5
.l731_13:
    fmul.s fa1, fa3, fa2
    fmul.s fa0, fa5, fa4
    fsub.s fa1, fa1, fa0
    fli.s fa0, inf
    fmul.s fa1, fa1, fa0
    fmul.s fa5, fa5, fa2
    fmul.s fa4, fa3, fa4
    fadd.s fa5, fa4, fa5
    fmul.s fa0, fa5, fa0
.l731_0:
    fmv.x.w a0, fa1
    fmv.x.w a1, fa0
    ret
.l731_8:
    beqz a2, .l731_13
    feq.s a2, ft3, ft3
    beqz a2, .l731_14
    fsub.s ft3, ft3, ft3
    feq.s a2, ft3, ft3
    beqz a2, .l731_15
.l731_14:
    feq.s a2, ft2, ft2
    beqz a2, .l731_16
    fsub.s ft2, ft2, ft2
    feq.s a2, ft2, ft2
    beqz a2, .l731_15
.l731_16:
    feq.s a2, ft1, ft1
    beqz a2, .l731_17
    fsub.s ft1, ft1, ft1
    feq.s a2, ft1, ft1
    beqz a2, .l731_15
.l731_17:
    feq.s a2, ft0, ft0
    beqz a2, .l731_0
    fsub.s ft0, ft0, ft0
    feq.s a2, ft0, ft0
    bnez a2, .l731_0
.l731_15:
    feq.s a2, fa2, fa2
    fmv.w.x fa1, zero
    bnez a2, .l731_18
    fsgnj.s fa2, fa1, fa2
.l731_18:
    feq.s a2, fa4, fa4
    beqz a2, .l731_19
    beqz a0, .l731_20
.l731_21:
    beqz a1, .l731_12
    j .l731_13
.l731_19:
    fsgnj.s fa4, fa1, fa4
    bnez a0, .l731_21
.l731_20:
    fsgnj.s fa3, fa1, fa3
    beqz a1, .l731_12
    j .l731_13

__lasm_divsc3:
    fmul.s fa5, fa2, fa2
    fmul.s fa4, fa3, fa3
    fadd.s fa4, fa5, fa4
    fmv.w.x ft0, zero
    feq.s a0, fa4, ft0
    bnez a0, .l732_0
    fsub.s fa5, fa0, fa0
    fsub.s ft1, fa1, fa1
    feq.s a1, ft1, ft1
    feq.s a2, fa5, fa5
    and a3, a2, a1
    beqz a3, .l732_1
.l732_0:
    fmul.s fa5, fa0, fa2
    fmul.s ft1, fa1, fa3
    fadd.s fa5, ft1, fa5
    fdiv.s fa5, fa5, fa4
    fmul.s ft1, fa1, fa2
    fmul.s ft2, fa0, fa3
    fsub.s ft1, ft1, ft2
    feq.s a1, fa5, fa5
    fdiv.s fa4, ft1, fa4
    bnez a1, .l732_2
    feq.s a1, fa4, fa4
    bnez a1, .l732_2
    feq.s a1, fa1, fa1
    feq.s a2, fa0, fa0
    beqz a0, .l732_3
    bnez a1, .l732_4
    bnez a2, .l732_4
.l732_3:
    fsub.s ft1, fa0, fa0
    feq.s a0, ft1, ft1
    beqz a2, .l732_5
    bnez a0, .l732_5
    fsub.s ft1, fa2, fa2
    feq.s a3, ft1, ft1
    bnez a3, .l732_6
    j .l732_7
.l732_5:
    fsub.s ft1, fa2, fa2
    feq.s a3, ft1, ft1
    and a3, a3, a1
    beqz a3, .l732_7
    fsub.s ft2, fa1, fa1
    feq.s a3, ft2, ft2
    bnez a3, .l732_7
.l732_6:
    fsub.s ft1, fa3, fa3
    feq.s a3, ft1, ft1
    beqz a3, .l732_8
    xori a0, a0, 1
    and a0, a2, a0
    fcvt.s.w fa5, a0
    fsgnj.s fa4, fa5, fa0
    beqz a1, .l732_9
    fsub.s fa5, fa1, fa1
    feq.s a0, fa5, fa5
    xori a0, a0, 1
    fcvt.s.w ft0, a0
.l732_9:
    fsgnj.s fa1, ft0, fa1
    fmul.s fa5, fa4, fa2
    fmul.s fa0, fa1, fa3
    fadd.s fa5, fa0, fa5
    fli.s fa0, inf
    fmul.s fa5, fa5, fa0
    fmul.s fa2, fa1, fa2
    fmul.s fa4, fa4, fa3
    fsub.s fa4, fa2, fa4
    fmul.s fa4, fa4, fa0
    j .l732_2
.l732_4:
    fli.s fa5, inf
    fsgnj.s fa4, fa5, fa2
    fmul.s fa5, fa4, fa0
    fmul.s fa4, fa4, fa1
    j .l732_2
.l732_1:
    fmv.w.x fa5, zero
    beqz a2, .l732_10
    fsgnj.s fa0, fa5, fa0
.l732_10:
    beqz a1, .l732_0
    fsgnj.s fa1, fa5, fa1
    j .l732_0
.l732_8:
    fsub.s ft1, fa2, fa2
.l732_7:
    feq.s a2, fa2, fa2
    feq.s a1, fa3, fa3
    feq.s a3, ft1, ft1
    beqz a2, .l732_11
    beqz a3, .l732_12
.l732_11:
    fsub.s ft0, fa3, fa3
    feq.s a4, ft0, ft0
    bnez a4, .l732_2
    and a0, a0, a1
.l732_12:
    beqz a0, .l732_2
    fsub.s ft0, fa1, fa1
    feq.s a0, ft0, ft0
    beqz a0, .l732_2
    xori a0, a3, 1
    and a0, a2, a0
    fcvt.s.w fa5, a0
    fmv.w.x fa4, zero
    fsgnj.s fa2, fa5, fa2
    fmv.s fa5, fa4
    beqz a1, .l732_13
    fsub.s fa5, fa3, fa3
    feq.s a0, fa5, fa5
    xori a0, a0, 1
    fcvt.s.w fa5, a0
.l732_13:
    fsgnj.s fa3, fa5, fa3
    fmul.s fa5, fa2, fa0
    fmul.s ft0, fa3, fa1
    fadd.s fa5, ft0, fa5
    fmul.s fa5, fa5, fa4
    fmul.s fa2, fa2, fa1
    fmul.s fa3, fa3, fa0
    fsub.s fa3, fa2, fa3
    fmul.s fa4, fa3, fa4
.l732_2:
    fmv.s fa0, fa5
    fmv.s fa1, fa4
    ret

__lasm_divsc3.ilp32:
    fmv.w.x fa5, a1
    fmv.w.x fa4, a3
    fmv.w.x fa3, a2
    fmul.s fa2, fa3, fa3
    fmul.s fa1, fa4, fa4
    fadd.s fa0, fa2, fa1
    fmv.w.x ft0, zero
    feq.s a1, fa0, ft0
    fmv.w.x fa2, a0
    bnez a1, .l733_0
    fsub.s fa1, fa2, fa2
    fsub.s ft1, fa5, fa5
    feq.s a0, ft1, ft1
    feq.s a2, fa1, fa1
    and a3, a2, a0
    beqz a3, .l733_1
.l733_0:
    fmul.s fa1, fa2, fa3
    fmul.s ft1, fa5, fa4
    fadd.s fa1, ft1, fa1
    fdiv.s fa1, fa1, fa0
    fmul.s ft1, fa5, fa3
    fmul.s ft2, fa2, fa4
    fsub.s ft1, ft1, ft2
    feq.s a0, fa1, fa1
    fdiv.s fa0, ft1, fa0
    bnez a0, .l733_2
    feq.s a0, fa0, fa0
    bnez a0, .l733_2
    feq.s a2, fa5, fa5
    feq.s a3, fa2, fa2
    beqz a1, .l733_3
    bnez a2, .l733_4
    bnez a3, .l733_4
.l733_3:
    fsub.s ft1, fa2, fa2
    feq.s a0, ft1, ft1
    beqz a3, .l733_5
    bnez a0, .l733_5
    fsub.s ft1, fa3, fa3
    feq.s a1, ft1, ft1
    bnez a1, .l733_6
    j .l733_7
.l733_5:
    fsub.s ft1, fa3, fa3
    feq.s a1, ft1, ft1
    and a1, a1, a2
    beqz a1, .l733_7
    fsub.s ft2, fa5, fa5
    feq.s a1, ft2, ft2
    bnez a1, .l733_7
.l733_6:
    fsub.s ft1, fa4, fa4
    feq.s a1, ft1, ft1
    beqz a1, .l733_8
    xori a0, a0, 1
    and a0, a3, a0
    fcvt.s.w fa1, a0
    fsgnj.s fa2, fa1, fa2
    beqz a2, .l733_9
    fsub.s fa1, fa5, fa5
    feq.s a0, fa1, fa1
    xori a0, a0, 1
    fcvt.s.w ft0, a0
.l733_9:
    fsgnj.s fa5, ft0, fa5
    fmul.s fa1, fa2, fa3
    fmul.s fa0, fa5, fa4
    fadd.s fa1, fa0, fa1
    fli.s fa0, inf
    fmul.s fa1, fa1, fa0
    fmul.s fa5, fa5, fa3
    fmul.s fa4, fa2, fa4
    j .l733_10
.l733_4:
    fli.s fa4, inf
    fsgnj.s fa4, fa4, fa3
    fmul.s fa1, fa4, fa2
    fmul.s fa0, fa4, fa5
    j .l733_2
.l733_1:
    fmv.w.x fa1, zero
    beqz a2, .l733_11
    fsgnj.s fa2, fa1, fa2
.l733_11:
    beqz a0, .l733_0
    fsgnj.s fa5, fa1, fa5
    j .l733_0
.l733_8:
    fsub.s ft1, fa3, fa3
.l733_7:
    feq.s a2, fa3, fa3
    feq.s a1, fa4, fa4
    feq.s a3, ft1, ft1
    beqz a2, .l733_12
    beqz a3, .l733_13
.l733_12:
    fsub.s ft0, fa4, fa4
    feq.s a4, ft0, ft0
    bnez a4, .l733_2
    and a0, a0, a1
.l733_13:
    beqz a0, .l733_2
    fsub.s ft0, fa5, fa5
    feq.s a0, ft0, ft0
    beqz a0, .l733_2
    xori a0, a3, 1
    and a0, a2, a0
    fcvt.s.w fa1, a0
    fmv.w.x fa0, zero
    fsgnj.s fa3, fa1, fa3
    fmv.s fa1, fa0
    beqz a1, .l733_14
    fsub.s fa1, fa4, fa4
    feq.s a0, fa1, fa1
    xori a0, a0, 1
    fcvt.s.w fa1, a0
.l733_14:
    fsgnj.s fa4, fa1, fa4
    fmul.s fa1, fa3, fa2
    fmul.s ft0, fa4, fa5
    fadd.s fa1, ft0, fa1
    fmul.s fa1, fa1, fa0
    fmul.s fa5, fa3, fa5
    fmul.s fa4, fa4, fa2
.l733_10:
    fsub.s fa5, fa5, fa4
    fmul.s fa0, fa5, fa0
.l733_2:
    fmv.x.w a0, fa1
    fmv.x.w a1, fa0
    ret

__divsc3:
    addi sp, sp, -16
    sw ra, 12(sp)
    fcvt.d.s fa0, fa0
    fcvt.d.s fa1, fa1
    fcvt.d.s fa2, fa2
    fcvt.d.s fa3, fa3
    call __divdc3
    fcvt.s.d fa0, fa0
    fcvt.s.d fa1, fa1
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

__divsc3.ilp32:
    addi sp, sp, -32
    sw ra, 28(sp)
    fmv.w.x fa5, a3
    fmv.w.x fa4, a2
    fmv.w.x fa3, a1
    fmv.w.x fa2, a0
    fcvt.d.s fa2, fa2
    fcvt.d.s fa3, fa3
    fcvt.d.s fa4, fa4
    fcvt.d.s fa5, fa5
    fmvh.x.d t0, fa5
    fmv.x.w a1, fa2
    fmvh.x.d a2, fa2
    fmv.x.w a3, fa3
    fmvh.x.d a4, fa3
    fmv.x.w a5, fa4
    fmvh.x.d a6, fa4
    fmv.x.w a7, fa5
    addi a0, sp, 8
    sw t0, 0(sp)
    call __divdc3
    fld fa5, 8(sp)
    fld fa4, 16(sp)
    fcvt.s.d fa5, fa5
    fcvt.s.d fa4, fa4
    fmv.x.w a0, fa5
    fmv.x.w a1, fa4
    lw ra, 28(sp)
    addi sp, sp, 32
    ret

cabs:
    tail hypot

cabs.ilp32:
    fld fa5, 0(a0)
    fld fa4, 8(a0)
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    fmv.x.w a2, fa4
    fmvh.x.d a3, fa4
    tail hypot

carg:
    fmv.d fa5, fa0
    fmv.d fa0, fa1
    fmv.d fa1, fa5
    tail atan2

carg.ilp32:
    fld fa5, 8(a0)
    fld fa4, 0(a0)
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    fmv.x.w a2, fa4
    fmvh.x.d a3, fa4
    tail atan2

creal:
    ret

creal.ilp32:
    fld fa5, 0(a0)
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret

cimag:
    fmv.d fa0, fa1
    ret

cimag.ilp32:
    fld fa5, 8(a0)
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret

conj:
    fneg.d fa1, fa1
    ret

conj.ilp32:
    fld fa5, 8(a1)
    fld fa4, 0(a1)
    fneg.d fa5, fa5
    fsd fa4, 0(a0)
    fsd fa5, 8(a0)
    ret

__muldi3:
    mul a4, a2, a0
    mulhu a5, a2, a0
    mul a1, a1, a2
    mul a0, a3, a0
    add a0, a0, a1
    add a1, a0, a5
    mv a0, a4
    ret

__ashldi3:
    andi a3, a2, 32
    bnez a3, .l747_0
    beqz a2, .l747_1
    sll a1, a1, a2
    neg a3, a2
    srl a3, a0, a3
    or a1, a1, a3
    sll a0, a0, a2
.l747_1:
    ret
.l747_0:
    sll a1, a0, a2
    li a0, 0
    ret

__lshrdi3:
    andi a3, a2, 32
    bnez a3, .l748_0
    beqz a2, .l748_1
    neg a3, a2
    sll a3, a1, a3
    srl a1, a1, a2
    srl a0, a0, a2
    or a0, a3, a0
.l748_1:
    ret
.l748_0:
    srl a0, a1, a2
    li a1, 0
    ret

__ashrdi3:
    andi a4, a2, 32
    mv a3, a1
    bnez a4, .l749_0
    beqz a2, .l749_1
    sra a1, a3, a2
    srl a0, a0, a2
    neg a2, a2
    sll a2, a3, a2
    or a0, a2, a0
    ret
.l749_0:
    srai a1, a3, 31
    sra a0, a3, a2
    ret
.l749_1:
    mv a1, a3
    ret

__cmpdi2:
    beq a1, a3, .l750_0
    slt a4, a1, a3
    j .l750_1
.l750_0:
    sltu a4, a0, a2
.l750_1:
    xor a1, a1, a3
    xor a0, a0, a2
    or a0, a0, a1
    snez a0, a0
    addi a0, a0, 1
    addi a4, a4, -1
    and a0, a4, a0
    ret

__ucmpdi2:
    beq a1, a3, .l751_0
    sltu a4, a1, a3
    j .l751_1
.l751_0:
    sltu a4, a0, a2
.l751_1:
    xor a1, a1, a3
    xor a0, a0, a2
    or a0, a0, a1
    snez a0, a0
    addi a0, a0, 1
    addi a4, a4, -1
    and a0, a4, a0
    ret

__mulsi3:
    li a2, 0
    beqz a1, .l752_0
.l752_1:
    slli a3, a1, 31
    srai a3, a3, 31
    and a3, a3, a0
    add a2, a3, a2
    srli a1, a1, 1
    slli a0, a0, 1
    bnez a1, .l752_1
.l752_0:
    mv a0, a2
    ret

__udivsi3:
    divu a0, a0, a1
    ret

__umodsi3:
    remu a0, a0, a1
    ret

__divsi3:
    div a0, a0, a1
    ret

__modsi3:
    rem a0, a0, a1
    ret

__negdf2:
    fneg.d fa0, fa0
    ret

__negdf2.ilp32:
    lui a2, 524288
    xor a1, a1, a2
    ret

__negsf2:
    fneg.s fa0, fa0
    ret

__negsf2.ilp32:
    lui a1, 524288
    xor a0, a0, a1
    ret

__udivmoddi4:
    addi sp, sp, -32
    sw ra, 28(sp)
    sw s0, 24(sp)
    sw s1, 20(sp)
    sw s2, 16(sp)
    sw s3, 12(sp)
    sw s4, 8(sp)
    mv s0, a4
    mv s4, a3
    mv s3, a2
    mv s2, a1
    mv s1, a0
    call __udivdi3
    beqz s0, .l761_0
    mulhu a2, a0, s3
    mul a3, a0, s4
    add a2, a2, a3
    mul a3, a1, s3
    mul a4, a0, s3
    sub a3, s2, a3
    sub a3, a3, a2
    sltu a2, s1, a4
    sub a3, a3, a2
    sub s1, s1, a4
    sw s1, 0(s0)
    sw a3, 4(s0)
.l761_0:
    lw ra, 28(sp)
    lw s0, 24(sp)
    lw s1, 20(sp)
    lw s2, 16(sp)
    lw s3, 12(sp)
    lw s4, 8(sp)
    addi sp, sp, 32
    ret

__atomic_fetch_add_8:
    lw a3, 4(a0)
    lw a4, 0(a0)
    add a2, a3, a2
    add a1, a4, a1
    sltu a5, a1, a4
    add a2, a2, a5
    sw a1, 0(a0)
    sw a2, 4(a0)
    mv a0, a4
    mv a1, a3
    ret

__atomic_fetch_sub_8:
    lw a3, 0(a0)
    lw a4, 4(a0)
    sltu a5, a3, a1
    sub a2, a4, a2
    sub a2, a2, a5
    sub a1, a3, a1
    sw a1, 0(a0)
    sw a2, 4(a0)
    mv a0, a3
    mv a1, a4
    ret

__atomic_fetch_and_8:
    lw a3, 4(a0)
    lw a4, 0(a0)
    and a2, a3, a2
    and a1, a4, a1
    sw a1, 0(a0)
    sw a2, 4(a0)
    mv a0, a4
    mv a1, a3
    ret

__atomic_fetch_or_8:
    lw a3, 4(a0)
    lw a4, 0(a0)
    or a2, a3, a2
    or a1, a4, a1
    sw a1, 0(a0)
    sw a2, 4(a0)
    mv a0, a4
    mv a1, a3
    ret

__atomic_fetch_xor_8:
    lw a3, 4(a0)
    lw a4, 0(a0)
    xor a2, a3, a2
    xor a1, a4, a1
    sw a1, 0(a0)
    sw a2, 4(a0)
    mv a0, a4
    mv a1, a3
    ret

__atomic_fetch_nand_8:
    lw a3, 0(a0)
    lw a4, 4(a0)
    and a1, a3, a1
    and a2, a4, a2
    not a2, a2
    not a1, a1
    sw a1, 0(a0)
    sw a2, 4(a0)
    mv a0, a3
    mv a1, a4
    ret

__atomic_load_8:
    lw a2, 0(a0)
    lw a1, 4(a0)
    mv a0, a2
    ret

__atomic_store_8:
    sw a2, 4(a0)
    sw a1, 0(a0)
    ret

__atomic_exchange_8:
    lw a3, 0(a0)
    lw a4, 4(a0)
    sw a1, 0(a0)
    sw a2, 4(a0)
    mv a0, a3
    mv a1, a4
    ret

__atomic_compare_exchange_8:
    lw a5, 0(a0)
    lw a6, 4(a0)
    lw a4, 4(a1)
    lw a7, 0(a1)
    xor a4, a6, a4
    xor a7, a5, a7
    or a4, a7, a4
    bnez a4, .l771_0
    sw a2, 0(a0)
    sw a3, 4(a0)
    j .l771_1
.l771_0:
    sw a5, 0(a1)
    sw a6, 4(a1)
.l771_1:
    seqz a0, a4
    ret

__clzsi2:
    li a1, 0
    li a2, 16
.l772_0:
    neg a3, a2
    srl a3, a0, a3
    snez a3, a3
    addi a3, a3, -1
    and a3, a3, a2
    sll a0, a0, a3
    srli a2, a2, 1
    add a1, a3, a1
    bnez a2, .l772_0
    mv a0, a1
    ret

__clzdi2:
    beqz a1, .l773_0
    li a0, 0
    li a2, 16
.l773_1:
    neg a3, a2
    srl a3, a1, a3
    snez a3, a3
    addi a3, a3, -1
    and a3, a3, a2
    sll a1, a1, a3
    srli a2, a2, 1
    add a0, a3, a0
    bnez a2, .l773_1
    ret
.l773_0:
    li a2, 16
.l773_2:
    neg a3, a2
    srl a3, a0, a3
    snez a3, a3
    addi a3, a3, -1
    and a3, a3, a2
    sll a0, a0, a3
    srli a2, a2, 1
    add a1, a3, a1
    bnez a2, .l773_2
    addi a0, a1, 32
    ret

__ctzsi2:
    li a1, 0
    neg a2, a0
    and a0, a2, a0
    li a2, 16
.l774_0:
    neg a3, a2
    srl a3, a0, a3
    snez a3, a3
    addi a3, a3, -1
    and a3, a3, a2
    sll a0, a0, a3
    srli a2, a2, 1
    add a1, a3, a1
    bnez a2, .l774_0
    li a0, 31
    sub a0, a0, a1
    ret

__ctzdi2:
    beqz a0, .l775_0
    li a1, 0
    neg a2, a0
    and a0, a2, a0
    li a2, 16
.l775_1:
    neg a3, a2
    srl a3, a0, a3
    snez a3, a3
    addi a3, a3, -1
    and a3, a3, a2
    sll a0, a0, a3
    srli a2, a2, 1
    add a1, a3, a1
    bnez a2, .l775_1
    li a0, 31
    sub a0, a0, a1
    ret
.l775_0:
    neg a2, a1
    and a1, a2, a1
    li a2, 16
.l775_2:
    neg a3, a2
    srl a3, a1, a3
    snez a3, a3
    addi a3, a3, -1
    and a3, a3, a2
    sll a1, a1, a3
    srli a2, a2, 1
    add a0, a3, a0
    bnez a2, .l775_2
    li a1, 63
    sub a0, a1, a0
    ret

__ffsdi2:
    or a2, a0, a1
    beqz a2, .l776_0
    addi sp, sp, -16
    sw ra, 12(sp)
    call __ctzdi2
    addi a0, a0, 1
    lw ra, 12(sp)
    addi sp, sp, 16
    ret
.l776_0:
    li a0, 0
    ret

__ffssi2:
    beqz a0, .l777_0
    li a1, 0
    neg a2, a0
    and a0, a2, a0
    li a2, 16
.l777_1:
    neg a3, a2
    srl a3, a0, a3
    snez a3, a3
    addi a3, a3, -1
    and a3, a3, a2
    sll a0, a0, a3
    srli a2, a2, 1
    add a1, a3, a1
    bnez a2, .l777_1
    li a0, 32
    sub a0, a0, a1
.l777_0:
    ret

ffs:
    beqz a0, .l778_0
    li a1, 0
    neg a2, a0
    and a0, a2, a0
    li a2, 16
.l778_1:
    neg a3, a2
    srl a3, a0, a3
    snez a3, a3
    addi a3, a3, -1
    and a3, a3, a2
    sll a0, a0, a3
    srli a2, a2, 1
    add a1, a3, a1
    bnez a2, .l778_1
    li a0, 32
    sub a0, a0, a1
.l778_0:
    ret

ffsll:
    or a2, a0, a1
    beqz a2, .l779_0
    addi sp, sp, -16
    sw ra, 12(sp)
    call __ctzdi2
    addi a0, a0, 1
    lw ra, 12(sp)
    addi sp, sp, 16
    ret
.l779_0:
    li a0, 0
    ret

ffsl:
    beqz a0, .l780_0
    addi sp, sp, -16
    sw ra, 12(sp)
    srai a1, a0, 31
    call __ctzdi2
    addi a0, a0, 1
    lw ra, 12(sp)
    addi sp, sp, 16
.l780_0:
    ret

__popcountsi2:
    srli a1, a0, 1
    lui a2, 349525
    addi a2, a2, 1365
    and a1, a1, a2
    sub a0, a0, a1
    lui a1, 209715
    addi a1, a1, 819
    and a2, a0, a1
    srli a0, a0, 2
    and a0, a0, a1
    add a0, a0, a2
    srli a1, a0, 4
    add a0, a1, a0
    lui a1, 61681
    addi a1, a1, -241
    and a0, a0, a1
    srli a1, a0, 8
    add a0, a1, a0
    srli a1, a0, 16
    add a0, a1, a0
    andi a0, a0, 63
    ret

__popcountdi2:
    srli a2, a0, 1
    lui a3, 349525
    addi a3, a3, 1365
    and a2, a2, a3
    sub a0, a0, a2
    lui a2, 209715
    addi a2, a2, 819
    and a4, a0, a2
    srli a0, a0, 2
    and a0, a0, a2
    add a0, a0, a4
    srli a4, a0, 4
    add a0, a4, a0
    lui a4, 61681
    addi a4, a4, -241
    and a0, a0, a4
    srli a5, a0, 8
    add a0, a5, a0
    srli a5, a0, 16
    add a0, a5, a0
    andi a0, a0, 63
    srli a5, a1, 1
    and a3, a5, a3
    sub a1, a1, a3
    and a3, a1, a2
    srli a1, a1, 2
    and a1, a1, a2
    add a1, a1, a3
    srli a2, a1, 4
    add a1, a2, a1
    and a1, a1, a4
    srli a2, a1, 8
    add a1, a2, a1
    srli a2, a1, 16
    add a1, a2, a1
    andi a1, a1, 63
    add a0, a1, a0
    ret

__paritysi2:
    srli a1, a0, 16
    xor a0, a1, a0
    srli a1, a0, 8
    xor a0, a1, a0
    srli a1, a0, 4
    xor a0, a1, a0
    andi a0, a0, 15
    lui a1, 7
    addi a1, a1, -1642
    srl a0, a1, a0
    andi a0, a0, 1
    ret

__paritydi2:
    xor a0, a1, a0
    srli a1, a0, 16
    xor a0, a1, a0
    srli a1, a0, 8
    xor a0, a1, a0
    srli a1, a0, 4
    xor a0, a1, a0
    andi a0, a0, 15
    lui a1, 7
    addi a1, a1, -1642
    srl a0, a1, a0
    andi a0, a0, 1
    ret

__bswapsi2:
    srli a1, a0, 8
    lui a2, 16
    addi a2, a2, -256
    and a1, a1, a2
    srli a3, a0, 24
    or a1, a1, a3
    and a2, a0, a2
    slli a2, a2, 8
    slli a0, a0, 24
    or a0, a0, a2
    or a0, a0, a1
    ret

__bswapdi2:
    srli a2, a1, 8
    lui a3, 16
    addi a3, a3, -256
    and a2, a2, a3
    srli a4, a1, 24
    or a2, a2, a4
    and a4, a1, a3
    slli a4, a4, 8
    slli a1, a1, 24
    or a1, a1, a4
    or a2, a1, a2
    srli a1, a0, 8
    and a1, a1, a3
    srli a4, a0, 24
    or a1, a1, a4
    and a3, a0, a3
    slli a3, a3, 8
    slli a0, a0, 24
    or a0, a0, a3
    or a1, a0, a1
    mv a0, a2
    ret

__lasm_from_half:
    srli a1, a0, 15
    slli a1, a1, 31
    slli a2, a0, 17
    srli a2, a2, 27
    andi a0, a0, 1023
    beqz a2, .l787_0
    li a3, 31
    bne a2, a3, .l787_1
    slli a2, a0, 13
    snez a0, a0
    slli a0, a0, 22
    or a1, a2, a1
    or a0, a1, a0
    lui a1, 522240
    or a0, a0, a1
    j .l787_2
.l787_0:
    fcvt.s.wu fa5, a0
    lui a0, 210944
    fmv.w.x fa4, a0
    fmul.s fa0, fa5, fa4
    beqz a1, .l787_3
    fneg.s fa0, fa0
.l787_3:
    ret
.l787_1:
    slli a2, a2, 23
    slli a0, a0, 13
    or a0, a2, a0
    lui a2, 229376
    add a1, a1, a2
    add a0, a0, a1
.l787_2:
    fmv.w.x fa0, a0
    ret

__lasm_from_half.ilp32:
    srli a1, a0, 15
    slli a1, a1, 31
    slli a2, a0, 17
    srli a2, a2, 27
    andi a0, a0, 1023
    beqz a2, .l788_0
    li a3, 31
    bne a2, a3, .l788_1
    slli a2, a0, 13
    snez a0, a0
    slli a0, a0, 22
    or a1, a2, a1
    or a0, a1, a0
    lui a1, 522240
    or a0, a0, a1
    j .l788_2
.l788_0:
    fcvt.s.wu fa5, a0
    lui a0, 210944
    fmv.w.x fa4, a0
    fmul.s fa5, fa5, fa4
    beqz a1, .l788_3
    fneg.s fa5, fa5
    j .l788_3
.l788_1:
    slli a2, a2, 23
    slli a0, a0, 13
    or a0, a2, a0
    lui a2, 229376
    add a1, a1, a2
    add a0, a0, a1
.l788_2:
    fmv.w.x fa5, a0
.l788_3:
    fmv.x.w a0, fa5
    ret

__lasm_narrow:
    srli a4, a1, 31
    slli a4, a4, 15
    slli a5, a1, 1
    srli a5, a5, 21
    slli a1, a1, 12
    li a6, 2047
    srli a1, a1, 12
    bne a5, a6, .l789_0
    or a5, a0, a1
    sll a3, a3, a2
    beqz a5, .l789_1
    addi a5, a2, -1
    li a7, 1
    li a6, 20
    sub a6, a6, a2
    sll a5, a7, a5
    bltz a6, .l789_2
    srl a0, a1, a6
    j .l789_3
.l789_0:
    srai a6, a3, 1
    add a5, a6, a5
    addi a5, a5, -1023
    bge a5, a3, .l789_4
    li a3, -1
    lui a6, 256
    addi a6, a6, -1
    add a0, a3, a0
    sltu a3, a0, a3
    add a6, a6, a1
    add a1, a5, a2
    li a7, 53
    sub a1, a7, a1
    li a7, 54
    addi a0, a0, 1
    blt a1, a7, .l789_5
    li a1, 54
.l789_5:
    add a3, a6, a3
    seqz a6, a0
    blez a5, .l789_6
    li a1, 52
    sub a1, a1, a2
.l789_6:
    add a6, a3, a6
    li a3, -1
    sll a3, a3, a1
    addi t3, a1, -32
    not t1, a1
    bltz t3, .l789_7
    mv a7, a3
    j .l789_8
.l789_4:
    sll a0, a3, a2
    or a0, a4, a0
    ret
.l789_1:
    li a0, 0
    j .l789_9
.l789_2:
    li a6, 52
    sub a2, a6, a2
    srl a0, a0, a2
    not a2, a2
    slli a1, a1, 1
    sll a1, a1, a2
    or a0, a0, a1
.l789_3:
    or a0, a5, a0
.l789_9:
    or a0, a3, a0
    j .l789_10
.l789_7:
    lui a7, 524288
    addi a7, a7, -1
    srl a7, a7, t1
    or a7, a3, a7
.l789_8:
    addi sp, sp, -16
    sw s0, 12(sp)
    slti t0, a5, 1
    addi t2, a5, -1
    srai a5, t3, 31
    and a3, a5, a3
    not t4, a3
    not a3, a7
    and a3, a6, a3
    addi t5, a1, -1
    addi a7, a1, -33
    li a5, 1
    sll t6, a5, a7
    slti s0, a7, 0
    addi a7, s0, -1
    and a7, a7, t6
    sll t5, a5, t5
    neg t6, s0
    lw s0, 12(sp)
    addi sp, sp, 16
    bltz t3, .l789_11
    srl a1, a6, a1
    j .l789_12
.l789_11:
    slli a6, a6, 1
    sll a6, a6, t1
    srl a1, a0, a1
    or a1, a1, a6
.l789_12:
    and a0, a0, t4
    and a6, t6, t5
    sll a2, t2, a2
    addi t0, t0, -1
    and a2, t0, a2
    beq a3, a7, .l789_13
    sltu t0, a7, a3
    j .l789_14
.l789_13:
    sltu t0, a6, a0
.l789_14:
    add a1, a2, a1
    bnez t0, .l789_15
    xor a0, a0, a6
    xor a2, a3, a7
    or a0, a0, a2
    seqz a5, a0
    and a5, a5, a1
.l789_15:
    add a0, a5, a1
.l789_10:
    or a0, a0, a4
    ret

__extendhfsf2:
    fmv.x.w a0, fa0
    slli a0, a0, 16
    srli a0, a0, 16
    tail __lasm_from_half

__extendhfsf2.ilp32:
    slli a0, a0, 16
    srli a0, a0, 16
    tail __lasm_from_half

__extendhfdf2:
    addi sp, sp, -16
    sw ra, 12(sp)
    fmv.x.w a0, fa0
    slli a0, a0, 16
    srli a0, a0, 16
    call __lasm_from_half
    fcvt.d.s fa0, fa0
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

__extendhfdf2.ilp32:
    addi sp, sp, -16
    sw ra, 12(sp)
    slli a0, a0, 16
    srli a0, a0, 16
    call __lasm_from_half
    fmv.w.x fa5, a0
    fcvt.d.s fa5, fa5
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

__truncsfhf2:
    addi sp, sp, -16
    sw ra, 12(sp)
    fcvt.d.s fa5, fa0
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    li a2, 10
    li a3, 31
    call __lasm_narrow
    lui a1, 1048560
    or a0, a0, a1
    fmv.w.x fa0, a0
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

__truncsfhf2.ilp32:
    addi sp, sp, -16
    sw ra, 12(sp)
    fmv.w.x fa5, a0
    fcvt.d.s fa5, fa5
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    li a2, 10
    li a3, 31
    call __lasm_narrow
    lui a1, 1048560
    or a0, a0, a1
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

__truncdfhf2:
    addi sp, sp, -16
    sw ra, 12(sp)
    fmv.x.w a0, fa0
    fmvh.x.d a1, fa0
    li a2, 10
    li a3, 31
    call __lasm_narrow
    lui a1, 1048560
    or a0, a0, a1
    fmv.w.x fa0, a0
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

__truncdfhf2.ilp32:
    addi sp, sp, -16
    sw ra, 12(sp)
    li a2, 10
    li a3, 31
    call __lasm_narrow
    lui a1, 1048560
    or a0, a0, a1
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

__eqhf2:
    addi sp, sp, -32
    sw ra, 28(sp)
    sw s0, 24(sp)
    sw s1, 20(sp)
    fsd fs0, 8(sp)
    fmv.x.w s0, fa1
    fmv.x.w a0, fa0
    lui a1, 16
    addi s1, a1, -1
    and a0, a0, s1
    call __lasm_from_half
    fmv.s fs0, fa0
    and a0, s0, s1
    call __lasm_from_half
    feq.s a0, fs0, fa0
    xori a0, a0, 1
    lw ra, 28(sp)
    lw s0, 24(sp)
    lw s1, 20(sp)
    fld fs0, 8(sp)
    addi sp, sp, 32
    ret

__eqhf2.ilp32:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    sw s1, 4(sp)
    mv s0, a1
    lui a1, 16
    addi s1, a1, -1
    and a0, a0, s1
    call __lasm_from_half
    fmv.w.x fa5, a0
    fsw fa5, 0(sp)
    and a0, s0, s1
    call __lasm_from_half
    fmv.w.x fa5, a0
    flw fa4, 0(sp)
    feq.s a0, fa4, fa5
    xori a0, a0, 1
    lw ra, 12(sp)
    lw s0, 8(sp)
    lw s1, 4(sp)
    addi sp, sp, 16
    ret

__nehf2:
    addi sp, sp, -32
    sw ra, 28(sp)
    sw s0, 24(sp)
    sw s1, 20(sp)
    fsd fs0, 8(sp)
    fmv.x.w s0, fa1
    fmv.x.w a0, fa0
    lui a1, 16
    addi s1, a1, -1
    and a0, a0, s1
    call __lasm_from_half
    fmv.s fs0, fa0
    and a0, s0, s1
    call __lasm_from_half
    feq.s a0, fs0, fa0
    xori a0, a0, 1
    lw ra, 28(sp)
    lw s0, 24(sp)
    lw s1, 20(sp)
    fld fs0, 8(sp)
    addi sp, sp, 32
    ret

__nehf2.ilp32:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    sw s1, 4(sp)
    mv s0, a1
    lui a1, 16
    addi s1, a1, -1
    and a0, a0, s1
    call __lasm_from_half
    fmv.w.x fa5, a0
    fsw fa5, 0(sp)
    and a0, s0, s1
    call __lasm_from_half
    fmv.w.x fa5, a0
    flw fa4, 0(sp)
    feq.s a0, fa4, fa5
    xori a0, a0, 1
    lw ra, 12(sp)
    lw s0, 8(sp)
    lw s1, 4(sp)
    addi sp, sp, 16
    ret

__ctype_b_loc:
    lui a0, %hi(__lasm_class+256)
    addi a1, a0, %lo(__lasm_class+256)
    lui a2, %hi(__lasm_class_at)
    addi a0, a2, %lo(__lasm_class_at)
    sw a1, %lo(__lasm_class_at)(a2)
    ret

__ctype_tolower_loc:
    lui a0, %hi(__lasm_lower+512)
    addi a1, a0, %lo(__lasm_lower+512)
    lui a2, %hi(__lasm_lower_at)
    addi a0, a2, %lo(__lasm_lower_at)
    sw a1, %lo(__lasm_lower_at)(a2)
    ret

__ctype_toupper_loc:
    lui a0, %hi(__lasm_upper+512)
    addi a1, a0, %lo(__lasm_upper+512)
    lui a2, %hi(__lasm_upper_at)
    addi a0, a2, %lo(__lasm_upper_at)
    sw a1, %lo(__lasm_upper_at)(a2)
    ret

__lasm_class:
    .half 0, 0, 0, 0, 0, 0, 0, 0
    .half 0, 0, 0, 0, 0, 0, 0, 0
    .half 0, 0, 0, 0, 0, 0, 0, 0
    .half 0, 0, 0, 0, 0, 0, 0, 0
    .half 0, 0, 0, 0, 0, 0, 0, 0
    .half 0, 0, 0, 0, 0, 0, 0, 0
    .half 0, 0, 0, 0, 0, 0, 0, 0
    .half 0, 0, 0, 0, 0, 0, 0, 0
    .half 0, 0, 0, 0, 0, 0, 0, 0
    .half 0, 0, 0, 0, 0, 0, 0, 0
    .half 0, 0, 0, 0, 0, 0, 0, 0
    .half 0, 0, 0, 0, 0, 0, 0, 0
    .half 0, 0, 0, 0, 0, 0, 0, 0
    .half 0, 0, 0, 0, 0, 0, 0, 0
    .half 0, 0, 0, 0, 0, 0, 0, 0
    .half 0, 0, 0, 0, 0, 0, 0, 0
    .half 2, 2, 2, 2, 2, 2, 2, 2
    .half 2, 8195, 8194, 8194, 8194, 8194, 2, 2
    .half 2, 2, 2, 2, 2, 2, 2, 2
    .half 2, 2, 2, 2, 2, 2, 2, 2
    .half 24577, 49156, 49156, 49156, 49156, 49156, 49156, 49156
    .half 49156, 49156, 49156, 49156, 49156, 49156, 49156, 49156
    .half 55304, 55304, 55304, 55304, 55304, 55304, 55304, 55304
    .half 55304, 55304, 49156, 49156, 49156, 49156, 49156, 49156
    .half 49156, 54536, 54536, 54536, 54536, 54536, 54536, 50440
    .half 50440, 50440, 50440, 50440, 50440, 50440, 50440, 50440
    .half 50440, 50440, 50440, 50440, 50440, 50440, 50440, 50440
    .half 50440, 50440, 50440, 49156, 49156, 49156, 49156, 49156
    .half 49156, 54792, 54792, 54792, 54792, 54792, 54792, 50696
    .half 50696, 50696, 50696, 50696, 50696, 50696, 50696, 50696
    .half 50696, 50696, 50696, 50696, 50696, 50696, 50696, 50696
    .half 50696, 50696, 50696, 49156, 49156, 49156, 49156, 2
    .zero 256
    .balign 4

__lasm_lower:
    .word 4294967168, 4294967169, 4294967170, 4294967171, 4294967172, 4294967173, 4294967174, 4294967175
    .word 4294967176, 4294967177, 4294967178, 4294967179, 4294967180, 4294967181, 4294967182, 4294967183
    .word 4294967184, 4294967185, 4294967186, 4294967187, 4294967188, 4294967189, 4294967190, 4294967191
    .word 4294967192, 4294967193, 4294967194, 4294967195, 4294967196, 4294967197, 4294967198, 4294967199
    .word 4294967200, 4294967201, 4294967202, 4294967203, 4294967204, 4294967205, 4294967206, 4294967207
    .word 4294967208, 4294967209, 4294967210, 4294967211, 4294967212, 4294967213, 4294967214, 4294967215
    .word 4294967216, 4294967217, 4294967218, 4294967219, 4294967220, 4294967221, 4294967222, 4294967223
    .word 4294967224, 4294967225, 4294967226, 4294967227, 4294967228, 4294967229, 4294967230, 4294967231
    .word 4294967232, 4294967233, 4294967234, 4294967235, 4294967236, 4294967237, 4294967238, 4294967239
    .word 4294967240, 4294967241, 4294967242, 4294967243, 4294967244, 4294967245, 4294967246, 4294967247
    .word 4294967248, 4294967249, 4294967250, 4294967251, 4294967252, 4294967253, 4294967254, 4294967255
    .word 4294967256, 4294967257, 4294967258, 4294967259, 4294967260, 4294967261, 4294967262, 4294967263
    .word 4294967264, 4294967265, 4294967266, 4294967267, 4294967268, 4294967269, 4294967270, 4294967271
    .word 4294967272, 4294967273, 4294967274, 4294967275, 4294967276, 4294967277, 4294967278, 4294967279
    .word 4294967280, 4294967281, 4294967282, 4294967283, 4294967284, 4294967285, 4294967286, 4294967287
    .word 4294967288, 4294967289, 4294967290, 4294967291, 4294967292, 4294967293, 4294967294, 4294967295
    .word 0, 1, 2, 3, 4, 5, 6, 7
    .word 8, 9, 10, 11, 12, 13, 14, 15
    .word 16, 17, 18, 19, 20, 21, 22, 23
    .word 24, 25, 26, 27, 28, 29, 30, 31
    .word 32, 33, 34, 35, 36, 37, 38, 39
    .word 40, 41, 42, 43, 44, 45, 46, 47
    .word 48, 49, 50, 51, 52, 53, 54, 55
    .word 56, 57, 58, 59, 60, 61, 62, 63
    .word 64, 97, 98, 99, 100, 101, 102, 103
    .word 104, 105, 106, 107, 108, 109, 110, 111
    .word 112, 113, 114, 115, 116, 117, 118, 119
    .word 120, 121, 122, 91, 92, 93, 94, 95
    .word 96, 97, 98, 99, 100, 101, 102, 103
    .word 104, 105, 106, 107, 108, 109, 110, 111
    .word 112, 113, 114, 115, 116, 117, 118, 119
    .word 120, 121, 122, 123, 124, 125, 126, 127
    .word 128, 129, 130, 131, 132, 133, 134, 135
    .word 136, 137, 138, 139, 140, 141, 142, 143
    .word 144, 145, 146, 147, 148, 149, 150, 151
    .word 152, 153, 154, 155, 156, 157, 158, 159
    .word 160, 161, 162, 163, 164, 165, 166, 167
    .word 168, 169, 170, 171, 172, 173, 174, 175
    .word 176, 177, 178, 179, 180, 181, 182, 183
    .word 184, 185, 186, 187, 188, 189, 190, 191
    .word 192, 193, 194, 195, 196, 197, 198, 199
    .word 200, 201, 202, 203, 204, 205, 206, 207
    .word 208, 209, 210, 211, 212, 213, 214, 215
    .word 216, 217, 218, 219, 220, 221, 222, 223
    .word 224, 225, 226, 227, 228, 229, 230, 231
    .word 232, 233, 234, 235, 236, 237, 238, 239
    .word 240, 241, 242, 243, 244, 245, 246, 247
    .word 248, 249, 250, 251, 252, 253, 254, 255
    .balign 4

__lasm_upper:
    .word 4294967168, 4294967169, 4294967170, 4294967171, 4294967172, 4294967173, 4294967174, 4294967175
    .word 4294967176, 4294967177, 4294967178, 4294967179, 4294967180, 4294967181, 4294967182, 4294967183
    .word 4294967184, 4294967185, 4294967186, 4294967187, 4294967188, 4294967189, 4294967190, 4294967191
    .word 4294967192, 4294967193, 4294967194, 4294967195, 4294967196, 4294967197, 4294967198, 4294967199
    .word 4294967200, 4294967201, 4294967202, 4294967203, 4294967204, 4294967205, 4294967206, 4294967207
    .word 4294967208, 4294967209, 4294967210, 4294967211, 4294967212, 4294967213, 4294967214, 4294967215
    .word 4294967216, 4294967217, 4294967218, 4294967219, 4294967220, 4294967221, 4294967222, 4294967223
    .word 4294967224, 4294967225, 4294967226, 4294967227, 4294967228, 4294967229, 4294967230, 4294967231
    .word 4294967232, 4294967233, 4294967234, 4294967235, 4294967236, 4294967237, 4294967238, 4294967239
    .word 4294967240, 4294967241, 4294967242, 4294967243, 4294967244, 4294967245, 4294967246, 4294967247
    .word 4294967248, 4294967249, 4294967250, 4294967251, 4294967252, 4294967253, 4294967254, 4294967255
    .word 4294967256, 4294967257, 4294967258, 4294967259, 4294967260, 4294967261, 4294967262, 4294967263
    .word 4294967264, 4294967265, 4294967266, 4294967267, 4294967268, 4294967269, 4294967270, 4294967271
    .word 4294967272, 4294967273, 4294967274, 4294967275, 4294967276, 4294967277, 4294967278, 4294967279
    .word 4294967280, 4294967281, 4294967282, 4294967283, 4294967284, 4294967285, 4294967286, 4294967287
    .word 4294967288, 4294967289, 4294967290, 4294967291, 4294967292, 4294967293, 4294967294, 4294967295
    .word 0, 1, 2, 3, 4, 5, 6, 7
    .word 8, 9, 10, 11, 12, 13, 14, 15
    .word 16, 17, 18, 19, 20, 21, 22, 23
    .word 24, 25, 26, 27, 28, 29, 30, 31
    .word 32, 33, 34, 35, 36, 37, 38, 39
    .word 40, 41, 42, 43, 44, 45, 46, 47
    .word 48, 49, 50, 51, 52, 53, 54, 55
    .word 56, 57, 58, 59, 60, 61, 62, 63
    .word 64, 65, 66, 67, 68, 69, 70, 71
    .word 72, 73, 74, 75, 76, 77, 78, 79
    .word 80, 81, 82, 83, 84, 85, 86, 87
    .word 88, 89, 90, 91, 92, 93, 94, 95
    .word 96, 65, 66, 67, 68, 69, 70, 71
    .word 72, 73, 74, 75, 76, 77, 78, 79
    .word 80, 81, 82, 83, 84, 85, 86, 87
    .word 88, 89, 90, 123, 124, 125, 126, 127
    .word 128, 129, 130, 131, 132, 133, 134, 135
    .word 136, 137, 138, 139, 140, 141, 142, 143
    .word 144, 145, 146, 147, 148, 149, 150, 151
    .word 152, 153, 154, 155, 156, 157, 158, 159
    .word 160, 161, 162, 163, 164, 165, 166, 167
    .word 168, 169, 170, 171, 172, 173, 174, 175
    .word 176, 177, 178, 179, 180, 181, 182, 183
    .word 184, 185, 186, 187, 188, 189, 190, 191
    .word 192, 193, 194, 195, 196, 197, 198, 199
    .word 200, 201, 202, 203, 204, 205, 206, 207
    .word 208, 209, 210, 211, 212, 213, 214, 215
    .word 216, 217, 218, 219, 220, 221, 222, 223
    .word 224, 225, 226, 227, 228, 229, 230, 231
    .word 232, 233, 234, 235, 236, 237, 238, 239
    .word 240, 241, 242, 243, 244, 245, 246, 247
    .word 248, 249, 250, 251, 252, 253, 254, 255
    .balign 4

__lasm_class_at:
    .word 0
    .balign 4

__lasm_lower_at:
    .word 0
    .balign 4

__lasm_upper_at:
    .word 0
    .balign 4

__lasm_quad_pack:
    addi sp, sp, -16
    sw s0, 12(sp)
    sw s1, 8(sp)
    sw s2, 4(sp)
    sw s3, 0(sp)
    lw t0, 0(a4)
    lw a6, 4(a4)
    lw a5, 12(a4)
    lw a7, 8(a4)
    or t1, a5, a6
    or t2, a7, t0
    or t1, t2, t1
    beqz t1, .l811_0
    lui t1, 8
    addi t1, t1, -1
    blt a3, t1, .l811_1
    li a5, 0
    li a4, 0
    lui a3, 524272
    or a2, a2, a3
    j .l811_2
.l811_0:
    li a5, 0
    li a4, 0
    j .l811_2
.l811_1:
    bgtz a3, .l811_3
    li t3, 1
    sub t2, t3, a3
    li t1, 128
    blt t2, t1, .l811_4
    li t2, 128
.l811_4:
    li t1, 127
    bgeu t1, t2, .l811_5
    li t1, 0
    li a6, 0
    li a5, 0
    j .l811_6
.l811_5:
    li t1, -63
    blt t1, a3, .l811_7
    addi a3, a3, 63
    seqz a3, a3
    neg t4, t2
    sll t3, t0, t4
    li t1, 96
    sub t5, t1, t2
    srai t1, t5, 31
    and t1, t1, t3
    bgez t5, .l811_8
    li t3, 128
    sub t3, t3, t2
    sll t4, a6, t4
    not t3, t3
    srli t5, t0, 1
    srl t3, t5, t3
    or t3, t4, t3
.l811_8:
    addi a3, a3, -1
    and t3, a3, t3
    and a3, a3, t1
    or a3, a3, a7
    or a7, t3, a5
    addi t3, t2, -96
    srl a5, a6, t2
    bltz t3, .l811_9
    mv t0, a5
    j .l811_10
.l811_7:
    not t3, t2
    addi t6, t2, -32
    srl a3, a6, t2
    bltz t6, .l811_11
    mv t1, a3
    j .l811_12
.l811_9:
    srl t0, t0, t2
    not t1, t2
    slli a6, a6, 1
    sll a6, a6, t1
    or t0, t0, a6
.l811_10:
    li t1, 0
    li a6, 0
    srai t2, t3, 31
    and a5, t2, a5
    or a3, a3, a7
    snez a3, a3
    or t3, t0, a3
    j .l811_6
.l811_11:
    srl t1, t0, t2
    slli t4, a6, 1
    sll t4, t4, t3
    or t1, t1, t4
.l811_12:
    li t4, 64
    sub t4, t4, t2
    neg t5, t2
    not t4, t4
    li s0, 32
    sub s0, s0, t2
    sll s2, t0, t5
    bltz s0, .l811_13
    mv t0, s2
    j .l811_14
.l811_13:
    sll a6, a6, t5
    srli t0, t0, 1
    srl t0, t0, t4
    or t0, a6, t0
.l811_14:
    srai a6, t6, 31
    srai s1, s0, 31
    and s2, s1, s2
    srl s3, a5, t2
    bltz t6, .l811_15
    mv t2, s3
    j .l811_16
.l811_15:
    srl t2, a7, t2
    slli t6, a5, 1
    sll t3, t6, t3
    or t2, t2, t3
.l811_16:
    and t3, a6, s3
    or t2, t2, s2
    sll t6, a7, t5
    bltz s0, .l811_17
    mv a7, t6
    j .l811_18
.l811_17:
    sll a5, a5, t5
    srli a7, a7, 1
    srl a7, a7, t4
    or a7, a5, a7
.l811_18:
    and a6, a6, a3
    or a5, t3, t0
    and a3, s1, t6
    or a3, a3, a7
    snez a3, a3
    or t3, t2, a3
.l811_6:
    li a3, 0
    sw t1, 0(a4)
    sw a6, 4(a4)
    sw t3, 8(a4)
    sw a5, 12(a4)
    mv a7, t3
    mv t0, t1
.l811_3:
    srli a4, t0, 15
    slli t1, a6, 17
    or t1, a4, t1
    srli t2, a6, 15
    slli t0, t0, 17
    srli a4, a5, 15
    or a4, t0, a4
    srli a6, a7, 15
    slli a5, a5, 17
    or a5, a5, a6
    slli a7, a7, 17
    srli a6, a7, 17
    seqz a7, a3
    slli a3, a3, 16
    lui t0, 1048560
    add a3, a3, t0
    addi a7, a7, -1
    and a3, a7, a3
    lui a7, 4
    add a3, a3, t2
    bltu a7, a6, .l811_19
    bne a6, a7, .l811_20
    andi a6, a5, 1
    beqz a6, .l811_20
.l811_19:
    addi a5, a5, 1
    seqz a6, a5
    add a4, a4, a6
    or a6, a5, a4
    seqz a6, a6
    add a6, t1, a6
    sltu a7, a6, t1
    add a3, a3, a7
    mv t1, a6
.l811_20:
    or a1, t1, a1
    or a2, a3, a2
.l811_2:
    sw a5, 0(a0)
    sw a4, 4(a0)
    sw a1, 8(a0)
    sw a2, 12(a0)
    lw s0, 12(sp)
    lw s1, 8(sp)
    lw s2, 4(sp)
    lw s3, 0(sp)
    addi sp, sp, 16
    ret

__lasm_quad_sum:
    addi sp, sp, -96
    sw ra, 92(sp)
    sw s0, 88(sp)
    sw s1, 84(sp)
    sw s2, 80(sp)
    sw s3, 76(sp)
    sw s4, 72(sp)
    sw s5, 68(sp)
    sw s6, 64(sp)
    sw s7, 60(sp)
    sw s8, 56(sp)
    sw s9, 52(sp)
    sw s10, 48(sp)
    sw s11, 44(sp)
    lw a4, 4(a1)
    lw a3, 0(a1)
    lui a5, 524272
    and a6, a4, a5
    mv s0, a0
    beq a6, a5, .l812_0
    lw a0, 4(a2)
    and a7, a0, a5
    bne a7, a5, .l812_1
.l812_0:
    lui t0, 524288
    addi t0, t0, -1
    and a7, a4, t0
    beq a7, a5, .l812_2
    sltu t1, a5, a7
    j .l812_3
.l812_2:
    snez t1, a3
.l812_3:
    lui a0, 524280
    bnez t1, .l812_4
    lw t6, 12(a1)
    lw t4, 8(a1)
    lui t2, 524272
    xor a1, a7, t2
    or a1, a3, a1
    bnez a1, .l812_5
    or a1, t4, t6
    bnez a1, .l812_4
.l812_5:
    lw a1, 4(a2)
    lw a7, 0(a2)
    and t1, a1, t0
    beq t1, t2, .l812_6
    sltu t0, t2, t1
    beqz t0, .l812_7
    j .l812_4
.l812_1:
    lw a5, 0(a2)
    lw a6, 12(a1)
    lw a1, 8(a1)
    srli a7, a3, 31
    slli t1, a4, 1
    or a7, t1, a7
    slli t0, a3, 1
    or t0, a1, t0
    or a7, a6, a7
    or t0, t0, a7
    bnez t0, .l812_8
    lw a7, 12(a2)
    lw t2, 8(a2)
    srli t3, a5, 31
    slli t4, a0, 1
    or t3, t4, t3
    slli t4, a5, 1
    or t2, t2, t4
    or a7, a7, t3
    or a7, t2, a7
    beqz a7, .l812_9
.l812_8:
    lui s9, 524288
    lui t2, 8
    srli s2, t1, 17
    addi t2, t2, -1
    beqz s2, .l812_10
    slli t1, a3, 15
    srli t3, a6, 17
    or t5, t1, t3
    srli t1, a3, 17
    slli t3, a4, 15
    or t1, t3, t1
    or t1, t1, s9
    srli t3, a1, 17
    slli t4, a6, 15
    or t3, t4, t3
    slli s1, a1, 15
    j .l812_11
.l812_6:
    snez t0, a7
    bnez t0, .l812_4
.l812_7:
    lw t0, 12(a2)
    lw a2, 8(a2)
    xor t1, t1, t2
    or t1, a7, t1
    bnez t1, .l812_12
    or t1, a2, t0
    beqz t1, .l812_12
.l812_4:
    li t4, 0
    li t6, 0
    li a3, 0
.l812_13:
    sw t4, 0(s0)
    sw t6, 4(s0)
    sw a3, 8(s0)
    sw a0, 12(s0)
    lw ra, 92(sp)
    lw s0, 88(sp)
    lw s1, 84(sp)
    lw s2, 80(sp)
    lw s3, 76(sp)
    lw s4, 72(sp)
    lw s5, 68(sp)
    lw s6, 64(sp)
    lw s7, 60(sp)
    lw s8, 56(sp)
    lw s9, 52(sp)
    lw s10, 48(sp)
    lw s11, 44(sp)
    addi sp, sp, 96
    ret
.l812_10:
    slli t1, a4, 16
    srli t1, t1, 16
    or t3, a1, a3
    or t4, a6, t1
    or t3, t3, t4
    beqz t3, .l812_14
    or t3, a3, t1
    beqz t3, .l812_15
    li t4, 0
    li t3, 32
    li t5, 64
    li t6, 32
    mv s2, a3
    mv s1, t1
.l812_16:
    neg s5, t6
    sub s3, t3, t6
    srl s4, s1, s5
    bltz s3, .l812_17
    mv s5, s4
    j .l812_18
.l812_17:
    sub s6, t5, t6
    srl s5, s2, s5
    not s6, s6
    slli s7, s1, 1
    sll s6, s7, s6
    or s5, s5, s6
.l812_18:
    srai s3, s3, 31
    and s3, s3, s4
    or s3, s5, s3
    snez s3, s3
    addi s3, s3, -1
    and s3, s3, t6
    addi s5, s3, -32
    sll s4, s2, s3
    bltz s5, .l812_19
    mv s1, s4
    j .l812_20
.l812_19:
    sll s1, s1, s3
    not s6, s3
    srli s2, s2, 1
    srl s2, s2, s6
    or s1, s1, s2
.l812_20:
    srai s2, s5, 31
    and s2, s2, s4
    srli t6, t6, 1
    add t4, s3, t4
    bnez t6, .l812_16
    or t3, s2, s1
    seqz t3, t3
    add t4, t4, t3
    bnez t4, .l812_21
    mv t5, a3
    mv s1, a1
    mv t3, a6
    j .l812_22
.l812_12:
    bne a6, t2, .l812_23
    xor a2, a3, a7
    xor a6, a4, a1
    or a2, a2, a6
    beqz a2, .l812_24
    and a1, a1, a5
    lui a2, 524272
    beq a1, a2, .l812_4
    j .l812_24
.l812_9:
    li t4, 0
    li t6, 0
    and a3, a5, a3
    and a0, a0, a4
    j .l812_13
.l812_14:
    li s2, 0
    mv t5, a3
    mv s1, a1
    mv t3, a6
    j .l812_11
.l812_23:
    mv t4, a2
    mv t6, t0
    mv a3, a7
    mv a0, a1
    j .l812_13
.l812_15:
    li t4, 32
    li t5, 64
    li t6, 32
    mv s2, a1
    mv s1, a6
.l812_25:
    neg s5, t6
    sub s3, t4, t6
    srl s4, s1, s5
    bltz s3, .l812_26
    mv s5, s4
    j .l812_27
.l812_26:
    sub s6, t5, t6
    srl s5, s2, s5
    not s6, s6
    slli s7, s1, 1
    sll s6, s7, s6
    or s5, s5, s6
.l812_27:
    srai s3, s3, 31
    and s3, s3, s4
    or s3, s5, s3
    snez s3, s3
    addi s3, s3, -1
    and s3, s3, t6
    addi s5, s3, -32
    sll s4, s2, s3
    bltz s5, .l812_28
    mv s1, s4
    j .l812_29
.l812_28:
    sll s1, s1, s3
    not s6, s3
    srli s2, s2, 1
    srl s2, s2, s6
    or s1, s1, s2
.l812_29:
    srai s2, s5, 31
    and s2, s2, s4
    srli t6, t6, 1
    add t3, s3, t3
    bnez t6, .l812_25
    or t4, s2, s1
    seqz t4, t4
    add t3, t3, t4
    addi t4, t3, 64
.l812_21:
    li s1, 64
    not t3, t4
    srli t6, a1, 1
    sll t5, a6, t4
    blt t4, s1, .l812_30
    addi s3, t4, -96
    sll s2, a1, t4
    bltz s3, .l812_31
    mv t1, s2
    j .l812_32
.l812_30:
    addi s1, t4, -32
    sll s3, a3, t4
    bltz s1, .l812_33
    mv t1, s3
    j .l812_34
.l812_31:
    srl t1, t6, t3
    or t1, t5, t1
.l812_32:
    li s1, 0
    li t3, 0
    srai t5, s3, 31
    and t5, t5, s2
    j .l812_22
.l812_33:
    srli s2, a3, 1
    srl s2, s2, t3
    sll t1, t1, t4
    or t1, t1, s2
.l812_34:
    srai s2, s1, 31
    neg s4, t4
    li s5, 32
    sub s5, s5, t4
    srl s6, a6, s4
    bltz s5, .l812_35
    mv s4, s6
    j .l812_36
.l812_35:
    li s7, 64
    sub s7, s7, t4
    srl s4, a1, s4
    not s7, s7
    slli s8, a6, 1
    sll s7, s8, s7
    or s4, s4, s7
.l812_36:
    and s3, s2, s3
    sll s7, a1, t4
    srai s5, s5, 31
    and s5, s5, s6
    bltz s1, .l812_37
    mv t3, s7
    j .l812_38
.l812_37:
    srl t3, t6, t3
    or t3, t5, t3
.l812_38:
    or t1, s5, t1
    or t5, s4, s3
    and s1, s2, s7
.l812_22:
    li t6, 16
    sub s2, t6, t4
.l812_11:
    lw t6, 12(a2)
    lw t4, 8(a2)
    srli a2, a0, 16
    and s3, a2, t2
    beqz s3, .l812_39
    slli a2, a5, 15
    srli t2, t6, 17
    or s4, a2, t2
    srli a2, a5, 17
    slli t2, a0, 15
    or a2, t2, a2
    or a7, a2, s9
    srli a2, t4, 17
    slli s5, t6, 15
    or s5, s5, a2
    slli s6, t4, 15
    j .l812_40
.l812_39:
    lui a2, 16
    li t2, -1
    addi a2, a2, -1
    and s4, a5, t2
    and a7, a0, a2
    or a2, t4, s4
    or s3, t6, a7
    or a2, a2, s3
    beqz a2, .l812_41
    or a2, s4, a7
    beqz a2, .l812_42
    li a2, 0
    li s3, 32
    li s5, 64
    li s6, 32
    mv s8, s4
    mv t2, a7
.l812_43:
    neg s11, s6
    sub s9, s3, s6
    srl s10, t2, s11
    bltz s9, .l812_44
    mv s11, s10
    j .l812_45
.l812_44:
    sub ra, s5, s6
    srl s11, s8, s11
    not ra, ra
    slli s7, t2, 1
    sll s7, s7, ra
    or s11, s11, s7
.l812_45:
    srai s7, s9, 31
    and s7, s7, s10
    or s7, s11, s7
    snez s7, s7
    addi s7, s7, -1
    and s9, s7, s6
    addi s11, s9, -32
    sll s10, s8, s9
    bltz s11, .l812_46
    mv t2, s10
    j .l812_47
.l812_46:
    sll t2, t2, s9
    not s7, s9
    srli s8, s8, 1
    srl s7, s8, s7
    or t2, t2, s7
.l812_47:
    srai s7, s11, 31
    and s8, s7, s10
    srli s6, s6, 1
    add a2, s9, a2
    bnez s6, .l812_43
    or t2, s8, t2
    seqz t2, t2
    add a2, a2, t2
    bnez a2, .l812_48
    mv s6, t4
    mv s5, t6
    j .l812_49
.l812_41:
    li s3, 0
    mv s6, t4
    mv s5, t6
    j .l812_40
.l812_42:
    li s3, 32
    li s5, 64
    li s6, 32
    mv s8, t4
    mv s7, t6
.l812_50:
    neg s11, s6
    sub s9, s3, s6
    srl s10, s7, s11
    bltz s9, .l812_51
    mv s11, s10
    j .l812_52
.l812_51:
    sub t2, s5, s6
    srl s11, s8, s11
    not t2, t2
    slli ra, s7, 1
    sll t2, ra, t2
    or s11, s11, t2
.l812_52:
    srai t2, s9, 31
    and t2, t2, s10
    or t2, s11, t2
    snez t2, t2
    addi t2, t2, -1
    and s9, t2, s6
    addi s11, s9, -32
    sll s10, s8, s9
    bltz s11, .l812_53
    mv s7, s10
    j .l812_54
.l812_53:
    sll t2, s7, s9
    not s7, s9
    srli s8, s8, 1
    srl s7, s8, s7
    or s7, t2, s7
.l812_54:
    srai t2, s11, 31
    and s8, t2, s10
    srli s6, s6, 1
    add a2, s9, a2
    bnez s6, .l812_50
    or t2, s8, s7
    seqz t2, t2
    add a2, a2, t2
    addi a2, a2, 64
.l812_48:
    li t2, 64
    not s3, a2
    srli s6, t4, 1
    sll s5, t6, a2
    blt a2, t2, .l812_55
    addi s7, a2, -96
    sll s4, t4, a2
    lui s9, 524288
    bltz s7, .l812_56
    mv a7, s4
    j .l812_57
.l812_55:
    addi s7, a2, -32
    sll s9, s4, a2
    bltz s7, .l812_58
    mv t2, s9
    j .l812_59
.l812_56:
    srl a7, s6, s3
    or a7, s5, a7
.l812_57:
    li s6, 0
    li s5, 0
    srai t2, s7, 31
    and s4, t2, s4
    j .l812_60
.l812_58:
    srli t2, s4, 1
    srl t2, t2, s3
    sll a7, a7, a2
    or t2, a7, t2
.l812_59:
    srai s8, s7, 31
    neg s4, a2
    li a7, 32
    sub s10, a7, a2
    srl s11, t6, s4
    bltz s10, .l812_61
    mv s4, s11
    j .l812_62
.l812_61:
    li a7, 64
    sub a7, a7, a2
    srl s4, t4, s4
    not a7, a7
    slli ra, t6, 1
    sll a7, ra, a7
    or s4, s4, a7
.l812_62:
    and s9, s8, s9
    sll ra, t4, a2
    srai a7, s10, 31
    and s10, a7, s11
    bltz s7, .l812_63
    mv s5, ra
    j .l812_64
.l812_63:
    srl a7, s6, s3
    or s5, s5, a7
.l812_64:
    or a7, s10, t2
    or s4, s4, s9
    and s6, s8, ra
.l812_49:
    lui s9, 524288
.l812_60:
    li t2, 16
    sub s3, t2, a2
.l812_40:
    beqz t0, .l812_65
    srli a2, a5, 31
    slli t0, a0, 1
    or a2, t0, a2
    slli a5, a5, 1
    or a5, t4, a5
    or a2, t6, a2
    or a2, a5, a2
    beqz a2, .l812_66
    li a1, 0
    and a3, a4, s9
    and a2, a0, s9
    bge s2, s3, .l812_67
.l812_68:
    mv a0, a3
    mv t4, s2
    mv a4, t5
    mv t0, t1
    mv a5, s1
    mv a6, t3
    j .l812_69
.l812_65:
    mv a3, a5
    j .l812_13
.l812_66:
    mv t4, a1
    mv t6, a6
.l812_24:
    mv a0, a4
    j .l812_13
.l812_67:
    bne s2, s3, .l812_70
    xor a4, t5, s4
    xor a5, t1, a7
    beq t1, a7, .l812_71
    sltu a0, t1, a7
    j .l812_72
.l812_70:
    mv a0, a2
    mv t4, s3
    j .l812_73
.l812_71:
    sltu a0, t5, s4
.l812_72:
    or a4, a4, a5
    beq t3, s5, .l812_74
    sltu a5, t3, s5
    j .l812_75
.l812_74:
    sltu a5, s1, s6
.l812_75:
    beqz a4, .l812_76
    mv a5, a0
.l812_76:
    bnez a5, .l812_68
    mv a0, a2
    mv t4, s2
.l812_73:
    mv a4, s4
    mv t0, a7
    mv a5, s6
    mv a6, s5
    mv a2, a3
    mv s3, s2
    mv s4, t5
    mv a7, t1
    mv s6, s1
    mv s5, t3
.l812_69:
    srli a3, s6, 2
    slli t1, s5, 30
    andi t3, s6, 3
    srli t6, a4, 2
    slli s6, t0, 30
    slli s2, a4, 30
    srli s7, a6, 2
    srli a4, a5, 2
    slli a6, a6, 30
    or s8, a6, a4
    andi a5, a5, 3
    sub s1, s3, t4
    li a4, 128
    snez s9, a5
    mv t5, s1
    blt s1, a4, .l812_77
    li t5, 128
.l812_77:
    srli a5, s4, 2
    slli a6, a7, 30
    slli s4, s4, 30
    srli t2, s5, 2
    or a3, t1, a3
    snez a4, t3
    or t6, t6, s6
    srli t3, t0, 2
    or t0, s2, s7
    or t1, s8, s9
    bne s3, t4, .l812_78
    mv t4, t6
    j .l812_79
.l812_78:
    li t4, 128
    blt s1, t4, .l812_80
    li t4, 0
    or t1, t1, t6
    or t0, t0, t3
    or t0, t1, t0
    snez t1, t0
    li t0, 0
    li t3, 0
    j .l812_79
.l812_80:
    li t4, 64
    blt s1, t4, .l812_81
    addi t4, s1, -64
    seqz t4, t4
    neg s5, t5
    sll s2, t6, s5
    li s1, 96
    sub s6, s1, t5
    srai s1, s6, 31
    and s1, s1, s2
    bgez s6, .l812_82
    li s2, 128
    sub s2, s2, t5
    sll s5, t3, s5
    not s2, s2
    srli s6, t6, 1
    srl s2, s6, s2
    or s2, s5, s2
.l812_82:
    addi t4, t4, -1
    and s2, t4, s2
    and t4, t4, s1
    or t1, t4, t1
    or s1, s2, t0
    addi s2, t5, -96
    srl t0, t3, t5
    bltz s2, .l812_83
    mv t5, t0
    j .l812_84
.l812_81:
    not s2, t5
    addi s7, t5, -32
    srl s1, t3, t5
    bltz s7, .l812_85
    mv t4, s1
    j .l812_86
.l812_83:
    srl t4, t6, t5
    not t5, t5
    slli t3, t3, 1
    sll t3, t3, t5
    or t5, t4, t3
.l812_84:
    li t4, 0
    li t3, 0
    srai t6, s2, 31
    and t0, t6, t0
    or t1, t1, s1
    j .l812_87
.l812_85:
    srl t4, t6, t5
    slli s5, t3, 1
    sll s5, s5, s2
    or t4, t4, s5
.l812_86:
    li s5, 64
    sub s5, s5, t5
    neg s6, t5
    not s5, s5
    li s8, 32
    sub s8, s8, t5
    sll s10, t6, s6
    bltz s8, .l812_88
    mv t6, s10
    j .l812_89
.l812_88:
    sll t3, t3, s6
    srli t6, t6, 1
    srl t6, t6, s5
    or t6, t3, t6
.l812_89:
    srai t3, s7, 31
    srai s9, s8, 31
    and s10, s9, s10
    srl s11, t0, t5
    bltz s7, .l812_90
    mv t5, s11
    j .l812_91
.l812_90:
    srl t5, t1, t5
    slli s7, t0, 1
    sll s2, s7, s2
    or t5, t5, s2
.l812_91:
    and s2, t3, s11
    or t5, s10, t5
    sll s7, t1, s6
    bltz s8, .l812_92
    mv t1, s7
    j .l812_93
.l812_92:
    sll t0, t0, s6
    srli t1, t1, 1
    srl t1, t1, s5
    or t1, t0, t1
.l812_93:
    and t3, t3, s1
    or t0, t6, s2
    and t6, s9, s7
    or t1, t6, t1
.l812_87:
    snez t1, t1
    or t1, t5, t1
.l812_79:
    or a5, a5, a6
    srli a6, a7, 2
    or a7, s4, t2
    xor t2, a1, a1
    xor a0, a2, a0
    or a0, t2, a0
    or a3, a3, a4
    bnez a0, .l812_94
    add a4, t1, a3
    sltu a3, a4, t1
    add a0, t0, a7
    add a0, a0, a3
    beq a0, t0, .l812_95
    sltu a3, a0, t0
.l812_95:
    add a5, t4, a5
    sltu a7, a5, t4
    add a6, t3, a6
    add a7, a6, a7
    add a6, a5, a3
    sltu a5, a6, a5
    add a5, a7, a5
    j .l812_96
.l812_94:
    sltu a0, a5, t4
    sub a4, a6, t3
    sub a4, a4, a0
    sltu a0, a3, t1
    sub a6, a5, t4
    mv t2, a0
    beq a7, t0, .l812_97
    sltu t2, a7, t0
.l812_97:
    sltu a5, a6, t2
    sub a5, a4, a5
    sub a6, a6, t2
    sub a4, a7, t0
    sub a0, a4, a0
    sub a4, a3, t1
.l812_96:
    or a3, a6, a4
    or a7, a5, a0
    or a3, a3, a7
    beqz a3, .l812_98
    or a3, a6, a5
    addi s3, s3, 2
    beqz a3, .l812_99
    li a7, 0
    li a3, 32
    li t0, 64
    li t1, 32
    mv t3, a6
    mv t2, a5
.l812_100:
    neg t6, t1
    sub t4, a3, t1
    srl t5, t2, t6
    bltz t4, .l812_101
    mv t6, t5
    j .l812_102
.l812_101:
    sub s1, t0, t1
    srl t6, t3, t6
    not s1, s1
    slli s2, t2, 1
    sll s1, s2, s1
    or t6, t6, s1
.l812_102:
    srai t4, t4, 31
    and t4, t4, t5
    or t4, t6, t4
    snez t4, t4
    addi t4, t4, -1
    and t4, t4, t1
    addi t6, t4, -32
    sll t5, t3, t4
    bltz t6, .l812_103
    mv t2, t5
    j .l812_104
.l812_103:
    sll t2, t2, t4
    not s1, t4
    srli t3, t3, 1
    srl t3, t3, s1
    or t2, t2, t3
.l812_104:
    srai t3, t6, 31
    and t3, t3, t5
    srli t1, t1, 1
    add a7, t4, a7
    bnez t1, .l812_100
    or a3, t3, t2
    seqz a3, a3
    add a7, a7, a3
    sub a3, s3, a7
    bnez a7, .l812_105
    sw a6, 24(sp)
    sw a5, 28(sp)
    j .l812_106
.l812_98:
    li t4, 0
    li t6, 0
    li a0, 0
    j .l812_13
.l812_99:
    li a7, 32
    li t0, 64
    li t1, 32
    mv t3, a4
    mv t2, a0
.l812_107:
    neg t6, t1
    sub t4, a7, t1
    srl t5, t2, t6
    bltz t4, .l812_108
    mv t6, t5
    j .l812_109
.l812_108:
    sub s1, t0, t1
    srl t6, t3, t6
    not s1, s1
    slli s2, t2, 1
    sll s1, s2, s1
    or t6, t6, s1
.l812_109:
    srai t4, t4, 31
    and t4, t4, t5
    or t4, t6, t4
    snez t4, t4
    addi t4, t4, -1
    and t4, t4, t1
    addi t6, t4, -32
    sll t5, t3, t4
    bltz t6, .l812_110
    mv t2, t5
    j .l812_111
.l812_110:
    sll t2, t2, t4
    not s1, t4
    srli t3, t3, 1
    srl t3, t3, s1
    or t2, t2, t3
.l812_111:
    srai t3, t6, 31
    and t3, t3, t5
    srli t1, t1, 1
    add a3, t4, a3
    bnez t1, .l812_107
    or a7, t3, t2
    seqz a7, a7
    add a3, a3, a7
    addi a7, a3, 64
    sub a3, s3, a7
.l812_105:
    li t0, 64
    blt a7, t0, .l812_112
    addi a6, a7, -96
    sll a5, a4, a7
    bltz a6, .l812_113
    mv a0, a5
    j .l812_114
.l812_112:
    not t0, a7
    addi t1, a7, -32
    sll t2, a6, a7
    bltz t1, .l812_115
    mv a6, t2
    j .l812_116
.l812_113:
    not t0, a7
    srli a4, a4, 1
    srl a4, a4, t0
    sll a0, a0, a7
    or a0, a0, a4
.l812_114:
    srai a4, a6, 31
    and a4, a4, a5
    sw a4, 24(sp)
    sw a0, 28(sp)
    sw zero, 36(sp)
    sw zero, 32(sp)
    j .l812_117
.l812_115:
    srli a6, a6, 1
    srl a6, a6, t0
    sll a5, a5, a7
    or a6, a5, a6
.l812_116:
    srai a5, t1, 31
    and t2, a5, t2
    neg t5, a7
    li t3, 32
    sub t3, t3, a7
    srl t4, a0, t5
    bltz t3, .l812_118
    mv t5, t4
    j .l812_119
.l812_118:
    li t6, 64
    sub t6, t6, a7
    srl t5, a4, t5
    not t6, t6
    slli s1, a0, 1
    sll t6, s1, t6
    or t5, t5, t6
.l812_119:
    srai t3, t3, 31
    and t3, t3, t4
    or a6, t3, a6
    or t2, t5, t2
    sw a6, 28(sp)
    sw t2, 24(sp)
    sll a6, a4, a7
    bltz t1, .l812_120
    mv a0, a6
    j .l812_121
.l812_120:
    srli a4, a4, 1
    srl a4, a4, t0
    sll a0, a0, a7
    or a0, a0, a4
.l812_121:
    and a4, a5, a6
.l812_106:
    sw a4, 32(sp)
    sw a0, 36(sp)
.l812_117:
    mv a0, sp
    addi a4, sp, 24
    call __lasm_quad_pack
    lw a0, 12(sp)
    lw a3, 8(sp)
    lw t6, 4(sp)
    lw t4, 0(sp)
    j .l812_13

__addtf3:
    addi sp, sp, -64
    sw ra, 60(sp)
    sw s0, 56(sp)
    mv s0, a0
    lw a0, 0(a2)
    lw a3, 4(a2)
    lw a4, 8(a2)
    lw a2, 12(a2)
    lw a5, 12(a1)
    lw a6, 8(a1)
    lw a7, 4(a1)
    lw a1, 0(a1)
    sw a5, 44(sp)
    sw a6, 40(sp)
    sw a7, 52(sp)
    sw a1, 48(sp)
    sw a2, 28(sp)
    sw a4, 24(sp)
    sw a3, 36(sp)
    sw a0, 32(sp)
    mv a0, sp
    addi a1, sp, 40
    addi a2, sp, 24
    call __lasm_quad_sum
    lw a0, 8(sp)
    lw a1, 12(sp)
    lw a2, 0(sp)
    lw a3, 4(sp)
    sw a0, 8(s0)
    sw a1, 12(s0)
    sw a2, 0(s0)
    sw a3, 4(s0)
    lw ra, 60(sp)
    lw s0, 56(sp)
    addi sp, sp, 64
    ret

__subtf3:
    addi sp, sp, -96
    sw ra, 92(sp)
    sw s0, 88(sp)
    lw a3, 12(a2)
    lw a4, 8(a2)
    slli a5, a3, 1
    srli t1, a5, 1
    lui a5, 524272
    mv s0, a0
    beq t1, a5, .l814_0
    sltu t2, a5, t1
    j .l814_1
.l814_0:
    snez t2, a4
.l814_1:
    lw a6, 12(a1)
    lw t0, 8(a1)
    lw a5, 4(a1)
    lw a7, 0(a1)
    lw a1, 4(a2)
    lw a0, 0(a2)
    bnez t2, .l814_2
    or a2, a0, a1
    beqz a2, .l814_3
    lui a2, 524272
    xor a2, t1, a2
    or a2, a4, a2
    bnez a2, .l814_3
.l814_2:
    sw t0, 72(sp)
    sw a6, 76(sp)
    sw a7, 80(sp)
    sw a5, 84(sp)
    sw a3, 60(sp)
    sw a4, 56(sp)
    sw a1, 68(sp)
    sw a0, 64(sp)
    mv a0, sp
    addi a1, sp, 72
    addi a2, sp, 56
    call __lasm_quad_sum
    lw a0, 12(sp)
    lw a1, 8(sp)
    lw a2, 4(sp)
    lw a3, 0(sp)
    j .l814_4
.l814_3:
    lui a2, 524288
    li t1, -1
    addi a2, a2, -1
    addi t1, t1, 1
    seqz t2, t1
    add a2, a2, t2
    xor a4, a4, t1
    xor a2, a3, a2
    sw t0, 40(sp)
    sw a6, 44(sp)
    sw a7, 48(sp)
    sw a5, 52(sp)
    sw a2, 60(sp)
    sw a4, 56(sp)
    sw a1, 68(sp)
    sw a0, 64(sp)
    addi a0, sp, 16
    addi a1, sp, 40
    addi a2, sp, 56
    call __lasm_quad_sum
    lw a0, 28(sp)
    lw a1, 24(sp)
    lw a2, 20(sp)
    lw a3, 16(sp)
.l814_4:
    sw a3, 0(s0)
    sw a2, 4(s0)
    sw a1, 8(s0)
    sw a0, 12(s0)
    lw ra, 92(sp)
    lw s0, 88(sp)
    addi sp, sp, 96
    ret

__multf3:
    addi sp, sp, -112
    sw ra, 108(sp)
    sw s0, 104(sp)
    sw s1, 100(sp)
    sw s2, 96(sp)
    sw s3, 92(sp)
    sw s4, 88(sp)
    sw s5, 84(sp)
    sw s6, 80(sp)
    sw s7, 76(sp)
    sw s8, 72(sp)
    sw s9, 68(sp)
    sw s10, 64(sp)
    sw s11, 60(sp)
    mv s0, a0
    lw a4, 8(a1)
    lw a5, 4(a1)
    lw a3, 0(a1)
    lw t0, 8(a2)
    lw a6, 4(a2)
    lw a0, 0(a2)
    lw a7, 12(a1)
    lw t1, 12(a2)
    lui t2, 524288
    addi t2, t2, -1
    lui t3, 524272
    xor a1, t1, a7
    li a2, 1
    add a2, a2, t2
    and s8, a1, a2
    and a1, a7, t3
    li t4, -1
    beq a1, t3, .l815_0
    and a1, t1, t3
    beq a1, t3, .l815_0
    srli a2, a4, 31
    slli a1, a7, 1
    or a2, a1, a2
    slli t3, a4, 1
    or t3, t3, a3
    or a2, a2, a5
    or a2, t3, a2
    beqz a2, .l815_1
    srli a2, t0, 31
    slli t3, t1, 1
    or a2, t3, a2
    slli t3, t0, 1
    or t3, t3, a0
    or a2, a2, a6
    or a2, t3, a2
    beqz a2, .l815_1
    lui t3, 8
    addi t3, t3, -1
    srli a1, a1, 17
    addi t4, t4, 1
    beqz a1, .l815_2
    sw a1, 4(sp)
    slli a1, a4, 15
    srli a2, a5, 17
    or a1, a1, a2
    srli a4, a4, 17
    slli a7, a7, 15
    or a2, a7, a4
    seqz a4, t4
    add a4, t2, a4
    or a7, a2, a4
    or a4, a1, t4
    srli a1, a3, 17
    slli a5, a5, 15
    or a5, a5, a1
    slli a3, a3, 15
    j .l815_3
.l815_0:
    and t6, a7, t2
    and t5, a4, t4
    beq t6, t3, .l815_4
    sltu a2, t3, t6
    j .l815_5
.l815_1:
    li a0, 0
    li a3, 0
    li a4, 0
    mv s7, s8
    j .l815_6
.l815_4:
    snez a2, t5
.l815_5:
    lui s7, 524280
    bnez a2, .l815_7
    or a2, a3, a5
    beqz a2, .l815_8
    lui a2, 524272
    xor a2, t6, a2
    or a2, t5, a2
    beqz a2, .l815_7
.l815_8:
    and t2, t1, t2
    lui a2, 524272
    and t4, t0, t4
    beq t2, a2, .l815_9
    sltu a2, a2, t2
    beqz a2, .l815_10
    j .l815_7
.l815_2:
    slli a7, a7, 16
    srli a7, a7, 16
    or a1, a4, a3
    or a2, a7, a5
    or a1, a1, a2
    beqz a1, .l815_11
    or a1, a4, a7
    beqz a1, .l815_12
    li a1, 0
    li t5, 32
    li t6, 64
    li s1, 32
    mv s3, a4
    mv s2, a7
.l815_13:
    neg a2, s1
    sub s4, t5, s1
    srl s5, s2, a2
    bltz s4, .l815_14
    mv a2, s5
    j .l815_15
.l815_14:
    sub s6, t6, s1
    srl a2, s3, a2
    not s6, s6
    slli s7, s2, 1
    sll s6, s7, s6
    or a2, a2, s6
.l815_15:
    srai s4, s4, 31
    and s4, s4, s5
    or a2, a2, s4
    snez a2, a2
    addi a2, a2, -1
    and s4, a2, s1
    addi s6, s4, -32
    sll s5, s3, s4
    bltz s6, .l815_16
    mv s2, s5
    j .l815_17
.l815_16:
    sll a2, s2, s4
    not s2, s4
    srli s3, s3, 1
    srl s2, s3, s2
    or s2, a2, s2
.l815_17:
    srai a2, s6, 31
    and s3, a2, s5
    srli s1, s1, 1
    add a1, s4, a1
    bnez s1, .l815_13
    or a2, s3, s2
    seqz a2, a2
    add a1, a1, a2
    bnez a1, .l815_18
    j .l815_19
.l815_9:
    snez a2, t4
    bnez a2, .l815_7
.l815_10:
    or a2, a0, a6
    beqz a2, .l815_20
    lui a2, 524272
    xor a2, t2, a2
    or a2, t4, a2
    beqz a2, .l815_7
.l815_20:
    srli a2, a4, 31
    slli a7, a7, 1
    or a2, a7, a2
    slli a4, a4, 1
    or a3, a4, a3
    or a2, a2, a5
    or a2, a3, a2
    beqz a2, .l815_7
    srli a2, t0, 31
    slli t1, t1, 1
    or a2, t1, a2
    slli t0, t0, 1
    or a0, t0, a0
    or a2, a2, a6
    or a0, a0, a2
    beqz a0, .l815_21
    li a0, 0
    li a3, 0
    li a4, 0
    or s7, s8, t3
    j .l815_6
.l815_11:
    sw zero, 4(sp)
    j .l815_3
.l815_12:
    li t5, 32
    li t6, 64
    li s1, 32
    mv s3, a3
    mv s2, a5
.l815_22:
    neg a2, s1
    sub s4, t5, s1
    srl s5, s2, a2
    bltz s4, .l815_23
    mv a2, s5
    j .l815_24
.l815_23:
    sub s6, t6, s1
    srl a2, s3, a2
    not s6, s6
    slli s7, s2, 1
    sll s6, s7, s6
    or a2, a2, s6
.l815_24:
    srai s4, s4, 31
    and s4, s4, s5
    or a2, a2, s4
    snez a2, a2
    addi a2, a2, -1
    and s4, a2, s1
    addi s6, s4, -32
    sll s5, s3, s4
    bltz s6, .l815_25
    mv s2, s5
    j .l815_26
.l815_25:
    sll a2, s2, s4
    not s2, s4
    srli s3, s3, 1
    srl s2, s3, s2
    or s2, a2, s2
.l815_26:
    srai a2, s6, 31
    and s3, a2, s5
    srli s1, s1, 1
    add a1, s4, a1
    bnez s1, .l815_22
    or a2, s3, s2
    seqz a2, a2
    add a1, a1, a2
    addi a1, a1, 64
.l815_18:
    li a2, 64
    blt a1, a2, .l815_27
    addi t5, a1, -96
    sll a4, a3, a1
    bltz t5, .l815_28
    mv a7, a4
    j .l815_29
.l815_27:
    not t5, a1
    addi t6, a1, -32
    sll s2, a4, a1
    bltz t6, .l815_30
    mv a4, s2
    j .l815_31
.l815_28:
    not a2, a1
    srli a3, a3, 1
    srl a2, a3, a2
    sll a3, a5, a1
    or a7, a3, a2
.l815_29:
    li a3, 0
    li a5, 0
    srai a2, t5, 31
    and a4, a2, a4
    j .l815_19
.l815_30:
    srli a4, a4, 1
    srl a2, a4, t5
    sll a4, a7, a1
    or a4, a4, a2
.l815_31:
    srai s1, t6, 31
    neg a2, a1
    li a7, 32
    sub a7, a7, a1
    srl s4, a5, a2
    bltz a7, .l815_32
    mv s3, s4
    j .l815_33
.l815_32:
    li s3, 64
    sub s3, s3, a1
    srl a2, a3, a2
    not s3, s3
    slli s5, a5, 1
    sll s3, s5, s3
    or s3, a2, s3
.l815_33:
    and s2, s1, s2
    srai a2, a7, 31
    and a7, a2, s4
    sll s4, a3, a1
    bltz t6, .l815_34
    mv a5, s4
    j .l815_35
.l815_34:
    srli a3, a3, 1
    srl a2, a3, t5
    sll a5, a5, a1
    or a5, a5, a2
.l815_35:
    or a7, a7, a4
    or a4, s3, s2
    and a3, s1, s4
.l815_19:
    li a2, 16
    sub a2, a2, a1
    sw a2, 4(sp)
.l815_3:
    srli a1, t1, 16
    and a1, a1, t3
    sw s8, 12(sp)
    beqz a1, .l815_36
    sw a1, 0(sp)
    slli a1, t0, 15
    srli t3, a6, 17
    or a1, a1, t3
    srli t0, t0, 17
    slli t1, t1, 15
    or t0, t1, t0
    seqz t1, t4
    add t1, t2, t1
    or t1, t0, t1
    or t0, a1, t4
    srli a1, a0, 17
    slli a6, a6, 15
    or a6, a6, a1
    slli a0, a0, 15
    j .l815_37
.l815_36:
    lui a1, 16
    li a2, -1
    addi a1, a1, -1
    and t0, t0, a2
    and t1, t1, a1
    or a1, t0, a0
    or a2, t1, a6
    or a1, a1, a2
    beqz a1, .l815_38
    li t2, 0
    li t3, 32
    li t4, 64
    li t5, 32
    or a1, t0, t1
    beqz a1, .l815_39
    mv s1, t0
    mv t6, t1
.l815_40:
    neg a2, t5
    sub a1, t3, t5
    srl s2, t6, a2
    bltz a1, .l815_41
    mv a2, s2
    j .l815_42
.l815_41:
    sub s3, t4, t5
    srl a2, s1, a2
    not s3, s3
    slli s4, t6, 1
    sll s3, s4, s3
    or a2, a2, s3
.l815_42:
    srai a1, a1, 31
    and a1, a1, s2
    or a1, a2, a1
    snez a1, a1
    addi a1, a1, -1
    and a1, a1, t5
    addi s3, a1, -32
    sll s2, s1, a1
    bltz s3, .l815_43
    mv t6, s2
    j .l815_44
.l815_43:
    sll a2, t6, a1
    not t6, a1
    srli s1, s1, 1
    srl t6, s1, t6
    or t6, a2, t6
.l815_44:
    srai a2, s3, 31
    and s1, a2, s2
    srli t5, t5, 1
    add t2, a1, t2
    bnez t5, .l815_40
    or a1, s1, t6
    seqz a1, a1
    add t2, t2, a1
    bnez t2, .l815_45
    j .l815_46
.l815_38:
    sw zero, 0(sp)
    j .l815_37
.l815_39:
    mv s1, a0
    mv t6, a6
.l815_47:
    neg a2, t5
    sub a1, t3, t5
    srl s2, t6, a2
    bltz a1, .l815_48
    mv a2, s2
    j .l815_49
.l815_48:
    sub s3, t4, t5
    srl a2, s1, a2
    not s3, s3
    slli s4, t6, 1
    sll s3, s4, s3
    or a2, a2, s3
.l815_49:
    srai a1, a1, 31
    and a1, a1, s2
    or a1, a2, a1
    snez a1, a1
    addi a1, a1, -1
    and a1, a1, t5
    addi s3, a1, -32
    sll s2, s1, a1
    bltz s3, .l815_50
    mv t6, s2
    j .l815_51
.l815_50:
    sll a2, t6, a1
    not t6, a1
    srli s1, s1, 1
    srl t6, s1, t6
    or t6, a2, t6
.l815_51:
    srai a2, s3, 31
    and s1, a2, s2
    srli t5, t5, 1
    add t2, a1, t2
    bnez t5, .l815_47
    or a1, s1, t6
    seqz a1, a1
    add a1, t2, a1
    addi t2, a1, 64
.l815_45:
    li a1, 64
    blt t2, a1, .l815_52
    addi t3, t2, -96
    sll t0, a0, t2
    bltz t3, .l815_53
    mv t1, t0
    j .l815_54
.l815_52:
    not t3, t2
    addi t4, t2, -32
    sll t6, t0, t2
    bltz t4, .l815_55
    mv t0, t6
    j .l815_56
.l815_53:
    not a1, t2
    srli a0, a0, 1
    srl a0, a0, a1
    sll a1, a6, t2
    or t1, a1, a0
.l815_54:
    li a0, 0
    li a6, 0
    srai a1, t3, 31
    and t0, a1, t0
    j .l815_46
.l815_55:
    srli a1, t0, 1
    srl a1, a1, t3
    sll a2, t1, t2
    or t0, a2, a1
.l815_56:
    srai t5, t4, 31
    neg a1, t2
    li a2, 32
    sub t1, a2, t2
    srl s1, a6, a1
    bltz t1, .l815_57
    mv a1, s1
    j .l815_58
.l815_57:
    li a2, 64
    sub a2, a2, t2
    srl a1, a0, a1
    not a2, a2
    slli s2, a6, 1
    sll a2, s2, a2
    or a1, a1, a2
.l815_58:
    and t6, t5, t6
    srai a2, t1, 31
    and t1, a2, s1
    sll s1, a0, t2
    bltz t4, .l815_59
    mv a6, s1
    j .l815_60
.l815_59:
    srli a0, a0, 1
    srl a0, a0, t3
    sll a2, a6, t2
    or a6, a2, a0
.l815_60:
    or t1, t1, t0
    or t0, a1, t6
    and a0, t5, s1
.l815_46:
    li a1, 16
    sub a1, a1, t2
    sw a1, 0(sp)
.l815_37:
    mulhu s1, t0, a4
    mulhu t6, t0, a7
    mul s2, t0, a7
    mul t4, t1, a4
    add s2, s1, s2
    add t4, s2, t4
    mul s3, t1, a7
    mulhu a1, a0, a3
    mulhu t3, a0, a5
    mul t2, a0, a5
    mulhu s5, a6, a3
    mul t5, a6, a3
    add s4, a1, t2
    sltu a1, s4, a1
    add t5, s4, t5
    sw t5, 8(sp)
    sltu t5, t5, s4
    add a1, a1, t5
    mulhu s4, a6, a5
    mul t5, a6, a5
    add t5, t3, t5
    sltu t3, t5, t3
    add s4, s4, t3
    add s5, t5, s5
    sltu s6, s5, t5
    add t5, s5, a1
    mul s9, a0, a4
    mulhu a1, a0, a4
    mulhu t3, a0, a7
    mul s7, a0, a7
    mulhu s8, a6, a4
    mul s10, a6, a4
    add s7, a1, s7
    sltu a1, s7, a1
    add s11, s7, s10
    sltu s7, s11, s7
    add a1, a1, s7
    mulhu s7, a6, a7
    mv t2, a7
    mul a6, a6, a7
    add a6, t3, a6
    sltu t3, a6, t3
    add t3, s7, t3
    add s8, a6, s8
    sltu a6, s8, a6
    add a6, t3, a6
    add s7, s8, a1
    sltu s8, s7, s8
    add s8, a6, s8
    mul a6, t0, a3
    mulhu a7, t0, a3
    mulhu t3, t0, a5
    mul s10, t0, a5
    mulhu ra, t1, a3
    mul a2, t1, a3
    add a1, a7, s10
    sltu a7, a1, a7
    add s10, a1, a2
    sltu a1, s10, a1
    add a1, a7, a1
    mulhu a2, t1, a5
    mul a5, t1, a5
    add a5, t3, a5
    sltu a7, a5, t3
    add a2, a2, a7
    add ra, a5, ra
    sltu a5, ra, a5
    add a2, a2, a5
    add a1, ra, a1
    sltu t3, a1, ra
    add s11, s10, s11
    add s9, a6, s9
    sltu a5, s9, a6
    add a6, s11, a5
    add t3, a2, t3
    beq a6, s10, .l815_61
    sltu a5, a6, s10
.l815_61:
    mulhu s10, t1, a4
    sltu s11, s2, s1
    sltu ra, t4, s2
    add s3, t6, s3
    add s4, s4, s6
    sltu s5, t5, s5
    add t3, t3, s8
    add a2, a1, s7
    sltu a1, a2, a1
    add a1, t3, a1
    add s1, a2, a5
    sltu s2, s1, a2
    add s2, a1, s2
    xor a1, s2, s8
    xor a2, s1, s7
    or a1, a2, a1
    beq s2, s8, .l815_62
    sltu s6, s2, s8
    j .l815_63
.l815_62:
    sltu s6, s1, s7
.l815_63:
    lw s7, 12(sp)
    add s11, s11, ra
    mulhu a7, t1, t2
    sltu t1, s3, t6
    add s10, s3, s10
    add s4, s4, s5
    beqz a1, .l815_64
    mv a5, s6
.l815_64:
    add a1, a7, t1
    sltu s3, s10, s3
    add t1, a6, s4
    add a7, s9, t5
    sltu t3, a7, s9
    add t1, t1, t3
    add t6, s10, s11
    beq t1, a6, .l815_65
    sltu t3, t1, a6
.l815_65:
    add a1, a1, s3
    sltu s3, t6, s10
    mul a4, t0, a4
    add a6, s1, t3
    sltu a2, a6, s1
    add s2, s2, a2
    or a2, a6, s2
    seqz t3, a2
    beq t1, s4, .l815_66
    sltu t5, t1, s4
    j .l815_67
.l815_66:
    sltu t5, a7, t5
.l815_67:
    add t0, a1, s3
    mul a1, a0, a3
    and a2, t3, t5
    add a3, a6, a4
    sltu a4, a3, a6
    add a0, s2, t4
    add a0, a0, a4
    add a5, a2, a5
    beq a0, s2, .l815_68
    sltu a4, a0, s2
.l815_68:
    add a4, t6, a4
    sltu a2, a4, t6
    add a2, t0, a2
    add a6, a4, a5
    sltu a5, a6, a4
    add a5, a2, a5
    lw a2, 8(sp)
    or a2, t1, a2
    or a1, a7, a1
    or a1, a1, a2
    snez a4, a1
    or a4, a3, a4
    or a1, a5, a0
    or a2, a6, a4
    or a1, a2, a1
    beqz a1, .l815_7
    lui a3, 1048572
    or a1, a6, a5
    addi a3, a3, 2
    li a7, 0
    li t0, 32
    li t1, 64
    li t2, 32
    beqz a1, .l815_69
    mv t5, a6
    mv t4, a5
.l815_70:
    neg t3, t2
    sub a1, t0, t2
    srl t6, t4, t3
    bltz a1, .l815_71
    mv t3, t6
    j .l815_72
.l815_71:
    sub a2, t1, t2
    srl t3, t5, t3
    not a2, a2
    slli s1, t4, 1
    sll a2, s1, a2
    or t3, t3, a2
.l815_72:
    srai a1, a1, 31
    and a1, a1, t6
    or a1, t3, a1
    snez a1, a1
    addi a1, a1, -1
    and a1, a1, t2
    addi s1, a1, -32
    sll t6, t5, a1
    bltz s1, .l815_73
    mv t4, t6
    j .l815_74
.l815_73:
    sll a2, t4, a1
    not t3, a1
    srli t4, t5, 1
    srl t3, t4, t3
    or t4, a2, t3
.l815_74:
    srai s1, s1, 31
    and t5, s1, t6
    srli t2, t2, 1
    add a7, a1, a7
    bnez t2, .l815_70
    or a1, t5, t4
    seqz a1, a1
    add a7, a7, a1
    lw a1, 4(sp)
    add a3, a1, a3
    lw a1, 0(sp)
    add a3, a3, a1
    sub a3, a3, a7
    bnez a7, .l815_75
    sw a6, 40(sp)
    sw a5, 44(sp)
    sw a4, 48(sp)
    j .l815_76
.l815_7:
    li a0, 0
.l815_21:
    li a3, 0
    li a4, 0
.l815_6:
    sw a0, 0(s0)
    sw a3, 4(s0)
    sw a4, 8(s0)
    sw s7, 12(s0)
    lw ra, 108(sp)
    lw s0, 104(sp)
    lw s1, 100(sp)
    lw s2, 96(sp)
    lw s3, 92(sp)
    lw s4, 88(sp)
    lw s5, 84(sp)
    lw s6, 80(sp)
    lw s7, 76(sp)
    lw s8, 72(sp)
    lw s9, 68(sp)
    lw s10, 64(sp)
    lw s11, 60(sp)
    addi sp, sp, 112
    ret
.l815_69:
    mv t5, a4
    mv t4, a0
.l815_77:
    neg t3, t2
    sub a1, t0, t2
    srl t6, t4, t3
    bltz a1, .l815_78
    mv t3, t6
    j .l815_79
.l815_78:
    sub a2, t1, t2
    srl t3, t5, t3
    not a2, a2
    slli s1, t4, 1
    sll a2, s1, a2
    or t3, t3, a2
.l815_79:
    srai a1, a1, 31
    and a1, a1, t6
    or a1, t3, a1
    snez a1, a1
    addi a1, a1, -1
    and a1, a1, t2
    addi s1, a1, -32
    sll t6, t5, a1
    bltz s1, .l815_80
    mv t4, t6
    j .l815_81
.l815_80:
    sll a2, t4, a1
    not t3, a1
    srli t4, t5, 1
    srl t3, t4, t3
    or t4, a2, t3
.l815_81:
    srai s1, s1, 31
    and t5, s1, t6
    srli t2, t2, 1
    add a7, a1, a7
    bnez t2, .l815_77
    or a1, t5, t4
    seqz a1, a1
    add a1, a7, a1
    addi a7, a1, 64
    lw a1, 4(sp)
    add a3, a1, a3
    lw a1, 0(sp)
    add a3, a3, a1
    sub a3, a3, a7
.l815_75:
    li a1, 64
    blt a7, a1, .l815_82
    addi a5, a7, -96
    sll a1, a4, a7
    bltz a5, .l815_83
    mv a0, a1
    j .l815_84
.l815_82:
    not a1, a7
    addi t0, a7, -32
    sll a2, a6, a7
    bltz t0, .l815_85
    mv a6, a2
    j .l815_86
.l815_83:
    not a2, a7
    srli a4, a4, 1
    srl a2, a4, a2
    sll a0, a0, a7
    or a0, a0, a2
.l815_84:
    srai a5, a5, 31
    and a1, a5, a1
    sw a1, 40(sp)
    sw a0, 44(sp)
    sw zero, 52(sp)
    sw zero, 48(sp)
    j .l815_87
.l815_85:
    srli a6, a6, 1
    srl a6, a6, a1
    sll a5, a5, a7
    or a6, a5, a6
.l815_86:
    srai a5, t0, 31
    and t1, a5, a2
    neg a2, a7
    li t2, 32
    sub t2, t2, a7
    srl t3, a0, a2
    bltz t2, .l815_88
    mv a2, t3
    j .l815_89
.l815_88:
    li t4, 64
    sub t4, t4, a7
    srl a2, a4, a2
    not t4, t4
    slli t5, a0, 1
    sll t4, t5, t4
    or a2, a2, t4
.l815_89:
    srai t2, t2, 31
    and t2, t2, t3
    or a6, t2, a6
    or a2, a2, t1
    sw a6, 44(sp)
    sw a2, 40(sp)
    sll a2, a4, a7
    bltz t0, .l815_90
    mv a0, a2
    j .l815_91
.l815_90:
    srli a4, a4, 1
    srl a1, a4, a1
    sll a0, a0, a7
    or a0, a0, a1
.l815_91:
    and a2, a5, a2
    sw a2, 48(sp)
.l815_76:
    sw a0, 52(sp)
.l815_87:
    addi a0, sp, 16
    addi a4, sp, 40
    li a1, 0
    mv a2, s7
    call __lasm_quad_pack
    lw s7, 28(sp)
    lw a4, 24(sp)
    lw a3, 20(sp)
    lw a0, 16(sp)
    j .l815_6

__divtf3:
    addi sp, sp, -80
    sw ra, 76(sp)
    sw s0, 72(sp)
    sw s1, 68(sp)
    sw s2, 64(sp)
    sw s3, 60(sp)
    sw s4, 56(sp)
    sw s5, 52(sp)
    sw s6, 48(sp)
    sw s7, 44(sp)
    sw s8, 40(sp)
    mv s0, a0
    lw a6, 8(a1)
    lw a4, 4(a1)
    lw a5, 0(a1)
    lw t1, 8(a2)
    lw a0, 4(a2)
    lw a3, 0(a2)
    lw t5, 12(a1)
    lw a7, 12(a2)
    lui t2, 524288
    addi t2, t2, -1
    lui t0, 524272
    xor a1, a7, t5
    li a2, 1
    add a2, a2, t2
    and a2, a1, a2
    and t3, t5, t0
    li t6, -1
    beq t3, t0, .l816_0
    and a1, a7, t0
    beq a1, t0, .l816_0
    srli a1, t1, 31
    slli t3, a7, 1
    or a1, t3, a1
    slli t3, t1, 1
    or t3, t3, a3
    or a1, a1, a0
    or t4, t3, a1
    srli t3, a6, 31
    slli a1, t5, 1
    or t3, a1, t3
    slli s1, a6, 1
    or s1, s1, a5
    or t3, t3, a4
    or t3, s1, t3
    beqz t4, .l816_1
    beqz t3, .l816_2
    lui t4, 8
    addi t4, t4, -1
    srli t0, a1, 17
    addi t3, t6, 1
    beqz t0, .l816_3
    slli a1, a6, 15
    srli t6, a4, 17
    or t6, a1, t6
    srli a1, a6, 17
    slli t5, t5, 15
    or a1, t5, a1
    seqz a6, t3
    add a6, t2, a6
    or a1, a1, a6
    or a6, t6, t3
    srli t5, a5, 17
    slli a4, a4, 15
    or a4, a4, t5
    slli a5, a5, 15
    j .l816_4
.l816_0:
    and t4, t5, t2
    and a6, a6, t6
    beq t4, t0, .l816_5
    sltu s1, t0, t4
    j .l816_6
.l816_5:
    snez s1, a6
.l816_6:
    lui a1, 524280
    beqz s1, .l816_7
.l816_8:
    li a0, 0
.l816_9:
    li a3, 0
    li a4, 0
    j .l816_10
.l816_7:
    or a4, a5, a4
    beqz a4, .l816_11
    lui a4, 524272
    xor a4, t4, a4
    or a4, a6, a4
    bnez a4, .l816_11
    li a0, 0
    li a3, 0
    j .l816_10
.l816_1:
    li a0, 0
    li a3, 0
    li a4, 0
    beqz t3, .l816_12
    or a1, a2, t0
    j .l816_10
.l816_11:
    and a4, a7, t2
    lui a6, 524272
    and a5, t1, t6
    beq a4, a6, .l816_13
    sltu a6, a6, a4
    bnez a6, .l816_8
    j .l816_14
.l816_2:
    li a0, 0
    li a3, 0
    li a4, 0
    mv a1, a2
    j .l816_10
.l816_3:
    slli a1, t5, 16
    srli a1, a1, 16
    or t0, a6, a5
    or t5, a1, a4
    or t0, t0, t5
    beqz t0, .l816_4
    or t0, a6, a1
    beqz t0, .l816_15
    li t0, 0
    li t5, 32
    li t6, 64
    li s1, 32
    mv s3, a6
    mv s2, a1
.l816_16:
    neg s6, s1
    sub s4, t5, s1
    srl s5, s2, s6
    bltz s4, .l816_17
    mv s6, s5
    j .l816_18
.l816_17:
    sub s7, t6, s1
    srl s6, s3, s6
    not s7, s7
    slli s8, s2, 1
    sll s7, s8, s7
    or s6, s6, s7
.l816_18:
    srai s4, s4, 31
    and s4, s4, s5
    or s4, s6, s4
    snez s4, s4
    addi s4, s4, -1
    and s4, s4, s1
    addi s6, s4, -32
    sll s5, s3, s4
    bltz s6, .l816_19
    mv s2, s5
    j .l816_20
.l816_19:
    sll s2, s2, s4
    not s7, s4
    srli s3, s3, 1
    srl s3, s3, s7
    or s2, s2, s3
.l816_20:
    srai s3, s6, 31
    and s3, s3, s5
    srli s1, s1, 1
    add t0, s4, t0
    bnez s1, .l816_16
    or t5, s3, s2
    seqz t5, t5
    add t0, t0, t5
    bnez t0, .l816_21
    j .l816_22
.l816_12:
    lui a1, 524280
    j .l816_10
.l816_13:
    snez a6, a5
    bnez a6, .l816_8
.l816_14:
    or a0, a3, a0
    beqz a0, .l816_23
    lui a0, 524272
    xor a0, a4, a0
    or a0, a5, a0
    beqz a0, .l816_9
.l816_23:
    and a0, t5, a7
    and a0, a0, t0
    lui a5, 524272
    beq a0, a5, .l816_8
    li a0, 0
    li a3, 0
    li a4, 0
    xor a1, t3, a5
    snez a1, a1
    addi a1, a1, -1
    and a1, a1, t0
    or a1, a2, a1
    j .l816_10
.l816_15:
    li t5, 32
    li t6, 64
    li s1, 32
    mv s3, a5
    mv s2, a4
.l816_24:
    neg s6, s1
    sub s4, t5, s1
    srl s5, s2, s6
    bltz s4, .l816_25
    mv s6, s5
    j .l816_26
.l816_25:
    sub s7, t6, s1
    srl s6, s3, s6
    not s7, s7
    slli s8, s2, 1
    sll s7, s8, s7
    or s6, s6, s7
.l816_26:
    srai s4, s4, 31
    and s4, s4, s5
    or s4, s6, s4
    snez s4, s4
    addi s4, s4, -1
    and s4, s4, s1
    addi s6, s4, -32
    sll s5, s3, s4
    bltz s6, .l816_27
    mv s2, s5
    j .l816_28
.l816_27:
    sll s2, s2, s4
    not s7, s4
    srli s3, s3, 1
    srl s3, s3, s7
    or s2, s2, s3
.l816_28:
    srai s3, s6, 31
    and s3, s3, s5
    srli s1, s1, 1
    add t0, s4, t0
    bnez s1, .l816_24
    or t5, s3, s2
    seqz t5, t5
    add t0, t0, t5
    addi t0, t0, 64
.l816_21:
    li t5, 64
    blt t0, t5, .l816_29
    addi t5, t0, -96
    sll a6, a5, t0
    bltz t5, .l816_30
    mv a1, a6
    j .l816_31
.l816_29:
    not t5, t0
    addi t6, t0, -32
    sll s2, a6, t0
    bltz t6, .l816_32
    mv a1, s2
    j .l816_33
.l816_30:
    not a1, t0
    srli a5, a5, 1
    srl a1, a5, a1
    sll a4, a4, t0
    or a1, a4, a1
.l816_31:
    li a5, 0
    li a4, 0
    srai t5, t5, 31
    and a6, t5, a6
    j .l816_22
.l816_32:
    srli a6, a6, 1
    srl a6, a6, t5
    sll a1, a1, t0
    or a1, a1, a6
.l816_33:
    srai s1, t6, 31
    neg a6, t0
    li s3, 32
    sub s3, s3, t0
    srl s4, a4, a6
    bltz s3, .l816_34
    mv a6, s4
    j .l816_35
.l816_34:
    li s5, 64
    sub s5, s5, t0
    srl a6, a5, a6
    not s5, s5
    slli s6, a4, 1
    sll s5, s6, s5
    or a6, a6, s5
.l816_35:
    and s2, s1, s2
    srai s3, s3, 31
    and s4, s3, s4
    sll s3, a5, t0
    bltz t6, .l816_36
    mv a4, s3
    j .l816_37
.l816_36:
    srli a5, a5, 1
    srl a5, a5, t5
    sll a4, a4, t0
    or a4, a4, a5
.l816_37:
    or a1, s4, a1
    or a6, a6, s2
    and a5, s1, s3
.l816_22:
    li t5, 16
    sub t0, t5, t0
.l816_4:
    srli t5, a7, 16
    and t5, t5, t4
    beqz t5, .l816_38
    slli t4, t1, 15
    srli t6, a0, 17
    or t4, t4, t6
    srli t1, t1, 17
    slli a7, a7, 15
    or a7, a7, t1
    seqz t1, t3
    add t1, t2, t1
    or a7, a7, t1
    or t1, t4, t3
    srli t2, a3, 17
    slli a0, a0, 15
    or a0, a0, t2
    slli a3, a3, 15
    j .l816_39
.l816_38:
    lui t2, 16
    li t3, -1
    addi t2, t2, -1
    and t1, t1, t3
    and a7, a7, t2
    or t2, t1, a3
    or t3, a7, a0
    or t2, t2, t3
    beqz t2, .l816_40
    or t2, t1, a7
    beqz t2, .l816_41
    li t2, 0
    li t3, 32
    li t4, 64
    li t5, 32
    mv s1, t1
    mv t6, a7
.l816_42:
    neg s4, t5
    sub s2, t3, t5
    srl s3, t6, s4
    bltz s2, .l816_43
    mv s4, s3
    j .l816_44
.l816_43:
    sub s5, t4, t5
    srl s4, s1, s4
    not s5, s5
    slli s6, t6, 1
    sll s5, s6, s5
    or s4, s4, s5
.l816_44:
    srai s2, s2, 31
    and s2, s2, s3
    or s2, s4, s2
    snez s2, s2
    addi s2, s2, -1
    and s2, s2, t5
    addi s4, s2, -32
    sll s3, s1, s2
    bltz s4, .l816_45
    mv t6, s3
    j .l816_46
.l816_45:
    sll t6, t6, s2
    not s5, s2
    srli s1, s1, 1
    srl s1, s1, s5
    or t6, t6, s1
.l816_46:
    srai s1, s4, 31
    and s1, s1, s3
    srli t5, t5, 1
    add t2, s2, t2
    bnez t5, .l816_42
    or t3, s1, t6
    seqz t3, t3
    add t2, t2, t3
    bnez t2, .l816_47
    j .l816_48
.l816_40:
    li t5, 0
    j .l816_39
.l816_41:
    li t3, 32
    li t4, 64
    li t5, 32
    mv s1, a3
    mv t6, a0
.l816_49:
    neg s4, t5
    sub s2, t3, t5
    srl s3, t6, s4
    bltz s2, .l816_50
    mv s4, s3
    j .l816_51
.l816_50:
    sub s5, t4, t5
    srl s4, s1, s4
    not s5, s5
    slli s6, t6, 1
    sll s5, s6, s5
    or s4, s4, s5
.l816_51:
    srai s2, s2, 31
    and s2, s2, s3
    or s2, s4, s2
    snez s2, s2
    addi s2, s2, -1
    and s2, s2, t5
    addi s4, s2, -32
    sll s3, s1, s2
    bltz s4, .l816_52
    mv t6, s3
    j .l816_53
.l816_52:
    sll t6, t6, s2
    not s5, s2
    srli s1, s1, 1
    srl s1, s1, s5
    or t6, t6, s1
.l816_53:
    srai s1, s4, 31
    and s1, s1, s3
    srli t5, t5, 1
    add t2, s2, t2
    bnez t5, .l816_49
    or t3, s1, t6
    seqz t3, t3
    add t2, t2, t3
    addi t2, t2, 64
.l816_47:
    li t3, 64
    blt t2, t3, .l816_54
    addi t3, t2, -96
    sll t1, a3, t2
    bltz t3, .l816_55
    mv a7, t1
    j .l816_56
.l816_54:
    not t3, t2
    addi t4, t2, -32
    sll t6, t1, t2
    bltz t4, .l816_57
    mv a7, t6
    j .l816_58
.l816_55:
    not a7, t2
    srli a3, a3, 1
    srl a3, a3, a7
    sll a0, a0, t2
    or a7, a0, a3
.l816_56:
    li a3, 0
    li a0, 0
    srai t3, t3, 31
    and t1, t3, t1
    j .l816_48
.l816_57:
    srli t1, t1, 1
    srl t1, t1, t3
    sll a7, a7, t2
    or a7, a7, t1
.l816_58:
    srai t5, t4, 31
    neg t1, t2
    li s1, 32
    sub s1, s1, t2
    srl s2, a0, t1
    bltz s1, .l816_59
    mv t1, s2
    j .l816_60
.l816_59:
    li s3, 64
    sub s3, s3, t2
    srl t1, a3, t1
    not s3, s3
    slli s4, a0, 1
    sll s3, s4, s3
    or t1, t1, s3
.l816_60:
    and t6, t5, t6
    srai s1, s1, 31
    and s2, s1, s2
    sll s1, a3, t2
    bltz t4, .l816_61
    mv a0, s1
    j .l816_62
.l816_61:
    srli a3, a3, 1
    srl a3, a3, t3
    sll a0, a0, t2
    or a0, a0, a3
.l816_62:
    or a7, s2, a7
    or t1, t1, t6
    and a3, t5, s1
.l816_48:
    li t3, 16
    sub t5, t3, t2
.l816_39:
    srli t2, a6, 1
    slli t3, a1, 31
    or t3, t2, t3
    srli t4, a1, 1
    slli t2, a6, 31
    srli t6, a4, 1
    or t2, t2, t6
    srli t6, a5, 1
    slli a4, a4, 31
    or t6, a4, t6
    andi s1, a5, 1
    srli a4, t1, 1
    slli a5, a7, 31
    or a4, a4, a5
    srli a5, a7, 1
    slli t1, t1, 31
    srli a7, a0, 1
    or a7, t1, a7
    srli t1, a3, 1
    slli a0, a0, 31
    or t1, a0, t1
    andi s2, a3, 1
    xor s3, t3, a4
    xor s5, t4, a5
    beq t4, a5, .l816_63
    sltu a3, t4, a5
    j .l816_64
.l816_63:
    sltu a3, t3, a4
.l816_64:
    lui s4, 4
    or a0, t6, s1
    or t1, t1, s2
    or s1, s3, s5
    beq t2, a7, .l816_65
    sltu t6, t2, a7
    j .l816_66
.l816_65:
    sltu t6, a0, t1
.l816_66:
    addi s4, s4, -2
    sub t0, t0, t5
    beqz s1, .l816_67
    mv t6, a3
.l816_67:
    add a3, t0, s4
    bnez t6, .l816_68
    addi a3, a3, 1
    j .l816_69
.l816_68:
    andi a6, a6, -2
    srli t0, t2, 31
    or t3, t0, a6
    srli a6, a0, 31
    slli t2, t2, 1
    or t2, t2, a6
    slli a0, a0, 1
    mv t4, a1
.l816_69:
    li a6, 0
    li a1, 0
    li t0, 0
    li t5, 0
    li t6, 1
    li s3, 128
    li s1, 64
    li s2, 12
.l816_70:
    mv s4, s3
    beq t4, a5, .l816_71
    sltu s3, t4, a5
    bne t2, a7, .l816_72
.l816_73:
    sltu s5, a0, t1
    j .l816_74
.l816_71:
    sltu s3, t3, a4
    beq t2, a7, .l816_73
.l816_72:
    sltu s5, t2, a7
.l816_74:
    xor s6, t3, a4
    xor s7, t4, a5
    or s6, s6, s7
    beqz s6, .l816_75
    mv s5, s3
.l816_75:
    addi s3, s4, -1
    bnez s5, .l816_76
    sltu s5, a0, t1
    mv s6, s5
    beq t2, a7, .l816_77
    sltu s6, t2, a7
.l816_77:
    sltu s7, t3, a4
    sub t4, t4, a5
    sub t4, t4, s7
    sub t3, t3, a4
    sltu s7, t3, s6
    sub t4, t4, s7
    sub t3, t3, s6
    sub t2, t2, a7
    sub t2, t2, s5
    sub a0, a0, t1
    bltu s3, s1, .l816_78
    addi s5, s4, -65
    addi s4, s4, -97
    sll s6, t6, s4
    slti s7, s4, 0
    addi s7, s7, -1
    and s6, s7, s6
    sll s5, t6, s5
    srai s4, s4, 31
    and s4, s4, s5
    or t0, s4, t0
    or t5, s6, t5
    j .l816_76
.l816_78:
    sll s4, t6, s3
    addi s5, s3, -32
    slti s6, s5, 0
    addi s6, s6, -1
    and s6, s6, s4
    srai s5, s5, 31
    and s4, s5, s4
    or a6, s4, a6
    or a1, s6, a1
.l816_76:
    srli s4, t3, 31
    slli t4, t4, 1
    or t4, t4, s4
    slli t3, t3, 1
    srli s4, t2, 31
    or t3, t3, s4
    srli s4, a0, 31
    slli t2, t2, 1
    or t2, t2, s4
    slli a0, a0, 1
    bltu s2, s3, .l816_70
    or a0, a0, t3
    or a4, t2, t4
    or a0, a0, a4
    snez a0, a0
    or a0, a6, a0
    sw t0, 24(sp)
    sw t5, 28(sp)
    sw a1, 36(sp)
    sw a0, 32(sp)
    mv a0, sp
    addi a4, sp, 24
    li a1, 0
    call __lasm_quad_pack
    lw a1, 12(sp)
    lw a4, 8(sp)
    lw a3, 4(sp)
    lw a0, 0(sp)
.l816_10:
    sw a0, 0(s0)
    sw a3, 4(s0)
    sw a4, 8(s0)
    sw a1, 12(s0)
    lw ra, 76(sp)
    lw s0, 72(sp)
    lw s1, 68(sp)
    lw s2, 64(sp)
    lw s3, 60(sp)
    lw s4, 56(sp)
    lw s5, 52(sp)
    lw s6, 48(sp)
    lw s7, 44(sp)
    lw s8, 40(sp)
    addi sp, sp, 80
    ret

__negtf2:
    lw a2, 0(a1)
    lw a3, 12(a1)
    lw a4, 4(a1)
    lw a1, 8(a1)
    lui a5, 524288
    xor a3, a3, a5
    sw a3, 12(a0)
    sw a1, 8(a0)
    sw a4, 4(a0)
    sw a2, 0(a0)
    ret

__eqtf2:
    mv a2, a0
    lw a3, 12(a0)
    lw a4, 8(a0)
    slli t1, a3, 1
    srli t2, t1, 1
    lui a0, 524272
    beq t2, a0, .l818_0
    sltu a5, a0, t2
    j .l818_1
.l818_0:
    snez a5, a4
.l818_1:
    li a0, 1
    bnez a5, .l818_2
    lw a5, 4(a2)
    lw a2, 0(a2)
    lw a7, 12(a1)
    lw t0, 8(a1)
    lw a6, 4(a1)
    lw a1, 0(a1)
    or t3, a2, a5
    beqz t3, .l818_3
    lui t3, 524272
    xor t2, t2, t3
    or t2, a4, t2
    bnez t2, .l818_3
.l818_2:
    ret
.l818_3:
    lui t2, 524288
    li t3, -1
    addi t2, t2, -1
    and t2, a7, t2
    lui t4, 524272
    and t3, t0, t3
    beq t2, t4, .l818_4
    sltu t4, t4, t2
    bnez t4, .l818_2
    j .l818_5
.l818_4:
    snez t4, t3
    bnez t4, .l818_2
.l818_5:
    or t4, a1, a6
    beqz t4, .l818_6
    lui t4, 524272
    xor t2, t2, t4
    or t2, t3, t2
    beqz t2, .l818_2
.l818_6:
    srli t2, a4, 31
    or t1, t1, t2
    slli t2, a4, 1
    or t2, t2, a2
    or t1, t1, a5
    or t1, t2, t1
    bnez t1, .l818_7
    srli t1, t0, 31
    slli t2, a7, 1
    or t1, t2, t1
    slli t2, t0, 1
    or t2, t2, a1
    or t1, t1, a6
    or t1, t2, t1
    beqz t1, .l818_8
.l818_7:
    srli t1, a3, 31
    srli t2, a7, 31
    bne t1, t2, .l818_2
    xor a0, a4, t0
    xor a3, a3, a7
    or a0, a0, a3
    xor a1, a2, a1
    xor a2, a5, a6
    or a1, a1, a2
    or a0, a0, a1
    snez a0, a0
    ret
.l818_8:
    li a0, 0
    ret

__netf2:
    mv a2, a0
    lw a3, 12(a0)
    lw a4, 8(a0)
    slli t1, a3, 1
    srli t2, t1, 1
    lui a0, 524272
    beq t2, a0, .l819_0
    sltu a5, a0, t2
    j .l819_1
.l819_0:
    snez a5, a4
.l819_1:
    li a0, 1
    bnez a5, .l819_2
    lw a5, 4(a2)
    lw a2, 0(a2)
    lw a7, 12(a1)
    lw t0, 8(a1)
    lw a6, 4(a1)
    lw a1, 0(a1)
    or t3, a2, a5
    beqz t3, .l819_3
    lui t3, 524272
    xor t2, t2, t3
    or t2, a4, t2
    bnez t2, .l819_3
.l819_2:
    ret
.l819_3:
    lui t2, 524288
    li t3, -1
    addi t2, t2, -1
    and t2, a7, t2
    lui t4, 524272
    and t3, t0, t3
    beq t2, t4, .l819_4
    sltu t4, t4, t2
    bnez t4, .l819_2
    j .l819_5
.l819_4:
    snez t4, t3
    bnez t4, .l819_2
.l819_5:
    or t4, a1, a6
    beqz t4, .l819_6
    lui t4, 524272
    xor t2, t2, t4
    or t2, t3, t2
    beqz t2, .l819_2
.l819_6:
    srli t2, a4, 31
    or t1, t1, t2
    slli t2, a4, 1
    or t2, t2, a2
    or t1, t1, a5
    or t1, t2, t1
    bnez t1, .l819_7
    srli t1, t0, 31
    slli t2, a7, 1
    or t1, t2, t1
    slli t2, t0, 1
    or t2, t2, a1
    or t1, t1, a6
    or t1, t2, t1
    beqz t1, .l819_8
.l819_7:
    srli t1, a3, 31
    srli t2, a7, 31
    bne t1, t2, .l819_2
    xor a0, a4, t0
    xor a3, a3, a7
    or a0, a0, a3
    xor a1, a2, a1
    xor a2, a5, a6
    or a1, a1, a2
    or a0, a0, a1
    snez a0, a0
    ret
.l819_8:
    li a0, 0
    ret

__lttf2:
    mv a2, a0
    lw a3, 12(a0)
    lw a4, 8(a0)
    slli t1, a3, 1
    srli t2, t1, 1
    lui a0, 524272
    beq t2, a0, .l820_0
    sltu a5, a0, t2
    j .l820_1
.l820_0:
    snez a5, a4
.l820_1:
    li a0, 2
    bnez a5, .l820_2
    lw a6, 12(a1)
    lw a5, 4(a2)
    lw a2, 0(a2)
    lw t0, 8(a1)
    lw a7, 4(a1)
    lw a1, 0(a1)
    or t3, a2, a5
    beqz t3, .l820_3
    lui t3, 524272
    xor t2, t2, t3
    or t2, a4, t2
    bnez t2, .l820_3
.l820_2:
    ret
.l820_3:
    lui t2, 524288
    li t3, -1
    addi t2, t2, -1
    and t2, a6, t2
    lui t4, 524272
    and t3, t0, t3
    beq t2, t4, .l820_4
    sltu t4, t4, t2
    bnez t4, .l820_2
    j .l820_5
.l820_4:
    snez t4, t3
    bnez t4, .l820_2
.l820_5:
    or t4, a1, a7
    beqz t4, .l820_6
    lui t4, 524272
    xor t2, t2, t4
    or t2, t3, t2
    beqz t2, .l820_2
.l820_6:
    srli a0, a4, 31
    or a0, t1, a0
    slli t1, a4, 1
    or t1, t1, a2
    or a0, a0, a5
    or a0, t1, a0
    bnez a0, .l820_7
    srli a0, t0, 31
    slli t1, a6, 1
    or a0, t1, a0
    slli t1, t0, 1
    or t1, t1, a1
    or a0, a0, a7
    or a0, t1, a0
    beqz a0, .l820_2
.l820_7:
    srli a0, a3, 31
    srli t1, a6, 31
    bne a0, t1, .l820_8
    xor t1, a4, t0
    xor t2, a3, a6
    or t1, t1, t2
    bnez t1, .l820_9
    xor a3, a2, a1
    xor a4, a5, a7
    or a3, a3, a4
    bnez a3, .l820_10
    li a0, 0
    ret
.l820_8:
    srai a3, a3, 31
    ori a0, a3, 1
    ret
.l820_9:
    beq a3, a6, .l820_11
    sltu a1, a3, a6
    j .l820_12
.l820_10:
    beq a5, a7, .l820_13
    sltu a1, a5, a7
    j .l820_12
.l820_11:
    sltu a1, a4, t0
    j .l820_12
.l820_13:
    sltu a1, a2, a1
.l820_12:
    xor a0, a1, a0
    seqz a0, a0
    addi a0, a0, -1
    ori a0, a0, 1
    ret

__letf2:
    mv a2, a0
    lw a3, 12(a0)
    lw a4, 8(a0)
    slli t1, a3, 1
    srli t2, t1, 1
    lui a0, 524272
    beq t2, a0, .l821_0
    sltu a5, a0, t2
    j .l821_1
.l821_0:
    snez a5, a4
.l821_1:
    li a0, 2
    bnez a5, .l821_2
    lw a6, 12(a1)
    lw a5, 4(a2)
    lw a2, 0(a2)
    lw t0, 8(a1)
    lw a7, 4(a1)
    lw a1, 0(a1)
    or t3, a2, a5
    beqz t3, .l821_3
    lui t3, 524272
    xor t2, t2, t3
    or t2, a4, t2
    bnez t2, .l821_3
.l821_2:
    ret
.l821_3:
    lui t2, 524288
    li t3, -1
    addi t2, t2, -1
    and t2, a6, t2
    lui t4, 524272
    and t3, t0, t3
    beq t2, t4, .l821_4
    sltu t4, t4, t2
    bnez t4, .l821_2
    j .l821_5
.l821_4:
    snez t4, t3
    bnez t4, .l821_2
.l821_5:
    or t4, a1, a7
    beqz t4, .l821_6
    lui t4, 524272
    xor t2, t2, t4
    or t2, t3, t2
    beqz t2, .l821_2
.l821_6:
    srli a0, a4, 31
    or a0, t1, a0
    slli t1, a4, 1
    or t1, t1, a2
    or a0, a0, a5
    or a0, t1, a0
    bnez a0, .l821_7
    srli a0, t0, 31
    slli t1, a6, 1
    or a0, t1, a0
    slli t1, t0, 1
    or t1, t1, a1
    or a0, a0, a7
    or a0, t1, a0
    beqz a0, .l821_2
.l821_7:
    srli a0, a3, 31
    srli t1, a6, 31
    bne a0, t1, .l821_8
    xor t1, a4, t0
    xor t2, a3, a6
    or t1, t1, t2
    bnez t1, .l821_9
    xor a3, a2, a1
    xor a4, a5, a7
    or a3, a3, a4
    bnez a3, .l821_10
    li a0, 0
    ret
.l821_8:
    srai a3, a3, 31
    ori a0, a3, 1
    ret
.l821_9:
    beq a3, a6, .l821_11
    sltu a1, a3, a6
    j .l821_12
.l821_10:
    beq a5, a7, .l821_13
    sltu a1, a5, a7
    j .l821_12
.l821_11:
    sltu a1, a4, t0
    j .l821_12
.l821_13:
    sltu a1, a2, a1
.l821_12:
    xor a0, a1, a0
    seqz a0, a0
    addi a0, a0, -1
    ori a0, a0, 1
    ret

__gttf2:
    mv a2, a0
    lw a3, 12(a0)
    lw a4, 8(a0)
    slli t1, a3, 1
    srli t3, t1, 1
    lui a0, 524272
    li t2, -1
    beq t3, a0, .l822_0
    sltu a5, a0, t3
    j .l822_1
.l822_0:
    snez a5, a4
.l822_1:
    li a0, -1
    bnez a5, .l822_2
    lw a6, 12(a1)
    lw a5, 4(a2)
    lw a2, 0(a2)
    lw t0, 8(a1)
    lw a7, 4(a1)
    lw a1, 0(a1)
    or t4, a2, a5
    li a0, -1
    beqz t4, .l822_3
    lui t4, 524272
    xor t3, t3, t4
    or t3, a4, t3
    bnez t3, .l822_3
.l822_2:
    ret
.l822_3:
    lui t3, 524288
    addi t3, t3, -1
    and t3, a6, t3
    lui t4, 524272
    and t2, t0, t2
    beq t3, t4, .l822_4
    sltu t4, t4, t3
    bnez t4, .l822_2
    j .l822_5
.l822_4:
    snez t4, t2
    bnez t4, .l822_2
.l822_5:
    or t4, a1, a7
    beqz t4, .l822_6
    lui t4, 524272
    xor t3, t3, t4
    or t2, t2, t3
    beqz t2, .l822_2
.l822_6:
    srli a0, a4, 31
    or a0, t1, a0
    slli t1, a4, 1
    or t1, t1, a2
    or a0, a0, a5
    or a0, t1, a0
    bnez a0, .l822_7
    srli a0, t0, 31
    slli t1, a6, 1
    or a0, t1, a0
    slli t1, t0, 1
    or t1, t1, a1
    or a0, a0, a7
    or a0, t1, a0
    beqz a0, .l822_2
.l822_7:
    srli a0, a3, 31
    srli t1, a6, 31
    bne a0, t1, .l822_8
    xor t1, a4, t0
    xor t2, a3, a6
    or t1, t1, t2
    bnez t1, .l822_9
    xor a3, a2, a1
    xor a4, a5, a7
    or a3, a3, a4
    bnez a3, .l822_10
    li a0, 0
    ret
.l822_8:
    srai a3, a3, 31
    ori a0, a3, 1
    ret
.l822_9:
    beq a3, a6, .l822_11
    sltu a1, a3, a6
    j .l822_12
.l822_10:
    beq a5, a7, .l822_13
    sltu a1, a5, a7
    j .l822_12
.l822_11:
    sltu a1, a4, t0
    j .l822_12
.l822_13:
    sltu a1, a2, a1
.l822_12:
    xor a0, a1, a0
    seqz a0, a0
    addi a0, a0, -1
    ori a0, a0, 1
    ret

__getf2:
    mv a2, a0
    lw a3, 12(a0)
    lw a4, 8(a0)
    slli t1, a3, 1
    srli t3, t1, 1
    lui a0, 524272
    li t2, -1
    beq t3, a0, .l823_0
    sltu a5, a0, t3
    j .l823_1
.l823_0:
    snez a5, a4
.l823_1:
    li a0, -1
    bnez a5, .l823_2
    lw a6, 12(a1)
    lw a5, 4(a2)
    lw a2, 0(a2)
    lw t0, 8(a1)
    lw a7, 4(a1)
    lw a1, 0(a1)
    or t4, a2, a5
    li a0, -1
    beqz t4, .l823_3
    lui t4, 524272
    xor t3, t3, t4
    or t3, a4, t3
    bnez t3, .l823_3
.l823_2:
    ret
.l823_3:
    lui t3, 524288
    addi t3, t3, -1
    and t3, a6, t3
    lui t4, 524272
    and t2, t0, t2
    beq t3, t4, .l823_4
    sltu t4, t4, t3
    bnez t4, .l823_2
    j .l823_5
.l823_4:
    snez t4, t2
    bnez t4, .l823_2
.l823_5:
    or t4, a1, a7
    beqz t4, .l823_6
    lui t4, 524272
    xor t3, t3, t4
    or t2, t2, t3
    beqz t2, .l823_2
.l823_6:
    srli a0, a4, 31
    or a0, t1, a0
    slli t1, a4, 1
    or t1, t1, a2
    or a0, a0, a5
    or a0, t1, a0
    bnez a0, .l823_7
    srli a0, t0, 31
    slli t1, a6, 1
    or a0, t1, a0
    slli t1, t0, 1
    or t1, t1, a1
    or a0, a0, a7
    or a0, t1, a0
    beqz a0, .l823_2
.l823_7:
    srli a0, a3, 31
    srli t1, a6, 31
    bne a0, t1, .l823_8
    xor t1, a4, t0
    xor t2, a3, a6
    or t1, t1, t2
    bnez t1, .l823_9
    xor a3, a2, a1
    xor a4, a5, a7
    or a3, a3, a4
    bnez a3, .l823_10
    li a0, 0
    ret
.l823_8:
    srai a3, a3, 31
    ori a0, a3, 1
    ret
.l823_9:
    beq a3, a6, .l823_11
    sltu a1, a3, a6
    j .l823_12
.l823_10:
    beq a5, a7, .l823_13
    sltu a1, a5, a7
    j .l823_12
.l823_11:
    sltu a1, a4, t0
    j .l823_12
.l823_13:
    sltu a1, a2, a1
.l823_12:
    xor a0, a1, a0
    seqz a0, a0
    addi a0, a0, -1
    ori a0, a0, 1
    ret

__unordtf2:
    lw a2, 12(a0)
    lw a5, 8(a0)
    slli a2, a2, 1
    srli t0, a2, 1
    lui a2, 524272
    lui a7, 524288
    beq t0, a2, .l824_0
    sltu t1, a2, t0
    j .l824_1
.l824_0:
    snez t1, a5
.l824_1:
    lw a6, 12(a1)
    lw a3, 8(a1)
    li a4, -1
    addi a7, a7, -1
    li a2, 1
    bnez t1, .l824_2
    lui a2, 524272
    xor a2, t0, a2
    or a2, a5, a2
    bnez a2, .l824_3
    lw a2, 4(a0)
    lw a0, 0(a0)
    or a0, a0, a2
    snez a2, a0
    j .l824_2
.l824_3:
    li a2, 0
.l824_2:
    and a0, a6, a7
    lui a5, 524272
    and a3, a3, a4
    beq a0, a5, .l824_4
    sltu a5, a5, a0
    j .l824_5
.l824_4:
    snez a5, a3
.l824_5:
    li a4, 1
    bnez a5, .l824_6
    lui a4, 524272
    xor a0, a0, a4
    or a0, a3, a0
    bnez a0, .l824_7
    lw a0, 4(a1)
    lw a1, 0(a1)
    or a0, a1, a0
    snez a4, a0
    j .l824_6
.l824_7:
    li a4, 0
.l824_6:
    or a0, a4, a2
    ret

__extenddftf2:
    addi sp, sp, -48
    sw ra, 44(sp)
    sw s0, 40(sp)
    mv s0, a0
    fmv.x.w a0, fa0
    fmvh.x.d a5, fa0
    lui a2, 524288
    and a2, a5, a2
    slli a1, a5, 12
    slli a4, a5, 1
    srli a4, a4, 21
    srli a1, a1, 12
    beqz a4, .l825_0
    li a3, 2047
    bne a4, a3, .l825_1
    li a3, 0
    srli a4, a0, 4
    slli a6, a5, 28
    or a4, a4, a6
    srli a5, a5, 4
    or a1, a0, a1
    snez a1, a1
    slli a1, a1, 15
    or a2, a5, a2
    lui a5, 524272
    or a2, a2, a5
    or a2, a2, a1
    j .l825_2
.l825_0:
    or a3, a0, a1
    beqz a3, .l825_3
    li a3, 0
    li a4, 32
    li a5, 64
    li a6, 32
    mv t0, a0
    mv a7, a1
.l825_4:
    neg t3, a6
    sub t1, a4, a6
    srl t2, a7, t3
    bltz t1, .l825_5
    mv t3, t2
    j .l825_6
.l825_5:
    sub t4, a5, a6
    srl t3, t0, t3
    not t4, t4
    slli t5, a7, 1
    sll t4, t5, t4
    or t3, t3, t4
.l825_6:
    srai t1, t1, 31
    and t1, t1, t2
    or t1, t3, t1
    snez t1, t1
    addi t1, t1, -1
    and t1, t1, a6
    addi t3, t1, -32
    sll t2, t0, t1
    bltz t3, .l825_7
    mv a7, t2
    j .l825_8
.l825_7:
    sll a7, a7, t1
    not t4, t1
    srli t0, t0, 1
    srl t0, t0, t4
    or a7, a7, t0
.l825_8:
    srai t0, t3, 31
    and t0, t0, t2
    srli a6, a6, 1
    add a3, t1, a3
    bnez a6, .l825_4
    or a4, t0, a7
    seqz a4, a4
    add a4, a3, a4
    li a3, 15
    slli a3, a3, 10
    sub a3, a3, a4
    addi a3, a3, 12
    beqz a4, .l825_9
    li a5, 64
    bltu a4, a5, .l825_10
    sw zero, 28(sp)
    sw zero, 24(sp)
    j .l825_11
.l825_1:
    li a3, 0
    li a5, 15
    slli a5, a5, 10
    add a4, a4, a5
    slli a5, a4, 16
    srli a4, a0, 4
    slli a6, a1, 28
    or a4, a4, a6
    srli a1, a1, 4
    or a1, a1, a2
    or a2, a5, a1
.l825_2:
    slli a0, a0, 28
    j .l825_12
.l825_3:
    li a0, 0
    li a4, 0
    j .l825_12
.l825_9:
    sw a0, 24(sp)
    sw a1, 28(sp)
    j .l825_11
.l825_10:
    addi a6, a4, -32
    sll a5, a0, a4
    bltz a6, .l825_13
    mv a0, a5
    j .l825_14
.l825_13:
    not a7, a4
    srli a0, a0, 1
    srl a0, a0, a7
    sll a1, a1, a4
    or a0, a1, a0
.l825_14:
    srai a1, a6, 31
    and a1, a1, a5
    sw a1, 24(sp)
    sw a0, 28(sp)
.l825_11:
    sw zero, 36(sp)
    sw zero, 32(sp)
    mv a0, sp
    addi a4, sp, 24
    li a1, 0
    call __lasm_quad_pack
    lw a2, 12(sp)
    lw a4, 8(sp)
    lw a0, 4(sp)
    lw a3, 0(sp)
.l825_12:
    sw a3, 0(s0)
    sw a0, 4(s0)
    sw a4, 8(s0)
    sw a2, 12(s0)
    lw ra, 44(sp)
    lw s0, 40(sp)
    addi sp, sp, 48
    ret

__extenddftf2.ilp32:
    addi sp, sp, -48
    sw ra, 44(sp)
    sw s0, 40(sp)
    mv a3, a2
    mv s0, a0
    lui a2, 524288
    and a2, a3, a2
    slli a0, a3, 12
    slli a5, a3, 1
    srli a5, a5, 21
    srli a0, a0, 12
    beqz a5, .l826_0
    li a4, 2047
    bne a5, a4, .l826_1
    li a4, 0
    srli a5, a1, 4
    slli a6, a3, 28
    or a5, a5, a6
    srli a3, a3, 4
    or a0, a1, a0
    snez a0, a0
    slli a0, a0, 15
    or a2, a3, a2
    lui a3, 524272
    or a2, a2, a3
    or a2, a2, a0
    j .l826_2
.l826_0:
    or a3, a1, a0
    beqz a3, .l826_3
    li a3, 0
    li a4, 32
    li a5, 64
    li a6, 32
    mv t0, a1
    mv a7, a0
.l826_4:
    neg t3, a6
    sub t1, a4, a6
    srl t2, a7, t3
    bltz t1, .l826_5
    mv t3, t2
    j .l826_6
.l826_5:
    sub t4, a5, a6
    srl t3, t0, t3
    not t4, t4
    slli t5, a7, 1
    sll t4, t5, t4
    or t3, t3, t4
.l826_6:
    srai t1, t1, 31
    and t1, t1, t2
    or t1, t3, t1
    snez t1, t1
    addi t1, t1, -1
    and t1, t1, a6
    addi t3, t1, -32
    sll t2, t0, t1
    bltz t3, .l826_7
    mv a7, t2
    j .l826_8
.l826_7:
    sll a7, a7, t1
    not t4, t1
    srli t0, t0, 1
    srl t0, t0, t4
    or a7, a7, t0
.l826_8:
    srai t0, t3, 31
    and t0, t0, t2
    srli a6, a6, 1
    add a3, t1, a3
    bnez a6, .l826_4
    or a4, t0, a7
    seqz a4, a4
    add a4, a3, a4
    li a3, 15
    slli a3, a3, 10
    sub a3, a3, a4
    addi a3, a3, 12
    beqz a4, .l826_9
    li a5, 64
    bltu a4, a5, .l826_10
    sw zero, 28(sp)
    sw zero, 24(sp)
    j .l826_11
.l826_1:
    li a4, 0
    li a3, 15
    slli a3, a3, 10
    add a3, a5, a3
    slli a3, a3, 16
    srli a5, a1, 4
    slli a6, a0, 28
    or a5, a5, a6
    srli a0, a0, 4
    or a0, a0, a2
    or a2, a3, a0
.l826_2:
    slli a1, a1, 28
    j .l826_12
.l826_3:
    li a4, 0
    li a1, 0
    li a5, 0
    j .l826_12
.l826_10:
    addi a6, a4, -32
    sll a5, a1, a4
    bltz a6, .l826_13
    mv a0, a5
    j .l826_14
.l826_13:
    not a7, a4
    srli a1, a1, 1
    srl a1, a1, a7
    sll a0, a0, a4
    or a0, a0, a1
.l826_14:
    srai a1, a6, 31
    and a1, a1, a5
.l826_9:
    sw a1, 24(sp)
    sw a0, 28(sp)
.l826_11:
    sw zero, 36(sp)
    sw zero, 32(sp)
    mv a0, sp
    addi a4, sp, 24
    li a1, 0
    call __lasm_quad_pack
    lw a2, 12(sp)
    lw a5, 8(sp)
    lw a1, 4(sp)
    lw a4, 0(sp)
.l826_12:
    sw a4, 0(s0)
    sw a1, 4(s0)
    sw a5, 8(s0)
    sw a2, 12(s0)
    lw ra, 44(sp)
    lw s0, 40(sp)
    addi sp, sp, 48
    ret

__extendsftf2:
    addi sp, sp, -48
    sw ra, 44(sp)
    sw s0, 40(sp)
    mv s0, a0
    fmv.x.w a0, fa0
    lui a2, 524288
    and a2, a0, a2
    slli a1, a0, 9
    srli a0, a0, 23
    andi a4, a0, 255
    srli a0, a1, 9
    beqz a4, .l827_0
    li a1, 255
    bne a4, a1, .l827_1
    srli a5, a0, 7
    lui a6, 524272
    beqz a0, .l827_2
    lui a6, 524280
.l827_2:
    li a1, 0
    li a3, 0
    slli a4, a0, 25
    or a2, a6, a2
    or a2, a2, a5
    j .l827_3
.l827_0:
    li a1, 0
    beqz a0, .l827_4
    li a7, 0
    li a3, 32
    li a4, 64
    li a5, 32
    mv a6, a0
.l827_5:
    neg t2, a5
    sub t0, a3, a5
    srl t1, a6, t2
    bltz t0, .l827_6
    mv t2, t1
    j .l827_7
.l827_6:
    sub t3, a4, a5
    srl t2, a7, t2
    not t3, t3
    slli t4, a6, 1
    sll t3, t4, t3
    or t2, t2, t3
.l827_7:
    srai t0, t0, 31
    and t0, t0, t1
    or t0, t2, t0
    snez t0, t0
    addi t0, t0, -1
    and t0, t0, a5
    addi t2, t0, -32
    sll t1, a7, t0
    bltz t2, .l827_8
    mv a6, t1
    j .l827_9
.l827_8:
    sll a6, a6, t0
    not t3, t0
    srli a7, a7, 1
    srl a7, a7, t3
    or a6, a6, a7
.l827_9:
    srai a7, t2, 31
    and a7, a7, t1
    srli a5, a5, 1
    add a1, t0, a1
    bnez a5, .l827_5
    or a3, a7, a6
    seqz a3, a3
    add a1, a1, a3
    lui a3, 4
    addi a3, a3, -128
    sub a3, a3, a1
    addi a3, a3, 9
    beqz a1, .l827_10
    li a4, 64
    bltu a1, a4, .l827_11
    sw zero, 28(sp)
    sw zero, 24(sp)
    j .l827_12
.l827_1:
    li a1, 0
    li a3, 0
    lui a5, 4
    addi a5, a5, -128
    add a4, a4, a5
    slli a5, a4, 16
    slli a4, a0, 25
    srli a0, a0, 7
    or a0, a0, a2
    or a2, a5, a0
    j .l827_3
.l827_4:
    li a3, 0
    li a4, 0
    j .l827_3
.l827_11:
    sll a0, a0, a1
    addi a1, a1, -32
    srai a1, a1, 31
    and a0, a1, a0
.l827_10:
    sw zero, 24(sp)
    sw a0, 28(sp)
.l827_12:
    sw zero, 36(sp)
    sw zero, 32(sp)
    mv a0, sp
    addi a4, sp, 24
    li a1, 0
    call __lasm_quad_pack
    lw a2, 12(sp)
    lw a4, 8(sp)
    lw a3, 4(sp)
    lw a1, 0(sp)
.l827_3:
    sw a1, 0(s0)
    sw a3, 4(s0)
    sw a4, 8(s0)
    sw a2, 12(s0)
    lw ra, 44(sp)
    lw s0, 40(sp)
    addi sp, sp, 48
    ret

__extendsftf2.ilp32:
    addi sp, sp, -48
    sw ra, 44(sp)
    sw s0, 40(sp)
    mv s0, a0
    lui a2, 524288
    and a2, a1, a2
    slli a0, a1, 9
    srli a1, a1, 23
    andi a4, a1, 255
    srli a0, a0, 9
    beqz a4, .l828_0
    li a1, 255
    bne a4, a1, .l828_1
    srli a5, a0, 7
    lui a6, 524272
    beqz a0, .l828_2
    lui a6, 524280
.l828_2:
    li a1, 0
    li a3, 0
    slli a4, a0, 25
    or a2, a6, a2
    or a2, a2, a5
    j .l828_3
.l828_0:
    li a1, 0
    beqz a0, .l828_4
    li a7, 0
    li a3, 32
    li a4, 64
    li a5, 32
    mv a6, a0
.l828_5:
    neg t2, a5
    sub t0, a3, a5
    srl t1, a6, t2
    bltz t0, .l828_6
    mv t2, t1
    j .l828_7
.l828_6:
    sub t3, a4, a5
    srl t2, a7, t2
    not t3, t3
    slli t4, a6, 1
    sll t3, t4, t3
    or t2, t2, t3
.l828_7:
    srai t0, t0, 31
    and t0, t0, t1
    or t0, t2, t0
    snez t0, t0
    addi t0, t0, -1
    and t0, t0, a5
    addi t2, t0, -32
    sll t1, a7, t0
    bltz t2, .l828_8
    mv a6, t1
    j .l828_9
.l828_8:
    sll a6, a6, t0
    not t3, t0
    srli a7, a7, 1
    srl a7, a7, t3
    or a6, a6, a7
.l828_9:
    srai a7, t2, 31
    and a7, a7, t1
    srli a5, a5, 1
    add a1, t0, a1
    bnez a5, .l828_5
    or a3, a7, a6
    seqz a3, a3
    add a1, a1, a3
    lui a3, 4
    addi a3, a3, -128
    sub a3, a3, a1
    addi a3, a3, 9
    beqz a1, .l828_10
    li a4, 64
    bltu a1, a4, .l828_11
    sw zero, 28(sp)
    sw zero, 24(sp)
    j .l828_12
.l828_1:
    li a1, 0
    li a3, 0
    lui a5, 4
    addi a5, a5, -128
    add a4, a4, a5
    slli a5, a4, 16
    slli a4, a0, 25
    srli a0, a0, 7
    or a0, a0, a2
    or a2, a5, a0
    j .l828_3
.l828_4:
    li a3, 0
    li a4, 0
    j .l828_3
.l828_11:
    sll a0, a0, a1
    addi a1, a1, -32
    srai a1, a1, 31
    and a0, a1, a0
.l828_10:
    sw zero, 24(sp)
    sw a0, 28(sp)
.l828_12:
    sw zero, 36(sp)
    sw zero, 32(sp)
    mv a0, sp
    addi a4, sp, 24
    li a1, 0
    call __lasm_quad_pack
    lw a2, 12(sp)
    lw a4, 8(sp)
    lw a3, 4(sp)
    lw a1, 0(sp)
.l828_3:
    sw a1, 0(s0)
    sw a3, 4(s0)
    sw a4, 8(s0)
    sw a2, 12(s0)
    lw ra, 44(sp)
    lw s0, 40(sp)
    addi sp, sp, 48
    ret

__trunctfdf2:
    lw a1, 12(a0)
    lw a6, 8(a0)
    lui a2, 524288
    addi a3, a2, -1
    and a3, a1, a3
    lui a4, 524272
    beq a3, a4, .l829_0
    sltu a5, a4, a3
    j .l829_1
.l829_0:
    snez a5, a6
.l829_1:
    lw a4, 4(a0)
    bnez a5, .l829_2
    lw a5, 0(a0)
    or t0, a5, a4
    beqz t0, .l829_3
    lui a0, 524272
    xor a0, a3, a0
    or a0, a6, a0
    bnez a0, .l829_3
.l829_2:
    srli a0, a6, 16
    slli a3, a1, 16
    or a5, a3, a0
    slli a6, a6, 16
    srli a3, a6, 12
    srli a4, a4, 28
    or a3, a4, a3
    slli a0, a0, 20
    or a3, a3, a0
    srli a5, a5, 12
    lui a0, 524160
    or a0, a5, a0
.l829_4:
    and a1, a1, a2
    or a0, a0, a1
    fmvp.d.x fa0, a3, a0
    ret
.l829_3:
    not a0, a1
    lui a3, 524272
    and a3, a0, a3
    lui a0, 524032
    beqz a3, .l829_4
    slli a3, a1, 1
    srli a7, a3, 17
    beqz a7, .l829_5
    slli a3, a6, 15
    srli t0, a4, 17
    srli a6, a6, 17
    or t0, a3, t0
    slli a3, a1, 15
    or a3, a3, a6
    or a3, a3, a2
    srli a6, a5, 17
    slli a4, a4, 15
    or a4, a4, a6
    slli a5, a5, 15
    mv a6, t0
    j .l829_6
.l829_5:
    slli a3, a1, 16
    srli a3, a3, 16
    or a7, a6, a5
    or t1, a3, a4
    or a7, a7, t1
    beqz a7, .l829_7
    addi sp, sp, -16
    sw s0, 12(sp)
    sw s1, 8(sp)
    sw s2, 4(sp)
    or a7, a6, a3
    beqz a7, .l829_8
    li a7, 0
    li t0, 32
    li t1, 64
    li t2, 32
    mv t4, a6
    mv t3, a3
.l829_9:
    neg s0, t2
    sub t5, t0, t2
    srl t6, t3, s0
    bltz t5, .l829_10
    mv s0, t6
    j .l829_11
.l829_10:
    sub s1, t1, t2
    srl s0, t4, s0
    not s1, s1
    slli s2, t3, 1
    sll s1, s2, s1
    or s0, s0, s1
.l829_11:
    srai t5, t5, 31
    and t5, t5, t6
    or t5, s0, t5
    snez t5, t5
    addi t5, t5, -1
    and t5, t5, t2
    addi s0, t5, -32
    sll t6, t4, t5
    bltz s0, .l829_12
    mv t3, t6
    j .l829_13
.l829_12:
    sll t3, t3, t5
    not s1, t5
    srli t4, t4, 1
    srl t4, t4, s1
    or t3, t3, t4
.l829_13:
    srai s0, s0, 31
    and t4, s0, t6
    srli t2, t2, 1
    add a7, t5, a7
    bnez t2, .l829_9
    or t0, t4, t3
    seqz t0, t0
    add a7, a7, t0
    bnez a7, .l829_14
    j .l829_15
.l829_7:
    snez a0, t0
    or a0, a6, a0
    or a0, a0, a3
    bnez a0, .l829_16
    j .l829_17
.l829_8:
    li t0, 32
    li t1, 64
    li t2, 32
    mv t4, a5
    mv t3, a4
.l829_18:
    neg s0, t2
    sub t5, t0, t2
    srl t6, t3, s0
    bltz t5, .l829_19
    mv s0, t6
    j .l829_20
.l829_19:
    sub s1, t1, t2
    srl s0, t4, s0
    not s1, s1
    slli s2, t3, 1
    sll s1, s2, s1
    or s0, s0, s1
.l829_20:
    srai t5, t5, 31
    and t5, t5, t6
    or t5, s0, t5
    snez t5, t5
    addi t5, t5, -1
    and t5, t5, t2
    addi s0, t5, -32
    sll t6, t4, t5
    bltz s0, .l829_21
    mv t3, t6
    j .l829_22
.l829_21:
    sll t3, t3, t5
    not s1, t5
    srli t4, t4, 1
    srl t4, t4, s1
    or t3, t3, t4
.l829_22:
    srai s0, s0, 31
    and t4, s0, t6
    srli t2, t2, 1
    add a7, t5, a7
    bnez t2, .l829_18
    or t0, t4, t3
    seqz t0, t0
    add a7, a7, t0
    addi a7, a7, 64
.l829_14:
    li t0, 64
    blt a7, t0, .l829_23
    addi t0, a7, -96
    sll a6, a5, a7
    bltz t0, .l829_24
    mv a3, a6
    j .l829_25
.l829_23:
    not t0, a7
    addi t1, a7, -32
    sll t3, a6, a7
    bltz t1, .l829_26
    mv a3, t3
    j .l829_27
.l829_24:
    not a3, a7
    srli a5, a5, 1
    srl a3, a5, a3
    sll a4, a4, a7
    or a3, a4, a3
.l829_25:
    li a5, 0
    li a4, 0
    srai t0, t0, 31
    and a6, t0, a6
    j .l829_15
.l829_26:
    srli a6, a6, 1
    srl a6, a6, t0
    sll a3, a3, a7
    or a3, a3, a6
.l829_27:
    srai t2, t1, 31
    neg a6, a7
    li t4, 32
    sub t4, t4, a7
    srl t5, a4, a6
    bltz t4, .l829_28
    mv a6, t5
    j .l829_29
.l829_28:
    li t6, 64
    sub t6, t6, a7
    srl a6, a5, a6
    not t6, t6
    slli s0, a4, 1
    sll t6, s0, t6
    or a6, a6, t6
.l829_29:
    and t3, t2, t3
    srai t4, t4, 31
    and t5, t4, t5
    sll t4, a5, a7
    bltz t1, .l829_30
    mv a4, t4
    j .l829_31
.l829_30:
    srli a5, a5, 1
    srl a5, a5, t0
    sll a4, a4, a7
    or a4, a4, a5
.l829_31:
    or a3, t5, a3
    or a6, a6, t3
    and a5, t2, t4
.l829_15:
    li t0, 16
    sub a7, t0, a7
    lw s0, 12(sp)
    lw s1, 8(sp)
    lw s2, 4(sp)
    addi sp, sp, 16
.l829_6:
    or a4, a5, a4
    snez a4, a4
    or a4, a6, a4
    or a5, a4, a3
    beqz a5, .l829_32
    lui a5, 4
    addi a5, a5, 1022
    blt a5, a7, .l829_17
    li a5, -15
    li a0, 15
    slli a0, a0, 10
    slli a5, a5, 10
    blt a0, a7, .l829_33
    lui a0, 4
    addi a6, a0, -1086
    bge a7, a6, .l829_34
.l829_16:
    li a7, 0
    li a3, 0
    li a4, 1
    j .l829_35
.l829_32:
    li a3, 0
    li a0, 0
    j .l829_4
.l829_17:
    li a3, 0
    j .l829_4
.l829_33:
    add a7, a7, a5
    j .l829_35
.l829_34:
    addi a6, a0, -1023
    addi a0, a0, -1055
    sub t0, a0, a7
    sub a6, a6, a7
    bltz t0, .l829_36
    srl a0, a3, t0
    j .l829_37
.l829_36:
    srl a0, a4, a6
    not t1, a6
    slli t2, a3, 1
    sll t1, t2, t1
    or a0, a0, t1
.l829_37:
    srl a6, a3, a6
    srai t0, t0, 31
    add a7, a7, a5
    addi a5, a7, 31
    addi t1, a7, 63
    bltz a5, .l829_38
    sll t2, a4, a5
    j .l829_39
.l829_38:
    neg a7, a7
    srli t2, a4, 1
    srl a7, t2, a7
    sll a3, a3, t1
    or t2, a3, a7
.l829_39:
    li a7, 0
    and a3, t0, a6
    sll a4, a4, t1
    srai a5, a5, 31
    and a4, a5, a4
    or a4, a4, t2
    snez a4, a4
    or a4, a0, a4
.l829_35:
    srli a0, a4, 11
    slli a5, a3, 21
    or a0, a0, a5
    srli a3, a3, 11
    andi a5, a4, 2047
    seqz a6, a7
    slli a7, a7, 20
    lui t0, 1048320
    add a7, a7, t0
    addi a6, a6, -1
    and a6, a6, a7
    add a6, a6, a3
    sltiu a3, a5, 1025
    xori a3, a3, 1
    slli a4, a4, 20
    srli a4, a4, 20
    li a5, 3
    slli a5, a5, 10
    xor a4, a4, a5
    seqz a4, a4
    or a3, a3, a4
    add a3, a0, a3
    sltu a0, a3, a0
    add a0, a6, a0
    j .l829_4

__trunctfdf2.ilp32:
    lw a1, 12(a0)
    lw a6, 8(a0)
    lui a2, 524288
    addi a3, a2, -1
    and a3, a1, a3
    lui a4, 524272
    beq a3, a4, .l830_0
    sltu a5, a4, a3
    j .l830_1
.l830_0:
    snez a5, a6
.l830_1:
    lw a4, 4(a0)
    bnez a5, .l830_2
    lw a5, 0(a0)
    or t0, a5, a4
    beqz t0, .l830_3
    lui a0, 524272
    xor a0, a3, a0
    or a0, a6, a0
    bnez a0, .l830_3
.l830_2:
    srli a0, a6, 16
    slli a3, a1, 16
    or a3, a3, a0
    slli a6, a6, 16
    srli a5, a6, 12
    srli a4, a4, 28
    or a4, a4, a5
    slli a0, a0, 20
    or a0, a4, a0
    srli a3, a3, 12
    lui a4, 524160
    or a3, a3, a4
.l830_4:
    and a1, a1, a2
    or a1, a3, a1
    ret
.l830_3:
    not a0, a1
    lui a3, 524272
    and a0, a0, a3
    lui a3, 524032
    beqz a0, .l830_4
    slli a0, a1, 1
    srli a7, a0, 17
    beqz a7, .l830_5
    slli a0, a6, 15
    srli t0, a4, 17
    srli a6, a6, 17
    or t0, a0, t0
    slli a0, a1, 15
    or a0, a0, a6
    or a0, a0, a2
    srli a6, a5, 17
    slli a4, a4, 15
    or a4, a4, a6
    slli a5, a5, 15
    mv a6, t0
    j .l830_6
.l830_5:
    slli a0, a1, 16
    srli a0, a0, 16
    or a7, a6, a5
    or t1, a0, a4
    or a7, a7, t1
    beqz a7, .l830_7
    addi sp, sp, -16
    sw s0, 12(sp)
    sw s1, 8(sp)
    sw s2, 4(sp)
    or a7, a6, a0
    beqz a7, .l830_8
    li a7, 0
    li t0, 32
    li t1, 64
    li t2, 32
    mv t4, a6
    mv t3, a0
.l830_9:
    neg s0, t2
    sub t5, t0, t2
    srl t6, t3, s0
    bltz t5, .l830_10
    mv s0, t6
    j .l830_11
.l830_10:
    sub s1, t1, t2
    srl s0, t4, s0
    not s1, s1
    slli s2, t3, 1
    sll s1, s2, s1
    or s0, s0, s1
.l830_11:
    srai t5, t5, 31
    and t5, t5, t6
    or t5, s0, t5
    snez t5, t5
    addi t5, t5, -1
    and t5, t5, t2
    addi s0, t5, -32
    sll t6, t4, t5
    bltz s0, .l830_12
    mv t3, t6
    j .l830_13
.l830_12:
    sll t3, t3, t5
    not s1, t5
    srli t4, t4, 1
    srl t4, t4, s1
    or t3, t3, t4
.l830_13:
    srai s0, s0, 31
    and t4, s0, t6
    srli t2, t2, 1
    add a7, t5, a7
    bnez t2, .l830_9
    or t0, t4, t3
    seqz t0, t0
    add a7, a7, t0
    bnez a7, .l830_14
    j .l830_15
.l830_7:
    snez a3, t0
    or a3, a6, a3
    or a0, a3, a0
    bnez a0, .l830_16
    j .l830_17
.l830_8:
    li t0, 32
    li t1, 64
    li t2, 32
    mv t4, a5
    mv t3, a4
.l830_18:
    neg s0, t2
    sub t5, t0, t2
    srl t6, t3, s0
    bltz t5, .l830_19
    mv s0, t6
    j .l830_20
.l830_19:
    sub s1, t1, t2
    srl s0, t4, s0
    not s1, s1
    slli s2, t3, 1
    sll s1, s2, s1
    or s0, s0, s1
.l830_20:
    srai t5, t5, 31
    and t5, t5, t6
    or t5, s0, t5
    snez t5, t5
    addi t5, t5, -1
    and t5, t5, t2
    addi s0, t5, -32
    sll t6, t4, t5
    bltz s0, .l830_21
    mv t3, t6
    j .l830_22
.l830_21:
    sll t3, t3, t5
    not s1, t5
    srli t4, t4, 1
    srl t4, t4, s1
    or t3, t3, t4
.l830_22:
    srai s0, s0, 31
    and t4, s0, t6
    srli t2, t2, 1
    add a7, t5, a7
    bnez t2, .l830_18
    or t0, t4, t3
    seqz t0, t0
    add a7, a7, t0
    addi a7, a7, 64
.l830_14:
    li t0, 64
    blt a7, t0, .l830_23
    addi t0, a7, -96
    sll a6, a5, a7
    bltz t0, .l830_24
    mv a0, a6
    j .l830_25
.l830_23:
    not t0, a7
    addi t1, a7, -32
    sll t3, a6, a7
    bltz t1, .l830_26
    mv a0, t3
    j .l830_27
.l830_24:
    not a0, a7
    srli a5, a5, 1
    srl a0, a5, a0
    sll a4, a4, a7
    or a0, a4, a0
.l830_25:
    li a5, 0
    li a4, 0
    srai t0, t0, 31
    and a6, t0, a6
    j .l830_15
.l830_26:
    srli a6, a6, 1
    srl a6, a6, t0
    sll a0, a0, a7
    or a0, a0, a6
.l830_27:
    srai t2, t1, 31
    neg a6, a7
    li t4, 32
    sub t4, t4, a7
    srl t5, a4, a6
    bltz t4, .l830_28
    mv a6, t5
    j .l830_29
.l830_28:
    li t6, 64
    sub t6, t6, a7
    srl a6, a5, a6
    not t6, t6
    slli s0, a4, 1
    sll t6, s0, t6
    or a6, a6, t6
.l830_29:
    and t3, t2, t3
    srai t4, t4, 31
    and t5, t4, t5
    sll t4, a5, a7
    bltz t1, .l830_30
    mv a4, t4
    j .l830_31
.l830_30:
    srli a5, a5, 1
    srl a5, a5, t0
    sll a4, a4, a7
    or a4, a4, a5
.l830_31:
    or a0, t5, a0
    or a6, a6, t3
    and a5, t2, t4
.l830_15:
    li t0, 16
    sub a7, t0, a7
    lw s0, 12(sp)
    lw s1, 8(sp)
    lw s2, 4(sp)
    addi sp, sp, 16
.l830_6:
    or a4, a5, a4
    snez a4, a4
    or a4, a6, a4
    or a5, a4, a0
    beqz a5, .l830_32
    lui a5, 4
    addi a5, a5, 1022
    blt a5, a7, .l830_33
    li a5, -15
    li a3, 15
    slli a3, a3, 10
    slli a5, a5, 10
    blt a3, a7, .l830_34
    lui a3, 4
    addi a6, a3, -1086
    bge a7, a6, .l830_35
.l830_16:
    li a7, 0
    li a0, 0
    li a4, 1
    j .l830_36
.l830_32:
    li a0, 0
.l830_17:
    li a3, 0
    j .l830_4
.l830_33:
    li a0, 0
    j .l830_4
.l830_34:
    add a7, a7, a5
    j .l830_36
.l830_35:
    addi a6, a3, -1023
    addi a3, a3, -1055
    sub t0, a3, a7
    sub a6, a6, a7
    bltz t0, .l830_37
    srl a3, a0, t0
    j .l830_38
.l830_37:
    srl a3, a4, a6
    not t1, a6
    slli t2, a0, 1
    sll t1, t2, t1
    or a3, a3, t1
.l830_38:
    srl a6, a0, a6
    srai t0, t0, 31
    add a7, a7, a5
    addi a5, a7, 31
    addi t1, a7, 63
    bltz a5, .l830_39
    sll t2, a4, a5
    j .l830_40
.l830_39:
    neg a7, a7
    srli t2, a4, 1
    srl a7, t2, a7
    sll a0, a0, t1
    or t2, a0, a7
.l830_40:
    li a7, 0
    and a0, t0, a6
    sll a4, a4, t1
    srai a5, a5, 31
    and a4, a5, a4
    or a4, a4, t2
    snez a4, a4
    or a4, a3, a4
.l830_36:
    srli a3, a4, 11
    slli a5, a0, 21
    or a3, a3, a5
    srli a0, a0, 11
    andi a5, a4, 2047
    seqz a6, a7
    slli a7, a7, 20
    lui t0, 1048320
    add a7, a7, t0
    addi a6, a6, -1
    and a6, a6, a7
    add a6, a6, a0
    sltiu a0, a5, 1025
    xori a0, a0, 1
    slli a4, a4, 20
    srli a4, a4, 20
    li a5, 3
    slli a5, a5, 10
    xor a4, a4, a5
    seqz a4, a4
    or a0, a0, a4
    add a0, a3, a0
    sltu a3, a0, a3
    add a3, a6, a3
    j .l830_4

__trunctfsf2:
    lw a1, 12(a0)
    lw a5, 8(a0)
    slli a2, a1, 1
    srli a6, a2, 1
    lui a3, 524272
    beq a6, a3, .l831_0
    sltu a3, a3, a6
    beqz a3, .l831_1
    j .l831_2
.l831_0:
    snez a3, a5
    bnez a3, .l831_2
.l831_1:
    lw a3, 4(a0)
    lw a4, 0(a0)
    or a7, a4, a3
    beqz a7, .l831_3
    lui a0, 524272
    xor a0, a6, a0
    or a0, a5, a0
    bnez a0, .l831_3
.l831_2:
    srli a5, a5, 25
    slli a0, a1, 7
    or a0, a5, a0
    slli a0, a0, 10
    srli a0, a0, 10
    lui a2, 523264
    or a0, a0, a2
.l831_4:
    lui a2, 524288
    and a1, a1, a2
    or a0, a0, a1
    fmv.w.x fa0, a0
    ret
.l831_3:
    not a0, a1
    lui a6, 524272
    and a6, a0, a6
    lui a0, 522240
    beqz a6, .l831_4
    srli a6, a2, 17
    beqz a6, .l831_5
    lui a2, 524288
    li a7, -1
    addi a2, a2, -1
    slli t0, a5, 15
    srli t1, a3, 17
    or t0, t0, t1
    srli a5, a5, 17
    slli t1, a1, 15
    or a5, t1, a5
    addi a7, a7, 1
    seqz t1, a7
    add a2, a2, t1
    or a2, a5, a2
    or a5, t0, a7
    srli a7, a4, 17
    slli a3, a3, 15
    or a3, a3, a7
    slli a4, a4, 15
    j .l831_6
.l831_5:
    slli a2, a1, 16
    srli a2, a2, 16
    or a6, a5, a4
    or t0, a2, a3
    or a6, a6, t0
    beqz a6, .l831_7
    addi sp, sp, -16
    sw s0, 12(sp)
    sw s1, 8(sp)
    or a6, a5, a2
    beqz a6, .l831_8
    li a6, 0
    li a7, 32
    li t0, 64
    li t1, 32
    mv t3, a5
    mv t2, a2
.l831_9:
    neg t6, t1
    sub t4, a7, t1
    srl t5, t2, t6
    bltz t4, .l831_10
    mv t6, t5
    j .l831_11
.l831_10:
    sub s0, t0, t1
    srl t6, t3, t6
    not s0, s0
    slli s1, t2, 1
    sll s0, s1, s0
    or t6, t6, s0
.l831_11:
    srai t4, t4, 31
    and t4, t4, t5
    or t4, t6, t4
    snez t4, t4
    addi t4, t4, -1
    and t4, t4, t1
    addi t6, t4, -32
    sll t5, t3, t4
    bltz t6, .l831_12
    mv t2, t5
    j .l831_13
.l831_12:
    sll t2, t2, t4
    not s0, t4
    srli t3, t3, 1
    srl t3, t3, s0
    or t2, t2, t3
.l831_13:
    srai t3, t6, 31
    and t3, t3, t5
    srli t1, t1, 1
    add a6, t4, a6
    bnez t1, .l831_9
    or a7, t3, t2
    seqz a7, a7
    add a6, a6, a7
    bnez a6, .l831_14
    j .l831_15
.l831_7:
    snez a0, a7
    or a0, a5, a0
    or a0, a0, a2
    bnez a0, .l831_16
    j .l831_4
.l831_8:
    li a7, 32
    li t0, 64
    li t1, 32
    mv t3, a4
    mv t2, a3
.l831_17:
    neg t6, t1
    sub t4, a7, t1
    srl t5, t2, t6
    bltz t4, .l831_18
    mv t6, t5
    j .l831_19
.l831_18:
    sub s0, t0, t1
    srl t6, t3, t6
    not s0, s0
    slli s1, t2, 1
    sll s0, s1, s0
    or t6, t6, s0
.l831_19:
    srai t4, t4, 31
    and t4, t4, t5
    or t4, t6, t4
    snez t4, t4
    addi t4, t4, -1
    and t4, t4, t1
    addi t6, t4, -32
    sll t5, t3, t4
    bltz t6, .l831_20
    mv t2, t5
    j .l831_21
.l831_20:
    sll t2, t2, t4
    not s0, t4
    srli t3, t3, 1
    srl t3, t3, s0
    or t2, t2, t3
.l831_21:
    srai t3, t6, 31
    and t3, t3, t5
    srli t1, t1, 1
    add a6, t4, a6
    bnez t1, .l831_17
    or a7, t3, t2
    seqz a7, a7
    add a6, a6, a7
    addi a6, a6, 64
.l831_14:
    li a7, 64
    blt a6, a7, .l831_22
    addi a7, a6, -96
    sll a5, a4, a6
    bltz a7, .l831_23
    mv a2, a5
    j .l831_24
.l831_22:
    not a7, a6
    addi t0, a6, -32
    sll t2, a5, a6
    bltz t0, .l831_25
    mv a2, t2
    j .l831_26
.l831_23:
    not a2, a6
    srli a4, a4, 1
    srl a2, a4, a2
    sll a3, a3, a6
    or a2, a3, a2
.l831_24:
    li a4, 0
    li a3, 0
    srai a7, a7, 31
    and a5, a7, a5
    j .l831_15
.l831_25:
    srli a5, a5, 1
    srl a5, a5, a7
    sll a2, a2, a6
    or a2, a2, a5
.l831_26:
    srai t1, t0, 31
    neg a5, a6
    li t3, 32
    sub t3, t3, a6
    srl t4, a3, a5
    bltz t3, .l831_27
    mv a5, t4
    j .l831_28
.l831_27:
    li t5, 64
    sub t5, t5, a6
    srl a5, a4, a5
    not t5, t5
    slli t6, a3, 1
    sll t5, t6, t5
    or a5, a5, t5
.l831_28:
    and t2, t1, t2
    srai t3, t3, 31
    and t4, t3, t4
    sll t3, a4, a6
    bltz t0, .l831_29
    mv a3, t3
    j .l831_30
.l831_29:
    srli a4, a4, 1
    srl a4, a4, a7
    sll a3, a3, a6
    or a3, a3, a4
.l831_30:
    or a2, t4, a2
    or a5, a5, t2
    and a4, t1, t3
.l831_15:
    li a7, 16
    sub a6, a7, a6
    lw s0, 12(sp)
    lw s1, 8(sp)
    addi sp, sp, 16
.l831_6:
    or a3, a4, a3
    snez a3, a3
    or a3, a5, a3
    or a4, a3, a2
    beqz a4, .l831_31
    lui a4, 4
    addi a5, a4, 126
    blt a5, a6, .l831_4
    lui a0, 1048572
    addi a5, a4, -128
    addi a4, a0, 128
    blt a5, a6, .l831_32
    lui a0, 4
    addi a5, a0, -190
    bge a6, a5, .l831_33
.l831_16:
    li a6, 0
    li a2, 0
    li a3, 1
    j .l831_34
.l831_31:
    li a0, 0
    j .l831_4
.l831_32:
    add a6, a6, a4
    j .l831_34
.l831_33:
    addi a5, a0, -127
    addi a0, a0, -159
    sub a7, a0, a6
    sub a5, a5, a6
    bltz a7, .l831_35
    srl a0, a2, a7
    j .l831_36
.l831_35:
    srl a0, a3, a5
    not t0, a5
    slli t1, a2, 1
    sll t0, t1, t0
    or a0, a0, t0
.l831_36:
    srl a5, a2, a5
    srai a7, a7, 31
    add a6, a6, a4
    addi a4, a6, 31
    addi t0, a6, 63
    bltz a4, .l831_37
    sll t1, a3, a4
    j .l831_38
.l831_37:
    neg a6, a6
    srli t1, a3, 1
    srl a6, t1, a6
    sll a2, a2, t0
    or t1, a2, a6
.l831_38:
    li a6, 0
    and a2, a7, a5
    sll a3, a3, t0
    srai a4, a4, 31
    and a3, a4, a3
    or a3, a3, t1
    snez a3, a3
    or a3, a0, a3
.l831_34:
    srli a0, a2, 8
    andi a4, a2, 255
    seqz a5, a6
    slli a6, a6, 23
    lui a7, 1046528
    add a6, a6, a7
    addi a5, a5, -1
    and a5, a5, a6
    li a6, 128
    add a0, a5, a0
    beq a4, a6, .l831_39
    sltiu a4, a4, 129
    xori a4, a4, 1
    j .l831_40
.l831_39:
    snez a4, a3
.l831_40:
    andi a2, a2, 511
    xori a2, a2, 384
    or a2, a3, a2
    seqz a2, a2
    or a2, a4, a2
    add a0, a0, a2
    j .l831_4

__trunctfsf2.ilp32:
    lw a1, 12(a0)
    lw a5, 8(a0)
    slli a2, a1, 1
    srli a6, a2, 1
    lui a3, 524272
    beq a6, a3, .l832_0
    sltu a3, a3, a6
    beqz a3, .l832_1
    j .l832_2
.l832_0:
    snez a3, a5
    bnez a3, .l832_2
.l832_1:
    lw a3, 4(a0)
    lw a4, 0(a0)
    or a7, a4, a3
    beqz a7, .l832_3
    lui a0, 524272
    xor a0, a6, a0
    or a0, a5, a0
    bnez a0, .l832_3
.l832_2:
    srli a5, a5, 25
    slli a0, a1, 7
    or a0, a5, a0
    slli a0, a0, 10
    srli a0, a0, 10
    lui a2, 523264
    or a0, a0, a2
.l832_4:
    lui a2, 524288
    and a1, a1, a2
    or a0, a0, a1
    ret
.l832_3:
    not a0, a1
    lui a6, 524272
    and a6, a0, a6
    lui a0, 522240
    beqz a6, .l832_4
    srli a6, a2, 17
    beqz a6, .l832_5
    lui a2, 524288
    li a7, -1
    addi a2, a2, -1
    slli t0, a5, 15
    srli t1, a3, 17
    or t0, t0, t1
    srli a5, a5, 17
    slli t1, a1, 15
    or a5, t1, a5
    addi a7, a7, 1
    seqz t1, a7
    add a2, a2, t1
    or a2, a5, a2
    or a5, t0, a7
    srli a7, a4, 17
    slli a3, a3, 15
    or a3, a3, a7
    slli a4, a4, 15
    j .l832_6
.l832_5:
    slli a2, a1, 16
    srli a2, a2, 16
    or a6, a5, a4
    or t0, a2, a3
    or a6, a6, t0
    beqz a6, .l832_7
    addi sp, sp, -16
    sw s0, 12(sp)
    sw s1, 8(sp)
    or a6, a5, a2
    beqz a6, .l832_8
    li a6, 0
    li a7, 32
    li t0, 64
    li t1, 32
    mv t3, a5
    mv t2, a2
.l832_9:
    neg t6, t1
    sub t4, a7, t1
    srl t5, t2, t6
    bltz t4, .l832_10
    mv t6, t5
    j .l832_11
.l832_10:
    sub s0, t0, t1
    srl t6, t3, t6
    not s0, s0
    slli s1, t2, 1
    sll s0, s1, s0
    or t6, t6, s0
.l832_11:
    srai t4, t4, 31
    and t4, t4, t5
    or t4, t6, t4
    snez t4, t4
    addi t4, t4, -1
    and t4, t4, t1
    addi t6, t4, -32
    sll t5, t3, t4
    bltz t6, .l832_12
    mv t2, t5
    j .l832_13
.l832_12:
    sll t2, t2, t4
    not s0, t4
    srli t3, t3, 1
    srl t3, t3, s0
    or t2, t2, t3
.l832_13:
    srai t3, t6, 31
    and t3, t3, t5
    srli t1, t1, 1
    add a6, t4, a6
    bnez t1, .l832_9
    or a7, t3, t2
    seqz a7, a7
    add a6, a6, a7
    bnez a6, .l832_14
    j .l832_15
.l832_7:
    snez a0, a7
    or a0, a5, a0
    or a0, a0, a2
    bnez a0, .l832_16
    j .l832_4
.l832_8:
    li a7, 32
    li t0, 64
    li t1, 32
    mv t3, a4
    mv t2, a3
.l832_17:
    neg t6, t1
    sub t4, a7, t1
    srl t5, t2, t6
    bltz t4, .l832_18
    mv t6, t5
    j .l832_19
.l832_18:
    sub s0, t0, t1
    srl t6, t3, t6
    not s0, s0
    slli s1, t2, 1
    sll s0, s1, s0
    or t6, t6, s0
.l832_19:
    srai t4, t4, 31
    and t4, t4, t5
    or t4, t6, t4
    snez t4, t4
    addi t4, t4, -1
    and t4, t4, t1
    addi t6, t4, -32
    sll t5, t3, t4
    bltz t6, .l832_20
    mv t2, t5
    j .l832_21
.l832_20:
    sll t2, t2, t4
    not s0, t4
    srli t3, t3, 1
    srl t3, t3, s0
    or t2, t2, t3
.l832_21:
    srai t3, t6, 31
    and t3, t3, t5
    srli t1, t1, 1
    add a6, t4, a6
    bnez t1, .l832_17
    or a7, t3, t2
    seqz a7, a7
    add a6, a6, a7
    addi a6, a6, 64
.l832_14:
    li a7, 64
    blt a6, a7, .l832_22
    addi a7, a6, -96
    sll a5, a4, a6
    bltz a7, .l832_23
    mv a2, a5
    j .l832_24
.l832_22:
    not a7, a6
    addi t0, a6, -32
    sll t2, a5, a6
    bltz t0, .l832_25
    mv a2, t2
    j .l832_26
.l832_23:
    not a2, a6
    srli a4, a4, 1
    srl a2, a4, a2
    sll a3, a3, a6
    or a2, a3, a2
.l832_24:
    li a4, 0
    li a3, 0
    srai a7, a7, 31
    and a5, a7, a5
    j .l832_15
.l832_25:
    srli a5, a5, 1
    srl a5, a5, a7
    sll a2, a2, a6
    or a2, a2, a5
.l832_26:
    srai t1, t0, 31
    neg a5, a6
    li t3, 32
    sub t3, t3, a6
    srl t4, a3, a5
    bltz t3, .l832_27
    mv a5, t4
    j .l832_28
.l832_27:
    li t5, 64
    sub t5, t5, a6
    srl a5, a4, a5
    not t5, t5
    slli t6, a3, 1
    sll t5, t6, t5
    or a5, a5, t5
.l832_28:
    and t2, t1, t2
    srai t3, t3, 31
    and t4, t3, t4
    sll t3, a4, a6
    bltz t0, .l832_29
    mv a3, t3
    j .l832_30
.l832_29:
    srli a4, a4, 1
    srl a4, a4, a7
    sll a3, a3, a6
    or a3, a3, a4
.l832_30:
    or a2, t4, a2
    or a5, a5, t2
    and a4, t1, t3
.l832_15:
    li a7, 16
    sub a6, a7, a6
    lw s0, 12(sp)
    lw s1, 8(sp)
    addi sp, sp, 16
.l832_6:
    or a3, a4, a3
    snez a3, a3
    or a3, a5, a3
    or a4, a3, a2
    beqz a4, .l832_31
    lui a4, 4
    addi a5, a4, 126
    blt a5, a6, .l832_4
    lui a0, 1048572
    addi a5, a4, -128
    addi a4, a0, 128
    blt a5, a6, .l832_32
    lui a0, 4
    addi a5, a0, -190
    bge a6, a5, .l832_33
.l832_16:
    li a6, 0
    li a2, 0
    li a3, 1
    j .l832_34
.l832_31:
    li a0, 0
    j .l832_4
.l832_32:
    add a6, a6, a4
    j .l832_34
.l832_33:
    addi a5, a0, -127
    addi a0, a0, -159
    sub a7, a0, a6
    sub a5, a5, a6
    bltz a7, .l832_35
    srl a0, a2, a7
    j .l832_36
.l832_35:
    srl a0, a3, a5
    not t0, a5
    slli t1, a2, 1
    sll t0, t1, t0
    or a0, a0, t0
.l832_36:
    srl a5, a2, a5
    srai a7, a7, 31
    add a6, a6, a4
    addi a4, a6, 31
    addi t0, a6, 63
    bltz a4, .l832_37
    sll t1, a3, a4
    j .l832_38
.l832_37:
    neg a6, a6
    srli t1, a3, 1
    srl a6, t1, a6
    sll a2, a2, t0
    or t1, a2, a6
.l832_38:
    li a6, 0
    and a2, a7, a5
    sll a3, a3, t0
    srai a4, a4, 31
    and a3, a4, a3
    or a3, a3, t1
    snez a3, a3
    or a3, a0, a3
.l832_34:
    srli a0, a2, 8
    andi a4, a2, 255
    seqz a5, a6
    slli a6, a6, 23
    lui a7, 1046528
    add a6, a6, a7
    addi a5, a5, -1
    and a5, a5, a6
    li a6, 128
    add a0, a5, a0
    beq a4, a6, .l832_39
    sltiu a4, a4, 129
    xori a4, a4, 1
    j .l832_40
.l832_39:
    snez a4, a3
.l832_40:
    andi a2, a2, 511
    xori a2, a2, 384
    or a2, a3, a2
    seqz a2, a2
    or a2, a4, a2
    add a0, a0, a2
    j .l832_4

__floatunditf:
    addi sp, sp, -48
    sw ra, 44(sp)
    sw s0, 40(sp)
    or a3, a1, a2
    mv s0, a0
    beqz a3, .l833_0
    li a0, 0
    li a3, 32
    li a4, 64
    li a5, 32
    mv a7, a1
    mv a6, a2
.l833_1:
    neg t2, a5
    sub t0, a3, a5
    srl t1, a6, t2
    bltz t0, .l833_2
    mv t2, t1
    j .l833_3
.l833_2:
    sub t3, a4, a5
    srl t2, a7, t2
    not t3, t3
    slli t4, a6, 1
    sll t3, t4, t3
    or t2, t2, t3
.l833_3:
    srai t0, t0, 31
    and t0, t0, t1
    or t0, t2, t0
    snez t0, t0
    addi t0, t0, -1
    and t0, t0, a5
    addi t2, t0, -32
    sll t1, a7, t0
    bltz t2, .l833_4
    mv a6, t1
    j .l833_5
.l833_4:
    sll a6, a6, t0
    not t3, t0
    srli a7, a7, 1
    srl a7, a7, t3
    or a6, a6, a7
.l833_5:
    srai a7, t2, 31
    and a7, a7, t1
    srli a5, a5, 1
    add a0, t0, a0
    bnez a5, .l833_1
    or a3, a7, a6
    seqz a5, a3
    add a5, a0, a5
    lui a0, 4
    addi a3, a0, 62
    sub a3, a3, a5
    addi a4, a5, -32
    sll a0, a1, a5
    bltz a4, .l833_6
    mv a1, a0
    j .l833_7
.l833_0:
    li a2, 0
    li a1, 0
    li a0, 0
    j .l833_8
.l833_6:
    sll a2, a2, a5
    not a5, a5
    srli a1, a1, 1
    srl a1, a1, a5
    or a1, a2, a1
.l833_7:
    srai a4, a4, 31
    and a0, a4, a0
    sw a0, 24(sp)
    sw a1, 28(sp)
    sw zero, 36(sp)
    sw zero, 32(sp)
    mv a0, sp
    addi a4, sp, 24
    li a1, 0
    li a2, 0
    call __lasm_quad_pack
    lw a0, 12(sp)
    lw a1, 8(sp)
    lw a3, 4(sp)
    lw a2, 0(sp)
.l833_8:
    sw a3, 4(s0)
    sw a2, 0(s0)
    sw a1, 8(s0)
    sw a0, 12(s0)
    lw ra, 44(sp)
    lw s0, 40(sp)
    addi sp, sp, 48
    ret

__floatditf:
    addi sp, sp, -48
    sw ra, 44(sp)
    sw s0, 40(sp)
    mv s0, a0
    bltz a2, .l834_0
    mv a0, a1
    mv a4, a2
    j .l834_1
.l834_0:
    neg a0, a1
    snez a3, a1
    neg a4, a2
    sub a4, a4, a3
.l834_1:
    or a1, a1, a2
    beqz a1, .l834_2
    li a1, 0
    lui a3, 524288
    and a2, a2, a3
    li a3, 32
    li a5, 64
    li a6, 32
    mv t0, a0
    mv a7, a4
.l834_3:
    neg t3, a6
    sub t1, a3, a6
    srl t2, a7, t3
    bltz t1, .l834_4
    mv t3, t2
    j .l834_5
.l834_4:
    sub t4, a5, a6
    srl t3, t0, t3
    not t4, t4
    slli t5, a7, 1
    sll t4, t5, t4
    or t3, t3, t4
.l834_5:
    srai t1, t1, 31
    and t1, t1, t2
    or t1, t3, t1
    snez t1, t1
    addi t1, t1, -1
    and t1, t1, a6
    addi t3, t1, -32
    sll t2, t0, t1
    bltz t3, .l834_6
    mv a7, t2
    j .l834_7
.l834_6:
    sll a7, a7, t1
    not t4, t1
    srli t0, t0, 1
    srl t0, t0, t4
    or a7, a7, t0
.l834_7:
    srai t0, t3, 31
    and t0, t0, t2
    srli a6, a6, 1
    add a1, t1, a1
    bnez a6, .l834_3
    or a3, t0, a7
    seqz a6, a3
    add a6, a1, a6
    lui a1, 4
    addi a1, a1, 62
    sub a3, a1, a6
    addi a5, a6, -32
    sll a1, a0, a6
    bltz a5, .l834_8
    mv a0, a1
    j .l834_9
.l834_2:
    li a2, 0
    li a3, 0
    li a0, 0
    j .l834_10
.l834_8:
    sll a4, a4, a6
    not a6, a6
    srli a0, a0, 1
    srl a0, a0, a6
    or a0, a4, a0
.l834_9:
    srai a5, a5, 31
    and a1, a5, a1
    sw a1, 24(sp)
    sw a0, 28(sp)
    sw zero, 36(sp)
    sw zero, 32(sp)
    mv a0, sp
    addi a4, sp, 24
    li a1, 0
    call __lasm_quad_pack
    lw a0, 12(sp)
    lw a1, 8(sp)
    lw a3, 4(sp)
    lw a2, 0(sp)
.l834_10:
    sw a3, 4(s0)
    sw a2, 0(s0)
    sw a1, 8(s0)
    sw a0, 12(s0)
    lw ra, 44(sp)
    lw s0, 40(sp)
    addi sp, sp, 48
    ret

__floatunsitf:
    addi sp, sp, -48
    sw ra, 44(sp)
    sw s0, 40(sp)
    mv s0, a0
    beqz a1, .l835_0
    li a0, 0
    li a5, 0
    li a2, 32
    li a3, 64
    li a4, 32
    mv a6, a1
.l835_1:
    neg t1, a4
    sub a7, a2, a4
    srl t0, a5, t1
    bltz a7, .l835_2
    mv t1, t0
    j .l835_3
.l835_2:
    sub t2, a3, a4
    srl t1, a6, t1
    not t2, t2
    slli t3, a5, 1
    sll t2, t3, t2
    or t1, t1, t2
.l835_3:
    srai a7, a7, 31
    and a7, a7, t0
    or a7, t1, a7
    snez a7, a7
    addi a7, a7, -1
    and a7, a7, a4
    addi t1, a7, -32
    sll t0, a6, a7
    bltz t1, .l835_4
    mv a5, t0
    j .l835_5
.l835_4:
    sll a5, a5, a7
    not t2, a7
    srli a6, a6, 1
    srl a6, a6, t2
    or a5, a5, a6
.l835_5:
    srai a6, t1, 31
    and a6, a6, t0
    srli a4, a4, 1
    add a0, a7, a0
    bnez a4, .l835_1
    or a2, a6, a5
    seqz a4, a2
    add a4, a0, a4
    lui a0, 4
    addi a3, a0, 62
    sub a3, a3, a4
    addi a2, a4, -32
    sll a0, a1, a4
    bltz a2, .l835_6
    mv a1, a0
    j .l835_7
.l835_0:
    li a2, 0
    li a3, 0
    li a0, 0
    j .l835_8
.l835_6:
    not a4, a4
    srli a1, a1, 1
    srl a1, a1, a4
.l835_7:
    srai a2, a2, 31
    and a0, a2, a0
    sw a1, 28(sp)
    sw a0, 24(sp)
    sw zero, 36(sp)
    sw zero, 32(sp)
    mv a0, sp
    addi a4, sp, 24
    li a1, 0
    li a2, 0
    call __lasm_quad_pack
    lw a0, 12(sp)
    lw a1, 8(sp)
    lw a3, 4(sp)
    lw a2, 0(sp)
.l835_8:
    sw a3, 4(s0)
    sw a2, 0(s0)
    sw a1, 8(s0)
    sw a0, 12(s0)
    lw ra, 44(sp)
    lw s0, 40(sp)
    addi sp, sp, 48
    ret

__floatsitf:
    addi sp, sp, -48
    sw ra, 44(sp)
    sw s0, 40(sp)
    mv s0, a0
    srai a2, a1, 31
    snez a0, a1
    add a0, a2, a0
    neg a4, a0
    bltz a1, .l836_0
    mv a0, a1
    j .l836_1
.l836_0:
    neg a0, a1
.l836_1:
    and a4, a2, a4
    lui a2, 524288
    or a3, a0, a4
    and a2, a1, a2
    li a1, 0
    beqz a3, .l836_2
    li a3, 32
    li a5, 64
    li a6, 32
    mv t0, a0
    mv a7, a4
.l836_3:
    neg t3, a6
    sub t1, a3, a6
    srl t2, a7, t3
    bltz t1, .l836_4
    mv t3, t2
    j .l836_5
.l836_4:
    sub t4, a5, a6
    srl t3, t0, t3
    not t4, t4
    slli t5, a7, 1
    sll t4, t5, t4
    or t3, t3, t4
.l836_5:
    srai t1, t1, 31
    and t1, t1, t2
    or t1, t3, t1
    snez t1, t1
    addi t1, t1, -1
    and t1, t1, a6
    addi t3, t1, -32
    sll t2, t0, t1
    bltz t3, .l836_6
    mv a7, t2
    j .l836_7
.l836_6:
    sll a7, a7, t1
    not t4, t1
    srli t0, t0, 1
    srl t0, t0, t4
    or a7, a7, t0
.l836_7:
    srai t0, t3, 31
    and t0, t0, t2
    srli a6, a6, 1
    add a1, t1, a1
    bnez a6, .l836_3
    or a3, t0, a7
    seqz a6, a3
    add a6, a1, a6
    lui a1, 4
    addi a1, a1, 62
    sub a3, a1, a6
    addi a5, a6, -32
    sll a1, a0, a6
    bltz a5, .l836_8
    mv a0, a1
    j .l836_9
.l836_2:
    li a0, 0
    j .l836_10
.l836_8:
    sll a4, a4, a6
    not a6, a6
    srli a0, a0, 1
    srl a0, a0, a6
    or a0, a4, a0
.l836_9:
    srai a5, a5, 31
    and a1, a5, a1
    sw a1, 24(sp)
    sw a0, 28(sp)
    sw zero, 36(sp)
    sw zero, 32(sp)
    mv a0, sp
    addi a4, sp, 24
    li a1, 0
    call __lasm_quad_pack
    lw a2, 12(sp)
    lw a0, 8(sp)
    lw a3, 4(sp)
    lw a1, 0(sp)
.l836_10:
    sw a3, 4(s0)
    sw a1, 0(s0)
    sw a0, 8(s0)
    sw a2, 12(s0)
    lw ra, 44(sp)
    lw s0, 40(sp)
    addi sp, sp, 48
    ret

__fixtfsi:
    lw a1, 12(a0)
    lw a3, 8(a0)
    lw a4, 4(a0)
    slli a5, a1, 1
    srli a5, a5, 17
    lui a2, 524288
    beqz a5, .l837_0
    slli a0, a3, 15
    srli a4, a4, 17
    srli a3, a3, 17
    or a4, a0, a4
    slli a0, a1, 15
    or a0, a0, a3
    or a0, a0, a2
    mv a3, a4
    j .l837_1
.l837_0:
    lw a5, 0(a0)
    slli a0, a1, 16
    srli a0, a0, 16
    or a6, a3, a5
    or a7, a0, a4
    or a6, a6, a7
    beqz a6, .l837_2
    addi sp, sp, -16
    sw s0, 12(sp)
    sw s1, 8(sp)
    or a6, a3, a0
    beqz a6, .l837_3
    li a6, 0
    li a7, 32
    li t0, 64
    li t1, 32
    mv t3, a3
    mv t2, a0
.l837_4:
    neg t6, t1
    sub t4, a7, t1
    srl t5, t2, t6
    bltz t4, .l837_5
    mv t6, t5
    j .l837_6
.l837_5:
    sub s0, t0, t1
    srl t6, t3, t6
    not s0, s0
    slli s1, t2, 1
    sll s0, s1, s0
    or t6, t6, s0
.l837_6:
    srai t4, t4, 31
    and t4, t4, t5
    or t4, t6, t4
    snez t4, t4
    addi t4, t4, -1
    and t4, t4, t1
    addi t6, t4, -32
    sll t5, t3, t4
    bltz t6, .l837_7
    mv t2, t5
    j .l837_8
.l837_7:
    sll t2, t2, t4
    not s0, t4
    srli t3, t3, 1
    srl t3, t3, s0
    or t2, t2, t3
.l837_8:
    srai t3, t6, 31
    and t3, t3, t5
    srli t1, t1, 1
    add a6, t4, a6
    bnez t1, .l837_4
    or a7, t3, t2
    seqz a7, a7
    add a6, a6, a7
    bnez a6, .l837_9
    j .l837_10
.l837_3:
    li a7, 32
    li t0, 64
    li t1, 32
    mv t3, a5
    mv t2, a4
.l837_11:
    neg t6, t1
    sub t4, a7, t1
    srl t5, t2, t6
    bltz t4, .l837_12
    mv t6, t5
    j .l837_13
.l837_12:
    sub s0, t0, t1
    srl t6, t3, t6
    not s0, s0
    slli s1, t2, 1
    sll s0, s1, s0
    or t6, t6, s0
.l837_13:
    srai t4, t4, 31
    and t4, t4, t5
    or t4, t6, t4
    snez t4, t4
    addi t4, t4, -1
    and t4, t4, t1
    addi t6, t4, -32
    sll t5, t3, t4
    bltz t6, .l837_14
    mv t2, t5
    j .l837_15
.l837_14:
    sll t2, t2, t4
    not s0, t4
    srli t3, t3, 1
    srl t3, t3, s0
    or t2, t2, t3
.l837_15:
    srai t3, t6, 31
    and t3, t3, t5
    srli t1, t1, 1
    add a6, t4, a6
    bnez t1, .l837_11
    or a7, t3, t2
    seqz a7, a7
    add a6, a6, a7
    addi a6, a6, 64
.l837_9:
    li a7, 64
    blt a6, a7, .l837_16
    addi a7, a6, -96
    sll a3, a5, a6
    bltz a7, .l837_17
    mv a0, a3
    j .l837_18
.l837_16:
    addi t0, a6, -32
    sll a7, a3, a6
    bltz t0, .l837_19
    mv a0, a7
    j .l837_20
.l837_17:
    not a0, a6
    srli a5, a5, 1
    srl a0, a5, a0
    sll a4, a4, a6
    or a0, a4, a0
.l837_18:
    srai a4, a7, 31
    and a3, a4, a3
    j .l837_10
.l837_19:
    not t1, a6
    srli a3, a3, 1
    srl a3, a3, t1
    sll a0, a0, a6
    or a0, a0, a3
.l837_20:
    srai a3, t0, 31
    and a3, a3, a7
    neg t1, a6
    li a7, 32
    sub a7, a7, a6
    srl t0, a4, t1
    bltz a7, .l837_21
    mv a4, t0
    j .l837_22
.l837_21:
    li t2, 64
    sub t2, t2, a6
    srl a5, a5, t1
    not t1, t2
    slli a4, a4, 1
    sll a4, a4, t1
    or a4, a5, a4
.l837_22:
    srai a5, a7, 31
    and a5, a5, t0
    or a0, a5, a0
    or a3, a4, a3
.l837_10:
    li a4, 16
    sub a5, a4, a6
    lw s0, 12(sp)
    lw s1, 8(sp)
    addi sp, sp, 16
.l837_1:
    lui a4, 4
    addi a4, a4, -1
    bge a5, a4, .l837_23
.l837_2:
    li a0, 0
    ret
.l837_23:
    lui a4, 1048572
    addi a4, a4, 1
    add a4, a5, a4
    li a6, 31
    and a1, a1, a2
    bgeu a4, a6, .l837_24
    lui a2, 4
    addi a4, a2, 30
    sub a4, a4, a5
    bltz a4, .l837_25
    srl a0, a0, a4
    bnez a1, .l837_26
    j .l837_27
.l837_24:
    seqz a0, a1
    lui a1, 524288
    sub a0, a1, a0
    ret
.l837_25:
    addi a2, a2, 62
    sub a2, a2, a5
    srl a3, a3, a2
    not a2, a2
    slli a0, a0, 1
    sll a0, a0, a2
    or a0, a3, a0
    beqz a1, .l837_27
.l837_26:
    neg a0, a0
.l837_27:
    ret

__fixtfdi:
    lw a1, 12(a0)
    lw a3, 8(a0)
    lw a4, 4(a0)
    slli a5, a1, 1
    srli a5, a5, 17
    lui a2, 524288
    beqz a5, .l838_0
    slli a0, a3, 15
    srli a4, a4, 17
    srli a3, a3, 17
    or a4, a0, a4
    slli a0, a1, 15
    or a0, a0, a3
    or a0, a0, a2
    mv a3, a4
    j .l838_1
.l838_0:
    lw a5, 0(a0)
    slli a0, a1, 16
    srli a0, a0, 16
    or a6, a3, a5
    or a7, a0, a4
    or a6, a6, a7
    beqz a6, .l838_2
    addi sp, sp, -16
    sw s0, 12(sp)
    sw s1, 8(sp)
    or a6, a3, a0
    beqz a6, .l838_3
    li a6, 0
    li a7, 32
    li t0, 64
    li t1, 32
    mv t3, a3
    mv t2, a0
.l838_4:
    neg t6, t1
    sub t4, a7, t1
    srl t5, t2, t6
    bltz t4, .l838_5
    mv t6, t5
    j .l838_6
.l838_5:
    sub s0, t0, t1
    srl t6, t3, t6
    not s0, s0
    slli s1, t2, 1
    sll s0, s1, s0
    or t6, t6, s0
.l838_6:
    srai t4, t4, 31
    and t4, t4, t5
    or t4, t6, t4
    snez t4, t4
    addi t4, t4, -1
    and t4, t4, t1
    addi t6, t4, -32
    sll t5, t3, t4
    bltz t6, .l838_7
    mv t2, t5
    j .l838_8
.l838_7:
    sll t2, t2, t4
    not s0, t4
    srli t3, t3, 1
    srl t3, t3, s0
    or t2, t2, t3
.l838_8:
    srai t3, t6, 31
    and t3, t3, t5
    srli t1, t1, 1
    add a6, t4, a6
    bnez t1, .l838_4
    or a7, t3, t2
    seqz a7, a7
    add a6, a6, a7
    bnez a6, .l838_9
    j .l838_10
.l838_3:
    li a7, 32
    li t0, 64
    li t1, 32
    mv t3, a5
    mv t2, a4
.l838_11:
    neg t6, t1
    sub t4, a7, t1
    srl t5, t2, t6
    bltz t4, .l838_12
    mv t6, t5
    j .l838_13
.l838_12:
    sub s0, t0, t1
    srl t6, t3, t6
    not s0, s0
    slli s1, t2, 1
    sll s0, s1, s0
    or t6, t6, s0
.l838_13:
    srai t4, t4, 31
    and t4, t4, t5
    or t4, t6, t4
    snez t4, t4
    addi t4, t4, -1
    and t4, t4, t1
    addi t6, t4, -32
    sll t5, t3, t4
    bltz t6, .l838_14
    mv t2, t5
    j .l838_15
.l838_14:
    sll t2, t2, t4
    not s0, t4
    srli t3, t3, 1
    srl t3, t3, s0
    or t2, t2, t3
.l838_15:
    srai t3, t6, 31
    and t3, t3, t5
    srli t1, t1, 1
    add a6, t4, a6
    bnez t1, .l838_11
    or a7, t3, t2
    seqz a7, a7
    add a6, a6, a7
    addi a6, a6, 64
.l838_9:
    li a7, 64
    blt a6, a7, .l838_16
    addi a7, a6, -96
    sll a3, a5, a6
    bltz a7, .l838_17
    mv a0, a3
    j .l838_18
.l838_16:
    addi t0, a6, -32
    sll a7, a3, a6
    bltz t0, .l838_19
    mv a0, a7
    j .l838_20
.l838_17:
    not a0, a6
    srli a5, a5, 1
    srl a0, a5, a0
    sll a4, a4, a6
    or a0, a4, a0
.l838_18:
    srai a4, a7, 31
    and a3, a4, a3
    j .l838_10
.l838_19:
    not t1, a6
    srli a3, a3, 1
    srl a3, a3, t1
    sll a0, a0, a6
    or a0, a0, a3
.l838_20:
    srai a3, t0, 31
    and a3, a3, a7
    neg t1, a6
    li a7, 32
    sub a7, a7, a6
    srl t0, a4, t1
    bltz a7, .l838_21
    mv a4, t0
    j .l838_22
.l838_21:
    li t2, 64
    sub t2, t2, a6
    srl a5, a5, t1
    not t1, t2
    slli a4, a4, 1
    sll a4, a4, t1
    or a4, a5, a4
.l838_22:
    srai a5, a7, 31
    and a5, a5, t0
    or a0, a5, a0
    or a3, a4, a3
.l838_10:
    li a4, 16
    sub a5, a4, a6
    lw s0, 12(sp)
    lw s1, 8(sp)
    addi sp, sp, 16
.l838_1:
    lui a4, 4
    addi a4, a4, -1
    bge a5, a4, .l838_23
.l838_2:
    li a0, 0
    li a1, 0
    ret
.l838_23:
    lui a4, 1048572
    addi a4, a4, 1
    add a4, a5, a4
    li a6, 63
    and a2, a1, a2
    bgeu a4, a6, .l838_24
    lui a4, 4
    addi a1, a4, 62
    sub a6, a1, a5
    srl a1, a0, a6
    addi a4, a4, 30
    sub a5, a4, a5
    srai a4, a5, 31
    bltz a5, .l838_25
    srl a0, a0, a5
    j .l838_26
.l838_24:
    seqz a0, a2
    lui a1, 524288
    sub a1, a1, a0
    j .l838_27
.l838_25:
    srl a3, a3, a6
    not a5, a6
    slli a0, a0, 1
    sll a0, a0, a5
    or a0, a3, a0
.l838_26:
    and a1, a4, a1
    beqz a2, .l838_28
    snez a2, a0
    add a1, a1, a2
    neg a1, a1
.l838_27:
    neg a0, a0
.l838_28:
    ret

__fixunstfsi:
    lw a1, 12(a0)
    lw a3, 8(a0)
    lw a4, 4(a0)
    slli a5, a1, 1
    srli a5, a5, 17
    beqz a5, .l839_0
    slli a0, a3, 15
    srli a4, a4, 17
    srli a3, a3, 17
    or a0, a0, a4
    slli a2, a1, 15
    or a2, a2, a3
    lui a3, 524288
    or a2, a2, a3
    mv a3, a0
    j .l839_1
.l839_0:
    lw a0, 0(a0)
    slli a2, a1, 16
    srli a2, a2, 16
    or a5, a3, a0
    or a6, a2, a4
    or a5, a5, a6
    beqz a5, .l839_2
    addi sp, sp, -16
    sw s0, 12(sp)
    or a5, a3, a2
    beqz a5, .l839_3
    li a5, 0
    li a6, 32
    li a7, 64
    li t0, 32
    mv t2, a3
    mv t1, a2
.l839_4:
    neg t5, t0
    sub t3, a6, t0
    srl t4, t1, t5
    bltz t3, .l839_5
    mv t5, t4
    j .l839_6
.l839_5:
    sub t6, a7, t0
    srl t5, t2, t5
    not t6, t6
    slli s0, t1, 1
    sll t6, s0, t6
    or t5, t5, t6
.l839_6:
    srai t3, t3, 31
    and t3, t3, t4
    or t3, t5, t3
    snez t3, t3
    addi t3, t3, -1
    and t3, t3, t0
    addi t5, t3, -32
    sll t4, t2, t3
    bltz t5, .l839_7
    mv t1, t4
    j .l839_8
.l839_7:
    sll t1, t1, t3
    not t6, t3
    srli t2, t2, 1
    srl t2, t2, t6
    or t1, t1, t2
.l839_8:
    srai t2, t5, 31
    and t2, t2, t4
    srli t0, t0, 1
    add a5, t3, a5
    bnez t0, .l839_4
    or a6, t2, t1
    seqz a6, a6
    add a5, a5, a6
    bnez a5, .l839_9
    j .l839_10
.l839_2:
    li a0, 0
    ret
.l839_3:
    li a6, 32
    li a7, 64
    li t0, 32
    mv t2, a0
    mv t1, a4
.l839_11:
    neg t5, t0
    sub t3, a6, t0
    srl t4, t1, t5
    bltz t3, .l839_12
    mv t5, t4
    j .l839_13
.l839_12:
    sub t6, a7, t0
    srl t5, t2, t5
    not t6, t6
    slli s0, t1, 1
    sll t6, s0, t6
    or t5, t5, t6
.l839_13:
    srai t3, t3, 31
    and t3, t3, t4
    or t3, t5, t3
    snez t3, t3
    addi t3, t3, -1
    and t3, t3, t0
    addi t5, t3, -32
    sll t4, t2, t3
    bltz t5, .l839_14
    mv t1, t4
    j .l839_15
.l839_14:
    sll t1, t1, t3
    not t6, t3
    srli t2, t2, 1
    srl t2, t2, t6
    or t1, t1, t2
.l839_15:
    srai t2, t5, 31
    and t2, t2, t4
    srli t0, t0, 1
    add a5, t3, a5
    bnez t0, .l839_11
    or a6, t2, t1
    seqz a6, a6
    add a5, a5, a6
    addi a5, a5, 64
.l839_9:
    li a6, 64
    blt a5, a6, .l839_16
    addi a6, a5, -96
    sll a3, a0, a5
    bltz a6, .l839_17
    mv a2, a3
    j .l839_18
.l839_16:
    addi a7, a5, -32
    sll a6, a3, a5
    bltz a7, .l839_19
    mv a2, a6
    j .l839_20
.l839_17:
    not a2, a5
    srli a0, a0, 1
    srl a0, a0, a2
    sll a2, a4, a5
    or a2, a2, a0
.l839_18:
    srai a0, a6, 31
    and a3, a0, a3
    j .l839_10
.l839_19:
    not t0, a5
    srli a3, a3, 1
    srl a3, a3, t0
    sll a2, a2, a5
    or a2, a2, a3
.l839_20:
    srai a3, a7, 31
    and a3, a3, a6
    neg t0, a5
    li a6, 32
    sub a6, a6, a5
    srl a7, a4, t0
    bltz a6, .l839_21
    mv a0, a7
    j .l839_22
.l839_21:
    li t1, 64
    sub t1, t1, a5
    srl a0, a0, t0
    not t0, t1
    slli a4, a4, 1
    sll a4, a4, t0
    or a0, a0, a4
.l839_22:
    srai a4, a6, 31
    and a4, a4, a7
    or a2, a4, a2
    or a3, a0, a3
.l839_10:
    li a0, 16
    sub a5, a0, a5
    lw s0, 12(sp)
    addi sp, sp, 16
.l839_1:
    li a0, 0
    bltz a1, .l839_23
    lui a1, 4
    addi a1, a1, -1
    blt a5, a1, .l839_23
    lui a0, 1048572
    addi a0, a0, 1
    add a1, a5, a0
    li a4, 31
    li a0, -1
    bltu a4, a1, .l839_23
    lui a0, 4
    addi a1, a0, 30
    sub a1, a1, a5
    bltz a1, .l839_24
    srl a0, a2, a1
.l839_23:
    ret
.l839_24:
    addi a0, a0, 62
    sub a0, a0, a5
    srl a1, a3, a0
    not a0, a0
    slli a2, a2, 1
    sll a0, a2, a0
    or a0, a1, a0
    ret

__fixunstfdi:
    lw a1, 12(a0)
    lw a3, 8(a0)
    lw a4, 4(a0)
    slli a5, a1, 1
    srli a5, a5, 17
    beqz a5, .l840_0
    slli a0, a3, 15
    srli a4, a4, 17
    srli a3, a3, 17
    or a0, a0, a4
    slli a2, a1, 15
    or a2, a2, a3
    lui a3, 524288
    or a2, a2, a3
    mv a3, a0
    j .l840_1
.l840_0:
    lw a0, 0(a0)
    slli a2, a1, 16
    srli a2, a2, 16
    or a5, a3, a0
    or a6, a2, a4
    or a5, a5, a6
    beqz a5, .l840_2
    addi sp, sp, -16
    sw s0, 12(sp)
    or a5, a3, a2
    beqz a5, .l840_3
    li a5, 0
    li a6, 32
    li a7, 64
    li t0, 32
    mv t2, a3
    mv t1, a2
.l840_4:
    neg t5, t0
    sub t3, a6, t0
    srl t4, t1, t5
    bltz t3, .l840_5
    mv t5, t4
    j .l840_6
.l840_5:
    sub t6, a7, t0
    srl t5, t2, t5
    not t6, t6
    slli s0, t1, 1
    sll t6, s0, t6
    or t5, t5, t6
.l840_6:
    srai t3, t3, 31
    and t3, t3, t4
    or t3, t5, t3
    snez t3, t3
    addi t3, t3, -1
    and t3, t3, t0
    addi t5, t3, -32
    sll t4, t2, t3
    bltz t5, .l840_7
    mv t1, t4
    j .l840_8
.l840_7:
    sll t1, t1, t3
    not t6, t3
    srli t2, t2, 1
    srl t2, t2, t6
    or t1, t1, t2
.l840_8:
    srai t2, t5, 31
    and t2, t2, t4
    srli t0, t0, 1
    add a5, t3, a5
    bnez t0, .l840_4
    or a6, t2, t1
    seqz a6, a6
    add a5, a5, a6
    bnez a5, .l840_9
    j .l840_10
.l840_2:
    li a0, 0
    li a1, 0
    ret
.l840_3:
    li a6, 32
    li a7, 64
    li t0, 32
    mv t2, a0
    mv t1, a4
.l840_11:
    neg t5, t0
    sub t3, a6, t0
    srl t4, t1, t5
    bltz t3, .l840_12
    mv t5, t4
    j .l840_13
.l840_12:
    sub t6, a7, t0
    srl t5, t2, t5
    not t6, t6
    slli s0, t1, 1
    sll t6, s0, t6
    or t5, t5, t6
.l840_13:
    srai t3, t3, 31
    and t3, t3, t4
    or t3, t5, t3
    snez t3, t3
    addi t3, t3, -1
    and t3, t3, t0
    addi t5, t3, -32
    sll t4, t2, t3
    bltz t5, .l840_14
    mv t1, t4
    j .l840_15
.l840_14:
    sll t1, t1, t3
    not t6, t3
    srli t2, t2, 1
    srl t2, t2, t6
    or t1, t1, t2
.l840_15:
    srai t2, t5, 31
    and t2, t2, t4
    srli t0, t0, 1
    add a5, t3, a5
    bnez t0, .l840_11
    or a6, t2, t1
    seqz a6, a6
    add a5, a5, a6
    addi a5, a5, 64
.l840_9:
    li a6, 64
    blt a5, a6, .l840_16
    addi a6, a5, -96
    sll a3, a0, a5
    bltz a6, .l840_17
    mv a2, a3
    j .l840_18
.l840_16:
    addi a7, a5, -32
    sll a6, a3, a5
    bltz a7, .l840_19
    mv a2, a6
    j .l840_20
.l840_17:
    not a2, a5
    srli a0, a0, 1
    srl a0, a0, a2
    sll a2, a4, a5
    or a2, a2, a0
.l840_18:
    srai a0, a6, 31
    and a3, a0, a3
    j .l840_10
.l840_19:
    not t0, a5
    srli a3, a3, 1
    srl a3, a3, t0
    sll a2, a2, a5
    or a2, a2, a3
.l840_20:
    srai a3, a7, 31
    and a3, a3, a6
    neg t0, a5
    li a6, 32
    sub a6, a6, a5
    srl a7, a4, t0
    bltz a6, .l840_21
    mv a0, a7
    j .l840_22
.l840_21:
    li t1, 64
    sub t1, t1, a5
    srl a0, a0, t0
    not t0, t1
    slli a4, a4, 1
    sll a4, a4, t0
    or a0, a0, a4
.l840_22:
    srai a4, a6, 31
    and a4, a4, a7
    or a2, a4, a2
    or a3, a0, a3
.l840_10:
    li a0, 16
    sub a5, a0, a5
    lw s0, 12(sp)
    addi sp, sp, 16
.l840_1:
    li a0, 0
    bltz a1, .l840_23
    lui a1, 4
    addi a4, a1, -1
    mv a1, a0
    blt a5, a4, .l840_24
    lui a0, 1048572
    addi a0, a0, 1
    add a4, a5, a0
    li a0, -1
    li a6, 63
    li a1, -1
    bltu a6, a4, .l840_24
    lui a0, 4
    addi a4, a0, 62
    addi a0, a0, 30
    sub a1, a0, a5
    sub a4, a4, a5
    bltz a1, .l840_25
    srl a0, a2, a1
    j .l840_26
.l840_23:
    mv a1, a0
    ret
.l840_25:
    srl a0, a3, a4
    not a3, a4
    slli a5, a2, 1
    sll a3, a5, a3
    or a0, a0, a3
.l840_26:
    srl a2, a2, a4
    srai a1, a1, 31
    and a1, a1, a2
.l840_24:
    ret

fabsl:
    lw a2, 12(a1)
    slli a2, a2, 1
    lw a3, 8(a1)
    lw a4, 4(a1)
    lw a1, 0(a1)
    srli a2, a2, 1
    sw a3, 8(a0)
    sw a4, 4(a0)
    sw a1, 0(a0)
    sw a2, 12(a0)
    ret

copysignl:
    lw a3, 0(a1)
    lw a4, 4(a1)
    lw a5, 8(a1)
    lw a1, 12(a1)
    lw a2, 12(a2)
    lui a6, 524288
    addi a6, a6, -1
    and a1, a1, a6
    li a7, 1
    add a6, a7, a6
    and a2, a2, a6
    or a1, a2, a1
    sw a5, 8(a0)
    sw a4, 4(a0)
    sw a3, 0(a0)
    sw a1, 12(a0)
    ret

truncl:
    lw a2, 12(a1)
    lw a4, 8(a1)
    lw a3, 4(a1)
    lw a1, 0(a1)
    not a5, a2
    lui a6, 524272
    and a7, a5, a6
    slli a5, a2, 1
    bnez a7, .l843_0
    srli a5, a5, 1
    beq a5, a6, .l843_1
    sltu a6, a6, a5
    beqz a6, .l843_2
    j .l843_3
.l843_0:
    srli a5, a5, 17
    lui a6, 4
    addi a7, a6, 110
    bltu a7, a5, .l843_4
    addi a6, a6, -2
    bltu a6, a5, .l843_5
    li a1, 0
    li a3, 0
    li a4, 0
    lui a5, 524288
    and a2, a2, a5
    j .l843_4
.l843_1:
    snez a6, a4
    bnez a6, .l843_3
.l843_2:
    or a6, a1, a3
    beqz a6, .l843_4
    lui a6, 524272
    xor a5, a5, a6
    or a5, a4, a5
    bnez a5, .l843_4
.l843_3:
    li a1, 0
    li a3, 0
    li a4, 0
    lui a2, 524280
    j .l843_4
.l843_5:
    li a6, 1
    lui a7, 4
    srli t1, a5, 4
    li t2, 1026
    addi t0, a7, 47
    bltu t2, t1, .l843_6
    li a7, 0
    li t1, 0
    sub a5, t0, a5
    sll a6, a6, a5
    addi a5, a5, -32
    srai t0, a5, 31
    and t2, t0, a6
    slti a5, a5, 0
    addi a5, a5, -1
    and t3, a5, a6
    j .l843_7
.l843_6:
    li t2, 0
    li t3, 0
    sub a5, t0, a5
    sll a6, a6, a5
    addi a5, a5, 32
    srai a7, a5, 31
    and a7, a7, a6
    slti a5, a5, 0
    addi a5, a5, -1
    and t1, a5, a6
.l843_7:
    or a5, a7, t1
    seqz a5, a5
    sub a6, t2, a5
    sltu a5, t2, a5
    sub a5, t3, a5
    not a5, a5
    not a6, a6
    and a4, a6, a4
    and a2, a5, a2
    snez a5, a7
    neg a6, t1
    sub a5, a6, a5
    neg a6, a7
    and a1, a6, a1
    and a3, a5, a3
.l843_4:
    sw a1, 0(a0)
    sw a3, 4(a0)
    sw a4, 8(a0)
    sw a2, 12(a0)
    ret

ceill:
    lw a2, 12(a1)
    lw a3, 8(a1)
    lw a4, 4(a1)
    lw a1, 0(a1)
    not a5, a2
    lui a7, 524272
    and a5, a5, a7
    slli a6, a2, 1
    bnez a5, .l844_0
    srli a5, a6, 1
    beq a5, a7, .l844_1
    sltu a6, a7, a5
    beqz a6, .l844_2
    j .l844_3
.l844_0:
    srli a7, a6, 17
    lui a5, 4
    addi t0, a5, 110
    bltu t0, a7, .l844_4
    li t0, -1
    addi t0, t0, 1
    seqz t0, t0
    lui t1, 524288
    addi t1, t1, -1
    add t0, t0, t1
    addi t1, a5, -2
    and a5, a2, t0
    bltu t1, a7, .l844_5
    srli a2, a3, 31
    or a2, a6, a2
    slli a3, a3, 1
    or a1, a3, a1
    or a2, a2, a4
    or a1, a1, a2
    seqz a1, a1
    snez a2, a5
    addi a2, a2, -1
    addi a1, a1, -1
    lui a3, 262128
    and a2, a2, a3
    and a1, a2, a1
    or a2, a1, a5
    li a1, 0
    li a4, 0
    li a3, 0
    j .l844_4
.l844_1:
    snez a6, a3
    bnez a6, .l844_3
.l844_2:
    or a6, a1, a4
    beqz a6, .l844_4
    lui a6, 524272
    xor a5, a5, a6
    or a5, a3, a5
    bnez a5, .l844_4
.l844_3:
    li a1, 0
    li a4, 0
    li a3, 0
    lui a2, 524280
    j .l844_4
.l844_5:
    li t1, 1
    lui a6, 4
    srli t0, a7, 4
    li t3, 1026
    addi t2, a6, 47
    bltu t3, t0, .l844_6
    li a6, 0
    li t0, 0
    sub a7, t2, a7
    sll t1, t1, a7
    addi a7, a7, -32
    srai t2, a7, 31
    and t3, t2, t1
    slti a7, a7, 0
    addi a7, a7, -1
    and t4, a7, t1
    j .l844_7
.l844_6:
    li t3, 0
    li t4, 0
    sub a6, t2, a7
    sll a7, t1, a6
    addi t0, a6, 32
    srai a6, t0, 31
    and a6, a6, a7
    slti t0, t0, 0
    addi t0, t0, -1
    and t0, t0, a7
.l844_7:
    or a7, a6, t0
    seqz t1, a7
    sub a7, t3, t1
    sltu t1, t3, t1
    sub t1, t4, t1
    seqz t2, a6
    sub t2, t0, t2
    addi t4, a6, -1
    snez a5, a5
    addi t5, a5, -1
    and t3, t5, t2
    and t2, t5, t4
    and a5, t5, t1
    add a1, t2, a1
    sltu t2, a1, t2
    add a4, t3, a4
    add a4, a4, t2
    and t4, t5, a7
    beq a4, t3, .l844_8
    sltu t2, a4, t3
.l844_8:
    add a3, t4, a3
    sltu t3, a3, t4
    add a2, a5, a2
    add a2, a2, t3
    add t2, a3, t2
    sltu a3, t2, a3
    add a2, a2, a3
    not a5, t1
    not a3, a7
    and a3, t2, a3
    and a2, a2, a5
    snez a5, a6
    neg a7, t0
    sub a5, a7, a5
    neg a6, a6
    and a1, a1, a6
    and a4, a4, a5
.l844_4:
    sw a1, 0(a0)
    sw a4, 4(a0)
    sw a3, 8(a0)
    sw a2, 12(a0)
    ret

floorl:
    lw a2, 12(a1)
    lw a3, 8(a1)
    lw a4, 4(a1)
    lw a1, 0(a1)
    not a5, a2
    lui a7, 524272
    and a5, a5, a7
    slli a6, a2, 1
    bnez a5, .l845_0
    srli a5, a6, 1
    beq a5, a7, .l845_1
    sltu a6, a7, a5
    beqz a6, .l845_2
    j .l845_3
.l845_0:
    srli a7, a6, 17
    lui a5, 4
    addi t0, a5, 110
    bltu t0, a7, .l845_4
    li t0, -1
    addi t0, t0, 1
    seqz t0, t0
    lui t1, 524288
    addi t1, t1, -1
    add t0, t0, t1
    addi t1, a5, -2
    and a5, a2, t0
    bltu t1, a7, .l845_5
    srli a7, a3, 31
    or a6, a6, a7
    slli a3, a3, 1
    or a1, a3, a1
    or a3, a6, a4
    or a1, a1, a3
    seqz a1, a1
    srai a2, a2, 31
    addi a1, a1, -1
    lui a3, 262128
    and a2, a2, a3
    and a1, a2, a1
    or a2, a1, a5
    li a1, 0
    li a4, 0
    li a3, 0
    j .l845_4
.l845_1:
    snez a6, a3
    bnez a6, .l845_3
.l845_2:
    or a6, a1, a4
    beqz a6, .l845_4
    lui a6, 524272
    xor a5, a5, a6
    or a5, a3, a5
    bnez a5, .l845_4
.l845_3:
    li a1, 0
    li a4, 0
    li a3, 0
    lui a2, 524280
    j .l845_4
.l845_5:
    li t1, 1
    lui a6, 4
    srli t0, a7, 4
    li t3, 1026
    addi t2, a6, 47
    bltu t3, t0, .l845_6
    li a6, 0
    li t0, 0
    sub a7, t2, a7
    sll t1, t1, a7
    addi a7, a7, -32
    srai t2, a7, 31
    and t3, t2, t1
    slti a7, a7, 0
    addi a7, a7, -1
    and t4, a7, t1
    j .l845_7
.l845_6:
    li t3, 0
    li t4, 0
    sub a6, t2, a7
    sll a7, t1, a6
    addi t0, a6, 32
    srai a6, t0, 31
    and a6, a6, a7
    slti t0, t0, 0
    addi t0, t0, -1
    and t0, t0, a7
.l845_7:
    or a7, a6, t0
    seqz t1, a7
    sub a7, t3, t1
    sltu t1, t3, t1
    sub t1, t4, t1
    seqz t2, a6
    sub t2, t0, t2
    addi t4, a6, -1
    seqz a5, a5
    addi t5, a5, -1
    and t3, t5, t2
    and t2, t5, t4
    and a5, t5, t1
    add a1, t2, a1
    sltu t2, a1, t2
    add a4, t3, a4
    add a4, a4, t2
    and t4, t5, a7
    beq a4, t3, .l845_8
    sltu t2, a4, t3
.l845_8:
    add a3, t4, a3
    sltu t3, a3, t4
    add a2, a5, a2
    add a2, a2, t3
    add t2, a3, t2
    sltu a3, t2, a3
    add a2, a2, a3
    not a5, t1
    not a3, a7
    and a3, t2, a3
    and a2, a2, a5
    snez a5, a6
    neg a7, t0
    sub a5, a7, a5
    neg a6, a6
    and a1, a1, a6
    and a4, a4, a5
.l845_4:
    sw a1, 0(a0)
    sw a4, 4(a0)
    sw a3, 8(a0)
    sw a2, 12(a0)
    ret

roundl:
    lw a2, 12(a1)
    lw a3, 8(a1)
    lw a4, 4(a1)
    lw a1, 0(a1)
    not a5, a2
    lui a6, 524272
    and a7, a5, a6
    slli a5, a2, 1
    bnez a7, .l846_0
    srli a5, a5, 1
    beq a5, a6, .l846_1
    sltu a6, a6, a5
    beqz a6, .l846_2
    j .l846_3
.l846_0:
    srli t3, a5, 17
    lui a6, 4
    addi a7, a6, 110
    bltu a7, t3, .l846_4
    addi a6, a6, -2
    bltu a6, t3, .l846_5
    li a6, -1
    srli a7, a3, 31
    slli a3, a3, 1
    addi a6, a6, 1
    seqz t0, a6
    lui t1, 524288
    addi t1, t1, -1
    add t0, t0, t1
    and a2, a2, t0
    or a5, a5, a7
    or a1, a3, a1
    or a4, a5, a4
    or a1, a1, a4
    seqz a1, a1
    lui a3, 4
    addi a3, a3, -2
    xor a3, t3, a3
    snez a3, a3
    addi a3, a3, -1
    addi a1, a1, -1
    lui a4, 262128
    and a3, a3, a4
    and a1, a3, a1
    or a2, a1, a2
    mv a3, a6
    li a1, 0
    li a4, 0
    j .l846_4
.l846_1:
    snez a6, a3
    bnez a6, .l846_3
.l846_2:
    or a6, a1, a4
    beqz a6, .l846_4
    lui a6, 524272
    xor a5, a5, a6
    or a5, a3, a5
    bnez a5, .l846_4
.l846_3:
    li a1, 0
    li a4, 0
    li a3, 0
    lui a2, 524280
    j .l846_4
.l846_5:
    li a5, 1
    lui a6, 4
    addi a7, a6, 46
    srli t0, t3, 4
    li t1, 1027
    sub t2, a7, t3
    bgeu t0, t1, .l846_6
    addi a6, t2, 1
    li t0, -1
    addi a7, t2, -31
    sll a6, t0, a6
    bltz a7, .l846_7
    sll t0, t0, a7
    j .l846_8
.l846_6:
    addi a7, t2, 65
    sll a7, a5, a7
    addi t0, t2, 33
    srai t1, t0, 31
    and a7, t1, a7
    sll t1, a5, t0
    slti t0, t0, 0
    addi t0, t0, -1
    and t1, t0, t1
    addi t0, a6, 110
    li a6, -1
    bne t3, t0, .l846_9
    li t3, 0
    li t4, 0
    li t5, 0
    li t0, -1
    j .l846_10
.l846_7:
    li t0, 30
    sub t0, t0, t2
    lui t1, 524288
    addi t1, t1, -1
    srl t0, t1, t0
    or t0, a6, t0
.l846_8:
    srai a7, a7, 31
    lui t1, 4
    addi t1, t1, 47
    and a6, a7, a6
    li a7, 0
    bne t3, t1, .l846_11
    li t1, 0
    j .l846_12
.l846_9:
    li t0, -1
.l846_12:
    li t3, 0
    li t4, 0
    sll t5, a5, t2
    addi t2, t2, 32
    srai a5, t2, 31
    and a5, a5, t5
    slti t2, t2, 0
    addi t2, t2, -1
    and t5, t2, t5
    j .l846_10
.l846_11:
    li t1, 0
    li t5, 0
    sll a5, a5, t2
    addi t2, t2, -32
    srai t3, t2, 31
    and t3, t3, a5
    slti t2, t2, 0
    addi t2, t2, -1
    and t4, t2, a5
    li a5, 0
.l846_10:
    add a1, a5, a1
    sltu a5, a1, a5
    add a4, t5, a4
    add a4, a4, a5
    beq a4, t5, .l846_13
    sltu a5, a4, t5
.l846_13:
    add a3, t3, a3
    sltu t2, a3, t3
    add a2, t4, a2
    add a2, a2, t2
    add a5, a3, a5
    sltu a3, a5, a3
    add a2, a2, a3
    and a3, a5, a6
    and a2, a2, t0
    snez a5, a7
    neg a6, t1
    sub a5, a6, a5
    neg a6, a7
    and a1, a1, a6
    and a4, a4, a5
.l846_4:
    sw a1, 0(a0)
    sw a4, 4(a0)
    sw a3, 8(a0)
    sw a2, 12(a0)
    ret

sqrtl:
    addi sp, sp, -80
    sw ra, 76(sp)
    sw s0, 72(sp)
    sw s1, 68(sp)
    sw s2, 64(sp)
    sw s3, 60(sp)
    sw s4, 56(sp)
    sw s5, 52(sp)
    sw s6, 48(sp)
    sw s7, 44(sp)
    lw a3, 12(a1)
    lw a2, 8(a1)
    slli a4, a3, 1
    srli a5, a4, 1
    lui a6, 524272
    mv s0, a0
    beq a5, a6, .l847_0
    sltu a0, a6, a5
    beqz a0, .l847_1
    j .l847_2
.l847_0:
    snez a0, a2
    bnez a0, .l847_2
.l847_1:
    lw a0, 4(a1)
    lw a1, 0(a1)
    or a6, a1, a0
    beqz a6, .l847_3
    lui a6, 524272
    xor a5, a5, a6
    or a5, a2, a5
    bnez a5, .l847_3
.l847_2:
    li a1, 0
    li a0, 0
    li a2, 0
    lui a3, 524280
.l847_4:
    sw a1, 0(s0)
    sw a0, 4(s0)
    sw a2, 8(s0)
    sw a3, 12(s0)
    lw ra, 76(sp)
    lw s0, 72(sp)
    lw s1, 68(sp)
    lw s2, 64(sp)
    lw s3, 60(sp)
    lw s4, 56(sp)
    lw s5, 52(sp)
    lw s6, 48(sp)
    lw s7, 44(sp)
    addi sp, sp, 80
    ret
.l847_3:
    lui a5, 524272
    xor a5, a3, a5
    or a5, a2, a5
    beqz a5, .l847_4
    srli a5, a2, 31
    or a4, a4, a5
    slli a5, a2, 1
    or a5, a5, a1
    or a4, a4, a0
    or a4, a5, a4
    beqz a4, .l847_4
    bltz a3, .l847_2
    srli a4, a3, 16
    beqz a4, .l847_5
    lui a5, 524288
    li a6, -1
    addi a5, a5, -1
    slli a7, a2, 15
    srli t0, a0, 17
    or a7, a7, t0
    srli a2, a2, 17
    slli a3, a3, 15
    or a2, a3, a2
    addi a6, a6, 1
    seqz a3, a6
    add a3, a5, a3
    or a3, a2, a3
    or a2, a7, a6
    srli a5, a1, 17
    slli a0, a0, 15
    or a0, a0, a5
    slli a1, a1, 15
    j .l847_6
.l847_5:
    slli a3, a3, 16
    srli a3, a3, 16
    or a4, a2, a1
    or a5, a3, a0
    or a4, a4, a5
    beqz a4, .l847_7
    or a4, a2, a3
    beqz a4, .l847_8
    li a4, 0
    li a5, 32
    li a6, 64
    li a7, 32
    mv t1, a2
    mv t0, a3
.l847_9:
    neg t4, a7
    sub t2, a5, a7
    srl t3, t0, t4
    bltz t2, .l847_10
    mv t4, t3
    j .l847_11
.l847_10:
    sub t5, a6, a7
    srl t4, t1, t4
    not t5, t5
    slli t6, t0, 1
    sll t5, t6, t5
    or t4, t4, t5
.l847_11:
    srai t2, t2, 31
    and t2, t2, t3
    or t2, t4, t2
    snez t2, t2
    addi t2, t2, -1
    and t2, t2, a7
    addi t4, t2, -32
    sll t3, t1, t2
    bltz t4, .l847_12
    mv t0, t3
    j .l847_13
.l847_12:
    sll t0, t0, t2
    not t5, t2
    srli t1, t1, 1
    srl t1, t1, t5
    or t0, t0, t1
.l847_13:
    srai t1, t4, 31
    and t1, t1, t3
    srli a7, a7, 1
    add a4, t2, a4
    bnez a7, .l847_9
    or a5, t1, t0
    seqz a5, a5
    add a4, a4, a5
    bnez a4, .l847_14
    j .l847_15
.l847_7:
    lui a4, 1048572
    addi a4, a4, 1
    j .l847_16
.l847_8:
    li a5, 32
    li a6, 64
    li a7, 32
    mv t1, a1
    mv t0, a0
.l847_17:
    neg t4, a7
    sub t2, a5, a7
    srl t3, t0, t4
    bltz t2, .l847_18
    mv t4, t3
    j .l847_19
.l847_18:
    sub t5, a6, a7
    srl t4, t1, t4
    not t5, t5
    slli t6, t0, 1
    sll t5, t6, t5
    or t4, t4, t5
.l847_19:
    srai t2, t2, 31
    and t2, t2, t3
    or t2, t4, t2
    snez t2, t2
    addi t2, t2, -1
    and t2, t2, a7
    addi t4, t2, -32
    sll t3, t1, t2
    bltz t4, .l847_20
    mv t0, t3
    j .l847_21
.l847_20:
    sll t0, t0, t2
    not t5, t2
    srli t1, t1, 1
    srl t1, t1, t5
    or t0, t0, t1
.l847_21:
    srai t1, t4, 31
    and t1, t1, t3
    srli a7, a7, 1
    add a4, t2, a4
    bnez a7, .l847_17
    or a5, t1, t0
    seqz a5, a5
    add a4, a4, a5
    addi a4, a4, 64
.l847_14:
    li a5, 64
    blt a4, a5, .l847_22
    addi a5, a4, -96
    sll a2, a1, a4
    bltz a5, .l847_23
    mv a3, a2
    j .l847_24
.l847_22:
    not a5, a4
    addi a6, a4, -32
    sll t0, a2, a4
    bltz a6, .l847_25
    mv a2, t0
    j .l847_26
.l847_23:
    not a3, a4
    srli a1, a1, 1
    srl a1, a1, a3
    sll a3, a0, a4
    or a3, a3, a1
.l847_24:
    li a1, 0
    li a0, 0
    srai a5, a5, 31
    and a2, a5, a2
    j .l847_15
.l847_25:
    srli a2, a2, 1
    srl a2, a2, a5
    sll a3, a3, a4
    or a2, a3, a2
.l847_26:
    srai a7, a6, 31
    neg t1, a4
    li a3, 32
    sub a3, a3, a4
    srl t2, a0, t1
    bltz a3, .l847_27
    mv t1, t2
    j .l847_28
.l847_27:
    li t3, 64
    sub t3, t3, a4
    srl t1, a1, t1
    not t3, t3
    slli t4, a0, 1
    sll t3, t4, t3
    or t1, t1, t3
.l847_28:
    and t0, a7, t0
    srai a3, a3, 31
    and a3, a3, t2
    sll t2, a1, a4
    bltz a6, .l847_29
    mv a0, t2
    j .l847_30
.l847_29:
    srli a1, a1, 1
    srl a1, a1, a5
    sll a0, a0, a4
    or a0, a0, a1
.l847_30:
    or a3, a3, a2
    or a2, t1, t0
    and a1, a7, t2
.l847_15:
    li a5, 16
    sub a4, a5, a4
.l847_6:
    lui a5, 1048572
    addi a5, a5, 1
    add a4, a4, a5
    andi a5, a4, 1
    bnez a5, .l847_16
    not a5, a4
    andi a5, a5, 1
    xori t0, a5, 31
    slli t2, a3, 1
    li a6, 64
    sub a6, a6, a5
    neg a7, a5
    li t1, 32
    sub t3, t1, a5
    not t1, a6
    bltz t3, .l847_31
    sll a6, a2, a7
    j .l847_32
.l847_31:
    sll a6, a3, a7
    srli t4, a2, 1
    srl t4, t4, t1
    or a6, a6, t4
.l847_32:
    srl a2, a2, a5
    sll t2, t2, t0
    srl t4, a1, a5
    slli t5, a0, 1
    sll t0, t5, t0
    or t0, t4, t0
    srl t4, a0, a5
    bltz t3, .l847_33
    sll a1, a1, a7
    j .l847_34
.l847_33:
    sll a0, a0, a7
    srli a1, a1, 1
    srl a1, a1, t1
    or a1, a0, a1
.l847_34:
    or a2, a2, t2
    srl a3, a3, a5
    or a0, a6, t4
    snez a1, a1
    or a1, t0, a1
.l847_16:
    li t5, 0
    li a5, 0
    li t1, 0
    li a6, 0
    li t4, 0
    li a7, 0
    li t2, 0
    li t0, 0
    li t3, 115
.l847_35:
    slli t6, t1, 2
    srli s1, a5, 30
    srli s2, t1, 30
    or t1, t6, s1
    slli a6, a6, 2
    or a6, a6, s2
    slli t6, t2, 2
    srli s1, a7, 30
    srli s2, t2, 30
    slli s3, t0, 2
    or s2, s3, s2
    or s1, t6, s1
    beq a6, s2, .l847_36
    sltu t6, a6, s2
    j .l847_37
.l847_36:
    sltu t6, t1, s1
.l847_37:
    slli s3, t5, 2
    srli s4, a3, 30
    or s3, s3, s4
    srli t5, t5, 30
    slli a5, a5, 2
    or a5, a5, t5
    srli t5, t4, 30
    slli s4, a7, 2
    or s4, s4, t5
    slli t5, t4, 2
    beq a5, s4, .l847_38
    sltu s5, s4, a5
    j .l847_39
.l847_38:
    sltu s5, t5, s3
.l847_39:
    xor s6, a6, s2
    xor s7, t1, s1
    or s6, s7, s6
    beqz s6, .l847_40
    xori s5, t6, 1
.l847_40:
    slli t6, t4, 1
    beqz s5, .l847_41
    beq a5, s4, .l847_42
    sltu s5, s4, a5
    j .l847_43
.l847_41:
    mv t5, s3
    j .l847_44
.l847_42:
    sltu s5, t5, s3
.l847_43:
    not s4, s4
    not t5, t5
    sltu s6, t1, s1
    sub a6, a6, s2
    sub a6, a6, s6
    sub t1, t1, s1
    xori s1, s5, 1
    sltu s2, t1, s1
    sub a6, a6, s2
    sub t1, t1, s1
    add t5, s3, t5
    sltu s1, t5, s3
    add a5, a5, s4
    add a5, a5, s1
    ori t6, t6, 1
.l847_44:
    srli s1, a2, 30
    slli a3, a3, 2
    or a3, a3, s1
    slli a2, a2, 2
    srli s1, a0, 30
    or a2, a2, s1
    srli s1, a1, 30
    slli a0, a0, 2
    or a0, a0, s1
    slli a1, a1, 2
    srli s1, t2, 31
    slli t0, t0, 1
    or t0, t0, s1
    slli t2, t2, 1
    srli s1, a7, 31
    or t2, t2, s1
    srli t4, t4, 31
    slli a7, a7, 1
    addi t3, t3, -1
    or a7, a7, t4
    mv t4, t6
    bnez t3, .l847_35
    slli a0, t2, 13
    srli a1, a7, 19
    or a0, a0, a1
    srli a1, t2, 19
    slli t0, t0, 13
    or a1, t0, a1
    srli a2, t6, 19
    slli a7, a7, 13
    or a2, a7, a2
    slli t6, t6, 13
    or a3, t5, t1
    or a5, a5, a6
    or a3, a3, a5
    snez a3, a3
    or a5, t6, a3
    srai a3, a4, 1
    lui a4, 4
    addi a4, a4, -1
    add a3, a3, a4
    sw a1, 28(sp)
    sw a0, 24(sp)
    sw a2, 36(sp)
    sw a5, 32(sp)
    mv a0, sp
    addi a4, sp, 24
    li a1, 0
    li a2, 0
    call __lasm_quad_pack
    lw a3, 12(sp)
    lw a2, 8(sp)
    lw a0, 4(sp)
    lw a1, 0(sp)
    j .l847_4
