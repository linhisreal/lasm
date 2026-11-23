// Written by tools/prelude/build.py from the C files beside it.

_ZNSt9exceptionD2Ev:
    ret
.p0_0:

_ZNSt9exceptionD0Ev:
    b _ZdlPv
.p1_0:

_ZNKSt9exception4whatEv:
    adrp x0, .p2_0
    add x0, x0, :lo12:.p2_0
    ret
.p2_1:
    .section .rodata
.p2_0:
    .asciz "std::exception"
    .balign 4

_ZNSt13bad_exceptionD0Ev:
    b _ZdlPv
.p3_0:

_ZNKSt13bad_exception4whatEv:
    adrp x0, .p4_0
    add x0, x0, :lo12:.p4_0
    ret
.p4_1:
    .section .rodata
.p4_0:
    .asciz "std::bad_exception"
    .balign 4

_ZNSt9bad_allocD0Ev:
    b _ZdlPv
.p5_0:

_ZNKSt9bad_alloc4whatEv:
    adrp x0, .p6_0
    add x0, x0, :lo12:.p6_0
    ret
.p6_1:
    .section .rodata
.p6_0:
    .asciz "std::bad_alloc"
    .balign 4

_ZNSt20bad_array_new_lengthD0Ev:
    b _ZdlPv
.p7_0:

_ZNKSt20bad_array_new_length4whatEv:
    adrp x0, .p8_0
    add x0, x0, :lo12:.p8_0
    ret
.p8_1:
    .section .rodata
.p8_0:
    .asciz "std::bad_array_new_length"
    .balign 4

_ZNSt8bad_castD0Ev:
    b _ZdlPv
.p9_0:

_ZNKSt8bad_cast4whatEv:
    adrp x0, .p10_0
    add x0, x0, :lo12:.p10_0
    ret
.p10_1:
    .section .rodata
.p10_0:
    .asciz "std::bad_cast"
    .balign 4

_ZNSt10bad_typeidD0Ev:
    b _ZdlPv
.p11_0:

_ZNKSt10bad_typeid4whatEv:
    adrp x0, .p12_0
    add x0, x0, :lo12:.p12_0
    ret
.p12_1:
    .section .rodata
.p12_0:
    .asciz "std::bad_typeid"
    .balign 4

_ZNSt17bad_function_callD0Ev:
    b _ZdlPv
.p13_0:

_ZNKSt17bad_function_call4whatEv:
    adrp x0, .p14_0
    add x0, x0, :lo12:.p14_0
    ret
.p14_1:
    .section .rodata
.p14_0:
    .asciz "bad_function_call"
    .balign 4

_ZNSt16nested_exceptionD2Ev:
    adrp x8, _ZTVSt16nested_exception+16
    add x8, x8, :lo12:_ZTVSt16nested_exception+16
    str x8, [x0]
    ldr x8, [x0, #8]!
    cbz x8, .p15_0
    b _ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
.p15_0:
    ret
.p15_1:

_ZNSt16nested_exceptionD0Ev:
    stp x30, x19, [sp, #-16]!
    mov x19, x0
    ldr x8, [x0, #8]!
    adrp x9, _ZTVSt16nested_exception+16
    add x9, x9, :lo12:_ZTVSt16nested_exception+16
    str x9, [x19]
    cbz x8, .p16_0
    bl _ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
.p16_0:
    mov x0, x19
    ldp x30, x19, [sp], #16
    b _ZdlPv
.p16_1:

_ZNSt15__exception_ptr13exception_ptrC2EPv:
    str x1, [x0]
    b _ZNSt15__exception_ptr13exception_ptr9_M_addrefEv
.p17_0:

_ZNSt15__exception_ptr13exception_ptr9_M_addrefEv:
.p18_0:
    .cfi_startproc
    .cfi_personality 156, DW.ref.__gxx_personality_v0
    .cfi_lsda 28, .p18_1
    str x30, [sp, #-16]!
    .cfi_def_cfa_offset 16
    .cfi_offset w30, -16
    ldr x0, [x0]
    cbz x0, .p18_2
.p18_3:
    bl __lasm_share
.p18_4:
.p18_2:
    ldr x30, [sp], #16
    ret
.p18_5:
.p18_6:
    bl __clang_call_terminate
.p18_7:
    .cfi_endproc
    .section .gcc_except_table
    .balign 4
.p18_1:
    .byte 255, 156
    .uleb128 .p18_8-.p18_9
.p18_9:
    .byte 1
    .uleb128 .p18_10-.p18_11
.p18_11:
    .uleb128 .p18_3-.p18_0
    .uleb128 .p18_4-.p18_3
    .uleb128 .p18_6-.p18_0
    .byte 1
.p18_10:
    .byte 1, 0
    .xword 0
.p18_8:
    .balign 4

__clang_call_terminate:
    str x30, [sp, #-16]!
    bl __cxa_begin_catch
    bl _ZSt9terminatev
.p19_0:

_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv:
.p20_0:
    .cfi_startproc
    .cfi_personality 156, DW.ref.__gxx_personality_v0
    .cfi_lsda 28, .p20_1
    stp x30, x19, [sp, #-16]!
    .cfi_def_cfa_offset 16
    .cfi_offset w19, -8
    .cfi_offset w30, -16
    mov x19, x0
    ldr x0, [x0]
    cbz x0, .p20_2
.p20_3:
    bl __lasm_unshare
.p20_4:
.p20_2:
    str xzr, [x19]
    ldp x30, x19, [sp], #16
    ret
.p20_5:
.p20_6:
    bl __clang_call_terminate
.p20_7:
    .cfi_endproc
    .section .gcc_except_table
    .balign 4
.p20_1:
    .byte 255, 156
    .uleb128 .p20_8-.p20_9
.p20_9:
    .byte 1
    .uleb128 .p20_10-.p20_11
.p20_11:
    .uleb128 .p20_3-.p20_0
    .uleb128 .p20_4-.p20_3
    .uleb128 .p20_6-.p20_0
    .byte 1
.p20_10:
    .byte 1, 0
    .xword 0
.p20_8:
    .balign 4

_ZNKSt15__exception_ptr13exception_ptr6_M_getEv:
    ldr x0, [x0]
    ret
.p21_0:

_ZNKSt15__exception_ptr13exception_ptr20__cxa_exception_typeEv:
.p22_0:
    .cfi_startproc
    .cfi_personality 156, DW.ref.__gxx_personality_v0
    .cfi_lsda 28, .p22_1
    str x30, [sp, #-16]!
    .cfi_def_cfa_offset 16
    .cfi_offset w30, -16
    ldr x0, [x0]
    cbz x0, .p22_2
.p22_3:
    bl __lasm_type_of
.p22_4:
.p22_2:
    ldr x30, [sp], #16
    ret
.p22_5:
.p22_6:
    bl __clang_call_terminate
.p22_7:
    .cfi_endproc
    .section .gcc_except_table
    .balign 4
.p22_1:
    .byte 255, 156
    .uleb128 .p22_8-.p22_9
.p22_9:
    .byte 1
    .uleb128 .p22_10-.p22_11
.p22_11:
    .uleb128 .p22_3-.p22_0
    .uleb128 .p22_4-.p22_3
    .uleb128 .p22_6-.p22_0
    .byte 1
.p22_10:
    .byte 1, 0
    .xword 0
.p22_8:
    .balign 4

_ZSt17current_exceptionv:
.p23_0:
    .cfi_startproc
    .cfi_personality 156, DW.ref.__gxx_personality_v0
    .cfi_lsda 28, .p23_1
    stp x30, x19, [sp, #-16]!
    .cfi_def_cfa_offset 16
    .cfi_offset w19, -8
    .cfi_offset w30, -16
    mov x19, x8
    str xzr, [x8]
.p23_2:
    bl __lasm_current
.p23_3:
    str x0, [x19]
    ldp x30, x19, [sp], #16
    ret
.p23_4:
.p23_5:
    bl __clang_call_terminate
.p23_6:
    .cfi_endproc
    .section .gcc_except_table
    .balign 4
.p23_1:
    .byte 255, 156
    .uleb128 .p23_7-.p23_8
.p23_8:
    .byte 1
    .uleb128 .p23_9-.p23_10
.p23_10:
    .uleb128 .p23_2-.p23_0
    .uleb128 .p23_3-.p23_2
    .uleb128 .p23_5-.p23_0
    .byte 1
.p23_9:
    .byte 1, 0
    .xword 0
.p23_7:
    .balign 4

_ZNSt12__cow_stringC2EPKcm:
    .cfi_startproc
    str x30, [sp, #-48]!
    stp x22, x21, [sp, #16]
    stp x20, x19, [sp, #32]
    .cfi_def_cfa_offset 48
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w21, -24
    .cfi_offset w22, -32
    .cfi_offset w30, -48
    mov x21, x0
    add x0, x2, #5
    mov x19, x2
    mov x20, x1
    bl _Znwm
    mov x22, x0
    mov w8, #1
    mov x1, x20
    str w8, [x22], #4
    mov x0, x22
    mov x2, x19
    bl memcpy
    strb wzr, [x22, x19]
    ldp x20, x19, [sp, #32]
    str x22, [x21]
    ldp x22, x21, [sp, #16]
    ldr x30, [sp], #48
    ret
.p24_0:
    .cfi_endproc

_ZNSt12__cow_stringC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    .cfi_startproc
    str x30, [sp, #-48]!
    stp x22, x21, [sp, #16]
    stp x20, x19, [sp, #32]
    .cfi_def_cfa_offset 48
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w21, -24
    .cfi_offset w22, -32
    .cfi_offset w30, -48
    ldp x19, x20, [x1]
    mov x21, x0
    add x0, x20, #5
    bl _Znwm
    mov x22, x0
    mov w8, #1
    mov x1, x19
    str w8, [x22], #4
    mov x0, x22
    mov x2, x20
    bl memcpy
    strb wzr, [x22, x20]
    ldp x20, x19, [sp, #32]
    str x22, [x21]
    ldp x22, x21, [sp, #16]
    ldr x30, [sp], #48
    ret
.p25_0:
    .cfi_endproc

_ZNSt12__cow_stringC2Ev:
    .cfi_startproc
    stp x30, x21, [sp, #-32]!
    stp x20, x19, [sp, #16]
    .cfi_def_cfa_offset 32
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w21, -24
    .cfi_offset w30, -32
    mov x19, x0
    mov w0, #5
    bl _Znwm
    mov w8, #1
    add x21, x0, #4
    mov x20, x0
    str w8, [x0]
    adrp x1, .p26_0
    add x1, x1, :lo12:.p26_0
    mov x0, x21
    mov x2, xzr
    bl memcpy
    strb wzr, [x20, #4]
    str x21, [x19]
    ldp x20, x19, [sp, #16]
    ldp x30, x21, [sp], #32
    ret
.p26_1:
    .cfi_endproc
    .section .rodata
.p26_0:
    .zero 1
    .balign 4

_ZNSt12__cow_stringC2ERKS_:
    ldr x8, [x1]
    str x8, [x0]
    ldur w9, [x8, #-4]
    add w9, w9, #1
    stur w9, [x8, #-4]
    ret
.p27_0:

_ZNSt12__cow_stringaSERKS_:
    str x30, [sp, #-32]!
    ldr x8, [x1]
    stp x20, x19, [sp, #16]
    mov x19, x0
    mov x20, x1
    ldur w9, [x8, #-4]
    add w9, w9, #1
    stur w9, [x8, #-4]
    ldr x0, [x0]
    ldr w8, [x0, #-4]!
    subs w8, w8, #1
    str w8, [x0]
    b.ne .p28_0
    bl _ZdlPv
.p28_0:
    ldr x8, [x20]
    mov x0, x19
    str x8, [x19]
    ldp x20, x19, [sp, #16]
    ldr x30, [sp], #32
    ret
.p28_1:

_ZNSt12__cow_stringC2EOS_:
    ldr x8, [x1]
    str x8, [x0]
    ldur w9, [x8, #-4]
    add w9, w9, #1
    stur w9, [x8, #-4]
    ret
.p29_0:

_ZNSt12__cow_stringaSEOS_:
    b _ZNSt12__cow_stringaSERKS_
.p30_0:

_ZNSt12__cow_stringD2Ev:
    ldr x0, [x0]
    ldr w8, [x0, #-4]!
    subs w8, w8, #1
    str w8, [x0]
    b.eq .p31_0
    ret
.p31_0:
    b _ZdlPv
.p31_1:

_ZNSt11logic_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    .cfi_startproc
    str x30, [sp, #-48]!
    stp x22, x21, [sp, #16]
    stp x20, x19, [sp, #32]
    .cfi_def_cfa_offset 48
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w21, -24
    .cfi_offset w22, -32
    .cfi_offset w30, -48
    adrp x8, _ZTVSt11logic_error+16
    add x8, x8, :lo12:_ZTVSt11logic_error+16
    mov x19, x0
    str x8, [x0]
    ldp x20, x21, [x1]
    add x0, x21, #5
    bl _Znwm
    mov x22, x0
    mov w8, #1
    mov x1, x20
    str w8, [x22], #4
    mov x0, x22
    mov x2, x21
    bl memcpy
    strb wzr, [x22, x21]
    str x22, [x19, #8]
    ldp x20, x19, [sp, #32]
    ldp x22, x21, [sp, #16]
    ldr x30, [sp], #48
    ret
.p32_0:
    .cfi_endproc

_ZNSt11logic_errorC2EPKc:
    .cfi_startproc
    str x30, [sp, #-48]!
    stp x22, x21, [sp, #16]
    stp x20, x19, [sp, #32]
    .cfi_def_cfa_offset 48
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w21, -24
    .cfi_offset w22, -32
    .cfi_offset w30, -48
    adrp x8, _ZTVSt11logic_error+16
    add x8, x8, :lo12:_ZTVSt11logic_error+16
    mov x20, x0
    str x8, [x0]
    mov x0, x1
    mov x19, x1
    bl strlen
    mov x21, x0
    add x0, x0, #5
    bl _Znwm
    mov x22, x0
    mov w8, #1
    mov x1, x19
    str w8, [x22], #4
    mov x0, x22
    mov x2, x21
    bl memcpy
    strb wzr, [x22, x21]
    str x22, [x20, #8]
    ldp x20, x19, [sp, #32]
    ldp x22, x21, [sp, #16]
    ldr x30, [sp], #48
    ret
.p33_0:
    .cfi_endproc

_ZNSt11logic_errorC2ERKS_:
    adrp x8, _ZTVSt11logic_error+16
    add x8, x8, :lo12:_ZTVSt11logic_error+16
    str x8, [x0]
    ldr x8, [x1, #8]
    str x8, [x0, #8]
    ldur w9, [x8, #-4]
    add w9, w9, #1
    stur w9, [x8, #-4]
    ret
.p34_0:

_ZNSt11logic_errorC2EOS_:
    adrp x8, _ZTVSt11logic_error+16
    add x8, x8, :lo12:_ZTVSt11logic_error+16
    str x8, [x0]
    ldr x8, [x1, #8]
    str x8, [x0, #8]
    ldur w9, [x8, #-4]
    add w9, w9, #1
    stur w9, [x8, #-4]
    ret
.p35_0:

_ZNSt11logic_erroraSERKS_:
    stp x30, x19, [sp, #-16]!
    mov x19, x0
    add x0, x0, #8
    add x1, x1, #8
    bl _ZNSt12__cow_stringaSERKS_
    mov x0, x19
    ldp x30, x19, [sp], #16
    ret
.p36_0:

_ZNSt11logic_erroraSEOS_:
    stp x30, x19, [sp, #-16]!
    mov x19, x0
    add x0, x0, #8
    add x1, x1, #8
    bl _ZNSt12__cow_stringaSERKS_
    mov x0, x19
    ldp x30, x19, [sp], #16
    ret
.p37_0:

_ZNSt11logic_errorD2Ev:
    mov x8, x0
    ldr x0, [x0, #8]
    adrp x9, _ZTVSt11logic_error+16
    add x9, x9, :lo12:_ZTVSt11logic_error+16
    str x9, [x8]
    ldr w8, [x0, #-4]!
    subs w8, w8, #1
    str w8, [x0]
    b.eq .p38_0
    ret
.p38_0:
    b _ZdlPv
.p38_1:

_ZNSt11logic_errorD0Ev:
    stp x30, x19, [sp, #-16]!
    mov x19, x0
    ldr x0, [x0, #8]
    adrp x8, _ZTVSt11logic_error+16
    add x8, x8, :lo12:_ZTVSt11logic_error+16
    str x8, [x19]
    ldr w8, [x0, #-4]!
    subs w8, w8, #1
    str w8, [x0]
    b.ne .p39_0
    bl _ZdlPv
.p39_0:
    mov x0, x19
    ldp x30, x19, [sp], #16
    b _ZdlPv
.p39_1:

_ZNKSt11logic_error4whatEv:
    ldr x0, [x0, #8]
    ret
.p40_0:

_ZNSt13runtime_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    .cfi_startproc
    str x30, [sp, #-48]!
    stp x22, x21, [sp, #16]
    stp x20, x19, [sp, #32]
    .cfi_def_cfa_offset 48
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w21, -24
    .cfi_offset w22, -32
    .cfi_offset w30, -48
    adrp x8, _ZTVSt13runtime_error+16
    add x8, x8, :lo12:_ZTVSt13runtime_error+16
    mov x19, x0
    str x8, [x0]
    ldp x20, x21, [x1]
    add x0, x21, #5
    bl _Znwm
    mov x22, x0
    mov w8, #1
    mov x1, x20
    str w8, [x22], #4
    mov x0, x22
    mov x2, x21
    bl memcpy
    strb wzr, [x22, x21]
    str x22, [x19, #8]
    ldp x20, x19, [sp, #32]
    ldp x22, x21, [sp, #16]
    ldr x30, [sp], #48
    ret
.p41_0:
    .cfi_endproc

_ZNSt13runtime_errorC2EPKc:
    .cfi_startproc
    str x30, [sp, #-48]!
    stp x22, x21, [sp, #16]
    stp x20, x19, [sp, #32]
    .cfi_def_cfa_offset 48
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w21, -24
    .cfi_offset w22, -32
    .cfi_offset w30, -48
    adrp x8, _ZTVSt13runtime_error+16
    add x8, x8, :lo12:_ZTVSt13runtime_error+16
    mov x20, x0
    str x8, [x0]
    mov x0, x1
    mov x19, x1
    bl strlen
    mov x21, x0
    add x0, x0, #5
    bl _Znwm
    mov x22, x0
    mov w8, #1
    mov x1, x19
    str w8, [x22], #4
    mov x0, x22
    mov x2, x21
    bl memcpy
    strb wzr, [x22, x21]
    str x22, [x20, #8]
    ldp x20, x19, [sp, #32]
    ldp x22, x21, [sp, #16]
    ldr x30, [sp], #48
    ret
.p42_0:
    .cfi_endproc

_ZNSt13runtime_errorC2ERKS_:
    adrp x8, _ZTVSt13runtime_error+16
    add x8, x8, :lo12:_ZTVSt13runtime_error+16
    str x8, [x0]
    ldr x8, [x1, #8]
    str x8, [x0, #8]
    ldur w9, [x8, #-4]
    add w9, w9, #1
    stur w9, [x8, #-4]
    ret
.p43_0:

_ZNSt13runtime_errorC2EOS_:
    adrp x8, _ZTVSt13runtime_error+16
    add x8, x8, :lo12:_ZTVSt13runtime_error+16
    str x8, [x0]
    ldr x8, [x1, #8]
    str x8, [x0, #8]
    ldur w9, [x8, #-4]
    add w9, w9, #1
    stur w9, [x8, #-4]
    ret
.p44_0:

_ZNSt13runtime_erroraSERKS_:
    stp x30, x19, [sp, #-16]!
    mov x19, x0
    add x0, x0, #8
    add x1, x1, #8
    bl _ZNSt12__cow_stringaSERKS_
    mov x0, x19
    ldp x30, x19, [sp], #16
    ret
.p45_0:

_ZNSt13runtime_erroraSEOS_:
    stp x30, x19, [sp, #-16]!
    mov x19, x0
    add x0, x0, #8
    add x1, x1, #8
    bl _ZNSt12__cow_stringaSERKS_
    mov x0, x19
    ldp x30, x19, [sp], #16
    ret
.p46_0:

_ZNSt13runtime_errorD2Ev:
    mov x8, x0
    ldr x0, [x0, #8]
    adrp x9, _ZTVSt13runtime_error+16
    add x9, x9, :lo12:_ZTVSt13runtime_error+16
    str x9, [x8]
    ldr w8, [x0, #-4]!
    subs w8, w8, #1
    str w8, [x0]
    b.eq .p47_0
    ret
.p47_0:
    b _ZdlPv
.p47_1:

_ZNSt13runtime_errorD0Ev:
    stp x30, x19, [sp, #-16]!
    mov x19, x0
    ldr x0, [x0, #8]
    adrp x8, _ZTVSt13runtime_error+16
    add x8, x8, :lo12:_ZTVSt13runtime_error+16
    str x8, [x19]
    ldr w8, [x0, #-4]!
    subs w8, w8, #1
    str w8, [x0]
    b.ne .p48_0
    bl _ZdlPv
.p48_0:
    mov x0, x19
    ldp x30, x19, [sp], #16
    b _ZdlPv
.p48_1:

_ZNKSt13runtime_error4whatEv:
    ldr x0, [x0, #8]
    ret
.p49_0:

_ZNSt12domain_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    .cfi_startproc
    stp x30, x19, [sp, #-16]!
    .cfi_def_cfa_offset 16
    .cfi_offset w19, -8
    .cfi_offset w30, -16
    mov x19, x0
    bl _ZNSt11logic_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
    adrp x8, _ZTVSt12domain_error+16
    add x8, x8, :lo12:_ZTVSt12domain_error+16
    str x8, [x19]
    ldp x30, x19, [sp], #16
    ret
.p50_0:
    .cfi_endproc

_ZNSt12domain_errorC2EPKc:
    .cfi_startproc
    stp x30, x19, [sp, #-16]!
    .cfi_def_cfa_offset 16
    .cfi_offset w19, -8
    .cfi_offset w30, -16
    mov x19, x0
    bl _ZNSt11logic_errorC2EPKc
    adrp x8, _ZTVSt12domain_error+16
    add x8, x8, :lo12:_ZTVSt12domain_error+16
    str x8, [x19]
    ldp x30, x19, [sp], #16
    ret
.p51_0:
    .cfi_endproc

_ZNSt12domain_errorD0Ev:
    stp x30, x19, [sp, #-16]!
    mov x19, x0
    ldr x0, [x0, #8]
    adrp x8, _ZTVSt11logic_error+16
    add x8, x8, :lo12:_ZTVSt11logic_error+16
    str x8, [x19]
    ldr w8, [x0, #-4]!
    subs w8, w8, #1
    str w8, [x0]
    b.ne .p52_0
    bl _ZdlPv
.p52_0:
    mov x0, x19
    ldp x30, x19, [sp], #16
    b _ZdlPv
.p52_1:

_ZNSt16invalid_argumentC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    .cfi_startproc
    stp x30, x19, [sp, #-16]!
    .cfi_def_cfa_offset 16
    .cfi_offset w19, -8
    .cfi_offset w30, -16
    mov x19, x0
    bl _ZNSt11logic_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
    adrp x8, _ZTVSt16invalid_argument+16
    add x8, x8, :lo12:_ZTVSt16invalid_argument+16
    str x8, [x19]
    ldp x30, x19, [sp], #16
    ret
.p53_0:
    .cfi_endproc

_ZNSt16invalid_argumentC2EPKc:
    .cfi_startproc
    stp x30, x19, [sp, #-16]!
    .cfi_def_cfa_offset 16
    .cfi_offset w19, -8
    .cfi_offset w30, -16
    mov x19, x0
    bl _ZNSt11logic_errorC2EPKc
    adrp x8, _ZTVSt16invalid_argument+16
    add x8, x8, :lo12:_ZTVSt16invalid_argument+16
    str x8, [x19]
    ldp x30, x19, [sp], #16
    ret
.p54_0:
    .cfi_endproc

_ZNSt16invalid_argumentD0Ev:
    stp x30, x19, [sp, #-16]!
    mov x19, x0
    ldr x0, [x0, #8]
    adrp x8, _ZTVSt11logic_error+16
    add x8, x8, :lo12:_ZTVSt11logic_error+16
    str x8, [x19]
    ldr w8, [x0, #-4]!
    subs w8, w8, #1
    str w8, [x0]
    b.ne .p55_0
    bl _ZdlPv
.p55_0:
    mov x0, x19
    ldp x30, x19, [sp], #16
    b _ZdlPv
.p55_1:

_ZNSt12length_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    .cfi_startproc
    stp x30, x19, [sp, #-16]!
    .cfi_def_cfa_offset 16
    .cfi_offset w19, -8
    .cfi_offset w30, -16
    mov x19, x0
    bl _ZNSt11logic_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
    adrp x8, _ZTVSt12length_error+16
    add x8, x8, :lo12:_ZTVSt12length_error+16
    str x8, [x19]
    ldp x30, x19, [sp], #16
    ret
.p56_0:
    .cfi_endproc

_ZNSt12length_errorC2EPKc:
    .cfi_startproc
    stp x30, x19, [sp, #-16]!
    .cfi_def_cfa_offset 16
    .cfi_offset w19, -8
    .cfi_offset w30, -16
    mov x19, x0
    bl _ZNSt11logic_errorC2EPKc
    adrp x8, _ZTVSt12length_error+16
    add x8, x8, :lo12:_ZTVSt12length_error+16
    str x8, [x19]
    ldp x30, x19, [sp], #16
    ret
.p57_0:
    .cfi_endproc

_ZNSt12length_errorD0Ev:
    stp x30, x19, [sp, #-16]!
    mov x19, x0
    ldr x0, [x0, #8]
    adrp x8, _ZTVSt11logic_error+16
    add x8, x8, :lo12:_ZTVSt11logic_error+16
    str x8, [x19]
    ldr w8, [x0, #-4]!
    subs w8, w8, #1
    str w8, [x0]
    b.ne .p58_0
    bl _ZdlPv
.p58_0:
    mov x0, x19
    ldp x30, x19, [sp], #16
    b _ZdlPv
.p58_1:

_ZNSt12out_of_rangeC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    .cfi_startproc
    stp x30, x19, [sp, #-16]!
    .cfi_def_cfa_offset 16
    .cfi_offset w19, -8
    .cfi_offset w30, -16
    mov x19, x0
    bl _ZNSt11logic_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
    adrp x8, _ZTVSt12out_of_range+16
    add x8, x8, :lo12:_ZTVSt12out_of_range+16
    str x8, [x19]
    ldp x30, x19, [sp], #16
    ret
.p59_0:
    .cfi_endproc

_ZNSt12out_of_rangeC2EPKc:
    .cfi_startproc
    stp x30, x19, [sp, #-16]!
    .cfi_def_cfa_offset 16
    .cfi_offset w19, -8
    .cfi_offset w30, -16
    mov x19, x0
    bl _ZNSt11logic_errorC2EPKc
    adrp x8, _ZTVSt12out_of_range+16
    add x8, x8, :lo12:_ZTVSt12out_of_range+16
    str x8, [x19]
    ldp x30, x19, [sp], #16
    ret
.p60_0:
    .cfi_endproc

_ZNSt12out_of_rangeD0Ev:
    stp x30, x19, [sp, #-16]!
    mov x19, x0
    ldr x0, [x0, #8]
    adrp x8, _ZTVSt11logic_error+16
    add x8, x8, :lo12:_ZTVSt11logic_error+16
    str x8, [x19]
    ldr w8, [x0, #-4]!
    subs w8, w8, #1
    str w8, [x0]
    b.ne .p61_0
    bl _ZdlPv
.p61_0:
    mov x0, x19
    ldp x30, x19, [sp], #16
    b _ZdlPv
.p61_1:

_ZNSt11range_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    .cfi_startproc
    stp x30, x19, [sp, #-16]!
    .cfi_def_cfa_offset 16
    .cfi_offset w19, -8
    .cfi_offset w30, -16
    mov x19, x0
    bl _ZNSt13runtime_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
    adrp x8, _ZTVSt11range_error+16
    add x8, x8, :lo12:_ZTVSt11range_error+16
    str x8, [x19]
    ldp x30, x19, [sp], #16
    ret
.p62_0:
    .cfi_endproc

_ZNSt11range_errorC2EPKc:
    .cfi_startproc
    stp x30, x19, [sp, #-16]!
    .cfi_def_cfa_offset 16
    .cfi_offset w19, -8
    .cfi_offset w30, -16
    mov x19, x0
    bl _ZNSt13runtime_errorC2EPKc
    adrp x8, _ZTVSt11range_error+16
    add x8, x8, :lo12:_ZTVSt11range_error+16
    str x8, [x19]
    ldp x30, x19, [sp], #16
    ret
.p63_0:
    .cfi_endproc

_ZNSt11range_errorD0Ev:
    stp x30, x19, [sp, #-16]!
    mov x19, x0
    ldr x0, [x0, #8]
    adrp x8, _ZTVSt13runtime_error+16
    add x8, x8, :lo12:_ZTVSt13runtime_error+16
    str x8, [x19]
    ldr w8, [x0, #-4]!
    subs w8, w8, #1
    str w8, [x0]
    b.ne .p64_0
    bl _ZdlPv
.p64_0:
    mov x0, x19
    ldp x30, x19, [sp], #16
    b _ZdlPv
.p64_1:

_ZNSt14overflow_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    .cfi_startproc
    stp x30, x19, [sp, #-16]!
    .cfi_def_cfa_offset 16
    .cfi_offset w19, -8
    .cfi_offset w30, -16
    mov x19, x0
    bl _ZNSt13runtime_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
    adrp x8, _ZTVSt14overflow_error+16
    add x8, x8, :lo12:_ZTVSt14overflow_error+16
    str x8, [x19]
    ldp x30, x19, [sp], #16
    ret
.p65_0:
    .cfi_endproc

_ZNSt14overflow_errorC2EPKc:
    .cfi_startproc
    stp x30, x19, [sp, #-16]!
    .cfi_def_cfa_offset 16
    .cfi_offset w19, -8
    .cfi_offset w30, -16
    mov x19, x0
    bl _ZNSt13runtime_errorC2EPKc
    adrp x8, _ZTVSt14overflow_error+16
    add x8, x8, :lo12:_ZTVSt14overflow_error+16
    str x8, [x19]
    ldp x30, x19, [sp], #16
    ret
.p66_0:
    .cfi_endproc

_ZNSt14overflow_errorD0Ev:
    stp x30, x19, [sp, #-16]!
    mov x19, x0
    ldr x0, [x0, #8]
    adrp x8, _ZTVSt13runtime_error+16
    add x8, x8, :lo12:_ZTVSt13runtime_error+16
    str x8, [x19]
    ldr w8, [x0, #-4]!
    subs w8, w8, #1
    str w8, [x0]
    b.ne .p67_0
    bl _ZdlPv
.p67_0:
    mov x0, x19
    ldp x30, x19, [sp], #16
    b _ZdlPv
.p67_1:

_ZNSt15underflow_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    .cfi_startproc
    stp x30, x19, [sp, #-16]!
    .cfi_def_cfa_offset 16
    .cfi_offset w19, -8
    .cfi_offset w30, -16
    mov x19, x0
    bl _ZNSt13runtime_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
    adrp x8, _ZTVSt15underflow_error+16
    add x8, x8, :lo12:_ZTVSt15underflow_error+16
    str x8, [x19]
    ldp x30, x19, [sp], #16
    ret
.p68_0:
    .cfi_endproc

_ZNSt15underflow_errorC2EPKc:
    .cfi_startproc
    stp x30, x19, [sp, #-16]!
    .cfi_def_cfa_offset 16
    .cfi_offset w19, -8
    .cfi_offset w30, -16
    mov x19, x0
    bl _ZNSt13runtime_errorC2EPKc
    adrp x8, _ZTVSt15underflow_error+16
    add x8, x8, :lo12:_ZTVSt15underflow_error+16
    str x8, [x19]
    ldp x30, x19, [sp], #16
    ret
.p69_0:
    .cfi_endproc

_ZNSt15underflow_errorD0Ev:
    stp x30, x19, [sp, #-16]!
    mov x19, x0
    ldr x0, [x0, #8]
    adrp x8, _ZTVSt13runtime_error+16
    add x8, x8, :lo12:_ZTVSt13runtime_error+16
    str x8, [x19]
    ldr w8, [x0, #-4]!
    subs w8, w8, #1
    str w8, [x0]
    b.ne .p70_0
    bl _ZdlPv
.p70_0:
    mov x0, x19
    ldp x30, x19, [sp], #16
    b _ZdlPv
.p70_1:

__cxa_bad_cast_throws:
    .cfi_startproc
    str x30, [sp, #-16]!
    .cfi_def_cfa_offset 16
    .cfi_offset w30, -16
    mov w0, #8
    bl __cxa_allocate_exception
    adrp x8, _ZTVSt8bad_cast+16
    add x8, x8, :lo12:_ZTVSt8bad_cast+16
    adrp x1, _ZTISt8bad_cast
    add x1, x1, :lo12:_ZTISt8bad_cast
    adrp x2, _ZNSt9exceptionD2Ev
    add x2, x2, :lo12:_ZNSt9exceptionD2Ev
    str x8, [x0]
    bl __cxa_throw
.p71_0:
    .cfi_endproc

__cxa_bad_typeid_throws:
    .cfi_startproc
    str x30, [sp, #-16]!
    .cfi_def_cfa_offset 16
    .cfi_offset w30, -16
    mov w0, #8
    bl __cxa_allocate_exception
    adrp x8, _ZTVSt10bad_typeid+16
    add x8, x8, :lo12:_ZTVSt10bad_typeid+16
    adrp x1, _ZTISt10bad_typeid
    add x1, x1, :lo12:_ZTISt10bad_typeid
    adrp x2, _ZNSt9exceptionD2Ev
    add x2, x2, :lo12:_ZNSt9exceptionD2Ev
    str x8, [x0]
    bl __cxa_throw
.p72_0:
    .cfi_endproc

__cxa_throw_bad_array_new_length_throws:
    .cfi_startproc
    str x30, [sp, #-16]!
    .cfi_def_cfa_offset 16
    .cfi_offset w30, -16
    mov w0, #8
    bl __cxa_allocate_exception
    adrp x8, _ZTVSt20bad_array_new_length+16
    add x8, x8, :lo12:_ZTVSt20bad_array_new_length+16
    adrp x1, _ZTISt20bad_array_new_length
    add x1, x1, :lo12:_ZTISt20bad_array_new_length
    adrp x2, _ZNSt9exceptionD2Ev
    add x2, x2, :lo12:_ZNSt9exceptionD2Ev
    str x8, [x0]
    bl __cxa_throw
.p73_0:
    .cfi_endproc

_ZSt17__throw_bad_allocv_throws:
    .cfi_startproc
    str x30, [sp, #-16]!
    .cfi_def_cfa_offset 16
    .cfi_offset w30, -16
    mov w0, #8
    bl __cxa_allocate_exception
    adrp x8, _ZTVSt9bad_alloc+16
    add x8, x8, :lo12:_ZTVSt9bad_alloc+16
    adrp x1, _ZTISt9bad_alloc
    add x1, x1, :lo12:_ZTISt9bad_alloc
    adrp x2, _ZNSt9exceptionD2Ev
    add x2, x2, :lo12:_ZNSt9exceptionD2Ev
    str x8, [x0]
    bl __cxa_throw
.p74_0:
    .cfi_endproc

_ZSt16__throw_bad_castv_throws:
    .cfi_startproc
    str x30, [sp, #-16]!
    .cfi_def_cfa_offset 16
    .cfi_offset w30, -16
    mov w0, #8
    bl __cxa_allocate_exception
    adrp x8, _ZTVSt8bad_cast+16
    add x8, x8, :lo12:_ZTVSt8bad_cast+16
    adrp x1, _ZTISt8bad_cast
    add x1, x1, :lo12:_ZTISt8bad_cast
    adrp x2, _ZNSt9exceptionD2Ev
    add x2, x2, :lo12:_ZNSt9exceptionD2Ev
    str x8, [x0]
    bl __cxa_throw
.p75_0:
    .cfi_endproc

_ZSt18__throw_bad_typeidv_throws:
    .cfi_startproc
    str x30, [sp, #-16]!
    .cfi_def_cfa_offset 16
    .cfi_offset w30, -16
    mov w0, #8
    bl __cxa_allocate_exception
    adrp x8, _ZTVSt10bad_typeid+16
    add x8, x8, :lo12:_ZTVSt10bad_typeid+16
    adrp x1, _ZTISt10bad_typeid
    add x1, x1, :lo12:_ZTISt10bad_typeid
    adrp x2, _ZNSt9exceptionD2Ev
    add x2, x2, :lo12:_ZNSt9exceptionD2Ev
    str x8, [x0]
    bl __cxa_throw
.p76_0:
    .cfi_endproc

_ZSt21__throw_bad_exceptionv_throws:
    .cfi_startproc
    str x30, [sp, #-16]!
    .cfi_def_cfa_offset 16
    .cfi_offset w30, -16
    mov w0, #8
    bl __cxa_allocate_exception
    adrp x8, _ZTVSt13bad_exception+16
    add x8, x8, :lo12:_ZTVSt13bad_exception+16
    adrp x1, _ZTISt13bad_exception
    add x1, x1, :lo12:_ZTISt13bad_exception
    adrp x2, _ZNSt9exceptionD2Ev
    add x2, x2, :lo12:_ZNSt9exceptionD2Ev
    str x8, [x0]
    bl __cxa_throw
.p77_0:
    .cfi_endproc

_ZSt28__throw_bad_array_new_lengthv_throws:
    .cfi_startproc
    str x30, [sp, #-16]!
    .cfi_def_cfa_offset 16
    .cfi_offset w30, -16
    mov w0, #8
    bl __cxa_allocate_exception
    adrp x8, _ZTVSt20bad_array_new_length+16
    add x8, x8, :lo12:_ZTVSt20bad_array_new_length+16
    adrp x1, _ZTISt20bad_array_new_length
    add x1, x1, :lo12:_ZTISt20bad_array_new_length
    adrp x2, _ZNSt9exceptionD2Ev
    add x2, x2, :lo12:_ZNSt9exceptionD2Ev
    str x8, [x0]
    bl __cxa_throw
.p78_0:
    .cfi_endproc

_ZSt25__throw_bad_function_callv_throws:
    .cfi_startproc
    str x30, [sp, #-16]!
    .cfi_def_cfa_offset 16
    .cfi_offset w30, -16
    mov w0, #8
    bl __cxa_allocate_exception
    adrp x8, _ZTVSt17bad_function_call+16
    add x8, x8, :lo12:_ZTVSt17bad_function_call+16
    adrp x1, _ZTISt17bad_function_call
    add x1, x1, :lo12:_ZTISt17bad_function_call
    adrp x2, _ZNSt9exceptionD2Ev
    add x2, x2, :lo12:_ZNSt9exceptionD2Ev
    str x8, [x0]
    bl __cxa_throw
.p79_0:
    .cfi_endproc

_ZSt20__throw_length_errorPKc_throws:
.p80_0:
    .cfi_startproc
    .cfi_personality 156, DW.ref.__gxx_personality_v0
    .cfi_lsda 28, .p80_1
    str x30, [sp, #-32]!
    stp x20, x19, [sp, #16]
    .cfi_def_cfa_offset 32
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w30, -32
    mov x20, x0
    mov w0, #16
    bl __cxa_allocate_exception
    mov x19, x0
.p80_2:
    mov x1, x20
    bl _ZNSt12length_errorC2EPKc
.p80_3:
    adrp x1, _ZTISt12length_error
    add x1, x1, :lo12:_ZTISt12length_error
    adrp x2, _ZNSt11logic_errorD2Ev
    add x2, x2, :lo12:_ZNSt11logic_errorD2Ev
    mov x0, x19
    bl __cxa_throw
.p80_4:
.p80_5:
    mov x20, x0
    mov x0, x19
    bl __cxa_free_exception
    mov x0, x20
    bl _Unwind_Resume
.p80_6:
    .cfi_endproc
    .section .gcc_except_table
    .balign 4
.p80_1:
    .byte 255, 255, 1
    .uleb128 .p80_7-.p80_8
.p80_8:
    .uleb128 .p80_0-.p80_0
    .uleb128 .p80_2-.p80_0
    .byte 0, 0
    .uleb128 .p80_2-.p80_0
    .uleb128 .p80_3-.p80_2
    .uleb128 .p80_5-.p80_0
    .byte 0
    .uleb128 .p80_3-.p80_0
    .uleb128 .p80_6-.p80_3
    .byte 0, 0
.p80_7:
    .balign 4

_ZSt19__throw_logic_errorPKc_throws:
.p81_0:
    .cfi_startproc
    .cfi_personality 156, DW.ref.__gxx_personality_v0
    .cfi_lsda 28, .p81_1
    str x30, [sp, #-32]!
    stp x20, x19, [sp, #16]
    .cfi_def_cfa_offset 32
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w30, -32
    mov x20, x0
    mov w0, #16
    bl __cxa_allocate_exception
    mov x19, x0
.p81_2:
    mov x1, x20
    bl _ZNSt11logic_errorC2EPKc
.p81_3:
    adrp x1, _ZTISt11logic_error
    add x1, x1, :lo12:_ZTISt11logic_error
    adrp x2, _ZNSt11logic_errorD2Ev
    add x2, x2, :lo12:_ZNSt11logic_errorD2Ev
    mov x0, x19
    bl __cxa_throw
.p81_4:
.p81_5:
    mov x20, x0
    mov x0, x19
    bl __cxa_free_exception
    mov x0, x20
    bl _Unwind_Resume
.p81_6:
    .cfi_endproc
    .section .gcc_except_table
    .balign 4
.p81_1:
    .byte 255, 255, 1
    .uleb128 .p81_7-.p81_8
.p81_8:
    .uleb128 .p81_0-.p81_0
    .uleb128 .p81_2-.p81_0
    .byte 0, 0
    .uleb128 .p81_2-.p81_0
    .uleb128 .p81_3-.p81_2
    .uleb128 .p81_5-.p81_0
    .byte 0
    .uleb128 .p81_3-.p81_0
    .uleb128 .p81_6-.p81_3
    .byte 0, 0
.p81_7:
    .balign 4

_ZSt20__throw_out_of_rangePKc_throws:
.p82_0:
    .cfi_startproc
    .cfi_personality 156, DW.ref.__gxx_personality_v0
    .cfi_lsda 28, .p82_1
    str x30, [sp, #-32]!
    stp x20, x19, [sp, #16]
    .cfi_def_cfa_offset 32
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w30, -32
    mov x20, x0
    mov w0, #16
    bl __cxa_allocate_exception
    mov x19, x0
.p82_2:
    mov x1, x20
    bl _ZNSt12out_of_rangeC2EPKc
.p82_3:
    adrp x1, _ZTISt12out_of_range
    add x1, x1, :lo12:_ZTISt12out_of_range
    adrp x2, _ZNSt11logic_errorD2Ev
    add x2, x2, :lo12:_ZNSt11logic_errorD2Ev
    mov x0, x19
    bl __cxa_throw
.p82_4:
.p82_5:
    mov x20, x0
    mov x0, x19
    bl __cxa_free_exception
    mov x0, x20
    bl _Unwind_Resume
.p82_6:
    .cfi_endproc
    .section .gcc_except_table
    .balign 4
.p82_1:
    .byte 255, 255, 1
    .uleb128 .p82_7-.p82_8
.p82_8:
    .uleb128 .p82_0-.p82_0
    .uleb128 .p82_2-.p82_0
    .byte 0, 0
    .uleb128 .p82_2-.p82_0
    .uleb128 .p82_3-.p82_2
    .uleb128 .p82_5-.p82_0
    .byte 0
    .uleb128 .p82_3-.p82_0
    .uleb128 .p82_6-.p82_3
    .byte 0, 0
.p82_7:
    .balign 4

_ZSt20__throw_domain_errorPKc_throws:
.p83_0:
    .cfi_startproc
    .cfi_personality 156, DW.ref.__gxx_personality_v0
    .cfi_lsda 28, .p83_1
    str x30, [sp, #-32]!
    stp x20, x19, [sp, #16]
    .cfi_def_cfa_offset 32
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w30, -32
    mov x20, x0
    mov w0, #16
    bl __cxa_allocate_exception
    mov x19, x0
.p83_2:
    mov x1, x20
    bl _ZNSt12domain_errorC2EPKc
.p83_3:
    adrp x1, _ZTISt12domain_error
    add x1, x1, :lo12:_ZTISt12domain_error
    adrp x2, _ZNSt11logic_errorD2Ev
    add x2, x2, :lo12:_ZNSt11logic_errorD2Ev
    mov x0, x19
    bl __cxa_throw
.p83_4:
.p83_5:
    mov x20, x0
    mov x0, x19
    bl __cxa_free_exception
    mov x0, x20
    bl _Unwind_Resume
.p83_6:
    .cfi_endproc
    .section .gcc_except_table
    .balign 4
.p83_1:
    .byte 255, 255, 1
    .uleb128 .p83_7-.p83_8
.p83_8:
    .uleb128 .p83_0-.p83_0
    .uleb128 .p83_2-.p83_0
    .byte 0, 0
    .uleb128 .p83_2-.p83_0
    .uleb128 .p83_3-.p83_2
    .uleb128 .p83_5-.p83_0
    .byte 0
    .uleb128 .p83_3-.p83_0
    .uleb128 .p83_6-.p83_3
    .byte 0, 0
.p83_7:
    .balign 4

_ZSt24__throw_invalid_argumentPKc_throws:
.p84_0:
    .cfi_startproc
    .cfi_personality 156, DW.ref.__gxx_personality_v0
    .cfi_lsda 28, .p84_1
    str x30, [sp, #-32]!
    stp x20, x19, [sp, #16]
    .cfi_def_cfa_offset 32
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w30, -32
    mov x20, x0
    mov w0, #16
    bl __cxa_allocate_exception
    mov x19, x0
.p84_2:
    mov x1, x20
    bl _ZNSt16invalid_argumentC2EPKc
.p84_3:
    adrp x1, _ZTISt16invalid_argument
    add x1, x1, :lo12:_ZTISt16invalid_argument
    adrp x2, _ZNSt11logic_errorD2Ev
    add x2, x2, :lo12:_ZNSt11logic_errorD2Ev
    mov x0, x19
    bl __cxa_throw
.p84_4:
.p84_5:
    mov x20, x0
    mov x0, x19
    bl __cxa_free_exception
    mov x0, x20
    bl _Unwind_Resume
.p84_6:
    .cfi_endproc
    .section .gcc_except_table
    .balign 4
.p84_1:
    .byte 255, 255, 1
    .uleb128 .p84_7-.p84_8
.p84_8:
    .uleb128 .p84_0-.p84_0
    .uleb128 .p84_2-.p84_0
    .byte 0, 0
    .uleb128 .p84_2-.p84_0
    .uleb128 .p84_3-.p84_2
    .uleb128 .p84_5-.p84_0
    .byte 0
    .uleb128 .p84_3-.p84_0
    .uleb128 .p84_6-.p84_3
    .byte 0, 0
.p84_7:
    .balign 4

_ZSt21__throw_runtime_errorPKc_throws:
.p85_0:
    .cfi_startproc
    .cfi_personality 156, DW.ref.__gxx_personality_v0
    .cfi_lsda 28, .p85_1
    str x30, [sp, #-32]!
    stp x20, x19, [sp, #16]
    .cfi_def_cfa_offset 32
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w30, -32
    mov x20, x0
    mov w0, #16
    bl __cxa_allocate_exception
    mov x19, x0
.p85_2:
    mov x1, x20
    bl _ZNSt13runtime_errorC2EPKc
.p85_3:
    adrp x1, _ZTISt13runtime_error
    add x1, x1, :lo12:_ZTISt13runtime_error
    adrp x2, _ZNSt13runtime_errorD2Ev
    add x2, x2, :lo12:_ZNSt13runtime_errorD2Ev
    mov x0, x19
    bl __cxa_throw
.p85_4:
.p85_5:
    mov x20, x0
    mov x0, x19
    bl __cxa_free_exception
    mov x0, x20
    bl _Unwind_Resume
.p85_6:
    .cfi_endproc
    .section .gcc_except_table
    .balign 4
.p85_1:
    .byte 255, 255, 1
    .uleb128 .p85_7-.p85_8
.p85_8:
    .uleb128 .p85_0-.p85_0
    .uleb128 .p85_2-.p85_0
    .byte 0, 0
    .uleb128 .p85_2-.p85_0
    .uleb128 .p85_3-.p85_2
    .uleb128 .p85_5-.p85_0
    .byte 0
    .uleb128 .p85_3-.p85_0
    .uleb128 .p85_6-.p85_3
    .byte 0, 0
.p85_7:
    .balign 4

_ZSt19__throw_range_errorPKc_throws:
.p86_0:
    .cfi_startproc
    .cfi_personality 156, DW.ref.__gxx_personality_v0
    .cfi_lsda 28, .p86_1
    str x30, [sp, #-32]!
    stp x20, x19, [sp, #16]
    .cfi_def_cfa_offset 32
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w30, -32
    mov x20, x0
    mov w0, #16
    bl __cxa_allocate_exception
    mov x19, x0
.p86_2:
    mov x1, x20
    bl _ZNSt11range_errorC2EPKc
.p86_3:
    adrp x1, _ZTISt11range_error
    add x1, x1, :lo12:_ZTISt11range_error
    adrp x2, _ZNSt13runtime_errorD2Ev
    add x2, x2, :lo12:_ZNSt13runtime_errorD2Ev
    mov x0, x19
    bl __cxa_throw
.p86_4:
.p86_5:
    mov x20, x0
    mov x0, x19
    bl __cxa_free_exception
    mov x0, x20
    bl _Unwind_Resume
.p86_6:
    .cfi_endproc
    .section .gcc_except_table
    .balign 4
.p86_1:
    .byte 255, 255, 1
    .uleb128 .p86_7-.p86_8
.p86_8:
    .uleb128 .p86_0-.p86_0
    .uleb128 .p86_2-.p86_0
    .byte 0, 0
    .uleb128 .p86_2-.p86_0
    .uleb128 .p86_3-.p86_2
    .uleb128 .p86_5-.p86_0
    .byte 0
    .uleb128 .p86_3-.p86_0
    .uleb128 .p86_6-.p86_3
    .byte 0, 0
.p86_7:
    .balign 4

_ZSt22__throw_overflow_errorPKc_throws:
.p87_0:
    .cfi_startproc
    .cfi_personality 156, DW.ref.__gxx_personality_v0
    .cfi_lsda 28, .p87_1
    str x30, [sp, #-32]!
    stp x20, x19, [sp, #16]
    .cfi_def_cfa_offset 32
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w30, -32
    mov x20, x0
    mov w0, #16
    bl __cxa_allocate_exception
    mov x19, x0
.p87_2:
    mov x1, x20
    bl _ZNSt14overflow_errorC2EPKc
.p87_3:
    adrp x1, _ZTISt14overflow_error
    add x1, x1, :lo12:_ZTISt14overflow_error
    adrp x2, _ZNSt13runtime_errorD2Ev
    add x2, x2, :lo12:_ZNSt13runtime_errorD2Ev
    mov x0, x19
    bl __cxa_throw
.p87_4:
.p87_5:
    mov x20, x0
    mov x0, x19
    bl __cxa_free_exception
    mov x0, x20
    bl _Unwind_Resume
.p87_6:
    .cfi_endproc
    .section .gcc_except_table
    .balign 4
.p87_1:
    .byte 255, 255, 1
    .uleb128 .p87_7-.p87_8
.p87_8:
    .uleb128 .p87_0-.p87_0
    .uleb128 .p87_2-.p87_0
    .byte 0, 0
    .uleb128 .p87_2-.p87_0
    .uleb128 .p87_3-.p87_2
    .uleb128 .p87_5-.p87_0
    .byte 0
    .uleb128 .p87_3-.p87_0
    .uleb128 .p87_6-.p87_3
    .byte 0, 0
.p87_7:
    .balign 4

_ZSt23__throw_underflow_errorPKc_throws:
.p88_0:
    .cfi_startproc
    .cfi_personality 156, DW.ref.__gxx_personality_v0
    .cfi_lsda 28, .p88_1
    str x30, [sp, #-32]!
    stp x20, x19, [sp, #16]
    .cfi_def_cfa_offset 32
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w30, -32
    mov x20, x0
    mov w0, #16
    bl __cxa_allocate_exception
    mov x19, x0
.p88_2:
    mov x1, x20
    bl _ZNSt15underflow_errorC2EPKc
.p88_3:
    adrp x1, _ZTISt15underflow_error
    add x1, x1, :lo12:_ZTISt15underflow_error
    adrp x2, _ZNSt13runtime_errorD2Ev
    add x2, x2, :lo12:_ZNSt13runtime_errorD2Ev
    mov x0, x19
    bl __cxa_throw
.p88_4:
.p88_5:
    mov x20, x0
    mov x0, x19
    bl __cxa_free_exception
    mov x0, x20
    bl _Unwind_Resume
.p88_6:
    .cfi_endproc
    .section .gcc_except_table
    .balign 4
.p88_1:
    .byte 255, 255, 1
    .uleb128 .p88_7-.p88_8
.p88_8:
    .uleb128 .p88_0-.p88_0
    .uleb128 .p88_2-.p88_0
    .byte 0, 0
    .uleb128 .p88_2-.p88_0
    .uleb128 .p88_3-.p88_2
    .uleb128 .p88_5-.p88_0
    .byte 0
    .uleb128 .p88_3-.p88_0
    .uleb128 .p88_6-.p88_3
    .byte 0, 0
.p88_7:
    .balign 4

_ZSt24__throw_out_of_range_fmtPKcz_throws:
.p89_0:
    .cfi_startproc
    .cfi_personality 156, DW.ref.__gxx_personality_v0
    .cfi_lsda 28, .p89_1
    stp x29, x30, [sp, #-32]!
    stp x20, x19, [sp, #16]
    sub sp, sp, #768
    .cfi_def_cfa_offset 800
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w30, -24
    .cfi_offset w29, -32
    mov x9, #-56
    mov x10, sp
    add x11, sp, #136
    movk x9, #65408, lsl #32
    add x10, x10, #128
    stp q0, q1, [sp]
    stp x10, x9, [sp, #240]
    add x9, x11, #56
    add x10, sp, #800
    stp x10, x9, [sp, #224]
    mov x8, x0
    add x0, sp, #256
    ldp q1, q0, [sp, #224]
    stp x1, x2, [sp, #136]
    stp x3, x4, [sp, #152]
    add x3, sp, #192
    mov w1, #512
    mov x2, x8
    stp x5, x6, [sp, #168]
    str x7, [sp, #184]
    stp q2, q3, [sp, #32]
    stp q4, q5, [sp, #64]
    stp q6, q7, [sp, #96]
    stp q1, q0, [sp, #192]
    bl vsnprintf
    mov w0, #16
    bl __cxa_allocate_exception
    mov x19, x0
.p89_2:
    add x1, sp, #256
    bl _ZNSt12out_of_rangeC2EPKc
.p89_3:
    adrp x1, _ZTISt12out_of_range
    add x1, x1, :lo12:_ZTISt12out_of_range
    adrp x2, _ZNSt11logic_errorD2Ev
    add x2, x2, :lo12:_ZNSt11logic_errorD2Ev
    mov x0, x19
    bl __cxa_throw
.p89_4:
.p89_5:
    mov x20, x0
    mov x0, x19
    bl __cxa_free_exception
    mov x0, x20
    bl _Unwind_Resume
.p89_6:
    .cfi_endproc
    .section .gcc_except_table
    .balign 4
.p89_1:
    .byte 255, 255, 1
    .uleb128 .p89_7-.p89_8
.p89_8:
    .uleb128 .p89_0-.p89_0
    .uleb128 .p89_2-.p89_0
    .byte 0, 0
    .uleb128 .p89_2-.p89_0
    .uleb128 .p89_3-.p89_2
    .uleb128 .p89_5-.p89_0
    .byte 0
    .uleb128 .p89_3-.p89_0
    .uleb128 .p89_6-.p89_3
    .byte 0, 0
.p89_7:
    .balign 4

__lasm_new_throws:
.p90_0:
    .cfi_startproc
    .cfi_personality 156, DW.ref.__gxx_personality_v0
    .cfi_lsda 28, .p90_1
    stp x30, x23, [sp, #-48]!
    stp x22, x21, [sp, #16]
    stp x20, x19, [sp, #32]
    .cfi_def_cfa_offset 48
    .cfi_offset w19, -8
    .cfi_offset w20, -16
    .cfi_offset w21, -24
    .cfi_offset w22, -32
    .cfi_offset w23, -40
    .cfi_offset w30, -48
    cmp x0, #0
    mov w19, w2
    mov x20, x1
    cinc x21, x0, eq
    adrp x23, __lasm_no_memory
.p90_2:
    cmp x20, #17
    b.lo .p90_3
    mov x0, x20
    mov x1, x21
    bl aligned_alloc
    b .p90_4
.p90_3:
    mov x0, x21
    bl malloc
.p90_4:
    mov x22, x0
    cbnz x0, .p90_5
    ldr x8, [x23, :lo12:__lasm_no_memory]
    cbz x8, .p90_6
    cbz w19, .p90_7
.p90_8:
    blr x8
.p90_9:
    b .p90_2
.p90_7:
    blr x8
    b .p90_2
.p90_6:
    cbz w19, .p90_10
.p90_5:
    mov x0, x22
    ldp x20, x19, [sp, #32]
    ldp x22, x21, [sp, #16]
    ldp x30, x23, [sp], #48
    ret
.p90_10:
    bl _ZSt17__throw_bad_allocv
.p90_11:
.p90_12:
    cmp w1, #1
    b.ne .p90_13
    bl __cxa_begin_catch
    bl __cxa_end_catch
    b .p90_5
.p90_13:
    bl _Unwind_Resume
.p90_14:
    .cfi_endproc
    .section .rodata
    .balign 8
.p90_15:
    .xword _ZTISt9bad_alloc
    .section .gcc_except_table
    .balign 4
.p90_1:
    .byte 255, 156
    .uleb128 .p90_16-.p90_17
.p90_17:
    .byte 1
    .uleb128 .p90_18-.p90_19
.p90_19:
    .uleb128 .p90_8-.p90_0
    .uleb128 .p90_9-.p90_8
    .uleb128 .p90_12-.p90_0
    .byte 3
    .uleb128 .p90_9-.p90_0
    .uleb128 .p90_14-.p90_9
    .byte 0, 0
.p90_18:
    .byte 0, 0, 1, 125
.p90_20:
    .xword .p90_15-.p90_20
.p90_16:
    .balign 4

_ZNSt9exceptionD1Ev:
    b _ZNSt9exceptionD2Ev

_ZNSt13bad_exceptionD2Ev:
    b _ZNSt9exceptionD2Ev

_ZNSt13bad_exceptionD1Ev:
    b _ZNSt9exceptionD2Ev

_ZNSt9bad_allocD2Ev:
    b _ZNSt9exceptionD2Ev

_ZNSt9bad_allocD1Ev:
    b _ZNSt9exceptionD2Ev

_ZNSt20bad_array_new_lengthD2Ev:
    b _ZNSt9exceptionD2Ev

_ZNSt20bad_array_new_lengthD1Ev:
    b _ZNSt9exceptionD2Ev

_ZNSt8bad_castD2Ev:
    b _ZNSt9exceptionD2Ev

_ZNSt8bad_castD1Ev:
    b _ZNSt9exceptionD2Ev

_ZNSt10bad_typeidD2Ev:
    b _ZNSt9exceptionD2Ev

_ZNSt10bad_typeidD1Ev:
    b _ZNSt9exceptionD2Ev

_ZNSt17bad_function_callD2Ev:
    b _ZNSt9exceptionD2Ev

_ZNSt17bad_function_callD1Ev:
    b _ZNSt9exceptionD2Ev

_ZNSt16nested_exceptionD1Ev:
    b _ZNSt16nested_exceptionD2Ev

_ZNSt15__exception_ptr13exception_ptrC1EPv:
    b _ZNSt15__exception_ptr13exception_ptrC2EPv

_ZNSt12__cow_stringC1EPKcm:
    b _ZNSt12__cow_stringC2EPKcm

_ZNSt12__cow_stringC1ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    b _ZNSt12__cow_stringC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE

_ZNSt12__cow_stringC1Ev:
    b _ZNSt12__cow_stringC2Ev

_ZNSt12__cow_stringC1ERKS_:
    b _ZNSt12__cow_stringC2ERKS_

_ZNSt12__cow_stringC1EOS_:
    b _ZNSt12__cow_stringC2EOS_

_ZNSt12__cow_stringD1Ev:
    b _ZNSt12__cow_stringD2Ev

_ZNSt11logic_errorC1ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    b _ZNSt11logic_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE

_ZNSt11logic_errorC1EPKc:
    b _ZNSt11logic_errorC2EPKc

_ZNSt11logic_errorC1ERKS_:
    b _ZNSt11logic_errorC2ERKS_

_ZNSt11logic_errorC1EOS_:
    b _ZNSt11logic_errorC2EOS_

_ZNSt11logic_errorD1Ev:
    b _ZNSt11logic_errorD2Ev

_ZNSt13runtime_errorC1ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    b _ZNSt13runtime_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE

_ZNSt13runtime_errorC1EPKc:
    b _ZNSt13runtime_errorC2EPKc

_ZNSt13runtime_errorC1ERKS_:
    b _ZNSt13runtime_errorC2ERKS_

_ZNSt13runtime_errorC1EOS_:
    b _ZNSt13runtime_errorC2EOS_

_ZNSt13runtime_errorD1Ev:
    b _ZNSt13runtime_errorD2Ev

_ZNSt12domain_errorC1ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    b _ZNSt12domain_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE

_ZNSt12domain_errorC1EPKc:
    b _ZNSt12domain_errorC2EPKc

_ZNSt12domain_errorD2Ev:
    b _ZNSt11logic_errorD2Ev

_ZNSt12domain_errorD1Ev:
    b _ZNSt11logic_errorD2Ev

_ZNSt16invalid_argumentC1ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    b _ZNSt16invalid_argumentC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE

_ZNSt16invalid_argumentC1EPKc:
    b _ZNSt16invalid_argumentC2EPKc

_ZNSt16invalid_argumentD2Ev:
    b _ZNSt11logic_errorD2Ev

_ZNSt16invalid_argumentD1Ev:
    b _ZNSt11logic_errorD2Ev

_ZNSt12length_errorC1ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    b _ZNSt12length_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE

_ZNSt12length_errorC1EPKc:
    b _ZNSt12length_errorC2EPKc

_ZNSt12length_errorD2Ev:
    b _ZNSt11logic_errorD2Ev

_ZNSt12length_errorD1Ev:
    b _ZNSt11logic_errorD2Ev

_ZNSt12out_of_rangeC1ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    b _ZNSt12out_of_rangeC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE

_ZNSt12out_of_rangeC1EPKc:
    b _ZNSt12out_of_rangeC2EPKc

_ZNSt12out_of_rangeD2Ev:
    b _ZNSt11logic_errorD2Ev

_ZNSt12out_of_rangeD1Ev:
    b _ZNSt11logic_errorD2Ev

_ZNSt11range_errorC1ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    b _ZNSt11range_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE

_ZNSt11range_errorC1EPKc:
    b _ZNSt11range_errorC2EPKc

_ZNSt11range_errorD2Ev:
    b _ZNSt13runtime_errorD2Ev

_ZNSt11range_errorD1Ev:
    b _ZNSt13runtime_errorD2Ev

_ZNSt14overflow_errorC1ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    b _ZNSt14overflow_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE

_ZNSt14overflow_errorC1EPKc:
    b _ZNSt14overflow_errorC2EPKc

_ZNSt14overflow_errorD2Ev:
    b _ZNSt13runtime_errorD2Ev

_ZNSt14overflow_errorD1Ev:
    b _ZNSt13runtime_errorD2Ev

_ZNSt15underflow_errorC1ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    b _ZNSt15underflow_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE

_ZNSt15underflow_errorC1EPKc:
    b _ZNSt15underflow_errorC2EPKc

_ZNSt15underflow_errorD2Ev:
    b _ZNSt13runtime_errorD2Ev

_ZNSt15underflow_errorD1Ev:
    b _ZNSt13runtime_errorD2Ev

_ZTVSt16nested_exception:
    .xword 0, _ZTISt16nested_exception, _ZNSt16nested_exceptionD2Ev, _ZNSt16nested_exceptionD0Ev
    .balign 4

_ZTVSt11logic_error:
    .xword 0, _ZTISt11logic_error, _ZNSt11logic_errorD2Ev, _ZNSt11logic_errorD0Ev, _ZNKSt11logic_error4whatEv
    .balign 4

_ZTVSt13runtime_error:
    .xword 0, _ZTISt13runtime_error, _ZNSt13runtime_errorD2Ev, _ZNSt13runtime_errorD0Ev, _ZNKSt13runtime_error4whatEv
    .balign 4

_ZTVSt12domain_error:
    .xword 0, _ZTISt12domain_error, _ZNSt11logic_errorD2Ev, _ZNSt12domain_errorD0Ev, _ZNKSt11logic_error4whatEv
    .balign 4

_ZTVSt16invalid_argument:
    .xword 0, _ZTISt16invalid_argument, _ZNSt11logic_errorD2Ev, _ZNSt16invalid_argumentD0Ev, _ZNKSt11logic_error4whatEv
    .balign 4

_ZTVSt12length_error:
    .xword 0, _ZTISt12length_error, _ZNSt11logic_errorD2Ev, _ZNSt12length_errorD0Ev, _ZNKSt11logic_error4whatEv
    .balign 4

_ZTVSt12out_of_range:
    .xword 0, _ZTISt12out_of_range, _ZNSt11logic_errorD2Ev, _ZNSt12out_of_rangeD0Ev, _ZNKSt11logic_error4whatEv
    .balign 4

_ZTVSt11range_error:
    .xword 0, _ZTISt11range_error, _ZNSt13runtime_errorD2Ev, _ZNSt11range_errorD0Ev, _ZNKSt13runtime_error4whatEv
    .balign 4

_ZTVSt14overflow_error:
    .xword 0, _ZTISt14overflow_error, _ZNSt13runtime_errorD2Ev, _ZNSt14overflow_errorD0Ev, _ZNKSt13runtime_error4whatEv
    .balign 4

_ZTVSt15underflow_error:
    .xword 0, _ZTISt15underflow_error, _ZNSt13runtime_errorD2Ev, _ZNSt15underflow_errorD0Ev, _ZNKSt13runtime_error4whatEv
    .balign 4

_ZTSSt8bad_cast:
    .asciz "St8bad_cast"
    .balign 4

_ZTSSt9exception:
    .asciz "St9exception"
    .balign 4

_ZTISt9exception:
    .xword _ZTVN10__cxxabiv117__class_type_infoE+16, _ZTSSt9exception
    .balign 4

_ZTISt8bad_cast:
    .xword _ZTVN10__cxxabiv120__si_class_type_infoE+16, _ZTSSt8bad_cast, _ZTISt9exception
    .balign 4

_ZTSSt10bad_typeid:
    .asciz "St10bad_typeid"
    .balign 4

_ZTISt10bad_typeid:
    .xword _ZTVN10__cxxabiv120__si_class_type_infoE+16, _ZTSSt10bad_typeid, _ZTISt9exception
    .balign 4

_ZTSSt20bad_array_new_length:
    .asciz "St20bad_array_new_length"
    .balign 4

_ZTSSt9bad_alloc:
    .asciz "St9bad_alloc"
    .balign 4

_ZTISt9bad_alloc:
    .xword _ZTVN10__cxxabiv120__si_class_type_infoE+16, _ZTSSt9bad_alloc, _ZTISt9exception
    .balign 4

_ZTISt20bad_array_new_length:
    .xword _ZTVN10__cxxabiv120__si_class_type_infoE+16, _ZTSSt20bad_array_new_length, _ZTISt9bad_alloc
    .balign 4

_ZTSSt13bad_exception:
    .asciz "St13bad_exception"
    .balign 4

_ZTISt13bad_exception:
    .xword _ZTVN10__cxxabiv120__si_class_type_infoE+16, _ZTSSt13bad_exception, _ZTISt9exception
    .balign 4

_ZTSSt17bad_function_call:
    .asciz "St17bad_function_call"
    .balign 4

_ZTISt17bad_function_call:
    .xword _ZTVN10__cxxabiv120__si_class_type_infoE+16, _ZTSSt17bad_function_call, _ZTISt9exception
    .balign 4

_ZTSSt12length_error:
    .asciz "St12length_error"
    .balign 4

_ZTSSt11logic_error:
    .asciz "St11logic_error"
    .balign 4

_ZTISt11logic_error:
    .xword _ZTVN10__cxxabiv120__si_class_type_infoE+16, _ZTSSt11logic_error, _ZTISt9exception
    .balign 4

_ZTISt12length_error:
    .xword _ZTVN10__cxxabiv120__si_class_type_infoE+16, _ZTSSt12length_error, _ZTISt11logic_error
    .balign 4

_ZTSSt12out_of_range:
    .asciz "St12out_of_range"
    .balign 4

_ZTISt12out_of_range:
    .xword _ZTVN10__cxxabiv120__si_class_type_infoE+16, _ZTSSt12out_of_range, _ZTISt11logic_error
    .balign 4

_ZTSSt12domain_error:
    .asciz "St12domain_error"
    .balign 4

_ZTISt12domain_error:
    .xword _ZTVN10__cxxabiv120__si_class_type_infoE+16, _ZTSSt12domain_error, _ZTISt11logic_error
    .balign 4

_ZTSSt16invalid_argument:
    .asciz "St16invalid_argument"
    .balign 4

_ZTISt16invalid_argument:
    .xword _ZTVN10__cxxabiv120__si_class_type_infoE+16, _ZTSSt16invalid_argument, _ZTISt11logic_error
    .balign 4

_ZTSSt13runtime_error:
    .asciz "St13runtime_error"
    .balign 4

_ZTISt13runtime_error:
    .xword _ZTVN10__cxxabiv120__si_class_type_infoE+16, _ZTSSt13runtime_error, _ZTISt9exception
    .balign 4

_ZTSSt11range_error:
    .asciz "St11range_error"
    .balign 4

_ZTISt11range_error:
    .xword _ZTVN10__cxxabiv120__si_class_type_infoE+16, _ZTSSt11range_error, _ZTISt13runtime_error
    .balign 4

_ZTSSt14overflow_error:
    .asciz "St14overflow_error"
    .balign 4

_ZTISt14overflow_error:
    .xword _ZTVN10__cxxabiv120__si_class_type_infoE+16, _ZTSSt14overflow_error, _ZTISt13runtime_error
    .balign 4

_ZTSSt15underflow_error:
    .asciz "St15underflow_error"
    .balign 4

_ZTISt15underflow_error:
    .xword _ZTVN10__cxxabiv120__si_class_type_infoE+16, _ZTSSt15underflow_error, _ZTISt13runtime_error
    .balign 4

_ZTVSt9exception:
    .xword 0, _ZTISt9exception, _ZNSt9exceptionD2Ev, _ZNSt9exceptionD0Ev, _ZNKSt9exception4whatEv
    .balign 4

_ZTVSt13bad_exception:
    .xword 0, _ZTISt13bad_exception, _ZNSt9exceptionD2Ev, _ZNSt13bad_exceptionD0Ev, _ZNKSt13bad_exception4whatEv
    .balign 4

_ZTVSt8bad_cast:
    .xword 0, _ZTISt8bad_cast, _ZNSt9exceptionD2Ev, _ZNSt8bad_castD0Ev, _ZNKSt8bad_cast4whatEv
    .balign 4

_ZTVSt10bad_typeid:
    .xword 0, _ZTISt10bad_typeid, _ZNSt9exceptionD2Ev, _ZNSt10bad_typeidD0Ev, _ZNKSt10bad_typeid4whatEv
    .balign 4

_ZTVSt9bad_alloc:
    .xword 0, _ZTISt9bad_alloc, _ZNSt9exceptionD2Ev, _ZNSt9bad_allocD0Ev, _ZNKSt9bad_alloc4whatEv
    .balign 4

_ZTVSt20bad_array_new_length:
    .xword 0, _ZTISt20bad_array_new_length, _ZNSt9exceptionD2Ev, _ZNSt20bad_array_new_lengthD0Ev, _ZNKSt20bad_array_new_length4whatEv
    .balign 4

_ZTSSt16nested_exception:
    .asciz "St16nested_exception"
    .balign 4

_ZTISt16nested_exception:
    .xword _ZTVN10__cxxabiv117__class_type_infoE+16, _ZTSSt16nested_exception
    .balign 4

_ZTVSt17bad_function_call:
    .xword 0, _ZTISt17bad_function_call, _ZNSt9exceptionD2Ev, _ZNSt17bad_function_callD0Ev, _ZNKSt17bad_function_call4whatEv
    .balign 4

DW.ref.__gxx_personality_v0:
    .xword __gxx_personality_v0
    .balign 4
