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
    mv a4, a1
    mul t0, a2, a1
    beqz t0, .l101_0
    mv a5, a0
    li a6, 0
    li a7, 64
.l101_1:
    add a1, a5, a6
    sub a2, t0, a6
    mv a0, a3
    ecall
    blez a0, .l101_2
    add a6, a0, a6
    bltu a6, t0, .l101_1
    j .l101_3
.l101_0:
    li a6, 0
    j .l101_3
.l101_2:
    li a0, 63
    bltu a0, a3, .l101_3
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
.l101_3:
    beqz a4, .l101_4
    divu a0, a6, a4
    ret
.l101_4:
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
    bgeu a3, a4, .l102_0
    bgtz a0, .l102_0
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
.l102_0:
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
    bgtz a0, .l104_0
    lui a1, %hi(__lasm_unwritten)
    lw a2, %lo(__lasm_unwritten)(a1)
    ori a2, a2, 2
    sw a2, %lo(__lasm_unwritten)(a1)
.l104_0:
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
    beqz t1, .l107_0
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
.l107_0:
    lw a1, 12(s0)
    lw a0, 4(s0)
    add a1, a1, s1
    sw a1, 12(s0)
    beqz a0, .l107_1
    lw s3, 8(s0)
    bltu s3, s1, .l107_2
    mv s3, s1
.l107_2:
    mv a1, s2
    mv a2, s3
    call memcpy
    lw a0, 4(s0)
    lw a1, 8(s0)
    add a0, a0, s3
    sw a0, 4(s0)
    sub a0, a1, s3
    sw a0, 8(s0)
    j .l107_3
.l107_1:
    lw a2, 16(s0)
    add a0, a2, s1
    li s3, 257
    bltu a0, s3, .l107_4
    lw a3, 0(s0)
    addi a0, s0, 28
    li a1, 1
    call fwrite
    li a2, 0
    sw zero, 16(s0)
.l107_4:
    bltu s1, s3, .l107_5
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
.l107_5:
    add a0, s0, a2
    addi a0, a0, 28
    mv a1, s2
    mv a2, s1
    call memcpy
    lw a0, 16(s0)
    add a0, a0, s1
    sw a0, 16(s0)
.l107_3:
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
    lui a0, %hi(.l109_0)
    addi a1, a0, %lo(.l109_0)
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
    lw a1, 20(s1)
    mv s6, a0
    add a0, s3, s0
    add a0, a0, s6
    sub s4, s4, a0
    beqz a1, .l110_0
    blez s0, .l110_0
    add a0, s2, s0
    mv a1, s2
.l110_1:
    lbu a2, 0(a1)
    andi a2, a2, 192
    addi a2, a2, -128
    seqz a2, a2
    addi a1, a1, 1
    add s4, s4, a2
    bne a1, a0, .l110_1
.l110_0:
    andi a0, s7, 1
    bnez a0, .l110_2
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
.l110_2:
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
    beqz a3, .l114_0
    mv s4, a3
    li s5, 0
    li s8, 0
    mv s7, s2
.l114_1:
    lw a1, 0(s7)
    beqz a1, .l114_2
    addi a0, sp, 4
    li a2, 0
    call wcrtomb
    bltz a0, .l114_3
    lw a1, 20(s0)
    beqz a1, .l114_4
    li a0, 1
.l114_4:
    add s6, a0, s8
    bltz s4, .l114_5
    blt s4, s6, .l114_2
.l114_5:
    addi s5, s5, 1
    addi s7, s7, 4
    mv s8, s6
    bltz s4, .l114_1
    mv s8, s6
    blt s6, s4, .l114_1
    j .l114_6
.l114_0:
    li s6, 0
    li s5, 0
    j .l114_6
.l114_2:
    mv s6, s8
.l114_6:
    andi s3, s3, 1
    bnez s3, .l114_7
    sub a2, s1, s6
    li a1, 32
    mv a0, s0
    call __lasm_repeat
.l114_7:
    beqz s5, .l114_8
.l114_9:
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
    bnez s5, .l114_9
.l114_8:
    beqz s3, .l114_10
    sub a2, s1, s6
    li a1, 32
    mv a0, s0
    call __lasm_repeat
    j .l114_10
.l114_3:
    li a0, 1
    sw a0, 24(s0)
.l114_10:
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
    lui a0, %hi(.l115_0)
    addi a0, a0, %lo(.l115_0)
    sw a0, 12(sp)
    lui a0, 8
    addi a0, a0, -1
    sw a0, 28(sp)
    lui a0, 1048572
    addi a0, a0, -111
    sw a0, 24(sp)
    lui a0, %hi(.l115_1)
    addi a0, a0, %lo(.l115_1)
    sw a0, 20(sp)
    lui a0, 838861
    addi a0, a0, -819
    sw a0, 32(sp)
    lui a0, 9
    addi a0, a0, 193
    sw a0, 44(sp)
    lui a0, %hi(.l115_2)
    addi a0, a0, %lo(.l115_2)
    sw a0, 4(sp)
    lui a0, %hi(.l115_3)
    addi a0, a0, %lo(.l115_3)
    sw a0, 8(sp)
    lui a0, 16
    addi a0, a0, -1
    sw a0, 36(sp)
    lui a0, %hi(.l115_4)
    addi a0, a0, %lo(.l115_4)
    sw a0, 16(sp)
    lui a0, %hi(.l115_5)
    addi a0, a0, %lo(.l115_5)
    sw a0, 40(sp)
    li s4, 115
    li s11, 116
.l115_6:
    li s10, 0
    addi s7, s8, 2
    mv s9, s8
.l115_7:
    lbu a0, 0(s9)
    beqz a0, .l115_8
    beq a0, a2, .l115_8
    addi s9, s9, 1
    addi s10, s10, 1
    addi s7, s7, 1
    j .l115_7
.l115_8:
    lw a0, 64(sp)
    mv a1, s8
    mv a2, s10
    call __lasm_put
    lbu a0, 0(s9)
    beqz a0, .l115_9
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
.l115_10:
    lbu a1, -1(s7)
    bge s2, a1, .l115_11
    beq a1, a3, .l115_12
    li a0, 1
    beq a1, a4, .l115_13
    bne a1, t1, .l115_14
    li a0, 2
    j .l115_13
.l115_11:
    beq a1, s6, .l115_15
    bne a1, a2, .l115_16
    li a0, 8
    j .l115_13
.l115_15:
    li a0, 4
    j .l115_13
.l115_12:
    li a0, 16
.l115_13:
    or s5, a0, s5
    addi s7, s7, 1
    j .l115_10
.l115_16:
    bne a1, s2, .l115_14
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
    j .l115_17
.l115_14:
    li t1, 48
    li s6, 0
    addi s7, s7, -1
.l115_17:
    addi a0, a1, -48
    li a2, 9
    bltu a2, a0, .l115_18
.l115_19:
    mul a0, s6, a7
    add a2, a0, a1
    lbu a1, 1(s7)
    addi a0, s7, 1
    addi a3, a1, -48
    addi s6, a2, -48
    mv s7, a0
    bltu a3, a7, .l115_19
    j .l115_20
.l115_18:
    mv a0, s7
.l115_20:
    li s7, -1
    li a2, 46
    bne a1, a2, .l115_21
    lbu a1, 1(a0)
    bne a1, s2, .l115_22
    lw a3, 56(sp)
    lw a1, 0(a3)
    addi a2, a1, 4
    sw a2, 0(a3)
    lw s7, 0(a1)
    lbu a1, 2(a0)
    addi a2, a0, 2
    j .l115_23
.l115_22:
    li s7, 0
    addi a2, a0, 1
.l115_23:
    addi a0, a1, -48
    li a3, 9
    bltu a3, a0, .l115_24
.l115_25:
    mul a0, s7, a7
    add a3, a0, a1
    lbu a1, 1(a2)
    addi a0, a2, 1
    addi a4, a1, -48
    addi s7, a3, -48
    mv a2, a0
    bltu a4, a7, .l115_25
    j .l115_21
.l115_24:
    mv a0, a2
.l115_21:
    li a4, 0
    li a3, 4
.l115_26:
    andi a2, a1, 255
    bge s1, a2, .l115_27
    blt s4, a2, .l115_28
    beq a2, s3, .l115_29
    beq a2, t2, .l115_30
    j .l115_31
.l115_27:
    beq a2, s0, .l115_32
    beq a2, a5, .l115_33
    bne a2, a6, .l115_31
.l115_30:
    addi a1, a2, -108
    seqz a1, a1
    or a4, a4, a1
    li a3, 8
    beq a2, s3, .l115_34
    j .l115_35
.l115_28:
    beq a2, s11, .l115_36
    bne a2, t3, .l115_31
.l115_36:
    li a3, 4
    j .l115_35
.l115_29:
    li a1, 4
    beq a3, a1, .l115_37
    li a1, 8
.l115_37:
    li a4, 1
    mv a3, a1
.l115_34:
    lbu a1, 1(a0)
    bne a1, s3, .l115_38
    li a3, 8
.l115_38:
    bne a1, s3, .l115_35
    addi a0, a0, 1
    j .l115_35
.l115_33:
    srli a1, a3, 31
    add a1, a3, a1
    srai a3, a1, 1
    j .l115_35
.l115_32:
    li a3, 16
.l115_35:
    lbu a1, 1(a0)
    addi a0, a0, 1
    j .l115_26
.l115_31:
    sb zero, 134(sp)
    addi a2, a2, -65
    sh zero, 132(sp)
    li a6, 6
    bltu a6, a2, .l115_39
    srl a2, t2, a2
    andi a2, a2, 1
    beqz a2, .l115_39
    ori s5, s5, 32
    addi a1, a1, 32
.l115_39:
    andi a2, a1, 239
    li a6, 67
    bne a2, a6, .l115_40
    li a4, 1
.l115_40:
    addi a2, a2, -67
    seqz a2, a2
    slli a2, a2, 5
    or a1, a1, a2
    andi a2, a1, 255
    addi a6, a0, 1
    sw a6, 60(sp)
    blt a5, a2, .l115_41
    li a5, 98
    bge a5, a2, .l115_42
    addi a5, a2, -101
    li a6, 3
    bltu a5, a6, .l115_43
    li a5, 99
    beq a2, a5, .l115_44
    li a4, 100
    beq a2, a4, .l115_45
    j .l115_46
.l115_41:
    addi a5, a2, -105
    li a6, 15
    bltu a6, a5, .l115_46
    lw a6, 44(sp)
    srl a6, a6, a5
    andi a6, a6, 1
    beqz a6, .l115_47
.l115_45:
    li a0, 112
    bne a2, a0, .l115_48
    lw a5, 56(sp)
    lw a0, 0(a5)
    addi a4, a0, 4
    sw a4, 0(a5)
    lw a0, 0(a0)
    beqz a0, .l115_49
    lw a4, 36(sp)
    li a5, 2
    beq a3, a5, .l115_50
    li a4, 255
.l115_50:
    li s8, 0
    ori s5, s5, 8
    slti a3, a3, 4
    addi a3, a3, -1
    or a3, a3, a4
    and a0, a3, a0
    j .l115_51
.l115_42:
    li a4, 96
    blt a4, a2, .l115_52
    beq a2, t0, .l115_53
    li a4, 88
    beq a2, a4, .l115_45
    bnez a2, .l115_46
    j .l115_9
.l115_48:
    lw a5, 56(sp)
    lw a0, 0(a5)
    li a4, 8
    blt a3, a4, .l115_54
    addi a0, a0, 7
    andi a0, a0, -8
    addi a4, a0, 8
    sw a4, 0(a5)
    lw a4, 4(a0)
    lw a0, 0(a0)
    j .l115_55
.l115_47:
    li a1, 5
    beq a5, a1, .l115_56
    bne a5, a7, .l115_46
    lw a2, 56(sp)
    lw a0, 0(a2)
    addi a1, a0, 4
    sw a1, 0(a2)
    lw s8, 0(a0)
    beqz a4, .l115_57
    beqz s8, .l115_57
    lw a0, 64(sp)
    mv a1, s5
    mv a2, s6
    mv a3, s7
    mv a4, s8
    j .l115_58
.l115_52:
    li a4, 97
    beq a2, a4, .l115_43
    li a4, 98
    beq a2, a4, .l115_45
.l115_46:
    add s8, s8, s10
    sub a2, a0, s8
    addi a2, a2, 1
    lw a0, 64(sp)
    mv a1, s9
    j .l115_59
.l115_43:
    lw a4, 56(sp)
    lw a0, 0(a4)
    li a1, 16
    bne a3, a1, .l115_60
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
    bne a1, t0, .l115_61
    or a4, a6, a4
    or a4, a4, a5
    or a4, a3, a4
    snez a4, a4
    addi a4, a4, 1
    j .l115_62
.l115_54:
    addi a4, a0, 4
    sw a4, 0(a5)
    lw a0, 0(a0)
    li a4, 0
.l115_55:
    li a5, 105
    beq a2, a5, .l115_63
    li a5, 100
    bne a2, a5, .l115_64
.l115_63:
    li a5, 7
    blt a5, a3, .l115_65
    li a4, 4
    beq a3, a4, .l115_66
    li a4, 2
    bne a3, a4, .l115_67
    slli a0, a0, 16
    srai a0, a0, 16
    j .l115_66
.l115_60:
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
    j .l115_68
.l115_49:
    lui a0, %hi(.l115_3)
    addi a3, a0, %lo(.l115_3)
    li a6, 5
    lw a0, 64(sp)
    mv a1, s5
    mv a2, s6
    li a4, 0
    lw a5, 20(sp)
    j .l115_69
.l115_64:
    li a5, 2
    beq a3, a5, .l115_70
    li a5, 255
    j .l115_71
.l115_44:
    beqz a4, .l115_72
    lw a2, 56(sp)
    lw a0, 0(a2)
    addi a1, a0, 4
    sw a1, 0(a2)
    lw a0, 0(a0)
    sw a0, 68(sp)
    sw zero, 72(sp)
    beqz a0, .l115_73
    li a3, -1
    addi a4, sp, 68
    lw a0, 64(sp)
    mv a1, s5
    mv a2, s6
.l115_58:
    call __lasm_wide_text
    j .l115_74
.l115_53:
    li a2, 1
    lw a0, 64(sp)
    lw a1, 12(sp)
.l115_59:
    call __lasm_put
    j .l115_74
.l115_56:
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
    beq a3, a4, .l115_75
    li a4, 4
    beq a3, a4, .l115_76
    li a4, 8
    bne a3, a4, .l115_77
    sw zero, 4(a0)
.l115_76:
    sw a1, 0(a0)
    lw s8, 60(sp)
    j .l115_6
.l115_61:
    li a4, 0
.l115_62:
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
.l115_78:
    lw a3, 0(a0)
    sw a3, 0(a1)
    addi a0, a0, 4
    addi a1, a1, 4
    bne a0, a7, .l115_78
    lw a0, 92(sp)
.l115_68:
    li a1, 97
    bne a2, a1, .l115_79
    bnez a0, .l115_79
    addi a1, sp, 68
    lw a0, 64(sp)
    mv a2, s5
    mv a3, s6
    mv a4, s7
    call __lasm_hexfloat
    j .l115_74
.l115_79:
    addi a1, sp, 68
    lw a0, 64(sp)
    mv a3, s5
    mv a4, s6
    mv a5, s7
    call __lasm_float
    j .l115_74
.l115_70:
    lui a5, 16
    addi a5, a5, -1
.l115_71:
    slti a3, a3, 4
    addi a3, a3, -1
    or a5, a3, a5
    and s8, a3, a4
    and a0, a0, a5
    li a3, 98
    beq a2, a3, .l115_80
    li a3, 111
    bne a2, a3, .l115_51
    li a3, 3
    li t0, 1
    j .l115_81
.l115_57:
    lw a0, 4(sp)
    li a1, 5
    bltu a1, s7, .l115_82
    lw a0, 8(sp)
.l115_82:
    bnez s8, .l115_83
    mv s8, a0
.l115_83:
    li a3, 128
    bltz s7, .l115_84
    lw a0, 64(sp)
    lw a0, 20(a0)
    beqz a0, .l115_85
    lbu a2, 0(s8)
    beqz a2, .l115_86
    li a0, 0
    addi a1, s8, 1
.l115_87:
    andi a2, a2, 192
    beq a2, a3, .l115_88
    beqz s7, .l115_89
    addi s7, s7, -1
.l115_88:
    add a2, a1, a0
    lbu a2, 0(a2)
    addi a6, a0, 1
    mv a0, a6
    bnez a2, .l115_87
    j .l115_90
.l115_67:
    slli a0, a0, 24
    srai a0, a0, 24
.l115_66:
    srai a4, a0, 31
.l115_65:
    bltz a4, .l115_91
    mv s8, a4
    bgez a4, .l115_92
    j .l115_93
.l115_91:
    snez a3, a0
    neg a0, a0
    neg a5, a4
    sub s8, a5, a3
    bltz a4, .l115_93
.l115_92:
    andi a3, s5, 6
    beqz a3, .l115_51
.l115_93:
    andi a5, s5, 2
    li a3, 32
    beqz a5, .l115_94
    li a3, 43
.l115_94:
    bgez a4, .l115_95
    li a3, 45
.l115_95:
    sb a3, 132(sp)
.l115_51:
    li t0, 0
    addi a3, a2, -112
    seqz a3, a3
    andi a4, a1, 223
    addi a4, a4, -88
    seqz a4, a4
    or a3, a3, a4
    slli a3, a3, 2
.l115_81:
    or a4, a0, s8
    andi t2, s5, 8
    beqz a4, .l115_96
    beqz t2, .l115_96
    beqz a3, .l115_97
    li a5, 4
    beq a3, a5, .l115_98
    li a5, 1
    bne a3, a5, .l115_99
.l115_98:
    sb t1, 132(sp)
    li a4, 112
    bne a2, a4, .l115_100
    li a1, 120
.l115_100:
    sb a1, 133(sp)
    li a1, 88
    addi a6, sp, 68
    beq a2, a1, .l115_101
    lui a1, %hi(.l115_4)
    addi a1, a1, %lo(.l115_4)
    j .l115_102
.l115_96:
    beqz a3, .l115_97
.l115_99:
    lw a1, 40(sp)
    li a5, 88
    beq a2, a5, .l115_103
    lw a1, 16(sp)
.l115_103:
    addi a6, sp, 68
    bnez a4, .l115_102
    li s9, 64
    j .l115_104
.l115_97:
    bnez s8, .l115_105
    li s10, 64
    j .l115_106
.l115_105:
    sw t2, 48(sp)
    sw t0, 52(sp)
    li s10, 63
.l115_107:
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
    bltu a1, a2, .l115_107
    addi s10, s10, 1
    lw t0, 52(sp)
    lw t2, 48(sp)
.l115_106:
    addi a3, sp, 67
    lw a4, 32(sp)
    beqz a0, .l115_108
.l115_109:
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
    bgeu a1, a7, .l115_109
    j .l115_104
.l115_101:
    lui a1, %hi(.l115_5)
    addi a1, a1, %lo(.l115_5)
.l115_102:
    li a2, -1
    sll a2, a2, a3
    not a2, a2
    li s9, 63
.l115_110:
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
    bnez a4, .l115_110
    addi s9, s9, 1
.l115_104:
    mv a0, s7
    bgez s7, .l115_111
    li a0, 1
.l115_111:
    li a1, 64
    sub s8, a1, s9
    sub s10, a0, s8
    bgez s7, .l115_112
    andi a0, s5, 17
    li a1, 16
    bne a0, a1, .l115_112
    sw t2, 48(sp)
    sw t0, 52(sp)
    add s7, s9, s6
    addi a0, sp, 132
    call strlen
    sub a0, s7, a0
    addi a0, a0, -64
    blt s10, a0, .l115_113
    mv a0, s10
.l115_113:
    mv s10, a0
    addi a5, sp, 68
    lw t0, 52(sp)
    lw t2, 48(sp)
    j .l115_114
.l115_112:
    addi a5, sp, 68
.l115_114:
    mv a1, s10
    bgtz s10, .l115_115
    li a1, 1
.l115_115:
    mv a0, s10
    beqz t2, .l115_116
    mv a0, a1
.l115_116:
    bnez t0, .l115_117
    mv a0, s10
.l115_117:
    sgtz a1, a0
    neg a4, a1
    and a4, a4, a0
    add a5, a5, s9
    addi a3, sp, 132
    lw a0, 64(sp)
    mv a1, s5
    mv a2, s6
    mv a6, s8
.l115_69:
    call __lasm_field
.l115_74:
    lw s8, 60(sp)
    li s6, 32
    li a2, 37
    j .l115_6
.l115_108:
    mv s9, s10
    j .l115_104
.l115_80:
    li t0, 0
    li a3, 1
    j .l115_81
.l115_72:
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
    j .l115_69
.l115_75:
    sh a1, 0(a0)
    lw s8, 60(sp)
    j .l115_6
.l115_77:
    sb a1, 0(a0)
    lw s8, 60(sp)
    j .l115_6
.l115_73:
    sb zero, 136(sp)
    lui a0, %hi(.l115_3)
    addi a3, a0, %lo(.l115_3)
    addi a5, sp, 136
    li a6, 1
    lw a0, 64(sp)
    mv a1, s5
    mv a2, s6
    li a4, 0
    j .l115_69
.l115_84:
    mv a0, s8
    call strlen
    j .l115_89
.l115_85:
    mv a0, s8
    mv a1, s7
    call strnlen
.l115_89:
    mv a6, a0
.l115_90:
    lui a0, %hi(.l115_3)
    addi a3, a0, %lo(.l115_3)
    lw a0, 64(sp)
    mv a1, s5
    mv a2, s6
    li a4, 0
    mv a5, s8
    j .l115_69
.l115_86:
    li a6, 0
    j .l115_90
.l115_9:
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
.l115_0:
    .asciz "%"
.l115_1:
    .asciz "(nil)"
.l115_2:
    .asciz "(null)"
.l115_3:
    .zero 1
.l115_4:
    .asciz "0123456789abcdef"
.l115_5:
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
    beqz a1, .l117_0
    mv a2, a0
.l117_0:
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
    bltu a3, a1, .l126_0
    mv a2, a4
    mv a3, a5
    tail vsnprintf
.l126_0:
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
    bltu a2, a5, .l127_0
    mv a1, a5
.l127_0:
    mv a2, a3
    mv a3, a4
    call vsnprintf
    bgeu a0, s0, .l127_1
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    ret
.l127_1:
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
    bltu a3, a1, .l130_0
    lw a3, 8(sp)
    mv a2, a4
    call vsnprintf
    lw ra, 12(sp)
    addi sp, sp, 32
    ret
.l130_0:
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
    bltu s0, a2, .l131_0
    mv a1, a2
.l131_0:
    addi a3, sp, 16
    mv a2, t0
    call vsnprintf
    bgeu a0, s0, .l131_1
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 32
    ret
.l131_1:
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
    beqz s2, .l132_0
    add s2, s1, s2
.l132_1:
    lbu a0, 0(s1)
    andi a0, a0, 192
    addi a0, a0, -128
    snez a0, a0
    addi s1, s1, 1
    add s3, s3, a0
    bne s1, s2, .l132_1
.l132_0:
    sw s3, 12(s0)
    lw ra, 28(sp)
    lw s0, 24(sp)
    lw s1, 20(sp)
    lw s2, 16(sp)
    lw s3, 12(sp)
    addi sp, sp, 32
    ret

__lasm_wide_memory:
    beqz a2, .l133_0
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
.l133_1:
    sw zero, 8(sp)
    add a1, s1, s3
    sub a2, s0, s3
    addi a0, sp, 8
    li a3, 0
    call mbrtowc
    bgtz a0, .l133_2
    li a0, 1
.l133_2:
    lw a1, 8(s2)
    beqz a1, .l133_3
    lw a1, 8(sp)
    lw a2, 4(s2)
    sw a1, 0(a2)
    lw a1, 8(s2)
    addi a2, a2, 4
    sw a2, 4(s2)
    addi a1, a1, -1
    sw a1, 8(s2)
.l133_3:
    lw a1, 12(s2)
    add s3, a0, s3
    addi a1, a1, 1
    sw a1, 12(s2)
    bltu s3, s0, .l133_1
    lw ra, 28(sp)
    lw s0, 24(sp)
    lw s1, 20(sp)
    lw s2, 16(sp)
    lw s3, 12(sp)
    addi sp, sp, 32
.l133_0:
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
    bltz a0, .l134_0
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
.l134_0:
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
    bnez a1, .l135_0
    lw a2, 24(sp)
    addi a0, sp, 36
    li a1, 1
    mv a3, s0
    call fwrite
    lw a0, 20(sp)
.l135_0:
    lw ra, 300(sp)
    lw s0, 296(sp)
    addi sp, sp, 304
    ret

vswprintf:
    addi sp, sp, -304
    sw ra, 300(sp)
    sw s0, 296(sp)
    sw a3, 292(sp)
    beqz a1, .l136_0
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
    j .l136_1
.l136_0:
    li a0, -1
.l136_1:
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
    bltu a3, a1, .l143_0
    addi a2, sp, 20
    sw a2, 8(sp)
    addi a3, sp, 20
    mv a2, a4
    call vswprintf
    lw ra, 12(sp)
    addi sp, sp, 32
    ret
.l143_0:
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
.l148_0:
    sw a1, 28(sp)
    lw a4, -4(a1)
    sw a4, 0(a2)
    addi a2, a2, 4
    addi a1, a1, 4
    bne a2, a3, .l148_0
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
    bltu a0, t0, .l148_1
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l148_1:
    addi sp, sp, 64
    ret

read:
    li a7, 63
    lui a3, 1048575
    addi a3, a3, 1
    ecall
    bltu a0, a3, .l149_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l149_0:
    ret

write:
    li a7, 64
    lui a3, 1048575
    addi a3, a3, 1
    ecall
    bltu a0, a3, .l150_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l150_0:
    ret

close:
    li a7, 57
    lui a1, 1048575
    addi a3, a1, 1
    li a1, 0
    li a2, 0
    ecall
    bltu a0, a3, .l151_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l151_0:
    ret

__lasm_openat:
    li a7, 56
    lui a4, 1048575
    addi a6, a4, 1
    li a4, 0
    li a5, 0
    ecall
    bltu a0, a6, .l152_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l152_0:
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
    bnez a2, .l153_0
    li a3, 0
    j .l153_1
.l153_0:
    lw a0, 4(sp)
    lw a3, 0(a0)
.l153_1:
    li a7, 56
    li a0, -100
    lui a2, 1048575
    addi a6, a2, 1
    mv a2, t0
    li a4, 0
    li a5, 0
    ecall
    bltu a0, a6, .l153_2
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l153_2:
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
    bnez a4, .l154_0
    li a3, 0
    j .l154_1
.l154_0:
    lw a3, 4(sp)
    lw a3, 0(a3)
.l154_1:
    li a7, 56
    lui a4, 1048575
    addi a6, a4, 1
    li a4, 0
    li a5, 0
    ecall
    bltu a0, a6, .l154_2
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l154_2:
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
    bnez a2, .l155_0
    li a3, 0
    j .l155_1
.l155_0:
    lw a0, 4(sp)
    lw a3, 0(a0)
.l155_1:
    li a7, 56
    li a0, -100
    lui a2, 1048575
    addi a6, a2, 1
    mv a2, t0
    li a4, 0
    li a5, 0
    ecall
    bltu a0, a6, .l155_2
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l155_2:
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
    bnez a4, .l156_0
    li a3, 0
    j .l156_1
.l156_0:
    lw a3, 4(sp)
    lw a3, 0(a3)
.l156_1:
    li a7, 56
    lui a4, 1048575
    addi a6, a4, 1
    li a4, 0
    li a5, 0
    ecall
    bltu a0, a6, .l156_2
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l156_2:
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
    bltu a0, a6, .l157_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l157_0:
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
    bltu a0, a6, .l158_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l158_0:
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
    bltu a0, a6, .l159_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
    j .l159_1
.l159_0:
    bltz a0, .l159_1
    lw a0, 8(sp)
.l159_1:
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
    bltu a0, a3, .l160_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l160_0:
    ret

remove:
    mv a1, a0
    li a7, 35
    li a0, -100
    lui a3, 1048575
    li a2, 0
    ecall
    bgeu a3, a0, .l161_0
    neg a2, a0
    lui a0, %hi(__lasm_errno)
    sw a2, %lo(__lasm_errno)(a0)
    li a0, -1
    bltz a0, .l161_1
    j .l161_2
.l161_0:
    lui a2, %hi(__lasm_errno)
    lw a2, %lo(__lasm_errno)(a2)
    bgez a0, .l161_2
.l161_1:
    li a3, 21
    bne a2, a3, .l161_2
    mv a0, a1
    tail rmdir
.l161_2:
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
    bltu a0, a6, .l162_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l162_0:
    ret

fdopen:
    li a2, 63
    bgeu a2, a0, .l163_0
.l163_1:
    li a0, 0
    lui a1, %hi(__lasm_errno)
    li a2, 22
    sw a2, %lo(__lasm_errno)(a1)
    ret
.l163_0:
    lbu a1, 0(a1)
    addi a1, a1, -97
    li a2, 22
    bltu a2, a1, .l163_1
    lui a2, 1056
    addi a2, a2, 1
    srl a1, a2, a1
    andi a1, a1, 1
    beqz a1, .l163_1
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
    bltu a5, a2, .l164_0
    mv a4, a0
    lui a0, 1056
    addi a0, a0, 1
    srl a0, a0, a2
    andi a0, a0, 1
    beqz a0, .l164_0
    addi sp, sp, -16
    li a5, 0
    li a0, 0
    addi a1, a1, 1
    li a6, 44
.l164_1:
    lbu a7, 0(a1)
    beqz a7, .l164_2
    beq a7, a6, .l164_2
    addi t0, a7, -43
    seqz t0, t0
    or a5, a5, t0
    addi a7, a7, -120
    seqz a7, a7
    slli a7, a7, 7
    or a0, a7, a0
    addi a1, a1, 1
    j .l164_1
.l164_2:
    beqz a5, .l164_3
    li a1, 2
    j .l164_4
.l164_3:
    addi a1, a3, -114
    snez a1, a1
.l164_4:
    li a5, 119
    bne a3, a5, .l164_5
    li a2, 576
    j .l164_6
.l164_5:
    snez a2, a2
    addi a2, a2, -1
    andi a2, a2, 1088
.l164_6:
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
    bltu a0, t0, .l164_7
    neg a0, a6
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    j .l164_8
.l164_7:
    bltz a6, .l164_8
    li a0, 64
    bltu a6, a0, .l164_9
    li a7, 57
    li a1, 0
    li a2, 0
    mv a0, a6
    ecall
    lui a0, %hi(__lasm_errno)
    li a1, 24
    sw a1, %lo(__lasm_errno)(a0)
.l164_8:
    li a6, 0
.l164_10:
    addi sp, sp, 16
    j .l164_11
.l164_0:
    li a6, 0
    lui a0, %hi(__lasm_errno)
    sw a5, %lo(__lasm_errno)(a0)
.l164_11:
    mv a0, a6
    ret
.l164_9:
    andi a0, a2, 1024
    beqz a0, .l164_12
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
    bltu a0, t0, .l164_12
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
.l164_12:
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
    j .l164_10

fopen64:
    tail fopen

fclose:
    li a7, 57
    lui a1, 1048575
    addi a3, a1, 1
    li a1, 0
    li a2, 0
    ecall
    bltu a0, a3, .l166_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l166_0:
    ret

fileno:
    ret

__lasm_take:
    mv a3, a2
    mv a5, a1
    mv a6, a0
    li a4, 0
    beqz a1, .l168_0
    li a0, 12
    mul a0, a3, a0
    lui a1, %hi(__lasm_streams)
    addi a1, a1, %lo(__lasm_streams)
    add a0, a1, a0
    addi a1, a0, 8
.l168_1:
    lhu a2, 0(a1)
    beqz a2, .l168_0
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
    bne a5, a7, .l168_1
    mv a4, a5
    j .l168_2
.l168_0:
    bgeu a4, a5, .l168_2
    lui t0, 1048575
    addi t0, t0, 1
    li a7, 63
.l168_3:
    add a1, a6, a4
    sub a2, a5, a4
    mv a0, a3
    ecall
    bgeu a0, t0, .l168_4
    blez a0, .l168_5
    add a4, a0, a4
    bltu a4, a5, .l168_3
    j .l168_2
.l168_4:
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, 2
    j .l168_6
.l168_5:
    snez a0, a0
    addi a0, a0, 1
.l168_6:
    li a1, 12
    mul a1, a3, a1
    lui a2, %hi(__lasm_streams)
    addi a2, a2, %lo(__lasm_streams)
    add a1, a2, a1
    lh a2, 10(a1)
    or a0, a2, a0
    sh a0, 10(a1)
.l168_2:
    mv a0, a4
    ret

fread:
    beqz a1, .l169_0
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    mv s0, a1
    mulhu a1, a1, a2
    beqz a1, .l169_1
    li a0, 0
    j .l169_2
.l169_0:
    li a0, 0
    ret
.l169_1:
    mul a1, s0, a2
    mv a2, a3
    call __lasm_take
    divu a0, a0, s0
.l169_2:
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    ret

__fread_chk:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    mulhu a5, a2, a3
    bnez a5, .l170_0
    mv s0, a2
    mv a2, a1
    mul a1, s0, a3
    bltu a2, a1, .l170_0
    beqz s0, .l170_1
    mv a2, a4
    call __lasm_take
    divu a0, a0, s0
    j .l170_2
.l170_1:
    li a0, 0
.l170_2:
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    ret
.l170_0:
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
    beq a0, a2, .l175_0
    li a3, 12
    mul a3, a1, a3
    lui a4, %hi(__lasm_streams)
    addi a4, a4, %lo(__lasm_streams)
    add a3, a4, a3
    lh a4, 8(a3)
    slli a5, a4, 16
    srli a5, a5, 16
    li a6, 8
    beq a5, a6, .l175_0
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
.l175_0:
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
    blez a1, .l176_0
    mv s2, a2
    mv s1, a1
    mv s0, a0
    li s4, 0
    addi s3, a1, -1
    li s5, 10
.l176_1:
    beq s3, s4, .l176_2
    addi a0, sp, 3
    li a1, 1
    mv a2, s2
    call __lasm_take
    beqz a0, .l176_3
    lbu a1, 3(sp)
    addi a0, s4, 1
    add s4, s0, s4
    sb a1, 0(s4)
    mv s4, a0
    bne a1, s5, .l176_1
    j .l176_4
.l176_2:
    mv a0, s3
    j .l176_5
.l176_3:
    mv a0, s4
.l176_5:
    li a1, 1
    beq s1, a1, .l176_4
    bnez a0, .l176_4
.l176_0:
    li s0, 0
    j .l176_6
.l176_4:
    add a0, s0, a0
    sb zero, 0(a0)
.l176_6:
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
    blez a2, .l177_0
    bltu a1, a2, .l177_1
.l177_0:
    mv a1, a2
    mv a2, a3
    tail fgets
.l177_1:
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
.l178_0:
    addi a0, sp, 3
    li a1, 1
    mv a2, s1
    call __lasm_take
    mv s5, a0
    or a0, a0, s8
    li s4, -1
    beqz a0, .l178_1
    lw a0, 0(s0)
    lbu s9, 3(sp)
    beqz a0, .l178_2
    lw s6, 0(s3)
    addi a1, s8, 2
    bgeu s6, a1, .l178_3
    bltu s7, s6, .l178_4
.l178_2:
    li s6, 120
    j .l178_5
.l178_4:
    slli s6, s6, 1
.l178_5:
    mv a1, s6
    call realloc
    beqz a0, .l178_1
    sw a0, 0(s0)
    sw s6, 0(s3)
.l178_3:
    beqz s5, .l178_6
    addi s4, s8, 1
    add a0, a0, s8
    sb s9, 0(a0)
    beqz s5, .l178_7
    mv s8, s4
    bne s9, s2, .l178_0
    j .l178_7
.l178_6:
    mv s4, s8
.l178_7:
    lw a0, 0(s0)
    add a0, a0, s4
    sb zero, 0(a0)
.l178_1:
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
    bne a4, a3, .l180_0
    li a0, 12
    mul a0, a6, a0
    lui a1, %hi(__lasm_streams)
    addi a1, a1, %lo(__lasm_streams)
    add a0, a1, a0
    lh a0, 8(a0)
    sub a2, a2, a0
.l180_0:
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
    bltu a0, t0, .l180_1
    neg a0, a1
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
    j .l180_2
.l180_1:
    li a0, -1
    bltz a1, .l180_2
    lw a1, 8(sp)
    lui a2, 524288
    and a1, a1, a2
    bnez a1, .l180_2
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
.l180_2:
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
    bltu a0, t0, .l181_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
    j .l181_1
.l181_0:
    bltz a0, .l181_2
    lw a0, 8(sp)
.l181_2:
    bltz a0, .l181_1
    li a1, 12
    mul a1, a6, a1
    lui a2, %hi(__lasm_streams)
    addi a2, a2, %lo(__lasm_streams)
    add a1, a2, a1
    lh a1, 8(a1)
    sub a0, a0, a1
.l181_1:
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
    bnez a2, .l187_0
    lui a2, %hi(__lasm_unwritten)
    lw a1, %lo(__lasm_unwritten+4)(a2)
    addi a3, a0, -32
    bltz a3, .l187_1
    srl a1, a1, a0
    j .l187_2
.l187_1:
    lw a2, %lo(__lasm_unwritten)(a2)
    srl a2, a2, a0
    not a0, a0
    slli a1, a1, 1
    sll a1, a1, a0
    or a1, a2, a1
.l187_2:
    andi a1, a1, 1
.l187_0:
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
.l193_0:
    lbu a1, -1(s0)
    beq a1, a2, .l193_1
    addi a0, a0, -1
    addi s0, s0, 53
    bnez a0, .l193_0
    lui a0, %hi(__lasm_error_text)
    addi s0, a0, %lo(__lasm_error_text)
    lui a0, %hi(.l193_2)
    addi a1, a0, %lo(.l193_2)
    mv a0, s0
    call sprintf
.l193_1:
    mv a0, s0
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    ret
    .section .rodata
.l193_2:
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
    beqz s0, .l194_0
    lbu a0, 0(s0)
    beqz a0, .l194_0
    lui a0, %hi(.l194_1)
    addi a1, a0, %lo(.l194_1)
    li a0, 2
    mv a2, s0
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    tail fprintf
.l194_0:
    lui a0, %hi(.l194_2)
    addi a1, a0, %lo(.l194_2)
    li a0, 2
    mv a2, a3
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    tail fprintf
    .section .rodata
.l194_1:
    .asciz "%s: %s\n"
.l194_2:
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
    bltu a0, a1, .l198_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l198_0:
    ret

mkdirat:
    li a7, 34
    lui a3, 1048575
    addi a3, a3, 1
    ecall
    bltu a0, a3, .l199_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l199_0:
    ret

mkdir:
    mv a2, a1
    mv a1, a0
    li a7, 34
    li a0, -100
    lui a3, 1048575
    addi a3, a3, 1
    ecall
    bltu a0, a3, .l200_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l200_0:
    ret

unlinkat:
    li a7, 35
    lui a3, 1048575
    addi a3, a3, 1
    ecall
    bltu a0, a3, .l201_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l201_0:
    ret

rmdir:
    mv a1, a0
    li a7, 35
    li a2, 512
    li a0, -100
    lui a3, 1048575
    addi a3, a3, 1
    ecall
    bltu a0, a3, .l202_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l202_0:
    ret

renameat:
    li a7, 276
    lui a4, 1048575
    addi a6, a4, 1
    li a4, 0
    li a5, 0
    ecall
    bltu a0, a6, .l203_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l203_0:
    ret

chdir:
    li a7, 49
    lui a1, 1048575
    addi a3, a1, 1
    li a1, 0
    li a2, 0
    ecall
    bltu a0, a3, .l204_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l204_0:
    ret

fchdir:
    li a7, 50
    lui a1, 1048575
    addi a3, a1, 1
    li a1, 0
    li a2, 0
    ecall
    bltu a0, a3, .l205_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l205_0:
    ret

getcwd:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    sw s1, 4(sp)
    mv s1, a1
    beqz a0, .l206_0
    beqz s1, .l206_1
    mv a3, a0
    li s0, 0
    j .l206_2
.l206_0:
    bnez s1, .l206_3
    lui s1, 1
.l206_3:
    mv a0, s1
    call malloc
    mv a3, a0
    mv s0, a0
    beqz a0, .l206_4
.l206_2:
    li a7, 17
    lui a0, 1048575
    addi a4, a0, 1
    mv a1, s1
    li a2, 0
    mv a0, a3
    ecall
    bltu a0, a4, .l206_5
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    j .l206_6
.l206_5:
    bltz a0, .l206_6
    beqz s0, .l206_7
    mv a0, s0
    call strlen
    addi a1, a0, 1
    mv a0, s0
    lw ra, 12(sp)
    lw s0, 8(sp)
    lw s1, 4(sp)
    addi sp, sp, 16
    tail realloc
.l206_6:
    mv a0, s0
    call free
.l206_4:
    li a3, 0
    j .l206_7
.l206_1:
    li a3, 0
    lui a0, %hi(__lasm_errno)
    li a1, 22
    sw a1, %lo(__lasm_errno)(a0)
.l206_7:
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
    bltu a0, a3, .l207_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l207_0:
    ret

access:
    mv a2, a1
    mv a1, a0
    li a7, 48
    li a0, -100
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

fchmodat:
    li a7, 53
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

chmod:
    mv a2, a1
    mv a1, a0
    li a7, 53
    li a0, -100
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

fchmod:
    li a7, 52
    lui a2, 1048575
    addi a3, a2, 1
    li a2, 0
    ecall
    bltu a0, a3, .l211_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l211_0:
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
    bltu a0, a3, .l213_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l213_0:
    ret

ftruncate:
    srai a2, a1, 31
    li a7, 46
    lui a3, 1048575
    addi a3, a3, 1
    ecall
    bltu a0, a3, .l214_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l214_0:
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
    bltu a0, a3, .l215_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l215_0:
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
    bltu a0, a3, .l216_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l216_0:
    ret

dup:
    li a7, 23
    lui a1, 1048575
    addi a3, a1, 1
    li a1, 0
    li a2, 0
    ecall
    bltu a0, a3, .l217_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l217_0:
    ret

dup3:
    li a7, 24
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

dup2:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    mv s0, a0
    bne a0, a1, .l219_0
    li a7, 23
    lui a0, 1048575
    addi a3, a0, 1
    li a1, 0
    li a2, 0
    mv a0, s0
    ecall
    bltu a0, a3, .l219_1
    neg a0, a0
    j .l219_2
.l219_0:
    li a7, 24
    lui a0, 1048575
    addi a3, a0, 1
    li a2, 0
    mv a0, s0
    ecall
    mv s0, a0
    bltu a0, a3, .l219_3
    neg a0, s0
.l219_2:
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
.l219_4:
    li s0, -1
    j .l219_3
.l219_1:
    bltz a0, .l219_4
    call close
.l219_3:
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
    bltu a0, a6, .l220_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    li a0, -1
.l220_0:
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
    bltz a0, .l221_0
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
    j .l221_1
.l221_0:
    li a0, -1
.l221_1:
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
    lui a2, %hi(.l225_0)
    addi a2, a2, %lo(.l225_0)
    lui a3, 1
    mv a4, a1
    mv a1, a2
    mv a2, a4
    tail fstatat
    .section .rodata
.l225_0:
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
    lui a0, %hi(.l228_0)
    addi a4, a0, %lo(.l228_0)
    lui a3, 1
    mv a0, a1
    mv a1, a4
    tail fstatat
    .section .rodata
.l228_0:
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
    lui a2, %hi(.l231_0)
    addi a2, a2, %lo(.l231_0)
    lui a3, 1
    mv a4, a1
    mv a1, a2
    mv a2, a4
    tail fstatat
    .section .rodata
.l231_0:
    .zero 1
    .balign 4

isatty:
    addi sp, sp, -272
    sw ra, 268(sp)
    lui a1, %hi(.l232_0)
    addi a1, a1, %lo(.l232_0)
    lui a2, 1
    addi a3, sp, 8
    call __lasm_statx
    bltz a0, .l232_1
    lhu a0, 36(sp)
    srli a1, a0, 12
    li a2, 2
    li a0, 1
    beq a1, a2, .l232_2
    li a0, 0
    lui a1, %hi(__lasm_errno)
    li a2, 25
    sw a2, %lo(__lasm_errno)(a1)
    j .l232_2
.l232_1:
    li a0, 0
.l232_2:
    lw ra, 268(sp)
    addi sp, sp, 272
    ret
    .section .rodata
.l232_0:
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
    beqz a0, .l233_0
    sw s0, 0(a0)
    sw zero, 12(a0)
    sw zero, 8(a0)
    sw zero, 4(a0)
.l233_0:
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
    bltz a0, .l234_0
    mv s0, a0
    lui a0, 1
    addi a0, a0, -2032
    call malloc
    beqz a0, .l234_1
    sw s0, 0(a0)
    sw zero, 12(a0)
    sw zero, 8(a0)
    sw zero, 4(a0)
    j .l234_2
.l234_1:
    mv a0, s0
    call close
.l234_0:
    li a0, 0
.l234_2:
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
    blt a0, a1, .l237_0
    sw zero, 4(a3)
    lw a0, 0(a3)
    addi a1, a3, 16
    li a2, 1
    slli a2, a2, 11
    li a7, 61
    lui a4, 1048575
    addi a4, a4, 1
    ecall
    bltu a0, a4, .l237_1
    li a1, 0
    neg a0, a0
    lui a2, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a2)
    li a0, -1
    sw a0, 8(a3)
    j .l237_2
.l237_1:
    sw a0, 8(a3)
    blez a0, .l237_3
    lw a0, 4(a3)
.l237_0:
    add a1, a3, a0
    lhu a2, 32(a1)
    lw a4, 24(a1)
    addi a1, a1, 16
    add a0, a0, a2
    sw a0, 4(a3)
    sw a4, 12(a3)
.l237_2:
    mv a0, a1
    ret
.l237_3:
    li a1, 0
    j .l237_2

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
    beqz a0, .l243_0
    mv s5, a0
    li s3, 0
    li s2, 0
    li s7, 0
.l243_1:
    mv a0, s5
    call readdir64
    beqz a0, .l243_2
    mv s6, a0
    beqz s4, .l243_3
    mv a0, s6
    jalr s4
    beqz a0, .l243_1
.l243_3:
    bne s2, s7, .l243_4
    bnez s2, .l243_5
    li s7, 16
    j .l243_6
.l243_5:
    slli s7, s2, 1
.l243_6:
    slli a1, s7, 2
    mv a0, s3
    call realloc
    mv s3, a0
.l243_4:
    lhu a0, 16(s6)
    call malloc
    slli a1, s2, 2
    lhu a2, 16(s6)
    add a1, s3, a1
    sw a0, 0(a1)
    addi s2, s2, 1
    mv a1, s6
    call memcpy
    j .l243_1
.l243_2:
    lw s4, 0(s5)
    mv a0, s5
    call free
    mv a0, s4
    call close
    beqz s1, .l243_7
    li a2, 4
    mv a0, s3
    mv a1, s2
    mv a3, s1
    call qsort
.l243_7:
    sw s3, 0(s0)
    j .l243_8
.l243_0:
    li s2, -1
.l243_8:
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
    bltz s1, .l246_0
    sub a1, a1, s1
    li a2, 6
    blt a1, a2, .l246_0
    add s0, s0, a1
    addi a0, s0, -6
    li a1, -6
    li a2, 88
.l246_1:
    add a3, s0, a1
    lbu a3, 0(a3)
    bne a3, a2, .l246_2
    addi a1, a1, 1
    bnez a1, .l246_1
    j .l246_0
.l246_2:
    li a0, 0
.l246_0:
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
.l247_0:
    mulhu a5, a4, a2
    srli a5, a5, 3
    mul a6, a5, a3
    sub a4, a4, a6
    addi a4, a4, 97
    sb a4, 0(a0)
    addi a0, a0, 1
    mv a4, a5
    bne a0, a1, .l247_0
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
    beqz a0, .l248_0
    mv s1, a0
    ori s2, s2, 194
    lui s3, %hi(__lasm_errno)
    li s4, 17
.l248_1:
    mv a0, s1
    call __lasm_letters
    li a0, -100
    li a3, 384
    mv a1, s0
    mv a2, s2
    call __lasm_openat
    bgez a0, .l248_2
    lw a1, %lo(__lasm_errno)(s3)
    beq a1, s4, .l248_1
    j .l248_2
.l248_0:
    lui a0, %hi(__lasm_errno)
    li a1, 22
    sw a1, %lo(__lasm_errno)(a0)
    li a0, -1
.l248_2:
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
    beqz a0, .l253_0
    mv s1, a0
    lui s2, 1048575
    addi s2, s2, 1
    lui s3, %hi(__lasm_errno)
    li s4, 17
.l253_1:
    mv a0, s1
    call __lasm_letters
    li a7, 34
    li a2, 448
    li a0, -100
    mv a1, s0
    ecall
    bltu a0, s2, .l253_2
    neg a0, a0
    sw a0, %lo(__lasm_errno)(s3)
    beq a0, s4, .l253_1
    j .l253_3
.l253_2:
    beqz a0, .l253_4
    lw a0, %lo(__lasm_errno)(s3)
    beq a0, s4, .l253_1
.l253_3:
    li s0, 0
    j .l253_4
.l253_0:
    li s0, 0
    lui a0, %hi(__lasm_errno)
    li a1, 22
    sw a1, %lo(__lasm_errno)(a0)
.l253_4:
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
    beqz a0, .l254_0
    mv s0, a0
    j .l254_1
.l254_0:
    lui a0, %hi(__lasm_temporary)
    addi s0, a0, %lo(__lasm_temporary)
.l254_1:
    addi s1, s0, 9
    lui a0, %hi(.l254_2)
    addi s2, a0, %lo(.l254_2)
    lui s3, 1048575
    addi s3, s3, 1
.l254_3:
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
    bgeu a0, s3, .l254_4
    beqz a0, .l254_3
    j .l254_5
.l254_4:
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
.l254_5:
    mv a0, s0
    lw ra, 28(sp)
    lw s0, 24(sp)
    lw s1, 20(sp)
    lw s2, 16(sp)
    lw s3, 12(sp)
    addi sp, sp, 32
    ret
    .section .rodata
.l254_2:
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
    bltz a0, .l255_0
    mv s0, a0
    addi a0, sp, 8
    call unlink
    lui a0, %hi(.l255_1)
    addi a1, a0, %lo(.l255_1)
    mv a0, s0
    call fdopen
    j .l255_2
.l255_0:
    li a0, 0
.l255_2:
    lw ra, 28(sp)
    lw s0, 24(sp)
    addi sp, sp, 32
    ret
    .section .rodata
.l255_1:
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
    blt a1, a2, .l259_0
    addi a2, a0, 4
    lui a3, 298023
    addi a3, a3, 917
    li a4, 25
.l259_1:
    lw a6, 0(a0)
    mv a5, a1
    blez a6, .l259_2
    li a7, 0
    li t2, 0
    slli a1, a6, 2
    add t0, a2, a1
    mv t1, a2
.l259_3:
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
    bne t1, t0, .l259_3
    beqz a7, .l259_2
    addi a6, a6, 1
    sw a6, 0(a0)
    add a1, a0, a1
    sw a7, 4(a1)
.l259_2:
    addi a1, a5, -13
    blt a4, a5, .l259_1
.l259_0:
    li a2, 1
    beqz a1, .l259_4
.l259_5:
    addi a1, a1, -1
    slli a3, a2, 2
    add a2, a3, a2
    bnez a1, .l259_5
.l259_4:
    lw a1, 0(a0)
    blez a1, .l259_6
    li a4, 0
    li a7, 0
    addi a5, a0, 4
    slli a3, a1, 2
    add a6, a5, a3
.l259_7:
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
    bne a5, a6, .l259_7
    beqz a4, .l259_6
    addi a1, a1, 1
    sw a1, 0(a0)
    add a0, a0, a3
    sw a4, 4(a0)
.l259_6:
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
    bltz a7, .l260_0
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
.l260_1:
    li t1, 0
    beqz a3, .l260_2
    beq a5, t0, .l260_2
    lw t1, -4(a7)
    srl t1, t1, a4
.l260_2:
    lw t2, 0(a7)
    sll t2, t2, a3
    or t1, t1, t2
    sw t1, 0(a6)
    addi a5, a5, -1
    addi a6, a6, -4
    addi a7, a7, -4
    bgtz a5, .l260_1
.l260_0:
    li a3, 32
    blt a1, a3, .l260_3
    addi a1, a0, 4
    slli a3, a2, 2
    add a3, a1, a3
.l260_4:
    sw zero, 0(a1)
    addi a1, a1, 4
    bne a1, a3, .l260_4
.l260_3:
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
    bltz s4, .l261_0
    mv a0, s3
    mv a1, s4
    j .l261_1
.l261_0:
    neg a1, s4
    mv a0, s1
.l261_1:
    call __lasm_raise
    lw a2, 0(s1)
    lw a0, 0(s3)
    mv a1, a2
    blt a0, a2, .l261_2
    mv a1, a0
.l261_2:
    add a0, s4, s5
.l261_3:
    addi a3, a2, 1
    sw a3, 0(s1)
    slli a2, a2, 2
    add a2, s1, a2
    sw zero, 4(a2)
    lw a2, 0(s1)
    bge a1, a2, .l261_3
    j .l261_4
.l261_5:
    addi a3, a2, 1
    sw a3, 0(s3)
    slli a2, a2, 2
    add a2, s3, a2
    sw zero, 4(a2)
.l261_4:
    lw a2, 0(s3)
    bge a1, a2, .l261_5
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
.l261_6:
    addi a7, a7, -1
    bge t0, a7, .l261_7
    lw a3, 0(t1)
    lw a6, 0(t2)
    addi t2, t2, -4
    addi t1, t1, -4
    beq a3, a6, .l261_6
    bgez a1, .l261_8
    j .l261_9
.l261_7:
    slli a6, a5, 2
    add a3, s1, a6
    lw a3, 4(a3)
    add a6, s3, a6
    lw a6, 4(a6)
    bltz a1, .l261_9
.l261_8:
    li t0, 0
    li t3, 0
    addi a7, s1, 4
    addi t1, s3, 4
    mv t2, a2
.l261_10:
    lw t4, 0(a7)
    bltu a3, a6, .l261_11
    lw t5, 0(t1)
    add t5, t3, t5
    sltu t3, t5, t3
    sltu t6, t4, t5
    add t3, t3, t6
    neg t3, t3
    sub t4, t4, t5
    srli t3, t3, 31
.l261_11:
    slli t5, t4, 1
    or t0, t5, t0
    sw t0, 0(a7)
    srli t0, t4, 31
    addi t2, t2, -1
    addi a7, a7, 4
    addi t1, t1, 4
    bnez t2, .l261_10
.l261_9:
    bgeu a3, a6, .l261_12
    addi a7, a1, 2
    add t2, s3, a4
    add t1, s1, a4
    li t0, 1
.l261_13:
    addi a7, a7, -1
    bge t0, a7, .l261_14
    lw a3, 0(t1)
    lw a6, 0(t2)
    addi t2, t2, -4
    addi t1, t1, -4
    beq a3, a6, .l261_13
    bgez a1, .l261_15
    j .l261_16
.l261_14:
    slli a6, a5, 2
    add a3, s1, a6
    lw a3, 4(a3)
    add a6, s3, a6
    lw a6, 4(a6)
    bltz a1, .l261_16
.l261_15:
    li t0, 0
    li t3, 0
    addi a7, s1, 4
    addi t1, s3, 4
    mv t2, a2
.l261_17:
    lw t4, 0(a7)
    bltu a3, a6, .l261_18
    lw t5, 0(t1)
    add t5, t3, t5
    sltu t3, t5, t3
    sltu t6, t4, t5
    add t3, t3, t6
    neg t3, t3
    sub t4, t4, t5
    srli t3, t3, 31
.l261_18:
    slli t5, t4, 1
    or t0, t5, t0
    sw t0, 0(a7)
    srli t0, t4, 31
    addi t2, t2, -1
    addi a7, a7, 4
    addi t1, t1, 4
    bnez t2, .l261_17
.l261_16:
    addi a0, a0, -1
.l261_12:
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
    bltz a6, .l261_19
    beqz a6, .l261_20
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
.l261_21:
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
.l261_22:
    addi s5, s5, -1
    bge t4, s5, .l261_23
    lw t5, 0(s4)
    lw t6, 0(s6)
    addi s6, s6, -4
    addi s4, s4, -4
    beq t5, t6, .l261_22
    bgez a1, .l261_24
    j .l261_25
.l261_23:
    lw t5, 0(t0)
    lw t6, 0(t2)
    bltz a1, .l261_25
.l261_24:
    li s5, 0
    li s8, 0
    mv s4, t1
    mv s6, a5
    mv s7, a2
.l261_26:
    lw s9, 0(s6)
    bltu t5, t6, .l261_27
    lw s10, 0(s4)
    add s10, s8, s10
    sltu s8, s10, s8
    sltu s11, s9, s10
    add s8, s8, s11
    neg s8, s8
    sub s9, s9, s10
    srli s8, s8, 31
.l261_27:
    slli s10, s9, 1
    or s5, s10, s5
    sw s5, 0(s6)
    srli s5, s9, 31
    addi s7, s7, -1
    addi s6, s6, 4
    addi s4, s4, 4
    bnez s7, .l261_26
.l261_25:
    sltu t5, t5, t6
    addi a7, a7, 1
    xori t5, t5, 1
    blt a7, a6, .l261_21
    j .l261_28
.l261_19:
    lui a0, %hi(__lasm_errno)
    li a1, 34
    sw a1, %lo(__lasm_errno)(a0)
    mv a0, a3
    j .l261_29
.l261_20:
    li t5, 1
.l261_28:
    li a2, 0
    bltz a1, .l261_30
    addi a1, a1, 1
    addi s1, s1, 4
.l261_31:
    lw a4, 0(s1)
    or a2, a4, a2
    addi a1, a1, -1
    addi s1, s1, 4
    bnez a1, .l261_31
.l261_30:
    bge a0, a3, .l261_32
    or a1, t5, a2
    beqz a1, .l261_33
    lui a1, %hi(__lasm_errno)
    li a4, 34
    sw a4, %lo(__lasm_errno)(a1)
.l261_32:
    beqz t5, .l261_33
    bnez a2, .l261_34
    lbu a1, 0(s2)
    andi a1, a1, 1
    beqz a1, .l261_33
.l261_34:
    li a2, 3
    mv a1, s2
.l261_35:
    lw a5, 0(a1)
    addi a5, a5, 1
    sw a5, 0(a1)
    bnez a5, .l261_33
    mv a4, a2
    addi a2, a2, -1
    addi a1, a1, 4
    bnez a4, .l261_35
.l261_33:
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
    bge a4, a1, .l261_36
    lui a0, %hi(__lasm_errno)
    li a1, 34
    sw a1, %lo(__lasm_errno)(a0)
    lui a0, 524288
    addi a0, a0, -1
    j .l261_29
.l261_36:
    bge a0, a3, .l261_29
    lw a0, 4(s0)
.l261_29:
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
    bgeu a0, a1, .l262_0
    lbu a2, 0(a0)
    addi a2, a2, -45
    seqz a2, a2
    sw a2, 4(s0)
    lbu a2, 0(a0)
    li a3, 43
    beq a2, a3, .l262_1
    li a3, 45
    bne a2, a3, .l262_2
.l262_1:
    addi a0, a0, 1
    j .l262_2
.l262_0:
    sw zero, 4(s0)
.l262_2:
    li a5, 0
    lui a2, 1
    addi a2, a2, 1112
    add a2, sp, a2
    sub a3, a1, a0
    sltu a4, a1, a3
    addi a4, a4, -1
    and a4, a4, a3
    li t0, 105
    lui a6, %hi(.l262_3)
    addi a6, a6, %lo(.l262_3)
    li a7, 8
.l262_4:
    beq a4, a5, .l262_5
    add t1, a0, a5
    lbu t1, 0(t1)
    addi t2, t1, -65
    sltiu t2, t2, 26
    slli t2, t2, 5
    add t1, t1, t2
    andi t0, t0, 255
    bne t1, t0, .l262_6
    add t0, a6, a5
    lbu t0, 1(t0)
    addi t1, a5, 1
    mv a5, t1
    bne t1, a7, .l262_4
    li a1, 2
    sw a1, 0(s0)
    j .l262_7
.l262_5:
    mv a5, a4
.l262_6:
    li a6, 2
    bgeu a6, a5, .l262_8
    sw a6, 0(s0)
    li a2, 8
    li a1, 3
    bne a5, a2, .l262_9
.l262_7:
    li a1, 8
.l262_9:
    add a0, a0, a1
.l262_10:
    sw a0, 28(s0)
.l262_11:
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
.l262_8:
    li a5, 0
    li t0, 110
    lui a6, %hi(.l262_12)
    addi a6, a6, %lo(.l262_12)
    li a7, 3
.l262_13:
    beq a4, a5, .l262_14
    add t1, a0, a5
    lbu t1, 0(t1)
    addi t2, t1, -65
    sltiu t2, t2, 26
    slli t2, t2, 5
    add t1, t1, t2
    andi t0, t0, 255
    bne t1, t0, .l262_15
    add t0, a6, a5
    lbu t0, 1(t0)
    addi t1, a5, 1
    mv a5, t1
    bne t1, a7, .l262_13
    j .l262_16
.l262_15:
    mv a4, a5
.l262_14:
    li a5, 3
    bne a4, a5, .l262_17
.l262_16:
    li a2, 3
    sw a2, 0(s0)
    addi a2, a0, 3
    sw a2, 28(s0)
    bgeu a2, a1, .l262_11
    lbu a2, 3(a0)
    li a4, 40
    bne a2, a4, .l262_11
    addi a2, a0, 4
    bgeu a2, a1, .l262_11
    addi a0, a0, 5
    addi a3, a3, -4
    li a1, 95
    li a2, 10
    li a4, 25
.l262_18:
    lbu a5, -1(a0)
    beq a5, a1, .l262_19
    addi a6, a5, -48
    bltu a6, a2, .l262_19
    addi a6, a5, -65
    sltiu a6, a6, 26
    slli a6, a6, 5
    add a6, a5, a6
    addi a6, a6, -97
    bltu a4, a6, .l262_20
.l262_19:
    addi a3, a3, -1
    addi a0, a0, 1
    bnez a3, .l262_18
    j .l262_11
.l262_17:
    bgeu a0, a1, .l262_21
    lbu a3, 0(a0)
    li a4, 48
    bne a3, a4, .l262_21
    addi a3, a0, 1
    bgeu a3, a1, .l262_22
    lbu a3, 0(a3)
    j .l262_23
.l262_22:
    li a3, 0
.l262_23:
    addi a4, a3, -65
    sltiu a4, a4, 26
    slli a4, a4, 5
    add a3, a3, a4
    li a4, 120
    bne a3, a4, .l262_21
    addi a3, a0, 2
    bgeu a3, a1, .l262_24
    lbu a4, 2(a0)
    andi a4, a4, 255
    addi a4, a4, -46
    seqz a4, a4
    add a3, a3, a4
    bgeu a3, a1, .l262_24
    lbu a3, 0(a3)
    addi a4, a3, -48
    li a5, 10
    bgeu a4, a5, .l262_25
    j .l262_26
.l262_21:
    li a3, 0
.l262_27:
    sw zero, 0(a2)
    li t2, 10
    beqz a3, .l262_28
    li a6, 16
    lui t3, 65536
    j .l262_29
.l262_28:
    lui a4, 244141
    addi t3, a4, -1536
    li a6, 10
.l262_29:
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
    bltu a0, a1, .l262_30
.l262_31:
    li s6, 0
    snez s7, t6
.l262_32:
    beqz a3, .l262_33
    addi s8, s6, -65
    sltiu s8, s8, 26
    slli s8, s8, 5
    add s6, s6, s8
    addi s8, s6, -97
    bltu s4, s8, .l262_33
    addi s8, s6, -87
.l262_34:
    or s5, s8, a5
    seqz s5, s5
    addi a5, a5, 1
    addi s5, s5, -1
    and s6, s5, a5
    blt s6, t5, .l262_35
    or a7, s8, a7
    xori s5, s7, 1
    add a4, a4, s5
.l262_36:
    li s5, 1
    j .l262_37
.l262_35:
    sub a4, a4, t6
    mul t1, t1, a6
    add t1, s8, t1
    mul s3, s3, a6
    li s5, 1
    bne s3, t3, .l262_38
    lw s5, 0(a2)
    slli a5, s5, 2
    blez s5, .l262_39
    li s8, 0
    add s3, t0, a5
    mv s7, t0
.l262_40:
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
    bne s7, s3, .l262_40
    j .l262_41
.l262_38:
    mv a5, s6
    j .l262_37
.l262_39:
    li s9, 0
.l262_41:
    or s7, t1, s9
    li s3, 1
    beqz s7, .l262_42
    addi s5, s5, 1
    sw s5, 0(a2)
    add a5, s2, a5
    sw t1, 4(a5)
    mv a5, s6
    li s5, 1
    li t1, 0
    j .l262_37
.l262_42:
    li t1, 0
    mv a5, s6
    j .l262_36
.l262_30:
    lbu s6, 0(a0)
    bne s6, t4, .l262_43
    bnez t6, .l262_43
    li t6, 1
.l262_37:
    addi a0, a0, 1
    bgeu a0, a1, .l262_31
    j .l262_30
.l262_43:
    addi s8, s6, -48
    snez s7, t6
    bgeu s8, t2, .l262_32
    j .l262_34
.l262_33:
    beqz s5, .l262_11
    li t2, 1
    beq s3, t2, .l262_44
    lw t3, 0(a2)
    slli t2, t3, 2
    blez t3, .l262_45
    li t5, 0
    add t4, t0, t2
    li t6, 0
.l262_46:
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
    bne t0, t4, .l262_46
    j .l262_47
.l262_45:
    li t6, 0
.l262_47:
    or t0, t1, t6
    beqz t0, .l262_44
    addi t3, t3, 1
    sw t3, 0(a2)
    lui t0, 1
    addi t0, t0, 1112
    add t0, sp, t0
    add t0, t0, t2
    sw t1, 4(t0)
.l262_44:
    beqz a7, .l262_48
    lw t0, 0(a2)
    slli a7, t0, 2
    blez t0, .l262_49
    li t4, 0
    lui t1, 1
    addi t1, t1, 1116
    add t2, sp, t1
    add t3, t2, a7
    li t1, 1
.l262_50:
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
    bne t2, t3, .l262_50
    bnez t1, .l262_51
    j .l262_52
.l262_49:
    li t1, 1
.l262_51:
    addi t0, t0, 1
    sw t0, 0(a2)
    lui a6, 1
    addi a6, a6, 1112
    add a6, sp, a6
    add a6, a6, a7
    sw t1, 4(a6)
.l262_52:
    addi a4, a4, -1
.l262_48:
    sw a0, 28(s0)
    bgeu a0, a1, .l262_53
    lbu a6, 0(a0)
    j .l262_54
.l262_53:
    li a6, 0
.l262_54:
    addi a7, a6, -65
    sltiu a7, a7, 26
    slli a7, a7, 5
    add a6, a6, a7
    li a7, 101
    beqz a3, .l262_55
    li a7, 112
.l262_55:
    bne a6, a7, .l262_56
    addi a7, a0, 1
    bgeu a7, a1, .l262_57
    lbu a6, 0(a7)
    li t0, 45
    beq a6, t0, .l262_58
    li t0, 43
    bne a6, t0, .l262_57
.l262_58:
    addi a6, a6, -45
    seqz a6, a6
    addi a7, a0, 2
    j .l262_59
.l262_56:
    li s2, 0
    j .l262_60
.l262_57:
    li a6, 0
.l262_59:
    bgeu a7, a1, .l262_61
    lbu t1, 0(a7)
    addi a0, t1, -58
    li s2, 0
    li t0, -10
    bltu a0, t0, .l262_62
    not t2, a7
    add t2, t2, a1
    li t3, 10
    lui t4, 24414
    addi t4, t4, 256
    li t5, 9
.l262_63:
    bge s2, t4, .l262_64
    mul t6, s2, t3
    add t1, t6, t1
    addi s2, t1, -48
.l262_64:
    beqz t2, .l262_65
    addi a7, a7, 1
    lbu t1, 0(a7)
    addi t6, t1, -48
    addi t2, t2, -1
    bgeu t5, t6, .l262_63
.l262_62:
    mv a1, a7
    bltu a0, t0, .l262_66
.l262_65:
    sw a1, 28(s0)
    j .l262_66
.l262_61:
    li s2, 0
.l262_66:
    beqz a6, .l262_60
    neg s2, s2
.l262_60:
    lw a1, 4(s1)
    li a0, 1
    sw a0, 0(s0)
    sw a1, 8(s0)
    lw a1, 0(a2)
    sw zero, 24(s0)
    sw zero, 20(s0)
    sw zero, 16(s0)
    sw zero, 12(s0)
    beqz a1, .l262_11
    sw a0, 8(sp)
    sw a0, 4(sp)
    slli a0, a3, 1
    sll a0, a4, a0
    add s2, s2, a0
    srai a1, s2, 31
    mv a0, s2
    beqz a3, .l262_67
    srli a0, a1, 30
    add a0, s2, a0
    srai a0, a0, 2
.l262_67:
    lw a2, 8(s1)
    add a5, a0, a5
    lui a0, 349525
    addi a0, a0, 1366
    mulh a2, a2, a0
    srli a4, a2, 31
    add a2, a2, a4
    bge a2, a5, .l262_68
    lui a0, %hi(__lasm_errno)
    li a1, 34
    sw a1, %lo(__lasm_errno)(a0)
    lui a0, 524288
    addi a0, a0, -1
    j .l262_69
.l262_68:
    lw a2, 4(s1)
    mulh a0, a2, a0
    srli a2, a0, 31
    add a0, a0, a2
    addi a0, a0, -20
    bge a5, a0, .l262_70
    lui a0, %hi(__lasm_errno)
    li a1, 34
    sw a1, %lo(__lasm_errno)(a0)
    j .l262_11
.l262_20:
    li a1, 41
    beq a5, a1, .l262_10
    j .l262_11
.l262_70:
    addi s3, s0, 12
    bnez a3, .l262_71
    beqz s2, .l262_71
    lui a0, 1
    addi a0, a0, 1112
    add a0, sp, a0
    bgtz s2, .l262_72
    addi a0, sp, 4
.l262_72:
    xor a2, s2, a1
    sub a1, a2, a1
    call __lasm_fives
.l262_71:
    lui a0, 1
    addi a0, a0, 1112
    add a0, sp, a0
    addi a1, sp, 4
    mv a2, s2
    mv a3, s1
    mv a4, s3
    call __lasm_round
.l262_69:
    sw a0, 8(s0)
    j .l262_11
.l262_24:
    li a3, 0
.l262_25:
    addi a4, a3, -65
    sltiu a4, a4, 26
    slli a4, a4, 5
    add a3, a3, a4
    addi a4, a3, -97
    sltiu a4, a4, 6
    addi a3, a3, -87
    addi a4, a4, -1
    or a4, a4, a3
.l262_26:
    not a4, a4
    srli a3, a4, 31
    srli a4, a4, 30
    andi a4, a4, 2
    add a0, a0, a4
    j .l262_27
    .section .rodata
.l262_3:
    .asciz "infinity"
.l262_12:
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
.l263_0:
    lbu a0, 1(s2)
    addi s2, s2, 1
    call isspace
    bnez a0, .l263_0
    lui a0, %hi(__lasm_formats)
    addi a2, a0, %lo(__lasm_formats)
    li a1, -1
    mv a3, sp
    mv a0, s2
    call __lasm_read
    lw a1, 0(sp)
    beqz s0, .l263_1
    beqz a1, .l263_2
    lw s1, 28(sp)
.l263_2:
    sw s1, 0(s0)
.l263_1:
    li a2, 1
    lui a0, 522240
    blt a2, a1, .l263_3
    beqz a1, .l263_4
    li a2, 1
    bne a1, a2, .l263_5
    lw a1, 8(sp)
    lui a2, 524288
    addi a2, a2, -1
    beq a1, a2, .l263_6
    lw a0, 12(sp)
    slli a1, a1, 23
    lui a2, 258048
    add a0, a0, a2
    add a0, a1, a0
    j .l263_6
.l263_3:
    li a2, 2
    beq a1, a2, .l263_6
    li a0, 3
    bne a1, a0, .l263_5
    lui a0, 523264
    j .l263_6
.l263_5:
    li a0, 0
.l263_6:
    lw a1, 4(sp)
    slli a1, a1, 31
    or a0, a1, a0
    fmv.w.x fa0, a0
.l263_7:
    lw ra, 44(sp)
    lw s0, 40(sp)
    lw s1, 36(sp)
    lw s2, 32(sp)
    addi sp, sp, 48
    ret
.l263_4:
    fmv.w.x fa0, zero
    j .l263_7

strtof.ilp32:
    addi sp, sp, -48
    sw ra, 44(sp)
    sw s0, 40(sp)
    sw s1, 36(sp)
    sw s2, 32(sp)
    mv s0, a1
    mv s1, a0
    addi s2, a0, -1
.l264_0:
    lbu a0, 1(s2)
    addi s2, s2, 1
    call isspace
    bnez a0, .l264_0
    lui a0, %hi(__lasm_formats)
    addi a2, a0, %lo(__lasm_formats)
    li a1, -1
    mv a3, sp
    mv a0, s2
    call __lasm_read
    lw a1, 0(sp)
    beqz s0, .l264_1
    beqz a1, .l264_2
    lw s1, 28(sp)
.l264_2:
    sw s1, 0(s0)
.l264_1:
    li a2, 1
    lui a0, 522240
    blt a2, a1, .l264_3
    beqz a1, .l264_4
    li a2, 1
    bne a1, a2, .l264_5
    lw a1, 8(sp)
    lui a2, 524288
    addi a2, a2, -1
    beq a1, a2, .l264_6
    lw a0, 12(sp)
    slli a1, a1, 23
    lui a2, 258048
    add a0, a0, a2
    add a0, a1, a0
    j .l264_6
.l264_3:
    li a2, 2
    beq a1, a2, .l264_6
    li a0, 3
    bne a1, a0, .l264_5
    lui a0, 523264
    j .l264_6
.l264_5:
    li a0, 0
.l264_6:
    lw a1, 4(sp)
    slli a1, a1, 31
    or a0, a1, a0
    fmv.w.x fa5, a0
.l264_7:
    fmv.x.w a0, fa5
    lw ra, 44(sp)
    lw s0, 40(sp)
    lw s1, 36(sp)
    lw s2, 32(sp)
    addi sp, sp, 48
    ret
.l264_4:
    fmv.w.x fa5, zero
    j .l264_7

strtod:
    addi sp, sp, -48
    sw ra, 44(sp)
    sw s0, 40(sp)
    sw s1, 36(sp)
    sw s2, 32(sp)
    mv s0, a1
    mv s1, a0
    addi s2, a0, -1
.l265_0:
    lbu a0, 1(s2)
    addi s2, s2, 1
    call isspace
    bnez a0, .l265_0
    lui a0, %hi(__lasm_formats+12)
    addi a2, a0, %lo(__lasm_formats+12)
    li a1, -1
    mv a3, sp
    mv a0, s2
    call __lasm_read
    lw a1, 0(sp)
    beqz s0, .l265_1
    beqz a1, .l265_2
    lw s1, 28(sp)
.l265_2:
    sw s1, 0(s0)
.l265_1:
    lui a0, 524032
    li a2, 1
    fcvt.d.w fa0, zero
    blt a2, a1, .l265_3
    beqz a1, .l265_4
    li a2, 1
    bne a1, a2, .l265_5
    lw a2, 8(sp)
    lui a1, 524288
    addi a1, a1, -1
    beq a2, a1, .l265_6
    lw a0, 16(sp)
    lw a1, 12(sp)
    addi a2, a2, 1022
    slli a2, a2, 20
    add a0, a0, a2
    j .l265_7
.l265_3:
    li a2, 2
    beq a1, a2, .l265_6
    li a0, 3
    bne a1, a0, .l265_5
    li a1, 0
    lui a0, 524160
    j .l265_7
.l265_6:
    li a1, 0
    j .l265_7
.l265_5:
    li a1, 0
    li a0, 0
.l265_7:
    lw a2, 4(sp)
    slli a2, a2, 31
    or a0, a2, a0
    fmvp.d.x fa0, a1, a0
.l265_4:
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
.l266_0:
    lbu a0, 1(s2)
    addi s2, s2, 1
    call isspace
    bnez a0, .l266_0
    lui a0, %hi(__lasm_formats+12)
    addi a2, a0, %lo(__lasm_formats+12)
    li a1, -1
    mv a3, sp
    mv a0, s2
    call __lasm_read
    lw a1, 0(sp)
    beqz s0, .l266_1
    beqz a1, .l266_2
    lw s1, 28(sp)
.l266_2:
    sw s1, 0(s0)
.l266_1:
    lui a0, 524032
    li a2, 1
    fcvt.d.w fa5, zero
    blt a2, a1, .l266_3
    beqz a1, .l266_4
    li a2, 1
    bne a1, a2, .l266_5
    lw a2, 8(sp)
    lui a1, 524288
    addi a1, a1, -1
    beq a2, a1, .l266_6
    lw a0, 16(sp)
    lw a1, 12(sp)
    addi a2, a2, 1022
    slli a2, a2, 20
    add a0, a0, a2
    j .l266_7
.l266_3:
    li a2, 2
    beq a1, a2, .l266_6
    li a0, 3
    bne a1, a0, .l266_5
    li a1, 0
    lui a0, 524160
    j .l266_7
.l266_6:
    li a1, 0
    j .l266_7
.l266_5:
    li a1, 0
    li a0, 0
.l266_7:
    lw a2, 4(sp)
    slli a2, a2, 31
    or a0, a2, a0
    fmvp.d.x fa5, a1, a0
.l266_4:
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
.l267_0:
    lbu a0, 1(s3)
    addi s3, s3, 1
    call isspace
    bnez a0, .l267_0
    lui a0, %hi(__lasm_formats+24)
    addi a2, a0, %lo(__lasm_formats+24)
    li a1, -1
    mv a3, sp
    mv a0, s3
    call __lasm_read
    lw a0, 0(sp)
    beqz s1, .l267_1
    beqz a0, .l267_2
    lw s2, 28(sp)
.l267_2:
    sw s2, 0(s1)
.l267_1:
    beqz a0, .l267_3
    sw zero, 44(sp)
    sw zero, 40(sp)
    sw zero, 36(sp)
    li a1, 1
    sw zero, 32(sp)
    bne a0, a1, .l267_4
    lw a2, 8(sp)
    lui a3, 524288
    addi a3, a3, -1
    bne a2, a3, .l267_5
    lui a1, 524272
    beq a2, a3, .l267_4
.l267_6:
    addi a0, sp, 12
    addi a2, sp, 32
    addi a3, sp, 24
.l267_7:
    lw a4, 0(a0)
    sw a4, 0(a2)
    addi a0, a0, 4
    addi a2, a2, 4
    bne a0, a3, .l267_7
    lw a0, 24(sp)
    add a1, a0, a1
    j .l267_8
.l267_3:
    li a2, 0
    li a3, 0
    li a1, 0
    j .l267_9
.l267_5:
    slli a1, a2, 16
    lui a4, 262112
    add a1, a1, a4
    bne a2, a3, .l267_6
.l267_4:
    li a2, 3
    lui a1, 524280
    beq a0, a2, .l267_8
    lui a1, 524272
.l267_8:
    lw a4, 4(sp)
    lw a0, 40(sp)
    lw a3, 36(sp)
    lw a2, 32(sp)
    slli a4, a4, 31
    or a1, a4, a1
.l267_9:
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
    beqz a1, .l269_0
    mv s2, a1
    lw a1, 20(s0)
    beqz a1, .l269_1
    lw a0, 4(s0)
    lw a2, 8(s0)
    bgeu a0, a2, .l269_2
    lw a1, 0(s0)
    add a0, a1, a0
    lbu a0, 0(a0)
    j .l269_3
.l269_1:
    lw a0, 0(s0)
    lw a1, 4(s0)
    add a0, a0, a1
    lbu a0, 0(a0)
    bnez a0, .l269_3
    j .l269_4
.l269_2:
    mv a0, s0
    jalr a1
    bltz a0, .l269_4
.l269_3:
    addi a1, a0, -65
    sltiu a1, a1, 26
    slli a1, a1, 5
    add a0, a0, a1
    li a1, 45
    beq a0, a1, .l269_5
    li a1, 43
    bne a0, a1, .l269_6
.l269_5:
    lw a0, 4(s0)
    addi a0, a0, 1
    addi s3, s2, -1
    sw a0, 4(s0)
    beqz s3, .l269_0
    lw a1, 20(s0)
    beqz a1, .l269_7
    lw a2, 8(s0)
    bgeu a0, a2, .l269_8
    lw a1, 0(s0)
    add a0, a1, a0
    lbu a0, 0(a0)
    j .l269_9
.l269_0:
    li s2, 0
.l269_4:
    li s1, 0
.l269_10:
    li s8, 0
    neg s2, s2
    li s3, 10
    li s6, 46
    li s7, 6
    beqz s2, .l269_11
.l269_12:
    lw a1, 20(s0)
    beqz a1, .l269_13
    lw a0, 4(s0)
    lw a2, 8(s0)
    bgeu a0, a2, .l269_14
    lw a1, 0(s0)
    add a0, a1, a0
    lbu a0, 0(a0)
    j .l269_15
.l269_11:
    li a0, 0
    j .l269_15
.l269_13:
    lw a0, 0(s0)
    lw a1, 4(s0)
    add a0, a0, a1
    lbu a0, 0(a0)
    bnez a0, .l269_15
    j .l269_16
.l269_14:
    mv a0, s0
    jalr a1
    bltz a0, .l269_17
.l269_15:
    addi a1, a0, -65
    sltiu a1, a1, 26
    slli a1, a1, 5
    add a0, a0, a1
    addi a1, a0, -48
    bltu a1, s3, .l269_18
.l269_16:
    bnez s5, .l269_19
.l269_20:
    addi a1, a0, -65
    sltiu a1, a1, 26
    slli a1, a1, 5
    add a1, a0, a1
    addi a1, a1, -97
    bgeu a1, s7, .l269_19
.l269_18:
    li s1, 1
    mv a1, s8
    j .l269_21
.l269_17:
    li a0, 0
    beqz s5, .l269_20
.l269_19:
    bne a0, s6, .l269_22
    li a1, 1
    bnez s8, .l269_22
.l269_21:
    lw a0, 4(s0)
    addi a0, a0, 1
    sw a0, 4(s0)
    addi s2, s2, 1
    mv s8, a1
    bnez s2, .l269_12
    j .l269_11
.l269_22:
    beqz s1, .l269_23
    bne a0, s4, .l269_23
    lw a0, 4(s0)
    addi a0, a0, 1
    li a1, -1
    sw a0, 4(s0)
    beq s2, a1, .l269_24
    lw a1, 20(s0)
    not s3, s2
    beqz a1, .l269_25
    lw a2, 8(s0)
    bgeu a0, a2, .l269_26
    lw a1, 0(s0)
    add a0, a1, a0
    lbu a0, 0(a0)
    j .l269_27
.l269_24:
    li s3, 0
    j .l269_28
.l269_6:
    mv s3, s2
    j .l269_29
.l269_25:
    lw a1, 0(s0)
    add a0, a1, a0
    lbu a0, 0(a0)
    bnez a0, .l269_27
    j .l269_28
.l269_26:
    mv a0, s0
    jalr a1
    bltz a0, .l269_28
.l269_27:
    addi a1, a0, -65
    sltiu a1, a1, 26
    slli a1, a1, 5
    add a0, a0, a1
    li a1, 43
    beq a0, a1, .l269_30
    li a1, 45
    bne a0, a1, .l269_28
.l269_30:
    lw a0, 4(s0)
    addi a0, a0, 1
    sw a0, 4(s0)
    li a0, -2
    sub s3, a0, s2
.l269_28:
    li s2, 9
    beqz s3, .l269_31
.l269_32:
    lw a1, 20(s0)
    beqz a1, .l269_33
    lw a0, 4(s0)
    lw a2, 8(s0)
    bgeu a0, a2, .l269_34
    lw a1, 0(s0)
    add a0, a1, a0
    lbu a0, 0(a0)
    j .l269_35
.l269_31:
    li a0, 0
    j .l269_35
.l269_33:
    lw a0, 0(s0)
    lw a1, 4(s0)
    add a0, a0, a1
    lbu a0, 0(a0)
    bnez a0, .l269_35
    j .l269_23
.l269_34:
    mv a0, s0
    jalr a1
    bltz a0, .l269_23
.l269_35:
    addi a1, a0, -65
    sltiu a1, a1, 26
    slli a1, a1, 5
    add a0, a0, a1
    addi a0, a0, -48
    bltu s2, a0, .l269_23
    lw a0, 4(s0)
    addi a0, a0, 1
    sw a0, 4(s0)
    addi s3, s3, -1
    bnez s3, .l269_32
    j .l269_31
.l269_7:
    lw a1, 0(s0)
    add a0, a1, a0
    lbu a0, 0(a0)
    bnez a0, .l269_9
    j .l269_36
.l269_8:
    mv a0, s0
    jalr a1
    bltz a0, .l269_36
.l269_9:
    addi a1, a0, -65
    sltiu a1, a1, 26
    slli a1, a1, 5
    add a0, a0, a1
.l269_29:
    li a1, 48
    beq a0, a1, .l269_37
    li s2, 110
    beq a0, s2, .l269_38
    li s6, 105
    bne a0, s6, .l269_36
    addi s2, s3, -3
    lui a0, %hi(.l269_39+1)
    addi s1, a0, %lo(.l269_39+1)
    li s4, 3
    li s5, 3
.l269_40:
    add a0, s3, s5
    bne a0, s4, .l269_41
    li a0, 0
    j .l269_42
.l269_41:
    lw a1, 20(s0)
    beqz a1, .l269_43
    lw a0, 4(s0)
    lw a2, 8(s0)
    bgeu a0, a2, .l269_44
    lw a1, 0(s0)
    add a0, a1, a0
    lbu a0, 0(a0)
    j .l269_42
.l269_43:
    lw a0, 0(s0)
    lw a1, 4(s0)
    add a0, a0, a1
    lbu a0, 0(a0)
    bnez a0, .l269_42
    j .l269_45
.l269_44:
    mv a0, s0
    jalr a1
    bltz a0, .l269_46
.l269_42:
    addi a1, a0, -65
    sltiu a1, a1, 26
    slli a1, a1, 5
    add a0, a0, a1
.l269_45:
    andi a1, s6, 255
    bne a0, a1, .l269_47
    lw a0, 4(s0)
    addi a0, a0, 1
    sw a0, 4(s0)
    lbu s6, 0(s1)
    addi s5, s5, -1
    addi s1, s1, 1
    bnez s5, .l269_40
    j .l269_48
.l269_46:
    li a0, 0
    j .l269_45
.l269_36:
    li s1, 0
    mv s2, s3
    j .l269_10
.l269_38:
    li s4, 0
    li s1, 0
    addi s5, s3, -3
    lui a0, %hi(.l269_49+1)
    addi s6, a0, %lo(.l269_49+1)
    li s7, -3
.l269_50:
    add s8, s3, s4
    beqz s8, .l269_51
    lw a1, 20(s0)
    beqz a1, .l269_52
    lw a0, 4(s0)
    lw a2, 8(s0)
    bgeu a0, a2, .l269_53
    lw a1, 0(s0)
    add a0, a1, a0
    lbu a0, 0(a0)
    j .l269_54
.l269_51:
    li a0, 0
    j .l269_54
.l269_52:
    lw a0, 0(s0)
    lw a1, 4(s0)
    add a0, a0, a1
    lbu a0, 0(a0)
    bnez a0, .l269_54
    j .l269_55
.l269_53:
    mv a0, s0
    jalr a1
    bltz a0, .l269_56
.l269_54:
    addi a1, a0, -65
    sltiu a1, a1, 26
    slli a1, a1, 5
    add a0, a0, a1
.l269_55:
    andi a1, s2, 255
    bne a0, a1, .l269_57
    lw a0, 4(s0)
    addi a0, a0, 1
    sw a0, 4(s0)
    lbu s2, 0(s6)
    seqz s1, s2
    addi s4, s4, -1
    addi s6, s6, 1
    bne s4, s7, .l269_50
    j .l269_58
.l269_56:
    li a0, 0
    j .l269_55
.l269_37:
    lw a0, 4(s0)
    addi a0, a0, 1
    addi s2, s3, -1
    sw a0, 4(s0)
    beqz s2, .l269_59
    lw a1, 20(s0)
    beqz a1, .l269_60
    lw a2, 8(s0)
    bgeu a0, a2, .l269_61
    lw a1, 0(s0)
    add a0, a1, a0
    lbu a0, 0(a0)
    j .l269_62
.l269_47:
    li s1, 0
    j .l269_23
.l269_58:
    mv s8, s5
.l269_57:
    sltiu a0, s8, -1
    and s1, s1, a0
.l269_23:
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
.l269_48:
    li a1, 2
    li s1, 0
    beq s3, a1, .l269_23
    li a1, 3
    beq s3, a1, .l269_63
    lw a1, 20(s0)
    beqz a1, .l269_64
    lw a2, 8(s0)
    bgeu a0, a2, .l269_65
    lw a1, 0(s0)
    add a0, a1, a0
    lbu s1, 0(a0)
    j .l269_63
.l269_59:
    li a0, 0
    j .l269_62
.l269_60:
    lw a1, 0(s0)
    add a0, a1, a0
    lbu a0, 0(a0)
    beqz a0, .l269_66
.l269_62:
    addi a1, a0, -65
    sltiu a1, a1, 26
    slli a1, a1, 5
    add a0, a0, a1
    li s5, 1
    li a1, 120
    li s1, 1
    bne a0, a1, .l269_10
    lw a0, 4(s0)
    li s5, 0
    li s1, 0
    addi a0, a0, 1
    sw a0, 4(s0)
    addi s2, s3, -2
    li s4, 112
    j .l269_10
.l269_61:
    mv a0, s0
    jalr a1
    bgez a0, .l269_62
.l269_66:
    li s5, 1
    li s1, 1
    j .l269_10
.l269_64:
    lw a1, 0(s0)
    add a0, a1, a0
    lbu s1, 0(a0)
    beqz s1, .l269_67
.l269_63:
    addi a0, s1, -65
    sltiu a0, a0, 26
    slli a0, a0, 5
    add a0, s1, a0
    li s4, 105
    li s1, 1
    bne a0, s4, .l269_23
    li s5, 0
    li s1, 0
    addi s3, s3, -8
    lui a0, %hi(.l269_68+1)
    addi s6, a0, %lo(.l269_68+1)
    li s7, -5
.l269_69:
    add s8, s2, s5
    beqz s8, .l269_70
    lw a1, 20(s0)
    beqz a1, .l269_71
    lw a0, 4(s0)
    lw a2, 8(s0)
    bgeu a0, a2, .l269_72
    lw a1, 0(s0)
    add a0, a1, a0
    lbu a0, 0(a0)
    j .l269_73
.l269_70:
    li a0, 0
    j .l269_73
.l269_71:
    lw a0, 0(s0)
    lw a1, 4(s0)
    add a0, a0, a1
    lbu a0, 0(a0)
    bnez a0, .l269_73
    j .l269_74
.l269_72:
    mv a0, s0
    jalr a1
    bltz a0, .l269_75
.l269_73:
    addi a1, a0, -65
    sltiu a1, a1, 26
    slli a1, a1, 5
    add a0, a0, a1
.l269_74:
    andi a1, s4, 255
    bne a0, a1, .l269_57
    lw a0, 4(s0)
    addi a0, a0, 1
    sw a0, 4(s0)
    lbu s4, 0(s6)
    seqz s1, s4
    addi s5, s5, -1
    addi s6, s6, 1
    bne s5, s7, .l269_69
    j .l269_76
.l269_75:
    li a0, 0
    j .l269_74
.l269_76:
    mv s8, s3
    j .l269_57
.l269_65:
    mv a0, s0
    jalr a1
    mv s1, a0
    bgez a0, .l269_63
.l269_67:
    li s1, 1
    j .l269_23
    .section .rodata
.l269_39:
    .asciz "inf"
.l269_49:
    .asciz "nan"
.l269_68:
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
    beqz a1, .l270_0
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
.l270_1:
    andi a0, a1, 255
    call isspace
    beqz a0, .l270_2
.l270_3:
    lw a1, 20(s2)
    beqz a1, .l270_4
    lw a0, 4(s2)
    lw a2, 8(s2)
    bgeu a0, a2, .l270_5
    lw a1, 0(s2)
    add a0, a1, a0
    lbu a0, 0(a0)
    j .l270_6
.l270_4:
    lw a0, 0(s2)
    lw a1, 4(s2)
    add a0, a0, a1
    lbu a0, 0(a0)
    snez a1, a0
    addi a1, a1, -1
    or a0, a1, a0
    j .l270_6
.l270_5:
    mv a0, s2
    jalr a1
.l270_6:
    call isspace
    beqz a0, .l270_7
    lw a0, 4(s2)
    addi a0, a0, 1
    sw a0, 4(s2)
    j .l270_3
.l270_2:
    lbu a1, 0(s10)
    bne a1, s1, .l270_8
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
    bltu a2, a1, .l270_9
    mv a1, s1
    li a4, 76
    li a5, 104
    li a6, 106
    li a7, 108
    li t0, 113
    li t1, 116
    li t2, 122
.l270_10:
    mul a2, s4, s5
    add a2, a2, a0
    lbu a0, 1(a1)
    addi s1, a1, 1
    addi a3, a0, -48
    addi s4, a2, -48
    mv a1, s1
    bltu a3, s5, .l270_10
    j .l270_11
.l270_8:
    lw a2, 20(s2)
    beqz a2, .l270_12
    lw a0, 4(s2)
    lw a3, 8(s2)
    bgeu a0, a3, .l270_13
    lw a2, 0(s2)
    add a0, a2, a0
    lbu a0, 0(a0)
    beq a0, a1, .l270_14
    j .l270_15
.l270_9:
    li a4, 76
    li a5, 104
    li a6, 106
    li a7, 108
    li t0, 113
    li t1, 116
    li t2, 122
.l270_11:
    li s11, 0
    addi s3, s1, 1
    addi s1, s1, 2
    li s5, 4
.l270_16:
    andi a1, a0, 255
    blt s9, a1, .l270_17
    blt s0, a1, .l270_18
    beq a1, a4, .l270_19
    bne a1, a5, .l270_20
    srli a0, s5, 31
    add a0, s5, a0
    srai s5, a0, 1
    j .l270_21
.l270_17:
    bge s7, a1, .l270_22
    beq a1, t1, .l270_23
    bne a1, t2, .l270_20
.l270_23:
    li s5, 4
    j .l270_21
.l270_18:
    beq a1, a6, .l270_24
    bne a1, a7, .l270_20
    li s5, 4
    beqz s11, .l270_25
    li s5, 8
.l270_25:
    addi s11, s11, 1
    j .l270_21
.l270_22:
    bne a1, t0, .l270_26
.l270_24:
    li s5, 8
    j .l270_21
.l270_19:
    li s5, 16
.l270_21:
    lbu a0, 0(s3)
    addi s3, s3, 1
    addi s1, s1, 1
    j .l270_16
.l270_26:
    li a2, 110
    bne a1, a2, .l270_20
    addi s10, s3, -1
    li a0, 42
    bne s8, a0, .l270_27
    lw s3, 56(sp)
    j .l270_28
.l270_20:
    andi a0, a0, 239
    ori a2, a1, 32
    mv s6, a2
    sw a2, 60(sp)
    li a2, 67
    beq a0, a2, .l270_29
    sw a1, 60(sp)
.l270_29:
    li a1, 67
    bne a0, a1, .l270_30
    li s11, 1
.l270_30:
    li a0, 91
    lw a1, 60(sp)
    beq a1, a0, .l270_31
    li a0, 99
    lw a1, 60(sp)
    beq a1, a0, .l270_31
    j .l270_32
.l270_33:
    lw a0, 4(s2)
    addi a0, a0, 1
    sw a0, 4(s2)
.l270_32:
    lw a1, 20(s2)
    beqz a1, .l270_34
    lw a0, 4(s2)
    lw a2, 8(s2)
    bgeu a0, a2, .l270_35
    lw a1, 0(s2)
    add a0, a1, a0
    lbu a0, 0(a0)
    j .l270_36
.l270_34:
    lw a0, 0(s2)
    lw a1, 4(s2)
    add a0, a0, a1
    lbu a0, 0(a0)
    snez a1, a0
    addi a1, a1, -1
    or a0, a1, a0
    j .l270_36
.l270_35:
    mv a0, s2
    jalr a1
.l270_36:
    call isspace
    bnez a0, .l270_33
.l270_31:
    lw a1, 20(s2)
    beqz a1, .l270_37
    lw a0, 4(s2)
    lw a2, 8(s2)
    bgeu a0, a2, .l270_38
    lw a1, 0(s2)
    add a0, a1, a0
    lbu a0, 0(a0)
    j .l270_39
.l270_12:
    lw a0, 0(s2)
    lw a2, 4(s2)
    add a0, a0, a2
    lbu a0, 0(a0)
    snez a2, a0
    addi a2, a2, -1
    or a0, a2, a0
    beq a0, a1, .l270_14
    j .l270_15
.l270_13:
    mv a0, s2
    jalr a2
    lbu a1, 0(s10)
    bne a0, a1, .l270_15
.l270_14:
    lw a0, 4(s2)
    addi a0, a0, 1
    sw a0, 4(s2)
    j .l270_7
.l270_27:
    lw a2, 52(sp)
    lw a1, 0(a2)
    addi a0, a1, 4
    sw a0, 0(a2)
    lw a2, 24(s2)
    lw a0, 4(s2)
    lw s3, 56(sp)
    beqz a2, .l270_40
    beqz a0, .l270_40
    lw a2, 0(s2)
    add a3, a2, a0
.l270_41:
    lbu a4, 0(a2)
    andi a4, a4, 192
    addi a4, a4, -128
    seqz a4, a4
    addi a2, a2, 1
    sub a0, a0, a4
    bne a2, a3, .l270_41
.l270_40:
    lw a1, 0(a1)
    li a2, 8
    blt s5, a2, .l270_42
    li s5, 8
.l270_42:
    li a2, 2
    beq s5, a2, .l270_43
    li a2, 4
    beq s5, a2, .l270_44
    li a2, 8
    bne s5, a2, .l270_45
    sw zero, 4(a1)
.l270_44:
    sw a0, 0(a1)
    j .l270_28
.l270_37:
    lw a0, 0(s2)
    lw a1, 4(s2)
    add a0, a0, a1
    lbu a0, 0(a0)
    bnez a0, .l270_39
    j .l270_46
.l270_38:
    mv a0, s2
    jalr a1
    bltz a0, .l270_46
.l270_39:
    sw s10, 48(sp)
    li a2, 113
    addi s10, s3, -1
    li a1, 37
    lw a3, 60(sp)
    bne a3, a1, .l270_47
    li s1, 37
    bne a0, s1, .l270_48
    lw a0, 4(s2)
    addi a0, a0, 1
    sw a0, 4(s2)
    lw s3, 56(sp)
    j .l270_49
.l270_47:
    li a7, 1
    li a0, 99
    beq a3, a0, .l270_50
    lw a7, 40(sp)
.l270_50:
    beqz s4, .l270_51
    mv a7, s4
.l270_51:
    lw a3, 60(sp)
    addi a0, a3, -91
    li a1, 24
    bltu a1, a0, .l270_52
    lw a1, 44(sp)
    srl a0, a1, a0
    andi a0, a0, 1
    beqz a0, .l270_52
    li a0, 42
    bne s8, a0, .l270_53
    li s5, 0
    j .l270_54
.l270_53:
    lw a2, 52(sp)
    lw a0, 0(a2)
    addi a1, a0, 4
    sw a1, 0(a2)
    lw s5, 0(a0)
.l270_54:
    li a0, 91
    bne a3, a0, .l270_55
    lbu a0, 0(s3)
    addi a0, a0, -94
    seqz a0, a0
    add s10, s3, a0
    lbu a1, 0(s10)
    add a0, s1, a0
.l270_56:
    andi a1, a1, 255
    beqz a1, .l270_48
    lbu a1, 0(a0)
    addi s10, s10, 1
    addi a0, a0, 1
    li a2, 93
    bne a1, a2, .l270_56
.l270_55:
    sw zero, 68(sp)
    sw zero, 64(sp)
    li s4, 1
.l270_57:
    lw a1, 20(s2)
    beqz a1, .l270_58
    lw a0, 4(s2)
    lw a2, 8(s2)
    bgeu a0, a2, .l270_59
    lw a1, 0(s2)
    add a0, a1, a0
    lbu s6, 0(a0)
    j .l270_60
.l270_58:
    lw a0, 0(s2)
    lw a1, 4(s2)
    add a0, a0, a1
    lbu a0, 0(a0)
    snez a1, a0
    addi a1, a1, -1
    or s6, a1, a0
    j .l270_60
.l270_59:
    mv a0, s2
    mv s6, a7
    jalr a1
    mv a7, s6
    mv s6, a0
.l270_60:
    lw a0, 24(s2)
    beqz a0, .l270_61
    bltz s6, .l270_61
    andi a0, s6, 192
    li a1, 128
    bne a0, a1, .l270_62
    li s8, 0
    j .l270_63
.l270_61:
    bltz s6, .l270_64
.l270_62:
    beqz a7, .l270_64
    lw a1, 60(sp)
    bne a1, s7, .l270_65
    mv a0, s6
    mv s8, a7
    call isspace
    mv a7, s8
    li s8, -1
    beqz a0, .l270_63
    j .l270_64
.l270_65:
    li s8, -1
    li a0, 91
    bne a1, a0, .l270_63
    lbu a0, 0(s3)
    addi a1, a0, -94
    seqz a0, a1
    add a2, s3, a0
    bgeu a2, s10, .l270_66
    add a3, s1, a0
    mv a4, a2
.l270_67:
    lbu a5, 0(a4)
    li a6, 45
    bne a5, a6, .l270_68
    bgeu a2, a4, .l270_68
    bgeu a3, s10, .l270_68
    lbu a5, -1(a4)
    blt s6, a5, .l270_69
    lbu a5, 0(a3)
    bltu a5, s6, .l270_69
    j .l270_70
.l270_68:
    beq s6, a5, .l270_70
.l270_69:
    addi a4, a4, 1
    addi a3, a3, 1
    bltu a4, s10, .l270_67
.l270_66:
    beqz a0, .l270_64
.l270_63:
    beqz s5, .l270_71
    beqz s11, .l270_72
    mv s4, a7
    sb s6, 96(sp)
    addi a1, sp, 96
    li a2, 1
    addi a3, sp, 64
    mv a0, s5
    call mbrtowc
    li a1, -1
    beq a0, a1, .l270_73
    not a0, a0
    srli a0, a0, 29
    andi a0, a0, 4
    add s5, s5, a0
    mv a7, s4
    j .l270_71
.l270_72:
    addi a0, s5, 1
    sb s6, 0(s5)
    mv s5, a0
.l270_71:
    lw a0, 4(s2)
    li s4, 0
    add a7, s8, a7
    addi a0, a0, 1
    sw a0, 4(s2)
    j .l270_57
.l270_70:
    snez a0, a1
    bnez a0, .l270_63
.l270_64:
    andi a0, s4, 1
    li a1, 1
    beqz a0, .l270_74
    lw s3, 56(sp)
    mv a0, s3
    j .l270_75
.l270_43:
    sh a0, 0(a1)
    j .l270_28
.l270_45:
    sb a0, 0(a1)
    j .l270_28
.l270_52:
    addi a0, a3, -65
    li a1, 26
    mv s4, s6
    bltu a0, a1, .l270_76
    mv s4, a3
.l270_76:
    addi a0, s4, -97
    lw s3, 56(sp)
    li a1, 23
    bltu a1, a0, .l270_77
    lw a1, 36(sp)
    srl a1, a1, a0
    andi a1, a1, 1
    beqz a1, .l270_78
    li a0, 112
    bne s4, a0, .l270_79
    li s5, 4
.l270_79:
    lw a1, 20(s2)
    sw s8, 12(sp)
    beqz a1, .l270_80
    lw a0, 4(s2)
    lw a2, 8(s2)
    bgeu a0, a2, .l270_81
    lw a1, 0(s2)
    add a0, a1, a0
    lbu a0, 0(a0)
    j .l270_82
.l270_74:
    lw s3, 56(sp)
    li a0, 99
    lw a1, 60(sp)
    beq a1, a0, .l270_83
    beqz s5, .l270_83
    beqz s11, .l270_84
    sw zero, 0(s5)
    j .l270_83
.l270_73:
    lw s3, 56(sp)
    snez a0, s3
    addi a0, a0, -1
    or a0, a0, s3
    li a1, 1
    j .l270_75
.l270_78:
    srl a0, a2, a0
    andi a0, a0, 1
    beqz a0, .l270_77
    lw s1, 4(s2)
    mv a0, s2
    mv a1, a7
    call __lasm_float_text
    beqz a0, .l270_77
    li a0, 42
    beq s8, a0, .l270_28
    li a0, 16
    bne s5, a0, .l270_85
    li a2, 2
    j .l270_86
.l270_80:
    lw a0, 0(s2)
    lw a1, 4(s2)
    add a0, a0, a1
    lbu a0, 0(a0)
    beqz a0, .l270_87
.l270_82:
    addi a1, a0, -65
    sltiu a1, a1, 26
    slli a1, a1, 5
    add s8, a0, a1
    bne s4, s0, .l270_88
.l270_89:
    li s1, 0
    j .l270_90
.l270_81:
    mv a0, s2
    mv s1, a7
    jalr a1
    mv a7, s1
    bgez a0, .l270_82
.l270_87:
    li s8, 0
    beq s4, s0, .l270_89
.l270_88:
    li s1, 8
    li a0, 111
    beq s4, a0, .l270_90
    andi a0, s4, 247
    li s1, 16
    li a1, 112
    beq a0, a1, .l270_90
    li s1, 2
    li a0, 98
    beq s4, a0, .l270_90
    li s1, 10
.l270_90:
    li a0, 45
    beq s8, a0, .l270_91
    lw a1, 20(s2)
    beqz a1, .l270_92
    lw a0, 4(s2)
    lw a2, 8(s2)
    bgeu a0, a2, .l270_93
    lw a1, 0(s2)
    add a0, a1, a0
    lbu a0, 0(a0)
    j .l270_94
.l270_84:
    sb zero, 0(s5)
.l270_83:
    lw a0, 48(sp)
    snez a0, a0
    add s3, s3, a0
    li a1, 4
    lw a0, 24(sp)
.l270_75:
    li s1, 37
    li s5, 10
    sw a0, 24(sp)
    li a2, 4
    beq a1, a2, .l270_7
    j .l270_95
.l270_92:
    lw a0, 0(s2)
    lw a1, 4(s2)
    add a0, a0, a1
    lbu a0, 0(a0)
    bnez a0, .l270_94
    j .l270_96
.l270_93:
    mv a0, s2
    mv s6, s4
    mv s4, a7
    jalr a1
    mv a7, s4
    mv s4, s6
    bltz a0, .l270_96
.l270_94:
    addi a1, a0, -65
    sltiu a1, a1, 26
    slli a1, a1, 5
    add a0, a0, a1
    li a1, 43
    bne a0, a1, .l270_96
.l270_91:
    lw a0, 4(s2)
    addi a0, a0, 1
    addi a7, a7, -1
    sw a0, 4(s2)
    beqz a7, .l270_97
.l270_96:
    lw a1, 20(s2)
    beqz a1, .l270_98
    lw a0, 4(s2)
    lw a2, 8(s2)
    bgeu a0, a2, .l270_99
    lw a1, 0(s2)
    add a0, a1, a0
    lbu a0, 0(a0)
    j .l270_100
.l270_98:
    lw a0, 0(s2)
    lw a1, 4(s2)
    add a0, a0, a1
    lbu a0, 0(a0)
    bnez a0, .l270_100
    j .l270_101
.l270_97:
    li a0, 0
    j .l270_100
.l270_99:
    mv a0, s2
    mv s6, s4
    mv s4, a7
    jalr a1
    mv a7, s4
    mv s4, s6
    bltz a0, .l270_101
.l270_100:
    addi a1, a0, -65
    sltiu a1, a1, 26
    slli a1, a1, 5
    add a0, a0, a1
    li a1, 48
    bne a0, a1, .l270_101
    lw a0, 4(s2)
    addi a0, a0, 1
    addi s3, a7, -1
    sw a0, 4(s2)
    beqz s3, .l270_102
    lw a1, 20(s2)
    beqz a1, .l270_103
    lw a2, 8(s2)
    bgeu a0, a2, .l270_104
    lw a1, 0(s2)
    add a0, a1, a0
    lbu a0, 0(a0)
    j .l270_105
.l270_101:
    bnez s1, .l270_106
    li s1, 10
.l270_106:
    li a4, 0
    mv s3, a7
    j .l270_107
.l270_102:
    li a0, 0
    j .l270_105
.l270_85:
    snez a2, s11
.l270_86:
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
    bne s5, a1, .l270_108
    lw a1, 64(sp)
    sw zero, 108(sp)
    sw zero, 104(sp)
    sw zero, 100(sp)
    sw zero, 96(sp)
    li a2, 1
    bne a1, a2, .l270_109
    lw a4, 72(sp)
    lui a5, 524288
    addi a5, a5, -1
    lui a3, 524272
    li s1, 37
    li s5, 10
    bne a4, a5, .l270_110
    lui a2, 524272
    j .l270_111
.l270_108:
    lw a2, 64(sp)
    li s1, 37
    li s5, 10
    li a1, 3
    beqz s11, .l270_112
    beq a2, a1, .l270_113
    lui a1, 524032
    li a3, 2
    beq a2, a3, .l270_114
    li a3, 1
    bne a2, a3, .l270_115
    lw a3, 72(sp)
    lui a2, 524288
    addi a2, a2, -1
    bne a3, a2, .l270_116
.l270_114:
    li a2, 0
    j .l270_117
.l270_103:
    lw a1, 0(s2)
    add a0, a1, a0
    lbu a0, 0(a0)
    bnez a0, .l270_105
    j .l270_118
.l270_104:
    mv a0, s2
    mv s6, s4
    mv s4, a7
    jalr a1
    mv a7, s4
    mv s4, s6
    bltz a0, .l270_118
.l270_105:
    addi a1, a0, -65
    sltiu a1, a1, 26
    slli a1, a1, 5
    andi a2, s1, 10
    add a0, a0, a1
    bnez a2, .l270_119
    li a1, 120
    bne a0, a1, .l270_119
    lw a0, 4(s2)
    addi a0, a0, 1
    sw a0, 4(s2)
    addi s3, a7, -2
    li s1, 16
    j .l270_120
.l270_119:
    li a1, 7
    bltu a1, s1, .l270_118
    lw a1, 28(sp)
    beqz a1, .l270_118
    li a1, 98
    bne a0, a1, .l270_118
    lw a0, 4(s2)
    addi a0, a0, 1
    sw a0, 4(s2)
    addi s3, a7, -2
    li s1, 2
    j .l270_120
.l270_118:
    bnez s1, .l270_120
    li s1, 8
.l270_120:
    li a4, 1
.l270_107:
    addi a0, s5, -8
    snez s6, a0
    addi s6, s6, -1
    li a0, -1
    sw a0, 60(sp)
    addi a1, s8, -45
    sw a1, 20(sp)
    beq s4, s0, .l270_121
    li a0, 100
    bne s4, a0, .l270_122
.l270_121:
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
    j .l270_123
.l270_122:
    mv a3, s4
.l270_123:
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
    beqz s3, .l270_124
.l270_125:
    lw a1, 20(s2)
    beqz a1, .l270_126
    lw a0, 4(s2)
    lw a2, 8(s2)
    bgeu a0, a2, .l270_127
    lw a1, 0(s2)
    add a0, a1, a0
    lbu a0, 0(a0)
    j .l270_128
.l270_126:
    lw a0, 0(s2)
    lw a1, 4(s2)
    add a0, a0, a1
    lbu a0, 0(a0)
    bnez a0, .l270_128
    j .l270_129
.l270_127:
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
    bgez a0, .l270_128
    li a0, 0
    j .l270_129
.l270_128:
    addi a1, a0, -65
    sltiu a1, a1, 26
    slli a1, a1, 5
    add a0, a0, a1
    addi a1, a0, -48
    li a2, 10
    bltu a1, a2, .l270_130
.l270_129:
    addi a1, a0, -65
    sltiu a1, a1, 26
    slli a1, a1, 5
    add a0, a0, a1
    addi a1, a0, -97
    li a2, 5
    bltu a2, a1, .l270_131
    addi a1, a0, -87
.l270_130:
    bgeu a1, s1, .l270_131
    mulhu a2, s8, s1
    mul a0, s11, s1
    add a0, a2, a0
    sltu a2, a0, a2
    mulhu a3, s11, s1
    snez a3, a3
    or a3, a3, a2
    mul a2, s8, s1
    li a4, 1
    beqz a3, .l270_132
    mv s8, a2
    mv s11, a0
    li a0, 1
    j .l270_133
.l270_132:
    add s8, a2, a1
    sltu a1, s8, a2
    add s11, a0, a1
    beq s11, s6, .l270_134
    sltu a2, s6, s11
    j .l270_135
.l270_134:
    lw a2, 60(sp)
    sltu a2, a2, s8
.l270_135:
    sltu a0, s11, a0
    and a0, a1, a0
    or a2, a0, a2
    li a0, 1
    bnez a2, .l270_133
    mv a0, a5
.l270_133:
    lw a1, 4(s2)
    addi a1, a1, 1
    sw a1, 4(s2)
    addi s3, s3, -1
    mv a5, a0
    bnez s3, .l270_125
.l270_124:
    li a0, 0
    j .l270_128
.l270_131:
    beqz a5, .l270_136
    lui a0, %hi(__lasm_errno)
    li a1, 34
    sw a1, %lo(__lasm_errno)(a0)
    lw s8, 60(sp)
    mv s11, s6
.l270_136:
    seqz a0, a5
    lw a1, 20(sp)
    seqz a1, a1
    lw a2, 16(sp)
    or a0, a2, a0
    and a0, a1, a0
    lw s3, 56(sp)
    beqz a0, .l270_137
    snez a0, s8
    neg s8, s8
    neg a1, s11
    sub s11, a1, a0
.l270_137:
    li a1, 1
    mv a0, s3
    beqz a4, .l270_138
    li a1, 4
    lw a0, 24(sp)
.l270_138:
    beqz a4, .l270_75
    li a2, 42
    lw a3, 12(sp)
    beq a3, a2, .l270_75
    lw a3, 52(sp)
    lw a0, 0(a3)
    addi a1, a0, 4
    li a2, 8
    sw a1, 0(a3)
    blt s5, a2, .l270_139
    li s5, 8
.l270_139:
    lw a0, 0(a0)
    li a1, 2
    beq s5, a1, .l270_140
    li a1, 4
    beq s5, a1, .l270_141
    li a1, 8
    bne s5, a1, .l270_142
    sw s8, 0(a0)
    sw s11, 4(a0)
    j .l270_143
.l270_141:
    sw s8, 0(a0)
    j .l270_143
.l270_140:
    sh s8, 0(a0)
    j .l270_143
.l270_142:
    sb s8, 0(a0)
.l270_143:
    addi s3, s3, 1
.l270_28:
    li s1, 37
.l270_49:
    li s5, 10
.l270_7:
    lbu a1, 1(s10)
    addi s10, s10, 1
    mv a0, s3
    bnez a1, .l270_1
    j .l270_95
.l270_109:
    seqz a2, a1
    addi a2, a2, -1
    lui a3, 524272
    and a3, a2, a3
    li s1, 37
    li s5, 10
    j .l270_144
.l270_112:
    beq a2, a1, .l270_145
    lui a1, 522240
    li a3, 2
    beq a2, a3, .l270_146
    li a3, 1
    bne a2, a3, .l270_147
    lw a2, 72(sp)
    lui a3, 524288
    addi a3, a3, -1
    beq a2, a3, .l270_146
    lw a1, 76(sp)
    slli a2, a2, 23
    lui a3, 258048
    add a1, a1, a3
    add a1, a2, a1
    j .l270_146
.l270_110:
    slli a2, a4, 16
    lui a6, 262112
    add a2, a2, a6
.l270_111:
    bne a4, a5, .l270_148
.l270_144:
    addi a1, a1, -3
    seqz a1, a1
    slli a1, a1, 15
    or a2, a3, a1
    j .l270_149
.l270_148:
    addi a1, sp, 96
    addi a3, sp, 76
    addi a5, sp, 88
.l270_150:
    lw a4, 0(a3)
    sw a4, 0(a1)
    addi a3, a3, 4
    addi a1, a1, 4
    bne a3, a5, .l270_150
    lw a1, 88(sp)
    add a2, a1, a2
.l270_149:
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
    j .l270_151
.l270_113:
    li a2, 0
    lui a1, 524160
    j .l270_117
.l270_115:
    li a2, 0
    li a1, 0
    j .l270_117
.l270_145:
    lui a1, 523264
    j .l270_146
.l270_147:
    li a1, 0
.l270_146:
    lw a2, 68(sp)
    slli a2, a2, 31
    or a1, a2, a1
    sw a1, 0(a0)
    j .l270_151
.l270_116:
    lw a1, 80(sp)
    lw a2, 76(sp)
    addi a3, a3, 1022
    slli a3, a3, 20
    add a1, a1, a3
.l270_117:
    lw a3, 68(sp)
    slli a3, a3, 31
    or a1, a3, a1
    sw a2, 0(a0)
    sw a1, 4(a0)
.l270_151:
    addi s3, s3, 1
    j .l270_7
.l270_0:
    li a0, 0
    j .l270_95
.l270_48:
    lw a0, 56(sp)
    j .l270_95
.l270_15:
    slti a0, a0, 0
    xori a0, a0, 1
    snez a1, s3
    or a0, a0, a1
    addi a0, a0, -1
    or a0, a0, s3
    j .l270_95
.l270_46:
    lw a1, 56(sp)
    snez a0, a1
    addi a0, a0, -1
    or a0, a0, a1
.l270_95:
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
.l270_77:
    mv a0, s3
    j .l270_95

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
    bltz a0, .l271_0
    lw a1, 8(s1)
    lw a2, 12(s1)
    lw a0, 0(s1)
    bne a1, a2, .l271_1
    bnez a1, .l271_2
    li s2, 256
    j .l271_3
.l271_2:
    slli s2, a1, 1
.l271_3:
    mv a1, s2
    call realloc
    beqz a0, .l271_4
    lw a1, 8(s1)
    sw a0, 0(s1)
    sw s2, 12(s1)
.l271_1:
    addi a2, a1, 1
    sw a2, 8(s1)
    add a0, a0, a1
    sb s0, 0(a0)
.l271_0:
    mv a0, s0
    lw ra, 12(sp)
    lw s0, 8(sp)
    lw s1, 4(sp)
    lw s2, 0(sp)
    addi sp, sp, 16
    ret
.l271_4:
    lw a1, 16(s1)
    mv a0, s0
    call ungetc
    li s0, -1
    j .l271_0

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
    bgeu a1, a2, .l272_0
    lw a0, 8(sp)
    add a0, a0, a1
    lbu a0, 0(a0)
    mv a1, s0
    call ungetc
.l272_0:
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
    beqz s5, .l291_0
    sw s5, -76(s0)
    addi a1, s0, -76
    li a2, -1
    li a0, 0
    li a3, 0
    li a4, 0
    call wcsnrtombs
    mv s7, a0
    bgez s6, .l291_1
    j .l291_2
.l291_0:
    li s7, 0
    bltz s6, .l291_2
.l291_1:
    bltz s7, .l291_2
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
    beqz s5, .l291_3
    addi s7, s7, 1
    li a0, 0
    mv a1, s7
    call realloc
    beqz a0, .l291_4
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
    j .l291_4
.l291_3:
    li a4, 1
    mv a0, s3
    mv a1, s6
    mv a2, s2
    mv a3, s1
    call __lasm_scan_file
    mv s4, a0
.l291_4:
    mv sp, s8
.l291_2:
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
    beqz a3, .l311_0
    beqz a1, .l311_1
.l311_2:
    beqz a1, .l311_3
.l311_4:
    mv t0, a1
    j .l311_5
.l311_0:
    lui a0, %hi(__lasm_wide_state)
    addi a3, a0, %lo(__lasm_wide_state)
    bnez a1, .l311_2
.l311_1:
    li a2, 1
    bnez a1, .l311_4
.l311_3:
    lui a0, %hi(.l311_6)
    addi t0, a0, %lo(.l311_6)
.l311_5:
    li a0, -2
    beqz a2, .l311_7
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
    beqz a5, .l311_8
    lw a4, 0(a3)
    li t2, 0
.l311_9:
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
.l311_10:
    beqz a2, .l311_11
    lbu s2, 0(t0)
    andi s3, s2, 192
    bne s3, t2, .l311_12
    srli s3, a4, 24
    and s4, a4, t3
    slli a4, a4, 8
    srli a4, a4, 2
    or a4, a4, s4
    andi s2, s2, 63
    or a4, a4, s2
    slli s2, a4, 8
    srli s2, s2, 8
    bne a5, s3, .l311_13
    andi s4, a5, 255
    sll s3, s2, t1
    beq s4, t4, .l311_14
    bne s4, s0, .l311_13
    srli s4, s3, 11
    beqz s4, .l311_12
    andi s3, s3, -2048
    bne s3, s1, .l311_13
    j .l311_12
.l311_14:
    add s3, s3, t5
    bltu s3, t6, .l311_12
.l311_13:
    addi a5, a5, -1
    addi t1, t1, -6
    addi a2, a2, -1
    addi t0, t0, 1
    bnez a5, .l311_10
    sw zero, 4(a3)
    sw zero, 0(a3)
    beqz a1, .l311_15
    sw s2, 0(a1)
.l311_15:
    mv a0, a6
    j .l311_16
.l311_8:
    lb a5, 0(t0)
    andi a4, a5, 255
    bltz a5, .l311_17
    beqz a1, .l311_18
    sw a4, 0(a1)
.l311_18:
    snez a0, a4
    j .l311_16
.l311_11:
    sw a4, 0(a3)
    sw a7, 4(a3)
    j .l311_16
.l311_17:
    li a5, 194
    bgeu a4, a5, .l311_19
.l311_12:
    sw zero, 4(a3)
    sw zero, 0(a3)
    lui a0, %hi(__lasm_errno)
    li a1, 84
    sw a1, %lo(__lasm_errno)(a0)
    li a0, -1
.l311_16:
    lw s0, 28(sp)
    lw s1, 24(sp)
    lw s2, 20(sp)
    lw s3, 16(sp)
    lw s4, 12(sp)
    addi sp, sp, 32
.l311_7:
    ret
.l311_19:
    li t2, 1
    li a6, 224
    li a5, 1
    bltu a4, a6, .l311_20
    li a6, 240
    li a5, 2
    bltu a4, a6, .l311_20
    li a6, 244
    li a5, 3
    bltu a6, a4, .l311_12
.l311_20:
    li a6, 63
    srl a6, a6, a5
    and a4, a6, a4
    slli a6, a5, 24
    or a4, a4, a6
    j .l311_9
    .section .rodata
.l311_6:
    .zero 1
    .balign 4

wcrtomb:
    li a2, 1
    beqz a0, .l312_0
    li a3, 127
    bltu a3, a1, .l312_1
    sb a1, 0(a0)
    j .l312_0
.l312_1:
    srli a2, a1, 16
    li a3, 16
    bltu a3, a2, .l312_2
    lui a3, 512
    addi a3, a3, -2048
    and a3, a1, a3
    li a4, 27
    slli a4, a4, 11
    beq a3, a4, .l312_2
    srli a3, a1, 11
    bnez a3, .l312_3
    li a2, 1
    j .l312_4
.l312_2:
    lui a0, %hi(__lasm_errno)
    li a1, 84
    sw a1, %lo(__lasm_errno)(a0)
    li a2, -1
    j .l312_0
.l312_3:
    seqz a2, a2
    xori a2, a2, 3
.l312_4:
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
.l312_5:
    srl a5, a1, a4
    andi a5, a5, 63
    addi a5, a5, 128
    sb a5, 0(a3)
    addi a3, a3, 1
    addi a4, a4, -6
    bne a3, a0, .l312_5
.l312_0:
    mv a0, a2
    ret

mbrlen:
    mv a3, a2
    mv a2, a1
    mv a1, a0
    li a0, 0
    tail mbrtowc

mbsinit:
    beqz a0, .l314_0
    lw a0, 4(a0)
    seqz a0, a0
    ret
.l314_0:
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
    beqz a1, .l316_0
    mv a3, sp
    call mbrtowc
    srai a1, a0, 31
    or a0, a1, a0
    j .l316_1
.l316_0:
    li a0, 0
.l316_1:
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

mblen:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw zero, 4(sp)
    sw zero, 0(sp)
    beqz a0, .l317_0
    mv a2, a1
    mv a1, a0
    mv a3, sp
    li a0, 0
    call mbrtowc
    srai a1, a0, 31
    or a0, a1, a0
.l317_0:
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

wctomb:
    beqz a0, .l318_0
    tail wcrtomb
.l318_0:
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
    bnez a0, .l319_0
    add a0, s2, a2
    srai a2, a2, 31
    or s6, a2, a0
    bgeu s2, s6, .l319_0
    mv s4, a3
    mv s5, a4
    li s1, 0
    li s7, -2
    seqz s8, s3
    mv s9, s3
.l319_1:
    sub a2, s6, s2
    mv a0, sp
    mv a1, s2
    mv a3, s5
    call mbrtowc
    beq a0, s7, .l319_2
    bltz a0, .l319_3
    beqz s3, .l319_4
    lw a1, 0(sp)
    sw a1, 0(s9)
    bnez a0, .l319_5
    j .l319_6
.l319_4:
    beqz a0, .l319_7
.l319_5:
    addi s1, s1, 1
    sltu a1, s1, s4
    or a1, s8, a1
    add s2, s2, a0
    beqz a1, .l319_0
    addi s9, s9, 4
    bltu s2, s6, .l319_1
    j .l319_0
.l319_2:
    mv s2, s6
.l319_0:
    beqz s3, .l319_7
.l319_8:
    sw s2, 0(s0)
.l319_7:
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
.l319_3:
    li s1, -1
    bnez s3, .l319_8
    j .l319_7
.l319_6:
    li s2, 0
    j .l319_8

mbsrtowcs:
    mv a4, a3
    mv a3, a2
    bnez a4, .l320_0
    lui a2, %hi(__lasm_text_state)
    addi a4, a2, %lo(__lasm_text_state)
.l320_0:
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
    beqz a2, .l322_0
    mv s3, a3
    mv s4, a2
    li s1, 0
    addi s6, sp, 12
.l322_1:
    lw a1, 0(s5)
    addi a0, sp, 12
    call wcrtomb
    bltz a0, .l322_2
    add a1, a0, s1
    beqz s2, .l322_3
    bltu s3, a1, .l322_4
.l322_3:
    beqz s2, .l322_5
    beqz a0, .l322_5
    li a2, 0
    add a3, s2, s1
.l322_6:
    add a4, s6, a2
    lbu a4, 0(a4)
    add a5, a3, a2
    addi a2, a2, 1
    sb a4, 0(a5)
    blt a2, a0, .l322_6
.l322_5:
    lw a0, 0(s5)
    beqz a0, .l322_7
    addi s4, s4, -1
    addi s5, s5, 4
    mv s1, a1
    bnez s4, .l322_1
    j .l322_8
.l322_0:
    li a1, 0
.l322_8:
    mv s1, a1
    bnez s2, .l322_4
    j .l322_9
.l322_2:
    li s1, -1
    bnez s2, .l322_4
    j .l322_9
.l322_7:
    beqz s2, .l322_9
    li s5, 0
.l322_4:
    sw s5, 0(s0)
.l322_9:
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
.l329_0:
    lw a2, 0(a1)
    addi a0, a0, 1
    addi a1, a1, 4
    bnez a2, .l329_0
    ret

wcsnlen:
    beqz a1, .l330_0
    mv a2, a0
    li a0, 0
.l330_1:
    lw a3, 0(a2)
    beqz a3, .l330_2
    addi a0, a0, 1
    addi a2, a2, 4
    bne a1, a0, .l330_1
    mv a0, a1
    ret
.l330_0:
    li a0, 0
.l330_2:
    ret

wmemcpy:
    slli a2, a2, 2
    tail memcpy

wmemmove:
    slli a2, a2, 2
    tail memmove

wmemset:
    beqz a2, .l333_0
    mv a3, a0
.l333_1:
    sw a1, 0(a3)
    addi a2, a2, -1
    addi a3, a3, 4
    bnez a2, .l333_1
.l333_0:
    ret

wmemchr:
    beqz a2, .l334_0
.l334_1:
    lw a3, 0(a0)
    beq a3, a1, .l334_2
    addi a2, a2, -1
    addi a0, a0, 4
    bnez a2, .l334_1
.l334_0:
    li a0, 0
.l334_2:
    ret

wmemcmp:
    beqz a2, .l335_0
.l335_1:
    lw a3, 0(a0)
    lw a4, 0(a1)
    bne a3, a4, .l335_2
    addi a2, a2, -1
    addi a0, a0, 4
    addi a1, a1, 4
    bnez a2, .l335_1
.l335_0:
    li a0, 0
    ret
.l335_2:
    slt a0, a3, a4
    neg a0, a0
    ori a0, a0, 1
    ret

wcpcpy:
    lw a2, 0(a1)
    sw a2, 0(a0)
    beqz a2, .l336_0
    addi a2, a1, 4
.l336_1:
    lw a3, 0(a2)
    addi a1, a0, 4
    sw a3, 4(a0)
    addi a2, a2, 4
    mv a0, a1
    bnez a3, .l336_1
    j .l336_2
.l336_0:
    mv a1, a0
.l336_2:
    mv a0, a1
    ret

wcscpy:
    lw a2, 0(a1)
    sw a2, 0(a0)
    beqz a2, .l337_0
    addi a1, a1, 4
    addi a2, a0, 4
.l337_1:
    lw a3, 0(a1)
    sw a3, 0(a2)
    addi a1, a1, 4
    addi a2, a2, 4
    bnez a3, .l337_1
.l337_0:
    ret

wcsncpy:
    li a3, 0
    beqz a2, .l338_0
    mv a4, a0
.l338_1:
    lw a5, 0(a1)
    beqz a5, .l338_0
    sw a5, 0(a4)
    addi a3, a3, 1
    addi a4, a4, 4
    addi a1, a1, 4
    bne a2, a3, .l338_1
    j .l338_2
.l338_0:
    bgeu a3, a2, .l338_2
    sub a2, a2, a3
    slli a1, a3, 2
    add a1, a0, a1
.l338_3:
    sw zero, 0(a1)
    addi a2, a2, -1
    addi a1, a1, 4
    bnez a2, .l338_3
.l338_2:
    ret

wcscat:
    mv a2, a0
.l339_0:
    lw a3, 0(a2)
    addi a2, a2, 4
    bnez a3, .l339_0
    lw a3, 0(a1)
    sw a3, -4(a2)
    beqz a3, .l339_1
    addi a1, a1, 4
.l339_2:
    lw a3, 0(a1)
    sw a3, 0(a2)
    addi a1, a1, 4
    addi a2, a2, 4
    bnez a3, .l339_2
.l339_1:
    ret

wcsncat:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    sw s1, 4(sp)
    sw s2, 0(sp)
    mv s0, a0
    addi s1, a0, -4
.l340_0:
    lw a0, 4(s1)
    addi s1, s1, 4
    bnez a0, .l340_0
    li s2, 0
    beqz a2, .l340_1
    mv a0, a1
.l340_2:
    lw a3, 0(a0)
    beqz a3, .l340_1
    addi s2, s2, 1
    addi a0, a0, 4
    bne a2, s2, .l340_2
    mv s2, a2
.l340_1:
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
    beqz a2, .l341_0
    addi a3, a2, -1
.l341_1:
    lw a5, 0(a0)
    lw a2, 0(a1)
    bne a5, a2, .l341_2
    li a2, 0
    beqz a5, .l341_0
    mv a4, a3
    addi a0, a0, 4
    addi a1, a1, 4
    addi a3, a3, -1
    bnez a4, .l341_1
    j .l341_0
.l341_2:
    slt a0, a5, a2
    neg a0, a0
    ori a2, a0, 1
.l341_0:
    mv a0, a2
    ret

wcscmp:
    li a3, 2
.l342_0:
    lw a5, 0(a0)
    lw a2, 0(a1)
    bne a5, a2, .l342_1
    li a2, 0
    beqz a5, .l342_2
    mv a4, a3
    addi a0, a0, 4
    addi a1, a1, 4
    addi a3, a3, 1
    bnez a4, .l342_0
    j .l342_2
.l342_1:
    slt a0, a5, a2
    neg a0, a0
    ori a2, a0, 1
.l342_2:
    mv a0, a2
    ret

wcscoll:
    li a3, 2
.l343_0:
    lw a5, 0(a0)
    lw a2, 0(a1)
    bne a5, a2, .l343_1
    li a2, 0
    beqz a5, .l343_2
    mv a4, a3
    addi a0, a0, 4
    addi a1, a1, 4
    addi a3, a3, 1
    bnez a4, .l343_0
    j .l343_2
.l343_1:
    slt a0, a5, a2
    neg a0, a0
    ori a2, a0, 1
.l343_2:
    mv a0, a2
    ret

wcschr:
    lw a3, 0(a0)
    bne a3, a1, .l344_0
    mv a2, a0
    j .l344_1
.l344_0:
    beqz a3, .l344_2
    lw a3, 4(a0)
    addi a2, a0, 4
    mv a0, a2
    bne a3, a1, .l344_0
    j .l344_1
.l344_2:
    li a2, 0
.l344_1:
    mv a0, a2
    ret

wcsrchr:
    li a3, 0
.l345_0:
    lw a4, 0(a0)
    mv a2, a0
    beq a4, a1, .l345_1
    mv a2, a3
.l345_1:
    addi a0, a0, 4
    mv a3, a2
    bnez a4, .l345_0
    mv a0, a2
    ret

wcsspn:
    lw a4, 0(a0)
    beqz a4, .l346_0
    lw a3, 0(a1)
    li a2, 0
    addi a1, a1, 4
.l346_1:
    beq a3, a4, .l346_2
    mv a5, a1
    mv a6, a3
.l346_3:
    beqz a6, .l346_4
    lw a6, 0(a5)
    addi a5, a5, 4
    bne a6, a4, .l346_3
.l346_2:
    addi a2, a2, 1
    slli a4, a2, 2
    add a4, a0, a4
    lw a4, 0(a4)
    bnez a4, .l346_1
    j .l346_4
.l346_0:
    li a2, 0
.l346_4:
    mv a0, a2
    ret

wcscspn:
    lw a4, 0(a0)
    beqz a4, .l347_0
    lw a3, 0(a1)
    li a2, 0
    addi a1, a1, 4
.l347_1:
    beq a3, a4, .l347_2
    mv a5, a1
    mv a6, a3
.l347_3:
    beqz a6, .l347_4
    lw a6, 0(a5)
    addi a5, a5, 4
    bne a6, a4, .l347_3
    j .l347_2
.l347_4:
    addi a2, a2, 1
    slli a4, a2, 2
    add a4, a0, a4
    lw a4, 0(a4)
    bnez a4, .l347_1
    j .l347_2
.l347_0:
    li a2, 0
.l347_2:
    mv a0, a2
    ret

wcspbrk:
    lw a4, 0(a0)
    beqz a4, .l348_0
    lw a3, 0(a1)
    li a2, 0
    addi a1, a1, 4
.l348_1:
    beq a3, a4, .l348_2
    mv a5, a1
    mv a6, a3
.l348_3:
    beqz a6, .l348_4
    lw a6, 0(a5)
    addi a5, a5, 4
    bne a6, a4, .l348_3
    j .l348_2
.l348_4:
    addi a2, a2, 1
    slli a4, a2, 2
    add a4, a0, a4
    lw a4, 0(a4)
    bnez a4, .l348_1
    j .l348_2
.l348_0:
    li a2, 0
.l348_2:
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
.l349_0:
    lw a4, 0(a3)
    addi a2, a2, -1
    addi a3, a3, 4
    bnez a4, .l349_0
    li a3, 1
    bne a2, a3, .l349_1
.l349_2:
    ret
.l349_1:
    mv a5, a2
    mv a3, a1
    mv a4, a0
.l349_3:
    lw a7, 0(a4)
    lw t0, 0(a3)
    bne a7, t0, .l349_4
    beqz a7, .l349_2
    mv a6, a5
    addi a4, a4, 4
    addi a3, a3, 4
    addi a5, a5, 1
    bnez a6, .l349_3
    j .l349_2
.l349_4:
    lw a3, 0(a0)
    beqz a3, .l349_5
    addi a0, a0, 4
    j .l349_1
.l349_5:
    li a0, 0
    ret

wcstok:
    bnez a0, .l350_0
    lw a0, 0(a2)
    beqz a0, .l350_1
.l350_0:
    lw a3, 0(a0)
    beqz a3, .l350_2
    lw a4, 0(a1)
    li a5, 0
    addi a6, a1, 4
.l350_3:
    beq a4, a3, .l350_4
    mv a7, a6
    mv t0, a4
.l350_5:
    beqz t0, .l350_6
    lw t0, 0(a7)
    addi a7, a7, 4
    bne t0, a3, .l350_5
.l350_4:
    addi a5, a5, 1
    slli a3, a5, 2
    add a3, a0, a3
    lw a3, 0(a3)
    bnez a3, .l350_3
.l350_2:
    li a0, 0
    sw zero, 0(a2)
    ret
.l350_6:
    li a4, 0
    lw a6, 0(a1)
    slli a5, a5, 2
    add a0, a0, a5
    addi a1, a1, 4
.l350_7:
    beq a6, a3, .l350_8
    mv a5, a1
    mv a7, a6
.l350_9:
    beqz a7, .l350_10
    lw a7, 0(a5)
    addi a5, a5, 4
    bne a7, a3, .l350_9
    j .l350_8
.l350_10:
    addi a4, a4, 1
    slli a3, a4, 2
    add a3, a0, a3
    lw a3, 0(a3)
    bnez a3, .l350_7
.l350_8:
    slli a4, a4, 2
    add a4, a0, a4
    lw a1, 0(a4)
    seqz a1, a1
    addi a3, a4, 4
    addi a1, a1, -1
    and a1, a1, a3
    sw a1, 0(a2)
    sw zero, 0(a4)
.l350_1:
    ret

wcsdup:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    sw s1, 4(sp)
    mv s0, a0
    li s1, 0
.l351_0:
    add a0, s0, s1
    lw a0, 0(a0)
    addi s1, s1, 4
    bnez a0, .l351_0
    mv a0, s1
    call malloc
    beqz a0, .l351_1
    mv a1, s0
    mv a2, s1
    lw ra, 12(sp)
    lw s0, 8(sp)
    lw s1, 4(sp)
    addi sp, sp, 16
    tail memcpy
.l351_1:
    lw ra, 12(sp)
    lw s0, 8(sp)
    lw s1, 4(sp)
    addi sp, sp, 16
    ret

towlower:
    addi a1, a0, -91
    sltiu a1, a1, -26
    xori a1, a1, 1
    slli a1, a1, 5
    add a0, a0, a1
    ret

towupper:
    addi a1, a0, -123
    sltiu a1, a1, -26
    addi a1, a1, -1
    andi a1, a1, -32
    add a0, a0, a1
    ret

iswupper:
    addi a0, a0, -65
    sltiu a0, a0, 26
    ret

iswlower:
    addi a0, a0, -97
    sltiu a0, a0, 26
    ret

iswdigit:
    addi a0, a0, -48
    sltiu a0, a0, 10
    ret

iswalpha:
    andi a0, a0, -33
    addi a0, a0, -65
    sltiu a0, a0, 26
    ret

iswalnum:
    andi a1, a0, -33
    addi a1, a1, -65
    sltiu a1, a1, 26
    addi a0, a0, -48
    sltiu a0, a0, 10
    or a0, a1, a0
    ret

iswxdigit:
    addi a1, a0, -48
    sltiu a1, a1, 10
    ori a0, a0, 32
    addi a0, a0, -97
    sltiu a0, a0, 6
    or a0, a1, a0
    ret

iswspace:
    addi a1, a0, -32
    seqz a1, a1
    addi a0, a0, -9
    sltiu a0, a0, 5
    or a0, a1, a0
    ret

iswblank:
    addi a1, a0, -32
    seqz a1, a1
    addi a0, a0, -9
    seqz a0, a0
    or a0, a1, a0
    ret

iswcntrl:
    sltiu a1, a0, 32
    addi a0, a0, -127
    seqz a0, a0
    or a0, a1, a0
    ret

iswgraph:
    addi a0, a0, -33
    sltiu a0, a0, 94
    ret

iswprint:
    addi a0, a0, -32
    sltiu a0, a0, 95
    ret

iswpunct:
    addi a1, a0, -127
    li a2, -94
    bgeu a1, a2, .l365_0
    li a0, 0
    ret
.l365_0:
    andi a1, a0, 95
    addi a1, a1, -91
    sltiu a1, a1, -26
    addi a0, a0, -58
    sltiu a0, a0, -10
    and a0, a0, a1
    ret

wcscasecmp:
    lw a2, 0(a0)
    addi a3, a2, -91
    sltiu a3, a3, -26
    lw a4, 0(a1)
    xori a3, a3, 1
    slli a3, a3, 5
    add a2, a2, a3
    addi a3, a4, -91
    sltiu a3, a3, -26
    xori a3, a3, 1
    slli a3, a3, 5
    add a3, a4, a3
    bne a2, a3, .l366_0
    addi a0, a0, 4
    addi a1, a1, 4
.l366_1:
    beqz a2, .l366_2
    lw a2, 0(a0)
    addi a3, a2, -91
    sltiu a3, a3, -26
    lw a4, 0(a1)
    xori a3, a3, 1
    slli a3, a3, 5
    add a2, a2, a3
    addi a3, a4, -91
    sltiu a3, a3, -26
    xori a3, a3, 1
    slli a3, a3, 5
    add a3, a4, a3
    addi a0, a0, 4
    addi a1, a1, 4
    beq a2, a3, .l366_1
.l366_0:
    sltu a0, a2, a3
    neg a0, a0
    ori a0, a0, 1
    ret
.l366_2:
    li a0, 0
    ret

wcstol:
    addi sp, sp, -32
    sw ra, 28(sp)
    sw s0, 24(sp)
    sw s1, 20(sp)
    sw s2, 16(sp)
    sw s3, 12(sp)
    addi s0, sp, 32
    mv s1, a1
    mv s2, a0
    li a0, 0
    li a1, -11
    li a3, -27
    li a4, 6
    li a5, 95
    li a6, 107
    mv a7, s2
.l367_0:
    lw t0, 0(a7)
    addi t1, t0, -58
    bltu a1, t1, .l367_1
    andi t1, t0, -33
    addi t1, t1, -91
    bltu a3, t1, .l367_1
    addi t1, t0, -32
    seqz t1, t1
    addi t2, t0, -9
    sltiu t2, t2, 5
    or t1, t1, t2
    bnez t1, .l367_1
    addi t1, t0, -40
    bltu a4, t1, .l367_2
    srl t1, a6, t1
    andi t1, t1, 1
    beqz t1, .l367_2
.l367_1:
    addi a0, a0, 1
    addi a7, a7, 4
    j .l367_0
.l367_2:
    beq t0, a5, .l367_1
    addi a1, a0, 16
    andi a1, a1, -16
    sub s3, sp, a1
    mv sp, s3
    add a1, s3, a0
    beqz a0, .l367_3
    mv a0, s2
    mv a3, s3
.l367_4:
    lw a4, 0(a0)
    sb a4, 0(a3)
    addi a3, a3, 1
    addi a0, a0, 4
    bne a3, a1, .l367_4
.l367_3:
    sb zero, 0(a1)
    addi a1, s0, -24
    mv a0, s3
    call strtol
    beqz s1, .l367_5
    lw a1, -24(s0)
    sub a1, a1, s3
    slli a1, a1, 2
    add a1, s2, a1
    sw a1, 0(s1)
.l367_5:
    addi sp, s0, -32
    lw ra, 28(sp)
    lw s0, 24(sp)
    lw s1, 20(sp)
    lw s2, 16(sp)
    lw s3, 12(sp)
    addi sp, sp, 32
    ret

__isoc23_wcstol:
    addi sp, sp, -32
    sw ra, 28(sp)
    sw s0, 24(sp)
    sw s1, 20(sp)
    sw s2, 16(sp)
    sw s3, 12(sp)
    addi s0, sp, 32
    mv s1, a1
    mv s2, a0
    li a0, 0
    li a1, -11
    li a3, -27
    li a4, 6
    li a5, 95
    li a6, 107
    mv a7, s2
.l368_0:
    lw t0, 0(a7)
    addi t1, t0, -58
    bltu a1, t1, .l368_1
    andi t1, t0, -33
    addi t1, t1, -91
    bltu a3, t1, .l368_1
    addi t1, t0, -32
    seqz t1, t1
    addi t2, t0, -9
    sltiu t2, t2, 5
    or t1, t1, t2
    bnez t1, .l368_1
    addi t1, t0, -40
    bltu a4, t1, .l368_2
    srl t1, a6, t1
    andi t1, t1, 1
    beqz t1, .l368_2
.l368_1:
    addi a0, a0, 1
    addi a7, a7, 4
    j .l368_0
.l368_2:
    beq t0, a5, .l368_1
    addi a1, a0, 16
    andi a1, a1, -16
    sub s3, sp, a1
    mv sp, s3
    add a1, s3, a0
    beqz a0, .l368_3
    mv a0, s2
    mv a3, s3
.l368_4:
    lw a4, 0(a0)
    sb a4, 0(a3)
    addi a3, a3, 1
    addi a0, a0, 4
    bne a3, a1, .l368_4
.l368_3:
    sb zero, 0(a1)
    addi a1, s0, -24
    mv a0, s3
    call __isoc23_strtol
    beqz s1, .l368_5
    lw a1, -24(s0)
    sub a1, a1, s3
    slli a1, a1, 2
    add a1, s2, a1
    sw a1, 0(s1)
.l368_5:
    addi sp, s0, -32
    lw ra, 28(sp)
    lw s0, 24(sp)
    lw s1, 20(sp)
    lw s2, 16(sp)
    lw s3, 12(sp)
    addi sp, sp, 32
    ret

wcstoul:
    addi sp, sp, -32
    sw ra, 28(sp)
    sw s0, 24(sp)
    sw s1, 20(sp)
    sw s2, 16(sp)
    sw s3, 12(sp)
    addi s0, sp, 32
    mv s1, a1
    mv s2, a0
    li a0, 0
    li a1, -11
    li a3, -27
    li a4, 6
    li a5, 95
    li a6, 107
    mv a7, s2
.l369_0:
    lw t0, 0(a7)
    addi t1, t0, -58
    bltu a1, t1, .l369_1
    andi t1, t0, -33
    addi t1, t1, -91
    bltu a3, t1, .l369_1
    addi t1, t0, -32
    seqz t1, t1
    addi t2, t0, -9
    sltiu t2, t2, 5
    or t1, t1, t2
    bnez t1, .l369_1
    addi t1, t0, -40
    bltu a4, t1, .l369_2
    srl t1, a6, t1
    andi t1, t1, 1
    beqz t1, .l369_2
.l369_1:
    addi a0, a0, 1
    addi a7, a7, 4
    j .l369_0
.l369_2:
    beq t0, a5, .l369_1
    addi a1, a0, 16
    andi a1, a1, -16
    sub s3, sp, a1
    mv sp, s3
    add a1, s3, a0
    beqz a0, .l369_3
    mv a0, s2
    mv a3, s3
.l369_4:
    lw a4, 0(a0)
    sb a4, 0(a3)
    addi a3, a3, 1
    addi a0, a0, 4
    bne a3, a1, .l369_4
.l369_3:
    sb zero, 0(a1)
    addi a1, s0, -24
    mv a0, s3
    call strtoul
    beqz s1, .l369_5
    lw a1, -24(s0)
    sub a1, a1, s3
    slli a1, a1, 2
    add a1, s2, a1
    sw a1, 0(s1)
.l369_5:
    addi sp, s0, -32
    lw ra, 28(sp)
    lw s0, 24(sp)
    lw s1, 20(sp)
    lw s2, 16(sp)
    lw s3, 12(sp)
    addi sp, sp, 32
    ret

__isoc23_wcstoul:
    addi sp, sp, -32
    sw ra, 28(sp)
    sw s0, 24(sp)
    sw s1, 20(sp)
    sw s2, 16(sp)
    sw s3, 12(sp)
    addi s0, sp, 32
    mv s1, a1
    mv s2, a0
    li a0, 0
    li a1, -11
    li a3, -27
    li a4, 6
    li a5, 95
    li a6, 107
    mv a7, s2
.l370_0:
    lw t0, 0(a7)
    addi t1, t0, -58
    bltu a1, t1, .l370_1
    andi t1, t0, -33
    addi t1, t1, -91
    bltu a3, t1, .l370_1
    addi t1, t0, -32
    seqz t1, t1
    addi t2, t0, -9
    sltiu t2, t2, 5
    or t1, t1, t2
    bnez t1, .l370_1
    addi t1, t0, -40
    bltu a4, t1, .l370_2
    srl t1, a6, t1
    andi t1, t1, 1
    beqz t1, .l370_2
.l370_1:
    addi a0, a0, 1
    addi a7, a7, 4
    j .l370_0
.l370_2:
    beq t0, a5, .l370_1
    addi a1, a0, 16
    andi a1, a1, -16
    sub s3, sp, a1
    mv sp, s3
    add a1, s3, a0
    beqz a0, .l370_3
    mv a0, s2
    mv a3, s3
.l370_4:
    lw a4, 0(a0)
    sb a4, 0(a3)
    addi a3, a3, 1
    addi a0, a0, 4
    bne a3, a1, .l370_4
.l370_3:
    sb zero, 0(a1)
    addi a1, s0, -24
    mv a0, s3
    call __isoc23_strtoul
    beqz s1, .l370_5
    lw a1, -24(s0)
    sub a1, a1, s3
    slli a1, a1, 2
    add a1, s2, a1
    sw a1, 0(s1)
.l370_5:
    addi sp, s0, -32
    lw ra, 28(sp)
    lw s0, 24(sp)
    lw s1, 20(sp)
    lw s2, 16(sp)
    lw s3, 12(sp)
    addi sp, sp, 32
    ret

wcstoll:
    addi sp, sp, -32
    sw ra, 28(sp)
    sw s0, 24(sp)
    sw s1, 20(sp)
    sw s2, 16(sp)
    sw s3, 12(sp)
    addi s0, sp, 32
    mv s1, a1
    mv s2, a0
    li a0, 0
    li a1, -11
    li a3, -27
    li a4, 6
    li a5, 95
    li a6, 107
    mv a7, s2
.l371_0:
    lw t0, 0(a7)
    addi t1, t0, -58
    bltu a1, t1, .l371_1
    andi t1, t0, -33
    addi t1, t1, -91
    bltu a3, t1, .l371_1
    addi t1, t0, -32
    seqz t1, t1
    addi t2, t0, -9
    sltiu t2, t2, 5
    or t1, t1, t2
    bnez t1, .l371_1
    addi t1, t0, -40
    bltu a4, t1, .l371_2
    srl t1, a6, t1
    andi t1, t1, 1
    beqz t1, .l371_2
.l371_1:
    addi a0, a0, 1
    addi a7, a7, 4
    j .l371_0
.l371_2:
    beq t0, a5, .l371_1
    addi a1, a0, 16
    andi a1, a1, -16
    sub s3, sp, a1
    mv sp, s3
    add a1, s3, a0
    beqz a0, .l371_3
    mv a0, s2
    mv a3, s3
.l371_4:
    lw a4, 0(a0)
    sb a4, 0(a3)
    addi a3, a3, 1
    addi a0, a0, 4
    bne a3, a1, .l371_4
.l371_3:
    sb zero, 0(a1)
    addi a1, s0, -24
    mv a0, s3
    call strtoll
    beqz s1, .l371_5
    lw a2, -24(s0)
    sub a2, a2, s3
    slli a2, a2, 2
    add a2, s2, a2
    sw a2, 0(s1)
.l371_5:
    addi sp, s0, -32
    lw ra, 28(sp)
    lw s0, 24(sp)
    lw s1, 20(sp)
    lw s2, 16(sp)
    lw s3, 12(sp)
    addi sp, sp, 32
    ret

__isoc23_wcstoll:
    addi sp, sp, -32
    sw ra, 28(sp)
    sw s0, 24(sp)
    sw s1, 20(sp)
    sw s2, 16(sp)
    sw s3, 12(sp)
    addi s0, sp, 32
    mv s1, a1
    mv s2, a0
    li a0, 0
    li a1, -11
    li a3, -27
    li a4, 6
    li a5, 95
    li a6, 107
    mv a7, s2
.l372_0:
    lw t0, 0(a7)
    addi t1, t0, -58
    bltu a1, t1, .l372_1
    andi t1, t0, -33
    addi t1, t1, -91
    bltu a3, t1, .l372_1
    addi t1, t0, -32
    seqz t1, t1
    addi t2, t0, -9
    sltiu t2, t2, 5
    or t1, t1, t2
    bnez t1, .l372_1
    addi t1, t0, -40
    bltu a4, t1, .l372_2
    srl t1, a6, t1
    andi t1, t1, 1
    beqz t1, .l372_2
.l372_1:
    addi a0, a0, 1
    addi a7, a7, 4
    j .l372_0
.l372_2:
    beq t0, a5, .l372_1
    addi a1, a0, 16
    andi a1, a1, -16
    sub s3, sp, a1
    mv sp, s3
    add a1, s3, a0
    beqz a0, .l372_3
    mv a0, s2
    mv a3, s3
.l372_4:
    lw a4, 0(a0)
    sb a4, 0(a3)
    addi a3, a3, 1
    addi a0, a0, 4
    bne a3, a1, .l372_4
.l372_3:
    sb zero, 0(a1)
    addi a1, s0, -24
    mv a0, s3
    call __isoc23_strtoll
    beqz s1, .l372_5
    lw a2, -24(s0)
    sub a2, a2, s3
    slli a2, a2, 2
    add a2, s2, a2
    sw a2, 0(s1)
.l372_5:
    addi sp, s0, -32
    lw ra, 28(sp)
    lw s0, 24(sp)
    lw s1, 20(sp)
    lw s2, 16(sp)
    lw s3, 12(sp)
    addi sp, sp, 32
    ret

wcstoull:
    addi sp, sp, -32
    sw ra, 28(sp)
    sw s0, 24(sp)
    sw s1, 20(sp)
    sw s2, 16(sp)
    sw s3, 12(sp)
    addi s0, sp, 32
    mv s1, a1
    mv s2, a0
    li a0, 0
    li a1, -11
    li a3, -27
    li a4, 6
    li a5, 95
    li a6, 107
    mv a7, s2
.l373_0:
    lw t0, 0(a7)
    addi t1, t0, -58
    bltu a1, t1, .l373_1
    andi t1, t0, -33
    addi t1, t1, -91
    bltu a3, t1, .l373_1
    addi t1, t0, -32
    seqz t1, t1
    addi t2, t0, -9
    sltiu t2, t2, 5
    or t1, t1, t2
    bnez t1, .l373_1
    addi t1, t0, -40
    bltu a4, t1, .l373_2
    srl t1, a6, t1
    andi t1, t1, 1
    beqz t1, .l373_2
.l373_1:
    addi a0, a0, 1
    addi a7, a7, 4
    j .l373_0
.l373_2:
    beq t0, a5, .l373_1
    addi a1, a0, 16
    andi a1, a1, -16
    sub s3, sp, a1
    mv sp, s3
    add a1, s3, a0
    beqz a0, .l373_3
    mv a0, s2
    mv a3, s3
.l373_4:
    lw a4, 0(a0)
    sb a4, 0(a3)
    addi a3, a3, 1
    addi a0, a0, 4
    bne a3, a1, .l373_4
.l373_3:
    sb zero, 0(a1)
    addi a1, s0, -24
    mv a0, s3
    call strtoull
    beqz s1, .l373_5
    lw a2, -24(s0)
    sub a2, a2, s3
    slli a2, a2, 2
    add a2, s2, a2
    sw a2, 0(s1)
.l373_5:
    addi sp, s0, -32
    lw ra, 28(sp)
    lw s0, 24(sp)
    lw s1, 20(sp)
    lw s2, 16(sp)
    lw s3, 12(sp)
    addi sp, sp, 32
    ret

__isoc23_wcstoull:
    addi sp, sp, -32
    sw ra, 28(sp)
    sw s0, 24(sp)
    sw s1, 20(sp)
    sw s2, 16(sp)
    sw s3, 12(sp)
    addi s0, sp, 32
    mv s1, a1
    mv s2, a0
    li a0, 0
    li a1, -11
    li a3, -27
    li a4, 6
    li a5, 95
    li a6, 107
    mv a7, s2
.l374_0:
    lw t0, 0(a7)
    addi t1, t0, -58
    bltu a1, t1, .l374_1
    andi t1, t0, -33
    addi t1, t1, -91
    bltu a3, t1, .l374_1
    addi t1, t0, -32
    seqz t1, t1
    addi t2, t0, -9
    sltiu t2, t2, 5
    or t1, t1, t2
    bnez t1, .l374_1
    addi t1, t0, -40
    bltu a4, t1, .l374_2
    srl t1, a6, t1
    andi t1, t1, 1
    beqz t1, .l374_2
.l374_1:
    addi a0, a0, 1
    addi a7, a7, 4
    j .l374_0
.l374_2:
    beq t0, a5, .l374_1
    addi a1, a0, 16
    andi a1, a1, -16
    sub s3, sp, a1
    mv sp, s3
    add a1, s3, a0
    beqz a0, .l374_3
    mv a0, s2
    mv a3, s3
.l374_4:
    lw a4, 0(a0)
    sb a4, 0(a3)
    addi a3, a3, 1
    addi a0, a0, 4
    bne a3, a1, .l374_4
.l374_3:
    sb zero, 0(a1)
    addi a1, s0, -24
    mv a0, s3
    call __isoc23_strtoull
    beqz s1, .l374_5
    lw a2, -24(s0)
    sub a2, a2, s3
    slli a2, a2, 2
    add a2, s2, a2
    sw a2, 0(s1)
.l374_5:
    addi sp, s0, -32
    lw ra, 28(sp)
    lw s0, 24(sp)
    lw s1, 20(sp)
    lw s2, 16(sp)
    lw s3, 12(sp)
    addi sp, sp, 32
    ret

wcstof:
    addi sp, sp, -32
    sw ra, 28(sp)
    sw s0, 24(sp)
    sw s1, 20(sp)
    sw s2, 16(sp)
    sw s3, 12(sp)
    addi s0, sp, 32
    mv s1, a1
    mv s2, a0
    li a0, 0
    li a1, -11
    li a2, -27
    li a3, 6
    li a4, 95
    li a5, 107
    mv a6, s2
.l375_0:
    lw a7, 0(a6)
    addi t0, a7, -58
    bltu a1, t0, .l375_1
    andi t0, a7, -33
    addi t0, t0, -91
    bltu a2, t0, .l375_1
    addi t0, a7, -32
    seqz t0, t0
    addi t1, a7, -9
    sltiu t1, t1, 5
    or t0, t0, t1
    bnez t0, .l375_1
    addi t0, a7, -40
    bltu a3, t0, .l375_2
    srl t0, a5, t0
    andi t0, t0, 1
    beqz t0, .l375_2
.l375_1:
    addi a0, a0, 1
    addi a6, a6, 4
    j .l375_0
.l375_2:
    beq a7, a4, .l375_1
    addi a1, a0, 16
    andi a1, a1, -16
    sub s3, sp, a1
    mv sp, s3
    add a1, s3, a0
    beqz a0, .l375_3
    mv a0, s2
    mv a2, s3
.l375_4:
    lw a3, 0(a0)
    sb a3, 0(a2)
    addi a2, a2, 1
    addi a0, a0, 4
    bne a2, a1, .l375_4
.l375_3:
    sb zero, 0(a1)
    addi a1, s0, -24
    mv a0, s3
    call strtof
    beqz s1, .l375_5
    lw a0, -24(s0)
    sub a0, a0, s3
    slli a0, a0, 2
    add a0, s2, a0
    sw a0, 0(s1)
.l375_5:
    addi sp, s0, -32
    lw ra, 28(sp)
    lw s0, 24(sp)
    lw s1, 20(sp)
    lw s2, 16(sp)
    lw s3, 12(sp)
    addi sp, sp, 32
    ret

wcstof.ilp32:
    addi sp, sp, -32
    sw ra, 28(sp)
    sw s0, 24(sp)
    sw s1, 20(sp)
    sw s2, 16(sp)
    sw s3, 12(sp)
    addi s0, sp, 32
    mv s1, a1
    mv s2, a0
    li a0, 0
    li a1, -11
    li a2, -27
    li a3, 6
    li a4, 95
    li a5, 107
    mv a6, s2
.l376_0:
    lw a7, 0(a6)
    addi t0, a7, -58
    bltu a1, t0, .l376_1
    andi t0, a7, -33
    addi t0, t0, -91
    bltu a2, t0, .l376_1
    addi t0, a7, -32
    seqz t0, t0
    addi t1, a7, -9
    sltiu t1, t1, 5
    or t0, t0, t1
    bnez t0, .l376_1
    addi t0, a7, -40
    bltu a3, t0, .l376_2
    srl t0, a5, t0
    andi t0, t0, 1
    beqz t0, .l376_2
.l376_1:
    addi a0, a0, 1
    addi a6, a6, 4
    j .l376_0
.l376_2:
    beq a7, a4, .l376_1
    addi a1, a0, 16
    andi a1, a1, -16
    sub s3, sp, a1
    mv sp, s3
    add a1, s3, a0
    beqz a0, .l376_3
    mv a0, s2
    mv a2, s3
.l376_4:
    lw a3, 0(a0)
    sb a3, 0(a2)
    addi a2, a2, 1
    addi a0, a0, 4
    bne a2, a1, .l376_4
.l376_3:
    sb zero, 0(a1)
    addi a1, s0, -24
    mv a0, s3
    call strtof
    fmv.w.x fa5, a0
    beqz s1, .l376_5
    lw a0, -24(s0)
    sub a0, a0, s3
    slli a0, a0, 2
    add a0, s2, a0
    sw a0, 0(s1)
.l376_5:
    fmv.x.w a0, fa5
    addi sp, s0, -32
    lw ra, 28(sp)
    lw s0, 24(sp)
    lw s1, 20(sp)
    lw s2, 16(sp)
    lw s3, 12(sp)
    addi sp, sp, 32
    ret

wcstod:
    addi sp, sp, -32
    sw ra, 28(sp)
    sw s0, 24(sp)
    sw s1, 20(sp)
    sw s2, 16(sp)
    sw s3, 12(sp)
    addi s0, sp, 32
    mv s1, a1
    mv s2, a0
    li a0, 0
    li a1, -11
    li a2, -27
    li a3, 6
    li a4, 95
    li a5, 107
    mv a6, s2
.l377_0:
    lw a7, 0(a6)
    addi t0, a7, -58
    bltu a1, t0, .l377_1
    andi t0, a7, -33
    addi t0, t0, -91
    bltu a2, t0, .l377_1
    addi t0, a7, -32
    seqz t0, t0
    addi t1, a7, -9
    sltiu t1, t1, 5
    or t0, t0, t1
    bnez t0, .l377_1
    addi t0, a7, -40
    bltu a3, t0, .l377_2
    srl t0, a5, t0
    andi t0, t0, 1
    beqz t0, .l377_2
.l377_1:
    addi a0, a0, 1
    addi a6, a6, 4
    j .l377_0
.l377_2:
    beq a7, a4, .l377_1
    addi a1, a0, 16
    andi a1, a1, -16
    sub s3, sp, a1
    mv sp, s3
    add a1, s3, a0
    beqz a0, .l377_3
    mv a0, s2
    mv a2, s3
.l377_4:
    lw a3, 0(a0)
    sb a3, 0(a2)
    addi a2, a2, 1
    addi a0, a0, 4
    bne a2, a1, .l377_4
.l377_3:
    sb zero, 0(a1)
    addi a1, s0, -24
    mv a0, s3
    call strtod
    beqz s1, .l377_5
    lw a0, -24(s0)
    sub a0, a0, s3
    slli a0, a0, 2
    add a0, s2, a0
    sw a0, 0(s1)
.l377_5:
    addi sp, s0, -32
    lw ra, 28(sp)
    lw s0, 24(sp)
    lw s1, 20(sp)
    lw s2, 16(sp)
    lw s3, 12(sp)
    addi sp, sp, 32
    ret

wcstod.ilp32:
    addi sp, sp, -32
    sw ra, 28(sp)
    sw s0, 24(sp)
    sw s1, 20(sp)
    sw s2, 16(sp)
    sw s3, 12(sp)
    addi s0, sp, 32
    mv s1, a1
    mv s2, a0
    li a0, 0
    li a1, -11
    li a2, -27
    li a3, 6
    li a4, 95
    li a5, 107
    mv a6, s2
.l378_0:
    lw a7, 0(a6)
    addi t0, a7, -58
    bltu a1, t0, .l378_1
    andi t0, a7, -33
    addi t0, t0, -91
    bltu a2, t0, .l378_1
    addi t0, a7, -32
    seqz t0, t0
    addi t1, a7, -9
    sltiu t1, t1, 5
    or t0, t0, t1
    bnez t0, .l378_1
    addi t0, a7, -40
    bltu a3, t0, .l378_2
    srl t0, a5, t0
    andi t0, t0, 1
    beqz t0, .l378_2
.l378_1:
    addi a0, a0, 1
    addi a6, a6, 4
    j .l378_0
.l378_2:
    beq a7, a4, .l378_1
    addi a1, a0, 16
    andi a1, a1, -16
    sub s3, sp, a1
    mv sp, s3
    add a1, s3, a0
    beqz a0, .l378_3
    mv a0, s2
    mv a2, s3
.l378_4:
    lw a3, 0(a0)
    sb a3, 0(a2)
    addi a2, a2, 1
    addi a0, a0, 4
    bne a2, a1, .l378_4
.l378_3:
    sb zero, 0(a1)
    addi a1, s0, -24
    mv a0, s3
    call strtod
    fmvp.d.x fa5, a0, a1
    beqz s1, .l378_5
    lw a0, -24(s0)
    sub a0, a0, s3
    slli a0, a0, 2
    add a0, s2, a0
    sw a0, 0(s1)
.l378_5:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    addi sp, s0, -32
    lw ra, 28(sp)
    lw s0, 24(sp)
    lw s1, 20(sp)
    lw s2, 16(sp)
    lw s3, 12(sp)
    addi sp, sp, 32
    ret

wcstold:
    addi sp, sp, -48
    sw ra, 44(sp)
    sw s0, 40(sp)
    sw s1, 36(sp)
    sw s2, 32(sp)
    sw s3, 28(sp)
    sw s4, 24(sp)
    addi s0, sp, 48
    mv s2, a2
    mv s3, a1
    mv s1, a0
    li a0, 0
    li a1, -11
    li a2, -27
    li a3, 6
    li a4, 95
    li a5, 107
    mv a6, s3
.l379_0:
    lw a7, 0(a6)
    addi t0, a7, -58
    bltu a1, t0, .l379_1
    andi t0, a7, -33
    addi t0, t0, -91
    bltu a2, t0, .l379_1
    addi t0, a7, -32
    seqz t0, t0
    addi t1, a7, -9
    sltiu t1, t1, 5
    or t0, t0, t1
    bnez t0, .l379_1
    addi t0, a7, -40
    bltu a3, t0, .l379_2
    srl t0, a5, t0
    andi t0, t0, 1
    beqz t0, .l379_2
.l379_1:
    addi a0, a0, 1
    addi a6, a6, 4
    j .l379_0
.l379_2:
    beq a7, a4, .l379_1
    addi a1, a0, 16
    andi a1, a1, -16
    sub s4, sp, a1
    mv sp, s4
    add a1, s4, a0
    beqz a0, .l379_3
    mv a0, s3
    mv a2, s4
.l379_4:
    lw a3, 0(a0)
    sb a3, 0(a2)
    addi a2, a2, 1
    addi a0, a0, 4
    bne a2, a1, .l379_4
.l379_3:
    sb zero, 0(a1)
    addi a0, s0, -48
    addi a2, s0, -28
    mv a1, s4
    call strtold
    lw a0, -36(s0)
    lw a1, -40(s0)
    lw a3, -44(s0)
    lw a2, -48(s0)
    beqz s2, .l379_5
    lw a4, -28(s0)
    sub a4, a4, s4
    slli a4, a4, 2
    add a4, s3, a4
    sw a4, 0(s2)
.l379_5:
    sw a3, 4(s1)
    sw a2, 0(s1)
    sw a1, 8(s1)
    sw a0, 12(s1)
    addi sp, s0, -48
    lw ra, 44(sp)
    lw s0, 40(sp)
    lw s1, 36(sp)
    lw s2, 32(sp)
    lw s3, 28(sp)
    lw s4, 24(sp)
    addi sp, sp, 48
    ret

fgetwc:
    addi sp, sp, -32
    sw ra, 28(sp)
    sw s0, 24(sp)
    mv s0, a0
    sw zero, 20(sp)
    sw zero, 16(sp)
.l380_0:
    mv a0, s0
    call fgetc
    bltz a0, .l380_1
    sb a0, 11(sp)
    addi a0, sp, 12
    addi a1, sp, 11
    li a2, 1
    addi a3, sp, 16
    call mbrtowc
    bgez a0, .l380_2
    mv a1, a0
    li a0, -1
    bne a1, a0, .l380_0
    j .l380_3
.l380_1:
    lw a1, 20(sp)
    li a0, -1
    beqz a1, .l380_3
    lui a1, %hi(__lasm_errno)
    li a2, 84
    sw a2, %lo(__lasm_errno)(a1)
    j .l380_3
.l380_2:
    lw a0, 12(sp)
.l380_3:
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
.l383_0:
    beq s3, s2, .l383_1
    mv a0, s1
    call fgetwc
    beq a0, s4, .l383_2
    addi s2, s2, 1
    sw a0, 0(s6)
    addi s6, s6, 4
    bne a0, s5, .l383_0
    j .l383_3
.l383_1:
    mv s2, s3
    beqz s3, .l383_4
.l383_3:
    slli s2, s2, 2
    add s2, s0, s2
    sw zero, 0(s2)
    j .l383_5
.l383_2:
    mv s3, s2
    bnez s2, .l383_3
.l383_4:
    li s0, 0
.l383_5:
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
    bltu a2, s0, .l384_0
    mv a0, s0
    call ungetc
    srai a0, a0, 31
    or a0, a0, s0
.l384_0:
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
    blez a0, .l385_0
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
    j .l385_1
.l385_0:
    li a0, -1
.l385_1:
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
    beqz a0, .l388_0
    mv s0, a1
    li s1, -1
.l388_1:
    addi a0, sp, 12
    addi a1, sp, 268
    li a2, -1
    li a3, 256
    call wcsnrtombs
    bltz a0, .l388_2
    mv s2, a0
    addi a0, sp, 12
    li a1, 1
    mv a2, s2
    mv a3, s0
    call fwrite
    bne a0, s2, .l388_2
    lw a0, 268(sp)
    bnez a0, .l388_1
.l388_0:
    li s1, 1
.l388_2:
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

localeconv:
    lui a0, %hi(__lasm_conventions)
    addi a0, a0, %lo(__lasm_conventions)
    ret

setlocale:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    sw s1, 4(sp)
    sw s2, 0(sp)
    li a2, 12
    bgeu a2, a0, .l393_0
    li s1, 0
    j .l393_1
.l393_0:
    mv s0, a1
    lui a0, %hi(.l393_2)
    addi s1, a0, %lo(.l393_2)
    beqz a1, .l393_1
    lbu a0, 0(s0)
    beqz a0, .l393_1
    lui a0, %hi(.l393_2)
    addi s1, a0, %lo(.l393_2)
    mv a0, s0
    mv a1, s1
    call strcmp
    beqz a0, .l393_1
    lui a0, %hi(.l393_3)
    addi a1, a0, %lo(.l393_3)
    mv a0, s0
    call strcmp
    beqz a0, .l393_1
    lui s2, %hi(.l393_4)
    addi s1, s2, %lo(.l393_4)
    mv a0, s0
    mv a1, s1
    call strcmp
    beqz a0, .l393_1
    lui a0, %hi(.l393_5)
    addi a1, a0, %lo(.l393_5)
    mv a0, s0
    call strcmp
    snez a0, a0
    addi a0, a0, -1
    addi s1, s2, %lo(.l393_4)
    and s1, a0, s1
.l393_1:
    mv a0, s1
    lw ra, 12(sp)
    lw s0, 8(sp)
    lw s1, 4(sp)
    lw s2, 0(sp)
    addi sp, sp, 16
    ret
    .section .rodata
.l393_2:
    .asciz "C"
.l393_3:
    .asciz "POSIX"
.l393_4:
    .asciz "C.UTF-8"
.l393_5:
    .asciz "C.utf8"
    .balign 4

strcoll:
    tail strcmp

__lasm_conventions:
    .word .l395_0, .l395_1, .l395_1, .l395_1, .l395_1, .l395_1, .l395_1, .l395_1
    .word .l395_1, .l395_1
    .zero 14,127
    .zero 2
    .section .rodata
.l395_0:
    .asciz "."
.l395_1:
    .zero 1
    .balign 4

clock_gettime:
    li a7, 403
    li a2, 0
    ecall
    bgez a0, .l396_0
    neg a1, a0
    lui a2, %hi(__lasm_errno)
    sw a1, %lo(__lasm_errno)(a2)
.l396_0:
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
    bgez a0, .l397_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
.l397_0:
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
    bgez a0, .l398_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
.l398_0:
    lw a1, 4(sp)
    lw a0, 0(sp)
    beqz a3, .l398_1
    sw a0, 0(a3)
    sw a1, 4(a3)
.l398_1:
    addi sp, sp, 16
    ret

clock:
    addi sp, sp, -16
    li a7, 403
    mv a1, sp
    li a0, 2
    li a2, 0
    ecall
    bgez a0, .l399_0
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
.l399_0:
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
    bne a1, a3, .l400_0
    li a7, 403
    mv a1, a0
    li a2, 0
    li a0, 0
    ecall
    bgez a0, .l400_1
    neg a0, a0
    lui a1, %hi(__lasm_errno)
    sw a0, %lo(__lasm_errno)(a1)
    j .l400_1
.l400_0:
    li a3, 0
.l400_1:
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
    beq s5, a1, .l402_0
    slti a0, s5, 0
    xori a0, a0, 1
    j .l402_1
.l402_0:
    lui a0, 1048400
    addi a0, a0, 1427
    sltu a0, a0, s4
.l402_1:
    add s1, s4, s1
    bnez a0, .l402_2
    lui a0, 140
    addi a0, a0, -68
    add a0, s4, a0
    sltu a1, a0, s4
    add a1, s5, a1
    j .l402_3
.l402_2:
    sltu a1, s1, s4
    add a1, s5, a1
    mv a0, s1
.l402_3:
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
    bne a0, a1, .l402_4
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
    blt s6, a3, .l402_5
    li a2, -10
.l402_5:
    add a1, a1, a2
    sw a1, 16(s0)
    sw s7, 20(s0)
    srai a1, a0, 31
    andi a1, a1, 7
    add a0, a0, a1
    li a1, 305
    sw a0, 24(s0)
    blt a1, s6, .l402_6
    andi a1, s1, 3
    addi a0, s6, 59
    beqz a1, .l402_7
    li a1, 0
    j .l402_8
.l402_4:
    li s0, 0
    lui a0, %hi(__lasm_errno)
    li a1, 75
    sw a1, %lo(__lasm_errno)(a0)
    j .l402_9
.l402_6:
    addi a0, s6, -306
    j .l402_10
.l402_7:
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
.l402_8:
    add a0, a0, a1
.l402_10:
    sw a0, 28(s0)
    sw zero, 32(s0)
.l402_9:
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

gmtime_r:
    lw a2, 4(a0)
    lw a0, 0(a0)
    mv a3, a1
    mv a1, a2
    mv a2, a3
    tail __lasm_split

localtime_r:
    lw a2, 4(a0)
    lw a0, 0(a0)
    mv a3, a1
    mv a1, a2
    mv a2, a3
    tail __lasm_split

gmtime:
    lw a1, 4(a0)
    lw a0, 0(a0)
    lui a2, %hi(__lasm_date)
    addi a2, a2, %lo(__lasm_date)
    tail __lasm_split

localtime:
    lw a1, 4(a0)
    lw a0, 0(a0)
    lui a2, %hi(__lasm_date)
    addi a2, a2, %lo(__lasm_date)
    tail __lasm_split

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
    blt a0, a3, .l407_0
    lui a2, 16
    addi a2, a2, -2
.l407_0:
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

mktime:
    tail __lasm_join

timegm:
    tail __lasm_join

__lasm_date_text:
    addi sp, sp, -208
    sw ra, 204(sp)
    sw s0, 200(sp)
    sw s1, 196(sp)
    sw s2, 192(sp)
    sw s3, 188(sp)
    sw s4, 184(sp)
    sw s5, 180(sp)
    sw s6, 176(sp)
    sw s7, 172(sp)
    sw s8, 168(sp)
    sw s9, 164(sp)
    sw s10, 160(sp)
    sw s11, 156(sp)
    sw a3, 116(sp)
    mv a6, a2
    mv s2, a0
    li a7, 37
    li s8, 47
    li s9, 43
    li t0, 45
    lui a0, 24414
    addi t1, a0, 256
    lui a0, %hi(.l410_0)
    addi a0, a0, %lo(.l410_0)
    sw a0, 56(sp)
    lui a0, %hi(.l410_1)
    addi a0, a0, %lo(.l410_1)
    sw a0, 84(sp)
    lui a0, %hi(.l410_2)
    addi a0, a0, %lo(.l410_2)
    sw a0, 52(sp)
    lui a0, %hi(.l410_3)
    addi a0, a0, %lo(.l410_3)
    sw a0, 48(sp)
    lui a0, %hi(.l410_4)
    addi a0, a0, %lo(.l410_4)
    sw a0, 44(sp)
    lui a0, %hi(.l410_5)
    addi a0, a0, %lo(.l410_5)
    sw a0, 80(sp)
    lui a0, 599186
    addi a0, a0, 1171
    sw a0, 88(sp)
    lui a0, %hi(.l410_6)
    addi a0, a0, %lo(.l410_6)
    sw a0, 8(sp)
    lui a0, %hi(.l410_7)
    addi a0, a0, %lo(.l410_7)
    sw a0, 40(sp)
    lui a0, %hi(__lasm_days)
    addi a0, a0, %lo(__lasm_days)
    sw a0, 36(sp)
    lui a0, %hi(__lasm_months)
    addi a0, a0, %lo(__lasm_months)
    sw a0, 68(sp)
    lui a0, %hi(.l410_8)
    addi a0, a0, %lo(.l410_8)
    sw a0, 76(sp)
    lui a0, 6
    addi a0, a0, -983
    sw a0, 64(sp)
    lui a0, 16
    addi a0, a0, -1
    sw a0, 60(sp)
    lui a0, 174763
    addi a0, a0, -1365
    sw a0, 72(sp)
    lui a0, %hi(.l410_9)
    addi a0, a0, %lo(.l410_9)
    sw a0, 32(sp)
    lui a0, %hi(.l410_10)
    addi a0, a0, %lo(.l410_10)
    sw a0, 28(sp)
    lui a0, %hi(.l410_11)
    addi a0, a0, %lo(.l410_11)
    sw a0, 24(sp)
    lui a0, %hi(.l410_12)
    addi a0, a0, %lo(.l410_12)
    sw a0, 20(sp)
    li s7, 10
    lui a0, %hi(.l410_13)
    addi a0, a0, %lo(.l410_13)
    sw a0, 4(sp)
    lui a0, %hi(.l410_14)
    addi a0, a0, %lo(.l410_14)
    sw a0, 16(sp)
    lui a0, %hi(.l410_15)
    addi a0, a0, %lo(.l410_15)
    sw a0, 12(sp)
    addi t2, sp, 120
    li s1, 48
    li t3, 95
    sw a2, 96(sp)
    sw t1, 92(sp)
.l410_16:
    lbu a0, 0(a1)
    beq a0, a7, .l410_17
    beqz a0, .l410_18
    lw a2, 8(s2)
    lw a3, 4(s2)
    bgeu a2, a3, .l410_19
    lw a3, 116(sp)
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
.l410_19:
    addi a2, a2, 1
    sw a2, 8(s2)
    mv s0, a1
    j .l410_20
.l410_17:
    li a2, 0
    li s10, 0
    li a3, 1
    lw t4, 116(sp)
    mv s0, a1
.l410_21:
    addi s0, s0, 1
.l410_22:
    lbu s4, 0(s0)
    blt s8, s4, .l410_23
    beq s4, s9, .l410_24
    beq s4, t0, .l410_24
    j .l410_25
.l410_23:
    beq s4, s1, .l410_24
    bne s4, t3, .l410_26
.l410_24:
    addi s0, s0, 1
    mv s10, s4
    j .l410_22
.l410_25:
    li a0, 35
    bne s4, a0, .l410_27
    li a3, 0
    li a2, 1
    j .l410_21
.l410_26:
    li a0, 94
    bne s4, a0, .l410_27
    li t4, 1
    j .l410_21
.l410_27:
    addi a0, s4, -48
    li s11, 0
    li a4, 9
    bltu a4, a0, .l410_28
    mv a0, s0
.l410_29:
    bge s11, t1, .l410_30
    mul a4, s11, s7
    add a4, s4, a4
    addi s11, a4, -48
.l410_30:
    lbu s4, 1(a0)
    addi s0, a0, 1
    addi a4, s4, -48
    mv a0, s0
    bltu a4, s7, .l410_29
.l410_28:
    li a0, 79
    beq s4, a0, .l410_31
    li a0, 69
    bne s4, a0, .l410_32
.l410_31:
    lbu s4, 1(s0)
    addi s0, s0, 1
.l410_32:
    lw s3, 20(a6)
    srai s6, s3, 31
    addi s5, s3, 1900
    sltu a0, s5, s3
    add t5, s6, a0
    li t6, 1
    li a5, 48
    li a0, 100
    li a4, 96
    blt a4, s4, .l410_33
    li a4, 76
    bge a4, s4, .l410_34
    li a2, 84
    bge a2, s4, .l410_35
    li a2, 87
    blt a2, s4, .l410_36
    li a0, 85
    beq s4, a0, .l410_37
    li a0, 86
    beq s4, a0, .l410_38
    li a0, 87
    bne s4, a0, .l410_39
    lw a0, 24(a6)
    lw a1, 28(a6)
    addi a0, a0, 6
    lw a4, 88(sp)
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
    j .l410_40
.l410_33:
    li a4, 108
    bge a4, s4, .l410_41
    li a2, 115
    bge a2, s4, .l410_42
    li a2, 119
    blt a2, s4, .l410_43
    li a2, 116
    beq s4, a2, .l410_44
    li a0, 117
    beq s4, a0, .l410_45
    li a0, 119
    bne s4, a0, .l410_39
    lw s5, 24(a6)
    j .l410_46
.l410_34:
    li a3, 67
    blt a3, s4, .l410_47
    li a3, 64
    bge a3, s4, .l410_48
    li a3, 65
    beq s4, a3, .l410_49
    li a3, 66
    beq s4, a3, .l410_50
    li a0, 67
    bne s4, a0, .l410_39
    li a2, 100
    mv a0, s5
    mv a1, t5
    li a3, 0
    mv s4, t5
    call __divdi3
    mv s6, a0
    mv s3, a1
    li a2, 100
    mv a0, s5
    mv a1, s4
    li a3, 0
    call __moddi3
    li t6, 1
    li a5, 48
    srai a1, a1, 31
    add s3, a1, s3
    add s5, a1, s6
    sltu a0, s5, a1
    add t5, s3, a0
    j .l410_51
.l410_41:
    li a3, 102
    blt a3, s4, .l410_52
    li a3, 98
    bge a3, s4, .l410_53
    lw s5, 84(sp)
    li a0, 99
    beq s4, a0, .l410_54
    li a0, 100
    beq s4, a0, .l410_55
    li a0, 101
    bne s4, a0, .l410_39
    lw s5, 12(a6)
    srai t5, s5, 31
    li a5, 32
    j .l410_56
.l410_47:
    li a0, 70
    bge a0, s4, .l410_57
    li a0, 71
    beq s4, a0, .l410_38
    li a0, 72
    beq s4, a0, .l410_58
    li a0, 73
    beq s4, a0, .l410_59
    j .l410_39
.l410_52:
    li a3, 105
    bge a3, s4, .l410_60
    li a0, 106
    beq s4, a0, .l410_61
    li a0, 107
    beq s4, a0, .l410_62
    li a0, 108
    bne s4, a0, .l410_39
    li a5, 32
.l410_59:
    lw a0, 8(a6)
    lw a1, 72(sp)
    mulh a1, a0, a1
    srli a2, a1, 31
    srai a1, a1, 1
    add a1, a1, a2
    li a2, 12
    mul a1, a1, a2
    sub s5, a0, a1
    bnez s5, .l410_63
    li s5, 12
    j .l410_63
.l410_35:
    li a2, 81
    bge a2, s4, .l410_64
    li a0, 82
    beq s4, a0, .l410_65
    li a0, 83
    beq s4, a0, .l410_66
    li a0, 84
    beq s4, a0, .l410_67
    j .l410_39
.l410_42:
    li a2, 111
    bge a2, s4, .l410_68
    li a2, 112
    beq s4, a2, .l410_69
    li a0, 114
    beq s4, a0, .l410_70
    li a0, 115
    bne s4, a0, .l410_39
    addi a0, sp, 120
    li a2, 36
    mv a1, a6
    call memcpy
    addi a0, sp, 120
    call __lasm_join
    li t6, 1
    mv s5, a0
    mv t5, a1
    li a5, 32
    j .l410_51
.l410_36:
    li a2, 88
    beq s4, a2, .l410_67
    li a2, 89
    beq s4, a2, .l410_51
    li a2, 90
    bne s4, a2, .l410_39
    andi a1, a3, 1
    lw a3, 40(sp)
    bnez a1, .l410_71
    lw a3, 8(sp)
.l410_71:
    neg a1, a1
    and t4, a1, t4
    j .l410_72
.l410_43:
    li a0, 120
    beq s4, a0, .l410_73
    li a0, 121
    beq s4, a0, .l410_74
    li a0, 122
    bne s4, a0, .l410_39
    lw a0, 32(a6)
    bltz a0, .l410_20
    sb s9, 120(sp)
    li a0, 4
.l410_75:
    add a1, t2, a0
    addi a0, a0, -1
    sb s1, 0(a1)
    bnez a0, .l410_75
    lw a0, 8(s2)
    lw a1, 4(s2)
    sb zero, 125(sp)
    bgeu a0, a1, .l410_76
    lw a1, 0(s2)
    add a0, a1, a0
    sb s9, 0(a0)
    lw a0, 8(s2)
.l410_76:
    addi a0, a0, 1
    andi a1, s10, 255
    sw a0, 8(s2)
    beq a1, t3, .l410_77
    li a3, 1
    bne a1, t0, .l410_78
.l410_77:
    li a2, 1
.l410_79:
    add a3, t2, a2
    lbu a3, 0(a3)
    bne a3, s1, .l410_80
    bne a1, t3, .l410_81
    lw a3, 4(s2)
    bgeu a0, a3, .l410_82
    lw a3, 0(s2)
    add a0, a3, a0
    li a3, 32
    sb a3, 0(a0)
    lw a0, 8(s2)
.l410_82:
    addi a0, a0, 1
    sw a0, 8(s2)
.l410_81:
    addi a2, a2, 1
    li a3, 4
    bne a2, a3, .l410_79
    j .l410_78
.l410_48:
    beqz s4, .l410_83
    bne s4, a7, .l410_39
    lw a3, 52(sp)
    j .l410_72
.l410_53:
    li a3, 97
    beq s4, a3, .l410_49
    li a3, 98
    beq s4, a3, .l410_50
    j .l410_39
.l410_57:
    li a0, 68
    beq s4, a0, .l410_73
    li a0, 70
    bne s4, a0, .l410_39
    lw s5, 48(sp)
    j .l410_54
.l410_60:
    li a3, 103
    beq s4, a3, .l410_38
    li a3, 104
    bne s4, a3, .l410_39
.l410_50:
    lw a1, 16(a6)
    li a3, 12
    bltu a1, a3, .l410_84
    lui a1, %hi(.l410_15)
    addi a3, a1, %lo(.l410_15)
    j .l410_85
.l410_38:
    lw a0, 24(a6)
    lw a1, 28(a6)
    addi a0, a0, 6
    lw a2, 88(sp)
    mulh a2, a0, a2
    add a2, a2, a0
    srli a3, a2, 31
    srai a2, a2, 2
    add a2, a2, a3
    slli a3, a2, 3
    add a0, a2, a0
    sub a3, a3, a0
    add a1, a1, a3
    li a0, -4
    sw a1, 108(sp)
    blt a0, a1, .l410_86
    addi s5, s3, 1899
    sltu a0, s5, s3
    add a1, s6, a0
    li a2, 400
    mv a0, s5
    mv s3, a1
    li a3, 0
    call __moddi3
    andi a2, a0, 3
    li a1, 0
    bnez a2, .l410_87
    lw a1, 64(sp)
    mul a1, a0, a1
    addi a1, a1, 1308
    slli a2, a1, 14
    slli a1, a1, 16
    srli a1, a1, 18
    or a1, a1, a2
    lw a2, 60(sp)
    and a1, a1, a2
    sltiu a1, a1, 655
    xori a1, a1, 1
    andi a0, a0, 12
    seqz a0, a0
    or a1, a1, a0
.l410_87:
    lw a0, 108(sp)
    add a1, a0, a1
    addi a0, a1, 368
    li a5, 48
    mv t5, s3
    j .l410_88
.l410_64:
    li a2, 77
    beq s4, a2, .l410_89
    li a2, 80
    bne s4, a2, .l410_39
    lw a1, 8(a6)
    lw a3, 16(sp)
    li a2, 11
    blt a2, a1, .l410_90
    lw a3, 4(sp)
.l410_90:
    li t4, 0
    j .l410_72
.l410_68:
    li a2, 109
    beq s4, a2, .l410_91
    lw a3, 56(sp)
    li a2, 110
    beq s4, a2, .l410_72
    j .l410_39
.l410_49:
    lw a1, 24(a6)
    li a3, 7
    bltu a1, a3, .l410_92
    lw a3, 12(sp)
    j .l410_85
.l410_67:
    lw s5, 80(sp)
    j .l410_54
.l410_73:
    lw s5, 76(sp)
    j .l410_54
.l410_84:
    mul a3, a1, s7
    lw a1, 68(sp)
    j .l410_93
.l410_86:
    li a2, 400
    mv a0, s5
    sw t5, 112(sp)
    mv a1, t5
    li a3, 0
    call __moddi3
    andi a2, a0, 3
    li a1, 0
    bnez a2, .l410_94
    lw a1, 64(sp)
    mul a1, a0, a1
    addi a1, a1, 1308
    slli a2, a1, 14
    slli a1, a1, 16
    srli a1, a1, 18
    or a1, a1, a2
    lw a2, 60(sp)
    and a1, a1, a2
    sltiu a1, a1, 655
    xori a1, a1, 1
    andi a0, a0, 12
    seqz a0, a0
    or a1, a1, a0
.l410_94:
    addi a0, a1, 362
    lw t5, 112(sp)
    lw a2, 108(sp)
    blt a2, a0, .l410_95
    addi s5, s3, 1901
    sltu a1, s5, s3
    add t5, s6, a1
.l410_95:
    addi a1, a2, 3
    slt a0, a2, a0
    neg a0, a0
    and a0, a0, a1
    li a5, 48
.l410_88:
    li a1, 71
    beq s4, a1, .l410_96
    li a1, 86
    bne s4, a1, .l410_97
    lw a1, 88(sp)
    mulh a1, a0, a1
    add a0, a1, a0
    srli a1, a0, 31
    srai a0, a0, 2
    add a0, a0, a1
    addi s5, a0, 1
    srai t5, s5, 31
    j .l410_96
.l410_61:
    lw s5, 28(a6)
    addi s5, s5, 1
    srai t5, s5, 31
    li t6, 3
    j .l410_51
.l410_92:
    mul a3, a1, s7
    lw a1, 36(sp)
.l410_93:
    add a3, a1, a3
.l410_85:
    addi a1, s4, -97
    or t4, t4, a2
    li a2, 7
    bltu a2, a1, .l410_72
    li a2, 131
    srl a1, a2, a1
    andi a1, a1, 1
    beqz a1, .l410_72
    li a0, 3
    j .l410_72
.l410_65:
    lw s5, 44(sp)
    j .l410_54
.l410_69:
    andi a2, a3, 1
    lw a3, 32(sp)
    lw a1, 28(sp)
    bnez a2, .l410_98
    lui a1, %hi(.l410_14)
    addi a3, a1, %lo(.l410_14)
    lui a1, %hi(.l410_13)
    addi a1, a1, %lo(.l410_13)
.l410_98:
    lw a2, 8(a6)
    li a4, 11
    blt a4, a2, .l410_72
    mv a3, a1
    j .l410_72
.l410_55:
    lw s5, 12(a6)
    j .l410_63
.l410_62:
    li a5, 32
.l410_58:
    lw s5, 8(a6)
    j .l410_63
.l410_37:
    lw a0, 28(a6)
    lw a1, 24(a6)
    sub a0, a0, a1
    addi a0, a0, 7
    lw a1, 88(sp)
    mulh a1, a0, a1
    add a0, a1, a0
.l410_40:
    srli s5, a0, 31
    srai a0, a0, 2
    add s5, a0, s5
    j .l410_63
.l410_44:
    lw a3, 20(sp)
.l410_72:
    li a1, 0
.l410_99:
    add a2, a3, a1
    lbu a2, 0(a2)
    beqz a2, .l410_100
    addi a1, a1, 1
    bne a0, a1, .l410_99
    mv a1, a0
.l410_100:
    bge a1, s11, .l410_101
    andi a0, s10, 255
    addi a2, a0, -48
    seqz a2, a2
    addi a0, a0, -43
    seqz a0, a0
    or a2, a2, a0
    li a0, 48
    bnez a2, .l410_102
    li a0, 32
.l410_102:
    lw a4, 8(s2)
    sub a2, s11, a1
.l410_103:
    lw a5, 4(s2)
    bgeu a4, a5, .l410_104
    lw a5, 0(s2)
    add a4, a5, a4
    sb a0, 0(a4)
    lw a4, 8(s2)
.l410_104:
    addi a4, a4, 1
    addi a2, a2, -1
    sw a4, 8(s2)
    bnez a2, .l410_103
    j .l410_101
.l410_105:
    lw a0, 8(s2)
    lw a2, 4(s2)
    bgeu a0, a2, .l410_106
    lbu a2, 0(a3)
    snez a4, t4
    addi a5, a2, -97
    sltiu a5, a5, 26
    and a4, a4, a5
    lw a5, 0(s2)
    neg a4, a4
    andi a4, a4, 224
    add a2, a2, a4
    add a0, a5, a0
    sb a2, 0(a0)
    lw a0, 8(s2)
.l410_106:
    addi a0, a0, 1
    sw a0, 8(s2)
    addi a1, a1, -1
    addi a3, a3, 1
.l410_101:
    bnez a1, .l410_105
    j .l410_20
.l410_83:
    addi s0, s0, -1
.l410_39:
    bltu s0, a1, .l410_20
    lw a0, 8(s2)
.l410_107:
    lw a2, 4(s2)
    bgeu a0, a2, .l410_108
    lw a2, 0(s2)
    lbu a3, 0(a1)
    add a0, a2, a0
    sb a3, 0(a0)
    lw a0, 8(s2)
.l410_108:
    addi a0, a0, 1
    addi a1, a1, 1
    sw a0, 8(s2)
    bgeu s0, a1, .l410_107
    j .l410_20
.l410_66:
    lw s5, 0(a6)
    j .l410_63
.l410_70:
    lw s5, 24(sp)
.l410_54:
    sw zero, 128(sp)
    sw zero, 124(sp)
    sw zero, 120(sp)
    beqz s11, .l410_109
    addi a0, sp, 120
    mv a1, s5
    mv a2, a6
    mv a3, t4
    mv s3, t4
    call __lasm_date_text
    mv t4, s3
    li a4, 1
    lw a6, 96(sp)
    lw a0, 128(sp)
    sub a1, s11, a0
    blez a1, .l410_109
    andi a0, s10, 255
    addi a2, a0, -48
    seqz a2, a2
    addi a0, a0, -43
    seqz a0, a0
    or a2, a2, a0
    li a0, 48
    bnez a2, .l410_110
    li a0, 32
.l410_110:
    lw a2, 8(s2)
    addi a1, a1, 1
.l410_111:
    lw a3, 4(s2)
    bgeu a2, a3, .l410_112
    lw a3, 0(s2)
    add a2, a3, a2
    sb a0, 0(a2)
    lw a2, 8(s2)
.l410_112:
    addi a2, a2, 1
    addi a1, a1, -1
    sw a2, 8(s2)
    blt a4, a1, .l410_111
.l410_109:
    mv a0, s2
    mv a1, s5
    mv a2, a6
    mv a3, t4
    call __lasm_date_text
    lw a6, 96(sp)
    li a7, 37
    li t0, 45
    lw t1, 92(sp)
    addi t2, sp, 120
    li t3, 95
    j .l410_20
.l410_45:
    lw a0, 24(a6)
    addi a0, a0, 6
    lw a1, 88(sp)
    mulh a1, a0, a1
    add a1, a1, a0
    srli a2, a1, 31
    srai a1, a1, 2
    add a1, a1, a2
    slli a2, a1, 3
    add a0, a0, a1
    sub a0, a0, a2
    addi s5, a0, 1
.l410_46:
    srai t5, s5, 31
    j .l410_51
.l410_74:
    li a2, 100
    mv a0, s5
    mv a1, t5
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
    add t5, a1, a0
    j .l410_56
.l410_89:
    lw s5, 4(a6)
    j .l410_63
.l410_91:
    lw s5, 16(a6)
    addi s5, s5, 1
.l410_63:
    srai t5, s5, 31
.l410_56:
    li t6, 2
.l410_51:
    sw a5, 108(sp)
    sw t6, 104(sp)
    bltz t5, .l410_113
    mv s3, t5
    j .l410_114
.l410_113:
    snez a0, s5
    neg s5, s5
    neg a0, a0
    sub s3, a0, t5
.l410_114:
    li a2, 0
    sw t5, 112(sp)
    srai a0, t5, 31
    sw a0, 100(sp)
    addi a3, sp, 120
.l410_115:
    mv s6, a2
    mv s4, a3
    li a2, 10
    mv a0, s5
    mv a1, s3
    li a3, 0
    call __udivdi3
    addi t2, sp, 120
    seqz a3, s3
    mul a2, a0, s7
    sub a2, s5, a2
    ori a4, a2, 48
    addi a2, s6, 1
    add a5, t2, s6
    sb a4, 0(a5)
    sltiu a4, s5, 10
    and a4, a3, a4
    addi a3, s4, 1
    mv s5, a0
    mv s3, a1
    beqz a4, .l410_115
    andi a1, s10, 255
    addi a0, a1, -45
    seqz a0, a0
    addi a3, a1, -95
    seqz a3, a3
    or a4, a3, a0
    li a3, 32
    bnez a4, .l410_116
    li a3, 48
.l410_116:
    li t0, 45
    li a4, 1
    lw a5, 108(sp)
    lw a6, 104(sp)
    beqz a1, .l410_117
    mv a5, a3
.l410_117:
    addi a0, a0, -1
    and a0, a0, a6
    lw t1, 92(sp)
    li t3, 95
    lw a3, 112(sp)
    blt a0, s11, .l410_118
    mv s11, a0
.l410_118:
    lw a0, 8(s2)
    lw a6, 96(sp)
    li a7, 37
    lw t4, 100(sp)
    bgez a3, .l410_119
    bne a5, s1, .l410_119
    lw a1, 4(s2)
    bgeu a0, a1, .l410_120
    lw a1, 0(s2)
    add a0, a1, a0
    sb t0, 0(a0)
    lw a0, 8(s2)
.l410_120:
    addi a0, a0, 1
    sw a0, 8(s2)
.l410_119:
    add a1, s11, t4
    sub a1, a1, a2
    blez a1, .l410_121
    sub a1, t4, s6
    add s11, s11, a1
.l410_122:
    lw a1, 4(s2)
    bgeu a0, a1, .l410_123
    lw a1, 0(s2)
    add a0, a1, a0
    sb a5, 0(a0)
    lw a0, 8(s2)
.l410_123:
    addi a0, a0, 1
    addi s11, s11, -1
    sw a0, 8(s2)
    bltu a4, s11, .l410_122
.l410_121:
    bgez a3, .l410_124
    beq a5, s1, .l410_124
    lw a1, 4(s2)
    bgeu a0, a1, .l410_125
    lw a1, 0(s2)
    add a0, a1, a0
    sb t0, 0(a0)
    lw a0, 8(s2)
.l410_125:
    addi a0, a0, 1
    sw a0, 8(s2)
.l410_124:
    not a1, s6
.l410_126:
    lw a2, 4(s2)
    bgeu a0, a2, .l410_127
    lw a2, 0(s2)
    lbu a3, 0(s4)
    add a0, a2, a0
    sb a3, 0(a0)
    lw a0, 8(s2)
.l410_127:
    addi a0, a0, 1
    sw a0, 8(s2)
    addi a1, a1, 1
    addi s4, s4, -1
    bnez a1, .l410_126
.l410_20:
    addi a1, s0, 1
    j .l410_16
.l410_97:
    li a2, 100
    mv a0, s5
    mv a1, t5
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
    add t5, a1, a0
.l410_96:
    addi a0, s4, -71
    snez a0, a0
    addi t6, a0, 1
    j .l410_51
.l410_80:
    mv a3, a2
    li a1, 4
    bltu a1, a2, .l410_20
.l410_78:
    addi a1, a3, -5
    add a2, t2, a3
.l410_128:
    lw a3, 4(s2)
    bgeu a0, a3, .l410_129
    lw a3, 0(s2)
    lbu a4, 0(a2)
    add a0, a3, a0
    sb a4, 0(a0)
    lw a0, 8(s2)
.l410_129:
    addi a0, a0, 1
    sw a0, 8(s2)
    addi a1, a1, 1
    addi a2, a2, 1
    bnez a1, .l410_128
    j .l410_20
.l410_18:
    lw ra, 204(sp)
    lw s0, 200(sp)
    lw s1, 196(sp)
    lw s2, 192(sp)
    lw s3, 188(sp)
    lw s4, 184(sp)
    lw s5, 180(sp)
    lw s6, 176(sp)
    lw s7, 172(sp)
    lw s8, 168(sp)
    lw s9, 164(sp)
    lw s10, 160(sp)
    lw s11, 156(sp)
    addi sp, sp, 208
    ret
    .section .rodata
.l410_0:
    .asciz "\n"
.l410_1:
    .asciz "%a %b %e %H:%M:%S %Y"
.l410_2:
    .asciz "%"
.l410_3:
    .asciz "%Y-%m-%d"
.l410_4:
    .asciz "%H:%M"
.l410_5:
    .asciz "%H:%M:%S"
.l410_6:
    .asciz "utc"
.l410_7:
    .asciz "UTC"
.l410_8:
    .asciz "%m/%d/%y"
.l410_9:
    .asciz "PM"
.l410_10:
    .asciz "AM"
.l410_11:
    .asciz "%I:%M:%S %p"
.l410_12:
    .asciz "\t"
.l410_13:
    .asciz "am"
.l410_14:
    .asciz "pm"
.l410_15:
    .asciz "?"
    .balign 4

strftime:
    addi sp, sp, -32
    sw ra, 28(sp)
    sw s0, 24(sp)
    sw s1, 20(sp)
    mv s1, a1
    mv s0, a0
    sw a0, 8(sp)
    sw a1, 12(sp)
    sw zero, 16(sp)
    addi a0, sp, 8
    mv a1, a2
    mv a2, a3
    li a3, 0
    call __lasm_date_text
    lw a1, 16(sp)
    li a0, 0
    bgeu a1, s1, .l411_0
    add s0, s0, a1
    sb zero, 0(s0)
    mv a0, a1
.l411_0:
    lw ra, 28(sp)
    lw s0, 24(sp)
    lw s1, 20(sp)
    addi sp, sp, 32
    ret

asctime_r:
    addi sp, sp, -32
    sw ra, 28(sp)
    sw s0, 24(sp)
    sw s1, 20(sp)
    mv s0, a1
    mv a2, a0
    sw a1, 8(sp)
    li s1, 26
    sw s1, 12(sp)
    sw zero, 16(sp)
    lui a0, %hi(.l412_0)
    addi a1, a0, %lo(.l412_0)
    addi a0, sp, 8
    li a3, 0
    call __lasm_date_text
    lw a0, 16(sp)
    bgeu a0, s1, .l412_1
    add a0, s0, a0
    sb zero, 0(a0)
.l412_1:
    mv a0, s0
    lw ra, 28(sp)
    lw s0, 24(sp)
    lw s1, 20(sp)
    addi sp, sp, 32
    ret
    .section .rodata
.l412_0:
    .asciz "%a %b %e %H:%M:%S %Y\n"
    .balign 4

asctime:
    lui a1, %hi(__lasm_date_line)
    addi a1, a1, %lo(__lasm_date_line)
    tail asctime_r

ctime_r:
    addi sp, sp, -48
    sw ra, 44(sp)
    sw s0, 40(sp)
    lw a3, 4(a0)
    lw a0, 0(a0)
    mv s0, a1
    addi a2, sp, 4
    mv a1, a3
    call __lasm_split
    beqz a0, .l414_0
    addi a0, sp, 4
    mv a1, s0
    call asctime_r
    j .l414_1
.l414_0:
    li s0, 0
.l414_1:
    mv a0, s0
    lw ra, 44(sp)
    lw s0, 40(sp)
    addi sp, sp, 48
    ret

ctime:
    lui a1, %hi(__lasm_date_line)
    addi a1, a1, %lo(__lasm_date_line)
    tail ctime_r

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
    blt a0, a1, .l420_0
    li a1, 2046
    lui a3, %hi(.l420_1)
    mv a2, a0
    blt a0, a1, .l420_2
    li a2, 2046
.l420_2:
    fld fa5, %lo(.l420_1)(a3)
    bgeu a1, a0, .l420_3
    li a0, 1023
    j .l420_4
.l420_0:
    li a1, -1023
    blt a1, a0, .l420_5
    lui a1, %hi(.l420_6)
    fld fa5, %lo(.l420_6)(a1)
    li a1, -1992
    fmul.d fa0, fa0, fa5
    bltu a1, a0, .l420_7
    lui a1, 1048575
    addi a1, a1, 1136
    bgeu a0, a1, .l420_8
    li a0, -1022
    j .l420_4
.l420_3:
    addi a0, a2, -1023
.l420_4:
    fmul.d fa0, fa0, fa5
.l420_5:
    addi a0, a0, 1023
    slli a0, a0, 20
    fmvp.d.x fa5, zero, a0
    fmul.d fa0, fa0, fa5
    ret
.l420_7:
    addi a0, a0, 969
    j .l420_5
.l420_8:
    addi a0, a0, 1938
    j .l420_4
    .section .rodata
.l420_1:
    .quad 0x7fe0000000000000
    .balign 8
.l420_6:
    .quad 0x0360000000000000
    .balign 4

scalbn.ilp32:
    li a3, 1024
    fmvp.d.x fa5, a0, a1
    blt a2, a3, .l421_0
    li a0, 2046
    lui a3, %hi(.l421_1)
    mv a1, a2
    blt a2, a0, .l421_2
    li a1, 2046
.l421_2:
    fld fa4, %lo(.l421_1)(a3)
    bgeu a0, a2, .l421_3
    li a2, 1023
    j .l421_4
.l421_0:
    li a0, -1023
    blt a0, a2, .l421_5
    lui a0, %hi(.l421_6)
    fld fa4, %lo(.l421_6)(a0)
    li a0, -1992
    fmul.d fa5, fa5, fa4
    bltu a0, a2, .l421_7
    lui a0, 1048575
    addi a0, a0, 1136
    bgeu a2, a0, .l421_8
    li a2, -1022
    j .l421_4
.l421_3:
    addi a2, a1, -1023
.l421_4:
    fmul.d fa5, fa5, fa4
.l421_5:
    addi a0, a2, 1023
    slli a0, a0, 20
    fmvp.d.x fa4, zero, a0
    fmul.d fa5, fa5, fa4
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
.l421_7:
    addi a2, a2, 969
    j .l421_5
.l421_8:
    addi a2, a2, 1938
    j .l421_4
    .section .rodata
.l421_1:
    .quad 0x7fe0000000000000
    .balign 8
.l421_6:
    .quad 0x0360000000000000
    .balign 4

ldexp:
    tail scalbn

scalbln:
    lui a1, 1048574
    addi a1, a1, -1807
    blt a1, a0, .l423_0
    mv a0, a1
.l423_0:
    lui a1, 2
    addi a1, a1, 1807
    blt a0, a1, .l423_1
    mv a0, a1
.l423_1:
    tail scalbn

scalbln.ilp32:
    lui a3, 1048574
    addi a3, a3, -1807
    blt a3, a2, .l424_0
    mv a2, a3
.l424_0:
    lui a3, 2
    addi a3, a3, 1807
    blt a2, a3, .l424_1
    mv a2, a3
.l424_1:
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
    beqz a0, .l429_0
    lui a0, %hi(.l429_1)
    fld fa5, %lo(.l429_1)(a0)
    flt.d a0, fa5, fa0
    fli.d fa5, inf
    bnez a0, .l429_2
    lui a0, %hi(.l429_3)
    fld fa5, %lo(.l429_3)(a0)
    flt.d a0, fa0, fa5
    fcvt.d.w fa5, zero
    beqz a0, .l429_4
.l429_2:
    fmv.d fa0, fa5
    ret
.l429_4:
    lui a0, %hi(.l429_5)
    fld fa5, %lo(.l429_5)(a0)
    fmul.d fa4, fa0, fa5
    fli.d fa5, 0.5
    fadd.d fa4, fa4, fa5
    fround.d fa3, fa4, rdn
    lui a0, %hi(.l429_6)
    fld fa2, %lo(.l429_6)(a0)
    lui a0, %hi(.l429_7)
    fld ft0, %lo(.l429_7)(a0)
    fcvt.w.d a0, fa4, rdn
    fmul.d fa4, fa3, fa2
    fadd.d fa4, fa0, fa4
    fmul.d fa2, fa3, ft0
    fadd.d fa0, fa2, fa4
    fsub.d ft0, fa0, fa4
    fsub.d ft1, fa0, ft0
    lui a1, %hi(.l429_8)
    fld ft2, %lo(.l429_8)(a1)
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
    lui a1, %hi(.l429_9)
    fld fa1, %lo(.l429_9)(a1)
    lui a1, %hi(.l429_10)
    fld fa0, %lo(.l429_10)(a1)
    lui a1, %hi(.l429_11)
    fld ft0, %lo(.l429_11)(a1)
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, ft0
    lui a1, %hi(.l429_12)
    fld fa0, %lo(.l429_12)(a1)
    lui a1, %hi(.l429_13)
    fld ft0, %lo(.l429_13)(a1)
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
    lui a1, %hi(.l429_14)
    fld ft0, %lo(.l429_14)(a1)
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
    blt a1, a0, .l429_15
    fsub.d fa4, fa4, fa0
    fadd.d fa3, fa3, fa4
    li a1, 1
    sub a1, a1, a0
    slli a1, a1, 20
    fmvp.d.x fa1, zero, a1
    fadd.d fa4, fa0, fa1
    lui a1, %hi(.l429_16)
    fld ft0, %lo(.l429_16)(a1)
    fsub.d fa4, fa4, fa1
    fsub.d fa2, fa0, fa4
    fadd.d fa2, fa3, fa2
    fmul.d fa3, fa1, ft0
    fmul.d fa5, fa3, fa5
    flt.d a1, fa5, fa2
    beqz a1, .l429_17
    fadd.d fa0, fa3, fa4
    tail scalbn
.l429_17:
    fli.d fa5, 0.5
    fneg.d fa5, fa5
    fmul.d fa5, fa3, fa5
    flt.d a1, fa2, fa5
    beqz a1, .l429_18
    fsub.d fa0, fa4, fa3
.l429_15:
    tail scalbn
.l429_18:
    fmv.d fa0, fa4
    tail scalbn
.l429_0:
    fmv.d fa5, fa0
    j .l429_2
    .section .rodata
    .balign 8
.l429_1:
    .quad 0x4086300000000000
.l429_3:
    .quad 0xc087500000000000
.l429_5:
    .quad 0x40471547652b82fe
.l429_6:
    .quad 0xbf962e42fee00000
.l429_7:
    .quad 0xbd9a39ef35600000
.l429_8:
    .quad 0xbb993c7673007e5f
.l429_9:
    .quad 0x3f2a01a01a01a01a
.l429_10:
    .quad 0x3f56c16c16c16c17
.l429_11:
    .quad 0x3f81111111111111
.l429_12:
    .quad 0x3fa5555555555555
.l429_13:
    .quad 0x3fc5555555555555
.l429_14:
    .quad 0x41a0000002000000
.l429_16:
    .quad 0x3cb0000000000000
    .balign 4

__lasm_exp.ilp32:
    fmvp.d.x fa4, a0, a1
    feq.d a0, fa4, fa4
    beqz a0, .l430_0
    lui a0, %hi(.l430_1)
    fld fa5, %lo(.l430_1)(a0)
    flt.d a0, fa5, fa4
    fli.d fa5, inf
    bnez a0, .l430_2
    lui a0, %hi(.l430_3)
    fld fa5, %lo(.l430_3)(a0)
    flt.d a0, fa4, fa5
    fcvt.d.w fa5, zero
    beqz a0, .l430_4
.l430_2:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
.l430_4:
    lui a0, %hi(.l430_5)
    fld fa5, %lo(.l430_5)(a0)
    fmvp.d.x fa3, a2, a3
    fmul.d fa2, fa4, fa5
    fli.d fa5, 0.5
    fadd.d fa2, fa2, fa5
    fround.d fa1, fa2, rdn
    lui a0, %hi(.l430_6)
    fld fa0, %lo(.l430_6)(a0)
    lui a0, %hi(.l430_7)
    fld ft0, %lo(.l430_7)(a0)
    fcvt.w.d a2, fa2, rdn
    fmul.d fa2, fa1, fa0
    fadd.d fa4, fa4, fa2
    fmul.d fa2, fa1, ft0
    fadd.d fa0, fa2, fa4
    fsub.d ft0, fa0, fa4
    fsub.d ft1, fa0, ft0
    lui a0, %hi(.l430_8)
    fld ft2, %lo(.l430_8)(a0)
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
    lui a0, %hi(.l430_9)
    fld fa1, %lo(.l430_9)(a0)
    lui a0, %hi(.l430_10)
    fld fa0, %lo(.l430_10)(a0)
    lui a0, %hi(.l430_11)
    fld ft0, %lo(.l430_11)(a0)
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, ft0
    lui a0, %hi(.l430_12)
    fld fa0, %lo(.l430_12)(a0)
    lui a0, %hi(.l430_13)
    fld ft0, %lo(.l430_13)(a0)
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
    lui a0, %hi(.l430_14)
    fld ft0, %lo(.l430_14)(a0)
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
    blt a0, a2, .l430_15
    fsub.d fa3, fa3, fa4
    fadd.d fa2, fa2, fa3
    li a0, 1
    sub a0, a0, a2
    slli a0, a0, 20
    fmvp.d.x fa1, zero, a0
    fadd.d fa3, fa4, fa1
    lui a0, %hi(.l430_16)
    fld fa0, %lo(.l430_16)(a0)
    fsub.d fa3, fa3, fa1
    fsub.d fa4, fa4, fa3
    fadd.d fa2, fa2, fa4
    fmul.d fa4, fa1, fa0
    fmul.d fa5, fa4, fa5
    flt.d a0, fa5, fa2
    beqz a0, .l430_17
    fadd.d fa4, fa4, fa3
    j .l430_15
.l430_17:
    fli.d fa5, 0.5
    fneg.d fa5, fa5
    fmul.d fa5, fa4, fa5
    flt.d a0, fa2, fa5
    beqz a0, .l430_18
    fsub.d fa4, fa3, fa4
    j .l430_15
.l430_18:
    fmv.d fa4, fa3
.l430_15:
    fmv.x.w a0, fa4
    fmvh.x.d a1, fa4
    tail scalbn
.l430_0:
    fmv.d fa5, fa4
    j .l430_2
    .section .rodata
    .balign 8
.l430_1:
    .quad 0x4086300000000000
.l430_3:
    .quad 0xc087500000000000
.l430_5:
    .quad 0x40471547652b82fe
.l430_6:
    .quad 0xbf962e42fee00000
.l430_7:
    .quad 0xbd9a39ef35600000
.l430_8:
    .quad 0xbb993c7673007e5f
.l430_9:
    .quad 0x3f2a01a01a01a01a
.l430_10:
    .quad 0x3f56c16c16c16c17
.l430_11:
    .quad 0x3f81111111111111
.l430_12:
    .quad 0x3fa5555555555555
.l430_13:
    .quad 0x3fc5555555555555
.l430_14:
    .quad 0x41a0000002000000
.l430_16:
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
    lui a0, %hi(.l433_0)
    fld fa5, %lo(.l433_0)(a0)
    fabs.d fa4, fa0
    flt.d a0, fa5, fa4
    beqz a0, .l433_1
    fcvt.d.w fa1, zero
.l433_2:
    lw ra, 12(sp)
    fld fs0, 0(sp)
    addi sp, sp, 16
    tail __lasm_exp
.l433_1:
    fround.d fa5, fa0, rdn
    feq.d a0, fa5, fa0
    beqz a0, .l433_3
    fcvt.w.d a0, fa0, rtz
    fli.d fa0, 1.0
    j .l433_4
.l433_3:
    lui a0, %hi(.l433_5)
    fld fa5, %lo(.l433_5)(a0)
    fli.d fa4, 0.5
    fadd.d fa4, fa0, fa4
    fround.d fs0, fa4, rdn
    flt.d a0, fa5, fs0
    beqz a0, .l433_6
    lui a0, %hi(.l433_7)
    fld fa5, %lo(.l433_7)(a0)
    lui a0, %hi(.l433_8)
    fld fa4, %lo(.l433_8)(a0)
    fsub.d fa3, fa0, fs0
    fmul.d fa5, fa3, fa5
    fmul.d fa4, fa3, fa4
    fsub.d fa2, fa4, fa3
    lui a0, %hi(.l433_9)
    fld fa1, %lo(.l433_9)(a0)
    lui a0, %hi(.l433_10)
    fld fa0, %lo(.l433_10)(a0)
    fsub.d fa4, fa4, fa2
    fmul.d fa2, fa4, fa1
    fsub.d fa2, fa2, fa5
    fmul.d ft0, fa4, fa0
    fsub.d fa2, fa2, ft0
    fsub.d fa4, fa3, fa4
    fmul.d fa1, fa4, fa1
    lui a0, %hi(.l433_11)
    fld ft0, %lo(.l433_11)(a0)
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
.l433_4:
    lw ra, 12(sp)
    fld fs0, 0(sp)
    addi sp, sp, 16
    tail scalbn
.l433_6:
    lui a0, %hi(.l433_7)
    fld fa5, %lo(.l433_7)(a0)
    lui a0, %hi(.l433_8)
    fld fa4, %lo(.l433_8)(a0)
    fmul.d fa5, fa0, fa5
    fmul.d fa4, fa0, fa4
    fsub.d fa3, fa4, fa0
    fsub.d fa4, fa4, fa3
    lui a0, %hi(.l433_9)
    fld fa3, %lo(.l433_9)(a0)
    lui a0, %hi(.l433_10)
    fld fa2, %lo(.l433_10)(a0)
    fsub.d fa1, fa0, fa4
    fmul.d ft0, fa4, fa3
    fsub.d ft0, ft0, fa5
    fmul.d fa4, fa4, fa2
    fsub.d fa4, ft0, fa4
    fmul.d fa3, fa1, fa3
    lui a0, %hi(.l433_11)
    fld ft0, %lo(.l433_11)(a0)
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
    j .l433_2
    .section .rodata
    .balign 8
.l433_0:
    .quad 0x4091300000000000
.l433_5:
    .quad 0xc08fe00000000000
.l433_7:
    .quad 0x3fe62e42fefa39ef
.l433_8:
    .quad 0x41a0000002000000
.l433_9:
    .quad 0x3fe62e4300000000
.l433_10:
    .quad 0x3e205c6110000000
.l433_11:
    .quad 0x3c7abc9e3b39803f
    .balign 4

exp2.ilp32:
    lui a2, %hi(.l434_0)
    fld fa4, %lo(.l434_0)(a2)
    fmvp.d.x fa5, a0, a1
    fabs.d fa3, fa5
    flt.d a0, fa4, fa3
    beqz a0, .l434_1
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    li a2, 0
    li a3, 0
    tail __lasm_exp
.l434_1:
    fround.d fa4, fa5, rdn
    feq.d a0, fa4, fa5
    beqz a0, .l434_2
    fcvt.w.d a2, fa5, rtz
    lui a1, 261888
    li a0, 0
    tail scalbn
.l434_2:
    lui a0, %hi(.l434_3)
    fld fa4, %lo(.l434_3)(a0)
    fli.d fa3, 0.5
    fadd.d fa3, fa5, fa3
    fround.d fa2, fa3, rdn
    flt.d a0, fa4, fa2
    beqz a0, .l434_4
    addi sp, sp, -16
    sw ra, 12(sp)
    lui a0, %hi(.l434_5)
    fld fa4, %lo(.l434_5)(a0)
    lui a0, %hi(.l434_6)
    fld fa3, %lo(.l434_6)(a0)
    fsub.d fa5, fa5, fa2
    fmul.d fa4, fa5, fa4
    fmul.d fa3, fa5, fa3
    fsd fa2, 0(sp)
    fsub.d fa2, fa3, fa5
    lui a0, %hi(.l434_7)
    fld fa1, %lo(.l434_7)(a0)
    lui a0, %hi(.l434_8)
    fld fa0, %lo(.l434_8)(a0)
    fsub.d fa3, fa3, fa2
    fmul.d fa2, fa3, fa1
    fsub.d fa2, fa2, fa4
    fmul.d ft0, fa3, fa0
    fsub.d fa2, fa2, ft0
    fsub.d fa3, fa5, fa3
    fmul.d fa1, fa3, fa1
    lui a0, %hi(.l434_9)
    fld ft0, %lo(.l434_9)(a0)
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
.l434_4:
    lui a0, %hi(.l434_5)
    fld fa4, %lo(.l434_5)(a0)
    lui a0, %hi(.l434_6)
    fld fa3, %lo(.l434_6)(a0)
    fmul.d fa4, fa5, fa4
    fmul.d fa3, fa5, fa3
    fsub.d fa2, fa3, fa5
    fsub.d fa3, fa3, fa2
    lui a0, %hi(.l434_7)
    fld fa2, %lo(.l434_7)(a0)
    lui a0, %hi(.l434_8)
    fld fa1, %lo(.l434_8)(a0)
    fsub.d fa0, fa5, fa3
    fmul.d ft0, fa3, fa2
    fsub.d ft0, ft0, fa4
    fmul.d fa3, fa3, fa1
    fsub.d fa3, ft0, fa3
    fmul.d fa2, fa0, fa2
    lui a0, %hi(.l434_9)
    fld ft0, %lo(.l434_9)(a0)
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
.l434_0:
    .quad 0x4091300000000000
.l434_3:
    .quad 0xc08fe00000000000
.l434_5:
    .quad 0x3fe62e42fefa39ef
.l434_6:
    .quad 0x41a0000002000000
.l434_7:
    .quad 0x3fe62e4300000000
.l434_8:
    .quad 0x3e205c6110000000
.l434_9:
    .quad 0x3c7abc9e3b39803f
    .balign 4

exp10:
    lui a0, %hi(.l435_0)
    fld fa5, %lo(.l435_0)(a0)
    fabs.d fa4, fa0
    flt.d a0, fa5, fa4
    beqz a0, .l435_1
    fli.d fa5, 3.0
    fmul.d fa0, fa0, fa5
    fcvt.d.w fa1, zero
    tail __lasm_exp
.l435_1:
    lui a0, %hi(.l435_2)
    fld fa5, %lo(.l435_2)(a0)
    lui a0, %hi(.l435_3)
    fld fa4, %lo(.l435_3)(a0)
    fmul.d fa5, fa0, fa5
    fmul.d fa4, fa0, fa4
    fsub.d fa3, fa4, fa0
    fsub.d fa4, fa4, fa3
    lui a0, %hi(.l435_4)
    fld fa3, %lo(.l435_4)(a0)
    lui a0, %hi(.l435_5)
    fld fa2, %lo(.l435_5)(a0)
    fsub.d fa1, fa0, fa4
    fmul.d ft0, fa4, fa3
    fsub.d ft0, ft0, fa5
    fmul.d fa4, fa4, fa2
    fadd.d fa4, fa4, ft0
    fmul.d fa3, fa1, fa3
    lui a0, %hi(.l435_6)
    fld ft0, %lo(.l435_6)(a0)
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
.l435_0:
    .quad 0x4079000000000000
.l435_2:
    .quad 0x40026bb1bbb55516
.l435_3:
    .quad 0x41a0000002000000
.l435_4:
    .quad 0x40026bb1b8000000
.l435_5:
    .quad 0x3e5daaa8b0000000
.l435_6:
    .quad 0xbcaf48ad494ea3e9
    .balign 4

exp10.ilp32:
    lui a2, %hi(.l436_0)
    fld fa4, %lo(.l436_0)(a2)
    fmvp.d.x fa5, a0, a1
    fabs.d fa3, fa5
    flt.d a0, fa4, fa3
    beqz a0, .l436_1
    fli.d fa4, 3.0
    fmul.d fa5, fa5, fa4
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    li a2, 0
    li a3, 0
    tail __lasm_exp
.l436_1:
    lui a0, %hi(.l436_2)
    fld fa4, %lo(.l436_2)(a0)
    lui a0, %hi(.l436_3)
    fld fa3, %lo(.l436_3)(a0)
    fmul.d fa4, fa5, fa4
    fmul.d fa3, fa5, fa3
    fsub.d fa2, fa3, fa5
    fsub.d fa3, fa3, fa2
    lui a0, %hi(.l436_4)
    fld fa2, %lo(.l436_4)(a0)
    lui a0, %hi(.l436_5)
    fld fa1, %lo(.l436_5)(a0)
    fsub.d fa0, fa5, fa3
    fmul.d ft0, fa3, fa2
    fsub.d ft0, ft0, fa4
    fmul.d fa3, fa3, fa1
    fadd.d fa3, fa3, ft0
    fmul.d fa2, fa0, fa2
    lui a0, %hi(.l436_6)
    fld ft0, %lo(.l436_6)(a0)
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
.l436_0:
    .quad 0x4079000000000000
.l436_2:
    .quad 0x40026bb1bbb55516
.l436_3:
    .quad 0x41a0000002000000
.l436_4:
    .quad 0x40026bb1b8000000
.l436_5:
    .quad 0x3e5daaa8b0000000
.l436_6:
    .quad 0xbcaf48ad494ea3e9
    .balign 4

__lasm_expm1:
    lui a0, %hi(.l437_0)
    fld fa5, %lo(.l437_0)(a0)
    fmul.d fa5, fa0, fa5
    fli.d fa4, 0.5
    fadd.d fa5, fa5, fa4
    fround.d fa3, fa5, rdn
    lui a0, %hi(.l437_1)
    fld fa2, %lo(.l437_1)(a0)
    lui a0, %hi(.l437_2)
    fld fa1, %lo(.l437_2)(a0)
    fcvt.w.d a0, fa5, rdn
    fmul.d fa5, fa3, fa2
    fadd.d fa5, fa0, fa5
    fmul.d fa2, fa3, fa1
    fadd.d fa1, fa2, fa5
    fsub.d fa0, fa1, fa5
    fsub.d ft0, fa1, fa0
    lui a1, %hi(.l437_3)
    fld ft1, %lo(.l437_3)(a1)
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
    lui a1, %hi(.l437_4)
    fld fa1, %lo(.l437_4)(a1)
    lui a1, %hi(.l437_5)
    fld fa0, %lo(.l437_5)(a1)
    lui a1, %hi(.l437_6)
    fld ft0, %lo(.l437_6)(a1)
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, ft0
    lui a1, %hi(.l437_7)
    fld fa0, %lo(.l437_7)(a1)
    lui a1, %hi(.l437_8)
    fld ft0, %lo(.l437_8)(a1)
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
    lui a1, %hi(.l437_9)
    fld fa0, %lo(.l437_9)(a1)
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
.l437_0:
    .quad 0x40471547652b82fe
.l437_1:
    .quad 0xbf962e42fee00000
.l437_2:
    .quad 0xbd9a39ef35600000
.l437_3:
    .quad 0xbb993c7673007e5f
.l437_4:
    .quad 0x3f2a01a01a01a01a
.l437_5:
    .quad 0x3f56c16c16c16c17
.l437_6:
    .quad 0x3f81111111111111
.l437_7:
    .quad 0x3fa5555555555555
.l437_8:
    .quad 0x3fc5555555555555
.l437_9:
    .quad 0x41a0000002000000
    .balign 4

__lasm_expm1.ilp32:
    lui a3, %hi(.l438_0)
    fld fa5, %lo(.l438_0)(a3)
    fmvp.d.x fa4, a1, a2
    fmul.d fa5, fa4, fa5
    fli.d fa3, 0.5
    fadd.d fa5, fa5, fa3
    fround.d fa2, fa5, rdn
    lui a1, %hi(.l438_1)
    fld fa1, %lo(.l438_1)(a1)
    lui a1, %hi(.l438_2)
    fld fa0, %lo(.l438_2)(a1)
    fcvt.w.d a1, fa5, rdn
    fmul.d fa5, fa2, fa1
    fadd.d fa5, fa4, fa5
    fmul.d fa4, fa2, fa0
    fadd.d fa1, fa4, fa5
    fsub.d fa0, fa1, fa5
    fsub.d ft0, fa1, fa0
    lui a2, %hi(.l438_3)
    fld ft1, %lo(.l438_3)(a2)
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
    lui a2, %hi(.l438_4)
    fld fa1, %lo(.l438_4)(a2)
    lui a2, %hi(.l438_5)
    fld fa0, %lo(.l438_5)(a2)
    lui a2, %hi(.l438_6)
    fld ft0, %lo(.l438_6)(a2)
    fmul.d fa1, fa4, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa4, fa1
    fadd.d fa1, fa1, ft0
    lui a2, %hi(.l438_7)
    fld fa0, %lo(.l438_7)(a2)
    lui a2, %hi(.l438_8)
    fld ft0, %lo(.l438_8)(a2)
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
    lui a2, %hi(.l438_9)
    fld fa0, %lo(.l438_9)(a2)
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
.l438_0:
    .quad 0x40471547652b82fe
.l438_1:
    .quad 0xbf962e42fee00000
.l438_2:
    .quad 0xbd9a39ef35600000
.l438_3:
    .quad 0xbb993c7673007e5f
.l438_4:
    .quad 0x3f2a01a01a01a01a
.l438_5:
    .quad 0x3f56c16c16c16c17
.l438_6:
    .quad 0x3f81111111111111
.l438_7:
    .quad 0x3fa5555555555555
.l438_8:
    .quad 0x3fc5555555555555
.l438_9:
    .quad 0x41a0000002000000
    .balign 4

expm1:
    fcvt.d.w fa5, zero
    flt.d a0, fa0, fa5
    flt.d a1, fa5, fa0
    or a0, a1, a0
    beqz a0, .l439_0
    lui a0, %hi(.l439_1)
    fld fa5, %lo(.l439_1)(a0)
    fabs.d fa4, fa0
    flt.d a0, fa4, fa5
    beqz a0, .l439_2
.l439_0:
    fmv.d fa5, fa0
.l439_3:
    fmv.d fa0, fa5
    ret
.l439_2:
    lui a0, %hi(.l439_4)
    fld fa5, %lo(.l439_4)(a0)
    flt.d a0, fa5, fa0
    beqz a0, .l439_5
    fcvt.d.w fa1, zero
    tail __lasm_exp
.l439_5:
    lui a0, %hi(.l439_6)
    fld fa5, %lo(.l439_6)(a0)
    flt.d a0, fa0, fa5
    fli.d fa5, -1.0
    bnez a0, .l439_3
    lui a0, %hi(.l439_7)
    fld fa5, %lo(.l439_7)(a0)
    flt.d a0, fa4, fa5
    beqz a0, .l439_8
    fmul.d fa5, fa0, fa0
    fli.d fa4, 0.5
    fmul.d fa4, fa5, fa4
    fadd.d fa3, fa4, fa0
    fsub.d fa2, fa0, fa3
    fadd.d fa4, fa4, fa2
    lui a0, %hi(.l439_9)
    fld fa2, %lo(.l439_9)(a0)
    lui a0, %hi(.l439_10)
    fld fa1, %lo(.l439_10)(a0)
    lui a0, %hi(.l439_11)
    fld ft0, %lo(.l439_11)(a0)
    fmul.d fa2, fa0, fa2
    fadd.d fa2, fa2, fa1
    fmul.d fa2, fa2, fa0
    fadd.d fa2, fa2, ft0
    lui a0, %hi(.l439_12)
    fld fa1, %lo(.l439_12)(a0)
    fmul.d fa2, fa2, fa0
    lui a0, %hi(.l439_13)
    fld ft0, %lo(.l439_13)(a0)
    fadd.d fa2, fa2, fa1
    fmul.d fa5, fa5, fa0
    fmul.d fa2, fa2, fa0
    fadd.d fa2, fa2, ft0
    fmul.d fa5, fa5, fa2
    fadd.d fa5, fa4, fa5
    fadd.d fa5, fa3, fa5
    j .l439_3
.l439_8:
    addi sp, sp, -16
    sw ra, 12(sp)
    call __lasm_expm1
    fmv.d fa5, fa0
    lw ra, 12(sp)
    addi sp, sp, 16
    j .l439_3
    .section .rodata
    .balign 8
.l439_1:
    .quad 0x3c90000000000000
.l439_4:
    .quad 0x4086280000000000
.l439_6:
    .quad 0xc044000000000000
.l439_7:
    .quad 0x3f761e4f765fd8ae
.l439_9:
    .quad 0x3f2a01a01a01a01a
.l439_10:
    .quad 0x3f56c16c16c16c17
.l439_11:
    .quad 0x3f81111111111111
.l439_12:
    .quad 0x3fa5555555555555
.l439_13:
    .quad 0x3fc5555555555555
    .balign 4

expm1.ilp32:
    fmvp.d.x fa5, a0, a1
    fcvt.d.w fa4, zero
    flt.d a0, fa5, fa4
    flt.d a1, fa4, fa5
    or a0, a1, a0
    beqz a0, .l440_0
    lui a0, %hi(.l440_1)
    fld fa3, %lo(.l440_1)(a0)
    fabs.d fa4, fa5
    flt.d a0, fa4, fa3
    beqz a0, .l440_2
.l440_0:
    fmv.d fa3, fa5
.l440_3:
    fmv.x.w a0, fa3
    fmvh.x.d a1, fa3
    ret
.l440_2:
    lui a0, %hi(.l440_4)
    fld fa3, %lo(.l440_4)(a0)
    flt.d a0, fa3, fa5
    beqz a0, .l440_5
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    li a2, 0
    li a3, 0
    tail __lasm_exp
.l440_5:
    lui a0, %hi(.l440_6)
    fld fa3, %lo(.l440_6)(a0)
    flt.d a0, fa5, fa3
    fli.d fa3, -1.0
    bnez a0, .l440_3
    lui a0, %hi(.l440_7)
    fld fa3, %lo(.l440_7)(a0)
    flt.d a0, fa4, fa3
    beqz a0, .l440_8
    fmul.d fa4, fa5, fa5
    fli.d fa3, 0.5
    fmul.d fa3, fa4, fa3
    fadd.d fa2, fa3, fa5
    fsub.d fa1, fa5, fa2
    fadd.d fa3, fa3, fa1
    lui a0, %hi(.l440_9)
    fld fa1, %lo(.l440_9)(a0)
    lui a0, %hi(.l440_10)
    fld fa0, %lo(.l440_10)(a0)
    lui a0, %hi(.l440_11)
    fld ft0, %lo(.l440_11)(a0)
    fmul.d fa1, fa5, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa1, fa5
    fadd.d fa1, fa1, ft0
    lui a0, %hi(.l440_12)
    fld fa0, %lo(.l440_12)(a0)
    fmul.d fa1, fa1, fa5
    lui a0, %hi(.l440_13)
    fld ft0, %lo(.l440_13)(a0)
    fadd.d fa1, fa1, fa0
    fmul.d fa4, fa4, fa5
    fmul.d fa5, fa1, fa5
    fadd.d fa5, fa5, ft0
    fmul.d fa5, fa4, fa5
    fadd.d fa5, fa3, fa5
    fadd.d fa3, fa2, fa5
    j .l440_3
.l440_8:
    addi sp, sp, -32
    sw ra, 28(sp)
    fmv.x.w a1, fa5
    fmvh.x.d a2, fa5
    addi a0, sp, 8
    call __lasm_expm1
    fld fa3, 8(sp)
    lw ra, 28(sp)
    addi sp, sp, 32
    j .l440_3
    .section .rodata
    .balign 8
.l440_1:
    .quad 0x3c90000000000000
.l440_4:
    .quad 0x4086280000000000
.l440_6:
    .quad 0xc044000000000000
.l440_7:
    .quad 0x3f761e4f765fd8ae
.l440_9:
    .quad 0x3f2a01a01a01a01a
.l440_10:
    .quad 0x3f56c16c16c16c17
.l440_11:
    .quad 0x3f81111111111111
.l440_12:
    .quad 0x3fa5555555555555
.l440_13:
    .quad 0x3fc5555555555555
    .balign 4

__lasm_log:
    fli.d fa5, min
    flt.d a0, fa0, fa5
    neg a1, a0
    andi a1, a1, -54
    beqz a0, .l441_0
    lui a0, %hi(.l441_1)
    fld fa5, %lo(.l441_1)(a0)
    fmul.d fa0, fa0, fa5
    fmul.d fa1, fa1, fa5
.l441_0:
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
    blt a4, a0, .l441_2
    li a4, 1023
    sub a4, a4, a0
    slli a4, a4, 20
    fmvp.d.x fa4, zero, a4
    fmul.d fa4, fa1, fa4
.l441_2:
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
    lui a2, %hi(.l441_3)
    fld fa3, %lo(.l441_3)(a2)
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
    lui a2, %hi(.l441_4)
    fld fa0, %lo(.l441_4)(a2)
    fmul.d fa1, fa1, fa1
    fadd.d fa3, fa1, fa3
    fmul.d fa1, fa5, fa2
    fmul.d fa0, fa5, fa0
    lui a2, %hi(.l441_5)
    fld ft0, %lo(.l441_5)(a2)
    fli.d ft1, 0.125
    fadd.d fa0, fa0, ft1
    fmul.d fa0, fa5, fa0
    fsub.d fa0, ft0, fa0
    lui a2, %hi(.l441_6)
    fld ft0, %lo(.l441_6)(a2)
    lui a2, %hi(.l441_7)
    fld ft1, %lo(.l441_7)(a2)
    fmul.d fa0, fa5, fa0
    fsub.d fa0, ft0, fa0
    fmul.d fa0, fa5, fa0
    fsub.d fa0, ft1, fa0
    fmul.d fa0, fa5, fa0
    lui a2, %hi(.l441_8)
    fld ft0, %lo(.l441_8)(a2)
    fli.d ft1, 0.25
    fsub.d fa0, ft1, fa0
    fmul.d fa0, fa5, fa0
    fsub.d fa0, ft0, fa0
    lui a2, %hi(.l441_9)
    fld ft0, %lo(.l441_9)(a2)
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
    lui a1, %hi(.l441_10)
    fld ft1, %lo(.l441_10)(a1)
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
.l441_1:
    .quad 0x4350000000000000
.l441_3:
    .quad 0x41a0000002000000
.l441_4:
    .quad 0xbfbc71c71c71c71c
.l441_5:
    .quad 0x3fc2492492492492
.l441_6:
    .quad 0x3fc5555555555555
.l441_7:
    .quad 0x3fc999999999999a
.l441_8:
    .quad 0x3fd5555555555555
.l441_9:
    .quad 0x3fe62e42fefa2000
.l441_10:
    .quad 0x3d69ef35793c7673
    .balign 4

__lasm_log.ilp32:
    fmvp.d.x fa5, a3, a4
    fmvp.d.x fa4, a1, a2
    fli.d fa3, min
    flt.d a1, fa4, fa3
    neg a2, a1
    andi a2, a2, -54
    beqz a1, .l442_0
    lui a1, %hi(.l442_1)
    fld fa3, %lo(.l442_1)(a1)
    fmul.d fa4, fa4, fa3
    fmul.d fa5, fa5, fa3
.l442_0:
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
    blt a5, a1, .l442_2
    li a5, 1023
    sub a5, a5, a1
    slli a5, a5, 20
    fmvp.d.x fa3, zero, a5
    fmul.d fa3, fa5, fa3
.l442_2:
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
    lui a3, %hi(.l442_3)
    fld fa3, %lo(.l442_3)(a3)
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
    lui a3, %hi(.l442_4)
    fld fa0, %lo(.l442_4)(a3)
    fmul.d fa1, fa1, fa1
    fadd.d fa3, fa1, fa3
    fmul.d fa1, fa5, fa2
    fmul.d fa0, fa5, fa0
    lui a3, %hi(.l442_5)
    fld ft0, %lo(.l442_5)(a3)
    fli.d ft1, 0.125
    fadd.d fa0, fa0, ft1
    fmul.d fa0, fa5, fa0
    fsub.d fa0, ft0, fa0
    lui a3, %hi(.l442_6)
    fld ft0, %lo(.l442_6)(a3)
    lui a3, %hi(.l442_7)
    fld ft1, %lo(.l442_7)(a3)
    fmul.d fa0, fa5, fa0
    fsub.d fa0, ft0, fa0
    fmul.d fa0, fa5, fa0
    fsub.d fa0, ft1, fa0
    fmul.d fa0, fa5, fa0
    lui a3, %hi(.l442_8)
    fld ft0, %lo(.l442_8)(a3)
    fli.d ft1, 0.25
    fsub.d fa0, ft1, fa0
    fmul.d fa0, fa5, fa0
    fsub.d fa0, ft0, fa0
    lui a3, %hi(.l442_9)
    fld ft0, %lo(.l442_9)(a3)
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
    lui a2, %hi(.l442_10)
    fld ft1, %lo(.l442_10)(a2)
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
.l442_1:
    .quad 0x4350000000000000
.l442_3:
    .quad 0x41a0000002000000
.l442_4:
    .quad 0xbfbc71c71c71c71c
.l442_5:
    .quad 0x3fc2492492492492
.l442_6:
    .quad 0x3fc5555555555555
.l442_7:
    .quad 0x3fc999999999999a
.l442_8:
    .quad 0x3fd5555555555555
.l442_9:
    .quad 0x3fe62e42fefa2000
.l442_10:
    .quad 0x3d69ef35793c7673
    .balign 4

log:
    fmv.d fa5, fa0
    fclass.d a0, fa0
    andi a0, a0, 96
    beqz a0, .l443_0
    addi sp, sp, -16
    sw ra, 12(sp)
    fcvt.d.w fa1, zero
    fmv.d fa0, fa5
    call __lasm_log
    lw ra, 12(sp)
    addi sp, sp, 16
    ret
.l443_0:
    fcvt.d.w fa4, zero
    feq.d a0, fa5, fa4
    flt.d a1, fa5, fa4
    fli.d fa0, nan
    bnez a1, .l443_1
    fmv.d fa0, fa5
.l443_1:
    bnez a0, .l443_2
    ret
.l443_2:
    fli.d fa5, inf
    fneg.d fa0, fa5
    ret

log.ilp32:
    fmvp.d.x fa4, a0, a1
    fclass.d a0, fa4
    andi a0, a0, 96
    beqz a0, .l444_0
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
    j .l444_1
.l444_0:
    fcvt.d.w fa5, zero
    feq.d a0, fa4, fa5
    flt.d a1, fa4, fa5
    fli.d fa5, nan
    bnez a1, .l444_2
    fmv.d fa5, fa4
.l444_2:
    beqz a0, .l444_1
    fli.d fa5, inf
    fneg.d fa5, fa5
.l444_1:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret

log2:
    fmv.d fa5, fa0
    fclass.d a0, fa0
    andi a0, a0, 96
    beqz a0, .l445_0
    addi sp, sp, -16
    sw ra, 12(sp)
    fcvt.d.w fa1, zero
    fmv.d fa0, fa5
    call __lasm_log
    lui a0, %hi(.l445_1)
    fld fa5, %lo(.l445_1)(a0)
    lui a0, %hi(.l445_2)
    fld fa4, %lo(.l445_2)(a0)
    fmul.d fa3, fa0, fa5
    fmul.d fa4, fa0, fa4
    fsub.d fa2, fa4, fa0
    fsub.d fa4, fa4, fa2
    lui a0, %hi(.l445_3)
    fld fa2, %lo(.l445_3)(a0)
    lui a0, %hi(.l445_4)
    fld ft0, %lo(.l445_4)(a0)
    fsub.d ft1, fa0, fa4
    fmul.d ft2, fa4, fa2
    fsub.d ft2, ft2, fa3
    fmul.d fa4, fa4, ft0
    fsub.d fa4, ft2, fa4
    fmul.d fa2, ft1, fa2
    lui a0, %hi(.l445_5)
    fld ft2, %lo(.l445_5)(a0)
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
.l445_0:
    fcvt.d.w fa4, zero
    feq.d a0, fa5, fa4
    flt.d a1, fa5, fa4
    fli.d fa0, nan
    bnez a1, .l445_6
    fmv.d fa0, fa5
.l445_6:
    bnez a0, .l445_7
    ret
.l445_7:
    fli.d fa5, inf
    fneg.d fa0, fa5
    ret
    .section .rodata
    .balign 8
.l445_1:
    .quad 0x3ff71547652b82fe
.l445_2:
    .quad 0x41a0000002000000
.l445_3:
    .quad 0x3ff7154768000000
.l445_4:
    .quad 0x3e46a3e810000000
.l445_5:
    .quad 0x3c7777d0ffda0d24
    .balign 4

log2.ilp32:
    fmvp.d.x fa4, a0, a1
    fclass.d a0, fa4
    andi a0, a0, 96
    beqz a0, .l446_0
    addi sp, sp, -32
    sw ra, 28(sp)
    fmv.x.w a1, fa4
    fmvh.x.d a2, fa4
    addi a0, sp, 8
    li a3, 0
    li a4, 0
    call __lasm_log
    fld fa5, 8(sp)
    lui a0, %hi(.l446_1)
    fld fa4, %lo(.l446_1)(a0)
    lui a0, %hi(.l446_2)
    fld fa3, %lo(.l446_2)(a0)
    fmul.d fa2, fa5, fa4
    fmul.d fa3, fa5, fa3
    fsub.d fa1, fa3, fa5
    fsub.d fa3, fa3, fa1
    lui a0, %hi(.l446_3)
    fld fa1, %lo(.l446_3)(a0)
    lui a0, %hi(.l446_4)
    fld fa0, %lo(.l446_4)(a0)
    fsub.d ft0, fa5, fa3
    fmul.d ft1, fa3, fa1
    fsub.d ft1, ft1, fa2
    fmul.d fa3, fa3, fa0
    fsub.d fa3, ft1, fa3
    fmul.d fa1, ft0, fa1
    fadd.d fa3, fa1, fa3
    lui a0, %hi(.l446_5)
    fld fa1, %lo(.l446_5)(a0)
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
    j .l446_6
.l446_0:
    fcvt.d.w fa5, zero
    feq.d a0, fa4, fa5
    flt.d a1, fa4, fa5
    fli.d fa5, nan
    bnez a1, .l446_7
    fmv.d fa5, fa4
.l446_7:
    beqz a0, .l446_6
    fli.d fa5, inf
    fneg.d fa5, fa5
.l446_6:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
    .section .rodata
    .balign 8
.l446_1:
    .quad 0x3ff71547652b82fe
.l446_2:
    .quad 0x41a0000002000000
.l446_3:
    .quad 0x3ff7154768000000
.l446_4:
    .quad 0x3e46a3e810000000
.l446_5:
    .quad 0x3c7777d0ffda0d24
    .balign 4

log10:
    fmv.d fa5, fa0
    fclass.d a0, fa0
    andi a0, a0, 96
    beqz a0, .l447_0
    addi sp, sp, -16
    sw ra, 12(sp)
    fcvt.d.w fa1, zero
    fmv.d fa0, fa5
    call __lasm_log
    lui a0, %hi(.l447_1)
    fld fa5, %lo(.l447_1)(a0)
    lui a0, %hi(.l447_2)
    fld fa4, %lo(.l447_2)(a0)
    fmul.d fa3, fa0, fa5
    fmul.d fa4, fa0, fa4
    fsub.d fa2, fa4, fa0
    fsub.d fa4, fa4, fa2
    lui a0, %hi(.l447_3)
    fld fa2, %lo(.l447_3)(a0)
    lui a0, %hi(.l447_4)
    fld ft0, %lo(.l447_4)(a0)
    fsub.d ft1, fa0, fa4
    fmul.d ft2, fa4, fa2
    fsub.d ft2, ft2, fa3
    fmul.d fa4, fa4, ft0
    fsub.d fa4, ft2, fa4
    fmul.d fa2, ft1, fa2
    lui a0, %hi(.l447_5)
    fld ft2, %lo(.l447_5)(a0)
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
.l447_0:
    fcvt.d.w fa4, zero
    feq.d a0, fa5, fa4
    flt.d a1, fa5, fa4
    fli.d fa0, nan
    bnez a1, .l447_6
    fmv.d fa0, fa5
.l447_6:
    bnez a0, .l447_7
    ret
.l447_7:
    fli.d fa5, inf
    fneg.d fa0, fa5
    ret
    .section .rodata
    .balign 8
.l447_1:
    .quad 0x3fdbcb7b1526e50e
.l447_2:
    .quad 0x41a0000002000000
.l447_3:
    .quad 0x3fdbcb7b18000000
.l447_4:
    .quad 0x3e26c8d790000000
.l447_5:
    .quad 0x3c695355baaafad3
    .balign 4

log10.ilp32:
    fmvp.d.x fa4, a0, a1
    fclass.d a0, fa4
    andi a0, a0, 96
    beqz a0, .l448_0
    addi sp, sp, -32
    sw ra, 28(sp)
    fmv.x.w a1, fa4
    fmvh.x.d a2, fa4
    addi a0, sp, 8
    li a3, 0
    li a4, 0
    call __lasm_log
    fld fa5, 8(sp)
    lui a0, %hi(.l448_1)
    fld fa4, %lo(.l448_1)(a0)
    lui a0, %hi(.l448_2)
    fld fa3, %lo(.l448_2)(a0)
    fmul.d fa2, fa5, fa4
    fmul.d fa3, fa5, fa3
    fsub.d fa1, fa3, fa5
    fsub.d fa3, fa3, fa1
    lui a0, %hi(.l448_3)
    fld fa1, %lo(.l448_3)(a0)
    lui a0, %hi(.l448_4)
    fld fa0, %lo(.l448_4)(a0)
    fsub.d ft0, fa5, fa3
    fmul.d ft1, fa3, fa1
    fsub.d ft1, ft1, fa2
    fmul.d fa3, fa3, fa0
    fsub.d fa3, ft1, fa3
    fmul.d fa1, ft0, fa1
    fadd.d fa3, fa1, fa3
    lui a0, %hi(.l448_5)
    fld fa1, %lo(.l448_5)(a0)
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
    j .l448_6
.l448_0:
    fcvt.d.w fa5, zero
    feq.d a0, fa4, fa5
    flt.d a1, fa4, fa5
    fli.d fa5, nan
    bnez a1, .l448_7
    fmv.d fa5, fa4
.l448_7:
    beqz a0, .l448_6
    fli.d fa5, inf
    fneg.d fa5, fa5
.l448_6:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
    .section .rodata
    .balign 8
.l448_1:
    .quad 0x3fdbcb7b1526e50e
.l448_2:
    .quad 0x41a0000002000000
.l448_3:
    .quad 0x3fdbcb7b18000000
.l448_4:
    .quad 0x3e26c8d790000000
.l448_5:
    .quad 0x3c695355baaafad3
    .balign 4

log1p:
    fli.d fa5, inf
    flt.d a0, fa0, fa5
    flt.d a1, fa5, fa0
    or a0, a1, a0
    beqz a0, .l449_0
    lui a0, %hi(.l449_1)
    fld fa5, %lo(.l449_1)(a0)
    fabs.d fa4, fa0
    flt.d a0, fa4, fa5
    bnez a0, .l449_0
    fli.d fa4, -1.0
    fle.d a0, fa0, fa4
    bnez a0, .l449_2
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
.l449_0:
    ret
.l449_2:
    feq.d a0, fa0, fa4
    bnez a0, .l449_3
    fli.d fa0, nan
    ret
.l449_3:
    fli.d fa5, inf
    fneg.d fa0, fa5
    ret
    .section .rodata
    .balign 8
.l449_1:
    .quad 0x3c90000000000000
    .balign 4

log1p.ilp32:
    fmvp.d.x fa5, a0, a1
    fli.d fa4, inf
    flt.d a0, fa5, fa4
    flt.d a1, fa4, fa5
    or a0, a1, a0
    beqz a0, .l450_0
    lui a0, %hi(.l450_1)
    fld fa4, %lo(.l450_1)(a0)
    fabs.d fa3, fa5
    flt.d a0, fa3, fa4
    bnez a0, .l450_0
    fli.d fa4, -1.0
    fle.d a0, fa5, fa4
    bnez a0, .l450_2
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
    j .l450_0
.l450_2:
    feq.d a0, fa5, fa4
    bnez a0, .l450_3
    fli.d fa5, nan
    j .l450_0
.l450_3:
    fli.d fa5, inf
    fneg.d fa5, fa5
.l450_0:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
    .section .rodata
    .balign 8
.l450_1:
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
    bnez a0, .l451_0
    fmv.d fs1, fa1
    fcvt.d.w fa5, zero
    feq.d a0, fa1, fa5
    bnez a0, .l451_0
    feq.d a0, fs1, fs1
    feq.d a1, fs0, fs0
    and a0, a1, a0
    beqz a0, .l451_1
    lui a0, %hi(.l451_2)
    fld fa5, %lo(.l451_2)(a0)
    li s0, 0
    fabs.d fs2, fs1
    fle.d a0, fa5, fs2
    fround.d fa4, fs1, rtz
    feq.d s1, fa4, fs1
    flt.d a1, fs2, fa5
    or s1, a0, s1
    beqz a1, .l451_3
    beqz s1, .l451_3
    fmv.d fa0, fs1
    call __fixdfdi
    andi s0, a0, 1
.l451_3:
    fli.d fa0, inf
    feq.d a0, fs2, fa0
    fabs.d fa5, fs0
    beqz a0, .l451_4
    fli.d fa3, 1.0
    feq.d a0, fa5, fa3
    fcvt.d.w fa4, zero
    bnez a0, .l451_5
    flt.d a0, fa3, fa5
    flt.d a1, fa4, fs1
    xori a1, a1, 1
    bne a0, a1, .l451_0
    fmv.d fa0, fa4
    j .l451_0
.l451_4:
    fcvt.d.w fa4, zero
    feq.d a0, fs0, fa4
    bnez a0, .l451_6
    fli.d fa4, inf
    feq.d a0, fa5, fa4
    bnez a0, .l451_6
    fcvt.d.w fa4, zero
    flt.d a0, fs0, fa4
    xori a1, s1, 1
    and a0, a0, a1
    fli.d fa0, nan
    bnez a0, .l451_0
    fli.d fa0, 1.0
    feq.d a0, fa5, fa0
    bnez a0, .l451_7
    lui a0, %hi(.l451_8)
    fld fa4, %lo(.l451_8)(a0)
    flt.d a0, fa4, fs2
    beqz a0, .l451_9
    fli.d fa4, 1.0
    flt.d a0, fa4, fa5
    fcvt.d.w fa5, zero
    flt.d a1, fa5, fs1
    xori a1, a1, 1
    fli.d fa0, inf
    bne a0, a1, .l451_7
    fmv.d fa0, fa5
    j .l451_7
.l451_5:
    fli.d fa0, 1.0
    j .l451_0
.l451_6:
    fcvt.d.w fa5, zero
    feq.d a0, fs0, fa5
    flt.d a1, fs1, fa5
    xori a1, a1, 1
    bne a0, a1, .l451_10
    fmv.d fa0, fa5
.l451_10:
    beqz s0, .l451_0
    fsgnj.d fa0, fa0, fs0
    j .l451_0
.l451_9:
    fcvt.d.w fs2, zero
    fmv.d fa0, fa5
    fmv.d fa1, fs2
    call __lasm_log
    lui a0, %hi(.l451_11)
    fld fa5, %lo(.l451_11)(a0)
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
.l451_7:
    fcvt.d.w fa5, zero
    flt.d a0, fs0, fa5
    and a0, a0, s0
    beqz a0, .l451_0
    fneg.d fa0, fa0
.l451_0:
    lw ra, 44(sp)
    lw s0, 40(sp)
    lw s1, 36(sp)
    fld fs0, 24(sp)
    fld fs1, 16(sp)
    fld fs2, 8(sp)
    addi sp, sp, 48
    ret
.l451_1:
    fadd.d fa0, fs0, fs1
    j .l451_0
    .section .rodata
    .balign 8
.l451_2:
    .quad 0x4340000000000000
.l451_8:
    .quad 0x4400000000000000
.l451_11:
    .quad 0x41a0000002000000
    .balign 4

pow.ilp32:
    fmvp.d.x fa3, a0, a1
    fli.d fa5, 1.0
    feq.d a0, fa3, fa5
    bnez a0, .l452_0
    fmvp.d.x fa1, a2, a3
    fcvt.d.w fa4, zero
    feq.d a0, fa1, fa4
    bnez a0, .l452_0
    feq.d a0, fa1, fa1
    feq.d a1, fa3, fa3
    and a0, a1, a0
    beqz a0, .l452_1
    addi sp, sp, -64
    sw ra, 60(sp)
    sw s0, 56(sp)
    sw s1, 52(sp)
    lui a0, %hi(.l452_2)
    fld fa5, %lo(.l452_2)(a0)
    li s0, 0
    fabs.d fa2, fa1
    fle.d a0, fa5, fa2
    fround.d fa4, fa1, rtz
    feq.d s1, fa4, fa1
    flt.d a1, fa2, fa5
    or s1, a0, s1
    beqz a1, .l452_3
    beqz s1, .l452_3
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
.l452_3:
    fli.d fa5, inf
    feq.d a0, fa2, fa5
    fabs.d fa4, fa3
    beqz a0, .l452_4
    fli.d fa2, 1.0
    feq.d a0, fa4, fa2
    fcvt.d.w fa3, zero
    bnez a0, .l452_5
    flt.d a0, fa2, fa4
    flt.d a1, fa3, fa1
    xori a1, a1, 1
    bne a0, a1, .l452_6
    fmv.d fa5, fa3
    j .l452_6
.l452_4:
    fcvt.d.w fa5, zero
    feq.d a0, fa3, fa5
    bnez a0, .l452_7
    fli.d fa5, inf
    feq.d a0, fa4, fa5
    bnez a0, .l452_7
    fcvt.d.w fa5, zero
    flt.d a0, fa3, fa5
    xori a1, s1, 1
    and a0, a0, a1
    fli.d fa5, nan
    bnez a0, .l452_6
    fli.d fa5, 1.0
    feq.d a0, fa4, fa5
    bnez a0, .l452_8
    lui a0, %hi(.l452_9)
    fld fa5, %lo(.l452_9)(a0)
    flt.d a0, fa5, fa2
    beqz a0, .l452_10
    fli.d fa5, 1.0
    flt.d a0, fa5, fa4
    fcvt.d.w fa4, zero
    flt.d a1, fa4, fa1
    xori a1, a1, 1
    fli.d fa5, inf
    bne a0, a1, .l452_8
    fmv.d fa5, fa4
    j .l452_8
.l452_5:
    fli.d fa5, 1.0
    j .l452_6
.l452_7:
    fcvt.d.w fa4, zero
    feq.d a0, fa3, fa4
    flt.d a1, fa1, fa4
    xori a1, a1, 1
    fli.d fa5, inf
    bne a0, a1, .l452_11
    fmv.d fa5, fa4
.l452_11:
    beqz s0, .l452_6
    fsgnj.d fa5, fa5, fa3
    j .l452_6
.l452_10:
    fmv.x.w a1, fa4
    fmvh.x.d a2, fa4
    addi a0, sp, 32
    li a3, 0
    li a4, 0
    fsd fa3, 24(sp)
    fsd fa1, 16(sp)
    call __lasm_log
    fld fa5, 32(sp)
    lui a0, %hi(.l452_12)
    fld fa4, %lo(.l452_12)(a0)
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
.l452_8:
    fcvt.d.w fa4, zero
    flt.d a0, fa3, fa4
    and a0, a0, s0
    beqz a0, .l452_6
    fneg.d fa5, fa5
.l452_6:
    lw ra, 60(sp)
    lw s0, 56(sp)
    lw s1, 52(sp)
    addi sp, sp, 64
.l452_0:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
.l452_1:
    fadd.d fa5, fa3, fa1
    j .l452_0
    .section .rodata
    .balign 8
.l452_2:
    .quad 0x4340000000000000
.l452_9:
    .quad 0x4400000000000000
.l452_12:
    .quad 0x41a0000002000000
    .balign 4

cbrt:
    addi sp, sp, -16
    sw ra, 12(sp)
    fsd fs0, 0(sp)
    fmv.d fs0, fa0
    fcvt.d.w fa5, zero
    feq.d a0, fa0, fa5
    bnez a0, .l453_0
    fabs.d fa0, fs0
    fli.d fa5, inf
    flt.d a0, fa0, fa5
    beqz a0, .l453_0
    fcvt.d.w fa1, zero
    call __lasm_log
    lui a0, %hi(.l453_1)
    fld fa5, %lo(.l453_1)(a0)
    lui a0, %hi(.l453_2)
    fld fa4, %lo(.l453_2)(a0)
    fmul.d fa3, fa0, fa5
    fmul.d fa4, fa0, fa4
    fsub.d fa2, fa4, fa0
    fsub.d fa4, fa4, fa2
    lui a0, %hi(.l453_3)
    fld fa2, %lo(.l453_3)(a0)
    lui a0, %hi(.l453_4)
    fld ft0, %lo(.l453_4)(a0)
    fsub.d ft1, fa0, fa4
    fmul.d ft2, fa4, fa2
    fsub.d ft2, ft2, fa3
    fmul.d fa4, fa4, ft0
    fsub.d fa4, ft2, fa4
    fmul.d fa2, ft1, fa2
    lui a0, %hi(.l453_5)
    fld ft2, %lo(.l453_5)(a0)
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
    j .l453_6
.l453_0:
    fmv.d fa0, fs0
.l453_6:
    lw ra, 12(sp)
    fld fs0, 0(sp)
    addi sp, sp, 16
    ret
    .section .rodata
    .balign 8
.l453_1:
    .quad 0x3fd5555555555555
.l453_2:
    .quad 0x41a0000002000000
.l453_3:
    .quad 0x3fd5555558000000
.l453_4:
    .quad 0x3e25555558000000
.l453_5:
    .quad 0x3c75555555555555
    .balign 4

cbrt.ilp32:
    fmvp.d.x fa3, a0, a1
    fcvt.d.w fa5, zero
    feq.d a0, fa3, fa5
    bnez a0, .l454_0
    fabs.d fa5, fa3
    fli.d fa4, inf
    flt.d a0, fa5, fa4
    beqz a0, .l454_0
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
    lui a0, %hi(.l454_1)
    fld fa4, %lo(.l454_1)(a0)
    lui a0, %hi(.l454_2)
    fld fa3, %lo(.l454_2)(a0)
    fmul.d fa2, fa5, fa4
    fmul.d fa3, fa5, fa3
    fsub.d fa1, fa3, fa5
    fsub.d fa3, fa3, fa1
    lui a0, %hi(.l454_3)
    fld fa1, %lo(.l454_3)(a0)
    lui a0, %hi(.l454_4)
    fld fa0, %lo(.l454_4)(a0)
    fsub.d ft0, fa5, fa3
    fmul.d ft1, fa3, fa1
    fsub.d ft1, ft1, fa2
    fmul.d fa3, fa3, fa0
    fsub.d fa3, ft1, fa3
    fmul.d fa1, ft0, fa1
    fadd.d fa3, fa1, fa3
    lui a0, %hi(.l454_5)
    fld fa1, %lo(.l454_5)(a0)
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
.l454_0:
    fmv.x.w a0, fa3
    fmvh.x.d a1, fa3
    ret
    .section .rodata
    .balign 8
.l454_1:
    .quad 0x3fd5555555555555
.l454_2:
    .quad 0x41a0000002000000
.l454_3:
    .quad 0x3fd5555558000000
.l454_4:
    .quad 0x3e25555558000000
.l454_5:
    .quad 0x3c75555555555555
    .balign 4

__lasm_half_exp:
    lui a0, %hi(.l455_0)
    fld fa5, %lo(.l455_0)(a0)
    fmul.d fa5, fa0, fa5
    fli.d fa4, 0.5
    fadd.d fa5, fa5, fa4
    fround.d fa3, fa5, rdn
    lui a0, %hi(.l455_1)
    fld fa2, %lo(.l455_1)(a0)
    lui a0, %hi(.l455_2)
    fld fa1, %lo(.l455_2)(a0)
    fcvt.w.d a0, fa5, rdn
    fmul.d fa5, fa3, fa2
    fadd.d fa5, fa0, fa5
    fmul.d fa2, fa3, fa1
    fadd.d fa1, fa2, fa5
    fsub.d fa0, fa1, fa5
    fsub.d ft0, fa1, fa0
    lui a1, %hi(.l455_3)
    fld ft1, %lo(.l455_3)(a1)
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
    lui a1, %hi(.l455_4)
    fld fa1, %lo(.l455_4)(a1)
    lui a1, %hi(.l455_5)
    fld fa0, %lo(.l455_5)(a1)
    lui a1, %hi(.l455_6)
    fld ft0, %lo(.l455_6)(a1)
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, ft0
    lui a1, %hi(.l455_7)
    fld fa0, %lo(.l455_7)(a1)
    lui a1, %hi(.l455_8)
    fld ft0, %lo(.l455_8)(a1)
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
    lui a1, %hi(.l455_9)
    fld fa0, %lo(.l455_9)(a1)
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
.l455_0:
    .quad 0x40471547652b82fe
.l455_1:
    .quad 0xbf962e42fee00000
.l455_2:
    .quad 0xbd9a39ef35600000
.l455_3:
    .quad 0xbb993c7673007e5f
.l455_4:
    .quad 0x3f2a01a01a01a01a
.l455_5:
    .quad 0x3f56c16c16c16c17
.l455_6:
    .quad 0x3f81111111111111
.l455_7:
    .quad 0x3fa5555555555555
.l455_8:
    .quad 0x3fc5555555555555
.l455_9:
    .quad 0x41a0000002000000
    .balign 4

__lasm_half_exp.ilp32:
    lui a2, %hi(.l456_0)
    fld fa5, %lo(.l456_0)(a2)
    fmvp.d.x fa4, a0, a1
    fmul.d fa5, fa4, fa5
    fli.d fa3, 0.5
    fadd.d fa5, fa5, fa3
    fround.d fa2, fa5, rdn
    lui a0, %hi(.l456_1)
    fld fa1, %lo(.l456_1)(a0)
    lui a0, %hi(.l456_2)
    fld fa0, %lo(.l456_2)(a0)
    fcvt.w.d a0, fa5, rdn
    fmul.d fa5, fa2, fa1
    fadd.d fa5, fa4, fa5
    fmul.d fa4, fa2, fa0
    fadd.d fa1, fa4, fa5
    fsub.d fa0, fa1, fa5
    fsub.d ft0, fa1, fa0
    lui a1, %hi(.l456_3)
    fld ft1, %lo(.l456_3)(a1)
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
    lui a1, %hi(.l456_4)
    fld fa1, %lo(.l456_4)(a1)
    lui a1, %hi(.l456_5)
    fld fa0, %lo(.l456_5)(a1)
    lui a1, %hi(.l456_6)
    fld ft0, %lo(.l456_6)(a1)
    fmul.d fa1, fa4, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa4, fa1
    fadd.d fa1, fa1, ft0
    lui a1, %hi(.l456_7)
    fld fa0, %lo(.l456_7)(a1)
    lui a1, %hi(.l456_8)
    fld ft0, %lo(.l456_8)(a1)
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
    lui a1, %hi(.l456_9)
    fld fa0, %lo(.l456_9)(a1)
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
.l456_0:
    .quad 0x40471547652b82fe
.l456_1:
    .quad 0xbf962e42fee00000
.l456_2:
    .quad 0xbd9a39ef35600000
.l456_3:
    .quad 0xbb993c7673007e5f
.l456_4:
    .quad 0x3f2a01a01a01a01a
.l456_5:
    .quad 0x3f56c16c16c16c17
.l456_6:
    .quad 0x3f81111111111111
.l456_7:
    .quad 0x3fa5555555555555
.l456_8:
    .quad 0x3fc5555555555555
.l456_9:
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
    beqz a0, .l457_0
    lui a0, %hi(.l457_1)
    fld fa5, %lo(.l457_1)(a0)
    flt.d a0, fa0, fa5
    bnez a0, .l457_0
    lui a0, %hi(.l457_2)
    fld fa5, %lo(.l457_2)(a0)
    flt.d a0, fa0, fa5
    beqz a0, .l457_3
    lui a0, %hi(.l457_4)
    fld fa5, %lo(.l457_4)(a0)
    lui a0, %hi(.l457_5)
    fld fa4, %lo(.l457_5)(a0)
    fmul.d fa3, fs0, fs0
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa4
    lui a0, %hi(.l457_6)
    fld fa4, %lo(.l457_6)(a0)
    fmul.d fa5, fa3, fa5
    lui a0, %hi(.l457_7)
    fld fa2, %lo(.l457_7)(a0)
    fadd.d fa5, fa5, fa4
    fmul.d fa4, fa3, fs0
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa2
    fmul.d fa5, fa4, fa5
    fadd.d fs0, fa5, fs0
.l457_0:
    fmv.d fa0, fs0
    j .l457_8
.l457_3:
    lui a0, %hi(.l457_9)
    fld fa5, %lo(.l457_9)(a0)
    flt.d a0, fa5, fa0
    beqz a0, .l457_10
    lui a0, %hi(.l457_11)
    fld fa5, %lo(.l457_11)(a0)
    flt.d a0, fa5, fa0
    fli.d fa5, inf
    bnez a0, .l457_12
    call __lasm_half_exp
    fmv.d fa5, fa0
    j .l457_12
.l457_10:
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
    lui a0, %hi(.l457_13)
    fld fa2, %lo(.l457_13)(a0)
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
.l457_12:
    fsgnj.d fa0, fa5, fs0
.l457_8:
    lw ra, 12(sp)
    fld fs0, 0(sp)
    addi sp, sp, 16
    ret
    .section .rodata
    .balign 8
.l457_1:
    .quad 0x3e30000000000000
.l457_2:
    .quad 0x3f947ae147ae147b
.l457_4:
    .quad 0x3ec71de3a556c734
.l457_5:
    .quad 0x3f2a01a01a01a01a
.l457_6:
    .quad 0x3f81111111111111
.l457_7:
    .quad 0x3fc5555555555555
.l457_9:
    .quad 0x4044000000000000
.l457_11:
    .quad 0x4086380000000000
.l457_13:
    .quad 0x41a0000002000000
    .balign 4

sinh.ilp32:
    addi sp, sp, -32
    sw ra, 28(sp)
    fmvp.d.x fa1, a0, a1
    fabs.d fa5, fa1
    fli.d fa4, inf
    flt.d a0, fa5, fa4
    beqz a0, .l458_0
    lui a0, %hi(.l458_1)
    fld fa4, %lo(.l458_1)(a0)
    flt.d a0, fa5, fa4
    bnez a0, .l458_0
    lui a0, %hi(.l458_2)
    fld fa4, %lo(.l458_2)(a0)
    flt.d a0, fa5, fa4
    beqz a0, .l458_3
    lui a0, %hi(.l458_4)
    fld fa5, %lo(.l458_4)(a0)
    lui a0, %hi(.l458_5)
    fld fa4, %lo(.l458_5)(a0)
    fmul.d fa3, fa1, fa1
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa4
    lui a0, %hi(.l458_6)
    fld fa4, %lo(.l458_6)(a0)
    fmul.d fa5, fa3, fa5
    lui a0, %hi(.l458_7)
    fld fa2, %lo(.l458_7)(a0)
    fadd.d fa5, fa5, fa4
    fmul.d fa4, fa3, fa1
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa2
    fmul.d fa5, fa4, fa5
    fadd.d fa1, fa5, fa1
.l458_0:
    fmv.x.w a0, fa1
    fmvh.x.d a1, fa1
    j .l458_8
.l458_3:
    lui a0, %hi(.l458_9)
    fld fa4, %lo(.l458_9)(a0)
    flt.d a0, fa4, fa5
    beqz a0, .l458_10
    lui a0, %hi(.l458_11)
    fld fa4, %lo(.l458_11)(a0)
    flt.d a0, fa4, fa5
    fli.d fa4, inf
    bnez a0, .l458_12
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    fsd fa1, 0(sp)
    call __lasm_half_exp
    fld fa1, 0(sp)
    fmvp.d.x fa4, a0, a1
.l458_12:
    fsgnj.d fa5, fa4, fa1
    j .l458_13
.l458_10:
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
    lui a0, %hi(.l458_14)
    fld fa0, %lo(.l458_14)(a0)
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
.l458_13:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
.l458_8:
    lw ra, 28(sp)
    addi sp, sp, 32
    ret
    .section .rodata
    .balign 8
.l458_1:
    .quad 0x3e30000000000000
.l458_2:
    .quad 0x3f947ae147ae147b
.l458_4:
    .quad 0x3ec71de3a556c734
.l458_5:
    .quad 0x3f2a01a01a01a01a
.l458_6:
    .quad 0x3f81111111111111
.l458_7:
    .quad 0x3fc5555555555555
.l458_9:
    .quad 0x4044000000000000
.l458_11:
    .quad 0x4086380000000000
.l458_14:
    .quad 0x41a0000002000000
    .balign 4

cosh:
    fabs.d fa0, fa0
    fli.d fa5, inf
    flt.d a0, fa0, fa5
    beqz a0, .l459_0
    lui a0, %hi(.l459_1)
    fld fa5, %lo(.l459_1)(a0)
    flt.d a0, fa5, fa0
    beqz a0, .l459_2
    lui a0, %hi(.l459_3)
    fld fa5, %lo(.l459_3)(a0)
    flt.d a0, fa5, fa0
    fli.d fa5, inf
    bnez a0, .l459_4
    tail __lasm_half_exp
.l459_0:
    fmv.d fa5, fa0
    j .l459_4
.l459_2:
    lui a0, %hi(.l459_5)
    fld fa5, %lo(.l459_5)(a0)
    fmul.d fa4, fa0, fa5
    fli.d fa5, 0.5
    fadd.d fa4, fa4, fa5
    fround.d fa3, fa4, rdn
    lui a0, %hi(.l459_6)
    fld fa2, %lo(.l459_6)(a0)
    lui a0, %hi(.l459_7)
    fld fa1, %lo(.l459_7)(a0)
    fcvt.w.d a0, fa4, rdn
    fmul.d fa4, fa3, fa2
    fadd.d fa4, fa0, fa4
    fmul.d fa2, fa3, fa1
    fadd.d fa1, fa2, fa4
    fsub.d fa0, fa1, fa4
    fsub.d ft0, fa0, fa1
    lui a1, %hi(.l459_8)
    fld ft1, %lo(.l459_8)(a1)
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
    lui a1, %hi(.l459_9)
    fld fa1, %lo(.l459_9)(a1)
    lui a1, %hi(.l459_10)
    fld fa0, %lo(.l459_10)(a1)
    lui a1, %hi(.l459_11)
    fld ft0, %lo(.l459_11)(a1)
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, ft0
    lui a1, %hi(.l459_12)
    fld fa0, %lo(.l459_12)(a1)
    lui a1, %hi(.l459_13)
    fld ft0, %lo(.l459_13)(a1)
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
    lui a1, %hi(.l459_14)
    fld ft0, %lo(.l459_14)(a1)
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
.l459_4:
    fmv.d fa0, fa5
    ret
    .section .rodata
    .balign 8
.l459_1:
    .quad 0x4044000000000000
.l459_3:
    .quad 0x4086380000000000
.l459_5:
    .quad 0x40471547652b82fe
.l459_6:
    .quad 0xbf962e42fee00000
.l459_7:
    .quad 0xbd9a39ef35600000
.l459_8:
    .quad 0xbb993c7673007e5f
.l459_9:
    .quad 0x3f2a01a01a01a01a
.l459_10:
    .quad 0x3f56c16c16c16c17
.l459_11:
    .quad 0x3f81111111111111
.l459_12:
    .quad 0x3fa5555555555555
.l459_13:
    .quad 0x3fc5555555555555
.l459_14:
    .quad 0x41a0000002000000
    .balign 4

cosh.ilp32:
    fmvp.d.x fa5, a0, a1
    fabs.d fa4, fa5
    fli.d fa5, inf
    flt.d a0, fa4, fa5
    beqz a0, .l460_0
    lui a0, %hi(.l460_1)
    fld fa5, %lo(.l460_1)(a0)
    flt.d a0, fa5, fa4
    beqz a0, .l460_2
    lui a0, %hi(.l460_3)
    fld fa5, %lo(.l460_3)(a0)
    flt.d a0, fa5, fa4
    fli.d fa5, inf
    bnez a0, .l460_4
    fmv.x.w a0, fa4
    fmvh.x.d a1, fa4
    tail __lasm_half_exp
.l460_0:
    fmv.d fa5, fa4
    j .l460_4
.l460_2:
    lui a0, %hi(.l460_5)
    fld fa5, %lo(.l460_5)(a0)
    fmul.d fa3, fa4, fa5
    fli.d fa5, 0.5
    fadd.d fa3, fa3, fa5
    fround.d fa2, fa3, rdn
    lui a0, %hi(.l460_6)
    fld fa1, %lo(.l460_6)(a0)
    lui a0, %hi(.l460_7)
    fld fa0, %lo(.l460_7)(a0)
    fcvt.w.d a0, fa3, rdn
    fmul.d fa3, fa2, fa1
    fadd.d fa4, fa4, fa3
    fmul.d fa3, fa2, fa0
    fadd.d fa1, fa3, fa4
    fsub.d fa0, fa1, fa4
    fsub.d ft0, fa0, fa1
    lui a1, %hi(.l460_8)
    fld ft1, %lo(.l460_8)(a1)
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
    lui a1, %hi(.l460_9)
    fld fa1, %lo(.l460_9)(a1)
    lui a1, %hi(.l460_10)
    fld fa0, %lo(.l460_10)(a1)
    lui a1, %hi(.l460_11)
    fld ft0, %lo(.l460_11)(a1)
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, ft0
    lui a1, %hi(.l460_12)
    fld fa0, %lo(.l460_12)(a1)
    lui a1, %hi(.l460_13)
    fld ft0, %lo(.l460_13)(a1)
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
    lui a1, %hi(.l460_14)
    fld ft0, %lo(.l460_14)(a1)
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
.l460_4:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
    .section .rodata
    .balign 8
.l460_1:
    .quad 0x4044000000000000
.l460_3:
    .quad 0x4086380000000000
.l460_5:
    .quad 0x40471547652b82fe
.l460_6:
    .quad 0xbf962e42fee00000
.l460_7:
    .quad 0xbd9a39ef35600000
.l460_8:
    .quad 0xbb993c7673007e5f
.l460_9:
    .quad 0x3f2a01a01a01a01a
.l460_10:
    .quad 0x3f56c16c16c16c17
.l460_11:
    .quad 0x3f81111111111111
.l460_12:
    .quad 0x3fa5555555555555
.l460_13:
    .quad 0x3fc5555555555555
.l460_14:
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
    beqz a0, .l461_0
    lui a0, %hi(.l461_1)
    fld fa4, %lo(.l461_1)(a0)
    flt.d a0, fa5, fa4
    beqz a0, .l461_2
.l461_3:
    fmv.d fa0, fs0
    j .l461_4
.l461_0:
    feq.d a0, fs0, fs0
    bnez a0, .l461_5
    j .l461_3
.l461_2:
    lui a0, %hi(.l461_6)
    fld fa4, %lo(.l461_6)(a0)
    flt.d a0, fa4, fa5
    beqz a0, .l461_7
.l461_5:
    fli.d fa5, 1.0
.l461_8:
    fsgnj.d fa0, fa5, fs0
.l461_4:
    lw ra, 12(sp)
    fld fs0, 0(sp)
    addi sp, sp, 16
    ret
.l461_7:
    lui a0, %hi(.l461_9)
    fld fa4, %lo(.l461_9)(a0)
    flt.d a0, fa5, fa4
    beqz a0, .l461_10
    lui a0, %hi(.l461_11)
    fld fa5, %lo(.l461_11)(a0)
    lui a0, %hi(.l461_12)
    fld fa4, %lo(.l461_12)(a0)
    fmul.d fa3, fs0, fs0
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa4
    lui a0, %hi(.l461_13)
    fld fa4, %lo(.l461_13)(a0)
    fmul.d fa5, fa3, fa5
    lui a0, %hi(.l461_14)
    fld fa2, %lo(.l461_14)(a0)
    fsub.d fa5, fa4, fa5
    fmul.d fa4, fa3, fs0
    fmul.d fa5, fa3, fa5
    fsub.d fa5, fa2, fa5
    fmul.d fa5, fa4, fa5
    fsub.d fs0, fs0, fa5
    j .l461_3
.l461_10:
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
    lui a0, %hi(.l461_15)
    fld fa2, %lo(.l461_15)(a0)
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
    j .l461_8
    .section .rodata
    .balign 8
.l461_1:
    .quad 0x3e30000000000000
.l461_6:
    .quad 0x4036000000000000
.l461_9:
    .quad 0x3f847ae147ae147b
.l461_11:
    .quad 0xbf9664f4882c10fa
.l461_12:
    .quad 0x3faba1ba1ba1ba1c
.l461_13:
    .quad 0x3fc1111111111111
.l461_14:
    .quad 0x3fd5555555555555
.l461_15:
    .quad 0x41a0000002000000
    .balign 4

tanh.ilp32:
    fmvp.d.x fa1, a0, a1
    fabs.d fa5, fa1
    fli.d fa4, inf
    flt.d a0, fa5, fa4
    beqz a0, .l462_0
    lui a0, %hi(.l462_1)
    fld fa4, %lo(.l462_1)(a0)
    flt.d a0, fa5, fa4
    beqz a0, .l462_2
.l462_3:
    fmv.x.w a0, fa1
    fmvh.x.d a1, fa1
    ret
.l462_0:
    feq.d a0, fa1, fa1
    bnez a0, .l462_4
    j .l462_3
.l462_2:
    lui a0, %hi(.l462_5)
    fld fa4, %lo(.l462_5)(a0)
    flt.d a0, fa4, fa5
    beqz a0, .l462_6
.l462_4:
    fli.d fa5, 1.0
    fsgnj.d fa5, fa5, fa1
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
.l462_6:
    lui a0, %hi(.l462_7)
    fld fa4, %lo(.l462_7)(a0)
    flt.d a0, fa5, fa4
    beqz a0, .l462_8
    lui a0, %hi(.l462_9)
    fld fa5, %lo(.l462_9)(a0)
    lui a0, %hi(.l462_10)
    fld fa4, %lo(.l462_10)(a0)
    fmul.d fa3, fa1, fa1
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa4
    lui a0, %hi(.l462_11)
    fld fa4, %lo(.l462_11)(a0)
    fmul.d fa5, fa3, fa5
    lui a0, %hi(.l462_12)
    fld fa2, %lo(.l462_12)(a0)
    fsub.d fa5, fa4, fa5
    fmul.d fa4, fa3, fa1
    fmul.d fa5, fa3, fa5
    fsub.d fa5, fa2, fa5
    fmul.d fa5, fa4, fa5
    fsub.d fa1, fa1, fa5
    j .l462_3
.l462_8:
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
    lui a0, %hi(.l462_13)
    fld fa0, %lo(.l462_13)(a0)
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
.l462_1:
    .quad 0x3e30000000000000
.l462_5:
    .quad 0x4036000000000000
.l462_7:
    .quad 0x3f847ae147ae147b
.l462_9:
    .quad 0xbf9664f4882c10fa
.l462_10:
    .quad 0x3faba1ba1ba1ba1c
.l462_11:
    .quad 0x3fc1111111111111
.l462_12:
    .quad 0x3fd5555555555555
.l462_13:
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
    beqz a0, .l463_0
    lui a0, %hi(.l463_1)
    fld fa5, %lo(.l463_1)(a0)
    flt.d a0, fa0, fa5
    bnez a0, .l463_0
    lui a0, %hi(.l463_2)
    fld fa5, %lo(.l463_2)(a0)
    flt.d a0, fa5, fa0
    beqz a0, .l463_3
    fcvt.d.w fa1, zero
    call __lasm_log
    lui a0, %hi(.l463_4)
    fld fa5, %lo(.l463_4)(a0)
    fadd.d fa4, fa0, fa5
    fsub.d fa3, fa4, fa0
    fsub.d fa2, fa4, fa3
    lui a0, %hi(.l463_5)
    fld ft0, %lo(.l463_5)(a0)
    fsub.d fa2, fa0, fa2
    fsub.d fa5, fa5, fa3
    fadd.d fa5, fa5, fa2
    fadd.d fa3, fa1, ft0
    fadd.d fa5, fa3, fa5
    fadd.d fa5, fa4, fa5
    fsgnj.d fa0, fa5, fs0
    j .l463_6
.l463_3:
    lui a0, %hi(.l463_7)
    fld fa5, %lo(.l463_7)(a0)
    flt.d a0, fa0, fa5
    fmul.d fa5, fs0, fs0
    beqz a0, .l463_8
    lui a0, %hi(.l463_9)
    fld fa4, %lo(.l463_9)(a0)
    lui a0, %hi(.l463_10)
    fld fa3, %lo(.l463_10)(a0)
    fmul.d fa4, fa5, fa4
    fadd.d fa4, fa4, fa3
    lui a0, %hi(.l463_11)
    fld fa3, %lo(.l463_11)(a0)
    fmul.d fa4, fa5, fa4
    lui a0, %hi(.l463_12)
    fld fa2, %lo(.l463_12)(a0)
    fsub.d fa4, fa3, fa4
    fmul.d fa3, fa5, fs0
    fmul.d fa5, fa5, fa4
    fsub.d fa5, fa2, fa5
    fmul.d fa5, fa3, fa5
    fsub.d fs0, fs0, fa5
.l463_0:
    fmv.d fa0, fs0
.l463_6:
    lw ra, 12(sp)
    fld fs0, 0(sp)
    addi sp, sp, 16
    ret
.l463_8:
    lui a0, %hi(.l463_13)
    fld fa3, %lo(.l463_13)(a0)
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
    bnez a0, .l463_14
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
.l463_14:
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
    j .l463_6
    .section .rodata
    .balign 8
.l463_1:
    .quad 0x3e30000000000000
.l463_2:
    .quad 0x41b0000000000000
.l463_4:
    .quad 0x3fe62e42fefa39ef
.l463_5:
    .quad 0x3c7abc9e3b39803f
.l463_7:
    .quad 0x3f847ae147ae147b
.l463_9:
    .quad 0xbf9f1c71c71c71c7
.l463_10:
    .quad 0x3fa6db6db6db6db7
.l463_11:
    .quad 0x3fb3333333333333
.l463_12:
    .quad 0x3fc5555555555555
.l463_13:
    .quad 0x41a0000002000000
    .balign 4

asinh.ilp32:
    addi sp, sp, -48
    sw ra, 44(sp)
    fmvp.d.x fa1, a0, a1
    fabs.d fa5, fa1
    fli.d fa4, inf
    flt.d a0, fa5, fa4
    beqz a0, .l464_0
    lui a0, %hi(.l464_1)
    fld fa4, %lo(.l464_1)(a0)
    flt.d a0, fa5, fa4
    bnez a0, .l464_0
    lui a0, %hi(.l464_2)
    fld fa4, %lo(.l464_2)(a0)
    flt.d a0, fa4, fa5
    beqz a0, .l464_3
    fmv.x.w a1, fa5
    fmvh.x.d a2, fa5
    addi a0, sp, 24
    li a3, 0
    li a4, 0
    fsd fa1, 0(sp)
    call __lasm_log
    fld fa5, 24(sp)
    lui a0, %hi(.l464_4)
    fld fa4, %lo(.l464_4)(a0)
    fadd.d fa3, fa5, fa4
    fsub.d fa2, fa3, fa5
    fsub.d fa1, fa3, fa2
    fld fa0, 32(sp)
    lui a0, %hi(.l464_5)
    fld ft0, %lo(.l464_5)(a0)
    fsub.d fa5, fa5, fa1
    fsub.d fa4, fa4, fa2
    fadd.d fa5, fa4, fa5
    fadd.d fa4, fa0, ft0
    fadd.d fa5, fa4, fa5
    fadd.d fa5, fa3, fa5
    j .l464_6
.l464_3:
    lui a0, %hi(.l464_7)
    fld fa4, %lo(.l464_7)(a0)
    flt.d a0, fa5, fa4
    fmul.d fa4, fa1, fa1
    beqz a0, .l464_8
    lui a0, %hi(.l464_9)
    fld fa5, %lo(.l464_9)(a0)
    lui a0, %hi(.l464_10)
    fld fa3, %lo(.l464_10)(a0)
    fmul.d fa5, fa4, fa5
    fadd.d fa5, fa5, fa3
    lui a0, %hi(.l464_11)
    fld fa3, %lo(.l464_11)(a0)
    fmul.d fa5, fa4, fa5
    lui a0, %hi(.l464_12)
    fld fa2, %lo(.l464_12)(a0)
    fsub.d fa5, fa3, fa5
    fmul.d fa3, fa4, fa1
    fmul.d fa5, fa4, fa5
    fsub.d fa5, fa2, fa5
    fmul.d fa5, fa3, fa5
    fsub.d fa1, fa1, fa5
.l464_0:
    fmv.x.w a0, fa1
    fmvh.x.d a1, fa1
    j .l464_13
.l464_8:
    fsd fa1, 0(sp)
    lui a0, %hi(.l464_14)
    fld fa2, %lo(.l464_14)(a0)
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
    bnez a0, .l464_15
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
.l464_15:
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
.l464_6:
    fld fa4, 0(sp)
    fsgnj.d fa5, fa5, fa4
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
.l464_13:
    lw ra, 44(sp)
    addi sp, sp, 48
    ret
    .section .rodata
    .balign 8
.l464_1:
    .quad 0x3e30000000000000
.l464_2:
    .quad 0x41b0000000000000
.l464_4:
    .quad 0x3fe62e42fefa39ef
.l464_5:
    .quad 0x3c7abc9e3b39803f
.l464_7:
    .quad 0x3f847ae147ae147b
.l464_9:
    .quad 0xbf9f1c71c71c71c7
.l464_10:
    .quad 0x3fa6db6db6db6db7
.l464_11:
    .quad 0x3fb3333333333333
.l464_12:
    .quad 0x3fc5555555555555
.l464_14:
    .quad 0x41a0000002000000
    .balign 4

acosh:
    fli.d fa5, 1.0
    fle.d a0, fa5, fa0
    bnez a0, .l465_0
    feq.d a0, fa0, fa0
    beqz a0, .l465_1
    fli.d fa0, nan
.l465_1:
    fmv.d fa5, fa0
    j .l465_2
.l465_0:
    fli.d fa5, inf
    feq.d a0, fa0, fa5
    bnez a0, .l465_2
    addi sp, sp, -16
    sw ra, 12(sp)
    lui a0, %hi(.l465_3)
    fld fa5, %lo(.l465_3)(a0)
    flt.d a0, fa5, fa0
    beqz a0, .l465_4
    fcvt.d.w fa1, zero
    call __lasm_log
    lui a0, %hi(.l465_5)
    fld fa5, %lo(.l465_5)(a0)
    fadd.d fa4, fa0, fa5
    fsub.d fa3, fa4, fa0
    fsub.d fa2, fa4, fa3
    lui a0, %hi(.l465_6)
    fld ft0, %lo(.l465_6)(a0)
    fsub.d fa2, fa0, fa2
    fsub.d fa5, fa5, fa3
    fadd.d fa5, fa5, fa2
    fadd.d fa3, fa1, ft0
    fadd.d fa5, fa3, fa5
    fadd.d fa5, fa4, fa5
    j .l465_7
.l465_4:
    lui a0, %hi(.l465_8)
    fld fa1, %lo(.l465_8)(a0)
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
    bnez a0, .l465_9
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
.l465_9:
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
.l465_7:
    lw ra, 12(sp)
    addi sp, sp, 16
.l465_2:
    fmv.d fa0, fa5
    ret
    .section .rodata
    .balign 8
.l465_3:
    .quad 0x41b0000000000000
.l465_5:
    .quad 0x3fe62e42fefa39ef
.l465_6:
    .quad 0x3c7abc9e3b39803f
.l465_8:
    .quad 0x41a0000002000000
    .balign 4

acosh.ilp32:
    fmvp.d.x fa4, a0, a1
    fli.d fa5, 1.0
    fle.d a0, fa5, fa4
    bnez a0, .l466_0
    feq.d a0, fa4, fa4
    beqz a0, .l466_1
    fli.d fa4, nan
.l466_1:
    fmv.d fa5, fa4
    j .l466_2
.l466_0:
    fli.d fa5, inf
    feq.d a0, fa4, fa5
    bnez a0, .l466_2
    addi sp, sp, -48
    sw ra, 44(sp)
    lui a0, %hi(.l466_3)
    fld fa5, %lo(.l466_3)(a0)
    flt.d a0, fa5, fa4
    beqz a0, .l466_4
    fmv.x.w a1, fa4
    fmvh.x.d a2, fa4
    addi a0, sp, 24
    li a3, 0
    li a4, 0
    call __lasm_log
    fld fa5, 24(sp)
    lui a0, %hi(.l466_5)
    fld fa4, %lo(.l466_5)(a0)
    fadd.d fa3, fa5, fa4
    fsub.d fa2, fa3, fa5
    fsub.d fa1, fa3, fa2
    fld fa0, 32(sp)
    lui a0, %hi(.l466_6)
    fld ft0, %lo(.l466_6)(a0)
    fsub.d fa5, fa5, fa1
    fsub.d fa4, fa4, fa2
    fadd.d fa5, fa4, fa5
    fadd.d fa4, fa0, ft0
    fadd.d fa5, fa4, fa5
    fadd.d fa5, fa3, fa5
    j .l466_7
.l466_4:
    lui a0, %hi(.l466_8)
    fld fa1, %lo(.l466_8)(a0)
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
    bnez a0, .l466_9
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
.l466_9:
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
.l466_7:
    lw ra, 44(sp)
    addi sp, sp, 48
.l466_2:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
    .section .rodata
    .balign 8
.l466_3:
    .quad 0x41b0000000000000
.l466_5:
    .quad 0x3fe62e42fefa39ef
.l466_6:
    .quad 0x3c7abc9e3b39803f
.l466_8:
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
    beqz a0, .l467_0
    lui a0, %hi(.l467_1)
    fld fa4, %lo(.l467_1)(a0)
    flt.d a0, fa5, fa4
    bnez a0, .l467_2
    lui a0, %hi(.l467_3)
    fld fa4, %lo(.l467_3)(a0)
    flt.d a0, fa5, fa4
    beqz a0, .l467_4
    lui a0, %hi(.l467_5)
    fld fa5, %lo(.l467_5)(a0)
    lui a0, %hi(.l467_6)
    fld fa4, %lo(.l467_6)(a0)
    fmul.d fa3, fs0, fs0
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa4
    lui a0, %hi(.l467_7)
    fld fa4, %lo(.l467_7)(a0)
    fmul.d fa5, fa3, fa5
    lui a0, %hi(.l467_8)
    fld fa2, %lo(.l467_8)(a0)
    fadd.d fa5, fa5, fa4
    fmul.d fa4, fa3, fs0
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa2
    fmul.d fa5, fa4, fa5
    fadd.d fs0, fa5, fs0
    j .l467_2
.l467_0:
    feq.d a0, fa5, fa4
    beqz a0, .l467_9
    fli.d fa5, inf
    j .l467_10
.l467_9:
    feq.d a0, fs0, fs0
    beqz a0, .l467_2
    fli.d fs0, nan
.l467_2:
    fmv.d fa0, fs0
    j .l467_11
.l467_4:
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
    lui a0, %hi(.l467_12)
    fld fa0, %lo(.l467_12)(a0)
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
.l467_10:
    fsgnj.d fa0, fa5, fs0
.l467_11:
    lw ra, 12(sp)
    fld fs0, 0(sp)
    addi sp, sp, 16
    ret
    .section .rodata
    .balign 8
.l467_1:
    .quad 0x3e30000000000000
.l467_3:
    .quad 0x3f847ae147ae147b
.l467_5:
    .quad 0x3fbc71c71c71c71c
.l467_6:
    .quad 0x3fc2492492492492
.l467_7:
    .quad 0x3fc999999999999a
.l467_8:
    .quad 0x3fd5555555555555
.l467_12:
    .quad 0x41a0000002000000
    .balign 4

atanh.ilp32:
    fmvp.d.x fa1, a0, a1
    fabs.d fa5, fa1
    fli.d fa4, 1.0
    flt.d a0, fa5, fa4
    beqz a0, .l468_0
    lui a0, %hi(.l468_1)
    fld fa4, %lo(.l468_1)(a0)
    flt.d a0, fa5, fa4
    bnez a0, .l468_2
    lui a0, %hi(.l468_3)
    fld fa4, %lo(.l468_3)(a0)
    flt.d a0, fa5, fa4
    beqz a0, .l468_4
    lui a0, %hi(.l468_5)
    fld fa5, %lo(.l468_5)(a0)
    lui a0, %hi(.l468_6)
    fld fa4, %lo(.l468_6)(a0)
    fmul.d fa3, fa1, fa1
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa4
    lui a0, %hi(.l468_7)
    fld fa4, %lo(.l468_7)(a0)
    fmul.d fa5, fa3, fa5
    lui a0, %hi(.l468_8)
    fld fa2, %lo(.l468_8)(a0)
    fadd.d fa5, fa5, fa4
    fmul.d fa4, fa3, fa1
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa2
    fmul.d fa5, fa4, fa5
    fadd.d fa1, fa5, fa1
    j .l468_2
.l468_0:
    feq.d a0, fa5, fa4
    beqz a0, .l468_9
    fli.d fa5, inf
    fsgnj.d fa5, fa5, fa1
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
.l468_9:
    feq.d a0, fa1, fa1
    beqz a0, .l468_2
    fli.d fa1, nan
.l468_2:
    fmv.x.w a0, fa1
    fmvh.x.d a1, fa1
    ret
.l468_4:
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
    lui a0, %hi(.l468_10)
    fld fa0, %lo(.l468_10)(a0)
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
.l468_1:
    .quad 0x3e30000000000000
.l468_3:
    .quad 0x3f847ae147ae147b
.l468_5:
    .quad 0x3fbc71c71c71c71c
.l468_6:
    .quad 0x3fc2492492492492
.l468_7:
    .quad 0x3fc999999999999a
.l468_8:
    .quad 0x3fd5555555555555
.l468_10:
    .quad 0x41a0000002000000
    .balign 4

__lasm_quarters:
    lui a1, %hi(.l469_0)
    fld fa4, %lo(.l469_0)(a1)
    fabs.d fa5, fa0
    fle.d a1, fa5, fa4
    bnez a1, .l469_1
    lui a1, %hi(.l469_2)
    fld fa4, %lo(.l469_2)(a1)
    flt.d a1, fa5, fa4
    beqz a1, .l469_3
    lui a1, %hi(.l469_4)
    fld fa5, %lo(.l469_4)(a1)
    fmul.d fa5, fa0, fa5
    fli.d fa4, 0.5
    fadd.d fa5, fa5, fa4
    lui a1, %hi(.l469_5)
    fld fa4, %lo(.l469_5)(a1)
    lui a1, %hi(.l469_6)
    fld fa3, %lo(.l469_6)(a1)
    fround.d fa2, fa5, rdn
    fmul.d fa4, fa2, fa4
    fadd.d fa4, fa0, fa4
    fmul.d fa3, fa2, fa3
    fadd.d fa1, fa3, fa4
    fsub.d fa0, fa1, fa4
    fsub.d ft0, fa1, fa0
    fsub.d fa4, fa4, ft0
    lui a1, %hi(.l469_7)
    fld ft0, %lo(.l469_7)(a1)
    lui a1, %hi(.l469_8)
    fld ft1, %lo(.l469_8)(a1)
    fsub.d fa3, fa3, fa0
    fadd.d fa4, fa3, fa4
    fmul.d fa3, fa2, ft0
    fmul.d fa0, fa2, ft1
    fsub.d ft0, fa0, fa2
    fsub.d fa0, fa0, ft0
    lui a1, %hi(.l469_9)
    fld ft0, %lo(.l469_9)(a1)
    lui a1, %hi(.l469_10)
    fld ft1, %lo(.l469_10)(a1)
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
    j .l469_11
.l469_1:
    li a1, 0
    fsd fa0, 0(a0)
    fcvt.d.w fa5, zero
    fsd fa5, 8(a0)
    j .l469_12
.l469_3:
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
.l469_13:
    bltu t0, t1, .l469_14
    lw t2, 0(a5)
    j .l469_15
.l469_14:
    li t2, 0
.l469_15:
    sw t2, 0(a6)
    addi a6, a6, 4
    addi t1, t1, 1
    addi a5, a5, 4
    bne a6, a7, .l469_13
    li a5, 0
    li t1, 0
    addi a6, sp, 64
    addi a7, sp, 92
    addi t0, sp, 36
.l469_16:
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
    bne a6, t0, .l469_16
    li a4, 0
    li t0, 0
    lui a6, 256
    or a3, a3, a6
    sw a5, 36(sp)
    addi a5, sp, 60
    addi a6, sp, 92
    addi a7, sp, 32
.l469_17:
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
    bne a5, a7, .l469_17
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
.l469_18:
    blt a6, a1, .l469_19
    lw a7, -4(a4)
    li t0, 0
    bne a1, a6, .l469_20
    mv t1, t0
    j .l469_21
.l469_19:
    li t0, 0
    li a7, 0
    li t1, 0
    j .l469_21
.l469_20:
    lw t1, 0(a4)
.l469_21:
    addi t2, a3, -32
    or t0, t0, t1
    bltz t2, .l469_22
    sll a7, t0, a3
    j .l469_23
.l469_22:
    sll a7, a7, a3
    srli t0, t0, 1
    not t1, a3
    srl t0, t0, t1
    or a7, a7, t0
.l469_23:
    sw a7, 0(a5)
    addi a5, a5, 4
    addi a1, a1, 1
    addi a4, a4, 4
    bne a5, a2, .l469_18
    lw a3, 16(sp)
    lw a1, 12(sp)
    bltz a3, .l469_24
    mv a2, a3
    j .l469_25
.l469_24:
    addi a4, sp, 16
.l469_26:
    lw a5, 0(a4)
    not a5, a5
    sw a5, 0(a4)
    addi a4, a4, 4
    bne a4, a2, .l469_26
    lw a2, 16(sp)
    addi a1, a1, 1
.l469_25:
    fcvt.d.wu fa5, a2
    lui a2, %hi(.l469_27)
    fld fa4, %lo(.l469_27)(a2)
    lui a2, %hi(.l469_28)
    fld fa3, %lo(.l469_28)(a2)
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
    lui a3, %hi(.l469_29)
    fld ft0, %lo(.l469_29)(a3)
    lui a3, %hi(.l469_30)
    fld ft1, %lo(.l469_30)(a3)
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
    lui a3, %hi(.l469_31)
    fld fa3, %lo(.l469_31)(a3)
    lui a3, %hi(.l469_8)
    fld fa1, %lo(.l469_8)(a3)
    fsub.d fa2, fa2, fa4
    fadd.d fa5, fa5, fa2
    fmul.d fa2, fa4, fa3
    fmul.d fa1, fa4, fa1
    fsub.d ft0, fa1, fa4
    fsub.d fa1, fa1, ft0
    lui a3, %hi(.l469_32)
    fld ft0, %lo(.l469_32)(a3)
    lui a3, %hi(.l469_33)
    fld ft1, %lo(.l469_33)(a3)
    fsub.d ft2, fa4, fa1
    fmul.d ft3, fa1, ft0
    fsub.d ft3, ft3, fa2
    fmul.d fa1, fa1, ft1
    fsub.d fa1, ft3, fa1
    fmul.d ft0, ft2, ft0
    lui a3, %hi(.l469_34)
    fld ft3, %lo(.l469_34)(a3)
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
    bne a3, a2, .l469_35
    fneg.d fa5, fa5
    fneg.d fa4, fa4
.l469_35:
    fsd fa5, 0(a0)
    fsd fa4, 8(a0)
    beqz a3, .l469_11
    neg a1, a1
.l469_11:
    andi a1, a1, 3
.l469_12:
    mv a0, a1
    ret
    .section .rodata
    .balign 8
.l469_0:
    .quad 0x3fe921fb54442d18
.l469_2:
    .quad 0x4130000000000000
.l469_4:
    .quad 0x3fe45f306dc9c883
.l469_5:
    .quad 0xbff921fb54400000
.l469_6:
    .quad 0xbdd0b4611a600000
.l469_7:
    .quad 0x3ba3198a2e037073
.l469_8:
    .quad 0x41a0000002000000
.l469_9:
    .quad 0x3ba3198a30000000
.l469_10:
    .quad 0x39efc8f8d0000000
.l469_27:
    .quad 0x3df0000000000000
.l469_28:
    .quad 0x3bf0000000000000
.l469_29:
    .quad 0x39f0000000000000
.l469_30:
    .quad 0x37f0000000000000
.l469_31:
    .quad 0x3ff921fb54442d18
.l469_32:
    .quad 0x3ff921fb58000000
.l469_33:
    .quad 0x3e4dde9740000000
.l469_34:
    .quad 0x3c91a62633145c07
    .balign 4

__lasm_quarters.ilp32:
    lui a3, %hi(.l470_0)
    fld fa3, %lo(.l470_0)(a3)
    fmvp.d.x fa5, a0, a1
    fabs.d fa4, fa5
    fle.d a0, fa4, fa3
    bnez a0, .l470_1
    lui a0, %hi(.l470_2)
    fld fa3, %lo(.l470_2)(a0)
    flt.d a0, fa4, fa3
    beqz a0, .l470_3
    lui a0, %hi(.l470_4)
    fld fa4, %lo(.l470_4)(a0)
    fmul.d fa4, fa5, fa4
    fli.d fa3, 0.5
    fadd.d fa4, fa4, fa3
    lui a0, %hi(.l470_5)
    fld fa3, %lo(.l470_5)(a0)
    lui a0, %hi(.l470_6)
    fld fa2, %lo(.l470_6)(a0)
    fround.d fa1, fa4, rdn
    fmul.d fa3, fa1, fa3
    fadd.d fa5, fa5, fa3
    fmul.d fa3, fa1, fa2
    fadd.d fa2, fa3, fa5
    fsub.d fa0, fa2, fa5
    fsub.d ft0, fa2, fa0
    fsub.d fa5, fa5, ft0
    lui a0, %hi(.l470_7)
    fld ft0, %lo(.l470_7)(a0)
    lui a0, %hi(.l470_8)
    fld ft1, %lo(.l470_8)(a0)
    fsub.d fa3, fa3, fa0
    fadd.d fa5, fa3, fa5
    fmul.d fa3, fa1, ft0
    fmul.d fa0, fa1, ft1
    fsub.d ft0, fa0, fa1
    fsub.d fa0, fa0, ft0
    lui a0, %hi(.l470_9)
    fld ft0, %lo(.l470_9)(a0)
    lui a0, %hi(.l470_10)
    fld ft1, %lo(.l470_10)(a0)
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
    j .l470_11
.l470_1:
    li a0, 0
    fsd fa5, 0(a2)
    fcvt.d.w fa5, zero
    fsd fa5, 8(a2)
    ret
.l470_3:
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
.l470_12:
    bltu t0, t1, .l470_13
    lw t2, 0(a5)
    j .l470_14
.l470_13:
    li t2, 0
.l470_14:
    sw t2, 0(a6)
    addi a6, a6, 4
    addi t1, t1, 1
    addi a5, a5, 4
    bne a6, a7, .l470_12
    li a5, 0
    li t1, 0
    addi a6, sp, 64
    addi a7, sp, 92
    addi t0, sp, 36
.l470_15:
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
    bne a6, t0, .l470_15
    li a4, 0
    li t0, 0
    lui a6, 256
    or a3, a3, a6
    sw a5, 36(sp)
    addi a5, sp, 60
    addi a6, sp, 92
    addi a7, sp, 32
.l470_16:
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
    bne a5, a7, .l470_16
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
.l470_17:
    blt a6, a0, .l470_18
    lw a7, -4(a4)
    li t0, 0
    bne a0, a6, .l470_19
    mv t1, t0
    j .l470_20
.l470_18:
    li t0, 0
    li a7, 0
    li t1, 0
    j .l470_20
.l470_19:
    lw t1, 0(a4)
.l470_20:
    addi t2, a3, -32
    or t0, t0, t1
    bltz t2, .l470_21
    sll a7, t0, a3
    j .l470_22
.l470_21:
    sll a7, a7, a3
    srli t0, t0, 1
    not t1, a3
    srl t0, t0, t1
    or a7, a7, t0
.l470_22:
    sw a7, 0(a5)
    addi a5, a5, 4
    addi a0, a0, 1
    addi a4, a4, 4
    bne a5, a1, .l470_17
    lw a3, 16(sp)
    lw a0, 12(sp)
    bltz a3, .l470_23
    mv a1, a3
    j .l470_24
.l470_23:
    addi a4, sp, 16
.l470_25:
    lw a5, 0(a4)
    not a5, a5
    sw a5, 0(a4)
    addi a4, a4, 4
    bne a4, a1, .l470_25
    lw a1, 16(sp)
    addi a0, a0, 1
.l470_24:
    fcvt.d.wu fa4, a1
    lui a1, %hi(.l470_26)
    fld fa3, %lo(.l470_26)(a1)
    lui a1, %hi(.l470_27)
    fld fa2, %lo(.l470_27)(a1)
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
    lui a3, %hi(.l470_28)
    fld ft0, %lo(.l470_28)(a3)
    lui a3, %hi(.l470_29)
    fld ft1, %lo(.l470_29)(a3)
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
    lui a3, %hi(.l470_30)
    fld fa2, %lo(.l470_30)(a3)
    lui a3, %hi(.l470_8)
    fld fa0, %lo(.l470_8)(a3)
    fsub.d fa1, fa1, fa3
    fadd.d fa4, fa4, fa1
    fmul.d fa1, fa3, fa2
    fmul.d fa0, fa3, fa0
    fsub.d ft0, fa0, fa3
    fsub.d fa0, fa0, ft0
    lui a3, %hi(.l470_31)
    fld ft0, %lo(.l470_31)(a3)
    lui a3, %hi(.l470_32)
    fld ft1, %lo(.l470_32)(a3)
    fsub.d ft2, fa3, fa0
    fmul.d ft3, fa0, ft0
    fsub.d ft3, ft3, fa1
    fmul.d fa0, fa0, ft1
    fsub.d fa0, ft3, fa0
    fmul.d ft0, ft2, ft0
    lui a3, %hi(.l470_33)
    fld ft3, %lo(.l470_33)(a3)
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
    bne a3, a1, .l470_34
    fneg.d fa4, fa4
    fneg.d fa5, fa5
.l470_34:
    fsd fa4, 0(a2)
    fsd fa5, 8(a2)
    beqz a3, .l470_11
    neg a0, a0
.l470_11:
    andi a0, a0, 3
    ret
    .section .rodata
    .balign 8
.l470_0:
    .quad 0x3fe921fb54442d18
.l470_2:
    .quad 0x4130000000000000
.l470_4:
    .quad 0x3fe45f306dc9c883
.l470_5:
    .quad 0xbff921fb54400000
.l470_6:
    .quad 0xbdd0b4611a600000
.l470_7:
    .quad 0x3ba3198a2e037073
.l470_8:
    .quad 0x41a0000002000000
.l470_9:
    .quad 0x3ba3198a30000000
.l470_10:
    .quad 0x39efc8f8d0000000
.l470_26:
    .quad 0x3df0000000000000
.l470_27:
    .quad 0x3bf0000000000000
.l470_28:
    .quad 0x39f0000000000000
.l470_29:
    .quad 0x37f0000000000000
.l470_30:
    .quad 0x3ff921fb54442d18
.l470_31:
    .quad 0x3ff921fb58000000
.l470_32:
    .quad 0x3e4dde9740000000
.l470_33:
    .quad 0x3c91a62633145c07
    .balign 4

__lasm_sin:
    lui a0, %hi(.l471_0)
    fld fa5, %lo(.l471_0)(a0)
    lui a0, %hi(.l471_1)
    fld fa4, %lo(.l471_1)(a0)
    fmul.d fa3, fa0, fa0
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa4
    lui a0, %hi(.l471_2)
    fld fa4, %lo(.l471_2)(a0)
    lui a0, %hi(.l471_3)
    fld fa2, %lo(.l471_3)(a0)
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa4
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa2
    lui a0, %hi(.l471_4)
    fld fa4, %lo(.l471_4)(a0)
    lui a0, %hi(.l471_5)
    fld fa2, %lo(.l471_5)(a0)
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa4
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa2
    lui a0, %hi(.l471_6)
    fld fa4, %lo(.l471_6)(a0)
    fmul.d fa5, fa3, fa5
    lui a0, %hi(.l471_7)
    fld fa2, %lo(.l471_7)(a0)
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
.l471_0:
    .quad 0x3ce952c77030ad4a
.l471_1:
    .quad 0xbd6ae7f3e733b81f
.l471_2:
    .quad 0x3de6124613a86d09
.l471_3:
    .quad 0xbe5ae64567f544e4
.l471_4:
    .quad 0x3ec71de3a556c734
.l471_5:
    .quad 0xbf2a01a01a01a01a
.l471_6:
    .quad 0x3f81111111111111
.l471_7:
    .quad 0xbfc5555555555555
    .balign 4

__lasm_sin.ilp32:
    fld fa5, 0(a0)
    lui a1, %hi(.l472_0)
    fld fa4, %lo(.l472_0)(a1)
    lui a1, %hi(.l472_1)
    fld fa3, %lo(.l472_1)(a1)
    fmul.d fa2, fa5, fa5
    fmul.d fa4, fa2, fa4
    fadd.d fa4, fa4, fa3
    lui a1, %hi(.l472_2)
    fld fa3, %lo(.l472_2)(a1)
    lui a1, %hi(.l472_3)
    fld fa1, %lo(.l472_3)(a1)
    fmul.d fa4, fa2, fa4
    fadd.d fa4, fa4, fa3
    fmul.d fa4, fa2, fa4
    fadd.d fa4, fa4, fa1
    lui a1, %hi(.l472_4)
    fld fa3, %lo(.l472_4)(a1)
    lui a1, %hi(.l472_5)
    fld fa1, %lo(.l472_5)(a1)
    fmul.d fa4, fa2, fa4
    fadd.d fa4, fa4, fa3
    fmul.d fa4, fa2, fa4
    fadd.d fa4, fa4, fa1
    lui a1, %hi(.l472_6)
    fld fa3, %lo(.l472_6)(a1)
    fmul.d fa4, fa2, fa4
    lui a1, %hi(.l472_7)
    fld fa1, %lo(.l472_7)(a1)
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
.l472_0:
    .quad 0x3ce952c77030ad4a
.l472_1:
    .quad 0xbd6ae7f3e733b81f
.l472_2:
    .quad 0x3de6124613a86d09
.l472_3:
    .quad 0xbe5ae64567f544e4
.l472_4:
    .quad 0x3ec71de3a556c734
.l472_5:
    .quad 0xbf2a01a01a01a01a
.l472_6:
    .quad 0x3f81111111111111
.l472_7:
    .quad 0xbfc5555555555555
    .balign 4

__lasm_cos:
    fmul.d fa5, fa0, fa0
    lui a0, %hi(.l473_0)
    fld fa4, %lo(.l473_0)(a0)
    lui a0, %hi(.l473_1)
    fld fa3, %lo(.l473_1)(a0)
    lui a0, %hi(.l473_2)
    fld fa2, %lo(.l473_2)(a0)
    fmul.d fa4, fa5, fa4
    fadd.d fa4, fa4, fa3
    fmul.d fa4, fa5, fa4
    fadd.d fa4, fa4, fa2
    lui a0, %hi(.l473_3)
    fld fa3, %lo(.l473_3)(a0)
    lui a0, %hi(.l473_4)
    fld fa2, %lo(.l473_4)(a0)
    fmul.d fa4, fa5, fa4
    fadd.d fa4, fa4, fa3
    fmul.d fa4, fa5, fa4
    fadd.d fa4, fa4, fa2
    lui a0, %hi(.l473_5)
    fld fa3, %lo(.l473_5)(a0)
    fmul.d fa4, fa5, fa4
    lui a0, %hi(.l473_6)
    fld fa2, %lo(.l473_6)(a0)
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
.l473_0:
    .quad 0x3d2ae7f3e733b81f
.l473_1:
    .quad 0xbda93974a8c07c9d
.l473_2:
    .quad 0x3e21eed8eff8d898
.l473_3:
    .quad 0xbe927e4fb7789f5c
.l473_4:
    .quad 0x3efa01a01a01a01a
.l473_5:
    .quad 0xbf56c16c16c16c17
.l473_6:
    .quad 0x3fa5555555555555
    .balign 4

__lasm_cos.ilp32:
    fld fa5, 0(a0)
    fmul.d fa4, fa5, fa5
    fmul.d fa3, fa4, fa4
    lui a1, %hi(.l474_0)
    fld fa2, %lo(.l474_0)(a1)
    lui a1, %hi(.l474_1)
    fld fa1, %lo(.l474_1)(a1)
    lui a1, %hi(.l474_2)
    fld fa0, %lo(.l474_2)(a1)
    fmul.d fa2, fa4, fa2
    fadd.d fa2, fa2, fa1
    fmul.d fa2, fa4, fa2
    fadd.d fa2, fa2, fa0
    lui a1, %hi(.l474_3)
    fld fa1, %lo(.l474_3)(a1)
    lui a1, %hi(.l474_4)
    fld fa0, %lo(.l474_4)(a1)
    fmul.d fa2, fa4, fa2
    fadd.d fa2, fa2, fa1
    fmul.d fa2, fa4, fa2
    fadd.d fa2, fa2, fa0
    lui a1, %hi(.l474_5)
    fld fa1, %lo(.l474_5)(a1)
    lui a1, %hi(.l474_6)
    fld fa0, %lo(.l474_6)(a1)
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
.l474_0:
    .quad 0x3d2ae7f3e733b81f
.l474_1:
    .quad 0xbda93974a8c07c9d
.l474_2:
    .quad 0x3e21eed8eff8d898
.l474_3:
    .quad 0xbe927e4fb7789f5c
.l474_4:
    .quad 0x3efa01a01a01a01a
.l474_5:
    .quad 0xbf56c16c16c16c17
.l474_6:
    .quad 0x3fa5555555555555
    .balign 4

sin:
    fabs.d fa5, fa0
    fli.d fa4, inf
    flt.d a0, fa5, fa4
    beqz a0, .l475_0
    lui a0, %hi(.l475_1)
    fld fa4, %lo(.l475_1)(a0)
    flt.d a0, fa5, fa4
    bnez a0, .l475_2
    addi sp, sp, -32
    sw ra, 28(sp)
    sw s0, 24(sp)
    addi a0, sp, 8
    call __lasm_quarters
    fld fa0, 8(sp)
    fld fa1, 16(sp)
    mv s0, a0
    andi a0, a0, 1
    bnez a0, .l475_3
    call __lasm_sin
    j .l475_4
.l475_0:
    feq.d a0, fa0, fa0
    beqz a0, .l475_2
    fli.d fa0, nan
    ret
.l475_3:
    call __lasm_cos
.l475_4:
    li a0, 2
    bltu s0, a0, .l475_5
    fneg.d fa0, fa0
.l475_5:
    lw ra, 28(sp)
    lw s0, 24(sp)
    addi sp, sp, 32
.l475_2:
    ret
    .section .rodata
    .balign 8
.l475_1:
    .quad 0x3e40000000000000
    .balign 4

sin.ilp32:
    fmvp.d.x fa5, a0, a1
    fabs.d fa4, fa5
    fli.d fa3, inf
    flt.d a0, fa4, fa3
    beqz a0, .l476_0
    lui a0, %hi(.l476_1)
    fld fa3, %lo(.l476_1)(a0)
    flt.d a0, fa4, fa3
    bnez a0, .l476_2
    addi sp, sp, -48
    sw ra, 44(sp)
    sw s0, 40(sp)
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    addi a2, sp, 24
    call __lasm_quarters
    mv s0, a0
    andi a0, a0, 1
    bnez a0, .l476_3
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
    j .l476_4
.l476_0:
    feq.d a0, fa5, fa5
    beqz a0, .l476_2
    fli.d fa5, nan
    j .l476_2
.l476_3:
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
.l476_4:
    fmvp.d.x fa5, a0, a1
    li a0, 2
    bltu s0, a0, .l476_5
    fneg.d fa5, fa5
.l476_5:
    lw ra, 44(sp)
    lw s0, 40(sp)
    addi sp, sp, 48
.l476_2:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
    .section .rodata
    .balign 8
.l476_1:
    .quad 0x3e40000000000000
    .balign 4

cos:
    fabs.d fa5, fa0
    fli.d fa4, inf
    flt.d a0, fa5, fa4
    beqz a0, .l477_0
    addi sp, sp, -32
    sw ra, 28(sp)
    sw s0, 24(sp)
    addi a0, sp, 8
    call __lasm_quarters
    fld fa0, 8(sp)
    fld fa1, 16(sp)
    andi a1, a0, 1
    addi s0, a0, 1
    bnez a1, .l477_1
    call __lasm_cos
    j .l477_2
.l477_0:
    feq.d a0, fa0, fa0
    beqz a0, .l477_3
    fli.d fa0, nan
    ret
.l477_1:
    call __lasm_sin
.l477_2:
    andi s0, s0, 2
    beqz s0, .l477_4
    fneg.d fa0, fa0
.l477_4:
    lw ra, 28(sp)
    lw s0, 24(sp)
    addi sp, sp, 32
.l477_3:
    ret

cos.ilp32:
    fmvp.d.x fa5, a0, a1
    fabs.d fa4, fa5
    fli.d fa3, inf
    flt.d a0, fa4, fa3
    beqz a0, .l478_0
    addi sp, sp, -48
    sw ra, 44(sp)
    sw s0, 40(sp)
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    addi a2, sp, 24
    call __lasm_quarters
    andi a1, a0, 1
    addi s0, a0, 1
    bnez a1, .l478_1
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
    j .l478_2
.l478_0:
    feq.d a0, fa5, fa5
    beqz a0, .l478_3
    fli.d fa5, nan
    j .l478_3
.l478_1:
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
.l478_2:
    fmvp.d.x fa5, a0, a1
    andi s0, s0, 2
    beqz s0, .l478_4
    fneg.d fa5, fa5
.l478_4:
    lw ra, 44(sp)
    lw s0, 40(sp)
    addi sp, sp, 48
.l478_3:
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
    beqz a2, .l479_0
    mv a0, sp
    fmv.d fa0, fs0
    call __lasm_quarters
    lui a1, %hi(.l479_1)
    fld fa5, %lo(.l479_1)(a1)
    fld fs1, 0(sp)
    fld fs2, 8(sp)
    flt.d a1, fs3, fa5
    mv s2, a0
    bnez a1, .l479_2
    fmv.d fa0, fs1
    fmv.d fa1, fs2
    call __lasm_sin
    fmv.d fs0, fa0
.l479_2:
    fmv.d fa0, fs1
    fmv.d fa1, fs2
    call __lasm_cos
    andi a0, s2, 1
    beqz a0, .l479_3
    fmv.d fa5, fa0
    j .l479_4
.l479_0:
    feq.d a0, fs0, fs0
    beqz a0, .l479_5
    fli.d fs0, nan
.l479_5:
    fsd fs0, 0(s0)
    fsd fs0, 0(s1)
    j .l479_6
.l479_3:
    fmv.d fa5, fs0
    fmv.d fs0, fa0
.l479_4:
    li a0, 2
    bltu s2, a0, .l479_7
    fneg.d fa5, fa5
.l479_7:
    addi s2, s2, 1
    andi a0, s2, 2
    fsd fa5, 0(s1)
    beqz a0, .l479_8
    fneg.d fs0, fs0
.l479_8:
    fsd fs0, 0(s0)
.l479_6:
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
.l479_1:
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
    beqz a0, .l480_0
    fmv.x.w a0, fa4
    fsd fa4, 8(sp)
    fmvh.x.d a1, fa4
    addi a2, sp, 32
    fsd fa3, 0(sp)
    call __lasm_quarters
    lui a1, %hi(.l480_1)
    fld fa5, %lo(.l480_1)(a1)
    fld fa4, 0(sp)
    flt.d a1, fa4, fa5
    mv s2, a0
    bnez a1, .l480_2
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
.l480_2:
    addi a0, sp, 32
    call __lasm_cos
    andi a2, s2, 1
    fmvp.d.x fa4, a0, a1
    beqz a2, .l480_3
    fmv.d fa5, fa4
    fld fa4, 8(sp)
    j .l480_4
.l480_0:
    feq.d a0, fa4, fa4
    beqz a0, .l480_5
    fli.d fa4, nan
.l480_5:
    fsd fa4, 0(s0)
    fsd fa4, 0(s1)
    j .l480_6
.l480_3:
    fld fa5, 8(sp)
.l480_4:
    li a0, 2
    bltu s2, a0, .l480_7
    fneg.d fa5, fa5
.l480_7:
    addi s2, s2, 1
    andi a0, s2, 2
    fsd fa5, 0(s1)
    beqz a0, .l480_8
    fneg.d fa4, fa4
.l480_8:
    fsd fa4, 0(s0)
.l480_6:
    lw ra, 60(sp)
    lw s0, 56(sp)
    lw s1, 52(sp)
    lw s2, 48(sp)
    addi sp, sp, 64
    ret
    .section .rodata
    .balign 8
.l480_1:
    .quad 0x3e40000000000000
    .balign 4

tan:
    fabs.d fa5, fa0
    fli.d fa4, inf
    flt.d a0, fa5, fa4
    beqz a0, .l481_0
    lui a0, %hi(.l481_1)
    fld fa4, %lo(.l481_1)(a0)
    flt.d a0, fa5, fa4
    bnez a0, .l481_2
    addi sp, sp, -32
    sw ra, 28(sp)
    addi a0, sp, 8
    call __lasm_quarters
    fld fa4, 8(sp)
    lui a1, %hi(.l481_3)
    fld fa5, %lo(.l481_3)(a1)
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
    lui a1, %hi(.l481_4)
    fld ft1, %lo(.l481_4)(a1)
    lui a1, %hi(.l481_5)
    fld ft2, %lo(.l481_5)(a1)
    lui a1, %hi(.l481_6)
    fld ft3, %lo(.l481_6)(a1)
    fmul.d ft1, fa3, ft1
    fadd.d ft1, ft1, ft2
    fmul.d ft1, fa3, ft1
    fadd.d ft1, ft1, ft3
    lui a1, %hi(.l481_7)
    fld ft2, %lo(.l481_7)(a1)
    lui a1, %hi(.l481_8)
    fld ft3, %lo(.l481_8)(a1)
    fmul.d ft1, fa3, ft1
    fadd.d ft1, ft1, ft2
    fmul.d ft1, fa3, ft1
    fadd.d ft1, ft1, ft3
    lui a1, %hi(.l481_9)
    fld ft2, %lo(.l481_9)(a1)
    lui a1, %hi(.l481_10)
    fld ft3, %lo(.l481_10)(a1)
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
    lui a1, %hi(.l481_11)
    fld ft1, %lo(.l481_11)(a1)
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
    lui a1, %hi(.l481_12)
    fld ft6, %lo(.l481_12)(a1)
    lui a1, %hi(.l481_13)
    fld ft7, %lo(.l481_13)(a1)
    lui a1, %hi(.l481_14)
    fld fa6, %lo(.l481_14)(a1)
    fmul.d ft6, fa3, ft6
    fadd.d ft6, ft6, ft7
    fmul.d ft6, fa3, ft6
    fadd.d ft6, ft6, fa6
    lui a1, %hi(.l481_15)
    fld ft7, %lo(.l481_15)(a1)
    lui a1, %hi(.l481_16)
    fld fa6, %lo(.l481_16)(a1)
    fmul.d ft6, fa3, ft6
    fadd.d ft6, ft6, ft7
    fmul.d ft6, fa3, ft6
    fadd.d ft6, ft6, fa6
    lui a1, %hi(.l481_17)
    fld ft7, %lo(.l481_17)(a1)
    lui a1, %hi(.l481_18)
    fld fa6, %lo(.l481_18)(a1)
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
    bnez a0, .l481_19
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
.l481_2:
    ret
.l481_0:
    feq.d a0, fa0, fa0
    beqz a0, .l481_2
    fli.d fa0, nan
    ret
.l481_19:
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
.l481_1:
    .quad 0x3e40000000000000
.l481_3:
    .quad 0x41a0000002000000
.l481_4:
    .quad 0x3ce952c77030ad4a
.l481_5:
    .quad 0xbd6ae7f3e733b81f
.l481_6:
    .quad 0x3de6124613a86d09
.l481_7:
    .quad 0xbe5ae64567f544e4
.l481_8:
    .quad 0x3ec71de3a556c734
.l481_9:
    .quad 0xbf2a01a01a01a01a
.l481_10:
    .quad 0x3f81111111111111
.l481_11:
    .quad 0xc018000000000000
.l481_12:
    .quad 0x3d2ae7f3e733b81f
.l481_13:
    .quad 0xbda93974a8c07c9d
.l481_14:
    .quad 0x3e21eed8eff8d898
.l481_15:
    .quad 0xbe927e4fb7789f5c
.l481_16:
    .quad 0x3efa01a01a01a01a
.l481_17:
    .quad 0xbf56c16c16c16c17
.l481_18:
    .quad 0x3fa5555555555555
    .balign 4

tan.ilp32:
    fmvp.d.x fa5, a0, a1
    fabs.d fa4, fa5
    fli.d fa3, inf
    flt.d a0, fa4, fa3
    beqz a0, .l482_0
    lui a0, %hi(.l482_1)
    fld fa3, %lo(.l482_1)(a0)
    flt.d a0, fa4, fa3
    bnez a0, .l482_2
    addi sp, sp, -32
    sw ra, 28(sp)
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    addi a2, sp, 8
    call __lasm_quarters
    fld fa4, 8(sp)
    lui a1, %hi(.l482_3)
    fld fa5, %lo(.l482_3)(a1)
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
    lui a1, %hi(.l482_4)
    fld ft1, %lo(.l482_4)(a1)
    lui a1, %hi(.l482_5)
    fld ft2, %lo(.l482_5)(a1)
    lui a1, %hi(.l482_6)
    fld ft3, %lo(.l482_6)(a1)
    fmul.d ft1, fa3, ft1
    fadd.d ft1, ft1, ft2
    fmul.d ft1, fa3, ft1
    fadd.d ft1, ft1, ft3
    lui a1, %hi(.l482_7)
    fld ft2, %lo(.l482_7)(a1)
    lui a1, %hi(.l482_8)
    fld ft3, %lo(.l482_8)(a1)
    fmul.d ft1, fa3, ft1
    fadd.d ft1, ft1, ft2
    fmul.d ft1, fa3, ft1
    fadd.d ft1, ft1, ft3
    lui a1, %hi(.l482_9)
    fld ft2, %lo(.l482_9)(a1)
    lui a1, %hi(.l482_10)
    fld ft3, %lo(.l482_10)(a1)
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
    lui a1, %hi(.l482_11)
    fld ft1, %lo(.l482_11)(a1)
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
    lui a1, %hi(.l482_12)
    fld ft6, %lo(.l482_12)(a1)
    lui a1, %hi(.l482_13)
    fld ft7, %lo(.l482_13)(a1)
    lui a1, %hi(.l482_14)
    fld fa6, %lo(.l482_14)(a1)
    fmul.d ft6, fa3, ft6
    fadd.d ft6, ft6, ft7
    fmul.d ft6, fa3, ft6
    fadd.d ft6, ft6, fa6
    lui a1, %hi(.l482_15)
    fld ft7, %lo(.l482_15)(a1)
    lui a1, %hi(.l482_16)
    fld fa6, %lo(.l482_16)(a1)
    fmul.d ft6, fa3, ft6
    fadd.d ft6, ft6, ft7
    fmul.d ft6, fa3, ft6
    fadd.d ft6, ft6, fa6
    lui a1, %hi(.l482_17)
    fld ft7, %lo(.l482_17)(a1)
    lui a1, %hi(.l482_18)
    fld fa6, %lo(.l482_18)(a1)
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
    bnez a0, .l482_19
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
    j .l482_2
.l482_0:
    feq.d a0, fa5, fa5
    beqz a0, .l482_2
    fli.d fa5, nan
    j .l482_2
.l482_19:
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
.l482_2:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
    .section .rodata
    .balign 8
.l482_1:
    .quad 0x3e40000000000000
.l482_3:
    .quad 0x41a0000002000000
.l482_4:
    .quad 0x3ce952c77030ad4a
.l482_5:
    .quad 0xbd6ae7f3e733b81f
.l482_6:
    .quad 0x3de6124613a86d09
.l482_7:
    .quad 0xbe5ae64567f544e4
.l482_8:
    .quad 0x3ec71de3a556c734
.l482_9:
    .quad 0xbf2a01a01a01a01a
.l482_10:
    .quad 0x3f81111111111111
.l482_11:
    .quad 0xc018000000000000
.l482_12:
    .quad 0x3d2ae7f3e733b81f
.l482_13:
    .quad 0xbda93974a8c07c9d
.l482_14:
    .quad 0x3e21eed8eff8d898
.l482_15:
    .quad 0xbe927e4fb7789f5c
.l482_16:
    .quad 0x3efa01a01a01a01a
.l482_17:
    .quad 0xbf56c16c16c16c17
.l482_18:
    .quad 0x3fa5555555555555
    .balign 4

__lasm_atan:
    fli.d fa5, 1.0
    flt.d a0, fa5, fa0
    beqz a0, .l483_0
    lui a0, %hi(.l483_1)
    fld fa4, %lo(.l483_1)(a0)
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
    j .l483_2
.l483_0:
    fmv.d fa5, fa0
.l483_2:
    fli.d fa4, 16.0
    fmul.d fa4, fa5, fa4
    fli.d fa3, 0.5
    fadd.d fa4, fa4, fa3
    fcvt.w.d a0, fa4, rtz
    beqz a0, .l483_3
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
    lui a1, %hi(.l483_1)
    fld fa1, %lo(.l483_1)(a1)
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
.l483_3:
    fli.d fa4, 1.0
    flt.d a1, fa4, fa0
    fmul.d fa4, fa5, fa5
    fmul.d fa3, fa5, fa4
    lui a2, %hi(.l483_4)
    fld fa2, %lo(.l483_4)(a2)
    lui a2, %hi(.l483_5)
    fld fa0, %lo(.l483_5)(a2)
    lui a2, %hi(.l483_6)
    fld ft0, %lo(.l483_6)(a2)
    fmul.d fa2, fa4, fa2
    fadd.d fa2, fa2, fa0
    fmul.d fa2, fa4, fa2
    fadd.d fa2, fa2, ft0
    lui a2, %hi(.l483_7)
    fld fa0, %lo(.l483_7)(a2)
    lui a2, %hi(.l483_8)
    fld ft0, %lo(.l483_8)(a2)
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
    beqz a1, .l483_9
    lui a0, %hi(.l483_10)
    fld fa5, %lo(.l483_10)(a0)
    lui a0, %hi(.l483_11)
    fld fa4, %lo(.l483_11)(a0)
    fsub.d fa3, fa5, fa0
    fadd.d fa4, fa3, fa4
    fsub.d fa2, fa4, fa3
    fadd.d fa5, fa2, fa5
    lui a0, %hi(.l483_12)
    fld fa2, %lo(.l483_12)(a0)
    fneg.d fa0, fa0
    fsub.d fa4, fa0, fa4
    fadd.d fa5, fa4, fa5
    fsub.d fa4, fa2, fa1
    fadd.d fa5, fa4, fa5
    fadd.d fa0, fa3, fa5
    fsub.d fa4, fa3, fa0
    fadd.d fa1, fa5, fa4
.l483_9:
    ret
    .section .rodata
    .balign 8
.l483_1:
    .quad 0x41a0000002000000
.l483_4:
    .quad 0xbfb745d1745d1746
.l483_5:
    .quad 0x3fbc71c71c71c71c
.l483_6:
    .quad 0xbfc2492492492492
.l483_7:
    .quad 0x3fc999999999999a
.l483_8:
    .quad 0xbfd5555555555555
.l483_10:
    .quad 0x3ff921fb54442d18
.l483_11:
    .quad 0xbff921fb54442d18
.l483_12:
    .quad 0x3c91a62633145c07
    .balign 4

__lasm_atan.ilp32:
    fld fa5, 0(a1)
    fld fa4, 8(a1)
    fli.d fa3, 1.0
    flt.d a2, fa3, fa5
    beqz a2, .l484_0
    lui a2, %hi(.l484_1)
    fld fa2, %lo(.l484_1)(a2)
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
    j .l484_2
.l484_0:
    fmv.d fa3, fa5
.l484_2:
    fli.d fa2, 16.0
    fmul.d fa2, fa3, fa2
    fli.d fa1, 0.5
    fadd.d fa2, fa2, fa1
    fcvt.w.d a1, fa2, rtz
    beqz a1, .l484_3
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
    lui a2, %hi(.l484_1)
    fld fa0, %lo(.l484_1)(a2)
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
.l484_3:
    fli.d fa2, 1.0
    flt.d a2, fa2, fa5
    fmul.d fa5, fa3, fa3
    fmul.d fa2, fa3, fa5
    lui a3, %hi(.l484_4)
    fld fa1, %lo(.l484_4)(a3)
    lui a3, %hi(.l484_5)
    fld fa0, %lo(.l484_5)(a3)
    lui a3, %hi(.l484_6)
    fld ft0, %lo(.l484_6)(a3)
    fmul.d fa1, fa5, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa5, fa1
    fadd.d fa1, fa1, ft0
    lui a3, %hi(.l484_7)
    fld fa0, %lo(.l484_7)(a3)
    lui a3, %hi(.l484_8)
    fld ft0, %lo(.l484_8)(a3)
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
    beqz a2, .l484_9
    lui a1, %hi(.l484_10)
    fld fa3, %lo(.l484_10)(a1)
    lui a1, %hi(.l484_11)
    fld fa2, %lo(.l484_11)(a1)
    fsub.d fa1, fa3, fa5
    fadd.d fa2, fa1, fa2
    fsub.d fa0, fa2, fa1
    fadd.d fa3, fa0, fa3
    lui a1, %hi(.l484_12)
    fld fa0, %lo(.l484_12)(a1)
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
.l484_9:
    ret
    .section .rodata
    .balign 8
.l484_1:
    .quad 0x41a0000002000000
.l484_4:
    .quad 0xbfb745d1745d1746
.l484_5:
    .quad 0x3fbc71c71c71c71c
.l484_6:
    .quad 0xbfc2492492492492
.l484_7:
    .quad 0x3fc999999999999a
.l484_8:
    .quad 0xbfd5555555555555
.l484_10:
    .quad 0x3ff921fb54442d18
.l484_11:
    .quad 0xbff921fb54442d18
.l484_12:
    .quad 0x3c91a62633145c07
    .balign 4

atan:
    addi sp, sp, -16
    sw ra, 12(sp)
    fsd fs0, 0(sp)
    fmv.d fs0, fa0
    feq.d a0, fa0, fa0
    beqz a0, .l485_0
    lui a0, %hi(.l485_1)
    fld fa5, %lo(.l485_1)(a0)
    fabs.d fa0, fs0
    flt.d a0, fa0, fa5
    bnez a0, .l485_0
    lui a0, %hi(.l485_2)
    fld fa5, %lo(.l485_2)(a0)
    flt.d a0, fa5, fa0
    beqz a0, .l485_3
    lui a0, %hi(.l485_4)
    fld fa5, %lo(.l485_4)(a0)
    fsgnj.d fa0, fa5, fs0
    j .l485_5
.l485_0:
    fmv.d fa0, fs0
    j .l485_5
.l485_3:
    fcvt.d.w fa1, zero
    call __lasm_atan
    fsgnj.d fa0, fa0, fs0
.l485_5:
    lw ra, 12(sp)
    fld fs0, 0(sp)
    addi sp, sp, 16
    ret
    .section .rodata
    .balign 8
.l485_1:
    .quad 0x3e40000000000000
.l485_2:
    .quad 0x43b0000000000000
.l485_4:
    .quad 0x3ff921fb54442d18
    .balign 4

atan.ilp32:
    fmvp.d.x fa3, a0, a1
    feq.d a0, fa3, fa3
    beqz a0, .l486_0
    lui a0, %hi(.l486_1)
    fld fa4, %lo(.l486_1)(a0)
    fabs.d fa5, fa3
    flt.d a0, fa5, fa4
    bnez a0, .l486_0
    lui a0, %hi(.l486_2)
    fld fa4, %lo(.l486_2)(a0)
    flt.d a0, fa4, fa5
    beqz a0, .l486_3
    lui a0, %hi(.l486_4)
    fld fa5, %lo(.l486_4)(a0)
    fsgnj.d fa5, fa5, fa3
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
.l486_0:
    fmv.x.w a0, fa3
    fmvh.x.d a1, fa3
    ret
.l486_3:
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
.l486_1:
    .quad 0x3e40000000000000
.l486_2:
    .quad 0x43b0000000000000
.l486_4:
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
    beqz a0, .l487_0
    fcvt.d.w fa5, zero
    feq.d a0, fs0, fa5
    fmvh.x.d s0, fa1
    beqz a0, .l487_1
    bgez s0, .l487_2
    lui a0, %hi(.l487_3)
    fld fa5, %lo(.l487_3)(a0)
    fsgnj.d fs0, fa5, fs0
.l487_2:
    fmv.d fa0, fs0
    j .l487_4
.l487_1:
    fcvt.d.w fa5, zero
    feq.d a0, fa1, fa5
    beqz a0, .l487_5
    lui a0, %hi(.l487_6)
    fld fa5, %lo(.l487_6)(a0)
.l487_7:
    fsgnj.d fa0, fa5, fs0
    j .l487_4
.l487_5:
    fabs.d fa4, fs0
    fli.d fa3, inf
    feq.d a0, fa4, fa3
    fabs.d fa5, fa1
    bnez a0, .l487_8
    feq.d a1, fa5, fa3
    bnez a1, .l487_8
    lui a0, %hi(.l487_9)
    fld fa3, %lo(.l487_9)(a0)
    flt.d a0, fa3, fa4
    bnez a0, .l487_10
    flt.d a0, fa3, fa5
    bnez a0, .l487_10
    lui a0, %hi(.l487_11)
    fld fa3, %lo(.l487_11)(a0)
    flt.d a0, fa4, fa3
    bnez a0, .l487_12
    flt.d a0, fa5, fa3
    beqz a0, .l487_13
.l487_12:
    lui a0, %hi(.l487_9)
    fld fa3, %lo(.l487_9)(a0)
    j .l487_14
.l487_8:
    feq.d a1, fa5, fa3
    fcvt.d.w fa5, zero
    beqz a0, .l487_15
    xori a2, a1, 1
    slli a2, a2, 3
    lui a3, %hi(.l487_16)
    addi a3, a3, %lo(.l487_16)
    add a2, a3, a2
    fld fa5, 0(a2)
.l487_15:
    fmv.d fa4, fa5
    bnez a1, .l487_17
    beqz a0, .l487_18
.l487_19:
    bltz s0, .l487_20
.l487_21:
    fmv.d fa4, fa5
.l487_20:
    fsgnj.d fa0, fa4, fs0
    j .l487_4
.l487_17:
    lui a1, %hi(.l487_22)
    fld fa4, %lo(.l487_22)(a1)
    bnez a0, .l487_19
.l487_18:
    lui a0, %hi(.l487_3)
    fld fa4, %lo(.l487_3)(a0)
    bgez s0, .l487_21
    j .l487_20
.l487_10:
    lui a0, %hi(.l487_23)
    fld fa3, %lo(.l487_23)(a0)
.l487_14:
    fmul.d fa4, fa4, fa3
    fmul.d fa5, fa5, fa3
.l487_13:
    lui a0, %hi(.l487_24)
    fld fa3, %lo(.l487_24)(a0)
    fmul.d fa3, fa5, fa3
    flt.d a0, fa4, fa3
    beqz a0, .l487_25
    bltz s0, .l487_26
    fdiv.d fs0, fs0, fa1
    j .l487_2
.l487_25:
    lui a0, %hi(.l487_27)
    fld fa3, %lo(.l487_27)(a0)
    fmul.d fa3, fa5, fa3
    flt.d a0, fa3, fa4
    beqz a0, .l487_28
    lui a0, %hi(.l487_29)
    fld fa1, %lo(.l487_29)(a0)
    lui a0, %hi(.l487_6)
    fld fa0, %lo(.l487_6)(a0)
    j .l487_30
.l487_28:
    lui a0, %hi(.l487_31)
    fld fa3, %lo(.l487_31)(a0)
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
.l487_30:
    bgez s0, .l487_32
    lui a0, %hi(.l487_3)
    fld fa5, %lo(.l487_3)(a0)
    lui a0, %hi(.l487_33)
    fld fa4, %lo(.l487_33)(a0)
    fsub.d fa3, fa5, fa0
    fadd.d fa4, fa3, fa4
    fsub.d fa2, fa4, fa3
    fadd.d fa5, fa2, fa5
    lui a0, %hi(.l487_34)
    fld fa2, %lo(.l487_34)(a0)
    fneg.d fa0, fa0
    fsub.d fa4, fa0, fa4
    fadd.d fa5, fa4, fa5
    fsub.d fa4, fa2, fa1
    fadd.d fa5, fa4, fa5
    fadd.d fa0, fa3, fa5
.l487_32:
    fsgnj.d fa0, fa0, fs0
.l487_4:
    lw ra, 12(sp)
    lw s0, 8(sp)
    fld fs0, 0(sp)
    addi sp, sp, 16
    ret
.l487_26:
    lui a0, %hi(.l487_3)
    fld fa5, %lo(.l487_3)(a0)
    j .l487_7
.l487_0:
    fadd.d fs0, fs0, fa1
    j .l487_2
    .section .rodata
.l487_3:
    .quad 0x400921fb54442d18
.l487_6:
    .quad 0x3ff921fb54442d18
    .balign 8
.l487_9:
    .quad 0x5f30000000000000
.l487_11:
    .quad 0x26f0000000000000
    .balign 8
.l487_16:
    .quad 0x3fe921fb54442d18, 0x3ff921fb54442d18
.l487_22:
    .quad 0x4002d97c7f3321d2
.l487_23:
    .quad 0x1a70000000000000
.l487_24:
    .quad 0x3c30000000000000
.l487_27:
    .quad 0x43b0000000000000
.l487_29:
    .quad 0x3c91a62633145c07
.l487_31:
    .quad 0x41a0000002000000
.l487_33:
    .quad 0xc00921fb54442d18
.l487_34:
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
    beqz a0, .l488_0
    fcvt.d.w fa5, zero
    feq.d a0, ft0, fa5
    fmvh.x.d s0, fa3
    beqz a0, .l488_1
    bgez s0, .l488_2
    lui a0, %hi(.l488_3)
    fld fa5, %lo(.l488_3)(a0)
    fsgnj.d ft0, fa5, ft0
.l488_2:
    fmv.x.w a0, ft0
    fmvh.x.d a1, ft0
    j .l488_4
.l488_1:
    fcvt.d.w fa5, zero
    feq.d a0, fa3, fa5
    beqz a0, .l488_5
    lui a0, %hi(.l488_6)
    fld fa5, %lo(.l488_6)(a0)
.l488_7:
    fsgnj.d fa5, fa5, ft0
.l488_8:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
.l488_4:
    lw ra, 44(sp)
    lw s0, 40(sp)
    addi sp, sp, 48
    ret
.l488_5:
    fabs.d fa4, ft0
    fli.d fa2, inf
    feq.d a0, fa4, fa2
    fabs.d fa5, fa3
    bnez a0, .l488_9
    feq.d a1, fa5, fa2
    bnez a1, .l488_9
    lui a0, %hi(.l488_10)
    fld fa2, %lo(.l488_10)(a0)
    flt.d a0, fa2, fa4
    bnez a0, .l488_11
    flt.d a0, fa2, fa5
    bnez a0, .l488_11
    lui a0, %hi(.l488_12)
    fld fa2, %lo(.l488_12)(a0)
    flt.d a0, fa4, fa2
    bnez a0, .l488_13
    flt.d a0, fa5, fa2
    beqz a0, .l488_14
.l488_13:
    lui a0, %hi(.l488_10)
    fld fa2, %lo(.l488_10)(a0)
    j .l488_15
.l488_9:
    feq.d a1, fa5, fa2
    fcvt.d.w fa5, zero
    beqz a0, .l488_16
    xori a2, a1, 1
    slli a2, a2, 3
    lui a3, %hi(.l488_17)
    addi a3, a3, %lo(.l488_17)
    add a2, a3, a2
    fld fa5, 0(a2)
.l488_16:
    fmv.d fa4, fa5
    bnez a1, .l488_18
    beqz a0, .l488_19
.l488_20:
    bltz s0, .l488_21
.l488_22:
    fmv.d fa4, fa5
.l488_21:
    fsgnj.d fa5, fa4, ft0
    j .l488_8
.l488_18:
    lui a1, %hi(.l488_23)
    fld fa4, %lo(.l488_23)(a1)
    bnez a0, .l488_20
.l488_19:
    lui a0, %hi(.l488_3)
    fld fa4, %lo(.l488_3)(a0)
    bgez s0, .l488_22
    j .l488_21
.l488_11:
    lui a0, %hi(.l488_24)
    fld fa2, %lo(.l488_24)(a0)
.l488_15:
    fmul.d fa4, fa4, fa2
    fmul.d fa5, fa5, fa2
.l488_14:
    lui a0, %hi(.l488_25)
    fld fa2, %lo(.l488_25)(a0)
    fmul.d fa2, fa5, fa2
    flt.d a0, fa4, fa2
    beqz a0, .l488_26
    bltz s0, .l488_27
    fdiv.d ft0, ft0, fa3
    j .l488_2
.l488_26:
    lui a0, %hi(.l488_28)
    fld fa3, %lo(.l488_28)(a0)
    fmul.d fa3, fa5, fa3
    flt.d a0, fa3, fa4
    beqz a0, .l488_29
    lui a0, 248090
    addi a0, a0, 1574
    sw a0, 20(sp)
    lui a0, %hi(.l488_6)
    fld fa5, %lo(.l488_6)(a0)
    lui a0, 209222
    addi a0, a0, -1017
    sw a0, 16(sp)
    j .l488_30
.l488_29:
    lui a0, %hi(.l488_31)
    fld fa3, %lo(.l488_31)(a0)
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
.l488_30:
    bgez s0, .l488_7
    lui a0, %hi(.l488_3)
    fld fa4, %lo(.l488_3)(a0)
    lui a0, %hi(.l488_32)
    fld fa3, %lo(.l488_32)(a0)
    fld fa2, 16(sp)
    fsub.d fa1, fa4, fa5
    fadd.d fa3, fa1, fa3
    fsub.d fa0, fa3, fa1
    fadd.d fa4, fa0, fa4
    lui a0, %hi(.l488_33)
    fld fa0, %lo(.l488_33)(a0)
    fneg.d fa5, fa5
    fsub.d fa5, fa5, fa3
    fadd.d fa5, fa5, fa4
    fsub.d fa4, fa0, fa2
    fadd.d fa5, fa4, fa5
    fadd.d fa5, fa1, fa5
    j .l488_7
.l488_27:
    lui a0, %hi(.l488_3)
    fld fa5, %lo(.l488_3)(a0)
    j .l488_7
.l488_0:
    fadd.d ft0, ft0, fa3
    j .l488_2
    .section .rodata
.l488_3:
    .quad 0x400921fb54442d18
.l488_6:
    .quad 0x3ff921fb54442d18
    .balign 8
.l488_10:
    .quad 0x5f30000000000000
.l488_12:
    .quad 0x26f0000000000000
    .balign 8
.l488_17:
    .quad 0x3fe921fb54442d18, 0x3ff921fb54442d18
.l488_23:
    .quad 0x4002d97c7f3321d2
.l488_24:
    .quad 0x1a70000000000000
.l488_25:
    .quad 0x3c30000000000000
.l488_28:
    .quad 0x43b0000000000000
.l488_31:
    .quad 0x41a0000002000000
.l488_32:
    .quad 0xc00921fb54442d18
.l488_33:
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
    bnez a0, .l489_0
    feq.d a0, fs0, fs0
    beqz a0, .l489_1
    fli.d fs0, nan
    j .l489_1
.l489_0:
    lui a0, %hi(.l489_2)
    fld fa4, %lo(.l489_2)(a0)
    flt.d a0, fa5, fa4
    beqz a0, .l489_3
.l489_1:
    fmv.d fa0, fs0
    j .l489_4
.l489_3:
    lui a0, %hi(.l489_5)
    fld fa2, %lo(.l489_5)(a0)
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
    bnez a0, .l489_6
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
.l489_6:
    lui a0, %hi(.l489_7)
    fld fa2, %lo(.l489_7)(a0)
    fmul.d fa2, fa4, fa2
    flt.d a0, fa2, fa5
    beqz a0, .l489_8
    lui a0, %hi(.l489_9)
    fld fa0, %lo(.l489_9)(a0)
    j .l489_10
.l489_8:
    lui a0, %hi(.l489_5)
    fld fa2, %lo(.l489_5)(a0)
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
.l489_10:
    fsgnj.d fa0, fa0, fs0
.l489_4:
    lw ra, 12(sp)
    fld fs0, 0(sp)
    addi sp, sp, 16
    ret
    .section .rodata
    .balign 8
.l489_2:
    .quad 0x3e40000000000000
.l489_5:
    .quad 0x41a0000002000000
.l489_7:
    .quad 0x43b0000000000000
.l489_9:
    .quad 0x3ff921fb54442d18
    .balign 4

asin.ilp32:
    fmvp.d.x ft2, a0, a1
    fabs.d fa5, ft2
    fli.d fa4, 1.0
    fle.d a0, fa5, fa4
    bnez a0, .l490_0
    feq.d a0, ft2, ft2
    beqz a0, .l490_1
    fli.d ft2, nan
    j .l490_1
.l490_0:
    lui a0, %hi(.l490_2)
    fld fa4, %lo(.l490_2)(a0)
    flt.d a0, fa5, fa4
    beqz a0, .l490_3
.l490_1:
    fmv.x.w a0, ft2
    fmvh.x.d a1, ft2
    ret
.l490_3:
    lui a0, %hi(.l490_4)
    fld fa2, %lo(.l490_4)(a0)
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
    bnez a0, .l490_5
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
.l490_5:
    lui a0, %hi(.l490_6)
    fld fa2, %lo(.l490_6)(a0)
    fmul.d fa2, fa4, fa2
    flt.d a0, fa2, fa5
    beqz a0, .l490_7
    lui a0, %hi(.l490_8)
    fld fa5, %lo(.l490_8)(a0)
    j .l490_9
.l490_7:
    addi sp, sp, -48
    sw ra, 44(sp)
    lui a0, %hi(.l490_4)
    fld fa2, %lo(.l490_4)(a0)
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
.l490_9:
    fsgnj.d fa5, fa5, ft2
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
    .section .rodata
    .balign 8
.l490_2:
    .quad 0x3e40000000000000
.l490_4:
    .quad 0x41a0000002000000
.l490_6:
    .quad 0x43b0000000000000
.l490_8:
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
    bnez a0, .l491_0
    feq.d a0, fs0, fs0
    beqz a0, .l491_1
    fli.d fs0, nan
.l491_1:
    fmv.d fa0, fs0
    j .l491_2
.l491_0:
    lui a0, %hi(.l491_3)
    fld fa4, %lo(.l491_3)(a0)
    flt.d a0, fa5, fa4
    beqz a0, .l491_4
    lui a0, %hi(.l491_5)
    fld fa0, %lo(.l491_5)(a0)
    j .l491_2
.l491_4:
    fli.d fa4, 0.5
    flt.d a0, fa4, fa5
    beqz a0, .l491_6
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
    lui a0, %hi(.l491_7)
    fld ft0, %lo(.l491_7)(a0)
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
    j .l491_8
.l491_6:
    lui a0, %hi(.l491_7)
    fld fa4, %lo(.l491_7)(a0)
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
.l491_8:
    fcvt.d.w fa2, zero
    feq.d a0, fa4, fa2
    bnez a0, .l491_9
    lui a0, %hi(.l491_7)
    fld fa2, %lo(.l491_7)(a0)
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
.l491_9:
    lui a0, %hi(.l491_10)
    fld fa2, %lo(.l491_10)(a0)
    fmul.d fa2, fa5, fa2
    flt.d a0, fa2, fa4
    beqz a0, .l491_11
    lui a0, %hi(.l491_12)
    fld fa1, %lo(.l491_12)(a0)
    lui a0, %hi(.l491_5)
    fld fa0, %lo(.l491_5)(a0)
    j .l491_13
.l491_11:
    lui a0, %hi(.l491_7)
    fld fa2, %lo(.l491_7)(a0)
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
.l491_13:
    fcvt.d.w fa5, zero
    flt.d a0, fs0, fa5
    beqz a0, .l491_2
    lui a0, %hi(.l491_14)
    fld fa5, %lo(.l491_14)(a0)
    lui a0, %hi(.l491_15)
    fld fa4, %lo(.l491_15)(a0)
    fsub.d fa3, fa5, fa0
    fadd.d fa4, fa3, fa4
    fsub.d fa2, fa4, fa3
    fadd.d fa5, fa2, fa5
    lui a0, %hi(.l491_16)
    fld fa2, %lo(.l491_16)(a0)
    fneg.d fa0, fa0
    fsub.d fa4, fa0, fa4
    fadd.d fa5, fa4, fa5
    fsub.d fa4, fa2, fa1
    fadd.d fa5, fa4, fa5
    fadd.d fa0, fa3, fa5
.l491_2:
    lw ra, 12(sp)
    fld fs0, 0(sp)
    addi sp, sp, 16
    ret
    .section .rodata
    .balign 8
.l491_3:
    .quad 0x3c30000000000000
.l491_5:
    .quad 0x3ff921fb54442d18
.l491_7:
    .quad 0x41a0000002000000
.l491_10:
    .quad 0x43b0000000000000
.l491_12:
    .quad 0x3c91a62633145c07
.l491_14:
    .quad 0x400921fb54442d18
.l491_15:
    .quad 0xc00921fb54442d18
.l491_16:
    .quad 0x3ca1a62633145c07
    .balign 4

acos.ilp32:
    fmvp.d.x ft5, a0, a1
    fabs.d fa5, ft5
    fli.d fa4, 1.0
    fle.d a0, fa5, fa4
    bnez a0, .l492_0
    feq.d a0, ft5, ft5
    beqz a0, .l492_1
    fli.d ft5, nan
    j .l492_1
.l492_0:
    lui a0, %hi(.l492_2)
    fld fa4, %lo(.l492_2)(a0)
    flt.d a0, fa5, fa4
    beqz a0, .l492_3
    lui a0, %hi(.l492_4)
    fld ft5, %lo(.l492_4)(a0)
    j .l492_1
.l492_3:
    fli.d fa4, 0.5
    flt.d a0, fa4, fa5
    beqz a0, .l492_5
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
    lui a0, %hi(.l492_6)
    fld ft0, %lo(.l492_6)(a0)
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
    j .l492_7
.l492_5:
    lui a0, %hi(.l492_6)
    fld fa4, %lo(.l492_6)(a0)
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
.l492_7:
    fcvt.d.w fa2, zero
    feq.d a0, fa4, fa2
    bnez a0, .l492_8
    lui a0, %hi(.l492_6)
    fld fa2, %lo(.l492_6)(a0)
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
.l492_8:
    addi sp, sp, -48
    sw ra, 44(sp)
    lui a0, %hi(.l492_9)
    fld fa2, %lo(.l492_9)(a0)
    fmul.d fa2, fa5, fa2
    flt.d a0, fa2, fa4
    beqz a0, .l492_10
    lui a0, 248090
    addi a0, a0, 1574
    sw a0, 20(sp)
    lui a0, %hi(.l492_4)
    fld fa5, %lo(.l492_4)(a0)
    lui a0, 209222
    addi a0, a0, -1017
    sw a0, 16(sp)
    j .l492_11
.l492_10:
    lui a0, %hi(.l492_6)
    fld fa2, %lo(.l492_6)(a0)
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
.l492_11:
    fcvt.d.w fa4, zero
    flt.d a0, ft5, fa4
    beqz a0, .l492_12
    lui a0, %hi(.l492_13)
    fld fa4, %lo(.l492_13)(a0)
    lui a0, %hi(.l492_14)
    fld fa3, %lo(.l492_14)(a0)
    fld fa2, 16(sp)
    fsub.d fa1, fa4, fa5
    fadd.d fa3, fa1, fa3
    fsub.d fa0, fa3, fa1
    fadd.d fa4, fa0, fa4
    lui a0, %hi(.l492_15)
    fld fa0, %lo(.l492_15)(a0)
    fneg.d fa5, fa5
    fsub.d fa5, fa5, fa3
    fadd.d fa5, fa5, fa4
    fsub.d fa4, fa0, fa2
    fadd.d fa5, fa4, fa5
    fadd.d fa5, fa1, fa5
.l492_12:
    fmv.d ft5, fa5
    lw ra, 44(sp)
    addi sp, sp, 48
.l492_1:
    fmv.x.w a0, ft5
    fmvh.x.d a1, ft5
    ret
    .section .rodata
    .balign 8
.l492_2:
    .quad 0x3c30000000000000
.l492_4:
    .quad 0x3ff921fb54442d18
.l492_6:
    .quad 0x41a0000002000000
.l492_9:
    .quad 0x43b0000000000000
.l492_13:
    .quad 0x400921fb54442d18
.l492_14:
    .quad 0xc00921fb54442d18
.l492_15:
    .quad 0x3ca1a62633145c07
    .balign 4

hypot:
    fmv.d fa5, fa0
    fabs.d fa2, fa0
    fli.d fa0, inf
    feq.d a0, fa2, fa0
    bnez a0, .l493_0
    fabs.d ft0, fa1
    fli.d fa4, inf
    feq.d a0, ft0, fa4
    bnez a0, .l493_0
    feq.d a0, fa1, fa1
    feq.d a1, fa5, fa5
    and a0, a1, a0
    beqz a0, .l493_1
    flt.d a0, fa2, ft0
    fmv.d fa4, fa2
    fmv.d fa3, ft0
    bnez a0, .l493_2
    fmv.d fa4, ft0
    fmv.d fa3, fa2
.l493_2:
    lui a0, %hi(.l493_3)
    fld fa5, %lo(.l493_3)(a0)
    fmul.d fa5, fa3, fa5
    fle.d a0, fa4, fa5
    bnez a0, .l493_1
    lui a0, %hi(.l493_4)
    fld fa5, %lo(.l493_4)(a0)
    flt.d a0, fa5, fa3
    beqz a0, .l493_5
    lui a0, %hi(.l493_6)
    fld fa2, %lo(.l493_6)(a0)
    lui a0, %hi(.l493_7)
    fld fa5, %lo(.l493_7)(a0)
    j .l493_8
.l493_1:
    fadd.d fa0, fa2, ft0
.l493_0:
    ret
.l493_5:
    lui a0, %hi(.l493_9)
    fld fa5, %lo(.l493_9)(a0)
    flt.d a0, fa4, fa5
    fli.d fa5, 1.0
    beqz a0, .l493_10
    lui a0, %hi(.l493_7)
    fld fa2, %lo(.l493_7)(a0)
    lui a0, %hi(.l493_6)
    fld fa5, %lo(.l493_6)(a0)
.l493_8:
    fmul.d fa3, fa3, fa2
    fmul.d fa4, fa4, fa2
.l493_10:
    lui a0, %hi(.l493_11)
    fld fa2, %lo(.l493_11)(a0)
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
    bnez a0, .l493_12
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
.l493_12:
    fmul.d fa0, fa5, fa4
    ret
    .section .rodata
    .balign 8
.l493_3:
    .quad 0x3c30000000000000
.l493_4:
    .quad 0x5f30000000000000
.l493_6:
    .quad 0x1a70000000000000
.l493_7:
    .quad 0x6570000000000000
.l493_9:
    .quad 0x26f0000000000000
.l493_11:
    .quad 0x41a0000002000000
    .balign 4

hypot.ilp32:
    fmvp.d.x fa3, a0, a1
    fabs.d fa5, fa3
    fli.d fa4, inf
    feq.d a0, fa5, fa4
    bnez a0, .l494_0
    fmvp.d.x fa1, a2, a3
    fabs.d fa2, fa1
    fli.d fa0, inf
    feq.d a0, fa2, fa0
    bnez a0, .l494_0
    feq.d a0, fa1, fa1
    feq.d a1, fa3, fa3
    and a0, a1, a0
    beqz a0, .l494_1
    flt.d a0, fa5, fa2
    fmv.d fa3, fa2
    fmv.d fa4, fa5
    bnez a0, .l494_2
    fmv.d fa3, fa5
    fmv.d fa4, fa2
.l494_2:
    lui a0, %hi(.l494_3)
    fld fa1, %lo(.l494_3)(a0)
    fmul.d fa1, fa3, fa1
    fle.d a0, fa4, fa1
    bnez a0, .l494_1
    lui a0, %hi(.l494_4)
    fld fa5, %lo(.l494_4)(a0)
    flt.d a0, fa5, fa3
    beqz a0, .l494_5
    lui a0, %hi(.l494_6)
    fld fa2, %lo(.l494_6)(a0)
    lui a0, %hi(.l494_7)
    fld fa5, %lo(.l494_7)(a0)
    j .l494_8
.l494_1:
    fadd.d fa4, fa5, fa2
    j .l494_0
.l494_5:
    lui a0, %hi(.l494_9)
    fld fa5, %lo(.l494_9)(a0)
    flt.d a0, fa4, fa5
    fli.d fa5, 1.0
    beqz a0, .l494_10
    lui a0, %hi(.l494_7)
    fld fa2, %lo(.l494_7)(a0)
    lui a0, %hi(.l494_6)
    fld fa5, %lo(.l494_6)(a0)
.l494_8:
    fmul.d fa3, fa3, fa2
    fmul.d fa4, fa4, fa2
.l494_10:
    lui a0, %hi(.l494_11)
    fld fa2, %lo(.l494_11)(a0)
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
    bnez a0, .l494_12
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
.l494_12:
    fmul.d fa4, fa5, fa4
.l494_0:
    fmv.x.w a0, fa4
    fmvh.x.d a1, fa4
    ret
    .section .rodata
    .balign 8
.l494_3:
    .quad 0x3c30000000000000
.l494_4:
    .quad 0x5f30000000000000
.l494_6:
    .quad 0x1a70000000000000
.l494_7:
    .quad 0x6570000000000000
.l494_9:
    .quad 0x26f0000000000000
.l494_11:
    .quad 0x41a0000002000000
    .balign 4

hypotf:
    fcvt.d.s fa5, fa0
    fabs.d fa4, fa5
    fli.d fa3, inf
    feq.d a0, fa4, fa3
    fli.s fa0, inf
    beqz a0, .l495_0
.l495_1:
    ret
.l495_0:
    fcvt.d.s fa4, fa1
    fabs.d fa2, fa4
    feq.d a0, fa2, fa3
    bnez a0, .l495_1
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
    bnez a0, .l496_0
    fmv.w.x fa3, a1
    fcvt.d.s fa3, fa3
    fabs.d fa1, fa3
    feq.d a0, fa1, fa2
    bnez a0, .l496_0
    fmul.d fa5, fa4, fa4
    fmul.d fa4, fa3, fa3
    fadd.d fa5, fa5, fa4
    fsqrt.d fa5, fa5
    fcvt.s.d fa5, fa5
.l496_0:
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
    beqz a0, .l497_0
    fabs.d fa5, fs0
    fli.d fa4, inf
    feq.d a0, fa5, fa4
    fli.d fa0, nan
    bnez a0, .l497_1
    fcvt.d.w fa4, zero
    feq.d a0, fa1, fa4
    bnez a0, .l497_1
    fabs.d fa4, fa1
    fli.d fa3, inf
    flt.d a0, fa4, fa3
    beqz a0, .l497_2
    fmvh.x.d a3, fa5
    fmvh.x.d a4, fa4
    fmv.x.w a2, fa4
    beq a4, a3, .l497_3
    sltu a0, a3, a4
    beqz a0, .l497_4
    j .l497_2
.l497_3:
    fmv.x.w a0, fa5
    sltu a0, a0, a2
    bnez a0, .l497_2
.l497_4:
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
    beq t2, a5, .l497_5
    srli t1, t2, 20
    snez t1, t1
.l497_5:
    seqz s0, a7
    add a3, a3, t0
    bnez t1, .l497_6
    lui t0, 256
    addi t0, t0, -1
.l497_7:
    srli t1, a0, 31
    slli a1, a1, 1
    or a1, a1, t1
    slli a0, a0, 1
    seqz t1, a0
    sub t1, a1, t1
    beq t1, t0, .l497_8
    sltu t1, t1, t0
    j .l497_9
.l497_8:
    snez t1, a0
.l497_9:
    addi a3, a3, -1
    bnez t1, .l497_7
.l497_6:
    and a5, a4, a5
    add s0, a7, s0
    beqz a7, .l497_10
    or a4, a5, a6
    j .l497_11
.l497_10:
    srli a4, a2, 31
    slli a6, a5, 1
    or a4, a6, a4
    slli a2, a2, 1
    srli a6, a5, 19
    addi s0, s0, -1
    mv a5, a4
    beqz a6, .l497_10
.l497_11:
    bge a3, s0, .l497_12
.l497_2:
    fmv.d fa0, fs0
    j .l497_1
.l497_12:
    beq a1, a4, .l497_13
    sltu a5, a1, a4
    j .l497_14
.l497_13:
    sltu a5, a0, a2
.l497_14:
    addi a5, a5, -1
    and a6, a5, a4
    and a5, a5, a2
    sltu a7, a0, a5
    sub a1, a1, a6
    sub a1, a1, a7
    sub a0, a0, a5
    beq s0, a3, .l497_15
    sub a3, s0, a3
.l497_16:
    srli a5, a0, 31
    slli a1, a1, 1
    or a1, a1, a5
    slli a0, a0, 1
    beq a1, a4, .l497_17
    sltu a5, a1, a4
    j .l497_18
.l497_17:
    sltu a5, a0, a2
.l497_18:
    addi a5, a5, -1
    and a6, a5, a4
    and a5, a5, a2
    sltu a7, a0, a5
    sub a1, a1, a6
    sub a1, a1, a7
    addi a3, a3, 1
    sub a0, a0, a5
    bnez a3, .l497_16
.l497_15:
    call __floatundidf
    addi a0, s0, -1075
    call scalbn
    fli.d fa5, 1.0
    fsgnj.d fa5, fa5, fs0
    fmul.d fa0, fa5, fa0
.l497_1:
    lw ra, 12(sp)
    lw s0, 8(sp)
    fld fs0, 0(sp)
    addi sp, sp, 16
    ret
.l497_0:
    fadd.d fa0, fs0, fa1
    j .l497_1

fmod.ilp32:
    fmvp.d.x fa1, a0, a1
    fmvp.d.x fa3, a2, a3
    feq.d a0, fa3, fa3
    feq.d a1, fa1, fa1
    and a0, a1, a0
    beqz a0, .l498_0
    fabs.d fa4, fa1
    fli.d fa5, inf
    feq.d a0, fa4, fa5
    fli.d fa5, nan
    bnez a0, .l498_1
    fcvt.d.w fa2, zero
    feq.d a0, fa3, fa2
    bnez a0, .l498_1
    fabs.d fa5, fa3
    fli.d fa3, inf
    flt.d a0, fa5, fa3
    beqz a0, .l498_2
    fmvh.x.d a3, fa4
    fmvh.x.d a4, fa5
    fmv.x.w a2, fa5
    beq a4, a3, .l498_3
    sltu a0, a3, a4
    bnez a0, .l498_2
.l498_4:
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
    beq t2, a5, .l498_5
    srli t1, t2, 20
    snez t1, t1
.l498_5:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    seqz s0, a7
    add a3, a3, t0
    bnez t1, .l498_6
    lui t0, 256
    addi t0, t0, -1
.l498_7:
    srli t1, a0, 31
    slli a1, a1, 1
    or a1, a1, t1
    slli a0, a0, 1
    seqz t1, a0
    sub t1, a1, t1
    beq t1, t0, .l498_8
    sltu t1, t1, t0
    j .l498_9
.l498_8:
    snez t1, a0
.l498_9:
    addi a3, a3, -1
    bnez t1, .l498_7
.l498_6:
    and a5, a4, a5
    add s0, a7, s0
    beqz a7, .l498_10
    or a4, a5, a6
    j .l498_11
.l498_10:
    srli a4, a2, 31
    slli a6, a5, 1
    or a4, a6, a4
    slli a2, a2, 1
    srli a6, a5, 19
    addi s0, s0, -1
    mv a5, a4
    beqz a6, .l498_10
.l498_11:
    bge a3, s0, .l498_12
    fmv.d fa5, fa1
    j .l498_13
.l498_3:
    fmv.x.w a0, fa4
    sltu a0, a0, a2
    beqz a0, .l498_4
.l498_2:
    fmv.d fa5, fa1
    j .l498_1
.l498_12:
    beq a1, a4, .l498_14
    sltu a5, a1, a4
    j .l498_15
.l498_14:
    sltu a5, a0, a2
.l498_15:
    addi a5, a5, -1
    and a6, a5, a4
    and a5, a5, a2
    sltu a7, a0, a5
    sub a1, a1, a6
    sub a1, a1, a7
    sub a0, a0, a5
    fsd fa1, 0(sp)
    beq s0, a3, .l498_16
    sub a3, s0, a3
.l498_17:
    srli a5, a0, 31
    slli a1, a1, 1
    or a1, a1, a5
    slli a0, a0, 1
    beq a1, a4, .l498_18
    sltu a5, a1, a4
    j .l498_19
.l498_18:
    sltu a5, a0, a2
.l498_19:
    addi a5, a5, -1
    and a6, a5, a4
    and a5, a5, a2
    sltu a7, a0, a5
    sub a1, a1, a6
    sub a1, a1, a7
    addi a3, a3, 1
    sub a0, a0, a5
    bnez a3, .l498_17
.l498_16:
    call __floatundidf
    addi a2, s0, -1075
    call scalbn
    fmvp.d.x fa5, a0, a1
    fli.d fa4, 1.0
    fld fa3, 0(sp)
    fsgnj.d fa4, fa4, fa3
    fmul.d fa5, fa4, fa5
.l498_13:
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
.l498_1:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
.l498_0:
    fadd.d fa5, fa1, fa3
    j .l498_1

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
    beqz a0, .l499_0
    li a0, 0
    fabs.d fa5, fs1
    fli.d fa4, inf
    feq.d a1, fa5, fa4
    fli.d fa0, nan
    bnez a1, .l499_1
    fcvt.d.w fa4, zero
    feq.d a1, fs0, fa4
    bnez a1, .l499_1
    fabs.d fa4, fs0
    fli.d fa3, inf
    flt.d a0, fa4, fa3
    beqz a0, .l499_2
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
    beq t1, a1, .l499_3
    srli t0, t1, 20
    snez t0, t0
.l499_3:
    seqz s2, a7
    add a4, a4, a2
    bnez t0, .l499_4
    lui a2, 256
    addi a2, a2, -1
.l499_5:
    srli t0, a5, 31
    slli a6, a6, 1
    or a6, a6, t0
    slli a5, a5, 1
    seqz t0, a5
    sub t0, a6, t0
    beq t0, a2, .l499_6
    sltu t0, t0, a2
    j .l499_7
.l499_6:
    snez t0, a5
.l499_7:
    addi a4, a4, -1
    bnez t0, .l499_5
.l499_4:
    fmv.x.w a2, fa4
    and a0, a0, a1
    add s2, a7, s2
    beqz a7, .l499_8
    or a3, a0, a3
    j .l499_9
.l499_8:
    srli a1, a2, 31
    slli a3, a0, 1
    or a3, a3, a1
    slli a2, a2, 1
    srli a1, a0, 19
    addi s2, s2, -1
    mv a0, a3
    beqz a1, .l499_8
.l499_9:
    bge a4, s2, .l499_10
    fadd.d fa3, fa5, fa5
    flt.d a1, fa4, fa3
    li a0, 0
    beqz a1, .l499_2
    addi a4, a4, 1
    blt a4, s2, .l499_2
    fli.d fa3, 1.0
    fsgnj.d fa3, fa3, fs1
    fsub.d fa5, fa5, fa4
    fmul.d fa0, fa3, fa5
    li a0, 1
    j .l499_1
.l499_2:
    fmv.d fa0, fs1
    j .l499_1
.l499_10:
    beq a6, a3, .l499_11
    sltu a0, a6, a3
    j .l499_12
.l499_11:
    sltu a0, a5, a2
.l499_12:
    xori a7, a0, 1
    neg a0, a7
    and a1, a0, a3
    and a0, a0, a2
    sltu t0, a5, a0
    sub a1, a6, a1
    sub a1, a1, t0
    sub a0, a5, a0
    bne s2, a4, .l499_13
    mv a5, a7
    j .l499_14
.l499_13:
    beq a6, a3, .l499_15
    sltu a5, a6, a3
    j .l499_16
.l499_15:
    sltu a5, a5, a2
.l499_16:
    li a6, 0
    xori a5, a5, 1
    sub a4, s2, a4
.l499_17:
    srli a7, a0, 31
    slli a1, a1, 1
    or a1, a1, a7
    slli a0, a0, 1
    beq a1, a3, .l499_18
    sltu a7, a1, a3
    j .l499_19
.l499_18:
    sltu a7, a0, a2
.l499_19:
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
    bnez a4, .l499_17
.l499_14:
    srli a4, a0, 31
    slli a6, a1, 1
    or a4, a6, a4
    slli t0, a0, 1
    beq a4, a3, .l499_20
    sltu a6, a3, a4
    j .l499_21
.l499_20:
    sltu a6, a2, t0
.l499_21:
    xor t0, t0, a2
    xor a4, a4, a3
    or a4, t0, a4
    seqz a4, a4
    and a4, a4, a7
    or s3, a6, a4
    beqz s3, .l499_22
    sltu a4, a2, a0
    sub a1, a3, a1
    sub a1, a1, a4
    sub a0, a2, a0
.l499_22:
    add s4, a5, s3
    call __floatundidf
    addi a0, s2, -1075
    call scalbn
    fli.d fa5, 1.0
    fsgnj.d fa5, fa5, fs1
    beqz s3, .l499_23
    fneg.d fa0, fa0
.l499_23:
    fmul.d fa0, fa5, fa0
    andi a0, s4, 7
.l499_1:
    srli s1, s1, 31
    fmvh.x.d a1, fs0
    srli a1, a1, 31
    beq s1, a1, .l499_24
    neg a0, a0
.l499_24:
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
.l499_0:
    fadd.d fa0, fs1, fs0
    j .l499_1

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
    beqz a0, .l500_0
    fabs.d fa5, fa1
    fli.d fa4, inf
    feq.d a0, fa5, fa4
    fli.d fa4, nan
    bnez a0, .l500_1
    fcvt.d.w fa3, zero
    feq.d a0, fa2, fa3
    bnez a0, .l500_1
    fabs.d fa4, fa2
    fli.d fa3, inf
    flt.d a0, fa4, fa3
    beqz a0, .l500_2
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
    beq t1, a1, .l500_3
    srli t0, t1, 20
    snez t0, t0
.l500_3:
    seqz s2, a7
    add a4, a4, a2
    bnez t0, .l500_4
    lui a2, 256
    addi a2, a2, -1
.l500_5:
    srli t0, a5, 31
    slli a6, a6, 1
    or a6, a6, t0
    slli a5, a5, 1
    seqz t0, a5
    sub t0, a6, t0
    beq t0, a2, .l500_6
    sltu t0, t0, a2
    j .l500_7
.l500_6:
    snez t0, a5
.l500_7:
    addi a4, a4, -1
    bnez t0, .l500_5
.l500_4:
    fmv.x.w a2, fa4
    and a0, a0, a1
    add s2, a7, s2
    beqz a7, .l500_8
    or a3, a0, a3
    j .l500_9
.l500_8:
    srli a1, a2, 31
    slli a3, a0, 1
    or a3, a3, a1
    slli a2, a2, 1
    srli a1, a0, 19
    addi s2, s2, -1
    mv a0, a3
    beqz a1, .l500_8
.l500_9:
    bge a4, s2, .l500_10
    fadd.d fa3, fa5, fa5
    flt.d a0, fa4, fa3
    li a2, 0
    beqz a0, .l500_11
    addi a4, a4, 1
    blt a4, s2, .l500_11
    fli.d fa3, 1.0
    fsgnj.d fa3, fa3, fa1
    fsub.d fa5, fa5, fa4
    fmul.d fa4, fa3, fa5
    li a2, 1
    j .l500_1
.l500_2:
    li a2, 0
.l500_11:
    fmv.d fa4, fa1
    j .l500_1
.l500_10:
    beq a6, a3, .l500_12
    sltu a0, a6, a3
    j .l500_13
.l500_12:
    sltu a0, a5, a2
.l500_13:
    xori a7, a0, 1
    neg a0, a7
    and a1, a0, a3
    and a0, a0, a2
    sltu t0, a5, a0
    sub a1, a6, a1
    sub a1, a1, t0
    sub a0, a5, a0
    bne s2, a4, .l500_14
    mv a5, a7
    j .l500_15
.l500_14:
    beq a6, a3, .l500_16
    sltu a5, a6, a3
    j .l500_17
.l500_16:
    sltu a5, a5, a2
.l500_17:
    li a6, 0
    xori a5, a5, 1
    sub a4, s2, a4
.l500_18:
    srli a7, a0, 31
    slli a1, a1, 1
    or a1, a1, a7
    slli a0, a0, 1
    beq a1, a3, .l500_19
    sltu a7, a1, a3
    j .l500_20
.l500_19:
    sltu a7, a0, a2
.l500_20:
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
    bnez a4, .l500_18
.l500_15:
    srli a4, a0, 31
    slli a6, a1, 1
    or a4, a6, a4
    slli t0, a0, 1
    beq a4, a3, .l500_21
    sltu a6, a3, a4
    j .l500_22
.l500_21:
    sltu a6, a2, t0
.l500_22:
    xor t0, t0, a2
    xor a4, a4, a3
    or a4, t0, a4
    seqz a4, a4
    and a4, a4, a7
    or s3, a6, a4
    fsd fa2, 16(sp)
    fsd fa1, 8(sp)
    beqz s3, .l500_23
    sltu a4, a2, a0
    sub a1, a3, a1
    sub a1, a1, a4
    sub a0, a2, a0
.l500_23:
    add s4, a5, s3
    call __floatundidf
    addi a2, s2, -1075
    call scalbn
    fmvp.d.x fa5, a0, a1
    fli.d fa4, 1.0
    fld fa3, 8(sp)
    fsgnj.d fa4, fa4, fa3
    beqz s3, .l500_24
    fneg.d fa5, fa5
.l500_24:
    fld fa2, 16(sp)
    fmul.d fa4, fa4, fa5
    andi a2, s4, 7
.l500_1:
    srli s1, s1, 31
    fmvh.x.d a0, fa2
    srli a0, a0, 31
    beq s1, a0, .l500_25
    neg a2, a2
.l500_25:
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
.l500_0:
    fadd.d fa4, fa1, fa2
    j .l500_1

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
    beqz a1, .l505_0
.l505_1:
    ret
.l505_0:
    fabs.d fa5, fa0
    fli.d fa4, inf
    flt.d a1, fa5, fa4
    beqz a1, .l505_1
    fli.d fa4, min
    flt.d a1, fa5, fa4
    bnez a1, .l505_2
    li a1, -1022
    j .l505_3
.l505_2:
    lui a1, %hi(.l505_4)
    fld fa5, %lo(.l505_4)(a1)
    fmul.d fa0, fa0, fa5
    li a1, -1076
.l505_3:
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
.l505_4:
    .quad 0x4350000000000000
    .balign 4

frexp.ilp32:
    fmvp.d.x fa5, a0, a1
    fcvt.d.w fa4, zero
    feq.d a0, fa5, fa4
    sw zero, 0(a2)
    bnez a0, .l506_0
    fabs.d fa4, fa5
    fli.d fa3, inf
    flt.d a0, fa4, fa3
    beqz a0, .l506_0
    fli.d fa3, min
    flt.d a0, fa4, fa3
    bnez a0, .l506_1
    li a0, -1022
    j .l506_2
.l506_1:
    lui a0, %hi(.l506_3)
    fld fa4, %lo(.l506_3)(a0)
    fmul.d fa5, fa5, fa4
    li a0, -1076
.l506_2:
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
.l506_0:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
    .section .rodata
    .balign 8
.l506_3:
    .quad 0x4350000000000000
    .balign 4

frexpf:
    fmv.w.x fa5, zero
    feq.s a1, fa0, fa5
    sw zero, 0(a0)
    beqz a1, .l507_0
.l507_1:
    ret
.l507_0:
    fcvt.d.s fa5, fa0
    fabs.d fa4, fa5
    fli.d fa3, inf
    flt.d a1, fa4, fa3
    beqz a1, .l507_1
    fli.d fa3, min
    flt.d a1, fa4, fa3
    bnez a1, .l507_2
    li a1, -1022
    j .l507_3
.l507_2:
    lui a1, %hi(.l507_4)
    fld fa4, %lo(.l507_4)(a1)
    fmul.d fa5, fa5, fa4
    li a1, -1076
.l507_3:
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
.l507_4:
    .quad 0x4350000000000000
    .balign 4

frexpf.ilp32:
    fmv.w.x fa4, a0
    fmv.w.x fa5, zero
    feq.s a0, fa4, fa5
    sw zero, 0(a1)
    bnez a0, .l508_0
    fcvt.d.s fa5, fa4
    fabs.d fa3, fa5
    fli.d fa2, inf
    flt.d a0, fa3, fa2
    beqz a0, .l508_0
    fli.d fa4, min
    flt.d a0, fa3, fa4
    bnez a0, .l508_1
    li a0, -1022
    j .l508_2
.l508_1:
    lui a0, %hi(.l508_3)
    fld fa4, %lo(.l508_3)(a0)
    fmul.d fa5, fa5, fa4
    li a0, -1076
.l508_2:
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
.l508_0:
    fmv.x.w a0, fa4
    ret
    .section .rodata
    .balign 8
.l508_3:
    .quad 0x4350000000000000
    .balign 4

ilogb:
    fcvt.d.w fa5, zero
    feq.d a1, fa0, fa5
    lui a0, 524288
    beqz a1, .l509_0
    addi a0, a0, 1
    ret
.l509_0:
    fabs.d fa5, fa0
    fli.d fa4, inf
    flt.d a1, fa5, fa4
    beqz a1, .l509_1
    fli.d fa4, min
    flt.d a0, fa5, fa4
    beqz a0, .l509_2
    lui a1, %hi(.l509_3)
    fld fa5, %lo(.l509_3)(a1)
    fmul.d fa0, fa0, fa5
.l509_2:
    fmvh.x.d a1, fa0
    slli a1, a1, 1
    srli a1, a1, 21
    li a2, -1077
    bnez a0, .l509_4
    li a2, -1023
.l509_4:
    add a0, a2, a1
    ret
.l509_1:
    addi a0, a0, -1
    ret
    .section .rodata
    .balign 8
.l509_3:
    .quad 0x4350000000000000
    .balign 4

ilogb.ilp32:
    fmvp.d.x fa5, a0, a1
    fcvt.d.w fa4, zero
    feq.d a1, fa5, fa4
    lui a0, 524288
    beqz a1, .l510_0
    addi a0, a0, 1
    ret
.l510_0:
    fabs.d fa4, fa5
    fli.d fa3, inf
    flt.d a1, fa4, fa3
    beqz a1, .l510_1
    fli.d fa3, min
    flt.d a0, fa4, fa3
    beqz a0, .l510_2
    lui a1, %hi(.l510_3)
    fld fa4, %lo(.l510_3)(a1)
    fmul.d fa5, fa5, fa4
.l510_2:
    fmvh.x.d a1, fa5
    slli a1, a1, 1
    srli a1, a1, 21
    li a2, -1077
    bnez a0, .l510_4
    li a2, -1023
.l510_4:
    add a0, a2, a1
    ret
.l510_1:
    addi a0, a0, -1
    ret
    .section .rodata
    .balign 8
.l510_3:
    .quad 0x4350000000000000
    .balign 4

ilogbf:
    fmv.w.x fa5, zero
    feq.s a1, fa0, fa5
    lui a0, 524288
    beqz a1, .l511_0
    addi a0, a0, 1
    ret
.l511_0:
    fcvt.d.s fa5, fa0
    fabs.d fa4, fa5
    fli.d fa3, inf
    flt.d a1, fa4, fa3
    beqz a1, .l511_1
    fli.d fa3, min
    flt.d a0, fa4, fa3
    beqz a0, .l511_2
    lui a1, %hi(.l511_3)
    fld fa4, %lo(.l511_3)(a1)
    fmul.d fa5, fa5, fa4
.l511_2:
    fmvh.x.d a1, fa5
    slli a1, a1, 1
    srli a1, a1, 21
    li a2, -1077
    bnez a0, .l511_4
    li a2, -1023
.l511_4:
    add a0, a1, a2
    ret
.l511_1:
    addi a0, a0, -1
    ret
    .section .rodata
    .balign 8
.l511_3:
    .quad 0x4350000000000000
    .balign 4

ilogbf.ilp32:
    fmv.w.x fa5, a0
    fmv.w.x fa4, zero
    feq.s a1, fa5, fa4
    lui a0, 524288
    beqz a1, .l512_0
    addi a0, a0, 1
    ret
.l512_0:
    fcvt.d.s fa5, fa5
    fabs.d fa4, fa5
    fli.d fa3, inf
    flt.d a1, fa4, fa3
    beqz a1, .l512_1
    fli.d fa3, min
    flt.d a0, fa4, fa3
    beqz a0, .l512_2
    lui a1, %hi(.l512_3)
    fld fa4, %lo(.l512_3)(a1)
    fmul.d fa5, fa5, fa4
.l512_2:
    fmvh.x.d a1, fa5
    slli a1, a1, 1
    srli a1, a1, 21
    li a2, -1077
    bnez a0, .l512_4
    li a2, -1023
.l512_4:
    add a0, a1, a2
    ret
.l512_1:
    addi a0, a0, -1
    ret
    .section .rodata
    .balign 8
.l512_3:
    .quad 0x4350000000000000
    .balign 4

logb:
    fcvt.d.w fa5, zero
    feq.d a0, fa0, fa5
    fli.d fa4, inf
    beqz a0, .l513_0
    fneg.d fa0, fa4
    ret
.l513_0:
    fabs.d fa5, fa0
    flt.d a0, fa5, fa4
    beqz a0, .l513_1
    fli.d fa4, min
    flt.d a0, fa5, fa4
    beqz a0, .l513_2
    lui a1, %hi(.l513_3)
    fld fa5, %lo(.l513_3)(a1)
    fmul.d fa0, fa0, fa5
.l513_2:
    fmvh.x.d a1, fa0
    slli a1, a1, 1
    srli a1, a1, 21
    li a2, -1077
    bnez a0, .l513_4
    li a2, -1023
.l513_4:
    add a1, a1, a2
    fcvt.d.w fa0, a1
    ret
.l513_1:
    fmul.d fa0, fa0, fa0
    ret
    .section .rodata
    .balign 8
.l513_3:
    .quad 0x4350000000000000
    .balign 4

logb.ilp32:
    fmvp.d.x fa5, a0, a1
    fcvt.d.w fa4, zero
    feq.d a0, fa5, fa4
    fli.d fa3, inf
    beqz a0, .l514_0
    fneg.d fa5, fa3
    j .l514_1
.l514_0:
    fabs.d fa4, fa5
    flt.d a0, fa4, fa3
    beqz a0, .l514_2
    fli.d fa3, min
    flt.d a0, fa4, fa3
    beqz a0, .l514_3
    lui a1, %hi(.l514_4)
    fld fa4, %lo(.l514_4)(a1)
    fmul.d fa5, fa5, fa4
.l514_3:
    fmvh.x.d a1, fa5
    slli a1, a1, 1
    srli a1, a1, 21
    li a2, -1077
    bnez a0, .l514_5
    li a2, -1023
.l514_5:
    add a1, a1, a2
    fcvt.d.w fa5, a1
    j .l514_1
.l514_2:
    fmul.d fa5, fa5, fa5
.l514_1:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
    .section .rodata
    .balign 8
.l514_4:
    .quad 0x4350000000000000
    .balign 4

logbf:
    fmv.w.x fa5, zero
    feq.s a0, fa0, fa5
    fli.d fa4, inf
    beqz a0, .l515_0
    fneg.d fa5, fa4
    j .l515_1
.l515_0:
    fcvt.d.s fa5, fa0
    fabs.d fa3, fa5
    flt.d a0, fa3, fa4
    beqz a0, .l515_2
    fli.d fa4, min
    flt.d a0, fa3, fa4
    beqz a0, .l515_3
    lui a1, %hi(.l515_4)
    fld fa4, %lo(.l515_4)(a1)
    fmul.d fa5, fa5, fa4
.l515_3:
    fmvh.x.d a1, fa5
    slli a1, a1, 1
    srli a1, a1, 21
    li a2, -1077
    bnez a0, .l515_5
    li a2, -1023
.l515_5:
    add a1, a1, a2
    fcvt.d.w fa5, a1
    j .l515_1
.l515_2:
    fmul.d fa5, fa5, fa5
.l515_1:
    fcvt.s.d fa0, fa5
    ret
    .section .rodata
    .balign 8
.l515_4:
    .quad 0x4350000000000000
    .balign 4

logbf.ilp32:
    fmv.w.x fa5, a0
    fmv.w.x fa4, zero
    feq.s a0, fa5, fa4
    fli.d fa4, inf
    beqz a0, .l516_0
    fneg.d fa5, fa4
    j .l516_1
.l516_0:
    fcvt.d.s fa5, fa5
    fabs.d fa3, fa5
    flt.d a0, fa3, fa4
    beqz a0, .l516_2
    fli.d fa4, min
    flt.d a0, fa3, fa4
    beqz a0, .l516_3
    lui a1, %hi(.l516_4)
    fld fa4, %lo(.l516_4)(a1)
    fmul.d fa5, fa5, fa4
.l516_3:
    fmvh.x.d a1, fa5
    slli a1, a1, 1
    srli a1, a1, 21
    li a2, -1077
    bnez a0, .l516_5
    li a2, -1023
.l516_5:
    add a1, a1, a2
    fcvt.d.w fa5, a1
    j .l516_1
.l516_2:
    fmul.d fa5, fa5, fa5
.l516_1:
    fcvt.s.d fa5, fa5
    fmv.x.w a0, fa5
    ret
    .section .rodata
    .balign 8
.l516_4:
    .quad 0x4350000000000000
    .balign 4

modf:
    lui a1, %hi(.l517_0)
    fld fa4, %lo(.l517_0)(a1)
    fabs.d fa5, fa0
    flt.d a1, fa5, fa4
    bnez a1, .l517_1
    fmv.d fa4, fa0
    j .l517_2
.l517_1:
    fround.d fa4, fa0, rtz
.l517_2:
    feq.d a1, fa0, fa0
    fsd fa4, 0(a0)
    beqz a1, .l517_3
    fli.d fa3, inf
    feq.d a0, fa5, fa3
    beqz a0, .l517_4
    fcvt.d.w fa5, zero
    fsgnj.d fa0, fa5, fa0
    ret
.l517_4:
    fsub.d fa5, fa0, fa4
    fsgnj.d fa0, fa5, fa0
.l517_3:
    ret
    .section .rodata
    .balign 8
.l517_0:
    .quad 0x4330000000000000
    .balign 4

modf.ilp32:
    lui a3, %hi(.l518_0)
    fld fa3, %lo(.l518_0)(a3)
    fmvp.d.x fa5, a0, a1
    fabs.d fa4, fa5
    flt.d a0, fa4, fa3
    bnez a0, .l518_1
    fmv.d fa3, fa5
    j .l518_2
.l518_1:
    fround.d fa3, fa5, rtz
.l518_2:
    feq.d a0, fa5, fa5
    fsd fa3, 0(a2)
    beqz a0, .l518_3
    fli.d fa2, inf
    feq.d a0, fa4, fa2
    beqz a0, .l518_4
    fcvt.d.w fa4, zero
    j .l518_5
.l518_4:
    fsub.d fa4, fa5, fa3
.l518_5:
    fsgnj.d fa5, fa4, fa5
.l518_3:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
    .section .rodata
    .balign 8
.l518_0:
    .quad 0x4330000000000000
    .balign 4

modff:
    lui a1, %hi(.l519_0)
    fld fa4, %lo(.l519_0)(a1)
    fcvt.d.s fa5, fa0
    fabs.d fa3, fa5
    flt.d a1, fa3, fa4
    bnez a1, .l519_1
    fmv.d fa4, fa5
    j .l519_2
.l519_1:
    fround.d fa4, fa5, rtz
.l519_2:
    feq.s a1, fa0, fa0
    beqz a1, .l519_3
    fli.d fa2, inf
    feq.d a1, fa3, fa2
    beqz a1, .l519_4
    fcvt.d.w fa3, zero
    j .l519_5
.l519_4:
    fsub.d fa3, fa5, fa4
.l519_5:
    fsgnj.d fa5, fa3, fa5
.l519_3:
    fcvt.s.d fa0, fa5
    fcvt.s.d fa5, fa4
    fsw fa5, 0(a0)
    ret
    .section .rodata
    .balign 8
.l519_0:
    .quad 0x4330000000000000
    .balign 4

modff.ilp32:
    lui a2, %hi(.l520_0)
    fld fa4, %lo(.l520_0)(a2)
    fmv.w.x fa2, a0
    fcvt.d.s fa5, fa2
    fabs.d fa3, fa5
    flt.d a0, fa3, fa4
    bnez a0, .l520_1
    fmv.d fa4, fa5
    j .l520_2
.l520_1:
    fround.d fa4, fa5, rtz
.l520_2:
    feq.s a0, fa2, fa2
    beqz a0, .l520_3
    fli.d fa2, inf
    feq.d a0, fa3, fa2
    beqz a0, .l520_4
    fcvt.d.w fa3, zero
    j .l520_5
.l520_4:
    fsub.d fa3, fa5, fa4
.l520_5:
    fsgnj.d fa5, fa3, fa5
.l520_3:
    fcvt.s.d fa5, fa5
    fcvt.s.d fa4, fa4
    fmv.x.w a0, fa5
    fsw fa4, 0(a1)
    ret
    .section .rodata
    .balign 8
.l520_0:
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
    beqz a0, .l525_0
    flt.d a0, fa1, fa5
    beqz a0, .l525_1
    fsub.d fa0, fa5, fa1
.l525_1:
    ret
.l525_0:
    fadd.d fa0, fa5, fa1
    ret

fdim.ilp32:
    fmvp.d.x fa4, a0, a1
    fmvp.d.x fa3, a2, a3
    feq.d a0, fa3, fa3
    feq.d a1, fa4, fa4
    and a0, a1, a0
    fcvt.d.w fa5, zero
    beqz a0, .l526_0
    flt.d a0, fa3, fa4
    beqz a0, .l526_1
    fsub.d fa5, fa4, fa3
    j .l526_1
.l526_0:
    fadd.d fa5, fa4, fa3
.l526_1:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret

fdimf:
    feq.s a0, fa1, fa1
    feq.s a1, fa0, fa0
    and a0, a1, a0
    beqz a0, .l527_0
    flt.s a0, fa1, fa0
    bnez a0, .l527_1
    fmv.w.x fa0, zero
    ret
.l527_0:
    fadd.s fa0, fa0, fa1
    ret
.l527_1:
    fsub.s fa0, fa0, fa1
    ret

fdimf.ilp32:
    fmv.w.x fa5, a0
    fmv.w.x fa4, a1
    feq.s a0, fa4, fa4
    feq.s a1, fa5, fa5
    and a0, a1, a0
    beqz a0, .l528_0
    flt.s a0, fa4, fa5
    bnez a0, .l528_1
    fmv.w.x fa5, zero
    j .l528_2
.l528_0:
    fadd.s fa5, fa5, fa4
    j .l528_2
.l528_1:
    fsub.s fa5, fa5, fa4
.l528_2:
    fmv.x.w a0, fa5
    ret

nextafter:
    feq.d a0, fa1, fa1
    feq.d a1, fa0, fa0
    and a0, a1, a0
    beqz a0, .l529_0
    feq.d a0, fa0, fa1
    beqz a0, .l529_1
.l529_2:
    fmv.d fa0, fa1
    ret
.l529_1:
    fcvt.d.w fa5, zero
    feq.d a0, fa0, fa5
    beqz a0, .l529_3
    lui a0, %hi(.l529_4)
    fld fa5, %lo(.l529_4)(a0)
    fsgnj.d fa0, fa5, fa1
    ret
.l529_3:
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
    j .l529_2
.l529_0:
    fadd.d fa1, fa0, fa1
    j .l529_2
    .section .rodata
    .balign 8
.l529_4:
    .quad 0x0000000000000001
    .balign 4

nextafter.ilp32:
    fmvp.d.x fa4, a0, a1
    fmvp.d.x fa5, a2, a3
    feq.d a0, fa5, fa5
    feq.d a1, fa4, fa4
    and a0, a1, a0
    beqz a0, .l530_0
    feq.d a0, fa4, fa5
    bnez a0, .l530_1
    fcvt.d.w fa3, zero
    feq.d a0, fa4, fa3
    beqz a0, .l530_2
    lui a0, %hi(.l530_3)
    fld fa4, %lo(.l530_3)(a0)
    fsgnj.d fa5, fa4, fa5
    j .l530_1
.l530_2:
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
.l530_1:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
.l530_0:
    fadd.d fa5, fa4, fa5
    j .l530_1
    .section .rodata
    .balign 8
.l530_3:
    .quad 0x0000000000000001
    .balign 4

nextafterf:
    feq.s a0, fa1, fa1
    feq.s a1, fa0, fa0
    and a0, a1, a0
    beqz a0, .l531_0
    feq.s a0, fa0, fa1
    beqz a0, .l531_1
.l531_2:
    fmv.s fa0, fa1
    ret
.l531_1:
    fmv.w.x fa5, zero
    feq.s a0, fa0, fa5
    beqz a0, .l531_3
    li a0, 1
    fmv.w.x fa5, a0
    fsgnj.s fa0, fa5, fa1
    ret
.l531_3:
    fmv.x.w a0, fa0
    flt.s a1, fa0, fa1
    flt.s a2, fa5, fa0
    xor a1, a2, a1
    neg a1, a1
    ori a1, a1, 1
    add a0, a1, a0
    fmv.w.x fa1, a0
    j .l531_2
.l531_0:
    fadd.s fa1, fa0, fa1
    j .l531_2

nextafterf.ilp32:
    fmv.w.x fa4, a0
    fmv.w.x fa5, a1
    feq.s a0, fa5, fa5
    feq.s a1, fa4, fa4
    and a0, a1, a0
    beqz a0, .l532_0
    feq.s a0, fa4, fa5
    beqz a0, .l532_1
.l532_2:
    fmv.x.w a0, fa5
    ret
.l532_1:
    fmv.w.x fa3, zero
    feq.s a0, fa4, fa3
    beqz a0, .l532_3
    fmv.x.w a0, fa5
    lui a1, 524288
    and a0, a0, a1
    addi a0, a0, 1
    ret
.l532_3:
    fmv.x.w a0, fa4
    flt.s a1, fa4, fa5
    flt.s a2, fa3, fa4
    xor a1, a2, a1
    neg a1, a1
    ori a1, a1, 1
    add a0, a1, a0
    fmv.w.x fa5, a0
    j .l532_2
.l532_0:
    fadd.s fa5, fa4, fa5
    j .l532_2

round:
    lui a0, %hi(.l533_0)
    fld fa5, %lo(.l533_0)(a0)
    fabs.d fa4, fa0
    flt.d a0, fa4, fa5
    beqz a0, .l533_1
    fround.d fa5, fa0, rtz
    fsub.d fa4, fa0, fa5
    fabs.d fa4, fa4
    fli.d fa3, 0.5
    fle.d a0, fa3, fa4
    fcvt.d.w fa4, zero
    beqz a0, .l533_2
    fli.d fa4, 1.0
    fsgnj.d fa4, fa4, fa0
    j .l533_3
.l533_2:
    fneg.d fa4, fa4
.l533_3:
    fadd.d fa5, fa5, fa4
    fsgnj.d fa0, fa5, fa0
.l533_1:
    ret
    .section .rodata
    .balign 8
.l533_0:
    .quad 0x4330000000000000
    .balign 4

round.ilp32:
    lui a2, %hi(.l534_0)
    fld fa4, %lo(.l534_0)(a2)
    fmvp.d.x fa5, a0, a1
    fabs.d fa3, fa5
    flt.d a0, fa3, fa4
    beqz a0, .l534_1
    fround.d fa4, fa5, rtz
    fsub.d fa3, fa5, fa4
    fabs.d fa3, fa3
    fli.d fa2, 0.5
    fle.d a0, fa2, fa3
    fcvt.d.w fa3, zero
    beqz a0, .l534_2
    fli.d fa3, 1.0
    fsgnj.d fa3, fa3, fa5
    j .l534_3
.l534_2:
    fneg.d fa3, fa3
.l534_3:
    fadd.d fa4, fa4, fa3
    fsgnj.d fa5, fa4, fa5
.l534_1:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
    .section .rodata
    .balign 8
.l534_0:
    .quad 0x4330000000000000
    .balign 4

roundf:
    lui a0, %hi(.l535_0)
    fld fa4, %lo(.l535_0)(a0)
    fcvt.d.s fa5, fa0
    fabs.d fa3, fa5
    flt.d a0, fa3, fa4
    beqz a0, .l535_1
    fround.d fa4, fa5, rtz
    fsub.d fa3, fa5, fa4
    fabs.d fa3, fa3
    fli.d fa2, 0.5
    fle.d a0, fa2, fa3
    fcvt.d.w fa3, zero
    beqz a0, .l535_2
    fli.d fa3, 1.0
    fsgnj.d fa3, fa3, fa5
    j .l535_3
.l535_2:
    fneg.d fa3, fa3
.l535_3:
    fadd.d fa4, fa4, fa3
    fcvt.s.d fa4, fa4
    fcvt.s.d fa5, fa5
    fsgnj.s fa0, fa4, fa5
.l535_1:
    ret
    .section .rodata
    .balign 8
.l535_0:
    .quad 0x4330000000000000
    .balign 4

roundf.ilp32:
    lui a1, %hi(.l536_0)
    fld fa3, %lo(.l536_0)(a1)
    fmv.w.x fa4, a0
    fcvt.d.s fa5, fa4
    fabs.d fa2, fa5
    flt.d a0, fa2, fa3
    beqz a0, .l536_1
    fround.d fa4, fa5, rtz
    fsub.d fa3, fa5, fa4
    fabs.d fa3, fa3
    fli.d fa2, 0.5
    fle.d a0, fa2, fa3
    fcvt.d.w fa3, zero
    beqz a0, .l536_2
    fli.d fa3, 1.0
    fsgnj.d fa3, fa3, fa5
    j .l536_3
.l536_2:
    fneg.d fa3, fa3
.l536_3:
    fadd.d fa4, fa4, fa3
    fcvt.s.d fa4, fa4
    fcvt.s.d fa5, fa5
    fsgnj.s fa4, fa4, fa5
.l536_1:
    fmv.x.w a0, fa4
    ret
    .section .rodata
    .balign 8
.l536_0:
    .quad 0x4330000000000000
    .balign 4

roundeven:
    lui a0, %hi(.l537_0)
    fld fa5, %lo(.l537_0)(a0)
    fabs.d fa4, fa0
    flt.d a0, fa4, fa5
    beqz a0, .l537_1
    fround.d fa5, fa0, rtz
    fsub.d fa4, fa0, fa5
    fabs.d fa3, fa4
    fli.d fa4, 0.5
    flt.d a0, fa4, fa3
    bnez a0, .l537_2
    feq.d a0, fa3, fa4
    beqz a0, .l537_3
    fmul.d fa4, fa5, fa4
    fround.d fa3, fa4, rtz
    feq.d a0, fa3, fa4
    bnez a0, .l537_3
.l537_2:
    fli.d fa4, 1.0
    fsgnj.d fa4, fa4, fa0
    fadd.d fa5, fa5, fa4
.l537_3:
    fsgnj.d fa0, fa5, fa0
.l537_1:
    ret
    .section .rodata
    .balign 8
.l537_0:
    .quad 0x4330000000000000
    .balign 4

roundeven.ilp32:
    lui a2, %hi(.l538_0)
    fld fa4, %lo(.l538_0)(a2)
    fmvp.d.x fa5, a0, a1
    fabs.d fa3, fa5
    flt.d a0, fa3, fa4
    beqz a0, .l538_1
    fround.d fa4, fa5, rtz
    fsub.d fa3, fa5, fa4
    fabs.d fa2, fa3
    fli.d fa3, 0.5
    flt.d a0, fa3, fa2
    bnez a0, .l538_2
    feq.d a0, fa2, fa3
    beqz a0, .l538_3
    fmul.d fa3, fa4, fa3
    fround.d fa2, fa3, rtz
    feq.d a0, fa2, fa3
    bnez a0, .l538_3
.l538_2:
    fli.d fa3, 1.0
    fsgnj.d fa3, fa3, fa5
    fadd.d fa4, fa4, fa3
.l538_3:
    fsgnj.d fa5, fa4, fa5
.l538_1:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
    .section .rodata
    .balign 8
.l538_0:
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
    lui a0, %hi(.l552_0)
    fld fa5, %lo(.l552_0)(a0)
    fabs.d fa4, fa0
    flt.d a0, fa4, fa5
    beqz a0, .l552_1
    fround.d fa5, fa0, rtz
    fsub.d fa4, fa0, fa5
    fabs.d fa4, fa4
    fli.d fa3, 0.5
    fle.d a0, fa3, fa4
    fcvt.d.w fa4, zero
    beqz a0, .l552_2
    fli.d fa4, 1.0
    fsgnj.d fa4, fa4, fa0
    j .l552_3
.l552_2:
    fneg.d fa4, fa4
.l552_3:
    fadd.d fa5, fa5, fa4
    fsgnj.d fa0, fa5, fa0
.l552_1:
    fcvt.w.d a0, fa0, rtz
    ret
    .section .rodata
    .balign 8
.l552_0:
    .quad 0x4330000000000000
    .balign 4

lround.ilp32:
    lui a2, %hi(.l553_0)
    fld fa4, %lo(.l553_0)(a2)
    fmvp.d.x fa5, a0, a1
    fabs.d fa3, fa5
    flt.d a0, fa3, fa4
    beqz a0, .l553_1
    fround.d fa4, fa5, rtz
    fsub.d fa3, fa5, fa4
    fabs.d fa3, fa3
    fli.d fa2, 0.5
    fle.d a0, fa2, fa3
    fcvt.d.w fa3, zero
    beqz a0, .l553_2
    fli.d fa3, 1.0
    fsgnj.d fa3, fa3, fa5
    j .l553_3
.l553_2:
    fneg.d fa3, fa3
.l553_3:
    fadd.d fa4, fa4, fa3
    fsgnj.d fa5, fa4, fa5
.l553_1:
    fcvt.w.d a0, fa5, rtz
    ret
    .section .rodata
    .balign 8
.l553_0:
    .quad 0x4330000000000000
    .balign 4

lroundf:
    lui a0, %hi(.l554_0)
    fld fa4, %lo(.l554_0)(a0)
    fcvt.d.s fa5, fa0
    fabs.d fa3, fa5
    flt.d a0, fa3, fa4
    beqz a0, .l554_1
    fround.d fa4, fa5, rtz
    fsub.d fa3, fa5, fa4
    fabs.d fa3, fa3
    fli.d fa2, 0.5
    fle.d a0, fa2, fa3
    fcvt.d.w fa3, zero
    beqz a0, .l554_2
    fli.d fa3, 1.0
    fsgnj.d fa3, fa3, fa5
    j .l554_3
.l554_2:
    fneg.d fa3, fa3
.l554_3:
    fadd.d fa4, fa4, fa3
    fsgnj.d fa5, fa4, fa5
.l554_1:
    fcvt.w.d a0, fa5, rtz
    ret
    .section .rodata
    .balign 8
.l554_0:
    .quad 0x4330000000000000
    .balign 4

lroundf.ilp32:
    lui a1, %hi(.l555_0)
    fld fa4, %lo(.l555_0)(a1)
    fmv.w.x fa5, a0
    fcvt.d.s fa5, fa5
    fabs.d fa3, fa5
    flt.d a0, fa3, fa4
    beqz a0, .l555_1
    fround.d fa4, fa5, rtz
    fsub.d fa3, fa5, fa4
    fabs.d fa3, fa3
    fli.d fa2, 0.5
    fle.d a0, fa2, fa3
    fcvt.d.w fa3, zero
    beqz a0, .l555_2
    fli.d fa3, 1.0
    fsgnj.d fa3, fa3, fa5
    j .l555_3
.l555_2:
    fneg.d fa3, fa3
.l555_3:
    fadd.d fa4, fa4, fa3
    fsgnj.d fa5, fa4, fa5
.l555_1:
    fcvt.w.d a0, fa5, rtz
    ret
    .section .rodata
    .balign 8
.l555_0:
    .quad 0x4330000000000000
    .balign 4

llround:
    lui a0, %hi(.l556_0)
    fld fa5, %lo(.l556_0)(a0)
    fabs.d fa4, fa0
    flt.d a0, fa4, fa5
    beqz a0, .l556_1
    fround.d fa5, fa0, rtz
    fsub.d fa4, fa0, fa5
    fabs.d fa4, fa4
    fli.d fa3, 0.5
    fle.d a0, fa3, fa4
    fcvt.d.w fa4, zero
    beqz a0, .l556_2
    fli.d fa4, 1.0
    fsgnj.d fa4, fa4, fa0
    j .l556_3
.l556_2:
    fneg.d fa4, fa4
.l556_3:
    fadd.d fa5, fa5, fa4
    fsgnj.d fa0, fa5, fa0
.l556_1:
    addi sp, sp, -16
    sw ra, 12(sp)
    call __fixdfdi
    lw ra, 12(sp)
    addi sp, sp, 16
    ret
    .section .rodata
    .balign 8
.l556_0:
    .quad 0x4330000000000000
    .balign 4

llround.ilp32:
    lui a2, %hi(.l557_0)
    fld fa4, %lo(.l557_0)(a2)
    fmvp.d.x fa5, a0, a1
    fabs.d fa3, fa5
    flt.d a0, fa3, fa4
    beqz a0, .l557_1
    fround.d fa4, fa5, rtz
    fsub.d fa3, fa5, fa4
    fabs.d fa3, fa3
    fli.d fa2, 0.5
    fle.d a0, fa2, fa3
    fcvt.d.w fa3, zero
    beqz a0, .l557_2
    fli.d fa3, 1.0
    fsgnj.d fa3, fa3, fa5
    j .l557_3
.l557_2:
    fneg.d fa3, fa3
.l557_3:
    fadd.d fa4, fa4, fa3
    fsgnj.d fa5, fa4, fa5
.l557_1:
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
.l557_0:
    .quad 0x4330000000000000
    .balign 4

llroundf:
    lui a0, %hi(.l558_0)
    fld fa5, %lo(.l558_0)(a0)
    fcvt.d.s fa0, fa0
    fabs.d fa4, fa0
    flt.d a0, fa4, fa5
    beqz a0, .l558_1
    fround.d fa5, fa0, rtz
    fsub.d fa4, fa0, fa5
    fabs.d fa4, fa4
    fli.d fa3, 0.5
    fle.d a0, fa3, fa4
    fcvt.d.w fa4, zero
    beqz a0, .l558_2
    fli.d fa4, 1.0
    fsgnj.d fa4, fa4, fa0
    j .l558_3
.l558_2:
    fneg.d fa4, fa4
.l558_3:
    fadd.d fa5, fa5, fa4
    fsgnj.d fa0, fa5, fa0
.l558_1:
    addi sp, sp, -16
    sw ra, 12(sp)
    call __fixdfdi
    lw ra, 12(sp)
    addi sp, sp, 16
    ret
    .section .rodata
    .balign 8
.l558_0:
    .quad 0x4330000000000000
    .balign 4

llroundf.ilp32:
    lui a1, %hi(.l559_0)
    fld fa4, %lo(.l559_0)(a1)
    fmv.w.x fa5, a0
    fcvt.d.s fa5, fa5
    fabs.d fa3, fa5
    flt.d a0, fa3, fa4
    beqz a0, .l559_1
    fround.d fa4, fa5, rtz
    fsub.d fa3, fa5, fa4
    fabs.d fa3, fa3
    fli.d fa2, 0.5
    fle.d a0, fa2, fa3
    fcvt.d.w fa3, zero
    beqz a0, .l559_2
    fli.d fa3, 1.0
    fsgnj.d fa3, fa3, fa5
    j .l559_3
.l559_2:
    fneg.d fa3, fa3
.l559_3:
    fadd.d fa4, fa4, fa3
    fsgnj.d fa5, fa4, fa5
.l559_1:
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
.l559_0:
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
    beqz a2, .l567_0
    fmv.d fa0, fa5
.l567_0:
    li a2, 2
    bltu a1, a2, .l567_1
    li a2, 3
.l567_2:
    mv a3, a1
    fmul.d fa5, fa5, fa5
    andi a1, a1, 2
    fli.d fa4, 1.0
    beqz a1, .l567_3
    fmv.d fa4, fa5
.l567_3:
    srli a1, a3, 1
    fmul.d fa0, fa0, fa4
    bltu a2, a3, .l567_2
.l567_1:
    bgez a0, .l567_4
    fli.d fa5, 1.0
    fdiv.d fa0, fa5, fa0
.l567_4:
    ret

__powidf2.ilp32:
    fmvp.d.x fa4, a0, a1
    srai a0, a2, 31
    xor a1, a2, a0
    sub a0, a1, a0
    andi a1, a0, 1
    fli.d fa5, 1.0
    beqz a1, .l568_0
    fmv.d fa5, fa4
.l568_0:
    li a1, 2
    bltu a0, a1, .l568_1
    li a1, 3
.l568_2:
    mv a3, a0
    fmul.d fa4, fa4, fa4
    andi a0, a0, 2
    fli.d fa3, 1.0
    beqz a0, .l568_3
    fmv.d fa3, fa4
.l568_3:
    srli a0, a3, 1
    fmul.d fa5, fa5, fa3
    bltu a1, a3, .l568_2
.l568_1:
    bgez a2, .l568_4
    fli.d fa4, 1.0
    fdiv.d fa5, fa4, fa5
.l568_4:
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
    beqz a2, .l569_0
    fmv.s fa0, fa5
.l569_0:
    li a2, 2
    bltu a1, a2, .l569_1
    li a2, 3
.l569_2:
    mv a3, a1
    fmul.s fa5, fa5, fa5
    andi a1, a1, 2
    fli.s fa4, 1.0
    beqz a1, .l569_3
    fmv.s fa4, fa5
.l569_3:
    srli a1, a3, 1
    fmul.s fa0, fa0, fa4
    bltu a2, a3, .l569_2
.l569_1:
    bgez a0, .l569_4
    fli.s fa5, 1.0
    fdiv.s fa0, fa5, fa0
.l569_4:
    ret

__powisf2.ilp32:
    fmv.w.x fa4, a0
    srai a0, a1, 31
    xor a2, a1, a0
    sub a0, a2, a0
    andi a2, a0, 1
    fli.s fa5, 1.0
    beqz a2, .l570_0
    fmv.s fa5, fa4
.l570_0:
    li a2, 2
    bltu a0, a2, .l570_1
    li a2, 3
.l570_2:
    mv a3, a0
    fmul.s fa4, fa4, fa4
    andi a0, a0, 2
    fli.s fa3, 1.0
    beqz a0, .l570_3
    fmv.s fa3, fa4
.l570_3:
    srli a0, a3, 1
    fmul.s fa5, fa5, fa3
    bltu a2, a3, .l570_2
.l570_1:
    bgez a1, .l570_4
    fli.s fa4, 1.0
    fdiv.s fa5, fa4, fa5
.l570_4:
    fmv.x.w a0, fa5
    ret

__lasm_erfc:
    addi sp, sp, -32
    sw ra, 28(sp)
    fsd fs0, 16(sp)
    fsd fs1, 8(sp)
    fsd fs2, 0(sp)
    lui a0, %hi(.l571_0)
    fld fa5, %lo(.l571_0)(a0)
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
.l571_1:
    fld ft1, 0(a0)
    mul a2, a1, a1
    fcvt.d.w ft2, a2
    fmul.d ft2, ft2, ft0
    fadd.d ft2, fa4, ft2
    fdiv.d ft1, ft1, ft2
    fadd.d fa2, fa2, ft1
    addi a1, a1, -1
    addi a0, a0, -8
    bnez a1, .l571_1
    fadd.d fa5, fa5, fa3
    fadd.d fa3, fa1, fa5
    lui a0, %hi(.l571_0)
    fld fa5, %lo(.l571_0)(a0)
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
    lui a0, %hi(.l571_2)
    fld ft1, %lo(.l571_2)(a0)
    fadd.d ft0, fa2, ft0
    fli.d fa2, 0.5
    fmul.d ft2, fa0, fa2
    fdiv.d ft3, ft2, ft1
    fmul.d ft4, ft3, ft1
    fmul.d ft5, ft3, fa5
    fsub.d ft6, ft5, ft3
    fsub.d ft5, ft5, ft6
    lui a0, %hi(.l571_3)
    fld ft6, %lo(.l571_3)(a0)
    lui a0, %hi(.l571_4)
    fld ft7, %lo(.l571_4)(a0)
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
    lui a0, %hi(.l571_5)
    fld ft4, %lo(.l571_5)(a0)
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
    lui a0, %hi(.l571_6)
    fld ft1, %lo(.l571_6)(a0)
    fadd.d ft0, ft3, fa1
    fsub.d ft2, ft3, ft0
    fadd.d fa1, fa1, ft2
    fmul.d ft1, fa4, ft1
    fadd.d ft1, ft1, fa2
    fround.d ft2, ft1, rdn
    lui a0, %hi(.l571_7)
    fld ft3, %lo(.l571_7)(a0)
    lui a0, %hi(.l571_8)
    fld ft4, %lo(.l571_8)(a0)
    fcvt.w.d a0, ft1, rdn
    fmul.d ft1, ft2, ft3
    fsub.d fa4, ft1, fa4
    fmul.d ft1, ft2, ft4
    fadd.d ft3, ft1, fa4
    fsub.d ft4, ft3, fa4
    fsub.d ft5, ft3, ft4
    lui a1, %hi(.l571_9)
    fld ft6, %lo(.l571_9)(a1)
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
    lui a1, %hi(.l571_10)
    fld ft2, %lo(.l571_10)(a1)
    lui a1, %hi(.l571_11)
    fld ft3, %lo(.l571_11)(a1)
    lui a1, %hi(.l571_12)
    fld ft4, %lo(.l571_12)(a1)
    fmul.d ft2, fa3, ft2
    fadd.d ft2, ft2, ft3
    fmul.d ft2, fa3, ft2
    fadd.d ft2, ft2, ft4
    lui a1, %hi(.l571_13)
    fld ft3, %lo(.l571_13)(a1)
    lui a1, %hi(.l571_14)
    fld ft4, %lo(.l571_14)(a1)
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
    lui a1, %hi(.l571_15)
    fld fa2, %lo(.l571_15)(a1)
    fmul.d fa1, fa1, ft4
    fadd.d fa3, fa1, fa3
    fadd.d fa5, fa5, fa3
    flt.d a1, fa2, fa0
    fadd.d fs0, fa4, fa5
    beqz a1, .l571_16
    fmv.d fa0, fs0
    lw ra, 28(sp)
    fld fs0, 16(sp)
    fld fs1, 8(sp)
    fld fs2, 0(sp)
    addi sp, sp, 32
    tail scalbn
.l571_16:
    fsub.d fa4, fa4, fs0
    fadd.d fs1, fa5, fa4
    lui a1, %hi(.l571_17)
    fld fa5, %lo(.l571_17)(a1)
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
.l571_0:
    .quad 0x41a0000002000000
.l571_2:
    .quad 0x400921fb54442d18
.l571_3:
    .quad 0x400921fb58000000
.l571_4:
    .quad 0x3e5dde9740000000
.l571_5:
    .quad 0xbca1a62633145c07
.l571_6:
    .quad 0xc0471547652b82fe
.l571_7:
    .quad 0xbf962e42fee00000
.l571_8:
    .quad 0xbd9a39ef35600000
.l571_9:
    .quad 0xbb993c7673007e5f
.l571_10:
    .quad 0x3f2a01a01a01a01a
.l571_11:
    .quad 0x3f56c16c16c16c17
.l571_12:
    .quad 0x3f81111111111111
.l571_13:
    .quad 0x3fa5555555555555
.l571_14:
    .quad 0x3fc5555555555555
.l571_15:
    .quad 0x4018000000000000
.l571_17:
    .quad 0x402921fb54442d18
    .balign 4

__lasm_erfc.ilp32:
    addi sp, sp, -32
    sw ra, 28(sp)
    lui a2, %hi(.l572_0)
    fld fa4, %lo(.l572_0)(a2)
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
.l572_1:
    fld ft1, 0(a0)
    mul a2, a1, a1
    fcvt.d.w ft2, a2
    fmul.d ft2, ft2, ft0
    fadd.d ft2, fa3, ft2
    fdiv.d ft1, ft1, ft2
    fadd.d fa1, fa1, ft1
    addi a1, a1, -1
    addi a0, a0, -8
    bnez a1, .l572_1
    fadd.d fa4, fa4, fa2
    fadd.d fa2, fa0, fa4
    lui a0, %hi(.l572_0)
    fld fa4, %lo(.l572_0)(a0)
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
    lui a0, %hi(.l572_2)
    fld ft1, %lo(.l572_2)(a0)
    fadd.d ft0, fa1, ft0
    fli.d fa1, 0.5
    fmul.d ft2, fa5, fa1
    fdiv.d ft3, ft2, ft1
    fmul.d ft4, ft3, ft1
    fmul.d ft5, ft3, fa4
    fsub.d ft6, ft5, ft3
    fsub.d ft5, ft5, ft6
    lui a0, %hi(.l572_3)
    fld ft6, %lo(.l572_3)(a0)
    lui a0, %hi(.l572_4)
    fld ft7, %lo(.l572_4)(a0)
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
    lui a0, %hi(.l572_5)
    fld ft4, %lo(.l572_5)(a0)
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
    lui a0, %hi(.l572_6)
    fld ft1, %lo(.l572_6)(a0)
    fadd.d ft0, ft3, fa0
    fsub.d ft2, ft3, ft0
    fadd.d fa0, fa0, ft2
    fmul.d ft1, fa3, ft1
    fadd.d ft1, ft1, fa1
    fround.d ft2, ft1, rdn
    lui a0, %hi(.l572_7)
    fld ft3, %lo(.l572_7)(a0)
    lui a0, %hi(.l572_8)
    fld ft4, %lo(.l572_8)(a0)
    fcvt.w.d a2, ft1, rdn
    fmul.d ft1, ft2, ft3
    fsub.d fa3, ft1, fa3
    fmul.d ft1, ft2, ft4
    fadd.d ft3, ft1, fa3
    fsub.d ft4, ft3, fa3
    fsub.d ft5, ft3, ft4
    lui a0, %hi(.l572_9)
    fld ft6, %lo(.l572_9)(a0)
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
    lui a0, %hi(.l572_10)
    fld ft2, %lo(.l572_10)(a0)
    lui a0, %hi(.l572_11)
    fld ft3, %lo(.l572_11)(a0)
    lui a0, %hi(.l572_12)
    fld ft4, %lo(.l572_12)(a0)
    fmul.d ft2, fa2, ft2
    fadd.d ft2, ft2, ft3
    fmul.d ft2, fa2, ft2
    fadd.d ft2, ft2, ft4
    lui a0, %hi(.l572_13)
    fld ft3, %lo(.l572_13)(a0)
    lui a0, %hi(.l572_14)
    fld ft4, %lo(.l572_14)(a0)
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
    lui a0, %hi(.l572_15)
    fld fa1, %lo(.l572_15)(a0)
    fmul.d fa0, fa0, ft4
    fadd.d fa2, fa0, fa2
    fadd.d fa4, fa4, fa2
    flt.d a0, fa1, fa5
    fadd.d fa2, fa3, fa4
    beqz a0, .l572_16
    fmv.x.w a0, fa2
    fmvh.x.d a1, fa2
    lw ra, 28(sp)
    addi sp, sp, 32
    tail scalbn
.l572_16:
    fsub.d fa3, fa3, fa2
    fadd.d fa4, fa4, fa3
    fsd fa4, 16(sp)
    lui a0, %hi(.l572_17)
    fld fa4, %lo(.l572_17)(a0)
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
.l572_0:
    .quad 0x41a0000002000000
.l572_2:
    .quad 0x400921fb54442d18
.l572_3:
    .quad 0x400921fb58000000
.l572_4:
    .quad 0x3e5dde9740000000
.l572_5:
    .quad 0xbca1a62633145c07
.l572_6:
    .quad 0xc0471547652b82fe
.l572_7:
    .quad 0xbf962e42fee00000
.l572_8:
    .quad 0xbd9a39ef35600000
.l572_9:
    .quad 0xbb993c7673007e5f
.l572_10:
    .quad 0x3f2a01a01a01a01a
.l572_11:
    .quad 0x3f56c16c16c16c17
.l572_12:
    .quad 0x3f81111111111111
.l572_13:
    .quad 0x3fa5555555555555
.l572_14:
    .quad 0x3fc5555555555555
.l572_15:
    .quad 0x4018000000000000
.l572_17:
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
.l573_0:
    fdiv.d fa1, fa5, fa2
    fmul.d fa3, fa3, fa1
    fcvt.d.w fa1, a0
    fdiv.d fa1, fa3, fa1
    fsd fa1, 0(a1)
    fadd.d fa2, fa2, fa4
    addi a0, a0, 2
    addi a1, a1, 8
    bne a0, a2, .l573_0
    fcvt.d.w fa5, zero
    li a0, 144
    addi a1, sp, 8
.l573_1:
    add a2, a1, a0
    fld fa4, 0(a2)
    addi a0, a0, -8
    fadd.d fa5, fa5, fa4
    bnez a0, .l573_1
    lui a0, %hi(.l573_2)
    fld fa4, %lo(.l573_2)(a0)
    lui a0, %hi(.l573_3)
    fld fa3, %lo(.l573_3)(a0)
    fadd.d fa2, fa0, fa0
    fdiv.d fa1, fa2, fa4
    fmul.d fa0, fa1, fa4
    fmul.d ft0, fa1, fa3
    fsub.d ft1, ft0, fa1
    fsub.d ft0, ft0, ft1
    lui a0, %hi(.l573_4)
    fld ft1, %lo(.l573_4)(a0)
    lui a0, %hi(.l573_5)
    fld ft2, %lo(.l573_5)(a0)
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
    lui a0, %hi(.l573_6)
    fld fa0, %lo(.l573_6)(a0)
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
.l573_2:
    .quad 0x3ffc5bf891b4ef6b
.l573_3:
    .quad 0x41a0000002000000
.l573_4:
    .quad 0x3ffc5bf890000000
.l573_5:
    .quad 0x3e3b4ef6b0000000
.l573_6:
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
.l574_0:
    fdiv.d fa0, fa5, fa1
    fmul.d fa2, fa2, fa0
    fcvt.d.w fa0, a1
    fdiv.d fa0, fa2, fa0
    fsd fa0, 0(a2)
    fadd.d fa1, fa1, fa3
    addi a1, a1, 2
    addi a2, a2, 8
    bne a1, a3, .l574_0
    fcvt.d.w fa5, zero
    li a1, 144
    addi a2, sp, 8
.l574_1:
    add a3, a2, a1
    fld fa3, 0(a3)
    addi a1, a1, -8
    fadd.d fa5, fa5, fa3
    bnez a1, .l574_1
    lui a1, %hi(.l574_2)
    fld fa3, %lo(.l574_2)(a1)
    lui a1, %hi(.l574_3)
    fld fa2, %lo(.l574_3)(a1)
    fadd.d fa4, fa4, fa4
    fdiv.d fa1, fa4, fa3
    fmul.d fa0, fa1, fa3
    fmul.d ft0, fa1, fa2
    fsub.d ft1, ft0, fa1
    fsub.d ft0, ft0, ft1
    lui a1, %hi(.l574_4)
    fld ft1, %lo(.l574_4)(a1)
    lui a1, %hi(.l574_5)
    fld ft2, %lo(.l574_5)(a1)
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
    lui a1, %hi(.l574_6)
    fld fa0, %lo(.l574_6)(a1)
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
.l574_2:
    .quad 0x3ffc5bf891b4ef6b
.l574_3:
    .quad 0x41a0000002000000
.l574_4:
    .quad 0x3ffc5bf890000000
.l574_5:
    .quad 0x3e3b4ef6b0000000
.l574_6:
    .quad 0x3c9618f13eb7ca89
    .balign 4

erf:
    addi sp, sp, -16
    sw ra, 12(sp)
    fsd fs0, 0(sp)
    fmv.d fs0, fa0
    feq.d a0, fa0, fa0
    beqz a0, .l575_0
    fabs.d fa0, fs0
    fli.d fa5, 0.5
    flt.d a0, fa0, fa5
    beqz a0, .l575_1
    lui a0, %hi(.l575_2)
    fld fa5, %lo(.l575_2)(a0)
    flt.d a0, fa0, fa5
    beqz a0, .l575_3
    lui a0, %hi(.l575_4)
    fld fa5, %lo(.l575_4)(a0)
    fmul.d fs0, fs0, fa5
    j .l575_0
.l575_1:
    lui a0, %hi(.l575_5)
    fld fa5, %lo(.l575_5)(a0)
    flt.d a0, fa5, fa0
    fli.d fa5, 1.0
    bnez a0, .l575_6
    call __lasm_erfc
    fli.d fa5, 1.0
    fsub.d fa5, fa5, fa0
.l575_6:
    fsgnj.d fa0, fa5, fs0
    j .l575_7
.l575_3:
    fmv.d fa0, fs0
    call __lasm_erf
    fmv.d fs0, fa0
.l575_0:
    fmv.d fa0, fs0
.l575_7:
    lw ra, 12(sp)
    fld fs0, 0(sp)
    addi sp, sp, 16
    ret
    .section .rodata
.l575_2:
    .quad 0x0170000000000000
.l575_4:
    .quad 0x3ff20dd750429b6d
    .balign 8
.l575_5:
    .quad 0x4018000000000000
    .balign 4

erf.ilp32:
    addi sp, sp, -32
    sw ra, 28(sp)
    fmvp.d.x fa3, a0, a1
    feq.d a0, fa3, fa3
    beqz a0, .l576_0
    fabs.d fa5, fa3
    fli.d fa4, 0.5
    flt.d a0, fa5, fa4
    beqz a0, .l576_1
    lui a0, %hi(.l576_2)
    fld fa4, %lo(.l576_2)(a0)
    flt.d a0, fa5, fa4
    beqz a0, .l576_3
    lui a0, %hi(.l576_4)
    fld fa5, %lo(.l576_4)(a0)
    fmul.d fa3, fa3, fa5
    j .l576_0
.l576_1:
    lui a0, %hi(.l576_5)
    fld fa4, %lo(.l576_5)(a0)
    flt.d a0, fa4, fa5
    fli.d fa4, 1.0
    bnez a0, .l576_6
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    fsd fa3, 0(sp)
    call __lasm_erfc
    fld fa3, 0(sp)
    fmvp.d.x fa5, a0, a1
    fli.d fa4, 1.0
    fsub.d fa4, fa4, fa5
.l576_6:
    fsgnj.d fa5, fa4, fa3
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    j .l576_7
.l576_3:
    fmv.x.w a1, fa3
    fmvh.x.d a2, fa3
    addi a0, sp, 8
    call __lasm_erf
    fld fa3, 8(sp)
.l576_0:
    fmv.x.w a0, fa3
    fmvh.x.d a1, fa3
.l576_7:
    lw ra, 28(sp)
    addi sp, sp, 32
    ret
    .section .rodata
.l576_2:
    .quad 0x0170000000000000
.l576_4:
    .quad 0x3ff20dd750429b6d
    .balign 8
.l576_5:
    .quad 0x4018000000000000
    .balign 4

erfc:
    addi sp, sp, -16
    sw ra, 12(sp)
    feq.d a0, fa0, fa0
    beqz a0, .l577_0
    fabs.d fa5, fa0
    fli.d fa4, 0.5
    flt.d a0, fa5, fa4
    beqz a0, .l577_1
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
    j .l577_2
.l577_1:
    lui a0, %hi(.l577_3)
    fld fa5, %lo(.l577_3)(a0)
    flt.d a0, fa5, fa0
    fcvt.d.w fa5, zero
    beqz a0, .l577_4
.l577_2:
    fmv.d fa0, fa5
    lw ra, 12(sp)
    addi sp, sp, 16
    ret
.l577_4:
    fcvt.d.w fa5, zero
    flt.d a0, fa5, fa0
    beqz a0, .l577_5
    lw ra, 12(sp)
    addi sp, sp, 16
    tail __lasm_erfc
.l577_5:
    lui a0, %hi(.l577_6)
    fld fa5, %lo(.l577_6)(a0)
    flt.d a0, fa0, fa5
    fli.d fa5, 2.0
    bnez a0, .l577_2
    fneg.d fa0, fa0
    call __lasm_erfc
    fli.d fa5, 2.0
    fsub.d fa5, fa5, fa0
    j .l577_2
.l577_0:
    fmv.d fa5, fa0
    j .l577_2
    .section .rodata
    .balign 8
.l577_3:
    .quad 0x403b4ccccccccccd
.l577_6:
    .quad 0xc018000000000000
    .balign 4

erfc.ilp32:
    addi sp, sp, -32
    sw ra, 28(sp)
    fmvp.d.x fa5, a0, a1
    feq.d a0, fa5, fa5
    beqz a0, .l578_0
    fabs.d fa4, fa5
    fli.d fa3, 0.5
    flt.d a0, fa4, fa3
    beqz a0, .l578_1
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
    j .l578_2
.l578_1:
    lui a0, %hi(.l578_3)
    fld fa4, %lo(.l578_3)(a0)
    flt.d a0, fa4, fa5
    fcvt.d.w fa4, zero
    beqz a0, .l578_4
.l578_2:
    fmv.x.w a0, fa4
    fmvh.x.d a1, fa4
    lw ra, 28(sp)
    addi sp, sp, 32
    ret
.l578_4:
    fcvt.d.w fa4, zero
    flt.d a0, fa4, fa5
    beqz a0, .l578_5
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    lw ra, 28(sp)
    addi sp, sp, 32
    tail __lasm_erfc
.l578_5:
    lui a0, %hi(.l578_6)
    fld fa4, %lo(.l578_6)(a0)
    flt.d a0, fa5, fa4
    fli.d fa4, 2.0
    bnez a0, .l578_2
    fmvh.x.d a0, fa5
    lui a1, 524288
    xor a1, a0, a1
    fmv.x.w a0, fa5
    call __lasm_erfc
    fmvp.d.x fa5, a0, a1
    fli.d fa4, 2.0
    fsub.d fa4, fa4, fa5
    j .l578_2
.l578_0:
    fmv.d fa4, fa5
    j .l578_2
    .section .rodata
    .balign 8
.l578_3:
    .quad 0x403b4ccccccccccd
.l578_6:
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
    lui a0, %hi(.l579_0)
    fld fa3, %lo(.l579_0)(a0)
    lui a0, %hi(.l579_1)
    fld fa2, %lo(.l579_1)(a0)
    lui a0, %hi(.l579_2)
    fld fa1, %lo(.l579_2)(a0)
    fmul.d fa3, fa4, fa3
    fadd.d fa3, fa3, fa2
    fmul.d fa3, fa4, fa3
    fadd.d fa3, fa3, fa1
    lui a0, %hi(.l579_3)
    fld fa2, %lo(.l579_3)(a0)
    lui a0, %hi(.l579_4)
    fld fa1, %lo(.l579_4)(a0)
    fmul.d fa3, fa4, fa3
    fadd.d fa3, fa3, fa2
    fmul.d fa3, fa4, fa3
    fadd.d fa3, fa3, fa1
    lui a0, %hi(.l579_5)
    fld fa2, %lo(.l579_5)(a0)
    fmul.d fa3, fa4, fa3
    lui a0, %hi(.l579_6)
    fld fa1, %lo(.l579_6)(a0)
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
    lui a0, %hi(.l579_7)
    fld fa4, %lo(.l579_7)(a0)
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
    lui a0, %hi(.l579_8)
    fld fa2, %lo(.l579_8)(a0)
    fadd.d fa1, fa0, fa3
    fsub.d fa0, fa0, fa1
    fadd.d fa3, fa3, fa0
    fadd.d fa0, fa1, fa2
    fsub.d ft0, fa0, fa1
    fsub.d ft1, fa0, ft0
    lui a0, %hi(.l579_9)
    fld ft2, %lo(.l579_9)(a0)
    fsub.d fa1, fa1, ft1
    fsub.d fa2, fa2, ft0
    fadd.d fa2, fa2, fa1
    fadd.d fa3, fa3, ft2
    fadd.d fa3, fa3, fa2
    lui a0, %hi(.l579_10)
    fld fa2, %lo(.l579_10)(a0)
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
.l579_0:
    .quad 0xbf9e4286cb0f5398
.l579_1:
    .quad 0x3f7a41a41a41a41a
.l579_2:
    .quad 0xbf5f6ab0d9993c7d
.l579_3:
    .quad 0x3f4b951e2b18ff23
.l579_4:
    .quad 0xbf43813813813814
.l579_5:
    .quad 0x3f4a01a01a01a01a
.l579_6:
    .quad 0xbf66c16c16c16c17
.l579_7:
    .quad 0x41a0000002000000
.l579_8:
    .quad 0x3fed67f1c864beb5
.l579_9:
    .quad 0xbc865b5a1b7ff5df
.l579_10:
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
    lui a0, %hi(.l580_0)
    fld fa3, %lo(.l580_0)(a0)
    lui a0, %hi(.l580_1)
    fld fa2, %lo(.l580_1)(a0)
    lui a0, %hi(.l580_2)
    fld fa1, %lo(.l580_2)(a0)
    fmul.d fa3, fa4, fa3
    fadd.d fa3, fa3, fa2
    fmul.d fa3, fa4, fa3
    fadd.d fa3, fa3, fa1
    lui a0, %hi(.l580_3)
    fld fa2, %lo(.l580_3)(a0)
    lui a0, %hi(.l580_4)
    fld fa1, %lo(.l580_4)(a0)
    fmul.d fa3, fa4, fa3
    fadd.d fa3, fa3, fa2
    fmul.d fa3, fa4, fa3
    fadd.d fa3, fa3, fa1
    lui a0, %hi(.l580_5)
    fld fa2, %lo(.l580_5)(a0)
    fmul.d fa3, fa4, fa3
    lui a0, %hi(.l580_6)
    fld fa1, %lo(.l580_6)(a0)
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
    lui a0, %hi(.l580_7)
    fld fa4, %lo(.l580_7)(a0)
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
    lui a0, %hi(.l580_8)
    fld fa2, %lo(.l580_8)(a0)
    fadd.d fa1, fa0, fa3
    fsub.d fa0, fa0, fa1
    fadd.d fa3, fa3, fa0
    fadd.d fa0, fa1, fa2
    fsub.d ft0, fa0, fa1
    fsub.d ft1, fa0, ft0
    lui a0, %hi(.l580_9)
    fld ft2, %lo(.l580_9)(a0)
    fsub.d fa1, fa1, ft1
    fsub.d fa2, fa2, ft0
    fadd.d fa2, fa2, fa1
    fadd.d fa3, fa3, ft2
    fadd.d fa3, fa3, fa2
    lui a0, %hi(.l580_10)
    fld fa2, %lo(.l580_10)(a0)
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
.l580_0:
    .quad 0xbf9e4286cb0f5398
.l580_1:
    .quad 0x3f7a41a41a41a41a
.l580_2:
    .quad 0xbf5f6ab0d9993c7d
.l580_3:
    .quad 0x3f4b951e2b18ff23
.l580_4:
    .quad 0xbf43813813813814
.l580_5:
    .quad 0x3f4a01a01a01a01a
.l580_6:
    .quad 0xbf66c16c16c16c17
.l580_7:
    .quad 0x41a0000002000000
.l580_8:
    .quad 0x3fed67f1c864beb5
.l580_9:
    .quad 0xbc865b5a1b7ff5df
.l580_10:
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
    beqz a0, .l581_0
    lui a0, %hi(.l581_1)
    fld fa5, %lo(.l581_1)(a0)
    fabs.d fa4, fs0
    flt.d a0, fa4, fa5
    beqz a0, .l581_2
    fli.d fa5, 1.0
    fdiv.d fa0, fa5, fs0
    j .l581_3
.l581_0:
    fmv.d fa0, fs0
.l581_3:
    lw ra, 44(sp)
    lw s0, 40(sp)
    fld fs0, 32(sp)
    fld fs1, 24(sp)
    fld fs2, 16(sp)
    fld fs3, 8(sp)
    fld fs4, 0(sp)
    addi sp, sp, 48
    ret
.l581_2:
    lui a0, %hi(.l581_4)
    fld fa5, %lo(.l581_4)(a0)
    flt.d a0, fs0, fa5
    beqz a0, .l581_5
    fround.d fa5, fs0, rdn
    feq.d a0, fa5, fs0
    beqz a0, .l581_5
    fcvt.d.w fa5, zero
    flt.d a0, fs0, fa5
    fli.d fa0, nan
    bnez a0, .l581_3
    fli.d fa5, 2.0
    flt.d a0, fa5, fs0
    fli.d fa0, 1.0
    beqz a0, .l581_3
    lui a0, %hi(.l581_6)
    fld fa4, %lo(.l581_6)(a0)
    fcvt.d.w fa3, zero
    li a0, 3
.l581_7:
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
    bnez a1, .l581_7
    j .l581_3
.l581_5:
    lui a0, %hi(.l581_8)
    fld fa5, %lo(.l581_8)(a0)
    flt.d a0, fa5, fs0
    fli.d fa0, inf
    bnez a0, .l581_3
    lui a0, %hi(.l581_9)
    fld fa5, %lo(.l581_9)(a0)
    flt.d a0, fs0, fa5
    beqz a0, .l581_10
    fmv.d fa0, fs0
    call rint
    fmv.d fs1, fa0
    fsub.d fs0, fs0, fa0
    fabs.d fa5, fs0
    fli.d fa4, 0.25
    flt.d a0, fa4, fa5
    beqz a0, .l581_11
    lui a0, %hi(.l581_12)
    fld fa4, %lo(.l581_12)(a0)
    lui a0, %hi(.l581_6)
    fld fa3, %lo(.l581_6)(a0)
    fli.d fa2, 0.5
    fsub.d fa5, fa2, fa5
    fmul.d fa4, fa5, fa4
    fmul.d fa3, fa5, fa3
    lui a0, %hi(.l581_13)
    fld fa2, %lo(.l581_13)(a0)
    fsub.d fa1, fa3, fa5
    fsub.d fa3, fa3, fa1
    fsub.d fa1, fa5, fa3
    fmul.d fa0, fa3, fa2
    lui a0, %hi(.l581_14)
    fld ft0, %lo(.l581_14)(a0)
    fsub.d fa0, fa0, fa4
    fmul.d fa2, fa1, fa2
    fadd.d fa2, fa0, fa2
    fmul.d fa3, fa3, ft0
    lui a0, %hi(.l581_15)
    fld fa0, %lo(.l581_15)(a0)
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
    j .l581_16
.l581_10:
    fcvt.d.w fa1, zero
    flt.d a0, fs0, fa1
    fmv.d fa0, fs0
    beqz a0, .l581_17
    fneg.d fa5, fs0
    fli.d fa4, 1.0
    fsub.d fa0, fa4, fs0
    fli.d fa3, -1.0
    fadd.d fa3, fa0, fa3
    fsub.d fa2, fa3, fa0
    fadd.d fa4, fa2, fa4
    fsub.d fa5, fa5, fa3
    fadd.d fa1, fa5, fa4
.l581_17:
    lui a0, %hi(.l581_18)
    fld fa5, %lo(.l581_18)(a0)
    flt.d a0, fa0, fa5
    fcvt.d.w fs2, zero
    fli.d fs1, 1.0
    beqz a0, .l581_19
    lui a0, %hi(.l581_6)
    fld fa4, %lo(.l581_6)(a0)
    fli.d fa3, 1.0
    fcvt.d.w fs2, zero
.l581_20:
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
    bnez a0, .l581_20
.l581_19:
    call __lasm_stirling
    lui a0, %hi(.l581_21)
    fld fa5, %lo(.l581_21)(a0)
    fmul.d fa5, fa0, fa5
    fli.d fa4, 0.5
    fadd.d fa5, fa5, fa4
    fround.d fa3, fa5, rdn
    lui a0, %hi(.l581_22)
    fld fa2, %lo(.l581_22)(a0)
    lui a0, %hi(.l581_23)
    fld ft0, %lo(.l581_23)(a0)
    fcvt.w.d s0, fa5, rdn
    fmul.d fa5, fa3, fa2
    fadd.d fa5, fa0, fa5
    fmul.d fa2, fa3, ft0
    fadd.d fa0, fa2, fa5
    fsub.d ft0, fa0, fa5
    fsub.d ft1, fa0, ft0
    lui a0, %hi(.l581_24)
    fld ft2, %lo(.l581_24)(a0)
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
    lui a0, %hi(.l581_25)
    fld fa1, %lo(.l581_25)(a0)
    lui a0, %hi(.l581_26)
    fld fa0, %lo(.l581_26)(a0)
    lui a0, %hi(.l581_27)
    fld ft0, %lo(.l581_27)(a0)
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, ft0
    lui a0, %hi(.l581_28)
    fld fa0, %lo(.l581_28)(a0)
    lui a0, %hi(.l581_29)
    fld ft0, %lo(.l581_29)(a0)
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
    lui a0, %hi(.l581_6)
    fld fa0, %lo(.l581_6)(a0)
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
    beqz a0, .l581_30
    fmv.d fa0, fs1
    mv a0, s0
    j .l581_31
.l581_11:
    lui a0, %hi(.l581_12)
    fld fa4, %lo(.l581_12)(a0)
    lui a0, %hi(.l581_6)
    fld fa3, %lo(.l581_6)(a0)
    fmul.d fa4, fa5, fa4
    fmul.d fa3, fa5, fa3
    lui a0, %hi(.l581_13)
    fld fa2, %lo(.l581_13)(a0)
    fsub.d fa1, fa3, fa5
    fsub.d fa3, fa3, fa1
    fsub.d fa1, fa5, fa3
    fmul.d fa0, fa3, fa2
    lui a0, %hi(.l581_14)
    fld ft0, %lo(.l581_14)(a0)
    fsub.d fa0, fa0, fa4
    fmul.d fa2, fa1, fa2
    fadd.d fa2, fa0, fa2
    fmul.d fa3, fa3, ft0
    lui a0, %hi(.l581_15)
    fld fa0, %lo(.l581_15)(a0)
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
.l581_16:
    fmv.d fa5, fa0
    fli.d fa4, 0.5
    fmul.d fa4, fs1, fa4
    fround.d fa3, fa4, rdn
    fcvt.d.w fa0, zero
    flt.d a0, fs0, fa0
    feq.d a1, fa4, fa3
    bne a0, a1, .l581_32
    fneg.d fa5, fa5
.l581_32:
    flt.d a0, fa5, fa0
    beqz a0, .l581_3
    fneg.d fa0, fa0
    j .l581_3
.l581_30:
    fsub.d fs4, fa5, fs1
    fmv.d fa0, fs0
    call rint
    fmv.d fs2, fa0
    fsub.d fs0, fs0, fa0
    fabs.d fa5, fs0
    fli.d fa4, 0.25
    flt.d a0, fa4, fa5
    beqz a0, .l581_33
    lui a0, %hi(.l581_12)
    fld fa4, %lo(.l581_12)(a0)
    lui a0, %hi(.l581_6)
    fld fa3, %lo(.l581_6)(a0)
    fli.d fa2, 0.5
    fsub.d fa5, fa2, fa5
    fmul.d fa4, fa5, fa4
    fmul.d fa3, fa5, fa3
    lui a0, %hi(.l581_13)
    fld fa2, %lo(.l581_13)(a0)
    fsub.d fa1, fa3, fa5
    fsub.d fa3, fa3, fa1
    fsub.d fa1, fa5, fa3
    fmul.d fa0, fa3, fa2
    lui a0, %hi(.l581_14)
    fld ft0, %lo(.l581_14)(a0)
    fsub.d fa0, fa0, fa4
    fmul.d fa2, fa1, fa2
    fadd.d fa2, fa0, fa2
    fmul.d fa3, fa3, ft0
    lui a0, %hi(.l581_15)
    fld fa0, %lo(.l581_15)(a0)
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
    j .l581_34
.l581_33:
    lui a0, %hi(.l581_12)
    fld fa4, %lo(.l581_12)(a0)
    lui a0, %hi(.l581_6)
    fld fa3, %lo(.l581_6)(a0)
    fmul.d fa4, fa5, fa4
    fmul.d fa3, fa5, fa3
    lui a0, %hi(.l581_13)
    fld fa2, %lo(.l581_13)(a0)
    fsub.d fa1, fa3, fa5
    fsub.d fa3, fa3, fa1
    fsub.d fa1, fa5, fa3
    fmul.d fa0, fa3, fa2
    lui a0, %hi(.l581_14)
    fld ft0, %lo(.l581_14)(a0)
    fsub.d fa0, fa0, fa4
    fmul.d fa2, fa1, fa2
    fadd.d fa2, fa0, fa2
    fmul.d fa3, fa3, ft0
    lui a0, %hi(.l581_15)
    fld fa0, %lo(.l581_15)(a0)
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
.l581_34:
    fli.d fa5, 0.5
    fmul.d fa4, fs2, fa5
    fround.d fa3, fa4, rdn
    fcvt.d.w fa5, zero
    flt.d a0, fs0, fa5
    feq.d a1, fa4, fa3
    fadd.d fa4, fs3, fs4
    bne a0, a1, .l581_35
    fneg.d fa0, fa0
.l581_35:
    lui a0, %hi(.l581_6)
    fld fa3, %lo(.l581_6)(a0)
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
    lui a0, %hi(.l581_12)
    fld fa4, %lo(.l581_12)(a0)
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
    lui a0, %hi(.l581_15)
    fld ft1, %lo(.l581_15)(a0)
    fadd.d fa3, ft0, fa3
    fsub.d fa4, fa4, fa0
    fsub.d fa4, fa4, fa3
    fadd.d fa4, fa4, ft1
    fmul.d fa5, fa2, fa5
    fsub.d fa5, fa4, fa5
    fdiv.d fa5, fa5, fa1
    fadd.d fa0, fa2, fa5
    neg a0, s0
.l581_31:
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
.l581_1:
    .quad 0x3c90000000000000
.l581_4:
    .quad 0x4039000000000000
.l581_6:
    .quad 0x41a0000002000000
.l581_8:
    .quad 0x4065800000000000
.l581_9:
    .quad 0xc067000000000000
.l581_12:
    .quad 0x400921fb54442d18
.l581_13:
    .quad 0x400921fb58000000
.l581_14:
    .quad 0x3e5dde9740000000
.l581_15:
    .quad 0x3ca1a62633145c07
.l581_18:
    .quad 0x402e000000000000
.l581_21:
    .quad 0x40471547652b82fe
.l581_22:
    .quad 0xbf962e42fee00000
.l581_23:
    .quad 0xbd9a39ef35600000
.l581_24:
    .quad 0xbb993c7673007e5f
.l581_25:
    .quad 0x3f2a01a01a01a01a
.l581_26:
    .quad 0x3f56c16c16c16c17
.l581_27:
    .quad 0x3f81111111111111
.l581_28:
    .quad 0x3fa5555555555555
.l581_29:
    .quad 0x3fc5555555555555
    .balign 4

tgamma.ilp32:
    fmvp.d.x ft4, a0, a1
    fli.d fa5, inf
    flt.d a0, ft4, fa5
    flt.d a1, fa5, ft4
    or a0, a1, a0
    beqz a0, .l582_0
    addi sp, sp, -80
    sw ra, 76(sp)
    sw s0, 72(sp)
    lui a0, %hi(.l582_1)
    fld fa5, %lo(.l582_1)(a0)
    fabs.d fa4, ft4
    flt.d a0, fa4, fa5
    beqz a0, .l582_2
    fli.d fa5, 1.0
    fdiv.d fa5, fa5, ft4
.l582_3:
    lw ra, 76(sp)
    lw s0, 72(sp)
    addi sp, sp, 80
    j .l582_4
.l582_0:
    fmv.d fa5, ft4
.l582_4:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
.l582_2:
    lui a0, %hi(.l582_5)
    fld fa5, %lo(.l582_5)(a0)
    flt.d a0, ft4, fa5
    beqz a0, .l582_6
    fround.d fa5, ft4, rdn
    feq.d a0, fa5, ft4
    beqz a0, .l582_6
    fcvt.d.w fa5, zero
    flt.d a0, ft4, fa5
    fli.d fa5, nan
    bnez a0, .l582_3
    fli.d fa4, 2.0
    flt.d a0, fa4, ft4
    fli.d fa5, 1.0
    beqz a0, .l582_3
    lui a0, %hi(.l582_7)
    fld fa3, %lo(.l582_7)(a0)
    fcvt.d.w fa2, zero
    li a0, 3
.l582_8:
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
    bnez a1, .l582_8
    j .l582_3
.l582_6:
    lui a0, %hi(.l582_9)
    fld fa5, %lo(.l582_9)(a0)
    flt.d a0, fa5, ft4
    fli.d fa5, inf
    bnez a0, .l582_3
    lui a0, %hi(.l582_10)
    fld fa5, %lo(.l582_10)(a0)
    flt.d a0, ft4, fa5
    fsd ft4, 32(sp)
    beqz a0, .l582_11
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
    beqz a0, .l582_12
    lui a0, %hi(.l582_13)
    fld fa4, %lo(.l582_13)(a0)
    lui a0, %hi(.l582_7)
    fld fa3, %lo(.l582_7)(a0)
    fli.d fa2, 0.5
    fsub.d fa5, fa2, fa5
    fmul.d fa4, fa5, fa4
    fmul.d fa3, fa5, fa3
    lui a0, %hi(.l582_14)
    fld fa2, %lo(.l582_14)(a0)
    fsub.d fa1, fa3, fa5
    fsub.d fa3, fa3, fa1
    fsub.d fa1, fa5, fa3
    fmul.d fa0, fa3, fa2
    lui a0, %hi(.l582_15)
    fld ft0, %lo(.l582_15)(a0)
    fsub.d fa0, fa0, fa4
    fmul.d fa2, fa1, fa2
    fadd.d fa2, fa0, fa2
    fmul.d fa3, fa3, ft0
    lui a0, %hi(.l582_16)
    fld fa0, %lo(.l582_16)(a0)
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
    j .l582_17
.l582_11:
    fcvt.d.w fa4, zero
    flt.d a0, ft4, fa4
    fmv.d fa5, ft4
    beqz a0, .l582_18
    fneg.d fa4, ft4
    fli.d fa3, 1.0
    fsub.d fa5, fa3, ft4
    fli.d fa2, -1.0
    fadd.d fa2, fa5, fa2
    fsub.d fa1, fa2, fa5
    fadd.d fa3, fa1, fa3
    fsub.d fa4, fa4, fa2
    fadd.d fa4, fa4, fa3
.l582_18:
    lui a0, %hi(.l582_19)
    fld fa3, %lo(.l582_19)(a0)
    flt.d a0, fa5, fa3
    fcvt.d.w ft5, zero
    fli.d ft6, 1.0
    beqz a0, .l582_20
    lui a0, %hi(.l582_7)
    fld fa2, %lo(.l582_7)(a0)
    fli.d fa1, 1.0
    fcvt.d.w ft5, zero
.l582_21:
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
    bnez a0, .l582_21
.l582_20:
    fsd ft6, 16(sp)
    fsd ft5, 24(sp)
    fsd fa5, 56(sp)
    fsd fa4, 64(sp)
    addi a0, sp, 40
    addi a1, sp, 56
    call __lasm_stirling
    fld fa5, 40(sp)
    lui a0, %hi(.l582_22)
    fld fa4, %lo(.l582_22)(a0)
    fld fa3, 48(sp)
    fmul.d fa4, fa5, fa4
    fli.d fa2, 0.5
    fadd.d fa4, fa4, fa2
    fround.d fa1, fa4, rdn
    lui a0, %hi(.l582_23)
    fld fa0, %lo(.l582_23)(a0)
    lui a0, %hi(.l582_24)
    fld ft0, %lo(.l582_24)(a0)
    fcvt.w.d s0, fa4, rdn
    fmul.d fa4, fa1, fa0
    fadd.d fa5, fa5, fa4
    fmul.d fa4, fa1, ft0
    fadd.d fa0, fa4, fa5
    fsub.d ft0, fa0, fa5
    fsub.d ft1, fa0, ft0
    lui a0, %hi(.l582_25)
    fld ft2, %lo(.l582_25)(a0)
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
    lui a0, %hi(.l582_26)
    fld fa1, %lo(.l582_26)(a0)
    lui a0, %hi(.l582_27)
    fld fa0, %lo(.l582_27)(a0)
    lui a0, %hi(.l582_28)
    fld ft0, %lo(.l582_28)(a0)
    fmul.d fa1, fa4, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa4, fa1
    fadd.d fa1, fa1, ft0
    lui a0, %hi(.l582_29)
    fld fa0, %lo(.l582_29)(a0)
    lui a0, %hi(.l582_30)
    fld ft0, %lo(.l582_30)(a0)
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
    lui a0, %hi(.l582_7)
    fld fa0, %lo(.l582_7)(a0)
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
    beqz a0, .l582_31
    fmv.x.w a0, fa4
    fmvh.x.d a1, fa4
    mv a2, s0
    j .l582_32
.l582_12:
    lui a0, %hi(.l582_13)
    fld fa4, %lo(.l582_13)(a0)
    lui a0, %hi(.l582_7)
    fld fa3, %lo(.l582_7)(a0)
    fmul.d fa4, fa5, fa4
    fmul.d fa3, fa5, fa3
    lui a0, %hi(.l582_14)
    fld fa2, %lo(.l582_14)(a0)
    fsub.d fa1, fa3, fa5
    fsub.d fa3, fa3, fa1
    fsub.d fa1, fa5, fa3
    fmul.d fa0, fa3, fa2
    lui a0, %hi(.l582_15)
    fld ft0, %lo(.l582_15)(a0)
    fsub.d fa0, fa0, fa4
    fmul.d fa2, fa1, fa2
    fadd.d fa2, fa0, fa2
    fmul.d fa3, fa3, ft0
    lui a0, %hi(.l582_16)
    fld fa0, %lo(.l582_16)(a0)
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
.l582_17:
    fmvp.d.x fa4, a0, a1
    fli.d fa5, 0.5
    fld fa3, 24(sp)
    fmul.d fa3, fa3, fa5
    fround.d fa2, fa3, rdn
    fcvt.d.w fa5, zero
    fld fa1, 32(sp)
    flt.d a0, fa1, fa5
    feq.d a1, fa3, fa2
    bne a0, a1, .l582_33
    fneg.d fa4, fa4
.l582_33:
    flt.d a0, fa4, fa5
    beqz a0, .l582_3
    fneg.d fa5, fa5
    j .l582_3
.l582_31:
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
    beqz a0, .l582_34
    lui a0, %hi(.l582_13)
    fld fa4, %lo(.l582_13)(a0)
    lui a0, %hi(.l582_7)
    fld fa3, %lo(.l582_7)(a0)
    fli.d fa2, 0.5
    fsub.d fa5, fa2, fa5
    fmul.d fa4, fa5, fa4
    fmul.d fa3, fa5, fa3
    lui a0, %hi(.l582_14)
    fld fa2, %lo(.l582_14)(a0)
    fsub.d fa1, fa3, fa5
    fsub.d fa3, fa3, fa1
    fsub.d fa1, fa5, fa3
    fmul.d fa0, fa3, fa2
    lui a0, %hi(.l582_15)
    fld ft0, %lo(.l582_15)(a0)
    fsub.d fa0, fa0, fa4
    fmul.d fa2, fa1, fa2
    fadd.d fa2, fa0, fa2
    fmul.d fa3, fa3, ft0
    lui a0, %hi(.l582_16)
    fld fa0, %lo(.l582_16)(a0)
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
    j .l582_35
.l582_34:
    lui a0, %hi(.l582_13)
    fld fa4, %lo(.l582_13)(a0)
    lui a0, %hi(.l582_7)
    fld fa3, %lo(.l582_7)(a0)
    fmul.d fa4, fa5, fa4
    fmul.d fa3, fa5, fa3
    lui a0, %hi(.l582_14)
    fld fa2, %lo(.l582_14)(a0)
    fsub.d fa1, fa3, fa5
    fsub.d fa3, fa3, fa1
    fsub.d fa1, fa5, fa3
    fmul.d fa0, fa3, fa2
    lui a0, %hi(.l582_15)
    fld ft0, %lo(.l582_15)(a0)
    fsub.d fa0, fa0, fa4
    fmul.d fa2, fa1, fa2
    fadd.d fa2, fa0, fa2
    fmul.d fa3, fa3, ft0
    lui a0, %hi(.l582_16)
    fld fa0, %lo(.l582_16)(a0)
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
.l582_35:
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
    bne a0, a1, .l582_36
    fneg.d fa5, fa5
.l582_36:
    lui a0, %hi(.l582_7)
    fld fa2, %lo(.l582_7)(a0)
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
    lui a0, %hi(.l582_13)
    fld fa4, %lo(.l582_13)(a0)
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
    lui a0, %hi(.l582_16)
    fld ft1, %lo(.l582_16)(a0)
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
.l582_32:
    call scalbn
    fmvp.d.x fa5, a0, a1
    j .l582_3
    .section .rodata
    .balign 8
.l582_1:
    .quad 0x3c90000000000000
.l582_5:
    .quad 0x4039000000000000
.l582_7:
    .quad 0x41a0000002000000
.l582_9:
    .quad 0x4065800000000000
.l582_10:
    .quad 0xc067000000000000
.l582_13:
    .quad 0x400921fb54442d18
.l582_14:
    .quad 0x400921fb58000000
.l582_15:
    .quad 0x3e5dde9740000000
.l582_16:
    .quad 0x3ca1a62633145c07
.l582_19:
    .quad 0x402e000000000000
.l582_22:
    .quad 0x40471547652b82fe
.l582_23:
    .quad 0xbf962e42fee00000
.l582_24:
    .quad 0xbd9a39ef35600000
.l582_25:
    .quad 0xbb993c7673007e5f
.l582_26:
    .quad 0x3f2a01a01a01a01a
.l582_27:
    .quad 0x3f56c16c16c16c17
.l582_28:
    .quad 0x3f81111111111111
.l582_29:
    .quad 0x3fa5555555555555
.l582_30:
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
    bnez a1, .l583_0
    fcvt.d.w fa5, zero
    feq.d a0, fs0, fa5
    beqz a0, .l583_1
    fmvh.x.d a0, fs0
    srai a0, a0, 31
    ori a0, a0, 1
    j .l583_0
.l583_1:
    li a0, 1
.l583_0:
    fli.d fa5, inf
    flt.d a1, fa0, fa5
    sw a0, 0(s0)
    beqz a1, .l583_2
    lui a0, %hi(.l583_3)
    fld fa5, %lo(.l583_3)(a0)
    flt.d a0, fa0, fa5
    beqz a0, .l583_4
    fcvt.d.w fa5, zero
    feq.d a0, fs0, fa5
    fli.d fs3, inf
    bnez a0, .l583_5
    fclass.d a0, fs0
    andi a0, a0, 102
    beqz a0, .l583_6
    fcvt.d.w fa1, zero
    call __lasm_log
.l583_6:
    fneg.d fs3, fa0
    j .l583_5
.l583_2:
    fmul.d fs3, fs0, fs0
    j .l583_5
.l583_4:
    lui a0, %hi(.l583_7)
    fld fa5, %lo(.l583_7)(a0)
    flt.d a0, fa5, fs0
    beqz a0, .l583_8
    fclass.d a0, fs0
    andi a0, a0, 96
    beqz a0, .l583_9
    fcvt.d.w fa1, zero
    fmv.d fa0, fs0
    call __lasm_log
    j .l583_10
.l583_8:
    fcvt.d.w fa5, zero
    flt.d a0, fs0, fa5
    beqz a0, .l583_11
    fround.d fa5, fs0, rdn
    feq.d a0, fa5, fs0
    beqz a0, .l583_12
    li a0, 1
    sw a0, 0(s0)
    fli.d fs3, inf
    j .l583_5
.l583_9:
    fcvt.d.w fa5, zero
    flt.d a1, fs0, fa5
    feq.d a0, fs0, fa5
    fli.d fa0, nan
    bnez a1, .l583_13
    fmv.d fa0, fs0
.l583_13:
    beqz a0, .l583_10
    fli.d fa5, inf
    fneg.d fa0, fa5
.l583_10:
    fli.d fa5, -1.0
    fadd.d fa5, fa0, fa5
    fmul.d fs3, fa5, fs0
    j .l583_5
.l583_11:
    fli.d fa5, 1.5
    flt.d a0, fs0, fa5
    fli.d fa5, -1.0
    bnez a0, .l583_14
    fli.d fa5, 2.0
    fneg.d fa5, fa5
.l583_14:
    lui a0, %hi(.l583_15)
    fld fa4, %lo(.l583_15)(a0)
    fadd.d fa5, fa5, fs0
    fabs.d fa3, fa5
    flt.d a0, fa3, fa4
    beqz a0, .l583_16
    lui a0, %hi(.l583_17)
    fld fa4, %lo(.l583_17)(a0)
    lui a0, %hi(.l583_18)
    fld fa3, %lo(.l583_18)(a0)
    fli.d fa2, 1.5
    flt.d a0, fs0, fa2
    fmul.d fa4, fa5, fa4
    fmul.d fa3, fa5, fa3
    fsub.d fa2, fa3, fa5
    fsub.d fa3, fa3, fa2
    lui a1, %hi(.l583_19)
    fld fa2, %lo(.l583_19)(a1)
    lui a1, %hi(.l583_20)
    fld fa1, %lo(.l583_20)(a1)
    fsub.d fa0, fa5, fa3
    fmul.d ft0, fa3, fa2
    fsub.d ft0, ft0, fa4
    fmul.d fa3, fa3, fa1
    fsub.d fa3, ft0, fa3
    fmul.d fa2, fa0, fa2
    lui a1, %hi(.l583_21)
    fld ft0, %lo(.l583_21)(a1)
    fadd.d fa3, fa2, fa3
    fmul.d fa2, fa0, fa1
    fsub.d fa3, fa3, fa2
    fmul.d fa2, fa5, ft0
    fadd.d fa3, fa3, fa2
    fmul.d fa2, fa5, fa5
    lui a1, %hi(.l583_22)
    fld fa1, %lo(.l583_22)(a1)
    lui a1, %hi(.l583_23)
    fld fa0, %lo(.l583_23)(a1)
    lui a1, %hi(.l583_24)
    fld ft0, %lo(.l583_24)(a1)
    fmul.d fa1, fa5, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa5, fa1
    fadd.d fa1, fa1, ft0
    lui a1, %hi(.l583_25)
    fld fa0, %lo(.l583_25)(a1)
    lui a1, %hi(.l583_26)
    fld ft0, %lo(.l583_26)(a1)
    fmul.d fa1, fa5, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa5, fa1
    fadd.d fa1, fa1, ft0
    fmul.d fa2, fa2, fa1
    fsub.d fa3, fa2, fa3
    fsub.d fs0, fa3, fa4
    beqz a0, .l583_27
    fmv.d fs3, fs0
    j .l583_5
.l583_16:
    lui a0, %hi(.l583_28)
    fld fs3, %lo(.l583_28)(a0)
    flt.d a0, fs0, fs3
    fcvt.d.w fa1, zero
    fli.d fs1, 1.0
    fmv.d fa0, fs0
    fmv.d fs2, fa1
    beqz a0, .l583_29
    lui a0, %hi(.l583_18)
    fld fa5, %lo(.l583_18)(a0)
    fli.d fa4, 1.0
    fcvt.d.w fs2, zero
    fmv.d fa0, fs0
    fmv.d fa1, fs2
.l583_30:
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
    bnez a0, .l583_30
.l583_29:
    call __lasm_stirling
    fle.d a0, fs3, fs0
    fmv.d fs3, fa0
    bnez a0, .l583_5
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
    j .l583_31
.l583_12:
    fmv.d fa0, fs0
    call rint
    fmv.d fs1, fa0
    fsub.d fs2, fs0, fa0
    fabs.d fa5, fs2
    fli.d fa4, 0.25
    flt.d a0, fa4, fa5
    beqz a0, .l583_32
    lui a0, %hi(.l583_33)
    fld fa4, %lo(.l583_33)(a0)
    lui a0, %hi(.l583_18)
    fld fa3, %lo(.l583_18)(a0)
    fli.d fa2, 0.5
    fsub.d fa5, fa2, fa5
    fmul.d fa4, fa5, fa4
    fmul.d fa3, fa5, fa3
    lui a0, %hi(.l583_34)
    fld fa2, %lo(.l583_34)(a0)
    fsub.d fa1, fa3, fa5
    fsub.d fa3, fa3, fa1
    fsub.d fa1, fa5, fa3
    fmul.d fa0, fa3, fa2
    lui a0, %hi(.l583_35)
    fld ft0, %lo(.l583_35)(a0)
    fsub.d fa0, fa0, fa4
    fmul.d fa2, fa1, fa2
    fadd.d fa2, fa0, fa2
    fmul.d fa3, fa3, ft0
    lui a0, %hi(.l583_36)
    fld fa0, %lo(.l583_36)(a0)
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
    j .l583_37
.l583_27:
    fcvt.d.w fs3, zero
    feq.d a0, fa5, fs3
    bnez a0, .l583_5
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
    j .l583_5
.l583_32:
    lui a0, %hi(.l583_33)
    fld fa4, %lo(.l583_33)(a0)
    lui a0, %hi(.l583_18)
    fld fa3, %lo(.l583_18)(a0)
    fmul.d fa4, fa5, fa4
    fmul.d fa3, fa5, fa3
    lui a0, %hi(.l583_34)
    fld fa2, %lo(.l583_34)(a0)
    fsub.d fa1, fa3, fa5
    fsub.d fa3, fa3, fa1
    fsub.d fa1, fa5, fa3
    fmul.d fa0, fa3, fa2
    lui a0, %hi(.l583_35)
    fld ft0, %lo(.l583_35)(a0)
    fsub.d fa0, fa0, fa4
    fmul.d fa2, fa1, fa2
    fadd.d fa2, fa0, fa2
    fmul.d fa3, fa3, ft0
    lui a0, %hi(.l583_36)
    fld fa0, %lo(.l583_36)(a0)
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
.l583_37:
    fli.d fa5, 0.5
    fmul.d fa5, fs1, fa5
    fround.d fa4, fa5, rdn
    fcvt.d.w fa3, zero
    flt.d a0, fs2, fa3
    feq.d a1, fa5, fa4
    fmv.d fa5, fa0
    bne a0, a1, .l583_38
    fneg.d fa5, fa0
.l583_38:
    flt.d a0, fa5, fa3
    neg a0, a0
    ori a0, a0, 1
    sw a0, 0(s0)
    fneg.d fa1, fs0
    fli.d fa4, 1.0
    fsub.d fa5, fa4, fs0
    fli.d fa2, -1.0
    fadd.d ft0, fa5, fa2
    lui a0, %hi(.l583_28)
    fld fa2, %lo(.l583_28)(a0)
    fsub.d fa1, fa1, ft0
    fsub.d ft0, ft0, fa5
    fadd.d ft0, ft0, fa4
    flt.d a0, fa5, fa2
    fadd.d fa1, fa1, ft0
    beqz a0, .l583_39
    lui a0, %hi(.l583_18)
    fld fa3, %lo(.l583_18)(a0)
    fli.d ft0, 1.0
    fcvt.d.w ft1, zero
.l583_40:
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
    bnez a0, .l583_40
    lui a0, %hi(.l583_33)
    fld fa3, %lo(.l583_33)(a0)
    fmul.d fa3, ft1, fa3
.l583_39:
    lui a0, %hi(.l583_33)
    fld fa2, %lo(.l583_33)(a0)
    lui a0, %hi(.l583_18)
    fld ft0, %lo(.l583_18)(a0)
    fmul.d fa2, fa4, fa2
    fmul.d ft1, fa4, ft0
    lui a0, %hi(.l583_34)
    fld ft2, %lo(.l583_34)(a0)
    fsub.d ft3, ft1, fa4
    fsub.d ft1, ft1, ft3
    fsub.d ft3, fa4, ft1
    fmul.d ft4, ft1, ft2
    lui a0, %hi(.l583_35)
    fld ft5, %lo(.l583_35)(a0)
    fsub.d ft4, ft4, fa2
    fmul.d ft2, ft3, ft2
    fadd.d ft2, ft4, ft2
    fmul.d ft1, ft1, ft5
    lui a0, %hi(.l583_36)
    fld ft4, %lo(.l583_36)(a0)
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
.l583_31:
    fadd.d fa5, fa3, fa5
    fadd.d fs3, fa4, fa5
.l583_5:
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
.l583_3:
    .quad 0x3c90000000000000
.l583_7:
    .quad 0x43b0000000000000
.l583_15:
    .quad 0x3f60000000000000
.l583_17:
    .quad 0x3fe2788cfc6fb619
.l583_18:
    .quad 0x41a0000002000000
.l583_19:
    .quad 0x3fe2788d00000000
.l583_20:
    .quad 0x3e3c824f38000000
.l583_21:
    .quad 0xbc56cb90701fbfab
.l583_22:
    .quad 0x3fc5b40cb100c306
.l583_23:
    .quad 0xbfca8b9c17aa6149
.l583_24:
    .quad 0x3fd151322ac7d848
.l583_25:
    .quad 0xbfd9a4d55beab2d7
.l583_26:
    .quad 0x3fea51a6625307d3
.l583_28:
    .quad 0x402e000000000000
.l583_33:
    .quad 0x400921fb54442d18
.l583_34:
    .quad 0x400921fb58000000
.l583_35:
    .quad 0x3e5dde9740000000
.l583_36:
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
    bnez a1, .l584_0
    fcvt.d.w fa4, zero
    feq.d a0, ft4, fa4
    beqz a0, .l584_1
    fmvh.x.d a0, ft4
    srai a0, a0, 31
    ori a0, a0, 1
    j .l584_0
.l584_1:
    li a0, 1
.l584_0:
    fli.d fa4, inf
    flt.d a1, fa5, fa4
    sw a0, 0(s0)
    beqz a1, .l584_2
    lui a0, %hi(.l584_3)
    fld fa4, %lo(.l584_3)(a0)
    flt.d a0, fa5, fa4
    beqz a0, .l584_4
    fcvt.d.w fa4, zero
    feq.d a0, ft4, fa4
    fli.d fa2, inf
    bnez a0, .l584_5
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    call log
    fmvp.d.x fa5, a0, a1
    fneg.d fa2, fa5
    j .l584_5
.l584_2:
    fmul.d fa2, ft4, ft4
    j .l584_5
.l584_4:
    lui a0, %hi(.l584_6)
    fld fa5, %lo(.l584_6)(a0)
    flt.d a0, fa5, ft4
    beqz a0, .l584_7
    fmv.x.w a0, ft4
    fmvh.x.d a1, ft4
    fsd ft4, 32(sp)
    call log
    fmvp.d.x fa5, a0, a1
    fli.d fa4, -1.0
    fadd.d fa5, fa5, fa4
    fld fa4, 32(sp)
    fmul.d fa2, fa5, fa4
    j .l584_5
.l584_7:
    fcvt.d.w fa5, zero
    flt.d a0, ft4, fa5
    beqz a0, .l584_8
    fround.d fa5, ft4, rdn
    feq.d a0, fa5, ft4
    beqz a0, .l584_9
    li a0, 1
    sw a0, 0(s0)
    fli.d fa2, inf
    j .l584_5
.l584_8:
    fli.d fa5, 1.5
    flt.d a0, ft4, fa5
    fli.d fa5, -1.0
    bnez a0, .l584_10
    fli.d fa5, 2.0
    fneg.d fa5, fa5
.l584_10:
    lui a0, %hi(.l584_11)
    fld fa4, %lo(.l584_11)(a0)
    fadd.d fa5, fa5, ft4
    fabs.d fa3, fa5
    flt.d a0, fa3, fa4
    beqz a0, .l584_12
    lui a0, %hi(.l584_13)
    fld fa4, %lo(.l584_13)(a0)
    lui a0, %hi(.l584_14)
    fld fa3, %lo(.l584_14)(a0)
    fli.d fa2, 1.5
    flt.d a0, ft4, fa2
    fmul.d fa4, fa5, fa4
    fmul.d fa3, fa5, fa3
    fsub.d fa2, fa3, fa5
    fsub.d fa3, fa3, fa2
    lui a1, %hi(.l584_15)
    fld fa2, %lo(.l584_15)(a1)
    lui a1, %hi(.l584_16)
    fld fa1, %lo(.l584_16)(a1)
    fsub.d fa0, fa5, fa3
    fmul.d ft0, fa3, fa2
    fsub.d ft0, ft0, fa4
    fmul.d fa3, fa3, fa1
    fsub.d fa3, ft0, fa3
    fmul.d fa2, fa0, fa2
    lui a1, %hi(.l584_17)
    fld ft0, %lo(.l584_17)(a1)
    fadd.d fa3, fa2, fa3
    fmul.d fa2, fa0, fa1
    fsub.d fa3, fa3, fa2
    fmul.d fa2, fa5, ft0
    fadd.d fa3, fa3, fa2
    fmul.d fa2, fa5, fa5
    lui a1, %hi(.l584_18)
    fld fa1, %lo(.l584_18)(a1)
    lui a1, %hi(.l584_19)
    fld fa0, %lo(.l584_19)(a1)
    lui a1, %hi(.l584_20)
    fld ft0, %lo(.l584_20)(a1)
    fmul.d fa1, fa5, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa5, fa1
    fadd.d fa1, fa1, ft0
    lui a1, %hi(.l584_21)
    fld fa0, %lo(.l584_21)(a1)
    lui a1, %hi(.l584_22)
    fld ft0, %lo(.l584_22)(a1)
    fmul.d fa1, fa5, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa5, fa1
    fadd.d fa1, fa1, ft0
    fmul.d fa2, fa2, fa1
    fsub.d fa3, fa2, fa3
    fsub.d fa1, fa3, fa4
    beqz a0, .l584_23
    fmv.d fa2, fa1
    j .l584_5
.l584_12:
    lui a0, %hi(.l584_24)
    fld ft5, %lo(.l584_24)(a0)
    flt.d a0, ft4, ft5
    fcvt.d.w ft6, zero
    fli.d ft7, 1.0
    fmv.d fa2, ft4
    fmv.d fa5, ft6
    beqz a0, .l584_25
    lui a0, %hi(.l584_14)
    fld fa4, %lo(.l584_14)(a0)
    fli.d fa3, 1.0
    fcvt.d.w fa5, zero
    fmv.d fa2, ft4
    fmv.d ft6, fa5
.l584_26:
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
    bnez a0, .l584_26
.l584_25:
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
    bnez a0, .l584_5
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
    j .l584_27
.l584_9:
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
    beqz a0, .l584_28
    lui a0, %hi(.l584_29)
    fld fa4, %lo(.l584_29)(a0)
    lui a0, %hi(.l584_14)
    fld fa3, %lo(.l584_14)(a0)
    fli.d fa2, 0.5
    fsub.d fa5, fa2, fa5
    fmul.d fa4, fa5, fa4
    fmul.d fa3, fa5, fa3
    lui a0, %hi(.l584_30)
    fld fa2, %lo(.l584_30)(a0)
    fsub.d fa1, fa3, fa5
    fsub.d fa3, fa3, fa1
    fsub.d fa1, fa5, fa3
    fmul.d fa0, fa3, fa2
    lui a0, %hi(.l584_31)
    fld ft0, %lo(.l584_31)(a0)
    fsub.d fa0, fa0, fa4
    fmul.d fa2, fa1, fa2
    fadd.d fa2, fa0, fa2
    fmul.d fa3, fa3, ft0
    lui a0, %hi(.l584_32)
    fld fa0, %lo(.l584_32)(a0)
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
    j .l584_33
.l584_23:
    fcvt.d.w fa2, zero
    feq.d a0, fa5, fa2
    bnez a0, .l584_5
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
    j .l584_5
.l584_28:
    lui a0, %hi(.l584_29)
    fld fa4, %lo(.l584_29)(a0)
    lui a0, %hi(.l584_14)
    fld fa3, %lo(.l584_14)(a0)
    fmul.d fa4, fa5, fa4
    fmul.d fa3, fa5, fa3
    lui a0, %hi(.l584_30)
    fld fa2, %lo(.l584_30)(a0)
    fsub.d fa1, fa3, fa5
    fsub.d fa3, fa3, fa1
    fsub.d fa1, fa5, fa3
    fmul.d fa0, fa3, fa2
    lui a0, %hi(.l584_31)
    fld ft0, %lo(.l584_31)(a0)
    fsub.d fa0, fa0, fa4
    fmul.d fa2, fa1, fa2
    fadd.d fa2, fa0, fa2
    fmul.d fa3, fa3, ft0
    lui a0, %hi(.l584_32)
    fld fa0, %lo(.l584_32)(a0)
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
.l584_33:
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
    bne a0, a1, .l584_34
    fneg.d fa4, fa5
.l584_34:
    flt.d a0, fa4, fa1
    neg a0, a0
    ori a0, a0, 1
    sw a0, 0(s0)
    fneg.d fa3, fa0
    fli.d fa2, 1.0
    fsub.d fa4, fa2, fa0
    fli.d fa0, -1.0
    fadd.d ft0, fa4, fa0
    lui a0, %hi(.l584_24)
    fld fa0, %lo(.l584_24)(a0)
    fsub.d fa3, fa3, ft0
    fsub.d ft0, ft0, fa4
    fadd.d ft0, ft0, fa2
    flt.d a0, fa4, fa0
    fadd.d fa3, fa3, ft0
    beqz a0, .l584_35
    lui a0, %hi(.l584_14)
    fld fa1, %lo(.l584_14)(a0)
    fli.d ft0, 1.0
    fcvt.d.w ft1, zero
.l584_36:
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
    bnez a0, .l584_36
    lui a0, %hi(.l584_29)
    fld fa1, %lo(.l584_29)(a0)
    fmul.d fa1, ft1, fa1
.l584_35:
    lui a0, %hi(.l584_29)
    fld fa0, %lo(.l584_29)(a0)
    lui a0, %hi(.l584_14)
    fld ft0, %lo(.l584_14)(a0)
    fmul.d fa0, fa2, fa0
    fmul.d ft1, fa2, ft0
    lui a0, %hi(.l584_30)
    fld ft2, %lo(.l584_30)(a0)
    fsub.d ft3, ft1, fa2
    fsub.d ft1, ft1, ft3
    fsub.d ft3, fa2, ft1
    fmul.d ft4, ft1, ft2
    lui a0, %hi(.l584_31)
    fld ft5, %lo(.l584_31)(a0)
    fsub.d ft4, ft4, fa0
    fmul.d ft2, ft3, ft2
    fadd.d ft2, ft4, ft2
    fmul.d ft1, ft1, ft5
    lui a0, %hi(.l584_32)
    fld ft4, %lo(.l584_32)(a0)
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
.l584_27:
    fadd.d fa2, fa5, fa4
.l584_5:
    fmv.x.w a0, fa2
    fmvh.x.d a1, fa2
    lw ra, 108(sp)
    lw s0, 104(sp)
    addi sp, sp, 112
    ret
    .section .rodata
    .balign 8
.l584_3:
    .quad 0x3c90000000000000
.l584_6:
    .quad 0x43b0000000000000
.l584_11:
    .quad 0x3f60000000000000
.l584_13:
    .quad 0x3fe2788cfc6fb619
.l584_14:
    .quad 0x41a0000002000000
.l584_15:
    .quad 0x3fe2788d00000000
.l584_16:
    .quad 0x3e3c824f38000000
.l584_17:
    .quad 0xbc56cb90701fbfab
.l584_18:
    .quad 0x3fc5b40cb100c306
.l584_19:
    .quad 0xbfca8b9c17aa6149
.l584_20:
    .quad 0x3fd151322ac7d848
.l584_21:
    .quad 0xbfd9a4d55beab2d7
.l584_22:
    .quad 0x3fea51a6625307d3
.l584_24:
    .quad 0x402e000000000000
.l584_29:
    .quad 0x400921fb54442d18
.l584_30:
    .quad 0x400921fb58000000
.l584_31:
    .quad 0x3e5dde9740000000
.l584_32:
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
    lui a2, %hi(.l587_0)
    fld fa5, %lo(.l587_0)(a2)
    fmv.d fs0, fa0
    flt.d a2, fa0, fa5
    mv s1, a1
    mv s0, a0
    beqz a2, .l587_1
    lui a0, %hi(.l587_2)
    fld fa5, %lo(.l587_2)(a0)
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
    beqz s0, .l587_3
    fmv.d ft5, fa0
    fmv.d fs2, fa0
.l587_3:
    fadd.d fa2, fa1, fa2
    fmul.d fa1, fa4, fa5
    fsub.d ft0, fa1, fa4
    fsub.d fa1, fa1, ft0
    lui a0, %hi(.l587_4)
    fld ft0, %lo(.l587_4)(a0)
    fsub.d ft1, fa4, fa1
    li a2, 2
    li a0, 90
    fmv.d fs4, ft4
    fmv.d fs1, ft5
    fmv.d fs3, ft4
    fmv.d ft2, ft4
    fmv.d ft3, ft4
.l587_5:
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
    beqz s0, .l587_6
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
.l587_6:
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
    beqz s1, .l587_7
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
.l587_7:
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
    bnez a2, .l587_8
    addi a2, a1, 1
    bne a1, a0, .l587_5
.l587_8:
    beqz s1, .l587_9
    fcvt.d.w fa1, zero
    call __lasm_log
    lui a0, %hi(.l587_10)
    fld fa5, %lo(.l587_10)(a0)
    fadd.d fa4, fa0, fa5
    fsub.d fa3, fa4, fa0
    fsub.d fa2, fa4, fa3
    lui a0, %hi(.l587_11)
    fld ft0, %lo(.l587_11)(a0)
    fsub.d fa2, fa0, fa2
    fsub.d fa5, fa5, fa3
    fadd.d fa5, fa5, fa2
    fadd.d fa3, fa1, ft0
    fadd.d fa3, fa3, fa5
    fadd.d fa2, fa4, fa3
    lui a0, %hi(.l587_2)
    fld fa5, %lo(.l587_2)(a0)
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
    beqz s0, .l587_12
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
.l587_12:
    fneg.d fa2, fs2
    fsub.d fa1, fa3, fs2
    fsub.d fa0, fa1, fa3
    fsub.d ft0, fa1, fa0
    fsub.d fa3, fa3, ft0
    fsub.d fa2, fa2, fa0
    fadd.d fa3, fa2, fa3
    fsub.d fa4, fa4, fs3
    fadd.d fa4, fa4, fa3
    lui a0, %hi(.l587_13)
    fld fa3, %lo(.l587_13)(a0)
    fadd.d fa2, fa1, fa4
    fsub.d fa1, fa1, fa2
    fadd.d fa4, fa4, fa1
    fdiv.d fa1, fa2, fa3
    fmul.d fa0, fa1, fa3
    fmul.d fa5, fa1, fa5
    fsub.d ft0, fa5, fa1
    fsub.d fa5, fa5, ft0
    lui a0, %hi(.l587_14)
    fld ft0, %lo(.l587_14)(a0)
    lui a0, %hi(.l587_15)
    fld ft1, %lo(.l587_15)(a0)
    fsub.d ft2, fa1, fa5
    fmul.d ft3, fa5, ft0
    fsub.d ft3, ft3, fa0
    fmul.d fa5, fa5, ft1
    fsub.d fa5, ft3, fa5
    fmul.d ft0, ft2, ft0
    fadd.d fa5, ft0, fa5
    fmul.d ft0, ft2, ft1
    fsub.d fa5, fa5, ft0
    lui a0, %hi(.l587_16)
    fld ft0, %lo(.l587_16)(a0)
    fsub.d fa2, fa2, fa0
    fsub.d fa5, fa2, fa5
    fadd.d fa5, fa4, fa5
    fmul.d fa4, fa1, ft0
    fadd.d fa5, fa5, fa4
    fdiv.d fa5, fa5, fa3
    fadd.d fs1, fa1, fa5
    j .l587_9
.l587_1:
    lui a0, %hi(.l587_17)
    fld fa5, %lo(.l587_17)(a0)
    flt.d a0, fs0, fa5
    fcvt.d.w fs1, zero
    fli.d fs2, 1.0
    beqz a0, .l587_18
    slli a0, s0, 2
    fcvt.d.w fa5, a0
    fcvt.d.w fs1, zero
    fli.d fa3, 1.0
    li a0, 1
    li a1, 8
    lui a2, %hi(.l587_19)
    fld fa4, %lo(.l587_19)(a2)
    li a2, 60
    li a3, 1
.l587_20:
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
    bnez a4, .l587_18
    flt.d a4, fa2, fa4
    bnez a4, .l587_18
    andi a4, a3, 2
    fmv.d fa2, fa3
    beqz a4, .l587_21
    fneg.d fa2, fa3
.l587_21:
    andi a4, a3, 1
    fcvt.d.w fa1, zero
    fneg.d fa1, fa1
    fmv.d fa0, fa2
    beqz a4, .l587_22
    fmv.d fa0, fa1
.l587_22:
    beqz a4, .l587_23
    fmv.d fa1, fa2
.l587_23:
    fadd.d fs2, fs2, fa0
    fadd.d fs1, fs1, fa1
    addi a3, a3, 1
    addi a0, a0, 2
    addi a1, a1, 8
    bne a3, a2, .l587_20
.l587_18:
    addi a0, sp, 16
    addi a1, sp, 8
    fmv.d fa0, fs0
    call sincos
    beqz s0, .l587_24
    fld fa4, 16(sp)
    fld fa3, 8(sp)
    fsub.d fa5, fa4, fa3
    fadd.d fa4, fa4, fa3
    fneg.d fa4, fa4
    beqz s1, .l587_25
.l587_26:
    fmul.d fa4, fs2, fa4
    fmul.d fa5, fs1, fa5
    fadd.d fa5, fa5, fa4
    j .l587_27
.l587_24:
    fld fa4, 8(sp)
    fld fa3, 16(sp)
    fadd.d fa5, fa4, fa3
    fsub.d fa4, fa3, fa4
    bnez s1, .l587_26
.l587_25:
    fmul.d fa5, fs2, fa5
    fmul.d fa4, fs1, fa4
    fsub.d fa5, fa5, fa4
.l587_27:
    lui a0, %hi(.l587_28)
    fld fa4, %lo(.l587_28)(a0)
    fmul.d fs1, fa5, fa4
    fmv.d fa0, fs0
    call sqrt
    fdiv.d fs1, fs1, fa0
.l587_9:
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
.l587_0:
    .quad 0x4039000000000000
.l587_2:
    .quad 0x41a0000002000000
.l587_4:
    .quad 0x3910000000000000
.l587_10:
    .quad 0x3fe2788cfc6fb619
.l587_11:
    .quad 0xbc56cb90701fbfab
.l587_13:
    .quad 0x3ff921fb54442d18
.l587_14:
    .quad 0x3ff921fb58000000
.l587_15:
    .quad 0x3e4dde9740000000
.l587_16:
    .quad 0xbc91a62633145c07
.l587_17:
    .quad 0x43b0000000000000
.l587_19:
    .quad 0x3c30000000000000
.l587_28:
    .quad 0x3fe20dd750429b6d
    .balign 4

__lasm_bessel.ilp32:
    addi sp, sp, -96
    sw ra, 92(sp)
    sw s0, 88(sp)
    sw s1, 84(sp)
    sw s2, 80(sp)
    sw s3, 76(sp)
    lui a4, %hi(.l588_0)
    fld fa5, %lo(.l588_0)(a4)
    fmvp.d.x fs4, a0, a1
    flt.d a0, fs4, fa5
    mv s1, a3
    mv s0, a2
    beqz a0, .l588_1
    lui a0, %hi(.l588_2)
    fld fa4, %lo(.l588_2)(a0)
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
    beqz s0, .l588_3
    fmv.d ft5, fa5
    fmv.d fs5, fa5
.l588_3:
    fadd.d fa1, fa0, fa1
    fmul.d fa0, fa3, fa4
    fsub.d ft0, fa0, fa3
    fsub.d fa0, fa0, ft0
    lui a0, %hi(.l588_4)
    fld ft0, %lo(.l588_4)(a0)
    fsub.d ft1, fa3, fa0
    li a2, 2
    li a0, 90
    fmv.d fs8, ft4
    fmv.d fs7, ft5
    fmv.d fs6, ft4
    fmv.d ft2, ft4
    fmv.d ft3, ft4
.l588_5:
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
    beqz s0, .l588_6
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
.l588_6:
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
    beqz s1, .l588_7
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
.l588_7:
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
    bnez a2, .l588_8
    addi a2, a1, 1
    bne a1, a0, .l588_5
.l588_8:
    beqz s1, .l588_9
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
    lui a0, %hi(.l588_10)
    fld fa4, %lo(.l588_10)(a0)
    fadd.d fa3, fa5, fa4
    fsub.d fa2, fa3, fa5
    fsub.d fa1, fa3, fa2
    fld fa0, 64(sp)
    lui a0, %hi(.l588_11)
    fld ft0, %lo(.l588_11)(a0)
    fsub.d fa5, fa5, fa1
    fsub.d fa4, fa4, fa2
    fadd.d fa5, fa4, fa5
    fadd.d fa4, fa0, ft0
    fadd.d fa4, fa4, fa5
    fadd.d fa2, fa3, fa4
    lui a0, %hi(.l588_2)
    fld fa5, %lo(.l588_2)(a0)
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
    beqz s0, .l588_12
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
    j .l588_13
.l588_1:
    lui a0, %hi(.l588_14)
    fld fa5, %lo(.l588_14)(a0)
    flt.d a0, fs4, fa5
    fcvt.d.w ft0, zero
    fli.d ft1, 1.0
    beqz a0, .l588_15
    slli a0, s0, 2
    fcvt.d.w fa5, a0
    fcvt.d.w ft0, zero
    fli.d fa3, 1.0
    li a0, 1
    li a1, 8
    lui a2, %hi(.l588_16)
    fld fa4, %lo(.l588_16)(a2)
    li a2, 60
    li a3, 1
.l588_17:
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
    bnez a4, .l588_15
    flt.d a4, fa2, fa4
    bnez a4, .l588_15
    andi a4, a3, 2
    fmv.d fa2, fa3
    beqz a4, .l588_18
    fneg.d fa2, fa3
.l588_18:
    andi a4, a3, 1
    fcvt.d.w fa1, zero
    fneg.d fa1, fa1
    fmv.d fa0, fa2
    beqz a4, .l588_19
    fmv.d fa0, fa1
.l588_19:
    beqz a4, .l588_20
    fmv.d fa1, fa2
.l588_20:
    fadd.d ft1, ft1, fa0
    fadd.d ft0, ft0, fa1
    addi a3, a3, 1
    addi a0, a0, 2
    addi a1, a1, 8
    bne a3, a2, .l588_17
.l588_15:
    fsd ft1, 24(sp)
    fsd ft0, 32(sp)
    fmv.x.w s2, fs4
    fmvh.x.d s3, fs4
    addi a2, sp, 48
    addi a3, sp, 40
    mv a0, s2
    mv a1, s3
    call sincos
    beqz s0, .l588_21
    fld fa4, 48(sp)
    fld fa3, 40(sp)
    fsub.d fa5, fa4, fa3
    fadd.d fa4, fa4, fa3
    fneg.d fa4, fa4
    j .l588_22
.l588_21:
    fld fa4, 40(sp)
    fld fa3, 48(sp)
    fadd.d fa5, fa4, fa3
    fsub.d fa4, fa3, fa4
.l588_22:
    fld fa3, 32(sp)
    fld fa2, 24(sp)
    beqz s1, .l588_23
    fmul.d fa4, fa2, fa4
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa4
    j .l588_24
.l588_23:
    fmul.d fa5, fa2, fa5
    fmul.d fa4, fa3, fa4
    fsub.d fa5, fa5, fa4
.l588_24:
    lui a0, %hi(.l588_25)
    fld fa4, %lo(.l588_25)(a0)
    fmul.d fa5, fa5, fa4
    fsd fa5, 32(sp)
    mv a0, s2
    mv a1, s3
    call sqrt
    fmvp.d.x fa5, a0, a1
    fld fa4, 32(sp)
    fdiv.d fs7, fa4, fa5
    j .l588_9
.l588_12:
    fld fa0, 32(sp)
    fld ft1, 24(sp)
.l588_13:
    fneg.d fa2, fa0
    fsub.d fa1, fa3, fa0
    fsub.d fa0, fa1, fa3
    fsub.d ft0, fa1, fa0
    fsub.d fa3, fa3, ft0
    fsub.d fa2, fa2, fa0
    fadd.d fa3, fa2, fa3
    fsub.d fa4, fa4, ft1
    fadd.d fa4, fa4, fa3
    lui a0, %hi(.l588_26)
    fld fa3, %lo(.l588_26)(a0)
    fadd.d fa2, fa1, fa4
    fsub.d fa1, fa1, fa2
    fadd.d fa4, fa4, fa1
    fdiv.d fa1, fa2, fa3
    fmul.d fa0, fa1, fa3
    fmul.d fa5, fa1, fa5
    fsub.d ft0, fa5, fa1
    fsub.d fa5, fa5, ft0
    lui a0, %hi(.l588_27)
    fld ft0, %lo(.l588_27)(a0)
    lui a0, %hi(.l588_28)
    fld ft1, %lo(.l588_28)(a0)
    fsub.d ft2, fa1, fa5
    fmul.d ft3, fa5, ft0
    fsub.d ft3, ft3, fa0
    fmul.d fa5, fa5, ft1
    fsub.d fa5, ft3, fa5
    fmul.d ft0, ft2, ft0
    fadd.d fa5, ft0, fa5
    fmul.d ft0, ft2, ft1
    fsub.d fa5, fa5, ft0
    lui a0, %hi(.l588_29)
    fld ft0, %lo(.l588_29)(a0)
    fsub.d fa2, fa2, fa0
    fsub.d fa5, fa2, fa5
    fadd.d fa5, fa4, fa5
    fmul.d fa4, fa1, ft0
    fadd.d fa5, fa5, fa4
    fdiv.d fa5, fa5, fa3
    fadd.d fs7, fa1, fa5
.l588_9:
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
.l588_0:
    .quad 0x4039000000000000
.l588_2:
    .quad 0x41a0000002000000
.l588_4:
    .quad 0x3910000000000000
.l588_10:
    .quad 0x3fe2788cfc6fb619
.l588_11:
    .quad 0xbc56cb90701fbfab
.l588_14:
    .quad 0x43b0000000000000
.l588_16:
    .quad 0x3c30000000000000
.l588_25:
    .quad 0x3fe20dd750429b6d
.l588_26:
    .quad 0x3ff921fb54442d18
.l588_27:
    .quad 0x3ff921fb58000000
.l588_28:
    .quad 0x3e4dde9740000000
.l588_29:
    .quad 0xbc91a62633145c07
    .balign 4

j0:
    fabs.d fa5, fa0
    fli.d fa4, inf
    flt.d a0, fa5, fa4
    beqz a0, .l589_0
    fmv.d fa0, fa5
    li a0, 0
    li a1, 0
    tail __lasm_bessel
.l589_0:
    feq.d a0, fa0, fa0
    fcvt.d.w fa5, zero
    bnez a0, .l589_1
    fmv.d fa5, fa0
.l589_1:
    fmv.d fa0, fa5
    ret

j0.ilp32:
    fmvp.d.x fa5, a0, a1
    fabs.d fa4, fa5
    fli.d fa3, inf
    flt.d a0, fa4, fa3
    beqz a0, .l590_0
    fmv.x.w a0, fa4
    fmvh.x.d a1, fa4
    li a2, 0
    li a3, 0
    tail __lasm_bessel
.l590_0:
    feq.d a0, fa5, fa5
    fcvt.d.w fa4, zero
    bnez a0, .l590_1
    fmv.d fa4, fa5
.l590_1:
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
    beqz a0, .l591_0
    lui a0, %hi(.l591_1)
    fld fa5, %lo(.l591_1)(a0)
    flt.d a0, fa0, fa5
    beqz a0, .l591_2
    fli.d fa5, 0.5
    fmul.d fs0, fs0, fa5
    j .l591_3
.l591_0:
    feq.d a0, fs0, fs0
    beqz a0, .l591_3
    fcvt.d.w fa5, zero
    fsgnj.d fa0, fa5, fs0
    j .l591_4
.l591_2:
    li a0, 1
    li a1, 0
    call __lasm_bessel
    fcvt.d.w fa5, zero
    flt.d a0, fs0, fa5
    fmv.d fs0, fa0
    beqz a0, .l591_3
    fneg.d fs0, fs0
.l591_3:
    fmv.d fa0, fs0
.l591_4:
    lw ra, 12(sp)
    fld fs0, 0(sp)
    addi sp, sp, 16
    ret
    .section .rodata
    .balign 8
.l591_1:
    .quad 0x3e40000000000000
    .balign 4

j1.ilp32:
    fmvp.d.x fa3, a0, a1
    fabs.d fa5, fa3
    fli.d fa4, inf
    flt.d a0, fa5, fa4
    beqz a0, .l592_0
    lui a0, %hi(.l592_1)
    fld fa4, %lo(.l592_1)(a0)
    flt.d a0, fa5, fa4
    beqz a0, .l592_2
    fli.d fa5, 0.5
    fmul.d fa3, fa3, fa5
    j .l592_3
.l592_0:
    feq.d a0, fa3, fa3
    beqz a0, .l592_3
    fcvt.d.w fa5, zero
    fsgnj.d fa5, fa5, fa3
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
.l592_2:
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
    beqz a2, .l592_4
    fneg.d fa5, fa5
.l592_4:
    fmv.d fa3, fa5
.l592_3:
    fmv.x.w a0, fa3
    fmvh.x.d a1, fa3
    ret
    .section .rodata
    .balign 8
.l592_1:
    .quad 0x3e40000000000000
    .balign 4

y0:
    fclass.d a0, fa0
    andi a0, a0, 96
    beqz a0, .l593_0
    li a1, 1
    li a0, 0
    tail __lasm_bessel
.l593_0:
    fcvt.d.w fa5, zero
    feq.d a0, fa0, fa5
    fli.d fa5, inf
    beqz a0, .l593_1
    fneg.d fa5, fa5
    j .l593_2
.l593_1:
    feq.d a0, fa0, fa5
    fcvt.d.w fa5, zero
    bnez a0, .l593_2
    fcvt.d.w fa5, zero
    flt.d a0, fa0, fa5
    fli.d fa5, nan
    bnez a0, .l593_2
    fmv.d fa5, fa0
.l593_2:
    fmv.d fa0, fa5
    ret

y0.ilp32:
    fmvp.d.x fa5, a0, a1
    fclass.d a0, fa5
    andi a0, a0, 96
    beqz a0, .l594_0
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    li a3, 1
    li a2, 0
    tail __lasm_bessel
.l594_0:
    fcvt.d.w fa4, zero
    feq.d a0, fa5, fa4
    fli.d fa4, inf
    beqz a0, .l594_1
    fneg.d fa4, fa4
    j .l594_2
.l594_1:
    feq.d a0, fa5, fa4
    fcvt.d.w fa4, zero
    bnez a0, .l594_2
    fcvt.d.w fa4, zero
    flt.d a0, fa5, fa4
    fli.d fa4, nan
    bnez a0, .l594_2
    fmv.d fa4, fa5
.l594_2:
    fmv.x.w a0, fa4
    fmvh.x.d a1, fa4
    ret

y1:
    fclass.d a0, fa0
    andi a0, a0, 96
    beqz a0, .l595_0
    lui a0, %hi(.l595_1)
    fld fa5, %lo(.l595_1)(a0)
    flt.d a0, fa0, fa5
    beqz a0, .l595_2
    lui a0, %hi(.l595_3)
    fld fa5, %lo(.l595_3)(a0)
    fmul.d fa5, fa0, fa5
    fli.d fa4, -1.0
    fdiv.d fa5, fa4, fa5
    j .l595_4
.l595_0:
    fcvt.d.w fa5, zero
    feq.d a0, fa0, fa5
    fli.d fa5, inf
    beqz a0, .l595_5
    fneg.d fa5, fa5
    j .l595_4
.l595_2:
    li a0, 1
    li a1, 1
    tail __lasm_bessel
.l595_5:
    feq.d a0, fa0, fa5
    fcvt.d.w fa5, zero
    bnez a0, .l595_4
    fcvt.d.w fa5, zero
    flt.d a0, fa0, fa5
    fli.d fa5, nan
    bnez a0, .l595_4
    fmv.d fa5, fa0
.l595_4:
    fmv.d fa0, fa5
    ret
    .section .rodata
    .balign 8
.l595_1:
    .quad 0x3c90000000000000
.l595_3:
    .quad 0x3ff921fb54442d18
    .balign 4

y1.ilp32:
    fmvp.d.x fa5, a0, a1
    fclass.d a0, fa5
    andi a0, a0, 96
    beqz a0, .l596_0
    lui a0, %hi(.l596_1)
    fld fa4, %lo(.l596_1)(a0)
    flt.d a0, fa5, fa4
    beqz a0, .l596_2
    lui a0, %hi(.l596_3)
    fld fa4, %lo(.l596_3)(a0)
    fmul.d fa5, fa5, fa4
    fli.d fa4, -1.0
    fdiv.d fa4, fa4, fa5
    j .l596_4
.l596_0:
    fcvt.d.w fa4, zero
    feq.d a0, fa5, fa4
    fli.d fa4, inf
    beqz a0, .l596_5
    fneg.d fa4, fa4
    j .l596_4
.l596_2:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    li a2, 1
    li a3, 1
    tail __lasm_bessel
.l596_5:
    feq.d a0, fa5, fa4
    fcvt.d.w fa4, zero
    bnez a0, .l596_4
    fcvt.d.w fa4, zero
    flt.d a0, fa5, fa4
    fli.d fa4, nan
    bnez a0, .l596_4
    fmv.d fa4, fa5
.l596_4:
    fmv.x.w a0, fa4
    fmvh.x.d a1, fa4
    ret
    .section .rodata
    .balign 8
.l596_1:
    .quad 0x3c90000000000000
.l596_3:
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
    beqz a1, .l597_0
    bltz a0, .l597_1
    fmv.d fs0, fa0
    j .l597_2
.l597_1:
    fneg.d fs0, fa0
.l597_2:
    srai a2, a0, 31
    xor s0, a0, a2
    sub s0, s0, a2
    li a2, 1
    bltu a2, s0, .l597_3
    beqz a0, .l597_4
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
.l597_3:
    fclass.d a0, fa0
    andi a0, a0, 153
    beqz a0, .l597_5
    andi s0, s0, 1
    fcvt.d.w fa0, zero
    beqz s0, .l597_0
    fsgnj.d fa0, fa0, fs0
    j .l597_0
.l597_5:
    fabs.d fs1, fa0
    fcvt.d.w fa5, s0
    fle.d a0, fa5, fs1
    bnez a0, .l597_6
    lui a0, %hi(.l597_7)
    fld fa4, %lo(.l597_7)(a0)
    fli.d fa3, 2.0
    fdiv.d fs2, fa3, fs1
    fmul.d fa0, fa5, fa4
    call sqrt
    fadd.d fa5, fa0, fa0
    fcvt.w.d a0, fa5, rtz
    add a0, s0, a0
    addi a1, a0, 60
    fcvt.d.w fs3, zero
    blt a1, s0, .l597_8
    addi a0, a0, 61
    fcvt.d.w fs3, zero
    fli.d fa5, 1.0
.l597_9:
    addi a0, a0, -1
    fcvt.d.w fa4, a0
    fmul.d fa4, fs2, fa4
    fsub.d fa4, fa4, fs3
    fdiv.d fs3, fa5, fa4
    blt s0, a0, .l597_9
.l597_8:
    addi a0, s0, 1
    fli.d fa5, 1.0
    lui a1, %hi(.l597_10)
    fld fa4, %lo(.l597_10)(a1)
    lui a1, %hi(.l597_11)
    fld fa3, %lo(.l597_11)(a1)
    lui a1, %hi(.l597_12)
    fld fa2, %lo(.l597_12)(a1)
    fcvt.d.w fs4, zero
    li a1, 2
    fli.d fs5, 1.0
    fmv.d fs6, fs3
.l597_13:
    addi a2, a0, -2
    fcvt.d.w fa1, a2
    fmul.d fa1, fs2, fa1
    fmul.d fa1, fs5, fa1
    fsub.d fa1, fa1, fs6
    flt.d a2, fa4, fa1
    flt.d a3, fa1, fa3
    or a2, a2, a3
    bnez a2, .l597_14
    fmv.d fs6, fs5
    fmv.d fs5, fa1
    j .l597_15
.l597_14:
    fmul.d fs6, fs5, fa2
    fmul.d fs5, fa1, fa2
    fadd.d fs4, fs4, fa5
.l597_15:
    addi a0, a0, -1
    blt a1, a0, .l597_13
    fmv.d fa0, fs1
    li a0, 0
    li a1, 0
    call __lasm_bessel
    lui a0, %hi(.l597_16)
    fld fa5, %lo(.l597_16)(a0)
    flt.d a0, fs1, fa5
    fmv.d fs2, fa0
    beqz a0, .l597_17
    fli.d fa5, 0.5
    fmul.d fa0, fs1, fa5
    j .l597_18
.l597_4:
    fabs.d fa5, fa0
    fli.d fa4, inf
    flt.d a0, fa5, fa4
    beqz a0, .l597_19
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
.l597_6:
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
.l597_20:
    fmv.d fa5, fa0
    fcvt.d.w fa4, a1
    fdiv.d fa4, fa4, fs1
    fmul.d fa4, fa0, fa4
    fsub.d fa0, fa4, fs2
    addi a0, a0, -1
    addi a1, a1, 2
    fmv.d fs2, fa5
    bnez a0, .l597_20
.l597_21:
    fcvt.d.w fa5, zero
    flt.d a0, fs0, fa5
    and a0, s0, a0
    beqz a0, .l597_0
    fneg.d fa0, fa0
    j .l597_0
.l597_19:
    fcvt.d.w fa5, zero
    bnez a1, .l597_22
    fmv.d fa5, fa0
.l597_22:
    fmv.d fa0, fa5
.l597_0:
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
.l597_17:
    li a0, 1
    fmv.d fa0, fs1
    li a1, 0
    call __lasm_bessel
.l597_18:
    fabs.d fa5, fs2
    fabs.d fa4, fa0
    fle.d a0, fa4, fa5
    bnez a0, .l597_23
    fdiv.d fa5, fa0, fs6
    j .l597_24
.l597_23:
    fdiv.d fa5, fs2, fs5
.l597_24:
    fcvt.d.w fa4, zero
    flt.d a0, fa4, fs4
    fmul.d fa0, fs3, fa5
    beqz a0, .l597_21
    fcvt.d.w fa5, zero
    feq.d a0, fa0, fa5
    bnez a0, .l597_21
    lui a0, %hi(.l597_12)
    fld fa5, %lo(.l597_12)(a0)
    fli.d fa4, -1.0
.l597_25:
    fadd.d fs4, fs4, fa4
    fcvt.d.w fa3, zero
    flt.d a0, fa3, fs4
    fmul.d fa0, fa0, fa5
    beqz a0, .l597_21
    fcvt.d.w fa3, zero
    feq.d a0, fa0, fa3
    beqz a0, .l597_25
    j .l597_21
    .section .rodata
    .balign 8
.l597_7:
    .quad 0x4044000000000000
.l597_10:
    .quad 0x52b0000000000000
.l597_11:
    .quad 0xd2b0000000000000
.l597_12:
    .quad 0x2d30000000000000
.l597_16:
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
    beqz a1, .l598_0
    bltz a0, .l598_1
    fmv.d fa4, fa5
    j .l598_2
.l598_1:
    fneg.d fa4, fa5
.l598_2:
    srai a2, a0, 31
    xor a3, a0, a2
    sub s2, a3, a2
    li a2, 1
    bltu a2, s2, .l598_3
    beqz a0, .l598_4
    fmv.x.w a0, fa4
    fmvh.x.d a1, fa4
    lw ra, 60(sp)
    lw s0, 56(sp)
    lw s1, 52(sp)
    lw s2, 48(sp)
    addi sp, sp, 64
    tail j1
.l598_3:
    fclass.d a0, fa5
    andi a0, a0, 153
    beqz a0, .l598_5
    andi a0, s2, 1
    fcvt.d.w fa5, zero
    beqz a0, .l598_0
    fsgnj.d fa5, fa5, fa4
    j .l598_0
.l598_5:
    fsd fa4, 32(sp)
    fabs.d fa2, fa5
    fcvt.d.w fa5, s2
    fle.d a0, fa5, fa2
    fsd fa2, 40(sp)
    bnez a0, .l598_6
    lui a0, %hi(.l598_7)
    fld fa4, %lo(.l598_7)(a0)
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
    blt a1, s2, .l598_8
    addi a0, a0, 61
    fcvt.d.w fa1, zero
    fli.d fa5, 1.0
.l598_9:
    addi a0, a0, -1
    fcvt.d.w fa4, a0
    fmul.d fa4, ft0, fa4
    fsub.d fa4, fa4, fa1
    fdiv.d fa1, fa5, fa4
    blt s2, a0, .l598_9
.l598_8:
    addi a0, s2, 1
    fli.d fa5, 1.0
    lui a1, %hi(.l598_10)
    fld fa4, %lo(.l598_10)(a1)
    lui a1, %hi(.l598_11)
    fld fa3, %lo(.l598_11)(a1)
    lui a1, %hi(.l598_12)
    fld fa2, %lo(.l598_12)(a1)
    fcvt.d.w fa0, zero
    li a1, 2
    fli.d ft1, 1.0
    fsd fa1, 24(sp)
    fmv.d ft2, fa1
.l598_13:
    addi a2, a0, -2
    fcvt.d.w fa1, a2
    fmul.d fa1, ft0, fa1
    fmul.d fa1, ft1, fa1
    fsub.d fa1, fa1, ft2
    flt.d a2, fa4, fa1
    flt.d a3, fa1, fa3
    or a2, a2, a3
    bnez a2, .l598_14
    fmv.d ft2, ft1
    fmv.d ft1, fa1
    j .l598_15
.l598_14:
    fmul.d ft2, ft1, fa2
    fmul.d ft1, fa1, fa2
    fadd.d fa0, fa0, fa5
.l598_15:
    addi a0, a0, -1
    blt a1, a0, .l598_13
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
    lui a2, %hi(.l598_16)
    fld fa5, %lo(.l598_16)(a2)
    flt.d a2, fa4, fa5
    fmvp.d.x fa0, a0, a1
    beqz a2, .l598_17
    fli.d fa5, 0.5
    fmul.d fa5, fa4, fa5
    j .l598_18
.l598_4:
    fabs.d fa4, fa5
    fli.d fa3, inf
    flt.d a0, fa4, fa3
    beqz a0, .l598_19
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
.l598_6:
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
.l598_20:
    fmv.d fa4, fa5
    fcvt.d.w fa5, a1
    fdiv.d fa5, fa5, fa3
    fmul.d fa5, fa4, fa5
    fsub.d fa5, fa5, fa2
    addi a0, a0, -1
    addi a1, a1, 2
    fmv.d fa2, fa4
    bnez a0, .l598_20
.l598_21:
    fcvt.d.w fa4, zero
    fld fa3, 32(sp)
    flt.d a0, fa3, fa4
    and a0, s2, a0
    beqz a0, .l598_0
    fneg.d fa5, fa5
    j .l598_0
.l598_19:
    fcvt.d.w fa4, zero
    bnez a1, .l598_22
    fmv.d fa4, fa5
.l598_22:
    fmv.d fa5, fa4
.l598_0:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    lw ra, 60(sp)
    lw s0, 56(sp)
    lw s1, 52(sp)
    lw s2, 48(sp)
    addi sp, sp, 64
    ret
.l598_17:
    li a2, 1
    mv a0, s0
    mv a1, s1
    li a3, 0
    fsd fa0, 40(sp)
    call __lasm_bessel
    fld fa0, 40(sp)
    fmvp.d.x fa5, a0, a1
.l598_18:
    fabs.d fa4, fa0
    fabs.d fa3, fa5
    fle.d a0, fa3, fa4
    fld fa3, 24(sp)
    fld fa1, 16(sp)
    fld fa4, 8(sp)
    fld fa2, 0(sp)
    bnez a0, .l598_23
    fdiv.d fa5, fa5, fa2
    j .l598_24
.l598_23:
    fdiv.d fa5, fa0, fa4
.l598_24:
    fcvt.d.w fa4, zero
    flt.d a0, fa4, fa1
    fmul.d fa5, fa3, fa5
    beqz a0, .l598_21
    fcvt.d.w fa4, zero
    feq.d a0, fa5, fa4
    bnez a0, .l598_21
    lui a0, %hi(.l598_12)
    fld fa4, %lo(.l598_12)(a0)
    fli.d fa3, -1.0
.l598_25:
    fadd.d fa1, fa1, fa3
    fcvt.d.w fa2, zero
    flt.d a0, fa2, fa1
    fmul.d fa5, fa5, fa4
    beqz a0, .l598_21
    fcvt.d.w fa2, zero
    feq.d a0, fa5, fa2
    beqz a0, .l598_25
    j .l598_21
    .section .rodata
    .balign 8
.l598_7:
    .quad 0x4044000000000000
.l598_10:
    .quad 0x52b0000000000000
.l598_11:
    .quad 0xd2b0000000000000
.l598_12:
    .quad 0x2d30000000000000
.l598_16:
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
    beqz a1, .l599_0
    fmv.d fa0, fs0
    call y0
    fmv.d fs1, fa0
    fmv.d fa0, fs0
    call y1
    beqz s0, .l599_1
    srai a0, s0, 31
    xor s0, s0, a0
    sub a0, s0, a0
    li a1, 2
    bltu a0, a1, .l599_2
    fli.d fa5, inf
    fneg.d fa5, fa5
    flt.d a1, fa5, fa0
    beqz a1, .l599_2
    li a1, 2
    li a2, 2
.l599_3:
    fmv.d fa4, fs1
    fmv.d fs1, fa0
    fcvt.d.w fa3, a1
    fdiv.d fa3, fa3, fs0
    fmul.d fa3, fa0, fa3
    fsub.d fa0, fa3, fa4
    bgeu a2, a0, .l599_2
    addi a2, a2, 1
    flt.d a3, fa5, fa0
    addi a1, a1, 2
    bnez a3, .l599_3
.l599_2:
    lui a0, 524288
    addi a0, a0, 1
    bne s1, a0, .l599_4
    fneg.d fa0, fa0
.l599_4:
    fmv.d fs1, fa0
    j .l599_1
.l599_0:
    fcvt.d.w fa5, zero
    feq.d a0, fs0, fa5
    fli.d fa5, inf
    beqz a0, .l599_5
    fneg.d fs1, fa5
    j .l599_6
.l599_5:
    feq.d a0, fs0, fa5
    fcvt.d.w fs1, zero
    bnez a0, .l599_6
    fcvt.d.w fa5, zero
    flt.d a0, fs0, fa5
    fli.d fs1, nan
    bnez a0, .l599_6
    fmv.d fs1, fs0
.l599_6:
    fcvt.d.w fa5, zero
    feq.d a0, fs0, fa5
    lui a1, 524288
    addi a1, a1, 1
    xor a1, s1, a1
    seqz a1, a1
    and a0, a0, a1
    beqz a0, .l599_1
    fneg.d fs1, fs1
.l599_1:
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
    beqz a1, .l600_0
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
    beqz s0, .l600_1
    srai a2, s0, 31
    xor s0, s0, a2
    sub a2, s0, a2
    li a3, 2
    fmvp.d.x fa5, a0, a1
    bltu a2, a3, .l600_2
    fli.d fa4, inf
    fneg.d fa4, fa4
    flt.d a0, fa4, fa5
    beqz a0, .l600_2
    li a0, 2
    li a1, 2
    fld fa2, 8(sp)
    fld fa1, 16(sp)
.l600_3:
    fmv.d fa3, fa1
    fmv.d fa1, fa5
    fcvt.d.w fa5, a0
    fdiv.d fa5, fa5, fa2
    fmul.d fa5, fa1, fa5
    fsub.d fa5, fa5, fa3
    bgeu a1, a2, .l600_2
    addi a1, a1, 1
    flt.d a3, fa4, fa5
    addi a0, a0, 2
    bnez a3, .l600_3
.l600_2:
    lui a0, 524288
    addi a0, a0, 1
    bne s3, a0, .l600_4
    fneg.d fa5, fa5
.l600_4:
    fmv.d fa3, fa5
    j .l600_5
.l600_0:
    fcvt.d.w fa5, zero
    feq.d a0, fa4, fa5
    fli.d fa5, inf
    beqz a0, .l600_6
    fneg.d fa3, fa5
    j .l600_7
.l600_1:
    fld fa3, 16(sp)
    j .l600_5
.l600_6:
    feq.d a0, fa4, fa5
    fcvt.d.w fa3, zero
    bnez a0, .l600_7
    fcvt.d.w fa5, zero
    flt.d a0, fa4, fa5
    fli.d fa3, nan
    bnez a0, .l600_7
    fmv.d fa3, fa4
.l600_7:
    fcvt.d.w fa5, zero
    feq.d a0, fa4, fa5
    lui a1, 524288
    addi a1, a1, 1
    xor a1, s3, a1
    seqz a1, a1
    and a0, a0, a1
    beqz a0, .l600_5
    fneg.d fa3, fa3
.l600_5:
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
    bgez a0, .l613_0
    addi sp, sp, -16
    sw ra, 12(sp)
    fcvt.d.w fa1, zero
    fmv.d fa0, fa5
    call __lasm_log
    lw ra, 12(sp)
    addi sp, sp, 16
    j .l613_1
.l613_0:
    fmv.w.x fa4, zero
    feq.s a0, fa0, fa4
    flt.s a1, fa0, fa4
    fli.d fa0, nan
    bnez a1, .l613_2
    fmv.d fa0, fa5
.l613_2:
    beqz a0, .l613_1
    fli.d fa5, inf
    fneg.d fa0, fa5
.l613_1:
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
    beqz a0, .l655_0
    addi sp, sp, -16
    sw ra, 12(sp)
    li a0, 0
    li a1, 0
    call __lasm_bessel
    lw ra, 12(sp)
    addi sp, sp, 16
    j .l655_1
.l655_0:
    feq.s a0, fa5, fa5
    fcvt.d.w fa0, zero
    bnez a0, .l655_1
    fmv.d fa0, fa4
.l655_1:
    fcvt.s.d fa0, fa0
    ret

j0f.ilp32:
    fmv.w.x fa3, a0
    fcvt.d.s fa5, fa3
    fabs.d fa4, fa5
    fli.d fa2, inf
    flt.d a0, fa4, fa2
    beqz a0, .l656_0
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
    j .l656_1
.l656_0:
    feq.s a0, fa3, fa3
    fcvt.d.w fa4, zero
    bnez a0, .l656_1
    fmv.d fa4, fa5
.l656_1:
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
    bnez a0, .l685_0
    feq.d a0, fa4, fa4
    bnez a0, .l685_0
    feq.d a0, fa0, fa0
    fsub.d ft4, fa0, fa0
    feq.d a1, ft4, ft4
    xori a1, a1, 1
    and a0, a0, a1
    feq.d a1, fa1, fa1
    beqz a0, .l685_1
    fsub.d ft4, fa1, fa1
    j .l685_2
.l685_1:
    li a2, 1
    beqz a1, .l685_3
    fsub.d ft4, fa1, fa1
    feq.d a3, ft4, ft4
    bnez a3, .l685_3
.l685_2:
    feq.d a2, ft4, ft4
    xori a2, a2, 1
    and a1, a1, a2
    feq.d a2, fa2, fa2
    fcvt.d.w ft6, zero
    bnez a2, .l685_4
    fsgnj.d fa2, ft6, fa2
.l685_4:
    fcvt.d.wu ft4, a0
    feq.d a0, fa3, fa3
    fcvt.d.wu ft5, a1
    bnez a0, .l685_5
    fsgnj.d fa3, ft6, fa3
.l685_5:
    li a2, 0
    fsgnj.d fa0, ft4, fa0
    fsgnj.d fa1, ft5, fa1
.l685_3:
    feq.d a0, fa2, fa2
    fsub.d ft4, fa2, fa2
    feq.d a1, fa3, fa3
    feq.d a3, ft4, ft4
    beqz a0, .l685_6
    bnez a3, .l685_6
    fsub.d ft4, fa3, fa3
    j .l685_7
.l685_6:
    beqz a1, .l685_8
    fsub.d ft4, fa3, fa3
    feq.d a4, ft4, ft4
    bnez a4, .l685_8
.l685_7:
    fcvt.d.w fa4, zero
    xori a2, a3, 1
    fmv.d fa5, fa4
    beqz a1, .l685_9
    feq.d a1, ft4, ft4
    xori a1, a1, 1
    fcvt.d.w fa5, a1
.l685_9:
    feq.d a1, fa0, fa0
    and a0, a0, a2
    bnez a1, .l685_10
    fsgnj.d fa0, fa4, fa0
.l685_10:
    feq.d a1, fa1, fa1
    fcvt.d.w ft0, a0
    bnez a1, .l685_11
    fsgnj.d fa1, fa4, fa1
.l685_11:
    fsgnj.d fa2, ft0, fa2
.l685_12:
    fsgnj.d fa3, fa5, fa3
.l685_13:
    fmul.d fa5, fa2, fa0
    fmul.d fa4, fa3, fa1
    fsub.d fa5, fa5, fa4
    fli.d fa4, inf
    fmul.d fa5, fa5, fa4
    fmul.d fa3, fa3, fa0
    fmul.d fa2, fa2, fa1
    fadd.d fa3, fa2, fa3
    fmul.d fa4, fa3, fa4
.l685_0:
    fmv.d fa0, fa5
    fmv.d fa1, fa4
    ret
.l685_8:
    beqz a2, .l685_13
    feq.d a2, ft3, ft3
    beqz a2, .l685_14
    fsub.d ft3, ft3, ft3
    feq.d a2, ft3, ft3
    beqz a2, .l685_15
.l685_14:
    feq.d a2, ft2, ft2
    beqz a2, .l685_16
    fsub.d ft2, ft2, ft2
    feq.d a2, ft2, ft2
    beqz a2, .l685_15
.l685_16:
    feq.d a2, ft1, ft1
    beqz a2, .l685_17
    fsub.d ft1, ft1, ft1
    feq.d a2, ft1, ft1
    beqz a2, .l685_15
.l685_17:
    feq.d a2, ft0, ft0
    beqz a2, .l685_0
    fsub.d ft0, ft0, ft0
    feq.d a2, ft0, ft0
    bnez a2, .l685_0
.l685_15:
    feq.d a2, fa0, fa0
    fcvt.d.w fa5, zero
    bnez a2, .l685_18
    fsgnj.d fa0, fa5, fa0
.l685_18:
    feq.d a2, fa1, fa1
    beqz a2, .l685_19
    beqz a0, .l685_20
.l685_21:
    beqz a1, .l685_12
    j .l685_13
.l685_19:
    fsgnj.d fa1, fa5, fa1
    bnez a0, .l685_21
.l685_20:
    fsgnj.d fa2, fa5, fa2
    beqz a1, .l685_12
    j .l685_13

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
    bnez a1, .l686_0
    feq.d a1, fa0, fa0
    bnez a1, .l686_0
    feq.d a1, fa2, fa2
    fsub.d ft4, fa2, fa2
    feq.d a2, ft4, ft4
    xori a2, a2, 1
    and a1, a1, a2
    feq.d a2, fa4, fa4
    beqz a1, .l686_1
    fsub.d ft4, fa4, fa4
    j .l686_2
.l686_1:
    li a3, 1
    beqz a2, .l686_3
    fsub.d ft4, fa4, fa4
    feq.d a4, ft4, ft4
    bnez a4, .l686_3
.l686_2:
    feq.d a3, ft4, ft4
    xori a3, a3, 1
    and a2, a2, a3
    feq.d a3, fa3, fa3
    fcvt.d.w ft6, zero
    bnez a3, .l686_4
    fsgnj.d fa3, ft6, fa3
.l686_4:
    fcvt.d.wu ft4, a1
    feq.d a1, fa5, fa5
    fcvt.d.wu ft5, a2
    bnez a1, .l686_5
    fsgnj.d fa5, ft6, fa5
.l686_5:
    li a3, 0
    fsgnj.d fa2, ft4, fa2
    fsgnj.d fa4, ft5, fa4
.l686_3:
    feq.d a1, fa3, fa3
    fsub.d ft4, fa3, fa3
    feq.d a2, fa5, fa5
    feq.d a4, ft4, ft4
    beqz a1, .l686_6
    bnez a4, .l686_6
    fsub.d ft4, fa5, fa5
    j .l686_7
.l686_6:
    beqz a2, .l686_8
    fsub.d ft4, fa5, fa5
    feq.d a5, ft4, ft4
    bnez a5, .l686_8
.l686_7:
    fcvt.d.w fa0, zero
    xori a3, a4, 1
    fmv.d fa1, fa0
    beqz a2, .l686_9
    feq.d a2, ft4, ft4
    xori a2, a2, 1
    fcvt.d.w fa1, a2
.l686_9:
    feq.d a2, fa2, fa2
    and a1, a1, a3
    bnez a2, .l686_10
    fsgnj.d fa2, fa0, fa2
.l686_10:
    feq.d a2, fa4, fa4
    fcvt.d.w ft0, a1
    bnez a2, .l686_11
    fsgnj.d fa4, fa0, fa4
.l686_11:
    fsgnj.d fa3, ft0, fa3
.l686_12:
    fsgnj.d fa5, fa1, fa5
.l686_13:
    fmul.d fa1, fa3, fa2
    fmul.d fa0, fa5, fa4
    fsub.d fa1, fa1, fa0
    fli.d fa0, inf
    fmul.d fa1, fa1, fa0
    fmul.d fa5, fa5, fa2
    fmul.d fa4, fa3, fa4
    fadd.d fa5, fa4, fa5
    fmul.d fa0, fa5, fa0
.l686_0:
    fsd fa1, 0(a0)
    fsd fa0, 8(a0)
    ret
.l686_8:
    beqz a3, .l686_13
    feq.d a3, ft3, ft3
    beqz a3, .l686_14
    fsub.d ft3, ft3, ft3
    feq.d a3, ft3, ft3
    beqz a3, .l686_15
.l686_14:
    feq.d a3, ft2, ft2
    beqz a3, .l686_16
    fsub.d ft2, ft2, ft2
    feq.d a3, ft2, ft2
    beqz a3, .l686_15
.l686_16:
    feq.d a3, ft1, ft1
    beqz a3, .l686_17
    fsub.d ft1, ft1, ft1
    feq.d a3, ft1, ft1
    beqz a3, .l686_15
.l686_17:
    feq.d a3, ft0, ft0
    beqz a3, .l686_0
    fsub.d ft0, ft0, ft0
    feq.d a3, ft0, ft0
    bnez a3, .l686_0
.l686_15:
    feq.d a3, fa2, fa2
    fcvt.d.w fa1, zero
    bnez a3, .l686_18
    fsgnj.d fa2, fa1, fa2
.l686_18:
    feq.d a3, fa4, fa4
    beqz a3, .l686_19
    beqz a1, .l686_20
.l686_21:
    beqz a2, .l686_12
    j .l686_13
.l686_19:
    fsgnj.d fa4, fa1, fa4
    bnez a1, .l686_21
.l686_20:
    fsgnj.d fa3, fa1, fa3
    beqz a2, .l686_12
    j .l686_13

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
    bnez a0, .l687_0
    fmv.d fa0, fs2
    j .l687_1
.l687_0:
    fneg.d fa0, fs2
.l687_1:
    flt.d a0, fs3, fa5
    bnez a0, .l687_2
    fmv.d fa4, fs3
    j .l687_3
.l687_2:
    fneg.d fa4, fs3
.l687_3:
    flt.d a0, fs1, fa5
    bnez a0, .l687_4
    fmv.d fs6, fs1
    j .l687_5
.l687_4:
    fneg.d fs6, fs1
.l687_5:
    flt.d a0, fs0, fa5
    bnez a0, .l687_6
    fmv.d fs7, fs0
    j .l687_7
.l687_6:
    fneg.d fs7, fs0
.l687_7:
    sw zero, 4(sp)
    flt.d a0, fa4, fa0
    sw zero, 0(sp)
    bnez a0, .l687_8
    fmv.d fa0, fa4
.l687_8:
    flt.d a0, fa0, fa5
    flt.d a1, fa5, fa0
    or a0, a1, a0
    fmv.d fs4, fs3
    fmv.d fs5, fs2
    beqz a0, .l687_9
    fsub.d fa5, fa0, fa0
    feq.d a0, fa5, fa5
    fmv.d fs4, fs3
    fmv.d fs5, fs2
    beqz a0, .l687_9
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
.l687_9:
    flt.d a0, fs7, fs6
    bnez a0, .l687_10
    fmv.d fs6, fs7
.l687_10:
    fcvt.d.w fa5, zero
    flt.d a0, fs6, fa5
    flt.d a1, fa5, fs6
    or a0, a1, a0
    beqz a0, .l687_11
    fsub.d fa5, fs6, fs6
    feq.d a0, fa5, fa5
    beqz a0, .l687_11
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
.l687_11:
    fmul.d fa5, fs5, fs5
    fmul.d fa4, fs4, fs4
    fadd.d fs7, fa4, fa5
    fcvt.d.w fa5, zero
    feq.d a0, fs7, fa5
    bnez a0, .l687_12
    fsub.d fa5, fs1, fs1
    feq.d a1, fa5, fa5
    fsub.d fa5, fs0, fs0
    feq.d a0, fa5, fa5
    beqz a1, .l687_13
    bnez a0, .l687_12
.l687_13:
    fcvt.d.w fa5, zero
    beqz a1, .l687_14
    fsgnj.d fs1, fa5, fs1
.l687_14:
    beqz a0, .l687_15
    fcvt.d.w fa5, zero
    fsgnj.d fs0, fa5, fs0
.l687_15:
    fmv.d fs4, fs3
    fmv.d fs5, fs2
.l687_12:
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
    bnez a0, .l687_16
    feq.d a0, fa1, fa1
    bnez a0, .l687_16
    fcvt.d.w fa5, zero
    feq.d a0, fs7, fa5
    feq.d a1, fs0, fs0
    feq.d a2, fs1, fs1
    beqz a0, .l687_17
    bnez a1, .l687_18
    bnez a2, .l687_18
.l687_17:
    fsub.d fa5, fs1, fs1
    feq.d a0, fa5, fa5
    beqz a2, .l687_19
    bnez a0, .l687_19
    fsub.d fa5, fs5, fs5
    feq.d a3, fa5, fa5
    bnez a3, .l687_20
    j .l687_21
.l687_19:
    fsub.d fa5, fs5, fs5
    feq.d a3, fa5, fa5
    and a3, a3, a1
    beqz a3, .l687_21
    fsub.d fa4, fs0, fs0
    feq.d a3, fa4, fa4
    bnez a3, .l687_21
.l687_20:
    fsub.d fa5, fs4, fs4
    feq.d a3, fa5, fa5
    beqz a3, .l687_22
    xori a0, a0, 1
    and a0, a2, a0
    fcvt.d.w fa5, a0
    fsgnj.d fa5, fa5, fs1
    fcvt.d.w fa4, zero
    beqz a1, .l687_23
    fsub.d fa4, fs0, fs0
    feq.d a0, fa4, fa4
    xori a0, a0, 1
    fcvt.d.w fa4, a0
.l687_23:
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
    j .l687_16
.l687_18:
    fli.d fa5, inf
    fsgnj.d fa5, fa5, fs5
    fmul.d fs6, fa5, fs1
    fmul.d fa1, fa5, fs0
    j .l687_16
.l687_22:
    fsub.d fa5, fs5, fs5
.l687_21:
    feq.d a2, fs5, fs5
    feq.d a1, fs4, fs4
    feq.d a3, fa5, fa5
    beqz a2, .l687_24
    beqz a3, .l687_25
.l687_24:
    fsub.d fa5, fs4, fs4
    feq.d a4, fa5, fa5
    bnez a4, .l687_16
    and a0, a0, a1
.l687_25:
    beqz a0, .l687_16
    fsub.d fa5, fs0, fs0
    feq.d a0, fa5, fa5
    beqz a0, .l687_16
    xori a0, a3, 1
    and a0, a2, a0
    fcvt.d.w fa4, a0
    fcvt.d.w fa5, zero
    fsgnj.d fa4, fa4, fs5
    fmv.d fa3, fa5
    beqz a1, .l687_26
    fsub.d fa3, fs4, fs4
    feq.d a0, fa3, fa3
    xori a0, a0, 1
    fcvt.d.w fa3, a0
.l687_26:
    fsgnj.d fa3, fa3, fs4
    fmul.d fa2, fs1, fa4
    fmul.d fa1, fs0, fa3
    fadd.d fa2, fa1, fa2
    fmul.d fs6, fa2, fa5
    fmul.d fa4, fs0, fa4
    fmul.d fa3, fs1, fa3
    fsub.d fa4, fa4, fa3
    fmul.d fa1, fa4, fa5
.l687_16:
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
    bnez a5, .l688_0
    fmv.d fa5, fa0
    j .l688_1
.l688_0:
    fneg.d fa5, fa0
.l688_1:
    flt.d a0, ft0, fa4
    fmvp.d.x fa1, a1, a2
    bnez a0, .l688_2
    fmv.d fa3, ft0
    j .l688_3
.l688_2:
    fneg.d fa3, ft0
.l688_3:
    flt.d a0, fa1, fa4
    fmvp.d.x fa2, a3, a4
    bnez a0, .l688_4
    fmv.d ft3, fa1
    j .l688_5
.l688_4:
    fneg.d ft3, fa1
.l688_5:
    flt.d a0, fa2, fa4
    bnez a0, .l688_6
    fmv.d ft4, fa2
    j .l688_7
.l688_6:
    fneg.d ft4, fa2
.l688_7:
    sw zero, 68(sp)
    flt.d a0, fa3, fa5
    sw zero, 64(sp)
    bnez a0, .l688_8
    fmv.d fa5, fa3
.l688_8:
    flt.d a0, fa5, fa4
    flt.d a1, fa4, fa5
    or a0, a1, a0
    fmv.d ft1, ft0
    fmv.d fa3, fa0
    fsd fa0, 16(sp)
    fsd ft0, 8(sp)
    fsd fa2, 48(sp)
    fsd fa1, 56(sp)
    beqz a0, .l688_9
    fsub.d fa4, fa5, fa5
    feq.d a0, fa4, fa4
    fmv.d ft1, ft0
    fmv.d fa3, fa0
    beqz a0, .l688_9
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
.l688_9:
    flt.d a0, ft4, ft3
    bnez a0, .l688_10
    fmv.d ft3, ft4
.l688_10:
    fcvt.d.w fa5, zero
    flt.d a0, ft3, fa5
    flt.d a1, fa5, ft3
    or a0, a1, a0
    beqz a0, .l688_11
    fsub.d fa5, ft3, ft3
    feq.d a0, fa5, fa5
    beqz a0, .l688_11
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
.l688_11:
    fmul.d fa5, fa3, fa3
    fmul.d fa4, ft1, ft1
    fadd.d fa4, fa4, fa5
    fcvt.d.w fa5, zero
    fsd fa4, 32(sp)
    feq.d a0, fa4, fa5
    bnez a0, .l688_12
    fld fa4, 56(sp)
    fsub.d fa5, fa4, fa4
    feq.d a1, fa5, fa5
    fsub.d fa5, fa2, fa2
    feq.d a0, fa5, fa5
    beqz a1, .l688_13
    bnez a0, .l688_14
.l688_13:
    fcvt.d.w fa5, zero
    beqz a1, .l688_15
    fsgnj.d fa4, fa5, fa4
.l688_15:
    beqz a0, .l688_16
    fcvt.d.w fa5, zero
    fsgnj.d fa2, fa5, fa2
.l688_16:
    fmv.d ft1, ft0
    fmv.d fa3, fa0
    j .l688_14
.l688_12:
    fld fa4, 56(sp)
.l688_14:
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
    bnez a2, .l688_17
    feq.d a0, fa5, fa5
    bnez a0, .l688_17
    fcvt.d.w fa4, zero
    fld fa3, 32(sp)
    feq.d a0, fa3, fa4
    fld fa0, 48(sp)
    feq.d a1, fa0, fa0
    fld ft0, 56(sp)
    feq.d a2, ft0, ft0
    beqz a0, .l688_18
    bnez a1, .l688_19
    bnez a2, .l688_19
.l688_18:
    fsub.d fa4, ft0, ft0
    feq.d a0, fa4, fa4
    fld fa1, 40(sp)
    beqz a2, .l688_20
    bnez a0, .l688_20
    fsub.d fa4, fa1, fa1
    feq.d a3, fa4, fa4
    fld fa2, 24(sp)
    bnez a3, .l688_21
    j .l688_22
.l688_20:
    fsub.d fa4, fa1, fa1
    feq.d a3, fa4, fa4
    and a3, a3, a1
    fld fa2, 24(sp)
    beqz a3, .l688_22
    fsub.d fa3, fa0, fa0
    feq.d a3, fa3, fa3
    bnez a3, .l688_22
.l688_21:
    fsub.d fa4, fa2, fa2
    feq.d a3, fa4, fa4
    beqz a3, .l688_23
    xori a0, a0, 1
    and a0, a2, a0
    fcvt.d.w fa5, a0
    fsgnj.d fa5, fa5, ft0
    fcvt.d.w fa4, zero
    beqz a1, .l688_24
    fsub.d fa4, fa0, fa0
    feq.d a0, fa4, fa4
    xori a0, a0, 1
    fcvt.d.w fa4, a0
.l688_24:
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
    j .l688_17
.l688_19:
    fli.d fa5, inf
    fld fa4, 40(sp)
    fsgnj.d fa5, fa5, fa4
    fmul.d ft1, fa5, ft0
    fmul.d fa5, fa5, fa0
    j .l688_17
.l688_23:
    fsub.d fa4, fa1, fa1
.l688_22:
    feq.d a2, fa1, fa1
    feq.d a1, fa2, fa2
    feq.d a3, fa4, fa4
    beqz a2, .l688_25
    beqz a3, .l688_26
.l688_25:
    fsub.d fa4, fa2, fa2
    feq.d a4, fa4, fa4
    bnez a4, .l688_17
    and a0, a0, a1
.l688_26:
    beqz a0, .l688_17
    fsub.d fa4, fa0, fa0
    feq.d a0, fa4, fa4
    beqz a0, .l688_17
    xori a0, a3, 1
    and a0, a2, a0
    fcvt.d.w fa4, a0
    fcvt.d.w fa5, zero
    fsgnj.d fa4, fa4, fa1
    fmv.d fa3, fa5
    beqz a1, .l688_27
    fsub.d fa3, fa2, fa2
    feq.d a0, fa3, fa3
    xori a0, a0, 1
    fcvt.d.w fa3, a0
.l688_27:
    fsgnj.d fa3, fa3, fa2
    fmul.d fa2, ft0, fa4
    fmul.d fa1, fa0, fa3
    fadd.d fa2, fa1, fa2
    fmul.d ft1, fa2, fa5
    fmul.d fa4, fa0, fa4
    fmul.d fa3, ft0, fa3
    fsub.d fa4, fa4, fa3
    fmul.d fa5, fa4, fa5
.l688_17:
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
    bnez a0, .l689_0
    feq.s a0, fa4, fa4
    bnez a0, .l689_0
    feq.s a0, fa0, fa0
    fsub.s ft4, fa0, fa0
    feq.s a1, ft4, ft4
    xori a1, a1, 1
    and a0, a0, a1
    feq.s a1, fa1, fa1
    beqz a0, .l689_1
    fsub.s ft4, fa1, fa1
    j .l689_2
.l689_1:
    li a2, 1
    beqz a1, .l689_3
    fsub.s ft4, fa1, fa1
    feq.s a3, ft4, ft4
    bnez a3, .l689_3
.l689_2:
    feq.s a2, ft4, ft4
    xori a2, a2, 1
    and a1, a1, a2
    feq.s a2, fa2, fa2
    fmv.w.x ft6, zero
    bnez a2, .l689_4
    fsgnj.s fa2, ft6, fa2
.l689_4:
    fcvt.s.wu ft4, a0
    feq.s a0, fa3, fa3
    fcvt.s.wu ft5, a1
    bnez a0, .l689_5
    fsgnj.s fa3, ft6, fa3
.l689_5:
    li a2, 0
    fsgnj.s fa0, ft4, fa0
    fsgnj.s fa1, ft5, fa1
.l689_3:
    feq.s a0, fa2, fa2
    fsub.s ft4, fa2, fa2
    feq.s a1, fa3, fa3
    feq.s a3, ft4, ft4
    beqz a0, .l689_6
    bnez a3, .l689_6
    fsub.s ft4, fa3, fa3
    j .l689_7
.l689_6:
    beqz a1, .l689_8
    fsub.s ft4, fa3, fa3
    feq.s a4, ft4, ft4
    bnez a4, .l689_8
.l689_7:
    fmv.w.x fa4, zero
    xori a2, a3, 1
    fmv.s fa5, fa4
    beqz a1, .l689_9
    feq.s a1, ft4, ft4
    xori a1, a1, 1
    fcvt.s.w fa5, a1
.l689_9:
    feq.s a1, fa0, fa0
    and a0, a0, a2
    bnez a1, .l689_10
    fsgnj.s fa0, fa4, fa0
.l689_10:
    feq.s a1, fa1, fa1
    fcvt.s.w ft0, a0
    bnez a1, .l689_11
    fsgnj.s fa1, fa4, fa1
.l689_11:
    fsgnj.s fa2, ft0, fa2
.l689_12:
    fsgnj.s fa3, fa5, fa3
.l689_13:
    fmul.s fa5, fa2, fa0
    fmul.s fa4, fa3, fa1
    fsub.s fa5, fa5, fa4
    fli.s fa4, inf
    fmul.s fa5, fa5, fa4
    fmul.s fa3, fa3, fa0
    fmul.s fa2, fa2, fa1
    fadd.s fa3, fa2, fa3
    fmul.s fa4, fa3, fa4
.l689_0:
    fmv.s fa0, fa5
    fmv.s fa1, fa4
    ret
.l689_8:
    beqz a2, .l689_13
    feq.s a2, ft3, ft3
    beqz a2, .l689_14
    fsub.s ft3, ft3, ft3
    feq.s a2, ft3, ft3
    beqz a2, .l689_15
.l689_14:
    feq.s a2, ft2, ft2
    beqz a2, .l689_16
    fsub.s ft2, ft2, ft2
    feq.s a2, ft2, ft2
    beqz a2, .l689_15
.l689_16:
    feq.s a2, ft1, ft1
    beqz a2, .l689_17
    fsub.s ft1, ft1, ft1
    feq.s a2, ft1, ft1
    beqz a2, .l689_15
.l689_17:
    feq.s a2, ft0, ft0
    beqz a2, .l689_0
    fsub.s ft0, ft0, ft0
    feq.s a2, ft0, ft0
    bnez a2, .l689_0
.l689_15:
    feq.s a2, fa0, fa0
    fmv.w.x fa5, zero
    bnez a2, .l689_18
    fsgnj.s fa0, fa5, fa0
.l689_18:
    feq.s a2, fa1, fa1
    beqz a2, .l689_19
    beqz a0, .l689_20
.l689_21:
    beqz a1, .l689_12
    j .l689_13
.l689_19:
    fsgnj.s fa1, fa5, fa1
    bnez a0, .l689_21
.l689_20:
    fsgnj.s fa2, fa5, fa2
    beqz a1, .l689_12
    j .l689_13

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
    bnez a0, .l690_0
    feq.s a0, fa0, fa0
    bnez a0, .l690_0
    feq.s a0, fa2, fa2
    fsub.s ft4, fa2, fa2
    feq.s a1, ft4, ft4
    xori a1, a1, 1
    and a0, a0, a1
    feq.s a1, fa4, fa4
    beqz a0, .l690_1
    fsub.s ft4, fa4, fa4
    j .l690_2
.l690_1:
    li a2, 1
    beqz a1, .l690_3
    fsub.s ft4, fa4, fa4
    feq.s a3, ft4, ft4
    bnez a3, .l690_3
.l690_2:
    feq.s a2, ft4, ft4
    xori a2, a2, 1
    and a1, a1, a2
    feq.s a2, fa3, fa3
    fmv.w.x ft6, zero
    bnez a2, .l690_4
    fsgnj.s fa3, ft6, fa3
.l690_4:
    fcvt.s.wu ft4, a0
    feq.s a0, fa5, fa5
    fcvt.s.wu ft5, a1
    bnez a0, .l690_5
    fsgnj.s fa5, ft6, fa5
.l690_5:
    li a2, 0
    fsgnj.s fa2, ft4, fa2
    fsgnj.s fa4, ft5, fa4
.l690_3:
    feq.s a0, fa3, fa3
    fsub.s ft4, fa3, fa3
    feq.s a1, fa5, fa5
    feq.s a3, ft4, ft4
    beqz a0, .l690_6
    bnez a3, .l690_6
    fsub.s ft4, fa5, fa5
    j .l690_7
.l690_6:
    beqz a1, .l690_8
    fsub.s ft4, fa5, fa5
    feq.s a4, ft4, ft4
    bnez a4, .l690_8
.l690_7:
    fmv.w.x fa0, zero
    xori a2, a3, 1
    fmv.s fa1, fa0
    beqz a1, .l690_9
    feq.s a1, ft4, ft4
    xori a1, a1, 1
    fcvt.s.w fa1, a1
.l690_9:
    feq.s a1, fa2, fa2
    and a0, a0, a2
    bnez a1, .l690_10
    fsgnj.s fa2, fa0, fa2
.l690_10:
    feq.s a1, fa4, fa4
    fcvt.s.w ft0, a0
    bnez a1, .l690_11
    fsgnj.s fa4, fa0, fa4
.l690_11:
    fsgnj.s fa3, ft0, fa3
.l690_12:
    fsgnj.s fa5, fa1, fa5
.l690_13:
    fmul.s fa1, fa3, fa2
    fmul.s fa0, fa5, fa4
    fsub.s fa1, fa1, fa0
    fli.s fa0, inf
    fmul.s fa1, fa1, fa0
    fmul.s fa5, fa5, fa2
    fmul.s fa4, fa3, fa4
    fadd.s fa5, fa4, fa5
    fmul.s fa0, fa5, fa0
.l690_0:
    fmv.x.w a0, fa1
    fmv.x.w a1, fa0
    ret
.l690_8:
    beqz a2, .l690_13
    feq.s a2, ft3, ft3
    beqz a2, .l690_14
    fsub.s ft3, ft3, ft3
    feq.s a2, ft3, ft3
    beqz a2, .l690_15
.l690_14:
    feq.s a2, ft2, ft2
    beqz a2, .l690_16
    fsub.s ft2, ft2, ft2
    feq.s a2, ft2, ft2
    beqz a2, .l690_15
.l690_16:
    feq.s a2, ft1, ft1
    beqz a2, .l690_17
    fsub.s ft1, ft1, ft1
    feq.s a2, ft1, ft1
    beqz a2, .l690_15
.l690_17:
    feq.s a2, ft0, ft0
    beqz a2, .l690_0
    fsub.s ft0, ft0, ft0
    feq.s a2, ft0, ft0
    bnez a2, .l690_0
.l690_15:
    feq.s a2, fa2, fa2
    fmv.w.x fa1, zero
    bnez a2, .l690_18
    fsgnj.s fa2, fa1, fa2
.l690_18:
    feq.s a2, fa4, fa4
    beqz a2, .l690_19
    beqz a0, .l690_20
.l690_21:
    beqz a1, .l690_12
    j .l690_13
.l690_19:
    fsgnj.s fa4, fa1, fa4
    bnez a0, .l690_21
.l690_20:
    fsgnj.s fa3, fa1, fa3
    beqz a1, .l690_12
    j .l690_13

__lasm_divsc3:
    fmul.s fa5, fa2, fa2
    fmul.s fa4, fa3, fa3
    fadd.s fa4, fa5, fa4
    fmv.w.x ft0, zero
    feq.s a0, fa4, ft0
    bnez a0, .l691_0
    fsub.s fa5, fa0, fa0
    fsub.s ft1, fa1, fa1
    feq.s a1, ft1, ft1
    feq.s a2, fa5, fa5
    and a3, a2, a1
    beqz a3, .l691_1
.l691_0:
    fmul.s fa5, fa0, fa2
    fmul.s ft1, fa1, fa3
    fadd.s fa5, ft1, fa5
    fdiv.s fa5, fa5, fa4
    fmul.s ft1, fa1, fa2
    fmul.s ft2, fa0, fa3
    fsub.s ft1, ft1, ft2
    feq.s a1, fa5, fa5
    fdiv.s fa4, ft1, fa4
    bnez a1, .l691_2
    feq.s a1, fa4, fa4
    bnez a1, .l691_2
    feq.s a1, fa1, fa1
    feq.s a2, fa0, fa0
    beqz a0, .l691_3
    bnez a1, .l691_4
    bnez a2, .l691_4
.l691_3:
    fsub.s ft1, fa0, fa0
    feq.s a0, ft1, ft1
    beqz a2, .l691_5
    bnez a0, .l691_5
    fsub.s ft1, fa2, fa2
    feq.s a3, ft1, ft1
    bnez a3, .l691_6
    j .l691_7
.l691_5:
    fsub.s ft1, fa2, fa2
    feq.s a3, ft1, ft1
    and a3, a3, a1
    beqz a3, .l691_7
    fsub.s ft2, fa1, fa1
    feq.s a3, ft2, ft2
    bnez a3, .l691_7
.l691_6:
    fsub.s ft1, fa3, fa3
    feq.s a3, ft1, ft1
    beqz a3, .l691_8
    xori a0, a0, 1
    and a0, a2, a0
    fcvt.s.w fa5, a0
    fsgnj.s fa4, fa5, fa0
    beqz a1, .l691_9
    fsub.s fa5, fa1, fa1
    feq.s a0, fa5, fa5
    xori a0, a0, 1
    fcvt.s.w ft0, a0
.l691_9:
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
    j .l691_2
.l691_4:
    fli.s fa5, inf
    fsgnj.s fa4, fa5, fa2
    fmul.s fa5, fa4, fa0
    fmul.s fa4, fa4, fa1
    j .l691_2
.l691_1:
    fmv.w.x fa5, zero
    beqz a2, .l691_10
    fsgnj.s fa0, fa5, fa0
.l691_10:
    beqz a1, .l691_0
    fsgnj.s fa1, fa5, fa1
    j .l691_0
.l691_8:
    fsub.s ft1, fa2, fa2
.l691_7:
    feq.s a2, fa2, fa2
    feq.s a1, fa3, fa3
    feq.s a3, ft1, ft1
    beqz a2, .l691_11
    beqz a3, .l691_12
.l691_11:
    fsub.s ft0, fa3, fa3
    feq.s a4, ft0, ft0
    bnez a4, .l691_2
    and a0, a0, a1
.l691_12:
    beqz a0, .l691_2
    fsub.s ft0, fa1, fa1
    feq.s a0, ft0, ft0
    beqz a0, .l691_2
    xori a0, a3, 1
    and a0, a2, a0
    fcvt.s.w fa5, a0
    fmv.w.x fa4, zero
    fsgnj.s fa2, fa5, fa2
    fmv.s fa5, fa4
    beqz a1, .l691_13
    fsub.s fa5, fa3, fa3
    feq.s a0, fa5, fa5
    xori a0, a0, 1
    fcvt.s.w fa5, a0
.l691_13:
    fsgnj.s fa3, fa5, fa3
    fmul.s fa5, fa2, fa0
    fmul.s ft0, fa3, fa1
    fadd.s fa5, ft0, fa5
    fmul.s fa5, fa5, fa4
    fmul.s fa2, fa2, fa1
    fmul.s fa3, fa3, fa0
    fsub.s fa3, fa2, fa3
    fmul.s fa4, fa3, fa4
.l691_2:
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
    bnez a1, .l692_0
    fsub.s fa1, fa2, fa2
    fsub.s ft1, fa5, fa5
    feq.s a0, ft1, ft1
    feq.s a2, fa1, fa1
    and a3, a2, a0
    beqz a3, .l692_1
.l692_0:
    fmul.s fa1, fa2, fa3
    fmul.s ft1, fa5, fa4
    fadd.s fa1, ft1, fa1
    fdiv.s fa1, fa1, fa0
    fmul.s ft1, fa5, fa3
    fmul.s ft2, fa2, fa4
    fsub.s ft1, ft1, ft2
    feq.s a0, fa1, fa1
    fdiv.s fa0, ft1, fa0
    bnez a0, .l692_2
    feq.s a0, fa0, fa0
    bnez a0, .l692_2
    feq.s a2, fa5, fa5
    feq.s a3, fa2, fa2
    beqz a1, .l692_3
    bnez a2, .l692_4
    bnez a3, .l692_4
.l692_3:
    fsub.s ft1, fa2, fa2
    feq.s a0, ft1, ft1
    beqz a3, .l692_5
    bnez a0, .l692_5
    fsub.s ft1, fa3, fa3
    feq.s a1, ft1, ft1
    bnez a1, .l692_6
    j .l692_7
.l692_5:
    fsub.s ft1, fa3, fa3
    feq.s a1, ft1, ft1
    and a1, a1, a2
    beqz a1, .l692_7
    fsub.s ft2, fa5, fa5
    feq.s a1, ft2, ft2
    bnez a1, .l692_7
.l692_6:
    fsub.s ft1, fa4, fa4
    feq.s a1, ft1, ft1
    beqz a1, .l692_8
    xori a0, a0, 1
    and a0, a3, a0
    fcvt.s.w fa1, a0
    fsgnj.s fa2, fa1, fa2
    beqz a2, .l692_9
    fsub.s fa1, fa5, fa5
    feq.s a0, fa1, fa1
    xori a0, a0, 1
    fcvt.s.w ft0, a0
.l692_9:
    fsgnj.s fa5, ft0, fa5
    fmul.s fa1, fa2, fa3
    fmul.s fa0, fa5, fa4
    fadd.s fa1, fa0, fa1
    fli.s fa0, inf
    fmul.s fa1, fa1, fa0
    fmul.s fa5, fa5, fa3
    fmul.s fa4, fa2, fa4
    j .l692_10
.l692_4:
    fli.s fa4, inf
    fsgnj.s fa4, fa4, fa3
    fmul.s fa1, fa4, fa2
    fmul.s fa0, fa4, fa5
    j .l692_2
.l692_1:
    fmv.w.x fa1, zero
    beqz a2, .l692_11
    fsgnj.s fa2, fa1, fa2
.l692_11:
    beqz a0, .l692_0
    fsgnj.s fa5, fa1, fa5
    j .l692_0
.l692_8:
    fsub.s ft1, fa3, fa3
.l692_7:
    feq.s a2, fa3, fa3
    feq.s a1, fa4, fa4
    feq.s a3, ft1, ft1
    beqz a2, .l692_12
    beqz a3, .l692_13
.l692_12:
    fsub.s ft0, fa4, fa4
    feq.s a4, ft0, ft0
    bnez a4, .l692_2
    and a0, a0, a1
.l692_13:
    beqz a0, .l692_2
    fsub.s ft0, fa5, fa5
    feq.s a0, ft0, ft0
    beqz a0, .l692_2
    xori a0, a3, 1
    and a0, a2, a0
    fcvt.s.w fa1, a0
    fmv.w.x fa0, zero
    fsgnj.s fa3, fa1, fa3
    fmv.s fa1, fa0
    beqz a1, .l692_14
    fsub.s fa1, fa4, fa4
    feq.s a0, fa1, fa1
    xori a0, a0, 1
    fcvt.s.w fa1, a0
.l692_14:
    fsgnj.s fa4, fa1, fa4
    fmul.s fa1, fa3, fa2
    fmul.s ft0, fa4, fa5
    fadd.s fa1, ft0, fa1
    fmul.s fa1, fa1, fa0
    fmul.s fa5, fa3, fa5
    fmul.s fa4, fa4, fa2
.l692_10:
    fsub.s fa5, fa5, fa4
    fmul.s fa0, fa5, fa0
.l692_2:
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
    bnez a3, .l706_0
    beqz a2, .l706_1
    sll a1, a1, a2
    neg a3, a2
    srl a3, a0, a3
    or a1, a1, a3
    sll a0, a0, a2
.l706_1:
    ret
.l706_0:
    sll a1, a0, a2
    li a0, 0
    ret

__lshrdi3:
    andi a3, a2, 32
    bnez a3, .l707_0
    beqz a2, .l707_1
    neg a3, a2
    sll a3, a1, a3
    srl a1, a1, a2
    srl a0, a0, a2
    or a0, a3, a0
.l707_1:
    ret
.l707_0:
    srl a0, a1, a2
    li a1, 0
    ret

__ashrdi3:
    andi a4, a2, 32
    mv a3, a1
    bnez a4, .l708_0
    beqz a2, .l708_1
    sra a1, a3, a2
    srl a0, a0, a2
    neg a2, a2
    sll a2, a3, a2
    or a0, a2, a0
    ret
.l708_0:
    srai a1, a3, 31
    sra a0, a3, a2
    ret
.l708_1:
    mv a1, a3
    ret

__cmpdi2:
    beq a1, a3, .l709_0
    slt a4, a1, a3
    j .l709_1
.l709_0:
    sltu a4, a0, a2
.l709_1:
    xor a1, a1, a3
    xor a0, a0, a2
    or a0, a0, a1
    snez a0, a0
    addi a0, a0, 1
    addi a4, a4, -1
    and a0, a4, a0
    ret

__ucmpdi2:
    beq a1, a3, .l710_0
    sltu a4, a1, a3
    j .l710_1
.l710_0:
    sltu a4, a0, a2
.l710_1:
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
    beqz a1, .l711_0
.l711_1:
    slli a3, a1, 31
    srai a3, a3, 31
    and a3, a3, a0
    add a2, a3, a2
    srli a1, a1, 1
    slli a0, a0, 1
    bnez a1, .l711_1
.l711_0:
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
    beqz s0, .l720_0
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
.l720_0:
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
    bnez a4, .l730_0
    sw a2, 0(a0)
    sw a3, 4(a0)
    j .l730_1
.l730_0:
    sw a5, 0(a1)
    sw a6, 4(a1)
.l730_1:
    seqz a0, a4
    ret

__clzsi2:
    li a1, 0
    li a2, 16
.l731_0:
    neg a3, a2
    srl a3, a0, a3
    snez a3, a3
    addi a3, a3, -1
    and a3, a3, a2
    sll a0, a0, a3
    srli a2, a2, 1
    add a1, a3, a1
    bnez a2, .l731_0
    mv a0, a1
    ret

__clzdi2:
    beqz a1, .l732_0
    li a0, 0
    li a2, 16
.l732_1:
    neg a3, a2
    srl a3, a1, a3
    snez a3, a3
    addi a3, a3, -1
    and a3, a3, a2
    sll a1, a1, a3
    srli a2, a2, 1
    add a0, a3, a0
    bnez a2, .l732_1
    ret
.l732_0:
    li a2, 16
.l732_2:
    neg a3, a2
    srl a3, a0, a3
    snez a3, a3
    addi a3, a3, -1
    and a3, a3, a2
    sll a0, a0, a3
    srli a2, a2, 1
    add a1, a3, a1
    bnez a2, .l732_2
    addi a0, a1, 32
    ret

__ctzsi2:
    li a1, 0
    neg a2, a0
    and a0, a2, a0
    li a2, 16
.l733_0:
    neg a3, a2
    srl a3, a0, a3
    snez a3, a3
    addi a3, a3, -1
    and a3, a3, a2
    sll a0, a0, a3
    srli a2, a2, 1
    add a1, a3, a1
    bnez a2, .l733_0
    li a0, 31
    sub a0, a0, a1
    ret

__ctzdi2:
    beqz a0, .l734_0
    li a1, 0
    neg a2, a0
    and a0, a2, a0
    li a2, 16
.l734_1:
    neg a3, a2
    srl a3, a0, a3
    snez a3, a3
    addi a3, a3, -1
    and a3, a3, a2
    sll a0, a0, a3
    srli a2, a2, 1
    add a1, a3, a1
    bnez a2, .l734_1
    li a0, 31
    sub a0, a0, a1
    ret
.l734_0:
    neg a2, a1
    and a1, a2, a1
    li a2, 16
.l734_2:
    neg a3, a2
    srl a3, a1, a3
    snez a3, a3
    addi a3, a3, -1
    and a3, a3, a2
    sll a1, a1, a3
    srli a2, a2, 1
    add a0, a3, a0
    bnez a2, .l734_2
    li a1, 63
    sub a0, a1, a0
    ret

__ffsdi2:
    or a2, a0, a1
    beqz a2, .l735_0
    addi sp, sp, -16
    sw ra, 12(sp)
    call __ctzdi2
    addi a0, a0, 1
    lw ra, 12(sp)
    addi sp, sp, 16
    ret
.l735_0:
    li a0, 0
    ret

__ffssi2:
    beqz a0, .l736_0
    li a1, 0
    neg a2, a0
    and a0, a2, a0
    li a2, 16
.l736_1:
    neg a3, a2
    srl a3, a0, a3
    snez a3, a3
    addi a3, a3, -1
    and a3, a3, a2
    sll a0, a0, a3
    srli a2, a2, 1
    add a1, a3, a1
    bnez a2, .l736_1
    li a0, 32
    sub a0, a0, a1
.l736_0:
    ret

ffs:
    beqz a0, .l737_0
    li a1, 0
    neg a2, a0
    and a0, a2, a0
    li a2, 16
.l737_1:
    neg a3, a2
    srl a3, a0, a3
    snez a3, a3
    addi a3, a3, -1
    and a3, a3, a2
    sll a0, a0, a3
    srli a2, a2, 1
    add a1, a3, a1
    bnez a2, .l737_1
    li a0, 32
    sub a0, a0, a1
.l737_0:
    ret

ffsll:
    or a2, a0, a1
    beqz a2, .l738_0
    addi sp, sp, -16
    sw ra, 12(sp)
    call __ctzdi2
    addi a0, a0, 1
    lw ra, 12(sp)
    addi sp, sp, 16
    ret
.l738_0:
    li a0, 0
    ret

ffsl:
    beqz a0, .l739_0
    addi sp, sp, -16
    sw ra, 12(sp)
    srai a1, a0, 31
    call __ctzdi2
    addi a0, a0, 1
    lw ra, 12(sp)
    addi sp, sp, 16
.l739_0:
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
    beqz a2, .l746_0
    li a3, 31
    bne a2, a3, .l746_1
    slli a2, a0, 13
    snez a0, a0
    slli a0, a0, 22
    or a1, a2, a1
    or a0, a1, a0
    lui a1, 522240
    or a0, a0, a1
    j .l746_2
.l746_0:
    fcvt.s.wu fa5, a0
    lui a0, 210944
    fmv.w.x fa4, a0
    fmul.s fa0, fa5, fa4
    beqz a1, .l746_3
    fneg.s fa0, fa0
.l746_3:
    ret
.l746_1:
    slli a2, a2, 23
    slli a0, a0, 13
    or a0, a2, a0
    lui a2, 229376
    add a1, a1, a2
    add a0, a0, a1
.l746_2:
    fmv.w.x fa0, a0
    ret

__lasm_from_half.ilp32:
    srli a1, a0, 15
    slli a1, a1, 31
    slli a2, a0, 17
    srli a2, a2, 27
    andi a0, a0, 1023
    beqz a2, .l747_0
    li a3, 31
    bne a2, a3, .l747_1
    slli a2, a0, 13
    snez a0, a0
    slli a0, a0, 22
    or a1, a2, a1
    or a0, a1, a0
    lui a1, 522240
    or a0, a0, a1
    j .l747_2
.l747_0:
    fcvt.s.wu fa5, a0
    lui a0, 210944
    fmv.w.x fa4, a0
    fmul.s fa5, fa5, fa4
    beqz a1, .l747_3
    fneg.s fa5, fa5
    j .l747_3
.l747_1:
    slli a2, a2, 23
    slli a0, a0, 13
    or a0, a2, a0
    lui a2, 229376
    add a1, a1, a2
    add a0, a0, a1
.l747_2:
    fmv.w.x fa5, a0
.l747_3:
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
    bne a5, a6, .l748_0
    or a5, a0, a1
    sll a3, a3, a2
    beqz a5, .l748_1
    addi a5, a2, -1
    li a7, 1
    li a6, 20
    sub a6, a6, a2
    sll a5, a7, a5
    bltz a6, .l748_2
    srl a0, a1, a6
    j .l748_3
.l748_0:
    srai a6, a3, 1
    add a5, a6, a5
    addi a5, a5, -1023
    bge a5, a3, .l748_4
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
    blt a1, a7, .l748_5
    li a1, 54
.l748_5:
    add a3, a6, a3
    seqz a6, a0
    blez a5, .l748_6
    li a1, 52
    sub a1, a1, a2
.l748_6:
    add a6, a3, a6
    li a3, -1
    sll a3, a3, a1
    addi t3, a1, -32
    not t1, a1
    bltz t3, .l748_7
    mv a7, a3
    j .l748_8
.l748_4:
    sll a0, a3, a2
    or a0, a4, a0
    ret
.l748_1:
    li a0, 0
    j .l748_9
.l748_2:
    li a6, 52
    sub a2, a6, a2
    srl a0, a0, a2
    not a2, a2
    slli a1, a1, 1
    sll a1, a1, a2
    or a0, a0, a1
.l748_3:
    or a0, a5, a0
.l748_9:
    or a0, a3, a0
    j .l748_10
.l748_7:
    lui a7, 524288
    addi a7, a7, -1
    srl a7, a7, t1
    or a7, a3, a7
.l748_8:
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
    bltz t3, .l748_11
    srl a1, a6, a1
    j .l748_12
.l748_11:
    slli a6, a6, 1
    sll a6, a6, t1
    srl a1, a0, a1
    or a1, a1, a6
.l748_12:
    and a0, a0, t4
    and a6, t6, t5
    sll a2, t2, a2
    addi t0, t0, -1
    and a2, t0, a2
    beq a3, a7, .l748_13
    sltu t0, a7, a3
    j .l748_14
.l748_13:
    sltu t0, a6, a0
.l748_14:
    add a1, a2, a1
    bnez t0, .l748_15
    xor a0, a0, a6
    xor a2, a3, a7
    or a0, a0, a2
    seqz a5, a0
    and a5, a5, a1
.l748_15:
    add a0, a5, a1
.l748_10:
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
    beqz t1, .l770_0
    lui t1, 8
    addi t1, t1, -1
    blt a3, t1, .l770_1
    li a5, 0
    li a4, 0
    lui a3, 524272
    or a2, a2, a3
    j .l770_2
.l770_0:
    li a5, 0
    li a4, 0
    j .l770_2
.l770_1:
    bgtz a3, .l770_3
    li t3, 1
    sub t2, t3, a3
    li t1, 128
    blt t2, t1, .l770_4
    li t2, 128
.l770_4:
    li t1, 127
    bgeu t1, t2, .l770_5
    li t1, 0
    li a6, 0
    li a5, 0
    j .l770_6
.l770_5:
    li t1, -63
    blt t1, a3, .l770_7
    addi a3, a3, 63
    seqz a3, a3
    neg t4, t2
    sll t3, t0, t4
    li t1, 96
    sub t5, t1, t2
    srai t1, t5, 31
    and t1, t1, t3
    bgez t5, .l770_8
    li t3, 128
    sub t3, t3, t2
    sll t4, a6, t4
    not t3, t3
    srli t5, t0, 1
    srl t3, t5, t3
    or t3, t4, t3
.l770_8:
    addi a3, a3, -1
    and t3, a3, t3
    and a3, a3, t1
    or a3, a3, a7
    or a7, t3, a5
    addi t3, t2, -96
    srl a5, a6, t2
    bltz t3, .l770_9
    mv t0, a5
    j .l770_10
.l770_7:
    not t3, t2
    addi t6, t2, -32
    srl a3, a6, t2
    bltz t6, .l770_11
    mv t1, a3
    j .l770_12
.l770_9:
    srl t0, t0, t2
    not t1, t2
    slli a6, a6, 1
    sll a6, a6, t1
    or t0, t0, a6
.l770_10:
    li t1, 0
    li a6, 0
    srai t2, t3, 31
    and a5, t2, a5
    or a3, a3, a7
    snez a3, a3
    or t3, t0, a3
    j .l770_6
.l770_11:
    srl t1, t0, t2
    slli t4, a6, 1
    sll t4, t4, t3
    or t1, t1, t4
.l770_12:
    li t4, 64
    sub t4, t4, t2
    neg t5, t2
    not t4, t4
    li s0, 32
    sub s0, s0, t2
    sll s2, t0, t5
    bltz s0, .l770_13
    mv t0, s2
    j .l770_14
.l770_13:
    sll a6, a6, t5
    srli t0, t0, 1
    srl t0, t0, t4
    or t0, a6, t0
.l770_14:
    srai a6, t6, 31
    srai s1, s0, 31
    and s2, s1, s2
    srl s3, a5, t2
    bltz t6, .l770_15
    mv t2, s3
    j .l770_16
.l770_15:
    srl t2, a7, t2
    slli t6, a5, 1
    sll t3, t6, t3
    or t2, t2, t3
.l770_16:
    and t3, a6, s3
    or t2, t2, s2
    sll t6, a7, t5
    bltz s0, .l770_17
    mv a7, t6
    j .l770_18
.l770_17:
    sll a5, a5, t5
    srli a7, a7, 1
    srl a7, a7, t4
    or a7, a5, a7
.l770_18:
    and a6, a6, a3
    or a5, t3, t0
    and a3, s1, t6
    or a3, a3, a7
    snez a3, a3
    or t3, t2, a3
.l770_6:
    li a3, 0
    sw t1, 0(a4)
    sw a6, 4(a4)
    sw t3, 8(a4)
    sw a5, 12(a4)
    mv a7, t3
    mv t0, t1
.l770_3:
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
    bltu a7, a6, .l770_19
    bne a6, a7, .l770_20
    andi a6, a5, 1
    beqz a6, .l770_20
.l770_19:
    addi a5, a5, 1
    seqz a6, a5
    add a4, a4, a6
    or a6, a5, a4
    seqz a6, a6
    add a6, t1, a6
    sltu a7, a6, t1
    add a3, a3, a7
    mv t1, a6
.l770_20:
    or a1, t1, a1
    or a2, a3, a2
.l770_2:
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
    beq a6, a5, .l771_0
    lw a0, 4(a2)
    and a7, a0, a5
    bne a7, a5, .l771_1
.l771_0:
    lui t0, 524288
    addi t0, t0, -1
    and a7, a4, t0
    beq a7, a5, .l771_2
    sltu t1, a5, a7
    j .l771_3
.l771_2:
    snez t1, a3
.l771_3:
    lui a0, 524280
    bnez t1, .l771_4
    lw t6, 12(a1)
    lw t4, 8(a1)
    lui t2, 524272
    xor a1, a7, t2
    or a1, a3, a1
    bnez a1, .l771_5
    or a1, t4, t6
    bnez a1, .l771_4
.l771_5:
    lw a1, 4(a2)
    lw a7, 0(a2)
    and t1, a1, t0
    beq t1, t2, .l771_6
    sltu t0, t2, t1
    beqz t0, .l771_7
    j .l771_4
.l771_1:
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
    bnez t0, .l771_8
    lw a7, 12(a2)
    lw t2, 8(a2)
    srli t3, a5, 31
    slli t4, a0, 1
    or t3, t4, t3
    slli t4, a5, 1
    or t2, t2, t4
    or a7, a7, t3
    or a7, t2, a7
    beqz a7, .l771_9
.l771_8:
    lui s9, 524288
    lui t2, 8
    srli s2, t1, 17
    addi t2, t2, -1
    beqz s2, .l771_10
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
    j .l771_11
.l771_6:
    snez t0, a7
    bnez t0, .l771_4
.l771_7:
    lw t0, 12(a2)
    lw a2, 8(a2)
    xor t1, t1, t2
    or t1, a7, t1
    bnez t1, .l771_12
    or t1, a2, t0
    beqz t1, .l771_12
.l771_4:
    li t4, 0
    li t6, 0
    li a3, 0
.l771_13:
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
.l771_10:
    slli t1, a4, 16
    srli t1, t1, 16
    or t3, a1, a3
    or t4, a6, t1
    or t3, t3, t4
    beqz t3, .l771_14
    or t3, a3, t1
    beqz t3, .l771_15
    li t4, 0
    li t3, 32
    li t5, 64
    li t6, 32
    mv s2, a3
    mv s1, t1
.l771_16:
    neg s5, t6
    sub s3, t3, t6
    srl s4, s1, s5
    bltz s3, .l771_17
    mv s5, s4
    j .l771_18
.l771_17:
    sub s6, t5, t6
    srl s5, s2, s5
    not s6, s6
    slli s7, s1, 1
    sll s6, s7, s6
    or s5, s5, s6
.l771_18:
    srai s3, s3, 31
    and s3, s3, s4
    or s3, s5, s3
    snez s3, s3
    addi s3, s3, -1
    and s3, s3, t6
    addi s5, s3, -32
    sll s4, s2, s3
    bltz s5, .l771_19
    mv s1, s4
    j .l771_20
.l771_19:
    sll s1, s1, s3
    not s6, s3
    srli s2, s2, 1
    srl s2, s2, s6
    or s1, s1, s2
.l771_20:
    srai s2, s5, 31
    and s2, s2, s4
    srli t6, t6, 1
    add t4, s3, t4
    bnez t6, .l771_16
    or t3, s2, s1
    seqz t3, t3
    add t4, t4, t3
    bnez t4, .l771_21
    mv t5, a3
    mv s1, a1
    mv t3, a6
    j .l771_22
.l771_12:
    bne a6, t2, .l771_23
    xor a2, a3, a7
    xor a6, a4, a1
    or a2, a2, a6
    beqz a2, .l771_24
    and a1, a1, a5
    lui a2, 524272
    beq a1, a2, .l771_4
    j .l771_24
.l771_9:
    li t4, 0
    li t6, 0
    and a3, a5, a3
    and a0, a0, a4
    j .l771_13
.l771_14:
    li s2, 0
    mv t5, a3
    mv s1, a1
    mv t3, a6
    j .l771_11
.l771_23:
    mv t4, a2
    mv t6, t0
    mv a3, a7
    mv a0, a1
    j .l771_13
.l771_15:
    li t4, 32
    li t5, 64
    li t6, 32
    mv s2, a1
    mv s1, a6
.l771_25:
    neg s5, t6
    sub s3, t4, t6
    srl s4, s1, s5
    bltz s3, .l771_26
    mv s5, s4
    j .l771_27
.l771_26:
    sub s6, t5, t6
    srl s5, s2, s5
    not s6, s6
    slli s7, s1, 1
    sll s6, s7, s6
    or s5, s5, s6
.l771_27:
    srai s3, s3, 31
    and s3, s3, s4
    or s3, s5, s3
    snez s3, s3
    addi s3, s3, -1
    and s3, s3, t6
    addi s5, s3, -32
    sll s4, s2, s3
    bltz s5, .l771_28
    mv s1, s4
    j .l771_29
.l771_28:
    sll s1, s1, s3
    not s6, s3
    srli s2, s2, 1
    srl s2, s2, s6
    or s1, s1, s2
.l771_29:
    srai s2, s5, 31
    and s2, s2, s4
    srli t6, t6, 1
    add t3, s3, t3
    bnez t6, .l771_25
    or t4, s2, s1
    seqz t4, t4
    add t3, t3, t4
    addi t4, t3, 64
.l771_21:
    li s1, 64
    not t3, t4
    srli t6, a1, 1
    sll t5, a6, t4
    blt t4, s1, .l771_30
    addi s3, t4, -96
    sll s2, a1, t4
    bltz s3, .l771_31
    mv t1, s2
    j .l771_32
.l771_30:
    addi s1, t4, -32
    sll s3, a3, t4
    bltz s1, .l771_33
    mv t1, s3
    j .l771_34
.l771_31:
    srl t1, t6, t3
    or t1, t5, t1
.l771_32:
    li s1, 0
    li t3, 0
    srai t5, s3, 31
    and t5, t5, s2
    j .l771_22
.l771_33:
    srli s2, a3, 1
    srl s2, s2, t3
    sll t1, t1, t4
    or t1, t1, s2
.l771_34:
    srai s2, s1, 31
    neg s4, t4
    li s5, 32
    sub s5, s5, t4
    srl s6, a6, s4
    bltz s5, .l771_35
    mv s4, s6
    j .l771_36
.l771_35:
    li s7, 64
    sub s7, s7, t4
    srl s4, a1, s4
    not s7, s7
    slli s8, a6, 1
    sll s7, s8, s7
    or s4, s4, s7
.l771_36:
    and s3, s2, s3
    sll s7, a1, t4
    srai s5, s5, 31
    and s5, s5, s6
    bltz s1, .l771_37
    mv t3, s7
    j .l771_38
.l771_37:
    srl t3, t6, t3
    or t3, t5, t3
.l771_38:
    or t1, s5, t1
    or t5, s4, s3
    and s1, s2, s7
.l771_22:
    li t6, 16
    sub s2, t6, t4
.l771_11:
    lw t6, 12(a2)
    lw t4, 8(a2)
    srli a2, a0, 16
    and s3, a2, t2
    beqz s3, .l771_39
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
    j .l771_40
.l771_39:
    lui a2, 16
    li t2, -1
    addi a2, a2, -1
    and s4, a5, t2
    and a7, a0, a2
    or a2, t4, s4
    or s3, t6, a7
    or a2, a2, s3
    beqz a2, .l771_41
    or a2, s4, a7
    beqz a2, .l771_42
    li a2, 0
    li s3, 32
    li s5, 64
    li s6, 32
    mv s8, s4
    mv t2, a7
.l771_43:
    neg s11, s6
    sub s9, s3, s6
    srl s10, t2, s11
    bltz s9, .l771_44
    mv s11, s10
    j .l771_45
.l771_44:
    sub ra, s5, s6
    srl s11, s8, s11
    not ra, ra
    slli s7, t2, 1
    sll s7, s7, ra
    or s11, s11, s7
.l771_45:
    srai s7, s9, 31
    and s7, s7, s10
    or s7, s11, s7
    snez s7, s7
    addi s7, s7, -1
    and s9, s7, s6
    addi s11, s9, -32
    sll s10, s8, s9
    bltz s11, .l771_46
    mv t2, s10
    j .l771_47
.l771_46:
    sll t2, t2, s9
    not s7, s9
    srli s8, s8, 1
    srl s7, s8, s7
    or t2, t2, s7
.l771_47:
    srai s7, s11, 31
    and s8, s7, s10
    srli s6, s6, 1
    add a2, s9, a2
    bnez s6, .l771_43
    or t2, s8, t2
    seqz t2, t2
    add a2, a2, t2
    bnez a2, .l771_48
    mv s6, t4
    mv s5, t6
    j .l771_49
.l771_41:
    li s3, 0
    mv s6, t4
    mv s5, t6
    j .l771_40
.l771_42:
    li s3, 32
    li s5, 64
    li s6, 32
    mv s8, t4
    mv s7, t6
.l771_50:
    neg s11, s6
    sub s9, s3, s6
    srl s10, s7, s11
    bltz s9, .l771_51
    mv s11, s10
    j .l771_52
.l771_51:
    sub t2, s5, s6
    srl s11, s8, s11
    not t2, t2
    slli ra, s7, 1
    sll t2, ra, t2
    or s11, s11, t2
.l771_52:
    srai t2, s9, 31
    and t2, t2, s10
    or t2, s11, t2
    snez t2, t2
    addi t2, t2, -1
    and s9, t2, s6
    addi s11, s9, -32
    sll s10, s8, s9
    bltz s11, .l771_53
    mv s7, s10
    j .l771_54
.l771_53:
    sll t2, s7, s9
    not s7, s9
    srli s8, s8, 1
    srl s7, s8, s7
    or s7, t2, s7
.l771_54:
    srai t2, s11, 31
    and s8, t2, s10
    srli s6, s6, 1
    add a2, s9, a2
    bnez s6, .l771_50
    or t2, s8, s7
    seqz t2, t2
    add a2, a2, t2
    addi a2, a2, 64
.l771_48:
    li t2, 64
    not s3, a2
    srli s6, t4, 1
    sll s5, t6, a2
    blt a2, t2, .l771_55
    addi s7, a2, -96
    sll s4, t4, a2
    lui s9, 524288
    bltz s7, .l771_56
    mv a7, s4
    j .l771_57
.l771_55:
    addi s7, a2, -32
    sll s9, s4, a2
    bltz s7, .l771_58
    mv t2, s9
    j .l771_59
.l771_56:
    srl a7, s6, s3
    or a7, s5, a7
.l771_57:
    li s6, 0
    li s5, 0
    srai t2, s7, 31
    and s4, t2, s4
    j .l771_60
.l771_58:
    srli t2, s4, 1
    srl t2, t2, s3
    sll a7, a7, a2
    or t2, a7, t2
.l771_59:
    srai s8, s7, 31
    neg s4, a2
    li a7, 32
    sub s10, a7, a2
    srl s11, t6, s4
    bltz s10, .l771_61
    mv s4, s11
    j .l771_62
.l771_61:
    li a7, 64
    sub a7, a7, a2
    srl s4, t4, s4
    not a7, a7
    slli ra, t6, 1
    sll a7, ra, a7
    or s4, s4, a7
.l771_62:
    and s9, s8, s9
    sll ra, t4, a2
    srai a7, s10, 31
    and s10, a7, s11
    bltz s7, .l771_63
    mv s5, ra
    j .l771_64
.l771_63:
    srl a7, s6, s3
    or s5, s5, a7
.l771_64:
    or a7, s10, t2
    or s4, s4, s9
    and s6, s8, ra
.l771_49:
    lui s9, 524288
.l771_60:
    li t2, 16
    sub s3, t2, a2
.l771_40:
    beqz t0, .l771_65
    srli a2, a5, 31
    slli t0, a0, 1
    or a2, t0, a2
    slli a5, a5, 1
    or a5, t4, a5
    or a2, t6, a2
    or a2, a5, a2
    beqz a2, .l771_66
    li a1, 0
    and a3, a4, s9
    and a2, a0, s9
    bge s2, s3, .l771_67
.l771_68:
    mv a0, a3
    mv t4, s2
    mv a4, t5
    mv t0, t1
    mv a5, s1
    mv a6, t3
    j .l771_69
.l771_65:
    mv a3, a5
    j .l771_13
.l771_66:
    mv t4, a1
    mv t6, a6
.l771_24:
    mv a0, a4
    j .l771_13
.l771_67:
    bne s2, s3, .l771_70
    xor a4, t5, s4
    xor a5, t1, a7
    beq t1, a7, .l771_71
    sltu a0, t1, a7
    j .l771_72
.l771_70:
    mv a0, a2
    mv t4, s3
    j .l771_73
.l771_71:
    sltu a0, t5, s4
.l771_72:
    or a4, a4, a5
    beq t3, s5, .l771_74
    sltu a5, t3, s5
    j .l771_75
.l771_74:
    sltu a5, s1, s6
.l771_75:
    beqz a4, .l771_76
    mv a5, a0
.l771_76:
    bnez a5, .l771_68
    mv a0, a2
    mv t4, s2
.l771_73:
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
.l771_69:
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
    blt s1, a4, .l771_77
    li t5, 128
.l771_77:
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
    bne s3, t4, .l771_78
    mv t4, t6
    j .l771_79
.l771_78:
    li t4, 128
    blt s1, t4, .l771_80
    li t4, 0
    or t1, t1, t6
    or t0, t0, t3
    or t0, t1, t0
    snez t1, t0
    li t0, 0
    li t3, 0
    j .l771_79
.l771_80:
    li t4, 64
    blt s1, t4, .l771_81
    addi t4, s1, -64
    seqz t4, t4
    neg s5, t5
    sll s2, t6, s5
    li s1, 96
    sub s6, s1, t5
    srai s1, s6, 31
    and s1, s1, s2
    bgez s6, .l771_82
    li s2, 128
    sub s2, s2, t5
    sll s5, t3, s5
    not s2, s2
    srli s6, t6, 1
    srl s2, s6, s2
    or s2, s5, s2
.l771_82:
    addi t4, t4, -1
    and s2, t4, s2
    and t4, t4, s1
    or t1, t4, t1
    or s1, s2, t0
    addi s2, t5, -96
    srl t0, t3, t5
    bltz s2, .l771_83
    mv t5, t0
    j .l771_84
.l771_81:
    not s2, t5
    addi s7, t5, -32
    srl s1, t3, t5
    bltz s7, .l771_85
    mv t4, s1
    j .l771_86
.l771_83:
    srl t4, t6, t5
    not t5, t5
    slli t3, t3, 1
    sll t3, t3, t5
    or t5, t4, t3
.l771_84:
    li t4, 0
    li t3, 0
    srai t6, s2, 31
    and t0, t6, t0
    or t1, t1, s1
    j .l771_87
.l771_85:
    srl t4, t6, t5
    slli s5, t3, 1
    sll s5, s5, s2
    or t4, t4, s5
.l771_86:
    li s5, 64
    sub s5, s5, t5
    neg s6, t5
    not s5, s5
    li s8, 32
    sub s8, s8, t5
    sll s10, t6, s6
    bltz s8, .l771_88
    mv t6, s10
    j .l771_89
.l771_88:
    sll t3, t3, s6
    srli t6, t6, 1
    srl t6, t6, s5
    or t6, t3, t6
.l771_89:
    srai t3, s7, 31
    srai s9, s8, 31
    and s10, s9, s10
    srl s11, t0, t5
    bltz s7, .l771_90
    mv t5, s11
    j .l771_91
.l771_90:
    srl t5, t1, t5
    slli s7, t0, 1
    sll s2, s7, s2
    or t5, t5, s2
.l771_91:
    and s2, t3, s11
    or t5, s10, t5
    sll s7, t1, s6
    bltz s8, .l771_92
    mv t1, s7
    j .l771_93
.l771_92:
    sll t0, t0, s6
    srli t1, t1, 1
    srl t1, t1, s5
    or t1, t0, t1
.l771_93:
    and t3, t3, s1
    or t0, t6, s2
    and t6, s9, s7
    or t1, t6, t1
.l771_87:
    snez t1, t1
    or t1, t5, t1
.l771_79:
    or a5, a5, a6
    srli a6, a7, 2
    or a7, s4, t2
    xor t2, a1, a1
    xor a0, a2, a0
    or a0, t2, a0
    or a3, a3, a4
    bnez a0, .l771_94
    add a4, t1, a3
    sltu a3, a4, t1
    add a0, t0, a7
    add a0, a0, a3
    beq a0, t0, .l771_95
    sltu a3, a0, t0
.l771_95:
    add a5, t4, a5
    sltu a7, a5, t4
    add a6, t3, a6
    add a7, a6, a7
    add a6, a5, a3
    sltu a5, a6, a5
    add a5, a7, a5
    j .l771_96
.l771_94:
    sltu a0, a5, t4
    sub a4, a6, t3
    sub a4, a4, a0
    sltu a0, a3, t1
    sub a6, a5, t4
    mv t2, a0
    beq a7, t0, .l771_97
    sltu t2, a7, t0
.l771_97:
    sltu a5, a6, t2
    sub a5, a4, a5
    sub a6, a6, t2
    sub a4, a7, t0
    sub a0, a4, a0
    sub a4, a3, t1
.l771_96:
    or a3, a6, a4
    or a7, a5, a0
    or a3, a3, a7
    beqz a3, .l771_98
    or a3, a6, a5
    addi s3, s3, 2
    beqz a3, .l771_99
    li a7, 0
    li a3, 32
    li t0, 64
    li t1, 32
    mv t3, a6
    mv t2, a5
.l771_100:
    neg t6, t1
    sub t4, a3, t1
    srl t5, t2, t6
    bltz t4, .l771_101
    mv t6, t5
    j .l771_102
.l771_101:
    sub s1, t0, t1
    srl t6, t3, t6
    not s1, s1
    slli s2, t2, 1
    sll s1, s2, s1
    or t6, t6, s1
.l771_102:
    srai t4, t4, 31
    and t4, t4, t5
    or t4, t6, t4
    snez t4, t4
    addi t4, t4, -1
    and t4, t4, t1
    addi t6, t4, -32
    sll t5, t3, t4
    bltz t6, .l771_103
    mv t2, t5
    j .l771_104
.l771_103:
    sll t2, t2, t4
    not s1, t4
    srli t3, t3, 1
    srl t3, t3, s1
    or t2, t2, t3
.l771_104:
    srai t3, t6, 31
    and t3, t3, t5
    srli t1, t1, 1
    add a7, t4, a7
    bnez t1, .l771_100
    or a3, t3, t2
    seqz a3, a3
    add a7, a7, a3
    sub a3, s3, a7
    bnez a7, .l771_105
    sw a6, 24(sp)
    sw a5, 28(sp)
    j .l771_106
.l771_98:
    li t4, 0
    li t6, 0
    li a0, 0
    j .l771_13
.l771_99:
    li a7, 32
    li t0, 64
    li t1, 32
    mv t3, a4
    mv t2, a0
.l771_107:
    neg t6, t1
    sub t4, a7, t1
    srl t5, t2, t6
    bltz t4, .l771_108
    mv t6, t5
    j .l771_109
.l771_108:
    sub s1, t0, t1
    srl t6, t3, t6
    not s1, s1
    slli s2, t2, 1
    sll s1, s2, s1
    or t6, t6, s1
.l771_109:
    srai t4, t4, 31
    and t4, t4, t5
    or t4, t6, t4
    snez t4, t4
    addi t4, t4, -1
    and t4, t4, t1
    addi t6, t4, -32
    sll t5, t3, t4
    bltz t6, .l771_110
    mv t2, t5
    j .l771_111
.l771_110:
    sll t2, t2, t4
    not s1, t4
    srli t3, t3, 1
    srl t3, t3, s1
    or t2, t2, t3
.l771_111:
    srai t3, t6, 31
    and t3, t3, t5
    srli t1, t1, 1
    add a3, t4, a3
    bnez t1, .l771_107
    or a7, t3, t2
    seqz a7, a7
    add a3, a3, a7
    addi a7, a3, 64
    sub a3, s3, a7
.l771_105:
    li t0, 64
    blt a7, t0, .l771_112
    addi a6, a7, -96
    sll a5, a4, a7
    bltz a6, .l771_113
    mv a0, a5
    j .l771_114
.l771_112:
    not t0, a7
    addi t1, a7, -32
    sll t2, a6, a7
    bltz t1, .l771_115
    mv a6, t2
    j .l771_116
.l771_113:
    not t0, a7
    srli a4, a4, 1
    srl a4, a4, t0
    sll a0, a0, a7
    or a0, a0, a4
.l771_114:
    srai a4, a6, 31
    and a4, a4, a5
    sw a4, 24(sp)
    sw a0, 28(sp)
    sw zero, 36(sp)
    sw zero, 32(sp)
    j .l771_117
.l771_115:
    srli a6, a6, 1
    srl a6, a6, t0
    sll a5, a5, a7
    or a6, a5, a6
.l771_116:
    srai a5, t1, 31
    and t2, a5, t2
    neg t5, a7
    li t3, 32
    sub t3, t3, a7
    srl t4, a0, t5
    bltz t3, .l771_118
    mv t5, t4
    j .l771_119
.l771_118:
    li t6, 64
    sub t6, t6, a7
    srl t5, a4, t5
    not t6, t6
    slli s1, a0, 1
    sll t6, s1, t6
    or t5, t5, t6
.l771_119:
    srai t3, t3, 31
    and t3, t3, t4
    or a6, t3, a6
    or t2, t5, t2
    sw a6, 28(sp)
    sw t2, 24(sp)
    sll a6, a4, a7
    bltz t1, .l771_120
    mv a0, a6
    j .l771_121
.l771_120:
    srli a4, a4, 1
    srl a4, a4, t0
    sll a0, a0, a7
    or a0, a0, a4
.l771_121:
    and a4, a5, a6
.l771_106:
    sw a4, 32(sp)
    sw a0, 36(sp)
.l771_117:
    mv a0, sp
    addi a4, sp, 24
    call __lasm_quad_pack
    lw a0, 12(sp)
    lw a3, 8(sp)
    lw t6, 4(sp)
    lw t4, 0(sp)
    j .l771_13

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
    beq t1, a5, .l773_0
    sltu t2, a5, t1
    j .l773_1
.l773_0:
    snez t2, a4
.l773_1:
    lw a6, 12(a1)
    lw t0, 8(a1)
    lw a5, 4(a1)
    lw a7, 0(a1)
    lw a1, 4(a2)
    lw a0, 0(a2)
    bnez t2, .l773_2
    or a2, a0, a1
    beqz a2, .l773_3
    lui a2, 524272
    xor a2, t1, a2
    or a2, a4, a2
    bnez a2, .l773_3
.l773_2:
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
    j .l773_4
.l773_3:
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
.l773_4:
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
    beq a1, t3, .l774_0
    and a1, t1, t3
    beq a1, t3, .l774_0
    srli a2, a4, 31
    slli a1, a7, 1
    or a2, a1, a2
    slli t3, a4, 1
    or t3, t3, a3
    or a2, a2, a5
    or a2, t3, a2
    beqz a2, .l774_1
    srli a2, t0, 31
    slli t3, t1, 1
    or a2, t3, a2
    slli t3, t0, 1
    or t3, t3, a0
    or a2, a2, a6
    or a2, t3, a2
    beqz a2, .l774_1
    lui t3, 8
    addi t3, t3, -1
    srli a1, a1, 17
    addi t4, t4, 1
    beqz a1, .l774_2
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
    j .l774_3
.l774_0:
    and t6, a7, t2
    and t5, a4, t4
    beq t6, t3, .l774_4
    sltu a2, t3, t6
    j .l774_5
.l774_1:
    li a0, 0
    li a3, 0
    li a4, 0
    mv s7, s8
    j .l774_6
.l774_4:
    snez a2, t5
.l774_5:
    lui s7, 524280
    bnez a2, .l774_7
    or a2, a3, a5
    beqz a2, .l774_8
    lui a2, 524272
    xor a2, t6, a2
    or a2, t5, a2
    beqz a2, .l774_7
.l774_8:
    and t2, t1, t2
    lui a2, 524272
    and t4, t0, t4
    beq t2, a2, .l774_9
    sltu a2, a2, t2
    beqz a2, .l774_10
    j .l774_7
.l774_2:
    slli a7, a7, 16
    srli a7, a7, 16
    or a1, a4, a3
    or a2, a7, a5
    or a1, a1, a2
    beqz a1, .l774_11
    or a1, a4, a7
    beqz a1, .l774_12
    li a1, 0
    li t5, 32
    li t6, 64
    li s1, 32
    mv s3, a4
    mv s2, a7
.l774_13:
    neg a2, s1
    sub s4, t5, s1
    srl s5, s2, a2
    bltz s4, .l774_14
    mv a2, s5
    j .l774_15
.l774_14:
    sub s6, t6, s1
    srl a2, s3, a2
    not s6, s6
    slli s7, s2, 1
    sll s6, s7, s6
    or a2, a2, s6
.l774_15:
    srai s4, s4, 31
    and s4, s4, s5
    or a2, a2, s4
    snez a2, a2
    addi a2, a2, -1
    and s4, a2, s1
    addi s6, s4, -32
    sll s5, s3, s4
    bltz s6, .l774_16
    mv s2, s5
    j .l774_17
.l774_16:
    sll a2, s2, s4
    not s2, s4
    srli s3, s3, 1
    srl s2, s3, s2
    or s2, a2, s2
.l774_17:
    srai a2, s6, 31
    and s3, a2, s5
    srli s1, s1, 1
    add a1, s4, a1
    bnez s1, .l774_13
    or a2, s3, s2
    seqz a2, a2
    add a1, a1, a2
    bnez a1, .l774_18
    j .l774_19
.l774_9:
    snez a2, t4
    bnez a2, .l774_7
.l774_10:
    or a2, a0, a6
    beqz a2, .l774_20
    lui a2, 524272
    xor a2, t2, a2
    or a2, t4, a2
    beqz a2, .l774_7
.l774_20:
    srli a2, a4, 31
    slli a7, a7, 1
    or a2, a7, a2
    slli a4, a4, 1
    or a3, a4, a3
    or a2, a2, a5
    or a2, a3, a2
    beqz a2, .l774_7
    srli a2, t0, 31
    slli t1, t1, 1
    or a2, t1, a2
    slli t0, t0, 1
    or a0, t0, a0
    or a2, a2, a6
    or a0, a0, a2
    beqz a0, .l774_21
    li a0, 0
    li a3, 0
    li a4, 0
    or s7, s8, t3
    j .l774_6
.l774_11:
    sw zero, 4(sp)
    j .l774_3
.l774_12:
    li t5, 32
    li t6, 64
    li s1, 32
    mv s3, a3
    mv s2, a5
.l774_22:
    neg a2, s1
    sub s4, t5, s1
    srl s5, s2, a2
    bltz s4, .l774_23
    mv a2, s5
    j .l774_24
.l774_23:
    sub s6, t6, s1
    srl a2, s3, a2
    not s6, s6
    slli s7, s2, 1
    sll s6, s7, s6
    or a2, a2, s6
.l774_24:
    srai s4, s4, 31
    and s4, s4, s5
    or a2, a2, s4
    snez a2, a2
    addi a2, a2, -1
    and s4, a2, s1
    addi s6, s4, -32
    sll s5, s3, s4
    bltz s6, .l774_25
    mv s2, s5
    j .l774_26
.l774_25:
    sll a2, s2, s4
    not s2, s4
    srli s3, s3, 1
    srl s2, s3, s2
    or s2, a2, s2
.l774_26:
    srai a2, s6, 31
    and s3, a2, s5
    srli s1, s1, 1
    add a1, s4, a1
    bnez s1, .l774_22
    or a2, s3, s2
    seqz a2, a2
    add a1, a1, a2
    addi a1, a1, 64
.l774_18:
    li a2, 64
    blt a1, a2, .l774_27
    addi t5, a1, -96
    sll a4, a3, a1
    bltz t5, .l774_28
    mv a7, a4
    j .l774_29
.l774_27:
    not t5, a1
    addi t6, a1, -32
    sll s2, a4, a1
    bltz t6, .l774_30
    mv a4, s2
    j .l774_31
.l774_28:
    not a2, a1
    srli a3, a3, 1
    srl a2, a3, a2
    sll a3, a5, a1
    or a7, a3, a2
.l774_29:
    li a3, 0
    li a5, 0
    srai a2, t5, 31
    and a4, a2, a4
    j .l774_19
.l774_30:
    srli a4, a4, 1
    srl a2, a4, t5
    sll a4, a7, a1
    or a4, a4, a2
.l774_31:
    srai s1, t6, 31
    neg a2, a1
    li a7, 32
    sub a7, a7, a1
    srl s4, a5, a2
    bltz a7, .l774_32
    mv s3, s4
    j .l774_33
.l774_32:
    li s3, 64
    sub s3, s3, a1
    srl a2, a3, a2
    not s3, s3
    slli s5, a5, 1
    sll s3, s5, s3
    or s3, a2, s3
.l774_33:
    and s2, s1, s2
    srai a2, a7, 31
    and a7, a2, s4
    sll s4, a3, a1
    bltz t6, .l774_34
    mv a5, s4
    j .l774_35
.l774_34:
    srli a3, a3, 1
    srl a2, a3, t5
    sll a5, a5, a1
    or a5, a5, a2
.l774_35:
    or a7, a7, a4
    or a4, s3, s2
    and a3, s1, s4
.l774_19:
    li a2, 16
    sub a2, a2, a1
    sw a2, 4(sp)
.l774_3:
    srli a1, t1, 16
    and a1, a1, t3
    sw s8, 12(sp)
    beqz a1, .l774_36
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
    j .l774_37
.l774_36:
    lui a1, 16
    li a2, -1
    addi a1, a1, -1
    and t0, t0, a2
    and t1, t1, a1
    or a1, t0, a0
    or a2, t1, a6
    or a1, a1, a2
    beqz a1, .l774_38
    li t2, 0
    li t3, 32
    li t4, 64
    li t5, 32
    or a1, t0, t1
    beqz a1, .l774_39
    mv s1, t0
    mv t6, t1
.l774_40:
    neg a2, t5
    sub a1, t3, t5
    srl s2, t6, a2
    bltz a1, .l774_41
    mv a2, s2
    j .l774_42
.l774_41:
    sub s3, t4, t5
    srl a2, s1, a2
    not s3, s3
    slli s4, t6, 1
    sll s3, s4, s3
    or a2, a2, s3
.l774_42:
    srai a1, a1, 31
    and a1, a1, s2
    or a1, a2, a1
    snez a1, a1
    addi a1, a1, -1
    and a1, a1, t5
    addi s3, a1, -32
    sll s2, s1, a1
    bltz s3, .l774_43
    mv t6, s2
    j .l774_44
.l774_43:
    sll a2, t6, a1
    not t6, a1
    srli s1, s1, 1
    srl t6, s1, t6
    or t6, a2, t6
.l774_44:
    srai a2, s3, 31
    and s1, a2, s2
    srli t5, t5, 1
    add t2, a1, t2
    bnez t5, .l774_40
    or a1, s1, t6
    seqz a1, a1
    add t2, t2, a1
    bnez t2, .l774_45
    j .l774_46
.l774_38:
    sw zero, 0(sp)
    j .l774_37
.l774_39:
    mv s1, a0
    mv t6, a6
.l774_47:
    neg a2, t5
    sub a1, t3, t5
    srl s2, t6, a2
    bltz a1, .l774_48
    mv a2, s2
    j .l774_49
.l774_48:
    sub s3, t4, t5
    srl a2, s1, a2
    not s3, s3
    slli s4, t6, 1
    sll s3, s4, s3
    or a2, a2, s3
.l774_49:
    srai a1, a1, 31
    and a1, a1, s2
    or a1, a2, a1
    snez a1, a1
    addi a1, a1, -1
    and a1, a1, t5
    addi s3, a1, -32
    sll s2, s1, a1
    bltz s3, .l774_50
    mv t6, s2
    j .l774_51
.l774_50:
    sll a2, t6, a1
    not t6, a1
    srli s1, s1, 1
    srl t6, s1, t6
    or t6, a2, t6
.l774_51:
    srai a2, s3, 31
    and s1, a2, s2
    srli t5, t5, 1
    add t2, a1, t2
    bnez t5, .l774_47
    or a1, s1, t6
    seqz a1, a1
    add a1, t2, a1
    addi t2, a1, 64
.l774_45:
    li a1, 64
    blt t2, a1, .l774_52
    addi t3, t2, -96
    sll t0, a0, t2
    bltz t3, .l774_53
    mv t1, t0
    j .l774_54
.l774_52:
    not t3, t2
    addi t4, t2, -32
    sll t6, t0, t2
    bltz t4, .l774_55
    mv t0, t6
    j .l774_56
.l774_53:
    not a1, t2
    srli a0, a0, 1
    srl a0, a0, a1
    sll a1, a6, t2
    or t1, a1, a0
.l774_54:
    li a0, 0
    li a6, 0
    srai a1, t3, 31
    and t0, a1, t0
    j .l774_46
.l774_55:
    srli a1, t0, 1
    srl a1, a1, t3
    sll a2, t1, t2
    or t0, a2, a1
.l774_56:
    srai t5, t4, 31
    neg a1, t2
    li a2, 32
    sub t1, a2, t2
    srl s1, a6, a1
    bltz t1, .l774_57
    mv a1, s1
    j .l774_58
.l774_57:
    li a2, 64
    sub a2, a2, t2
    srl a1, a0, a1
    not a2, a2
    slli s2, a6, 1
    sll a2, s2, a2
    or a1, a1, a2
.l774_58:
    and t6, t5, t6
    srai a2, t1, 31
    and t1, a2, s1
    sll s1, a0, t2
    bltz t4, .l774_59
    mv a6, s1
    j .l774_60
.l774_59:
    srli a0, a0, 1
    srl a0, a0, t3
    sll a2, a6, t2
    or a6, a2, a0
.l774_60:
    or t1, t1, t0
    or t0, a1, t6
    and a0, t5, s1
.l774_46:
    li a1, 16
    sub a1, a1, t2
    sw a1, 0(sp)
.l774_37:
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
    beq a6, s10, .l774_61
    sltu a5, a6, s10
.l774_61:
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
    beq s2, s8, .l774_62
    sltu s6, s2, s8
    j .l774_63
.l774_62:
    sltu s6, s1, s7
.l774_63:
    lw s7, 12(sp)
    add s11, s11, ra
    mulhu a7, t1, t2
    sltu t1, s3, t6
    add s10, s3, s10
    add s4, s4, s5
    beqz a1, .l774_64
    mv a5, s6
.l774_64:
    add a1, a7, t1
    sltu s3, s10, s3
    add t1, a6, s4
    add a7, s9, t5
    sltu t3, a7, s9
    add t1, t1, t3
    add t6, s10, s11
    beq t1, a6, .l774_65
    sltu t3, t1, a6
.l774_65:
    add a1, a1, s3
    sltu s3, t6, s10
    mul a4, t0, a4
    add a6, s1, t3
    sltu a2, a6, s1
    add s2, s2, a2
    or a2, a6, s2
    seqz t3, a2
    beq t1, s4, .l774_66
    sltu t5, t1, s4
    j .l774_67
.l774_66:
    sltu t5, a7, t5
.l774_67:
    add t0, a1, s3
    mul a1, a0, a3
    and a2, t3, t5
    add a3, a6, a4
    sltu a4, a3, a6
    add a0, s2, t4
    add a0, a0, a4
    add a5, a2, a5
    beq a0, s2, .l774_68
    sltu a4, a0, s2
.l774_68:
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
    beqz a1, .l774_7
    lui a3, 1048572
    or a1, a6, a5
    addi a3, a3, 2
    li a7, 0
    li t0, 32
    li t1, 64
    li t2, 32
    beqz a1, .l774_69
    mv t5, a6
    mv t4, a5
.l774_70:
    neg t3, t2
    sub a1, t0, t2
    srl t6, t4, t3
    bltz a1, .l774_71
    mv t3, t6
    j .l774_72
.l774_71:
    sub a2, t1, t2
    srl t3, t5, t3
    not a2, a2
    slli s1, t4, 1
    sll a2, s1, a2
    or t3, t3, a2
.l774_72:
    srai a1, a1, 31
    and a1, a1, t6
    or a1, t3, a1
    snez a1, a1
    addi a1, a1, -1
    and a1, a1, t2
    addi s1, a1, -32
    sll t6, t5, a1
    bltz s1, .l774_73
    mv t4, t6
    j .l774_74
.l774_73:
    sll a2, t4, a1
    not t3, a1
    srli t4, t5, 1
    srl t3, t4, t3
    or t4, a2, t3
.l774_74:
    srai s1, s1, 31
    and t5, s1, t6
    srli t2, t2, 1
    add a7, a1, a7
    bnez t2, .l774_70
    or a1, t5, t4
    seqz a1, a1
    add a7, a7, a1
    lw a1, 4(sp)
    add a3, a1, a3
    lw a1, 0(sp)
    add a3, a3, a1
    sub a3, a3, a7
    bnez a7, .l774_75
    sw a6, 40(sp)
    sw a5, 44(sp)
    sw a4, 48(sp)
    j .l774_76
.l774_7:
    li a0, 0
.l774_21:
    li a3, 0
    li a4, 0
.l774_6:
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
.l774_69:
    mv t5, a4
    mv t4, a0
.l774_77:
    neg t3, t2
    sub a1, t0, t2
    srl t6, t4, t3
    bltz a1, .l774_78
    mv t3, t6
    j .l774_79
.l774_78:
    sub a2, t1, t2
    srl t3, t5, t3
    not a2, a2
    slli s1, t4, 1
    sll a2, s1, a2
    or t3, t3, a2
.l774_79:
    srai a1, a1, 31
    and a1, a1, t6
    or a1, t3, a1
    snez a1, a1
    addi a1, a1, -1
    and a1, a1, t2
    addi s1, a1, -32
    sll t6, t5, a1
    bltz s1, .l774_80
    mv t4, t6
    j .l774_81
.l774_80:
    sll a2, t4, a1
    not t3, a1
    srli t4, t5, 1
    srl t3, t4, t3
    or t4, a2, t3
.l774_81:
    srai s1, s1, 31
    and t5, s1, t6
    srli t2, t2, 1
    add a7, a1, a7
    bnez t2, .l774_77
    or a1, t5, t4
    seqz a1, a1
    add a1, a7, a1
    addi a7, a1, 64
    lw a1, 4(sp)
    add a3, a1, a3
    lw a1, 0(sp)
    add a3, a3, a1
    sub a3, a3, a7
.l774_75:
    li a1, 64
    blt a7, a1, .l774_82
    addi a5, a7, -96
    sll a1, a4, a7
    bltz a5, .l774_83
    mv a0, a1
    j .l774_84
.l774_82:
    not a1, a7
    addi t0, a7, -32
    sll a2, a6, a7
    bltz t0, .l774_85
    mv a6, a2
    j .l774_86
.l774_83:
    not a2, a7
    srli a4, a4, 1
    srl a2, a4, a2
    sll a0, a0, a7
    or a0, a0, a2
.l774_84:
    srai a5, a5, 31
    and a1, a5, a1
    sw a1, 40(sp)
    sw a0, 44(sp)
    sw zero, 52(sp)
    sw zero, 48(sp)
    j .l774_87
.l774_85:
    srli a6, a6, 1
    srl a6, a6, a1
    sll a5, a5, a7
    or a6, a5, a6
.l774_86:
    srai a5, t0, 31
    and t1, a5, a2
    neg a2, a7
    li t2, 32
    sub t2, t2, a7
    srl t3, a0, a2
    bltz t2, .l774_88
    mv a2, t3
    j .l774_89
.l774_88:
    li t4, 64
    sub t4, t4, a7
    srl a2, a4, a2
    not t4, t4
    slli t5, a0, 1
    sll t4, t5, t4
    or a2, a2, t4
.l774_89:
    srai t2, t2, 31
    and t2, t2, t3
    or a6, t2, a6
    or a2, a2, t1
    sw a6, 44(sp)
    sw a2, 40(sp)
    sll a2, a4, a7
    bltz t0, .l774_90
    mv a0, a2
    j .l774_91
.l774_90:
    srli a4, a4, 1
    srl a1, a4, a1
    sll a0, a0, a7
    or a0, a0, a1
.l774_91:
    and a2, a5, a2
    sw a2, 48(sp)
.l774_76:
    sw a0, 52(sp)
.l774_87:
    addi a0, sp, 16
    addi a4, sp, 40
    li a1, 0
    mv a2, s7
    call __lasm_quad_pack
    lw s7, 28(sp)
    lw a4, 24(sp)
    lw a3, 20(sp)
    lw a0, 16(sp)
    j .l774_6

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
    beq t3, t0, .l775_0
    and a1, a7, t0
    beq a1, t0, .l775_0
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
    beqz t4, .l775_1
    beqz t3, .l775_2
    lui t4, 8
    addi t4, t4, -1
    srli t0, a1, 17
    addi t3, t6, 1
    beqz t0, .l775_3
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
    j .l775_4
.l775_0:
    and t4, t5, t2
    and a6, a6, t6
    beq t4, t0, .l775_5
    sltu s1, t0, t4
    j .l775_6
.l775_5:
    snez s1, a6
.l775_6:
    lui a1, 524280
    beqz s1, .l775_7
.l775_8:
    li a0, 0
.l775_9:
    li a3, 0
    li a4, 0
    j .l775_10
.l775_7:
    or a4, a5, a4
    beqz a4, .l775_11
    lui a4, 524272
    xor a4, t4, a4
    or a4, a6, a4
    bnez a4, .l775_11
    li a0, 0
    li a3, 0
    j .l775_10
.l775_1:
    li a0, 0
    li a3, 0
    li a4, 0
    beqz t3, .l775_12
    or a1, a2, t0
    j .l775_10
.l775_11:
    and a4, a7, t2
    lui a6, 524272
    and a5, t1, t6
    beq a4, a6, .l775_13
    sltu a6, a6, a4
    bnez a6, .l775_8
    j .l775_14
.l775_2:
    li a0, 0
    li a3, 0
    li a4, 0
    mv a1, a2
    j .l775_10
.l775_3:
    slli a1, t5, 16
    srli a1, a1, 16
    or t0, a6, a5
    or t5, a1, a4
    or t0, t0, t5
    beqz t0, .l775_4
    or t0, a6, a1
    beqz t0, .l775_15
    li t0, 0
    li t5, 32
    li t6, 64
    li s1, 32
    mv s3, a6
    mv s2, a1
.l775_16:
    neg s6, s1
    sub s4, t5, s1
    srl s5, s2, s6
    bltz s4, .l775_17
    mv s6, s5
    j .l775_18
.l775_17:
    sub s7, t6, s1
    srl s6, s3, s6
    not s7, s7
    slli s8, s2, 1
    sll s7, s8, s7
    or s6, s6, s7
.l775_18:
    srai s4, s4, 31
    and s4, s4, s5
    or s4, s6, s4
    snez s4, s4
    addi s4, s4, -1
    and s4, s4, s1
    addi s6, s4, -32
    sll s5, s3, s4
    bltz s6, .l775_19
    mv s2, s5
    j .l775_20
.l775_19:
    sll s2, s2, s4
    not s7, s4
    srli s3, s3, 1
    srl s3, s3, s7
    or s2, s2, s3
.l775_20:
    srai s3, s6, 31
    and s3, s3, s5
    srli s1, s1, 1
    add t0, s4, t0
    bnez s1, .l775_16
    or t5, s3, s2
    seqz t5, t5
    add t0, t0, t5
    bnez t0, .l775_21
    j .l775_22
.l775_12:
    lui a1, 524280
    j .l775_10
.l775_13:
    snez a6, a5
    bnez a6, .l775_8
.l775_14:
    or a0, a3, a0
    beqz a0, .l775_23
    lui a0, 524272
    xor a0, a4, a0
    or a0, a5, a0
    beqz a0, .l775_9
.l775_23:
    and a0, t5, a7
    and a0, a0, t0
    lui a5, 524272
    beq a0, a5, .l775_8
    li a0, 0
    li a3, 0
    li a4, 0
    xor a1, t3, a5
    snez a1, a1
    addi a1, a1, -1
    and a1, a1, t0
    or a1, a2, a1
    j .l775_10
.l775_15:
    li t5, 32
    li t6, 64
    li s1, 32
    mv s3, a5
    mv s2, a4
.l775_24:
    neg s6, s1
    sub s4, t5, s1
    srl s5, s2, s6
    bltz s4, .l775_25
    mv s6, s5
    j .l775_26
.l775_25:
    sub s7, t6, s1
    srl s6, s3, s6
    not s7, s7
    slli s8, s2, 1
    sll s7, s8, s7
    or s6, s6, s7
.l775_26:
    srai s4, s4, 31
    and s4, s4, s5
    or s4, s6, s4
    snez s4, s4
    addi s4, s4, -1
    and s4, s4, s1
    addi s6, s4, -32
    sll s5, s3, s4
    bltz s6, .l775_27
    mv s2, s5
    j .l775_28
.l775_27:
    sll s2, s2, s4
    not s7, s4
    srli s3, s3, 1
    srl s3, s3, s7
    or s2, s2, s3
.l775_28:
    srai s3, s6, 31
    and s3, s3, s5
    srli s1, s1, 1
    add t0, s4, t0
    bnez s1, .l775_24
    or t5, s3, s2
    seqz t5, t5
    add t0, t0, t5
    addi t0, t0, 64
.l775_21:
    li t5, 64
    blt t0, t5, .l775_29
    addi t5, t0, -96
    sll a6, a5, t0
    bltz t5, .l775_30
    mv a1, a6
    j .l775_31
.l775_29:
    not t5, t0
    addi t6, t0, -32
    sll s2, a6, t0
    bltz t6, .l775_32
    mv a1, s2
    j .l775_33
.l775_30:
    not a1, t0
    srli a5, a5, 1
    srl a1, a5, a1
    sll a4, a4, t0
    or a1, a4, a1
.l775_31:
    li a5, 0
    li a4, 0
    srai t5, t5, 31
    and a6, t5, a6
    j .l775_22
.l775_32:
    srli a6, a6, 1
    srl a6, a6, t5
    sll a1, a1, t0
    or a1, a1, a6
.l775_33:
    srai s1, t6, 31
    neg a6, t0
    li s3, 32
    sub s3, s3, t0
    srl s4, a4, a6
    bltz s3, .l775_34
    mv a6, s4
    j .l775_35
.l775_34:
    li s5, 64
    sub s5, s5, t0
    srl a6, a5, a6
    not s5, s5
    slli s6, a4, 1
    sll s5, s6, s5
    or a6, a6, s5
.l775_35:
    and s2, s1, s2
    srai s3, s3, 31
    and s4, s3, s4
    sll s3, a5, t0
    bltz t6, .l775_36
    mv a4, s3
    j .l775_37
.l775_36:
    srli a5, a5, 1
    srl a5, a5, t5
    sll a4, a4, t0
    or a4, a4, a5
.l775_37:
    or a1, s4, a1
    or a6, a6, s2
    and a5, s1, s3
.l775_22:
    li t5, 16
    sub t0, t5, t0
.l775_4:
    srli t5, a7, 16
    and t5, t5, t4
    beqz t5, .l775_38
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
    j .l775_39
.l775_38:
    lui t2, 16
    li t3, -1
    addi t2, t2, -1
    and t1, t1, t3
    and a7, a7, t2
    or t2, t1, a3
    or t3, a7, a0
    or t2, t2, t3
    beqz t2, .l775_40
    or t2, t1, a7
    beqz t2, .l775_41
    li t2, 0
    li t3, 32
    li t4, 64
    li t5, 32
    mv s1, t1
    mv t6, a7
.l775_42:
    neg s4, t5
    sub s2, t3, t5
    srl s3, t6, s4
    bltz s2, .l775_43
    mv s4, s3
    j .l775_44
.l775_43:
    sub s5, t4, t5
    srl s4, s1, s4
    not s5, s5
    slli s6, t6, 1
    sll s5, s6, s5
    or s4, s4, s5
.l775_44:
    srai s2, s2, 31
    and s2, s2, s3
    or s2, s4, s2
    snez s2, s2
    addi s2, s2, -1
    and s2, s2, t5
    addi s4, s2, -32
    sll s3, s1, s2
    bltz s4, .l775_45
    mv t6, s3
    j .l775_46
.l775_45:
    sll t6, t6, s2
    not s5, s2
    srli s1, s1, 1
    srl s1, s1, s5
    or t6, t6, s1
.l775_46:
    srai s1, s4, 31
    and s1, s1, s3
    srli t5, t5, 1
    add t2, s2, t2
    bnez t5, .l775_42
    or t3, s1, t6
    seqz t3, t3
    add t2, t2, t3
    bnez t2, .l775_47
    j .l775_48
.l775_40:
    li t5, 0
    j .l775_39
.l775_41:
    li t3, 32
    li t4, 64
    li t5, 32
    mv s1, a3
    mv t6, a0
.l775_49:
    neg s4, t5
    sub s2, t3, t5
    srl s3, t6, s4
    bltz s2, .l775_50
    mv s4, s3
    j .l775_51
.l775_50:
    sub s5, t4, t5
    srl s4, s1, s4
    not s5, s5
    slli s6, t6, 1
    sll s5, s6, s5
    or s4, s4, s5
.l775_51:
    srai s2, s2, 31
    and s2, s2, s3
    or s2, s4, s2
    snez s2, s2
    addi s2, s2, -1
    and s2, s2, t5
    addi s4, s2, -32
    sll s3, s1, s2
    bltz s4, .l775_52
    mv t6, s3
    j .l775_53
.l775_52:
    sll t6, t6, s2
    not s5, s2
    srli s1, s1, 1
    srl s1, s1, s5
    or t6, t6, s1
.l775_53:
    srai s1, s4, 31
    and s1, s1, s3
    srli t5, t5, 1
    add t2, s2, t2
    bnez t5, .l775_49
    or t3, s1, t6
    seqz t3, t3
    add t2, t2, t3
    addi t2, t2, 64
.l775_47:
    li t3, 64
    blt t2, t3, .l775_54
    addi t3, t2, -96
    sll t1, a3, t2
    bltz t3, .l775_55
    mv a7, t1
    j .l775_56
.l775_54:
    not t3, t2
    addi t4, t2, -32
    sll t6, t1, t2
    bltz t4, .l775_57
    mv a7, t6
    j .l775_58
.l775_55:
    not a7, t2
    srli a3, a3, 1
    srl a3, a3, a7
    sll a0, a0, t2
    or a7, a0, a3
.l775_56:
    li a3, 0
    li a0, 0
    srai t3, t3, 31
    and t1, t3, t1
    j .l775_48
.l775_57:
    srli t1, t1, 1
    srl t1, t1, t3
    sll a7, a7, t2
    or a7, a7, t1
.l775_58:
    srai t5, t4, 31
    neg t1, t2
    li s1, 32
    sub s1, s1, t2
    srl s2, a0, t1
    bltz s1, .l775_59
    mv t1, s2
    j .l775_60
.l775_59:
    li s3, 64
    sub s3, s3, t2
    srl t1, a3, t1
    not s3, s3
    slli s4, a0, 1
    sll s3, s4, s3
    or t1, t1, s3
.l775_60:
    and t6, t5, t6
    srai s1, s1, 31
    and s2, s1, s2
    sll s1, a3, t2
    bltz t4, .l775_61
    mv a0, s1
    j .l775_62
.l775_61:
    srli a3, a3, 1
    srl a3, a3, t3
    sll a0, a0, t2
    or a0, a0, a3
.l775_62:
    or a7, s2, a7
    or t1, t1, t6
    and a3, t5, s1
.l775_48:
    li t3, 16
    sub t5, t3, t2
.l775_39:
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
    beq t4, a5, .l775_63
    sltu a3, t4, a5
    j .l775_64
.l775_63:
    sltu a3, t3, a4
.l775_64:
    lui s4, 4
    or a0, t6, s1
    or t1, t1, s2
    or s1, s3, s5
    beq t2, a7, .l775_65
    sltu t6, t2, a7
    j .l775_66
.l775_65:
    sltu t6, a0, t1
.l775_66:
    addi s4, s4, -2
    sub t0, t0, t5
    beqz s1, .l775_67
    mv t6, a3
.l775_67:
    add a3, t0, s4
    bnez t6, .l775_68
    addi a3, a3, 1
    j .l775_69
.l775_68:
    andi a6, a6, -2
    srli t0, t2, 31
    or t3, t0, a6
    srli a6, a0, 31
    slli t2, t2, 1
    or t2, t2, a6
    slli a0, a0, 1
    mv t4, a1
.l775_69:
    li a6, 0
    li a1, 0
    li t0, 0
    li t5, 0
    li t6, 1
    li s3, 128
    li s1, 64
    li s2, 12
.l775_70:
    mv s4, s3
    beq t4, a5, .l775_71
    sltu s3, t4, a5
    bne t2, a7, .l775_72
.l775_73:
    sltu s5, a0, t1
    j .l775_74
.l775_71:
    sltu s3, t3, a4
    beq t2, a7, .l775_73
.l775_72:
    sltu s5, t2, a7
.l775_74:
    xor s6, t3, a4
    xor s7, t4, a5
    or s6, s6, s7
    beqz s6, .l775_75
    mv s5, s3
.l775_75:
    addi s3, s4, -1
    bnez s5, .l775_76
    sltu s5, a0, t1
    mv s6, s5
    beq t2, a7, .l775_77
    sltu s6, t2, a7
.l775_77:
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
    bltu s3, s1, .l775_78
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
    j .l775_76
.l775_78:
    sll s4, t6, s3
    addi s5, s3, -32
    slti s6, s5, 0
    addi s6, s6, -1
    and s6, s6, s4
    srai s5, s5, 31
    and s4, s5, s4
    or a6, s4, a6
    or a1, s6, a1
.l775_76:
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
    bltu s2, s3, .l775_70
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
.l775_10:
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
    beq t2, a0, .l777_0
    sltu a5, a0, t2
    j .l777_1
.l777_0:
    snez a5, a4
.l777_1:
    li a0, 1
    bnez a5, .l777_2
    lw a5, 4(a2)
    lw a2, 0(a2)
    lw a7, 12(a1)
    lw t0, 8(a1)
    lw a6, 4(a1)
    lw a1, 0(a1)
    or t3, a2, a5
    beqz t3, .l777_3
    lui t3, 524272
    xor t2, t2, t3
    or t2, a4, t2
    bnez t2, .l777_3
.l777_2:
    ret
.l777_3:
    lui t2, 524288
    li t3, -1
    addi t2, t2, -1
    and t2, a7, t2
    lui t4, 524272
    and t3, t0, t3
    beq t2, t4, .l777_4
    sltu t4, t4, t2
    bnez t4, .l777_2
    j .l777_5
.l777_4:
    snez t4, t3
    bnez t4, .l777_2
.l777_5:
    or t4, a1, a6
    beqz t4, .l777_6
    lui t4, 524272
    xor t2, t2, t4
    or t2, t3, t2
    beqz t2, .l777_2
.l777_6:
    srli t2, a4, 31
    or t1, t1, t2
    slli t2, a4, 1
    or t2, t2, a2
    or t1, t1, a5
    or t1, t2, t1
    bnez t1, .l777_7
    srli t1, t0, 31
    slli t2, a7, 1
    or t1, t2, t1
    slli t2, t0, 1
    or t2, t2, a1
    or t1, t1, a6
    or t1, t2, t1
    beqz t1, .l777_8
.l777_7:
    srli t1, a3, 31
    srli t2, a7, 31
    bne t1, t2, .l777_2
    xor a0, a4, t0
    xor a3, a3, a7
    or a0, a0, a3
    xor a1, a2, a1
    xor a2, a5, a6
    or a1, a1, a2
    or a0, a0, a1
    snez a0, a0
    ret
.l777_8:
    li a0, 0
    ret

__netf2:
    mv a2, a0
    lw a3, 12(a0)
    lw a4, 8(a0)
    slli t1, a3, 1
    srli t2, t1, 1
    lui a0, 524272
    beq t2, a0, .l778_0
    sltu a5, a0, t2
    j .l778_1
.l778_0:
    snez a5, a4
.l778_1:
    li a0, 1
    bnez a5, .l778_2
    lw a5, 4(a2)
    lw a2, 0(a2)
    lw a7, 12(a1)
    lw t0, 8(a1)
    lw a6, 4(a1)
    lw a1, 0(a1)
    or t3, a2, a5
    beqz t3, .l778_3
    lui t3, 524272
    xor t2, t2, t3
    or t2, a4, t2
    bnez t2, .l778_3
.l778_2:
    ret
.l778_3:
    lui t2, 524288
    li t3, -1
    addi t2, t2, -1
    and t2, a7, t2
    lui t4, 524272
    and t3, t0, t3
    beq t2, t4, .l778_4
    sltu t4, t4, t2
    bnez t4, .l778_2
    j .l778_5
.l778_4:
    snez t4, t3
    bnez t4, .l778_2
.l778_5:
    or t4, a1, a6
    beqz t4, .l778_6
    lui t4, 524272
    xor t2, t2, t4
    or t2, t3, t2
    beqz t2, .l778_2
.l778_6:
    srli t2, a4, 31
    or t1, t1, t2
    slli t2, a4, 1
    or t2, t2, a2
    or t1, t1, a5
    or t1, t2, t1
    bnez t1, .l778_7
    srli t1, t0, 31
    slli t2, a7, 1
    or t1, t2, t1
    slli t2, t0, 1
    or t2, t2, a1
    or t1, t1, a6
    or t1, t2, t1
    beqz t1, .l778_8
.l778_7:
    srli t1, a3, 31
    srli t2, a7, 31
    bne t1, t2, .l778_2
    xor a0, a4, t0
    xor a3, a3, a7
    or a0, a0, a3
    xor a1, a2, a1
    xor a2, a5, a6
    or a1, a1, a2
    or a0, a0, a1
    snez a0, a0
    ret
.l778_8:
    li a0, 0
    ret

__lttf2:
    mv a2, a0
    lw a3, 12(a0)
    lw a4, 8(a0)
    slli t1, a3, 1
    srli t2, t1, 1
    lui a0, 524272
    beq t2, a0, .l779_0
    sltu a5, a0, t2
    j .l779_1
.l779_0:
    snez a5, a4
.l779_1:
    li a0, 2
    bnez a5, .l779_2
    lw a6, 12(a1)
    lw a5, 4(a2)
    lw a2, 0(a2)
    lw t0, 8(a1)
    lw a7, 4(a1)
    lw a1, 0(a1)
    or t3, a2, a5
    beqz t3, .l779_3
    lui t3, 524272
    xor t2, t2, t3
    or t2, a4, t2
    bnez t2, .l779_3
.l779_2:
    ret
.l779_3:
    lui t2, 524288
    li t3, -1
    addi t2, t2, -1
    and t2, a6, t2
    lui t4, 524272
    and t3, t0, t3
    beq t2, t4, .l779_4
    sltu t4, t4, t2
    bnez t4, .l779_2
    j .l779_5
.l779_4:
    snez t4, t3
    bnez t4, .l779_2
.l779_5:
    or t4, a1, a7
    beqz t4, .l779_6
    lui t4, 524272
    xor t2, t2, t4
    or t2, t3, t2
    beqz t2, .l779_2
.l779_6:
    srli a0, a4, 31
    or a0, t1, a0
    slli t1, a4, 1
    or t1, t1, a2
    or a0, a0, a5
    or a0, t1, a0
    bnez a0, .l779_7
    srli a0, t0, 31
    slli t1, a6, 1
    or a0, t1, a0
    slli t1, t0, 1
    or t1, t1, a1
    or a0, a0, a7
    or a0, t1, a0
    beqz a0, .l779_2
.l779_7:
    srli a0, a3, 31
    srli t1, a6, 31
    bne a0, t1, .l779_8
    xor t1, a4, t0
    xor t2, a3, a6
    or t1, t1, t2
    bnez t1, .l779_9
    xor a3, a2, a1
    xor a4, a5, a7
    or a3, a3, a4
    bnez a3, .l779_10
    li a0, 0
    ret
.l779_8:
    srai a3, a3, 31
    ori a0, a3, 1
    ret
.l779_9:
    beq a3, a6, .l779_11
    sltu a1, a3, a6
    j .l779_12
.l779_10:
    beq a5, a7, .l779_13
    sltu a1, a5, a7
    j .l779_12
.l779_11:
    sltu a1, a4, t0
    j .l779_12
.l779_13:
    sltu a1, a2, a1
.l779_12:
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
    beq t2, a0, .l780_0
    sltu a5, a0, t2
    j .l780_1
.l780_0:
    snez a5, a4
.l780_1:
    li a0, 2
    bnez a5, .l780_2
    lw a6, 12(a1)
    lw a5, 4(a2)
    lw a2, 0(a2)
    lw t0, 8(a1)
    lw a7, 4(a1)
    lw a1, 0(a1)
    or t3, a2, a5
    beqz t3, .l780_3
    lui t3, 524272
    xor t2, t2, t3
    or t2, a4, t2
    bnez t2, .l780_3
.l780_2:
    ret
.l780_3:
    lui t2, 524288
    li t3, -1
    addi t2, t2, -1
    and t2, a6, t2
    lui t4, 524272
    and t3, t0, t3
    beq t2, t4, .l780_4
    sltu t4, t4, t2
    bnez t4, .l780_2
    j .l780_5
.l780_4:
    snez t4, t3
    bnez t4, .l780_2
.l780_5:
    or t4, a1, a7
    beqz t4, .l780_6
    lui t4, 524272
    xor t2, t2, t4
    or t2, t3, t2
    beqz t2, .l780_2
.l780_6:
    srli a0, a4, 31
    or a0, t1, a0
    slli t1, a4, 1
    or t1, t1, a2
    or a0, a0, a5
    or a0, t1, a0
    bnez a0, .l780_7
    srli a0, t0, 31
    slli t1, a6, 1
    or a0, t1, a0
    slli t1, t0, 1
    or t1, t1, a1
    or a0, a0, a7
    or a0, t1, a0
    beqz a0, .l780_2
.l780_7:
    srli a0, a3, 31
    srli t1, a6, 31
    bne a0, t1, .l780_8
    xor t1, a4, t0
    xor t2, a3, a6
    or t1, t1, t2
    bnez t1, .l780_9
    xor a3, a2, a1
    xor a4, a5, a7
    or a3, a3, a4
    bnez a3, .l780_10
    li a0, 0
    ret
.l780_8:
    srai a3, a3, 31
    ori a0, a3, 1
    ret
.l780_9:
    beq a3, a6, .l780_11
    sltu a1, a3, a6
    j .l780_12
.l780_10:
    beq a5, a7, .l780_13
    sltu a1, a5, a7
    j .l780_12
.l780_11:
    sltu a1, a4, t0
    j .l780_12
.l780_13:
    sltu a1, a2, a1
.l780_12:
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
    beq t3, a0, .l781_0
    sltu a5, a0, t3
    j .l781_1
.l781_0:
    snez a5, a4
.l781_1:
    li a0, -1
    bnez a5, .l781_2
    lw a6, 12(a1)
    lw a5, 4(a2)
    lw a2, 0(a2)
    lw t0, 8(a1)
    lw a7, 4(a1)
    lw a1, 0(a1)
    or t4, a2, a5
    li a0, -1
    beqz t4, .l781_3
    lui t4, 524272
    xor t3, t3, t4
    or t3, a4, t3
    bnez t3, .l781_3
.l781_2:
    ret
.l781_3:
    lui t3, 524288
    addi t3, t3, -1
    and t3, a6, t3
    lui t4, 524272
    and t2, t0, t2
    beq t3, t4, .l781_4
    sltu t4, t4, t3
    bnez t4, .l781_2
    j .l781_5
.l781_4:
    snez t4, t2
    bnez t4, .l781_2
.l781_5:
    or t4, a1, a7
    beqz t4, .l781_6
    lui t4, 524272
    xor t3, t3, t4
    or t2, t2, t3
    beqz t2, .l781_2
.l781_6:
    srli a0, a4, 31
    or a0, t1, a0
    slli t1, a4, 1
    or t1, t1, a2
    or a0, a0, a5
    or a0, t1, a0
    bnez a0, .l781_7
    srli a0, t0, 31
    slli t1, a6, 1
    or a0, t1, a0
    slli t1, t0, 1
    or t1, t1, a1
    or a0, a0, a7
    or a0, t1, a0
    beqz a0, .l781_2
.l781_7:
    srli a0, a3, 31
    srli t1, a6, 31
    bne a0, t1, .l781_8
    xor t1, a4, t0
    xor t2, a3, a6
    or t1, t1, t2
    bnez t1, .l781_9
    xor a3, a2, a1
    xor a4, a5, a7
    or a3, a3, a4
    bnez a3, .l781_10
    li a0, 0
    ret
.l781_8:
    srai a3, a3, 31
    ori a0, a3, 1
    ret
.l781_9:
    beq a3, a6, .l781_11
    sltu a1, a3, a6
    j .l781_12
.l781_10:
    beq a5, a7, .l781_13
    sltu a1, a5, a7
    j .l781_12
.l781_11:
    sltu a1, a4, t0
    j .l781_12
.l781_13:
    sltu a1, a2, a1
.l781_12:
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
    beq t3, a0, .l782_0
    sltu a5, a0, t3
    j .l782_1
.l782_0:
    snez a5, a4
.l782_1:
    li a0, -1
    bnez a5, .l782_2
    lw a6, 12(a1)
    lw a5, 4(a2)
    lw a2, 0(a2)
    lw t0, 8(a1)
    lw a7, 4(a1)
    lw a1, 0(a1)
    or t4, a2, a5
    li a0, -1
    beqz t4, .l782_3
    lui t4, 524272
    xor t3, t3, t4
    or t3, a4, t3
    bnez t3, .l782_3
.l782_2:
    ret
.l782_3:
    lui t3, 524288
    addi t3, t3, -1
    and t3, a6, t3
    lui t4, 524272
    and t2, t0, t2
    beq t3, t4, .l782_4
    sltu t4, t4, t3
    bnez t4, .l782_2
    j .l782_5
.l782_4:
    snez t4, t2
    bnez t4, .l782_2
.l782_5:
    or t4, a1, a7
    beqz t4, .l782_6
    lui t4, 524272
    xor t3, t3, t4
    or t2, t2, t3
    beqz t2, .l782_2
.l782_6:
    srli a0, a4, 31
    or a0, t1, a0
    slli t1, a4, 1
    or t1, t1, a2
    or a0, a0, a5
    or a0, t1, a0
    bnez a0, .l782_7
    srli a0, t0, 31
    slli t1, a6, 1
    or a0, t1, a0
    slli t1, t0, 1
    or t1, t1, a1
    or a0, a0, a7
    or a0, t1, a0
    beqz a0, .l782_2
.l782_7:
    srli a0, a3, 31
    srli t1, a6, 31
    bne a0, t1, .l782_8
    xor t1, a4, t0
    xor t2, a3, a6
    or t1, t1, t2
    bnez t1, .l782_9
    xor a3, a2, a1
    xor a4, a5, a7
    or a3, a3, a4
    bnez a3, .l782_10
    li a0, 0
    ret
.l782_8:
    srai a3, a3, 31
    ori a0, a3, 1
    ret
.l782_9:
    beq a3, a6, .l782_11
    sltu a1, a3, a6
    j .l782_12
.l782_10:
    beq a5, a7, .l782_13
    sltu a1, a5, a7
    j .l782_12
.l782_11:
    sltu a1, a4, t0
    j .l782_12
.l782_13:
    sltu a1, a2, a1
.l782_12:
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
    beq t0, a2, .l783_0
    sltu t1, a2, t0
    j .l783_1
.l783_0:
    snez t1, a5
.l783_1:
    lw a6, 12(a1)
    lw a3, 8(a1)
    li a4, -1
    addi a7, a7, -1
    li a2, 1
    bnez t1, .l783_2
    lui a2, 524272
    xor a2, t0, a2
    or a2, a5, a2
    bnez a2, .l783_3
    lw a2, 4(a0)
    lw a0, 0(a0)
    or a0, a0, a2
    snez a2, a0
    j .l783_2
.l783_3:
    li a2, 0
.l783_2:
    and a0, a6, a7
    lui a5, 524272
    and a3, a3, a4
    beq a0, a5, .l783_4
    sltu a5, a5, a0
    j .l783_5
.l783_4:
    snez a5, a3
.l783_5:
    li a4, 1
    bnez a5, .l783_6
    lui a4, 524272
    xor a0, a0, a4
    or a0, a3, a0
    bnez a0, .l783_7
    lw a0, 4(a1)
    lw a1, 0(a1)
    or a0, a1, a0
    snez a4, a0
    j .l783_6
.l783_7:
    li a4, 0
.l783_6:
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
    beqz a4, .l784_0
    li a3, 2047
    bne a4, a3, .l784_1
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
    j .l784_2
.l784_0:
    or a3, a0, a1
    beqz a3, .l784_3
    li a3, 0
    li a4, 32
    li a5, 64
    li a6, 32
    mv t0, a0
    mv a7, a1
.l784_4:
    neg t3, a6
    sub t1, a4, a6
    srl t2, a7, t3
    bltz t1, .l784_5
    mv t3, t2
    j .l784_6
.l784_5:
    sub t4, a5, a6
    srl t3, t0, t3
    not t4, t4
    slli t5, a7, 1
    sll t4, t5, t4
    or t3, t3, t4
.l784_6:
    srai t1, t1, 31
    and t1, t1, t2
    or t1, t3, t1
    snez t1, t1
    addi t1, t1, -1
    and t1, t1, a6
    addi t3, t1, -32
    sll t2, t0, t1
    bltz t3, .l784_7
    mv a7, t2
    j .l784_8
.l784_7:
    sll a7, a7, t1
    not t4, t1
    srli t0, t0, 1
    srl t0, t0, t4
    or a7, a7, t0
.l784_8:
    srai t0, t3, 31
    and t0, t0, t2
    srli a6, a6, 1
    add a3, t1, a3
    bnez a6, .l784_4
    or a4, t0, a7
    seqz a4, a4
    add a4, a3, a4
    li a3, 15
    slli a3, a3, 10
    sub a3, a3, a4
    addi a3, a3, 12
    beqz a4, .l784_9
    li a5, 64
    bltu a4, a5, .l784_10
    sw zero, 28(sp)
    sw zero, 24(sp)
    j .l784_11
.l784_1:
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
.l784_2:
    slli a0, a0, 28
    j .l784_12
.l784_3:
    li a0, 0
    li a4, 0
    j .l784_12
.l784_9:
    sw a0, 24(sp)
    sw a1, 28(sp)
    j .l784_11
.l784_10:
    addi a6, a4, -32
    sll a5, a0, a4
    bltz a6, .l784_13
    mv a0, a5
    j .l784_14
.l784_13:
    not a7, a4
    srli a0, a0, 1
    srl a0, a0, a7
    sll a1, a1, a4
    or a0, a1, a0
.l784_14:
    srai a1, a6, 31
    and a1, a1, a5
    sw a1, 24(sp)
    sw a0, 28(sp)
.l784_11:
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
.l784_12:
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
    beqz a5, .l785_0
    li a4, 2047
    bne a5, a4, .l785_1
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
    j .l785_2
.l785_0:
    or a3, a1, a0
    beqz a3, .l785_3
    li a3, 0
    li a4, 32
    li a5, 64
    li a6, 32
    mv t0, a1
    mv a7, a0
.l785_4:
    neg t3, a6
    sub t1, a4, a6
    srl t2, a7, t3
    bltz t1, .l785_5
    mv t3, t2
    j .l785_6
.l785_5:
    sub t4, a5, a6
    srl t3, t0, t3
    not t4, t4
    slli t5, a7, 1
    sll t4, t5, t4
    or t3, t3, t4
.l785_6:
    srai t1, t1, 31
    and t1, t1, t2
    or t1, t3, t1
    snez t1, t1
    addi t1, t1, -1
    and t1, t1, a6
    addi t3, t1, -32
    sll t2, t0, t1
    bltz t3, .l785_7
    mv a7, t2
    j .l785_8
.l785_7:
    sll a7, a7, t1
    not t4, t1
    srli t0, t0, 1
    srl t0, t0, t4
    or a7, a7, t0
.l785_8:
    srai t0, t3, 31
    and t0, t0, t2
    srli a6, a6, 1
    add a3, t1, a3
    bnez a6, .l785_4
    or a4, t0, a7
    seqz a4, a4
    add a4, a3, a4
    li a3, 15
    slli a3, a3, 10
    sub a3, a3, a4
    addi a3, a3, 12
    beqz a4, .l785_9
    li a5, 64
    bltu a4, a5, .l785_10
    sw zero, 28(sp)
    sw zero, 24(sp)
    j .l785_11
.l785_1:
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
.l785_2:
    slli a1, a1, 28
    j .l785_12
.l785_3:
    li a4, 0
    li a1, 0
    li a5, 0
    j .l785_12
.l785_10:
    addi a6, a4, -32
    sll a5, a1, a4
    bltz a6, .l785_13
    mv a0, a5
    j .l785_14
.l785_13:
    not a7, a4
    srli a1, a1, 1
    srl a1, a1, a7
    sll a0, a0, a4
    or a0, a0, a1
.l785_14:
    srai a1, a6, 31
    and a1, a1, a5
.l785_9:
    sw a1, 24(sp)
    sw a0, 28(sp)
.l785_11:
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
.l785_12:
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
    beqz a4, .l786_0
    li a1, 255
    bne a4, a1, .l786_1
    srli a5, a0, 7
    lui a6, 524272
    beqz a0, .l786_2
    lui a6, 524280
.l786_2:
    li a1, 0
    li a3, 0
    slli a4, a0, 25
    or a2, a6, a2
    or a2, a2, a5
    j .l786_3
.l786_0:
    li a1, 0
    beqz a0, .l786_4
    li a7, 0
    li a3, 32
    li a4, 64
    li a5, 32
    mv a6, a0
.l786_5:
    neg t2, a5
    sub t0, a3, a5
    srl t1, a6, t2
    bltz t0, .l786_6
    mv t2, t1
    j .l786_7
.l786_6:
    sub t3, a4, a5
    srl t2, a7, t2
    not t3, t3
    slli t4, a6, 1
    sll t3, t4, t3
    or t2, t2, t3
.l786_7:
    srai t0, t0, 31
    and t0, t0, t1
    or t0, t2, t0
    snez t0, t0
    addi t0, t0, -1
    and t0, t0, a5
    addi t2, t0, -32
    sll t1, a7, t0
    bltz t2, .l786_8
    mv a6, t1
    j .l786_9
.l786_8:
    sll a6, a6, t0
    not t3, t0
    srli a7, a7, 1
    srl a7, a7, t3
    or a6, a6, a7
.l786_9:
    srai a7, t2, 31
    and a7, a7, t1
    srli a5, a5, 1
    add a1, t0, a1
    bnez a5, .l786_5
    or a3, a7, a6
    seqz a3, a3
    add a1, a1, a3
    lui a3, 4
    addi a3, a3, -128
    sub a3, a3, a1
    addi a3, a3, 9
    beqz a1, .l786_10
    li a4, 64
    bltu a1, a4, .l786_11
    sw zero, 28(sp)
    sw zero, 24(sp)
    j .l786_12
.l786_1:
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
    j .l786_3
.l786_4:
    li a3, 0
    li a4, 0
    j .l786_3
.l786_11:
    sll a0, a0, a1
    addi a1, a1, -32
    srai a1, a1, 31
    and a0, a1, a0
.l786_10:
    sw zero, 24(sp)
    sw a0, 28(sp)
.l786_12:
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
.l786_3:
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
    beqz a4, .l787_0
    li a1, 255
    bne a4, a1, .l787_1
    srli a5, a0, 7
    lui a6, 524272
    beqz a0, .l787_2
    lui a6, 524280
.l787_2:
    li a1, 0
    li a3, 0
    slli a4, a0, 25
    or a2, a6, a2
    or a2, a2, a5
    j .l787_3
.l787_0:
    li a1, 0
    beqz a0, .l787_4
    li a7, 0
    li a3, 32
    li a4, 64
    li a5, 32
    mv a6, a0
.l787_5:
    neg t2, a5
    sub t0, a3, a5
    srl t1, a6, t2
    bltz t0, .l787_6
    mv t2, t1
    j .l787_7
.l787_6:
    sub t3, a4, a5
    srl t2, a7, t2
    not t3, t3
    slli t4, a6, 1
    sll t3, t4, t3
    or t2, t2, t3
.l787_7:
    srai t0, t0, 31
    and t0, t0, t1
    or t0, t2, t0
    snez t0, t0
    addi t0, t0, -1
    and t0, t0, a5
    addi t2, t0, -32
    sll t1, a7, t0
    bltz t2, .l787_8
    mv a6, t1
    j .l787_9
.l787_8:
    sll a6, a6, t0
    not t3, t0
    srli a7, a7, 1
    srl a7, a7, t3
    or a6, a6, a7
.l787_9:
    srai a7, t2, 31
    and a7, a7, t1
    srli a5, a5, 1
    add a1, t0, a1
    bnez a5, .l787_5
    or a3, a7, a6
    seqz a3, a3
    add a1, a1, a3
    lui a3, 4
    addi a3, a3, -128
    sub a3, a3, a1
    addi a3, a3, 9
    beqz a1, .l787_10
    li a4, 64
    bltu a1, a4, .l787_11
    sw zero, 28(sp)
    sw zero, 24(sp)
    j .l787_12
.l787_1:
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
    j .l787_3
.l787_4:
    li a3, 0
    li a4, 0
    j .l787_3
.l787_11:
    sll a0, a0, a1
    addi a1, a1, -32
    srai a1, a1, 31
    and a0, a1, a0
.l787_10:
    sw zero, 24(sp)
    sw a0, 28(sp)
.l787_12:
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
.l787_3:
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
    beq a3, a4, .l788_0
    sltu a5, a4, a3
    j .l788_1
.l788_0:
    snez a5, a6
.l788_1:
    lw a4, 4(a0)
    bnez a5, .l788_2
    lw a5, 0(a0)
    or t0, a5, a4
    beqz t0, .l788_3
    lui a0, 524272
    xor a0, a3, a0
    or a0, a6, a0
    bnez a0, .l788_3
.l788_2:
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
.l788_4:
    and a1, a1, a2
    or a0, a0, a1
    fmvp.d.x fa0, a3, a0
    ret
.l788_3:
    not a0, a1
    lui a3, 524272
    and a3, a0, a3
    lui a0, 524032
    beqz a3, .l788_4
    slli a3, a1, 1
    srli a7, a3, 17
    beqz a7, .l788_5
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
    j .l788_6
.l788_5:
    slli a3, a1, 16
    srli a3, a3, 16
    or a7, a6, a5
    or t1, a3, a4
    or a7, a7, t1
    beqz a7, .l788_7
    addi sp, sp, -16
    sw s0, 12(sp)
    sw s1, 8(sp)
    sw s2, 4(sp)
    or a7, a6, a3
    beqz a7, .l788_8
    li a7, 0
    li t0, 32
    li t1, 64
    li t2, 32
    mv t4, a6
    mv t3, a3
.l788_9:
    neg s0, t2
    sub t5, t0, t2
    srl t6, t3, s0
    bltz t5, .l788_10
    mv s0, t6
    j .l788_11
.l788_10:
    sub s1, t1, t2
    srl s0, t4, s0
    not s1, s1
    slli s2, t3, 1
    sll s1, s2, s1
    or s0, s0, s1
.l788_11:
    srai t5, t5, 31
    and t5, t5, t6
    or t5, s0, t5
    snez t5, t5
    addi t5, t5, -1
    and t5, t5, t2
    addi s0, t5, -32
    sll t6, t4, t5
    bltz s0, .l788_12
    mv t3, t6
    j .l788_13
.l788_12:
    sll t3, t3, t5
    not s1, t5
    srli t4, t4, 1
    srl t4, t4, s1
    or t3, t3, t4
.l788_13:
    srai s0, s0, 31
    and t4, s0, t6
    srli t2, t2, 1
    add a7, t5, a7
    bnez t2, .l788_9
    or t0, t4, t3
    seqz t0, t0
    add a7, a7, t0
    bnez a7, .l788_14
    j .l788_15
.l788_7:
    snez a0, t0
    or a0, a6, a0
    or a0, a0, a3
    bnez a0, .l788_16
    j .l788_17
.l788_8:
    li t0, 32
    li t1, 64
    li t2, 32
    mv t4, a5
    mv t3, a4
.l788_18:
    neg s0, t2
    sub t5, t0, t2
    srl t6, t3, s0
    bltz t5, .l788_19
    mv s0, t6
    j .l788_20
.l788_19:
    sub s1, t1, t2
    srl s0, t4, s0
    not s1, s1
    slli s2, t3, 1
    sll s1, s2, s1
    or s0, s0, s1
.l788_20:
    srai t5, t5, 31
    and t5, t5, t6
    or t5, s0, t5
    snez t5, t5
    addi t5, t5, -1
    and t5, t5, t2
    addi s0, t5, -32
    sll t6, t4, t5
    bltz s0, .l788_21
    mv t3, t6
    j .l788_22
.l788_21:
    sll t3, t3, t5
    not s1, t5
    srli t4, t4, 1
    srl t4, t4, s1
    or t3, t3, t4
.l788_22:
    srai s0, s0, 31
    and t4, s0, t6
    srli t2, t2, 1
    add a7, t5, a7
    bnez t2, .l788_18
    or t0, t4, t3
    seqz t0, t0
    add a7, a7, t0
    addi a7, a7, 64
.l788_14:
    li t0, 64
    blt a7, t0, .l788_23
    addi t0, a7, -96
    sll a6, a5, a7
    bltz t0, .l788_24
    mv a3, a6
    j .l788_25
.l788_23:
    not t0, a7
    addi t1, a7, -32
    sll t3, a6, a7
    bltz t1, .l788_26
    mv a3, t3
    j .l788_27
.l788_24:
    not a3, a7
    srli a5, a5, 1
    srl a3, a5, a3
    sll a4, a4, a7
    or a3, a4, a3
.l788_25:
    li a5, 0
    li a4, 0
    srai t0, t0, 31
    and a6, t0, a6
    j .l788_15
.l788_26:
    srli a6, a6, 1
    srl a6, a6, t0
    sll a3, a3, a7
    or a3, a3, a6
.l788_27:
    srai t2, t1, 31
    neg a6, a7
    li t4, 32
    sub t4, t4, a7
    srl t5, a4, a6
    bltz t4, .l788_28
    mv a6, t5
    j .l788_29
.l788_28:
    li t6, 64
    sub t6, t6, a7
    srl a6, a5, a6
    not t6, t6
    slli s0, a4, 1
    sll t6, s0, t6
    or a6, a6, t6
.l788_29:
    and t3, t2, t3
    srai t4, t4, 31
    and t5, t4, t5
    sll t4, a5, a7
    bltz t1, .l788_30
    mv a4, t4
    j .l788_31
.l788_30:
    srli a5, a5, 1
    srl a5, a5, t0
    sll a4, a4, a7
    or a4, a4, a5
.l788_31:
    or a3, t5, a3
    or a6, a6, t3
    and a5, t2, t4
.l788_15:
    li t0, 16
    sub a7, t0, a7
    lw s0, 12(sp)
    lw s1, 8(sp)
    lw s2, 4(sp)
    addi sp, sp, 16
.l788_6:
    or a4, a5, a4
    snez a4, a4
    or a4, a6, a4
    or a5, a4, a3
    beqz a5, .l788_32
    lui a5, 4
    addi a5, a5, 1022
    blt a5, a7, .l788_17
    li a5, -15
    li a0, 15
    slli a0, a0, 10
    slli a5, a5, 10
    blt a0, a7, .l788_33
    lui a0, 4
    addi a6, a0, -1086
    bge a7, a6, .l788_34
.l788_16:
    li a7, 0
    li a3, 0
    li a4, 1
    j .l788_35
.l788_32:
    li a3, 0
    li a0, 0
    j .l788_4
.l788_17:
    li a3, 0
    j .l788_4
.l788_33:
    add a7, a7, a5
    j .l788_35
.l788_34:
    addi a6, a0, -1023
    addi a0, a0, -1055
    sub t0, a0, a7
    sub a6, a6, a7
    bltz t0, .l788_36
    srl a0, a3, t0
    j .l788_37
.l788_36:
    srl a0, a4, a6
    not t1, a6
    slli t2, a3, 1
    sll t1, t2, t1
    or a0, a0, t1
.l788_37:
    srl a6, a3, a6
    srai t0, t0, 31
    add a7, a7, a5
    addi a5, a7, 31
    addi t1, a7, 63
    bltz a5, .l788_38
    sll t2, a4, a5
    j .l788_39
.l788_38:
    neg a7, a7
    srli t2, a4, 1
    srl a7, t2, a7
    sll a3, a3, t1
    or t2, a3, a7
.l788_39:
    li a7, 0
    and a3, t0, a6
    sll a4, a4, t1
    srai a5, a5, 31
    and a4, a5, a4
    or a4, a4, t2
    snez a4, a4
    or a4, a0, a4
.l788_35:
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
    j .l788_4

__trunctfdf2.ilp32:
    lw a1, 12(a0)
    lw a6, 8(a0)
    lui a2, 524288
    addi a3, a2, -1
    and a3, a1, a3
    lui a4, 524272
    beq a3, a4, .l789_0
    sltu a5, a4, a3
    j .l789_1
.l789_0:
    snez a5, a6
.l789_1:
    lw a4, 4(a0)
    bnez a5, .l789_2
    lw a5, 0(a0)
    or t0, a5, a4
    beqz t0, .l789_3
    lui a0, 524272
    xor a0, a3, a0
    or a0, a6, a0
    bnez a0, .l789_3
.l789_2:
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
.l789_4:
    and a1, a1, a2
    or a1, a3, a1
    ret
.l789_3:
    not a0, a1
    lui a3, 524272
    and a0, a0, a3
    lui a3, 524032
    beqz a0, .l789_4
    slli a0, a1, 1
    srli a7, a0, 17
    beqz a7, .l789_5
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
    j .l789_6
.l789_5:
    slli a0, a1, 16
    srli a0, a0, 16
    or a7, a6, a5
    or t1, a0, a4
    or a7, a7, t1
    beqz a7, .l789_7
    addi sp, sp, -16
    sw s0, 12(sp)
    sw s1, 8(sp)
    sw s2, 4(sp)
    or a7, a6, a0
    beqz a7, .l789_8
    li a7, 0
    li t0, 32
    li t1, 64
    li t2, 32
    mv t4, a6
    mv t3, a0
.l789_9:
    neg s0, t2
    sub t5, t0, t2
    srl t6, t3, s0
    bltz t5, .l789_10
    mv s0, t6
    j .l789_11
.l789_10:
    sub s1, t1, t2
    srl s0, t4, s0
    not s1, s1
    slli s2, t3, 1
    sll s1, s2, s1
    or s0, s0, s1
.l789_11:
    srai t5, t5, 31
    and t5, t5, t6
    or t5, s0, t5
    snez t5, t5
    addi t5, t5, -1
    and t5, t5, t2
    addi s0, t5, -32
    sll t6, t4, t5
    bltz s0, .l789_12
    mv t3, t6
    j .l789_13
.l789_12:
    sll t3, t3, t5
    not s1, t5
    srli t4, t4, 1
    srl t4, t4, s1
    or t3, t3, t4
.l789_13:
    srai s0, s0, 31
    and t4, s0, t6
    srli t2, t2, 1
    add a7, t5, a7
    bnez t2, .l789_9
    or t0, t4, t3
    seqz t0, t0
    add a7, a7, t0
    bnez a7, .l789_14
    j .l789_15
.l789_7:
    snez a3, t0
    or a3, a6, a3
    or a0, a3, a0
    bnez a0, .l789_16
    j .l789_17
.l789_8:
    li t0, 32
    li t1, 64
    li t2, 32
    mv t4, a5
    mv t3, a4
.l789_18:
    neg s0, t2
    sub t5, t0, t2
    srl t6, t3, s0
    bltz t5, .l789_19
    mv s0, t6
    j .l789_20
.l789_19:
    sub s1, t1, t2
    srl s0, t4, s0
    not s1, s1
    slli s2, t3, 1
    sll s1, s2, s1
    or s0, s0, s1
.l789_20:
    srai t5, t5, 31
    and t5, t5, t6
    or t5, s0, t5
    snez t5, t5
    addi t5, t5, -1
    and t5, t5, t2
    addi s0, t5, -32
    sll t6, t4, t5
    bltz s0, .l789_21
    mv t3, t6
    j .l789_22
.l789_21:
    sll t3, t3, t5
    not s1, t5
    srli t4, t4, 1
    srl t4, t4, s1
    or t3, t3, t4
.l789_22:
    srai s0, s0, 31
    and t4, s0, t6
    srli t2, t2, 1
    add a7, t5, a7
    bnez t2, .l789_18
    or t0, t4, t3
    seqz t0, t0
    add a7, a7, t0
    addi a7, a7, 64
.l789_14:
    li t0, 64
    blt a7, t0, .l789_23
    addi t0, a7, -96
    sll a6, a5, a7
    bltz t0, .l789_24
    mv a0, a6
    j .l789_25
.l789_23:
    not t0, a7
    addi t1, a7, -32
    sll t3, a6, a7
    bltz t1, .l789_26
    mv a0, t3
    j .l789_27
.l789_24:
    not a0, a7
    srli a5, a5, 1
    srl a0, a5, a0
    sll a4, a4, a7
    or a0, a4, a0
.l789_25:
    li a5, 0
    li a4, 0
    srai t0, t0, 31
    and a6, t0, a6
    j .l789_15
.l789_26:
    srli a6, a6, 1
    srl a6, a6, t0
    sll a0, a0, a7
    or a0, a0, a6
.l789_27:
    srai t2, t1, 31
    neg a6, a7
    li t4, 32
    sub t4, t4, a7
    srl t5, a4, a6
    bltz t4, .l789_28
    mv a6, t5
    j .l789_29
.l789_28:
    li t6, 64
    sub t6, t6, a7
    srl a6, a5, a6
    not t6, t6
    slli s0, a4, 1
    sll t6, s0, t6
    or a6, a6, t6
.l789_29:
    and t3, t2, t3
    srai t4, t4, 31
    and t5, t4, t5
    sll t4, a5, a7
    bltz t1, .l789_30
    mv a4, t4
    j .l789_31
.l789_30:
    srli a5, a5, 1
    srl a5, a5, t0
    sll a4, a4, a7
    or a4, a4, a5
.l789_31:
    or a0, t5, a0
    or a6, a6, t3
    and a5, t2, t4
.l789_15:
    li t0, 16
    sub a7, t0, a7
    lw s0, 12(sp)
    lw s1, 8(sp)
    lw s2, 4(sp)
    addi sp, sp, 16
.l789_6:
    or a4, a5, a4
    snez a4, a4
    or a4, a6, a4
    or a5, a4, a0
    beqz a5, .l789_32
    lui a5, 4
    addi a5, a5, 1022
    blt a5, a7, .l789_33
    li a5, -15
    li a3, 15
    slli a3, a3, 10
    slli a5, a5, 10
    blt a3, a7, .l789_34
    lui a3, 4
    addi a6, a3, -1086
    bge a7, a6, .l789_35
.l789_16:
    li a7, 0
    li a0, 0
    li a4, 1
    j .l789_36
.l789_32:
    li a0, 0
.l789_17:
    li a3, 0
    j .l789_4
.l789_33:
    li a0, 0
    j .l789_4
.l789_34:
    add a7, a7, a5
    j .l789_36
.l789_35:
    addi a6, a3, -1023
    addi a3, a3, -1055
    sub t0, a3, a7
    sub a6, a6, a7
    bltz t0, .l789_37
    srl a3, a0, t0
    j .l789_38
.l789_37:
    srl a3, a4, a6
    not t1, a6
    slli t2, a0, 1
    sll t1, t2, t1
    or a3, a3, t1
.l789_38:
    srl a6, a0, a6
    srai t0, t0, 31
    add a7, a7, a5
    addi a5, a7, 31
    addi t1, a7, 63
    bltz a5, .l789_39
    sll t2, a4, a5
    j .l789_40
.l789_39:
    neg a7, a7
    srli t2, a4, 1
    srl a7, t2, a7
    sll a0, a0, t1
    or t2, a0, a7
.l789_40:
    li a7, 0
    and a0, t0, a6
    sll a4, a4, t1
    srai a5, a5, 31
    and a4, a5, a4
    or a4, a4, t2
    snez a4, a4
    or a4, a3, a4
.l789_36:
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
    j .l789_4

__trunctfsf2:
    lw a1, 12(a0)
    lw a5, 8(a0)
    slli a2, a1, 1
    srli a6, a2, 1
    lui a3, 524272
    beq a6, a3, .l790_0
    sltu a3, a3, a6
    beqz a3, .l790_1
    j .l790_2
.l790_0:
    snez a3, a5
    bnez a3, .l790_2
.l790_1:
    lw a3, 4(a0)
    lw a4, 0(a0)
    or a7, a4, a3
    beqz a7, .l790_3
    lui a0, 524272
    xor a0, a6, a0
    or a0, a5, a0
    bnez a0, .l790_3
.l790_2:
    srli a5, a5, 25
    slli a0, a1, 7
    or a0, a5, a0
    slli a0, a0, 10
    srli a0, a0, 10
    lui a2, 523264
    or a0, a0, a2
.l790_4:
    lui a2, 524288
    and a1, a1, a2
    or a0, a0, a1
    fmv.w.x fa0, a0
    ret
.l790_3:
    not a0, a1
    lui a6, 524272
    and a6, a0, a6
    lui a0, 522240
    beqz a6, .l790_4
    srli a6, a2, 17
    beqz a6, .l790_5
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
    j .l790_6
.l790_5:
    slli a2, a1, 16
    srli a2, a2, 16
    or a6, a5, a4
    or t0, a2, a3
    or a6, a6, t0
    beqz a6, .l790_7
    addi sp, sp, -16
    sw s0, 12(sp)
    sw s1, 8(sp)
    or a6, a5, a2
    beqz a6, .l790_8
    li a6, 0
    li a7, 32
    li t0, 64
    li t1, 32
    mv t3, a5
    mv t2, a2
.l790_9:
    neg t6, t1
    sub t4, a7, t1
    srl t5, t2, t6
    bltz t4, .l790_10
    mv t6, t5
    j .l790_11
.l790_10:
    sub s0, t0, t1
    srl t6, t3, t6
    not s0, s0
    slli s1, t2, 1
    sll s0, s1, s0
    or t6, t6, s0
.l790_11:
    srai t4, t4, 31
    and t4, t4, t5
    or t4, t6, t4
    snez t4, t4
    addi t4, t4, -1
    and t4, t4, t1
    addi t6, t4, -32
    sll t5, t3, t4
    bltz t6, .l790_12
    mv t2, t5
    j .l790_13
.l790_12:
    sll t2, t2, t4
    not s0, t4
    srli t3, t3, 1
    srl t3, t3, s0
    or t2, t2, t3
.l790_13:
    srai t3, t6, 31
    and t3, t3, t5
    srli t1, t1, 1
    add a6, t4, a6
    bnez t1, .l790_9
    or a7, t3, t2
    seqz a7, a7
    add a6, a6, a7
    bnez a6, .l790_14
    j .l790_15
.l790_7:
    snez a0, a7
    or a0, a5, a0
    or a0, a0, a2
    bnez a0, .l790_16
    j .l790_4
.l790_8:
    li a7, 32
    li t0, 64
    li t1, 32
    mv t3, a4
    mv t2, a3
.l790_17:
    neg t6, t1
    sub t4, a7, t1
    srl t5, t2, t6
    bltz t4, .l790_18
    mv t6, t5
    j .l790_19
.l790_18:
    sub s0, t0, t1
    srl t6, t3, t6
    not s0, s0
    slli s1, t2, 1
    sll s0, s1, s0
    or t6, t6, s0
.l790_19:
    srai t4, t4, 31
    and t4, t4, t5
    or t4, t6, t4
    snez t4, t4
    addi t4, t4, -1
    and t4, t4, t1
    addi t6, t4, -32
    sll t5, t3, t4
    bltz t6, .l790_20
    mv t2, t5
    j .l790_21
.l790_20:
    sll t2, t2, t4
    not s0, t4
    srli t3, t3, 1
    srl t3, t3, s0
    or t2, t2, t3
.l790_21:
    srai t3, t6, 31
    and t3, t3, t5
    srli t1, t1, 1
    add a6, t4, a6
    bnez t1, .l790_17
    or a7, t3, t2
    seqz a7, a7
    add a6, a6, a7
    addi a6, a6, 64
.l790_14:
    li a7, 64
    blt a6, a7, .l790_22
    addi a7, a6, -96
    sll a5, a4, a6
    bltz a7, .l790_23
    mv a2, a5
    j .l790_24
.l790_22:
    not a7, a6
    addi t0, a6, -32
    sll t2, a5, a6
    bltz t0, .l790_25
    mv a2, t2
    j .l790_26
.l790_23:
    not a2, a6
    srli a4, a4, 1
    srl a2, a4, a2
    sll a3, a3, a6
    or a2, a3, a2
.l790_24:
    li a4, 0
    li a3, 0
    srai a7, a7, 31
    and a5, a7, a5
    j .l790_15
.l790_25:
    srli a5, a5, 1
    srl a5, a5, a7
    sll a2, a2, a6
    or a2, a2, a5
.l790_26:
    srai t1, t0, 31
    neg a5, a6
    li t3, 32
    sub t3, t3, a6
    srl t4, a3, a5
    bltz t3, .l790_27
    mv a5, t4
    j .l790_28
.l790_27:
    li t5, 64
    sub t5, t5, a6
    srl a5, a4, a5
    not t5, t5
    slli t6, a3, 1
    sll t5, t6, t5
    or a5, a5, t5
.l790_28:
    and t2, t1, t2
    srai t3, t3, 31
    and t4, t3, t4
    sll t3, a4, a6
    bltz t0, .l790_29
    mv a3, t3
    j .l790_30
.l790_29:
    srli a4, a4, 1
    srl a4, a4, a7
    sll a3, a3, a6
    or a3, a3, a4
.l790_30:
    or a2, t4, a2
    or a5, a5, t2
    and a4, t1, t3
.l790_15:
    li a7, 16
    sub a6, a7, a6
    lw s0, 12(sp)
    lw s1, 8(sp)
    addi sp, sp, 16
.l790_6:
    or a3, a4, a3
    snez a3, a3
    or a3, a5, a3
    or a4, a3, a2
    beqz a4, .l790_31
    lui a4, 4
    addi a5, a4, 126
    blt a5, a6, .l790_4
    lui a0, 1048572
    addi a5, a4, -128
    addi a4, a0, 128
    blt a5, a6, .l790_32
    lui a0, 4
    addi a5, a0, -190
    bge a6, a5, .l790_33
.l790_16:
    li a6, 0
    li a2, 0
    li a3, 1
    j .l790_34
.l790_31:
    li a0, 0
    j .l790_4
.l790_32:
    add a6, a6, a4
    j .l790_34
.l790_33:
    addi a5, a0, -127
    addi a0, a0, -159
    sub a7, a0, a6
    sub a5, a5, a6
    bltz a7, .l790_35
    srl a0, a2, a7
    j .l790_36
.l790_35:
    srl a0, a3, a5
    not t0, a5
    slli t1, a2, 1
    sll t0, t1, t0
    or a0, a0, t0
.l790_36:
    srl a5, a2, a5
    srai a7, a7, 31
    add a6, a6, a4
    addi a4, a6, 31
    addi t0, a6, 63
    bltz a4, .l790_37
    sll t1, a3, a4
    j .l790_38
.l790_37:
    neg a6, a6
    srli t1, a3, 1
    srl a6, t1, a6
    sll a2, a2, t0
    or t1, a2, a6
.l790_38:
    li a6, 0
    and a2, a7, a5
    sll a3, a3, t0
    srai a4, a4, 31
    and a3, a4, a3
    or a3, a3, t1
    snez a3, a3
    or a3, a0, a3
.l790_34:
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
    beq a4, a6, .l790_39
    sltiu a4, a4, 129
    xori a4, a4, 1
    j .l790_40
.l790_39:
    snez a4, a3
.l790_40:
    andi a2, a2, 511
    xori a2, a2, 384
    or a2, a3, a2
    seqz a2, a2
    or a2, a4, a2
    add a0, a0, a2
    j .l790_4

__trunctfsf2.ilp32:
    lw a1, 12(a0)
    lw a5, 8(a0)
    slli a2, a1, 1
    srli a6, a2, 1
    lui a3, 524272
    beq a6, a3, .l791_0
    sltu a3, a3, a6
    beqz a3, .l791_1
    j .l791_2
.l791_0:
    snez a3, a5
    bnez a3, .l791_2
.l791_1:
    lw a3, 4(a0)
    lw a4, 0(a0)
    or a7, a4, a3
    beqz a7, .l791_3
    lui a0, 524272
    xor a0, a6, a0
    or a0, a5, a0
    bnez a0, .l791_3
.l791_2:
    srli a5, a5, 25
    slli a0, a1, 7
    or a0, a5, a0
    slli a0, a0, 10
    srli a0, a0, 10
    lui a2, 523264
    or a0, a0, a2
.l791_4:
    lui a2, 524288
    and a1, a1, a2
    or a0, a0, a1
    ret
.l791_3:
    not a0, a1
    lui a6, 524272
    and a6, a0, a6
    lui a0, 522240
    beqz a6, .l791_4
    srli a6, a2, 17
    beqz a6, .l791_5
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
    j .l791_6
.l791_5:
    slli a2, a1, 16
    srli a2, a2, 16
    or a6, a5, a4
    or t0, a2, a3
    or a6, a6, t0
    beqz a6, .l791_7
    addi sp, sp, -16
    sw s0, 12(sp)
    sw s1, 8(sp)
    or a6, a5, a2
    beqz a6, .l791_8
    li a6, 0
    li a7, 32
    li t0, 64
    li t1, 32
    mv t3, a5
    mv t2, a2
.l791_9:
    neg t6, t1
    sub t4, a7, t1
    srl t5, t2, t6
    bltz t4, .l791_10
    mv t6, t5
    j .l791_11
.l791_10:
    sub s0, t0, t1
    srl t6, t3, t6
    not s0, s0
    slli s1, t2, 1
    sll s0, s1, s0
    or t6, t6, s0
.l791_11:
    srai t4, t4, 31
    and t4, t4, t5
    or t4, t6, t4
    snez t4, t4
    addi t4, t4, -1
    and t4, t4, t1
    addi t6, t4, -32
    sll t5, t3, t4
    bltz t6, .l791_12
    mv t2, t5
    j .l791_13
.l791_12:
    sll t2, t2, t4
    not s0, t4
    srli t3, t3, 1
    srl t3, t3, s0
    or t2, t2, t3
.l791_13:
    srai t3, t6, 31
    and t3, t3, t5
    srli t1, t1, 1
    add a6, t4, a6
    bnez t1, .l791_9
    or a7, t3, t2
    seqz a7, a7
    add a6, a6, a7
    bnez a6, .l791_14
    j .l791_15
.l791_7:
    snez a0, a7
    or a0, a5, a0
    or a0, a0, a2
    bnez a0, .l791_16
    j .l791_4
.l791_8:
    li a7, 32
    li t0, 64
    li t1, 32
    mv t3, a4
    mv t2, a3
.l791_17:
    neg t6, t1
    sub t4, a7, t1
    srl t5, t2, t6
    bltz t4, .l791_18
    mv t6, t5
    j .l791_19
.l791_18:
    sub s0, t0, t1
    srl t6, t3, t6
    not s0, s0
    slli s1, t2, 1
    sll s0, s1, s0
    or t6, t6, s0
.l791_19:
    srai t4, t4, 31
    and t4, t4, t5
    or t4, t6, t4
    snez t4, t4
    addi t4, t4, -1
    and t4, t4, t1
    addi t6, t4, -32
    sll t5, t3, t4
    bltz t6, .l791_20
    mv t2, t5
    j .l791_21
.l791_20:
    sll t2, t2, t4
    not s0, t4
    srli t3, t3, 1
    srl t3, t3, s0
    or t2, t2, t3
.l791_21:
    srai t3, t6, 31
    and t3, t3, t5
    srli t1, t1, 1
    add a6, t4, a6
    bnez t1, .l791_17
    or a7, t3, t2
    seqz a7, a7
    add a6, a6, a7
    addi a6, a6, 64
.l791_14:
    li a7, 64
    blt a6, a7, .l791_22
    addi a7, a6, -96
    sll a5, a4, a6
    bltz a7, .l791_23
    mv a2, a5
    j .l791_24
.l791_22:
    not a7, a6
    addi t0, a6, -32
    sll t2, a5, a6
    bltz t0, .l791_25
    mv a2, t2
    j .l791_26
.l791_23:
    not a2, a6
    srli a4, a4, 1
    srl a2, a4, a2
    sll a3, a3, a6
    or a2, a3, a2
.l791_24:
    li a4, 0
    li a3, 0
    srai a7, a7, 31
    and a5, a7, a5
    j .l791_15
.l791_25:
    srli a5, a5, 1
    srl a5, a5, a7
    sll a2, a2, a6
    or a2, a2, a5
.l791_26:
    srai t1, t0, 31
    neg a5, a6
    li t3, 32
    sub t3, t3, a6
    srl t4, a3, a5
    bltz t3, .l791_27
    mv a5, t4
    j .l791_28
.l791_27:
    li t5, 64
    sub t5, t5, a6
    srl a5, a4, a5
    not t5, t5
    slli t6, a3, 1
    sll t5, t6, t5
    or a5, a5, t5
.l791_28:
    and t2, t1, t2
    srai t3, t3, 31
    and t4, t3, t4
    sll t3, a4, a6
    bltz t0, .l791_29
    mv a3, t3
    j .l791_30
.l791_29:
    srli a4, a4, 1
    srl a4, a4, a7
    sll a3, a3, a6
    or a3, a3, a4
.l791_30:
    or a2, t4, a2
    or a5, a5, t2
    and a4, t1, t3
.l791_15:
    li a7, 16
    sub a6, a7, a6
    lw s0, 12(sp)
    lw s1, 8(sp)
    addi sp, sp, 16
.l791_6:
    or a3, a4, a3
    snez a3, a3
    or a3, a5, a3
    or a4, a3, a2
    beqz a4, .l791_31
    lui a4, 4
    addi a5, a4, 126
    blt a5, a6, .l791_4
    lui a0, 1048572
    addi a5, a4, -128
    addi a4, a0, 128
    blt a5, a6, .l791_32
    lui a0, 4
    addi a5, a0, -190
    bge a6, a5, .l791_33
.l791_16:
    li a6, 0
    li a2, 0
    li a3, 1
    j .l791_34
.l791_31:
    li a0, 0
    j .l791_4
.l791_32:
    add a6, a6, a4
    j .l791_34
.l791_33:
    addi a5, a0, -127
    addi a0, a0, -159
    sub a7, a0, a6
    sub a5, a5, a6
    bltz a7, .l791_35
    srl a0, a2, a7
    j .l791_36
.l791_35:
    srl a0, a3, a5
    not t0, a5
    slli t1, a2, 1
    sll t0, t1, t0
    or a0, a0, t0
.l791_36:
    srl a5, a2, a5
    srai a7, a7, 31
    add a6, a6, a4
    addi a4, a6, 31
    addi t0, a6, 63
    bltz a4, .l791_37
    sll t1, a3, a4
    j .l791_38
.l791_37:
    neg a6, a6
    srli t1, a3, 1
    srl a6, t1, a6
    sll a2, a2, t0
    or t1, a2, a6
.l791_38:
    li a6, 0
    and a2, a7, a5
    sll a3, a3, t0
    srai a4, a4, 31
    and a3, a4, a3
    or a3, a3, t1
    snez a3, a3
    or a3, a0, a3
.l791_34:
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
    beq a4, a6, .l791_39
    sltiu a4, a4, 129
    xori a4, a4, 1
    j .l791_40
.l791_39:
    snez a4, a3
.l791_40:
    andi a2, a2, 511
    xori a2, a2, 384
    or a2, a3, a2
    seqz a2, a2
    or a2, a4, a2
    add a0, a0, a2
    j .l791_4

__floatunditf:
    addi sp, sp, -48
    sw ra, 44(sp)
    sw s0, 40(sp)
    or a3, a1, a2
    mv s0, a0
    beqz a3, .l792_0
    li a0, 0
    li a3, 32
    li a4, 64
    li a5, 32
    mv a7, a1
    mv a6, a2
.l792_1:
    neg t2, a5
    sub t0, a3, a5
    srl t1, a6, t2
    bltz t0, .l792_2
    mv t2, t1
    j .l792_3
.l792_2:
    sub t3, a4, a5
    srl t2, a7, t2
    not t3, t3
    slli t4, a6, 1
    sll t3, t4, t3
    or t2, t2, t3
.l792_3:
    srai t0, t0, 31
    and t0, t0, t1
    or t0, t2, t0
    snez t0, t0
    addi t0, t0, -1
    and t0, t0, a5
    addi t2, t0, -32
    sll t1, a7, t0
    bltz t2, .l792_4
    mv a6, t1
    j .l792_5
.l792_4:
    sll a6, a6, t0
    not t3, t0
    srli a7, a7, 1
    srl a7, a7, t3
    or a6, a6, a7
.l792_5:
    srai a7, t2, 31
    and a7, a7, t1
    srli a5, a5, 1
    add a0, t0, a0
    bnez a5, .l792_1
    or a3, a7, a6
    seqz a5, a3
    add a5, a0, a5
    lui a0, 4
    addi a3, a0, 62
    sub a3, a3, a5
    addi a4, a5, -32
    sll a0, a1, a5
    bltz a4, .l792_6
    mv a1, a0
    j .l792_7
.l792_0:
    li a2, 0
    li a1, 0
    li a0, 0
    j .l792_8
.l792_6:
    sll a2, a2, a5
    not a5, a5
    srli a1, a1, 1
    srl a1, a1, a5
    or a1, a2, a1
.l792_7:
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
.l792_8:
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
    bltz a2, .l793_0
    mv a0, a1
    mv a4, a2
    j .l793_1
.l793_0:
    neg a0, a1
    snez a3, a1
    neg a4, a2
    sub a4, a4, a3
.l793_1:
    or a1, a1, a2
    beqz a1, .l793_2
    li a1, 0
    lui a3, 524288
    and a2, a2, a3
    li a3, 32
    li a5, 64
    li a6, 32
    mv t0, a0
    mv a7, a4
.l793_3:
    neg t3, a6
    sub t1, a3, a6
    srl t2, a7, t3
    bltz t1, .l793_4
    mv t3, t2
    j .l793_5
.l793_4:
    sub t4, a5, a6
    srl t3, t0, t3
    not t4, t4
    slli t5, a7, 1
    sll t4, t5, t4
    or t3, t3, t4
.l793_5:
    srai t1, t1, 31
    and t1, t1, t2
    or t1, t3, t1
    snez t1, t1
    addi t1, t1, -1
    and t1, t1, a6
    addi t3, t1, -32
    sll t2, t0, t1
    bltz t3, .l793_6
    mv a7, t2
    j .l793_7
.l793_6:
    sll a7, a7, t1
    not t4, t1
    srli t0, t0, 1
    srl t0, t0, t4
    or a7, a7, t0
.l793_7:
    srai t0, t3, 31
    and t0, t0, t2
    srli a6, a6, 1
    add a1, t1, a1
    bnez a6, .l793_3
    or a3, t0, a7
    seqz a6, a3
    add a6, a1, a6
    lui a1, 4
    addi a1, a1, 62
    sub a3, a1, a6
    addi a5, a6, -32
    sll a1, a0, a6
    bltz a5, .l793_8
    mv a0, a1
    j .l793_9
.l793_2:
    li a2, 0
    li a3, 0
    li a0, 0
    j .l793_10
.l793_8:
    sll a4, a4, a6
    not a6, a6
    srli a0, a0, 1
    srl a0, a0, a6
    or a0, a4, a0
.l793_9:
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
.l793_10:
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
    beqz a1, .l794_0
    li a0, 0
    li a5, 0
    li a2, 32
    li a3, 64
    li a4, 32
    mv a6, a1
.l794_1:
    neg t1, a4
    sub a7, a2, a4
    srl t0, a5, t1
    bltz a7, .l794_2
    mv t1, t0
    j .l794_3
.l794_2:
    sub t2, a3, a4
    srl t1, a6, t1
    not t2, t2
    slli t3, a5, 1
    sll t2, t3, t2
    or t1, t1, t2
.l794_3:
    srai a7, a7, 31
    and a7, a7, t0
    or a7, t1, a7
    snez a7, a7
    addi a7, a7, -1
    and a7, a7, a4
    addi t1, a7, -32
    sll t0, a6, a7
    bltz t1, .l794_4
    mv a5, t0
    j .l794_5
.l794_4:
    sll a5, a5, a7
    not t2, a7
    srli a6, a6, 1
    srl a6, a6, t2
    or a5, a5, a6
.l794_5:
    srai a6, t1, 31
    and a6, a6, t0
    srli a4, a4, 1
    add a0, a7, a0
    bnez a4, .l794_1
    or a2, a6, a5
    seqz a4, a2
    add a4, a0, a4
    lui a0, 4
    addi a3, a0, 62
    sub a3, a3, a4
    addi a2, a4, -32
    sll a0, a1, a4
    bltz a2, .l794_6
    mv a1, a0
    j .l794_7
.l794_0:
    li a2, 0
    li a3, 0
    li a0, 0
    j .l794_8
.l794_6:
    not a4, a4
    srli a1, a1, 1
    srl a1, a1, a4
.l794_7:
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
.l794_8:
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
    bltz a1, .l795_0
    mv a0, a1
    j .l795_1
.l795_0:
    neg a0, a1
.l795_1:
    and a4, a2, a4
    lui a2, 524288
    or a3, a0, a4
    and a2, a1, a2
    li a1, 0
    beqz a3, .l795_2
    li a3, 32
    li a5, 64
    li a6, 32
    mv t0, a0
    mv a7, a4
.l795_3:
    neg t3, a6
    sub t1, a3, a6
    srl t2, a7, t3
    bltz t1, .l795_4
    mv t3, t2
    j .l795_5
.l795_4:
    sub t4, a5, a6
    srl t3, t0, t3
    not t4, t4
    slli t5, a7, 1
    sll t4, t5, t4
    or t3, t3, t4
.l795_5:
    srai t1, t1, 31
    and t1, t1, t2
    or t1, t3, t1
    snez t1, t1
    addi t1, t1, -1
    and t1, t1, a6
    addi t3, t1, -32
    sll t2, t0, t1
    bltz t3, .l795_6
    mv a7, t2
    j .l795_7
.l795_6:
    sll a7, a7, t1
    not t4, t1
    srli t0, t0, 1
    srl t0, t0, t4
    or a7, a7, t0
.l795_7:
    srai t0, t3, 31
    and t0, t0, t2
    srli a6, a6, 1
    add a1, t1, a1
    bnez a6, .l795_3
    or a3, t0, a7
    seqz a6, a3
    add a6, a1, a6
    lui a1, 4
    addi a1, a1, 62
    sub a3, a1, a6
    addi a5, a6, -32
    sll a1, a0, a6
    bltz a5, .l795_8
    mv a0, a1
    j .l795_9
.l795_2:
    li a0, 0
    j .l795_10
.l795_8:
    sll a4, a4, a6
    not a6, a6
    srli a0, a0, 1
    srl a0, a0, a6
    or a0, a4, a0
.l795_9:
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
.l795_10:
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
    beqz a5, .l796_0
    slli a0, a3, 15
    srli a4, a4, 17
    srli a3, a3, 17
    or a4, a0, a4
    slli a0, a1, 15
    or a0, a0, a3
    or a0, a0, a2
    mv a3, a4
    j .l796_1
.l796_0:
    lw a5, 0(a0)
    slli a0, a1, 16
    srli a0, a0, 16
    or a6, a3, a5
    or a7, a0, a4
    or a6, a6, a7
    beqz a6, .l796_2
    addi sp, sp, -16
    sw s0, 12(sp)
    sw s1, 8(sp)
    or a6, a3, a0
    beqz a6, .l796_3
    li a6, 0
    li a7, 32
    li t0, 64
    li t1, 32
    mv t3, a3
    mv t2, a0
.l796_4:
    neg t6, t1
    sub t4, a7, t1
    srl t5, t2, t6
    bltz t4, .l796_5
    mv t6, t5
    j .l796_6
.l796_5:
    sub s0, t0, t1
    srl t6, t3, t6
    not s0, s0
    slli s1, t2, 1
    sll s0, s1, s0
    or t6, t6, s0
.l796_6:
    srai t4, t4, 31
    and t4, t4, t5
    or t4, t6, t4
    snez t4, t4
    addi t4, t4, -1
    and t4, t4, t1
    addi t6, t4, -32
    sll t5, t3, t4
    bltz t6, .l796_7
    mv t2, t5
    j .l796_8
.l796_7:
    sll t2, t2, t4
    not s0, t4
    srli t3, t3, 1
    srl t3, t3, s0
    or t2, t2, t3
.l796_8:
    srai t3, t6, 31
    and t3, t3, t5
    srli t1, t1, 1
    add a6, t4, a6
    bnez t1, .l796_4
    or a7, t3, t2
    seqz a7, a7
    add a6, a6, a7
    bnez a6, .l796_9
    j .l796_10
.l796_3:
    li a7, 32
    li t0, 64
    li t1, 32
    mv t3, a5
    mv t2, a4
.l796_11:
    neg t6, t1
    sub t4, a7, t1
    srl t5, t2, t6
    bltz t4, .l796_12
    mv t6, t5
    j .l796_13
.l796_12:
    sub s0, t0, t1
    srl t6, t3, t6
    not s0, s0
    slli s1, t2, 1
    sll s0, s1, s0
    or t6, t6, s0
.l796_13:
    srai t4, t4, 31
    and t4, t4, t5
    or t4, t6, t4
    snez t4, t4
    addi t4, t4, -1
    and t4, t4, t1
    addi t6, t4, -32
    sll t5, t3, t4
    bltz t6, .l796_14
    mv t2, t5
    j .l796_15
.l796_14:
    sll t2, t2, t4
    not s0, t4
    srli t3, t3, 1
    srl t3, t3, s0
    or t2, t2, t3
.l796_15:
    srai t3, t6, 31
    and t3, t3, t5
    srli t1, t1, 1
    add a6, t4, a6
    bnez t1, .l796_11
    or a7, t3, t2
    seqz a7, a7
    add a6, a6, a7
    addi a6, a6, 64
.l796_9:
    li a7, 64
    blt a6, a7, .l796_16
    addi a7, a6, -96
    sll a3, a5, a6
    bltz a7, .l796_17
    mv a0, a3
    j .l796_18
.l796_16:
    addi t0, a6, -32
    sll a7, a3, a6
    bltz t0, .l796_19
    mv a0, a7
    j .l796_20
.l796_17:
    not a0, a6
    srli a5, a5, 1
    srl a0, a5, a0
    sll a4, a4, a6
    or a0, a4, a0
.l796_18:
    srai a4, a7, 31
    and a3, a4, a3
    j .l796_10
.l796_19:
    not t1, a6
    srli a3, a3, 1
    srl a3, a3, t1
    sll a0, a0, a6
    or a0, a0, a3
.l796_20:
    srai a3, t0, 31
    and a3, a3, a7
    neg t1, a6
    li a7, 32
    sub a7, a7, a6
    srl t0, a4, t1
    bltz a7, .l796_21
    mv a4, t0
    j .l796_22
.l796_21:
    li t2, 64
    sub t2, t2, a6
    srl a5, a5, t1
    not t1, t2
    slli a4, a4, 1
    sll a4, a4, t1
    or a4, a5, a4
.l796_22:
    srai a5, a7, 31
    and a5, a5, t0
    or a0, a5, a0
    or a3, a4, a3
.l796_10:
    li a4, 16
    sub a5, a4, a6
    lw s0, 12(sp)
    lw s1, 8(sp)
    addi sp, sp, 16
.l796_1:
    lui a4, 4
    addi a4, a4, -1
    bge a5, a4, .l796_23
.l796_2:
    li a0, 0
    ret
.l796_23:
    lui a4, 1048572
    addi a4, a4, 1
    add a4, a5, a4
    li a6, 31
    and a1, a1, a2
    bgeu a4, a6, .l796_24
    lui a2, 4
    addi a4, a2, 30
    sub a4, a4, a5
    bltz a4, .l796_25
    srl a0, a0, a4
    bnez a1, .l796_26
    j .l796_27
.l796_24:
    seqz a0, a1
    lui a1, 524288
    sub a0, a1, a0
    ret
.l796_25:
    addi a2, a2, 62
    sub a2, a2, a5
    srl a3, a3, a2
    not a2, a2
    slli a0, a0, 1
    sll a0, a0, a2
    or a0, a3, a0
    beqz a1, .l796_27
.l796_26:
    neg a0, a0
.l796_27:
    ret

__fixtfdi:
    lw a1, 12(a0)
    lw a3, 8(a0)
    lw a4, 4(a0)
    slli a5, a1, 1
    srli a5, a5, 17
    lui a2, 524288
    beqz a5, .l797_0
    slli a0, a3, 15
    srli a4, a4, 17
    srli a3, a3, 17
    or a4, a0, a4
    slli a0, a1, 15
    or a0, a0, a3
    or a0, a0, a2
    mv a3, a4
    j .l797_1
.l797_0:
    lw a5, 0(a0)
    slli a0, a1, 16
    srli a0, a0, 16
    or a6, a3, a5
    or a7, a0, a4
    or a6, a6, a7
    beqz a6, .l797_2
    addi sp, sp, -16
    sw s0, 12(sp)
    sw s1, 8(sp)
    or a6, a3, a0
    beqz a6, .l797_3
    li a6, 0
    li a7, 32
    li t0, 64
    li t1, 32
    mv t3, a3
    mv t2, a0
.l797_4:
    neg t6, t1
    sub t4, a7, t1
    srl t5, t2, t6
    bltz t4, .l797_5
    mv t6, t5
    j .l797_6
.l797_5:
    sub s0, t0, t1
    srl t6, t3, t6
    not s0, s0
    slli s1, t2, 1
    sll s0, s1, s0
    or t6, t6, s0
.l797_6:
    srai t4, t4, 31
    and t4, t4, t5
    or t4, t6, t4
    snez t4, t4
    addi t4, t4, -1
    and t4, t4, t1
    addi t6, t4, -32
    sll t5, t3, t4
    bltz t6, .l797_7
    mv t2, t5
    j .l797_8
.l797_7:
    sll t2, t2, t4
    not s0, t4
    srli t3, t3, 1
    srl t3, t3, s0
    or t2, t2, t3
.l797_8:
    srai t3, t6, 31
    and t3, t3, t5
    srli t1, t1, 1
    add a6, t4, a6
    bnez t1, .l797_4
    or a7, t3, t2
    seqz a7, a7
    add a6, a6, a7
    bnez a6, .l797_9
    j .l797_10
.l797_3:
    li a7, 32
    li t0, 64
    li t1, 32
    mv t3, a5
    mv t2, a4
.l797_11:
    neg t6, t1
    sub t4, a7, t1
    srl t5, t2, t6
    bltz t4, .l797_12
    mv t6, t5
    j .l797_13
.l797_12:
    sub s0, t0, t1
    srl t6, t3, t6
    not s0, s0
    slli s1, t2, 1
    sll s0, s1, s0
    or t6, t6, s0
.l797_13:
    srai t4, t4, 31
    and t4, t4, t5
    or t4, t6, t4
    snez t4, t4
    addi t4, t4, -1
    and t4, t4, t1
    addi t6, t4, -32
    sll t5, t3, t4
    bltz t6, .l797_14
    mv t2, t5
    j .l797_15
.l797_14:
    sll t2, t2, t4
    not s0, t4
    srli t3, t3, 1
    srl t3, t3, s0
    or t2, t2, t3
.l797_15:
    srai t3, t6, 31
    and t3, t3, t5
    srli t1, t1, 1
    add a6, t4, a6
    bnez t1, .l797_11
    or a7, t3, t2
    seqz a7, a7
    add a6, a6, a7
    addi a6, a6, 64
.l797_9:
    li a7, 64
    blt a6, a7, .l797_16
    addi a7, a6, -96
    sll a3, a5, a6
    bltz a7, .l797_17
    mv a0, a3
    j .l797_18
.l797_16:
    addi t0, a6, -32
    sll a7, a3, a6
    bltz t0, .l797_19
    mv a0, a7
    j .l797_20
.l797_17:
    not a0, a6
    srli a5, a5, 1
    srl a0, a5, a0
    sll a4, a4, a6
    or a0, a4, a0
.l797_18:
    srai a4, a7, 31
    and a3, a4, a3
    j .l797_10
.l797_19:
    not t1, a6
    srli a3, a3, 1
    srl a3, a3, t1
    sll a0, a0, a6
    or a0, a0, a3
.l797_20:
    srai a3, t0, 31
    and a3, a3, a7
    neg t1, a6
    li a7, 32
    sub a7, a7, a6
    srl t0, a4, t1
    bltz a7, .l797_21
    mv a4, t0
    j .l797_22
.l797_21:
    li t2, 64
    sub t2, t2, a6
    srl a5, a5, t1
    not t1, t2
    slli a4, a4, 1
    sll a4, a4, t1
    or a4, a5, a4
.l797_22:
    srai a5, a7, 31
    and a5, a5, t0
    or a0, a5, a0
    or a3, a4, a3
.l797_10:
    li a4, 16
    sub a5, a4, a6
    lw s0, 12(sp)
    lw s1, 8(sp)
    addi sp, sp, 16
.l797_1:
    lui a4, 4
    addi a4, a4, -1
    bge a5, a4, .l797_23
.l797_2:
    li a0, 0
    li a1, 0
    ret
.l797_23:
    lui a4, 1048572
    addi a4, a4, 1
    add a4, a5, a4
    li a6, 63
    and a2, a1, a2
    bgeu a4, a6, .l797_24
    lui a4, 4
    addi a1, a4, 62
    sub a6, a1, a5
    srl a1, a0, a6
    addi a4, a4, 30
    sub a5, a4, a5
    srai a4, a5, 31
    bltz a5, .l797_25
    srl a0, a0, a5
    j .l797_26
.l797_24:
    seqz a0, a2
    lui a1, 524288
    sub a1, a1, a0
    j .l797_27
.l797_25:
    srl a3, a3, a6
    not a5, a6
    slli a0, a0, 1
    sll a0, a0, a5
    or a0, a3, a0
.l797_26:
    and a1, a4, a1
    beqz a2, .l797_28
    snez a2, a0
    add a1, a1, a2
    neg a1, a1
.l797_27:
    neg a0, a0
.l797_28:
    ret

__fixunstfsi:
    lw a1, 12(a0)
    lw a3, 8(a0)
    lw a4, 4(a0)
    slli a5, a1, 1
    srli a5, a5, 17
    beqz a5, .l798_0
    slli a0, a3, 15
    srli a4, a4, 17
    srli a3, a3, 17
    or a0, a0, a4
    slli a2, a1, 15
    or a2, a2, a3
    lui a3, 524288
    or a2, a2, a3
    mv a3, a0
    j .l798_1
.l798_0:
    lw a0, 0(a0)
    slli a2, a1, 16
    srli a2, a2, 16
    or a5, a3, a0
    or a6, a2, a4
    or a5, a5, a6
    beqz a5, .l798_2
    addi sp, sp, -16
    sw s0, 12(sp)
    or a5, a3, a2
    beqz a5, .l798_3
    li a5, 0
    li a6, 32
    li a7, 64
    li t0, 32
    mv t2, a3
    mv t1, a2
.l798_4:
    neg t5, t0
    sub t3, a6, t0
    srl t4, t1, t5
    bltz t3, .l798_5
    mv t5, t4
    j .l798_6
.l798_5:
    sub t6, a7, t0
    srl t5, t2, t5
    not t6, t6
    slli s0, t1, 1
    sll t6, s0, t6
    or t5, t5, t6
.l798_6:
    srai t3, t3, 31
    and t3, t3, t4
    or t3, t5, t3
    snez t3, t3
    addi t3, t3, -1
    and t3, t3, t0
    addi t5, t3, -32
    sll t4, t2, t3
    bltz t5, .l798_7
    mv t1, t4
    j .l798_8
.l798_7:
    sll t1, t1, t3
    not t6, t3
    srli t2, t2, 1
    srl t2, t2, t6
    or t1, t1, t2
.l798_8:
    srai t2, t5, 31
    and t2, t2, t4
    srli t0, t0, 1
    add a5, t3, a5
    bnez t0, .l798_4
    or a6, t2, t1
    seqz a6, a6
    add a5, a5, a6
    bnez a5, .l798_9
    j .l798_10
.l798_2:
    li a0, 0
    ret
.l798_3:
    li a6, 32
    li a7, 64
    li t0, 32
    mv t2, a0
    mv t1, a4
.l798_11:
    neg t5, t0
    sub t3, a6, t0
    srl t4, t1, t5
    bltz t3, .l798_12
    mv t5, t4
    j .l798_13
.l798_12:
    sub t6, a7, t0
    srl t5, t2, t5
    not t6, t6
    slli s0, t1, 1
    sll t6, s0, t6
    or t5, t5, t6
.l798_13:
    srai t3, t3, 31
    and t3, t3, t4
    or t3, t5, t3
    snez t3, t3
    addi t3, t3, -1
    and t3, t3, t0
    addi t5, t3, -32
    sll t4, t2, t3
    bltz t5, .l798_14
    mv t1, t4
    j .l798_15
.l798_14:
    sll t1, t1, t3
    not t6, t3
    srli t2, t2, 1
    srl t2, t2, t6
    or t1, t1, t2
.l798_15:
    srai t2, t5, 31
    and t2, t2, t4
    srli t0, t0, 1
    add a5, t3, a5
    bnez t0, .l798_11
    or a6, t2, t1
    seqz a6, a6
    add a5, a5, a6
    addi a5, a5, 64
.l798_9:
    li a6, 64
    blt a5, a6, .l798_16
    addi a6, a5, -96
    sll a3, a0, a5
    bltz a6, .l798_17
    mv a2, a3
    j .l798_18
.l798_16:
    addi a7, a5, -32
    sll a6, a3, a5
    bltz a7, .l798_19
    mv a2, a6
    j .l798_20
.l798_17:
    not a2, a5
    srli a0, a0, 1
    srl a0, a0, a2
    sll a2, a4, a5
    or a2, a2, a0
.l798_18:
    srai a0, a6, 31
    and a3, a0, a3
    j .l798_10
.l798_19:
    not t0, a5
    srli a3, a3, 1
    srl a3, a3, t0
    sll a2, a2, a5
    or a2, a2, a3
.l798_20:
    srai a3, a7, 31
    and a3, a3, a6
    neg t0, a5
    li a6, 32
    sub a6, a6, a5
    srl a7, a4, t0
    bltz a6, .l798_21
    mv a0, a7
    j .l798_22
.l798_21:
    li t1, 64
    sub t1, t1, a5
    srl a0, a0, t0
    not t0, t1
    slli a4, a4, 1
    sll a4, a4, t0
    or a0, a0, a4
.l798_22:
    srai a4, a6, 31
    and a4, a4, a7
    or a2, a4, a2
    or a3, a0, a3
.l798_10:
    li a0, 16
    sub a5, a0, a5
    lw s0, 12(sp)
    addi sp, sp, 16
.l798_1:
    li a0, 0
    bltz a1, .l798_23
    lui a1, 4
    addi a1, a1, -1
    blt a5, a1, .l798_23
    lui a0, 1048572
    addi a0, a0, 1
    add a1, a5, a0
    li a4, 31
    li a0, -1
    bltu a4, a1, .l798_23
    lui a0, 4
    addi a1, a0, 30
    sub a1, a1, a5
    bltz a1, .l798_24
    srl a0, a2, a1
.l798_23:
    ret
.l798_24:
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
    beqz a5, .l799_0
    slli a0, a3, 15
    srli a4, a4, 17
    srli a3, a3, 17
    or a0, a0, a4
    slli a2, a1, 15
    or a2, a2, a3
    lui a3, 524288
    or a2, a2, a3
    mv a3, a0
    j .l799_1
.l799_0:
    lw a0, 0(a0)
    slli a2, a1, 16
    srli a2, a2, 16
    or a5, a3, a0
    or a6, a2, a4
    or a5, a5, a6
    beqz a5, .l799_2
    addi sp, sp, -16
    sw s0, 12(sp)
    or a5, a3, a2
    beqz a5, .l799_3
    li a5, 0
    li a6, 32
    li a7, 64
    li t0, 32
    mv t2, a3
    mv t1, a2
.l799_4:
    neg t5, t0
    sub t3, a6, t0
    srl t4, t1, t5
    bltz t3, .l799_5
    mv t5, t4
    j .l799_6
.l799_5:
    sub t6, a7, t0
    srl t5, t2, t5
    not t6, t6
    slli s0, t1, 1
    sll t6, s0, t6
    or t5, t5, t6
.l799_6:
    srai t3, t3, 31
    and t3, t3, t4
    or t3, t5, t3
    snez t3, t3
    addi t3, t3, -1
    and t3, t3, t0
    addi t5, t3, -32
    sll t4, t2, t3
    bltz t5, .l799_7
    mv t1, t4
    j .l799_8
.l799_7:
    sll t1, t1, t3
    not t6, t3
    srli t2, t2, 1
    srl t2, t2, t6
    or t1, t1, t2
.l799_8:
    srai t2, t5, 31
    and t2, t2, t4
    srli t0, t0, 1
    add a5, t3, a5
    bnez t0, .l799_4
    or a6, t2, t1
    seqz a6, a6
    add a5, a5, a6
    bnez a5, .l799_9
    j .l799_10
.l799_2:
    li a0, 0
    li a1, 0
    ret
.l799_3:
    li a6, 32
    li a7, 64
    li t0, 32
    mv t2, a0
    mv t1, a4
.l799_11:
    neg t5, t0
    sub t3, a6, t0
    srl t4, t1, t5
    bltz t3, .l799_12
    mv t5, t4
    j .l799_13
.l799_12:
    sub t6, a7, t0
    srl t5, t2, t5
    not t6, t6
    slli s0, t1, 1
    sll t6, s0, t6
    or t5, t5, t6
.l799_13:
    srai t3, t3, 31
    and t3, t3, t4
    or t3, t5, t3
    snez t3, t3
    addi t3, t3, -1
    and t3, t3, t0
    addi t5, t3, -32
    sll t4, t2, t3
    bltz t5, .l799_14
    mv t1, t4
    j .l799_15
.l799_14:
    sll t1, t1, t3
    not t6, t3
    srli t2, t2, 1
    srl t2, t2, t6
    or t1, t1, t2
.l799_15:
    srai t2, t5, 31
    and t2, t2, t4
    srli t0, t0, 1
    add a5, t3, a5
    bnez t0, .l799_11
    or a6, t2, t1
    seqz a6, a6
    add a5, a5, a6
    addi a5, a5, 64
.l799_9:
    li a6, 64
    blt a5, a6, .l799_16
    addi a6, a5, -96
    sll a3, a0, a5
    bltz a6, .l799_17
    mv a2, a3
    j .l799_18
.l799_16:
    addi a7, a5, -32
    sll a6, a3, a5
    bltz a7, .l799_19
    mv a2, a6
    j .l799_20
.l799_17:
    not a2, a5
    srli a0, a0, 1
    srl a0, a0, a2
    sll a2, a4, a5
    or a2, a2, a0
.l799_18:
    srai a0, a6, 31
    and a3, a0, a3
    j .l799_10
.l799_19:
    not t0, a5
    srli a3, a3, 1
    srl a3, a3, t0
    sll a2, a2, a5
    or a2, a2, a3
.l799_20:
    srai a3, a7, 31
    and a3, a3, a6
    neg t0, a5
    li a6, 32
    sub a6, a6, a5
    srl a7, a4, t0
    bltz a6, .l799_21
    mv a0, a7
    j .l799_22
.l799_21:
    li t1, 64
    sub t1, t1, a5
    srl a0, a0, t0
    not t0, t1
    slli a4, a4, 1
    sll a4, a4, t0
    or a0, a0, a4
.l799_22:
    srai a4, a6, 31
    and a4, a4, a7
    or a2, a4, a2
    or a3, a0, a3
.l799_10:
    li a0, 16
    sub a5, a0, a5
    lw s0, 12(sp)
    addi sp, sp, 16
.l799_1:
    li a0, 0
    bltz a1, .l799_23
    lui a1, 4
    addi a4, a1, -1
    mv a1, a0
    blt a5, a4, .l799_24
    lui a0, 1048572
    addi a0, a0, 1
    add a4, a5, a0
    li a0, -1
    li a6, 63
    li a1, -1
    bltu a6, a4, .l799_24
    lui a0, 4
    addi a4, a0, 62
    addi a0, a0, 30
    sub a1, a0, a5
    sub a4, a4, a5
    bltz a1, .l799_25
    srl a0, a2, a1
    j .l799_26
.l799_23:
    mv a1, a0
    ret
.l799_25:
    srl a0, a3, a4
    not a3, a4
    slli a5, a2, 1
    sll a3, a5, a3
    or a0, a0, a3
.l799_26:
    srl a2, a2, a4
    srai a1, a1, 31
    and a1, a1, a2
.l799_24:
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
    bnez a7, .l802_0
    srli a5, a5, 1
    beq a5, a6, .l802_1
    sltu a6, a6, a5
    beqz a6, .l802_2
    j .l802_3
.l802_0:
    srli a5, a5, 17
    lui a6, 4
    addi a7, a6, 110
    bltu a7, a5, .l802_4
    addi a6, a6, -2
    bltu a6, a5, .l802_5
    li a1, 0
    li a3, 0
    li a4, 0
    lui a5, 524288
    and a2, a2, a5
    j .l802_4
.l802_1:
    snez a6, a4
    bnez a6, .l802_3
.l802_2:
    or a6, a1, a3
    beqz a6, .l802_4
    lui a6, 524272
    xor a5, a5, a6
    or a5, a4, a5
    bnez a5, .l802_4
.l802_3:
    li a1, 0
    li a3, 0
    li a4, 0
    lui a2, 524280
    j .l802_4
.l802_5:
    li a6, 1
    lui a7, 4
    srli t1, a5, 4
    li t2, 1026
    addi t0, a7, 47
    bltu t2, t1, .l802_6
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
    j .l802_7
.l802_6:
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
.l802_7:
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
.l802_4:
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
    bnez a5, .l803_0
    srli a5, a6, 1
    beq a5, a7, .l803_1
    sltu a6, a7, a5
    beqz a6, .l803_2
    j .l803_3
.l803_0:
    srli a7, a6, 17
    lui a5, 4
    addi t0, a5, 110
    bltu t0, a7, .l803_4
    li t0, -1
    addi t0, t0, 1
    seqz t0, t0
    lui t1, 524288
    addi t1, t1, -1
    add t0, t0, t1
    addi t1, a5, -2
    and a5, a2, t0
    bltu t1, a7, .l803_5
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
    j .l803_4
.l803_1:
    snez a6, a3
    bnez a6, .l803_3
.l803_2:
    or a6, a1, a4
    beqz a6, .l803_4
    lui a6, 524272
    xor a5, a5, a6
    or a5, a3, a5
    bnez a5, .l803_4
.l803_3:
    li a1, 0
    li a4, 0
    li a3, 0
    lui a2, 524280
    j .l803_4
.l803_5:
    li t1, 1
    lui a6, 4
    srli t0, a7, 4
    li t3, 1026
    addi t2, a6, 47
    bltu t3, t0, .l803_6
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
    j .l803_7
.l803_6:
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
.l803_7:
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
    beq a4, t3, .l803_8
    sltu t2, a4, t3
.l803_8:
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
.l803_4:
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
    bnez a5, .l804_0
    srli a5, a6, 1
    beq a5, a7, .l804_1
    sltu a6, a7, a5
    beqz a6, .l804_2
    j .l804_3
.l804_0:
    srli a7, a6, 17
    lui a5, 4
    addi t0, a5, 110
    bltu t0, a7, .l804_4
    li t0, -1
    addi t0, t0, 1
    seqz t0, t0
    lui t1, 524288
    addi t1, t1, -1
    add t0, t0, t1
    addi t1, a5, -2
    and a5, a2, t0
    bltu t1, a7, .l804_5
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
    j .l804_4
.l804_1:
    snez a6, a3
    bnez a6, .l804_3
.l804_2:
    or a6, a1, a4
    beqz a6, .l804_4
    lui a6, 524272
    xor a5, a5, a6
    or a5, a3, a5
    bnez a5, .l804_4
.l804_3:
    li a1, 0
    li a4, 0
    li a3, 0
    lui a2, 524280
    j .l804_4
.l804_5:
    li t1, 1
    lui a6, 4
    srli t0, a7, 4
    li t3, 1026
    addi t2, a6, 47
    bltu t3, t0, .l804_6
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
    j .l804_7
.l804_6:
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
.l804_7:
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
    beq a4, t3, .l804_8
    sltu t2, a4, t3
.l804_8:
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
.l804_4:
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
    bnez a7, .l805_0
    srli a5, a5, 1
    beq a5, a6, .l805_1
    sltu a6, a6, a5
    beqz a6, .l805_2
    j .l805_3
.l805_0:
    srli t3, a5, 17
    lui a6, 4
    addi a7, a6, 110
    bltu a7, t3, .l805_4
    addi a6, a6, -2
    bltu a6, t3, .l805_5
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
    j .l805_4
.l805_1:
    snez a6, a3
    bnez a6, .l805_3
.l805_2:
    or a6, a1, a4
    beqz a6, .l805_4
    lui a6, 524272
    xor a5, a5, a6
    or a5, a3, a5
    bnez a5, .l805_4
.l805_3:
    li a1, 0
    li a4, 0
    li a3, 0
    lui a2, 524280
    j .l805_4
.l805_5:
    li a5, 1
    lui a6, 4
    addi a7, a6, 46
    srli t0, t3, 4
    li t1, 1027
    sub t2, a7, t3
    bgeu t0, t1, .l805_6
    addi a6, t2, 1
    li t0, -1
    addi a7, t2, -31
    sll a6, t0, a6
    bltz a7, .l805_7
    sll t0, t0, a7
    j .l805_8
.l805_6:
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
    bne t3, t0, .l805_9
    li t3, 0
    li t4, 0
    li t5, 0
    li t0, -1
    j .l805_10
.l805_7:
    li t0, 30
    sub t0, t0, t2
    lui t1, 524288
    addi t1, t1, -1
    srl t0, t1, t0
    or t0, a6, t0
.l805_8:
    srai a7, a7, 31
    lui t1, 4
    addi t1, t1, 47
    and a6, a7, a6
    li a7, 0
    bne t3, t1, .l805_11
    li t1, 0
    j .l805_12
.l805_9:
    li t0, -1
.l805_12:
    li t3, 0
    li t4, 0
    sll t5, a5, t2
    addi t2, t2, 32
    srai a5, t2, 31
    and a5, a5, t5
    slti t2, t2, 0
    addi t2, t2, -1
    and t5, t2, t5
    j .l805_10
.l805_11:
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
.l805_10:
    add a1, a5, a1
    sltu a5, a1, a5
    add a4, t5, a4
    add a4, a4, a5
    beq a4, t5, .l805_13
    sltu a5, a4, t5
.l805_13:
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
.l805_4:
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
    beq a5, a6, .l806_0
    sltu a0, a6, a5
    beqz a0, .l806_1
    j .l806_2
.l806_0:
    snez a0, a2
    bnez a0, .l806_2
.l806_1:
    lw a0, 4(a1)
    lw a1, 0(a1)
    or a6, a1, a0
    beqz a6, .l806_3
    lui a6, 524272
    xor a5, a5, a6
    or a5, a2, a5
    bnez a5, .l806_3
.l806_2:
    li a1, 0
    li a0, 0
    li a2, 0
    lui a3, 524280
.l806_4:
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
.l806_3:
    lui a5, 524272
    xor a5, a3, a5
    or a5, a2, a5
    beqz a5, .l806_4
    srli a5, a2, 31
    or a4, a4, a5
    slli a5, a2, 1
    or a5, a5, a1
    or a4, a4, a0
    or a4, a5, a4
    beqz a4, .l806_4
    bltz a3, .l806_2
    srli a4, a3, 16
    beqz a4, .l806_5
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
    j .l806_6
.l806_5:
    slli a3, a3, 16
    srli a3, a3, 16
    or a4, a2, a1
    or a5, a3, a0
    or a4, a4, a5
    beqz a4, .l806_7
    or a4, a2, a3
    beqz a4, .l806_8
    li a4, 0
    li a5, 32
    li a6, 64
    li a7, 32
    mv t1, a2
    mv t0, a3
.l806_9:
    neg t4, a7
    sub t2, a5, a7
    srl t3, t0, t4
    bltz t2, .l806_10
    mv t4, t3
    j .l806_11
.l806_10:
    sub t5, a6, a7
    srl t4, t1, t4
    not t5, t5
    slli t6, t0, 1
    sll t5, t6, t5
    or t4, t4, t5
.l806_11:
    srai t2, t2, 31
    and t2, t2, t3
    or t2, t4, t2
    snez t2, t2
    addi t2, t2, -1
    and t2, t2, a7
    addi t4, t2, -32
    sll t3, t1, t2
    bltz t4, .l806_12
    mv t0, t3
    j .l806_13
.l806_12:
    sll t0, t0, t2
    not t5, t2
    srli t1, t1, 1
    srl t1, t1, t5
    or t0, t0, t1
.l806_13:
    srai t1, t4, 31
    and t1, t1, t3
    srli a7, a7, 1
    add a4, t2, a4
    bnez a7, .l806_9
    or a5, t1, t0
    seqz a5, a5
    add a4, a4, a5
    bnez a4, .l806_14
    j .l806_15
.l806_7:
    lui a4, 1048572
    addi a4, a4, 1
    j .l806_16
.l806_8:
    li a5, 32
    li a6, 64
    li a7, 32
    mv t1, a1
    mv t0, a0
.l806_17:
    neg t4, a7
    sub t2, a5, a7
    srl t3, t0, t4
    bltz t2, .l806_18
    mv t4, t3
    j .l806_19
.l806_18:
    sub t5, a6, a7
    srl t4, t1, t4
    not t5, t5
    slli t6, t0, 1
    sll t5, t6, t5
    or t4, t4, t5
.l806_19:
    srai t2, t2, 31
    and t2, t2, t3
    or t2, t4, t2
    snez t2, t2
    addi t2, t2, -1
    and t2, t2, a7
    addi t4, t2, -32
    sll t3, t1, t2
    bltz t4, .l806_20
    mv t0, t3
    j .l806_21
.l806_20:
    sll t0, t0, t2
    not t5, t2
    srli t1, t1, 1
    srl t1, t1, t5
    or t0, t0, t1
.l806_21:
    srai t1, t4, 31
    and t1, t1, t3
    srli a7, a7, 1
    add a4, t2, a4
    bnez a7, .l806_17
    or a5, t1, t0
    seqz a5, a5
    add a4, a4, a5
    addi a4, a4, 64
.l806_14:
    li a5, 64
    blt a4, a5, .l806_22
    addi a5, a4, -96
    sll a2, a1, a4
    bltz a5, .l806_23
    mv a3, a2
    j .l806_24
.l806_22:
    not a5, a4
    addi a6, a4, -32
    sll t0, a2, a4
    bltz a6, .l806_25
    mv a2, t0
    j .l806_26
.l806_23:
    not a3, a4
    srli a1, a1, 1
    srl a1, a1, a3
    sll a3, a0, a4
    or a3, a3, a1
.l806_24:
    li a1, 0
    li a0, 0
    srai a5, a5, 31
    and a2, a5, a2
    j .l806_15
.l806_25:
    srli a2, a2, 1
    srl a2, a2, a5
    sll a3, a3, a4
    or a2, a3, a2
.l806_26:
    srai a7, a6, 31
    neg t1, a4
    li a3, 32
    sub a3, a3, a4
    srl t2, a0, t1
    bltz a3, .l806_27
    mv t1, t2
    j .l806_28
.l806_27:
    li t3, 64
    sub t3, t3, a4
    srl t1, a1, t1
    not t3, t3
    slli t4, a0, 1
    sll t3, t4, t3
    or t1, t1, t3
.l806_28:
    and t0, a7, t0
    srai a3, a3, 31
    and a3, a3, t2
    sll t2, a1, a4
    bltz a6, .l806_29
    mv a0, t2
    j .l806_30
.l806_29:
    srli a1, a1, 1
    srl a1, a1, a5
    sll a0, a0, a4
    or a0, a0, a1
.l806_30:
    or a3, a3, a2
    or a2, t1, t0
    and a1, a7, t2
.l806_15:
    li a5, 16
    sub a4, a5, a4
.l806_6:
    lui a5, 1048572
    addi a5, a5, 1
    add a4, a4, a5
    andi a5, a4, 1
    bnez a5, .l806_16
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
    bltz t3, .l806_31
    sll a6, a2, a7
    j .l806_32
.l806_31:
    sll a6, a3, a7
    srli t4, a2, 1
    srl t4, t4, t1
    or a6, a6, t4
.l806_32:
    srl a2, a2, a5
    sll t2, t2, t0
    srl t4, a1, a5
    slli t5, a0, 1
    sll t0, t5, t0
    or t0, t4, t0
    srl t4, a0, a5
    bltz t3, .l806_33
    sll a1, a1, a7
    j .l806_34
.l806_33:
    sll a0, a0, a7
    srli a1, a1, 1
    srl a1, a1, t1
    or a1, a0, a1
.l806_34:
    or a2, a2, t2
    srl a3, a3, a5
    or a0, a6, t4
    snez a1, a1
    or a1, t0, a1
.l806_16:
    li t5, 0
    li a5, 0
    li t1, 0
    li a6, 0
    li t4, 0
    li a7, 0
    li t2, 0
    li t0, 0
    li t3, 115
.l806_35:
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
    beq a6, s2, .l806_36
    sltu t6, a6, s2
    j .l806_37
.l806_36:
    sltu t6, t1, s1
.l806_37:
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
    beq a5, s4, .l806_38
    sltu s5, s4, a5
    j .l806_39
.l806_38:
    sltu s5, t5, s3
.l806_39:
    xor s6, a6, s2
    xor s7, t1, s1
    or s6, s7, s6
    beqz s6, .l806_40
    xori s5, t6, 1
.l806_40:
    slli t6, t4, 1
    beqz s5, .l806_41
    beq a5, s4, .l806_42
    sltu s5, s4, a5
    j .l806_43
.l806_41:
    mv t5, s3
    j .l806_44
.l806_42:
    sltu s5, t5, s3
.l806_43:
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
.l806_44:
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
    bnez t3, .l806_35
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
    j .l806_4
