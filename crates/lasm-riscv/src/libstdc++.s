# Written by tools/prelude/build.py from the C files beside it.

_ZNSt9exceptionD2Ev:
    ret
.p0_0:

_ZNSt9exceptionD0Ev:
    tail _ZdlPv
.p1_0:

_ZNKSt9exception4whatEv:
    lui a0, %hi(.p2_0)
    addi a0, a0, %lo(.p2_0)
    ret
.p2_1:
    .section .rodata
.p2_0:
    .asciz "std::exception"
    .balign 4

_ZNSt13bad_exceptionD0Ev:
    tail _ZdlPv
.p3_0:

_ZNKSt13bad_exception4whatEv:
    lui a0, %hi(.p4_0)
    addi a0, a0, %lo(.p4_0)
    ret
.p4_1:
    .section .rodata
.p4_0:
    .asciz "std::bad_exception"
    .balign 4

_ZNSt9bad_allocD0Ev:
    tail _ZdlPv
.p5_0:

_ZNKSt9bad_alloc4whatEv:
    lui a0, %hi(.p6_0)
    addi a0, a0, %lo(.p6_0)
    ret
.p6_1:
    .section .rodata
.p6_0:
    .asciz "std::bad_alloc"
    .balign 4

_ZNSt20bad_array_new_lengthD0Ev:
    tail _ZdlPv
.p7_0:

_ZNKSt20bad_array_new_length4whatEv:
    lui a0, %hi(.p8_0)
    addi a0, a0, %lo(.p8_0)
    ret
.p8_1:
    .section .rodata
.p8_0:
    .asciz "std::bad_array_new_length"
    .balign 4

_ZNSt8bad_castD0Ev:
    tail _ZdlPv
.p9_0:

_ZNKSt8bad_cast4whatEv:
    lui a0, %hi(.p10_0)
    addi a0, a0, %lo(.p10_0)
    ret
.p10_1:
    .section .rodata
.p10_0:
    .asciz "std::bad_cast"
    .balign 4

_ZNSt10bad_typeidD0Ev:
    tail _ZdlPv
.p11_0:

_ZNKSt10bad_typeid4whatEv:
    lui a0, %hi(.p12_0)
    addi a0, a0, %lo(.p12_0)
    ret
.p12_1:
    .section .rodata
.p12_0:
    .asciz "std::bad_typeid"
    .balign 4

_ZNSt17bad_function_callD0Ev:
    tail _ZdlPv
.p13_0:

_ZNKSt17bad_function_call4whatEv:
    lui a0, %hi(.p14_0)
    addi a0, a0, %lo(.p14_0)
    ret
.p14_1:
    .section .rodata
.p14_0:
    .asciz "bad_function_call"
    .balign 4

_ZNSt16nested_exceptionD2Ev:
    lw a1, 4(a0)
    lui a2, %hi(_ZTVSt16nested_exception+8)
    addi a2, a2, %lo(_ZTVSt16nested_exception+8)
    sw a2, 0(a0)
    beqz a1, .p15_0
    addi a0, a0, 4
    tail _ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
.p15_0:
    ret
.p15_1:

_ZNSt16nested_exceptionD0Ev:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    mv s0, a0
    lw a0, 4(a0)
    lui a1, %hi(_ZTVSt16nested_exception+8)
    addi a1, a1, %lo(_ZTVSt16nested_exception+8)
    sw a1, 0(s0)
    beqz a0, .p16_0
    addi a0, s0, 4
    call _ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
.p16_0:
    mv a0, s0
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    tail _ZdlPv
.p16_1:

_ZNSt15__exception_ptr13exception_ptrC2EPv:
    sw a1, 0(a0)
    tail _ZNSt15__exception_ptr13exception_ptr9_M_addrefEv
.p17_0:

_ZNSt15__exception_ptr13exception_ptr9_M_addrefEv:
.p18_0:
    .cfi_startproc
    .cfi_personality 155, DW.ref.__gxx_personality_v0
    .cfi_lsda 27, .p18_1
    addi sp, sp, -16
    .cfi_def_cfa_offset 16
    sw ra, 12(sp)
    .cfi_offset ra, -4
    lw a0, 0(a0)
    beqz a0, .p18_2
.p18_3:
    call __lasm_share
.p18_4:
.p18_2:
    lw ra, 12(sp)
    addi sp, sp, 16
    ret
.p18_5:
.p18_6:
    call __clang_call_terminate
.p18_7:
    .cfi_endproc
    .section .gcc_except_table
    .balign 4
.p18_1:
    .byte 255, 155
    .uleb128 .p18_8-.p18_9
.p18_9:
    .byte 3
    .uleb128 .p18_10-.p18_11
.p18_11:
    .word .p18_3-.p18_0, .p18_4-.p18_3, .p18_6-.p18_0
    .byte 1
.p18_10:
    .byte 1, 0
    .word 0
.p18_8:
    .balign 4

__clang_call_terminate:
    addi sp, sp, -16
    sw ra, 12(sp)
    call __cxa_begin_catch
    call _ZSt9terminatev
.p19_0:

_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv:
.p20_0:
    .cfi_startproc
    .cfi_personality 155, DW.ref.__gxx_personality_v0
    .cfi_lsda 27, .p20_1
    addi sp, sp, -16
    .cfi_def_cfa_offset 16
    sw ra, 12(sp)
    sw s0, 8(sp)
    .cfi_offset ra, -4
    .cfi_offset s0, -8
    mv s0, a0
    lw a0, 0(a0)
    beqz a0, .p20_2
.p20_3:
    call __lasm_unshare
.p20_4:
.p20_2:
    sw zero, 0(s0)
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    ret
.p20_5:
.p20_6:
    call __clang_call_terminate
.p20_7:
    .cfi_endproc
    .section .gcc_except_table
    .balign 4
.p20_1:
    .byte 255, 155
    .uleb128 .p20_8-.p20_9
.p20_9:
    .byte 3
    .uleb128 .p20_10-.p20_11
.p20_11:
    .word .p20_3-.p20_0, .p20_4-.p20_3, .p20_6-.p20_0
    .byte 1
.p20_10:
    .byte 1, 0
    .word 0
.p20_8:
    .balign 4

_ZNKSt15__exception_ptr13exception_ptr6_M_getEv:
    lw a0, 0(a0)
    ret
.p21_0:

_ZNKSt15__exception_ptr13exception_ptr20__cxa_exception_typeEv:
.p22_0:
    .cfi_startproc
    .cfi_personality 155, DW.ref.__gxx_personality_v0
    .cfi_lsda 27, .p22_1
    addi sp, sp, -16
    .cfi_def_cfa_offset 16
    sw ra, 12(sp)
    .cfi_offset ra, -4
    lw a0, 0(a0)
    beqz a0, .p22_2
.p22_3:
    call __lasm_type_of
.p22_4:
.p22_2:
    lw ra, 12(sp)
    addi sp, sp, 16
    ret
.p22_5:
.p22_6:
    call __clang_call_terminate
.p22_7:
    .cfi_endproc
    .section .gcc_except_table
    .balign 4
.p22_1:
    .byte 255, 155
    .uleb128 .p22_8-.p22_9
.p22_9:
    .byte 3
    .uleb128 .p22_10-.p22_11
.p22_11:
    .word .p22_3-.p22_0, .p22_4-.p22_3, .p22_6-.p22_0
    .byte 1
.p22_10:
    .byte 1, 0
    .word 0
.p22_8:
    .balign 4

_ZSt17current_exceptionv:
.p23_0:
    .cfi_startproc
    .cfi_personality 155, DW.ref.__gxx_personality_v0
    .cfi_lsda 27, .p23_1
    addi sp, sp, -16
    .cfi_def_cfa_offset 16
    sw ra, 12(sp)
    sw s0, 8(sp)
    .cfi_offset ra, -4
    .cfi_offset s0, -8
    mv s0, a0
    sw zero, 0(a0)
.p23_2:
    call __lasm_current
.p23_3:
    sw a0, 0(s0)
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    ret
.p23_4:
.p23_5:
    call __clang_call_terminate
.p23_6:
    .cfi_endproc
    .section .gcc_except_table
    .balign 4
.p23_1:
    .byte 255, 155
    .uleb128 .p23_7-.p23_8
.p23_8:
    .byte 3
    .uleb128 .p23_9-.p23_10
.p23_10:
    .word .p23_2-.p23_0, .p23_3-.p23_2, .p23_5-.p23_0
    .byte 1
.p23_9:
    .byte 1, 0
    .word 0
.p23_7:
    .balign 4

_ZNSt12__cow_stringC2EPKcj:
    .cfi_startproc
    addi sp, sp, -32
    .cfi_def_cfa_offset 32
    sw ra, 28(sp)
    sw s0, 24(sp)
    sw s1, 20(sp)
    sw s2, 16(sp)
    sw s3, 12(sp)
    .cfi_offset ra, -4
    .cfi_offset s0, -8
    .cfi_offset s1, -12
    .cfi_offset s2, -16
    .cfi_offset s3, -20
    mv s0, a2
    mv s1, a1
    mv s2, a0
    addi a0, a2, 5
    call _Znwj
    li a1, 1
    sw a1, 0(a0)
    addi s3, a0, 4
    mv a0, s3
    mv a1, s1
    mv a2, s0
    call memcpy
    add s0, s3, s0
    sb zero, 0(s0)
    sw s3, 0(s2)
    lw ra, 28(sp)
    lw s0, 24(sp)
    lw s1, 20(sp)
    lw s2, 16(sp)
    lw s3, 12(sp)
    addi sp, sp, 32
    ret
.p24_0:
    .cfi_endproc

_ZNSt12__cow_stringC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    .cfi_startproc
    addi sp, sp, -32
    .cfi_def_cfa_offset 32
    sw ra, 28(sp)
    sw s0, 24(sp)
    sw s1, 20(sp)
    sw s2, 16(sp)
    sw s3, 12(sp)
    .cfi_offset ra, -4
    .cfi_offset s0, -8
    .cfi_offset s1, -12
    .cfi_offset s2, -16
    .cfi_offset s3, -20
    lw s0, 4(a1)
    lw s1, 0(a1)
    mv s2, a0
    addi a0, s0, 5
    call _Znwj
    li a1, 1
    sw a1, 0(a0)
    addi s3, a0, 4
    mv a0, s3
    mv a1, s1
    mv a2, s0
    call memcpy
    add s0, s3, s0
    sb zero, 0(s0)
    sw s3, 0(s2)
    lw ra, 28(sp)
    lw s0, 24(sp)
    lw s1, 20(sp)
    lw s2, 16(sp)
    lw s3, 12(sp)
    addi sp, sp, 32
    ret
.p25_0:
    .cfi_endproc

_ZNSt12__cow_stringC2Ev:
    .cfi_startproc
    addi sp, sp, -16
    .cfi_def_cfa_offset 16
    sw ra, 12(sp)
    sw s0, 8(sp)
    sw s1, 4(sp)
    sw s2, 0(sp)
    .cfi_offset ra, -4
    .cfi_offset s0, -8
    .cfi_offset s1, -12
    .cfi_offset s2, -16
    mv s0, a0
    li a0, 5
    call _Znwj
    mv s1, a0
    li a0, 1
    sw a0, 0(s1)
    addi s2, s1, 4
    lui a0, %hi(.p26_0)
    addi a1, a0, %lo(.p26_0)
    mv a0, s2
    li a2, 0
    call memcpy
    sb zero, 4(s1)
    sw s2, 0(s0)
    lw ra, 12(sp)
    lw s0, 8(sp)
    lw s1, 4(sp)
    lw s2, 0(sp)
    addi sp, sp, 16
    ret
.p26_1:
    .cfi_endproc
    .section .rodata
.p26_0:
    .zero 1
    .balign 4

_ZNSt12__cow_stringC2ERKS_:
    lw a1, 0(a1)
    sw a1, 0(a0)
    lw a0, -4(a1)
    addi a0, a0, 1
    sw a0, -4(a1)
    ret
.p27_0:

_ZNSt12__cow_stringaSERKS_:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    sw s1, 4(sp)
    mv s0, a1
    lw a1, 0(a1)
    lw a2, -4(a1)
    mv s1, a0
    addi a2, a2, 1
    sw a2, -4(a1)
    lw a0, 0(a0)
    lw a1, -4(a0)
    addi a1, a1, -1
    sw a1, -4(a0)
    bnez a1, .p28_0
    addi a0, a0, -4
    call _ZdlPv
.p28_0:
    lw a0, 0(s0)
    sw a0, 0(s1)
    mv a0, s1
    lw ra, 12(sp)
    lw s0, 8(sp)
    lw s1, 4(sp)
    addi sp, sp, 16
    ret
.p28_1:

_ZNSt12__cow_stringC2EOS_:
    lw a1, 0(a1)
    sw a1, 0(a0)
    lw a0, -4(a1)
    addi a0, a0, 1
    sw a0, -4(a1)
    ret
.p29_0:

_ZNSt12__cow_stringaSEOS_:
    tail _ZNSt12__cow_stringaSERKS_
.p30_0:

_ZNSt12__cow_stringD2Ev:
    lw a0, 0(a0)
    lw a1, -4(a0)
    addi a1, a1, -1
    sw a1, -4(a0)
    beqz a1, .p31_0
    ret
.p31_0:
    addi a0, a0, -4
    tail _ZdlPv
.p31_1:

_ZNSt11logic_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    .cfi_startproc
    lui a2, %hi(_ZTVSt11logic_error+8)
    addi a3, a2, %lo(_ZTVSt11logic_error+8)
    addi a2, a0, 4
    sw a3, 0(a0)
    mv a0, a2
    tail _ZNSt12__cow_stringC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
.p32_0:
    .cfi_endproc

_ZNSt11logic_errorC2EPKc:
    .cfi_startproc
    addi sp, sp, -32
    .cfi_def_cfa_offset 32
    sw ra, 28(sp)
    sw s0, 24(sp)
    sw s1, 20(sp)
    sw s2, 16(sp)
    sw s3, 12(sp)
    .cfi_offset ra, -4
    .cfi_offset s0, -8
    .cfi_offset s1, -12
    .cfi_offset s2, -16
    .cfi_offset s3, -20
    mv s0, a1
    mv s1, a0
    lui a0, %hi(_ZTVSt11logic_error+8)
    addi a0, a0, %lo(_ZTVSt11logic_error+8)
    sw a0, 0(s1)
    mv a0, a1
    call strlen
    mv s2, a0
    addi a0, a0, 5
    call _Znwj
    li a1, 1
    sw a1, 0(a0)
    addi s3, a0, 4
    mv a0, s3
    mv a1, s0
    mv a2, s2
    call memcpy
    add s2, s3, s2
    sb zero, 0(s2)
    sw s3, 4(s1)
    lw ra, 28(sp)
    lw s0, 24(sp)
    lw s1, 20(sp)
    lw s2, 16(sp)
    lw s3, 12(sp)
    addi sp, sp, 32
    ret
.p33_0:
    .cfi_endproc

_ZNSt11logic_errorC2ERKS_:
    lui a2, %hi(_ZTVSt11logic_error+8)
    addi a2, a2, %lo(_ZTVSt11logic_error+8)
    sw a2, 0(a0)
    lw a1, 4(a1)
    sw a1, 4(a0)
    lw a0, -4(a1)
    addi a0, a0, 1
    sw a0, -4(a1)
    ret
.p34_0:

_ZNSt11logic_errorC2EOS_:
    lui a2, %hi(_ZTVSt11logic_error+8)
    addi a2, a2, %lo(_ZTVSt11logic_error+8)
    sw a2, 0(a0)
    lw a1, 4(a1)
    sw a1, 4(a0)
    lw a0, -4(a1)
    addi a0, a0, 1
    sw a0, -4(a1)
    ret
.p35_0:

_ZNSt11logic_erroraSERKS_:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    mv s0, a0
    addi a1, a1, 4
    addi a0, a0, 4
    call _ZNSt12__cow_stringaSERKS_
    mv a0, s0
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    ret
.p36_0:

_ZNSt11logic_erroraSEOS_:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    mv s0, a0
    addi a1, a1, 4
    addi a0, a0, 4
    call _ZNSt12__cow_stringaSERKS_
    mv a0, s0
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    ret
.p37_0:

_ZNSt11logic_errorD2Ev:
    lw a1, 4(a0)
    lui a2, %hi(_ZTVSt11logic_error+8)
    addi a2, a2, %lo(_ZTVSt11logic_error+8)
    sw a2, 0(a0)
    lw a0, -4(a1)
    addi a0, a0, -1
    sw a0, -4(a1)
    beqz a0, .p38_0
    ret
.p38_0:
    addi a0, a1, -4
    tail _ZdlPv
.p38_1:

_ZNSt11logic_errorD0Ev:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    mv s0, a0
    lw a0, 4(a0)
    lui a1, %hi(_ZTVSt11logic_error+8)
    addi a1, a1, %lo(_ZTVSt11logic_error+8)
    sw a1, 0(s0)
    lw a1, -4(a0)
    addi a1, a1, -1
    sw a1, -4(a0)
    bnez a1, .p39_0
    addi a0, a0, -4
    call _ZdlPv
.p39_0:
    mv a0, s0
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    tail _ZdlPv
.p39_1:

_ZNKSt11logic_error4whatEv:
    lw a0, 4(a0)
    ret
.p40_0:

_ZNSt13runtime_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    .cfi_startproc
    lui a2, %hi(_ZTVSt13runtime_error+8)
    addi a3, a2, %lo(_ZTVSt13runtime_error+8)
    addi a2, a0, 4
    sw a3, 0(a0)
    mv a0, a2
    tail _ZNSt12__cow_stringC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
.p41_0:
    .cfi_endproc

_ZNSt13runtime_errorC2EPKc:
    .cfi_startproc
    addi sp, sp, -32
    .cfi_def_cfa_offset 32
    sw ra, 28(sp)
    sw s0, 24(sp)
    sw s1, 20(sp)
    sw s2, 16(sp)
    sw s3, 12(sp)
    .cfi_offset ra, -4
    .cfi_offset s0, -8
    .cfi_offset s1, -12
    .cfi_offset s2, -16
    .cfi_offset s3, -20
    mv s0, a1
    mv s1, a0
    lui a0, %hi(_ZTVSt13runtime_error+8)
    addi a0, a0, %lo(_ZTVSt13runtime_error+8)
    sw a0, 0(s1)
    mv a0, a1
    call strlen
    mv s2, a0
    addi a0, a0, 5
    call _Znwj
    li a1, 1
    sw a1, 0(a0)
    addi s3, a0, 4
    mv a0, s3
    mv a1, s0
    mv a2, s2
    call memcpy
    add s2, s3, s2
    sb zero, 0(s2)
    sw s3, 4(s1)
    lw ra, 28(sp)
    lw s0, 24(sp)
    lw s1, 20(sp)
    lw s2, 16(sp)
    lw s3, 12(sp)
    addi sp, sp, 32
    ret
.p42_0:
    .cfi_endproc

_ZNSt13runtime_errorC2ERKS_:
    lui a2, %hi(_ZTVSt13runtime_error+8)
    addi a2, a2, %lo(_ZTVSt13runtime_error+8)
    sw a2, 0(a0)
    lw a1, 4(a1)
    sw a1, 4(a0)
    lw a0, -4(a1)
    addi a0, a0, 1
    sw a0, -4(a1)
    ret
.p43_0:

_ZNSt13runtime_errorC2EOS_:
    lui a2, %hi(_ZTVSt13runtime_error+8)
    addi a2, a2, %lo(_ZTVSt13runtime_error+8)
    sw a2, 0(a0)
    lw a1, 4(a1)
    sw a1, 4(a0)
    lw a0, -4(a1)
    addi a0, a0, 1
    sw a0, -4(a1)
    ret
.p44_0:

_ZNSt13runtime_erroraSERKS_:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    mv s0, a0
    addi a1, a1, 4
    addi a0, a0, 4
    call _ZNSt12__cow_stringaSERKS_
    mv a0, s0
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    ret
.p45_0:

_ZNSt13runtime_erroraSEOS_:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    mv s0, a0
    addi a1, a1, 4
    addi a0, a0, 4
    call _ZNSt12__cow_stringaSERKS_
    mv a0, s0
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    ret
.p46_0:

_ZNSt13runtime_errorD2Ev:
    lw a1, 4(a0)
    lui a2, %hi(_ZTVSt13runtime_error+8)
    addi a2, a2, %lo(_ZTVSt13runtime_error+8)
    sw a2, 0(a0)
    lw a0, -4(a1)
    addi a0, a0, -1
    sw a0, -4(a1)
    beqz a0, .p47_0
    ret
.p47_0:
    addi a0, a1, -4
    tail _ZdlPv
.p47_1:

_ZNSt13runtime_errorD0Ev:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    mv s0, a0
    lw a0, 4(a0)
    lui a1, %hi(_ZTVSt13runtime_error+8)
    addi a1, a1, %lo(_ZTVSt13runtime_error+8)
    sw a1, 0(s0)
    lw a1, -4(a0)
    addi a1, a1, -1
    sw a1, -4(a0)
    bnez a1, .p48_0
    addi a0, a0, -4
    call _ZdlPv
.p48_0:
    mv a0, s0
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    tail _ZdlPv
.p48_1:

_ZNKSt13runtime_error4whatEv:
    lw a0, 4(a0)
    ret
.p49_0:

_ZNSt12domain_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    .cfi_startproc
    addi sp, sp, -16
    .cfi_def_cfa_offset 16
    sw ra, 12(sp)
    sw s0, 8(sp)
    .cfi_offset ra, -4
    .cfi_offset s0, -8
    mv s0, a0
    lui a0, %hi(_ZTVSt11logic_error+8)
    addi a0, a0, %lo(_ZTVSt11logic_error+8)
    sw a0, 0(s0)
    addi a0, s0, 4
    call _ZNSt12__cow_stringC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
    lui a0, %hi(_ZTVSt12domain_error+8)
    addi a0, a0, %lo(_ZTVSt12domain_error+8)
    sw a0, 0(s0)
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    ret
.p50_0:
    .cfi_endproc

_ZNSt12domain_errorC2EPKc:
    .cfi_startproc
    addi sp, sp, -16
    .cfi_def_cfa_offset 16
    sw ra, 12(sp)
    sw s0, 8(sp)
    .cfi_offset ra, -4
    .cfi_offset s0, -8
    mv s0, a0
    call _ZNSt11logic_errorC2EPKc
    lui a0, %hi(_ZTVSt12domain_error+8)
    addi a0, a0, %lo(_ZTVSt12domain_error+8)
    sw a0, 0(s0)
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    ret
.p51_0:
    .cfi_endproc

_ZNSt12domain_errorD0Ev:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    mv s0, a0
    lw a0, 4(a0)
    lui a1, %hi(_ZTVSt11logic_error+8)
    addi a1, a1, %lo(_ZTVSt11logic_error+8)
    sw a1, 0(s0)
    lw a1, -4(a0)
    addi a1, a1, -1
    sw a1, -4(a0)
    bnez a1, .p52_0
    addi a0, a0, -4
    call _ZdlPv
.p52_0:
    mv a0, s0
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    tail _ZdlPv
.p52_1:

_ZNSt16invalid_argumentC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    .cfi_startproc
    addi sp, sp, -16
    .cfi_def_cfa_offset 16
    sw ra, 12(sp)
    sw s0, 8(sp)
    .cfi_offset ra, -4
    .cfi_offset s0, -8
    mv s0, a0
    lui a0, %hi(_ZTVSt11logic_error+8)
    addi a0, a0, %lo(_ZTVSt11logic_error+8)
    sw a0, 0(s0)
    addi a0, s0, 4
    call _ZNSt12__cow_stringC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
    lui a0, %hi(_ZTVSt16invalid_argument+8)
    addi a0, a0, %lo(_ZTVSt16invalid_argument+8)
    sw a0, 0(s0)
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    ret
.p53_0:
    .cfi_endproc

_ZNSt16invalid_argumentC2EPKc:
    .cfi_startproc
    addi sp, sp, -16
    .cfi_def_cfa_offset 16
    sw ra, 12(sp)
    sw s0, 8(sp)
    .cfi_offset ra, -4
    .cfi_offset s0, -8
    mv s0, a0
    call _ZNSt11logic_errorC2EPKc
    lui a0, %hi(_ZTVSt16invalid_argument+8)
    addi a0, a0, %lo(_ZTVSt16invalid_argument+8)
    sw a0, 0(s0)
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    ret
.p54_0:
    .cfi_endproc

_ZNSt16invalid_argumentD0Ev:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    mv s0, a0
    lw a0, 4(a0)
    lui a1, %hi(_ZTVSt11logic_error+8)
    addi a1, a1, %lo(_ZTVSt11logic_error+8)
    sw a1, 0(s0)
    lw a1, -4(a0)
    addi a1, a1, -1
    sw a1, -4(a0)
    bnez a1, .p55_0
    addi a0, a0, -4
    call _ZdlPv
.p55_0:
    mv a0, s0
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    tail _ZdlPv
.p55_1:

_ZNSt12length_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    .cfi_startproc
    addi sp, sp, -16
    .cfi_def_cfa_offset 16
    sw ra, 12(sp)
    sw s0, 8(sp)
    .cfi_offset ra, -4
    .cfi_offset s0, -8
    mv s0, a0
    lui a0, %hi(_ZTVSt11logic_error+8)
    addi a0, a0, %lo(_ZTVSt11logic_error+8)
    sw a0, 0(s0)
    addi a0, s0, 4
    call _ZNSt12__cow_stringC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
    lui a0, %hi(_ZTVSt12length_error+8)
    addi a0, a0, %lo(_ZTVSt12length_error+8)
    sw a0, 0(s0)
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    ret
.p56_0:
    .cfi_endproc

_ZNSt12length_errorC2EPKc:
    .cfi_startproc
    addi sp, sp, -16
    .cfi_def_cfa_offset 16
    sw ra, 12(sp)
    sw s0, 8(sp)
    .cfi_offset ra, -4
    .cfi_offset s0, -8
    mv s0, a0
    call _ZNSt11logic_errorC2EPKc
    lui a0, %hi(_ZTVSt12length_error+8)
    addi a0, a0, %lo(_ZTVSt12length_error+8)
    sw a0, 0(s0)
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    ret
.p57_0:
    .cfi_endproc

_ZNSt12length_errorD0Ev:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    mv s0, a0
    lw a0, 4(a0)
    lui a1, %hi(_ZTVSt11logic_error+8)
    addi a1, a1, %lo(_ZTVSt11logic_error+8)
    sw a1, 0(s0)
    lw a1, -4(a0)
    addi a1, a1, -1
    sw a1, -4(a0)
    bnez a1, .p58_0
    addi a0, a0, -4
    call _ZdlPv
.p58_0:
    mv a0, s0
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    tail _ZdlPv
.p58_1:

_ZNSt12out_of_rangeC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    .cfi_startproc
    addi sp, sp, -16
    .cfi_def_cfa_offset 16
    sw ra, 12(sp)
    sw s0, 8(sp)
    .cfi_offset ra, -4
    .cfi_offset s0, -8
    mv s0, a0
    lui a0, %hi(_ZTVSt11logic_error+8)
    addi a0, a0, %lo(_ZTVSt11logic_error+8)
    sw a0, 0(s0)
    addi a0, s0, 4
    call _ZNSt12__cow_stringC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
    lui a0, %hi(_ZTVSt12out_of_range+8)
    addi a0, a0, %lo(_ZTVSt12out_of_range+8)
    sw a0, 0(s0)
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    ret
.p59_0:
    .cfi_endproc

_ZNSt12out_of_rangeC2EPKc:
    .cfi_startproc
    addi sp, sp, -16
    .cfi_def_cfa_offset 16
    sw ra, 12(sp)
    sw s0, 8(sp)
    .cfi_offset ra, -4
    .cfi_offset s0, -8
    mv s0, a0
    call _ZNSt11logic_errorC2EPKc
    lui a0, %hi(_ZTVSt12out_of_range+8)
    addi a0, a0, %lo(_ZTVSt12out_of_range+8)
    sw a0, 0(s0)
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    ret
.p60_0:
    .cfi_endproc

_ZNSt12out_of_rangeD0Ev:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    mv s0, a0
    lw a0, 4(a0)
    lui a1, %hi(_ZTVSt11logic_error+8)
    addi a1, a1, %lo(_ZTVSt11logic_error+8)
    sw a1, 0(s0)
    lw a1, -4(a0)
    addi a1, a1, -1
    sw a1, -4(a0)
    bnez a1, .p61_0
    addi a0, a0, -4
    call _ZdlPv
.p61_0:
    mv a0, s0
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    tail _ZdlPv
.p61_1:

_ZNSt11range_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    .cfi_startproc
    addi sp, sp, -16
    .cfi_def_cfa_offset 16
    sw ra, 12(sp)
    sw s0, 8(sp)
    .cfi_offset ra, -4
    .cfi_offset s0, -8
    mv s0, a0
    lui a0, %hi(_ZTVSt13runtime_error+8)
    addi a0, a0, %lo(_ZTVSt13runtime_error+8)
    sw a0, 0(s0)
    addi a0, s0, 4
    call _ZNSt12__cow_stringC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
    lui a0, %hi(_ZTVSt11range_error+8)
    addi a0, a0, %lo(_ZTVSt11range_error+8)
    sw a0, 0(s0)
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    ret
.p62_0:
    .cfi_endproc

_ZNSt11range_errorC2EPKc:
    .cfi_startproc
    addi sp, sp, -16
    .cfi_def_cfa_offset 16
    sw ra, 12(sp)
    sw s0, 8(sp)
    .cfi_offset ra, -4
    .cfi_offset s0, -8
    mv s0, a0
    call _ZNSt13runtime_errorC2EPKc
    lui a0, %hi(_ZTVSt11range_error+8)
    addi a0, a0, %lo(_ZTVSt11range_error+8)
    sw a0, 0(s0)
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    ret
.p63_0:
    .cfi_endproc

_ZNSt11range_errorD0Ev:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    mv s0, a0
    lw a0, 4(a0)
    lui a1, %hi(_ZTVSt13runtime_error+8)
    addi a1, a1, %lo(_ZTVSt13runtime_error+8)
    sw a1, 0(s0)
    lw a1, -4(a0)
    addi a1, a1, -1
    sw a1, -4(a0)
    bnez a1, .p64_0
    addi a0, a0, -4
    call _ZdlPv
.p64_0:
    mv a0, s0
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    tail _ZdlPv
.p64_1:

_ZNSt14overflow_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    .cfi_startproc
    addi sp, sp, -16
    .cfi_def_cfa_offset 16
    sw ra, 12(sp)
    sw s0, 8(sp)
    .cfi_offset ra, -4
    .cfi_offset s0, -8
    mv s0, a0
    lui a0, %hi(_ZTVSt13runtime_error+8)
    addi a0, a0, %lo(_ZTVSt13runtime_error+8)
    sw a0, 0(s0)
    addi a0, s0, 4
    call _ZNSt12__cow_stringC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
    lui a0, %hi(_ZTVSt14overflow_error+8)
    addi a0, a0, %lo(_ZTVSt14overflow_error+8)
    sw a0, 0(s0)
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    ret
.p65_0:
    .cfi_endproc

_ZNSt14overflow_errorC2EPKc:
    .cfi_startproc
    addi sp, sp, -16
    .cfi_def_cfa_offset 16
    sw ra, 12(sp)
    sw s0, 8(sp)
    .cfi_offset ra, -4
    .cfi_offset s0, -8
    mv s0, a0
    call _ZNSt13runtime_errorC2EPKc
    lui a0, %hi(_ZTVSt14overflow_error+8)
    addi a0, a0, %lo(_ZTVSt14overflow_error+8)
    sw a0, 0(s0)
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    ret
.p66_0:
    .cfi_endproc

_ZNSt14overflow_errorD0Ev:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    mv s0, a0
    lw a0, 4(a0)
    lui a1, %hi(_ZTVSt13runtime_error+8)
    addi a1, a1, %lo(_ZTVSt13runtime_error+8)
    sw a1, 0(s0)
    lw a1, -4(a0)
    addi a1, a1, -1
    sw a1, -4(a0)
    bnez a1, .p67_0
    addi a0, a0, -4
    call _ZdlPv
.p67_0:
    mv a0, s0
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    tail _ZdlPv
.p67_1:

_ZNSt15underflow_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    .cfi_startproc
    addi sp, sp, -16
    .cfi_def_cfa_offset 16
    sw ra, 12(sp)
    sw s0, 8(sp)
    .cfi_offset ra, -4
    .cfi_offset s0, -8
    mv s0, a0
    lui a0, %hi(_ZTVSt13runtime_error+8)
    addi a0, a0, %lo(_ZTVSt13runtime_error+8)
    sw a0, 0(s0)
    addi a0, s0, 4
    call _ZNSt12__cow_stringC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
    lui a0, %hi(_ZTVSt15underflow_error+8)
    addi a0, a0, %lo(_ZTVSt15underflow_error+8)
    sw a0, 0(s0)
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    ret
.p68_0:
    .cfi_endproc

_ZNSt15underflow_errorC2EPKc:
    .cfi_startproc
    addi sp, sp, -16
    .cfi_def_cfa_offset 16
    sw ra, 12(sp)
    sw s0, 8(sp)
    .cfi_offset ra, -4
    .cfi_offset s0, -8
    mv s0, a0
    call _ZNSt13runtime_errorC2EPKc
    lui a0, %hi(_ZTVSt15underflow_error+8)
    addi a0, a0, %lo(_ZTVSt15underflow_error+8)
    sw a0, 0(s0)
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    ret
.p69_0:
    .cfi_endproc

_ZNSt15underflow_errorD0Ev:
    addi sp, sp, -16
    sw ra, 12(sp)
    sw s0, 8(sp)
    mv s0, a0
    lw a0, 4(a0)
    lui a1, %hi(_ZTVSt13runtime_error+8)
    addi a1, a1, %lo(_ZTVSt13runtime_error+8)
    sw a1, 0(s0)
    lw a1, -4(a0)
    addi a1, a1, -1
    sw a1, -4(a0)
    bnez a1, .p70_0
    addi a0, a0, -4
    call _ZdlPv
.p70_0:
    mv a0, s0
    lw ra, 12(sp)
    lw s0, 8(sp)
    addi sp, sp, 16
    tail _ZdlPv
.p70_1:

__cxa_bad_cast_throws:
    .cfi_startproc
    addi sp, sp, -16
    .cfi_def_cfa_offset 16
    sw ra, 12(sp)
    .cfi_offset ra, -4
    li a0, 4
    call __cxa_allocate_exception
    lui a1, %hi(_ZTVSt8bad_cast+8)
    addi a1, a1, %lo(_ZTVSt8bad_cast+8)
    sw a1, 0(a0)
    lui a1, %hi(_ZTISt8bad_cast)
    addi a1, a1, %lo(_ZTISt8bad_cast)
    lui a2, %hi(_ZNSt9exceptionD2Ev)
    addi a2, a2, %lo(_ZNSt9exceptionD2Ev)
    call __cxa_throw
.p71_0:
    .cfi_endproc

__cxa_bad_typeid_throws:
    .cfi_startproc
    addi sp, sp, -16
    .cfi_def_cfa_offset 16
    sw ra, 12(sp)
    .cfi_offset ra, -4
    li a0, 4
    call __cxa_allocate_exception
    lui a1, %hi(_ZTVSt10bad_typeid+8)
    addi a1, a1, %lo(_ZTVSt10bad_typeid+8)
    sw a1, 0(a0)
    lui a1, %hi(_ZTISt10bad_typeid)
    addi a1, a1, %lo(_ZTISt10bad_typeid)
    lui a2, %hi(_ZNSt9exceptionD2Ev)
    addi a2, a2, %lo(_ZNSt9exceptionD2Ev)
    call __cxa_throw
.p72_0:
    .cfi_endproc

__cxa_throw_bad_array_new_length_throws:
    .cfi_startproc
    addi sp, sp, -16
    .cfi_def_cfa_offset 16
    sw ra, 12(sp)
    .cfi_offset ra, -4
    li a0, 4
    call __cxa_allocate_exception
    lui a1, %hi(_ZTVSt20bad_array_new_length+8)
    addi a1, a1, %lo(_ZTVSt20bad_array_new_length+8)
    sw a1, 0(a0)
    lui a1, %hi(_ZTISt20bad_array_new_length)
    addi a1, a1, %lo(_ZTISt20bad_array_new_length)
    lui a2, %hi(_ZNSt9exceptionD2Ev)
    addi a2, a2, %lo(_ZNSt9exceptionD2Ev)
    call __cxa_throw
.p73_0:
    .cfi_endproc

_ZSt17__throw_bad_allocv_throws:
    .cfi_startproc
    addi sp, sp, -16
    .cfi_def_cfa_offset 16
    sw ra, 12(sp)
    .cfi_offset ra, -4
    li a0, 4
    call __cxa_allocate_exception
    lui a1, %hi(_ZTVSt9bad_alloc+8)
    addi a1, a1, %lo(_ZTVSt9bad_alloc+8)
    sw a1, 0(a0)
    lui a1, %hi(_ZTISt9bad_alloc)
    addi a1, a1, %lo(_ZTISt9bad_alloc)
    lui a2, %hi(_ZNSt9exceptionD2Ev)
    addi a2, a2, %lo(_ZNSt9exceptionD2Ev)
    call __cxa_throw
.p74_0:
    .cfi_endproc

_ZSt16__throw_bad_castv_throws:
    .cfi_startproc
    addi sp, sp, -16
    .cfi_def_cfa_offset 16
    sw ra, 12(sp)
    .cfi_offset ra, -4
    li a0, 4
    call __cxa_allocate_exception
    lui a1, %hi(_ZTVSt8bad_cast+8)
    addi a1, a1, %lo(_ZTVSt8bad_cast+8)
    sw a1, 0(a0)
    lui a1, %hi(_ZTISt8bad_cast)
    addi a1, a1, %lo(_ZTISt8bad_cast)
    lui a2, %hi(_ZNSt9exceptionD2Ev)
    addi a2, a2, %lo(_ZNSt9exceptionD2Ev)
    call __cxa_throw
.p75_0:
    .cfi_endproc

_ZSt18__throw_bad_typeidv_throws:
    .cfi_startproc
    addi sp, sp, -16
    .cfi_def_cfa_offset 16
    sw ra, 12(sp)
    .cfi_offset ra, -4
    li a0, 4
    call __cxa_allocate_exception
    lui a1, %hi(_ZTVSt10bad_typeid+8)
    addi a1, a1, %lo(_ZTVSt10bad_typeid+8)
    sw a1, 0(a0)
    lui a1, %hi(_ZTISt10bad_typeid)
    addi a1, a1, %lo(_ZTISt10bad_typeid)
    lui a2, %hi(_ZNSt9exceptionD2Ev)
    addi a2, a2, %lo(_ZNSt9exceptionD2Ev)
    call __cxa_throw
.p76_0:
    .cfi_endproc

_ZSt21__throw_bad_exceptionv_throws:
    .cfi_startproc
    addi sp, sp, -16
    .cfi_def_cfa_offset 16
    sw ra, 12(sp)
    .cfi_offset ra, -4
    li a0, 4
    call __cxa_allocate_exception
    lui a1, %hi(_ZTVSt13bad_exception+8)
    addi a1, a1, %lo(_ZTVSt13bad_exception+8)
    sw a1, 0(a0)
    lui a1, %hi(_ZTISt13bad_exception)
    addi a1, a1, %lo(_ZTISt13bad_exception)
    lui a2, %hi(_ZNSt9exceptionD2Ev)
    addi a2, a2, %lo(_ZNSt9exceptionD2Ev)
    call __cxa_throw
.p77_0:
    .cfi_endproc

_ZSt28__throw_bad_array_new_lengthv_throws:
    .cfi_startproc
    addi sp, sp, -16
    .cfi_def_cfa_offset 16
    sw ra, 12(sp)
    .cfi_offset ra, -4
    li a0, 4
    call __cxa_allocate_exception
    lui a1, %hi(_ZTVSt20bad_array_new_length+8)
    addi a1, a1, %lo(_ZTVSt20bad_array_new_length+8)
    sw a1, 0(a0)
    lui a1, %hi(_ZTISt20bad_array_new_length)
    addi a1, a1, %lo(_ZTISt20bad_array_new_length)
    lui a2, %hi(_ZNSt9exceptionD2Ev)
    addi a2, a2, %lo(_ZNSt9exceptionD2Ev)
    call __cxa_throw
.p78_0:
    .cfi_endproc

_ZSt25__throw_bad_function_callv_throws:
    .cfi_startproc
    addi sp, sp, -16
    .cfi_def_cfa_offset 16
    sw ra, 12(sp)
    .cfi_offset ra, -4
    li a0, 4
    call __cxa_allocate_exception
    lui a1, %hi(_ZTVSt17bad_function_call+8)
    addi a1, a1, %lo(_ZTVSt17bad_function_call+8)
    sw a1, 0(a0)
    lui a1, %hi(_ZTISt17bad_function_call)
    addi a1, a1, %lo(_ZTISt17bad_function_call)
    lui a2, %hi(_ZNSt9exceptionD2Ev)
    addi a2, a2, %lo(_ZNSt9exceptionD2Ev)
    call __cxa_throw
.p79_0:
    .cfi_endproc

_ZSt20__throw_length_errorPKc_throws:
.p80_0:
    .cfi_startproc
    .cfi_personality 155, DW.ref.__gxx_personality_v0
    .cfi_lsda 27, .p80_1
    addi sp, sp, -16
    .cfi_def_cfa_offset 16
    sw ra, 12(sp)
    sw s0, 8(sp)
    sw s1, 4(sp)
    .cfi_offset ra, -4
    .cfi_offset s0, -8
    .cfi_offset s1, -12
    mv s1, a0
    li a0, 8
    call __cxa_allocate_exception
    mv s0, a0
.p80_2:
    mv a1, s1
    call _ZNSt12length_errorC2EPKc
.p80_3:
    lui a0, %hi(_ZTISt12length_error)
    addi a1, a0, %lo(_ZTISt12length_error)
    lui a0, %hi(_ZNSt11logic_errorD2Ev)
    addi a2, a0, %lo(_ZNSt11logic_errorD2Ev)
    mv a0, s0
    call __cxa_throw
.p80_4:
.p80_5:
    mv s1, a0
    mv a0, s0
    call __cxa_free_exception
    mv a0, s1
    call _Unwind_Resume
.p80_6:
    .cfi_endproc
    .section .gcc_except_table
    .balign 4
.p80_1:
    .byte 255, 255, 3
    .uleb128 .p80_7-.p80_8
.p80_8:
    .word .p80_0-.p80_0, .p80_2-.p80_0, 0
    .byte 0
    .word .p80_2-.p80_0, .p80_3-.p80_2, .p80_5-.p80_0
    .byte 0
    .word .p80_3-.p80_0, .p80_6-.p80_3, 0
    .byte 0
.p80_7:
    .balign 4

_ZSt19__throw_logic_errorPKc_throws:
.p81_0:
    .cfi_startproc
    .cfi_personality 155, DW.ref.__gxx_personality_v0
    .cfi_lsda 27, .p81_1
    addi sp, sp, -16
    .cfi_def_cfa_offset 16
    sw ra, 12(sp)
    sw s0, 8(sp)
    sw s1, 4(sp)
    .cfi_offset ra, -4
    .cfi_offset s0, -8
    .cfi_offset s1, -12
    mv s1, a0
    li a0, 8
    call __cxa_allocate_exception
    mv s0, a0
.p81_2:
    mv a1, s1
    call _ZNSt11logic_errorC2EPKc
.p81_3:
    lui a0, %hi(_ZTISt11logic_error)
    addi a1, a0, %lo(_ZTISt11logic_error)
    lui a0, %hi(_ZNSt11logic_errorD2Ev)
    addi a2, a0, %lo(_ZNSt11logic_errorD2Ev)
    mv a0, s0
    call __cxa_throw
.p81_4:
.p81_5:
    mv s1, a0
    mv a0, s0
    call __cxa_free_exception
    mv a0, s1
    call _Unwind_Resume
.p81_6:
    .cfi_endproc
    .section .gcc_except_table
    .balign 4
.p81_1:
    .byte 255, 255, 3
    .uleb128 .p81_7-.p81_8
.p81_8:
    .word .p81_0-.p81_0, .p81_2-.p81_0, 0
    .byte 0
    .word .p81_2-.p81_0, .p81_3-.p81_2, .p81_5-.p81_0
    .byte 0
    .word .p81_3-.p81_0, .p81_6-.p81_3, 0
    .byte 0
.p81_7:
    .balign 4

_ZSt20__throw_out_of_rangePKc_throws:
.p82_0:
    .cfi_startproc
    .cfi_personality 155, DW.ref.__gxx_personality_v0
    .cfi_lsda 27, .p82_1
    addi sp, sp, -16
    .cfi_def_cfa_offset 16
    sw ra, 12(sp)
    sw s0, 8(sp)
    sw s1, 4(sp)
    .cfi_offset ra, -4
    .cfi_offset s0, -8
    .cfi_offset s1, -12
    mv s1, a0
    li a0, 8
    call __cxa_allocate_exception
    mv s0, a0
.p82_2:
    mv a1, s1
    call _ZNSt12out_of_rangeC2EPKc
.p82_3:
    lui a0, %hi(_ZTISt12out_of_range)
    addi a1, a0, %lo(_ZTISt12out_of_range)
    lui a0, %hi(_ZNSt11logic_errorD2Ev)
    addi a2, a0, %lo(_ZNSt11logic_errorD2Ev)
    mv a0, s0
    call __cxa_throw
.p82_4:
.p82_5:
    mv s1, a0
    mv a0, s0
    call __cxa_free_exception
    mv a0, s1
    call _Unwind_Resume
.p82_6:
    .cfi_endproc
    .section .gcc_except_table
    .balign 4
.p82_1:
    .byte 255, 255, 3
    .uleb128 .p82_7-.p82_8
.p82_8:
    .word .p82_0-.p82_0, .p82_2-.p82_0, 0
    .byte 0
    .word .p82_2-.p82_0, .p82_3-.p82_2, .p82_5-.p82_0
    .byte 0
    .word .p82_3-.p82_0, .p82_6-.p82_3, 0
    .byte 0
.p82_7:
    .balign 4

_ZSt20__throw_domain_errorPKc_throws:
.p83_0:
    .cfi_startproc
    .cfi_personality 155, DW.ref.__gxx_personality_v0
    .cfi_lsda 27, .p83_1
    addi sp, sp, -16
    .cfi_def_cfa_offset 16
    sw ra, 12(sp)
    sw s0, 8(sp)
    sw s1, 4(sp)
    .cfi_offset ra, -4
    .cfi_offset s0, -8
    .cfi_offset s1, -12
    mv s1, a0
    li a0, 8
    call __cxa_allocate_exception
    mv s0, a0
.p83_2:
    mv a1, s1
    call _ZNSt12domain_errorC2EPKc
.p83_3:
    lui a0, %hi(_ZTISt12domain_error)
    addi a1, a0, %lo(_ZTISt12domain_error)
    lui a0, %hi(_ZNSt11logic_errorD2Ev)
    addi a2, a0, %lo(_ZNSt11logic_errorD2Ev)
    mv a0, s0
    call __cxa_throw
.p83_4:
.p83_5:
    mv s1, a0
    mv a0, s0
    call __cxa_free_exception
    mv a0, s1
    call _Unwind_Resume
.p83_6:
    .cfi_endproc
    .section .gcc_except_table
    .balign 4
.p83_1:
    .byte 255, 255, 3
    .uleb128 .p83_7-.p83_8
.p83_8:
    .word .p83_0-.p83_0, .p83_2-.p83_0, 0
    .byte 0
    .word .p83_2-.p83_0, .p83_3-.p83_2, .p83_5-.p83_0
    .byte 0
    .word .p83_3-.p83_0, .p83_6-.p83_3, 0
    .byte 0
.p83_7:
    .balign 4

_ZSt24__throw_invalid_argumentPKc_throws:
.p84_0:
    .cfi_startproc
    .cfi_personality 155, DW.ref.__gxx_personality_v0
    .cfi_lsda 27, .p84_1
    addi sp, sp, -16
    .cfi_def_cfa_offset 16
    sw ra, 12(sp)
    sw s0, 8(sp)
    sw s1, 4(sp)
    .cfi_offset ra, -4
    .cfi_offset s0, -8
    .cfi_offset s1, -12
    mv s1, a0
    li a0, 8
    call __cxa_allocate_exception
    mv s0, a0
.p84_2:
    mv a1, s1
    call _ZNSt16invalid_argumentC2EPKc
.p84_3:
    lui a0, %hi(_ZTISt16invalid_argument)
    addi a1, a0, %lo(_ZTISt16invalid_argument)
    lui a0, %hi(_ZNSt11logic_errorD2Ev)
    addi a2, a0, %lo(_ZNSt11logic_errorD2Ev)
    mv a0, s0
    call __cxa_throw
.p84_4:
.p84_5:
    mv s1, a0
    mv a0, s0
    call __cxa_free_exception
    mv a0, s1
    call _Unwind_Resume
.p84_6:
    .cfi_endproc
    .section .gcc_except_table
    .balign 4
.p84_1:
    .byte 255, 255, 3
    .uleb128 .p84_7-.p84_8
.p84_8:
    .word .p84_0-.p84_0, .p84_2-.p84_0, 0
    .byte 0
    .word .p84_2-.p84_0, .p84_3-.p84_2, .p84_5-.p84_0
    .byte 0
    .word .p84_3-.p84_0, .p84_6-.p84_3, 0
    .byte 0
.p84_7:
    .balign 4

_ZSt21__throw_runtime_errorPKc_throws:
.p85_0:
    .cfi_startproc
    .cfi_personality 155, DW.ref.__gxx_personality_v0
    .cfi_lsda 27, .p85_1
    addi sp, sp, -16
    .cfi_def_cfa_offset 16
    sw ra, 12(sp)
    sw s0, 8(sp)
    sw s1, 4(sp)
    .cfi_offset ra, -4
    .cfi_offset s0, -8
    .cfi_offset s1, -12
    mv s1, a0
    li a0, 8
    call __cxa_allocate_exception
    mv s0, a0
.p85_2:
    mv a1, s1
    call _ZNSt13runtime_errorC2EPKc
.p85_3:
    lui a0, %hi(_ZTISt13runtime_error)
    addi a1, a0, %lo(_ZTISt13runtime_error)
    lui a0, %hi(_ZNSt13runtime_errorD2Ev)
    addi a2, a0, %lo(_ZNSt13runtime_errorD2Ev)
    mv a0, s0
    call __cxa_throw
.p85_4:
.p85_5:
    mv s1, a0
    mv a0, s0
    call __cxa_free_exception
    mv a0, s1
    call _Unwind_Resume
.p85_6:
    .cfi_endproc
    .section .gcc_except_table
    .balign 4
.p85_1:
    .byte 255, 255, 3
    .uleb128 .p85_7-.p85_8
.p85_8:
    .word .p85_0-.p85_0, .p85_2-.p85_0, 0
    .byte 0
    .word .p85_2-.p85_0, .p85_3-.p85_2, .p85_5-.p85_0
    .byte 0
    .word .p85_3-.p85_0, .p85_6-.p85_3, 0
    .byte 0
.p85_7:
    .balign 4

_ZSt19__throw_range_errorPKc_throws:
.p86_0:
    .cfi_startproc
    .cfi_personality 155, DW.ref.__gxx_personality_v0
    .cfi_lsda 27, .p86_1
    addi sp, sp, -16
    .cfi_def_cfa_offset 16
    sw ra, 12(sp)
    sw s0, 8(sp)
    sw s1, 4(sp)
    .cfi_offset ra, -4
    .cfi_offset s0, -8
    .cfi_offset s1, -12
    mv s1, a0
    li a0, 8
    call __cxa_allocate_exception
    mv s0, a0
.p86_2:
    mv a1, s1
    call _ZNSt11range_errorC2EPKc
.p86_3:
    lui a0, %hi(_ZTISt11range_error)
    addi a1, a0, %lo(_ZTISt11range_error)
    lui a0, %hi(_ZNSt13runtime_errorD2Ev)
    addi a2, a0, %lo(_ZNSt13runtime_errorD2Ev)
    mv a0, s0
    call __cxa_throw
.p86_4:
.p86_5:
    mv s1, a0
    mv a0, s0
    call __cxa_free_exception
    mv a0, s1
    call _Unwind_Resume
.p86_6:
    .cfi_endproc
    .section .gcc_except_table
    .balign 4
.p86_1:
    .byte 255, 255, 3
    .uleb128 .p86_7-.p86_8
.p86_8:
    .word .p86_0-.p86_0, .p86_2-.p86_0, 0
    .byte 0
    .word .p86_2-.p86_0, .p86_3-.p86_2, .p86_5-.p86_0
    .byte 0
    .word .p86_3-.p86_0, .p86_6-.p86_3, 0
    .byte 0
.p86_7:
    .balign 4

_ZSt22__throw_overflow_errorPKc_throws:
.p87_0:
    .cfi_startproc
    .cfi_personality 155, DW.ref.__gxx_personality_v0
    .cfi_lsda 27, .p87_1
    addi sp, sp, -16
    .cfi_def_cfa_offset 16
    sw ra, 12(sp)
    sw s0, 8(sp)
    sw s1, 4(sp)
    .cfi_offset ra, -4
    .cfi_offset s0, -8
    .cfi_offset s1, -12
    mv s1, a0
    li a0, 8
    call __cxa_allocate_exception
    mv s0, a0
.p87_2:
    mv a1, s1
    call _ZNSt14overflow_errorC2EPKc
.p87_3:
    lui a0, %hi(_ZTISt14overflow_error)
    addi a1, a0, %lo(_ZTISt14overflow_error)
    lui a0, %hi(_ZNSt13runtime_errorD2Ev)
    addi a2, a0, %lo(_ZNSt13runtime_errorD2Ev)
    mv a0, s0
    call __cxa_throw
.p87_4:
.p87_5:
    mv s1, a0
    mv a0, s0
    call __cxa_free_exception
    mv a0, s1
    call _Unwind_Resume
.p87_6:
    .cfi_endproc
    .section .gcc_except_table
    .balign 4
.p87_1:
    .byte 255, 255, 3
    .uleb128 .p87_7-.p87_8
.p87_8:
    .word .p87_0-.p87_0, .p87_2-.p87_0, 0
    .byte 0
    .word .p87_2-.p87_0, .p87_3-.p87_2, .p87_5-.p87_0
    .byte 0
    .word .p87_3-.p87_0, .p87_6-.p87_3, 0
    .byte 0
.p87_7:
    .balign 4

_ZSt23__throw_underflow_errorPKc_throws:
.p88_0:
    .cfi_startproc
    .cfi_personality 155, DW.ref.__gxx_personality_v0
    .cfi_lsda 27, .p88_1
    addi sp, sp, -16
    .cfi_def_cfa_offset 16
    sw ra, 12(sp)
    sw s0, 8(sp)
    sw s1, 4(sp)
    .cfi_offset ra, -4
    .cfi_offset s0, -8
    .cfi_offset s1, -12
    mv s1, a0
    li a0, 8
    call __cxa_allocate_exception
    mv s0, a0
.p88_2:
    mv a1, s1
    call _ZNSt15underflow_errorC2EPKc
.p88_3:
    lui a0, %hi(_ZTISt15underflow_error)
    addi a1, a0, %lo(_ZTISt15underflow_error)
    lui a0, %hi(_ZNSt13runtime_errorD2Ev)
    addi a2, a0, %lo(_ZNSt13runtime_errorD2Ev)
    mv a0, s0
    call __cxa_throw
.p88_4:
.p88_5:
    mv s1, a0
    mv a0, s0
    call __cxa_free_exception
    mv a0, s1
    call _Unwind_Resume
.p88_6:
    .cfi_endproc
    .section .gcc_except_table
    .balign 4
.p88_1:
    .byte 255, 255, 3
    .uleb128 .p88_7-.p88_8
.p88_8:
    .word .p88_0-.p88_0, .p88_2-.p88_0, 0
    .byte 0
    .word .p88_2-.p88_0, .p88_3-.p88_2, .p88_5-.p88_0
    .byte 0
    .word .p88_3-.p88_0, .p88_6-.p88_3, 0
    .byte 0
.p88_7:
    .balign 4

_ZSt24__throw_out_of_range_fmtPKcz_throws:
.p89_0:
    .cfi_startproc
    .cfi_personality 155, DW.ref.__gxx_personality_v0
    .cfi_lsda 27, .p89_1
    addi sp, sp, -560
    .cfi_def_cfa_offset 560
    sw ra, 524(sp)
    sw s0, 520(sp)
    sw s1, 516(sp)
    .cfi_offset ra, -36
    .cfi_offset s0, -40
    .cfi_offset s1, -44
    mv t0, a0
    sw a7, 556(sp)
    sw a6, 552(sp)
    sw a5, 548(sp)
    sw a4, 544(sp)
    sw a3, 540(sp)
    sw a2, 536(sp)
    sw a1, 532(sp)
    addi a0, sp, 532
    sw a0, 0(sp)
    addi a0, sp, 4
    li a1, 512
    addi a3, sp, 532
    mv a2, t0
    call vsnprintf
    li a0, 8
    call __cxa_allocate_exception
    mv s0, a0
.p89_2:
    addi a1, sp, 4
    call _ZNSt12out_of_rangeC2EPKc
.p89_3:
    lui a0, %hi(_ZTISt12out_of_range)
    addi a1, a0, %lo(_ZTISt12out_of_range)
    lui a0, %hi(_ZNSt11logic_errorD2Ev)
    addi a2, a0, %lo(_ZNSt11logic_errorD2Ev)
    mv a0, s0
    call __cxa_throw
.p89_4:
.p89_5:
    mv s1, a0
    mv a0, s0
    call __cxa_free_exception
    mv a0, s1
    call _Unwind_Resume
.p89_6:
    .cfi_endproc
    .section .gcc_except_table
    .balign 4
.p89_1:
    .byte 255, 255, 3
    .uleb128 .p89_7-.p89_8
.p89_8:
    .word .p89_0-.p89_0, .p89_2-.p89_0, 0
    .byte 0
    .word .p89_2-.p89_0, .p89_3-.p89_2, .p89_5-.p89_0
    .byte 0
    .word .p89_3-.p89_0, .p89_6-.p89_3, 0
    .byte 0
.p89_7:
    .balign 4

__lasm_new_throws:
.p90_0:
    .cfi_startproc
    .cfi_personality 155, DW.ref.__gxx_personality_v0
    .cfi_lsda 27, .p90_1
    addi sp, sp, -32
    .cfi_def_cfa_offset 32
    sw ra, 28(sp)
    sw s0, 24(sp)
    sw s1, 20(sp)
    sw s2, 16(sp)
    sw s3, 12(sp)
    sw s4, 8(sp)
    sw s5, 4(sp)
    .cfi_offset ra, -4
    .cfi_offset s0, -8
    .cfi_offset s1, -12
    .cfi_offset s2, -16
    .cfi_offset s3, -20
    .cfi_offset s4, -24
    .cfi_offset s5, -28
    mv s0, a2
    mv s1, a1
    seqz s3, a0
    add s3, s3, a0
    li s4, 17
    lui s5, %hi(__lasm_no_memory)
.p90_2:
    bltu s1, s4, .p90_3
    mv a0, s1
    mv a1, s3
    call aligned_alloc
    j .p90_4
.p90_3:
    mv a0, s3
    call malloc
.p90_4:
    mv s2, a0
    bnez a0, .p90_5
    lw a0, %lo(__lasm_no_memory)(s5)
    beqz a0, .p90_6
    beqz s0, .p90_7
.p90_8:
    jalr a0
.p90_9:
    j .p90_2
.p90_7:
    jalr a0
    j .p90_2
.p90_6:
    beqz s0, .p90_10
.p90_5:
    mv a0, s2
    lw ra, 28(sp)
    lw s0, 24(sp)
    lw s1, 20(sp)
    lw s2, 16(sp)
    lw s3, 12(sp)
    lw s4, 8(sp)
    lw s5, 4(sp)
    addi sp, sp, 32
    ret
.p90_10:
    call _ZSt17__throw_bad_allocv
.p90_11:
.p90_12:
    li a2, 1
    bne a1, a2, .p90_13
    call __cxa_begin_catch
    call __cxa_end_catch
    j .p90_5
.p90_13:
    call _Unwind_Resume
.p90_14:
    .cfi_endproc
    .section .rodata
    .balign 4
.p90_15:
    .word _ZTISt9bad_alloc
    .section .gcc_except_table
    .balign 4
.p90_1:
    .byte 255, 155
    .uleb128 .p90_16-.p90_17
.p90_17:
    .byte 3
    .uleb128 .p90_18-.p90_19
.p90_19:
    .word .p90_8-.p90_0, .p90_9-.p90_8, .p90_12-.p90_0
    .byte 3
    .word .p90_9-.p90_0, .p90_14-.p90_9, 0
    .byte 0
.p90_18:
    .byte 0, 0, 1, 125
.p90_20:
    .word .p90_15-.p90_20
.p90_16:
    .balign 4

_ZNSt9exceptionD1Ev:
    j _ZNSt9exceptionD2Ev

_ZNSt13bad_exceptionD2Ev:
    j _ZNSt9exceptionD2Ev

_ZNSt13bad_exceptionD1Ev:
    j _ZNSt9exceptionD2Ev

_ZNSt9bad_allocD2Ev:
    j _ZNSt9exceptionD2Ev

_ZNSt9bad_allocD1Ev:
    j _ZNSt9exceptionD2Ev

_ZNSt20bad_array_new_lengthD2Ev:
    j _ZNSt9exceptionD2Ev

_ZNSt20bad_array_new_lengthD1Ev:
    j _ZNSt9exceptionD2Ev

_ZNSt8bad_castD2Ev:
    j _ZNSt9exceptionD2Ev

_ZNSt8bad_castD1Ev:
    j _ZNSt9exceptionD2Ev

_ZNSt10bad_typeidD2Ev:
    j _ZNSt9exceptionD2Ev

_ZNSt10bad_typeidD1Ev:
    j _ZNSt9exceptionD2Ev

_ZNSt17bad_function_callD2Ev:
    j _ZNSt9exceptionD2Ev

_ZNSt17bad_function_callD1Ev:
    j _ZNSt9exceptionD2Ev

_ZNSt16nested_exceptionD1Ev:
    j _ZNSt16nested_exceptionD2Ev

_ZNSt15__exception_ptr13exception_ptrC1EPv:
    j _ZNSt15__exception_ptr13exception_ptrC2EPv

_ZNSt12__cow_stringC1EPKcj:
    j _ZNSt12__cow_stringC2EPKcj

_ZNSt12__cow_stringC1ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    j _ZNSt12__cow_stringC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE

_ZNSt12__cow_stringC1Ev:
    j _ZNSt12__cow_stringC2Ev

_ZNSt12__cow_stringC1ERKS_:
    j _ZNSt12__cow_stringC2ERKS_

_ZNSt12__cow_stringC1EOS_:
    j _ZNSt12__cow_stringC2EOS_

_ZNSt12__cow_stringD1Ev:
    j _ZNSt12__cow_stringD2Ev

_ZNSt11logic_errorC1ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    j _ZNSt11logic_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE

_ZNSt11logic_errorC1EPKc:
    j _ZNSt11logic_errorC2EPKc

_ZNSt11logic_errorC1ERKS_:
    j _ZNSt11logic_errorC2ERKS_

_ZNSt11logic_errorC1EOS_:
    j _ZNSt11logic_errorC2EOS_

_ZNSt11logic_errorD1Ev:
    j _ZNSt11logic_errorD2Ev

_ZNSt13runtime_errorC1ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    j _ZNSt13runtime_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE

_ZNSt13runtime_errorC1EPKc:
    j _ZNSt13runtime_errorC2EPKc

_ZNSt13runtime_errorC1ERKS_:
    j _ZNSt13runtime_errorC2ERKS_

_ZNSt13runtime_errorC1EOS_:
    j _ZNSt13runtime_errorC2EOS_

_ZNSt13runtime_errorD1Ev:
    j _ZNSt13runtime_errorD2Ev

_ZNSt12domain_errorC1ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    j _ZNSt12domain_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE

_ZNSt12domain_errorC1EPKc:
    j _ZNSt12domain_errorC2EPKc

_ZNSt12domain_errorD2Ev:
    j _ZNSt11logic_errorD2Ev

_ZNSt12domain_errorD1Ev:
    j _ZNSt11logic_errorD2Ev

_ZNSt16invalid_argumentC1ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    j _ZNSt16invalid_argumentC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE

_ZNSt16invalid_argumentC1EPKc:
    j _ZNSt16invalid_argumentC2EPKc

_ZNSt16invalid_argumentD2Ev:
    j _ZNSt11logic_errorD2Ev

_ZNSt16invalid_argumentD1Ev:
    j _ZNSt11logic_errorD2Ev

_ZNSt12length_errorC1ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    j _ZNSt12length_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE

_ZNSt12length_errorC1EPKc:
    j _ZNSt12length_errorC2EPKc

_ZNSt12length_errorD2Ev:
    j _ZNSt11logic_errorD2Ev

_ZNSt12length_errorD1Ev:
    j _ZNSt11logic_errorD2Ev

_ZNSt12out_of_rangeC1ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    j _ZNSt12out_of_rangeC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE

_ZNSt12out_of_rangeC1EPKc:
    j _ZNSt12out_of_rangeC2EPKc

_ZNSt12out_of_rangeD2Ev:
    j _ZNSt11logic_errorD2Ev

_ZNSt12out_of_rangeD1Ev:
    j _ZNSt11logic_errorD2Ev

_ZNSt11range_errorC1ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    j _ZNSt11range_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE

_ZNSt11range_errorC1EPKc:
    j _ZNSt11range_errorC2EPKc

_ZNSt11range_errorD2Ev:
    j _ZNSt13runtime_errorD2Ev

_ZNSt11range_errorD1Ev:
    j _ZNSt13runtime_errorD2Ev

_ZNSt14overflow_errorC1ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    j _ZNSt14overflow_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE

_ZNSt14overflow_errorC1EPKc:
    j _ZNSt14overflow_errorC2EPKc

_ZNSt14overflow_errorD2Ev:
    j _ZNSt13runtime_errorD2Ev

_ZNSt14overflow_errorD1Ev:
    j _ZNSt13runtime_errorD2Ev

_ZNSt15underflow_errorC1ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    j _ZNSt15underflow_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE

_ZNSt15underflow_errorC1EPKc:
    j _ZNSt15underflow_errorC2EPKc

_ZNSt15underflow_errorD2Ev:
    j _ZNSt13runtime_errorD2Ev

_ZNSt15underflow_errorD1Ev:
    j _ZNSt13runtime_errorD2Ev

_ZTVSt16nested_exception:
    .word 0, _ZTISt16nested_exception, _ZNSt16nested_exceptionD2Ev, _ZNSt16nested_exceptionD0Ev
    .balign 4

_ZTVSt11logic_error:
    .word 0, _ZTISt11logic_error, _ZNSt11logic_errorD2Ev, _ZNSt11logic_errorD0Ev, _ZNKSt11logic_error4whatEv
    .balign 4

_ZTVSt13runtime_error:
    .word 0, _ZTISt13runtime_error, _ZNSt13runtime_errorD2Ev, _ZNSt13runtime_errorD0Ev, _ZNKSt13runtime_error4whatEv
    .balign 4

_ZTVSt12domain_error:
    .word 0, _ZTISt12domain_error, _ZNSt11logic_errorD2Ev, _ZNSt12domain_errorD0Ev, _ZNKSt11logic_error4whatEv
    .balign 4

_ZTVSt16invalid_argument:
    .word 0, _ZTISt16invalid_argument, _ZNSt11logic_errorD2Ev, _ZNSt16invalid_argumentD0Ev, _ZNKSt11logic_error4whatEv
    .balign 4

_ZTVSt12length_error:
    .word 0, _ZTISt12length_error, _ZNSt11logic_errorD2Ev, _ZNSt12length_errorD0Ev, _ZNKSt11logic_error4whatEv
    .balign 4

_ZTVSt12out_of_range:
    .word 0, _ZTISt12out_of_range, _ZNSt11logic_errorD2Ev, _ZNSt12out_of_rangeD0Ev, _ZNKSt11logic_error4whatEv
    .balign 4

_ZTVSt11range_error:
    .word 0, _ZTISt11range_error, _ZNSt13runtime_errorD2Ev, _ZNSt11range_errorD0Ev, _ZNKSt13runtime_error4whatEv
    .balign 4

_ZTVSt14overflow_error:
    .word 0, _ZTISt14overflow_error, _ZNSt13runtime_errorD2Ev, _ZNSt14overflow_errorD0Ev, _ZNKSt13runtime_error4whatEv
    .balign 4

_ZTVSt15underflow_error:
    .word 0, _ZTISt15underflow_error, _ZNSt13runtime_errorD2Ev, _ZNSt15underflow_errorD0Ev, _ZNKSt13runtime_error4whatEv
    .balign 4

_ZTSSt8bad_cast:
    .asciz "St8bad_cast"
    .balign 4

_ZTSSt9exception:
    .asciz "St9exception"
    .balign 4

_ZTISt9exception:
    .word _ZTVN10__cxxabiv117__class_type_infoE+8, _ZTSSt9exception
    .balign 4

_ZTISt8bad_cast:
    .word _ZTVN10__cxxabiv120__si_class_type_infoE+8, _ZTSSt8bad_cast, _ZTISt9exception
    .balign 4

_ZTSSt10bad_typeid:
    .asciz "St10bad_typeid"
    .balign 4

_ZTISt10bad_typeid:
    .word _ZTVN10__cxxabiv120__si_class_type_infoE+8, _ZTSSt10bad_typeid, _ZTISt9exception
    .balign 4

_ZTSSt20bad_array_new_length:
    .asciz "St20bad_array_new_length"
    .balign 4

_ZTSSt9bad_alloc:
    .asciz "St9bad_alloc"
    .balign 4

_ZTISt9bad_alloc:
    .word _ZTVN10__cxxabiv120__si_class_type_infoE+8, _ZTSSt9bad_alloc, _ZTISt9exception
    .balign 4

_ZTISt20bad_array_new_length:
    .word _ZTVN10__cxxabiv120__si_class_type_infoE+8, _ZTSSt20bad_array_new_length, _ZTISt9bad_alloc
    .balign 4

_ZTSSt13bad_exception:
    .asciz "St13bad_exception"
    .balign 4

_ZTISt13bad_exception:
    .word _ZTVN10__cxxabiv120__si_class_type_infoE+8, _ZTSSt13bad_exception, _ZTISt9exception
    .balign 4

_ZTSSt17bad_function_call:
    .asciz "St17bad_function_call"
    .balign 4

_ZTISt17bad_function_call:
    .word _ZTVN10__cxxabiv120__si_class_type_infoE+8, _ZTSSt17bad_function_call, _ZTISt9exception
    .balign 4

_ZTSSt12length_error:
    .asciz "St12length_error"
    .balign 4

_ZTSSt11logic_error:
    .asciz "St11logic_error"
    .balign 4

_ZTISt11logic_error:
    .word _ZTVN10__cxxabiv120__si_class_type_infoE+8, _ZTSSt11logic_error, _ZTISt9exception
    .balign 4

_ZTISt12length_error:
    .word _ZTVN10__cxxabiv120__si_class_type_infoE+8, _ZTSSt12length_error, _ZTISt11logic_error
    .balign 4

_ZTSSt12out_of_range:
    .asciz "St12out_of_range"
    .balign 4

_ZTISt12out_of_range:
    .word _ZTVN10__cxxabiv120__si_class_type_infoE+8, _ZTSSt12out_of_range, _ZTISt11logic_error
    .balign 4

_ZTSSt12domain_error:
    .asciz "St12domain_error"
    .balign 4

_ZTISt12domain_error:
    .word _ZTVN10__cxxabiv120__si_class_type_infoE+8, _ZTSSt12domain_error, _ZTISt11logic_error
    .balign 4

_ZTSSt16invalid_argument:
    .asciz "St16invalid_argument"
    .balign 4

_ZTISt16invalid_argument:
    .word _ZTVN10__cxxabiv120__si_class_type_infoE+8, _ZTSSt16invalid_argument, _ZTISt11logic_error
    .balign 4

_ZTSSt13runtime_error:
    .asciz "St13runtime_error"
    .balign 4

_ZTISt13runtime_error:
    .word _ZTVN10__cxxabiv120__si_class_type_infoE+8, _ZTSSt13runtime_error, _ZTISt9exception
    .balign 4

_ZTSSt11range_error:
    .asciz "St11range_error"
    .balign 4

_ZTISt11range_error:
    .word _ZTVN10__cxxabiv120__si_class_type_infoE+8, _ZTSSt11range_error, _ZTISt13runtime_error
    .balign 4

_ZTSSt14overflow_error:
    .asciz "St14overflow_error"
    .balign 4

_ZTISt14overflow_error:
    .word _ZTVN10__cxxabiv120__si_class_type_infoE+8, _ZTSSt14overflow_error, _ZTISt13runtime_error
    .balign 4

_ZTSSt15underflow_error:
    .asciz "St15underflow_error"
    .balign 4

_ZTISt15underflow_error:
    .word _ZTVN10__cxxabiv120__si_class_type_infoE+8, _ZTSSt15underflow_error, _ZTISt13runtime_error
    .balign 4

_ZTVSt9exception:
    .word 0, _ZTISt9exception, _ZNSt9exceptionD2Ev, _ZNSt9exceptionD0Ev, _ZNKSt9exception4whatEv
    .balign 4

_ZTVSt13bad_exception:
    .word 0, _ZTISt13bad_exception, _ZNSt9exceptionD2Ev, _ZNSt13bad_exceptionD0Ev, _ZNKSt13bad_exception4whatEv
    .balign 4

_ZTVSt8bad_cast:
    .word 0, _ZTISt8bad_cast, _ZNSt9exceptionD2Ev, _ZNSt8bad_castD0Ev, _ZNKSt8bad_cast4whatEv
    .balign 4

_ZTVSt10bad_typeid:
    .word 0, _ZTISt10bad_typeid, _ZNSt9exceptionD2Ev, _ZNSt10bad_typeidD0Ev, _ZNKSt10bad_typeid4whatEv
    .balign 4

_ZTVSt9bad_alloc:
    .word 0, _ZTISt9bad_alloc, _ZNSt9exceptionD2Ev, _ZNSt9bad_allocD0Ev, _ZNKSt9bad_alloc4whatEv
    .balign 4

_ZTVSt20bad_array_new_length:
    .word 0, _ZTISt20bad_array_new_length, _ZNSt9exceptionD2Ev, _ZNSt20bad_array_new_lengthD0Ev, _ZNKSt20bad_array_new_length4whatEv
    .balign 4

_ZTSSt16nested_exception:
    .asciz "St16nested_exception"
    .balign 4

_ZTISt16nested_exception:
    .word _ZTVN10__cxxabiv117__class_type_infoE+8, _ZTSSt16nested_exception
    .balign 4

_ZTVSt17bad_function_call:
    .word 0, _ZTISt17bad_function_call, _ZNSt9exceptionD2Ev, _ZNSt17bad_function_callD0Ev, _ZNKSt17bad_function_call4whatEv
    .balign 4

DW.ref.__gxx_personality_v0:
    .word __gxx_personality_v0
    .balign 4
