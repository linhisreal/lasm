@ Written by tools/prelude/build.py from the C files beside it.

_ZNSt9exceptionD2Ev:
    .fnstart
    bx lr
.p0_0:
    .cantunwind
    .fnend

_ZNSt9exceptionD0Ev:
    .fnstart
    b _ZdlPv
.p1_0:
    .cantunwind
    .fnend

_ZNKSt9exception4whatEv:
    .fnstart
    movw r0, :lower16:.p2_0
    movt r0, :upper16:.p2_0
    bx lr
.p2_1:
    .cantunwind
    .fnend
    .section .rodata
.p2_0:
    .asciz "std::exception"
    .balign 4

_ZNSt13bad_exceptionD0Ev:
    .fnstart
    b _ZdlPv
.p3_0:
    .cantunwind
    .fnend

_ZNKSt13bad_exception4whatEv:
    .fnstart
    movw r0, :lower16:.p4_0
    movt r0, :upper16:.p4_0
    bx lr
.p4_1:
    .cantunwind
    .fnend
    .section .rodata
.p4_0:
    .asciz "std::bad_exception"
    .balign 4

_ZNSt9bad_allocD0Ev:
    .fnstart
    b _ZdlPv
.p5_0:
    .cantunwind
    .fnend

_ZNKSt9bad_alloc4whatEv:
    .fnstart
    movw r0, :lower16:.p6_0
    movt r0, :upper16:.p6_0
    bx lr
.p6_1:
    .cantunwind
    .fnend
    .section .rodata
.p6_0:
    .asciz "std::bad_alloc"
    .balign 4

_ZNSt20bad_array_new_lengthD0Ev:
    .fnstart
    b _ZdlPv
.p7_0:
    .cantunwind
    .fnend

_ZNKSt20bad_array_new_length4whatEv:
    .fnstart
    movw r0, :lower16:.p8_0
    movt r0, :upper16:.p8_0
    bx lr
.p8_1:
    .cantunwind
    .fnend
    .section .rodata
.p8_0:
    .asciz "std::bad_array_new_length"
    .balign 4

_ZNSt8bad_castD0Ev:
    .fnstart
    b _ZdlPv
.p9_0:
    .cantunwind
    .fnend

_ZNKSt8bad_cast4whatEv:
    .fnstart
    movw r0, :lower16:.p10_0
    movt r0, :upper16:.p10_0
    bx lr
.p10_1:
    .cantunwind
    .fnend
    .section .rodata
.p10_0:
    .asciz "std::bad_cast"
    .balign 4

_ZNSt10bad_typeidD0Ev:
    .fnstart
    b _ZdlPv
.p11_0:
    .cantunwind
    .fnend

_ZNKSt10bad_typeid4whatEv:
    .fnstart
    movw r0, :lower16:.p12_0
    movt r0, :upper16:.p12_0
    bx lr
.p12_1:
    .cantunwind
    .fnend
    .section .rodata
.p12_0:
    .asciz "std::bad_typeid"
    .balign 4

_ZNSt17bad_function_callD0Ev:
    .fnstart
    b _ZdlPv
.p13_0:
    .cantunwind
    .fnend

_ZNKSt17bad_function_call4whatEv:
    .fnstart
    movw r0, :lower16:.p14_0
    movt r0, :upper16:.p14_0
    bx lr
.p14_1:
    .cantunwind
    .fnend
    .section .rodata
.p14_0:
    .asciz "bad_function_call"
    .balign 4

_ZNSt16nested_exceptionD2Ev:
    .fnstart
    .save {r4, lr}
    push {r4, lr}
    mov r4, r0
    ldr r2, [r0, #4]!
    movw r1, :lower16:_ZTVSt16nested_exception
    movt r1, :upper16:_ZTVSt16nested_exception
    cmp r2, #0
    add r1, r1, #8
    str r1, [r4]
    blne _ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
    mov r0, r4
    pop {r4, pc}
.p15_0:
    .cantunwind
    .fnend

_ZNSt16nested_exceptionD0Ev:
    .fnstart
    .save {r4, lr}
    push {r4, lr}
    mov r4, r0
    ldr r2, [r0, #4]!
    movw r1, :lower16:_ZTVSt16nested_exception
    movt r1, :upper16:_ZTVSt16nested_exception
    cmp r2, #0
    add r1, r1, #8
    str r1, [r4]
    blne _ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
    mov r0, r4
    pop {r4, lr}
    b _ZdlPv
.p16_0:
    .cantunwind
    .fnend

_ZNSt15__exception_ptr13exception_ptrC2EPv:
    .fnstart
    .save {r4, lr}
    push {r4, lr}
    mov r4, r0
    str r1, [r0]
    bl _ZNSt15__exception_ptr13exception_ptr9_M_addrefEv
    mov r0, r4
    pop {r4, pc}
.p17_0:
    .cantunwind
    .fnend

_ZNSt15__exception_ptr13exception_ptr9_M_addrefEv:
.p18_0:
    .fnstart
    .save {r11, lr}
    push {r11, lr}
    ldr r0, [r0]
    cmp r0, #0
    popeq {r11, pc}
.p18_1:
.p18_2:
    bl __lasm_share
.p18_3:
    pop {r11, pc}
.p18_4:
.p18_5:
    bl __clang_call_terminate
.p18_6:
    .personality __gxx_personality_v0
    .handlerdata
.p18_7:
    .byte 255
    .byte 0
    .uleb128 .p18_8-.p18_9
.p18_9:
    .byte 1
    .uleb128 .p18_10-.p18_11
.p18_11:
    .uleb128 .p18_2-.p18_0
    .uleb128 .p18_3-.p18_2
    .uleb128 .p18_5-.p18_0
    .byte 1
.p18_10:
    .byte 1
    .byte 0
    .long 0
.p18_8:
    .fnend

__clang_call_terminate:
    .fnstart
    bl __cxa_begin_catch
    bl _ZSt9terminatev
.p19_0:
    .cantunwind
    .fnend

_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv:
.p20_0:
    .fnstart
    .save {r4, lr}
    push {r4, lr}
    mov r4, r0
    ldr r0, [r0]
    cmp r0, #0
    beq .p20_1
.p20_2:
    bl __lasm_unshare
.p20_3:
.p20_1:
    mov r0, #0
    str r0, [r4]
    pop {r4, pc}
.p20_4:
.p20_5:
    bl __clang_call_terminate
.p20_6:
    .personality __gxx_personality_v0
    .handlerdata
.p20_7:
    .byte 255
    .byte 0
    .uleb128 .p20_8-.p20_9
.p20_9:
    .byte 1
    .uleb128 .p20_10-.p20_11
.p20_11:
    .uleb128 .p20_2-.p20_0
    .uleb128 .p20_3-.p20_2
    .uleb128 .p20_5-.p20_0
    .byte 1
.p20_10:
    .byte 1
    .byte 0
    .long 0
.p20_8:
    .fnend

_ZNKSt15__exception_ptr13exception_ptr6_M_getEv:
    .fnstart
    ldr r0, [r0]
    bx lr
.p21_0:
    .cantunwind
    .fnend

_ZNKSt15__exception_ptr13exception_ptr20__cxa_exception_typeEv:
.p22_0:
    .fnstart
    .save {r11, lr}
    push {r11, lr}
    ldr r0, [r0]
    cmp r0, #0
    beq .p22_1
.p22_2:
    bl __lasm_type_of
.p22_3:
    pop {r11, pc}
.p22_1:
    mov r0, #0
    pop {r11, pc}
.p22_4:
.p22_5:
    bl __clang_call_terminate
.p22_6:
    .personality __gxx_personality_v0
    .handlerdata
.p22_7:
    .byte 255
    .byte 0
    .uleb128 .p22_8-.p22_9
.p22_9:
    .byte 1
    .uleb128 .p22_10-.p22_11
.p22_11:
    .uleb128 .p22_2-.p22_0
    .uleb128 .p22_3-.p22_2
    .uleb128 .p22_5-.p22_0
    .byte 1
.p22_10:
    .byte 1
    .byte 0
    .long 0
.p22_8:
    .fnend

_ZSt17current_exceptionv:
.p23_0:
    .fnstart
    .save {r4, lr}
    push {r4, lr}
    mov r4, r0
    mov r0, #0
    str r0, [r4]
.p23_1:
    bl __lasm_current
.p23_2:
    str r0, [r4]
    pop {r4, pc}
.p23_3:
.p23_4:
    bl __clang_call_terminate
.p23_5:
    .personality __gxx_personality_v0
    .handlerdata
.p23_6:
    .byte 255
    .byte 0
    .uleb128 .p23_7-.p23_8
.p23_8:
    .byte 1
    .uleb128 .p23_9-.p23_10
.p23_10:
    .uleb128 .p23_1-.p23_0
    .uleb128 .p23_2-.p23_1
    .uleb128 .p23_4-.p23_0
    .byte 1
.p23_9:
    .byte 1
    .byte 0
    .long 0
.p23_7:
    .fnend

_ZNSt12__cow_stringC2EPKcj:
    .fnstart
    .save {r4, r5, r6, r7, r11, lr}
    push {r4, r5, r6, r7, r11, lr}
    mov r6, r0
    add r0, r2, #5
    mov r4, r2
    mov r5, r1
    bl _Znwj
    mov r7, r0
    mov r0, #1
    str r0, [r7], #4
    mov r1, r5
    mov r2, r4
    mov r0, r7
    bl memcpy
    mov r0, #0
    str r7, [r6]
    strb r0, [r7, r4]
    mov r0, r6
    pop {r4, r5, r6, r7, r11, pc}
.p24_0:
    .fnend

_ZNSt12__cow_stringC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    .fnstart
    .save {r4, r5, r6, r7, r11, lr}
    push {r4, r5, r6, r7, r11, lr}
    mov r4, r0
    ldrd r6, r7, [r1]
    add r0, r7, #5
    bl _Znwj
    mov r5, r0
    mov r0, #1
    str r0, [r5], #4
    mov r1, r6
    mov r2, r7
    mov r0, r5
    bl memcpy
    mov r0, #0
    str r5, [r4]
    strb r0, [r5, r7]
    mov r0, r4
    pop {r4, r5, r6, r7, r11, pc}
.p25_0:
    .fnend

_ZNSt12__cow_stringC2Ev:
    .fnstart
    .save {r4, r5, r6, r7, r11, lr}
    push {r4, r5, r6, r7, r11, lr}
    mov r4, r0
    mov r0, #5
    bl _Znwj
    mov r5, r0
    add r6, r5, #4
    movw r1, :lower16:.p26_0
    mov r0, #1
    str r0, [r5]
    movt r1, :upper16:.p26_0
    mov r0, r6
    mov r2, #0
    mov r7, #0
    bl memcpy
    mov r0, r4
    strb r7, [r5, #4]
    str r6, [r4]
    pop {r4, r5, r6, r7, r11, pc}
.p26_1:
    .fnend
    .section .rodata
.p26_0:
    .zero 1
    .balign 4

_ZNSt12__cow_stringC2ERKS_:
    .fnstart
    ldr r1, [r1]
    str r1, [r0]
    ldr r2, [r1, #-4]
    add r2, r2, #1
    str r2, [r1, #-4]
    bx lr
.p27_0:
    .cantunwind
    .fnend

_ZNSt12__cow_stringaSERKS_:
    .fnstart
    .save {r4, r5, r11, lr}
    push {r4, r5, r11, lr}
    mov r4, r0
    ldr r0, [r1]
    mov r5, r1
    ldr r1, [r0, #-4]
    add r1, r1, #1
    str r1, [r0, #-4]
    ldr r0, [r4]
    ldr r1, [r0, #-4]!
    subs r1, r1, #1
    str r1, [r0]
    bne .p28_0
    bl _ZdlPv
.p28_0:
    ldr r0, [r5]
    str r0, [r4]
    mov r0, r4
    pop {r4, r5, r11, pc}
.p28_1:
    .cantunwind
    .fnend

_ZNSt12__cow_stringC2EOS_:
    .fnstart
    ldr r1, [r1]
    str r1, [r0]
    ldr r2, [r1, #-4]
    add r2, r2, #1
    str r2, [r1, #-4]
    bx lr
.p29_0:
    .cantunwind
    .fnend

_ZNSt12__cow_stringaSEOS_:
    .fnstart
    b _ZNSt12__cow_stringaSERKS_
.p30_0:
    .cantunwind
    .fnend

_ZNSt12__cow_stringD2Ev:
    .fnstart
    .save {r4, lr}
    push {r4, lr}
    mov r4, r0
    ldr r0, [r0]
    ldr r1, [r0, #-4]!
    subs r1, r1, #1
    str r1, [r0]
    bne .p31_0
    bl _ZdlPv
.p31_0:
    mov r0, r4
    pop {r4, pc}
.p31_1:
    .cantunwind
    .fnend

_ZNSt11logic_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    .fnstart
    .save {r4, r5, r6, r7, r11, lr}
    push {r4, r5, r6, r7, r11, lr}
    mov r4, r0
    movw r0, :lower16:_ZTVSt11logic_error
    movt r0, :upper16:_ZTVSt11logic_error
    add r0, r0, #8
    str r0, [r4]
    ldrd r6, r7, [r1]
    add r0, r7, #5
    bl _Znwj
    mov r5, r0
    mov r0, #1
    str r0, [r5], #4
    mov r1, r6
    mov r2, r7
    mov r0, r5
    bl memcpy
    mov r0, #0
    str r5, [r4, #4]
    strb r0, [r5, r7]
    mov r0, r4
    pop {r4, r5, r6, r7, r11, pc}
.p32_0:
    .fnend

_ZNSt11logic_errorC2EPKc:
    .fnstart
    .save {r4, r5, r6, r7, r11, lr}
    push {r4, r5, r6, r7, r11, lr}
    mov r5, r0
    movw r0, :lower16:_ZTVSt11logic_error
    movt r0, :upper16:_ZTVSt11logic_error
    mov r4, r1
    add r0, r0, #8
    str r0, [r5]
    mov r0, r1
    bl strlen
    mov r6, r0
    add r0, r0, #5
    bl _Znwj
    mov r7, r0
    mov r0, #1
    str r0, [r7], #4
    mov r1, r4
    mov r2, r6
    mov r0, r7
    bl memcpy
    mov r0, #0
    str r7, [r5, #4]
    strb r0, [r7, r6]
    mov r0, r5
    pop {r4, r5, r6, r7, r11, pc}
.p33_0:
    .fnend

_ZNSt11logic_errorC2ERKS_:
    .fnstart
    movw r2, :lower16:_ZTVSt11logic_error
    movt r2, :upper16:_ZTVSt11logic_error
    add r2, r2, #8
    str r2, [r0]
    ldr r1, [r1, #4]
    str r1, [r0, #4]
    ldr r2, [r1, #-4]
    add r2, r2, #1
    str r2, [r1, #-4]
    bx lr
.p34_0:
    .cantunwind
    .fnend

_ZNSt11logic_errorC2EOS_:
    .fnstart
    movw r2, :lower16:_ZTVSt11logic_error
    movt r2, :upper16:_ZTVSt11logic_error
    add r2, r2, #8
    str r2, [r0]
    ldr r1, [r1, #4]
    str r1, [r0, #4]
    ldr r2, [r1, #-4]
    add r2, r2, #1
    str r2, [r1, #-4]
    bx lr
.p35_0:
    .cantunwind
    .fnend

_ZNSt11logic_erroraSERKS_:
    .fnstart
    .save {r4, lr}
    push {r4, lr}
    mov r4, r0
    add r0, r0, #4
    add r1, r1, #4
    bl _ZNSt12__cow_stringaSERKS_
    mov r0, r4
    pop {r4, pc}
.p36_0:
    .cantunwind
    .fnend

_ZNSt11logic_erroraSEOS_:
    .fnstart
    .save {r4, lr}
    push {r4, lr}
    mov r4, r0
    add r0, r0, #4
    add r1, r1, #4
    bl _ZNSt12__cow_stringaSERKS_
    mov r0, r4
    pop {r4, pc}
.p37_0:
    .cantunwind
    .fnend

_ZNSt11logic_errorD2Ev:
    .fnstart
    .save {r4, lr}
    push {r4, lr}
    movw r1, :lower16:_ZTVSt11logic_error
    mov r4, r0
    ldr r0, [r0, #4]
    movt r1, :upper16:_ZTVSt11logic_error
    add r1, r1, #8
    str r1, [r4]
    ldr r1, [r0, #-4]!
    subs r1, r1, #1
    str r1, [r0]
    bne .p38_0
    bl _ZdlPv
.p38_0:
    mov r0, r4
    pop {r4, pc}
.p38_1:
    .cantunwind
    .fnend

_ZNSt11logic_errorD0Ev:
    .fnstart
    .save {r4, lr}
    push {r4, lr}
    movw r1, :lower16:_ZTVSt11logic_error
    mov r4, r0
    ldr r0, [r0, #4]
    movt r1, :upper16:_ZTVSt11logic_error
    add r1, r1, #8
    str r1, [r4]
    ldr r1, [r0, #-4]!
    subs r1, r1, #1
    str r1, [r0]
    bne .p39_0
    bl _ZdlPv
.p39_0:
    mov r0, r4
    pop {r4, lr}
    b _ZdlPv
.p39_1:
    .cantunwind
    .fnend

_ZNKSt11logic_error4whatEv:
    .fnstart
    ldr r0, [r0, #4]
    bx lr
.p40_0:
    .cantunwind
    .fnend

_ZNSt13runtime_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    .fnstart
    .save {r4, r5, r6, r7, r11, lr}
    push {r4, r5, r6, r7, r11, lr}
    mov r4, r0
    movw r0, :lower16:_ZTVSt13runtime_error
    movt r0, :upper16:_ZTVSt13runtime_error
    add r0, r0, #8
    str r0, [r4]
    ldrd r6, r7, [r1]
    add r0, r7, #5
    bl _Znwj
    mov r5, r0
    mov r0, #1
    str r0, [r5], #4
    mov r1, r6
    mov r2, r7
    mov r0, r5
    bl memcpy
    mov r0, #0
    str r5, [r4, #4]
    strb r0, [r5, r7]
    mov r0, r4
    pop {r4, r5, r6, r7, r11, pc}
.p41_0:
    .fnend

_ZNSt13runtime_errorC2EPKc:
    .fnstart
    .save {r4, r5, r6, r7, r11, lr}
    push {r4, r5, r6, r7, r11, lr}
    mov r5, r0
    movw r0, :lower16:_ZTVSt13runtime_error
    movt r0, :upper16:_ZTVSt13runtime_error
    mov r4, r1
    add r0, r0, #8
    str r0, [r5]
    mov r0, r1
    bl strlen
    mov r6, r0
    add r0, r0, #5
    bl _Znwj
    mov r7, r0
    mov r0, #1
    str r0, [r7], #4
    mov r1, r4
    mov r2, r6
    mov r0, r7
    bl memcpy
    mov r0, #0
    str r7, [r5, #4]
    strb r0, [r7, r6]
    mov r0, r5
    pop {r4, r5, r6, r7, r11, pc}
.p42_0:
    .fnend

_ZNSt13runtime_errorC2ERKS_:
    .fnstart
    movw r2, :lower16:_ZTVSt13runtime_error
    movt r2, :upper16:_ZTVSt13runtime_error
    add r2, r2, #8
    str r2, [r0]
    ldr r1, [r1, #4]
    str r1, [r0, #4]
    ldr r2, [r1, #-4]
    add r2, r2, #1
    str r2, [r1, #-4]
    bx lr
.p43_0:
    .cantunwind
    .fnend

_ZNSt13runtime_errorC2EOS_:
    .fnstart
    movw r2, :lower16:_ZTVSt13runtime_error
    movt r2, :upper16:_ZTVSt13runtime_error
    add r2, r2, #8
    str r2, [r0]
    ldr r1, [r1, #4]
    str r1, [r0, #4]
    ldr r2, [r1, #-4]
    add r2, r2, #1
    str r2, [r1, #-4]
    bx lr
.p44_0:
    .cantunwind
    .fnend

_ZNSt13runtime_erroraSERKS_:
    .fnstart
    .save {r4, lr}
    push {r4, lr}
    mov r4, r0
    add r0, r0, #4
    add r1, r1, #4
    bl _ZNSt12__cow_stringaSERKS_
    mov r0, r4
    pop {r4, pc}
.p45_0:
    .cantunwind
    .fnend

_ZNSt13runtime_erroraSEOS_:
    .fnstart
    .save {r4, lr}
    push {r4, lr}
    mov r4, r0
    add r0, r0, #4
    add r1, r1, #4
    bl _ZNSt12__cow_stringaSERKS_
    mov r0, r4
    pop {r4, pc}
.p46_0:
    .cantunwind
    .fnend

_ZNSt13runtime_errorD2Ev:
    .fnstart
    .save {r4, lr}
    push {r4, lr}
    movw r1, :lower16:_ZTVSt13runtime_error
    mov r4, r0
    ldr r0, [r0, #4]
    movt r1, :upper16:_ZTVSt13runtime_error
    add r1, r1, #8
    str r1, [r4]
    ldr r1, [r0, #-4]!
    subs r1, r1, #1
    str r1, [r0]
    bne .p47_0
    bl _ZdlPv
.p47_0:
    mov r0, r4
    pop {r4, pc}
.p47_1:
    .cantunwind
    .fnend

_ZNSt13runtime_errorD0Ev:
    .fnstart
    .save {r4, lr}
    push {r4, lr}
    movw r1, :lower16:_ZTVSt13runtime_error
    mov r4, r0
    ldr r0, [r0, #4]
    movt r1, :upper16:_ZTVSt13runtime_error
    add r1, r1, #8
    str r1, [r4]
    ldr r1, [r0, #-4]!
    subs r1, r1, #1
    str r1, [r0]
    bne .p48_0
    bl _ZdlPv
.p48_0:
    mov r0, r4
    pop {r4, lr}
    b _ZdlPv
.p48_1:
    .cantunwind
    .fnend

_ZNKSt13runtime_error4whatEv:
    .fnstart
    ldr r0, [r0, #4]
    bx lr
.p49_0:
    .cantunwind
    .fnend

_ZNSt12domain_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    .fnstart
    .save {r11, lr}
    push {r11, lr}
    bl _ZNSt11logic_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
    movw r1, :lower16:_ZTVSt12domain_error
    movt r1, :upper16:_ZTVSt12domain_error
    add r1, r1, #8
    str r1, [r0]
    pop {r11, pc}
.p50_0:
    .fnend

_ZNSt12domain_errorC2EPKc:
    .fnstart
    .save {r11, lr}
    push {r11, lr}
    bl _ZNSt11logic_errorC2EPKc
    movw r1, :lower16:_ZTVSt12domain_error
    movt r1, :upper16:_ZTVSt12domain_error
    add r1, r1, #8
    str r1, [r0]
    pop {r11, pc}
.p51_0:
    .fnend

_ZNSt12domain_errorD0Ev:
    .fnstart
    .save {r4, lr}
    push {r4, lr}
    movw r1, :lower16:_ZTVSt11logic_error
    mov r4, r0
    ldr r0, [r0, #4]
    movt r1, :upper16:_ZTVSt11logic_error
    add r1, r1, #8
    str r1, [r4]
    ldr r1, [r0, #-4]!
    subs r1, r1, #1
    str r1, [r0]
    bne .p52_0
    bl _ZdlPv
.p52_0:
    mov r0, r4
    pop {r4, lr}
    b _ZdlPv
.p52_1:
    .cantunwind
    .fnend

_ZNSt16invalid_argumentC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    .fnstart
    .save {r11, lr}
    push {r11, lr}
    bl _ZNSt11logic_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
    movw r1, :lower16:_ZTVSt16invalid_argument
    movt r1, :upper16:_ZTVSt16invalid_argument
    add r1, r1, #8
    str r1, [r0]
    pop {r11, pc}
.p53_0:
    .fnend

_ZNSt16invalid_argumentC2EPKc:
    .fnstart
    .save {r11, lr}
    push {r11, lr}
    bl _ZNSt11logic_errorC2EPKc
    movw r1, :lower16:_ZTVSt16invalid_argument
    movt r1, :upper16:_ZTVSt16invalid_argument
    add r1, r1, #8
    str r1, [r0]
    pop {r11, pc}
.p54_0:
    .fnend

_ZNSt16invalid_argumentD0Ev:
    .fnstart
    .save {r4, lr}
    push {r4, lr}
    movw r1, :lower16:_ZTVSt11logic_error
    mov r4, r0
    ldr r0, [r0, #4]
    movt r1, :upper16:_ZTVSt11logic_error
    add r1, r1, #8
    str r1, [r4]
    ldr r1, [r0, #-4]!
    subs r1, r1, #1
    str r1, [r0]
    bne .p55_0
    bl _ZdlPv
.p55_0:
    mov r0, r4
    pop {r4, lr}
    b _ZdlPv
.p55_1:
    .cantunwind
    .fnend

_ZNSt12length_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    .fnstart
    .save {r11, lr}
    push {r11, lr}
    bl _ZNSt11logic_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
    movw r1, :lower16:_ZTVSt12length_error
    movt r1, :upper16:_ZTVSt12length_error
    add r1, r1, #8
    str r1, [r0]
    pop {r11, pc}
.p56_0:
    .fnend

_ZNSt12length_errorC2EPKc:
    .fnstart
    .save {r11, lr}
    push {r11, lr}
    bl _ZNSt11logic_errorC2EPKc
    movw r1, :lower16:_ZTVSt12length_error
    movt r1, :upper16:_ZTVSt12length_error
    add r1, r1, #8
    str r1, [r0]
    pop {r11, pc}
.p57_0:
    .fnend

_ZNSt12length_errorD0Ev:
    .fnstart
    .save {r4, lr}
    push {r4, lr}
    movw r1, :lower16:_ZTVSt11logic_error
    mov r4, r0
    ldr r0, [r0, #4]
    movt r1, :upper16:_ZTVSt11logic_error
    add r1, r1, #8
    str r1, [r4]
    ldr r1, [r0, #-4]!
    subs r1, r1, #1
    str r1, [r0]
    bne .p58_0
    bl _ZdlPv
.p58_0:
    mov r0, r4
    pop {r4, lr}
    b _ZdlPv
.p58_1:
    .cantunwind
    .fnend

_ZNSt12out_of_rangeC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    .fnstart
    .save {r11, lr}
    push {r11, lr}
    bl _ZNSt11logic_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
    movw r1, :lower16:_ZTVSt12out_of_range
    movt r1, :upper16:_ZTVSt12out_of_range
    add r1, r1, #8
    str r1, [r0]
    pop {r11, pc}
.p59_0:
    .fnend

_ZNSt12out_of_rangeC2EPKc:
    .fnstart
    .save {r11, lr}
    push {r11, lr}
    bl _ZNSt11logic_errorC2EPKc
    movw r1, :lower16:_ZTVSt12out_of_range
    movt r1, :upper16:_ZTVSt12out_of_range
    add r1, r1, #8
    str r1, [r0]
    pop {r11, pc}
.p60_0:
    .fnend

_ZNSt12out_of_rangeD0Ev:
    .fnstart
    .save {r4, lr}
    push {r4, lr}
    movw r1, :lower16:_ZTVSt11logic_error
    mov r4, r0
    ldr r0, [r0, #4]
    movt r1, :upper16:_ZTVSt11logic_error
    add r1, r1, #8
    str r1, [r4]
    ldr r1, [r0, #-4]!
    subs r1, r1, #1
    str r1, [r0]
    bne .p61_0
    bl _ZdlPv
.p61_0:
    mov r0, r4
    pop {r4, lr}
    b _ZdlPv
.p61_1:
    .cantunwind
    .fnend

_ZNSt11range_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    .fnstart
    .save {r11, lr}
    push {r11, lr}
    bl _ZNSt13runtime_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
    movw r1, :lower16:_ZTVSt11range_error
    movt r1, :upper16:_ZTVSt11range_error
    add r1, r1, #8
    str r1, [r0]
    pop {r11, pc}
.p62_0:
    .fnend

_ZNSt11range_errorC2EPKc:
    .fnstart
    .save {r11, lr}
    push {r11, lr}
    bl _ZNSt13runtime_errorC2EPKc
    movw r1, :lower16:_ZTVSt11range_error
    movt r1, :upper16:_ZTVSt11range_error
    add r1, r1, #8
    str r1, [r0]
    pop {r11, pc}
.p63_0:
    .fnend

_ZNSt11range_errorD0Ev:
    .fnstart
    .save {r4, lr}
    push {r4, lr}
    movw r1, :lower16:_ZTVSt13runtime_error
    mov r4, r0
    ldr r0, [r0, #4]
    movt r1, :upper16:_ZTVSt13runtime_error
    add r1, r1, #8
    str r1, [r4]
    ldr r1, [r0, #-4]!
    subs r1, r1, #1
    str r1, [r0]
    bne .p64_0
    bl _ZdlPv
.p64_0:
    mov r0, r4
    pop {r4, lr}
    b _ZdlPv
.p64_1:
    .cantunwind
    .fnend

_ZNSt14overflow_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    .fnstart
    .save {r11, lr}
    push {r11, lr}
    bl _ZNSt13runtime_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
    movw r1, :lower16:_ZTVSt14overflow_error
    movt r1, :upper16:_ZTVSt14overflow_error
    add r1, r1, #8
    str r1, [r0]
    pop {r11, pc}
.p65_0:
    .fnend

_ZNSt14overflow_errorC2EPKc:
    .fnstart
    .save {r11, lr}
    push {r11, lr}
    bl _ZNSt13runtime_errorC2EPKc
    movw r1, :lower16:_ZTVSt14overflow_error
    movt r1, :upper16:_ZTVSt14overflow_error
    add r1, r1, #8
    str r1, [r0]
    pop {r11, pc}
.p66_0:
    .fnend

_ZNSt14overflow_errorD0Ev:
    .fnstart
    .save {r4, lr}
    push {r4, lr}
    movw r1, :lower16:_ZTVSt13runtime_error
    mov r4, r0
    ldr r0, [r0, #4]
    movt r1, :upper16:_ZTVSt13runtime_error
    add r1, r1, #8
    str r1, [r4]
    ldr r1, [r0, #-4]!
    subs r1, r1, #1
    str r1, [r0]
    bne .p67_0
    bl _ZdlPv
.p67_0:
    mov r0, r4
    pop {r4, lr}
    b _ZdlPv
.p67_1:
    .cantunwind
    .fnend

_ZNSt15underflow_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    .fnstart
    .save {r11, lr}
    push {r11, lr}
    bl _ZNSt13runtime_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
    movw r1, :lower16:_ZTVSt15underflow_error
    movt r1, :upper16:_ZTVSt15underflow_error
    add r1, r1, #8
    str r1, [r0]
    pop {r11, pc}
.p68_0:
    .fnend

_ZNSt15underflow_errorC2EPKc:
    .fnstart
    .save {r11, lr}
    push {r11, lr}
    bl _ZNSt13runtime_errorC2EPKc
    movw r1, :lower16:_ZTVSt15underflow_error
    movt r1, :upper16:_ZTVSt15underflow_error
    add r1, r1, #8
    str r1, [r0]
    pop {r11, pc}
.p69_0:
    .fnend

_ZNSt15underflow_errorD0Ev:
    .fnstart
    .save {r4, lr}
    push {r4, lr}
    movw r1, :lower16:_ZTVSt13runtime_error
    mov r4, r0
    ldr r0, [r0, #4]
    movt r1, :upper16:_ZTVSt13runtime_error
    add r1, r1, #8
    str r1, [r4]
    ldr r1, [r0, #-4]!
    subs r1, r1, #1
    str r1, [r0]
    bne .p70_0
    bl _ZdlPv
.p70_0:
    mov r0, r4
    pop {r4, lr}
    b _ZdlPv
.p70_1:
    .cantunwind
    .fnend

__cxa_bad_cast_throws:
    .fnstart
    .save {r11, lr}
    push {r11, lr}
    mov r0, #4
    bl __cxa_allocate_exception
    movw r1, :lower16:_ZTVSt8bad_cast
    movw r2, :lower16:_ZNSt9exceptionD2Ev
    movt r1, :upper16:_ZTVSt8bad_cast
    movt r2, :upper16:_ZNSt9exceptionD2Ev
    add r1, r1, #8
    str r1, [r0]
    movw r1, :lower16:_ZTISt8bad_cast
    movt r1, :upper16:_ZTISt8bad_cast
    bl __cxa_throw
.p71_0:
    .fnend

__cxa_bad_typeid_throws:
    .fnstart
    .save {r11, lr}
    push {r11, lr}
    mov r0, #4
    bl __cxa_allocate_exception
    movw r1, :lower16:_ZTVSt10bad_typeid
    movw r2, :lower16:_ZNSt9exceptionD2Ev
    movt r1, :upper16:_ZTVSt10bad_typeid
    movt r2, :upper16:_ZNSt9exceptionD2Ev
    add r1, r1, #8
    str r1, [r0]
    movw r1, :lower16:_ZTISt10bad_typeid
    movt r1, :upper16:_ZTISt10bad_typeid
    bl __cxa_throw
.p72_0:
    .fnend

__cxa_throw_bad_array_new_length_throws:
    .fnstart
    .save {r11, lr}
    push {r11, lr}
    mov r0, #4
    bl __cxa_allocate_exception
    movw r1, :lower16:_ZTVSt20bad_array_new_length
    movw r2, :lower16:_ZNSt9exceptionD2Ev
    movt r1, :upper16:_ZTVSt20bad_array_new_length
    movt r2, :upper16:_ZNSt9exceptionD2Ev
    add r1, r1, #8
    str r1, [r0]
    movw r1, :lower16:_ZTISt20bad_array_new_length
    movt r1, :upper16:_ZTISt20bad_array_new_length
    bl __cxa_throw
.p73_0:
    .fnend

_ZSt17__throw_bad_allocv_throws:
    .fnstart
    .save {r11, lr}
    push {r11, lr}
    mov r0, #4
    bl __cxa_allocate_exception
    movw r1, :lower16:_ZTVSt9bad_alloc
    movw r2, :lower16:_ZNSt9exceptionD2Ev
    movt r1, :upper16:_ZTVSt9bad_alloc
    movt r2, :upper16:_ZNSt9exceptionD2Ev
    add r1, r1, #8
    str r1, [r0]
    movw r1, :lower16:_ZTISt9bad_alloc
    movt r1, :upper16:_ZTISt9bad_alloc
    bl __cxa_throw
.p74_0:
    .fnend

_ZSt16__throw_bad_castv_throws:
    .fnstart
    .save {r11, lr}
    push {r11, lr}
    mov r0, #4
    bl __cxa_allocate_exception
    movw r1, :lower16:_ZTVSt8bad_cast
    movw r2, :lower16:_ZNSt9exceptionD2Ev
    movt r1, :upper16:_ZTVSt8bad_cast
    movt r2, :upper16:_ZNSt9exceptionD2Ev
    add r1, r1, #8
    str r1, [r0]
    movw r1, :lower16:_ZTISt8bad_cast
    movt r1, :upper16:_ZTISt8bad_cast
    bl __cxa_throw
.p75_0:
    .fnend

_ZSt18__throw_bad_typeidv_throws:
    .fnstart
    .save {r11, lr}
    push {r11, lr}
    mov r0, #4
    bl __cxa_allocate_exception
    movw r1, :lower16:_ZTVSt10bad_typeid
    movw r2, :lower16:_ZNSt9exceptionD2Ev
    movt r1, :upper16:_ZTVSt10bad_typeid
    movt r2, :upper16:_ZNSt9exceptionD2Ev
    add r1, r1, #8
    str r1, [r0]
    movw r1, :lower16:_ZTISt10bad_typeid
    movt r1, :upper16:_ZTISt10bad_typeid
    bl __cxa_throw
.p76_0:
    .fnend

_ZSt21__throw_bad_exceptionv_throws:
    .fnstart
    .save {r11, lr}
    push {r11, lr}
    mov r0, #4
    bl __cxa_allocate_exception
    movw r1, :lower16:_ZTVSt13bad_exception
    movw r2, :lower16:_ZNSt9exceptionD2Ev
    movt r1, :upper16:_ZTVSt13bad_exception
    movt r2, :upper16:_ZNSt9exceptionD2Ev
    add r1, r1, #8
    str r1, [r0]
    movw r1, :lower16:_ZTISt13bad_exception
    movt r1, :upper16:_ZTISt13bad_exception
    bl __cxa_throw
.p77_0:
    .fnend

_ZSt28__throw_bad_array_new_lengthv_throws:
    .fnstart
    .save {r11, lr}
    push {r11, lr}
    mov r0, #4
    bl __cxa_allocate_exception
    movw r1, :lower16:_ZTVSt20bad_array_new_length
    movw r2, :lower16:_ZNSt9exceptionD2Ev
    movt r1, :upper16:_ZTVSt20bad_array_new_length
    movt r2, :upper16:_ZNSt9exceptionD2Ev
    add r1, r1, #8
    str r1, [r0]
    movw r1, :lower16:_ZTISt20bad_array_new_length
    movt r1, :upper16:_ZTISt20bad_array_new_length
    bl __cxa_throw
.p78_0:
    .fnend

_ZSt25__throw_bad_function_callv_throws:
    .fnstart
    .save {r11, lr}
    push {r11, lr}
    mov r0, #4
    bl __cxa_allocate_exception
    movw r1, :lower16:_ZTVSt17bad_function_call
    movw r2, :lower16:_ZNSt9exceptionD2Ev
    movt r1, :upper16:_ZTVSt17bad_function_call
    movt r2, :upper16:_ZNSt9exceptionD2Ev
    add r1, r1, #8
    str r1, [r0]
    movw r1, :lower16:_ZTISt17bad_function_call
    movt r1, :upper16:_ZTISt17bad_function_call
    bl __cxa_throw
.p79_0:
    .fnend

_ZSt20__throw_length_errorPKc_throws:
.p80_0:
    .fnstart
    .save {r4, r5, r11, lr}
    push {r4, r5, r11, lr}
    mov r5, r0
    mov r0, #8
    bl __cxa_allocate_exception
    mov r4, r0
.p80_1:
    mov r1, r5
    bl _ZNSt12length_errorC2EPKc
.p80_2:
    movw r1, :lower16:_ZTISt12length_error
    movw r2, :lower16:_ZNSt11logic_errorD2Ev
    movt r1, :upper16:_ZTISt12length_error
    movt r2, :upper16:_ZNSt11logic_errorD2Ev
    mov r0, r4
    bl __cxa_throw
.p80_3:
.p80_4:
    mov r0, r4
    bl __cxa_free_exception
    bl __cxa_end_cleanup
.p80_5:
    .personality __gxx_personality_v0
    .handlerdata
.p80_6:
    .byte 255
    .byte 255
    .byte 1
    .uleb128 .p80_7-.p80_8
.p80_8:
    .uleb128 .p80_0-.p80_0
    .uleb128 .p80_1-.p80_0
    .byte 0
    .byte 0
    .uleb128 .p80_1-.p80_0
    .uleb128 .p80_2-.p80_1
    .uleb128 .p80_4-.p80_0
    .byte 0
    .uleb128 .p80_2-.p80_0
    .uleb128 .p80_5-.p80_2
    .byte 0
    .byte 0
.p80_7:
    .fnend

_ZSt19__throw_logic_errorPKc_throws:
.p81_0:
    .fnstart
    .save {r4, r5, r11, lr}
    push {r4, r5, r11, lr}
    mov r5, r0
    mov r0, #8
    bl __cxa_allocate_exception
    mov r4, r0
.p81_1:
    mov r1, r5
    bl _ZNSt11logic_errorC2EPKc
.p81_2:
    movw r1, :lower16:_ZTISt11logic_error
    movw r2, :lower16:_ZNSt11logic_errorD2Ev
    movt r1, :upper16:_ZTISt11logic_error
    movt r2, :upper16:_ZNSt11logic_errorD2Ev
    mov r0, r4
    bl __cxa_throw
.p81_3:
.p81_4:
    mov r0, r4
    bl __cxa_free_exception
    bl __cxa_end_cleanup
.p81_5:
    .personality __gxx_personality_v0
    .handlerdata
.p81_6:
    .byte 255
    .byte 255
    .byte 1
    .uleb128 .p81_7-.p81_8
.p81_8:
    .uleb128 .p81_0-.p81_0
    .uleb128 .p81_1-.p81_0
    .byte 0
    .byte 0
    .uleb128 .p81_1-.p81_0
    .uleb128 .p81_2-.p81_1
    .uleb128 .p81_4-.p81_0
    .byte 0
    .uleb128 .p81_2-.p81_0
    .uleb128 .p81_5-.p81_2
    .byte 0
    .byte 0
.p81_7:
    .fnend

_ZSt20__throw_out_of_rangePKc_throws:
.p82_0:
    .fnstart
    .save {r4, r5, r11, lr}
    push {r4, r5, r11, lr}
    mov r5, r0
    mov r0, #8
    bl __cxa_allocate_exception
    mov r4, r0
.p82_1:
    mov r1, r5
    bl _ZNSt12out_of_rangeC2EPKc
.p82_2:
    movw r1, :lower16:_ZTISt12out_of_range
    movw r2, :lower16:_ZNSt11logic_errorD2Ev
    movt r1, :upper16:_ZTISt12out_of_range
    movt r2, :upper16:_ZNSt11logic_errorD2Ev
    mov r0, r4
    bl __cxa_throw
.p82_3:
.p82_4:
    mov r0, r4
    bl __cxa_free_exception
    bl __cxa_end_cleanup
.p82_5:
    .personality __gxx_personality_v0
    .handlerdata
.p82_6:
    .byte 255
    .byte 255
    .byte 1
    .uleb128 .p82_7-.p82_8
.p82_8:
    .uleb128 .p82_0-.p82_0
    .uleb128 .p82_1-.p82_0
    .byte 0
    .byte 0
    .uleb128 .p82_1-.p82_0
    .uleb128 .p82_2-.p82_1
    .uleb128 .p82_4-.p82_0
    .byte 0
    .uleb128 .p82_2-.p82_0
    .uleb128 .p82_5-.p82_2
    .byte 0
    .byte 0
.p82_7:
    .fnend

_ZSt20__throw_domain_errorPKc_throws:
.p83_0:
    .fnstart
    .save {r4, r5, r11, lr}
    push {r4, r5, r11, lr}
    mov r5, r0
    mov r0, #8
    bl __cxa_allocate_exception
    mov r4, r0
.p83_1:
    mov r1, r5
    bl _ZNSt12domain_errorC2EPKc
.p83_2:
    movw r1, :lower16:_ZTISt12domain_error
    movw r2, :lower16:_ZNSt11logic_errorD2Ev
    movt r1, :upper16:_ZTISt12domain_error
    movt r2, :upper16:_ZNSt11logic_errorD2Ev
    mov r0, r4
    bl __cxa_throw
.p83_3:
.p83_4:
    mov r0, r4
    bl __cxa_free_exception
    bl __cxa_end_cleanup
.p83_5:
    .personality __gxx_personality_v0
    .handlerdata
.p83_6:
    .byte 255
    .byte 255
    .byte 1
    .uleb128 .p83_7-.p83_8
.p83_8:
    .uleb128 .p83_0-.p83_0
    .uleb128 .p83_1-.p83_0
    .byte 0
    .byte 0
    .uleb128 .p83_1-.p83_0
    .uleb128 .p83_2-.p83_1
    .uleb128 .p83_4-.p83_0
    .byte 0
    .uleb128 .p83_2-.p83_0
    .uleb128 .p83_5-.p83_2
    .byte 0
    .byte 0
.p83_7:
    .fnend

_ZSt24__throw_invalid_argumentPKc_throws:
.p84_0:
    .fnstart
    .save {r4, r5, r11, lr}
    push {r4, r5, r11, lr}
    mov r5, r0
    mov r0, #8
    bl __cxa_allocate_exception
    mov r4, r0
.p84_1:
    mov r1, r5
    bl _ZNSt16invalid_argumentC2EPKc
.p84_2:
    movw r1, :lower16:_ZTISt16invalid_argument
    movw r2, :lower16:_ZNSt11logic_errorD2Ev
    movt r1, :upper16:_ZTISt16invalid_argument
    movt r2, :upper16:_ZNSt11logic_errorD2Ev
    mov r0, r4
    bl __cxa_throw
.p84_3:
.p84_4:
    mov r0, r4
    bl __cxa_free_exception
    bl __cxa_end_cleanup
.p84_5:
    .personality __gxx_personality_v0
    .handlerdata
.p84_6:
    .byte 255
    .byte 255
    .byte 1
    .uleb128 .p84_7-.p84_8
.p84_8:
    .uleb128 .p84_0-.p84_0
    .uleb128 .p84_1-.p84_0
    .byte 0
    .byte 0
    .uleb128 .p84_1-.p84_0
    .uleb128 .p84_2-.p84_1
    .uleb128 .p84_4-.p84_0
    .byte 0
    .uleb128 .p84_2-.p84_0
    .uleb128 .p84_5-.p84_2
    .byte 0
    .byte 0
.p84_7:
    .fnend

_ZSt21__throw_runtime_errorPKc_throws:
.p85_0:
    .fnstart
    .save {r4, r5, r11, lr}
    push {r4, r5, r11, lr}
    mov r5, r0
    mov r0, #8
    bl __cxa_allocate_exception
    mov r4, r0
.p85_1:
    mov r1, r5
    bl _ZNSt13runtime_errorC2EPKc
.p85_2:
    movw r1, :lower16:_ZTISt13runtime_error
    movw r2, :lower16:_ZNSt13runtime_errorD2Ev
    movt r1, :upper16:_ZTISt13runtime_error
    movt r2, :upper16:_ZNSt13runtime_errorD2Ev
    mov r0, r4
    bl __cxa_throw
.p85_3:
.p85_4:
    mov r0, r4
    bl __cxa_free_exception
    bl __cxa_end_cleanup
.p85_5:
    .personality __gxx_personality_v0
    .handlerdata
.p85_6:
    .byte 255
    .byte 255
    .byte 1
    .uleb128 .p85_7-.p85_8
.p85_8:
    .uleb128 .p85_0-.p85_0
    .uleb128 .p85_1-.p85_0
    .byte 0
    .byte 0
    .uleb128 .p85_1-.p85_0
    .uleb128 .p85_2-.p85_1
    .uleb128 .p85_4-.p85_0
    .byte 0
    .uleb128 .p85_2-.p85_0
    .uleb128 .p85_5-.p85_2
    .byte 0
    .byte 0
.p85_7:
    .fnend

_ZSt19__throw_range_errorPKc_throws:
.p86_0:
    .fnstart
    .save {r4, r5, r11, lr}
    push {r4, r5, r11, lr}
    mov r5, r0
    mov r0, #8
    bl __cxa_allocate_exception
    mov r4, r0
.p86_1:
    mov r1, r5
    bl _ZNSt11range_errorC2EPKc
.p86_2:
    movw r1, :lower16:_ZTISt11range_error
    movw r2, :lower16:_ZNSt13runtime_errorD2Ev
    movt r1, :upper16:_ZTISt11range_error
    movt r2, :upper16:_ZNSt13runtime_errorD2Ev
    mov r0, r4
    bl __cxa_throw
.p86_3:
.p86_4:
    mov r0, r4
    bl __cxa_free_exception
    bl __cxa_end_cleanup
.p86_5:
    .personality __gxx_personality_v0
    .handlerdata
.p86_6:
    .byte 255
    .byte 255
    .byte 1
    .uleb128 .p86_7-.p86_8
.p86_8:
    .uleb128 .p86_0-.p86_0
    .uleb128 .p86_1-.p86_0
    .byte 0
    .byte 0
    .uleb128 .p86_1-.p86_0
    .uleb128 .p86_2-.p86_1
    .uleb128 .p86_4-.p86_0
    .byte 0
    .uleb128 .p86_2-.p86_0
    .uleb128 .p86_5-.p86_2
    .byte 0
    .byte 0
.p86_7:
    .fnend

_ZSt22__throw_overflow_errorPKc_throws:
.p87_0:
    .fnstart
    .save {r4, r5, r11, lr}
    push {r4, r5, r11, lr}
    mov r5, r0
    mov r0, #8
    bl __cxa_allocate_exception
    mov r4, r0
.p87_1:
    mov r1, r5
    bl _ZNSt14overflow_errorC2EPKc
.p87_2:
    movw r1, :lower16:_ZTISt14overflow_error
    movw r2, :lower16:_ZNSt13runtime_errorD2Ev
    movt r1, :upper16:_ZTISt14overflow_error
    movt r2, :upper16:_ZNSt13runtime_errorD2Ev
    mov r0, r4
    bl __cxa_throw
.p87_3:
.p87_4:
    mov r0, r4
    bl __cxa_free_exception
    bl __cxa_end_cleanup
.p87_5:
    .personality __gxx_personality_v0
    .handlerdata
.p87_6:
    .byte 255
    .byte 255
    .byte 1
    .uleb128 .p87_7-.p87_8
.p87_8:
    .uleb128 .p87_0-.p87_0
    .uleb128 .p87_1-.p87_0
    .byte 0
    .byte 0
    .uleb128 .p87_1-.p87_0
    .uleb128 .p87_2-.p87_1
    .uleb128 .p87_4-.p87_0
    .byte 0
    .uleb128 .p87_2-.p87_0
    .uleb128 .p87_5-.p87_2
    .byte 0
    .byte 0
.p87_7:
    .fnend

_ZSt23__throw_underflow_errorPKc_throws:
.p88_0:
    .fnstart
    .save {r4, r5, r11, lr}
    push {r4, r5, r11, lr}
    mov r5, r0
    mov r0, #8
    bl __cxa_allocate_exception
    mov r4, r0
.p88_1:
    mov r1, r5
    bl _ZNSt15underflow_errorC2EPKc
.p88_2:
    movw r1, :lower16:_ZTISt15underflow_error
    movw r2, :lower16:_ZNSt13runtime_errorD2Ev
    movt r1, :upper16:_ZTISt15underflow_error
    movt r2, :upper16:_ZNSt13runtime_errorD2Ev
    mov r0, r4
    bl __cxa_throw
.p88_3:
.p88_4:
    mov r0, r4
    bl __cxa_free_exception
    bl __cxa_end_cleanup
.p88_5:
    .personality __gxx_personality_v0
    .handlerdata
.p88_6:
    .byte 255
    .byte 255
    .byte 1
    .uleb128 .p88_7-.p88_8
.p88_8:
    .uleb128 .p88_0-.p88_0
    .uleb128 .p88_1-.p88_0
    .byte 0
    .byte 0
    .uleb128 .p88_1-.p88_0
    .uleb128 .p88_2-.p88_1
    .uleb128 .p88_4-.p88_0
    .byte 0
    .uleb128 .p88_2-.p88_0
    .uleb128 .p88_5-.p88_2
    .byte 0
    .byte 0
.p88_7:
    .fnend

_ZSt24__throw_out_of_range_fmtPKcz_throws:
.p89_0:
    .fnstart
    .pad #12
    sub sp, sp, #12
    .save {r4, r5, r11, lr}
    push {r4, r5, r11, lr}
    .pad #516
    sub sp, sp, #516
    mov r4, r0
    add r0, sp, #532
    add r5, sp, #4
    stm r0, {r1, r2, r3}
    add r3, sp, #532
    mov r0, r5
    mov r1, #512
    mov r2, r4
    str r3, [sp]
    bl vsnprintf
    mov r0, #8
    bl __cxa_allocate_exception
    mov r4, r0
.p89_1:
    mov r1, r5
    bl _ZNSt12out_of_rangeC2EPKc
.p89_2:
    movw r1, :lower16:_ZTISt12out_of_range
    movw r2, :lower16:_ZNSt11logic_errorD2Ev
    movt r1, :upper16:_ZTISt12out_of_range
    movt r2, :upper16:_ZNSt11logic_errorD2Ev
    mov r0, r4
    bl __cxa_throw
.p89_3:
.p89_4:
    mov r0, r4
    bl __cxa_free_exception
    bl __cxa_end_cleanup
.p89_5:
    .personality __gxx_personality_v0
    .handlerdata
.p89_6:
    .byte 255
    .byte 255
    .byte 1
    .uleb128 .p89_7-.p89_8
.p89_8:
    .uleb128 .p89_0-.p89_0
    .uleb128 .p89_1-.p89_0
    .byte 0
    .byte 0
    .uleb128 .p89_1-.p89_0
    .uleb128 .p89_2-.p89_1
    .uleb128 .p89_4-.p89_0
    .byte 0
    .uleb128 .p89_2-.p89_0
    .uleb128 .p89_5-.p89_2
    .byte 0
    .byte 0
.p89_7:
    .fnend

__lasm_new_throws:
.p90_0:
    .fnstart
    .save {r4, r5, r6, r7, r8, lr}
    push {r4, r5, r6, r7, r8, lr}
    mov r6, r0
    cmp r0, #0
    movw r8, :lower16:__lasm_no_memory
    addeq r6, r6, #1
    mov r4, r2
    mov r5, r1
    movt r8, :upper16:__lasm_no_memory
.p90_1:
    cmp r5, #17
    blo .p90_2
    mov r0, r5
    mov r1, r6
    bl aligned_alloc
    b .p90_3
.p90_2:
    mov r0, r6
    bl malloc
.p90_3:
    mov r7, r0
    cmp r0, #0
    bne .p90_4
    ldr r0, [r8]
    cmp r0, #0
    beq .p90_5
    cmp r4, #0
    beq .p90_6
.p90_7:
    blx r0
.p90_8:
    b .p90_1
.p90_6:
    blx r0
    b .p90_1
.p90_5:
    cmp r4, #0
    beq .p90_9
.p90_4:
    mov r0, r7
    pop {r4, r5, r6, r7, r8, pc}
.p90_9:
    bl _ZSt17__throw_bad_allocv
.p90_10:
.p90_11:
    cmp r1, #1
    bne .p90_12
    bl __cxa_begin_catch
    bl __cxa_end_catch
    b .p90_4
.p90_12:
    bl __cxa_end_cleanup
.p90_13:
    .personality __gxx_personality_v0
    .handlerdata
.p90_14:
    .byte 255
    .byte 0
    .uleb128 .p90_15-.p90_16
.p90_16:
    .byte 1
    .uleb128 .p90_17-.p90_18
.p90_18:
    .uleb128 .p90_7-.p90_0
    .uleb128 .p90_8-.p90_7
    .uleb128 .p90_11-.p90_0
    .byte 3
    .uleb128 .p90_8-.p90_0
    .uleb128 .p90_13-.p90_8
    .byte 0
    .byte 0
.p90_17:
    .byte 0
    .byte 0
    .byte 1
    .byte 125
.p90_19:
    .long .p90_20-.p90_19
.p90_15:
    .fnend
    .section .rodata
    .balign 4
.p90_20:
    .long _ZTISt9bad_alloc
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

_ZNSt12__cow_stringC1EPKcj:
    b _ZNSt12__cow_stringC2EPKcj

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
    .long 0, _ZTISt16nested_exception, _ZNSt16nested_exceptionD2Ev, _ZNSt16nested_exceptionD0Ev
    .balign 4

_ZTVSt11logic_error:
    .long 0, _ZTISt11logic_error, _ZNSt11logic_errorD2Ev, _ZNSt11logic_errorD0Ev, _ZNKSt11logic_error4whatEv
    .balign 4

_ZTVSt13runtime_error:
    .long 0, _ZTISt13runtime_error, _ZNSt13runtime_errorD2Ev, _ZNSt13runtime_errorD0Ev, _ZNKSt13runtime_error4whatEv
    .balign 4

_ZTVSt12domain_error:
    .long 0, _ZTISt12domain_error, _ZNSt11logic_errorD2Ev, _ZNSt12domain_errorD0Ev, _ZNKSt11logic_error4whatEv
    .balign 4

_ZTVSt16invalid_argument:
    .long 0, _ZTISt16invalid_argument, _ZNSt11logic_errorD2Ev, _ZNSt16invalid_argumentD0Ev, _ZNKSt11logic_error4whatEv
    .balign 4

_ZTVSt12length_error:
    .long 0, _ZTISt12length_error, _ZNSt11logic_errorD2Ev, _ZNSt12length_errorD0Ev, _ZNKSt11logic_error4whatEv
    .balign 4

_ZTVSt12out_of_range:
    .long 0, _ZTISt12out_of_range, _ZNSt11logic_errorD2Ev, _ZNSt12out_of_rangeD0Ev, _ZNKSt11logic_error4whatEv
    .balign 4

_ZTVSt11range_error:
    .long 0, _ZTISt11range_error, _ZNSt13runtime_errorD2Ev, _ZNSt11range_errorD0Ev, _ZNKSt13runtime_error4whatEv
    .balign 4

_ZTVSt14overflow_error:
    .long 0, _ZTISt14overflow_error, _ZNSt13runtime_errorD2Ev, _ZNSt14overflow_errorD0Ev, _ZNKSt13runtime_error4whatEv
    .balign 4

_ZTVSt15underflow_error:
    .long 0, _ZTISt15underflow_error, _ZNSt13runtime_errorD2Ev, _ZNSt15underflow_errorD0Ev, _ZNKSt13runtime_error4whatEv
    .balign 4

_ZTSSt8bad_cast:
    .asciz "St8bad_cast"
    .balign 4

_ZTSSt9exception:
    .asciz "St9exception"
    .balign 4

_ZTISt9exception:
    .long _ZTVN10__cxxabiv117__class_type_infoE+8, _ZTSSt9exception
    .balign 4

_ZTISt8bad_cast:
    .long _ZTVN10__cxxabiv120__si_class_type_infoE+8, _ZTSSt8bad_cast, _ZTISt9exception
    .balign 4

_ZTSSt10bad_typeid:
    .asciz "St10bad_typeid"
    .balign 4

_ZTISt10bad_typeid:
    .long _ZTVN10__cxxabiv120__si_class_type_infoE+8, _ZTSSt10bad_typeid, _ZTISt9exception
    .balign 4

_ZTSSt20bad_array_new_length:
    .asciz "St20bad_array_new_length"
    .balign 4

_ZTSSt9bad_alloc:
    .asciz "St9bad_alloc"
    .balign 4

_ZTISt9bad_alloc:
    .long _ZTVN10__cxxabiv120__si_class_type_infoE+8, _ZTSSt9bad_alloc, _ZTISt9exception
    .balign 4

_ZTISt20bad_array_new_length:
    .long _ZTVN10__cxxabiv120__si_class_type_infoE+8, _ZTSSt20bad_array_new_length, _ZTISt9bad_alloc
    .balign 4

_ZTSSt13bad_exception:
    .asciz "St13bad_exception"
    .balign 4

_ZTISt13bad_exception:
    .long _ZTVN10__cxxabiv120__si_class_type_infoE+8, _ZTSSt13bad_exception, _ZTISt9exception
    .balign 4

_ZTSSt17bad_function_call:
    .asciz "St17bad_function_call"
    .balign 4

_ZTISt17bad_function_call:
    .long _ZTVN10__cxxabiv120__si_class_type_infoE+8, _ZTSSt17bad_function_call, _ZTISt9exception
    .balign 4

_ZTSSt12length_error:
    .asciz "St12length_error"
    .balign 4

_ZTSSt11logic_error:
    .asciz "St11logic_error"
    .balign 4

_ZTISt11logic_error:
    .long _ZTVN10__cxxabiv120__si_class_type_infoE+8, _ZTSSt11logic_error, _ZTISt9exception
    .balign 4

_ZTISt12length_error:
    .long _ZTVN10__cxxabiv120__si_class_type_infoE+8, _ZTSSt12length_error, _ZTISt11logic_error
    .balign 4

_ZTSSt12out_of_range:
    .asciz "St12out_of_range"
    .balign 4

_ZTISt12out_of_range:
    .long _ZTVN10__cxxabiv120__si_class_type_infoE+8, _ZTSSt12out_of_range, _ZTISt11logic_error
    .balign 4

_ZTSSt12domain_error:
    .asciz "St12domain_error"
    .balign 4

_ZTISt12domain_error:
    .long _ZTVN10__cxxabiv120__si_class_type_infoE+8, _ZTSSt12domain_error, _ZTISt11logic_error
    .balign 4

_ZTSSt16invalid_argument:
    .asciz "St16invalid_argument"
    .balign 4

_ZTISt16invalid_argument:
    .long _ZTVN10__cxxabiv120__si_class_type_infoE+8, _ZTSSt16invalid_argument, _ZTISt11logic_error
    .balign 4

_ZTSSt13runtime_error:
    .asciz "St13runtime_error"
    .balign 4

_ZTISt13runtime_error:
    .long _ZTVN10__cxxabiv120__si_class_type_infoE+8, _ZTSSt13runtime_error, _ZTISt9exception
    .balign 4

_ZTSSt11range_error:
    .asciz "St11range_error"
    .balign 4

_ZTISt11range_error:
    .long _ZTVN10__cxxabiv120__si_class_type_infoE+8, _ZTSSt11range_error, _ZTISt13runtime_error
    .balign 4

_ZTSSt14overflow_error:
    .asciz "St14overflow_error"
    .balign 4

_ZTISt14overflow_error:
    .long _ZTVN10__cxxabiv120__si_class_type_infoE+8, _ZTSSt14overflow_error, _ZTISt13runtime_error
    .balign 4

_ZTSSt15underflow_error:
    .asciz "St15underflow_error"
    .balign 4

_ZTISt15underflow_error:
    .long _ZTVN10__cxxabiv120__si_class_type_infoE+8, _ZTSSt15underflow_error, _ZTISt13runtime_error
    .balign 4

_ZTVSt9exception:
    .long 0, _ZTISt9exception, _ZNSt9exceptionD2Ev, _ZNSt9exceptionD0Ev, _ZNKSt9exception4whatEv
    .balign 4

_ZTVSt13bad_exception:
    .long 0, _ZTISt13bad_exception, _ZNSt9exceptionD2Ev, _ZNSt13bad_exceptionD0Ev, _ZNKSt13bad_exception4whatEv
    .balign 4

_ZTVSt8bad_cast:
    .long 0, _ZTISt8bad_cast, _ZNSt9exceptionD2Ev, _ZNSt8bad_castD0Ev, _ZNKSt8bad_cast4whatEv
    .balign 4

_ZTVSt10bad_typeid:
    .long 0, _ZTISt10bad_typeid, _ZNSt9exceptionD2Ev, _ZNSt10bad_typeidD0Ev, _ZNKSt10bad_typeid4whatEv
    .balign 4

_ZTVSt9bad_alloc:
    .long 0, _ZTISt9bad_alloc, _ZNSt9exceptionD2Ev, _ZNSt9bad_allocD0Ev, _ZNKSt9bad_alloc4whatEv
    .balign 4

_ZTVSt20bad_array_new_length:
    .long 0, _ZTISt20bad_array_new_length, _ZNSt9exceptionD2Ev, _ZNSt20bad_array_new_lengthD0Ev, _ZNKSt20bad_array_new_length4whatEv
    .balign 4

_ZTSSt16nested_exception:
    .asciz "St16nested_exception"
    .balign 4

_ZTISt16nested_exception:
    .long _ZTVN10__cxxabiv117__class_type_infoE+8, _ZTSSt16nested_exception
    .balign 4

_ZTVSt17bad_function_call:
    .long 0, _ZTISt17bad_function_call, _ZNSt9exceptionD2Ev, _ZNSt17bad_function_callD0Ev, _ZNKSt17bad_function_call4whatEv
    .balign 4
