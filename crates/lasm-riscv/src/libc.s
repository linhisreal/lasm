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

scalbn:
    li a1, 1024
    blt a0, a1, .l134_0
    li a1, 2046
    lui a3, %hi(.l134_1)
    mv a2, a0
    blt a0, a1, .l134_2
    li a2, 2046
.l134_2:
    fld fa5, %lo(.l134_1)(a3)
    bgeu a1, a0, .l134_3
    li a0, 1023
    j .l134_4
.l134_0:
    li a1, -1023
    blt a1, a0, .l134_5
    lui a1, %hi(.l134_6)
    fld fa5, %lo(.l134_6)(a1)
    li a1, -1992
    fmul.d fa0, fa0, fa5
    bltu a1, a0, .l134_7
    lui a1, 1048575
    addi a1, a1, 1136
    bgeu a0, a1, .l134_8
    li a0, -1022
    j .l134_4
.l134_3:
    addi a0, a2, -1023
.l134_4:
    fmul.d fa0, fa0, fa5
.l134_5:
    addi a0, a0, 1023
    slli a0, a0, 20
    fmvp.d.x fa5, zero, a0
    fmul.d fa0, fa0, fa5
    ret
.l134_7:
    addi a0, a0, 969
    j .l134_5
.l134_8:
    addi a0, a0, 1938
    j .l134_4
    .section .rodata
.l134_1:
    .quad 0x7fe0000000000000
    .balign 8
.l134_6:
    .quad 0x0360000000000000
    .balign 4

scalbn.ilp32:
    li a3, 1024
    fmvp.d.x fa5, a0, a1
    blt a2, a3, .l135_0
    li a0, 2046
    lui a3, %hi(.l135_1)
    mv a1, a2
    blt a2, a0, .l135_2
    li a1, 2046
.l135_2:
    fld fa4, %lo(.l135_1)(a3)
    bgeu a0, a2, .l135_3
    li a2, 1023
    j .l135_4
.l135_0:
    li a0, -1023
    blt a0, a2, .l135_5
    lui a0, %hi(.l135_6)
    fld fa4, %lo(.l135_6)(a0)
    li a0, -1992
    fmul.d fa5, fa5, fa4
    bltu a0, a2, .l135_7
    lui a0, 1048575
    addi a0, a0, 1136
    bgeu a2, a0, .l135_8
    li a2, -1022
    j .l135_4
.l135_3:
    addi a2, a1, -1023
.l135_4:
    fmul.d fa5, fa5, fa4
.l135_5:
    addi a0, a2, 1023
    slli a0, a0, 20
    fmvp.d.x fa4, zero, a0
    fmul.d fa5, fa5, fa4
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
.l135_7:
    addi a2, a2, 969
    j .l135_5
.l135_8:
    addi a2, a2, 1938
    j .l135_4
    .section .rodata
.l135_1:
    .quad 0x7fe0000000000000
    .balign 8
.l135_6:
    .quad 0x0360000000000000
    .balign 4

ldexp:
    tail scalbn

scalbln:
    lui a1, 1048574
    addi a1, a1, -1807
    blt a1, a0, .l137_0
    mv a0, a1
.l137_0:
    lui a1, 2
    addi a1, a1, 1807
    blt a0, a1, .l137_1
    mv a0, a1
.l137_1:
    tail scalbn

scalbln.ilp32:
    lui a3, 1048574
    addi a3, a3, -1807
    blt a3, a2, .l138_0
    mv a2, a3
.l138_0:
    lui a3, 2
    addi a3, a3, 1807
    blt a2, a3, .l138_1
    mv a2, a3
.l138_1:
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
    beqz a0, .l143_0
    lui a0, %hi(.l143_1)
    fld fa5, %lo(.l143_1)(a0)
    flt.d a0, fa5, fa0
    fli.d fa5, inf
    bnez a0, .l143_2
    lui a0, %hi(.l143_3)
    fld fa5, %lo(.l143_3)(a0)
    flt.d a0, fa0, fa5
    fcvt.d.w fa5, zero
    beqz a0, .l143_4
.l143_2:
    fmv.d fa0, fa5
    ret
.l143_4:
    lui a0, %hi(.l143_5)
    fld fa5, %lo(.l143_5)(a0)
    fmul.d fa4, fa0, fa5
    fli.d fa5, 0.5
    fadd.d fa4, fa4, fa5
    fround.d fa3, fa4, rdn
    lui a0, %hi(.l143_6)
    fld fa2, %lo(.l143_6)(a0)
    lui a0, %hi(.l143_7)
    fld ft0, %lo(.l143_7)(a0)
    fcvt.w.d a0, fa4, rdn
    fmul.d fa4, fa3, fa2
    fadd.d fa4, fa0, fa4
    fmul.d fa2, fa3, ft0
    fadd.d fa0, fa2, fa4
    fsub.d ft0, fa0, fa4
    fsub.d ft1, fa0, ft0
    lui a1, %hi(.l143_8)
    fld ft2, %lo(.l143_8)(a1)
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
    lui a1, %hi(.l143_9)
    fld fa1, %lo(.l143_9)(a1)
    lui a1, %hi(.l143_10)
    fld fa0, %lo(.l143_10)(a1)
    lui a1, %hi(.l143_11)
    fld ft0, %lo(.l143_11)(a1)
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, ft0
    lui a1, %hi(.l143_12)
    fld fa0, %lo(.l143_12)(a1)
    lui a1, %hi(.l143_13)
    fld ft0, %lo(.l143_13)(a1)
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
    lui a1, %hi(.l143_14)
    fld ft0, %lo(.l143_14)(a1)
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
    blt a1, a0, .l143_15
    fsub.d fa4, fa4, fa0
    fadd.d fa3, fa3, fa4
    li a1, 1
    sub a1, a1, a0
    slli a1, a1, 20
    fmvp.d.x fa1, zero, a1
    fadd.d fa4, fa0, fa1
    lui a1, %hi(.l143_16)
    fld ft0, %lo(.l143_16)(a1)
    fsub.d fa4, fa4, fa1
    fsub.d fa2, fa0, fa4
    fadd.d fa2, fa3, fa2
    fmul.d fa3, fa1, ft0
    fmul.d fa5, fa3, fa5
    flt.d a1, fa5, fa2
    beqz a1, .l143_17
    fadd.d fa0, fa3, fa4
    tail scalbn
.l143_17:
    fli.d fa5, 0.5
    fneg.d fa5, fa5
    fmul.d fa5, fa3, fa5
    flt.d a1, fa2, fa5
    beqz a1, .l143_18
    fsub.d fa0, fa4, fa3
.l143_15:
    tail scalbn
.l143_18:
    fmv.d fa0, fa4
    tail scalbn
.l143_0:
    fmv.d fa5, fa0
    j .l143_2
    .section .rodata
    .balign 8
.l143_1:
    .quad 0x4086300000000000
.l143_3:
    .quad 0xc087500000000000
.l143_5:
    .quad 0x40471547652b82fe
.l143_6:
    .quad 0xbf962e42fee00000
.l143_7:
    .quad 0xbd9a39ef35600000
.l143_8:
    .quad 0xbb993c7673007e5f
.l143_9:
    .quad 0x3f2a01a01a01a01a
.l143_10:
    .quad 0x3f56c16c16c16c17
.l143_11:
    .quad 0x3f81111111111111
.l143_12:
    .quad 0x3fa5555555555555
.l143_13:
    .quad 0x3fc5555555555555
.l143_14:
    .quad 0x41a0000002000000
.l143_16:
    .quad 0x3cb0000000000000
    .balign 4

__lasm_exp.ilp32:
    fmvp.d.x fa4, a0, a1
    feq.d a0, fa4, fa4
    beqz a0, .l144_0
    lui a0, %hi(.l144_1)
    fld fa5, %lo(.l144_1)(a0)
    flt.d a0, fa5, fa4
    fli.d fa5, inf
    bnez a0, .l144_2
    lui a0, %hi(.l144_3)
    fld fa5, %lo(.l144_3)(a0)
    flt.d a0, fa4, fa5
    fcvt.d.w fa5, zero
    beqz a0, .l144_4
.l144_2:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
.l144_4:
    lui a0, %hi(.l144_5)
    fld fa5, %lo(.l144_5)(a0)
    fmvp.d.x fa3, a2, a3
    fmul.d fa2, fa4, fa5
    fli.d fa5, 0.5
    fadd.d fa2, fa2, fa5
    fround.d fa1, fa2, rdn
    lui a0, %hi(.l144_6)
    fld fa0, %lo(.l144_6)(a0)
    lui a0, %hi(.l144_7)
    fld ft0, %lo(.l144_7)(a0)
    fcvt.w.d a2, fa2, rdn
    fmul.d fa2, fa1, fa0
    fadd.d fa4, fa4, fa2
    fmul.d fa2, fa1, ft0
    fadd.d fa0, fa2, fa4
    fsub.d ft0, fa0, fa4
    fsub.d ft1, fa0, ft0
    lui a0, %hi(.l144_8)
    fld ft2, %lo(.l144_8)(a0)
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
    lui a0, %hi(.l144_9)
    fld fa1, %lo(.l144_9)(a0)
    lui a0, %hi(.l144_10)
    fld fa0, %lo(.l144_10)(a0)
    lui a0, %hi(.l144_11)
    fld ft0, %lo(.l144_11)(a0)
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, ft0
    lui a0, %hi(.l144_12)
    fld fa0, %lo(.l144_12)(a0)
    lui a0, %hi(.l144_13)
    fld ft0, %lo(.l144_13)(a0)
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
    lui a0, %hi(.l144_14)
    fld ft0, %lo(.l144_14)(a0)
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
    blt a0, a2, .l144_15
    fsub.d fa3, fa3, fa4
    fadd.d fa2, fa2, fa3
    li a0, 1
    sub a0, a0, a2
    slli a0, a0, 20
    fmvp.d.x fa1, zero, a0
    fadd.d fa3, fa4, fa1
    lui a0, %hi(.l144_16)
    fld fa0, %lo(.l144_16)(a0)
    fsub.d fa3, fa3, fa1
    fsub.d fa4, fa4, fa3
    fadd.d fa2, fa2, fa4
    fmul.d fa4, fa1, fa0
    fmul.d fa5, fa4, fa5
    flt.d a0, fa5, fa2
    beqz a0, .l144_17
    fadd.d fa4, fa4, fa3
    j .l144_15
.l144_17:
    fli.d fa5, 0.5
    fneg.d fa5, fa5
    fmul.d fa5, fa4, fa5
    flt.d a0, fa2, fa5
    beqz a0, .l144_18
    fsub.d fa4, fa3, fa4
    j .l144_15
.l144_18:
    fmv.d fa4, fa3
.l144_15:
    fmv.x.w a0, fa4
    fmvh.x.d a1, fa4
    tail scalbn
.l144_0:
    fmv.d fa5, fa4
    j .l144_2
    .section .rodata
    .balign 8
.l144_1:
    .quad 0x4086300000000000
.l144_3:
    .quad 0xc087500000000000
.l144_5:
    .quad 0x40471547652b82fe
.l144_6:
    .quad 0xbf962e42fee00000
.l144_7:
    .quad 0xbd9a39ef35600000
.l144_8:
    .quad 0xbb993c7673007e5f
.l144_9:
    .quad 0x3f2a01a01a01a01a
.l144_10:
    .quad 0x3f56c16c16c16c17
.l144_11:
    .quad 0x3f81111111111111
.l144_12:
    .quad 0x3fa5555555555555
.l144_13:
    .quad 0x3fc5555555555555
.l144_14:
    .quad 0x41a0000002000000
.l144_16:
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
    lui a0, %hi(.l147_0)
    fld fa5, %lo(.l147_0)(a0)
    fabs.d fa4, fa0
    flt.d a0, fa5, fa4
    beqz a0, .l147_1
    fcvt.d.w fa1, zero
.l147_2:
    lw ra, 12(sp)
    fld fs0, 0(sp)
    addi sp, sp, 16
    tail __lasm_exp
.l147_1:
    fround.d fa5, fa0, rdn
    feq.d a0, fa5, fa0
    beqz a0, .l147_3
    fcvt.w.d a0, fa0, rtz
    fli.d fa0, 1.0
    j .l147_4
.l147_3:
    lui a0, %hi(.l147_5)
    fld fa5, %lo(.l147_5)(a0)
    fli.d fa4, 0.5
    fadd.d fa4, fa0, fa4
    fround.d fs0, fa4, rdn
    flt.d a0, fa5, fs0
    beqz a0, .l147_6
    lui a0, %hi(.l147_7)
    fld fa5, %lo(.l147_7)(a0)
    lui a0, %hi(.l147_8)
    fld fa4, %lo(.l147_8)(a0)
    fsub.d fa3, fa0, fs0
    fmul.d fa5, fa3, fa5
    fmul.d fa4, fa3, fa4
    fsub.d fa2, fa4, fa3
    lui a0, %hi(.l147_9)
    fld fa1, %lo(.l147_9)(a0)
    lui a0, %hi(.l147_10)
    fld fa0, %lo(.l147_10)(a0)
    fsub.d fa4, fa4, fa2
    fmul.d fa2, fa4, fa1
    fsub.d fa2, fa2, fa5
    fmul.d ft0, fa4, fa0
    fsub.d fa2, fa2, ft0
    fsub.d fa4, fa3, fa4
    fmul.d fa1, fa4, fa1
    lui a0, %hi(.l147_11)
    fld ft0, %lo(.l147_11)(a0)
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
.l147_4:
    lw ra, 12(sp)
    fld fs0, 0(sp)
    addi sp, sp, 16
    tail scalbn
.l147_6:
    lui a0, %hi(.l147_7)
    fld fa5, %lo(.l147_7)(a0)
    lui a0, %hi(.l147_8)
    fld fa4, %lo(.l147_8)(a0)
    fmul.d fa5, fa0, fa5
    fmul.d fa4, fa0, fa4
    fsub.d fa3, fa4, fa0
    fsub.d fa4, fa4, fa3
    lui a0, %hi(.l147_9)
    fld fa3, %lo(.l147_9)(a0)
    lui a0, %hi(.l147_10)
    fld fa2, %lo(.l147_10)(a0)
    fsub.d fa1, fa0, fa4
    fmul.d ft0, fa4, fa3
    fsub.d ft0, ft0, fa5
    fmul.d fa4, fa4, fa2
    fsub.d fa4, ft0, fa4
    fmul.d fa3, fa1, fa3
    lui a0, %hi(.l147_11)
    fld ft0, %lo(.l147_11)(a0)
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
    j .l147_2
    .section .rodata
    .balign 8
.l147_0:
    .quad 0x4091300000000000
.l147_5:
    .quad 0xc08fe00000000000
.l147_7:
    .quad 0x3fe62e42fefa39ef
.l147_8:
    .quad 0x41a0000002000000
.l147_9:
    .quad 0x3fe62e4300000000
.l147_10:
    .quad 0x3e205c6110000000
.l147_11:
    .quad 0x3c7abc9e3b39803f
    .balign 4

exp2.ilp32:
    lui a2, %hi(.l148_0)
    fld fa4, %lo(.l148_0)(a2)
    fmvp.d.x fa5, a0, a1
    fabs.d fa3, fa5
    flt.d a0, fa4, fa3
    beqz a0, .l148_1
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    li a2, 0
    li a3, 0
    tail __lasm_exp
.l148_1:
    fround.d fa4, fa5, rdn
    feq.d a0, fa4, fa5
    beqz a0, .l148_2
    fcvt.w.d a2, fa5, rtz
    lui a1, 261888
    li a0, 0
    tail scalbn
.l148_2:
    lui a0, %hi(.l148_3)
    fld fa4, %lo(.l148_3)(a0)
    fli.d fa3, 0.5
    fadd.d fa3, fa5, fa3
    fround.d fa2, fa3, rdn
    flt.d a0, fa4, fa2
    beqz a0, .l148_4
    addi sp, sp, -16
    sw ra, 12(sp)
    lui a0, %hi(.l148_5)
    fld fa4, %lo(.l148_5)(a0)
    lui a0, %hi(.l148_6)
    fld fa3, %lo(.l148_6)(a0)
    fsub.d fa5, fa5, fa2
    fmul.d fa4, fa5, fa4
    fmul.d fa3, fa5, fa3
    fsd fa2, 0(sp)
    fsub.d fa2, fa3, fa5
    lui a0, %hi(.l148_7)
    fld fa1, %lo(.l148_7)(a0)
    lui a0, %hi(.l148_8)
    fld fa0, %lo(.l148_8)(a0)
    fsub.d fa3, fa3, fa2
    fmul.d fa2, fa3, fa1
    fsub.d fa2, fa2, fa4
    fmul.d ft0, fa3, fa0
    fsub.d fa2, fa2, ft0
    fsub.d fa3, fa5, fa3
    fmul.d fa1, fa3, fa1
    lui a0, %hi(.l148_9)
    fld ft0, %lo(.l148_9)(a0)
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
.l148_4:
    lui a0, %hi(.l148_5)
    fld fa4, %lo(.l148_5)(a0)
    lui a0, %hi(.l148_6)
    fld fa3, %lo(.l148_6)(a0)
    fmul.d fa4, fa5, fa4
    fmul.d fa3, fa5, fa3
    fsub.d fa2, fa3, fa5
    fsub.d fa3, fa3, fa2
    lui a0, %hi(.l148_7)
    fld fa2, %lo(.l148_7)(a0)
    lui a0, %hi(.l148_8)
    fld fa1, %lo(.l148_8)(a0)
    fsub.d fa0, fa5, fa3
    fmul.d ft0, fa3, fa2
    fsub.d ft0, ft0, fa4
    fmul.d fa3, fa3, fa1
    fsub.d fa3, ft0, fa3
    fmul.d fa2, fa0, fa2
    lui a0, %hi(.l148_9)
    fld ft0, %lo(.l148_9)(a0)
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
.l148_0:
    .quad 0x4091300000000000
.l148_3:
    .quad 0xc08fe00000000000
.l148_5:
    .quad 0x3fe62e42fefa39ef
.l148_6:
    .quad 0x41a0000002000000
.l148_7:
    .quad 0x3fe62e4300000000
.l148_8:
    .quad 0x3e205c6110000000
.l148_9:
    .quad 0x3c7abc9e3b39803f
    .balign 4

exp10:
    lui a0, %hi(.l149_0)
    fld fa5, %lo(.l149_0)(a0)
    fabs.d fa4, fa0
    flt.d a0, fa5, fa4
    beqz a0, .l149_1
    fli.d fa5, 3.0
    fmul.d fa0, fa0, fa5
    fcvt.d.w fa1, zero
    tail __lasm_exp
.l149_1:
    lui a0, %hi(.l149_2)
    fld fa5, %lo(.l149_2)(a0)
    lui a0, %hi(.l149_3)
    fld fa4, %lo(.l149_3)(a0)
    fmul.d fa5, fa0, fa5
    fmul.d fa4, fa0, fa4
    fsub.d fa3, fa4, fa0
    fsub.d fa4, fa4, fa3
    lui a0, %hi(.l149_4)
    fld fa3, %lo(.l149_4)(a0)
    lui a0, %hi(.l149_5)
    fld fa2, %lo(.l149_5)(a0)
    fsub.d fa1, fa0, fa4
    fmul.d ft0, fa4, fa3
    fsub.d ft0, ft0, fa5
    fmul.d fa4, fa4, fa2
    fadd.d fa4, fa4, ft0
    fmul.d fa3, fa1, fa3
    lui a0, %hi(.l149_6)
    fld ft0, %lo(.l149_6)(a0)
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
.l149_0:
    .quad 0x4079000000000000
.l149_2:
    .quad 0x40026bb1bbb55516
.l149_3:
    .quad 0x41a0000002000000
.l149_4:
    .quad 0x40026bb1b8000000
.l149_5:
    .quad 0x3e5daaa8b0000000
.l149_6:
    .quad 0xbcaf48ad494ea3e9
    .balign 4

exp10.ilp32:
    lui a2, %hi(.l150_0)
    fld fa4, %lo(.l150_0)(a2)
    fmvp.d.x fa5, a0, a1
    fabs.d fa3, fa5
    flt.d a0, fa4, fa3
    beqz a0, .l150_1
    fli.d fa4, 3.0
    fmul.d fa5, fa5, fa4
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    li a2, 0
    li a3, 0
    tail __lasm_exp
.l150_1:
    lui a0, %hi(.l150_2)
    fld fa4, %lo(.l150_2)(a0)
    lui a0, %hi(.l150_3)
    fld fa3, %lo(.l150_3)(a0)
    fmul.d fa4, fa5, fa4
    fmul.d fa3, fa5, fa3
    fsub.d fa2, fa3, fa5
    fsub.d fa3, fa3, fa2
    lui a0, %hi(.l150_4)
    fld fa2, %lo(.l150_4)(a0)
    lui a0, %hi(.l150_5)
    fld fa1, %lo(.l150_5)(a0)
    fsub.d fa0, fa5, fa3
    fmul.d ft0, fa3, fa2
    fsub.d ft0, ft0, fa4
    fmul.d fa3, fa3, fa1
    fadd.d fa3, fa3, ft0
    fmul.d fa2, fa0, fa2
    lui a0, %hi(.l150_6)
    fld ft0, %lo(.l150_6)(a0)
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
.l150_0:
    .quad 0x4079000000000000
.l150_2:
    .quad 0x40026bb1bbb55516
.l150_3:
    .quad 0x41a0000002000000
.l150_4:
    .quad 0x40026bb1b8000000
.l150_5:
    .quad 0x3e5daaa8b0000000
.l150_6:
    .quad 0xbcaf48ad494ea3e9
    .balign 4

__lasm_expm1:
    lui a0, %hi(.l151_0)
    fld fa5, %lo(.l151_0)(a0)
    fmul.d fa5, fa0, fa5
    fli.d fa4, 0.5
    fadd.d fa5, fa5, fa4
    fround.d fa3, fa5, rdn
    lui a0, %hi(.l151_1)
    fld fa2, %lo(.l151_1)(a0)
    lui a0, %hi(.l151_2)
    fld fa1, %lo(.l151_2)(a0)
    fcvt.w.d a0, fa5, rdn
    fmul.d fa5, fa3, fa2
    fadd.d fa5, fa0, fa5
    fmul.d fa2, fa3, fa1
    fadd.d fa1, fa2, fa5
    fsub.d fa0, fa1, fa5
    fsub.d ft0, fa1, fa0
    lui a1, %hi(.l151_3)
    fld ft1, %lo(.l151_3)(a1)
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
    lui a1, %hi(.l151_4)
    fld fa1, %lo(.l151_4)(a1)
    lui a1, %hi(.l151_5)
    fld fa0, %lo(.l151_5)(a1)
    lui a1, %hi(.l151_6)
    fld ft0, %lo(.l151_6)(a1)
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, ft0
    lui a1, %hi(.l151_7)
    fld fa0, %lo(.l151_7)(a1)
    lui a1, %hi(.l151_8)
    fld ft0, %lo(.l151_8)(a1)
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
    lui a1, %hi(.l151_9)
    fld fa0, %lo(.l151_9)(a1)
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
.l151_0:
    .quad 0x40471547652b82fe
.l151_1:
    .quad 0xbf962e42fee00000
.l151_2:
    .quad 0xbd9a39ef35600000
.l151_3:
    .quad 0xbb993c7673007e5f
.l151_4:
    .quad 0x3f2a01a01a01a01a
.l151_5:
    .quad 0x3f56c16c16c16c17
.l151_6:
    .quad 0x3f81111111111111
.l151_7:
    .quad 0x3fa5555555555555
.l151_8:
    .quad 0x3fc5555555555555
.l151_9:
    .quad 0x41a0000002000000
    .balign 4

__lasm_expm1.ilp32:
    lui a3, %hi(.l152_0)
    fld fa5, %lo(.l152_0)(a3)
    fmvp.d.x fa4, a1, a2
    fmul.d fa5, fa4, fa5
    fli.d fa3, 0.5
    fadd.d fa5, fa5, fa3
    fround.d fa2, fa5, rdn
    lui a1, %hi(.l152_1)
    fld fa1, %lo(.l152_1)(a1)
    lui a1, %hi(.l152_2)
    fld fa0, %lo(.l152_2)(a1)
    fcvt.w.d a1, fa5, rdn
    fmul.d fa5, fa2, fa1
    fadd.d fa5, fa4, fa5
    fmul.d fa4, fa2, fa0
    fadd.d fa1, fa4, fa5
    fsub.d fa0, fa1, fa5
    fsub.d ft0, fa1, fa0
    lui a2, %hi(.l152_3)
    fld ft1, %lo(.l152_3)(a2)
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
    lui a2, %hi(.l152_4)
    fld fa1, %lo(.l152_4)(a2)
    lui a2, %hi(.l152_5)
    fld fa0, %lo(.l152_5)(a2)
    lui a2, %hi(.l152_6)
    fld ft0, %lo(.l152_6)(a2)
    fmul.d fa1, fa4, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa4, fa1
    fadd.d fa1, fa1, ft0
    lui a2, %hi(.l152_7)
    fld fa0, %lo(.l152_7)(a2)
    lui a2, %hi(.l152_8)
    fld ft0, %lo(.l152_8)(a2)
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
    lui a2, %hi(.l152_9)
    fld fa0, %lo(.l152_9)(a2)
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
.l152_0:
    .quad 0x40471547652b82fe
.l152_1:
    .quad 0xbf962e42fee00000
.l152_2:
    .quad 0xbd9a39ef35600000
.l152_3:
    .quad 0xbb993c7673007e5f
.l152_4:
    .quad 0x3f2a01a01a01a01a
.l152_5:
    .quad 0x3f56c16c16c16c17
.l152_6:
    .quad 0x3f81111111111111
.l152_7:
    .quad 0x3fa5555555555555
.l152_8:
    .quad 0x3fc5555555555555
.l152_9:
    .quad 0x41a0000002000000
    .balign 4

expm1:
    fcvt.d.w fa5, zero
    flt.d a0, fa0, fa5
    flt.d a1, fa5, fa0
    or a0, a1, a0
    beqz a0, .l153_0
    lui a0, %hi(.l153_1)
    fld fa5, %lo(.l153_1)(a0)
    fabs.d fa4, fa0
    flt.d a0, fa4, fa5
    beqz a0, .l153_2
.l153_0:
    fmv.d fa5, fa0
.l153_3:
    fmv.d fa0, fa5
    ret
.l153_2:
    lui a0, %hi(.l153_4)
    fld fa5, %lo(.l153_4)(a0)
    flt.d a0, fa5, fa0
    beqz a0, .l153_5
    fcvt.d.w fa1, zero
    tail __lasm_exp
.l153_5:
    lui a0, %hi(.l153_6)
    fld fa5, %lo(.l153_6)(a0)
    flt.d a0, fa0, fa5
    fli.d fa5, -1.0
    bnez a0, .l153_3
    lui a0, %hi(.l153_7)
    fld fa5, %lo(.l153_7)(a0)
    flt.d a0, fa4, fa5
    beqz a0, .l153_8
    fmul.d fa5, fa0, fa0
    fli.d fa4, 0.5
    fmul.d fa4, fa5, fa4
    fadd.d fa3, fa4, fa0
    fsub.d fa2, fa0, fa3
    fadd.d fa4, fa4, fa2
    lui a0, %hi(.l153_9)
    fld fa2, %lo(.l153_9)(a0)
    lui a0, %hi(.l153_10)
    fld fa1, %lo(.l153_10)(a0)
    lui a0, %hi(.l153_11)
    fld ft0, %lo(.l153_11)(a0)
    fmul.d fa2, fa0, fa2
    fadd.d fa2, fa2, fa1
    fmul.d fa2, fa2, fa0
    fadd.d fa2, fa2, ft0
    lui a0, %hi(.l153_12)
    fld fa1, %lo(.l153_12)(a0)
    fmul.d fa2, fa2, fa0
    lui a0, %hi(.l153_13)
    fld ft0, %lo(.l153_13)(a0)
    fadd.d fa2, fa2, fa1
    fmul.d fa5, fa5, fa0
    fmul.d fa2, fa2, fa0
    fadd.d fa2, fa2, ft0
    fmul.d fa5, fa5, fa2
    fadd.d fa5, fa4, fa5
    fadd.d fa5, fa3, fa5
    j .l153_3
.l153_8:
    addi sp, sp, -16
    sw ra, 12(sp)
    call __lasm_expm1
    fmv.d fa5, fa0
    lw ra, 12(sp)
    addi sp, sp, 16
    j .l153_3
    .section .rodata
    .balign 8
.l153_1:
    .quad 0x3c90000000000000
.l153_4:
    .quad 0x4086280000000000
.l153_6:
    .quad 0xc044000000000000
.l153_7:
    .quad 0x3f761e4f765fd8ae
.l153_9:
    .quad 0x3f2a01a01a01a01a
.l153_10:
    .quad 0x3f56c16c16c16c17
.l153_11:
    .quad 0x3f81111111111111
.l153_12:
    .quad 0x3fa5555555555555
.l153_13:
    .quad 0x3fc5555555555555
    .balign 4

expm1.ilp32:
    fmvp.d.x fa5, a0, a1
    fcvt.d.w fa4, zero
    flt.d a0, fa5, fa4
    flt.d a1, fa4, fa5
    or a0, a1, a0
    beqz a0, .l154_0
    lui a0, %hi(.l154_1)
    fld fa3, %lo(.l154_1)(a0)
    fabs.d fa4, fa5
    flt.d a0, fa4, fa3
    beqz a0, .l154_2
.l154_0:
    fmv.d fa3, fa5
.l154_3:
    fmv.x.w a0, fa3
    fmvh.x.d a1, fa3
    ret
.l154_2:
    lui a0, %hi(.l154_4)
    fld fa3, %lo(.l154_4)(a0)
    flt.d a0, fa3, fa5
    beqz a0, .l154_5
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    li a2, 0
    li a3, 0
    tail __lasm_exp
.l154_5:
    lui a0, %hi(.l154_6)
    fld fa3, %lo(.l154_6)(a0)
    flt.d a0, fa5, fa3
    fli.d fa3, -1.0
    bnez a0, .l154_3
    lui a0, %hi(.l154_7)
    fld fa3, %lo(.l154_7)(a0)
    flt.d a0, fa4, fa3
    beqz a0, .l154_8
    fmul.d fa4, fa5, fa5
    fli.d fa3, 0.5
    fmul.d fa3, fa4, fa3
    fadd.d fa2, fa3, fa5
    fsub.d fa1, fa5, fa2
    fadd.d fa3, fa3, fa1
    lui a0, %hi(.l154_9)
    fld fa1, %lo(.l154_9)(a0)
    lui a0, %hi(.l154_10)
    fld fa0, %lo(.l154_10)(a0)
    lui a0, %hi(.l154_11)
    fld ft0, %lo(.l154_11)(a0)
    fmul.d fa1, fa5, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa1, fa5
    fadd.d fa1, fa1, ft0
    lui a0, %hi(.l154_12)
    fld fa0, %lo(.l154_12)(a0)
    fmul.d fa1, fa1, fa5
    lui a0, %hi(.l154_13)
    fld ft0, %lo(.l154_13)(a0)
    fadd.d fa1, fa1, fa0
    fmul.d fa4, fa4, fa5
    fmul.d fa5, fa1, fa5
    fadd.d fa5, fa5, ft0
    fmul.d fa5, fa4, fa5
    fadd.d fa5, fa3, fa5
    fadd.d fa3, fa2, fa5
    j .l154_3
.l154_8:
    addi sp, sp, -32
    sw ra, 28(sp)
    fmv.x.w a1, fa5
    fmvh.x.d a2, fa5
    addi a0, sp, 8
    call __lasm_expm1
    fld fa3, 8(sp)
    lw ra, 28(sp)
    addi sp, sp, 32
    j .l154_3
    .section .rodata
    .balign 8
.l154_1:
    .quad 0x3c90000000000000
.l154_4:
    .quad 0x4086280000000000
.l154_6:
    .quad 0xc044000000000000
.l154_7:
    .quad 0x3f761e4f765fd8ae
.l154_9:
    .quad 0x3f2a01a01a01a01a
.l154_10:
    .quad 0x3f56c16c16c16c17
.l154_11:
    .quad 0x3f81111111111111
.l154_12:
    .quad 0x3fa5555555555555
.l154_13:
    .quad 0x3fc5555555555555
    .balign 4

__lasm_log:
    fli.d fa5, min
    flt.d a0, fa0, fa5
    neg a1, a0
    andi a1, a1, -54
    beqz a0, .l155_0
    lui a0, %hi(.l155_1)
    fld fa5, %lo(.l155_1)(a0)
    fmul.d fa0, fa0, fa5
    fmul.d fa1, fa1, fa5
.l155_0:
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
    blt a4, a0, .l155_2
    li a4, 1023
    sub a4, a4, a0
    slli a4, a4, 20
    fmvp.d.x fa4, zero, a4
    fmul.d fa4, fa1, fa4
.l155_2:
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
    lui a2, %hi(.l155_3)
    fld fa3, %lo(.l155_3)(a2)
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
    lui a2, %hi(.l155_4)
    fld fa0, %lo(.l155_4)(a2)
    fmul.d fa1, fa1, fa1
    fadd.d fa3, fa1, fa3
    fmul.d fa1, fa5, fa2
    fmul.d fa0, fa5, fa0
    lui a2, %hi(.l155_5)
    fld ft0, %lo(.l155_5)(a2)
    fli.d ft1, 0.125
    fadd.d fa0, fa0, ft1
    fmul.d fa0, fa5, fa0
    fsub.d fa0, ft0, fa0
    lui a2, %hi(.l155_6)
    fld ft0, %lo(.l155_6)(a2)
    lui a2, %hi(.l155_7)
    fld ft1, %lo(.l155_7)(a2)
    fmul.d fa0, fa5, fa0
    fsub.d fa0, ft0, fa0
    fmul.d fa0, fa5, fa0
    fsub.d fa0, ft1, fa0
    fmul.d fa0, fa5, fa0
    lui a2, %hi(.l155_8)
    fld ft0, %lo(.l155_8)(a2)
    fli.d ft1, 0.25
    fsub.d fa0, ft1, fa0
    fmul.d fa0, fa5, fa0
    fsub.d fa0, ft0, fa0
    lui a2, %hi(.l155_9)
    fld ft0, %lo(.l155_9)(a2)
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
    lui a1, %hi(.l155_10)
    fld ft1, %lo(.l155_10)(a1)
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
.l155_1:
    .quad 0x4350000000000000
.l155_3:
    .quad 0x41a0000002000000
.l155_4:
    .quad 0xbfbc71c71c71c71c
.l155_5:
    .quad 0x3fc2492492492492
.l155_6:
    .quad 0x3fc5555555555555
.l155_7:
    .quad 0x3fc999999999999a
.l155_8:
    .quad 0x3fd5555555555555
.l155_9:
    .quad 0x3fe62e42fefa2000
.l155_10:
    .quad 0x3d69ef35793c7673
    .balign 4

__lasm_log.ilp32:
    fmvp.d.x fa5, a3, a4
    fmvp.d.x fa4, a1, a2
    fli.d fa3, min
    flt.d a1, fa4, fa3
    neg a2, a1
    andi a2, a2, -54
    beqz a1, .l156_0
    lui a1, %hi(.l156_1)
    fld fa3, %lo(.l156_1)(a1)
    fmul.d fa4, fa4, fa3
    fmul.d fa5, fa5, fa3
.l156_0:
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
    blt a5, a1, .l156_2
    li a5, 1023
    sub a5, a5, a1
    slli a5, a5, 20
    fmvp.d.x fa3, zero, a5
    fmul.d fa3, fa5, fa3
.l156_2:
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
    lui a3, %hi(.l156_3)
    fld fa3, %lo(.l156_3)(a3)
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
    lui a3, %hi(.l156_4)
    fld fa0, %lo(.l156_4)(a3)
    fmul.d fa1, fa1, fa1
    fadd.d fa3, fa1, fa3
    fmul.d fa1, fa5, fa2
    fmul.d fa0, fa5, fa0
    lui a3, %hi(.l156_5)
    fld ft0, %lo(.l156_5)(a3)
    fli.d ft1, 0.125
    fadd.d fa0, fa0, ft1
    fmul.d fa0, fa5, fa0
    fsub.d fa0, ft0, fa0
    lui a3, %hi(.l156_6)
    fld ft0, %lo(.l156_6)(a3)
    lui a3, %hi(.l156_7)
    fld ft1, %lo(.l156_7)(a3)
    fmul.d fa0, fa5, fa0
    fsub.d fa0, ft0, fa0
    fmul.d fa0, fa5, fa0
    fsub.d fa0, ft1, fa0
    fmul.d fa0, fa5, fa0
    lui a3, %hi(.l156_8)
    fld ft0, %lo(.l156_8)(a3)
    fli.d ft1, 0.25
    fsub.d fa0, ft1, fa0
    fmul.d fa0, fa5, fa0
    fsub.d fa0, ft0, fa0
    lui a3, %hi(.l156_9)
    fld ft0, %lo(.l156_9)(a3)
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
    lui a2, %hi(.l156_10)
    fld ft1, %lo(.l156_10)(a2)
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
.l156_1:
    .quad 0x4350000000000000
.l156_3:
    .quad 0x41a0000002000000
.l156_4:
    .quad 0xbfbc71c71c71c71c
.l156_5:
    .quad 0x3fc2492492492492
.l156_6:
    .quad 0x3fc5555555555555
.l156_7:
    .quad 0x3fc999999999999a
.l156_8:
    .quad 0x3fd5555555555555
.l156_9:
    .quad 0x3fe62e42fefa2000
.l156_10:
    .quad 0x3d69ef35793c7673
    .balign 4

log:
    fmv.d fa5, fa0
    fclass.d a0, fa0
    andi a0, a0, 96
    beqz a0, .l157_0
    addi sp, sp, -16
    sw ra, 12(sp)
    fcvt.d.w fa1, zero
    fmv.d fa0, fa5
    call __lasm_log
    lw ra, 12(sp)
    addi sp, sp, 16
    ret
.l157_0:
    fcvt.d.w fa4, zero
    feq.d a0, fa5, fa4
    flt.d a1, fa5, fa4
    fli.d fa0, nan
    bnez a1, .l157_1
    fmv.d fa0, fa5
.l157_1:
    bnez a0, .l157_2
    ret
.l157_2:
    fli.d fa5, inf
    fneg.d fa0, fa5
    ret

log.ilp32:
    fmvp.d.x fa4, a0, a1
    fclass.d a0, fa4
    andi a0, a0, 96
    beqz a0, .l158_0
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
    j .l158_1
.l158_0:
    fcvt.d.w fa5, zero
    feq.d a0, fa4, fa5
    flt.d a1, fa4, fa5
    fli.d fa5, nan
    bnez a1, .l158_2
    fmv.d fa5, fa4
.l158_2:
    beqz a0, .l158_1
    fli.d fa5, inf
    fneg.d fa5, fa5
.l158_1:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret

log2:
    fmv.d fa5, fa0
    fclass.d a0, fa0
    andi a0, a0, 96
    beqz a0, .l159_0
    addi sp, sp, -16
    sw ra, 12(sp)
    fcvt.d.w fa1, zero
    fmv.d fa0, fa5
    call __lasm_log
    lui a0, %hi(.l159_1)
    fld fa5, %lo(.l159_1)(a0)
    lui a0, %hi(.l159_2)
    fld fa4, %lo(.l159_2)(a0)
    fmul.d fa3, fa0, fa5
    fmul.d fa4, fa0, fa4
    fsub.d fa2, fa4, fa0
    fsub.d fa4, fa4, fa2
    lui a0, %hi(.l159_3)
    fld fa2, %lo(.l159_3)(a0)
    lui a0, %hi(.l159_4)
    fld ft0, %lo(.l159_4)(a0)
    fsub.d ft1, fa0, fa4
    fmul.d ft2, fa4, fa2
    fsub.d ft2, ft2, fa3
    fmul.d fa4, fa4, ft0
    fsub.d fa4, ft2, fa4
    fmul.d fa2, ft1, fa2
    lui a0, %hi(.l159_5)
    fld ft2, %lo(.l159_5)(a0)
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
.l159_0:
    fcvt.d.w fa4, zero
    feq.d a0, fa5, fa4
    flt.d a1, fa5, fa4
    fli.d fa0, nan
    bnez a1, .l159_6
    fmv.d fa0, fa5
.l159_6:
    bnez a0, .l159_7
    ret
.l159_7:
    fli.d fa5, inf
    fneg.d fa0, fa5
    ret
    .section .rodata
    .balign 8
.l159_1:
    .quad 0x3ff71547652b82fe
.l159_2:
    .quad 0x41a0000002000000
.l159_3:
    .quad 0x3ff7154768000000
.l159_4:
    .quad 0x3e46a3e810000000
.l159_5:
    .quad 0x3c7777d0ffda0d24
    .balign 4

log2.ilp32:
    fmvp.d.x fa4, a0, a1
    fclass.d a0, fa4
    andi a0, a0, 96
    beqz a0, .l160_0
    addi sp, sp, -32
    sw ra, 28(sp)
    fmv.x.w a1, fa4
    fmvh.x.d a2, fa4
    addi a0, sp, 8
    li a3, 0
    li a4, 0
    call __lasm_log
    fld fa5, 8(sp)
    lui a0, %hi(.l160_1)
    fld fa4, %lo(.l160_1)(a0)
    lui a0, %hi(.l160_2)
    fld fa3, %lo(.l160_2)(a0)
    fmul.d fa2, fa5, fa4
    fmul.d fa3, fa5, fa3
    fsub.d fa1, fa3, fa5
    fsub.d fa3, fa3, fa1
    lui a0, %hi(.l160_3)
    fld fa1, %lo(.l160_3)(a0)
    lui a0, %hi(.l160_4)
    fld fa0, %lo(.l160_4)(a0)
    fsub.d ft0, fa5, fa3
    fmul.d ft1, fa3, fa1
    fsub.d ft1, ft1, fa2
    fmul.d fa3, fa3, fa0
    fsub.d fa3, ft1, fa3
    fmul.d fa1, ft0, fa1
    fadd.d fa3, fa1, fa3
    lui a0, %hi(.l160_5)
    fld fa1, %lo(.l160_5)(a0)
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
    j .l160_6
.l160_0:
    fcvt.d.w fa5, zero
    feq.d a0, fa4, fa5
    flt.d a1, fa4, fa5
    fli.d fa5, nan
    bnez a1, .l160_7
    fmv.d fa5, fa4
.l160_7:
    beqz a0, .l160_6
    fli.d fa5, inf
    fneg.d fa5, fa5
.l160_6:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
    .section .rodata
    .balign 8
.l160_1:
    .quad 0x3ff71547652b82fe
.l160_2:
    .quad 0x41a0000002000000
.l160_3:
    .quad 0x3ff7154768000000
.l160_4:
    .quad 0x3e46a3e810000000
.l160_5:
    .quad 0x3c7777d0ffda0d24
    .balign 4

log10:
    fmv.d fa5, fa0
    fclass.d a0, fa0
    andi a0, a0, 96
    beqz a0, .l161_0
    addi sp, sp, -16
    sw ra, 12(sp)
    fcvt.d.w fa1, zero
    fmv.d fa0, fa5
    call __lasm_log
    lui a0, %hi(.l161_1)
    fld fa5, %lo(.l161_1)(a0)
    lui a0, %hi(.l161_2)
    fld fa4, %lo(.l161_2)(a0)
    fmul.d fa3, fa0, fa5
    fmul.d fa4, fa0, fa4
    fsub.d fa2, fa4, fa0
    fsub.d fa4, fa4, fa2
    lui a0, %hi(.l161_3)
    fld fa2, %lo(.l161_3)(a0)
    lui a0, %hi(.l161_4)
    fld ft0, %lo(.l161_4)(a0)
    fsub.d ft1, fa0, fa4
    fmul.d ft2, fa4, fa2
    fsub.d ft2, ft2, fa3
    fmul.d fa4, fa4, ft0
    fsub.d fa4, ft2, fa4
    fmul.d fa2, ft1, fa2
    lui a0, %hi(.l161_5)
    fld ft2, %lo(.l161_5)(a0)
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
.l161_0:
    fcvt.d.w fa4, zero
    feq.d a0, fa5, fa4
    flt.d a1, fa5, fa4
    fli.d fa0, nan
    bnez a1, .l161_6
    fmv.d fa0, fa5
.l161_6:
    bnez a0, .l161_7
    ret
.l161_7:
    fli.d fa5, inf
    fneg.d fa0, fa5
    ret
    .section .rodata
    .balign 8
.l161_1:
    .quad 0x3fdbcb7b1526e50e
.l161_2:
    .quad 0x41a0000002000000
.l161_3:
    .quad 0x3fdbcb7b18000000
.l161_4:
    .quad 0x3e26c8d790000000
.l161_5:
    .quad 0x3c695355baaafad3
    .balign 4

log10.ilp32:
    fmvp.d.x fa4, a0, a1
    fclass.d a0, fa4
    andi a0, a0, 96
    beqz a0, .l162_0
    addi sp, sp, -32
    sw ra, 28(sp)
    fmv.x.w a1, fa4
    fmvh.x.d a2, fa4
    addi a0, sp, 8
    li a3, 0
    li a4, 0
    call __lasm_log
    fld fa5, 8(sp)
    lui a0, %hi(.l162_1)
    fld fa4, %lo(.l162_1)(a0)
    lui a0, %hi(.l162_2)
    fld fa3, %lo(.l162_2)(a0)
    fmul.d fa2, fa5, fa4
    fmul.d fa3, fa5, fa3
    fsub.d fa1, fa3, fa5
    fsub.d fa3, fa3, fa1
    lui a0, %hi(.l162_3)
    fld fa1, %lo(.l162_3)(a0)
    lui a0, %hi(.l162_4)
    fld fa0, %lo(.l162_4)(a0)
    fsub.d ft0, fa5, fa3
    fmul.d ft1, fa3, fa1
    fsub.d ft1, ft1, fa2
    fmul.d fa3, fa3, fa0
    fsub.d fa3, ft1, fa3
    fmul.d fa1, ft0, fa1
    fadd.d fa3, fa1, fa3
    lui a0, %hi(.l162_5)
    fld fa1, %lo(.l162_5)(a0)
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
    j .l162_6
.l162_0:
    fcvt.d.w fa5, zero
    feq.d a0, fa4, fa5
    flt.d a1, fa4, fa5
    fli.d fa5, nan
    bnez a1, .l162_7
    fmv.d fa5, fa4
.l162_7:
    beqz a0, .l162_6
    fli.d fa5, inf
    fneg.d fa5, fa5
.l162_6:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
    .section .rodata
    .balign 8
.l162_1:
    .quad 0x3fdbcb7b1526e50e
.l162_2:
    .quad 0x41a0000002000000
.l162_3:
    .quad 0x3fdbcb7b18000000
.l162_4:
    .quad 0x3e26c8d790000000
.l162_5:
    .quad 0x3c695355baaafad3
    .balign 4

log1p:
    fli.d fa5, inf
    flt.d a0, fa0, fa5
    flt.d a1, fa5, fa0
    or a0, a1, a0
    beqz a0, .l163_0
    lui a0, %hi(.l163_1)
    fld fa5, %lo(.l163_1)(a0)
    fabs.d fa4, fa0
    flt.d a0, fa4, fa5
    bnez a0, .l163_0
    fli.d fa4, -1.0
    fle.d a0, fa0, fa4
    bnez a0, .l163_2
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
.l163_0:
    ret
.l163_2:
    feq.d a0, fa0, fa4
    bnez a0, .l163_3
    fli.d fa0, nan
    ret
.l163_3:
    fli.d fa5, inf
    fneg.d fa0, fa5
    ret
    .section .rodata
    .balign 8
.l163_1:
    .quad 0x3c90000000000000
    .balign 4

log1p.ilp32:
    fmvp.d.x fa5, a0, a1
    fli.d fa4, inf
    flt.d a0, fa5, fa4
    flt.d a1, fa4, fa5
    or a0, a1, a0
    beqz a0, .l164_0
    lui a0, %hi(.l164_1)
    fld fa4, %lo(.l164_1)(a0)
    fabs.d fa3, fa5
    flt.d a0, fa3, fa4
    bnez a0, .l164_0
    fli.d fa4, -1.0
    fle.d a0, fa5, fa4
    bnez a0, .l164_2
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
    j .l164_0
.l164_2:
    feq.d a0, fa5, fa4
    bnez a0, .l164_3
    fli.d fa5, nan
    j .l164_0
.l164_3:
    fli.d fa5, inf
    fneg.d fa5, fa5
.l164_0:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
    .section .rodata
    .balign 8
.l164_1:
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
    bnez a0, .l165_0
    fmv.d fs1, fa1
    fcvt.d.w fa5, zero
    feq.d a0, fa1, fa5
    bnez a0, .l165_0
    feq.d a0, fs1, fs1
    feq.d a1, fs0, fs0
    and a0, a1, a0
    beqz a0, .l165_1
    lui a0, %hi(.l165_2)
    fld fa5, %lo(.l165_2)(a0)
    li s0, 0
    fabs.d fs2, fs1
    fle.d a0, fa5, fs2
    fround.d fa4, fs1, rtz
    feq.d s1, fa4, fs1
    flt.d a1, fs2, fa5
    or s1, a0, s1
    beqz a1, .l165_3
    beqz s1, .l165_3
    fmv.d fa0, fs1
    call __fixdfdi
    andi s0, a0, 1
.l165_3:
    fli.d fa0, inf
    feq.d a0, fs2, fa0
    fabs.d fa5, fs0
    beqz a0, .l165_4
    fli.d fa3, 1.0
    feq.d a0, fa5, fa3
    fcvt.d.w fa4, zero
    bnez a0, .l165_5
    flt.d a0, fa3, fa5
    flt.d a1, fa4, fs1
    xori a1, a1, 1
    bne a0, a1, .l165_0
    fmv.d fa0, fa4
    j .l165_0
.l165_4:
    fcvt.d.w fa4, zero
    feq.d a0, fs0, fa4
    bnez a0, .l165_6
    fli.d fa4, inf
    feq.d a0, fa5, fa4
    bnez a0, .l165_6
    fcvt.d.w fa4, zero
    flt.d a0, fs0, fa4
    xori a1, s1, 1
    and a0, a0, a1
    fli.d fa0, nan
    bnez a0, .l165_0
    fli.d fa0, 1.0
    feq.d a0, fa5, fa0
    bnez a0, .l165_7
    lui a0, %hi(.l165_8)
    fld fa4, %lo(.l165_8)(a0)
    flt.d a0, fa4, fs2
    beqz a0, .l165_9
    fli.d fa4, 1.0
    flt.d a0, fa4, fa5
    fcvt.d.w fa5, zero
    flt.d a1, fa5, fs1
    xori a1, a1, 1
    fli.d fa0, inf
    bne a0, a1, .l165_7
    fmv.d fa0, fa5
    j .l165_7
.l165_5:
    fli.d fa0, 1.0
    j .l165_0
.l165_6:
    fcvt.d.w fa5, zero
    feq.d a0, fs0, fa5
    flt.d a1, fs1, fa5
    xori a1, a1, 1
    bne a0, a1, .l165_10
    fmv.d fa0, fa5
.l165_10:
    beqz s0, .l165_0
    fsgnj.d fa0, fa0, fs0
    j .l165_0
.l165_9:
    fcvt.d.w fs2, zero
    fmv.d fa0, fa5
    fmv.d fa1, fs2
    call __lasm_log
    lui a0, %hi(.l165_11)
    fld fa5, %lo(.l165_11)(a0)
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
.l165_7:
    fcvt.d.w fa5, zero
    flt.d a0, fs0, fa5
    and a0, a0, s0
    beqz a0, .l165_0
    fneg.d fa0, fa0
.l165_0:
    lw ra, 44(sp)
    lw s0, 40(sp)
    lw s1, 36(sp)
    fld fs0, 24(sp)
    fld fs1, 16(sp)
    fld fs2, 8(sp)
    addi sp, sp, 48
    ret
.l165_1:
    fadd.d fa0, fs0, fs1
    j .l165_0
    .section .rodata
    .balign 8
.l165_2:
    .quad 0x4340000000000000
.l165_8:
    .quad 0x4400000000000000
.l165_11:
    .quad 0x41a0000002000000
    .balign 4

pow.ilp32:
    fmvp.d.x fa3, a0, a1
    fli.d fa5, 1.0
    feq.d a0, fa3, fa5
    bnez a0, .l166_0
    fmvp.d.x fa1, a2, a3
    fcvt.d.w fa4, zero
    feq.d a0, fa1, fa4
    bnez a0, .l166_0
    feq.d a0, fa1, fa1
    feq.d a1, fa3, fa3
    and a0, a1, a0
    beqz a0, .l166_1
    addi sp, sp, -64
    sw ra, 60(sp)
    sw s0, 56(sp)
    sw s1, 52(sp)
    lui a0, %hi(.l166_2)
    fld fa5, %lo(.l166_2)(a0)
    li s0, 0
    fabs.d fa2, fa1
    fle.d a0, fa5, fa2
    fround.d fa4, fa1, rtz
    feq.d s1, fa4, fa1
    flt.d a1, fa2, fa5
    or s1, a0, s1
    beqz a1, .l166_3
    beqz s1, .l166_3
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
.l166_3:
    fli.d fa5, inf
    feq.d a0, fa2, fa5
    fabs.d fa4, fa3
    beqz a0, .l166_4
    fli.d fa2, 1.0
    feq.d a0, fa4, fa2
    fcvt.d.w fa3, zero
    bnez a0, .l166_5
    flt.d a0, fa2, fa4
    flt.d a1, fa3, fa1
    xori a1, a1, 1
    bne a0, a1, .l166_6
    fmv.d fa5, fa3
    j .l166_6
.l166_4:
    fcvt.d.w fa5, zero
    feq.d a0, fa3, fa5
    bnez a0, .l166_7
    fli.d fa5, inf
    feq.d a0, fa4, fa5
    bnez a0, .l166_7
    fcvt.d.w fa5, zero
    flt.d a0, fa3, fa5
    xori a1, s1, 1
    and a0, a0, a1
    fli.d fa5, nan
    bnez a0, .l166_6
    fli.d fa5, 1.0
    feq.d a0, fa4, fa5
    bnez a0, .l166_8
    lui a0, %hi(.l166_9)
    fld fa5, %lo(.l166_9)(a0)
    flt.d a0, fa5, fa2
    beqz a0, .l166_10
    fli.d fa5, 1.0
    flt.d a0, fa5, fa4
    fcvt.d.w fa4, zero
    flt.d a1, fa4, fa1
    xori a1, a1, 1
    fli.d fa5, inf
    bne a0, a1, .l166_8
    fmv.d fa5, fa4
    j .l166_8
.l166_5:
    fli.d fa5, 1.0
    j .l166_6
.l166_7:
    fcvt.d.w fa4, zero
    feq.d a0, fa3, fa4
    flt.d a1, fa1, fa4
    xori a1, a1, 1
    fli.d fa5, inf
    bne a0, a1, .l166_11
    fmv.d fa5, fa4
.l166_11:
    beqz s0, .l166_6
    fsgnj.d fa5, fa5, fa3
    j .l166_6
.l166_10:
    fmv.x.w a1, fa4
    fmvh.x.d a2, fa4
    addi a0, sp, 32
    li a3, 0
    li a4, 0
    fsd fa3, 24(sp)
    fsd fa1, 16(sp)
    call __lasm_log
    fld fa5, 32(sp)
    lui a0, %hi(.l166_12)
    fld fa4, %lo(.l166_12)(a0)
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
.l166_8:
    fcvt.d.w fa4, zero
    flt.d a0, fa3, fa4
    and a0, a0, s0
    beqz a0, .l166_6
    fneg.d fa5, fa5
.l166_6:
    lw ra, 60(sp)
    lw s0, 56(sp)
    lw s1, 52(sp)
    addi sp, sp, 64
.l166_0:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
.l166_1:
    fadd.d fa5, fa3, fa1
    j .l166_0
    .section .rodata
    .balign 8
.l166_2:
    .quad 0x4340000000000000
.l166_9:
    .quad 0x4400000000000000
.l166_12:
    .quad 0x41a0000002000000
    .balign 4

cbrt:
    addi sp, sp, -16
    sw ra, 12(sp)
    fsd fs0, 0(sp)
    fmv.d fs0, fa0
    fcvt.d.w fa5, zero
    feq.d a0, fa0, fa5
    bnez a0, .l167_0
    fabs.d fa0, fs0
    fli.d fa5, inf
    flt.d a0, fa0, fa5
    beqz a0, .l167_0
    fcvt.d.w fa1, zero
    call __lasm_log
    lui a0, %hi(.l167_1)
    fld fa5, %lo(.l167_1)(a0)
    lui a0, %hi(.l167_2)
    fld fa4, %lo(.l167_2)(a0)
    fmul.d fa3, fa0, fa5
    fmul.d fa4, fa0, fa4
    fsub.d fa2, fa4, fa0
    fsub.d fa4, fa4, fa2
    lui a0, %hi(.l167_3)
    fld fa2, %lo(.l167_3)(a0)
    lui a0, %hi(.l167_4)
    fld ft0, %lo(.l167_4)(a0)
    fsub.d ft1, fa0, fa4
    fmul.d ft2, fa4, fa2
    fsub.d ft2, ft2, fa3
    fmul.d fa4, fa4, ft0
    fsub.d fa4, ft2, fa4
    fmul.d fa2, ft1, fa2
    lui a0, %hi(.l167_5)
    fld ft2, %lo(.l167_5)(a0)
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
    j .l167_6
.l167_0:
    fmv.d fa0, fs0
.l167_6:
    lw ra, 12(sp)
    fld fs0, 0(sp)
    addi sp, sp, 16
    ret
    .section .rodata
    .balign 8
.l167_1:
    .quad 0x3fd5555555555555
.l167_2:
    .quad 0x41a0000002000000
.l167_3:
    .quad 0x3fd5555558000000
.l167_4:
    .quad 0x3e25555558000000
.l167_5:
    .quad 0x3c75555555555555
    .balign 4

cbrt.ilp32:
    fmvp.d.x fa3, a0, a1
    fcvt.d.w fa5, zero
    feq.d a0, fa3, fa5
    bnez a0, .l168_0
    fabs.d fa5, fa3
    fli.d fa4, inf
    flt.d a0, fa5, fa4
    beqz a0, .l168_0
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
    lui a0, %hi(.l168_1)
    fld fa4, %lo(.l168_1)(a0)
    lui a0, %hi(.l168_2)
    fld fa3, %lo(.l168_2)(a0)
    fmul.d fa2, fa5, fa4
    fmul.d fa3, fa5, fa3
    fsub.d fa1, fa3, fa5
    fsub.d fa3, fa3, fa1
    lui a0, %hi(.l168_3)
    fld fa1, %lo(.l168_3)(a0)
    lui a0, %hi(.l168_4)
    fld fa0, %lo(.l168_4)(a0)
    fsub.d ft0, fa5, fa3
    fmul.d ft1, fa3, fa1
    fsub.d ft1, ft1, fa2
    fmul.d fa3, fa3, fa0
    fsub.d fa3, ft1, fa3
    fmul.d fa1, ft0, fa1
    fadd.d fa3, fa1, fa3
    lui a0, %hi(.l168_5)
    fld fa1, %lo(.l168_5)(a0)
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
.l168_0:
    fmv.x.w a0, fa3
    fmvh.x.d a1, fa3
    ret
    .section .rodata
    .balign 8
.l168_1:
    .quad 0x3fd5555555555555
.l168_2:
    .quad 0x41a0000002000000
.l168_3:
    .quad 0x3fd5555558000000
.l168_4:
    .quad 0x3e25555558000000
.l168_5:
    .quad 0x3c75555555555555
    .balign 4

__lasm_half_exp:
    lui a0, %hi(.l169_0)
    fld fa5, %lo(.l169_0)(a0)
    fmul.d fa5, fa0, fa5
    fli.d fa4, 0.5
    fadd.d fa5, fa5, fa4
    fround.d fa3, fa5, rdn
    lui a0, %hi(.l169_1)
    fld fa2, %lo(.l169_1)(a0)
    lui a0, %hi(.l169_2)
    fld fa1, %lo(.l169_2)(a0)
    fcvt.w.d a0, fa5, rdn
    fmul.d fa5, fa3, fa2
    fadd.d fa5, fa0, fa5
    fmul.d fa2, fa3, fa1
    fadd.d fa1, fa2, fa5
    fsub.d fa0, fa1, fa5
    fsub.d ft0, fa1, fa0
    lui a1, %hi(.l169_3)
    fld ft1, %lo(.l169_3)(a1)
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
    lui a1, %hi(.l169_4)
    fld fa1, %lo(.l169_4)(a1)
    lui a1, %hi(.l169_5)
    fld fa0, %lo(.l169_5)(a1)
    lui a1, %hi(.l169_6)
    fld ft0, %lo(.l169_6)(a1)
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, ft0
    lui a1, %hi(.l169_7)
    fld fa0, %lo(.l169_7)(a1)
    lui a1, %hi(.l169_8)
    fld ft0, %lo(.l169_8)(a1)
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
    lui a1, %hi(.l169_9)
    fld fa0, %lo(.l169_9)(a1)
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
.l169_0:
    .quad 0x40471547652b82fe
.l169_1:
    .quad 0xbf962e42fee00000
.l169_2:
    .quad 0xbd9a39ef35600000
.l169_3:
    .quad 0xbb993c7673007e5f
.l169_4:
    .quad 0x3f2a01a01a01a01a
.l169_5:
    .quad 0x3f56c16c16c16c17
.l169_6:
    .quad 0x3f81111111111111
.l169_7:
    .quad 0x3fa5555555555555
.l169_8:
    .quad 0x3fc5555555555555
.l169_9:
    .quad 0x41a0000002000000
    .balign 4

__lasm_half_exp.ilp32:
    lui a2, %hi(.l170_0)
    fld fa5, %lo(.l170_0)(a2)
    fmvp.d.x fa4, a0, a1
    fmul.d fa5, fa4, fa5
    fli.d fa3, 0.5
    fadd.d fa5, fa5, fa3
    fround.d fa2, fa5, rdn
    lui a0, %hi(.l170_1)
    fld fa1, %lo(.l170_1)(a0)
    lui a0, %hi(.l170_2)
    fld fa0, %lo(.l170_2)(a0)
    fcvt.w.d a0, fa5, rdn
    fmul.d fa5, fa2, fa1
    fadd.d fa5, fa4, fa5
    fmul.d fa4, fa2, fa0
    fadd.d fa1, fa4, fa5
    fsub.d fa0, fa1, fa5
    fsub.d ft0, fa1, fa0
    lui a1, %hi(.l170_3)
    fld ft1, %lo(.l170_3)(a1)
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
    lui a1, %hi(.l170_4)
    fld fa1, %lo(.l170_4)(a1)
    lui a1, %hi(.l170_5)
    fld fa0, %lo(.l170_5)(a1)
    lui a1, %hi(.l170_6)
    fld ft0, %lo(.l170_6)(a1)
    fmul.d fa1, fa4, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa4, fa1
    fadd.d fa1, fa1, ft0
    lui a1, %hi(.l170_7)
    fld fa0, %lo(.l170_7)(a1)
    lui a1, %hi(.l170_8)
    fld ft0, %lo(.l170_8)(a1)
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
    lui a1, %hi(.l170_9)
    fld fa0, %lo(.l170_9)(a1)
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
.l170_0:
    .quad 0x40471547652b82fe
.l170_1:
    .quad 0xbf962e42fee00000
.l170_2:
    .quad 0xbd9a39ef35600000
.l170_3:
    .quad 0xbb993c7673007e5f
.l170_4:
    .quad 0x3f2a01a01a01a01a
.l170_5:
    .quad 0x3f56c16c16c16c17
.l170_6:
    .quad 0x3f81111111111111
.l170_7:
    .quad 0x3fa5555555555555
.l170_8:
    .quad 0x3fc5555555555555
.l170_9:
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
    beqz a0, .l171_0
    lui a0, %hi(.l171_1)
    fld fa5, %lo(.l171_1)(a0)
    flt.d a0, fa0, fa5
    bnez a0, .l171_0
    lui a0, %hi(.l171_2)
    fld fa5, %lo(.l171_2)(a0)
    flt.d a0, fa0, fa5
    beqz a0, .l171_3
    lui a0, %hi(.l171_4)
    fld fa5, %lo(.l171_4)(a0)
    lui a0, %hi(.l171_5)
    fld fa4, %lo(.l171_5)(a0)
    fmul.d fa3, fs0, fs0
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa4
    lui a0, %hi(.l171_6)
    fld fa4, %lo(.l171_6)(a0)
    fmul.d fa5, fa3, fa5
    lui a0, %hi(.l171_7)
    fld fa2, %lo(.l171_7)(a0)
    fadd.d fa5, fa5, fa4
    fmul.d fa4, fa3, fs0
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa2
    fmul.d fa5, fa4, fa5
    fadd.d fs0, fa5, fs0
.l171_0:
    fmv.d fa0, fs0
    j .l171_8
.l171_3:
    lui a0, %hi(.l171_9)
    fld fa5, %lo(.l171_9)(a0)
    flt.d a0, fa5, fa0
    beqz a0, .l171_10
    lui a0, %hi(.l171_11)
    fld fa5, %lo(.l171_11)(a0)
    flt.d a0, fa5, fa0
    fli.d fa5, inf
    bnez a0, .l171_12
    call __lasm_half_exp
    fmv.d fa5, fa0
    j .l171_12
.l171_10:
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
    lui a0, %hi(.l171_13)
    fld fa2, %lo(.l171_13)(a0)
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
.l171_12:
    fsgnj.d fa0, fa5, fs0
.l171_8:
    lw ra, 12(sp)
    fld fs0, 0(sp)
    addi sp, sp, 16
    ret
    .section .rodata
    .balign 8
.l171_1:
    .quad 0x3e30000000000000
.l171_2:
    .quad 0x3f947ae147ae147b
.l171_4:
    .quad 0x3ec71de3a556c734
.l171_5:
    .quad 0x3f2a01a01a01a01a
.l171_6:
    .quad 0x3f81111111111111
.l171_7:
    .quad 0x3fc5555555555555
.l171_9:
    .quad 0x4044000000000000
.l171_11:
    .quad 0x4086380000000000
.l171_13:
    .quad 0x41a0000002000000
    .balign 4

sinh.ilp32:
    addi sp, sp, -32
    sw ra, 28(sp)
    fmvp.d.x fa1, a0, a1
    fabs.d fa5, fa1
    fli.d fa4, inf
    flt.d a0, fa5, fa4
    beqz a0, .l172_0
    lui a0, %hi(.l172_1)
    fld fa4, %lo(.l172_1)(a0)
    flt.d a0, fa5, fa4
    bnez a0, .l172_0
    lui a0, %hi(.l172_2)
    fld fa4, %lo(.l172_2)(a0)
    flt.d a0, fa5, fa4
    beqz a0, .l172_3
    lui a0, %hi(.l172_4)
    fld fa5, %lo(.l172_4)(a0)
    lui a0, %hi(.l172_5)
    fld fa4, %lo(.l172_5)(a0)
    fmul.d fa3, fa1, fa1
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa4
    lui a0, %hi(.l172_6)
    fld fa4, %lo(.l172_6)(a0)
    fmul.d fa5, fa3, fa5
    lui a0, %hi(.l172_7)
    fld fa2, %lo(.l172_7)(a0)
    fadd.d fa5, fa5, fa4
    fmul.d fa4, fa3, fa1
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa2
    fmul.d fa5, fa4, fa5
    fadd.d fa1, fa5, fa1
.l172_0:
    fmv.x.w a0, fa1
    fmvh.x.d a1, fa1
    j .l172_8
.l172_3:
    lui a0, %hi(.l172_9)
    fld fa4, %lo(.l172_9)(a0)
    flt.d a0, fa4, fa5
    beqz a0, .l172_10
    lui a0, %hi(.l172_11)
    fld fa4, %lo(.l172_11)(a0)
    flt.d a0, fa4, fa5
    fli.d fa4, inf
    bnez a0, .l172_12
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    fsd fa1, 0(sp)
    call __lasm_half_exp
    fld fa1, 0(sp)
    fmvp.d.x fa4, a0, a1
.l172_12:
    fsgnj.d fa5, fa4, fa1
    j .l172_13
.l172_10:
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
    lui a0, %hi(.l172_14)
    fld fa0, %lo(.l172_14)(a0)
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
.l172_13:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
.l172_8:
    lw ra, 28(sp)
    addi sp, sp, 32
    ret
    .section .rodata
    .balign 8
.l172_1:
    .quad 0x3e30000000000000
.l172_2:
    .quad 0x3f947ae147ae147b
.l172_4:
    .quad 0x3ec71de3a556c734
.l172_5:
    .quad 0x3f2a01a01a01a01a
.l172_6:
    .quad 0x3f81111111111111
.l172_7:
    .quad 0x3fc5555555555555
.l172_9:
    .quad 0x4044000000000000
.l172_11:
    .quad 0x4086380000000000
.l172_14:
    .quad 0x41a0000002000000
    .balign 4

cosh:
    fabs.d fa0, fa0
    fli.d fa5, inf
    flt.d a0, fa0, fa5
    beqz a0, .l173_0
    lui a0, %hi(.l173_1)
    fld fa5, %lo(.l173_1)(a0)
    flt.d a0, fa5, fa0
    beqz a0, .l173_2
    lui a0, %hi(.l173_3)
    fld fa5, %lo(.l173_3)(a0)
    flt.d a0, fa5, fa0
    fli.d fa5, inf
    bnez a0, .l173_4
    tail __lasm_half_exp
.l173_0:
    fmv.d fa5, fa0
    j .l173_4
.l173_2:
    lui a0, %hi(.l173_5)
    fld fa5, %lo(.l173_5)(a0)
    fmul.d fa4, fa0, fa5
    fli.d fa5, 0.5
    fadd.d fa4, fa4, fa5
    fround.d fa3, fa4, rdn
    lui a0, %hi(.l173_6)
    fld fa2, %lo(.l173_6)(a0)
    lui a0, %hi(.l173_7)
    fld fa1, %lo(.l173_7)(a0)
    fcvt.w.d a0, fa4, rdn
    fmul.d fa4, fa3, fa2
    fadd.d fa4, fa0, fa4
    fmul.d fa2, fa3, fa1
    fadd.d fa1, fa2, fa4
    fsub.d fa0, fa1, fa4
    fsub.d ft0, fa0, fa1
    lui a1, %hi(.l173_8)
    fld ft1, %lo(.l173_8)(a1)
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
    lui a1, %hi(.l173_9)
    fld fa1, %lo(.l173_9)(a1)
    lui a1, %hi(.l173_10)
    fld fa0, %lo(.l173_10)(a1)
    lui a1, %hi(.l173_11)
    fld ft0, %lo(.l173_11)(a1)
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, ft0
    lui a1, %hi(.l173_12)
    fld fa0, %lo(.l173_12)(a1)
    lui a1, %hi(.l173_13)
    fld ft0, %lo(.l173_13)(a1)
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
    lui a1, %hi(.l173_14)
    fld ft0, %lo(.l173_14)(a1)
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
.l173_4:
    fmv.d fa0, fa5
    ret
    .section .rodata
    .balign 8
.l173_1:
    .quad 0x4044000000000000
.l173_3:
    .quad 0x4086380000000000
.l173_5:
    .quad 0x40471547652b82fe
.l173_6:
    .quad 0xbf962e42fee00000
.l173_7:
    .quad 0xbd9a39ef35600000
.l173_8:
    .quad 0xbb993c7673007e5f
.l173_9:
    .quad 0x3f2a01a01a01a01a
.l173_10:
    .quad 0x3f56c16c16c16c17
.l173_11:
    .quad 0x3f81111111111111
.l173_12:
    .quad 0x3fa5555555555555
.l173_13:
    .quad 0x3fc5555555555555
.l173_14:
    .quad 0x41a0000002000000
    .balign 4

cosh.ilp32:
    fmvp.d.x fa5, a0, a1
    fabs.d fa4, fa5
    fli.d fa5, inf
    flt.d a0, fa4, fa5
    beqz a0, .l174_0
    lui a0, %hi(.l174_1)
    fld fa5, %lo(.l174_1)(a0)
    flt.d a0, fa5, fa4
    beqz a0, .l174_2
    lui a0, %hi(.l174_3)
    fld fa5, %lo(.l174_3)(a0)
    flt.d a0, fa5, fa4
    fli.d fa5, inf
    bnez a0, .l174_4
    fmv.x.w a0, fa4
    fmvh.x.d a1, fa4
    tail __lasm_half_exp
.l174_0:
    fmv.d fa5, fa4
    j .l174_4
.l174_2:
    lui a0, %hi(.l174_5)
    fld fa5, %lo(.l174_5)(a0)
    fmul.d fa3, fa4, fa5
    fli.d fa5, 0.5
    fadd.d fa3, fa3, fa5
    fround.d fa2, fa3, rdn
    lui a0, %hi(.l174_6)
    fld fa1, %lo(.l174_6)(a0)
    lui a0, %hi(.l174_7)
    fld fa0, %lo(.l174_7)(a0)
    fcvt.w.d a0, fa3, rdn
    fmul.d fa3, fa2, fa1
    fadd.d fa4, fa4, fa3
    fmul.d fa3, fa2, fa0
    fadd.d fa1, fa3, fa4
    fsub.d fa0, fa1, fa4
    fsub.d ft0, fa0, fa1
    lui a1, %hi(.l174_8)
    fld ft1, %lo(.l174_8)(a1)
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
    lui a1, %hi(.l174_9)
    fld fa1, %lo(.l174_9)(a1)
    lui a1, %hi(.l174_10)
    fld fa0, %lo(.l174_10)(a1)
    lui a1, %hi(.l174_11)
    fld ft0, %lo(.l174_11)(a1)
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa3, fa1
    fadd.d fa1, fa1, ft0
    lui a1, %hi(.l174_12)
    fld fa0, %lo(.l174_12)(a1)
    lui a1, %hi(.l174_13)
    fld ft0, %lo(.l174_13)(a1)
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
    lui a1, %hi(.l174_14)
    fld ft0, %lo(.l174_14)(a1)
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
.l174_4:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
    .section .rodata
    .balign 8
.l174_1:
    .quad 0x4044000000000000
.l174_3:
    .quad 0x4086380000000000
.l174_5:
    .quad 0x40471547652b82fe
.l174_6:
    .quad 0xbf962e42fee00000
.l174_7:
    .quad 0xbd9a39ef35600000
.l174_8:
    .quad 0xbb993c7673007e5f
.l174_9:
    .quad 0x3f2a01a01a01a01a
.l174_10:
    .quad 0x3f56c16c16c16c17
.l174_11:
    .quad 0x3f81111111111111
.l174_12:
    .quad 0x3fa5555555555555
.l174_13:
    .quad 0x3fc5555555555555
.l174_14:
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
    beqz a0, .l175_0
    lui a0, %hi(.l175_1)
    fld fa4, %lo(.l175_1)(a0)
    flt.d a0, fa5, fa4
    beqz a0, .l175_2
.l175_3:
    fmv.d fa0, fs0
    j .l175_4
.l175_0:
    feq.d a0, fs0, fs0
    bnez a0, .l175_5
    j .l175_3
.l175_2:
    lui a0, %hi(.l175_6)
    fld fa4, %lo(.l175_6)(a0)
    flt.d a0, fa4, fa5
    beqz a0, .l175_7
.l175_5:
    fli.d fa5, 1.0
.l175_8:
    fsgnj.d fa0, fa5, fs0
.l175_4:
    lw ra, 12(sp)
    fld fs0, 0(sp)
    addi sp, sp, 16
    ret
.l175_7:
    lui a0, %hi(.l175_9)
    fld fa4, %lo(.l175_9)(a0)
    flt.d a0, fa5, fa4
    beqz a0, .l175_10
    lui a0, %hi(.l175_11)
    fld fa5, %lo(.l175_11)(a0)
    lui a0, %hi(.l175_12)
    fld fa4, %lo(.l175_12)(a0)
    fmul.d fa3, fs0, fs0
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa4
    lui a0, %hi(.l175_13)
    fld fa4, %lo(.l175_13)(a0)
    fmul.d fa5, fa3, fa5
    lui a0, %hi(.l175_14)
    fld fa2, %lo(.l175_14)(a0)
    fsub.d fa5, fa4, fa5
    fmul.d fa4, fa3, fs0
    fmul.d fa5, fa3, fa5
    fsub.d fa5, fa2, fa5
    fmul.d fa5, fa4, fa5
    fsub.d fs0, fs0, fa5
    j .l175_3
.l175_10:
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
    lui a0, %hi(.l175_15)
    fld fa2, %lo(.l175_15)(a0)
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
    j .l175_8
    .section .rodata
    .balign 8
.l175_1:
    .quad 0x3e30000000000000
.l175_6:
    .quad 0x4036000000000000
.l175_9:
    .quad 0x3f847ae147ae147b
.l175_11:
    .quad 0xbf9664f4882c10fa
.l175_12:
    .quad 0x3faba1ba1ba1ba1c
.l175_13:
    .quad 0x3fc1111111111111
.l175_14:
    .quad 0x3fd5555555555555
.l175_15:
    .quad 0x41a0000002000000
    .balign 4

tanh.ilp32:
    fmvp.d.x fa1, a0, a1
    fabs.d fa5, fa1
    fli.d fa4, inf
    flt.d a0, fa5, fa4
    beqz a0, .l176_0
    lui a0, %hi(.l176_1)
    fld fa4, %lo(.l176_1)(a0)
    flt.d a0, fa5, fa4
    beqz a0, .l176_2
.l176_3:
    fmv.x.w a0, fa1
    fmvh.x.d a1, fa1
    ret
.l176_0:
    feq.d a0, fa1, fa1
    bnez a0, .l176_4
    j .l176_3
.l176_2:
    lui a0, %hi(.l176_5)
    fld fa4, %lo(.l176_5)(a0)
    flt.d a0, fa4, fa5
    beqz a0, .l176_6
.l176_4:
    fli.d fa5, 1.0
    fsgnj.d fa5, fa5, fa1
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
.l176_6:
    lui a0, %hi(.l176_7)
    fld fa4, %lo(.l176_7)(a0)
    flt.d a0, fa5, fa4
    beqz a0, .l176_8
    lui a0, %hi(.l176_9)
    fld fa5, %lo(.l176_9)(a0)
    lui a0, %hi(.l176_10)
    fld fa4, %lo(.l176_10)(a0)
    fmul.d fa3, fa1, fa1
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa4
    lui a0, %hi(.l176_11)
    fld fa4, %lo(.l176_11)(a0)
    fmul.d fa5, fa3, fa5
    lui a0, %hi(.l176_12)
    fld fa2, %lo(.l176_12)(a0)
    fsub.d fa5, fa4, fa5
    fmul.d fa4, fa3, fa1
    fmul.d fa5, fa3, fa5
    fsub.d fa5, fa2, fa5
    fmul.d fa5, fa4, fa5
    fsub.d fa1, fa1, fa5
    j .l176_3
.l176_8:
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
    lui a0, %hi(.l176_13)
    fld fa0, %lo(.l176_13)(a0)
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
.l176_1:
    .quad 0x3e30000000000000
.l176_5:
    .quad 0x4036000000000000
.l176_7:
    .quad 0x3f847ae147ae147b
.l176_9:
    .quad 0xbf9664f4882c10fa
.l176_10:
    .quad 0x3faba1ba1ba1ba1c
.l176_11:
    .quad 0x3fc1111111111111
.l176_12:
    .quad 0x3fd5555555555555
.l176_13:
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
    beqz a0, .l177_0
    lui a0, %hi(.l177_1)
    fld fa5, %lo(.l177_1)(a0)
    flt.d a0, fa0, fa5
    bnez a0, .l177_0
    lui a0, %hi(.l177_2)
    fld fa5, %lo(.l177_2)(a0)
    flt.d a0, fa5, fa0
    beqz a0, .l177_3
    fcvt.d.w fa1, zero
    call __lasm_log
    lui a0, %hi(.l177_4)
    fld fa5, %lo(.l177_4)(a0)
    fadd.d fa4, fa0, fa5
    fsub.d fa3, fa4, fa0
    fsub.d fa2, fa4, fa3
    lui a0, %hi(.l177_5)
    fld ft0, %lo(.l177_5)(a0)
    fsub.d fa2, fa0, fa2
    fsub.d fa5, fa5, fa3
    fadd.d fa5, fa5, fa2
    fadd.d fa3, fa1, ft0
    fadd.d fa5, fa3, fa5
    fadd.d fa5, fa4, fa5
    fsgnj.d fa0, fa5, fs0
    j .l177_6
.l177_3:
    lui a0, %hi(.l177_7)
    fld fa5, %lo(.l177_7)(a0)
    flt.d a0, fa0, fa5
    fmul.d fa5, fs0, fs0
    beqz a0, .l177_8
    lui a0, %hi(.l177_9)
    fld fa4, %lo(.l177_9)(a0)
    lui a0, %hi(.l177_10)
    fld fa3, %lo(.l177_10)(a0)
    fmul.d fa4, fa5, fa4
    fadd.d fa4, fa4, fa3
    lui a0, %hi(.l177_11)
    fld fa3, %lo(.l177_11)(a0)
    fmul.d fa4, fa5, fa4
    lui a0, %hi(.l177_12)
    fld fa2, %lo(.l177_12)(a0)
    fsub.d fa4, fa3, fa4
    fmul.d fa3, fa5, fs0
    fmul.d fa5, fa5, fa4
    fsub.d fa5, fa2, fa5
    fmul.d fa5, fa3, fa5
    fsub.d fs0, fs0, fa5
.l177_0:
    fmv.d fa0, fs0
.l177_6:
    lw ra, 12(sp)
    fld fs0, 0(sp)
    addi sp, sp, 16
    ret
.l177_8:
    lui a0, %hi(.l177_13)
    fld fa3, %lo(.l177_13)(a0)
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
    bnez a0, .l177_14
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
.l177_14:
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
    j .l177_6
    .section .rodata
    .balign 8
.l177_1:
    .quad 0x3e30000000000000
.l177_2:
    .quad 0x41b0000000000000
.l177_4:
    .quad 0x3fe62e42fefa39ef
.l177_5:
    .quad 0x3c7abc9e3b39803f
.l177_7:
    .quad 0x3f847ae147ae147b
.l177_9:
    .quad 0xbf9f1c71c71c71c7
.l177_10:
    .quad 0x3fa6db6db6db6db7
.l177_11:
    .quad 0x3fb3333333333333
.l177_12:
    .quad 0x3fc5555555555555
.l177_13:
    .quad 0x41a0000002000000
    .balign 4

asinh.ilp32:
    addi sp, sp, -48
    sw ra, 44(sp)
    fmvp.d.x fa1, a0, a1
    fabs.d fa5, fa1
    fli.d fa4, inf
    flt.d a0, fa5, fa4
    beqz a0, .l178_0
    lui a0, %hi(.l178_1)
    fld fa4, %lo(.l178_1)(a0)
    flt.d a0, fa5, fa4
    bnez a0, .l178_0
    lui a0, %hi(.l178_2)
    fld fa4, %lo(.l178_2)(a0)
    flt.d a0, fa4, fa5
    beqz a0, .l178_3
    fmv.x.w a1, fa5
    fmvh.x.d a2, fa5
    addi a0, sp, 24
    li a3, 0
    li a4, 0
    fsd fa1, 0(sp)
    call __lasm_log
    fld fa5, 24(sp)
    lui a0, %hi(.l178_4)
    fld fa4, %lo(.l178_4)(a0)
    fadd.d fa3, fa5, fa4
    fsub.d fa2, fa3, fa5
    fsub.d fa1, fa3, fa2
    fld fa0, 32(sp)
    lui a0, %hi(.l178_5)
    fld ft0, %lo(.l178_5)(a0)
    fsub.d fa5, fa5, fa1
    fsub.d fa4, fa4, fa2
    fadd.d fa5, fa4, fa5
    fadd.d fa4, fa0, ft0
    fadd.d fa5, fa4, fa5
    fadd.d fa5, fa3, fa5
    j .l178_6
.l178_3:
    lui a0, %hi(.l178_7)
    fld fa4, %lo(.l178_7)(a0)
    flt.d a0, fa5, fa4
    fmul.d fa4, fa1, fa1
    beqz a0, .l178_8
    lui a0, %hi(.l178_9)
    fld fa5, %lo(.l178_9)(a0)
    lui a0, %hi(.l178_10)
    fld fa3, %lo(.l178_10)(a0)
    fmul.d fa5, fa4, fa5
    fadd.d fa5, fa5, fa3
    lui a0, %hi(.l178_11)
    fld fa3, %lo(.l178_11)(a0)
    fmul.d fa5, fa4, fa5
    lui a0, %hi(.l178_12)
    fld fa2, %lo(.l178_12)(a0)
    fsub.d fa5, fa3, fa5
    fmul.d fa3, fa4, fa1
    fmul.d fa5, fa4, fa5
    fsub.d fa5, fa2, fa5
    fmul.d fa5, fa3, fa5
    fsub.d fa1, fa1, fa5
.l178_0:
    fmv.x.w a0, fa1
    fmvh.x.d a1, fa1
    j .l178_13
.l178_8:
    fsd fa1, 0(sp)
    lui a0, %hi(.l178_14)
    fld fa2, %lo(.l178_14)(a0)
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
    bnez a0, .l178_15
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
.l178_15:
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
.l178_6:
    fld fa4, 0(sp)
    fsgnj.d fa5, fa5, fa4
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
.l178_13:
    lw ra, 44(sp)
    addi sp, sp, 48
    ret
    .section .rodata
    .balign 8
.l178_1:
    .quad 0x3e30000000000000
.l178_2:
    .quad 0x41b0000000000000
.l178_4:
    .quad 0x3fe62e42fefa39ef
.l178_5:
    .quad 0x3c7abc9e3b39803f
.l178_7:
    .quad 0x3f847ae147ae147b
.l178_9:
    .quad 0xbf9f1c71c71c71c7
.l178_10:
    .quad 0x3fa6db6db6db6db7
.l178_11:
    .quad 0x3fb3333333333333
.l178_12:
    .quad 0x3fc5555555555555
.l178_14:
    .quad 0x41a0000002000000
    .balign 4

acosh:
    fli.d fa5, 1.0
    fle.d a0, fa5, fa0
    bnez a0, .l179_0
    feq.d a0, fa0, fa0
    beqz a0, .l179_1
    fli.d fa0, nan
.l179_1:
    fmv.d fa5, fa0
    j .l179_2
.l179_0:
    fli.d fa5, inf
    feq.d a0, fa0, fa5
    bnez a0, .l179_2
    addi sp, sp, -16
    sw ra, 12(sp)
    lui a0, %hi(.l179_3)
    fld fa5, %lo(.l179_3)(a0)
    flt.d a0, fa5, fa0
    beqz a0, .l179_4
    fcvt.d.w fa1, zero
    call __lasm_log
    lui a0, %hi(.l179_5)
    fld fa5, %lo(.l179_5)(a0)
    fadd.d fa4, fa0, fa5
    fsub.d fa3, fa4, fa0
    fsub.d fa2, fa4, fa3
    lui a0, %hi(.l179_6)
    fld ft0, %lo(.l179_6)(a0)
    fsub.d fa2, fa0, fa2
    fsub.d fa5, fa5, fa3
    fadd.d fa5, fa5, fa2
    fadd.d fa3, fa1, ft0
    fadd.d fa5, fa3, fa5
    fadd.d fa5, fa4, fa5
    j .l179_7
.l179_4:
    lui a0, %hi(.l179_8)
    fld fa1, %lo(.l179_8)(a0)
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
    bnez a0, .l179_9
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
.l179_9:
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
.l179_7:
    lw ra, 12(sp)
    addi sp, sp, 16
.l179_2:
    fmv.d fa0, fa5
    ret
    .section .rodata
    .balign 8
.l179_3:
    .quad 0x41b0000000000000
.l179_5:
    .quad 0x3fe62e42fefa39ef
.l179_6:
    .quad 0x3c7abc9e3b39803f
.l179_8:
    .quad 0x41a0000002000000
    .balign 4

acosh.ilp32:
    fmvp.d.x fa4, a0, a1
    fli.d fa5, 1.0
    fle.d a0, fa5, fa4
    bnez a0, .l180_0
    feq.d a0, fa4, fa4
    beqz a0, .l180_1
    fli.d fa4, nan
.l180_1:
    fmv.d fa5, fa4
    j .l180_2
.l180_0:
    fli.d fa5, inf
    feq.d a0, fa4, fa5
    bnez a0, .l180_2
    addi sp, sp, -48
    sw ra, 44(sp)
    lui a0, %hi(.l180_3)
    fld fa5, %lo(.l180_3)(a0)
    flt.d a0, fa5, fa4
    beqz a0, .l180_4
    fmv.x.w a1, fa4
    fmvh.x.d a2, fa4
    addi a0, sp, 24
    li a3, 0
    li a4, 0
    call __lasm_log
    fld fa5, 24(sp)
    lui a0, %hi(.l180_5)
    fld fa4, %lo(.l180_5)(a0)
    fadd.d fa3, fa5, fa4
    fsub.d fa2, fa3, fa5
    fsub.d fa1, fa3, fa2
    fld fa0, 32(sp)
    lui a0, %hi(.l180_6)
    fld ft0, %lo(.l180_6)(a0)
    fsub.d fa5, fa5, fa1
    fsub.d fa4, fa4, fa2
    fadd.d fa5, fa4, fa5
    fadd.d fa4, fa0, ft0
    fadd.d fa5, fa4, fa5
    fadd.d fa5, fa3, fa5
    j .l180_7
.l180_4:
    lui a0, %hi(.l180_8)
    fld fa1, %lo(.l180_8)(a0)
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
    bnez a0, .l180_9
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
.l180_9:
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
.l180_7:
    lw ra, 44(sp)
    addi sp, sp, 48
.l180_2:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
    .section .rodata
    .balign 8
.l180_3:
    .quad 0x41b0000000000000
.l180_5:
    .quad 0x3fe62e42fefa39ef
.l180_6:
    .quad 0x3c7abc9e3b39803f
.l180_8:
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
    beqz a0, .l181_0
    lui a0, %hi(.l181_1)
    fld fa4, %lo(.l181_1)(a0)
    flt.d a0, fa5, fa4
    bnez a0, .l181_2
    lui a0, %hi(.l181_3)
    fld fa4, %lo(.l181_3)(a0)
    flt.d a0, fa5, fa4
    beqz a0, .l181_4
    lui a0, %hi(.l181_5)
    fld fa5, %lo(.l181_5)(a0)
    lui a0, %hi(.l181_6)
    fld fa4, %lo(.l181_6)(a0)
    fmul.d fa3, fs0, fs0
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa4
    lui a0, %hi(.l181_7)
    fld fa4, %lo(.l181_7)(a0)
    fmul.d fa5, fa3, fa5
    lui a0, %hi(.l181_8)
    fld fa2, %lo(.l181_8)(a0)
    fadd.d fa5, fa5, fa4
    fmul.d fa4, fa3, fs0
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa2
    fmul.d fa5, fa4, fa5
    fadd.d fs0, fa5, fs0
    j .l181_2
.l181_0:
    feq.d a0, fa5, fa4
    beqz a0, .l181_9
    fli.d fa5, inf
    j .l181_10
.l181_9:
    feq.d a0, fs0, fs0
    beqz a0, .l181_2
    fli.d fs0, nan
.l181_2:
    fmv.d fa0, fs0
    j .l181_11
.l181_4:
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
    lui a0, %hi(.l181_12)
    fld fa0, %lo(.l181_12)(a0)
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
.l181_10:
    fsgnj.d fa0, fa5, fs0
.l181_11:
    lw ra, 12(sp)
    fld fs0, 0(sp)
    addi sp, sp, 16
    ret
    .section .rodata
    .balign 8
.l181_1:
    .quad 0x3e30000000000000
.l181_3:
    .quad 0x3f847ae147ae147b
.l181_5:
    .quad 0x3fbc71c71c71c71c
.l181_6:
    .quad 0x3fc2492492492492
.l181_7:
    .quad 0x3fc999999999999a
.l181_8:
    .quad 0x3fd5555555555555
.l181_12:
    .quad 0x41a0000002000000
    .balign 4

atanh.ilp32:
    fmvp.d.x fa1, a0, a1
    fabs.d fa5, fa1
    fli.d fa4, 1.0
    flt.d a0, fa5, fa4
    beqz a0, .l182_0
    lui a0, %hi(.l182_1)
    fld fa4, %lo(.l182_1)(a0)
    flt.d a0, fa5, fa4
    bnez a0, .l182_2
    lui a0, %hi(.l182_3)
    fld fa4, %lo(.l182_3)(a0)
    flt.d a0, fa5, fa4
    beqz a0, .l182_4
    lui a0, %hi(.l182_5)
    fld fa5, %lo(.l182_5)(a0)
    lui a0, %hi(.l182_6)
    fld fa4, %lo(.l182_6)(a0)
    fmul.d fa3, fa1, fa1
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa4
    lui a0, %hi(.l182_7)
    fld fa4, %lo(.l182_7)(a0)
    fmul.d fa5, fa3, fa5
    lui a0, %hi(.l182_8)
    fld fa2, %lo(.l182_8)(a0)
    fadd.d fa5, fa5, fa4
    fmul.d fa4, fa3, fa1
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa2
    fmul.d fa5, fa4, fa5
    fadd.d fa1, fa5, fa1
    j .l182_2
.l182_0:
    feq.d a0, fa5, fa4
    beqz a0, .l182_9
    fli.d fa5, inf
    fsgnj.d fa5, fa5, fa1
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
.l182_9:
    feq.d a0, fa1, fa1
    beqz a0, .l182_2
    fli.d fa1, nan
.l182_2:
    fmv.x.w a0, fa1
    fmvh.x.d a1, fa1
    ret
.l182_4:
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
    lui a0, %hi(.l182_10)
    fld fa0, %lo(.l182_10)(a0)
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
.l182_1:
    .quad 0x3e30000000000000
.l182_3:
    .quad 0x3f847ae147ae147b
.l182_5:
    .quad 0x3fbc71c71c71c71c
.l182_6:
    .quad 0x3fc2492492492492
.l182_7:
    .quad 0x3fc999999999999a
.l182_8:
    .quad 0x3fd5555555555555
.l182_10:
    .quad 0x41a0000002000000
    .balign 4

__lasm_quarters:
    lui a1, %hi(.l183_0)
    fld fa4, %lo(.l183_0)(a1)
    fabs.d fa5, fa0
    fle.d a1, fa5, fa4
    bnez a1, .l183_1
    lui a1, %hi(.l183_2)
    fld fa4, %lo(.l183_2)(a1)
    flt.d a1, fa5, fa4
    beqz a1, .l183_3
    lui a1, %hi(.l183_4)
    fld fa5, %lo(.l183_4)(a1)
    fmul.d fa5, fa0, fa5
    fli.d fa4, 0.5
    fadd.d fa5, fa5, fa4
    lui a1, %hi(.l183_5)
    fld fa4, %lo(.l183_5)(a1)
    lui a1, %hi(.l183_6)
    fld fa3, %lo(.l183_6)(a1)
    fround.d fa2, fa5, rdn
    fmul.d fa4, fa2, fa4
    fadd.d fa4, fa0, fa4
    fmul.d fa3, fa2, fa3
    fadd.d fa1, fa3, fa4
    fsub.d fa0, fa1, fa4
    fsub.d ft0, fa1, fa0
    fsub.d fa4, fa4, ft0
    lui a1, %hi(.l183_7)
    fld ft0, %lo(.l183_7)(a1)
    lui a1, %hi(.l183_8)
    fld ft1, %lo(.l183_8)(a1)
    fsub.d fa3, fa3, fa0
    fadd.d fa4, fa3, fa4
    fmul.d fa3, fa2, ft0
    fmul.d fa0, fa2, ft1
    fsub.d ft0, fa0, fa2
    fsub.d fa0, fa0, ft0
    lui a1, %hi(.l183_9)
    fld ft0, %lo(.l183_9)(a1)
    lui a1, %hi(.l183_10)
    fld ft1, %lo(.l183_10)(a1)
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
    j .l183_11
.l183_1:
    li a1, 0
    fsd fa0, 0(a0)
    fcvt.d.w fa5, zero
    fsd fa5, 8(a0)
    j .l183_12
.l183_3:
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
.l183_13:
    bltu t0, t1, .l183_14
    lw t2, 0(a5)
    j .l183_15
.l183_14:
    li t2, 0
.l183_15:
    sw t2, 0(a6)
    addi a6, a6, 4
    addi t1, t1, 1
    addi a5, a5, 4
    bne a6, a7, .l183_13
    li a5, 0
    li t1, 0
    addi a6, sp, 64
    addi a7, sp, 92
    addi t0, sp, 36
.l183_16:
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
    bne a6, t0, .l183_16
    li a4, 0
    li t0, 0
    lui a6, 256
    or a3, a3, a6
    sw a5, 36(sp)
    addi a5, sp, 60
    addi a6, sp, 92
    addi a7, sp, 32
.l183_17:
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
    bne a5, a7, .l183_17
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
.l183_18:
    blt a6, a1, .l183_19
    lw a7, -4(a4)
    li t0, 0
    bne a1, a6, .l183_20
    mv t1, t0
    j .l183_21
.l183_19:
    li t0, 0
    li a7, 0
    li t1, 0
    j .l183_21
.l183_20:
    lw t1, 0(a4)
.l183_21:
    addi t2, a3, -32
    or t0, t0, t1
    bltz t2, .l183_22
    sll a7, t0, a3
    j .l183_23
.l183_22:
    sll a7, a7, a3
    srli t0, t0, 1
    not t1, a3
    srl t0, t0, t1
    or a7, a7, t0
.l183_23:
    sw a7, 0(a5)
    addi a5, a5, 4
    addi a1, a1, 1
    addi a4, a4, 4
    bne a5, a2, .l183_18
    lw a3, 16(sp)
    lw a1, 12(sp)
    bltz a3, .l183_24
    mv a2, a3
    j .l183_25
.l183_24:
    addi a4, sp, 16
.l183_26:
    lw a5, 0(a4)
    not a5, a5
    sw a5, 0(a4)
    addi a4, a4, 4
    bne a4, a2, .l183_26
    lw a2, 16(sp)
    addi a1, a1, 1
.l183_25:
    fcvt.d.wu fa5, a2
    lui a2, %hi(.l183_27)
    fld fa4, %lo(.l183_27)(a2)
    lui a2, %hi(.l183_28)
    fld fa3, %lo(.l183_28)(a2)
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
    lui a3, %hi(.l183_29)
    fld ft0, %lo(.l183_29)(a3)
    lui a3, %hi(.l183_30)
    fld ft1, %lo(.l183_30)(a3)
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
    lui a3, %hi(.l183_31)
    fld fa3, %lo(.l183_31)(a3)
    lui a3, %hi(.l183_8)
    fld fa1, %lo(.l183_8)(a3)
    fsub.d fa2, fa2, fa4
    fadd.d fa5, fa5, fa2
    fmul.d fa2, fa4, fa3
    fmul.d fa1, fa4, fa1
    fsub.d ft0, fa1, fa4
    fsub.d fa1, fa1, ft0
    lui a3, %hi(.l183_32)
    fld ft0, %lo(.l183_32)(a3)
    lui a3, %hi(.l183_33)
    fld ft1, %lo(.l183_33)(a3)
    fsub.d ft2, fa4, fa1
    fmul.d ft3, fa1, ft0
    fsub.d ft3, ft3, fa2
    fmul.d fa1, fa1, ft1
    fsub.d fa1, ft3, fa1
    fmul.d ft0, ft2, ft0
    lui a3, %hi(.l183_34)
    fld ft3, %lo(.l183_34)(a3)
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
    bne a3, a2, .l183_35
    fneg.d fa5, fa5
    fneg.d fa4, fa4
.l183_35:
    fsd fa5, 0(a0)
    fsd fa4, 8(a0)
    beqz a3, .l183_11
    neg a1, a1
.l183_11:
    andi a1, a1, 3
.l183_12:
    mv a0, a1
    ret
    .section .rodata
    .balign 8
.l183_0:
    .quad 0x3fe921fb54442d18
.l183_2:
    .quad 0x4130000000000000
.l183_4:
    .quad 0x3fe45f306dc9c883
.l183_5:
    .quad 0xbff921fb54400000
.l183_6:
    .quad 0xbdd0b4611a600000
.l183_7:
    .quad 0x3ba3198a2e037073
.l183_8:
    .quad 0x41a0000002000000
.l183_9:
    .quad 0x3ba3198a30000000
.l183_10:
    .quad 0x39efc8f8d0000000
.l183_27:
    .quad 0x3df0000000000000
.l183_28:
    .quad 0x3bf0000000000000
.l183_29:
    .quad 0x39f0000000000000
.l183_30:
    .quad 0x37f0000000000000
.l183_31:
    .quad 0x3ff921fb54442d18
.l183_32:
    .quad 0x3ff921fb58000000
.l183_33:
    .quad 0x3e4dde9740000000
.l183_34:
    .quad 0x3c91a62633145c07
    .balign 4

__lasm_quarters.ilp32:
    lui a3, %hi(.l184_0)
    fld fa3, %lo(.l184_0)(a3)
    fmvp.d.x fa5, a0, a1
    fabs.d fa4, fa5
    fle.d a0, fa4, fa3
    bnez a0, .l184_1
    lui a0, %hi(.l184_2)
    fld fa3, %lo(.l184_2)(a0)
    flt.d a0, fa4, fa3
    beqz a0, .l184_3
    lui a0, %hi(.l184_4)
    fld fa4, %lo(.l184_4)(a0)
    fmul.d fa4, fa5, fa4
    fli.d fa3, 0.5
    fadd.d fa4, fa4, fa3
    lui a0, %hi(.l184_5)
    fld fa3, %lo(.l184_5)(a0)
    lui a0, %hi(.l184_6)
    fld fa2, %lo(.l184_6)(a0)
    fround.d fa1, fa4, rdn
    fmul.d fa3, fa1, fa3
    fadd.d fa5, fa5, fa3
    fmul.d fa3, fa1, fa2
    fadd.d fa2, fa3, fa5
    fsub.d fa0, fa2, fa5
    fsub.d ft0, fa2, fa0
    fsub.d fa5, fa5, ft0
    lui a0, %hi(.l184_7)
    fld ft0, %lo(.l184_7)(a0)
    lui a0, %hi(.l184_8)
    fld ft1, %lo(.l184_8)(a0)
    fsub.d fa3, fa3, fa0
    fadd.d fa5, fa3, fa5
    fmul.d fa3, fa1, ft0
    fmul.d fa0, fa1, ft1
    fsub.d ft0, fa0, fa1
    fsub.d fa0, fa0, ft0
    lui a0, %hi(.l184_9)
    fld ft0, %lo(.l184_9)(a0)
    lui a0, %hi(.l184_10)
    fld ft1, %lo(.l184_10)(a0)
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
    j .l184_11
.l184_1:
    li a0, 0
    fsd fa5, 0(a2)
    fcvt.d.w fa5, zero
    fsd fa5, 8(a2)
    ret
.l184_3:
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
.l184_12:
    bltu t0, t1, .l184_13
    lw t2, 0(a5)
    j .l184_14
.l184_13:
    li t2, 0
.l184_14:
    sw t2, 0(a6)
    addi a6, a6, 4
    addi t1, t1, 1
    addi a5, a5, 4
    bne a6, a7, .l184_12
    li a5, 0
    li t1, 0
    addi a6, sp, 64
    addi a7, sp, 92
    addi t0, sp, 36
.l184_15:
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
    bne a6, t0, .l184_15
    li a4, 0
    li t0, 0
    lui a6, 256
    or a3, a3, a6
    sw a5, 36(sp)
    addi a5, sp, 60
    addi a6, sp, 92
    addi a7, sp, 32
.l184_16:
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
    bne a5, a7, .l184_16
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
.l184_17:
    blt a6, a0, .l184_18
    lw a7, -4(a4)
    li t0, 0
    bne a0, a6, .l184_19
    mv t1, t0
    j .l184_20
.l184_18:
    li t0, 0
    li a7, 0
    li t1, 0
    j .l184_20
.l184_19:
    lw t1, 0(a4)
.l184_20:
    addi t2, a3, -32
    or t0, t0, t1
    bltz t2, .l184_21
    sll a7, t0, a3
    j .l184_22
.l184_21:
    sll a7, a7, a3
    srli t0, t0, 1
    not t1, a3
    srl t0, t0, t1
    or a7, a7, t0
.l184_22:
    sw a7, 0(a5)
    addi a5, a5, 4
    addi a0, a0, 1
    addi a4, a4, 4
    bne a5, a1, .l184_17
    lw a3, 16(sp)
    lw a0, 12(sp)
    bltz a3, .l184_23
    mv a1, a3
    j .l184_24
.l184_23:
    addi a4, sp, 16
.l184_25:
    lw a5, 0(a4)
    not a5, a5
    sw a5, 0(a4)
    addi a4, a4, 4
    bne a4, a1, .l184_25
    lw a1, 16(sp)
    addi a0, a0, 1
.l184_24:
    fcvt.d.wu fa4, a1
    lui a1, %hi(.l184_26)
    fld fa3, %lo(.l184_26)(a1)
    lui a1, %hi(.l184_27)
    fld fa2, %lo(.l184_27)(a1)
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
    lui a3, %hi(.l184_28)
    fld ft0, %lo(.l184_28)(a3)
    lui a3, %hi(.l184_29)
    fld ft1, %lo(.l184_29)(a3)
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
    lui a3, %hi(.l184_30)
    fld fa2, %lo(.l184_30)(a3)
    lui a3, %hi(.l184_8)
    fld fa0, %lo(.l184_8)(a3)
    fsub.d fa1, fa1, fa3
    fadd.d fa4, fa4, fa1
    fmul.d fa1, fa3, fa2
    fmul.d fa0, fa3, fa0
    fsub.d ft0, fa0, fa3
    fsub.d fa0, fa0, ft0
    lui a3, %hi(.l184_31)
    fld ft0, %lo(.l184_31)(a3)
    lui a3, %hi(.l184_32)
    fld ft1, %lo(.l184_32)(a3)
    fsub.d ft2, fa3, fa0
    fmul.d ft3, fa0, ft0
    fsub.d ft3, ft3, fa1
    fmul.d fa0, fa0, ft1
    fsub.d fa0, ft3, fa0
    fmul.d ft0, ft2, ft0
    lui a3, %hi(.l184_33)
    fld ft3, %lo(.l184_33)(a3)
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
    bne a3, a1, .l184_34
    fneg.d fa4, fa4
    fneg.d fa5, fa5
.l184_34:
    fsd fa4, 0(a2)
    fsd fa5, 8(a2)
    beqz a3, .l184_11
    neg a0, a0
.l184_11:
    andi a0, a0, 3
    ret
    .section .rodata
    .balign 8
.l184_0:
    .quad 0x3fe921fb54442d18
.l184_2:
    .quad 0x4130000000000000
.l184_4:
    .quad 0x3fe45f306dc9c883
.l184_5:
    .quad 0xbff921fb54400000
.l184_6:
    .quad 0xbdd0b4611a600000
.l184_7:
    .quad 0x3ba3198a2e037073
.l184_8:
    .quad 0x41a0000002000000
.l184_9:
    .quad 0x3ba3198a30000000
.l184_10:
    .quad 0x39efc8f8d0000000
.l184_26:
    .quad 0x3df0000000000000
.l184_27:
    .quad 0x3bf0000000000000
.l184_28:
    .quad 0x39f0000000000000
.l184_29:
    .quad 0x37f0000000000000
.l184_30:
    .quad 0x3ff921fb54442d18
.l184_31:
    .quad 0x3ff921fb58000000
.l184_32:
    .quad 0x3e4dde9740000000
.l184_33:
    .quad 0x3c91a62633145c07
    .balign 4

__lasm_sin:
    lui a0, %hi(.l185_0)
    fld fa5, %lo(.l185_0)(a0)
    lui a0, %hi(.l185_1)
    fld fa4, %lo(.l185_1)(a0)
    fmul.d fa3, fa0, fa0
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa4
    lui a0, %hi(.l185_2)
    fld fa4, %lo(.l185_2)(a0)
    lui a0, %hi(.l185_3)
    fld fa2, %lo(.l185_3)(a0)
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa4
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa2
    lui a0, %hi(.l185_4)
    fld fa4, %lo(.l185_4)(a0)
    lui a0, %hi(.l185_5)
    fld fa2, %lo(.l185_5)(a0)
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa4
    fmul.d fa5, fa3, fa5
    fadd.d fa5, fa5, fa2
    lui a0, %hi(.l185_6)
    fld fa4, %lo(.l185_6)(a0)
    fmul.d fa5, fa3, fa5
    lui a0, %hi(.l185_7)
    fld fa2, %lo(.l185_7)(a0)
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
.l185_0:
    .quad 0x3ce952c77030ad4a
.l185_1:
    .quad 0xbd6ae7f3e733b81f
.l185_2:
    .quad 0x3de6124613a86d09
.l185_3:
    .quad 0xbe5ae64567f544e4
.l185_4:
    .quad 0x3ec71de3a556c734
.l185_5:
    .quad 0xbf2a01a01a01a01a
.l185_6:
    .quad 0x3f81111111111111
.l185_7:
    .quad 0xbfc5555555555555
    .balign 4

__lasm_sin.ilp32:
    fld fa5, 0(a0)
    lui a1, %hi(.l186_0)
    fld fa4, %lo(.l186_0)(a1)
    lui a1, %hi(.l186_1)
    fld fa3, %lo(.l186_1)(a1)
    fmul.d fa2, fa5, fa5
    fmul.d fa4, fa2, fa4
    fadd.d fa4, fa4, fa3
    lui a1, %hi(.l186_2)
    fld fa3, %lo(.l186_2)(a1)
    lui a1, %hi(.l186_3)
    fld fa1, %lo(.l186_3)(a1)
    fmul.d fa4, fa2, fa4
    fadd.d fa4, fa4, fa3
    fmul.d fa4, fa2, fa4
    fadd.d fa4, fa4, fa1
    lui a1, %hi(.l186_4)
    fld fa3, %lo(.l186_4)(a1)
    lui a1, %hi(.l186_5)
    fld fa1, %lo(.l186_5)(a1)
    fmul.d fa4, fa2, fa4
    fadd.d fa4, fa4, fa3
    fmul.d fa4, fa2, fa4
    fadd.d fa4, fa4, fa1
    lui a1, %hi(.l186_6)
    fld fa3, %lo(.l186_6)(a1)
    fmul.d fa4, fa2, fa4
    lui a1, %hi(.l186_7)
    fld fa1, %lo(.l186_7)(a1)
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
.l186_0:
    .quad 0x3ce952c77030ad4a
.l186_1:
    .quad 0xbd6ae7f3e733b81f
.l186_2:
    .quad 0x3de6124613a86d09
.l186_3:
    .quad 0xbe5ae64567f544e4
.l186_4:
    .quad 0x3ec71de3a556c734
.l186_5:
    .quad 0xbf2a01a01a01a01a
.l186_6:
    .quad 0x3f81111111111111
.l186_7:
    .quad 0xbfc5555555555555
    .balign 4

__lasm_cos:
    fmul.d fa5, fa0, fa0
    lui a0, %hi(.l187_0)
    fld fa4, %lo(.l187_0)(a0)
    lui a0, %hi(.l187_1)
    fld fa3, %lo(.l187_1)(a0)
    lui a0, %hi(.l187_2)
    fld fa2, %lo(.l187_2)(a0)
    fmul.d fa4, fa5, fa4
    fadd.d fa4, fa4, fa3
    fmul.d fa4, fa5, fa4
    fadd.d fa4, fa4, fa2
    lui a0, %hi(.l187_3)
    fld fa3, %lo(.l187_3)(a0)
    lui a0, %hi(.l187_4)
    fld fa2, %lo(.l187_4)(a0)
    fmul.d fa4, fa5, fa4
    fadd.d fa4, fa4, fa3
    fmul.d fa4, fa5, fa4
    fadd.d fa4, fa4, fa2
    lui a0, %hi(.l187_5)
    fld fa3, %lo(.l187_5)(a0)
    fmul.d fa4, fa5, fa4
    lui a0, %hi(.l187_6)
    fld fa2, %lo(.l187_6)(a0)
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
.l187_0:
    .quad 0x3d2ae7f3e733b81f
.l187_1:
    .quad 0xbda93974a8c07c9d
.l187_2:
    .quad 0x3e21eed8eff8d898
.l187_3:
    .quad 0xbe927e4fb7789f5c
.l187_4:
    .quad 0x3efa01a01a01a01a
.l187_5:
    .quad 0xbf56c16c16c16c17
.l187_6:
    .quad 0x3fa5555555555555
    .balign 4

__lasm_cos.ilp32:
    fld fa5, 0(a0)
    fmul.d fa4, fa5, fa5
    fmul.d fa3, fa4, fa4
    lui a1, %hi(.l188_0)
    fld fa2, %lo(.l188_0)(a1)
    lui a1, %hi(.l188_1)
    fld fa1, %lo(.l188_1)(a1)
    lui a1, %hi(.l188_2)
    fld fa0, %lo(.l188_2)(a1)
    fmul.d fa2, fa4, fa2
    fadd.d fa2, fa2, fa1
    fmul.d fa2, fa4, fa2
    fadd.d fa2, fa2, fa0
    lui a1, %hi(.l188_3)
    fld fa1, %lo(.l188_3)(a1)
    lui a1, %hi(.l188_4)
    fld fa0, %lo(.l188_4)(a1)
    fmul.d fa2, fa4, fa2
    fadd.d fa2, fa2, fa1
    fmul.d fa2, fa4, fa2
    fadd.d fa2, fa2, fa0
    lui a1, %hi(.l188_5)
    fld fa1, %lo(.l188_5)(a1)
    lui a1, %hi(.l188_6)
    fld fa0, %lo(.l188_6)(a1)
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
.l188_0:
    .quad 0x3d2ae7f3e733b81f
.l188_1:
    .quad 0xbda93974a8c07c9d
.l188_2:
    .quad 0x3e21eed8eff8d898
.l188_3:
    .quad 0xbe927e4fb7789f5c
.l188_4:
    .quad 0x3efa01a01a01a01a
.l188_5:
    .quad 0xbf56c16c16c16c17
.l188_6:
    .quad 0x3fa5555555555555
    .balign 4

sin:
    fabs.d fa5, fa0
    fli.d fa4, inf
    flt.d a0, fa5, fa4
    beqz a0, .l189_0
    lui a0, %hi(.l189_1)
    fld fa4, %lo(.l189_1)(a0)
    flt.d a0, fa5, fa4
    bnez a0, .l189_2
    addi sp, sp, -32
    sw ra, 28(sp)
    sw s0, 24(sp)
    addi a0, sp, 8
    call __lasm_quarters
    fld fa0, 8(sp)
    fld fa1, 16(sp)
    mv s0, a0
    andi a0, a0, 1
    bnez a0, .l189_3
    call __lasm_sin
    j .l189_4
.l189_0:
    feq.d a0, fa0, fa0
    beqz a0, .l189_2
    fli.d fa0, nan
    ret
.l189_3:
    call __lasm_cos
.l189_4:
    li a0, 2
    bltu s0, a0, .l189_5
    fneg.d fa0, fa0
.l189_5:
    lw ra, 28(sp)
    lw s0, 24(sp)
    addi sp, sp, 32
.l189_2:
    ret
    .section .rodata
    .balign 8
.l189_1:
    .quad 0x3e40000000000000
    .balign 4

sin.ilp32:
    fmvp.d.x fa5, a0, a1
    fabs.d fa4, fa5
    fli.d fa3, inf
    flt.d a0, fa4, fa3
    beqz a0, .l190_0
    lui a0, %hi(.l190_1)
    fld fa3, %lo(.l190_1)(a0)
    flt.d a0, fa4, fa3
    bnez a0, .l190_2
    addi sp, sp, -48
    sw ra, 44(sp)
    sw s0, 40(sp)
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    addi a2, sp, 24
    call __lasm_quarters
    mv s0, a0
    andi a0, a0, 1
    bnez a0, .l190_3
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
    j .l190_4
.l190_0:
    feq.d a0, fa5, fa5
    beqz a0, .l190_2
    fli.d fa5, nan
    j .l190_2
.l190_3:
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
.l190_4:
    fmvp.d.x fa5, a0, a1
    li a0, 2
    bltu s0, a0, .l190_5
    fneg.d fa5, fa5
.l190_5:
    lw ra, 44(sp)
    lw s0, 40(sp)
    addi sp, sp, 48
.l190_2:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
    .section .rodata
    .balign 8
.l190_1:
    .quad 0x3e40000000000000
    .balign 4

cos:
    fabs.d fa5, fa0
    fli.d fa4, inf
    flt.d a0, fa5, fa4
    beqz a0, .l191_0
    addi sp, sp, -32
    sw ra, 28(sp)
    sw s0, 24(sp)
    addi a0, sp, 8
    call __lasm_quarters
    fld fa0, 8(sp)
    fld fa1, 16(sp)
    andi a1, a0, 1
    addi s0, a0, 1
    bnez a1, .l191_1
    call __lasm_cos
    j .l191_2
.l191_0:
    feq.d a0, fa0, fa0
    beqz a0, .l191_3
    fli.d fa0, nan
    ret
.l191_1:
    call __lasm_sin
.l191_2:
    andi s0, s0, 2
    beqz s0, .l191_4
    fneg.d fa0, fa0
.l191_4:
    lw ra, 28(sp)
    lw s0, 24(sp)
    addi sp, sp, 32
.l191_3:
    ret

cos.ilp32:
    fmvp.d.x fa5, a0, a1
    fabs.d fa4, fa5
    fli.d fa3, inf
    flt.d a0, fa4, fa3
    beqz a0, .l192_0
    addi sp, sp, -48
    sw ra, 44(sp)
    sw s0, 40(sp)
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    addi a2, sp, 24
    call __lasm_quarters
    andi a1, a0, 1
    addi s0, a0, 1
    bnez a1, .l192_1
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
    j .l192_2
.l192_0:
    feq.d a0, fa5, fa5
    beqz a0, .l192_3
    fli.d fa5, nan
    j .l192_3
.l192_1:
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
.l192_2:
    fmvp.d.x fa5, a0, a1
    andi s0, s0, 2
    beqz s0, .l192_4
    fneg.d fa5, fa5
.l192_4:
    lw ra, 44(sp)
    lw s0, 40(sp)
    addi sp, sp, 48
.l192_3:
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
    beqz a2, .l193_0
    mv a0, sp
    fmv.d fa0, fs0
    call __lasm_quarters
    lui a1, %hi(.l193_1)
    fld fa5, %lo(.l193_1)(a1)
    fld fs1, 0(sp)
    fld fs2, 8(sp)
    flt.d a1, fs3, fa5
    mv s2, a0
    bnez a1, .l193_2
    fmv.d fa0, fs1
    fmv.d fa1, fs2
    call __lasm_sin
    fmv.d fs0, fa0
.l193_2:
    fmv.d fa0, fs1
    fmv.d fa1, fs2
    call __lasm_cos
    andi a0, s2, 1
    beqz a0, .l193_3
    fmv.d fa5, fa0
    j .l193_4
.l193_0:
    feq.d a0, fs0, fs0
    beqz a0, .l193_5
    fli.d fs0, nan
.l193_5:
    fsd fs0, 0(s0)
    fsd fs0, 0(s1)
    j .l193_6
.l193_3:
    fmv.d fa5, fs0
    fmv.d fs0, fa0
.l193_4:
    li a0, 2
    bltu s2, a0, .l193_7
    fneg.d fa5, fa5
.l193_7:
    addi s2, s2, 1
    andi a0, s2, 2
    fsd fa5, 0(s1)
    beqz a0, .l193_8
    fneg.d fs0, fs0
.l193_8:
    fsd fs0, 0(s0)
.l193_6:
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
.l193_1:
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
    beqz a0, .l194_0
    fmv.x.w a0, fa4
    fsd fa4, 8(sp)
    fmvh.x.d a1, fa4
    addi a2, sp, 32
    fsd fa3, 0(sp)
    call __lasm_quarters
    lui a1, %hi(.l194_1)
    fld fa5, %lo(.l194_1)(a1)
    fld fa4, 0(sp)
    flt.d a1, fa4, fa5
    mv s2, a0
    bnez a1, .l194_2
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
.l194_2:
    addi a0, sp, 32
    call __lasm_cos
    andi a2, s2, 1
    fmvp.d.x fa4, a0, a1
    beqz a2, .l194_3
    fmv.d fa5, fa4
    fld fa4, 8(sp)
    j .l194_4
.l194_0:
    feq.d a0, fa4, fa4
    beqz a0, .l194_5
    fli.d fa4, nan
.l194_5:
    fsd fa4, 0(s0)
    fsd fa4, 0(s1)
    j .l194_6
.l194_3:
    fld fa5, 8(sp)
.l194_4:
    li a0, 2
    bltu s2, a0, .l194_7
    fneg.d fa5, fa5
.l194_7:
    addi s2, s2, 1
    andi a0, s2, 2
    fsd fa5, 0(s1)
    beqz a0, .l194_8
    fneg.d fa4, fa4
.l194_8:
    fsd fa4, 0(s0)
.l194_6:
    lw ra, 60(sp)
    lw s0, 56(sp)
    lw s1, 52(sp)
    lw s2, 48(sp)
    addi sp, sp, 64
    ret
    .section .rodata
    .balign 8
.l194_1:
    .quad 0x3e40000000000000
    .balign 4

tan:
    fabs.d fa5, fa0
    fli.d fa4, inf
    flt.d a0, fa5, fa4
    beqz a0, .l195_0
    lui a0, %hi(.l195_1)
    fld fa4, %lo(.l195_1)(a0)
    flt.d a0, fa5, fa4
    bnez a0, .l195_2
    addi sp, sp, -32
    sw ra, 28(sp)
    addi a0, sp, 8
    call __lasm_quarters
    fld fa4, 8(sp)
    lui a1, %hi(.l195_3)
    fld fa5, %lo(.l195_3)(a1)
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
    lui a1, %hi(.l195_4)
    fld ft1, %lo(.l195_4)(a1)
    lui a1, %hi(.l195_5)
    fld ft2, %lo(.l195_5)(a1)
    lui a1, %hi(.l195_6)
    fld ft3, %lo(.l195_6)(a1)
    fmul.d ft1, fa3, ft1
    fadd.d ft1, ft1, ft2
    fmul.d ft1, fa3, ft1
    fadd.d ft1, ft1, ft3
    lui a1, %hi(.l195_7)
    fld ft2, %lo(.l195_7)(a1)
    lui a1, %hi(.l195_8)
    fld ft3, %lo(.l195_8)(a1)
    fmul.d ft1, fa3, ft1
    fadd.d ft1, ft1, ft2
    fmul.d ft1, fa3, ft1
    fadd.d ft1, ft1, ft3
    lui a1, %hi(.l195_9)
    fld ft2, %lo(.l195_9)(a1)
    lui a1, %hi(.l195_10)
    fld ft3, %lo(.l195_10)(a1)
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
    lui a1, %hi(.l195_11)
    fld ft1, %lo(.l195_11)(a1)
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
    lui a1, %hi(.l195_12)
    fld ft6, %lo(.l195_12)(a1)
    lui a1, %hi(.l195_13)
    fld ft7, %lo(.l195_13)(a1)
    lui a1, %hi(.l195_14)
    fld fa6, %lo(.l195_14)(a1)
    fmul.d ft6, fa3, ft6
    fadd.d ft6, ft6, ft7
    fmul.d ft6, fa3, ft6
    fadd.d ft6, ft6, fa6
    lui a1, %hi(.l195_15)
    fld ft7, %lo(.l195_15)(a1)
    lui a1, %hi(.l195_16)
    fld fa6, %lo(.l195_16)(a1)
    fmul.d ft6, fa3, ft6
    fadd.d ft6, ft6, ft7
    fmul.d ft6, fa3, ft6
    fadd.d ft6, ft6, fa6
    lui a1, %hi(.l195_17)
    fld ft7, %lo(.l195_17)(a1)
    lui a1, %hi(.l195_18)
    fld fa6, %lo(.l195_18)(a1)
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
    bnez a0, .l195_19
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
.l195_2:
    ret
.l195_0:
    feq.d a0, fa0, fa0
    beqz a0, .l195_2
    fli.d fa0, nan
    ret
.l195_19:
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
.l195_1:
    .quad 0x3e40000000000000
.l195_3:
    .quad 0x41a0000002000000
.l195_4:
    .quad 0x3ce952c77030ad4a
.l195_5:
    .quad 0xbd6ae7f3e733b81f
.l195_6:
    .quad 0x3de6124613a86d09
.l195_7:
    .quad 0xbe5ae64567f544e4
.l195_8:
    .quad 0x3ec71de3a556c734
.l195_9:
    .quad 0xbf2a01a01a01a01a
.l195_10:
    .quad 0x3f81111111111111
.l195_11:
    .quad 0xc018000000000000
.l195_12:
    .quad 0x3d2ae7f3e733b81f
.l195_13:
    .quad 0xbda93974a8c07c9d
.l195_14:
    .quad 0x3e21eed8eff8d898
.l195_15:
    .quad 0xbe927e4fb7789f5c
.l195_16:
    .quad 0x3efa01a01a01a01a
.l195_17:
    .quad 0xbf56c16c16c16c17
.l195_18:
    .quad 0x3fa5555555555555
    .balign 4

tan.ilp32:
    fmvp.d.x fa5, a0, a1
    fabs.d fa4, fa5
    fli.d fa3, inf
    flt.d a0, fa4, fa3
    beqz a0, .l196_0
    lui a0, %hi(.l196_1)
    fld fa3, %lo(.l196_1)(a0)
    flt.d a0, fa4, fa3
    bnez a0, .l196_2
    addi sp, sp, -32
    sw ra, 28(sp)
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    addi a2, sp, 8
    call __lasm_quarters
    fld fa4, 8(sp)
    lui a1, %hi(.l196_3)
    fld fa5, %lo(.l196_3)(a1)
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
    lui a1, %hi(.l196_4)
    fld ft1, %lo(.l196_4)(a1)
    lui a1, %hi(.l196_5)
    fld ft2, %lo(.l196_5)(a1)
    lui a1, %hi(.l196_6)
    fld ft3, %lo(.l196_6)(a1)
    fmul.d ft1, fa3, ft1
    fadd.d ft1, ft1, ft2
    fmul.d ft1, fa3, ft1
    fadd.d ft1, ft1, ft3
    lui a1, %hi(.l196_7)
    fld ft2, %lo(.l196_7)(a1)
    lui a1, %hi(.l196_8)
    fld ft3, %lo(.l196_8)(a1)
    fmul.d ft1, fa3, ft1
    fadd.d ft1, ft1, ft2
    fmul.d ft1, fa3, ft1
    fadd.d ft1, ft1, ft3
    lui a1, %hi(.l196_9)
    fld ft2, %lo(.l196_9)(a1)
    lui a1, %hi(.l196_10)
    fld ft3, %lo(.l196_10)(a1)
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
    lui a1, %hi(.l196_11)
    fld ft1, %lo(.l196_11)(a1)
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
    lui a1, %hi(.l196_12)
    fld ft6, %lo(.l196_12)(a1)
    lui a1, %hi(.l196_13)
    fld ft7, %lo(.l196_13)(a1)
    lui a1, %hi(.l196_14)
    fld fa6, %lo(.l196_14)(a1)
    fmul.d ft6, fa3, ft6
    fadd.d ft6, ft6, ft7
    fmul.d ft6, fa3, ft6
    fadd.d ft6, ft6, fa6
    lui a1, %hi(.l196_15)
    fld ft7, %lo(.l196_15)(a1)
    lui a1, %hi(.l196_16)
    fld fa6, %lo(.l196_16)(a1)
    fmul.d ft6, fa3, ft6
    fadd.d ft6, ft6, ft7
    fmul.d ft6, fa3, ft6
    fadd.d ft6, ft6, fa6
    lui a1, %hi(.l196_17)
    fld ft7, %lo(.l196_17)(a1)
    lui a1, %hi(.l196_18)
    fld fa6, %lo(.l196_18)(a1)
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
    bnez a0, .l196_19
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
    j .l196_2
.l196_0:
    feq.d a0, fa5, fa5
    beqz a0, .l196_2
    fli.d fa5, nan
    j .l196_2
.l196_19:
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
.l196_2:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
    .section .rodata
    .balign 8
.l196_1:
    .quad 0x3e40000000000000
.l196_3:
    .quad 0x41a0000002000000
.l196_4:
    .quad 0x3ce952c77030ad4a
.l196_5:
    .quad 0xbd6ae7f3e733b81f
.l196_6:
    .quad 0x3de6124613a86d09
.l196_7:
    .quad 0xbe5ae64567f544e4
.l196_8:
    .quad 0x3ec71de3a556c734
.l196_9:
    .quad 0xbf2a01a01a01a01a
.l196_10:
    .quad 0x3f81111111111111
.l196_11:
    .quad 0xc018000000000000
.l196_12:
    .quad 0x3d2ae7f3e733b81f
.l196_13:
    .quad 0xbda93974a8c07c9d
.l196_14:
    .quad 0x3e21eed8eff8d898
.l196_15:
    .quad 0xbe927e4fb7789f5c
.l196_16:
    .quad 0x3efa01a01a01a01a
.l196_17:
    .quad 0xbf56c16c16c16c17
.l196_18:
    .quad 0x3fa5555555555555
    .balign 4

__lasm_atan:
    fli.d fa5, 1.0
    flt.d a0, fa5, fa0
    beqz a0, .l197_0
    lui a0, %hi(.l197_1)
    fld fa4, %lo(.l197_1)(a0)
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
    j .l197_2
.l197_0:
    fmv.d fa5, fa0
.l197_2:
    fli.d fa4, 16.0
    fmul.d fa4, fa5, fa4
    fli.d fa3, 0.5
    fadd.d fa4, fa4, fa3
    fcvt.w.d a0, fa4, rtz
    beqz a0, .l197_3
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
    lui a1, %hi(.l197_1)
    fld fa1, %lo(.l197_1)(a1)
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
.l197_3:
    fli.d fa4, 1.0
    flt.d a1, fa4, fa0
    fmul.d fa4, fa5, fa5
    fmul.d fa3, fa5, fa4
    lui a2, %hi(.l197_4)
    fld fa2, %lo(.l197_4)(a2)
    lui a2, %hi(.l197_5)
    fld fa0, %lo(.l197_5)(a2)
    lui a2, %hi(.l197_6)
    fld ft0, %lo(.l197_6)(a2)
    fmul.d fa2, fa4, fa2
    fadd.d fa2, fa2, fa0
    fmul.d fa2, fa4, fa2
    fadd.d fa2, fa2, ft0
    lui a2, %hi(.l197_7)
    fld fa0, %lo(.l197_7)(a2)
    lui a2, %hi(.l197_8)
    fld ft0, %lo(.l197_8)(a2)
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
    beqz a1, .l197_9
    lui a0, %hi(.l197_10)
    fld fa5, %lo(.l197_10)(a0)
    lui a0, %hi(.l197_11)
    fld fa4, %lo(.l197_11)(a0)
    fsub.d fa3, fa5, fa0
    fadd.d fa4, fa3, fa4
    fsub.d fa2, fa4, fa3
    fadd.d fa5, fa2, fa5
    lui a0, %hi(.l197_12)
    fld fa2, %lo(.l197_12)(a0)
    fneg.d fa0, fa0
    fsub.d fa4, fa0, fa4
    fadd.d fa5, fa4, fa5
    fsub.d fa4, fa2, fa1
    fadd.d fa5, fa4, fa5
    fadd.d fa0, fa3, fa5
    fsub.d fa4, fa3, fa0
    fadd.d fa1, fa5, fa4
.l197_9:
    ret
    .section .rodata
    .balign 8
.l197_1:
    .quad 0x41a0000002000000
.l197_4:
    .quad 0xbfb745d1745d1746
.l197_5:
    .quad 0x3fbc71c71c71c71c
.l197_6:
    .quad 0xbfc2492492492492
.l197_7:
    .quad 0x3fc999999999999a
.l197_8:
    .quad 0xbfd5555555555555
.l197_10:
    .quad 0x3ff921fb54442d18
.l197_11:
    .quad 0xbff921fb54442d18
.l197_12:
    .quad 0x3c91a62633145c07
    .balign 4

__lasm_atan.ilp32:
    fld fa5, 0(a1)
    fld fa4, 8(a1)
    fli.d fa3, 1.0
    flt.d a2, fa3, fa5
    beqz a2, .l198_0
    lui a2, %hi(.l198_1)
    fld fa2, %lo(.l198_1)(a2)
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
    j .l198_2
.l198_0:
    fmv.d fa3, fa5
.l198_2:
    fli.d fa2, 16.0
    fmul.d fa2, fa3, fa2
    fli.d fa1, 0.5
    fadd.d fa2, fa2, fa1
    fcvt.w.d a1, fa2, rtz
    beqz a1, .l198_3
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
    lui a2, %hi(.l198_1)
    fld fa0, %lo(.l198_1)(a2)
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
.l198_3:
    fli.d fa2, 1.0
    flt.d a2, fa2, fa5
    fmul.d fa5, fa3, fa3
    fmul.d fa2, fa3, fa5
    lui a3, %hi(.l198_4)
    fld fa1, %lo(.l198_4)(a3)
    lui a3, %hi(.l198_5)
    fld fa0, %lo(.l198_5)(a3)
    lui a3, %hi(.l198_6)
    fld ft0, %lo(.l198_6)(a3)
    fmul.d fa1, fa5, fa1
    fadd.d fa1, fa1, fa0
    fmul.d fa1, fa5, fa1
    fadd.d fa1, fa1, ft0
    lui a3, %hi(.l198_7)
    fld fa0, %lo(.l198_7)(a3)
    lui a3, %hi(.l198_8)
    fld ft0, %lo(.l198_8)(a3)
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
    beqz a2, .l198_9
    lui a1, %hi(.l198_10)
    fld fa3, %lo(.l198_10)(a1)
    lui a1, %hi(.l198_11)
    fld fa2, %lo(.l198_11)(a1)
    fsub.d fa1, fa3, fa5
    fadd.d fa2, fa1, fa2
    fsub.d fa0, fa2, fa1
    fadd.d fa3, fa0, fa3
    lui a1, %hi(.l198_12)
    fld fa0, %lo(.l198_12)(a1)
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
.l198_9:
    ret
    .section .rodata
    .balign 8
.l198_1:
    .quad 0x41a0000002000000
.l198_4:
    .quad 0xbfb745d1745d1746
.l198_5:
    .quad 0x3fbc71c71c71c71c
.l198_6:
    .quad 0xbfc2492492492492
.l198_7:
    .quad 0x3fc999999999999a
.l198_8:
    .quad 0xbfd5555555555555
.l198_10:
    .quad 0x3ff921fb54442d18
.l198_11:
    .quad 0xbff921fb54442d18
.l198_12:
    .quad 0x3c91a62633145c07
    .balign 4

atan:
    addi sp, sp, -16
    sw ra, 12(sp)
    fsd fs0, 0(sp)
    fmv.d fs0, fa0
    feq.d a0, fa0, fa0
    beqz a0, .l199_0
    lui a0, %hi(.l199_1)
    fld fa5, %lo(.l199_1)(a0)
    fabs.d fa0, fs0
    flt.d a0, fa0, fa5
    bnez a0, .l199_0
    lui a0, %hi(.l199_2)
    fld fa5, %lo(.l199_2)(a0)
    flt.d a0, fa5, fa0
    beqz a0, .l199_3
    lui a0, %hi(.l199_4)
    fld fa5, %lo(.l199_4)(a0)
    fsgnj.d fa0, fa5, fs0
    j .l199_5
.l199_0:
    fmv.d fa0, fs0
    j .l199_5
.l199_3:
    fcvt.d.w fa1, zero
    call __lasm_atan
    fsgnj.d fa0, fa0, fs0
.l199_5:
    lw ra, 12(sp)
    fld fs0, 0(sp)
    addi sp, sp, 16
    ret
    .section .rodata
    .balign 8
.l199_1:
    .quad 0x3e40000000000000
.l199_2:
    .quad 0x43b0000000000000
.l199_4:
    .quad 0x3ff921fb54442d18
    .balign 4

atan.ilp32:
    fmvp.d.x fa3, a0, a1
    feq.d a0, fa3, fa3
    beqz a0, .l200_0
    lui a0, %hi(.l200_1)
    fld fa4, %lo(.l200_1)(a0)
    fabs.d fa5, fa3
    flt.d a0, fa5, fa4
    bnez a0, .l200_0
    lui a0, %hi(.l200_2)
    fld fa4, %lo(.l200_2)(a0)
    flt.d a0, fa4, fa5
    beqz a0, .l200_3
    lui a0, %hi(.l200_4)
    fld fa5, %lo(.l200_4)(a0)
    fsgnj.d fa5, fa5, fa3
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
.l200_0:
    fmv.x.w a0, fa3
    fmvh.x.d a1, fa3
    ret
.l200_3:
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
.l200_1:
    .quad 0x3e40000000000000
.l200_2:
    .quad 0x43b0000000000000
.l200_4:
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
    beqz a0, .l201_0
    fcvt.d.w fa5, zero
    feq.d a0, fs0, fa5
    fmvh.x.d s0, fa1
    beqz a0, .l201_1
    bgez s0, .l201_2
    lui a0, %hi(.l201_3)
    fld fa5, %lo(.l201_3)(a0)
    fsgnj.d fs0, fa5, fs0
.l201_2:
    fmv.d fa0, fs0
    j .l201_4
.l201_1:
    fcvt.d.w fa5, zero
    feq.d a0, fa1, fa5
    beqz a0, .l201_5
    lui a0, %hi(.l201_6)
    fld fa5, %lo(.l201_6)(a0)
.l201_7:
    fsgnj.d fa0, fa5, fs0
    j .l201_4
.l201_5:
    fabs.d fa4, fs0
    fli.d fa3, inf
    feq.d a0, fa4, fa3
    fabs.d fa5, fa1
    bnez a0, .l201_8
    feq.d a1, fa5, fa3
    bnez a1, .l201_8
    lui a0, %hi(.l201_9)
    fld fa3, %lo(.l201_9)(a0)
    flt.d a0, fa3, fa4
    bnez a0, .l201_10
    flt.d a0, fa3, fa5
    bnez a0, .l201_10
    lui a0, %hi(.l201_11)
    fld fa3, %lo(.l201_11)(a0)
    flt.d a0, fa4, fa3
    bnez a0, .l201_12
    flt.d a0, fa5, fa3
    beqz a0, .l201_13
.l201_12:
    lui a0, %hi(.l201_9)
    fld fa3, %lo(.l201_9)(a0)
    j .l201_14
.l201_8:
    feq.d a1, fa5, fa3
    fcvt.d.w fa5, zero
    beqz a0, .l201_15
    xori a2, a1, 1
    slli a2, a2, 3
    lui a3, %hi(.l201_16)
    addi a3, a3, %lo(.l201_16)
    add a2, a3, a2
    fld fa5, 0(a2)
.l201_15:
    fmv.d fa4, fa5
    bnez a1, .l201_17
    beqz a0, .l201_18
.l201_19:
    bltz s0, .l201_20
.l201_21:
    fmv.d fa4, fa5
.l201_20:
    fsgnj.d fa0, fa4, fs0
    j .l201_4
.l201_17:
    lui a1, %hi(.l201_22)
    fld fa4, %lo(.l201_22)(a1)
    bnez a0, .l201_19
.l201_18:
    lui a0, %hi(.l201_3)
    fld fa4, %lo(.l201_3)(a0)
    bgez s0, .l201_21
    j .l201_20
.l201_10:
    lui a0, %hi(.l201_23)
    fld fa3, %lo(.l201_23)(a0)
.l201_14:
    fmul.d fa4, fa4, fa3
    fmul.d fa5, fa5, fa3
.l201_13:
    lui a0, %hi(.l201_24)
    fld fa3, %lo(.l201_24)(a0)
    fmul.d fa3, fa5, fa3
    flt.d a0, fa4, fa3
    beqz a0, .l201_25
    bltz s0, .l201_26
    fdiv.d fs0, fs0, fa1
    j .l201_2
.l201_25:
    lui a0, %hi(.l201_27)
    fld fa3, %lo(.l201_27)(a0)
    fmul.d fa3, fa5, fa3
    flt.d a0, fa3, fa4
    beqz a0, .l201_28
    lui a0, %hi(.l201_29)
    fld fa1, %lo(.l201_29)(a0)
    lui a0, %hi(.l201_6)
    fld fa0, %lo(.l201_6)(a0)
    j .l201_30
.l201_28:
    lui a0, %hi(.l201_31)
    fld fa3, %lo(.l201_31)(a0)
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
.l201_30:
    bgez s0, .l201_32
    lui a0, %hi(.l201_3)
    fld fa5, %lo(.l201_3)(a0)
    lui a0, %hi(.l201_33)
    fld fa4, %lo(.l201_33)(a0)
    fsub.d fa3, fa5, fa0
    fadd.d fa4, fa3, fa4
    fsub.d fa2, fa4, fa3
    fadd.d fa5, fa2, fa5
    lui a0, %hi(.l201_34)
    fld fa2, %lo(.l201_34)(a0)
    fneg.d fa0, fa0
    fsub.d fa4, fa0, fa4
    fadd.d fa5, fa4, fa5
    fsub.d fa4, fa2, fa1
    fadd.d fa5, fa4, fa5
    fadd.d fa0, fa3, fa5
.l201_32:
    fsgnj.d fa0, fa0, fs0
.l201_4:
    lw ra, 12(sp)
    lw s0, 8(sp)
    fld fs0, 0(sp)
    addi sp, sp, 16
    ret
.l201_26:
    lui a0, %hi(.l201_3)
    fld fa5, %lo(.l201_3)(a0)
    j .l201_7
.l201_0:
    fadd.d fs0, fs0, fa1
    j .l201_2
    .section .rodata
.l201_3:
    .quad 0x400921fb54442d18
.l201_6:
    .quad 0x3ff921fb54442d18
    .balign 8
.l201_9:
    .quad 0x5f30000000000000
.l201_11:
    .quad 0x26f0000000000000
    .balign 8
.l201_16:
    .quad 0x3fe921fb54442d18, 0x3ff921fb54442d18
.l201_22:
    .quad 0x4002d97c7f3321d2
.l201_23:
    .quad 0x1a70000000000000
.l201_24:
    .quad 0x3c30000000000000
.l201_27:
    .quad 0x43b0000000000000
.l201_29:
    .quad 0x3c91a62633145c07
.l201_31:
    .quad 0x41a0000002000000
.l201_33:
    .quad 0xc00921fb54442d18
.l201_34:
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
    beqz a0, .l202_0
    fcvt.d.w fa5, zero
    feq.d a0, ft0, fa5
    fmvh.x.d s0, fa3
    beqz a0, .l202_1
    bgez s0, .l202_2
    lui a0, %hi(.l202_3)
    fld fa5, %lo(.l202_3)(a0)
    fsgnj.d ft0, fa5, ft0
.l202_2:
    fmv.x.w a0, ft0
    fmvh.x.d a1, ft0
    j .l202_4
.l202_1:
    fcvt.d.w fa5, zero
    feq.d a0, fa3, fa5
    beqz a0, .l202_5
    lui a0, %hi(.l202_6)
    fld fa5, %lo(.l202_6)(a0)
.l202_7:
    fsgnj.d fa5, fa5, ft0
.l202_8:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
.l202_4:
    lw ra, 44(sp)
    lw s0, 40(sp)
    addi sp, sp, 48
    ret
.l202_5:
    fabs.d fa4, ft0
    fli.d fa2, inf
    feq.d a0, fa4, fa2
    fabs.d fa5, fa3
    bnez a0, .l202_9
    feq.d a1, fa5, fa2
    bnez a1, .l202_9
    lui a0, %hi(.l202_10)
    fld fa2, %lo(.l202_10)(a0)
    flt.d a0, fa2, fa4
    bnez a0, .l202_11
    flt.d a0, fa2, fa5
    bnez a0, .l202_11
    lui a0, %hi(.l202_12)
    fld fa2, %lo(.l202_12)(a0)
    flt.d a0, fa4, fa2
    bnez a0, .l202_13
    flt.d a0, fa5, fa2
    beqz a0, .l202_14
.l202_13:
    lui a0, %hi(.l202_10)
    fld fa2, %lo(.l202_10)(a0)
    j .l202_15
.l202_9:
    feq.d a1, fa5, fa2
    fcvt.d.w fa5, zero
    beqz a0, .l202_16
    xori a2, a1, 1
    slli a2, a2, 3
    lui a3, %hi(.l202_17)
    addi a3, a3, %lo(.l202_17)
    add a2, a3, a2
    fld fa5, 0(a2)
.l202_16:
    fmv.d fa4, fa5
    bnez a1, .l202_18
    beqz a0, .l202_19
.l202_20:
    bltz s0, .l202_21
.l202_22:
    fmv.d fa4, fa5
.l202_21:
    fsgnj.d fa5, fa4, ft0
    j .l202_8
.l202_18:
    lui a1, %hi(.l202_23)
    fld fa4, %lo(.l202_23)(a1)
    bnez a0, .l202_20
.l202_19:
    lui a0, %hi(.l202_3)
    fld fa4, %lo(.l202_3)(a0)
    bgez s0, .l202_22
    j .l202_21
.l202_11:
    lui a0, %hi(.l202_24)
    fld fa2, %lo(.l202_24)(a0)
.l202_15:
    fmul.d fa4, fa4, fa2
    fmul.d fa5, fa5, fa2
.l202_14:
    lui a0, %hi(.l202_25)
    fld fa2, %lo(.l202_25)(a0)
    fmul.d fa2, fa5, fa2
    flt.d a0, fa4, fa2
    beqz a0, .l202_26
    bltz s0, .l202_27
    fdiv.d ft0, ft0, fa3
    j .l202_2
.l202_26:
    lui a0, %hi(.l202_28)
    fld fa3, %lo(.l202_28)(a0)
    fmul.d fa3, fa5, fa3
    flt.d a0, fa3, fa4
    beqz a0, .l202_29
    lui a0, 248090
    addi a0, a0, 1574
    sw a0, 20(sp)
    lui a0, %hi(.l202_6)
    fld fa5, %lo(.l202_6)(a0)
    lui a0, 209222
    addi a0, a0, -1017
    sw a0, 16(sp)
    j .l202_30
.l202_29:
    lui a0, %hi(.l202_31)
    fld fa3, %lo(.l202_31)(a0)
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
.l202_30:
    bgez s0, .l202_7
    lui a0, %hi(.l202_3)
    fld fa4, %lo(.l202_3)(a0)
    lui a0, %hi(.l202_32)
    fld fa3, %lo(.l202_32)(a0)
    fld fa2, 16(sp)
    fsub.d fa1, fa4, fa5
    fadd.d fa3, fa1, fa3
    fsub.d fa0, fa3, fa1
    fadd.d fa4, fa0, fa4
    lui a0, %hi(.l202_33)
    fld fa0, %lo(.l202_33)(a0)
    fneg.d fa5, fa5
    fsub.d fa5, fa5, fa3
    fadd.d fa5, fa5, fa4
    fsub.d fa4, fa0, fa2
    fadd.d fa5, fa4, fa5
    fadd.d fa5, fa1, fa5
    j .l202_7
.l202_27:
    lui a0, %hi(.l202_3)
    fld fa5, %lo(.l202_3)(a0)
    j .l202_7
.l202_0:
    fadd.d ft0, ft0, fa3
    j .l202_2
    .section .rodata
.l202_3:
    .quad 0x400921fb54442d18
.l202_6:
    .quad 0x3ff921fb54442d18
    .balign 8
.l202_10:
    .quad 0x5f30000000000000
.l202_12:
    .quad 0x26f0000000000000
    .balign 8
.l202_17:
    .quad 0x3fe921fb54442d18, 0x3ff921fb54442d18
.l202_23:
    .quad 0x4002d97c7f3321d2
.l202_24:
    .quad 0x1a70000000000000
.l202_25:
    .quad 0x3c30000000000000
.l202_28:
    .quad 0x43b0000000000000
.l202_31:
    .quad 0x41a0000002000000
.l202_32:
    .quad 0xc00921fb54442d18
.l202_33:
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
    bnez a0, .l203_0
    feq.d a0, fs0, fs0
    beqz a0, .l203_1
    fli.d fs0, nan
    j .l203_1
.l203_0:
    lui a0, %hi(.l203_2)
    fld fa4, %lo(.l203_2)(a0)
    flt.d a0, fa5, fa4
    beqz a0, .l203_3
.l203_1:
    fmv.d fa0, fs0
    j .l203_4
.l203_3:
    lui a0, %hi(.l203_5)
    fld fa2, %lo(.l203_5)(a0)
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
    bnez a0, .l203_6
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
.l203_6:
    lui a0, %hi(.l203_7)
    fld fa2, %lo(.l203_7)(a0)
    fmul.d fa2, fa4, fa2
    flt.d a0, fa2, fa5
    beqz a0, .l203_8
    lui a0, %hi(.l203_9)
    fld fa0, %lo(.l203_9)(a0)
    j .l203_10
.l203_8:
    lui a0, %hi(.l203_5)
    fld fa2, %lo(.l203_5)(a0)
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
.l203_10:
    fsgnj.d fa0, fa0, fs0
.l203_4:
    lw ra, 12(sp)
    fld fs0, 0(sp)
    addi sp, sp, 16
    ret
    .section .rodata
    .balign 8
.l203_2:
    .quad 0x3e40000000000000
.l203_5:
    .quad 0x41a0000002000000
.l203_7:
    .quad 0x43b0000000000000
.l203_9:
    .quad 0x3ff921fb54442d18
    .balign 4

asin.ilp32:
    fmvp.d.x ft2, a0, a1
    fabs.d fa5, ft2
    fli.d fa4, 1.0
    fle.d a0, fa5, fa4
    bnez a0, .l204_0
    feq.d a0, ft2, ft2
    beqz a0, .l204_1
    fli.d ft2, nan
    j .l204_1
.l204_0:
    lui a0, %hi(.l204_2)
    fld fa4, %lo(.l204_2)(a0)
    flt.d a0, fa5, fa4
    beqz a0, .l204_3
.l204_1:
    fmv.x.w a0, ft2
    fmvh.x.d a1, ft2
    ret
.l204_3:
    lui a0, %hi(.l204_4)
    fld fa2, %lo(.l204_4)(a0)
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
    bnez a0, .l204_5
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
.l204_5:
    lui a0, %hi(.l204_6)
    fld fa2, %lo(.l204_6)(a0)
    fmul.d fa2, fa4, fa2
    flt.d a0, fa2, fa5
    beqz a0, .l204_7
    lui a0, %hi(.l204_8)
    fld fa5, %lo(.l204_8)(a0)
    j .l204_9
.l204_7:
    addi sp, sp, -48
    sw ra, 44(sp)
    lui a0, %hi(.l204_4)
    fld fa2, %lo(.l204_4)(a0)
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
.l204_9:
    fsgnj.d fa5, fa5, ft2
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
    .section .rodata
    .balign 8
.l204_2:
    .quad 0x3e40000000000000
.l204_4:
    .quad 0x41a0000002000000
.l204_6:
    .quad 0x43b0000000000000
.l204_8:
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
    bnez a0, .l205_0
    feq.d a0, fs0, fs0
    beqz a0, .l205_1
    fli.d fs0, nan
.l205_1:
    fmv.d fa0, fs0
    j .l205_2
.l205_0:
    lui a0, %hi(.l205_3)
    fld fa4, %lo(.l205_3)(a0)
    flt.d a0, fa5, fa4
    beqz a0, .l205_4
    lui a0, %hi(.l205_5)
    fld fa0, %lo(.l205_5)(a0)
    j .l205_2
.l205_4:
    fli.d fa4, 0.5
    flt.d a0, fa4, fa5
    beqz a0, .l205_6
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
    lui a0, %hi(.l205_7)
    fld ft0, %lo(.l205_7)(a0)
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
    j .l205_8
.l205_6:
    lui a0, %hi(.l205_7)
    fld fa4, %lo(.l205_7)(a0)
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
.l205_8:
    fcvt.d.w fa2, zero
    feq.d a0, fa4, fa2
    bnez a0, .l205_9
    lui a0, %hi(.l205_7)
    fld fa2, %lo(.l205_7)(a0)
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
.l205_9:
    lui a0, %hi(.l205_10)
    fld fa2, %lo(.l205_10)(a0)
    fmul.d fa2, fa5, fa2
    flt.d a0, fa2, fa4
    beqz a0, .l205_11
    lui a0, %hi(.l205_12)
    fld fa1, %lo(.l205_12)(a0)
    lui a0, %hi(.l205_5)
    fld fa0, %lo(.l205_5)(a0)
    j .l205_13
.l205_11:
    lui a0, %hi(.l205_7)
    fld fa2, %lo(.l205_7)(a0)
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
.l205_13:
    fcvt.d.w fa5, zero
    flt.d a0, fs0, fa5
    beqz a0, .l205_2
    lui a0, %hi(.l205_14)
    fld fa5, %lo(.l205_14)(a0)
    lui a0, %hi(.l205_15)
    fld fa4, %lo(.l205_15)(a0)
    fsub.d fa3, fa5, fa0
    fadd.d fa4, fa3, fa4
    fsub.d fa2, fa4, fa3
    fadd.d fa5, fa2, fa5
    lui a0, %hi(.l205_16)
    fld fa2, %lo(.l205_16)(a0)
    fneg.d fa0, fa0
    fsub.d fa4, fa0, fa4
    fadd.d fa5, fa4, fa5
    fsub.d fa4, fa2, fa1
    fadd.d fa5, fa4, fa5
    fadd.d fa0, fa3, fa5
.l205_2:
    lw ra, 12(sp)
    fld fs0, 0(sp)
    addi sp, sp, 16
    ret
    .section .rodata
    .balign 8
.l205_3:
    .quad 0x3c30000000000000
.l205_5:
    .quad 0x3ff921fb54442d18
.l205_7:
    .quad 0x41a0000002000000
.l205_10:
    .quad 0x43b0000000000000
.l205_12:
    .quad 0x3c91a62633145c07
.l205_14:
    .quad 0x400921fb54442d18
.l205_15:
    .quad 0xc00921fb54442d18
.l205_16:
    .quad 0x3ca1a62633145c07
    .balign 4

acos.ilp32:
    fmvp.d.x ft5, a0, a1
    fabs.d fa5, ft5
    fli.d fa4, 1.0
    fle.d a0, fa5, fa4
    bnez a0, .l206_0
    feq.d a0, ft5, ft5
    beqz a0, .l206_1
    fli.d ft5, nan
    j .l206_1
.l206_0:
    lui a0, %hi(.l206_2)
    fld fa4, %lo(.l206_2)(a0)
    flt.d a0, fa5, fa4
    beqz a0, .l206_3
    lui a0, %hi(.l206_4)
    fld ft5, %lo(.l206_4)(a0)
    j .l206_1
.l206_3:
    fli.d fa4, 0.5
    flt.d a0, fa4, fa5
    beqz a0, .l206_5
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
    lui a0, %hi(.l206_6)
    fld ft0, %lo(.l206_6)(a0)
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
    j .l206_7
.l206_5:
    lui a0, %hi(.l206_6)
    fld fa4, %lo(.l206_6)(a0)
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
.l206_7:
    fcvt.d.w fa2, zero
    feq.d a0, fa4, fa2
    bnez a0, .l206_8
    lui a0, %hi(.l206_6)
    fld fa2, %lo(.l206_6)(a0)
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
.l206_8:
    addi sp, sp, -48
    sw ra, 44(sp)
    lui a0, %hi(.l206_9)
    fld fa2, %lo(.l206_9)(a0)
    fmul.d fa2, fa5, fa2
    flt.d a0, fa2, fa4
    beqz a0, .l206_10
    lui a0, 248090
    addi a0, a0, 1574
    sw a0, 20(sp)
    lui a0, %hi(.l206_4)
    fld fa5, %lo(.l206_4)(a0)
    lui a0, 209222
    addi a0, a0, -1017
    sw a0, 16(sp)
    j .l206_11
.l206_10:
    lui a0, %hi(.l206_6)
    fld fa2, %lo(.l206_6)(a0)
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
.l206_11:
    fcvt.d.w fa4, zero
    flt.d a0, ft5, fa4
    beqz a0, .l206_12
    lui a0, %hi(.l206_13)
    fld fa4, %lo(.l206_13)(a0)
    lui a0, %hi(.l206_14)
    fld fa3, %lo(.l206_14)(a0)
    fld fa2, 16(sp)
    fsub.d fa1, fa4, fa5
    fadd.d fa3, fa1, fa3
    fsub.d fa0, fa3, fa1
    fadd.d fa4, fa0, fa4
    lui a0, %hi(.l206_15)
    fld fa0, %lo(.l206_15)(a0)
    fneg.d fa5, fa5
    fsub.d fa5, fa5, fa3
    fadd.d fa5, fa5, fa4
    fsub.d fa4, fa0, fa2
    fadd.d fa5, fa4, fa5
    fadd.d fa5, fa1, fa5
.l206_12:
    fmv.d ft5, fa5
    lw ra, 44(sp)
    addi sp, sp, 48
.l206_1:
    fmv.x.w a0, ft5
    fmvh.x.d a1, ft5
    ret
    .section .rodata
    .balign 8
.l206_2:
    .quad 0x3c30000000000000
.l206_4:
    .quad 0x3ff921fb54442d18
.l206_6:
    .quad 0x41a0000002000000
.l206_9:
    .quad 0x43b0000000000000
.l206_13:
    .quad 0x400921fb54442d18
.l206_14:
    .quad 0xc00921fb54442d18
.l206_15:
    .quad 0x3ca1a62633145c07
    .balign 4

hypot:
    fmv.d fa5, fa0
    fabs.d fa2, fa0
    fli.d fa0, inf
    feq.d a0, fa2, fa0
    bnez a0, .l207_0
    fabs.d ft0, fa1
    fli.d fa4, inf
    feq.d a0, ft0, fa4
    bnez a0, .l207_0
    feq.d a0, fa1, fa1
    feq.d a1, fa5, fa5
    and a0, a1, a0
    beqz a0, .l207_1
    flt.d a0, fa2, ft0
    fmv.d fa4, fa2
    fmv.d fa3, ft0
    bnez a0, .l207_2
    fmv.d fa4, ft0
    fmv.d fa3, fa2
.l207_2:
    lui a0, %hi(.l207_3)
    fld fa5, %lo(.l207_3)(a0)
    fmul.d fa5, fa3, fa5
    fle.d a0, fa4, fa5
    bnez a0, .l207_1
    lui a0, %hi(.l207_4)
    fld fa5, %lo(.l207_4)(a0)
    flt.d a0, fa5, fa3
    beqz a0, .l207_5
    lui a0, %hi(.l207_6)
    fld fa2, %lo(.l207_6)(a0)
    lui a0, %hi(.l207_7)
    fld fa5, %lo(.l207_7)(a0)
    j .l207_8
.l207_1:
    fadd.d fa0, fa2, ft0
.l207_0:
    ret
.l207_5:
    lui a0, %hi(.l207_9)
    fld fa5, %lo(.l207_9)(a0)
    flt.d a0, fa4, fa5
    fli.d fa5, 1.0
    beqz a0, .l207_10
    lui a0, %hi(.l207_7)
    fld fa2, %lo(.l207_7)(a0)
    lui a0, %hi(.l207_6)
    fld fa5, %lo(.l207_6)(a0)
.l207_8:
    fmul.d fa3, fa3, fa2
    fmul.d fa4, fa4, fa2
.l207_10:
    lui a0, %hi(.l207_11)
    fld fa2, %lo(.l207_11)(a0)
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
    bnez a0, .l207_12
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
.l207_12:
    fmul.d fa0, fa5, fa4
    ret
    .section .rodata
    .balign 8
.l207_3:
    .quad 0x3c30000000000000
.l207_4:
    .quad 0x5f30000000000000
.l207_6:
    .quad 0x1a70000000000000
.l207_7:
    .quad 0x6570000000000000
.l207_9:
    .quad 0x26f0000000000000
.l207_11:
    .quad 0x41a0000002000000
    .balign 4

hypot.ilp32:
    fmvp.d.x fa3, a0, a1
    fabs.d fa5, fa3
    fli.d fa4, inf
    feq.d a0, fa5, fa4
    bnez a0, .l208_0
    fmvp.d.x fa1, a2, a3
    fabs.d fa2, fa1
    fli.d fa0, inf
    feq.d a0, fa2, fa0
    bnez a0, .l208_0
    feq.d a0, fa1, fa1
    feq.d a1, fa3, fa3
    and a0, a1, a0
    beqz a0, .l208_1
    flt.d a0, fa5, fa2
    fmv.d fa3, fa2
    fmv.d fa4, fa5
    bnez a0, .l208_2
    fmv.d fa3, fa5
    fmv.d fa4, fa2
.l208_2:
    lui a0, %hi(.l208_3)
    fld fa1, %lo(.l208_3)(a0)
    fmul.d fa1, fa3, fa1
    fle.d a0, fa4, fa1
    bnez a0, .l208_1
    lui a0, %hi(.l208_4)
    fld fa5, %lo(.l208_4)(a0)
    flt.d a0, fa5, fa3
    beqz a0, .l208_5
    lui a0, %hi(.l208_6)
    fld fa2, %lo(.l208_6)(a0)
    lui a0, %hi(.l208_7)
    fld fa5, %lo(.l208_7)(a0)
    j .l208_8
.l208_1:
    fadd.d fa4, fa5, fa2
    j .l208_0
.l208_5:
    lui a0, %hi(.l208_9)
    fld fa5, %lo(.l208_9)(a0)
    flt.d a0, fa4, fa5
    fli.d fa5, 1.0
    beqz a0, .l208_10
    lui a0, %hi(.l208_7)
    fld fa2, %lo(.l208_7)(a0)
    lui a0, %hi(.l208_6)
    fld fa5, %lo(.l208_6)(a0)
.l208_8:
    fmul.d fa3, fa3, fa2
    fmul.d fa4, fa4, fa2
.l208_10:
    lui a0, %hi(.l208_11)
    fld fa2, %lo(.l208_11)(a0)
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
    bnez a0, .l208_12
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
.l208_12:
    fmul.d fa4, fa5, fa4
.l208_0:
    fmv.x.w a0, fa4
    fmvh.x.d a1, fa4
    ret
    .section .rodata
    .balign 8
.l208_3:
    .quad 0x3c30000000000000
.l208_4:
    .quad 0x5f30000000000000
.l208_6:
    .quad 0x1a70000000000000
.l208_7:
    .quad 0x6570000000000000
.l208_9:
    .quad 0x26f0000000000000
.l208_11:
    .quad 0x41a0000002000000
    .balign 4

hypotf:
    fcvt.d.s fa5, fa0
    fabs.d fa4, fa5
    fli.d fa3, inf
    feq.d a0, fa4, fa3
    fli.s fa0, inf
    beqz a0, .l209_0
.l209_1:
    ret
.l209_0:
    fcvt.d.s fa4, fa1
    fabs.d fa2, fa4
    feq.d a0, fa2, fa3
    bnez a0, .l209_1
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
    bnez a0, .l210_0
    fmv.w.x fa3, a1
    fcvt.d.s fa3, fa3
    fabs.d fa1, fa3
    feq.d a0, fa1, fa2
    bnez a0, .l210_0
    fmul.d fa5, fa4, fa4
    fmul.d fa4, fa3, fa3
    fadd.d fa5, fa5, fa4
    fsqrt.d fa5, fa5
    fcvt.s.d fa5, fa5
.l210_0:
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
    beqz a0, .l211_0
    fabs.d fa5, fs0
    fli.d fa4, inf
    feq.d a0, fa5, fa4
    fli.d fa0, nan
    bnez a0, .l211_1
    fcvt.d.w fa4, zero
    feq.d a0, fa1, fa4
    bnez a0, .l211_1
    fabs.d fa4, fa1
    fli.d fa3, inf
    flt.d a0, fa4, fa3
    beqz a0, .l211_2
    fmvh.x.d a3, fa5
    fmvh.x.d a4, fa4
    fmv.x.w a2, fa4
    beq a4, a3, .l211_3
    sltu a0, a3, a4
    beqz a0, .l211_4
    j .l211_2
.l211_3:
    fmv.x.w a0, fa5
    sltu a0, a0, a2
    bnez a0, .l211_2
.l211_4:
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
    beq t2, a5, .l211_5
    srli t1, t2, 20
    snez t1, t1
.l211_5:
    seqz s0, a7
    add a3, a3, t0
    bnez t1, .l211_6
    lui t0, 256
    addi t0, t0, -1
.l211_7:
    srli t1, a0, 31
    slli a1, a1, 1
    or a1, a1, t1
    slli a0, a0, 1
    seqz t1, a0
    sub t1, a1, t1
    beq t1, t0, .l211_8
    sltu t1, t1, t0
    j .l211_9
.l211_8:
    snez t1, a0
.l211_9:
    addi a3, a3, -1
    bnez t1, .l211_7
.l211_6:
    and a5, a4, a5
    add s0, a7, s0
    beqz a7, .l211_10
    or a4, a5, a6
    j .l211_11
.l211_10:
    srli a4, a2, 31
    slli a6, a5, 1
    or a4, a6, a4
    slli a2, a2, 1
    srli a6, a5, 19
    addi s0, s0, -1
    mv a5, a4
    beqz a6, .l211_10
.l211_11:
    bge a3, s0, .l211_12
.l211_2:
    fmv.d fa0, fs0
    j .l211_1
.l211_12:
    beq a1, a4, .l211_13
    sltu a5, a1, a4
    j .l211_14
.l211_13:
    sltu a5, a0, a2
.l211_14:
    addi a5, a5, -1
    and a6, a5, a4
    and a5, a5, a2
    sltu a7, a0, a5
    sub a1, a1, a6
    sub a1, a1, a7
    sub a0, a0, a5
    beq s0, a3, .l211_15
    sub a3, s0, a3
.l211_16:
    srli a5, a0, 31
    slli a1, a1, 1
    or a1, a1, a5
    slli a0, a0, 1
    beq a1, a4, .l211_17
    sltu a5, a1, a4
    j .l211_18
.l211_17:
    sltu a5, a0, a2
.l211_18:
    addi a5, a5, -1
    and a6, a5, a4
    and a5, a5, a2
    sltu a7, a0, a5
    sub a1, a1, a6
    sub a1, a1, a7
    addi a3, a3, 1
    sub a0, a0, a5
    bnez a3, .l211_16
.l211_15:
    call __floatundidf
    addi a0, s0, -1075
    call scalbn
    fli.d fa5, 1.0
    fsgnj.d fa5, fa5, fs0
    fmul.d fa0, fa5, fa0
.l211_1:
    lw ra, 12(sp)
    lw s0, 8(sp)
    fld fs0, 0(sp)
    addi sp, sp, 16
    ret
.l211_0:
    fadd.d fa0, fs0, fa1
    j .l211_1

fmod.ilp32:
    fmvp.d.x fa1, a0, a1
    fmvp.d.x fa3, a2, a3
    feq.d a0, fa3, fa3
    feq.d a1, fa1, fa1
    and a0, a1, a0
    beqz a0, .l212_0
    fabs.d fa4, fa1
    fli.d fa5, inf
    feq.d a0, fa4, fa5
    fli.d fa5, nan
    bnez a0, .l212_1
    fcvt.d.w fa2, zero
    feq.d a0, fa3, fa2
    bnez a0, .l212_1
    fabs.d fa5, fa3
    fli.d fa3, inf
    flt.d a0, fa5, fa3
    beqz a0, .l212_2
    fmvh.x.d a3, fa4
    fmvh.x.d a4, fa5
    fmv.x.w a2, fa5
    beq a4, a3, .l212_3
    sltu a0, a3, a4
    bnez a0, .l212_2
.l212_4:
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
    beq t2, a5, .l212_5
    srli t1, t2, 20
    snez t1, t1
.l212_5:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    seqz s0, a7
    add a3, a3, t0
    bnez t1, .l212_6
    lui t0, 256
    addi t0, t0, -1
.l212_7:
    srli t1, a0, 31
    slli a1, a1, 1
    or a1, a1, t1
    slli a0, a0, 1
    seqz t1, a0
    sub t1, a1, t1
    beq t1, t0, .l212_8
    sltu t1, t1, t0
    j .l212_9
.l212_8:
    snez t1, a0
.l212_9:
    addi a3, a3, -1
    bnez t1, .l212_7
.l212_6:
    and a5, a4, a5
    add s0, a7, s0
    beqz a7, .l212_10
    or a4, a5, a6
    j .l212_11
.l212_10:
    srli a4, a2, 31
    slli a6, a5, 1
    or a4, a6, a4
    slli a2, a2, 1
    srli a6, a5, 19
    addi s0, s0, -1
    mv a5, a4
    beqz a6, .l212_10
.l212_11:
    bge a3, s0, .l212_12
    fmv.d fa5, fa1
    j .l212_13
.l212_3:
    fmv.x.w a0, fa4
    sltu a0, a0, a2
    beqz a0, .l212_4
.l212_2:
    fmv.d fa5, fa1
    j .l212_1
.l212_12:
    beq a1, a4, .l212_14
    sltu a5, a1, a4
    j .l212_15
.l212_14:
    sltu a5, a0, a2
.l212_15:
    addi a5, a5, -1
    and a6, a5, a4
    and a5, a5, a2
    sltu a7, a0, a5
    sub a1, a1, a6
    sub a1, a1, a7
    sub a0, a0, a5
    fsd fa1, 0(sp)
    beq s0, a3, .l212_16
    sub a3, s0, a3
.l212_17:
    srli a5, a0, 31
    slli a1, a1, 1
    or a1, a1, a5
    slli a0, a0, 1
    beq a1, a4, .l212_18
    sltu a5, a1, a4
    j .l212_19
.l212_18:
    sltu a5, a0, a2
.l212_19:
    addi a5, a5, -1
    and a6, a5, a4
    and a5, a5, a2
    sltu a7, a0, a5
    sub a1, a1, a6
    sub a1, a1, a7
    addi a3, a3, 1
    sub a0, a0, a5
    bnez a3, .l212_17
.l212_16:
    call __floatundidf
    addi a2, s0, -1075
    call scalbn
    fmvp.d.x fa5, a0, a1
    fli.d fa4, 1.0
    fld fa3, 0(sp)
    fsgnj.d fa4, fa4, fa3
    fmul.d fa5, fa4, fa5
.l212_13:
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
.l212_1:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
.l212_0:
    fadd.d fa5, fa1, fa3
    j .l212_1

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
    beqz a0, .l213_0
    li a0, 0
    fabs.d fa5, fs1
    fli.d fa4, inf
    feq.d a1, fa5, fa4
    fli.d fa0, nan
    bnez a1, .l213_1
    fcvt.d.w fa4, zero
    feq.d a1, fs0, fa4
    bnez a1, .l213_1
    fabs.d fa4, fs0
    fli.d fa3, inf
    flt.d a0, fa4, fa3
    beqz a0, .l213_2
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
    beq t1, a1, .l213_3
    srli t0, t1, 20
    snez t0, t0
.l213_3:
    seqz s2, a7
    add a4, a4, a2
    bnez t0, .l213_4
    lui a2, 256
    addi a2, a2, -1
.l213_5:
    srli t0, a5, 31
    slli a6, a6, 1
    or a6, a6, t0
    slli a5, a5, 1
    seqz t0, a5
    sub t0, a6, t0
    beq t0, a2, .l213_6
    sltu t0, t0, a2
    j .l213_7
.l213_6:
    snez t0, a5
.l213_7:
    addi a4, a4, -1
    bnez t0, .l213_5
.l213_4:
    fmv.x.w a2, fa4
    and a0, a0, a1
    add s2, a7, s2
    beqz a7, .l213_8
    or a3, a0, a3
    j .l213_9
.l213_8:
    srli a1, a2, 31
    slli a3, a0, 1
    or a3, a3, a1
    slli a2, a2, 1
    srli a1, a0, 19
    addi s2, s2, -1
    mv a0, a3
    beqz a1, .l213_8
.l213_9:
    bge a4, s2, .l213_10
    fadd.d fa3, fa5, fa5
    flt.d a1, fa4, fa3
    li a0, 0
    beqz a1, .l213_2
    addi a4, a4, 1
    blt a4, s2, .l213_2
    fli.d fa3, 1.0
    fsgnj.d fa3, fa3, fs1
    fsub.d fa5, fa5, fa4
    fmul.d fa0, fa3, fa5
    li a0, 1
    j .l213_1
.l213_2:
    fmv.d fa0, fs1
    j .l213_1
.l213_10:
    beq a6, a3, .l213_11
    sltu a0, a6, a3
    j .l213_12
.l213_11:
    sltu a0, a5, a2
.l213_12:
    xori a7, a0, 1
    neg a0, a7
    and a1, a0, a3
    and a0, a0, a2
    sltu t0, a5, a0
    sub a1, a6, a1
    sub a1, a1, t0
    sub a0, a5, a0
    bne s2, a4, .l213_13
    mv a5, a7
    j .l213_14
.l213_13:
    beq a6, a3, .l213_15
    sltu a5, a6, a3
    j .l213_16
.l213_15:
    sltu a5, a5, a2
.l213_16:
    li a6, 0
    xori a5, a5, 1
    sub a4, s2, a4
.l213_17:
    srli a7, a0, 31
    slli a1, a1, 1
    or a1, a1, a7
    slli a0, a0, 1
    beq a1, a3, .l213_18
    sltu a7, a1, a3
    j .l213_19
.l213_18:
    sltu a7, a0, a2
.l213_19:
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
    bnez a4, .l213_17
.l213_14:
    srli a4, a0, 31
    slli a6, a1, 1
    or a4, a6, a4
    slli t0, a0, 1
    beq a4, a3, .l213_20
    sltu a6, a3, a4
    j .l213_21
.l213_20:
    sltu a6, a2, t0
.l213_21:
    xor t0, t0, a2
    xor a4, a4, a3
    or a4, t0, a4
    seqz a4, a4
    and a4, a4, a7
    or s3, a6, a4
    beqz s3, .l213_22
    sltu a4, a2, a0
    sub a1, a3, a1
    sub a1, a1, a4
    sub a0, a2, a0
.l213_22:
    add s4, a5, s3
    call __floatundidf
    addi a0, s2, -1075
    call scalbn
    fli.d fa5, 1.0
    fsgnj.d fa5, fa5, fs1
    beqz s3, .l213_23
    fneg.d fa0, fa0
.l213_23:
    fmul.d fa0, fa5, fa0
    andi a0, s4, 7
.l213_1:
    srli s1, s1, 31
    fmvh.x.d a1, fs0
    srli a1, a1, 31
    beq s1, a1, .l213_24
    neg a0, a0
.l213_24:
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
.l213_0:
    fadd.d fa0, fs1, fs0
    j .l213_1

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
    beqz a0, .l214_0
    fabs.d fa5, fa1
    fli.d fa4, inf
    feq.d a0, fa5, fa4
    fli.d fa4, nan
    bnez a0, .l214_1
    fcvt.d.w fa3, zero
    feq.d a0, fa2, fa3
    bnez a0, .l214_1
    fabs.d fa4, fa2
    fli.d fa3, inf
    flt.d a0, fa4, fa3
    beqz a0, .l214_2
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
    beq t1, a1, .l214_3
    srli t0, t1, 20
    snez t0, t0
.l214_3:
    seqz s2, a7
    add a4, a4, a2
    bnez t0, .l214_4
    lui a2, 256
    addi a2, a2, -1
.l214_5:
    srli t0, a5, 31
    slli a6, a6, 1
    or a6, a6, t0
    slli a5, a5, 1
    seqz t0, a5
    sub t0, a6, t0
    beq t0, a2, .l214_6
    sltu t0, t0, a2
    j .l214_7
.l214_6:
    snez t0, a5
.l214_7:
    addi a4, a4, -1
    bnez t0, .l214_5
.l214_4:
    fmv.x.w a2, fa4
    and a0, a0, a1
    add s2, a7, s2
    beqz a7, .l214_8
    or a3, a0, a3
    j .l214_9
.l214_8:
    srli a1, a2, 31
    slli a3, a0, 1
    or a3, a3, a1
    slli a2, a2, 1
    srli a1, a0, 19
    addi s2, s2, -1
    mv a0, a3
    beqz a1, .l214_8
.l214_9:
    bge a4, s2, .l214_10
    fadd.d fa3, fa5, fa5
    flt.d a0, fa4, fa3
    li a2, 0
    beqz a0, .l214_11
    addi a4, a4, 1
    blt a4, s2, .l214_11
    fli.d fa3, 1.0
    fsgnj.d fa3, fa3, fa1
    fsub.d fa5, fa5, fa4
    fmul.d fa4, fa3, fa5
    li a2, 1
    j .l214_1
.l214_2:
    li a2, 0
.l214_11:
    fmv.d fa4, fa1
    j .l214_1
.l214_10:
    beq a6, a3, .l214_12
    sltu a0, a6, a3
    j .l214_13
.l214_12:
    sltu a0, a5, a2
.l214_13:
    xori a7, a0, 1
    neg a0, a7
    and a1, a0, a3
    and a0, a0, a2
    sltu t0, a5, a0
    sub a1, a6, a1
    sub a1, a1, t0
    sub a0, a5, a0
    bne s2, a4, .l214_14
    mv a5, a7
    j .l214_15
.l214_14:
    beq a6, a3, .l214_16
    sltu a5, a6, a3
    j .l214_17
.l214_16:
    sltu a5, a5, a2
.l214_17:
    li a6, 0
    xori a5, a5, 1
    sub a4, s2, a4
.l214_18:
    srli a7, a0, 31
    slli a1, a1, 1
    or a1, a1, a7
    slli a0, a0, 1
    beq a1, a3, .l214_19
    sltu a7, a1, a3
    j .l214_20
.l214_19:
    sltu a7, a0, a2
.l214_20:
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
    bnez a4, .l214_18
.l214_15:
    srli a4, a0, 31
    slli a6, a1, 1
    or a4, a6, a4
    slli t0, a0, 1
    beq a4, a3, .l214_21
    sltu a6, a3, a4
    j .l214_22
.l214_21:
    sltu a6, a2, t0
.l214_22:
    xor t0, t0, a2
    xor a4, a4, a3
    or a4, t0, a4
    seqz a4, a4
    and a4, a4, a7
    or s3, a6, a4
    fsd fa2, 16(sp)
    fsd fa1, 8(sp)
    beqz s3, .l214_23
    sltu a4, a2, a0
    sub a1, a3, a1
    sub a1, a1, a4
    sub a0, a2, a0
.l214_23:
    add s4, a5, s3
    call __floatundidf
    addi a2, s2, -1075
    call scalbn
    fmvp.d.x fa5, a0, a1
    fli.d fa4, 1.0
    fld fa3, 8(sp)
    fsgnj.d fa4, fa4, fa3
    beqz s3, .l214_24
    fneg.d fa5, fa5
.l214_24:
    fld fa2, 16(sp)
    fmul.d fa4, fa4, fa5
    andi a2, s4, 7
.l214_1:
    srli s1, s1, 31
    fmvh.x.d a0, fa2
    srli a0, a0, 31
    beq s1, a0, .l214_25
    neg a2, a2
.l214_25:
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
.l214_0:
    fadd.d fa4, fa1, fa2
    j .l214_1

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
    beqz a1, .l219_0
.l219_1:
    ret
.l219_0:
    fabs.d fa5, fa0
    fli.d fa4, inf
    flt.d a1, fa5, fa4
    beqz a1, .l219_1
    fli.d fa4, min
    flt.d a1, fa5, fa4
    bnez a1, .l219_2
    li a1, -1022
    j .l219_3
.l219_2:
    lui a1, %hi(.l219_4)
    fld fa5, %lo(.l219_4)(a1)
    fmul.d fa0, fa0, fa5
    li a1, -1076
.l219_3:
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
.l219_4:
    .quad 0x4350000000000000
    .balign 4

frexp.ilp32:
    fmvp.d.x fa5, a0, a1
    fcvt.d.w fa4, zero
    feq.d a0, fa5, fa4
    sw zero, 0(a2)
    bnez a0, .l220_0
    fabs.d fa4, fa5
    fli.d fa3, inf
    flt.d a0, fa4, fa3
    beqz a0, .l220_0
    fli.d fa3, min
    flt.d a0, fa4, fa3
    bnez a0, .l220_1
    li a0, -1022
    j .l220_2
.l220_1:
    lui a0, %hi(.l220_3)
    fld fa4, %lo(.l220_3)(a0)
    fmul.d fa5, fa5, fa4
    li a0, -1076
.l220_2:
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
.l220_0:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
    .section .rodata
    .balign 8
.l220_3:
    .quad 0x4350000000000000
    .balign 4

frexpf:
    fmv.w.x fa5, zero
    feq.s a1, fa0, fa5
    sw zero, 0(a0)
    beqz a1, .l221_0
.l221_1:
    ret
.l221_0:
    fcvt.d.s fa5, fa0
    fabs.d fa4, fa5
    fli.d fa3, inf
    flt.d a1, fa4, fa3
    beqz a1, .l221_1
    fli.d fa3, min
    flt.d a1, fa4, fa3
    bnez a1, .l221_2
    li a1, -1022
    j .l221_3
.l221_2:
    lui a1, %hi(.l221_4)
    fld fa4, %lo(.l221_4)(a1)
    fmul.d fa5, fa5, fa4
    li a1, -1076
.l221_3:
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
.l221_4:
    .quad 0x4350000000000000
    .balign 4

frexpf.ilp32:
    fmv.w.x fa4, a0
    fmv.w.x fa5, zero
    feq.s a0, fa4, fa5
    sw zero, 0(a1)
    bnez a0, .l222_0
    fcvt.d.s fa5, fa4
    fabs.d fa3, fa5
    fli.d fa2, inf
    flt.d a0, fa3, fa2
    beqz a0, .l222_0
    fli.d fa4, min
    flt.d a0, fa3, fa4
    bnez a0, .l222_1
    li a0, -1022
    j .l222_2
.l222_1:
    lui a0, %hi(.l222_3)
    fld fa4, %lo(.l222_3)(a0)
    fmul.d fa5, fa5, fa4
    li a0, -1076
.l222_2:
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
.l222_0:
    fmv.x.w a0, fa4
    ret
    .section .rodata
    .balign 8
.l222_3:
    .quad 0x4350000000000000
    .balign 4

ilogb:
    fcvt.d.w fa5, zero
    feq.d a1, fa0, fa5
    lui a0, 524288
    beqz a1, .l223_0
    addi a0, a0, 1
    ret
.l223_0:
    fabs.d fa5, fa0
    fli.d fa4, inf
    flt.d a1, fa5, fa4
    beqz a1, .l223_1
    fli.d fa4, min
    flt.d a0, fa5, fa4
    beqz a0, .l223_2
    lui a1, %hi(.l223_3)
    fld fa5, %lo(.l223_3)(a1)
    fmul.d fa0, fa0, fa5
.l223_2:
    fmvh.x.d a1, fa0
    slli a1, a1, 1
    srli a1, a1, 21
    li a2, -1077
    bnez a0, .l223_4
    li a2, -1023
.l223_4:
    add a0, a2, a1
    ret
.l223_1:
    addi a0, a0, -1
    ret
    .section .rodata
    .balign 8
.l223_3:
    .quad 0x4350000000000000
    .balign 4

ilogb.ilp32:
    fmvp.d.x fa5, a0, a1
    fcvt.d.w fa4, zero
    feq.d a1, fa5, fa4
    lui a0, 524288
    beqz a1, .l224_0
    addi a0, a0, 1
    ret
.l224_0:
    fabs.d fa4, fa5
    fli.d fa3, inf
    flt.d a1, fa4, fa3
    beqz a1, .l224_1
    fli.d fa3, min
    flt.d a0, fa4, fa3
    beqz a0, .l224_2
    lui a1, %hi(.l224_3)
    fld fa4, %lo(.l224_3)(a1)
    fmul.d fa5, fa5, fa4
.l224_2:
    fmvh.x.d a1, fa5
    slli a1, a1, 1
    srli a1, a1, 21
    li a2, -1077
    bnez a0, .l224_4
    li a2, -1023
.l224_4:
    add a0, a2, a1
    ret
.l224_1:
    addi a0, a0, -1
    ret
    .section .rodata
    .balign 8
.l224_3:
    .quad 0x4350000000000000
    .balign 4

ilogbf:
    fmv.w.x fa5, zero
    feq.s a1, fa0, fa5
    lui a0, 524288
    beqz a1, .l225_0
    addi a0, a0, 1
    ret
.l225_0:
    fcvt.d.s fa5, fa0
    fabs.d fa4, fa5
    fli.d fa3, inf
    flt.d a1, fa4, fa3
    beqz a1, .l225_1
    fli.d fa3, min
    flt.d a0, fa4, fa3
    beqz a0, .l225_2
    lui a1, %hi(.l225_3)
    fld fa4, %lo(.l225_3)(a1)
    fmul.d fa5, fa5, fa4
.l225_2:
    fmvh.x.d a1, fa5
    slli a1, a1, 1
    srli a1, a1, 21
    li a2, -1077
    bnez a0, .l225_4
    li a2, -1023
.l225_4:
    add a0, a1, a2
    ret
.l225_1:
    addi a0, a0, -1
    ret
    .section .rodata
    .balign 8
.l225_3:
    .quad 0x4350000000000000
    .balign 4

ilogbf.ilp32:
    fmv.w.x fa5, a0
    fmv.w.x fa4, zero
    feq.s a1, fa5, fa4
    lui a0, 524288
    beqz a1, .l226_0
    addi a0, a0, 1
    ret
.l226_0:
    fcvt.d.s fa5, fa5
    fabs.d fa4, fa5
    fli.d fa3, inf
    flt.d a1, fa4, fa3
    beqz a1, .l226_1
    fli.d fa3, min
    flt.d a0, fa4, fa3
    beqz a0, .l226_2
    lui a1, %hi(.l226_3)
    fld fa4, %lo(.l226_3)(a1)
    fmul.d fa5, fa5, fa4
.l226_2:
    fmvh.x.d a1, fa5
    slli a1, a1, 1
    srli a1, a1, 21
    li a2, -1077
    bnez a0, .l226_4
    li a2, -1023
.l226_4:
    add a0, a1, a2
    ret
.l226_1:
    addi a0, a0, -1
    ret
    .section .rodata
    .balign 8
.l226_3:
    .quad 0x4350000000000000
    .balign 4

logb:
    fcvt.d.w fa5, zero
    feq.d a0, fa0, fa5
    fli.d fa4, inf
    beqz a0, .l227_0
    fneg.d fa0, fa4
    ret
.l227_0:
    fabs.d fa5, fa0
    flt.d a0, fa5, fa4
    beqz a0, .l227_1
    fli.d fa4, min
    flt.d a0, fa5, fa4
    beqz a0, .l227_2
    lui a1, %hi(.l227_3)
    fld fa5, %lo(.l227_3)(a1)
    fmul.d fa0, fa0, fa5
.l227_2:
    fmvh.x.d a1, fa0
    slli a1, a1, 1
    srli a1, a1, 21
    li a2, -1077
    bnez a0, .l227_4
    li a2, -1023
.l227_4:
    add a1, a1, a2
    fcvt.d.w fa0, a1
    ret
.l227_1:
    fmul.d fa0, fa0, fa0
    ret
    .section .rodata
    .balign 8
.l227_3:
    .quad 0x4350000000000000
    .balign 4

logb.ilp32:
    fmvp.d.x fa5, a0, a1
    fcvt.d.w fa4, zero
    feq.d a0, fa5, fa4
    fli.d fa3, inf
    beqz a0, .l228_0
    fneg.d fa5, fa3
    j .l228_1
.l228_0:
    fabs.d fa4, fa5
    flt.d a0, fa4, fa3
    beqz a0, .l228_2
    fli.d fa3, min
    flt.d a0, fa4, fa3
    beqz a0, .l228_3
    lui a1, %hi(.l228_4)
    fld fa4, %lo(.l228_4)(a1)
    fmul.d fa5, fa5, fa4
.l228_3:
    fmvh.x.d a1, fa5
    slli a1, a1, 1
    srli a1, a1, 21
    li a2, -1077
    bnez a0, .l228_5
    li a2, -1023
.l228_5:
    add a1, a1, a2
    fcvt.d.w fa5, a1
    j .l228_1
.l228_2:
    fmul.d fa5, fa5, fa5
.l228_1:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
    .section .rodata
    .balign 8
.l228_4:
    .quad 0x4350000000000000
    .balign 4

logbf:
    fmv.w.x fa5, zero
    feq.s a0, fa0, fa5
    fli.d fa4, inf
    beqz a0, .l229_0
    fneg.d fa5, fa4
    j .l229_1
.l229_0:
    fcvt.d.s fa5, fa0
    fabs.d fa3, fa5
    flt.d a0, fa3, fa4
    beqz a0, .l229_2
    fli.d fa4, min
    flt.d a0, fa3, fa4
    beqz a0, .l229_3
    lui a1, %hi(.l229_4)
    fld fa4, %lo(.l229_4)(a1)
    fmul.d fa5, fa5, fa4
.l229_3:
    fmvh.x.d a1, fa5
    slli a1, a1, 1
    srli a1, a1, 21
    li a2, -1077
    bnez a0, .l229_5
    li a2, -1023
.l229_5:
    add a1, a1, a2
    fcvt.d.w fa5, a1
    j .l229_1
.l229_2:
    fmul.d fa5, fa5, fa5
.l229_1:
    fcvt.s.d fa0, fa5
    ret
    .section .rodata
    .balign 8
.l229_4:
    .quad 0x4350000000000000
    .balign 4

logbf.ilp32:
    fmv.w.x fa5, a0
    fmv.w.x fa4, zero
    feq.s a0, fa5, fa4
    fli.d fa4, inf
    beqz a0, .l230_0
    fneg.d fa5, fa4
    j .l230_1
.l230_0:
    fcvt.d.s fa5, fa5
    fabs.d fa3, fa5
    flt.d a0, fa3, fa4
    beqz a0, .l230_2
    fli.d fa4, min
    flt.d a0, fa3, fa4
    beqz a0, .l230_3
    lui a1, %hi(.l230_4)
    fld fa4, %lo(.l230_4)(a1)
    fmul.d fa5, fa5, fa4
.l230_3:
    fmvh.x.d a1, fa5
    slli a1, a1, 1
    srli a1, a1, 21
    li a2, -1077
    bnez a0, .l230_5
    li a2, -1023
.l230_5:
    add a1, a1, a2
    fcvt.d.w fa5, a1
    j .l230_1
.l230_2:
    fmul.d fa5, fa5, fa5
.l230_1:
    fcvt.s.d fa5, fa5
    fmv.x.w a0, fa5
    ret
    .section .rodata
    .balign 8
.l230_4:
    .quad 0x4350000000000000
    .balign 4

modf:
    lui a1, %hi(.l231_0)
    fld fa4, %lo(.l231_0)(a1)
    fabs.d fa5, fa0
    flt.d a1, fa5, fa4
    bnez a1, .l231_1
    fmv.d fa4, fa0
    j .l231_2
.l231_1:
    fround.d fa4, fa0, rtz
.l231_2:
    feq.d a1, fa0, fa0
    fsd fa4, 0(a0)
    beqz a1, .l231_3
    fli.d fa3, inf
    feq.d a0, fa5, fa3
    beqz a0, .l231_4
    fcvt.d.w fa5, zero
    fsgnj.d fa0, fa5, fa0
    ret
.l231_4:
    fsub.d fa5, fa0, fa4
    fsgnj.d fa0, fa5, fa0
.l231_3:
    ret
    .section .rodata
    .balign 8
.l231_0:
    .quad 0x4330000000000000
    .balign 4

modf.ilp32:
    lui a3, %hi(.l232_0)
    fld fa3, %lo(.l232_0)(a3)
    fmvp.d.x fa5, a0, a1
    fabs.d fa4, fa5
    flt.d a0, fa4, fa3
    bnez a0, .l232_1
    fmv.d fa3, fa5
    j .l232_2
.l232_1:
    fround.d fa3, fa5, rtz
.l232_2:
    feq.d a0, fa5, fa5
    fsd fa3, 0(a2)
    beqz a0, .l232_3
    fli.d fa2, inf
    feq.d a0, fa4, fa2
    beqz a0, .l232_4
    fcvt.d.w fa4, zero
    j .l232_5
.l232_4:
    fsub.d fa4, fa5, fa3
.l232_5:
    fsgnj.d fa5, fa4, fa5
.l232_3:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
    .section .rodata
    .balign 8
.l232_0:
    .quad 0x4330000000000000
    .balign 4

modff:
    lui a1, %hi(.l233_0)
    fld fa4, %lo(.l233_0)(a1)
    fcvt.d.s fa5, fa0
    fabs.d fa3, fa5
    flt.d a1, fa3, fa4
    bnez a1, .l233_1
    fmv.d fa4, fa5
    j .l233_2
.l233_1:
    fround.d fa4, fa5, rtz
.l233_2:
    feq.s a1, fa0, fa0
    beqz a1, .l233_3
    fli.d fa2, inf
    feq.d a1, fa3, fa2
    beqz a1, .l233_4
    fcvt.d.w fa3, zero
    j .l233_5
.l233_4:
    fsub.d fa3, fa5, fa4
.l233_5:
    fsgnj.d fa5, fa3, fa5
.l233_3:
    fcvt.s.d fa0, fa5
    fcvt.s.d fa5, fa4
    fsw fa5, 0(a0)
    ret
    .section .rodata
    .balign 8
.l233_0:
    .quad 0x4330000000000000
    .balign 4

modff.ilp32:
    lui a2, %hi(.l234_0)
    fld fa4, %lo(.l234_0)(a2)
    fmv.w.x fa2, a0
    fcvt.d.s fa5, fa2
    fabs.d fa3, fa5
    flt.d a0, fa3, fa4
    bnez a0, .l234_1
    fmv.d fa4, fa5
    j .l234_2
.l234_1:
    fround.d fa4, fa5, rtz
.l234_2:
    feq.s a0, fa2, fa2
    beqz a0, .l234_3
    fli.d fa2, inf
    feq.d a0, fa3, fa2
    beqz a0, .l234_4
    fcvt.d.w fa3, zero
    j .l234_5
.l234_4:
    fsub.d fa3, fa5, fa4
.l234_5:
    fsgnj.d fa5, fa3, fa5
.l234_3:
    fcvt.s.d fa5, fa5
    fcvt.s.d fa4, fa4
    fmv.x.w a0, fa5
    fsw fa4, 0(a1)
    ret
    .section .rodata
    .balign 8
.l234_0:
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
    beqz a0, .l239_0
    flt.d a0, fa1, fa5
    beqz a0, .l239_1
    fsub.d fa0, fa5, fa1
.l239_1:
    ret
.l239_0:
    fadd.d fa0, fa5, fa1
    ret

fdim.ilp32:
    fmvp.d.x fa4, a0, a1
    fmvp.d.x fa3, a2, a3
    feq.d a0, fa3, fa3
    feq.d a1, fa4, fa4
    and a0, a1, a0
    fcvt.d.w fa5, zero
    beqz a0, .l240_0
    flt.d a0, fa3, fa4
    beqz a0, .l240_1
    fsub.d fa5, fa4, fa3
    j .l240_1
.l240_0:
    fadd.d fa5, fa4, fa3
.l240_1:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret

fdimf:
    feq.s a0, fa1, fa1
    feq.s a1, fa0, fa0
    and a0, a1, a0
    beqz a0, .l241_0
    flt.s a0, fa1, fa0
    bnez a0, .l241_1
    fmv.w.x fa0, zero
    ret
.l241_0:
    fadd.s fa0, fa0, fa1
    ret
.l241_1:
    fsub.s fa0, fa0, fa1
    ret

fdimf.ilp32:
    fmv.w.x fa5, a0
    fmv.w.x fa4, a1
    feq.s a0, fa4, fa4
    feq.s a1, fa5, fa5
    and a0, a1, a0
    beqz a0, .l242_0
    flt.s a0, fa4, fa5
    bnez a0, .l242_1
    fmv.w.x fa5, zero
    j .l242_2
.l242_0:
    fadd.s fa5, fa5, fa4
    j .l242_2
.l242_1:
    fsub.s fa5, fa5, fa4
.l242_2:
    fmv.x.w a0, fa5
    ret

nextafter:
    feq.d a0, fa1, fa1
    feq.d a1, fa0, fa0
    and a0, a1, a0
    beqz a0, .l243_0
    feq.d a0, fa0, fa1
    beqz a0, .l243_1
.l243_2:
    fmv.d fa0, fa1
    ret
.l243_1:
    fcvt.d.w fa5, zero
    feq.d a0, fa0, fa5
    beqz a0, .l243_3
    lui a0, %hi(.l243_4)
    fld fa5, %lo(.l243_4)(a0)
    fsgnj.d fa0, fa5, fa1
    ret
.l243_3:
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
    j .l243_2
.l243_0:
    fadd.d fa1, fa0, fa1
    j .l243_2
    .section .rodata
    .balign 8
.l243_4:
    .quad 0x0000000000000001
    .balign 4

nextafter.ilp32:
    fmvp.d.x fa4, a0, a1
    fmvp.d.x fa5, a2, a3
    feq.d a0, fa5, fa5
    feq.d a1, fa4, fa4
    and a0, a1, a0
    beqz a0, .l244_0
    feq.d a0, fa4, fa5
    bnez a0, .l244_1
    fcvt.d.w fa3, zero
    feq.d a0, fa4, fa3
    beqz a0, .l244_2
    lui a0, %hi(.l244_3)
    fld fa4, %lo(.l244_3)(a0)
    fsgnj.d fa5, fa4, fa5
    j .l244_1
.l244_2:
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
.l244_1:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
.l244_0:
    fadd.d fa5, fa4, fa5
    j .l244_1
    .section .rodata
    .balign 8
.l244_3:
    .quad 0x0000000000000001
    .balign 4

nextafterf:
    feq.s a0, fa1, fa1
    feq.s a1, fa0, fa0
    and a0, a1, a0
    beqz a0, .l245_0
    feq.s a0, fa0, fa1
    beqz a0, .l245_1
.l245_2:
    fmv.s fa0, fa1
    ret
.l245_1:
    fmv.w.x fa5, zero
    feq.s a0, fa0, fa5
    beqz a0, .l245_3
    li a0, 1
    fmv.w.x fa5, a0
    fsgnj.s fa0, fa5, fa1
    ret
.l245_3:
    fmv.x.w a0, fa0
    flt.s a1, fa0, fa1
    flt.s a2, fa5, fa0
    xor a1, a2, a1
    neg a1, a1
    ori a1, a1, 1
    add a0, a1, a0
    fmv.w.x fa1, a0
    j .l245_2
.l245_0:
    fadd.s fa1, fa0, fa1
    j .l245_2

nextafterf.ilp32:
    fmv.w.x fa4, a0
    fmv.w.x fa5, a1
    feq.s a0, fa5, fa5
    feq.s a1, fa4, fa4
    and a0, a1, a0
    beqz a0, .l246_0
    feq.s a0, fa4, fa5
    beqz a0, .l246_1
.l246_2:
    fmv.x.w a0, fa5
    ret
.l246_1:
    fmv.w.x fa3, zero
    feq.s a0, fa4, fa3
    beqz a0, .l246_3
    fmv.x.w a0, fa5
    lui a1, 524288
    and a0, a0, a1
    addi a0, a0, 1
    ret
.l246_3:
    fmv.x.w a0, fa4
    flt.s a1, fa4, fa5
    flt.s a2, fa3, fa4
    xor a1, a2, a1
    neg a1, a1
    ori a1, a1, 1
    add a0, a1, a0
    fmv.w.x fa5, a0
    j .l246_2
.l246_0:
    fadd.s fa5, fa4, fa5
    j .l246_2

round:
    lui a0, %hi(.l247_0)
    fld fa5, %lo(.l247_0)(a0)
    fabs.d fa4, fa0
    flt.d a0, fa4, fa5
    beqz a0, .l247_1
    fround.d fa5, fa0, rtz
    fsub.d fa4, fa0, fa5
    fabs.d fa4, fa4
    fli.d fa3, 0.5
    fle.d a0, fa3, fa4
    fcvt.d.w fa4, zero
    beqz a0, .l247_2
    fli.d fa4, 1.0
    fsgnj.d fa4, fa4, fa0
    j .l247_3
.l247_2:
    fneg.d fa4, fa4
.l247_3:
    fadd.d fa5, fa5, fa4
    fsgnj.d fa0, fa5, fa0
.l247_1:
    ret
    .section .rodata
    .balign 8
.l247_0:
    .quad 0x4330000000000000
    .balign 4

round.ilp32:
    lui a2, %hi(.l248_0)
    fld fa4, %lo(.l248_0)(a2)
    fmvp.d.x fa5, a0, a1
    fabs.d fa3, fa5
    flt.d a0, fa3, fa4
    beqz a0, .l248_1
    fround.d fa4, fa5, rtz
    fsub.d fa3, fa5, fa4
    fabs.d fa3, fa3
    fli.d fa2, 0.5
    fle.d a0, fa2, fa3
    fcvt.d.w fa3, zero
    beqz a0, .l248_2
    fli.d fa3, 1.0
    fsgnj.d fa3, fa3, fa5
    j .l248_3
.l248_2:
    fneg.d fa3, fa3
.l248_3:
    fadd.d fa4, fa4, fa3
    fsgnj.d fa5, fa4, fa5
.l248_1:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
    .section .rodata
    .balign 8
.l248_0:
    .quad 0x4330000000000000
    .balign 4

roundf:
    lui a0, %hi(.l249_0)
    fld fa4, %lo(.l249_0)(a0)
    fcvt.d.s fa5, fa0
    fabs.d fa3, fa5
    flt.d a0, fa3, fa4
    beqz a0, .l249_1
    fround.d fa4, fa5, rtz
    fsub.d fa3, fa5, fa4
    fabs.d fa3, fa3
    fli.d fa2, 0.5
    fle.d a0, fa2, fa3
    fcvt.d.w fa3, zero
    beqz a0, .l249_2
    fli.d fa3, 1.0
    fsgnj.d fa3, fa3, fa5
    j .l249_3
.l249_2:
    fneg.d fa3, fa3
.l249_3:
    fadd.d fa4, fa4, fa3
    fcvt.s.d fa4, fa4
    fcvt.s.d fa5, fa5
    fsgnj.s fa0, fa4, fa5
.l249_1:
    ret
    .section .rodata
    .balign 8
.l249_0:
    .quad 0x4330000000000000
    .balign 4

roundf.ilp32:
    lui a1, %hi(.l250_0)
    fld fa3, %lo(.l250_0)(a1)
    fmv.w.x fa4, a0
    fcvt.d.s fa5, fa4
    fabs.d fa2, fa5
    flt.d a0, fa2, fa3
    beqz a0, .l250_1
    fround.d fa4, fa5, rtz
    fsub.d fa3, fa5, fa4
    fabs.d fa3, fa3
    fli.d fa2, 0.5
    fle.d a0, fa2, fa3
    fcvt.d.w fa3, zero
    beqz a0, .l250_2
    fli.d fa3, 1.0
    fsgnj.d fa3, fa3, fa5
    j .l250_3
.l250_2:
    fneg.d fa3, fa3
.l250_3:
    fadd.d fa4, fa4, fa3
    fcvt.s.d fa4, fa4
    fcvt.s.d fa5, fa5
    fsgnj.s fa4, fa4, fa5
.l250_1:
    fmv.x.w a0, fa4
    ret
    .section .rodata
    .balign 8
.l250_0:
    .quad 0x4330000000000000
    .balign 4

roundeven:
    lui a0, %hi(.l251_0)
    fld fa5, %lo(.l251_0)(a0)
    fabs.d fa4, fa0
    flt.d a0, fa4, fa5
    beqz a0, .l251_1
    fround.d fa5, fa0, rtz
    fsub.d fa4, fa0, fa5
    fabs.d fa3, fa4
    fli.d fa4, 0.5
    flt.d a0, fa4, fa3
    bnez a0, .l251_2
    feq.d a0, fa3, fa4
    beqz a0, .l251_3
    fmul.d fa4, fa5, fa4
    fround.d fa3, fa4, rtz
    feq.d a0, fa3, fa4
    bnez a0, .l251_3
.l251_2:
    fli.d fa4, 1.0
    fsgnj.d fa4, fa4, fa0
    fadd.d fa5, fa5, fa4
.l251_3:
    fsgnj.d fa0, fa5, fa0
.l251_1:
    ret
    .section .rodata
    .balign 8
.l251_0:
    .quad 0x4330000000000000
    .balign 4

roundeven.ilp32:
    lui a2, %hi(.l252_0)
    fld fa4, %lo(.l252_0)(a2)
    fmvp.d.x fa5, a0, a1
    fabs.d fa3, fa5
    flt.d a0, fa3, fa4
    beqz a0, .l252_1
    fround.d fa4, fa5, rtz
    fsub.d fa3, fa5, fa4
    fabs.d fa2, fa3
    fli.d fa3, 0.5
    flt.d a0, fa3, fa2
    bnez a0, .l252_2
    feq.d a0, fa2, fa3
    beqz a0, .l252_3
    fmul.d fa3, fa4, fa3
    fround.d fa2, fa3, rtz
    feq.d a0, fa2, fa3
    bnez a0, .l252_3
.l252_2:
    fli.d fa3, 1.0
    fsgnj.d fa3, fa3, fa5
    fadd.d fa4, fa4, fa3
.l252_3:
    fsgnj.d fa5, fa4, fa5
.l252_1:
    fmv.x.w a0, fa5
    fmvh.x.d a1, fa5
    ret
    .section .rodata
    .balign 8
.l252_0:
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
    lui a0, %hi(.l266_0)
    fld fa5, %lo(.l266_0)(a0)
    fabs.d fa4, fa0
    flt.d a0, fa4, fa5
    beqz a0, .l266_1
    fround.d fa5, fa0, rtz
    fsub.d fa4, fa0, fa5
    fabs.d fa4, fa4
    fli.d fa3, 0.5
    fle.d a0, fa3, fa4
    fcvt.d.w fa4, zero
    beqz a0, .l266_2
    fli.d fa4, 1.0
    fsgnj.d fa4, fa4, fa0
    j .l266_3
.l266_2:
    fneg.d fa4, fa4
.l266_3:
    fadd.d fa5, fa5, fa4
    fsgnj.d fa0, fa5, fa0
.l266_1:
    fcvt.w.d a0, fa0, rtz
    ret
    .section .rodata
    .balign 8
.l266_0:
    .quad 0x4330000000000000
    .balign 4

lround.ilp32:
    lui a2, %hi(.l267_0)
    fld fa4, %lo(.l267_0)(a2)
    fmvp.d.x fa5, a0, a1
    fabs.d fa3, fa5
    flt.d a0, fa3, fa4
    beqz a0, .l267_1
    fround.d fa4, fa5, rtz
    fsub.d fa3, fa5, fa4
    fabs.d fa3, fa3
    fli.d fa2, 0.5
    fle.d a0, fa2, fa3
    fcvt.d.w fa3, zero
    beqz a0, .l267_2
    fli.d fa3, 1.0
    fsgnj.d fa3, fa3, fa5
    j .l267_3
.l267_2:
    fneg.d fa3, fa3
.l267_3:
    fadd.d fa4, fa4, fa3
    fsgnj.d fa5, fa4, fa5
.l267_1:
    fcvt.w.d a0, fa5, rtz
    ret
    .section .rodata
    .balign 8
.l267_0:
    .quad 0x4330000000000000
    .balign 4

lroundf:
    lui a0, %hi(.l268_0)
    fld fa4, %lo(.l268_0)(a0)
    fcvt.d.s fa5, fa0
    fabs.d fa3, fa5
    flt.d a0, fa3, fa4
    beqz a0, .l268_1
    fround.d fa4, fa5, rtz
    fsub.d fa3, fa5, fa4
    fabs.d fa3, fa3
    fli.d fa2, 0.5
    fle.d a0, fa2, fa3
    fcvt.d.w fa3, zero
    beqz a0, .l268_2
    fli.d fa3, 1.0
    fsgnj.d fa3, fa3, fa5
    j .l268_3
.l268_2:
    fneg.d fa3, fa3
.l268_3:
    fadd.d fa4, fa4, fa3
    fsgnj.d fa5, fa4, fa5
.l268_1:
    fcvt.w.d a0, fa5, rtz
    ret
    .section .rodata
    .balign 8
.l268_0:
    .quad 0x4330000000000000
    .balign 4

lroundf.ilp32:
    lui a1, %hi(.l269_0)
    fld fa4, %lo(.l269_0)(a1)
    fmv.w.x fa5, a0
    fcvt.d.s fa5, fa5
    fabs.d fa3, fa5
    flt.d a0, fa3, fa4
    beqz a0, .l269_1
    fround.d fa4, fa5, rtz
    fsub.d fa3, fa5, fa4
    fabs.d fa3, fa3
    fli.d fa2, 0.5
    fle.d a0, fa2, fa3
    fcvt.d.w fa3, zero
    beqz a0, .l269_2
    fli.d fa3, 1.0
    fsgnj.d fa3, fa3, fa5
    j .l269_3
.l269_2:
    fneg.d fa3, fa3
.l269_3:
    fadd.d fa4, fa4, fa3
    fsgnj.d fa5, fa4, fa5
.l269_1:
    fcvt.w.d a0, fa5, rtz
    ret
    .section .rodata
    .balign 8
.l269_0:
    .quad 0x4330000000000000
    .balign 4

llround:
    lui a0, %hi(.l270_0)
    fld fa5, %lo(.l270_0)(a0)
    fabs.d fa4, fa0
    flt.d a0, fa4, fa5
    beqz a0, .l270_1
    fround.d fa5, fa0, rtz
    fsub.d fa4, fa0, fa5
    fabs.d fa4, fa4
    fli.d fa3, 0.5
    fle.d a0, fa3, fa4
    fcvt.d.w fa4, zero
    beqz a0, .l270_2
    fli.d fa4, 1.0
    fsgnj.d fa4, fa4, fa0
    j .l270_3
.l270_2:
    fneg.d fa4, fa4
.l270_3:
    fadd.d fa5, fa5, fa4
    fsgnj.d fa0, fa5, fa0
.l270_1:
    addi sp, sp, -16
    sw ra, 12(sp)
    call __fixdfdi
    lw ra, 12(sp)
    addi sp, sp, 16
    ret
    .section .rodata
    .balign 8
.l270_0:
    .quad 0x4330000000000000
    .balign 4

llround.ilp32:
    lui a2, %hi(.l271_0)
    fld fa4, %lo(.l271_0)(a2)
    fmvp.d.x fa5, a0, a1
    fabs.d fa3, fa5
    flt.d a0, fa3, fa4
    beqz a0, .l271_1
    fround.d fa4, fa5, rtz
    fsub.d fa3, fa5, fa4
    fabs.d fa3, fa3
    fli.d fa2, 0.5
    fle.d a0, fa2, fa3
    fcvt.d.w fa3, zero
    beqz a0, .l271_2
    fli.d fa3, 1.0
    fsgnj.d fa3, fa3, fa5
    j .l271_3
.l271_2:
    fneg.d fa3, fa3
.l271_3:
    fadd.d fa4, fa4, fa3
    fsgnj.d fa5, fa4, fa5
.l271_1:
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
.l271_0:
    .quad 0x4330000000000000
    .balign 4

llroundf:
    lui a0, %hi(.l272_0)
    fld fa5, %lo(.l272_0)(a0)
    fcvt.d.s fa0, fa0
    fabs.d fa4, fa0
    flt.d a0, fa4, fa5
    beqz a0, .l272_1
    fround.d fa5, fa0, rtz
    fsub.d fa4, fa0, fa5
    fabs.d fa4, fa4
    fli.d fa3, 0.5
    fle.d a0, fa3, fa4
    fcvt.d.w fa4, zero
    beqz a0, .l272_2
    fli.d fa4, 1.0
    fsgnj.d fa4, fa4, fa0
    j .l272_3
.l272_2:
    fneg.d fa4, fa4
.l272_3:
    fadd.d fa5, fa5, fa4
    fsgnj.d fa0, fa5, fa0
.l272_1:
    addi sp, sp, -16
    sw ra, 12(sp)
    call __fixdfdi
    lw ra, 12(sp)
    addi sp, sp, 16
    ret
    .section .rodata
    .balign 8
.l272_0:
    .quad 0x4330000000000000
    .balign 4

llroundf.ilp32:
    lui a1, %hi(.l273_0)
    fld fa4, %lo(.l273_0)(a1)
    fmv.w.x fa5, a0
    fcvt.d.s fa5, fa5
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
    fsgnj.d fa5, fa4, fa5
.l273_1:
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
.l273_0:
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
    beqz a2, .l281_0
    fmv.d fa0, fa5
.l281_0:
    li a2, 2
    bltu a1, a2, .l281_1
    li a2, 3
.l281_2:
    mv a3, a1
    fmul.d fa5, fa5, fa5
    andi a1, a1, 2
    fli.d fa4, 1.0
    beqz a1, .l281_3
    fmv.d fa4, fa5
.l281_3:
    srli a1, a3, 1
    fmul.d fa0, fa0, fa4
    bltu a2, a3, .l281_2
.l281_1:
    bgez a0, .l281_4
    fli.d fa5, 1.0
    fdiv.d fa0, fa5, fa0
.l281_4:
    ret

__powidf2.ilp32:
    fmvp.d.x fa4, a0, a1
    srai a0, a2, 31
    xor a1, a2, a0
    sub a0, a1, a0
    andi a1, a0, 1
    fli.d fa5, 1.0
    beqz a1, .l282_0
    fmv.d fa5, fa4
.l282_0:
    li a1, 2
    bltu a0, a1, .l282_1
    li a1, 3
.l282_2:
    mv a3, a0
    fmul.d fa4, fa4, fa4
    andi a0, a0, 2
    fli.d fa3, 1.0
    beqz a0, .l282_3
    fmv.d fa3, fa4
.l282_3:
    srli a0, a3, 1
    fmul.d fa5, fa5, fa3
    bltu a1, a3, .l282_2
.l282_1:
    bgez a2, .l282_4
    fli.d fa4, 1.0
    fdiv.d fa5, fa4, fa5
.l282_4:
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
    beqz a2, .l283_0
    fmv.s fa0, fa5
.l283_0:
    li a2, 2
    bltu a1, a2, .l283_1
    li a2, 3
.l283_2:
    mv a3, a1
    fmul.s fa5, fa5, fa5
    andi a1, a1, 2
    fli.s fa4, 1.0
    beqz a1, .l283_3
    fmv.s fa4, fa5
.l283_3:
    srli a1, a3, 1
    fmul.s fa0, fa0, fa4
    bltu a2, a3, .l283_2
.l283_1:
    bgez a0, .l283_4
    fli.s fa5, 1.0
    fdiv.s fa0, fa5, fa0
.l283_4:
    ret

__powisf2.ilp32:
    fmv.w.x fa4, a0
    srai a0, a1, 31
    xor a2, a1, a0
    sub a0, a2, a0
    andi a2, a0, 1
    fli.s fa5, 1.0
    beqz a2, .l284_0
    fmv.s fa5, fa4
.l284_0:
    li a2, 2
    bltu a0, a2, .l284_1
    li a2, 3
.l284_2:
    mv a3, a0
    fmul.s fa4, fa4, fa4
    andi a0, a0, 2
    fli.s fa3, 1.0
    beqz a0, .l284_3
    fmv.s fa3, fa4
.l284_3:
    srli a0, a3, 1
    fmul.s fa5, fa5, fa3
    bltu a2, a3, .l284_2
.l284_1:
    bgez a1, .l284_4
    fli.s fa4, 1.0
    fdiv.s fa5, fa4, fa5
.l284_4:
    fmv.x.w a0, fa5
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
    bgez a0, .l293_0
    addi sp, sp, -16
    sw ra, 12(sp)
    fcvt.d.w fa1, zero
    fmv.d fa0, fa5
    call __lasm_log
    lw ra, 12(sp)
    addi sp, sp, 16
    j .l293_1
.l293_0:
    fmv.w.x fa4, zero
    feq.s a0, fa0, fa4
    flt.s a1, fa0, fa4
    fli.d fa0, nan
    bnez a1, .l293_2
    fmv.d fa0, fa5
.l293_2:
    beqz a0, .l293_1
    fli.d fa5, inf
    fneg.d fa0, fa5
.l293_1:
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

__lasm_two_over_pi:
    .word 2734261102, 1313084713, 4230436817, 4113882560, 3680671129, 1011060801, 4266746795, 3736847713
    .word 3072618042, 1112396512, 105459434, 164729372, 4263373596, 2972297022, 3900847605, 784024708
    .word 3919343654, 3026157121, 965858873, 2203269620, 2625920907, 3187222587, 536385535, 3724908559
    .word 4012839307, 1510632735, 1832287951, 667617719, 1330003814, 2657085997, 1965537991, 3957715323
    .word 1023883767, 2320667370, 1811636145, 529358088, 1443049542, 4235946923
    .balign 4

__muldc3:
    fmul.d ft3, fa0, fa2
    fmul.d ft2, fa1, fa3
    fmul.d ft1, fa0, fa3
    fmul.d ft0, fa1, fa2
    fsub.d fa5, ft3, ft2
    feq.d a0, fa5, fa5
    fadd.d fa4, ft0, ft1
    bnez a0, .l347_0
    feq.d a0, fa4, fa4
    bnez a0, .l347_0
    feq.d a0, fa0, fa0
    fsub.d ft4, fa0, fa0
    feq.d a1, ft4, ft4
    xori a1, a1, 1
    and a0, a0, a1
    feq.d a1, fa1, fa1
    beqz a0, .l347_1
    fsub.d ft4, fa1, fa1
    j .l347_2
.l347_1:
    li a2, 1
    beqz a1, .l347_3
    fsub.d ft4, fa1, fa1
    feq.d a3, ft4, ft4
    bnez a3, .l347_3
.l347_2:
    feq.d a2, ft4, ft4
    xori a2, a2, 1
    and a1, a1, a2
    feq.d a2, fa2, fa2
    fcvt.d.w ft6, zero
    bnez a2, .l347_4
    fsgnj.d fa2, ft6, fa2
.l347_4:
    fcvt.d.wu ft4, a0
    feq.d a0, fa3, fa3
    fcvt.d.wu ft5, a1
    bnez a0, .l347_5
    fsgnj.d fa3, ft6, fa3
.l347_5:
    li a2, 0
    fsgnj.d fa0, ft4, fa0
    fsgnj.d fa1, ft5, fa1
.l347_3:
    feq.d a0, fa2, fa2
    fsub.d ft4, fa2, fa2
    feq.d a1, fa3, fa3
    feq.d a3, ft4, ft4
    beqz a0, .l347_6
    bnez a3, .l347_6
    fsub.d ft4, fa3, fa3
    j .l347_7
.l347_6:
    beqz a1, .l347_8
    fsub.d ft4, fa3, fa3
    feq.d a4, ft4, ft4
    bnez a4, .l347_8
.l347_7:
    fcvt.d.w fa4, zero
    xori a2, a3, 1
    fmv.d fa5, fa4
    beqz a1, .l347_9
    feq.d a1, ft4, ft4
    xori a1, a1, 1
    fcvt.d.w fa5, a1
.l347_9:
    feq.d a1, fa0, fa0
    and a0, a0, a2
    bnez a1, .l347_10
    fsgnj.d fa0, fa4, fa0
.l347_10:
    feq.d a1, fa1, fa1
    fcvt.d.w ft0, a0
    bnez a1, .l347_11
    fsgnj.d fa1, fa4, fa1
.l347_11:
    fsgnj.d fa2, ft0, fa2
.l347_12:
    fsgnj.d fa3, fa5, fa3
.l347_13:
    fmul.d fa5, fa2, fa0
    fmul.d fa4, fa3, fa1
    fsub.d fa5, fa5, fa4
    fli.d fa4, inf
    fmul.d fa5, fa5, fa4
    fmul.d fa3, fa3, fa0
    fmul.d fa2, fa2, fa1
    fadd.d fa3, fa2, fa3
    fmul.d fa4, fa3, fa4
.l347_0:
    fmv.d fa0, fa5
    fmv.d fa1, fa4
    ret
.l347_8:
    beqz a2, .l347_13
    feq.d a2, ft3, ft3
    beqz a2, .l347_14
    fsub.d ft3, ft3, ft3
    feq.d a2, ft3, ft3
    beqz a2, .l347_15
.l347_14:
    feq.d a2, ft2, ft2
    beqz a2, .l347_16
    fsub.d ft2, ft2, ft2
    feq.d a2, ft2, ft2
    beqz a2, .l347_15
.l347_16:
    feq.d a2, ft1, ft1
    beqz a2, .l347_17
    fsub.d ft1, ft1, ft1
    feq.d a2, ft1, ft1
    beqz a2, .l347_15
.l347_17:
    feq.d a2, ft0, ft0
    beqz a2, .l347_0
    fsub.d ft0, ft0, ft0
    feq.d a2, ft0, ft0
    bnez a2, .l347_0
.l347_15:
    feq.d a2, fa0, fa0
    fcvt.d.w fa5, zero
    bnez a2, .l347_18
    fsgnj.d fa0, fa5, fa0
.l347_18:
    feq.d a2, fa1, fa1
    beqz a2, .l347_19
    beqz a0, .l347_20
.l347_21:
    beqz a1, .l347_12
    j .l347_13
.l347_19:
    fsgnj.d fa1, fa5, fa1
    bnez a0, .l347_21
.l347_20:
    fsgnj.d fa2, fa5, fa2
    beqz a1, .l347_12
    j .l347_13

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
    bnez a1, .l348_0
    feq.d a1, fa0, fa0
    bnez a1, .l348_0
    feq.d a1, fa2, fa2
    fsub.d ft4, fa2, fa2
    feq.d a2, ft4, ft4
    xori a2, a2, 1
    and a1, a1, a2
    feq.d a2, fa4, fa4
    beqz a1, .l348_1
    fsub.d ft4, fa4, fa4
    j .l348_2
.l348_1:
    li a3, 1
    beqz a2, .l348_3
    fsub.d ft4, fa4, fa4
    feq.d a4, ft4, ft4
    bnez a4, .l348_3
.l348_2:
    feq.d a3, ft4, ft4
    xori a3, a3, 1
    and a2, a2, a3
    feq.d a3, fa3, fa3
    fcvt.d.w ft6, zero
    bnez a3, .l348_4
    fsgnj.d fa3, ft6, fa3
.l348_4:
    fcvt.d.wu ft4, a1
    feq.d a1, fa5, fa5
    fcvt.d.wu ft5, a2
    bnez a1, .l348_5
    fsgnj.d fa5, ft6, fa5
.l348_5:
    li a3, 0
    fsgnj.d fa2, ft4, fa2
    fsgnj.d fa4, ft5, fa4
.l348_3:
    feq.d a1, fa3, fa3
    fsub.d ft4, fa3, fa3
    feq.d a2, fa5, fa5
    feq.d a4, ft4, ft4
    beqz a1, .l348_6
    bnez a4, .l348_6
    fsub.d ft4, fa5, fa5
    j .l348_7
.l348_6:
    beqz a2, .l348_8
    fsub.d ft4, fa5, fa5
    feq.d a5, ft4, ft4
    bnez a5, .l348_8
.l348_7:
    fcvt.d.w fa0, zero
    xori a3, a4, 1
    fmv.d fa1, fa0
    beqz a2, .l348_9
    feq.d a2, ft4, ft4
    xori a2, a2, 1
    fcvt.d.w fa1, a2
.l348_9:
    feq.d a2, fa2, fa2
    and a1, a1, a3
    bnez a2, .l348_10
    fsgnj.d fa2, fa0, fa2
.l348_10:
    feq.d a2, fa4, fa4
    fcvt.d.w ft0, a1
    bnez a2, .l348_11
    fsgnj.d fa4, fa0, fa4
.l348_11:
    fsgnj.d fa3, ft0, fa3
.l348_12:
    fsgnj.d fa5, fa1, fa5
.l348_13:
    fmul.d fa1, fa3, fa2
    fmul.d fa0, fa5, fa4
    fsub.d fa1, fa1, fa0
    fli.d fa0, inf
    fmul.d fa1, fa1, fa0
    fmul.d fa5, fa5, fa2
    fmul.d fa4, fa3, fa4
    fadd.d fa5, fa4, fa5
    fmul.d fa0, fa5, fa0
.l348_0:
    fsd fa1, 0(a0)
    fsd fa0, 8(a0)
    ret
.l348_8:
    beqz a3, .l348_13
    feq.d a3, ft3, ft3
    beqz a3, .l348_14
    fsub.d ft3, ft3, ft3
    feq.d a3, ft3, ft3
    beqz a3, .l348_15
.l348_14:
    feq.d a3, ft2, ft2
    beqz a3, .l348_16
    fsub.d ft2, ft2, ft2
    feq.d a3, ft2, ft2
    beqz a3, .l348_15
.l348_16:
    feq.d a3, ft1, ft1
    beqz a3, .l348_17
    fsub.d ft1, ft1, ft1
    feq.d a3, ft1, ft1
    beqz a3, .l348_15
.l348_17:
    feq.d a3, ft0, ft0
    beqz a3, .l348_0
    fsub.d ft0, ft0, ft0
    feq.d a3, ft0, ft0
    bnez a3, .l348_0
.l348_15:
    feq.d a3, fa2, fa2
    fcvt.d.w fa1, zero
    bnez a3, .l348_18
    fsgnj.d fa2, fa1, fa2
.l348_18:
    feq.d a3, fa4, fa4
    beqz a3, .l348_19
    beqz a1, .l348_20
.l348_21:
    beqz a2, .l348_12
    j .l348_13
.l348_19:
    fsgnj.d fa4, fa1, fa4
    bnez a1, .l348_21
.l348_20:
    fsgnj.d fa3, fa1, fa3
    beqz a2, .l348_12
    j .l348_13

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
    bnez a0, .l349_0
    fmv.d fa0, fs2
    j .l349_1
.l349_0:
    fneg.d fa0, fs2
.l349_1:
    flt.d a0, fs3, fa5
    bnez a0, .l349_2
    fmv.d fa4, fs3
    j .l349_3
.l349_2:
    fneg.d fa4, fs3
.l349_3:
    flt.d a0, fs1, fa5
    bnez a0, .l349_4
    fmv.d fs6, fs1
    j .l349_5
.l349_4:
    fneg.d fs6, fs1
.l349_5:
    flt.d a0, fs0, fa5
    bnez a0, .l349_6
    fmv.d fs7, fs0
    j .l349_7
.l349_6:
    fneg.d fs7, fs0
.l349_7:
    sw zero, 4(sp)
    flt.d a0, fa4, fa0
    sw zero, 0(sp)
    bnez a0, .l349_8
    fmv.d fa0, fa4
.l349_8:
    flt.d a0, fa0, fa5
    flt.d a1, fa5, fa0
    or a0, a1, a0
    fmv.d fs4, fs3
    fmv.d fs5, fs2
    beqz a0, .l349_9
    fsub.d fa5, fa0, fa0
    feq.d a0, fa5, fa5
    fmv.d fs4, fs3
    fmv.d fs5, fs2
    beqz a0, .l349_9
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
.l349_9:
    flt.d a0, fs7, fs6
    bnez a0, .l349_10
    fmv.d fs6, fs7
.l349_10:
    fcvt.d.w fa5, zero
    flt.d a0, fs6, fa5
    flt.d a1, fa5, fs6
    or a0, a1, a0
    beqz a0, .l349_11
    fsub.d fa5, fs6, fs6
    feq.d a0, fa5, fa5
    beqz a0, .l349_11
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
.l349_11:
    fmul.d fa5, fs5, fs5
    fmul.d fa4, fs4, fs4
    fadd.d fs7, fa4, fa5
    fcvt.d.w fa5, zero
    feq.d a0, fs7, fa5
    bnez a0, .l349_12
    fsub.d fa5, fs1, fs1
    feq.d a1, fa5, fa5
    fsub.d fa5, fs0, fs0
    feq.d a0, fa5, fa5
    beqz a1, .l349_13
    bnez a0, .l349_12
.l349_13:
    fcvt.d.w fa5, zero
    beqz a1, .l349_14
    fsgnj.d fs1, fa5, fs1
.l349_14:
    beqz a0, .l349_15
    fcvt.d.w fa5, zero
    fsgnj.d fs0, fa5, fs0
.l349_15:
    fmv.d fs4, fs3
    fmv.d fs5, fs2
.l349_12:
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
    bnez a0, .l349_16
    feq.d a0, fa1, fa1
    bnez a0, .l349_16
    fcvt.d.w fa5, zero
    feq.d a0, fs7, fa5
    feq.d a1, fs0, fs0
    feq.d a2, fs1, fs1
    beqz a0, .l349_17
    bnez a1, .l349_18
    bnez a2, .l349_18
.l349_17:
    fsub.d fa5, fs1, fs1
    feq.d a0, fa5, fa5
    beqz a2, .l349_19
    bnez a0, .l349_19
    fsub.d fa5, fs5, fs5
    feq.d a3, fa5, fa5
    bnez a3, .l349_20
    j .l349_21
.l349_19:
    fsub.d fa5, fs5, fs5
    feq.d a3, fa5, fa5
    and a3, a3, a1
    beqz a3, .l349_21
    fsub.d fa4, fs0, fs0
    feq.d a3, fa4, fa4
    bnez a3, .l349_21
.l349_20:
    fsub.d fa5, fs4, fs4
    feq.d a3, fa5, fa5
    beqz a3, .l349_22
    xori a0, a0, 1
    and a0, a2, a0
    fcvt.d.w fa5, a0
    fsgnj.d fa5, fa5, fs1
    fcvt.d.w fa4, zero
    beqz a1, .l349_23
    fsub.d fa4, fs0, fs0
    feq.d a0, fa4, fa4
    xori a0, a0, 1
    fcvt.d.w fa4, a0
.l349_23:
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
    j .l349_16
.l349_18:
    fli.d fa5, inf
    fsgnj.d fa5, fa5, fs5
    fmul.d fs6, fa5, fs1
    fmul.d fa1, fa5, fs0
    j .l349_16
.l349_22:
    fsub.d fa5, fs5, fs5
.l349_21:
    feq.d a2, fs5, fs5
    feq.d a1, fs4, fs4
    feq.d a3, fa5, fa5
    beqz a2, .l349_24
    beqz a3, .l349_25
.l349_24:
    fsub.d fa5, fs4, fs4
    feq.d a4, fa5, fa5
    bnez a4, .l349_16
    and a0, a0, a1
.l349_25:
    beqz a0, .l349_16
    fsub.d fa5, fs0, fs0
    feq.d a0, fa5, fa5
    beqz a0, .l349_16
    xori a0, a3, 1
    and a0, a2, a0
    fcvt.d.w fa4, a0
    fcvt.d.w fa5, zero
    fsgnj.d fa4, fa4, fs5
    fmv.d fa3, fa5
    beqz a1, .l349_26
    fsub.d fa3, fs4, fs4
    feq.d a0, fa3, fa3
    xori a0, a0, 1
    fcvt.d.w fa3, a0
.l349_26:
    fsgnj.d fa3, fa3, fs4
    fmul.d fa2, fs1, fa4
    fmul.d fa1, fs0, fa3
    fadd.d fa2, fa1, fa2
    fmul.d fs6, fa2, fa5
    fmul.d fa4, fs0, fa4
    fmul.d fa3, fs1, fa3
    fsub.d fa4, fa4, fa3
    fmul.d fa1, fa4, fa5
.l349_16:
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
    bnez a5, .l350_0
    fmv.d fa5, fa0
    j .l350_1
.l350_0:
    fneg.d fa5, fa0
.l350_1:
    flt.d a0, ft0, fa4
    fmvp.d.x fa1, a1, a2
    bnez a0, .l350_2
    fmv.d fa3, ft0
    j .l350_3
.l350_2:
    fneg.d fa3, ft0
.l350_3:
    flt.d a0, fa1, fa4
    fmvp.d.x fa2, a3, a4
    bnez a0, .l350_4
    fmv.d ft3, fa1
    j .l350_5
.l350_4:
    fneg.d ft3, fa1
.l350_5:
    flt.d a0, fa2, fa4
    bnez a0, .l350_6
    fmv.d ft4, fa2
    j .l350_7
.l350_6:
    fneg.d ft4, fa2
.l350_7:
    sw zero, 68(sp)
    flt.d a0, fa3, fa5
    sw zero, 64(sp)
    bnez a0, .l350_8
    fmv.d fa5, fa3
.l350_8:
    flt.d a0, fa5, fa4
    flt.d a1, fa4, fa5
    or a0, a1, a0
    fmv.d ft1, ft0
    fmv.d fa3, fa0
    fsd fa0, 16(sp)
    fsd ft0, 8(sp)
    fsd fa2, 48(sp)
    fsd fa1, 56(sp)
    beqz a0, .l350_9
    fsub.d fa4, fa5, fa5
    feq.d a0, fa4, fa4
    fmv.d ft1, ft0
    fmv.d fa3, fa0
    beqz a0, .l350_9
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
.l350_9:
    flt.d a0, ft4, ft3
    bnez a0, .l350_10
    fmv.d ft3, ft4
.l350_10:
    fcvt.d.w fa5, zero
    flt.d a0, ft3, fa5
    flt.d a1, fa5, ft3
    or a0, a1, a0
    beqz a0, .l350_11
    fsub.d fa5, ft3, ft3
    feq.d a0, fa5, fa5
    beqz a0, .l350_11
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
.l350_11:
    fmul.d fa5, fa3, fa3
    fmul.d fa4, ft1, ft1
    fadd.d fa4, fa4, fa5
    fcvt.d.w fa5, zero
    fsd fa4, 32(sp)
    feq.d a0, fa4, fa5
    bnez a0, .l350_12
    fld fa4, 56(sp)
    fsub.d fa5, fa4, fa4
    feq.d a1, fa5, fa5
    fsub.d fa5, fa2, fa2
    feq.d a0, fa5, fa5
    beqz a1, .l350_13
    bnez a0, .l350_14
.l350_13:
    fcvt.d.w fa5, zero
    beqz a1, .l350_15
    fsgnj.d fa4, fa5, fa4
.l350_15:
    beqz a0, .l350_16
    fcvt.d.w fa5, zero
    fsgnj.d fa2, fa5, fa2
.l350_16:
    fmv.d ft1, ft0
    fmv.d fa3, fa0
    j .l350_14
.l350_12:
    fld fa4, 56(sp)
.l350_14:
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
    bnez a2, .l350_17
    feq.d a0, fa5, fa5
    bnez a0, .l350_17
    fcvt.d.w fa4, zero
    fld fa3, 32(sp)
    feq.d a0, fa3, fa4
    fld fa0, 48(sp)
    feq.d a1, fa0, fa0
    fld ft0, 56(sp)
    feq.d a2, ft0, ft0
    beqz a0, .l350_18
    bnez a1, .l350_19
    bnez a2, .l350_19
.l350_18:
    fsub.d fa4, ft0, ft0
    feq.d a0, fa4, fa4
    fld fa1, 40(sp)
    beqz a2, .l350_20
    bnez a0, .l350_20
    fsub.d fa4, fa1, fa1
    feq.d a3, fa4, fa4
    fld fa2, 24(sp)
    bnez a3, .l350_21
    j .l350_22
.l350_20:
    fsub.d fa4, fa1, fa1
    feq.d a3, fa4, fa4
    and a3, a3, a1
    fld fa2, 24(sp)
    beqz a3, .l350_22
    fsub.d fa3, fa0, fa0
    feq.d a3, fa3, fa3
    bnez a3, .l350_22
.l350_21:
    fsub.d fa4, fa2, fa2
    feq.d a3, fa4, fa4
    beqz a3, .l350_23
    xori a0, a0, 1
    and a0, a2, a0
    fcvt.d.w fa5, a0
    fsgnj.d fa5, fa5, ft0
    fcvt.d.w fa4, zero
    beqz a1, .l350_24
    fsub.d fa4, fa0, fa0
    feq.d a0, fa4, fa4
    xori a0, a0, 1
    fcvt.d.w fa4, a0
.l350_24:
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
    j .l350_17
.l350_19:
    fli.d fa5, inf
    fld fa4, 40(sp)
    fsgnj.d fa5, fa5, fa4
    fmul.d ft1, fa5, ft0
    fmul.d fa5, fa5, fa0
    j .l350_17
.l350_23:
    fsub.d fa4, fa1, fa1
.l350_22:
    feq.d a2, fa1, fa1
    feq.d a1, fa2, fa2
    feq.d a3, fa4, fa4
    beqz a2, .l350_25
    beqz a3, .l350_26
.l350_25:
    fsub.d fa4, fa2, fa2
    feq.d a4, fa4, fa4
    bnez a4, .l350_17
    and a0, a0, a1
.l350_26:
    beqz a0, .l350_17
    fsub.d fa4, fa0, fa0
    feq.d a0, fa4, fa4
    beqz a0, .l350_17
    xori a0, a3, 1
    and a0, a2, a0
    fcvt.d.w fa4, a0
    fcvt.d.w fa5, zero
    fsgnj.d fa4, fa4, fa1
    fmv.d fa3, fa5
    beqz a1, .l350_27
    fsub.d fa3, fa2, fa2
    feq.d a0, fa3, fa3
    xori a0, a0, 1
    fcvt.d.w fa3, a0
.l350_27:
    fsgnj.d fa3, fa3, fa2
    fmul.d fa2, ft0, fa4
    fmul.d fa1, fa0, fa3
    fadd.d fa2, fa1, fa2
    fmul.d ft1, fa2, fa5
    fmul.d fa4, fa0, fa4
    fmul.d fa3, ft0, fa3
    fsub.d fa4, fa4, fa3
    fmul.d fa5, fa4, fa5
.l350_17:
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
    bnez a0, .l351_0
    feq.s a0, fa4, fa4
    bnez a0, .l351_0
    feq.s a0, fa0, fa0
    fsub.s ft4, fa0, fa0
    feq.s a1, ft4, ft4
    xori a1, a1, 1
    and a0, a0, a1
    feq.s a1, fa1, fa1
    beqz a0, .l351_1
    fsub.s ft4, fa1, fa1
    j .l351_2
.l351_1:
    li a2, 1
    beqz a1, .l351_3
    fsub.s ft4, fa1, fa1
    feq.s a3, ft4, ft4
    bnez a3, .l351_3
.l351_2:
    feq.s a2, ft4, ft4
    xori a2, a2, 1
    and a1, a1, a2
    feq.s a2, fa2, fa2
    fmv.w.x ft6, zero
    bnez a2, .l351_4
    fsgnj.s fa2, ft6, fa2
.l351_4:
    fcvt.s.wu ft4, a0
    feq.s a0, fa3, fa3
    fcvt.s.wu ft5, a1
    bnez a0, .l351_5
    fsgnj.s fa3, ft6, fa3
.l351_5:
    li a2, 0
    fsgnj.s fa0, ft4, fa0
    fsgnj.s fa1, ft5, fa1
.l351_3:
    feq.s a0, fa2, fa2
    fsub.s ft4, fa2, fa2
    feq.s a1, fa3, fa3
    feq.s a3, ft4, ft4
    beqz a0, .l351_6
    bnez a3, .l351_6
    fsub.s ft4, fa3, fa3
    j .l351_7
.l351_6:
    beqz a1, .l351_8
    fsub.s ft4, fa3, fa3
    feq.s a4, ft4, ft4
    bnez a4, .l351_8
.l351_7:
    fmv.w.x fa4, zero
    xori a2, a3, 1
    fmv.s fa5, fa4
    beqz a1, .l351_9
    feq.s a1, ft4, ft4
    xori a1, a1, 1
    fcvt.s.w fa5, a1
.l351_9:
    feq.s a1, fa0, fa0
    and a0, a0, a2
    bnez a1, .l351_10
    fsgnj.s fa0, fa4, fa0
.l351_10:
    feq.s a1, fa1, fa1
    fcvt.s.w ft0, a0
    bnez a1, .l351_11
    fsgnj.s fa1, fa4, fa1
.l351_11:
    fsgnj.s fa2, ft0, fa2
.l351_12:
    fsgnj.s fa3, fa5, fa3
.l351_13:
    fmul.s fa5, fa2, fa0
    fmul.s fa4, fa3, fa1
    fsub.s fa5, fa5, fa4
    fli.s fa4, inf
    fmul.s fa5, fa5, fa4
    fmul.s fa3, fa3, fa0
    fmul.s fa2, fa2, fa1
    fadd.s fa3, fa2, fa3
    fmul.s fa4, fa3, fa4
.l351_0:
    fmv.s fa0, fa5
    fmv.s fa1, fa4
    ret
.l351_8:
    beqz a2, .l351_13
    feq.s a2, ft3, ft3
    beqz a2, .l351_14
    fsub.s ft3, ft3, ft3
    feq.s a2, ft3, ft3
    beqz a2, .l351_15
.l351_14:
    feq.s a2, ft2, ft2
    beqz a2, .l351_16
    fsub.s ft2, ft2, ft2
    feq.s a2, ft2, ft2
    beqz a2, .l351_15
.l351_16:
    feq.s a2, ft1, ft1
    beqz a2, .l351_17
    fsub.s ft1, ft1, ft1
    feq.s a2, ft1, ft1
    beqz a2, .l351_15
.l351_17:
    feq.s a2, ft0, ft0
    beqz a2, .l351_0
    fsub.s ft0, ft0, ft0
    feq.s a2, ft0, ft0
    bnez a2, .l351_0
.l351_15:
    feq.s a2, fa0, fa0
    fmv.w.x fa5, zero
    bnez a2, .l351_18
    fsgnj.s fa0, fa5, fa0
.l351_18:
    feq.s a2, fa1, fa1
    beqz a2, .l351_19
    beqz a0, .l351_20
.l351_21:
    beqz a1, .l351_12
    j .l351_13
.l351_19:
    fsgnj.s fa1, fa5, fa1
    bnez a0, .l351_21
.l351_20:
    fsgnj.s fa2, fa5, fa2
    beqz a1, .l351_12
    j .l351_13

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
    bnez a0, .l352_0
    feq.s a0, fa0, fa0
    bnez a0, .l352_0
    feq.s a0, fa2, fa2
    fsub.s ft4, fa2, fa2
    feq.s a1, ft4, ft4
    xori a1, a1, 1
    and a0, a0, a1
    feq.s a1, fa4, fa4
    beqz a0, .l352_1
    fsub.s ft4, fa4, fa4
    j .l352_2
.l352_1:
    li a2, 1
    beqz a1, .l352_3
    fsub.s ft4, fa4, fa4
    feq.s a3, ft4, ft4
    bnez a3, .l352_3
.l352_2:
    feq.s a2, ft4, ft4
    xori a2, a2, 1
    and a1, a1, a2
    feq.s a2, fa3, fa3
    fmv.w.x ft6, zero
    bnez a2, .l352_4
    fsgnj.s fa3, ft6, fa3
.l352_4:
    fcvt.s.wu ft4, a0
    feq.s a0, fa5, fa5
    fcvt.s.wu ft5, a1
    bnez a0, .l352_5
    fsgnj.s fa5, ft6, fa5
.l352_5:
    li a2, 0
    fsgnj.s fa2, ft4, fa2
    fsgnj.s fa4, ft5, fa4
.l352_3:
    feq.s a0, fa3, fa3
    fsub.s ft4, fa3, fa3
    feq.s a1, fa5, fa5
    feq.s a3, ft4, ft4
    beqz a0, .l352_6
    bnez a3, .l352_6
    fsub.s ft4, fa5, fa5
    j .l352_7
.l352_6:
    beqz a1, .l352_8
    fsub.s ft4, fa5, fa5
    feq.s a4, ft4, ft4
    bnez a4, .l352_8
.l352_7:
    fmv.w.x fa0, zero
    xori a2, a3, 1
    fmv.s fa1, fa0
    beqz a1, .l352_9
    feq.s a1, ft4, ft4
    xori a1, a1, 1
    fcvt.s.w fa1, a1
.l352_9:
    feq.s a1, fa2, fa2
    and a0, a0, a2
    bnez a1, .l352_10
    fsgnj.s fa2, fa0, fa2
.l352_10:
    feq.s a1, fa4, fa4
    fcvt.s.w ft0, a0
    bnez a1, .l352_11
    fsgnj.s fa4, fa0, fa4
.l352_11:
    fsgnj.s fa3, ft0, fa3
.l352_12:
    fsgnj.s fa5, fa1, fa5
.l352_13:
    fmul.s fa1, fa3, fa2
    fmul.s fa0, fa5, fa4
    fsub.s fa1, fa1, fa0
    fli.s fa0, inf
    fmul.s fa1, fa1, fa0
    fmul.s fa5, fa5, fa2
    fmul.s fa4, fa3, fa4
    fadd.s fa5, fa4, fa5
    fmul.s fa0, fa5, fa0
.l352_0:
    fmv.x.w a0, fa1
    fmv.x.w a1, fa0
    ret
.l352_8:
    beqz a2, .l352_13
    feq.s a2, ft3, ft3
    beqz a2, .l352_14
    fsub.s ft3, ft3, ft3
    feq.s a2, ft3, ft3
    beqz a2, .l352_15
.l352_14:
    feq.s a2, ft2, ft2
    beqz a2, .l352_16
    fsub.s ft2, ft2, ft2
    feq.s a2, ft2, ft2
    beqz a2, .l352_15
.l352_16:
    feq.s a2, ft1, ft1
    beqz a2, .l352_17
    fsub.s ft1, ft1, ft1
    feq.s a2, ft1, ft1
    beqz a2, .l352_15
.l352_17:
    feq.s a2, ft0, ft0
    beqz a2, .l352_0
    fsub.s ft0, ft0, ft0
    feq.s a2, ft0, ft0
    bnez a2, .l352_0
.l352_15:
    feq.s a2, fa2, fa2
    fmv.w.x fa1, zero
    bnez a2, .l352_18
    fsgnj.s fa2, fa1, fa2
.l352_18:
    feq.s a2, fa4, fa4
    beqz a2, .l352_19
    beqz a0, .l352_20
.l352_21:
    beqz a1, .l352_12
    j .l352_13
.l352_19:
    fsgnj.s fa4, fa1, fa4
    bnez a0, .l352_21
.l352_20:
    fsgnj.s fa3, fa1, fa3
    beqz a1, .l352_12
    j .l352_13

__lasm_divsc3:
    fmul.s fa5, fa2, fa2
    fmul.s fa4, fa3, fa3
    fadd.s fa4, fa5, fa4
    fmv.w.x ft0, zero
    feq.s a0, fa4, ft0
    bnez a0, .l353_0
    fsub.s fa5, fa0, fa0
    fsub.s ft1, fa1, fa1
    feq.s a1, ft1, ft1
    feq.s a2, fa5, fa5
    and a3, a2, a1
    beqz a3, .l353_1
.l353_0:
    fmul.s fa5, fa0, fa2
    fmul.s ft1, fa1, fa3
    fadd.s fa5, ft1, fa5
    fdiv.s fa5, fa5, fa4
    fmul.s ft1, fa1, fa2
    fmul.s ft2, fa0, fa3
    fsub.s ft1, ft1, ft2
    feq.s a1, fa5, fa5
    fdiv.s fa4, ft1, fa4
    bnez a1, .l353_2
    feq.s a1, fa4, fa4
    bnez a1, .l353_2
    feq.s a1, fa1, fa1
    feq.s a2, fa0, fa0
    beqz a0, .l353_3
    bnez a1, .l353_4
    bnez a2, .l353_4
.l353_3:
    fsub.s ft1, fa0, fa0
    feq.s a0, ft1, ft1
    beqz a2, .l353_5
    bnez a0, .l353_5
    fsub.s ft1, fa2, fa2
    feq.s a3, ft1, ft1
    bnez a3, .l353_6
    j .l353_7
.l353_5:
    fsub.s ft1, fa2, fa2
    feq.s a3, ft1, ft1
    and a3, a3, a1
    beqz a3, .l353_7
    fsub.s ft2, fa1, fa1
    feq.s a3, ft2, ft2
    bnez a3, .l353_7
.l353_6:
    fsub.s ft1, fa3, fa3
    feq.s a3, ft1, ft1
    beqz a3, .l353_8
    xori a0, a0, 1
    and a0, a2, a0
    fcvt.s.w fa5, a0
    fsgnj.s fa4, fa5, fa0
    beqz a1, .l353_9
    fsub.s fa5, fa1, fa1
    feq.s a0, fa5, fa5
    xori a0, a0, 1
    fcvt.s.w ft0, a0
.l353_9:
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
    j .l353_2
.l353_4:
    fli.s fa5, inf
    fsgnj.s fa4, fa5, fa2
    fmul.s fa5, fa4, fa0
    fmul.s fa4, fa4, fa1
    j .l353_2
.l353_1:
    fmv.w.x fa5, zero
    beqz a2, .l353_10
    fsgnj.s fa0, fa5, fa0
.l353_10:
    beqz a1, .l353_0
    fsgnj.s fa1, fa5, fa1
    j .l353_0
.l353_8:
    fsub.s ft1, fa2, fa2
.l353_7:
    feq.s a2, fa2, fa2
    feq.s a1, fa3, fa3
    feq.s a3, ft1, ft1
    beqz a2, .l353_11
    beqz a3, .l353_12
.l353_11:
    fsub.s ft0, fa3, fa3
    feq.s a4, ft0, ft0
    bnez a4, .l353_2
    and a0, a0, a1
.l353_12:
    beqz a0, .l353_2
    fsub.s ft0, fa1, fa1
    feq.s a0, ft0, ft0
    beqz a0, .l353_2
    xori a0, a3, 1
    and a0, a2, a0
    fcvt.s.w fa5, a0
    fmv.w.x fa4, zero
    fsgnj.s fa2, fa5, fa2
    fmv.s fa5, fa4
    beqz a1, .l353_13
    fsub.s fa5, fa3, fa3
    feq.s a0, fa5, fa5
    xori a0, a0, 1
    fcvt.s.w fa5, a0
.l353_13:
    fsgnj.s fa3, fa5, fa3
    fmul.s fa5, fa2, fa0
    fmul.s ft0, fa3, fa1
    fadd.s fa5, ft0, fa5
    fmul.s fa5, fa5, fa4
    fmul.s fa2, fa2, fa1
    fmul.s fa3, fa3, fa0
    fsub.s fa3, fa2, fa3
    fmul.s fa4, fa3, fa4
.l353_2:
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
    bnez a1, .l354_0
    fsub.s fa1, fa2, fa2
    fsub.s ft1, fa5, fa5
    feq.s a0, ft1, ft1
    feq.s a2, fa1, fa1
    and a3, a2, a0
    beqz a3, .l354_1
.l354_0:
    fmul.s fa1, fa2, fa3
    fmul.s ft1, fa5, fa4
    fadd.s fa1, ft1, fa1
    fdiv.s fa1, fa1, fa0
    fmul.s ft1, fa5, fa3
    fmul.s ft2, fa2, fa4
    fsub.s ft1, ft1, ft2
    feq.s a0, fa1, fa1
    fdiv.s fa0, ft1, fa0
    bnez a0, .l354_2
    feq.s a0, fa0, fa0
    bnez a0, .l354_2
    feq.s a2, fa5, fa5
    feq.s a3, fa2, fa2
    beqz a1, .l354_3
    bnez a2, .l354_4
    bnez a3, .l354_4
.l354_3:
    fsub.s ft1, fa2, fa2
    feq.s a0, ft1, ft1
    beqz a3, .l354_5
    bnez a0, .l354_5
    fsub.s ft1, fa3, fa3
    feq.s a1, ft1, ft1
    bnez a1, .l354_6
    j .l354_7
.l354_5:
    fsub.s ft1, fa3, fa3
    feq.s a1, ft1, ft1
    and a1, a1, a2
    beqz a1, .l354_7
    fsub.s ft2, fa5, fa5
    feq.s a1, ft2, ft2
    bnez a1, .l354_7
.l354_6:
    fsub.s ft1, fa4, fa4
    feq.s a1, ft1, ft1
    beqz a1, .l354_8
    xori a0, a0, 1
    and a0, a3, a0
    fcvt.s.w fa1, a0
    fsgnj.s fa2, fa1, fa2
    beqz a2, .l354_9
    fsub.s fa1, fa5, fa5
    feq.s a0, fa1, fa1
    xori a0, a0, 1
    fcvt.s.w ft0, a0
.l354_9:
    fsgnj.s fa5, ft0, fa5
    fmul.s fa1, fa2, fa3
    fmul.s fa0, fa5, fa4
    fadd.s fa1, fa0, fa1
    fli.s fa0, inf
    fmul.s fa1, fa1, fa0
    fmul.s fa5, fa5, fa3
    fmul.s fa4, fa2, fa4
    j .l354_10
.l354_4:
    fli.s fa4, inf
    fsgnj.s fa4, fa4, fa3
    fmul.s fa1, fa4, fa2
    fmul.s fa0, fa4, fa5
    j .l354_2
.l354_1:
    fmv.w.x fa1, zero
    beqz a2, .l354_11
    fsgnj.s fa2, fa1, fa2
.l354_11:
    beqz a0, .l354_0
    fsgnj.s fa5, fa1, fa5
    j .l354_0
.l354_8:
    fsub.s ft1, fa3, fa3
.l354_7:
    feq.s a2, fa3, fa3
    feq.s a1, fa4, fa4
    feq.s a3, ft1, ft1
    beqz a2, .l354_12
    beqz a3, .l354_13
.l354_12:
    fsub.s ft0, fa4, fa4
    feq.s a4, ft0, ft0
    bnez a4, .l354_2
    and a0, a0, a1
.l354_13:
    beqz a0, .l354_2
    fsub.s ft0, fa5, fa5
    feq.s a0, ft0, ft0
    beqz a0, .l354_2
    xori a0, a3, 1
    and a0, a2, a0
    fcvt.s.w fa1, a0
    fmv.w.x fa0, zero
    fsgnj.s fa3, fa1, fa3
    fmv.s fa1, fa0
    beqz a1, .l354_14
    fsub.s fa1, fa4, fa4
    feq.s a0, fa1, fa1
    xori a0, a0, 1
    fcvt.s.w fa1, a0
.l354_14:
    fsgnj.s fa4, fa1, fa4
    fmul.s fa1, fa3, fa2
    fmul.s ft0, fa4, fa5
    fadd.s fa1, ft0, fa1
    fmul.s fa1, fa1, fa0
    fmul.s fa5, fa3, fa5
    fmul.s fa4, fa4, fa2
.l354_10:
    fsub.s fa5, fa5, fa4
    fmul.s fa0, fa5, fa0
.l354_2:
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
    bnez a3, .l368_0
    beqz a2, .l368_1
    sll a1, a1, a2
    neg a3, a2
    srl a3, a0, a3
    or a1, a1, a3
    sll a0, a0, a2
.l368_1:
    ret
.l368_0:
    sll a1, a0, a2
    li a0, 0
    ret

__lshrdi3:
    andi a3, a2, 32
    bnez a3, .l369_0
    beqz a2, .l369_1
    neg a3, a2
    sll a3, a1, a3
    srl a1, a1, a2
    srl a0, a0, a2
    or a0, a3, a0
.l369_1:
    ret
.l369_0:
    srl a0, a1, a2
    li a1, 0
    ret

__ashrdi3:
    andi a4, a2, 32
    mv a3, a1
    bnez a4, .l370_0
    beqz a2, .l370_1
    sra a1, a3, a2
    srl a0, a0, a2
    neg a2, a2
    sll a2, a3, a2
    or a0, a2, a0
    ret
.l370_0:
    srai a1, a3, 31
    sra a0, a3, a2
    ret
.l370_1:
    mv a1, a3
    ret

__cmpdi2:
    beq a1, a3, .l371_0
    slt a4, a1, a3
    j .l371_1
.l371_0:
    sltu a4, a0, a2
.l371_1:
    xor a1, a1, a3
    xor a0, a0, a2
    or a0, a0, a1
    snez a0, a0
    addi a0, a0, 1
    addi a4, a4, -1
    and a0, a4, a0
    ret

__ucmpdi2:
    beq a1, a3, .l372_0
    sltu a4, a1, a3
    j .l372_1
.l372_0:
    sltu a4, a0, a2
.l372_1:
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
    beqz a1, .l373_0
.l373_1:
    slli a3, a1, 31
    srai a3, a3, 31
    and a3, a3, a0
    add a2, a3, a2
    srli a1, a1, 1
    slli a0, a0, 1
    bnez a1, .l373_1
.l373_0:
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
    beqz s0, .l382_0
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
.l382_0:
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
    bnez a4, .l392_0
    sw a2, 0(a0)
    sw a3, 4(a0)
    j .l392_1
.l392_0:
    sw a5, 0(a1)
    sw a6, 4(a1)
.l392_1:
    seqz a0, a4
    ret

__clzsi2:
    li a1, 0
    li a2, 16
.l393_0:
    neg a3, a2
    srl a3, a0, a3
    snez a3, a3
    addi a3, a3, -1
    and a3, a3, a2
    sll a0, a0, a3
    srli a2, a2, 1
    add a1, a3, a1
    bnez a2, .l393_0
    mv a0, a1
    ret

__clzdi2:
    beqz a1, .l394_0
    li a0, 0
    li a2, 16
.l394_1:
    neg a3, a2
    srl a3, a1, a3
    snez a3, a3
    addi a3, a3, -1
    and a3, a3, a2
    sll a1, a1, a3
    srli a2, a2, 1
    add a0, a3, a0
    bnez a2, .l394_1
    ret
.l394_0:
    li a2, 16
.l394_2:
    neg a3, a2
    srl a3, a0, a3
    snez a3, a3
    addi a3, a3, -1
    and a3, a3, a2
    sll a0, a0, a3
    srli a2, a2, 1
    add a1, a3, a1
    bnez a2, .l394_2
    addi a0, a1, 32
    ret

__ctzsi2:
    li a1, 0
    neg a2, a0
    and a0, a2, a0
    li a2, 16
.l395_0:
    neg a3, a2
    srl a3, a0, a3
    snez a3, a3
    addi a3, a3, -1
    and a3, a3, a2
    sll a0, a0, a3
    srli a2, a2, 1
    add a1, a3, a1
    bnez a2, .l395_0
    li a0, 31
    sub a0, a0, a1
    ret

__ctzdi2:
    beqz a0, .l396_0
    li a1, 0
    neg a2, a0
    and a0, a2, a0
    li a2, 16
.l396_1:
    neg a3, a2
    srl a3, a0, a3
    snez a3, a3
    addi a3, a3, -1
    and a3, a3, a2
    sll a0, a0, a3
    srli a2, a2, 1
    add a1, a3, a1
    bnez a2, .l396_1
    li a0, 31
    sub a0, a0, a1
    ret
.l396_0:
    neg a2, a1
    and a1, a2, a1
    li a2, 16
.l396_2:
    neg a3, a2
    srl a3, a1, a3
    snez a3, a3
    addi a3, a3, -1
    and a3, a3, a2
    sll a1, a1, a3
    srli a2, a2, 1
    add a0, a3, a0
    bnez a2, .l396_2
    li a1, 63
    sub a0, a1, a0
    ret

__ffsdi2:
    or a2, a0, a1
    beqz a2, .l397_0
    addi sp, sp, -16
    sw ra, 12(sp)
    call __ctzdi2
    addi a0, a0, 1
    lw ra, 12(sp)
    addi sp, sp, 16
    ret
.l397_0:
    li a0, 0
    ret

__ffssi2:
    beqz a0, .l398_0
    li a1, 0
    neg a2, a0
    and a0, a2, a0
    li a2, 16
.l398_1:
    neg a3, a2
    srl a3, a0, a3
    snez a3, a3
    addi a3, a3, -1
    and a3, a3, a2
    sll a0, a0, a3
    srli a2, a2, 1
    add a1, a3, a1
    bnez a2, .l398_1
    li a0, 32
    sub a0, a0, a1
.l398_0:
    ret

ffs:
    beqz a0, .l399_0
    li a1, 0
    neg a2, a0
    and a0, a2, a0
    li a2, 16
.l399_1:
    neg a3, a2
    srl a3, a0, a3
    snez a3, a3
    addi a3, a3, -1
    and a3, a3, a2
    sll a0, a0, a3
    srli a2, a2, 1
    add a1, a3, a1
    bnez a2, .l399_1
    li a0, 32
    sub a0, a0, a1
.l399_0:
    ret

ffsll:
    or a2, a0, a1
    beqz a2, .l400_0
    addi sp, sp, -16
    sw ra, 12(sp)
    call __ctzdi2
    addi a0, a0, 1
    lw ra, 12(sp)
    addi sp, sp, 16
    ret
.l400_0:
    li a0, 0
    ret

ffsl:
    beqz a0, .l401_0
    addi sp, sp, -16
    sw ra, 12(sp)
    srai a1, a0, 31
    call __ctzdi2
    addi a0, a0, 1
    lw ra, 12(sp)
    addi sp, sp, 16
.l401_0:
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
    beqz a2, .l408_0
    li a3, 31
    bne a2, a3, .l408_1
    slli a2, a0, 13
    snez a0, a0
    slli a0, a0, 22
    or a1, a2, a1
    or a0, a1, a0
    lui a1, 522240
    or a0, a0, a1
    j .l408_2
.l408_0:
    fcvt.s.wu fa5, a0
    lui a0, 210944
    fmv.w.x fa4, a0
    fmul.s fa0, fa5, fa4
    beqz a1, .l408_3
    fneg.s fa0, fa0
.l408_3:
    ret
.l408_1:
    slli a2, a2, 23
    slli a0, a0, 13
    or a0, a2, a0
    lui a2, 229376
    add a1, a1, a2
    add a0, a0, a1
.l408_2:
    fmv.w.x fa0, a0
    ret

__lasm_from_half.ilp32:
    srli a1, a0, 15
    slli a1, a1, 31
    slli a2, a0, 17
    srli a2, a2, 27
    andi a0, a0, 1023
    beqz a2, .l409_0
    li a3, 31
    bne a2, a3, .l409_1
    slli a2, a0, 13
    snez a0, a0
    slli a0, a0, 22
    or a1, a2, a1
    or a0, a1, a0
    lui a1, 522240
    or a0, a0, a1
    j .l409_2
.l409_0:
    fcvt.s.wu fa5, a0
    lui a0, 210944
    fmv.w.x fa4, a0
    fmul.s fa5, fa5, fa4
    beqz a1, .l409_3
    fneg.s fa5, fa5
    j .l409_3
.l409_1:
    slli a2, a2, 23
    slli a0, a0, 13
    or a0, a2, a0
    lui a2, 229376
    add a1, a1, a2
    add a0, a0, a1
.l409_2:
    fmv.w.x fa5, a0
.l409_3:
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
    bne a5, a6, .l410_0
    or a5, a0, a1
    sll a3, a3, a2
    beqz a5, .l410_1
    addi a5, a2, -1
    li a7, 1
    li a6, 20
    sub a6, a6, a2
    sll a5, a7, a5
    bltz a6, .l410_2
    srl a0, a1, a6
    j .l410_3
.l410_0:
    srai a6, a3, 1
    add a5, a6, a5
    addi a5, a5, -1023
    bge a5, a3, .l410_4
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
    blt a1, a7, .l410_5
    li a1, 54
.l410_5:
    add a3, a6, a3
    seqz a6, a0
    blez a5, .l410_6
    li a1, 52
    sub a1, a1, a2
.l410_6:
    add a6, a3, a6
    li a3, -1
    sll a3, a3, a1
    addi t3, a1, -32
    not t1, a1
    bltz t3, .l410_7
    mv a7, a3
    j .l410_8
.l410_4:
    sll a0, a3, a2
    or a0, a4, a0
    ret
.l410_1:
    li a0, 0
    j .l410_9
.l410_2:
    li a6, 52
    sub a2, a6, a2
    srl a0, a0, a2
    not a2, a2
    slli a1, a1, 1
    sll a1, a1, a2
    or a0, a0, a1
.l410_3:
    or a0, a5, a0
.l410_9:
    or a0, a3, a0
    j .l410_10
.l410_7:
    lui a7, 524288
    addi a7, a7, -1
    srl a7, a7, t1
    or a7, a3, a7
.l410_8:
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
    bltz t3, .l410_11
    srl a1, a6, a1
    j .l410_12
.l410_11:
    slli a6, a6, 1
    sll a6, a6, t1
    srl a1, a0, a1
    or a1, a1, a6
.l410_12:
    and a0, a0, t4
    and a6, t6, t5
    sll a2, t2, a2
    addi t0, t0, -1
    and a2, t0, a2
    beq a3, a7, .l410_13
    sltu t0, a7, a3
    j .l410_14
.l410_13:
    sltu t0, a6, a0
.l410_14:
    add a1, a2, a1
    bnez t0, .l410_15
    xor a0, a0, a6
    xor a2, a3, a7
    or a0, a0, a2
    seqz a5, a0
    and a5, a5, a1
.l410_15:
    add a0, a5, a1
.l410_10:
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
    beqz t1, .l432_0
    lui t1, 8
    addi t1, t1, -1
    blt a3, t1, .l432_1
    li a5, 0
    li a4, 0
    lui a3, 524272
    or a2, a2, a3
    j .l432_2
.l432_0:
    li a5, 0
    li a4, 0
    j .l432_2
.l432_1:
    bgtz a3, .l432_3
    li t3, 1
    sub t2, t3, a3
    li t1, 128
    blt t2, t1, .l432_4
    li t2, 128
.l432_4:
    li t1, 127
    bgeu t1, t2, .l432_5
    li t1, 0
    li a6, 0
    li a5, 0
    j .l432_6
.l432_5:
    li t1, -63
    blt t1, a3, .l432_7
    addi a3, a3, 63
    seqz a3, a3
    neg t4, t2
    sll t3, t0, t4
    li t1, 96
    sub t5, t1, t2
    srai t1, t5, 31
    and t1, t1, t3
    bgez t5, .l432_8
    li t3, 128
    sub t3, t3, t2
    sll t4, a6, t4
    not t3, t3
    srli t5, t0, 1
    srl t3, t5, t3
    or t3, t4, t3
.l432_8:
    addi a3, a3, -1
    and t3, a3, t3
    and a3, a3, t1
    or a3, a3, a7
    or a7, t3, a5
    addi t3, t2, -96
    srl a5, a6, t2
    bltz t3, .l432_9
    mv t0, a5
    j .l432_10
.l432_7:
    not t3, t2
    addi t6, t2, -32
    srl a3, a6, t2
    bltz t6, .l432_11
    mv t1, a3
    j .l432_12
.l432_9:
    srl t0, t0, t2
    not t1, t2
    slli a6, a6, 1
    sll a6, a6, t1
    or t0, t0, a6
.l432_10:
    li t1, 0
    li a6, 0
    srai t2, t3, 31
    and a5, t2, a5
    or a3, a3, a7
    snez a3, a3
    or t3, t0, a3
    j .l432_6
.l432_11:
    srl t1, t0, t2
    slli t4, a6, 1
    sll t4, t4, t3
    or t1, t1, t4
.l432_12:
    li t4, 64
    sub t4, t4, t2
    neg t5, t2
    not t4, t4
    li s0, 32
    sub s0, s0, t2
    sll s2, t0, t5
    bltz s0, .l432_13
    mv t0, s2
    j .l432_14
.l432_13:
    sll a6, a6, t5
    srli t0, t0, 1
    srl t0, t0, t4
    or t0, a6, t0
.l432_14:
    srai a6, t6, 31
    srai s1, s0, 31
    and s2, s1, s2
    srl s3, a5, t2
    bltz t6, .l432_15
    mv t2, s3
    j .l432_16
.l432_15:
    srl t2, a7, t2
    slli t6, a5, 1
    sll t3, t6, t3
    or t2, t2, t3
.l432_16:
    and t3, a6, s3
    or t2, t2, s2
    sll t6, a7, t5
    bltz s0, .l432_17
    mv a7, t6
    j .l432_18
.l432_17:
    sll a5, a5, t5
    srli a7, a7, 1
    srl a7, a7, t4
    or a7, a5, a7
.l432_18:
    and a6, a6, a3
    or a5, t3, t0
    and a3, s1, t6
    or a3, a3, a7
    snez a3, a3
    or t3, t2, a3
.l432_6:
    li a3, 0
    sw t1, 0(a4)
    sw a6, 4(a4)
    sw t3, 8(a4)
    sw a5, 12(a4)
    mv a7, t3
    mv t0, t1
.l432_3:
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
    bltu a7, a6, .l432_19
    bne a6, a7, .l432_20
    andi a6, a5, 1
    beqz a6, .l432_20
.l432_19:
    addi a5, a5, 1
    seqz a6, a5
    add a4, a4, a6
    or a6, a5, a4
    seqz a6, a6
    add a6, t1, a6
    sltu a7, a6, t1
    add a3, a3, a7
    mv t1, a6
.l432_20:
    or a1, t1, a1
    or a2, a3, a2
.l432_2:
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
    beq a6, a5, .l433_0
    lw a0, 4(a2)
    and a7, a0, a5
    bne a7, a5, .l433_1
.l433_0:
    lui t0, 524288
    addi t0, t0, -1
    and a7, a4, t0
    beq a7, a5, .l433_2
    sltu t1, a5, a7
    j .l433_3
.l433_2:
    snez t1, a3
.l433_3:
    lui a0, 524280
    bnez t1, .l433_4
    lw t6, 12(a1)
    lw t4, 8(a1)
    lui t2, 524272
    xor a1, a7, t2
    or a1, a3, a1
    bnez a1, .l433_5
    or a1, t4, t6
    bnez a1, .l433_4
.l433_5:
    lw a1, 4(a2)
    lw a7, 0(a2)
    and t1, a1, t0
    beq t1, t2, .l433_6
    sltu t0, t2, t1
    beqz t0, .l433_7
    j .l433_4
.l433_1:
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
    bnez t0, .l433_8
    lw a7, 12(a2)
    lw t2, 8(a2)
    srli t3, a5, 31
    slli t4, a0, 1
    or t3, t4, t3
    slli t4, a5, 1
    or t2, t2, t4
    or a7, a7, t3
    or a7, t2, a7
    beqz a7, .l433_9
.l433_8:
    lui s9, 524288
    lui t2, 8
    srli s2, t1, 17
    addi t2, t2, -1
    beqz s2, .l433_10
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
    j .l433_11
.l433_6:
    snez t0, a7
    bnez t0, .l433_4
.l433_7:
    lw t0, 12(a2)
    lw a2, 8(a2)
    xor t1, t1, t2
    or t1, a7, t1
    bnez t1, .l433_12
    or t1, a2, t0
    beqz t1, .l433_12
.l433_4:
    li t4, 0
    li t6, 0
    li a3, 0
.l433_13:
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
.l433_10:
    slli t1, a4, 16
    srli t1, t1, 16
    or t3, a1, a3
    or t4, a6, t1
    or t3, t3, t4
    beqz t3, .l433_14
    or t3, a3, t1
    beqz t3, .l433_15
    li t4, 0
    li t3, 32
    li t5, 64
    li t6, 32
    mv s2, a3
    mv s1, t1
.l433_16:
    neg s5, t6
    sub s3, t3, t6
    srl s4, s1, s5
    bltz s3, .l433_17
    mv s5, s4
    j .l433_18
.l433_17:
    sub s6, t5, t6
    srl s5, s2, s5
    not s6, s6
    slli s7, s1, 1
    sll s6, s7, s6
    or s5, s5, s6
.l433_18:
    srai s3, s3, 31
    and s3, s3, s4
    or s3, s5, s3
    snez s3, s3
    addi s3, s3, -1
    and s3, s3, t6
    addi s5, s3, -32
    sll s4, s2, s3
    bltz s5, .l433_19
    mv s1, s4
    j .l433_20
.l433_19:
    sll s1, s1, s3
    not s6, s3
    srli s2, s2, 1
    srl s2, s2, s6
    or s1, s1, s2
.l433_20:
    srai s2, s5, 31
    and s2, s2, s4
    srli t6, t6, 1
    add t4, s3, t4
    bnez t6, .l433_16
    or t3, s2, s1
    seqz t3, t3
    add t4, t4, t3
    bnez t4, .l433_21
    mv t5, a3
    mv s1, a1
    mv t3, a6
    j .l433_22
.l433_12:
    bne a6, t2, .l433_23
    xor a2, a3, a7
    xor a6, a4, a1
    or a2, a2, a6
    beqz a2, .l433_24
    and a1, a1, a5
    lui a2, 524272
    beq a1, a2, .l433_4
    j .l433_24
.l433_9:
    li t4, 0
    li t6, 0
    and a3, a5, a3
    and a0, a0, a4
    j .l433_13
.l433_14:
    li s2, 0
    mv t5, a3
    mv s1, a1
    mv t3, a6
    j .l433_11
.l433_23:
    mv t4, a2
    mv t6, t0
    mv a3, a7
    mv a0, a1
    j .l433_13
.l433_15:
    li t4, 32
    li t5, 64
    li t6, 32
    mv s2, a1
    mv s1, a6
.l433_25:
    neg s5, t6
    sub s3, t4, t6
    srl s4, s1, s5
    bltz s3, .l433_26
    mv s5, s4
    j .l433_27
.l433_26:
    sub s6, t5, t6
    srl s5, s2, s5
    not s6, s6
    slli s7, s1, 1
    sll s6, s7, s6
    or s5, s5, s6
.l433_27:
    srai s3, s3, 31
    and s3, s3, s4
    or s3, s5, s3
    snez s3, s3
    addi s3, s3, -1
    and s3, s3, t6
    addi s5, s3, -32
    sll s4, s2, s3
    bltz s5, .l433_28
    mv s1, s4
    j .l433_29
.l433_28:
    sll s1, s1, s3
    not s6, s3
    srli s2, s2, 1
    srl s2, s2, s6
    or s1, s1, s2
.l433_29:
    srai s2, s5, 31
    and s2, s2, s4
    srli t6, t6, 1
    add t3, s3, t3
    bnez t6, .l433_25
    or t4, s2, s1
    seqz t4, t4
    add t3, t3, t4
    addi t4, t3, 64
.l433_21:
    li s1, 64
    not t3, t4
    srli t6, a1, 1
    sll t5, a6, t4
    blt t4, s1, .l433_30
    addi s3, t4, -96
    sll s2, a1, t4
    bltz s3, .l433_31
    mv t1, s2
    j .l433_32
.l433_30:
    addi s1, t4, -32
    sll s3, a3, t4
    bltz s1, .l433_33
    mv t1, s3
    j .l433_34
.l433_31:
    srl t1, t6, t3
    or t1, t5, t1
.l433_32:
    li s1, 0
    li t3, 0
    srai t5, s3, 31
    and t5, t5, s2
    j .l433_22
.l433_33:
    srli s2, a3, 1
    srl s2, s2, t3
    sll t1, t1, t4
    or t1, t1, s2
.l433_34:
    srai s2, s1, 31
    neg s4, t4
    li s5, 32
    sub s5, s5, t4
    srl s6, a6, s4
    bltz s5, .l433_35
    mv s4, s6
    j .l433_36
.l433_35:
    li s7, 64
    sub s7, s7, t4
    srl s4, a1, s4
    not s7, s7
    slli s8, a6, 1
    sll s7, s8, s7
    or s4, s4, s7
.l433_36:
    and s3, s2, s3
    sll s7, a1, t4
    srai s5, s5, 31
    and s5, s5, s6
    bltz s1, .l433_37
    mv t3, s7
    j .l433_38
.l433_37:
    srl t3, t6, t3
    or t3, t5, t3
.l433_38:
    or t1, s5, t1
    or t5, s4, s3
    and s1, s2, s7
.l433_22:
    li t6, 16
    sub s2, t6, t4
.l433_11:
    lw t6, 12(a2)
    lw t4, 8(a2)
    srli a2, a0, 16
    and s3, a2, t2
    beqz s3, .l433_39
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
    j .l433_40
.l433_39:
    lui a2, 16
    li t2, -1
    addi a2, a2, -1
    and s4, a5, t2
    and a7, a0, a2
    or a2, t4, s4
    or s3, t6, a7
    or a2, a2, s3
    beqz a2, .l433_41
    or a2, s4, a7
    beqz a2, .l433_42
    li a2, 0
    li s3, 32
    li s5, 64
    li s6, 32
    mv s8, s4
    mv t2, a7
.l433_43:
    neg s11, s6
    sub s9, s3, s6
    srl s10, t2, s11
    bltz s9, .l433_44
    mv s11, s10
    j .l433_45
.l433_44:
    sub ra, s5, s6
    srl s11, s8, s11
    not ra, ra
    slli s7, t2, 1
    sll s7, s7, ra
    or s11, s11, s7
.l433_45:
    srai s7, s9, 31
    and s7, s7, s10
    or s7, s11, s7
    snez s7, s7
    addi s7, s7, -1
    and s9, s7, s6
    addi s11, s9, -32
    sll s10, s8, s9
    bltz s11, .l433_46
    mv t2, s10
    j .l433_47
.l433_46:
    sll t2, t2, s9
    not s7, s9
    srli s8, s8, 1
    srl s7, s8, s7
    or t2, t2, s7
.l433_47:
    srai s7, s11, 31
    and s8, s7, s10
    srli s6, s6, 1
    add a2, s9, a2
    bnez s6, .l433_43
    or t2, s8, t2
    seqz t2, t2
    add a2, a2, t2
    bnez a2, .l433_48
    mv s6, t4
    mv s5, t6
    j .l433_49
.l433_41:
    li s3, 0
    mv s6, t4
    mv s5, t6
    j .l433_40
.l433_42:
    li s3, 32
    li s5, 64
    li s6, 32
    mv s8, t4
    mv s7, t6
.l433_50:
    neg s11, s6
    sub s9, s3, s6
    srl s10, s7, s11
    bltz s9, .l433_51
    mv s11, s10
    j .l433_52
.l433_51:
    sub t2, s5, s6
    srl s11, s8, s11
    not t2, t2
    slli ra, s7, 1
    sll t2, ra, t2
    or s11, s11, t2
.l433_52:
    srai t2, s9, 31
    and t2, t2, s10
    or t2, s11, t2
    snez t2, t2
    addi t2, t2, -1
    and s9, t2, s6
    addi s11, s9, -32
    sll s10, s8, s9
    bltz s11, .l433_53
    mv s7, s10
    j .l433_54
.l433_53:
    sll t2, s7, s9
    not s7, s9
    srli s8, s8, 1
    srl s7, s8, s7
    or s7, t2, s7
.l433_54:
    srai t2, s11, 31
    and s8, t2, s10
    srli s6, s6, 1
    add a2, s9, a2
    bnez s6, .l433_50
    or t2, s8, s7
    seqz t2, t2
    add a2, a2, t2
    addi a2, a2, 64
.l433_48:
    li t2, 64
    not s3, a2
    srli s6, t4, 1
    sll s5, t6, a2
    blt a2, t2, .l433_55
    addi s7, a2, -96
    sll s4, t4, a2
    lui s9, 524288
    bltz s7, .l433_56
    mv a7, s4
    j .l433_57
.l433_55:
    addi s7, a2, -32
    sll s9, s4, a2
    bltz s7, .l433_58
    mv t2, s9
    j .l433_59
.l433_56:
    srl a7, s6, s3
    or a7, s5, a7
.l433_57:
    li s6, 0
    li s5, 0
    srai t2, s7, 31
    and s4, t2, s4
    j .l433_60
.l433_58:
    srli t2, s4, 1
    srl t2, t2, s3
    sll a7, a7, a2
    or t2, a7, t2
.l433_59:
    srai s8, s7, 31
    neg s4, a2
    li a7, 32
    sub s10, a7, a2
    srl s11, t6, s4
    bltz s10, .l433_61
    mv s4, s11
    j .l433_62
.l433_61:
    li a7, 64
    sub a7, a7, a2
    srl s4, t4, s4
    not a7, a7
    slli ra, t6, 1
    sll a7, ra, a7
    or s4, s4, a7
.l433_62:
    and s9, s8, s9
    sll ra, t4, a2
    srai a7, s10, 31
    and s10, a7, s11
    bltz s7, .l433_63
    mv s5, ra
    j .l433_64
.l433_63:
    srl a7, s6, s3
    or s5, s5, a7
.l433_64:
    or a7, s10, t2
    or s4, s4, s9
    and s6, s8, ra
.l433_49:
    lui s9, 524288
.l433_60:
    li t2, 16
    sub s3, t2, a2
.l433_40:
    beqz t0, .l433_65
    srli a2, a5, 31
    slli t0, a0, 1
    or a2, t0, a2
    slli a5, a5, 1
    or a5, t4, a5
    or a2, t6, a2
    or a2, a5, a2
    beqz a2, .l433_66
    li a1, 0
    and a3, a4, s9
    and a2, a0, s9
    bge s2, s3, .l433_67
.l433_68:
    mv a0, a3
    mv t4, s2
    mv a4, t5
    mv t0, t1
    mv a5, s1
    mv a6, t3
    j .l433_69
.l433_65:
    mv a3, a5
    j .l433_13
.l433_66:
    mv t4, a1
    mv t6, a6
.l433_24:
    mv a0, a4
    j .l433_13
.l433_67:
    bne s2, s3, .l433_70
    xor a4, t5, s4
    xor a5, t1, a7
    beq t1, a7, .l433_71
    sltu a0, t1, a7
    j .l433_72
.l433_70:
    mv a0, a2
    mv t4, s3
    j .l433_73
.l433_71:
    sltu a0, t5, s4
.l433_72:
    or a4, a4, a5
    beq t3, s5, .l433_74
    sltu a5, t3, s5
    j .l433_75
.l433_74:
    sltu a5, s1, s6
.l433_75:
    beqz a4, .l433_76
    mv a5, a0
.l433_76:
    bnez a5, .l433_68
    mv a0, a2
    mv t4, s2
.l433_73:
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
.l433_69:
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
    blt s1, a4, .l433_77
    li t5, 128
.l433_77:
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
    bne s3, t4, .l433_78
    mv t4, t6
    j .l433_79
.l433_78:
    li t4, 128
    blt s1, t4, .l433_80
    li t4, 0
    or t1, t1, t6
    or t0, t0, t3
    or t0, t1, t0
    snez t1, t0
    li t0, 0
    li t3, 0
    j .l433_79
.l433_80:
    li t4, 64
    blt s1, t4, .l433_81
    addi t4, s1, -64
    seqz t4, t4
    neg s5, t5
    sll s2, t6, s5
    li s1, 96
    sub s6, s1, t5
    srai s1, s6, 31
    and s1, s1, s2
    bgez s6, .l433_82
    li s2, 128
    sub s2, s2, t5
    sll s5, t3, s5
    not s2, s2
    srli s6, t6, 1
    srl s2, s6, s2
    or s2, s5, s2
.l433_82:
    addi t4, t4, -1
    and s2, t4, s2
    and t4, t4, s1
    or t1, t4, t1
    or s1, s2, t0
    addi s2, t5, -96
    srl t0, t3, t5
    bltz s2, .l433_83
    mv t5, t0
    j .l433_84
.l433_81:
    not s2, t5
    addi s7, t5, -32
    srl s1, t3, t5
    bltz s7, .l433_85
    mv t4, s1
    j .l433_86
.l433_83:
    srl t4, t6, t5
    not t5, t5
    slli t3, t3, 1
    sll t3, t3, t5
    or t5, t4, t3
.l433_84:
    li t4, 0
    li t3, 0
    srai t6, s2, 31
    and t0, t6, t0
    or t1, t1, s1
    j .l433_87
.l433_85:
    srl t4, t6, t5
    slli s5, t3, 1
    sll s5, s5, s2
    or t4, t4, s5
.l433_86:
    li s5, 64
    sub s5, s5, t5
    neg s6, t5
    not s5, s5
    li s8, 32
    sub s8, s8, t5
    sll s10, t6, s6
    bltz s8, .l433_88
    mv t6, s10
    j .l433_89
.l433_88:
    sll t3, t3, s6
    srli t6, t6, 1
    srl t6, t6, s5
    or t6, t3, t6
.l433_89:
    srai t3, s7, 31
    srai s9, s8, 31
    and s10, s9, s10
    srl s11, t0, t5
    bltz s7, .l433_90
    mv t5, s11
    j .l433_91
.l433_90:
    srl t5, t1, t5
    slli s7, t0, 1
    sll s2, s7, s2
    or t5, t5, s2
.l433_91:
    and s2, t3, s11
    or t5, s10, t5
    sll s7, t1, s6
    bltz s8, .l433_92
    mv t1, s7
    j .l433_93
.l433_92:
    sll t0, t0, s6
    srli t1, t1, 1
    srl t1, t1, s5
    or t1, t0, t1
.l433_93:
    and t3, t3, s1
    or t0, t6, s2
    and t6, s9, s7
    or t1, t6, t1
.l433_87:
    snez t1, t1
    or t1, t5, t1
.l433_79:
    or a5, a5, a6
    srli a6, a7, 2
    or a7, s4, t2
    xor t2, a1, a1
    xor a0, a2, a0
    or a0, t2, a0
    or a3, a3, a4
    bnez a0, .l433_94
    add a4, t1, a3
    sltu a3, a4, t1
    add a0, t0, a7
    add a0, a0, a3
    beq a0, t0, .l433_95
    sltu a3, a0, t0
.l433_95:
    add a5, t4, a5
    sltu a7, a5, t4
    add a6, t3, a6
    add a7, a6, a7
    add a6, a5, a3
    sltu a5, a6, a5
    add a5, a7, a5
    j .l433_96
.l433_94:
    sltu a0, a5, t4
    sub a4, a6, t3
    sub a4, a4, a0
    sltu a0, a3, t1
    sub a6, a5, t4
    mv t2, a0
    beq a7, t0, .l433_97
    sltu t2, a7, t0
.l433_97:
    sltu a5, a6, t2
    sub a5, a4, a5
    sub a6, a6, t2
    sub a4, a7, t0
    sub a0, a4, a0
    sub a4, a3, t1
.l433_96:
    or a3, a6, a4
    or a7, a5, a0
    or a3, a3, a7
    beqz a3, .l433_98
    or a3, a6, a5
    addi s3, s3, 2
    beqz a3, .l433_99
    li a7, 0
    li a3, 32
    li t0, 64
    li t1, 32
    mv t3, a6
    mv t2, a5
.l433_100:
    neg t6, t1
    sub t4, a3, t1
    srl t5, t2, t6
    bltz t4, .l433_101
    mv t6, t5
    j .l433_102
.l433_101:
    sub s1, t0, t1
    srl t6, t3, t6
    not s1, s1
    slli s2, t2, 1
    sll s1, s2, s1
    or t6, t6, s1
.l433_102:
    srai t4, t4, 31
    and t4, t4, t5
    or t4, t6, t4
    snez t4, t4
    addi t4, t4, -1
    and t4, t4, t1
    addi t6, t4, -32
    sll t5, t3, t4
    bltz t6, .l433_103
    mv t2, t5
    j .l433_104
.l433_103:
    sll t2, t2, t4
    not s1, t4
    srli t3, t3, 1
    srl t3, t3, s1
    or t2, t2, t3
.l433_104:
    srai t3, t6, 31
    and t3, t3, t5
    srli t1, t1, 1
    add a7, t4, a7
    bnez t1, .l433_100
    or a3, t3, t2
    seqz a3, a3
    add a7, a7, a3
    sub a3, s3, a7
    bnez a7, .l433_105
    sw a6, 24(sp)
    sw a5, 28(sp)
    j .l433_106
.l433_98:
    li t4, 0
    li t6, 0
    li a0, 0
    j .l433_13
.l433_99:
    li a7, 32
    li t0, 64
    li t1, 32
    mv t3, a4
    mv t2, a0
.l433_107:
    neg t6, t1
    sub t4, a7, t1
    srl t5, t2, t6
    bltz t4, .l433_108
    mv t6, t5
    j .l433_109
.l433_108:
    sub s1, t0, t1
    srl t6, t3, t6
    not s1, s1
    slli s2, t2, 1
    sll s1, s2, s1
    or t6, t6, s1
.l433_109:
    srai t4, t4, 31
    and t4, t4, t5
    or t4, t6, t4
    snez t4, t4
    addi t4, t4, -1
    and t4, t4, t1
    addi t6, t4, -32
    sll t5, t3, t4
    bltz t6, .l433_110
    mv t2, t5
    j .l433_111
.l433_110:
    sll t2, t2, t4
    not s1, t4
    srli t3, t3, 1
    srl t3, t3, s1
    or t2, t2, t3
.l433_111:
    srai t3, t6, 31
    and t3, t3, t5
    srli t1, t1, 1
    add a3, t4, a3
    bnez t1, .l433_107
    or a7, t3, t2
    seqz a7, a7
    add a3, a3, a7
    addi a7, a3, 64
    sub a3, s3, a7
.l433_105:
    li t0, 64
    blt a7, t0, .l433_112
    addi a6, a7, -96
    sll a5, a4, a7
    bltz a6, .l433_113
    mv a0, a5
    j .l433_114
.l433_112:
    not t0, a7
    addi t1, a7, -32
    sll t2, a6, a7
    bltz t1, .l433_115
    mv a6, t2
    j .l433_116
.l433_113:
    not t0, a7
    srli a4, a4, 1
    srl a4, a4, t0
    sll a0, a0, a7
    or a0, a0, a4
.l433_114:
    srai a4, a6, 31
    and a4, a4, a5
    sw a4, 24(sp)
    sw a0, 28(sp)
    sw zero, 36(sp)
    sw zero, 32(sp)
    j .l433_117
.l433_115:
    srli a6, a6, 1
    srl a6, a6, t0
    sll a5, a5, a7
    or a6, a5, a6
.l433_116:
    srai a5, t1, 31
    and t2, a5, t2
    neg t5, a7
    li t3, 32
    sub t3, t3, a7
    srl t4, a0, t5
    bltz t3, .l433_118
    mv t5, t4
    j .l433_119
.l433_118:
    li t6, 64
    sub t6, t6, a7
    srl t5, a4, t5
    not t6, t6
    slli s1, a0, 1
    sll t6, s1, t6
    or t5, t5, t6
.l433_119:
    srai t3, t3, 31
    and t3, t3, t4
    or a6, t3, a6
    or t2, t5, t2
    sw a6, 28(sp)
    sw t2, 24(sp)
    sll a6, a4, a7
    bltz t1, .l433_120
    mv a0, a6
    j .l433_121
.l433_120:
    srli a4, a4, 1
    srl a4, a4, t0
    sll a0, a0, a7
    or a0, a0, a4
.l433_121:
    and a4, a5, a6
.l433_106:
    sw a4, 32(sp)
    sw a0, 36(sp)
.l433_117:
    mv a0, sp
    addi a4, sp, 24
    call __lasm_quad_pack
    lw a0, 12(sp)
    lw a3, 8(sp)
    lw t6, 4(sp)
    lw t4, 0(sp)
    j .l433_13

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
    beq t1, a5, .l435_0
    sltu t2, a5, t1
    j .l435_1
.l435_0:
    snez t2, a4
.l435_1:
    lw a6, 12(a1)
    lw t0, 8(a1)
    lw a5, 4(a1)
    lw a7, 0(a1)
    lw a1, 4(a2)
    lw a0, 0(a2)
    bnez t2, .l435_2
    or a2, a0, a1
    beqz a2, .l435_3
    lui a2, 524272
    xor a2, t1, a2
    or a2, a4, a2
    bnez a2, .l435_3
.l435_2:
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
    j .l435_4
.l435_3:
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
.l435_4:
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
    beq a1, t3, .l436_0
    and a1, t1, t3
    beq a1, t3, .l436_0
    srli a2, a4, 31
    slli a1, a7, 1
    or a2, a1, a2
    slli t3, a4, 1
    or t3, t3, a3
    or a2, a2, a5
    or a2, t3, a2
    beqz a2, .l436_1
    srli a2, t0, 31
    slli t3, t1, 1
    or a2, t3, a2
    slli t3, t0, 1
    or t3, t3, a0
    or a2, a2, a6
    or a2, t3, a2
    beqz a2, .l436_1
    lui t3, 8
    addi t3, t3, -1
    srli a1, a1, 17
    addi t4, t4, 1
    beqz a1, .l436_2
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
    j .l436_3
.l436_0:
    and t6, a7, t2
    and t5, a4, t4
    beq t6, t3, .l436_4
    sltu a2, t3, t6
    j .l436_5
.l436_1:
    li a0, 0
    li a3, 0
    li a4, 0
    mv s7, s8
    j .l436_6
.l436_4:
    snez a2, t5
.l436_5:
    lui s7, 524280
    bnez a2, .l436_7
    or a2, a3, a5
    beqz a2, .l436_8
    lui a2, 524272
    xor a2, t6, a2
    or a2, t5, a2
    beqz a2, .l436_7
.l436_8:
    and t2, t1, t2
    lui a2, 524272
    and t4, t0, t4
    beq t2, a2, .l436_9
    sltu a2, a2, t2
    beqz a2, .l436_10
    j .l436_7
.l436_2:
    slli a7, a7, 16
    srli a7, a7, 16
    or a1, a4, a3
    or a2, a7, a5
    or a1, a1, a2
    beqz a1, .l436_11
    or a1, a4, a7
    beqz a1, .l436_12
    li a1, 0
    li t5, 32
    li t6, 64
    li s1, 32
    mv s3, a4
    mv s2, a7
.l436_13:
    neg a2, s1
    sub s4, t5, s1
    srl s5, s2, a2
    bltz s4, .l436_14
    mv a2, s5
    j .l436_15
.l436_14:
    sub s6, t6, s1
    srl a2, s3, a2
    not s6, s6
    slli s7, s2, 1
    sll s6, s7, s6
    or a2, a2, s6
.l436_15:
    srai s4, s4, 31
    and s4, s4, s5
    or a2, a2, s4
    snez a2, a2
    addi a2, a2, -1
    and s4, a2, s1
    addi s6, s4, -32
    sll s5, s3, s4
    bltz s6, .l436_16
    mv s2, s5
    j .l436_17
.l436_16:
    sll a2, s2, s4
    not s2, s4
    srli s3, s3, 1
    srl s2, s3, s2
    or s2, a2, s2
.l436_17:
    srai a2, s6, 31
    and s3, a2, s5
    srli s1, s1, 1
    add a1, s4, a1
    bnez s1, .l436_13
    or a2, s3, s2
    seqz a2, a2
    add a1, a1, a2
    bnez a1, .l436_18
    j .l436_19
.l436_9:
    snez a2, t4
    bnez a2, .l436_7
.l436_10:
    or a2, a0, a6
    beqz a2, .l436_20
    lui a2, 524272
    xor a2, t2, a2
    or a2, t4, a2
    beqz a2, .l436_7
.l436_20:
    srli a2, a4, 31
    slli a7, a7, 1
    or a2, a7, a2
    slli a4, a4, 1
    or a3, a4, a3
    or a2, a2, a5
    or a2, a3, a2
    beqz a2, .l436_7
    srli a2, t0, 31
    slli t1, t1, 1
    or a2, t1, a2
    slli t0, t0, 1
    or a0, t0, a0
    or a2, a2, a6
    or a0, a0, a2
    beqz a0, .l436_21
    li a0, 0
    li a3, 0
    li a4, 0
    or s7, s8, t3
    j .l436_6
.l436_11:
    sw zero, 4(sp)
    j .l436_3
.l436_12:
    li t5, 32
    li t6, 64
    li s1, 32
    mv s3, a3
    mv s2, a5
.l436_22:
    neg a2, s1
    sub s4, t5, s1
    srl s5, s2, a2
    bltz s4, .l436_23
    mv a2, s5
    j .l436_24
.l436_23:
    sub s6, t6, s1
    srl a2, s3, a2
    not s6, s6
    slli s7, s2, 1
    sll s6, s7, s6
    or a2, a2, s6
.l436_24:
    srai s4, s4, 31
    and s4, s4, s5
    or a2, a2, s4
    snez a2, a2
    addi a2, a2, -1
    and s4, a2, s1
    addi s6, s4, -32
    sll s5, s3, s4
    bltz s6, .l436_25
    mv s2, s5
    j .l436_26
.l436_25:
    sll a2, s2, s4
    not s2, s4
    srli s3, s3, 1
    srl s2, s3, s2
    or s2, a2, s2
.l436_26:
    srai a2, s6, 31
    and s3, a2, s5
    srli s1, s1, 1
    add a1, s4, a1
    bnez s1, .l436_22
    or a2, s3, s2
    seqz a2, a2
    add a1, a1, a2
    addi a1, a1, 64
.l436_18:
    li a2, 64
    blt a1, a2, .l436_27
    addi t5, a1, -96
    sll a4, a3, a1
    bltz t5, .l436_28
    mv a7, a4
    j .l436_29
.l436_27:
    not t5, a1
    addi t6, a1, -32
    sll s2, a4, a1
    bltz t6, .l436_30
    mv a4, s2
    j .l436_31
.l436_28:
    not a2, a1
    srli a3, a3, 1
    srl a2, a3, a2
    sll a3, a5, a1
    or a7, a3, a2
.l436_29:
    li a3, 0
    li a5, 0
    srai a2, t5, 31
    and a4, a2, a4
    j .l436_19
.l436_30:
    srli a4, a4, 1
    srl a2, a4, t5
    sll a4, a7, a1
    or a4, a4, a2
.l436_31:
    srai s1, t6, 31
    neg a2, a1
    li a7, 32
    sub a7, a7, a1
    srl s4, a5, a2
    bltz a7, .l436_32
    mv s3, s4
    j .l436_33
.l436_32:
    li s3, 64
    sub s3, s3, a1
    srl a2, a3, a2
    not s3, s3
    slli s5, a5, 1
    sll s3, s5, s3
    or s3, a2, s3
.l436_33:
    and s2, s1, s2
    srai a2, a7, 31
    and a7, a2, s4
    sll s4, a3, a1
    bltz t6, .l436_34
    mv a5, s4
    j .l436_35
.l436_34:
    srli a3, a3, 1
    srl a2, a3, t5
    sll a5, a5, a1
    or a5, a5, a2
.l436_35:
    or a7, a7, a4
    or a4, s3, s2
    and a3, s1, s4
.l436_19:
    li a2, 16
    sub a2, a2, a1
    sw a2, 4(sp)
.l436_3:
    srli a1, t1, 16
    and a1, a1, t3
    sw s8, 12(sp)
    beqz a1, .l436_36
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
    j .l436_37
.l436_36:
    lui a1, 16
    li a2, -1
    addi a1, a1, -1
    and t0, t0, a2
    and t1, t1, a1
    or a1, t0, a0
    or a2, t1, a6
    or a1, a1, a2
    beqz a1, .l436_38
    li t2, 0
    li t3, 32
    li t4, 64
    li t5, 32
    or a1, t0, t1
    beqz a1, .l436_39
    mv s1, t0
    mv t6, t1
.l436_40:
    neg a2, t5
    sub a1, t3, t5
    srl s2, t6, a2
    bltz a1, .l436_41
    mv a2, s2
    j .l436_42
.l436_41:
    sub s3, t4, t5
    srl a2, s1, a2
    not s3, s3
    slli s4, t6, 1
    sll s3, s4, s3
    or a2, a2, s3
.l436_42:
    srai a1, a1, 31
    and a1, a1, s2
    or a1, a2, a1
    snez a1, a1
    addi a1, a1, -1
    and a1, a1, t5
    addi s3, a1, -32
    sll s2, s1, a1
    bltz s3, .l436_43
    mv t6, s2
    j .l436_44
.l436_43:
    sll a2, t6, a1
    not t6, a1
    srli s1, s1, 1
    srl t6, s1, t6
    or t6, a2, t6
.l436_44:
    srai a2, s3, 31
    and s1, a2, s2
    srli t5, t5, 1
    add t2, a1, t2
    bnez t5, .l436_40
    or a1, s1, t6
    seqz a1, a1
    add t2, t2, a1
    bnez t2, .l436_45
    j .l436_46
.l436_38:
    sw zero, 0(sp)
    j .l436_37
.l436_39:
    mv s1, a0
    mv t6, a6
.l436_47:
    neg a2, t5
    sub a1, t3, t5
    srl s2, t6, a2
    bltz a1, .l436_48
    mv a2, s2
    j .l436_49
.l436_48:
    sub s3, t4, t5
    srl a2, s1, a2
    not s3, s3
    slli s4, t6, 1
    sll s3, s4, s3
    or a2, a2, s3
.l436_49:
    srai a1, a1, 31
    and a1, a1, s2
    or a1, a2, a1
    snez a1, a1
    addi a1, a1, -1
    and a1, a1, t5
    addi s3, a1, -32
    sll s2, s1, a1
    bltz s3, .l436_50
    mv t6, s2
    j .l436_51
.l436_50:
    sll a2, t6, a1
    not t6, a1
    srli s1, s1, 1
    srl t6, s1, t6
    or t6, a2, t6
.l436_51:
    srai a2, s3, 31
    and s1, a2, s2
    srli t5, t5, 1
    add t2, a1, t2
    bnez t5, .l436_47
    or a1, s1, t6
    seqz a1, a1
    add a1, t2, a1
    addi t2, a1, 64
.l436_45:
    li a1, 64
    blt t2, a1, .l436_52
    addi t3, t2, -96
    sll t0, a0, t2
    bltz t3, .l436_53
    mv t1, t0
    j .l436_54
.l436_52:
    not t3, t2
    addi t4, t2, -32
    sll t6, t0, t2
    bltz t4, .l436_55
    mv t0, t6
    j .l436_56
.l436_53:
    not a1, t2
    srli a0, a0, 1
    srl a0, a0, a1
    sll a1, a6, t2
    or t1, a1, a0
.l436_54:
    li a0, 0
    li a6, 0
    srai a1, t3, 31
    and t0, a1, t0
    j .l436_46
.l436_55:
    srli a1, t0, 1
    srl a1, a1, t3
    sll a2, t1, t2
    or t0, a2, a1
.l436_56:
    srai t5, t4, 31
    neg a1, t2
    li a2, 32
    sub t1, a2, t2
    srl s1, a6, a1
    bltz t1, .l436_57
    mv a1, s1
    j .l436_58
.l436_57:
    li a2, 64
    sub a2, a2, t2
    srl a1, a0, a1
    not a2, a2
    slli s2, a6, 1
    sll a2, s2, a2
    or a1, a1, a2
.l436_58:
    and t6, t5, t6
    srai a2, t1, 31
    and t1, a2, s1
    sll s1, a0, t2
    bltz t4, .l436_59
    mv a6, s1
    j .l436_60
.l436_59:
    srli a0, a0, 1
    srl a0, a0, t3
    sll a2, a6, t2
    or a6, a2, a0
.l436_60:
    or t1, t1, t0
    or t0, a1, t6
    and a0, t5, s1
.l436_46:
    li a1, 16
    sub a1, a1, t2
    sw a1, 0(sp)
.l436_37:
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
    beq a6, s10, .l436_61
    sltu a5, a6, s10
.l436_61:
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
    beq s2, s8, .l436_62
    sltu s6, s2, s8
    j .l436_63
.l436_62:
    sltu s6, s1, s7
.l436_63:
    lw s7, 12(sp)
    add s11, s11, ra
    mulhu a7, t1, t2
    sltu t1, s3, t6
    add s10, s3, s10
    add s4, s4, s5
    beqz a1, .l436_64
    mv a5, s6
.l436_64:
    add a1, a7, t1
    sltu s3, s10, s3
    add t1, a6, s4
    add a7, s9, t5
    sltu t3, a7, s9
    add t1, t1, t3
    add t6, s10, s11
    beq t1, a6, .l436_65
    sltu t3, t1, a6
.l436_65:
    add a1, a1, s3
    sltu s3, t6, s10
    mul a4, t0, a4
    add a6, s1, t3
    sltu a2, a6, s1
    add s2, s2, a2
    or a2, a6, s2
    seqz t3, a2
    beq t1, s4, .l436_66
    sltu t5, t1, s4
    j .l436_67
.l436_66:
    sltu t5, a7, t5
.l436_67:
    add t0, a1, s3
    mul a1, a0, a3
    and a2, t3, t5
    add a3, a6, a4
    sltu a4, a3, a6
    add a0, s2, t4
    add a0, a0, a4
    add a5, a2, a5
    beq a0, s2, .l436_68
    sltu a4, a0, s2
.l436_68:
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
    beqz a1, .l436_7
    lui a3, 1048572
    or a1, a6, a5
    addi a3, a3, 2
    li a7, 0
    li t0, 32
    li t1, 64
    li t2, 32
    beqz a1, .l436_69
    mv t5, a6
    mv t4, a5
.l436_70:
    neg t3, t2
    sub a1, t0, t2
    srl t6, t4, t3
    bltz a1, .l436_71
    mv t3, t6
    j .l436_72
.l436_71:
    sub a2, t1, t2
    srl t3, t5, t3
    not a2, a2
    slli s1, t4, 1
    sll a2, s1, a2
    or t3, t3, a2
.l436_72:
    srai a1, a1, 31
    and a1, a1, t6
    or a1, t3, a1
    snez a1, a1
    addi a1, a1, -1
    and a1, a1, t2
    addi s1, a1, -32
    sll t6, t5, a1
    bltz s1, .l436_73
    mv t4, t6
    j .l436_74
.l436_73:
    sll a2, t4, a1
    not t3, a1
    srli t4, t5, 1
    srl t3, t4, t3
    or t4, a2, t3
.l436_74:
    srai s1, s1, 31
    and t5, s1, t6
    srli t2, t2, 1
    add a7, a1, a7
    bnez t2, .l436_70
    or a1, t5, t4
    seqz a1, a1
    add a7, a7, a1
    lw a1, 4(sp)
    add a3, a1, a3
    lw a1, 0(sp)
    add a3, a3, a1
    sub a3, a3, a7
    bnez a7, .l436_75
    sw a6, 40(sp)
    sw a5, 44(sp)
    sw a4, 48(sp)
    j .l436_76
.l436_7:
    li a0, 0
.l436_21:
    li a3, 0
    li a4, 0
.l436_6:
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
.l436_69:
    mv t5, a4
    mv t4, a0
.l436_77:
    neg t3, t2
    sub a1, t0, t2
    srl t6, t4, t3
    bltz a1, .l436_78
    mv t3, t6
    j .l436_79
.l436_78:
    sub a2, t1, t2
    srl t3, t5, t3
    not a2, a2
    slli s1, t4, 1
    sll a2, s1, a2
    or t3, t3, a2
.l436_79:
    srai a1, a1, 31
    and a1, a1, t6
    or a1, t3, a1
    snez a1, a1
    addi a1, a1, -1
    and a1, a1, t2
    addi s1, a1, -32
    sll t6, t5, a1
    bltz s1, .l436_80
    mv t4, t6
    j .l436_81
.l436_80:
    sll a2, t4, a1
    not t3, a1
    srli t4, t5, 1
    srl t3, t4, t3
    or t4, a2, t3
.l436_81:
    srai s1, s1, 31
    and t5, s1, t6
    srli t2, t2, 1
    add a7, a1, a7
    bnez t2, .l436_77
    or a1, t5, t4
    seqz a1, a1
    add a1, a7, a1
    addi a7, a1, 64
    lw a1, 4(sp)
    add a3, a1, a3
    lw a1, 0(sp)
    add a3, a3, a1
    sub a3, a3, a7
.l436_75:
    li a1, 64
    blt a7, a1, .l436_82
    addi a5, a7, -96
    sll a1, a4, a7
    bltz a5, .l436_83
    mv a0, a1
    j .l436_84
.l436_82:
    not a1, a7
    addi t0, a7, -32
    sll a2, a6, a7
    bltz t0, .l436_85
    mv a6, a2
    j .l436_86
.l436_83:
    not a2, a7
    srli a4, a4, 1
    srl a2, a4, a2
    sll a0, a0, a7
    or a0, a0, a2
.l436_84:
    srai a5, a5, 31
    and a1, a5, a1
    sw a1, 40(sp)
    sw a0, 44(sp)
    sw zero, 52(sp)
    sw zero, 48(sp)
    j .l436_87
.l436_85:
    srli a6, a6, 1
    srl a6, a6, a1
    sll a5, a5, a7
    or a6, a5, a6
.l436_86:
    srai a5, t0, 31
    and t1, a5, a2
    neg a2, a7
    li t2, 32
    sub t2, t2, a7
    srl t3, a0, a2
    bltz t2, .l436_88
    mv a2, t3
    j .l436_89
.l436_88:
    li t4, 64
    sub t4, t4, a7
    srl a2, a4, a2
    not t4, t4
    slli t5, a0, 1
    sll t4, t5, t4
    or a2, a2, t4
.l436_89:
    srai t2, t2, 31
    and t2, t2, t3
    or a6, t2, a6
    or a2, a2, t1
    sw a6, 44(sp)
    sw a2, 40(sp)
    sll a2, a4, a7
    bltz t0, .l436_90
    mv a0, a2
    j .l436_91
.l436_90:
    srli a4, a4, 1
    srl a1, a4, a1
    sll a0, a0, a7
    or a0, a0, a1
.l436_91:
    and a2, a5, a2
    sw a2, 48(sp)
.l436_76:
    sw a0, 52(sp)
.l436_87:
    addi a0, sp, 16
    addi a4, sp, 40
    li a1, 0
    mv a2, s7
    call __lasm_quad_pack
    lw s7, 28(sp)
    lw a4, 24(sp)
    lw a3, 20(sp)
    lw a0, 16(sp)
    j .l436_6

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
    beq t3, t0, .l437_0
    and a1, a7, t0
    beq a1, t0, .l437_0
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
    beqz t4, .l437_1
    beqz t3, .l437_2
    lui t4, 8
    addi t4, t4, -1
    srli t0, a1, 17
    addi t3, t6, 1
    beqz t0, .l437_3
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
    j .l437_4
.l437_0:
    and t4, t5, t2
    and a6, a6, t6
    beq t4, t0, .l437_5
    sltu s1, t0, t4
    j .l437_6
.l437_5:
    snez s1, a6
.l437_6:
    lui a1, 524280
    beqz s1, .l437_7
.l437_8:
    li a0, 0
.l437_9:
    li a3, 0
    li a4, 0
    j .l437_10
.l437_7:
    or a4, a5, a4
    beqz a4, .l437_11
    lui a4, 524272
    xor a4, t4, a4
    or a4, a6, a4
    bnez a4, .l437_11
    li a0, 0
    li a3, 0
    j .l437_10
.l437_1:
    li a0, 0
    li a3, 0
    li a4, 0
    beqz t3, .l437_12
    or a1, a2, t0
    j .l437_10
.l437_11:
    and a4, a7, t2
    lui a6, 524272
    and a5, t1, t6
    beq a4, a6, .l437_13
    sltu a6, a6, a4
    bnez a6, .l437_8
    j .l437_14
.l437_2:
    li a0, 0
    li a3, 0
    li a4, 0
    mv a1, a2
    j .l437_10
.l437_3:
    slli a1, t5, 16
    srli a1, a1, 16
    or t0, a6, a5
    or t5, a1, a4
    or t0, t0, t5
    beqz t0, .l437_4
    or t0, a6, a1
    beqz t0, .l437_15
    li t0, 0
    li t5, 32
    li t6, 64
    li s1, 32
    mv s3, a6
    mv s2, a1
.l437_16:
    neg s6, s1
    sub s4, t5, s1
    srl s5, s2, s6
    bltz s4, .l437_17
    mv s6, s5
    j .l437_18
.l437_17:
    sub s7, t6, s1
    srl s6, s3, s6
    not s7, s7
    slli s8, s2, 1
    sll s7, s8, s7
    or s6, s6, s7
.l437_18:
    srai s4, s4, 31
    and s4, s4, s5
    or s4, s6, s4
    snez s4, s4
    addi s4, s4, -1
    and s4, s4, s1
    addi s6, s4, -32
    sll s5, s3, s4
    bltz s6, .l437_19
    mv s2, s5
    j .l437_20
.l437_19:
    sll s2, s2, s4
    not s7, s4
    srli s3, s3, 1
    srl s3, s3, s7
    or s2, s2, s3
.l437_20:
    srai s3, s6, 31
    and s3, s3, s5
    srli s1, s1, 1
    add t0, s4, t0
    bnez s1, .l437_16
    or t5, s3, s2
    seqz t5, t5
    add t0, t0, t5
    bnez t0, .l437_21
    j .l437_22
.l437_12:
    lui a1, 524280
    j .l437_10
.l437_13:
    snez a6, a5
    bnez a6, .l437_8
.l437_14:
    or a0, a3, a0
    beqz a0, .l437_23
    lui a0, 524272
    xor a0, a4, a0
    or a0, a5, a0
    beqz a0, .l437_9
.l437_23:
    and a0, t5, a7
    and a0, a0, t0
    lui a5, 524272
    beq a0, a5, .l437_8
    li a0, 0
    li a3, 0
    li a4, 0
    xor a1, t3, a5
    snez a1, a1
    addi a1, a1, -1
    and a1, a1, t0
    or a1, a2, a1
    j .l437_10
.l437_15:
    li t5, 32
    li t6, 64
    li s1, 32
    mv s3, a5
    mv s2, a4
.l437_24:
    neg s6, s1
    sub s4, t5, s1
    srl s5, s2, s6
    bltz s4, .l437_25
    mv s6, s5
    j .l437_26
.l437_25:
    sub s7, t6, s1
    srl s6, s3, s6
    not s7, s7
    slli s8, s2, 1
    sll s7, s8, s7
    or s6, s6, s7
.l437_26:
    srai s4, s4, 31
    and s4, s4, s5
    or s4, s6, s4
    snez s4, s4
    addi s4, s4, -1
    and s4, s4, s1
    addi s6, s4, -32
    sll s5, s3, s4
    bltz s6, .l437_27
    mv s2, s5
    j .l437_28
.l437_27:
    sll s2, s2, s4
    not s7, s4
    srli s3, s3, 1
    srl s3, s3, s7
    or s2, s2, s3
.l437_28:
    srai s3, s6, 31
    and s3, s3, s5
    srli s1, s1, 1
    add t0, s4, t0
    bnez s1, .l437_24
    or t5, s3, s2
    seqz t5, t5
    add t0, t0, t5
    addi t0, t0, 64
.l437_21:
    li t5, 64
    blt t0, t5, .l437_29
    addi t5, t0, -96
    sll a6, a5, t0
    bltz t5, .l437_30
    mv a1, a6
    j .l437_31
.l437_29:
    not t5, t0
    addi t6, t0, -32
    sll s2, a6, t0
    bltz t6, .l437_32
    mv a1, s2
    j .l437_33
.l437_30:
    not a1, t0
    srli a5, a5, 1
    srl a1, a5, a1
    sll a4, a4, t0
    or a1, a4, a1
.l437_31:
    li a5, 0
    li a4, 0
    srai t5, t5, 31
    and a6, t5, a6
    j .l437_22
.l437_32:
    srli a6, a6, 1
    srl a6, a6, t5
    sll a1, a1, t0
    or a1, a1, a6
.l437_33:
    srai s1, t6, 31
    neg a6, t0
    li s3, 32
    sub s3, s3, t0
    srl s4, a4, a6
    bltz s3, .l437_34
    mv a6, s4
    j .l437_35
.l437_34:
    li s5, 64
    sub s5, s5, t0
    srl a6, a5, a6
    not s5, s5
    slli s6, a4, 1
    sll s5, s6, s5
    or a6, a6, s5
.l437_35:
    and s2, s1, s2
    srai s3, s3, 31
    and s4, s3, s4
    sll s3, a5, t0
    bltz t6, .l437_36
    mv a4, s3
    j .l437_37
.l437_36:
    srli a5, a5, 1
    srl a5, a5, t5
    sll a4, a4, t0
    or a4, a4, a5
.l437_37:
    or a1, s4, a1
    or a6, a6, s2
    and a5, s1, s3
.l437_22:
    li t5, 16
    sub t0, t5, t0
.l437_4:
    srli t5, a7, 16
    and t5, t5, t4
    beqz t5, .l437_38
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
    j .l437_39
.l437_38:
    lui t2, 16
    li t3, -1
    addi t2, t2, -1
    and t1, t1, t3
    and a7, a7, t2
    or t2, t1, a3
    or t3, a7, a0
    or t2, t2, t3
    beqz t2, .l437_40
    or t2, t1, a7
    beqz t2, .l437_41
    li t2, 0
    li t3, 32
    li t4, 64
    li t5, 32
    mv s1, t1
    mv t6, a7
.l437_42:
    neg s4, t5
    sub s2, t3, t5
    srl s3, t6, s4
    bltz s2, .l437_43
    mv s4, s3
    j .l437_44
.l437_43:
    sub s5, t4, t5
    srl s4, s1, s4
    not s5, s5
    slli s6, t6, 1
    sll s5, s6, s5
    or s4, s4, s5
.l437_44:
    srai s2, s2, 31
    and s2, s2, s3
    or s2, s4, s2
    snez s2, s2
    addi s2, s2, -1
    and s2, s2, t5
    addi s4, s2, -32
    sll s3, s1, s2
    bltz s4, .l437_45
    mv t6, s3
    j .l437_46
.l437_45:
    sll t6, t6, s2
    not s5, s2
    srli s1, s1, 1
    srl s1, s1, s5
    or t6, t6, s1
.l437_46:
    srai s1, s4, 31
    and s1, s1, s3
    srli t5, t5, 1
    add t2, s2, t2
    bnez t5, .l437_42
    or t3, s1, t6
    seqz t3, t3
    add t2, t2, t3
    bnez t2, .l437_47
    j .l437_48
.l437_40:
    li t5, 0
    j .l437_39
.l437_41:
    li t3, 32
    li t4, 64
    li t5, 32
    mv s1, a3
    mv t6, a0
.l437_49:
    neg s4, t5
    sub s2, t3, t5
    srl s3, t6, s4
    bltz s2, .l437_50
    mv s4, s3
    j .l437_51
.l437_50:
    sub s5, t4, t5
    srl s4, s1, s4
    not s5, s5
    slli s6, t6, 1
    sll s5, s6, s5
    or s4, s4, s5
.l437_51:
    srai s2, s2, 31
    and s2, s2, s3
    or s2, s4, s2
    snez s2, s2
    addi s2, s2, -1
    and s2, s2, t5
    addi s4, s2, -32
    sll s3, s1, s2
    bltz s4, .l437_52
    mv t6, s3
    j .l437_53
.l437_52:
    sll t6, t6, s2
    not s5, s2
    srli s1, s1, 1
    srl s1, s1, s5
    or t6, t6, s1
.l437_53:
    srai s1, s4, 31
    and s1, s1, s3
    srli t5, t5, 1
    add t2, s2, t2
    bnez t5, .l437_49
    or t3, s1, t6
    seqz t3, t3
    add t2, t2, t3
    addi t2, t2, 64
.l437_47:
    li t3, 64
    blt t2, t3, .l437_54
    addi t3, t2, -96
    sll t1, a3, t2
    bltz t3, .l437_55
    mv a7, t1
    j .l437_56
.l437_54:
    not t3, t2
    addi t4, t2, -32
    sll t6, t1, t2
    bltz t4, .l437_57
    mv a7, t6
    j .l437_58
.l437_55:
    not a7, t2
    srli a3, a3, 1
    srl a3, a3, a7
    sll a0, a0, t2
    or a7, a0, a3
.l437_56:
    li a3, 0
    li a0, 0
    srai t3, t3, 31
    and t1, t3, t1
    j .l437_48
.l437_57:
    srli t1, t1, 1
    srl t1, t1, t3
    sll a7, a7, t2
    or a7, a7, t1
.l437_58:
    srai t5, t4, 31
    neg t1, t2
    li s1, 32
    sub s1, s1, t2
    srl s2, a0, t1
    bltz s1, .l437_59
    mv t1, s2
    j .l437_60
.l437_59:
    li s3, 64
    sub s3, s3, t2
    srl t1, a3, t1
    not s3, s3
    slli s4, a0, 1
    sll s3, s4, s3
    or t1, t1, s3
.l437_60:
    and t6, t5, t6
    srai s1, s1, 31
    and s2, s1, s2
    sll s1, a3, t2
    bltz t4, .l437_61
    mv a0, s1
    j .l437_62
.l437_61:
    srli a3, a3, 1
    srl a3, a3, t3
    sll a0, a0, t2
    or a0, a0, a3
.l437_62:
    or a7, s2, a7
    or t1, t1, t6
    and a3, t5, s1
.l437_48:
    li t3, 16
    sub t5, t3, t2
.l437_39:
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
    beq t4, a5, .l437_63
    sltu a3, t4, a5
    j .l437_64
.l437_63:
    sltu a3, t3, a4
.l437_64:
    lui s4, 4
    or a0, t6, s1
    or t1, t1, s2
    or s1, s3, s5
    beq t2, a7, .l437_65
    sltu t6, t2, a7
    j .l437_66
.l437_65:
    sltu t6, a0, t1
.l437_66:
    addi s4, s4, -2
    sub t0, t0, t5
    beqz s1, .l437_67
    mv t6, a3
.l437_67:
    add a3, t0, s4
    bnez t6, .l437_68
    addi a3, a3, 1
    j .l437_69
.l437_68:
    andi a6, a6, -2
    srli t0, t2, 31
    or t3, t0, a6
    srli a6, a0, 31
    slli t2, t2, 1
    or t2, t2, a6
    slli a0, a0, 1
    mv t4, a1
.l437_69:
    li a6, 0
    li a1, 0
    li t0, 0
    li t5, 0
    li t6, 1
    li s3, 128
    li s1, 64
    li s2, 12
.l437_70:
    mv s4, s3
    beq t4, a5, .l437_71
    sltu s3, t4, a5
    bne t2, a7, .l437_72
.l437_73:
    sltu s5, a0, t1
    j .l437_74
.l437_71:
    sltu s3, t3, a4
    beq t2, a7, .l437_73
.l437_72:
    sltu s5, t2, a7
.l437_74:
    xor s6, t3, a4
    xor s7, t4, a5
    or s6, s6, s7
    beqz s6, .l437_75
    mv s5, s3
.l437_75:
    addi s3, s4, -1
    bnez s5, .l437_76
    sltu s5, a0, t1
    mv s6, s5
    beq t2, a7, .l437_77
    sltu s6, t2, a7
.l437_77:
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
    bltu s3, s1, .l437_78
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
    j .l437_76
.l437_78:
    sll s4, t6, s3
    addi s5, s3, -32
    slti s6, s5, 0
    addi s6, s6, -1
    and s6, s6, s4
    srai s5, s5, 31
    and s4, s5, s4
    or a6, s4, a6
    or a1, s6, a1
.l437_76:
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
    bltu s2, s3, .l437_70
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
.l437_10:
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
    beq t2, a0, .l439_0
    sltu a5, a0, t2
    j .l439_1
.l439_0:
    snez a5, a4
.l439_1:
    li a0, 1
    bnez a5, .l439_2
    lw a5, 4(a2)
    lw a2, 0(a2)
    lw a7, 12(a1)
    lw t0, 8(a1)
    lw a6, 4(a1)
    lw a1, 0(a1)
    or t3, a2, a5
    beqz t3, .l439_3
    lui t3, 524272
    xor t2, t2, t3
    or t2, a4, t2
    bnez t2, .l439_3
.l439_2:
    ret
.l439_3:
    lui t2, 524288
    li t3, -1
    addi t2, t2, -1
    and t2, a7, t2
    lui t4, 524272
    and t3, t0, t3
    beq t2, t4, .l439_4
    sltu t4, t4, t2
    bnez t4, .l439_2
    j .l439_5
.l439_4:
    snez t4, t3
    bnez t4, .l439_2
.l439_5:
    or t4, a1, a6
    beqz t4, .l439_6
    lui t4, 524272
    xor t2, t2, t4
    or t2, t3, t2
    beqz t2, .l439_2
.l439_6:
    srli t2, a4, 31
    or t1, t1, t2
    slli t2, a4, 1
    or t2, t2, a2
    or t1, t1, a5
    or t1, t2, t1
    bnez t1, .l439_7
    srli t1, t0, 31
    slli t2, a7, 1
    or t1, t2, t1
    slli t2, t0, 1
    or t2, t2, a1
    or t1, t1, a6
    or t1, t2, t1
    beqz t1, .l439_8
.l439_7:
    srli t1, a3, 31
    srli t2, a7, 31
    bne t1, t2, .l439_2
    xor a0, a4, t0
    xor a3, a3, a7
    or a0, a0, a3
    xor a1, a2, a1
    xor a2, a5, a6
    or a1, a1, a2
    or a0, a0, a1
    snez a0, a0
    ret
.l439_8:
    li a0, 0
    ret

__netf2:
    mv a2, a0
    lw a3, 12(a0)
    lw a4, 8(a0)
    slli t1, a3, 1
    srli t2, t1, 1
    lui a0, 524272
    beq t2, a0, .l440_0
    sltu a5, a0, t2
    j .l440_1
.l440_0:
    snez a5, a4
.l440_1:
    li a0, 1
    bnez a5, .l440_2
    lw a5, 4(a2)
    lw a2, 0(a2)
    lw a7, 12(a1)
    lw t0, 8(a1)
    lw a6, 4(a1)
    lw a1, 0(a1)
    or t3, a2, a5
    beqz t3, .l440_3
    lui t3, 524272
    xor t2, t2, t3
    or t2, a4, t2
    bnez t2, .l440_3
.l440_2:
    ret
.l440_3:
    lui t2, 524288
    li t3, -1
    addi t2, t2, -1
    and t2, a7, t2
    lui t4, 524272
    and t3, t0, t3
    beq t2, t4, .l440_4
    sltu t4, t4, t2
    bnez t4, .l440_2
    j .l440_5
.l440_4:
    snez t4, t3
    bnez t4, .l440_2
.l440_5:
    or t4, a1, a6
    beqz t4, .l440_6
    lui t4, 524272
    xor t2, t2, t4
    or t2, t3, t2
    beqz t2, .l440_2
.l440_6:
    srli t2, a4, 31
    or t1, t1, t2
    slli t2, a4, 1
    or t2, t2, a2
    or t1, t1, a5
    or t1, t2, t1
    bnez t1, .l440_7
    srli t1, t0, 31
    slli t2, a7, 1
    or t1, t2, t1
    slli t2, t0, 1
    or t2, t2, a1
    or t1, t1, a6
    or t1, t2, t1
    beqz t1, .l440_8
.l440_7:
    srli t1, a3, 31
    srli t2, a7, 31
    bne t1, t2, .l440_2
    xor a0, a4, t0
    xor a3, a3, a7
    or a0, a0, a3
    xor a1, a2, a1
    xor a2, a5, a6
    or a1, a1, a2
    or a0, a0, a1
    snez a0, a0
    ret
.l440_8:
    li a0, 0
    ret

__lttf2:
    mv a2, a0
    lw a3, 12(a0)
    lw a4, 8(a0)
    slli t1, a3, 1
    srli t2, t1, 1
    lui a0, 524272
    beq t2, a0, .l441_0
    sltu a5, a0, t2
    j .l441_1
.l441_0:
    snez a5, a4
.l441_1:
    li a0, 2
    bnez a5, .l441_2
    lw a6, 12(a1)
    lw a5, 4(a2)
    lw a2, 0(a2)
    lw t0, 8(a1)
    lw a7, 4(a1)
    lw a1, 0(a1)
    or t3, a2, a5
    beqz t3, .l441_3
    lui t3, 524272
    xor t2, t2, t3
    or t2, a4, t2
    bnez t2, .l441_3
.l441_2:
    ret
.l441_3:
    lui t2, 524288
    li t3, -1
    addi t2, t2, -1
    and t2, a6, t2
    lui t4, 524272
    and t3, t0, t3
    beq t2, t4, .l441_4
    sltu t4, t4, t2
    bnez t4, .l441_2
    j .l441_5
.l441_4:
    snez t4, t3
    bnez t4, .l441_2
.l441_5:
    or t4, a1, a7
    beqz t4, .l441_6
    lui t4, 524272
    xor t2, t2, t4
    or t2, t3, t2
    beqz t2, .l441_2
.l441_6:
    srli a0, a4, 31
    or a0, t1, a0
    slli t1, a4, 1
    or t1, t1, a2
    or a0, a0, a5
    or a0, t1, a0
    bnez a0, .l441_7
    srli a0, t0, 31
    slli t1, a6, 1
    or a0, t1, a0
    slli t1, t0, 1
    or t1, t1, a1
    or a0, a0, a7
    or a0, t1, a0
    beqz a0, .l441_2
.l441_7:
    srli a0, a3, 31
    srli t1, a6, 31
    bne a0, t1, .l441_8
    xor t1, a4, t0
    xor t2, a3, a6
    or t1, t1, t2
    bnez t1, .l441_9
    xor a3, a2, a1
    xor a4, a5, a7
    or a3, a3, a4
    bnez a3, .l441_10
    li a0, 0
    ret
.l441_8:
    srai a3, a3, 31
    ori a0, a3, 1
    ret
.l441_9:
    beq a3, a6, .l441_11
    sltu a1, a3, a6
    j .l441_12
.l441_10:
    beq a5, a7, .l441_13
    sltu a1, a5, a7
    j .l441_12
.l441_11:
    sltu a1, a4, t0
    j .l441_12
.l441_13:
    sltu a1, a2, a1
.l441_12:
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
    beq t2, a0, .l442_0
    sltu a5, a0, t2
    j .l442_1
.l442_0:
    snez a5, a4
.l442_1:
    li a0, 2
    bnez a5, .l442_2
    lw a6, 12(a1)
    lw a5, 4(a2)
    lw a2, 0(a2)
    lw t0, 8(a1)
    lw a7, 4(a1)
    lw a1, 0(a1)
    or t3, a2, a5
    beqz t3, .l442_3
    lui t3, 524272
    xor t2, t2, t3
    or t2, a4, t2
    bnez t2, .l442_3
.l442_2:
    ret
.l442_3:
    lui t2, 524288
    li t3, -1
    addi t2, t2, -1
    and t2, a6, t2
    lui t4, 524272
    and t3, t0, t3
    beq t2, t4, .l442_4
    sltu t4, t4, t2
    bnez t4, .l442_2
    j .l442_5
.l442_4:
    snez t4, t3
    bnez t4, .l442_2
.l442_5:
    or t4, a1, a7
    beqz t4, .l442_6
    lui t4, 524272
    xor t2, t2, t4
    or t2, t3, t2
    beqz t2, .l442_2
.l442_6:
    srli a0, a4, 31
    or a0, t1, a0
    slli t1, a4, 1
    or t1, t1, a2
    or a0, a0, a5
    or a0, t1, a0
    bnez a0, .l442_7
    srli a0, t0, 31
    slli t1, a6, 1
    or a0, t1, a0
    slli t1, t0, 1
    or t1, t1, a1
    or a0, a0, a7
    or a0, t1, a0
    beqz a0, .l442_2
.l442_7:
    srli a0, a3, 31
    srli t1, a6, 31
    bne a0, t1, .l442_8
    xor t1, a4, t0
    xor t2, a3, a6
    or t1, t1, t2
    bnez t1, .l442_9
    xor a3, a2, a1
    xor a4, a5, a7
    or a3, a3, a4
    bnez a3, .l442_10
    li a0, 0
    ret
.l442_8:
    srai a3, a3, 31
    ori a0, a3, 1
    ret
.l442_9:
    beq a3, a6, .l442_11
    sltu a1, a3, a6
    j .l442_12
.l442_10:
    beq a5, a7, .l442_13
    sltu a1, a5, a7
    j .l442_12
.l442_11:
    sltu a1, a4, t0
    j .l442_12
.l442_13:
    sltu a1, a2, a1
.l442_12:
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
    beq t3, a0, .l443_0
    sltu a5, a0, t3
    j .l443_1
.l443_0:
    snez a5, a4
.l443_1:
    li a0, -1
    bnez a5, .l443_2
    lw a6, 12(a1)
    lw a5, 4(a2)
    lw a2, 0(a2)
    lw t0, 8(a1)
    lw a7, 4(a1)
    lw a1, 0(a1)
    or t4, a2, a5
    li a0, -1
    beqz t4, .l443_3
    lui t4, 524272
    xor t3, t3, t4
    or t3, a4, t3
    bnez t3, .l443_3
.l443_2:
    ret
.l443_3:
    lui t3, 524288
    addi t3, t3, -1
    and t3, a6, t3
    lui t4, 524272
    and t2, t0, t2
    beq t3, t4, .l443_4
    sltu t4, t4, t3
    bnez t4, .l443_2
    j .l443_5
.l443_4:
    snez t4, t2
    bnez t4, .l443_2
.l443_5:
    or t4, a1, a7
    beqz t4, .l443_6
    lui t4, 524272
    xor t3, t3, t4
    or t2, t2, t3
    beqz t2, .l443_2
.l443_6:
    srli a0, a4, 31
    or a0, t1, a0
    slli t1, a4, 1
    or t1, t1, a2
    or a0, a0, a5
    or a0, t1, a0
    bnez a0, .l443_7
    srli a0, t0, 31
    slli t1, a6, 1
    or a0, t1, a0
    slli t1, t0, 1
    or t1, t1, a1
    or a0, a0, a7
    or a0, t1, a0
    beqz a0, .l443_2
.l443_7:
    srli a0, a3, 31
    srli t1, a6, 31
    bne a0, t1, .l443_8
    xor t1, a4, t0
    xor t2, a3, a6
    or t1, t1, t2
    bnez t1, .l443_9
    xor a3, a2, a1
    xor a4, a5, a7
    or a3, a3, a4
    bnez a3, .l443_10
    li a0, 0
    ret
.l443_8:
    srai a3, a3, 31
    ori a0, a3, 1
    ret
.l443_9:
    beq a3, a6, .l443_11
    sltu a1, a3, a6
    j .l443_12
.l443_10:
    beq a5, a7, .l443_13
    sltu a1, a5, a7
    j .l443_12
.l443_11:
    sltu a1, a4, t0
    j .l443_12
.l443_13:
    sltu a1, a2, a1
.l443_12:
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
    beq t3, a0, .l444_0
    sltu a5, a0, t3
    j .l444_1
.l444_0:
    snez a5, a4
.l444_1:
    li a0, -1
    bnez a5, .l444_2
    lw a6, 12(a1)
    lw a5, 4(a2)
    lw a2, 0(a2)
    lw t0, 8(a1)
    lw a7, 4(a1)
    lw a1, 0(a1)
    or t4, a2, a5
    li a0, -1
    beqz t4, .l444_3
    lui t4, 524272
    xor t3, t3, t4
    or t3, a4, t3
    bnez t3, .l444_3
.l444_2:
    ret
.l444_3:
    lui t3, 524288
    addi t3, t3, -1
    and t3, a6, t3
    lui t4, 524272
    and t2, t0, t2
    beq t3, t4, .l444_4
    sltu t4, t4, t3
    bnez t4, .l444_2
    j .l444_5
.l444_4:
    snez t4, t2
    bnez t4, .l444_2
.l444_5:
    or t4, a1, a7
    beqz t4, .l444_6
    lui t4, 524272
    xor t3, t3, t4
    or t2, t2, t3
    beqz t2, .l444_2
.l444_6:
    srli a0, a4, 31
    or a0, t1, a0
    slli t1, a4, 1
    or t1, t1, a2
    or a0, a0, a5
    or a0, t1, a0
    bnez a0, .l444_7
    srli a0, t0, 31
    slli t1, a6, 1
    or a0, t1, a0
    slli t1, t0, 1
    or t1, t1, a1
    or a0, a0, a7
    or a0, t1, a0
    beqz a0, .l444_2
.l444_7:
    srli a0, a3, 31
    srli t1, a6, 31
    bne a0, t1, .l444_8
    xor t1, a4, t0
    xor t2, a3, a6
    or t1, t1, t2
    bnez t1, .l444_9
    xor a3, a2, a1
    xor a4, a5, a7
    or a3, a3, a4
    bnez a3, .l444_10
    li a0, 0
    ret
.l444_8:
    srai a3, a3, 31
    ori a0, a3, 1
    ret
.l444_9:
    beq a3, a6, .l444_11
    sltu a1, a3, a6
    j .l444_12
.l444_10:
    beq a5, a7, .l444_13
    sltu a1, a5, a7
    j .l444_12
.l444_11:
    sltu a1, a4, t0
    j .l444_12
.l444_13:
    sltu a1, a2, a1
.l444_12:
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
    beq t0, a2, .l445_0
    sltu t1, a2, t0
    j .l445_1
.l445_0:
    snez t1, a5
.l445_1:
    lw a6, 12(a1)
    lw a3, 8(a1)
    li a4, -1
    addi a7, a7, -1
    li a2, 1
    bnez t1, .l445_2
    lui a2, 524272
    xor a2, t0, a2
    or a2, a5, a2
    bnez a2, .l445_3
    lw a2, 4(a0)
    lw a0, 0(a0)
    or a0, a0, a2
    snez a2, a0
    j .l445_2
.l445_3:
    li a2, 0
.l445_2:
    and a0, a6, a7
    lui a5, 524272
    and a3, a3, a4
    beq a0, a5, .l445_4
    sltu a5, a5, a0
    j .l445_5
.l445_4:
    snez a5, a3
.l445_5:
    li a4, 1
    bnez a5, .l445_6
    lui a4, 524272
    xor a0, a0, a4
    or a0, a3, a0
    bnez a0, .l445_7
    lw a0, 4(a1)
    lw a1, 0(a1)
    or a0, a1, a0
    snez a4, a0
    j .l445_6
.l445_7:
    li a4, 0
.l445_6:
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
    beqz a4, .l446_0
    li a3, 2047
    bne a4, a3, .l446_1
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
    j .l446_2
.l446_0:
    or a3, a0, a1
    beqz a3, .l446_3
    li a3, 0
    li a4, 32
    li a5, 64
    li a6, 32
    mv t0, a0
    mv a7, a1
.l446_4:
    neg t3, a6
    sub t1, a4, a6
    srl t2, a7, t3
    bltz t1, .l446_5
    mv t3, t2
    j .l446_6
.l446_5:
    sub t4, a5, a6
    srl t3, t0, t3
    not t4, t4
    slli t5, a7, 1
    sll t4, t5, t4
    or t3, t3, t4
.l446_6:
    srai t1, t1, 31
    and t1, t1, t2
    or t1, t3, t1
    snez t1, t1
    addi t1, t1, -1
    and t1, t1, a6
    addi t3, t1, -32
    sll t2, t0, t1
    bltz t3, .l446_7
    mv a7, t2
    j .l446_8
.l446_7:
    sll a7, a7, t1
    not t4, t1
    srli t0, t0, 1
    srl t0, t0, t4
    or a7, a7, t0
.l446_8:
    srai t0, t3, 31
    and t0, t0, t2
    srli a6, a6, 1
    add a3, t1, a3
    bnez a6, .l446_4
    or a4, t0, a7
    seqz a4, a4
    add a4, a3, a4
    li a3, 15
    slli a3, a3, 10
    sub a3, a3, a4
    addi a3, a3, 12
    beqz a4, .l446_9
    li a5, 64
    bltu a4, a5, .l446_10
    sw zero, 28(sp)
    sw zero, 24(sp)
    j .l446_11
.l446_1:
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
.l446_2:
    slli a0, a0, 28
    j .l446_12
.l446_3:
    li a0, 0
    li a4, 0
    j .l446_12
.l446_9:
    sw a0, 24(sp)
    sw a1, 28(sp)
    j .l446_11
.l446_10:
    addi a6, a4, -32
    sll a5, a0, a4
    bltz a6, .l446_13
    mv a0, a5
    j .l446_14
.l446_13:
    not a7, a4
    srli a0, a0, 1
    srl a0, a0, a7
    sll a1, a1, a4
    or a0, a1, a0
.l446_14:
    srai a1, a6, 31
    and a1, a1, a5
    sw a1, 24(sp)
    sw a0, 28(sp)
.l446_11:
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
.l446_12:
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
    beqz a5, .l447_0
    li a4, 2047
    bne a5, a4, .l447_1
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
    j .l447_2
.l447_0:
    or a3, a1, a0
    beqz a3, .l447_3
    li a3, 0
    li a4, 32
    li a5, 64
    li a6, 32
    mv t0, a1
    mv a7, a0
.l447_4:
    neg t3, a6
    sub t1, a4, a6
    srl t2, a7, t3
    bltz t1, .l447_5
    mv t3, t2
    j .l447_6
.l447_5:
    sub t4, a5, a6
    srl t3, t0, t3
    not t4, t4
    slli t5, a7, 1
    sll t4, t5, t4
    or t3, t3, t4
.l447_6:
    srai t1, t1, 31
    and t1, t1, t2
    or t1, t3, t1
    snez t1, t1
    addi t1, t1, -1
    and t1, t1, a6
    addi t3, t1, -32
    sll t2, t0, t1
    bltz t3, .l447_7
    mv a7, t2
    j .l447_8
.l447_7:
    sll a7, a7, t1
    not t4, t1
    srli t0, t0, 1
    srl t0, t0, t4
    or a7, a7, t0
.l447_8:
    srai t0, t3, 31
    and t0, t0, t2
    srli a6, a6, 1
    add a3, t1, a3
    bnez a6, .l447_4
    or a4, t0, a7
    seqz a4, a4
    add a4, a3, a4
    li a3, 15
    slli a3, a3, 10
    sub a3, a3, a4
    addi a3, a3, 12
    beqz a4, .l447_9
    li a5, 64
    bltu a4, a5, .l447_10
    sw zero, 28(sp)
    sw zero, 24(sp)
    j .l447_11
.l447_1:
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
.l447_2:
    slli a1, a1, 28
    j .l447_12
.l447_3:
    li a4, 0
    li a1, 0
    li a5, 0
    j .l447_12
.l447_10:
    addi a6, a4, -32
    sll a5, a1, a4
    bltz a6, .l447_13
    mv a0, a5
    j .l447_14
.l447_13:
    not a7, a4
    srli a1, a1, 1
    srl a1, a1, a7
    sll a0, a0, a4
    or a0, a0, a1
.l447_14:
    srai a1, a6, 31
    and a1, a1, a5
.l447_9:
    sw a1, 24(sp)
    sw a0, 28(sp)
.l447_11:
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
.l447_12:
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
    beqz a4, .l448_0
    li a1, 255
    bne a4, a1, .l448_1
    srli a5, a0, 7
    lui a6, 524272
    beqz a0, .l448_2
    lui a6, 524280
.l448_2:
    li a1, 0
    li a3, 0
    slli a4, a0, 25
    or a2, a6, a2
    or a2, a2, a5
    j .l448_3
.l448_0:
    li a1, 0
    beqz a0, .l448_4
    li a7, 0
    li a3, 32
    li a4, 64
    li a5, 32
    mv a6, a0
.l448_5:
    neg t2, a5
    sub t0, a3, a5
    srl t1, a6, t2
    bltz t0, .l448_6
    mv t2, t1
    j .l448_7
.l448_6:
    sub t3, a4, a5
    srl t2, a7, t2
    not t3, t3
    slli t4, a6, 1
    sll t3, t4, t3
    or t2, t2, t3
.l448_7:
    srai t0, t0, 31
    and t0, t0, t1
    or t0, t2, t0
    snez t0, t0
    addi t0, t0, -1
    and t0, t0, a5
    addi t2, t0, -32
    sll t1, a7, t0
    bltz t2, .l448_8
    mv a6, t1
    j .l448_9
.l448_8:
    sll a6, a6, t0
    not t3, t0
    srli a7, a7, 1
    srl a7, a7, t3
    or a6, a6, a7
.l448_9:
    srai a7, t2, 31
    and a7, a7, t1
    srli a5, a5, 1
    add a1, t0, a1
    bnez a5, .l448_5
    or a3, a7, a6
    seqz a3, a3
    add a1, a1, a3
    lui a3, 4
    addi a3, a3, -128
    sub a3, a3, a1
    addi a3, a3, 9
    beqz a1, .l448_10
    li a4, 64
    bltu a1, a4, .l448_11
    sw zero, 28(sp)
    sw zero, 24(sp)
    j .l448_12
.l448_1:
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
    j .l448_3
.l448_4:
    li a3, 0
    li a4, 0
    j .l448_3
.l448_11:
    sll a0, a0, a1
    addi a1, a1, -32
    srai a1, a1, 31
    and a0, a1, a0
.l448_10:
    sw zero, 24(sp)
    sw a0, 28(sp)
.l448_12:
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
.l448_3:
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
    beqz a4, .l449_0
    li a1, 255
    bne a4, a1, .l449_1
    srli a5, a0, 7
    lui a6, 524272
    beqz a0, .l449_2
    lui a6, 524280
.l449_2:
    li a1, 0
    li a3, 0
    slli a4, a0, 25
    or a2, a6, a2
    or a2, a2, a5
    j .l449_3
.l449_0:
    li a1, 0
    beqz a0, .l449_4
    li a7, 0
    li a3, 32
    li a4, 64
    li a5, 32
    mv a6, a0
.l449_5:
    neg t2, a5
    sub t0, a3, a5
    srl t1, a6, t2
    bltz t0, .l449_6
    mv t2, t1
    j .l449_7
.l449_6:
    sub t3, a4, a5
    srl t2, a7, t2
    not t3, t3
    slli t4, a6, 1
    sll t3, t4, t3
    or t2, t2, t3
.l449_7:
    srai t0, t0, 31
    and t0, t0, t1
    or t0, t2, t0
    snez t0, t0
    addi t0, t0, -1
    and t0, t0, a5
    addi t2, t0, -32
    sll t1, a7, t0
    bltz t2, .l449_8
    mv a6, t1
    j .l449_9
.l449_8:
    sll a6, a6, t0
    not t3, t0
    srli a7, a7, 1
    srl a7, a7, t3
    or a6, a6, a7
.l449_9:
    srai a7, t2, 31
    and a7, a7, t1
    srli a5, a5, 1
    add a1, t0, a1
    bnez a5, .l449_5
    or a3, a7, a6
    seqz a3, a3
    add a1, a1, a3
    lui a3, 4
    addi a3, a3, -128
    sub a3, a3, a1
    addi a3, a3, 9
    beqz a1, .l449_10
    li a4, 64
    bltu a1, a4, .l449_11
    sw zero, 28(sp)
    sw zero, 24(sp)
    j .l449_12
.l449_1:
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
    j .l449_3
.l449_4:
    li a3, 0
    li a4, 0
    j .l449_3
.l449_11:
    sll a0, a0, a1
    addi a1, a1, -32
    srai a1, a1, 31
    and a0, a1, a0
.l449_10:
    sw zero, 24(sp)
    sw a0, 28(sp)
.l449_12:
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
.l449_3:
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
    beq a3, a4, .l450_0
    sltu a5, a4, a3
    j .l450_1
.l450_0:
    snez a5, a6
.l450_1:
    lw a4, 4(a0)
    bnez a5, .l450_2
    lw a5, 0(a0)
    or t0, a5, a4
    beqz t0, .l450_3
    lui a0, 524272
    xor a0, a3, a0
    or a0, a6, a0
    bnez a0, .l450_3
.l450_2:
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
.l450_4:
    and a1, a1, a2
    or a0, a0, a1
    fmvp.d.x fa0, a3, a0
    ret
.l450_3:
    not a0, a1
    lui a3, 524272
    and a3, a0, a3
    lui a0, 524032
    beqz a3, .l450_4
    slli a3, a1, 1
    srli a7, a3, 17
    beqz a7, .l450_5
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
    j .l450_6
.l450_5:
    slli a3, a1, 16
    srli a3, a3, 16
    or a7, a6, a5
    or t1, a3, a4
    or a7, a7, t1
    beqz a7, .l450_7
    addi sp, sp, -16
    sw s0, 12(sp)
    sw s1, 8(sp)
    sw s2, 4(sp)
    or a7, a6, a3
    beqz a7, .l450_8
    li a7, 0
    li t0, 32
    li t1, 64
    li t2, 32
    mv t4, a6
    mv t3, a3
.l450_9:
    neg s0, t2
    sub t5, t0, t2
    srl t6, t3, s0
    bltz t5, .l450_10
    mv s0, t6
    j .l450_11
.l450_10:
    sub s1, t1, t2
    srl s0, t4, s0
    not s1, s1
    slli s2, t3, 1
    sll s1, s2, s1
    or s0, s0, s1
.l450_11:
    srai t5, t5, 31
    and t5, t5, t6
    or t5, s0, t5
    snez t5, t5
    addi t5, t5, -1
    and t5, t5, t2
    addi s0, t5, -32
    sll t6, t4, t5
    bltz s0, .l450_12
    mv t3, t6
    j .l450_13
.l450_12:
    sll t3, t3, t5
    not s1, t5
    srli t4, t4, 1
    srl t4, t4, s1
    or t3, t3, t4
.l450_13:
    srai s0, s0, 31
    and t4, s0, t6
    srli t2, t2, 1
    add a7, t5, a7
    bnez t2, .l450_9
    or t0, t4, t3
    seqz t0, t0
    add a7, a7, t0
    bnez a7, .l450_14
    j .l450_15
.l450_7:
    snez a0, t0
    or a0, a6, a0
    or a0, a0, a3
    bnez a0, .l450_16
    j .l450_17
.l450_8:
    li t0, 32
    li t1, 64
    li t2, 32
    mv t4, a5
    mv t3, a4
.l450_18:
    neg s0, t2
    sub t5, t0, t2
    srl t6, t3, s0
    bltz t5, .l450_19
    mv s0, t6
    j .l450_20
.l450_19:
    sub s1, t1, t2
    srl s0, t4, s0
    not s1, s1
    slli s2, t3, 1
    sll s1, s2, s1
    or s0, s0, s1
.l450_20:
    srai t5, t5, 31
    and t5, t5, t6
    or t5, s0, t5
    snez t5, t5
    addi t5, t5, -1
    and t5, t5, t2
    addi s0, t5, -32
    sll t6, t4, t5
    bltz s0, .l450_21
    mv t3, t6
    j .l450_22
.l450_21:
    sll t3, t3, t5
    not s1, t5
    srli t4, t4, 1
    srl t4, t4, s1
    or t3, t3, t4
.l450_22:
    srai s0, s0, 31
    and t4, s0, t6
    srli t2, t2, 1
    add a7, t5, a7
    bnez t2, .l450_18
    or t0, t4, t3
    seqz t0, t0
    add a7, a7, t0
    addi a7, a7, 64
.l450_14:
    li t0, 64
    blt a7, t0, .l450_23
    addi t0, a7, -96
    sll a6, a5, a7
    bltz t0, .l450_24
    mv a3, a6
    j .l450_25
.l450_23:
    not t0, a7
    addi t1, a7, -32
    sll t3, a6, a7
    bltz t1, .l450_26
    mv a3, t3
    j .l450_27
.l450_24:
    not a3, a7
    srli a5, a5, 1
    srl a3, a5, a3
    sll a4, a4, a7
    or a3, a4, a3
.l450_25:
    li a5, 0
    li a4, 0
    srai t0, t0, 31
    and a6, t0, a6
    j .l450_15
.l450_26:
    srli a6, a6, 1
    srl a6, a6, t0
    sll a3, a3, a7
    or a3, a3, a6
.l450_27:
    srai t2, t1, 31
    neg a6, a7
    li t4, 32
    sub t4, t4, a7
    srl t5, a4, a6
    bltz t4, .l450_28
    mv a6, t5
    j .l450_29
.l450_28:
    li t6, 64
    sub t6, t6, a7
    srl a6, a5, a6
    not t6, t6
    slli s0, a4, 1
    sll t6, s0, t6
    or a6, a6, t6
.l450_29:
    and t3, t2, t3
    srai t4, t4, 31
    and t5, t4, t5
    sll t4, a5, a7
    bltz t1, .l450_30
    mv a4, t4
    j .l450_31
.l450_30:
    srli a5, a5, 1
    srl a5, a5, t0
    sll a4, a4, a7
    or a4, a4, a5
.l450_31:
    or a3, t5, a3
    or a6, a6, t3
    and a5, t2, t4
.l450_15:
    li t0, 16
    sub a7, t0, a7
    lw s0, 12(sp)
    lw s1, 8(sp)
    lw s2, 4(sp)
    addi sp, sp, 16
.l450_6:
    or a4, a5, a4
    snez a4, a4
    or a4, a6, a4
    or a5, a4, a3
    beqz a5, .l450_32
    lui a5, 4
    addi a5, a5, 1022
    blt a5, a7, .l450_17
    li a5, -15
    li a0, 15
    slli a0, a0, 10
    slli a5, a5, 10
    blt a0, a7, .l450_33
    lui a0, 4
    addi a6, a0, -1086
    bge a7, a6, .l450_34
.l450_16:
    li a7, 0
    li a3, 0
    li a4, 1
    j .l450_35
.l450_32:
    li a3, 0
    li a0, 0
    j .l450_4
.l450_17:
    li a3, 0
    j .l450_4
.l450_33:
    add a7, a7, a5
    j .l450_35
.l450_34:
    addi a6, a0, -1023
    addi a0, a0, -1055
    sub t0, a0, a7
    sub a6, a6, a7
    bltz t0, .l450_36
    srl a0, a3, t0
    j .l450_37
.l450_36:
    srl a0, a4, a6
    not t1, a6
    slli t2, a3, 1
    sll t1, t2, t1
    or a0, a0, t1
.l450_37:
    srl a6, a3, a6
    srai t0, t0, 31
    add a7, a7, a5
    addi a5, a7, 31
    addi t1, a7, 63
    bltz a5, .l450_38
    sll t2, a4, a5
    j .l450_39
.l450_38:
    neg a7, a7
    srli t2, a4, 1
    srl a7, t2, a7
    sll a3, a3, t1
    or t2, a3, a7
.l450_39:
    li a7, 0
    and a3, t0, a6
    sll a4, a4, t1
    srai a5, a5, 31
    and a4, a5, a4
    or a4, a4, t2
    snez a4, a4
    or a4, a0, a4
.l450_35:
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
    j .l450_4

__trunctfdf2.ilp32:
    lw a1, 12(a0)
    lw a6, 8(a0)
    lui a2, 524288
    addi a3, a2, -1
    and a3, a1, a3
    lui a4, 524272
    beq a3, a4, .l451_0
    sltu a5, a4, a3
    j .l451_1
.l451_0:
    snez a5, a6
.l451_1:
    lw a4, 4(a0)
    bnez a5, .l451_2
    lw a5, 0(a0)
    or t0, a5, a4
    beqz t0, .l451_3
    lui a0, 524272
    xor a0, a3, a0
    or a0, a6, a0
    bnez a0, .l451_3
.l451_2:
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
.l451_4:
    and a1, a1, a2
    or a1, a3, a1
    ret
.l451_3:
    not a0, a1
    lui a3, 524272
    and a0, a0, a3
    lui a3, 524032
    beqz a0, .l451_4
    slli a0, a1, 1
    srli a7, a0, 17
    beqz a7, .l451_5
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
    j .l451_6
.l451_5:
    slli a0, a1, 16
    srli a0, a0, 16
    or a7, a6, a5
    or t1, a0, a4
    or a7, a7, t1
    beqz a7, .l451_7
    addi sp, sp, -16
    sw s0, 12(sp)
    sw s1, 8(sp)
    sw s2, 4(sp)
    or a7, a6, a0
    beqz a7, .l451_8
    li a7, 0
    li t0, 32
    li t1, 64
    li t2, 32
    mv t4, a6
    mv t3, a0
.l451_9:
    neg s0, t2
    sub t5, t0, t2
    srl t6, t3, s0
    bltz t5, .l451_10
    mv s0, t6
    j .l451_11
.l451_10:
    sub s1, t1, t2
    srl s0, t4, s0
    not s1, s1
    slli s2, t3, 1
    sll s1, s2, s1
    or s0, s0, s1
.l451_11:
    srai t5, t5, 31
    and t5, t5, t6
    or t5, s0, t5
    snez t5, t5
    addi t5, t5, -1
    and t5, t5, t2
    addi s0, t5, -32
    sll t6, t4, t5
    bltz s0, .l451_12
    mv t3, t6
    j .l451_13
.l451_12:
    sll t3, t3, t5
    not s1, t5
    srli t4, t4, 1
    srl t4, t4, s1
    or t3, t3, t4
.l451_13:
    srai s0, s0, 31
    and t4, s0, t6
    srli t2, t2, 1
    add a7, t5, a7
    bnez t2, .l451_9
    or t0, t4, t3
    seqz t0, t0
    add a7, a7, t0
    bnez a7, .l451_14
    j .l451_15
.l451_7:
    snez a3, t0
    or a3, a6, a3
    or a0, a3, a0
    bnez a0, .l451_16
    j .l451_17
.l451_8:
    li t0, 32
    li t1, 64
    li t2, 32
    mv t4, a5
    mv t3, a4
.l451_18:
    neg s0, t2
    sub t5, t0, t2
    srl t6, t3, s0
    bltz t5, .l451_19
    mv s0, t6
    j .l451_20
.l451_19:
    sub s1, t1, t2
    srl s0, t4, s0
    not s1, s1
    slli s2, t3, 1
    sll s1, s2, s1
    or s0, s0, s1
.l451_20:
    srai t5, t5, 31
    and t5, t5, t6
    or t5, s0, t5
    snez t5, t5
    addi t5, t5, -1
    and t5, t5, t2
    addi s0, t5, -32
    sll t6, t4, t5
    bltz s0, .l451_21
    mv t3, t6
    j .l451_22
.l451_21:
    sll t3, t3, t5
    not s1, t5
    srli t4, t4, 1
    srl t4, t4, s1
    or t3, t3, t4
.l451_22:
    srai s0, s0, 31
    and t4, s0, t6
    srli t2, t2, 1
    add a7, t5, a7
    bnez t2, .l451_18
    or t0, t4, t3
    seqz t0, t0
    add a7, a7, t0
    addi a7, a7, 64
.l451_14:
    li t0, 64
    blt a7, t0, .l451_23
    addi t0, a7, -96
    sll a6, a5, a7
    bltz t0, .l451_24
    mv a0, a6
    j .l451_25
.l451_23:
    not t0, a7
    addi t1, a7, -32
    sll t3, a6, a7
    bltz t1, .l451_26
    mv a0, t3
    j .l451_27
.l451_24:
    not a0, a7
    srli a5, a5, 1
    srl a0, a5, a0
    sll a4, a4, a7
    or a0, a4, a0
.l451_25:
    li a5, 0
    li a4, 0
    srai t0, t0, 31
    and a6, t0, a6
    j .l451_15
.l451_26:
    srli a6, a6, 1
    srl a6, a6, t0
    sll a0, a0, a7
    or a0, a0, a6
.l451_27:
    srai t2, t1, 31
    neg a6, a7
    li t4, 32
    sub t4, t4, a7
    srl t5, a4, a6
    bltz t4, .l451_28
    mv a6, t5
    j .l451_29
.l451_28:
    li t6, 64
    sub t6, t6, a7
    srl a6, a5, a6
    not t6, t6
    slli s0, a4, 1
    sll t6, s0, t6
    or a6, a6, t6
.l451_29:
    and t3, t2, t3
    srai t4, t4, 31
    and t5, t4, t5
    sll t4, a5, a7
    bltz t1, .l451_30
    mv a4, t4
    j .l451_31
.l451_30:
    srli a5, a5, 1
    srl a5, a5, t0
    sll a4, a4, a7
    or a4, a4, a5
.l451_31:
    or a0, t5, a0
    or a6, a6, t3
    and a5, t2, t4
.l451_15:
    li t0, 16
    sub a7, t0, a7
    lw s0, 12(sp)
    lw s1, 8(sp)
    lw s2, 4(sp)
    addi sp, sp, 16
.l451_6:
    or a4, a5, a4
    snez a4, a4
    or a4, a6, a4
    or a5, a4, a0
    beqz a5, .l451_32
    lui a5, 4
    addi a5, a5, 1022
    blt a5, a7, .l451_33
    li a5, -15
    li a3, 15
    slli a3, a3, 10
    slli a5, a5, 10
    blt a3, a7, .l451_34
    lui a3, 4
    addi a6, a3, -1086
    bge a7, a6, .l451_35
.l451_16:
    li a7, 0
    li a0, 0
    li a4, 1
    j .l451_36
.l451_32:
    li a0, 0
.l451_17:
    li a3, 0
    j .l451_4
.l451_33:
    li a0, 0
    j .l451_4
.l451_34:
    add a7, a7, a5
    j .l451_36
.l451_35:
    addi a6, a3, -1023
    addi a3, a3, -1055
    sub t0, a3, a7
    sub a6, a6, a7
    bltz t0, .l451_37
    srl a3, a0, t0
    j .l451_38
.l451_37:
    srl a3, a4, a6
    not t1, a6
    slli t2, a0, 1
    sll t1, t2, t1
    or a3, a3, t1
.l451_38:
    srl a6, a0, a6
    srai t0, t0, 31
    add a7, a7, a5
    addi a5, a7, 31
    addi t1, a7, 63
    bltz a5, .l451_39
    sll t2, a4, a5
    j .l451_40
.l451_39:
    neg a7, a7
    srli t2, a4, 1
    srl a7, t2, a7
    sll a0, a0, t1
    or t2, a0, a7
.l451_40:
    li a7, 0
    and a0, t0, a6
    sll a4, a4, t1
    srai a5, a5, 31
    and a4, a5, a4
    or a4, a4, t2
    snez a4, a4
    or a4, a3, a4
.l451_36:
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
    j .l451_4

__trunctfsf2:
    lw a1, 12(a0)
    lw a5, 8(a0)
    slli a2, a1, 1
    srli a6, a2, 1
    lui a3, 524272
    beq a6, a3, .l452_0
    sltu a3, a3, a6
    beqz a3, .l452_1
    j .l452_2
.l452_0:
    snez a3, a5
    bnez a3, .l452_2
.l452_1:
    lw a3, 4(a0)
    lw a4, 0(a0)
    or a7, a4, a3
    beqz a7, .l452_3
    lui a0, 524272
    xor a0, a6, a0
    or a0, a5, a0
    bnez a0, .l452_3
.l452_2:
    srli a5, a5, 25
    slli a0, a1, 7
    or a0, a5, a0
    slli a0, a0, 10
    srli a0, a0, 10
    lui a2, 523264
    or a0, a0, a2
.l452_4:
    lui a2, 524288
    and a1, a1, a2
    or a0, a0, a1
    fmv.w.x fa0, a0
    ret
.l452_3:
    not a0, a1
    lui a6, 524272
    and a6, a0, a6
    lui a0, 522240
    beqz a6, .l452_4
    srli a6, a2, 17
    beqz a6, .l452_5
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
    j .l452_6
.l452_5:
    slli a2, a1, 16
    srli a2, a2, 16
    or a6, a5, a4
    or t0, a2, a3
    or a6, a6, t0
    beqz a6, .l452_7
    addi sp, sp, -16
    sw s0, 12(sp)
    sw s1, 8(sp)
    or a6, a5, a2
    beqz a6, .l452_8
    li a6, 0
    li a7, 32
    li t0, 64
    li t1, 32
    mv t3, a5
    mv t2, a2
.l452_9:
    neg t6, t1
    sub t4, a7, t1
    srl t5, t2, t6
    bltz t4, .l452_10
    mv t6, t5
    j .l452_11
.l452_10:
    sub s0, t0, t1
    srl t6, t3, t6
    not s0, s0
    slli s1, t2, 1
    sll s0, s1, s0
    or t6, t6, s0
.l452_11:
    srai t4, t4, 31
    and t4, t4, t5
    or t4, t6, t4
    snez t4, t4
    addi t4, t4, -1
    and t4, t4, t1
    addi t6, t4, -32
    sll t5, t3, t4
    bltz t6, .l452_12
    mv t2, t5
    j .l452_13
.l452_12:
    sll t2, t2, t4
    not s0, t4
    srli t3, t3, 1
    srl t3, t3, s0
    or t2, t2, t3
.l452_13:
    srai t3, t6, 31
    and t3, t3, t5
    srli t1, t1, 1
    add a6, t4, a6
    bnez t1, .l452_9
    or a7, t3, t2
    seqz a7, a7
    add a6, a6, a7
    bnez a6, .l452_14
    j .l452_15
.l452_7:
    snez a0, a7
    or a0, a5, a0
    or a0, a0, a2
    bnez a0, .l452_16
    j .l452_4
.l452_8:
    li a7, 32
    li t0, 64
    li t1, 32
    mv t3, a4
    mv t2, a3
.l452_17:
    neg t6, t1
    sub t4, a7, t1
    srl t5, t2, t6
    bltz t4, .l452_18
    mv t6, t5
    j .l452_19
.l452_18:
    sub s0, t0, t1
    srl t6, t3, t6
    not s0, s0
    slli s1, t2, 1
    sll s0, s1, s0
    or t6, t6, s0
.l452_19:
    srai t4, t4, 31
    and t4, t4, t5
    or t4, t6, t4
    snez t4, t4
    addi t4, t4, -1
    and t4, t4, t1
    addi t6, t4, -32
    sll t5, t3, t4
    bltz t6, .l452_20
    mv t2, t5
    j .l452_21
.l452_20:
    sll t2, t2, t4
    not s0, t4
    srli t3, t3, 1
    srl t3, t3, s0
    or t2, t2, t3
.l452_21:
    srai t3, t6, 31
    and t3, t3, t5
    srli t1, t1, 1
    add a6, t4, a6
    bnez t1, .l452_17
    or a7, t3, t2
    seqz a7, a7
    add a6, a6, a7
    addi a6, a6, 64
.l452_14:
    li a7, 64
    blt a6, a7, .l452_22
    addi a7, a6, -96
    sll a5, a4, a6
    bltz a7, .l452_23
    mv a2, a5
    j .l452_24
.l452_22:
    not a7, a6
    addi t0, a6, -32
    sll t2, a5, a6
    bltz t0, .l452_25
    mv a2, t2
    j .l452_26
.l452_23:
    not a2, a6
    srli a4, a4, 1
    srl a2, a4, a2
    sll a3, a3, a6
    or a2, a3, a2
.l452_24:
    li a4, 0
    li a3, 0
    srai a7, a7, 31
    and a5, a7, a5
    j .l452_15
.l452_25:
    srli a5, a5, 1
    srl a5, a5, a7
    sll a2, a2, a6
    or a2, a2, a5
.l452_26:
    srai t1, t0, 31
    neg a5, a6
    li t3, 32
    sub t3, t3, a6
    srl t4, a3, a5
    bltz t3, .l452_27
    mv a5, t4
    j .l452_28
.l452_27:
    li t5, 64
    sub t5, t5, a6
    srl a5, a4, a5
    not t5, t5
    slli t6, a3, 1
    sll t5, t6, t5
    or a5, a5, t5
.l452_28:
    and t2, t1, t2
    srai t3, t3, 31
    and t4, t3, t4
    sll t3, a4, a6
    bltz t0, .l452_29
    mv a3, t3
    j .l452_30
.l452_29:
    srli a4, a4, 1
    srl a4, a4, a7
    sll a3, a3, a6
    or a3, a3, a4
.l452_30:
    or a2, t4, a2
    or a5, a5, t2
    and a4, t1, t3
.l452_15:
    li a7, 16
    sub a6, a7, a6
    lw s0, 12(sp)
    lw s1, 8(sp)
    addi sp, sp, 16
.l452_6:
    or a3, a4, a3
    snez a3, a3
    or a3, a5, a3
    or a4, a3, a2
    beqz a4, .l452_31
    lui a4, 4
    addi a5, a4, 126
    blt a5, a6, .l452_4
    lui a0, 1048572
    addi a5, a4, -128
    addi a4, a0, 128
    blt a5, a6, .l452_32
    lui a0, 4
    addi a5, a0, -190
    bge a6, a5, .l452_33
.l452_16:
    li a6, 0
    li a2, 0
    li a3, 1
    j .l452_34
.l452_31:
    li a0, 0
    j .l452_4
.l452_32:
    add a6, a6, a4
    j .l452_34
.l452_33:
    addi a5, a0, -127
    addi a0, a0, -159
    sub a7, a0, a6
    sub a5, a5, a6
    bltz a7, .l452_35
    srl a0, a2, a7
    j .l452_36
.l452_35:
    srl a0, a3, a5
    not t0, a5
    slli t1, a2, 1
    sll t0, t1, t0
    or a0, a0, t0
.l452_36:
    srl a5, a2, a5
    srai a7, a7, 31
    add a6, a6, a4
    addi a4, a6, 31
    addi t0, a6, 63
    bltz a4, .l452_37
    sll t1, a3, a4
    j .l452_38
.l452_37:
    neg a6, a6
    srli t1, a3, 1
    srl a6, t1, a6
    sll a2, a2, t0
    or t1, a2, a6
.l452_38:
    li a6, 0
    and a2, a7, a5
    sll a3, a3, t0
    srai a4, a4, 31
    and a3, a4, a3
    or a3, a3, t1
    snez a3, a3
    or a3, a0, a3
.l452_34:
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
    beq a4, a6, .l452_39
    sltiu a4, a4, 129
    xori a4, a4, 1
    j .l452_40
.l452_39:
    snez a4, a3
.l452_40:
    andi a2, a2, 511
    xori a2, a2, 384
    or a2, a3, a2
    seqz a2, a2
    or a2, a4, a2
    add a0, a0, a2
    j .l452_4

__trunctfsf2.ilp32:
    lw a1, 12(a0)
    lw a5, 8(a0)
    slli a2, a1, 1
    srli a6, a2, 1
    lui a3, 524272
    beq a6, a3, .l453_0
    sltu a3, a3, a6
    beqz a3, .l453_1
    j .l453_2
.l453_0:
    snez a3, a5
    bnez a3, .l453_2
.l453_1:
    lw a3, 4(a0)
    lw a4, 0(a0)
    or a7, a4, a3
    beqz a7, .l453_3
    lui a0, 524272
    xor a0, a6, a0
    or a0, a5, a0
    bnez a0, .l453_3
.l453_2:
    srli a5, a5, 25
    slli a0, a1, 7
    or a0, a5, a0
    slli a0, a0, 10
    srli a0, a0, 10
    lui a2, 523264
    or a0, a0, a2
.l453_4:
    lui a2, 524288
    and a1, a1, a2
    or a0, a0, a1
    ret
.l453_3:
    not a0, a1
    lui a6, 524272
    and a6, a0, a6
    lui a0, 522240
    beqz a6, .l453_4
    srli a6, a2, 17
    beqz a6, .l453_5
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
    j .l453_6
.l453_5:
    slli a2, a1, 16
    srli a2, a2, 16
    or a6, a5, a4
    or t0, a2, a3
    or a6, a6, t0
    beqz a6, .l453_7
    addi sp, sp, -16
    sw s0, 12(sp)
    sw s1, 8(sp)
    or a6, a5, a2
    beqz a6, .l453_8
    li a6, 0
    li a7, 32
    li t0, 64
    li t1, 32
    mv t3, a5
    mv t2, a2
.l453_9:
    neg t6, t1
    sub t4, a7, t1
    srl t5, t2, t6
    bltz t4, .l453_10
    mv t6, t5
    j .l453_11
.l453_10:
    sub s0, t0, t1
    srl t6, t3, t6
    not s0, s0
    slli s1, t2, 1
    sll s0, s1, s0
    or t6, t6, s0
.l453_11:
    srai t4, t4, 31
    and t4, t4, t5
    or t4, t6, t4
    snez t4, t4
    addi t4, t4, -1
    and t4, t4, t1
    addi t6, t4, -32
    sll t5, t3, t4
    bltz t6, .l453_12
    mv t2, t5
    j .l453_13
.l453_12:
    sll t2, t2, t4
    not s0, t4
    srli t3, t3, 1
    srl t3, t3, s0
    or t2, t2, t3
.l453_13:
    srai t3, t6, 31
    and t3, t3, t5
    srli t1, t1, 1
    add a6, t4, a6
    bnez t1, .l453_9
    or a7, t3, t2
    seqz a7, a7
    add a6, a6, a7
    bnez a6, .l453_14
    j .l453_15
.l453_7:
    snez a0, a7
    or a0, a5, a0
    or a0, a0, a2
    bnez a0, .l453_16
    j .l453_4
.l453_8:
    li a7, 32
    li t0, 64
    li t1, 32
    mv t3, a4
    mv t2, a3
.l453_17:
    neg t6, t1
    sub t4, a7, t1
    srl t5, t2, t6
    bltz t4, .l453_18
    mv t6, t5
    j .l453_19
.l453_18:
    sub s0, t0, t1
    srl t6, t3, t6
    not s0, s0
    slli s1, t2, 1
    sll s0, s1, s0
    or t6, t6, s0
.l453_19:
    srai t4, t4, 31
    and t4, t4, t5
    or t4, t6, t4
    snez t4, t4
    addi t4, t4, -1
    and t4, t4, t1
    addi t6, t4, -32
    sll t5, t3, t4
    bltz t6, .l453_20
    mv t2, t5
    j .l453_21
.l453_20:
    sll t2, t2, t4
    not s0, t4
    srli t3, t3, 1
    srl t3, t3, s0
    or t2, t2, t3
.l453_21:
    srai t3, t6, 31
    and t3, t3, t5
    srli t1, t1, 1
    add a6, t4, a6
    bnez t1, .l453_17
    or a7, t3, t2
    seqz a7, a7
    add a6, a6, a7
    addi a6, a6, 64
.l453_14:
    li a7, 64
    blt a6, a7, .l453_22
    addi a7, a6, -96
    sll a5, a4, a6
    bltz a7, .l453_23
    mv a2, a5
    j .l453_24
.l453_22:
    not a7, a6
    addi t0, a6, -32
    sll t2, a5, a6
    bltz t0, .l453_25
    mv a2, t2
    j .l453_26
.l453_23:
    not a2, a6
    srli a4, a4, 1
    srl a2, a4, a2
    sll a3, a3, a6
    or a2, a3, a2
.l453_24:
    li a4, 0
    li a3, 0
    srai a7, a7, 31
    and a5, a7, a5
    j .l453_15
.l453_25:
    srli a5, a5, 1
    srl a5, a5, a7
    sll a2, a2, a6
    or a2, a2, a5
.l453_26:
    srai t1, t0, 31
    neg a5, a6
    li t3, 32
    sub t3, t3, a6
    srl t4, a3, a5
    bltz t3, .l453_27
    mv a5, t4
    j .l453_28
.l453_27:
    li t5, 64
    sub t5, t5, a6
    srl a5, a4, a5
    not t5, t5
    slli t6, a3, 1
    sll t5, t6, t5
    or a5, a5, t5
.l453_28:
    and t2, t1, t2
    srai t3, t3, 31
    and t4, t3, t4
    sll t3, a4, a6
    bltz t0, .l453_29
    mv a3, t3
    j .l453_30
.l453_29:
    srli a4, a4, 1
    srl a4, a4, a7
    sll a3, a3, a6
    or a3, a3, a4
.l453_30:
    or a2, t4, a2
    or a5, a5, t2
    and a4, t1, t3
.l453_15:
    li a7, 16
    sub a6, a7, a6
    lw s0, 12(sp)
    lw s1, 8(sp)
    addi sp, sp, 16
.l453_6:
    or a3, a4, a3
    snez a3, a3
    or a3, a5, a3
    or a4, a3, a2
    beqz a4, .l453_31
    lui a4, 4
    addi a5, a4, 126
    blt a5, a6, .l453_4
    lui a0, 1048572
    addi a5, a4, -128
    addi a4, a0, 128
    blt a5, a6, .l453_32
    lui a0, 4
    addi a5, a0, -190
    bge a6, a5, .l453_33
.l453_16:
    li a6, 0
    li a2, 0
    li a3, 1
    j .l453_34
.l453_31:
    li a0, 0
    j .l453_4
.l453_32:
    add a6, a6, a4
    j .l453_34
.l453_33:
    addi a5, a0, -127
    addi a0, a0, -159
    sub a7, a0, a6
    sub a5, a5, a6
    bltz a7, .l453_35
    srl a0, a2, a7
    j .l453_36
.l453_35:
    srl a0, a3, a5
    not t0, a5
    slli t1, a2, 1
    sll t0, t1, t0
    or a0, a0, t0
.l453_36:
    srl a5, a2, a5
    srai a7, a7, 31
    add a6, a6, a4
    addi a4, a6, 31
    addi t0, a6, 63
    bltz a4, .l453_37
    sll t1, a3, a4
    j .l453_38
.l453_37:
    neg a6, a6
    srli t1, a3, 1
    srl a6, t1, a6
    sll a2, a2, t0
    or t1, a2, a6
.l453_38:
    li a6, 0
    and a2, a7, a5
    sll a3, a3, t0
    srai a4, a4, 31
    and a3, a4, a3
    or a3, a3, t1
    snez a3, a3
    or a3, a0, a3
.l453_34:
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
    beq a4, a6, .l453_39
    sltiu a4, a4, 129
    xori a4, a4, 1
    j .l453_40
.l453_39:
    snez a4, a3
.l453_40:
    andi a2, a2, 511
    xori a2, a2, 384
    or a2, a3, a2
    seqz a2, a2
    or a2, a4, a2
    add a0, a0, a2
    j .l453_4

__floatunditf:
    addi sp, sp, -48
    sw ra, 44(sp)
    sw s0, 40(sp)
    or a3, a1, a2
    mv s0, a0
    beqz a3, .l454_0
    li a0, 0
    li a3, 32
    li a4, 64
    li a5, 32
    mv a7, a1
    mv a6, a2
.l454_1:
    neg t2, a5
    sub t0, a3, a5
    srl t1, a6, t2
    bltz t0, .l454_2
    mv t2, t1
    j .l454_3
.l454_2:
    sub t3, a4, a5
    srl t2, a7, t2
    not t3, t3
    slli t4, a6, 1
    sll t3, t4, t3
    or t2, t2, t3
.l454_3:
    srai t0, t0, 31
    and t0, t0, t1
    or t0, t2, t0
    snez t0, t0
    addi t0, t0, -1
    and t0, t0, a5
    addi t2, t0, -32
    sll t1, a7, t0
    bltz t2, .l454_4
    mv a6, t1
    j .l454_5
.l454_4:
    sll a6, a6, t0
    not t3, t0
    srli a7, a7, 1
    srl a7, a7, t3
    or a6, a6, a7
.l454_5:
    srai a7, t2, 31
    and a7, a7, t1
    srli a5, a5, 1
    add a0, t0, a0
    bnez a5, .l454_1
    or a3, a7, a6
    seqz a5, a3
    add a5, a0, a5
    lui a0, 4
    addi a3, a0, 62
    sub a3, a3, a5
    addi a4, a5, -32
    sll a0, a1, a5
    bltz a4, .l454_6
    mv a1, a0
    j .l454_7
.l454_0:
    li a2, 0
    li a1, 0
    li a0, 0
    j .l454_8
.l454_6:
    sll a2, a2, a5
    not a5, a5
    srli a1, a1, 1
    srl a1, a1, a5
    or a1, a2, a1
.l454_7:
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
.l454_8:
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
    bltz a2, .l455_0
    mv a0, a1
    mv a4, a2
    j .l455_1
.l455_0:
    neg a0, a1
    snez a3, a1
    neg a4, a2
    sub a4, a4, a3
.l455_1:
    or a1, a1, a2
    beqz a1, .l455_2
    li a1, 0
    lui a3, 524288
    and a2, a2, a3
    li a3, 32
    li a5, 64
    li a6, 32
    mv t0, a0
    mv a7, a4
.l455_3:
    neg t3, a6
    sub t1, a3, a6
    srl t2, a7, t3
    bltz t1, .l455_4
    mv t3, t2
    j .l455_5
.l455_4:
    sub t4, a5, a6
    srl t3, t0, t3
    not t4, t4
    slli t5, a7, 1
    sll t4, t5, t4
    or t3, t3, t4
.l455_5:
    srai t1, t1, 31
    and t1, t1, t2
    or t1, t3, t1
    snez t1, t1
    addi t1, t1, -1
    and t1, t1, a6
    addi t3, t1, -32
    sll t2, t0, t1
    bltz t3, .l455_6
    mv a7, t2
    j .l455_7
.l455_6:
    sll a7, a7, t1
    not t4, t1
    srli t0, t0, 1
    srl t0, t0, t4
    or a7, a7, t0
.l455_7:
    srai t0, t3, 31
    and t0, t0, t2
    srli a6, a6, 1
    add a1, t1, a1
    bnez a6, .l455_3
    or a3, t0, a7
    seqz a6, a3
    add a6, a1, a6
    lui a1, 4
    addi a1, a1, 62
    sub a3, a1, a6
    addi a5, a6, -32
    sll a1, a0, a6
    bltz a5, .l455_8
    mv a0, a1
    j .l455_9
.l455_2:
    li a2, 0
    li a3, 0
    li a0, 0
    j .l455_10
.l455_8:
    sll a4, a4, a6
    not a6, a6
    srli a0, a0, 1
    srl a0, a0, a6
    or a0, a4, a0
.l455_9:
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
.l455_10:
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
    beqz a1, .l456_0
    li a0, 0
    li a5, 0
    li a2, 32
    li a3, 64
    li a4, 32
    mv a6, a1
.l456_1:
    neg t1, a4
    sub a7, a2, a4
    srl t0, a5, t1
    bltz a7, .l456_2
    mv t1, t0
    j .l456_3
.l456_2:
    sub t2, a3, a4
    srl t1, a6, t1
    not t2, t2
    slli t3, a5, 1
    sll t2, t3, t2
    or t1, t1, t2
.l456_3:
    srai a7, a7, 31
    and a7, a7, t0
    or a7, t1, a7
    snez a7, a7
    addi a7, a7, -1
    and a7, a7, a4
    addi t1, a7, -32
    sll t0, a6, a7
    bltz t1, .l456_4
    mv a5, t0
    j .l456_5
.l456_4:
    sll a5, a5, a7
    not t2, a7
    srli a6, a6, 1
    srl a6, a6, t2
    or a5, a5, a6
.l456_5:
    srai a6, t1, 31
    and a6, a6, t0
    srli a4, a4, 1
    add a0, a7, a0
    bnez a4, .l456_1
    or a2, a6, a5
    seqz a4, a2
    add a4, a0, a4
    lui a0, 4
    addi a3, a0, 62
    sub a3, a3, a4
    addi a2, a4, -32
    sll a0, a1, a4
    bltz a2, .l456_6
    mv a1, a0
    j .l456_7
.l456_0:
    li a2, 0
    li a3, 0
    li a0, 0
    j .l456_8
.l456_6:
    not a4, a4
    srli a1, a1, 1
    srl a1, a1, a4
.l456_7:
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
.l456_8:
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
    bltz a1, .l457_0
    mv a0, a1
    j .l457_1
.l457_0:
    neg a0, a1
.l457_1:
    and a4, a2, a4
    lui a2, 524288
    or a3, a0, a4
    and a2, a1, a2
    li a1, 0
    beqz a3, .l457_2
    li a3, 32
    li a5, 64
    li a6, 32
    mv t0, a0
    mv a7, a4
.l457_3:
    neg t3, a6
    sub t1, a3, a6
    srl t2, a7, t3
    bltz t1, .l457_4
    mv t3, t2
    j .l457_5
.l457_4:
    sub t4, a5, a6
    srl t3, t0, t3
    not t4, t4
    slli t5, a7, 1
    sll t4, t5, t4
    or t3, t3, t4
.l457_5:
    srai t1, t1, 31
    and t1, t1, t2
    or t1, t3, t1
    snez t1, t1
    addi t1, t1, -1
    and t1, t1, a6
    addi t3, t1, -32
    sll t2, t0, t1
    bltz t3, .l457_6
    mv a7, t2
    j .l457_7
.l457_6:
    sll a7, a7, t1
    not t4, t1
    srli t0, t0, 1
    srl t0, t0, t4
    or a7, a7, t0
.l457_7:
    srai t0, t3, 31
    and t0, t0, t2
    srli a6, a6, 1
    add a1, t1, a1
    bnez a6, .l457_3
    or a3, t0, a7
    seqz a6, a3
    add a6, a1, a6
    lui a1, 4
    addi a1, a1, 62
    sub a3, a1, a6
    addi a5, a6, -32
    sll a1, a0, a6
    bltz a5, .l457_8
    mv a0, a1
    j .l457_9
.l457_2:
    li a0, 0
    j .l457_10
.l457_8:
    sll a4, a4, a6
    not a6, a6
    srli a0, a0, 1
    srl a0, a0, a6
    or a0, a4, a0
.l457_9:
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
.l457_10:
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
    beqz a5, .l458_0
    slli a0, a3, 15
    srli a4, a4, 17
    srli a3, a3, 17
    or a4, a0, a4
    slli a0, a1, 15
    or a0, a0, a3
    or a0, a0, a2
    mv a3, a4
    j .l458_1
.l458_0:
    lw a5, 0(a0)
    slli a0, a1, 16
    srli a0, a0, 16
    or a6, a3, a5
    or a7, a0, a4
    or a6, a6, a7
    beqz a6, .l458_2
    addi sp, sp, -16
    sw s0, 12(sp)
    sw s1, 8(sp)
    or a6, a3, a0
    beqz a6, .l458_3
    li a6, 0
    li a7, 32
    li t0, 64
    li t1, 32
    mv t3, a3
    mv t2, a0
.l458_4:
    neg t6, t1
    sub t4, a7, t1
    srl t5, t2, t6
    bltz t4, .l458_5
    mv t6, t5
    j .l458_6
.l458_5:
    sub s0, t0, t1
    srl t6, t3, t6
    not s0, s0
    slli s1, t2, 1
    sll s0, s1, s0
    or t6, t6, s0
.l458_6:
    srai t4, t4, 31
    and t4, t4, t5
    or t4, t6, t4
    snez t4, t4
    addi t4, t4, -1
    and t4, t4, t1
    addi t6, t4, -32
    sll t5, t3, t4
    bltz t6, .l458_7
    mv t2, t5
    j .l458_8
.l458_7:
    sll t2, t2, t4
    not s0, t4
    srli t3, t3, 1
    srl t3, t3, s0
    or t2, t2, t3
.l458_8:
    srai t3, t6, 31
    and t3, t3, t5
    srli t1, t1, 1
    add a6, t4, a6
    bnez t1, .l458_4
    or a7, t3, t2
    seqz a7, a7
    add a6, a6, a7
    bnez a6, .l458_9
    j .l458_10
.l458_3:
    li a7, 32
    li t0, 64
    li t1, 32
    mv t3, a5
    mv t2, a4
.l458_11:
    neg t6, t1
    sub t4, a7, t1
    srl t5, t2, t6
    bltz t4, .l458_12
    mv t6, t5
    j .l458_13
.l458_12:
    sub s0, t0, t1
    srl t6, t3, t6
    not s0, s0
    slli s1, t2, 1
    sll s0, s1, s0
    or t6, t6, s0
.l458_13:
    srai t4, t4, 31
    and t4, t4, t5
    or t4, t6, t4
    snez t4, t4
    addi t4, t4, -1
    and t4, t4, t1
    addi t6, t4, -32
    sll t5, t3, t4
    bltz t6, .l458_14
    mv t2, t5
    j .l458_15
.l458_14:
    sll t2, t2, t4
    not s0, t4
    srli t3, t3, 1
    srl t3, t3, s0
    or t2, t2, t3
.l458_15:
    srai t3, t6, 31
    and t3, t3, t5
    srli t1, t1, 1
    add a6, t4, a6
    bnez t1, .l458_11
    or a7, t3, t2
    seqz a7, a7
    add a6, a6, a7
    addi a6, a6, 64
.l458_9:
    li a7, 64
    blt a6, a7, .l458_16
    addi a7, a6, -96
    sll a3, a5, a6
    bltz a7, .l458_17
    mv a0, a3
    j .l458_18
.l458_16:
    addi t0, a6, -32
    sll a7, a3, a6
    bltz t0, .l458_19
    mv a0, a7
    j .l458_20
.l458_17:
    not a0, a6
    srli a5, a5, 1
    srl a0, a5, a0
    sll a4, a4, a6
    or a0, a4, a0
.l458_18:
    srai a4, a7, 31
    and a3, a4, a3
    j .l458_10
.l458_19:
    not t1, a6
    srli a3, a3, 1
    srl a3, a3, t1
    sll a0, a0, a6
    or a0, a0, a3
.l458_20:
    srai a3, t0, 31
    and a3, a3, a7
    neg t1, a6
    li a7, 32
    sub a7, a7, a6
    srl t0, a4, t1
    bltz a7, .l458_21
    mv a4, t0
    j .l458_22
.l458_21:
    li t2, 64
    sub t2, t2, a6
    srl a5, a5, t1
    not t1, t2
    slli a4, a4, 1
    sll a4, a4, t1
    or a4, a5, a4
.l458_22:
    srai a5, a7, 31
    and a5, a5, t0
    or a0, a5, a0
    or a3, a4, a3
.l458_10:
    li a4, 16
    sub a5, a4, a6
    lw s0, 12(sp)
    lw s1, 8(sp)
    addi sp, sp, 16
.l458_1:
    lui a4, 4
    addi a4, a4, -1
    bge a5, a4, .l458_23
.l458_2:
    li a0, 0
    ret
.l458_23:
    lui a4, 1048572
    addi a4, a4, 1
    add a4, a5, a4
    li a6, 31
    and a1, a1, a2
    bgeu a4, a6, .l458_24
    lui a2, 4
    addi a4, a2, 30
    sub a4, a4, a5
    bltz a4, .l458_25
    srl a0, a0, a4
    bnez a1, .l458_26
    j .l458_27
.l458_24:
    seqz a0, a1
    lui a1, 524288
    sub a0, a1, a0
    ret
.l458_25:
    addi a2, a2, 62
    sub a2, a2, a5
    srl a3, a3, a2
    not a2, a2
    slli a0, a0, 1
    sll a0, a0, a2
    or a0, a3, a0
    beqz a1, .l458_27
.l458_26:
    neg a0, a0
.l458_27:
    ret

__fixtfdi:
    lw a1, 12(a0)
    lw a3, 8(a0)
    lw a4, 4(a0)
    slli a5, a1, 1
    srli a5, a5, 17
    lui a2, 524288
    beqz a5, .l459_0
    slli a0, a3, 15
    srli a4, a4, 17
    srli a3, a3, 17
    or a4, a0, a4
    slli a0, a1, 15
    or a0, a0, a3
    or a0, a0, a2
    mv a3, a4
    j .l459_1
.l459_0:
    lw a5, 0(a0)
    slli a0, a1, 16
    srli a0, a0, 16
    or a6, a3, a5
    or a7, a0, a4
    or a6, a6, a7
    beqz a6, .l459_2
    addi sp, sp, -16
    sw s0, 12(sp)
    sw s1, 8(sp)
    or a6, a3, a0
    beqz a6, .l459_3
    li a6, 0
    li a7, 32
    li t0, 64
    li t1, 32
    mv t3, a3
    mv t2, a0
.l459_4:
    neg t6, t1
    sub t4, a7, t1
    srl t5, t2, t6
    bltz t4, .l459_5
    mv t6, t5
    j .l459_6
.l459_5:
    sub s0, t0, t1
    srl t6, t3, t6
    not s0, s0
    slli s1, t2, 1
    sll s0, s1, s0
    or t6, t6, s0
.l459_6:
    srai t4, t4, 31
    and t4, t4, t5
    or t4, t6, t4
    snez t4, t4
    addi t4, t4, -1
    and t4, t4, t1
    addi t6, t4, -32
    sll t5, t3, t4
    bltz t6, .l459_7
    mv t2, t5
    j .l459_8
.l459_7:
    sll t2, t2, t4
    not s0, t4
    srli t3, t3, 1
    srl t3, t3, s0
    or t2, t2, t3
.l459_8:
    srai t3, t6, 31
    and t3, t3, t5
    srli t1, t1, 1
    add a6, t4, a6
    bnez t1, .l459_4
    or a7, t3, t2
    seqz a7, a7
    add a6, a6, a7
    bnez a6, .l459_9
    j .l459_10
.l459_3:
    li a7, 32
    li t0, 64
    li t1, 32
    mv t3, a5
    mv t2, a4
.l459_11:
    neg t6, t1
    sub t4, a7, t1
    srl t5, t2, t6
    bltz t4, .l459_12
    mv t6, t5
    j .l459_13
.l459_12:
    sub s0, t0, t1
    srl t6, t3, t6
    not s0, s0
    slli s1, t2, 1
    sll s0, s1, s0
    or t6, t6, s0
.l459_13:
    srai t4, t4, 31
    and t4, t4, t5
    or t4, t6, t4
    snez t4, t4
    addi t4, t4, -1
    and t4, t4, t1
    addi t6, t4, -32
    sll t5, t3, t4
    bltz t6, .l459_14
    mv t2, t5
    j .l459_15
.l459_14:
    sll t2, t2, t4
    not s0, t4
    srli t3, t3, 1
    srl t3, t3, s0
    or t2, t2, t3
.l459_15:
    srai t3, t6, 31
    and t3, t3, t5
    srli t1, t1, 1
    add a6, t4, a6
    bnez t1, .l459_11
    or a7, t3, t2
    seqz a7, a7
    add a6, a6, a7
    addi a6, a6, 64
.l459_9:
    li a7, 64
    blt a6, a7, .l459_16
    addi a7, a6, -96
    sll a3, a5, a6
    bltz a7, .l459_17
    mv a0, a3
    j .l459_18
.l459_16:
    addi t0, a6, -32
    sll a7, a3, a6
    bltz t0, .l459_19
    mv a0, a7
    j .l459_20
.l459_17:
    not a0, a6
    srli a5, a5, 1
    srl a0, a5, a0
    sll a4, a4, a6
    or a0, a4, a0
.l459_18:
    srai a4, a7, 31
    and a3, a4, a3
    j .l459_10
.l459_19:
    not t1, a6
    srli a3, a3, 1
    srl a3, a3, t1
    sll a0, a0, a6
    or a0, a0, a3
.l459_20:
    srai a3, t0, 31
    and a3, a3, a7
    neg t1, a6
    li a7, 32
    sub a7, a7, a6
    srl t0, a4, t1
    bltz a7, .l459_21
    mv a4, t0
    j .l459_22
.l459_21:
    li t2, 64
    sub t2, t2, a6
    srl a5, a5, t1
    not t1, t2
    slli a4, a4, 1
    sll a4, a4, t1
    or a4, a5, a4
.l459_22:
    srai a5, a7, 31
    and a5, a5, t0
    or a0, a5, a0
    or a3, a4, a3
.l459_10:
    li a4, 16
    sub a5, a4, a6
    lw s0, 12(sp)
    lw s1, 8(sp)
    addi sp, sp, 16
.l459_1:
    lui a4, 4
    addi a4, a4, -1
    bge a5, a4, .l459_23
.l459_2:
    li a0, 0
    li a1, 0
    ret
.l459_23:
    lui a4, 1048572
    addi a4, a4, 1
    add a4, a5, a4
    li a6, 63
    and a2, a1, a2
    bgeu a4, a6, .l459_24
    lui a4, 4
    addi a1, a4, 62
    sub a6, a1, a5
    srl a1, a0, a6
    addi a4, a4, 30
    sub a5, a4, a5
    srai a4, a5, 31
    bltz a5, .l459_25
    srl a0, a0, a5
    j .l459_26
.l459_24:
    seqz a0, a2
    lui a1, 524288
    sub a1, a1, a0
    j .l459_27
.l459_25:
    srl a3, a3, a6
    not a5, a6
    slli a0, a0, 1
    sll a0, a0, a5
    or a0, a3, a0
.l459_26:
    and a1, a4, a1
    beqz a2, .l459_28
    snez a2, a0
    add a1, a1, a2
    neg a1, a1
.l459_27:
    neg a0, a0
.l459_28:
    ret

__fixunstfsi:
    lw a1, 12(a0)
    lw a3, 8(a0)
    lw a4, 4(a0)
    slli a5, a1, 1
    srli a5, a5, 17
    beqz a5, .l460_0
    slli a0, a3, 15
    srli a4, a4, 17
    srli a3, a3, 17
    or a0, a0, a4
    slli a2, a1, 15
    or a2, a2, a3
    lui a3, 524288
    or a2, a2, a3
    mv a3, a0
    j .l460_1
.l460_0:
    lw a0, 0(a0)
    slli a2, a1, 16
    srli a2, a2, 16
    or a5, a3, a0
    or a6, a2, a4
    or a5, a5, a6
    beqz a5, .l460_2
    addi sp, sp, -16
    sw s0, 12(sp)
    or a5, a3, a2
    beqz a5, .l460_3
    li a5, 0
    li a6, 32
    li a7, 64
    li t0, 32
    mv t2, a3
    mv t1, a2
.l460_4:
    neg t5, t0
    sub t3, a6, t0
    srl t4, t1, t5
    bltz t3, .l460_5
    mv t5, t4
    j .l460_6
.l460_5:
    sub t6, a7, t0
    srl t5, t2, t5
    not t6, t6
    slli s0, t1, 1
    sll t6, s0, t6
    or t5, t5, t6
.l460_6:
    srai t3, t3, 31
    and t3, t3, t4
    or t3, t5, t3
    snez t3, t3
    addi t3, t3, -1
    and t3, t3, t0
    addi t5, t3, -32
    sll t4, t2, t3
    bltz t5, .l460_7
    mv t1, t4
    j .l460_8
.l460_7:
    sll t1, t1, t3
    not t6, t3
    srli t2, t2, 1
    srl t2, t2, t6
    or t1, t1, t2
.l460_8:
    srai t2, t5, 31
    and t2, t2, t4
    srli t0, t0, 1
    add a5, t3, a5
    bnez t0, .l460_4
    or a6, t2, t1
    seqz a6, a6
    add a5, a5, a6
    bnez a5, .l460_9
    j .l460_10
.l460_2:
    li a0, 0
    ret
.l460_3:
    li a6, 32
    li a7, 64
    li t0, 32
    mv t2, a0
    mv t1, a4
.l460_11:
    neg t5, t0
    sub t3, a6, t0
    srl t4, t1, t5
    bltz t3, .l460_12
    mv t5, t4
    j .l460_13
.l460_12:
    sub t6, a7, t0
    srl t5, t2, t5
    not t6, t6
    slli s0, t1, 1
    sll t6, s0, t6
    or t5, t5, t6
.l460_13:
    srai t3, t3, 31
    and t3, t3, t4
    or t3, t5, t3
    snez t3, t3
    addi t3, t3, -1
    and t3, t3, t0
    addi t5, t3, -32
    sll t4, t2, t3
    bltz t5, .l460_14
    mv t1, t4
    j .l460_15
.l460_14:
    sll t1, t1, t3
    not t6, t3
    srli t2, t2, 1
    srl t2, t2, t6
    or t1, t1, t2
.l460_15:
    srai t2, t5, 31
    and t2, t2, t4
    srli t0, t0, 1
    add a5, t3, a5
    bnez t0, .l460_11
    or a6, t2, t1
    seqz a6, a6
    add a5, a5, a6
    addi a5, a5, 64
.l460_9:
    li a6, 64
    blt a5, a6, .l460_16
    addi a6, a5, -96
    sll a3, a0, a5
    bltz a6, .l460_17
    mv a2, a3
    j .l460_18
.l460_16:
    addi a7, a5, -32
    sll a6, a3, a5
    bltz a7, .l460_19
    mv a2, a6
    j .l460_20
.l460_17:
    not a2, a5
    srli a0, a0, 1
    srl a0, a0, a2
    sll a2, a4, a5
    or a2, a2, a0
.l460_18:
    srai a0, a6, 31
    and a3, a0, a3
    j .l460_10
.l460_19:
    not t0, a5
    srli a3, a3, 1
    srl a3, a3, t0
    sll a2, a2, a5
    or a2, a2, a3
.l460_20:
    srai a3, a7, 31
    and a3, a3, a6
    neg t0, a5
    li a6, 32
    sub a6, a6, a5
    srl a7, a4, t0
    bltz a6, .l460_21
    mv a0, a7
    j .l460_22
.l460_21:
    li t1, 64
    sub t1, t1, a5
    srl a0, a0, t0
    not t0, t1
    slli a4, a4, 1
    sll a4, a4, t0
    or a0, a0, a4
.l460_22:
    srai a4, a6, 31
    and a4, a4, a7
    or a2, a4, a2
    or a3, a0, a3
.l460_10:
    li a0, 16
    sub a5, a0, a5
    lw s0, 12(sp)
    addi sp, sp, 16
.l460_1:
    li a0, 0
    bltz a1, .l460_23
    lui a1, 4
    addi a1, a1, -1
    blt a5, a1, .l460_23
    lui a0, 1048572
    addi a0, a0, 1
    add a1, a5, a0
    li a4, 31
    li a0, -1
    bltu a4, a1, .l460_23
    lui a0, 4
    addi a1, a0, 30
    sub a1, a1, a5
    bltz a1, .l460_24
    srl a0, a2, a1
.l460_23:
    ret
.l460_24:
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
    beqz a5, .l461_0
    slli a0, a3, 15
    srli a4, a4, 17
    srli a3, a3, 17
    or a0, a0, a4
    slli a2, a1, 15
    or a2, a2, a3
    lui a3, 524288
    or a2, a2, a3
    mv a3, a0
    j .l461_1
.l461_0:
    lw a0, 0(a0)
    slli a2, a1, 16
    srli a2, a2, 16
    or a5, a3, a0
    or a6, a2, a4
    or a5, a5, a6
    beqz a5, .l461_2
    addi sp, sp, -16
    sw s0, 12(sp)
    or a5, a3, a2
    beqz a5, .l461_3
    li a5, 0
    li a6, 32
    li a7, 64
    li t0, 32
    mv t2, a3
    mv t1, a2
.l461_4:
    neg t5, t0
    sub t3, a6, t0
    srl t4, t1, t5
    bltz t3, .l461_5
    mv t5, t4
    j .l461_6
.l461_5:
    sub t6, a7, t0
    srl t5, t2, t5
    not t6, t6
    slli s0, t1, 1
    sll t6, s0, t6
    or t5, t5, t6
.l461_6:
    srai t3, t3, 31
    and t3, t3, t4
    or t3, t5, t3
    snez t3, t3
    addi t3, t3, -1
    and t3, t3, t0
    addi t5, t3, -32
    sll t4, t2, t3
    bltz t5, .l461_7
    mv t1, t4
    j .l461_8
.l461_7:
    sll t1, t1, t3
    not t6, t3
    srli t2, t2, 1
    srl t2, t2, t6
    or t1, t1, t2
.l461_8:
    srai t2, t5, 31
    and t2, t2, t4
    srli t0, t0, 1
    add a5, t3, a5
    bnez t0, .l461_4
    or a6, t2, t1
    seqz a6, a6
    add a5, a5, a6
    bnez a5, .l461_9
    j .l461_10
.l461_2:
    li a0, 0
    li a1, 0
    ret
.l461_3:
    li a6, 32
    li a7, 64
    li t0, 32
    mv t2, a0
    mv t1, a4
.l461_11:
    neg t5, t0
    sub t3, a6, t0
    srl t4, t1, t5
    bltz t3, .l461_12
    mv t5, t4
    j .l461_13
.l461_12:
    sub t6, a7, t0
    srl t5, t2, t5
    not t6, t6
    slli s0, t1, 1
    sll t6, s0, t6
    or t5, t5, t6
.l461_13:
    srai t3, t3, 31
    and t3, t3, t4
    or t3, t5, t3
    snez t3, t3
    addi t3, t3, -1
    and t3, t3, t0
    addi t5, t3, -32
    sll t4, t2, t3
    bltz t5, .l461_14
    mv t1, t4
    j .l461_15
.l461_14:
    sll t1, t1, t3
    not t6, t3
    srli t2, t2, 1
    srl t2, t2, t6
    or t1, t1, t2
.l461_15:
    srai t2, t5, 31
    and t2, t2, t4
    srli t0, t0, 1
    add a5, t3, a5
    bnez t0, .l461_11
    or a6, t2, t1
    seqz a6, a6
    add a5, a5, a6
    addi a5, a5, 64
.l461_9:
    li a6, 64
    blt a5, a6, .l461_16
    addi a6, a5, -96
    sll a3, a0, a5
    bltz a6, .l461_17
    mv a2, a3
    j .l461_18
.l461_16:
    addi a7, a5, -32
    sll a6, a3, a5
    bltz a7, .l461_19
    mv a2, a6
    j .l461_20
.l461_17:
    not a2, a5
    srli a0, a0, 1
    srl a0, a0, a2
    sll a2, a4, a5
    or a2, a2, a0
.l461_18:
    srai a0, a6, 31
    and a3, a0, a3
    j .l461_10
.l461_19:
    not t0, a5
    srli a3, a3, 1
    srl a3, a3, t0
    sll a2, a2, a5
    or a2, a2, a3
.l461_20:
    srai a3, a7, 31
    and a3, a3, a6
    neg t0, a5
    li a6, 32
    sub a6, a6, a5
    srl a7, a4, t0
    bltz a6, .l461_21
    mv a0, a7
    j .l461_22
.l461_21:
    li t1, 64
    sub t1, t1, a5
    srl a0, a0, t0
    not t0, t1
    slli a4, a4, 1
    sll a4, a4, t0
    or a0, a0, a4
.l461_22:
    srai a4, a6, 31
    and a4, a4, a7
    or a2, a4, a2
    or a3, a0, a3
.l461_10:
    li a0, 16
    sub a5, a0, a5
    lw s0, 12(sp)
    addi sp, sp, 16
.l461_1:
    li a0, 0
    bltz a1, .l461_23
    lui a1, 4
    addi a4, a1, -1
    mv a1, a0
    blt a5, a4, .l461_24
    lui a0, 1048572
    addi a0, a0, 1
    add a4, a5, a0
    li a0, -1
    li a6, 63
    li a1, -1
    bltu a6, a4, .l461_24
    lui a0, 4
    addi a4, a0, 62
    addi a0, a0, 30
    sub a1, a0, a5
    sub a4, a4, a5
    bltz a1, .l461_25
    srl a0, a2, a1
    j .l461_26
.l461_23:
    mv a1, a0
    ret
.l461_25:
    srl a0, a3, a4
    not a3, a4
    slli a5, a2, 1
    sll a3, a5, a3
    or a0, a0, a3
.l461_26:
    srl a2, a2, a4
    srai a1, a1, 31
    and a1, a1, a2
.l461_24:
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
    bnez a7, .l464_0
    srli a5, a5, 1
    beq a5, a6, .l464_1
    sltu a6, a6, a5
    beqz a6, .l464_2
    j .l464_3
.l464_0:
    srli a5, a5, 17
    lui a6, 4
    addi a7, a6, 110
    bltu a7, a5, .l464_4
    addi a6, a6, -2
    bltu a6, a5, .l464_5
    li a1, 0
    li a3, 0
    li a4, 0
    lui a5, 524288
    and a2, a2, a5
    j .l464_4
.l464_1:
    snez a6, a4
    bnez a6, .l464_3
.l464_2:
    or a6, a1, a3
    beqz a6, .l464_4
    lui a6, 524272
    xor a5, a5, a6
    or a5, a4, a5
    bnez a5, .l464_4
.l464_3:
    li a1, 0
    li a3, 0
    li a4, 0
    lui a2, 524280
    j .l464_4
.l464_5:
    li a6, 1
    lui a7, 4
    srli t1, a5, 4
    li t2, 1026
    addi t0, a7, 47
    bltu t2, t1, .l464_6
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
    j .l464_7
.l464_6:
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
.l464_7:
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
.l464_4:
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
    bnez a5, .l465_0
    srli a5, a6, 1
    beq a5, a7, .l465_1
    sltu a6, a7, a5
    beqz a6, .l465_2
    j .l465_3
.l465_0:
    srli a7, a6, 17
    lui a5, 4
    addi t0, a5, 110
    bltu t0, a7, .l465_4
    li t0, -1
    addi t0, t0, 1
    seqz t0, t0
    lui t1, 524288
    addi t1, t1, -1
    add t0, t0, t1
    addi t1, a5, -2
    and a5, a2, t0
    bltu t1, a7, .l465_5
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
    j .l465_4
.l465_1:
    snez a6, a3
    bnez a6, .l465_3
.l465_2:
    or a6, a1, a4
    beqz a6, .l465_4
    lui a6, 524272
    xor a5, a5, a6
    or a5, a3, a5
    bnez a5, .l465_4
.l465_3:
    li a1, 0
    li a4, 0
    li a3, 0
    lui a2, 524280
    j .l465_4
.l465_5:
    li t1, 1
    lui a6, 4
    srli t0, a7, 4
    li t3, 1026
    addi t2, a6, 47
    bltu t3, t0, .l465_6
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
    j .l465_7
.l465_6:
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
.l465_7:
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
    beq a4, t3, .l465_8
    sltu t2, a4, t3
.l465_8:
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
.l465_4:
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
    bnez a5, .l466_0
    srli a5, a6, 1
    beq a5, a7, .l466_1
    sltu a6, a7, a5
    beqz a6, .l466_2
    j .l466_3
.l466_0:
    srli a7, a6, 17
    lui a5, 4
    addi t0, a5, 110
    bltu t0, a7, .l466_4
    li t0, -1
    addi t0, t0, 1
    seqz t0, t0
    lui t1, 524288
    addi t1, t1, -1
    add t0, t0, t1
    addi t1, a5, -2
    and a5, a2, t0
    bltu t1, a7, .l466_5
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
    j .l466_4
.l466_1:
    snez a6, a3
    bnez a6, .l466_3
.l466_2:
    or a6, a1, a4
    beqz a6, .l466_4
    lui a6, 524272
    xor a5, a5, a6
    or a5, a3, a5
    bnez a5, .l466_4
.l466_3:
    li a1, 0
    li a4, 0
    li a3, 0
    lui a2, 524280
    j .l466_4
.l466_5:
    li t1, 1
    lui a6, 4
    srli t0, a7, 4
    li t3, 1026
    addi t2, a6, 47
    bltu t3, t0, .l466_6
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
    j .l466_7
.l466_6:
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
.l466_7:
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
    beq a4, t3, .l466_8
    sltu t2, a4, t3
.l466_8:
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
.l466_4:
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
    bnez a7, .l467_0
    srli a5, a5, 1
    beq a5, a6, .l467_1
    sltu a6, a6, a5
    beqz a6, .l467_2
    j .l467_3
.l467_0:
    srli t3, a5, 17
    lui a6, 4
    addi a7, a6, 110
    bltu a7, t3, .l467_4
    addi a6, a6, -2
    bltu a6, t3, .l467_5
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
    j .l467_4
.l467_1:
    snez a6, a3
    bnez a6, .l467_3
.l467_2:
    or a6, a1, a4
    beqz a6, .l467_4
    lui a6, 524272
    xor a5, a5, a6
    or a5, a3, a5
    bnez a5, .l467_4
.l467_3:
    li a1, 0
    li a4, 0
    li a3, 0
    lui a2, 524280
    j .l467_4
.l467_5:
    li a5, 1
    lui a6, 4
    addi a7, a6, 46
    srli t0, t3, 4
    li t1, 1027
    sub t2, a7, t3
    bgeu t0, t1, .l467_6
    addi a6, t2, 1
    li t0, -1
    addi a7, t2, -31
    sll a6, t0, a6
    bltz a7, .l467_7
    sll t0, t0, a7
    j .l467_8
.l467_6:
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
    bne t3, t0, .l467_9
    li t3, 0
    li t4, 0
    li t5, 0
    li t0, -1
    j .l467_10
.l467_7:
    li t0, 30
    sub t0, t0, t2
    lui t1, 524288
    addi t1, t1, -1
    srl t0, t1, t0
    or t0, a6, t0
.l467_8:
    srai a7, a7, 31
    lui t1, 4
    addi t1, t1, 47
    and a6, a7, a6
    li a7, 0
    bne t3, t1, .l467_11
    li t1, 0
    j .l467_12
.l467_9:
    li t0, -1
.l467_12:
    li t3, 0
    li t4, 0
    sll t5, a5, t2
    addi t2, t2, 32
    srai a5, t2, 31
    and a5, a5, t5
    slti t2, t2, 0
    addi t2, t2, -1
    and t5, t2, t5
    j .l467_10
.l467_11:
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
.l467_10:
    add a1, a5, a1
    sltu a5, a1, a5
    add a4, t5, a4
    add a4, a4, a5
    beq a4, t5, .l467_13
    sltu a5, a4, t5
.l467_13:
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
.l467_4:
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
    beq a5, a6, .l468_0
    sltu a0, a6, a5
    beqz a0, .l468_1
    j .l468_2
.l468_0:
    snez a0, a2
    bnez a0, .l468_2
.l468_1:
    lw a0, 4(a1)
    lw a1, 0(a1)
    or a6, a1, a0
    beqz a6, .l468_3
    lui a6, 524272
    xor a5, a5, a6
    or a5, a2, a5
    bnez a5, .l468_3
.l468_2:
    li a1, 0
    li a0, 0
    li a2, 0
    lui a3, 524280
.l468_4:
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
.l468_3:
    lui a5, 524272
    xor a5, a3, a5
    or a5, a2, a5
    beqz a5, .l468_4
    srli a5, a2, 31
    or a4, a4, a5
    slli a5, a2, 1
    or a5, a5, a1
    or a4, a4, a0
    or a4, a5, a4
    beqz a4, .l468_4
    bltz a3, .l468_2
    srli a4, a3, 16
    beqz a4, .l468_5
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
    j .l468_6
.l468_5:
    slli a3, a3, 16
    srli a3, a3, 16
    or a4, a2, a1
    or a5, a3, a0
    or a4, a4, a5
    beqz a4, .l468_7
    or a4, a2, a3
    beqz a4, .l468_8
    li a4, 0
    li a5, 32
    li a6, 64
    li a7, 32
    mv t1, a2
    mv t0, a3
.l468_9:
    neg t4, a7
    sub t2, a5, a7
    srl t3, t0, t4
    bltz t2, .l468_10
    mv t4, t3
    j .l468_11
.l468_10:
    sub t5, a6, a7
    srl t4, t1, t4
    not t5, t5
    slli t6, t0, 1
    sll t5, t6, t5
    or t4, t4, t5
.l468_11:
    srai t2, t2, 31
    and t2, t2, t3
    or t2, t4, t2
    snez t2, t2
    addi t2, t2, -1
    and t2, t2, a7
    addi t4, t2, -32
    sll t3, t1, t2
    bltz t4, .l468_12
    mv t0, t3
    j .l468_13
.l468_12:
    sll t0, t0, t2
    not t5, t2
    srli t1, t1, 1
    srl t1, t1, t5
    or t0, t0, t1
.l468_13:
    srai t1, t4, 31
    and t1, t1, t3
    srli a7, a7, 1
    add a4, t2, a4
    bnez a7, .l468_9
    or a5, t1, t0
    seqz a5, a5
    add a4, a4, a5
    bnez a4, .l468_14
    j .l468_15
.l468_7:
    lui a4, 1048572
    addi a4, a4, 1
    j .l468_16
.l468_8:
    li a5, 32
    li a6, 64
    li a7, 32
    mv t1, a1
    mv t0, a0
.l468_17:
    neg t4, a7
    sub t2, a5, a7
    srl t3, t0, t4
    bltz t2, .l468_18
    mv t4, t3
    j .l468_19
.l468_18:
    sub t5, a6, a7
    srl t4, t1, t4
    not t5, t5
    slli t6, t0, 1
    sll t5, t6, t5
    or t4, t4, t5
.l468_19:
    srai t2, t2, 31
    and t2, t2, t3
    or t2, t4, t2
    snez t2, t2
    addi t2, t2, -1
    and t2, t2, a7
    addi t4, t2, -32
    sll t3, t1, t2
    bltz t4, .l468_20
    mv t0, t3
    j .l468_21
.l468_20:
    sll t0, t0, t2
    not t5, t2
    srli t1, t1, 1
    srl t1, t1, t5
    or t0, t0, t1
.l468_21:
    srai t1, t4, 31
    and t1, t1, t3
    srli a7, a7, 1
    add a4, t2, a4
    bnez a7, .l468_17
    or a5, t1, t0
    seqz a5, a5
    add a4, a4, a5
    addi a4, a4, 64
.l468_14:
    li a5, 64
    blt a4, a5, .l468_22
    addi a5, a4, -96
    sll a2, a1, a4
    bltz a5, .l468_23
    mv a3, a2
    j .l468_24
.l468_22:
    not a5, a4
    addi a6, a4, -32
    sll t0, a2, a4
    bltz a6, .l468_25
    mv a2, t0
    j .l468_26
.l468_23:
    not a3, a4
    srli a1, a1, 1
    srl a1, a1, a3
    sll a3, a0, a4
    or a3, a3, a1
.l468_24:
    li a1, 0
    li a0, 0
    srai a5, a5, 31
    and a2, a5, a2
    j .l468_15
.l468_25:
    srli a2, a2, 1
    srl a2, a2, a5
    sll a3, a3, a4
    or a2, a3, a2
.l468_26:
    srai a7, a6, 31
    neg t1, a4
    li a3, 32
    sub a3, a3, a4
    srl t2, a0, t1
    bltz a3, .l468_27
    mv t1, t2
    j .l468_28
.l468_27:
    li t3, 64
    sub t3, t3, a4
    srl t1, a1, t1
    not t3, t3
    slli t4, a0, 1
    sll t3, t4, t3
    or t1, t1, t3
.l468_28:
    and t0, a7, t0
    srai a3, a3, 31
    and a3, a3, t2
    sll t2, a1, a4
    bltz a6, .l468_29
    mv a0, t2
    j .l468_30
.l468_29:
    srli a1, a1, 1
    srl a1, a1, a5
    sll a0, a0, a4
    or a0, a0, a1
.l468_30:
    or a3, a3, a2
    or a2, t1, t0
    and a1, a7, t2
.l468_15:
    li a5, 16
    sub a4, a5, a4
.l468_6:
    lui a5, 1048572
    addi a5, a5, 1
    add a4, a4, a5
    andi a5, a4, 1
    bnez a5, .l468_16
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
    bltz t3, .l468_31
    sll a6, a2, a7
    j .l468_32
.l468_31:
    sll a6, a3, a7
    srli t4, a2, 1
    srl t4, t4, t1
    or a6, a6, t4
.l468_32:
    srl a2, a2, a5
    sll t2, t2, t0
    srl t4, a1, a5
    slli t5, a0, 1
    sll t0, t5, t0
    or t0, t4, t0
    srl t4, a0, a5
    bltz t3, .l468_33
    sll a1, a1, a7
    j .l468_34
.l468_33:
    sll a0, a0, a7
    srli a1, a1, 1
    srl a1, a1, t1
    or a1, a0, a1
.l468_34:
    or a2, a2, t2
    srl a3, a3, a5
    or a0, a6, t4
    snez a1, a1
    or a1, t0, a1
.l468_16:
    li t5, 0
    li a5, 0
    li t1, 0
    li a6, 0
    li t4, 0
    li a7, 0
    li t2, 0
    li t0, 0
    li t3, 115
.l468_35:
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
    beq a6, s2, .l468_36
    sltu t6, a6, s2
    j .l468_37
.l468_36:
    sltu t6, t1, s1
.l468_37:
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
    beq a5, s4, .l468_38
    sltu s5, s4, a5
    j .l468_39
.l468_38:
    sltu s5, t5, s3
.l468_39:
    xor s6, a6, s2
    xor s7, t1, s1
    or s6, s7, s6
    beqz s6, .l468_40
    xori s5, t6, 1
.l468_40:
    slli t6, t4, 1
    beqz s5, .l468_41
    beq a5, s4, .l468_42
    sltu s5, s4, a5
    j .l468_43
.l468_41:
    mv t5, s3
    j .l468_44
.l468_42:
    sltu s5, t5, s3
.l468_43:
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
.l468_44:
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
    bnez t3, .l468_35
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
    j .l468_4
