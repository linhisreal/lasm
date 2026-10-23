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

fwrite:
    mv a4, a3
    mv a3, a1
    mv a5, a0
    li a1, 0
    mul t0, a2, a3
    li a7, 64
.l101_0:
    mv a6, a1
    bgeu a1, t0, .l101_1
    add a1, a5, a6
    sub a2, t0, a6
    mv a0, a4
    ecall
    add a1, a0, a6
    bgtz a0, .l101_0
.l101_1:
    beqz a3, .l101_2
    divu a0, a6, a3
    ret
.l101_2:
    li a0, 0
    ret

fputc:
    addi sp, sp, -16
    mv a3, a1
    sb a0, 15(sp)
    li a5, 1
    li a7, 64
    li a2, 1
.l102_0:
    mv a4, a5
    andi a0, a5, 1
    beqz a0, .l102_1
    li a5, 0
    addi a1, sp, 15
    mv a0, a3
    ecall
    bgtz a0, .l102_0
.l102_1:
    lbu a0, 15(sp)
    slli a4, a4, 31
    srai a4, a4, 31
    or a0, a4, a0
    addi sp, sp, 16
    ret

putc:
    addi sp, sp, -16
    mv a3, a1
    sb a0, 15(sp)
    li a5, 1
    li a7, 64
    li a2, 1
.l103_0:
    mv a4, a5
    andi a0, a5, 1
    beqz a0, .l103_1
    li a5, 0
    addi a1, sp, 15
    mv a0, a3
    ecall
    bgtz a0, .l103_0
.l103_1:
    lbu a0, 15(sp)
    slli a4, a4, 31
    srai a4, a4, 31
    or a0, a4, a0
    addi sp, sp, 16
    ret

putchar:
    addi sp, sp, -16
    sb a0, 15(sp)
    li a4, 1
    li a7, 64
    li a2, 1
.l104_0:
    mv a3, a4
    andi a0, a4, 1
    beqz a0, .l104_1
    li a4, 0
    addi a1, sp, 15
    li a0, 1
    ecall
    bgtz a0, .l104_0
.l104_1:
    lbu a0, 15(sp)
    slli a3, a3, 31
    srai a3, a3, 31
    or a0, a3, a0
    addi sp, sp, 16
    ret

fputs:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    sw s1, 4(sp)
    mv s0, a1
    mv s1, a0
    call strlen
    mv a3, a0
    li a1, 0
    li a7, 64
.l105_0:
    mv a4, a1
    bgeu a1, a3, .l105_1
    add a1, s1, a4
    sub a2, a3, a4
    mv a0, s0
    ecall
    add a1, a0, a4
    bgtz a0, .l105_0
.l105_1:
    xor a3, a3, a4
    seqz a0, a3
    addi a0, a0, -1
    ori a0, a0, 1
    lw ra, 12(sp)
    lw s0, 8(sp)
    lw s1, 4(sp)
    addi sp, sp, 16
    ret

fflush:
    li a0, 0
    ret

__lasm_put:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    sw s1, 4(sp)
    sw s2, 0(sp)
    mv s1, a0
    lw a4, 12(a0)
    lw a0, 4(a0)
    mv s0, a2
    mv a3, a1
    add a4, a4, a2
    sw a4, 12(s1)
    beqz a0, .l107_0
    lw s2, 8(s1)
    bltu s2, s0, .l107_1
    mv s2, s0
.l107_1:
    mv a1, a3
    mv a2, s2
    call memcpy
    lw a0, 4(s1)
    lw a1, 8(s1)
    add a0, a0, s2
    sw a0, 4(s1)
    sub a0, a1, s2
    sw a0, 8(s1)
    j .l107_2
.l107_0:
    lw a5, 16(s1)
    add a0, a5, s0
    li a6, 257
    bltu a0, a6, .l107_3
    lw a4, 0(s1)
    li t0, 0
    addi t1, s1, 20
    li a7, 64
.l107_4:
    bgeu t0, a5, .l107_5
    add a1, t1, t0
    sub a2, a5, t0
    mv a0, a4
    ecall
    add t0, a0, t0
    bgtz a0, .l107_4
.l107_5:
    li a5, 0
    sw zero, 16(s1)
.l107_3:
    bltu s0, a6, .l107_6
    lw a4, 0(s1)
    li a5, 0
    li a7, 64
.l107_7:
    bgeu a5, s0, .l107_2
    add a1, a3, a5
    sub a2, s0, a5
    mv a0, a4
    ecall
    add a5, a0, a5
    bgtz a0, .l107_7
    j .l107_2
.l107_6:
    add a0, s1, a5
    addi a0, a0, 20
    mv a1, a3
    mv a2, s0
    call memcpy
    lw a0, 16(s1)
    add a0, a0, s0
    sw a0, 16(s1)
.l107_2:
    lw ra, 12(sp)
    lw s0, 8(sp)
    lw s1, 4(sp)
    lw s2, 0(sp)
    addi sp, sp, 16
    ret

__lasm_repeat:
    addi sp, sp, -32
    sw ra, 28(sp)
    sw s0, 24(sp)
    sw s1, 20(sp)
    sw s2, 16(sp)
    sb a1, 15(sp)
    blez a2, .l108_0
    mv s0, a0
    addi s1, a2, 1
    li s2, 1
.l108_1:
    addi a1, sp, 15
    li a2, 1
    mv a0, s0
    call __lasm_put
    addi s1, s1, -1
    bltu s2, s1, .l108_1
.l108_0:
    lw ra, 28(sp)
    lw s0, 24(sp)
    lw s1, 20(sp)
    lw s2, 16(sp)
    addi sp, sp, 32
    ret

puts:
    addi sp, sp, -288
    sw ra, 284(sp)
    sw s0, 280(sp)
    mv s0, a0
    addi a0, sp, 8
    li a2, 272
    li a1, 0
    call memset
    li a0, 1
    sw a0, 4(sp)
    mv a0, s0
    call strlen
    mv a2, a0
    addi a0, sp, 4
    mv a1, s0
    call __lasm_put
    lui a0, %hi(.l109_0)
    addi a1, a0, %lo(.l109_0)
    addi a0, sp, 4
    li a2, 1
    call __lasm_put
    lw a4, 20(sp)
    lw a3, 4(sp)
    li a5, 0
    addi a6, sp, 24
    li a7, 64
.l109_1:
    bgeu a5, a4, .l109_2
    add a1, a6, a5
    sub a2, a4, a5
    mv a0, a3
    ecall
    add a5, a0, a5
    bgtz a0, .l109_1
.l109_2:
    lw a0, 16(sp)
    lw ra, 284(sp)
    lw s0, 280(sp)
    addi sp, sp, 288
    ret
    .section .rodata
.l109_0:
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
    mv s6, a0
    add a0, s3, s0
    add a0, a0, s6
    andi a1, s7, 1
    sub s4, s4, a0
    bnez a1, .l110_0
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
.l110_0:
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
    beqz a1, .l111_0
    lw a0, 16(a0)
    srli s4, a0, 31
    bgez a0, .l111_1
    andi a1, a3, 1
    bnez a1, .l111_1
    addi a1, sp, 48
    addi t0, sp, 60
    li a4, -2
.l111_2:
    mv a5, a1
.l111_3:
    lw a6, 0(a5)
    srli a3, a3, 1
    slli a7, a6, 31
    or a3, a7, a3
    sw a3, -4(a5)
    addi a5, a5, 4
    mv a3, a6
    bne a5, t0, .l111_3
    lw a3, 56(sp)
    srli a3, a3, 1
    sw a3, 56(sp)
    addi a6, a0, 1
    slti s4, a0, -1
    blt a4, a0, .l111_4
    lw a3, 44(sp)
    andi a5, a3, 1
    mv a0, a6
    beqz a5, .l111_2
    j .l111_4
.l111_0:
    li a0, 48
    sb a0, 0(s1)
    li a1, 1
    li a0, 1
    j .l111_5
.l111_1:
    mv a6, a0
.l111_4:
    sw a6, 28(sp)
    sw a2, 20(sp)
    li s8, 0
    li a0, 3
    lui a1, 244141
    addi s2, a1, -1536
    addi s5, sp, 44
    addi s6, sp, 60
.l111_6:
    mv s7, a0
    slli a0, a0, 2
    add a0, s5, a0
    lw s0, 0(a0)
    srli a0, s0, 16
    slli s9, s8, 2
    li a1, 0
    blez s8, .l111_7
    addi s11, sp, 60
    add s10, s11, s9
.l111_8:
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
    bne s11, s10, .l111_8
.l111_7:
    or a2, a0, a1
    beqz a2, .l111_9
    mv a2, s2
    li a3, 0
    call __umoddi3
    addi s8, s8, 1
    add s9, s6, s9
    sw a0, 0(s9)
.l111_9:
    slli a0, s0, 16
    srli a0, a0, 16
    slli s0, s8, 2
    li a1, 0
    blez s8, .l111_10
    addi s10, sp, 60
    add s9, s10, s0
.l111_11:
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
    bne s10, s9, .l111_11
.l111_10:
    or a2, a0, a1
    beqz a2, .l111_12
    mv a2, s2
    li a3, 0
    call __umoddi3
    addi s8, s8, 1
    add s0, s6, s0
    sw a0, 0(s0)
.l111_12:
    addi a0, s7, -1
    bnez s7, .l111_6
    beqz s4, .l111_13
    li a1, -12
    lw a2, 28(sp)
    neg a0, a2
    blt a1, a2, .l111_14
    lui a1, 59605
    addi s7, a1, -1455
    lui a1, 244141
    addi s3, a1, -1536
    lui a1, 56843
    addi s4, a1, 1715
.l111_15:
    mv s11, a0
    blez s8, .l111_16
    li a0, 0
    li a1, 0
    slli s0, s8, 2
    addi s9, sp, 60
    add s10, s9, s0
.l111_17:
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
    bne s9, s10, .l111_17
    sltu a2, s5, s3
    seqz a3, s6
    and a2, a3, a2
    bnez a2, .l111_16
    mv a2, s3
    li a3, 0
    call __umoddi3
    addi a1, sp, 60
    add s0, a1, s0
    sw a0, 0(s0)
    beq s6, s4, .l111_18
    sltu a0, s6, s4
    j .l111_19
.l111_18:
    lui a0, 685632
    sltu a0, s5, a0
.l111_19:
    addi s0, s8, 1
    bnez a0, .l111_20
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
    j .l111_16
.l111_20:
    mv s8, s0
.l111_16:
    addi a0, s11, -12
    li a1, 23
    blt a1, s11, .l111_15
.l111_14:
    li s0, 1
    beqz a0, .l111_21
    lw s7, 28(sp)
.l111_22:
    addi a0, a0, -1
    slli a1, s0, 2
    add s0, a1, s0
    bnez a0, .l111_22
    bgtz s8, .l111_23
    j .l111_24
.l111_13:
    li a0, 29
    lw a1, 28(sp)
    blt a1, a0, .l111_25
    lui a0, 244141
    addi s3, a0, -1536
    lui a0, 56843
    addi s4, a0, 1715
    li s11, 57
.l111_26:
    mv s0, a1
    blez s8, .l111_27
    li a0, 0
    li a1, 0
    slli s7, s8, 2
    addi s10, sp, 60
    add s9, s10, s7
.l111_28:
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
    bne s10, s9, .l111_28
    sltu a2, s5, s3
    seqz a3, s6
    and a2, a3, a2
    bnez a2, .l111_27
    mv a2, s3
    li a3, 0
    call __umoddi3
    addi a1, sp, 60
    add s7, a1, s7
    sw a0, 0(s7)
    beq s6, s4, .l111_29
    sltu a0, s6, s4
    j .l111_30
.l111_29:
    lui a0, 685632
    sltu a0, s5, a0
.l111_30:
    addi s7, s8, 1
    bnez a0, .l111_31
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
    j .l111_27
.l111_31:
    mv s8, s7
.l111_27:
    addi a1, s0, -29
    blt s11, s0, .l111_26
.l111_25:
    blez s8, .l111_32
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
.l111_33:
    lw a1, 0(s10)
    sll a0, a1, s9
    bltz s0, .l111_34
    mv a1, a0
    j .l111_35
.l111_34:
    srli a1, a1, 1
    lw a2, 24(sp)
    srl a1, a1, a2
.l111_35:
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
    bne s10, a0, .l111_33
    lui a0, 244141
    addi a2, a0, -1536
    sltu a0, s5, a2
    seqz a1, s6
    and a0, a1, a0
    beqz a0, .l111_36
    li s7, 0
    j .l111_37
.l111_21:
    lw s7, 28(sp)
    blez s8, .l111_24
.l111_23:
    li s3, 0
    li s4, 0
    slli s9, s8, 2
    addi s11, sp, 60
    add s10, s11, s9
    lui a0, 244141
    addi s7, a0, -1536
.l111_38:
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
    bne s11, s10, .l111_38
    lui a0, 244141
    addi a2, a0, -1536
    sltu a0, s5, a2
    seqz a1, s6
    and a0, a1, a0
    lw s7, 28(sp)
    bnez a0, .l111_37
    mv a0, s3
    mv a1, s4
    li a3, 0
    call __umoddi3
    addi a1, sp, 60
    add a2, a1, s9
    lui a1, 56843
    addi a1, a1, 1715
    sw a0, 0(a2)
    beq s6, a1, .l111_39
    sltu a0, a1, s6
    j .l111_40
.l111_32:
    li s7, 0
.l111_24:
    li a0, 0
    lw a2, 20(sp)
.l111_41:
    add a1, a0, s7
.l111_5:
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
.l111_36:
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
    beq s6, a1, .l111_42
    sltu a0, s6, a1
    j .l111_43
.l111_39:
    lui a0, 685632
    addi a0, a0, -1
    sltu a0, a0, s5
.l111_40:
    addi s2, s8, 1
    bnez a0, .l111_44
    j .l111_45
.l111_42:
    lui a0, 685632
    sltu a0, s5, a0
.l111_43:
    li s7, 0
    addi s2, s8, 1
    bnez a0, .l111_45
.l111_44:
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
.l111_37:
    mv s2, s8
.l111_45:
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
.l111_46:
    mv t2, s2
    addi s2, s2, -1
    slli t3, s2, 2
    add t3, a3, t3
    lw t4, 0(t3)
    mv t3, a1
.l111_47:
    mulhu t5, t4, a4
    srli t5, t5, 3
    mul t6, t5, a5
    sub t4, t4, t6
    ori t4, t4, 48
    sb t4, 0(t3)
    addi t3, t3, -1
    mv t4, t5
    bne t3, s0, .l111_47
    beqz a0, .l111_48
    li t4, 0
.l111_49:
    add t3, a6, t4
    sub t4, a0, t4
    addi t4, t4, 9
    mv t5, a0
.l111_50:
    lbu t6, 0(t3)
    addi a0, t5, 1
    add t5, s1, t5
    sb t6, 0(t5)
    addi t3, t3, 1
    mv t5, a0
    bne a0, t4, .l111_50
.l111_51:
    blt t1, t2, .l111_46
    j .l111_41
.l111_48:
    li t3, 0
.l111_52:
    mv t4, t3
    add t3, a6, t3
    lbu t3, 0(t3)
    bne t3, a7, .l111_49
    addi t3, t4, 1
    bltu t4, t0, .l111_52
    j .l111_51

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
    beqz a1, .l112_0
    lui a0, %hi(.l112_1)
    addi s2, a0, %lo(.l112_1)
    j .l112_2
.l112_0:
    andi a0, s1, 2
    bnez a0, .l112_3
    andi a0, s1, 4
    beqz a0, .l112_4
    lui a0, %hi(.l112_5)
    addi s2, a0, %lo(.l112_5)
    j .l112_2
.l112_3:
    lui a0, %hi(.l112_6)
    addi s2, a0, %lo(.l112_6)
    j .l112_2
.l112_4:
    lui a0, %hi(.l112_7)
    addi s2, a0, %lo(.l112_7)
.l112_2:
    lw a1, 24(a6)
    beqz a1, .l112_8
    li a2, 1
    andi a0, s1, 32
    beq a1, a2, .l112_9
    lui a1, %hi(.l112_10)
    addi a1, a1, %lo(.l112_10)
    lui a2, %hi(.l112_11)
    addi a5, a2, %lo(.l112_11)
    bnez a0, .l112_12
    j .l112_13
.l112_8:
    bgez s4, .l112_14
    li s4, 6
.l112_14:
    addi a1, sp, 28
    addi a2, sp, 16
    mv a0, a6
    call __lasm_digits
    lbu a1, 28(sp)
    mv s5, a0
    li a2, 103
    andi a0, s1, 8
    bne s6, a2, .l112_15
    seqz a2, s4
    add a2, s4, a2
    bge a2, s5, .l112_16
    addi a3, sp, 28
    add a3, a3, a2
    lbu a4, 0(a3)
    li a5, 53
    bne a4, a5, .l112_17
    lbu a3, -1(a3)
    addi a4, a2, 1
    andi a3, a3, 1
    bgeu a4, s5, .l112_18
    bnez a3, .l112_18
    addi a3, sp, 29
    li a4, 48
    mv a5, a2
.l112_19:
    add a6, a3, a5
    lbu a6, 0(a6)
    addi a7, a5, 2
    bge a7, s5, .l112_20
    addi a5, a5, 1
    beq a6, a4, .l112_19
.l112_20:
    addi a3, a6, -48
    snez a3, a3
    j .l112_18
.l112_9:
    lui a1, %hi(.l112_21)
    addi a1, a1, %lo(.l112_21)
    lui a2, %hi(.l112_22)
    addi a5, a2, %lo(.l112_22)
    beqz a0, .l112_13
.l112_12:
    mv a5, a1
.l112_13:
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
.l112_15:
    lw s7, 16(sp)
    li a3, 101
    beq s6, a3, .l112_23
    li a2, 48
    bne a1, a2, .l112_23
    li s6, 0
    j .l112_24
.l112_23:
    addi a2, s4, 1
    mv a4, a2
    beq s6, a3, .l112_25
    add a4, s7, s4
.l112_25:
    mv a3, a4
    blt a4, s5, .l112_26
    mv a3, s5
.l112_26:
    bge a4, s5, .l112_27
    bltz a3, .l112_28
    addi a4, sp, 28
    add a4, a4, a3
    lbu a5, 0(a4)
    li a6, 53
    bne a5, a6, .l112_29
    beqz a3, .l112_30
    lbu a4, -1(a4)
    andi a4, a4, 1
    j .l112_31
.l112_27:
    mv a3, s5
    j .l112_32
.l112_17:
    sltiu a3, a4, 54
    xori a3, a3, 1
.l112_18:
    mv s5, a2
    beqz a3, .l112_16
    addi a3, sp, 28
    add a3, a2, a3
    addi a3, a3, -1
    li a4, 57
    li a5, 48
    mv a6, a2
.l112_33:
    lbu a7, 0(a3)
    bne a7, a4, .l112_34
    addi a6, a6, -1
    sb a5, 0(a3)
    addi a3, a3, -1
    bnez a6, .l112_33
    li a3, 49
    sb a3, 28(sp)
    blez a2, .l112_35
    addi a3, sp, 29
    add a4, a3, a2
    li a5, 48
.l112_36:
    sb a5, 0(a3)
    addi a3, a3, 1
    bne a3, a4, .l112_36
.l112_35:
    lw a3, 16(sp)
    addi s5, a2, 1
    addi a3, a3, 1
    sw a3, 16(sp)
    j .l112_16
.l112_34:
    addi a7, a7, 1
    sb a7, 0(a3)
    mv s5, a2
.l112_16:
    blt s5, a2, .l112_37
    mv s5, a2
.l112_37:
    bnez a0, .l112_38
    li a3, 2
    blt s5, a3, .l112_38
    addi a4, sp, 27
    li a5, 48
.l112_39:
    add a6, a4, s5
    lbu a6, 0(a6)
    bne a6, a5, .l112_38
    addi s5, s5, -1
    addi a6, s5, 1
    bltu a3, a6, .l112_39
    li s5, 1
.l112_38:
    mv a3, s5
    beqz a0, .l112_40
    mv a3, a2
.l112_40:
    lw s7, 16(sp)
    li a4, -3
    addi s4, a3, -1
    blt s7, a4, .l112_41
    blt a2, s7, .l112_41
    li s6, 0
    slt a1, s7, a3
    sub a2, a3, s7
    neg a1, a1
    and s4, a1, a2
    j .l112_24
.l112_28:
    li a3, 0
    li a4, 48
    sb a4, 28(sp)
    j .l112_32
.l112_29:
    sltiu a4, a5, 54
    xori a4, a4, 1
    j .l112_42
.l112_30:
    li a4, 0
.l112_31:
    addi a5, a3, 1
    bge a5, s5, .l112_42
    bnez a4, .l112_42
    addi a4, sp, 29
    li a5, 48
    mv a6, a3
.l112_43:
    add a7, a4, a6
    lbu a7, 0(a7)
    addi t0, a6, 2
    bge t0, s5, .l112_44
    addi a6, a6, 1
    beq a7, a5, .l112_43
.l112_44:
    addi a4, a7, -48
    snez a4, a4
.l112_42:
    beqz a4, .l112_32
    beqz a3, .l112_45
    addi a4, sp, 28
    add a4, a3, a4
    addi a4, a4, -1
    li a5, 57
    li a6, 48
    mv a7, a3
.l112_46:
    lbu t0, 0(a4)
    bne t0, a5, .l112_47
    addi a7, a7, -1
    sb a6, 0(a4)
    addi a4, a4, -1
    bnez a7, .l112_46
    li a4, 49
    sb a4, 28(sp)
    beqz a3, .l112_48
    mv a5, a3
    bgtz a3, .l112_49
    li a5, 1
.l112_49:
    addi a4, sp, 29
    add a5, a4, a5
    li a6, 48
.l112_50:
    sb a6, 0(a4)
    addi a4, a4, 1
    bne a4, a5, .l112_50
    j .l112_48
.l112_45:
    li a4, 49
    sb a4, 28(sp)
.l112_48:
    addi s7, s7, 1
    addi a3, a3, 1
    j .l112_32
.l112_47:
    addi t0, t0, 1
    sb t0, 0(a4)
.l112_32:
    li a4, 101
    bne s6, a4, .l112_51
    blt a3, a2, .l112_52
    mv a3, a2
.l112_52:
    mv s5, a3
.l112_41:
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
.l112_53:
    mv a7, a2
    mulhu a2, a2, a4
    srli a2, a2, 3
    mul t0, a2, a5
    sub t0, a7, t0
    ori t0, t0, 48
    sb t0, 1(a1)
    addi a3, a3, 1
    addi a1, a1, 1
    beqz a3, .l112_53
    addi a7, a7, -10
    bltu a7, a6, .l112_53
    addi a3, a3, 3
    li s6, 2
    addi a2, sp, 20
.l112_54:
    lbu a4, 0(a1)
    add a5, a2, s6
    addi s6, s6, 1
    sb a4, 0(a5)
    addi a1, a1, -1
    bne s6, a3, .l112_54
    li s7, 1
    j .l112_24
.l112_51:
    li s6, 0
    mv s5, a3
.l112_24:
    or s8, s4, a0
    snez s9, s8
    mv s10, s7
    bgtz s7, .l112_55
    li s10, 1
.l112_55:
    mv a0, s2
    call strlen
    add a1, s6, s4
    add a1, a1, s9
    add a0, s10, a0
    andi s9, s1, 17
    sub a0, s3, a0
    sub s3, a0, a1
    bnez s9, .l112_56
    li a1, 32
    mv a0, s0
    mv a2, s3
    call __lasm_repeat
.l112_56:
    mv a0, s2
    call strlen
    mv a2, a0
    mv a0, s0
    mv a1, s2
    call __lasm_put
    li a0, 16
    bne s9, a0, .l112_57
    li a1, 48
    mv a0, s0
    mv a2, s3
    call __lasm_repeat
.l112_57:
    blez s7, .l112_58
    mv s2, s5
    blt s5, s7, .l112_59
    mv s2, s7
.l112_59:
    addi a1, sp, 28
    mv a0, s0
    mv a2, s2
    call __lasm_put
    sub a2, s7, s2
    li a1, 48
    mv a0, s0
    call __lasm_repeat
    beqz s8, .l112_60
.l112_61:
    lui a0, %hi(.l112_62)
    addi a1, a0, %lo(.l112_62)
    li a2, 1
    mv a0, s0
    call __lasm_put
.l112_60:
    neg a0, s7
    srai a1, s7, 31
    and s2, a1, a0
    blt s2, s4, .l112_63
    mv s2, s4
.l112_63:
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
    blt s5, s2, .l112_64
    mv s5, s2
.l112_64:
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
    beqz s1, .l112_65
    li a1, 32
    mv a0, s0
    mv a2, s3
    call __lasm_repeat
.l112_65:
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
.l112_58:
    lui a0, %hi(.l112_66)
    addi a1, a0, %lo(.l112_66)
    li a2, 1
    mv a0, s0
    call __lasm_put
    bnez s8, .l112_61
    j .l112_60
    .section .rodata
.l112_1:
    .asciz "-"
.l112_5:
    .asciz " "
.l112_6:
    .asciz "+"
.l112_7:
    .zero 1
.l112_10:
    .asciz "NAN"
.l112_11:
    .asciz "nan"
.l112_21:
    .asciz "INF"
.l112_22:
    .asciz "inf"
.l112_62:
    .asciz "."
.l112_66:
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
    beqz a2, .l113_0
    lui a0, %hi(.l113_1)
    addi a0, a0, %lo(.l113_1)
    j .l113_2
.l113_0:
    lui a0, %hi(.l113_3)
    addi a0, a0, %lo(.l113_3)
.l113_2:
    lw a5, 20(a1)
    andi a6, s1, 6
    or a6, a5, a6
    sw zero, 48(sp)
    beqz a6, .l113_4
    andi a7, s1, 2
    li a6, 32
    beqz a7, .l113_5
    li a6, 43
.l113_5:
    beqz a5, .l113_6
    li a6, 45
.l113_6:
    sb a6, 48(sp)
    li a5, 1
    j .l113_7
.l113_4:
    li a5, 0
.l113_7:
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
    beqz a5, .l113_8
    li a6, 112
.l113_8:
    srli a5, a6, 3
    andi a5, a5, 12
    add a5, a1, a5
    lw a5, 0(a5)
    li t0, 0
    srl t1, a5, a6
    andi a7, t1, 15
    addi a5, a1, 16
    mv t2, a1
.l113_9:
    lw t3, 0(t2)
    snez t3, t3
    addi t2, t2, 4
    or t0, t0, t3
    bne t2, a5, .l113_9
    srli a5, a6, 2
    addi t2, a6, -4
    addi t3, sp, 19
    add t4, t3, a5
.l113_10:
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
    bne t3, t4, .l113_10
    bltz a4, .l113_11
    bge a4, a5, .l113_12
    addi t2, sp, 19
    add t2, t2, a4
    beqz a4, .l113_13
    lbu t1, -1(t2)
.l113_13:
    andi t1, t1, 1
    lbu t2, 0(t2)
    addi t4, a4, 1
    bgeu t4, a5, .l113_14
    li t3, 0
    addi t5, sp, 19
    add t4, t5, t4
    add a5, t5, a5
.l113_15:
    lbu t5, 0(t4)
    addi t4, t4, 1
    or t3, t3, t5
    bne t4, a5, .l113_15
    snez a5, t3
    j .l113_16
.l113_11:
    addi t1, sp, 18
.l113_17:
    beqz a5, .l113_12
    add t2, t1, a5
    lbu t3, 0(t2)
    addi t2, a5, -1
    mv a5, t2
    beqz t3, .l113_17
    addi a5, t2, 1
.l113_12:
    beqz t0, .l113_18
.l113_19:
    lw a1, 16(a1)
    add a6, a1, a6
    j .l113_20
.l113_14:
    li a5, 0
.l113_16:
    li t3, 8
    bltu t3, t2, .l113_21
    bne t2, t3, .l113_22
    snez t1, t1
    or a5, a5, t1
    beqz a5, .l113_22
.l113_21:
    beqz a4, .l113_23
    addi t1, sp, 18
    li t2, 15
    mv a5, a4
.l113_24:
    add t3, t1, a5
    lbu t4, 0(t3)
    bne t4, t2, .l113_25
    addi a5, a5, -1
    sb zero, 0(t3)
    bnez a5, .l113_24
.l113_23:
    addi a7, a7, 1
    j .l113_22
.l113_25:
    addi t4, t4, 1
    addi t1, sp, 19
    add a5, t1, a5
    sb t4, -1(a5)
.l113_22:
    mv a5, a4
    bnez t0, .l113_19
.l113_18:
    li a6, 0
.l113_20:
    addi a1, a7, -16
    seqz t0, a1
    li t1, 16
    li a1, 1
    bne a7, t1, .l113_26
    li a7, 1
    j .l113_27
.l113_26:
    andi a7, a7, 15
.l113_27:
    add a7, a0, a7
    lbu t1, 0(a7)
    slli a7, t0, 2
    sb t1, 52(sp)
    bgtz a4, .l113_28
    andi t0, s1, 8
    or t0, a5, t0
    beqz t0, .l113_29
.l113_28:
    li a1, 46
    sb a1, 53(sp)
    li a1, 2
.l113_29:
    add a6, a6, a7
    blez a5, .l113_30
    add a7, a5, a1
    addi t0, sp, 19
    addi t1, sp, 52
.l113_31:
    lbu t2, 0(t0)
    add t2, a0, t2
    lbu t2, 0(t2)
    addi s2, a1, 1
    add a1, t1, a1
    sb t2, 0(a1)
    addi t0, t0, 1
    mv a1, s2
    bne s2, a7, .l113_31
    j .l113_32
.l113_30:
    mv s2, a1
.l113_32:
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
.l113_33:
    mv t1, a7
    mulhu a7, a7, a2
    srli a7, a7, 3
    mul t2, a7, a6
    sub t2, t1, t2
    ori t2, t2, 48
    sb t2, 1(a0)
    addi a0, a0, 1
    addi a1, a1, 1
    bltu t0, t1, .l113_33
    mv a2, a5
    blt a4, a5, .l113_34
    mv a2, a4
.l113_34:
    add a2, s2, a2
    add a3, a5, a3
    sub a2, a2, a3
    addi s4, a2, 2
    addi a1, a1, 3
    li s3, 2
    addi a2, sp, 11
.l113_35:
    lbu a3, 0(a0)
    add a6, a2, s3
    addi s3, s3, 1
    sb a3, 0(a6)
    addi a0, a0, -1
    addi s4, s4, 1
    bne s3, a1, .l113_35
    slt a0, a5, a4
    sub s5, a4, a5
    neg s7, a0
    addi a0, sp, 48
    call strlen
    neg a1, s4
    andi s6, s1, 17
    sub s4, a1, a0
    bnez s6, .l113_36
    li a1, 32
    mv a0, s0
    mv a2, s4
    call __lasm_repeat
.l113_36:
    and s5, s7, s5
    addi a0, sp, 48
    call strlen
    mv a2, a0
    addi a1, sp, 48
    mv a0, s0
    call __lasm_put
    li a0, 16
    bne s6, a0, .l113_37
    li a1, 48
    mv a0, s0
    mv a2, s4
    call __lasm_repeat
.l113_37:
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
    beqz s1, .l113_38
    li a1, 32
    mv a0, s0
    mv a2, s4
    call __lasm_repeat
.l113_38:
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
.l113_1:
    .asciz "0123456789ABCDEF"
.l113_3:
    .asciz "0123456789abcdef"
    .balign 4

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
    li s3, 42
    li s6, 32
    li s1, 107
    li s0, 76
    li a2, 37
    lui a0, %hi(.l114_0)
    addi a0, a0, %lo(.l114_0)
    sw a0, 8(sp)
    lui a0, 8
    addi a0, a0, -1
    sw a0, 28(sp)
    lui a0, 1048572
    addi a0, a0, -111
    sw a0, 24(sp)
    lui a0, %hi(.l114_1)
    addi a0, a0, %lo(.l114_1)
    sw a0, 16(sp)
    lui a0, 838861
    addi a0, a0, -819
    sw a0, 32(sp)
    lui a0, 9
    addi a0, a0, 193
    sw a0, 44(sp)
    lui a0, %hi(.l114_2)
    addi a0, a0, %lo(.l114_2)
    sw a0, 4(sp)
    lui a0, %hi(.l114_3)
    addi a0, a0, %lo(.l114_3)
    sw a0, 20(sp)
    lui a0, 16
    addi a0, a0, -1
    sw a0, 36(sp)
    lui a0, %hi(.l114_4)
    addi a0, a0, %lo(.l114_4)
    sw a0, 12(sp)
    lui a0, %hi(.l114_5)
    addi a0, a0, %lo(.l114_5)
    sw a0, 40(sp)
    li s4, 115
    li s2, 108
    li s11, 116
.l114_6:
    li s10, 0
    addi s7, s8, 2
    mv s9, s8
.l114_7:
    lbu a0, 0(s9)
    beqz a0, .l114_8
    beq a0, a2, .l114_8
    addi s9, s9, 1
    addi s10, s10, 1
    addi s7, s7, 1
    j .l114_7
.l114_8:
    lw a0, 64(sp)
    mv a1, s8
    mv a2, s10
    call __lasm_put
    lbu a0, 0(s9)
    beqz a0, .l114_9
    li t0, 37
    li s5, 0
    lw a6, 56(sp)
    li a2, 35
    li a7, 10
    li a5, 106
    li a3, 48
    li t2, 113
    li t3, 122
    li a4, 45
    li t1, 43
.l114_10:
    lbu a1, -1(s7)
    bge s3, a1, .l114_11
    beq a1, a3, .l114_12
    li a0, 1
    beq a1, a4, .l114_13
    bne a1, t1, .l114_14
    li a0, 2
    j .l114_13
.l114_11:
    beq a1, s6, .l114_15
    bne a1, a2, .l114_16
    li a0, 8
    j .l114_13
.l114_15:
    li a0, 4
    j .l114_13
.l114_12:
    li a0, 16
.l114_13:
    or s5, a0, s5
    addi s7, s7, 1
    j .l114_10
.l114_16:
    bne a1, s3, .l114_14
    li t1, 48
    lw a0, 0(a6)
    addi a1, a0, 4
    sw a1, 0(a6)
    lw a0, 0(a0)
    srai a2, a0, 31
    xor a3, a0, a2
    lbu a1, 0(s7)
    sub s6, a3, a2
    srli a0, a0, 31
    or s5, a0, s5
    j .l114_17
.l114_14:
    li t1, 48
    li s6, 0
    addi s7, s7, -1
.l114_17:
    addi a0, a1, -48
    li a2, 9
    bltu a2, a0, .l114_18
.l114_19:
    mul a0, s6, a7
    add a2, a0, a1
    lbu a1, 1(s7)
    addi a0, s7, 1
    addi a3, a1, -48
    addi s6, a2, -48
    mv s7, a0
    bltu a3, a7, .l114_19
    j .l114_20
.l114_18:
    mv a0, s7
.l114_20:
    li s7, -1
    li a2, 46
    bne a1, a2, .l114_21
    lbu a1, 1(a0)
    bne a1, s3, .l114_22
    lw a1, 0(a6)
    addi a2, a1, 4
    sw a2, 0(a6)
    lw s7, 0(a1)
    lbu a1, 2(a0)
    addi a2, a0, 2
    j .l114_23
.l114_22:
    li s7, 0
    addi a2, a0, 1
.l114_23:
    addi a0, a1, -48
    li a3, 9
    bltu a3, a0, .l114_24
.l114_25:
    mul a0, s7, a7
    add a3, a0, a1
    lbu a1, 1(a2)
    addi a0, a2, 1
    addi a4, a1, -48
    addi s7, a3, -48
    mv a2, a0
    bltu a4, a7, .l114_25
    j .l114_21
.l114_24:
    mv a0, a2
.l114_21:
    li a3, 4
    li a4, 104
.l114_26:
    andi a2, a1, 255
    bge s1, a2, .l114_27
    blt s4, a2, .l114_28
    beq a2, s2, .l114_29
    beq a2, t2, .l114_30
    j .l114_31
.l114_27:
    beq a2, s0, .l114_32
    beq a2, a4, .l114_33
    bne a2, a5, .l114_31
.l114_30:
    li a3, 8
    j .l114_34
.l114_28:
    beq a2, s11, .l114_35
    bne a2, t3, .l114_31
.l114_35:
    li a3, 4
    j .l114_34
.l114_29:
    li a2, 4
    beq a3, a2, .l114_36
    li a2, 8
.l114_36:
    lbu a1, 1(a0)
    mv a3, a2
    bne a1, s2, .l114_37
    li a3, 8
.l114_37:
    bne a1, s2, .l114_34
    addi a0, a0, 1
    j .l114_34
.l114_33:
    srli a1, a3, 31
    add a1, a3, a1
    srai a3, a1, 1
    j .l114_34
.l114_32:
    li a3, 16
.l114_34:
    lbu a1, 1(a0)
    addi a0, a0, 1
    j .l114_26
.l114_31:
    sb zero, 134(sp)
    addi a2, a2, -65
    sh zero, 132(sp)
    li a5, 6
    bltu a5, a2, .l114_38
    srl a2, t2, a2
    andi a2, a2, 1
    beqz a2, .l114_38
    ori s5, s5, 32
    addi a1, a1, 32
.l114_38:
    andi a2, a1, 255
    addi a5, a0, 1
    sw a5, 60(sp)
    blt a4, a2, .l114_39
    li a4, 98
    bge a4, a2, .l114_40
    addi a4, a2, -101
    li a5, 3
    bltu a4, a5, .l114_41
    li a4, 99
    beq a2, a4, .l114_42
    li a4, 100
    beq a2, a4, .l114_43
    j .l114_44
.l114_39:
    addi a4, a2, -105
    li a5, 15
    bltu a5, a4, .l114_44
    lw a5, 44(sp)
    srl a5, a5, a4
    andi a5, a5, 1
    beqz a5, .l114_45
.l114_43:
    li a0, 112
    bne a2, a0, .l114_46
    lw a0, 0(a6)
    addi a4, a0, 4
    sw a4, 0(a6)
    lw a0, 0(a0)
    beqz a0, .l114_47
    lw a4, 36(sp)
    li a5, 2
    beq a3, a5, .l114_48
    li a4, 255
.l114_48:
    li s8, 0
    ori s5, s5, 8
    slti a3, a3, 4
    addi a3, a3, -1
    or a3, a3, a4
    and a0, a3, a0
    addi a6, sp, 68
    j .l114_49
.l114_40:
    li a4, 96
    blt a4, a2, .l114_50
    beq a2, t0, .l114_51
    li a4, 88
    beq a2, a4, .l114_43
    bnez a2, .l114_44
    j .l114_9
.l114_46:
    lw a0, 0(a6)
    li a4, 8
    blt a3, a4, .l114_52
    addi a0, a0, 7
    andi a0, a0, -8
    addi a4, a0, 8
    sw a4, 0(a6)
    lw a4, 4(a0)
    lw a0, 0(a0)
    j .l114_53
.l114_45:
    li a1, 5
    beq a4, a1, .l114_54
    bne a4, a7, .l114_44
    lw a0, 0(a6)
    addi a1, a0, 4
    sw a1, 0(a6)
    lw s8, 4(sp)
    li a1, 5
    bltu a1, s7, .l114_55
    lw s8, 20(sp)
.l114_55:
    lw a0, 0(a0)
    beqz a0, .l114_56
    mv s8, a0
.l114_56:
    mv a0, s8
    bltz s7, .l114_57
    mv a1, s7
    call strnlen
    j .l114_58
.l114_50:
    li a4, 97
    beq a2, a4, .l114_41
    li a4, 98
    beq a2, a4, .l114_43
.l114_44:
    add s8, s8, s10
    sub a2, a0, s8
    addi a2, a2, 1
    lw a0, 64(sp)
    mv a1, s9
    j .l114_59
.l114_41:
    lw a0, 0(a6)
    li a1, 16
    bne a3, a1, .l114_60
    addi a1, a0, 4
    sw a1, 0(a6)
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
    bne a1, t0, .l114_61
    or a4, a6, a4
    or a4, a4, a5
    or a4, a3, a4
    snez a4, a4
    addi a4, a4, 1
    j .l114_62
.l114_52:
    addi a4, a0, 4
    sw a4, 0(a6)
    lw a0, 0(a0)
    li a4, 0
.l114_53:
    addi a6, sp, 68
    li a5, 105
    beq a2, a5, .l114_63
    li a5, 100
    bne a2, a5, .l114_64
.l114_63:
    li a5, 7
    blt a5, a3, .l114_65
    li a4, 4
    beq a3, a4, .l114_66
    li a4, 2
    bne a3, a4, .l114_67
    slli a0, a0, 16
    srai a0, a0, 16
    j .l114_66
.l114_60:
    addi a0, a0, 7
    andi a0, a0, -8
    addi a1, a0, 8
    sw a1, 0(a6)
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
    j .l114_68
.l114_47:
    lui a0, %hi(.l114_3)
    addi a3, a0, %lo(.l114_3)
    li a6, 5
    lw a0, 64(sp)
    mv a1, s5
    mv a2, s6
    li a4, 0
    lw a5, 16(sp)
    j .l114_69
.l114_64:
    li a5, 2
    beq a3, a5, .l114_70
    li a5, 255
    j .l114_71
.l114_42:
    lw a0, 0(a6)
    addi a1, a0, 4
    sw a1, 0(a6)
    lw a0, 0(a0)
    sb a0, 136(sp)
    addi a5, sp, 136
    li a6, 1
    lw a0, 64(sp)
    mv a1, s5
    mv a2, s6
    lw a3, 20(sp)
    li a4, 0
    j .l114_69
.l114_51:
    li a2, 1
    lw a0, 64(sp)
    lw a1, 8(sp)
.l114_59:
    call __lasm_put
    j .l114_72
.l114_54:
    lw a0, 0(a6)
    addi a1, a0, 4
    sw a1, 0(a6)
    lw a0, 0(a0)
    lw a1, 64(sp)
    lw a1, 12(a1)
    li s6, 32
    li a2, 37
    li a4, 2
    beq a3, a4, .l114_73
    li a4, 4
    beq a3, a4, .l114_74
    li a4, 8
    bne a3, a4, .l114_75
    sw zero, 4(a0)
.l114_74:
    sw a1, 0(a0)
    lw s8, 60(sp)
    j .l114_6
.l114_61:
    li a4, 0
.l114_62:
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
.l114_76:
    lw a3, 0(a0)
    sw a3, 0(a1)
    addi a0, a0, 4
    addi a1, a1, 4
    bne a0, a7, .l114_76
    lw a0, 92(sp)
.l114_68:
    li a1, 97
    bne a2, a1, .l114_77
    bnez a0, .l114_77
    addi a1, sp, 68
    lw a0, 64(sp)
    mv a2, s5
    mv a3, s6
    mv a4, s7
    call __lasm_hexfloat
    j .l114_72
.l114_77:
    addi a1, sp, 68
    lw a0, 64(sp)
    mv a3, s5
    mv a4, s6
    mv a5, s7
    call __lasm_float
    j .l114_72
.l114_70:
    lui a5, 16
    addi a5, a5, -1
.l114_71:
    slti a3, a3, 4
    addi a3, a3, -1
    or a5, a3, a5
    and s8, a3, a4
    and a0, a0, a5
    li a3, 98
    beq a2, a3, .l114_78
    li a3, 111
    bne a2, a3, .l114_49
    li a3, 3
    li t0, 1
    j .l114_79
.l114_67:
    slli a0, a0, 24
    srai a0, a0, 24
.l114_66:
    srai a4, a0, 31
.l114_65:
    bltz a4, .l114_80
    mv s8, a4
    bgez a4, .l114_81
    j .l114_82
.l114_80:
    snez a3, a0
    neg a0, a0
    neg a5, a4
    sub s8, a5, a3
    bltz a4, .l114_82
.l114_81:
    andi a3, s5, 6
    beqz a3, .l114_49
.l114_82:
    andi a5, s5, 2
    li a3, 32
    beqz a5, .l114_83
    li a3, 43
.l114_83:
    bgez a4, .l114_84
    li a3, 45
.l114_84:
    sb a3, 132(sp)
.l114_49:
    li t0, 0
    addi a3, a2, -112
    seqz a3, a3
    andi a4, a1, 223
    addi a4, a4, -88
    seqz a4, a4
    or a3, a3, a4
    slli a3, a3, 2
.l114_79:
    or a4, a0, s8
    andi t2, s5, 8
    beqz a4, .l114_85
    beqz t2, .l114_85
    beqz a3, .l114_86
    li a5, 4
    beq a3, a5, .l114_87
    li a5, 1
    bne a3, a5, .l114_88
.l114_87:
    sb t1, 132(sp)
    li a4, 112
    bne a2, a4, .l114_89
    li a1, 120
.l114_89:
    sb a1, 133(sp)
    li a1, 88
    beq a2, a1, .l114_90
    lui a1, %hi(.l114_4)
    addi a1, a1, %lo(.l114_4)
    j .l114_91
.l114_85:
    beqz a3, .l114_86
.l114_88:
    lw a1, 40(sp)
    li a5, 88
    beq a2, a5, .l114_92
    lw a1, 12(sp)
.l114_92:
    bnez a4, .l114_91
    li s9, 64
    j .l114_93
.l114_86:
    bnez s8, .l114_94
    li s10, 64
    j .l114_95
.l114_94:
    sw t2, 48(sp)
    sw t0, 52(sp)
    li s10, 63
.l114_96:
    mv s9, a0
    li a2, 10
    mv a1, s8
    li a3, 0
    call __udivdi3
    addi a6, sp, 68
    li a7, 10
    srli a2, s8, 1
    mul a3, a0, a7
    sub a3, s9, a3
    ori a3, a3, 48
    add a4, a6, s10
    sb a3, 0(a4)
    addi s10, s10, -1
    mv s8, a1
    li a1, 4
    bltu a1, a2, .l114_96
    addi s10, s10, 1
    lw t0, 52(sp)
    lw t2, 48(sp)
.l114_95:
    addi a3, sp, 67
    lw a4, 32(sp)
    beqz a0, .l114_97
.l114_98:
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
    bgeu a1, a7, .l114_98
    j .l114_93
.l114_90:
    lui a1, %hi(.l114_5)
    addi a1, a1, %lo(.l114_5)
.l114_91:
    li a2, -1
    sll a2, a2, a3
    not a2, a2
    li s9, 63
.l114_99:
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
    bnez a4, .l114_99
    addi s9, s9, 1
.l114_93:
    mv a0, s7
    bgez s7, .l114_100
    li a0, 1
.l114_100:
    li a1, 64
    sub s8, a1, s9
    sub s10, a0, s8
    bgez s7, .l114_101
    andi a0, s5, 17
    li a1, 16
    bne a0, a1, .l114_101
    sw t2, 48(sp)
    sw t0, 52(sp)
    add s7, s9, s6
    addi a0, sp, 132
    call strlen
    sub a0, s7, a0
    addi a0, a0, -64
    blt s10, a0, .l114_102
    mv a0, s10
.l114_102:
    mv s10, a0
    addi a6, sp, 68
    lw t0, 52(sp)
    lw t2, 48(sp)
.l114_101:
    mv a1, s10
    bgtz s10, .l114_103
    li a1, 1
.l114_103:
    mv a0, s10
    beqz t2, .l114_104
    mv a0, a1
.l114_104:
    bnez t0, .l114_105
    mv a0, s10
.l114_105:
    sgtz a1, a0
    neg a4, a1
    and a4, a4, a0
    add a5, a6, s9
    addi a3, sp, 132
    lw a0, 64(sp)
    mv a1, s5
    mv a2, s6
    mv a6, s8
.l114_69:
    call __lasm_field
.l114_72:
    lw s8, 60(sp)
    li s6, 32
    li a2, 37
    j .l114_6
.l114_97:
    mv s9, s10
    j .l114_93
.l114_78:
    li t0, 0
    li a3, 1
    j .l114_79
.l114_57:
    call strlen
.l114_58:
    mv a6, a0
    lui a0, %hi(.l114_3)
    addi a3, a0, %lo(.l114_3)
    lw a0, 64(sp)
    mv a1, s5
    mv a2, s6
    li a4, 0
    mv a5, s8
    j .l114_69
.l114_73:
    sh a1, 0(a0)
    lw s8, 60(sp)
    j .l114_6
.l114_75:
    sb a1, 0(a0)
    lw s8, 60(sp)
    j .l114_6
.l114_9:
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
.l114_0:
    .asciz "%"
.l114_1:
    .asciz "(nil)"
.l114_2:
    .asciz "(null)"
.l114_3:
    .zero 1
.l114_4:
    .asciz "0123456789abcdef"
.l114_5:
    .asciz "0123456789ABCDEF"
    .balign 4

vfprintf:
    addi sp, sp, -304
    sw ra, 300(sp)
    sw s0, 296(sp)
    mv s0, a0
    sw a2, 292(sp)
    sw a0, 16(sp)
    sw zero, 20(sp)
    sw zero, 32(sp)
    sw zero, 28(sp)
    sw a2, 12(sp)
    addi a0, sp, 16
    addi a2, sp, 12
    call __lasm_print
    lw a3, 32(sp)
    li a4, 0
    addi a5, sp, 36
    li a7, 64
.l115_0:
    bgeu a4, a3, .l115_1
    add a1, a5, a4
    sub a2, a3, a4
    mv a0, s0
    ecall
    add a4, a0, a4
    bgtz a0, .l115_0
.l115_1:
    lw a0, 28(sp)
    lw ra, 300(sp)
    lw s0, 296(sp)
    addi sp, sp, 304
    ret

vsnprintf:
    addi sp, sp, -304
    sw ra, 300(sp)
    mv a4, a2
    sw a3, 296(sp)
    addi a2, sp, 19
    beqz a1, .l116_0
    mv a2, a0
.l116_0:
    sw a2, 24(sp)
    addi a0, a1, -1
    sltu a1, a1, a0
    addi a1, a1, -1
    and a0, a1, a0
    sw a0, 28(sp)
    sw zero, 36(sp)
    sw zero, 32(sp)
    sw a3, 12(sp)
    addi a0, sp, 20
    addi a2, sp, 12
    mv a1, a4
    call __lasm_print
    lw a0, 24(sp)
    sb zero, 0(a0)
    lw a0, 32(sp)
    lw ra, 300(sp)
    addi sp, sp, 304
    ret

vsprintf:
    addi sp, sp, -288
    sw ra, 284(sp)
    sw a2, 280(sp)
    sw a0, 8(sp)
    lui a0, 524288
    addi a0, a0, -2
    sw a0, 12(sp)
    sw zero, 20(sp)
    sw zero, 16(sp)
    sw a2, 0(sp)
    addi a0, sp, 4
    mv a2, sp
    call __lasm_print
    lw a0, 8(sp)
    sb zero, 0(a0)
    lw a0, 16(sp)
    lw ra, 284(sp)
    addi sp, sp, 288
    ret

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
    addi sp, sp, -320
    sw ra, 292(sp)
    sw a7, 316(sp)
    sw a6, 312(sp)
    sw a5, 308(sp)
    sw a4, 304(sp)
    sw a3, 300(sp)
    sw a2, 296(sp)
    addi a2, sp, 296
    sw a2, 4(sp)
    sw a2, 288(sp)
    sw a0, 16(sp)
    lui a0, 524288
    addi a0, a0, -2
    sw a0, 20(sp)
    sw zero, 28(sp)
    sw zero, 24(sp)
    sw a2, 8(sp)
    addi a0, sp, 12
    addi a2, sp, 8
    call __lasm_print
    lw a0, 16(sp)
    sb zero, 0(a0)
    lw a0, 24(sp)
    lw ra, 292(sp)
    addi sp, sp, 320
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
    bltu a3, a1, .l125_0
    mv a2, a4
    mv a3, a5
    tail vsnprintf
.l125_0:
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
    bltu a2, a5, .l126_0
    mv a1, a5
.l126_0:
    mv a2, a3
    mv a3, a4
    call vsnprintf
    bgeu a0, s0, .l126_1
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    ret
.l126_1:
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
    bltu a3, a1, .l129_0
    lw a3, 8(sp)
    mv a2, a4
    call vsnprintf
    lw ra, 12(sp)
    addi sp, sp, 32
    ret
.l129_0:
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
    bltu s0, a2, .l130_0
    mv a1, a2
.l130_0:
    addi a3, sp, 16
    mv a2, t0
    call vsnprintf
    bgeu a0, s0, .l130_1
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 32
    ret
.l130_1:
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

__lasm_fives:
    li a2, 13
    blt a1, a2, .l134_0
    addi a2, a0, 4
    lui a3, 298023
    addi a3, a3, 917
    li a4, 25
.l134_1:
    lw a6, 0(a0)
    mv a5, a1
    blez a6, .l134_2
    li a7, 0
    li t2, 0
    slli a1, a6, 2
    add t0, a2, a1
    mv t1, a2
.l134_3:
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
    bne t1, t0, .l134_3
    beqz a7, .l134_2
    addi a6, a6, 1
    sw a6, 0(a0)
    add a1, a0, a1
    sw a7, 4(a1)
.l134_2:
    addi a1, a5, -13
    blt a4, a5, .l134_1
.l134_0:
    li a2, 1
    beqz a1, .l134_4
.l134_5:
    addi a1, a1, -1
    slli a3, a2, 2
    add a2, a3, a2
    bnez a1, .l134_5
.l134_4:
    lw a1, 0(a0)
    blez a1, .l134_6
    li a4, 0
    li a7, 0
    addi a5, a0, 4
    slli a3, a1, 2
    add a6, a5, a3
.l134_7:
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
    bne a5, a6, .l134_7
    beqz a4, .l134_6
    addi a1, a1, 1
    sw a1, 0(a0)
    add a0, a0, a3
    sw a4, 4(a0)
.l134_6:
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
    bltz a7, .l135_0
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
.l135_1:
    li t1, 0
    beqz a3, .l135_2
    beq a5, t0, .l135_2
    lw t1, -4(a7)
    srl t1, t1, a4
.l135_2:
    lw t2, 0(a7)
    sll t2, t2, a3
    or t1, t1, t2
    sw t1, 0(a6)
    addi a5, a5, -1
    addi a6, a6, -4
    addi a7, a7, -4
    bgtz a5, .l135_1
.l135_0:
    li a3, 32
    blt a1, a3, .l135_3
    addi a1, a0, 4
    slli a3, a2, 2
    add a3, a1, a3
.l135_4:
    sw zero, 0(a1)
    addi a1, a1, 4
    bne a1, a3, .l135_4
.l135_3:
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
    bltz s4, .l136_0
    mv a0, s3
    mv a1, s4
    j .l136_1
.l136_0:
    neg a1, s4
    mv a0, s1
.l136_1:
    call __lasm_raise
    lw a2, 0(s1)
    lw a0, 0(s3)
    mv a1, a2
    blt a0, a2, .l136_2
    mv a1, a0
.l136_2:
    add a0, s4, s5
.l136_3:
    addi a3, a2, 1
    sw a3, 0(s1)
    slli a2, a2, 2
    add a2, s1, a2
    sw zero, 4(a2)
    lw a2, 0(s1)
    bge a1, a2, .l136_3
    j .l136_4
.l136_5:
    addi a3, a2, 1
    sw a3, 0(s3)
    slli a2, a2, 2
    add a2, s3, a2
    sw zero, 4(a2)
.l136_4:
    lw a2, 0(s3)
    bge a1, a2, .l136_5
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
.l136_6:
    addi a7, a7, -1
    bge t0, a7, .l136_7
    lw a3, 0(t1)
    lw a6, 0(t2)
    addi t2, t2, -4
    addi t1, t1, -4
    beq a3, a6, .l136_6
    bgez a1, .l136_8
    j .l136_9
.l136_7:
    slli a6, a5, 2
    add a3, s1, a6
    lw a3, 4(a3)
    add a6, s3, a6
    lw a6, 4(a6)
    bltz a1, .l136_9
.l136_8:
    li t0, 0
    li t3, 0
    addi a7, s1, 4
    addi t1, s3, 4
    mv t2, a2
.l136_10:
    lw t4, 0(a7)
    bltu a3, a6, .l136_11
    lw t5, 0(t1)
    add t5, t3, t5
    sltu t3, t5, t3
    sltu t6, t4, t5
    add t3, t3, t6
    neg t3, t3
    sub t4, t4, t5
    srli t3, t3, 31
.l136_11:
    slli t5, t4, 1
    or t0, t5, t0
    sw t0, 0(a7)
    srli t0, t4, 31
    addi t2, t2, -1
    addi a7, a7, 4
    addi t1, t1, 4
    bnez t2, .l136_10
.l136_9:
    bgeu a3, a6, .l136_12
    addi a7, a1, 2
    add t2, s3, a4
    add t1, s1, a4
    li t0, 1
.l136_13:
    addi a7, a7, -1
    bge t0, a7, .l136_14
    lw a3, 0(t1)
    lw a6, 0(t2)
    addi t2, t2, -4
    addi t1, t1, -4
    beq a3, a6, .l136_13
    bgez a1, .l136_15
    j .l136_16
.l136_14:
    slli a6, a5, 2
    add a3, s1, a6
    lw a3, 4(a3)
    add a6, s3, a6
    lw a6, 4(a6)
    bltz a1, .l136_16
.l136_15:
    li t0, 0
    li t3, 0
    addi a7, s1, 4
    addi t1, s3, 4
    mv t2, a2
.l136_17:
    lw t4, 0(a7)
    bltu a3, a6, .l136_18
    lw t5, 0(t1)
    add t5, t3, t5
    sltu t3, t5, t3
    sltu t6, t4, t5
    add t3, t3, t6
    neg t3, t3
    sub t4, t4, t5
    srli t3, t3, 31
.l136_18:
    slli t5, t4, 1
    or t0, t5, t0
    sw t0, 0(a7)
    srli t0, t4, 31
    addi t2, t2, -1
    addi a7, a7, 4
    addi t1, t1, 4
    bnez t2, .l136_17
.l136_16:
    addi a0, a0, -1
.l136_12:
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
    bltz a6, .l136_19
    beqz a6, .l136_20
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
.l136_21:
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
.l136_22:
    addi s5, s5, -1
    bge t4, s5, .l136_23
    lw t5, 0(s4)
    lw t6, 0(s6)
    addi s6, s6, -4
    addi s4, s4, -4
    beq t5, t6, .l136_22
    bgez a1, .l136_24
    j .l136_25
.l136_23:
    lw t5, 0(t0)
    lw t6, 0(t2)
    bltz a1, .l136_25
.l136_24:
    li s5, 0
    li s8, 0
    mv s4, t1
    mv s6, a5
    mv s7, a2
.l136_26:
    lw s9, 0(s6)
    bltu t5, t6, .l136_27
    lw s10, 0(s4)
    add s10, s8, s10
    sltu s8, s10, s8
    sltu s11, s9, s10
    add s8, s8, s11
    neg s8, s8
    sub s9, s9, s10
    srli s8, s8, 31
.l136_27:
    slli s10, s9, 1
    or s5, s10, s5
    sw s5, 0(s6)
    srli s5, s9, 31
    addi s7, s7, -1
    addi s6, s6, 4
    addi s4, s4, 4
    bnez s7, .l136_26
.l136_25:
    sltu t5, t5, t6
    addi a7, a7, 1
    xori t5, t5, 1
    blt a7, a6, .l136_21
    j .l136_28
.l136_19:
    lui a0, %hi(__lasm_errno)
    li a1, 34
    sw a1, %lo(__lasm_errno)(a0)
    mv a0, a3
    j .l136_29
.l136_20:
    li t5, 1
.l136_28:
    li a2, 0
    bltz a1, .l136_30
    addi a1, a1, 1
    addi s1, s1, 4
.l136_31:
    lw a4, 0(s1)
    or a2, a4, a2
    addi a1, a1, -1
    addi s1, s1, 4
    bnez a1, .l136_31
.l136_30:
    bge a0, a3, .l136_32
    or a1, t5, a2
    beqz a1, .l136_33
    lui a1, %hi(__lasm_errno)
    li a4, 34
    sw a4, %lo(__lasm_errno)(a1)
.l136_32:
    beqz t5, .l136_33
    bnez a2, .l136_34
    lbu a1, 0(s2)
    andi a1, a1, 1
    beqz a1, .l136_33
.l136_34:
    li a2, 3
    mv a1, s2
.l136_35:
    lw a5, 0(a1)
    addi a5, a5, 1
    sw a5, 0(a1)
    bnez a5, .l136_33
    mv a4, a2
    addi a2, a2, -1
    addi a1, a1, 4
    bnez a4, .l136_35
.l136_33:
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
    bge a4, a1, .l136_36
    lui a0, %hi(__lasm_errno)
    li a1, 34
    sw a1, %lo(__lasm_errno)(a0)
    lui a0, 524288
    addi a0, a0, -1
    j .l136_29
.l136_36:
    bge a0, a3, .l136_29
    lw a0, 4(s0)
.l136_29:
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
    sw zero, 36(a3)
    bgeu a0, a1, .l137_0
    lbu a2, 0(a0)
    addi a2, a2, -45
    seqz a2, a2
    sw a2, 4(s0)
    lbu a2, 0(a0)
    li a3, 43
    beq a2, a3, .l137_1
    li a3, 45
    bne a2, a3, .l137_2
.l137_1:
    addi a0, a0, 1
    j .l137_2
.l137_0:
    sw zero, 4(s0)
.l137_2:
    li a5, 0
    lui a2, 1
    addi a2, a2, 1112
    add a2, sp, a2
    sub a3, a1, a0
    sltu a4, a1, a3
    addi a4, a4, -1
    and a4, a4, a3
    li a7, 105
    lui a6, %hi(.l137_3)
    addi a6, a6, %lo(.l137_3)
.l137_4:
    beq a4, a5, .l137_5
    add t0, a0, a5
    lbu t0, 0(t0)
    addi t1, t0, -65
    sltiu t1, t1, 26
    slli t1, t1, 5
    add t0, t0, t1
    andi a7, a7, 255
    bne t0, a7, .l137_6
    add a7, a6, a5
    lbu a7, 1(a7)
    addi t1, a5, 1
    li t0, 8
    mv a5, t1
    bne t1, t0, .l137_4
    j .l137_7
.l137_5:
    mv a5, a4
.l137_6:
    li a6, 2
    mv t0, a5
    bgeu a6, a5, .l137_8
.l137_7:
    li a1, 2
    sw a1, 0(s0)
    addi a1, t0, -3
    snez a1, a1
    sltiu a2, t0, 8
    and a2, a1, a2
    li a1, 8
    sw a2, 36(s0)
    beq t0, a1, .l137_9
    li a1, 3
.l137_9:
    add a0, a0, a1
.l137_10:
    sw a0, 32(s0)
    sw a0, 28(s0)
.l137_11:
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
.l137_8:
    li a5, 0
    li t0, 110
    lui a6, %hi(.l137_12)
    addi a6, a6, %lo(.l137_12)
    li a7, 3
.l137_13:
    beq a4, a5, .l137_14
    add t1, a0, a5
    lbu t1, 0(t1)
    addi t2, t1, -65
    sltiu t2, t2, 26
    slli t2, t2, 5
    add t1, t1, t2
    andi t0, t0, 255
    bne t1, t0, .l137_15
    add t0, a6, a5
    lbu t0, 1(t0)
    addi t1, a5, 1
    mv a5, t1
    bne t1, a7, .l137_13
    j .l137_16
.l137_15:
    mv a4, a5
.l137_14:
    li a5, 3
    bne a4, a5, .l137_17
.l137_16:
    li a2, 3
    sw a2, 0(s0)
    addi a2, a0, 3
    sw a2, 32(s0)
    sw a2, 28(s0)
    bgeu a2, a1, .l137_11
    lbu a2, 3(a0)
    li a4, 40
    bne a2, a4, .l137_11
    addi a2, a0, 4
    bgeu a2, a1, .l137_11
    addi a0, a0, 5
    addi a3, a3, -4
    li a1, 95
    li a2, 10
    li a4, 25
.l137_18:
    lbu a5, -1(a0)
    beq a5, a1, .l137_19
    addi a6, a5, -48
    bltu a6, a2, .l137_19
    addi a6, a5, -65
    sltiu a6, a6, 26
    slli a6, a6, 5
    add a6, a5, a6
    addi a6, a6, -97
    bltu a4, a6, .l137_20
.l137_19:
    addi a3, a3, -1
    addi a0, a0, 1
    bnez a3, .l137_18
    j .l137_11
.l137_17:
    bgeu a0, a1, .l137_21
    lbu a3, 0(a0)
    li a4, 48
    bne a3, a4, .l137_21
    addi a3, a0, 1
    bgeu a3, a1, .l137_22
    lbu a3, 0(a3)
    j .l137_23
.l137_22:
    li a3, 0
.l137_23:
    addi a4, a3, -65
    sltiu a4, a4, 26
    slli a4, a4, 5
    add a3, a3, a4
    li a4, 120
    bne a3, a4, .l137_21
    addi a3, a0, 2
    bgeu a3, a1, .l137_24
    lbu a4, 2(a0)
    andi a4, a4, 255
    addi a4, a4, -46
    seqz a4, a4
    add a3, a3, a4
    bgeu a3, a1, .l137_24
    lbu a3, 0(a3)
    addi a4, a3, -48
    li a5, 10
    bgeu a4, a5, .l137_25
    j .l137_26
.l137_21:
    li a3, 0
.l137_27:
    sw zero, 0(a2)
    li t2, 10
    beqz a3, .l137_28
    li a6, 16
    lui t3, 65536
    j .l137_29
.l137_28:
    lui a4, 244141
    addi t3, a4, -1536
    li a6, 10
.l137_29:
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
    bltu a0, a1, .l137_30
.l137_31:
    li s6, 0
    snez s7, t6
.l137_32:
    beqz a3, .l137_33
    addi s8, s6, -65
    sltiu s8, s8, 26
    slli s8, s8, 5
    add s6, s6, s8
    addi s8, s6, -97
    bltu s4, s8, .l137_33
    addi s8, s6, -87
.l137_34:
    or s5, s8, a5
    seqz s5, s5
    addi a5, a5, 1
    addi s5, s5, -1
    and s6, s5, a5
    blt s6, t5, .l137_35
    or a7, s8, a7
    xori s5, s7, 1
    add a4, a4, s5
.l137_36:
    li s5, 1
    j .l137_37
.l137_35:
    sub a4, a4, t6
    mul t1, t1, a6
    add t1, s8, t1
    mul s3, s3, a6
    li s5, 1
    bne s3, t3, .l137_38
    lw s5, 0(a2)
    slli a5, s5, 2
    blez s5, .l137_39
    li s8, 0
    add s3, t0, a5
    mv s7, t0
.l137_40:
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
    bne s7, s3, .l137_40
    j .l137_41
.l137_38:
    mv a5, s6
    j .l137_37
.l137_39:
    li s9, 0
.l137_41:
    or s7, t1, s9
    li s3, 1
    beqz s7, .l137_42
    addi s5, s5, 1
    sw s5, 0(a2)
    add a5, s2, a5
    sw t1, 4(a5)
    mv a5, s6
    li s5, 1
    li t1, 0
    j .l137_37
.l137_42:
    li t1, 0
    mv a5, s6
    j .l137_36
.l137_30:
    lbu s6, 0(a0)
    bne s6, t4, .l137_43
    bnez t6, .l137_43
    li t6, 1
.l137_37:
    addi a0, a0, 1
    bgeu a0, a1, .l137_31
    j .l137_30
.l137_43:
    addi s8, s6, -48
    snez s7, t6
    bgeu s8, t2, .l137_32
    j .l137_34
.l137_33:
    beqz s5, .l137_11
    li t2, 1
    beq s3, t2, .l137_44
    lw t3, 0(a2)
    slli t2, t3, 2
    blez t3, .l137_45
    li t5, 0
    add t4, t0, t2
    li t6, 0
.l137_46:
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
    bne t0, t4, .l137_46
    j .l137_47
.l137_45:
    li t6, 0
.l137_47:
    or t0, t1, t6
    beqz t0, .l137_44
    addi t3, t3, 1
    sw t3, 0(a2)
    lui t0, 1
    addi t0, t0, 1112
    add t0, sp, t0
    add t0, t0, t2
    sw t1, 4(t0)
.l137_44:
    beqz a7, .l137_48
    lw t0, 0(a2)
    slli a7, t0, 2
    blez t0, .l137_49
    li t4, 0
    lui t1, 1
    addi t1, t1, 1116
    add t2, sp, t1
    add t3, t2, a7
    li t1, 1
.l137_50:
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
    bne t2, t3, .l137_50
    bnez t1, .l137_51
    j .l137_52
.l137_49:
    li t1, 1
.l137_51:
    addi t0, t0, 1
    sw t0, 0(a2)
    lui a6, 1
    addi a6, a6, 1112
    add a6, sp, a6
    add a6, a6, a7
    sw t1, 4(a6)
.l137_52:
    addi a4, a4, -1
.l137_48:
    sw a0, 28(s0)
    bgeu a0, a1, .l137_53
    lbu a6, 0(a0)
    j .l137_54
.l137_53:
    li a6, 0
.l137_54:
    addi a7, a6, -65
    sltiu a7, a7, 26
    slli a7, a7, 5
    add a6, a6, a7
    li a7, 101
    beqz a3, .l137_55
    li a7, 112
.l137_55:
    bne a6, a7, .l137_56
    addi a7, a0, 1
    bgeu a7, a1, .l137_57
    lbu a6, 0(a7)
    li t0, 45
    beq a6, t0, .l137_58
    li t0, 43
    bne a6, t0, .l137_57
.l137_58:
    addi a6, a6, -45
    seqz a6, a6
    addi a7, a0, 2
    j .l137_59
.l137_56:
    li s2, 0
    j .l137_60
.l137_57:
    li a6, 0
.l137_59:
    bgeu a7, a1, .l137_61
    lbu a0, 0(a7)
    addi t0, a0, -58
    li s2, 0
    li t1, -10
    bltu t0, t1, .l137_62
    not t2, a7
    add t2, t2, a1
    li t3, 10
    lui t4, 24414
    addi t4, t4, 256
    li t5, 9
.l137_63:
    bge s2, t4, .l137_64
    mul t6, s2, t3
    add a0, t6, a0
    addi s2, a0, -48
.l137_64:
    beqz t2, .l137_65
    addi a7, a7, 1
    lbu a0, 0(a7)
    addi t6, a0, -48
    addi t2, t2, -1
    bgeu t5, t6, .l137_63
.l137_62:
    mv a1, a7
    mv a0, a7
    bltu t0, t1, .l137_66
.l137_65:
    sw a1, 28(s0)
    mv a0, a1
    j .l137_66
.l137_61:
    li s2, 0
    mv a0, a7
.l137_66:
    beqz a6, .l137_60
    neg s2, s2
.l137_60:
    lw a1, 4(s1)
    sw a0, 32(s0)
    li a0, 1
    sw a0, 0(s0)
    sw a1, 8(s0)
    lw a1, 0(a2)
    sw zero, 24(s0)
    sw zero, 20(s0)
    sw zero, 16(s0)
    sw zero, 12(s0)
    beqz a1, .l137_11
    sw a0, 8(sp)
    sw a0, 4(sp)
    slli a0, a3, 1
    sll a0, a4, a0
    add s2, s2, a0
    srai a1, s2, 31
    mv a0, s2
    beqz a3, .l137_67
    srli a0, a1, 30
    add a0, s2, a0
    srai a0, a0, 2
.l137_67:
    lw a2, 8(s1)
    add a5, a0, a5
    lui a0, 349525
    addi a0, a0, 1366
    mulh a2, a2, a0
    srli a4, a2, 31
    add a2, a2, a4
    bge a2, a5, .l137_68
    lui a0, %hi(__lasm_errno)
    li a1, 34
    sw a1, %lo(__lasm_errno)(a0)
    lui a0, 524288
    addi a0, a0, -1
    j .l137_69
.l137_68:
    lw a2, 4(s1)
    mulh a0, a2, a0
    srli a2, a0, 31
    add a0, a0, a2
    addi a0, a0, -20
    bge a5, a0, .l137_70
    lui a0, %hi(__lasm_errno)
    li a1, 34
    sw a1, %lo(__lasm_errno)(a0)
    j .l137_11
.l137_20:
    li a1, 41
    beq a5, a1, .l137_10
    j .l137_11
.l137_70:
    addi s3, s0, 12
    bnez a3, .l137_71
    beqz s2, .l137_71
    lui a0, 1
    addi a0, a0, 1112
    add a0, sp, a0
    bgtz s2, .l137_72
    addi a0, sp, 4
.l137_72:
    xor a2, s2, a1
    sub a1, a2, a1
    call __lasm_fives
.l137_71:
    lui a0, 1
    addi a0, a0, 1112
    add a0, sp, a0
    addi a1, sp, 4
    mv a2, s2
    mv a3, s1
    mv a4, s3
    call __lasm_round
.l137_69:
    sw a0, 8(s0)
    j .l137_11
.l137_24:
    li a3, 0
.l137_25:
    addi a4, a3, -65
    sltiu a4, a4, 26
    slli a4, a4, 5
    add a3, a3, a4
    addi a4, a3, -97
    sltiu a4, a4, 6
    addi a3, a3, -87
    addi a4, a4, -1
    or a4, a4, a3
.l137_26:
    not a5, a4
    srli a3, a5, 31
    srli a4, a4, 31
    sw a4, 36(s0)
    srli a5, a5, 30
    andi a5, a5, 2
    add a0, a0, a5
    j .l137_27
    .section .rodata
.l137_3:
    .asciz "infinity"
.l137_12:
    .asciz "nan"
    .balign 4

strtof:
    addi sp, sp, -64
    sw ra, 60(sp)
    sw s0, 56(sp)
    sw s1, 52(sp)
    sw s2, 48(sp)
    mv s0, a1
    mv s1, a0
    addi s2, a0, -1
.l138_0:
    lbu a0, 1(s2)
    addi s2, s2, 1
    call isspace
    bnez a0, .l138_0
    lui a0, %hi(__lasm_formats)
    addi a2, a0, %lo(__lasm_formats)
    li a1, -1
    addi a3, sp, 8
    mv a0, s2
    call __lasm_read
    lw a1, 8(sp)
    beqz s0, .l138_1
    beqz a1, .l138_2
    lw s1, 36(sp)
.l138_2:
    sw s1, 0(s0)
.l138_1:
    li a2, 1
    lui a0, 522240
    blt a2, a1, .l138_3
    beqz a1, .l138_4
    li a2, 1
    bne a1, a2, .l138_5
    lw a1, 16(sp)
    lui a2, 524288
    addi a2, a2, -1
    beq a1, a2, .l138_6
    lw a0, 20(sp)
    slli a1, a1, 23
    lui a2, 258048
    add a0, a0, a2
    add a0, a1, a0
    j .l138_6
.l138_3:
    li a2, 2
    beq a1, a2, .l138_6
    li a0, 3
    bne a1, a0, .l138_5
    lui a0, 523264
    j .l138_6
.l138_5:
    li a0, 0
.l138_6:
    lw a1, 12(sp)
    slli a1, a1, 31
    or a0, a1, a0
    fmv.w.x fa0, a0
.l138_7:
    lw ra, 60(sp)
    lw s0, 56(sp)
    lw s1, 52(sp)
    lw s2, 48(sp)
    addi sp, sp, 64
    ret
.l138_4:
    fmv.w.x fa0, zero
    j .l138_7

strtof.ilp32:
    addi sp, sp, -64
    sw ra, 60(sp)
    sw s0, 56(sp)
    sw s1, 52(sp)
    sw s2, 48(sp)
    mv s0, a1
    mv s1, a0
    addi s2, a0, -1
.l139_0:
    lbu a0, 1(s2)
    addi s2, s2, 1
    call isspace
    bnez a0, .l139_0
    lui a0, %hi(__lasm_formats)
    addi a2, a0, %lo(__lasm_formats)
    li a1, -1
    addi a3, sp, 8
    mv a0, s2
    call __lasm_read
    lw a1, 8(sp)
    beqz s0, .l139_1
    beqz a1, .l139_2
    lw s1, 36(sp)
.l139_2:
    sw s1, 0(s0)
.l139_1:
    li a2, 1
    lui a0, 522240
    blt a2, a1, .l139_3
    beqz a1, .l139_4
    li a2, 1
    bne a1, a2, .l139_5
    lw a1, 16(sp)
    lui a2, 524288
    addi a2, a2, -1
    beq a1, a2, .l139_6
    lw a0, 20(sp)
    slli a1, a1, 23
    lui a2, 258048
    add a0, a0, a2
    add a0, a1, a0
    j .l139_6
.l139_3:
    li a2, 2
    beq a1, a2, .l139_6
    li a0, 3
    bne a1, a0, .l139_5
    lui a0, 523264
    j .l139_6
.l139_5:
    li a0, 0
.l139_6:
    lw a1, 12(sp)
    slli a1, a1, 31
    or a0, a1, a0
    fmv.w.x fa5, a0
.l139_7:
    fmv.x.w a0, fa5
    lw ra, 60(sp)
    lw s0, 56(sp)
    lw s1, 52(sp)
    lw s2, 48(sp)
    addi sp, sp, 64
    ret
.l139_4:
    fmv.w.x fa5, zero
    j .l139_7

strtod:
    addi sp, sp, -64
    sw ra, 60(sp)
    sw s0, 56(sp)
    sw s1, 52(sp)
    sw s2, 48(sp)
    mv s0, a1
    mv s1, a0
    addi s2, a0, -1
.l140_0:
    lbu a0, 1(s2)
    addi s2, s2, 1
    call isspace
    bnez a0, .l140_0
    lui a0, %hi(__lasm_formats+12)
    addi a2, a0, %lo(__lasm_formats+12)
    li a1, -1
    addi a3, sp, 8
    mv a0, s2
    call __lasm_read
    lw a1, 8(sp)
    beqz s0, .l140_1
    beqz a1, .l140_2
    lw s1, 36(sp)
.l140_2:
    sw s1, 0(s0)
.l140_1:
    lui a0, 524032
    li a2, 1
    fcvt.d.w fa0, zero
    blt a2, a1, .l140_3
    beqz a1, .l140_4
    li a2, 1
    bne a1, a2, .l140_5
    lw a2, 16(sp)
    lui a1, 524288
    addi a1, a1, -1
    beq a2, a1, .l140_6
    lw a0, 24(sp)
    lw a1, 20(sp)
    addi a2, a2, 1022
    slli a2, a2, 20
    add a0, a0, a2
    j .l140_7
.l140_3:
    li a2, 2
    beq a1, a2, .l140_6
    li a0, 3
    bne a1, a0, .l140_5
    li a1, 0
    lui a0, 524160
    j .l140_7
.l140_6:
    li a1, 0
    j .l140_7
.l140_5:
    li a1, 0
    li a0, 0
.l140_7:
    lw a2, 12(sp)
    slli a2, a2, 31
    or a0, a2, a0
    fmvp.d.x fa0, a1, a0
.l140_4:
    lw ra, 60(sp)
    lw s0, 56(sp)
    lw s1, 52(sp)
    lw s2, 48(sp)
    addi sp, sp, 64
    ret

strtod.ilp32:
    addi sp, sp, -64
    sw ra, 60(sp)
    sw s0, 56(sp)
    sw s1, 52(sp)
    sw s2, 48(sp)
    mv s0, a1
    mv s1, a0
    addi s2, a0, -1
.l141_0:
    lbu a0, 1(s2)
    addi s2, s2, 1
    call isspace
    bnez a0, .l141_0
    lui a0, %hi(__lasm_formats+12)
    addi a2, a0, %lo(__lasm_formats+12)
    li a1, -1
    addi a3, sp, 8
    mv a0, s2
    call __lasm_read
    lw a1, 8(sp)
    beqz s0, .l141_1
    beqz a1, .l141_2
    lw s1, 36(sp)
.l141_2:
    sw s1, 0(s0)
.l141_1:
    lui a0, 524032
    li a2, 1
    fcvt.d.w fa5, zero
    blt a2, a1, .l141_3
    beqz a1, .l141_4
    li a2, 1
    bne a1, a2, .l141_5
    lw a2, 16(sp)
    lui a1, 524288
    addi a1, a1, -1
    beq a2, a1, .l141_6
    lw a0, 24(sp)
    lw a1, 20(sp)
    addi a2, a2, 1022
    slli a2, a2, 20
    add a0, a0, a2
    j .l141_7
.l141_3:
    li a2, 2
    beq a1, a2, .l141_6
    li a0, 3
    bne a1, a0, .l141_5
    li a1, 0
    lui a0, 524160
    j .l141_7
.l141_6:
    li a1, 0
    j .l141_7
.l141_5:
    li a1, 0
    li a0, 0
.l141_7:
    lw a2, 12(sp)
    slli a2, a2, 31
    or a0, a2, a0
    fmvp.d.x fa5, a1, a0
.l141_4:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    lw ra, 60(sp)
    lw s0, 56(sp)
    lw s1, 52(sp)
    lw s2, 48(sp)
    addi sp, sp, 64
    ret

strtold:
    addi sp, sp, -96
    sw ra, 92(sp)
    sw s0, 88(sp)
    sw s1, 84(sp)
    sw s2, 80(sp)
    sw s3, 76(sp)
    mv s1, a2
    mv s2, a1
    mv s0, a0
    addi s3, a1, -1
.l142_0:
    lbu a0, 1(s3)
    addi s3, s3, 1
    call isspace
    bnez a0, .l142_0
    lui a0, %hi(__lasm_formats+24)
    addi a2, a0, %lo(__lasm_formats+24)
    li a1, -1
    addi a3, sp, 8
    mv a0, s3
    call __lasm_read
    lw a0, 8(sp)
    beqz s1, .l142_1
    beqz a0, .l142_2
    lw s2, 36(sp)
.l142_2:
    sw s2, 0(s1)
.l142_1:
    beqz a0, .l142_3
    sw zero, 60(sp)
    sw zero, 56(sp)
    sw zero, 52(sp)
    li a1, 1
    sw zero, 48(sp)
    bne a0, a1, .l142_4
    lw a2, 16(sp)
    lui a3, 524288
    addi a3, a3, -1
    bne a2, a3, .l142_5
    lui a1, 524272
    beq a2, a3, .l142_4
.l142_6:
    addi a0, sp, 20
    addi a2, sp, 48
    addi a3, sp, 32
.l142_7:
    lw a4, 0(a0)
    sw a4, 0(a2)
    addi a0, a0, 4
    addi a2, a2, 4
    bne a0, a3, .l142_7
    lw a0, 32(sp)
    add a1, a0, a1
    j .l142_8
.l142_3:
    li a2, 0
    li a3, 0
    li a1, 0
    j .l142_9
.l142_5:
    slli a1, a2, 16
    lui a4, 262112
    add a1, a1, a4
    bne a2, a3, .l142_6
.l142_4:
    li a2, 3
    lui a1, 524280
    beq a0, a2, .l142_8
    lui a1, 524272
.l142_8:
    lw a4, 12(sp)
    lw a0, 56(sp)
    lw a3, 52(sp)
    lw a2, 48(sp)
    slli a4, a4, 31
    or a1, a4, a1
.l142_9:
    sw a3, 4(s0)
    sw a2, 0(s0)
    sw a0, 8(s0)
    sw a1, 12(s0)
    lw ra, 92(sp)
    lw s0, 88(sp)
    lw s1, 84(sp)
    lw s2, 80(sp)
    lw s3, 76(sp)
    addi sp, sp, 96
    ret

atof:
    li a1, 0
    tail strtod

__lasm_scan:
    addi sp, sp, -160
    sw ra, 156(sp)
    sw s0, 152(sp)
    sw s1, 148(sp)
    sw s2, 144(sp)
    sw s3, 140(sp)
    sw s4, 136(sp)
    sw s5, 132(sp)
    sw s6, 128(sp)
    sw s7, 124(sp)
    sw s8, 120(sp)
    sw s9, 116(sp)
    sw s10, 112(sp)
    sw s11, 108(sp)
    mv s3, a1
    lbu a1, 0(a1)
    sw a2, 32(sp)
    beqz a1, .l144_0
    sw a3, 0(sp)
    li s1, 0
    li s0, 37
    li s2, 10
    li s7, 109
    li s8, 105
    lui a2, 524288
    addi a2, a2, -1
    sw a2, 12(sp)
    lui a2, 2316
    addi a2, a2, 266
    sw a2, 8(sp)
    lui a2, %hi(__lasm_formats)
    addi a2, a2, %lo(__lasm_formats)
    sw a2, 4(sp)
    lui a2, 4096
    addi a2, a2, 257
    sw a2, 16(sp)
    li s9, 115
    sw a0, 20(sp)
    mv s6, a0
.l144_1:
    andi a0, a1, 255
    call isspace
    beqz a0, .l144_2
    addi s6, s6, -1
.l144_3:
    lbu a0, 1(s6)
    addi s6, s6, 1
    call isspace
    bnez a0, .l144_3
    j .l144_4
.l144_2:
    lbu a0, 0(s3)
    bne a0, s0, .l144_5
    lbu t3, 1(s3)
    addi s0, s3, 1
    addi s3, t3, -42
    seqz a0, s3
    add s0, s0, a0
    lbu a0, 0(s0)
    addi a1, a0, -48
    li s11, 0
    li a2, 9
    bltu a2, a1, .l144_6
    mv a1, s0
    li a4, 76
    li a5, 104
    li a6, 106
    li a7, 108
    li t0, 113
    li t1, 116
    li t2, 122
.l144_7:
    mul a2, s11, s2
    add a2, a2, a0
    lbu a0, 1(a1)
    addi s0, a1, 1
    addi a3, a0, -48
    addi s11, a2, -48
    mv a1, s0
    bltu a3, s2, .l144_7
    j .l144_8
.l144_5:
    lbu a1, 0(s6)
    bne a1, a0, .l144_9
    addi s6, s6, 1
    j .l144_4
.l144_6:
    li a4, 76
    li a5, 104
    li a6, 106
    li a7, 108
    li t0, 113
    li t1, 116
    li t2, 122
.l144_8:
    li s5, 0
    addi s4, s0, 1
    addi s0, s0, 2
    li s10, 4
.l144_10:
    andi s2, a0, 255
    blt s7, s2, .l144_11
    blt s8, s2, .l144_12
    beq s2, a4, .l144_13
    bne s2, a5, .l144_14
    srli a0, s10, 31
    add a0, s10, a0
    srai s10, a0, 1
    j .l144_15
.l144_11:
    bge s9, s2, .l144_16
    beq s2, t1, .l144_17
    bne s2, t2, .l144_14
.l144_17:
    li s10, 4
    j .l144_15
.l144_12:
    beq s2, a6, .l144_18
    bne s2, a7, .l144_14
    li s10, 4
    beqz s5, .l144_19
    li s10, 8
.l144_19:
    addi s5, s5, 1
    j .l144_15
.l144_16:
    bne s2, t0, .l144_20
.l144_18:
    li s10, 8
    j .l144_15
.l144_13:
    li s10, 16
.l144_15:
    lbu a0, 0(s4)
    addi s4, s4, 1
    addi s0, s0, 1
    j .l144_10
.l144_20:
    li a0, 110
    bne s2, a0, .l144_14
    addi s3, s4, -1
    li a0, 42
    beq t3, a0, .l144_21
    lw a3, 32(sp)
    lw a0, 0(a3)
    addi a1, a0, 4
    li a2, 8
    sw a1, 0(a3)
    li s0, 37
    li s2, 10
    blt s10, a2, .l144_22
    li s10, 8
.l144_22:
    lw a0, 0(a0)
    lw a1, 20(sp)
    sub a1, s6, a1
    li a2, 2
    beq s10, a2, .l144_23
    li a2, 4
    beq s10, a2, .l144_24
    li a2, 8
    bne s10, a2, .l144_25
    srai a2, a1, 31
    sw a1, 0(a0)
    sw a2, 4(a0)
    j .l144_4
.l144_14:
    li a0, 91
    sw s1, 36(sp)
    sw t3, 28(sp)
    beq s2, a0, .l144_26
    li a0, 99
    bne s2, a0, .l144_27
.l144_26:
    mv s1, s6
    j .l144_28
.l144_27:
    addi s6, s6, -1
.l144_29:
    lbu a0, 1(s6)
    addi s1, s6, 1
    call isspace
    mv s6, s1
    bnez a0, .l144_29
.l144_28:
    lbu a2, 0(s1)
    beqz a2, .l144_30
    sw s3, 24(sp)
    li a4, 113
    addi s3, s4, -1
    li a0, 37
    bne s2, a0, .l144_31
    li s0, 37
    bne a2, s0, .l144_32
    addi s6, s1, 1
    lw s1, 36(sp)
    j .l144_33
.l144_31:
    li a0, 1
    li a1, 99
    beq s2, a1, .l144_34
    lw a0, 12(sp)
.l144_34:
    li a5, 93
    lw t4, 28(sp)
    beqz s11, .l144_35
    mv a0, s11
.l144_35:
    add a1, s1, a0
    srai a3, a0, 31
    addi a0, s2, -91
    or s11, a3, a1
    li a1, 24
    bltu a1, a0, .l144_36
    lw a1, 16(sp)
    srl a0, a1, a0
    andi a0, a0, 1
    beqz a0, .l144_36
    li a0, 42
    bne t4, a0, .l144_37
    li s5, 0
    j .l144_38
.l144_37:
    lw a2, 32(sp)
    lw a0, 0(a2)
    addi a1, a0, 4
    sw a1, 0(a2)
    lw s5, 0(a0)
.l144_38:
    li s10, 45
    li a0, 91
    bne s2, a0, .l144_39
    lbu a0, 0(s4)
    addi a0, a0, -94
    seqz a0, a0
    add s3, s4, a0
    lbu a1, 0(s3)
    add a0, s0, a0
.l144_40:
    andi a1, a1, 255
    beqz a1, .l144_32
    lbu a1, 0(a0)
    addi s3, s3, 1
    addi a0, a0, 1
    bne a1, a5, .l144_40
.l144_39:
    bgeu s1, s11, .l144_32
    mv s6, s1
.l144_41:
    lbu a0, 0(s6)
    beqz a0, .l144_42
    li a1, 99
    beq s2, a1, .l144_43
    bne s2, s9, .l144_44
    call isspace
    seqz a1, a0
    bnez a1, .l144_43
    j .l144_42
.l144_44:
    lbu a1, 0(s4)
    addi a2, a1, -94
    seqz a1, a2
    add a3, s4, a1
    bgeu a3, s3, .l144_45
    add a4, s0, a1
    mv a5, a3
.l144_46:
    lbu a6, 0(a5)
    bne a6, s10, .l144_47
    bgeu a3, a5, .l144_47
    bgeu a4, s3, .l144_47
    lbu a6, -1(a5)
    bltu a0, a6, .l144_48
    lbu a6, 0(a4)
    bltu a6, a0, .l144_48
    j .l144_49
.l144_47:
    beq a6, a0, .l144_49
.l144_48:
    addi a5, a5, 1
    addi a4, a4, 1
    bltu a5, s3, .l144_46
.l144_45:
    beqz a1, .l144_42
.l144_43:
    beqz s5, .l144_50
    lbu a0, 0(s6)
    addi a1, s5, 1
    sb a0, 0(s5)
    mv s5, a1
.l144_50:
    addi s6, s6, 1
    bne s6, s11, .l144_41
    j .l144_51
.l144_49:
    snez a1, a2
    bnez a1, .l144_43
    j .l144_42
.l144_24:
    sw a1, 0(a0)
    j .l144_4
.l144_23:
    sh a1, 0(a0)
    j .l144_4
.l144_25:
    sb a1, 0(a0)
    j .l144_4
.l144_36:
    addi a0, s2, -65
    sltiu a0, a0, 26
    slli a0, a0, 5
    or a1, s2, a0
    addi a0, a1, -97
    li a3, 23
    bltu a3, a0, .l144_32
    lw a3, 8(sp)
    srl a3, a3, a0
    andi a3, a3, 1
    beqz a3, .l144_52
    li a0, 112
    bne a1, a0, .l144_53
    li s10, 4
.l144_53:
    li s0, 37
    li s2, 10
    bne a1, s8, .l144_54
    li a0, 0
    j .l144_55
.l144_51:
    mv s6, s11
.l144_42:
    beq s6, s1, .l144_32
    li a0, 99
    beq s2, a0, .l144_56
    beqz s5, .l144_56
    sb zero, 0(s5)
.l144_56:
    lw a0, 24(sp)
    snez a0, a0
    lw s1, 36(sp)
    add s1, s1, a0
.l144_21:
    li s0, 37
.l144_33:
    li s2, 10
.l144_4:
    lbu a1, 1(s3)
    addi s3, s3, 1
    bnez a1, .l144_1
    j .l144_57
.l144_52:
    srl a0, a4, a0
    andi a0, a0, 1
    beqz a0, .l144_32
    mv s0, t4
    li a0, 16
    bne s10, a0, .l144_58
    li a0, 2
    j .l144_59
.l144_54:
    li a0, 8
    li a3, 111
    beq a1, a3, .l144_55
    andi a3, a1, 247
    li a0, 16
    li a4, 112
    beq a3, a4, .l144_55
    li a0, 2
    li a3, 98
    beq a1, a3, .l144_55
    li a0, 10
.l144_55:
    sltu a4, s1, s11
    addi a3, a2, -43
    andi a3, a3, 253
    seqz a3, a3
    and a3, a4, a3
    add s1, s1, a3
    bgeu s1, s11, .l144_60
    lbu a3, 0(s1)
    li a5, 48
    bne a3, a5, .l144_60
    addi s6, s1, 1
    bgeu s6, s11, .l144_61
    lbu a3, 0(s6)
    j .l144_62
.l144_60:
    bnez a0, .l144_63
    li a0, 10
.l144_63:
    li a3, 0
    mv s6, s1
    j .l144_64
.l144_58:
    snez a0, s5
.l144_59:
    li a1, 12
    mul a2, a0, a1
    lw a0, 4(sp)
    add a2, a0, a2
    addi a3, sp, 40
    mv a0, s1
    mv a1, s11
    call __lasm_read
    lw a1, 40(sp)
    beqz a1, .l144_32
    lw a0, 76(sp)
    bnez a0, .l144_32
    lw s6, 72(sp)
    lw s1, 36(sp)
    li a0, 42
    beq s0, a0, .l144_21
    lw a3, 32(sp)
    lw a0, 0(a3)
    addi a2, a0, 4
    sw a2, 0(a3)
    lw a0, 0(a0)
    li a2, 16
    bne s10, a2, .l144_65
    sw zero, 92(sp)
    sw zero, 88(sp)
    sw zero, 84(sp)
    sw zero, 80(sp)
    addi a5, sp, 64
    li s0, 37
    li s2, 10
    li a2, 1
    bne a1, a2, .l144_66
    lw a3, 48(sp)
    lui a4, 524288
    addi a4, a4, -1
    bne a3, a4, .l144_67
    lui a2, 524272
    j .l144_68
.l144_65:
    li a2, 3
    beqz s5, .l144_69
    beq a1, a2, .l144_70
    lui a2, 524032
    li s0, 37
    li s2, 10
    li a3, 2
    beq a1, a3, .l144_71
    li a3, 1
    bne a1, a3, .l144_72
    lw a3, 48(sp)
    lui a1, 524288
    addi a1, a1, -1
    bne a3, a1, .l144_73
.l144_71:
    li a1, 0
    j .l144_74
.l144_61:
    li a3, 0
.l144_62:
    addi a5, a3, -65
    sltiu a5, a5, 26
    slli a5, a5, 5
    andi a6, a0, 10
    add a3, a3, a5
    bnez a6, .l144_75
    li a5, 120
    bne a3, a5, .l144_75
    addi s6, s1, 2
    li a0, 16
    j .l144_76
.l144_75:
    li a5, 7
    bltu a5, a0, .l144_77
    lw a5, 0(sp)
    beqz a5, .l144_77
    li a5, 98
    bne a3, a5, .l144_77
    addi s6, s1, 2
    li a0, 2
    j .l144_76
.l144_77:
    bnez a0, .l144_76
    li a0, 8
.l144_76:
    li a3, 1
.l144_64:
    lw s1, 36(sp)
    addi a2, a2, -45
    seqz a2, a2
    and a2, a2, a4
    addi a4, s10, -8
    snez a6, a4
    addi a6, a6, -1
    li a7, -1
    beq a1, s8, .l144_78
    li a4, 100
    bne a1, a4, .l144_79
.l144_78:
    srli a4, a7, 1
    slli a5, a6, 31
    or a4, a4, a5
    srli a6, a6, 1
    add a7, a4, a2
    sltu a4, a7, a4
    add a6, a6, a4
.l144_79:
    li t0, 0
    li a4, 0
    li a5, 0
    addi t1, a1, -100
    seqz t1, t1
    addi a1, a1, -105
    seqz a1, a1
    or a1, t1, a1
    bgeu s6, s11, .l144_80
    j .l144_81
.l144_82:
    mulhu a3, a4, a0
    mul t1, a5, a0
    add t1, a3, t1
    sltu a3, t1, a3
    mulhu a5, a5, a0
    snez a5, a5
    or t3, a5, a3
    mul a5, a4, a0
    li a3, 1
    beqz t3, .l144_83
    li t2, 1
    mv a4, a5
    mv a5, t1
    j .l144_84
.l144_83:
    add a4, a5, t2
    sltu t2, a4, a5
    add a5, t1, t2
    beq a5, a6, .l144_85
    sltu t3, a6, a5
    j .l144_86
.l144_85:
    sltu t3, a7, a4
.l144_86:
    sltu t1, a5, t1
    and t1, t2, t1
    or t1, t1, t3
    li t2, 1
    bnez t1, .l144_84
    mv t2, t0
.l144_84:
    addi s6, s6, 1
    mv t0, t2
    bltu s6, s11, .l144_81
.l144_80:
    li t1, 0
    j .l144_87
.l144_81:
    lbu t1, 0(s6)
    addi t2, t1, -48
    bltu t2, s2, .l144_88
.l144_87:
    addi t2, t1, -65
    sltiu t2, t2, 26
    slli t2, t2, 5
    add t1, t1, t2
    addi t2, t1, -97
    li t3, 5
    bltu t3, t2, .l144_89
    addi t2, t1, -87
.l144_88:
    bltu t2, a0, .l144_82
.l144_89:
    beqz a3, .l144_57
    beqz t0, .l144_90
    lui a0, %hi(__lasm_errno)
    li a3, 34
    sw a3, %lo(__lasm_errno)(a0)
    mv a4, a7
    mv a5, a6
.l144_90:
    seqz a0, t0
    or a0, a1, a0
    and a0, a2, a0
    beqz a0, .l144_91
    snez a0, a4
    neg a4, a4
    neg a5, a5
    sub a5, a5, a0
.l144_91:
    li a0, 42
    beq t4, a0, .l144_4
    lw a3, 32(sp)
    lw a0, 0(a3)
    addi a1, a0, 4
    li a2, 8
    sw a1, 0(a3)
    blt s10, a2, .l144_92
    li s10, 8
.l144_92:
    lw a0, 0(a0)
    li a1, 2
    beq s10, a1, .l144_93
    li a1, 4
    beq s10, a1, .l144_94
    li a1, 8
    bne s10, a1, .l144_95
    sw a4, 0(a0)
    sw a5, 4(a0)
    j .l144_96
.l144_94:
    sw a4, 0(a0)
    j .l144_96
.l144_93:
    sh a4, 0(a0)
    j .l144_96
.l144_95:
    sb a4, 0(a0)
    j .l144_96
.l144_69:
    beq a1, a2, .l144_97
    lui a2, 522240
    li s0, 37
    li s2, 10
    li a3, 2
    beq a1, a3, .l144_98
    li a3, 1
    bne a1, a3, .l144_99
    lw a1, 48(sp)
    lui a3, 524288
    addi a3, a3, -1
    beq a1, a3, .l144_98
    lw a2, 52(sp)
    slli a1, a1, 23
    lui a3, 258048
    add a2, a2, a3
    add a2, a1, a2
    j .l144_98
.l144_67:
    slli a2, a3, 16
    lui a6, 262112
    add a2, a2, a6
.l144_68:
    bne a3, a4, .l144_100
.l144_66:
    lui a2, 524280
    li a3, 3
    beq a1, a3, .l144_101
    lui a2, 524272
    j .l144_101
.l144_100:
    addi a1, sp, 80
    addi a3, sp, 52
.l144_102:
    lw a4, 0(a3)
    sw a4, 0(a1)
    addi a3, a3, 4
    addi a1, a1, 4
    bne a3, a5, .l144_102
    lw a1, 64(sp)
    add a2, a1, a2
.l144_101:
    lw a1, 44(sp)
    slli a1, a1, 31
    lw a3, 88(sp)
    lw a4, 84(sp)
    lw a5, 80(sp)
    or a1, a1, a2
    sw a3, 8(a0)
    sw a4, 4(a0)
    sw a5, 0(a0)
    sw a1, 12(a0)
    j .l144_96
.l144_70:
    li a1, 0
    lui a2, 524160
    li s0, 37
    li s2, 10
    j .l144_74
.l144_72:
    li a1, 0
    li a2, 0
    j .l144_74
.l144_97:
    lui a2, 523264
    li s0, 37
    li s2, 10
    j .l144_98
.l144_99:
    li a2, 0
.l144_98:
    lw a1, 44(sp)
    slli a1, a1, 31
    or a1, a1, a2
    sw a1, 0(a0)
    j .l144_96
.l144_73:
    lw a2, 56(sp)
    lw a1, 52(sp)
    addi a3, a3, 1022
    slli a3, a3, 20
    add a2, a2, a3
.l144_74:
    lw a3, 44(sp)
    slli a3, a3, 31
    or a2, a3, a2
    sw a1, 0(a0)
    sw a2, 4(a0)
.l144_96:
    addi s1, s1, 1
    j .l144_4
.l144_0:
    li s1, 0
    j .l144_57
.l144_32:
    lw s1, 36(sp)
    j .l144_57
.l144_9:
    or a0, a1, s1
    snez a0, a0
    j .l144_103
.l144_30:
    lw s1, 36(sp)
    snez a0, s1
.l144_103:
    addi a0, a0, -1
    or s1, a0, s1
.l144_57:
    mv a0, s1
    lw ra, 156(sp)
    lw s0, 152(sp)
    lw s1, 148(sp)
    lw s2, 144(sp)
    lw s3, 140(sp)
    lw s4, 136(sp)
    lw s5, 132(sp)
    lw s6, 128(sp)
    lw s7, 124(sp)
    lw s8, 120(sp)
    lw s9, 116(sp)
    lw s10, 112(sp)
    lw s11, 108(sp)
    addi sp, sp, 160
    ret

vsscanf:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw a2, 8(sp)
    sw a2, 4(sp)
    addi a2, sp, 4
    li a3, 0
    call __lasm_scan
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

sscanf:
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
    call __lasm_scan
    lw ra, 4(sp)
    addi sp, sp, 32
    ret

__isoc99_vsscanf:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw a2, 8(sp)
    sw a2, 4(sp)
    addi a2, sp, 4
    li a3, 0
    call __lasm_scan
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

__isoc99_sscanf:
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
    call __lasm_scan
    lw ra, 4(sp)
    addi sp, sp, 32
    ret

__isoc23_vsscanf:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw a2, 8(sp)
    sw a2, 4(sp)
    addi a2, sp, 4
    li a3, 1
    call __lasm_scan
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

__isoc23_sscanf:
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
    call __lasm_scan
    lw ra, 4(sp)
    addi sp, sp, 32
    ret

__lasm_formats:
    .word 24, 4294967170, 127, 53, 4294966274, 1023, 113, 4294950914
    .word 16383
    .balign 4

clock_gettime:
    li a7, 403
    li a2, 0
    ecall
    bgez a0, .l152_0
    neg a1, a0
    lui a2, %hi(__lasm_errno)
    sw a1, %lo(__lasm_errno)(a2)
.l152_0:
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
    bgez a0, .l153_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
.l153_0:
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
    bgez a0, .l154_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
.l154_0:
    lw a1, 4(sp)
    lw a0, 0(sp)
    beqz a3, .l154_1
    sw a0, 0(a3)
    sw a1, 4(a3)
.l154_1:
    addi sp, sp, 16
    ret

clock:
    addi sp, sp, -16
    li a7, 403
    mv a1, sp
    li a0, 2
    li a2, 0
    ecall
    bgez a0, .l155_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
.l155_0:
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
    bne a1, a3, .l156_0
    li a7, 403
    mv a1, a0
    li a2, 0
    li a0, 0
    ecall
    bgez a0, .l156_1
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    j .l156_1
.l156_0:
    li a3, 0
.l156_1:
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

scalbn:
    li a1, 1024
    blt a0, a1, .l158_0
    li a1, 2046
    lui a3, %hi(.l158_1)
    mv a2, a0
    blt a0, a1, .l158_2
    li a2, 2046
.l158_2:
    fld fa5, %lo(.l158_1)(a3)
    bgeu a1, a0, .l158_3
    li a0, 1023
    j .l158_4
.l158_0:
    li a1, -1023
    blt a1, a0, .l158_5
    lui a1, %hi(.l158_6)
    fld fa5, %lo(.l158_6)(a1)
    li a1, -1992
    fmul.d fa0, fa0, fa5
    bltu a1, a0, .l158_7
    lui a1, 1048575
    addi a1, a1, 1136
    bgeu a0, a1, .l158_8
    li a0, -1022
    j .l158_4
.l158_3:
    addi a0, a2, -1023
.l158_4:
    fmul.d fa0, fa0, fa5
.l158_5:
    addi a0, a0, 1023
    slli a0, a0, 20
    fmvp.d.x fa5, zero, a0
    fmul.d fa0, fa0, fa5
    ret
.l158_7:
    addi a0, a0, 969
    j .l158_5
.l158_8:
    addi a0, a0, 1938
    j .l158_4
    .section .rodata
.l158_1:
    .quad 0x7fe0000000000000
    .balign 8
.l158_6:
    .quad 0x0360000000000000
    .balign 4

scalbn.ilp32:
    li a3, 1024
    fmvp.d.x fa5, a0, a1
    blt a2, a3, .l159_0
    li a0, 2046
    lui a3, %hi(.l159_1)
    mv a1, a2
    blt a2, a0, .l159_2
    li a1, 2046
.l159_2:
    fld fa4, %lo(.l159_1)(a3)
    bgeu a0, a2, .l159_3
    li a2, 1023
    j .l159_4
.l159_0:
    li a0, -1023
    blt a0, a2, .l159_5
    lui a0, %hi(.l159_6)
    fld fa4, %lo(.l159_6)(a0)
    li a0, -1992
    fmul.d fa5, fa5, fa4
    bltu a0, a2, .l159_7
    lui a0, 1048575
    addi a0, a0, 1136
    bgeu a2, a0, .l159_8
    li a2, -1022
    j .l159_4
.l159_3:
    addi a2, a1, -1023
.l159_4:
    fmul.d fa5, fa5, fa4
.l159_5:
    addi a0, a2, 1023
    slli a0, a0, 20
    fmvp.d.x fa4, zero, a0
    fmul.d fa5, fa5, fa4
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
.l159_7:
    addi a2, a2, 969
    j .l159_5
.l159_8:
    addi a2, a2, 1938
    j .l159_4
    .section .rodata
.l159_1:
    .quad 0x7fe0000000000000
    .balign 8
.l159_6:
    .quad 0x0360000000000000
    .balign 4

ldexp:
    tail scalbn

scalbln:
    lui a1, 1048574
    addi a1, a1, -1807
    blt a1, a0, .l161_0
    mv a0, a1
.l161_0:
    lui a1, 2
    addi a1, a1, 1807
    blt a0, a1, .l161_1
    mv a0, a1
.l161_1:
    tail scalbn

scalbln.ilp32:
    lui a3, 1048574
    addi a3, a3, -1807
    blt a3, a2, .l162_0
    mv a2, a3
.l162_0:
    lui a3, 2
    addi a3, a3, 1807
    blt a2, a3, .l162_1
    mv a2, a3
.l162_1:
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
    beqz a0, .l167_0
    lui a0, %hi(.l167_1)
    fld fa5, %lo(.l167_1)(a0)
    flt.d a0, fa5, fa0
    fli.d fa5, inf
    bnez a0, .l167_2
    lui a0, %hi(.l167_3)
    fld fa5, %lo(.l167_3)(a0)
    flt.d a0, fa0, fa5
    fcvt.d.w fa5, zero
    beqz a0, .l167_4
.l167_2:
    fmv.d fa0, fa5
    ret
.l167_4:
    lui a0, %hi(.l167_5)
    fld fa5, %lo(.l167_5)(a0)
    fmul.d fa4, fa0, fa5
    fli.d fa5, 0.5
    fadd.d fa4, fa4, fa5
    fround.d fa3, fa4, rdn
    lui a0, %hi(.l167_6)
    fld fa2, %lo(.l167_6)(a0)
    lui a0, %hi(.l167_7)
    fld ft0, %lo(.l167_7)(a0)
    fcvt.w.d a0, fa4, rdn
    fmul.d fa4, fa3, fa2
    fadd.d fa4, fa0, fa4
    fmul.d fa2, fa3, ft0
    fadd.d fa0, fa2, fa4
    fsub.d ft0, fa0, fa4
    fsub.d ft1, fa0, ft0
    lui a1, %hi(.l167_8)
    fld ft2, %lo(.l167_8)(a1)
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
    lui a1, %hi(.l167_9)
    fld fa1, %lo(.l167_9)(a1)
    lui a1, %hi(.l167_10)
    fld fa0, %lo(.l167_10)(a1)
    lui a1, %hi(.l167_11)
    fld ft0, %lo(.l167_11)(a1)
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, ft0
    lui a1, %hi(.l167_12)
    fld fa0, %lo(.l167_12)(a1)
    lui a1, %hi(.l167_13)
    fld ft0, %lo(.l167_13)(a1)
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
    lui a1, %hi(.l167_14)
    fld ft0, %lo(.l167_14)(a1)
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
    blt a1, a0, .l167_15
    fsub.d fa4, fa4, fa0
    fadd.d fa3, fa3, fa4
    li a1, 1
    sub a1, a1, a0
    slli a1, a1, 20
    fmvp.d.x fa1, zero, a1
    fadd.d fa4, fa0, fa1
    lui a1, %hi(.l167_16)
    fld ft0, %lo(.l167_16)(a1)
    fsub.d fa4, fa4, fa1
    fsub.d fa2, fa0, fa4
    fadd.d fa2, fa3, fa2
    fmul.d fa3, fa1, ft0
    fmul.d fa5, fa3, fa5
    flt.d a1, fa5, fa2
    beqz a1, .l167_17
    fadd.d fa0, fa3, fa4
    tail scalbn
.l167_17:
    fli.d fa5, 0.5
    fneg.d fa5, fa5
    fmul.d fa5, fa3, fa5
    flt.d a1, fa2, fa5
    beqz a1, .l167_18
    fsub.d fa0, fa4, fa3
.l167_15:
    tail scalbn
.l167_18:
    fmv.d fa0, fa4
    tail scalbn
.l167_0:
    fmv.d fa5, fa0
    j .l167_2
    .section .rodata
    .balign 8
.l167_1:
    .quad 0x4086300000000000
.l167_3:
    .quad 0xc087500000000000
.l167_5:
    .quad 0x40471547652b82fe
.l167_6:
    .quad 0xbf962e42fee00000
.l167_7:
    .quad 0xbd9a39ef35600000
.l167_8:
    .quad 0xbb993c7673007e5f
.l167_9:
    .quad 0x3f2a01a01a01a01a
.l167_10:
    .quad 0x3f56c16c16c16c17
.l167_11:
    .quad 0x3f81111111111111
.l167_12:
    .quad 0x3fa5555555555555
.l167_13:
    .quad 0x3fc5555555555555
.l167_14:
    .quad 0x41a0000002000000
.l167_16:
    .quad 0x3cb0000000000000
    .balign 4

__lasm_exp.ilp32:
    fmvp.d.x fa4, a0, a1
    feq.d a0, fa4, fa4
    beqz a0, .l168_0
    lui a0, %hi(.l168_1)
    fld fa5, %lo(.l168_1)(a0)
    flt.d a0, fa5, fa4
    fli.d fa5, inf
    bnez a0, .l168_2
    lui a0, %hi(.l168_3)
    fld fa5, %lo(.l168_3)(a0)
    flt.d a0, fa4, fa5
    fcvt.d.w fa5, zero
    beqz a0, .l168_4
.l168_2:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
.l168_4:
    lui a0, %hi(.l168_5)
    fld fa5, %lo(.l168_5)(a0)
    fmvp.d.x fa3, a2, a3
    fmul.d fa2, fa4, fa5
    fli.d fa5, 0.5
    fadd.d fa2, fa2, fa5
    fround.d fa1, fa2, rdn
    lui a0, %hi(.l168_6)
    fld fa0, %lo(.l168_6)(a0)
    lui a0, %hi(.l168_7)
    fld ft0, %lo(.l168_7)(a0)
    fcvt.w.d a2, fa2, rdn
    fmul.d fa2, fa1, fa0
    fadd.d fa4, fa4, fa2
    fmul.d fa2, fa1, ft0
    fadd.d fa0, fa2, fa4
    fsub.d ft0, fa0, fa4
    fsub.d ft1, fa0, ft0
    lui a0, %hi(.l168_8)
    fld ft2, %lo(.l168_8)(a0)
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
    lui a0, %hi(.l168_9)
    fld fa1, %lo(.l168_9)(a0)
    lui a0, %hi(.l168_10)
    fld fa0, %lo(.l168_10)(a0)
    lui a0, %hi(.l168_11)
    fld ft0, %lo(.l168_11)(a0)
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, ft0
    lui a0, %hi(.l168_12)
    fld fa0, %lo(.l168_12)(a0)
    lui a0, %hi(.l168_13)
    fld ft0, %lo(.l168_13)(a0)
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
    lui a0, %hi(.l168_14)
    fld ft0, %lo(.l168_14)(a0)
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
    blt a0, a2, .l168_15
    fsub.d fa3, fa3, fa4
    fadd.d fa2, fa2, fa3
    li a0, 1
    sub a0, a0, a2
    slli a0, a0, 20
    fmvp.d.x fa1, zero, a0
    fadd.d fa3, fa4, fa1
    lui a0, %hi(.l168_16)
    fld fa0, %lo(.l168_16)(a0)
    fsub.d fa3, fa3, fa1
    fsub.d fa4, fa4, fa3
    fadd.d fa2, fa2, fa4
    fmul.d fa4, fa1, fa0
    fmul.d fa5, fa4, fa5
    flt.d a0, fa5, fa2
    beqz a0, .l168_17
    fadd.d fa4, fa4, fa3
    j .l168_15
.l168_17:
    fli.d fa5, 0.5
    fneg.d fa5, fa5
    fmul.d fa5, fa4, fa5
    flt.d a0, fa2, fa5
    beqz a0, .l168_18
    fsub.d fa4, fa3, fa4
    j .l168_15
.l168_18:
    fmv.d fa4, fa3
.l168_15:
    fmv.x.w a0, fa4
    fmvh.x.d a1, fa4
    tail scalbn
.l168_0:
    fmv.d fa5, fa4
    j .l168_2
    .section .rodata
    .balign 8
.l168_1:
    .quad 0x4086300000000000
.l168_3:
    .quad 0xc087500000000000
.l168_5:
    .quad 0x40471547652b82fe
.l168_6:
    .quad 0xbf962e42fee00000
.l168_7:
    .quad 0xbd9a39ef35600000
.l168_8:
    .quad 0xbb993c7673007e5f
.l168_9:
    .quad 0x3f2a01a01a01a01a
.l168_10:
    .quad 0x3f56c16c16c16c17
.l168_11:
    .quad 0x3f81111111111111
.l168_12:
    .quad 0x3fa5555555555555
.l168_13:
    .quad 0x3fc5555555555555
.l168_14:
    .quad 0x41a0000002000000
.l168_16:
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
    lui a0, %hi(.l171_0)
    fld fa5, %lo(.l171_0)(a0)
    fabs.d fa4, fa0
    flt.d a0, fa5, fa4
    beqz a0, .l171_1
    fcvt.d.w fa1, zero
.l171_2:
    lw ra, 12(sp)
    fld fs0, 0(sp)
    addi sp, sp, 16
    tail __lasm_exp
.l171_1:
    fround.d fa5, fa0, rdn
    feq.d a0, fa5, fa0
    beqz a0, .l171_3
    fcvt.w.d a0, fa0, rtz
    fli.d fa0, 1.0
    j .l171_4
.l171_3:
    lui a0, %hi(.l171_5)
    fld fa5, %lo(.l171_5)(a0)
    fli.d fa4, 0.5
    fadd.d fa4, fa0, fa4
    fround.d fs0, fa4, rdn
    flt.d a0, fa5, fs0
    beqz a0, .l171_6
    lui a0, %hi(.l171_7)
    fld fa5, %lo(.l171_7)(a0)
    lui a0, %hi(.l171_8)
    fld fa4, %lo(.l171_8)(a0)
    fsub.d fa3, fa0, fs0
    fmul.d fa5, fa3, fa5
    fmul.d fa4, fa3, fa4
    fsub.d fa2, fa4, fa3
    lui a0, %hi(.l171_9)
    fld fa1, %lo(.l171_9)(a0)
    lui a0, %hi(.l171_10)
    fld fa0, %lo(.l171_10)(a0)
    fsub.d fa4, fa4, fa2
    fmul.d fa2, fa4, fa1
    fsub.d fa2, fa2, fa5
    fmul.d ft0, fa4, fa0
    fsub.d fa2, fa2, ft0
    fsub.d fa4, fa3, fa4
    fmul.d fa1, fa4, fa1
    lui a0, %hi(.l171_11)
    fld ft0, %lo(.l171_11)(a0)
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
.l171_4:
    lw ra, 12(sp)
    fld fs0, 0(sp)
    addi sp, sp, 16
    tail scalbn
.l171_6:
    lui a0, %hi(.l171_7)
    fld fa5, %lo(.l171_7)(a0)
    lui a0, %hi(.l171_8)
    fld fa4, %lo(.l171_8)(a0)
    fmul.d fa5, fa0, fa5
    fmul.d fa4, fa0, fa4
    fsub.d fa3, fa4, fa0
    fsub.d fa4, fa4, fa3
    lui a0, %hi(.l171_9)
    fld fa3, %lo(.l171_9)(a0)
    lui a0, %hi(.l171_10)
    fld fa2, %lo(.l171_10)(a0)
    fsub.d fa1, fa0, fa4
    fmul.d ft0, fa4, fa3
    fsub.d ft0, ft0, fa5
    fmul.d fa4, fa4, fa2
    fsub.d fa4, ft0, fa4
    fmul.d fa3, fa1, fa3
    lui a0, %hi(.l171_11)
    fld ft0, %lo(.l171_11)(a0)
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
    j .l171_2
    .section .rodata
    .balign 8
.l171_0:
    .quad 0x4091300000000000
.l171_5:
    .quad 0xc08fe00000000000
.l171_7:
    .quad 0x3fe62e42fefa39ef
.l171_8:
    .quad 0x41a0000002000000
.l171_9:
    .quad 0x3fe62e4300000000
.l171_10:
    .quad 0x3e205c6110000000
.l171_11:
    .quad 0x3c7abc9e3b39803f
    .balign 4

exp2.ilp32:
    lui a2, %hi(.l172_0)
    fld fa4, %lo(.l172_0)(a2)
    fmvp.d.x fa5, a0, a1
    fabs.d fa3, fa5
    flt.d a0, fa4, fa3
    beqz a0, .l172_1
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    li a2, 0
    li a3, 0
    tail __lasm_exp
.l172_1:
    fround.d fa4, fa5, rdn
    feq.d a0, fa4, fa5
    beqz a0, .l172_2
    fcvt.w.d a2, fa5, rtz
    lui a1, 261888
    li a0, 0
    tail scalbn
.l172_2:
    lui a0, %hi(.l172_3)
    fld fa4, %lo(.l172_3)(a0)
    fli.d fa3, 0.5
    fadd.d fa3, fa5, fa3
    fround.d fa2, fa3, rdn
    flt.d a0, fa4, fa2
    beqz a0, .l172_4
    addi sp, sp, -16
    sw ra, 12(sp)
    lui a0, %hi(.l172_5)
    fld fa4, %lo(.l172_5)(a0)
    lui a0, %hi(.l172_6)
    fld fa3, %lo(.l172_6)(a0)
    fsub.d fa5, fa5, fa2
    fmul.d fa4, fa5, fa4
    fmul.d fa3, fa5, fa3
    fsd fa2, 0(sp)
    fsub.d fa2, fa3, fa5
    lui a0, %hi(.l172_7)
    fld fa1, %lo(.l172_7)(a0)
    lui a0, %hi(.l172_8)
    fld fa0, %lo(.l172_8)(a0)
    fsub.d fa3, fa3, fa2
    fmul.d fa2, fa3, fa1
    fsub.d fa2, fa2, fa4
    fmul.d ft0, fa3, fa0
    fsub.d fa2, fa2, ft0
    fsub.d fa3, fa5, fa3
    fmul.d fa1, fa3, fa1
    lui a0, %hi(.l172_9)
    fld ft0, %lo(.l172_9)(a0)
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
.l172_4:
    lui a0, %hi(.l172_5)
    fld fa4, %lo(.l172_5)(a0)
    lui a0, %hi(.l172_6)
    fld fa3, %lo(.l172_6)(a0)
    fmul.d fa4, fa5, fa4
    fmul.d fa3, fa5, fa3
    fsub.d fa2, fa3, fa5
    fsub.d fa3, fa3, fa2
    lui a0, %hi(.l172_7)
    fld fa2, %lo(.l172_7)(a0)
    lui a0, %hi(.l172_8)
    fld fa1, %lo(.l172_8)(a0)
    fsub.d fa0, fa5, fa3
    fmul.d ft0, fa3, fa2
    fsub.d ft0, ft0, fa4
    fmul.d fa3, fa3, fa1
    fsub.d fa3, ft0, fa3
    fmul.d fa2, fa0, fa2
    lui a0, %hi(.l172_9)
    fld ft0, %lo(.l172_9)(a0)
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
.l172_0:
    .quad 0x4091300000000000
.l172_3:
    .quad 0xc08fe00000000000
.l172_5:
    .quad 0x3fe62e42fefa39ef
.l172_6:
    .quad 0x41a0000002000000
.l172_7:
    .quad 0x3fe62e4300000000
.l172_8:
    .quad 0x3e205c6110000000
.l172_9:
    .quad 0x3c7abc9e3b39803f
    .balign 4

exp10:
    lui a0, %hi(.l173_0)
    fld fa5, %lo(.l173_0)(a0)
    fabs.d fa4, fa0
    flt.d a0, fa5, fa4
    beqz a0, .l173_1
    fli.d fa5, 3.0
    fmul.d fa0, fa0, fa5
    fcvt.d.w fa1, zero
    tail __lasm_exp
.l173_1:
    lui a0, %hi(.l173_2)
    fld fa5, %lo(.l173_2)(a0)
    lui a0, %hi(.l173_3)
    fld fa4, %lo(.l173_3)(a0)
    fmul.d fa5, fa0, fa5
    fmul.d fa4, fa0, fa4
    fsub.d fa3, fa4, fa0
    fsub.d fa4, fa4, fa3
    lui a0, %hi(.l173_4)
    fld fa3, %lo(.l173_4)(a0)
    lui a0, %hi(.l173_5)
    fld fa2, %lo(.l173_5)(a0)
    fsub.d fa1, fa0, fa4
    fmul.d ft0, fa4, fa3
    fsub.d ft0, ft0, fa5
    fmul.d fa4, fa4, fa2
    fadd.d fa4, fa4, ft0
    fmul.d fa3, fa1, fa3
    lui a0, %hi(.l173_6)
    fld ft0, %lo(.l173_6)(a0)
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
.l173_0:
    .quad 0x4079000000000000
.l173_2:
    .quad 0x40026bb1bbb55516
.l173_3:
    .quad 0x41a0000002000000
.l173_4:
    .quad 0x40026bb1b8000000
.l173_5:
    .quad 0x3e5daaa8b0000000
.l173_6:
    .quad 0xbcaf48ad494ea3e9
    .balign 4

exp10.ilp32:
    lui a2, %hi(.l174_0)
    fld fa4, %lo(.l174_0)(a2)
    fmvp.d.x fa5, a0, a1
    fabs.d fa3, fa5
    flt.d a0, fa4, fa3
    beqz a0, .l174_1
    fli.d fa4, 3.0
    fmul.d fa5, fa5, fa4
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    li a2, 0
    li a3, 0
    tail __lasm_exp
.l174_1:
    lui a0, %hi(.l174_2)
    fld fa4, %lo(.l174_2)(a0)
    lui a0, %hi(.l174_3)
    fld fa3, %lo(.l174_3)(a0)
    fmul.d fa4, fa5, fa4
    fmul.d fa3, fa5, fa3
    fsub.d fa2, fa3, fa5
    fsub.d fa3, fa3, fa2
    lui a0, %hi(.l174_4)
    fld fa2, %lo(.l174_4)(a0)
    lui a0, %hi(.l174_5)
    fld fa1, %lo(.l174_5)(a0)
    fsub.d fa0, fa5, fa3
    fmul.d ft0, fa3, fa2
    fsub.d ft0, ft0, fa4
    fmul.d fa3, fa3, fa1
    fadd.d fa3, fa3, ft0
    fmul.d fa2, fa0, fa2
    lui a0, %hi(.l174_6)
    fld ft0, %lo(.l174_6)(a0)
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
.l174_0:
    .quad 0x4079000000000000
.l174_2:
    .quad 0x40026bb1bbb55516
.l174_3:
    .quad 0x41a0000002000000
.l174_4:
    .quad 0x40026bb1b8000000
.l174_5:
    .quad 0x3e5daaa8b0000000
.l174_6:
    .quad 0xbcaf48ad494ea3e9
    .balign 4

__lasm_expm1:
    lui a0, %hi(.l175_0)
    fld fa5, %lo(.l175_0)(a0)
    fmul.d fa5, fa0, fa5
    fli.d fa4, 0.5
    fadd.d fa5, fa5, fa4
    fround.d fa3, fa5, rdn
    lui a0, %hi(.l175_1)
    fld fa2, %lo(.l175_1)(a0)
    lui a0, %hi(.l175_2)
    fld fa1, %lo(.l175_2)(a0)
    fcvt.w.d a0, fa5, rdn
    fmul.d fa5, fa3, fa2
    fadd.d fa5, fa0, fa5
    fmul.d fa2, fa3, fa1
    fadd.d fa1, fa2, fa5
    fsub.d fa0, fa1, fa5
    fsub.d ft0, fa1, fa0
    lui a1, %hi(.l175_3)
    fld ft1, %lo(.l175_3)(a1)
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
    lui a1, %hi(.l175_4)
    fld fa1, %lo(.l175_4)(a1)
    lui a1, %hi(.l175_5)
    fld fa0, %lo(.l175_5)(a1)
    lui a1, %hi(.l175_6)
    fld ft0, %lo(.l175_6)(a1)
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, ft0
    lui a1, %hi(.l175_7)
    fld fa0, %lo(.l175_7)(a1)
    lui a1, %hi(.l175_8)
    fld ft0, %lo(.l175_8)(a1)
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
    lui a1, %hi(.l175_9)
    fld fa0, %lo(.l175_9)(a1)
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
.l175_0:
    .quad 0x40471547652b82fe
.l175_1:
    .quad 0xbf962e42fee00000
.l175_2:
    .quad 0xbd9a39ef35600000
.l175_3:
    .quad 0xbb993c7673007e5f
.l175_4:
    .quad 0x3f2a01a01a01a01a
.l175_5:
    .quad 0x3f56c16c16c16c17
.l175_6:
    .quad 0x3f81111111111111
.l175_7:
    .quad 0x3fa5555555555555
.l175_8:
    .quad 0x3fc5555555555555
.l175_9:
    .quad 0x41a0000002000000
    .balign 4

__lasm_expm1.ilp32:
    lui a3, %hi(.l176_0)
    fld fa5, %lo(.l176_0)(a3)
    fmvp.d.x fa4, a1, a2
    fmul.d fa5, fa4, fa5
    fli.d fa3, 0.5
    fadd.d fa5, fa5, fa3
    fround.d fa2, fa5, rdn
    lui a1, %hi(.l176_1)
    fld fa1, %lo(.l176_1)(a1)
    lui a1, %hi(.l176_2)
    fld fa0, %lo(.l176_2)(a1)
    fcvt.w.d a1, fa5, rdn
    fmul.d fa5, fa2, fa1
    fadd.d fa5, fa4, fa5
    fmul.d fa4, fa2, fa0
    fadd.d fa1, fa4, fa5
    fsub.d fa0, fa1, fa5
    fsub.d ft0, fa1, fa0
    lui a2, %hi(.l176_3)
    fld ft1, %lo(.l176_3)(a2)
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
    lui a2, %hi(.l176_4)
    fld fa1, %lo(.l176_4)(a2)
    lui a2, %hi(.l176_5)
    fld fa0, %lo(.l176_5)(a2)
    lui a2, %hi(.l176_6)
    fld ft0, %lo(.l176_6)(a2)
    fmul.d fa1, fa4, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa4, fa1
    fadd.d fa1, fa1, ft0
    lui a2, %hi(.l176_7)
    fld fa0, %lo(.l176_7)(a2)
    lui a2, %hi(.l176_8)
    fld ft0, %lo(.l176_8)(a2)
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
    lui a2, %hi(.l176_9)
    fld fa0, %lo(.l176_9)(a2)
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
.l176_0:
    .quad 0x40471547652b82fe
.l176_1:
    .quad 0xbf962e42fee00000
.l176_2:
    .quad 0xbd9a39ef35600000
.l176_3:
    .quad 0xbb993c7673007e5f
.l176_4:
    .quad 0x3f2a01a01a01a01a
.l176_5:
    .quad 0x3f56c16c16c16c17
.l176_6:
    .quad 0x3f81111111111111
.l176_7:
    .quad 0x3fa5555555555555
.l176_8:
    .quad 0x3fc5555555555555
.l176_9:
    .quad 0x41a0000002000000
    .balign 4

expm1:
    fcvt.d.w fa5, zero
    flt.d a0, fa0, fa5
    flt.d a1, fa5, fa0
    or a0, a1, a0
    beqz a0, .l177_0
    lui a0, %hi(.l177_1)
    fld fa5, %lo(.l177_1)(a0)
    fabs.d fa4, fa0
    flt.d a0, fa4, fa5
    beqz a0, .l177_2
.l177_0:
    fmv.d fa5, fa0
.l177_3:
    fmv.d fa0, fa5
    ret
.l177_2:
    lui a0, %hi(.l177_4)
    fld fa5, %lo(.l177_4)(a0)
    flt.d a0, fa5, fa0
    beqz a0, .l177_5
    fcvt.d.w fa1, zero
    tail __lasm_exp
.l177_5:
    lui a0, %hi(.l177_6)
    fld fa5, %lo(.l177_6)(a0)
    flt.d a0, fa0, fa5
    fli.d fa5, -1.0
    bnez a0, .l177_3
    lui a0, %hi(.l177_7)
    fld fa5, %lo(.l177_7)(a0)
    flt.d a0, fa4, fa5
    beqz a0, .l177_8
    fmul.d fa5, fa0, fa0
    fli.d fa4, 0.5
    fmul.d fa4, fa5, fa4
    fadd.d fa3, fa4, fa0
    fsub.d fa2, fa0, fa3
    fadd.d fa4, fa4, fa2
    lui a0, %hi(.l177_9)
    fld fa2, %lo(.l177_9)(a0)
    lui a0, %hi(.l177_10)
    fld fa1, %lo(.l177_10)(a0)
    lui a0, %hi(.l177_11)
    fld ft0, %lo(.l177_11)(a0)
    fmul.d fa2, fa0, fa2
    fadd.d fa2, fa2, fa1
    fmul.d fa2, fa2, fa0
    fadd.d fa2, fa2, ft0
    lui a0, %hi(.l177_12)
    fld fa1, %lo(.l177_12)(a0)
    fmul.d fa2, fa2, fa0
    lui a0, %hi(.l177_13)
    fld ft0, %lo(.l177_13)(a0)
    fadd.d fa2, fa2, fa1
    fmul.d fa5, fa5, fa0
    fmul.d fa2, fa2, fa0
    fadd.d fa2, fa2, ft0
    fmul.d fa5, fa5, fa2
    fadd.d fa5, fa4, fa5
    fadd.d fa5, fa3, fa5
    j .l177_3
.l177_8:
    addi sp, sp, -16
    sw ra, 12(sp)
    call __lasm_expm1
    fmv.d fa5, fa0
    lw ra, 12(sp)
    addi sp, sp, 16
    j .l177_3
    .section .rodata
    .balign 8
.l177_1:
    .quad 0x3c90000000000000
.l177_4:
    .quad 0x4086280000000000
.l177_6:
    .quad 0xc044000000000000
.l177_7:
    .quad 0x3f761e4f765fd8ae
.l177_9:
    .quad 0x3f2a01a01a01a01a
.l177_10:
    .quad 0x3f56c16c16c16c17
.l177_11:
    .quad 0x3f81111111111111
.l177_12:
    .quad 0x3fa5555555555555
.l177_13:
    .quad 0x3fc5555555555555
    .balign 4

expm1.ilp32:
    fmvp.d.x fa5, a0, a1
    fcvt.d.w fa4, zero
    flt.d a0, fa5, fa4
    flt.d a1, fa4, fa5
    or a0, a1, a0
    beqz a0, .l178_0
    lui a0, %hi(.l178_1)
    fld fa3, %lo(.l178_1)(a0)
    fabs.d fa4, fa5
    flt.d a0, fa4, fa3
    beqz a0, .l178_2
.l178_0:
    fmv.d fa3, fa5
.l178_3:
    fmv.x.w a0, fa3
    fmvh.x.d a1, fa3
    ret
.l178_2:
    lui a0, %hi(.l178_4)
    fld fa3, %lo(.l178_4)(a0)
    flt.d a0, fa3, fa5
    beqz a0, .l178_5
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    li a2, 0
    li a3, 0
    tail __lasm_exp
.l178_5:
    lui a0, %hi(.l178_6)
    fld fa3, %lo(.l178_6)(a0)
    flt.d a0, fa5, fa3
    fli.d fa3, -1.0
    bnez a0, .l178_3
    lui a0, %hi(.l178_7)
    fld fa3, %lo(.l178_7)(a0)
    flt.d a0, fa4, fa3
    beqz a0, .l178_8
    fmul.d fa4, fa5, fa5
    fli.d fa3, 0.5
    fmul.d fa3, fa4, fa3
    fadd.d fa2, fa3, fa5
    fsub.d fa1, fa5, fa2
    fadd.d fa3, fa3, fa1
    lui a0, %hi(.l178_9)
    fld fa1, %lo(.l178_9)(a0)
    lui a0, %hi(.l178_10)
    fld fa0, %lo(.l178_10)(a0)
    lui a0, %hi(.l178_11)
    fld ft0, %lo(.l178_11)(a0)
    fmul.d fa1, fa5, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa1, fa5
    fadd.d fa1, fa1, ft0
    lui a0, %hi(.l178_12)
    fld fa0, %lo(.l178_12)(a0)
    fmul.d fa1, fa1, fa5
    lui a0, %hi(.l178_13)
    fld ft0, %lo(.l178_13)(a0)
    fadd.d fa1, fa1, fa0
    fmul.d fa4, fa4, fa5
    fmul.d fa5, fa1, fa5
    fadd.d fa5, fa5, ft0
    fmul.d fa5, fa4, fa5
    fadd.d fa5, fa3, fa5
    fadd.d fa3, fa2, fa5
    j .l178_3
.l178_8:
    addi sp, sp, -32
    sw ra, 28(sp)
    fmv.x.w a1, fa5
    fmvh.x.d a2, fa5
    addi a0, sp, 8
    call __lasm_expm1
    fld fa3, 8(sp)
    lw ra, 28(sp)
    addi sp, sp, 32
    j .l178_3
    .section .rodata
    .balign 8
.l178_1:
    .quad 0x3c90000000000000
.l178_4:
    .quad 0x4086280000000000
.l178_6:
    .quad 0xc044000000000000
.l178_7:
    .quad 0x3f761e4f765fd8ae
.l178_9:
    .quad 0x3f2a01a01a01a01a
.l178_10:
    .quad 0x3f56c16c16c16c17
.l178_11:
    .quad 0x3f81111111111111
.l178_12:
    .quad 0x3fa5555555555555
.l178_13:
    .quad 0x3fc5555555555555
    .balign 4

__lasm_log:
    fli.d fa5, min
    flt.d a0, fa0, fa5
    neg a1, a0
    andi a1, a1, -54
    beqz a0, .l179_0
    lui a0, %hi(.l179_1)
    fld fa5, %lo(.l179_1)(a0)
    fmul.d fa0, fa0, fa5
    fmul.d fa1, fa1, fa5
.l179_0:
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
    blt a4, a0, .l179_2
    li a4, 1023
    sub a4, a4, a0
    slli a4, a4, 20
    fmvp.d.x fa4, zero, a4
    fmul.d fa4, fa1, fa4
.l179_2:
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
    lui a2, %hi(.l179_3)
    fld fa3, %lo(.l179_3)(a2)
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
    lui a2, %hi(.l179_4)
    fld fa0, %lo(.l179_4)(a2)
    fmul.d fa1, fa1, fa1
    fadd.d fa3, fa1, fa3
    fmul.d fa1, fa5, fa2
    fmul.d fa0, fa5, fa0
    lui a2, %hi(.l179_5)
    fld ft0, %lo(.l179_5)(a2)
    fli.d ft1, 0.125
    fadd.d fa0, fa0, ft1
    fmul.d fa0, fa5, fa0
    fsub.d fa0, ft0, fa0
    lui a2, %hi(.l179_6)
    fld ft0, %lo(.l179_6)(a2)
    lui a2, %hi(.l179_7)
    fld ft1, %lo(.l179_7)(a2)
    fmul.d fa0, fa5, fa0
    fsub.d fa0, ft0, fa0
    fmul.d fa0, fa5, fa0
    fsub.d fa0, ft1, fa0
    fmul.d fa0, fa5, fa0
    lui a2, %hi(.l179_8)
    fld ft0, %lo(.l179_8)(a2)
    fli.d ft1, 0.25
    fsub.d fa0, ft1, fa0
    fmul.d fa0, fa5, fa0
    fsub.d fa0, ft0, fa0
    lui a2, %hi(.l179_9)
    fld ft0, %lo(.l179_9)(a2)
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
    lui a1, %hi(.l179_10)
    fld ft1, %lo(.l179_10)(a1)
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
.l179_1:
    .quad 0x4350000000000000
.l179_3:
    .quad 0x41a0000002000000
.l179_4:
    .quad 0xbfbc71c71c71c71c
.l179_5:
    .quad 0x3fc2492492492492
.l179_6:
    .quad 0x3fc5555555555555
.l179_7:
    .quad 0x3fc999999999999a
.l179_8:
    .quad 0x3fd5555555555555
.l179_9:
    .quad 0x3fe62e42fefa2000
.l179_10:
    .quad 0x3d69ef35793c7673
    .balign 4

__lasm_log.ilp32:
    fmvp.d.x fa5, a3, a4
    fmvp.d.x fa4, a1, a2
    fli.d fa3, min
    flt.d a1, fa4, fa3
    neg a2, a1
    andi a2, a2, -54
    beqz a1, .l180_0
    lui a1, %hi(.l180_1)
    fld fa3, %lo(.l180_1)(a1)
    fmul.d fa4, fa4, fa3
    fmul.d fa5, fa5, fa3
.l180_0:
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
    blt a5, a1, .l180_2
    li a5, 1023
    sub a5, a5, a1
    slli a5, a5, 20
    fmvp.d.x fa3, zero, a5
    fmul.d fa3, fa5, fa3
.l180_2:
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
    lui a3, %hi(.l180_3)
    fld fa3, %lo(.l180_3)(a3)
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
    lui a3, %hi(.l180_4)
    fld fa0, %lo(.l180_4)(a3)
    fmul.d fa1, fa1, fa1
    fadd.d fa3, fa1, fa3
    fmul.d fa1, fa5, fa2
    fmul.d fa0, fa5, fa0
    lui a3, %hi(.l180_5)
    fld ft0, %lo(.l180_5)(a3)
    fli.d ft1, 0.125
    fadd.d fa0, fa0, ft1
    fmul.d fa0, fa5, fa0
    fsub.d fa0, ft0, fa0
    lui a3, %hi(.l180_6)
    fld ft0, %lo(.l180_6)(a3)
    lui a3, %hi(.l180_7)
    fld ft1, %lo(.l180_7)(a3)
    fmul.d fa0, fa5, fa0
    fsub.d fa0, ft0, fa0
    fmul.d fa0, fa5, fa0
    fsub.d fa0, ft1, fa0
    fmul.d fa0, fa5, fa0
    lui a3, %hi(.l180_8)
    fld ft0, %lo(.l180_8)(a3)
    fli.d ft1, 0.25
    fsub.d fa0, ft1, fa0
    fmul.d fa0, fa5, fa0
    fsub.d fa0, ft0, fa0
    lui a3, %hi(.l180_9)
    fld ft0, %lo(.l180_9)(a3)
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
    lui a2, %hi(.l180_10)
    fld ft1, %lo(.l180_10)(a2)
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
.l180_1:
    .quad 0x4350000000000000
.l180_3:
    .quad 0x41a0000002000000
.l180_4:
    .quad 0xbfbc71c71c71c71c
.l180_5:
    .quad 0x3fc2492492492492
.l180_6:
    .quad 0x3fc5555555555555
.l180_7:
    .quad 0x3fc999999999999a
.l180_8:
    .quad 0x3fd5555555555555
.l180_9:
    .quad 0x3fe62e42fefa2000
.l180_10:
    .quad 0x3d69ef35793c7673
    .balign 4

log:
    fmv.d fa5, fa0
    fclass.d a0, fa0
    andi a0, a0, 96
    beqz a0, .l181_0
    addi sp, sp, -16
    sw ra, 12(sp)
    fcvt.d.w fa1, zero
    fmv.d fa0, fa5
    call __lasm_log
    lw ra, 12(sp)
    addi sp, sp, 16
    ret
.l181_0:
    fcvt.d.w fa4, zero
    feq.d a0, fa5, fa4
    flt.d a1, fa5, fa4
    fli.d fa0, nan
    bnez a1, .l181_1
    fmv.d fa0, fa5
.l181_1:
    bnez a0, .l181_2
    ret
.l181_2:
    fli.d fa5, inf
    fneg.d fa0, fa5
    ret

log.ilp32:
    fmvp.d.x fa4, a0, a1
    fclass.d a0, fa4
    andi a0, a0, 96
    beqz a0, .l182_0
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
    j .l182_1
.l182_0:
    fcvt.d.w fa5, zero
    feq.d a0, fa4, fa5
    flt.d a1, fa4, fa5
    fli.d fa5, nan
    bnez a1, .l182_2
    fmv.d fa5, fa4
.l182_2:
    beqz a0, .l182_1
    fli.d fa5, inf
    fneg.d fa5, fa5
.l182_1:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret

log2:
    fmv.d fa5, fa0
    fclass.d a0, fa0
    andi a0, a0, 96
    beqz a0, .l183_0
    addi sp, sp, -16
    sw ra, 12(sp)
    fcvt.d.w fa1, zero
    fmv.d fa0, fa5
    call __lasm_log
    lui a0, %hi(.l183_1)
    fld fa5, %lo(.l183_1)(a0)
    lui a0, %hi(.l183_2)
    fld fa4, %lo(.l183_2)(a0)
    fmul.d fa3, fa0, fa5
    fmul.d fa4, fa0, fa4
    fsub.d fa2, fa4, fa0
    fsub.d fa4, fa4, fa2
    lui a0, %hi(.l183_3)
    fld fa2, %lo(.l183_3)(a0)
    lui a0, %hi(.l183_4)
    fld ft0, %lo(.l183_4)(a0)
    fsub.d ft1, fa0, fa4
    fmul.d ft2, fa4, fa2
    fsub.d ft2, ft2, fa3
    fmul.d fa4, fa4, ft0
    fsub.d fa4, ft2, fa4
    fmul.d fa2, ft1, fa2
    lui a0, %hi(.l183_5)
    fld ft2, %lo(.l183_5)(a0)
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
.l183_0:
    fcvt.d.w fa4, zero
    feq.d a0, fa5, fa4
    flt.d a1, fa5, fa4
    fli.d fa0, nan
    bnez a1, .l183_6
    fmv.d fa0, fa5
.l183_6:
    bnez a0, .l183_7
    ret
.l183_7:
    fli.d fa5, inf
    fneg.d fa0, fa5
    ret
    .section .rodata
    .balign 8
.l183_1:
    .quad 0x3ff71547652b82fe
.l183_2:
    .quad 0x41a0000002000000
.l183_3:
    .quad 0x3ff7154768000000
.l183_4:
    .quad 0x3e46a3e810000000
.l183_5:
    .quad 0x3c7777d0ffda0d24
    .balign 4

log2.ilp32:
    fmvp.d.x fa4, a0, a1
    fclass.d a0, fa4
    andi a0, a0, 96
    beqz a0, .l184_0
    addi sp, sp, -32
    sw ra, 28(sp)
    fmv.x.w a1, fa4
    fmvh.x.d a2, fa4
    addi a0, sp, 8
    li a3, 0
    li a4, 0
    call __lasm_log
    fld fa5, 8(sp)
    lui a0, %hi(.l184_1)
    fld fa4, %lo(.l184_1)(a0)
    lui a0, %hi(.l184_2)
    fld fa3, %lo(.l184_2)(a0)
    fmul.d fa2, fa5, fa4
    fmul.d fa3, fa5, fa3
    fsub.d fa1, fa3, fa5
    fsub.d fa3, fa3, fa1
    lui a0, %hi(.l184_3)
    fld fa1, %lo(.l184_3)(a0)
    lui a0, %hi(.l184_4)
    fld fa0, %lo(.l184_4)(a0)
    fsub.d ft0, fa5, fa3
    fmul.d ft1, fa3, fa1
    fsub.d ft1, ft1, fa2
    fmul.d fa3, fa3, fa0
    fsub.d fa3, ft1, fa3
    fmul.d fa1, ft0, fa1
    fadd.d fa3, fa1, fa3
    lui a0, %hi(.l184_5)
    fld fa1, %lo(.l184_5)(a0)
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
    j .l184_6
.l184_0:
    fcvt.d.w fa5, zero
    feq.d a0, fa4, fa5
    flt.d a1, fa4, fa5
    fli.d fa5, nan
    bnez a1, .l184_7
    fmv.d fa5, fa4
.l184_7:
    beqz a0, .l184_6
    fli.d fa5, inf
    fneg.d fa5, fa5
.l184_6:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
    .section .rodata
    .balign 8
.l184_1:
    .quad 0x3ff71547652b82fe
.l184_2:
    .quad 0x41a0000002000000
.l184_3:
    .quad 0x3ff7154768000000
.l184_4:
    .quad 0x3e46a3e810000000
.l184_5:
    .quad 0x3c7777d0ffda0d24
    .balign 4

log10:
    fmv.d fa5, fa0
    fclass.d a0, fa0
    andi a0, a0, 96
    beqz a0, .l185_0
    addi sp, sp, -16
    sw ra, 12(sp)
    fcvt.d.w fa1, zero
    fmv.d fa0, fa5
    call __lasm_log
    lui a0, %hi(.l185_1)
    fld fa5, %lo(.l185_1)(a0)
    lui a0, %hi(.l185_2)
    fld fa4, %lo(.l185_2)(a0)
    fmul.d fa3, fa0, fa5
    fmul.d fa4, fa0, fa4
    fsub.d fa2, fa4, fa0
    fsub.d fa4, fa4, fa2
    lui a0, %hi(.l185_3)
    fld fa2, %lo(.l185_3)(a0)
    lui a0, %hi(.l185_4)
    fld ft0, %lo(.l185_4)(a0)
    fsub.d ft1, fa0, fa4
    fmul.d ft2, fa4, fa2
    fsub.d ft2, ft2, fa3
    fmul.d fa4, fa4, ft0
    fsub.d fa4, ft2, fa4
    fmul.d fa2, ft1, fa2
    lui a0, %hi(.l185_5)
    fld ft2, %lo(.l185_5)(a0)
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
.l185_0:
    fcvt.d.w fa4, zero
    feq.d a0, fa5, fa4
    flt.d a1, fa5, fa4
    fli.d fa0, nan
    bnez a1, .l185_6
    fmv.d fa0, fa5
.l185_6:
    bnez a0, .l185_7
    ret
.l185_7:
    fli.d fa5, inf
    fneg.d fa0, fa5
    ret
    .section .rodata
    .balign 8
.l185_1:
    .quad 0x3fdbcb7b1526e50e
.l185_2:
    .quad 0x41a0000002000000
.l185_3:
    .quad 0x3fdbcb7b18000000
.l185_4:
    .quad 0x3e26c8d790000000
.l185_5:
    .quad 0x3c695355baaafad3
    .balign 4

log10.ilp32:
    fmvp.d.x fa4, a0, a1
    fclass.d a0, fa4
    andi a0, a0, 96
    beqz a0, .l186_0
    addi sp, sp, -32
    sw ra, 28(sp)
    fmv.x.w a1, fa4
    fmvh.x.d a2, fa4
    addi a0, sp, 8
    li a3, 0
    li a4, 0
    call __lasm_log
    fld fa5, 8(sp)
    lui a0, %hi(.l186_1)
    fld fa4, %lo(.l186_1)(a0)
    lui a0, %hi(.l186_2)
    fld fa3, %lo(.l186_2)(a0)
    fmul.d fa2, fa5, fa4
    fmul.d fa3, fa5, fa3
    fsub.d fa1, fa3, fa5
    fsub.d fa3, fa3, fa1
    lui a0, %hi(.l186_3)
    fld fa1, %lo(.l186_3)(a0)
    lui a0, %hi(.l186_4)
    fld fa0, %lo(.l186_4)(a0)
    fsub.d ft0, fa5, fa3
    fmul.d ft1, fa3, fa1
    fsub.d ft1, ft1, fa2
    fmul.d fa3, fa3, fa0
    fsub.d fa3, ft1, fa3
    fmul.d fa1, ft0, fa1
    fadd.d fa3, fa1, fa3
    lui a0, %hi(.l186_5)
    fld fa1, %lo(.l186_5)(a0)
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
    j .l186_6
.l186_0:
    fcvt.d.w fa5, zero
    feq.d a0, fa4, fa5
    flt.d a1, fa4, fa5
    fli.d fa5, nan
    bnez a1, .l186_7
    fmv.d fa5, fa4
.l186_7:
    beqz a0, .l186_6
    fli.d fa5, inf
    fneg.d fa5, fa5
.l186_6:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
    .section .rodata
    .balign 8
.l186_1:
    .quad 0x3fdbcb7b1526e50e
.l186_2:
    .quad 0x41a0000002000000
.l186_3:
    .quad 0x3fdbcb7b18000000
.l186_4:
    .quad 0x3e26c8d790000000
.l186_5:
    .quad 0x3c695355baaafad3
    .balign 4

log1p:
    fli.d fa5, inf
    flt.d a0, fa0, fa5
    flt.d a1, fa5, fa0
    or a0, a1, a0
    beqz a0, .l187_0
    lui a0, %hi(.l187_1)
    fld fa5, %lo(.l187_1)(a0)
    fabs.d fa4, fa0
    flt.d a0, fa4, fa5
    bnez a0, .l187_0
    fli.d fa4, -1.0
    fle.d a0, fa0, fa4
    bnez a0, .l187_2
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
.l187_0:
    ret
.l187_2:
    feq.d a0, fa0, fa4
    bnez a0, .l187_3
    fli.d fa0, nan
    ret
.l187_3:
    fli.d fa5, inf
    fneg.d fa0, fa5
    ret
    .section .rodata
    .balign 8
.l187_1:
    .quad 0x3c90000000000000
    .balign 4

log1p.ilp32:
    fmvp.d.x fa5, a0, a1
    fli.d fa4, inf
    flt.d a0, fa5, fa4
    flt.d a1, fa4, fa5
    or a0, a1, a0
    beqz a0, .l188_0
    lui a0, %hi(.l188_1)
    fld fa4, %lo(.l188_1)(a0)
    fabs.d fa3, fa5
    flt.d a0, fa3, fa4
    bnez a0, .l188_0
    fli.d fa4, -1.0
    fle.d a0, fa5, fa4
    bnez a0, .l188_2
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
    j .l188_0
.l188_2:
    feq.d a0, fa5, fa4
    bnez a0, .l188_3
    fli.d fa5, nan
    j .l188_0
.l188_3:
    fli.d fa5, inf
    fneg.d fa5, fa5
.l188_0:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
    .section .rodata
    .balign 8
.l188_1:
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
    bnez a0, .l189_0
    fmv.d fs1, fa1
    fcvt.d.w fa5, zero
    feq.d a0, fa1, fa5
    bnez a0, .l189_0
    feq.d a0, fs1, fs1
    feq.d a1, fs0, fs0
    and a0, a1, a0
    beqz a0, .l189_1
    lui a0, %hi(.l189_2)
    fld fa5, %lo(.l189_2)(a0)
    li s0, 0
    fabs.d fs2, fs1
    fle.d a0, fa5, fs2
    fround.d fa4, fs1, rtz
    feq.d s1, fa4, fs1
    flt.d a1, fs2, fa5
    or s1, a0, s1
    beqz a1, .l189_3
    beqz s1, .l189_3
    fmv.d fa0, fs1
    call __fixdfdi
    andi s0, a0, 1
.l189_3:
    fli.d fa0, inf
    feq.d a0, fs2, fa0
    fabs.d fa5, fs0
    beqz a0, .l189_4
    fli.d fa3, 1.0
    feq.d a0, fa5, fa3
    fcvt.d.w fa4, zero
    bnez a0, .l189_5
    flt.d a0, fa3, fa5
    flt.d a1, fa4, fs1
    xori a1, a1, 1
    bne a0, a1, .l189_0
    fmv.d fa0, fa4
    j .l189_0
.l189_4:
    fcvt.d.w fa4, zero
    feq.d a0, fs0, fa4
    bnez a0, .l189_6
    fli.d fa4, inf
    feq.d a0, fa5, fa4
    bnez a0, .l189_6
    fcvt.d.w fa4, zero
    flt.d a0, fs0, fa4
    xori a1, s1, 1
    and a0, a0, a1
    fli.d fa0, nan
    bnez a0, .l189_0
    fli.d fa0, 1.0
    feq.d a0, fa5, fa0
    bnez a0, .l189_7
    lui a0, %hi(.l189_8)
    fld fa4, %lo(.l189_8)(a0)
    flt.d a0, fa4, fs2
    beqz a0, .l189_9
    fli.d fa4, 1.0
    flt.d a0, fa4, fa5
    fcvt.d.w fa5, zero
    flt.d a1, fa5, fs1
    xori a1, a1, 1
    fli.d fa0, inf
    bne a0, a1, .l189_7
    fmv.d fa0, fa5
    j .l189_7
.l189_5:
    fli.d fa0, 1.0
    j .l189_0
.l189_6:
    fcvt.d.w fa5, zero
    feq.d a0, fs0, fa5
    flt.d a1, fs1, fa5
    xori a1, a1, 1
    bne a0, a1, .l189_10
    fmv.d fa0, fa5
.l189_10:
    beqz s0, .l189_0
    fsgnj.d fa0, fa0, fs0
    j .l189_0
.l189_9:
    fcvt.d.w fs2, zero
    fmv.d fa0, fa5
    fmv.d fa1, fs2
    call __lasm_log
    lui a0, %hi(.l189_11)
    fld fa5, %lo(.l189_11)(a0)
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
.l189_7:
    fcvt.d.w fa5, zero
    flt.d a0, fs0, fa5
    and a0, a0, s0
    beqz a0, .l189_0
    fneg.d fa0, fa0
.l189_0:
    lw ra, 44(sp)
    lw s0, 40(sp)
    lw s1, 36(sp)
    fld fs0, 24(sp)
    fld fs1, 16(sp)
    fld fs2, 8(sp)
    addi sp, sp, 48
    ret
.l189_1:
    fadd.d fa0, fs0, fs1
    j .l189_0
    .section .rodata
    .balign 8
.l189_2:
    .quad 0x4340000000000000
.l189_8:
    .quad 0x4400000000000000
.l189_11:
    .quad 0x41a0000002000000
    .balign 4

pow.ilp32:
    fmvp.d.x fa3, a0, a1
    fli.d fa5, 1.0
    feq.d a0, fa3, fa5
    bnez a0, .l190_0
    fmvp.d.x fa1, a2, a3
    fcvt.d.w fa4, zero
    feq.d a0, fa1, fa4
    bnez a0, .l190_0
    feq.d a0, fa1, fa1
    feq.d a1, fa3, fa3
    and a0, a1, a0
    beqz a0, .l190_1
    addi sp, sp, -64
    sw ra, 60(sp)
    sw s0, 56(sp)
    sw s1, 52(sp)
    lui a0, %hi(.l190_2)
    fld fa5, %lo(.l190_2)(a0)
    li s0, 0
    fabs.d fa2, fa1
    fle.d a0, fa5, fa2
    fround.d fa4, fa1, rtz
    feq.d s1, fa4, fa1
    flt.d a1, fa2, fa5
    or s1, a0, s1
    beqz a1, .l190_3
    beqz s1, .l190_3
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
.l190_3:
    fli.d fa5, inf
    feq.d a0, fa2, fa5
    fabs.d fa4, fa3
    beqz a0, .l190_4
    fli.d fa2, 1.0
    feq.d a0, fa4, fa2
    fcvt.d.w fa3, zero
    bnez a0, .l190_5
    flt.d a0, fa2, fa4
    flt.d a1, fa3, fa1
    xori a1, a1, 1
    bne a0, a1, .l190_6
    fmv.d fa5, fa3
    j .l190_6
.l190_4:
    fcvt.d.w fa5, zero
    feq.d a0, fa3, fa5
    bnez a0, .l190_7
    fli.d fa5, inf
    feq.d a0, fa4, fa5
    bnez a0, .l190_7
    fcvt.d.w fa5, zero
    flt.d a0, fa3, fa5
    xori a1, s1, 1
    and a0, a0, a1
    fli.d fa5, nan
    bnez a0, .l190_6
    fli.d fa5, 1.0
    feq.d a0, fa4, fa5
    bnez a0, .l190_8
    lui a0, %hi(.l190_9)
    fld fa5, %lo(.l190_9)(a0)
    flt.d a0, fa5, fa2
    beqz a0, .l190_10
    fli.d fa5, 1.0
    flt.d a0, fa5, fa4
    fcvt.d.w fa4, zero
    flt.d a1, fa4, fa1
    xori a1, a1, 1
    fli.d fa5, inf
    bne a0, a1, .l190_8
    fmv.d fa5, fa4
    j .l190_8
.l190_5:
    fli.d fa5, 1.0
    j .l190_6
.l190_7:
    fcvt.d.w fa4, zero
    feq.d a0, fa3, fa4
    flt.d a1, fa1, fa4
    xori a1, a1, 1
    fli.d fa5, inf
    bne a0, a1, .l190_11
    fmv.d fa5, fa4
.l190_11:
    beqz s0, .l190_6
    fsgnj.d fa5, fa5, fa3
    j .l190_6
.l190_10:
    fmv.x.w a1, fa4
    fmvh.x.d a2, fa4
    addi a0, sp, 32
    li a3, 0
    li a4, 0
    fsd fa3, 24(sp)
    fsd fa1, 16(sp)
    call __lasm_log
    fld fa5, 32(sp)
    lui a0, %hi(.l190_12)
    fld fa4, %lo(.l190_12)(a0)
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
.l190_8:
    fcvt.d.w fa4, zero
    flt.d a0, fa3, fa4
    and a0, a0, s0
    beqz a0, .l190_6
    fneg.d fa5, fa5
.l190_6:
    lw ra, 60(sp)
    lw s0, 56(sp)
    lw s1, 52(sp)
    addi sp, sp, 64
.l190_0:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
.l190_1:
    fadd.d fa5, fa3, fa1
    j .l190_0
    .section .rodata
    .balign 8
.l190_2:
    .quad 0x4340000000000000
.l190_9:
    .quad 0x4400000000000000
.l190_12:
    .quad 0x41a0000002000000
    .balign 4

cbrt:
    addi sp, sp, -16
    sw ra, 12(sp)
    fsd fs0, 0(sp)
    fmv.d fs0, fa0
    fcvt.d.w fa5, zero
    feq.d a0, fa0, fa5
    bnez a0, .l191_0
    fabs.d fa0, fs0
    fli.d fa5, inf
    flt.d a0, fa0, fa5
    beqz a0, .l191_0
    fcvt.d.w fa1, zero
    call __lasm_log
    lui a0, %hi(.l191_1)
    fld fa5, %lo(.l191_1)(a0)
    lui a0, %hi(.l191_2)
    fld fa4, %lo(.l191_2)(a0)
    fmul.d fa3, fa0, fa5
    fmul.d fa4, fa0, fa4
    fsub.d fa2, fa4, fa0
    fsub.d fa4, fa4, fa2
    lui a0, %hi(.l191_3)
    fld fa2, %lo(.l191_3)(a0)
    lui a0, %hi(.l191_4)
    fld ft0, %lo(.l191_4)(a0)
    fsub.d ft1, fa0, fa4
    fmul.d ft2, fa4, fa2
    fsub.d ft2, ft2, fa3
    fmul.d fa4, fa4, ft0
    fsub.d fa4, ft2, fa4
    fmul.d fa2, ft1, fa2
    lui a0, %hi(.l191_5)
    fld ft2, %lo(.l191_5)(a0)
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
    j .l191_6
.l191_0:
    fmv.d fa0, fs0
.l191_6:
    lw ra, 12(sp)
    fld fs0, 0(sp)
    addi sp, sp, 16
    ret
    .section .rodata
    .balign 8
.l191_1:
    .quad 0x3fd5555555555555
.l191_2:
    .quad 0x41a0000002000000
.l191_3:
    .quad 0x3fd5555558000000
.l191_4:
    .quad 0x3e25555558000000
.l191_5:
    .quad 0x3c75555555555555
    .balign 4

cbrt.ilp32:
    fmvp.d.x fa3, a0, a1
    fcvt.d.w fa5, zero
    feq.d a0, fa3, fa5
    bnez a0, .l192_0
    fabs.d fa5, fa3
    fli.d fa4, inf
    flt.d a0, fa5, fa4
    beqz a0, .l192_0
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
    lui a0, %hi(.l192_1)
    fld fa4, %lo(.l192_1)(a0)
    lui a0, %hi(.l192_2)
    fld fa3, %lo(.l192_2)(a0)
    fmul.d fa2, fa5, fa4
    fmul.d fa3, fa5, fa3
    fsub.d fa1, fa3, fa5
    fsub.d fa3, fa3, fa1
    lui a0, %hi(.l192_3)
    fld fa1, %lo(.l192_3)(a0)
    lui a0, %hi(.l192_4)
    fld fa0, %lo(.l192_4)(a0)
    fsub.d ft0, fa5, fa3
    fmul.d ft1, fa3, fa1
    fsub.d ft1, ft1, fa2
    fmul.d fa3, fa3, fa0
    fsub.d fa3, ft1, fa3
    fmul.d fa1, ft0, fa1
    fadd.d fa3, fa1, fa3
    lui a0, %hi(.l192_5)
    fld fa1, %lo(.l192_5)(a0)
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
.l192_0:
    fmv.x.w a0, fa3
    fmvh.x.d a1, fa3
    ret
    .section .rodata
    .balign 8
.l192_1:
    .quad 0x3fd5555555555555
.l192_2:
    .quad 0x41a0000002000000
.l192_3:
    .quad 0x3fd5555558000000
.l192_4:
    .quad 0x3e25555558000000
.l192_5:
    .quad 0x3c75555555555555
    .balign 4

__lasm_half_exp:
    lui a0, %hi(.l193_0)
    fld fa5, %lo(.l193_0)(a0)
    fmul.d fa5, fa0, fa5
    fli.d fa4, 0.5
    fadd.d fa5, fa5, fa4
    fround.d fa3, fa5, rdn
    lui a0, %hi(.l193_1)
    fld fa2, %lo(.l193_1)(a0)
    lui a0, %hi(.l193_2)
    fld fa1, %lo(.l193_2)(a0)
    fcvt.w.d a0, fa5, rdn
    fmul.d fa5, fa3, fa2
    fadd.d fa5, fa0, fa5
    fmul.d fa2, fa3, fa1
    fadd.d fa1, fa2, fa5
    fsub.d fa0, fa1, fa5
    fsub.d ft0, fa1, fa0
    lui a1, %hi(.l193_3)
    fld ft1, %lo(.l193_3)(a1)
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
    lui a1, %hi(.l193_4)
    fld fa1, %lo(.l193_4)(a1)
    lui a1, %hi(.l193_5)
    fld fa0, %lo(.l193_5)(a1)
    lui a1, %hi(.l193_6)
    fld ft0, %lo(.l193_6)(a1)
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, ft0
    lui a1, %hi(.l193_7)
    fld fa0, %lo(.l193_7)(a1)
    lui a1, %hi(.l193_8)
    fld ft0, %lo(.l193_8)(a1)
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
    lui a1, %hi(.l193_9)
    fld fa0, %lo(.l193_9)(a1)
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
.l193_0:
    .quad 0x40471547652b82fe
.l193_1:
    .quad 0xbf962e42fee00000
.l193_2:
    .quad 0xbd9a39ef35600000
.l193_3:
    .quad 0xbb993c7673007e5f
.l193_4:
    .quad 0x3f2a01a01a01a01a
.l193_5:
    .quad 0x3f56c16c16c16c17
.l193_6:
    .quad 0x3f81111111111111
.l193_7:
    .quad 0x3fa5555555555555
.l193_8:
    .quad 0x3fc5555555555555
.l193_9:
    .quad 0x41a0000002000000
    .balign 4

__lasm_half_exp.ilp32:
    lui a2, %hi(.l194_0)
    fld fa5, %lo(.l194_0)(a2)
    fmvp.d.x fa4, a0, a1
    fmul.d fa5, fa4, fa5
    fli.d fa3, 0.5
    fadd.d fa5, fa5, fa3
    fround.d fa2, fa5, rdn
    lui a0, %hi(.l194_1)
    fld fa1, %lo(.l194_1)(a0)
    lui a0, %hi(.l194_2)
    fld fa0, %lo(.l194_2)(a0)
    fcvt.w.d a0, fa5, rdn
    fmul.d fa5, fa2, fa1
    fadd.d fa5, fa4, fa5
    fmul.d fa4, fa2, fa0
    fadd.d fa1, fa4, fa5
    fsub.d fa0, fa1, fa5
    fsub.d ft0, fa1, fa0
    lui a1, %hi(.l194_3)
    fld ft1, %lo(.l194_3)(a1)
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
    lui a1, %hi(.l194_4)
    fld fa1, %lo(.l194_4)(a1)
    lui a1, %hi(.l194_5)
    fld fa0, %lo(.l194_5)(a1)
    lui a1, %hi(.l194_6)
    fld ft0, %lo(.l194_6)(a1)
    fmul.d fa1, fa4, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa4, fa1
    fadd.d fa1, fa1, ft0
    lui a1, %hi(.l194_7)
    fld fa0, %lo(.l194_7)(a1)
    lui a1, %hi(.l194_8)
    fld ft0, %lo(.l194_8)(a1)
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
    lui a1, %hi(.l194_9)
    fld fa0, %lo(.l194_9)(a1)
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
.l194_0:
    .quad 0x40471547652b82fe
.l194_1:
    .quad 0xbf962e42fee00000
.l194_2:
    .quad 0xbd9a39ef35600000
.l194_3:
    .quad 0xbb993c7673007e5f
.l194_4:
    .quad 0x3f2a01a01a01a01a
.l194_5:
    .quad 0x3f56c16c16c16c17
.l194_6:
    .quad 0x3f81111111111111
.l194_7:
    .quad 0x3fa5555555555555
.l194_8:
    .quad 0x3fc5555555555555
.l194_9:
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
    beqz a0, .l195_0
    lui a0, %hi(.l195_1)
    fld fa5, %lo(.l195_1)(a0)
    flt.d a0, fa0, fa5
    bnez a0, .l195_0
    lui a0, %hi(.l195_2)
    fld fa5, %lo(.l195_2)(a0)
    flt.d a0, fa0, fa5
    beqz a0, .l195_3
    lui a0, %hi(.l195_4)
    fld fa5, %lo(.l195_4)(a0)
    lui a0, %hi(.l195_5)
    fld fa4, %lo(.l195_5)(a0)
    fmul.d fa3, fs0, fs0
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa4
    lui a0, %hi(.l195_6)
    fld fa4, %lo(.l195_6)(a0)
    fmul.d fa5, fa3, fa5
    lui a0, %hi(.l195_7)
    fld fa2, %lo(.l195_7)(a0)
    fadd.d fa5, fa5, fa4
    fmul.d fa4, fa3, fs0
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa2
    fmul.d fa5, fa4, fa5
    fadd.d fs0, fa5, fs0
.l195_0:
    fmv.d fa0, fs0
    j .l195_8
.l195_3:
    lui a0, %hi(.l195_9)
    fld fa5, %lo(.l195_9)(a0)
    flt.d a0, fa5, fa0
    beqz a0, .l195_10
    lui a0, %hi(.l195_11)
    fld fa5, %lo(.l195_11)(a0)
    flt.d a0, fa5, fa0
    fli.d fa5, inf
    bnez a0, .l195_12
    call __lasm_half_exp
    fmv.d fa5, fa0
    j .l195_12
.l195_10:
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
    lui a0, %hi(.l195_13)
    fld fa2, %lo(.l195_13)(a0)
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
.l195_12:
    fsgnj.d fa0, fa5, fs0
.l195_8:
    lw ra, 12(sp)
    fld fs0, 0(sp)
    addi sp, sp, 16
    ret
    .section .rodata
    .balign 8
.l195_1:
    .quad 0x3e30000000000000
.l195_2:
    .quad 0x3f947ae147ae147b
.l195_4:
    .quad 0x3ec71de3a556c734
.l195_5:
    .quad 0x3f2a01a01a01a01a
.l195_6:
    .quad 0x3f81111111111111
.l195_7:
    .quad 0x3fc5555555555555
.l195_9:
    .quad 0x4044000000000000
.l195_11:
    .quad 0x4086380000000000
.l195_13:
    .quad 0x41a0000002000000
    .balign 4

sinh.ilp32:
    addi sp, sp, -32
    sw ra, 28(sp)
    fmvp.d.x fa1, a0, a1
    fabs.d fa5, fa1
    fli.d fa4, inf
    flt.d a0, fa5, fa4
    beqz a0, .l196_0
    lui a0, %hi(.l196_1)
    fld fa4, %lo(.l196_1)(a0)
    flt.d a0, fa5, fa4
    bnez a0, .l196_0
    lui a0, %hi(.l196_2)
    fld fa4, %lo(.l196_2)(a0)
    flt.d a0, fa5, fa4
    beqz a0, .l196_3
    lui a0, %hi(.l196_4)
    fld fa5, %lo(.l196_4)(a0)
    lui a0, %hi(.l196_5)
    fld fa4, %lo(.l196_5)(a0)
    fmul.d fa3, fa1, fa1
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa4
    lui a0, %hi(.l196_6)
    fld fa4, %lo(.l196_6)(a0)
    fmul.d fa5, fa3, fa5
    lui a0, %hi(.l196_7)
    fld fa2, %lo(.l196_7)(a0)
    fadd.d fa5, fa5, fa4
    fmul.d fa4, fa3, fa1
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa2
    fmul.d fa5, fa4, fa5
    fadd.d fa1, fa5, fa1
.l196_0:
    fmv.x.w a0, fa1
    fmvh.x.d a1, fa1
    j .l196_8
.l196_3:
    lui a0, %hi(.l196_9)
    fld fa4, %lo(.l196_9)(a0)
    flt.d a0, fa4, fa5
    beqz a0, .l196_10
    lui a0, %hi(.l196_11)
    fld fa4, %lo(.l196_11)(a0)
    flt.d a0, fa4, fa5
    fli.d fa4, inf
    bnez a0, .l196_12
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    fsd fa1, 0(sp)
    call __lasm_half_exp
    fld fa1, 0(sp)
    fmvp.d.x fa4, a0, a1
.l196_12:
    fsgnj.d fa5, fa4, fa1
    j .l196_13
.l196_10:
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
    lui a0, %hi(.l196_14)
    fld fa0, %lo(.l196_14)(a0)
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
.l196_13:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
.l196_8:
    lw ra, 28(sp)
    addi sp, sp, 32
    ret
    .section .rodata
    .balign 8
.l196_1:
    .quad 0x3e30000000000000
.l196_2:
    .quad 0x3f947ae147ae147b
.l196_4:
    .quad 0x3ec71de3a556c734
.l196_5:
    .quad 0x3f2a01a01a01a01a
.l196_6:
    .quad 0x3f81111111111111
.l196_7:
    .quad 0x3fc5555555555555
.l196_9:
    .quad 0x4044000000000000
.l196_11:
    .quad 0x4086380000000000
.l196_14:
    .quad 0x41a0000002000000
    .balign 4

cosh:
    fabs.d fa0, fa0
    fli.d fa5, inf
    flt.d a0, fa0, fa5
    beqz a0, .l197_0
    lui a0, %hi(.l197_1)
    fld fa5, %lo(.l197_1)(a0)
    flt.d a0, fa5, fa0
    beqz a0, .l197_2
    lui a0, %hi(.l197_3)
    fld fa5, %lo(.l197_3)(a0)
    flt.d a0, fa5, fa0
    fli.d fa5, inf
    bnez a0, .l197_4
    tail __lasm_half_exp
.l197_0:
    fmv.d fa5, fa0
    j .l197_4
.l197_2:
    lui a0, %hi(.l197_5)
    fld fa5, %lo(.l197_5)(a0)
    fmul.d fa4, fa0, fa5
    fli.d fa5, 0.5
    fadd.d fa4, fa4, fa5
    fround.d fa3, fa4, rdn
    lui a0, %hi(.l197_6)
    fld fa2, %lo(.l197_6)(a0)
    lui a0, %hi(.l197_7)
    fld fa1, %lo(.l197_7)(a0)
    fcvt.w.d a0, fa4, rdn
    fmul.d fa4, fa3, fa2
    fadd.d fa4, fa0, fa4
    fmul.d fa2, fa3, fa1
    fadd.d fa1, fa2, fa4
    fsub.d fa0, fa1, fa4
    fsub.d ft0, fa0, fa1
    lui a1, %hi(.l197_8)
    fld ft1, %lo(.l197_8)(a1)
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
    lui a1, %hi(.l197_9)
    fld fa1, %lo(.l197_9)(a1)
    lui a1, %hi(.l197_10)
    fld fa0, %lo(.l197_10)(a1)
    lui a1, %hi(.l197_11)
    fld ft0, %lo(.l197_11)(a1)
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, ft0
    lui a1, %hi(.l197_12)
    fld fa0, %lo(.l197_12)(a1)
    lui a1, %hi(.l197_13)
    fld ft0, %lo(.l197_13)(a1)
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
    lui a1, %hi(.l197_14)
    fld ft0, %lo(.l197_14)(a1)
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
.l197_4:
    fmv.d fa0, fa5
    ret
    .section .rodata
    .balign 8
.l197_1:
    .quad 0x4044000000000000
.l197_3:
    .quad 0x4086380000000000
.l197_5:
    .quad 0x40471547652b82fe
.l197_6:
    .quad 0xbf962e42fee00000
.l197_7:
    .quad 0xbd9a39ef35600000
.l197_8:
    .quad 0xbb993c7673007e5f
.l197_9:
    .quad 0x3f2a01a01a01a01a
.l197_10:
    .quad 0x3f56c16c16c16c17
.l197_11:
    .quad 0x3f81111111111111
.l197_12:
    .quad 0x3fa5555555555555
.l197_13:
    .quad 0x3fc5555555555555
.l197_14:
    .quad 0x41a0000002000000
    .balign 4

cosh.ilp32:
    fmvp.d.x fa5, a0, a1
    fabs.d fa4, fa5
    fli.d fa5, inf
    flt.d a0, fa4, fa5
    beqz a0, .l198_0
    lui a0, %hi(.l198_1)
    fld fa5, %lo(.l198_1)(a0)
    flt.d a0, fa5, fa4
    beqz a0, .l198_2
    lui a0, %hi(.l198_3)
    fld fa5, %lo(.l198_3)(a0)
    flt.d a0, fa5, fa4
    fli.d fa5, inf
    bnez a0, .l198_4
    fmv.x.w a0, fa4
    fmvh.x.d a1, fa4
    tail __lasm_half_exp
.l198_0:
    fmv.d fa5, fa4
    j .l198_4
.l198_2:
    lui a0, %hi(.l198_5)
    fld fa5, %lo(.l198_5)(a0)
    fmul.d fa3, fa4, fa5
    fli.d fa5, 0.5
    fadd.d fa3, fa3, fa5
    fround.d fa2, fa3, rdn
    lui a0, %hi(.l198_6)
    fld fa1, %lo(.l198_6)(a0)
    lui a0, %hi(.l198_7)
    fld fa0, %lo(.l198_7)(a0)
    fcvt.w.d a0, fa3, rdn
    fmul.d fa3, fa2, fa1
    fadd.d fa4, fa4, fa3
    fmul.d fa3, fa2, fa0
    fadd.d fa1, fa3, fa4
    fsub.d fa0, fa1, fa4
    fsub.d ft0, fa0, fa1
    lui a1, %hi(.l198_8)
    fld ft1, %lo(.l198_8)(a1)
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
    lui a1, %hi(.l198_9)
    fld fa1, %lo(.l198_9)(a1)
    lui a1, %hi(.l198_10)
    fld fa0, %lo(.l198_10)(a1)
    lui a1, %hi(.l198_11)
    fld ft0, %lo(.l198_11)(a1)
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, ft0
    lui a1, %hi(.l198_12)
    fld fa0, %lo(.l198_12)(a1)
    lui a1, %hi(.l198_13)
    fld ft0, %lo(.l198_13)(a1)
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
    lui a1, %hi(.l198_14)
    fld ft0, %lo(.l198_14)(a1)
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
.l198_4:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
    .section .rodata
    .balign 8
.l198_1:
    .quad 0x4044000000000000
.l198_3:
    .quad 0x4086380000000000
.l198_5:
    .quad 0x40471547652b82fe
.l198_6:
    .quad 0xbf962e42fee00000
.l198_7:
    .quad 0xbd9a39ef35600000
.l198_8:
    .quad 0xbb993c7673007e5f
.l198_9:
    .quad 0x3f2a01a01a01a01a
.l198_10:
    .quad 0x3f56c16c16c16c17
.l198_11:
    .quad 0x3f81111111111111
.l198_12:
    .quad 0x3fa5555555555555
.l198_13:
    .quad 0x3fc5555555555555
.l198_14:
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
    beqz a0, .l199_0
    lui a0, %hi(.l199_1)
    fld fa4, %lo(.l199_1)(a0)
    flt.d a0, fa5, fa4
    beqz a0, .l199_2
.l199_3:
    fmv.d fa0, fs0
    j .l199_4
.l199_0:
    feq.d a0, fs0, fs0
    bnez a0, .l199_5
    j .l199_3
.l199_2:
    lui a0, %hi(.l199_6)
    fld fa4, %lo(.l199_6)(a0)
    flt.d a0, fa4, fa5
    beqz a0, .l199_7
.l199_5:
    fli.d fa5, 1.0
.l199_8:
    fsgnj.d fa0, fa5, fs0
.l199_4:
    lw ra, 12(sp)
    fld fs0, 0(sp)
    addi sp, sp, 16
    ret
.l199_7:
    lui a0, %hi(.l199_9)
    fld fa4, %lo(.l199_9)(a0)
    flt.d a0, fa5, fa4
    beqz a0, .l199_10
    lui a0, %hi(.l199_11)
    fld fa5, %lo(.l199_11)(a0)
    lui a0, %hi(.l199_12)
    fld fa4, %lo(.l199_12)(a0)
    fmul.d fa3, fs0, fs0
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa4
    lui a0, %hi(.l199_13)
    fld fa4, %lo(.l199_13)(a0)
    fmul.d fa5, fa3, fa5
    lui a0, %hi(.l199_14)
    fld fa2, %lo(.l199_14)(a0)
    fsub.d fa5, fa4, fa5
    fmul.d fa4, fa3, fs0
    fmul.d fa5, fa3, fa5
    fsub.d fa5, fa2, fa5
    fmul.d fa5, fa4, fa5
    fsub.d fs0, fs0, fa5
    j .l199_3
.l199_10:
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
    lui a0, %hi(.l199_15)
    fld fa2, %lo(.l199_15)(a0)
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
    j .l199_8
    .section .rodata
    .balign 8
.l199_1:
    .quad 0x3e30000000000000
.l199_6:
    .quad 0x4036000000000000
.l199_9:
    .quad 0x3f847ae147ae147b
.l199_11:
    .quad 0xbf9664f4882c10fa
.l199_12:
    .quad 0x3faba1ba1ba1ba1c
.l199_13:
    .quad 0x3fc1111111111111
.l199_14:
    .quad 0x3fd5555555555555
.l199_15:
    .quad 0x41a0000002000000
    .balign 4

tanh.ilp32:
    fmvp.d.x fa1, a0, a1
    fabs.d fa5, fa1
    fli.d fa4, inf
    flt.d a0, fa5, fa4
    beqz a0, .l200_0
    lui a0, %hi(.l200_1)
    fld fa4, %lo(.l200_1)(a0)
    flt.d a0, fa5, fa4
    beqz a0, .l200_2
.l200_3:
    fmv.x.w a0, fa1
    fmvh.x.d a1, fa1
    ret
.l200_0:
    feq.d a0, fa1, fa1
    bnez a0, .l200_4
    j .l200_3
.l200_2:
    lui a0, %hi(.l200_5)
    fld fa4, %lo(.l200_5)(a0)
    flt.d a0, fa4, fa5
    beqz a0, .l200_6
.l200_4:
    fli.d fa5, 1.0
    fsgnj.d fa5, fa5, fa1
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
.l200_6:
    lui a0, %hi(.l200_7)
    fld fa4, %lo(.l200_7)(a0)
    flt.d a0, fa5, fa4
    beqz a0, .l200_8
    lui a0, %hi(.l200_9)
    fld fa5, %lo(.l200_9)(a0)
    lui a0, %hi(.l200_10)
    fld fa4, %lo(.l200_10)(a0)
    fmul.d fa3, fa1, fa1
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa4
    lui a0, %hi(.l200_11)
    fld fa4, %lo(.l200_11)(a0)
    fmul.d fa5, fa3, fa5
    lui a0, %hi(.l200_12)
    fld fa2, %lo(.l200_12)(a0)
    fsub.d fa5, fa4, fa5
    fmul.d fa4, fa3, fa1
    fmul.d fa5, fa3, fa5
    fsub.d fa5, fa2, fa5
    fmul.d fa5, fa4, fa5
    fsub.d fa1, fa1, fa5
    j .l200_3
.l200_8:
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
    lui a0, %hi(.l200_13)
    fld fa0, %lo(.l200_13)(a0)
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
.l200_1:
    .quad 0x3e30000000000000
.l200_5:
    .quad 0x4036000000000000
.l200_7:
    .quad 0x3f847ae147ae147b
.l200_9:
    .quad 0xbf9664f4882c10fa
.l200_10:
    .quad 0x3faba1ba1ba1ba1c
.l200_11:
    .quad 0x3fc1111111111111
.l200_12:
    .quad 0x3fd5555555555555
.l200_13:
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
    beqz a0, .l201_0
    lui a0, %hi(.l201_1)
    fld fa5, %lo(.l201_1)(a0)
    flt.d a0, fa0, fa5
    bnez a0, .l201_0
    lui a0, %hi(.l201_2)
    fld fa5, %lo(.l201_2)(a0)
    flt.d a0, fa5, fa0
    beqz a0, .l201_3
    fcvt.d.w fa1, zero
    call __lasm_log
    lui a0, %hi(.l201_4)
    fld fa5, %lo(.l201_4)(a0)
    fadd.d fa4, fa0, fa5
    fsub.d fa3, fa4, fa0
    fsub.d fa2, fa4, fa3
    lui a0, %hi(.l201_5)
    fld ft0, %lo(.l201_5)(a0)
    fsub.d fa2, fa0, fa2
    fsub.d fa5, fa5, fa3
    fadd.d fa5, fa5, fa2
    fadd.d fa3, fa1, ft0
    fadd.d fa5, fa3, fa5
    fadd.d fa5, fa4, fa5
    fsgnj.d fa0, fa5, fs0
    j .l201_6
.l201_3:
    lui a0, %hi(.l201_7)
    fld fa5, %lo(.l201_7)(a0)
    flt.d a0, fa0, fa5
    fmul.d fa5, fs0, fs0
    beqz a0, .l201_8
    lui a0, %hi(.l201_9)
    fld fa4, %lo(.l201_9)(a0)
    lui a0, %hi(.l201_10)
    fld fa3, %lo(.l201_10)(a0)
    fmul.d fa4, fa5, fa4
    fadd.d fa4, fa4, fa3
    lui a0, %hi(.l201_11)
    fld fa3, %lo(.l201_11)(a0)
    fmul.d fa4, fa5, fa4
    lui a0, %hi(.l201_12)
    fld fa2, %lo(.l201_12)(a0)
    fsub.d fa4, fa3, fa4
    fmul.d fa3, fa5, fs0
    fmul.d fa5, fa5, fa4
    fsub.d fa5, fa2, fa5
    fmul.d fa5, fa3, fa5
    fsub.d fs0, fs0, fa5
.l201_0:
    fmv.d fa0, fs0
.l201_6:
    lw ra, 12(sp)
    fld fs0, 0(sp)
    addi sp, sp, 16
    ret
.l201_8:
    lui a0, %hi(.l201_13)
    fld fa3, %lo(.l201_13)(a0)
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
    bnez a0, .l201_14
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
.l201_14:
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
    j .l201_6
    .section .rodata
    .balign 8
.l201_1:
    .quad 0x3e30000000000000
.l201_2:
    .quad 0x41b0000000000000
.l201_4:
    .quad 0x3fe62e42fefa39ef
.l201_5:
    .quad 0x3c7abc9e3b39803f
.l201_7:
    .quad 0x3f847ae147ae147b
.l201_9:
    .quad 0xbf9f1c71c71c71c7
.l201_10:
    .quad 0x3fa6db6db6db6db7
.l201_11:
    .quad 0x3fb3333333333333
.l201_12:
    .quad 0x3fc5555555555555
.l201_13:
    .quad 0x41a0000002000000
    .balign 4

asinh.ilp32:
    addi sp, sp, -48
    sw ra, 44(sp)
    fmvp.d.x fa1, a0, a1
    fabs.d fa5, fa1
    fli.d fa4, inf
    flt.d a0, fa5, fa4
    beqz a0, .l202_0
    lui a0, %hi(.l202_1)
    fld fa4, %lo(.l202_1)(a0)
    flt.d a0, fa5, fa4
    bnez a0, .l202_0
    lui a0, %hi(.l202_2)
    fld fa4, %lo(.l202_2)(a0)
    flt.d a0, fa4, fa5
    beqz a0, .l202_3
    fmv.x.w a1, fa5
    fmvh.x.d a2, fa5
    addi a0, sp, 24
    li a3, 0
    li a4, 0
    fsd fa1, 0(sp)
    call __lasm_log
    fld fa5, 24(sp)
    lui a0, %hi(.l202_4)
    fld fa4, %lo(.l202_4)(a0)
    fadd.d fa3, fa5, fa4
    fsub.d fa2, fa3, fa5
    fsub.d fa1, fa3, fa2
    fld fa0, 32(sp)
    lui a0, %hi(.l202_5)
    fld ft0, %lo(.l202_5)(a0)
    fsub.d fa5, fa5, fa1
    fsub.d fa4, fa4, fa2
    fadd.d fa5, fa4, fa5
    fadd.d fa4, fa0, ft0
    fadd.d fa5, fa4, fa5
    fadd.d fa5, fa3, fa5
    j .l202_6
.l202_3:
    lui a0, %hi(.l202_7)
    fld fa4, %lo(.l202_7)(a0)
    flt.d a0, fa5, fa4
    fmul.d fa4, fa1, fa1
    beqz a0, .l202_8
    lui a0, %hi(.l202_9)
    fld fa5, %lo(.l202_9)(a0)
    lui a0, %hi(.l202_10)
    fld fa3, %lo(.l202_10)(a0)
    fmul.d fa5, fa4, fa5
    fadd.d fa5, fa5, fa3
    lui a0, %hi(.l202_11)
    fld fa3, %lo(.l202_11)(a0)
    fmul.d fa5, fa4, fa5
    lui a0, %hi(.l202_12)
    fld fa2, %lo(.l202_12)(a0)
    fsub.d fa5, fa3, fa5
    fmul.d fa3, fa4, fa1
    fmul.d fa5, fa4, fa5
    fsub.d fa5, fa2, fa5
    fmul.d fa5, fa3, fa5
    fsub.d fa1, fa1, fa5
.l202_0:
    fmv.x.w a0, fa1
    fmvh.x.d a1, fa1
    j .l202_13
.l202_8:
    fsd fa1, 0(sp)
    lui a0, %hi(.l202_14)
    fld fa2, %lo(.l202_14)(a0)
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
    bnez a0, .l202_15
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
.l202_15:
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
.l202_6:
    fld fa4, 0(sp)
    fsgnj.d fa5, fa5, fa4
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
.l202_13:
    lw ra, 44(sp)
    addi sp, sp, 48
    ret
    .section .rodata
    .balign 8
.l202_1:
    .quad 0x3e30000000000000
.l202_2:
    .quad 0x41b0000000000000
.l202_4:
    .quad 0x3fe62e42fefa39ef
.l202_5:
    .quad 0x3c7abc9e3b39803f
.l202_7:
    .quad 0x3f847ae147ae147b
.l202_9:
    .quad 0xbf9f1c71c71c71c7
.l202_10:
    .quad 0x3fa6db6db6db6db7
.l202_11:
    .quad 0x3fb3333333333333
.l202_12:
    .quad 0x3fc5555555555555
.l202_14:
    .quad 0x41a0000002000000
    .balign 4

acosh:
    fli.d fa5, 1.0
    fle.d a0, fa5, fa0
    bnez a0, .l203_0
    feq.d a0, fa0, fa0
    beqz a0, .l203_1
    fli.d fa0, nan
.l203_1:
    fmv.d fa5, fa0
    j .l203_2
.l203_0:
    fli.d fa5, inf
    feq.d a0, fa0, fa5
    bnez a0, .l203_2
    addi sp, sp, -16
    sw ra, 12(sp)
    lui a0, %hi(.l203_3)
    fld fa5, %lo(.l203_3)(a0)
    flt.d a0, fa5, fa0
    beqz a0, .l203_4
    fcvt.d.w fa1, zero
    call __lasm_log
    lui a0, %hi(.l203_5)
    fld fa5, %lo(.l203_5)(a0)
    fadd.d fa4, fa0, fa5
    fsub.d fa3, fa4, fa0
    fsub.d fa2, fa4, fa3
    lui a0, %hi(.l203_6)
    fld ft0, %lo(.l203_6)(a0)
    fsub.d fa2, fa0, fa2
    fsub.d fa5, fa5, fa3
    fadd.d fa5, fa5, fa2
    fadd.d fa3, fa1, ft0
    fadd.d fa5, fa3, fa5
    fadd.d fa5, fa4, fa5
    j .l203_7
.l203_4:
    lui a0, %hi(.l203_8)
    fld fa1, %lo(.l203_8)(a0)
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
    bnez a0, .l203_9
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
.l203_9:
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
.l203_7:
    lw ra, 12(sp)
    addi sp, sp, 16
.l203_2:
    fmv.d fa0, fa5
    ret
    .section .rodata
    .balign 8
.l203_3:
    .quad 0x41b0000000000000
.l203_5:
    .quad 0x3fe62e42fefa39ef
.l203_6:
    .quad 0x3c7abc9e3b39803f
.l203_8:
    .quad 0x41a0000002000000
    .balign 4

acosh.ilp32:
    fmvp.d.x fa4, a0, a1
    fli.d fa5, 1.0
    fle.d a0, fa5, fa4
    bnez a0, .l204_0
    feq.d a0, fa4, fa4
    beqz a0, .l204_1
    fli.d fa4, nan
.l204_1:
    fmv.d fa5, fa4
    j .l204_2
.l204_0:
    fli.d fa5, inf
    feq.d a0, fa4, fa5
    bnez a0, .l204_2
    addi sp, sp, -48
    sw ra, 44(sp)
    lui a0, %hi(.l204_3)
    fld fa5, %lo(.l204_3)(a0)
    flt.d a0, fa5, fa4
    beqz a0, .l204_4
    fmv.x.w a1, fa4
    fmvh.x.d a2, fa4
    addi a0, sp, 24
    li a3, 0
    li a4, 0
    call __lasm_log
    fld fa5, 24(sp)
    lui a0, %hi(.l204_5)
    fld fa4, %lo(.l204_5)(a0)
    fadd.d fa3, fa5, fa4
    fsub.d fa2, fa3, fa5
    fsub.d fa1, fa3, fa2
    fld fa0, 32(sp)
    lui a0, %hi(.l204_6)
    fld ft0, %lo(.l204_6)(a0)
    fsub.d fa5, fa5, fa1
    fsub.d fa4, fa4, fa2
    fadd.d fa5, fa4, fa5
    fadd.d fa4, fa0, ft0
    fadd.d fa5, fa4, fa5
    fadd.d fa5, fa3, fa5
    j .l204_7
.l204_4:
    lui a0, %hi(.l204_8)
    fld fa1, %lo(.l204_8)(a0)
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
    bnez a0, .l204_9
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
.l204_9:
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
.l204_7:
    lw ra, 44(sp)
    addi sp, sp, 48
.l204_2:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
    .section .rodata
    .balign 8
.l204_3:
    .quad 0x41b0000000000000
.l204_5:
    .quad 0x3fe62e42fefa39ef
.l204_6:
    .quad 0x3c7abc9e3b39803f
.l204_8:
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
    beqz a0, .l205_0
    lui a0, %hi(.l205_1)
    fld fa4, %lo(.l205_1)(a0)
    flt.d a0, fa5, fa4
    bnez a0, .l205_2
    lui a0, %hi(.l205_3)
    fld fa4, %lo(.l205_3)(a0)
    flt.d a0, fa5, fa4
    beqz a0, .l205_4
    lui a0, %hi(.l205_5)
    fld fa5, %lo(.l205_5)(a0)
    lui a0, %hi(.l205_6)
    fld fa4, %lo(.l205_6)(a0)
    fmul.d fa3, fs0, fs0
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa4
    lui a0, %hi(.l205_7)
    fld fa4, %lo(.l205_7)(a0)
    fmul.d fa5, fa3, fa5
    lui a0, %hi(.l205_8)
    fld fa2, %lo(.l205_8)(a0)
    fadd.d fa5, fa5, fa4
    fmul.d fa4, fa3, fs0
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa2
    fmul.d fa5, fa4, fa5
    fadd.d fs0, fa5, fs0
    j .l205_2
.l205_0:
    feq.d a0, fa5, fa4
    beqz a0, .l205_9
    fli.d fa5, inf
    j .l205_10
.l205_9:
    feq.d a0, fs0, fs0
    beqz a0, .l205_2
    fli.d fs0, nan
.l205_2:
    fmv.d fa0, fs0
    j .l205_11
.l205_4:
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
    lui a0, %hi(.l205_12)
    fld fa0, %lo(.l205_12)(a0)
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
.l205_10:
    fsgnj.d fa0, fa5, fs0
.l205_11:
    lw ra, 12(sp)
    fld fs0, 0(sp)
    addi sp, sp, 16
    ret
    .section .rodata
    .balign 8
.l205_1:
    .quad 0x3e30000000000000
.l205_3:
    .quad 0x3f847ae147ae147b
.l205_5:
    .quad 0x3fbc71c71c71c71c
.l205_6:
    .quad 0x3fc2492492492492
.l205_7:
    .quad 0x3fc999999999999a
.l205_8:
    .quad 0x3fd5555555555555
.l205_12:
    .quad 0x41a0000002000000
    .balign 4

atanh.ilp32:
    fmvp.d.x fa1, a0, a1
    fabs.d fa5, fa1
    fli.d fa4, 1.0
    flt.d a0, fa5, fa4
    beqz a0, .l206_0
    lui a0, %hi(.l206_1)
    fld fa4, %lo(.l206_1)(a0)
    flt.d a0, fa5, fa4
    bnez a0, .l206_2
    lui a0, %hi(.l206_3)
    fld fa4, %lo(.l206_3)(a0)
    flt.d a0, fa5, fa4
    beqz a0, .l206_4
    lui a0, %hi(.l206_5)
    fld fa5, %lo(.l206_5)(a0)
    lui a0, %hi(.l206_6)
    fld fa4, %lo(.l206_6)(a0)
    fmul.d fa3, fa1, fa1
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa4
    lui a0, %hi(.l206_7)
    fld fa4, %lo(.l206_7)(a0)
    fmul.d fa5, fa3, fa5
    lui a0, %hi(.l206_8)
    fld fa2, %lo(.l206_8)(a0)
    fadd.d fa5, fa5, fa4
    fmul.d fa4, fa3, fa1
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa2
    fmul.d fa5, fa4, fa5
    fadd.d fa1, fa5, fa1
    j .l206_2
.l206_0:
    feq.d a0, fa5, fa4
    beqz a0, .l206_9
    fli.d fa5, inf
    fsgnj.d fa5, fa5, fa1
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
.l206_9:
    feq.d a0, fa1, fa1
    beqz a0, .l206_2
    fli.d fa1, nan
.l206_2:
    fmv.x.w a0, fa1
    fmvh.x.d a1, fa1
    ret
.l206_4:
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
    lui a0, %hi(.l206_10)
    fld fa0, %lo(.l206_10)(a0)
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
.l206_1:
    .quad 0x3e30000000000000
.l206_3:
    .quad 0x3f847ae147ae147b
.l206_5:
    .quad 0x3fbc71c71c71c71c
.l206_6:
    .quad 0x3fc2492492492492
.l206_7:
    .quad 0x3fc999999999999a
.l206_8:
    .quad 0x3fd5555555555555
.l206_10:
    .quad 0x41a0000002000000
    .balign 4

__lasm_quarters:
    lui a1, %hi(.l207_0)
    fld fa4, %lo(.l207_0)(a1)
    fabs.d fa5, fa0
    fle.d a1, fa5, fa4
    bnez a1, .l207_1
    lui a1, %hi(.l207_2)
    fld fa4, %lo(.l207_2)(a1)
    flt.d a1, fa5, fa4
    beqz a1, .l207_3
    lui a1, %hi(.l207_4)
    fld fa5, %lo(.l207_4)(a1)
    fmul.d fa5, fa0, fa5
    fli.d fa4, 0.5
    fadd.d fa5, fa5, fa4
    lui a1, %hi(.l207_5)
    fld fa4, %lo(.l207_5)(a1)
    lui a1, %hi(.l207_6)
    fld fa3, %lo(.l207_6)(a1)
    fround.d fa2, fa5, rdn
    fmul.d fa4, fa2, fa4
    fadd.d fa4, fa0, fa4
    fmul.d fa3, fa2, fa3
    fadd.d fa1, fa3, fa4
    fsub.d fa0, fa1, fa4
    fsub.d ft0, fa1, fa0
    fsub.d fa4, fa4, ft0
    lui a1, %hi(.l207_7)
    fld ft0, %lo(.l207_7)(a1)
    lui a1, %hi(.l207_8)
    fld ft1, %lo(.l207_8)(a1)
    fsub.d fa3, fa3, fa0
    fadd.d fa4, fa3, fa4
    fmul.d fa3, fa2, ft0
    fmul.d fa0, fa2, ft1
    fsub.d ft0, fa0, fa2
    fsub.d fa0, fa0, ft0
    lui a1, %hi(.l207_9)
    fld ft0, %lo(.l207_9)(a1)
    lui a1, %hi(.l207_10)
    fld ft1, %lo(.l207_10)(a1)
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
    j .l207_11
.l207_1:
    li a1, 0
    fsd fa0, 0(a0)
    fcvt.d.w fa5, zero
    fsd fa5, 8(a0)
    j .l207_12
.l207_3:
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
.l207_13:
    bltu t0, t1, .l207_14
    lw t2, 0(a5)
    j .l207_15
.l207_14:
    li t2, 0
.l207_15:
    sw t2, 0(a6)
    addi a6, a6, 4
    addi t1, t1, 1
    addi a5, a5, 4
    bne a6, a7, .l207_13
    li a5, 0
    li t1, 0
    addi a6, sp, 64
    addi a7, sp, 92
    addi t0, sp, 36
.l207_16:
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
    bne a6, t0, .l207_16
    li a4, 0
    li t0, 0
    lui a6, 256
    or a3, a3, a6
    sw a5, 36(sp)
    addi a5, sp, 60
    addi a6, sp, 92
    addi a7, sp, 32
.l207_17:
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
    bne a5, a7, .l207_17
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
.l207_18:
    blt a6, a1, .l207_19
    lw a7, -4(a4)
    li t0, 0
    bne a1, a6, .l207_20
    mv t1, t0
    j .l207_21
.l207_19:
    li t0, 0
    li a7, 0
    li t1, 0
    j .l207_21
.l207_20:
    lw t1, 0(a4)
.l207_21:
    addi t2, a3, -32
    or t0, t0, t1
    bltz t2, .l207_22
    sll a7, t0, a3
    j .l207_23
.l207_22:
    sll a7, a7, a3
    srli t0, t0, 1
    not t1, a3
    srl t0, t0, t1
    or a7, a7, t0
.l207_23:
    sw a7, 0(a5)
    addi a5, a5, 4
    addi a1, a1, 1
    addi a4, a4, 4
    bne a5, a2, .l207_18
    lw a3, 16(sp)
    lw a1, 12(sp)
    bltz a3, .l207_24
    mv a2, a3
    j .l207_25
.l207_24:
    addi a4, sp, 16
.l207_26:
    lw a5, 0(a4)
    not a5, a5
    sw a5, 0(a4)
    addi a4, a4, 4
    bne a4, a2, .l207_26
    lw a2, 16(sp)
    addi a1, a1, 1
.l207_25:
    fcvt.d.wu fa5, a2
    lui a2, %hi(.l207_27)
    fld fa4, %lo(.l207_27)(a2)
    lui a2, %hi(.l207_28)
    fld fa3, %lo(.l207_28)(a2)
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
    lui a3, %hi(.l207_29)
    fld ft0, %lo(.l207_29)(a3)
    lui a3, %hi(.l207_30)
    fld ft1, %lo(.l207_30)(a3)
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
    lui a3, %hi(.l207_31)
    fld fa3, %lo(.l207_31)(a3)
    lui a3, %hi(.l207_8)
    fld fa1, %lo(.l207_8)(a3)
    fsub.d fa2, fa2, fa4
    fadd.d fa5, fa5, fa2
    fmul.d fa2, fa4, fa3
    fmul.d fa1, fa4, fa1
    fsub.d ft0, fa1, fa4
    fsub.d fa1, fa1, ft0
    lui a3, %hi(.l207_32)
    fld ft0, %lo(.l207_32)(a3)
    lui a3, %hi(.l207_33)
    fld ft1, %lo(.l207_33)(a3)
    fsub.d ft2, fa4, fa1
    fmul.d ft3, fa1, ft0
    fsub.d ft3, ft3, fa2
    fmul.d fa1, fa1, ft1
    fsub.d fa1, ft3, fa1
    fmul.d ft0, ft2, ft0
    lui a3, %hi(.l207_34)
    fld ft3, %lo(.l207_34)(a3)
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
    bne a3, a2, .l207_35
    fneg.d fa5, fa5
    fneg.d fa4, fa4
.l207_35:
    fsd fa5, 0(a0)
    fsd fa4, 8(a0)
    beqz a3, .l207_11
    neg a1, a1
.l207_11:
    andi a1, a1, 3
.l207_12:
    mv a0, a1
    ret
    .section .rodata
    .balign 8
.l207_0:
    .quad 0x3fe921fb54442d18
.l207_2:
    .quad 0x4130000000000000
.l207_4:
    .quad 0x3fe45f306dc9c883
.l207_5:
    .quad 0xbff921fb54400000
.l207_6:
    .quad 0xbdd0b4611a600000
.l207_7:
    .quad 0x3ba3198a2e037073
.l207_8:
    .quad 0x41a0000002000000
.l207_9:
    .quad 0x3ba3198a30000000
.l207_10:
    .quad 0x39efc8f8d0000000
.l207_27:
    .quad 0x3df0000000000000
.l207_28:
    .quad 0x3bf0000000000000
.l207_29:
    .quad 0x39f0000000000000
.l207_30:
    .quad 0x37f0000000000000
.l207_31:
    .quad 0x3ff921fb54442d18
.l207_32:
    .quad 0x3ff921fb58000000
.l207_33:
    .quad 0x3e4dde9740000000
.l207_34:
    .quad 0x3c91a62633145c07
    .balign 4

__lasm_quarters.ilp32:
    lui a3, %hi(.l208_0)
    fld fa3, %lo(.l208_0)(a3)
    fmvp.d.x fa5, a0, a1
    fabs.d fa4, fa5
    fle.d a0, fa4, fa3
    bnez a0, .l208_1
    lui a0, %hi(.l208_2)
    fld fa3, %lo(.l208_2)(a0)
    flt.d a0, fa4, fa3
    beqz a0, .l208_3
    lui a0, %hi(.l208_4)
    fld fa4, %lo(.l208_4)(a0)
    fmul.d fa4, fa5, fa4
    fli.d fa3, 0.5
    fadd.d fa4, fa4, fa3
    lui a0, %hi(.l208_5)
    fld fa3, %lo(.l208_5)(a0)
    lui a0, %hi(.l208_6)
    fld fa2, %lo(.l208_6)(a0)
    fround.d fa1, fa4, rdn
    fmul.d fa3, fa1, fa3
    fadd.d fa5, fa5, fa3
    fmul.d fa3, fa1, fa2
    fadd.d fa2, fa3, fa5
    fsub.d fa0, fa2, fa5
    fsub.d ft0, fa2, fa0
    fsub.d fa5, fa5, ft0
    lui a0, %hi(.l208_7)
    fld ft0, %lo(.l208_7)(a0)
    lui a0, %hi(.l208_8)
    fld ft1, %lo(.l208_8)(a0)
    fsub.d fa3, fa3, fa0
    fadd.d fa5, fa3, fa5
    fmul.d fa3, fa1, ft0
    fmul.d fa0, fa1, ft1
    fsub.d ft0, fa0, fa1
    fsub.d fa0, fa0, ft0
    lui a0, %hi(.l208_9)
    fld ft0, %lo(.l208_9)(a0)
    lui a0, %hi(.l208_10)
    fld ft1, %lo(.l208_10)(a0)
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
    j .l208_11
.l208_1:
    li a0, 0
    fsd fa5, 0(a2)
    fcvt.d.w fa5, zero
    fsd fa5, 8(a2)
    ret
.l208_3:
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
.l208_12:
    bltu t0, t1, .l208_13
    lw t2, 0(a5)
    j .l208_14
.l208_13:
    li t2, 0
.l208_14:
    sw t2, 0(a6)
    addi a6, a6, 4
    addi t1, t1, 1
    addi a5, a5, 4
    bne a6, a7, .l208_12
    li a5, 0
    li t1, 0
    addi a6, sp, 64
    addi a7, sp, 92
    addi t0, sp, 36
.l208_15:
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
    bne a6, t0, .l208_15
    li a4, 0
    li t0, 0
    lui a6, 256
    or a3, a3, a6
    sw a5, 36(sp)
    addi a5, sp, 60
    addi a6, sp, 92
    addi a7, sp, 32
.l208_16:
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
    bne a5, a7, .l208_16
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
.l208_17:
    blt a6, a0, .l208_18
    lw a7, -4(a4)
    li t0, 0
    bne a0, a6, .l208_19
    mv t1, t0
    j .l208_20
.l208_18:
    li t0, 0
    li a7, 0
    li t1, 0
    j .l208_20
.l208_19:
    lw t1, 0(a4)
.l208_20:
    addi t2, a3, -32
    or t0, t0, t1
    bltz t2, .l208_21
    sll a7, t0, a3
    j .l208_22
.l208_21:
    sll a7, a7, a3
    srli t0, t0, 1
    not t1, a3
    srl t0, t0, t1
    or a7, a7, t0
.l208_22:
    sw a7, 0(a5)
    addi a5, a5, 4
    addi a0, a0, 1
    addi a4, a4, 4
    bne a5, a1, .l208_17
    lw a3, 16(sp)
    lw a0, 12(sp)
    bltz a3, .l208_23
    mv a1, a3
    j .l208_24
.l208_23:
    addi a4, sp, 16
.l208_25:
    lw a5, 0(a4)
    not a5, a5
    sw a5, 0(a4)
    addi a4, a4, 4
    bne a4, a1, .l208_25
    lw a1, 16(sp)
    addi a0, a0, 1
.l208_24:
    fcvt.d.wu fa4, a1
    lui a1, %hi(.l208_26)
    fld fa3, %lo(.l208_26)(a1)
    lui a1, %hi(.l208_27)
    fld fa2, %lo(.l208_27)(a1)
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
    lui a3, %hi(.l208_28)
    fld ft0, %lo(.l208_28)(a3)
    lui a3, %hi(.l208_29)
    fld ft1, %lo(.l208_29)(a3)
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
    lui a3, %hi(.l208_30)
    fld fa2, %lo(.l208_30)(a3)
    lui a3, %hi(.l208_8)
    fld fa0, %lo(.l208_8)(a3)
    fsub.d fa1, fa1, fa3
    fadd.d fa4, fa4, fa1
    fmul.d fa1, fa3, fa2
    fmul.d fa0, fa3, fa0
    fsub.d ft0, fa0, fa3
    fsub.d fa0, fa0, ft0
    lui a3, %hi(.l208_31)
    fld ft0, %lo(.l208_31)(a3)
    lui a3, %hi(.l208_32)
    fld ft1, %lo(.l208_32)(a3)
    fsub.d ft2, fa3, fa0
    fmul.d ft3, fa0, ft0
    fsub.d ft3, ft3, fa1
    fmul.d fa0, fa0, ft1
    fsub.d fa0, ft3, fa0
    fmul.d ft0, ft2, ft0
    lui a3, %hi(.l208_33)
    fld ft3, %lo(.l208_33)(a3)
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
    bne a3, a1, .l208_34
    fneg.d fa4, fa4
    fneg.d fa5, fa5
.l208_34:
    fsd fa4, 0(a2)
    fsd fa5, 8(a2)
    beqz a3, .l208_11
    neg a0, a0
.l208_11:
    andi a0, a0, 3
    ret
    .section .rodata
    .balign 8
.l208_0:
    .quad 0x3fe921fb54442d18
.l208_2:
    .quad 0x4130000000000000
.l208_4:
    .quad 0x3fe45f306dc9c883
.l208_5:
    .quad 0xbff921fb54400000
.l208_6:
    .quad 0xbdd0b4611a600000
.l208_7:
    .quad 0x3ba3198a2e037073
.l208_8:
    .quad 0x41a0000002000000
.l208_9:
    .quad 0x3ba3198a30000000
.l208_10:
    .quad 0x39efc8f8d0000000
.l208_26:
    .quad 0x3df0000000000000
.l208_27:
    .quad 0x3bf0000000000000
.l208_28:
    .quad 0x39f0000000000000
.l208_29:
    .quad 0x37f0000000000000
.l208_30:
    .quad 0x3ff921fb54442d18
.l208_31:
    .quad 0x3ff921fb58000000
.l208_32:
    .quad 0x3e4dde9740000000
.l208_33:
    .quad 0x3c91a62633145c07
    .balign 4

__lasm_sin:
    lui a0, %hi(.l209_0)
    fld fa5, %lo(.l209_0)(a0)
    lui a0, %hi(.l209_1)
    fld fa4, %lo(.l209_1)(a0)
    fmul.d fa3, fa0, fa0
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa4
    lui a0, %hi(.l209_2)
    fld fa4, %lo(.l209_2)(a0)
    lui a0, %hi(.l209_3)
    fld fa2, %lo(.l209_3)(a0)
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa4
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa2
    lui a0, %hi(.l209_4)
    fld fa4, %lo(.l209_4)(a0)
    lui a0, %hi(.l209_5)
    fld fa2, %lo(.l209_5)(a0)
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa4
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa2
    lui a0, %hi(.l209_6)
    fld fa4, %lo(.l209_6)(a0)
    fmul.d fa5, fa3, fa5
    lui a0, %hi(.l209_7)
    fld fa2, %lo(.l209_7)(a0)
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
.l209_0:
    .quad 0x3ce952c77030ad4a
.l209_1:
    .quad 0xbd6ae7f3e733b81f
.l209_2:
    .quad 0x3de6124613a86d09
.l209_3:
    .quad 0xbe5ae64567f544e4
.l209_4:
    .quad 0x3ec71de3a556c734
.l209_5:
    .quad 0xbf2a01a01a01a01a
.l209_6:
    .quad 0x3f81111111111111
.l209_7:
    .quad 0xbfc5555555555555
    .balign 4

__lasm_sin.ilp32:
    fld fa5, 0(a0)
    lui a1, %hi(.l210_0)
    fld fa4, %lo(.l210_0)(a1)
    lui a1, %hi(.l210_1)
    fld fa3, %lo(.l210_1)(a1)
    fmul.d fa2, fa5, fa5
    fmul.d fa4, fa2, fa4
    fadd.d fa4, fa4, fa3
    lui a1, %hi(.l210_2)
    fld fa3, %lo(.l210_2)(a1)
    lui a1, %hi(.l210_3)
    fld fa1, %lo(.l210_3)(a1)
    fmul.d fa4, fa2, fa4
    fadd.d fa4, fa4, fa3
    fmul.d fa4, fa2, fa4
    fadd.d fa4, fa4, fa1
    lui a1, %hi(.l210_4)
    fld fa3, %lo(.l210_4)(a1)
    lui a1, %hi(.l210_5)
    fld fa1, %lo(.l210_5)(a1)
    fmul.d fa4, fa2, fa4
    fadd.d fa4, fa4, fa3
    fmul.d fa4, fa2, fa4
    fadd.d fa4, fa4, fa1
    lui a1, %hi(.l210_6)
    fld fa3, %lo(.l210_6)(a1)
    fmul.d fa4, fa2, fa4
    lui a1, %hi(.l210_7)
    fld fa1, %lo(.l210_7)(a1)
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
.l210_0:
    .quad 0x3ce952c77030ad4a
.l210_1:
    .quad 0xbd6ae7f3e733b81f
.l210_2:
    .quad 0x3de6124613a86d09
.l210_3:
    .quad 0xbe5ae64567f544e4
.l210_4:
    .quad 0x3ec71de3a556c734
.l210_5:
    .quad 0xbf2a01a01a01a01a
.l210_6:
    .quad 0x3f81111111111111
.l210_7:
    .quad 0xbfc5555555555555
    .balign 4

__lasm_cos:
    fmul.d fa5, fa0, fa0
    lui a0, %hi(.l211_0)
    fld fa4, %lo(.l211_0)(a0)
    lui a0, %hi(.l211_1)
    fld fa3, %lo(.l211_1)(a0)
    lui a0, %hi(.l211_2)
    fld fa2, %lo(.l211_2)(a0)
    fmul.d fa4, fa5, fa4
    fadd.d fa4, fa4, fa3
    fmul.d fa4, fa5, fa4
    fadd.d fa4, fa4, fa2
    lui a0, %hi(.l211_3)
    fld fa3, %lo(.l211_3)(a0)
    lui a0, %hi(.l211_4)
    fld fa2, %lo(.l211_4)(a0)
    fmul.d fa4, fa5, fa4
    fadd.d fa4, fa4, fa3
    fmul.d fa4, fa5, fa4
    fadd.d fa4, fa4, fa2
    lui a0, %hi(.l211_5)
    fld fa3, %lo(.l211_5)(a0)
    fmul.d fa4, fa5, fa4
    lui a0, %hi(.l211_6)
    fld fa2, %lo(.l211_6)(a0)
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
.l211_0:
    .quad 0x3d2ae7f3e733b81f
.l211_1:
    .quad 0xbda93974a8c07c9d
.l211_2:
    .quad 0x3e21eed8eff8d898
.l211_3:
    .quad 0xbe927e4fb7789f5c
.l211_4:
    .quad 0x3efa01a01a01a01a
.l211_5:
    .quad 0xbf56c16c16c16c17
.l211_6:
    .quad 0x3fa5555555555555
    .balign 4

__lasm_cos.ilp32:
    fld fa5, 0(a0)
    fmul.d fa4, fa5, fa5
    fmul.d fa3, fa4, fa4
    lui a1, %hi(.l212_0)
    fld fa2, %lo(.l212_0)(a1)
    lui a1, %hi(.l212_1)
    fld fa1, %lo(.l212_1)(a1)
    lui a1, %hi(.l212_2)
    fld fa0, %lo(.l212_2)(a1)
    fmul.d fa2, fa4, fa2
    fadd.d fa2, fa2, fa1
    fmul.d fa2, fa4, fa2
    fadd.d fa2, fa2, fa0
    lui a1, %hi(.l212_3)
    fld fa1, %lo(.l212_3)(a1)
    lui a1, %hi(.l212_4)
    fld fa0, %lo(.l212_4)(a1)
    fmul.d fa2, fa4, fa2
    fadd.d fa2, fa2, fa1
    fmul.d fa2, fa4, fa2
    fadd.d fa2, fa2, fa0
    lui a1, %hi(.l212_5)
    fld fa1, %lo(.l212_5)(a1)
    lui a1, %hi(.l212_6)
    fld fa0, %lo(.l212_6)(a1)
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
.l212_0:
    .quad 0x3d2ae7f3e733b81f
.l212_1:
    .quad 0xbda93974a8c07c9d
.l212_2:
    .quad 0x3e21eed8eff8d898
.l212_3:
    .quad 0xbe927e4fb7789f5c
.l212_4:
    .quad 0x3efa01a01a01a01a
.l212_5:
    .quad 0xbf56c16c16c16c17
.l212_6:
    .quad 0x3fa5555555555555
    .balign 4

sin:
    fabs.d fa5, fa0
    fli.d fa4, inf
    flt.d a0, fa5, fa4
    beqz a0, .l213_0
    lui a0, %hi(.l213_1)
    fld fa4, %lo(.l213_1)(a0)
    flt.d a0, fa5, fa4
    bnez a0, .l213_2
    addi sp, sp, -32
    sw ra, 28(sp)
    sw s0, 24(sp)
    addi a0, sp, 8
    call __lasm_quarters
    fld fa0, 8(sp)
    fld fa1, 16(sp)
    mv s0, a0
    andi a0, a0, 1
    bnez a0, .l213_3
    call __lasm_sin
    j .l213_4
.l213_0:
    feq.d a0, fa0, fa0
    beqz a0, .l213_2
    fli.d fa0, nan
    ret
.l213_3:
    call __lasm_cos
.l213_4:
    li a0, 2
    bltu s0, a0, .l213_5
    fneg.d fa0, fa0
.l213_5:
    lw ra, 28(sp)
    lw s0, 24(sp)
    addi sp, sp, 32
.l213_2:
    ret
    .section .rodata
    .balign 8
.l213_1:
    .quad 0x3e40000000000000
    .balign 4

sin.ilp32:
    fmvp.d.x fa5, a0, a1
    fabs.d fa4, fa5
    fli.d fa3, inf
    flt.d a0, fa4, fa3
    beqz a0, .l214_0
    lui a0, %hi(.l214_1)
    fld fa3, %lo(.l214_1)(a0)
    flt.d a0, fa4, fa3
    bnez a0, .l214_2
    addi sp, sp, -48
    sw ra, 44(sp)
    sw s0, 40(sp)
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    addi a2, sp, 24
    call __lasm_quarters
    mv s0, a0
    andi a0, a0, 1
    bnez a0, .l214_3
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
    j .l214_4
.l214_0:
    feq.d a0, fa5, fa5
    beqz a0, .l214_2
    fli.d fa5, nan
    j .l214_2
.l214_3:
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
.l214_4:
    fmvp.d.x fa5, a0, a1
    li a0, 2
    bltu s0, a0, .l214_5
    fneg.d fa5, fa5
.l214_5:
    lw ra, 44(sp)
    lw s0, 40(sp)
    addi sp, sp, 48
.l214_2:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
    .section .rodata
    .balign 8
.l214_1:
    .quad 0x3e40000000000000
    .balign 4

cos:
    fabs.d fa5, fa0
    fli.d fa4, inf
    flt.d a0, fa5, fa4
    beqz a0, .l215_0
    addi sp, sp, -32
    sw ra, 28(sp)
    sw s0, 24(sp)
    addi a0, sp, 8
    call __lasm_quarters
    fld fa0, 8(sp)
    fld fa1, 16(sp)
    andi a1, a0, 1
    addi s0, a0, 1
    bnez a1, .l215_1
    call __lasm_cos
    j .l215_2
.l215_0:
    feq.d a0, fa0, fa0
    beqz a0, .l215_3
    fli.d fa0, nan
    ret
.l215_1:
    call __lasm_sin
.l215_2:
    andi s0, s0, 2
    beqz s0, .l215_4
    fneg.d fa0, fa0
.l215_4:
    lw ra, 28(sp)
    lw s0, 24(sp)
    addi sp, sp, 32
.l215_3:
    ret

cos.ilp32:
    fmvp.d.x fa5, a0, a1
    fabs.d fa4, fa5
    fli.d fa3, inf
    flt.d a0, fa4, fa3
    beqz a0, .l216_0
    addi sp, sp, -48
    sw ra, 44(sp)
    sw s0, 40(sp)
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    addi a2, sp, 24
    call __lasm_quarters
    andi a1, a0, 1
    addi s0, a0, 1
    bnez a1, .l216_1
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
    j .l216_2
.l216_0:
    feq.d a0, fa5, fa5
    beqz a0, .l216_3
    fli.d fa5, nan
    j .l216_3
.l216_1:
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
.l216_2:
    fmvp.d.x fa5, a0, a1
    andi s0, s0, 2
    beqz s0, .l216_4
    fneg.d fa5, fa5
.l216_4:
    lw ra, 44(sp)
    lw s0, 40(sp)
    addi sp, sp, 48
.l216_3:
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
    beqz a2, .l217_0
    mv a0, sp
    fmv.d fa0, fs0
    call __lasm_quarters
    lui a1, %hi(.l217_1)
    fld fa5, %lo(.l217_1)(a1)
    fld fs1, 0(sp)
    fld fs2, 8(sp)
    flt.d a1, fs3, fa5
    mv s2, a0
    bnez a1, .l217_2
    fmv.d fa0, fs1
    fmv.d fa1, fs2
    call __lasm_sin
    fmv.d fs0, fa0
.l217_2:
    fmv.d fa0, fs1
    fmv.d fa1, fs2
    call __lasm_cos
    andi a0, s2, 1
    beqz a0, .l217_3
    fmv.d fa5, fa0
    j .l217_4
.l217_0:
    feq.d a0, fs0, fs0
    beqz a0, .l217_5
    fli.d fs0, nan
.l217_5:
    fsd fs0, 0(s0)
    fsd fs0, 0(s1)
    j .l217_6
.l217_3:
    fmv.d fa5, fs0
    fmv.d fs0, fa0
.l217_4:
    li a0, 2
    bltu s2, a0, .l217_7
    fneg.d fa5, fa5
.l217_7:
    addi s2, s2, 1
    andi a0, s2, 2
    fsd fa5, 0(s1)
    beqz a0, .l217_8
    fneg.d fs0, fs0
.l217_8:
    fsd fs0, 0(s0)
.l217_6:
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
.l217_1:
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
    beqz a0, .l218_0
    fmv.x.w a0, fa4
    fsd fa4, 8(sp)
    fmvh.x.d a1, fa4
    addi a2, sp, 32
    fsd fa3, 0(sp)
    call __lasm_quarters
    lui a1, %hi(.l218_1)
    fld fa5, %lo(.l218_1)(a1)
    fld fa4, 0(sp)
    flt.d a1, fa4, fa5
    mv s2, a0
    bnez a1, .l218_2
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
.l218_2:
    addi a0, sp, 32
    call __lasm_cos
    andi a2, s2, 1
    fmvp.d.x fa4, a0, a1
    beqz a2, .l218_3
    fmv.d fa5, fa4
    fld fa4, 8(sp)
    j .l218_4
.l218_0:
    feq.d a0, fa4, fa4
    beqz a0, .l218_5
    fli.d fa4, nan
.l218_5:
    fsd fa4, 0(s0)
    fsd fa4, 0(s1)
    j .l218_6
.l218_3:
    fld fa5, 8(sp)
.l218_4:
    li a0, 2
    bltu s2, a0, .l218_7
    fneg.d fa5, fa5
.l218_7:
    addi s2, s2, 1
    andi a0, s2, 2
    fsd fa5, 0(s1)
    beqz a0, .l218_8
    fneg.d fa4, fa4
.l218_8:
    fsd fa4, 0(s0)
.l218_6:
    lw ra, 60(sp)
    lw s0, 56(sp)
    lw s1, 52(sp)
    lw s2, 48(sp)
    addi sp, sp, 64
    ret
    .section .rodata
    .balign 8
.l218_1:
    .quad 0x3e40000000000000
    .balign 4

tan:
    fabs.d fa5, fa0
    fli.d fa4, inf
    flt.d a0, fa5, fa4
    beqz a0, .l219_0
    lui a0, %hi(.l219_1)
    fld fa4, %lo(.l219_1)(a0)
    flt.d a0, fa5, fa4
    bnez a0, .l219_2
    addi sp, sp, -32
    sw ra, 28(sp)
    addi a0, sp, 8
    call __lasm_quarters
    fld fa4, 8(sp)
    lui a1, %hi(.l219_3)
    fld fa5, %lo(.l219_3)(a1)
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
    lui a1, %hi(.l219_4)
    fld ft1, %lo(.l219_4)(a1)
    lui a1, %hi(.l219_5)
    fld ft2, %lo(.l219_5)(a1)
    lui a1, %hi(.l219_6)
    fld ft3, %lo(.l219_6)(a1)
    fmul.d ft1, fa3, ft1
    fadd.d ft1, ft1, ft2
    fmul.d ft1, fa3, ft1
    fadd.d ft1, ft1, ft3
    lui a1, %hi(.l219_7)
    fld ft2, %lo(.l219_7)(a1)
    lui a1, %hi(.l219_8)
    fld ft3, %lo(.l219_8)(a1)
    fmul.d ft1, fa3, ft1
    fadd.d ft1, ft1, ft2
    fmul.d ft1, fa3, ft1
    fadd.d ft1, ft1, ft3
    lui a1, %hi(.l219_9)
    fld ft2, %lo(.l219_9)(a1)
    lui a1, %hi(.l219_10)
    fld ft3, %lo(.l219_10)(a1)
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
    lui a1, %hi(.l219_11)
    fld ft1, %lo(.l219_11)(a1)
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
    lui a1, %hi(.l219_12)
    fld ft6, %lo(.l219_12)(a1)
    lui a1, %hi(.l219_13)
    fld ft7, %lo(.l219_13)(a1)
    lui a1, %hi(.l219_14)
    fld fa6, %lo(.l219_14)(a1)
    fmul.d ft6, fa3, ft6
    fadd.d ft6, ft6, ft7
    fmul.d ft6, fa3, ft6
    fadd.d ft6, ft6, fa6
    lui a1, %hi(.l219_15)
    fld ft7, %lo(.l219_15)(a1)
    lui a1, %hi(.l219_16)
    fld fa6, %lo(.l219_16)(a1)
    fmul.d ft6, fa3, ft6
    fadd.d ft6, ft6, ft7
    fmul.d ft6, fa3, ft6
    fadd.d ft6, ft6, fa6
    lui a1, %hi(.l219_17)
    fld ft7, %lo(.l219_17)(a1)
    lui a1, %hi(.l219_18)
    fld fa6, %lo(.l219_18)(a1)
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
    bnez a0, .l219_19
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
.l219_2:
    ret
.l219_0:
    feq.d a0, fa0, fa0
    beqz a0, .l219_2
    fli.d fa0, nan
    ret
.l219_19:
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
.l219_1:
    .quad 0x3e40000000000000
.l219_3:
    .quad 0x41a0000002000000
.l219_4:
    .quad 0x3ce952c77030ad4a
.l219_5:
    .quad 0xbd6ae7f3e733b81f
.l219_6:
    .quad 0x3de6124613a86d09
.l219_7:
    .quad 0xbe5ae64567f544e4
.l219_8:
    .quad 0x3ec71de3a556c734
.l219_9:
    .quad 0xbf2a01a01a01a01a
.l219_10:
    .quad 0x3f81111111111111
.l219_11:
    .quad 0xc018000000000000
.l219_12:
    .quad 0x3d2ae7f3e733b81f
.l219_13:
    .quad 0xbda93974a8c07c9d
.l219_14:
    .quad 0x3e21eed8eff8d898
.l219_15:
    .quad 0xbe927e4fb7789f5c
.l219_16:
    .quad 0x3efa01a01a01a01a
.l219_17:
    .quad 0xbf56c16c16c16c17
.l219_18:
    .quad 0x3fa5555555555555
    .balign 4

tan.ilp32:
    fmvp.d.x fa5, a0, a1
    fabs.d fa4, fa5
    fli.d fa3, inf
    flt.d a0, fa4, fa3
    beqz a0, .l220_0
    lui a0, %hi(.l220_1)
    fld fa3, %lo(.l220_1)(a0)
    flt.d a0, fa4, fa3
    bnez a0, .l220_2
    addi sp, sp, -32
    sw ra, 28(sp)
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    addi a2, sp, 8
    call __lasm_quarters
    fld fa4, 8(sp)
    lui a1, %hi(.l220_3)
    fld fa5, %lo(.l220_3)(a1)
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
    lui a1, %hi(.l220_4)
    fld ft1, %lo(.l220_4)(a1)
    lui a1, %hi(.l220_5)
    fld ft2, %lo(.l220_5)(a1)
    lui a1, %hi(.l220_6)
    fld ft3, %lo(.l220_6)(a1)
    fmul.d ft1, fa3, ft1
    fadd.d ft1, ft1, ft2
    fmul.d ft1, fa3, ft1
    fadd.d ft1, ft1, ft3
    lui a1, %hi(.l220_7)
    fld ft2, %lo(.l220_7)(a1)
    lui a1, %hi(.l220_8)
    fld ft3, %lo(.l220_8)(a1)
    fmul.d ft1, fa3, ft1
    fadd.d ft1, ft1, ft2
    fmul.d ft1, fa3, ft1
    fadd.d ft1, ft1, ft3
    lui a1, %hi(.l220_9)
    fld ft2, %lo(.l220_9)(a1)
    lui a1, %hi(.l220_10)
    fld ft3, %lo(.l220_10)(a1)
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
    lui a1, %hi(.l220_11)
    fld ft1, %lo(.l220_11)(a1)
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
    lui a1, %hi(.l220_12)
    fld ft6, %lo(.l220_12)(a1)
    lui a1, %hi(.l220_13)
    fld ft7, %lo(.l220_13)(a1)
    lui a1, %hi(.l220_14)
    fld fa6, %lo(.l220_14)(a1)
    fmul.d ft6, fa3, ft6
    fadd.d ft6, ft6, ft7
    fmul.d ft6, fa3, ft6
    fadd.d ft6, ft6, fa6
    lui a1, %hi(.l220_15)
    fld ft7, %lo(.l220_15)(a1)
    lui a1, %hi(.l220_16)
    fld fa6, %lo(.l220_16)(a1)
    fmul.d ft6, fa3, ft6
    fadd.d ft6, ft6, ft7
    fmul.d ft6, fa3, ft6
    fadd.d ft6, ft6, fa6
    lui a1, %hi(.l220_17)
    fld ft7, %lo(.l220_17)(a1)
    lui a1, %hi(.l220_18)
    fld fa6, %lo(.l220_18)(a1)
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
    bnez a0, .l220_19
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
    j .l220_2
.l220_0:
    feq.d a0, fa5, fa5
    beqz a0, .l220_2
    fli.d fa5, nan
    j .l220_2
.l220_19:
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
.l220_2:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
    .section .rodata
    .balign 8
.l220_1:
    .quad 0x3e40000000000000
.l220_3:
    .quad 0x41a0000002000000
.l220_4:
    .quad 0x3ce952c77030ad4a
.l220_5:
    .quad 0xbd6ae7f3e733b81f
.l220_6:
    .quad 0x3de6124613a86d09
.l220_7:
    .quad 0xbe5ae64567f544e4
.l220_8:
    .quad 0x3ec71de3a556c734
.l220_9:
    .quad 0xbf2a01a01a01a01a
.l220_10:
    .quad 0x3f81111111111111
.l220_11:
    .quad 0xc018000000000000
.l220_12:
    .quad 0x3d2ae7f3e733b81f
.l220_13:
    .quad 0xbda93974a8c07c9d
.l220_14:
    .quad 0x3e21eed8eff8d898
.l220_15:
    .quad 0xbe927e4fb7789f5c
.l220_16:
    .quad 0x3efa01a01a01a01a
.l220_17:
    .quad 0xbf56c16c16c16c17
.l220_18:
    .quad 0x3fa5555555555555
    .balign 4

__lasm_atan:
    fli.d fa5, 1.0
    flt.d a0, fa5, fa0
    beqz a0, .l221_0
    lui a0, %hi(.l221_1)
    fld fa4, %lo(.l221_1)(a0)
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
    j .l221_2
.l221_0:
    fmv.d fa5, fa0
.l221_2:
    fli.d fa4, 16.0
    fmul.d fa4, fa5, fa4
    fli.d fa3, 0.5
    fadd.d fa4, fa4, fa3
    fcvt.w.d a0, fa4, rtz
    beqz a0, .l221_3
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
    lui a1, %hi(.l221_1)
    fld fa1, %lo(.l221_1)(a1)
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
.l221_3:
    fli.d fa4, 1.0
    flt.d a1, fa4, fa0
    fmul.d fa4, fa5, fa5
    fmul.d fa3, fa5, fa4
    lui a2, %hi(.l221_4)
    fld fa2, %lo(.l221_4)(a2)
    lui a2, %hi(.l221_5)
    fld fa0, %lo(.l221_5)(a2)
    lui a2, %hi(.l221_6)
    fld ft0, %lo(.l221_6)(a2)
    fmul.d fa2, fa4, fa2
    fadd.d fa2, fa2, fa0
    fmul.d fa2, fa4, fa2
    fadd.d fa2, fa2, ft0
    lui a2, %hi(.l221_7)
    fld fa0, %lo(.l221_7)(a2)
    lui a2, %hi(.l221_8)
    fld ft0, %lo(.l221_8)(a2)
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
    beqz a1, .l221_9
    lui a0, %hi(.l221_10)
    fld fa5, %lo(.l221_10)(a0)
    lui a0, %hi(.l221_11)
    fld fa4, %lo(.l221_11)(a0)
    fsub.d fa3, fa5, fa0
    fadd.d fa4, fa3, fa4
    fsub.d fa2, fa4, fa3
    fadd.d fa5, fa2, fa5
    lui a0, %hi(.l221_12)
    fld fa2, %lo(.l221_12)(a0)
    fneg.d fa0, fa0
    fsub.d fa4, fa0, fa4
    fadd.d fa5, fa4, fa5
    fsub.d fa4, fa2, fa1
    fadd.d fa5, fa4, fa5
    fadd.d fa0, fa3, fa5
    fsub.d fa4, fa3, fa0
    fadd.d fa1, fa5, fa4
.l221_9:
    ret
    .section .rodata
    .balign 8
.l221_1:
    .quad 0x41a0000002000000
.l221_4:
    .quad 0xbfb745d1745d1746
.l221_5:
    .quad 0x3fbc71c71c71c71c
.l221_6:
    .quad 0xbfc2492492492492
.l221_7:
    .quad 0x3fc999999999999a
.l221_8:
    .quad 0xbfd5555555555555
.l221_10:
    .quad 0x3ff921fb54442d18
.l221_11:
    .quad 0xbff921fb54442d18
.l221_12:
    .quad 0x3c91a62633145c07
    .balign 4

__lasm_atan.ilp32:
    fld fa5, 0(a1)
    fld fa4, 8(a1)
    fli.d fa3, 1.0
    flt.d a2, fa3, fa5
    beqz a2, .l222_0
    lui a2, %hi(.l222_1)
    fld fa2, %lo(.l222_1)(a2)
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
    j .l222_2
.l222_0:
    fmv.d fa3, fa5
.l222_2:
    fli.d fa2, 16.0
    fmul.d fa2, fa3, fa2
    fli.d fa1, 0.5
    fadd.d fa2, fa2, fa1
    fcvt.w.d a1, fa2, rtz
    beqz a1, .l222_3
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
    lui a2, %hi(.l222_1)
    fld fa0, %lo(.l222_1)(a2)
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
.l222_3:
    fli.d fa2, 1.0
    flt.d a2, fa2, fa5
    fmul.d fa5, fa3, fa3
    fmul.d fa2, fa3, fa5
    lui a3, %hi(.l222_4)
    fld fa1, %lo(.l222_4)(a3)
    lui a3, %hi(.l222_5)
    fld fa0, %lo(.l222_5)(a3)
    lui a3, %hi(.l222_6)
    fld ft0, %lo(.l222_6)(a3)
    fmul.d fa1, fa5, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa5, fa1
    fadd.d fa1, fa1, ft0
    lui a3, %hi(.l222_7)
    fld fa0, %lo(.l222_7)(a3)
    lui a3, %hi(.l222_8)
    fld ft0, %lo(.l222_8)(a3)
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
    beqz a2, .l222_9
    lui a1, %hi(.l222_10)
    fld fa3, %lo(.l222_10)(a1)
    lui a1, %hi(.l222_11)
    fld fa2, %lo(.l222_11)(a1)
    fsub.d fa1, fa3, fa5
    fadd.d fa2, fa1, fa2
    fsub.d fa0, fa2, fa1
    fadd.d fa3, fa0, fa3
    lui a1, %hi(.l222_12)
    fld fa0, %lo(.l222_12)(a1)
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
.l222_9:
    ret
    .section .rodata
    .balign 8
.l222_1:
    .quad 0x41a0000002000000
.l222_4:
    .quad 0xbfb745d1745d1746
.l222_5:
    .quad 0x3fbc71c71c71c71c
.l222_6:
    .quad 0xbfc2492492492492
.l222_7:
    .quad 0x3fc999999999999a
.l222_8:
    .quad 0xbfd5555555555555
.l222_10:
    .quad 0x3ff921fb54442d18
.l222_11:
    .quad 0xbff921fb54442d18
.l222_12:
    .quad 0x3c91a62633145c07
    .balign 4

atan:
    addi sp, sp, -16
    sw ra, 12(sp)
    fsd fs0, 0(sp)
    fmv.d fs0, fa0
    feq.d a0, fa0, fa0
    beqz a0, .l223_0
    lui a0, %hi(.l223_1)
    fld fa5, %lo(.l223_1)(a0)
    fabs.d fa0, fs0
    flt.d a0, fa0, fa5
    bnez a0, .l223_0
    lui a0, %hi(.l223_2)
    fld fa5, %lo(.l223_2)(a0)
    flt.d a0, fa5, fa0
    beqz a0, .l223_3
    lui a0, %hi(.l223_4)
    fld fa5, %lo(.l223_4)(a0)
    fsgnj.d fa0, fa5, fs0
    j .l223_5
.l223_0:
    fmv.d fa0, fs0
    j .l223_5
.l223_3:
    fcvt.d.w fa1, zero
    call __lasm_atan
    fsgnj.d fa0, fa0, fs0
.l223_5:
    lw ra, 12(sp)
    fld fs0, 0(sp)
    addi sp, sp, 16
    ret
    .section .rodata
    .balign 8
.l223_1:
    .quad 0x3e40000000000000
.l223_2:
    .quad 0x43b0000000000000
.l223_4:
    .quad 0x3ff921fb54442d18
    .balign 4

atan.ilp32:
    fmvp.d.x fa3, a0, a1
    feq.d a0, fa3, fa3
    beqz a0, .l224_0
    lui a0, %hi(.l224_1)
    fld fa4, %lo(.l224_1)(a0)
    fabs.d fa5, fa3
    flt.d a0, fa5, fa4
    bnez a0, .l224_0
    lui a0, %hi(.l224_2)
    fld fa4, %lo(.l224_2)(a0)
    flt.d a0, fa4, fa5
    beqz a0, .l224_3
    lui a0, %hi(.l224_4)
    fld fa5, %lo(.l224_4)(a0)
    fsgnj.d fa5, fa5, fa3
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
.l224_0:
    fmv.x.w a0, fa3
    fmvh.x.d a1, fa3
    ret
.l224_3:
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
.l224_1:
    .quad 0x3e40000000000000
.l224_2:
    .quad 0x43b0000000000000
.l224_4:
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
    beqz a0, .l225_0
    fcvt.d.w fa5, zero
    feq.d a0, fs0, fa5
    fmvh.x.d s0, fa1
    beqz a0, .l225_1
    bgez s0, .l225_2
    lui a0, %hi(.l225_3)
    fld fa5, %lo(.l225_3)(a0)
    fsgnj.d fs0, fa5, fs0
.l225_2:
    fmv.d fa0, fs0
    j .l225_4
.l225_1:
    fcvt.d.w fa5, zero
    feq.d a0, fa1, fa5
    beqz a0, .l225_5
    lui a0, %hi(.l225_6)
    fld fa5, %lo(.l225_6)(a0)
.l225_7:
    fsgnj.d fa0, fa5, fs0
    j .l225_4
.l225_5:
    fabs.d fa4, fs0
    fli.d fa3, inf
    feq.d a0, fa4, fa3
    fabs.d fa5, fa1
    bnez a0, .l225_8
    feq.d a1, fa5, fa3
    bnez a1, .l225_8
    lui a0, %hi(.l225_9)
    fld fa3, %lo(.l225_9)(a0)
    flt.d a0, fa3, fa4
    bnez a0, .l225_10
    flt.d a0, fa3, fa5
    bnez a0, .l225_10
    lui a0, %hi(.l225_11)
    fld fa3, %lo(.l225_11)(a0)
    flt.d a0, fa4, fa3
    bnez a0, .l225_12
    flt.d a0, fa5, fa3
    beqz a0, .l225_13
.l225_12:
    lui a0, %hi(.l225_9)
    fld fa3, %lo(.l225_9)(a0)
    j .l225_14
.l225_8:
    feq.d a1, fa5, fa3
    fcvt.d.w fa5, zero
    beqz a0, .l225_15
    xori a2, a1, 1
    slli a2, a2, 3
    lui a3, %hi(.l225_16)
    addi a3, a3, %lo(.l225_16)
    add a2, a3, a2
    fld fa5, 0(a2)
.l225_15:
    fmv.d fa4, fa5
    bnez a1, .l225_17
    beqz a0, .l225_18
.l225_19:
    bltz s0, .l225_20
.l225_21:
    fmv.d fa4, fa5
.l225_20:
    fsgnj.d fa0, fa4, fs0
    j .l225_4
.l225_17:
    lui a1, %hi(.l225_22)
    fld fa4, %lo(.l225_22)(a1)
    bnez a0, .l225_19
.l225_18:
    lui a0, %hi(.l225_3)
    fld fa4, %lo(.l225_3)(a0)
    bgez s0, .l225_21
    j .l225_20
.l225_10:
    lui a0, %hi(.l225_23)
    fld fa3, %lo(.l225_23)(a0)
.l225_14:
    fmul.d fa4, fa4, fa3
    fmul.d fa5, fa5, fa3
.l225_13:
    lui a0, %hi(.l225_24)
    fld fa3, %lo(.l225_24)(a0)
    fmul.d fa3, fa5, fa3
    flt.d a0, fa4, fa3
    beqz a0, .l225_25
    bltz s0, .l225_26
    fdiv.d fs0, fs0, fa1
    j .l225_2
.l225_25:
    lui a0, %hi(.l225_27)
    fld fa3, %lo(.l225_27)(a0)
    fmul.d fa3, fa5, fa3
    flt.d a0, fa3, fa4
    beqz a0, .l225_28
    lui a0, %hi(.l225_29)
    fld fa1, %lo(.l225_29)(a0)
    lui a0, %hi(.l225_6)
    fld fa0, %lo(.l225_6)(a0)
    j .l225_30
.l225_28:
    lui a0, %hi(.l225_31)
    fld fa3, %lo(.l225_31)(a0)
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
.l225_30:
    bgez s0, .l225_32
    lui a0, %hi(.l225_3)
    fld fa5, %lo(.l225_3)(a0)
    lui a0, %hi(.l225_33)
    fld fa4, %lo(.l225_33)(a0)
    fsub.d fa3, fa5, fa0
    fadd.d fa4, fa3, fa4
    fsub.d fa2, fa4, fa3
    fadd.d fa5, fa2, fa5
    lui a0, %hi(.l225_34)
    fld fa2, %lo(.l225_34)(a0)
    fneg.d fa0, fa0
    fsub.d fa4, fa0, fa4
    fadd.d fa5, fa4, fa5
    fsub.d fa4, fa2, fa1
    fadd.d fa5, fa4, fa5
    fadd.d fa0, fa3, fa5
.l225_32:
    fsgnj.d fa0, fa0, fs0
.l225_4:
    lw ra, 12(sp)
    lw s0, 8(sp)
    fld fs0, 0(sp)
    addi sp, sp, 16
    ret
.l225_26:
    lui a0, %hi(.l225_3)
    fld fa5, %lo(.l225_3)(a0)
    j .l225_7
.l225_0:
    fadd.d fs0, fs0, fa1
    j .l225_2
    .section .rodata
.l225_3:
    .quad 0x400921fb54442d18
.l225_6:
    .quad 0x3ff921fb54442d18
    .balign 8
.l225_9:
    .quad 0x5f30000000000000
.l225_11:
    .quad 0x26f0000000000000
    .balign 8
.l225_16:
    .quad 0x3fe921fb54442d18, 0x3ff921fb54442d18
.l225_22:
    .quad 0x4002d97c7f3321d2
.l225_23:
    .quad 0x1a70000000000000
.l225_24:
    .quad 0x3c30000000000000
.l225_27:
    .quad 0x43b0000000000000
.l225_29:
    .quad 0x3c91a62633145c07
.l225_31:
    .quad 0x41a0000002000000
.l225_33:
    .quad 0xc00921fb54442d18
.l225_34:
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
    beqz a0, .l226_0
    fcvt.d.w fa5, zero
    feq.d a0, ft0, fa5
    fmvh.x.d s0, fa3
    beqz a0, .l226_1
    bgez s0, .l226_2
    lui a0, %hi(.l226_3)
    fld fa5, %lo(.l226_3)(a0)
    fsgnj.d ft0, fa5, ft0
.l226_2:
    fmv.x.w a0, ft0
    fmvh.x.d a1, ft0
    j .l226_4
.l226_1:
    fcvt.d.w fa5, zero
    feq.d a0, fa3, fa5
    beqz a0, .l226_5
    lui a0, %hi(.l226_6)
    fld fa5, %lo(.l226_6)(a0)
.l226_7:
    fsgnj.d fa5, fa5, ft0
.l226_8:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
.l226_4:
    lw ra, 44(sp)
    lw s0, 40(sp)
    addi sp, sp, 48
    ret
.l226_5:
    fabs.d fa4, ft0
    fli.d fa2, inf
    feq.d a0, fa4, fa2
    fabs.d fa5, fa3
    bnez a0, .l226_9
    feq.d a1, fa5, fa2
    bnez a1, .l226_9
    lui a0, %hi(.l226_10)
    fld fa2, %lo(.l226_10)(a0)
    flt.d a0, fa2, fa4
    bnez a0, .l226_11
    flt.d a0, fa2, fa5
    bnez a0, .l226_11
    lui a0, %hi(.l226_12)
    fld fa2, %lo(.l226_12)(a0)
    flt.d a0, fa4, fa2
    bnez a0, .l226_13
    flt.d a0, fa5, fa2
    beqz a0, .l226_14
.l226_13:
    lui a0, %hi(.l226_10)
    fld fa2, %lo(.l226_10)(a0)
    j .l226_15
.l226_9:
    feq.d a1, fa5, fa2
    fcvt.d.w fa5, zero
    beqz a0, .l226_16
    xori a2, a1, 1
    slli a2, a2, 3
    lui a3, %hi(.l226_17)
    addi a3, a3, %lo(.l226_17)
    add a2, a3, a2
    fld fa5, 0(a2)
.l226_16:
    fmv.d fa4, fa5
    bnez a1, .l226_18
    beqz a0, .l226_19
.l226_20:
    bltz s0, .l226_21
.l226_22:
    fmv.d fa4, fa5
.l226_21:
    fsgnj.d fa5, fa4, ft0
    j .l226_8
.l226_18:
    lui a1, %hi(.l226_23)
    fld fa4, %lo(.l226_23)(a1)
    bnez a0, .l226_20
.l226_19:
    lui a0, %hi(.l226_3)
    fld fa4, %lo(.l226_3)(a0)
    bgez s0, .l226_22
    j .l226_21
.l226_11:
    lui a0, %hi(.l226_24)
    fld fa2, %lo(.l226_24)(a0)
.l226_15:
    fmul.d fa4, fa4, fa2
    fmul.d fa5, fa5, fa2
.l226_14:
    lui a0, %hi(.l226_25)
    fld fa2, %lo(.l226_25)(a0)
    fmul.d fa2, fa5, fa2
    flt.d a0, fa4, fa2
    beqz a0, .l226_26
    bltz s0, .l226_27
    fdiv.d ft0, ft0, fa3
    j .l226_2
.l226_26:
    lui a0, %hi(.l226_28)
    fld fa3, %lo(.l226_28)(a0)
    fmul.d fa3, fa5, fa3
    flt.d a0, fa3, fa4
    beqz a0, .l226_29
    lui a0, 248090
    addi a0, a0, 1574
    sw a0, 20(sp)
    lui a0, %hi(.l226_6)
    fld fa5, %lo(.l226_6)(a0)
    lui a0, 209222
    addi a0, a0, -1017
    sw a0, 16(sp)
    j .l226_30
.l226_29:
    lui a0, %hi(.l226_31)
    fld fa3, %lo(.l226_31)(a0)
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
.l226_30:
    bgez s0, .l226_7
    lui a0, %hi(.l226_3)
    fld fa4, %lo(.l226_3)(a0)
    lui a0, %hi(.l226_32)
    fld fa3, %lo(.l226_32)(a0)
    fld fa2, 16(sp)
    fsub.d fa1, fa4, fa5
    fadd.d fa3, fa1, fa3
    fsub.d fa0, fa3, fa1
    fadd.d fa4, fa0, fa4
    lui a0, %hi(.l226_33)
    fld fa0, %lo(.l226_33)(a0)
    fneg.d fa5, fa5
    fsub.d fa5, fa5, fa3
    fadd.d fa5, fa5, fa4
    fsub.d fa4, fa0, fa2
    fadd.d fa5, fa4, fa5
    fadd.d fa5, fa1, fa5
    j .l226_7
.l226_27:
    lui a0, %hi(.l226_3)
    fld fa5, %lo(.l226_3)(a0)
    j .l226_7
.l226_0:
    fadd.d ft0, ft0, fa3
    j .l226_2
    .section .rodata
.l226_3:
    .quad 0x400921fb54442d18
.l226_6:
    .quad 0x3ff921fb54442d18
    .balign 8
.l226_10:
    .quad 0x5f30000000000000
.l226_12:
    .quad 0x26f0000000000000
    .balign 8
.l226_17:
    .quad 0x3fe921fb54442d18, 0x3ff921fb54442d18
.l226_23:
    .quad 0x4002d97c7f3321d2
.l226_24:
    .quad 0x1a70000000000000
.l226_25:
    .quad 0x3c30000000000000
.l226_28:
    .quad 0x43b0000000000000
.l226_31:
    .quad 0x41a0000002000000
.l226_32:
    .quad 0xc00921fb54442d18
.l226_33:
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
    bnez a0, .l227_0
    feq.d a0, fs0, fs0
    beqz a0, .l227_1
    fli.d fs0, nan
    j .l227_1
.l227_0:
    lui a0, %hi(.l227_2)
    fld fa4, %lo(.l227_2)(a0)
    flt.d a0, fa5, fa4
    beqz a0, .l227_3
.l227_1:
    fmv.d fa0, fs0
    j .l227_4
.l227_3:
    lui a0, %hi(.l227_5)
    fld fa2, %lo(.l227_5)(a0)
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
    bnez a0, .l227_6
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
.l227_6:
    lui a0, %hi(.l227_7)
    fld fa2, %lo(.l227_7)(a0)
    fmul.d fa2, fa4, fa2
    flt.d a0, fa2, fa5
    beqz a0, .l227_8
    lui a0, %hi(.l227_9)
    fld fa0, %lo(.l227_9)(a0)
    j .l227_10
.l227_8:
    lui a0, %hi(.l227_5)
    fld fa2, %lo(.l227_5)(a0)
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
.l227_10:
    fsgnj.d fa0, fa0, fs0
.l227_4:
    lw ra, 12(sp)
    fld fs0, 0(sp)
    addi sp, sp, 16
    ret
    .section .rodata
    .balign 8
.l227_2:
    .quad 0x3e40000000000000
.l227_5:
    .quad 0x41a0000002000000
.l227_7:
    .quad 0x43b0000000000000
.l227_9:
    .quad 0x3ff921fb54442d18
    .balign 4

asin.ilp32:
    fmvp.d.x ft2, a0, a1
    fabs.d fa5, ft2
    fli.d fa4, 1.0
    fle.d a0, fa5, fa4
    bnez a0, .l228_0
    feq.d a0, ft2, ft2
    beqz a0, .l228_1
    fli.d ft2, nan
    j .l228_1
.l228_0:
    lui a0, %hi(.l228_2)
    fld fa4, %lo(.l228_2)(a0)
    flt.d a0, fa5, fa4
    beqz a0, .l228_3
.l228_1:
    fmv.x.w a0, ft2
    fmvh.x.d a1, ft2
    ret
.l228_3:
    lui a0, %hi(.l228_4)
    fld fa2, %lo(.l228_4)(a0)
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
    bnez a0, .l228_5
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
.l228_5:
    lui a0, %hi(.l228_6)
    fld fa2, %lo(.l228_6)(a0)
    fmul.d fa2, fa4, fa2
    flt.d a0, fa2, fa5
    beqz a0, .l228_7
    lui a0, %hi(.l228_8)
    fld fa5, %lo(.l228_8)(a0)
    j .l228_9
.l228_7:
    addi sp, sp, -48
    sw ra, 44(sp)
    lui a0, %hi(.l228_4)
    fld fa2, %lo(.l228_4)(a0)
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
.l228_9:
    fsgnj.d fa5, fa5, ft2
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
    .section .rodata
    .balign 8
.l228_2:
    .quad 0x3e40000000000000
.l228_4:
    .quad 0x41a0000002000000
.l228_6:
    .quad 0x43b0000000000000
.l228_8:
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
    bnez a0, .l229_0
    feq.d a0, fs0, fs0
    beqz a0, .l229_1
    fli.d fs0, nan
.l229_1:
    fmv.d fa0, fs0
    j .l229_2
.l229_0:
    lui a0, %hi(.l229_3)
    fld fa4, %lo(.l229_3)(a0)
    flt.d a0, fa5, fa4
    beqz a0, .l229_4
    lui a0, %hi(.l229_5)
    fld fa0, %lo(.l229_5)(a0)
    j .l229_2
.l229_4:
    fli.d fa4, 0.5
    flt.d a0, fa4, fa5
    beqz a0, .l229_6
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
    lui a0, %hi(.l229_7)
    fld ft0, %lo(.l229_7)(a0)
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
    j .l229_8
.l229_6:
    lui a0, %hi(.l229_7)
    fld fa4, %lo(.l229_7)(a0)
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
.l229_8:
    fcvt.d.w fa2, zero
    feq.d a0, fa4, fa2
    bnez a0, .l229_9
    lui a0, %hi(.l229_7)
    fld fa2, %lo(.l229_7)(a0)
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
.l229_9:
    lui a0, %hi(.l229_10)
    fld fa2, %lo(.l229_10)(a0)
    fmul.d fa2, fa5, fa2
    flt.d a0, fa2, fa4
    beqz a0, .l229_11
    lui a0, %hi(.l229_12)
    fld fa1, %lo(.l229_12)(a0)
    lui a0, %hi(.l229_5)
    fld fa0, %lo(.l229_5)(a0)
    j .l229_13
.l229_11:
    lui a0, %hi(.l229_7)
    fld fa2, %lo(.l229_7)(a0)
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
.l229_13:
    fcvt.d.w fa5, zero
    flt.d a0, fs0, fa5
    beqz a0, .l229_2
    lui a0, %hi(.l229_14)
    fld fa5, %lo(.l229_14)(a0)
    lui a0, %hi(.l229_15)
    fld fa4, %lo(.l229_15)(a0)
    fsub.d fa3, fa5, fa0
    fadd.d fa4, fa3, fa4
    fsub.d fa2, fa4, fa3
    fadd.d fa5, fa2, fa5
    lui a0, %hi(.l229_16)
    fld fa2, %lo(.l229_16)(a0)
    fneg.d fa0, fa0
    fsub.d fa4, fa0, fa4
    fadd.d fa5, fa4, fa5
    fsub.d fa4, fa2, fa1
    fadd.d fa5, fa4, fa5
    fadd.d fa0, fa3, fa5
.l229_2:
    lw ra, 12(sp)
    fld fs0, 0(sp)
    addi sp, sp, 16
    ret
    .section .rodata
    .balign 8
.l229_3:
    .quad 0x3c30000000000000
.l229_5:
    .quad 0x3ff921fb54442d18
.l229_7:
    .quad 0x41a0000002000000
.l229_10:
    .quad 0x43b0000000000000
.l229_12:
    .quad 0x3c91a62633145c07
.l229_14:
    .quad 0x400921fb54442d18
.l229_15:
    .quad 0xc00921fb54442d18
.l229_16:
    .quad 0x3ca1a62633145c07
    .balign 4

acos.ilp32:
    fmvp.d.x ft5, a0, a1
    fabs.d fa5, ft5
    fli.d fa4, 1.0
    fle.d a0, fa5, fa4
    bnez a0, .l230_0
    feq.d a0, ft5, ft5
    beqz a0, .l230_1
    fli.d ft5, nan
    j .l230_1
.l230_0:
    lui a0, %hi(.l230_2)
    fld fa4, %lo(.l230_2)(a0)
    flt.d a0, fa5, fa4
    beqz a0, .l230_3
    lui a0, %hi(.l230_4)
    fld ft5, %lo(.l230_4)(a0)
    j .l230_1
.l230_3:
    fli.d fa4, 0.5
    flt.d a0, fa4, fa5
    beqz a0, .l230_5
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
    lui a0, %hi(.l230_6)
    fld ft0, %lo(.l230_6)(a0)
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
    j .l230_7
.l230_5:
    lui a0, %hi(.l230_6)
    fld fa4, %lo(.l230_6)(a0)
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
.l230_7:
    fcvt.d.w fa2, zero
    feq.d a0, fa4, fa2
    bnez a0, .l230_8
    lui a0, %hi(.l230_6)
    fld fa2, %lo(.l230_6)(a0)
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
.l230_8:
    addi sp, sp, -48
    sw ra, 44(sp)
    lui a0, %hi(.l230_9)
    fld fa2, %lo(.l230_9)(a0)
    fmul.d fa2, fa5, fa2
    flt.d a0, fa2, fa4
    beqz a0, .l230_10
    lui a0, 248090
    addi a0, a0, 1574
    sw a0, 20(sp)
    lui a0, %hi(.l230_4)
    fld fa5, %lo(.l230_4)(a0)
    lui a0, 209222
    addi a0, a0, -1017
    sw a0, 16(sp)
    j .l230_11
.l230_10:
    lui a0, %hi(.l230_6)
    fld fa2, %lo(.l230_6)(a0)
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
.l230_11:
    fcvt.d.w fa4, zero
    flt.d a0, ft5, fa4
    beqz a0, .l230_12
    lui a0, %hi(.l230_13)
    fld fa4, %lo(.l230_13)(a0)
    lui a0, %hi(.l230_14)
    fld fa3, %lo(.l230_14)(a0)
    fld fa2, 16(sp)
    fsub.d fa1, fa4, fa5
    fadd.d fa3, fa1, fa3
    fsub.d fa0, fa3, fa1
    fadd.d fa4, fa0, fa4
    lui a0, %hi(.l230_15)
    fld fa0, %lo(.l230_15)(a0)
    fneg.d fa5, fa5
    fsub.d fa5, fa5, fa3
    fadd.d fa5, fa5, fa4
    fsub.d fa4, fa0, fa2
    fadd.d fa5, fa4, fa5
    fadd.d fa5, fa1, fa5
.l230_12:
    fmv.d ft5, fa5
    lw ra, 44(sp)
    addi sp, sp, 48
.l230_1:
    fmv.x.w a0, ft5
    fmvh.x.d a1, ft5
    ret
    .section .rodata
    .balign 8
.l230_2:
    .quad 0x3c30000000000000
.l230_4:
    .quad 0x3ff921fb54442d18
.l230_6:
    .quad 0x41a0000002000000
.l230_9:
    .quad 0x43b0000000000000
.l230_13:
    .quad 0x400921fb54442d18
.l230_14:
    .quad 0xc00921fb54442d18
.l230_15:
    .quad 0x3ca1a62633145c07
    .balign 4

hypot:
    fmv.d fa5, fa0
    fabs.d fa2, fa0
    fli.d fa0, inf
    feq.d a0, fa2, fa0
    bnez a0, .l231_0
    fabs.d ft0, fa1
    fli.d fa4, inf
    feq.d a0, ft0, fa4
    bnez a0, .l231_0
    feq.d a0, fa1, fa1
    feq.d a1, fa5, fa5
    and a0, a1, a0
    beqz a0, .l231_1
    flt.d a0, fa2, ft0
    fmv.d fa4, fa2
    fmv.d fa3, ft0
    bnez a0, .l231_2
    fmv.d fa4, ft0
    fmv.d fa3, fa2
.l231_2:
    lui a0, %hi(.l231_3)
    fld fa5, %lo(.l231_3)(a0)
    fmul.d fa5, fa3, fa5
    fle.d a0, fa4, fa5
    bnez a0, .l231_1
    lui a0, %hi(.l231_4)
    fld fa5, %lo(.l231_4)(a0)
    flt.d a0, fa5, fa3
    beqz a0, .l231_5
    lui a0, %hi(.l231_6)
    fld fa2, %lo(.l231_6)(a0)
    lui a0, %hi(.l231_7)
    fld fa5, %lo(.l231_7)(a0)
    j .l231_8
.l231_1:
    fadd.d fa0, fa2, ft0
.l231_0:
    ret
.l231_5:
    lui a0, %hi(.l231_9)
    fld fa5, %lo(.l231_9)(a0)
    flt.d a0, fa4, fa5
    fli.d fa5, 1.0
    beqz a0, .l231_10
    lui a0, %hi(.l231_7)
    fld fa2, %lo(.l231_7)(a0)
    lui a0, %hi(.l231_6)
    fld fa5, %lo(.l231_6)(a0)
.l231_8:
    fmul.d fa3, fa3, fa2
    fmul.d fa4, fa4, fa2
.l231_10:
    lui a0, %hi(.l231_11)
    fld fa2, %lo(.l231_11)(a0)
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
    bnez a0, .l231_12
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
.l231_12:
    fmul.d fa0, fa5, fa4
    ret
    .section .rodata
    .balign 8
.l231_3:
    .quad 0x3c30000000000000
.l231_4:
    .quad 0x5f30000000000000
.l231_6:
    .quad 0x1a70000000000000
.l231_7:
    .quad 0x6570000000000000
.l231_9:
    .quad 0x26f0000000000000
.l231_11:
    .quad 0x41a0000002000000
    .balign 4

hypot.ilp32:
    fmvp.d.x fa3, a0, a1
    fabs.d fa5, fa3
    fli.d fa4, inf
    feq.d a0, fa5, fa4
    bnez a0, .l232_0
    fmvp.d.x fa1, a2, a3
    fabs.d fa2, fa1
    fli.d fa0, inf
    feq.d a0, fa2, fa0
    bnez a0, .l232_0
    feq.d a0, fa1, fa1
    feq.d a1, fa3, fa3
    and a0, a1, a0
    beqz a0, .l232_1
    flt.d a0, fa5, fa2
    fmv.d fa3, fa2
    fmv.d fa4, fa5
    bnez a0, .l232_2
    fmv.d fa3, fa5
    fmv.d fa4, fa2
.l232_2:
    lui a0, %hi(.l232_3)
    fld fa1, %lo(.l232_3)(a0)
    fmul.d fa1, fa3, fa1
    fle.d a0, fa4, fa1
    bnez a0, .l232_1
    lui a0, %hi(.l232_4)
    fld fa5, %lo(.l232_4)(a0)
    flt.d a0, fa5, fa3
    beqz a0, .l232_5
    lui a0, %hi(.l232_6)
    fld fa2, %lo(.l232_6)(a0)
    lui a0, %hi(.l232_7)
    fld fa5, %lo(.l232_7)(a0)
    j .l232_8
.l232_1:
    fadd.d fa4, fa5, fa2
    j .l232_0
.l232_5:
    lui a0, %hi(.l232_9)
    fld fa5, %lo(.l232_9)(a0)
    flt.d a0, fa4, fa5
    fli.d fa5, 1.0
    beqz a0, .l232_10
    lui a0, %hi(.l232_7)
    fld fa2, %lo(.l232_7)(a0)
    lui a0, %hi(.l232_6)
    fld fa5, %lo(.l232_6)(a0)
.l232_8:
    fmul.d fa3, fa3, fa2
    fmul.d fa4, fa4, fa2
.l232_10:
    lui a0, %hi(.l232_11)
    fld fa2, %lo(.l232_11)(a0)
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
    bnez a0, .l232_12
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
.l232_12:
    fmul.d fa4, fa5, fa4
.l232_0:
    fmv.x.w a0, fa4
    fmvh.x.d a1, fa4
    ret
    .section .rodata
    .balign 8
.l232_3:
    .quad 0x3c30000000000000
.l232_4:
    .quad 0x5f30000000000000
.l232_6:
    .quad 0x1a70000000000000
.l232_7:
    .quad 0x6570000000000000
.l232_9:
    .quad 0x26f0000000000000
.l232_11:
    .quad 0x41a0000002000000
    .balign 4

hypotf:
    fcvt.d.s fa5, fa0
    fabs.d fa4, fa5
    fli.d fa3, inf
    feq.d a0, fa4, fa3
    fli.s fa0, inf
    beqz a0, .l233_0
.l233_1:
    ret
.l233_0:
    fcvt.d.s fa4, fa1
    fabs.d fa2, fa4
    feq.d a0, fa2, fa3
    bnez a0, .l233_1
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
    bnez a0, .l234_0
    fmv.w.x fa3, a1
    fcvt.d.s fa3, fa3
    fabs.d fa1, fa3
    feq.d a0, fa1, fa2
    bnez a0, .l234_0
    fmul.d fa5, fa4, fa4
    fmul.d fa4, fa3, fa3
    fadd.d fa5, fa5, fa4
    fsqrt.d fa5, fa5
    fcvt.s.d fa5, fa5
.l234_0:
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
    beqz a0, .l235_0
    fabs.d fa5, fs0
    fli.d fa4, inf
    feq.d a0, fa5, fa4
    fli.d fa0, nan
    bnez a0, .l235_1
    fcvt.d.w fa4, zero
    feq.d a0, fa1, fa4
    bnez a0, .l235_1
    fabs.d fa4, fa1
    fli.d fa3, inf
    flt.d a0, fa4, fa3
    beqz a0, .l235_2
    fmvh.x.d a3, fa5
    fmvh.x.d a4, fa4
    fmv.x.w a2, fa4
    beq a4, a3, .l235_3
    sltu a0, a3, a4
    beqz a0, .l235_4
    j .l235_2
.l235_3:
    fmv.x.w a0, fa5
    sltu a0, a0, a2
    bnez a0, .l235_2
.l235_4:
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
    beq t2, a5, .l235_5
    srli t1, t2, 20
    snez t1, t1
.l235_5:
    seqz s0, a7
    add a3, a3, t0
    bnez t1, .l235_6
    lui t0, 256
    addi t0, t0, -1
.l235_7:
    srli t1, a0, 31
    slli a1, a1, 1
    or a1, a1, t1
    slli a0, a0, 1
    seqz t1, a0
    sub t1, a1, t1
    beq t1, t0, .l235_8
    sltu t1, t1, t0
    j .l235_9
.l235_8:
    snez t1, a0
.l235_9:
    addi a3, a3, -1
    bnez t1, .l235_7
.l235_6:
    and a5, a4, a5
    add s0, a7, s0
    beqz a7, .l235_10
    or a4, a5, a6
    j .l235_11
.l235_10:
    srli a4, a2, 31
    slli a6, a5, 1
    or a4, a6, a4
    slli a2, a2, 1
    srli a6, a5, 19
    addi s0, s0, -1
    mv a5, a4
    beqz a6, .l235_10
.l235_11:
    bge a3, s0, .l235_12
.l235_2:
    fmv.d fa0, fs0
    j .l235_1
.l235_12:
    beq a1, a4, .l235_13
    sltu a5, a1, a4
    j .l235_14
.l235_13:
    sltu a5, a0, a2
.l235_14:
    addi a5, a5, -1
    and a6, a5, a4
    and a5, a5, a2
    sltu a7, a0, a5
    sub a1, a1, a6
    sub a1, a1, a7
    sub a0, a0, a5
    beq s0, a3, .l235_15
    sub a3, s0, a3
.l235_16:
    srli a5, a0, 31
    slli a1, a1, 1
    or a1, a1, a5
    slli a0, a0, 1
    beq a1, a4, .l235_17
    sltu a5, a1, a4
    j .l235_18
.l235_17:
    sltu a5, a0, a2
.l235_18:
    addi a5, a5, -1
    and a6, a5, a4
    and a5, a5, a2
    sltu a7, a0, a5
    sub a1, a1, a6
    sub a1, a1, a7
    addi a3, a3, 1
    sub a0, a0, a5
    bnez a3, .l235_16
.l235_15:
    call __floatundidf
    addi a0, s0, -1075
    call scalbn
    fli.d fa5, 1.0
    fsgnj.d fa5, fa5, fs0
    fmul.d fa0, fa5, fa0
.l235_1:
    lw ra, 12(sp)
    lw s0, 8(sp)
    fld fs0, 0(sp)
    addi sp, sp, 16
    ret
.l235_0:
    fadd.d fa0, fs0, fa1
    j .l235_1

fmod.ilp32:
    fmvp.d.x fa1, a0, a1
    fmvp.d.x fa3, a2, a3
    feq.d a0, fa3, fa3
    feq.d a1, fa1, fa1
    and a0, a1, a0
    beqz a0, .l236_0
    fabs.d fa4, fa1
    fli.d fa5, inf
    feq.d a0, fa4, fa5
    fli.d fa5, nan
    bnez a0, .l236_1
    fcvt.d.w fa2, zero
    feq.d a0, fa3, fa2
    bnez a0, .l236_1
    fabs.d fa5, fa3
    fli.d fa3, inf
    flt.d a0, fa5, fa3
    beqz a0, .l236_2
    fmvh.x.d a3, fa4
    fmvh.x.d a4, fa5
    fmv.x.w a2, fa5
    beq a4, a3, .l236_3
    sltu a0, a3, a4
    bnez a0, .l236_2
.l236_4:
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
    beq t2, a5, .l236_5
    srli t1, t2, 20
    snez t1, t1
.l236_5:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    seqz s0, a7
    add a3, a3, t0
    bnez t1, .l236_6
    lui t0, 256
    addi t0, t0, -1
.l236_7:
    srli t1, a0, 31
    slli a1, a1, 1
    or a1, a1, t1
    slli a0, a0, 1
    seqz t1, a0
    sub t1, a1, t1
    beq t1, t0, .l236_8
    sltu t1, t1, t0
    j .l236_9
.l236_8:
    snez t1, a0
.l236_9:
    addi a3, a3, -1
    bnez t1, .l236_7
.l236_6:
    and a5, a4, a5
    add s0, a7, s0
    beqz a7, .l236_10
    or a4, a5, a6
    j .l236_11
.l236_10:
    srli a4, a2, 31
    slli a6, a5, 1
    or a4, a6, a4
    slli a2, a2, 1
    srli a6, a5, 19
    addi s0, s0, -1
    mv a5, a4
    beqz a6, .l236_10
.l236_11:
    bge a3, s0, .l236_12
    fmv.d fa5, fa1
    j .l236_13
.l236_3:
    fmv.x.w a0, fa4
    sltu a0, a0, a2
    beqz a0, .l236_4
.l236_2:
    fmv.d fa5, fa1
    j .l236_1
.l236_12:
    beq a1, a4, .l236_14
    sltu a5, a1, a4
    j .l236_15
.l236_14:
    sltu a5, a0, a2
.l236_15:
    addi a5, a5, -1
    and a6, a5, a4
    and a5, a5, a2
    sltu a7, a0, a5
    sub a1, a1, a6
    sub a1, a1, a7
    sub a0, a0, a5
    fsd fa1, 0(sp)
    beq s0, a3, .l236_16
    sub a3, s0, a3
.l236_17:
    srli a5, a0, 31
    slli a1, a1, 1
    or a1, a1, a5
    slli a0, a0, 1
    beq a1, a4, .l236_18
    sltu a5, a1, a4
    j .l236_19
.l236_18:
    sltu a5, a0, a2
.l236_19:
    addi a5, a5, -1
    and a6, a5, a4
    and a5, a5, a2
    sltu a7, a0, a5
    sub a1, a1, a6
    sub a1, a1, a7
    addi a3, a3, 1
    sub a0, a0, a5
    bnez a3, .l236_17
.l236_16:
    call __floatundidf
    addi a2, s0, -1075
    call scalbn
    fmvp.d.x fa5, a0, a1
    fli.d fa4, 1.0
    fld fa3, 0(sp)
    fsgnj.d fa4, fa4, fa3
    fmul.d fa5, fa4, fa5
.l236_13:
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
.l236_1:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
.l236_0:
    fadd.d fa5, fa1, fa3
    j .l236_1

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
    beqz a0, .l237_0
    li a0, 0
    fabs.d fa5, fs1
    fli.d fa4, inf
    feq.d a1, fa5, fa4
    fli.d fa0, nan
    bnez a1, .l237_1
    fcvt.d.w fa4, zero
    feq.d a1, fs0, fa4
    bnez a1, .l237_1
    fabs.d fa4, fs0
    fli.d fa3, inf
    flt.d a0, fa4, fa3
    beqz a0, .l237_2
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
    beq t1, a1, .l237_3
    srli t0, t1, 20
    snez t0, t0
.l237_3:
    seqz s2, a7
    add a4, a4, a2
    bnez t0, .l237_4
    lui a2, 256
    addi a2, a2, -1
.l237_5:
    srli t0, a5, 31
    slli a6, a6, 1
    or a6, a6, t0
    slli a5, a5, 1
    seqz t0, a5
    sub t0, a6, t0
    beq t0, a2, .l237_6
    sltu t0, t0, a2
    j .l237_7
.l237_6:
    snez t0, a5
.l237_7:
    addi a4, a4, -1
    bnez t0, .l237_5
.l237_4:
    fmv.x.w a2, fa4
    and a0, a0, a1
    add s2, a7, s2
    beqz a7, .l237_8
    or a3, a0, a3
    j .l237_9
.l237_8:
    srli a1, a2, 31
    slli a3, a0, 1
    or a3, a3, a1
    slli a2, a2, 1
    srli a1, a0, 19
    addi s2, s2, -1
    mv a0, a3
    beqz a1, .l237_8
.l237_9:
    bge a4, s2, .l237_10
    fadd.d fa3, fa5, fa5
    flt.d a1, fa4, fa3
    li a0, 0
    beqz a1, .l237_2
    addi a4, a4, 1
    blt a4, s2, .l237_2
    fli.d fa3, 1.0
    fsgnj.d fa3, fa3, fs1
    fsub.d fa5, fa5, fa4
    fmul.d fa0, fa3, fa5
    li a0, 1
    j .l237_1
.l237_2:
    fmv.d fa0, fs1
    j .l237_1
.l237_10:
    beq a6, a3, .l237_11
    sltu a0, a6, a3
    j .l237_12
.l237_11:
    sltu a0, a5, a2
.l237_12:
    xori a7, a0, 1
    neg a0, a7
    and a1, a0, a3
    and a0, a0, a2
    sltu t0, a5, a0
    sub a1, a6, a1
    sub a1, a1, t0
    sub a0, a5, a0
    bne s2, a4, .l237_13
    mv a5, a7
    j .l237_14
.l237_13:
    beq a6, a3, .l237_15
    sltu a5, a6, a3
    j .l237_16
.l237_15:
    sltu a5, a5, a2
.l237_16:
    li a6, 0
    xori a5, a5, 1
    sub a4, s2, a4
.l237_17:
    srli a7, a0, 31
    slli a1, a1, 1
    or a1, a1, a7
    slli a0, a0, 1
    beq a1, a3, .l237_18
    sltu a7, a1, a3
    j .l237_19
.l237_18:
    sltu a7, a0, a2
.l237_19:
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
    bnez a4, .l237_17
.l237_14:
    srli a4, a0, 31
    slli a6, a1, 1
    or a4, a6, a4
    slli t0, a0, 1
    beq a4, a3, .l237_20
    sltu a6, a3, a4
    j .l237_21
.l237_20:
    sltu a6, a2, t0
.l237_21:
    xor t0, t0, a2
    xor a4, a4, a3
    or a4, t0, a4
    seqz a4, a4
    and a4, a4, a7
    or s3, a6, a4
    beqz s3, .l237_22
    sltu a4, a2, a0
    sub a1, a3, a1
    sub a1, a1, a4
    sub a0, a2, a0
.l237_22:
    add s4, a5, s3
    call __floatundidf
    addi a0, s2, -1075
    call scalbn
    fli.d fa5, 1.0
    fsgnj.d fa5, fa5, fs1
    beqz s3, .l237_23
    fneg.d fa0, fa0
.l237_23:
    fmul.d fa0, fa5, fa0
    andi a0, s4, 7
.l237_1:
    srli s1, s1, 31
    fmvh.x.d a1, fs0
    srli a1, a1, 31
    beq s1, a1, .l237_24
    neg a0, a0
.l237_24:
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
.l237_0:
    fadd.d fa0, fs1, fs0
    j .l237_1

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
    beqz a0, .l238_0
    fabs.d fa5, fa1
    fli.d fa4, inf
    feq.d a0, fa5, fa4
    fli.d fa4, nan
    bnez a0, .l238_1
    fcvt.d.w fa3, zero
    feq.d a0, fa2, fa3
    bnez a0, .l238_1
    fabs.d fa4, fa2
    fli.d fa3, inf
    flt.d a0, fa4, fa3
    beqz a0, .l238_2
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
    beq t1, a1, .l238_3
    srli t0, t1, 20
    snez t0, t0
.l238_3:
    seqz s2, a7
    add a4, a4, a2
    bnez t0, .l238_4
    lui a2, 256
    addi a2, a2, -1
.l238_5:
    srli t0, a5, 31
    slli a6, a6, 1
    or a6, a6, t0
    slli a5, a5, 1
    seqz t0, a5
    sub t0, a6, t0
    beq t0, a2, .l238_6
    sltu t0, t0, a2
    j .l238_7
.l238_6:
    snez t0, a5
.l238_7:
    addi a4, a4, -1
    bnez t0, .l238_5
.l238_4:
    fmv.x.w a2, fa4
    and a0, a0, a1
    add s2, a7, s2
    beqz a7, .l238_8
    or a3, a0, a3
    j .l238_9
.l238_8:
    srli a1, a2, 31
    slli a3, a0, 1
    or a3, a3, a1
    slli a2, a2, 1
    srli a1, a0, 19
    addi s2, s2, -1
    mv a0, a3
    beqz a1, .l238_8
.l238_9:
    bge a4, s2, .l238_10
    fadd.d fa3, fa5, fa5
    flt.d a0, fa4, fa3
    li a2, 0
    beqz a0, .l238_11
    addi a4, a4, 1
    blt a4, s2, .l238_11
    fli.d fa3, 1.0
    fsgnj.d fa3, fa3, fa1
    fsub.d fa5, fa5, fa4
    fmul.d fa4, fa3, fa5
    li a2, 1
    j .l238_1
.l238_2:
    li a2, 0
.l238_11:
    fmv.d fa4, fa1
    j .l238_1
.l238_10:
    beq a6, a3, .l238_12
    sltu a0, a6, a3
    j .l238_13
.l238_12:
    sltu a0, a5, a2
.l238_13:
    xori a7, a0, 1
    neg a0, a7
    and a1, a0, a3
    and a0, a0, a2
    sltu t0, a5, a0
    sub a1, a6, a1
    sub a1, a1, t0
    sub a0, a5, a0
    bne s2, a4, .l238_14
    mv a5, a7
    j .l238_15
.l238_14:
    beq a6, a3, .l238_16
    sltu a5, a6, a3
    j .l238_17
.l238_16:
    sltu a5, a5, a2
.l238_17:
    li a6, 0
    xori a5, a5, 1
    sub a4, s2, a4
.l238_18:
    srli a7, a0, 31
    slli a1, a1, 1
    or a1, a1, a7
    slli a0, a0, 1
    beq a1, a3, .l238_19
    sltu a7, a1, a3
    j .l238_20
.l238_19:
    sltu a7, a0, a2
.l238_20:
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
    bnez a4, .l238_18
.l238_15:
    srli a4, a0, 31
    slli a6, a1, 1
    or a4, a6, a4
    slli t0, a0, 1
    beq a4, a3, .l238_21
    sltu a6, a3, a4
    j .l238_22
.l238_21:
    sltu a6, a2, t0
.l238_22:
    xor t0, t0, a2
    xor a4, a4, a3
    or a4, t0, a4
    seqz a4, a4
    and a4, a4, a7
    or s3, a6, a4
    fsd fa2, 16(sp)
    fsd fa1, 8(sp)
    beqz s3, .l238_23
    sltu a4, a2, a0
    sub a1, a3, a1
    sub a1, a1, a4
    sub a0, a2, a0
.l238_23:
    add s4, a5, s3
    call __floatundidf
    addi a2, s2, -1075
    call scalbn
    fmvp.d.x fa5, a0, a1
    fli.d fa4, 1.0
    fld fa3, 8(sp)
    fsgnj.d fa4, fa4, fa3
    beqz s3, .l238_24
    fneg.d fa5, fa5
.l238_24:
    fld fa2, 16(sp)
    fmul.d fa4, fa4, fa5
    andi a2, s4, 7
.l238_1:
    srli s1, s1, 31
    fmvh.x.d a0, fa2
    srli a0, a0, 31
    beq s1, a0, .l238_25
    neg a2, a2
.l238_25:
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
.l238_0:
    fadd.d fa4, fa1, fa2
    j .l238_1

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
    beqz a1, .l243_0
.l243_1:
    ret
.l243_0:
    fabs.d fa5, fa0
    fli.d fa4, inf
    flt.d a1, fa5, fa4
    beqz a1, .l243_1
    fli.d fa4, min
    flt.d a1, fa5, fa4
    bnez a1, .l243_2
    li a1, -1022
    j .l243_3
.l243_2:
    lui a1, %hi(.l243_4)
    fld fa5, %lo(.l243_4)(a1)
    fmul.d fa0, fa0, fa5
    li a1, -1076
.l243_3:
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
.l243_4:
    .quad 0x4350000000000000
    .balign 4

frexp.ilp32:
    fmvp.d.x fa5, a0, a1
    fcvt.d.w fa4, zero
    feq.d a0, fa5, fa4
    sw zero, 0(a2)
    bnez a0, .l244_0
    fabs.d fa4, fa5
    fli.d fa3, inf
    flt.d a0, fa4, fa3
    beqz a0, .l244_0
    fli.d fa3, min
    flt.d a0, fa4, fa3
    bnez a0, .l244_1
    li a0, -1022
    j .l244_2
.l244_1:
    lui a0, %hi(.l244_3)
    fld fa4, %lo(.l244_3)(a0)
    fmul.d fa5, fa5, fa4
    li a0, -1076
.l244_2:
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
.l244_0:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
    .section .rodata
    .balign 8
.l244_3:
    .quad 0x4350000000000000
    .balign 4

frexpf:
    fmv.w.x fa5, zero
    feq.s a1, fa0, fa5
    sw zero, 0(a0)
    beqz a1, .l245_0
.l245_1:
    ret
.l245_0:
    fcvt.d.s fa5, fa0
    fabs.d fa4, fa5
    fli.d fa3, inf
    flt.d a1, fa4, fa3
    beqz a1, .l245_1
    fli.d fa3, min
    flt.d a1, fa4, fa3
    bnez a1, .l245_2
    li a1, -1022
    j .l245_3
.l245_2:
    lui a1, %hi(.l245_4)
    fld fa4, %lo(.l245_4)(a1)
    fmul.d fa5, fa5, fa4
    li a1, -1076
.l245_3:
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
.l245_4:
    .quad 0x4350000000000000
    .balign 4

frexpf.ilp32:
    fmv.w.x fa4, a0
    fmv.w.x fa5, zero
    feq.s a0, fa4, fa5
    sw zero, 0(a1)
    bnez a0, .l246_0
    fcvt.d.s fa5, fa4
    fabs.d fa3, fa5
    fli.d fa2, inf
    flt.d a0, fa3, fa2
    beqz a0, .l246_0
    fli.d fa4, min
    flt.d a0, fa3, fa4
    bnez a0, .l246_1
    li a0, -1022
    j .l246_2
.l246_1:
    lui a0, %hi(.l246_3)
    fld fa4, %lo(.l246_3)(a0)
    fmul.d fa5, fa5, fa4
    li a0, -1076
.l246_2:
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
.l246_0:
    fmv.x.w a0, fa4
    ret
    .section .rodata
    .balign 8
.l246_3:
    .quad 0x4350000000000000
    .balign 4

ilogb:
    fcvt.d.w fa5, zero
    feq.d a1, fa0, fa5
    lui a0, 524288
    beqz a1, .l247_0
    addi a0, a0, 1
    ret
.l247_0:
    fabs.d fa5, fa0
    fli.d fa4, inf
    flt.d a1, fa5, fa4
    beqz a1, .l247_1
    fli.d fa4, min
    flt.d a0, fa5, fa4
    beqz a0, .l247_2
    lui a1, %hi(.l247_3)
    fld fa5, %lo(.l247_3)(a1)
    fmul.d fa0, fa0, fa5
.l247_2:
    fmvh.x.d a1, fa0
    slli a1, a1, 1
    srli a1, a1, 21
    li a2, -1077
    bnez a0, .l247_4
    li a2, -1023
.l247_4:
    add a0, a2, a1
    ret
.l247_1:
    addi a0, a0, -1
    ret
    .section .rodata
    .balign 8
.l247_3:
    .quad 0x4350000000000000
    .balign 4

ilogb.ilp32:
    fmvp.d.x fa5, a0, a1
    fcvt.d.w fa4, zero
    feq.d a1, fa5, fa4
    lui a0, 524288
    beqz a1, .l248_0
    addi a0, a0, 1
    ret
.l248_0:
    fabs.d fa4, fa5
    fli.d fa3, inf
    flt.d a1, fa4, fa3
    beqz a1, .l248_1
    fli.d fa3, min
    flt.d a0, fa4, fa3
    beqz a0, .l248_2
    lui a1, %hi(.l248_3)
    fld fa4, %lo(.l248_3)(a1)
    fmul.d fa5, fa5, fa4
.l248_2:
    fmvh.x.d a1, fa5
    slli a1, a1, 1
    srli a1, a1, 21
    li a2, -1077
    bnez a0, .l248_4
    li a2, -1023
.l248_4:
    add a0, a2, a1
    ret
.l248_1:
    addi a0, a0, -1
    ret
    .section .rodata
    .balign 8
.l248_3:
    .quad 0x4350000000000000
    .balign 4

ilogbf:
    fmv.w.x fa5, zero
    feq.s a1, fa0, fa5
    lui a0, 524288
    beqz a1, .l249_0
    addi a0, a0, 1
    ret
.l249_0:
    fcvt.d.s fa5, fa0
    fabs.d fa4, fa5
    fli.d fa3, inf
    flt.d a1, fa4, fa3
    beqz a1, .l249_1
    fli.d fa3, min
    flt.d a0, fa4, fa3
    beqz a0, .l249_2
    lui a1, %hi(.l249_3)
    fld fa4, %lo(.l249_3)(a1)
    fmul.d fa5, fa5, fa4
.l249_2:
    fmvh.x.d a1, fa5
    slli a1, a1, 1
    srli a1, a1, 21
    li a2, -1077
    bnez a0, .l249_4
    li a2, -1023
.l249_4:
    add a0, a1, a2
    ret
.l249_1:
    addi a0, a0, -1
    ret
    .section .rodata
    .balign 8
.l249_3:
    .quad 0x4350000000000000
    .balign 4

ilogbf.ilp32:
    fmv.w.x fa5, a0
    fmv.w.x fa4, zero
    feq.s a1, fa5, fa4
    lui a0, 524288
    beqz a1, .l250_0
    addi a0, a0, 1
    ret
.l250_0:
    fcvt.d.s fa5, fa5
    fabs.d fa4, fa5
    fli.d fa3, inf
    flt.d a1, fa4, fa3
    beqz a1, .l250_1
    fli.d fa3, min
    flt.d a0, fa4, fa3
    beqz a0, .l250_2
    lui a1, %hi(.l250_3)
    fld fa4, %lo(.l250_3)(a1)
    fmul.d fa5, fa5, fa4
.l250_2:
    fmvh.x.d a1, fa5
    slli a1, a1, 1
    srli a1, a1, 21
    li a2, -1077
    bnez a0, .l250_4
    li a2, -1023
.l250_4:
    add a0, a1, a2
    ret
.l250_1:
    addi a0, a0, -1
    ret
    .section .rodata
    .balign 8
.l250_3:
    .quad 0x4350000000000000
    .balign 4

logb:
    fcvt.d.w fa5, zero
    feq.d a0, fa0, fa5
    fli.d fa4, inf
    beqz a0, .l251_0
    fneg.d fa0, fa4
    ret
.l251_0:
    fabs.d fa5, fa0
    flt.d a0, fa5, fa4
    beqz a0, .l251_1
    fli.d fa4, min
    flt.d a0, fa5, fa4
    beqz a0, .l251_2
    lui a1, %hi(.l251_3)
    fld fa5, %lo(.l251_3)(a1)
    fmul.d fa0, fa0, fa5
.l251_2:
    fmvh.x.d a1, fa0
    slli a1, a1, 1
    srli a1, a1, 21
    li a2, -1077
    bnez a0, .l251_4
    li a2, -1023
.l251_4:
    add a1, a1, a2
    fcvt.d.w fa0, a1
    ret
.l251_1:
    fmul.d fa0, fa0, fa0
    ret
    .section .rodata
    .balign 8
.l251_3:
    .quad 0x4350000000000000
    .balign 4

logb.ilp32:
    fmvp.d.x fa5, a0, a1
    fcvt.d.w fa4, zero
    feq.d a0, fa5, fa4
    fli.d fa3, inf
    beqz a0, .l252_0
    fneg.d fa5, fa3
    j .l252_1
.l252_0:
    fabs.d fa4, fa5
    flt.d a0, fa4, fa3
    beqz a0, .l252_2
    fli.d fa3, min
    flt.d a0, fa4, fa3
    beqz a0, .l252_3
    lui a1, %hi(.l252_4)
    fld fa4, %lo(.l252_4)(a1)
    fmul.d fa5, fa5, fa4
.l252_3:
    fmvh.x.d a1, fa5
    slli a1, a1, 1
    srli a1, a1, 21
    li a2, -1077
    bnez a0, .l252_5
    li a2, -1023
.l252_5:
    add a1, a1, a2
    fcvt.d.w fa5, a1
    j .l252_1
.l252_2:
    fmul.d fa5, fa5, fa5
.l252_1:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
    .section .rodata
    .balign 8
.l252_4:
    .quad 0x4350000000000000
    .balign 4

logbf:
    fmv.w.x fa5, zero
    feq.s a0, fa0, fa5
    fli.d fa4, inf
    beqz a0, .l253_0
    fneg.d fa5, fa4
    j .l253_1
.l253_0:
    fcvt.d.s fa5, fa0
    fabs.d fa3, fa5
    flt.d a0, fa3, fa4
    beqz a0, .l253_2
    fli.d fa4, min
    flt.d a0, fa3, fa4
    beqz a0, .l253_3
    lui a1, %hi(.l253_4)
    fld fa4, %lo(.l253_4)(a1)
    fmul.d fa5, fa5, fa4
.l253_3:
    fmvh.x.d a1, fa5
    slli a1, a1, 1
    srli a1, a1, 21
    li a2, -1077
    bnez a0, .l253_5
    li a2, -1023
.l253_5:
    add a1, a1, a2
    fcvt.d.w fa5, a1
    j .l253_1
.l253_2:
    fmul.d fa5, fa5, fa5
.l253_1:
    fcvt.s.d fa0, fa5
    ret
    .section .rodata
    .balign 8
.l253_4:
    .quad 0x4350000000000000
    .balign 4

logbf.ilp32:
    fmv.w.x fa5, a0
    fmv.w.x fa4, zero
    feq.s a0, fa5, fa4
    fli.d fa4, inf
    beqz a0, .l254_0
    fneg.d fa5, fa4
    j .l254_1
.l254_0:
    fcvt.d.s fa5, fa5
    fabs.d fa3, fa5
    flt.d a0, fa3, fa4
    beqz a0, .l254_2
    fli.d fa4, min
    flt.d a0, fa3, fa4
    beqz a0, .l254_3
    lui a1, %hi(.l254_4)
    fld fa4, %lo(.l254_4)(a1)
    fmul.d fa5, fa5, fa4
.l254_3:
    fmvh.x.d a1, fa5
    slli a1, a1, 1
    srli a1, a1, 21
    li a2, -1077
    bnez a0, .l254_5
    li a2, -1023
.l254_5:
    add a1, a1, a2
    fcvt.d.w fa5, a1
    j .l254_1
.l254_2:
    fmul.d fa5, fa5, fa5
.l254_1:
    fcvt.s.d fa5, fa5
    fmv.x.w a0, fa5
    ret
    .section .rodata
    .balign 8
.l254_4:
    .quad 0x4350000000000000
    .balign 4

modf:
    lui a1, %hi(.l255_0)
    fld fa4, %lo(.l255_0)(a1)
    fabs.d fa5, fa0
    flt.d a1, fa5, fa4
    bnez a1, .l255_1
    fmv.d fa4, fa0
    j .l255_2
.l255_1:
    fround.d fa4, fa0, rtz
.l255_2:
    feq.d a1, fa0, fa0
    fsd fa4, 0(a0)
    beqz a1, .l255_3
    fli.d fa3, inf
    feq.d a0, fa5, fa3
    beqz a0, .l255_4
    fcvt.d.w fa5, zero
    fsgnj.d fa0, fa5, fa0
    ret
.l255_4:
    fsub.d fa5, fa0, fa4
    fsgnj.d fa0, fa5, fa0
.l255_3:
    ret
    .section .rodata
    .balign 8
.l255_0:
    .quad 0x4330000000000000
    .balign 4

modf.ilp32:
    lui a3, %hi(.l256_0)
    fld fa3, %lo(.l256_0)(a3)
    fmvp.d.x fa5, a0, a1
    fabs.d fa4, fa5
    flt.d a0, fa4, fa3
    bnez a0, .l256_1
    fmv.d fa3, fa5
    j .l256_2
.l256_1:
    fround.d fa3, fa5, rtz
.l256_2:
    feq.d a0, fa5, fa5
    fsd fa3, 0(a2)
    beqz a0, .l256_3
    fli.d fa2, inf
    feq.d a0, fa4, fa2
    beqz a0, .l256_4
    fcvt.d.w fa4, zero
    j .l256_5
.l256_4:
    fsub.d fa4, fa5, fa3
.l256_5:
    fsgnj.d fa5, fa4, fa5
.l256_3:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
    .section .rodata
    .balign 8
.l256_0:
    .quad 0x4330000000000000
    .balign 4

modff:
    lui a1, %hi(.l257_0)
    fld fa4, %lo(.l257_0)(a1)
    fcvt.d.s fa5, fa0
    fabs.d fa3, fa5
    flt.d a1, fa3, fa4
    bnez a1, .l257_1
    fmv.d fa4, fa5
    j .l257_2
.l257_1:
    fround.d fa4, fa5, rtz
.l257_2:
    feq.s a1, fa0, fa0
    beqz a1, .l257_3
    fli.d fa2, inf
    feq.d a1, fa3, fa2
    beqz a1, .l257_4
    fcvt.d.w fa3, zero
    j .l257_5
.l257_4:
    fsub.d fa3, fa5, fa4
.l257_5:
    fsgnj.d fa5, fa3, fa5
.l257_3:
    fcvt.s.d fa0, fa5
    fcvt.s.d fa5, fa4
    fsw fa5, 0(a0)
    ret
    .section .rodata
    .balign 8
.l257_0:
    .quad 0x4330000000000000
    .balign 4

modff.ilp32:
    lui a2, %hi(.l258_0)
    fld fa4, %lo(.l258_0)(a2)
    fmv.w.x fa2, a0
    fcvt.d.s fa5, fa2
    fabs.d fa3, fa5
    flt.d a0, fa3, fa4
    bnez a0, .l258_1
    fmv.d fa4, fa5
    j .l258_2
.l258_1:
    fround.d fa4, fa5, rtz
.l258_2:
    feq.s a0, fa2, fa2
    beqz a0, .l258_3
    fli.d fa2, inf
    feq.d a0, fa3, fa2
    beqz a0, .l258_4
    fcvt.d.w fa3, zero
    j .l258_5
.l258_4:
    fsub.d fa3, fa5, fa4
.l258_5:
    fsgnj.d fa5, fa3, fa5
.l258_3:
    fcvt.s.d fa5, fa5
    fcvt.s.d fa4, fa4
    fmv.x.w a0, fa5
    fsw fa4, 0(a1)
    ret
    .section .rodata
    .balign 8
.l258_0:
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
    beqz a0, .l263_0
    flt.d a0, fa1, fa5
    beqz a0, .l263_1
    fsub.d fa0, fa5, fa1
.l263_1:
    ret
.l263_0:
    fadd.d fa0, fa5, fa1
    ret

fdim.ilp32:
    fmvp.d.x fa4, a0, a1
    fmvp.d.x fa3, a2, a3
    feq.d a0, fa3, fa3
    feq.d a1, fa4, fa4
    and a0, a1, a0
    fcvt.d.w fa5, zero
    beqz a0, .l264_0
    flt.d a0, fa3, fa4
    beqz a0, .l264_1
    fsub.d fa5, fa4, fa3
    j .l264_1
.l264_0:
    fadd.d fa5, fa4, fa3
.l264_1:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret

fdimf:
    feq.s a0, fa1, fa1
    feq.s a1, fa0, fa0
    and a0, a1, a0
    beqz a0, .l265_0
    flt.s a0, fa1, fa0
    bnez a0, .l265_1
    fmv.w.x fa0, zero
    ret
.l265_0:
    fadd.s fa0, fa0, fa1
    ret
.l265_1:
    fsub.s fa0, fa0, fa1
    ret

fdimf.ilp32:
    fmv.w.x fa5, a0
    fmv.w.x fa4, a1
    feq.s a0, fa4, fa4
    feq.s a1, fa5, fa5
    and a0, a1, a0
    beqz a0, .l266_0
    flt.s a0, fa4, fa5
    bnez a0, .l266_1
    fmv.w.x fa5, zero
    j .l266_2
.l266_0:
    fadd.s fa5, fa5, fa4
    j .l266_2
.l266_1:
    fsub.s fa5, fa5, fa4
.l266_2:
    fmv.x.w a0, fa5
    ret

nextafter:
    feq.d a0, fa1, fa1
    feq.d a1, fa0, fa0
    and a0, a1, a0
    beqz a0, .l267_0
    feq.d a0, fa0, fa1
    beqz a0, .l267_1
.l267_2:
    fmv.d fa0, fa1
    ret
.l267_1:
    fcvt.d.w fa5, zero
    feq.d a0, fa0, fa5
    beqz a0, .l267_3
    lui a0, %hi(.l267_4)
    fld fa5, %lo(.l267_4)(a0)
    fsgnj.d fa0, fa5, fa1
    ret
.l267_3:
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
    j .l267_2
.l267_0:
    fadd.d fa1, fa0, fa1
    j .l267_2
    .section .rodata
    .balign 8
.l267_4:
    .quad 0x0000000000000001
    .balign 4

nextafter.ilp32:
    fmvp.d.x fa4, a0, a1
    fmvp.d.x fa5, a2, a3
    feq.d a0, fa5, fa5
    feq.d a1, fa4, fa4
    and a0, a1, a0
    beqz a0, .l268_0
    feq.d a0, fa4, fa5
    bnez a0, .l268_1
    fcvt.d.w fa3, zero
    feq.d a0, fa4, fa3
    beqz a0, .l268_2
    lui a0, %hi(.l268_3)
    fld fa4, %lo(.l268_3)(a0)
    fsgnj.d fa5, fa4, fa5
    j .l268_1
.l268_2:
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
.l268_1:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
.l268_0:
    fadd.d fa5, fa4, fa5
    j .l268_1
    .section .rodata
    .balign 8
.l268_3:
    .quad 0x0000000000000001
    .balign 4

nextafterf:
    feq.s a0, fa1, fa1
    feq.s a1, fa0, fa0
    and a0, a1, a0
    beqz a0, .l269_0
    feq.s a0, fa0, fa1
    beqz a0, .l269_1
.l269_2:
    fmv.s fa0, fa1
    ret
.l269_1:
    fmv.w.x fa5, zero
    feq.s a0, fa0, fa5
    beqz a0, .l269_3
    li a0, 1
    fmv.w.x fa5, a0
    fsgnj.s fa0, fa5, fa1
    ret
.l269_3:
    fmv.x.w a0, fa0
    flt.s a1, fa0, fa1
    flt.s a2, fa5, fa0
    xor a1, a2, a1
    neg a1, a1
    ori a1, a1, 1
    add a0, a1, a0
    fmv.w.x fa1, a0
    j .l269_2
.l269_0:
    fadd.s fa1, fa0, fa1
    j .l269_2

nextafterf.ilp32:
    fmv.w.x fa4, a0
    fmv.w.x fa5, a1
    feq.s a0, fa5, fa5
    feq.s a1, fa4, fa4
    and a0, a1, a0
    beqz a0, .l270_0
    feq.s a0, fa4, fa5
    beqz a0, .l270_1
.l270_2:
    fmv.x.w a0, fa5
    ret
.l270_1:
    fmv.w.x fa3, zero
    feq.s a0, fa4, fa3
    beqz a0, .l270_3
    fmv.x.w a0, fa5
    lui a1, 524288
    and a0, a0, a1
    addi a0, a0, 1
    ret
.l270_3:
    fmv.x.w a0, fa4
    flt.s a1, fa4, fa5
    flt.s a2, fa3, fa4
    xor a1, a2, a1
    neg a1, a1
    ori a1, a1, 1
    add a0, a1, a0
    fmv.w.x fa5, a0
    j .l270_2
.l270_0:
    fadd.s fa5, fa4, fa5
    j .l270_2

round:
    lui a0, %hi(.l271_0)
    fld fa5, %lo(.l271_0)(a0)
    fabs.d fa4, fa0
    flt.d a0, fa4, fa5
    beqz a0, .l271_1
    fround.d fa5, fa0, rtz
    fsub.d fa4, fa0, fa5
    fabs.d fa4, fa4
    fli.d fa3, 0.5
    fle.d a0, fa3, fa4
    fcvt.d.w fa4, zero
    beqz a0, .l271_2
    fli.d fa4, 1.0
    fsgnj.d fa4, fa4, fa0
    j .l271_3
.l271_2:
    fneg.d fa4, fa4
.l271_3:
    fadd.d fa5, fa5, fa4
    fsgnj.d fa0, fa5, fa0
.l271_1:
    ret
    .section .rodata
    .balign 8
.l271_0:
    .quad 0x4330000000000000
    .balign 4

round.ilp32:
    lui a2, %hi(.l272_0)
    fld fa4, %lo(.l272_0)(a2)
    fmvp.d.x fa5, a0, a1
    fabs.d fa3, fa5
    flt.d a0, fa3, fa4
    beqz a0, .l272_1
    fround.d fa4, fa5, rtz
    fsub.d fa3, fa5, fa4
    fabs.d fa3, fa3
    fli.d fa2, 0.5
    fle.d a0, fa2, fa3
    fcvt.d.w fa3, zero
    beqz a0, .l272_2
    fli.d fa3, 1.0
    fsgnj.d fa3, fa3, fa5
    j .l272_3
.l272_2:
    fneg.d fa3, fa3
.l272_3:
    fadd.d fa4, fa4, fa3
    fsgnj.d fa5, fa4, fa5
.l272_1:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
    .section .rodata
    .balign 8
.l272_0:
    .quad 0x4330000000000000
    .balign 4

roundf:
    lui a0, %hi(.l273_0)
    fld fa4, %lo(.l273_0)(a0)
    fcvt.d.s fa5, fa0
    fabs.d fa3, fa5
    flt.d a0, fa3, fa4
    beqz a0, .l273_1
    fround.d fa4, fa5, rtz
    fsub.d fa3, fa5, fa4
    fabs.d fa3, fa3
    fli.d fa2, 0.5
    fle.d a0, fa2, fa3
    fcvt.d.w fa3, zero
    beqz a0, .l273_2
    fli.d fa3, 1.0
    fsgnj.d fa3, fa3, fa5
    j .l273_3
.l273_2:
    fneg.d fa3, fa3
.l273_3:
    fadd.d fa4, fa4, fa3
    fcvt.s.d fa4, fa4
    fcvt.s.d fa5, fa5
    fsgnj.s fa0, fa4, fa5
.l273_1:
    ret
    .section .rodata
    .balign 8
.l273_0:
    .quad 0x4330000000000000
    .balign 4

roundf.ilp32:
    lui a1, %hi(.l274_0)
    fld fa3, %lo(.l274_0)(a1)
    fmv.w.x fa4, a0
    fcvt.d.s fa5, fa4
    fabs.d fa2, fa5
    flt.d a0, fa2, fa3
    beqz a0, .l274_1
    fround.d fa4, fa5, rtz
    fsub.d fa3, fa5, fa4
    fabs.d fa3, fa3
    fli.d fa2, 0.5
    fle.d a0, fa2, fa3
    fcvt.d.w fa3, zero
    beqz a0, .l274_2
    fli.d fa3, 1.0
    fsgnj.d fa3, fa3, fa5
    j .l274_3
.l274_2:
    fneg.d fa3, fa3
.l274_3:
    fadd.d fa4, fa4, fa3
    fcvt.s.d fa4, fa4
    fcvt.s.d fa5, fa5
    fsgnj.s fa4, fa4, fa5
.l274_1:
    fmv.x.w a0, fa4
    ret
    .section .rodata
    .balign 8
.l274_0:
    .quad 0x4330000000000000
    .balign 4

roundeven:
    lui a0, %hi(.l275_0)
    fld fa5, %lo(.l275_0)(a0)
    fabs.d fa4, fa0
    flt.d a0, fa4, fa5
    beqz a0, .l275_1
    fround.d fa5, fa0, rtz
    fsub.d fa4, fa0, fa5
    fabs.d fa3, fa4
    fli.d fa4, 0.5
    flt.d a0, fa4, fa3
    bnez a0, .l275_2
    feq.d a0, fa3, fa4
    beqz a0, .l275_3
    fmul.d fa4, fa5, fa4
    fround.d fa3, fa4, rtz
    feq.d a0, fa3, fa4
    bnez a0, .l275_3
.l275_2:
    fli.d fa4, 1.0
    fsgnj.d fa4, fa4, fa0
    fadd.d fa5, fa5, fa4
.l275_3:
    fsgnj.d fa0, fa5, fa0
.l275_1:
    ret
    .section .rodata
    .balign 8
.l275_0:
    .quad 0x4330000000000000
    .balign 4

roundeven.ilp32:
    lui a2, %hi(.l276_0)
    fld fa4, %lo(.l276_0)(a2)
    fmvp.d.x fa5, a0, a1
    fabs.d fa3, fa5
    flt.d a0, fa3, fa4
    beqz a0, .l276_1
    fround.d fa4, fa5, rtz
    fsub.d fa3, fa5, fa4
    fabs.d fa2, fa3
    fli.d fa3, 0.5
    flt.d a0, fa3, fa2
    bnez a0, .l276_2
    feq.d a0, fa2, fa3
    beqz a0, .l276_3
    fmul.d fa3, fa4, fa3
    fround.d fa2, fa3, rtz
    feq.d a0, fa2, fa3
    bnez a0, .l276_3
.l276_2:
    fli.d fa3, 1.0
    fsgnj.d fa3, fa3, fa5
    fadd.d fa4, fa4, fa3
.l276_3:
    fsgnj.d fa5, fa4, fa5
.l276_1:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
    .section .rodata
    .balign 8
.l276_0:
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
    lui a0, %hi(.l290_0)
    fld fa5, %lo(.l290_0)(a0)
    fabs.d fa4, fa0
    flt.d a0, fa4, fa5
    beqz a0, .l290_1
    fround.d fa5, fa0, rtz
    fsub.d fa4, fa0, fa5
    fabs.d fa4, fa4
    fli.d fa3, 0.5
    fle.d a0, fa3, fa4
    fcvt.d.w fa4, zero
    beqz a0, .l290_2
    fli.d fa4, 1.0
    fsgnj.d fa4, fa4, fa0
    j .l290_3
.l290_2:
    fneg.d fa4, fa4
.l290_3:
    fadd.d fa5, fa5, fa4
    fsgnj.d fa0, fa5, fa0
.l290_1:
    fcvt.w.d a0, fa0, rtz
    ret
    .section .rodata
    .balign 8
.l290_0:
    .quad 0x4330000000000000
    .balign 4

lround.ilp32:
    lui a2, %hi(.l291_0)
    fld fa4, %lo(.l291_0)(a2)
    fmvp.d.x fa5, a0, a1
    fabs.d fa3, fa5
    flt.d a0, fa3, fa4
    beqz a0, .l291_1
    fround.d fa4, fa5, rtz
    fsub.d fa3, fa5, fa4
    fabs.d fa3, fa3
    fli.d fa2, 0.5
    fle.d a0, fa2, fa3
    fcvt.d.w fa3, zero
    beqz a0, .l291_2
    fli.d fa3, 1.0
    fsgnj.d fa3, fa3, fa5
    j .l291_3
.l291_2:
    fneg.d fa3, fa3
.l291_3:
    fadd.d fa4, fa4, fa3
    fsgnj.d fa5, fa4, fa5
.l291_1:
    fcvt.w.d a0, fa5, rtz
    ret
    .section .rodata
    .balign 8
.l291_0:
    .quad 0x4330000000000000
    .balign 4

lroundf:
    lui a0, %hi(.l292_0)
    fld fa4, %lo(.l292_0)(a0)
    fcvt.d.s fa5, fa0
    fabs.d fa3, fa5
    flt.d a0, fa3, fa4
    beqz a0, .l292_1
    fround.d fa4, fa5, rtz
    fsub.d fa3, fa5, fa4
    fabs.d fa3, fa3
    fli.d fa2, 0.5
    fle.d a0, fa2, fa3
    fcvt.d.w fa3, zero
    beqz a0, .l292_2
    fli.d fa3, 1.0
    fsgnj.d fa3, fa3, fa5
    j .l292_3
.l292_2:
    fneg.d fa3, fa3
.l292_3:
    fadd.d fa4, fa4, fa3
    fsgnj.d fa5, fa4, fa5
.l292_1:
    fcvt.w.d a0, fa5, rtz
    ret
    .section .rodata
    .balign 8
.l292_0:
    .quad 0x4330000000000000
    .balign 4

lroundf.ilp32:
    lui a1, %hi(.l293_0)
    fld fa4, %lo(.l293_0)(a1)
    fmv.w.x fa5, a0
    fcvt.d.s fa5, fa5
    fabs.d fa3, fa5
    flt.d a0, fa3, fa4
    beqz a0, .l293_1
    fround.d fa4, fa5, rtz
    fsub.d fa3, fa5, fa4
    fabs.d fa3, fa3
    fli.d fa2, 0.5
    fle.d a0, fa2, fa3
    fcvt.d.w fa3, zero
    beqz a0, .l293_2
    fli.d fa3, 1.0
    fsgnj.d fa3, fa3, fa5
    j .l293_3
.l293_2:
    fneg.d fa3, fa3
.l293_3:
    fadd.d fa4, fa4, fa3
    fsgnj.d fa5, fa4, fa5
.l293_1:
    fcvt.w.d a0, fa5, rtz
    ret
    .section .rodata
    .balign 8
.l293_0:
    .quad 0x4330000000000000
    .balign 4

llround:
    lui a0, %hi(.l294_0)
    fld fa5, %lo(.l294_0)(a0)
    fabs.d fa4, fa0
    flt.d a0, fa4, fa5
    beqz a0, .l294_1
    fround.d fa5, fa0, rtz
    fsub.d fa4, fa0, fa5
    fabs.d fa4, fa4
    fli.d fa3, 0.5
    fle.d a0, fa3, fa4
    fcvt.d.w fa4, zero
    beqz a0, .l294_2
    fli.d fa4, 1.0
    fsgnj.d fa4, fa4, fa0
    j .l294_3
.l294_2:
    fneg.d fa4, fa4
.l294_3:
    fadd.d fa5, fa5, fa4
    fsgnj.d fa0, fa5, fa0
.l294_1:
    addi sp, sp, -16
    sw ra, 12(sp)
    call __fixdfdi
    lw ra, 12(sp)
    addi sp, sp, 16
    ret
    .section .rodata
    .balign 8
.l294_0:
    .quad 0x4330000000000000
    .balign 4

llround.ilp32:
    lui a2, %hi(.l295_0)
    fld fa4, %lo(.l295_0)(a2)
    fmvp.d.x fa5, a0, a1
    fabs.d fa3, fa5
    flt.d a0, fa3, fa4
    beqz a0, .l295_1
    fround.d fa4, fa5, rtz
    fsub.d fa3, fa5, fa4
    fabs.d fa3, fa3
    fli.d fa2, 0.5
    fle.d a0, fa2, fa3
    fcvt.d.w fa3, zero
    beqz a0, .l295_2
    fli.d fa3, 1.0
    fsgnj.d fa3, fa3, fa5
    j .l295_3
.l295_2:
    fneg.d fa3, fa3
.l295_3:
    fadd.d fa4, fa4, fa3
    fsgnj.d fa5, fa4, fa5
.l295_1:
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
.l295_0:
    .quad 0x4330000000000000
    .balign 4

llroundf:
    lui a0, %hi(.l296_0)
    fld fa5, %lo(.l296_0)(a0)
    fcvt.d.s fa0, fa0
    fabs.d fa4, fa0
    flt.d a0, fa4, fa5
    beqz a0, .l296_1
    fround.d fa5, fa0, rtz
    fsub.d fa4, fa0, fa5
    fabs.d fa4, fa4
    fli.d fa3, 0.5
    fle.d a0, fa3, fa4
    fcvt.d.w fa4, zero
    beqz a0, .l296_2
    fli.d fa4, 1.0
    fsgnj.d fa4, fa4, fa0
    j .l296_3
.l296_2:
    fneg.d fa4, fa4
.l296_3:
    fadd.d fa5, fa5, fa4
    fsgnj.d fa0, fa5, fa0
.l296_1:
    addi sp, sp, -16
    sw ra, 12(sp)
    call __fixdfdi
    lw ra, 12(sp)
    addi sp, sp, 16
    ret
    .section .rodata
    .balign 8
.l296_0:
    .quad 0x4330000000000000
    .balign 4

llroundf.ilp32:
    lui a1, %hi(.l297_0)
    fld fa4, %lo(.l297_0)(a1)
    fmv.w.x fa5, a0
    fcvt.d.s fa5, fa5
    fabs.d fa3, fa5
    flt.d a0, fa3, fa4
    beqz a0, .l297_1
    fround.d fa4, fa5, rtz
    fsub.d fa3, fa5, fa4
    fabs.d fa3, fa3
    fli.d fa2, 0.5
    fle.d a0, fa2, fa3
    fcvt.d.w fa3, zero
    beqz a0, .l297_2
    fli.d fa3, 1.0
    fsgnj.d fa3, fa3, fa5
    j .l297_3
.l297_2:
    fneg.d fa3, fa3
.l297_3:
    fadd.d fa4, fa4, fa3
    fsgnj.d fa5, fa4, fa5
.l297_1:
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
.l297_0:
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
    beqz a2, .l305_0
    fmv.d fa0, fa5
.l305_0:
    li a2, 2
    bltu a1, a2, .l305_1
    li a2, 3
.l305_2:
    mv a3, a1
    fmul.d fa5, fa5, fa5
    andi a1, a1, 2
    fli.d fa4, 1.0
    beqz a1, .l305_3
    fmv.d fa4, fa5
.l305_3:
    srli a1, a3, 1
    fmul.d fa0, fa0, fa4
    bltu a2, a3, .l305_2
.l305_1:
    bgez a0, .l305_4
    fli.d fa5, 1.0
    fdiv.d fa0, fa5, fa0
.l305_4:
    ret

__powidf2.ilp32:
    fmvp.d.x fa4, a0, a1
    srai a0, a2, 31
    xor a1, a2, a0
    sub a0, a1, a0
    andi a1, a0, 1
    fli.d fa5, 1.0
    beqz a1, .l306_0
    fmv.d fa5, fa4
.l306_0:
    li a1, 2
    bltu a0, a1, .l306_1
    li a1, 3
.l306_2:
    mv a3, a0
    fmul.d fa4, fa4, fa4
    andi a0, a0, 2
    fli.d fa3, 1.0
    beqz a0, .l306_3
    fmv.d fa3, fa4
.l306_3:
    srli a0, a3, 1
    fmul.d fa5, fa5, fa3
    bltu a1, a3, .l306_2
.l306_1:
    bgez a2, .l306_4
    fli.d fa4, 1.0
    fdiv.d fa5, fa4, fa5
.l306_4:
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
    beqz a2, .l307_0
    fmv.s fa0, fa5
.l307_0:
    li a2, 2
    bltu a1, a2, .l307_1
    li a2, 3
.l307_2:
    mv a3, a1
    fmul.s fa5, fa5, fa5
    andi a1, a1, 2
    fli.s fa4, 1.0
    beqz a1, .l307_3
    fmv.s fa4, fa5
.l307_3:
    srli a1, a3, 1
    fmul.s fa0, fa0, fa4
    bltu a2, a3, .l307_2
.l307_1:
    bgez a0, .l307_4
    fli.s fa5, 1.0
    fdiv.s fa0, fa5, fa0
.l307_4:
    ret

__powisf2.ilp32:
    fmv.w.x fa4, a0
    srai a0, a1, 31
    xor a2, a1, a0
    sub a0, a2, a0
    andi a2, a0, 1
    fli.s fa5, 1.0
    beqz a2, .l308_0
    fmv.s fa5, fa4
.l308_0:
    li a2, 2
    bltu a0, a2, .l308_1
    li a2, 3
.l308_2:
    mv a3, a0
    fmul.s fa4, fa4, fa4
    andi a0, a0, 2
    fli.s fa3, 1.0
    beqz a0, .l308_3
    fmv.s fa3, fa4
.l308_3:
    srli a0, a3, 1
    fmul.s fa5, fa5, fa3
    bltu a2, a3, .l308_2
.l308_1:
    bgez a1, .l308_4
    fli.s fa4, 1.0
    fdiv.s fa5, fa4, fa5
.l308_4:
    fmv.x.w a0, fa5
    ret

__lasm_erfc:
    addi sp, sp, -32
    sw ra, 28(sp)
    fsd fs0, 16(sp)
    fsd fs1, 8(sp)
    fsd fs2, 0(sp)
    lui a0, %hi(.l309_0)
    fld fa5, %lo(.l309_0)(a0)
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
.l309_1:
    fld ft1, 0(a0)
    mul a2, a1, a1
    fcvt.d.w ft2, a2
    fmul.d ft2, ft2, ft0
    fadd.d ft2, fa4, ft2
    fdiv.d ft1, ft1, ft2
    fadd.d fa2, fa2, ft1
    addi a1, a1, -1
    addi a0, a0, -8
    bnez a1, .l309_1
    fadd.d fa5, fa5, fa3
    fadd.d fa3, fa1, fa5
    lui a0, %hi(.l309_0)
    fld fa5, %lo(.l309_0)(a0)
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
    lui a0, %hi(.l309_2)
    fld ft1, %lo(.l309_2)(a0)
    fadd.d ft0, fa2, ft0
    fli.d fa2, 0.5
    fmul.d ft2, fa0, fa2
    fdiv.d ft3, ft2, ft1
    fmul.d ft4, ft3, ft1
    fmul.d ft5, ft3, fa5
    fsub.d ft6, ft5, ft3
    fsub.d ft5, ft5, ft6
    lui a0, %hi(.l309_3)
    fld ft6, %lo(.l309_3)(a0)
    lui a0, %hi(.l309_4)
    fld ft7, %lo(.l309_4)(a0)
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
    lui a0, %hi(.l309_5)
    fld ft4, %lo(.l309_5)(a0)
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
    lui a0, %hi(.l309_6)
    fld ft1, %lo(.l309_6)(a0)
    fadd.d ft0, ft3, fa1
    fsub.d ft2, ft3, ft0
    fadd.d fa1, fa1, ft2
    fmul.d ft1, fa4, ft1
    fadd.d ft1, ft1, fa2
    fround.d ft2, ft1, rdn
    lui a0, %hi(.l309_7)
    fld ft3, %lo(.l309_7)(a0)
    lui a0, %hi(.l309_8)
    fld ft4, %lo(.l309_8)(a0)
    fcvt.w.d a0, ft1, rdn
    fmul.d ft1, ft2, ft3
    fsub.d fa4, ft1, fa4
    fmul.d ft1, ft2, ft4
    fadd.d ft3, ft1, fa4
    fsub.d ft4, ft3, fa4
    fsub.d ft5, ft3, ft4
    lui a1, %hi(.l309_9)
    fld ft6, %lo(.l309_9)(a1)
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
    lui a1, %hi(.l309_10)
    fld ft2, %lo(.l309_10)(a1)
    lui a1, %hi(.l309_11)
    fld ft3, %lo(.l309_11)(a1)
    lui a1, %hi(.l309_12)
    fld ft4, %lo(.l309_12)(a1)
    fmul.d ft2, fa3, ft2
    fadd.d ft2, ft2, ft3
    fmul.d ft2, fa3, ft2
    fadd.d ft2, ft2, ft4
    lui a1, %hi(.l309_13)
    fld ft3, %lo(.l309_13)(a1)
    lui a1, %hi(.l309_14)
    fld ft4, %lo(.l309_14)(a1)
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
    lui a1, %hi(.l309_15)
    fld fa2, %lo(.l309_15)(a1)
    fmul.d fa1, fa1, ft4
    fadd.d fa3, fa1, fa3
    fadd.d fa5, fa5, fa3
    flt.d a1, fa2, fa0
    fadd.d fs0, fa4, fa5
    beqz a1, .l309_16
    fmv.d fa0, fs0
    lw ra, 28(sp)
    fld fs0, 16(sp)
    fld fs1, 8(sp)
    fld fs2, 0(sp)
    addi sp, sp, 32
    tail scalbn
.l309_16:
    fsub.d fa4, fa4, fs0
    fadd.d fs1, fa5, fa4
    lui a1, %hi(.l309_17)
    fld fa5, %lo(.l309_17)(a1)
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
.l309_0:
    .quad 0x41a0000002000000
.l309_2:
    .quad 0x400921fb54442d18
.l309_3:
    .quad 0x400921fb58000000
.l309_4:
    .quad 0x3e5dde9740000000
.l309_5:
    .quad 0xbca1a62633145c07
.l309_6:
    .quad 0xc0471547652b82fe
.l309_7:
    .quad 0xbf962e42fee00000
.l309_8:
    .quad 0xbd9a39ef35600000
.l309_9:
    .quad 0xbb993c7673007e5f
.l309_10:
    .quad 0x3f2a01a01a01a01a
.l309_11:
    .quad 0x3f56c16c16c16c17
.l309_12:
    .quad 0x3f81111111111111
.l309_13:
    .quad 0x3fa5555555555555
.l309_14:
    .quad 0x3fc5555555555555
.l309_15:
    .quad 0x4018000000000000
.l309_17:
    .quad 0x402921fb54442d18
    .balign 4

__lasm_erfc.ilp32:
    addi sp, sp, -32
    sw ra, 28(sp)
    lui a2, %hi(.l310_0)
    fld fa4, %lo(.l310_0)(a2)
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
.l310_1:
    fld ft1, 0(a0)
    mul a2, a1, a1
    fcvt.d.w ft2, a2
    fmul.d ft2, ft2, ft0
    fadd.d ft2, fa3, ft2
    fdiv.d ft1, ft1, ft2
    fadd.d fa1, fa1, ft1
    addi a1, a1, -1
    addi a0, a0, -8
    bnez a1, .l310_1
    fadd.d fa4, fa4, fa2
    fadd.d fa2, fa0, fa4
    lui a0, %hi(.l310_0)
    fld fa4, %lo(.l310_0)(a0)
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
    lui a0, %hi(.l310_2)
    fld ft1, %lo(.l310_2)(a0)
    fadd.d ft0, fa1, ft0
    fli.d fa1, 0.5
    fmul.d ft2, fa5, fa1
    fdiv.d ft3, ft2, ft1
    fmul.d ft4, ft3, ft1
    fmul.d ft5, ft3, fa4
    fsub.d ft6, ft5, ft3
    fsub.d ft5, ft5, ft6
    lui a0, %hi(.l310_3)
    fld ft6, %lo(.l310_3)(a0)
    lui a0, %hi(.l310_4)
    fld ft7, %lo(.l310_4)(a0)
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
    lui a0, %hi(.l310_5)
    fld ft4, %lo(.l310_5)(a0)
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
    lui a0, %hi(.l310_6)
    fld ft1, %lo(.l310_6)(a0)
    fadd.d ft0, ft3, fa0
    fsub.d ft2, ft3, ft0
    fadd.d fa0, fa0, ft2
    fmul.d ft1, fa3, ft1
    fadd.d ft1, ft1, fa1
    fround.d ft2, ft1, rdn
    lui a0, %hi(.l310_7)
    fld ft3, %lo(.l310_7)(a0)
    lui a0, %hi(.l310_8)
    fld ft4, %lo(.l310_8)(a0)
    fcvt.w.d a2, ft1, rdn
    fmul.d ft1, ft2, ft3
    fsub.d fa3, ft1, fa3
    fmul.d ft1, ft2, ft4
    fadd.d ft3, ft1, fa3
    fsub.d ft4, ft3, fa3
    fsub.d ft5, ft3, ft4
    lui a0, %hi(.l310_9)
    fld ft6, %lo(.l310_9)(a0)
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
    lui a0, %hi(.l310_10)
    fld ft2, %lo(.l310_10)(a0)
    lui a0, %hi(.l310_11)
    fld ft3, %lo(.l310_11)(a0)
    lui a0, %hi(.l310_12)
    fld ft4, %lo(.l310_12)(a0)
    fmul.d ft2, fa2, ft2
    fadd.d ft2, ft2, ft3
    fmul.d ft2, fa2, ft2
    fadd.d ft2, ft2, ft4
    lui a0, %hi(.l310_13)
    fld ft3, %lo(.l310_13)(a0)
    lui a0, %hi(.l310_14)
    fld ft4, %lo(.l310_14)(a0)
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
    lui a0, %hi(.l310_15)
    fld fa1, %lo(.l310_15)(a0)
    fmul.d fa0, fa0, ft4
    fadd.d fa2, fa0, fa2
    fadd.d fa4, fa4, fa2
    flt.d a0, fa1, fa5
    fadd.d fa2, fa3, fa4
    beqz a0, .l310_16
    fmv.x.w a0, fa2
    fmvh.x.d a1, fa2
    lw ra, 28(sp)
    addi sp, sp, 32
    tail scalbn
.l310_16:
    fsub.d fa3, fa3, fa2
    fadd.d fa4, fa4, fa3
    fsd fa4, 16(sp)
    lui a0, %hi(.l310_17)
    fld fa4, %lo(.l310_17)(a0)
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
.l310_0:
    .quad 0x41a0000002000000
.l310_2:
    .quad 0x400921fb54442d18
.l310_3:
    .quad 0x400921fb58000000
.l310_4:
    .quad 0x3e5dde9740000000
.l310_5:
    .quad 0xbca1a62633145c07
.l310_6:
    .quad 0xc0471547652b82fe
.l310_7:
    .quad 0xbf962e42fee00000
.l310_8:
    .quad 0xbd9a39ef35600000
.l310_9:
    .quad 0xbb993c7673007e5f
.l310_10:
    .quad 0x3f2a01a01a01a01a
.l310_11:
    .quad 0x3f56c16c16c16c17
.l310_12:
    .quad 0x3f81111111111111
.l310_13:
    .quad 0x3fa5555555555555
.l310_14:
    .quad 0x3fc5555555555555
.l310_15:
    .quad 0x4018000000000000
.l310_17:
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
.l311_0:
    fdiv.d fa1, fa5, fa2
    fmul.d fa3, fa3, fa1
    fcvt.d.w fa1, a0
    fdiv.d fa1, fa3, fa1
    fsd fa1, 0(a1)
    fadd.d fa2, fa2, fa4
    addi a0, a0, 2
    addi a1, a1, 8
    bne a0, a2, .l311_0
    fcvt.d.w fa5, zero
    li a0, 144
    addi a1, sp, 8
.l311_1:
    add a2, a1, a0
    fld fa4, 0(a2)
    addi a0, a0, -8
    fadd.d fa5, fa5, fa4
    bnez a0, .l311_1
    lui a0, %hi(.l311_2)
    fld fa4, %lo(.l311_2)(a0)
    lui a0, %hi(.l311_3)
    fld fa3, %lo(.l311_3)(a0)
    fadd.d fa2, fa0, fa0
    fdiv.d fa1, fa2, fa4
    fmul.d fa0, fa1, fa4
    fmul.d ft0, fa1, fa3
    fsub.d ft1, ft0, fa1
    fsub.d ft0, ft0, ft1
    lui a0, %hi(.l311_4)
    fld ft1, %lo(.l311_4)(a0)
    lui a0, %hi(.l311_5)
    fld ft2, %lo(.l311_5)(a0)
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
    lui a0, %hi(.l311_6)
    fld fa0, %lo(.l311_6)(a0)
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
.l311_2:
    .quad 0x3ffc5bf891b4ef6b
.l311_3:
    .quad 0x41a0000002000000
.l311_4:
    .quad 0x3ffc5bf890000000
.l311_5:
    .quad 0x3e3b4ef6b0000000
.l311_6:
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
.l312_0:
    fdiv.d fa0, fa5, fa1
    fmul.d fa2, fa2, fa0
    fcvt.d.w fa0, a1
    fdiv.d fa0, fa2, fa0
    fsd fa0, 0(a2)
    fadd.d fa1, fa1, fa3
    addi a1, a1, 2
    addi a2, a2, 8
    bne a1, a3, .l312_0
    fcvt.d.w fa5, zero
    li a1, 144
    addi a2, sp, 8
.l312_1:
    add a3, a2, a1
    fld fa3, 0(a3)
    addi a1, a1, -8
    fadd.d fa5, fa5, fa3
    bnez a1, .l312_1
    lui a1, %hi(.l312_2)
    fld fa3, %lo(.l312_2)(a1)
    lui a1, %hi(.l312_3)
    fld fa2, %lo(.l312_3)(a1)
    fadd.d fa4, fa4, fa4
    fdiv.d fa1, fa4, fa3
    fmul.d fa0, fa1, fa3
    fmul.d ft0, fa1, fa2
    fsub.d ft1, ft0, fa1
    fsub.d ft0, ft0, ft1
    lui a1, %hi(.l312_4)
    fld ft1, %lo(.l312_4)(a1)
    lui a1, %hi(.l312_5)
    fld ft2, %lo(.l312_5)(a1)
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
    lui a1, %hi(.l312_6)
    fld fa0, %lo(.l312_6)(a1)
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
.l312_2:
    .quad 0x3ffc5bf891b4ef6b
.l312_3:
    .quad 0x41a0000002000000
.l312_4:
    .quad 0x3ffc5bf890000000
.l312_5:
    .quad 0x3e3b4ef6b0000000
.l312_6:
    .quad 0x3c9618f13eb7ca89
    .balign 4

erf:
    addi sp, sp, -16
    sw ra, 12(sp)
    fsd fs0, 0(sp)
    fmv.d fs0, fa0
    feq.d a0, fa0, fa0
    beqz a0, .l313_0
    fabs.d fa0, fs0
    fli.d fa5, 0.5
    flt.d a0, fa0, fa5
    beqz a0, .l313_1
    lui a0, %hi(.l313_2)
    fld fa5, %lo(.l313_2)(a0)
    flt.d a0, fa0, fa5
    beqz a0, .l313_3
    lui a0, %hi(.l313_4)
    fld fa5, %lo(.l313_4)(a0)
    fmul.d fs0, fs0, fa5
    j .l313_0
.l313_1:
    lui a0, %hi(.l313_5)
    fld fa5, %lo(.l313_5)(a0)
    flt.d a0, fa5, fa0
    fli.d fa5, 1.0
    bnez a0, .l313_6
    call __lasm_erfc
    fli.d fa5, 1.0
    fsub.d fa5, fa5, fa0
.l313_6:
    fsgnj.d fa0, fa5, fs0
    j .l313_7
.l313_3:
    fmv.d fa0, fs0
    call __lasm_erf
    fmv.d fs0, fa0
.l313_0:
    fmv.d fa0, fs0
.l313_7:
    lw ra, 12(sp)
    fld fs0, 0(sp)
    addi sp, sp, 16
    ret
    .section .rodata
.l313_2:
    .quad 0x0170000000000000
.l313_4:
    .quad 0x3ff20dd750429b6d
    .balign 8
.l313_5:
    .quad 0x4018000000000000
    .balign 4

erf.ilp32:
    addi sp, sp, -32
    sw ra, 28(sp)
    fmvp.d.x fa3, a0, a1
    feq.d a0, fa3, fa3
    beqz a0, .l314_0
    fabs.d fa5, fa3
    fli.d fa4, 0.5
    flt.d a0, fa5, fa4
    beqz a0, .l314_1
    lui a0, %hi(.l314_2)
    fld fa4, %lo(.l314_2)(a0)
    flt.d a0, fa5, fa4
    beqz a0, .l314_3
    lui a0, %hi(.l314_4)
    fld fa5, %lo(.l314_4)(a0)
    fmul.d fa3, fa3, fa5
    j .l314_0
.l314_1:
    lui a0, %hi(.l314_5)
    fld fa4, %lo(.l314_5)(a0)
    flt.d a0, fa4, fa5
    fli.d fa4, 1.0
    bnez a0, .l314_6
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    fsd fa3, 0(sp)
    call __lasm_erfc
    fld fa3, 0(sp)
    fmvp.d.x fa5, a0, a1
    fli.d fa4, 1.0
    fsub.d fa4, fa4, fa5
.l314_6:
    fsgnj.d fa5, fa4, fa3
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    j .l314_7
.l314_3:
    fmv.x.w a1, fa3
    fmvh.x.d a2, fa3
    addi a0, sp, 8
    call __lasm_erf
    fld fa3, 8(sp)
.l314_0:
    fmv.x.w a0, fa3
    fmvh.x.d a1, fa3
.l314_7:
    lw ra, 28(sp)
    addi sp, sp, 32
    ret
    .section .rodata
.l314_2:
    .quad 0x0170000000000000
.l314_4:
    .quad 0x3ff20dd750429b6d
    .balign 8
.l314_5:
    .quad 0x4018000000000000
    .balign 4

erfc:
    addi sp, sp, -16
    sw ra, 12(sp)
    feq.d a0, fa0, fa0
    beqz a0, .l315_0
    fabs.d fa5, fa0
    fli.d fa4, 0.5
    flt.d a0, fa5, fa4
    beqz a0, .l315_1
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
    j .l315_2
.l315_1:
    lui a0, %hi(.l315_3)
    fld fa5, %lo(.l315_3)(a0)
    flt.d a0, fa5, fa0
    fcvt.d.w fa5, zero
    beqz a0, .l315_4
.l315_2:
    fmv.d fa0, fa5
    lw ra, 12(sp)
    addi sp, sp, 16
    ret
.l315_4:
    fcvt.d.w fa5, zero
    flt.d a0, fa5, fa0
    beqz a0, .l315_5
    lw ra, 12(sp)
    addi sp, sp, 16
    tail __lasm_erfc
.l315_5:
    lui a0, %hi(.l315_6)
    fld fa5, %lo(.l315_6)(a0)
    flt.d a0, fa0, fa5
    fli.d fa5, 2.0
    bnez a0, .l315_2
    fneg.d fa0, fa0
    call __lasm_erfc
    fli.d fa5, 2.0
    fsub.d fa5, fa5, fa0
    j .l315_2
.l315_0:
    fmv.d fa5, fa0
    j .l315_2
    .section .rodata
    .balign 8
.l315_3:
    .quad 0x403b4ccccccccccd
.l315_6:
    .quad 0xc018000000000000
    .balign 4

erfc.ilp32:
    addi sp, sp, -32
    sw ra, 28(sp)
    fmvp.d.x fa5, a0, a1
    feq.d a0, fa5, fa5
    beqz a0, .l316_0
    fabs.d fa4, fa5
    fli.d fa3, 0.5
    flt.d a0, fa4, fa3
    beqz a0, .l316_1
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
    j .l316_2
.l316_1:
    lui a0, %hi(.l316_3)
    fld fa4, %lo(.l316_3)(a0)
    flt.d a0, fa4, fa5
    fcvt.d.w fa4, zero
    beqz a0, .l316_4
.l316_2:
    fmv.x.w a0, fa4
    fmvh.x.d a1, fa4
    lw ra, 28(sp)
    addi sp, sp, 32
    ret
.l316_4:
    fcvt.d.w fa4, zero
    flt.d a0, fa4, fa5
    beqz a0, .l316_5
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    lw ra, 28(sp)
    addi sp, sp, 32
    tail __lasm_erfc
.l316_5:
    lui a0, %hi(.l316_6)
    fld fa4, %lo(.l316_6)(a0)
    flt.d a0, fa5, fa4
    fli.d fa4, 2.0
    bnez a0, .l316_2
    fmvh.x.d a0, fa5
    lui a1, 524288
    xor a1, a0, a1
    fmv.x.w a0, fa5
    call __lasm_erfc
    fmvp.d.x fa5, a0, a1
    fli.d fa4, 2.0
    fsub.d fa4, fa4, fa5
    j .l316_2
.l316_0:
    fmv.d fa4, fa5
    j .l316_2
    .section .rodata
    .balign 8
.l316_3:
    .quad 0x403b4ccccccccccd
.l316_6:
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
    lui a0, %hi(.l317_0)
    fld fa3, %lo(.l317_0)(a0)
    lui a0, %hi(.l317_1)
    fld fa2, %lo(.l317_1)(a0)
    lui a0, %hi(.l317_2)
    fld fa1, %lo(.l317_2)(a0)
    fmul.d fa3, fa4, fa3
    fadd.d fa3, fa3, fa2
    fmul.d fa3, fa4, fa3
    fadd.d fa3, fa3, fa1
    lui a0, %hi(.l317_3)
    fld fa2, %lo(.l317_3)(a0)
    lui a0, %hi(.l317_4)
    fld fa1, %lo(.l317_4)(a0)
    fmul.d fa3, fa4, fa3
    fadd.d fa3, fa3, fa2
    fmul.d fa3, fa4, fa3
    fadd.d fa3, fa3, fa1
    lui a0, %hi(.l317_5)
    fld fa2, %lo(.l317_5)(a0)
    fmul.d fa3, fa4, fa3
    lui a0, %hi(.l317_6)
    fld fa1, %lo(.l317_6)(a0)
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
    lui a0, %hi(.l317_7)
    fld fa4, %lo(.l317_7)(a0)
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
    lui a0, %hi(.l317_8)
    fld fa2, %lo(.l317_8)(a0)
    fadd.d fa1, fa0, fa3
    fsub.d fa0, fa0, fa1
    fadd.d fa3, fa3, fa0
    fadd.d fa0, fa1, fa2
    fsub.d ft0, fa0, fa1
    fsub.d ft1, fa0, ft0
    lui a0, %hi(.l317_9)
    fld ft2, %lo(.l317_9)(a0)
    fsub.d fa1, fa1, ft1
    fsub.d fa2, fa2, ft0
    fadd.d fa2, fa2, fa1
    fadd.d fa3, fa3, ft2
    fadd.d fa3, fa3, fa2
    lui a0, %hi(.l317_10)
    fld fa2, %lo(.l317_10)(a0)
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
.l317_0:
    .quad 0xbf9e4286cb0f5398
.l317_1:
    .quad 0x3f7a41a41a41a41a
.l317_2:
    .quad 0xbf5f6ab0d9993c7d
.l317_3:
    .quad 0x3f4b951e2b18ff23
.l317_4:
    .quad 0xbf43813813813814
.l317_5:
    .quad 0x3f4a01a01a01a01a
.l317_6:
    .quad 0xbf66c16c16c16c17
.l317_7:
    .quad 0x41a0000002000000
.l317_8:
    .quad 0x3fed67f1c864beb5
.l317_9:
    .quad 0xbc865b5a1b7ff5df
.l317_10:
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
    lui a0, %hi(.l318_0)
    fld fa3, %lo(.l318_0)(a0)
    lui a0, %hi(.l318_1)
    fld fa2, %lo(.l318_1)(a0)
    lui a0, %hi(.l318_2)
    fld fa1, %lo(.l318_2)(a0)
    fmul.d fa3, fa4, fa3
    fadd.d fa3, fa3, fa2
    fmul.d fa3, fa4, fa3
    fadd.d fa3, fa3, fa1
    lui a0, %hi(.l318_3)
    fld fa2, %lo(.l318_3)(a0)
    lui a0, %hi(.l318_4)
    fld fa1, %lo(.l318_4)(a0)
    fmul.d fa3, fa4, fa3
    fadd.d fa3, fa3, fa2
    fmul.d fa3, fa4, fa3
    fadd.d fa3, fa3, fa1
    lui a0, %hi(.l318_5)
    fld fa2, %lo(.l318_5)(a0)
    fmul.d fa3, fa4, fa3
    lui a0, %hi(.l318_6)
    fld fa1, %lo(.l318_6)(a0)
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
    lui a0, %hi(.l318_7)
    fld fa4, %lo(.l318_7)(a0)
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
    lui a0, %hi(.l318_8)
    fld fa2, %lo(.l318_8)(a0)
    fadd.d fa1, fa0, fa3
    fsub.d fa0, fa0, fa1
    fadd.d fa3, fa3, fa0
    fadd.d fa0, fa1, fa2
    fsub.d ft0, fa0, fa1
    fsub.d ft1, fa0, ft0
    lui a0, %hi(.l318_9)
    fld ft2, %lo(.l318_9)(a0)
    fsub.d fa1, fa1, ft1
    fsub.d fa2, fa2, ft0
    fadd.d fa2, fa2, fa1
    fadd.d fa3, fa3, ft2
    fadd.d fa3, fa3, fa2
    lui a0, %hi(.l318_10)
    fld fa2, %lo(.l318_10)(a0)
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
.l318_0:
    .quad 0xbf9e4286cb0f5398
.l318_1:
    .quad 0x3f7a41a41a41a41a
.l318_2:
    .quad 0xbf5f6ab0d9993c7d
.l318_3:
    .quad 0x3f4b951e2b18ff23
.l318_4:
    .quad 0xbf43813813813814
.l318_5:
    .quad 0x3f4a01a01a01a01a
.l318_6:
    .quad 0xbf66c16c16c16c17
.l318_7:
    .quad 0x41a0000002000000
.l318_8:
    .quad 0x3fed67f1c864beb5
.l318_9:
    .quad 0xbc865b5a1b7ff5df
.l318_10:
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
    beqz a0, .l319_0
    lui a0, %hi(.l319_1)
    fld fa5, %lo(.l319_1)(a0)
    fabs.d fa4, fs0
    flt.d a0, fa4, fa5
    beqz a0, .l319_2
    fli.d fa5, 1.0
    fdiv.d fa0, fa5, fs0
    j .l319_3
.l319_0:
    fmv.d fa0, fs0
.l319_3:
    lw ra, 44(sp)
    lw s0, 40(sp)
    fld fs0, 32(sp)
    fld fs1, 24(sp)
    fld fs2, 16(sp)
    fld fs3, 8(sp)
    fld fs4, 0(sp)
    addi sp, sp, 48
    ret
.l319_2:
    lui a0, %hi(.l319_4)
    fld fa5, %lo(.l319_4)(a0)
    flt.d a0, fs0, fa5
    beqz a0, .l319_5
    fround.d fa5, fs0, rdn
    feq.d a0, fa5, fs0
    beqz a0, .l319_5
    fcvt.d.w fa5, zero
    flt.d a0, fs0, fa5
    fli.d fa0, nan
    bnez a0, .l319_3
    fli.d fa5, 2.0
    flt.d a0, fa5, fs0
    fli.d fa0, 1.0
    beqz a0, .l319_3
    lui a0, %hi(.l319_6)
    fld fa4, %lo(.l319_6)(a0)
    fcvt.d.w fa3, zero
    li a0, 3
.l319_7:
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
    bnez a1, .l319_7
    j .l319_3
.l319_5:
    lui a0, %hi(.l319_8)
    fld fa5, %lo(.l319_8)(a0)
    flt.d a0, fa5, fs0
    fli.d fa0, inf
    bnez a0, .l319_3
    lui a0, %hi(.l319_9)
    fld fa5, %lo(.l319_9)(a0)
    flt.d a0, fs0, fa5
    beqz a0, .l319_10
    fmv.d fa0, fs0
    call rint
    fmv.d fs1, fa0
    fsub.d fs0, fs0, fa0
    fabs.d fa5, fs0
    fli.d fa4, 0.25
    flt.d a0, fa4, fa5
    beqz a0, .l319_11
    lui a0, %hi(.l319_12)
    fld fa4, %lo(.l319_12)(a0)
    lui a0, %hi(.l319_6)
    fld fa3, %lo(.l319_6)(a0)
    fli.d fa2, 0.5
    fsub.d fa5, fa2, fa5
    fmul.d fa4, fa5, fa4
    fmul.d fa3, fa5, fa3
    lui a0, %hi(.l319_13)
    fld fa2, %lo(.l319_13)(a0)
    fsub.d fa1, fa3, fa5
    fsub.d fa3, fa3, fa1
    fsub.d fa1, fa5, fa3
    fmul.d fa0, fa3, fa2
    lui a0, %hi(.l319_14)
    fld ft0, %lo(.l319_14)(a0)
    fsub.d fa0, fa0, fa4
    fmul.d fa2, fa1, fa2
    fadd.d fa2, fa0, fa2
    fmul.d fa3, fa3, ft0
    lui a0, %hi(.l319_15)
    fld fa0, %lo(.l319_15)(a0)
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
    j .l319_16
.l319_10:
    fcvt.d.w fa1, zero
    flt.d a0, fs0, fa1
    fmv.d fa0, fs0
    beqz a0, .l319_17
    fneg.d fa5, fs0
    fli.d fa4, 1.0
    fsub.d fa0, fa4, fs0
    fli.d fa3, -1.0
    fadd.d fa3, fa0, fa3
    fsub.d fa2, fa3, fa0
    fadd.d fa4, fa2, fa4
    fsub.d fa5, fa5, fa3
    fadd.d fa1, fa5, fa4
.l319_17:
    lui a0, %hi(.l319_18)
    fld fa5, %lo(.l319_18)(a0)
    flt.d a0, fa0, fa5
    fcvt.d.w fs2, zero
    fli.d fs1, 1.0
    beqz a0, .l319_19
    lui a0, %hi(.l319_6)
    fld fa4, %lo(.l319_6)(a0)
    fli.d fa3, 1.0
    fcvt.d.w fs2, zero
.l319_20:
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
    bnez a0, .l319_20
.l319_19:
    call __lasm_stirling
    lui a0, %hi(.l319_21)
    fld fa5, %lo(.l319_21)(a0)
    fmul.d fa5, fa0, fa5
    fli.d fa4, 0.5
    fadd.d fa5, fa5, fa4
    fround.d fa3, fa5, rdn
    lui a0, %hi(.l319_22)
    fld fa2, %lo(.l319_22)(a0)
    lui a0, %hi(.l319_23)
    fld ft0, %lo(.l319_23)(a0)
    fcvt.w.d s0, fa5, rdn
    fmul.d fa5, fa3, fa2
    fadd.d fa5, fa0, fa5
    fmul.d fa2, fa3, ft0
    fadd.d fa0, fa2, fa5
    fsub.d ft0, fa0, fa5
    fsub.d ft1, fa0, ft0
    lui a0, %hi(.l319_24)
    fld ft2, %lo(.l319_24)(a0)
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
    lui a0, %hi(.l319_25)
    fld fa1, %lo(.l319_25)(a0)
    lui a0, %hi(.l319_26)
    fld fa0, %lo(.l319_26)(a0)
    lui a0, %hi(.l319_27)
    fld ft0, %lo(.l319_27)(a0)
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, ft0
    lui a0, %hi(.l319_28)
    fld fa0, %lo(.l319_28)(a0)
    lui a0, %hi(.l319_29)
    fld ft0, %lo(.l319_29)(a0)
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
    lui a0, %hi(.l319_6)
    fld fa0, %lo(.l319_6)(a0)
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
    beqz a0, .l319_30
    fmv.d fa0, fs1
    mv a0, s0
    j .l319_31
.l319_11:
    lui a0, %hi(.l319_12)
    fld fa4, %lo(.l319_12)(a0)
    lui a0, %hi(.l319_6)
    fld fa3, %lo(.l319_6)(a0)
    fmul.d fa4, fa5, fa4
    fmul.d fa3, fa5, fa3
    lui a0, %hi(.l319_13)
    fld fa2, %lo(.l319_13)(a0)
    fsub.d fa1, fa3, fa5
    fsub.d fa3, fa3, fa1
    fsub.d fa1, fa5, fa3
    fmul.d fa0, fa3, fa2
    lui a0, %hi(.l319_14)
    fld ft0, %lo(.l319_14)(a0)
    fsub.d fa0, fa0, fa4
    fmul.d fa2, fa1, fa2
    fadd.d fa2, fa0, fa2
    fmul.d fa3, fa3, ft0
    lui a0, %hi(.l319_15)
    fld fa0, %lo(.l319_15)(a0)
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
.l319_16:
    fmv.d fa5, fa0
    fli.d fa4, 0.5
    fmul.d fa4, fs1, fa4
    fround.d fa3, fa4, rdn
    fcvt.d.w fa0, zero
    flt.d a0, fs0, fa0
    feq.d a1, fa4, fa3
    bne a0, a1, .l319_32
    fneg.d fa5, fa5
.l319_32:
    flt.d a0, fa5, fa0
    beqz a0, .l319_3
    fneg.d fa0, fa0
    j .l319_3
.l319_30:
    fsub.d fs4, fa5, fs1
    fmv.d fa0, fs0
    call rint
    fmv.d fs2, fa0
    fsub.d fs0, fs0, fa0
    fabs.d fa5, fs0
    fli.d fa4, 0.25
    flt.d a0, fa4, fa5
    beqz a0, .l319_33
    lui a0, %hi(.l319_12)
    fld fa4, %lo(.l319_12)(a0)
    lui a0, %hi(.l319_6)
    fld fa3, %lo(.l319_6)(a0)
    fli.d fa2, 0.5
    fsub.d fa5, fa2, fa5
    fmul.d fa4, fa5, fa4
    fmul.d fa3, fa5, fa3
    lui a0, %hi(.l319_13)
    fld fa2, %lo(.l319_13)(a0)
    fsub.d fa1, fa3, fa5
    fsub.d fa3, fa3, fa1
    fsub.d fa1, fa5, fa3
    fmul.d fa0, fa3, fa2
    lui a0, %hi(.l319_14)
    fld ft0, %lo(.l319_14)(a0)
    fsub.d fa0, fa0, fa4
    fmul.d fa2, fa1, fa2
    fadd.d fa2, fa0, fa2
    fmul.d fa3, fa3, ft0
    lui a0, %hi(.l319_15)
    fld fa0, %lo(.l319_15)(a0)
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
    j .l319_34
.l319_33:
    lui a0, %hi(.l319_12)
    fld fa4, %lo(.l319_12)(a0)
    lui a0, %hi(.l319_6)
    fld fa3, %lo(.l319_6)(a0)
    fmul.d fa4, fa5, fa4
    fmul.d fa3, fa5, fa3
    lui a0, %hi(.l319_13)
    fld fa2, %lo(.l319_13)(a0)
    fsub.d fa1, fa3, fa5
    fsub.d fa3, fa3, fa1
    fsub.d fa1, fa5, fa3
    fmul.d fa0, fa3, fa2
    lui a0, %hi(.l319_14)
    fld ft0, %lo(.l319_14)(a0)
    fsub.d fa0, fa0, fa4
    fmul.d fa2, fa1, fa2
    fadd.d fa2, fa0, fa2
    fmul.d fa3, fa3, ft0
    lui a0, %hi(.l319_15)
    fld fa0, %lo(.l319_15)(a0)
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
.l319_34:
    fli.d fa5, 0.5
    fmul.d fa4, fs2, fa5
    fround.d fa3, fa4, rdn
    fcvt.d.w fa5, zero
    flt.d a0, fs0, fa5
    feq.d a1, fa4, fa3
    fadd.d fa4, fs3, fs4
    bne a0, a1, .l319_35
    fneg.d fa0, fa0
.l319_35:
    lui a0, %hi(.l319_6)
    fld fa3, %lo(.l319_6)(a0)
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
    lui a0, %hi(.l319_12)
    fld fa4, %lo(.l319_12)(a0)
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
    lui a0, %hi(.l319_15)
    fld ft1, %lo(.l319_15)(a0)
    fadd.d fa3, ft0, fa3
    fsub.d fa4, fa4, fa0
    fsub.d fa4, fa4, fa3
    fadd.d fa4, fa4, ft1
    fmul.d fa5, fa2, fa5
    fsub.d fa5, fa4, fa5
    fdiv.d fa5, fa5, fa1
    fadd.d fa0, fa2, fa5
    neg a0, s0
.l319_31:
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
.l319_1:
    .quad 0x3c90000000000000
.l319_4:
    .quad 0x4039000000000000
.l319_6:
    .quad 0x41a0000002000000
.l319_8:
    .quad 0x4065800000000000
.l319_9:
    .quad 0xc067000000000000
.l319_12:
    .quad 0x400921fb54442d18
.l319_13:
    .quad 0x400921fb58000000
.l319_14:
    .quad 0x3e5dde9740000000
.l319_15:
    .quad 0x3ca1a62633145c07
.l319_18:
    .quad 0x402e000000000000
.l319_21:
    .quad 0x40471547652b82fe
.l319_22:
    .quad 0xbf962e42fee00000
.l319_23:
    .quad 0xbd9a39ef35600000
.l319_24:
    .quad 0xbb993c7673007e5f
.l319_25:
    .quad 0x3f2a01a01a01a01a
.l319_26:
    .quad 0x3f56c16c16c16c17
.l319_27:
    .quad 0x3f81111111111111
.l319_28:
    .quad 0x3fa5555555555555
.l319_29:
    .quad 0x3fc5555555555555
    .balign 4

tgamma.ilp32:
    fmvp.d.x ft4, a0, a1
    fli.d fa5, inf
    flt.d a0, ft4, fa5
    flt.d a1, fa5, ft4
    or a0, a1, a0
    beqz a0, .l320_0
    addi sp, sp, -80
    sw ra, 76(sp)
    sw s0, 72(sp)
    lui a0, %hi(.l320_1)
    fld fa5, %lo(.l320_1)(a0)
    fabs.d fa4, ft4
    flt.d a0, fa4, fa5
    beqz a0, .l320_2
    fli.d fa5, 1.0
    fdiv.d fa5, fa5, ft4
.l320_3:
    lw ra, 76(sp)
    lw s0, 72(sp)
    addi sp, sp, 80
    j .l320_4
.l320_0:
    fmv.d fa5, ft4
.l320_4:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
.l320_2:
    lui a0, %hi(.l320_5)
    fld fa5, %lo(.l320_5)(a0)
    flt.d a0, ft4, fa5
    beqz a0, .l320_6
    fround.d fa5, ft4, rdn
    feq.d a0, fa5, ft4
    beqz a0, .l320_6
    fcvt.d.w fa5, zero
    flt.d a0, ft4, fa5
    fli.d fa5, nan
    bnez a0, .l320_3
    fli.d fa4, 2.0
    flt.d a0, fa4, ft4
    fli.d fa5, 1.0
    beqz a0, .l320_3
    lui a0, %hi(.l320_7)
    fld fa3, %lo(.l320_7)(a0)
    fcvt.d.w fa2, zero
    li a0, 3
.l320_8:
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
    bnez a1, .l320_8
    j .l320_3
.l320_6:
    lui a0, %hi(.l320_9)
    fld fa5, %lo(.l320_9)(a0)
    flt.d a0, fa5, ft4
    fli.d fa5, inf
    bnez a0, .l320_3
    lui a0, %hi(.l320_10)
    fld fa5, %lo(.l320_10)(a0)
    flt.d a0, ft4, fa5
    fsd ft4, 32(sp)
    beqz a0, .l320_11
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
    beqz a0, .l320_12
    lui a0, %hi(.l320_13)
    fld fa4, %lo(.l320_13)(a0)
    lui a0, %hi(.l320_7)
    fld fa3, %lo(.l320_7)(a0)
    fli.d fa2, 0.5
    fsub.d fa5, fa2, fa5
    fmul.d fa4, fa5, fa4
    fmul.d fa3, fa5, fa3
    lui a0, %hi(.l320_14)
    fld fa2, %lo(.l320_14)(a0)
    fsub.d fa1, fa3, fa5
    fsub.d fa3, fa3, fa1
    fsub.d fa1, fa5, fa3
    fmul.d fa0, fa3, fa2
    lui a0, %hi(.l320_15)
    fld ft0, %lo(.l320_15)(a0)
    fsub.d fa0, fa0, fa4
    fmul.d fa2, fa1, fa2
    fadd.d fa2, fa0, fa2
    fmul.d fa3, fa3, ft0
    lui a0, %hi(.l320_16)
    fld fa0, %lo(.l320_16)(a0)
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
    j .l320_17
.l320_11:
    fcvt.d.w fa4, zero
    flt.d a0, ft4, fa4
    fmv.d fa5, ft4
    beqz a0, .l320_18
    fneg.d fa4, ft4
    fli.d fa3, 1.0
    fsub.d fa5, fa3, ft4
    fli.d fa2, -1.0
    fadd.d fa2, fa5, fa2
    fsub.d fa1, fa2, fa5
    fadd.d fa3, fa1, fa3
    fsub.d fa4, fa4, fa2
    fadd.d fa4, fa4, fa3
.l320_18:
    lui a0, %hi(.l320_19)
    fld fa3, %lo(.l320_19)(a0)
    flt.d a0, fa5, fa3
    fcvt.d.w ft5, zero
    fli.d ft6, 1.0
    beqz a0, .l320_20
    lui a0, %hi(.l320_7)
    fld fa2, %lo(.l320_7)(a0)
    fli.d fa1, 1.0
    fcvt.d.w ft5, zero
.l320_21:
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
    bnez a0, .l320_21
.l320_20:
    fsd ft6, 16(sp)
    fsd ft5, 24(sp)
    fsd fa5, 56(sp)
    fsd fa4, 64(sp)
    addi a0, sp, 40
    addi a1, sp, 56
    call __lasm_stirling
    fld fa5, 40(sp)
    lui a0, %hi(.l320_22)
    fld fa4, %lo(.l320_22)(a0)
    fld fa3, 48(sp)
    fmul.d fa4, fa5, fa4
    fli.d fa2, 0.5
    fadd.d fa4, fa4, fa2
    fround.d fa1, fa4, rdn
    lui a0, %hi(.l320_23)
    fld fa0, %lo(.l320_23)(a0)
    lui a0, %hi(.l320_24)
    fld ft0, %lo(.l320_24)(a0)
    fcvt.w.d s0, fa4, rdn
    fmul.d fa4, fa1, fa0
    fadd.d fa5, fa5, fa4
    fmul.d fa4, fa1, ft0
    fadd.d fa0, fa4, fa5
    fsub.d ft0, fa0, fa5
    fsub.d ft1, fa0, ft0
    lui a0, %hi(.l320_25)
    fld ft2, %lo(.l320_25)(a0)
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
    lui a0, %hi(.l320_26)
    fld fa1, %lo(.l320_26)(a0)
    lui a0, %hi(.l320_27)
    fld fa0, %lo(.l320_27)(a0)
    lui a0, %hi(.l320_28)
    fld ft0, %lo(.l320_28)(a0)
    fmul.d fa1, fa4, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa4, fa1
    fadd.d fa1, fa1, ft0
    lui a0, %hi(.l320_29)
    fld fa0, %lo(.l320_29)(a0)
    lui a0, %hi(.l320_30)
    fld ft0, %lo(.l320_30)(a0)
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
    lui a0, %hi(.l320_7)
    fld fa0, %lo(.l320_7)(a0)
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
    beqz a0, .l320_31
    fmv.x.w a0, fa4
    fmvh.x.d a1, fa4
    mv a2, s0
    j .l320_32
.l320_12:
    lui a0, %hi(.l320_13)
    fld fa4, %lo(.l320_13)(a0)
    lui a0, %hi(.l320_7)
    fld fa3, %lo(.l320_7)(a0)
    fmul.d fa4, fa5, fa4
    fmul.d fa3, fa5, fa3
    lui a0, %hi(.l320_14)
    fld fa2, %lo(.l320_14)(a0)
    fsub.d fa1, fa3, fa5
    fsub.d fa3, fa3, fa1
    fsub.d fa1, fa5, fa3
    fmul.d fa0, fa3, fa2
    lui a0, %hi(.l320_15)
    fld ft0, %lo(.l320_15)(a0)
    fsub.d fa0, fa0, fa4
    fmul.d fa2, fa1, fa2
    fadd.d fa2, fa0, fa2
    fmul.d fa3, fa3, ft0
    lui a0, %hi(.l320_16)
    fld fa0, %lo(.l320_16)(a0)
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
.l320_17:
    fmvp.d.x fa4, a0, a1
    fli.d fa5, 0.5
    fld fa3, 24(sp)
    fmul.d fa3, fa3, fa5
    fround.d fa2, fa3, rdn
    fcvt.d.w fa5, zero
    fld fa1, 32(sp)
    flt.d a0, fa1, fa5
    feq.d a1, fa3, fa2
    bne a0, a1, .l320_33
    fneg.d fa4, fa4
.l320_33:
    flt.d a0, fa4, fa5
    beqz a0, .l320_3
    fneg.d fa5, fa5
    j .l320_3
.l320_31:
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
    beqz a0, .l320_34
    lui a0, %hi(.l320_13)
    fld fa4, %lo(.l320_13)(a0)
    lui a0, %hi(.l320_7)
    fld fa3, %lo(.l320_7)(a0)
    fli.d fa2, 0.5
    fsub.d fa5, fa2, fa5
    fmul.d fa4, fa5, fa4
    fmul.d fa3, fa5, fa3
    lui a0, %hi(.l320_14)
    fld fa2, %lo(.l320_14)(a0)
    fsub.d fa1, fa3, fa5
    fsub.d fa3, fa3, fa1
    fsub.d fa1, fa5, fa3
    fmul.d fa0, fa3, fa2
    lui a0, %hi(.l320_15)
    fld ft0, %lo(.l320_15)(a0)
    fsub.d fa0, fa0, fa4
    fmul.d fa2, fa1, fa2
    fadd.d fa2, fa0, fa2
    fmul.d fa3, fa3, ft0
    lui a0, %hi(.l320_16)
    fld fa0, %lo(.l320_16)(a0)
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
    j .l320_35
.l320_34:
    lui a0, %hi(.l320_13)
    fld fa4, %lo(.l320_13)(a0)
    lui a0, %hi(.l320_7)
    fld fa3, %lo(.l320_7)(a0)
    fmul.d fa4, fa5, fa4
    fmul.d fa3, fa5, fa3
    lui a0, %hi(.l320_14)
    fld fa2, %lo(.l320_14)(a0)
    fsub.d fa1, fa3, fa5
    fsub.d fa3, fa3, fa1
    fsub.d fa1, fa5, fa3
    fmul.d fa0, fa3, fa2
    lui a0, %hi(.l320_15)
    fld ft0, %lo(.l320_15)(a0)
    fsub.d fa0, fa0, fa4
    fmul.d fa2, fa1, fa2
    fadd.d fa2, fa0, fa2
    fmul.d fa3, fa3, ft0
    lui a0, %hi(.l320_16)
    fld fa0, %lo(.l320_16)(a0)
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
.l320_35:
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
    bne a0, a1, .l320_36
    fneg.d fa5, fa5
.l320_36:
    lui a0, %hi(.l320_7)
    fld fa2, %lo(.l320_7)(a0)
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
    lui a0, %hi(.l320_13)
    fld fa4, %lo(.l320_13)(a0)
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
    lui a0, %hi(.l320_16)
    fld ft1, %lo(.l320_16)(a0)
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
.l320_32:
    call scalbn
    fmvp.d.x fa5, a0, a1
    j .l320_3
    .section .rodata
    .balign 8
.l320_1:
    .quad 0x3c90000000000000
.l320_5:
    .quad 0x4039000000000000
.l320_7:
    .quad 0x41a0000002000000
.l320_9:
    .quad 0x4065800000000000
.l320_10:
    .quad 0xc067000000000000
.l320_13:
    .quad 0x400921fb54442d18
.l320_14:
    .quad 0x400921fb58000000
.l320_15:
    .quad 0x3e5dde9740000000
.l320_16:
    .quad 0x3ca1a62633145c07
.l320_19:
    .quad 0x402e000000000000
.l320_22:
    .quad 0x40471547652b82fe
.l320_23:
    .quad 0xbf962e42fee00000
.l320_24:
    .quad 0xbd9a39ef35600000
.l320_25:
    .quad 0xbb993c7673007e5f
.l320_26:
    .quad 0x3f2a01a01a01a01a
.l320_27:
    .quad 0x3f56c16c16c16c17
.l320_28:
    .quad 0x3f81111111111111
.l320_29:
    .quad 0x3fa5555555555555
.l320_30:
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
    bnez a1, .l321_0
    fcvt.d.w fa5, zero
    feq.d a0, fs0, fa5
    beqz a0, .l321_1
    fmvh.x.d a0, fs0
    srai a0, a0, 31
    ori a0, a0, 1
    j .l321_0
.l321_1:
    li a0, 1
.l321_0:
    fli.d fa5, inf
    flt.d a1, fa0, fa5
    sw a0, 0(s0)
    beqz a1, .l321_2
    lui a0, %hi(.l321_3)
    fld fa5, %lo(.l321_3)(a0)
    flt.d a0, fa0, fa5
    beqz a0, .l321_4
    fcvt.d.w fa5, zero
    feq.d a0, fs0, fa5
    fli.d fs3, inf
    bnez a0, .l321_5
    fclass.d a0, fs0
    andi a0, a0, 102
    beqz a0, .l321_6
    fcvt.d.w fa1, zero
    call __lasm_log
.l321_6:
    fneg.d fs3, fa0
    j .l321_5
.l321_2:
    fmul.d fs3, fs0, fs0
    j .l321_5
.l321_4:
    lui a0, %hi(.l321_7)
    fld fa5, %lo(.l321_7)(a0)
    flt.d a0, fa5, fs0
    beqz a0, .l321_8
    fclass.d a0, fs0
    andi a0, a0, 96
    beqz a0, .l321_9
    fcvt.d.w fa1, zero
    fmv.d fa0, fs0
    call __lasm_log
    j .l321_10
.l321_8:
    fcvt.d.w fa5, zero
    flt.d a0, fs0, fa5
    beqz a0, .l321_11
    fround.d fa5, fs0, rdn
    feq.d a0, fa5, fs0
    beqz a0, .l321_12
    li a0, 1
    sw a0, 0(s0)
    fli.d fs3, inf
    j .l321_5
.l321_9:
    fcvt.d.w fa5, zero
    flt.d a1, fs0, fa5
    feq.d a0, fs0, fa5
    fli.d fa0, nan
    bnez a1, .l321_13
    fmv.d fa0, fs0
.l321_13:
    beqz a0, .l321_10
    fli.d fa5, inf
    fneg.d fa0, fa5
.l321_10:
    fli.d fa5, -1.0
    fadd.d fa5, fa0, fa5
    fmul.d fs3, fa5, fs0
    j .l321_5
.l321_11:
    fli.d fa5, 1.5
    flt.d a0, fs0, fa5
    fli.d fa5, -1.0
    bnez a0, .l321_14
    fli.d fa5, 2.0
    fneg.d fa5, fa5
.l321_14:
    lui a0, %hi(.l321_15)
    fld fa4, %lo(.l321_15)(a0)
    fadd.d fa5, fa5, fs0
    fabs.d fa3, fa5
    flt.d a0, fa3, fa4
    beqz a0, .l321_16
    lui a0, %hi(.l321_17)
    fld fa4, %lo(.l321_17)(a0)
    lui a0, %hi(.l321_18)
    fld fa3, %lo(.l321_18)(a0)
    fli.d fa2, 1.5
    flt.d a0, fs0, fa2
    fmul.d fa4, fa5, fa4
    fmul.d fa3, fa5, fa3
    fsub.d fa2, fa3, fa5
    fsub.d fa3, fa3, fa2
    lui a1, %hi(.l321_19)
    fld fa2, %lo(.l321_19)(a1)
    lui a1, %hi(.l321_20)
    fld fa1, %lo(.l321_20)(a1)
    fsub.d fa0, fa5, fa3
    fmul.d ft0, fa3, fa2
    fsub.d ft0, ft0, fa4
    fmul.d fa3, fa3, fa1
    fsub.d fa3, ft0, fa3
    fmul.d fa2, fa0, fa2
    lui a1, %hi(.l321_21)
    fld ft0, %lo(.l321_21)(a1)
    fadd.d fa3, fa2, fa3
    fmul.d fa2, fa0, fa1
    fsub.d fa3, fa3, fa2
    fmul.d fa2, fa5, ft0
    fadd.d fa3, fa3, fa2
    fmul.d fa2, fa5, fa5
    lui a1, %hi(.l321_22)
    fld fa1, %lo(.l321_22)(a1)
    lui a1, %hi(.l321_23)
    fld fa0, %lo(.l321_23)(a1)
    lui a1, %hi(.l321_24)
    fld ft0, %lo(.l321_24)(a1)
    fmul.d fa1, fa5, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa5, fa1
    fadd.d fa1, fa1, ft0
    lui a1, %hi(.l321_25)
    fld fa0, %lo(.l321_25)(a1)
    lui a1, %hi(.l321_26)
    fld ft0, %lo(.l321_26)(a1)
    fmul.d fa1, fa5, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa5, fa1
    fadd.d fa1, fa1, ft0
    fmul.d fa2, fa2, fa1
    fsub.d fa3, fa2, fa3
    fsub.d fs0, fa3, fa4
    beqz a0, .l321_27
    fmv.d fs3, fs0
    j .l321_5
.l321_16:
    lui a0, %hi(.l321_28)
    fld fs3, %lo(.l321_28)(a0)
    flt.d a0, fs0, fs3
    fcvt.d.w fa1, zero
    fli.d fs1, 1.0
    fmv.d fa0, fs0
    fmv.d fs2, fa1
    beqz a0, .l321_29
    lui a0, %hi(.l321_18)
    fld fa5, %lo(.l321_18)(a0)
    fli.d fa4, 1.0
    fcvt.d.w fs2, zero
    fmv.d fa0, fs0
    fmv.d fa1, fs2
.l321_30:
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
    bnez a0, .l321_30
.l321_29:
    call __lasm_stirling
    fle.d a0, fs3, fs0
    fmv.d fs3, fa0
    bnez a0, .l321_5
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
    j .l321_31
.l321_12:
    fmv.d fa0, fs0
    call rint
    fmv.d fs1, fa0
    fsub.d fs2, fs0, fa0
    fabs.d fa5, fs2
    fli.d fa4, 0.25
    flt.d a0, fa4, fa5
    beqz a0, .l321_32
    lui a0, %hi(.l321_33)
    fld fa4, %lo(.l321_33)(a0)
    lui a0, %hi(.l321_18)
    fld fa3, %lo(.l321_18)(a0)
    fli.d fa2, 0.5
    fsub.d fa5, fa2, fa5
    fmul.d fa4, fa5, fa4
    fmul.d fa3, fa5, fa3
    lui a0, %hi(.l321_34)
    fld fa2, %lo(.l321_34)(a0)
    fsub.d fa1, fa3, fa5
    fsub.d fa3, fa3, fa1
    fsub.d fa1, fa5, fa3
    fmul.d fa0, fa3, fa2
    lui a0, %hi(.l321_35)
    fld ft0, %lo(.l321_35)(a0)
    fsub.d fa0, fa0, fa4
    fmul.d fa2, fa1, fa2
    fadd.d fa2, fa0, fa2
    fmul.d fa3, fa3, ft0
    lui a0, %hi(.l321_36)
    fld fa0, %lo(.l321_36)(a0)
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
    j .l321_37
.l321_27:
    fcvt.d.w fs3, zero
    feq.d a0, fa5, fs3
    bnez a0, .l321_5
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
    j .l321_5
.l321_32:
    lui a0, %hi(.l321_33)
    fld fa4, %lo(.l321_33)(a0)
    lui a0, %hi(.l321_18)
    fld fa3, %lo(.l321_18)(a0)
    fmul.d fa4, fa5, fa4
    fmul.d fa3, fa5, fa3
    lui a0, %hi(.l321_34)
    fld fa2, %lo(.l321_34)(a0)
    fsub.d fa1, fa3, fa5
    fsub.d fa3, fa3, fa1
    fsub.d fa1, fa5, fa3
    fmul.d fa0, fa3, fa2
    lui a0, %hi(.l321_35)
    fld ft0, %lo(.l321_35)(a0)
    fsub.d fa0, fa0, fa4
    fmul.d fa2, fa1, fa2
    fadd.d fa2, fa0, fa2
    fmul.d fa3, fa3, ft0
    lui a0, %hi(.l321_36)
    fld fa0, %lo(.l321_36)(a0)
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
.l321_37:
    fli.d fa5, 0.5
    fmul.d fa5, fs1, fa5
    fround.d fa4, fa5, rdn
    fcvt.d.w fa3, zero
    flt.d a0, fs2, fa3
    feq.d a1, fa5, fa4
    fmv.d fa5, fa0
    bne a0, a1, .l321_38
    fneg.d fa5, fa0
.l321_38:
    flt.d a0, fa5, fa3
    neg a0, a0
    ori a0, a0, 1
    sw a0, 0(s0)
    fneg.d fa1, fs0
    fli.d fa4, 1.0
    fsub.d fa5, fa4, fs0
    fli.d fa2, -1.0
    fadd.d ft0, fa5, fa2
    lui a0, %hi(.l321_28)
    fld fa2, %lo(.l321_28)(a0)
    fsub.d fa1, fa1, ft0
    fsub.d ft0, ft0, fa5
    fadd.d ft0, ft0, fa4
    flt.d a0, fa5, fa2
    fadd.d fa1, fa1, ft0
    beqz a0, .l321_39
    lui a0, %hi(.l321_18)
    fld fa3, %lo(.l321_18)(a0)
    fli.d ft0, 1.0
    fcvt.d.w ft1, zero
.l321_40:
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
    bnez a0, .l321_40
    lui a0, %hi(.l321_33)
    fld fa3, %lo(.l321_33)(a0)
    fmul.d fa3, ft1, fa3
.l321_39:
    lui a0, %hi(.l321_33)
    fld fa2, %lo(.l321_33)(a0)
    lui a0, %hi(.l321_18)
    fld ft0, %lo(.l321_18)(a0)
    fmul.d fa2, fa4, fa2
    fmul.d ft1, fa4, ft0
    lui a0, %hi(.l321_34)
    fld ft2, %lo(.l321_34)(a0)
    fsub.d ft3, ft1, fa4
    fsub.d ft1, ft1, ft3
    fsub.d ft3, fa4, ft1
    fmul.d ft4, ft1, ft2
    lui a0, %hi(.l321_35)
    fld ft5, %lo(.l321_35)(a0)
    fsub.d ft4, ft4, fa2
    fmul.d ft2, ft3, ft2
    fadd.d ft2, ft4, ft2
    fmul.d ft1, ft1, ft5
    lui a0, %hi(.l321_36)
    fld ft4, %lo(.l321_36)(a0)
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
.l321_31:
    fadd.d fa5, fa3, fa5
    fadd.d fs3, fa4, fa5
.l321_5:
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
.l321_3:
    .quad 0x3c90000000000000
.l321_7:
    .quad 0x43b0000000000000
.l321_15:
    .quad 0x3f60000000000000
.l321_17:
    .quad 0x3fe2788cfc6fb619
.l321_18:
    .quad 0x41a0000002000000
.l321_19:
    .quad 0x3fe2788d00000000
.l321_20:
    .quad 0x3e3c824f38000000
.l321_21:
    .quad 0xbc56cb90701fbfab
.l321_22:
    .quad 0x3fc5b40cb100c306
.l321_23:
    .quad 0xbfca8b9c17aa6149
.l321_24:
    .quad 0x3fd151322ac7d848
.l321_25:
    .quad 0xbfd9a4d55beab2d7
.l321_26:
    .quad 0x3fea51a6625307d3
.l321_28:
    .quad 0x402e000000000000
.l321_33:
    .quad 0x400921fb54442d18
.l321_34:
    .quad 0x400921fb58000000
.l321_35:
    .quad 0x3e5dde9740000000
.l321_36:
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
    bnez a1, .l322_0
    fcvt.d.w fa4, zero
    feq.d a0, ft4, fa4
    beqz a0, .l322_1
    fmvh.x.d a0, ft4
    srai a0, a0, 31
    ori a0, a0, 1
    j .l322_0
.l322_1:
    li a0, 1
.l322_0:
    fli.d fa4, inf
    flt.d a1, fa5, fa4
    sw a0, 0(s0)
    beqz a1, .l322_2
    lui a0, %hi(.l322_3)
    fld fa4, %lo(.l322_3)(a0)
    flt.d a0, fa5, fa4
    beqz a0, .l322_4
    fcvt.d.w fa4, zero
    feq.d a0, ft4, fa4
    fli.d fa2, inf
    bnez a0, .l322_5
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    call log
    fmvp.d.x fa5, a0, a1
    fneg.d fa2, fa5
    j .l322_5
.l322_2:
    fmul.d fa2, ft4, ft4
    j .l322_5
.l322_4:
    lui a0, %hi(.l322_6)
    fld fa5, %lo(.l322_6)(a0)
    flt.d a0, fa5, ft4
    beqz a0, .l322_7
    fmv.x.w a0, ft4
    fmvh.x.d a1, ft4
    fsd ft4, 32(sp)
    call log
    fmvp.d.x fa5, a0, a1
    fli.d fa4, -1.0
    fadd.d fa5, fa5, fa4
    fld fa4, 32(sp)
    fmul.d fa2, fa5, fa4
    j .l322_5
.l322_7:
    fcvt.d.w fa5, zero
    flt.d a0, ft4, fa5
    beqz a0, .l322_8
    fround.d fa5, ft4, rdn
    feq.d a0, fa5, ft4
    beqz a0, .l322_9
    li a0, 1
    sw a0, 0(s0)
    fli.d fa2, inf
    j .l322_5
.l322_8:
    fli.d fa5, 1.5
    flt.d a0, ft4, fa5
    fli.d fa5, -1.0
    bnez a0, .l322_10
    fli.d fa5, 2.0
    fneg.d fa5, fa5
.l322_10:
    lui a0, %hi(.l322_11)
    fld fa4, %lo(.l322_11)(a0)
    fadd.d fa5, fa5, ft4
    fabs.d fa3, fa5
    flt.d a0, fa3, fa4
    beqz a0, .l322_12
    lui a0, %hi(.l322_13)
    fld fa4, %lo(.l322_13)(a0)
    lui a0, %hi(.l322_14)
    fld fa3, %lo(.l322_14)(a0)
    fli.d fa2, 1.5
    flt.d a0, ft4, fa2
    fmul.d fa4, fa5, fa4
    fmul.d fa3, fa5, fa3
    fsub.d fa2, fa3, fa5
    fsub.d fa3, fa3, fa2
    lui a1, %hi(.l322_15)
    fld fa2, %lo(.l322_15)(a1)
    lui a1, %hi(.l322_16)
    fld fa1, %lo(.l322_16)(a1)
    fsub.d fa0, fa5, fa3
    fmul.d ft0, fa3, fa2
    fsub.d ft0, ft0, fa4
    fmul.d fa3, fa3, fa1
    fsub.d fa3, ft0, fa3
    fmul.d fa2, fa0, fa2
    lui a1, %hi(.l322_17)
    fld ft0, %lo(.l322_17)(a1)
    fadd.d fa3, fa2, fa3
    fmul.d fa2, fa0, fa1
    fsub.d fa3, fa3, fa2
    fmul.d fa2, fa5, ft0
    fadd.d fa3, fa3, fa2
    fmul.d fa2, fa5, fa5
    lui a1, %hi(.l322_18)
    fld fa1, %lo(.l322_18)(a1)
    lui a1, %hi(.l322_19)
    fld fa0, %lo(.l322_19)(a1)
    lui a1, %hi(.l322_20)
    fld ft0, %lo(.l322_20)(a1)
    fmul.d fa1, fa5, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa5, fa1
    fadd.d fa1, fa1, ft0
    lui a1, %hi(.l322_21)
    fld fa0, %lo(.l322_21)(a1)
    lui a1, %hi(.l322_22)
    fld ft0, %lo(.l322_22)(a1)
    fmul.d fa1, fa5, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa5, fa1
    fadd.d fa1, fa1, ft0
    fmul.d fa2, fa2, fa1
    fsub.d fa3, fa2, fa3
    fsub.d fa1, fa3, fa4
    beqz a0, .l322_23
    fmv.d fa2, fa1
    j .l322_5
.l322_12:
    lui a0, %hi(.l322_24)
    fld ft5, %lo(.l322_24)(a0)
    flt.d a0, ft4, ft5
    fcvt.d.w ft6, zero
    fli.d ft7, 1.0
    fmv.d fa2, ft4
    fmv.d fa5, ft6
    beqz a0, .l322_25
    lui a0, %hi(.l322_14)
    fld fa4, %lo(.l322_14)(a0)
    fli.d fa3, 1.0
    fcvt.d.w fa5, zero
    fmv.d fa2, ft4
    fmv.d ft6, fa5
.l322_26:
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
    bnez a0, .l322_26
.l322_25:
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
    bnez a0, .l322_5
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
    j .l322_27
.l322_9:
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
    beqz a0, .l322_28
    lui a0, %hi(.l322_29)
    fld fa4, %lo(.l322_29)(a0)
    lui a0, %hi(.l322_14)
    fld fa3, %lo(.l322_14)(a0)
    fli.d fa2, 0.5
    fsub.d fa5, fa2, fa5
    fmul.d fa4, fa5, fa4
    fmul.d fa3, fa5, fa3
    lui a0, %hi(.l322_30)
    fld fa2, %lo(.l322_30)(a0)
    fsub.d fa1, fa3, fa5
    fsub.d fa3, fa3, fa1
    fsub.d fa1, fa5, fa3
    fmul.d fa0, fa3, fa2
    lui a0, %hi(.l322_31)
    fld ft0, %lo(.l322_31)(a0)
    fsub.d fa0, fa0, fa4
    fmul.d fa2, fa1, fa2
    fadd.d fa2, fa0, fa2
    fmul.d fa3, fa3, ft0
    lui a0, %hi(.l322_32)
    fld fa0, %lo(.l322_32)(a0)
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
    j .l322_33
.l322_23:
    fcvt.d.w fa2, zero
    feq.d a0, fa5, fa2
    bnez a0, .l322_5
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
    j .l322_5
.l322_28:
    lui a0, %hi(.l322_29)
    fld fa4, %lo(.l322_29)(a0)
    lui a0, %hi(.l322_14)
    fld fa3, %lo(.l322_14)(a0)
    fmul.d fa4, fa5, fa4
    fmul.d fa3, fa5, fa3
    lui a0, %hi(.l322_30)
    fld fa2, %lo(.l322_30)(a0)
    fsub.d fa1, fa3, fa5
    fsub.d fa3, fa3, fa1
    fsub.d fa1, fa5, fa3
    fmul.d fa0, fa3, fa2
    lui a0, %hi(.l322_31)
    fld ft0, %lo(.l322_31)(a0)
    fsub.d fa0, fa0, fa4
    fmul.d fa2, fa1, fa2
    fadd.d fa2, fa0, fa2
    fmul.d fa3, fa3, ft0
    lui a0, %hi(.l322_32)
    fld fa0, %lo(.l322_32)(a0)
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
.l322_33:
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
    bne a0, a1, .l322_34
    fneg.d fa4, fa5
.l322_34:
    flt.d a0, fa4, fa1
    neg a0, a0
    ori a0, a0, 1
    sw a0, 0(s0)
    fneg.d fa3, fa0
    fli.d fa2, 1.0
    fsub.d fa4, fa2, fa0
    fli.d fa0, -1.0
    fadd.d ft0, fa4, fa0
    lui a0, %hi(.l322_24)
    fld fa0, %lo(.l322_24)(a0)
    fsub.d fa3, fa3, ft0
    fsub.d ft0, ft0, fa4
    fadd.d ft0, ft0, fa2
    flt.d a0, fa4, fa0
    fadd.d fa3, fa3, ft0
    beqz a0, .l322_35
    lui a0, %hi(.l322_14)
    fld fa1, %lo(.l322_14)(a0)
    fli.d ft0, 1.0
    fcvt.d.w ft1, zero
.l322_36:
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
    bnez a0, .l322_36
    lui a0, %hi(.l322_29)
    fld fa1, %lo(.l322_29)(a0)
    fmul.d fa1, ft1, fa1
.l322_35:
    lui a0, %hi(.l322_29)
    fld fa0, %lo(.l322_29)(a0)
    lui a0, %hi(.l322_14)
    fld ft0, %lo(.l322_14)(a0)
    fmul.d fa0, fa2, fa0
    fmul.d ft1, fa2, ft0
    lui a0, %hi(.l322_30)
    fld ft2, %lo(.l322_30)(a0)
    fsub.d ft3, ft1, fa2
    fsub.d ft1, ft1, ft3
    fsub.d ft3, fa2, ft1
    fmul.d ft4, ft1, ft2
    lui a0, %hi(.l322_31)
    fld ft5, %lo(.l322_31)(a0)
    fsub.d ft4, ft4, fa0
    fmul.d ft2, ft3, ft2
    fadd.d ft2, ft4, ft2
    fmul.d ft1, ft1, ft5
    lui a0, %hi(.l322_32)
    fld ft4, %lo(.l322_32)(a0)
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
.l322_27:
    fadd.d fa2, fa5, fa4
.l322_5:
    fmv.x.w a0, fa2
    fmvh.x.d a1, fa2
    lw ra, 108(sp)
    lw s0, 104(sp)
    addi sp, sp, 112
    ret
    .section .rodata
    .balign 8
.l322_3:
    .quad 0x3c90000000000000
.l322_6:
    .quad 0x43b0000000000000
.l322_11:
    .quad 0x3f60000000000000
.l322_13:
    .quad 0x3fe2788cfc6fb619
.l322_14:
    .quad 0x41a0000002000000
.l322_15:
    .quad 0x3fe2788d00000000
.l322_16:
    .quad 0x3e3c824f38000000
.l322_17:
    .quad 0xbc56cb90701fbfab
.l322_18:
    .quad 0x3fc5b40cb100c306
.l322_19:
    .quad 0xbfca8b9c17aa6149
.l322_20:
    .quad 0x3fd151322ac7d848
.l322_21:
    .quad 0xbfd9a4d55beab2d7
.l322_22:
    .quad 0x3fea51a6625307d3
.l322_24:
    .quad 0x402e000000000000
.l322_29:
    .quad 0x400921fb54442d18
.l322_30:
    .quad 0x400921fb58000000
.l322_31:
    .quad 0x3e5dde9740000000
.l322_32:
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
    bgez a0, .l333_0
    addi sp, sp, -16
    sw ra, 12(sp)
    fcvt.d.w fa1, zero
    fmv.d fa0, fa5
    call __lasm_log
    lw ra, 12(sp)
    addi sp, sp, 16
    j .l333_1
.l333_0:
    fmv.w.x fa4, zero
    feq.s a0, fa0, fa4
    flt.s a1, fa0, fa4
    fli.d fa0, nan
    bnez a1, .l333_2
    fmv.d fa0, fa5
.l333_2:
    beqz a0, .l333_1
    fli.d fa5, inf
    fneg.d fa0, fa5
.l333_1:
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
    bnez a0, .l397_0
    feq.d a0, fa4, fa4
    bnez a0, .l397_0
    feq.d a0, fa0, fa0
    fsub.d ft4, fa0, fa0
    feq.d a1, ft4, ft4
    xori a1, a1, 1
    and a0, a0, a1
    feq.d a1, fa1, fa1
    beqz a0, .l397_1
    fsub.d ft4, fa1, fa1
    j .l397_2
.l397_1:
    li a2, 1
    beqz a1, .l397_3
    fsub.d ft4, fa1, fa1
    feq.d a3, ft4, ft4
    bnez a3, .l397_3
.l397_2:
    feq.d a2, ft4, ft4
    xori a2, a2, 1
    and a1, a1, a2
    feq.d a2, fa2, fa2
    fcvt.d.w ft6, zero
    bnez a2, .l397_4
    fsgnj.d fa2, ft6, fa2
.l397_4:
    fcvt.d.wu ft4, a0
    feq.d a0, fa3, fa3
    fcvt.d.wu ft5, a1
    bnez a0, .l397_5
    fsgnj.d fa3, ft6, fa3
.l397_5:
    li a2, 0
    fsgnj.d fa0, ft4, fa0
    fsgnj.d fa1, ft5, fa1
.l397_3:
    feq.d a0, fa2, fa2
    fsub.d ft4, fa2, fa2
    feq.d a1, fa3, fa3
    feq.d a3, ft4, ft4
    beqz a0, .l397_6
    bnez a3, .l397_6
    fsub.d ft4, fa3, fa3
    j .l397_7
.l397_6:
    beqz a1, .l397_8
    fsub.d ft4, fa3, fa3
    feq.d a4, ft4, ft4
    bnez a4, .l397_8
.l397_7:
    fcvt.d.w fa4, zero
    xori a2, a3, 1
    fmv.d fa5, fa4
    beqz a1, .l397_9
    feq.d a1, ft4, ft4
    xori a1, a1, 1
    fcvt.d.w fa5, a1
.l397_9:
    feq.d a1, fa0, fa0
    and a0, a0, a2
    bnez a1, .l397_10
    fsgnj.d fa0, fa4, fa0
.l397_10:
    feq.d a1, fa1, fa1
    fcvt.d.w ft0, a0
    bnez a1, .l397_11
    fsgnj.d fa1, fa4, fa1
.l397_11:
    fsgnj.d fa2, ft0, fa2
.l397_12:
    fsgnj.d fa3, fa5, fa3
.l397_13:
    fmul.d fa5, fa2, fa0
    fmul.d fa4, fa3, fa1
    fsub.d fa5, fa5, fa4
    fli.d fa4, inf
    fmul.d fa5, fa5, fa4
    fmul.d fa3, fa3, fa0
    fmul.d fa2, fa2, fa1
    fadd.d fa3, fa2, fa3
    fmul.d fa4, fa3, fa4
.l397_0:
    fmv.d fa0, fa5
    fmv.d fa1, fa4
    ret
.l397_8:
    beqz a2, .l397_13
    feq.d a2, ft3, ft3
    beqz a2, .l397_14
    fsub.d ft3, ft3, ft3
    feq.d a2, ft3, ft3
    beqz a2, .l397_15
.l397_14:
    feq.d a2, ft2, ft2
    beqz a2, .l397_16
    fsub.d ft2, ft2, ft2
    feq.d a2, ft2, ft2
    beqz a2, .l397_15
.l397_16:
    feq.d a2, ft1, ft1
    beqz a2, .l397_17
    fsub.d ft1, ft1, ft1
    feq.d a2, ft1, ft1
    beqz a2, .l397_15
.l397_17:
    feq.d a2, ft0, ft0
    beqz a2, .l397_0
    fsub.d ft0, ft0, ft0
    feq.d a2, ft0, ft0
    bnez a2, .l397_0
.l397_15:
    feq.d a2, fa0, fa0
    fcvt.d.w fa5, zero
    bnez a2, .l397_18
    fsgnj.d fa0, fa5, fa0
.l397_18:
    feq.d a2, fa1, fa1
    beqz a2, .l397_19
    beqz a0, .l397_20
.l397_21:
    beqz a1, .l397_12
    j .l397_13
.l397_19:
    fsgnj.d fa1, fa5, fa1
    bnez a0, .l397_21
.l397_20:
    fsgnj.d fa2, fa5, fa2
    beqz a1, .l397_12
    j .l397_13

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
    bnez a1, .l398_0
    feq.d a1, fa0, fa0
    bnez a1, .l398_0
    feq.d a1, fa2, fa2
    fsub.d ft4, fa2, fa2
    feq.d a2, ft4, ft4
    xori a2, a2, 1
    and a1, a1, a2
    feq.d a2, fa4, fa4
    beqz a1, .l398_1
    fsub.d ft4, fa4, fa4
    j .l398_2
.l398_1:
    li a3, 1
    beqz a2, .l398_3
    fsub.d ft4, fa4, fa4
    feq.d a4, ft4, ft4
    bnez a4, .l398_3
.l398_2:
    feq.d a3, ft4, ft4
    xori a3, a3, 1
    and a2, a2, a3
    feq.d a3, fa3, fa3
    fcvt.d.w ft6, zero
    bnez a3, .l398_4
    fsgnj.d fa3, ft6, fa3
.l398_4:
    fcvt.d.wu ft4, a1
    feq.d a1, fa5, fa5
    fcvt.d.wu ft5, a2
    bnez a1, .l398_5
    fsgnj.d fa5, ft6, fa5
.l398_5:
    li a3, 0
    fsgnj.d fa2, ft4, fa2
    fsgnj.d fa4, ft5, fa4
.l398_3:
    feq.d a1, fa3, fa3
    fsub.d ft4, fa3, fa3
    feq.d a2, fa5, fa5
    feq.d a4, ft4, ft4
    beqz a1, .l398_6
    bnez a4, .l398_6
    fsub.d ft4, fa5, fa5
    j .l398_7
.l398_6:
    beqz a2, .l398_8
    fsub.d ft4, fa5, fa5
    feq.d a5, ft4, ft4
    bnez a5, .l398_8
.l398_7:
    fcvt.d.w fa0, zero
    xori a3, a4, 1
    fmv.d fa1, fa0
    beqz a2, .l398_9
    feq.d a2, ft4, ft4
    xori a2, a2, 1
    fcvt.d.w fa1, a2
.l398_9:
    feq.d a2, fa2, fa2
    and a1, a1, a3
    bnez a2, .l398_10
    fsgnj.d fa2, fa0, fa2
.l398_10:
    feq.d a2, fa4, fa4
    fcvt.d.w ft0, a1
    bnez a2, .l398_11
    fsgnj.d fa4, fa0, fa4
.l398_11:
    fsgnj.d fa3, ft0, fa3
.l398_12:
    fsgnj.d fa5, fa1, fa5
.l398_13:
    fmul.d fa1, fa3, fa2
    fmul.d fa0, fa5, fa4
    fsub.d fa1, fa1, fa0
    fli.d fa0, inf
    fmul.d fa1, fa1, fa0
    fmul.d fa5, fa5, fa2
    fmul.d fa4, fa3, fa4
    fadd.d fa5, fa4, fa5
    fmul.d fa0, fa5, fa0
.l398_0:
    fsd fa1, 0(a0)
    fsd fa0, 8(a0)
    ret
.l398_8:
    beqz a3, .l398_13
    feq.d a3, ft3, ft3
    beqz a3, .l398_14
    fsub.d ft3, ft3, ft3
    feq.d a3, ft3, ft3
    beqz a3, .l398_15
.l398_14:
    feq.d a3, ft2, ft2
    beqz a3, .l398_16
    fsub.d ft2, ft2, ft2
    feq.d a3, ft2, ft2
    beqz a3, .l398_15
.l398_16:
    feq.d a3, ft1, ft1
    beqz a3, .l398_17
    fsub.d ft1, ft1, ft1
    feq.d a3, ft1, ft1
    beqz a3, .l398_15
.l398_17:
    feq.d a3, ft0, ft0
    beqz a3, .l398_0
    fsub.d ft0, ft0, ft0
    feq.d a3, ft0, ft0
    bnez a3, .l398_0
.l398_15:
    feq.d a3, fa2, fa2
    fcvt.d.w fa1, zero
    bnez a3, .l398_18
    fsgnj.d fa2, fa1, fa2
.l398_18:
    feq.d a3, fa4, fa4
    beqz a3, .l398_19
    beqz a1, .l398_20
.l398_21:
    beqz a2, .l398_12
    j .l398_13
.l398_19:
    fsgnj.d fa4, fa1, fa4
    bnez a1, .l398_21
.l398_20:
    fsgnj.d fa3, fa1, fa3
    beqz a2, .l398_12
    j .l398_13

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
    bnez a0, .l399_0
    fmv.d fa0, fs2
    j .l399_1
.l399_0:
    fneg.d fa0, fs2
.l399_1:
    flt.d a0, fs3, fa5
    bnez a0, .l399_2
    fmv.d fa4, fs3
    j .l399_3
.l399_2:
    fneg.d fa4, fs3
.l399_3:
    flt.d a0, fs1, fa5
    bnez a0, .l399_4
    fmv.d fs6, fs1
    j .l399_5
.l399_4:
    fneg.d fs6, fs1
.l399_5:
    flt.d a0, fs0, fa5
    bnez a0, .l399_6
    fmv.d fs7, fs0
    j .l399_7
.l399_6:
    fneg.d fs7, fs0
.l399_7:
    sw zero, 4(sp)
    flt.d a0, fa4, fa0
    sw zero, 0(sp)
    bnez a0, .l399_8
    fmv.d fa0, fa4
.l399_8:
    flt.d a0, fa0, fa5
    flt.d a1, fa5, fa0
    or a0, a1, a0
    fmv.d fs4, fs3
    fmv.d fs5, fs2
    beqz a0, .l399_9
    fsub.d fa5, fa0, fa0
    feq.d a0, fa5, fa5
    fmv.d fs4, fs3
    fmv.d fs5, fs2
    beqz a0, .l399_9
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
.l399_9:
    flt.d a0, fs7, fs6
    bnez a0, .l399_10
    fmv.d fs6, fs7
.l399_10:
    fcvt.d.w fa5, zero
    flt.d a0, fs6, fa5
    flt.d a1, fa5, fs6
    or a0, a1, a0
    beqz a0, .l399_11
    fsub.d fa5, fs6, fs6
    feq.d a0, fa5, fa5
    beqz a0, .l399_11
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
.l399_11:
    fmul.d fa5, fs5, fs5
    fmul.d fa4, fs4, fs4
    fadd.d fs7, fa4, fa5
    fcvt.d.w fa5, zero
    feq.d a0, fs7, fa5
    bnez a0, .l399_12
    fsub.d fa5, fs1, fs1
    feq.d a1, fa5, fa5
    fsub.d fa5, fs0, fs0
    feq.d a0, fa5, fa5
    beqz a1, .l399_13
    bnez a0, .l399_12
.l399_13:
    fcvt.d.w fa5, zero
    beqz a1, .l399_14
    fsgnj.d fs1, fa5, fs1
.l399_14:
    beqz a0, .l399_15
    fcvt.d.w fa5, zero
    fsgnj.d fs0, fa5, fs0
.l399_15:
    fmv.d fs4, fs3
    fmv.d fs5, fs2
.l399_12:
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
    bnez a0, .l399_16
    feq.d a0, fa1, fa1
    bnez a0, .l399_16
    fcvt.d.w fa5, zero
    feq.d a0, fs7, fa5
    feq.d a1, fs0, fs0
    feq.d a2, fs1, fs1
    beqz a0, .l399_17
    bnez a1, .l399_18
    bnez a2, .l399_18
.l399_17:
    fsub.d fa5, fs1, fs1
    feq.d a0, fa5, fa5
    beqz a2, .l399_19
    bnez a0, .l399_19
    fsub.d fa5, fs5, fs5
    feq.d a3, fa5, fa5
    bnez a3, .l399_20
    j .l399_21
.l399_19:
    fsub.d fa5, fs5, fs5
    feq.d a3, fa5, fa5
    and a3, a3, a1
    beqz a3, .l399_21
    fsub.d fa4, fs0, fs0
    feq.d a3, fa4, fa4
    bnez a3, .l399_21
.l399_20:
    fsub.d fa5, fs4, fs4
    feq.d a3, fa5, fa5
    beqz a3, .l399_22
    xori a0, a0, 1
    and a0, a2, a0
    fcvt.d.w fa5, a0
    fsgnj.d fa5, fa5, fs1
    fcvt.d.w fa4, zero
    beqz a1, .l399_23
    fsub.d fa4, fs0, fs0
    feq.d a0, fa4, fa4
    xori a0, a0, 1
    fcvt.d.w fa4, a0
.l399_23:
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
    j .l399_16
.l399_18:
    fli.d fa5, inf
    fsgnj.d fa5, fa5, fs5
    fmul.d fs6, fa5, fs1
    fmul.d fa1, fa5, fs0
    j .l399_16
.l399_22:
    fsub.d fa5, fs5, fs5
.l399_21:
    feq.d a2, fs5, fs5
    feq.d a1, fs4, fs4
    feq.d a3, fa5, fa5
    beqz a2, .l399_24
    beqz a3, .l399_25
.l399_24:
    fsub.d fa5, fs4, fs4
    feq.d a4, fa5, fa5
    bnez a4, .l399_16
    and a0, a0, a1
.l399_25:
    beqz a0, .l399_16
    fsub.d fa5, fs0, fs0
    feq.d a0, fa5, fa5
    beqz a0, .l399_16
    xori a0, a3, 1
    and a0, a2, a0
    fcvt.d.w fa4, a0
    fcvt.d.w fa5, zero
    fsgnj.d fa4, fa4, fs5
    fmv.d fa3, fa5
    beqz a1, .l399_26
    fsub.d fa3, fs4, fs4
    feq.d a0, fa3, fa3
    xori a0, a0, 1
    fcvt.d.w fa3, a0
.l399_26:
    fsgnj.d fa3, fa3, fs4
    fmul.d fa2, fs1, fa4
    fmul.d fa1, fs0, fa3
    fadd.d fa2, fa1, fa2
    fmul.d fs6, fa2, fa5
    fmul.d fa4, fs0, fa4
    fmul.d fa3, fs1, fa3
    fsub.d fa4, fa4, fa3
    fmul.d fa1, fa4, fa5
.l399_16:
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
    bnez a5, .l400_0
    fmv.d fa5, fa0
    j .l400_1
.l400_0:
    fneg.d fa5, fa0
.l400_1:
    flt.d a0, ft0, fa4
    fmvp.d.x fa1, a1, a2
    bnez a0, .l400_2
    fmv.d fa3, ft0
    j .l400_3
.l400_2:
    fneg.d fa3, ft0
.l400_3:
    flt.d a0, fa1, fa4
    fmvp.d.x fa2, a3, a4
    bnez a0, .l400_4
    fmv.d ft3, fa1
    j .l400_5
.l400_4:
    fneg.d ft3, fa1
.l400_5:
    flt.d a0, fa2, fa4
    bnez a0, .l400_6
    fmv.d ft4, fa2
    j .l400_7
.l400_6:
    fneg.d ft4, fa2
.l400_7:
    sw zero, 68(sp)
    flt.d a0, fa3, fa5
    sw zero, 64(sp)
    bnez a0, .l400_8
    fmv.d fa5, fa3
.l400_8:
    flt.d a0, fa5, fa4
    flt.d a1, fa4, fa5
    or a0, a1, a0
    fmv.d ft1, ft0
    fmv.d fa3, fa0
    fsd fa0, 16(sp)
    fsd ft0, 8(sp)
    fsd fa2, 48(sp)
    fsd fa1, 56(sp)
    beqz a0, .l400_9
    fsub.d fa4, fa5, fa5
    feq.d a0, fa4, fa4
    fmv.d ft1, ft0
    fmv.d fa3, fa0
    beqz a0, .l400_9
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
.l400_9:
    flt.d a0, ft4, ft3
    bnez a0, .l400_10
    fmv.d ft3, ft4
.l400_10:
    fcvt.d.w fa5, zero
    flt.d a0, ft3, fa5
    flt.d a1, fa5, ft3
    or a0, a1, a0
    beqz a0, .l400_11
    fsub.d fa5, ft3, ft3
    feq.d a0, fa5, fa5
    beqz a0, .l400_11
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
.l400_11:
    fmul.d fa5, fa3, fa3
    fmul.d fa4, ft1, ft1
    fadd.d fa4, fa4, fa5
    fcvt.d.w fa5, zero
    fsd fa4, 32(sp)
    feq.d a0, fa4, fa5
    bnez a0, .l400_12
    fld fa4, 56(sp)
    fsub.d fa5, fa4, fa4
    feq.d a1, fa5, fa5
    fsub.d fa5, fa2, fa2
    feq.d a0, fa5, fa5
    beqz a1, .l400_13
    bnez a0, .l400_14
.l400_13:
    fcvt.d.w fa5, zero
    beqz a1, .l400_15
    fsgnj.d fa4, fa5, fa4
.l400_15:
    beqz a0, .l400_16
    fcvt.d.w fa5, zero
    fsgnj.d fa2, fa5, fa2
.l400_16:
    fmv.d ft1, ft0
    fmv.d fa3, fa0
    j .l400_14
.l400_12:
    fld fa4, 56(sp)
.l400_14:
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
    bnez a2, .l400_17
    feq.d a0, fa5, fa5
    bnez a0, .l400_17
    fcvt.d.w fa4, zero
    fld fa3, 32(sp)
    feq.d a0, fa3, fa4
    fld fa0, 48(sp)
    feq.d a1, fa0, fa0
    fld ft0, 56(sp)
    feq.d a2, ft0, ft0
    beqz a0, .l400_18
    bnez a1, .l400_19
    bnez a2, .l400_19
.l400_18:
    fsub.d fa4, ft0, ft0
    feq.d a0, fa4, fa4
    fld fa1, 40(sp)
    beqz a2, .l400_20
    bnez a0, .l400_20
    fsub.d fa4, fa1, fa1
    feq.d a3, fa4, fa4
    fld fa2, 24(sp)
    bnez a3, .l400_21
    j .l400_22
.l400_20:
    fsub.d fa4, fa1, fa1
    feq.d a3, fa4, fa4
    and a3, a3, a1
    fld fa2, 24(sp)
    beqz a3, .l400_22
    fsub.d fa3, fa0, fa0
    feq.d a3, fa3, fa3
    bnez a3, .l400_22
.l400_21:
    fsub.d fa4, fa2, fa2
    feq.d a3, fa4, fa4
    beqz a3, .l400_23
    xori a0, a0, 1
    and a0, a2, a0
    fcvt.d.w fa5, a0
    fsgnj.d fa5, fa5, ft0
    fcvt.d.w fa4, zero
    beqz a1, .l400_24
    fsub.d fa4, fa0, fa0
    feq.d a0, fa4, fa4
    xori a0, a0, 1
    fcvt.d.w fa4, a0
.l400_24:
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
    j .l400_17
.l400_19:
    fli.d fa5, inf
    fld fa4, 40(sp)
    fsgnj.d fa5, fa5, fa4
    fmul.d ft1, fa5, ft0
    fmul.d fa5, fa5, fa0
    j .l400_17
.l400_23:
    fsub.d fa4, fa1, fa1
.l400_22:
    feq.d a2, fa1, fa1
    feq.d a1, fa2, fa2
    feq.d a3, fa4, fa4
    beqz a2, .l400_25
    beqz a3, .l400_26
.l400_25:
    fsub.d fa4, fa2, fa2
    feq.d a4, fa4, fa4
    bnez a4, .l400_17
    and a0, a0, a1
.l400_26:
    beqz a0, .l400_17
    fsub.d fa4, fa0, fa0
    feq.d a0, fa4, fa4
    beqz a0, .l400_17
    xori a0, a3, 1
    and a0, a2, a0
    fcvt.d.w fa4, a0
    fcvt.d.w fa5, zero
    fsgnj.d fa4, fa4, fa1
    fmv.d fa3, fa5
    beqz a1, .l400_27
    fsub.d fa3, fa2, fa2
    feq.d a0, fa3, fa3
    xori a0, a0, 1
    fcvt.d.w fa3, a0
.l400_27:
    fsgnj.d fa3, fa3, fa2
    fmul.d fa2, ft0, fa4
    fmul.d fa1, fa0, fa3
    fadd.d fa2, fa1, fa2
    fmul.d ft1, fa2, fa5
    fmul.d fa4, fa0, fa4
    fmul.d fa3, ft0, fa3
    fsub.d fa4, fa4, fa3
    fmul.d fa5, fa4, fa5
.l400_17:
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
    bnez a0, .l401_0
    feq.s a0, fa4, fa4
    bnez a0, .l401_0
    feq.s a0, fa0, fa0
    fsub.s ft4, fa0, fa0
    feq.s a1, ft4, ft4
    xori a1, a1, 1
    and a0, a0, a1
    feq.s a1, fa1, fa1
    beqz a0, .l401_1
    fsub.s ft4, fa1, fa1
    j .l401_2
.l401_1:
    li a2, 1
    beqz a1, .l401_3
    fsub.s ft4, fa1, fa1
    feq.s a3, ft4, ft4
    bnez a3, .l401_3
.l401_2:
    feq.s a2, ft4, ft4
    xori a2, a2, 1
    and a1, a1, a2
    feq.s a2, fa2, fa2
    fmv.w.x ft6, zero
    bnez a2, .l401_4
    fsgnj.s fa2, ft6, fa2
.l401_4:
    fcvt.s.wu ft4, a0
    feq.s a0, fa3, fa3
    fcvt.s.wu ft5, a1
    bnez a0, .l401_5
    fsgnj.s fa3, ft6, fa3
.l401_5:
    li a2, 0
    fsgnj.s fa0, ft4, fa0
    fsgnj.s fa1, ft5, fa1
.l401_3:
    feq.s a0, fa2, fa2
    fsub.s ft4, fa2, fa2
    feq.s a1, fa3, fa3
    feq.s a3, ft4, ft4
    beqz a0, .l401_6
    bnez a3, .l401_6
    fsub.s ft4, fa3, fa3
    j .l401_7
.l401_6:
    beqz a1, .l401_8
    fsub.s ft4, fa3, fa3
    feq.s a4, ft4, ft4
    bnez a4, .l401_8
.l401_7:
    fmv.w.x fa4, zero
    xori a2, a3, 1
    fmv.s fa5, fa4
    beqz a1, .l401_9
    feq.s a1, ft4, ft4
    xori a1, a1, 1
    fcvt.s.w fa5, a1
.l401_9:
    feq.s a1, fa0, fa0
    and a0, a0, a2
    bnez a1, .l401_10
    fsgnj.s fa0, fa4, fa0
.l401_10:
    feq.s a1, fa1, fa1
    fcvt.s.w ft0, a0
    bnez a1, .l401_11
    fsgnj.s fa1, fa4, fa1
.l401_11:
    fsgnj.s fa2, ft0, fa2
.l401_12:
    fsgnj.s fa3, fa5, fa3
.l401_13:
    fmul.s fa5, fa2, fa0
    fmul.s fa4, fa3, fa1
    fsub.s fa5, fa5, fa4
    fli.s fa4, inf
    fmul.s fa5, fa5, fa4
    fmul.s fa3, fa3, fa0
    fmul.s fa2, fa2, fa1
    fadd.s fa3, fa2, fa3
    fmul.s fa4, fa3, fa4
.l401_0:
    fmv.s fa0, fa5
    fmv.s fa1, fa4
    ret
.l401_8:
    beqz a2, .l401_13
    feq.s a2, ft3, ft3
    beqz a2, .l401_14
    fsub.s ft3, ft3, ft3
    feq.s a2, ft3, ft3
    beqz a2, .l401_15
.l401_14:
    feq.s a2, ft2, ft2
    beqz a2, .l401_16
    fsub.s ft2, ft2, ft2
    feq.s a2, ft2, ft2
    beqz a2, .l401_15
.l401_16:
    feq.s a2, ft1, ft1
    beqz a2, .l401_17
    fsub.s ft1, ft1, ft1
    feq.s a2, ft1, ft1
    beqz a2, .l401_15
.l401_17:
    feq.s a2, ft0, ft0
    beqz a2, .l401_0
    fsub.s ft0, ft0, ft0
    feq.s a2, ft0, ft0
    bnez a2, .l401_0
.l401_15:
    feq.s a2, fa0, fa0
    fmv.w.x fa5, zero
    bnez a2, .l401_18
    fsgnj.s fa0, fa5, fa0
.l401_18:
    feq.s a2, fa1, fa1
    beqz a2, .l401_19
    beqz a0, .l401_20
.l401_21:
    beqz a1, .l401_12
    j .l401_13
.l401_19:
    fsgnj.s fa1, fa5, fa1
    bnez a0, .l401_21
.l401_20:
    fsgnj.s fa2, fa5, fa2
    beqz a1, .l401_12
    j .l401_13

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
    bnez a0, .l402_0
    feq.s a0, fa0, fa0
    bnez a0, .l402_0
    feq.s a0, fa2, fa2
    fsub.s ft4, fa2, fa2
    feq.s a1, ft4, ft4
    xori a1, a1, 1
    and a0, a0, a1
    feq.s a1, fa4, fa4
    beqz a0, .l402_1
    fsub.s ft4, fa4, fa4
    j .l402_2
.l402_1:
    li a2, 1
    beqz a1, .l402_3
    fsub.s ft4, fa4, fa4
    feq.s a3, ft4, ft4
    bnez a3, .l402_3
.l402_2:
    feq.s a2, ft4, ft4
    xori a2, a2, 1
    and a1, a1, a2
    feq.s a2, fa3, fa3
    fmv.w.x ft6, zero
    bnez a2, .l402_4
    fsgnj.s fa3, ft6, fa3
.l402_4:
    fcvt.s.wu ft4, a0
    feq.s a0, fa5, fa5
    fcvt.s.wu ft5, a1
    bnez a0, .l402_5
    fsgnj.s fa5, ft6, fa5
.l402_5:
    li a2, 0
    fsgnj.s fa2, ft4, fa2
    fsgnj.s fa4, ft5, fa4
.l402_3:
    feq.s a0, fa3, fa3
    fsub.s ft4, fa3, fa3
    feq.s a1, fa5, fa5
    feq.s a3, ft4, ft4
    beqz a0, .l402_6
    bnez a3, .l402_6
    fsub.s ft4, fa5, fa5
    j .l402_7
.l402_6:
    beqz a1, .l402_8
    fsub.s ft4, fa5, fa5
    feq.s a4, ft4, ft4
    bnez a4, .l402_8
.l402_7:
    fmv.w.x fa0, zero
    xori a2, a3, 1
    fmv.s fa1, fa0
    beqz a1, .l402_9
    feq.s a1, ft4, ft4
    xori a1, a1, 1
    fcvt.s.w fa1, a1
.l402_9:
    feq.s a1, fa2, fa2
    and a0, a0, a2
    bnez a1, .l402_10
    fsgnj.s fa2, fa0, fa2
.l402_10:
    feq.s a1, fa4, fa4
    fcvt.s.w ft0, a0
    bnez a1, .l402_11
    fsgnj.s fa4, fa0, fa4
.l402_11:
    fsgnj.s fa3, ft0, fa3
.l402_12:
    fsgnj.s fa5, fa1, fa5
.l402_13:
    fmul.s fa1, fa3, fa2
    fmul.s fa0, fa5, fa4
    fsub.s fa1, fa1, fa0
    fli.s fa0, inf
    fmul.s fa1, fa1, fa0
    fmul.s fa5, fa5, fa2
    fmul.s fa4, fa3, fa4
    fadd.s fa5, fa4, fa5
    fmul.s fa0, fa5, fa0
.l402_0:
    fmv.x.w a0, fa1
    fmv.x.w a1, fa0
    ret
.l402_8:
    beqz a2, .l402_13
    feq.s a2, ft3, ft3
    beqz a2, .l402_14
    fsub.s ft3, ft3, ft3
    feq.s a2, ft3, ft3
    beqz a2, .l402_15
.l402_14:
    feq.s a2, ft2, ft2
    beqz a2, .l402_16
    fsub.s ft2, ft2, ft2
    feq.s a2, ft2, ft2
    beqz a2, .l402_15
.l402_16:
    feq.s a2, ft1, ft1
    beqz a2, .l402_17
    fsub.s ft1, ft1, ft1
    feq.s a2, ft1, ft1
    beqz a2, .l402_15
.l402_17:
    feq.s a2, ft0, ft0
    beqz a2, .l402_0
    fsub.s ft0, ft0, ft0
    feq.s a2, ft0, ft0
    bnez a2, .l402_0
.l402_15:
    feq.s a2, fa2, fa2
    fmv.w.x fa1, zero
    bnez a2, .l402_18
    fsgnj.s fa2, fa1, fa2
.l402_18:
    feq.s a2, fa4, fa4
    beqz a2, .l402_19
    beqz a0, .l402_20
.l402_21:
    beqz a1, .l402_12
    j .l402_13
.l402_19:
    fsgnj.s fa4, fa1, fa4
    bnez a0, .l402_21
.l402_20:
    fsgnj.s fa3, fa1, fa3
    beqz a1, .l402_12
    j .l402_13

__lasm_divsc3:
    fmul.s fa5, fa2, fa2
    fmul.s fa4, fa3, fa3
    fadd.s fa4, fa5, fa4
    fmv.w.x ft0, zero
    feq.s a0, fa4, ft0
    bnez a0, .l403_0
    fsub.s fa5, fa0, fa0
    fsub.s ft1, fa1, fa1
    feq.s a1, ft1, ft1
    feq.s a2, fa5, fa5
    and a3, a2, a1
    beqz a3, .l403_1
.l403_0:
    fmul.s fa5, fa0, fa2
    fmul.s ft1, fa1, fa3
    fadd.s fa5, ft1, fa5
    fdiv.s fa5, fa5, fa4
    fmul.s ft1, fa1, fa2
    fmul.s ft2, fa0, fa3
    fsub.s ft1, ft1, ft2
    feq.s a1, fa5, fa5
    fdiv.s fa4, ft1, fa4
    bnez a1, .l403_2
    feq.s a1, fa4, fa4
    bnez a1, .l403_2
    feq.s a1, fa1, fa1
    feq.s a2, fa0, fa0
    beqz a0, .l403_3
    bnez a1, .l403_4
    bnez a2, .l403_4
.l403_3:
    fsub.s ft1, fa0, fa0
    feq.s a0, ft1, ft1
    beqz a2, .l403_5
    bnez a0, .l403_5
    fsub.s ft1, fa2, fa2
    feq.s a3, ft1, ft1
    bnez a3, .l403_6
    j .l403_7
.l403_5:
    fsub.s ft1, fa2, fa2
    feq.s a3, ft1, ft1
    and a3, a3, a1
    beqz a3, .l403_7
    fsub.s ft2, fa1, fa1
    feq.s a3, ft2, ft2
    bnez a3, .l403_7
.l403_6:
    fsub.s ft1, fa3, fa3
    feq.s a3, ft1, ft1
    beqz a3, .l403_8
    xori a0, a0, 1
    and a0, a2, a0
    fcvt.s.w fa5, a0
    fsgnj.s fa4, fa5, fa0
    beqz a1, .l403_9
    fsub.s fa5, fa1, fa1
    feq.s a0, fa5, fa5
    xori a0, a0, 1
    fcvt.s.w ft0, a0
.l403_9:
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
    j .l403_2
.l403_4:
    fli.s fa5, inf
    fsgnj.s fa4, fa5, fa2
    fmul.s fa5, fa4, fa0
    fmul.s fa4, fa4, fa1
    j .l403_2
.l403_1:
    fmv.w.x fa5, zero
    beqz a2, .l403_10
    fsgnj.s fa0, fa5, fa0
.l403_10:
    beqz a1, .l403_0
    fsgnj.s fa1, fa5, fa1
    j .l403_0
.l403_8:
    fsub.s ft1, fa2, fa2
.l403_7:
    feq.s a2, fa2, fa2
    feq.s a1, fa3, fa3
    feq.s a3, ft1, ft1
    beqz a2, .l403_11
    beqz a3, .l403_12
.l403_11:
    fsub.s ft0, fa3, fa3
    feq.s a4, ft0, ft0
    bnez a4, .l403_2
    and a0, a0, a1
.l403_12:
    beqz a0, .l403_2
    fsub.s ft0, fa1, fa1
    feq.s a0, ft0, ft0
    beqz a0, .l403_2
    xori a0, a3, 1
    and a0, a2, a0
    fcvt.s.w fa5, a0
    fmv.w.x fa4, zero
    fsgnj.s fa2, fa5, fa2
    fmv.s fa5, fa4
    beqz a1, .l403_13
    fsub.s fa5, fa3, fa3
    feq.s a0, fa5, fa5
    xori a0, a0, 1
    fcvt.s.w fa5, a0
.l403_13:
    fsgnj.s fa3, fa5, fa3
    fmul.s fa5, fa2, fa0
    fmul.s ft0, fa3, fa1
    fadd.s fa5, ft0, fa5
    fmul.s fa5, fa5, fa4
    fmul.s fa2, fa2, fa1
    fmul.s fa3, fa3, fa0
    fsub.s fa3, fa2, fa3
    fmul.s fa4, fa3, fa4
.l403_2:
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
    bnez a1, .l404_0
    fsub.s fa1, fa2, fa2
    fsub.s ft1, fa5, fa5
    feq.s a0, ft1, ft1
    feq.s a2, fa1, fa1
    and a3, a2, a0
    beqz a3, .l404_1
.l404_0:
    fmul.s fa1, fa2, fa3
    fmul.s ft1, fa5, fa4
    fadd.s fa1, ft1, fa1
    fdiv.s fa1, fa1, fa0
    fmul.s ft1, fa5, fa3
    fmul.s ft2, fa2, fa4
    fsub.s ft1, ft1, ft2
    feq.s a0, fa1, fa1
    fdiv.s fa0, ft1, fa0
    bnez a0, .l404_2
    feq.s a0, fa0, fa0
    bnez a0, .l404_2
    feq.s a2, fa5, fa5
    feq.s a3, fa2, fa2
    beqz a1, .l404_3
    bnez a2, .l404_4
    bnez a3, .l404_4
.l404_3:
    fsub.s ft1, fa2, fa2
    feq.s a0, ft1, ft1
    beqz a3, .l404_5
    bnez a0, .l404_5
    fsub.s ft1, fa3, fa3
    feq.s a1, ft1, ft1
    bnez a1, .l404_6
    j .l404_7
.l404_5:
    fsub.s ft1, fa3, fa3
    feq.s a1, ft1, ft1
    and a1, a1, a2
    beqz a1, .l404_7
    fsub.s ft2, fa5, fa5
    feq.s a1, ft2, ft2
    bnez a1, .l404_7
.l404_6:
    fsub.s ft1, fa4, fa4
    feq.s a1, ft1, ft1
    beqz a1, .l404_8
    xori a0, a0, 1
    and a0, a3, a0
    fcvt.s.w fa1, a0
    fsgnj.s fa2, fa1, fa2
    beqz a2, .l404_9
    fsub.s fa1, fa5, fa5
    feq.s a0, fa1, fa1
    xori a0, a0, 1
    fcvt.s.w ft0, a0
.l404_9:
    fsgnj.s fa5, ft0, fa5
    fmul.s fa1, fa2, fa3
    fmul.s fa0, fa5, fa4
    fadd.s fa1, fa0, fa1
    fli.s fa0, inf
    fmul.s fa1, fa1, fa0
    fmul.s fa5, fa5, fa3
    fmul.s fa4, fa2, fa4
    j .l404_10
.l404_4:
    fli.s fa4, inf
    fsgnj.s fa4, fa4, fa3
    fmul.s fa1, fa4, fa2
    fmul.s fa0, fa4, fa5
    j .l404_2
.l404_1:
    fmv.w.x fa1, zero
    beqz a2, .l404_11
    fsgnj.s fa2, fa1, fa2
.l404_11:
    beqz a0, .l404_0
    fsgnj.s fa5, fa1, fa5
    j .l404_0
.l404_8:
    fsub.s ft1, fa3, fa3
.l404_7:
    feq.s a2, fa3, fa3
    feq.s a1, fa4, fa4
    feq.s a3, ft1, ft1
    beqz a2, .l404_12
    beqz a3, .l404_13
.l404_12:
    fsub.s ft0, fa4, fa4
    feq.s a4, ft0, ft0
    bnez a4, .l404_2
    and a0, a0, a1
.l404_13:
    beqz a0, .l404_2
    fsub.s ft0, fa5, fa5
    feq.s a0, ft0, ft0
    beqz a0, .l404_2
    xori a0, a3, 1
    and a0, a2, a0
    fcvt.s.w fa1, a0
    fmv.w.x fa0, zero
    fsgnj.s fa3, fa1, fa3
    fmv.s fa1, fa0
    beqz a1, .l404_14
    fsub.s fa1, fa4, fa4
    feq.s a0, fa1, fa1
    xori a0, a0, 1
    fcvt.s.w fa1, a0
.l404_14:
    fsgnj.s fa4, fa1, fa4
    fmul.s fa1, fa3, fa2
    fmul.s ft0, fa4, fa5
    fadd.s fa1, ft0, fa1
    fmul.s fa1, fa1, fa0
    fmul.s fa5, fa3, fa5
    fmul.s fa4, fa4, fa2
.l404_10:
    fsub.s fa5, fa5, fa4
    fmul.s fa0, fa5, fa0
.l404_2:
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
    bnez a3, .l418_0
    beqz a2, .l418_1
    sll a1, a1, a2
    neg a3, a2
    srl a3, a0, a3
    or a1, a1, a3
    sll a0, a0, a2
.l418_1:
    ret
.l418_0:
    sll a1, a0, a2
    li a0, 0
    ret

__lshrdi3:
    andi a3, a2, 32
    bnez a3, .l419_0
    beqz a2, .l419_1
    neg a3, a2
    sll a3, a1, a3
    srl a1, a1, a2
    srl a0, a0, a2
    or a0, a3, a0
.l419_1:
    ret
.l419_0:
    srl a0, a1, a2
    li a1, 0
    ret

__ashrdi3:
    andi a4, a2, 32
    mv a3, a1
    bnez a4, .l420_0
    beqz a2, .l420_1
    sra a1, a3, a2
    srl a0, a0, a2
    neg a2, a2
    sll a2, a3, a2
    or a0, a2, a0
    ret
.l420_0:
    srai a1, a3, 31
    sra a0, a3, a2
    ret
.l420_1:
    mv a1, a3
    ret

__cmpdi2:
    beq a1, a3, .l421_0
    slt a4, a1, a3
    j .l421_1
.l421_0:
    sltu a4, a0, a2
.l421_1:
    xor a1, a1, a3
    xor a0, a0, a2
    or a0, a0, a1
    snez a0, a0
    addi a0, a0, 1
    addi a4, a4, -1
    and a0, a4, a0
    ret

__ucmpdi2:
    beq a1, a3, .l422_0
    sltu a4, a1, a3
    j .l422_1
.l422_0:
    sltu a4, a0, a2
.l422_1:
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
    beqz a1, .l423_0
.l423_1:
    slli a3, a1, 31
    srai a3, a3, 31
    and a3, a3, a0
    add a2, a3, a2
    srli a1, a1, 1
    slli a0, a0, 1
    bnez a1, .l423_1
.l423_0:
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
    beqz s0, .l432_0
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
.l432_0:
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
    bnez a4, .l442_0
    sw a2, 0(a0)
    sw a3, 4(a0)
    j .l442_1
.l442_0:
    sw a5, 0(a1)
    sw a6, 4(a1)
.l442_1:
    seqz a0, a4
    ret

__clzsi2:
    li a1, 0
    li a2, 16
.l443_0:
    neg a3, a2
    srl a3, a0, a3
    snez a3, a3
    addi a3, a3, -1
    and a3, a3, a2
    sll a0, a0, a3
    srli a2, a2, 1
    add a1, a3, a1
    bnez a2, .l443_0
    mv a0, a1
    ret

__clzdi2:
    beqz a1, .l444_0
    li a0, 0
    li a2, 16
.l444_1:
    neg a3, a2
    srl a3, a1, a3
    snez a3, a3
    addi a3, a3, -1
    and a3, a3, a2
    sll a1, a1, a3
    srli a2, a2, 1
    add a0, a3, a0
    bnez a2, .l444_1
    ret
.l444_0:
    li a2, 16
.l444_2:
    neg a3, a2
    srl a3, a0, a3
    snez a3, a3
    addi a3, a3, -1
    and a3, a3, a2
    sll a0, a0, a3
    srli a2, a2, 1
    add a1, a3, a1
    bnez a2, .l444_2
    addi a0, a1, 32
    ret

__ctzsi2:
    li a1, 0
    neg a2, a0
    and a0, a2, a0
    li a2, 16
.l445_0:
    neg a3, a2
    srl a3, a0, a3
    snez a3, a3
    addi a3, a3, -1
    and a3, a3, a2
    sll a0, a0, a3
    srli a2, a2, 1
    add a1, a3, a1
    bnez a2, .l445_0
    li a0, 31
    sub a0, a0, a1
    ret

__ctzdi2:
    beqz a0, .l446_0
    li a1, 0
    neg a2, a0
    and a0, a2, a0
    li a2, 16
.l446_1:
    neg a3, a2
    srl a3, a0, a3
    snez a3, a3
    addi a3, a3, -1
    and a3, a3, a2
    sll a0, a0, a3
    srli a2, a2, 1
    add a1, a3, a1
    bnez a2, .l446_1
    li a0, 31
    sub a0, a0, a1
    ret
.l446_0:
    neg a2, a1
    and a1, a2, a1
    li a2, 16
.l446_2:
    neg a3, a2
    srl a3, a1, a3
    snez a3, a3
    addi a3, a3, -1
    and a3, a3, a2
    sll a1, a1, a3
    srli a2, a2, 1
    add a0, a3, a0
    bnez a2, .l446_2
    li a1, 63
    sub a0, a1, a0
    ret

__ffsdi2:
    or a2, a0, a1
    beqz a2, .l447_0
    addi sp, sp, -16
    sw ra, 12(sp)
    call __ctzdi2
    addi a0, a0, 1
    lw ra, 12(sp)
    addi sp, sp, 16
    ret
.l447_0:
    li a0, 0
    ret

__ffssi2:
    beqz a0, .l448_0
    li a1, 0
    neg a2, a0
    and a0, a2, a0
    li a2, 16
.l448_1:
    neg a3, a2
    srl a3, a0, a3
    snez a3, a3
    addi a3, a3, -1
    and a3, a3, a2
    sll a0, a0, a3
    srli a2, a2, 1
    add a1, a3, a1
    bnez a2, .l448_1
    li a0, 32
    sub a0, a0, a1
.l448_0:
    ret

ffs:
    beqz a0, .l449_0
    li a1, 0
    neg a2, a0
    and a0, a2, a0
    li a2, 16
.l449_1:
    neg a3, a2
    srl a3, a0, a3
    snez a3, a3
    addi a3, a3, -1
    and a3, a3, a2
    sll a0, a0, a3
    srli a2, a2, 1
    add a1, a3, a1
    bnez a2, .l449_1
    li a0, 32
    sub a0, a0, a1
.l449_0:
    ret

ffsll:
    or a2, a0, a1
    beqz a2, .l450_0
    addi sp, sp, -16
    sw ra, 12(sp)
    call __ctzdi2
    addi a0, a0, 1
    lw ra, 12(sp)
    addi sp, sp, 16
    ret
.l450_0:
    li a0, 0
    ret

ffsl:
    beqz a0, .l451_0
    addi sp, sp, -16
    sw ra, 12(sp)
    srai a1, a0, 31
    call __ctzdi2
    addi a0, a0, 1
    lw ra, 12(sp)
    addi sp, sp, 16
.l451_0:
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
    beqz a2, .l458_0
    li a3, 31
    bne a2, a3, .l458_1
    slli a2, a0, 13
    snez a0, a0
    slli a0, a0, 22
    or a1, a2, a1
    or a0, a1, a0
    lui a1, 522240
    or a0, a0, a1
    j .l458_2
.l458_0:
    fcvt.s.wu fa5, a0
    lui a0, 210944
    fmv.w.x fa4, a0
    fmul.s fa0, fa5, fa4
    beqz a1, .l458_3
    fneg.s fa0, fa0
.l458_3:
    ret
.l458_1:
    slli a2, a2, 23
    slli a0, a0, 13
    or a0, a2, a0
    lui a2, 229376
    add a1, a1, a2
    add a0, a0, a1
.l458_2:
    fmv.w.x fa0, a0
    ret

__lasm_from_half.ilp32:
    srli a1, a0, 15
    slli a1, a1, 31
    slli a2, a0, 17
    srli a2, a2, 27
    andi a0, a0, 1023
    beqz a2, .l459_0
    li a3, 31
    bne a2, a3, .l459_1
    slli a2, a0, 13
    snez a0, a0
    slli a0, a0, 22
    or a1, a2, a1
    or a0, a1, a0
    lui a1, 522240
    or a0, a0, a1
    j .l459_2
.l459_0:
    fcvt.s.wu fa5, a0
    lui a0, 210944
    fmv.w.x fa4, a0
    fmul.s fa5, fa5, fa4
    beqz a1, .l459_3
    fneg.s fa5, fa5
    j .l459_3
.l459_1:
    slli a2, a2, 23
    slli a0, a0, 13
    or a0, a2, a0
    lui a2, 229376
    add a1, a1, a2
    add a0, a0, a1
.l459_2:
    fmv.w.x fa5, a0
.l459_3:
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
    bne a5, a6, .l460_0
    or a5, a0, a1
    sll a3, a3, a2
    beqz a5, .l460_1
    addi a5, a2, -1
    li a7, 1
    li a6, 20
    sub a6, a6, a2
    sll a5, a7, a5
    bltz a6, .l460_2
    srl a0, a1, a6
    j .l460_3
.l460_0:
    srai a6, a3, 1
    add a5, a6, a5
    addi a5, a5, -1023
    bge a5, a3, .l460_4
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
    blt a1, a7, .l460_5
    li a1, 54
.l460_5:
    add a3, a6, a3
    seqz a6, a0
    blez a5, .l460_6
    li a1, 52
    sub a1, a1, a2
.l460_6:
    add a6, a3, a6
    li a3, -1
    sll a3, a3, a1
    addi t3, a1, -32
    not t1, a1
    bltz t3, .l460_7
    mv a7, a3
    j .l460_8
.l460_4:
    sll a0, a3, a2
    or a0, a4, a0
    ret
.l460_1:
    li a0, 0
    j .l460_9
.l460_2:
    li a6, 52
    sub a2, a6, a2
    srl a0, a0, a2
    not a2, a2
    slli a1, a1, 1
    sll a1, a1, a2
    or a0, a0, a1
.l460_3:
    or a0, a5, a0
.l460_9:
    or a0, a3, a0
    j .l460_10
.l460_7:
    lui a7, 524288
    addi a7, a7, -1
    srl a7, a7, t1
    or a7, a3, a7
.l460_8:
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
    bltz t3, .l460_11
    srl a1, a6, a1
    j .l460_12
.l460_11:
    slli a6, a6, 1
    sll a6, a6, t1
    srl a1, a0, a1
    or a1, a1, a6
.l460_12:
    and a0, a0, t4
    and a6, t6, t5
    sll a2, t2, a2
    addi t0, t0, -1
    and a2, t0, a2
    beq a3, a7, .l460_13
    sltu t0, a7, a3
    j .l460_14
.l460_13:
    sltu t0, a6, a0
.l460_14:
    add a1, a2, a1
    bnez t0, .l460_15
    xor a0, a0, a6
    xor a2, a3, a7
    or a0, a0, a2
    seqz a5, a0
    and a5, a5, a1
.l460_15:
    add a0, a5, a1
.l460_10:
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
    beqz t1, .l482_0
    lui t1, 8
    addi t1, t1, -1
    blt a3, t1, .l482_1
    li a5, 0
    li a4, 0
    lui a3, 524272
    or a2, a2, a3
    j .l482_2
.l482_0:
    li a5, 0
    li a4, 0
    j .l482_2
.l482_1:
    bgtz a3, .l482_3
    li t3, 1
    sub t2, t3, a3
    li t1, 128
    blt t2, t1, .l482_4
    li t2, 128
.l482_4:
    li t1, 127
    bgeu t1, t2, .l482_5
    li t1, 0
    li a6, 0
    li a5, 0
    j .l482_6
.l482_5:
    li t1, -63
    blt t1, a3, .l482_7
    addi a3, a3, 63
    seqz a3, a3
    neg t4, t2
    sll t3, t0, t4
    li t1, 96
    sub t5, t1, t2
    srai t1, t5, 31
    and t1, t1, t3
    bgez t5, .l482_8
    li t3, 128
    sub t3, t3, t2
    sll t4, a6, t4
    not t3, t3
    srli t5, t0, 1
    srl t3, t5, t3
    or t3, t4, t3
.l482_8:
    addi a3, a3, -1
    and t3, a3, t3
    and a3, a3, t1
    or a3, a3, a7
    or a7, t3, a5
    addi t3, t2, -96
    srl a5, a6, t2
    bltz t3, .l482_9
    mv t0, a5
    j .l482_10
.l482_7:
    not t3, t2
    addi t6, t2, -32
    srl a3, a6, t2
    bltz t6, .l482_11
    mv t1, a3
    j .l482_12
.l482_9:
    srl t0, t0, t2
    not t1, t2
    slli a6, a6, 1
    sll a6, a6, t1
    or t0, t0, a6
.l482_10:
    li t1, 0
    li a6, 0
    srai t2, t3, 31
    and a5, t2, a5
    or a3, a3, a7
    snez a3, a3
    or t3, t0, a3
    j .l482_6
.l482_11:
    srl t1, t0, t2
    slli t4, a6, 1
    sll t4, t4, t3
    or t1, t1, t4
.l482_12:
    li t4, 64
    sub t4, t4, t2
    neg t5, t2
    not t4, t4
    li s0, 32
    sub s0, s0, t2
    sll s2, t0, t5
    bltz s0, .l482_13
    mv t0, s2
    j .l482_14
.l482_13:
    sll a6, a6, t5
    srli t0, t0, 1
    srl t0, t0, t4
    or t0, a6, t0
.l482_14:
    srai a6, t6, 31
    srai s1, s0, 31
    and s2, s1, s2
    srl s3, a5, t2
    bltz t6, .l482_15
    mv t2, s3
    j .l482_16
.l482_15:
    srl t2, a7, t2
    slli t6, a5, 1
    sll t3, t6, t3
    or t2, t2, t3
.l482_16:
    and t3, a6, s3
    or t2, t2, s2
    sll t6, a7, t5
    bltz s0, .l482_17
    mv a7, t6
    j .l482_18
.l482_17:
    sll a5, a5, t5
    srli a7, a7, 1
    srl a7, a7, t4
    or a7, a5, a7
.l482_18:
    and a6, a6, a3
    or a5, t3, t0
    and a3, s1, t6
    or a3, a3, a7
    snez a3, a3
    or t3, t2, a3
.l482_6:
    li a3, 0
    sw t1, 0(a4)
    sw a6, 4(a4)
    sw t3, 8(a4)
    sw a5, 12(a4)
    mv a7, t3
    mv t0, t1
.l482_3:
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
    bltu a7, a6, .l482_19
    bne a6, a7, .l482_20
    andi a6, a5, 1
    beqz a6, .l482_20
.l482_19:
    addi a5, a5, 1
    seqz a6, a5
    add a4, a4, a6
    or a6, a5, a4
    seqz a6, a6
    add a6, t1, a6
    sltu a7, a6, t1
    add a3, a3, a7
    mv t1, a6
.l482_20:
    or a1, t1, a1
    or a2, a3, a2
.l482_2:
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
    beq a6, a5, .l483_0
    lw a0, 4(a2)
    and a7, a0, a5
    bne a7, a5, .l483_1
.l483_0:
    lui t0, 524288
    addi t0, t0, -1
    and a7, a4, t0
    beq a7, a5, .l483_2
    sltu t1, a5, a7
    j .l483_3
.l483_2:
    snez t1, a3
.l483_3:
    lui a0, 524280
    bnez t1, .l483_4
    lw t6, 12(a1)
    lw t4, 8(a1)
    lui t2, 524272
    xor a1, a7, t2
    or a1, a3, a1
    bnez a1, .l483_5
    or a1, t4, t6
    bnez a1, .l483_4
.l483_5:
    lw a1, 4(a2)
    lw a7, 0(a2)
    and t1, a1, t0
    beq t1, t2, .l483_6
    sltu t0, t2, t1
    beqz t0, .l483_7
    j .l483_4
.l483_1:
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
    bnez t0, .l483_8
    lw a7, 12(a2)
    lw t2, 8(a2)
    srli t3, a5, 31
    slli t4, a0, 1
    or t3, t4, t3
    slli t4, a5, 1
    or t2, t2, t4
    or a7, a7, t3
    or a7, t2, a7
    beqz a7, .l483_9
.l483_8:
    lui s9, 524288
    lui t2, 8
    srli s2, t1, 17
    addi t2, t2, -1
    beqz s2, .l483_10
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
    j .l483_11
.l483_6:
    snez t0, a7
    bnez t0, .l483_4
.l483_7:
    lw t0, 12(a2)
    lw a2, 8(a2)
    xor t1, t1, t2
    or t1, a7, t1
    bnez t1, .l483_12
    or t1, a2, t0
    beqz t1, .l483_12
.l483_4:
    li t4, 0
    li t6, 0
    li a3, 0
.l483_13:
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
.l483_10:
    slli t1, a4, 16
    srli t1, t1, 16
    or t3, a1, a3
    or t4, a6, t1
    or t3, t3, t4
    beqz t3, .l483_14
    or t3, a3, t1
    beqz t3, .l483_15
    li t4, 0
    li t3, 32
    li t5, 64
    li t6, 32
    mv s2, a3
    mv s1, t1
.l483_16:
    neg s5, t6
    sub s3, t3, t6
    srl s4, s1, s5
    bltz s3, .l483_17
    mv s5, s4
    j .l483_18
.l483_17:
    sub s6, t5, t6
    srl s5, s2, s5
    not s6, s6
    slli s7, s1, 1
    sll s6, s7, s6
    or s5, s5, s6
.l483_18:
    srai s3, s3, 31
    and s3, s3, s4
    or s3, s5, s3
    snez s3, s3
    addi s3, s3, -1
    and s3, s3, t6
    addi s5, s3, -32
    sll s4, s2, s3
    bltz s5, .l483_19
    mv s1, s4
    j .l483_20
.l483_19:
    sll s1, s1, s3
    not s6, s3
    srli s2, s2, 1
    srl s2, s2, s6
    or s1, s1, s2
.l483_20:
    srai s2, s5, 31
    and s2, s2, s4
    srli t6, t6, 1
    add t4, s3, t4
    bnez t6, .l483_16
    or t3, s2, s1
    seqz t3, t3
    add t4, t4, t3
    bnez t4, .l483_21
    mv t5, a3
    mv s1, a1
    mv t3, a6
    j .l483_22
.l483_12:
    bne a6, t2, .l483_23
    xor a2, a3, a7
    xor a6, a4, a1
    or a2, a2, a6
    beqz a2, .l483_24
    and a1, a1, a5
    lui a2, 524272
    beq a1, a2, .l483_4
    j .l483_24
.l483_9:
    li t4, 0
    li t6, 0
    and a3, a5, a3
    and a0, a0, a4
    j .l483_13
.l483_14:
    li s2, 0
    mv t5, a3
    mv s1, a1
    mv t3, a6
    j .l483_11
.l483_23:
    mv t4, a2
    mv t6, t0
    mv a3, a7
    mv a0, a1
    j .l483_13
.l483_15:
    li t4, 32
    li t5, 64
    li t6, 32
    mv s2, a1
    mv s1, a6
.l483_25:
    neg s5, t6
    sub s3, t4, t6
    srl s4, s1, s5
    bltz s3, .l483_26
    mv s5, s4
    j .l483_27
.l483_26:
    sub s6, t5, t6
    srl s5, s2, s5
    not s6, s6
    slli s7, s1, 1
    sll s6, s7, s6
    or s5, s5, s6
.l483_27:
    srai s3, s3, 31
    and s3, s3, s4
    or s3, s5, s3
    snez s3, s3
    addi s3, s3, -1
    and s3, s3, t6
    addi s5, s3, -32
    sll s4, s2, s3
    bltz s5, .l483_28
    mv s1, s4
    j .l483_29
.l483_28:
    sll s1, s1, s3
    not s6, s3
    srli s2, s2, 1
    srl s2, s2, s6
    or s1, s1, s2
.l483_29:
    srai s2, s5, 31
    and s2, s2, s4
    srli t6, t6, 1
    add t3, s3, t3
    bnez t6, .l483_25
    or t4, s2, s1
    seqz t4, t4
    add t3, t3, t4
    addi t4, t3, 64
.l483_21:
    li s1, 64
    not t3, t4
    srli t6, a1, 1
    sll t5, a6, t4
    blt t4, s1, .l483_30
    addi s3, t4, -96
    sll s2, a1, t4
    bltz s3, .l483_31
    mv t1, s2
    j .l483_32
.l483_30:
    addi s1, t4, -32
    sll s3, a3, t4
    bltz s1, .l483_33
    mv t1, s3
    j .l483_34
.l483_31:
    srl t1, t6, t3
    or t1, t5, t1
.l483_32:
    li s1, 0
    li t3, 0
    srai t5, s3, 31
    and t5, t5, s2
    j .l483_22
.l483_33:
    srli s2, a3, 1
    srl s2, s2, t3
    sll t1, t1, t4
    or t1, t1, s2
.l483_34:
    srai s2, s1, 31
    neg s4, t4
    li s5, 32
    sub s5, s5, t4
    srl s6, a6, s4
    bltz s5, .l483_35
    mv s4, s6
    j .l483_36
.l483_35:
    li s7, 64
    sub s7, s7, t4
    srl s4, a1, s4
    not s7, s7
    slli s8, a6, 1
    sll s7, s8, s7
    or s4, s4, s7
.l483_36:
    and s3, s2, s3
    sll s7, a1, t4
    srai s5, s5, 31
    and s5, s5, s6
    bltz s1, .l483_37
    mv t3, s7
    j .l483_38
.l483_37:
    srl t3, t6, t3
    or t3, t5, t3
.l483_38:
    or t1, s5, t1
    or t5, s4, s3
    and s1, s2, s7
.l483_22:
    li t6, 16
    sub s2, t6, t4
.l483_11:
    lw t6, 12(a2)
    lw t4, 8(a2)
    srli a2, a0, 16
    and s3, a2, t2
    beqz s3, .l483_39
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
    j .l483_40
.l483_39:
    lui a2, 16
    li t2, -1
    addi a2, a2, -1
    and s4, a5, t2
    and a7, a0, a2
    or a2, t4, s4
    or s3, t6, a7
    or a2, a2, s3
    beqz a2, .l483_41
    or a2, s4, a7
    beqz a2, .l483_42
    li a2, 0
    li s3, 32
    li s5, 64
    li s6, 32
    mv s8, s4
    mv t2, a7
.l483_43:
    neg s11, s6
    sub s9, s3, s6
    srl s10, t2, s11
    bltz s9, .l483_44
    mv s11, s10
    j .l483_45
.l483_44:
    sub ra, s5, s6
    srl s11, s8, s11
    not ra, ra
    slli s7, t2, 1
    sll s7, s7, ra
    or s11, s11, s7
.l483_45:
    srai s7, s9, 31
    and s7, s7, s10
    or s7, s11, s7
    snez s7, s7
    addi s7, s7, -1
    and s9, s7, s6
    addi s11, s9, -32
    sll s10, s8, s9
    bltz s11, .l483_46
    mv t2, s10
    j .l483_47
.l483_46:
    sll t2, t2, s9
    not s7, s9
    srli s8, s8, 1
    srl s7, s8, s7
    or t2, t2, s7
.l483_47:
    srai s7, s11, 31
    and s8, s7, s10
    srli s6, s6, 1
    add a2, s9, a2
    bnez s6, .l483_43
    or t2, s8, t2
    seqz t2, t2
    add a2, a2, t2
    bnez a2, .l483_48
    mv s6, t4
    mv s5, t6
    j .l483_49
.l483_41:
    li s3, 0
    mv s6, t4
    mv s5, t6
    j .l483_40
.l483_42:
    li s3, 32
    li s5, 64
    li s6, 32
    mv s8, t4
    mv s7, t6
.l483_50:
    neg s11, s6
    sub s9, s3, s6
    srl s10, s7, s11
    bltz s9, .l483_51
    mv s11, s10
    j .l483_52
.l483_51:
    sub t2, s5, s6
    srl s11, s8, s11
    not t2, t2
    slli ra, s7, 1
    sll t2, ra, t2
    or s11, s11, t2
.l483_52:
    srai t2, s9, 31
    and t2, t2, s10
    or t2, s11, t2
    snez t2, t2
    addi t2, t2, -1
    and s9, t2, s6
    addi s11, s9, -32
    sll s10, s8, s9
    bltz s11, .l483_53
    mv s7, s10
    j .l483_54
.l483_53:
    sll t2, s7, s9
    not s7, s9
    srli s8, s8, 1
    srl s7, s8, s7
    or s7, t2, s7
.l483_54:
    srai t2, s11, 31
    and s8, t2, s10
    srli s6, s6, 1
    add a2, s9, a2
    bnez s6, .l483_50
    or t2, s8, s7
    seqz t2, t2
    add a2, a2, t2
    addi a2, a2, 64
.l483_48:
    li t2, 64
    not s3, a2
    srli s6, t4, 1
    sll s5, t6, a2
    blt a2, t2, .l483_55
    addi s7, a2, -96
    sll s4, t4, a2
    lui s9, 524288
    bltz s7, .l483_56
    mv a7, s4
    j .l483_57
.l483_55:
    addi s7, a2, -32
    sll s9, s4, a2
    bltz s7, .l483_58
    mv t2, s9
    j .l483_59
.l483_56:
    srl a7, s6, s3
    or a7, s5, a7
.l483_57:
    li s6, 0
    li s5, 0
    srai t2, s7, 31
    and s4, t2, s4
    j .l483_60
.l483_58:
    srli t2, s4, 1
    srl t2, t2, s3
    sll a7, a7, a2
    or t2, a7, t2
.l483_59:
    srai s8, s7, 31
    neg s4, a2
    li a7, 32
    sub s10, a7, a2
    srl s11, t6, s4
    bltz s10, .l483_61
    mv s4, s11
    j .l483_62
.l483_61:
    li a7, 64
    sub a7, a7, a2
    srl s4, t4, s4
    not a7, a7
    slli ra, t6, 1
    sll a7, ra, a7
    or s4, s4, a7
.l483_62:
    and s9, s8, s9
    sll ra, t4, a2
    srai a7, s10, 31
    and s10, a7, s11
    bltz s7, .l483_63
    mv s5, ra
    j .l483_64
.l483_63:
    srl a7, s6, s3
    or s5, s5, a7
.l483_64:
    or a7, s10, t2
    or s4, s4, s9
    and s6, s8, ra
.l483_49:
    lui s9, 524288
.l483_60:
    li t2, 16
    sub s3, t2, a2
.l483_40:
    beqz t0, .l483_65
    srli a2, a5, 31
    slli t0, a0, 1
    or a2, t0, a2
    slli a5, a5, 1
    or a5, t4, a5
    or a2, t6, a2
    or a2, a5, a2
    beqz a2, .l483_66
    li a1, 0
    and a3, a4, s9
    and a2, a0, s9
    bge s2, s3, .l483_67
.l483_68:
    mv a0, a3
    mv t4, s2
    mv a4, t5
    mv t0, t1
    mv a5, s1
    mv a6, t3
    j .l483_69
.l483_65:
    mv a3, a5
    j .l483_13
.l483_66:
    mv t4, a1
    mv t6, a6
.l483_24:
    mv a0, a4
    j .l483_13
.l483_67:
    bne s2, s3, .l483_70
    xor a4, t5, s4
    xor a5, t1, a7
    beq t1, a7, .l483_71
    sltu a0, t1, a7
    j .l483_72
.l483_70:
    mv a0, a2
    mv t4, s3
    j .l483_73
.l483_71:
    sltu a0, t5, s4
.l483_72:
    or a4, a4, a5
    beq t3, s5, .l483_74
    sltu a5, t3, s5
    j .l483_75
.l483_74:
    sltu a5, s1, s6
.l483_75:
    beqz a4, .l483_76
    mv a5, a0
.l483_76:
    bnez a5, .l483_68
    mv a0, a2
    mv t4, s2
.l483_73:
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
.l483_69:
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
    blt s1, a4, .l483_77
    li t5, 128
.l483_77:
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
    bne s3, t4, .l483_78
    mv t4, t6
    j .l483_79
.l483_78:
    li t4, 128
    blt s1, t4, .l483_80
    li t4, 0
    or t1, t1, t6
    or t0, t0, t3
    or t0, t1, t0
    snez t1, t0
    li t0, 0
    li t3, 0
    j .l483_79
.l483_80:
    li t4, 64
    blt s1, t4, .l483_81
    addi t4, s1, -64
    seqz t4, t4
    neg s5, t5
    sll s2, t6, s5
    li s1, 96
    sub s6, s1, t5
    srai s1, s6, 31
    and s1, s1, s2
    bgez s6, .l483_82
    li s2, 128
    sub s2, s2, t5
    sll s5, t3, s5
    not s2, s2
    srli s6, t6, 1
    srl s2, s6, s2
    or s2, s5, s2
.l483_82:
    addi t4, t4, -1
    and s2, t4, s2
    and t4, t4, s1
    or t1, t4, t1
    or s1, s2, t0
    addi s2, t5, -96
    srl t0, t3, t5
    bltz s2, .l483_83
    mv t5, t0
    j .l483_84
.l483_81:
    not s2, t5
    addi s7, t5, -32
    srl s1, t3, t5
    bltz s7, .l483_85
    mv t4, s1
    j .l483_86
.l483_83:
    srl t4, t6, t5
    not t5, t5
    slli t3, t3, 1
    sll t3, t3, t5
    or t5, t4, t3
.l483_84:
    li t4, 0
    li t3, 0
    srai t6, s2, 31
    and t0, t6, t0
    or t1, t1, s1
    j .l483_87
.l483_85:
    srl t4, t6, t5
    slli s5, t3, 1
    sll s5, s5, s2
    or t4, t4, s5
.l483_86:
    li s5, 64
    sub s5, s5, t5
    neg s6, t5
    not s5, s5
    li s8, 32
    sub s8, s8, t5
    sll s10, t6, s6
    bltz s8, .l483_88
    mv t6, s10
    j .l483_89
.l483_88:
    sll t3, t3, s6
    srli t6, t6, 1
    srl t6, t6, s5
    or t6, t3, t6
.l483_89:
    srai t3, s7, 31
    srai s9, s8, 31
    and s10, s9, s10
    srl s11, t0, t5
    bltz s7, .l483_90
    mv t5, s11
    j .l483_91
.l483_90:
    srl t5, t1, t5
    slli s7, t0, 1
    sll s2, s7, s2
    or t5, t5, s2
.l483_91:
    and s2, t3, s11
    or t5, s10, t5
    sll s7, t1, s6
    bltz s8, .l483_92
    mv t1, s7
    j .l483_93
.l483_92:
    sll t0, t0, s6
    srli t1, t1, 1
    srl t1, t1, s5
    or t1, t0, t1
.l483_93:
    and t3, t3, s1
    or t0, t6, s2
    and t6, s9, s7
    or t1, t6, t1
.l483_87:
    snez t1, t1
    or t1, t5, t1
.l483_79:
    or a5, a5, a6
    srli a6, a7, 2
    or a7, s4, t2
    xor t2, a1, a1
    xor a0, a2, a0
    or a0, t2, a0
    or a3, a3, a4
    bnez a0, .l483_94
    add a4, t1, a3
    sltu a3, a4, t1
    add a0, t0, a7
    add a0, a0, a3
    beq a0, t0, .l483_95
    sltu a3, a0, t0
.l483_95:
    add a5, t4, a5
    sltu a7, a5, t4
    add a6, t3, a6
    add a7, a6, a7
    add a6, a5, a3
    sltu a5, a6, a5
    add a5, a7, a5
    j .l483_96
.l483_94:
    sltu a0, a5, t4
    sub a4, a6, t3
    sub a4, a4, a0
    sltu a0, a3, t1
    sub a6, a5, t4
    mv t2, a0
    beq a7, t0, .l483_97
    sltu t2, a7, t0
.l483_97:
    sltu a5, a6, t2
    sub a5, a4, a5
    sub a6, a6, t2
    sub a4, a7, t0
    sub a0, a4, a0
    sub a4, a3, t1
.l483_96:
    or a3, a6, a4
    or a7, a5, a0
    or a3, a3, a7
    beqz a3, .l483_98
    or a3, a6, a5
    addi s3, s3, 2
    beqz a3, .l483_99
    li a7, 0
    li a3, 32
    li t0, 64
    li t1, 32
    mv t3, a6
    mv t2, a5
.l483_100:
    neg t6, t1
    sub t4, a3, t1
    srl t5, t2, t6
    bltz t4, .l483_101
    mv t6, t5
    j .l483_102
.l483_101:
    sub s1, t0, t1
    srl t6, t3, t6
    not s1, s1
    slli s2, t2, 1
    sll s1, s2, s1
    or t6, t6, s1
.l483_102:
    srai t4, t4, 31
    and t4, t4, t5
    or t4, t6, t4
    snez t4, t4
    addi t4, t4, -1
    and t4, t4, t1
    addi t6, t4, -32
    sll t5, t3, t4
    bltz t6, .l483_103
    mv t2, t5
    j .l483_104
.l483_103:
    sll t2, t2, t4
    not s1, t4
    srli t3, t3, 1
    srl t3, t3, s1
    or t2, t2, t3
.l483_104:
    srai t3, t6, 31
    and t3, t3, t5
    srli t1, t1, 1
    add a7, t4, a7
    bnez t1, .l483_100
    or a3, t3, t2
    seqz a3, a3
    add a7, a7, a3
    sub a3, s3, a7
    bnez a7, .l483_105
    sw a6, 24(sp)
    sw a5, 28(sp)
    j .l483_106
.l483_98:
    li t4, 0
    li t6, 0
    li a0, 0
    j .l483_13
.l483_99:
    li a7, 32
    li t0, 64
    li t1, 32
    mv t3, a4
    mv t2, a0
.l483_107:
    neg t6, t1
    sub t4, a7, t1
    srl t5, t2, t6
    bltz t4, .l483_108
    mv t6, t5
    j .l483_109
.l483_108:
    sub s1, t0, t1
    srl t6, t3, t6
    not s1, s1
    slli s2, t2, 1
    sll s1, s2, s1
    or t6, t6, s1
.l483_109:
    srai t4, t4, 31
    and t4, t4, t5
    or t4, t6, t4
    snez t4, t4
    addi t4, t4, -1
    and t4, t4, t1
    addi t6, t4, -32
    sll t5, t3, t4
    bltz t6, .l483_110
    mv t2, t5
    j .l483_111
.l483_110:
    sll t2, t2, t4
    not s1, t4
    srli t3, t3, 1
    srl t3, t3, s1
    or t2, t2, t3
.l483_111:
    srai t3, t6, 31
    and t3, t3, t5
    srli t1, t1, 1
    add a3, t4, a3
    bnez t1, .l483_107
    or a7, t3, t2
    seqz a7, a7
    add a3, a3, a7
    addi a7, a3, 64
    sub a3, s3, a7
.l483_105:
    li t0, 64
    blt a7, t0, .l483_112
    addi a6, a7, -96
    sll a5, a4, a7
    bltz a6, .l483_113
    mv a0, a5
    j .l483_114
.l483_112:
    not t0, a7
    addi t1, a7, -32
    sll t2, a6, a7
    bltz t1, .l483_115
    mv a6, t2
    j .l483_116
.l483_113:
    not t0, a7
    srli a4, a4, 1
    srl a4, a4, t0
    sll a0, a0, a7
    or a0, a0, a4
.l483_114:
    srai a4, a6, 31
    and a4, a4, a5
    sw a4, 24(sp)
    sw a0, 28(sp)
    sw zero, 36(sp)
    sw zero, 32(sp)
    j .l483_117
.l483_115:
    srli a6, a6, 1
    srl a6, a6, t0
    sll a5, a5, a7
    or a6, a5, a6
.l483_116:
    srai a5, t1, 31
    and t2, a5, t2
    neg t5, a7
    li t3, 32
    sub t3, t3, a7
    srl t4, a0, t5
    bltz t3, .l483_118
    mv t5, t4
    j .l483_119
.l483_118:
    li t6, 64
    sub t6, t6, a7
    srl t5, a4, t5
    not t6, t6
    slli s1, a0, 1
    sll t6, s1, t6
    or t5, t5, t6
.l483_119:
    srai t3, t3, 31
    and t3, t3, t4
    or a6, t3, a6
    or t2, t5, t2
    sw a6, 28(sp)
    sw t2, 24(sp)
    sll a6, a4, a7
    bltz t1, .l483_120
    mv a0, a6
    j .l483_121
.l483_120:
    srli a4, a4, 1
    srl a4, a4, t0
    sll a0, a0, a7
    or a0, a0, a4
.l483_121:
    and a4, a5, a6
.l483_106:
    sw a4, 32(sp)
    sw a0, 36(sp)
.l483_117:
    mv a0, sp
    addi a4, sp, 24
    call __lasm_quad_pack
    lw a0, 12(sp)
    lw a3, 8(sp)
    lw t6, 4(sp)
    lw t4, 0(sp)
    j .l483_13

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
    beq t1, a5, .l485_0
    sltu t2, a5, t1
    j .l485_1
.l485_0:
    snez t2, a4
.l485_1:
    lw a6, 12(a1)
    lw t0, 8(a1)
    lw a5, 4(a1)
    lw a7, 0(a1)
    lw a1, 4(a2)
    lw a0, 0(a2)
    bnez t2, .l485_2
    or a2, a0, a1
    beqz a2, .l485_3
    lui a2, 524272
    xor a2, t1, a2
    or a2, a4, a2
    bnez a2, .l485_3
.l485_2:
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
    j .l485_4
.l485_3:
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
.l485_4:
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
    beq a1, t3, .l486_0
    and a1, t1, t3
    beq a1, t3, .l486_0
    srli a2, a4, 31
    slli a1, a7, 1
    or a2, a1, a2
    slli t3, a4, 1
    or t3, t3, a3
    or a2, a2, a5
    or a2, t3, a2
    beqz a2, .l486_1
    srli a2, t0, 31
    slli t3, t1, 1
    or a2, t3, a2
    slli t3, t0, 1
    or t3, t3, a0
    or a2, a2, a6
    or a2, t3, a2
    beqz a2, .l486_1
    lui t3, 8
    addi t3, t3, -1
    srli a1, a1, 17
    addi t4, t4, 1
    beqz a1, .l486_2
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
    j .l486_3
.l486_0:
    and t6, a7, t2
    and t5, a4, t4
    beq t6, t3, .l486_4
    sltu a2, t3, t6
    j .l486_5
.l486_1:
    li a0, 0
    li a3, 0
    li a4, 0
    mv s7, s8
    j .l486_6
.l486_4:
    snez a2, t5
.l486_5:
    lui s7, 524280
    bnez a2, .l486_7
    or a2, a3, a5
    beqz a2, .l486_8
    lui a2, 524272
    xor a2, t6, a2
    or a2, t5, a2
    beqz a2, .l486_7
.l486_8:
    and t2, t1, t2
    lui a2, 524272
    and t4, t0, t4
    beq t2, a2, .l486_9
    sltu a2, a2, t2
    beqz a2, .l486_10
    j .l486_7
.l486_2:
    slli a7, a7, 16
    srli a7, a7, 16
    or a1, a4, a3
    or a2, a7, a5
    or a1, a1, a2
    beqz a1, .l486_11
    or a1, a4, a7
    beqz a1, .l486_12
    li a1, 0
    li t5, 32
    li t6, 64
    li s1, 32
    mv s3, a4
    mv s2, a7
.l486_13:
    neg a2, s1
    sub s4, t5, s1
    srl s5, s2, a2
    bltz s4, .l486_14
    mv a2, s5
    j .l486_15
.l486_14:
    sub s6, t6, s1
    srl a2, s3, a2
    not s6, s6
    slli s7, s2, 1
    sll s6, s7, s6
    or a2, a2, s6
.l486_15:
    srai s4, s4, 31
    and s4, s4, s5
    or a2, a2, s4
    snez a2, a2
    addi a2, a2, -1
    and s4, a2, s1
    addi s6, s4, -32
    sll s5, s3, s4
    bltz s6, .l486_16
    mv s2, s5
    j .l486_17
.l486_16:
    sll a2, s2, s4
    not s2, s4
    srli s3, s3, 1
    srl s2, s3, s2
    or s2, a2, s2
.l486_17:
    srai a2, s6, 31
    and s3, a2, s5
    srli s1, s1, 1
    add a1, s4, a1
    bnez s1, .l486_13
    or a2, s3, s2
    seqz a2, a2
    add a1, a1, a2
    bnez a1, .l486_18
    j .l486_19
.l486_9:
    snez a2, t4
    bnez a2, .l486_7
.l486_10:
    or a2, a0, a6
    beqz a2, .l486_20
    lui a2, 524272
    xor a2, t2, a2
    or a2, t4, a2
    beqz a2, .l486_7
.l486_20:
    srli a2, a4, 31
    slli a7, a7, 1
    or a2, a7, a2
    slli a4, a4, 1
    or a3, a4, a3
    or a2, a2, a5
    or a2, a3, a2
    beqz a2, .l486_7
    srli a2, t0, 31
    slli t1, t1, 1
    or a2, t1, a2
    slli t0, t0, 1
    or a0, t0, a0
    or a2, a2, a6
    or a0, a0, a2
    beqz a0, .l486_21
    li a0, 0
    li a3, 0
    li a4, 0
    or s7, s8, t3
    j .l486_6
.l486_11:
    sw zero, 4(sp)
    j .l486_3
.l486_12:
    li t5, 32
    li t6, 64
    li s1, 32
    mv s3, a3
    mv s2, a5
.l486_22:
    neg a2, s1
    sub s4, t5, s1
    srl s5, s2, a2
    bltz s4, .l486_23
    mv a2, s5
    j .l486_24
.l486_23:
    sub s6, t6, s1
    srl a2, s3, a2
    not s6, s6
    slli s7, s2, 1
    sll s6, s7, s6
    or a2, a2, s6
.l486_24:
    srai s4, s4, 31
    and s4, s4, s5
    or a2, a2, s4
    snez a2, a2
    addi a2, a2, -1
    and s4, a2, s1
    addi s6, s4, -32
    sll s5, s3, s4
    bltz s6, .l486_25
    mv s2, s5
    j .l486_26
.l486_25:
    sll a2, s2, s4
    not s2, s4
    srli s3, s3, 1
    srl s2, s3, s2
    or s2, a2, s2
.l486_26:
    srai a2, s6, 31
    and s3, a2, s5
    srli s1, s1, 1
    add a1, s4, a1
    bnez s1, .l486_22
    or a2, s3, s2
    seqz a2, a2
    add a1, a1, a2
    addi a1, a1, 64
.l486_18:
    li a2, 64
    blt a1, a2, .l486_27
    addi t5, a1, -96
    sll a4, a3, a1
    bltz t5, .l486_28
    mv a7, a4
    j .l486_29
.l486_27:
    not t5, a1
    addi t6, a1, -32
    sll s2, a4, a1
    bltz t6, .l486_30
    mv a4, s2
    j .l486_31
.l486_28:
    not a2, a1
    srli a3, a3, 1
    srl a2, a3, a2
    sll a3, a5, a1
    or a7, a3, a2
.l486_29:
    li a3, 0
    li a5, 0
    srai a2, t5, 31
    and a4, a2, a4
    j .l486_19
.l486_30:
    srli a4, a4, 1
    srl a2, a4, t5
    sll a4, a7, a1
    or a4, a4, a2
.l486_31:
    srai s1, t6, 31
    neg a2, a1
    li a7, 32
    sub a7, a7, a1
    srl s4, a5, a2
    bltz a7, .l486_32
    mv s3, s4
    j .l486_33
.l486_32:
    li s3, 64
    sub s3, s3, a1
    srl a2, a3, a2
    not s3, s3
    slli s5, a5, 1
    sll s3, s5, s3
    or s3, a2, s3
.l486_33:
    and s2, s1, s2
    srai a2, a7, 31
    and a7, a2, s4
    sll s4, a3, a1
    bltz t6, .l486_34
    mv a5, s4
    j .l486_35
.l486_34:
    srli a3, a3, 1
    srl a2, a3, t5
    sll a5, a5, a1
    or a5, a5, a2
.l486_35:
    or a7, a7, a4
    or a4, s3, s2
    and a3, s1, s4
.l486_19:
    li a2, 16
    sub a2, a2, a1
    sw a2, 4(sp)
.l486_3:
    srli a1, t1, 16
    and a1, a1, t3
    sw s8, 12(sp)
    beqz a1, .l486_36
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
    j .l486_37
.l486_36:
    lui a1, 16
    li a2, -1
    addi a1, a1, -1
    and t0, t0, a2
    and t1, t1, a1
    or a1, t0, a0
    or a2, t1, a6
    or a1, a1, a2
    beqz a1, .l486_38
    li t2, 0
    li t3, 32
    li t4, 64
    li t5, 32
    or a1, t0, t1
    beqz a1, .l486_39
    mv s1, t0
    mv t6, t1
.l486_40:
    neg a2, t5
    sub a1, t3, t5
    srl s2, t6, a2
    bltz a1, .l486_41
    mv a2, s2
    j .l486_42
.l486_41:
    sub s3, t4, t5
    srl a2, s1, a2
    not s3, s3
    slli s4, t6, 1
    sll s3, s4, s3
    or a2, a2, s3
.l486_42:
    srai a1, a1, 31
    and a1, a1, s2
    or a1, a2, a1
    snez a1, a1
    addi a1, a1, -1
    and a1, a1, t5
    addi s3, a1, -32
    sll s2, s1, a1
    bltz s3, .l486_43
    mv t6, s2
    j .l486_44
.l486_43:
    sll a2, t6, a1
    not t6, a1
    srli s1, s1, 1
    srl t6, s1, t6
    or t6, a2, t6
.l486_44:
    srai a2, s3, 31
    and s1, a2, s2
    srli t5, t5, 1
    add t2, a1, t2
    bnez t5, .l486_40
    or a1, s1, t6
    seqz a1, a1
    add t2, t2, a1
    bnez t2, .l486_45
    j .l486_46
.l486_38:
    sw zero, 0(sp)
    j .l486_37
.l486_39:
    mv s1, a0
    mv t6, a6
.l486_47:
    neg a2, t5
    sub a1, t3, t5
    srl s2, t6, a2
    bltz a1, .l486_48
    mv a2, s2
    j .l486_49
.l486_48:
    sub s3, t4, t5
    srl a2, s1, a2
    not s3, s3
    slli s4, t6, 1
    sll s3, s4, s3
    or a2, a2, s3
.l486_49:
    srai a1, a1, 31
    and a1, a1, s2
    or a1, a2, a1
    snez a1, a1
    addi a1, a1, -1
    and a1, a1, t5
    addi s3, a1, -32
    sll s2, s1, a1
    bltz s3, .l486_50
    mv t6, s2
    j .l486_51
.l486_50:
    sll a2, t6, a1
    not t6, a1
    srli s1, s1, 1
    srl t6, s1, t6
    or t6, a2, t6
.l486_51:
    srai a2, s3, 31
    and s1, a2, s2
    srli t5, t5, 1
    add t2, a1, t2
    bnez t5, .l486_47
    or a1, s1, t6
    seqz a1, a1
    add a1, t2, a1
    addi t2, a1, 64
.l486_45:
    li a1, 64
    blt t2, a1, .l486_52
    addi t3, t2, -96
    sll t0, a0, t2
    bltz t3, .l486_53
    mv t1, t0
    j .l486_54
.l486_52:
    not t3, t2
    addi t4, t2, -32
    sll t6, t0, t2
    bltz t4, .l486_55
    mv t0, t6
    j .l486_56
.l486_53:
    not a1, t2
    srli a0, a0, 1
    srl a0, a0, a1
    sll a1, a6, t2
    or t1, a1, a0
.l486_54:
    li a0, 0
    li a6, 0
    srai a1, t3, 31
    and t0, a1, t0
    j .l486_46
.l486_55:
    srli a1, t0, 1
    srl a1, a1, t3
    sll a2, t1, t2
    or t0, a2, a1
.l486_56:
    srai t5, t4, 31
    neg a1, t2
    li a2, 32
    sub t1, a2, t2
    srl s1, a6, a1
    bltz t1, .l486_57
    mv a1, s1
    j .l486_58
.l486_57:
    li a2, 64
    sub a2, a2, t2
    srl a1, a0, a1
    not a2, a2
    slli s2, a6, 1
    sll a2, s2, a2
    or a1, a1, a2
.l486_58:
    and t6, t5, t6
    srai a2, t1, 31
    and t1, a2, s1
    sll s1, a0, t2
    bltz t4, .l486_59
    mv a6, s1
    j .l486_60
.l486_59:
    srli a0, a0, 1
    srl a0, a0, t3
    sll a2, a6, t2
    or a6, a2, a0
.l486_60:
    or t1, t1, t0
    or t0, a1, t6
    and a0, t5, s1
.l486_46:
    li a1, 16
    sub a1, a1, t2
    sw a1, 0(sp)
.l486_37:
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
    beq a6, s10, .l486_61
    sltu a5, a6, s10
.l486_61:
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
    beq s2, s8, .l486_62
    sltu s6, s2, s8
    j .l486_63
.l486_62:
    sltu s6, s1, s7
.l486_63:
    lw s7, 12(sp)
    add s11, s11, ra
    mulhu a7, t1, t2
    sltu t1, s3, t6
    add s10, s3, s10
    add s4, s4, s5
    beqz a1, .l486_64
    mv a5, s6
.l486_64:
    add a1, a7, t1
    sltu s3, s10, s3
    add t1, a6, s4
    add a7, s9, t5
    sltu t3, a7, s9
    add t1, t1, t3
    add t6, s10, s11
    beq t1, a6, .l486_65
    sltu t3, t1, a6
.l486_65:
    add a1, a1, s3
    sltu s3, t6, s10
    mul a4, t0, a4
    add a6, s1, t3
    sltu a2, a6, s1
    add s2, s2, a2
    or a2, a6, s2
    seqz t3, a2
    beq t1, s4, .l486_66
    sltu t5, t1, s4
    j .l486_67
.l486_66:
    sltu t5, a7, t5
.l486_67:
    add t0, a1, s3
    mul a1, a0, a3
    and a2, t3, t5
    add a3, a6, a4
    sltu a4, a3, a6
    add a0, s2, t4
    add a0, a0, a4
    add a5, a2, a5
    beq a0, s2, .l486_68
    sltu a4, a0, s2
.l486_68:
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
    beqz a1, .l486_7
    lui a3, 1048572
    or a1, a6, a5
    addi a3, a3, 2
    li a7, 0
    li t0, 32
    li t1, 64
    li t2, 32
    beqz a1, .l486_69
    mv t5, a6
    mv t4, a5
.l486_70:
    neg t3, t2
    sub a1, t0, t2
    srl t6, t4, t3
    bltz a1, .l486_71
    mv t3, t6
    j .l486_72
.l486_71:
    sub a2, t1, t2
    srl t3, t5, t3
    not a2, a2
    slli s1, t4, 1
    sll a2, s1, a2
    or t3, t3, a2
.l486_72:
    srai a1, a1, 31
    and a1, a1, t6
    or a1, t3, a1
    snez a1, a1
    addi a1, a1, -1
    and a1, a1, t2
    addi s1, a1, -32
    sll t6, t5, a1
    bltz s1, .l486_73
    mv t4, t6
    j .l486_74
.l486_73:
    sll a2, t4, a1
    not t3, a1
    srli t4, t5, 1
    srl t3, t4, t3
    or t4, a2, t3
.l486_74:
    srai s1, s1, 31
    and t5, s1, t6
    srli t2, t2, 1
    add a7, a1, a7
    bnez t2, .l486_70
    or a1, t5, t4
    seqz a1, a1
    add a7, a7, a1
    lw a1, 4(sp)
    add a3, a1, a3
    lw a1, 0(sp)
    add a3, a3, a1
    sub a3, a3, a7
    bnez a7, .l486_75
    sw a6, 40(sp)
    sw a5, 44(sp)
    sw a4, 48(sp)
    j .l486_76
.l486_7:
    li a0, 0
.l486_21:
    li a3, 0
    li a4, 0
.l486_6:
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
.l486_69:
    mv t5, a4
    mv t4, a0
.l486_77:
    neg t3, t2
    sub a1, t0, t2
    srl t6, t4, t3
    bltz a1, .l486_78
    mv t3, t6
    j .l486_79
.l486_78:
    sub a2, t1, t2
    srl t3, t5, t3
    not a2, a2
    slli s1, t4, 1
    sll a2, s1, a2
    or t3, t3, a2
.l486_79:
    srai a1, a1, 31
    and a1, a1, t6
    or a1, t3, a1
    snez a1, a1
    addi a1, a1, -1
    and a1, a1, t2
    addi s1, a1, -32
    sll t6, t5, a1
    bltz s1, .l486_80
    mv t4, t6
    j .l486_81
.l486_80:
    sll a2, t4, a1
    not t3, a1
    srli t4, t5, 1
    srl t3, t4, t3
    or t4, a2, t3
.l486_81:
    srai s1, s1, 31
    and t5, s1, t6
    srli t2, t2, 1
    add a7, a1, a7
    bnez t2, .l486_77
    or a1, t5, t4
    seqz a1, a1
    add a1, a7, a1
    addi a7, a1, 64
    lw a1, 4(sp)
    add a3, a1, a3
    lw a1, 0(sp)
    add a3, a3, a1
    sub a3, a3, a7
.l486_75:
    li a1, 64
    blt a7, a1, .l486_82
    addi a5, a7, -96
    sll a1, a4, a7
    bltz a5, .l486_83
    mv a0, a1
    j .l486_84
.l486_82:
    not a1, a7
    addi t0, a7, -32
    sll a2, a6, a7
    bltz t0, .l486_85
    mv a6, a2
    j .l486_86
.l486_83:
    not a2, a7
    srli a4, a4, 1
    srl a2, a4, a2
    sll a0, a0, a7
    or a0, a0, a2
.l486_84:
    srai a5, a5, 31
    and a1, a5, a1
    sw a1, 40(sp)
    sw a0, 44(sp)
    sw zero, 52(sp)
    sw zero, 48(sp)
    j .l486_87
.l486_85:
    srli a6, a6, 1
    srl a6, a6, a1
    sll a5, a5, a7
    or a6, a5, a6
.l486_86:
    srai a5, t0, 31
    and t1, a5, a2
    neg a2, a7
    li t2, 32
    sub t2, t2, a7
    srl t3, a0, a2
    bltz t2, .l486_88
    mv a2, t3
    j .l486_89
.l486_88:
    li t4, 64
    sub t4, t4, a7
    srl a2, a4, a2
    not t4, t4
    slli t5, a0, 1
    sll t4, t5, t4
    or a2, a2, t4
.l486_89:
    srai t2, t2, 31
    and t2, t2, t3
    or a6, t2, a6
    or a2, a2, t1
    sw a6, 44(sp)
    sw a2, 40(sp)
    sll a2, a4, a7
    bltz t0, .l486_90
    mv a0, a2
    j .l486_91
.l486_90:
    srli a4, a4, 1
    srl a1, a4, a1
    sll a0, a0, a7
    or a0, a0, a1
.l486_91:
    and a2, a5, a2
    sw a2, 48(sp)
.l486_76:
    sw a0, 52(sp)
.l486_87:
    addi a0, sp, 16
    addi a4, sp, 40
    li a1, 0
    mv a2, s7
    call __lasm_quad_pack
    lw s7, 28(sp)
    lw a4, 24(sp)
    lw a3, 20(sp)
    lw a0, 16(sp)
    j .l486_6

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
    beq t3, t0, .l487_0
    and a1, a7, t0
    beq a1, t0, .l487_0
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
    beqz t4, .l487_1
    beqz t3, .l487_2
    lui t4, 8
    addi t4, t4, -1
    srli t0, a1, 17
    addi t3, t6, 1
    beqz t0, .l487_3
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
    j .l487_4
.l487_0:
    and t4, t5, t2
    and a6, a6, t6
    beq t4, t0, .l487_5
    sltu s1, t0, t4
    j .l487_6
.l487_5:
    snez s1, a6
.l487_6:
    lui a1, 524280
    beqz s1, .l487_7
.l487_8:
    li a0, 0
.l487_9:
    li a3, 0
    li a4, 0
    j .l487_10
.l487_7:
    or a4, a5, a4
    beqz a4, .l487_11
    lui a4, 524272
    xor a4, t4, a4
    or a4, a6, a4
    bnez a4, .l487_11
    li a0, 0
    li a3, 0
    j .l487_10
.l487_1:
    li a0, 0
    li a3, 0
    li a4, 0
    beqz t3, .l487_12
    or a1, a2, t0
    j .l487_10
.l487_11:
    and a4, a7, t2
    lui a6, 524272
    and a5, t1, t6
    beq a4, a6, .l487_13
    sltu a6, a6, a4
    bnez a6, .l487_8
    j .l487_14
.l487_2:
    li a0, 0
    li a3, 0
    li a4, 0
    mv a1, a2
    j .l487_10
.l487_3:
    slli a1, t5, 16
    srli a1, a1, 16
    or t0, a6, a5
    or t5, a1, a4
    or t0, t0, t5
    beqz t0, .l487_4
    or t0, a6, a1
    beqz t0, .l487_15
    li t0, 0
    li t5, 32
    li t6, 64
    li s1, 32
    mv s3, a6
    mv s2, a1
.l487_16:
    neg s6, s1
    sub s4, t5, s1
    srl s5, s2, s6
    bltz s4, .l487_17
    mv s6, s5
    j .l487_18
.l487_17:
    sub s7, t6, s1
    srl s6, s3, s6
    not s7, s7
    slli s8, s2, 1
    sll s7, s8, s7
    or s6, s6, s7
.l487_18:
    srai s4, s4, 31
    and s4, s4, s5
    or s4, s6, s4
    snez s4, s4
    addi s4, s4, -1
    and s4, s4, s1
    addi s6, s4, -32
    sll s5, s3, s4
    bltz s6, .l487_19
    mv s2, s5
    j .l487_20
.l487_19:
    sll s2, s2, s4
    not s7, s4
    srli s3, s3, 1
    srl s3, s3, s7
    or s2, s2, s3
.l487_20:
    srai s3, s6, 31
    and s3, s3, s5
    srli s1, s1, 1
    add t0, s4, t0
    bnez s1, .l487_16
    or t5, s3, s2
    seqz t5, t5
    add t0, t0, t5
    bnez t0, .l487_21
    j .l487_22
.l487_12:
    lui a1, 524280
    j .l487_10
.l487_13:
    snez a6, a5
    bnez a6, .l487_8
.l487_14:
    or a0, a3, a0
    beqz a0, .l487_23
    lui a0, 524272
    xor a0, a4, a0
    or a0, a5, a0
    beqz a0, .l487_9
.l487_23:
    and a0, t5, a7
    and a0, a0, t0
    lui a5, 524272
    beq a0, a5, .l487_8
    li a0, 0
    li a3, 0
    li a4, 0
    xor a1, t3, a5
    snez a1, a1
    addi a1, a1, -1
    and a1, a1, t0
    or a1, a2, a1
    j .l487_10
.l487_15:
    li t5, 32
    li t6, 64
    li s1, 32
    mv s3, a5
    mv s2, a4
.l487_24:
    neg s6, s1
    sub s4, t5, s1
    srl s5, s2, s6
    bltz s4, .l487_25
    mv s6, s5
    j .l487_26
.l487_25:
    sub s7, t6, s1
    srl s6, s3, s6
    not s7, s7
    slli s8, s2, 1
    sll s7, s8, s7
    or s6, s6, s7
.l487_26:
    srai s4, s4, 31
    and s4, s4, s5
    or s4, s6, s4
    snez s4, s4
    addi s4, s4, -1
    and s4, s4, s1
    addi s6, s4, -32
    sll s5, s3, s4
    bltz s6, .l487_27
    mv s2, s5
    j .l487_28
.l487_27:
    sll s2, s2, s4
    not s7, s4
    srli s3, s3, 1
    srl s3, s3, s7
    or s2, s2, s3
.l487_28:
    srai s3, s6, 31
    and s3, s3, s5
    srli s1, s1, 1
    add t0, s4, t0
    bnez s1, .l487_24
    or t5, s3, s2
    seqz t5, t5
    add t0, t0, t5
    addi t0, t0, 64
.l487_21:
    li t5, 64
    blt t0, t5, .l487_29
    addi t5, t0, -96
    sll a6, a5, t0
    bltz t5, .l487_30
    mv a1, a6
    j .l487_31
.l487_29:
    not t5, t0
    addi t6, t0, -32
    sll s2, a6, t0
    bltz t6, .l487_32
    mv a1, s2
    j .l487_33
.l487_30:
    not a1, t0
    srli a5, a5, 1
    srl a1, a5, a1
    sll a4, a4, t0
    or a1, a4, a1
.l487_31:
    li a5, 0
    li a4, 0
    srai t5, t5, 31
    and a6, t5, a6
    j .l487_22
.l487_32:
    srli a6, a6, 1
    srl a6, a6, t5
    sll a1, a1, t0
    or a1, a1, a6
.l487_33:
    srai s1, t6, 31
    neg a6, t0
    li s3, 32
    sub s3, s3, t0
    srl s4, a4, a6
    bltz s3, .l487_34
    mv a6, s4
    j .l487_35
.l487_34:
    li s5, 64
    sub s5, s5, t0
    srl a6, a5, a6
    not s5, s5
    slli s6, a4, 1
    sll s5, s6, s5
    or a6, a6, s5
.l487_35:
    and s2, s1, s2
    srai s3, s3, 31
    and s4, s3, s4
    sll s3, a5, t0
    bltz t6, .l487_36
    mv a4, s3
    j .l487_37
.l487_36:
    srli a5, a5, 1
    srl a5, a5, t5
    sll a4, a4, t0
    or a4, a4, a5
.l487_37:
    or a1, s4, a1
    or a6, a6, s2
    and a5, s1, s3
.l487_22:
    li t5, 16
    sub t0, t5, t0
.l487_4:
    srli t5, a7, 16
    and t5, t5, t4
    beqz t5, .l487_38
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
    j .l487_39
.l487_38:
    lui t2, 16
    li t3, -1
    addi t2, t2, -1
    and t1, t1, t3
    and a7, a7, t2
    or t2, t1, a3
    or t3, a7, a0
    or t2, t2, t3
    beqz t2, .l487_40
    or t2, t1, a7
    beqz t2, .l487_41
    li t2, 0
    li t3, 32
    li t4, 64
    li t5, 32
    mv s1, t1
    mv t6, a7
.l487_42:
    neg s4, t5
    sub s2, t3, t5
    srl s3, t6, s4
    bltz s2, .l487_43
    mv s4, s3
    j .l487_44
.l487_43:
    sub s5, t4, t5
    srl s4, s1, s4
    not s5, s5
    slli s6, t6, 1
    sll s5, s6, s5
    or s4, s4, s5
.l487_44:
    srai s2, s2, 31
    and s2, s2, s3
    or s2, s4, s2
    snez s2, s2
    addi s2, s2, -1
    and s2, s2, t5
    addi s4, s2, -32
    sll s3, s1, s2
    bltz s4, .l487_45
    mv t6, s3
    j .l487_46
.l487_45:
    sll t6, t6, s2
    not s5, s2
    srli s1, s1, 1
    srl s1, s1, s5
    or t6, t6, s1
.l487_46:
    srai s1, s4, 31
    and s1, s1, s3
    srli t5, t5, 1
    add t2, s2, t2
    bnez t5, .l487_42
    or t3, s1, t6
    seqz t3, t3
    add t2, t2, t3
    bnez t2, .l487_47
    j .l487_48
.l487_40:
    li t5, 0
    j .l487_39
.l487_41:
    li t3, 32
    li t4, 64
    li t5, 32
    mv s1, a3
    mv t6, a0
.l487_49:
    neg s4, t5
    sub s2, t3, t5
    srl s3, t6, s4
    bltz s2, .l487_50
    mv s4, s3
    j .l487_51
.l487_50:
    sub s5, t4, t5
    srl s4, s1, s4
    not s5, s5
    slli s6, t6, 1
    sll s5, s6, s5
    or s4, s4, s5
.l487_51:
    srai s2, s2, 31
    and s2, s2, s3
    or s2, s4, s2
    snez s2, s2
    addi s2, s2, -1
    and s2, s2, t5
    addi s4, s2, -32
    sll s3, s1, s2
    bltz s4, .l487_52
    mv t6, s3
    j .l487_53
.l487_52:
    sll t6, t6, s2
    not s5, s2
    srli s1, s1, 1
    srl s1, s1, s5
    or t6, t6, s1
.l487_53:
    srai s1, s4, 31
    and s1, s1, s3
    srli t5, t5, 1
    add t2, s2, t2
    bnez t5, .l487_49
    or t3, s1, t6
    seqz t3, t3
    add t2, t2, t3
    addi t2, t2, 64
.l487_47:
    li t3, 64
    blt t2, t3, .l487_54
    addi t3, t2, -96
    sll t1, a3, t2
    bltz t3, .l487_55
    mv a7, t1
    j .l487_56
.l487_54:
    not t3, t2
    addi t4, t2, -32
    sll t6, t1, t2
    bltz t4, .l487_57
    mv a7, t6
    j .l487_58
.l487_55:
    not a7, t2
    srli a3, a3, 1
    srl a3, a3, a7
    sll a0, a0, t2
    or a7, a0, a3
.l487_56:
    li a3, 0
    li a0, 0
    srai t3, t3, 31
    and t1, t3, t1
    j .l487_48
.l487_57:
    srli t1, t1, 1
    srl t1, t1, t3
    sll a7, a7, t2
    or a7, a7, t1
.l487_58:
    srai t5, t4, 31
    neg t1, t2
    li s1, 32
    sub s1, s1, t2
    srl s2, a0, t1
    bltz s1, .l487_59
    mv t1, s2
    j .l487_60
.l487_59:
    li s3, 64
    sub s3, s3, t2
    srl t1, a3, t1
    not s3, s3
    slli s4, a0, 1
    sll s3, s4, s3
    or t1, t1, s3
.l487_60:
    and t6, t5, t6
    srai s1, s1, 31
    and s2, s1, s2
    sll s1, a3, t2
    bltz t4, .l487_61
    mv a0, s1
    j .l487_62
.l487_61:
    srli a3, a3, 1
    srl a3, a3, t3
    sll a0, a0, t2
    or a0, a0, a3
.l487_62:
    or a7, s2, a7
    or t1, t1, t6
    and a3, t5, s1
.l487_48:
    li t3, 16
    sub t5, t3, t2
.l487_39:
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
    beq t4, a5, .l487_63
    sltu a3, t4, a5
    j .l487_64
.l487_63:
    sltu a3, t3, a4
.l487_64:
    lui s4, 4
    or a0, t6, s1
    or t1, t1, s2
    or s1, s3, s5
    beq t2, a7, .l487_65
    sltu t6, t2, a7
    j .l487_66
.l487_65:
    sltu t6, a0, t1
.l487_66:
    addi s4, s4, -2
    sub t0, t0, t5
    beqz s1, .l487_67
    mv t6, a3
.l487_67:
    add a3, t0, s4
    bnez t6, .l487_68
    addi a3, a3, 1
    j .l487_69
.l487_68:
    andi a6, a6, -2
    srli t0, t2, 31
    or t3, t0, a6
    srli a6, a0, 31
    slli t2, t2, 1
    or t2, t2, a6
    slli a0, a0, 1
    mv t4, a1
.l487_69:
    li a6, 0
    li a1, 0
    li t0, 0
    li t5, 0
    li t6, 1
    li s3, 128
    li s1, 64
    li s2, 12
.l487_70:
    mv s4, s3
    beq t4, a5, .l487_71
    sltu s3, t4, a5
    bne t2, a7, .l487_72
.l487_73:
    sltu s5, a0, t1
    j .l487_74
.l487_71:
    sltu s3, t3, a4
    beq t2, a7, .l487_73
.l487_72:
    sltu s5, t2, a7
.l487_74:
    xor s6, t3, a4
    xor s7, t4, a5
    or s6, s6, s7
    beqz s6, .l487_75
    mv s5, s3
.l487_75:
    addi s3, s4, -1
    bnez s5, .l487_76
    sltu s5, a0, t1
    mv s6, s5
    beq t2, a7, .l487_77
    sltu s6, t2, a7
.l487_77:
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
    bltu s3, s1, .l487_78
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
    j .l487_76
.l487_78:
    sll s4, t6, s3
    addi s5, s3, -32
    slti s6, s5, 0
    addi s6, s6, -1
    and s6, s6, s4
    srai s5, s5, 31
    and s4, s5, s4
    or a6, s4, a6
    or a1, s6, a1
.l487_76:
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
    bltu s2, s3, .l487_70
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
.l487_10:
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
    beq t2, a0, .l489_0
    sltu a5, a0, t2
    j .l489_1
.l489_0:
    snez a5, a4
.l489_1:
    li a0, 1
    bnez a5, .l489_2
    lw a5, 4(a2)
    lw a2, 0(a2)
    lw a7, 12(a1)
    lw t0, 8(a1)
    lw a6, 4(a1)
    lw a1, 0(a1)
    or t3, a2, a5
    beqz t3, .l489_3
    lui t3, 524272
    xor t2, t2, t3
    or t2, a4, t2
    bnez t2, .l489_3
.l489_2:
    ret
.l489_3:
    lui t2, 524288
    li t3, -1
    addi t2, t2, -1
    and t2, a7, t2
    lui t4, 524272
    and t3, t0, t3
    beq t2, t4, .l489_4
    sltu t4, t4, t2
    bnez t4, .l489_2
    j .l489_5
.l489_4:
    snez t4, t3
    bnez t4, .l489_2
.l489_5:
    or t4, a1, a6
    beqz t4, .l489_6
    lui t4, 524272
    xor t2, t2, t4
    or t2, t3, t2
    beqz t2, .l489_2
.l489_6:
    srli t2, a4, 31
    or t1, t1, t2
    slli t2, a4, 1
    or t2, t2, a2
    or t1, t1, a5
    or t1, t2, t1
    bnez t1, .l489_7
    srli t1, t0, 31
    slli t2, a7, 1
    or t1, t2, t1
    slli t2, t0, 1
    or t2, t2, a1
    or t1, t1, a6
    or t1, t2, t1
    beqz t1, .l489_8
.l489_7:
    srli t1, a3, 31
    srli t2, a7, 31
    bne t1, t2, .l489_2
    xor a0, a4, t0
    xor a3, a3, a7
    or a0, a0, a3
    xor a1, a2, a1
    xor a2, a5, a6
    or a1, a1, a2
    or a0, a0, a1
    snez a0, a0
    ret
.l489_8:
    li a0, 0
    ret

__netf2:
    mv a2, a0
    lw a3, 12(a0)
    lw a4, 8(a0)
    slli t1, a3, 1
    srli t2, t1, 1
    lui a0, 524272
    beq t2, a0, .l490_0
    sltu a5, a0, t2
    j .l490_1
.l490_0:
    snez a5, a4
.l490_1:
    li a0, 1
    bnez a5, .l490_2
    lw a5, 4(a2)
    lw a2, 0(a2)
    lw a7, 12(a1)
    lw t0, 8(a1)
    lw a6, 4(a1)
    lw a1, 0(a1)
    or t3, a2, a5
    beqz t3, .l490_3
    lui t3, 524272
    xor t2, t2, t3
    or t2, a4, t2
    bnez t2, .l490_3
.l490_2:
    ret
.l490_3:
    lui t2, 524288
    li t3, -1
    addi t2, t2, -1
    and t2, a7, t2
    lui t4, 524272
    and t3, t0, t3
    beq t2, t4, .l490_4
    sltu t4, t4, t2
    bnez t4, .l490_2
    j .l490_5
.l490_4:
    snez t4, t3
    bnez t4, .l490_2
.l490_5:
    or t4, a1, a6
    beqz t4, .l490_6
    lui t4, 524272
    xor t2, t2, t4
    or t2, t3, t2
    beqz t2, .l490_2
.l490_6:
    srli t2, a4, 31
    or t1, t1, t2
    slli t2, a4, 1
    or t2, t2, a2
    or t1, t1, a5
    or t1, t2, t1
    bnez t1, .l490_7
    srli t1, t0, 31
    slli t2, a7, 1
    or t1, t2, t1
    slli t2, t0, 1
    or t2, t2, a1
    or t1, t1, a6
    or t1, t2, t1
    beqz t1, .l490_8
.l490_7:
    srli t1, a3, 31
    srli t2, a7, 31
    bne t1, t2, .l490_2
    xor a0, a4, t0
    xor a3, a3, a7
    or a0, a0, a3
    xor a1, a2, a1
    xor a2, a5, a6
    or a1, a1, a2
    or a0, a0, a1
    snez a0, a0
    ret
.l490_8:
    li a0, 0
    ret

__lttf2:
    mv a2, a0
    lw a3, 12(a0)
    lw a4, 8(a0)
    slli t1, a3, 1
    srli t2, t1, 1
    lui a0, 524272
    beq t2, a0, .l491_0
    sltu a5, a0, t2
    j .l491_1
.l491_0:
    snez a5, a4
.l491_1:
    li a0, 2
    bnez a5, .l491_2
    lw a6, 12(a1)
    lw a5, 4(a2)
    lw a2, 0(a2)
    lw t0, 8(a1)
    lw a7, 4(a1)
    lw a1, 0(a1)
    or t3, a2, a5
    beqz t3, .l491_3
    lui t3, 524272
    xor t2, t2, t3
    or t2, a4, t2
    bnez t2, .l491_3
.l491_2:
    ret
.l491_3:
    lui t2, 524288
    li t3, -1
    addi t2, t2, -1
    and t2, a6, t2
    lui t4, 524272
    and t3, t0, t3
    beq t2, t4, .l491_4
    sltu t4, t4, t2
    bnez t4, .l491_2
    j .l491_5
.l491_4:
    snez t4, t3
    bnez t4, .l491_2
.l491_5:
    or t4, a1, a7
    beqz t4, .l491_6
    lui t4, 524272
    xor t2, t2, t4
    or t2, t3, t2
    beqz t2, .l491_2
.l491_6:
    srli a0, a4, 31
    or a0, t1, a0
    slli t1, a4, 1
    or t1, t1, a2
    or a0, a0, a5
    or a0, t1, a0
    bnez a0, .l491_7
    srli a0, t0, 31
    slli t1, a6, 1
    or a0, t1, a0
    slli t1, t0, 1
    or t1, t1, a1
    or a0, a0, a7
    or a0, t1, a0
    beqz a0, .l491_2
.l491_7:
    srli a0, a3, 31
    srli t1, a6, 31
    bne a0, t1, .l491_8
    xor t1, a4, t0
    xor t2, a3, a6
    or t1, t1, t2
    bnez t1, .l491_9
    xor a3, a2, a1
    xor a4, a5, a7
    or a3, a3, a4
    bnez a3, .l491_10
    li a0, 0
    ret
.l491_8:
    srai a3, a3, 31
    ori a0, a3, 1
    ret
.l491_9:
    beq a3, a6, .l491_11
    sltu a1, a3, a6
    j .l491_12
.l491_10:
    beq a5, a7, .l491_13
    sltu a1, a5, a7
    j .l491_12
.l491_11:
    sltu a1, a4, t0
    j .l491_12
.l491_13:
    sltu a1, a2, a1
.l491_12:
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
    beq t2, a0, .l492_0
    sltu a5, a0, t2
    j .l492_1
.l492_0:
    snez a5, a4
.l492_1:
    li a0, 2
    bnez a5, .l492_2
    lw a6, 12(a1)
    lw a5, 4(a2)
    lw a2, 0(a2)
    lw t0, 8(a1)
    lw a7, 4(a1)
    lw a1, 0(a1)
    or t3, a2, a5
    beqz t3, .l492_3
    lui t3, 524272
    xor t2, t2, t3
    or t2, a4, t2
    bnez t2, .l492_3
.l492_2:
    ret
.l492_3:
    lui t2, 524288
    li t3, -1
    addi t2, t2, -1
    and t2, a6, t2
    lui t4, 524272
    and t3, t0, t3
    beq t2, t4, .l492_4
    sltu t4, t4, t2
    bnez t4, .l492_2
    j .l492_5
.l492_4:
    snez t4, t3
    bnez t4, .l492_2
.l492_5:
    or t4, a1, a7
    beqz t4, .l492_6
    lui t4, 524272
    xor t2, t2, t4
    or t2, t3, t2
    beqz t2, .l492_2
.l492_6:
    srli a0, a4, 31
    or a0, t1, a0
    slli t1, a4, 1
    or t1, t1, a2
    or a0, a0, a5
    or a0, t1, a0
    bnez a0, .l492_7
    srli a0, t0, 31
    slli t1, a6, 1
    or a0, t1, a0
    slli t1, t0, 1
    or t1, t1, a1
    or a0, a0, a7
    or a0, t1, a0
    beqz a0, .l492_2
.l492_7:
    srli a0, a3, 31
    srli t1, a6, 31
    bne a0, t1, .l492_8
    xor t1, a4, t0
    xor t2, a3, a6
    or t1, t1, t2
    bnez t1, .l492_9
    xor a3, a2, a1
    xor a4, a5, a7
    or a3, a3, a4
    bnez a3, .l492_10
    li a0, 0
    ret
.l492_8:
    srai a3, a3, 31
    ori a0, a3, 1
    ret
.l492_9:
    beq a3, a6, .l492_11
    sltu a1, a3, a6
    j .l492_12
.l492_10:
    beq a5, a7, .l492_13
    sltu a1, a5, a7
    j .l492_12
.l492_11:
    sltu a1, a4, t0
    j .l492_12
.l492_13:
    sltu a1, a2, a1
.l492_12:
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
    beq t3, a0, .l493_0
    sltu a5, a0, t3
    j .l493_1
.l493_0:
    snez a5, a4
.l493_1:
    li a0, -1
    bnez a5, .l493_2
    lw a6, 12(a1)
    lw a5, 4(a2)
    lw a2, 0(a2)
    lw t0, 8(a1)
    lw a7, 4(a1)
    lw a1, 0(a1)
    or t4, a2, a5
    li a0, -1
    beqz t4, .l493_3
    lui t4, 524272
    xor t3, t3, t4
    or t3, a4, t3
    bnez t3, .l493_3
.l493_2:
    ret
.l493_3:
    lui t3, 524288
    addi t3, t3, -1
    and t3, a6, t3
    lui t4, 524272
    and t2, t0, t2
    beq t3, t4, .l493_4
    sltu t4, t4, t3
    bnez t4, .l493_2
    j .l493_5
.l493_4:
    snez t4, t2
    bnez t4, .l493_2
.l493_5:
    or t4, a1, a7
    beqz t4, .l493_6
    lui t4, 524272
    xor t3, t3, t4
    or t2, t2, t3
    beqz t2, .l493_2
.l493_6:
    srli a0, a4, 31
    or a0, t1, a0
    slli t1, a4, 1
    or t1, t1, a2
    or a0, a0, a5
    or a0, t1, a0
    bnez a0, .l493_7
    srli a0, t0, 31
    slli t1, a6, 1
    or a0, t1, a0
    slli t1, t0, 1
    or t1, t1, a1
    or a0, a0, a7
    or a0, t1, a0
    beqz a0, .l493_2
.l493_7:
    srli a0, a3, 31
    srli t1, a6, 31
    bne a0, t1, .l493_8
    xor t1, a4, t0
    xor t2, a3, a6
    or t1, t1, t2
    bnez t1, .l493_9
    xor a3, a2, a1
    xor a4, a5, a7
    or a3, a3, a4
    bnez a3, .l493_10
    li a0, 0
    ret
.l493_8:
    srai a3, a3, 31
    ori a0, a3, 1
    ret
.l493_9:
    beq a3, a6, .l493_11
    sltu a1, a3, a6
    j .l493_12
.l493_10:
    beq a5, a7, .l493_13
    sltu a1, a5, a7
    j .l493_12
.l493_11:
    sltu a1, a4, t0
    j .l493_12
.l493_13:
    sltu a1, a2, a1
.l493_12:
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
    beq t3, a0, .l494_0
    sltu a5, a0, t3
    j .l494_1
.l494_0:
    snez a5, a4
.l494_1:
    li a0, -1
    bnez a5, .l494_2
    lw a6, 12(a1)
    lw a5, 4(a2)
    lw a2, 0(a2)
    lw t0, 8(a1)
    lw a7, 4(a1)
    lw a1, 0(a1)
    or t4, a2, a5
    li a0, -1
    beqz t4, .l494_3
    lui t4, 524272
    xor t3, t3, t4
    or t3, a4, t3
    bnez t3, .l494_3
.l494_2:
    ret
.l494_3:
    lui t3, 524288
    addi t3, t3, -1
    and t3, a6, t3
    lui t4, 524272
    and t2, t0, t2
    beq t3, t4, .l494_4
    sltu t4, t4, t3
    bnez t4, .l494_2
    j .l494_5
.l494_4:
    snez t4, t2
    bnez t4, .l494_2
.l494_5:
    or t4, a1, a7
    beqz t4, .l494_6
    lui t4, 524272
    xor t3, t3, t4
    or t2, t2, t3
    beqz t2, .l494_2
.l494_6:
    srli a0, a4, 31
    or a0, t1, a0
    slli t1, a4, 1
    or t1, t1, a2
    or a0, a0, a5
    or a0, t1, a0
    bnez a0, .l494_7
    srli a0, t0, 31
    slli t1, a6, 1
    or a0, t1, a0
    slli t1, t0, 1
    or t1, t1, a1
    or a0, a0, a7
    or a0, t1, a0
    beqz a0, .l494_2
.l494_7:
    srli a0, a3, 31
    srli t1, a6, 31
    bne a0, t1, .l494_8
    xor t1, a4, t0
    xor t2, a3, a6
    or t1, t1, t2
    bnez t1, .l494_9
    xor a3, a2, a1
    xor a4, a5, a7
    or a3, a3, a4
    bnez a3, .l494_10
    li a0, 0
    ret
.l494_8:
    srai a3, a3, 31
    ori a0, a3, 1
    ret
.l494_9:
    beq a3, a6, .l494_11
    sltu a1, a3, a6
    j .l494_12
.l494_10:
    beq a5, a7, .l494_13
    sltu a1, a5, a7
    j .l494_12
.l494_11:
    sltu a1, a4, t0
    j .l494_12
.l494_13:
    sltu a1, a2, a1
.l494_12:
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
    beq t0, a2, .l495_0
    sltu t1, a2, t0
    j .l495_1
.l495_0:
    snez t1, a5
.l495_1:
    lw a6, 12(a1)
    lw a3, 8(a1)
    li a4, -1
    addi a7, a7, -1
    li a2, 1
    bnez t1, .l495_2
    lui a2, 524272
    xor a2, t0, a2
    or a2, a5, a2
    bnez a2, .l495_3
    lw a2, 4(a0)
    lw a0, 0(a0)
    or a0, a0, a2
    snez a2, a0
    j .l495_2
.l495_3:
    li a2, 0
.l495_2:
    and a0, a6, a7
    lui a5, 524272
    and a3, a3, a4
    beq a0, a5, .l495_4
    sltu a5, a5, a0
    j .l495_5
.l495_4:
    snez a5, a3
.l495_5:
    li a4, 1
    bnez a5, .l495_6
    lui a4, 524272
    xor a0, a0, a4
    or a0, a3, a0
    bnez a0, .l495_7
    lw a0, 4(a1)
    lw a1, 0(a1)
    or a0, a1, a0
    snez a4, a0
    j .l495_6
.l495_7:
    li a4, 0
.l495_6:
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
    beqz a4, .l496_0
    li a3, 2047
    bne a4, a3, .l496_1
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
    j .l496_2
.l496_0:
    or a3, a0, a1
    beqz a3, .l496_3
    li a3, 0
    li a4, 32
    li a5, 64
    li a6, 32
    mv t0, a0
    mv a7, a1
.l496_4:
    neg t3, a6
    sub t1, a4, a6
    srl t2, a7, t3
    bltz t1, .l496_5
    mv t3, t2
    j .l496_6
.l496_5:
    sub t4, a5, a6
    srl t3, t0, t3
    not t4, t4
    slli t5, a7, 1
    sll t4, t5, t4
    or t3, t3, t4
.l496_6:
    srai t1, t1, 31
    and t1, t1, t2
    or t1, t3, t1
    snez t1, t1
    addi t1, t1, -1
    and t1, t1, a6
    addi t3, t1, -32
    sll t2, t0, t1
    bltz t3, .l496_7
    mv a7, t2
    j .l496_8
.l496_7:
    sll a7, a7, t1
    not t4, t1
    srli t0, t0, 1
    srl t0, t0, t4
    or a7, a7, t0
.l496_8:
    srai t0, t3, 31
    and t0, t0, t2
    srli a6, a6, 1
    add a3, t1, a3
    bnez a6, .l496_4
    or a4, t0, a7
    seqz a4, a4
    add a4, a3, a4
    li a3, 15
    slli a3, a3, 10
    sub a3, a3, a4
    addi a3, a3, 12
    beqz a4, .l496_9
    li a5, 64
    bltu a4, a5, .l496_10
    sw zero, 28(sp)
    sw zero, 24(sp)
    j .l496_11
.l496_1:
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
.l496_2:
    slli a0, a0, 28
    j .l496_12
.l496_3:
    li a0, 0
    li a4, 0
    j .l496_12
.l496_9:
    sw a0, 24(sp)
    sw a1, 28(sp)
    j .l496_11
.l496_10:
    addi a6, a4, -32
    sll a5, a0, a4
    bltz a6, .l496_13
    mv a0, a5
    j .l496_14
.l496_13:
    not a7, a4
    srli a0, a0, 1
    srl a0, a0, a7
    sll a1, a1, a4
    or a0, a1, a0
.l496_14:
    srai a1, a6, 31
    and a1, a1, a5
    sw a1, 24(sp)
    sw a0, 28(sp)
.l496_11:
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
.l496_12:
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
    beqz a5, .l497_0
    li a4, 2047
    bne a5, a4, .l497_1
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
    j .l497_2
.l497_0:
    or a3, a1, a0
    beqz a3, .l497_3
    li a3, 0
    li a4, 32
    li a5, 64
    li a6, 32
    mv t0, a1
    mv a7, a0
.l497_4:
    neg t3, a6
    sub t1, a4, a6
    srl t2, a7, t3
    bltz t1, .l497_5
    mv t3, t2
    j .l497_6
.l497_5:
    sub t4, a5, a6
    srl t3, t0, t3
    not t4, t4
    slli t5, a7, 1
    sll t4, t5, t4
    or t3, t3, t4
.l497_6:
    srai t1, t1, 31
    and t1, t1, t2
    or t1, t3, t1
    snez t1, t1
    addi t1, t1, -1
    and t1, t1, a6
    addi t3, t1, -32
    sll t2, t0, t1
    bltz t3, .l497_7
    mv a7, t2
    j .l497_8
.l497_7:
    sll a7, a7, t1
    not t4, t1
    srli t0, t0, 1
    srl t0, t0, t4
    or a7, a7, t0
.l497_8:
    srai t0, t3, 31
    and t0, t0, t2
    srli a6, a6, 1
    add a3, t1, a3
    bnez a6, .l497_4
    or a4, t0, a7
    seqz a4, a4
    add a4, a3, a4
    li a3, 15
    slli a3, a3, 10
    sub a3, a3, a4
    addi a3, a3, 12
    beqz a4, .l497_9
    li a5, 64
    bltu a4, a5, .l497_10
    sw zero, 28(sp)
    sw zero, 24(sp)
    j .l497_11
.l497_1:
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
.l497_2:
    slli a1, a1, 28
    j .l497_12
.l497_3:
    li a4, 0
    li a1, 0
    li a5, 0
    j .l497_12
.l497_10:
    addi a6, a4, -32
    sll a5, a1, a4
    bltz a6, .l497_13
    mv a0, a5
    j .l497_14
.l497_13:
    not a7, a4
    srli a1, a1, 1
    srl a1, a1, a7
    sll a0, a0, a4
    or a0, a0, a1
.l497_14:
    srai a1, a6, 31
    and a1, a1, a5
.l497_9:
    sw a1, 24(sp)
    sw a0, 28(sp)
.l497_11:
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
.l497_12:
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
    beqz a4, .l498_0
    li a1, 255
    bne a4, a1, .l498_1
    srli a5, a0, 7
    lui a6, 524272
    beqz a0, .l498_2
    lui a6, 524280
.l498_2:
    li a1, 0
    li a3, 0
    slli a4, a0, 25
    or a2, a6, a2
    or a2, a2, a5
    j .l498_3
.l498_0:
    li a1, 0
    beqz a0, .l498_4
    li a7, 0
    li a3, 32
    li a4, 64
    li a5, 32
    mv a6, a0
.l498_5:
    neg t2, a5
    sub t0, a3, a5
    srl t1, a6, t2
    bltz t0, .l498_6
    mv t2, t1
    j .l498_7
.l498_6:
    sub t3, a4, a5
    srl t2, a7, t2
    not t3, t3
    slli t4, a6, 1
    sll t3, t4, t3
    or t2, t2, t3
.l498_7:
    srai t0, t0, 31
    and t0, t0, t1
    or t0, t2, t0
    snez t0, t0
    addi t0, t0, -1
    and t0, t0, a5
    addi t2, t0, -32
    sll t1, a7, t0
    bltz t2, .l498_8
    mv a6, t1
    j .l498_9
.l498_8:
    sll a6, a6, t0
    not t3, t0
    srli a7, a7, 1
    srl a7, a7, t3
    or a6, a6, a7
.l498_9:
    srai a7, t2, 31
    and a7, a7, t1
    srli a5, a5, 1
    add a1, t0, a1
    bnez a5, .l498_5
    or a3, a7, a6
    seqz a3, a3
    add a1, a1, a3
    lui a3, 4
    addi a3, a3, -128
    sub a3, a3, a1
    addi a3, a3, 9
    beqz a1, .l498_10
    li a4, 64
    bltu a1, a4, .l498_11
    sw zero, 28(sp)
    sw zero, 24(sp)
    j .l498_12
.l498_1:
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
    j .l498_3
.l498_4:
    li a3, 0
    li a4, 0
    j .l498_3
.l498_11:
    sll a0, a0, a1
    addi a1, a1, -32
    srai a1, a1, 31
    and a0, a1, a0
.l498_10:
    sw zero, 24(sp)
    sw a0, 28(sp)
.l498_12:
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
.l498_3:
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
    beqz a4, .l499_0
    li a1, 255
    bne a4, a1, .l499_1
    srli a5, a0, 7
    lui a6, 524272
    beqz a0, .l499_2
    lui a6, 524280
.l499_2:
    li a1, 0
    li a3, 0
    slli a4, a0, 25
    or a2, a6, a2
    or a2, a2, a5
    j .l499_3
.l499_0:
    li a1, 0
    beqz a0, .l499_4
    li a7, 0
    li a3, 32
    li a4, 64
    li a5, 32
    mv a6, a0
.l499_5:
    neg t2, a5
    sub t0, a3, a5
    srl t1, a6, t2
    bltz t0, .l499_6
    mv t2, t1
    j .l499_7
.l499_6:
    sub t3, a4, a5
    srl t2, a7, t2
    not t3, t3
    slli t4, a6, 1
    sll t3, t4, t3
    or t2, t2, t3
.l499_7:
    srai t0, t0, 31
    and t0, t0, t1
    or t0, t2, t0
    snez t0, t0
    addi t0, t0, -1
    and t0, t0, a5
    addi t2, t0, -32
    sll t1, a7, t0
    bltz t2, .l499_8
    mv a6, t1
    j .l499_9
.l499_8:
    sll a6, a6, t0
    not t3, t0
    srli a7, a7, 1
    srl a7, a7, t3
    or a6, a6, a7
.l499_9:
    srai a7, t2, 31
    and a7, a7, t1
    srli a5, a5, 1
    add a1, t0, a1
    bnez a5, .l499_5
    or a3, a7, a6
    seqz a3, a3
    add a1, a1, a3
    lui a3, 4
    addi a3, a3, -128
    sub a3, a3, a1
    addi a3, a3, 9
    beqz a1, .l499_10
    li a4, 64
    bltu a1, a4, .l499_11
    sw zero, 28(sp)
    sw zero, 24(sp)
    j .l499_12
.l499_1:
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
    j .l499_3
.l499_4:
    li a3, 0
    li a4, 0
    j .l499_3
.l499_11:
    sll a0, a0, a1
    addi a1, a1, -32
    srai a1, a1, 31
    and a0, a1, a0
.l499_10:
    sw zero, 24(sp)
    sw a0, 28(sp)
.l499_12:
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
.l499_3:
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
    beq a3, a4, .l500_0
    sltu a5, a4, a3
    j .l500_1
.l500_0:
    snez a5, a6
.l500_1:
    lw a4, 4(a0)
    bnez a5, .l500_2
    lw a5, 0(a0)
    or t0, a5, a4
    beqz t0, .l500_3
    lui a0, 524272
    xor a0, a3, a0
    or a0, a6, a0
    bnez a0, .l500_3
.l500_2:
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
.l500_4:
    and a1, a1, a2
    or a0, a0, a1
    fmvp.d.x fa0, a3, a0
    ret
.l500_3:
    not a0, a1
    lui a3, 524272
    and a3, a0, a3
    lui a0, 524032
    beqz a3, .l500_4
    slli a3, a1, 1
    srli a7, a3, 17
    beqz a7, .l500_5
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
    j .l500_6
.l500_5:
    slli a3, a1, 16
    srli a3, a3, 16
    or a7, a6, a5
    or t1, a3, a4
    or a7, a7, t1
    beqz a7, .l500_7
    addi sp, sp, -16
    sw s0, 12(sp)
    sw s1, 8(sp)
    sw s2, 4(sp)
    or a7, a6, a3
    beqz a7, .l500_8
    li a7, 0
    li t0, 32
    li t1, 64
    li t2, 32
    mv t4, a6
    mv t3, a3
.l500_9:
    neg s0, t2
    sub t5, t0, t2
    srl t6, t3, s0
    bltz t5, .l500_10
    mv s0, t6
    j .l500_11
.l500_10:
    sub s1, t1, t2
    srl s0, t4, s0
    not s1, s1
    slli s2, t3, 1
    sll s1, s2, s1
    or s0, s0, s1
.l500_11:
    srai t5, t5, 31
    and t5, t5, t6
    or t5, s0, t5
    snez t5, t5
    addi t5, t5, -1
    and t5, t5, t2
    addi s0, t5, -32
    sll t6, t4, t5
    bltz s0, .l500_12
    mv t3, t6
    j .l500_13
.l500_12:
    sll t3, t3, t5
    not s1, t5
    srli t4, t4, 1
    srl t4, t4, s1
    or t3, t3, t4
.l500_13:
    srai s0, s0, 31
    and t4, s0, t6
    srli t2, t2, 1
    add a7, t5, a7
    bnez t2, .l500_9
    or t0, t4, t3
    seqz t0, t0
    add a7, a7, t0
    bnez a7, .l500_14
    j .l500_15
.l500_7:
    snez a0, t0
    or a0, a6, a0
    or a0, a0, a3
    bnez a0, .l500_16
    j .l500_17
.l500_8:
    li t0, 32
    li t1, 64
    li t2, 32
    mv t4, a5
    mv t3, a4
.l500_18:
    neg s0, t2
    sub t5, t0, t2
    srl t6, t3, s0
    bltz t5, .l500_19
    mv s0, t6
    j .l500_20
.l500_19:
    sub s1, t1, t2
    srl s0, t4, s0
    not s1, s1
    slli s2, t3, 1
    sll s1, s2, s1
    or s0, s0, s1
.l500_20:
    srai t5, t5, 31
    and t5, t5, t6
    or t5, s0, t5
    snez t5, t5
    addi t5, t5, -1
    and t5, t5, t2
    addi s0, t5, -32
    sll t6, t4, t5
    bltz s0, .l500_21
    mv t3, t6
    j .l500_22
.l500_21:
    sll t3, t3, t5
    not s1, t5
    srli t4, t4, 1
    srl t4, t4, s1
    or t3, t3, t4
.l500_22:
    srai s0, s0, 31
    and t4, s0, t6
    srli t2, t2, 1
    add a7, t5, a7
    bnez t2, .l500_18
    or t0, t4, t3
    seqz t0, t0
    add a7, a7, t0
    addi a7, a7, 64
.l500_14:
    li t0, 64
    blt a7, t0, .l500_23
    addi t0, a7, -96
    sll a6, a5, a7
    bltz t0, .l500_24
    mv a3, a6
    j .l500_25
.l500_23:
    not t0, a7
    addi t1, a7, -32
    sll t3, a6, a7
    bltz t1, .l500_26
    mv a3, t3
    j .l500_27
.l500_24:
    not a3, a7
    srli a5, a5, 1
    srl a3, a5, a3
    sll a4, a4, a7
    or a3, a4, a3
.l500_25:
    li a5, 0
    li a4, 0
    srai t0, t0, 31
    and a6, t0, a6
    j .l500_15
.l500_26:
    srli a6, a6, 1
    srl a6, a6, t0
    sll a3, a3, a7
    or a3, a3, a6
.l500_27:
    srai t2, t1, 31
    neg a6, a7
    li t4, 32
    sub t4, t4, a7
    srl t5, a4, a6
    bltz t4, .l500_28
    mv a6, t5
    j .l500_29
.l500_28:
    li t6, 64
    sub t6, t6, a7
    srl a6, a5, a6
    not t6, t6
    slli s0, a4, 1
    sll t6, s0, t6
    or a6, a6, t6
.l500_29:
    and t3, t2, t3
    srai t4, t4, 31
    and t5, t4, t5
    sll t4, a5, a7
    bltz t1, .l500_30
    mv a4, t4
    j .l500_31
.l500_30:
    srli a5, a5, 1
    srl a5, a5, t0
    sll a4, a4, a7
    or a4, a4, a5
.l500_31:
    or a3, t5, a3
    or a6, a6, t3
    and a5, t2, t4
.l500_15:
    li t0, 16
    sub a7, t0, a7
    lw s0, 12(sp)
    lw s1, 8(sp)
    lw s2, 4(sp)
    addi sp, sp, 16
.l500_6:
    or a4, a5, a4
    snez a4, a4
    or a4, a6, a4
    or a5, a4, a3
    beqz a5, .l500_32
    lui a5, 4
    addi a5, a5, 1022
    blt a5, a7, .l500_17
    li a5, -15
    li a0, 15
    slli a0, a0, 10
    slli a5, a5, 10
    blt a0, a7, .l500_33
    lui a0, 4
    addi a6, a0, -1086
    bge a7, a6, .l500_34
.l500_16:
    li a7, 0
    li a3, 0
    li a4, 1
    j .l500_35
.l500_32:
    li a3, 0
    li a0, 0
    j .l500_4
.l500_17:
    li a3, 0
    j .l500_4
.l500_33:
    add a7, a7, a5
    j .l500_35
.l500_34:
    addi a6, a0, -1023
    addi a0, a0, -1055
    sub t0, a0, a7
    sub a6, a6, a7
    bltz t0, .l500_36
    srl a0, a3, t0
    j .l500_37
.l500_36:
    srl a0, a4, a6
    not t1, a6
    slli t2, a3, 1
    sll t1, t2, t1
    or a0, a0, t1
.l500_37:
    srl a6, a3, a6
    srai t0, t0, 31
    add a7, a7, a5
    addi a5, a7, 31
    addi t1, a7, 63
    bltz a5, .l500_38
    sll t2, a4, a5
    j .l500_39
.l500_38:
    neg a7, a7
    srli t2, a4, 1
    srl a7, t2, a7
    sll a3, a3, t1
    or t2, a3, a7
.l500_39:
    li a7, 0
    and a3, t0, a6
    sll a4, a4, t1
    srai a5, a5, 31
    and a4, a5, a4
    or a4, a4, t2
    snez a4, a4
    or a4, a0, a4
.l500_35:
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
    j .l500_4

__trunctfdf2.ilp32:
    lw a1, 12(a0)
    lw a6, 8(a0)
    lui a2, 524288
    addi a3, a2, -1
    and a3, a1, a3
    lui a4, 524272
    beq a3, a4, .l501_0
    sltu a5, a4, a3
    j .l501_1
.l501_0:
    snez a5, a6
.l501_1:
    lw a4, 4(a0)
    bnez a5, .l501_2
    lw a5, 0(a0)
    or t0, a5, a4
    beqz t0, .l501_3
    lui a0, 524272
    xor a0, a3, a0
    or a0, a6, a0
    bnez a0, .l501_3
.l501_2:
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
.l501_4:
    and a1, a1, a2
    or a1, a3, a1
    ret
.l501_3:
    not a0, a1
    lui a3, 524272
    and a0, a0, a3
    lui a3, 524032
    beqz a0, .l501_4
    slli a0, a1, 1
    srli a7, a0, 17
    beqz a7, .l501_5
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
    j .l501_6
.l501_5:
    slli a0, a1, 16
    srli a0, a0, 16
    or a7, a6, a5
    or t1, a0, a4
    or a7, a7, t1
    beqz a7, .l501_7
    addi sp, sp, -16
    sw s0, 12(sp)
    sw s1, 8(sp)
    sw s2, 4(sp)
    or a7, a6, a0
    beqz a7, .l501_8
    li a7, 0
    li t0, 32
    li t1, 64
    li t2, 32
    mv t4, a6
    mv t3, a0
.l501_9:
    neg s0, t2
    sub t5, t0, t2
    srl t6, t3, s0
    bltz t5, .l501_10
    mv s0, t6
    j .l501_11
.l501_10:
    sub s1, t1, t2
    srl s0, t4, s0
    not s1, s1
    slli s2, t3, 1
    sll s1, s2, s1
    or s0, s0, s1
.l501_11:
    srai t5, t5, 31
    and t5, t5, t6
    or t5, s0, t5
    snez t5, t5
    addi t5, t5, -1
    and t5, t5, t2
    addi s0, t5, -32
    sll t6, t4, t5
    bltz s0, .l501_12
    mv t3, t6
    j .l501_13
.l501_12:
    sll t3, t3, t5
    not s1, t5
    srli t4, t4, 1
    srl t4, t4, s1
    or t3, t3, t4
.l501_13:
    srai s0, s0, 31
    and t4, s0, t6
    srli t2, t2, 1
    add a7, t5, a7
    bnez t2, .l501_9
    or t0, t4, t3
    seqz t0, t0
    add a7, a7, t0
    bnez a7, .l501_14
    j .l501_15
.l501_7:
    snez a3, t0
    or a3, a6, a3
    or a0, a3, a0
    bnez a0, .l501_16
    j .l501_17
.l501_8:
    li t0, 32
    li t1, 64
    li t2, 32
    mv t4, a5
    mv t3, a4
.l501_18:
    neg s0, t2
    sub t5, t0, t2
    srl t6, t3, s0
    bltz t5, .l501_19
    mv s0, t6
    j .l501_20
.l501_19:
    sub s1, t1, t2
    srl s0, t4, s0
    not s1, s1
    slli s2, t3, 1
    sll s1, s2, s1
    or s0, s0, s1
.l501_20:
    srai t5, t5, 31
    and t5, t5, t6
    or t5, s0, t5
    snez t5, t5
    addi t5, t5, -1
    and t5, t5, t2
    addi s0, t5, -32
    sll t6, t4, t5
    bltz s0, .l501_21
    mv t3, t6
    j .l501_22
.l501_21:
    sll t3, t3, t5
    not s1, t5
    srli t4, t4, 1
    srl t4, t4, s1
    or t3, t3, t4
.l501_22:
    srai s0, s0, 31
    and t4, s0, t6
    srli t2, t2, 1
    add a7, t5, a7
    bnez t2, .l501_18
    or t0, t4, t3
    seqz t0, t0
    add a7, a7, t0
    addi a7, a7, 64
.l501_14:
    li t0, 64
    blt a7, t0, .l501_23
    addi t0, a7, -96
    sll a6, a5, a7
    bltz t0, .l501_24
    mv a0, a6
    j .l501_25
.l501_23:
    not t0, a7
    addi t1, a7, -32
    sll t3, a6, a7
    bltz t1, .l501_26
    mv a0, t3
    j .l501_27
.l501_24:
    not a0, a7
    srli a5, a5, 1
    srl a0, a5, a0
    sll a4, a4, a7
    or a0, a4, a0
.l501_25:
    li a5, 0
    li a4, 0
    srai t0, t0, 31
    and a6, t0, a6
    j .l501_15
.l501_26:
    srli a6, a6, 1
    srl a6, a6, t0
    sll a0, a0, a7
    or a0, a0, a6
.l501_27:
    srai t2, t1, 31
    neg a6, a7
    li t4, 32
    sub t4, t4, a7
    srl t5, a4, a6
    bltz t4, .l501_28
    mv a6, t5
    j .l501_29
.l501_28:
    li t6, 64
    sub t6, t6, a7
    srl a6, a5, a6
    not t6, t6
    slli s0, a4, 1
    sll t6, s0, t6
    or a6, a6, t6
.l501_29:
    and t3, t2, t3
    srai t4, t4, 31
    and t5, t4, t5
    sll t4, a5, a7
    bltz t1, .l501_30
    mv a4, t4
    j .l501_31
.l501_30:
    srli a5, a5, 1
    srl a5, a5, t0
    sll a4, a4, a7
    or a4, a4, a5
.l501_31:
    or a0, t5, a0
    or a6, a6, t3
    and a5, t2, t4
.l501_15:
    li t0, 16
    sub a7, t0, a7
    lw s0, 12(sp)
    lw s1, 8(sp)
    lw s2, 4(sp)
    addi sp, sp, 16
.l501_6:
    or a4, a5, a4
    snez a4, a4
    or a4, a6, a4
    or a5, a4, a0
    beqz a5, .l501_32
    lui a5, 4
    addi a5, a5, 1022
    blt a5, a7, .l501_33
    li a5, -15
    li a3, 15
    slli a3, a3, 10
    slli a5, a5, 10
    blt a3, a7, .l501_34
    lui a3, 4
    addi a6, a3, -1086
    bge a7, a6, .l501_35
.l501_16:
    li a7, 0
    li a0, 0
    li a4, 1
    j .l501_36
.l501_32:
    li a0, 0
.l501_17:
    li a3, 0
    j .l501_4
.l501_33:
    li a0, 0
    j .l501_4
.l501_34:
    add a7, a7, a5
    j .l501_36
.l501_35:
    addi a6, a3, -1023
    addi a3, a3, -1055
    sub t0, a3, a7
    sub a6, a6, a7
    bltz t0, .l501_37
    srl a3, a0, t0
    j .l501_38
.l501_37:
    srl a3, a4, a6
    not t1, a6
    slli t2, a0, 1
    sll t1, t2, t1
    or a3, a3, t1
.l501_38:
    srl a6, a0, a6
    srai t0, t0, 31
    add a7, a7, a5
    addi a5, a7, 31
    addi t1, a7, 63
    bltz a5, .l501_39
    sll t2, a4, a5
    j .l501_40
.l501_39:
    neg a7, a7
    srli t2, a4, 1
    srl a7, t2, a7
    sll a0, a0, t1
    or t2, a0, a7
.l501_40:
    li a7, 0
    and a0, t0, a6
    sll a4, a4, t1
    srai a5, a5, 31
    and a4, a5, a4
    or a4, a4, t2
    snez a4, a4
    or a4, a3, a4
.l501_36:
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
    j .l501_4

__trunctfsf2:
    lw a1, 12(a0)
    lw a5, 8(a0)
    slli a2, a1, 1
    srli a6, a2, 1
    lui a3, 524272
    beq a6, a3, .l502_0
    sltu a3, a3, a6
    beqz a3, .l502_1
    j .l502_2
.l502_0:
    snez a3, a5
    bnez a3, .l502_2
.l502_1:
    lw a3, 4(a0)
    lw a4, 0(a0)
    or a7, a4, a3
    beqz a7, .l502_3
    lui a0, 524272
    xor a0, a6, a0
    or a0, a5, a0
    bnez a0, .l502_3
.l502_2:
    srli a5, a5, 25
    slli a0, a1, 7
    or a0, a5, a0
    slli a0, a0, 10
    srli a0, a0, 10
    lui a2, 523264
    or a0, a0, a2
.l502_4:
    lui a2, 524288
    and a1, a1, a2
    or a0, a0, a1
    fmv.w.x fa0, a0
    ret
.l502_3:
    not a0, a1
    lui a6, 524272
    and a6, a0, a6
    lui a0, 522240
    beqz a6, .l502_4
    srli a6, a2, 17
    beqz a6, .l502_5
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
    j .l502_6
.l502_5:
    slli a2, a1, 16
    srli a2, a2, 16
    or a6, a5, a4
    or t0, a2, a3
    or a6, a6, t0
    beqz a6, .l502_7
    addi sp, sp, -16
    sw s0, 12(sp)
    sw s1, 8(sp)
    or a6, a5, a2
    beqz a6, .l502_8
    li a6, 0
    li a7, 32
    li t0, 64
    li t1, 32
    mv t3, a5
    mv t2, a2
.l502_9:
    neg t6, t1
    sub t4, a7, t1
    srl t5, t2, t6
    bltz t4, .l502_10
    mv t6, t5
    j .l502_11
.l502_10:
    sub s0, t0, t1
    srl t6, t3, t6
    not s0, s0
    slli s1, t2, 1
    sll s0, s1, s0
    or t6, t6, s0
.l502_11:
    srai t4, t4, 31
    and t4, t4, t5
    or t4, t6, t4
    snez t4, t4
    addi t4, t4, -1
    and t4, t4, t1
    addi t6, t4, -32
    sll t5, t3, t4
    bltz t6, .l502_12
    mv t2, t5
    j .l502_13
.l502_12:
    sll t2, t2, t4
    not s0, t4
    srli t3, t3, 1
    srl t3, t3, s0
    or t2, t2, t3
.l502_13:
    srai t3, t6, 31
    and t3, t3, t5
    srli t1, t1, 1
    add a6, t4, a6
    bnez t1, .l502_9
    or a7, t3, t2
    seqz a7, a7
    add a6, a6, a7
    bnez a6, .l502_14
    j .l502_15
.l502_7:
    snez a0, a7
    or a0, a5, a0
    or a0, a0, a2
    bnez a0, .l502_16
    j .l502_4
.l502_8:
    li a7, 32
    li t0, 64
    li t1, 32
    mv t3, a4
    mv t2, a3
.l502_17:
    neg t6, t1
    sub t4, a7, t1
    srl t5, t2, t6
    bltz t4, .l502_18
    mv t6, t5
    j .l502_19
.l502_18:
    sub s0, t0, t1
    srl t6, t3, t6
    not s0, s0
    slli s1, t2, 1
    sll s0, s1, s0
    or t6, t6, s0
.l502_19:
    srai t4, t4, 31
    and t4, t4, t5
    or t4, t6, t4
    snez t4, t4
    addi t4, t4, -1
    and t4, t4, t1
    addi t6, t4, -32
    sll t5, t3, t4
    bltz t6, .l502_20
    mv t2, t5
    j .l502_21
.l502_20:
    sll t2, t2, t4
    not s0, t4
    srli t3, t3, 1
    srl t3, t3, s0
    or t2, t2, t3
.l502_21:
    srai t3, t6, 31
    and t3, t3, t5
    srli t1, t1, 1
    add a6, t4, a6
    bnez t1, .l502_17
    or a7, t3, t2
    seqz a7, a7
    add a6, a6, a7
    addi a6, a6, 64
.l502_14:
    li a7, 64
    blt a6, a7, .l502_22
    addi a7, a6, -96
    sll a5, a4, a6
    bltz a7, .l502_23
    mv a2, a5
    j .l502_24
.l502_22:
    not a7, a6
    addi t0, a6, -32
    sll t2, a5, a6
    bltz t0, .l502_25
    mv a2, t2
    j .l502_26
.l502_23:
    not a2, a6
    srli a4, a4, 1
    srl a2, a4, a2
    sll a3, a3, a6
    or a2, a3, a2
.l502_24:
    li a4, 0
    li a3, 0
    srai a7, a7, 31
    and a5, a7, a5
    j .l502_15
.l502_25:
    srli a5, a5, 1
    srl a5, a5, a7
    sll a2, a2, a6
    or a2, a2, a5
.l502_26:
    srai t1, t0, 31
    neg a5, a6
    li t3, 32
    sub t3, t3, a6
    srl t4, a3, a5
    bltz t3, .l502_27
    mv a5, t4
    j .l502_28
.l502_27:
    li t5, 64
    sub t5, t5, a6
    srl a5, a4, a5
    not t5, t5
    slli t6, a3, 1
    sll t5, t6, t5
    or a5, a5, t5
.l502_28:
    and t2, t1, t2
    srai t3, t3, 31
    and t4, t3, t4
    sll t3, a4, a6
    bltz t0, .l502_29
    mv a3, t3
    j .l502_30
.l502_29:
    srli a4, a4, 1
    srl a4, a4, a7
    sll a3, a3, a6
    or a3, a3, a4
.l502_30:
    or a2, t4, a2
    or a5, a5, t2
    and a4, t1, t3
.l502_15:
    li a7, 16
    sub a6, a7, a6
    lw s0, 12(sp)
    lw s1, 8(sp)
    addi sp, sp, 16
.l502_6:
    or a3, a4, a3
    snez a3, a3
    or a3, a5, a3
    or a4, a3, a2
    beqz a4, .l502_31
    lui a4, 4
    addi a5, a4, 126
    blt a5, a6, .l502_4
    lui a0, 1048572
    addi a5, a4, -128
    addi a4, a0, 128
    blt a5, a6, .l502_32
    lui a0, 4
    addi a5, a0, -190
    bge a6, a5, .l502_33
.l502_16:
    li a6, 0
    li a2, 0
    li a3, 1
    j .l502_34
.l502_31:
    li a0, 0
    j .l502_4
.l502_32:
    add a6, a6, a4
    j .l502_34
.l502_33:
    addi a5, a0, -127
    addi a0, a0, -159
    sub a7, a0, a6
    sub a5, a5, a6
    bltz a7, .l502_35
    srl a0, a2, a7
    j .l502_36
.l502_35:
    srl a0, a3, a5
    not t0, a5
    slli t1, a2, 1
    sll t0, t1, t0
    or a0, a0, t0
.l502_36:
    srl a5, a2, a5
    srai a7, a7, 31
    add a6, a6, a4
    addi a4, a6, 31
    addi t0, a6, 63
    bltz a4, .l502_37
    sll t1, a3, a4
    j .l502_38
.l502_37:
    neg a6, a6
    srli t1, a3, 1
    srl a6, t1, a6
    sll a2, a2, t0
    or t1, a2, a6
.l502_38:
    li a6, 0
    and a2, a7, a5
    sll a3, a3, t0
    srai a4, a4, 31
    and a3, a4, a3
    or a3, a3, t1
    snez a3, a3
    or a3, a0, a3
.l502_34:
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
    beq a4, a6, .l502_39
    sltiu a4, a4, 129
    xori a4, a4, 1
    j .l502_40
.l502_39:
    snez a4, a3
.l502_40:
    andi a2, a2, 511
    xori a2, a2, 384
    or a2, a3, a2
    seqz a2, a2
    or a2, a4, a2
    add a0, a0, a2
    j .l502_4

__trunctfsf2.ilp32:
    lw a1, 12(a0)
    lw a5, 8(a0)
    slli a2, a1, 1
    srli a6, a2, 1
    lui a3, 524272
    beq a6, a3, .l503_0
    sltu a3, a3, a6
    beqz a3, .l503_1
    j .l503_2
.l503_0:
    snez a3, a5
    bnez a3, .l503_2
.l503_1:
    lw a3, 4(a0)
    lw a4, 0(a0)
    or a7, a4, a3
    beqz a7, .l503_3
    lui a0, 524272
    xor a0, a6, a0
    or a0, a5, a0
    bnez a0, .l503_3
.l503_2:
    srli a5, a5, 25
    slli a0, a1, 7
    or a0, a5, a0
    slli a0, a0, 10
    srli a0, a0, 10
    lui a2, 523264
    or a0, a0, a2
.l503_4:
    lui a2, 524288
    and a1, a1, a2
    or a0, a0, a1
    ret
.l503_3:
    not a0, a1
    lui a6, 524272
    and a6, a0, a6
    lui a0, 522240
    beqz a6, .l503_4
    srli a6, a2, 17
    beqz a6, .l503_5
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
    j .l503_6
.l503_5:
    slli a2, a1, 16
    srli a2, a2, 16
    or a6, a5, a4
    or t0, a2, a3
    or a6, a6, t0
    beqz a6, .l503_7
    addi sp, sp, -16
    sw s0, 12(sp)
    sw s1, 8(sp)
    or a6, a5, a2
    beqz a6, .l503_8
    li a6, 0
    li a7, 32
    li t0, 64
    li t1, 32
    mv t3, a5
    mv t2, a2
.l503_9:
    neg t6, t1
    sub t4, a7, t1
    srl t5, t2, t6
    bltz t4, .l503_10
    mv t6, t5
    j .l503_11
.l503_10:
    sub s0, t0, t1
    srl t6, t3, t6
    not s0, s0
    slli s1, t2, 1
    sll s0, s1, s0
    or t6, t6, s0
.l503_11:
    srai t4, t4, 31
    and t4, t4, t5
    or t4, t6, t4
    snez t4, t4
    addi t4, t4, -1
    and t4, t4, t1
    addi t6, t4, -32
    sll t5, t3, t4
    bltz t6, .l503_12
    mv t2, t5
    j .l503_13
.l503_12:
    sll t2, t2, t4
    not s0, t4
    srli t3, t3, 1
    srl t3, t3, s0
    or t2, t2, t3
.l503_13:
    srai t3, t6, 31
    and t3, t3, t5
    srli t1, t1, 1
    add a6, t4, a6
    bnez t1, .l503_9
    or a7, t3, t2
    seqz a7, a7
    add a6, a6, a7
    bnez a6, .l503_14
    j .l503_15
.l503_7:
    snez a0, a7
    or a0, a5, a0
    or a0, a0, a2
    bnez a0, .l503_16
    j .l503_4
.l503_8:
    li a7, 32
    li t0, 64
    li t1, 32
    mv t3, a4
    mv t2, a3
.l503_17:
    neg t6, t1
    sub t4, a7, t1
    srl t5, t2, t6
    bltz t4, .l503_18
    mv t6, t5
    j .l503_19
.l503_18:
    sub s0, t0, t1
    srl t6, t3, t6
    not s0, s0
    slli s1, t2, 1
    sll s0, s1, s0
    or t6, t6, s0
.l503_19:
    srai t4, t4, 31
    and t4, t4, t5
    or t4, t6, t4
    snez t4, t4
    addi t4, t4, -1
    and t4, t4, t1
    addi t6, t4, -32
    sll t5, t3, t4
    bltz t6, .l503_20
    mv t2, t5
    j .l503_21
.l503_20:
    sll t2, t2, t4
    not s0, t4
    srli t3, t3, 1
    srl t3, t3, s0
    or t2, t2, t3
.l503_21:
    srai t3, t6, 31
    and t3, t3, t5
    srli t1, t1, 1
    add a6, t4, a6
    bnez t1, .l503_17
    or a7, t3, t2
    seqz a7, a7
    add a6, a6, a7
    addi a6, a6, 64
.l503_14:
    li a7, 64
    blt a6, a7, .l503_22
    addi a7, a6, -96
    sll a5, a4, a6
    bltz a7, .l503_23
    mv a2, a5
    j .l503_24
.l503_22:
    not a7, a6
    addi t0, a6, -32
    sll t2, a5, a6
    bltz t0, .l503_25
    mv a2, t2
    j .l503_26
.l503_23:
    not a2, a6
    srli a4, a4, 1
    srl a2, a4, a2
    sll a3, a3, a6
    or a2, a3, a2
.l503_24:
    li a4, 0
    li a3, 0
    srai a7, a7, 31
    and a5, a7, a5
    j .l503_15
.l503_25:
    srli a5, a5, 1
    srl a5, a5, a7
    sll a2, a2, a6
    or a2, a2, a5
.l503_26:
    srai t1, t0, 31
    neg a5, a6
    li t3, 32
    sub t3, t3, a6
    srl t4, a3, a5
    bltz t3, .l503_27
    mv a5, t4
    j .l503_28
.l503_27:
    li t5, 64
    sub t5, t5, a6
    srl a5, a4, a5
    not t5, t5
    slli t6, a3, 1
    sll t5, t6, t5
    or a5, a5, t5
.l503_28:
    and t2, t1, t2
    srai t3, t3, 31
    and t4, t3, t4
    sll t3, a4, a6
    bltz t0, .l503_29
    mv a3, t3
    j .l503_30
.l503_29:
    srli a4, a4, 1
    srl a4, a4, a7
    sll a3, a3, a6
    or a3, a3, a4
.l503_30:
    or a2, t4, a2
    or a5, a5, t2
    and a4, t1, t3
.l503_15:
    li a7, 16
    sub a6, a7, a6
    lw s0, 12(sp)
    lw s1, 8(sp)
    addi sp, sp, 16
.l503_6:
    or a3, a4, a3
    snez a3, a3
    or a3, a5, a3
    or a4, a3, a2
    beqz a4, .l503_31
    lui a4, 4
    addi a5, a4, 126
    blt a5, a6, .l503_4
    lui a0, 1048572
    addi a5, a4, -128
    addi a4, a0, 128
    blt a5, a6, .l503_32
    lui a0, 4
    addi a5, a0, -190
    bge a6, a5, .l503_33
.l503_16:
    li a6, 0
    li a2, 0
    li a3, 1
    j .l503_34
.l503_31:
    li a0, 0
    j .l503_4
.l503_32:
    add a6, a6, a4
    j .l503_34
.l503_33:
    addi a5, a0, -127
    addi a0, a0, -159
    sub a7, a0, a6
    sub a5, a5, a6
    bltz a7, .l503_35
    srl a0, a2, a7
    j .l503_36
.l503_35:
    srl a0, a3, a5
    not t0, a5
    slli t1, a2, 1
    sll t0, t1, t0
    or a0, a0, t0
.l503_36:
    srl a5, a2, a5
    srai a7, a7, 31
    add a6, a6, a4
    addi a4, a6, 31
    addi t0, a6, 63
    bltz a4, .l503_37
    sll t1, a3, a4
    j .l503_38
.l503_37:
    neg a6, a6
    srli t1, a3, 1
    srl a6, t1, a6
    sll a2, a2, t0
    or t1, a2, a6
.l503_38:
    li a6, 0
    and a2, a7, a5
    sll a3, a3, t0
    srai a4, a4, 31
    and a3, a4, a3
    or a3, a3, t1
    snez a3, a3
    or a3, a0, a3
.l503_34:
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
    beq a4, a6, .l503_39
    sltiu a4, a4, 129
    xori a4, a4, 1
    j .l503_40
.l503_39:
    snez a4, a3
.l503_40:
    andi a2, a2, 511
    xori a2, a2, 384
    or a2, a3, a2
    seqz a2, a2
    or a2, a4, a2
    add a0, a0, a2
    j .l503_4

__floatunditf:
    addi sp, sp, -48
    sw ra, 44(sp)
    sw s0, 40(sp)
    or a3, a1, a2
    mv s0, a0
    beqz a3, .l504_0
    li a0, 0
    li a3, 32
    li a4, 64
    li a5, 32
    mv a7, a1
    mv a6, a2
.l504_1:
    neg t2, a5
    sub t0, a3, a5
    srl t1, a6, t2
    bltz t0, .l504_2
    mv t2, t1
    j .l504_3
.l504_2:
    sub t3, a4, a5
    srl t2, a7, t2
    not t3, t3
    slli t4, a6, 1
    sll t3, t4, t3
    or t2, t2, t3
.l504_3:
    srai t0, t0, 31
    and t0, t0, t1
    or t0, t2, t0
    snez t0, t0
    addi t0, t0, -1
    and t0, t0, a5
    addi t2, t0, -32
    sll t1, a7, t0
    bltz t2, .l504_4
    mv a6, t1
    j .l504_5
.l504_4:
    sll a6, a6, t0
    not t3, t0
    srli a7, a7, 1
    srl a7, a7, t3
    or a6, a6, a7
.l504_5:
    srai a7, t2, 31
    and a7, a7, t1
    srli a5, a5, 1
    add a0, t0, a0
    bnez a5, .l504_1
    or a3, a7, a6
    seqz a5, a3
    add a5, a0, a5
    lui a0, 4
    addi a3, a0, 62
    sub a3, a3, a5
    addi a4, a5, -32
    sll a0, a1, a5
    bltz a4, .l504_6
    mv a1, a0
    j .l504_7
.l504_0:
    li a2, 0
    li a1, 0
    li a0, 0
    j .l504_8
.l504_6:
    sll a2, a2, a5
    not a5, a5
    srli a1, a1, 1
    srl a1, a1, a5
    or a1, a2, a1
.l504_7:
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
.l504_8:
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
    bltz a2, .l505_0
    mv a0, a1
    mv a4, a2
    j .l505_1
.l505_0:
    neg a0, a1
    snez a3, a1
    neg a4, a2
    sub a4, a4, a3
.l505_1:
    or a1, a1, a2
    beqz a1, .l505_2
    li a1, 0
    lui a3, 524288
    and a2, a2, a3
    li a3, 32
    li a5, 64
    li a6, 32
    mv t0, a0
    mv a7, a4
.l505_3:
    neg t3, a6
    sub t1, a3, a6
    srl t2, a7, t3
    bltz t1, .l505_4
    mv t3, t2
    j .l505_5
.l505_4:
    sub t4, a5, a6
    srl t3, t0, t3
    not t4, t4
    slli t5, a7, 1
    sll t4, t5, t4
    or t3, t3, t4
.l505_5:
    srai t1, t1, 31
    and t1, t1, t2
    or t1, t3, t1
    snez t1, t1
    addi t1, t1, -1
    and t1, t1, a6
    addi t3, t1, -32
    sll t2, t0, t1
    bltz t3, .l505_6
    mv a7, t2
    j .l505_7
.l505_6:
    sll a7, a7, t1
    not t4, t1
    srli t0, t0, 1
    srl t0, t0, t4
    or a7, a7, t0
.l505_7:
    srai t0, t3, 31
    and t0, t0, t2
    srli a6, a6, 1
    add a1, t1, a1
    bnez a6, .l505_3
    or a3, t0, a7
    seqz a6, a3
    add a6, a1, a6
    lui a1, 4
    addi a1, a1, 62
    sub a3, a1, a6
    addi a5, a6, -32
    sll a1, a0, a6
    bltz a5, .l505_8
    mv a0, a1
    j .l505_9
.l505_2:
    li a2, 0
    li a3, 0
    li a0, 0
    j .l505_10
.l505_8:
    sll a4, a4, a6
    not a6, a6
    srli a0, a0, 1
    srl a0, a0, a6
    or a0, a4, a0
.l505_9:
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
.l505_10:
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
    beqz a1, .l506_0
    li a0, 0
    li a5, 0
    li a2, 32
    li a3, 64
    li a4, 32
    mv a6, a1
.l506_1:
    neg t1, a4
    sub a7, a2, a4
    srl t0, a5, t1
    bltz a7, .l506_2
    mv t1, t0
    j .l506_3
.l506_2:
    sub t2, a3, a4
    srl t1, a6, t1
    not t2, t2
    slli t3, a5, 1
    sll t2, t3, t2
    or t1, t1, t2
.l506_3:
    srai a7, a7, 31
    and a7, a7, t0
    or a7, t1, a7
    snez a7, a7
    addi a7, a7, -1
    and a7, a7, a4
    addi t1, a7, -32
    sll t0, a6, a7
    bltz t1, .l506_4
    mv a5, t0
    j .l506_5
.l506_4:
    sll a5, a5, a7
    not t2, a7
    srli a6, a6, 1
    srl a6, a6, t2
    or a5, a5, a6
.l506_5:
    srai a6, t1, 31
    and a6, a6, t0
    srli a4, a4, 1
    add a0, a7, a0
    bnez a4, .l506_1
    or a2, a6, a5
    seqz a4, a2
    add a4, a0, a4
    lui a0, 4
    addi a3, a0, 62
    sub a3, a3, a4
    addi a2, a4, -32
    sll a0, a1, a4
    bltz a2, .l506_6
    mv a1, a0
    j .l506_7
.l506_0:
    li a2, 0
    li a3, 0
    li a0, 0
    j .l506_8
.l506_6:
    not a4, a4
    srli a1, a1, 1
    srl a1, a1, a4
.l506_7:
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
.l506_8:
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
    bltz a1, .l507_0
    mv a0, a1
    j .l507_1
.l507_0:
    neg a0, a1
.l507_1:
    and a4, a2, a4
    lui a2, 524288
    or a3, a0, a4
    and a2, a1, a2
    li a1, 0
    beqz a3, .l507_2
    li a3, 32
    li a5, 64
    li a6, 32
    mv t0, a0
    mv a7, a4
.l507_3:
    neg t3, a6
    sub t1, a3, a6
    srl t2, a7, t3
    bltz t1, .l507_4
    mv t3, t2
    j .l507_5
.l507_4:
    sub t4, a5, a6
    srl t3, t0, t3
    not t4, t4
    slli t5, a7, 1
    sll t4, t5, t4
    or t3, t3, t4
.l507_5:
    srai t1, t1, 31
    and t1, t1, t2
    or t1, t3, t1
    snez t1, t1
    addi t1, t1, -1
    and t1, t1, a6
    addi t3, t1, -32
    sll t2, t0, t1
    bltz t3, .l507_6
    mv a7, t2
    j .l507_7
.l507_6:
    sll a7, a7, t1
    not t4, t1
    srli t0, t0, 1
    srl t0, t0, t4
    or a7, a7, t0
.l507_7:
    srai t0, t3, 31
    and t0, t0, t2
    srli a6, a6, 1
    add a1, t1, a1
    bnez a6, .l507_3
    or a3, t0, a7
    seqz a6, a3
    add a6, a1, a6
    lui a1, 4
    addi a1, a1, 62
    sub a3, a1, a6
    addi a5, a6, -32
    sll a1, a0, a6
    bltz a5, .l507_8
    mv a0, a1
    j .l507_9
.l507_2:
    li a0, 0
    j .l507_10
.l507_8:
    sll a4, a4, a6
    not a6, a6
    srli a0, a0, 1
    srl a0, a0, a6
    or a0, a4, a0
.l507_9:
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
.l507_10:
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
    beqz a5, .l508_0
    slli a0, a3, 15
    srli a4, a4, 17
    srli a3, a3, 17
    or a4, a0, a4
    slli a0, a1, 15
    or a0, a0, a3
    or a0, a0, a2
    mv a3, a4
    j .l508_1
.l508_0:
    lw a5, 0(a0)
    slli a0, a1, 16
    srli a0, a0, 16
    or a6, a3, a5
    or a7, a0, a4
    or a6, a6, a7
    beqz a6, .l508_2
    addi sp, sp, -16
    sw s0, 12(sp)
    sw s1, 8(sp)
    or a6, a3, a0
    beqz a6, .l508_3
    li a6, 0
    li a7, 32
    li t0, 64
    li t1, 32
    mv t3, a3
    mv t2, a0
.l508_4:
    neg t6, t1
    sub t4, a7, t1
    srl t5, t2, t6
    bltz t4, .l508_5
    mv t6, t5
    j .l508_6
.l508_5:
    sub s0, t0, t1
    srl t6, t3, t6
    not s0, s0
    slli s1, t2, 1
    sll s0, s1, s0
    or t6, t6, s0
.l508_6:
    srai t4, t4, 31
    and t4, t4, t5
    or t4, t6, t4
    snez t4, t4
    addi t4, t4, -1
    and t4, t4, t1
    addi t6, t4, -32
    sll t5, t3, t4
    bltz t6, .l508_7
    mv t2, t5
    j .l508_8
.l508_7:
    sll t2, t2, t4
    not s0, t4
    srli t3, t3, 1
    srl t3, t3, s0
    or t2, t2, t3
.l508_8:
    srai t3, t6, 31
    and t3, t3, t5
    srli t1, t1, 1
    add a6, t4, a6
    bnez t1, .l508_4
    or a7, t3, t2
    seqz a7, a7
    add a6, a6, a7
    bnez a6, .l508_9
    j .l508_10
.l508_3:
    li a7, 32
    li t0, 64
    li t1, 32
    mv t3, a5
    mv t2, a4
.l508_11:
    neg t6, t1
    sub t4, a7, t1
    srl t5, t2, t6
    bltz t4, .l508_12
    mv t6, t5
    j .l508_13
.l508_12:
    sub s0, t0, t1
    srl t6, t3, t6
    not s0, s0
    slli s1, t2, 1
    sll s0, s1, s0
    or t6, t6, s0
.l508_13:
    srai t4, t4, 31
    and t4, t4, t5
    or t4, t6, t4
    snez t4, t4
    addi t4, t4, -1
    and t4, t4, t1
    addi t6, t4, -32
    sll t5, t3, t4
    bltz t6, .l508_14
    mv t2, t5
    j .l508_15
.l508_14:
    sll t2, t2, t4
    not s0, t4
    srli t3, t3, 1
    srl t3, t3, s0
    or t2, t2, t3
.l508_15:
    srai t3, t6, 31
    and t3, t3, t5
    srli t1, t1, 1
    add a6, t4, a6
    bnez t1, .l508_11
    or a7, t3, t2
    seqz a7, a7
    add a6, a6, a7
    addi a6, a6, 64
.l508_9:
    li a7, 64
    blt a6, a7, .l508_16
    addi a7, a6, -96
    sll a3, a5, a6
    bltz a7, .l508_17
    mv a0, a3
    j .l508_18
.l508_16:
    addi t0, a6, -32
    sll a7, a3, a6
    bltz t0, .l508_19
    mv a0, a7
    j .l508_20
.l508_17:
    not a0, a6
    srli a5, a5, 1
    srl a0, a5, a0
    sll a4, a4, a6
    or a0, a4, a0
.l508_18:
    srai a4, a7, 31
    and a3, a4, a3
    j .l508_10
.l508_19:
    not t1, a6
    srli a3, a3, 1
    srl a3, a3, t1
    sll a0, a0, a6
    or a0, a0, a3
.l508_20:
    srai a3, t0, 31
    and a3, a3, a7
    neg t1, a6
    li a7, 32
    sub a7, a7, a6
    srl t0, a4, t1
    bltz a7, .l508_21
    mv a4, t0
    j .l508_22
.l508_21:
    li t2, 64
    sub t2, t2, a6
    srl a5, a5, t1
    not t1, t2
    slli a4, a4, 1
    sll a4, a4, t1
    or a4, a5, a4
.l508_22:
    srai a5, a7, 31
    and a5, a5, t0
    or a0, a5, a0
    or a3, a4, a3
.l508_10:
    li a4, 16
    sub a5, a4, a6
    lw s0, 12(sp)
    lw s1, 8(sp)
    addi sp, sp, 16
.l508_1:
    lui a4, 4
    addi a4, a4, -1
    bge a5, a4, .l508_23
.l508_2:
    li a0, 0
    ret
.l508_23:
    lui a4, 1048572
    addi a4, a4, 1
    add a4, a5, a4
    li a6, 31
    and a1, a1, a2
    bgeu a4, a6, .l508_24
    lui a2, 4
    addi a4, a2, 30
    sub a4, a4, a5
    bltz a4, .l508_25
    srl a0, a0, a4
    bnez a1, .l508_26
    j .l508_27
.l508_24:
    seqz a0, a1
    lui a1, 524288
    sub a0, a1, a0
    ret
.l508_25:
    addi a2, a2, 62
    sub a2, a2, a5
    srl a3, a3, a2
    not a2, a2
    slli a0, a0, 1
    sll a0, a0, a2
    or a0, a3, a0
    beqz a1, .l508_27
.l508_26:
    neg a0, a0
.l508_27:
    ret

__fixtfdi:
    lw a1, 12(a0)
    lw a3, 8(a0)
    lw a4, 4(a0)
    slli a5, a1, 1
    srli a5, a5, 17
    lui a2, 524288
    beqz a5, .l509_0
    slli a0, a3, 15
    srli a4, a4, 17
    srli a3, a3, 17
    or a4, a0, a4
    slli a0, a1, 15
    or a0, a0, a3
    or a0, a0, a2
    mv a3, a4
    j .l509_1
.l509_0:
    lw a5, 0(a0)
    slli a0, a1, 16
    srli a0, a0, 16
    or a6, a3, a5
    or a7, a0, a4
    or a6, a6, a7
    beqz a6, .l509_2
    addi sp, sp, -16
    sw s0, 12(sp)
    sw s1, 8(sp)
    or a6, a3, a0
    beqz a6, .l509_3
    li a6, 0
    li a7, 32
    li t0, 64
    li t1, 32
    mv t3, a3
    mv t2, a0
.l509_4:
    neg t6, t1
    sub t4, a7, t1
    srl t5, t2, t6
    bltz t4, .l509_5
    mv t6, t5
    j .l509_6
.l509_5:
    sub s0, t0, t1
    srl t6, t3, t6
    not s0, s0
    slli s1, t2, 1
    sll s0, s1, s0
    or t6, t6, s0
.l509_6:
    srai t4, t4, 31
    and t4, t4, t5
    or t4, t6, t4
    snez t4, t4
    addi t4, t4, -1
    and t4, t4, t1
    addi t6, t4, -32
    sll t5, t3, t4
    bltz t6, .l509_7
    mv t2, t5
    j .l509_8
.l509_7:
    sll t2, t2, t4
    not s0, t4
    srli t3, t3, 1
    srl t3, t3, s0
    or t2, t2, t3
.l509_8:
    srai t3, t6, 31
    and t3, t3, t5
    srli t1, t1, 1
    add a6, t4, a6
    bnez t1, .l509_4
    or a7, t3, t2
    seqz a7, a7
    add a6, a6, a7
    bnez a6, .l509_9
    j .l509_10
.l509_3:
    li a7, 32
    li t0, 64
    li t1, 32
    mv t3, a5
    mv t2, a4
.l509_11:
    neg t6, t1
    sub t4, a7, t1
    srl t5, t2, t6
    bltz t4, .l509_12
    mv t6, t5
    j .l509_13
.l509_12:
    sub s0, t0, t1
    srl t6, t3, t6
    not s0, s0
    slli s1, t2, 1
    sll s0, s1, s0
    or t6, t6, s0
.l509_13:
    srai t4, t4, 31
    and t4, t4, t5
    or t4, t6, t4
    snez t4, t4
    addi t4, t4, -1
    and t4, t4, t1
    addi t6, t4, -32
    sll t5, t3, t4
    bltz t6, .l509_14
    mv t2, t5
    j .l509_15
.l509_14:
    sll t2, t2, t4
    not s0, t4
    srli t3, t3, 1
    srl t3, t3, s0
    or t2, t2, t3
.l509_15:
    srai t3, t6, 31
    and t3, t3, t5
    srli t1, t1, 1
    add a6, t4, a6
    bnez t1, .l509_11
    or a7, t3, t2
    seqz a7, a7
    add a6, a6, a7
    addi a6, a6, 64
.l509_9:
    li a7, 64
    blt a6, a7, .l509_16
    addi a7, a6, -96
    sll a3, a5, a6
    bltz a7, .l509_17
    mv a0, a3
    j .l509_18
.l509_16:
    addi t0, a6, -32
    sll a7, a3, a6
    bltz t0, .l509_19
    mv a0, a7
    j .l509_20
.l509_17:
    not a0, a6
    srli a5, a5, 1
    srl a0, a5, a0
    sll a4, a4, a6
    or a0, a4, a0
.l509_18:
    srai a4, a7, 31
    and a3, a4, a3
    j .l509_10
.l509_19:
    not t1, a6
    srli a3, a3, 1
    srl a3, a3, t1
    sll a0, a0, a6
    or a0, a0, a3
.l509_20:
    srai a3, t0, 31
    and a3, a3, a7
    neg t1, a6
    li a7, 32
    sub a7, a7, a6
    srl t0, a4, t1
    bltz a7, .l509_21
    mv a4, t0
    j .l509_22
.l509_21:
    li t2, 64
    sub t2, t2, a6
    srl a5, a5, t1
    not t1, t2
    slli a4, a4, 1
    sll a4, a4, t1
    or a4, a5, a4
.l509_22:
    srai a5, a7, 31
    and a5, a5, t0
    or a0, a5, a0
    or a3, a4, a3
.l509_10:
    li a4, 16
    sub a5, a4, a6
    lw s0, 12(sp)
    lw s1, 8(sp)
    addi sp, sp, 16
.l509_1:
    lui a4, 4
    addi a4, a4, -1
    bge a5, a4, .l509_23
.l509_2:
    li a0, 0
    li a1, 0
    ret
.l509_23:
    lui a4, 1048572
    addi a4, a4, 1
    add a4, a5, a4
    li a6, 63
    and a2, a1, a2
    bgeu a4, a6, .l509_24
    lui a4, 4
    addi a1, a4, 62
    sub a6, a1, a5
    srl a1, a0, a6
    addi a4, a4, 30
    sub a5, a4, a5
    srai a4, a5, 31
    bltz a5, .l509_25
    srl a0, a0, a5
    j .l509_26
.l509_24:
    seqz a0, a2
    lui a1, 524288
    sub a1, a1, a0
    j .l509_27
.l509_25:
    srl a3, a3, a6
    not a5, a6
    slli a0, a0, 1
    sll a0, a0, a5
    or a0, a3, a0
.l509_26:
    and a1, a4, a1
    beqz a2, .l509_28
    snez a2, a0
    add a1, a1, a2
    neg a1, a1
.l509_27:
    neg a0, a0
.l509_28:
    ret

__fixunstfsi:
    lw a1, 12(a0)
    lw a3, 8(a0)
    lw a4, 4(a0)
    slli a5, a1, 1
    srli a5, a5, 17
    beqz a5, .l510_0
    slli a0, a3, 15
    srli a4, a4, 17
    srli a3, a3, 17
    or a0, a0, a4
    slli a2, a1, 15
    or a2, a2, a3
    lui a3, 524288
    or a2, a2, a3
    mv a3, a0
    j .l510_1
.l510_0:
    lw a0, 0(a0)
    slli a2, a1, 16
    srli a2, a2, 16
    or a5, a3, a0
    or a6, a2, a4
    or a5, a5, a6
    beqz a5, .l510_2
    addi sp, sp, -16
    sw s0, 12(sp)
    or a5, a3, a2
    beqz a5, .l510_3
    li a5, 0
    li a6, 32
    li a7, 64
    li t0, 32
    mv t2, a3
    mv t1, a2
.l510_4:
    neg t5, t0
    sub t3, a6, t0
    srl t4, t1, t5
    bltz t3, .l510_5
    mv t5, t4
    j .l510_6
.l510_5:
    sub t6, a7, t0
    srl t5, t2, t5
    not t6, t6
    slli s0, t1, 1
    sll t6, s0, t6
    or t5, t5, t6
.l510_6:
    srai t3, t3, 31
    and t3, t3, t4
    or t3, t5, t3
    snez t3, t3
    addi t3, t3, -1
    and t3, t3, t0
    addi t5, t3, -32
    sll t4, t2, t3
    bltz t5, .l510_7
    mv t1, t4
    j .l510_8
.l510_7:
    sll t1, t1, t3
    not t6, t3
    srli t2, t2, 1
    srl t2, t2, t6
    or t1, t1, t2
.l510_8:
    srai t2, t5, 31
    and t2, t2, t4
    srli t0, t0, 1
    add a5, t3, a5
    bnez t0, .l510_4
    or a6, t2, t1
    seqz a6, a6
    add a5, a5, a6
    bnez a5, .l510_9
    j .l510_10
.l510_2:
    li a0, 0
    ret
.l510_3:
    li a6, 32
    li a7, 64
    li t0, 32
    mv t2, a0
    mv t1, a4
.l510_11:
    neg t5, t0
    sub t3, a6, t0
    srl t4, t1, t5
    bltz t3, .l510_12
    mv t5, t4
    j .l510_13
.l510_12:
    sub t6, a7, t0
    srl t5, t2, t5
    not t6, t6
    slli s0, t1, 1
    sll t6, s0, t6
    or t5, t5, t6
.l510_13:
    srai t3, t3, 31
    and t3, t3, t4
    or t3, t5, t3
    snez t3, t3
    addi t3, t3, -1
    and t3, t3, t0
    addi t5, t3, -32
    sll t4, t2, t3
    bltz t5, .l510_14
    mv t1, t4
    j .l510_15
.l510_14:
    sll t1, t1, t3
    not t6, t3
    srli t2, t2, 1
    srl t2, t2, t6
    or t1, t1, t2
.l510_15:
    srai t2, t5, 31
    and t2, t2, t4
    srli t0, t0, 1
    add a5, t3, a5
    bnez t0, .l510_11
    or a6, t2, t1
    seqz a6, a6
    add a5, a5, a6
    addi a5, a5, 64
.l510_9:
    li a6, 64
    blt a5, a6, .l510_16
    addi a6, a5, -96
    sll a3, a0, a5
    bltz a6, .l510_17
    mv a2, a3
    j .l510_18
.l510_16:
    addi a7, a5, -32
    sll a6, a3, a5
    bltz a7, .l510_19
    mv a2, a6
    j .l510_20
.l510_17:
    not a2, a5
    srli a0, a0, 1
    srl a0, a0, a2
    sll a2, a4, a5
    or a2, a2, a0
.l510_18:
    srai a0, a6, 31
    and a3, a0, a3
    j .l510_10
.l510_19:
    not t0, a5
    srli a3, a3, 1
    srl a3, a3, t0
    sll a2, a2, a5
    or a2, a2, a3
.l510_20:
    srai a3, a7, 31
    and a3, a3, a6
    neg t0, a5
    li a6, 32
    sub a6, a6, a5
    srl a7, a4, t0
    bltz a6, .l510_21
    mv a0, a7
    j .l510_22
.l510_21:
    li t1, 64
    sub t1, t1, a5
    srl a0, a0, t0
    not t0, t1
    slli a4, a4, 1
    sll a4, a4, t0
    or a0, a0, a4
.l510_22:
    srai a4, a6, 31
    and a4, a4, a7
    or a2, a4, a2
    or a3, a0, a3
.l510_10:
    li a0, 16
    sub a5, a0, a5
    lw s0, 12(sp)
    addi sp, sp, 16
.l510_1:
    li a0, 0
    bltz a1, .l510_23
    lui a1, 4
    addi a1, a1, -1
    blt a5, a1, .l510_23
    lui a0, 1048572
    addi a0, a0, 1
    add a1, a5, a0
    li a4, 31
    li a0, -1
    bltu a4, a1, .l510_23
    lui a0, 4
    addi a1, a0, 30
    sub a1, a1, a5
    bltz a1, .l510_24
    srl a0, a2, a1
.l510_23:
    ret
.l510_24:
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
    beqz a5, .l511_0
    slli a0, a3, 15
    srli a4, a4, 17
    srli a3, a3, 17
    or a0, a0, a4
    slli a2, a1, 15
    or a2, a2, a3
    lui a3, 524288
    or a2, a2, a3
    mv a3, a0
    j .l511_1
.l511_0:
    lw a0, 0(a0)
    slli a2, a1, 16
    srli a2, a2, 16
    or a5, a3, a0
    or a6, a2, a4
    or a5, a5, a6
    beqz a5, .l511_2
    addi sp, sp, -16
    sw s0, 12(sp)
    or a5, a3, a2
    beqz a5, .l511_3
    li a5, 0
    li a6, 32
    li a7, 64
    li t0, 32
    mv t2, a3
    mv t1, a2
.l511_4:
    neg t5, t0
    sub t3, a6, t0
    srl t4, t1, t5
    bltz t3, .l511_5
    mv t5, t4
    j .l511_6
.l511_5:
    sub t6, a7, t0
    srl t5, t2, t5
    not t6, t6
    slli s0, t1, 1
    sll t6, s0, t6
    or t5, t5, t6
.l511_6:
    srai t3, t3, 31
    and t3, t3, t4
    or t3, t5, t3
    snez t3, t3
    addi t3, t3, -1
    and t3, t3, t0
    addi t5, t3, -32
    sll t4, t2, t3
    bltz t5, .l511_7
    mv t1, t4
    j .l511_8
.l511_7:
    sll t1, t1, t3
    not t6, t3
    srli t2, t2, 1
    srl t2, t2, t6
    or t1, t1, t2
.l511_8:
    srai t2, t5, 31
    and t2, t2, t4
    srli t0, t0, 1
    add a5, t3, a5
    bnez t0, .l511_4
    or a6, t2, t1
    seqz a6, a6
    add a5, a5, a6
    bnez a5, .l511_9
    j .l511_10
.l511_2:
    li a0, 0
    li a1, 0
    ret
.l511_3:
    li a6, 32
    li a7, 64
    li t0, 32
    mv t2, a0
    mv t1, a4
.l511_11:
    neg t5, t0
    sub t3, a6, t0
    srl t4, t1, t5
    bltz t3, .l511_12
    mv t5, t4
    j .l511_13
.l511_12:
    sub t6, a7, t0
    srl t5, t2, t5
    not t6, t6
    slli s0, t1, 1
    sll t6, s0, t6
    or t5, t5, t6
.l511_13:
    srai t3, t3, 31
    and t3, t3, t4
    or t3, t5, t3
    snez t3, t3
    addi t3, t3, -1
    and t3, t3, t0
    addi t5, t3, -32
    sll t4, t2, t3
    bltz t5, .l511_14
    mv t1, t4
    j .l511_15
.l511_14:
    sll t1, t1, t3
    not t6, t3
    srli t2, t2, 1
    srl t2, t2, t6
    or t1, t1, t2
.l511_15:
    srai t2, t5, 31
    and t2, t2, t4
    srli t0, t0, 1
    add a5, t3, a5
    bnez t0, .l511_11
    or a6, t2, t1
    seqz a6, a6
    add a5, a5, a6
    addi a5, a5, 64
.l511_9:
    li a6, 64
    blt a5, a6, .l511_16
    addi a6, a5, -96
    sll a3, a0, a5
    bltz a6, .l511_17
    mv a2, a3
    j .l511_18
.l511_16:
    addi a7, a5, -32
    sll a6, a3, a5
    bltz a7, .l511_19
    mv a2, a6
    j .l511_20
.l511_17:
    not a2, a5
    srli a0, a0, 1
    srl a0, a0, a2
    sll a2, a4, a5
    or a2, a2, a0
.l511_18:
    srai a0, a6, 31
    and a3, a0, a3
    j .l511_10
.l511_19:
    not t0, a5
    srli a3, a3, 1
    srl a3, a3, t0
    sll a2, a2, a5
    or a2, a2, a3
.l511_20:
    srai a3, a7, 31
    and a3, a3, a6
    neg t0, a5
    li a6, 32
    sub a6, a6, a5
    srl a7, a4, t0
    bltz a6, .l511_21
    mv a0, a7
    j .l511_22
.l511_21:
    li t1, 64
    sub t1, t1, a5
    srl a0, a0, t0
    not t0, t1
    slli a4, a4, 1
    sll a4, a4, t0
    or a0, a0, a4
.l511_22:
    srai a4, a6, 31
    and a4, a4, a7
    or a2, a4, a2
    or a3, a0, a3
.l511_10:
    li a0, 16
    sub a5, a0, a5
    lw s0, 12(sp)
    addi sp, sp, 16
.l511_1:
    li a0, 0
    bltz a1, .l511_23
    lui a1, 4
    addi a4, a1, -1
    mv a1, a0
    blt a5, a4, .l511_24
    lui a0, 1048572
    addi a0, a0, 1
    add a4, a5, a0
    li a0, -1
    li a6, 63
    li a1, -1
    bltu a6, a4, .l511_24
    lui a0, 4
    addi a4, a0, 62
    addi a0, a0, 30
    sub a1, a0, a5
    sub a4, a4, a5
    bltz a1, .l511_25
    srl a0, a2, a1
    j .l511_26
.l511_23:
    mv a1, a0
    ret
.l511_25:
    srl a0, a3, a4
    not a3, a4
    slli a5, a2, 1
    sll a3, a5, a3
    or a0, a0, a3
.l511_26:
    srl a2, a2, a4
    srai a1, a1, 31
    and a1, a1, a2
.l511_24:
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
    bnez a7, .l514_0
    srli a5, a5, 1
    beq a5, a6, .l514_1
    sltu a6, a6, a5
    beqz a6, .l514_2
    j .l514_3
.l514_0:
    srli a5, a5, 17
    lui a6, 4
    addi a7, a6, 110
    bltu a7, a5, .l514_4
    addi a6, a6, -2
    bltu a6, a5, .l514_5
    li a1, 0
    li a3, 0
    li a4, 0
    lui a5, 524288
    and a2, a2, a5
    j .l514_4
.l514_1:
    snez a6, a4
    bnez a6, .l514_3
.l514_2:
    or a6, a1, a3
    beqz a6, .l514_4
    lui a6, 524272
    xor a5, a5, a6
    or a5, a4, a5
    bnez a5, .l514_4
.l514_3:
    li a1, 0
    li a3, 0
    li a4, 0
    lui a2, 524280
    j .l514_4
.l514_5:
    li a6, 1
    lui a7, 4
    srli t1, a5, 4
    li t2, 1026
    addi t0, a7, 47
    bltu t2, t1, .l514_6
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
    j .l514_7
.l514_6:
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
.l514_7:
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
.l514_4:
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
    bnez a5, .l515_0
    srli a5, a6, 1
    beq a5, a7, .l515_1
    sltu a6, a7, a5
    beqz a6, .l515_2
    j .l515_3
.l515_0:
    srli a7, a6, 17
    lui a5, 4
    addi t0, a5, 110
    bltu t0, a7, .l515_4
    li t0, -1
    addi t0, t0, 1
    seqz t0, t0
    lui t1, 524288
    addi t1, t1, -1
    add t0, t0, t1
    addi t1, a5, -2
    and a5, a2, t0
    bltu t1, a7, .l515_5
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
    j .l515_4
.l515_1:
    snez a6, a3
    bnez a6, .l515_3
.l515_2:
    or a6, a1, a4
    beqz a6, .l515_4
    lui a6, 524272
    xor a5, a5, a6
    or a5, a3, a5
    bnez a5, .l515_4
.l515_3:
    li a1, 0
    li a4, 0
    li a3, 0
    lui a2, 524280
    j .l515_4
.l515_5:
    li t1, 1
    lui a6, 4
    srli t0, a7, 4
    li t3, 1026
    addi t2, a6, 47
    bltu t3, t0, .l515_6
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
    j .l515_7
.l515_6:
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
.l515_7:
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
    beq a4, t3, .l515_8
    sltu t2, a4, t3
.l515_8:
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
.l515_4:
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
    bnez a5, .l516_0
    srli a5, a6, 1
    beq a5, a7, .l516_1
    sltu a6, a7, a5
    beqz a6, .l516_2
    j .l516_3
.l516_0:
    srli a7, a6, 17
    lui a5, 4
    addi t0, a5, 110
    bltu t0, a7, .l516_4
    li t0, -1
    addi t0, t0, 1
    seqz t0, t0
    lui t1, 524288
    addi t1, t1, -1
    add t0, t0, t1
    addi t1, a5, -2
    and a5, a2, t0
    bltu t1, a7, .l516_5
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
    j .l516_4
.l516_1:
    snez a6, a3
    bnez a6, .l516_3
.l516_2:
    or a6, a1, a4
    beqz a6, .l516_4
    lui a6, 524272
    xor a5, a5, a6
    or a5, a3, a5
    bnez a5, .l516_4
.l516_3:
    li a1, 0
    li a4, 0
    li a3, 0
    lui a2, 524280
    j .l516_4
.l516_5:
    li t1, 1
    lui a6, 4
    srli t0, a7, 4
    li t3, 1026
    addi t2, a6, 47
    bltu t3, t0, .l516_6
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
    j .l516_7
.l516_6:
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
.l516_7:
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
    beq a4, t3, .l516_8
    sltu t2, a4, t3
.l516_8:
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
.l516_4:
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
    bnez a7, .l517_0
    srli a5, a5, 1
    beq a5, a6, .l517_1
    sltu a6, a6, a5
    beqz a6, .l517_2
    j .l517_3
.l517_0:
    srli t3, a5, 17
    lui a6, 4
    addi a7, a6, 110
    bltu a7, t3, .l517_4
    addi a6, a6, -2
    bltu a6, t3, .l517_5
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
    j .l517_4
.l517_1:
    snez a6, a3
    bnez a6, .l517_3
.l517_2:
    or a6, a1, a4
    beqz a6, .l517_4
    lui a6, 524272
    xor a5, a5, a6
    or a5, a3, a5
    bnez a5, .l517_4
.l517_3:
    li a1, 0
    li a4, 0
    li a3, 0
    lui a2, 524280
    j .l517_4
.l517_5:
    li a5, 1
    lui a6, 4
    addi a7, a6, 46
    srli t0, t3, 4
    li t1, 1027
    sub t2, a7, t3
    bgeu t0, t1, .l517_6
    addi a6, t2, 1
    li t0, -1
    addi a7, t2, -31
    sll a6, t0, a6
    bltz a7, .l517_7
    sll t0, t0, a7
    j .l517_8
.l517_6:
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
    bne t3, t0, .l517_9
    li t3, 0
    li t4, 0
    li t5, 0
    li t0, -1
    j .l517_10
.l517_7:
    li t0, 30
    sub t0, t0, t2
    lui t1, 524288
    addi t1, t1, -1
    srl t0, t1, t0
    or t0, a6, t0
.l517_8:
    srai a7, a7, 31
    lui t1, 4
    addi t1, t1, 47
    and a6, a7, a6
    li a7, 0
    bne t3, t1, .l517_11
    li t1, 0
    j .l517_12
.l517_9:
    li t0, -1
.l517_12:
    li t3, 0
    li t4, 0
    sll t5, a5, t2
    addi t2, t2, 32
    srai a5, t2, 31
    and a5, a5, t5
    slti t2, t2, 0
    addi t2, t2, -1
    and t5, t2, t5
    j .l517_10
.l517_11:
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
.l517_10:
    add a1, a5, a1
    sltu a5, a1, a5
    add a4, t5, a4
    add a4, a4, a5
    beq a4, t5, .l517_13
    sltu a5, a4, t5
.l517_13:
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
.l517_4:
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
    beq a5, a6, .l518_0
    sltu a0, a6, a5
    beqz a0, .l518_1
    j .l518_2
.l518_0:
    snez a0, a2
    bnez a0, .l518_2
.l518_1:
    lw a0, 4(a1)
    lw a1, 0(a1)
    or a6, a1, a0
    beqz a6, .l518_3
    lui a6, 524272
    xor a5, a5, a6
    or a5, a2, a5
    bnez a5, .l518_3
.l518_2:
    li a1, 0
    li a0, 0
    li a2, 0
    lui a3, 524280
.l518_4:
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
.l518_3:
    lui a5, 524272
    xor a5, a3, a5
    or a5, a2, a5
    beqz a5, .l518_4
    srli a5, a2, 31
    or a4, a4, a5
    slli a5, a2, 1
    or a5, a5, a1
    or a4, a4, a0
    or a4, a5, a4
    beqz a4, .l518_4
    bltz a3, .l518_2
    srli a4, a3, 16
    beqz a4, .l518_5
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
    j .l518_6
.l518_5:
    slli a3, a3, 16
    srli a3, a3, 16
    or a4, a2, a1
    or a5, a3, a0
    or a4, a4, a5
    beqz a4, .l518_7
    or a4, a2, a3
    beqz a4, .l518_8
    li a4, 0
    li a5, 32
    li a6, 64
    li a7, 32
    mv t1, a2
    mv t0, a3
.l518_9:
    neg t4, a7
    sub t2, a5, a7
    srl t3, t0, t4
    bltz t2, .l518_10
    mv t4, t3
    j .l518_11
.l518_10:
    sub t5, a6, a7
    srl t4, t1, t4
    not t5, t5
    slli t6, t0, 1
    sll t5, t6, t5
    or t4, t4, t5
.l518_11:
    srai t2, t2, 31
    and t2, t2, t3
    or t2, t4, t2
    snez t2, t2
    addi t2, t2, -1
    and t2, t2, a7
    addi t4, t2, -32
    sll t3, t1, t2
    bltz t4, .l518_12
    mv t0, t3
    j .l518_13
.l518_12:
    sll t0, t0, t2
    not t5, t2
    srli t1, t1, 1
    srl t1, t1, t5
    or t0, t0, t1
.l518_13:
    srai t1, t4, 31
    and t1, t1, t3
    srli a7, a7, 1
    add a4, t2, a4
    bnez a7, .l518_9
    or a5, t1, t0
    seqz a5, a5
    add a4, a4, a5
    bnez a4, .l518_14
    j .l518_15
.l518_7:
    lui a4, 1048572
    addi a4, a4, 1
    j .l518_16
.l518_8:
    li a5, 32
    li a6, 64
    li a7, 32
    mv t1, a1
    mv t0, a0
.l518_17:
    neg t4, a7
    sub t2, a5, a7
    srl t3, t0, t4
    bltz t2, .l518_18
    mv t4, t3
    j .l518_19
.l518_18:
    sub t5, a6, a7
    srl t4, t1, t4
    not t5, t5
    slli t6, t0, 1
    sll t5, t6, t5
    or t4, t4, t5
.l518_19:
    srai t2, t2, 31
    and t2, t2, t3
    or t2, t4, t2
    snez t2, t2
    addi t2, t2, -1
    and t2, t2, a7
    addi t4, t2, -32
    sll t3, t1, t2
    bltz t4, .l518_20
    mv t0, t3
    j .l518_21
.l518_20:
    sll t0, t0, t2
    not t5, t2
    srli t1, t1, 1
    srl t1, t1, t5
    or t0, t0, t1
.l518_21:
    srai t1, t4, 31
    and t1, t1, t3
    srli a7, a7, 1
    add a4, t2, a4
    bnez a7, .l518_17
    or a5, t1, t0
    seqz a5, a5
    add a4, a4, a5
    addi a4, a4, 64
.l518_14:
    li a5, 64
    blt a4, a5, .l518_22
    addi a5, a4, -96
    sll a2, a1, a4
    bltz a5, .l518_23
    mv a3, a2
    j .l518_24
.l518_22:
    not a5, a4
    addi a6, a4, -32
    sll t0, a2, a4
    bltz a6, .l518_25
    mv a2, t0
    j .l518_26
.l518_23:
    not a3, a4
    srli a1, a1, 1
    srl a1, a1, a3
    sll a3, a0, a4
    or a3, a3, a1
.l518_24:
    li a1, 0
    li a0, 0
    srai a5, a5, 31
    and a2, a5, a2
    j .l518_15
.l518_25:
    srli a2, a2, 1
    srl a2, a2, a5
    sll a3, a3, a4
    or a2, a3, a2
.l518_26:
    srai a7, a6, 31
    neg t1, a4
    li a3, 32
    sub a3, a3, a4
    srl t2, a0, t1
    bltz a3, .l518_27
    mv t1, t2
    j .l518_28
.l518_27:
    li t3, 64
    sub t3, t3, a4
    srl t1, a1, t1
    not t3, t3
    slli t4, a0, 1
    sll t3, t4, t3
    or t1, t1, t3
.l518_28:
    and t0, a7, t0
    srai a3, a3, 31
    and a3, a3, t2
    sll t2, a1, a4
    bltz a6, .l518_29
    mv a0, t2
    j .l518_30
.l518_29:
    srli a1, a1, 1
    srl a1, a1, a5
    sll a0, a0, a4
    or a0, a0, a1
.l518_30:
    or a3, a3, a2
    or a2, t1, t0
    and a1, a7, t2
.l518_15:
    li a5, 16
    sub a4, a5, a4
.l518_6:
    lui a5, 1048572
    addi a5, a5, 1
    add a4, a4, a5
    andi a5, a4, 1
    bnez a5, .l518_16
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
    bltz t3, .l518_31
    sll a6, a2, a7
    j .l518_32
.l518_31:
    sll a6, a3, a7
    srli t4, a2, 1
    srl t4, t4, t1
    or a6, a6, t4
.l518_32:
    srl a2, a2, a5
    sll t2, t2, t0
    srl t4, a1, a5
    slli t5, a0, 1
    sll t0, t5, t0
    or t0, t4, t0
    srl t4, a0, a5
    bltz t3, .l518_33
    sll a1, a1, a7
    j .l518_34
.l518_33:
    sll a0, a0, a7
    srli a1, a1, 1
    srl a1, a1, t1
    or a1, a0, a1
.l518_34:
    or a2, a2, t2
    srl a3, a3, a5
    or a0, a6, t4
    snez a1, a1
    or a1, t0, a1
.l518_16:
    li t5, 0
    li a5, 0
    li t1, 0
    li a6, 0
    li t4, 0
    li a7, 0
    li t2, 0
    li t0, 0
    li t3, 115
.l518_35:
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
    beq a6, s2, .l518_36
    sltu t6, a6, s2
    j .l518_37
.l518_36:
    sltu t6, t1, s1
.l518_37:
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
    beq a5, s4, .l518_38
    sltu s5, s4, a5
    j .l518_39
.l518_38:
    sltu s5, t5, s3
.l518_39:
    xor s6, a6, s2
    xor s7, t1, s1
    or s6, s7, s6
    beqz s6, .l518_40
    xori s5, t6, 1
.l518_40:
    slli t6, t4, 1
    beqz s5, .l518_41
    beq a5, s4, .l518_42
    sltu s5, s4, a5
    j .l518_43
.l518_41:
    mv t5, s3
    j .l518_44
.l518_42:
    sltu s5, t5, s3
.l518_43:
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
.l518_44:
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
    bnez t3, .l518_35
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
    j .l518_4
