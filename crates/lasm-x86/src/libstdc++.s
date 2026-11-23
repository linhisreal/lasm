# Written by tools/prelude/build.py from the C files beside it.

_ZNSt9exceptionD2Ev:
    retq
.p0_0:

_ZNSt9exceptionD0Ev:
    jmp _ZdlPv
.p1_0:

_ZNKSt9exception4whatEv:
    movl $.p2_0, %eax
    retq
.p2_1:
    .section .rodata
.p2_0:
    .asciz "std::exception"
    .balign 4

_ZNSt13bad_exceptionD0Ev:
    jmp _ZdlPv
.p3_0:

_ZNKSt13bad_exception4whatEv:
    movl $.p4_0, %eax
    retq
.p4_1:
    .section .rodata
.p4_0:
    .asciz "std::bad_exception"
    .balign 4

_ZNSt9bad_allocD0Ev:
    jmp _ZdlPv
.p5_0:

_ZNKSt9bad_alloc4whatEv:
    movl $.p6_0, %eax
    retq
.p6_1:
    .section .rodata
.p6_0:
    .asciz "std::bad_alloc"
    .balign 4

_ZNSt20bad_array_new_lengthD0Ev:
    jmp _ZdlPv
.p7_0:

_ZNKSt20bad_array_new_length4whatEv:
    movl $.p8_0, %eax
    retq
.p8_1:
    .section .rodata
.p8_0:
    .asciz "std::bad_array_new_length"
    .balign 4

_ZNSt8bad_castD0Ev:
    jmp _ZdlPv
.p9_0:

_ZNKSt8bad_cast4whatEv:
    movl $.p10_0, %eax
    retq
.p10_1:
    .section .rodata
.p10_0:
    .asciz "std::bad_cast"
    .balign 4

_ZNSt10bad_typeidD0Ev:
    jmp _ZdlPv
.p11_0:

_ZNKSt10bad_typeid4whatEv:
    movl $.p12_0, %eax
    retq
.p12_1:
    .section .rodata
.p12_0:
    .asciz "std::bad_typeid"
    .balign 4

_ZNSt17bad_function_callD0Ev:
    jmp _ZdlPv
.p13_0:

_ZNKSt17bad_function_call4whatEv:
    movl $.p14_0, %eax
    retq
.p14_1:
    .section .rodata
.p14_0:
    .asciz "bad_function_call"
    .balign 4

_ZNSt16nested_exceptionD2Ev:
    movq $_ZTVSt16nested_exception+16, (%rdi)
    cmpq $0, 8(%rdi)
    je .p15_0
    addq $8, %rdi
    jmp _ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
.p15_0:
    retq
.p15_1:

_ZNSt16nested_exceptionD0Ev:
    pushq %rbx
    movq %rdi, %rbx
    movq $_ZTVSt16nested_exception+16, (%rdi)
    cmpq $0, 8(%rdi)
    je .p16_0
    leaq 8(%rbx), %rdi
    callq _ZNSt15__exception_ptr13exception_ptr10_M_releaseEv
.p16_0:
    movq %rbx, %rdi
    popq %rbx
    jmp _ZdlPv
.p16_1:

_ZNSt15__exception_ptr13exception_ptrC2EPv:
    movq %rsi, (%rdi)
    jmp _ZNSt15__exception_ptr13exception_ptr9_M_addrefEv
.p17_0:

_ZNSt15__exception_ptr13exception_ptr9_M_addrefEv:
.p18_0:
    .cfi_startproc
    .cfi_personality 3, __gxx_personality_v0
    .cfi_lsda 3, .p18_1
    pushq %rax
    .cfi_def_cfa_offset 16
    movq (%rdi), %rdi
    testq %rdi, %rdi
    je .p18_2
.p18_3:
    callq __lasm_share
.p18_4:
.p18_2:
    popq %rax
    .cfi_def_cfa_offset 8
    retq
.p18_5:
    .cfi_def_cfa_offset 16
.p18_6:
    movq %rax, %rdi
    callq __clang_call_terminate
.p18_7:
    .cfi_endproc
    .section .gcc_except_table
    .balign 4
.p18_1:
    .byte 255, 3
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
    .long 0
.p18_8:
    .balign 4

__clang_call_terminate:
    pushq %rax
    callq __cxa_begin_catch
    callq _ZSt9terminatev
.p19_0:

_ZNSt15__exception_ptr13exception_ptr10_M_releaseEv:
.p20_0:
    .cfi_startproc
    .cfi_personality 3, __gxx_personality_v0
    .cfi_lsda 3, .p20_1
    pushq %rbx
    .cfi_def_cfa_offset 16
    .cfi_offset %rbx, -16
    movq %rdi, %rbx
    movq (%rdi), %rdi
    testq %rdi, %rdi
    je .p20_2
.p20_3:
    callq __lasm_unshare
.p20_4:
.p20_2:
    movq $0, (%rbx)
    popq %rbx
    .cfi_def_cfa_offset 8
    retq
.p20_5:
    .cfi_def_cfa_offset 16
.p20_6:
    movq %rax, %rdi
    callq __clang_call_terminate
.p20_7:
    .cfi_endproc
    .section .gcc_except_table
    .balign 4
.p20_1:
    .byte 255, 3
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
    .long 0
.p20_8:
    .balign 4

_ZNKSt15__exception_ptr13exception_ptr6_M_getEv:
    movq (%rdi), %rax
    retq
.p21_0:

_ZNKSt15__exception_ptr13exception_ptr20__cxa_exception_typeEv:
.p22_0:
    .cfi_startproc
    .cfi_personality 3, __gxx_personality_v0
    .cfi_lsda 3, .p22_1
    pushq %rax
    .cfi_def_cfa_offset 16
    movq (%rdi), %rdi
    testq %rdi, %rdi
    je .p22_2
.p22_3:
    callq __lasm_type_of
.p22_4:
    jmp .p22_5
.p22_2:
    xorl %eax, %eax
.p22_5:
    popq %rcx
    .cfi_def_cfa_offset 8
    retq
.p22_6:
    .cfi_def_cfa_offset 16
.p22_7:
    movq %rax, %rdi
    callq __clang_call_terminate
.p22_8:
    .cfi_endproc
    .section .gcc_except_table
    .balign 4
.p22_1:
    .byte 255, 3
    .uleb128 .p22_9-.p22_10
.p22_10:
    .byte 1
    .uleb128 .p22_11-.p22_12
.p22_12:
    .uleb128 .p22_3-.p22_0
    .uleb128 .p22_4-.p22_3
    .uleb128 .p22_7-.p22_0
    .byte 1
.p22_11:
    .byte 1, 0
    .long 0
.p22_9:
    .balign 4

_ZSt17current_exceptionv:
.p23_0:
    .cfi_startproc
    .cfi_personality 3, __gxx_personality_v0
    .cfi_lsda 3, .p23_1
    pushq %rbx
    .cfi_def_cfa_offset 16
    .cfi_offset %rbx, -16
    movq %rdi, %rbx
    movq $0, (%rdi)
.p23_2:
    callq __lasm_current
.p23_3:
    movq %rax, (%rbx)
    movq %rbx, %rax
    popq %rbx
    .cfi_def_cfa_offset 8
    retq
.p23_4:
    .cfi_def_cfa_offset 16
.p23_5:
    movq %rax, %rdi
    callq __clang_call_terminate
.p23_6:
    .cfi_endproc
    .section .gcc_except_table
    .balign 4
.p23_1:
    .byte 255, 3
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
    .long 0
.p23_7:
    .balign 4

_ZNSt12__cow_stringC2EPKcm:
    .cfi_startproc
    pushq %r15
    .cfi_def_cfa_offset 16
    pushq %r14
    .cfi_def_cfa_offset 24
    pushq %r13
    .cfi_def_cfa_offset 32
    pushq %r12
    .cfi_def_cfa_offset 40
    pushq %rbx
    .cfi_def_cfa_offset 48
    .cfi_offset %rbx, -48
    .cfi_offset %r12, -40
    .cfi_offset %r13, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    movq %rdx, %rbx
    movq %rsi, %r14
    movq %rdi, %r15
    leaq 5(%rdx), %rdi
    callq _Znwm
    movq %rax, %r12
    movl $1, (%rax)
    leaq 4(%rax), %r13
    movq %r13, %rdi
    movq %r14, %rsi
    movq %rbx, %rdx
    callq memcpy
    movb $0, 4(%r12,%rbx)
    movq %r13, (%r15)
    popq %rbx
    .cfi_def_cfa_offset 40
    popq %r12
    .cfi_def_cfa_offset 32
    popq %r13
    .cfi_def_cfa_offset 24
    popq %r14
    .cfi_def_cfa_offset 16
    popq %r15
    .cfi_def_cfa_offset 8
    retq
.p24_0:
    .cfi_endproc

_ZNSt12__cow_stringC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    .cfi_startproc
    pushq %r15
    .cfi_def_cfa_offset 16
    pushq %r14
    .cfi_def_cfa_offset 24
    pushq %r13
    .cfi_def_cfa_offset 32
    pushq %r12
    .cfi_def_cfa_offset 40
    pushq %rbx
    .cfi_def_cfa_offset 48
    .cfi_offset %rbx, -48
    .cfi_offset %r12, -40
    .cfi_offset %r13, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    movq %rdi, %rbx
    movq (%rsi), %r14
    movq 8(%rsi), %r15
    leaq 5(%r15), %rdi
    callq _Znwm
    movq %rax, %r12
    movl $1, (%rax)
    leaq 4(%rax), %r13
    movq %r13, %rdi
    movq %r14, %rsi
    movq %r15, %rdx
    callq memcpy
    movb $0, 4(%r12,%r15)
    movq %r13, (%rbx)
    popq %rbx
    .cfi_def_cfa_offset 40
    popq %r12
    .cfi_def_cfa_offset 32
    popq %r13
    .cfi_def_cfa_offset 24
    popq %r14
    .cfi_def_cfa_offset 16
    popq %r15
    .cfi_def_cfa_offset 8
    retq
.p25_0:
    .cfi_endproc

_ZNSt12__cow_stringC2Ev:
    .cfi_startproc
    pushq %r15
    .cfi_def_cfa_offset 16
    pushq %r14
    .cfi_def_cfa_offset 24
    pushq %rbx
    .cfi_def_cfa_offset 32
    .cfi_offset %rbx, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    movq %rdi, %rbx
    movl $5, %edi
    callq _Znwm
    movq %rax, %r14
    movl $1, (%rax)
    leaq 4(%rax), %r15
    movl $.p26_0, %esi
    movq %r15, %rdi
    xorl %edx, %edx
    callq memcpy
    movb $0, 4(%r14)
    movq %r15, (%rbx)
    popq %rbx
    .cfi_def_cfa_offset 24
    popq %r14
    .cfi_def_cfa_offset 16
    popq %r15
    .cfi_def_cfa_offset 8
    retq
.p26_1:
    .cfi_endproc
    .section .rodata
.p26_0:
    .zero 1
    .balign 4

_ZNSt12__cow_stringC2ERKS_:
    movq (%rsi), %rax
    movq %rax, (%rdi)
    incl -4(%rax)
    retq
.p27_0:

_ZNSt12__cow_stringaSERKS_:
    pushq %r14
    pushq %rbx
    pushq %rax
    movq %rsi, %r14
    movq %rdi, %rbx
    movq (%rsi), %rax
    incl -4(%rax)
    movq (%rdi), %rdi
    decl -4(%rdi)
    jne .p28_0
    addq $-4, %rdi
    callq _ZdlPv
.p28_0:
    movq (%r14), %rax
    movq %rax, (%rbx)
    movq %rbx, %rax
    addq $8, %rsp
    popq %rbx
    popq %r14
    retq
.p28_1:

_ZNSt12__cow_stringC2EOS_:
    movq (%rsi), %rax
    movq %rax, (%rdi)
    incl -4(%rax)
    retq
.p29_0:

_ZNSt12__cow_stringaSEOS_:
    jmp _ZNSt12__cow_stringaSERKS_
.p30_0:

_ZNSt12__cow_stringD2Ev:
    movq (%rdi), %rdi
    decl -4(%rdi)
    je .p31_0
    retq
.p31_0:
    addq $-4, %rdi
    jmp _ZdlPv
.p31_1:

_ZNSt11logic_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    .cfi_startproc
    pushq %r15
    .cfi_def_cfa_offset 16
    pushq %r14
    .cfi_def_cfa_offset 24
    pushq %r13
    .cfi_def_cfa_offset 32
    pushq %r12
    .cfi_def_cfa_offset 40
    pushq %rbx
    .cfi_def_cfa_offset 48
    .cfi_offset %rbx, -48
    .cfi_offset %r12, -40
    .cfi_offset %r13, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    movq %rdi, %rbx
    movq $_ZTVSt11logic_error+16, (%rdi)
    movq (%rsi), %r14
    movq 8(%rsi), %r15
    leaq 5(%r15), %rdi
    callq _Znwm
    movq %rax, %r12
    movl $1, (%rax)
    leaq 4(%rax), %r13
    movq %r13, %rdi
    movq %r14, %rsi
    movq %r15, %rdx
    callq memcpy
    movb $0, 4(%r12,%r15)
    movq %r13, 8(%rbx)
    popq %rbx
    .cfi_def_cfa_offset 40
    popq %r12
    .cfi_def_cfa_offset 32
    popq %r13
    .cfi_def_cfa_offset 24
    popq %r14
    .cfi_def_cfa_offset 16
    popq %r15
    .cfi_def_cfa_offset 8
    retq
.p32_0:
    .cfi_endproc

_ZNSt11logic_errorC2EPKc:
    .cfi_startproc
    pushq %r15
    .cfi_def_cfa_offset 16
    pushq %r14
    .cfi_def_cfa_offset 24
    pushq %r13
    .cfi_def_cfa_offset 32
    pushq %r12
    .cfi_def_cfa_offset 40
    pushq %rbx
    .cfi_def_cfa_offset 48
    .cfi_offset %rbx, -48
    .cfi_offset %r12, -40
    .cfi_offset %r13, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    movq %rsi, %rbx
    movq %rdi, %r14
    movq $_ZTVSt11logic_error+16, (%rdi)
    movq %rsi, %rdi
    callq strlen
    movq %rax, %r15
    leaq 5(%rax), %rdi
    callq _Znwm
    movq %rax, %r12
    movl $1, (%rax)
    leaq 4(%rax), %r13
    movq %r13, %rdi
    movq %rbx, %rsi
    movq %r15, %rdx
    callq memcpy
    movb $0, 4(%r12,%r15)
    movq %r13, 8(%r14)
    popq %rbx
    .cfi_def_cfa_offset 40
    popq %r12
    .cfi_def_cfa_offset 32
    popq %r13
    .cfi_def_cfa_offset 24
    popq %r14
    .cfi_def_cfa_offset 16
    popq %r15
    .cfi_def_cfa_offset 8
    retq
.p33_0:
    .cfi_endproc

_ZNSt11logic_errorC2ERKS_:
    movq $_ZTVSt11logic_error+16, (%rdi)
    movq 8(%rsi), %rax
    movq %rax, 8(%rdi)
    incl -4(%rax)
    retq
.p34_0:

_ZNSt11logic_errorC2EOS_:
    movq $_ZTVSt11logic_error+16, (%rdi)
    movq 8(%rsi), %rax
    movq %rax, 8(%rdi)
    incl -4(%rax)
    retq
.p35_0:

_ZNSt11logic_erroraSERKS_:
    pushq %rbx
    movq %rdi, %rbx
    addq $8, %rsi
    addq $8, %rdi
    callq _ZNSt12__cow_stringaSERKS_
    movq %rbx, %rax
    popq %rbx
    retq
.p36_0:

_ZNSt11logic_erroraSEOS_:
    pushq %rbx
    movq %rdi, %rbx
    addq $8, %rsi
    addq $8, %rdi
    callq _ZNSt12__cow_stringaSERKS_
    movq %rbx, %rax
    popq %rbx
    retq
.p37_0:

_ZNSt11logic_errorD2Ev:
    movq $_ZTVSt11logic_error+16, (%rdi)
    movq 8(%rdi), %rdi
    decl -4(%rdi)
    je .p38_0
    retq
.p38_0:
    addq $-4, %rdi
    jmp _ZdlPv
.p38_1:

_ZNSt11logic_errorD0Ev:
    pushq %rbx
    movq %rdi, %rbx
    movq $_ZTVSt11logic_error+16, (%rdi)
    movq 8(%rdi), %rdi
    decl -4(%rdi)
    jne .p39_0
    addq $-4, %rdi
    callq _ZdlPv
.p39_0:
    movq %rbx, %rdi
    popq %rbx
    jmp _ZdlPv
.p39_1:

_ZNKSt11logic_error4whatEv:
    movq 8(%rdi), %rax
    retq
.p40_0:

_ZNSt13runtime_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    .cfi_startproc
    pushq %r15
    .cfi_def_cfa_offset 16
    pushq %r14
    .cfi_def_cfa_offset 24
    pushq %r13
    .cfi_def_cfa_offset 32
    pushq %r12
    .cfi_def_cfa_offset 40
    pushq %rbx
    .cfi_def_cfa_offset 48
    .cfi_offset %rbx, -48
    .cfi_offset %r12, -40
    .cfi_offset %r13, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    movq %rdi, %rbx
    movq $_ZTVSt13runtime_error+16, (%rdi)
    movq (%rsi), %r14
    movq 8(%rsi), %r15
    leaq 5(%r15), %rdi
    callq _Znwm
    movq %rax, %r12
    movl $1, (%rax)
    leaq 4(%rax), %r13
    movq %r13, %rdi
    movq %r14, %rsi
    movq %r15, %rdx
    callq memcpy
    movb $0, 4(%r12,%r15)
    movq %r13, 8(%rbx)
    popq %rbx
    .cfi_def_cfa_offset 40
    popq %r12
    .cfi_def_cfa_offset 32
    popq %r13
    .cfi_def_cfa_offset 24
    popq %r14
    .cfi_def_cfa_offset 16
    popq %r15
    .cfi_def_cfa_offset 8
    retq
.p41_0:
    .cfi_endproc

_ZNSt13runtime_errorC2EPKc:
    .cfi_startproc
    pushq %r15
    .cfi_def_cfa_offset 16
    pushq %r14
    .cfi_def_cfa_offset 24
    pushq %r13
    .cfi_def_cfa_offset 32
    pushq %r12
    .cfi_def_cfa_offset 40
    pushq %rbx
    .cfi_def_cfa_offset 48
    .cfi_offset %rbx, -48
    .cfi_offset %r12, -40
    .cfi_offset %r13, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    movq %rsi, %rbx
    movq %rdi, %r14
    movq $_ZTVSt13runtime_error+16, (%rdi)
    movq %rsi, %rdi
    callq strlen
    movq %rax, %r15
    leaq 5(%rax), %rdi
    callq _Znwm
    movq %rax, %r12
    movl $1, (%rax)
    leaq 4(%rax), %r13
    movq %r13, %rdi
    movq %rbx, %rsi
    movq %r15, %rdx
    callq memcpy
    movb $0, 4(%r12,%r15)
    movq %r13, 8(%r14)
    popq %rbx
    .cfi_def_cfa_offset 40
    popq %r12
    .cfi_def_cfa_offset 32
    popq %r13
    .cfi_def_cfa_offset 24
    popq %r14
    .cfi_def_cfa_offset 16
    popq %r15
    .cfi_def_cfa_offset 8
    retq
.p42_0:
    .cfi_endproc

_ZNSt13runtime_errorC2ERKS_:
    movq $_ZTVSt13runtime_error+16, (%rdi)
    movq 8(%rsi), %rax
    movq %rax, 8(%rdi)
    incl -4(%rax)
    retq
.p43_0:

_ZNSt13runtime_errorC2EOS_:
    movq $_ZTVSt13runtime_error+16, (%rdi)
    movq 8(%rsi), %rax
    movq %rax, 8(%rdi)
    incl -4(%rax)
    retq
.p44_0:

_ZNSt13runtime_erroraSERKS_:
    pushq %rbx
    movq %rdi, %rbx
    addq $8, %rsi
    addq $8, %rdi
    callq _ZNSt12__cow_stringaSERKS_
    movq %rbx, %rax
    popq %rbx
    retq
.p45_0:

_ZNSt13runtime_erroraSEOS_:
    pushq %rbx
    movq %rdi, %rbx
    addq $8, %rsi
    addq $8, %rdi
    callq _ZNSt12__cow_stringaSERKS_
    movq %rbx, %rax
    popq %rbx
    retq
.p46_0:

_ZNSt13runtime_errorD2Ev:
    movq $_ZTVSt13runtime_error+16, (%rdi)
    movq 8(%rdi), %rdi
    decl -4(%rdi)
    je .p47_0
    retq
.p47_0:
    addq $-4, %rdi
    jmp _ZdlPv
.p47_1:

_ZNSt13runtime_errorD0Ev:
    pushq %rbx
    movq %rdi, %rbx
    movq $_ZTVSt13runtime_error+16, (%rdi)
    movq 8(%rdi), %rdi
    decl -4(%rdi)
    jne .p48_0
    addq $-4, %rdi
    callq _ZdlPv
.p48_0:
    movq %rbx, %rdi
    popq %rbx
    jmp _ZdlPv
.p48_1:

_ZNKSt13runtime_error4whatEv:
    movq 8(%rdi), %rax
    retq
.p49_0:

_ZNSt12domain_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    .cfi_startproc
    pushq %rbx
    .cfi_def_cfa_offset 16
    .cfi_offset %rbx, -16
    movq %rdi, %rbx
    callq _ZNSt11logic_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
    movq $_ZTVSt12domain_error+16, (%rbx)
    popq %rbx
    .cfi_def_cfa_offset 8
    retq
.p50_0:
    .cfi_endproc

_ZNSt12domain_errorC2EPKc:
    .cfi_startproc
    pushq %rbx
    .cfi_def_cfa_offset 16
    .cfi_offset %rbx, -16
    movq %rdi, %rbx
    callq _ZNSt11logic_errorC2EPKc
    movq $_ZTVSt12domain_error+16, (%rbx)
    popq %rbx
    .cfi_def_cfa_offset 8
    retq
.p51_0:
    .cfi_endproc

_ZNSt12domain_errorD0Ev:
    pushq %rbx
    movq %rdi, %rbx
    movq $_ZTVSt11logic_error+16, (%rdi)
    movq 8(%rdi), %rdi
    decl -4(%rdi)
    jne .p52_0
    addq $-4, %rdi
    callq _ZdlPv
.p52_0:
    movq %rbx, %rdi
    popq %rbx
    jmp _ZdlPv
.p52_1:

_ZNSt16invalid_argumentC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    .cfi_startproc
    pushq %rbx
    .cfi_def_cfa_offset 16
    .cfi_offset %rbx, -16
    movq %rdi, %rbx
    callq _ZNSt11logic_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
    movq $_ZTVSt16invalid_argument+16, (%rbx)
    popq %rbx
    .cfi_def_cfa_offset 8
    retq
.p53_0:
    .cfi_endproc

_ZNSt16invalid_argumentC2EPKc:
    .cfi_startproc
    pushq %rbx
    .cfi_def_cfa_offset 16
    .cfi_offset %rbx, -16
    movq %rdi, %rbx
    callq _ZNSt11logic_errorC2EPKc
    movq $_ZTVSt16invalid_argument+16, (%rbx)
    popq %rbx
    .cfi_def_cfa_offset 8
    retq
.p54_0:
    .cfi_endproc

_ZNSt16invalid_argumentD0Ev:
    pushq %rbx
    movq %rdi, %rbx
    movq $_ZTVSt11logic_error+16, (%rdi)
    movq 8(%rdi), %rdi
    decl -4(%rdi)
    jne .p55_0
    addq $-4, %rdi
    callq _ZdlPv
.p55_0:
    movq %rbx, %rdi
    popq %rbx
    jmp _ZdlPv
.p55_1:

_ZNSt12length_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    .cfi_startproc
    pushq %rbx
    .cfi_def_cfa_offset 16
    .cfi_offset %rbx, -16
    movq %rdi, %rbx
    callq _ZNSt11logic_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
    movq $_ZTVSt12length_error+16, (%rbx)
    popq %rbx
    .cfi_def_cfa_offset 8
    retq
.p56_0:
    .cfi_endproc

_ZNSt12length_errorC2EPKc:
    .cfi_startproc
    pushq %rbx
    .cfi_def_cfa_offset 16
    .cfi_offset %rbx, -16
    movq %rdi, %rbx
    callq _ZNSt11logic_errorC2EPKc
    movq $_ZTVSt12length_error+16, (%rbx)
    popq %rbx
    .cfi_def_cfa_offset 8
    retq
.p57_0:
    .cfi_endproc

_ZNSt12length_errorD0Ev:
    pushq %rbx
    movq %rdi, %rbx
    movq $_ZTVSt11logic_error+16, (%rdi)
    movq 8(%rdi), %rdi
    decl -4(%rdi)
    jne .p58_0
    addq $-4, %rdi
    callq _ZdlPv
.p58_0:
    movq %rbx, %rdi
    popq %rbx
    jmp _ZdlPv
.p58_1:

_ZNSt12out_of_rangeC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    .cfi_startproc
    pushq %rbx
    .cfi_def_cfa_offset 16
    .cfi_offset %rbx, -16
    movq %rdi, %rbx
    callq _ZNSt11logic_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
    movq $_ZTVSt12out_of_range+16, (%rbx)
    popq %rbx
    .cfi_def_cfa_offset 8
    retq
.p59_0:
    .cfi_endproc

_ZNSt12out_of_rangeC2EPKc:
    .cfi_startproc
    pushq %rbx
    .cfi_def_cfa_offset 16
    .cfi_offset %rbx, -16
    movq %rdi, %rbx
    callq _ZNSt11logic_errorC2EPKc
    movq $_ZTVSt12out_of_range+16, (%rbx)
    popq %rbx
    .cfi_def_cfa_offset 8
    retq
.p60_0:
    .cfi_endproc

_ZNSt12out_of_rangeD0Ev:
    pushq %rbx
    movq %rdi, %rbx
    movq $_ZTVSt11logic_error+16, (%rdi)
    movq 8(%rdi), %rdi
    decl -4(%rdi)
    jne .p61_0
    addq $-4, %rdi
    callq _ZdlPv
.p61_0:
    movq %rbx, %rdi
    popq %rbx
    jmp _ZdlPv
.p61_1:

_ZNSt11range_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    .cfi_startproc
    pushq %rbx
    .cfi_def_cfa_offset 16
    .cfi_offset %rbx, -16
    movq %rdi, %rbx
    callq _ZNSt13runtime_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
    movq $_ZTVSt11range_error+16, (%rbx)
    popq %rbx
    .cfi_def_cfa_offset 8
    retq
.p62_0:
    .cfi_endproc

_ZNSt11range_errorC2EPKc:
    .cfi_startproc
    pushq %rbx
    .cfi_def_cfa_offset 16
    .cfi_offset %rbx, -16
    movq %rdi, %rbx
    callq _ZNSt13runtime_errorC2EPKc
    movq $_ZTVSt11range_error+16, (%rbx)
    popq %rbx
    .cfi_def_cfa_offset 8
    retq
.p63_0:
    .cfi_endproc

_ZNSt11range_errorD0Ev:
    pushq %rbx
    movq %rdi, %rbx
    movq $_ZTVSt13runtime_error+16, (%rdi)
    movq 8(%rdi), %rdi
    decl -4(%rdi)
    jne .p64_0
    addq $-4, %rdi
    callq _ZdlPv
.p64_0:
    movq %rbx, %rdi
    popq %rbx
    jmp _ZdlPv
.p64_1:

_ZNSt14overflow_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    .cfi_startproc
    pushq %rbx
    .cfi_def_cfa_offset 16
    .cfi_offset %rbx, -16
    movq %rdi, %rbx
    callq _ZNSt13runtime_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
    movq $_ZTVSt14overflow_error+16, (%rbx)
    popq %rbx
    .cfi_def_cfa_offset 8
    retq
.p65_0:
    .cfi_endproc

_ZNSt14overflow_errorC2EPKc:
    .cfi_startproc
    pushq %rbx
    .cfi_def_cfa_offset 16
    .cfi_offset %rbx, -16
    movq %rdi, %rbx
    callq _ZNSt13runtime_errorC2EPKc
    movq $_ZTVSt14overflow_error+16, (%rbx)
    popq %rbx
    .cfi_def_cfa_offset 8
    retq
.p66_0:
    .cfi_endproc

_ZNSt14overflow_errorD0Ev:
    pushq %rbx
    movq %rdi, %rbx
    movq $_ZTVSt13runtime_error+16, (%rdi)
    movq 8(%rdi), %rdi
    decl -4(%rdi)
    jne .p67_0
    addq $-4, %rdi
    callq _ZdlPv
.p67_0:
    movq %rbx, %rdi
    popq %rbx
    jmp _ZdlPv
.p67_1:

_ZNSt15underflow_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    .cfi_startproc
    pushq %rbx
    .cfi_def_cfa_offset 16
    .cfi_offset %rbx, -16
    movq %rdi, %rbx
    callq _ZNSt13runtime_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE
    movq $_ZTVSt15underflow_error+16, (%rbx)
    popq %rbx
    .cfi_def_cfa_offset 8
    retq
.p68_0:
    .cfi_endproc

_ZNSt15underflow_errorC2EPKc:
    .cfi_startproc
    pushq %rbx
    .cfi_def_cfa_offset 16
    .cfi_offset %rbx, -16
    movq %rdi, %rbx
    callq _ZNSt13runtime_errorC2EPKc
    movq $_ZTVSt15underflow_error+16, (%rbx)
    popq %rbx
    .cfi_def_cfa_offset 8
    retq
.p69_0:
    .cfi_endproc

_ZNSt15underflow_errorD0Ev:
    pushq %rbx
    movq %rdi, %rbx
    movq $_ZTVSt13runtime_error+16, (%rdi)
    movq 8(%rdi), %rdi
    decl -4(%rdi)
    jne .p70_0
    addq $-4, %rdi
    callq _ZdlPv
.p70_0:
    movq %rbx, %rdi
    popq %rbx
    jmp _ZdlPv
.p70_1:

__cxa_bad_cast_throws:
    .cfi_startproc
    pushq %rax
    .cfi_def_cfa_offset 16
    movl $8, %edi
    callq __cxa_allocate_exception
    movq $_ZTVSt8bad_cast+16, (%rax)
    movl $_ZTISt8bad_cast, %esi
    movl $_ZNSt9exceptionD2Ev, %edx
    movq %rax, %rdi
    callq __cxa_throw
.p71_0:
    .cfi_endproc

__cxa_bad_typeid_throws:
    .cfi_startproc
    pushq %rax
    .cfi_def_cfa_offset 16
    movl $8, %edi
    callq __cxa_allocate_exception
    movq $_ZTVSt10bad_typeid+16, (%rax)
    movl $_ZTISt10bad_typeid, %esi
    movl $_ZNSt9exceptionD2Ev, %edx
    movq %rax, %rdi
    callq __cxa_throw
.p72_0:
    .cfi_endproc

__cxa_throw_bad_array_new_length_throws:
    .cfi_startproc
    pushq %rax
    .cfi_def_cfa_offset 16
    movl $8, %edi
    callq __cxa_allocate_exception
    movq $_ZTVSt20bad_array_new_length+16, (%rax)
    movl $_ZTISt20bad_array_new_length, %esi
    movl $_ZNSt9exceptionD2Ev, %edx
    movq %rax, %rdi
    callq __cxa_throw
.p73_0:
    .cfi_endproc

_ZSt17__throw_bad_allocv_throws:
    .cfi_startproc
    pushq %rax
    .cfi_def_cfa_offset 16
    movl $8, %edi
    callq __cxa_allocate_exception
    movq $_ZTVSt9bad_alloc+16, (%rax)
    movl $_ZTISt9bad_alloc, %esi
    movl $_ZNSt9exceptionD2Ev, %edx
    movq %rax, %rdi
    callq __cxa_throw
.p74_0:
    .cfi_endproc

_ZSt16__throw_bad_castv_throws:
    .cfi_startproc
    pushq %rax
    .cfi_def_cfa_offset 16
    movl $8, %edi
    callq __cxa_allocate_exception
    movq $_ZTVSt8bad_cast+16, (%rax)
    movl $_ZTISt8bad_cast, %esi
    movl $_ZNSt9exceptionD2Ev, %edx
    movq %rax, %rdi
    callq __cxa_throw
.p75_0:
    .cfi_endproc

_ZSt18__throw_bad_typeidv_throws:
    .cfi_startproc
    pushq %rax
    .cfi_def_cfa_offset 16
    movl $8, %edi
    callq __cxa_allocate_exception
    movq $_ZTVSt10bad_typeid+16, (%rax)
    movl $_ZTISt10bad_typeid, %esi
    movl $_ZNSt9exceptionD2Ev, %edx
    movq %rax, %rdi
    callq __cxa_throw
.p76_0:
    .cfi_endproc

_ZSt21__throw_bad_exceptionv_throws:
    .cfi_startproc
    pushq %rax
    .cfi_def_cfa_offset 16
    movl $8, %edi
    callq __cxa_allocate_exception
    movq $_ZTVSt13bad_exception+16, (%rax)
    movl $_ZTISt13bad_exception, %esi
    movl $_ZNSt9exceptionD2Ev, %edx
    movq %rax, %rdi
    callq __cxa_throw
.p77_0:
    .cfi_endproc

_ZSt28__throw_bad_array_new_lengthv_throws:
    .cfi_startproc
    pushq %rax
    .cfi_def_cfa_offset 16
    movl $8, %edi
    callq __cxa_allocate_exception
    movq $_ZTVSt20bad_array_new_length+16, (%rax)
    movl $_ZTISt20bad_array_new_length, %esi
    movl $_ZNSt9exceptionD2Ev, %edx
    movq %rax, %rdi
    callq __cxa_throw
.p78_0:
    .cfi_endproc

_ZSt25__throw_bad_function_callv_throws:
    .cfi_startproc
    pushq %rax
    .cfi_def_cfa_offset 16
    movl $8, %edi
    callq __cxa_allocate_exception
    movq $_ZTVSt17bad_function_call+16, (%rax)
    movl $_ZTISt17bad_function_call, %esi
    movl $_ZNSt9exceptionD2Ev, %edx
    movq %rax, %rdi
    callq __cxa_throw
.p79_0:
    .cfi_endproc

_ZSt20__throw_length_errorPKc_throws:
.p80_0:
    .cfi_startproc
    .cfi_personality 3, __gxx_personality_v0
    .cfi_lsda 3, .p80_1
    pushq %r14
    .cfi_def_cfa_offset 16
    pushq %rbx
    .cfi_def_cfa_offset 24
    pushq %rax
    .cfi_def_cfa_offset 32
    .cfi_offset %rbx, -24
    .cfi_offset %r14, -16
    movq %rdi, %r14
    movl $16, %edi
    callq __cxa_allocate_exception
    movq %rax, %rbx
.p80_2:
    movq %rax, %rdi
    movq %r14, %rsi
    callq _ZNSt12length_errorC2EPKc
.p80_3:
    movl $_ZTISt12length_error, %esi
    movl $_ZNSt11logic_errorD2Ev, %edx
    movq %rbx, %rdi
    callq __cxa_throw
.p80_4:
.p80_5:
    movq %rax, %r14
    movq %rbx, %rdi
    callq __cxa_free_exception
    movq %r14, %rdi
    callq _Unwind_Resume@PLT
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
    .cfi_personality 3, __gxx_personality_v0
    .cfi_lsda 3, .p81_1
    pushq %r14
    .cfi_def_cfa_offset 16
    pushq %rbx
    .cfi_def_cfa_offset 24
    pushq %rax
    .cfi_def_cfa_offset 32
    .cfi_offset %rbx, -24
    .cfi_offset %r14, -16
    movq %rdi, %r14
    movl $16, %edi
    callq __cxa_allocate_exception
    movq %rax, %rbx
.p81_2:
    movq %rax, %rdi
    movq %r14, %rsi
    callq _ZNSt11logic_errorC2EPKc
.p81_3:
    movl $_ZTISt11logic_error, %esi
    movl $_ZNSt11logic_errorD2Ev, %edx
    movq %rbx, %rdi
    callq __cxa_throw
.p81_4:
.p81_5:
    movq %rax, %r14
    movq %rbx, %rdi
    callq __cxa_free_exception
    movq %r14, %rdi
    callq _Unwind_Resume@PLT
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
    .cfi_personality 3, __gxx_personality_v0
    .cfi_lsda 3, .p82_1
    pushq %r14
    .cfi_def_cfa_offset 16
    pushq %rbx
    .cfi_def_cfa_offset 24
    pushq %rax
    .cfi_def_cfa_offset 32
    .cfi_offset %rbx, -24
    .cfi_offset %r14, -16
    movq %rdi, %r14
    movl $16, %edi
    callq __cxa_allocate_exception
    movq %rax, %rbx
.p82_2:
    movq %rax, %rdi
    movq %r14, %rsi
    callq _ZNSt12out_of_rangeC2EPKc
.p82_3:
    movl $_ZTISt12out_of_range, %esi
    movl $_ZNSt11logic_errorD2Ev, %edx
    movq %rbx, %rdi
    callq __cxa_throw
.p82_4:
.p82_5:
    movq %rax, %r14
    movq %rbx, %rdi
    callq __cxa_free_exception
    movq %r14, %rdi
    callq _Unwind_Resume@PLT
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
    .cfi_personality 3, __gxx_personality_v0
    .cfi_lsda 3, .p83_1
    pushq %r14
    .cfi_def_cfa_offset 16
    pushq %rbx
    .cfi_def_cfa_offset 24
    pushq %rax
    .cfi_def_cfa_offset 32
    .cfi_offset %rbx, -24
    .cfi_offset %r14, -16
    movq %rdi, %r14
    movl $16, %edi
    callq __cxa_allocate_exception
    movq %rax, %rbx
.p83_2:
    movq %rax, %rdi
    movq %r14, %rsi
    callq _ZNSt12domain_errorC2EPKc
.p83_3:
    movl $_ZTISt12domain_error, %esi
    movl $_ZNSt11logic_errorD2Ev, %edx
    movq %rbx, %rdi
    callq __cxa_throw
.p83_4:
.p83_5:
    movq %rax, %r14
    movq %rbx, %rdi
    callq __cxa_free_exception
    movq %r14, %rdi
    callq _Unwind_Resume@PLT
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
    .cfi_personality 3, __gxx_personality_v0
    .cfi_lsda 3, .p84_1
    pushq %r14
    .cfi_def_cfa_offset 16
    pushq %rbx
    .cfi_def_cfa_offset 24
    pushq %rax
    .cfi_def_cfa_offset 32
    .cfi_offset %rbx, -24
    .cfi_offset %r14, -16
    movq %rdi, %r14
    movl $16, %edi
    callq __cxa_allocate_exception
    movq %rax, %rbx
.p84_2:
    movq %rax, %rdi
    movq %r14, %rsi
    callq _ZNSt16invalid_argumentC2EPKc
.p84_3:
    movl $_ZTISt16invalid_argument, %esi
    movl $_ZNSt11logic_errorD2Ev, %edx
    movq %rbx, %rdi
    callq __cxa_throw
.p84_4:
.p84_5:
    movq %rax, %r14
    movq %rbx, %rdi
    callq __cxa_free_exception
    movq %r14, %rdi
    callq _Unwind_Resume@PLT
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
    .cfi_personality 3, __gxx_personality_v0
    .cfi_lsda 3, .p85_1
    pushq %r14
    .cfi_def_cfa_offset 16
    pushq %rbx
    .cfi_def_cfa_offset 24
    pushq %rax
    .cfi_def_cfa_offset 32
    .cfi_offset %rbx, -24
    .cfi_offset %r14, -16
    movq %rdi, %r14
    movl $16, %edi
    callq __cxa_allocate_exception
    movq %rax, %rbx
.p85_2:
    movq %rax, %rdi
    movq %r14, %rsi
    callq _ZNSt13runtime_errorC2EPKc
.p85_3:
    movl $_ZTISt13runtime_error, %esi
    movl $_ZNSt13runtime_errorD2Ev, %edx
    movq %rbx, %rdi
    callq __cxa_throw
.p85_4:
.p85_5:
    movq %rax, %r14
    movq %rbx, %rdi
    callq __cxa_free_exception
    movq %r14, %rdi
    callq _Unwind_Resume@PLT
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
    .cfi_personality 3, __gxx_personality_v0
    .cfi_lsda 3, .p86_1
    pushq %r14
    .cfi_def_cfa_offset 16
    pushq %rbx
    .cfi_def_cfa_offset 24
    pushq %rax
    .cfi_def_cfa_offset 32
    .cfi_offset %rbx, -24
    .cfi_offset %r14, -16
    movq %rdi, %r14
    movl $16, %edi
    callq __cxa_allocate_exception
    movq %rax, %rbx
.p86_2:
    movq %rax, %rdi
    movq %r14, %rsi
    callq _ZNSt11range_errorC2EPKc
.p86_3:
    movl $_ZTISt11range_error, %esi
    movl $_ZNSt13runtime_errorD2Ev, %edx
    movq %rbx, %rdi
    callq __cxa_throw
.p86_4:
.p86_5:
    movq %rax, %r14
    movq %rbx, %rdi
    callq __cxa_free_exception
    movq %r14, %rdi
    callq _Unwind_Resume@PLT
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
    .cfi_personality 3, __gxx_personality_v0
    .cfi_lsda 3, .p87_1
    pushq %r14
    .cfi_def_cfa_offset 16
    pushq %rbx
    .cfi_def_cfa_offset 24
    pushq %rax
    .cfi_def_cfa_offset 32
    .cfi_offset %rbx, -24
    .cfi_offset %r14, -16
    movq %rdi, %r14
    movl $16, %edi
    callq __cxa_allocate_exception
    movq %rax, %rbx
.p87_2:
    movq %rax, %rdi
    movq %r14, %rsi
    callq _ZNSt14overflow_errorC2EPKc
.p87_3:
    movl $_ZTISt14overflow_error, %esi
    movl $_ZNSt13runtime_errorD2Ev, %edx
    movq %rbx, %rdi
    callq __cxa_throw
.p87_4:
.p87_5:
    movq %rax, %r14
    movq %rbx, %rdi
    callq __cxa_free_exception
    movq %r14, %rdi
    callq _Unwind_Resume@PLT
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
    .cfi_personality 3, __gxx_personality_v0
    .cfi_lsda 3, .p88_1
    pushq %r14
    .cfi_def_cfa_offset 16
    pushq %rbx
    .cfi_def_cfa_offset 24
    pushq %rax
    .cfi_def_cfa_offset 32
    .cfi_offset %rbx, -24
    .cfi_offset %r14, -16
    movq %rdi, %r14
    movl $16, %edi
    callq __cxa_allocate_exception
    movq %rax, %rbx
.p88_2:
    movq %rax, %rdi
    movq %r14, %rsi
    callq _ZNSt15underflow_errorC2EPKc
.p88_3:
    movl $_ZTISt15underflow_error, %esi
    movl $_ZNSt13runtime_errorD2Ev, %edx
    movq %rbx, %rdi
    callq __cxa_throw
.p88_4:
.p88_5:
    movq %rax, %r14
    movq %rbx, %rdi
    callq __cxa_free_exception
    movq %r14, %rdi
    callq _Unwind_Resume@PLT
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
    .cfi_personality 3, __gxx_personality_v0
    .cfi_lsda 3, .p89_1
    pushq %r14
    .cfi_def_cfa_offset 16
    pushq %rbx
    .cfi_def_cfa_offset 24
    subq $728, %rsp
    .cfi_def_cfa_offset 752
    .cfi_offset %rbx, -24
    .cfi_offset %r14, -16
    movq %rdi, %r10
    leaq 32(%rsp), %rdi
    movq %rsi, 8(%rdi)
    movq %rdx, 16(%rdi)
    movq %rcx, 24(%rdi)
    movq %r8, 32(%rdi)
    movq %r9, 40(%rdi)
    testb %al, %al
    je .p89_2
    movaps %xmm0, 80(%rsp)
    movaps %xmm1, 96(%rsp)
    movaps %xmm2, 112(%rsp)
    movaps %xmm3, 128(%rsp)
    movaps %xmm4, 144(%rsp)
    movaps %xmm5, 160(%rsp)
    movaps %xmm6, 176(%rsp)
    movaps %xmm7, 192(%rsp)
.p89_2:
    movq %rsp, %rcx
    movq %rdi, 16(%rcx)
    leaq 752(%rsp), %rax
    movq %rax, 8(%rcx)
    movabsq $206158430216, %rax
    movq %rax, (%rcx)
    leaq 208(%rsp), %r14
    movl $512, %esi
    movq %r14, %rdi
    movq %r10, %rdx
    callq vsnprintf
    movl $16, %edi
    callq __cxa_allocate_exception
    movq %rax, %rbx
.p89_3:
    movq %rax, %rdi
    movq %r14, %rsi
    callq _ZNSt12out_of_rangeC2EPKc
.p89_4:
    movl $_ZTISt12out_of_range, %esi
    movl $_ZNSt11logic_errorD2Ev, %edx
    movq %rbx, %rdi
    callq __cxa_throw
.p89_5:
.p89_6:
    movq %rax, %r14
    movq %rbx, %rdi
    callq __cxa_free_exception
    movq %r14, %rdi
    callq _Unwind_Resume@PLT
.p89_7:
    .cfi_endproc
    .section .gcc_except_table
    .balign 4
.p89_1:
    .byte 255, 255, 1
    .uleb128 .p89_8-.p89_9
.p89_9:
    .uleb128 .p89_0-.p89_0
    .uleb128 .p89_3-.p89_0
    .byte 0, 0
    .uleb128 .p89_3-.p89_0
    .uleb128 .p89_4-.p89_3
    .uleb128 .p89_6-.p89_0
    .byte 0
    .uleb128 .p89_4-.p89_0
    .uleb128 .p89_7-.p89_4
    .byte 0, 0
.p89_8:
    .balign 4

__lasm_new_throws:
.p90_0:
    .cfi_startproc
    .cfi_personality 3, __gxx_personality_v0
    .cfi_lsda 3, .p90_1
    pushq %r15
    .cfi_def_cfa_offset 16
    pushq %r14
    .cfi_def_cfa_offset 24
    pushq %r12
    .cfi_def_cfa_offset 32
    pushq %rbx
    .cfi_def_cfa_offset 40
    pushq %rax
    .cfi_def_cfa_offset 48
    .cfi_offset %rbx, -40
    .cfi_offset %r12, -32
    .cfi_offset %r14, -24
    .cfi_offset %r15, -16
    movl %edx, %ebx
    movq %rsi, %r14
    movq %rdi, %r15
    cmpq $1, %rdi
    adcq $0, %r15
.p90_2:
    cmpq $17, %r14
    jb .p90_3
    movq %r14, %rdi
    movq %r15, %rsi
    callq aligned_alloc
    jmp .p90_4
.p90_3:
    movq %r15, %rdi
    callq malloc
.p90_4:
    movq %rax, %r12
    testq %rax, %rax
    jne .p90_5
    movq __lasm_no_memory(%rip), %rax
    testq %rax, %rax
    je .p90_6
    testl %ebx, %ebx
    je .p90_7
.p90_8:
    callq *%rax
.p90_9:
    jmp .p90_2
.p90_7:
    callq *%rax
    jmp .p90_2
.p90_6:
    testl %ebx, %ebx
    je .p90_10
.p90_5:
    movq %r12, %rax
    addq $8, %rsp
    .cfi_def_cfa_offset 40
    popq %rbx
    .cfi_def_cfa_offset 32
    popq %r12
    .cfi_def_cfa_offset 24
    popq %r14
    .cfi_def_cfa_offset 16
    popq %r15
    .cfi_def_cfa_offset 8
    retq
.p90_10:
    .cfi_def_cfa_offset 48
    callq _ZSt17__throw_bad_allocv
.p90_11:
.p90_12:
    movq %rax, %rdi
    cmpl $1, %edx
    jne .p90_13
    callq __cxa_begin_catch
    callq __cxa_end_catch
    jmp .p90_5
.p90_13:
    callq _Unwind_Resume@PLT
.p90_14:
    .cfi_endproc
    .section .gcc_except_table
    .balign 4
.p90_1:
    .byte 255, 3
    .uleb128 .p90_15-.p90_16
.p90_16:
    .byte 1
    .uleb128 .p90_17-.p90_18
.p90_18:
    .uleb128 .p90_8-.p90_0
    .uleb128 .p90_9-.p90_8
    .uleb128 .p90_12-.p90_0
    .byte 3
    .uleb128 .p90_9-.p90_0
    .uleb128 .p90_14-.p90_9
    .byte 0, 0
.p90_17:
    .byte 0, 0, 1, 125
    .long _ZTISt9bad_alloc
.p90_15:
    .balign 4

_ZNSt9exceptionD1Ev:
    jmp _ZNSt9exceptionD2Ev

_ZNSt13bad_exceptionD2Ev:
    jmp _ZNSt9exceptionD2Ev

_ZNSt13bad_exceptionD1Ev:
    jmp _ZNSt9exceptionD2Ev

_ZNSt9bad_allocD2Ev:
    jmp _ZNSt9exceptionD2Ev

_ZNSt9bad_allocD1Ev:
    jmp _ZNSt9exceptionD2Ev

_ZNSt20bad_array_new_lengthD2Ev:
    jmp _ZNSt9exceptionD2Ev

_ZNSt20bad_array_new_lengthD1Ev:
    jmp _ZNSt9exceptionD2Ev

_ZNSt8bad_castD2Ev:
    jmp _ZNSt9exceptionD2Ev

_ZNSt8bad_castD1Ev:
    jmp _ZNSt9exceptionD2Ev

_ZNSt10bad_typeidD2Ev:
    jmp _ZNSt9exceptionD2Ev

_ZNSt10bad_typeidD1Ev:
    jmp _ZNSt9exceptionD2Ev

_ZNSt17bad_function_callD2Ev:
    jmp _ZNSt9exceptionD2Ev

_ZNSt17bad_function_callD1Ev:
    jmp _ZNSt9exceptionD2Ev

_ZNSt16nested_exceptionD1Ev:
    jmp _ZNSt16nested_exceptionD2Ev

_ZNSt15__exception_ptr13exception_ptrC1EPv:
    jmp _ZNSt15__exception_ptr13exception_ptrC2EPv

_ZNSt12__cow_stringC1EPKcm:
    jmp _ZNSt12__cow_stringC2EPKcm

_ZNSt12__cow_stringC1ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    jmp _ZNSt12__cow_stringC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE

_ZNSt12__cow_stringC1Ev:
    jmp _ZNSt12__cow_stringC2Ev

_ZNSt12__cow_stringC1ERKS_:
    jmp _ZNSt12__cow_stringC2ERKS_

_ZNSt12__cow_stringC1EOS_:
    jmp _ZNSt12__cow_stringC2EOS_

_ZNSt12__cow_stringD1Ev:
    jmp _ZNSt12__cow_stringD2Ev

_ZNSt11logic_errorC1ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    jmp _ZNSt11logic_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE

_ZNSt11logic_errorC1EPKc:
    jmp _ZNSt11logic_errorC2EPKc

_ZNSt11logic_errorC1ERKS_:
    jmp _ZNSt11logic_errorC2ERKS_

_ZNSt11logic_errorC1EOS_:
    jmp _ZNSt11logic_errorC2EOS_

_ZNSt11logic_errorD1Ev:
    jmp _ZNSt11logic_errorD2Ev

_ZNSt13runtime_errorC1ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    jmp _ZNSt13runtime_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE

_ZNSt13runtime_errorC1EPKc:
    jmp _ZNSt13runtime_errorC2EPKc

_ZNSt13runtime_errorC1ERKS_:
    jmp _ZNSt13runtime_errorC2ERKS_

_ZNSt13runtime_errorC1EOS_:
    jmp _ZNSt13runtime_errorC2EOS_

_ZNSt13runtime_errorD1Ev:
    jmp _ZNSt13runtime_errorD2Ev

_ZNSt12domain_errorC1ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    jmp _ZNSt12domain_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE

_ZNSt12domain_errorC1EPKc:
    jmp _ZNSt12domain_errorC2EPKc

_ZNSt12domain_errorD2Ev:
    jmp _ZNSt11logic_errorD2Ev

_ZNSt12domain_errorD1Ev:
    jmp _ZNSt11logic_errorD2Ev

_ZNSt16invalid_argumentC1ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    jmp _ZNSt16invalid_argumentC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE

_ZNSt16invalid_argumentC1EPKc:
    jmp _ZNSt16invalid_argumentC2EPKc

_ZNSt16invalid_argumentD2Ev:
    jmp _ZNSt11logic_errorD2Ev

_ZNSt16invalid_argumentD1Ev:
    jmp _ZNSt11logic_errorD2Ev

_ZNSt12length_errorC1ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    jmp _ZNSt12length_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE

_ZNSt12length_errorC1EPKc:
    jmp _ZNSt12length_errorC2EPKc

_ZNSt12length_errorD2Ev:
    jmp _ZNSt11logic_errorD2Ev

_ZNSt12length_errorD1Ev:
    jmp _ZNSt11logic_errorD2Ev

_ZNSt12out_of_rangeC1ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    jmp _ZNSt12out_of_rangeC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE

_ZNSt12out_of_rangeC1EPKc:
    jmp _ZNSt12out_of_rangeC2EPKc

_ZNSt12out_of_rangeD2Ev:
    jmp _ZNSt11logic_errorD2Ev

_ZNSt12out_of_rangeD1Ev:
    jmp _ZNSt11logic_errorD2Ev

_ZNSt11range_errorC1ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    jmp _ZNSt11range_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE

_ZNSt11range_errorC1EPKc:
    jmp _ZNSt11range_errorC2EPKc

_ZNSt11range_errorD2Ev:
    jmp _ZNSt13runtime_errorD2Ev

_ZNSt11range_errorD1Ev:
    jmp _ZNSt13runtime_errorD2Ev

_ZNSt14overflow_errorC1ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    jmp _ZNSt14overflow_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE

_ZNSt14overflow_errorC1EPKc:
    jmp _ZNSt14overflow_errorC2EPKc

_ZNSt14overflow_errorD2Ev:
    jmp _ZNSt13runtime_errorD2Ev

_ZNSt14overflow_errorD1Ev:
    jmp _ZNSt13runtime_errorD2Ev

_ZNSt15underflow_errorC1ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE:
    jmp _ZNSt15underflow_errorC2ERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEE

_ZNSt15underflow_errorC1EPKc:
    jmp _ZNSt15underflow_errorC2EPKc

_ZNSt15underflow_errorD2Ev:
    jmp _ZNSt13runtime_errorD2Ev

_ZNSt15underflow_errorD1Ev:
    jmp _ZNSt13runtime_errorD2Ev

_ZTVSt16nested_exception:
    .quad 0, _ZTISt16nested_exception, _ZNSt16nested_exceptionD2Ev, _ZNSt16nested_exceptionD0Ev
    .balign 4

_ZTVSt11logic_error:
    .quad 0, _ZTISt11logic_error, _ZNSt11logic_errorD2Ev, _ZNSt11logic_errorD0Ev, _ZNKSt11logic_error4whatEv
    .balign 4

_ZTVSt13runtime_error:
    .quad 0, _ZTISt13runtime_error, _ZNSt13runtime_errorD2Ev, _ZNSt13runtime_errorD0Ev, _ZNKSt13runtime_error4whatEv
    .balign 4

_ZTVSt12domain_error:
    .quad 0, _ZTISt12domain_error, _ZNSt11logic_errorD2Ev, _ZNSt12domain_errorD0Ev, _ZNKSt11logic_error4whatEv
    .balign 4

_ZTVSt16invalid_argument:
    .quad 0, _ZTISt16invalid_argument, _ZNSt11logic_errorD2Ev, _ZNSt16invalid_argumentD0Ev, _ZNKSt11logic_error4whatEv
    .balign 4

_ZTVSt12length_error:
    .quad 0, _ZTISt12length_error, _ZNSt11logic_errorD2Ev, _ZNSt12length_errorD0Ev, _ZNKSt11logic_error4whatEv
    .balign 4

_ZTVSt12out_of_range:
    .quad 0, _ZTISt12out_of_range, _ZNSt11logic_errorD2Ev, _ZNSt12out_of_rangeD0Ev, _ZNKSt11logic_error4whatEv
    .balign 4

_ZTVSt11range_error:
    .quad 0, _ZTISt11range_error, _ZNSt13runtime_errorD2Ev, _ZNSt11range_errorD0Ev, _ZNKSt13runtime_error4whatEv
    .balign 4

_ZTVSt14overflow_error:
    .quad 0, _ZTISt14overflow_error, _ZNSt13runtime_errorD2Ev, _ZNSt14overflow_errorD0Ev, _ZNKSt13runtime_error4whatEv
    .balign 4

_ZTVSt15underflow_error:
    .quad 0, _ZTISt15underflow_error, _ZNSt13runtime_errorD2Ev, _ZNSt15underflow_errorD0Ev, _ZNKSt13runtime_error4whatEv
    .balign 4

_ZTSSt8bad_cast:
    .asciz "St8bad_cast"
    .balign 4

_ZTSSt9exception:
    .asciz "St9exception"
    .balign 4

_ZTISt9exception:
    .quad _ZTVN10__cxxabiv117__class_type_infoE+16, _ZTSSt9exception
    .balign 4

_ZTISt8bad_cast:
    .quad _ZTVN10__cxxabiv120__si_class_type_infoE+16, _ZTSSt8bad_cast, _ZTISt9exception
    .balign 4

_ZTSSt10bad_typeid:
    .asciz "St10bad_typeid"
    .balign 4

_ZTISt10bad_typeid:
    .quad _ZTVN10__cxxabiv120__si_class_type_infoE+16, _ZTSSt10bad_typeid, _ZTISt9exception
    .balign 4

_ZTSSt20bad_array_new_length:
    .asciz "St20bad_array_new_length"
    .balign 4

_ZTSSt9bad_alloc:
    .asciz "St9bad_alloc"
    .balign 4

_ZTISt9bad_alloc:
    .quad _ZTVN10__cxxabiv120__si_class_type_infoE+16, _ZTSSt9bad_alloc, _ZTISt9exception
    .balign 4

_ZTISt20bad_array_new_length:
    .quad _ZTVN10__cxxabiv120__si_class_type_infoE+16, _ZTSSt20bad_array_new_length, _ZTISt9bad_alloc
    .balign 4

_ZTSSt13bad_exception:
    .asciz "St13bad_exception"
    .balign 4

_ZTISt13bad_exception:
    .quad _ZTVN10__cxxabiv120__si_class_type_infoE+16, _ZTSSt13bad_exception, _ZTISt9exception
    .balign 4

_ZTSSt17bad_function_call:
    .asciz "St17bad_function_call"
    .balign 4

_ZTISt17bad_function_call:
    .quad _ZTVN10__cxxabiv120__si_class_type_infoE+16, _ZTSSt17bad_function_call, _ZTISt9exception
    .balign 4

_ZTSSt12length_error:
    .asciz "St12length_error"
    .balign 4

_ZTSSt11logic_error:
    .asciz "St11logic_error"
    .balign 4

_ZTISt11logic_error:
    .quad _ZTVN10__cxxabiv120__si_class_type_infoE+16, _ZTSSt11logic_error, _ZTISt9exception
    .balign 4

_ZTISt12length_error:
    .quad _ZTVN10__cxxabiv120__si_class_type_infoE+16, _ZTSSt12length_error, _ZTISt11logic_error
    .balign 4

_ZTSSt12out_of_range:
    .asciz "St12out_of_range"
    .balign 4

_ZTISt12out_of_range:
    .quad _ZTVN10__cxxabiv120__si_class_type_infoE+16, _ZTSSt12out_of_range, _ZTISt11logic_error
    .balign 4

_ZTSSt12domain_error:
    .asciz "St12domain_error"
    .balign 4

_ZTISt12domain_error:
    .quad _ZTVN10__cxxabiv120__si_class_type_infoE+16, _ZTSSt12domain_error, _ZTISt11logic_error
    .balign 4

_ZTSSt16invalid_argument:
    .asciz "St16invalid_argument"
    .balign 4

_ZTISt16invalid_argument:
    .quad _ZTVN10__cxxabiv120__si_class_type_infoE+16, _ZTSSt16invalid_argument, _ZTISt11logic_error
    .balign 4

_ZTSSt13runtime_error:
    .asciz "St13runtime_error"
    .balign 4

_ZTISt13runtime_error:
    .quad _ZTVN10__cxxabiv120__si_class_type_infoE+16, _ZTSSt13runtime_error, _ZTISt9exception
    .balign 4

_ZTSSt11range_error:
    .asciz "St11range_error"
    .balign 4

_ZTISt11range_error:
    .quad _ZTVN10__cxxabiv120__si_class_type_infoE+16, _ZTSSt11range_error, _ZTISt13runtime_error
    .balign 4

_ZTSSt14overflow_error:
    .asciz "St14overflow_error"
    .balign 4

_ZTISt14overflow_error:
    .quad _ZTVN10__cxxabiv120__si_class_type_infoE+16, _ZTSSt14overflow_error, _ZTISt13runtime_error
    .balign 4

_ZTSSt15underflow_error:
    .asciz "St15underflow_error"
    .balign 4

_ZTISt15underflow_error:
    .quad _ZTVN10__cxxabiv120__si_class_type_infoE+16, _ZTSSt15underflow_error, _ZTISt13runtime_error
    .balign 4

_ZTVSt9exception:
    .quad 0, _ZTISt9exception, _ZNSt9exceptionD2Ev, _ZNSt9exceptionD0Ev, _ZNKSt9exception4whatEv
    .balign 4

_ZTVSt13bad_exception:
    .quad 0, _ZTISt13bad_exception, _ZNSt9exceptionD2Ev, _ZNSt13bad_exceptionD0Ev, _ZNKSt13bad_exception4whatEv
    .balign 4

_ZTVSt8bad_cast:
    .quad 0, _ZTISt8bad_cast, _ZNSt9exceptionD2Ev, _ZNSt8bad_castD0Ev, _ZNKSt8bad_cast4whatEv
    .balign 4

_ZTVSt10bad_typeid:
    .quad 0, _ZTISt10bad_typeid, _ZNSt9exceptionD2Ev, _ZNSt10bad_typeidD0Ev, _ZNKSt10bad_typeid4whatEv
    .balign 4

_ZTVSt9bad_alloc:
    .quad 0, _ZTISt9bad_alloc, _ZNSt9exceptionD2Ev, _ZNSt9bad_allocD0Ev, _ZNKSt9bad_alloc4whatEv
    .balign 4

_ZTVSt20bad_array_new_length:
    .quad 0, _ZTISt20bad_array_new_length, _ZNSt9exceptionD2Ev, _ZNSt20bad_array_new_lengthD0Ev, _ZNKSt20bad_array_new_length4whatEv
    .balign 4

_ZTSSt16nested_exception:
    .asciz "St16nested_exception"
    .balign 4

_ZTISt16nested_exception:
    .quad _ZTVN10__cxxabiv117__class_type_infoE+16, _ZTSSt16nested_exception
    .balign 4

_ZTVSt17bad_function_call:
    .quad 0, _ZTISt17bad_function_call, _ZNSt9exceptionD2Ev, _ZNSt17bad_function_callD0Ev, _ZNKSt17bad_function_call4whatEv
    .balign 4
