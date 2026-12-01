memcpy:
    mv t0, a0
    li t1, 4
    bltu a2, t1, 2f
1:
    lw t2, 0(a1)
    sw t2, 0(t0)
    addi a1, a1, 4
    addi t0, t0, 4
    addi a2, a2, -4
    bgeu a2, t1, 1b
2:
    beqz a2, 4f
3:
    lbu t2, 0(a1)
    sb t2, 0(t0)
    addi a1, a1, 1
    addi t0, t0, 1
    addi a2, a2, -1
    bnez a2, 3b
4:
    ret

memmove:
    bleu a0, a1, memcpy
    add t0, a0, a2
    add a1, a1, a2
    li t1, 4
    bltu a2, t1, 2f
1:
    addi a1, a1, -4
    addi t0, t0, -4
    lw t2, 0(a1)
    sw t2, 0(t0)
    addi a2, a2, -4
    bgeu a2, t1, 1b
2:
    beqz a2, 4f
3:
    addi a1, a1, -1
    addi t0, t0, -1
    lbu t2, 0(a1)
    sb t2, 0(t0)
    addi a2, a2, -1
    bnez a2, 3b
4:
    ret

memset:
    mv t0, a0
    andi a1, a1, 255
    slli t2, a1, 8
    or a1, a1, t2
    slli t2, a1, 16
    or a1, a1, t2
    li t1, 4
    bltu a2, t1, 2f
1:
    sw a1, 0(t0)
    addi t0, t0, 4
    addi a2, a2, -4
    bgeu a2, t1, 1b
2:
    beqz a2, 4f
3:
    sb a1, 0(t0)
    addi t0, t0, 1
    addi a2, a2, -1
    bnez a2, 3b
4:
    ret

memcmp:
    beqz a2, 2f
1:
    lbu t0, 0(a0)
    lbu t1, 0(a1)
    bne t0, t1, 3f
    addi a0, a0, 1
    addi a1, a1, 1
    addi a2, a2, -1
    bnez a2, 1b
2:
    li a0, 0
    ret
3:
    sub a0, t0, t1
    ret

strlen:
    mv t0, a0
1:
    lbu t1, 0(t0)
    beqz t1, 2f
    addi t0, t0, 1
    j 1b
2:
    sub a0, t0, a0
    ret

__stack_chk_fail:
    li a0, 2
    la a1, .Llasm_smashed
    li a2, 24
    li a7, 64
    ecall
    li a0, 134
    li a7, 93
    ecall
    .section .rodata
.Llasm_smashed:
    .ascii "stack smashing detected\n"
    .text

__stack_chk_guard:
    .word 0x2f8e4b71

__udivdi3:
    __lasm_divu64
    ret

__umoddi3:
    __lasm_divu64
    mv a0, a2
    mv a1, a3
    ret

__divdi3:
    __lasm_divs64
    ret

__moddi3:
    __lasm_divs64
    mv a0, a2
    mv a1, a3
    ret

__addsf3:
    fmv.w.x ft0, a0
    fmv.w.x ft1, a1
    fadd.s ft0, ft0, ft1
    fmv.x.w a0, ft0
    ret

__subsf3:
    fmv.w.x ft0, a0
    fmv.w.x ft1, a1
    fsub.s ft0, ft0, ft1
    fmv.x.w a0, ft0
    ret

__mulsf3:
    fmv.w.x ft0, a0
    fmv.w.x ft1, a1
    fmul.s ft0, ft0, ft1
    fmv.x.w a0, ft0
    ret

__divsf3:
    fmv.w.x ft0, a0
    fmv.w.x ft1, a1
    fdiv.s ft0, ft0, ft1
    fmv.x.w a0, ft0
    ret

__adddf3:
    fmvp.d.x ft0, a0, a1
    fmvp.d.x ft1, a2, a3
    fadd.d ft0, ft0, ft1
    fmv.x.w a0, ft0
    fmvh.x.d a1, ft0
    ret

__subdf3:
    fmvp.d.x ft0, a0, a1
    fmvp.d.x ft1, a2, a3
    fsub.d ft0, ft0, ft1
    fmv.x.w a0, ft0
    fmvh.x.d a1, ft0
    ret

__muldf3:
    fmvp.d.x ft0, a0, a1
    fmvp.d.x ft1, a2, a3
    fmul.d ft0, ft0, ft1
    fmv.x.w a0, ft0
    fmvh.x.d a1, ft0
    ret

__divdf3:
    fmvp.d.x ft0, a0, a1
    fmvp.d.x ft1, a2, a3
    fdiv.d ft0, ft0, ft1
    fmv.x.w a0, ft0
    fmvh.x.d a1, ft0
    ret

__eqsf2:
    fmv.w.x ft0, a0
    fmv.w.x ft1, a1
    feq.s a0, ft0, ft1
    xori a0, a0, 1
    ret

__nesf2:
    j __eqsf2

__ltsf2:
    fmv.w.x ft0, a0
    fmv.w.x ft1, a1
    flt.s t0, ft0, ft1
    feq.s t1, ft0, ft1
    slli t0, t0, 1
    li a0, 1
    sub a0, a0, t1
    sub a0, a0, t0
    ret

__lesf2:
    j __ltsf2

__gtsf2:
    fmv.w.x ft0, a0
    fmv.w.x ft1, a1
    flt.s t0, ft1, ft0
    feq.s t1, ft0, ft1
    slli t0, t0, 1
    add a0, t0, t1
    addi a0, a0, -1
    ret

__gesf2:
    j __gtsf2

__unordsf2:
    fmv.w.x ft0, a0
    fmv.w.x ft1, a1
    feq.s t0, ft0, ft0
    feq.s t1, ft1, ft1
    and a0, t0, t1
    xori a0, a0, 1
    ret

__eqdf2:
    fmvp.d.x ft0, a0, a1
    fmvp.d.x ft1, a2, a3
    feq.d a0, ft0, ft1
    xori a0, a0, 1
    ret

__nedf2:
    j __eqdf2

__ltdf2:
    fmvp.d.x ft0, a0, a1
    fmvp.d.x ft1, a2, a3
    flt.d t0, ft0, ft1
    feq.d t1, ft0, ft1
    slli t0, t0, 1
    li a0, 1
    sub a0, a0, t1
    sub a0, a0, t0
    ret

__ledf2:
    j __ltdf2

__gtdf2:
    fmvp.d.x ft0, a0, a1
    fmvp.d.x ft1, a2, a3
    flt.d t0, ft1, ft0
    feq.d t1, ft0, ft1
    slli t0, t0, 1
    add a0, t0, t1
    addi a0, a0, -1
    ret

__gedf2:
    j __gtdf2

__unorddf2:
    fmvp.d.x ft0, a0, a1
    fmvp.d.x ft1, a2, a3
    feq.d t0, ft0, ft0
    feq.d t1, ft1, ft1
    and a0, t0, t1
    xori a0, a0, 1
    ret

__fixsfsi:
    fmv.w.x ft0, a0
    fcvt.w.s a0, ft0, rtz
    ret

__fixunssfsi:
    fmv.w.x ft0, a0
    fcvt.wu.s a0, ft0, rtz
    ret

__fixdfsi:
    fmvp.d.x ft0, a0, a1
    fcvt.w.d a0, ft0, rtz
    ret

__fixunsdfsi:
    fmvp.d.x ft0, a0, a1
    fcvt.wu.d a0, ft0, rtz
    ret

__floatsisf:
    fcvt.s.w ft0, a0
    fmv.x.w a0, ft0
    ret

__floatunsisf:
    fcvt.s.wu ft0, a0
    fmv.x.w a0, ft0
    ret

__floatsidf:
    fcvt.d.w ft0, a0
    fmv.x.w a0, ft0
    fmvh.x.d a1, ft0
    ret

__floatunsidf:
    fcvt.d.wu ft0, a0
    fmv.x.w a0, ft0
    fmvh.x.d a1, ft0
    ret

__extendsfdf2:
    fmv.w.x ft0, a0
    fcvt.d.s ft0, ft0
    fmv.x.w a0, ft0
    fmvh.x.d a1, ft0
    ret

__truncdfsf2:
    fmvp.d.x ft0, a0, a1
    fcvt.s.d ft0, ft0
    fmv.x.w a0, ft0
    ret

__fixsfdi:
    __lasm_fcvt.l.s a0, fa0, rtz
    ret

__fixdfdi:
    __lasm_fcvt.l.d a0, fa0, rtz
    ret

__fixunssfdi:
    fcvt.d.s fa0, fa0
    j __fixunsdfdi

# At or past 2^63, convert x - 2^63 and set the top bit; a NaN or 2^64 and up saturate to all ones.
__fixunsdfdi:
    lui t0, 0x43e00
    fmvp.d.x ft1, zero, t0
    fle.d t1, ft1, fa0
    beqz t1, 1f
    fsub.d ft0, fa0, ft1
    __lasm_fcvt.l.d a0, ft0, rtz
    lui t0, 0x80000
    or a1, a1, t0
    ret
1:
    feq.d t1, fa0, fa0
    beqz t1, 3f
    __lasm_fcvt.l.d a0, fa0, rtz
    bgez a1, 2f
    fcvt.wu.d zero, fa0, rtz
    li a0, 0
    li a1, 0
2:
    ret
3:
    fcvt.wu.d zero, fa0, rtz
    li a0, -1
    li a1, -1
    ret

__floatdisf:
    __lasm_fcvt.s.l fa0, a0
    ret

__floatdidf:
    __lasm_fcvt.d.l fa0, a0
    ret

# Past 2^63, halve keeping the lost bit as a sticky bit, so doubling the result rounds once.
__floatundisf:
    bgez a1, __floatdisf
    andi t0, a0, 1
    srli a0, a0, 1
    slli t1, a1, 31
    or a0, a0, t1
    or a0, a0, t0
    srli a1, a1, 1
    __lasm_fcvt.s.l fa0, a0
    fadd.s fa0, fa0, fa0
    ret

__floatundidf:
    bgez a1, __floatdidf
    andi t0, a0, 1
    srli a0, a0, 1
    slli t1, a1, 31
    or a0, a0, t1
    or a0, a0, t0
    srli a1, a1, 1
    __lasm_fcvt.d.l fa0, a0
    fadd.d fa0, fa0, fa0
    ret

__fixsfdi.ilp32:
    fmv.w.x ft0, a0
    __lasm_fcvt.l.s a0, ft0, rtz
    ret

__fixdfdi.ilp32:
    fmvp.d.x ft0, a0, a1
    __lasm_fcvt.l.d a0, ft0, rtz
    ret

__fixunssfdi.ilp32:
    fmv.w.x ft0, a0
    fcvt.d.s ft0, ft0
    fmv.x.w a0, ft0
    fmvh.x.d a1, ft0
    j __fixunsdfdi

__fixunsdfdi.ilp32:
    fmvp.d.x fa0, a0, a1
    lui t0, 0x43e00
    fmvp.d.x ft1, zero, t0
    fle.d t1, ft1, fa0
    beqz t1, 1f
    fsub.d ft0, fa0, ft1
    __lasm_fcvt.l.d a0, ft0, rtz
    lui t0, 0x80000
    or a1, a1, t0
    ret
1:
    feq.d t1, fa0, fa0
    beqz t1, 3f
    __lasm_fcvt.l.d a0, fa0, rtz
    bgez a1, 2f
    fcvt.wu.d zero, fa0, rtz
    li a0, 0
    li a1, 0
2:
    ret
3:
    fcvt.wu.d zero, fa0, rtz
    li a0, -1
    li a1, -1
    ret

__floatdisf.ilp32:
    __lasm_fcvt.s.l ft0, a0
    fmv.x.w a0, ft0
    ret

__floatdidf.ilp32:
    __lasm_fcvt.d.l ft0, a0
    fmv.x.w a0, ft0
    fmvh.x.d a1, ft0
    ret

__floatundisf.ilp32:
    bgez a1, __floatdisf
    andi t0, a0, 1
    srli a0, a0, 1
    slli t1, a1, 31
    or a0, a0, t1
    or a0, a0, t0
    srli a1, a1, 1
    __lasm_fcvt.s.l ft0, a0
    fadd.s ft0, ft0, ft0
    fmv.x.w a0, ft0
    ret

__floatundidf.ilp32:
    bgez a1, __floatdidf
    andi t0, a0, 1
    srli a0, a0, 1
    slli t1, a1, 31
    or a0, a0, t1
    or a0, a0, t0
    srli a1, a1, 1
    __lasm_fcvt.d.l ft0, a0
    fadd.d ft0, ft0, ft0
    fmv.x.w a0, ft0
    fmvh.x.d a1, ft0
    ret

sqrt:
    fsqrt.d fa0, fa0
    ret

sqrtf:
    fsqrt.s fa0, fa0
    ret

fabs:
    fabs.d fa0, fa0
    ret

fabsf:
    fabs.s fa0, fa0
    ret

fmin:
    fmin.d fa0, fa0, fa1
    ret

fmax:
    fmax.d fa0, fa0, fa1
    ret

fminf:
    fmin.s fa0, fa0, fa1
    ret

fmaxf:
    fmax.s fa0, fa0, fa1
    ret

floor:
    fround.d fa0, fa0, rdn
    ret

ceil:
    fround.d fa0, fa0, rup
    ret

trunc:
    fround.d fa0, fa0, rtz
    ret

rint:
    froundnx.d fa0, fa0
    ret

lrint:
    fcvt.w.d a0, fa0
    ret

fma:
    fmadd.d fa0, fa0, fa1, fa2
    ret

fmaf:
    fmadd.s fa0, fa0, fa1, fa2
    ret

sqrt.ilp32:
    fmvp.d.x ft0, a0, a1
    fsqrt.d ft0, ft0
    fmv.x.w a0, ft0
    fmvh.x.d a1, ft0
    ret

sqrtf.ilp32:
    fmv.w.x ft0, a0
    fsqrt.s ft0, ft0
    fmv.x.w a0, ft0
    ret

fabs.ilp32:
    slli a1, a1, 1
    srli a1, a1, 1
    ret

fabsf.ilp32:
    slli a0, a0, 1
    srli a0, a0, 1
    ret

fmin.ilp32:
    fmvp.d.x ft0, a0, a1
    fmvp.d.x ft1, a2, a3
    fmin.d ft0, ft0, ft1
    fmv.x.w a0, ft0
    fmvh.x.d a1, ft0
    ret

fmax.ilp32:
    fmvp.d.x ft0, a0, a1
    fmvp.d.x ft1, a2, a3
    fmax.d ft0, ft0, ft1
    fmv.x.w a0, ft0
    fmvh.x.d a1, ft0
    ret

fminf.ilp32:
    fmv.w.x ft0, a0
    fmv.w.x ft1, a1
    fmin.s ft0, ft0, ft1
    fmv.x.w a0, ft0
    ret

fmaxf.ilp32:
    fmv.w.x ft0, a0
    fmv.w.x ft1, a1
    fmax.s ft0, ft0, ft1
    fmv.x.w a0, ft0
    ret

floor.ilp32:
    fmvp.d.x ft0, a0, a1
    fround.d ft0, ft0, rdn
    fmv.x.w a0, ft0
    fmvh.x.d a1, ft0
    ret

ceil.ilp32:
    fmvp.d.x ft0, a0, a1
    fround.d ft0, ft0, rup
    fmv.x.w a0, ft0
    fmvh.x.d a1, ft0
    ret

trunc.ilp32:
    fmvp.d.x ft0, a0, a1
    fround.d ft0, ft0, rtz
    fmv.x.w a0, ft0
    fmvh.x.d a1, ft0
    ret

rint.ilp32:
    fmvp.d.x ft0, a0, a1
    froundnx.d ft0, ft0
    fmv.x.w a0, ft0
    fmvh.x.d a1, ft0
    ret

lrint.ilp32:
    fmvp.d.x ft0, a0, a1
    fcvt.w.d a0, ft0
    ret

fma.ilp32:
    fmvp.d.x ft0, a0, a1
    fmvp.d.x ft1, a2, a3
    fmvp.d.x ft2, a4, a5
    fmadd.d ft0, ft0, ft1, ft2
    fmv.x.w a0, ft0
    fmvh.x.d a1, ft0
    ret

fmaf.ilp32:
    fmv.w.x ft0, a0
    fmv.w.x ft1, a1
    fmv.w.x ft2, a2
    fmadd.s ft0, ft0, ft1, ft2
    fmv.x.w a0, ft0
    ret

__extendsfdf2.ilp32f:
    fcvt.d.s ft0, fa0
    fmv.x.w a0, ft0
    fmvh.x.d a1, ft0
    ret

__truncdfsf2.ilp32f:
    fmvp.d.x ft0, a0, a1
    fcvt.s.d fa0, ft0
    ret

__fixsfdi.ilp32f:
    __lasm_fcvt.l.s a0, fa0, rtz
    ret

__fixunssfdi.ilp32f:
    fcvt.d.s ft0, fa0
    fmv.x.w a0, ft0
    fmvh.x.d a1, ft0
    j __fixunsdfdi

__floatdisf.ilp32f:
    __lasm_fcvt.s.l fa0, a0
    ret

__floatundisf.ilp32f:
    bgez a1, __floatdisf
    andi t0, a0, 1
    srli a0, a0, 1
    slli t1, a1, 31
    or a0, a0, t1
    or a0, a0, t0
    srli a1, a1, 1
    __lasm_fcvt.s.l fa0, a0
    fadd.s fa0, fa0, fa0
    ret

sqrtf.ilp32f:
    fsqrt.s fa0, fa0
    ret

fabsf.ilp32f:
    fabs.s fa0, fa0
    ret

fminf.ilp32f:
    fmin.s fa0, fa0, fa1
    ret

fmaxf.ilp32f:
    fmax.s fa0, fa0, fa1
    ret

fmaf.ilp32f:
    fmadd.s fa0, fa0, fa1, fa2
    ret

__tls_get_addr:
    add a0, a0, tp
    ret

__riscv_save_0:
    addi sp, sp, -16
    sw ra, 12(sp)
    jr t0

__riscv_save_1:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    jr t0

__riscv_save_2:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    sw s1, 4(sp)
    jr t0

__riscv_save_3:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    sw s1, 4(sp)
    sw s2, 0(sp)
    jr t0

__riscv_save_4:
    addi sp, sp, -32
    sw ra, 28(sp)
    sw s0, 24(sp)
    sw s1, 20(sp)
    sw s2, 16(sp)
    sw s3, 12(sp)
    jr t0

__riscv_save_5:
    addi sp, sp, -32
    sw ra, 28(sp)
    sw s0, 24(sp)
    sw s1, 20(sp)
    sw s2, 16(sp)
    sw s3, 12(sp)
    sw s4, 8(sp)
    jr t0

__riscv_save_6:
    addi sp, sp, -32
    sw ra, 28(sp)
    sw s0, 24(sp)
    sw s1, 20(sp)
    sw s2, 16(sp)
    sw s3, 12(sp)
    sw s4, 8(sp)
    sw s5, 4(sp)
    jr t0

__riscv_save_7:
    addi sp, sp, -32
    sw ra, 28(sp)
    sw s0, 24(sp)
    sw s1, 20(sp)
    sw s2, 16(sp)
    sw s3, 12(sp)
    sw s4, 8(sp)
    sw s5, 4(sp)
    sw s6, 0(sp)
    jr t0

__riscv_save_8:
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
    jr t0

__riscv_save_9:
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
    jr t0

__riscv_save_10:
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
    jr t0

__riscv_save_11:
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
    jr t0

__riscv_save_12:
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
    jr t0

__riscv_restore_0:
    lw ra, 12(sp)
    addi sp, sp, 16
    ret

__riscv_restore_1:
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    ret

__riscv_restore_2:
    lw ra, 12(sp)
    lw s0, 8(sp)
    lw s1, 4(sp)
    addi sp, sp, 16
    ret

__riscv_restore_3:
    lw ra, 12(sp)
    lw s0, 8(sp)
    lw s1, 4(sp)
    lw s2, 0(sp)
    addi sp, sp, 16
    ret

__riscv_restore_4:
    lw ra, 28(sp)
    lw s0, 24(sp)
    lw s1, 20(sp)
    lw s2, 16(sp)
    lw s3, 12(sp)
    addi sp, sp, 32
    ret

__riscv_restore_5:
    lw ra, 28(sp)
    lw s0, 24(sp)
    lw s1, 20(sp)
    lw s2, 16(sp)
    lw s3, 12(sp)
    lw s4, 8(sp)
    addi sp, sp, 32
    ret

__riscv_restore_6:
    lw ra, 28(sp)
    lw s0, 24(sp)
    lw s1, 20(sp)
    lw s2, 16(sp)
    lw s3, 12(sp)
    lw s4, 8(sp)
    lw s5, 4(sp)
    addi sp, sp, 32
    ret

__riscv_restore_7:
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

__riscv_restore_8:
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

__riscv_restore_9:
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

__riscv_restore_10:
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

__riscv_restore_11:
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

__riscv_restore_12:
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

setjmp:
    sw ra, 0(a0)
    sw s0, 4(a0)
    sw s1, 8(a0)
    sw s2, 12(a0)
    sw s3, 16(a0)
    sw s4, 20(a0)
    sw s5, 24(a0)
    sw s6, 28(a0)
    sw s7, 32(a0)
    sw s8, 36(a0)
    sw s9, 40(a0)
    sw s10, 44(a0)
    sw s11, 48(a0)
    sw sp, 52(a0)
    fsd fs0, 56(a0)
    fsd fs1, 64(a0)
    fsd fs2, 72(a0)
    fsd fs3, 80(a0)
    fsd fs4, 88(a0)
    fsd fs5, 96(a0)
    fsd fs6, 104(a0)
    fsd fs7, 112(a0)
    fsd fs8, 120(a0)
    fsd fs9, 128(a0)
    fsd fs10, 136(a0)
    fsd fs11, 144(a0)
    li a0, 0
    ret

longjmp:
    lw ra, 0(a0)
    lw s0, 4(a0)
    lw s1, 8(a0)
    lw s2, 12(a0)
    lw s3, 16(a0)
    lw s4, 20(a0)
    lw s5, 24(a0)
    lw s6, 28(a0)
    lw s7, 32(a0)
    lw s8, 36(a0)
    lw s9, 40(a0)
    lw s10, 44(a0)
    lw s11, 48(a0)
    lw sp, 52(a0)
    fld fs0, 56(a0)
    fld fs1, 64(a0)
    fld fs2, 72(a0)
    fld fs3, 80(a0)
    fld fs4, 88(a0)
    fld fs5, 96(a0)
    fld fs6, 104(a0)
    fld fs7, 112(a0)
    fld fs8, 120(a0)
    fld fs9, 128(a0)
    fld fs10, 136(a0)
    fld fs11, 144(a0)
    seqz a0, a1
    add a0, a0, a1
    ret

setjmp.ilp32:
    sw ra, 0(a0)
    sw s0, 4(a0)
    sw s1, 8(a0)
    sw s2, 12(a0)
    sw s3, 16(a0)
    sw s4, 20(a0)
    sw s5, 24(a0)
    sw s6, 28(a0)
    sw s7, 32(a0)
    sw s8, 36(a0)
    sw s9, 40(a0)
    sw s10, 44(a0)
    sw s11, 48(a0)
    sw sp, 52(a0)
    li a0, 0
    ret

longjmp.ilp32:
    lw ra, 0(a0)
    lw s0, 4(a0)
    lw s1, 8(a0)
    lw s2, 12(a0)
    lw s3, 16(a0)
    lw s4, 20(a0)
    lw s5, 24(a0)
    lw s6, 28(a0)
    lw s7, 32(a0)
    lw s8, 36(a0)
    lw s9, 40(a0)
    lw s10, 44(a0)
    lw s11, 48(a0)
    lw sp, 52(a0)
    seqz a0, a1
    add a0, a0, a1
    ret

setjmp.ilp32f:
    sw ra, 0(a0)
    sw s0, 4(a0)
    sw s1, 8(a0)
    sw s2, 12(a0)
    sw s3, 16(a0)
    sw s4, 20(a0)
    sw s5, 24(a0)
    sw s6, 28(a0)
    sw s7, 32(a0)
    sw s8, 36(a0)
    sw s9, 40(a0)
    sw s10, 44(a0)
    sw s11, 48(a0)
    sw sp, 52(a0)
    fsw fs0, 56(a0)
    fsw fs1, 64(a0)
    fsw fs2, 72(a0)
    fsw fs3, 80(a0)
    fsw fs4, 88(a0)
    fsw fs5, 96(a0)
    fsw fs6, 104(a0)
    fsw fs7, 112(a0)
    fsw fs8, 120(a0)
    fsw fs9, 128(a0)
    fsw fs10, 136(a0)
    fsw fs11, 144(a0)
    li a0, 0
    ret

longjmp.ilp32f:
    lw ra, 0(a0)
    lw s0, 4(a0)
    lw s1, 8(a0)
    lw s2, 12(a0)
    lw s3, 16(a0)
    lw s4, 20(a0)
    lw s5, 24(a0)
    lw s6, 28(a0)
    lw s7, 32(a0)
    lw s8, 36(a0)
    lw s9, 40(a0)
    lw s10, 44(a0)
    lw s11, 48(a0)
    lw sp, 52(a0)
    flw fs0, 56(a0)
    flw fs1, 64(a0)
    flw fs2, 72(a0)
    flw fs3, 80(a0)
    flw fs4, 88(a0)
    flw fs5, 96(a0)
    flw fs6, 104(a0)
    flw fs7, 112(a0)
    flw fs8, 120(a0)
    flw fs9, 128(a0)
    flw fs10, 136(a0)
    flw fs11, 144(a0)
    seqz a0, a1
    add a0, a0, a1
    ret


# glibc's macro calls this, and its buffer says whether it holds a signal mask.
_setjmp:
    sw zero, 152(a0)
    j setjmp

__sigsetjmp:
    mv t5, a0
    mv t6, ra
    call setjmp
    mv ra, t6
    sw ra, 0(t5)
    addi a0, t5, 152
    j __lasm_keep_mask

sigsetjmp:
    j __sigsetjmp

_longjmp:
    j longjmp

__longjmp_chk:
    j siglongjmp

# These keep the registers of the function that throws, for `throw.c` to look through the stack from there.
_Unwind_RaiseException_throws:
    la t0, __lasm_unwind_from
    j __lasm_enter

_Unwind_Resume_or_Rethrow_throws:
    la t0, __lasm_unwind_from
    j __lasm_enter

_Unwind_Resume_throws:
    la t0, __lasm_resume
    j __lasm_enter

__lasm_unwind_all_throws:
    la t0, __lasm_unwind_all_from
    j __lasm_enter

_Unwind_Backtrace_throws:
    la t0, __lasm_trace
    j __lasm_enter

__cxa_throw_throws:
    la t0, __lasm_throw
    j __lasm_enter

__cxa_rethrow_throws:
    la t0, __lasm_rethrow
    j __lasm_enter

_ZSt17rethrow_exceptionNSt15__exception_ptr13exception_ptrE_throws:
    la t0, __lasm_rethrow_exception
    j __lasm_enter

__lasm_enter:
    addi sp, sp, -400
    sw ra, 384(sp)
    sw ra, 4(sp)
    addi a3, sp, 400
    sw a3, 8(sp)
    sw s0, 32(sp)
    sw s1, 36(sp)
    sw s2, 72(sp)
    sw s3, 76(sp)
    sw s4, 80(sp)
    sw s5, 84(sp)
    sw s6, 88(sp)
    sw s7, 92(sp)
    sw s8, 96(sp)
    sw s9, 100(sp)
    sw s10, 104(sp)
    sw s11, 108(sp)
    fsd fs0, 192(sp)
    fsd fs1, 200(sp)
    fsd fs2, 272(sp)
    fsd fs3, 280(sp)
    fsd fs4, 288(sp)
    fsd fs5, 296(sp)
    fsd fs6, 304(sp)
    fsd fs7, 312(sp)
    fsd fs8, 320(sp)
    fsd fs9, 328(sp)
    fsd fs10, 336(sp)
    fsd fs11, 344(sp)
    mv a3, sp
    jalr t0
    lw ra, 384(sp)
    addi sp, sp, 400
    ret

__lasm_land:
    mv t1, a0
    lw ra, 4(t1)
    lw s0, 32(t1)
    lw s1, 36(t1)
    lw s2, 72(t1)
    lw s3, 76(t1)
    lw s4, 80(t1)
    lw s5, 84(t1)
    lw s6, 88(t1)
    lw s7, 92(t1)
    lw s8, 96(t1)
    lw s9, 100(t1)
    lw s10, 104(t1)
    lw s11, 108(t1)
    fld fs0, 192(t1)
    fld fs1, 200(t1)
    fld fs2, 272(t1)
    fld fs3, 280(t1)
    fld fs4, 288(t1)
    fld fs5, 296(t1)
    fld fs6, 304(t1)
    fld fs7, 312(t1)
    fld fs8, 320(t1)
    fld fs9, 328(t1)
    fld fs10, 336(t1)
    fld fs11, 344(t1)
    lw a0, 40(t1)
    lw a1, 44(t1)
    lw sp, 8(t1)
    jr ra

__lasm_enter.ilp32:
    addi sp, sp, -400
    sw ra, 384(sp)
    sw ra, 4(sp)
    addi a3, sp, 400
    sw a3, 8(sp)
    sw s0, 32(sp)
    sw s1, 36(sp)
    sw s2, 72(sp)
    sw s3, 76(sp)
    sw s4, 80(sp)
    sw s5, 84(sp)
    sw s6, 88(sp)
    sw s7, 92(sp)
    sw s8, 96(sp)
    sw s9, 100(sp)
    sw s10, 104(sp)
    sw s11, 108(sp)
    mv a3, sp
    jalr t0
    lw ra, 384(sp)
    addi sp, sp, 400
    ret

__lasm_land.ilp32:
    mv t1, a0
    lw ra, 4(t1)
    lw s0, 32(t1)
    lw s1, 36(t1)
    lw s2, 72(t1)
    lw s3, 76(t1)
    lw s4, 80(t1)
    lw s5, 84(t1)
    lw s6, 88(t1)
    lw s7, 92(t1)
    lw s8, 96(t1)
    lw s9, 100(t1)
    lw s10, 104(t1)
    lw s11, 108(t1)
    lw a0, 40(t1)
    lw a1, 44(t1)
    lw sp, 8(t1)
    jr ra
