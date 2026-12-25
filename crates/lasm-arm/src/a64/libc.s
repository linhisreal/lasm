// Written by tools/prelude/build.py from the C files beside it.

strcmp:
    ldrb w8, [x0]
    cbz w8, .l0_0
    add x9, x0, #1
.l0_1:
    ldrb w10, [x1]
    cmp w8, w10
    b.ne .l0_0
    ldrb w8, [x9], #1
    add x1, x1, #1
    cbnz w8, .l0_1
.l0_0:
    ldrb w9, [x1]
    sub w0, w8, w9
    ret

strncmp:
    cbz x2, .l1_0
.l1_1:
    ldrb w8, [x0]
    ldrb w9, [x1]
    cbz w8, .l1_2
    cmp w8, w9
    b.ne .l1_2
    subs x2, x2, #1
    add x0, x0, #1
    add x1, x1, #1
    b.ne .l1_1
.l1_0:
    mov w0, wzr
    ret
.l1_2:
    sub w0, w8, w9
    ret

strncasecmp:
    cbz x2, .l2_0
    adrp x8, __lasm_alphabet
    mov w9, #73
    ldr w8, [x8, :lo12:__lasm_alphabet]
.l2_1:
    ldrb w10, [x0]
    cmp w8, #1
    cset w11, eq
    cmp w10, #73
    sub w13, w10, #65
    orr w14, w10, #0x20
    cset w12, eq
    tst w12, w11
    ldrb w12, [x1]
    csel w14, w9, w14, ne
    cmp w13, #26
    csel w10, w14, w10, lo
    cmp w12, #73
    sub w14, w12, #65
    cset w13, eq
    orr w15, w12, #0x20
    tst w13, w11
    csel w11, w9, w15, ne
    cmp w14, #26
    csel w11, w11, w12, lo
    cbz w10, .l2_2
    cmp w10, w11
    b.ne .l2_2
    subs x2, x2, #1
    add x0, x0, #1
    add x1, x1, #1
    b.ne .l2_1
.l2_0:
    mov w0, wzr
    ret
.l2_2:
    sub w0, w10, w11
    ret

strcasecmp:
    mov x2, #-1
    b strncasecmp

stpcpy:
    ldrb w8, [x1]
    strb w8, [x0]
    cbz w8, .l4_0
    add x8, x1, #1
.l4_1:
    ldrb w9, [x8], #1
    strb w9, [x0, #1]!
    cbnz w9, .l4_1
.l4_0:
    ret

strcpy:
    ldrb w8, [x1]
    strb w8, [x0]
    cbz w8, .l5_0
    add x8, x1, #1
    add x9, x0, #1
.l5_1:
    ldrb w10, [x8], #1
    strb w10, [x9], #1
    cbnz w10, .l5_1
.l5_0:
    ret

stpncpy:
    stp x30, x21, [sp, #-32]!
    stp x20, x19, [sp, #16]
    mov x20, x2
    mov x19, x0
    mov x21, xzr
    cbz x2, .l6_0
.l6_1:
    ldrb w8, [x1, x21]
    cbz w8, .l6_0
    add x21, x21, #1
    cmp x20, x21
    b.ne .l6_1
    mov x21, x20
.l6_0:
    mov x0, x19
    mov x2, x21
    bl memcpy
    sub x2, x20, x21
    add x0, x19, x21
    mov w1, wzr
    bl memset
    add x0, x19, x21
    ldp x20, x19, [sp, #16]
    ldp x30, x21, [sp], #32
    ret

strnlen:
    cbz x1, .l7_0
    mov x8, x0
    mov x0, xzr
.l7_1:
    ldrb w9, [x8, x0]
    cbz w9, .l7_2
    add x0, x0, #1
    cmp x1, x0
    b.ne .l7_1
    mov x0, x1
.l7_2:
    ret
.l7_0:
    mov x0, xzr
    ret

strncpy:
    stp x30, x19, [sp, #-16]!
    mov x19, x0
    bl stpncpy
    mov x0, x19
    ldp x30, x19, [sp], #16
    ret

strcat:
    str x30, [sp, #-32]!
    stp x20, x19, [sp, #16]
    mov x20, x1
    mov x19, x0
    bl strlen
    ldrb w8, [x20]
    strb w8, [x19, x0]
    cbz w8, .l9_0
    add x9, x0, x19
    add x8, x20, #1
    add x9, x9, #1
.l9_1:
    ldrb w10, [x8], #1
    strb w10, [x9], #1
    cbnz w10, .l9_1
.l9_0:
    mov x0, x19
    ldp x20, x19, [sp, #16]
    ldr x30, [sp], #32
    ret

strncat:
    str x30, [sp, #-48]!
    stp x22, x21, [sp, #16]
    mov x22, x2
    stp x20, x19, [sp, #32]
    mov x20, x1
    mov x19, x0
    bl strlen
    mov x21, xzr
    cbz x22, .l10_0
.l10_1:
    ldrb w8, [x20, x21]
    cbz w8, .l10_0
    add x21, x21, #1
    cmp x22, x21
    b.ne .l10_1
    mov x21, x22
.l10_0:
    add x22, x19, x0
    mov x1, x20
    mov x2, x21
    mov x0, x22
    bl memcpy
    mov x0, x19
    strb wzr, [x22, x21]
    ldp x20, x19, [sp, #32]
    ldp x22, x21, [sp, #16]
    ldr x30, [sp], #48
    ret

memchr:
    cbz x2, .l11_0
    and w8, w1, #0xff
.l11_1:
    ldrb w9, [x0]
    cmp w9, w8
    b.eq .l11_2
    subs x2, x2, #1
    add x0, x0, #1
    b.ne .l11_1
.l11_0:
    mov x0, xzr
.l11_2:
    ret

memrchr:
    and w8, w1, #0xff
.l12_0:
    cbz x2, .l12_1
    add x9, x0, x2
    ldurb w10, [x9, #-1]
    sub x9, x2, #1
    mov x2, x9
    cmp w10, w8
    b.ne .l12_0
    add x0, x0, x9
    ret
.l12_1:
    mov x0, xzr
    ret

rawmemchr:
    and w8, w1, #0xff
    sub x0, x0, #1
.l13_0:
    ldrb w9, [x0, #1]!
    cmp w9, w8
    b.ne .l13_0
    ret

mempcpy:
    stp x30, x19, [sp, #-16]!
    mov x19, x2
    bl memcpy
    add x0, x0, x19
    ldp x30, x19, [sp], #16
    ret

bcmp:
    cbz x2, .l15_0
.l15_1:
    ldrb w8, [x0]
    ldrb w9, [x1]
    cmp w8, w9
    b.ne .l15_2
    subs x2, x2, #1
    add x1, x1, #1
    add x0, x0, #1
    b.ne .l15_1
.l15_0:
    mov w0, wzr
    ret
.l15_2:
    mov w0, #1
    ret

bzero:
    mov x2, x1
    mov w1, wzr
    b memset

bcopy:
    mov x8, x0
    mov x0, x1
    mov x1, x8
    b memmove

strchrnul:
    and w8, w1, #0xff
    sub x0, x0, #1
.l18_0:
    ldrb w9, [x0, #1]!
    cbz w9, .l18_1
    cmp w9, w8
    b.ne .l18_0
.l18_1:
    ret

strchr:
    and w9, w1, #0xff
    sub x8, x0, #1
.l19_0:
    ldrb w10, [x8, #1]!
    cbz w10, .l19_1
    cmp w10, w9
    b.ne .l19_0
.l19_1:
    cmp w10, w9
    csel x0, x8, xzr, eq
    ret

strrchr:
    str x30, [sp, #-32]!
    stp x20, x19, [sp, #16]
    mov w20, w1
    mov x19, x0
    bl strlen
    and w8, w20, #0xff
.l20_0:
    cmn x0, #1
    b.eq .l20_1
    ldrb w9, [x19, x0]
    sub x0, x0, #1
    cmp w9, w8
    b.ne .l20_0
    add x8, x19, x0
    add x0, x8, #1
    b .l20_2
.l20_1:
    mov x0, xzr
.l20_2:
    ldp x20, x19, [sp, #16]
    ldr x30, [sp], #32
    ret

memmem:
    cbz x3, .l21_0
    cmp x1, x3
    b.hs .l21_1
    mov x4, xzr
    b .l21_2
.l21_1:
    mov x8, xzr
.l21_3:
    ldrb w9, [x0, x8]
    ldrb w10, [x2, x8]
    cmp w9, w10
    b.ne .l21_4
    add x8, x8, #1
    cmp x3, x8
    b.ne .l21_3
    b .l21_0
.l21_4:
    sub x1, x1, #1
    mov x4, xzr
    add x0, x0, #1
    cmp x1, x3
    b.hs .l21_1
    b .l21_2
.l21_0:
    mov x4, x0
.l21_2:
    mov x0, x4
    ret

strstr:
    stp x30, x21, [sp, #-32]!
    stp x20, x19, [sp, #16]
    mov x20, x1
    mov x19, x0
    bl strlen
    mov x21, x0
    mov x0, x20
    bl strlen
    cbz x0, .l22_0
    cmp x21, x0
    b.hs .l22_1
    mov x1, xzr
    b .l22_2
.l22_1:
    mov x8, xzr
.l22_3:
    ldrb w9, [x19, x8]
    ldrb w10, [x20, x8]
    cmp w9, w10
    b.ne .l22_4
    add x8, x8, #1
    cmp x0, x8
    b.ne .l22_3
    b .l22_0
.l22_4:
    sub x21, x21, #1
    mov x1, xzr
    add x19, x19, #1
    cmp x21, x0
    b.hs .l22_1
    b .l22_2
.l22_0:
    mov x1, x19
.l22_2:
    ldp x20, x19, [sp, #16]
    mov x0, x1
    ldp x30, x21, [sp], #32
    ret

strspn:
    ldrb w9, [x0]
    cbz w9, .l23_0
    mov x8, xzr
.l23_1:
    mov x10, x1
.l23_2:
    ldrb w11, [x10], #1
    cbz w11, .l23_3
    cmp w11, w9
    b.ne .l23_2
.l23_3:
    cmp w11, w9
    b.ne .l23_4
    add x8, x8, #1
    ldrb w9, [x0, x8]
    cbnz w9, .l23_1
    b .l23_4
.l23_0:
    mov x8, xzr
.l23_4:
    mov x0, x8
    ret

strcspn:
    ldrb w9, [x0]
    cbz w9, .l24_0
    mov x8, xzr
.l24_1:
    mov x10, x1
.l24_2:
    ldrb w11, [x10], #1
    cbz w11, .l24_3
    cmp w11, w9
    b.ne .l24_2
.l24_3:
    cmp w11, w9
    b.eq .l24_4
    add x8, x8, #1
    ldrb w9, [x0, x8]
    cbnz w9, .l24_1
    b .l24_4
.l24_0:
    mov x8, xzr
.l24_4:
    mov x0, x8
    ret

strpbrk:
    ldrb w8, [x0]
    cbz w8, .l25_0
    mov x9, xzr
.l25_1:
    mov x10, x1
.l25_2:
    ldrb w11, [x10], #1
    cbz w11, .l25_3
    cmp w11, w8
    b.ne .l25_2
.l25_3:
    cmp w11, w8
    b.eq .l25_4
    add x9, x9, #1
    ldrb w8, [x0, x9]
    cbnz w8, .l25_1
.l25_0:
    mov x0, xzr
    ret
.l25_4:
    add x0, x0, x9
    ret

strtok_r:
    cbnz x0, .l26_0
    ldr x0, [x2]
.l26_0:
    ldrb w8, [x0]
    cbz w8, .l26_1
    mov x10, xzr
.l26_2:
    mov x9, x1
.l26_3:
    ldrb w11, [x9], #1
    cbz w11, .l26_4
    cmp w11, w8
    b.ne .l26_3
.l26_4:
    cmp w11, w8
    b.ne .l26_5
    add x10, x10, #1
    ldrb w8, [x0, x10]
    cbnz w8, .l26_2
    b .l26_6
.l26_1:
    mov x10, xzr
.l26_6:
    add x8, x0, x10
    str x8, [x2]
    strb wzr, [x0, x10]
.l26_7:
    mov x0, xzr
.l26_8:
    ret
.l26_5:
    mov x9, xzr
    add x0, x0, x10
.l26_9:
    mov x10, x1
.l26_10:
    ldrb w11, [x10], #1
    cbz w11, .l26_11
    cmp w11, w8
    b.ne .l26_10
.l26_11:
    cmp w11, w8
    b.eq .l26_12
    add x9, x9, #1
    ldrb w8, [x0, x9]
    cbnz w8, .l26_9
.l26_12:
    add x8, x0, x9
    ldrb w10, [x8]
    cmp w10, #0
    cinc x10, x8, ne
    str x10, [x2]
    strb wzr, [x8]
    cbnz x9, .l26_8
    b .l26_7

strtok:
    adrp x2, __lasm_token
    add x2, x2, :lo12:__lasm_token
    b strtok_r

strsep:
    mov x8, x0
    ldr x0, [x0]
    cbz x0, .l28_0
    ldrb w10, [x0]
    cbz w10, .l28_1
    mov x9, xzr
.l28_2:
    mov x11, x1
.l28_3:
    ldrb w12, [x11], #1
    cbz w12, .l28_4
    cmp w12, w10
    b.ne .l28_3
.l28_4:
    cmp w12, w10
    b.eq .l28_5
    add x9, x9, #1
    ldrb w10, [x0, x9]
    cbnz w10, .l28_2
    mov x10, xzr
    add x9, x0, x9
    b .l28_6
.l28_1:
    mov x10, xzr
    mov x9, x0
    b .l28_6
.l28_5:
    add x9, x0, x9
    add x10, x9, #1
.l28_6:
    str x10, [x8]
    strb wzr, [x9]
.l28_0:
    ret

strndup:
    stp x30, x21, [sp, #-32]!
    stp x20, x19, [sp, #16]
    mov x19, x0
    mov x20, xzr
    cbz x1, .l29_0
.l29_1:
    ldrb w8, [x19, x20]
    cbz w8, .l29_0
    add x20, x20, #1
    cmp x1, x20
    b.ne .l29_1
    mov x20, x1
.l29_0:
    add x0, x20, #1
    bl malloc
    mov x21, x0
    cbz x0, .l29_2
    mov x0, x21
    mov x1, x19
    mov x2, x20
    bl memcpy
    strb wzr, [x21, x20]
.l29_2:
    ldp x20, x19, [sp, #16]
    mov x0, x21
    ldp x30, x21, [sp], #32
    ret

strdup:
    mov x1, #-1
    b strndup

__stpcpy_chk:
    stp x30, x21, [sp, #-32]!
    stp x20, x19, [sp, #16]
    mov x19, x0
    mov x0, x1
    mov x21, x2
    mov x20, x1
    bl strlen
    add x8, x0, #1
    cmp x8, x21
    b.hi .l31_0
    ldrb w8, [x20]
    strb w8, [x19]
    cbz w8, .l31_1
    add x8, x20, #1
.l31_2:
    ldrb w9, [x8], #1
    strb w9, [x19, #1]!
    cbnz w9, .l31_2
.l31_1:
    mov x0, x19
    ldp x20, x19, [sp, #16]
    ldp x30, x21, [sp], #32
    ret
.l31_0:
    bl __chk_fail

__strcpy_chk:
    stp x30, x21, [sp, #-32]!
    stp x20, x19, [sp, #16]
    mov x19, x0
    mov x0, x1
    mov x21, x2
    mov x20, x1
    bl strlen
    add x8, x0, #1
    cmp x8, x21
    b.hi .l32_0
    ldrb w8, [x20]
    strb w8, [x19]
    cbz w8, .l32_1
    add x8, x20, #1
    add x9, x19, #1
.l32_2:
    ldrb w10, [x8], #1
    strb w10, [x9], #1
    cbnz w10, .l32_2
.l32_1:
    mov x0, x19
    ldp x20, x19, [sp, #16]
    ldp x30, x21, [sp], #32
    ret
.l32_0:
    bl __chk_fail

__strncpy_chk:
    stp x30, x19, [sp, #-16]!
    cmp x2, x3
    b.hi .l33_0
    mov x19, x0
    bl stpncpy
    mov x0, x19
    ldp x30, x19, [sp], #16
    ret
.l33_0:
    bl __chk_fail

__strcat_chk:
    str x30, [sp, #-48]!
    stp x22, x21, [sp, #16]
    mov x21, x2
    stp x20, x19, [sp, #32]
    mov x20, x1
    mov x19, x0
    bl strlen
    mov x22, x0
    mov x0, x20
    bl strlen
    add x8, x22, x0
    add x8, x8, #1
    cmp x8, x21
    b.hi .l34_0
    mov x0, x19
    bl strlen
    ldrb w8, [x20]
    strb w8, [x19, x0]
    cbz w8, .l34_1
    add x9, x0, x19
    add x8, x20, #1
    add x9, x9, #1
.l34_2:
    ldrb w10, [x8], #1
    strb w10, [x9], #1
    cbnz w10, .l34_2
.l34_1:
    mov x0, x19
    ldp x20, x19, [sp, #32]
    ldp x22, x21, [sp, #16]
    ldr x30, [sp], #48
    ret
.l34_0:
    bl __chk_fail

__strncat_chk:
    str x30, [sp, #-48]!
    stp x22, x21, [sp, #16]
    mov x22, x3
    mov x21, x0
    stp x20, x19, [sp, #32]
    mov x19, x2
    mov x20, x1
    bl strlen
    mov x8, xzr
    cbz x19, .l35_0
.l35_1:
    ldrb w9, [x20, x8]
    cbz w9, .l35_0
    add x8, x8, #1
    cmp x19, x8
    b.ne .l35_1
    mov x8, x19
.l35_0:
    add x8, x0, x8
    add x8, x8, #1
    cmp x8, x22
    b.hi .l35_2
    mov x0, x21
    mov x1, x20
    mov x2, x19
    ldp x20, x19, [sp, #32]
    ldp x22, x21, [sp, #16]
    ldr x30, [sp], #48
    b strncat
.l35_2:
    bl __chk_fail

isdigit:
    sub w8, w0, #48
    cmp w8, #10
    cset w0, lo
    ret

islower:
    sub w8, w0, #97
    cmp w8, #26
    cset w0, lo
    ret

isupper:
    sub w8, w0, #65
    cmp w8, #26
    cset w0, lo
    ret

isalpha:
    orr w8, w0, #0x20
    sub w8, w8, #97
    cmp w8, #26
    cset w0, lo
    ret

isalnum:
    orr w8, w0, #0x20
    sub w9, w0, #48
    sub w8, w8, #97
    cmp w8, #26
    ccmp w9, #10, #0, hs
    cset w0, lo
    ret

isxdigit:
    sub w8, w0, #48
    orr w9, w0, #0x20
    sub w9, w9, #97
    cmp w8, #10
    ccmp w9, #6, #0, hs
    cset w0, lo
    ret

isspace:
    sub w8, w0, #9
    cmp w0, #32
    ccmp w8, #5, #0, ne
    cset w0, lo
    ret

isblank:
    cmp w0, #32
    ccmp w0, #9, #4, ne
    cset w0, eq
    ret

iscntrl:
    mov w8, #127
    cmp w0, #32
    ccmp w0, w8, #4, hs
    cset w0, eq
    ret

isprint:
    sub w8, w0, #32
    cmp w8, #95
    cset w0, lo
    ret

isgraph:
    sub w8, w0, #33
    cmp w8, #94
    cset w0, lo
    ret

ispunct:
    sub w8, w0, #127
    cmn w8, #94
    b.hs .l47_0
    mov w0, wzr
    ret
.l47_0:
    orr w8, w0, #0x20
    sub w9, w0, #58
    sub w8, w8, #123
    cmn w8, #26
    ccmn w9, #10, #2, lo
    cset w0, lo
    ret

tolower:
    sub w8, w0, #91
    cmn w8, #26
    b.lo .l48_0
    adrp x8, __lasm_alphabet
    orr w9, w0, #0x20
    ldr w8, [x8, :lo12:__lasm_alphabet]
    cmp w8, #1
    mov w8, #73
    ccmp w0, w8, #0, eq
    csel w0, w8, w9, eq
.l48_0:
    ret

toupper:
    sub w8, w0, #123
    cmn w8, #26
    b.lo .l49_0
    adrp x8, __lasm_alphabet
    sub w9, w0, #32
    ldr w8, [x8, :lo12:__lasm_alphabet]
    cmp w8, #1
    mov w8, #105
    ccmp w0, w8, #0, eq
    csel w0, w8, w9, eq
.l49_0:
    ret

__chk_fail:
    str x30, [sp, #-16]!
    bl abort

__memcpy_chk:
    cmp x2, x3
    b.hi .l51_0
    b memcpy
.l51_0:
    bl __chk_fail

__memmove_chk:
    cmp x2, x3
    b.hi .l52_0
    b memmove
.l52_0:
    bl __chk_fail

__memset_chk:
    cmp x2, x3
    b.hi .l53_0
    b memset
.l53_0:
    bl __chk_fail

__lasm_token:
    .xword 0
    .balign 4

_exit:
    sxtw x9, w0
    mov x1, xzr
    mov x2, xzr
.l55_0:
    mov x0, x9
    mov w8, #93
    svc #0
    b .l55_0

_Exit:
    sxtw x9, w0
    mov x1, xzr
    mov x2, xzr
.l56_0:
    mov x0, x9
    mov w8, #93
    svc #0
    b .l56_0

atexit:
    mov x1, xzr
    mov x2, xzr
    b __cxa_atexit

exit:
    str x30, [sp, #-32]!
    stp x20, x19, [sp, #16]
    adrp x20, __lasm_last_hooks
    mov w19, w0
    ldr x8, [x20, :lo12:__lasm_last_hooks]
.l58_0:
    ldr w9, [x8, #8]
    cbz w9, .l58_1
    sub w9, w9, #1
    add x10, x8, w9, sxtw #4
    str w9, [x8, #8]
    ldp x11, x0, [x10, #16]
    blr x11
    ldr x8, [x20, :lo12:__lasm_last_hooks]
    b .l58_0
.l58_1:
    ldr x8, [x8]
    cbz x8, .l58_2
    str x8, [x20, :lo12:__lasm_last_hooks]
    b .l58_0
.l58_2:
    sxtw x9, w19
    mov x1, xzr
    mov x2, xzr
.l58_3:
    mov x0, x9
    mov w8, #93
    svc #0
    b .l58_3

abort:
    mov x1, xzr
    mov x2, xzr
.l59_0:
    mov w0, #134
    mov w8, #93
    svc #0
    b .l59_0

__assert_fail:
    str x30, [sp, #-16]!
    mov x4, x0
    adrp x0, .l60_0
    add x0, x0, :lo12:.l60_0
    bl printf
    mov x1, xzr
    mov x2, xzr
.l60_1:
    mov w0, #134
    mov w8, #93
    svc #0
    b .l60_1
    .section .rodata
.l60_0:
    .asciz "%s:%u: %s: Assertion `%s' failed.\n"
    .balign 4

__errno_location:
    adrp x0, __lasm_errno
    add x0, x0, :lo12:__lasm_errno
    ret

__errno:
    adrp x0, __lasm_errno
    add x0, x0, :lo12:__lasm_errno
    ret

__lasm_release:
    mov x8, xzr
    adrp x10, __lasm_free
    add x10, x10, :lo12:__lasm_free
.l63_0:
    mov x9, x8
    ldr x8, [x10]
    cbz x8, .l63_1
    cmp x8, x0
    add x10, x8, #8
    b.lo .l63_0
.l63_1:
    str x8, [x0, #8]
    cbz x8, .l63_2
    ldr x10, [x0]
    add x11, x0, x10
    add x11, x11, #16
    cmp x11, x8
    b.eq .l63_3
.l63_2:
    cbz x9, .l63_4
.l63_5:
    ldr x10, [x9]
    add x11, x9, x10
    add x11, x11, #16
    cmp x11, x0
    b.eq .l63_6
    str x0, [x9, #8]
    ret
.l63_3:
    ldp x11, x8, [x8]
    add x10, x10, x11
    add x10, x10, #16
    stp x10, x8, [x0]
    cbnz x9, .l63_5
.l63_4:
    adrp x8, __lasm_free
    str x0, [x8, :lo12:__lasm_free]
    ret
.l63_6:
    ldr x11, [x0]
    add x10, x10, x11
    add x10, x10, #16
    stp x10, x8, [x9]
    ret

__lasm_grow:
    adrp x11, __lasm_break
    mov x9, x0
    ldr x8, [x11, :lo12:__lasm_break]
    cbnz x8, .l64_0
    mov w8, #214
    mov x0, xzr
    mov x1, xzr
    mov x2, xzr
    svc #0
    add x8, x0, #15
    and x8, x8, #0xfffffffffffffff0
    str x8, [x11, :lo12:__lasm_break]
.l64_0:
    add x10, x9, #16, lsl #12
    mov x1, xzr
    mov x2, xzr
    add x10, x10, #15
    and x12, x10, #0xffffffffffff0000
    add x10, x8, x12
    mov w8, #214
    mov x0, x10
    svc #0
    cmp x10, x0
    b.eq .l64_1
    ldr x8, [x11, :lo12:__lasm_break]
    add x12, x9, #16
    mov x1, xzr
    mov x2, xzr
    add x10, x8, x12
    mov w8, #214
    mov x0, x10
    svc #0
    cmp x10, x0
    b.eq .l64_1
    mov w0, wzr
    ret
.l64_1:
    str x30, [sp, #-16]!
    ldr x0, [x11, :lo12:__lasm_break]
    sub x8, x12, #16
    str x10, [x11, :lo12:__lasm_break]
    str x8, [x0]
    bl __lasm_release
    mov w0, #1
    ldr x30, [sp], #16
    ret

malloc:
    mov w8, #65521
    movk w8, #32767, lsl #16
    cmp x0, x8
    b.lo .l65_0
    mov x0, xzr
    adrp x8, __lasm_errno
    mov w9, #12
    str w9, [x8, :lo12:__lasm_errno]
    ret
.l65_0:
    str x30, [sp, #-48]!
    add w8, w0, #15
    cmp x0, #0
    mov w9, #16
    and x8, x8, #0xfffffff0
    stp x22, x21, [sp, #16]
    adrp x22, __lasm_free
    stp x20, x19, [sp, #32]
    csel x19, x9, x8, eq
    adrp x21, __lasm_free
    add x21, x21, :lo12:__lasm_free
.l65_1:
    ldr x20, [x22, :lo12:__lasm_free]
    cbz x20, .l65_2
    ldr x8, [x20]
    cmp x8, x19
    b.hs .l65_3
.l65_4:
    mov x9, x20
    ldr x20, [x20, #8]
    cbz x20, .l65_2
    ldr x8, [x20]
    cmp x8, x19
    b.lo .l65_4
    b .l65_5
.l65_2:
    mov x0, x19
    bl __lasm_grow
    cbnz w0, .l65_1
    mov x0, xzr
    adrp x8, __lasm_errno
    mov w9, #12
    str w9, [x8, :lo12:__lasm_errno]
    b .l65_6
.l65_5:
    add x21, x9, #8
.l65_3:
    ldr x9, [x20, #8]
    sub x8, x8, x19
    cmp x8, #32
    str x9, [x21]
    b.lo .l65_7
    add x0, x20, x19
    sub x8, x8, #16
    str x19, [x20]
    str x8, [x0, #16]!
    bl __lasm_release
.l65_7:
    add x0, x20, #16
.l65_6:
    ldp x20, x19, [sp, #32]
    ldp x22, x21, [sp, #16]
    ldr x30, [sp], #48
    ret

free:
    cbz x0, .l66_0
    sub x0, x0, #16
    b __lasm_release
.l66_0:
    ret

calloc:
    stp x30, x19, [sp, #-16]!
    umulh x8, x0, x1
    mul x9, x0, x1
    cmp xzr, x8
    csinv x19, x9, xzr, eq
    mov x0, x19
    bl malloc
    cbz x0, .l67_0
    mov w1, wzr
    mov x2, x19
    ldp x30, x19, [sp], #16
    b memset
.l67_0:
    ldp x30, x19, [sp], #16
    ret

realloc:
    cbz x0, .l68_0
    stp x30, x21, [sp, #-32]!
    stp x20, x19, [sp, #16]
    mov x19, x0
    sub x20, x0, #16
    cbz x1, .l68_1
    ldr x9, [x20]
    cmp x9, x1
    b.hs .l68_2
    mov x0, x1
    bl malloc
    cbz x0, .l68_3
    ldur x2, [x19, #-16]
    mov x1, x19
    mov x21, x0
    bl memcpy
    mov x0, x20
    bl __lasm_release
    mov x19, x21
    b .l68_4
.l68_0:
    mov x0, x1
    b malloc
.l68_1:
    mov x0, x20
    bl __lasm_release
.l68_3:
    mov x19, xzr
    b .l68_4
.l68_2:
    add x8, x1, #15
    and x8, x8, #0xfffffffffffffff0
    sub x9, x9, x8
    cmp x9, #32
    b.lo .l68_4
    add x0, x19, x8
    sub x9, x9, #16
    str x9, [x19, x8]
    stur x8, [x19, #-16]
    bl __lasm_release
.l68_4:
    mov x0, x19
    ldp x20, x19, [sp, #16]
    ldp x30, x21, [sp], #32
    ret

aligned_alloc:
    stp x30, x21, [sp, #-32]!
    stp x20, x19, [sp, #16]
    cmp x0, #16
    mov x20, x1
    b.hi .l69_0
    mov x0, x20
    ldp x20, x19, [sp, #16]
    ldp x30, x21, [sp], #32
    b malloc
.l69_0:
    add x8, x0, x20
    mov x21, x0
    add x0, x8, #32
    bl malloc
    mov x19, x0
    cbz x0, .l69_1
    udiv x8, x19, x21
    msub x8, x8, x21, x19
    cbz x8, .l69_2
    mov x0, x19
    add x8, x21, x19
    neg x10, x21
    ldr x9, [x0, #-16]!
    add x8, x8, #31
    and x21, x8, x10
    add x8, x19, x9
    sub x9, x21, x19
    sub x8, x8, x21
    sub x9, x9, #16
    stur x8, [x21, #-16]
    str x9, [x0]
    bl __lasm_release
    mov x19, x21
.l69_2:
    add x8, x20, #15
    ldur x9, [x19, #-16]
    and x8, x8, #0xfffffffffffffff0
    sub x9, x9, x8
    cmp x9, #32
    b.lo .l69_1
    add x0, x19, x8
    sub x9, x9, #16
    str x9, [x19, x8]
    stur x8, [x19, #-16]
    bl __lasm_release
.l69_1:
    mov x0, x19
    ldp x20, x19, [sp, #16]
    ldp x30, x21, [sp], #32
    ret

memalign:
    b aligned_alloc

posix_memalign:
    stp x30, x19, [sp, #-16]!
    mov x19, x0
    mov x0, x1
    mov x1, x2
    bl aligned_alloc
    cbz x0, .l71_0
    mov x8, x0
    mov w0, wzr
    str x8, [x19]
    b .l71_1
.l71_0:
    mov w0, #12
.l71_1:
    ldp x30, x19, [sp], #16
    ret

abs:
    cmp w0, #0
    cneg w0, w0, mi
    ret

labs:
    cmp x0, #0
    cneg x0, x0, mi
    ret

llabs:
    cmp x0, #0
    cneg x0, x0, mi
    ret

__lasm_number:
    str x30, [sp, #-64]!
    stp x24, x23, [sp, #16]
    mov w23, w2
    add x24, x0, #1
    stp x22, x21, [sp, #32]
    mov x22, x0
    mov x21, x1
    stp x20, x19, [sp, #48]
    mov w20, w4
    mov x19, x3
.l75_0:
    ldurb w0, [x24, #-1]
    bl isspace
    add x24, x24, #1
    cbnz w0, .l75_0
    ldurb w8, [x24, #-2]
    mov w9, #43
    cmp w8, #45
    ccmp w8, w9, #4, ne
    cset w11, eq
    cinc x10, x24, eq
    tst w23, #0xffffffef
    b.ne .l75_1
    ldurb w9, [x10, #-2]
    cmp w9, #48
    b.ne .l75_1
    add x9, x24, x11
    ldurb w12, [x9, #-1]
    and w12, w12, #0xffffffdf
    cmp w12, #88
    b.ne .l75_1
    ldrb w12, [x9]
    sub w13, w12, #48
    cmp w13, #10
    b.lo .l75_2
    orr w12, w12, #0x20
    sub w12, w12, #97
    cmp w12, #6
    b.hs .l75_1
.l75_2:
    mov w23, #16
    b .l75_3
.l75_1:
    tst w23, #0xfffffffd
    b.ne .l75_4
    tbz w20, #1, .l75_4
    ldurb w9, [x10, #-2]
    cmp w9, #48
    b.ne .l75_4
    add x9, x24, x11
    ldurb w11, [x9, #-1]
    and w11, w11, #0xffffffdf
    cmp w11, #66
    b.ne .l75_4
    ldrb w11, [x9]
    and w11, w11, #0xfe
    cmp w11, #48
    b.ne .l75_4
    mov w23, #2
    b .l75_3
.l75_4:
    sub x9, x10, #2
    cbnz w23, .l75_3
    ldurb w10, [x10, #-2]
    mov w11, #8
    cmp w10, #48
    mov w10, #10
    csel w23, w11, w10, eq
.l75_3:
    sxtw x12, w23
    mov w11, wzr
    mov x10, xzr
    mov w13, #99
.l75_5:
    ldrb w14, [x9]
    orr w15, w14, #0x20
    sub w14, w14, #48
    sub w16, w15, #97
    sub w15, w15, #87
    cmp w16, #26
    csel w15, w15, w13, lo
    cmp w14, #10
    csel w14, w14, w15, lo
    cmp w14, w12
    b.hs .l75_6
    mul x15, x10, x12
    add x22, x9, #1
    mov x9, x22
    umulh x16, x10, x12
    adds x17, x15, w14, uxtw
    cmp xzr, x16
    cset w16, ne
    csel x10, x10, x17, ne
    cmn x15, w14, uxtw
    csinc w14, w16, wzr, lo
    orr w11, w11, w14
    b .l75_5
.l75_6:
    cbz x21, .l75_7
    str x22, [x21]
.l75_7:
    cmp w8, #45
    cset w9, eq
    and w9, w20, w9
    add x12, x9, x19
    cbnz w11, .l75_8
    cmp x10, x12
    b.hi .l75_8
    cmp w8, #45
    cneg x0, x10, eq
    b .l75_9
.l75_8:
    adrp x8, __lasm_errno
    mov w10, #34
    cmp w9, #0
    str w10, [x8, :lo12:__lasm_errno]
    csneg x0, x19, x12, eq
.l75_9:
    ldp x20, x19, [sp, #48]
    ldp x22, x21, [sp, #32]
    ldp x24, x23, [sp, #16]
    ldr x30, [sp], #64
    ret

strtoll:
    mov x3, #9223372036854775807
    mov w4, #1
    b __lasm_number

__isoc23_strtoll:
    mov x3, #9223372036854775807
    mov w4, #3
    b __lasm_number

strtoull:
    mov x3, #-1
    mov w4, wzr
    b __lasm_number

__isoc23_strtoull:
    mov x3, #-1
    mov w4, #2
    b __lasm_number

strtol:
    mov x3, #9223372036854775807
    mov w4, #1
    b __lasm_number

__isoc23_strtol:
    mov x3, #9223372036854775807
    mov w4, #3
    b __lasm_number

strtoul:
    mov x3, #-1
    mov w4, wzr
    b __lasm_number

__isoc23_strtoul:
    mov x3, #-1
    mov w4, #2
    b __lasm_number

atoi:
    str x30, [sp, #-16]!
    mov x1, xzr
    mov w2, #10
    mov x3, #9223372036854775807
    mov w4, #1
    bl __lasm_number
    ldr x30, [sp], #16
    ret

atol:
    mov x1, xzr
    mov w2, #10
    mov x3, #9223372036854775807
    mov w4, #1
    b __lasm_number

atoll:
    mov x1, xzr
    mov w2, #10
    mov x3, #9223372036854775807
    mov w4, #1
    b __lasm_number

qsort:
    sub sp, sp, #192
    stp x20, x19, [sp, #176]
    mul x19, x2, x1
    stp x22, x21, [sp, #160]
    mov x21, x0
    stp x29, x30, [sp, #96]
    stp x28, x27, [sp, #112]
    stp x26, x25, [sp, #128]
    mov x0, x19
    stp x24, x23, [sp, #144]
    mov x23, x2
    str x3, [sp, #88]
    mov x24, x1
    bl malloc
    cmp x24, #2
    mov x20, x0
    b.lo .l87_0
    cbz x23, .l87_0
    cbz x20, .l87_0
    lsl x8, x23, #1
    mov w10, #1
    mov x28, x20
    stp x19, x21, [sp, #8]
    stp x20, x8, [sp, #24]
    str x24, [sp, #40]
.l87_1:
    ldr x9, [sp, #32]
    mov x22, xzr
    mov x25, x28
    mov x28, x21
    str x25, [sp, #80]
    mul x9, x9, x10
    stp x9, x10, [sp, #48]
    lsl x9, x10, #1
    str x9, [sp, #64]
.l87_2:
    ldr x9, [sp, #64]
    add x8, x22, x10
    cmp x8, x24
    add x9, x22, x9
    csel x19, x8, x24, lo
    cmp x9, x24
    str x9, [sp, #72]
    csel x24, x9, x24, lo
    cmp x22, x24
    b.hs .l87_3
    ldr x20, [sp, #80]
    mov x21, x19
    mov x26, x22
.l87_4:
    cmp x21, x24
    b.ne .l87_5
    madd x0, x22, x23, x25
    add x29, x26, #1
    mov x27, x24
    b .l87_6
.l87_5:
    cmp x26, x19
    b.hs .l87_7
    madd x0, x26, x23, x28
    ldr x8, [sp, #88]
    madd x1, x21, x23, x28
    blr x8
    cmp w0, #1
    b.lt .l87_8
    add x27, x21, #1
    mov x0, x20
    b .l87_9
.l87_7:
    madd x0, x22, x23, x25
    add x27, x21, #1
.l87_9:
    mov x29, x26
    mov x26, x21
.l87_6:
    madd x1, x26, x23, x28
    mov x2, x23
    bl memcpy
    add x22, x22, #1
    add x20, x20, x23
    mov x21, x27
    cmp x22, x24
    mov x26, x29
    b.lo .l87_4
    b .l87_3
.l87_8:
    add x29, x26, #1
    mov x27, x21
    mov x0, x20
    b .l87_6
.l87_3:
    ldp x24, x8, [sp, #40]
    ldr x10, [sp, #56]
    ldp x22, x9, [sp, #72]
    cmp x22, x24
    add x9, x9, x8
    str x9, [sp, #80]
    b.lo .l87_2
    ldr x10, [sp, #64]
    mov x21, x25
    cmp x10, x24
    b.lo .l87_1
    ldp x0, x20, [sp, #16]
    cmp x25, x0
    b.eq .l87_10
    ldr x2, [sp, #8]
    mov x1, x25
    bl memcpy
    b .l87_10
.l87_0:
    cbz x20, .l87_11
.l87_10:
    sub x0, x20, #16
    ldp x20, x19, [sp, #176]
    ldp x22, x21, [sp, #160]
    ldp x24, x23, [sp, #144]
    ldp x26, x25, [sp, #128]
    ldp x28, x27, [sp, #112]
    ldp x29, x30, [sp, #96]
    add sp, sp, #192
    b __lasm_release
.l87_11:
    ldp x20, x19, [sp, #176]
    ldp x22, x21, [sp, #160]
    ldp x24, x23, [sp, #144]
    ldp x26, x25, [sp, #128]
    ldp x28, x27, [sp, #112]
    ldp x29, x30, [sp, #96]
    add sp, sp, #192
    ret

bsearch:
    str x30, [sp, #-64]!
    stp x24, x23, [sp, #16]
    stp x22, x21, [sp, #32]
    stp x20, x19, [sp, #48]
    cbz x2, .l88_0
    mov x19, x4
    mov x20, x3
    mov x23, x2
    mov x21, x1
    mov x22, x0
.l88_1:
    lsr x8, x23, #1
    mov x0, x22
    madd x24, x8, x20, x21
    mov x1, x24
    blr x19
    cbz w0, .l88_2
    cmp w0, #0
    add x9, x24, x20
    cset w8, gt
    csel x21, x9, x21, gt
    sub x8, x23, x8
    lsr x23, x8, #1
    cmp x8, #1
    b.hi .l88_1
.l88_0:
    mov x24, xzr
.l88_2:
    mov x0, x24
    ldp x20, x19, [sp, #48]
    ldp x22, x21, [sp, #32]
    ldp x24, x23, [sp, #16]
    ldr x30, [sp], #64
    ret

srand:
    cmp w0, #1
    mov x11, #-9223372036854775805
    mov x8, xzr
    mov w9, #16807
    adrp x10, __lasm_random
    add x10, x10, :lo12:__lasm_random
    csinc w13, w0, wzr, hi
    movk x11, #1, lsl #32
    mov w12, #2147483647
.l89_0:
    smull x14, w13, w9
    str w13, [x10, x8]
    add x8, x8, #4
    smulh x15, x14, x11
    smaddl x15, w13, w9, x15
    lsr x16, x15, #63
    lsr x15, x15, #30
    add w15, w15, w16
    add w15, w15, w15, lsl #31
    add w13, w14, w15
    add w14, w13, w12
    cmp w13, #0
    csel w13, w14, w13, lt
    cmp x8, #124
    b.ne .l89_0
    stp x30, x19, [sp, #-16]!
    adrp x8, __lasm_random_at
    mov w9, #3
    mov w19, #310
    str w9, [x8, :lo12:__lasm_random_at]
.l89_1:
    bl rand
    subs w19, w19, #1
    b.ne .l89_1
    ldp x30, x19, [sp], #16
    ret

rand:
    stp x30, x19, [sp, #-16]!
    adrp x19, __lasm_random
    add x19, x19, :lo12:__lasm_random
    ldp w8, w9, [x19]
    orr w8, w8, w9
    cbnz w8, .l90_0
    mov w0, #1
    bl srand
.l90_0:
    adrp x8, __lasm_random_at
    mov w10, #-3
    mov w11, #28
    ldr w9, [x8, :lo12:__lasm_random_at]
    cmp x9, #3
    csel w10, w11, w10, lo
    ldr w11, [x19, x9, lsl #2]
    cmp w9, #30
    add w10, w10, w9
    ldr w10, [x19, w10, uxtw #2]
    add w10, w11, w10
    str w10, [x19, x9, lsl #2]
    csinc w9, wzr, w9, eq
    lsr w0, w10, #1
    str w9, [x8, :lo12:__lasm_random_at]
    ldp x30, x19, [sp], #16
    ret

random:
    str x30, [sp, #-16]!
    bl rand
    mov w0, w0
    ldr x30, [sp], #16
    ret

srandom:
    b srand

__lasm_hooks:
    .zero 528
    .balign 4

__lasm_last_hooks:
    .xword __lasm_hooks
    .balign 4

__lasm_errno:
    .word 0
    .balign 4

__lasm_free:
    .xword 0
    .balign 4

__lasm_break:
    .xword 0
    .balign 4

__lasm_random:
    .zero 124
    .balign 4

__lasm_random_at:
    .word 0
    .balign 4

__lasm_variable:
    adrp x9, environ
    ldr x8, [x9, :lo12:environ]
    cbnz x8, .l100_0
    adrp x8, __lasm_no_variables
    add x8, x8, :lo12:__lasm_no_variables
    str x8, [x9, :lo12:environ]
.l100_0:
    ldr x9, [x8]
    cbz x9, .l100_1
.l100_2:
    mov x10, xzr
    cbz x1, .l100_3
.l100_4:
    ldrb w11, [x9, x10]
    ldrb w12, [x0, x10]
    cmp w11, w12
    b.ne .l100_3
    add x10, x10, #1
    cmp x1, x10
    b.ne .l100_4
    b .l100_5
.l100_3:
    cmp x10, x1
    b.ne .l100_6
.l100_5:
    ldrb w9, [x9, x1]
    cmp w9, #61
    b.eq .l100_1
.l100_6:
    ldr x9, [x8, #8]!
    cbnz x9, .l100_2
.l100_1:
    mov x0, x8
    ret

getenv:
    str x30, [sp, #-32]!
    stp x20, x19, [sp, #16]
    mov x19, x0
    bl strlen
    mov x20, x0
    mov x0, x19
    mov x1, x20
    bl __lasm_variable
    ldr x8, [x0]
    cmp x8, #0
    add x8, x8, x20
    ccmp x20, #0, #4, ne
    ldp x20, x19, [sp, #16]
    csinc x0, xzr, x8, eq
    ldr x30, [sp], #32
    ret

secure_getenv:
    str x30, [sp, #-32]!
    stp x20, x19, [sp, #16]
    mov x19, x0
    bl strlen
    mov x20, x0
    mov x0, x19
    mov x1, x20
    bl __lasm_variable
    ldr x8, [x0]
    cmp x8, #0
    add x8, x8, x20
    ccmp x20, #0, #4, ne
    ldp x20, x19, [sp, #16]
    csinc x0, xzr, x8, eq
    ldr x30, [sp], #32
    ret

putenv:
    str x30, [sp, #-48]!
    stp x20, x19, [sp, #32]
    mov x19, x0
    mov x1, xzr
    stp x22, x21, [sp, #16]
    cbz x0, .l103_0
.l103_1:
    ldrb w8, [x19, x1]
    cbz w8, .l103_0
    cmp w8, #61
    b.eq .l103_0
    add x1, x1, #1
    b .l103_1
.l103_0:
    mov x0, x19
    bl __lasm_variable
    ldr x9, [x0]
    mov x8, x0
    cbz x9, .l103_2
    mov w0, wzr
    str x19, [x8]
    b .l103_3
.l103_2:
    adrp x22, environ
    ldr x9, [x22, :lo12:environ]
    sub x20, x8, x9
    add x0, x20, #16
    bl malloc
    cbz x0, .l103_4
    ldr x1, [x22, :lo12:environ]
    mov x2, x20
    mov x21, x0
    bl memcpy
    mov w0, wzr
    add x8, x21, x20
    stp x19, xzr, [x8]
    str x21, [x22, :lo12:environ]
    b .l103_3
.l103_4:
    adrp x8, __lasm_errno
    mov w9, #12
    mov w0, #-1
    str w9, [x8, :lo12:__lasm_errno]
.l103_3:
    ldp x20, x19, [sp, #32]
    ldp x22, x21, [sp, #16]
    ldr x30, [sp], #48
    ret

setenv:
    stp x30, x23, [sp, #-48]!
    stp x20, x19, [sp, #32]
    mov x19, x1
    stp x22, x21, [sp, #16]
    cbz x0, .l104_0
    mov w23, w2
    mov x20, x0
    mov x21, xzr
.l104_1:
    ldrb w8, [x20, x21]
    cbz w8, .l104_2
    cmp w8, #61
    b.eq .l104_2
    add x21, x21, #1
    b .l104_1
.l104_2:
    mov x0, x19
    bl strlen
    cbz x21, .l104_3
    ldrb w8, [x20, x21]
    cbnz w8, .l104_3
    mov x22, x0
    cbz w23, .l104_4
.l104_5:
    add x8, x22, x21
    add x0, x8, #2
    bl malloc
    cbz x0, .l104_6
    mov x1, x20
    mov x2, x21
    mov x23, x0
    bl memcpy
    add x0, x23, x21
    mov w8, #61
    add x2, x22, #1
    mov x1, x19
    strb w8, [x0], #1
    bl memcpy
    ldp x20, x19, [sp, #32]
    mov x0, x23
    ldp x22, x21, [sp, #16]
    ldp x30, x23, [sp], #48
    b putenv
.l104_0:
    mov x0, x19
    bl strlen
.l104_3:
    adrp x8, __lasm_errno
    mov w9, #22
.l104_7:
    str w9, [x8, :lo12:__lasm_errno]
    mov w0, #-1
.l104_8:
    ldp x20, x19, [sp, #32]
    ldp x22, x21, [sp, #16]
    ldp x30, x23, [sp], #48
    ret
.l104_4:
    mov x0, x20
    mov x1, x21
    bl __lasm_variable
    ldr x8, [x0]
    cbz x8, .l104_5
    mov w0, wzr
    b .l104_8
.l104_6:
    adrp x8, __lasm_errno
    mov w9, #12
    b .l104_7

unsetenv:
    cbz x0, .l105_0
    mov x1, xzr
.l105_1:
    ldrb w8, [x0, x1]
    cbz w8, .l105_2
    cmp w8, #61
    b.eq .l105_2
    add x1, x1, #1
    b .l105_1
.l105_2:
    cbz x1, .l105_0
    ldrb w8, [x0, x1]
    cbz w8, .l105_3
.l105_0:
    adrp x8, __lasm_errno
    mov w9, #22
    mov w0, #-1
    str w9, [x8, :lo12:__lasm_errno]
    ret
.l105_3:
    str x30, [sp, #-16]!
    bl __lasm_variable
    ldr x8, [x0]
    cbz x8, .l105_4
    add x8, x0, #8
.l105_5:
    ldr x9, [x8]
    stur x9, [x8, #-8]
    add x8, x8, #8
    cbnz x9, .l105_5
.l105_4:
    mov w0, wzr
    ldr x30, [sp], #16
    ret

clearenv:
    adrp x8, environ
    mov w0, wzr
    adrp x9, __lasm_no_variables
    add x9, x9, :lo12:__lasm_no_variables
    str x9, [x8, :lo12:environ]
    ret

__lasm_no_variables:
    .zero 8
    .balign 4

environ:
    .xword __lasm_no_variables
    .balign 4

fwrite:
    mul x12, x2, x1
    mov x9, x1
    cbz x12, .l109_0
    mov x10, x0
    mov x11, xzr
.l109_1:
    mov x0, x3
    sub x2, x12, x11
    add x1, x10, x11
    mov w8, #64
    svc #0
    cmp x0, #0
    b.le .l109_2
    add x11, x0, x11
    cmp x11, x12
    b.lo .l109_1
    b .l109_3
.l109_0:
    mov x11, xzr
    b .l109_3
.l109_2:
    cmp x3, #63
    b.hi .l109_3
    mov w8, #1
    adrp x10, __lasm_unwritten
    lsl x8, x8, x3
    ldr x12, [x10, :lo12:__lasm_unwritten]
    orr x8, x12, x8
    str x8, [x10, :lo12:__lasm_unwritten]
.l109_3:
    cbz x9, .l109_4
    udiv x0, x11, x9
    ret
.l109_4:
    mov x0, xzr
    ret

fputc:
    sub sp, sp, #16
    mov x9, x1
    strb w0, [sp, #12]
    add x1, sp, #12
    mov x0, x9
    mov w8, #64
    mov w2, #1
    svc #0
    cmp x9, #63
    b.hi .l110_0
    cmp x0, #0
    b.gt .l110_0
    mov w8, #1
    adrp x10, __lasm_unwritten
    lsl x8, x8, x9
    ldr x9, [x10, :lo12:__lasm_unwritten]
    orr x8, x9, x8
    str x8, [x10, :lo12:__lasm_unwritten]
.l110_0:
    ldrb w8, [sp, #12]
    cmp x0, #1
    csinv w0, w8, wzr, ge
    add sp, sp, #16
    ret

putc:
    sub sp, sp, #16
    mov x9, x1
    strb w0, [sp, #12]
    add x1, sp, #12
    mov x0, x9
    mov w8, #64
    mov w2, #1
    svc #0
    cmp x9, #63
    b.hi .l111_0
    cmp x0, #0
    b.gt .l111_0
    mov w8, #1
    adrp x10, __lasm_unwritten
    lsl x8, x8, x9
    ldr x9, [x10, :lo12:__lasm_unwritten]
    orr x8, x9, x8
    str x8, [x10, :lo12:__lasm_unwritten]
.l111_0:
    ldrb w8, [sp, #12]
    cmp x0, #1
    csinv w0, w8, wzr, ge
    add sp, sp, #16
    ret

putchar:
    sub sp, sp, #16
    strb w0, [sp, #12]
    mov w0, #1
    add x1, sp, #12
    mov w8, #64
    mov w2, #1
    svc #0
    cmp x0, #0
    b.gt .l112_0
    adrp x8, __lasm_unwritten
    ldr x9, [x8, :lo12:__lasm_unwritten]
    orr x9, x9, #0x2
    str x9, [x8, :lo12:__lasm_unwritten]
.l112_0:
    ldrb w8, [sp, #12]
    cmp x0, #1
    csinv w0, w8, wzr, ge
    add sp, sp, #16
    ret

fputs:
    str x30, [sp, #-32]!
    stp x20, x19, [sp, #16]
    mov x19, x1
    mov x20, x0
    bl strlen
    mov x9, x0
    mov x10, xzr
    cbz x0, .l113_0
.l113_1:
    mov x0, x19
    sub x2, x9, x10
    add x1, x20, x10
    mov w8, #64
    svc #0
    cmp x0, #0
    b.le .l113_2
    add x10, x0, x10
    cmp x10, x9
    b.lo .l113_1
    b .l113_0
.l113_2:
    cmp x19, #63
    b.hi .l113_0
    mov w8, #1
    adrp x11, __lasm_unwritten
    lsl x8, x8, x19
    ldr x12, [x11, :lo12:__lasm_unwritten]
    orr x8, x12, x8
    str x8, [x11, :lo12:__lasm_unwritten]
.l113_0:
    ldp x20, x19, [sp, #16]
    cmp x10, x9
    mov w8, #1
    cneg w0, w8, ne
    ldr x30, [sp], #32
    ret

fflush:
    mov w0, wzr
    ret

__lasm_put:
    str x30, [sp, #-32]!
    ldr x3, [x0, #40]
    stp x20, x19, [sp, #16]
    mov x19, x2
    mov x20, x0
    mov x9, x1
    cbz x3, .l115_0
    mov x0, x20
    mov x2, x19
    mov x1, x9
    ldp x20, x19, [sp, #16]
    ldr x30, [sp], #32
    br x3
.l115_0:
    ldr x8, [x20, #24]
    ldr x0, [x20, #8]
    add x8, x8, x19
    str x8, [x20, #24]
    cbz x0, .l115_1
    ldr x8, [x20, #16]
    mov x1, x9
    cmp x8, x19
    csel x19, x8, x19, lo
    mov x2, x19
    bl memcpy
    ldp x8, x9, [x20, #8]
    add x8, x8, x19
    sub x9, x9, x19
    stp x8, x9, [x20, #8]
    b .l115_2
.l115_1:
    ldr x11, [x20, #32]
    add x8, x11, x19
    cmp x8, #257
    b.lo .l115_3
    cbz x11, .l115_4
    mov x12, x20
    mov x13, xzr
    ldr x10, [x12], #52
.l115_5:
    mov x0, x10
    sub x2, x11, x13
    add x1, x12, x13
    mov w8, #64
    svc #0
    cmp x0, #0
    b.le .l115_6
    add x13, x0, x13
    cmp x13, x11
    b.lo .l115_5
    b .l115_4
.l115_6:
    cmp x10, #63
    b.hi .l115_4
    mov w8, #1
    adrp x11, __lasm_unwritten
    lsl x8, x8, x10
    ldr x10, [x11, :lo12:__lasm_unwritten]
    orr x8, x10, x8
    str x8, [x11, :lo12:__lasm_unwritten]
.l115_4:
    mov x11, xzr
    str xzr, [x20, #32]
.l115_3:
    cmp x19, #257
    b.lo .l115_7
    ldr x10, [x20]
    mov x11, xzr
.l115_8:
    mov x0, x10
    sub x2, x19, x11
    add x1, x9, x11
    mov w8, #64
    svc #0
    cmp x0, #0
    b.le .l115_9
    add x11, x0, x11
    cmp x11, x19
    b.lo .l115_8
    b .l115_2
.l115_7:
    add x8, x20, x11
    mov x1, x9
    mov x2, x19
    add x0, x8, #52
    bl memcpy
    ldr x8, [x20, #32]
    add x8, x8, x19
    str x8, [x20, #32]
    b .l115_2
.l115_9:
    cmp x10, #63
    b.hi .l115_2
    mov w8, #1
    adrp x9, __lasm_unwritten
    lsl x8, x8, x10
    ldr x10, [x9, :lo12:__lasm_unwritten]
    orr x8, x10, x8
    str x8, [x9, :lo12:__lasm_unwritten]
.l115_2:
    ldp x20, x19, [sp, #16]
    ldr x30, [sp], #32
    ret

__lasm_repeat:
    str x30, [sp, #-32]!
    cmp x2, #1
    stp x20, x19, [sp, #16]
    strb w1, [sp, #12]
    b.lt .l116_0
    mov x19, x0
    add x20, x2, #1
.l116_1:
    add x1, sp, #12
    mov x0, x19
    mov w2, #1
    bl __lasm_put
    sub x20, x20, #1
    cmp x20, #1
    b.hi .l116_1
.l116_0:
    ldp x20, x19, [sp, #16]
    ldr x30, [sp], #32
    ret

puts:
    sub sp, sp, #352
    mov w8, #1
    str x29, [sp, #320]
    stp x30, x19, [sp, #336]
    mov x19, x0
    stp x8, xzr, [sp, #8]
    stp xzr, xzr, [sp, #32]
    str xzr, [sp, #48]
    bl strlen
    mov x2, x0
    add x0, sp, #8
    mov x1, x19
    add x19, sp, #8
    bl __lasm_put
    adrp x1, .l117_0
    add x1, x1, :lo12:.l117_0
    add x0, sp, #8
    mov w2, #1
    bl __lasm_put
    ldr x10, [sp, #40]
    cbz x10, .l117_1
    ldr x9, [sp, #8]
    mov x11, xzr
    add x12, x19, #52
.l117_2:
    mov x0, x9
    sub x2, x10, x11
    add x1, x12, x11
    mov w8, #64
    svc #0
    cmp x0, #0
    b.le .l117_3
    add x11, x0, x11
    cmp x11, x10
    b.lo .l117_2
    b .l117_1
.l117_3:
    cmp x9, #63
    b.hi .l117_1
    mov w8, #1
    adrp x10, __lasm_unwritten
    lsl x8, x8, x9
    ldr x9, [x10, :lo12:__lasm_unwritten]
    orr x8, x9, x8
    str x8, [x10, :lo12:__lasm_unwritten]
.l117_1:
    ldp x30, x19, [sp, #336]
    ldr w0, [sp, #32]
    ldr x29, [sp, #320]
    add sp, sp, #352
    ret
    .section .rodata
.l117_0:
    .asciz "\n"
    .balign 4

__lasm_field:
    str x30, [sp, #-80]!
    stp x22, x21, [sp, #48]
    mov x21, x0
    mov x0, x3
    stp x26, x25, [sp, #16]
    mov x22, x4
    mov w26, w1
    stp x24, x23, [sp, #32]
    mov x23, x3
    mov x24, x2
    stp x20, x19, [sp, #64]
    mov x19, x6
    mov x20, x5
    bl strlen
    add x8, x22, x19
    ldr x9, [x21, #40]
    mov x25, x0
    add x8, x8, x0
    sub x24, x24, x8
    cbz x9, .l118_0
    cmp x19, #1
    b.lt .l118_0
    mov x8, x20
    mov x9, x19
.l118_1:
    ldrb w10, [x8], #1
    and w10, w10, #0xc0
    cmp w10, #128
    cinc x24, x24, eq
    subs x9, x9, #1
    b.ne .l118_1
.l118_0:
    mov x0, x21
    tbnz w26, #0, .l118_2
    mov w1, #32
    mov x2, x24
    bl __lasm_repeat
    mov x0, x21
    mov x1, x23
    mov x2, x25
    bl __lasm_put
    mov x0, x21
    mov w1, #48
    mov x2, x22
    bl __lasm_repeat
    mov x0, x21
    mov x1, x20
    mov x2, x19
    ldp x20, x19, [sp, #64]
    ldp x22, x21, [sp, #48]
    ldp x24, x23, [sp, #32]
    ldp x26, x25, [sp, #16]
    ldr x30, [sp], #80
    b __lasm_put
.l118_2:
    mov x1, x23
    mov x2, x25
    bl __lasm_put
    mov x0, x21
    mov w1, #48
    mov x2, x22
    bl __lasm_repeat
    mov x0, x21
    mov x1, x20
    mov x2, x19
    bl __lasm_put
    mov x0, x21
    mov x2, x24
    mov w1, #32
    ldp x20, x19, [sp, #64]
    ldp x22, x21, [sp, #48]
    ldp x24, x23, [sp, #32]
    ldp x26, x25, [sp, #16]
    ldr x30, [sp], #80
    b __lasm_repeat

__lasm_grouped:
    str x30, [sp, #-96]!
    stp x22, x21, [sp, #64]
    mov x22, x0
    mov x0, x4
    stp x28, x27, [sp, #16]
    mov x21, x3
    stp x26, x25, [sp, #32]
    stp x24, x23, [sp, #48]
    mov x23, x2
    mov x24, x1
    stp x20, x19, [sp, #80]
    mov w19, w5
    mov x20, x4
    bl strlen
    mov x26, x22
    cbz x23, .l119_0
    mov x25, x0
    adrp x27, __lasm_rules
    adrp x28, .l119_1
    add x28, x28, :lo12:.l119_1
    mov x26, x22
.l119_2:
    ldrb w8, [x24]
    cbz w19, .l119_3
    ldr x9, [x27, :lo12:__lasm_rules]
    cbz x9, .l119_4
    add x8, x9, x8, lsl #2
    ldur w8, [x8, #-20]
    add x9, x9, x8
    b .l119_5
.l119_3:
    strb w8, [x26], #1
    b .l119_6
.l119_4:
    add x8, x28, x8, lsl #1
    sub x9, x8, #96
.l119_5:
    ldrb w8, [x9]
    cbz w8, .l119_6
    add x9, x9, #1
.l119_7:
    strb w8, [x26], #1
    ldrb w8, [x9], #1
    cbnz w8, .l119_7
.l119_6:
    subs x23, x23, #1
    b.eq .l119_8
    cbz x25, .l119_8
    ldrb w10, [x21]
    sub w8, w10, #127
    cmn w8, #126
    b.lo .l119_8
    mov x8, x23
    mov x9, x21
.l119_9:
    sub x8, x8, x10
    cmp x8, #1
    b.lt .l119_10
    mov x10, x9
    ldrb w11, [x10, #1]!
    cmp w11, #0
    csel x9, x9, x10, eq
    ldrb w10, [x9]
    sub w11, w10, #127
    cmn w11, #126
    b.hs .l119_9
    b .l119_8
.l119_10:
    cbnz x8, .l119_8
    mov x0, x26
    mov x1, x20
    mov x2, x25
    bl memcpy
    add x26, x26, x25
.l119_8:
    add x24, x24, #1
    cbnz x23, .l119_2
.l119_0:
    sub x0, x26, x22
    ldp x20, x19, [sp, #80]
    ldp x22, x21, [sp, #64]
    ldp x24, x23, [sp, #48]
    ldp x26, x25, [sp, #32]
    ldp x28, x27, [sp, #16]
    ldr x30, [sp], #96
    ret
    .section .rodata
.l119_1:
    .asciz "0\0001\0002\0003\0004\0005\0006\0007\0008\0009"
    .balign 4

__lasm_digits:
    str x29, [sp, #-16]!
    sub sp, sp, #1, lsl #12
    sub sp, sp, #1136
    ldp w9, w8, [x0]
    ldp w10, w11, [x0, #8]
    stp w9, w8, [sp, #16]
    orr w8, w8, w9
    orr w12, w10, w11
    stp w10, w11, [sp, #24]
    orr w8, w8, w12
    cbz w8, .l120_0
    ldr w10, [x0, #16]
    lsr w13, w10, #31
    tbz w10, #31, .l120_1
    tbnz w9, #0, .l120_1
    add x11, sp, #16
.l120_2:
    mov x8, xzr
.l120_3:
    add x12, x11, x8
    add x8, x8, #4
    ldr w13, [x12, #4]
    cmp x8, #12
    extr w9, w13, w9, #1
    str w9, [x12]
    mov w9, w13
    b.ne .l120_3
    ldr w8, [sp, #28]
    cmn w10, #1
    cset w13, lt
    cmn w10, #2
    lsr w8, w8, #1
    str w8, [sp, #28]
    add w8, w10, #1
    b.gt .l120_4
    ldr w9, [sp, #16]
    mov w10, w8
    tbz w9, #0, .l120_2
    b .l120_4
.l120_0:
    mov w8, #48
    mov w0, #1
    strb w8, [x1]
    mov w8, #1
    b .l120_5
.l120_1:
    mov w8, w10
.l120_4:
    mov x12, #23123
    mov x10, #64010
    mov w11, #51712
    movk x12, #41115, lsl #16
    movk x10, #19330, lsl #16
    mov w9, wzr
    movk x12, #47151, lsl #32
    mov w17, #3
    movk w11, #15258, lsl #16
    add x14, sp, #16
    movk x12, #68, lsl #48
    movk x10, #4, lsl #32
    add x15, sp, #32
.l120_6:
    mov x16, x17
    ldr w17, [x14, x17, lsl #2]
    cmp w9, #1
    lsr x18, x17, #16
    b.lt .l120_7
    mov w0, w9
    add x3, sp, #32
.l120_8:
    ldr w4, [x3]
    subs x0, x0, #1
    add x4, x18, x4, lsl #16
    lsr x18, x4, #9
    umulh x18, x18, x12
    lsr x18, x18, #11
    msub w4, w18, w11, w4
    str w4, [x3], #4
    b.ne .l120_8
.l120_7:
    cbz x18, .l120_9
    umulh x0, x18, x10
    msub w18, w0, w11, w18
    add w0, w9, #1
    str w18, [x15, w9, sxtw #2]
    mov w9, w0
.l120_9:
    cmp w9, #1
    and x17, x17, #0xffff
    b.lt .l120_10
    mov w18, w9
    add x0, sp, #32
.l120_11:
    ldr w3, [x0]
    subs x18, x18, #1
    add x3, x17, x3, lsl #16
    lsr x17, x3, #9
    umulh x17, x17, x12
    lsr x17, x17, #11
    msub w3, w17, w11, w3
    str w3, [x0], #4
    b.ne .l120_11
.l120_10:
    cbz x17, .l120_12
    umulh x18, x17, x10
    msub w17, w18, w11, w17
    add w18, w9, #1
    str w17, [x15, w9, sxtw #2]
    mov w9, w18
.l120_12:
    sub x17, x16, #1
    cbnz x16, .l120_6
    tbz w13, #0, .l120_13
    cmn w8, #12
    neg w13, w8
    b.gt .l120_14
    mov x14, #-1486618625
    mov x18, #18703
    mov w15, #19025
    movk x14, #46771, lsl #32
    mov w16, #51712
    movk x18, #30535, lsl #16
    movk x14, #3552, lsl #48
    movk w15, #3725, lsl #16
    movk w16, #15258, lsl #16
    add x17, sp, #32
    movk x18, #18889, lsl #32
.l120_15:
    cmp w9, #1
    b.lt .l120_16
    mov x0, xzr
    mov w3, w9
    add x5, sp, #32
.l120_17:
    ldr w4, [x5]
    subs x3, x3, #1
    umaddl x4, w4, w15, x0
    lsr x0, x4, #9
    umulh x0, x0, x12
    lsr x0, x0, #11
    msub w6, w0, w11, w4
    str w6, [x5], #4
    b.ne .l120_17
    cmp x4, x11
    b.lo .l120_16
    umulh x3, x0, x10
    cmp x4, x14
    msub w3, w3, w16, w0
    add w0, w9, #1
    str w3, [x17, w9, uxtw #2]
    b.ls .l120_18
    lsr x3, x4, #18
    add w9, w9, #2
    umulh x3, x3, x18
    lsr x3, x3, #24
    str w3, [x17, w0, uxtw #2]
    b .l120_16
.l120_18:
    mov w9, w0
.l120_16:
    sub w0, w13, #12
    cmp w13, #23
    mov w13, w0
    b.gt .l120_15
    b .l120_19
.l120_13:
    cmp w8, #29
    b.lt .l120_20
    mov x13, #-1486618625
    mov x16, #18703
    mov w14, #51712
    movk x13, #46771, lsl #32
    movk x16, #30535, lsl #16
    movk w14, #15258, lsl #16
    movk x13, #3552, lsl #48
    add x15, sp, #32
    movk x16, #18889, lsl #32
.l120_21:
    cmp w9, #1
    b.lt .l120_22
    mov x17, xzr
    mov w0, w9
    add x3, sp, #32
.l120_23:
    ldr w18, [x3]
    subs x0, x0, #1
    add x18, x17, x18, lsl #29
    lsr x17, x18, #9
    umulh x17, x17, x12
    lsr x17, x17, #11
    msub w4, w17, w11, w18
    str w4, [x3], #4
    b.ne .l120_23
    cmp x18, x11
    b.lo .l120_22
    umulh x0, x17, x10
    cmp x18, x13
    msub w0, w0, w14, w17
    add w17, w9, #1
    str w0, [x15, w9, uxtw #2]
    b.ls .l120_24
    lsr x18, x18, #18
    add w9, w9, #2
    umulh x18, x18, x16
    lsr x18, x18, #24
    str w18, [x15, w17, uxtw #2]
    b .l120_22
.l120_24:
    mov w9, w17
.l120_22:
    sub w17, w8, #29
    cmp w8, #57
    mov w8, w17
    b.gt .l120_21
    b .l120_25
.l120_14:
    mov w0, w13
.l120_19:
    mov w14, #1
    cbz w0, .l120_26
.l120_27:
    add w14, w14, w14, lsl #2
    subs w0, w0, #1
    b.ne .l120_27
.l120_26:
    cmp w9, #1
    b.lt .l120_28
    mov x13, xzr
    mov w15, w9
    add x17, sp, #32
.l120_29:
    ldr w16, [x17]
    subs x15, x15, #1
    umaddl x16, w14, w16, x13
    lsr x13, x16, #9
    umulh x13, x13, x12
    lsr x13, x13, #11
    msub w18, w13, w11, w16
    str w18, [x17], #4
    b.ne .l120_29
    cmp x16, x11
    b.lo .l120_30
    umulh x11, x13, x10
    mov w12, #51712
    add x14, sp, #32
    movk w12, #15258, lsl #16
    msub w12, w11, w12, w13
    mov x11, #-1486618625
    movk x11, #46771, lsl #32
    movk x11, #3552, lsl #48
    str w12, [x14, w9, uxtw #2]
    cmp x16, x11
    b .l120_31
.l120_20:
    mov w17, w8
.l120_25:
    cmp w9, #1
    b.lt .l120_32
    mov x13, xzr
    mov w8, w17
    mov w15, w9
    add x16, sp, #32
.l120_33:
    ldr w14, [x16]
    subs x15, x15, #1
    lsl x14, x14, x8
    add x14, x14, x13
    lsr x13, x14, #9
    umulh x13, x13, x12
    lsr x13, x13, #11
    msub w17, w13, w11, w14
    str w17, [x16], #4
    b.ne .l120_33
    cmp x14, x11
    b.hs .l120_34
    mov w8, wzr
    b .l120_30
.l120_32:
    mov w8, wzr
.l120_28:
    mov w0, wzr
    b .l120_35
.l120_34:
    umulh x11, x13, x10
    mov w12, #51712
    mov w8, wzr
    movk w12, #15258, lsl #16
    add x15, sp, #32
    msub w12, w11, w12, w13
    mov x11, #-1486618625
    movk x11, #46771, lsl #32
    movk x11, #3552, lsl #48
    str w12, [x15, w9, uxtw #2]
    cmp x14, x11
.l120_31:
    add w11, w9, #1
    b.ls .l120_36
    umulh x10, x13, x10
    add w9, w9, #2
    add x12, sp, #32
    str w10, [x12, w11, sxtw #2]
.l120_30:
    mov w11, w9
.l120_36:
    mov w9, w11
    mov w11, #52429
    mov w0, wzr
    add x10, sp, #32
    movk w11, #52428, lsl #16
    mov w12, #10
    add x13, sp, #7
.l120_37:
    mov x14, x9
    sub x9, x9, #1
    mov w15, #8
    ldr w16, [x10, x9, lsl #2]
.l120_38:
    umull x17, w16, w11
    lsr x17, x17, #35
    msub w16, w17, w12, w16
    orr w16, w16, #0x30
    strb w16, [x13, x15]
    sub x15, x15, #1
    cmn x15, #1
    mov w16, w17
    b.ne .l120_38
    cbz w0, .l120_39
    mov x15, xzr
    b .l120_40
.l120_39:
    mov x16, xzr
.l120_41:
    ldrb w15, [x13, x16]
    cmp w15, #48
    b.ne .l120_42
    add x15, x16, #1
    cmp x16, #8
    mov x16, x15
    b.lo .l120_41
    b .l120_43
.l120_42:
    mov x15, x16
.l120_43:
    cmp w15, #8
    b.hi .l120_44
.l120_40:
    add x16, x1, w0, sxtw
    sub w17, w0, w15
    and x15, x15, #0xffffffff
    add w0, w17, #9
.l120_45:
    ldrb w17, [x13, x15]
    add x15, x15, #1
    cmp x15, #9
    strb w17, [x16], #1
    b.ne .l120_45
.l120_44:
    cmp x14, #1
    b.gt .l120_37
.l120_35:
    add w8, w0, w8
.l120_5:
    str w8, [x2]
    add sp, sp, #1, lsl #12
    add sp, sp, #1136
    ldr x29, [sp], #16
    ret

__lasm_gaps:
    cmp x1, #2
    b.lt .l121_0
    mov x8, x0
    mov x0, xzr
    ldrb w9, [x8]
    sub w10, w9, #1
.l121_1:
    mov x11, x1
    cmp w10, #125
    sub x1, x1, #1
    b.hi .l121_2
    mov x15, x9
    mov x12, x1
    mov x14, x8
.l121_3:
    sub x12, x12, x15
    cmp x12, #1
    cset w13, lt
    b.lt .l121_4
    mov x15, x14
    ldrb w16, [x15, #1]!
    cmp w16, #0
    csel x14, x14, x15, eq
    ldrb w15, [x14]
    sub w16, w15, #1
    cmp w16, #126
    b.lo .l121_3
    mov w12, #1
    b .l121_4
.l121_2:
    mov w13, wzr
    mov x12, x1
.l121_4:
    cmp x12, #0
    csel w12, wzr, w13, ne
    cmp x11, #2
    add x0, x0, x12
    b.gt .l121_1
    ret
.l121_0:
    mov x0, xzr
    ret

__lasm_put_apart:
    str x30, [sp, #-80]!
    adrp x8, __lasm_rules+8
    stp x22, x21, [sp, #48]
    mov x21, x0
    ldr x8, [x8, :lo12:__lasm_rules+8]
    stp x20, x19, [sp, #64]
    mov x19, x4
    mov x20, x1
    stp x26, x25, [sp, #16]
    stp x24, x23, [sp, #32]
    cbz x8, .l122_0
    ldr w9, [x8, #12]
    add x22, x8, x9
    b .l122_1
.l122_0:
    adrp x22, .l122_2
    add x22, x22, :lo12:.l122_2
.l122_1:
    cmp w3, #1
    b.lt .l122_3
    sxtw x24, w2
    mov x23, xzr
    mov w25, w3
    adrp x26, .l122_4
    add x26, x26, :lo12:.l122_4
.l122_5:
    add x8, x20, x23
    cmp x23, x24
    mov x0, x21
    csel x1, x8, x26, lt
    mov w2, #1
    bl __lasm_put
    add x23, x23, #1
    subs x8, x25, x23
    b.ls .l122_6
    ldrb w10, [x19]
    sub w9, w10, #127
    cmn w9, #126
    b.lo .l122_6
    mov x9, x19
.l122_7:
    sub x8, x8, x10
    cmp x8, #1
    b.lt .l122_8
    mov x10, x9
    ldrb w11, [x10, #1]!
    cmp w11, #0
    csel x9, x9, x10, eq
    ldrb w10, [x9]
    sub w11, w10, #127
    cmn w11, #126
    b.hs .l122_7
    b .l122_6
.l122_8:
    cbnz x8, .l122_6
    mov x0, x22
    bl strlen
    mov x2, x0
    mov x0, x21
    mov x1, x22
    bl __lasm_put
.l122_6:
    cmp x23, x25
    b.ne .l122_5
.l122_3:
    ldp x20, x19, [sp, #64]
    ldp x22, x21, [sp, #48]
    ldp x24, x23, [sp, #32]
    ldp x26, x25, [sp, #16]
    ldr x30, [sp], #80
    ret
    .section .rodata
.l122_2:
    .zero 1
.l122_4:
    .asciz "0"
    .balign 4

__lasm_float:
    stp x29, x30, [sp, #-96]!
    stp x28, x27, [sp, #16]
    stp x26, x25, [sp, #32]
    stp x24, x23, [sp, #48]
    stp x22, x21, [sp, #64]
    stp x20, x19, [sp, #80]
    sub sp, sp, #2, lsl #12
    sub sp, sp, #3552
    ldr w19, [x1, #20]
    mov w20, w3
    mov x8, x1
    mov w24, w2
    mov x21, x0
    cbz w19, .l123_0
    adrp x22, .l123_1
    add x22, x22, :lo12:.l123_1
    b .l123_2
.l123_0:
    tbnz w20, #1, .l123_3
    adrp x9, .l123_4
    add x9, x9, :lo12:.l123_4
    tst w20, #0x4
    adrp x10, .l123_5
    add x10, x10, :lo12:.l123_5
    csel x22, x10, x9, eq
    b .l123_2
.l123_3:
    adrp x22, .l123_6
    add x22, x22, :lo12:.l123_6
.l123_2:
    ldr w9, [x8, #24]
    cbz w9, .l123_7
    adrp x8, .l123_8
    add x8, x8, :lo12:.l123_8
    adrp x10, .l123_9
    add x10, x10, :lo12:.l123_9
    adrp x11, .l123_10
    add x11, x11, :lo12:.l123_10
    cmp w9, #1
    adrp x9, .l123_11
    add x9, x9, :lo12:.l123_11
    csel x8, x10, x8, eq
    csel x9, x9, x11, eq
    tst w20, #0x20
    csel x5, x9, x8, eq
    mov x0, x21
    mov w1, w20
    mov x2, x4
    mov x3, x22
    mov x4, xzr
    mov w6, #3
    add sp, sp, #2, lsl #12
    add sp, sp, #3552
    ldp x20, x19, [sp, #80]
    ldp x22, x21, [sp, #64]
    ldp x24, x23, [sp, #48]
    ldp x26, x25, [sp, #32]
    ldp x28, x27, [sp, #16]
    ldp x29, x30, [sp], #96
    b __lasm_field
.l123_7:
    cmp x5, #0
    mov w9, #6
    add x1, sp, #44
    add x2, sp, #32
    mov x0, x8
    str x4, [sp, #16]
    csel x28, x9, x5, lt
    bl __lasm_digits
    ldrb w26, [sp, #44]
    mov w23, w0
    bl __lasm_rounding
    cbz w0, .l123_12
    cmp w0, #3
    b.ne .l123_13
    mov w0, #-1
    b .l123_12
.l123_13:
    cmp w0, #1
    cset w8, eq
    cmp w19, #0
    cset w9, ne
    eor w8, w9, w8
    cmp w8, #0
    mov w8, #-1
    cneg w0, w8, eq
.l123_12:
    cmp w24, #103
    b.ne .l123_14
    cmp x28, #1
    mov w10, w23
    csinc x8, x28, xzr, hi
    cmp w23, w8
    b.le .l123_15
    tbnz w8, #31, .l123_16
    cbz w0, .l123_17
    cmp w0, #1
    mov w10, w8
    b.lt .l123_15
    add x9, sp, #44
    add w10, w8, #1
    add x9, x9, w8, uxtw
.l123_18:
    ldrb w11, [x9], #1
    cmp w23, w10
    b.le .l123_19
    cmp w11, #48
    add w10, w10, #1
    b.eq .l123_18
.l123_19:
    cmp w11, #48
    cset w9, ne
    cbnz w0, .l123_20
    b .l123_21
.l123_14:
    ldr w25, [sp, #32]
    cmp w24, #101
    b.eq .l123_22
    cmp w26, #48
    b.ne .l123_22
    mov x24, xzr
    b .l123_23
.l123_22:
    sxtw x9, w25
    add x8, x28, #1
    cmp w24, #101
    mov w10, w23
    add x9, x28, x9
    sxtw x10, w10
    csel x9, x8, x9, eq
    cmp x9, w23, sxtw
    csel x9, x9, x10, lt
    cmp w23, w9
    b.le .l123_24
    tbnz w9, #31, .l123_25
    cbz w0, .l123_26
    cmp w0, #1
    b.lt .l123_27
    add x10, sp, #44
    add w11, w9, #1
    add x10, x10, w9, uxtw
.l123_28:
    ldrb w12, [x10], #1
    cmp w23, w11
    b.le .l123_29
    cmp w12, #48
    add w11, w11, #1
    b.eq .l123_28
.l123_29:
    cmp w12, #48
    cset w10, ne
    cbnz w0, .l123_30
    b .l123_31
.l123_24:
    mov w9, w23
    b .l123_27
.l123_16:
    sub w9, w8, #1
    cmp w0, #0
    ldr w11, [sp, #32]
    mov w10, #48
    csel w9, w9, wzr, gt
    cinc w10, w10, gt
    sub w9, w11, w9
    strb w10, [sp, #44]
    cset w10, gt
    b .l123_32
.l123_17:
    add x9, sp, #44
    ldrb w9, [x9, w8, uxtw]
    cmp w9, #53
    cset w9, hi
.l123_21:
    add x10, sp, #44
    add x10, x10, w8, uxtw
    ldrb w11, [x10]
    cmp w11, #53
    b.ne .l123_20
    cbz w8, .l123_33
    ldurb w9, [x10, #-1]
    and w9, w9, #0x1
    b .l123_34
.l123_25:
    sub w9, w9, #1
    cmp w0, #0
    mov w10, #48
    cinc w10, w10, gt
    csel w11, w9, wzr, gt
    cset w9, gt
    strb w10, [sp, #44]
    sub w25, w25, w11
    b .l123_27
.l123_26:
    add x10, sp, #44
    ldrb w10, [x10, w9, uxtw]
    cmp w10, #53
    cset w10, hi
.l123_31:
    add x11, sp, #44
    add x11, x11, w9, uxtw
    ldrb w12, [x11]
    cmp w12, #53
    b.ne .l123_30
    cbz w9, .l123_35
    ldurb w10, [x11, #-1]
    and w10, w10, #0x1
    b .l123_36
.l123_33:
    mov w9, wzr
.l123_34:
    add w10, w8, #1
    cmp w10, w23
    b.ge .l123_20
    cbnz w9, .l123_20
    add x9, sp, #44
    add x9, x9, w10, uxtw
    add w10, w8, #2
.l123_37:
    ldrb w11, [x9], #1
    cmp w23, w10
    b.le .l123_38
    cmp w11, #48
    add w10, w10, #1
    b.eq .l123_37
.l123_38:
    cmp w11, #48
    cset w9, ne
.l123_20:
    mov w10, w8
    cbz w9, .l123_15
    cbz w8, .l123_39
    and x9, x8, #0xffffffff
    add x10, sp, #44
    mov w11, #48
    sub x9, x9, #1
.l123_40:
    ldrb w12, [x10, x9]
    cmp w12, #57
    b.ne .l123_41
    sub x13, x9, #1
    mov w12, w9
    strb w11, [x10, x9]
    mov x9, x13
    cbnz w12, .l123_40
    mov w9, #49
    strb w9, [sp, #44]
    cbz w8, .l123_42
    cmp w8, #1
    add x10, sp, #44
    mov w11, #48
    csinc w9, w8, wzr, gt
    orr x10, x10, #0x1
.l123_43:
    subs x9, x9, #1
    strb w11, [x10], #1
    b.ne .l123_43
    b .l123_42
.l123_39:
    mov w9, #49
    strb w9, [sp, #44]
.l123_42:
    ldr w9, [sp, #32]
    add w10, w8, #1
    add w9, w9, #1
.l123_32:
    str w9, [sp, #32]
.l123_15:
    cmp x8, w10, sxtw
    csel w23, w8, w10, lt
    tbnz w20, #3, .l123_44
    cmp w23, #2
    b.lt .l123_44
    add x9, sp, #44
    sub x9, x9, #1
.l123_45:
    ldrb w10, [x9, x23]
    cmp w10, #48
    b.ne .l123_44
    sub x23, x23, #1
    add x10, x23, #1
    cmp x10, #2
    b.hi .l123_45
    mov w23, #1
.l123_44:
    mov w9, w23
    ldr w25, [sp, #32]
    tst w20, #0x8
    sxtw x9, w9
    csel x9, x9, x8, eq
    cmn w25, #3
    b.lt .l123_46
    sxtw x10, w25
    cmp x8, x10
    b.ge .l123_47
.l123_46:
    sub x28, x9, #1
    b .l123_48
.l123_47:
    subs x8, x9, x10
    mov x24, xzr
    csel x28, x8, xzr, gt
    b .l123_23
.l123_41:
    add x10, sp, #44
    add w11, w12, #1
    strb w11, [x10, x9]
    mov w10, w8
    b .l123_15
.l123_35:
    mov w10, wzr
.l123_36:
    add w11, w9, #1
    cmp w11, w23
    b.ge .l123_30
    cbnz w10, .l123_30
    add x10, sp, #44
    add x10, x10, w11, uxtw
    add w11, w9, #2
.l123_49:
    ldrb w12, [x10], #1
    cmp w23, w11
    b.le .l123_50
    cmp w12, #48
    add w11, w11, #1
    b.eq .l123_49
.l123_50:
    cmp w12, #48
    cset w10, ne
.l123_30:
    cbz w10, .l123_27
    cbz w9, .l123_51
    and x10, x9, #0xffffffff
    add x11, sp, #44
    mov w12, #48
    sub x10, x10, #1
.l123_52:
    ldrb w13, [x11, x10]
    cmp w13, #57
    b.ne .l123_53
    sub x14, x10, #1
    mov w13, w10
    strb w12, [x11, x10]
    mov x10, x14
    cbnz w13, .l123_52
    mov w10, #49
    strb w10, [sp, #44]
    cbz w9, .l123_54
    cmp w9, #1
    add x11, sp, #44
    mov w12, #48
    csinc w10, w9, wzr, gt
    orr x11, x11, #0x1
.l123_55:
    subs x10, x10, #1
    strb w12, [x11], #1
    b.ne .l123_55
    b .l123_54
.l123_51:
    mov w10, #49
    strb w10, [sp, #44]
.l123_54:
    add w25, w25, #1
    add w9, w9, #1
    b .l123_27
.l123_53:
    add x11, sp, #44
    add w12, w13, #1
    strb w12, [x11, x10]
.l123_27:
    cmp w24, #101
    b.ne .l123_56
    cmp x8, w9, sxtw
    csel w23, w8, w9, lt
.l123_48:
    sub w9, w25, #1
    cmp w26, #48
    and w10, w20, #0x20
    mov w11, #101
    csel w9, wzr, w9, eq
    mov w12, #43
    eor w10, w10, w11
    cmp w9, #0
    mov w11, #45
    strb w10, [sp, #36]
    csel w10, w11, w12, lt
    mov x8, xzr
    strb w10, [sp, #37]
    mov w10, #52429
    cneg w9, w9, mi
    movk w10, #52428, lsl #16
    mov w11, #10
    add x12, sp, #26
.l123_57:
    mov w13, w9
    umull x9, w9, w10
    sub w15, w13, #10
    cmn w15, #19
    lsr x9, x9, #35
    msub w14, w9, w11, w13
    mov x13, x8
    add x8, x8, #1
    orr w14, w14, #0x30
    strb w14, [x12, x13]
    b.lo .l123_57
    cbz x13, .l123_57
    add x9, sp, #36
    mov x11, xzr
    add x10, sp, #26
    orr x9, x9, #0x2
.l123_58:
    add x12, x10, x11
    add x13, x8, x11
    sub x11, x11, #1
    add x12, x12, x8
    cmp x13, #1
    ldurb w12, [x12, #-1]
    strb w12, [x9], #1
    b.ne .l123_58
    mov w8, #2
    mov w25, #1
    sub w24, w8, w11
.l123_23:
    adrp x8, __lasm_rules+8
    ldr x8, [x8, :lo12:__lasm_rules+8]
    cbz x8, .l123_59
    ldr w9, [x8, #8]
    add x9, x8, x9
    b .l123_60
.l123_59:
    adrp x9, .l123_61
    add x9, x9, :lo12:.l123_61
.l123_60:
    str x9, [sp, #8]
    ubfx w9, w20, #3, #1
    cmp x28, #0
    adrp x27, .l123_5
    add x27, x27, :lo12:.l123_5
    csinc w29, w9, wzr, eq
    cmp w25, #1
    csinc w19, w25, wzr, gt
    cbz x8, .l123_62
    tbz w20, #6, .l123_62
    cmp w25, #2
    b.lt .l123_62
    ldr w9, [x8, #12]
    ldrb w9, [x8, x9]
    cbz w9, .l123_62
    ldr w9, [x8, #16]
    add x27, x8, x9
.l123_62:
    ldrb w8, [x27]
    cbz w8, .l123_63
    mov w8, w25
    mov x0, x27
    sxtw x1, w8
    bl __lasm_gaps
    add x19, x0, x19
.l123_63:
    mov x0, x22
    bl strlen
    add x8, x24, x28
    mov w9, #17
    add x10, x19, x0
    add x8, x8, w29, uxtw
    ands w26, w20, w9
    add x19, x8, x10
    b.ne .l123_64
    ldr x8, [sp, #16]
    mov x0, x21
    mov w1, #32
    sub x2, x8, x19
    bl __lasm_repeat
.l123_64:
    mov x0, x22
    bl strlen
    mov x2, x0
    mov x0, x21
    mov x1, x22
    bl __lasm_put
    cmp w26, #16
    b.ne .l123_65
    ldr x8, [sp, #16]
    mov x0, x21
    mov w1, #48
    sub x2, x8, x19
    bl __lasm_repeat
.l123_65:
    ldrb w8, [x27]
    cbz w8, .l123_66
    add x1, sp, #44
    mov x0, x21
    mov w2, w23
    mov w3, w25
    mov x4, x27
    bl __lasm_put_apart
    cbz w29, .l123_67
.l123_68:
    ldr x22, [sp, #8]
    mov x0, x22
    bl strlen
    mov x2, x0
    mov x0, x21
    mov x1, x22
    bl __lasm_put
.l123_67:
    neg w8, w25
    mov x0, x21
    mov w1, #48
    and w8, w8, w25, asr #31
    sxtw x9, w8
    cmp x28, w8, sxtw
    csel x22, x28, x9, lt
    mov x2, x22
    bl __lasm_repeat
    mov w8, w23
    bic w9, w25, w25, asr #31
    mov x0, x21
    sxtw x8, w8
    cmp w23, w9
    sub x23, x28, x22
    sub x8, x8, x9
    csel x8, x8, xzr, gt
    cmp x8, x23
    csel x22, x8, x23, lt
    add x8, sp, #44
    add x1, x8, x9
    mov x2, x22
    bl __lasm_put
    sub x2, x23, x22
    mov x0, x21
    mov w1, #48
    bl __lasm_repeat
    add x1, sp, #36
    mov x0, x21
    mov x2, x24
    bl __lasm_put
    tbz w20, #0, .l123_69
    ldr x8, [sp, #16]
    mov x0, x21
    mov w1, #32
    sub x2, x8, x19
    bl __lasm_repeat
.l123_69:
    add sp, sp, #2, lsl #12
    add sp, sp, #3552
    ldp x20, x19, [sp, #80]
    ldp x22, x21, [sp, #64]
    ldp x24, x23, [sp, #48]
    ldp x26, x25, [sp, #32]
    ldp x28, x27, [sp, #16]
    ldp x29, x30, [sp], #96
    ret
.l123_66:
    cmp w25, #1
    b.lt .l123_70
    cmp w23, w25
    add x1, sp, #44
    mov x0, x21
    csel w22, w23, w25, lt
    sxtw x2, w22
    bl __lasm_put
    mov w8, w25
    mov x0, x21
    mov w1, #48
    sub x2, x8, w22, sxtw
    bl __lasm_repeat
    cbz w29, .l123_67
    b .l123_68
.l123_70:
    adrp x1, .l123_71
    add x1, x1, :lo12:.l123_71
    mov x0, x21
    mov w2, #1
    bl __lasm_put
    cbnz w29, .l123_68
    b .l123_67
.l123_56:
    mov x24, xzr
    mov w23, w9
    b .l123_23
    .section .rodata
.l123_1:
    .asciz "-"
.l123_4:
    .asciz " "
.l123_5:
    .zero 1
.l123_6:
    .asciz "+"
.l123_8:
    .asciz "NAN"
.l123_9:
    .asciz "INF"
.l123_10:
    .asciz "nan"
.l123_11:
    .asciz "inf"
.l123_61:
    .asciz "."
.l123_71:
    .asciz "0"
    .balign 4

__lasm_hexfloat:
    sub sp, sp, #208
    stp x22, x21, [sp, #176]
    ldr w21, [x1, #20]
    ands w13, w2, #0x20
    adrp x8, .l124_0
    add x8, x8, :lo12:.l124_0
    and w9, w2, #0x6
    adrp x10, .l124_1
    add x10, x10, :lo12:.l124_1
    stp x26, x25, [sp, #144]
    stp x24, x23, [sp, #160]
    mov x22, x4
    mov x23, x1
    stp x20, x19, [sp, #192]
    mov x20, x0
    orr w9, w21, w9
    csel x25, x10, x8, eq
    stp x29, x30, [sp, #112]
    stp x28, x27, [sp, #128]
    str x3, [sp, #8]
    str wzr, [sp, #68]
    str w2, [sp, #16]
    cbz w9, .l124_2
    tst w2, #0x2
    mov w8, #43
    mov w9, #32
    csel w8, w9, w8, eq
    cmp w21, #0
    mov w9, #45
    csel w8, w8, w9, eq
    mov w9, #1
    strb w8, [sp, #68]
.l124_2:
    ldp w10, w11, [x23, #8]
    mov w9, w9
    mov x8, xzr
    mov w27, wzr
    orr w10, w11, w10
    mov w11, #52
    cmp w10, #0
    mov w10, #112
    csel w28, w11, w10, eq
    add x11, sp, #68
    lsr w10, w28, #5
    and w12, w28, #0x1c
    orr x9, x9, x11
    ldr w10, [x23, w10, uxtw #2]
    lsr w24, w10, w12
    mov w10, #48
    strb w10, [x9]
    eor w10, w13, #0x78
    and w29, w24, #0xf
    strb w10, [x9, #1]
.l124_3:
    ldr w9, [x23, x8]
    add x8, x8, #4
    cmp w9, #0
    cset w9, ne
    cmp x8, #16
    orr w27, w27, w9
    b.ne .l124_3
    lsr w26, w28, #2
    mov x8, xzr
    sub w9, w28, #4
    add x10, sp, #39
.l124_4:
    add w11, w9, #31
    cmp w9, #0
    and w12, w9, #0x1c
    csel w11, w11, w9, lt
    sub w9, w9, #4
    asr w11, w11, #5
    ldr w11, [x23, w11, sxtw #2]
    lsr w11, w11, w12
    add x12, x8, #1
    cmp x26, x12
    and w11, w11, #0xf
    strb w11, [x10, x8]
    mov x8, x12
    b.ne .l124_4
    tbnz x22, #63, .l124_5
    cmp x26, x22
    b.ls .l124_6
    add x8, sp, #39
    mov w19, w13
    ldrb w8, [x8, x22]
    str w8, [sp, #4]
    bl __lasm_rounding
    cbz w0, .l124_7
    cmp w0, #3
    b.ne .l124_8
    mov w0, #-1
    b .l124_7
.l124_5:
    add x8, sp, #39
    ldr x21, [sp, #8]
    sub x8, x8, #1
.l124_9:
    cbz x26, .l124_10
    ldrb w10, [x8, x26]
    sub x9, x26, #1
    mov x26, x9
    cbz w10, .l124_9
    add w26, w9, #1
    cbnz w27, .l124_11
    b .l124_12
.l124_6:
    ldr x21, [sp, #8]
.l124_10:
    cbz w27, .l124_12
.l124_11:
    ldr w8, [x23, #16]
    add w8, w8, w28
    b .l124_13
.l124_8:
    cmp w0, #1
    cset w8, eq
    cmp w21, #0
    cset w9, ne
    eor w8, w9, w8
    cmp w8, #0
    mov w8, #-1
    cneg w0, w8, eq
.l124_7:
    ldr x21, [sp, #8]
    mov w13, w19
    cbz w22, .l124_14
    sub w8, w22, #1
    add x9, sp, #39
    ldrb w8, [x9, w8, uxtw]
    and w8, w8, #0x1
    b .l124_15
.l124_14:
    and w8, w24, #0x1
.l124_15:
    add w10, w22, #1
    cmp w10, w26
    b.ge .l124_16
    add x9, sp, #39
    add x11, x9, w10, uxtw
    mov w9, wzr
.l124_17:
    ldrb w12, [x11], #1
    add w10, w10, #1
    cmp w26, w10
    orr w9, w9, w12
    b.gt .l124_17
    cbz w0, .l124_18
.l124_19:
    cmp w0, #1
    b.lt .l124_20
    ldr w8, [sp, #4]
    orr w8, w8, w9
    cbnz w8, .l124_21
    b .l124_20
.l124_16:
    mov w9, wzr
    cbnz w0, .l124_19
.l124_18:
    ldr w10, [sp, #4]
    cmp w10, #8
    b.ls .l124_22
.l124_21:
    cbz w22, .l124_23
    add x9, sp, #39
    and x8, x22, #0xffffffff
    sub x9, x9, #1
.l124_24:
    ldrb w10, [x9, x8]
    cmp w10, #15
    b.ne .l124_25
    sub x10, x8, #1
    strb wzr, [x9, x8]
    mov x8, x10
    cbnz x10, .l124_24
.l124_23:
    add w29, w29, #1
    b .l124_20
.l124_22:
    b.ne .l124_20
    orr w8, w9, w8
    cbnz w8, .l124_21
    b .l124_20
.l124_25:
    add x9, sp, #39
    add w10, w10, #1
    add x8, x9, x8
    sturb w10, [x8, #-1]
.l124_20:
    mov w26, w22
    cbnz w27, .l124_11
.l124_12:
    mov w8, wzr
.l124_13:
    and w9, w29, #0xf
    cmp w29, #16
    add w10, w8, #4
    csinc w9, w9, wzr, ne
    ldr w29, [sp, #16]
    csel w8, w10, w8, eq
    ldrb w9, [x25, w9, uxtw]
    cmp x22, #0
    strb w9, [sp, #72]
    b.gt .l124_26
    and w9, w29, #0x8
    orr w9, w26, w9
    cbnz w9, .l124_26
    mov x27, xzr
    mov w28, #1
    b .l124_27
.l124_26:
    adrp x9, __lasm_rules+8
    ldr x9, [x9, :lo12:__lasm_rules+8]
    cbz x9, .l124_28
    ldr w10, [x9, #8]
    add x9, x9, x10
    b .l124_29
.l124_28:
    adrp x9, .l124_30
    add x9, x9, :lo12:.l124_30
.l124_29:
    ldrb w10, [x9]
    strb w10, [sp, #73]
    ldrb w10, [x9, #1]
    cbz w10, .l124_31
    ldr x11, [x20, #40]
    mov x27, xzr
    mov w28, #2
    add x12, sp, #72
    cmp x11, #0
    cset w11, ne
.l124_32:
    strb w10, [x12, x28]
    add x27, x27, x11
    ldrb w10, [x9, x28]
    add x28, x28, #1
    cbnz w10, .l124_32
    b .l124_27
.l124_31:
    mov x27, xzr
    mov w28, #2
.l124_27:
    cmp w26, #1
    b.lt .l124_33
    add x9, sp, #72
    mov w10, w26
    add x11, sp, #39
    add x9, x9, w28, uxtw
    add w28, w26, w28
.l124_34:
    ldrb w12, [x11], #1
    subs x10, x10, #1
    ldrb w12, [x25, x12]
    strb w12, [x9], #1
    b.ne .l124_34
.l124_33:
    cmp w8, #0
    eor w10, w13, #0x70
    mov w11, #43
    mov w12, #45
    strb w10, [sp, #28]
    mov x9, xzr
    csel w10, w12, w11, lt
    cneg w11, w8, mi
    mov w8, #52429
    strb w10, [sp, #29]
    movk w8, #52428, lsl #16
    mov w10, #10
    add x12, sp, #22
.l124_35:
    umull x13, w11, w8
    cmp w11, #9
    lsr x13, x13, #35
    msub w14, w13, w10, w11
    orr w11, w14, #0x30
    strb w11, [x12, x9]
    add x9, x9, #1
    mov w11, w13
    b.hi .l124_35
    sxtw x8, w9
    add w23, w9, #2
    mov w10, #2
    add x9, sp, #22
    add x11, sp, #28
    sub x8, x8, #1
.l124_36:
    add x12, x10, #1
    ldrb w13, [x9, x8]
    sub x8, x8, #1
    cmp x23, x12
    strb w13, [x11, x10]
    mov x10, x12
    b.ne .l124_36
    subs x8, x22, w26, sxtw
    add x0, sp, #68
    csel x22, x8, xzr, gt
    bl strlen
    add x8, x27, x21
    mov w9, #17
    add x24, x22, w28, uxtw
    add x10, x23, x0
    ands w26, w29, w9
    mov w21, w28
    sub x25, x8, x10
    b.ne .l124_37
    sub x2, x25, x24
    mov x0, x20
    mov w1, #32
    bl __lasm_repeat
.l124_37:
    add x0, sp, #68
    bl strlen
    mov x2, x0
    add x1, sp, #68
    mov x0, x20
    bl __lasm_put
    cmp w26, #16
    b.ne .l124_38
    sub x2, x25, x24
    mov x0, x20
    mov w1, #48
    bl __lasm_repeat
.l124_38:
    add x1, sp, #72
    mov x0, x20
    mov x2, x21
    bl __lasm_put
    mov x0, x20
    mov w1, #48
    mov x2, x22
    bl __lasm_repeat
    add x1, sp, #28
    mov x0, x20
    mov x2, x23
    bl __lasm_put
    tbz w29, #0, .l124_39
    sub x2, x25, x24
    mov x0, x20
    mov w1, #32
    bl __lasm_repeat
.l124_39:
    ldp x20, x19, [sp, #192]
    ldp x22, x21, [sp, #176]
    ldp x24, x23, [sp, #160]
    ldp x26, x25, [sp, #144]
    ldp x28, x27, [sp, #128]
    ldp x29, x30, [sp, #112]
    add sp, sp, #208
    ret
    .section .rodata
.l124_0:
    .asciz "0123456789ABCDEF"
.l124_1:
    .asciz "0123456789abcdef"
.l124_30:
    .asciz "."
    .balign 4

__lasm_wide_text:
    str x30, [sp, #-80]!
    stp x22, x21, [sp, #48]
    mov x21, x4
    mov w22, w1
    stp x20, x19, [sp, #64]
    mov x20, x2
    mov x19, x0
    stp x26, x25, [sp, #16]
    stp x24, x23, [sp, #32]
    cbz x3, .l125_0
    mov x23, x3
    mov x24, xzr
    mov x26, xzr
.l125_1:
    ldr w1, [x21, x24, lsl #2]
    cbz w1, .l125_2
    add x0, sp, #12
    mov x2, xzr
    bl wcrtomb
    tbnz x0, #63, .l125_3
    ldr x8, [x19, #40]
    cmp x8, #0
    csinc x8, x0, xzr, eq
    add x25, x8, x26
    tbnz x23, #63, .l125_4
    cmp x25, x23
    b.gt .l125_2
.l125_4:
    add x24, x24, #1
    mov x26, x25
    tbnz x23, #63, .l125_1
    cmp x25, x23
    mov x26, x25
    b.lt .l125_1
    b .l125_5
.l125_0:
    mov x25, xzr
    mov x24, xzr
.l125_5:
    tbnz w22, #0, .l125_6
.l125_7:
    sub x2, x20, x25
    mov x0, x19
    mov w1, #32
    bl __lasm_repeat
.l125_6:
    cbz x24, .l125_8
.l125_9:
    ldr w1, [x21], #4
    add x0, sp, #12
    mov x2, xzr
    bl wcrtomb
    mov x2, x0
    add x1, sp, #12
    mov x0, x19
    bl __lasm_put
    subs x24, x24, #1
    b.ne .l125_9
.l125_8:
    tbz w22, #0, .l125_10
    sub x2, x20, x25
    mov x0, x19
    mov w1, #32
    bl __lasm_repeat
    b .l125_10
.l125_2:
    mov x25, x26
    tbz w22, #0, .l125_7
    b .l125_6
.l125_3:
    mov w8, #1
    str w8, [x19, #48]
.l125_10:
    ldp x20, x19, [sp, #64]
    ldp x22, x21, [sp, #48]
    ldp x24, x23, [sp, #32]
    ldp x26, x25, [sp, #16]
    ldr x30, [sp], #80
    ret

__lasm_print_apart:
    sub sp, sp, #336
    adrp x9, __lasm_rules+8
    cmp x3, #0
    stp x24, x23, [sp, #288]
    ldr x10, [x9, :lo12:__lasm_rules+8]
    stp x22, x21, [sp, #304]
    mov w23, w7
    stp x20, x19, [sp, #320]
    mov x8, x5
    mov x24, x3
    mov w20, w1
    mov x19, x4
    mov x21, x2
    mov x22, x0
    csinc x9, x3, xzr, ge
    stp x29, x30, [sp, #256]
    stp x26, x25, [sp, #272]
    tbnz w1, #6, .l126_0
    adrp x3, .l126_1
    add x3, x3, :lo12:.l126_1
    mov x4, x3
    cbnz x10, .l126_2
    b .l126_3
.l126_0:
    cbz x10, .l126_4
    ldr w11, [x10, #16]
    add x3, x10, x11
.l126_2:
    ldr w11, [x10, #12]
    add x4, x10, x11
    b .l126_3
.l126_4:
    adrp x3, .l126_1
    add x3, x3, :lo12:.l126_1
    mov x4, x3
.l126_3:
    cmp w23, #0
    mov x0, sp
    mov x1, x8
    cset w10, eq
    mov x2, x6
    sub x26, x9, x6
    and w5, w10, w20, lsr #7
    bl __lasm_grouped
    mov x25, x0
    mov x0, x19
    bl strlen
    ldr x9, [x22, #40]
    sub x8, x21, x0
    sub x8, x8, x25
    cbz x9, .l126_5
    cmp x25, #1
    b.lt .l126_5
    mov x9, sp
    mov x10, x25
.l126_6:
    ldrb w11, [x9], #1
    and w11, w11, #0xc0
    cmp w11, #128
    cinc x8, x8, eq
    subs x10, x10, #1
    b.ne .l126_6
.l126_5:
    cmp x8, x26
    mov w9, #17
    mov x5, sp
    csel x8, x8, x26, gt
    cmp x24, #0
    and w9, w20, w9
    ccmp w9, #16, #0, lt
    mov x0, x22
    mov w1, w20
    csel x8, x8, x26, eq
    mov x2, x21
    mov x3, x19
    cmp x8, #1
    mov x6, x25
    csinc x9, x8, xzr, gt
    tst w20, #0x8
    csel x9, x8, x9, eq
    cmp w23, #3
    csel x8, x8, x9, ne
    bic x4, x8, x8, asr #63
    bl __lasm_field
    ldp x20, x19, [sp, #320]
    ldp x22, x21, [sp, #304]
    ldp x24, x23, [sp, #288]
    ldp x26, x25, [sp, #272]
    ldp x29, x30, [sp, #256]
    add sp, sp, #336
    ret
    .section .rodata
.l126_1:
    .zero 1
    .balign 4

__lasm_own_float:
    stp x29, x30, [sp, #-96]!
    stp x28, x27, [sp, #16]
    mov x29, sp
    stp x26, x25, [sp, #32]
    stp x24, x23, [sp, #48]
    stp x22, x21, [sp, #64]
    stp x20, x19, [sp, #80]
    sub sp, sp, #320
    mov x19, sp
    mov x20, x0
    sub x8, x29, #1
    add x0, x19, #0
    mov x21, x5
    mov x22, x4
    mov w23, w3
    mov w24, w2
    mov x25, x1
    str xzr, [x19, #40]
    stp xzr, xzr, [x19, #16]
    str x8, [x19, #8]
    bl __lasm_float
    ldr x8, [x19, #24]
    mov x9, sp
    mov x26, sp
    add x8, x8, #16
    and x8, x8, #0xfffffffffffffff0
    sub x27, x9, x8
    mov sp, x27
    ldr x8, [x19, #24]
    add x0, x19, #0
    mov x1, x25
    mov w2, w24
    mov w3, w23
    mov x4, x22
    mov x5, x21
    stp x27, x8, [x19, #8]
    bl __lasm_float
    ldr x8, [x19, #8]
    cmp x27, x8
    b.hs .l127_0
    adrp x22, __lasm_rules
    adrp x23, .l127_1
    add x23, x23, :lo12:.l127_1
.l127_2:
    ldrb w9, [x27]
    sub w10, w9, #48
    cmp w10, #9
    b.hi .l127_3
    ldr x8, [x22, :lo12:__lasm_rules]
    cbz x8, .l127_4
    add x9, x8, x9, lsl #2
    ldur w9, [x9, #-20]
    b .l127_5
.l127_4:
    lsl w9, w10, #1
    mov x8, x23
.l127_5:
    add x21, x8, w9, uxtw
    cmp x27, x21
    b.eq .l127_3
    mov x0, x21
    bl strlen
    mov x2, x0
    b .l127_6
.l127_3:
    mov x21, x27
    mov w2, #1
.l127_6:
    mov x0, x20
    mov x1, x21
    bl __lasm_put
    ldr x8, [x19, #8]
    add x27, x27, #1
    cmp x27, x8
    b.lo .l127_2
.l127_0:
    mov sp, x26
    mov sp, x29
    ldp x20, x19, [sp, #80]
    ldp x22, x21, [sp, #64]
    ldp x24, x23, [sp, #48]
    ldp x26, x25, [sp, #32]
    ldp x28, x27, [sp, #16]
    ldp x29, x30, [sp], #96
    ret
    .section .rodata
.l127_1:
    .asciz "0\0001\0002\0003\0004\0005\0006\0007\0008\0009"
    .balign 4

__lasm_print:
    sub sp, sp, #240
    stp x28, x27, [sp, #160]
    add x28, sp, #36
    stp x22, x21, [sp, #208]
    mov x21, #1073741824
    sub x8, x28, #1
    stp x29, x30, [sp, #144]
    mov w29, #1
    movk x21, #16673, lsl #32
    stp x26, x25, [sp, #176]
    mov x25, x1
    stp x24, x23, [sp, #192]
    mov w23, #10
    stp x20, x19, [sp, #224]
    mov x19, x2
    stp x8, x0, [sp]
.l128_0:
    add x20, x25, #2
    sub x22, x29, x25
    mov x27, x25
.l128_1:
    ldrb w8, [x27]
    cbz w8, .l128_2
    cmp w8, #37
    b.eq .l128_2
    add x27, x27, #1
    add x20, x20, #1
    sub x22, x22, #1
    b .l128_1
.l128_2:
    ldr x0, [sp, #8]
    sub x2, x27, x25
    mov x1, x25
    bl __lasm_put
    ldrb w8, [x27]
    cbz w8, .l128_3
    mov w24, wzr
.l128_4:
    ldurb w8, [x20, #-1]
    cmp w8, #42
    b.le .l128_5
    cmp w8, #47
    b.gt .l128_6
    cmp w8, #43
    b.eq .l128_7
    cmp w8, #45
    b.ne .l128_8
    mov w8, #1
    b .l128_9
.l128_5:
    cmp w8, #38
    b.gt .l128_10
    cmp w8, #32
    b.eq .l128_11
    cmp w8, #35
    b.ne .l128_8
    mov w8, #8
    b .l128_9
.l128_6:
    cmp w8, #48
    b.eq .l128_12
    cmp w8, #73
    b.ne .l128_8
    mov w8, #128
    b .l128_9
.l128_10:
    cmp w8, #39
    b.ne .l128_13
    mov w8, #64
    b .l128_9
.l128_11:
    mov w8, #4
    b .l128_9
.l128_7:
    mov w8, #2
    b .l128_9
.l128_12:
    mov w8, #16
.l128_9:
    orr w24, w8, w24
    add x20, x20, #1
    b .l128_4
.l128_13:
    cmp w8, #42
    b.ne .l128_8
    ldrsw x8, [x19, #24]
    tbz w8, #31, .l128_14
    add w9, w8, #8
    cmn w8, #8
    str w9, [x19, #24]
    b.hi .l128_14
    ldr x9, [x19, #8]
    add x8, x9, x8
    b .l128_15
.l128_8:
    mov x26, xzr
    sub x20, x20, #1
    b .l128_16
.l128_14:
    ldr x8, [x19]
    add x9, x8, #8
    str x9, [x19]
.l128_15:
    ldr w9, [x8]
    ldrb w8, [x20]
    cmp w9, #0
    orr w24, w24, w9, lsr #31
    cneg w26, w9, mi
.l128_16:
    sub w9, w8, #48
    cmp w9, #9
    b.hi .l128_17
.l128_18:
    mul x9, x26, x23
    ldrb w11, [x20, #1]!
    add x8, x9, w8, uxtw
    sub w9, w11, #48
    cmp w9, #10
    sub x26, x8, #48
    mov w8, w11
    b.lo .l128_18
    b .l128_19
.l128_17:
    mov w11, w8
.l128_19:
    cmp w11, #46
    b.ne .l128_20
    mov x10, x20
    ldrb w8, [x10, #1]!
    cmp w8, #42
    b.ne .l128_21
    ldrsw x8, [x19, #24]
    tbz w8, #31, .l128_22
    add w9, w8, #8
    cmn w8, #8
    str w9, [x19, #24]
    b.hi .l128_22
    ldr x9, [x19, #8]
    add x8, x9, x8
    b .l128_23
.l128_20:
    mov x9, #-1
    b .l128_24
.l128_21:
    mov x9, xzr
    mov x20, x10
    b .l128_25
.l128_22:
    ldr x8, [x19]
    add x9, x8, #8
    str x9, [x19]
.l128_23:
    ldrsw x9, [x8]
    ldrb w8, [x20, #2]!
.l128_25:
    sub w10, w8, #48
    cmp w10, #9
    b.hi .l128_26
.l128_27:
    mul x9, x9, x23
    ldrb w11, [x20, #1]!
    add x8, x9, w8, uxtw
    sub w9, w11, #48
    cmp w9, #10
    sub x9, x8, #48
    mov w8, w11
    b.lo .l128_27
    b .l128_24
.l128_26:
    mov w11, w8
.l128_24:
    mov w12, wzr
    add x25, x20, #1
    add x8, x20, x22
    mov w10, #4
.l128_28:
    sub w13, w11, #76
    cmp w13, #46
    b.hi .l128_29
    lsl x14, x29, x13
    tst x14, x21
    b.eq .l128_30
    mov w10, #8
.l128_31:
    cmp w11, #108
    ldrb w11, [x25], #1
    cset w13, eq
    add x8, x8, #1
    orr w12, w12, w13
    b .l128_28
.l128_30:
    cbz x13, .l128_32
    cmp x13, #28
    b.ne .l128_29
    cmp w10, #0
    cinc w10, w10, lt
    asr w10, w10, #1
    b .l128_31
.l128_32:
    mov w10, #16
    b .l128_31
.l128_29:
    sub w13, w11, #65
    strb wzr, [sp, #102]
    cmp w13, #6
    strh wzr, [sp, #100]
    b.hi .l128_33
    lsl w13, w29, w13
    mov w14, #113
    tst w13, w14
    b.eq .l128_33
    orr w24, w24, #0x20
    add w11, w11, #32
.l128_33:
    mov w13, #239
    orr w14, w11, #0x20
    and w13, w11, w13
    cmp w13, #67
    csel w2, w14, w11, eq
    csinc w11, w12, wzr, ne
    cmp w2, #104
    b.gt .l128_34
    cmp w2, #98
    b.le .l128_35
    sub w12, w2, #101
    cmp w12, #3
    b.lo .l128_36
    cmp w2, #99
    b.eq .l128_37
    cmp w2, #100
    b.eq .l128_38
    b .l128_39
.l128_34:
    sub w12, w2, #105
    cmp w12, #15
    b.hi .l128_39
    lsl w13, w29, w12
    mov w14, #37057
    tst w13, w14
    b.eq .l128_40
.l128_38:
    cmp w2, #112
    b.ne .l128_41
    ldrsw x8, [x19, #24]
    tbz w8, #31, .l128_42
    add w11, w8, #8
    cmn w8, #8
    str w11, [x19, #24]
    b.hi .l128_42
    ldr x11, [x19, #8]
    add x8, x11, x8
    b .l128_43
.l128_35:
    cmp w2, #96
    b.gt .l128_44
    cmp w2, #37
    b.eq .l128_45
    cmp w2, #88
    b.eq .l128_38
    cbnz w2, .l128_39
    b .l128_3
.l128_41:
    ldrsw x8, [x19, #24]
    mov w13, #52429
    cmp w10, #8
    movk w13, #52428, lsl #16
    b.lt .l128_46
    tbz w8, #31, .l128_47
    add w11, w8, #8
    cmn w8, #8
    str w11, [x19, #24]
    b.hi .l128_47
    ldr x11, [x19, #8]
    add x8, x11, x8
    b .l128_48
.l128_42:
    ldr x8, [x19]
    add x11, x8, #8
    str x11, [x19]
.l128_43:
    ldr x8, [x8]
    cbz x8, .l128_49
    cmp w10, #2
    mov w11, #255
    mov w12, #65535
    csel x11, x12, x11, eq
    cmp w10, #4
    mov w13, #52429
    csinv x10, x11, xzr, lt
    orr w24, w24, #0x8
    movk w13, #52428, lsl #16
    and x8, x10, x8
    b .l128_50
.l128_40:
    cmp w12, #5
    b.eq .l128_51
    cmp w12, #10
    b.ne .l128_39
    ldrsw x8, [x19, #24]
    tbz w8, #31, .l128_52
    add w10, w8, #8
    cmn w8, #8
    str w10, [x19, #24]
    b.hi .l128_52
    ldr x10, [x19, #8]
    add x8, x10, x8
    b .l128_53
.l128_44:
    cmp w2, #97
    b.eq .l128_36
    cmp w2, #98
    b.eq .l128_38
.l128_39:
    ldr x0, [sp, #8]
    mov x1, x27
    mov x2, x8
    bl __lasm_put
    b .l128_0
.l128_36:
    ldrsw x8, [x19, #28]
    cmp w10, #16
    b.ne .l128_54
    add x15, sp, #128
    tbz w8, #31, .l128_55
    add w10, w8, #16
    cmn w8, #16
    str w10, [x19, #28]
    b.hi .l128_55
    ldr x10, [x19, #16]
    add x8, x10, x8
    b .l128_56
.l128_46:
    tbz w8, #31, .l128_57
    add w11, w8, #8
    cmn w8, #8
    str w11, [x19, #24]
    b.hi .l128_57
    ldr x11, [x19, #8]
    add x8, x11, x8
    b .l128_58
.l128_54:
    tbz w8, #31, .l128_59
    add w10, w8, #16
    cmn w8, #16
    str w10, [x19, #28]
    b.hi .l128_59
    ldr x10, [x19, #16]
    add x8, x10, x8
    b .l128_60
.l128_47:
    ldr x8, [x19]
    add x11, x8, #8
    str x11, [x19]
.l128_48:
    ldr x11, [x8]
    b .l128_61
.l128_57:
    ldr x8, [x19]
    add x11, x8, #8
    str x11, [x19]
.l128_58:
    ldr w11, [x8]
.l128_61:
    cmp w2, #105
    b.eq .l128_62
    cmp w2, #100
    b.ne .l128_63
.l128_62:
    cmp w10, #7
    b.gt .l128_64
    cmp w10, #4
    b.ne .l128_65
    b .l128_66
.l128_55:
    ldr x8, [x19]
    add x8, x8, #15
    and x8, x8, #0xfffffffffffffff0
    add x10, x8, #16
    str x10, [x19]
.l128_56:
    ldr q0, [x8]
    mov w12, #32767
    str q0, [sp, #16]
    ldr x11, [sp, #24]
    str q0, [sp, #128]
    ubfx x8, x11, #48, #15
    ubfx x10, x11, #32, #16
    cmp w8, w12
    b.ne .l128_67
    ldr x12, [sp, #16]
    lsr x13, x12, #32
    orr w12, w11, w12
    orr w12, w13, w12
    orr w12, w10, w12
    cmp w12, #0
    cinc w13, w29, ne
    b .l128_68
.l128_59:
    ldr x8, [x19]
    add x10, x8, #8
    str x10, [x19]
.l128_60:
    ldr x10, [x8]
    stur xzr, [sp, #44]
    lsr x8, x10, #52
    ands w11, w8, #0x7ff
    cset w8, ne
    ands x12, x10, #0xfffffffffffff
    orr x12, x12, x8, lsl #52
    cinc w13, w29, ne
    cmp w11, #2047
    csel w8, w13, wzr, eq
    cmp w11, #1
    lsr x13, x10, #63
    lsr x12, x12, #32
    stp w13, w8, [sp, #56]
    stp w10, w12, [sp, #36]
    csinc w10, w11, wzr, hi
    sub w10, w10, #1075
    str w10, [sp, #52]
    b .l128_69
.l128_49:
    ldr x0, [sp, #8]
    mov w1, w24
    mov x2, x26
    adrp x3, .l128_70
    add x3, x3, :lo12:.l128_70
    mov x4, xzr
    adrp x5, .l128_71
    add x5, x5, :lo12:.l128_71
    mov w6, #5
    bl __lasm_field
    b .l128_0
.l128_63:
    cmp w10, #2
    mov w8, #255
    mov w12, #65535
    csel x8, x12, x8, eq
    cmp w10, #4
    csinv x8, x8, xzr, lt
    cmp w2, #98
    and x8, x11, x8
    b.eq .l128_72
    cmp w2, #111
    b.ne .l128_50
    mov w7, #3
    mov w15, #1
    cbnz x8, .l128_73
    b .l128_74
.l128_37:
    cbz w11, .l128_75
    ldrsw x8, [x19, #24]
    tbz w8, #31, .l128_76
    add w9, w8, #8
    cmn w8, #8
    str w9, [x19, #24]
    b.hi .l128_76
    ldr x9, [x19, #8]
    add x8, x9, x8
    b .l128_77
.l128_45:
    ldr x0, [sp, #8]
    adrp x1, .l128_78
    add x1, x1, :lo12:.l128_78
    mov w2, #1
    bl __lasm_put
    b .l128_0
.l128_51:
    ldrsw x8, [x19, #24]
    tbz w8, #31, .l128_79
    add w9, w8, #8
    cmn w8, #8
    str w9, [x19, #24]
    b.hi .l128_79
    ldr x9, [x19, #8]
    add x8, x9, x8
    b .l128_80
.l128_67:
    mov w13, wzr
.l128_68:
    cmp w8, #0
    lsr x11, x11, #32
    str w13, [sp, #60]
    cset w14, ne
    cmp w8, #1
    mov w13, #-16495
    orr w10, w10, w14, lsl #16
    csinc w8, w8, wzr, hi
    lsr w11, w11, #31
    mov x12, xzr
    add w8, w8, w13
    str w10, [sp, #140]
    stp w8, w11, [sp, #52]
.l128_81:
    ldr w8, [x15, x12]
    str w8, [x28, x12]
    add x12, x12, #4
    cmp x12, #16
    b.ne .l128_81
    ldr w8, [sp, #60]
.l128_69:
    cmp w2, #97
    b.ne .l128_82
    cbnz w8, .l128_82
    ldr x0, [sp, #8]
    add x1, sp, #36
    mov w2, w24
    mov x3, x26
    mov x4, x9
    bl __lasm_hexfloat
    b .l128_0
.l128_82:
    add x1, sp, #36
    tbnz w24, #7, .l128_83
    ldr x0, [sp, #8]
    mov w3, w24
    mov x4, x26
    mov x5, x9
    bl __lasm_float
    b .l128_0
.l128_83:
    ldr x0, [sp, #8]
    mov w3, w24
    mov x4, x26
    mov x5, x9
    bl __lasm_own_float
    b .l128_0
.l128_79:
    ldr x8, [x19]
    add x9, x8, #8
    str x9, [x19]
.l128_80:
    ldr x9, [sp, #8]
    ldr x8, [x8]
    cmp w10, #2
    ldr x9, [x9, #24]
    b.eq .l128_84
    cmp w10, #4
    b.eq .l128_85
    cmp w10, #8
    b.ne .l128_86
    str x9, [x8]
    b .l128_0
.l128_52:
    ldr x8, [x19]
    add x10, x8, #8
    str x10, [x19]
.l128_53:
    ldr x4, [x8]
    cbz w11, .l128_87
    cbz x4, .l128_87
    ldr x0, [sp, #8]
    mov w1, w24
    mov x2, x26
    mov x3, x9
    bl __lasm_wide_text
    b .l128_0
.l128_65:
    sxth w8, w11
    sxtb w11, w11
    cmp w10, #2
    csel w11, w8, w11, eq
.l128_66:
    sxtw x11, w11
.l128_64:
    cmp x11, #0
    cneg x8, x11, mi
    tbnz x11, #63, .l128_88
    and w10, w24, #0x6
    cbz w10, .l128_50
.l128_88:
    tst w24, #0x2
    mov w10, #43
    mov w12, #32
    csel w10, w12, w10, eq
    cmp x11, #0
    mov w11, #45
    csel w10, w10, w11, ge
    strb w10, [sp, #100]
.l128_50:
    mov w10, #223
    mov w15, wzr
    and w10, w2, w10
    cmp w10, #88
    mov w10, #112
    ccmp w2, w10, #4, ne
    mov w10, #4
    csel w7, w10, wzr, eq
    cbz x8, .l128_74
.l128_73:
    tbz w24, #3, .l128_74
    cbz w7, .l128_89
    cmp w7, #4
    b.eq .l128_90
    cmp w7, #1
    b.ne .l128_91
.l128_90:
    mov w10, #48
    cmp w2, #112
    adrp x11, .l128_92
    add x11, x11, :lo12:.l128_92
    strb w10, [sp, #100]
    mov w10, #120
    csel w10, w10, w2, eq
    cmp w2, #88
    strb w10, [sp, #101]
    adrp x10, .l128_93
    add x10, x10, :lo12:.l128_93
    csel x10, x11, x10, eq
    b .l128_94
.l128_76:
    ldr x8, [x19]
    add x9, x8, #8
    str x9, [x19]
.l128_77:
    ldr w8, [x8]
    stp w8, wzr, [sp, #36]
    cbz w8, .l128_95
    ldr x0, [sp, #8]
    add x4, sp, #36
    mov w1, w24
    mov x2, x26
    mov x3, #-1
    bl __lasm_wide_text
    b .l128_0
.l128_87:
    cmp x9, #5
    adrp x8, .l128_70
    add x8, x8, :lo12:.l128_70
    adrp x10, .l128_96
    add x10, x10, :lo12:.l128_96
    csel x8, x10, x8, hi
    cmp x4, #0
    csel x27, x4, x8, ne
    tbnz x9, #63, .l128_97
    ldr x8, [sp, #8]
    ldr x8, [x8, #40]
    cbz x8, .l128_98
    ldrb w11, [x27]
    cbz w11, .l128_99
    mov x8, xzr
    add x10, x27, #1
.l128_100:
    and w11, w11, #0xc0
    cmp w11, #128
    b.eq .l128_101
    cbz x9, .l128_102
    sub x9, x9, #1
.l128_101:
    ldrb w11, [x10, x8]
    add x6, x8, #1
    mov x8, x6
    cbnz w11, .l128_100
    b .l128_103
.l128_72:
    mov w15, wzr
    mov w7, #1
    cbnz x8, .l128_73
.l128_74:
    cbz w7, .l128_89
.l128_91:
    cmp w2, #88
    adrp x10, .l128_93
    add x10, x10, :lo12:.l128_93
    adrp x11, .l128_92
    add x11, x11, :lo12:.l128_92
    csel x10, x11, x10, eq
    cbz x8, .l128_104
.l128_94:
    mov w11, #-1
    mov w13, #63
    lsl w12, w11, w7
    mov w11, w7
    mvn w12, w12
.l128_105:
    and x14, x8, x12
    lsr x8, x8, x11
    ldrb w14, [x10, x14]
    strb w14, [x28, x13]
    sub x13, x13, #1
    cbnz x8, .l128_105
    add w22, w13, #1
    b .l128_106
.l128_89:
    lsr x10, x8, #32
    cbnz x10, .l128_107
    mov w22, #64
    cbnz w8, .l128_108
    b .l128_106
.l128_104:
    mov w22, #64
    b .l128_106
.l128_107:
    mov x14, #-3689348814741910324
    mov w10, #63
    movk x14, #52429
.l128_109:
    mov x11, x8
    umulh x8, x8, x14
    lsr x8, x8, #3
    msub w12, w8, w23, w11
    lsr x11, x11, #33
    cmp x11, #4
    orr w11, w12, #0x30
    strb w11, [x28, x10]
    sub x10, x10, #1
    b.hi .l128_109
    add w22, w10, #1
    cbz w8, .l128_106
.l128_108:
    ldr x10, [sp]
    add x10, x10, w22, sxtw
.l128_110:
    umull x11, w8, w13
    cmp w8, #10
    sub w22, w22, #1
    lsr x11, x11, #35
    msub w12, w11, w23, w8
    mov w8, w11
    orr w12, w12, #0x30
    strb w12, [x10], #-1
    b.hs .l128_110
.l128_106:
    mov w8, #64
    and w10, w24, #0xc0
    sub w8, w8, w22
    sxtw x27, w8
    cbz w10, .l128_111
    add x5, x28, w22, sxtw
    ldr x0, [sp, #8]
    add x4, sp, #100
    mov w1, w24
    mov x2, x26
    mov x3, x9
    mov x6, x27
    bl __lasm_print_apart
    b .l128_0
.l128_111:
    cmp x9, #0
    csinc x8, x9, xzr, ge
    sub x20, x8, x27
    tbz x9, #63, .l128_112
    mov w8, #17
    and w8, w24, w8
    cmp w8, #16
    b.ne .l128_112
    add x0, sp, #100
    mov x28, x19
    mov w19, w15
    bl strlen
    sub x8, x26, x0
    mov w15, w19
    mov x19, x28
    sub x8, x8, x27
    add x28, sp, #36
    cmp x8, x20
    csel x20, x8, x20, gt
.l128_112:
    cmp x20, #1
    add x5, x28, w22, sxtw
    ldr x0, [sp, #8]
    csinc x8, x20, xzr, gt
    tst w24, #0x8
    add x3, sp, #100
    csel x8, x20, x8, eq
    cmp w15, #0
    mov w1, w24
    csel x8, x8, x20, ne
    mov x2, x26
    mov x6, x27
    bic x4, x8, x8, asr #63
    bl __lasm_field
    b .l128_0
.l128_75:
    ldrsw x8, [x19, #24]
    tbz w8, #31, .l128_113
    add w9, w8, #8
    cmn w8, #8
    str w9, [x19, #24]
    b.hi .l128_113
    ldr x9, [x19, #8]
    add x8, x9, x8
    b .l128_114
.l128_113:
    ldr x8, [x19]
    add x9, x8, #8
    str x9, [x19]
.l128_114:
    ldr w8, [x8]
    strb w8, [sp, #104]
    b .l128_115
.l128_85:
    str w9, [x8]
    b .l128_0
.l128_84:
    strh w9, [x8]
    b .l128_0
.l128_86:
    strb w9, [x8]
    b .l128_0
.l128_95:
    strb wzr, [sp, #104]
.l128_115:
    ldr x0, [sp, #8]
    add x5, sp, #104
    mov w1, w24
    mov x2, x26
    adrp x3, .l128_70
    add x3, x3, :lo12:.l128_70
    mov x4, xzr
    mov w6, #1
    bl __lasm_field
    b .l128_0
.l128_97:
    mov x0, x27
    bl strlen
    b .l128_116
.l128_98:
    mov x0, x27
    mov x1, x9
    bl strnlen
.l128_116:
    mov x6, x0
.l128_103:
    ldr x0, [sp, #8]
    mov w1, w24
    mov x2, x26
    adrp x3, .l128_70
    add x3, x3, :lo12:.l128_70
    mov x4, xzr
    mov x5, x27
    bl __lasm_field
    b .l128_0
.l128_99:
    mov x6, xzr
    b .l128_103
.l128_102:
    mov x6, x8
    b .l128_103
.l128_3:
    ldp x20, x19, [sp, #224]
    ldp x22, x21, [sp, #208]
    ldp x24, x23, [sp, #192]
    ldp x26, x25, [sp, #176]
    ldp x28, x27, [sp, #160]
    ldp x29, x30, [sp, #144]
    add sp, sp, #240
    ret
    .section .rodata
.l128_70:
    .zero 1
.l128_71:
    .asciz "(nil)"
.l128_78:
    .asciz "%"
.l128_92:
    .asciz "0123456789ABCDEF"
.l128_93:
    .asciz "0123456789abcdef"
.l128_96:
    .asciz "(null)"
    .balign 4

vfprintf:
    sub sp, sp, #384
    ldp q0, q1, [x2]
    mov x2, sp
    stp x20, x19, [sp, #368]
    mov x19, x0
    add x20, sp, #40
    stp x0, xzr, [sp, #40]
    add x0, sp, #40
    stp x29, x30, [sp, #352]
    stp xzr, xzr, [sp, #64]
    str xzr, [sp, #80]
    str wzr, [sp, #88]
    stp q0, q1, [sp]
    bl __lasm_print
    ldr x9, [sp, #72]
    cbz x9, .l129_0
    mov x10, xzr
    add x11, x20, #52
.l129_1:
    mov x0, x19
    sub x2, x9, x10
    add x1, x11, x10
    mov w8, #64
    svc #0
    cmp x0, #0
    b.le .l129_2
    add x10, x0, x10
    cmp x10, x9
    b.lo .l129_1
    b .l129_0
.l129_2:
    cmp x19, #63
    b.hi .l129_0
    mov w8, #1
    adrp x9, __lasm_unwritten
    lsl x8, x8, x19
    ldr x10, [x9, :lo12:__lasm_unwritten]
    orr x8, x10, x8
    str x8, [x9, :lo12:__lasm_unwritten]
.l129_0:
    ldr w8, [sp, #88]
    ldr w9, [sp, #64]
    ldp x20, x19, [sp, #368]
    ldp x29, x30, [sp, #352]
    cmp w8, #0
    csinv w0, w9, wzr, eq
    add sp, sp, #384
    ret

vsnprintf:
    sub sp, sp, #368
    cmp x1, #0
    add x9, sp, #39
    mov x8, x2
    ldp q0, q1, [x3]
    csel x9, x9, x0, eq
    subs x10, x1, #1
    add x0, sp, #40
    mov x2, sp
    csel x10, xzr, x10, lo
    mov x1, x8
    stp x29, x30, [sp, #352]
    stp xzr, xzr, [sp, #64]
    str xzr, [sp, #80]
    stp x9, x10, [sp, #48]
    str wzr, [sp, #88]
    stp q0, q1, [sp]
    bl __lasm_print
    ldr x8, [sp, #48]
    ldp x29, x30, [sp, #352]
    strb wzr, [x8]
    ldr w8, [sp, #88]
    ldr w9, [sp, #64]
    cmp w8, #0
    csinv w0, w9, wzr, eq
    add sp, sp, #368
    ret

vsprintf:
    sub sp, sp, #48
    ldp q0, q1, [x2]
    mov x8, x1
    mov x3, sp
    mov w1, #2147483647
    mov x2, x8
    str x30, [sp, #32]
    stp q0, q1, [sp]
    bl vsnprintf
    ldr x30, [sp, #32]
    add sp, sp, #48
    ret

vprintf:
    sub sp, sp, #48
    ldp q0, q1, [x1]
    mov x8, x0
    mov x2, sp
    mov w0, #1
    mov x1, x8
    str x30, [sp, #32]
    stp q0, q1, [sp]
    bl vfprintf
    ldr x30, [sp, #32]
    add sp, sp, #48
    ret

printf:
    sub sp, sp, #272
    mov x9, #-56
    mov x10, sp
    add x11, sp, #136
    movk x9, #65408, lsl #32
    add x10, x10, #128
    stp q0, q1, [sp]
    stp x10, x9, [sp, #240]
    add x9, x11, #56
    add x10, sp, #272
    stp x10, x9, [sp, #224]
    mov x8, x0
    mov w0, #1
    ldp q0, q1, [sp, #224]
    stp x1, x2, [sp, #136]
    add x2, sp, #192
    mov x1, x8
    stp x29, x30, [sp, #256]
    stp x3, x4, [sp, #152]
    stp x5, x6, [sp, #168]
    str x7, [sp, #184]
    stp q2, q3, [sp, #32]
    stp q4, q5, [sp, #64]
    stp q6, q7, [sp, #96]
    stp q0, q1, [sp, #192]
    bl vfprintf
    ldp x29, x30, [sp, #256]
    add sp, sp, #272
    ret

fprintf:
    sub sp, sp, #256
    mov x8, #-48
    mov x9, sp
    add x10, sp, #128
    movk x8, #65408, lsl #32
    add x9, x9, #128
    stp q0, q1, [sp]
    stp x8, x30, [sp, #232]
    add x8, x10, #48
    str x9, [sp, #224]
    add x9, sp, #256
    stp x9, x8, [sp, #208]
    ldp q0, q1, [sp, #208]
    stp x2, x3, [sp, #128]
    add x2, sp, #176
    stp x4, x5, [sp, #144]
    stp x6, x7, [sp, #160]
    stp q2, q3, [sp, #32]
    stp q4, q5, [sp, #64]
    stp q6, q7, [sp, #96]
    stp q0, q1, [sp, #176]
    bl vfprintf
    ldr x30, [sp, #240]
    add sp, sp, #256
    ret

sprintf:
    sub sp, sp, #256
    mov x9, #-48
    mov x10, sp
    add x11, sp, #128
    movk x9, #65408, lsl #32
    add x10, x10, #128
    stp q0, q1, [sp]
    stp x10, x9, [sp, #192]
    add x9, x11, #48
    add x10, sp, #256
    stp x10, x9, [sp, #176]
    mov x8, x1
    mov w1, #2147483647
    ldp q0, q1, [sp, #176]
    stp x2, x3, [sp, #128]
    add x3, sp, #208
    mov x2, x8
    str x30, [sp, #240]
    stp x4, x5, [sp, #144]
    stp x6, x7, [sp, #160]
    stp q2, q3, [sp, #32]
    stp q4, q5, [sp, #64]
    stp q6, q7, [sp, #96]
    stp q0, q1, [sp, #208]
    bl vsnprintf
    ldr x30, [sp, #240]
    add sp, sp, #256
    ret

snprintf:
    sub sp, sp, #256
    mov x8, #-40
    mov x9, sp
    add x10, sp, #136
    movk x8, #65408, lsl #32
    add x9, x9, #128
    stp q0, q1, [sp]
    stp x8, x30, [sp, #232]
    add x8, x10, #40
    str x9, [sp, #224]
    add x9, sp, #256
    stp x9, x8, [sp, #208]
    ldp q0, q1, [sp, #208]
    stp x3, x4, [sp, #136]
    add x3, sp, #176
    stp x5, x6, [sp, #152]
    str x7, [sp, #168]
    stp q2, q3, [sp, #32]
    stp q4, q5, [sp, #64]
    stp q6, q7, [sp, #96]
    stp q0, q1, [sp, #176]
    bl vsnprintf
    ldr x30, [sp, #240]
    add sp, sp, #256
    ret

__printf_chk:
    sub sp, sp, #256
    mov x8, #-48
    mov x9, sp
    add x10, sp, #128
    movk x8, #65408, lsl #32
    add x9, x9, #128
    stp q0, q1, [sp]
    stp x8, x30, [sp, #232]
    add x8, x10, #48
    mov w0, #1
    str x9, [sp, #224]
    add x9, sp, #256
    stp x9, x8, [sp, #208]
    ldp q0, q1, [sp, #208]
    stp x2, x3, [sp, #128]
    add x2, sp, #176
    stp x4, x5, [sp, #144]
    stp x6, x7, [sp, #160]
    stp q2, q3, [sp, #32]
    stp q4, q5, [sp, #64]
    stp q6, q7, [sp, #96]
    stp q0, q1, [sp, #176]
    bl vfprintf
    ldr x30, [sp, #240]
    add sp, sp, #256
    ret

__fprintf_chk:
    sub sp, sp, #256
    mov x8, #-40
    mov x9, sp
    add x10, sp, #136
    movk x8, #65408, lsl #32
    add x9, x9, #128
    stp q0, q1, [sp]
    stp x8, x30, [sp, #232]
    add x8, x10, #40
    mov x1, x2
    str x9, [sp, #224]
    add x9, sp, #256
    add x2, sp, #176
    stp x9, x8, [sp, #208]
    ldp q0, q1, [sp, #208]
    stp x3, x4, [sp, #136]
    stp x5, x6, [sp, #152]
    str x7, [sp, #168]
    stp q2, q3, [sp, #32]
    stp q4, q5, [sp, #64]
    stp q6, q7, [sp, #96]
    stp q0, q1, [sp, #176]
    bl vfprintf
    ldr x30, [sp, #240]
    add sp, sp, #256
    ret

__vsnprintf_chk:
    sub sp, sp, #48
    cmp x3, x1
    str x30, [sp, #32]
    b.lo .l139_0
    ldp q0, q1, [x5]
    mov x3, sp
    mov x2, x4
    stp q0, q1, [sp]
    bl vsnprintf
    ldr x30, [sp, #32]
    add sp, sp, #48
    ret
.l139_0:
    bl __chk_fail

__vsprintf_chk:
    sub sp, sp, #48
    ldp q0, q1, [x4]
    mov w9, #2147483647
    mov x8, x3
    cmp x2, x9
    stp x30, x19, [sp, #32]
    mov x19, x2
    csel x1, x2, x9, lo
    mov x3, sp
    mov x2, x8
    stp q0, q1, [sp]
    bl vsnprintf
    sxtw x8, w0
    cmp x8, x19
    b.hs .l140_0
    ldp x30, x19, [sp, #32]
    add sp, sp, #48
    ret
.l140_0:
    bl __chk_fail

__vprintf_chk:
    sub sp, sp, #48
    ldp q0, q1, [x2]
    mov x2, sp
    mov w0, #1
    str x30, [sp, #32]
    stp q0, q1, [sp]
    bl vfprintf
    ldr x30, [sp, #32]
    add sp, sp, #48
    ret

__vfprintf_chk:
    sub sp, sp, #48
    ldp q0, q1, [x3]
    mov x1, x2
    mov x2, sp
    str x30, [sp, #32]
    stp q0, q1, [sp]
    bl vfprintf
    ldr x30, [sp, #32]
    add sp, sp, #48
    ret

__snprintf_chk:
    sub sp, sp, #240
    mov x8, #-24
    mov x9, sp
    add x10, sp, #136
    movk x8, #65408, lsl #32
    add x9, x9, #128
    cmp x3, x1
    stp x9, x8, [sp, #176]
    add x8, x10, #24
    add x9, sp, #240
    str x30, [sp, #224]
    stp x5, x6, [sp, #136]
    stp q0, q1, [sp]
    stp q2, q3, [sp, #32]
    stp q4, q5, [sp, #64]
    stp q6, q7, [sp, #96]
    str x8, [sp, #168]
    stp x7, x9, [sp, #152]
    b.lo .l143_0
    ldp q0, q1, [sp, #160]
    add x3, sp, #192
    mov x2, x4
    stp q0, q1, [sp, #192]
    bl vsnprintf
    ldr x30, [sp, #224]
    add sp, sp, #240
    ret
.l143_0:
    bl __chk_fail

__sprintf_chk:
    sub sp, sp, #240
    mov x8, #-32
    mov x9, sp
    add x10, sp, #128
    movk x8, #65408, lsl #32
    add x9, x9, #128
    stp q0, q1, [sp]
    stp x8, x30, [sp, #216]
    add x8, x10, #32
    str x9, [sp, #208]
    add x9, sp, #240
    stp x9, x8, [sp, #192]
    ldp q0, q1, [sp, #192]
    stp x4, x5, [sp, #128]
    add x4, sp, #160
    stp x6, x7, [sp, #144]
    stp q2, q3, [sp, #32]
    stp q4, q5, [sp, #64]
    stp q6, q7, [sp, #96]
    stp q0, q1, [sp, #160]
    bl __vsprintf_chk
    ldr x30, [sp, #224]
    add sp, sp, #240
    ret

__lasm_wide_file:
    str x30, [sp, #-48]!
    stp x22, x21, [sp, #16]
    ldr x22, [x0, #24]
    mov x21, x1
    stp x20, x19, [sp, #32]
    mov x20, x2
    mov x19, x0
    str xzr, [x0, #40]
    bl __lasm_put
    adrp x8, __lasm_wide_file
    add x8, x8, :lo12:__lasm_wide_file
    str x8, [x19, #40]
    cbz x20, .l145_0
.l145_1:
    ldrb w8, [x21], #1
    and w8, w8, #0xc0
    cmp w8, #128
    cinc x22, x22, ne
    subs x20, x20, #1
    b.ne .l145_1
.l145_0:
    str x22, [x19, #24]
    ldp x20, x19, [sp, #32]
    ldp x22, x21, [sp, #16]
    ldr x30, [sp], #48
    ret

__lasm_wide_memory:
    cbz x2, .l146_0
    str x30, [sp, #-48]!
    stp x22, x21, [sp, #16]
    mov x21, x0
    mov x22, xzr
    stp x20, x19, [sp, #32]
    mov x19, x2
    mov x20, x1
.l146_1:
    sub x2, x19, x22
    add x0, sp, #12
    add x1, x20, x22
    mov x3, xzr
    str wzr, [sp, #12]
    bl mbrtowc
    ldr x9, [x21, #16]
    cmp x0, #1
    csinc x8, x0, xzr, gt
    cbz x9, .l146_2
    ldr w10, [sp, #12]
    ldr x11, [x21, #8]
    sub x9, x9, #1
    str w10, [x11], #4
    stp x11, x9, [x21, #8]
.l146_2:
    ldr x9, [x21, #24]
    add x22, x8, x22
    cmp x22, x19
    add x8, x9, #1
    str x8, [x21, #24]
    b.lo .l146_1
    ldp x20, x19, [sp, #32]
    ldp x22, x21, [sp, #16]
    ldr x30, [sp], #48
.l146_0:
    ret

__lasm_print_wide:
    stp x29, x30, [sp, #-48]!
    stp x22, x21, [sp, #16]
    mov x29, sp
    stp x20, x19, [sp, #32]
    sub sp, sp, #16
    mov x20, x2
    mov x19, x0
    stp x1, x1, [x29, #-16]
    sub x1, x29, #16
    mov x0, xzr
    mov x2, #-1
    mov x3, xzr
    mov x4, xzr
    bl wcsnrtombs
    tbnz x0, #63, .l147_0
    add x9, x0, #16
    mov x8, sp
    mov x22, sp
    and x9, x9, #0xfffffffffffffff0
    sub x21, x8, x9
    mov sp, x21
    sub x1, x29, #8
    add x3, x0, #1
    mov x0, x21
    mov x2, #-1
    mov x4, xzr
    bl wcsnrtombs
    mov x0, x19
    mov x1, x21
    mov x2, x20
    str wzr, [x19, #48]
    stp xzr, xzr, [x19, #24]
    bl __lasm_print
    ldr w8, [x19, #48]
    cmp w8, #0
    csetm w0, ne
    mov sp, x22
    b .l147_1
.l147_0:
    mov w0, #-1
.l147_1:
    mov sp, x29
    ldp x20, x19, [sp, #32]
    ldp x22, x21, [sp, #16]
    ldp x29, x30, [sp], #48
    ret

vfwprintf:
    sub sp, sp, #384
    ldp q0, q1, [x2]
    adrp x8, __lasm_wide_file
    add x8, x8, :lo12:__lasm_wide_file
    stp x20, x19, [sp, #368]
    mov x19, x0
    stp x0, xzr, [sp, #40]
    add x0, sp, #40
    mov x2, sp
    stp x29, x30, [sp, #352]
    add x20, sp, #40
    str x8, [sp, #80]
    stp q0, q1, [sp]
    bl __lasm_print_wide
    cbz w0, .l148_0
    mov w0, #-1
    b .l148_1
.l148_0:
    ldr x9, [sp, #72]
    cbz x9, .l148_2
    mov x10, xzr
    add x11, x20, #52
.l148_3:
    mov x0, x19
    sub x2, x9, x10
    add x1, x11, x10
    mov w8, #64
    svc #0
    cmp x0, #0
    b.le .l148_4
    add x10, x0, x10
    cmp x10, x9
    b.lo .l148_3
    b .l148_2
.l148_4:
    cmp x19, #63
    b.hi .l148_2
    mov w8, #1
    adrp x9, __lasm_unwritten
    lsl x8, x8, x19
    ldr x10, [x9, :lo12:__lasm_unwritten]
    orr x8, x10, x8
    str x8, [x9, :lo12:__lasm_unwritten]
.l148_2:
    ldr w0, [sp, #64]
.l148_1:
    ldp x20, x19, [sp, #368]
    ldp x29, x30, [sp, #352]
    add sp, sp, #384
    ret

vswprintf:
    cbz x1, .l149_0
    sub sp, sp, #384
    ldp q0, q1, [x3]
    mov x8, x2
    sub x9, x1, #1
    stp x30, x19, [sp, #368]
    mov x19, x1
    adrp x10, __lasm_wide_memory
    add x10, x10, :lo12:__lasm_wide_memory
    stp x0, x9, [sp, #48]
    add x0, sp, #40
    mov x2, sp
    mov x1, x8
    str x29, [sp, #352]
    str x10, [sp, #80]
    stp q0, q1, [sp]
    bl __lasm_print_wide
    ldr x8, [sp, #48]
    ldr x29, [sp, #352]
    str wzr, [x8]
    ldr x8, [sp, #64]
    cmp x8, x19
    ldp x30, x19, [sp, #368]
    ccmp w0, #0, #0, lo
    csinv w0, w8, wzr, eq
    add sp, sp, #384
    ret
.l149_0:
    mov w0, #-1
    ret

vwprintf:
    sub sp, sp, #48
    ldp q0, q1, [x1]
    mov x8, x0
    mov x2, sp
    mov w0, #1
    mov x1, x8
    str x30, [sp, #32]
    stp q0, q1, [sp]
    bl vfwprintf
    ldr x30, [sp, #32]
    add sp, sp, #48
    ret

wprintf:
    sub sp, sp, #272
    mov x9, #-56
    mov x10, sp
    add x11, sp, #136
    movk x9, #65408, lsl #32
    add x10, x10, #128
    stp q0, q1, [sp]
    stp x10, x9, [sp, #240]
    add x9, x11, #56
    add x10, sp, #272
    stp x10, x9, [sp, #224]
    mov x8, x0
    mov w0, #1
    ldp q0, q1, [sp, #224]
    stp x1, x2, [sp, #136]
    add x2, sp, #192
    mov x1, x8
    stp x29, x30, [sp, #256]
    stp x3, x4, [sp, #152]
    stp x5, x6, [sp, #168]
    str x7, [sp, #184]
    stp q2, q3, [sp, #32]
    stp q4, q5, [sp, #64]
    stp q6, q7, [sp, #96]
    stp q0, q1, [sp, #192]
    bl vfwprintf
    ldp x29, x30, [sp, #256]
    add sp, sp, #272
    ret

fwprintf:
    sub sp, sp, #256
    mov x8, #-48
    mov x9, sp
    add x10, sp, #128
    movk x8, #65408, lsl #32
    add x9, x9, #128
    stp q0, q1, [sp]
    stp x8, x30, [sp, #232]
    add x8, x10, #48
    str x9, [sp, #224]
    add x9, sp, #256
    stp x9, x8, [sp, #208]
    ldp q0, q1, [sp, #208]
    stp x2, x3, [sp, #128]
    add x2, sp, #176
    stp x4, x5, [sp, #144]
    stp x6, x7, [sp, #160]
    stp q2, q3, [sp, #32]
    stp q4, q5, [sp, #64]
    stp q6, q7, [sp, #96]
    stp q0, q1, [sp, #176]
    bl vfwprintf
    ldr x30, [sp, #240]
    add sp, sp, #256
    ret

swprintf:
    sub sp, sp, #256
    mov x8, #-40
    mov x9, sp
    add x10, sp, #136
    movk x8, #65408, lsl #32
    add x9, x9, #128
    stp q0, q1, [sp]
    stp x8, x30, [sp, #232]
    add x8, x10, #40
    str x9, [sp, #224]
    add x9, sp, #256
    stp x9, x8, [sp, #208]
    ldp q0, q1, [sp, #208]
    stp x3, x4, [sp, #136]
    add x3, sp, #176
    stp x5, x6, [sp, #152]
    str x7, [sp, #168]
    stp q2, q3, [sp, #32]
    stp q4, q5, [sp, #64]
    stp q6, q7, [sp, #96]
    stp q0, q1, [sp, #176]
    bl vswprintf
    ldr x30, [sp, #240]
    add sp, sp, #256
    ret

__wprintf_chk:
    sub sp, sp, #256
    mov x8, #-48
    mov x9, sp
    add x10, sp, #128
    movk x8, #65408, lsl #32
    add x9, x9, #128
    stp q0, q1, [sp]
    stp x8, x30, [sp, #232]
    add x8, x10, #48
    mov w0, #1
    str x9, [sp, #224]
    add x9, sp, #256
    stp x9, x8, [sp, #208]
    ldp q0, q1, [sp, #208]
    stp x2, x3, [sp, #128]
    add x2, sp, #176
    stp x4, x5, [sp, #144]
    stp x6, x7, [sp, #160]
    stp q2, q3, [sp, #32]
    stp q4, q5, [sp, #64]
    stp q6, q7, [sp, #96]
    stp q0, q1, [sp, #176]
    bl vfwprintf
    ldr x30, [sp, #240]
    add sp, sp, #256
    ret

__fwprintf_chk:
    sub sp, sp, #256
    mov x8, #-40
    mov x9, sp
    add x10, sp, #136
    movk x8, #65408, lsl #32
    add x9, x9, #128
    stp q0, q1, [sp]
    stp x8, x30, [sp, #232]
    add x8, x10, #40
    mov x1, x2
    str x9, [sp, #224]
    add x9, sp, #256
    add x2, sp, #176
    stp x9, x8, [sp, #208]
    ldp q0, q1, [sp, #208]
    stp x3, x4, [sp, #136]
    stp x5, x6, [sp, #152]
    str x7, [sp, #168]
    stp q2, q3, [sp, #32]
    stp q4, q5, [sp, #64]
    stp q6, q7, [sp, #96]
    stp q0, q1, [sp, #176]
    bl vfwprintf
    ldr x30, [sp, #240]
    add sp, sp, #256
    ret

__swprintf_chk:
    sub sp, sp, #240
    cmp x3, x1
    str x30, [sp, #224]
    stp x5, x6, [sp, #136]
    str x7, [sp, #152]
    stp q0, q1, [sp]
    stp q2, q3, [sp, #32]
    stp q4, q5, [sp, #64]
    stp q6, q7, [sp, #96]
    b.lo .l156_0
    add x9, sp, #136
    add x8, sp, #240
    mov x10, sp
    add x9, x9, #24
    add x3, sp, #160
    mov x2, x4
    stp x8, x9, [sp, #192]
    mov x8, #-24
    add x9, x10, #128
    movk x8, #65408, lsl #32
    stp x9, x8, [sp, #208]
    ldp q0, q1, [sp, #192]
    stp q0, q1, [sp, #160]
    bl vswprintf
    ldr x30, [sp, #224]
    add sp, sp, #240
    ret
.l156_0:
    bl __chk_fail

stdin:
    .xword 0
    .balign 4

stdout:
    .xword 1
    .balign 4

stderr:
    .xword 2
    .balign 4

__lasm_unwritten:
    .xword 0
    .balign 4

syscall:
    sub sp, sp, #288
    mov x11, sp
    mov x12, #-56
    add x9, sp, #136
    add x11, x11, #128
    movk x12, #65408, lsl #32
    mov x8, xzr
    add x10, sp, #288
    add x9, x9, #56
    stp x11, x12, [sp, #256]
    mov w13, #-56
    add x11, sp, #192
    str x29, [sp, #272]
    stp x1, x2, [sp, #136]
    stp x3, x4, [sp, #152]
    stp x5, x6, [sp, #168]
    str x7, [sp, #184]
    stp q0, q1, [sp]
    stp q2, q3, [sp, #32]
    stp q4, q5, [sp, #64]
    stp q6, q7, [sp, #96]
    stp x10, x9, [sp, #240]
.l161_0:
    tbnz w13, #31, .l161_1
    mov w12, w13
    b .l161_2
.l161_1:
    add w12, w13, #8
    cmn w13, #8
    str w12, [sp, #264]
    b.hi .l161_2
    add x13, x9, w13, sxtw
    mov x14, x10
    mov x10, x13
    b .l161_3
.l161_2:
    add x14, x10, #8
    str x14, [sp, #240]
.l161_3:
    ldr x10, [x10]
    mov w13, w12
    str x10, [x11, x8]
    add x8, x8, #8
    mov x10, x14
    cmp x8, #48
    b.ne .l161_0
    ldp x9, x1, [sp, #192]
    mov x8, x0
    ldp x2, x3, [sp, #208]
    ldp x4, x5, [sp, #224]
    mov x0, x9
    svc #0
    cmn x0, #4095
    b.lo .l161_4
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l161_4:
    ldr x29, [sp, #272]
    add sp, sp, #288
    ret

read:
    mov w8, #63
    sxtw x0, w0
    svc #0
    cmn x0, #4095
    b.lo .l162_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l162_0:
    ret

write:
    mov w8, #64
    sxtw x0, w0
    svc #0
    cmn x0, #4095
    b.lo .l163_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l163_0:
    ret

close:
    mov w8, #57
    mov x1, xzr
    mov x2, xzr
    sxtw x0, w0
    svc #0
    cmn x0, #4095
    b.lo .l164_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l164_0:
    ret

__lasm_openat:
    mov w8, #56
    mov x4, xzr
    mov x5, xzr
    sxtw x0, w0
    sxtw x2, w2
    sxtw x3, w3
    svc #0
    cmn x0, #4095
    b.lo .l165_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l165_0:
    ret

open:
    sub sp, sp, #208
    mov x8, #-48
    mov x9, sp
    add x10, sp, #128
    movk x8, #65408, lsl #32
    add x9, x9, #128
    stp x2, x3, [sp, #128]
    stp x9, x8, [sp, #192]
    add x8, x10, #48
    add x9, sp, #208
    stp x4, x5, [sp, #144]
    stp x6, x7, [sp, #160]
    stp q0, q1, [sp]
    stp q2, q3, [sp, #32]
    stp q4, q5, [sp, #64]
    stp q6, q7, [sp, #96]
    stp x9, x8, [sp, #176]
    tbnz w1, #6, .l166_0
    mov x3, xzr
    b .l166_1
.l166_0:
    ldp x10, x9, [sp, #176]
    ldrsw x8, [sp, #200]
    cmn w8, #7
    add x9, x9, x8
    csel x8, x9, x10, lt
    ldrsw x3, [x8]
.l166_1:
    sxtw x2, w1
    mov x1, x0
    mov x0, #-100
    mov w8, #56
    mov x4, xzr
    mov x5, xzr
    svc #0
    cmn x0, #4095
    b.lo .l166_2
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l166_2:
    add sp, sp, #208
    ret

openat:
    sub sp, sp, #208
    mov x8, #-40
    mov x9, sp
    add x10, sp, #136
    movk x8, #65408, lsl #32
    add x9, x9, #128
    stp x3, x4, [sp, #136]
    stp x9, x8, [sp, #192]
    add x8, x10, #40
    add x9, sp, #208
    stp x5, x6, [sp, #152]
    stp q0, q1, [sp]
    stp q2, q3, [sp, #32]
    stp q4, q5, [sp, #64]
    stp q6, q7, [sp, #96]
    str x8, [sp, #184]
    stp x7, x9, [sp, #168]
    tbnz w2, #6, .l167_0
    mov x3, xzr
    b .l167_1
.l167_0:
    ldp x10, x9, [sp, #176]
    ldrsw x8, [sp, #200]
    cmn w8, #7
    add x9, x9, x8
    csel x8, x9, x10, lt
    ldrsw x3, [x8]
.l167_1:
    sxtw x0, w0
    sxtw x2, w2
    mov w8, #56
    mov x4, xzr
    mov x5, xzr
    svc #0
    cmn x0, #4095
    b.lo .l167_2
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l167_2:
    add sp, sp, #208
    ret

open64:
    sub sp, sp, #208
    mov x8, #-48
    mov x9, sp
    add x10, sp, #128
    movk x8, #65408, lsl #32
    add x9, x9, #128
    stp x2, x3, [sp, #128]
    stp x9, x8, [sp, #192]
    add x8, x10, #48
    add x9, sp, #208
    stp x4, x5, [sp, #144]
    stp x6, x7, [sp, #160]
    stp q0, q1, [sp]
    stp q2, q3, [sp, #32]
    stp q4, q5, [sp, #64]
    stp q6, q7, [sp, #96]
    stp x9, x8, [sp, #176]
    tbnz w1, #6, .l168_0
    mov x3, xzr
    b .l168_1
.l168_0:
    ldp x10, x9, [sp, #176]
    ldrsw x8, [sp, #200]
    cmn w8, #7
    add x9, x9, x8
    csel x8, x9, x10, lt
    ldrsw x3, [x8]
.l168_1:
    sxtw x2, w1
    mov x1, x0
    mov x0, #-100
    mov w8, #56
    mov x4, xzr
    mov x5, xzr
    svc #0
    cmn x0, #4095
    b.lo .l168_2
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l168_2:
    add sp, sp, #208
    ret

openat64:
    sub sp, sp, #208
    mov x8, #-40
    mov x9, sp
    add x10, sp, #136
    movk x8, #65408, lsl #32
    add x9, x9, #128
    stp x3, x4, [sp, #136]
    stp x9, x8, [sp, #192]
    add x8, x10, #40
    add x9, sp, #208
    stp x5, x6, [sp, #152]
    stp q0, q1, [sp]
    stp q2, q3, [sp, #32]
    stp q4, q5, [sp, #64]
    stp q6, q7, [sp, #96]
    str x8, [sp, #184]
    stp x7, x9, [sp, #168]
    tbnz w2, #6, .l169_0
    mov x3, xzr
    b .l169_1
.l169_0:
    ldp x10, x9, [sp, #176]
    ldrsw x8, [sp, #200]
    cmn w8, #7
    add x9, x9, x8
    csel x8, x9, x10, lt
    ldrsw x3, [x8]
.l169_1:
    sxtw x0, w0
    sxtw x2, w2
    mov w8, #56
    mov x4, xzr
    mov x5, xzr
    svc #0
    cmn x0, #4095
    b.lo .l169_2
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l169_2:
    add sp, sp, #208
    ret

creat:
    mov x9, x0
    mov x0, #-100
    sxtw x3, w1
    mov w8, #56
    mov w2, #577
    mov x4, xzr
    mov x1, x9
    mov x5, xzr
    svc #0
    cmn x0, #4095
    b.lo .l170_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l170_0:
    ret

creat64:
    mov x9, x0
    mov x0, #-100
    sxtw x3, w1
    mov w8, #56
    mov w2, #577
    mov x4, xzr
    mov x1, x9
    mov x5, xzr
    svc #0
    cmn x0, #4095
    b.lo .l171_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l171_0:
    ret

lseek:
    mov w8, #62
    sxtw x0, w0
    sxtw x2, w2
    svc #0
    cmn x0, #4095
    b.lo .l172_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l172_0:
    ret

unlink:
    mov x1, x0
    mov x0, #-100
    mov w8, #35
    mov x2, xzr
    svc #0
    cmn x0, #4095
    b.lo .l173_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l173_0:
    ret

remove:
    mov x1, x0
    mov x0, #-100
    mov w8, #35
    mov x2, xzr
    svc #0
    cmn x0, #1, lsl #12
    b.ls .l174_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov w0, #-1
    str w8, [x9, :lo12:__lasm_errno]
    tbnz w0, #31, .l174_1
    b .l174_2
.l174_0:
    adrp x8, __lasm_errno
    ldr w8, [x8, :lo12:__lasm_errno]
    tbz w0, #31, .l174_2
.l174_1:
    cmp w8, #21
    b.ne .l174_2
    mov x0, x1
    b rmdir
.l174_2:
    ret

rename:
    mov x3, x1
    mov x1, x0
    mov x0, #-100
    mov w8, #276
    mov x2, #-100
    mov x4, xzr
    mov x5, xzr
    svc #0
    cmn x0, #4095
    b.lo .l175_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l175_0:
    ret

fdopen:
    cmp w0, #63
    b.ls .l176_0
.l176_1:
    mov x0, xzr
    adrp x8, __lasm_errno
    mov w9, #22
    str w9, [x8, :lo12:__lasm_errno]
    ret
.l176_0:
    ldrb w8, [x1]
    mov w9, #1
    mov w10, #1
    movk w10, #66, lsl #16
    sub w8, w8, #97
    lsl w9, w9, w8
    cmp w8, #22
    and w8, w9, w10
    ccmp w8, #0, #4, ls
    b.eq .l176_1
    adrp x8, __lasm_streams
    add x8, x8, :lo12:__lasm_streams
    mov w9, #12
    mov w10, #1
    adrp x11, __lasm_unwritten
    umaddl x8, w0, w9, x8
    lsl x9, x10, x0
    ldr x10, [x11, :lo12:__lasm_unwritten]
    mov w0, w0
    bic x9, x10, x9
    str wzr, [x8, #8]
    str x9, [x11, :lo12:__lasm_unwritten]
    ret

fopen:
    ldrb w8, [x1]
    mov w9, #1
    mov w11, #1
    movk w11, #66, lsl #16
    sub w10, w8, #97
    lsl w9, w9, w10
    cmp w10, #22
    and w9, w9, w11
    ccmp w9, #0, #4, ls
    b.eq .l177_0
    mov w10, wzr
    mov w9, wzr
    add x11, x1, #1
.l177_1:
    ldrb w12, [x11], #1
    cbz w12, .l177_2
    cmp w12, #44
    b.eq .l177_2
    cmp w12, #120
    cset w13, eq
    cmp w12, #43
    cset w12, eq
    orr w9, w9, w13, lsl #7
    orr w10, w10, w12
    b .l177_1
.l177_2:
    cmp w8, #114
    mov w11, #2
    mov x1, x0
    cset w12, ne
    cmp w10, #0
    mov w10, #1088
    csel w11, w12, w11, eq
    cmp w8, #97
    mov w12, #576
    csel w10, w10, wzr, eq
    cmp w8, #119
    mov x0, #-100
    csel w8, w12, w10, eq
    mov w3, #438
    mov x4, xzr
    orr w8, w8, w11
    mov x5, xzr
    orr w2, w8, w9
    mov w8, #56
    svc #0
    cmn x0, #4095
    b.lo .l177_3
    neg w8, w0
    adrp x10, __lasm_errno
    mov x9, xzr
    str w8, [x10, :lo12:__lasm_errno]
    b .l177_4
.l177_3:
    tbnz w0, #31, .l177_5
    cmp w0, #64
    b.lo .l177_6
    and x0, x0, #0xffffffff
    mov x1, xzr
    mov x2, xzr
    mov w8, #57
    svc #0
    mov x9, xzr
    adrp x8, __lasm_errno
    mov w10, #24
    b .l177_7
.l177_0:
    mov x9, xzr
    adrp x8, __lasm_errno
    mov w10, #22
.l177_7:
    str w10, [x8, :lo12:__lasm_errno]
    b .l177_4
.l177_5:
    mov x9, xzr
    b .l177_4
.l177_6:
    and x9, x0, #0xffffffff
    tbz w2, #10, .l177_8
    mov x0, x9
    mov w8, #62
    mov x1, xzr
    mov w2, #2
    svc #0
    cmn x0, #4095
    b.lo .l177_8
    neg w8, w0
    adrp x10, __lasm_errno
    str w8, [x10, :lo12:__lasm_errno]
.l177_8:
    mov w8, #12
    adrp x10, __lasm_streams
    add x10, x10, :lo12:__lasm_streams
    mov w11, #1
    adrp x12, __lasm_unwritten
    umaddl x8, w9, w8, x10
    lsl x10, x11, x9
    ldr x11, [x12, :lo12:__lasm_unwritten]
    bic x10, x11, x10
    str wzr, [x8, #8]
    str x10, [x12, :lo12:__lasm_unwritten]
.l177_4:
    mov x0, x9
    ret

fopen64:
    b fopen

fclose:
    sxtw x0, w0
    mov w8, #57
    mov x1, xzr
    mov x2, xzr
    svc #0
    cmn x0, #4095
    b.lo .l179_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l179_0:
    ret

fileno:
    ret

__lasm_take:
    mov x10, x1
    mov x11, x0
    adrp x13, __lasm_streams
    add x13, x13, :lo12:__lasm_streams
    cbz x1, .l181_0
    mov w8, #12
    mov x9, xzr
    smaddl x8, w2, w8, x13
.l181_1:
    ldurh w12, [x8, #8]
    cbz w12, .l181_2
    sub w12, w12, #1
    sxth x14, w12
    sturh w12, [x8, #8]
    add x12, x9, #1
    cmp x10, x12
    ldrb w14, [x8, x14]
    strb w14, [x11, x9]
    mov x9, x12
    b.ne .l181_1
    mov x9, x10
    b .l181_3
.l181_0:
    mov x9, xzr
.l181_2:
    cmp x9, x10
    b.hs .l181_3
    sxtw x12, w2
.l181_4:
    mov x0, x12
    sub x2, x10, x9
    add x1, x11, x9
    mov w8, #63
    svc #0
    cmn x0, #4095
    b.hs .l181_5
    cmp x0, #0
    b.le .l181_6
    add x9, x0, x9
    cmp x9, x10
    b.lo .l181_4
    b .l181_3
.l181_5:
    neg w8, w0
    adrp x10, __lasm_errno
    str w8, [x10, :lo12:__lasm_errno]
    mov w8, #2
    b .l181_7
.l181_6:
    mov w8, #1
    cinc w8, w8, ne
.l181_7:
    mov w10, #12
    smaddl x10, w12, w10, x13
    ldrh w11, [x10, #10]
    orr w8, w11, w8
    strh w8, [x10, #10]
.l181_3:
    mov x0, x9
    ret

fread:
    cbz x1, .l182_0
    stp x30, x19, [sp, #-16]!
    umulh x8, x1, x2
    mov x19, x1
    cmp xzr, x8
    mov x8, xzr
    b.ne .l182_1
    mul x1, x19, x2
    mov x2, x3
    bl __lasm_take
    udiv x8, x0, x19
.l182_1:
    ldp x30, x19, [sp], #16
    b .l182_2
.l182_0:
    mov x8, xzr
.l182_2:
    mov x0, x8
    ret

__fread_chk:
    stp x30, x19, [sp, #-16]!
    umulh x8, x2, x3
    cmp xzr, x8
    b.ne .l183_0
    mul x8, x2, x3
    mov x19, x2
    cmp x8, x1
    b.hi .l183_0
    cbz x19, .l183_1
    mov x1, x8
    mov x2, x4
    bl __lasm_take
    udiv x0, x0, x19
    b .l183_2
.l183_1:
    mov x0, xzr
.l183_2:
    ldp x30, x19, [sp], #16
    ret
.l183_0:
    bl __chk_fail

fgetc:
    str x30, [sp, #-16]!
    mov x2, x0
    add x0, sp, #12
    mov w1, #1
    bl __lasm_take
    ldrb w8, [sp, #12]
    cmp x0, #0
    csinv w0, w8, wzr, ne
    ldr x30, [sp], #16
    ret

getc:
    str x30, [sp, #-16]!
    mov x2, x0
    add x0, sp, #12
    mov w1, #1
    bl __lasm_take
    ldrb w8, [sp, #12]
    cmp x0, #0
    csinv w0, w8, wzr, ne
    ldr x30, [sp], #16
    ret

_IO_getc:
    str x30, [sp, #-16]!
    mov x2, x0
    add x0, sp, #12
    mov w1, #1
    bl __lasm_take
    ldrb w8, [sp, #12]
    cmp x0, #0
    csinv w0, w8, wzr, ne
    ldr x30, [sp], #16
    ret

getchar:
    str x30, [sp, #-16]!
    add x0, sp, #12
    mov w1, #1
    mov x2, xzr
    bl __lasm_take
    ldrb w8, [sp, #12]
    cmp x0, #0
    csinv w0, w8, wzr, ne
    ldr x30, [sp], #16
    ret

ungetc:
    cmn w0, #1
    b.eq .l188_0
    sxtw x8, w1
    mov w10, #12
    adrp x9, __lasm_streams
    add x9, x9, :lo12:__lasm_streams
    smaddl x10, w8, w10, x9
    ldrsh x11, [x10, #8]!
    cmp x11, #8
    b.ne .l188_1
    mov w0, #-1
    ret
.l188_1:
    mov w12, #12
    mov w13, #12
    add w14, w11, #1
    smaddl x12, w1, w12, x9
    strh w14, [x10]
    smaddl x8, w8, w13, x9
    strb w0, [x12, x11]
    and w0, w0, #0xff
    ldrh w9, [x8, #10]
    and w9, w9, #0xfffe
    strh w9, [x8, #10]
.l188_0:
    ret

fgets:
    sub sp, sp, #64
    stp x22, x21, [sp, #32]
    subs w22, w1, #1
    stp x30, x23, [sp, #16]
    stp x20, x19, [sp, #48]
    b.lt .l189_0
    mov x21, x2
    mov w20, w1
    mov x19, x0
    mov x23, xzr
.l189_1:
    cmp x22, x23
    b.eq .l189_2
    add x0, sp, #12
    mov w1, #1
    mov x2, x21
    bl __lasm_take
    cbz x0, .l189_3
    ldrb w9, [sp, #12]
    add x8, x23, #1
    strb w9, [x19, x23]
    mov x23, x8
    cmp w9, #10
    b.ne .l189_1
    mov w22, w8
    b .l189_2
.l189_3:
    mov w22, w23
.l189_2:
    cmp w20, #1
    b.eq .l189_4
    cbnz w22, .l189_4
.l189_0:
    mov x19, xzr
    b .l189_5
.l189_4:
    strb wzr, [x19, w22, sxtw]
.l189_5:
    mov x0, x19
    ldp x20, x19, [sp, #48]
    ldp x22, x21, [sp, #32]
    ldp x30, x23, [sp, #16]
    add sp, sp, #64
    ret

__fgets_chk:
    cmp w2, #1
    b.lt .l190_0
    mov w8, w2
    cmp x8, x1
    b.hi .l190_1
.l190_0:
    mov w1, w2
    mov x2, x3
    b fgets
.l190_1:
    str x30, [sp, #-16]!
    bl __chk_fail

getdelim:
    sub sp, sp, #96
    stp x26, x25, [sp, #32]
    mov x25, xzr
    mov w26, #120
    stp x22, x21, [sp, #64]
    mov w21, w2
    mov x22, x1
    stp x20, x19, [sp, #80]
    mov x20, x3
    mov x19, x0
    stp x30, x27, [sp, #16]
    stp x24, x23, [sp, #48]
.l191_0:
    add x0, sp, #12
    mov w1, #1
    mov x2, x20
    bl __lasm_take
    orr x8, x0, x25
    cbz x8, .l191_1
    mov x23, x0
    ldr x0, [x19]
    ldrb w27, [sp, #12]
    cbz x0, .l191_2
    ldr x8, [x22]
    add x9, x25, #2
    cmp x9, x8
    b.ls .l191_3
    lsl x9, x8, #1
    cmp x8, #59
    csel x24, x9, x26, hi
    b .l191_4
.l191_2:
    mov w24, #120
.l191_4:
    mov x1, x24
    bl realloc
    cbz x0, .l191_1
    str x0, [x19]
    str x24, [x22]
.l191_3:
    cbz x23, .l191_5
    add x8, x25, #1
    strb w27, [x0, x25]
    cbz x23, .l191_6
    cmp w27, w21
    mov x25, x8
    b.ne .l191_0
    b .l191_6
.l191_1:
    mov x8, #-1
    b .l191_7
.l191_5:
    mov x8, x25
.l191_6:
    ldr x9, [x19]
    strb wzr, [x9, x8]
.l191_7:
    ldp x20, x19, [sp, #80]
    mov x0, x8
    ldp x22, x21, [sp, #64]
    ldp x24, x23, [sp, #48]
    ldp x26, x25, [sp, #32]
    ldp x30, x27, [sp, #16]
    add sp, sp, #96
    ret

getline:
    mov x3, x2
    mov w2, #10
    b getdelim

fseek:
    sxtw x9, w0
    cmp w2, #1
    b.ne .l193_0
    mov w8, #12
    adrp x10, __lasm_streams
    add x10, x10, :lo12:__lasm_streams
    smaddl x8, w9, w8, x10
    ldrsh x8, [x8, #8]
    sub x1, x1, x8
.l193_0:
    mov x0, x9
    sxtw x2, w2
    mov w8, #62
    svc #0
    cmn x0, #4095
    b.lo .l193_1
    neg w8, w0
    adrp x9, __lasm_errno
    str w8, [x9, :lo12:__lasm_errno]
    b .l193_2
.l193_1:
    tbnz x0, #63, .l193_2
    mov w8, #12
    adrp x10, __lasm_streams
    add x10, x10, :lo12:__lasm_streams
    smaddl x8, w9, w8, x10
    mov w0, wzr
    ldrh w9, [x8, #10]
    strh wzr, [x8, #8]
    and w9, w9, #0xfffe
    strh w9, [x8, #10]
    ret
.l193_2:
    mov w0, #-1
    ret

ftell:
    sxtw x9, w0
    mov w8, #62
    mov x1, xzr
    mov w2, #1
    mov x0, x9
    svc #0
    cmn x0, #4095
    b.lo .l194_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
    ret
.l194_0:
    tbnz x0, #63, .l194_1
    mov w8, #12
    adrp x10, __lasm_streams
    add x10, x10, :lo12:__lasm_streams
    smaddl x8, w9, w8, x10
    ldrsh x8, [x8, #8]
    sub x0, x0, x8
.l194_1:
    ret

fseeko:
    b fseek

ftello:
    sxtw x9, w0
    mov w8, #62
    mov x1, xzr
    mov w2, #1
    mov x0, x9
    svc #0
    cmn x0, #4095
    b.lo .l196_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
    ret
.l196_0:
    tbnz x0, #63, .l196_1
    mov w8, #12
    adrp x10, __lasm_streams
    add x10, x10, :lo12:__lasm_streams
    smaddl x8, w9, w8, x10
    ldrsh x8, [x8, #8]
    sub x0, x0, x8
.l196_1:
    ret

fgetpos:
    sxtw x10, w0
    mov w8, #62
    mov x9, x1
    mov x1, xzr
    mov w2, #1
    mov x0, x10
    svc #0
    mov x8, x0
    cmn x0, #4095
    b.lo .l197_0
    neg w8, w8
    adrp x10, __lasm_errno
    str w8, [x10, :lo12:__lasm_errno]
    mov x8, #-1
    b .l197_1
.l197_0:
    tbnz x8, #63, .l197_1
    mov w11, #12
    adrp x12, __lasm_streams
    add x12, x12, :lo12:__lasm_streams
    smaddl x10, w10, w11, x12
    ldrsh x10, [x10, #8]
    sub x8, x8, x10
.l197_1:
    asr x0, x8, #63
    str x8, [x9]
    ret

fsetpos:
    ldr x1, [x1]
    mov w2, wzr
    b fseek

lseek64:
    mov w8, #62
    sxtw x0, w0
    sxtw x2, w2
    svc #0
    cmn x0, #4095
    b.lo .l199_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l199_0:
    ret

fseeko64:
    b fseek

ftello64:
    sxtw x9, w0
    mov w8, #62
    mov x1, xzr
    mov w2, #1
    mov x0, x9
    svc #0
    cmn x0, #4095
    b.lo .l201_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
    ret
.l201_0:
    tbnz x0, #63, .l201_1
    mov w8, #12
    adrp x10, __lasm_streams
    add x10, x10, :lo12:__lasm_streams
    smaddl x8, w9, w8, x10
    ldrsh x8, [x8, #8]
    sub x0, x0, x8
.l201_1:
    ret

feof:
    mov w8, #12
    adrp x9, __lasm_streams
    add x9, x9, :lo12:__lasm_streams
    smaddl x8, w0, w8, x9
    ldrh w8, [x8, #10]
    and w0, w8, #0x1
    ret

ferror:
    mov w8, #12
    adrp x9, __lasm_streams
    add x9, x9, :lo12:__lasm_streams
    smaddl x8, w0, w8, x9
    ldrh w8, [x8, #10]
    tbnz w8, #1, .l203_0
    adrp x8, __lasm_unwritten
    ldr x8, [x8, :lo12:__lasm_unwritten]
    lsr x8, x8, x0
    and w0, w8, #0x1
    ret
.l203_0:
    mov w0, #1
    ret

clearerr:
    adrp x8, __lasm_streams
    add x8, x8, :lo12:__lasm_streams
    mov w9, #12
    mov w10, #1
    smaddl x8, w0, w9, x8
    adrp x9, __lasm_unwritten
    lsl x10, x10, x0
    ldr x11, [x9, :lo12:__lasm_unwritten]
    bic x10, x11, x10
    strh wzr, [x8, #10]
    str x10, [x9, :lo12:__lasm_unwritten]
    ret

rewind:
    stp x30, x19, [sp, #-16]!
    mov x1, xzr
    mov w2, wzr
    mov x19, x0
    bl fseek
    adrp x8, __lasm_streams
    add x8, x8, :lo12:__lasm_streams
    mov w9, #12
    mov w10, #1
    adrp x11, __lasm_unwritten
    smaddl x8, w19, w9, x8
    lsl x9, x10, x19
    ldr x10, [x11, :lo12:__lasm_unwritten]
    bic x9, x10, x9
    strh wzr, [x8, #10]
    str x9, [x11, :lo12:__lasm_unwritten]
    ldp x30, x19, [sp], #16
    ret

setvbuf:
    mov w0, wzr
    ret

setbuf:
    ret

setlinebuf:
    ret

strerror:
    stp x30, x21, [sp, #-32]!
    stp x20, x19, [sp, #16]
    mov w19, w0
    cmp w0, #133
    b.hi .l209_0
    adrp x20, __lasm_errors
    add x20, x20, :lo12:__lasm_errors
    cbz w19, .l209_1
    mov w21, w19
.l209_2:
    mov x0, x20
    bl strlen
    add x8, x0, x20
    subs w21, w21, #1
    add x20, x8, #1
    b.ne .l209_2
.l209_1:
    ldrb w8, [x20]
    cbnz w8, .l209_3
.l209_0:
    adrp x20, __lasm_error_text
    add x20, x20, :lo12:__lasm_error_text
    adrp x1, .l209_4
    add x1, x1, :lo12:.l209_4
    mov x0, x20
    mov w2, w19
    bl sprintf
.l209_3:
    mov x0, x20
    ldp x20, x19, [sp, #16]
    ldp x30, x21, [sp], #32
    ret
    .section .rodata
.l209_4:
    .asciz "Unknown error %d"
    .balign 4

perror:
    stp x30, x19, [sp, #-16]!
    adrp x8, __lasm_errno
    mov x19, x0
    ldr w8, [x8, :lo12:__lasm_errno]
    mov w0, w8
    bl strerror
    mov x3, x0
    cbz x19, .l210_0
    ldrb w8, [x19]
    cbz w8, .l210_0
    adrp x1, .l210_1
    add x1, x1, :lo12:.l210_1
    mov w0, #2
    mov x2, x19
    ldp x30, x19, [sp], #16
    b fprintf
.l210_0:
    adrp x1, .l210_2
    add x1, x1, :lo12:.l210_2
    mov w0, #2
    mov x2, x3
    ldp x30, x19, [sp], #16
    b fprintf
    .section .rodata
.l210_1:
    .asciz "%s: %s\n"
.l210_2:
    .asciz "%s\n"
    .balign 4

__lasm_streams:
    .zero 768
    .balign 4

__lasm_errors:
    .asciz "Success\000Operation not permitted\000No such file or directory\000No such process\000Interrupted system call\000Input/output error\000No such device or address\000Argument list too long\000Exec format error\000Bad file descriptor\000No child processes\000Resource temporarily unavailable\000Cannot allocate memory\000Permission denied\000Bad address\000Block device required\000Device or resource busy\000File exists\000Invalid cross-device link\000No such device\000Not a directory\000Is a directory\000Invalid argument\000Too many open files in system\000Too many open files\000Inappropriate ioctl for device\000Text file busy\000File too large\000No space left on device\000Illegal seek\000Read-only file system\000Too many links\000Broken pipe\000Numerical argument out of domain\000Numerical result out of range\000Resource deadlock avoided\000File name too long\000No locks available\000Function not implemented\000Directory not empty\000Too many levels of symbolic links\000\000No message of desired type\000Identifier removed\000Channel number out of range\000Level 2 not synchronized\000Level 3 halted\000Level 3 reset\000Link number out of range\000Protocol driver not attached\000No CSI structure available\000Level 2 halted\000Invalid exchange\000Invalid request descriptor\000Exchange full\000No anode\000Invalid request code\000Invalid slot\000\000Bad font file format\000Device not a stream\000No data available\000Timer expired\000Out of streams resources\000Machine is not on the network\000Package not installed\000Object is remote\000Link has been severed\000Advertise error\000Srmount error\000Communication error on send\000Protocol error\000Multihop attempted\000RFS specific error\000Bad message\000Value too large for defined data type\000Name not unique on network\000File descriptor in bad state\000Remote address changed\000Can not access a needed shared library\000Accessing a corrupted shared library\000.lib section in a.out corrupted\000Attempting to link in too many shared libraries\000Cannot exec a shared library directly\000Invalid or incomplete multibyte or wide character\000Interrupted system call should be restarted\000Streams pipe error\000Too many users\000Socket operation on non-socket\000Destination address required\000Message too long\000Protocol wrong type for socket\000Protocol not available\000Protocol not supported\000Socket type not supported\000Operation not supported\000Protocol family not supported\000Address family not supported by protocol\000Address already in use\000Cannot assign requested address\000Network is down\000Network is unreachable\000Network dropped connection on reset\000Software caused connection abort\000Connection reset by peer\000No buffer space available\000Transport endpoint is already connected\000Transport endpoint is not connected\000Cannot send after transport endpoint shutdown\000Too many references: cannot splice\000Connection timed out\000Connection refused\000Host is down\000No route to host\000Operation already in progress\000Operation now in progress\000Stale file handle\000Structure needs cleaning\000Not a XENIX named type file\000No XENIX semaphores available\000Is a named type file\000Remote I/O error\000Disk quota exceeded\000No medium found\000Wrong medium type\000Operation canceled\000Required key not available\000Key has expired\000Key has been revoked\000Key was rejected by service\000Owner died\000State not recoverable\000Operation not possible due to RF-kill\000Memory page has hardware error\000"
    .balign 4

__lasm_error_text:
    .zero 32
    .balign 4

__lasm_checked:
    cmn x0, #4095
    b.lo .l214_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l214_0:
    ret

mkdirat:
    mov w2, w2
    mov w8, #34
    sxtw x0, w0
    svc #0
    cmn x0, #4095
    b.lo .l215_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l215_0:
    ret

mkdir:
    mov w2, w1
    mov x1, x0
    mov x0, #-100
    mov w8, #34
    svc #0
    cmn x0, #4095
    b.lo .l216_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l216_0:
    ret

unlinkat:
    mov w8, #35
    sxtw x0, w0
    sxtw x2, w2
    svc #0
    cmn x0, #4095
    b.lo .l217_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l217_0:
    ret

rmdir:
    mov x1, x0
    mov x0, #-100
    mov w8, #35
    mov w2, #512
    svc #0
    cmn x0, #4095
    b.lo .l218_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l218_0:
    ret

renameat:
    mov w8, #276
    mov x4, xzr
    mov x5, xzr
    sxtw x0, w0
    sxtw x2, w2
    svc #0
    cmn x0, #4095
    b.lo .l219_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l219_0:
    ret

chdir:
    mov w8, #49
    mov x1, xzr
    mov x2, xzr
    svc #0
    cmn x0, #4095
    b.lo .l220_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l220_0:
    ret

fchdir:
    mov w8, #50
    mov x1, xzr
    mov x2, xzr
    sxtw x0, w0
    svc #0
    cmn x0, #4095
    b.lo .l221_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l221_0:
    ret

getcwd:
    str x30, [sp, #-32]!
    stp x20, x19, [sp, #16]
    mov x20, x1
    cbz x0, .l222_0
    cbz x20, .l222_1
    mov x9, x0
    mov x19, xzr
    b .l222_2
.l222_0:
    cmp x20, #0
    mov w8, #4096
    csel x20, x8, x20, eq
    mov x0, x20
    bl malloc
    mov x9, x0
    cbz x0, .l222_3
    mov x19, x9
.l222_2:
    mov x0, x9
    mov w8, #17
    mov x1, x20
    mov x2, xzr
    svc #0
    cmn x0, #4095
    b.lo .l222_4
    neg w8, w0
    adrp x9, __lasm_errno
    str w8, [x9, :lo12:__lasm_errno]
    b .l222_5
.l222_4:
    tbnz x0, #63, .l222_5
    cbz x19, .l222_3
    mov x0, x19
    bl strlen
    mov x8, x0
    mov x0, x19
    ldp x20, x19, [sp, #16]
    add x1, x8, #1
    ldr x30, [sp], #32
    b realloc
.l222_5:
    mov x0, x19
    bl free
    mov x9, xzr
    b .l222_3
.l222_1:
    mov x9, xzr
    adrp x8, __lasm_errno
    mov w10, #22
    str w10, [x8, :lo12:__lasm_errno]
.l222_3:
    ldp x20, x19, [sp, #16]
    mov x0, x9
    ldr x30, [sp], #32
    ret

faccessat:
    mov w8, #48
    sxtw x0, w0
    sxtw x2, w2
    svc #0
    cmn x0, #4095
    b.lo .l223_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l223_0:
    ret

access:
    sxtw x2, w1
    mov w8, #48
    mov x1, x0
    mov x0, #-100
    svc #0
    cmn x0, #4095
    b.lo .l224_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l224_0:
    ret

linkat:
    mov w8, #37
    mov x5, xzr
    sxtw x0, w0
    sxtw x2, w2
    sxtw x4, w4
    svc #0
    cmn x0, #4095
    b.lo .l225_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l225_0:
    ret

link:
    mov x3, x1
    mov x1, x0
    mov x0, #-100
    mov w8, #37
    mov x2, #-100
    mov x4, xzr
    mov x5, xzr
    svc #0
    cmn x0, #4095
    b.lo .l226_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l226_0:
    ret

symlinkat:
    mov w8, #36
    sxtw x1, w1
    svc #0
    cmn x0, #4095
    b.lo .l227_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l227_0:
    ret

symlink:
    mov x2, x1
    mov w8, #36
    mov x1, #-100
    svc #0
    cmn x0, #4095
    b.lo .l228_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l228_0:
    ret

readlinkat:
    mov w8, #78
    mov x4, xzr
    mov x5, xzr
    sxtw x0, w0
    svc #0
    cmn x0, #4095
    b.lo .l229_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l229_0:
    ret

readlink:
    mov x3, x2
    mov x2, x1
    mov x1, x0
    mov x0, #-100
    mov w8, #78
    mov x4, xzr
    mov x5, xzr
    svc #0
    cmn x0, #4095
    b.lo .l230_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l230_0:
    ret

__readlink_chk:
    mov x9, x2
    cmp x2, x3
    b.hi .l231_0
    mov x2, x1
    mov x1, x0
    mov x0, #-100
    mov w8, #78
    mov x3, x9
    mov x4, xzr
    mov x5, xzr
    svc #0
    cmn x0, #4095
    b.lo .l231_1
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l231_1:
    ret
.l231_0:
    str x30, [sp, #-16]!
    bl __chk_fail

__readlinkat_chk:
    cmp x3, x4
    b.hi .l232_0
    sxtw x0, w0
    mov w8, #78
    mov x4, xzr
    mov x5, xzr
    svc #0
    cmn x0, #4095
    b.lo .l232_1
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l232_1:
    ret
.l232_0:
    str x30, [sp, #-16]!
    bl __chk_fail

realpath:
    stp x29, x30, [sp, #-96]!
    stp x28, x27, [sp, #16]
    stp x26, x25, [sp, #32]
    stp x24, x23, [sp, #48]
    stp x22, x21, [sp, #64]
    stp x20, x19, [sp, #80]
    sub sp, sp, #3, lsl #12
    sub sp, sp, #16
    cbz x0, .l233_0
    ldrb w8, [x0]
    mov x20, x0
    cbz w8, .l233_1
    mov x0, x20
    mov x19, x1
    bl strlen
    cmp x0, #4095
    b.ls .l233_2
.l233_3:
    mov x0, xzr
    adrp x8, __lasm_errno
    mov w9, #36
    str w9, [x8, :lo12:__lasm_errno]
    b .l233_4
.l233_0:
    mov w8, #22
    b .l233_5
.l233_1:
    mov w8, #2
.l233_5:
    mov x0, xzr
.l233_6:
    adrp x9, __lasm_errno
    str w8, [x9, :lo12:__lasm_errno]
.l233_4:
    add sp, sp, #3, lsl #12
    add sp, sp, #16
    ldp x20, x19, [sp, #80]
    ldp x22, x21, [sp, #64]
    ldp x24, x23, [sp, #48]
    ldp x26, x25, [sp, #32]
    ldp x28, x27, [sp, #16]
    ldp x29, x30, [sp], #96
    ret
.l233_2:
    add x21, sp, #1, lsl #12
    mov x8, x0
    eor x29, x0, #0xfff
    add x21, x21, #16
    add x2, x8, #1
    mov x1, x20
    add x0, x21, x29
    bl memcpy
    ldrb w8, [x20]
    cmp w8, #47
    b.ne .l233_7
    mov x22, xzr
    b .l233_8
.l233_7:
    add x0, sp, #2, lsl #12
    mov w1, #4096
    add x0, x0, #16
    bl getcwd
    cbz x0, .l233_4
    add x0, sp, #2, lsl #12
    add x0, x0, #16
    bl strlen
    cmp x0, #1
    csel x22, xzr, x0, eq
.l233_8:
    ldrb w8, [x21, x29]
    cbz w8, .l233_9
    add x25, sp, #2, lsl #12
    add x26, sp, #1, lsl #12
    str wzr, [sp, #12]
    add x25, x25, #16
    add x26, x26, #16
    sub x28, x25, #1
.l233_10:
    mov x24, x29
.l233_11:
    ldrb w9, [x26, x24]
    add x24, x24, #1
    cmp w9, #47
    b.eq .l233_11
    add x10, x26, x24
    mov x20, xzr
    sub x1, x10, #1
.l233_12:
    add x8, x10, x20
    ldurb w8, [x8, #-1]
    cbz w8, .l233_13
    cmp w8, #47
    b.eq .l233_13
    add x20, x20, #1
    b .l233_12
.l233_13:
    add x27, x24, x20
    sub x29, x27, #1
    cbz x20, .l233_14
    cmp x20, #1
    b.eq .l233_15
    cmp x20, #2
    b.ne .l233_16
    cmp w9, #46
    b.ne .l233_16
    ldrb w9, [x26, x24]
    cmp w9, #46
    b.ne .l233_16
    cbz x22, .l233_17
.l233_18:
    ldrb w9, [x28, x22]
    cmp w9, #47
    sub x9, x22, #1
    b.eq .l233_19
    cmp x22, #1
    mov x22, x9
    b.ne .l233_18
.l233_19:
    mov x22, x9
    b .l233_14
.l233_15:
    cmp w9, #46
    b.eq .l233_14
.l233_16:
    add x8, x22, x20
    mov x9, #-4097
    sub x8, x8, #4095
    cmp x8, x9
    b.lo .l233_3
    add x23, x22, #1
    mov x2, x20
    mov w8, #47
    add x21, x25, x23
    strb w8, [x25, x22]
    mov x0, x21
    bl memcpy
    strb wzr, [x21, x20]
    add x1, sp, #2, lsl #12
    add x2, sp, #16
    mov x0, #-100
    add x1, x1, #16
    mov w8, #78
    mov w3, #4096
    mov x4, xzr
    mov x5, xzr
    svc #0
    mov x2, x0
    cmn x0, #4095
    b.lo .l233_20
    neg w8, w2
    adrp x9, __lasm_errno
    str w8, [x9, :lo12:__lasm_errno]
    b .l233_21
.l233_20:
    tbnz x2, #63, .l233_22
    ldr w8, [sp, #12]
    cmp w8, #40
    b.ge .l233_23
    cmp x2, x29
    b.hi .l233_3
    sub x8, x24, x2
    ldr w9, [sp, #12]
    add x1, sp, #16
    add x8, x8, x20
    sub x29, x8, #1
    add w9, w9, #1
    add x0, x29, x26
    str w9, [sp, #12]
    bl memcpy
    ldrb w8, [sp, #16]
    cmp w8, #47
    csel x22, xzr, x22, eq
    b .l233_17
.l233_22:
    adrp x8, __lasm_errno
    ldr w8, [x8, :lo12:__lasm_errno]
.l233_21:
    cmp w8, #22
    b.ne .l233_24
    add x8, x27, x26
    add x22, x23, x20
    ldurb w8, [x8, #-1]
.l233_14:
    cmp w8, #47
    b.ne .l233_17
    cbz x22, .l233_17
    sub x8, x22, #4094
    mov x9, #-4097
    cmp x8, x9
    b.lo .l233_3
    add x8, x25, x22
    mov w9, #11823
    add x1, sp, #2, lsl #12
    strh w9, [x8]
    mov x0, #-100
    add x1, x1, #16
    strb wzr, [x8, #2]
    mov w8, #48
    mov x2, xzr
    svc #0
    mov x8, x0
    cmn x0, #4095
    b.hs .l233_25
    tbnz w8, #31, .l233_24
.l233_17:
    ldrb w8, [x26, x29]
    cbnz w8, .l233_10
.l233_9:
    cbnz x22, .l233_26
    add x9, sp, #1, lsl #12
    mov w8, #47
    mov w22, #1
    add x9, x9, #17
    strb w8, [x9, #4095]
.l233_26:
    add x8, sp, #2, lsl #12
    add x8, x8, #16
    strb wzr, [x8, x22]
    cbnz x19, .l233_27
    add x0, x22, #1
    bl malloc
    mov x19, x0
    cbz x0, .l233_4
.l233_27:
    add x1, sp, #2, lsl #12
    add x2, x22, #1
    mov x0, x19
    add x1, x1, #16
    bl memcpy
    b .l233_4
.l233_24:
    mov x0, xzr
    b .l233_4
.l233_25:
    mov x0, xzr
    neg w8, w8
    b .l233_6
.l233_23:
    mov x0, xzr
    mov w8, #40
    b .l233_6

canonicalize_file_name:
    mov x1, xzr
    b realpath

__realpath_chk:
    cmp x2, #4095
    b.ls .l235_0
    b realpath
.l235_0:
    str x30, [sp, #-16]!
    bl __chk_fail

fchmodat:
    mov w2, w2
    mov w8, #53
    sxtw x0, w0
    svc #0
    cmn x0, #4095
    b.lo .l236_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l236_0:
    ret

chmod:
    mov w2, w1
    mov x1, x0
    mov x0, #-100
    mov w8, #53
    svc #0
    cmn x0, #4095
    b.lo .l237_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l237_0:
    ret

fchmod:
    mov w1, w1
    mov w8, #52
    mov x2, xzr
    sxtw x0, w0
    svc #0
    cmn x0, #4095
    b.lo .l238_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l238_0:
    ret

umask:
    mov w0, w0
    mov w8, #166
    mov x1, xzr
    mov x2, xzr
    svc #0
    ret

truncate:
    asr x2, x1, #31
    mov w8, #45
    svc #0
    cmn x0, #4095
    b.lo .l240_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l240_0:
    ret

ftruncate:
    asr x2, x1, #31
    mov w8, #46
    sxtw x0, w0
    svc #0
    cmn x0, #4095
    b.lo .l241_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l241_0:
    ret

truncate64:
    asr x2, x1, #31
    mov w8, #45
    svc #0
    cmn x0, #4095
    b.lo .l242_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l242_0:
    ret

ftruncate64:
    asr x2, x1, #31
    mov w8, #46
    sxtw x0, w0
    svc #0
    cmn x0, #4095
    b.lo .l243_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l243_0:
    ret

dup:
    mov w8, #23
    mov x1, xzr
    mov x2, xzr
    sxtw x0, w0
    svc #0
    cmn x0, #4095
    b.lo .l244_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l244_0:
    ret

dup3:
    mov w8, #24
    sxtw x0, w0
    sxtw x1, w1
    sxtw x2, w2
    svc #0
    cmn x0, #4095
    b.lo .l245_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l245_0:
    ret

dup2:
    stp x30, x19, [sp, #-16]!
    mov w8, w0
    mov w19, w0
    sxtw x0, w8
    cmp w19, w1
    b.ne .l246_0
    mov w8, #23
    mov x1, xzr
    mov x2, xzr
    svc #0
    cmn x0, #4095
    b.lo .l246_1
    neg w8, w0
    adrp x9, __lasm_errno
    str w8, [x9, :lo12:__lasm_errno]
    b .l246_2
.l246_0:
    sxtw x1, w1
    mov w8, #24
    mov x2, xzr
    svc #0
    mov x19, x0
    cmn x0, #4095
    b.lo .l246_3
    neg w8, w19
    adrp x9, __lasm_errno
    mov x19, #-1
    str w8, [x9, :lo12:__lasm_errno]
    b .l246_3
.l246_1:
    tbnz w0, #31, .l246_2
    bl close
    b .l246_3
.l246_2:
    mov w19, #-1
.l246_3:
    mov w0, w19
    ldp x30, x19, [sp], #16
    ret

__lasm_statx:
    mov x4, x3
    mov w8, #291
    mov w3, #2047
    sxtw x0, w0
    sxtw x2, w2
    mov x5, xzr
    svc #0
    cmn x0, #4095
    b.lo .l247_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l247_0:
    ret

fstatat:
    sub sp, sp, #288
    mov w8, w3
    stp x30, x19, [sp, #272]
    mov x19, x2
    mov x3, sp
    mov w2, w8
    str x29, [sp, #256]
    bl __lasm_statx
    tbnz w0, #31, .l248_0
    ldp x9, x11, [sp, #32]
    mov w8, #1
    ldrh w10, [sp, #28]
    mov w0, wzr
    stp xzr, xzr, [x19, #32]
    stp x8, x9, [x19]
    ldr x8, [sp, #16]
    ldr w9, [sp, #24]
    str w10, [x19, #16]
    ldr w10, [sp, #72]
    stur x8, [x19, #20]
    ldr w8, [sp, #4]
    str w9, [x19, #28]
    ldr x9, [sp, #48]
    stp x11, x8, [x19, #48]
    ldr x8, [sp, #64]
    stp x9, x8, [x19, #64]
    ldr x8, [sp, #112]
    ldr w9, [sp, #120]
    stp x10, x8, [x19, #80]
    ldr x8, [sp, #96]
    stp x9, x8, [x19, #96]
    ldr w8, [sp, #104]
    stp x8, xzr, [x19, #112]
    b .l248_1
.l248_0:
    mov w0, #-1
.l248_1:
    ldp x30, x19, [sp, #272]
    ldr x29, [sp, #256]
    add sp, sp, #288
    ret

fstatat64:
    b fstatat

stat:
    mov x2, x1
    mov x1, x0
    mov w0, #-100
    mov w3, wzr
    b fstatat

lstat:
    mov x2, x1
    mov x1, x0
    mov w0, #-100
    mov w3, #256
    b fstatat

fstat:
    mov x2, x1
    adrp x1, .l252_0
    add x1, x1, :lo12:.l252_0
    mov w3, #4096
    b fstatat
    .section .rodata
.l252_0:
    .zero 1
    .balign 4

__xstat:
    mov w0, #-100
    mov w3, wzr
    b fstatat

__lxstat:
    mov w0, #-100
    mov w3, #256
    b fstatat

__fxstat:
    mov w0, w1
    adrp x1, .l255_0
    add x1, x1, :lo12:.l255_0
    mov w3, #4096
    b fstatat
    .section .rodata
.l255_0:
    .zero 1
    .balign 4

stat64:
    mov x2, x1
    mov x1, x0
    mov w0, #-100
    mov w3, wzr
    b fstatat

lstat64:
    mov x2, x1
    mov x1, x0
    mov w0, #-100
    mov w3, #256
    b fstatat

fstat64:
    mov x2, x1
    adrp x1, .l258_0
    add x1, x1, :lo12:.l258_0
    mov w3, #4096
    b fstatat
    .section .rodata
.l258_0:
    .zero 1
    .balign 4

isatty:
    sub sp, sp, #272
    adrp x1, .l259_0
    add x1, x1, :lo12:.l259_0
    mov x3, sp
    mov w2, #4096
    stp x29, x30, [sp, #256]
    bl __lasm_statx
    tbnz w0, #31, .l259_1
    ldrh w8, [sp, #28]
    and w8, w8, #0xf000
    cmp w8, #2, lsl #12
    b.ne .l259_2
    mov w0, #1
    b .l259_3
.l259_1:
    mov w0, wzr
    b .l259_3
.l259_2:
    mov w0, wzr
    adrp x8, __lasm_errno
    mov w9, #25
    str w9, [x8, :lo12:__lasm_errno]
.l259_3:
    ldp x29, x30, [sp, #256]
    add sp, sp, #272
    ret
    .section .rodata
.l259_0:
    .zero 1
    .balign 4

fdopendir:
    stp x30, x19, [sp, #-16]!
    mov w19, w0
    mov w0, #2072
    bl malloc
    cbz x0, .l260_0
    str w19, [x0]
    str xzr, [x0, #16]
    stur xzr, [x0, #4]
.l260_0:
    ldp x30, x19, [sp], #16
    ret

opendir:
    stp x30, x19, [sp, #-16]!
    mov x1, x0
    mov w0, #-100
    mov w2, #16384
    mov w3, wzr
    bl __lasm_openat
    tbnz w0, #31, .l261_0
    mov w19, w0
    mov w0, #2072
    bl malloc
    cbz x0, .l261_1
    str w19, [x0]
    str xzr, [x0, #16]
    stur xzr, [x0, #4]
    b .l261_2
.l261_1:
    mov w0, w19
    bl close
.l261_0:
    mov x0, xzr
.l261_2:
    ldp x30, x19, [sp], #16
    ret

closedir:
    stp x30, x19, [sp, #-16]!
    ldr w19, [x0]
    bl free
    mov w0, w19
    ldp x30, x19, [sp], #16
    b close

dirfd:
    ldr w0, [x0]
    ret

readdir64:
    ldp w8, w10, [x0, #4]
    mov x9, x0
    cmp w8, w10
    b.lt .l264_0
    ldrsw x0, [x9]
    str wzr, [x9, #4]
    mov w8, #61
    add x1, x9, #24
    mov w2, #2048
    svc #0
    mov x8, x0
    cmn x0, #4095
    b.lo .l264_1
    mov x0, xzr
    neg w8, w8
    adrp x10, __lasm_errno
    mov w11, #-1
    str w8, [x10, :lo12:__lasm_errno]
    str w11, [x9, #8]
    ret
.l264_1:
    cmp w8, #1
    str w8, [x9, #8]
    b.lt .l264_2
    ldr w8, [x9, #4]
.l264_0:
    add x10, x9, w8, sxtw
    ldrh w11, [x10, #40]
    ldr x12, [x10, #32]
    add x0, x10, #24
    add w8, w8, w11
    str x12, [x9, #16]
    str w8, [x9, #4]
    ret
.l264_2:
    mov x0, xzr
    ret

readdir:
    b readdir64

telldir:
    ldr x0, [x0, #16]
    ret

seekdir:
    str x30, [sp, #-32]!
    stp x20, x19, [sp, #16]
    mov x19, x0
    ldr w0, [x0]
    mov w2, wzr
    mov x20, x1
    bl lseek
    str x20, [x19, #16]
    stur xzr, [x19, #4]
    ldp x20, x19, [sp, #16]
    ldr x30, [sp], #32
    ret

rewinddir:
    stp x30, x19, [sp, #-16]!
    mov x19, x0
    ldr w0, [x0]
    mov x1, xzr
    mov w2, wzr
    bl lseek
    str xzr, [x19, #16]
    stur xzr, [x19, #4]
    ldp x30, x19, [sp], #16
    ret

alphasort64:
    ldr x8, [x0]
    ldr x9, [x1]
    add x0, x8, #19
    add x1, x9, #19
    b strcmp

scandir64:
    stp x30, x27, [sp, #-80]!
    stp x26, x25, [sp, #16]
    stp x24, x23, [sp, #32]
    mov x23, x2
    stp x22, x21, [sp, #48]
    mov x21, x3
    stp x20, x19, [sp, #64]
    mov x19, x1
    bl opendir
    cbz x0, .l270_0
    mov x24, x0
    mov x20, xzr
    mov x22, xzr
    mov w26, wzr
    mov w27, #16
.l270_1:
    mov x0, x24
    bl readdir64
    cbz x0, .l270_2
    mov x25, x0
    cbz x23, .l270_3
    mov x0, x25
    blr x23
    cbz w0, .l270_1
.l270_3:
    cmp x20, w26, uxtw
    b.ne .l270_4
    lsl w8, w26, #1
    cmp w26, #0
    mov x0, x22
    csel w26, w27, w8, eq
    sbfiz x1, x26, #3, #32
    bl realloc
    mov x22, x0
.l270_4:
    ldrh w0, [x25, #16]
    bl malloc
    ldrh w2, [x25, #16]
    mov x1, x25
    str x0, [x22, x20, lsl #3]
    add x20, x20, #1
    bl memcpy
    b .l270_1
.l270_2:
    ldr w23, [x24]
    mov x0, x24
    bl free
    mov w0, w23
    bl close
    cbz x21, .l270_5
    and x1, x20, #0xffffffff
    mov x0, x22
    mov w2, #8
    mov x3, x21
    bl qsort
.l270_5:
    str x22, [x19]
    b .l270_6
.l270_0:
    mov w20, #-1
.l270_6:
    mov w0, w20
    ldp x20, x19, [sp, #64]
    ldp x22, x21, [sp, #48]
    ldp x24, x23, [sp, #32]
    ldp x26, x25, [sp, #16]
    ldp x30, x27, [sp], #80
    ret

alphasort:
    ldr x8, [x0]
    ldr x9, [x1]
    add x0, x8, #19
    add x1, x9, #19
    b strcmp

scandir:
    b scandir64

__lasm_unique:
    str x30, [sp, #-32]!
    stp x20, x19, [sp, #16]
    mov w20, w1
    mov x19, x0
    bl strlen
    mov x8, x0
    mov x0, xzr
    tbnz w20, #31, .l273_0
    sub x8, x8, w20, sxtw
    cmp x8, #6
    b.lt .l273_0
    add x8, x19, x8
    mov x9, #-6
    sub x0, x8, #6
.l273_1:
    ldrb w10, [x8, x9]
    cmp w10, #88
    b.ne .l273_2
    add x9, x9, #1
    cbnz x9, .l273_1
    b .l273_0
.l273_2:
    mov x0, xzr
.l273_0:
    ldp x20, x19, [sp, #16]
    ldr x30, [sp], #32
    ret

__lasm_letters:
    adrp x9, __lasm_name_seed
    mov w11, #26125
    mov w12, #62303
    ldr w10, [x9, :lo12:__lasm_name_seed]
    movk w11, #25, lsl #16
    movk w12, #15470, lsl #16
    mov x8, xzr
    madd w11, w10, w11, w12
    mov w10, #26
    str w11, [x9, :lo12:__lasm_name_seed]
    mov w9, #60495
    movk w9, #20164, lsl #16
.l274_0:
    umull x12, w11, w9
    lsr x12, x12, #35
    msub w11, w12, w10, w11
    add w11, w11, #97
    strb w11, [x0, x8]
    add x8, x8, #1
    cmp x8, #6
    mov w11, w12
    b.ne .l274_0
    ret

mkostemps:
    stp x30, x23, [sp, #-48]!
    stp x22, x21, [sp, #16]
    stp x20, x19, [sp, #32]
    mov w19, w2
    mov x20, x0
    bl __lasm_unique
    cbz x0, .l275_0
    mov x21, x0
    mov w22, #194
    adrp x23, __lasm_errno
.l275_1:
    mov x0, x21
    bl __lasm_letters
    orr w2, w19, w22
    mov w0, #-100
    mov x1, x20
    mov w3, #384
    bl __lasm_openat
    tbz w0, #31, .l275_2
    ldr w8, [x23, :lo12:__lasm_errno]
    cmp w8, #17
    b.eq .l275_1
    b .l275_2
.l275_0:
    adrp x8, __lasm_errno
    mov w9, #22
    mov w0, #-1
    str w9, [x8, :lo12:__lasm_errno]
.l275_2:
    ldp x20, x19, [sp, #32]
    ldp x22, x21, [sp, #16]
    ldp x30, x23, [sp], #48
    ret

mkstemps:
    mov w2, wzr
    b mkostemps

mkostemp:
    mov w2, w1
    mov w1, wzr
    b mkostemps

mkstemp:
    mov w1, wzr
    mov w2, wzr
    b mkostemps

mkstemp64:
    mov w1, wzr
    mov w2, wzr
    b mkostemps

mkdtemp:
    stp x30, x21, [sp, #-32]!
    mov w1, wzr
    stp x20, x19, [sp, #16]
    mov x19, x0
    bl __lasm_unique
    cbz x0, .l280_0
    mov x20, x0
    adrp x21, __lasm_errno
.l280_1:
    mov x0, x20
    bl __lasm_letters
    mov x0, #-100
    mov w8, #34
    mov x1, x19
    mov w2, #448
    svc #0
    cmn x0, #4095
    b.lo .l280_2
    neg w8, w0
    str w8, [x21, :lo12:__lasm_errno]
    b .l280_3
.l280_2:
    cbz w0, .l280_4
    ldr w8, [x21, :lo12:__lasm_errno]
.l280_3:
    cmp w8, #17
    b.eq .l280_1
    mov x19, xzr
    b .l280_4
.l280_0:
    adrp x8, __lasm_errno
    mov w9, #22
    mov x19, xzr
    str w9, [x8, :lo12:__lasm_errno]
.l280_4:
    mov x0, x19
    ldp x20, x19, [sp, #16]
    ldp x30, x21, [sp], #32
    ret

tmpnam:
    str x30, [sp, #-32]!
    adrp x8, __lasm_temporary
    add x8, x8, :lo12:__lasm_temporary
    cmp x0, #0
    stp x20, x19, [sp, #16]
    csel x19, x8, x0, eq
    adrp x20, .l281_0
    add x20, x20, :lo12:.l281_0
.l281_1:
    mov x0, x19
    mov x1, x20
    mov w2, #16
    bl memcpy
    add x0, x19, #9
    bl __lasm_letters
    mov x0, #-100
    mov w8, #48
    mov x1, x19
    mov x2, xzr
    svc #0
    cmn x0, #4095
    b.hs .l281_2
    cbz w0, .l281_1
    b .l281_3
.l281_2:
    neg w8, w0
    adrp x9, __lasm_errno
    str w8, [x9, :lo12:__lasm_errno]
.l281_3:
    mov x0, x19
    ldp x20, x19, [sp, #16]
    ldr x30, [sp], #32
    ret
    .section .rodata
.l281_0:
    .asciz "/tmp/fileXXXXXX"
    .balign 4

tmpfile:
    sub sp, sp, #32
    adrp x8, .l282_0
    add x8, x8, :lo12:.l282_0
    mov x0, sp
    ldr q0, [x8]
    mov w1, wzr
    mov w2, wzr
    stp x30, x19, [sp, #16]
    str q0, [sp]
    bl mkostemps
    tbnz w0, #31, .l282_1
    mov w19, w0
    mov x0, sp
    bl unlink
    adrp x1, .l282_2
    add x1, x1, :lo12:.l282_2
    mov w0, w19
    bl fdopen
    b .l282_3
.l282_1:
    mov x0, xzr
.l282_3:
    ldp x30, x19, [sp, #16]
    add sp, sp, #32
    ret
    .section .rodata
.l282_0:
    .asciz "/tmp/fileXXXXXX"
.l282_2:
    .asciz "w+"
    .balign 4

tmpfile64:
    b tmpfile

__lasm_name_seed:
    .word 0
    .balign 4

__lasm_temporary:
    .zero 20
    .balign 4

popen:
    mov w8, wzr
    mov w9, wzr
.l286_0:
    ldrb w10, [x1]
    cmp w10, #113
    b.le .l286_1
    cmp w10, #114
    b.eq .l286_2
    cmp w10, #119
    b.eq .l286_3
    b .l286_4
.l286_1:
    cmp w10, #101
    b.eq .l286_5
    cbz w10, .l286_6
.l286_4:
    mov w8, #1
.l286_3:
    mov w9, #1
    b .l286_5
.l286_2:
    mov w8, #1
.l286_5:
    add x1, x1, #1
    b .l286_0
.l286_6:
    cmp w8, w9
    mov w8, #2
    mov w9, #22
    csel w8, w9, w8, eq
    adrp x9, __lasm_errno
    mov x0, xzr
    str w8, [x9, :lo12:__lasm_errno]
    ret

pclose:
    b fclose

system:
    mov w8, #32512
    cmp x0, #0
    mov w9, #2
    csel w0, wzr, w8, eq
    adrp x8, __lasm_errno
    str w9, [x8, :lo12:__lasm_errno]
    ret

fork:
    adrp x8, __lasm_errno
    mov w9, #38
    mov w0, #-1
    str w9, [x8, :lo12:__lasm_errno]
    ret

vfork:
    adrp x8, __lasm_errno
    mov w9, #38
    mov w0, #-1
    str w9, [x8, :lo12:__lasm_errno]
    ret

wait:
    adrp x8, __lasm_errno
    mov w9, #10
    mov w0, #-1
    str w9, [x8, :lo12:__lasm_errno]
    ret

waitpid:
    adrp x8, __lasm_errno
    mov w9, #10
    mov w0, #-1
    str w9, [x8, :lo12:__lasm_errno]
    ret

execve:
    stp x30, x19, [sp, #-16]!
    mov w1, #1
    mov x19, x0
    bl access
    tbnz w0, #31, .l293_0
    mov x0, x19
    bl opendir
    cbz x0, .l293_1
    bl closedir
    mov w8, #13
    b .l293_2
.l293_1:
    mov w8, #8
.l293_2:
    adrp x9, __lasm_errno
    str w8, [x9, :lo12:__lasm_errno]
.l293_0:
    mov w0, #-1
    ldp x30, x19, [sp], #16
    ret

execv:
    str x30, [sp, #-16]!
    bl execve
    mov w0, #-1
    ldr x30, [sp], #16
    ret

__lasm_search:
    stp x29, x30, [sp, #-96]!
    stp x28, x27, [sp, #16]
    stp x26, x25, [sp, #32]
    stp x24, x23, [sp, #48]
    stp x22, x21, [sp, #64]
    stp x20, x19, [sp, #80]
    sub sp, sp, #1, lsl #12
    sub sp, sp, #16
    mov w19, w1
    mov x20, x0
    bl strlen
    adrp x22, __lasm_errno
    cbz x0, .l295_0
    ldrb w9, [x20]
    mov x21, x0
    cbz w9, .l295_1
    mov w8, wzr
    add x10, x20, #1
.l295_2:
    cmp w9, #47
    ldrb w9, [x10], #1
    cset w11, eq
    orr w8, w8, w11
    cbnz w9, .l295_2
    cbz w8, .l295_1
    mov w23, wzr
    adrp x0, .l295_3
    add x0, x0, :lo12:.l295_3
    b .l295_4
.l295_1:
    adrp x0, .l295_5
    add x0, x0, :lo12:.l295_5
    bl getenv
    mov w23, #1
.l295_4:
    adrp x8, .l295_6
    add x8, x8, :lo12:.l295_6
    cmp x0, #0
    mov w24, wzr
    sub x25, x21, #4095
    csel x26, x8, x0, eq
    mov x27, #-4097
    add x28, sp, #16
    mov w29, #47
.l295_7:
    mov x8, xzr
.l295_8:
    add x26, x26, #1
    ldurb w9, [x26, #-1]
    cbz w9, .l295_9
    cmp w9, #58
    b.eq .l295_9
    cmp x8, #4095
    b.hi .l295_8
    add x10, x8, #1
    strb w9, [x28, x8]
    mov x8, x10
    b .l295_8
.l295_9:
    add x9, x25, x8
    cmp x9, x27
    b.lo .l295_10
    cbz x8, .l295_11
    add x9, x8, #1
    strb w29, [x28, x8]
    b .l295_12
.l295_11:
    mov x9, xzr
.l295_12:
    add x0, x28, x9
    add x2, x21, #1
    mov x1, x20
    bl memcpy
    add x0, sp, #16
    bl execve
    ldr w8, [x22, :lo12:__lasm_errno]
    cmp w8, #8
    b.eq .l295_13
    cbz w23, .l295_14
    cmp w8, #13
    ldurb w8, [x26, #-1]
    cset w9, eq
    orr w24, w24, w9
    cbnz w8, .l295_7
    cmp w24, #0
    mov w8, #13
    mov w9, #2
    b .l295_15
.l295_0:
    mov w8, #2
    b .l295_16
.l295_10:
    mov w8, #36
    b .l295_16
.l295_13:
    cmp w19, #0
    mov w8, #2
    mov w9, #8
.l295_15:
    csel w8, w9, w8, eq
.l295_16:
    str w8, [x22, :lo12:__lasm_errno]
.l295_14:
    mov w0, #-1
    add sp, sp, #1, lsl #12
    add sp, sp, #16
    ldp x20, x19, [sp, #80]
    ldp x22, x21, [sp, #64]
    ldp x24, x23, [sp, #48]
    ldp x26, x25, [sp, #32]
    ldp x28, x27, [sp, #16]
    ldp x29, x30, [sp], #96
    ret
    .section .rodata
.l295_3:
    .zero 1
.l295_5:
    .asciz "PATH"
.l295_6:
    .asciz "/bin:/usr/bin"
    .balign 4

execvpe:
    str x30, [sp, #-16]!
    mov w1, #1
    bl __lasm_search
    mov w0, #-1
    ldr x30, [sp], #16
    ret

execvp:
    str x30, [sp, #-16]!
    mov w1, #1
    bl __lasm_search
    mov w0, #-1
    ldr x30, [sp], #16
    ret

execl:
    sub sp, sp, #192
    stp x7, x30, [sp, #168]
    stp x2, x3, [sp, #128]
    stp x4, x5, [sp, #144]
    str x6, [sp, #160]
    stp q0, q1, [sp]
    stp q2, q3, [sp, #32]
    stp q4, q5, [sp, #64]
    stp q6, q7, [sp, #96]
    bl execve
    ldr x30, [sp, #176]
    mov w0, #-1
    add sp, sp, #192
    ret

execlp:
    sub sp, sp, #192
    mov w1, #1
    stp x7, x30, [sp, #168]
    stp x2, x3, [sp, #128]
    stp x4, x5, [sp, #144]
    str x6, [sp, #160]
    stp q0, q1, [sp]
    stp q2, q3, [sp, #32]
    stp q4, q5, [sp, #64]
    stp q6, q7, [sp, #96]
    bl __lasm_search
    ldr x30, [sp, #176]
    mov w0, #-1
    add sp, sp, #192
    ret

execle:
    sub sp, sp, #192
    stp x7, x30, [sp, #168]
    stp x2, x3, [sp, #128]
    stp x4, x5, [sp, #144]
    str x6, [sp, #160]
    stp q0, q1, [sp]
    stp q2, q3, [sp, #32]
    stp q4, q5, [sp, #64]
    stp q6, q7, [sp, #96]
    bl execve
    ldr x30, [sp, #176]
    mov w0, #-1
    add sp, sp, #192
    ret

posix_spawn:
    str x30, [sp, #-16]!
    mov x0, x1
    bl execve
    adrp x8, __lasm_errno
    ldr w0, [x8, :lo12:__lasm_errno]
    ldr x30, [sp], #16
    ret

posix_spawnp:
    str x30, [sp, #-16]!
    mov x0, x1
    mov w1, wzr
    bl __lasm_search
    adrp x8, __lasm_errno
    ldr w0, [x8, :lo12:__lasm_errno]
    ldr x30, [sp], #16
    ret

__lasm_fives:
    cmp w1, #13
    b.lt .l303_0
    ldr w9, [x0]
    mov w8, #29589
    movk w8, #18626, lsl #16
.l303_1:
    cmp w9, #1
    b.lt .l303_2
    lsl x12, x9, #2
    mov x11, xzr
    mov x10, xzr
.l303_3:
    add x13, x0, x11
    add x11, x11, #4
    ldr w14, [x13, #4]
    cmp x12, x11
    umaddl x14, w14, w8, x10
    lsr x10, x14, #32
    str w14, [x13, #4]
    b.ne .l303_3
    cbz x10, .l303_2
    add x11, x0, x9, lsl #2
    add x9, x9, #1
    str w9, [x0]
    str w10, [x11, #4]
.l303_2:
    sub w10, w1, #13
    cmp w1, #25
    mov w1, w10
    b.gt .l303_1
    b .l303_4
.l303_0:
    mov w10, w1
.l303_4:
    mov w8, #1
    cbz w10, .l303_5
.l303_6:
    add w8, w8, w8, lsl #2
    subs w10, w10, #1
    b.ne .l303_6
.l303_5:
    ldr w9, [x0]
    cmp w9, #1
    b.lt .l303_7
    lsl x12, x9, #2
    mov x11, xzr
    mov x10, xzr
.l303_8:
    add x13, x0, x11
    add x11, x11, #4
    ldr w14, [x13, #4]
    cmp x12, x11
    umaddl x14, w8, w14, x10
    lsr x10, x14, #32
    str w14, [x13, #4]
    b.ne .l303_8
    cbz x10, .l303_7
    add w8, w9, #1
    add x9, x0, x9, lsl #2
    str w8, [x0]
    str w10, [x9, #4]
.l303_7:
    ret

__lasm_raise:
    ldrsw x8, [x0]
    add w9, w1, #31
    cmp w1, #0
    csel w10, w9, w1, lt
    add x8, x0, x8, lsl #2
    str wzr, [x8, #4]
    asr w8, w10, #5
    ldr w9, [x0]
    tbnz w9, #31, .l304_0
    and w10, w10, #0xffffffe0
    add x12, x0, x9, lsl #2
    add x13, x0, w8, sxtw #2
    sub w10, w1, w10
    mov w11, #32
    sub w11, w11, w10
    add x12, x12, #4
    add x13, x13, #4
.l304_1:
    subs x14, x9, #1
    mov w15, wzr
    cset w16, hs
    cbz w10, .l304_2
    cbz w16, .l304_2
    ldur w15, [x12, #-4]
    lsr w15, w15, w11
.l304_2:
    ldr w16, [x12], #-4
    add x17, x14, #1
    cmp x17, #0
    lsl w16, w16, w10
    orr w15, w15, w16
    str w15, [x13, x9, lsl #2]
    mov x9, x14
    b.gt .l304_1
.l304_0:
    cmp w1, #32
    b.lt .l304_3
    add x9, x0, #4
    mov x10, x8
.l304_4:
    subs x10, x10, #1
    str wzr, [x9], #4
    b.ne .l304_4
.l304_3:
    ldr w9, [x0]
    add w8, w9, w8
    add x9, x0, w8, sxtw #2
    ldr w9, [x9, #4]
    cmp w9, #0
    cinc w8, w8, ne
    str w8, [x0]
    ret

__lasm_round:
    str x30, [sp, #-80]!
    ldrsw x8, [x1]
    ldrsw x9, [x0]
    stp x24, x23, [sp, #32]
    stp x26, x25, [sp, #16]
    mov x23, x1
    mov w25, w2
    ldr w10, [x1, x8, lsl #2]
    ldr w11, [x0, x9, lsl #2]
    stp x22, x21, [sp, #48]
    stp x20, x19, [sp, #64]
    mov w21, w5
    mov x19, x4
    clz w10, w10
    mov x20, x3
    mov x22, x0
    sub w8, w10, w8, lsl #5
    clz w10, w11
    sub w8, w8, w10
    adds w24, w8, w9, lsl #5
    b.mi .l305_0
    mov x0, x23
    mov w1, w24
    b .l305_1
.l305_0:
    neg w1, w24
    mov x0, x22
.l305_1:
    bl __lasm_raise
    ldr w9, [x22]
    ldr w8, [x23]
    add w0, w24, w25
    cmp w9, w8
    csel w8, w9, w8, gt
.l305_2:
    add w10, w9, #1
    add x9, x22, w9, sxtw #2
    str w10, [x22]
    str wzr, [x9, #4]
    ldr w9, [x22]
    cmp w9, w8
    b.le .l305_2
    b .l305_3
.l305_4:
    add w10, w9, #1
    add x9, x23, w9, sxtw #2
    str w10, [x23]
    str wzr, [x9, #4]
.l305_3:
    ldr w9, [x23]
    cmp w9, w8
    b.le .l305_4
    add w9, w8, #1
    mov w11, #1
    cmp w9, #1
    sub x13, x9, #1
    mov w10, w9
    csinc w11, w11, w8, ge
    mov x14, x13
    sub w12, w11, #1
    mov w11, w9
.l305_5:
    cmp w11, #2
    b.lt .l305_6
    ubfiz x15, x14, #2, #32
    sub w11, w11, #1
    sub x14, x14, #1
    add x16, x22, x15
    add x15, x23, x15
    ldr w16, [x16, #4]
    ldr w15, [x15, #4]
    cmp w16, w15
    b.eq .l305_5
    b .l305_7
.l305_6:
    mov w11, w12
.l305_7:
    add x14, x22, w11, sxtw #2
    add x15, x23, w11, sxtw #2
    ldr w11, [x14, #4]
    ldr w14, [x15, #4]
    tbnz w8, #31, .l305_8
    mov w16, wzr
    mov x18, xzr
    add x15, x22, #4
    add x17, x23, #4
    mov x1, x9
.l305_9:
    ldr w2, [x15]
    cmp w11, w14
    b.lo .l305_10
    ldr w3, [x17]
    add x18, x18, x3
    sub x2, x2, x18
    lsr x18, x2, #63
.l305_10:
    orr w3, w16, w2, lsl #1
    lsr w16, w2, #31
    subs x1, x1, #1
    add x17, x17, #4
    str w3, [x15], #4
    b.ne .l305_9
.l305_8:
    cmp w11, w14
    b.hs .l305_11
    mov x11, x13
    mov w15, w10
.l305_12:
    cmp w15, #2
    b.lt .l305_13
    ubfiz x14, x11, #2, #32
    sub w15, w15, #1
    sub x11, x11, #1
    add x16, x22, x14
    add x14, x23, x14
    ldr w16, [x16, #4]
    ldr w14, [x14, #4]
    cmp w16, w14
    b.eq .l305_12
    tbz w8, #31, .l305_14
    b .l305_15
.l305_13:
    mov w15, w12
    tbnz w8, #31, .l305_15
.l305_14:
    add x16, x22, w15, sxtw #2
    add x17, x23, w15, sxtw #2
    mov w11, wzr
    mov x14, xzr
    add x18, x23, #4
    mov x1, x9
    ldr w15, [x16, #4]
    ldr w16, [x17, #4]
    add x17, x22, #4
.l305_16:
    ldr w2, [x17]
    cmp w15, w16
    b.lo .l305_17
    ldr w3, [x18]
    add x14, x14, x3
    sub x2, x2, x14
    lsr x14, x2, #63
.l305_17:
    orr w3, w11, w2, lsl #1
    lsr w11, w2, #31
    subs x1, x1, #1
    add x18, x18, #4
    str w3, [x17], #4
    b.ne .l305_16
.l305_15:
    sub w0, w0, #1
.l305_11:
    stp xzr, xzr, [x19]
    mov x11, x20
    ldr w14, [x11, #4]!
    ldr w15, [x20]
    subs w16, w0, w14
    csel w16, w16, wzr, lt
    adds w16, w16, w15
    b.mi .l305_18
    cbz w16, .l305_19
    mov w17, wzr
    add x18, x22, #4
    add x1, x23, #4
    mov w2, #1
.l305_20:
    ldp w3, w15, [x19, #8]
    ldp w5, w4, [x19]
    extr w15, w15, w3, #31
    extr w3, w3, w4, #31
    extr w4, w4, w5, #31
    stp w3, w15, [x19, #8]
    orr w15, w2, w5, lsl #1
    mov x2, x13
    stp w15, w4, [x19]
    mov w15, w10
.l305_21:
    cmp w15, #2
    b.lt .l305_22
    ubfiz x3, x2, #2, #32
    sub w15, w15, #1
    sub x2, x2, #1
    add x4, x22, x3
    add x3, x23, x3
    ldr w4, [x4, #4]
    ldr w3, [x3, #4]
    cmp w4, w3
    b.eq .l305_21
    b .l305_23
.l305_22:
    mov w15, w12
.l305_23:
    add x2, x22, w15, sxtw #2
    add x15, x23, w15, sxtw #2
    ldr w2, [x2, #4]
    ldr w3, [x15, #4]
    cmp w2, w3
    cset w15, hs
    tbnz w8, #31, .l305_24
    mov w4, wzr
    mov x5, xzr
    mov x6, x9
    mov x7, x1
    mov x24, x18
.l305_25:
    ldr w25, [x24]
    cmp w2, w3
    b.lo .l305_26
    ldr w26, [x7]
    add x5, x5, x26
    sub x25, x25, x5
    lsr x5, x25, #63
.l305_26:
    orr w26, w4, w25, lsl #1
    lsr w4, w25, #31
    subs x6, x6, #1
    add x7, x7, #4
    str w26, [x24], #4
    b.ne .l305_25
.l305_24:
    cmp w2, w3
    add w17, w17, #1
    cset w2, hs
    cmp w17, w16
    b.lt .l305_20
    b .l305_27
.l305_18:
    adrp x8, __lasm_errno
    mov w9, #34
    mov w10, #8388608
    str w9, [x8, :lo12:__lasm_errno]
    cmp w21, #0
    str w10, [sp, #12]
    cset w8, gt
    str w10, [sp, #8]
    ldr s0, [sp, #12]
    ldr s1, [sp, #8]
    fmul s0, s0, s1
    str s0, [sp, #12]
    str w8, [x19]
    b .l305_28
.l305_19:
    mov w15, #1
.l305_27:
    cmp w10, #2
    b.lt .l305_29
    ubfiz x16, x13, #2, #32
    sub w10, w10, #1
    sub x13, x13, #1
    add x17, x22, x16
    add x16, x23, x16
    ldr w17, [x17, #4]
    ldr w16, [x16, #4]
    cmp w17, w16
    b.eq .l305_27
    b .l305_30
.l305_29:
    mov w10, w12
.l305_30:
    add x12, x22, w10, sxtw #2
    add x10, x23, w10, sxtw #2
    ldr w12, [x12, #4]
    ldr w13, [x10, #4]
    cmp w12, w13
    cset w10, hs
    tbnz w8, #31, .l305_31
    mov w17, wzr
    mov x1, xzr
    add x16, x22, #4
    add x18, x23, #4
    mov x2, x9
.l305_32:
    ldr w3, [x16]
    cmp w12, w13
    b.lo .l305_33
    ldr w4, [x18]
    add x1, x1, x4
    sub x3, x3, x1
    lsr x1, x3, #63
.l305_33:
    orr w4, w17, w3, lsl #1
    lsr w17, w3, #31
    subs x2, x2, #1
    add x18, x18, #4
    str w4, [x16], #4
    b.ne .l305_32
    tbnz w8, #31, .l305_31
    cmp w12, w13
    add x10, x22, #4
    cset w8, hs
.l305_34:
    ldr w12, [x10], #4
    subs x9, x9, #1
    orr w8, w12, w8
    b.ne .l305_34
    cmp w8, #0
    cset w10, ne
.l305_31:
    orr w8, w15, w10
    tbz w8, #0, .l305_35
    mov w9, #8
    movk w9, #16256, lsl #16
    str w9, [sp, #12]
    str w9, [sp, #8]
    ldr s0, [sp, #12]
    ldr s1, [sp, #8]
    fmul s0, s0, s1
    str s0, [sp, #12]
.l305_35:
    cbz w21, .l305_36
    cmp w21, #0
    csel w9, wzr, w8, le
    tbnz w9, #0, .l305_37
    b .l305_38
.l305_36:
    cbz w15, .l305_38
    tbnz w10, #0, .l305_37
    ldrb w9, [x19]
    tbz w9, #0, .l305_38
.l305_37:
    mov x9, xzr
.l305_39:
    ldr w10, [x19, x9]
    adds w10, w10, #1
    str w10, [x19, x9]
    b.ne .l305_38
    cmp x9, #12
    add x9, x9, #4
    b.ne .l305_39
.l305_38:
    cmp w0, w14
    eor w8, w8, #0x1
    adrp x9, __lasm_errno
    csinc w8, w8, wzr, lt
    tbnz w8, #0, .l305_40
    mov w8, #34
    mov w10, #8388608
    str w8, [x9, :lo12:__lasm_errno]
    str w10, [sp, #12]
    str w10, [sp, #8]
    ldr s0, [sp, #12]
    ldr s1, [sp, #8]
    fmul s0, s0, s1
    str s0, [sp, #12]
.l305_40:
    ldr w8, [x20]
    add w10, w8, #31
    cmp w8, #0
    csel w10, w10, w8, lt
    asr w10, w10, #5
    ldr w10, [x19, w10, sxtw #2]
    lsr w10, w10, w8
    mov x8, x20
    ldr w12, [x8, #8]!
    and w10, w10, #0x1
    add w10, w10, w0
    cmp w10, w12
    b.le .l305_41
    mov w10, #34
    mov w11, #2130706432
    str w10, [x9, :lo12:__lasm_errno]
    str w11, [sp, #12]
    str w11, [sp, #8]
    ldr s0, [sp, #12]
    ldr s1, [sp, #8]
    fmul s0, s0, s1
    str s0, [sp, #12]
    tbnz w21, #31, .l305_42
    mov w0, #2147483647
    b .l305_43
.l305_41:
    cmp w0, w14
    b.lt .l305_28
    b .l305_43
.l305_42:
    mov x9, xzr
    mov w10, #-1
.l305_44:
    ldr w11, [x20]
    add x11, x9, x11
    sub x9, x9, #32
    lsl w12, w10, w11
    cmp w11, #31
    csinv w12, w10, w12, gt
    cmp w11, #0
    csel w11, w12, wzr, gt
    cmn x9, #128
    str w11, [x19], #4
    b.ne .l305_44
    mov x11, x8
.l305_28:
    ldr w0, [x11]
.l305_43:
    ldp x20, x19, [sp, #64]
    ldp x22, x21, [sp, #48]
    ldp x24, x23, [sp, #32]
    ldp x26, x25, [sp, #16]
    ldr x30, [sp], #80
    ret

__lasm_next_is:
    ldrb w9, [x2]
    cbz w9, .l306_0
    mov x11, xzr
    add x10, x2, #1
.l306_1:
    add x8, x0, x11
    cmp x8, x1
    b.hs .l306_2
    ldrb w8, [x8]
    b .l306_3
.l306_2:
    mov w8, wzr
.l306_3:
    cmp w8, w9
    b.ne .l306_0
    ldrb w9, [x10, x11]
    add x8, x11, #1
    mov x11, x8
    cbnz w9, .l306_1
    b .l306_4
.l306_0:
    mov w8, wzr
.l306_4:
    mov w0, w8
    ret

__lasm_read:
    stp x29, x30, [sp, #-96]!
    stp x28, x27, [sp, #16]
    stp x26, x25, [sp, #32]
    stp x24, x23, [sp, #48]
    stp x22, x21, [sp, #64]
    stp x20, x19, [sp, #80]
    sub sp, sp, #2, lsl #12
    sub sp, sp, #2304
    adrp x8, __lasm_rules+8
    mov x20, x3
    mov x28, x1
    ldr x8, [x8, :lo12:__lasm_rules+8]
    mov x21, x0
    cbz x8, .l307_0
    ldr w9, [x8, #8]
    add x3, x8, x9
    b .l307_1
.l307_0:
    adrp x3, .l307_2
    add x3, x3, :lo12:.l307_2
.l307_1:
    cmp x21, x28
    str wzr, [x20]
    str x21, [x20, #32]
    b.hs .l307_3
    ldrb w8, [x21]
    cmp w8, #45
    cset w17, eq
    str w17, [x20, #4]
    ldrb w8, [x21]
    cmp w8, #43
    b.eq .l307_4
    cmp w8, #45
    b.ne .l307_5
.l307_4:
    add x21, x21, #1
    b .l307_5
.l307_3:
    mov w17, wzr
    str wzr, [x20, #4]
.l307_5:
    subs x8, x21, x28
    mov x11, xzr
    mov w13, #105
    csel x10, x21, x28, hi
    adrp x12, .l307_6
    add x12, x12, :lo12:.l307_6
    sub w9, w10, w21
    sub x10, x10, x21
.l307_7:
    cmp x10, x11
    b.eq .l307_8
    ldrb w14, [x21, x11]
    sub w15, w14, #65
    add w16, w14, #32
    cmp w15, #26
    csel w14, w16, w14, lo
    cmp w14, w13
    b.ne .l307_9
    add x13, x12, x11
    add x11, x11, #1
    ldrb w13, [x13, #1]
    cmp x11, #8
    b.ne .l307_7
    mov w8, #2
    str w8, [x20]
    b .l307_10
.l307_8:
    mov w11, w9
.l307_9:
    cmp w11, #2
    b.ls .l307_11
    mov w8, #2
    cmp w11, #8
    str w8, [x20]
    b.ne .l307_12
.l307_10:
    mov w8, #8
    b .l307_13
.l307_11:
    mov x11, xzr
    mov w13, #110
    adrp x12, .l307_14
    add x12, x12, :lo12:.l307_14
.l307_15:
    cmp x10, x11
    b.eq .l307_16
    ldrb w14, [x21, x11]
    sub w15, w14, #65
    add w16, w14, #32
    cmp w15, #26
    csel w14, w16, w14, lo
    cmp w14, w13
    b.ne .l307_17
    add x13, x12, x11
    add x11, x11, #1
    ldrb w13, [x13, #1]
    cmp x11, #3
    b.ne .l307_15
    b .l307_18
.l307_12:
    mov w8, #3
.l307_13:
    add x8, x21, x8
.l307_19:
    str x8, [x20, #32]
.l307_20:
    add sp, sp, #2, lsl #12
    add sp, sp, #2304
    ldp x20, x19, [sp, #80]
    ldp x22, x21, [sp, #64]
    ldp x24, x23, [sp, #48]
    ldp x26, x25, [sp, #32]
    ldp x28, x27, [sp, #16]
    ldp x29, x30, [sp], #96
    ret
.l307_17:
    mov w9, w11
.l307_16:
    cmp w9, #3
    b.ne .l307_21
.l307_18:
    add x9, x21, #3
    mov w10, #3
    stur xzr, [x20, #12]
    cmp x9, x28
    str w10, [x20]
    str x9, [x20, #32]
    b.hs .l307_20
    ldrb w9, [x9]
    cmp w9, #40
    b.ne .l307_20
    add x9, x21, #4
    cmp x9, x28
    b.hs .l307_20
    add x10, x8, #4
    mov w11, #1
    mov w8, #3
.l307_22:
    add x12, x21, x8
    ldrb w13, [x12, #1]
    cmp w13, #95
    b.eq .l307_23
    sub w14, w13, #48
    cmp w14, #10
    b.lo .l307_23
    sub w14, w13, #65
    add w15, w13, #32
    cmp w14, #26
    csel w14, w15, w13, lo
    sub w14, w14, #97
    cmp w14, #25
    b.hi .l307_24
.l307_23:
    add x11, x12, #2
    add x8, x8, #1
    cmp x11, x28
    add x12, x10, x8
    cset w11, lo
    cmp x12, #3
    b.ne .l307_22
    b .l307_20
.l307_21:
    cmp x21, x28
    str x3, [sp, #64]
    stp x2, x20, [sp, #24]
    str w17, [sp, #20]
    b.hs .l307_25
    ldrb w8, [x21]
    cmp w8, #48
    b.ne .l307_25
    add x8, x21, #1
    cmp x8, x28
    b.hs .l307_26
    ldrb w8, [x8]
    b .l307_27
.l307_26:
    mov w8, wzr
.l307_27:
    sub w9, w8, #65
    add w10, w8, #32
    cmp w9, #26
    csel w8, w10, w8, lo
    cmp w8, #120
    b.ne .l307_25
    add x24, x21, #2
    cmp x24, x28
    b.hs .l307_28
    ldrb w8, [x24]
    b .l307_29
.l307_25:
    mov w17, wzr
.l307_30:
    cmp w17, #0
    mov w8, #16
    mov w9, #10
    mov w11, #51712
    mov w10, #268435456
    csel w8, w9, w8, eq
    movk w11, #15258, lsl #16
    str w8, [sp, #60]
    ldrb w27, [x3]
    csel w8, w11, w10, eq
    mov w18, wzr
    mov w14, wzr
    str x8, [sp, #48]
    add x8, sp, #1, lsl #12
    mov w29, wzr
    add x8, x8, #1188
    mov w1, wzr
    mov w16, wzr
    mov w12, wzr
    add x8, x8, #4
    mov w25, #1
    str wzr, [sp, #5284]
    str x8, [sp, #40]
    str w17, [sp, #76]
.l307_31:
    cmp x21, x28
    b.hs .l307_32
    ldrb w26, [x21]
    b .l307_33
.l307_32:
    mov w26, wzr
.l307_33:
    cmp w26, w27
    b.ne .l307_34
    cbnz w16, .l307_34
    ldrb w8, [x3, #1]
    cbz w8, .l307_35
    mov x0, x21
    mov w23, w1
    mov x1, x28
    mov x2, x3
    mov w24, w18
    mov w22, w14
    mov w20, w12
    mov x19, x21
    mov w21, w16
    bl __lasm_next_is
    ldr x3, [sp, #64]
    ldr w17, [sp, #76]
    mov w16, w21
    mov x21, x19
    mov w1, w23
    mov w12, w20
    mov w14, w22
    mov w18, w24
    cbnz w0, .l307_36
.l307_34:
    sub w9, w26, #48
    cmp w9, #10
    b.lo .l307_37
    cbz w17, .l307_38
    sub w8, w26, #65
    add w9, w26, #32
    cmp w8, #26
    csel w8, w9, w26, lo
    sub w9, w8, #97
    cmp w9, #5
    b.hi .l307_38
    sub w9, w8, #87
.l307_37:
    orr w8, w9, w1
    mov w10, #11571
    cmp w8, #0
    csinc w8, wzr, w1, eq
    cmp w8, w10
    b.lt .l307_39
    cmp w16, #0
    add w1, w1, #1
    orr w14, w9, w14
    cinc w18, w18, eq
.l307_40:
    mov w12, #1
    b .l307_41
.l307_39:
    ldr w10, [sp, #60]
    ldr x0, [sp, #48]
    sub w18, w18, w16
    mul w25, w25, w10
    madd w29, w29, w10, w9
    cmp w25, w0
    b.ne .l307_42
    ldr w9, [sp, #5284]
    ldr x11, [sp, #40]
    cmp w9, #1
    mov x10, x9
    b.lt .l307_43
.l307_44:
    ldr w12, [x11]
    subs x10, x10, #1
    umaddl x12, w12, w0, x29
    lsr x29, x12, #32
    str w12, [x11], #4
    b.ne .l307_44
.l307_43:
    cbz x29, .l307_45
    add x11, sp, #1, lsl #12
    add w10, w9, #1
    mov w25, #1
    add x11, x11, #1188
    mov w1, w8
    mov w12, #1
    add x9, x11, w9, sxtw #2
    str w10, [sp, #5284]
    str w29, [x9, #4]
    mov w29, wzr
    b .l307_41
.l307_35:
    mov w0, #1
.l307_36:
    sub w8, w0, #1
    mov w16, #1
    add x21, x21, w8, sxtw
    b .l307_41
.l307_42:
    mov w12, #1
    mov w1, w8
.l307_41:
    add x21, x21, #1
    b .l307_31
.l307_45:
    mov w25, #1
    mov w1, w8
    b .l307_40
.l307_38:
    ldp x24, x20, [sp, #24]
    cbz w12, .l307_20
    cmp w25, #1
    b.eq .l307_46
    ldr w8, [sp, #5284]
    mov w9, w29
    cmp w8, #1
    b.lt .l307_47
    add x11, sp, #1, lsl #12
    mov w10, w25
    mov x12, x8
    add x11, x11, #1188
    add x11, x11, #4
.l307_48:
    ldr w13, [x11]
    subs x12, x12, #1
    umaddl x13, w13, w10, x9
    lsr x9, x13, #32
    str w13, [x11], #4
    b.ne .l307_48
.l307_47:
    cbz x9, .l307_46
    add x10, sp, #1, lsl #12
    add w11, w8, #1
    add x10, x10, #1188
    str w11, [sp, #5284]
    add x8, x10, w8, sxtw #2
    str w9, [x8, #4]
.l307_46:
    cbz w14, .l307_49
    ldr w8, [sp, #5284]
    cmp w17, #0
    mov w9, #16
    mov w10, #10
    csel x10, x10, x9, eq
    cmp w8, #1
    b.lt .l307_50
    add x9, sp, #1, lsl #12
    mov x12, x8
    add x9, x9, #1188
    add x11, x9, #4
    mov w9, #1
.l307_51:
    ldr w13, [x11]
    subs x12, x12, #1
    umaddl x13, w10, w13, x9
    lsr x9, x13, #32
    str w13, [x11], #4
    b.ne .l307_51
    cbnz x9, .l307_52
    b .l307_53
.l307_50:
    mov w9, #1
.l307_52:
    add x10, sp, #1, lsl #12
    add w11, w8, #1
    add x10, x10, #1188
    str w11, [sp, #5284]
    add x8, x10, w8, sxtw #2
    str w9, [x8, #4]
.l307_53:
    sub w18, w18, #1
.l307_49:
    cmp x21, x28
    str x21, [x20, #32]
    b.hs .l307_54
    ldrb w8, [x21]
    b .l307_55
.l307_54:
    mov w8, wzr
.l307_55:
    sub w9, w8, #65
    add w10, w8, #32
    cmp w9, #26
    mov w9, #112
    csel w8, w10, w8, lo
    cmp w17, #0
    mov w10, #101
    csel w9, w10, w9, eq
    cmp w8, w9
    b.ne .l307_56
    add x9, x21, #1
    cmp x9, x28
    b.hs .l307_57
    ldrb w8, [x9]
    cmp w8, #45
    b.eq .l307_58
    cmp w8, #43
    b.ne .l307_57
.l307_58:
    cmp w8, #45
    add x9, x21, #2
    cset w8, eq
    b .l307_59
.l307_56:
    mov w8, wzr
    b .l307_60
.l307_57:
    mov w8, wzr
.l307_59:
    cmp x9, x28
    b.hs .l307_61
    ldrb w12, [x9]
    sub w11, w12, #58
    cmn w11, #10
    b.hs .l307_62
    mov w10, wzr
    b .l307_63
.l307_61:
    mov w10, wzr
    b .l307_64
.l307_62:
    mvn x13, x9
    mov w15, #57600
    mov w10, wzr
    add x13, x13, x28
    mov w14, #10
    movk w15, #1525, lsl #16
.l307_65:
    madd w12, w10, w14, w12
    cmp w10, w15
    sub w12, w12, #48
    csel w10, w12, w10, lt
    cbz x13, .l307_66
    ldrb w12, [x9, #1]!
    sub x13, x13, #1
    sub w16, w12, #48
    cmp w16, #9
    b.ls .l307_65
.l307_63:
    cmn w11, #10
    mov x28, x9
    b.lo .l307_64
.l307_66:
    str x28, [x20, #32]
.l307_64:
    cmp w8, #0
    cneg w8, w10, ne
.l307_60:
    mov w9, #1
    ldr w10, [sp, #5284]
    mov x21, x20
    str w9, [x20]
    ldr w9, [x24, #4]
    str xzr, [x21, #12]!
    stur xzr, [x20, #20]
    str w9, [x20, #8]
    cbz w10, .l307_20
    lsl w9, w18, #2
    cmp w17, #0
    csel w9, w18, w9, eq
    adds w23, w8, w9
    mov x9, #4294967297
    add w8, w23, #3
    str x9, [sp, #80]
    csel w8, w8, w23, lt
    cmp w17, #0
    asr w8, w8, #2
    csel w8, w23, w8, eq
    add w19, w8, w1
    bl __lasm_rounding
    mov w22, w0
    cbz w0, .l307_67
    cmp w22, #3
    b.ne .l307_68
    mov w22, #-1
    b .l307_67
.l307_68:
    cmp w22, #1
    ldr w9, [sp, #20]
    cset w8, eq
    eor w8, w9, w8
    cmp w8, #0
    mov w8, #-1
    cneg w22, w8, eq
.l307_67:
    ldrsw x8, [x24, #8]
    mov w9, #21846
    ldr w10, [sp, #76]
    movk w9, #21845, lsl #16
    smull x8, w8, w9
    lsr x9, x8, #63
    lsr x8, x8, #32
    add w8, w8, w9
    cmp w19, w8
    b.le .l307_69
    adrp x8, __lasm_errno
    mov w9, #34
    mov w10, #2130706432
    str w9, [x8, :lo12:__lasm_errno]
    str w10, [sp, #10492]
    str w10, [sp, #10488]
    ldr s0, [sp, #10492]
    ldr s1, [sp, #10488]
    fmul s0, s0, s1
    str s0, [sp, #10492]
    tbnz w22, #31, .l307_70
    mov w0, #2147483647
    b .l307_71
.l307_69:
    ldrsw x8, [x24, #4]
    mov w9, #21846
    movk w9, #21845, lsl #16
    smull x8, w8, w9
    lsr x9, x8, #63
    lsr x8, x8, #32
    add w8, w8, w9
    sub w8, w8, #20
    cmp w19, w8
    b.ge .l307_72
    adrp x8, __lasm_errno
    mov w9, #34
    mov w10, #8388608
    str w9, [x8, :lo12:__lasm_errno]
    cmp w22, #0
    str w10, [sp, #10492]
    cset w8, gt
    str w10, [sp, #10488]
    ldr s0, [sp, #10492]
    ldr s1, [sp, #10488]
    fmul s0, s0, s1
    str s0, [sp, #10492]
    str w8, [x21]
    ldr w0, [x24, #4]
    b .l307_71
.l307_72:
    cbnz w10, .l307_73
    cbz w23, .l307_73
    add x9, sp, #1, lsl #12
    cmp w23, #0
    add x8, sp, #80
    add x9, x9, #1188
    cneg w1, w23, mi
    csel x0, x9, x8, gt
    bl __lasm_fives
.l307_73:
    add x0, sp, #1, lsl #12
    add x1, sp, #80
    mov w2, w23
    add x0, x0, #1188
    mov x3, x24
    mov x4, x21
    mov w5, w22
    bl __lasm_round
    b .l307_71
.l307_70:
    mov x8, xzr
    mov w9, #-1
.l307_74:
    ldr w10, [x24]
    add x10, x8, x10
    sub x8, x8, #32
    lsl w11, w9, w10
    cmp w10, #31
    csinv w11, w9, w11, gt
    cmp w10, #0
    csel w10, w11, wzr, gt
    cmn x8, #128
    str w10, [x21], #4
    b.ne .l307_74
    ldr w0, [x24, #8]
.l307_71:
    str w0, [x20, #8]
    b .l307_20
.l307_28:
    mov w8, wzr
.l307_29:
    ldrb w19, [x3]
    cmp w8, w19
    b.ne .l307_75
    mov x0, x24
    mov x1, x28
    mov x2, x3
    bl __lasm_next_is
    ldr x3, [sp, #64]
    b .l307_76
.l307_75:
    mov w0, wzr
.l307_76:
    add x8, x24, w0, sxtw
    cmp x8, x28
    b.hs .l307_77
    cmp x24, x28
    b.hs .l307_78
    ldrb w8, [x24]
    b .l307_79
.l307_77:
    mov w9, wzr
    b .l307_80
.l307_24:
    cmp w13, #41
    cset w10, ne
    orn w10, w10, w11
    tbnz w10, #0, .l307_20
    cmp x8, #4
    b.lo .l307_81
    ldrb w10, [x9]
    cmp w10, #48
    b.ne .l307_81
    cmp x8, #4
    b.ne .l307_82
    mov w10, wzr
    b .l307_83
.l307_78:
    mov w8, wzr
.l307_79:
    cmp w8, w19
    b.ne .l307_84
    mov x0, x24
    mov x1, x28
    mov x2, x3
    bl __lasm_next_is
    ldr x3, [sp, #64]
    b .l307_85
.l307_84:
    mov w0, wzr
.l307_85:
    ldrb w9, [x24, w0, sxtw]
    sub w8, w9, #48
    cmp w8, #10
    b.lo .l307_86
.l307_80:
    sub w8, w9, #65
    add w10, w9, #32
    cmp w8, #26
    csel w8, w10, w9, lo
    sub w9, w8, #97
    sub w8, w8, #87
    cmp w9, #6
    csinv w8, w8, wzr, lo
.l307_86:
    mov w9, #2
    mvn w10, w8
    bic w8, w9, w8, lsr #30
    lsr w17, w10, #31
    add x21, x21, x8
    b .l307_30
.l307_81:
    mov w10, #10
.l307_87:
    add x11, x21, x8
    add x12, x11, #1
    cmp x9, x12
    b.hs .l307_88
    mov w13, wzr
    mov x11, xzr
    mov w14, w10
.l307_89:
    ldrb w16, [x9]
    sub w15, w16, #48
    cmp w15, #10
    b.lo .l307_90
    sub w15, w16, #65
    add w17, w16, #32
    cmp w15, #26
    csel w15, w17, w16, lo
    sub w16, w15, #97
    cmp w16, #5
    b.hi .l307_91
    sub w15, w15, #87
.l307_90:
    cmp w15, w10
    b.hs .l307_91
    mov w16, w15
    mul x17, x11, x14
    add x9, x9, #1
    mvn x16, x16
    udiv x16, x16, x14
    cmp x11, x16
    add x11, x17, w15, uxtw
    cset w16, hi
    cmp x9, x12
    orr w13, w13, w16
    b.lo .l307_89
    cbz w13, .l307_92
    adrp x9, __lasm_errno
    mov w10, #34
    mov x11, #-1
    str w10, [x9, :lo12:__lasm_errno]
    b .l307_92
.l307_88:
    mov x11, xzr
.l307_92:
    stur x11, [x20, #12]
.l307_91:
    add x8, x21, x8
    add x8, x8, #2
    b .l307_19
.l307_82:
    ldrb w10, [x21, #5]
.l307_83:
    sub w11, w10, #65
    add w12, w10, #32
    cmp w11, #26
    mov w11, #1
    csel w10, w12, w10, lo
    mov w12, #16
    cmp w10, #120
    cinc x11, x11, eq
    cmp w10, #120
    mov w10, #8
    csel w10, w12, w10, eq
    add x9, x9, x11
    b.ne .l307_87
    sub x11, x8, x11
    cmp x11, #3
    b.eq .l307_91
    b .l307_87
    .section .rodata
.l307_2:
    .asciz "."
.l307_6:
    .asciz "infinity"
.l307_14:
    .asciz "nan"
    .balign 4

strtof:
    sub sp, sp, #80
    stp x30, x21, [sp, #48]
    sub x21, x0, #1
    stp x20, x19, [sp, #64]
    mov x19, x1
    mov x20, x0
.l308_0:
    ldrb w0, [x21, #1]!
    bl isspace
    cbnz w0, .l308_0
    adrp x2, __lasm_formats
    add x2, x2, :lo12:__lasm_formats
    add x3, sp, #8
    mov x0, x21
    mov x1, #-1
    bl __lasm_read
    ldr w8, [sp, #8]
    cbz x19, .l308_1
    ldr x9, [sp, #40]
    cmp w8, #0
    csel x9, x20, x9, eq
    str x9, [x19]
.l308_1:
    cmp w8, #1
    b.gt .l308_2
    cbz w8, .l308_3
    cmp w8, #1
    b.ne .l308_4
    ldr w8, [sp, #16]
    mov w9, #2147483647
    cmp w8, w9
    b.eq .l308_5
    ldr w9, [sp, #20]
    add w8, w9, w8, lsl #23
    mov w9, #1056964608
    add w8, w8, w9
    b .l308_6
.l308_2:
    cmp w8, #2
    b.eq .l308_5
    cmp w8, #3
    b.ne .l308_4
    ldr w9, [sp, #20]
    mov w8, #2143289344
    bfxil w8, w9, #0, #22
    b .l308_6
.l308_5:
    mov w8, #2139095040
    b .l308_6
.l308_4:
    mov w8, wzr
.l308_6:
    ldr w9, [sp, #12]
    orr w8, w8, w9, lsl #31
    fmov s0, w8
.l308_7:
    ldp x20, x19, [sp, #64]
    ldp x30, x21, [sp, #48]
    add sp, sp, #80
    ret
.l308_3:
    movi d0, #0000000000000000
    b .l308_7

strtod:
    sub sp, sp, #80
    stp x30, x21, [sp, #48]
    sub x21, x0, #1
    stp x20, x19, [sp, #64]
    mov x19, x1
    mov x20, x0
.l309_0:
    ldrb w0, [x21, #1]!
    bl isspace
    cbnz w0, .l309_0
    adrp x2, __lasm_formats+12
    add x2, x2, :lo12:__lasm_formats+12
    add x3, sp, #8
    mov x0, x21
    mov x1, #-1
    bl __lasm_read
    ldr w8, [sp, #8]
    cbz x19, .l309_1
    ldr x9, [sp, #40]
    cmp w8, #0
    csel x9, x20, x9, eq
    str x9, [x19]
.l309_1:
    cmp w8, #1
    b.gt .l309_2
    cbz w8, .l309_3
    cmp w8, #1
    b.ne .l309_4
    ldr w8, [sp, #16]
    mov w9, #2147483647
    cmp w8, w9
    b.eq .l309_5
    ldur x9, [sp, #20]
    add w8, w8, #1022
    add x8, x9, x8, lsl #52
    b .l309_6
.l309_2:
    cmp w8, #2
    b.eq .l309_5
    cmp w8, #3
    b.ne .l309_4
    ldp w9, w8, [sp, #20]
    bfi x9, x8, #32, #19
    orr x8, x9, #0x7ff8000000000000
    b .l309_6
.l309_5:
    mov x8, #9218868437227405312
    b .l309_6
.l309_4:
    mov x8, xzr
.l309_6:
    ldr w9, [sp, #12]
    orr x8, x8, x9, lsl #63
    fmov d0, x8
.l309_7:
    ldp x20, x19, [sp, #64]
    ldp x30, x21, [sp, #48]
    add sp, sp, #80
    ret
.l309_3:
    movi d0, #0000000000000000
    b .l309_7

strtold:
    sub sp, sp, #96
    stp x30, x21, [sp, #64]
    sub x21, x0, #1
    stp x20, x19, [sp, #80]
    mov x19, x1
    mov x20, x0
.l310_0:
    ldrb w0, [x21, #1]!
    bl isspace
    cbnz w0, .l310_0
    adrp x2, __lasm_formats+24
    add x2, x2, :lo12:__lasm_formats+24
    add x3, sp, #8
    mov x0, x21
    mov x1, #-1
    bl __lasm_read
    ldr w8, [sp, #8]
    cbz x19, .l310_1
    ldr x9, [sp, #40]
    cmp w8, #0
    csel x9, x20, x9, eq
    str x9, [x19]
.l310_1:
    cbz w8, .l310_2
    cmp w8, #3
    stp xzr, xzr, [sp, #48]
    b.eq .l310_3
    cmp w8, #1
    b.ne .l310_4
    ldr w8, [sp, #16]
    mov w9, #1073610752
    add w10, w9, w8, lsl #16
    mov w9, #2147483647
    cmp w8, w9
    mov w9, #2147418112
    csel w8, w9, w10, eq
    b.eq .l310_5
    add x10, sp, #8
    mov x9, xzr
    add x11, sp, #48
    add x10, x10, #12
.l310_6:
    ldr w12, [x10, x9]
    str w12, [x11, x9]
    add x9, x9, #4
    cmp x9, #12
    b.ne .l310_6
    ldr w9, [sp, #32]
    add w9, w9, w8
    b .l310_5
.l310_2:
    adrp x8, .l310_7
    ldr q0, [x8, :lo12:.l310_7]
    b .l310_8
.l310_3:
    ldp w8, w9, [sp, #20]
    stp w8, w9, [sp, #48]
    mov w9, #2147450880
    b .l310_5
.l310_4:
    mov w9, #2147418112
.l310_5:
    ldr w8, [sp, #12]
    orr w8, w9, w8, lsl #31
    str w8, [sp, #60]
    ldr q0, [sp, #48]
.l310_8:
    ldp x20, x19, [sp, #80]
    ldp x30, x21, [sp, #64]
    add sp, sp, #96
    ret
    .section .rodata
    .balign 16
.l310_7:
    .xword 0x0000000000000000, 0x0000000000000000
    .balign 4

nanf:
    mov x10, xzr
.l311_0:
    ldrb w8, [x0, x10]
    add x10, x10, #1
    cbnz w8, .l311_0
    cmp x10, #1
    b.eq .l311_1
    ldrb w8, [x0]
    cmp w8, #48
    b.ne .l311_1
    cmp x10, #2
    b.ne .l311_2
    mov w8, wzr
    b .l311_3
.l311_1:
    mov w8, #10
    mov x9, x0
.l311_4:
    add x10, x0, x10
    sub x11, x10, #1
    cmp x9, x11
    b.hs .l311_5
    mov w12, wzr
    mov x10, xzr
    mov w13, w8
.l311_6:
    ldrb w15, [x9]
    sub w14, w15, #48
    cmp w14, #10
    b.lo .l311_7
    sub w14, w15, #65
    add w16, w15, #32
    cmp w14, #26
    csel w14, w16, w15, lo
    sub w15, w14, #97
    cmp w15, #5
    b.hi .l311_8
    sub w14, w14, #87
.l311_7:
    cmp w14, w8
    b.hs .l311_8
    mov w15, w14
    mul x16, x10, x13
    add x9, x9, #1
    mvn x15, x15
    udiv x15, x15, x13
    cmp x10, x15
    add x10, x16, w14, uxtw
    cset w15, hi
    cmp x9, x11
    orr w12, w12, w15
    b.lo .l311_6
    cbz w12, .l311_9
    adrp x8, __lasm_errno
    mov w9, #34
    mov x10, #-1
    str w9, [x8, :lo12:__lasm_errno]
    b .l311_9
.l311_5:
    mov x10, xzr
.l311_9:
    mov w8, #2143289344
    bfxil w8, w10, #0, #22
    b .l311_10
.l311_2:
    ldrb w8, [x0, #1]
.l311_3:
    sub w9, w8, #65
    add w11, w8, #32
    mov w12, #16
    cmp w9, #26
    mov w9, #8
    csel w8, w11, w8, lo
    cmp w8, #120
    mov w8, #1
    cinc x11, x8, eq
    csel w8, w12, w9, eq
    add x9, x0, x11
    b.ne .l311_4
    add x11, x11, #1
    cmp x11, x10
    b.ne .l311_4
.l311_8:
    mov w8, #2143289344
.l311_10:
    fmov s0, w8
    ret

nan:
    mov x10, xzr
.l312_0:
    ldrb w8, [x0, x10]
    add x10, x10, #1
    cbnz w8, .l312_0
    cmp x10, #1
    b.eq .l312_1
    ldrb w8, [x0]
    cmp w8, #48
    b.ne .l312_1
    cmp x10, #2
    b.ne .l312_2
    mov w8, wzr
    b .l312_3
.l312_1:
    mov w8, #10
    mov x9, x0
.l312_4:
    add x10, x0, x10
    sub x11, x10, #1
    cmp x9, x11
    b.hs .l312_5
    mov w12, wzr
    mov x10, xzr
    mov w13, w8
.l312_6:
    ldrb w15, [x9]
    sub w14, w15, #48
    cmp w14, #10
    b.lo .l312_7
    sub w14, w15, #65
    add w16, w15, #32
    cmp w14, #26
    csel w14, w16, w15, lo
    sub w15, w14, #97
    cmp w15, #5
    b.hi .l312_8
    sub w14, w14, #87
.l312_7:
    cmp w14, w8
    b.hs .l312_8
    mov w15, w14
    mul x16, x10, x13
    add x9, x9, #1
    mvn x15, x15
    udiv x15, x15, x13
    cmp x10, x15
    add x10, x16, w14, uxtw
    cset w15, hi
    cmp x9, x11
    orr w12, w12, w15
    b.lo .l312_6
    cbz w12, .l312_9
    adrp x8, __lasm_errno
    mov w9, #34
    mov x10, #-1
    str w9, [x8, :lo12:__lasm_errno]
    b .l312_9
.l312_5:
    mov x10, xzr
.l312_9:
    mov x9, #9221120237041090560
    and x8, x10, #0x7ffff00000000
    bfxil x9, x10, #0, #32
    b .l312_10
.l312_2:
    ldrb w8, [x0, #1]
.l312_3:
    sub w9, w8, #65
    add w11, w8, #32
    mov w12, #16
    cmp w9, #26
    mov w9, #8
    csel w8, w11, w8, lo
    cmp w8, #120
    mov w8, #1
    cinc x11, x8, eq
    csel w8, w12, w9, eq
    add x9, x0, x11
    b.ne .l312_4
    add x11, x11, #1
    cmp x11, x10
    b.ne .l312_4
.l312_8:
    mov x8, xzr
    mov x9, #9221120237041090560
.l312_10:
    orr x8, x9, x8
    fmov d0, x8
    ret

nanl:
    sub sp, sp, #16
    mov x10, xzr
.l313_0:
    ldrb w8, [x0, x10]
    add x10, x10, #1
    cbnz w8, .l313_0
    cmp x10, #1
    b.eq .l313_1
    ldrb w8, [x0]
    cmp w8, #48
    b.ne .l313_1
    cmp x10, #2
    b.ne .l313_2
    mov w8, wzr
    b .l313_3
.l313_1:
    mov w8, #10
    mov x9, x0
.l313_4:
    add x10, x0, x10
    sub x11, x10, #1
    cmp x9, x11
    b.hs .l313_5
    mov w12, wzr
    mov x10, xzr
    mov w13, w8
.l313_6:
    ldrb w15, [x9]
    sub w14, w15, #48
    cmp w14, #10
    b.lo .l313_7
    sub w14, w15, #65
    add w16, w15, #32
    cmp w14, #26
    csel w14, w16, w15, lo
    sub w15, w14, #97
    cmp w15, #5
    b.hi .l313_8
    sub w14, w14, #87
.l313_7:
    cmp w14, w8
    b.hs .l313_8
    mov w15, w14
    mul x16, x10, x13
    add x9, x9, #1
    mvn x15, x15
    udiv x15, x15, x13
    cmp x10, x15
    add x10, x16, w14, uxtw
    cset w15, hi
    cmp x9, x11
    orr w12, w12, w15
    b.lo .l313_6
    cbz w12, .l313_9
    adrp x8, __lasm_errno
    mov w9, #34
    mov x10, #-1
    str w9, [x8, :lo12:__lasm_errno]
    b .l313_9
.l313_5:
    mov x10, xzr
.l313_9:
    lsr x8, x10, #32
    b .l313_10
.l313_2:
    ldrb w8, [x0, #1]
.l313_3:
    sub w9, w8, #65
    add w11, w8, #32
    mov w12, #16
    cmp w9, #26
    mov w9, #8
    csel w8, w11, w8, lo
    cmp w8, #120
    mov w8, #1
    cinc x11, x8, eq
    csel w8, w12, w9, eq
    add x9, x0, x11
    b.ne .l313_4
    add x11, x11, #1
    cmp x11, x10
    b.ne .l313_4
.l313_8:
    mov w10, wzr
    mov w8, wzr
.l313_10:
    mov w9, w10
    orr x8, x9, x8, lsl #32
    mov x9, #9223231299366420480
    stp x8, x9, [sp]
    ldr q0, [sp], #16
    ret

atof:
    mov x1, xzr
    b strtod

__lasm_gap:
    ldrb w8, [x2]
    cbz w8, .l315_0
    str x30, [sp, #-48]!
    stp x22, x21, [sp, #16]
    ldr x8, [x1]
    ldr x22, [x0, #8]
    stp x20, x19, [sp, #32]
    mov x19, x2
    mov x20, x1
    mov x21, x0
    cbz x8, .l315_1
    ldr x8, [x21, #40]
    cbz x8, .l315_2
    ldr x9, [x21, #16]
    cmp x22, x9
    b.hs .l315_3
    ldr x8, [x21]
    ldrb w0, [x8, x22]
    b .l315_4
.l315_0:
    mov w0, wzr
    ret
.l315_1:
    mov w0, wzr
    b .l315_4
.l315_2:
    ldr x8, [x21]
    ldrb w0, [x8, x22]
    cbz w0, .l315_5
.l315_4:
    sub w8, w0, #65
    add w9, w0, #32
    cmp w8, #26
    csel w8, w9, w0, lo
.l315_6:
    ldrb w9, [x19]
    cmp w8, w9
    b.ne .l315_7
    cbz w9, .l315_8
    ldr x8, [x20]
.l315_9:
    cbz x8, .l315_10
    ldr x8, [x21, #40]
    cbz x8, .l315_11
    ldp x9, x10, [x21, #8]
    cmp x9, x10
    b.hs .l315_12
    ldr x8, [x21]
    ldrb w0, [x8, x9]
    b .l315_13
.l315_10:
    mov w0, wzr
    b .l315_13
.l315_11:
    ldp x8, x9, [x21]
    ldrb w0, [x8, x9]
    cbz w0, .l315_14
.l315_13:
    sub w8, w0, #65
    add w9, w0, #32
    cmp w8, #26
    csel w8, w9, w0, lo
.l315_15:
    ldrb w9, [x19]
    cmp w8, w9
    b.ne .l315_16
    ldr x8, [x21, #8]
    add x8, x8, #1
    str x8, [x21, #8]
    ldr x8, [x20]
    sub x8, x8, #1
    str x8, [x20]
    ldrb w9, [x19, #1]!
    cbnz w9, .l315_9
    b .l315_8
.l315_12:
    mov x0, x21
    blr x8
    tbz w0, #31, .l315_13
.l315_14:
    mov w8, wzr
    b .l315_15
.l315_7:
    mov w0, wzr
    b .l315_17
.l315_3:
    mov x0, x21
    blr x8
    tbz w0, #31, .l315_4
.l315_5:
    mov w8, wzr
    b .l315_6
.l315_16:
    cbz w9, .l315_8
    ldr x8, [x21, #8]
    ldr x9, [x20]
    sub x8, x8, x22
    add x8, x8, x9
    str x8, [x20]
    str x22, [x21, #8]
    ldrb w8, [x19]
    cmp w8, #0
    cset w0, eq
    b .l315_17
.l315_8:
    mov w0, #1
.l315_17:
    ldp x20, x19, [sp, #32]
    ldp x22, x21, [sp, #16]
    ldr x30, [sp], #48
    ret

__lasm_own_digit:
    str x30, [sp, #-64]!
    stp x24, x23, [sp, #16]
    mov x24, xzr
    adrp x23, __lasm_rules
    stp x22, x21, [sp, #32]
    mov w21, #1
    adrp x22, .l316_0
    add x22, x22, :lo12:.l316_0
    stp x20, x19, [sp, #48]
    mov x19, x1
    mov x20, x0
.l316_1:
    ldr x8, [x23, :lo12:__lasm_rules]
    mov x2, x22
    cbz x8, .l316_2
    add x9, x8, x24, lsl #2
    ldr w9, [x9, #172]
    add x2, x8, x9
.l316_2:
    mov x0, x20
    mov x1, x19
    bl __lasm_gap
    cbnz w0, .l316_3
    cmp x24, #9
    add x24, x24, #1
    add x22, x22, #2
    cset w21, lo
    cmp x24, #10
    b.ne .l316_1
.l316_3:
    and w0, w21, #0x1
    ldp x20, x19, [sp, #48]
    ldp x22, x21, [sp, #32]
    ldp x24, x23, [sp, #16]
    ldr x30, [sp], #64
    ret
    .section .rodata
.l316_0:
    .asciz "0\0001\0002\0003\0004\0005\0006\0007\0008\0009"
    .balign 4

__lasm_plain:
    stp x30, x27, [sp, #-80]!
    stp x20, x19, [sp, #64]
    cmp x1, x2
    mov x19, x0
    stp x26, x25, [sp, #16]
    stp x24, x23, [sp, #32]
    stp x22, x21, [sp, #48]
    b.hs .l317_0
    mov x20, x2
    mov x21, x1
    adrp x22, __lasm_rules
    adrp x23, .l317_1
    add x23, x23, :lo12:.l317_1
.l317_2:
    ldr x25, [x22, :lo12:__lasm_rules]
    mov x24, xzr
    mov x27, x23
    add x26, x25, #172
.l317_3:
    mov x2, x27
    cbz x25, .l317_4
    ldr w8, [x26, x24, lsl #2]
    add x2, x25, x8
.l317_4:
    mov x0, x21
    mov x1, x20
    bl __lasm_next_is
    cbnz w0, .l317_5
    add x24, x24, #1
    add x27, x27, #2
    cmp x24, #10
    b.ne .l317_3
    ldrb w8, [x21]
    mov w0, #1
    b .l317_6
.l317_5:
    orr w8, w24, #0x30
.l317_6:
    add x21, x21, w0, sxtw
    strb w8, [x19], #1
    cmp x21, x20
    b.lo .l317_2
.l317_0:
    mov x0, x19
    ldp x20, x19, [sp, #64]
    ldp x22, x21, [sp, #48]
    ldp x24, x23, [sp, #32]
    ldp x26, x25, [sp, #16]
    ldp x30, x27, [sp], #80
    ret
    .section .rodata
.l317_1:
    .asciz "0\0001\0002\0003\0004\0005\0006\0007\0008\0009"
    .balign 4

__lasm_ungroup:
    sub sp, sp, #160
    adrp x8, __lasm_rules+8
    stp x24, x23, [sp, #112]
    mov x24, x2
    ldr x8, [x8, :lo12:__lasm_rules+8]
    stp x20, x19, [sp, #144]
    mov x19, x1
    stp x29, x30, [sp, #64]
    stp x28, x27, [sp, #80]
    stp x26, x25, [sp, #96]
    stp x22, x21, [sp, #128]
    str x0, [sp]
    cbz x8, .l318_0
    ldp w9, w10, [x8, #12]
    add x21, x8, x9
    add x8, x8, x10
    str x8, [sp, #8]
    b .l318_1
.l318_0:
    adrp x21, .l318_2
    add x21, x21, :lo12:.l318_2
    str x21, [sp, #8]
.l318_1:
    mov x20, #-2
    mov x26, #-1
.l318_3:
    add x8, x21, x26
    add x20, x20, #2
    add x26, x26, #1
    ldrb w8, [x8, #1]
    cbnz w8, .l318_3
    ldr x8, [sp, #8]
    ldrb w8, [x8]
    str x8, [sp, #32]
    sub w8, w8, #127
    cmn w8, #127
    b.hi .l318_4
    cmp x19, x24
    b.hs .l318_5
    mov x27, x19
.l318_6:
    mov x0, x27
    mov x1, x24
    mov x2, x21
    bl __lasm_next_is
    cbnz w0, .l318_7
    add x27, x27, #1
    cmp x27, x24
    b.ne .l318_6
    mov w3, wzr
.l318_4:
    mov x27, x24
    cbnz w3, .l318_8
    b .l318_9
.l318_5:
    mov w3, wzr
    mov x27, x19
    cbnz w3, .l318_8
    b .l318_9
.l318_7:
    mov w3, wzr
    cbz w3, .l318_9
.l318_8:
    cmp x27, x19
    b.ls .l318_9
    neg x8, x26
    neg x9, x20
    str w3, [sp, #28]
    str x8, [sp, #16]
    add x8, x19, x26
    neg x8, x8
    stp x8, x9, [sp, #40]
    neg x8, x26
    str x8, [sp, #56]
.l318_10:
    ldr x8, [sp, #56]
    sub x20, x27, x19
    mov x22, xzr
    mov x23, x20
    mov x28, x27
    add x24, x27, x8
.l318_11:
    cmp x23, x26
    b.lt .l318_12
    mov x0, x24
    mov x1, x27
    mov x2, x21
    bl __lasm_next_is
    cbnz w0, .l318_13
.l318_12:
    sub x23, x23, #1
    sub x28, x28, #1
    add x22, x22, #1
    sub x24, x24, #1
    cbnz x23, .l318_11
    mov x22, x20
.l318_13:
    ldr x8, [sp, #32]
    cmp x28, x19
    b.eq .l318_9
    cmp x22, x8
    b.ne .l318_14
    cmp x28, x19
    b.ls .l318_9
    ldr x23, [sp, #8]
    mov x22, x28
.l318_15:
    mov x9, x23
    ldrb w8, [x9, #1]!
    cmp w8, #0
    ldr x8, [sp, #56]
    csel x23, x23, x9, eq
    add x8, x22, x8
    ldrb w29, [x23]
    cmp x8, x19
    b.ls .l318_16
    ldp x9, x10, [sp, #40]
    mov x25, xzr
    add x24, x22, x10
    add x20, x9, x22
    mov x22, x8
.l318_17:
    cmp x20, x26
    b.lt .l318_18
    mov x0, x24
    mov x1, x27
    mov x2, x21
    bl __lasm_next_is
    cbnz w0, .l318_19
.l318_18:
    sub x22, x22, #1
    add x25, x25, #1
    sub x24, x24, #1
    cmp x22, x19
    sub x20, x20, #1
    b.hi .l318_17
    b .l318_19
.l318_16:
    mov x25, xzr
    mov x22, x8
.l318_19:
    cmp x22, x19
    sub w8, w29, #127
    b.eq .l318_20
    cmn w8, #126
    b.lo .l318_21
    cmp x25, x29
    cset w8, eq
    b .l318_22
.l318_20:
    cmn w8, #126
    b.hs .l318_23
    mov w8, #1
    b .l318_22
.l318_23:
    cmp x25, x29
    cset w8, ls
.l318_22:
    cmp x22, x19
    b.ls .l318_24
    tbnz w8, #0, .l318_15
.l318_24:
    ldr x9, [sp, #16]
    ldr w3, [sp, #28]
    tbz w8, #0, .l318_25
    b .l318_9
.l318_14:
    ldr x9, [sp, #16]
    ldr w3, [sp, #28]
    csel x9, x8, x9, hi
    b .l318_25
.l318_21:
    ldr x9, [sp, #16]
    ldr w3, [sp, #28]
.l318_25:
    add x27, x28, x9
    cbz w3, .l318_9
    cmp x27, x19
    b.hi .l318_10
.l318_9:
    cmp x27, x19
    b.ls .l318_26
    ldr x20, [sp]
    mov x23, xzr
.l318_27:
    mov x0, x19
    mov x1, x27
    mov x2, x21
    bl __lasm_next_is
    cbz w0, .l318_28
    add x19, x19, w0, sxtw
    b .l318_29
.l318_28:
    ldrb w8, [x19], #1
    add x9, x23, #1
    strb w8, [x20, x23]
    mov x23, x9
.l318_29:
    cmp x19, x27
    b.lo .l318_27
    b .l318_30
.l318_26:
    mov x23, xzr
.l318_30:
    mov x0, x23
    ldp x20, x19, [sp, #144]
    ldp x22, x21, [sp, #128]
    ldp x24, x23, [sp, #112]
    ldp x26, x25, [sp, #96]
    ldp x28, x27, [sp, #80]
    ldp x29, x30, [sp, #64]
    add sp, sp, #160
    ret
    .section .rodata
.l318_2:
    .zero 1
    .balign 4

__lasm_apart:
    stp x29, x30, [sp, #-80]!
    str x25, [sp, #16]
    ldr x25, [x0, #8]
    mov x29, sp
    stp x24, x23, [sp, #32]
    mov x23, x1
    stp x22, x21, [sp, #48]
    mov x22, x0
    mov x21, x2
    stp x20, x19, [sp, #64]
    mov x19, x5
    mov x20, x4
    str x1, [x29, #24]
    cbz w3, .l319_0
    cbz x23, .l319_1
    ldr x8, [x22, #40]
    cbz x8, .l319_2
    ldr x9, [x22, #16]
    cmp x25, x9
    b.hs .l319_3
    ldr x8, [x22]
    ldrb w0, [x8, x25]
    b .l319_4
.l319_1:
    mov w0, wzr
    b .l319_4
.l319_2:
    ldr x8, [x22]
    ldrb w0, [x8, x25]
    cbnz w0, .l319_4
    b .l319_5
.l319_3:
    mov x0, x22
    blr x8
    tbnz w0, #31, .l319_5
.l319_4:
    sub w8, w0, #65
    add w9, w0, #32
    cmp w8, #26
    csel w8, w9, w0, lo
    sub w8, w8, #48
    cmp w8, #10
    b.hs .l319_5
.l319_0:
    mov w24, wzr
    cbnz x23, .l319_6
    b .l319_7
.l319_5:
    mov w24, #1
    cbz x23, .l319_7
.l319_6:
    ldr x8, [x22, #40]
    cbz x8, .l319_8
    ldp x9, x10, [x22, #8]
    cmp x9, x10
    b.hs .l319_9
    ldr x8, [x22]
    ldrb w0, [x8, x9]
    b .l319_10
.l319_7:
    mov w0, wzr
    b .l319_10
.l319_8:
    ldp x8, x9, [x22]
    ldrb w0, [x8, x9]
    cbnz w0, .l319_10
    b .l319_11
.l319_9:
    mov x0, x22
    blr x8
    tbnz w0, #31, .l319_11
.l319_10:
    sub w8, w0, #65
    add w9, w0, #32
    cmp w8, #26
    csel w8, w9, w0, lo
    sub w8, w8, #48
    cmp w8, #9
    b.hi .l319_11
    ldr x8, [x22, #8]
    sub x9, x23, #1
    str x9, [x29, #24]
    add x8, x8, #1
    str x8, [x22, #8]
    b .l319_12
.l319_11:
    add x1, x29, #24
    mov x0, x22
    mov x2, x21
    bl __lasm_gap
    cbnz w0, .l319_12
    cbz w24, .l319_13
    add x1, x29, #24
    mov x0, x22
    bl __lasm_own_digit
    cbz w0, .l319_13
.l319_12:
    ldr x23, [x29, #24]
    cbnz x23, .l319_6
    b .l319_7
.l319_13:
    ldr x8, [x22, #8]
    mov x10, sp
    sub x9, x8, x25
    add x9, x9, #16
    and x9, x9, #0xfffffffffffffff0
    sub x24, x10, x9
    mov sp, x24
    mov x10, sp
    sub x23, x10, x9
    mov sp, x23
    ldr x9, [x22]
    mov x0, x24
    add x1, x9, x25
    add x2, x9, x8
    bl __lasm_plain
    ldrb w8, [x21]
    mov x2, x0
    cbz w8, .l319_14
    ldrb w8, [x21, #1]
    cmp w8, #0
    cset w3, eq
    b .l319_15
.l319_14:
    mov w3, #1
.l319_15:
    mov x0, x23
    mov x1, x24
    bl __lasm_ungroup
    cmp x0, #0
    mov x8, x0
    cset w9, ne
    orr w0, w9, #0x4
    mov x9, xzr
    cbz x8, .l319_16
    mov w10, #10
.l319_17:
    umulh x11, x9, x10
    add x9, x9, x9, lsl #2
    lsl x9, x9, #1
    cmp xzr, x11
    b.eq .l319_18
.l319_19:
    orr w0, w0, #0x2
    b .l319_20
.l319_18:
    ldrb w11, [x23]
    sub x11, x11, #48
    adds x9, x9, x11
    b.hs .l319_19
    cmp x9, x20
    b.hi .l319_19
.l319_20:
    subs x8, x8, #1
    add x23, x23, #1
    b.ne .l319_17
.l319_16:
    str x9, [x19]
    mov sp, x29
    ldp x20, x19, [sp, #64]
    ldr x25, [sp, #16]
    ldp x22, x21, [sp, #48]
    ldp x24, x23, [sp, #32]
    ldp x29, x30, [sp], #80
    ret

__lasm_among:
    stp x30, x21, [sp, #-32]!
    stp x20, x19, [sp, #16]
    mov w21, w3
    mov x19, x1
    mov x20, x0
    bl __lasm_gap
    cbz w0, .l320_0
    mov w0, #1
    b .l320_1
.l320_0:
    cbz w21, .l320_2
    mov x0, x20
    mov x1, x19
    bl __lasm_own_digit
    cmp w0, #0
    cset w8, ne
    lsl w0, w8, #1
    b .l320_1
.l320_2:
    mov w0, wzr
.l320_1:
    ldp x20, x19, [sp, #16]
    ldp x30, x21, [sp], #32
    ret

__lasm_float_text:
    sub sp, sp, #128
    stp x22, x21, [sp, #96]
    mov x21, x4
    stp x20, x19, [sp, #112]
    mov x19, x0
    stp x29, x30, [sp, #32]
    stp x28, x27, [sp, #48]
    stp x26, x25, [sp, #64]
    stp x24, x23, [sp, #80]
    str w3, [sp, #20]
    str x2, [sp, #8]
    str x1, [sp, #24]
    cbz x1, .l321_0
    ldr x9, [x19, #40]
    mov x24, x1
    cbz x9, .l321_1
    ldp x8, x10, [x19, #8]
    cmp x8, x10
    b.hs .l321_2
    ldr x9, [x19]
    ldrb w0, [x9, x8]
    b .l321_3
.l321_0:
    mov x25, x19
    mov w10, wzr
    mov w23, wzr
    ldr x8, [x25, #8]!
    b .l321_4
.l321_1:
    ldp x9, x8, [x19]
    ldrb w0, [x9, x8]
    cbz w0, .l321_5
.l321_3:
    sub w9, w0, #65
    add w10, w0, #32
    add x25, x19, #8
    cmp w9, #26
    str x8, [x21]
    csel w9, w10, w0, lo
    cmp w9, #43
    b.eq .l321_6
    cmp w9, #45
    b.ne .l321_7
.l321_6:
    ldr x8, [x25]
    subs x24, x24, #1
    str x24, [sp, #24]
    add x8, x8, #1
    str x8, [x25]
    b.eq .l321_8
    ldr x9, [x19, #40]
    cbz x9, .l321_9
    ldr x10, [x19, #16]
    cmp x8, x10
    b.hs .l321_10
    ldr x9, [x19]
    ldrb w0, [x9, x8]
    b .l321_11
.l321_2:
    mov x0, x19
    blr x9
    ldr x8, [x19, #8]
    tbz w0, #31, .l321_3
.l321_5:
    mov w10, wzr
    mov w23, wzr
    add x25, x19, #8
.l321_4:
    str x8, [x21]
    b .l321_12
.l321_9:
    ldr x9, [x19]
    ldrb w0, [x9, x8]
    cbnz w0, .l321_11
    b .l321_8
.l321_10:
    mov x0, x19
    blr x9
    tbnz w0, #31, .l321_8
.l321_11:
    sub w8, w0, #65
    add w9, w0, #32
    cmp w8, #26
    csel w9, w9, w0, lo
.l321_7:
    cmp w9, #48
    b.eq .l321_13
    cmp w9, #105
    b.eq .l321_14
    cmp w9, #110
    b.ne .l321_8
    mov x21, xzr
    mov w22, wzr
    sub x20, x24, #3
    mov w26, #110
    adrp x23, .l321_15+1
    add x23, x23, :lo12:.l321_15+1
.l321_16:
    cmn x24, x21
    b.eq .l321_17
    ldr x8, [x19, #40]
    cbz x8, .l321_18
    ldp x9, x10, [x19, #8]
    cmp x9, x10
    b.hs .l321_19
    ldr x8, [x19]
    ldrb w0, [x8, x9]
    b .l321_20
.l321_17:
    mov w0, wzr
    b .l321_20
.l321_18:
    ldp x8, x9, [x19]
    ldrb w0, [x8, x9]
    cbz w0, .l321_21
.l321_20:
    sub w8, w0, #65
    add w9, w0, #32
    cmp w8, #26
    csel w8, w9, w0, lo
.l321_22:
    cmp w8, w26
    b.ne .l321_23
    ldrb w26, [x23], #1
    ldr x8, [x25]
    sub x21, x21, #1
    cmp w26, #0
    add x8, x8, #1
    cset w22, eq
    cmn x21, #3
    str x8, [x25]
    b.ne .l321_16
    b .l321_24
.l321_19:
    mov x0, x19
    blr x8
    tbz w0, #31, .l321_20
.l321_21:
    mov w8, wzr
    b .l321_22
.l321_8:
    mov w10, wzr
    mov w23, wzr
.l321_12:
    mov w27, #1
.l321_25:
    adrp x8, __lasm_rules+8
    ldr x8, [x8, :lo12:__lasm_rules+8]
    cbz x8, .l321_26
    ldr w9, [x8, #8]
    add x24, x8, x9
    b .l321_27
.l321_26:
    adrp x24, .l321_28
    add x24, x24, :lo12:.l321_28
.l321_27:
    ldr x8, [sp, #8]
    ldr w9, [sp, #20]
    mov w26, wzr
    str w10, [sp, #4]
    ldrb w8, [x8]
    orr w8, w9, w8
    cmp w8, #0
    csinc w28, w10, wzr, ne
.l321_29:
    ldr x20, [sp, #24]
    cbz x20, .l321_30
    ldr x8, [x19, #40]
    cbz x8, .l321_31
    ldp x9, x10, [x19, #8]
    cmp x9, x10
    b.hs .l321_32
    ldr x8, [x19]
    ldrb w0, [x8, x9]
    b .l321_33
.l321_30:
    mov w0, wzr
    b .l321_33
.l321_31:
    ldp x8, x9, [x19]
    ldrb w0, [x8, x9]
    cbz w0, .l321_34
.l321_33:
    sub w8, w0, #65
    add w9, w0, #32
    cmp w8, #26
    csel w22, w9, w0, lo
    sub w8, w22, #48
    cmp w8, #10
    b.lo .l321_35
    tbnz w27, #0, .l321_36
.l321_37:
    sub w8, w22, #65
    add w9, w22, #32
    cmp w8, #26
    csel w8, w9, w22, lo
    sub w8, w8, #97
    cmp w8, #5
    b.ls .l321_35
.l321_36:
    ldrb w8, [x24]
    cmp w26, #0
    cset w29, ne
    cmp w22, w8
    b.ne .l321_38
    cbnz w26, .l321_38
    ldrb w8, [x24, #1]
    cbz w8, .l321_39
    add x1, sp, #24
    mov x0, x19
    mov x2, x24
    bl __lasm_gap
    cbz w0, .l321_40
    ldr x8, [x25]
    b .l321_41
.l321_39:
    ldr x8, [x25]
    sub x9, x20, #1
    str x9, [sp, #24]
    adds x8, x8, #1
    str x8, [x25]
    b.hs .l321_40
.l321_41:
    str x8, [x21]
    mov w26, #1
    b .l321_29
.l321_32:
    mov x0, x19
    blr x8
    tbz w0, #31, .l321_33
.l321_34:
    mov w22, wzr
    tbz w27, #0, .l321_37
    b .l321_36
.l321_35:
    ldr x8, [x25]
    sub x9, x20, #1
    mov w23, #1
    str x9, [sp, #24]
    add x8, x8, #1
    str x8, [x25]
    b .l321_29
.l321_40:
    mov w29, wzr
    mov w26, wzr
.l321_38:
    tbnz w28, #0, .l321_42
    ldr x8, [sp, #8]
    cmp w29, #0
    adrp x9, .l321_43
    add x9, x9, :lo12:.l321_43
    ldr w3, [sp, #20]
    add x1, sp, #24
    csel x2, x9, x8, ne
    mov x0, x19
    bl __lasm_among
    cbz w0, .l321_42
    cmp w0, #1
    cset w8, ne
    orr w23, w23, w8
    b .l321_29
.l321_42:
    ldr w9, [sp, #4]
    tbnz w29, #0, .l321_44
    ldr x8, [x25]
    str x8, [x21]
.l321_44:
    cmp w9, #0
    mov w8, #101
    mov w9, #112
    csel w8, w9, w8, ne
    cbz w23, .l321_45
    cmp w22, w8
    b.ne .l321_45
    ldr x20, [sp, #24]
    ldr x8, [x25]
    subs x21, x20, #1
    add x8, x8, #1
    str x21, [sp, #24]
    str x8, [x25]
    b.eq .l321_46
    ldr x9, [x19, #40]
    cbz x9, .l321_47
    ldr x10, [x19, #16]
    cmp x8, x10
    b.hs .l321_48
    ldr x9, [x19]
    ldrb w0, [x9, x8]
    b .l321_49
.l321_47:
    ldr x9, [x19]
    ldrb w0, [x9, x8]
    cbnz w0, .l321_49
    b .l321_46
.l321_48:
    mov x0, x19
    blr x9
    tbnz w0, #31, .l321_46
.l321_49:
    sub w8, w0, #65
    add w9, w0, #32
    cmp w8, #26
    csel w8, w9, w0, lo
    cmp w8, #45
    b.eq .l321_50
    cmp w8, #43
    b.ne .l321_46
.l321_50:
    ldr x8, [x25]
    sub x21, x20, #2
    b .l321_51
.l321_14:
    mov x22, xzr
    sub x20, x24, #3
    mov w23, #105
    adrp x21, .l321_52
    add x21, x21, :lo12:.l321_52
.l321_53:
    cmp x24, x22
    b.ne .l321_54
    mov w0, wzr
    b .l321_55
.l321_54:
    ldr x8, [x19, #40]
    cbz x8, .l321_56
    ldp x9, x10, [x19, #8]
    cmp x9, x10
    b.hs .l321_57
    ldr x8, [x19]
    ldrb w0, [x8, x9]
    b .l321_55
.l321_56:
    ldp x8, x9, [x19]
    ldrb w0, [x8, x9]
    cbz w0, .l321_58
.l321_55:
    sub w8, w0, #65
    add w9, w0, #32
    cmp w8, #26
    csel w8, w9, w0, lo
.l321_59:
    cmp w8, w23
    b.ne .l321_60
    ldr x8, [x25]
    add x9, x21, x22
    add x22, x22, #1
    ldrb w23, [x9, #1]
    cmp x22, #3
    add x8, x8, #1
    str x8, [x25]
    b.ne .l321_53
    b .l321_61
.l321_57:
    mov x0, x19
    blr x8
    tbz w0, #31, .l321_55
.l321_58:
    mov w8, wzr
    b .l321_59
.l321_13:
    ldr x8, [x25]
    subs x9, x24, #1
    str x9, [sp, #24]
    add x8, x8, #1
    str x8, [x25]
    b.eq .l321_62
    ldr x9, [x19, #40]
    cbz x9, .l321_63
    ldr x10, [x19, #16]
    cmp x8, x10
    b.hs .l321_64
    ldr x9, [x19]
    ldrb w0, [x9, x8]
    b .l321_65
.l321_23:
    add x20, x24, x21
.l321_24:
    cmn x20, #1
    cset w8, ne
    and w23, w22, w8
    b .l321_45
.l321_61:
    cmp x24, #2
    b.ne .l321_66
.l321_60:
    mov w23, wzr
.l321_45:
    mov w0, w23
    ldp x20, x19, [sp, #112]
    ldp x22, x21, [sp, #96]
    ldp x24, x23, [sp, #80]
    ldp x26, x25, [sp, #64]
    ldp x28, x27, [sp, #48]
    ldp x29, x30, [sp, #32]
    add sp, sp, #128
    ret
.l321_62:
    mov w0, wzr
    b .l321_65
.l321_66:
    cbz x20, .l321_67
    ldr x9, [x19, #40]
    cbz x9, .l321_68
    ldr x10, [x19, #16]
    cmp x8, x10
    b.hs .l321_69
    ldr x9, [x19]
    ldrb w0, [x9, x8]
    b .l321_70
.l321_63:
    ldr x9, [x19]
    ldrb w0, [x9, x8]
    cbnz w0, .l321_65
    b .l321_71
.l321_64:
    mov x0, x19
    blr x9
    tbnz w0, #31, .l321_71
.l321_65:
    sub w8, w0, #65
    add w9, w0, #32
    cmp w8, #26
    csel w8, w9, w0, lo
    cmp w8, #120
    b.ne .l321_71
    ldr x8, [x25]
    mov w27, wzr
    mov w23, wzr
    sub x9, x24, #2
    mov w10, #1
    add x8, x8, #1
    str x9, [sp, #24]
    str x8, [x25]
    b .l321_25
.l321_71:
    mov w10, wzr
    mov w27, #1
    mov w23, #1
    b .l321_25
.l321_67:
    mov w0, wzr
    b .l321_70
.l321_68:
    ldr x9, [x19]
    ldrb w0, [x9, x8]
    cbnz w0, .l321_70
    b .l321_72
.l321_69:
    mov x0, x19
    blr x9
    tbnz w0, #31, .l321_72
.l321_70:
    sub w8, w0, #65
    add w9, w0, #32
    cmp w8, #26
    csel w8, w9, w0, lo
    cmp w8, #105
    b.ne .l321_72
    mov x22, xzr
    mov w23, wzr
    sub x21, x24, #8
    mov w26, #105
    adrp x24, .l321_73+1
    add x24, x24, :lo12:.l321_73+1
.l321_74:
    cmn x20, x22
    b.eq .l321_75
    ldr x8, [x19, #40]
    cbz x8, .l321_76
    ldp x9, x10, [x19, #8]
    cmp x9, x10
    b.hs .l321_77
    ldr x8, [x19]
    ldrb w0, [x8, x9]
    b .l321_78
.l321_75:
    mov w0, wzr
    b .l321_78
.l321_76:
    ldp x8, x9, [x19]
    ldrb w0, [x8, x9]
    cbz w0, .l321_79
.l321_78:
    sub w8, w0, #65
    add w9, w0, #32
    cmp w8, #26
    csel w8, w9, w0, lo
.l321_80:
    cmp w8, w26
    b.ne .l321_81
    ldrb w26, [x24], #1
    ldr x8, [x25]
    sub x22, x22, #1
    cmp w26, #0
    add x8, x8, #1
    cset w23, eq
    cmn x22, #5
    str x8, [x25]
    b.ne .l321_74
    b .l321_82
.l321_77:
    mov x0, x19
    blr x8
    tbz w0, #31, .l321_78
.l321_79:
    mov w8, wzr
    b .l321_80
.l321_72:
    mov w23, #1
    b .l321_45
.l321_81:
    add x21, x20, x22
.l321_82:
    cmn x21, #1
    cset w8, ne
    and w23, w23, w8
    b .l321_45
.l321_51:
    add x8, x8, #1
    str x21, [sp, #24]
    str x8, [x25]
    b .l321_46
.l321_83:
    ldr w8, [sp, #20]
    cbz w8, .l321_45
    add x1, sp, #24
    mov x0, x19
    bl __lasm_own_digit
    cbz w0, .l321_45
    ldr x21, [sp, #24]
.l321_46:
    cbz x21, .l321_84
    ldr x8, [x19, #40]
    cbz x8, .l321_85
    ldp x9, x10, [x19, #8]
    cmp x9, x10
    b.hs .l321_86
    ldr x8, [x19]
    ldrb w0, [x8, x9]
    b .l321_87
.l321_84:
    mov w0, wzr
    b .l321_87
.l321_85:
    ldp x8, x9, [x19]
    ldrb w0, [x8, x9]
    cbnz w0, .l321_87
    b .l321_83
.l321_86:
    mov x0, x19
    blr x8
    tbnz w0, #31, .l321_83
.l321_87:
    sub w8, w0, #65
    add w9, w0, #32
    cmp w8, #26
    csel w8, w9, w0, lo
    sub w8, w8, #48
    cmp w8, #9
    b.hi .l321_83
    ldr x8, [x25]
    sub x21, x21, #1
    b .l321_51
    .section .rodata
.l321_15:
    .asciz "nan"
.l321_28:
    .asciz "."
.l321_43:
    .zero 1
.l321_52:
    .asciz "inf"
.l321_73:
    .asciz "inity"
    .balign 4

__lasm_ungrouped:
    stp x29, x30, [sp, #-96]!
    sub x9, x2, x0
    mov x10, sp
    stp x24, x23, [sp, #48]
    add x9, x9, #16
    stp x22, x21, [sp, #64]
    mov x23, x2
    and x9, x9, #0xfffffffffffffff0
    stp x20, x19, [sp, #80]
    mov x19, x4
    mov x20, x3
    sub x21, x10, x9
    str x27, [sp, #16]
    stp x26, x25, [sp, #32]
    mov x29, sp
    mov x8, x0
    mov x25, x1
    mov sp, x21
    mov x10, sp
    sub x22, x10, x9
    mov sp, x22
    mov x0, x22
    mov x1, x8
    mov x2, x25
    bl __lasm_plain
    mov x1, x25
    mov x2, x23
    mov x24, x0
    bl __lasm_plain
    mov x23, x0
    cmp x22, x0
    b.hs .l322_0
    ldrb w8, [x22]
    sub w9, w8, #48
    cmp w9, #10
    b.hs .l322_1
    mov x26, xzr
    mov w8, #1
    b .l322_2
.l322_0:
    mov x26, xzr
    mov w8, wzr
    b .l322_2
.l322_1:
    mvn x10, x22
    mov x26, xzr
    sub x9, x23, x22
    add x10, x10, x23
    add x11, x22, #1
.l322_3:
    mov x12, x26
    cmp x10, x26
    strb w8, [x21, x26]
    b.eq .l322_4
    ldrb w8, [x11, x12]
    add x26, x12, #1
    sub w13, w8, #48
    cmp w13, #10
    b.hs .l322_3
    b .l322_5
.l322_4:
    mov x26, x9
.l322_5:
    add x8, x22, x12
    add x22, x8, #1
    cmp x22, x23
    cset w8, lo
.l322_2:
    adrp x9, __lasm_rules+8
    mov x10, xzr
    adrp x11, .l322_6
    add x11, x11, :lo12:.l322_6
    ldr x9, [x9, :lo12:__lasm_rules+8]
.l322_7:
    cbz x9, .l322_8
    ldr w12, [x9, #8]
    add x12, x9, x12
    b .l322_9
.l322_8:
    mov x12, x11
.l322_9:
    ldrb w12, [x12, x10]
    add x10, x10, #1
    cbnz w12, .l322_7
    cmp x24, x22
    eor w8, w8, #0x1
    csinc w8, w8, wzr, hi
    tbnz w8, #0, .l322_10
    sub x8, x10, #1
    sub x11, x24, x22
    cmp x11, x8
    b.hs .l322_11
    mov x25, x24
    b .l322_12
.l322_11:
    sub x27, x24, x10
    add x25, x27, #1
    cbz x9, .l322_13
    ldr w8, [x9, #8]
    add x2, x9, x8
    b .l322_14
.l322_13:
    adrp x2, .l322_6
    add x2, x2, :lo12:.l322_6
.l322_14:
    mov x0, x25
    mov x1, x24
    bl __lasm_next_is
    cmp w0, #0
    csinc x8, x24, x27, eq
    csel x25, x24, x25, eq
    mov x24, x8
.l322_12:
    cmp x22, x25
    b.hs .l322_15
    mov x27, xzr
    sub x8, x24, x22
    mov x9, x22
.l322_16:
    ldrb w10, [x9], #1
    sub w10, w10, #48
    cmp w10, #10
    cinc x27, x27, lo
    subs x8, x8, #1
    b.ne .l322_16
    b .l322_17
.l322_15:
    mov x27, xzr
.l322_17:
    add x0, x21, x26
    mov x1, x22
    mov x2, x25
    mov w3, #1
    bl __lasm_ungroup
    cmp x0, x27
    add x26, x0, x26
    csel x22, x25, x23, eq
.l322_10:
    cmp x22, x23
    b.hs .l322_18
    sub x8, x23, x22
.l322_19:
    ldrb w10, [x22], #1
    add x9, x26, #1
    subs x8, x8, #1
    strb w10, [x21, x26]
    mov x26, x9
    b.ne .l322_19
    b .l322_20
.l322_18:
    mov x9, x26
.l322_20:
    add x1, x21, x9
    mov x0, x21
    mov x2, x20
    mov x3, x19
    bl __lasm_read
    mov sp, x29
    ldp x20, x19, [sp, #80]
    ldr x27, [sp, #16]
    ldp x22, x21, [sp, #64]
    ldp x24, x23, [sp, #48]
    ldp x26, x25, [sp, #32]
    ldp x29, x30, [sp], #96
    ret
    .section .rodata
.l322_6:
    .asciz "."
    .balign 4

__lasm_scan:
    ldrb w8, [x1]
    cbz w8, .l323_0
    sub sp, sp, #240
    stp x29, x30, [sp, #144]
    add x9, sp, #80
    mov w29, #1153
    stp x28, x27, [sp, #160]
    add x9, x9, #12
    mov w28, #1
    stp x26, x25, [sp, #176]
    mov w26, #10
    movk w29, #1, lsl #16
    stp x24, x23, [sp, #192]
    mov w24, wzr
    stp x22, x21, [sp, #208]
    mov x22, x1
    mov x21, x0
    stp x20, x19, [sp, #224]
    adrp x19, .l323_1
    add x19, x19, :lo12:.l323_1
    str w3, [sp, #28]
    stp x9, x2, [sp, #32]
.l323_2:
    mov w0, w8
    bl isspace
    cbz w0, .l323_3
.l323_4:
    ldr x8, [x21, #40]
    cbz x8, .l323_5
    ldp x9, x10, [x21, #8]
    cmp x9, x10
    b.hs .l323_6
    ldr x8, [x21]
    ldrb w0, [x8, x9]
    b .l323_7
.l323_5:
    ldp x8, x9, [x21]
    ldrb w8, [x8, x9]
    cmp w8, #0
    csinv w0, w8, wzr, ne
    b .l323_7
.l323_6:
    mov x0, x21
    blr x8
.l323_7:
    bl isspace
    cbz w0, .l323_8
    ldr x8, [x21, #8]
    add x8, x8, #1
    str x8, [x21, #8]
    b .l323_4
.l323_3:
    ldrb w8, [x22]
    cmp w8, #37
    b.ne .l323_9
    adrp x8, __lasm_rules+8
    mov w12, wzr
    mov w20, wzr
    ldr x9, [x8, :lo12:__lasm_rules+8]
    mov x13, x19
.l323_10:
    mov w10, w20
.l323_11:
    ldrb w8, [x22, #1]!
    mov w20, w10
    mov w10, #1
    cmp w8, #42
    b.eq .l323_11
    cmp x8, #39
    b.eq .l323_12
    cmp x8, #73
    b.ne .l323_13
    mov w12, #1
    b .l323_10
.l323_12:
    mov x13, x19
    cbz x9, .l323_10
    ldr w8, [x9, #12]
    add x13, x9, x8
    b .l323_10
.l323_9:
    ldr x9, [x21, #40]
    cbz x9, .l323_14
    ldp x10, x11, [x21, #8]
    cmp x10, x11
    b.hs .l323_15
    ldr x9, [x21]
    ldrb w0, [x9, x10]
    b .l323_16
.l323_13:
    sub w9, w8, #48
    cmp w9, #9
    b.hi .l323_17
    mov x25, xzr
    mov x9, x8
.l323_18:
    madd x9, x25, x26, x9
    ldrb w8, [x22, #1]!
    sub w10, w8, #48
    cmp w10, #10
    sub x25, x9, #48
    mov x9, x8
    b.lo .l323_18
    b .l323_19
.l323_17:
    mov x25, xzr
.l323_19:
    mov w9, wzr
    add x27, x22, #1
    add x26, x22, #2
    mov w23, #4
.l323_20:
    sub x10, x8, #106
    cmp x10, #16
    b.hi .l323_21
    lsl x11, x28, x10
    tst x11, x29
    b.eq .l323_22
.l323_23:
    mov w23, #8
.l323_24:
    ldrb w8, [x27], #1
    add x26, x26, #1
    b .l323_20
.l323_22:
    cmp x10, #2
    b.ne .l323_25
    add w9, w9, #1
    b .l323_23
.l323_25:
    cmp x10, #4
    b.eq .l323_26
.l323_21:
    cmp x8, #76
    b.eq .l323_27
    cmp x8, #104
    b.ne .l323_28
    cmp w23, #0
    cinc w8, w23, lt
    asr w23, w8, #1
    b .l323_24
.l323_27:
    mov w23, #16
    b .l323_24
.l323_26:
    sub x22, x27, #1
    cbnz w20, .l323_29
    ldr x10, [sp, #40]
    mov w26, #10
    ldrsw x8, [x10, #24]
    tbz w8, #31, .l323_30
    add w9, w8, #8
    cmn w8, #8
    str w9, [x10, #24]
    b.hi .l323_30
    ldr x9, [x10, #8]
    add x8, x9, x8
    b .l323_31
.l323_28:
    mov w11, #239
    and w10, w8, #0xff
    str w24, [sp, #64]
    and x8, x8, x11
    orr w24, w10, #0x20
    str x13, [sp, #56]
    cmp x8, #67
    str w12, [sp, #52]
    csel w22, w24, w10, eq
    csinc w8, w9, wzr, ne
    subs w19, w22, #91
    str w8, [sp, #68]
    b.eq .l323_32
    cmp w22, #99
    b.eq .l323_32
    b .l323_33
.l323_34:
    ldr x8, [x21, #8]
    add x8, x8, #1
    str x8, [x21, #8]
.l323_33:
    ldr x8, [x21, #40]
    cbz x8, .l323_35
    ldp x9, x10, [x21, #8]
    cmp x9, x10
    b.hs .l323_36
    ldr x8, [x21]
    ldrb w0, [x8, x9]
    b .l323_37
.l323_35:
    ldp x8, x9, [x21]
    ldrb w8, [x8, x9]
    cmp w8, #0
    csinv w0, w8, wzr, ne
    b .l323_37
.l323_36:
    mov x0, x21
    blr x8
.l323_37:
    bl isspace
    cbnz w0, .l323_34
.l323_32:
    ldr x8, [x21, #40]
    cbz x8, .l323_38
    ldp x9, x10, [x21, #8]
    cmp x9, x10
    b.hs .l323_39
    ldr x8, [x21]
    ldrb w0, [x8, x9]
    b .l323_40
.l323_14:
    ldp x9, x10, [x21]
    ldrb w9, [x9, x10]
    cmp w9, #0
    csinv w0, w9, wzr, ne
    b .l323_16
.l323_15:
    mov x0, x21
    blr x9
    ldrb w8, [x22]
.l323_16:
    cmp w0, w8
    b.ne .l323_41
    ldr x8, [x21, #8]
    add x8, x8, #1
    str x8, [x21, #8]
    b .l323_8
.l323_38:
    ldp x8, x9, [x21]
    ldrb w0, [x8, x9]
    cbnz w0, .l323_40
    b .l323_42
.l323_39:
    mov x0, x21
    blr x8
    tbnz w0, #31, .l323_42
.l323_40:
    cmp w22, #37
    mov w8, w22
    sub x22, x27, #1
    b.ne .l323_43
    cmp w0, #37
    b.ne .l323_44
    ldr x8, [x21, #8]
    ldr w24, [sp, #64]
    add x8, x8, #1
    str x8, [x21, #8]
.l323_29:
    adrp x19, .l323_1
    add x19, x19, :lo12:.l323_1
.l323_45:
    mov w26, #10
    b .l323_8
.l323_43:
    str w8, [sp, #72]
    cmp w8, #99
    mov w8, #2147483647
    csinc x8, x8, xzr, ne
    cmp x25, #0
    csel x1, x8, x25, eq
    cmp w19, #24
    b.hi .l323_46
    lsl w8, w28, w19
    mov w9, #257
    movk w9, #256, lsl #16
    tst w8, w9
    b.eq .l323_46
    cbz w20, .l323_47
    mov x23, xzr
    b .l323_48
.l323_30:
    ldr x8, [x10]
    add x9, x8, #8
    str x9, [x10]
.l323_31:
    ldr w9, [x21, #48]
    ldr x8, [x8]
    ldr x10, [x21, #8]
    cbz w9, .l323_49
    cbz x10, .l323_49
    ldr x11, [x21]
    mov x9, x10
.l323_50:
    ldrb w12, [x11], #1
    and w12, w12, #0xc0
    cmp w12, #128
    cset w12, eq
    subs x10, x10, #1
    sub x9, x9, x12
    b.ne .l323_50
    b .l323_51
.l323_49:
    mov x9, x10
.l323_51:
    cmp w23, #8
    mov w10, #8
    csel w10, w23, w10, lt
    cmp w10, #2
    b.eq .l323_52
    cmp w10, #4
    adrp x19, .l323_1
    add x19, x19, :lo12:.l323_1
    b.eq .l323_53
    cmp w10, #8
    b.ne .l323_54
    str x9, [x8]
    b .l323_8
.l323_47:
    ldr x10, [sp, #40]
    ldrsw x8, [x10, #24]
    tbz w8, #31, .l323_55
    add w9, w8, #8
    cmn w8, #8
    str w9, [x10, #24]
    b.hi .l323_55
    ldr x9, [x10, #8]
    add x8, x9, x8
    b .l323_56
.l323_46:
    ldr w9, [sp, #72]
    sub w8, w9, #65
    cmp w8, #26
    csel w27, w24, w9, lo
    sub w8, w27, #97
    cmp w8, #23
    b.hi .l323_44
    lsl w8, w28, w8
    mov w9, #49418
    ldr w24, [sp, #64]
    movk w9, #144, lsl #16
    tst w8, w9
    b.eq .l323_57
    cmp w23, #8
    mov w8, #8
    mov w9, #105
    csel w26, w23, w8, lt
    cmp w27, #100
    ldr x8, [x21, #40]
    ccmp w27, w9, #4, ne
    mov w24, #10
    cset w9, eq
    str w9, [sp, #68]
    cbz x8, .l323_58
    ldp x9, x10, [x21, #8]
    cmp x9, x10
    b.hs .l323_59
    ldr x8, [x21]
    ldrb w0, [x8, x9]
    b .l323_60
.l323_55:
    ldr x8, [x10]
    add x9, x8, #8
    str x9, [x10]
.l323_56:
    ldr x23, [x8]
.l323_48:
    ldr w8, [sp, #72]
    cmp w8, #91
    b.ne .l323_61
    mov x8, x27
    ldr w0, [sp, #64]
    ldrb w9, [x8], #1
    cmp w9, #94
    mov x9, x26
    csel x8, x27, x8, ne
    ldrb w10, [x8]
    cset w8, eq
.l323_62:
    cbz w10, .l323_63
    ldrb w10, [x9, x8]
    add x9, x9, #1
    cmp w10, #93
    b.ne .l323_62
    add x8, x9, x8
    sub x22, x8, #1
.l323_61:
    mov w25, #1
    str xzr, [sp, #80]
.l323_64:
    ldr x8, [x21, #40]
    cbz x8, .l323_65
    ldp x9, x10, [x21, #8]
    cmp x9, x10
    b.hs .l323_66
    ldr x8, [x21]
    ldrb w24, [x8, x9]
    b .l323_67
.l323_65:
    ldp x8, x9, [x21]
    ldrb w8, [x8, x9]
    cmp w8, #0
    csinv w24, w8, wzr, ne
    b .l323_67
.l323_66:
    mov x0, x21
    mov x19, x1
    blr x8
    mov x1, x19
    mov w24, w0
.l323_67:
    ldr w8, [x21, #48]
    cbz w8, .l323_68
    tbnz w24, #31, .l323_68
    and w8, w24, #0xc0
    cmp w8, #128
    b.ne .l323_69
    mov x19, xzr
    cbnz x23, .l323_70
    b .l323_71
.l323_68:
    tbnz w24, #31, .l323_72
.l323_69:
    cbz x1, .l323_72
    ldr w8, [sp, #72]
    cmp w8, #115
    b.ne .l323_73
    mov w0, w24
    mov x19, x1
    bl isspace
    cbnz w0, .l323_72
    mov x1, x19
    b .l323_74
.l323_73:
    cmp w8, #91
    b.ne .l323_74
    mov x9, x27
    ldrb w8, [x9], #1
    cmp w8, #94
    csel x9, x27, x9, ne
    cset w10, eq
    cmp x9, x22
    b.hs .l323_75
.l323_76:
    add x12, x27, x10
    add x11, x26, x10
    ldrb w13, [x12]
    cmp w13, #45
    ccmp x12, x9, #0, eq
    ccmp x11, x22, #2, hi
    b.lo .l323_77
    cmp w24, w13
    b.eq .l323_78
.l323_79:
    add x10, x10, #1
    add x11, x27, x10
    cmp x11, x22
    b.lo .l323_76
    b .l323_75
.l323_77:
    ldurb w12, [x12, #-1]
    cmp w24, w12
    b.lt .l323_79
    ldrb w11, [x11]
    cmp w24, w11
    b.hi .l323_79
.l323_78:
    cmp w8, #94
    b.ne .l323_74
    b .l323_72
.l323_75:
    cmp w8, #94
    b.ne .l323_72
.l323_74:
    mov x19, #-1
    cbz x23, .l323_71
.l323_70:
    ldr w8, [sp, #68]
    cbz w8, .l323_80
    mov x25, x1
    add x1, sp, #128
    add x3, sp, #80
    mov x0, x23
    mov w2, #1
    strb w24, [sp, #128]
    bl mbrtowc
    cmn x0, #1
    b.eq .l323_81
    lsr x8, x0, #61
    mov x1, x25
    mvn w8, w8
    and x8, x8, #0x4
    add x23, x23, x8
    b .l323_71
.l323_80:
    strb w24, [x23], #1
.l323_71:
    ldr x8, [x21, #8]
    mov w25, wzr
    add x1, x19, x1
    add x8, x8, #1
    str x8, [x21, #8]
    b .l323_64
.l323_72:
    tbz w25, #0, .l323_82
    ldr w24, [sp, #64]
    mov w8, #1
    mov w0, w24
    b .l323_83
.l323_82:
    ldr w8, [sp, #72]
    ldr w24, [sp, #64]
    mov w26, #10
    ldr w0, [sp, #24]
    cmp w8, #99
    b.eq .l323_84
    cbz x23, .l323_84
    ldr w8, [sp, #68]
    cbz w8, .l323_85
    str wzr, [x23]
    b .l323_84
.l323_53:
    str w9, [x8]
    b .l323_8
.l323_52:
    strh w9, [x8]
    adrp x19, .l323_1
    add x19, x19, :lo12:.l323_1
    b .l323_8
.l323_54:
    strb w9, [x8]
    b .l323_8
.l323_81:
    ldr w24, [sp, #64]
    mov w8, #1
    cmp w24, #0
    csinv w0, w24, wzr, ne
.l323_83:
    mov w26, #10
    b .l323_86
.l323_57:
    mov w9, #113
    mov w26, #10
    tst w8, w9
    b.eq .l323_87
    ldr x2, [sp, #56]
    ldr w3, [sp, #52]
    add x4, sp, #120
    ldr x25, [x21, #8]
    mov x0, x21
    bl __lasm_float_text
    cbz w0, .l323_88
    cbz w20, .l323_89
    ldr w0, [sp, #24]
    b .l323_90
.l323_58:
    ldp x8, x9, [x21]
    ldrb w0, [x8, x9]
    cbz w0, .l323_91
.l323_60:
    sub w8, w0, #65
    add w9, w0, #32
    cmp w8, #26
    csel w11, w9, w0, lo
    b .l323_92
.l323_59:
    mov x0, x21
    mov x23, x1
    blr x8
    mov x1, x23
    tbz w0, #31, .l323_60
.l323_91:
    mov w11, wzr
.l323_92:
    cmp w27, #105
    b.ne .l323_93
    mov w23, wzr
    b .l323_94
.l323_93:
    cmp w27, #111
    b.ne .l323_95
    mov w23, #8
    b .l323_94
.l323_85:
    strb wzr, [x23]
.l323_84:
    eor w8, w20, #0x1
    add w24, w24, w8
.l323_90:
    mov w8, #4
.l323_86:
    adrp x19, .l323_1
    add x19, x19, :lo12:.l323_1
.l323_96:
    cmp w8, #4
    str w0, [sp, #24]
    b.ne .l323_63
.l323_8:
    ldrb w8, [x22, #1]!
    mov w0, w24
    cbnz w8, .l323_2
    b .l323_63
.l323_95:
    and w8, w27, #0xfffffff7
    cmp w8, #112
    b.ne .l323_97
    mov w23, #16
    b .l323_94
.l323_88:
    mov w8, #1
    mov w0, w24
    b .l323_86
.l323_89:
    ldr w8, [sp, #68]
    mov w10, #2
    mov w12, #12
    cmp w8, #0
    ldr x8, [sp, #56]
    cset w9, ne
    cmp w23, #16
    ldrb w8, [x8]
    csel w9, w10, w9, eq
    cmp w8, #0
    ldr w8, [sp, #52]
    cset w10, eq
    eor w11, w8, #0x1
    adrp x8, __lasm_formats
    add x8, x8, :lo12:__lasm_formats
    umaddl x8, w9, w12, x8
    ldr x9, [x21]
    and w10, w10, w11
    tbnz w10, #0, .l323_98
    ldr x10, [sp, #120]
    ldr x11, [x21, #8]
    add x0, x9, x25
    add x4, sp, #80
    mov x3, x8
    add x1, x9, x10
    add x2, x9, x11
    bl __lasm_ungrouped
    b .l323_99
.l323_97:
    cmp w27, #98
    mov w8, #2
    csel w23, w8, w24, eq
.l323_94:
    cmp w11, #45
    str w26, [sp, #16]
    b.eq .l323_100
    ldr x8, [x21, #40]
    cbz x8, .l323_101
    ldp x9, x10, [x21, #8]
    cmp x9, x10
    b.hs .l323_102
    ldr x8, [x21]
    ldrb w0, [x8, x9]
    b .l323_103
.l323_101:
    ldp x8, x9, [x21]
    ldrb w0, [x8, x9]
    cbnz w0, .l323_103
    b .l323_104
.l323_102:
    mov x0, x21
    mov w24, w11
    mov x25, x1
    blr x8
    mov x1, x25
    mov w11, w24
    mov w24, #10
    tbnz w0, #31, .l323_104
.l323_103:
    sub w8, w0, #65
    add w9, w0, #32
    cmp w8, #26
    csel w8, w9, w0, lo
    cmp w8, #43
    b.ne .l323_104
.l323_100:
    ldr x8, [x21, #8]
    subs x1, x1, #1
    add x8, x8, #1
    str x8, [x21, #8]
    b.eq .l323_105
.l323_104:
    ldr x8, [x21, #40]
    cbz x8, .l323_106
    ldp x9, x10, [x21, #8]
    cmp x9, x10
    b.hs .l323_107
    ldr x8, [x21]
    ldrb w0, [x8, x9]
    b .l323_108
.l323_106:
    ldp x8, x9, [x21]
    ldrb w0, [x8, x9]
    cbnz w0, .l323_108
    b .l323_109
.l323_105:
    mov w0, wzr
    b .l323_108
.l323_107:
    mov x0, x21
    mov w24, w11
    mov x25, x1
    blr x8
    mov x1, x25
    mov w11, w24
    mov w24, #10
    tbnz w0, #31, .l323_109
.l323_108:
    sub w8, w0, #65
    add w9, w0, #32
    cmp w8, #26
    csel w8, w9, w0, lo
    cmp w8, #48
    b.ne .l323_109
    ldr x8, [x21, #8]
    subs x26, x1, #1
    add x8, x8, #1
    str x8, [x21, #8]
    b.eq .l323_110
    ldr x9, [x21, #40]
    cbz x9, .l323_111
    ldr x10, [x21, #16]
    cmp x8, x10
    b.hs .l323_112
    ldr x9, [x21]
    ldrb w0, [x9, x8]
    b .l323_113
.l323_109:
    cmp w23, #0
    mov w12, wzr
    mov x26, x1
    csel w13, w24, w23, eq
    b .l323_114
.l323_110:
    mov w0, wzr
    b .l323_113
.l323_111:
    ldr x9, [x21]
    ldrb w0, [x9, x8]
    cbnz w0, .l323_113
    b .l323_115
.l323_112:
    mov x0, x21
    mov w24, w11
    mov x25, x1
    blr x9
    mov x1, x25
    mov w11, w24
    mov w24, #10
    tbnz w0, #31, .l323_115
.l323_113:
    sub w8, w0, #65
    add w9, w0, #32
    cmp w8, #26
    csel w8, w9, w0, lo
    tst w23, w24
    b.ne .l323_116
    cmp w8, #120
    b.ne .l323_116
    ldr x8, [x21, #8]
    sub x26, x1, #2
    mov w13, #16
    b .l323_117
.l323_116:
    cmp w23, #7
    b.hi .l323_115
    ldr w9, [sp, #28]
    cbz w9, .l323_115
    cmp w8, #98
    b.ne .l323_115
    ldr x8, [x21, #8]
    sub x26, x1, #2
    mov w13, #2
.l323_117:
    mov w12, #1
    add x8, x8, #1
    str x8, [x21, #8]
    b .l323_114
.l323_115:
    cmp w23, #0
    mov w8, #8
    mov w12, #1
    csel w13, w8, w23, eq
.l323_114:
    ldr w19, [sp, #52]
    ldr x2, [sp, #56]
    cmp w27, #105
    str xzr, [sp, #80]
    str w27, [sp, #12]
    b.eq .l323_118
    cmp w27, #100
    b.ne .l323_119
.l323_118:
    cmp w11, #45
    mov x8, #-9223372036854775808
    cinv x23, x8, ne
    b .l323_120
.l323_119:
    mov x23, #-1
.l323_120:
    ldrb w8, [x2]
    str w11, [sp, #20]
    cmp w8, #0
    cset w8, ne
    cmp w13, #10
    b.ne .l323_121
    orr w8, w19, w8
    tbz w8, #0, .l323_121
    add x5, sp, #80
    mov w3, w19
    mov x0, x21
    mov x1, x26
    mov x4, x23
    mov w19, w12
    bl __lasm_apart
    mov w12, w19
    ldr x25, [sp, #80]
    and w8, w0, #0x1
    ubfx w14, w0, #1, #1
    orr w12, w8, w19
.l323_122:
    adrp x19, .l323_1
    add x19, x19, :lo12:.l323_1
    cbz w14, .l323_123
    adrp x8, __lasm_errno
    mov w9, #34
    mov x25, x23
    str w9, [x8, :lo12:__lasm_errno]
.l323_123:
    ldr w8, [sp, #20]
    ldr w9, [sp, #68]
    cmp w8, #45
    cset w8, eq
    cmp w14, #0
    csinc w9, w9, wzr, ne
    tst w8, w9
    cneg x8, x25, ne
    cbz w12, .l323_44
    ldr w24, [sp, #64]
    cbnz w20, .l323_45
    ldr x11, [sp, #40]
    mov w26, #10
    ldrsw x9, [x11, #24]
    tbz w9, #31, .l323_124
    add w10, w9, #8
    cmn w9, #8
    str w10, [x11, #24]
    b.hi .l323_124
    ldr x10, [x11, #8]
    add x9, x10, x9
    b .l323_125
.l323_121:
    mov w14, wzr
    mov x25, xzr
    mov w24, w13
    cbz x26, .l323_126
.l323_127:
    ldr x8, [x21, #40]
    cbz x8, .l323_128
    ldp x9, x10, [x21, #8]
    cmp x9, x10
    b.hs .l323_129
    ldr x8, [x21]
    ldrb w0, [x8, x9]
    b .l323_130
.l323_128:
    ldp x8, x9, [x21]
    ldrb w0, [x8, x9]
    cbnz w0, .l323_130
    b .l323_131
.l323_129:
    mov x0, x21
    mov w27, w12
    str x26, [sp, #72]
    mov w26, w13
    mov w19, w14
    blr x8
    mov w13, w26
    ldr x26, [sp, #72]
    mov w14, w19
    mov w12, w27
    tbz w0, #31, .l323_130
.l323_131:
    mov w9, wzr
    b .l323_132
.l323_130:
    sub w8, w0, #65
    add w9, w0, #32
    cmp w8, #26
    csel w9, w9, w0, lo
    sub w8, w9, #48
    cmp w8, #10
    b.lo .l323_133
.l323_132:
    sub w8, w9, #65
    add w10, w9, #32
    cmp w8, #26
    csel w8, w10, w9, lo
    sub w9, w8, #97
    cmp w9, #5
    b.hi .l323_122
    sub w8, w8, #87
.l323_133:
    cmp w8, w13
    b.hs .l323_122
    umulh x9, x25, x24
    sub x26, x26, #1
    mov w12, #1
    mul x10, x25, x24
    cmp xzr, x9
    cset w11, ne
    adds x8, x10, w8, uxtw
    csinc w11, w11, wzr, lo
    cmp xzr, x9
    csel x25, x10, x8, ne
    cmp x8, x23
    ldr x8, [x21, #8]
    csinc w9, w11, wzr, ls
    cmp w9, #0
    add x8, x8, #1
    csinc w14, w14, wzr, eq
    str x8, [x21, #8]
    cbnz x26, .l323_127
.l323_126:
    mov w0, wzr
    b .l323_130
.l323_124:
    ldr x9, [x11]
    add x10, x9, #8
    str x10, [x11]
.l323_125:
    ldp w10, w11, [sp, #12]
    ldr x9, [x9]
    cmp w10, #112
    mov w10, #8
    csel w10, w10, w11, eq
    cmp w10, #2
    b.eq .l323_134
    cmp w10, #4
    b.eq .l323_135
    cmp w10, #8
    b.ne .l323_136
    str x8, [x9]
    b .l323_137
.l323_135:
    str w8, [x9]
    b .l323_137
.l323_134:
    strh w8, [x9]
    b .l323_137
.l323_136:
    strb w8, [x9]
.l323_137:
    add w24, w24, #1
    b .l323_8
.l323_98:
    ldr x10, [x21, #8]
    add x0, x9, x25
    add x3, sp, #80
    mov x2, x8
    add x1, x9, x10
    bl __lasm_read
.l323_99:
    ldp x12, x10, [sp, #32]
    add x13, sp, #128
    ldrsw x8, [x10, #24]
    tbz w8, #31, .l323_138
    add w9, w8, #8
    cmn w8, #8
    str w9, [x10, #24]
    b.hi .l323_138
    ldr x9, [x10, #8]
    add x8, x9, x8
    b .l323_139
.l323_138:
    ldr x8, [x10]
    add x9, x8, #8
    str x9, [x10]
.l323_139:
    ldr w0, [sp, #24]
    ldr x8, [x8]
    cmp w23, #16
    b.ne .l323_140
    ldr w10, [sp, #80]
    adrp x19, .l323_1
    add x19, x19, :lo12:.l323_1
    stp xzr, xzr, [sp, #128]
    cmp w10, #1
    b.ne .l323_141
    ldr w9, [sp, #88]
    mov w10, #1073610752
    mov w11, #2147483647
    add w10, w10, w9, lsl #16
    cmp w9, w11
    mov w9, #2147418112
    csel w10, w9, w10, eq
    b.eq .l323_142
    mov x9, xzr
.l323_143:
    ldr w11, [x12, x9]
    str w11, [x13, x9]
    add x9, x9, #4
    cmp x9, #12
    b.ne .l323_143
    ldr w9, [sp, #104]
    add w9, w9, w10
    b .l323_142
.l323_140:
    ldr w9, [sp, #80]
    ldr w10, [sp, #68]
    adrp x19, .l323_1
    add x19, x19, :lo12:.l323_1
    cbz w10, .l323_144
    cmp w9, #3
    b.eq .l323_145
    cmp w9, #2
    b.eq .l323_146
    cmp w9, #1
    b.ne .l323_147
    ldr w9, [sp, #88]
    mov w10, #2147483647
    cmp w9, w10
    b.ne .l323_148
.l323_146:
    mov x9, #9218868437227405312
    b .l323_149
.l323_141:
    cmp w10, #0
    mov w9, #2147418112
    csel w9, wzr, w9, eq
    cmp w10, #3
    b.ne .l323_142
    ldp w9, w10, [sp, #92]
    stp w9, w10, [sp, #128]
    mov w9, #2147450880
.l323_142:
    ldr w10, [sp, #84]
    orr w9, w9, w10, lsl #31
    str w9, [sp, #140]
    ldr q0, [sp, #128]
    str q0, [x8]
    b .l323_150
.l323_144:
    cmp w9, #3
    b.eq .l323_151
    cmp w9, #2
    b.eq .l323_152
    cmp w9, #1
    b.ne .l323_153
    ldr w9, [sp, #88]
    mov w10, #2147483647
    cmp w9, w10
    b.ne .l323_154
.l323_152:
    mov w9, #2139095040
    b .l323_155
.l323_145:
    ldp w10, w9, [sp, #92]
    bfi x10, x9, #32, #19
    orr x9, x10, #0x7ff8000000000000
    b .l323_149
.l323_147:
    mov x9, xzr
    b .l323_149
.l323_151:
    ldr w10, [sp, #92]
    mov w9, #2143289344
    bfxil w9, w10, #0, #22
    b .l323_155
.l323_153:
    mov w9, wzr
    b .l323_155
.l323_148:
    ldur x10, [sp, #92]
    add w9, w9, #1022
    add x9, x10, x9, lsl #52
.l323_149:
    ldr w10, [sp, #84]
    orr x9, x9, x10, lsl #63
    str x9, [x8]
    b .l323_150
.l323_154:
    ldr w10, [sp, #92]
    add w9, w10, w9, lsl #23
    mov w10, #1056964608
    add w9, w9, w10
.l323_155:
    ldr w10, [sp, #84]
    orr w9, w9, w10, lsl #31
    str w9, [x8]
.l323_150:
    add w24, w24, #1
    mov w8, #4
    b .l323_96
.l323_0:
    mov w0, wzr
    ret
.l323_41:
    cmp w24, #0
    mov w8, #-1
    ccmp w0, w8, #0, eq
    csinv w0, w24, wzr, gt
    b .l323_63
.l323_42:
    ldr w8, [sp, #64]
    cmp w8, #0
    csinv w0, w8, wzr, ne
    b .l323_63
.l323_44:
    ldr w0, [sp, #64]
.l323_63:
    ldp x20, x19, [sp, #224]
    ldp x22, x21, [sp, #208]
    ldp x24, x23, [sp, #192]
    ldp x26, x25, [sp, #176]
    ldp x28, x27, [sp, #160]
    ldp x29, x30, [sp, #144]
    add sp, sp, #240
    ret
.l323_87:
    mov w0, w24
    b .l323_63
    .section .rodata
.l323_1:
    .zero 1
    .balign 4

__lasm_more:
    stp x30, x21, [sp, #-32]!
    stp x20, x19, [sp, #16]
    mov x20, x0
    ldr x0, [x0, #32]
    bl fgetc
    mov w19, w0
    tbnz w0, #31, .l324_0
    ldp x8, x9, [x20, #16]
    ldr x0, [x20]
    cmp x8, x9
    b.ne .l324_1
    lsl x9, x8, #1
    cmp x8, #0
    mov w8, #256
    csel x21, x8, x9, eq
    mov x1, x21
    bl realloc
    cbz x0, .l324_2
    ldr x8, [x20, #16]
    str x0, [x20]
    str x21, [x20, #24]
.l324_1:
    add x9, x8, #1
    str x9, [x20, #16]
    strb w19, [x0, x8]
.l324_0:
    mov w0, w19
    ldp x20, x19, [sp, #16]
    ldp x30, x21, [sp], #32
    ret
.l324_2:
    ldr x1, [x20, #32]
    mov w0, w19
    bl ungetc
    mov w19, #-1
    b .l324_0

__lasm_scan_file:
    sub sp, sp, #96
    movi v0.2d, #0000000000000000
    adrp x8, __lasm_more
    add x8, x8, :lo12:__lasm_more
    stp x20, x19, [sp, #80]
    mov x19, x0
    stp x0, x8, [sp, #40]
    add x0, sp, #8
    str x30, [sp, #64]
    stur q0, [sp, #8]
    stur q0, [sp, #24]
    str w4, [sp, #56]
    bl __lasm_scan
    ldp x8, x9, [sp, #16]
    mov w20, w0
    cmp x8, x9
    b.hs .l325_0
    ldr x9, [sp, #8]
    mov x1, x19
    ldrb w0, [x9, x8]
    bl ungetc
.l325_0:
    ldr x0, [sp, #8]
    bl free
    mov w0, w20
    ldp x20, x19, [sp, #80]
    ldr x30, [sp, #64]
    add sp, sp, #96
    ret

vsscanf:
    sub sp, sp, #112
    ldp q0, q1, [x2]
    mov x2, sp
    stp x0, xzr, [sp, #40]
    add x0, sp, #40
    mov w3, wzr
    str x30, [sp, #96]
    stp q0, q1, [sp]
    str xzr, [sp, #80]
    str wzr, [sp, #88]
    bl __lasm_scan
    ldr x30, [sp, #96]
    add sp, sp, #112
    ret

sscanf:
    sub sp, sp, #288
    mov x8, #-48
    mov x9, sp
    add x10, sp, #136
    movk x8, #65408, lsl #32
    add x9, x9, #128
    stp x2, x3, [sp, #136]
    stp x9, x8, [sp, #200]
    add x8, x10, #48
    add x9, sp, #288
    stp x0, xzr, [sp, #216]
    add x0, sp, #216
    add x2, sp, #184
    mov w3, wzr
    stp x29, x30, [sp, #272]
    stp x4, x5, [sp, #152]
    stp x6, x7, [sp, #168]
    stp q0, q1, [sp]
    stp q2, q3, [sp, #32]
    stp q4, q5, [sp, #64]
    stp q6, q7, [sp, #96]
    stp x9, x8, [sp, #184]
    str xzr, [sp, #256]
    str wzr, [sp, #264]
    bl __lasm_scan
    ldp x29, x30, [sp, #272]
    add sp, sp, #288
    ret

vfscanf:
    sub sp, sp, #48
    ldp q0, q1, [x2]
    mov x2, sp
    mov w3, wzr
    mov w4, wzr
    str x30, [sp, #32]
    stp q0, q1, [sp]
    bl __lasm_scan_file
    ldr x30, [sp, #32]
    add sp, sp, #48
    ret

fscanf:
    sub sp, sp, #224
    mov x8, #-48
    mov x9, sp
    add x10, sp, #128
    movk x8, #65408, lsl #32
    add x9, x9, #128
    stp x2, x3, [sp, #128]
    stp x4, x5, [sp, #144]
    add x2, sp, #176
    mov w3, wzr
    stp x8, x30, [sp, #200]
    add x8, x10, #48
    mov w4, wzr
    str x9, [sp, #192]
    add x9, sp, #224
    stp x6, x7, [sp, #160]
    stp q0, q1, [sp]
    stp q2, q3, [sp, #32]
    stp q4, q5, [sp, #64]
    stp q6, q7, [sp, #96]
    stp x9, x8, [sp, #176]
    bl __lasm_scan_file
    ldr x30, [sp, #208]
    add sp, sp, #224
    ret

vscanf:
    sub sp, sp, #48
    ldp q0, q1, [x1]
    mov x8, x0
    mov x2, sp
    mov x0, xzr
    mov x1, x8
    mov w3, wzr
    mov w4, wzr
    str x30, [sp, #32]
    stp q0, q1, [sp]
    bl __lasm_scan_file
    ldr x30, [sp, #32]
    add sp, sp, #48
    ret

scanf:
    sub sp, sp, #240
    mov x9, #-56
    mov x10, sp
    mov x8, x0
    movk x9, #65408, lsl #32
    add x10, x10, #128
    add x11, sp, #136
    stp x1, x2, [sp, #136]
    add x2, sp, #192
    mov x0, xzr
    stp x3, x4, [sp, #152]
    mov x1, x8
    mov w3, wzr
    stp x10, x9, [sp, #208]
    add x9, x11, #56
    add x10, sp, #240
    mov w4, wzr
    str x30, [sp, #224]
    stp x5, x6, [sp, #168]
    stp q0, q1, [sp]
    stp q2, q3, [sp, #32]
    stp q4, q5, [sp, #64]
    stp q6, q7, [sp, #96]
    str x9, [sp, #200]
    stp x7, x10, [sp, #184]
    bl __lasm_scan_file
    ldr x30, [sp, #224]
    add sp, sp, #240
    ret

__isoc99_vsscanf:
    sub sp, sp, #112
    ldp q0, q1, [x2]
    mov x2, sp
    stp x0, xzr, [sp, #40]
    add x0, sp, #40
    mov w3, wzr
    str x30, [sp, #96]
    stp q0, q1, [sp]
    str xzr, [sp, #80]
    str wzr, [sp, #88]
    bl __lasm_scan
    ldr x30, [sp, #96]
    add sp, sp, #112
    ret

__isoc99_sscanf:
    sub sp, sp, #288
    mov x8, #-48
    mov x9, sp
    add x10, sp, #136
    movk x8, #65408, lsl #32
    add x9, x9, #128
    stp x2, x3, [sp, #136]
    stp x9, x8, [sp, #200]
    add x8, x10, #48
    add x9, sp, #288
    stp x0, xzr, [sp, #216]
    add x0, sp, #216
    add x2, sp, #184
    mov w3, wzr
    stp x29, x30, [sp, #272]
    stp x4, x5, [sp, #152]
    stp x6, x7, [sp, #168]
    stp q0, q1, [sp]
    stp q2, q3, [sp, #32]
    stp q4, q5, [sp, #64]
    stp q6, q7, [sp, #96]
    stp x9, x8, [sp, #184]
    str xzr, [sp, #256]
    str wzr, [sp, #264]
    bl __lasm_scan
    ldp x29, x30, [sp, #272]
    add sp, sp, #288
    ret

__isoc99_vfscanf:
    sub sp, sp, #48
    ldp q0, q1, [x2]
    mov x2, sp
    mov w3, wzr
    mov w4, wzr
    str x30, [sp, #32]
    stp q0, q1, [sp]
    bl __lasm_scan_file
    ldr x30, [sp, #32]
    add sp, sp, #48
    ret

__isoc99_fscanf:
    sub sp, sp, #224
    mov x8, #-48
    mov x9, sp
    add x10, sp, #128
    movk x8, #65408, lsl #32
    add x9, x9, #128
    stp x2, x3, [sp, #128]
    stp x4, x5, [sp, #144]
    add x2, sp, #176
    mov w3, wzr
    stp x8, x30, [sp, #200]
    add x8, x10, #48
    mov w4, wzr
    str x9, [sp, #192]
    add x9, sp, #224
    stp x6, x7, [sp, #160]
    stp q0, q1, [sp]
    stp q2, q3, [sp, #32]
    stp q4, q5, [sp, #64]
    stp q6, q7, [sp, #96]
    stp x9, x8, [sp, #176]
    bl __lasm_scan_file
    ldr x30, [sp, #208]
    add sp, sp, #224
    ret

__isoc99_vscanf:
    sub sp, sp, #48
    ldp q0, q1, [x1]
    mov x8, x0
    mov x2, sp
    mov x0, xzr
    mov x1, x8
    mov w3, wzr
    mov w4, wzr
    str x30, [sp, #32]
    stp q0, q1, [sp]
    bl __lasm_scan_file
    ldr x30, [sp, #32]
    add sp, sp, #48
    ret

__isoc99_scanf:
    sub sp, sp, #240
    mov x9, #-56
    mov x10, sp
    mov x8, x0
    movk x9, #65408, lsl #32
    add x10, x10, #128
    add x11, sp, #136
    stp x1, x2, [sp, #136]
    add x2, sp, #192
    mov x0, xzr
    stp x3, x4, [sp, #152]
    mov x1, x8
    mov w3, wzr
    stp x10, x9, [sp, #208]
    add x9, x11, #56
    add x10, sp, #240
    mov w4, wzr
    str x30, [sp, #224]
    stp x5, x6, [sp, #168]
    stp q0, q1, [sp]
    stp q2, q3, [sp, #32]
    stp q4, q5, [sp, #64]
    stp q6, q7, [sp, #96]
    str x9, [sp, #200]
    stp x7, x10, [sp, #184]
    bl __lasm_scan_file
    ldr x30, [sp, #224]
    add sp, sp, #240
    ret

__isoc23_vsscanf:
    sub sp, sp, #112
    ldp q0, q1, [x2]
    mov x2, sp
    stp x0, xzr, [sp, #40]
    add x0, sp, #40
    mov w3, #1
    str x30, [sp, #96]
    stp q0, q1, [sp]
    str xzr, [sp, #80]
    str wzr, [sp, #88]
    bl __lasm_scan
    ldr x30, [sp, #96]
    add sp, sp, #112
    ret

__isoc23_sscanf:
    sub sp, sp, #288
    mov x8, #-48
    mov x9, sp
    add x10, sp, #136
    movk x8, #65408, lsl #32
    add x9, x9, #128
    stp x2, x3, [sp, #136]
    stp x9, x8, [sp, #200]
    add x8, x10, #48
    add x9, sp, #288
    stp x0, xzr, [sp, #216]
    add x0, sp, #216
    add x2, sp, #184
    mov w3, #1
    stp x29, x30, [sp, #272]
    stp x4, x5, [sp, #152]
    stp x6, x7, [sp, #168]
    stp q0, q1, [sp]
    stp q2, q3, [sp, #32]
    stp q4, q5, [sp, #64]
    stp q6, q7, [sp, #96]
    stp x9, x8, [sp, #184]
    str xzr, [sp, #256]
    str wzr, [sp, #264]
    bl __lasm_scan
    ldp x29, x30, [sp, #272]
    add sp, sp, #288
    ret

__isoc23_vfscanf:
    sub sp, sp, #48
    ldp q0, q1, [x2]
    mov x2, sp
    mov w3, #1
    mov w4, wzr
    str x30, [sp, #32]
    stp q0, q1, [sp]
    bl __lasm_scan_file
    ldr x30, [sp, #32]
    add sp, sp, #48
    ret

__isoc23_fscanf:
    sub sp, sp, #224
    mov x8, #-48
    mov x9, sp
    add x10, sp, #128
    movk x8, #65408, lsl #32
    add x9, x9, #128
    stp x2, x3, [sp, #128]
    stp x4, x5, [sp, #144]
    add x2, sp, #176
    mov w3, #1
    stp x8, x30, [sp, #200]
    add x8, x10, #48
    mov w4, wzr
    str x9, [sp, #192]
    add x9, sp, #224
    stp x6, x7, [sp, #160]
    stp q0, q1, [sp]
    stp q2, q3, [sp, #32]
    stp q4, q5, [sp, #64]
    stp q6, q7, [sp, #96]
    stp x9, x8, [sp, #176]
    bl __lasm_scan_file
    ldr x30, [sp, #208]
    add sp, sp, #224
    ret

__isoc23_vscanf:
    sub sp, sp, #48
    ldp q0, q1, [x1]
    mov x8, x0
    mov x2, sp
    mov x0, xzr
    mov x1, x8
    mov w3, #1
    mov w4, wzr
    str x30, [sp, #32]
    stp q0, q1, [sp]
    bl __lasm_scan_file
    ldr x30, [sp, #32]
    add sp, sp, #48
    ret

__isoc23_scanf:
    sub sp, sp, #240
    mov x9, #-56
    mov x10, sp
    mov x8, x0
    movk x9, #65408, lsl #32
    add x10, x10, #128
    add x11, sp, #136
    stp x1, x2, [sp, #136]
    add x2, sp, #192
    mov x0, xzr
    stp x3, x4, [sp, #152]
    mov x1, x8
    mov w3, #1
    stp x10, x9, [sp, #208]
    add x9, x11, #56
    add x10, sp, #240
    mov w4, wzr
    str x30, [sp, #224]
    stp x5, x6, [sp, #168]
    stp q0, q1, [sp]
    stp q2, q3, [sp, #32]
    stp q4, q5, [sp, #64]
    stp q6, q7, [sp, #96]
    str x9, [sp, #200]
    stp x7, x10, [sp, #184]
    bl __lasm_scan_file
    ldr x30, [sp, #224]
    add sp, sp, #240
    ret

__lasm_scan_wide:
    stp x29, x30, [sp, #-80]!
    stp x26, x25, [sp, #16]
    mov x29, sp
    stp x24, x23, [sp, #32]
    stp x22, x21, [sp, #48]
    stp x20, x19, [sp, #64]
    sub sp, sp, #80
    mov w19, w4
    mov x20, x3
    mov x22, x1
    mov x21, x0
    stp x2, x1, [x29, #-16]
    sub x1, x29, #72
    stur x2, [x29, #-72]
    mov x0, xzr
    mov x2, #-1
    mov x3, xzr
    mov x4, xzr
    bl wcsnrtombs
    mov x25, x0
    cbz x22, .l344_0
    sub x1, x29, #72
    mov x0, xzr
    mov x2, #-1
    mov x3, xzr
    mov x4, xzr
    stur x22, [x29, #-72]
    bl wcsnrtombs
    mov x24, x0
    b .l344_1
.l344_0:
    mov x24, xzr
.l344_1:
    mov w23, #-1
    tbnz x25, #63, .l344_2
    tbnz x24, #63, .l344_2
    add x9, x25, #16
    mov x8, sp
    mov x26, sp
    and x9, x9, #0xfffffffffffffff0
    sub x23, x8, x9
    mov sp, x23
    sub x1, x29, #16
    add x3, x25, #1
    mov x0, x23
    mov x2, #-1
    mov x4, xzr
    bl wcsnrtombs
    cbz x22, .l344_3
    add x1, x24, #1
    mov x0, xzr
    bl realloc
    cbz x0, .l344_4
    sub x1, x29, #8
    add x3, x24, #1
    mov x2, #-1
    mov x4, xzr
    mov x21, x0
    bl wcsnrtombs
    movi v0.2d, #0000000000000000
    mov w8, #1
    sub x0, x29, #72
    mov x1, x23
    mov x2, x20
    mov w3, w19
    stur x21, [x29, #-72]
    stp q0, q0, [x29, #-48]
    stur q0, [x29, #-64]
    stur w8, [x29, #-24]
    bl __lasm_scan
    mov w23, w0
    mov x0, x21
    bl free
    b .l344_5
.l344_3:
    mov x0, x21
    mov x1, x23
    mov x2, x20
    mov w3, w19
    mov w4, #1
    bl __lasm_scan_file
    mov w23, w0
    b .l344_5
.l344_4:
    mov w23, #-1
.l344_5:
    mov sp, x26
.l344_2:
    mov w0, w23
    mov sp, x29
    ldp x20, x19, [sp, #64]
    ldp x22, x21, [sp, #48]
    ldp x24, x23, [sp, #32]
    ldp x26, x25, [sp, #16]
    ldp x29, x30, [sp], #80
    ret

vswscanf:
    sub sp, sp, #48
    ldp q0, q1, [x2]
    mov x8, x1
    mov x1, x0
    mov x3, sp
    mov x0, xzr
    mov x2, x8
    mov w4, wzr
    str x30, [sp, #32]
    stp q0, q1, [sp]
    bl __lasm_scan_wide
    ldr x30, [sp, #32]
    add sp, sp, #48
    ret

swscanf:
    sub sp, sp, #224
    mov x9, #-48
    mov x10, sp
    mov x8, x1
    movk x9, #65408, lsl #32
    add x10, x10, #128
    add x11, sp, #128
    mov x1, x0
    stp x2, x3, [sp, #128]
    add x3, sp, #176
    stp x4, x5, [sp, #144]
    mov x0, xzr
    mov x2, x8
    stp x10, x9, [sp, #192]
    add x9, x11, #48
    add x10, sp, #224
    mov w4, wzr
    str x30, [sp, #208]
    stp x6, x7, [sp, #160]
    stp q0, q1, [sp]
    stp q2, q3, [sp, #32]
    stp q4, q5, [sp, #64]
    stp q6, q7, [sp, #96]
    stp x10, x9, [sp, #176]
    bl __lasm_scan_wide
    ldr x30, [sp, #208]
    add sp, sp, #224
    ret

vfwscanf:
    sub sp, sp, #48
    ldp q0, q1, [x2]
    mov x8, x1
    mov x3, sp
    mov x1, xzr
    mov x2, x8
    mov w4, wzr
    str x30, [sp, #32]
    stp q0, q1, [sp]
    bl __lasm_scan_wide
    ldr x30, [sp, #32]
    add sp, sp, #48
    ret

fwscanf:
    sub sp, sp, #224
    mov x9, #-48
    mov x10, sp
    mov x8, x1
    movk x9, #65408, lsl #32
    add x10, x10, #128
    add x11, sp, #128
    stp x2, x3, [sp, #128]
    add x3, sp, #176
    mov x1, xzr
    stp x4, x5, [sp, #144]
    mov x2, x8
    mov w4, wzr
    stp x10, x9, [sp, #192]
    add x9, x11, #48
    add x10, sp, #224
    str x30, [sp, #208]
    stp x6, x7, [sp, #160]
    stp q0, q1, [sp]
    stp q2, q3, [sp, #32]
    stp q4, q5, [sp, #64]
    stp q6, q7, [sp, #96]
    stp x10, x9, [sp, #176]
    bl __lasm_scan_wide
    ldr x30, [sp, #208]
    add sp, sp, #224
    ret

vwscanf:
    sub sp, sp, #48
    ldp q0, q1, [x1]
    mov x2, x0
    mov x3, sp
    mov x0, xzr
    mov x1, xzr
    mov w4, wzr
    str x30, [sp, #32]
    stp q0, q1, [sp]
    bl __lasm_scan_wide
    ldr x30, [sp, #32]
    add sp, sp, #48
    ret

wscanf:
    sub sp, sp, #240
    mov x9, #-56
    mov x10, sp
    mov x8, x0
    movk x9, #65408, lsl #32
    add x10, x10, #128
    add x11, sp, #136
    stp x1, x2, [sp, #136]
    mov x0, xzr
    mov x1, xzr
    stp x3, x4, [sp, #152]
    add x3, sp, #192
    mov x2, x8
    stp x10, x9, [sp, #208]
    add x9, x11, #56
    add x10, sp, #240
    mov w4, wzr
    str x30, [sp, #224]
    stp x5, x6, [sp, #168]
    stp q0, q1, [sp]
    stp q2, q3, [sp, #32]
    stp q4, q5, [sp, #64]
    stp q6, q7, [sp, #96]
    str x9, [sp, #200]
    stp x7, x10, [sp, #184]
    bl __lasm_scan_wide
    ldr x30, [sp, #224]
    add sp, sp, #240
    ret

__isoc99_vswscanf:
    sub sp, sp, #48
    ldp q0, q1, [x2]
    mov x8, x1
    mov x1, x0
    mov x3, sp
    mov x0, xzr
    mov x2, x8
    mov w4, wzr
    str x30, [sp, #32]
    stp q0, q1, [sp]
    bl __lasm_scan_wide
    ldr x30, [sp, #32]
    add sp, sp, #48
    ret

__isoc99_swscanf:
    sub sp, sp, #224
    mov x9, #-48
    mov x10, sp
    mov x8, x1
    movk x9, #65408, lsl #32
    add x10, x10, #128
    add x11, sp, #128
    mov x1, x0
    stp x2, x3, [sp, #128]
    add x3, sp, #176
    stp x4, x5, [sp, #144]
    mov x0, xzr
    mov x2, x8
    stp x10, x9, [sp, #192]
    add x9, x11, #48
    add x10, sp, #224
    mov w4, wzr
    str x30, [sp, #208]
    stp x6, x7, [sp, #160]
    stp q0, q1, [sp]
    stp q2, q3, [sp, #32]
    stp q4, q5, [sp, #64]
    stp q6, q7, [sp, #96]
    stp x10, x9, [sp, #176]
    bl __lasm_scan_wide
    ldr x30, [sp, #208]
    add sp, sp, #224
    ret

__isoc99_vfwscanf:
    sub sp, sp, #48
    ldp q0, q1, [x2]
    mov x8, x1
    mov x3, sp
    mov x1, xzr
    mov x2, x8
    mov w4, wzr
    str x30, [sp, #32]
    stp q0, q1, [sp]
    bl __lasm_scan_wide
    ldr x30, [sp, #32]
    add sp, sp, #48
    ret

__isoc99_fwscanf:
    sub sp, sp, #224
    mov x9, #-48
    mov x10, sp
    mov x8, x1
    movk x9, #65408, lsl #32
    add x10, x10, #128
    add x11, sp, #128
    stp x2, x3, [sp, #128]
    add x3, sp, #176
    mov x1, xzr
    stp x4, x5, [sp, #144]
    mov x2, x8
    mov w4, wzr
    stp x10, x9, [sp, #192]
    add x9, x11, #48
    add x10, sp, #224
    str x30, [sp, #208]
    stp x6, x7, [sp, #160]
    stp q0, q1, [sp]
    stp q2, q3, [sp, #32]
    stp q4, q5, [sp, #64]
    stp q6, q7, [sp, #96]
    stp x10, x9, [sp, #176]
    bl __lasm_scan_wide
    ldr x30, [sp, #208]
    add sp, sp, #224
    ret

__isoc99_vwscanf:
    sub sp, sp, #48
    ldp q0, q1, [x1]
    mov x2, x0
    mov x3, sp
    mov x0, xzr
    mov x1, xzr
    mov w4, wzr
    str x30, [sp, #32]
    stp q0, q1, [sp]
    bl __lasm_scan_wide
    ldr x30, [sp, #32]
    add sp, sp, #48
    ret

__isoc99_wscanf:
    sub sp, sp, #240
    mov x9, #-56
    mov x10, sp
    mov x8, x0
    movk x9, #65408, lsl #32
    add x10, x10, #128
    add x11, sp, #136
    stp x1, x2, [sp, #136]
    mov x0, xzr
    mov x1, xzr
    stp x3, x4, [sp, #152]
    add x3, sp, #192
    mov x2, x8
    stp x10, x9, [sp, #208]
    add x9, x11, #56
    add x10, sp, #240
    mov w4, wzr
    str x30, [sp, #224]
    stp x5, x6, [sp, #168]
    stp q0, q1, [sp]
    stp q2, q3, [sp, #32]
    stp q4, q5, [sp, #64]
    stp q6, q7, [sp, #96]
    str x9, [sp, #200]
    stp x7, x10, [sp, #184]
    bl __lasm_scan_wide
    ldr x30, [sp, #224]
    add sp, sp, #240
    ret

__isoc23_vswscanf:
    sub sp, sp, #48
    ldp q0, q1, [x2]
    mov x8, x1
    mov x1, x0
    mov x3, sp
    mov x0, xzr
    mov x2, x8
    mov w4, #1
    str x30, [sp, #32]
    stp q0, q1, [sp]
    bl __lasm_scan_wide
    ldr x30, [sp, #32]
    add sp, sp, #48
    ret

__isoc23_swscanf:
    sub sp, sp, #224
    mov x9, #-48
    mov x10, sp
    mov x8, x1
    movk x9, #65408, lsl #32
    add x10, x10, #128
    add x11, sp, #128
    mov x1, x0
    stp x2, x3, [sp, #128]
    add x3, sp, #176
    stp x4, x5, [sp, #144]
    mov x0, xzr
    mov x2, x8
    stp x10, x9, [sp, #192]
    add x9, x11, #48
    add x10, sp, #224
    mov w4, #1
    str x30, [sp, #208]
    stp x6, x7, [sp, #160]
    stp q0, q1, [sp]
    stp q2, q3, [sp, #32]
    stp q4, q5, [sp, #64]
    stp q6, q7, [sp, #96]
    stp x10, x9, [sp, #176]
    bl __lasm_scan_wide
    ldr x30, [sp, #208]
    add sp, sp, #224
    ret

__isoc23_vfwscanf:
    sub sp, sp, #48
    ldp q0, q1, [x2]
    mov x8, x1
    mov x3, sp
    mov x1, xzr
    mov x2, x8
    mov w4, #1
    str x30, [sp, #32]
    stp q0, q1, [sp]
    bl __lasm_scan_wide
    ldr x30, [sp, #32]
    add sp, sp, #48
    ret

__isoc23_fwscanf:
    sub sp, sp, #224
    mov x9, #-48
    mov x10, sp
    mov x8, x1
    movk x9, #65408, lsl #32
    add x10, x10, #128
    add x11, sp, #128
    stp x2, x3, [sp, #128]
    add x3, sp, #176
    mov x1, xzr
    stp x4, x5, [sp, #144]
    mov x2, x8
    mov w4, #1
    stp x10, x9, [sp, #192]
    add x9, x11, #48
    add x10, sp, #224
    str x30, [sp, #208]
    stp x6, x7, [sp, #160]
    stp q0, q1, [sp]
    stp q2, q3, [sp, #32]
    stp q4, q5, [sp, #64]
    stp q6, q7, [sp, #96]
    stp x10, x9, [sp, #176]
    bl __lasm_scan_wide
    ldr x30, [sp, #208]
    add sp, sp, #224
    ret

__isoc23_vwscanf:
    sub sp, sp, #48
    ldp q0, q1, [x1]
    mov x2, x0
    mov x3, sp
    mov x0, xzr
    mov x1, xzr
    mov w4, #1
    str x30, [sp, #32]
    stp q0, q1, [sp]
    bl __lasm_scan_wide
    ldr x30, [sp, #32]
    add sp, sp, #48
    ret

__isoc23_wscanf:
    sub sp, sp, #240
    mov x9, #-56
    mov x10, sp
    mov x8, x0
    movk x9, #65408, lsl #32
    add x10, x10, #128
    add x11, sp, #136
    stp x1, x2, [sp, #136]
    mov x0, xzr
    mov x1, xzr
    stp x3, x4, [sp, #152]
    add x3, sp, #192
    mov x2, x8
    stp x10, x9, [sp, #208]
    add x9, x11, #56
    add x10, sp, #240
    mov w4, #1
    str x30, [sp, #224]
    stp x5, x6, [sp, #168]
    stp q0, q1, [sp]
    stp q2, q3, [sp, #32]
    stp q4, q5, [sp, #64]
    stp q6, q7, [sp, #96]
    str x9, [sp, #200]
    stp x7, x10, [sp, #184]
    bl __lasm_scan_wide
    ldr x30, [sp, #224]
    add sp, sp, #240
    ret

__lasm_formats:
    .word 24, 4294967170, 127, 53, 4294966274, 1023, 113, 4294950914
    .word 16383
    .balign 4

mbrtowc:
    adrp x8, __lasm_wide_state
    add x8, x8, :lo12:__lasm_wide_state
    cmp x3, #0
    csel x8, x8, x3, eq
    cmp x1, #0
    adrp x9, .l364_0
    add x9, x9, :lo12:.l364_0
    csinc x11, x2, xzr, ne
    csel x12, x9, x1, eq
    csel x9, xzr, x0, eq
    cbz x11, .l364_1
    ldr w10, [x8, #4]
    cbz w10, .l364_2
    ldr w15, [x8]
    mov x16, xzr
.l364_3:
    sub w14, w10, #1
    mov w17, #6
    add w13, w10, w16
    add x18, x16, x14
    mov w14, #-6
    sub w13, w13, w11
    madd w14, w10, w17, w14
    add x0, x18, #1
    sub x11, x11, x16
    add x12, x12, x16
    mov w16, #55296
.l364_4:
    cbz x11, .l364_5
    ldrb w17, [x12]
    and w18, w17, #0xc0
    cmp w18, #128
    b.ne .l364_6
    ubfiz w18, w15, #6, #24
    and w1, w15, #0xff000000
    cmp w10, w15, lsr #24
    orr w18, w18, w1
    bfxil w18, w17, #0, #6
    and w17, w18, #0xffffff
    b.ne .l364_7
    and w1, w10, #0xff
    lsl w15, w17, w14
    cmp w1, #3
    b.eq .l364_8
    cmp w1, #2
    b.ne .l364_7
    cmp w15, #2048
    b.lo .l364_6
    and w15, w15, #0xfffff800
    cmp w15, w16
    b.ne .l364_7
    b .l364_6
.l364_8:
    sub w15, w15, #272, lsl #12
    cmn w15, #256, lsl #12
    b.lo .l364_6
.l364_7:
    sub w10, w10, #1
    sub w14, w14, #6
    sub x11, x11, #1
    add x12, x12, #1
    mov w15, w18
    cbnz w10, .l364_4
    str xzr, [x8]
    cbz x9, .l364_9
    str w17, [x9]
    ret
.l364_1:
    mov x0, #-2
.l364_9:
    ret
.l364_2:
    ldrsb w10, [x12]
    and w13, w10, #0xff
    tbnz w10, #31, .l364_10
    cbz x9, .l364_11
    str w13, [x9]
.l364_11:
    cmp w13, #0
    cset w0, ne
    ret
.l364_5:
    mov x0, #-2
    stp w15, w13, [x8]
    ret
.l364_10:
    cmp w13, #194
    b.hs .l364_12
.l364_6:
    str xzr, [x8]
    adrp x8, __lasm_errno
    mov w9, #84
    mov x0, #-1
    str w9, [x8, :lo12:__lasm_errno]
    ret
.l364_12:
    cmp w13, #224
    b.hs .l364_13
    mov w10, #1
    b .l364_14
.l364_13:
    cmp w13, #240
    b.hs .l364_15
    mov w10, #2
    b .l364_14
.l364_15:
    cmp w13, #244
    b.hi .l364_6
    mov w10, #3
.l364_14:
    mov w14, #63
    mov w16, #1
    lsr w14, w14, w10
    and w13, w14, w13
    orr w15, w13, w10, lsl #24
    b .l364_3
    .section .rodata
.l364_0:
    .zero 1
    .balign 4

wcrtomb:
    cbz x0, .l365_0
    cmp w1, #127
    b.hi .l365_1
    strb w1, [x0]
.l365_0:
    mov w8, #1
.l365_2:
    mov x0, x8
    ret
.l365_1:
    lsr w8, w1, #16
    cmp w8, #16
    b.hi .l365_3
    and w8, w1, #0x1ff800
    mov w9, #55296
    cmp w8, w9
    b.eq .l365_3
    cmp w1, #16, lsl #12
    mov w8, #2
    cinc w8, w8, hs
    cmp w1, #2048
    csinc w9, w8, wzr, hs
    add w8, w9, w9, lsl #1
    lsl w10, w8, #1
    mov w8, #32640
    lsr w8, w8, w9
    lsr w11, w1, w10
    sub w10, w10, #6
    orr w8, w11, w8
    strb w8, [x0], #1
    add w8, w9, #1
.l365_4:
    lsr w11, w1, w10
    mov w12, #128
    subs x9, x9, #1
    sub w10, w10, #6
    bfxil w12, w11, #0, #6
    strb w12, [x0], #1
    b.ne .l365_4
    b .l365_2
.l365_3:
    adrp x8, __lasm_errno
    mov w9, #84
    str w9, [x8, :lo12:__lasm_errno]
    mov x8, #-1
    b .l365_2

mbrlen:
    mov x3, x2
    mov x2, x1
    mov x1, x0
    mov x0, xzr
    b mbrtowc

mbsinit:
    cbz x0, .l367_0
    ldr w8, [x0, #4]
    cmp w8, #0
    cset w0, eq
    ret
.l367_0:
    mov w0, #1
    ret

__ctype_get_mb_cur_max:
    mov w0, #4
    ret

mbtowc:
    stp x30, xzr, [sp, #-16]!
    cbz x1, .l369_0
    add x3, sp, #8
    bl mbrtowc
    cmp x0, #0
    csinv x0, x0, xzr, ge
    b .l369_1
.l369_0:
    mov w0, wzr
.l369_1:
    ldr x30, [sp], #16
    ret

mblen:
    stp x30, xzr, [sp, #-16]!
    cbz x0, .l370_0
    mov x2, x1
    mov x1, x0
    add x3, sp, #8
    mov x0, xzr
    bl mbrtowc
    cmp x0, #0
    csinv x0, x0, xzr, ge
.l370_0:
    ldr x30, [sp], #16
    ret

wctomb:
    cbz x0, .l371_0
    str x30, [sp, #-16]!
    bl wcrtomb
    ldr x30, [sp], #16
.l371_0:
    ret

mbsnrtowcs:
    sub sp, sp, #80
    stp x22, x21, [sp, #48]
    ldr x21, [x1]
    cmp x2, #0
    stp x30, x25, [sp, #16]
    mov x22, x0
    add x8, x21, x2
    stp x20, x19, [sp, #64]
    mov x19, x1
    csinv x25, x8, xzr, ge
    cmp x3, #0
    mov x20, xzr
    ccmp x0, #0, #4, eq
    stp x24, x23, [sp, #32]
    b.ne .l372_0
    cmp x21, x25
    b.hs .l372_0
    mov x23, x4
    mov x24, x3
    mov x20, xzr
.l372_1:
    sub x2, x25, x21
    add x0, sp, #12
    mov x1, x21
    mov x3, x23
    bl mbrtowc
    cmn x0, #2
    b.eq .l372_2
    tbnz x0, #63, .l372_3
    cbz x22, .l372_4
    ldr w8, [sp, #12]
    str w8, [x22, x20, lsl #2]
    cbnz x0, .l372_5
    b .l372_6
.l372_4:
    cbz x0, .l372_7
.l372_5:
    add x20, x20, #1
    add x21, x21, x0
    cmp x20, x24
    ccmp x22, #0, #4, hs
    b.ne .l372_0
    cmp x21, x25
    b.lo .l372_1
    b .l372_0
.l372_2:
    mov x21, x25
.l372_0:
    cbz x22, .l372_7
.l372_8:
    str x21, [x19]
.l372_7:
    mov x0, x20
    ldp x20, x19, [sp, #64]
    ldp x22, x21, [sp, #48]
    ldp x24, x23, [sp, #32]
    ldp x30, x25, [sp, #16]
    add sp, sp, #80
    ret
.l372_3:
    mov x20, #-1
    cbnz x22, .l372_8
    b .l372_7
.l372_6:
    mov x21, xzr
    b .l372_8

mbsrtowcs:
    mov x8, x2
    adrp x9, __lasm_text_state
    add x9, x9, :lo12:__lasm_text_state
    cmp x3, #0
    mov x2, #-1
    csel x4, x9, x3, eq
    mov x3, x8
    b mbsnrtowcs

mbstowcs:
    sub sp, sp, #32
    stp x30, x1, [sp, #16]
    mov x3, x2
    add x1, sp, #24
    add x4, sp, #8
    mov x2, #-1
    str xzr, [sp, #8]
    bl mbsnrtowcs
    ldr x30, [sp, #16]
    add sp, sp, #32
    ret

wcsnrtombs:
    sub sp, sp, #80
    stp x24, x23, [sp, #32]
    ldr x24, [x1]
    stp x22, x21, [sp, #48]
    mov x21, x0
    stp x20, x19, [sp, #64]
    mov x19, x1
    stp x30, x25, [sp, #16]
    cbz x2, .l375_0
    mov x22, x3
    mov x23, x2
    mov x20, xzr
    add x25, sp, #12
.l375_1:
    ldr w1, [x24]
    add x0, sp, #12
    bl wcrtomb
    tbnz x0, #63, .l375_2
    add x8, x0, x20
    cbz x21, .l375_3
    cmp x8, x22
    b.hi .l375_4
.l375_3:
    cbz x21, .l375_5
    cbz x0, .l375_5
    mov x9, xzr
    add x10, x21, x20
.l375_6:
    ldrb w11, [x25, x9]
    strb w11, [x10, x9]
    add x9, x9, #1
    cmp x9, x0
    b.lt .l375_6
.l375_5:
    ldr w9, [x24]
    cbz w9, .l375_7
    sub x23, x23, #1
    add x24, x24, #4
    mov x20, x8
    cbnz x23, .l375_1
    b .l375_8
.l375_0:
    mov x8, xzr
.l375_8:
    mov x20, x8
    cbnz x21, .l375_4
    b .l375_9
.l375_2:
    mov x20, #-1
    cbnz x21, .l375_4
    b .l375_9
.l375_7:
    cbz x21, .l375_9
    mov x24, xzr
.l375_4:
    str x24, [x19]
.l375_9:
    mov x0, x20
    ldp x20, x19, [sp, #64]
    ldp x22, x21, [sp, #48]
    ldp x24, x23, [sp, #32]
    ldp x30, x25, [sp, #16]
    add sp, sp, #80
    ret

wcsrtombs:
    mov x3, x2
    mov x2, #-1
    b wcsnrtombs

wcstombs:
    stp x30, x1, [sp, #-16]!
    mov x3, x2
    add x1, sp, #8
    mov x2, #-1
    bl wcsnrtombs
    ldr x30, [sp], #16
    ret

btowc:
    cmp w0, #128
    csinv w0, w0, wzr, lo
    ret

wctob:
    cmp w0, #128
    csinv w0, w0, wzr, lo
    ret

__mbstowcs_chk:
    sub sp, sp, #32
    stp x30, x1, [sp, #16]
    mov x3, x2
    add x1, sp, #24
    add x4, sp, #8
    mov x2, #-1
    str xzr, [sp, #8]
    bl mbsnrtowcs
    ldr x30, [sp, #16]
    add sp, sp, #32
    ret

__wcstombs_chk:
    stp x30, x1, [sp, #-16]!
    mov x3, x2
    add x1, sp, #8
    mov x2, #-1
    bl wcsnrtombs
    ldr x30, [sp], #16
    ret

wcslen:
    mov x8, xzr
.l382_0:
    ldr w9, [x0, x8, lsl #2]
    add x8, x8, #1
    cbnz w9, .l382_0
    sub x0, x8, #1
    ret

wcsnlen:
    cbz x1, .l383_0
    mov x8, x0
    mov x0, xzr
.l383_1:
    ldr w9, [x8, x0, lsl #2]
    cbz w9, .l383_2
    add x0, x0, #1
    cmp x1, x0
    b.ne .l383_1
    mov x0, x1
.l383_2:
    ret
.l383_0:
    mov x0, xzr
    ret

wmemcpy:
    lsl x2, x2, #2
    b memcpy

wmemmove:
    lsl x2, x2, #2
    b memmove

wmemset:
    cbz x2, .l386_0
    mov x8, x0
.l386_1:
    subs x2, x2, #1
    str w1, [x8], #4
    b.ne .l386_1
.l386_0:
    ret

wmemchr:
    cbz x2, .l387_0
.l387_1:
    ldr w8, [x0]
    cmp w8, w1
    b.eq .l387_2
    subs x2, x2, #1
    add x0, x0, #4
    b.ne .l387_1
.l387_0:
    mov x0, xzr
.l387_2:
    ret

wmemcmp:
    cbz x2, .l388_0
.l388_1:
    ldr w8, [x0]
    ldr w9, [x1]
    cmp w8, w9
    b.ne .l388_2
    subs x2, x2, #1
    add x0, x0, #4
    add x1, x1, #4
    b.ne .l388_1
.l388_0:
    mov w0, wzr
    ret
.l388_2:
    mov w8, #-1
    cneg w0, w8, hs
    ret

wcpcpy:
    ldr w8, [x1]
    str w8, [x0]
    cbz w8, .l389_0
    add x8, x1, #4
.l389_1:
    ldr w9, [x8], #4
    str w9, [x0, #4]!
    cbnz w9, .l389_1
.l389_0:
    ret

wcscpy:
    ldr w8, [x1]
    str w8, [x0]
    cbz w8, .l390_0
    add x8, x1, #4
    add x9, x0, #4
.l390_1:
    ldr w10, [x8], #4
    str w10, [x9], #4
    cbnz w10, .l390_1
.l390_0:
    ret

wcsncpy:
    mov x8, xzr
    cbz x2, .l391_0
.l391_1:
    ldr w9, [x1, x8, lsl #2]
    cbz w9, .l391_0
    str w9, [x0, x8, lsl #2]
    add x8, x8, #1
    cmp x2, x8
    b.ne .l391_1
    b .l391_2
.l391_0:
    subs x9, x2, x8
    b.ls .l391_2
    add x8, x0, x8, lsl #2
.l391_3:
    subs x9, x9, #1
    str wzr, [x8], #4
    b.ne .l391_3
.l391_2:
    ret

wcscat:
    mov x8, x0
.l392_0:
    ldr w9, [x8], #4
    cbnz w9, .l392_0
    ldr w9, [x1]
    stur w9, [x8, #-4]
    cbz w9, .l392_1
    add x9, x1, #4
.l392_2:
    ldr w10, [x9], #4
    str w10, [x8], #4
    cbnz w10, .l392_2
.l392_1:
    ret

wcsncat:
    stp x30, x21, [sp, #-32]!
    stp x20, x19, [sp, #16]
    mov x19, x0
    sub x20, x0, #4
.l393_0:
    ldr w8, [x20, #4]!
    cbnz w8, .l393_0
    mov x21, xzr
    cbz x2, .l393_1
.l393_2:
    ldr w8, [x1, x21, lsl #2]
    cbz w8, .l393_1
    add x21, x21, #1
    cmp x2, x21
    b.ne .l393_2
    mov x21, x2
.l393_1:
    lsl x2, x21, #2
    mov x0, x20
    bl memcpy
    mov x0, x19
    str wzr, [x20, x21, lsl #2]
    ldp x20, x19, [sp, #16]
    ldp x30, x21, [sp], #32
    ret

wcsncmp:
    cbz x2, .l394_0
    sub x9, x2, #1
.l394_1:
    ldr w11, [x0]
    ldr w8, [x1]
    cmp w11, w8
    b.ne .l394_2
    mov w8, wzr
    cbz w11, .l394_3
    mov x10, x9
    add x0, x0, #4
    add x1, x1, #4
    sub x9, x9, #1
    cbnz x10, .l394_1
    b .l394_3
.l394_0:
    mov w8, wzr
    b .l394_3
.l394_2:
    mov w8, #-1
    cneg w8, w8, hs
.l394_3:
    mov w0, w8
    ret

wcscmp:
    mov x9, xzr
.l395_0:
    ldr w10, [x0, x9, lsl #2]
    ldr w8, [x1, x9, lsl #2]
    cmp w10, w8
    b.ne .l395_1
    mov w8, wzr
    cbz w10, .l395_2
    cmn x9, #2
    add x9, x9, #1
    b.ne .l395_0
    b .l395_2
.l395_1:
    mov w8, #-1
    cneg w8, w8, hs
.l395_2:
    mov w0, w8
    ret

wcschr:
    ldr w8, [x0]
.l396_0:
    cmp w8, w1
    b.eq .l396_1
    cbz w8, .l396_2
    ldr w8, [x0, #4]!
    b .l396_0
.l396_2:
    mov x0, xzr
.l396_1:
    ret

wcsrchr:
    mov x8, x0
    mov x0, xzr
    mov x9, x8
.l397_0:
    ldr w10, [x9], #4
    cmp w10, w1
    csel x0, x8, x0, eq
    mov x8, x9
    cbnz w10, .l397_0
    ret

wcsspn:
    ldr w9, [x0]
    cbz w9, .l398_0
    ldr w10, [x1], #4
    mov x8, xzr
.l398_1:
    cmp w10, w9
    b.eq .l398_2
    mov x11, x1
    mov w12, w10
.l398_3:
    cbz w12, .l398_4
    ldr w12, [x11], #4
    cmp w12, w9
    b.ne .l398_3
.l398_2:
    add x8, x8, #1
    ldr w9, [x0, x8, lsl #2]
    cbnz w9, .l398_1
    b .l398_4
.l398_0:
    mov x8, xzr
.l398_4:
    mov x0, x8
    ret

wcscspn:
    ldr w9, [x0]
    cbz w9, .l399_0
    ldr w10, [x1], #4
    mov x8, xzr
.l399_1:
    cmp w10, w9
    b.eq .l399_2
    mov x11, x1
    mov w12, w10
.l399_3:
    cbz w12, .l399_4
    ldr w12, [x11], #4
    cmp w12, w9
    b.ne .l399_3
    b .l399_2
.l399_4:
    add x8, x8, #1
    ldr w9, [x0, x8, lsl #2]
    cbnz w9, .l399_1
    b .l399_2
.l399_0:
    mov x8, xzr
.l399_2:
    mov x0, x8
    ret

wcspbrk:
    ldr w9, [x0]
    cbz w9, .l400_0
    ldr w10, [x1], #4
    mov x8, xzr
.l400_1:
    cmp w10, w9
    b.eq .l400_2
    mov x11, x1
    mov w12, w10
.l400_3:
    cbz w12, .l400_4
    ldr w12, [x11], #4
    cmp w12, w9
    b.ne .l400_3
    b .l400_2
.l400_4:
    add x8, x8, #1
    ldr w9, [x0, x8, lsl #2]
    cbnz w9, .l400_1
    b .l400_2
.l400_0:
    mov x8, xzr
.l400_2:
    add x8, x0, x8, lsl #2
    ldr w9, [x8]
    cmp w9, #0
    csel x0, xzr, x8, eq
    ret

wcsstr:
    mov x8, xzr
.l401_0:
    ldr w9, [x1, x8, lsl #2]
    add x8, x8, #1
    cbnz w9, .l401_0
    cmp x8, #1
    b.ne .l401_1
.l401_2:
    ret
.l401_1:
    sub x8, x8, #2
.l401_3:
    mov x9, xzr
.l401_4:
    ldr w10, [x0, x9, lsl #2]
    ldr w11, [x1, x9, lsl #2]
    cmp w10, w11
    b.ne .l401_5
    cbz w10, .l401_2
    cmp x8, x9
    add x9, x9, #1
    b.ne .l401_4
    b .l401_2
.l401_5:
    ldr w9, [x0]
    cbz w9, .l401_6
    add x0, x0, #4
    b .l401_3
.l401_6:
    mov x0, xzr
    ret

wcstok:
    cbnz x0, .l402_0
    ldr x0, [x2]
    cbz x0, .l402_1
.l402_0:
    ldr w8, [x0]
    cbz w8, .l402_2
    ldr w9, [x1]
    mov x10, xzr
.l402_3:
    cmp w9, w8
    b.eq .l402_4
    mov w11, #4
    mov w12, w9
.l402_5:
    cbz w12, .l402_6
    ldr w12, [x1, x11]
    add x11, x11, #4
    cmp w12, w8
    b.ne .l402_5
.l402_4:
    add x10, x10, #1
    ldr w8, [x0, x10, lsl #2]
    cbnz w8, .l402_3
.l402_2:
    mov x0, xzr
    str xzr, [x2]
    ret
.l402_6:
    add x0, x0, x10, lsl #2
    ldr w10, [x1], #4
    mov x9, xzr
.l402_7:
    cmp w10, w8
    b.eq .l402_8
    mov x11, x1
    mov w12, w10
.l402_9:
    cbz w12, .l402_10
    ldr w12, [x11], #4
    cmp w12, w8
    b.ne .l402_9
    b .l402_8
.l402_10:
    add x9, x9, #1
    ldr w8, [x0, x9, lsl #2]
    cbnz w8, .l402_7
.l402_8:
    add x8, x0, x9, lsl #2
    ldr w9, [x8]
    str wzr, [x8], #4
    cmp w9, #0
    csel x8, xzr, x8, eq
    str x8, [x2]
.l402_1:
    ret

wcsdup:
    str x30, [sp, #-32]!
    stp x20, x19, [sp, #16]
    mov x19, x0
    mov x20, xzr
.l403_0:
    ldr w8, [x19, x20]
    add x20, x20, #4
    cbnz w8, .l403_0
    mov x0, x20
    bl malloc
    cbz x0, .l403_1
    mov x1, x19
    mov x2, x20
    ldp x20, x19, [sp, #16]
    ldr x30, [sp], #32
    b memcpy
.l403_1:
    ldp x20, x19, [sp, #16]
    ldr x30, [sp], #32
    ret

__lasm_in_class:
    adrp x8, __lasm_utf8
    ldr w9, [x8, :lo12:__lasm_utf8]
    mov w8, wzr
    cbz w9, .l404_0
    cmp w2, #1
    b.lt .l404_0
    mov w8, wzr
.l404_1:
    adds w9, w8, w2
    cinc w9, w9, lt
    asr w9, w9, #1
    ldr w10, [x1, w9, sxtw #2]
    cmp w10, w0
    csel w2, w9, w2, hi
    csinc w8, w8, w9, hi
    cmp w8, w2
    b.lt .l404_1
    and w8, w8, #0x1
.l404_0:
    mov w0, w8
    ret

__lasm_other_case:
    adrp x8, __lasm_utf8
    ldr w8, [x8, :lo12:__lasm_utf8]
    cbz w8, .l405_0
    cmp w2, #1
    b.lt .l405_1
    mov w8, wzr
    mov w9, #1
    mov w10, w2
.l405_2:
    adds w11, w10, w8
    cinc w11, w11, lt
    asr w11, w11, #1
    orr w12, w9, w11, lsl #2
    ldr w12, [x1, w12, sxtw #2]
    cmp w12, w0
    csinc w8, w8, w11, hs
    csel w10, w10, w11, lo
    cmp w8, w10
    b.lt .l405_2
    b .l405_3
.l405_1:
    mov w8, wzr
.l405_3:
    cmp w8, w2
    b.ge .l405_0
    lsl w8, w8, #2
    add x8, x1, w8, sxtw #2
    ldr w9, [x8]
    subs w9, w0, w9
    b.lo .l405_0
    ldr w10, [x8, #8]
    udiv w11, w9, w10
    msub w9, w11, w10, w9
    cbz w9, .l405_4
.l405_0:
    ret
.l405_4:
    ldr w8, [x8, #12]
    add w0, w8, w0
    ret

towlower:
    cmp w0, #128
    b.lo .l406_0
    adrp x1, __lasm_to_lower
    add x1, x1, :lo12:__lasm_to_lower
    mov w2, #182
    b __lasm_other_case
.l406_0:
    sub w8, w0, #91
    cmn w8, #26
    b.lo .l406_1
    adrp x8, __lasm_alphabet
    mov w9, #305
    ldr w8, [x8, :lo12:__lasm_alphabet]
    cmp w8, #1
    mov w8, #73
    ccmp w0, w8, #0, eq
    orr w8, w0, #0x20
    csel w0, w9, w8, eq
.l406_1:
    ret

towupper:
    cmp w0, #128
    b.lo .l407_0
    adrp x1, __lasm_to_upper
    add x1, x1, :lo12:__lasm_to_upper
    mov w2, #200
    b __lasm_other_case
.l407_0:
    sub w8, w0, #123
    cmn w8, #26
    b.lo .l407_1
    adrp x8, __lasm_alphabet
    sub w9, w0, #32
    ldr w8, [x8, :lo12:__lasm_alphabet]
    cmp w8, #1
    mov w8, #105
    ccmp w0, w8, #0, eq
    mov w8, #304
    csel w0, w8, w9, eq
.l407_1:
    ret

iswupper:
    cmp w0, #127
    b.hi .l408_0
    sub w8, w0, #65
    cmp w8, #26
    cset w0, lo
    ret
.l408_0:
    adrp x1, __lasm_wide_upper
    add x1, x1, :lo12:__lasm_wide_upper
    mov w2, #1308
    b __lasm_in_class

iswlower:
    cmp w0, #127
    b.hi .l409_0
    sub w8, w0, #97
    cmp w8, #26
    cset w0, lo
    ret
.l409_0:
    adrp x1, __lasm_wide_lower
    add x1, x1, :lo12:__lasm_wide_lower
    mov w2, #1342
    b __lasm_in_class

iswdigit:
    sub w8, w0, #48
    cmp w8, #10
    cset w0, lo
    ret

iswalpha:
    cmp w0, #127
    b.hi .l411_0
    orr w8, w0, #0x20
    sub w8, w8, #97
    cmp w8, #26
    cset w0, lo
    ret
.l411_0:
    adrp x1, __lasm_wide_alpha
    add x1, x1, :lo12:__lasm_wide_alpha
    mov w2, #1544
    b __lasm_in_class

iswalnum:
    sub w8, w0, #58
    cmn w8, #11
    b.hi .l412_0
    cmp w0, #127
    b.hi .l412_1
    orr w8, w0, #0x20
    sub w8, w8, #97
    cmp w8, #26
    cset w0, lo
    ret
.l412_0:
    mov w0, #1
    ret
.l412_1:
    adrp x1, __lasm_wide_alpha
    add x1, x1, :lo12:__lasm_wide_alpha
    mov w2, #1544
    b __lasm_in_class

iswxdigit:
    sub w8, w0, #48
    orr w9, w0, #0x20
    sub w9, w9, #97
    cmp w8, #10
    ccmp w9, #6, #0, hs
    cset w0, lo
    ret

iswspace:
    cmp w0, #128
    b.lo .l414_0
    adrp x8, __lasm_utf8
    ldr w8, [x8, :lo12:__lasm_utf8]
    cbz w8, .l414_0
    mov w8, #5760
    cmp w0, w8
    b.eq .l414_1
    mov w8, #8199
    cmp w0, w8
    b.eq .l414_2
    sub w8, w0, #2, lsl #12
    cmp w8, #11
    b.hs .l414_2
.l414_1:
    mov w8, #1
    b .l414_3
.l414_0:
    sub w8, w0, #9
    cmp w0, #32
    ccmp w8, #5, #0, ne
    cset w8, lo
.l414_3:
    mov w0, w8
    ret
.l414_2:
    mov w8, #-8232
    add w9, w0, w8
    mov w8, #1
    cmp w9, #55
    b.hi .l414_4
    mov w10, #1
    lsl x9, x10, x9
    mov x10, #3
    movk x10, #128, lsl #48
    tst x9, x10
    b.ne .l414_3
.l414_4:
    cmp w0, #3, lsl #12
    b.eq .l414_3
    adrp x8, __lasm_alphabet
    mov w9, #4961
    ldr w8, [x8, :lo12:__lasm_alphabet]
    cmp w0, w9
    ccmp w8, #2, #0, eq
    cset w8, eq
    b .l414_3

iswblank:
    stp x30, x19, [sp, #-16]!
    mov w19, w0
    cmp w0, #127
    b.hi .l415_0
    cmp w19, #32
    ccmp w19, #9, #4, ne
    cset w0, eq
    b .l415_1
.l415_0:
    mov w0, w19
    bl iswspace
    lsr w8, w19, #1
    mov w9, #4961
    cmp w19, w9
    mov w9, #4116
    ccmp w9, w8, #4, ne
    ccmp w0, #0, #4, ne
    cset w0, ne
.l415_1:
    ldp x30, x19, [sp], #16
    ret

iswcntrl:
    cmp w0, #32
    mov w8, #1
    b.lo .l416_0
    cmp w0, #127
    b.eq .l416_0
    adrp x8, __lasm_utf8
    and w9, w0, #0xffffffe0
    lsr w10, w0, #1
    ldr w8, [x8, :lo12:__lasm_utf8]
    cmp w9, #128
    mov w9, #4116
    ccmp w9, w10, #4, ne
    cset w9, eq
    cmp w8, #0
    csel w8, wzr, w9, eq
.l416_0:
    mov w0, w8
    ret

iswgraph:
    cmp w0, #127
    b.hi .l417_0
    sub w8, w0, #33
    cmp w8, #94
    cset w0, lo
    ret
.l417_0:
    adrp x1, __lasm_wide_graph
    add x1, x1, :lo12:__lasm_wide_graph
    mov w2, #1426
    b __lasm_in_class

iswprint:
    stp x30, x19, [sp, #-16]!
    mov w19, w0
    cmp w0, #127
    b.hi .l418_0
    sub w8, w19, #32
    cmp w8, #95
    cset w0, lo
    b .l418_1
.l418_0:
    adrp x1, __lasm_wide_graph
    add x1, x1, :lo12:__lasm_wide_graph
    mov w0, w19
    mov w2, #1426
    bl __lasm_in_class
    cbz w0, .l418_2
    mov w0, #1
.l418_1:
    ldp x30, x19, [sp], #16
    ret
.l418_2:
    mov w0, w19
    ldp x30, x19, [sp], #16
    b iswblank

iswpunct:
    stp x30, x19, [sp, #-16]!
    mov w19, w0
    cmp w0, #127
    b.hi .l419_0
    sub w8, w19, #33
    cmp w8, #94
    cset w0, lo
    cbnz w0, .l419_1
    b .l419_2
.l419_0:
    adrp x1, __lasm_wide_graph
    add x1, x1, :lo12:__lasm_wide_graph
    mov w0, w19
    mov w2, #1426
    bl __lasm_in_class
    cbz w0, .l419_2
.l419_1:
    mov w0, w19
    bl iswalnum
    eor w0, w0, #0x1
.l419_2:
    ldp x30, x19, [sp], #16
    ret

wcwidth:
    stp x30, x19, [sp, #-16]!
    mov w19, w0
    cmp w0, #127
    b.hi .l420_0
    sub w8, w19, #32
    cmp w19, #0
    csetm w9, ne
    cmp w8, #95
    csinc w0, w9, wzr, hs
    b .l420_1
.l420_0:
    adrp x1, __lasm_wide_none
    add x1, x1, :lo12:__lasm_wide_none
    mov w0, w19
    mov w2, #712
    bl __lasm_in_class
    cbz w0, .l420_2
    mov w0, wzr
    b .l420_1
.l420_2:
    adrp x1, __lasm_wide_double
    add x1, x1, :lo12:__lasm_wide_double
    mov w0, w19
    mov w2, #254
    bl __lasm_in_class
    cbz w0, .l420_3
    mov w0, #2
    b .l420_1
.l420_3:
    mov w0, w19
    bl iswprint
    mov w8, #-1
    cmp w0, #0
    cneg w0, w8, ne
.l420_1:
    ldp x30, x19, [sp], #16
    ret

wcswidth:
    stp x30, x21, [sp, #-32]!
    stp x20, x19, [sp, #16]
    cbz x1, .l421_0
    mov x20, x1
    mov x21, x0
    mov w19, wzr
.l421_1:
    ldr w0, [x21]
    cbz w0, .l421_2
    bl wcwidth
    tbnz w0, #31, .l421_3
    sub x20, x20, #1
    add w19, w0, w19
    add x21, x21, #4
    cbnz x20, .l421_1
    b .l421_2
.l421_0:
    mov w19, wzr
    b .l421_2
.l421_3:
    mov w19, #-1
.l421_2:
    mov w0, w19
    ldp x20, x19, [sp, #16]
    ldp x30, x21, [sp], #32
    ret

wctype:
    stp x30, x21, [sp, #-32]!
    stp x20, x19, [sp, #16]
    mov x20, x0
    adrp x21, __lasm_class_names
    add x21, x21, :lo12:__lasm_class_names
    mov w19, #1
.l422_0:
    mov x0, x20
    mov x1, x21
    bl strcmp
    cbz w0, .l422_1
    add x19, x19, #1
    add x21, x21, #8
    cmp x19, #13
    b.ne .l422_0
    mov x19, xzr
.l422_1:
    mov x0, x19
    ldp x20, x19, [sp, #16]
    ldp x30, x21, [sp], #32
    ret

iswctype:
    cmp x1, #6
    mov w8, wzr
    b.gt .l423_0
    cmp x1, #3
    b.gt .l423_1
    cmp x1, #1
    b.eq .l423_2
    cmp x1, #2
    b.eq .l423_3
    cmp x1, #3
    b.ne .l423_4
    b iswblank
.l423_0:
    cmp x1, #9
    b.gt .l423_5
    cmp x1, #7
    b.eq .l423_6
    cmp x1, #8
    b.eq .l423_7
    cmp x1, #9
    b.ne .l423_4
    b iswpunct
.l423_1:
    cmp x1, #4
    b.eq .l423_8
    cmp x1, #5
    b.eq .l423_9
    cmp x1, #6
    b.ne .l423_4
    cmp w0, #127
    b.hi .l423_10
    sub w8, w0, #33
    cmp w8, #94
    b .l423_11
.l423_5:
    cmp x1, #10
    b.eq .l423_12
    cmp x1, #11
    b.eq .l423_13
    cmp x1, #12
    b.ne .l423_4
    sub w8, w0, #48
    orr w9, w0, #0x20
    sub w9, w9, #97
    cmp w8, #10
    ccmp w9, #6, #0, hs
    b .l423_11
.l423_2:
    b iswalnum
.l423_6:
    cmp w0, #127
    b.hi .l423_14
    sub w8, w0, #97
    b .l423_15
.l423_8:
    cmp w0, #32
    mov w8, #1
    b.lo .l423_4
    cmp w0, #127
    b.eq .l423_4
    adrp x8, __lasm_utf8
    ldr w8, [x8, :lo12:__lasm_utf8]
    cbz w8, .l423_4
    and w8, w0, #0xffffffe0
    lsr w9, w0, #1
    cmp w8, #128
    mov w8, #4116
    ccmp w8, w9, #4, ne
    cset w8, eq
    b .l423_4
.l423_12:
    b iswspace
.l423_3:
    cmp w0, #127
    b.hi .l423_16
    orr w8, w0, #0x20
    sub w8, w8, #97
    b .l423_15
.l423_7:
    b iswprint
.l423_9:
    sub w8, w0, #48
    cmp w8, #10
    b .l423_11
.l423_13:
    cmp w0, #127
    b.hi .l423_17
    sub w8, w0, #65
.l423_15:
    cmp w8, #26
.l423_11:
    cset w8, lo
.l423_4:
    mov w0, w8
    ret
.l423_10:
    adrp x1, __lasm_wide_graph
    add x1, x1, :lo12:__lasm_wide_graph
    mov w2, #1426
    b __lasm_in_class
.l423_14:
    adrp x1, __lasm_wide_lower
    add x1, x1, :lo12:__lasm_wide_lower
    mov w2, #1342
    b __lasm_in_class
.l423_16:
    adrp x1, __lasm_wide_alpha
    add x1, x1, :lo12:__lasm_wide_alpha
    mov w2, #1544
    b __lasm_in_class
.l423_17:
    adrp x1, __lasm_wide_upper
    add x1, x1, :lo12:__lasm_wide_upper
    mov w2, #1308
    b __lasm_in_class

wctrans:
    stp x30, x19, [sp, #-16]!
    adrp x1, .l424_0
    add x1, x1, :lo12:.l424_0
    mov x19, x0
    bl strcmp
    cbz w0, .l424_1
    adrp x1, .l424_2
    add x1, x1, :lo12:.l424_2
    mov x0, x19
    bl strcmp
    cmp w0, #0
    cset w8, eq
    ubfiz x0, x8, #1, #32
    b .l424_3
.l424_1:
    mov w0, #1
.l424_3:
    ldp x30, x19, [sp], #16
    ret
    .section .rodata
.l424_0:
    .asciz "tolower"
.l424_2:
    .asciz "toupper"
    .balign 4

towctrans:
    cmp x1, #2
    b.eq .l425_0
    cmp x1, #1
    b.ne .l425_1
    b towlower
.l425_0:
    b towupper
.l425_1:
    ret

wcscasecmp:
    stp x30, x21, [sp, #-32]!
    stp x20, x19, [sp, #16]
    mov x20, x0
    ldr w0, [x0]
    mov x21, x1
    bl towlower
    ldr w8, [x21]
    mov w19, w0
    mov w0, w8
    bl towlower
    cmp w19, w0
    b.ne .l426_0
    add x20, x20, #4
    add x21, x21, #4
.l426_1:
    cbz w19, .l426_2
    ldr w0, [x20], #4
    bl towlower
    ldr w8, [x21], #4
    mov w19, w0
    mov w0, w8
    bl towlower
    cmp w19, w0
    b.eq .l426_1
.l426_0:
    cmp w19, w0
    mov w8, #-1
    cneg w0, w8, hs
    b .l426_3
.l426_2:
    mov w0, wzr
.l426_3:
    ldp x20, x19, [sp, #16]
    ldp x30, x21, [sp], #32
    ret

wcstol:
    stp x29, x30, [sp, #-96]!
    stp x28, x27, [sp, #16]
    mov x29, sp
    stp x26, x25, [sp, #32]
    stp x24, x23, [sp, #48]
    stp x22, x21, [sp, #64]
    stp x20, x19, [sp, #80]
    sub sp, sp, #16
    mov x28, #107
    mov w21, w2
    mov x19, x1
    mov x20, x0
    mov x22, xzr
    mov x24, xzr
    mov x25, xzr
    adrp x26, __lasm_rules+8
    mov w27, #1
    movk x28, #128, lsl #48
.l427_0:
    ldr w23, [x20, x25, lsl #2]
    cmp w23, #127
    b.hi .l427_1
    sub w8, w23, #58
    cmn w8, #11
    b.hi .l427_2
    orr w8, w23, #0x20
    sub w8, w8, #123
    cmn w8, #27
    b.hi .l427_2
.l427_1:
    mov w0, w23
    bl iswspace
    cbnz w0, .l427_2
    sub w8, w23, #40
    cmp w8, #55
    b.hi .l427_3
    lsl x8, x27, x8
    tst x8, x28
    b.eq .l427_3
.l427_2:
    mov x0, x22
.l427_4:
    add x25, x25, #1
    mov x22, x0
    b .l427_0
.l427_3:
    cbnz x22, .l427_5
    stur wzr, [x29, #-4]
    cbz w23, .l427_5
    ldr x8, [x26, :lo12:__lasm_rules+8]
    cbz x8, .l427_5
    ldr w9, [x8, #8]
    sub x0, x29, #4
    mov w2, #8
    mov x3, xzr
    add x1, x8, x9
    bl mbrtowc
    ldur w8, [x29, #-4]
    cmp w8, w23
    b.ne .l427_5
    cbz x0, .l427_5
    adds x24, x25, #1
    b.lo .l427_4
    add x8, x0, x25
    mov x9, sp
    add x8, x8, #16
    and x8, x8, #0xfffffffffffffff0
    sub x23, x9, x8
    mov sp, x23
    mov x24, xzr
    mov x22, x0
    b .l427_6
.l427_5:
    add x8, x22, x25
    mov x9, sp
    add x8, x8, #16
    and x8, x8, #0xfffffffffffffff0
    sub x23, x9, x8
    mov sp, x23
    cbz x25, .l427_7
.l427_6:
    mov x8, xzr
    sub x9, x24, #1
    sub x10, x22, #1
.l427_8:
    cmp x9, x8
    ldr w12, [x20, x8, lsl #2]
    csel x11, x10, xzr, lo
    add x11, x23, x11
    strb w12, [x11, x8]
    add x8, x8, #1
    cmp x25, x8
    b.ne .l427_8
.l427_7:
    cbz x24, .l427_9
    ldr x8, [x26, :lo12:__lasm_rules+8]
    add x9, x23, x24
    sub x0, x9, #1
    cbz x8, .l427_10
    ldr w9, [x8, #8]
    add x1, x8, x9
    b .l427_11
.l427_10:
    adrp x1, .l427_12
    add x1, x1, :lo12:.l427_12
.l427_11:
    mov x2, x22
    bl memcpy
    add x8, x22, x25
    sub x25, x8, #1
.l427_9:
    sub x1, x29, #16
    mov x0, x23
    mov w2, w21
    strb wzr, [x23, x25]
    bl strtol
    cbz x19, .l427_13
    ldur x8, [x29, #-16]
    sub x9, x24, #1
    mov w10, #1
    sub x10, x10, x22
    sub x8, x8, x23
    add x11, x20, x8, lsl #2
    cmp x9, x8
    csel x8, x10, xzr, lo
    add x8, x11, x8, lsl #2
    str x8, [x19]
.l427_13:
    mov sp, x29
    ldp x20, x19, [sp, #80]
    ldp x22, x21, [sp, #64]
    ldp x24, x23, [sp, #48]
    ldp x26, x25, [sp, #32]
    ldp x28, x27, [sp, #16]
    ldp x29, x30, [sp], #96
    ret
    .section .rodata
.l427_12:
    .asciz "."
    .balign 4

__isoc23_wcstol:
    stp x29, x30, [sp, #-96]!
    stp x28, x27, [sp, #16]
    mov x29, sp
    stp x26, x25, [sp, #32]
    stp x24, x23, [sp, #48]
    stp x22, x21, [sp, #64]
    stp x20, x19, [sp, #80]
    sub sp, sp, #16
    mov x28, #107
    mov w21, w2
    mov x19, x1
    mov x20, x0
    mov x22, xzr
    mov x24, xzr
    mov x25, xzr
    adrp x26, __lasm_rules+8
    mov w27, #1
    movk x28, #128, lsl #48
.l428_0:
    ldr w23, [x20, x25, lsl #2]
    cmp w23, #127
    b.hi .l428_1
    sub w8, w23, #58
    cmn w8, #11
    b.hi .l428_2
    orr w8, w23, #0x20
    sub w8, w8, #123
    cmn w8, #27
    b.hi .l428_2
.l428_1:
    mov w0, w23
    bl iswspace
    cbnz w0, .l428_2
    sub w8, w23, #40
    cmp w8, #55
    b.hi .l428_3
    lsl x8, x27, x8
    tst x8, x28
    b.eq .l428_3
.l428_2:
    mov x0, x22
.l428_4:
    add x25, x25, #1
    mov x22, x0
    b .l428_0
.l428_3:
    cbnz x22, .l428_5
    stur wzr, [x29, #-4]
    cbz w23, .l428_5
    ldr x8, [x26, :lo12:__lasm_rules+8]
    cbz x8, .l428_5
    ldr w9, [x8, #8]
    sub x0, x29, #4
    mov w2, #8
    mov x3, xzr
    add x1, x8, x9
    bl mbrtowc
    ldur w8, [x29, #-4]
    cmp w8, w23
    b.ne .l428_5
    cbz x0, .l428_5
    adds x24, x25, #1
    b.lo .l428_4
    add x8, x0, x25
    mov x9, sp
    add x8, x8, #16
    and x8, x8, #0xfffffffffffffff0
    sub x23, x9, x8
    mov sp, x23
    mov x24, xzr
    mov x22, x0
    b .l428_6
.l428_5:
    add x8, x22, x25
    mov x9, sp
    add x8, x8, #16
    and x8, x8, #0xfffffffffffffff0
    sub x23, x9, x8
    mov sp, x23
    cbz x25, .l428_7
.l428_6:
    mov x8, xzr
    sub x9, x24, #1
    sub x10, x22, #1
.l428_8:
    cmp x9, x8
    ldr w12, [x20, x8, lsl #2]
    csel x11, x10, xzr, lo
    add x11, x23, x11
    strb w12, [x11, x8]
    add x8, x8, #1
    cmp x25, x8
    b.ne .l428_8
.l428_7:
    cbz x24, .l428_9
    ldr x8, [x26, :lo12:__lasm_rules+8]
    add x9, x23, x24
    sub x0, x9, #1
    cbz x8, .l428_10
    ldr w9, [x8, #8]
    add x1, x8, x9
    b .l428_11
.l428_10:
    adrp x1, .l428_12
    add x1, x1, :lo12:.l428_12
.l428_11:
    mov x2, x22
    bl memcpy
    add x8, x22, x25
    sub x25, x8, #1
.l428_9:
    sub x1, x29, #16
    mov x0, x23
    mov w2, w21
    strb wzr, [x23, x25]
    bl __isoc23_strtol
    cbz x19, .l428_13
    ldur x8, [x29, #-16]
    sub x9, x24, #1
    mov w10, #1
    sub x10, x10, x22
    sub x8, x8, x23
    add x11, x20, x8, lsl #2
    cmp x9, x8
    csel x8, x10, xzr, lo
    add x8, x11, x8, lsl #2
    str x8, [x19]
.l428_13:
    mov sp, x29
    ldp x20, x19, [sp, #80]
    ldp x22, x21, [sp, #64]
    ldp x24, x23, [sp, #48]
    ldp x26, x25, [sp, #32]
    ldp x28, x27, [sp, #16]
    ldp x29, x30, [sp], #96
    ret
    .section .rodata
.l428_12:
    .asciz "."
    .balign 4

wcstoul:
    stp x29, x30, [sp, #-96]!
    stp x28, x27, [sp, #16]
    mov x29, sp
    stp x26, x25, [sp, #32]
    stp x24, x23, [sp, #48]
    stp x22, x21, [sp, #64]
    stp x20, x19, [sp, #80]
    sub sp, sp, #16
    mov x28, #107
    mov w21, w2
    mov x19, x1
    mov x20, x0
    mov x22, xzr
    mov x24, xzr
    mov x25, xzr
    adrp x26, __lasm_rules+8
    mov w27, #1
    movk x28, #128, lsl #48
.l429_0:
    ldr w23, [x20, x25, lsl #2]
    cmp w23, #127
    b.hi .l429_1
    sub w8, w23, #58
    cmn w8, #11
    b.hi .l429_2
    orr w8, w23, #0x20
    sub w8, w8, #123
    cmn w8, #27
    b.hi .l429_2
.l429_1:
    mov w0, w23
    bl iswspace
    cbnz w0, .l429_2
    sub w8, w23, #40
    cmp w8, #55
    b.hi .l429_3
    lsl x8, x27, x8
    tst x8, x28
    b.eq .l429_3
.l429_2:
    mov x0, x22
.l429_4:
    add x25, x25, #1
    mov x22, x0
    b .l429_0
.l429_3:
    cbnz x22, .l429_5
    stur wzr, [x29, #-4]
    cbz w23, .l429_5
    ldr x8, [x26, :lo12:__lasm_rules+8]
    cbz x8, .l429_5
    ldr w9, [x8, #8]
    sub x0, x29, #4
    mov w2, #8
    mov x3, xzr
    add x1, x8, x9
    bl mbrtowc
    ldur w8, [x29, #-4]
    cmp w8, w23
    b.ne .l429_5
    cbz x0, .l429_5
    adds x24, x25, #1
    b.lo .l429_4
    add x8, x0, x25
    mov x9, sp
    add x8, x8, #16
    and x8, x8, #0xfffffffffffffff0
    sub x23, x9, x8
    mov sp, x23
    mov x24, xzr
    mov x22, x0
    b .l429_6
.l429_5:
    add x8, x22, x25
    mov x9, sp
    add x8, x8, #16
    and x8, x8, #0xfffffffffffffff0
    sub x23, x9, x8
    mov sp, x23
    cbz x25, .l429_7
.l429_6:
    mov x8, xzr
    sub x9, x24, #1
    sub x10, x22, #1
.l429_8:
    cmp x9, x8
    ldr w12, [x20, x8, lsl #2]
    csel x11, x10, xzr, lo
    add x11, x23, x11
    strb w12, [x11, x8]
    add x8, x8, #1
    cmp x25, x8
    b.ne .l429_8
.l429_7:
    cbz x24, .l429_9
    ldr x8, [x26, :lo12:__lasm_rules+8]
    add x9, x23, x24
    sub x0, x9, #1
    cbz x8, .l429_10
    ldr w9, [x8, #8]
    add x1, x8, x9
    b .l429_11
.l429_10:
    adrp x1, .l429_12
    add x1, x1, :lo12:.l429_12
.l429_11:
    mov x2, x22
    bl memcpy
    add x8, x22, x25
    sub x25, x8, #1
.l429_9:
    sub x1, x29, #16
    mov x0, x23
    mov w2, w21
    strb wzr, [x23, x25]
    bl strtoul
    cbz x19, .l429_13
    ldur x8, [x29, #-16]
    sub x9, x24, #1
    mov w10, #1
    sub x10, x10, x22
    sub x8, x8, x23
    add x11, x20, x8, lsl #2
    cmp x9, x8
    csel x8, x10, xzr, lo
    add x8, x11, x8, lsl #2
    str x8, [x19]
.l429_13:
    mov sp, x29
    ldp x20, x19, [sp, #80]
    ldp x22, x21, [sp, #64]
    ldp x24, x23, [sp, #48]
    ldp x26, x25, [sp, #32]
    ldp x28, x27, [sp, #16]
    ldp x29, x30, [sp], #96
    ret
    .section .rodata
.l429_12:
    .asciz "."
    .balign 4

__isoc23_wcstoul:
    stp x29, x30, [sp, #-96]!
    stp x28, x27, [sp, #16]
    mov x29, sp
    stp x26, x25, [sp, #32]
    stp x24, x23, [sp, #48]
    stp x22, x21, [sp, #64]
    stp x20, x19, [sp, #80]
    sub sp, sp, #16
    mov x28, #107
    mov w21, w2
    mov x19, x1
    mov x20, x0
    mov x22, xzr
    mov x24, xzr
    mov x25, xzr
    adrp x26, __lasm_rules+8
    mov w27, #1
    movk x28, #128, lsl #48
.l430_0:
    ldr w23, [x20, x25, lsl #2]
    cmp w23, #127
    b.hi .l430_1
    sub w8, w23, #58
    cmn w8, #11
    b.hi .l430_2
    orr w8, w23, #0x20
    sub w8, w8, #123
    cmn w8, #27
    b.hi .l430_2
.l430_1:
    mov w0, w23
    bl iswspace
    cbnz w0, .l430_2
    sub w8, w23, #40
    cmp w8, #55
    b.hi .l430_3
    lsl x8, x27, x8
    tst x8, x28
    b.eq .l430_3
.l430_2:
    mov x0, x22
.l430_4:
    add x25, x25, #1
    mov x22, x0
    b .l430_0
.l430_3:
    cbnz x22, .l430_5
    stur wzr, [x29, #-4]
    cbz w23, .l430_5
    ldr x8, [x26, :lo12:__lasm_rules+8]
    cbz x8, .l430_5
    ldr w9, [x8, #8]
    sub x0, x29, #4
    mov w2, #8
    mov x3, xzr
    add x1, x8, x9
    bl mbrtowc
    ldur w8, [x29, #-4]
    cmp w8, w23
    b.ne .l430_5
    cbz x0, .l430_5
    adds x24, x25, #1
    b.lo .l430_4
    add x8, x0, x25
    mov x9, sp
    add x8, x8, #16
    and x8, x8, #0xfffffffffffffff0
    sub x23, x9, x8
    mov sp, x23
    mov x24, xzr
    mov x22, x0
    b .l430_6
.l430_5:
    add x8, x22, x25
    mov x9, sp
    add x8, x8, #16
    and x8, x8, #0xfffffffffffffff0
    sub x23, x9, x8
    mov sp, x23
    cbz x25, .l430_7
.l430_6:
    mov x8, xzr
    sub x9, x24, #1
    sub x10, x22, #1
.l430_8:
    cmp x9, x8
    ldr w12, [x20, x8, lsl #2]
    csel x11, x10, xzr, lo
    add x11, x23, x11
    strb w12, [x11, x8]
    add x8, x8, #1
    cmp x25, x8
    b.ne .l430_8
.l430_7:
    cbz x24, .l430_9
    ldr x8, [x26, :lo12:__lasm_rules+8]
    add x9, x23, x24
    sub x0, x9, #1
    cbz x8, .l430_10
    ldr w9, [x8, #8]
    add x1, x8, x9
    b .l430_11
.l430_10:
    adrp x1, .l430_12
    add x1, x1, :lo12:.l430_12
.l430_11:
    mov x2, x22
    bl memcpy
    add x8, x22, x25
    sub x25, x8, #1
.l430_9:
    sub x1, x29, #16
    mov x0, x23
    mov w2, w21
    strb wzr, [x23, x25]
    bl __isoc23_strtoul
    cbz x19, .l430_13
    ldur x8, [x29, #-16]
    sub x9, x24, #1
    mov w10, #1
    sub x10, x10, x22
    sub x8, x8, x23
    add x11, x20, x8, lsl #2
    cmp x9, x8
    csel x8, x10, xzr, lo
    add x8, x11, x8, lsl #2
    str x8, [x19]
.l430_13:
    mov sp, x29
    ldp x20, x19, [sp, #80]
    ldp x22, x21, [sp, #64]
    ldp x24, x23, [sp, #48]
    ldp x26, x25, [sp, #32]
    ldp x28, x27, [sp, #16]
    ldp x29, x30, [sp], #96
    ret
    .section .rodata
.l430_12:
    .asciz "."
    .balign 4

wcstoll:
    stp x29, x30, [sp, #-96]!
    stp x28, x27, [sp, #16]
    mov x29, sp
    stp x26, x25, [sp, #32]
    stp x24, x23, [sp, #48]
    stp x22, x21, [sp, #64]
    stp x20, x19, [sp, #80]
    sub sp, sp, #16
    mov x28, #107
    mov w21, w2
    mov x19, x1
    mov x20, x0
    mov x22, xzr
    mov x24, xzr
    mov x25, xzr
    adrp x26, __lasm_rules+8
    mov w27, #1
    movk x28, #128, lsl #48
.l431_0:
    ldr w23, [x20, x25, lsl #2]
    cmp w23, #127
    b.hi .l431_1
    sub w8, w23, #58
    cmn w8, #11
    b.hi .l431_2
    orr w8, w23, #0x20
    sub w8, w8, #123
    cmn w8, #27
    b.hi .l431_2
.l431_1:
    mov w0, w23
    bl iswspace
    cbnz w0, .l431_2
    sub w8, w23, #40
    cmp w8, #55
    b.hi .l431_3
    lsl x8, x27, x8
    tst x8, x28
    b.eq .l431_3
.l431_2:
    mov x0, x22
.l431_4:
    add x25, x25, #1
    mov x22, x0
    b .l431_0
.l431_3:
    cbnz x22, .l431_5
    stur wzr, [x29, #-4]
    cbz w23, .l431_5
    ldr x8, [x26, :lo12:__lasm_rules+8]
    cbz x8, .l431_5
    ldr w9, [x8, #8]
    sub x0, x29, #4
    mov w2, #8
    mov x3, xzr
    add x1, x8, x9
    bl mbrtowc
    ldur w8, [x29, #-4]
    cmp w8, w23
    b.ne .l431_5
    cbz x0, .l431_5
    adds x24, x25, #1
    b.lo .l431_4
    add x8, x0, x25
    mov x9, sp
    add x8, x8, #16
    and x8, x8, #0xfffffffffffffff0
    sub x23, x9, x8
    mov sp, x23
    mov x24, xzr
    mov x22, x0
    b .l431_6
.l431_5:
    add x8, x22, x25
    mov x9, sp
    add x8, x8, #16
    and x8, x8, #0xfffffffffffffff0
    sub x23, x9, x8
    mov sp, x23
    cbz x25, .l431_7
.l431_6:
    mov x8, xzr
    sub x9, x24, #1
    sub x10, x22, #1
.l431_8:
    cmp x9, x8
    ldr w12, [x20, x8, lsl #2]
    csel x11, x10, xzr, lo
    add x11, x23, x11
    strb w12, [x11, x8]
    add x8, x8, #1
    cmp x25, x8
    b.ne .l431_8
.l431_7:
    cbz x24, .l431_9
    ldr x8, [x26, :lo12:__lasm_rules+8]
    add x9, x23, x24
    sub x0, x9, #1
    cbz x8, .l431_10
    ldr w9, [x8, #8]
    add x1, x8, x9
    b .l431_11
.l431_10:
    adrp x1, .l431_12
    add x1, x1, :lo12:.l431_12
.l431_11:
    mov x2, x22
    bl memcpy
    add x8, x22, x25
    sub x25, x8, #1
.l431_9:
    sub x1, x29, #16
    mov x0, x23
    mov w2, w21
    strb wzr, [x23, x25]
    bl strtoll
    cbz x19, .l431_13
    ldur x8, [x29, #-16]
    sub x9, x24, #1
    mov w10, #1
    sub x10, x10, x22
    sub x8, x8, x23
    add x11, x20, x8, lsl #2
    cmp x9, x8
    csel x8, x10, xzr, lo
    add x8, x11, x8, lsl #2
    str x8, [x19]
.l431_13:
    mov sp, x29
    ldp x20, x19, [sp, #80]
    ldp x22, x21, [sp, #64]
    ldp x24, x23, [sp, #48]
    ldp x26, x25, [sp, #32]
    ldp x28, x27, [sp, #16]
    ldp x29, x30, [sp], #96
    ret
    .section .rodata
.l431_12:
    .asciz "."
    .balign 4

__isoc23_wcstoll:
    stp x29, x30, [sp, #-96]!
    stp x28, x27, [sp, #16]
    mov x29, sp
    stp x26, x25, [sp, #32]
    stp x24, x23, [sp, #48]
    stp x22, x21, [sp, #64]
    stp x20, x19, [sp, #80]
    sub sp, sp, #16
    mov x28, #107
    mov w21, w2
    mov x19, x1
    mov x20, x0
    mov x22, xzr
    mov x24, xzr
    mov x25, xzr
    adrp x26, __lasm_rules+8
    mov w27, #1
    movk x28, #128, lsl #48
.l432_0:
    ldr w23, [x20, x25, lsl #2]
    cmp w23, #127
    b.hi .l432_1
    sub w8, w23, #58
    cmn w8, #11
    b.hi .l432_2
    orr w8, w23, #0x20
    sub w8, w8, #123
    cmn w8, #27
    b.hi .l432_2
.l432_1:
    mov w0, w23
    bl iswspace
    cbnz w0, .l432_2
    sub w8, w23, #40
    cmp w8, #55
    b.hi .l432_3
    lsl x8, x27, x8
    tst x8, x28
    b.eq .l432_3
.l432_2:
    mov x0, x22
.l432_4:
    add x25, x25, #1
    mov x22, x0
    b .l432_0
.l432_3:
    cbnz x22, .l432_5
    stur wzr, [x29, #-4]
    cbz w23, .l432_5
    ldr x8, [x26, :lo12:__lasm_rules+8]
    cbz x8, .l432_5
    ldr w9, [x8, #8]
    sub x0, x29, #4
    mov w2, #8
    mov x3, xzr
    add x1, x8, x9
    bl mbrtowc
    ldur w8, [x29, #-4]
    cmp w8, w23
    b.ne .l432_5
    cbz x0, .l432_5
    adds x24, x25, #1
    b.lo .l432_4
    add x8, x0, x25
    mov x9, sp
    add x8, x8, #16
    and x8, x8, #0xfffffffffffffff0
    sub x23, x9, x8
    mov sp, x23
    mov x24, xzr
    mov x22, x0
    b .l432_6
.l432_5:
    add x8, x22, x25
    mov x9, sp
    add x8, x8, #16
    and x8, x8, #0xfffffffffffffff0
    sub x23, x9, x8
    mov sp, x23
    cbz x25, .l432_7
.l432_6:
    mov x8, xzr
    sub x9, x24, #1
    sub x10, x22, #1
.l432_8:
    cmp x9, x8
    ldr w12, [x20, x8, lsl #2]
    csel x11, x10, xzr, lo
    add x11, x23, x11
    strb w12, [x11, x8]
    add x8, x8, #1
    cmp x25, x8
    b.ne .l432_8
.l432_7:
    cbz x24, .l432_9
    ldr x8, [x26, :lo12:__lasm_rules+8]
    add x9, x23, x24
    sub x0, x9, #1
    cbz x8, .l432_10
    ldr w9, [x8, #8]
    add x1, x8, x9
    b .l432_11
.l432_10:
    adrp x1, .l432_12
    add x1, x1, :lo12:.l432_12
.l432_11:
    mov x2, x22
    bl memcpy
    add x8, x22, x25
    sub x25, x8, #1
.l432_9:
    sub x1, x29, #16
    mov x0, x23
    mov w2, w21
    strb wzr, [x23, x25]
    bl __isoc23_strtoll
    cbz x19, .l432_13
    ldur x8, [x29, #-16]
    sub x9, x24, #1
    mov w10, #1
    sub x10, x10, x22
    sub x8, x8, x23
    add x11, x20, x8, lsl #2
    cmp x9, x8
    csel x8, x10, xzr, lo
    add x8, x11, x8, lsl #2
    str x8, [x19]
.l432_13:
    mov sp, x29
    ldp x20, x19, [sp, #80]
    ldp x22, x21, [sp, #64]
    ldp x24, x23, [sp, #48]
    ldp x26, x25, [sp, #32]
    ldp x28, x27, [sp, #16]
    ldp x29, x30, [sp], #96
    ret
    .section .rodata
.l432_12:
    .asciz "."
    .balign 4

wcstoull:
    stp x29, x30, [sp, #-96]!
    stp x28, x27, [sp, #16]
    mov x29, sp
    stp x26, x25, [sp, #32]
    stp x24, x23, [sp, #48]
    stp x22, x21, [sp, #64]
    stp x20, x19, [sp, #80]
    sub sp, sp, #16
    mov x28, #107
    mov w21, w2
    mov x19, x1
    mov x20, x0
    mov x22, xzr
    mov x24, xzr
    mov x25, xzr
    adrp x26, __lasm_rules+8
    mov w27, #1
    movk x28, #128, lsl #48
.l433_0:
    ldr w23, [x20, x25, lsl #2]
    cmp w23, #127
    b.hi .l433_1
    sub w8, w23, #58
    cmn w8, #11
    b.hi .l433_2
    orr w8, w23, #0x20
    sub w8, w8, #123
    cmn w8, #27
    b.hi .l433_2
.l433_1:
    mov w0, w23
    bl iswspace
    cbnz w0, .l433_2
    sub w8, w23, #40
    cmp w8, #55
    b.hi .l433_3
    lsl x8, x27, x8
    tst x8, x28
    b.eq .l433_3
.l433_2:
    mov x0, x22
.l433_4:
    add x25, x25, #1
    mov x22, x0
    b .l433_0
.l433_3:
    cbnz x22, .l433_5
    stur wzr, [x29, #-4]
    cbz w23, .l433_5
    ldr x8, [x26, :lo12:__lasm_rules+8]
    cbz x8, .l433_5
    ldr w9, [x8, #8]
    sub x0, x29, #4
    mov w2, #8
    mov x3, xzr
    add x1, x8, x9
    bl mbrtowc
    ldur w8, [x29, #-4]
    cmp w8, w23
    b.ne .l433_5
    cbz x0, .l433_5
    adds x24, x25, #1
    b.lo .l433_4
    add x8, x0, x25
    mov x9, sp
    add x8, x8, #16
    and x8, x8, #0xfffffffffffffff0
    sub x23, x9, x8
    mov sp, x23
    mov x24, xzr
    mov x22, x0
    b .l433_6
.l433_5:
    add x8, x22, x25
    mov x9, sp
    add x8, x8, #16
    and x8, x8, #0xfffffffffffffff0
    sub x23, x9, x8
    mov sp, x23
    cbz x25, .l433_7
.l433_6:
    mov x8, xzr
    sub x9, x24, #1
    sub x10, x22, #1
.l433_8:
    cmp x9, x8
    ldr w12, [x20, x8, lsl #2]
    csel x11, x10, xzr, lo
    add x11, x23, x11
    strb w12, [x11, x8]
    add x8, x8, #1
    cmp x25, x8
    b.ne .l433_8
.l433_7:
    cbz x24, .l433_9
    ldr x8, [x26, :lo12:__lasm_rules+8]
    add x9, x23, x24
    sub x0, x9, #1
    cbz x8, .l433_10
    ldr w9, [x8, #8]
    add x1, x8, x9
    b .l433_11
.l433_10:
    adrp x1, .l433_12
    add x1, x1, :lo12:.l433_12
.l433_11:
    mov x2, x22
    bl memcpy
    add x8, x22, x25
    sub x25, x8, #1
.l433_9:
    sub x1, x29, #16
    mov x0, x23
    mov w2, w21
    strb wzr, [x23, x25]
    bl strtoull
    cbz x19, .l433_13
    ldur x8, [x29, #-16]
    sub x9, x24, #1
    mov w10, #1
    sub x10, x10, x22
    sub x8, x8, x23
    add x11, x20, x8, lsl #2
    cmp x9, x8
    csel x8, x10, xzr, lo
    add x8, x11, x8, lsl #2
    str x8, [x19]
.l433_13:
    mov sp, x29
    ldp x20, x19, [sp, #80]
    ldp x22, x21, [sp, #64]
    ldp x24, x23, [sp, #48]
    ldp x26, x25, [sp, #32]
    ldp x28, x27, [sp, #16]
    ldp x29, x30, [sp], #96
    ret
    .section .rodata
.l433_12:
    .asciz "."
    .balign 4

__isoc23_wcstoull:
    stp x29, x30, [sp, #-96]!
    stp x28, x27, [sp, #16]
    mov x29, sp
    stp x26, x25, [sp, #32]
    stp x24, x23, [sp, #48]
    stp x22, x21, [sp, #64]
    stp x20, x19, [sp, #80]
    sub sp, sp, #16
    mov x28, #107
    mov w21, w2
    mov x19, x1
    mov x20, x0
    mov x22, xzr
    mov x24, xzr
    mov x25, xzr
    adrp x26, __lasm_rules+8
    mov w27, #1
    movk x28, #128, lsl #48
.l434_0:
    ldr w23, [x20, x25, lsl #2]
    cmp w23, #127
    b.hi .l434_1
    sub w8, w23, #58
    cmn w8, #11
    b.hi .l434_2
    orr w8, w23, #0x20
    sub w8, w8, #123
    cmn w8, #27
    b.hi .l434_2
.l434_1:
    mov w0, w23
    bl iswspace
    cbnz w0, .l434_2
    sub w8, w23, #40
    cmp w8, #55
    b.hi .l434_3
    lsl x8, x27, x8
    tst x8, x28
    b.eq .l434_3
.l434_2:
    mov x0, x22
.l434_4:
    add x25, x25, #1
    mov x22, x0
    b .l434_0
.l434_3:
    cbnz x22, .l434_5
    stur wzr, [x29, #-4]
    cbz w23, .l434_5
    ldr x8, [x26, :lo12:__lasm_rules+8]
    cbz x8, .l434_5
    ldr w9, [x8, #8]
    sub x0, x29, #4
    mov w2, #8
    mov x3, xzr
    add x1, x8, x9
    bl mbrtowc
    ldur w8, [x29, #-4]
    cmp w8, w23
    b.ne .l434_5
    cbz x0, .l434_5
    adds x24, x25, #1
    b.lo .l434_4
    add x8, x0, x25
    mov x9, sp
    add x8, x8, #16
    and x8, x8, #0xfffffffffffffff0
    sub x23, x9, x8
    mov sp, x23
    mov x24, xzr
    mov x22, x0
    b .l434_6
.l434_5:
    add x8, x22, x25
    mov x9, sp
    add x8, x8, #16
    and x8, x8, #0xfffffffffffffff0
    sub x23, x9, x8
    mov sp, x23
    cbz x25, .l434_7
.l434_6:
    mov x8, xzr
    sub x9, x24, #1
    sub x10, x22, #1
.l434_8:
    cmp x9, x8
    ldr w12, [x20, x8, lsl #2]
    csel x11, x10, xzr, lo
    add x11, x23, x11
    strb w12, [x11, x8]
    add x8, x8, #1
    cmp x25, x8
    b.ne .l434_8
.l434_7:
    cbz x24, .l434_9
    ldr x8, [x26, :lo12:__lasm_rules+8]
    add x9, x23, x24
    sub x0, x9, #1
    cbz x8, .l434_10
    ldr w9, [x8, #8]
    add x1, x8, x9
    b .l434_11
.l434_10:
    adrp x1, .l434_12
    add x1, x1, :lo12:.l434_12
.l434_11:
    mov x2, x22
    bl memcpy
    add x8, x22, x25
    sub x25, x8, #1
.l434_9:
    sub x1, x29, #16
    mov x0, x23
    mov w2, w21
    strb wzr, [x23, x25]
    bl __isoc23_strtoull
    cbz x19, .l434_13
    ldur x8, [x29, #-16]
    sub x9, x24, #1
    mov w10, #1
    sub x10, x10, x22
    sub x8, x8, x23
    add x11, x20, x8, lsl #2
    cmp x9, x8
    csel x8, x10, xzr, lo
    add x8, x11, x8, lsl #2
    str x8, [x19]
.l434_13:
    mov sp, x29
    ldp x20, x19, [sp, #80]
    ldp x22, x21, [sp, #64]
    ldp x24, x23, [sp, #48]
    ldp x26, x25, [sp, #32]
    ldp x28, x27, [sp, #16]
    ldp x29, x30, [sp], #96
    ret
    .section .rodata
.l434_12:
    .asciz "."
    .balign 4

wcstof:
    stp x29, x30, [sp, #-96]!
    str x27, [sp, #16]
    mov x29, sp
    stp x26, x25, [sp, #32]
    stp x24, x23, [sp, #48]
    stp x22, x21, [sp, #64]
    stp x20, x19, [sp, #80]
    sub sp, sp, #16
    mov x27, #107
    mov x19, x1
    mov x20, x0
    mov x21, xzr
    mov x23, xzr
    mov x24, xzr
    adrp x25, __lasm_rules+8
    mov w26, #1
    movk x27, #128, lsl #48
.l435_0:
    ldr w22, [x20, x24, lsl #2]
    cmp w22, #127
    b.hi .l435_1
    sub w8, w22, #58
    cmn w8, #11
    b.hi .l435_2
    orr w8, w22, #0x20
    sub w8, w8, #123
    cmn w8, #27
    b.hi .l435_2
.l435_1:
    mov w0, w22
    bl iswspace
    cbnz w0, .l435_2
    sub w8, w22, #40
    cmp w8, #55
    b.hi .l435_3
    lsl x8, x26, x8
    tst x8, x27
    b.eq .l435_3
.l435_2:
    mov x0, x21
.l435_4:
    add x24, x24, #1
    mov x21, x0
    b .l435_0
.l435_3:
    cbnz x21, .l435_5
    str wzr, [x29, #28]
    cbz w22, .l435_5
    ldr x8, [x25, :lo12:__lasm_rules+8]
    cbz x8, .l435_5
    ldr w9, [x8, #8]
    add x0, x29, #28
    mov w2, #8
    mov x3, xzr
    add x1, x8, x9
    bl mbrtowc
    ldr w8, [x29, #28]
    cmp w8, w22
    b.ne .l435_5
    cbz x0, .l435_5
    adds x23, x24, #1
    b.lo .l435_4
    add x8, x0, x24
    mov x9, sp
    add x8, x8, #16
    and x8, x8, #0xfffffffffffffff0
    sub x22, x9, x8
    mov sp, x22
    mov x23, xzr
    mov x21, x0
    b .l435_6
.l435_5:
    add x8, x21, x24
    mov x9, sp
    add x8, x8, #16
    and x8, x8, #0xfffffffffffffff0
    sub x22, x9, x8
    mov sp, x22
    cbz x24, .l435_7
.l435_6:
    mov x8, xzr
    sub x9, x23, #1
    sub x10, x21, #1
.l435_8:
    cmp x9, x8
    ldr w12, [x20, x8, lsl #2]
    csel x11, x10, xzr, lo
    add x11, x22, x11
    strb w12, [x11, x8]
    add x8, x8, #1
    cmp x24, x8
    b.ne .l435_8
.l435_7:
    cbz x23, .l435_9
    ldr x8, [x25, :lo12:__lasm_rules+8]
    add x9, x22, x23
    sub x0, x9, #1
    cbz x8, .l435_10
    ldr w9, [x8, #8]
    add x1, x8, x9
    b .l435_11
.l435_10:
    adrp x1, .l435_12
    add x1, x1, :lo12:.l435_12
.l435_11:
    mov x2, x21
    bl memcpy
    add x8, x21, x24
    sub x24, x8, #1
.l435_9:
    sub x1, x29, #8
    mov x0, x22
    strb wzr, [x22, x24]
    bl strtof
    cbz x19, .l435_13
    ldur x8, [x29, #-8]
    sub x9, x23, #1
    mov w10, #1
    sub x10, x10, x21
    sub x8, x8, x22
    add x11, x20, x8, lsl #2
    cmp x9, x8
    csel x8, x10, xzr, lo
    add x8, x11, x8, lsl #2
    str x8, [x19]
.l435_13:
    mov sp, x29
    ldp x20, x19, [sp, #80]
    ldr x27, [sp, #16]
    ldp x22, x21, [sp, #64]
    ldp x24, x23, [sp, #48]
    ldp x26, x25, [sp, #32]
    ldp x29, x30, [sp], #96
    ret
    .section .rodata
.l435_12:
    .asciz "."
    .balign 4

wcstod:
    stp x29, x30, [sp, #-96]!
    str x27, [sp, #16]
    mov x29, sp
    stp x26, x25, [sp, #32]
    stp x24, x23, [sp, #48]
    stp x22, x21, [sp, #64]
    stp x20, x19, [sp, #80]
    sub sp, sp, #16
    mov x27, #107
    mov x19, x1
    mov x20, x0
    mov x21, xzr
    mov x23, xzr
    mov x24, xzr
    adrp x25, __lasm_rules+8
    mov w26, #1
    movk x27, #128, lsl #48
.l436_0:
    ldr w22, [x20, x24, lsl #2]
    cmp w22, #127
    b.hi .l436_1
    sub w8, w22, #58
    cmn w8, #11
    b.hi .l436_2
    orr w8, w22, #0x20
    sub w8, w8, #123
    cmn w8, #27
    b.hi .l436_2
.l436_1:
    mov w0, w22
    bl iswspace
    cbnz w0, .l436_2
    sub w8, w22, #40
    cmp w8, #55
    b.hi .l436_3
    lsl x8, x26, x8
    tst x8, x27
    b.eq .l436_3
.l436_2:
    mov x0, x21
.l436_4:
    add x24, x24, #1
    mov x21, x0
    b .l436_0
.l436_3:
    cbnz x21, .l436_5
    str wzr, [x29, #28]
    cbz w22, .l436_5
    ldr x8, [x25, :lo12:__lasm_rules+8]
    cbz x8, .l436_5
    ldr w9, [x8, #8]
    add x0, x29, #28
    mov w2, #8
    mov x3, xzr
    add x1, x8, x9
    bl mbrtowc
    ldr w8, [x29, #28]
    cmp w8, w22
    b.ne .l436_5
    cbz x0, .l436_5
    adds x23, x24, #1
    b.lo .l436_4
    add x8, x0, x24
    mov x9, sp
    add x8, x8, #16
    and x8, x8, #0xfffffffffffffff0
    sub x22, x9, x8
    mov sp, x22
    mov x23, xzr
    mov x21, x0
    b .l436_6
.l436_5:
    add x8, x21, x24
    mov x9, sp
    add x8, x8, #16
    and x8, x8, #0xfffffffffffffff0
    sub x22, x9, x8
    mov sp, x22
    cbz x24, .l436_7
.l436_6:
    mov x8, xzr
    sub x9, x23, #1
    sub x10, x21, #1
.l436_8:
    cmp x9, x8
    ldr w12, [x20, x8, lsl #2]
    csel x11, x10, xzr, lo
    add x11, x22, x11
    strb w12, [x11, x8]
    add x8, x8, #1
    cmp x24, x8
    b.ne .l436_8
.l436_7:
    cbz x23, .l436_9
    ldr x8, [x25, :lo12:__lasm_rules+8]
    add x9, x22, x23
    sub x0, x9, #1
    cbz x8, .l436_10
    ldr w9, [x8, #8]
    add x1, x8, x9
    b .l436_11
.l436_10:
    adrp x1, .l436_12
    add x1, x1, :lo12:.l436_12
.l436_11:
    mov x2, x21
    bl memcpy
    add x8, x21, x24
    sub x24, x8, #1
.l436_9:
    sub x1, x29, #8
    mov x0, x22
    strb wzr, [x22, x24]
    bl strtod
    cbz x19, .l436_13
    ldur x8, [x29, #-8]
    sub x9, x23, #1
    mov w10, #1
    sub x10, x10, x21
    sub x8, x8, x22
    add x11, x20, x8, lsl #2
    cmp x9, x8
    csel x8, x10, xzr, lo
    add x8, x11, x8, lsl #2
    str x8, [x19]
.l436_13:
    mov sp, x29
    ldp x20, x19, [sp, #80]
    ldr x27, [sp, #16]
    ldp x22, x21, [sp, #64]
    ldp x24, x23, [sp, #48]
    ldp x26, x25, [sp, #32]
    ldp x29, x30, [sp], #96
    ret
    .section .rodata
.l436_12:
    .asciz "."
    .balign 4

wcstold:
    stp x29, x30, [sp, #-96]!
    str x27, [sp, #16]
    mov x29, sp
    stp x26, x25, [sp, #32]
    stp x24, x23, [sp, #48]
    stp x22, x21, [sp, #64]
    stp x20, x19, [sp, #80]
    sub sp, sp, #16
    mov x27, #107
    mov x19, x1
    mov x20, x0
    mov x21, xzr
    mov x23, xzr
    mov x24, xzr
    adrp x25, __lasm_rules+8
    mov w26, #1
    movk x27, #128, lsl #48
.l437_0:
    ldr w22, [x20, x24, lsl #2]
    cmp w22, #127
    b.hi .l437_1
    sub w8, w22, #58
    cmn w8, #11
    b.hi .l437_2
    orr w8, w22, #0x20
    sub w8, w8, #123
    cmn w8, #27
    b.hi .l437_2
.l437_1:
    mov w0, w22
    bl iswspace
    cbnz w0, .l437_2
    sub w8, w22, #40
    cmp w8, #55
    b.hi .l437_3
    lsl x8, x26, x8
    tst x8, x27
    b.eq .l437_3
.l437_2:
    mov x0, x21
.l437_4:
    add x24, x24, #1
    mov x21, x0
    b .l437_0
.l437_3:
    cbnz x21, .l437_5
    str wzr, [x29, #28]
    cbz w22, .l437_5
    ldr x8, [x25, :lo12:__lasm_rules+8]
    cbz x8, .l437_5
    ldr w9, [x8, #8]
    add x0, x29, #28
    mov w2, #8
    mov x3, xzr
    add x1, x8, x9
    bl mbrtowc
    ldr w8, [x29, #28]
    cmp w8, w22
    b.ne .l437_5
    cbz x0, .l437_5
    adds x23, x24, #1
    b.lo .l437_4
    add x8, x0, x24
    mov x9, sp
    add x8, x8, #16
    and x8, x8, #0xfffffffffffffff0
    sub x22, x9, x8
    mov sp, x22
    mov x23, xzr
    mov x21, x0
    b .l437_6
.l437_5:
    add x8, x21, x24
    mov x9, sp
    add x8, x8, #16
    and x8, x8, #0xfffffffffffffff0
    sub x22, x9, x8
    mov sp, x22
    cbz x24, .l437_7
.l437_6:
    mov x8, xzr
    sub x9, x23, #1
    sub x10, x21, #1
.l437_8:
    cmp x9, x8
    ldr w12, [x20, x8, lsl #2]
    csel x11, x10, xzr, lo
    add x11, x22, x11
    strb w12, [x11, x8]
    add x8, x8, #1
    cmp x24, x8
    b.ne .l437_8
.l437_7:
    cbz x23, .l437_9
    ldr x8, [x25, :lo12:__lasm_rules+8]
    add x9, x22, x23
    sub x0, x9, #1
    cbz x8, .l437_10
    ldr w9, [x8, #8]
    add x1, x8, x9
    b .l437_11
.l437_10:
    adrp x1, .l437_12
    add x1, x1, :lo12:.l437_12
.l437_11:
    mov x2, x21
    bl memcpy
    add x8, x21, x24
    sub x24, x8, #1
.l437_9:
    sub x1, x29, #8
    mov x0, x22
    strb wzr, [x22, x24]
    bl strtold
    cbz x19, .l437_13
    ldur x8, [x29, #-8]
    sub x9, x23, #1
    mov w10, #1
    sub x10, x10, x21
    sub x8, x8, x22
    add x11, x20, x8, lsl #2
    cmp x9, x8
    csel x8, x10, xzr, lo
    add x8, x11, x8, lsl #2
    str x8, [x19]
.l437_13:
    mov sp, x29
    ldp x20, x19, [sp, #80]
    ldr x27, [sp, #16]
    ldp x22, x21, [sp, #64]
    ldp x24, x23, [sp, #48]
    ldp x26, x25, [sp, #32]
    ldp x29, x30, [sp], #96
    ret
    .section .rodata
.l437_12:
    .asciz "."
    .balign 4

fgetwc:
    sub sp, sp, #32
    stp x30, x19, [sp, #16]
    mov x19, x0
    str xzr, [sp, #8]
.l438_0:
    mov x0, x19
    bl fgetc
    tbnz w0, #31, .l438_1
    strb w0, [sp]
    add x0, sp, #4
    mov x1, sp
    add x3, sp, #8
    mov w2, #1
    bl mbrtowc
    tbz x0, #63, .l438_2
    cmn x0, #1
    b.ne .l438_0
    b .l438_3
.l438_1:
    ldr w8, [sp, #12]
    cbz w8, .l438_3
    adrp x8, __lasm_errno
    mov w9, #84
    str w9, [x8, :lo12:__lasm_errno]
.l438_3:
    mov w0, #-1
    b .l438_4
.l438_2:
    ldr w0, [sp, #4]
.l438_4:
    ldp x30, x19, [sp, #16]
    add sp, sp, #32
    ret

getwc:
    b fgetwc

getwchar:
    mov x0, xzr
    b fgetwc

fgetws:
    str x30, [sp, #-48]!
    cmp w1, #1
    stp x22, x21, [sp, #16]
    mov x22, xzr
    csinc w8, w1, wzr, gt
    stp x20, x19, [sp, #32]
    mov x20, x2
    mov x19, x0
    sub w21, w8, #1
.l441_0:
    cmp x21, x22
    b.eq .l441_1
    mov x0, x20
    bl fgetwc
    cmn w0, #1
    b.eq .l441_2
    add x8, x22, #1
    cmp w0, #10
    str w0, [x19, x22, lsl #2]
    mov x22, x8
    b.ne .l441_0
    mov w21, w8
.l441_1:
    cbz w21, .l441_3
.l441_4:
    str wzr, [x19, w21, sxtw #2]
    b .l441_5
.l441_2:
    mov w21, w22
    cbnz w21, .l441_4
.l441_3:
    mov x19, xzr
.l441_5:
    mov x0, x19
    ldp x20, x19, [sp, #32]
    ldp x22, x21, [sp, #16]
    ldr x30, [sp], #48
    ret

ungetwc:
    cmp w0, #127
    b.hi .l442_0
    stp x30, x19, [sp, #-16]!
    mov w19, w0
    bl ungetc
    cmp w0, #0
    csinv w0, w19, wzr, ge
    ldp x30, x19, [sp], #16
    ret
.l442_0:
    mov w0, #-1
    ret

fputwc:
    sub sp, sp, #48
    stp x20, x19, [sp, #32]
    mov w19, w0
    mov x20, x1
    add x0, sp, #12
    mov w1, w19
    stp x30, x21, [sp, #16]
    bl wcrtomb
    cmp x0, #1
    b.lt .l443_0
    mov x21, x0
    add x0, sp, #12
    mov w1, #1
    mov x2, x21
    mov x3, x20
    bl fwrite
    cmp x0, x21
    csinv w0, w19, wzr, eq
    b .l443_1
.l443_0:
    mov w0, #-1
.l443_1:
    ldp x20, x19, [sp, #32]
    ldp x30, x21, [sp, #16]
    add sp, sp, #48
    ret

putwc:
    b fputwc

putwchar:
    mov w1, #1
    b fputwc

fputws:
    sub sp, sp, #304
    stp x29, x30, [sp, #272]
    stp x20, x19, [sp, #288]
    str x0, [sp, #264]
    cbz x0, .l446_0
    mov x19, x1
.l446_1:
    add x0, sp, #8
    add x1, sp, #264
    mov x2, #-1
    mov w3, #256
    bl wcsnrtombs
    tbnz x0, #63, .l446_2
    mov x20, x0
    add x0, sp, #8
    mov w1, #1
    mov x2, x20
    mov x3, x19
    bl fwrite
    cmp x0, x20
    b.ne .l446_2
    ldr x8, [sp, #264]
    cbnz x8, .l446_1
.l446_0:
    mov w0, #1
    b .l446_3
.l446_2:
    mov w0, #-1
.l446_3:
    ldp x20, x19, [sp, #288]
    ldp x29, x30, [sp, #272]
    add sp, sp, #304
    ret

fwide:
    mov w0, w1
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

__lasm_locale_folder:
    str x30, [sp, #-32]!
    stp x20, x19, [sp, #16]
    mov x19, x1
    adrp x1, .l459_0
    add x1, x1, :lo12:.l459_0
    bl stpcpy
    mov x20, x0
.l459_1:
    ldrb w8, [x19]
    cmp w8, #46
    b.gt .l459_2
    cbz w8, .l459_3
    cmp w8, #46
    b.ne .l459_4
    b .l459_5
.l459_2:
    cmp w8, #47
    b.eq .l459_6
    cmp w8, #64
    b.eq .l459_3
.l459_4:
    strb w8, [x20], #1
    add x19, x19, #1
    b .l459_1
.l459_5:
    adrp x8, .l459_7
    add x8, x8, :lo12:.l459_7
.l459_8:
    add x19, x19, #1
.l459_9:
    ldrb w9, [x19]
    orr w10, w9, #0x40
    cmp w10, #64
    b.eq .l459_10
    orr w10, w9, #0x20
    add x19, x19, #1
    sub w11, w10, #97
    cmp w11, #26
    b.lo .l459_11
    sub w12, w9, #48
    cmp w12, #9
    b.hi .l459_9
.l459_11:
    ldrb w12, [x8], #1
    cmp w11, #26
    csel w9, w10, w9, lo
    mov w0, wzr
    sub x19, x19, #1
    cmp w9, w12
    b.eq .l459_8
    b .l459_12
.l459_10:
    ldrb w8, [x8]
    cbnz w8, .l459_6
    adrp x1, .l459_13
    add x1, x1, :lo12:.l459_13
    mov x0, x20
    bl stpcpy
    mov x20, x0
.l459_3:
    mov x0, x19
    mov w1, #47
    bl strchr
    cbz x0, .l459_14
.l459_6:
    mov w0, wzr
    b .l459_12
.l459_14:
    mov x0, x20
    mov x1, x19
    bl strcpy
    mov w0, #1
.l459_12:
    ldp x20, x19, [sp, #16]
    ldr x30, [sp], #32
    ret
    .section .rodata
.l459_0:
    .asciz "/usr/lib/locale/"
.l459_7:
    .asciz "utf8"
.l459_13:
    .asciz ".utf8"
    .balign 4

setlocale:
    stp x29, x30, [sp, #-96]!
    stp x28, x27, [sp, #16]
    stp x26, x25, [sp, #32]
    stp x24, x23, [sp, #48]
    stp x22, x21, [sp, #64]
    stp x20, x19, [sp, #80]
    sub sp, sp, #640
    cmp w0, #12
    b.ls .l460_0
.l460_1:
    mov x19, xzr
    b .l460_2
.l460_0:
    mov w19, w0
    cmp w0, #6
    mov x20, x1
    cbz x1, .l460_3
    mov w8, #13
    csel w25, wzr, w19, eq
    csinc w22, w8, w19, eq
    cmp w25, w22
    b.hs .l460_4
    adrp x21, __lasm_kinds
    add x21, x21, :lo12:__lasm_kinds
    add x24, sp, #8
    mov w23, #18
    mov x26, x25
.l460_5:
    cmp x26, #6
    str xzr, [x24, x26, lsl #3]
    b.eq .l460_6
    ldrb w8, [x20]
    mov x28, x20
    cbnz w8, .l460_7
    adrp x0, .l460_8
    add x0, x0, :lo12:.l460_8
    bl getenv
    cbz x0, .l460_9
    ldrb w8, [x0]
    cbnz w8, .l460_10
.l460_9:
    madd x0, x26, x23, x21
    bl getenv
    cbz x0, .l460_11
    ldrb w8, [x0]
    cbnz w8, .l460_10
.l460_11:
    adrp x0, .l460_12
    add x0, x0, :lo12:.l460_12
    bl getenv
    cbz x0, .l460_13
    ldrb w8, [x0]
.l460_10:
    cmp w8, #0
    adrp x8, .l460_14
    add x8, x8, :lo12:.l460_14
    csel x28, x8, x0, eq
.l460_7:
    mov x0, x28
    bl strlen
    mov x27, x0
    mov x0, x28
    mov w1, #59
    bl strchr
    cbz x0, .l460_15
    madd x27, x26, x23, x21
    mov x0, x27
    bl strlen
    mov x29, x0
.l460_16:
    mov x0, x28
    mov x1, x27
    mov x2, x29
    bl strncmp
    cbnz w0, .l460_17
    ldrb w8, [x28, x29]
    cmp w8, #61
    b.eq .l460_18
.l460_17:
    mov x0, x28
    mov w1, #59
    bl strchr
    cbz x0, .l460_19
    mov x28, x0
    ldrb w8, [x28, #1]!
    cbnz w8, .l460_16
    b .l460_19
.l460_18:
    add x8, x29, x28
    mov x27, xzr
    add x28, x8, #1
.l460_20:
    ldrb w8, [x28, x27]
    cbz w8, .l460_15
    cmp w8, #59
    b.eq .l460_15
    add x27, x27, #1
    b .l460_20
.l460_15:
    cmp x27, #31
    b.hi .l460_19
    add x8, sp, #112
    mov x1, x28
    mov x2, x27
    add x29, x8, x26, lsl #5
    mov x0, x29
    bl memcpy
    mov x0, x29
    adrp x1, .l460_21
    add x1, x1, :lo12:.l460_21
    strb wzr, [x29, x27]
    bl strcmp
    cbz w0, .l460_22
    mov x0, x29
    adrp x1, .l460_23
    add x1, x1, :lo12:.l460_23
    bl strcmp
    cbz w0, .l460_22
    ldrb w8, [x29]
    cbz w8, .l460_6
    mov x0, x29
    adrp x1, .l460_14
    add x1, x1, :lo12:.l460_14
    bl strcmp
    cbz w0, .l460_6
    mov x0, x29
    adrp x1, .l460_24
    add x1, x1, :lo12:.l460_24
    bl strcmp
    cbz w0, .l460_6
    add x0, sp, #536
    mov x1, x29
    bl __lasm_locale_folder
    cbz w0, .l460_25
    add x0, sp, #536
    bl strlen
    madd x1, x26, x23, x21
    add x8, sp, #536
    add x0, x8, x0
    mov w8, #47
    strb w8, [x0], #1
    bl stpcpy
    cmp x26, #5
    b.ne .l460_26
    adrp x1, .l460_27
    add x1, x1, :lo12:.l460_27
    bl strcpy
.l460_26:
    add x0, sp, #536
    add x1, sp, #528
    bl __lasm_whole_file
    cbz x0, .l460_25
    ldr x8, [sp, #528]
    cmp x8, #8
    b.lt .l460_28
    ldr w9, [x0, #4]
    lsl x9, x9, #2
    add x9, x9, #8
    cmp x8, x9
    b.lo .l460_28
    str x0, [x24, x26, lsl #3]
    b .l460_6
.l460_22:
    strb wzr, [x29]
.l460_6:
    add x26, x26, #1
    cmp w22, w26
    b.gt .l460_5
    b .l460_29
.l460_13:
    adrp x28, .l460_14
    add x28, x28, :lo12:.l460_14
    b .l460_7
.l460_3:
    b.ne .l460_30
    mov w20, #1
    adrp x19, __lasm_locale_names
    add x19, x19, :lo12:__lasm_locale_names
    mov w22, #32
    adrp x21, .l460_21
    add x21, x21, :lo12:.l460_21
.l460_31:
    cmp x22, #192
    b.ne .l460_32
    and w20, w20, #0x1
    b .l460_33
.l460_32:
    add x8, x19, x22
    ldrb w10, [x19]
    ldrb w9, [x8]
    cmp w9, #0
    csel x0, x21, x8, eq
    cmp w10, #0
    csel x1, x21, x19, eq
    bl strcmp
    and w8, w20, #0x1
    cmp w0, #0
    csel w20, w8, wzr, eq
.l460_33:
    add x22, x22, #32
    cmp x22, #416
    b.ne .l460_31
    cbz w20, .l460_34
    ldrb w8, [x19]
    cmp w8, #0
    csel x19, x21, x19, eq
    b .l460_2
.l460_30:
    mov w8, w19
    adrp x9, __lasm_locale_names
    add x9, x9, :lo12:__lasm_locale_names
    add x8, x9, x8, lsl #5
    b .l460_35
.l460_34:
    adrp x19, __lasm_locale_name
    add x19, x19, :lo12:__lasm_locale_name
    mov x22, xzr
    adrp x20, __lasm_kinds
    add x20, x20, :lo12:__lasm_kinds
    adrp x23, __lasm_locale_names
    add x23, x23, :lo12:__lasm_locale_names
    mov w24, #61
    mov w25, #59
    mov x0, x19
.l460_36:
    cbz w22, .l460_37
    cmp w22, #6
    b.eq .l460_38
    strb w25, [x0], #1
.l460_37:
    mov x1, x20
    bl stpcpy
    strb w24, [x0], #1
    ldrb w8, [x23]
    cmp w8, #0
    csel x1, x21, x23, eq
    bl stpcpy
.l460_38:
    add x22, x22, #1
    add x20, x20, #18
    add x23, x23, #32
    cmp x22, #13
    b.ne .l460_36
    b .l460_2
.l460_29:
    cmp w25, w22
    b.hs .l460_4
    add x8, sp, #112
    adrp x9, __lasm_locale_names
    add x9, x9, :lo12:__lasm_locale_names
    add x10, sp, #8
    add x21, x8, x25, lsl #5
    adrp x8, __lasm_rules
    add x8, x8, :lo12:__lasm_rules
    add x20, x9, x25, lsl #5
    add x23, x10, w25, uxtw #3
    add x24, x8, w25, uxtw #3
    mov x26, xzr
.l460_39:
    add x8, x25, x26
    cmp x8, #6
    b.eq .l460_40
    ldr x0, [x24, x26, lsl #3]
    bl free
    ldr x8, [x23, x26, lsl #3]
    mov x0, x20
    mov x1, x21
    str x8, [x24, x26, lsl #3]
    bl strcpy
.l460_40:
    add x26, x26, #1
    add x21, x21, #32
    add x20, x20, #32
    add w8, w25, w26
    cmp w22, w8
    b.gt .l460_39
.l460_4:
    adrp x8, __lasm_locale_names
    adrp x10, __lasm_utf8
    ldrb w8, [x8, :lo12:__lasm_locale_names]
    cmp w8, #0
    cset w9, ne
    str w9, [x10, :lo12:__lasm_utf8]
    cbz w8, .l460_41
    adrp x0, __lasm_locale_names
    add x0, x0, :lo12:__lasm_locale_names
    adrp x1, .l460_14
    add x1, x1, :lo12:.l460_14
    bl strcmp
    cbz w0, .l460_42
    adrp x0, __lasm_locale_names
    add x0, x0, :lo12:__lasm_locale_names
    adrp x1, .l460_24
    add x1, x1, :lo12:.l460_24
    bl strcmp
    cbz w0, .l460_42
    adrp x0, __lasm_locale_names
    add x0, x0, :lo12:__lasm_locale_names
    adrp x1, .l460_43
    add x1, x1, :lo12:.l460_43
    mov w2, #3
    bl strncmp
    cbz w0, .l460_44
    adrp x0, __lasm_locale_names
    add x0, x0, :lo12:__lasm_locale_names
    adrp x1, .l460_45
    add x1, x1, :lo12:.l460_45
    mov w2, #5
    bl strncmp
    cbz w0, .l460_44
    adrp x0, __lasm_locale_names
    add x0, x0, :lo12:__lasm_locale_names
    adrp x1, .l460_46
    add x1, x1, :lo12:.l460_46
    mov w2, #6
    bl strncmp
    cbz w0, .l460_44
    adrp x0, __lasm_locale_names
    add x0, x0, :lo12:__lasm_locale_names
    adrp x1, .l460_47
    add x1, x1, :lo12:.l460_47
    mov w2, #5
    bl strncmp
    cbz w0, .l460_44
    adrp x0, __lasm_locale_names
    add x0, x0, :lo12:__lasm_locale_names
    adrp x1, .l460_48
    add x1, x1, :lo12:.l460_48
    mov w2, #5
    bl strncmp
    cbz w0, .l460_49
.l460_50:
    adrp x0, __lasm_locale_names
    add x0, x0, :lo12:__lasm_locale_names
    adrp x1, .l460_51
    add x1, x1, :lo12:.l460_51
    bl strstr
    cbz x0, .l460_52
    mov w8, #2
    b .l460_41
.l460_42:
    mov w8, wzr
    b .l460_41
.l460_49:
    adrp x0, __lasm_locale_names
    add x0, x0, :lo12:__lasm_locale_names
    adrp x1, .l460_53
    add x1, x1, :lo12:.l460_53
    bl strstr
    cbz x0, .l460_50
.l460_44:
    mov w8, #1
.l460_41:
    adrp x9, __lasm_alphabet
    cmp w19, #6
    adrp x20, __lasm_locale_names
    add x20, x20, :lo12:__lasm_locale_names
    str w8, [x9, :lo12:__lasm_alphabet]
    b.ne .l460_54
    mov w19, #1
    mov w22, #32
    adrp x21, .l460_21
    add x21, x21, :lo12:.l460_21
.l460_55:
    cmp x22, #192
    b.ne .l460_56
    and w19, w19, #0x1
    b .l460_57
.l460_56:
    add x8, x20, x22
    ldrb w10, [x20]
    ldrb w9, [x8]
    cmp w9, #0
    csel x0, x21, x8, eq
    cmp w10, #0
    csel x1, x21, x20, eq
    bl strcmp
    and w8, w19, #0x1
    cmp w0, #0
    csel w19, w8, wzr, eq
.l460_57:
    add x22, x22, #32
    cmp x22, #416
    b.ne .l460_55
    cbz w19, .l460_58
    ldrb w8, [x20]
    cmp w8, #0
    csel x19, x21, x20, eq
    b .l460_2
.l460_54:
    mov w8, w19
    add x8, x20, x8, lsl #5
.l460_35:
    ldrb w9, [x8]
    cmp w9, #0
    adrp x9, .l460_21
    add x9, x9, :lo12:.l460_21
    csel x19, x9, x8, eq
.l460_2:
    mov x0, x19
    add sp, sp, #640
    ldp x20, x19, [sp, #80]
    ldp x22, x21, [sp, #64]
    ldp x24, x23, [sp, #48]
    ldp x26, x25, [sp, #32]
    ldp x28, x27, [sp, #16]
    ldp x29, x30, [sp], #96
    ret
.l460_58:
    adrp x19, __lasm_locale_name
    add x19, x19, :lo12:__lasm_locale_name
    mov x22, xzr
    adrp x20, __lasm_kinds
    add x20, x20, :lo12:__lasm_kinds
    adrp x23, __lasm_locale_names
    add x23, x23, :lo12:__lasm_locale_names
    mov w24, #61
    mov w25, #59
    mov x0, x19
.l460_59:
    cbz w22, .l460_60
    cmp w22, #6
    b.eq .l460_61
    strb w25, [x0], #1
.l460_60:
    mov x1, x20
    bl stpcpy
    strb w24, [x0], #1
    ldrb w8, [x23]
    cmp w8, #0
    csel x1, x21, x23, eq
    bl stpcpy
.l460_61:
    add x22, x22, #1
    add x20, x20, #18
    add x23, x23, #32
    cmp x22, #13
    b.ne .l460_59
    b .l460_2
.l460_52:
    adrp x0, __lasm_locale_names
    add x0, x0, :lo12:__lasm_locale_names
    adrp x1, .l460_62
    add x1, x1, :lo12:.l460_62
    bl strstr
    cmp x0, #0
    cset w8, ne
    lsl w8, w8, #1
    b .l460_41
.l460_28:
    bl free
.l460_25:
    add x8, sp, #8
    str xzr, [x8, x26, lsl #3]
.l460_19:
    cmp w25, w26
    b.ge .l460_1
    sxtw x8, w26
    add x9, sp, #8
    sub x19, x9, #8
.l460_63:
    ldr x0, [x19, x8, lsl #3]
    sub x20, x8, #1
    bl free
    cmp x20, x25
    mov x8, x20
    b.gt .l460_63
    b .l460_1
    .section .rodata
.l460_8:
    .asciz "LC_ALL"
.l460_12:
    .asciz "LANG"
.l460_14:
    .asciz "C.UTF-8"
.l460_21:
    .asciz "C"
.l460_23:
    .asciz "POSIX"
.l460_24:
    .asciz "C.utf8"
.l460_27:
    .asciz "/SYS_LC_MESSAGES"
.l460_43:
    .asciz "tr_"
.l460_45:
    .asciz "az_AZ"
.l460_46:
    .asciz "crh_UA"
.l460_47:
    .asciz "ku_TR"
.l460_48:
    .asciz "tt_RU"
.l460_51:
    .asciz "_ET"
.l460_53:
    .asciz "@iqtelif"
.l460_62:
    .asciz "_ER"
    .balign 4

localeconv:
    adrp x8, __lasm_rules+8
    ldr x9, [x8, :lo12:__lasm_rules+8]
    cbz x9, .l461_0
    ldr w8, [x9, #8]
    add x8, x9, x8
    b .l461_1
.l461_0:
    adrp x8, .l461_2
    add x8, x8, :lo12:.l461_2
.l461_1:
    adrp x12, __lasm_conventions
    mov x10, xzr
    adrp x11, .l461_3
    add x11, x11, :lo12:.l461_3
    str x8, [x12, :lo12:__lasm_conventions]
    add x12, x9, #12
    adrp x8, __lasm_conventions
    add x8, x8, :lo12:__lasm_conventions
.l461_4:
    cbz x9, .l461_5
    ldr w13, [x12, x10, lsl #2]
    add x13, x9, x13
    b .l461_6
.l461_5:
    mov x13, x11
.l461_6:
    add x14, x8, x10, lsl #3
    add x10, x10, #1
    cmp x10, #2
    str x13, [x14, #8]
    b.ne .l461_4
    adrp x9, __lasm_rules+32
    mov x11, xzr
    adrp x12, .l461_3
    add x12, x12, :lo12:.l461_3
    ldr x9, [x9, :lo12:__lasm_rules+32]
    add x10, x9, #8
.l461_7:
    cbz x9, .l461_8
    ldr w13, [x10, x11, lsl #2]
    add x13, x9, x13
    b .l461_9
.l461_8:
    mov x13, x12
.l461_9:
    add x14, x8, x11, lsl #3
    add x11, x11, #1
    cmp x11, #7
    str x13, [x14, #24]
    b.ne .l461_7
    adrp x13, __lasm_conventions+16
    add x13, x13, :lo12:__lasm_conventions+16
    mov w16, #127
    ldr x14, [x13]
    mov x11, xzr
    ldrb w15, [x14]
    bics wzr, w16, w15
    ldr x15, [x13, #40]
    csel x14, x12, x14, eq
    str x14, [x13]
    ldrb w14, [x15]
    bics wzr, w16, w14
    mov w14, #255
    csel x12, x12, x15, eq
    str x12, [x13, #40]
    mov w12, #32
    mov w13, #28
.l461_10:
    cbz x9, .l461_11
    cmp x11, #8
    csel x15, x13, x12, lo
    add x15, x10, x15
    ldr w15, [x15, x11, lsl #2]
    ldrb w15, [x9, x15]
    bics wzr, w14, w15
    b.ne .l461_12
.l461_11:
    mov w15, #127
.l461_12:
    add x16, x8, x11
    add x11, x11, #1
    cmp x11, #14
    strb w15, [x16, #80]
    b.ne .l461_10
    adrp x0, __lasm_conventions
    add x0, x0, :lo12:__lasm_conventions
    ret
    .section .rodata
.l461_2:
    .asciz "."
.l461_3:
    .zero 1
    .balign 4

__lasm_c_time_text:
    sub w8, w0, #85
    cmp w0, #110
    sub w9, w0, #121
    csel w8, w8, w0, gt
    cmp w0, #134
    csel w8, w9, w8, gt
    cmp w8, #39
    b.gt .l462_0
    mov w9, #10
    adrp x10, __lasm_time_names
    add x10, x10, :lo12:__lasm_time_names
    smaddl x0, w8, w9, x10
    ret
.l462_0:
    cmp w8, #41
    b.le .l462_1
    cmp w8, #42
    b.eq .l462_2
    cmp w8, #43
    b.eq .l462_3
    cmp w8, #108
    b.ne .l462_4
    adrp x0, .l462_5
    add x0, x0, :lo12:.l462_5
    ret
.l462_1:
    cmp w8, #40
    b.eq .l462_6
    cmp w8, #41
    b.ne .l462_4
    adrp x0, .l462_7
    add x0, x0, :lo12:.l462_7
    ret
.l462_2:
    adrp x0, .l462_8
    add x0, x0, :lo12:.l462_8
    ret
.l462_3:
    adrp x0, .l462_9
    add x0, x0, :lo12:.l462_9
    ret
.l462_6:
    adrp x0, .l462_10
    add x0, x0, :lo12:.l462_10
    ret
.l462_4:
    adrp x0, .l462_11
    add x0, x0, :lo12:.l462_11
    ret
    .section .rodata
.l462_5:
    .asciz "%a %b %e %H:%M:%S %Z %Y"
.l462_7:
    .asciz "%m/%d/%y"
.l462_8:
    .asciz "%H:%M:%S"
.l462_9:
    .asciz "%I:%M:%S %p"
.l462_10:
    .asciz "%a %b %e %H:%M:%S %Y"
.l462_11:
    .zero 1
    .balign 4

__lasm_time_text:
    adrp x8, __lasm_rules+16
    ldr x8, [x8, :lo12:__lasm_rules+16]
    cbz x8, .l463_0
    ldr w9, [x8, #4]
    cmp w9, w0
    b.ls .l463_1
    add x9, x8, w0, sxtw #2
    ldr w9, [x9, #8]
    add x0, x8, x9
    ret
.l463_0:
    b __lasm_c_time_text
.l463_1:
    adrp x0, .l463_2
    add x0, x0, :lo12:.l463_2
    ret
    .section .rodata
.l463_2:
    .zero 1
    .balign 4

nl_langinfo:
    lsr w9, w0, #16
    mov w8, w0
    adrp x0, .l464_0
    add x0, x0, :lo12:.l464_0
    cmp w9, #12
    b.hi .l464_1
    cmp w9, #6
    b.eq .l464_1
    adrp x10, __lasm_utf8
    adrp x11, .l464_2
    add x11, x11, :lo12:.l464_2
    ldr w10, [x10, :lo12:__lasm_utf8]
    cmp w10, #0
    adrp x10, .l464_3
    add x10, x10, :lo12:.l464_3
    ccmp w8, #14, #0, eq
    csel x10, x11, x10, eq
    cmp w8, #14
    b.ne .l464_4
    mov x0, x10
    ret
.l464_4:
    cmp w9, #2
    and w8, w8, #0xffff
    b.ne .l464_5
    adrp x9, __lasm_rules+16
    ldr x9, [x9, :lo12:__lasm_rules+16]
    cbz x9, .l464_6
    ldr w10, [x9, #4]
    cmp w10, w8
    b.ls .l464_1
    add x8, x9, w8, uxtw #2
    ldr w8, [x8, #8]
    add x0, x9, x8
    ret
.l464_5:
    adrp x10, __lasm_rules
    add x10, x10, :lo12:__lasm_rules
    ldr x10, [x10, w9, uxtw #3]
    cbz x10, .l464_7
    ldr w9, [x10, #4]
    cmp w8, w9
    b.hs .l464_1
    add x8, x10, w8, uxtw #2
    ldr w8, [x8, #8]
    add x0, x10, x8
    ret
.l464_6:
    mov w0, w8
    b __lasm_c_time_text
.l464_7:
    cmp w9, #1
    b.ne .l464_8
    cbnz w8, .l464_8
    adrp x0, .l464_9
    add x0, x0, :lo12:.l464_9
    ret
.l464_8:
    cmp w9, #5
    b.ne .l464_10
    cmp w8, #1
    b.hi .l464_10
    adrp x9, .l464_11
    add x9, x9, :lo12:.l464_11
    cmp w8, #0
    adrp x8, .l464_12
    add x8, x8, :lo12:.l464_12
    csel x0, x8, x9, ne
    ret
.l464_10:
    cmp w8, #15
    adrp x8, .l464_13
    add x8, x8, :lo12:.l464_13
    ccmp w9, #4, #0, eq
    csel x0, x8, x0, eq
.l464_1:
    ret
    .section .rodata
.l464_0:
    .zero 1
.l464_2:
    .asciz "ANSI_X3.4-1968"
.l464_3:
    .asciz "UTF-8"
.l464_9:
    .asciz "."
.l464_11:
    .asciz "^[yY]"
.l464_12:
    .asciz "^[nN]"
.l464_13:
    .asciz "-"
    .balign 4

strcoll:
    adrp x8, __lasm_rules+24
    mov x2, x1
    ldr x8, [x8, :lo12:__lasm_rules+24]
    cbz x8, .l465_0
    adrp x9, __lasm_locale_names+96
    add x9, x9, :lo12:__lasm_locale_names+96
    mov x1, x0
    mov x0, x9
    mov w8, #4093
    mov w3, #1
    mov x4, xzr
    mov x5, xzr
    svc #0
    ret
.l465_0:
    mov x1, x2
    b strcmp

strxfrm:
    str x30, [sp, #-48]!
    adrp x8, __lasm_rules+24
    stp x22, x21, [sp, #16]
    mov x21, x0
    ldr x8, [x8, :lo12:__lasm_rules+24]
    stp x20, x19, [sp, #32]
    mov x20, x2
    mov x19, x1
    cbz x8, .l466_0
    adrp x0, __lasm_locale_names+96
    add x0, x0, :lo12:__lasm_locale_names+96
    mov w8, #4092
    mov x1, x19
    mov x2, x21
    mov x3, x20
    mov w4, #1
    mov x5, xzr
    svc #0
    b .l466_1
.l466_0:
    mov x0, x19
    bl strlen
    mov x22, x0
    cbz x20, .l466_2
    cmp x22, x20
    mov x0, x21
    mov x1, x19
    csinc x2, x20, x22, hs
    bl memcpy
.l466_2:
    mov x0, x22
.l466_1:
    ldp x20, x19, [sp, #32]
    ldp x22, x21, [sp, #16]
    ldr x30, [sp], #48
    ret

wcscoll:
    adrp x8, __lasm_rules+24
    mov x2, x1
    ldr x8, [x8, :lo12:__lasm_rules+24]
    cbz x8, .l467_0
    adrp x9, __lasm_locale_names+96
    add x9, x9, :lo12:__lasm_locale_names+96
    mov x1, x0
    mov x0, x9
    mov w8, #4093
    mov w3, #4
    mov x4, xzr
    mov x5, xzr
    svc #0
    ret
.l467_0:
    mov x1, x2
    b wcscmp

wcsxfrm:
    str x30, [sp, #-48]!
    adrp x8, __lasm_rules+24
    stp x22, x21, [sp, #16]
    mov x21, x0
    ldr x8, [x8, :lo12:__lasm_rules+24]
    stp x20, x19, [sp, #32]
    mov x20, x2
    mov x19, x1
    cbz x8, .l468_0
    adrp x0, __lasm_locale_names+96
    add x0, x0, :lo12:__lasm_locale_names+96
    mov w8, #4092
    mov x1, x19
    mov x2, x21
    mov x3, x20
    mov w4, #4
    mov x5, xzr
    svc #0
    b .l468_1
.l468_0:
    mov x0, x19
    bl wcslen
    mov x22, x0
    cbz x20, .l468_2
    cmp x22, x20
    mov x0, x21
    mov x1, x19
    csinc x8, x20, x22, hs
    lsl x2, x8, #2
    bl memcpy
.l468_2:
    mov x0, x22
.l468_1:
    ldp x20, x19, [sp, #32]
    ldp x22, x21, [sp, #16]
    ldr x30, [sp], #48
    ret

__lasm_money_put:
    ldrb w10, [x1]
    cbz w10, .l469_0
    ldr x8, [x0]
    add x9, x1, #1
.l469_1:
    ldr x11, [x0, #8]
    cmp x8, x11
    b.hs .l469_2
    strb w10, [x8]
    ldr x8, [x0]
.l469_2:
    add x8, x8, #1
    str x8, [x0]
    ldrb w10, [x9], #1
    cbnz w10, .l469_1
.l469_0:
    ret

vstrfmon:
    str d8, [sp, #-112]!
    stp x29, x30, [sp, #16]
    add x29, sp, #16
    stp x28, x27, [sp, #32]
    stp x26, x25, [sp, #48]
    stp x24, x23, [sp, #64]
    stp x22, x21, [sp, #80]
    stp x20, x19, [sp, #96]
    sub sp, sp, #272
    ldp q0, q1, [x3]
    add x8, x0, x1
    ldrb w9, [x2]
    stp x0, x8, [x29, #-40]
    stp q0, q1, [x29, #-80]
    cbz w9, .l470_0
    sub x8, x29, #24
    mov x20, x2
    mov w28, #10
    stur x0, [x8, #-256]
    adrp x8, .l470_1
    ldr q0, [x8, :lo12:.l470_1]
    sub x8, x29, #16
    stur q0, [x8, #-256]
.l470_2:
    sturb wzr, [x29, #-3]
    ldrb w8, [x20]
    sturb w9, [x29, #-4]
    cmp w8, #37
    b.ne .l470_3
    ldrb w21, [x20, #1]!
    cmp w21, #37
    b.ne .l470_4
.l470_3:
    sub x0, x29, #40
    sub x1, x29, #4
    bl __lasm_money_put
    b .l470_5
.l470_4:
    mov w11, #255
    mov w12, wzr
    mov w22, wzr
    mov w27, #32
    mov w23, #1
    mov w19, #1
.l470_6:
    cmp w21, #44
    b.gt .l470_7
    cmp w21, #33
    b.eq .l470_8
    cmp w21, #40
    b.eq .l470_9
    cmp w21, #43
    b.eq .l470_10
    b .l470_11
.l470_7:
    cmp w21, #45
    b.eq .l470_12
    cmp w21, #61
    b.eq .l470_13
    cmp w21, #94
    b.ne .l470_11
    mov w19, wzr
    b .l470_10
.l470_8:
    mov w23, wzr
    b .l470_10
.l470_12:
    mov w12, #1
    b .l470_10
.l470_9:
    mov w22, #1
    b .l470_10
.l470_13:
    mov x8, x20
    ldrb w9, [x8, #1]!
    cbz w9, .l470_14
    mov w27, w9
    mov x20, x8
.l470_10:
    ldrb w21, [x20, #1]!
    b .l470_6
.l470_11:
    sub w8, w21, #48
    cmp w8, #9
    b.hi .l470_15
    mov x24, xzr
    mov w8, w21
.l470_16:
    mul x9, x24, x28
    ldrb w21, [x20, #1]!
    add x8, x9, w8, uxtw
    sub w9, w21, #48
    cmp w9, #10
    sub x24, x8, #48
    mov w8, w21
    b.lo .l470_16
    b .l470_17
.l470_14:
    mov x24, xzr
    mov w21, #61
    mov x25, #-1
    b .l470_18
.l470_15:
    mov x24, xzr
.l470_17:
    cmp w21, #35
    b.ne .l470_19
    ldrb w21, [x20, #1]!
    sub w8, w21, #48
    cmp w8, #9
    b.hi .l470_20
    mov x25, xzr
.l470_21:
    mul x8, x25, x28
    add x8, x8, w21, uxtw
    ldrb w21, [x20, #1]!
    sub w9, w21, #48
    sub x25, x8, #48
    cmp w9, #10
    b.lo .l470_21
    b .l470_22
.l470_19:
    mov x25, #-1
    b .l470_22
.l470_20:
    mov x25, xzr
.l470_22:
    cmp w21, #46
    b.ne .l470_18
    ldrb w21, [x20, #1]!
    sub w8, w21, #48
    cmp w8, #9
    b.hi .l470_23
    mov x26, xzr
.l470_24:
    mul x8, x26, x28
    add x8, x8, w21, uxtw
    ldrb w21, [x20, #1]!
    sub w9, w21, #48
    sub x26, x8, #48
    cmp w9, #10
    b.lo .l470_24
    b .l470_25
.l470_18:
    mov x26, #-1
.l470_25:
    cmp w21, #76
    cinc x20, x20, eq
    ldrb w13, [x20]
    cmp w13, #105
    b.eq .l470_26
    cmp w13, #110
    b.ne .l470_27
.l470_26:
    tbz x26, #63, .l470_28
    adrp x8, __lasm_rules+32
    ldr x8, [x8, :lo12:__lasm_rules+32]
    cbz x8, .l470_29
    cmp w13, #105
    mov w9, #28
    mov w10, #32
    csel x9, x10, x9, ne
    add x9, x8, x9
    ldr w9, [x9, #8]
    ldrb w8, [x8, x9]
    bics wzr, w11, w8
    b.eq .l470_29
    and x26, x8, #0xff
    b .l470_28
.l470_29:
    mov w26, #2
.l470_28:
    ldursw x8, [x29, #-52]
    cmp w21, #76
    stur w13, [x29, #-132]
    stur w12, [x29, #-236]
    b.ne .l470_30
    tbz w8, #31, .l470_31
    add w9, w8, #16
    cmn w8, #16
    stur w9, [x29, #-52]
    b.hi .l470_31
    ldur x9, [x29, #-64]
    add x8, x9, x8
    b .l470_32
.l470_30:
    tbz w8, #31, .l470_33
    add w9, w8, #16
    cmn w8, #16
    stur w9, [x29, #-52]
    b.hi .l470_33
    ldur x9, [x29, #-64]
    add x8, x9, x8
    b .l470_34
.l470_31:
    ldur x8, [x29, #-80]
    add x8, x8, #15
    and x8, x8, #0xfffffffffffffff0
    add x9, x8, #16
    stur x9, [x29, #-80]
.l470_32:
    ldr q0, [x8]
    stp q0, q0, [x29, #-128]
    ldur x8, [x29, #-104]
    ldurb w9, [x29, #-113]
    cmp x8, #0
    eor w9, w9, #0x80
    sturb w9, [x29, #-113]
    b.ge .l470_35
    ldur q0, [x29, #-128]
.l470_35:
    stur q0, [x29, #-160]
    lsr x8, x8, #63
    mov x0, xzr
    ldur q0, [x29, #-160]
    mov x1, xzr
    adrp x2, .l470_36
    add x2, x2, :lo12:.l470_36
    mov w3, w26
    stur x8, [x29, #-200]
    bl snprintf
    ldur q0, [x29, #-160]
    movi d8, #0000000000000000
    b .l470_37
.l470_33:
    ldur x8, [x29, #-80]
    add x9, x8, #8
    stur x9, [x29, #-80]
.l470_34:
    ldr d0, [x8]
    mov x0, xzr
    mov x1, xzr
    adrp x2, .l470_38
    add x2, x2, :lo12:.l470_38
    mov w3, w26
    fneg d1, d0
    fmov x8, d0
    cmp x8, #0
    lsr x28, x8, #63
    fcsel d8, d1, d0, lt
    fmov d0, d8
    bl snprintf
    sub x8, x29, #16
    stur x28, [x29, #-200]
    ldur q0, [x8, #-256]
.l470_37:
    sxtw x11, w0
    mov x8, sp
    mov x10, sp
    stur x8, [x29, #-208]
    add x8, x11, #16
    and x9, x8, #0xfffffffffffffff0
    sub x10, x10, x9
    mov sp, x10
    add x8, x8, w0, sxtw #2
    mov x9, sp
    and x8, x8, #0xfffffffffffffff0
    sub x8, x9, x8
    stp x8, x10, [x29, #-184]
    mov sp, x8
    cmp w21, #76
    add x1, x11, #1
    mov x0, x10
    stur x11, [x29, #-160]
    b.ne .l470_39
    adrp x2, .l470_36
    add x2, x2, :lo12:.l470_36
    mov w3, w26
    bl snprintf
    b .l470_40
.l470_39:
    fmov d0, d8
    adrp x2, .l470_38
    add x2, x2, :lo12:.l470_38
    mov w3, w26
    bl snprintf
.l470_40:
    adrp x8, __lasm_rules+32
    ldr x8, [x8, :lo12:__lasm_rules+32]
    cbz w19, .l470_41
    ldur x2, [x29, #-160]
    ldur x1, [x29, #-176]
    cbz x8, .l470_42
    ldr w9, [x8, #24]
    add x19, x8, x9
    b .l470_43
.l470_41:
    adrp x9, .l470_44
    add x9, x9, :lo12:.l470_44
    ldur x2, [x29, #-160]
    ldur x1, [x29, #-176]
    mov x19, x9
    mov x21, x9
    stur x9, [x29, #-232]
    cbz x8, .l470_45
.l470_43:
    ldp w10, w9, [x8, #16]
    add x21, x8, x9
    add x8, x8, x10
    b .l470_46
.l470_42:
    adrp x8, .l470_44
    add x8, x8, :lo12:.l470_44
    mov x21, x8
    mov x19, x8
.l470_46:
    stur x8, [x29, #-232]
.l470_45:
    cbz x26, .l470_47
    adrp x8, __lasm_rules+8
    ldr x8, [x8, :lo12:__lasm_rules+8]
    cbz x8, .l470_48
    ldr w9, [x8, #8]
    add x0, x8, x9
    b .l470_49
.l470_48:
    adrp x0, .l470_50
    add x0, x0, :lo12:.l470_50
.l470_49:
    bl strlen
    ldur x9, [x29, #-160]
    add x8, x26, x0
    ldur x1, [x29, #-176]
    sub x2, x9, x8
.l470_47:
    ldrb w8, [x1]
    sub w8, w8, #58
    cmn w8, #10
    stur w8, [x29, #-224]
    b.hs .l470_51
    ldur x28, [x29, #-184]
    mov x0, x28
    bl strcpy
    ldur x0, [x29, #-160]
    b .l470_52
.l470_51:
    ldur x28, [x29, #-184]
    mov x3, x19
    mov x4, x21
    mov w5, wzr
    mov x0, x28
    bl __lasm_grouped
.l470_52:
    adrp x8, __lasm_rules+32
    ldur w10, [x29, #-132]
    mov w9, #32
    ldr x8, [x8, :lo12:__lasm_rules+32]
    strb wzr, [x28, x0]
    stur xzr, [x29, #-88]
    sturh w9, [x29, #-8]
    cbz x8, .l470_53
    cmp w10, #105
    cset w9, ne
    add x9, x8, w9, uxtw #2
    ldr w9, [x9, #8]
    add x1, x8, x9
    b .l470_54
.l470_53:
    adrp x1, .l470_44
    add x1, x1, :lo12:.l470_44
.l470_54:
    mov w28, #10
    cmp w10, #105
    stur w27, [x29, #-212]
    b.eq .l470_55
    mov w27, w23
    mov w21, #9
    b .l470_56
.l470_55:
    ldrb w8, [x1]
    cbz w8, .l470_57
    sub x0, x29, #88
    mov w2, #3
    bl memcpy
    adrp x8, __lasm_rules+32
    ldr x8, [x8, :lo12:__lasm_rules+32]
    cbz x8, .l470_58
    ldr w9, [x8, #8]
    add x8, x8, x9
    b .l470_59
.l470_57:
    mov w27, w23
    b .l470_60
.l470_23:
    mov x26, xzr
    b .l470_25
.l470_58:
    adrp x8, .l470_44
    add x8, x8, :lo12:.l470_44
.l470_59:
    ldrb w8, [x8, #3]
    mov w27, w23
    sub x1, x29, #88
    sturb w8, [x29, #-8]
.l470_60:
    mov w21, #16
.l470_56:
    mov x0, x1
    mov x23, x1
    bl strlen
    adrp x8, __lasm_rules+32
    cmp w27, #0
    mov x1, x0
    ldr x10, [x8, :lo12:__lasm_rules+32]
    adrp x8, .l470_44
    add x8, x8, :lo12:.l470_44
    csel x8, x23, x8, ne
    stur w27, [x29, #-216]
    stp x23, x8, [x29, #-256]
    cbz x10, .l470_61
    ldur x18, [x29, #-200]
    add x8, x10, w18, uxtw #2
    ldr w8, [x8, #28]
    add x9, x10, x8
    cbz w18, .l470_62
    ldrb w8, [x9]
    cmp w8, #0
    adrp x8, .l470_63
    add x8, x8, :lo12:.l470_63
    csel x9, x8, x9, eq
.l470_62:
    add w8, w21, w18, lsl #1
    stur x9, [x29, #-192]
    mov w11, #255
    ldur w15, [x29, #-132]
    add x8, x10, w8, uxtw #2
    ldp w9, w8, [x8, #8]
    ldrb w9, [x10, x9]
    ldrb w8, [x10, x8]
    tst w9, #0xff
    cset w23, ne
    bics wzr, w11, w8
    csel w9, wzr, w8, eq
    cmp w22, #0
    cset w12, eq
    cbz w22, .l470_64
    cmp w18, #0
    mov w8, #20
    mov w11, #24
    csel x8, x11, x8, eq
    cset w11, eq
    add x8, x10, x8
    orr w11, w21, w11, lsl #1
    ldr w8, [x8, #8]
    add x0, x10, x8
    mov w8, wzr
    cbz w18, .l470_65
    mov w12, wzr
    mov w13, #1
    mov w14, #255
    stur wzr, [x29, #-132]
    stur w13, [x29, #-220]
    b .l470_66
.l470_61:
    cmp w22, #0
    ldur x18, [x29, #-200]
    mov w11, wzr
    cset w21, eq
    stur w21, [x29, #-132]
    cbz w18, .l470_67
    adrp x10, .l470_63
    add x10, x10, :lo12:.l470_63
    mov w8, wzr
    stur x10, [x29, #-192]
    mov w10, #1
    mov w9, wzr
    mov w2, #1
    adrp x0, .l470_44
    add x0, x0, :lo12:.l470_44
    stur w10, [x29, #-220]
    b .l470_68
.l470_64:
    cmp w15, #105
    mov w13, #20
    mov w8, #13
    csel w8, w8, w13, ne
    add w8, w18, w8
    add x8, x10, w8, uxtw #2
    ldr w8, [x8, #8]
    ldrb w8, [x10, x8]
    bics wzr, w11, w8
    mov w11, #24
    csinc w8, w8, wzr, ne
    cmp w18, #0
    csel x11, x11, x13, eq
    cset w13, eq
    and w8, w8, #0xff
    add x11, x10, x11
    ldr w14, [x11, #8]
    orr w11, w21, w13, lsl #1
    add x0, x10, x14
    mov w14, #255
    cbz w18, .l470_69
    mov w12, #1
    stur w8, [x29, #-132]
    mov w8, wzr
    stur w12, [x29, #-220]
    b .l470_66
.l470_65:
    mov w14, #255
.l470_69:
    stur w8, [x29, #-132]
    ldrb w8, [x0]
    stur wzr, [x29, #-220]
    cmp w8, #0
    adrp x8, .l470_63
    add x8, x8, :lo12:.l470_63
    csel x0, x8, x0, eq
    mov w8, #1
.l470_66:
    add x11, x10, w11, uxtw #2
    ldp w13, w11, [x11, #8]
    ldrb w13, [x10, x13]
    ldrb w11, [x10, x11]
    tst w13, #0xff
    cset w2, ne
    bics wzr, w14, w11
    csel w11, wzr, w11, eq
    cbz w12, .l470_70
    cmp w15, #105
    mov w12, #20
    mov w13, #13
    csel w12, w13, w12, ne
    add w12, w8, w12
    add x12, x10, w12, uxtw #2
    ldr w12, [x12, #8]
    ldrb w10, [x10, x12]
    bics wzr, w14, w10
    csinc w10, w10, wzr, ne
    and w21, w10, #0xff
    b .l470_71
.l470_70:
    mov w21, wzr
    b .l470_71
.l470_67:
    cmp w22, #0
    adrp x8, .l470_44
    add x8, x8, :lo12:.l470_44
    stur wzr, [x29, #-220]
    mov w9, wzr
    mov w2, #1
    cset w21, eq
    stur x8, [x29, #-192]
    adrp x0, .l470_63
    add x0, x0, :lo12:.l470_63
    mov w8, #1
.l470_68:
    mov w23, #1
.l470_71:
    ldur x22, [x29, #-40]
    and w9, w9, #0xff
    stur w9, [x29, #-164]
    tbnz x25, #63, .l470_72
    cmp x25, #2
    b.lo .l470_73
    ldrb w9, [x19]
    mov w12, #1
    mov x28, x25
    sub w10, w9, #1
.l470_74:
    cmp w10, #125
    mov x16, x9
    mov x14, x12
    mov x15, x19
    b.hi .l470_75
.l470_76:
    sub x14, x14, x16
    cmp x14, #1
    cset w13, lt
    b.lt .l470_77
    mov x16, x15
    ldrb w17, [x16, #1]!
    cmp w17, #0
    csel x15, x15, x16, eq
    ldrb w16, [x15]
    sub w17, w16, #1
    cmp w17, #126
    b.lo .l470_76
    b .l470_78
.l470_75:
    mov w13, wzr
.l470_78:
    mov w14, #1
.l470_77:
    cmp x14, #0
    add x12, x12, #1
    csel w13, wzr, w13, ne
    cmp x12, x25
    add x28, x28, x13
    b.ne .l470_74
    b .l470_79
.l470_73:
    mov x28, x25
.l470_79:
    cmp w21, #2
    and w25, w11, #0xff
    b.hs .l470_80
    cbnz w21, .l470_81
    mov w10, w8
    b .l470_82
.l470_80:
    csel w8, wzr, w2, eq
    tbz w8, #0, .l470_83
.l470_81:
    mov x19, x1
    mov w27, w2
    bl strlen
    ldur x18, [x29, #-200]
    mov w2, w27
    mov x1, x19
    mov x10, x0
    b .l470_84
.l470_83:
    mov x10, xzr
.l470_84:
    cmp w21, #4
    b.eq .l470_85
.l470_82:
    cbz w25, .l470_85
    cmp w25, #1
    b.eq .l470_85
    and w25, w21, #0x1
.l470_85:
    cmp w25, #0
    cinc x8, x1, ne
    cmp w2, #0
    csel x21, x8, xzr, ne
    ldur w8, [x29, #-132]
    cmp w8, #2
    b.hs .l470_86
    ldur w25, [x29, #-164]
    cbnz w8, .l470_87
    mov w0, w18
    b .l470_88
.l470_86:
    ldur w25, [x29, #-164]
    csel w8, wzr, w23, le
    tbz w8, #0, .l470_89
.l470_87:
    ldur x0, [x29, #-192]
    mov x19, x22
    mov w22, w23
    mov x27, x1
    mov x23, x10
    bl strlen
    mov x10, x23
    mov x1, x27
    mov w23, w22
    mov x22, x19
    b .l470_90
.l470_89:
    mov x0, xzr
.l470_90:
    ldur w8, [x29, #-132]
    cmp w8, #4
    mov w8, w25
    b.eq .l470_91
.l470_88:
    cbz w25, .l470_92
    cmp w25, #1
    b.ne .l470_93
    mov w8, w25
    b .l470_91
.l470_92:
    mov w8, wzr
    b .l470_91
.l470_93:
    ldur w8, [x29, #-132]
    and w8, w8, #0x1
.l470_91:
    cmp w8, #0
    add x9, x21, x10
    csetm x8, ne
    cmp w23, #0
    sub x9, x9, x0
    sub x8, x8, x1
    csel x8, x8, xzr, ne
    add x9, x9, x8
    cmp x9, #1
    b.lt .l470_94
    add x8, x8, x21
    adrp x21, .l470_95
    add x21, x21, :lo12:.l470_95
    add x8, x8, x10
    sub x8, x8, x0
    add x19, x8, #1
.l470_96:
    sub x0, x29, #40
    mov x1, x21
    bl __lasm_money_put
    sub x19, x19, #1
    cmp x19, #1
    b.hi .l470_96
.l470_94:
    mov x25, x28
    mov w28, #10
.l470_72:
    ldur w21, [x29, #-132]
    ldur w8, [x29, #-220]
    cmp w21, #0
    csel w19, wzr, w8, ne
    tbz w19, #0, .l470_97
    sub x0, x29, #40
    adrp x1, .l470_98
    add x1, x1, :lo12:.l470_98
    bl __lasm_money_put
    tbz w23, #0, .l470_99
.l470_100:
    ldur x1, [x29, #-248]
    sub x0, x29, #40
    bl __lasm_money_put
.l470_101:
    ldur w8, [x29, #-216]
    mov w21, wzr
    cbz w8, .l470_102
    ldur w8, [x29, #-164]
    cmp w8, #1
    b.ne .l470_102
    sub x0, x29, #40
    sub x1, x29, #8
.l470_103:
    bl __lasm_money_put
.l470_104:
    mov w21, wzr
    b .l470_102
.l470_97:
    tbz w23, #0, .l470_105
    and w8, w21, #0xfffffffd
    sub x0, x29, #40
    cmp w8, #1
    b.ne .l470_106
    ldur x1, [x29, #-192]
    bl __lasm_money_put
    ldur w8, [x29, #-164]
    cmp w8, #2
    b.ne .l470_100
    sub x0, x29, #40
    adrp x1, .l470_95
    add x1, x1, :lo12:.l470_95
    bl __lasm_money_put
    b .l470_100
.l470_105:
    cmp w21, #1
    b.ne .l470_99
    ldur x1, [x29, #-192]
    sub x0, x29, #40
    bl __lasm_money_put
    b .l470_102
.l470_99:
    mov w21, #1
.l470_102:
    ldur x27, [x29, #-184]
    ldur w8, [x29, #-212]
    ldrb w9, [x27]
    sturb w8, [x29, #-4]
    mov x8, xzr
    cbz w9, .l470_107
    add x10, x27, #1
.l470_108:
    and w11, w9, #0xc0
    ldrb w9, [x10], #1
    cmp w11, #128
    cinc x8, x8, ne
    cbnz w9, .l470_108
.l470_107:
    sub x8, x25, x8
    cmp x8, #1
    b.lt .l470_109
    add x25, x8, #1
.l470_110:
    sub x0, x29, #40
    sub x1, x29, #4
    bl __lasm_money_put
    sub x25, x25, #1
    cmp x25, #1
    b.hi .l470_110
.l470_109:
    sub x0, x29, #40
    mov x1, x27
    bl __lasm_money_put
    cbz x26, .l470_111
    ldur w8, [x29, #-224]
    cmn w8, #10
    b.lo .l470_111
    ldur x1, [x29, #-232]
    ldrb w8, [x1]
    cbnz w8, .l470_112
    adrp x8, __lasm_rules+8
    ldr x8, [x8, :lo12:__lasm_rules+8]
    cbz x8, .l470_113
    ldr w9, [x8, #8]
    add x1, x8, x9
    b .l470_112
.l470_106:
    ldur x1, [x29, #-248]
    bl __lasm_money_put
    cmp w21, #4
    b.ne .l470_101
    ldur w8, [x29, #-216]
    cbz w8, .l470_114
    ldur w8, [x29, #-164]
    cmp w8, #2
    b.ne .l470_114
    sub x0, x29, #40
    sub x1, x29, #8
    bl __lasm_money_put
    ldur x1, [x29, #-192]
    sub x0, x29, #40
    b .l470_103
.l470_113:
    adrp x1, .l470_50
    add x1, x1, :lo12:.l470_50
.l470_112:
    sub x0, x29, #40
    neg x25, x26
    bl __lasm_money_put
    ldur x8, [x29, #-160]
    ldur x9, [x29, #-176]
    sub x0, x29, #40
    add x8, x9, x8
    add x1, x8, x25
    bl __lasm_money_put
.l470_111:
    cbz w21, .l470_115
    ldur w23, [x29, #-132]
    mov w25, #32
    adrp x26, .l470_95
    add x26, x26, :lo12:.l470_95
    cmp w23, #3
    b.ne .l470_116
    ldur w8, [x29, #-164]
    cmp w8, #1
    b.ne .l470_117
    sub x0, x29, #40
    mov x1, x26
    bl __lasm_money_put
.l470_117:
    ldur x1, [x29, #-192]
    sub x0, x29, #40
    bl __lasm_money_put
.l470_116:
    ldur w8, [x29, #-216]
    cbz w8, .l470_118
    cmp w23, #3
    mov w8, #1
    ldur w9, [x29, #-164]
    cinc w8, w8, eq
    cmp w8, w9
    b.ne .l470_119
    sub x0, x29, #40
    sub x1, x29, #8
    bl __lasm_money_put
.l470_119:
    ldur x1, [x29, #-256]
    sub x0, x29, #40
    bl __lasm_money_put
.l470_118:
    cmp w23, #2
    b.eq .l470_120
    cmp w23, #4
    b.eq .l470_120
    b .l470_121
.l470_115:
    ldur w8, [x29, #-132]
    mov w25, #32
    adrp x26, .l470_95
    add x26, x26, :lo12:.l470_95
    cmp w8, #2
    b.ne .l470_121
.l470_120:
    ldur w8, [x29, #-164]
    cmp w8, #2
    b.ne .l470_122
    sub x0, x29, #40
    mov x1, x26
    bl __lasm_money_put
.l470_122:
    ldur x1, [x29, #-192]
    sub x0, x29, #40
    bl __lasm_money_put
.l470_121:
    cbz w19, .l470_123
    sub x0, x29, #40
    adrp x1, .l470_124
    add x1, x1, :lo12:.l470_124
    bl __lasm_money_put
.l470_123:
    ldur x21, [x29, #-40]
    sub x8, x22, x21
    add x19, x8, x24
    cmp x19, #1
    mov x23, x19
    b.lt .l470_125
.l470_126:
    sub x0, x29, #40
    mov x1, x26
    bl __lasm_money_put
    subs x23, x23, #1
    b.ne .l470_126
    ldp x9, x8, [x29, #-40]
    ldur w10, [x29, #-236]
    cbnz w10, .l470_127
    cmp x9, x8
    b.hi .l470_127
    cmp x21, x22
    b.ls .l470_127
    sub x10, x21, #1
.l470_128:
    ldrb w11, [x10]
    cmp x10, x22
    strb w25, [x10]
    strb w11, [x10, x19]
    sub x11, x10, #1
    mov x10, x11
    b.hi .l470_128
    b .l470_127
.l470_125:
    ldur x8, [x29, #-32]
    mov x9, x21
.l470_127:
    ldur x10, [x29, #-208]
    mov sp, x10
    cmp x9, x8
    b.hs .l470_129
.l470_5:
    ldrb w9, [x20, #1]!
    cbnz w9, .l470_2
    b .l470_130
.l470_114:
    ldur x1, [x29, #-192]
    sub x0, x29, #40
    bl __lasm_money_put
    ldur w8, [x29, #-164]
    cmp w8, #1
    b.ne .l470_104
    sub x0, x29, #40
    adrp x1, .l470_95
    add x1, x1, :lo12:.l470_95
    b .l470_103
.l470_130:
    ldp x9, x8, [x29, #-40]
.l470_129:
    sub x10, x29, #24
    ldur x0, [x10, #-256]
    b .l470_131
.l470_0:
    mov x9, x0
.l470_131:
    cmp x9, x8
    b.hs .l470_132
    sub x0, x9, x0
    strb wzr, [x9]
    b .l470_133
.l470_132:
    adrp x8, __lasm_errno
    mov w9, #7
.l470_134:
    str w9, [x8, :lo12:__lasm_errno]
    mov x0, #-1
.l470_133:
    sub sp, x29, #16
    ldp x20, x19, [sp, #96]
    ldp x22, x21, [sp, #80]
    ldp x24, x23, [sp, #64]
    ldp x26, x25, [sp, #48]
    ldp x28, x27, [sp, #32]
    ldp x29, x30, [sp, #16]
    ldr d8, [sp], #112
    ret
.l470_27:
    adrp x8, __lasm_errno
    mov w9, #22
    b .l470_134
    .section .rodata
    .balign 16
.l470_1:
    .xword 0x0000000000000000, 0x0000000000000000
.l470_36:
    .asciz "%.*Lf"
.l470_38:
    .asciz "%.*f"
.l470_44:
    .zero 1
.l470_50:
    .asciz "."
.l470_63:
    .asciz "-"
.l470_95:
    .asciz " "
.l470_98:
    .asciz "("
.l470_124:
    .asciz ")"
    .balign 4

strfmon:
    sub sp, sp, #256
    mov x8, #-40
    mov x9, sp
    add x10, sp, #136
    movk x8, #65408, lsl #32
    add x9, x9, #128
    stp q0, q1, [sp]
    stp x8, x30, [sp, #232]
    add x8, x10, #40
    str x9, [sp, #224]
    add x9, sp, #256
    stp x9, x8, [sp, #208]
    ldp q0, q1, [sp, #208]
    stp x3, x4, [sp, #136]
    add x3, sp, #176
    stp x5, x6, [sp, #152]
    str x7, [sp, #168]
    stp q2, q3, [sp, #32]
    stp q4, q5, [sp, #64]
    stp q6, q7, [sp, #96]
    stp q0, q1, [sp, #176]
    bl vstrfmon
    ldr x30, [sp, #240]
    add sp, sp, #256
    ret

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

__lasm_rules:
    .zero 104
    .balign 4

__lasm_locale_names:
    .zero 416
    .balign 4

__lasm_utf8:
    .word 0
    .balign 4

__lasm_alphabet:
    .word 0
    .balign 4

__lasm_conventions:
    .zero 96
    .balign 4

__lasm_time_names:
    .asciz "Sun\000\000\000\000\000\000"
    .asciz "Mon\000\000\000\000\000\000"
    .asciz "Tue\000\000\000\000\000\000"
    .asciz "Wed\000\000\000\000\000\000"
    .asciz "Thu\000\000\000\000\000\000"
    .asciz "Fri\000\000\000\000\000\000"
    .asciz "Sat\000\000\000\000\000\000"
    .asciz "Sunday\000\000\000"
    .asciz "Monday\000\000\000"
    .asciz "Tuesday\000\000"
    .asciz "Wednesday"
    .asciz "Thursday\000"
    .asciz "Friday\000\000\000"
    .asciz "Saturday\000"
    .asciz "Jan\000\000\000\000\000\000"
    .asciz "Feb\000\000\000\000\000\000"
    .asciz "Mar\000\000\000\000\000\000"
    .asciz "Apr\000\000\000\000\000\000"
    .asciz "May\000\000\000\000\000\000"
    .asciz "Jun\000\000\000\000\000\000"
    .asciz "Jul\000\000\000\000\000\000"
    .asciz "Aug\000\000\000\000\000\000"
    .asciz "Sep\000\000\000\000\000\000"
    .asciz "Oct\000\000\000\000\000\000"
    .asciz "Nov\000\000\000\000\000\000"
    .asciz "Dec\000\000\000\000\000\000"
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
    .asciz "AM\000\000\000\000\000\000\000"
    .asciz "PM\000\000\000\000\000\000\000"
    .zero 10
    .zero 10
    .zero 10
    .balign 4

__lasm_locale_name:
    .zero 676
    .balign 4

clock_gettime:
    mov w8, #113
    mov x2, xzr
    sxtw x0, w0
    svc #0
    tbz x0, #63, .l480_0
    neg w8, w0
    adrp x9, __lasm_errno
    str w8, [x9, :lo12:__lasm_errno]
.l480_0:
    asr x0, x0, #63
    ret

gettimeofday:
    sub sp, sp, #16
    mov x9, x0
    mov x0, xzr
    mov x1, sp
    mov w8, #113
    mov x2, xzr
    svc #0
    tbz x0, #63, .l481_0
    neg w8, w0
    adrp x10, __lasm_errno
    str w8, [x10, :lo12:__lasm_errno]
.l481_0:
    ldr w8, [sp, #8]
    mov w10, #19923
    mov w0, wzr
    movk w10, #4194, lsl #16
    umull x8, w8, w10
    ldr x10, [sp]
    lsr x8, x8, #38
    stp x10, x8, [x9]
    add sp, sp, #16
    ret

time:
    sub sp, sp, #16
    mov x9, x0
    mov x0, xzr
    mov x1, sp
    mov w8, #113
    mov x2, xzr
    svc #0
    tbz x0, #63, .l482_0
    neg w8, w0
    adrp x10, __lasm_errno
    str w8, [x10, :lo12:__lasm_errno]
.l482_0:
    ldr x0, [sp]
    cbz x9, .l482_1
    str x0, [x9]
.l482_1:
    add sp, sp, #16
    ret

clock:
    sub sp, sp, #16
    mov w0, #2
    mov x1, sp
    mov w8, #113
    mov x2, xzr
    svc #0
    tbz x0, #63, .l483_0
    neg w8, w0
    adrp x9, __lasm_errno
    str w8, [x9, :lo12:__lasm_errno]
.l483_0:
    ldr x8, [sp]
    mov w9, #16960
    mov w10, #19923
    movk w9, #15, lsl #16
    movk w10, #4194, lsl #16
    mul x8, x8, x9
    ldr w9, [sp, #8]
    umull x9, w9, w10
    add x0, x8, x9, lsr #38
    add sp, sp, #16
    ret

timespec_get:
    cmp w1, #1
    b.ne .l484_0
    mov x1, x0
    mov x0, xzr
    mov w8, #113
    mov x2, xzr
    svc #0
    tbz x0, #63, .l484_1
    neg w8, w0
    adrp x9, __lasm_errno
    str w8, [x9, :lo12:__lasm_errno]
.l484_1:
    mov w0, #1
    ret
.l484_0:
    mov w0, wzr
    ret

difftime:
    sub x8, x0, x1
    scvtf d0, x8
    ret

__lasm_split:
    mov x8, #10583
    mov w13, #33275
    mov w15, #32261
    movk x8, #52817, lsl #16
    movk w13, #58796, lsl #16
    movk w15, #6739, lsl #16
    movk x8, #51360, lsl #32
    movk x8, #6213, lsl #48
    smulh x8, x0, x8
    asr x9, x8, #13
    add x8, x9, x8, lsr #63
    mov w9, #44672
    movk w9, #65534, lsl #16
    madd x11, x8, x9, x0
    lsl x9, x11, #32
    add x10, x8, x9, asr #63
    mov x8, #-64109
    movk x8, #65525, lsl #16
    add x12, x10, #139, lsl #12
    cmp x10, x8
    add x9, x10, #175, lsl #12
    add x8, x12, #4028
    mov x12, #25325
    add x9, x9, #2668
    movk x12, #51448, lsl #16
    csel x8, x9, x8, gt
    movk x12, #1724, lsl #32
    movk x12, #14699, lsl #48
    smulh x8, x8, x12
    asr x12, x8, #15
    add x8, x12, x8, lsr #63
    mov w12, #50511
    movk w12, #65533, lsl #16
    madd w9, w8, w12, w9
    mov w12, #1615
    movk w12, #19571, lsl #16
    smull x14, w9, w12
    smull x13, w9, w13
    smull x15, w9, w15
    lsr x14, x14, #32
    lsr x13, x13, #32
    lsr x15, x15, #32
    sub w14, w14, w9
    add w13, w13, w9
    asr w16, w14, #10
    sub w15, w15, w9
    asr w17, w13, #15
    asr w18, w15, #17
    add w14, w16, w14, lsr #31
    add w13, w17, w13, lsr #31
    add w15, w18, w15, lsr #31
    add w14, w14, w9
    mov w18, #400
    add w13, w13, w15
    mov w15, #63921
    movk w15, #45964, lsl #16
    add w13, w14, w13
    smull x14, w13, w15
    mov w15, #39257
    smull x12, w13, w12
    movk w15, #1838, lsl #16
    smull x15, w13, w15
    lsr x14, x14, #32
    lsr x12, x12, #32
    add w14, w14, w13
    sub w12, w12, w13
    lsr x13, x15, #32
    lsr x15, x15, #63
    asr w17, w12, #10
    asr w16, w14, #8
    add w13, w15, w13, asr #10
    mul x15, x8, x18
    add w12, w17, w12, lsr #31
    add w8, w16, w14, lsr #31
    mov w14, #-365
    add w9, w9, w13
    mov w13, #63636
    add w9, w12, w9
    movk w13, #32767, lsl #16
    madd w9, w8, w14, w9
    add x12, x15, w8, sxtw
    cmp w9, #305
    cinc x12, x12, gt
    add x13, x12, x13
    lsr x13, x13, #32
    cbnz x13, .l486_0
    add w13, w11, #21, lsl #12
    cmp w11, #0
    add w14, w9, w9, lsl #2
    add w13, w13, #384
    mov w15, #34953
    mov x17, #18725
    movk w15, #34952, lsl #16
    csel w11, w13, w11, lt
    mov w13, #32983
    movk w13, #54827, lsl #16
    add w14, w14, #2
    smull x16, w11, w15
    smull x13, w14, w13
    movk x17, #9362, lsl #16
    mov x0, x1
    movk x17, #37449, lsl #32
    add x10, x10, #4
    mov w1, #46021
    lsr x16, x16, #32
    movk x17, #18724, lsl #48
    movk w1, #37282, lsl #16
    lsr x13, x13, #32
    smulh x17, x10, x17
    mov w2, #-1717986919
    add w16, w16, w11
    mov w3, #-10
    mov w4, #2
    add w13, w13, w14
    asr w14, w16, #5
    asr w18, w13, #7
    add w14, w14, w16, lsr #31
    smull x16, w11, w1
    sub w1, w12, #1900
    add w13, w18, w13, lsr #31
    mov w18, #153
    mov w12, #2
    smull x15, w14, w15
    madd w18, w13, w18, w12
    subs w12, w9, #306
    lsr x16, x16, #32
    csel w3, w4, w3, lt
    lsr x4, x17, #63
    lsr x17, x17, #1
    lsr x15, x15, #32
    add w13, w13, w3
    add w16, w16, w11
    smull x18, w18, w2
    stp w13, w1, [x0, #16]
    add w13, w17, w4
    add w15, w15, w14
    sub w13, w13, w13, lsl #3
    asr w2, w16, #11
    asr w3, w15, #5
    lsr x5, x18, #63
    asr x18, x18, #33
    add w10, w10, w13
    add w15, w3, w15, lsr #31
    add w16, w2, w16, lsr #31
    add w13, w10, #7
    add w17, w18, w5
    mov w18, #60
    cmp w10, #0
    msub w11, w14, w18, w11
    add w17, w9, w17
    csel w10, w13, w10, lt
    msub w14, w15, w18, w14
    add w15, w17, #1
    cmp w9, #305
    stp w16, w15, [x0, #8]
    str w10, [x0, #24]
    stp w11, w14, [x0]
    b.gt .l486_1
    mov w10, #23593
    mov w11, #47184
    tst w8, #0xc
    movk w10, #49807, lsl #16
    movk w11, #1310, lsl #16
    madd w10, w8, w10, w11
    mov w11, #23592
    movk w11, #655, lsl #16
    ror w10, w10, #2
    ccmp w10, w11, #2, ne
    cset w10, hi
    tst w8, #0x3
    add w8, w9, #59
    csel w9, wzr, w10, ne
    add w12, w8, w9
.l486_1:
    stp w12, wzr, [x0, #28]
    ret
.l486_0:
    mov x0, xzr
    adrp x8, __lasm_errno
    mov w9, #75
    str w9, [x8, :lo12:__lasm_errno]
    ret

__lasm_zone_time:
    ldr x9, [x0]
    ldrb w8, [x9]
    cmp w8, #45
    b.eq .l487_0
    cmp w8, #43
    b.ne .l487_1
.l487_0:
    add x9, x9, #1
    str x9, [x0]
.l487_1:
    mov w15, #34953
    mov w10, wzr
    mov w14, #3600
    mov w11, #59
    mov w12, #167
    mov w13, #10
    movk w15, #34952, lsl #16
.l487_2:
    ldrb w16, [x9]
    cmp w14, #3600
    sub w17, w16, #58
    csel w16, w12, w11, eq
    cmn w17, #10
    b.lo .l487_3
    mov w17, wzr
    add x9, x9, #1
.l487_4:
    str x9, [x0]
    ldrb w18, [x9]
    ldurb w1, [x9, #-1]
    madd w17, w17, w13, w1
    add x9, x9, #1
    sub w1, w18, #48
    cmp w1, #9
    sub w17, w17, #48
    b.hi .l487_5
    cmp w17, w16
    b.le .l487_4
.l487_5:
    cmp w17, w16
    b.hi .l487_3
    madd w10, w17, w14, w10
    cmp w14, #1
    b.eq .l487_6
    cmp w18, #58
    b.ne .l487_6
    smull x16, w14, w15
    str x9, [x0]
    lsr x16, x16, #32
    add w16, w16, w14
    add w14, w14, #59
    asr w17, w16, #5
    cmp w14, #118
    add w16, w17, w16, lsr #31
    mov w14, w16
    b.hi .l487_2
.l487_6:
    cmp w8, #45
    cneg w0, w10, eq
    ret
.l487_3:
    mov w0, #1073741824
    ret

__lasm_zone_read:
    sub sp, sp, #48
    str wzr, [x1, #40]
    str xzr, [x1, #32]
    ldrb w9, [x0]
    stp x20, x19, [sp, #32]
    mov x19, x1
    str x30, [sp, #16]
    cmp w9, #58
    b.ne .l488_0
    ldrb w9, [x0, #1]!
.l488_0:
    adrp x10, .l488_1
    add x10, x10, :lo12:.l488_1
    cmp w9, #0
    mov x20, x19
    csel x9, x10, x0, eq
    strb wzr, [x19]
    strb wzr, [x20, #16]!
    mov x11, x9
    ldrb w10, [x11], #1
    mov w8, wzr
    str x9, [sp, #8]
    cmp w10, #60
    csel x9, x9, x11, ne
.l488_2:
    ldrb w11, [x9]
    and w12, w11, #0xff
    orr w13, w12, #0x20
    sub w13, w13, #97
    cmp w13, #26
    b.lo .l488_3
    cmp w10, #60
    b.ne .l488_4
    sub w12, w12, #48
    cmp w12, #10
    b.lo .l488_3
    and w12, w11, #0xff
    cmp w12, #45
    b.eq .l488_3
    cmp w12, #43
    b.ne .l488_5
.l488_3:
    cmp w8, #14
    b.gt .l488_6
    add w12, w8, #1
    strb w11, [x19, w8, sxtw]
    mov w8, w12
.l488_6:
    add x9, x9, #1
    b .l488_2
.l488_4:
    cmp w8, #2
    b.gt .l488_7
.l488_8:
    strb wzr, [x19]
    b .l488_9
.l488_5:
    cmp w8, #3
    b.lt .l488_8
    and w10, w11, #0xff
    cmp w10, #62
    b.ne .l488_8
    add x9, x9, #1
.l488_7:
    add x0, sp, #8
    strb wzr, [x19, w8, uxtw]
    str x9, [sp, #8]
    bl __lasm_zone_time
    mov w8, #1073741824
    cmp w0, w8
    b.eq .l488_9
    ldr x11, [sp, #8]
    neg w9, w0
    mov w8, wzr
    stp w9, w9, [x19, #32]
    mov x9, x11
    ldrb w10, [x9], #1
    cmp w10, #60
    csel x9, x11, x9, ne
.l488_10:
    ldrb w11, [x9]
    and w12, w11, #0xff
    orr w13, w12, #0x20
    sub w13, w13, #97
    cmp w13, #26
    b.lo .l488_11
    cmp w10, #60
    b.ne .l488_12
    sub w12, w12, #48
    cmp w12, #10
    b.lo .l488_11
    and w12, w11, #0xff
    cmp w12, #45
    b.eq .l488_11
    cmp w12, #43
    b.ne .l488_13
.l488_11:
    cmp w8, #14
    b.gt .l488_14
    add w12, w8, #1
    strb w11, [x20, w8, sxtw]
    mov w8, w12
.l488_14:
    add x9, x9, #1
    b .l488_10
.l488_12:
    cmp w8, #2
    b.gt .l488_15
.l488_16:
    mov x8, xzr
    strb wzr, [x20]
.l488_17:
    add x9, x19, x8
    add x8, x8, #1
    ldrb w10, [x9]
    cmp x8, #16
    strb w10, [x9, #16]
    b.ne .l488_17
    b .l488_9
.l488_13:
    cmp w8, #3
    b.lt .l488_16
    and w10, w11, #0xff
    cmp w10, #62
    b.ne .l488_16
    add x9, x9, #1
.l488_15:
    strb wzr, [x20, w8, uxtw]
    ldr w8, [x19, #32]
    str x9, [sp, #8]
    add w8, w8, #3600
    str w8, [x19, #36]
    ldrb w8, [x9]
    cbz w8, .l488_18
    cmp w8, #44
    b.eq .l488_18
    add x0, sp, #8
    bl __lasm_zone_time
    mov w8, #1073741824
    cmp w0, w8
    b.eq .l488_18
    neg w8, w0
    str w8, [x19, #36]
.l488_18:
    mov w8, #1
    ldr x9, [sp, #8]
    str w8, [x19, #40]
    ldrb w8, [x9]
    cbz w8, .l488_19
    cmp w8, #44
    b.ne .l488_19
    mov w8, #7200
    strb wzr, [x19, #44]
    str w8, [x19, #52]
    mov x8, x9
    ldrb w11, [x8, #1]!
    cmp w11, #74
    b.eq .l488_20
    cmp w11, #77
    b.ne .l488_21
    mov w8, #77
    strb w8, [x19, #44]
    ldrb w8, [x9, #2]!
    sub w10, w8, #58
    cmn w10, #10
    b.hs .l488_22
    mov w10, #-1
    b .l488_23
.l488_20:
    mov w8, #74
    mov w10, #1
    strb w8, [x19, #44]
    ldrb w11, [x9, #2]!
    mov x8, x9
    b .l488_24
.l488_21:
    mov w10, wzr
.l488_24:
    sub w9, w11, #58
    cmn w9, #10
    b.hs .l488_25
    mov w8, #65535
    strh w8, [x19, #50]
    b .l488_19
.l488_25:
    mov w9, wzr
    mov w12, #10
.l488_26:
    ldrb w13, [x8, #1]!
    madd w9, w9, w12, w11
    sub w11, w13, #48
    cmp w11, #9
    sub w9, w9, #48
    b.hi .l488_27
    cmp w9, #366
    mov w11, w13
    b.lt .l488_26
.l488_27:
    cmp w9, #365
    str x8, [sp, #24]
    csinv w9, w9, wzr, le
    tst w9, #0xffff
    strh w9, [x19, #50]
    csel w10, wzr, w10, ne
    tbnz w10, #0, .l488_19
.l488_28:
    tbnz w9, #15, .l488_19
    ldrb w9, [x8]
    cmp w9, #47
    b.ne .l488_29
    add x8, x8, #1
    add x0, sp, #24
    str x8, [sp, #24]
    bl __lasm_zone_time
    mov w8, #1073741824
    str w0, [x19, #52]
    cmp w0, w8
    b.eq .l488_19
    ldr x8, [sp, #24]
.l488_29:
    add x9, x8, #1
    str x8, [sp, #8]
    str x9, [sp, #24]
    ldrb w10, [x8]
    cmp w10, #44
    b.ne .l488_19
    mov w10, #7200
    strb wzr, [x19, #56]
    str w10, [x19, #64]
    ldrb w10, [x9]
    cmp w10, #74
    b.eq .l488_30
    cmp w10, #77
    b.ne .l488_31
    add x9, x8, #2
    strb w10, [x19, #56]
    str x9, [sp, #24]
    ldrb w11, [x8, #2]
    sub w8, w11, #58
    cmn w8, #10
    b.hs .l488_32
    mov w8, #65535
    b .l488_33
.l488_22:
    mov w10, wzr
    mov w11, #10
.l488_34:
    madd w8, w10, w11, w8
    ldrb w12, [x9, #1]!
    sub w13, w12, #48
    sub w10, w8, #48
    cmp w13, #9
    mov w8, w12
    ccmp w10, #13, #0, ls
    b.lt .l488_34
    cmp w10, #12
    csinv w10, w10, wzr, le
.l488_23:
    strh w10, [x19, #46]
    ldrb w8, [x9], #1
    str x9, [sp, #24]
    cmp w8, #46
    b.ne .l488_19
    ldrb w12, [x9]
    sub w8, w12, #58
    cmn w8, #10
    b.hs .l488_35
    mov w11, #-1
    b .l488_36
.l488_35:
    mov w8, wzr
    mov w11, #10
.l488_37:
    madd w8, w8, w11, w12
    ldrb w12, [x9, #1]!
    sub w13, w12, #48
    sub w8, w8, #48
    cmp w13, #9
    ccmp w8, #6, #0, ls
    b.lt .l488_37
    cmp w8, #5
    csinv w11, w8, wzr, le
.l488_36:
    add x8, x9, #1
    strh w11, [x19, #48]
    str x8, [sp, #24]
    ldrb w9, [x9]
    cmp w9, #46
    b.ne .l488_19
    ldrb w13, [x8]
    sub w9, w13, #58
    cmn w9, #10
    b.hs .l488_38
    mov w9, #-1
    b .l488_39
.l488_38:
    mov w9, wzr
    mov w12, #10
.l488_40:
    madd w9, w9, w12, w13
    ldrb w13, [x8, #1]!
    sub w14, w13, #48
    sub w9, w9, #48
    cmp w14, #9
    ccmp w9, #7, #0, ls
    b.lt .l488_40
    cmp w9, #6
    str x8, [sp, #24]
    csinv w9, w9, wzr, le
.l488_39:
    sxth w10, w10
    strh w9, [x19, #50]
    cmp w10, #1
    b.lt .l488_19
    sxth w10, w11
    cmp w10, #1
    b.ge .l488_28
    b .l488_19
.l488_30:
    add x9, x8, #2
    strb w10, [x19, #56]
    str x9, [sp, #24]
    ldrb w10, [x8, #2]
    mov w8, #1
    b .l488_41
.l488_31:
    mov w8, wzr
.l488_41:
    sub w11, w10, #58
    cmn w11, #10
    b.hs .l488_42
    mov w8, #65535
    strh w8, [x19, #62]
    b .l488_19
.l488_42:
    mov w11, wzr
    mov w12, #10
.l488_43:
    ldrb w13, [x9, #1]!
    madd w10, w11, w12, w10
    sub w11, w13, #48
    cmp w11, #9
    sub w11, w10, #48
    b.hi .l488_44
    cmp w11, #366
    mov w10, w13
    b.lt .l488_43
.l488_44:
    cmp w11, #365
    str x9, [sp, #24]
    csinv w11, w11, wzr, le
    tst w11, #0xffff
    strh w11, [x19, #62]
    csel w8, wzr, w8, ne
    tbnz w8, #0, .l488_19
.l488_45:
    tbnz w11, #15, .l488_19
    ldrb w8, [x9]
    cmp w8, #47
    b.ne .l488_9
    add x8, x9, #1
    add x0, sp, #24
    str x8, [sp, #24]
    bl __lasm_zone_time
    mov w8, #1073741824
    str w0, [x19, #64]
    cmp w0, w8
    b.eq .l488_19
    b .l488_9
.l488_32:
    mov w8, wzr
    mov w10, #10
.l488_46:
    madd w8, w8, w10, w11
    ldrb w11, [x9, #1]!
    sub w12, w11, #48
    sub w8, w8, #48
    cmp w12, #9
    ccmp w8, #13, #0, ls
    b.lt .l488_46
    cmp w8, #12
    csinv w8, w8, wzr, le
.l488_33:
    add x11, x9, #1
    strh w8, [x19, #58]
    str x11, [sp, #24]
    ldrb w9, [x9]
    cmp w9, #46
    b.ne .l488_19
    ldrb w12, [x11]
    sub w9, w12, #58
    cmn w9, #10
    b.hs .l488_47
    mov w10, #65535
    b .l488_48
.l488_47:
    mov w9, wzr
    mov w10, #10
.l488_49:
    madd w9, w9, w10, w12
    ldrb w12, [x11, #1]!
    sub w13, w12, #48
    sub w9, w9, #48
    cmp w13, #9
    ccmp w9, #6, #0, ls
    b.lt .l488_49
    cmp w9, #5
    csinv w10, w9, wzr, le
.l488_48:
    add x9, x11, #1
    strh w10, [x19, #60]
    str x9, [sp, #24]
    ldrb w11, [x11]
    cmp w11, #46
    b.ne .l488_19
    ldrb w13, [x9]
    sub w11, w13, #58
    cmn w11, #10
    b.hs .l488_50
    mov w11, #65535
    b .l488_51
.l488_50:
    mov w11, wzr
    mov w12, #10
.l488_52:
    madd w11, w11, w12, w13
    ldrb w13, [x9, #1]!
    sub w14, w13, #48
    sub w11, w11, #48
    cmp w14, #9
    ccmp w11, #7, #0, ls
    b.lt .l488_52
    cmp w11, #6
    str x9, [sp, #24]
    csinv w11, w11, wzr, le
.l488_51:
    sxth w8, w8
    strh w11, [x19, #62]
    cmp w8, #1
    b.lt .l488_19
    sxth w8, w10
    cmp w8, #1
    b.ge .l488_45
.l488_19:
    mov x9, #77
    mov x10, #77
    mov w8, #7200
    movk x9, #3, lsl #16
    movk x10, #11, lsl #16
    str w8, [x19, #52]
    movk x9, #2, lsl #32
    movk x10, #1, lsl #32
    str w8, [x19, #64]
    stur x9, [x19, #44]
    str x10, [x19, #56]
.l488_9:
    ldp x20, x19, [sp, #32]
    ldr x30, [sp, #16]
    add sp, sp, #48
    ret
    .section .rodata
.l488_1:
    .asciz "UTC0"
    .balign 4

__lasm_whole_file:
    stp x30, x23, [sp, #-48]!
    stp x22, x21, [sp, #16]
    adrp x21, __lasm_errno
    mov w2, wzr
    stp x20, x19, [sp, #32]
    mov x19, x1
    ldr w22, [x21, :lo12:__lasm_errno]
    mov x1, x0
    mov w0, #-100
    mov w3, wzr
    bl __lasm_openat
    str w22, [x21, :lo12:__lasm_errno]
    tbnz w0, #31, .l489_0
    mov w20, w0
    mov w0, #4096
    bl malloc
    mov x21, x0
    mov w20, w20
    cbz x0, .l489_1
    mov x0, x20
    mov w8, #63
    mov x1, x21
    mov w2, #4096
    svc #0
    cmp x0, #1
    b.lt .l489_1
    mov x23, xzr
    mov w22, #4096
.l489_2:
    add x23, x0, x23
    cmp x23, x22
    b.ne .l489_3
    lsl x22, x22, #1
    mov x0, x21
    mov x1, x22
    bl realloc
    cbz x0, .l489_4
    mov x21, x0
.l489_3:
    mov x0, x20
    sub x2, x22, x23
    add x1, x21, x23
    mov w8, #63
    svc #0
    cmp x0, #0
    b.gt .l489_2
    b .l489_5
.l489_1:
    mov x23, xzr
.l489_5:
    mov x0, x20
    mov w8, #57
    mov x1, xzr
    mov x2, xzr
    svc #0
    str x23, [x19]
    b .l489_6
.l489_0:
    mov x21, xzr
.l489_6:
    mov x0, x21
    ldp x20, x19, [sp, #32]
    ldp x22, x21, [sp, #16]
    ldp x30, x23, [sp], #48
    ret
.l489_4:
    mov x0, x21
    bl free
    mov x21, xzr
    b .l489_5

__lasm_zone_parse:
    mov w8, #4
    cmp x1, #44
    str w8, [x2, #48]
    b.ge .l490_0
    mov w0, wzr
    ret
.l490_0:
    sub sp, sp, #80
    mov w8, #26982
    stp x30, x23, [sp, #32]
    add x23, x0, x1
    stp x22, x21, [sp, #48]
    mov w9, #1
    mov w13, #4
    stp x20, x19, [sp, #64]
    mov x19, x2
    mov x20, x0
    movk w8, #21594, lsl #16
    add x10, sp, #8
    mov x21, x0
.l490_1:
    ldr w11, [x21]
    rev w11, w11
    cmp w11, w8
    b.ne .l490_2
    mov x11, xzr
    add x12, x21, #20
.l490_3:
    ldr w14, [x12, x11]
    rev w14, w14
    str w14, [x10, x11]
    cmp x14, x1
    b.gt .l490_2
    add x11, x11, #4
    cmp x11, #24
    b.ne .l490_3
    ldp w14, w11, [sp, #20]
    add x18, x21, #44
    ldrb w12, [x21, #4]
    ldr w22, [sp, #28]
    mul w15, w14, w13
    add w17, w11, w11, lsl #1
    stp w14, w11, [x19, #40]
    lsl w17, w17, #1
    add x16, x18, x15
    add x15, x16, x14
    stp x18, x16, [x19, #8]
    add x17, x15, x17
    stp x15, x17, [x19, #24]
    cbz w22, .l490_2
    ldp w18, w0, [sp, #12]
    add w13, w13, #4
    mul w13, w0, w13
    ldr w0, [sp, #8]
    add x13, x22, x13
    add x13, x13, x18
    add x13, x13, x0
    add x21, x17, x13
    cmp x21, x23
    b.hi .l490_2
    cbz w11, .l490_2
    sub w13, w22, #1
    ldrb w13, [x17, w13, uxtw]
    cbnz w13, .l490_2
    cmp w14, #1
    b.lt .l490_4
.l490_5:
    ldrb w13, [x16], #1
    cmp w11, w13
    b.ls .l490_2
    subs x14, x14, #1
    b.ne .l490_5
.l490_4:
    cmp w11, #1
    b.lt .l490_6
    add x13, x15, #5
.l490_7:
    ldrb w14, [x13], #6
    cmp w22, w14
    b.ls .l490_2
    subs x11, x11, #1
    b.ne .l490_7
.l490_6:
    cmp w12, #0
    cset w11, ne
    and w9, w9, w11
    tbz w9, #0, .l490_8
    sub x11, x23, x21
    mov w9, wzr
    mov w0, wzr
    mov w13, #8
    cmp x11, #44
    str w13, [x19, #48]
    b.ge .l490_1
    b .l490_9
.l490_8:
    mov x0, x22
    bl malloc
    cbz x0, .l490_2
    ldr x1, [x19, #32]
    mov x2, x22
    bl memcpy
    sub x8, x23, x21
    str x0, [x19, #32]
    cmp x8, #3
    str wzr, [x19, #60]
    b.lt .l490_10
    ldr w8, [x19, #48]
    cmp w8, #8
    b.ne .l490_10
    ldrb w8, [x21]
    cmp w8, #10
    b.ne .l490_10
    ldrb w8, [x21, #1]!
    cmp w8, #10
    b.eq .l490_10
    ldurb w8, [x23, #-1]
    cmp w8, #10
    b.ne .l490_10
    mov x8, x21
.l490_11:
    ldrb w9, [x8], #1
    cmp w9, #10
    b.ne .l490_11
    sturb wzr, [x8, #-1]
    mov w8, #1
    adrp x1, __lasm_zone
    add x1, x1, :lo12:__lasm_zone
    mov x0, x21
    str w8, [x19, #60]
    bl __lasm_zone_read
.l490_10:
    str x20, [x19]
    mov w0, #1
    b .l490_9
.l490_2:
    mov w0, wzr
.l490_9:
    ldp x20, x19, [sp, #64]
    ldp x22, x21, [sp, #48]
    ldp x30, x23, [sp, #32]
    add sp, sp, #80
    ret

tzset:
    str x29, [sp, #-48]!
    stp x30, x21, [sp, #16]
    stp x20, x19, [sp, #32]
    sub sp, sp, #512
    adrp x0, .l491_0
    add x0, x0, :lo12:.l491_0
    bl getenv
    mov w8, #121
    mov w9, #110
    cmp x0, #0
    adrp x11, .l491_1
    add x11, x11, :lo12:.l491_1
    mov x12, xzr
    csel w10, w9, w8, eq
    csel x8, x11, x0, eq
    adrp x9, __lasm_zone_text
    add x9, x9, :lo12:__lasm_zone_text
    mov w11, #255
.l491_2:
    add x13, x9, x12
    ldrb w14, [x8, x12]
    ldrb w13, [x13, #1]
    cmp w13, w14
    ccmp w14, #0, #4, eq
    b.eq .l491_3
    add x12, x12, #1
    cmp x12, #254
    b.ne .l491_2
    b .l491_4
.l491_3:
    add x11, x12, #1
.l491_4:
    adrp x12, __lasm_zone_text
    ldrb w13, [x12, :lo12:__lasm_zone_text]
    cmp w13, w10
    b.ne .l491_5
    add x13, x8, w11, uxtw
    ldrb w11, [x9, w11, uxtw]
    ldurb w13, [x13, #-1]
    cmp w11, w13
    b.eq .l491_6
.l491_5:
    mov x11, xzr
    strb w10, [x12, :lo12:__lasm_zone_text]
    mov w10, #255
.l491_7:
    ldrb w12, [x8, x11]
    cbz w12, .l491_8
    add x13, x9, x11
    add x11, x11, #1
    cmp x11, #254
    strb w12, [x13, #1]
    b.ne .l491_7
    b .l491_9
.l491_8:
    add x10, x11, #1
.l491_9:
    strb wzr, [x9, w10, uxtw]
    mov x9, x8
    ldrb w10, [x9], #1
    cmp w10, #58
    csel x19, x8, x9, ne
    cbz x0, .l491_10
    ldrb w8, [x19]
    mov x20, x19
    cbnz w8, .l491_11
    b .l491_12
.l491_10:
    mov x20, xzr
.l491_11:
    adrp x21, __lasm_zone_file
    ldr x0, [x21, :lo12:__lasm_zone_file]
    bl free
    str xzr, [x21, :lo12:__lasm_zone_file]
    cbz x20, .l491_13
    ldrb w8, [x20]
    cmp w8, #47
    b.ne .l491_14
    mov w8, wzr
    b .l491_15
.l491_13:
    mov w8, wzr
    adrp x20, .l491_16
    add x20, x20, :lo12:.l491_16
    b .l491_15
.l491_14:
    adrp x0, .l491_17
    add x0, x0, :lo12:.l491_17
    bl getenv
    cbz x0, .l491_18
    ldrb w8, [x0]
    cbnz w8, .l491_19
.l491_18:
    adrp x0, .l491_20
    add x0, x0, :lo12:.l491_20
    mov w8, #47
.l491_19:
    mov x9, xzr
    add x10, x0, #1
    mov x11, sp
.l491_21:
    cmp x9, #253
    add x12, x9, #1
    strb w8, [x11, x9]
    b.hi .l491_22
    ldrb w8, [x10, x9]
    mov x9, x12
    cbnz w8, .l491_21
.l491_22:
    mov x9, sp
    add w8, w12, #1
    mov w10, #47
    strb w10, [x9, x12]
.l491_15:
    ldrb w9, [x20]
    cbz w9, .l491_23
    mov w11, w8
    add x10, x20, #1
    mov x12, sp
.l491_24:
    strb w9, [x12, x11]
    add x8, x11, #1
    ldrb w9, [x10], #1
    cbz w9, .l491_23
    cmp x11, #510
    mov x11, x8
    b.lo .l491_24
.l491_23:
    mov x9, sp
    mov x0, sp
    add x1, sp, #520
    strb wzr, [x9, w8, uxtw]
    bl __lasm_whole_file
    cbz x0, .l491_12
    ldr x1, [sp, #520]
    adrp x2, __lasm_zone_file
    add x2, x2, :lo12:__lasm_zone_file
    mov x20, x0
    bl __lasm_zone_parse
    cbz w0, .l491_25
    adrp x8, __lasm_zone_file+24
    add x8, x8, :lo12:__lasm_zone_file+24
    ldrsw x12, [x8, #16]
    ldr x9, [x8]
    cbz w12, .l491_26
    adrp x11, __lasm_zone_file+16
    mov x8, xzr
    mov x10, xzr
    ldr x11, [x11, :lo12:__lasm_zone_file+16]
    sub x12, x12, #1
    mov w13, #6
.l491_27:
    cbz x10, .l491_28
    cbnz x8, .l491_29
.l491_28:
    ldrb w14, [x11, x12]
    cmp x8, #0
    umaddl x14, w14, w13, x9
    ldrb w15, [x14, #4]
    csel x16, x14, x8, eq
    cmp w15, #0
    mov w15, w12
    sub x12, x12, #1
    csel x8, x8, x16, eq
    ccmp x10, #0, #0, eq
    csel x10, x14, x10, eq
    cbnz w15, .l491_27
    b .l491_29
.l491_25:
    mov x0, x20
    bl free
.l491_12:
    adrp x20, __lasm_zone
    add x20, x20, :lo12:__lasm_zone
    mov x0, x19
    mov x1, x20
    bl __lasm_zone_read
    ldp w10, w11, [x20, #32]
    adrp x8, tzname
    add x8, x8, :lo12:tzname
    add x9, x20, #16
    sxtw x10, w10
    stp x20, x9, [x8]
    adrp x9, timezone
    neg x8, x10
    cmp w10, w11
    str x8, [x9, :lo12:timezone]
    cset w8, ne
    adrp x9, daylight
    str w8, [x9, :lo12:daylight]
    b .l491_6
.l491_26:
    mov x10, xzr
    mov x8, xzr
.l491_29:
    orr x11, x10, x8
    cmp x11, #0
    csel x9, x10, x9, ne
    cbz x9, .l491_30
    ldr w10, [x9]
    rev w10, w10
    b .l491_31
.l491_30:
    mov w10, wzr
.l491_31:
    adrp x11, __lasm_zone_file+52
    str w10, [x11, :lo12:__lasm_zone_file+52]
    cbz x8, .l491_32
    ldr w11, [x8]
    rev w11, w11
    cmp w11, w10
    cset w11, ne
    b .l491_33
.l491_32:
    mov w11, wzr
.l491_33:
    adrp x12, __lasm_zone_file+32
    add x12, x12, :lo12:__lasm_zone_file+32
    cmp x9, #0
    str w11, [x12, #24]
    csel x13, x8, x9, eq
    ldr x12, [x12]
    ldrb w13, [x13, #5]
    adrp x14, tzname
    add x14, x14, :lo12:tzname
    cmp x8, #0
    neg w10, w10
    add x13, x12, x13
    csel x8, x9, x8, eq
    sxtw x9, w10
    str x13, [x14]
    adrp x10, timezone
    ldrb w8, [x8, #5]
    str x9, [x10, :lo12:timezone]
    adrp x9, daylight
    str w11, [x9, :lo12:daylight]
    add x8, x12, x8
    str x8, [x14, #8]
.l491_6:
    add sp, sp, #512
    ldp x20, x19, [sp, #32]
    ldp x30, x21, [sp, #16]
    ldr x29, [sp], #48
    ret
    .section .rodata
.l491_0:
    .asciz "TZ"
.l491_1:
    .zero 1
.l491_16:
    .asciz "/etc/localtime"
.l491_17:
    .asciz "TZDIR"
.l491_20:
    .asciz "/usr/share/zoneinfo"
    .balign 4

__lasm_zone_kind:
    adrp x8, __lasm_zone_file+40
    ldr w8, [x8, :lo12:__lasm_zone_file+40]
    cmp w8, #1
    b.lt .l492_0
    adrp x11, __lasm_zone_file+8
    add x11, x11, :lo12:__lasm_zone_file+8
    mov w9, wzr
    ldr x10, [x11]
    ldrsw x11, [x11, #40]
    mov w12, w8
.l492_1:
    adds w13, w12, w9
    cinc w13, w13, lt
    cmp w11, #4
    asr w13, w13, #1
    smaddl x14, w11, w13, x10
    ldrb w15, [x14]
    ldrb w16, [x14, #1]
    lsl w15, w15, #24
    sxtw x15, w15
    orr x15, x15, x16, lsl #16
    ldrb w16, [x14, #2]
    orr x15, x15, x16, lsl #8
    ldrb w16, [x14, #3]
    orr x15, x15, x16
    b.eq .l492_2
    ldr w14, [x14, #4]
    rev w14, w14
    orr x15, x14, x15, lsl #32
.l492_2:
    cmp x15, x0
    csinc w9, w9, w13, gt
    csel w12, w13, w12, gt
    cmp w9, w12
    b.lt .l492_1
    cbz w9, .l492_0
    adrp x10, __lasm_zone_file+60
    cmp w9, w8
    ldr w10, [x10, :lo12:__lasm_zone_file+60]
    ccmp w10, #0, #4, eq
    b.ne .l492_3
    adrp x10, __lasm_zone_file+16
    add x10, x10, :lo12:__lasm_zone_file+16
    mov w14, #6
    ldr x11, [x10]
    cmp w9, w8
    add x12, x11, w9, sxtw
    ldurb w13, [x12, #-1]
    ldr x12, [x10, #8]
    umaddl x0, w13, w14, x12
    ldrb w10, [x0, #4]
    b.ge .l492_4
    sxtw x9, w9
    mov w13, #6
.l492_5:
    ldrb w14, [x11, x9]
    add x9, x9, #1
    umaddl x14, w14, w13, x12
    ldrb w15, [x14, #4]
    cmp w15, w10
    csel x14, xzr, x14, eq
    cmp x9, x8
    b.ge .l492_6
    cbz x14, .l492_5
    b .l492_6
.l492_0:
    adrp x8, __lasm_zone_file+24
    add x8, x8, :lo12:__lasm_zone_file+24
    ldr w10, [x8, #20]
    ldr x8, [x8]
    cmp w10, #1
    b.lt .l492_7
    mov x11, x10
    mov x9, x8
.l492_8:
    ldrb w12, [x9, #4]
    cbz w12, .l492_9
    subs x11, x11, #1
    add x9, x9, #6
    b.ne .l492_8
    mov x9, xzr
.l492_9:
    cmp w10, #1
    b.lt .l492_10
    mov x11, x8
.l492_11:
    ldrb w12, [x11, #4]
    cmp w12, #1
    b.eq .l492_12
    subs x10, x10, #1
    add x11, x11, #6
    b.ne .l492_11
    b .l492_10
.l492_7:
    mov x9, xzr
.l492_10:
    mov x11, xzr
.l492_12:
    cmp x9, #0
    adrp x10, tzname
    csel x0, x8, x9, eq
    adrp x8, __lasm_zone_file+32
    cmp x0, #0
    ldr x8, [x8, :lo12:__lasm_zone_file+32]
    csel x9, x11, x0, eq
    cmp x11, #0
    ldrb w9, [x9, #5]
    add x9, x8, x9
    str x9, [x10, :lo12:tzname]
    csel x9, x0, x11, eq
    b .l492_13
.l492_3:
    mov x0, xzr
    ret
.l492_4:
    mov x14, xzr
.l492_6:
    cmp w10, #0
    adrp x8, __lasm_zone_file+32
    adrp x12, tzname
    csel x9, x0, x14, eq
    csel x10, x14, x0, eq
    ldr x8, [x8, :lo12:__lasm_zone_file+32]
    cmp x9, #0
    csel x11, x10, x9, eq
    cmp x10, #0
    ldrb w11, [x11, #5]
    csel x9, x9, x10, eq
    add x11, x8, x11
    str x11, [x12, :lo12:tzname]
.l492_13:
    ldrb w9, [x9, #5]
    adrp x10, __lasm_zone_file+52
    add x10, x10, :lo12:__lasm_zone_file+52
    adrp x12, tzname+8
    adrp x13, timezone
    add x8, x8, x9
    ldp w11, w9, [x10]
    str x8, [x12, :lo12:tzname+8]
    adrp x8, daylight
    sxtw x11, w11
    str w9, [x8, :lo12:daylight]
    neg x10, x11
    str x10, [x13, :lo12:timezone]
    ret

__lasm_local:
    str x30, [sp, #-64]!
    stp x22, x21, [sp, #32]
    adrp x22, __lasm_zone_file
    ldr x8, [x22, :lo12:__lasm_zone_file]
    stp x20, x19, [sp, #48]
    mov x19, x1
    mov x20, x0
    stp x24, x23, [sp, #16]
    cbz x8, .l493_0
    mov x0, x20
    bl __lasm_zone_kind
    cbz x0, .l493_0
    ldrb w8, [x0]
    ldrb w9, [x0, #1]
    mov x21, x0
    mov x1, x19
    lsl w8, w8, #24
    sxtw x8, w8
    orr x8, x8, x9, lsl #16
    ldrb w9, [x0, #2]
    orr x8, x8, x9, lsl #8
    ldrb w9, [x0, #3]
    orr x22, x8, x9
    add x0, x22, x20
    bl __lasm_split
    cbz x0, .l493_1
    ldrb w8, [x21, #4]
    adrp x9, __lasm_offset
    str x22, [x9, :lo12:__lasm_offset]
    str w8, [x19, #32]
    adrp x8, __lasm_zone_file+32
    ldr x8, [x8, :lo12:__lasm_zone_file+32]
    ldrb w9, [x21, #5]
    add x8, x8, x9
    b .l493_2
.l493_0:
    mov x0, x20
    mov x1, x19
    bl __lasm_split
    cbz x0, .l493_1
    adrp x8, __lasm_zone+40
    ldr w8, [x8, :lo12:__lasm_zone+40]
    cbz w8, .l493_3
    ldr w8, [x19, #20]
    mov w9, #70
    mov w11, #34079
    movk w11, #20971, lsl #16
    cmp w8, #70
    csel w8, w8, w9, gt
    add w10, w8, #1900
    sub x9, x10, #1
    and x8, x9, #0xffffffff
    umull x8, w8, w11
    umull x11, w10, w11
    lsr x12, x8, #39
    mov w8, #-400
    lsr x11, x11, #39
    umaddl x13, w12, w8, x9
    mov x9, #1567663063040
    mul x14, x13, x9
    mov w9, #31457
    add w16, w13, #3
    movk w9, #44564, lsl #16
    cmp w13, #0
    smull x15, w13, w9
    mov w9, #15025
    csel w13, w16, w13, lt
    movk w9, #2, lsl #16
    asr w13, w13, #2
    mov w16, #400
    asr x14, x14, #32
    umaddl x12, w12, w9, x14
    lsr x14, x15, #32
    lsr x15, x15, #63
    add w14, w15, w14, asr #5
    add x12, x12, w13, sxtw
    msub w13, w11, w16, w10
    mov x11, #-64108
    add x12, x12, w14, sxtw
    movk x11, #65525, lsl #16
    ands w14, w13, #0x3
    add x12, x12, x11
    b.eq .l493_4
    mov w15, wzr
    b .l493_5
.l493_3:
    mov w21, wzr
    b .l493_6
.l493_4:
    mov w16, #23593
    and w15, w13, #0xffff
    tst w13, #0xc
    movk w16, #49807, lsl #16
    mul w15, w15, w16
    mov w16, #23592
    movk w16, #655, lsl #16
    ror w15, w15, #2
    ccmp w15, w16, #2, ne
    cset w15, hi
.l493_5:
    adrp x16, __lasm_zone+44
    add x12, x12, #306
    ldrb w16, [x16, :lo12:__lasm_zone+44]
    cmp w16, #77
    b.eq .l493_7
    cmp w16, #74
    b.ne .l493_8
    adrp x16, __lasm_zone+50
    cmp w15, #0
    mov w15, #59
    ldrsh x16, [x16, :lo12:__lasm_zone+50]
    ccmp x16, x15, #4, ne
    add x15, x12, x16
    cinc x15, x15, gt
    sub x16, x15, #1
    b .l493_9
.l493_7:
    adrp x16, __lasm_zone+46
    mov w18, #34079
    mov w1, #-3
    ldrsh w16, [x16, :lo12:__lasm_zone+46]
    movk w18, #20971, lsl #16
    mov w2, #9
    mov w3, #31457
    cmp w16, #3
    movk w3, #44564, lsl #16
    cset w17, lt
    sub x17, x10, x17
    and x0, x17, #0xffffffff
    umull x18, w0, w18
    csel w0, w2, w1, lt
    mov w1, #153
    add w0, w0, w16
    mov w2, #2
    madd w0, w0, w1, w2
    mov w1, #26215
    lsr x18, x18, #39
    movk w1, #26214, lsl #16
    smull x0, w0, w1
    mov x1, #1567663063040
    umaddl x17, w18, w8, x17
    umaddl x18, w18, w9, x11
    lsr x2, x0, #32
    lsr x0, x0, #63
    mul x1, x17, x1
    cmp w17, #0
    add w0, w0, w2, asr #1
    add w2, w17, #3
    smull x3, w17, w3
    csel w17, w2, w17, lt
    cmp w16, #2
    add x18, x18, w0, sxtw
    asr w17, w17, #2
    lsr x0, x3, #32
    lsr x2, x3, #63
    add x18, x18, x1, asr #32
    add w0, w2, w0, asr #5
    add x17, x18, w17, sxtw
    add x17, x17, w0, sxtw
    b.ne .l493_10
    orr w15, w15, #0x1c
    b .l493_11
.l493_8:
    adrp x15, __lasm_zone+50
    ldrsh x15, [x15, :lo12:__lasm_zone+50]
    add x16, x12, x15
    b .l493_9
.l493_10:
    cmp w16, #7
    cset w15, gt
    eor w15, w15, w16
    tst w15, #0x1
    mov w15, #30
    cinc w15, w15, ne
.l493_11:
    mov x18, #18725
    add x16, x17, #4
    movk x18, #9362, lsl #16
    movk x18, #37449, lsl #32
    movk x18, #18724, lsl #48
    smulh x18, x16, x18
    lsr x0, x18, #63
    lsr x18, x18, #1
    add w18, w18, w0
    sub w18, w18, w18, lsl #3
    add w16, w16, w18
    adrp x18, __lasm_zone+48
    add x18, x18, :lo12:__lasm_zone+48
    ldrsh w0, [x18, #2]
    add w1, w16, #7
    cmp w16, #0
    csel w16, w1, w16, lt
    ldrsh w18, [x18]
    sub w16, w0, w16
    mov w0, #9363
    add w16, w16, #7
    movk w0, #37449, lsl #16
    smull x0, w16, w0
    lsr x0, x0, #32
    add w0, w0, w16
    asr w1, w0, #2
    add w0, w1, w0, lsr #31
    sub w0, w0, w0, lsl #3
    add w16, w16, w0
    sub w16, w16, w18
    add w16, w16, w18, lsl #3
    sub w18, w16, #7
    sub w16, w16, #14
    cmp w18, w15
    csel w15, w18, w16, lt
    add x16, x17, w15, sxtw
.l493_9:
    mov w15, #20864
    adrp x17, __lasm_zone+32
    add x17, x17, :lo12:__lasm_zone+32
    movk w15, #1, lsl #16
    ldrsw x18, [x17, #20]
    ldrsw x17, [x17]
    madd x16, x16, x15, x18
    cbz w14, .l493_12
    mov w14, wzr
    b .l493_13
.l493_12:
    mov w18, #23593
    and w14, w13, #0xffff
    tst w13, #0xc
    movk w18, #49807, lsl #16
    mov w13, #23592
    mul w14, w14, w18
    movk w13, #655, lsl #16
    ror w14, w14, #2
    ccmp w14, w13, #2, ne
    cset w14, hi
.l493_13:
    adrp x13, __lasm_zone+56
    ldrb w18, [x13, :lo12:__lasm_zone+56]
    sub x13, x16, x17
    cmp w18, #77
    b.eq .l493_14
    adrp x8, __lasm_zone+62
    cmp w18, #74
    b.ne .l493_15
    ldrsh x8, [x8, :lo12:__lasm_zone+62]
    cmp w14, #0
    mov w9, #59
    ccmp x8, x9, #4, ne
    add x8, x12, x8
    cinc x8, x8, gt
    sub x8, x8, #1
    b .l493_16
.l493_14:
    adrp x12, __lasm_zone+58
    mov w18, #-3
    mov w0, #9
    ldrsh w12, [x12, :lo12:__lasm_zone+58]
    cmp w12, #3
    cset w16, lt
    sub x10, x10, x16
    mov w16, #34079
    movk w16, #20971, lsl #16
    and x17, x10, #0xffffffff
    umull x16, w17, w16
    csel w17, w0, w18, lt
    mov w18, #153
    add w17, w17, w12
    mov w0, #2
    madd w17, w17, w18, w0
    mov w18, #26215
    lsr x16, x16, #39
    movk w18, #26214, lsl #16
    umaddl x8, w16, w8, x10
    smull x10, w17, w18
    mov x17, #1567663063040
    umaddl x9, w16, w9, x11
    mov w11, #31457
    mul x17, x8, x17
    movk w11, #44564, lsl #16
    add w16, w8, #3
    lsr x18, x10, #32
    lsr x10, x10, #63
    cmp w8, #0
    smull x11, w8, w11
    csel w8, w16, w8, lt
    cmp w12, #2
    add w10, w10, w18, asr #1
    asr w8, w8, #2
    add x9, x9, w10, sxtw
    lsr x10, x11, #32
    lsr x11, x11, #63
    add x9, x9, x17, asr #32
    add w10, w11, w10, asr #5
    add x8, x9, w8, sxtw
    add x8, x8, w10, sxtw
    b.ne .l493_17
    orr w9, w14, #0x1c
    b .l493_18
.l493_15:
    ldrsh x8, [x8, :lo12:__lasm_zone+62]
    add x8, x12, x8
    b .l493_16
.l493_17:
    cmp w12, #7
    cset w9, gt
    eor w9, w9, w12
    tst w9, #0x1
    mov w9, #30
    cinc w9, w9, ne
.l493_18:
    mov x11, #18725
    add x10, x8, #4
    movk x11, #9362, lsl #16
    movk x11, #37449, lsl #32
    movk x11, #18724, lsl #48
    smulh x11, x10, x11
    lsr x12, x11, #63
    lsr x11, x11, #1
    add w11, w11, w12
    sub w11, w11, w11, lsl #3
    add w10, w10, w11
    adrp x11, __lasm_zone+60
    add x11, x11, :lo12:__lasm_zone+60
    ldrsh w12, [x11, #2]
    add w14, w10, #7
    cmp w10, #0
    csel w10, w14, w10, lt
    ldrsh w11, [x11]
    sub w10, w12, w10
    mov w12, #9363
    add w10, w10, #7
    movk w12, #37449, lsl #16
    smull x12, w10, w12
    lsr x12, x12, #32
    add w12, w12, w10
    asr w14, w12, #2
    add w12, w14, w12, lsr #31
    sub w12, w12, w12, lsl #3
    add w10, w10, w12
    sub w10, w10, w11
    add w10, w10, w11, lsl #3
    sub w11, w10, #7
    sub w10, w10, #14
    cmp w11, w9
    csel w9, w11, w10, lt
    add x8, x8, w9, sxtw
.l493_16:
    adrp x9, __lasm_zone+36
    add x9, x9, :lo12:__lasm_zone+36
    cmp x13, x20
    ldrsw x10, [x9, #28]
    madd x8, x8, x15, x10
    ldrsw x9, [x9]
    sub x8, x8, x9
    ccmp x8, x20, #4, le
    cset w9, gt
    cmp x8, x20
    ccmp x13, x20, #4, le
    cset w10, le
    cmp x13, x8
    csel w21, w9, w10, le
.l493_6:
    adrp x23, __lasm_zone
    add x23, x23, :lo12:__lasm_zone
    mov x1, x19
    add x24, x23, w21, uxtw #2
    ldrsw x8, [x24, #32]!
    add x0, x8, x20
    bl __lasm_split
    cbz x0, .l493_1
    ldr x9, [x22, :lo12:__lasm_zone_file]
    mov w8, w21
    cbz x9, .l493_19
    ldp w11, w12, [x23, #32]
    adrp x9, tzname
    add x9, x9, :lo12:tzname
    add x10, x23, #16
    sxtw x11, w11
    stp x23, x10, [x9]
    adrp x10, timezone
    neg x9, x11
    cmp w11, w12
    str x9, [x10, :lo12:timezone]
    cset w9, ne
    adrp x10, daylight
    str w9, [x10, :lo12:daylight]
.l493_19:
    str w21, [x19, #32]
    add x8, x23, x8, lsl #4
    adrp x9, __lasm_offset
    ldrsw x22, [x24]
    str x22, [x9, :lo12:__lasm_offset]
.l493_2:
    stp x22, x8, [x19, #40]
    b .l493_20
.l493_1:
    mov x19, xzr
.l493_20:
    mov x0, x19
    ldp x20, x19, [sp, #48]
    ldp x22, x21, [sp, #32]
    ldp x24, x23, [sp, #16]
    ldr x30, [sp], #64
    ret

gmtime_r:
    str xzr, [x1, #40]
    adrp x8, .l494_0
    add x8, x8, :lo12:.l494_0
    ldr x0, [x0]
    str x8, [x1, #48]
    b __lasm_split
    .section .rodata
.l494_0:
    .asciz "GMT"
    .balign 4

localtime_r:
    str x30, [sp, #-32]!
    stp x20, x19, [sp, #16]
    mov x19, x1
    mov x20, x0
    bl tzset
    ldr x0, [x20]
    mov x1, x19
    ldp x20, x19, [sp, #16]
    ldr x30, [sp], #32
    b __lasm_local

gmtime:
    adrp x1, __lasm_date
    add x1, x1, :lo12:__lasm_date
    adrp x8, .l496_0
    add x8, x8, :lo12:.l496_0
    str xzr, [x1, #40]
    ldr x0, [x0]
    str x8, [x1, #48]
    b __lasm_split
    .section .rodata
.l496_0:
    .asciz "GMT"
    .balign 4

localtime:
    stp x30, x19, [sp, #-16]!
    mov x19, x0
    bl tzset
    ldr x0, [x19]
    adrp x1, __lasm_date
    add x1, x1, :lo12:__lasm_date
    ldp x30, x19, [sp], #16
    b __lasm_local

__lasm_join:
    stp x30, x19, [sp, #-16]!
    ldp w9, w10, [x0, #16]
    mov w8, #43691
    mov w13, #2
    mov w14, #31457
    movk w8, #10922, lsl #16
    sxtw x10, w10
    movk w14, #44564, lsl #16
    smull x8, w9, w8
    mov x1, x0
    lsr x11, x8, #32
    lsr x8, x8, #63
    add w8, w8, w11, asr #1
    mov w11, #12
    msub w9, w8, w11, w9
    add w11, w9, #12
    add w8, w8, w9, asr #31
    cmp w9, #0
    csel w9, w11, w9, lt
    mov w11, #10
    add x8, x10, w8, sxtw
    cmp w9, #2
    cset w10, lt
    sub x8, x8, x10
    mov w10, #65534
    csel w10, w11, w10, lt
    mov x11, #55051
    add x12, x8, #1900
    movk x11, #28835, lsl #16
    add x8, x8, #1501
    cmp x12, #0
    movk x11, #2621, lsl #32
    csel x8, x8, x12, lt
    add w9, w10, w9
    movk x11, #41943, lsl #48
    smulh x11, x8, x11
    add x8, x11, x8
    mov w11, #153
    asr x10, x8, #8
    madd w9, w9, w11, w13
    mov w11, #26215
    add x8, x10, x8, lsr #63
    mov w10, #-400
    sxth w9, w9
    madd x10, x8, x10, x12
    ldpsw x13, x12, [x0, #8]
    mul w9, w9, w11
    mov w11, #15025
    movk w11, #2, lsl #16
    madd x8, x8, x11, x12
    mov x11, #1567663063040
    asr w12, w9, #17
    cmp w10, #0
    mul x11, x10, x11
    add w9, w12, w9, lsr #31
    add w12, w10, #3
    smull x14, w10, w14
    add x8, x8, w9, sxtw
    csel w9, w12, w10, lt
    asr w9, w9, #2
    add x8, x8, x11, asr #32
    lsr x10, x14, #32
    lsr x12, x14, #63
    mov w14, #60
    add x8, x8, w9, sxtw
    add w10, w12, w10, asr #5
    mov w12, #3600
    ldpsw x9, x11, [x0]
    add x8, x8, w10, sxtw
    mov w10, #20864
    movk w10, #1, lsl #16
    smull x11, w11, w14
    smaddl x11, w13, w12, x11
    add x9, x11, x9
    madd x8, x8, x10, x9
    mov x9, #-45952
    movk x9, #34521, lsl #16
    movk x9, #65521, lsl #32
    add x19, x8, x9
    mov x0, x19
    bl __lasm_split
    cmp x0, #0
    csinv x0, x19, xzr, ne
    ldp x30, x19, [sp], #16
    ret

__lasm_join_local:
    sub sp, sp, #224
    stp x29, x30, [sp, #128]
    stp x28, x27, [sp, #144]
    stp x26, x25, [sp, #160]
    stp x24, x23, [sp, #176]
    stp x22, x21, [sp, #192]
    stp x20, x19, [sp, #208]
    mov x19, x0
    bl tzset
    ldr w22, [x19]
    mov w8, #59
    ldr q2, [x19, #32]
    ldp q0, q1, [x19]
    add x0, sp, #64
    cmp w22, #59
    ldr x9, [x19, #48]
    ldr w24, [x19, #32]
    csel w8, w22, w8, lt
    str q2, [sp, #96]
    bic w25, w8, w8, asr #31
    stp q0, q1, [sp, #64]
    str x9, [sp, #112]
    str w25, [sp, #64]
    bl __lasm_join
    mov x20, x0
    cmn x0, #1
    b.ne .l499_0
    ldr w8, [sp, #64]
    cmp w8, #59
    b.ne .l499_1
.l499_0:
    adrp x23, __lasm_guess
    add x1, sp, #8
    ldr x8, [x23, :lo12:__lasm_guess]
    add x21, x8, x20
    mov x0, x21
    bl __lasm_local
    cbz x0, .l499_1
    sub w8, w22, w25
    mov w29, wzr
    mov w28, #-6
    str w8, [sp, #4]
    adrp x26, __lasm_offset
    mov x8, x21
    mov x27, x21
.l499_2:
    ldr x9, [x26, :lo12:__lasm_offset]
    add x9, x9, x27
    cmp x20, x9
    b.eq .l499_3
    mov x25, x21
    cmp x27, x8
    b.ne .l499_4
    cmp x27, x25
    b.eq .l499_4
    ldr w10, [sp, #40]
    tbnz w24, #31, .l499_5
    cmp w24, #0
    cset w11, eq
    cmp w10, #0
    cset w10, ne
    cmp w11, w10
    b.ne .l499_4
    b .l499_6
.l499_5:
    cmp w29, w10
    b.le .l499_6
.l499_4:
    adds w28, w28, #1
    b.hs .l499_7
    add x8, x27, x20
    ldr w29, [sp, #40]
    add x1, sp, #8
    sub x22, x8, x9
    mov x0, x22
    bl __lasm_local
    mov x21, x27
    mov x8, x25
    mov x27, x22
    cbnz x0, .l499_2
    b .l499_1
.l499_3:
    tbnz w24, #31, .l499_8
    ldr w8, [sp, #40]
    cmp w24, #0
    cset w9, eq
    cmp w8, #0
    cset w8, ne
    eor w8, w9, w8
    tbz w8, #0, .l499_9
.l499_8:
    mov x8, x27
.l499_6:
    ldr w10, [sp, #4]
    sub x9, x8, x20
    mov x1, x19
    str x9, [x23, :lo12:__lasm_guess]
    add x20, x8, w10, sxtw
    mov x0, x20
    bl __lasm_local
    cmp x0, #0
    csinv x0, x20, xzr, ne
    b .l499_10
.l499_7:
    adrp x8, __lasm_errno
    mov w9, #75
    str w9, [x8, :lo12:__lasm_errno]
.l499_1:
    mov x0, #-1
.l499_10:
    ldp x20, x19, [sp, #208]
    ldp x22, x21, [sp, #192]
    ldp x24, x23, [sp, #176]
    ldp x26, x25, [sp, #160]
    ldp x28, x27, [sp, #144]
    ldp x29, x30, [sp, #128]
    add sp, sp, #224
    ret
.l499_9:
    mov x8, #-11376
    mov w29, #22752
    mov w22, #11376
    movk x8, #65526, lsl #16
    movk w29, #18, lsl #16
    movk w22, #9, lsl #16
    add x28, x27, x8
.l499_11:
    mov x25, #-3
    mov x21, x28
.l499_12:
    add x1, sp, #8
    mov x0, x21
    bl __lasm_local
    cbz x0, .l499_1
    ldr w8, [sp, #40]
    cmp w24, #0
    cset w9, eq
    cmp w8, #0
    cset w8, ne
    eor w8, w9, w8
    tbnz w8, #0, .l499_13
    adds x25, x25, #2
    add x21, x21, x29
    b.mi .l499_12
    mov w8, #53688
    movk w8, #4092, lsl #16
    cmp x22, x8
    mov w8, #11376
    movk w8, #9, lsl #16
    add x22, x22, x8
    mov x8, #-11376
    movk x8, #65526, lsl #16
    add x28, x28, x8
    mov w8, #22752
    movk w8, #18, lsl #16
    add x29, x29, x8
    b.lo .l499_11
    cmp w24, #0
    mov w8, #3600
    cneg x8, x8, ne
    add x8, x27, x8
    b .l499_6
.l499_13:
    ldr x8, [x26, :lo12:__lasm_offset]
    sub x8, x20, x8
    b .l499_6

mktime:
    b __lasm_join_local

timegm:
    adrp x8, .l501_0
    add x8, x8, :lo12:.l501_0
    stp xzr, x8, [x0, #40]
    b __lasm_join
    .section .rodata
.l501_0:
    .asciz "GMT"
    .balign 4

__lasm_era:
    adrp x8, __lasm_rules+16
    ldr x11, [x8, :lo12:__lasm_rules+16]
    cbz x11, .l502_0
    ldr w8, [x11, #4]
    cmp w8, #51
    b.lo .l502_0
    ldr w8, [x11, #208]
    ldr w9, [x11, x8]
    cbz w9, .l502_0
    ldp w10, w8, [x0, #16]
    ldrsw x12, [x0, #12]
    ldr w13, [x11, #184]
    mov x14, #-4611686018427387904
    sxtw x8, w8
    lsl w10, w10, #5
    add x11, x11, x13
    mov w13, #10
    add x8, x8, #1900
    add x12, x12, x8, lsl #9
    add w10, w10, #32
    add x10, x12, w10, sxtw
    mov w12, #43
.l502_1:
    mov x16, x11
    ldrb w15, [x16, #2]!
    cmp w15, #45
    ccmp w15, w12, #4, ne
    cinc x0, x16, eq
    ldrb w18, [x0]
    sub w16, w18, #48
    cmp w16, #9
    b.hi .l502_2
    mov x16, xzr
.l502_3:
    madd x16, x16, x13, x18
    ldrb w18, [x0, #1]!
    sub w2, w18, #48
    cmp w2, #10
    sub x16, x16, #48
    b.lo .l502_3
    b .l502_4
.l502_2:
    mov x16, xzr
.l502_4:
    mov x2, x0
    ldrb w18, [x2, #1]!
    ldrb w3, [x2, #1]
    cmp w3, #42
    b.ne .l502_5
    cmp w18, #45
    add x0, x0, #3
    cneg x18, x14, ne
    b .l502_6
.l502_5:
    cmp w18, #45
    ccmp w18, w12, #4, ne
    cinc x2, x2, eq
    ldrb w17, [x2]
    sub w0, w17, #48
    cmp w0, #9
    b.hi .l502_7
    mov x3, xzr
.l502_8:
    madd x0, x3, x13, x17
    ldrb w17, [x2, #1]!
    sub w3, w17, #48
    cmp w3, #10
    sub x3, x0, #48
    b.lo .l502_8
    b .l502_9
.l502_7:
    mov x3, xzr
.l502_9:
    ldrb w0, [x2, #1]!
    cmp w18, #45
    cneg x17, x3, eq
    cmp w0, #45
    ccmp w0, w12, #4, ne
    cinc x2, x2, eq
    ldrb w18, [x2]
    sub w3, w18, #48
    cmp w3, #9
    b.hi .l502_10
    mov x3, xzr
.l502_11:
    madd x3, x3, x13, x18
    ldrb w18, [x2, #1]!
    sub w4, w18, #48
    cmp w4, #10
    sub x3, x3, #48
    b.lo .l502_11
    b .l502_12
.l502_10:
    mov x3, xzr
.l502_12:
    ldrb w18, [x2, #1]!
    cmp w0, #45
    cneg x3, x3, eq
    cmp w18, #45
    ccmp w18, w12, #4, ne
    cinc x0, x2, eq
    ldrb w2, [x0]
    sub w4, w2, #48
    cmp w4, #9
    b.hi .l502_13
    mov x4, xzr
.l502_14:
    madd x4, x4, x13, x2
    ldrb w2, [x0, #1]!
    sub w5, w2, #48
    cmp w5, #10
    sub x4, x4, #48
    b.lo .l502_14
    b .l502_15
.l502_13:
    mov x4, xzr
.l502_15:
    add x17, x17, x17, lsr #63
    lsl x2, x3, #5
    cmp w18, #45
    add x18, x2, x17, lsl #9
    cneg x2, x4, eq
    add x18, x18, x2
.l502_6:
    mov x3, x0
    ldrb w2, [x3, #1]!
    ldrb w4, [x3, #1]
    cmp w4, #42
    b.ne .l502_16
    cmp w2, #45
    add x2, x0, #3
    cneg x3, x14, ne
    b .l502_17
.l502_16:
    cmp w2, #45
    ccmp w2, w12, #4, ne
    cinc x4, x3, eq
    ldrb w0, [x4]
    sub w3, w0, #48
    cmp w3, #9
    b.hi .l502_18
    mov x5, xzr
.l502_19:
    madd x3, x5, x13, x0
    ldrb w0, [x4, #1]!
    sub w5, w0, #48
    cmp w5, #10
    sub x5, x3, #48
    b.lo .l502_19
    b .l502_20
.l502_18:
    mov x5, xzr
.l502_20:
    ldrb w3, [x4, #1]!
    cmp w2, #45
    cneg x0, x5, eq
    cmp w3, #45
    ccmp w3, w12, #4, ne
    cinc x2, x4, eq
    ldrb w4, [x2]
    sub w5, w4, #48
    cmp w5, #9
    b.hi .l502_21
    mov x5, xzr
.l502_22:
    madd x5, x5, x13, x4
    ldrb w4, [x2, #1]!
    sub w6, w4, #48
    cmp w6, #10
    sub x5, x5, #48
    b.lo .l502_22
    b .l502_23
.l502_21:
    mov x5, xzr
.l502_23:
    ldrb w4, [x2, #1]!
    cmp w3, #45
    cneg x3, x5, eq
    cmp w4, #45
    ccmp w4, w12, #4, ne
    cinc x2, x2, eq
    ldrb w5, [x2]
    sub w6, w5, #48
    cmp w6, #9
    b.hi .l502_24
    mov x6, xzr
.l502_25:
    madd x6, x6, x13, x5
    ldrb w5, [x2, #1]!
    sub w7, w5, #48
    cmp w7, #10
    sub x6, x6, #48
    b.lo .l502_25
    b .l502_26
.l502_24:
    mov x6, xzr
.l502_26:
    add x0, x0, x0, lsr #63
    lsl x3, x3, #5
    cmp w4, #45
    add x0, x3, x0, lsl #9
    cneg x3, x6, eq
    add x3, x0, x3
.l502_17:
    cmp x18, x10
    add x0, x2, #1
    b.gt .l502_27
    cmp x10, x3
    b.le .l502_28
.l502_27:
    cmp x3, x10
    ccmp x10, x18, #0, le
    b.le .l502_28
    mov x11, x0
.l502_29:
    ldrb w15, [x11], #1
    cbnz w15, .l502_29
    subs w9, w9, #1
    b.ne .l502_1
.l502_0:
    mov w0, wzr
    ret
.l502_28:
    ldrb w10, [x11]
    neg x9, x16
    str x0, [x1]
.l502_30:
    ldrb w11, [x0], #1
    cmp w11, #58
    b.ne .l502_30
    cmp w10, #45
    cset w10, eq
    cmp w15, #45
    csel x9, x9, x16, eq
    cmp x18, x3
    cset w11, gt
    eor w10, w10, w11
    sub x11, x17, x8
    sub x8, x8, x17
    cmp w10, #0
    csel x8, x11, x8, ne
    add x8, x8, x9
    stp x0, x8, [x1, #8]
    mov w0, #1
    ret

__lasm_date_text:
    sub sp, sp, #192
    stp x28, x27, [sp, #112]
    mov w18, #57600
    mov x4, #-3689348814741910324
    mov x27, #9472
    stp x29, x30, [sp, #96]
    movk w18, #1525, lsl #16
    stp x26, x25, [sp, #128]
    movk x4, #52429
    add x5, sp, #16
    stp x24, x23, [sp, #144]
    mov w24, #10
    mov w6, #95
    stp x22, x21, [sp, #160]
    mov x21, x0
    mov w7, #48
    mov w30, #32
    mov w26, #1
    movk x27, #4096, lsl #48
    stp x20, x19, [sp, #176]
    str w3, [sp, #4]
    str x2, [sp, #8]
.l503_0:
    ldrb w8, [x1]
    cmp w8, #37
    b.eq .l503_1
    cbz w8, .l503_2
    ldp x10, x9, [x21, #8]
    cmp x9, x10
    b.hs .l503_3
    sub w10, w8, #97
    sub w11, w8, #32
    cmp w10, #26
    ldr x10, [x21]
    ccmp w3, #0, #4, lo
    csel w8, w11, w8, ne
    strb w8, [x10, x9]
    ldr x9, [x21, #16]
.l503_3:
    add x8, x9, #1
    str x8, [x21, #16]
    b .l503_4
.l503_1:
    mov w29, wzr
    mov w25, wzr
    mov w23, #1
    mov w22, w3
    mov x20, x1
.l503_5:
    add x20, x20, #1
.l503_6:
    ldrb w19, [x20]
    sub w8, w19, #35
    cmp w8, #60
    b.hi .l503_7
    lsl x9, x26, x8
    tst x9, x27
    b.eq .l503_8
    add x20, x20, #1
    mov w25, w19
    b .l503_6
.l503_8:
    cbz x8, .l503_9
    cmp x8, #59
    b.ne .l503_7
    mov w22, #1
    b .l503_5
.l503_9:
    mov w23, wzr
    mov w29, #1
    b .l503_5
.l503_7:
    sub w8, w19, #48
    cmp w8, #9
    b.hi .l503_10
    mov w28, wzr
.l503_11:
    madd w8, w28, w24, w19
    ldrb w19, [x20, #1]!
    cmp w28, w18
    sub w9, w19, #48
    sub w8, w8, #48
    csel w28, w8, w28, lt
    cmp w9, #10
    b.lo .l503_11
    b .l503_12
.l503_10:
    mov w28, wzr
.l503_12:
    cmp w19, #69
    b.eq .l503_13
    cmp w19, #79
    b.ne .l503_14
.l503_13:
    ldrb w9, [x20, #1]!
    cbz w9, .l503_15
    ldr w10, [x2, #20]
    cmp w19, #69
    adrp x8, .l503_16
    add x8, x8, :lo12:.l503_16
    adrp x11, .l503_17
    add x11, x11, :lo12:.l503_17
    csel x8, x11, x8, eq
.l503_18:
    ldrb w11, [x8], #1
    cbz w11, .l503_19
    cmp w11, w9
    b.ne .l503_18
.l503_19:
    mov w8, #1
    cbnz w11, .l503_20
    mov w9, #1
.l503_15:
    cmp w9, #0
    cset w8, eq
    sub x20, x20, x8
    tbz w23, #0, .l503_21
    mov w8, wzr
    b .l503_22
.l503_14:
    ldr w10, [x2, #20]
    mov w8, wzr
    mov w9, w19
    mov w19, wzr
.l503_20:
    sxtw x10, w10
    cmp w9, #96
    add x0, x10, #1900
    b.le .l503_23
    cmp w9, #108
    b.le .l503_24
    cmp w9, #115
    b.le .l503_25
    cmp w9, #119
    b.gt .l503_26
    cmp w9, #116
    b.eq .l503_27
    cmp w9, #117
    b.eq .l503_28
    cmp w9, #119
    b.ne .l503_15
    ldrsw x0, [x2, #24]
    b .l503_29
.l503_23:
    cmp w9, #79
    b.gt .l503_30
    cmp w9, #69
    b.gt .l503_31
    cmp w9, #65
    b.le .l503_32
    cmp w9, #66
    b.eq .l503_33
    cmp w9, #67
    b.eq .l503_34
    cmp w9, #68
    adrp x29, .l503_35
    add x29, x29, :lo12:.l503_35
    b.eq .l503_36
    b .l503_15
.l503_21:
    ldrb w8, [x20]
    mov w9, #104
    cmp w8, #98
    ccmp w8, w9, #4, ne
    cset w8, eq
.l503_22:
    sub x9, x20, x1
    mov x0, xzr
    orr w22, w22, w8
    add x10, x9, #1
    mov w23, #1
    mov w9, #2
    mov w8, #48
    b .l503_37
.l503_24:
    cmp w9, #102
    b.gt .l503_38
    cmp w9, #98
    b.le .l503_39
    cmp w9, #99
    b.eq .l503_40
    cmp w9, #100
    b.eq .l503_41
    cmp w9, #101
    b.ne .l503_15
    ldrsw x0, [x2, #12]
    mov x1, xzr
    mov w23, #1
    mov w9, #2
    mov w8, #32
    b .l503_42
.l503_30:
    cmp w9, #85
    b.gt .l503_43
    cmp w9, #82
    b.le .l503_44
    cmp w9, #83
    b.eq .l503_45
    cmp w9, #84
    b.eq .l503_46
    cmp w9, #85
    b.ne .l503_15
    ldp w9, w8, [x2, #24]
    mov x1, xzr
    sub w8, w8, w9
    mov w9, #9363
    add w8, w8, #7
    movk w9, #37449, lsl #16
    smull x9, w8, w9
    b .l503_47
.l503_38:
    cmp w9, #105
    b.le .l503_48
    cmp w9, #106
    b.eq .l503_49
    cmp w9, #107
    b.eq .l503_50
    cmp w9, #108
    b.ne .l503_15
    mov w8, #32
    b .l503_51
.l503_25:
    cmp w9, #111
    b.le .l503_52
    cmp w9, #112
    b.eq .l503_53
    cmp w9, #114
    b.eq .l503_54
    cmp w9, #115
    b.ne .l503_15
    ldp q0, q1, [x2]
    add x0, sp, #16
    ldr q2, [x2, #32]
    ldr x8, [x2, #48]
    stp q0, q1, [sp, #16]
    str q2, [sp, #48]
    str x8, [sp, #64]
    bl __lasm_join_local
    mov x4, #-3689348814741910324
    mov w18, #57600
    ldr x2, [sp, #8]
    ldr w3, [sp, #4]
    mov w30, #32
    mov w7, #48
    mov w6, #95
    add x5, sp, #16
    movk x4, #52429
    movk w18, #1525, lsl #16
    mov x1, xzr
    mov w9, #1
    mov w8, #32
    b .l503_55
.l503_31:
    cmp w9, #71
    b.le .l503_56
    cmp w9, #72
    mov w8, #48
    b.eq .l503_57
    cmp w9, #73
    b.eq .l503_51
    cmp w9, #77
    b.ne .l503_15
    ldrsw x0, [x2, #4]
    b .l503_58
.l503_43:
    cmp w9, #87
    b.le .l503_59
    cmp w9, #88
    b.eq .l503_60
    cmp w9, #89
    b.eq .l503_61
    cmp w9, #90
    b.ne .l503_15
    ldr x1, [x2, #48]
    cbz x1, .l503_62
    ldrb w8, [x1]
    cbnz w8, .l503_63
.l503_62:
    ldr w8, [x2, #32]
    tbnz w8, #31, .l503_64
    cmp w8, #0
    adrp x9, tzname
    add x9, x9, :lo12:tzname
    cset w8, ne
    ldr x1, [x9, w8, uxtw #3]
    b .l503_63
.l503_26:
    cmp w9, #120
    b.eq .l503_65
    cmp w9, #121
    b.eq .l503_66
    cmp w9, #122
    b.ne .l503_15
    ldr w8, [x2, #32]
    tbnz w8, #31, .l503_67
    ldr x10, [x2, #40]
    ldr x8, [x21, #16]
    cmp x10, #0
    cneg x9, x10, mi
    cmp w28, #2
    b.lt .l503_68
    cmp w25, #43
    sub w12, w28, #1
    ccmp w25, w7, #4, ne
    csel w11, w7, w30, eq
.l503_69:
    ldr x13, [x21, #8]
    cmp x8, x13
    b.hs .l503_70
    ldr x13, [x21]
    strb w11, [x13, x8]
    ldr x8, [x21, #16]
.l503_70:
    add x8, x8, #1
    subs w12, w12, #1
    str x8, [x21, #16]
    b.ne .l503_69
.l503_68:
    ldr x11, [x21, #8]
    cmp x8, x11
    b.hs .l503_71
    ldr x11, [x21]
    cmp x10, #0
    mov w10, #45
    mov w12, #43
    csel w10, w10, w12, lt
    strb w10, [x11, x8]
    ldr x8, [x21, #16]
.l503_71:
    mov x10, #-8608480567731124088
    add x8, x8, #1
    mov x1, xzr
    movk x10, #34953
    str x8, [x21, #16]
    mov w23, #1
    umulh x9, x9, x10
    mov w10, #34953
    movk w10, #34952, lsl #16
    lsr x9, x9, #5
    smull x10, w9, w10
    lsr x10, x10, #32
    add w10, w10, w9
    asr w11, w10, #5
    add w10, w11, w10, lsr #31
    mov w11, #60
    msub w9, w10, w11, w9
    mov w11, #100
    madd w9, w10, w11, w9
    sxtw x0, w9
    mov w9, #4
    b .l503_72
.l503_39:
    cmp w9, #97
    b.eq .l503_73
    cmp w9, #98
    b.eq .l503_33
    b .l503_15
.l503_48:
    cmp w9, #103
    b.eq .l503_74
    cmp w9, #104
    b.ne .l503_15
.l503_33:
    ldr w10, [x2, #16]
    adrp x1, .l503_75
    add x1, x1, :lo12:.l503_75
    cmp w10, #11
    b.hi .l503_76
    cmp w9, #66
    mov w11, #135
    mov w12, #111
    csel w11, w12, w11, eq
    mov w12, #14
    mov w13, #26
    ldr w9, [x21, #24]
    csel w12, w13, w12, eq
    cmp w8, #0
    csel w8, w11, w12, ne
    cbnz w9, .l503_77
    adrp x9, __lasm_rules+16
    ldr x9, [x9, :lo12:__lasm_rules+16]
    cbz x9, .l503_77
    add w0, w10, w8
    b .l503_78
.l503_52:
    cmp w9, #109
    b.eq .l503_79
    cmp w9, #110
    b.ne .l503_15
    mov w23, #1
    mov w10, #2147483647
    adrp x11, .l503_80
    add x11, x11, :lo12:.l503_80
    b .l503_81
.l503_32:
    cmp w9, #37
    b.eq .l503_82
    cmp w9, #65
    b.ne .l503_15
.l503_73:
    ldr w8, [x2, #24]
    adrp x1, .l503_75
    add x1, x1, :lo12:.l503_75
    cmp w8, #6
    b.hi .l503_76
    ldr w10, [x21, #24]
    cmp w9, #65
    mov w9, #7
    csel w9, w9, wzr, eq
    cbnz w10, .l503_83
    adrp x10, __lasm_rules+16
    ldr x10, [x10, :lo12:__lasm_rules+16]
    cbz x10, .l503_83
    add w0, w8, w9
.l503_78:
    bl __lasm_time_text
    b .l503_84
.l503_44:
    cmp w9, #80
    b.eq .l503_53
    cmp w9, #82
    b.ne .l503_15
    adrp x29, .l503_85
    add x29, x29, :lo12:.l503_85
    b .l503_36
.l503_56:
    cmp w9, #70
    b.eq .l503_86
    cmp w9, #71
    b.eq .l503_74
    b .l503_15
.l503_59:
    cmp w9, #86
    b.eq .l503_74
    cmp w9, #87
    b.ne .l503_15
    ldp w8, w11, [x2, #24]
    mov w12, #9363
    mov x1, xzr
    movk w12, #37449, lsl #16
    add w8, w8, #6
    smull x9, w8, w12
    lsr x9, x9, #32
    add w9, w9, w8
    asr w10, w9, #2
    add w9, w10, w9, lsr #31
    lsl w10, w9, #3
    sub w9, w10, w9
    sub w8, w9, w8
    add w8, w11, w8
    add w8, w8, #7
    smull x9, w8, w12
.l503_47:
    lsr x9, x9, #32
    add w8, w9, w8
    asr w9, w8, #2
    add w8, w9, w8, lsr #31
    sxtw x0, w8
    b .l503_87
.l503_74:
    ldp w8, w13, [x2, #24]
    mov w11, #9363
    movk w11, #37449, lsl #16
    add w8, w8, #6
    smull x11, w8, w11
    lsr x11, x11, #32
    add w11, w11, w8
    asr w12, w11, #2
    add w11, w12, w11, lsr #31
    lsl w12, w11, #3
    sub w11, w12, w11
    sub w8, w11, w8
    add w8, w13, w8
    cmn w8, #4
    b.gt .l503_88
    add x0, x10, #1899
    mov x10, #55051
    movk x10, #28835, lsl #16
    movk x10, #2621, lsl #32
    movk x10, #41943, lsl #48
    smulh x10, x0, x10
    add x10, x10, x0
    asr x11, x10, #8
    add x10, x11, x10, lsr #63
    mov w11, #400
    msub x10, x10, x11, x0
    tst w10, #0x3
    b.eq .l503_89
    mov w10, wzr
    b .l503_90
.l503_51:
    ldrsw x9, [x2, #8]
    mov w10, #43691
    mov x1, xzr
    movk w10, #10922, lsl #16
    smull x10, w9, w10
    lsr x11, x10, #63
    asr x10, x10, #33
    add w10, w10, w11
    mov w11, #12
    msub w9, w10, w11, w9
    cmp w9, #0
    csel w9, w11, w9, eq
    sxtw x0, w9
    b .l503_91
.l503_53:
    ldr w8, [x2, #8]
    ldr w9, [x21, #24]
    cmp w8, #11
    mov w8, #38
    cinc w0, w8, gt
    cbnz w9, .l503_92
    adrp x8, __lasm_rules+16
    ldr x8, [x8, :lo12:__lasm_rules+16]
    cbz x8, .l503_92
    bl __lasm_time_text
    b .l503_93
.l503_88:
    mov x11, #55051
    movk x11, #28835, lsl #16
    movk x11, #2621, lsl #32
    movk x11, #41943, lsl #48
    smulh x11, x0, x11
    add x11, x11, x0
    asr x12, x11, #8
    add x11, x12, x11, lsr #63
    mov w12, #400
    msub x11, x11, x12, x0
    tst w11, #0x3
    b.eq .l503_94
    mov w11, wzr
    b .l503_95
.l503_41:
    ldrsw x0, [x2, #12]
    b .l503_96
.l503_50:
    mov w8, #32
.l503_57:
    ldrsw x0, [x2, #8]
.l503_58:
    mov x1, xzr
.l503_91:
    mov w23, #1
    mov w9, #2
    b .l503_42
.l503_28:
    ldr w8, [x2, #24]
    mov w9, #9363
    mov x1, xzr
    movk w9, #37449, lsl #16
    add w8, w8, #6
    smull x9, w8, w9
    lsr x9, x9, #32
    add w9, w9, w8
    asr w10, w9, #2
    add w9, w10, w9, lsr #31
    sub w9, w9, w9, lsl #3
    add w8, w8, w9
    add w8, w8, #1
    sxtw x0, w8
    b .l503_97
.l503_66:
    mov x8, #55051
    movk x8, #28835, lsl #16
    movk x8, #2621, lsl #32
    movk x8, #41943, lsl #48
    smulh x8, x0, x8
    add x8, x8, x0
    asr x9, x8, #6
    add x8, x9, x8, lsr #63
    mov w9, #100
    msub x8, x8, x9, x0
    add x9, x8, #100
    cmn x8, #101
    csel x0, x9, x8, hi
    cmp w19, #69
    b.ne .l503_96
    mov x19, x0
    add x1, sp, #72
    mov x0, x2
    bl __lasm_era
    cbz w0, .l503_98
    ldr x0, [sp, #88]
    mov x4, #-3689348814741910324
    add x5, sp, #16
    movk x4, #52429
    mov w6, #95
    mov w7, #48
    mov w30, #32
    cbnz w25, .l503_99
    ldrb w25, [x21, #28]
.l503_99:
    ldr w3, [sp, #4]
    ldr x2, [sp, #8]
    mov w18, #57600
    mov w8, #48
    mov w9, #2
    movk w18, #1525, lsl #16
    b .l503_100
.l503_79:
    ldrsw x8, [x2, #16]
    mov x1, xzr
    mov w23, #1
    add x0, x8, #1
    b .l503_101
.l503_40:
    adrp x29, .l503_102
    add x29, x29, :lo12:.l503_102
    cbz w8, .l503_103
    ldr w8, [x21, #24]
    cbnz w8, .l503_104
    adrp x8, __lasm_rules+16
    ldr x8, [x8, :lo12:__lasm_rules+16]
    cbz x8, .l503_104
    mov w0, #48
    bl __lasm_time_text
    b .l503_105
.l503_49:
    ldrsw x8, [x2, #28]
    mov x1, xzr
    mov w23, #1
    mov w9, #3
    add x0, x8, #1
    b .l503_72
.l503_54:
    ldr w8, [x21, #24]
    cbnz w8, .l503_106
    adrp x8, __lasm_rules+16
    ldr x8, [x8, :lo12:__lasm_rules+16]
    cbz x8, .l503_106
    mov w0, #43
    bl __lasm_time_text
    b .l503_107
.l503_27:
    mov w23, #1
    mov w10, #2147483647
    adrp x11, .l503_108
    add x11, x11, :lo12:.l503_108
    b .l503_81
.l503_65:
    adrp x29, .l503_102
    add x29, x29, :lo12:.l503_102
    cbz w8, .l503_109
    ldr w8, [x21, #24]
    cbnz w8, .l503_110
    adrp x8, __lasm_rules+16
    ldr x8, [x8, :lo12:__lasm_rules+16]
    cbz x8, .l503_110
    mov w0, #46
    bl __lasm_time_text
    b .l503_111
.l503_92:
    bl __lasm_c_time_text
.l503_93:
    ldrb w8, [x20]
    ldr w3, [sp, #4]
    mov w18, #57600
    ldr x2, [sp, #8]
    mov x4, #-3689348814741910324
    mov x1, x0
    cmp w8, #80
    mov x0, xzr
    mov w9, #2
    cset w8, ne
    mov w10, #2147483647
    movk w18, #1525, lsl #16
    ands w23, w8, w23
    mov w8, #48
    movk x4, #52429
    csel w22, w22, wzr, ne
    add x5, sp, #16
    mov w6, #95
    mov w7, #48
    mov w30, #32
    b .l503_37
.l503_82:
    mov w23, #1
    mov w10, #2147483647
    adrp x11, .l503_112
    add x11, x11, :lo12:.l503_112
    b .l503_81
.l503_86:
    adrp x29, .l503_113
    add x29, x29, :lo12:.l503_113
    b .l503_36
.l503_34:
    mov x23, x0
    cmp w19, #69
    b.ne .l503_114
    add x1, sp, #72
    mov x0, x2
    bl __lasm_era
    mov x4, #-3689348814741910324
    mov w18, #57600
    ldr x2, [sp, #8]
    ldr w3, [sp, #4]
    mov w30, #32
    mov w7, #48
    mov w6, #95
    add x5, sp, #16
    movk x4, #52429
    movk w18, #1525, lsl #16
    cbz w0, .l503_114
    ldp x1, x8, [sp, #72]
    mov x0, xzr
    mov w23, #1
    mvn x9, x1
    add x10, x8, x9
    mov w8, #48
    mov w9, #2
    b .l503_115
.l503_46:
    adrp x29, .l503_116
    add x29, x29, :lo12:.l503_116
    b .l503_36
.l503_61:
    cbz w8, .l503_29
    mov x29, x0
    add x1, sp, #72
    mov x0, x2
    bl __lasm_era
    cbz w0, .l503_117
    ldr x29, [sp, #80]
    b .l503_118
.l503_29:
    mov x1, xzr
    b .l503_97
.l503_45:
    ldrsw x0, [x2]
    b .l503_96
.l503_60:
    adrp x29, .l503_102
    add x29, x29, :lo12:.l503_102
    cbz w8, .l503_119
    ldr w8, [x21, #24]
    cbnz w8, .l503_120
    adrp x8, __lasm_rules+16
    ldr x8, [x8, :lo12:__lasm_rules+16]
    cbz x8, .l503_120
    mov w0, #49
    bl __lasm_time_text
    b .l503_121
.l503_77:
    add w0, w10, w8
    b .l503_122
.l503_114:
    mov x8, #55051
    mov x1, xzr
    movk x8, #28835, lsl #16
    movk x8, #2621, lsl #32
    movk x8, #41943, lsl #48
    smulh x8, x23, x8
    add x8, x8, x23
    asr x9, x8, #6
    add x8, x9, x8, lsr #63
    mov w9, #100
    msub x9, x8, x9, x23
    add x0, x8, x9, asr #63
.l503_97:
    mov w9, #1
    mov w8, #48
.l503_55:
    mov w23, #1
    b .l503_42
.l503_89:
    mov w11, #1308
    mov w12, #23593
    tst w10, #0xc
    madd w11, w10, w12, w11
    mov w10, #654
    lsl w12, w11, #14
    bfxil w12, w11, #2, #14
    and w11, w12, #0xffff
    ccmp w11, w10, #2, ne
    cset w10, hi
.l503_90:
    add w8, w8, w10
    add w8, w8, #368
    b .l503_123
.l503_94:
    mov w12, #1308
    mov w13, #23593
    tst w11, #0xc
    madd w12, w11, w13, w12
    mov w11, #654
    lsl w13, w12, #14
    bfxil w13, w12, #2, #14
    and w12, w13, #0xffff
    ccmp w12, w11, #2, ne
    cset w11, hi
.l503_95:
    mov w12, #362
    add x10, x10, #1901
    orr w11, w11, w12
    add w12, w8, #3
    cmp w8, w11
    csel x0, x0, x10, lt
    csel w8, w12, wzr, lt
.l503_123:
    cmp w9, #71
    b.eq .l503_124
    cmp w9, #86
    b.ne .l503_125
    mov w10, #9363
    movk w10, #37449, lsl #16
    smull x10, w8, w10
    lsr x10, x10, #32
    add w8, w10, w8
    asr w10, w8, #2
    add w8, w10, w8, lsr #31
    add w8, w8, #1
    sxtw x0, w8
    b .l503_124
.l503_125:
    mov x8, #55051
    movk x8, #28835, lsl #16
    movk x8, #2621, lsl #32
    movk x8, #41943, lsl #48
    smulh x8, x0, x8
    add x8, x8, x0
    asr x10, x8, #6
    add x8, x10, x8, lsr #63
    mov w10, #100
    msub x8, x8, x10, x0
    add x10, x8, #100
    cmn x8, #101
    csel x0, x10, x8, hi
.l503_124:
    cmp w9, #71
    mov w23, #1
    mov x1, xzr
    cinc w9, w23, ne
    b .l503_72
.l503_106:
    mov w0, #43
    bl __lasm_c_time_text
.l503_107:
    ldrb w8, [x0]
    cmp w8, #0
    adrp x8, .l503_126
    add x8, x8, :lo12:.l503_126
    csel x29, x8, x0, eq
    b .l503_118
.l503_83:
    add w0, w8, w9
.l503_122:
    bl __lasm_c_time_text
.l503_84:
    ldr w3, [sp, #4]
    ldr x2, [sp, #8]
    mov w18, #57600
    mov x4, #-3689348814741910324
    mov x1, x0
    movk w18, #1525, lsl #16
    movk x4, #52429
    add x5, sp, #16
    mov w6, #95
    mov w7, #48
    mov w30, #32
.l503_76:
    mov x0, xzr
    orr w22, w22, w29
    b .l503_87
.l503_104:
    mov w0, #48
    bl __lasm_c_time_text
.l503_105:
    mov x29, x0
.l503_103:
    ldrb w8, [x29]
    cbnz w8, .l503_36
    ldr w8, [x21, #24]
    cbnz w8, .l503_127
    adrp x8, __lasm_rules+16
    ldr x8, [x8, :lo12:__lasm_rules+16]
    cbz x8, .l503_127
    mov w0, #40
    b .l503_128
.l503_110:
    mov w0, #46
    bl __lasm_c_time_text
.l503_111:
    mov x29, x0
.l503_109:
    ldrb w8, [x29]
    cbnz w8, .l503_36
    ldr w8, [x21, #24]
    cbnz w8, .l503_129
    adrp x8, __lasm_rules+16
    ldr x8, [x8, :lo12:__lasm_rules+16]
    cbz x8, .l503_129
    mov w0, #41
    b .l503_128
.l503_120:
    mov w0, #49
    bl __lasm_c_time_text
.l503_121:
    mov x29, x0
.l503_119:
    ldrb w8, [x29]
    cbnz w8, .l503_36
    ldr w8, [x21, #24]
    cbnz w8, .l503_130
    adrp x8, __lasm_rules+16
    ldr x8, [x8, :lo12:__lasm_rules+16]
    cbz x8, .l503_130
    mov w0, #42
.l503_128:
    bl __lasm_time_text
    b .l503_131
.l503_64:
    adrp x1, .l503_102
    add x1, x1, :lo12:.l503_102
.l503_63:
    tst w23, #0x1
    mov x0, xzr
    csel w22, w22, wzr, ne
    b .l503_101
.l503_98:
    ldr w3, [sp, #4]
    ldr x2, [sp, #8]
    mov w18, #57600
    mov x4, #-3689348814741910324
    mov w8, #48
    mov w9, #2
    movk w18, #1525, lsl #16
    movk x4, #52429
    add x5, sp, #16
    mov w6, #95
    mov w7, #48
    mov w30, #32
    mov x0, x19
    b .l503_100
.l503_127:
    mov w0, #40
    b .l503_132
.l503_129:
    mov w0, #41
    b .l503_132
.l503_117:
    ldr w3, [sp, #4]
    ldr x2, [sp, #8]
    mov w18, #57600
    mov x4, #-3689348814741910324
    mov x1, xzr
    mov w9, #1
    mov w8, #48
    mov w23, #1
    mov w10, #2147483647
    movk w18, #1525, lsl #16
    movk x4, #52429
    add x5, sp, #16
    mov w6, #95
    mov w7, #48
    mov w30, #32
    mov x0, x29
    b .l503_37
.l503_130:
    mov w0, #42
.l503_132:
    bl __lasm_c_time_text
.l503_131:
    mov x29, x0
.l503_118:
    ldr w3, [sp, #4]
    ldr x2, [sp, #8]
    mov w18, #57600
    mov x4, #-3689348814741910324
    movk w18, #1525, lsl #16
    add x5, sp, #16
    movk x4, #52429
    mov w6, #95
    mov w7, #48
    mov w30, #32
    cbz x29, .l503_133
.l503_36:
    ldrb w8, [x20]
    ldrb w19, [x21, #28]
    cmp w8, #89
    mov w8, w19
    b.ne .l503_134
    mov w8, w19
    cbz w25, .l503_134
    mov w8, w25
    strb w25, [x21, #28]
.l503_134:
    movi v0.2d, #0000000000000000
    ldr w9, [x21, #24]
    stp q0, q0, [sp, #16]
    str w9, [sp, #40]
    strb w8, [sp, #44]
    cbz w28, .l503_135
    ldr x2, [sp, #8]
    add x0, sp, #16
    mov x1, x29
    mov w3, w22
    bl __lasm_date_text
    sxtw x8, w28
    ldr x9, [sp, #32]
    mov w12, #32
    mov w11, #48
    sub x10, x8, x9
    cmp x10, #1
    b.lt .l503_135
    cmp w25, #43
    ldr x9, [x21, #16]
    add x10, x10, #1
    ccmp w25, w11, #4, ne
    csel w8, w11, w12, eq
.l503_136:
    ldr x11, [x21, #8]
    cmp x9, x11
    b.hs .l503_137
    ldr x11, [x21]
    strb w8, [x11, x9]
    ldr x9, [x21, #16]
.l503_137:
    sub x10, x10, #1
    add x9, x9, #1
    cmp x10, #1
    str x9, [x21, #16]
    b.gt .l503_136
.l503_135:
    ldr x2, [sp, #8]
    mov x0, x21
    mov x1, x29
    mov w3, w22
    bl __lasm_date_text
    ldr x2, [sp, #8]
    ldr w3, [sp, #4]
    mov w18, #57600
    mov x4, #-3689348814741910324
    mov w30, #32
    mov w7, #48
    strb w19, [x21, #28]
    movk w18, #1525, lsl #16
    movk x4, #52429
    add x5, sp, #16
    mov w6, #95
    b .l503_67
.l503_133:
    mov x0, xzr
.l503_96:
    mov x1, xzr
.l503_87:
    mov w23, #1
.l503_101:
    mov w9, #2
.l503_72:
    mov w8, #48
.l503_42:
    mov w10, #2147483647
.l503_37:
    cmp w19, #79
    b.ne .l503_115
    cbnz x1, .l503_115
    cmp w0, #99
    b.hi .l503_100
    adrp x11, __lasm_rules+16
    ldr x11, [x11, :lo12:__lasm_rules+16]
    cbz x11, .l503_100
    ldp w14, w15, [x11, #196]
    cmp w0, #0
    cset w12, ne
    cmp w14, w15
    add x1, x11, x14
    csel w13, wzr, w12, hs
    cset w12, lo
    cmp w13, #1
    b.ne .l503_138
    add x11, x11, x15
    mov x14, x1
    mov w15, w0
.l503_139:
    ldrb w16, [x14], #1
    cbnz w16, .l503_139
    subs w15, w15, #1
    b.eq .l503_140
    cmp x14, x11
    b.lo .l503_139
.l503_140:
    cmp x14, x11
    adrp x15, .l503_102
    add x15, x15, :lo12:.l503_102
    csel x14, x14, x15, lo
    ldrb w14, [x14]
    cbz w14, .l503_100
    cbz w13, .l503_141
    mov w13, w0
.l503_142:
    ldrb w12, [x1], #1
    cbnz w12, .l503_142
    cmp x1, x11
    sub w13, w13, #1
    cset w12, lo
    cbz w13, .l503_141
    b.lo .l503_142
    b .l503_141
.l503_138:
    cmp w14, w15
    adrp x11, .l503_102
    add x11, x11, :lo12:.l503_102
    csel x11, x1, x11, lo
    ldrb w11, [x11]
    cbz w11, .l503_100
.l503_141:
    adrp x11, .l503_102
    add x11, x11, :lo12:.l503_102
    cbz w12, .l503_143
.l503_115:
    mov x11, x1
    cbz x1, .l503_100
.l503_143:
    cmp x10, #1
    b.lt .l503_144
.l503_81:
    mov x8, xzr
.l503_145:
    ldrb w9, [x11, x8]
    cbz w9, .l503_146
    add x8, x8, #1
    cmp x10, x8
    b.ne .l503_145
    mov x8, x10
    b .l503_146
.l503_100:
    asr x11, x0, #63
    cmp x0, #0
    mov x12, xzr
    cneg x14, x0, mi
    mov w15, #1
.l503_147:
    umulh x10, x14, x4
    mov x13, x12
    cmp x14, #9
    add x12, x12, #1
    lsr x16, x10, #3
    mov w10, w15
    add w15, w15, #1
    msub w17, w16, w24, w14
    orr w14, w17, #0x30
    strb w14, [x5, x13]
    mov x14, x16
    b.hi .l503_147
    cmp w25, #45
    csel w9, wzr, w9, eq
    ccmp w25, w6, #4, ne
    sxtw x14, w9
    mov w9, w28
    csel w15, w30, w7, eq
    cmp w25, #0
    sxtw x16, w9
    csel w9, w8, w15, eq
    cmp x14, w28, sxtw
    ldr x8, [x21, #16]
    csel x14, x14, x16, gt
    tbz x0, #63, .l503_148
    cmp w9, #48
    b.ne .l503_148
    ldr x15, [x21, #8]
    cmp x8, x15
    b.hs .l503_149
    ldr x15, [x21]
    mov w16, #45
    strb w16, [x15, x8]
    ldr x8, [x21, #16]
.l503_149:
    add x8, x8, #1
    str x8, [x21, #16]
.l503_148:
    add x15, x14, x11
    sub x12, x15, x12
    cmp w12, #1
    b.lt .l503_150
    sub w11, w11, w13
    add w11, w14, w11
.l503_151:
    ldr x12, [x21, #8]
    cmp x8, x12
    b.hs .l503_152
    ldr x12, [x21]
    strb w9, [x12, x8]
    ldr x8, [x21, #16]
.l503_152:
    sub w11, w11, #1
    add x8, x8, #1
    cmp w11, #1
    str x8, [x21, #16]
    b.hi .l503_151
.l503_150:
    tbz x0, #63, .l503_153
    cmp w9, #48
    b.eq .l503_153
    ldr x9, [x21, #8]
    cmp x8, x9
    b.hs .l503_154
    ldr x9, [x21]
    mov w11, #45
    strb w11, [x9, x8]
    ldr x8, [x21, #16]
.l503_154:
    add x8, x8, #1
    str x8, [x21, #16]
.l503_153:
    sxtw x9, w10
    sub x9, x9, #1
.l503_155:
    ldr x10, [x21, #8]
    cmp x8, x10
    b.hs .l503_156
    ldr x10, [x21]
    ldrb w11, [x5, x9]
    strb w11, [x10, x8]
    ldr x8, [x21, #16]
.l503_156:
    add x8, x8, #1
    mov w10, w9
    sub x9, x9, #1
    str x8, [x21, #16]
    cbnz w10, .l503_155
    b .l503_67
.l503_144:
    mov w8, wzr
.l503_146:
    subs w9, w28, w8
    b.le .l503_157
    cmp w25, #43
    ldr x12, [x21, #16]
    ccmp w25, w7, #4, ne
    csel w10, w7, w30, eq
.l503_158:
    ldr x13, [x21, #8]
    cmp x12, x13
    b.hs .l503_159
    ldr x13, [x21]
    strb w10, [x13, x12]
    ldr x12, [x21, #16]
.l503_159:
    add x12, x12, #1
    subs w9, w9, #1
    str x12, [x21, #16]
    b.ne .l503_158
.l503_157:
    cbz w8, .l503_67
    mov w8, w8
.l503_160:
    cbz w22, .l503_161
    ldrb w9, [x11]
    sub w10, w9, #97
    cmp w10, #25
    b.hi .l503_161
    sub w9, w9, #32
    b .l503_162
.l503_161:
    ldrb w9, [x11]
    sub w10, w9, #91
    orr w12, w9, #0x20
    cmn w10, #26
    cset w10, lo
    orr w10, w23, w10
    tst w10, #0x1
    csel w9, w9, w12, ne
.l503_162:
    ldp x12, x10, [x21, #8]
    cmp x10, x12
    b.hs .l503_163
    ldr x12, [x21]
    strb w9, [x12, x10]
    ldr x10, [x21, #16]
.l503_163:
    add x9, x10, #1
    subs x8, x8, #1
    add x11, x11, #1
    str x9, [x21, #16]
    b.ne .l503_160
.l503_67:
    mov x1, x20
.l503_4:
    add x1, x1, #1
    b .l503_0
.l503_2:
    ldp x20, x19, [sp, #176]
    ldp x22, x21, [sp, #160]
    ldp x24, x23, [sp, #144]
    ldp x26, x25, [sp, #128]
    ldp x28, x27, [sp, #112]
    ldp x29, x30, [sp, #96]
    add sp, sp, #192
    ret
    .section .rodata
.l503_16:
    .asciz "bBCdegGhHIjklmMnpPrRsStTuUVwWyzZ%"
.l503_17:
    .asciz "cCpPrRtnTuxXyYzZ%"
.l503_35:
    .asciz "%m/%d/%y"
.l503_75:
    .asciz "?"
.l503_80:
    .asciz "\n"
.l503_85:
    .asciz "%H:%M"
.l503_102:
    .zero 1
.l503_108:
    .asciz "\t"
.l503_112:
    .asciz "%"
.l503_113:
    .asciz "%Y-%m-%d"
.l503_116:
    .asciz "%H:%M:%S"
.l503_126:
    .asciz "%I:%M:%S %p"
    .balign 4

strftime:
    sub sp, sp, #80
    str x30, [sp, #32]
    stp x22, x21, [sp, #48]
    mov x21, x2
    mov x22, x1
    stp x20, x19, [sp, #64]
    mov x20, x3
    mov x19, x0
    stp x0, x1, [sp]
    str xzr, [sp, #16]
    str wzr, [sp, #24]
    strb wzr, [sp, #28]
    bl tzset
    mov x0, sp
    mov x1, x21
    mov x2, x20
    mov w3, wzr
    bl __lasm_date_text
    ldr x8, [sp, #16]
    mov x0, xzr
    cmp x8, x22
    b.hs .l504_0
    mov x0, x8
    strb wzr, [x19, x8]
.l504_0:
    ldp x20, x19, [sp, #64]
    ldr x30, [sp, #32]
    ldp x22, x21, [sp, #48]
    add sp, sp, #80
    ret

asctime_r:
    sub sp, sp, #48
    mov w8, #25
    stp x30, x19, [sp, #32]
    mov x19, x1
    mov x2, x0
    stp x1, x8, [sp]
    mov w8, #1
    adrp x1, .l505_0
    add x1, x1, :lo12:.l505_0
    mov x0, sp
    mov w3, wzr
    str xzr, [sp, #16]
    str w8, [sp, #24]
    strb wzr, [sp, #28]
    bl __lasm_date_text
    ldr x8, [sp, #16]
    mov x0, x19
    cmp x8, #26
    csel x8, x8, xzr, lo
    strb wzr, [x19, x8]
    ldp x30, x19, [sp, #32]
    add sp, sp, #48
    ret
    .section .rodata
.l505_0:
    .asciz "%a %b %e %H:%M:%S %Y\n"
    .balign 4

asctime:
    sub sp, sp, #48
    stp x30, x19, [sp, #32]
    adrp x19, __lasm_date_line
    add x19, x19, :lo12:__lasm_date_line
    mov w8, #25
    mov x2, x0
    adrp x1, .l506_0
    add x1, x1, :lo12:.l506_0
    stp x19, x8, [sp]
    mov w8, #1
    mov x0, sp
    mov w3, wzr
    str xzr, [sp, #16]
    str w8, [sp, #24]
    strb wzr, [sp, #28]
    bl __lasm_date_text
    ldr x8, [sp, #16]
    mov x0, x19
    cmp x8, #26
    csel x8, x8, xzr, lo
    strb wzr, [x19, x8]
    ldp x30, x19, [sp, #32]
    add sp, sp, #48
    ret
    .section .rodata
.l506_0:
    .asciz "%a %b %e %H:%M:%S %Y\n"
    .balign 4

ctime_r:
    sub sp, sp, #128
    str x30, [sp, #96]
    stp x20, x19, [sp, #112]
    mov x19, x1
    mov x20, x0
    bl tzset
    ldr x0, [x20]
    add x1, sp, #8
    bl __lasm_local
    cbz x0, .l507_0
    mov w8, #25
    adrp x1, .l507_1
    add x1, x1, :lo12:.l507_1
    stp x19, x8, [sp, #64]
    mov w8, #1
    add x0, sp, #64
    add x2, sp, #8
    mov w3, wzr
    str xzr, [sp, #80]
    str w8, [sp, #88]
    strb wzr, [sp, #92]
    bl __lasm_date_text
    ldr x8, [sp, #80]
    cmp x8, #26
    csel x8, x8, xzr, lo
    strb wzr, [x19, x8]
    b .l507_2
.l507_0:
    mov x19, xzr
.l507_2:
    mov x0, x19
    ldp x20, x19, [sp, #112]
    ldr x30, [sp, #96]
    add sp, sp, #128
    ret
    .section .rodata
.l507_1:
    .asciz "%a %b %e %H:%M:%S %Y\n"
    .balign 4

ctime:
    adrp x1, __lasm_date_line
    add x1, x1, :lo12:__lasm_date_line
    b ctime_r

__lasm_zone:
    .asciz "UTC\000\000\000\000\000\000\000\000\000\000\000\000"
    .asciz "UTC\000\000\000\000\000\000\000\000\000\000\000\000"
    .zero 8
    .word 0
    .zero 24
    .balign 4

tzname:
    .xword __lasm_zone, __lasm_zone+16
    .balign 4

__lasm_zone_read.usual:
    .byte 77
    .zero 1
    .hword 3, 2, 0
    .word 7200
    .byte 77
    .zero 1
    .hword 11, 1, 0
    .word 7200
    .balign 4

__lasm_zone_text:
    .zero 256
    .balign 4

__lasm_zone_file:
    .zero 64
    .balign 4

timezone:
    .xword 0
    .balign 4

daylight:
    .word 0
    .balign 4

__lasm_offset:
    .xword 0
    .balign 4

__lasm_date:
    .zero 56
    .balign 4

__lasm_guess:
    .xword 0
    .balign 4

__lasm_date_line:
    .zero 32
    .balign 4

feclearexcept:
    mvn w9, w0
    mrs x8, FPSR
    mov w0, wzr
    orr w9, w9, #0xffffffe0
    and w8, w8, w9
    msr FPSR, x8
    ret

fesetexcept:
    mrs x8, FPSR
    and w9, w0, #0x1f
    mov w0, wzr
    orr w8, w9, w8
    msr FPSR, x8
    ret

feraiseexcept:
    orr w9, w0, #0x10
    tst w0, #0xc
    mrs x8, FPSR
    csel w9, w0, w9, eq
    mov w0, wzr
    and w9, w9, #0x1f
    orr w8, w9, w8
    msr FPSR, x8
    ret

fesetexceptflag:
    mrs x8, FPSR
    ldr w9, [x0]
    and w10, w1, #0x1f
    bic w8, w8, w10
    mov w0, wzr
    and w9, w9, w10
    orr w8, w8, w9
    msr FPSR, x8
    ret

fegetround:
    mrs x8, FPCR
    and w0, w8, #0xc00000
    ret

fesetround:
    mov w8, w0
    cmp w0, #3072, lsl #12
    mov w0, #1
    b.hi .l525_0
    and w9, w8, #0xff3fffff
    cbnz w9, .l525_0
    mrs x9, FPCR
    mov w0, wzr
    and w9, w9, #0xff3fffff
    orr w8, w9, w8
    msr FPCR, x8
.l525_0:
    ret

fegetenv:
    mrs x9, FPCR
    mrs x8, FPSR
    bfi x9, x8, #32, #32
    mov x8, x0
    mov w0, wzr
    str x9, [x8]
    ret

feholdexcept:
    mrs x8, FPCR
    mrs x9, FPSR
    bfi x8, x9, #32, #32
    str x8, [x0]
    mrs x8, FPSR
    mov w0, wzr
    and x8, x8, #0xffffffe0
    msr FPSR, x8
    ret

fesetenv:
    cmn x0, #1
    b.eq .l528_0
    ldr x8, [x0]
    b .l528_1
.l528_0:
    mov x8, xzr
.l528_1:
    mov w0, wzr
    lsr x9, x8, #32
    and x8, x8, #0xffffffff
    msr FPCR, x8
    msr FPSR, x9
    ret

fegetmode:
    mov x8, x0
    mov w0, wzr
    mrs x9, FPCR
    str w9, [x8]
    ret

fesetmode:
    cmn x0, #1
    b.eq .l530_0
    ldr w8, [x0]
    b .l530_1
.l530_0:
    mov x8, xzr
.l530_1:
    mov w0, wzr
    msr FPCR, x8
    ret

fegetexcept:
    mov w0, wzr
    ret

feenableexcept:
    tst w0, #0x1f
    csetm w0, ne
    ret

fedisableexcept:
    mov w0, wzr
    ret

fetestexcept:
    mrs x8, FPSR
    and w8, w0, w8
    and w0, w8, #0x1f
    ret

fegetexceptflag:
    mrs x9, FPSR
    mov x8, x0
    mov w0, wzr
    and w9, w1, w9
    and w9, w9, #0x1f
    str w9, [x8]
    ret

fetestexceptflag:
    ldr w8, [x0]
    and w8, w1, w8
    and w0, w8, #0x1f
    ret

feupdateenv:
    cmn x0, #1
    mrs x8, FPSR
    b.eq .l537_0
    ldr x9, [x0]
    b .l537_1
.l537_0:
    mov x9, xzr
.l537_1:
    and w10, w8, #0x1f
    lsr x11, x9, #32
    and x9, x9, #0xffffffff
    msr FPCR, x9
    orr w9, w10, #0x10
    tst w8, #0xc
    csel w8, w10, w9, eq
    mov w0, wzr
    msr FPSR, x11
    mrs x9, FPSR
    orr w8, w8, w9
    msr FPSR, x8
    ret

__lasm_rounding:
    mov w0, wzr
    ret

__lasm_rounding.rounds:
    mrs x8, FPCR
    mov w9, #12576
    ubfx x8, x8, #20, #12
    and w8, w8, #0xc
    lsr w8, w9, w8
    and w0, w8, #0x3
    ret

__lasm_flag:
    ret

__lasm_flag.rounds:
    mrs x8, FPSR
    orr w8, w8, w0
    msr FPSR, x8
    ret

scalbn:
    cmp w0, #1024
    b.lt .l542_0
    mov x8, #9214364837600034816
    cmp w0, #2046
    mov w9, #1023
    fmov d1, x8
    mov w8, #2046
    csel w8, w0, w8, lt
    cmp w0, #2046
    sub w8, w8, #1023
    fmul d0, d0, d1
    csel w0, w9, w8, hi
    b .l542_1
.l542_0:
    cmn w0, #1023
    b.gt .l542_1
    mov x8, #243194379878006784
    cmn w0, #1992
    fmov d1, x8
    fmul d0, d0, d1
    b.hi .l542_2
    fmov d1, x8
    add w8, w0, #1938
    cmn w0, #2960
    mov w9, #-1022
    csel w0, w9, w8, lo
    fmul d0, d0, d1
    b .l542_1
.l542_2:
    add w0, w0, #969
.l542_1:
    add w8, w0, #1023
    lsl x8, x8, #52
    fmov d1, x8
    fmul d0, d0, d1
    ret

ldexp:
    b scalbn

scalbln:
    mov x8, #-9999
    mov w9, #9999
    cmp x0, x8
    csel x8, x0, x8, gt
    cmp x8, x9
    csel x0, x8, x9, lt
    b scalbn

scalbnf:
    str x30, [sp, #-16]!
    fcvt d0, s0
    bl scalbn
    fcvt s0, d0
    ldr x30, [sp], #16
    ret

ldexpf:
    str x30, [sp, #-16]!
    fcvt d0, s0
    bl scalbn
    fcvt s0, d0
    ldr x30, [sp], #16
    ret

__lasm_exp:
    fcmp d0, d0
    b.vs .l547_0
    adrp x8, .l547_1
    ldr d2, [x8, :lo12:.l547_1]
    fcmp d0, d2
    b.le .l547_2
    mov x8, #9218868437227405312
    fmov d2, x8
    b .l547_3
.l547_2:
    adrp x8, .l547_4
    movi d2, #0000000000000000
    ldr d3, [x8, :lo12:.l547_4]
    fcmp d0, d3
    b.pl .l547_5
.l547_3:
    fmov d0, d2
    ret
.l547_5:
    adrp x8, .l547_6
    adrp x9, __lasm_exp_table
    add x9, x9, :lo12:__lasm_exp_table
    ldr d2, [x8, :lo12:.l547_6]
    adrp x8, .l547_7
    ldr d5, [x8, :lo12:.l547_7]
    adrp x8, .l547_8
    fmul d3, d0, d2
    fmov d2, #0.50000000
    ldr d6, [x8, :lo12:.l547_8]
    adrp x8, .l547_9
    ldr d17, [x8, :lo12:.l547_9]
    adrp x8, .l547_10
    fadd d3, d3, d2
    frintm d4, d3
    fmul d5, d4, d5
    fmul d6, d4, d6
    fmul d4, d4, d17
    fadd d0, d0, d5
    fadd d1, d1, d4
    ldr d4, [x8, :lo12:.l547_10]
    adrp x8, .l547_11
    fadd d5, d6, d0
    fsub d7, d5, d0
    fsub d16, d5, d7
    fsub d6, d6, d7
    fsub d0, d0, d16
    fadd d0, d6, d0
    ldr d6, [x8, :lo12:.l547_11]
    adrp x8, .l547_12
    fadd d0, d1, d0
    fadd d1, d5, d0
    fmul d4, d1, d4
    fsub d5, d5, d1
    fadd d4, d4, d6
    ldr d6, [x8, :lo12:.l547_12]
    adrp x8, .l547_13
    fadd d0, d0, d5
    fmul d4, d1, d4
    fadd d4, d4, d6
    ldr d6, [x8, :lo12:.l547_13]
    adrp x8, .l547_14
    fmul d4, d1, d4
    fadd d4, d4, d6
    ldr d6, [x8, :lo12:.l547_14]
    fcvtms w8, d3
    fmul d4, d1, d4
    and w10, w8, #0x1f
    asr w0, w8, #5
    add x9, x9, w10, uxtw #4
    adrp x10, .l547_15
    cmn w0, #1022
    fadd d4, d4, d6
    fmul d6, d1, d1
    fmul d4, d1, d4
    fadd d4, d4, d2
    fmul d4, d6, d4
    ldp d5, d6, [x9]
    fadd d0, d0, d4
    ldr d4, [x10, :lo12:.l547_15]
    fmul d7, d5, d4
    fadd d3, d1, d0
    fsub d16, d7, d5
    fmul d4, d3, d4
    fsub d1, d1, d3
    fsub d7, d7, d16
    fmul d16, d3, d5
    fsub d17, d4, d3
    fadd d0, d0, d1
    fsub d19, d5, d7
    fadd d1, d5, d16
    fsub d4, d4, d17
    fmul d0, d0, d5
    fsub d5, d5, d1
    fsub d17, d3, d4
    fmul d18, d4, d7
    fmul d4, d4, d19
    fmul d3, d3, d6
    fsub d18, d18, d16
    fmul d7, d17, d7
    fmul d17, d17, d19
    fadd d0, d0, d3
    fadd d3, d16, d5
    fadd d7, d7, d18
    fadd d4, d4, d7
    fadd d4, d17, d4
    fadd d4, d6, d4
    fadd d0, d0, d4
    fadd d3, d3, d0
    fadd d0, d1, d3
    b.gt .l547_16
    mov w8, #1
    fsub d6, d1, d0
    sub w8, w8, w0
    lsl x8, x8, #52
    fmov d4, x8
    mov x8, #4372995238176751616
    fadd d3, d3, d6
    fadd d5, d0, d4
    fsub d1, d5, d4
    fmov d5, x8
    fsub d6, d0, d1
    fmul d0, d4, d5
    fadd d3, d3, d6
    fmul d2, d0, d2
    fcmp d3, d2
    b.le .l547_17
    fadd d0, d0, d1
    b scalbn
.l547_17:
    fmov d2, #-0.50000000
    fmul d2, d0, d2
    fcmp d3, d2
    b.pl .l547_18
    fsub d0, d1, d0
.l547_16:
    b scalbn
.l547_18:
    fmov d0, d1
    b scalbn
.l547_0:
    fmov d2, d0
    b .l547_3
    .section .rodata
    .balign 8
.l547_1:
    .xword 0x4086300000000000
.l547_4:
    .xword 0xc087500000000000
.l547_6:
    .xword 0x40471547652b82fe
.l547_7:
    .xword 0xbf962e42fee00000
.l547_8:
    .xword 0xbd9a39ef35600000
.l547_9:
    .xword 0xbb993c7673007e5f
.l547_10:
    .xword 0x3f2a01a01a01a01a
.l547_11:
    .xword 0x3f56c16c16c16c17
.l547_12:
    .xword 0x3f81111111111111
.l547_13:
    .xword 0x3fa5555555555555
.l547_14:
    .xword 0x3fc5555555555555
.l547_15:
    .xword 0x41a0000002000000
    .balign 4

exp:
    movi d1, #0000000000000000
    b __lasm_exp

exp2:
    str d8, [sp, #-16]!
    fabs d1, d0
    adrp x8, .l549_0
    str x30, [sp, #8]
    ldr d2, [x8, :lo12:.l549_0]
    fcmp d1, d2
    b.le .l549_1
    movi d1, #0000000000000000
.l549_2:
    ldr x30, [sp, #8]
    ldr d8, [sp], #16
    b __lasm_exp
.l549_1:
    frintm d1, d0
    fcmp d1, d0
    b.ne .l549_3
    fcvtzs w8, d0
    movi d0, #0000000000000000
    mov x9, #243194379878006784
    fmov d1, x9
    mov w10, #-1022
    ldr x30, [sp, #8]
    add w11, w8, #1938
    cmn w8, #2960
    csel w9, w10, w11, lo
    cmn w8, #1992
    add w10, w8, #969
    fcsel d0, d1, d0, hi
    fmov d1, #1.00000000
    csel w9, w10, w9, hi
    cmn w8, #1023
    mov w10, #2046
    mov w11, #1023
    csel w9, w8, w9, gt
    fcsel d0, d1, d0, gt
    cmp w8, #2046
    csel w10, w8, w10, lt
    cmp w8, #2046
    sub w10, w10, #1023
    csel w10, w11, w10, hi
    mov x11, #9214364837600034816
    cmp w8, #1024
    fmov d1, x11
    csel w8, w9, w10, lt
    add w8, w8, #1023
    lsl x8, x8, #52
    fcsel d0, d0, d1, lt
    fmov d1, x8
    fmul d0, d0, d1
    ldr d8, [sp], #16
    ret
.l549_3:
    fmov d1, #0.50000000
    adrp x8, .l549_4
    fadd d1, d0, d1
    frintm d8, d1
    ldr d1, [x8, :lo12:.l549_4]
    fcmp d8, d1
    b.le .l549_5
    fsub d0, d0, d8
    adrp x8, .l549_6
    adrp x9, .l549_7
    ldr d1, [x8, :lo12:.l549_6]
    adrp x8, .l549_8
    ldr d3, [x9, :lo12:.l549_7]
    fmul d1, d0, d1
    fsub d2, d1, d0
    fsub d1, d1, d2
    ldr d2, [x8, :lo12:.l549_8]
    adrp x8, .l549_9
    ldr d5, [x8, :lo12:.l549_9]
    adrp x8, .l549_10
    fmul d2, d0, d2
    fmul d4, d1, d3
    fmul d6, d1, d5
    fsub d1, d0, d1
    fsub d4, d4, d2
    fmul d3, d1, d3
    fmul d1, d1, d5
    fsub d4, d4, d6
    ldr d6, [x8, :lo12:.l549_10]
    fmul d0, d0, d6
    fadd d3, d3, d4
    movi d4, #0000000000000000
    fsub d1, d3, d1
    fadd d0, d0, d4
    fadd d1, d0, d1
    fadd d0, d2, d1
    fsub d2, d2, d0
    fadd d1, d1, d2
    bl __lasm_exp
    ldr x30, [sp, #8]
    fcvtzs w0, d8
    ldr d8, [sp], #16
    b scalbn
.l549_5:
    adrp x8, .l549_6
    adrp x9, .l549_7
    ldr d1, [x8, :lo12:.l549_6]
    adrp x8, .l549_8
    ldr d3, [x9, :lo12:.l549_7]
    fmul d1, d0, d1
    fsub d2, d1, d0
    fsub d1, d1, d2
    ldr d2, [x8, :lo12:.l549_8]
    adrp x8, .l549_9
    ldr d5, [x8, :lo12:.l549_9]
    adrp x8, .l549_10
    fmul d2, d0, d2
    fmul d4, d1, d3
    fsub d6, d0, d1
    fmul d1, d1, d5
    fsub d4, d4, d2
    fmul d3, d6, d3
    fsub d1, d4, d1
    ldr d4, [x8, :lo12:.l549_10]
    fmul d0, d0, d4
    movi d4, #0000000000000000
    fadd d1, d3, d1
    fmul d3, d6, d5
    fadd d0, d0, d4
    fsub d1, d1, d3
    fadd d1, d0, d1
    fadd d0, d2, d1
    fsub d2, d2, d0
    fadd d1, d1, d2
    b .l549_2
    .section .rodata
    .balign 8
.l549_0:
    .xword 0x4091300000000000
.l549_4:
    .xword 0xc08fe00000000000
.l549_6:
    .xword 0x41a0000002000000
.l549_7:
    .xword 0x3fe62e4300000000
.l549_8:
    .xword 0x3fe62e42fefa39ef
.l549_9:
    .xword 0x3e205c6110000000
.l549_10:
    .xword 0x3c7abc9e3b39803f
    .balign 4

exp10:
    fabs d1, d0
    mov x8, #4645744490609377280
    fmov d2, x8
    fcmp d1, d2
    b.le .l550_0
    fmov d1, #3.00000000
    fmul d0, d0, d1
    movi d1, #0000000000000000
    b __lasm_exp
.l550_0:
    adrp x8, .l550_1
    adrp x9, .l550_2
    ldr d1, [x8, :lo12:.l550_1]
    adrp x8, .l550_3
    ldr d3, [x9, :lo12:.l550_2]
    fmul d1, d0, d1
    fsub d2, d1, d0
    fsub d1, d1, d2
    ldr d2, [x8, :lo12:.l550_3]
    adrp x8, .l550_4
    ldr d5, [x8, :lo12:.l550_4]
    adrp x8, .l550_5
    fmul d2, d0, d2
    fmul d4, d1, d3
    fsub d6, d0, d1
    fmul d1, d1, d5
    fsub d4, d4, d2
    fmul d3, d6, d3
    fadd d1, d1, d4
    ldr d4, [x8, :lo12:.l550_5]
    fmul d0, d0, d4
    movi d4, #0000000000000000
    fadd d1, d3, d1
    fmul d3, d6, d5
    fadd d0, d0, d4
    fadd d1, d3, d1
    fadd d1, d0, d1
    fadd d0, d2, d1
    fsub d2, d2, d0
    fadd d1, d1, d2
    b __lasm_exp
    .section .rodata
.l550_1:
    .xword 0x41a0000002000000
.l550_2:
    .xword 0x40026bb1b8000000
    .balign 8
.l550_3:
    .xword 0x40026bb1bbb55516
.l550_4:
    .xword 0x3e5daaa8b0000000
.l550_5:
    .xword 0xbcaf48ad494ea3e9
    .balign 4

__lasm_expm1:
    adrp x8, .l551_0
    fmov d2, #0.50000000
    movi d17, #0000000000000000
    ldr d1, [x8, :lo12:.l551_0]
    adrp x8, .l551_1
    adrp x9, __lasm_exp_table
    add x9, x9, :lo12:__lasm_exp_table
    ldr d4, [x8, :lo12:.l551_1]
    adrp x8, .l551_2
    fmul d1, d0, d1
    ldr d5, [x8, :lo12:.l551_2]
    adrp x8, .l551_3
    ldr d16, [x8, :lo12:.l551_3]
    adrp x8, .l551_4
    fadd d1, d1, d2
    frintm d3, d1
    fmul d4, d3, d4
    fmul d5, d3, d5
    fmul d3, d3, d16
    fadd d0, d0, d4
    fadd d3, d3, d17
    fadd d4, d5, d0
    fsub d6, d4, d0
    fsub d7, d4, d6
    fsub d5, d5, d6
    fsub d0, d0, d7
    fadd d0, d5, d0
    ldr d5, [x8, :lo12:.l551_4]
    adrp x8, .l551_5
    ldr d6, [x8, :lo12:.l551_5]
    adrp x8, .l551_6
    fadd d3, d3, d0
    fadd d0, d4, d3
    fmul d5, d0, d5
    fsub d4, d4, d0
    fadd d5, d5, d6
    ldr d6, [x8, :lo12:.l551_6]
    adrp x8, .l551_7
    fadd d3, d3, d4
    fmul d5, d0, d5
    fadd d5, d5, d6
    ldr d6, [x8, :lo12:.l551_7]
    adrp x8, .l551_8
    fmul d5, d0, d5
    fadd d5, d5, d6
    ldr d6, [x8, :lo12:.l551_8]
    fcvtms w8, d1
    fmul d5, d0, d5
    and w10, w8, #0x1f
    lsr w8, w8, #5
    add x9, x9, w10, uxtw #4
    adrp x10, .l551_9
    add w8, w8, #1023
    lsl x8, x8, #52
    fadd d5, d5, d6
    fmul d6, d0, d0
    fmul d5, d0, d5
    fadd d2, d5, d2
    ldp d4, d5, [x9]
    fmul d2, d6, d2
    fadd d1, d3, d2
    ldr d3, [x10, :lo12:.l551_9]
    fmul d6, d4, d3
    fadd d2, d0, d1
    fsub d7, d6, d4
    fmul d3, d2, d3
    fsub d0, d0, d2
    fsub d6, d6, d7
    fmul d7, d2, d4
    fsub d16, d3, d2
    fadd d0, d1, d0
    fsub d18, d4, d6
    fsub d3, d3, d16
    fmul d0, d0, d4
    fsub d16, d2, d3
    fmul d17, d3, d6
    fmul d3, d3, d18
    fmul d2, d2, d5
    fsub d17, d17, d7
    fmul d6, d16, d6
    fmul d16, d16, d18
    fmov d18, x8
    fadd d0, d0, d2
    fadd d6, d6, d17
    fadd d17, d4, d7
    fadd d3, d3, d6
    fmul d1, d17, d18
    fmov d6, #-1.00000000
    fsub d4, d4, d17
    fadd d3, d16, d3
    fadd d16, d1, d6
    fadd d4, d7, d4
    fadd d3, d5, d3
    fsub d2, d16, d1
    fadd d0, d0, d3
    fsub d3, d16, d2
    fsub d2, d6, d2
    fadd d0, d4, d0
    fsub d1, d1, d3
    fadd d1, d2, d1
    fmul d0, d0, d18
    fadd d1, d1, d0
    fadd d0, d16, d1
    fsub d2, d16, d0
    fadd d1, d1, d2
    ret
    .section .rodata
    .balign 8
.l551_0:
    .xword 0x40471547652b82fe
.l551_1:
    .xword 0xbf962e42fee00000
.l551_2:
    .xword 0xbd9a39ef35600000
.l551_3:
    .xword 0xbb993c7673007e5f
.l551_4:
    .xword 0x3f2a01a01a01a01a
.l551_5:
    .xword 0x3f56c16c16c16c17
.l551_6:
    .xword 0x3f81111111111111
.l551_7:
    .xword 0x3fa5555555555555
.l551_8:
    .xword 0x3fc5555555555555
.l551_9:
    .xword 0x41a0000002000000
    .balign 4

expm1:
    fmov d1, d0
    fcmp d0, #0.0
    b.eq .l552_0
    b.vs .l552_0
    fabs d2, d0
    mov x8, #4363988038922010624
    fmov d1, x8
    fcmp d2, d1
    b.pl .l552_1
    fmov d1, d0
.l552_0:
    fmov d0, d1
    ret
.l552_1:
    adrp x8, .l552_2
    ldr d1, [x8, :lo12:.l552_2]
    fcmp d0, d1
    b.le .l552_3
    movi d1, #0000000000000000
    b __lasm_exp
.l552_3:
    mov x8, #-4592545720011063296
    fmov d1, x8
    fcmp d0, d1
    fmov d1, #-1.00000000
    b.mi .l552_0
    adrp x8, .l552_4
    ldr d1, [x8, :lo12:.l552_4]
    fcmp d2, d1
    b.pl .l552_5
    adrp x8, .l552_6
    fmov d3, #0.50000000
    ldr d1, [x8, :lo12:.l552_6]
    adrp x8, .l552_7
    ldr d2, [x8, :lo12:.l552_7]
    adrp x8, .l552_8
    fmul d1, d0, d1
    fadd d1, d1, d2
    ldr d2, [x8, :lo12:.l552_8]
    adrp x8, .l552_9
    ldr d4, [x8, :lo12:.l552_9]
    adrp x8, .l552_10
    ldr d5, [x8, :lo12:.l552_10]
    fmul d1, d1, d0
    fadd d1, d1, d2
    fmul d2, d0, d0
    fmul d1, d1, d0
    fmul d3, d2, d3
    fmul d2, d2, d0
    fadd d1, d1, d4
    fadd d4, d3, d0
    fmul d1, d1, d0
    fsub d0, d0, d4
    fadd d1, d1, d5
    fadd d0, d3, d0
    fmul d1, d2, d1
    fadd d0, d0, d1
    fadd d1, d4, d0
    b .l552_0
.l552_5:
    str x30, [sp, #-16]!
    bl __lasm_expm1
    fmov d1, d0
    ldr x30, [sp], #16
    b .l552_0
    .section .rodata
    .balign 8
.l552_2:
    .xword 0x4086280000000000
.l552_4:
    .xword 0x3f761e4f765fd8ae
.l552_6:
    .xword 0x3f2a01a01a01a01a
.l552_7:
    .xword 0x3f56c16c16c16c17
.l552_8:
    .xword 0x3f81111111111111
.l552_9:
    .xword 0x3fa5555555555555
.l552_10:
    .xword 0x3fc5555555555555
    .balign 4

__lasm_log:
    mov x8, #4850376798678024192
    mov x9, #140737488355328
    mov w12, #24
    fmov d2, x8
    mov x8, #4503599627370496
    movk x9, #49177, lsl #48
    fmov d4, x8
    adrp x13, __lasm_log_table
    add x13, x13, :lo12:__lasm_log_table
    fmul d3, d0, d2
    fcmp d0, d4
    fcsel d0, d3, d0, mi
    fmov x8, d0
    add x9, x8, x9
    and x10, x9, #0xfff0000000000000
    asr x9, x9, #52
    sub x11, x8, x10
    fmov d4, x11
    and x11, x11, #0xfffffffff8000000
    fmov d5, x11
    mov x11, #4607182418800017408
    sub x10, x11, x10
    adrp x11, .l553_0
    fcvtzs w8, d4, #8
    fmov d7, x10
    mov w10, #-54
    fsub d4, d4, d5
    csel w10, w10, wzr, mi
    smaddl x8, w8, w12, x13
    mov x12, #-4320
    add x8, x8, x12
    ldp d3, d0, [x8]
    fmul d6, d3, d5
    fmov d5, #-1.00000000
    fmul d4, d4, d3
    fadd d5, d6, d5
    fmul d6, d1, d2
    fadd d2, d4, d5
    fcsel d1, d6, d1, mi
    cmp w9, #1000
    add w9, w10, w9
    fsub d6, d2, d5
    fmul d1, d1, d7
    movi d7, #0000000000000000
    fsub d16, d6, d2
    fcsel d1, d7, d1, gt
    fsub d4, d4, d6
    scvtf d7, w9
    adrp x9, .l553_1
    fadd d5, d5, d16
    fmul d1, d1, d3
    fadd d4, d4, d5
    fmov d5, #0.12500000
    fadd d3, d1, d4
    ldr d4, [x11, :lo12:.l553_0]
    adrp x11, .l553_2
    fadd d1, d2, d3
    fmul d4, d1, d4
    fmul d17, d1, d1
    fsub d2, d2, d1
    fadd d4, d4, d5
    ldr d5, [x11, :lo12:.l553_2]
    adrp x11, .l553_3
    fadd d2, d3, d2
    fmul d4, d1, d4
    fsub d4, d5, d4
    ldr d5, [x11, :lo12:.l553_3]
    adrp x11, .l553_4
    fmul d4, d1, d4
    fsub d4, d5, d4
    ldr d5, [x11, :lo12:.l553_4]
    adrp x11, .l553_5
    ldr d6, [x11, :lo12:.l553_5]
    fmul d5, d1, d5
    fmul d4, d1, d4
    fsub d16, d5, d1
    fsub d4, d6, d4
    ldr d6, [x9, :lo12:.l553_1]
    adrp x9, .l553_6
    ldr d24, [x9, :lo12:.l553_6]
    adrp x9, .l553_7
    fmul d6, d7, d6
    fsub d5, d5, d16
    fmov d16, #0.25000000
    ldr d27, [x9, :lo12:.l553_7]
    fmul d4, d1, d4
    fmul d7, d7, d27
    fadd d18, d6, d0
    fmul d19, d5, d5
    fsub d20, d1, d5
    fsub d4, d16, d4
    fmov d16, #-0.50000000
    fadd d21, d18, d1
    fsub d19, d19, d17
    fmul d5, d5, d20
    fmul d22, d17, d16
    fsub d23, d18, d6
    fmul d17, d1, d17
    fmul d4, d1, d4
    fsub d25, d21, d18
    fadd d19, d19, d5
    fadd d26, d21, d22
    fsub d0, d0, d23
    fsub d4, d24, d4
    fsub d24, d18, d23
    fsub d28, d21, d25
    fadd d5, d5, d19
    ldr d19, [x8, #16]
    fsub d29, d26, d21
    fmul d4, d17, d4
    fsub d6, d6, d24
    fmul d17, d20, d20
    fsub d20, d1, d25
    fadd d3, d7, d19
    fmul d1, d1, d2
    fsub d18, d18, d28
    fsub d23, d29, d26
    fadd d7, d26, d4
    fadd d5, d17, d5
    fadd d0, d0, d6
    fadd d3, d3, d2
    fadd d6, d20, d18
    fsub d18, d22, d29
    fadd d17, d21, d23
    fsub d2, d7, d26
    fsub d1, d3, d1
    fmul d3, d5, d16
    fadd d0, d0, d6
    fadd d17, d18, d17
    fsub d5, d2, d7
    fsub d2, d4, d2
    fadd d1, d1, d3
    fadd d0, d0, d17
    fadd d3, d26, d5
    fadd d0, d0, d1
    fadd d1, d2, d3
    fadd d1, d0, d1
    fadd d0, d7, d1
    fsub d2, d7, d0
    fadd d1, d1, d2
    ret
    .section .rodata
.l553_0:
    .xword 0xbfbc71c71c71c71c
.l553_1:
    .xword 0x3fe62e42fefa2000
.l553_2:
    .xword 0x3fc2492492492492
.l553_3:
    .xword 0x3fc5555555555555
    .balign 8
.l553_4:
    .xword 0x41a0000002000000
.l553_5:
    .xword 0x3fc999999999999a
.l553_6:
    .xword 0x3fd5555555555555
.l553_7:
    .xword 0x3d69ef35793c7673
    .balign 4

log:
    fmov x9, d0
    mov x8, #-4503599627370496
    and x10, x9, #0x7fffffffffffffff
    cmn x9, #1
    sub x9, x9, #1
    add x8, x10, x8
    mov w10, #1023
    lsr x8, x8, #53
    ccmp x8, x10, #2, gt
    mov x8, #4503599627370495
    ccmp x9, x8, #0, hs
    b.hs .l554_0
    str x30, [sp, #-16]!
    movi d1, #0000000000000000
    bl __lasm_log
    ldr x30, [sp], #16
    ret
.l554_0:
    mov x8, #9221120237041090560
    fcmp d0, #0.0
    fmov d1, x8
    mov x8, #-4503599627370496
    fcsel d0, d1, d0, mi
    fmov d1, x8
    fcsel d0, d1, d0, eq
    ret

log2:
    fmov x9, d0
    mov x8, #-4503599627370496
    and x10, x9, #0x7fffffffffffffff
    cmn x9, #1
    sub x9, x9, #1
    add x8, x10, x8
    mov w10, #1023
    lsr x8, x8, #53
    ccmp x8, x10, #2, gt
    mov x8, #4503599627370495
    ccmp x9, x8, #0, hs
    b.hs .l555_0
    str x30, [sp, #-16]!
    movi d1, #0000000000000000
    bl __lasm_log
    adrp x8, .l555_1
    adrp x9, .l555_2
    ldr d2, [x8, :lo12:.l555_1]
    adrp x8, .l555_3
    ldr d4, [x9, :lo12:.l555_2]
    fmul d2, d0, d2
    fsub d3, d2, d0
    fsub d2, d2, d3
    ldr d3, [x8, :lo12:.l555_3]
    adrp x8, .l555_4
    ldr d7, [x8, :lo12:.l555_4]
    adrp x8, .l555_5
    fmul d5, d0, d3
    fmul d1, d1, d3
    fmul d6, d2, d4
    fsub d16, d0, d2
    fmul d2, d2, d7
    fsub d6, d6, d5
    fmul d4, d16, d4
    fmul d7, d16, d7
    fsub d2, d6, d2
    ldr d6, [x8, :lo12:.l555_5]
    fmul d0, d0, d6
    fadd d2, d4, d2
    fadd d0, d0, d1
    fsub d2, d2, d7
    fadd d0, d0, d2
    fadd d0, d5, d0
    ldr x30, [sp], #16
    ret
.l555_0:
    mov x8, #9221120237041090560
    fcmp d0, #0.0
    fmov d1, x8
    mov x8, #-4503599627370496
    fcsel d0, d1, d0, mi
    fmov d1, x8
    fcsel d0, d1, d0, eq
    ret
    .section .rodata
.l555_1:
    .xword 0x41a0000002000000
.l555_2:
    .xword 0x3ff7154768000000
    .balign 8
.l555_3:
    .xword 0x3ff71547652b82fe
.l555_4:
    .xword 0x3e46a3e810000000
.l555_5:
    .xword 0x3c7777d0ffda0d24
    .balign 4

log10:
    fmov x9, d0
    mov x8, #-4503599627370496
    and x10, x9, #0x7fffffffffffffff
    cmn x9, #1
    sub x9, x9, #1
    add x8, x10, x8
    mov w10, #1023
    lsr x8, x8, #53
    ccmp x8, x10, #2, gt
    mov x8, #4503599627370495
    ccmp x9, x8, #0, hs
    b.hs .l556_0
    str x30, [sp, #-16]!
    movi d1, #0000000000000000
    bl __lasm_log
    adrp x8, .l556_1
    adrp x9, .l556_2
    ldr d2, [x8, :lo12:.l556_1]
    adrp x8, .l556_3
    ldr d4, [x9, :lo12:.l556_2]
    fmul d2, d0, d2
    fsub d3, d2, d0
    fsub d2, d2, d3
    ldr d3, [x8, :lo12:.l556_3]
    adrp x8, .l556_4
    ldr d7, [x8, :lo12:.l556_4]
    adrp x8, .l556_5
    fmul d5, d0, d3
    fmul d1, d1, d3
    fmul d6, d2, d4
    fsub d16, d0, d2
    fmul d2, d2, d7
    fsub d6, d6, d5
    fmul d4, d16, d4
    fmul d7, d16, d7
    fsub d2, d6, d2
    ldr d6, [x8, :lo12:.l556_5]
    fmul d0, d0, d6
    fadd d2, d4, d2
    fadd d0, d0, d1
    fsub d2, d2, d7
    fadd d0, d0, d2
    fadd d0, d5, d0
    ldr x30, [sp], #16
    ret
.l556_0:
    mov x8, #9221120237041090560
    fcmp d0, #0.0
    fmov d1, x8
    mov x8, #-4503599627370496
    fcsel d0, d1, d0, mi
    fmov d1, x8
    fcsel d0, d1, d0, eq
    ret
    .section .rodata
.l556_1:
    .xword 0x41a0000002000000
.l556_2:
    .xword 0x3fdbcb7b18000000
    .balign 8
.l556_3:
    .xword 0x3fdbcb7b1526e50e
.l556_4:
    .xword 0x3e26c8d790000000
.l556_5:
    .xword 0x3c695355baaafad3
    .balign 4

log1p:
    mov x8, #9218868437227405312
    fmov d1, x8
    fcmp d0, d1
    b.eq .l557_0
    b.vs .l557_0
    fabs d1, d0
    mov x8, #4363988038922010624
    fmov d2, x8
    fcmp d1, d2
    b.mi .l557_0
    fmov d1, #-1.00000000
    fcmp d0, d1
    b.ls .l557_1
    str x30, [sp, #-16]!
    fmov d3, #1.00000000
    fadd d2, d0, d3
    fadd d1, d2, d1
    fsub d4, d1, d2
    fsub d0, d0, d1
    fadd d3, d4, d3
    fadd d1, d0, d3
    fmov d0, d2
    bl __lasm_log
    ldr x30, [sp], #16
.l557_0:
    ret
.l557_1:
    mov x8, #9221120237041090560
    mov x9, #-4503599627370496
    fmov d0, x8
    fmov d1, x9
    fcsel d0, d1, d0, eq
    ret

pow:
    fmov d2, #1.00000000
    fcmp d0, d2
    b.eq .l558_0
    sub sp, sp, #48
    stp d9, d8, [sp, #16]
    fmov d8, d1
    fcmp d1, #0.0
    stp x30, x19, [sp, #32]
    b.eq .l558_1
    fmov d3, d0
    fcmp d0, d8
    b.vs .l558_2
    fabs d2, d8
    mov x8, #4845873199050653696
    frintz d1, d8
    fmov d0, x8
    mov w19, wzr
    fcmp d2, d0
    cset w8, ge
    fcmp d1, d8
    csinc w8, w8, wzr, ne
    fcmp d2, d0
    b.pl .l558_3
    cbz w8, .l558_3
    fcvtzs x9, d8
    and w19, w9, #0x1
.l558_3:
    mov x9, #9218868437227405312
    fabs d0, d3
    fmov d1, x9
    fcmp d2, d1
    b.ne .l558_4
    fmov d1, #1.00000000
    movi d2, #0000000000000000
    fcmp d0, d1
    cset w8, gt
    fcmp d8, #0.0
    cset w9, le
    eor w8, w8, w9
    mov x9, #9218868437227405312
    fmov d3, x9
    cmp w8, #0
    fcsel d2, d3, d2, ne
    fcmp d0, d1
    fcsel d2, d1, d2, eq
    b .l558_1
.l558_4:
    fcmp d3, #0.0
    b.eq .l558_5
    fmov d1, x9
    fcmp d0, d1
    b.eq .l558_5
    fcmp d3, #0.0
    eor w8, w8, #0x1
    csel w8, wzr, w8, pl
    tbnz w8, #0, .l558_6
    fmov d1, #1.00000000
    fcmp d0, d1
    b.eq .l558_7
    mov x8, #4899916394579099648
    fmov d1, x8
    fcmp d2, d1
    b.le .l558_8
    fmov d1, #1.00000000
    fcmp d0, d1
    movi d0, #0000000000000000
    cset w8, gt
    fcmp d8, #0.0
    cset w9, le
    eor w8, w8, w9
    mov x9, #9218868437227405312
    fmov d1, x9
    cmp w8, #0
    fcsel d1, d1, d0, ne
    b .l558_7
.l558_5:
    fcmp d3, #0.0
    movi d0, #0000000000000000
    movi v1.2d, #0xffffffffffffffff
    cset w8, eq
    fcmp d8, #0.0
    fneg v1.2d, v1.2d
    cset w9, pl
    eor w8, w8, w9
    mov x9, #9218868437227405312
    fmov d2, x9
    cmp w8, #0
    fcsel d0, d2, d0, ne
    cmp w19, #0
    bsl v1.16b, v0.16b, v3.16b
    fcsel d2, d1, d0, ne
    b .l558_1
.l558_6:
    mov x8, #9221120237041090560
    fmov d2, x8
    b .l558_1
.l558_8:
    movi d1, #0000000000000000
    movi d9, #0000000000000000
    str q3, [sp]
    bl __lasm_log
    adrp x8, .l558_9
    fmul d1, d1, d8
    ldr d2, [x8, :lo12:.l558_9]
    fmul d3, d0, d2
    fmul d2, d8, d2
    fsub d4, d3, d0
    fsub d5, d2, d8
    fsub d3, d3, d4
    fsub d2, d2, d5
    fmul d4, d0, d8
    fsub d5, d8, d2
    fmul d6, d2, d3
    fsub d7, d0, d3
    fmul d0, d0, d9
    fsub d6, d6, d4
    fmul d3, d5, d3
    fmul d2, d2, d7
    fmul d5, d5, d7
    fadd d0, d0, d1
    fadd d3, d3, d6
    fadd d2, d2, d3
    fadd d2, d5, d2
    fadd d1, d0, d2
    fadd d0, d4, d1
    fsub d2, d4, d0
    fadd d1, d1, d2
    bl __lasm_exp
    fmov d1, d0
    ldr q3, [sp]
.l558_7:
    fcmp d3, #0.0
    fneg d0, d1
    cset w8, mi
    tst w8, w19
    fcsel d2, d0, d1, ne
.l558_1:
    ldp x30, x19, [sp, #32]
    ldp d9, d8, [sp, #16]
    add sp, sp, #48
.l558_0:
    fmov d0, d2
    ret
.l558_2:
    fadd d2, d3, d8
    b .l558_1
    .section .rodata
    .balign 8
.l558_9:
    .xword 0x41a0000002000000
    .balign 4

cbrt:
    fmov d2, d0
    fcmp d0, #0.0
    b.eq .l559_0
    fabs d0, d2
    mov x8, #9218868437227405312
    fmov d1, x8
    fcmp d0, d1
    b.pl .l559_0
    sub sp, sp, #32
    movi d1, #0000000000000000
    str x30, [sp, #16]
    str q2, [sp]
    bl __lasm_log
    adrp x8, .l559_1
    adrp x9, .l559_2
    ldr d2, [x8, :lo12:.l559_1]
    adrp x8, .l559_3
    ldr d4, [x9, :lo12:.l559_2]
    fmul d2, d0, d2
    fsub d3, d2, d0
    fsub d2, d2, d3
    ldr d3, [x8, :lo12:.l559_3]
    adrp x8, .l559_4
    ldr d7, [x8, :lo12:.l559_4]
    adrp x8, .l559_5
    fmul d5, d0, d3
    fmul d1, d1, d3
    fmul d6, d2, d4
    fsub d16, d0, d2
    fmul d2, d2, d7
    fsub d6, d6, d5
    fmul d4, d16, d4
    fmul d7, d16, d7
    fsub d2, d6, d2
    ldr d6, [x8, :lo12:.l559_5]
    fmul d0, d0, d6
    fadd d2, d4, d2
    fadd d0, d0, d1
    fsub d2, d2, d7
    fadd d1, d0, d2
    fadd d0, d5, d1
    fsub d2, d5, d0
    fadd d1, d1, d2
    bl __lasm_exp
    movi v1.2d, #0xffffffffffffffff
    ldr q2, [sp]
    ldr x30, [sp, #16]
    fneg v1.2d, v1.2d
    bif v0.16b, v2.16b, v1.16b
    add sp, sp, #32
    ret
.l559_0:
    fmov d0, d2
    ret
    .section .rodata
.l559_1:
    .xword 0x41a0000002000000
.l559_2:
    .xword 0x3fd5555558000000
    .balign 8
.l559_3:
    .xword 0x3fd5555555555555
.l559_4:
    .xword 0x3e25555558000000
.l559_5:
    .xword 0x3c75555555555555
    .balign 4

__lasm_half_exp:
    adrp x8, .l560_0
    fmov d2, #0.50000000
    movi d17, #0000000000000000
    ldr d1, [x8, :lo12:.l560_0]
    adrp x8, .l560_1
    adrp x9, __lasm_exp_table
    add x9, x9, :lo12:__lasm_exp_table
    ldr d4, [x8, :lo12:.l560_1]
    adrp x8, .l560_2
    fmul d1, d0, d1
    ldr d5, [x8, :lo12:.l560_2]
    adrp x8, .l560_3
    ldr d16, [x8, :lo12:.l560_3]
    adrp x8, .l560_4
    fadd d1, d1, d2
    frintm d3, d1
    fmul d4, d3, d4
    fmul d5, d3, d5
    fmul d3, d3, d16
    fadd d0, d0, d4
    fadd d3, d3, d17
    fadd d4, d5, d0
    fsub d6, d4, d0
    fsub d7, d4, d6
    fsub d5, d5, d6
    fsub d0, d0, d7
    fadd d0, d5, d0
    ldr d5, [x8, :lo12:.l560_4]
    adrp x8, .l560_5
    ldr d6, [x8, :lo12:.l560_5]
    adrp x8, .l560_6
    fadd d0, d3, d0
    fadd d3, d4, d0
    fmul d5, d3, d5
    fsub d4, d4, d3
    fadd d5, d5, d6
    ldr d6, [x8, :lo12:.l560_6]
    adrp x8, .l560_7
    fadd d0, d0, d4
    fmul d5, d3, d5
    fadd d5, d5, d6
    ldr d6, [x8, :lo12:.l560_7]
    adrp x8, .l560_8
    fmul d5, d3, d5
    fadd d5, d5, d6
    ldr d6, [x8, :lo12:.l560_8]
    fcvtms w8, d1
    fmul d5, d3, d5
    and w10, w8, #0x1f
    asr w8, w8, #5
    add x9, x9, w10, uxtw #4
    adrp x10, .l560_9
    sub w0, w8, #1
    fadd d5, d5, d6
    fmul d6, d3, d3
    fmul d5, d3, d5
    fadd d2, d5, d2
    ldp d4, d5, [x9]
    fmul d2, d6, d2
    fadd d0, d0, d2
    ldr d2, [x10, :lo12:.l560_9]
    fmul d6, d4, d2
    fadd d1, d3, d0
    fsub d7, d6, d4
    fmul d2, d1, d2
    fsub d3, d3, d1
    fsub d6, d6, d7
    fmul d7, d1, d4
    fsub d16, d2, d1
    fadd d0, d0, d3
    fsub d18, d4, d6
    fadd d3, d4, d7
    fsub d2, d2, d16
    fmul d0, d0, d4
    fsub d4, d4, d3
    fsub d16, d1, d2
    fmul d17, d2, d6
    fmul d2, d2, d18
    fmul d1, d1, d5
    fsub d17, d17, d7
    fmul d6, d16, d6
    fmul d16, d16, d18
    fadd d0, d0, d1
    fadd d1, d7, d4
    fadd d6, d6, d17
    fadd d2, d2, d6
    fadd d2, d16, d2
    fadd d2, d5, d2
    fadd d0, d0, d2
    fadd d0, d1, d0
    fadd d0, d3, d0
    b scalbn
    .section .rodata
    .balign 8
.l560_0:
    .xword 0x40471547652b82fe
.l560_1:
    .xword 0xbf962e42fee00000
.l560_2:
    .xword 0xbd9a39ef35600000
.l560_3:
    .xword 0xbb993c7673007e5f
.l560_4:
    .xword 0x3f2a01a01a01a01a
.l560_5:
    .xword 0x3f56c16c16c16c17
.l560_6:
    .xword 0x3f81111111111111
.l560_7:
    .xword 0x3fa5555555555555
.l560_8:
    .xword 0x3fc5555555555555
.l560_9:
    .xword 0x41a0000002000000
    .balign 4

sinh:
    sub sp, sp, #32
    fmov d3, d0
    fabs d0, d0
    mov x8, #9218868437227405312
    fmov d1, x8
    mov x8, #4481081629233643520
    str x30, [sp, #16]
    fcmp d0, d1
    fmov d1, x8
    fccmp d0, d1, #8, mi
    b.mi .l561_0
    adrp x8, .l561_1
    ldr d1, [x8, :lo12:.l561_1]
    fcmp d0, d1
    b.pl .l561_2
    fmul d0, d3, d3
    adrp x8, .l561_3
    ldr d1, [x8, :lo12:.l561_3]
    adrp x8, .l561_4
    ldr d2, [x8, :lo12:.l561_4]
    adrp x8, .l561_5
    fmul d1, d0, d1
    fadd d1, d1, d2
    ldr d2, [x8, :lo12:.l561_5]
    adrp x8, .l561_6
    fmul d1, d0, d1
    fadd d1, d1, d2
    ldr d2, [x8, :lo12:.l561_6]
    fmul d1, d0, d1
    fmul d0, d0, d3
    fadd d1, d1, d2
    fmul d0, d0, d1
    fadd d3, d0, d3
.l561_0:
    fmov d0, d3
    b .l561_7
.l561_2:
    mov x8, #4630826316843712512
    fmov d1, x8
    fcmp d0, d1
    b.le .l561_8
    adrp x8, .l561_9
    ldr d1, [x8, :lo12:.l561_9]
    fcmp d0, d1
    b.le .l561_10
    mov x8, #9218868437227405312
    fmov d0, x8
    b .l561_11
.l561_8:
    str q3, [sp]
    bl __lasm_expm1
    fmov d2, #1.00000000
    adrp x8, .l561_12
    ldr d6, [x8, :lo12:.l561_12]
    fadd d3, d0, d2
    fsub d4, d3, d0
    fsub d5, d3, d4
    fsub d2, d2, d4
    movi d4, #0000000000000000
    fsub d5, d0, d5
    fadd d4, d1, d4
    fadd d2, d2, d5
    fadd d2, d4, d2
    fadd d4, d3, d2
    fdiv d5, d0, d4
    fsub d3, d3, d4
    fadd d2, d2, d3
    fmul d7, d5, d6
    fmul d6, d4, d6
    fmul d2, d5, d2
    fsub d16, d7, d5
    fsub d17, d6, d4
    fsub d7, d7, d16
    fsub d6, d6, d17
    fmul d16, d4, d5
    fsub d17, d4, d6
    fmul d18, d6, d7
    fsub d19, d5, d7
    fsub d18, d18, d16
    fmul d7, d7, d17
    fmul d6, d6, d19
    fadd d7, d7, d18
    fadd d6, d6, d7
    fmul d7, d17, d19
    fadd d6, d7, d6
    fsub d7, d0, d16
    fsub d3, d7, d6
    fadd d3, d1, d3
    fsub d2, d3, d2
    fdiv d2, d2, d4
    fadd d3, d5, d2
    fadd d4, d0, d3
    fsub d5, d5, d3
    fsub d6, d4, d0
    fadd d2, d2, d5
    fsub d7, d4, d6
    fsub d3, d3, d6
    fadd d1, d1, d2
    fmov d2, #0.50000000
    fsub d0, d0, d7
    fadd d0, d3, d0
    fadd d0, d1, d0
    movi v1.2d, #0xffffffffffffffff
    fadd d0, d4, d0
    fneg v1.2d, v1.2d
    fmul d0, d0, d2
    ldr q2, [sp]
    bif v0.16b, v2.16b, v1.16b
    b .l561_13
.l561_10:
    str q3, [sp]
    bl __lasm_half_exp
    ldr q3, [sp]
.l561_11:
    movi v1.2d, #0xffffffffffffffff
    fneg v1.2d, v1.2d
    bif v0.16b, v3.16b, v1.16b
.l561_13:
.l561_7:
    ldr x30, [sp, #16]
    add sp, sp, #32
    ret
    .section .rodata
    .balign 8
.l561_1:
    .xword 0x3f947ae147ae147b
.l561_3:
    .xword 0x3ec71de3a556c734
.l561_4:
    .xword 0x3f2a01a01a01a01a
.l561_5:
    .xword 0x3f81111111111111
.l561_6:
    .xword 0x3fc5555555555555
.l561_9:
    .xword 0x4086380000000000
.l561_12:
    .xword 0x41a0000002000000
    .balign 4

cosh:
    fabs d0, d0
    mov x8, #9218868437227405312
    fmov d1, x8
    fcmp d0, d1
    b.pl .l562_0
    mov x8, #4630826316843712512
    fmov d1, x8
    fcmp d0, d1
    b.le .l562_1
    adrp x8, .l562_2
    ldr d1, [x8, :lo12:.l562_2]
    fcmp d0, d1
    b.le .l562_3
    mov x8, #9218868437227405312
    fmov d0, x8
    ret
.l562_1:
    adrp x8, .l562_4
    movi d17, #0000000000000000
    adrp x9, __lasm_exp_table
    add x9, x9, :lo12:__lasm_exp_table
    ldr d1, [x8, :lo12:.l562_4]
    adrp x8, .l562_5
    ldr d4, [x8, :lo12:.l562_5]
    adrp x8, .l562_6
    fmul d2, d0, d1
    fmov d1, #0.50000000
    ldr d5, [x8, :lo12:.l562_6]
    adrp x8, .l562_7
    ldr d16, [x8, :lo12:.l562_7]
    adrp x8, .l562_8
    fadd d2, d2, d1
    frintm d3, d2
    fmul d4, d3, d4
    fmul d5, d3, d5
    fmul d3, d3, d16
    fadd d0, d0, d4
    fadd d3, d3, d17
    fadd d4, d5, d0
    fsub d6, d4, d0
    fsub d7, d6, d4
    fsub d5, d5, d6
    fadd d0, d0, d7
    fadd d0, d5, d0
    ldr d5, [x8, :lo12:.l562_8]
    adrp x8, .l562_9
    ldr d6, [x8, :lo12:.l562_9]
    adrp x8, .l562_10
    fadd d0, d3, d0
    fadd d3, d4, d0
    fmul d5, d3, d5
    fsub d4, d4, d3
    fadd d5, d5, d6
    ldr d6, [x8, :lo12:.l562_10]
    adrp x8, .l562_11
    fadd d0, d0, d4
    fmul d5, d3, d5
    fadd d5, d5, d6
    ldr d6, [x8, :lo12:.l562_11]
    adrp x8, .l562_12
    fmul d5, d3, d5
    fadd d5, d5, d6
    ldr d6, [x8, :lo12:.l562_12]
    fcvtms w8, d2
    fmul d5, d3, d5
    and w10, w8, #0x1f
    lsr w8, w8, #5
    add x9, x9, w10, uxtw #4
    adrp x10, .l562_13
    add w8, w8, #1023
    lsl x8, x8, #52
    fadd d5, d5, d6
    fmul d6, d3, d3
    fmul d5, d3, d5
    fadd d5, d5, d1
    fmul d4, d6, d5
    ldp d5, d6, [x9]
    fadd d0, d0, d4
    ldr d4, [x10, :lo12:.l562_13]
    fmul d7, d5, d4
    fadd d2, d3, d0
    fsub d17, d7, d5
    fmul d16, d2, d4
    fsub d3, d3, d2
    fsub d7, d7, d17
    fmul d17, d2, d5
    fsub d18, d16, d2
    fadd d0, d0, d3
    fsub d20, d5, d7
    fsub d16, d16, d18
    fmul d0, d0, d5
    fsub d18, d2, d16
    fmul d19, d16, d7
    fmul d16, d16, d20
    fmul d2, d2, d6
    fsub d19, d19, d17
    fmul d7, d18, d7
    fmul d18, d18, d20
    fadd d0, d0, d2
    fadd d7, d7, d19
    fadd d7, d16, d7
    fadd d3, d18, d7
    fadd d7, d5, d17
    fsub d5, d5, d7
    fadd d3, d6, d3
    fadd d2, d17, d5
    fadd d0, d0, d3
    fmov d5, #1.00000000
    fadd d0, d2, d0
    fmov d2, x8
    fmul d3, d7, d2
    fmul d0, d0, d2
    fadd d2, d3, d0
    fdiv d6, d5, d2
    fsub d3, d3, d2
    fadd d0, d0, d3
    fmul d7, d6, d4
    fmul d4, d2, d4
    fsub d16, d7, d6
    fsub d17, d4, d2
    fsub d7, d7, d16
    fsub d4, d4, d17
    fmul d16, d2, d6
    fsub d17, d2, d4
    fmul d18, d4, d7
    fsub d19, d6, d7
    fsub d18, d18, d16
    fmul d7, d7, d17
    fmul d4, d4, d19
    fadd d7, d7, d18
    fadd d4, d4, d7
    fmul d7, d17, d19
    fadd d3, d7, d4
    fsub d4, d5, d16
    fsub d3, d4, d3
    fmul d4, d6, d0
    fsub d3, d3, d4
    fdiv d3, d3, d2
    fadd d4, d6, d3
    fadd d5, d2, d4
    fsub d6, d6, d4
    fsub d7, d5, d2
    fadd d3, d3, d6
    fsub d16, d5, d7
    fsub d4, d4, d7
    fadd d0, d0, d3
    fsub d2, d2, d16
    fadd d2, d4, d2
    fadd d0, d0, d2
    fadd d0, d5, d0
    fmul d0, d0, d1
.l562_0:
    ret
.l562_3:
    b __lasm_half_exp
    .section .rodata
.l562_2:
    .xword 0x4086380000000000
    .balign 8
.l562_4:
    .xword 0x40471547652b82fe
.l562_5:
    .xword 0xbf962e42fee00000
.l562_6:
    .xword 0xbd9a39ef35600000
.l562_7:
    .xword 0xbb993c7673007e5f
.l562_8:
    .xword 0x3f2a01a01a01a01a
.l562_9:
    .xword 0x3f56c16c16c16c17
.l562_10:
    .xword 0x3f81111111111111
.l562_11:
    .xword 0x3fa5555555555555
.l562_12:
    .xword 0x3fc5555555555555
.l562_13:
    .xword 0x41a0000002000000
    .balign 4

tanh:
    fmov d3, d0
    fabs d0, d0
    mov x8, #9218868437227405312
    fmov d1, x8
    fcmp d0, d1
    b.pl .l563_0
    mov x8, #4481081629233643520
    fmov d1, x8
    fcmp d0, d1
    b.pl .l563_1
.l563_2:
    fmov d0, d3
    ret
.l563_0:
    fcmp d3, d3
    b.vc .l563_3
    b .l563_2
.l563_1:
    fmov d1, #22.00000000
    fcmp d0, d1
    b.le .l563_4
.l563_3:
    movi v0.2d, #0xffffffffffffffff
    fmov d1, #1.00000000
    fneg v0.2d, v0.2d
    bsl v0.16b, v1.16b, v3.16b
    ret
.l563_4:
    adrp x8, .l563_5
    ldr d1, [x8, :lo12:.l563_5]
    fcmp d0, d1
    b.pl .l563_6
    fmul d0, d3, d3
    adrp x8, .l563_7
    ldr d1, [x8, :lo12:.l563_7]
    adrp x8, .l563_8
    ldr d2, [x8, :lo12:.l563_8]
    adrp x8, .l563_9
    fmul d1, d0, d1
    fadd d1, d1, d2
    ldr d2, [x8, :lo12:.l563_9]
    adrp x8, .l563_10
    fmul d1, d0, d1
    fsub d1, d2, d1
    ldr d2, [x8, :lo12:.l563_10]
    fmul d1, d0, d1
    fmul d0, d0, d3
    fsub d1, d2, d1
    fmul d0, d0, d1
    fsub d3, d3, d0
    b .l563_2
.l563_6:
    sub sp, sp, #32
    fadd d0, d0, d0
    str x30, [sp, #16]
    str q3, [sp]
    bl __lasm_expm1
    fmov d2, #2.00000000
    adrp x8, .l563_11
    ldr x30, [sp, #16]
    ldr d6, [x8, :lo12:.l563_11]
    fadd d3, d0, d2
    fsub d4, d3, d0
    fsub d5, d3, d4
    fsub d2, d2, d4
    movi d4, #0000000000000000
    fsub d5, d0, d5
    fadd d4, d1, d4
    fadd d2, d2, d5
    fadd d2, d4, d2
    fadd d4, d3, d2
    fdiv d5, d0, d4
    fsub d3, d3, d4
    fadd d2, d2, d3
    fmul d7, d5, d6
    fmul d6, d4, d6
    fsub d16, d7, d5
    fsub d17, d6, d4
    fsub d7, d7, d16
    fsub d6, d6, d17
    fmul d16, d4, d5
    fsub d17, d4, d6
    fmul d18, d6, d7
    fsub d19, d5, d7
    fsub d0, d0, d16
    fsub d18, d18, d16
    fmul d7, d7, d17
    fmul d6, d6, d19
    fadd d7, d7, d18
    fadd d6, d6, d7
    fmul d7, d17, d19
    fadd d6, d7, d6
    fsub d0, d0, d6
    fadd d0, d1, d0
    fmul d1, d5, d2
    ldr q2, [sp]
    fsub d0, d0, d1
    movi v1.2d, #0xffffffffffffffff
    fdiv d0, d0, d4
    fneg v1.2d, v1.2d
    fadd d0, d5, d0
    bif v0.16b, v2.16b, v1.16b
    add sp, sp, #32
    ret
    .section .rodata
    .balign 8
.l563_5:
    .xword 0x3f847ae147ae147b
.l563_7:
    .xword 0xbf9664f4882c10fa
.l563_8:
    .xword 0x3faba1ba1ba1ba1c
.l563_9:
    .xword 0x3fc1111111111111
.l563_10:
    .xword 0x3fd5555555555555
.l563_11:
    .xword 0x41a0000002000000
    .balign 4

asinh:
    sub sp, sp, #32
    fmov d3, d0
    fabs d0, d0
    mov x8, #9218868437227405312
    fmov d1, x8
    mov x8, #4481081629233643520
    str x30, [sp, #16]
    fcmp d0, d1
    fmov d1, x8
    fccmp d0, d1, #8, mi
    b.pl .l564_0
.l564_1:
    fmov d0, d3
    b .l564_2
.l564_0:
    mov x8, #4733283208366391296
    fmov d1, x8
    fcmp d0, d1
    b.le .l564_3
    movi d1, #0000000000000000
    str q3, [sp]
    bl __lasm_log
    adrp x8, .l564_4
    ldr d2, [x8, :lo12:.l564_4]
    adrp x8, .l564_5
    fadd d3, d0, d2
    fsub d4, d3, d0
    fsub d5, d3, d4
    fsub d2, d2, d4
    ldr d4, [x8, :lo12:.l564_5]
    fadd d1, d1, d4
    fsub d0, d0, d5
    fadd d0, d2, d0
    fadd d0, d1, d0
    movi v1.2d, #0xffffffffffffffff
    fadd d0, d3, d0
    b .l564_6
.l564_3:
    adrp x8, .l564_7
    fmul d1, d3, d3
    ldr d2, [x8, :lo12:.l564_7]
    fcmp d0, d2
    b.pl .l564_8
    adrp x8, .l564_9
    ldr d0, [x8, :lo12:.l564_9]
    adrp x8, .l564_10
    ldr d2, [x8, :lo12:.l564_10]
    adrp x8, .l564_11
    fmul d0, d1, d0
    fadd d0, d0, d2
    ldr d2, [x8, :lo12:.l564_11]
    adrp x8, .l564_12
    fmul d0, d1, d0
    fsub d0, d2, d0
    ldr d2, [x8, :lo12:.l564_12]
    fmul d0, d1, d0
    fmul d1, d1, d3
    fsub d0, d2, d0
    fmul d0, d1, d0
    fsub d3, d3, d0
    b .l564_1
.l564_8:
    adrp x8, .l564_13
    str q3, [sp]
    ldr d2, [x8, :lo12:.l564_13]
    fmul d3, d0, d2
    fsub d4, d3, d0
    fsub d3, d3, d4
    fmov d4, #1.00000000
    fadd d7, d1, d4
    fsub d5, d0, d3
    fmul d6, d3, d3
    fsub d16, d7, d1
    fsub d6, d6, d1
    fmul d3, d3, d5
    fmul d5, d5, d5
    fsub d17, d16, d7
    fsub d4, d4, d16
    fadd d6, d6, d3
    fadd d1, d1, d17
    fadd d3, d3, d6
    fadd d1, d4, d1
    fadd d3, d5, d3
    fadd d1, d1, d3
    fadd d3, d7, d1
    fsub d4, d7, d3
    fcmp d3, #0.0
    fadd d1, d1, d4
    b.eq .l564_14
    fsqrt d4, d3
    fmul d2, d4, d2
    fsub d5, d2, d4
    fsub d2, d2, d5
    fmul d5, d4, d4
    fsub d6, d4, d2
    fmul d7, d2, d2
    fsub d3, d3, d5
    fsub d7, d7, d5
    fmul d2, d2, d6
    fmul d6, d6, d6
    fadd d7, d7, d2
    fadd d2, d2, d7
    fadd d2, d6, d2
    fsub d2, d3, d2
    fadd d1, d1, d2
    fadd d2, d4, d4
    fdiv d1, d1, d2
    fadd d3, d4, d1
    fsub d2, d4, d3
    fadd d1, d1, d2
.l564_14:
    fadd d2, d0, d3
    fsub d4, d2, d3
    fsub d5, d2, d4
    fsub d0, d0, d4
    fsub d3, d3, d5
    fadd d0, d0, d3
    fadd d1, d1, d0
    fadd d0, d2, d1
    fsub d2, d2, d0
    fadd d1, d1, d2
    bl __lasm_log
    movi v1.2d, #0xffffffffffffffff
.l564_6:
    fneg v1.2d, v1.2d
    ldr q2, [sp]
    bif v0.16b, v2.16b, v1.16b
.l564_2:
    ldr x30, [sp, #16]
    add sp, sp, #32
    ret
    .section .rodata
.l564_4:
    .xword 0x3fe62e42fefa39ef
.l564_5:
    .xword 0x3c7abc9e3b39803f
    .balign 8
.l564_7:
    .xword 0x3f847ae147ae147b
.l564_9:
    .xword 0xbf9f1c71c71c71c7
.l564_10:
    .xword 0x3fa6db6db6db6db7
.l564_11:
    .xword 0x3fb3333333333333
.l564_12:
    .xword 0x3fc5555555555555
.l564_13:
    .xword 0x41a0000002000000
    .balign 4

acosh:
    fmov d1, #1.00000000
    fcmp d0, d1
    b.ge .l565_0
    mov x8, #9221120237041090560
    fcmp d0, d0
    fmov d1, x8
    fcsel d1, d0, d1, vs
    b .l565_1
.l565_0:
    mov x8, #9218868437227405312
    fmov d1, x8
    fcmp d0, d1
    b.eq .l565_1
    str x30, [sp, #-16]!
    mov x8, #4733283208366391296
    fmov d1, x8
    fcmp d0, d1
    b.le .l565_2
    movi d1, #0000000000000000
    bl __lasm_log
    adrp x8, .l565_3
    ldr d2, [x8, :lo12:.l565_3]
    adrp x8, .l565_4
    fadd d3, d0, d2
    fsub d4, d3, d0
    fsub d5, d3, d4
    fsub d2, d2, d4
    ldr d4, [x8, :lo12:.l565_4]
    fadd d1, d1, d4
    fsub d0, d0, d5
    fadd d0, d2, d0
    fadd d0, d1, d0
    fadd d1, d3, d0
    b .l565_5
.l565_2:
    fmov d1, #-1.00000000
    adrp x8, .l565_6
    ldr d2, [x8, :lo12:.l565_6]
    fadd d0, d0, d1
    fmul d3, d0, d2
    fadd d5, d0, d0
    fsub d4, d3, d0
    fsub d3, d3, d4
    fmul d4, d0, d0
    fsub d6, d0, d3
    fmul d7, d3, d3
    fadd d16, d4, d5
    fsub d7, d7, d4
    fmul d3, d3, d6
    fsub d17, d16, d4
    fmul d6, d6, d6
    fadd d7, d7, d3
    fsub d18, d17, d16
    fsub d5, d5, d17
    fadd d3, d3, d7
    fadd d4, d4, d18
    fadd d3, d6, d3
    fadd d4, d5, d4
    fadd d3, d4, d3
    fadd d4, d16, d3
    fsub d5, d16, d4
    fcmp d4, #0.0
    fadd d3, d3, d5
    b.eq .l565_7
    fsqrt d5, d4
    fmul d2, d5, d2
    fsub d6, d2, d5
    fsub d2, d2, d6
    fmul d6, d5, d5
    fsub d7, d5, d2
    fmul d16, d2, d2
    fsub d4, d4, d6
    fsub d16, d16, d6
    fmul d2, d2, d7
    fmul d7, d7, d7
    fadd d16, d16, d2
    fadd d2, d2, d16
    fadd d2, d7, d2
    fsub d2, d4, d2
    fadd d2, d3, d2
    fadd d3, d5, d5
    fdiv d2, d2, d3
    fadd d4, d5, d2
    fsub d3, d5, d4
    fadd d3, d2, d3
.l565_7:
    fadd d2, d0, d4
    fsub d5, d2, d4
    fsub d6, d2, d5
    fsub d0, d0, d5
    fmov d5, #1.00000000
    fsub d4, d4, d6
    fadd d0, d0, d4
    fadd d3, d3, d0
    fadd d4, d2, d3
    fadd d0, d4, d5
    fsub d2, d2, d4
    fadd d1, d0, d1
    fadd d2, d3, d2
    fsub d6, d1, d0
    fsub d1, d4, d1
    fadd d5, d6, d5
    fadd d1, d1, d5
    fadd d1, d2, d1
    bl __lasm_log
    fmov d1, d0
.l565_5:
    ldr x30, [sp], #16
.l565_1:
    fmov d0, d1
    ret
    .section .rodata
.l565_3:
    .xword 0x3fe62e42fefa39ef
.l565_4:
    .xword 0x3c7abc9e3b39803f
    .balign 8
.l565_6:
    .xword 0x41a0000002000000
    .balign 4

atanh:
    fabs d22, d0
    fmov d1, #1.00000000
    fcmp d22, d1
    b.pl .l566_0
    mov x8, #4481081629233643520
    fmov d1, x8
    fcmp d22, d1
    b.mi .l566_1
    adrp x8, .l566_2
    ldr d1, [x8, :lo12:.l566_2]
    fcmp d22, d1
    b.pl .l566_3
    fmul d3, d0, d0
    adrp x8, .l566_4
    ldr d1, [x8, :lo12:.l566_4]
    adrp x8, .l566_5
    ldr d2, [x8, :lo12:.l566_5]
    adrp x8, .l566_6
    fmul d1, d3, d1
    fadd d1, d1, d2
    ldr d2, [x8, :lo12:.l566_6]
    adrp x8, .l566_7
    fmul d1, d3, d1
    fadd d1, d1, d2
    ldr d2, [x8, :lo12:.l566_7]
    fmul d1, d3, d1
    fmul d3, d3, d0
    fadd d1, d1, d2
    fmul d1, d3, d1
    fadd d0, d1, d0
.l566_1:
    ret
.l566_0:
    b.ne .l566_8
    movi v1.2d, #0xffffffffffffffff
    mov x8, #9218868437227405312
    fneg v2.2d, v1.2d
    fmov d1, x8
    bit v0.16b, v1.16b, v2.16b
    ret
.l566_8:
    mov x8, #9221120237041090560
    fcmp d0, d0
    fmov d1, x8
    fcsel d0, d0, d1, vs
    ret
.l566_3:
    sub sp, sp, #32
    fmov d1, #1.00000000
    adrp x8, .l566_9
    fmov d18, #-1.00000000
    ldr d5, [x8, :lo12:.l566_9]
    str q0, [sp]
    str x30, [sp, #16]
    fadd d2, d22, d1
    fsub d3, d1, d22
    fdiv d4, d2, d3
    fadd d20, d2, d18
    fadd d18, d3, d18
    fsub d21, d18, d3
    fsub d0, d22, d20
    fmul d6, d4, d5
    fmul d5, d3, d5
    fsub d7, d6, d4
    fsub d16, d5, d3
    fsub d6, d6, d7
    fsub d5, d5, d16
    fmul d7, d3, d4
    fsub d16, d3, d5
    fmul d17, d5, d6
    fsub d19, d4, d6
    fsub d17, d17, d7
    fmul d6, d6, d16
    fmul d5, d5, d19
    fadd d6, d6, d17
    fsub d17, d20, d2
    fsub d2, d2, d7
    fadd d5, d5, d6
    fmul d6, d16, d19
    fneg d16, d22
    fadd d17, d17, d1
    fadd d1, d21, d1
    fsub d16, d16, d18
    fadd d5, d6, d5
    fadd d0, d0, d17
    fadd d1, d16, d1
    fsub d2, d2, d5
    fadd d0, d0, d2
    fmul d1, d4, d1
    fsub d0, d0, d1
    fdiv d1, d0, d3
    fadd d0, d4, d1
    fsub d2, d4, d0
    fadd d1, d1, d2
    bl __lasm_log
    movi v1.2d, #0xffffffffffffffff
    fmov d2, #0.50000000
    ldr x30, [sp, #16]
    fmul d0, d0, d2
    ldr q2, [sp]
    fneg v1.2d, v1.2d
    bif v0.16b, v2.16b, v1.16b
    add sp, sp, #32
    ret
    .section .rodata
    .balign 8
.l566_2:
    .xword 0x3f847ae147ae147b
.l566_4:
    .xword 0x3fbc71c71c71c71c
.l566_5:
    .xword 0x3fc2492492492492
.l566_6:
    .xword 0x3fc999999999999a
.l566_7:
    .xword 0x3fd5555555555555
.l566_9:
    .xword 0x41a0000002000000
    .balign 4

__lasm_quarters:
    fabs d1, d0
    adrp x8, .l567_0
    ldr d2, [x8, :lo12:.l567_0]
    fcmp d1, d2
    b.ls .l567_1
    mov x8, #4697254411347427328
    fmov d2, x8
    fcmp d1, d2
    b.pl .l567_2
    adrp x8, .l567_3
    fmov d2, #0.50000000
    ldr d1, [x8, :lo12:.l567_3]
    adrp x8, .l567_4
    ldr d3, [x8, :lo12:.l567_4]
    adrp x8, .l567_5
    fmul d1, d0, d1
    ldr d4, [x8, :lo12:.l567_5]
    adrp x8, .l567_6
    ldr d5, [x8, :lo12:.l567_6]
    adrp x8, .l567_7
    fadd d1, d1, d2
    frintm d2, d1
    fmul d3, d2, d3
    fmul d4, d2, d4
    fadd d0, d0, d3
    fmul d3, d2, d5
    ldr d5, [x8, :lo12:.l567_7]
    fsub d6, d4, d2
    adrp x8, .l567_8
    fmul d16, d2, d5
    ldr d17, [x8, :lo12:.l567_8]
    adrp x8, .l567_9
    ldr d21, [x8, :lo12:.l567_9]
    fcvtms w8, d1
    fadd d7, d3, d0
    fsub d4, d4, d6
    and w8, w8, #0x3
    fsub d6, d7, d16
    fsub d18, d7, d0
    fmul d19, d4, d17
    fsub d20, d6, d7
    fsub d22, d7, d18
    fsub d3, d3, d18
    fsub d16, d19, d16
    fmul d19, d4, d21
    fsub d4, d2, d4
    fnmul d2, d2, d5
    fsub d5, d6, d20
    fsub d0, d0, d22
    fsub d16, d16, d19
    fsub d2, d2, d20
    fsub d5, d7, d5
    fmul d7, d4, d17
    fadd d0, d3, d0
    fmul d4, d4, d21
    fadd d3, d7, d16
    fadd d2, d2, d5
    fsub d3, d3, d4
    fadd d0, d0, d2
    fsub d0, d0, d3
    fadd d2, d6, d0
    fsub d3, d6, d2
    fadd d0, d0, d3
    stp d2, d0, [x0]
    b .l567_10
.l567_1:
    mov w8, wzr
    str d0, [x0]
    str xzr, [x0, #8]
    b .l567_10
.l567_2:
    sub sp, sp, #96
    fmov x11, d1
    adrp x13, __lasm_two_over_pi
    add x13, x13, :lo12:__lasm_two_over_pi
    mov x12, xzr
    add x14, sp, #68
    lsr x8, x11, #52
    ubfx x10, x11, #32, #20
    subs w9, w8, #1077
    lsr w9, w9, #5
    csel w9, w9, wzr, hi
    add x13, x13, w9, uxtw #2
.l567_11:
    add x15, x9, x12
    cmp x15, #37
    b.hi .l567_12
    ldr w15, [x13, x12, lsl #2]
    b .l567_13
.l567_12:
    mov w15, wzr
.l567_13:
    str w15, [x14, x12, lsl #2]
    add x12, x12, #1
    cmp x12, #7
    b.ne .l567_11
    mov x12, xzr
    mov x13, xzr
    and x11, x11, #0xffffffff
    add x14, sp, #68
    add x15, sp, #32
.l567_14:
    add x16, x14, x12
    add x17, x15, x12
    sub x12, x12, #4
    ldr w16, [x16, #24]
    cmn x12, #28
    umaddl x16, w11, w16, x13
    lsr x13, x16, #32
    str w16, [x17, #32]
    b.ne .l567_14
    mov x12, xzr
    mov x11, xzr
    orr x10, x10, #0x100000
    str w13, [sp, #36]
    add x13, sp, #68
    add x14, sp, #32
.l567_15:
    add x15, x13, x12
    add x16, x14, x12
    sub x12, x12, #4
    ldr w15, [x15, #24]
    ldr w17, [x16, #28]
    cmn x12, #28
    add x11, x11, x17
    umaddl x15, w10, w15, x11
    lsr x11, x15, #32
    str w15, [x16, #28]
    b.ne .l567_15
    sub w8, w8, w9, lsl #5
    add x13, sp, #32
    str w11, [sp, #32]
    mov x10, xzr
    sub w9, w8, #1043
    sub w8, w8, #1012
    cmp w9, #0
    csel w8, w8, w9, lt
    asr w12, w8, #5
    and w11, w8, #0xffffffe0
    sbfx x8, x8, #5, #27
    sub w9, w9, w11
    add x12, x13, w12, sxtw #2
    add x11, x12, #4
    add x12, sp, #12
.l567_16:
    cmp x8, #8
    b.gt .l567_17
    add x13, x11, x10
    cmp x8, #8
    ldur w13, [x13, #-4]
    lsl x13, x13, #32
    b.eq .l567_18
    ldr w14, [x11, x10]
    b .l567_19
.l567_17:
    mov x13, xzr
.l567_18:
    mov x14, xzr
.l567_19:
    orr x13, x13, x14
    add x8, x8, #1
    lsl x13, x13, x9
    lsr x13, x13, #32
    str w13, [x12, x10]
    add x10, x10, #4
    cmp x10, #20
    b.ne .l567_16
    ldp w8, w9, [sp, #12]
    tbnz w9, #31, .l567_20
    mov w10, w9
    b .l567_21
.l567_20:
    add x11, sp, #12
    mov x10, xzr
    add x11, x11, #4
.l567_22:
    ldr w12, [x11, x10]
    mvn w12, w12
    str w12, [x11, x10]
    add x10, x10, #4
    cmp x10, #16
    b.ne .l567_22
    ldr w10, [sp, #16]
    add w8, w8, #1
.l567_21:
    ldp s1, s2, [sp, #20]
    ucvtf d4, w10, #32
    ldr s3, [sp, #28]
    mov x10, #4318952042648305664
    mov x11, #4174836854572449792
    fmov d5, x10
    mov x10, #4030721666496593920
    fmov d6, x11
    ucvtf d1, d1
    ucvtf d2, d2
    ucvtf d3, d3
    fmov d7, x10
    adrp x10, .l567_5
    adrp x11, .l567_23
    cmp w9, #0
    cset w9, ge
    fcmp d0, #0.0
    fmul d1, d1, d5
    fmul d2, d2, d6
    fmul d3, d3, d7
    cneg w8, w8, mi
    and w8, w8, #0x3
    fadd d5, d4, d1
    fadd d6, d2, d3
    fsub d7, d5, d4
    fsub d16, d6, d2
    fadd d17, d5, d6
    fsub d18, d5, d7
    fsub d1, d1, d7
    fsub d19, d6, d16
    fsub d20, d17, d5
    fsub d3, d3, d16
    fsub d4, d4, d18
    fsub d2, d2, d19
    fsub d7, d17, d20
    fadd d1, d1, d4
    fsub d4, d6, d20
    fadd d2, d3, d2
    fsub d3, d5, d7
    ldr d5, [x11, :lo12:.l567_23]
    fadd d3, d4, d3
    fadd d1, d1, d2
    fadd d1, d3, d1
    ldr d3, [x10, :lo12:.l567_5]
    adrp x10, .l567_24
    fadd d2, d17, d1
    fmul d3, d2, d3
    fsub d17, d17, d2
    fsub d4, d3, d2
    fadd d1, d1, d17
    fsub d3, d3, d4
    ldr d4, [x10, :lo12:.l567_24]
    adrp x10, .l567_25
    ldr d16, [x10, :lo12:.l567_25]
    adrp x10, .l567_26
    fmul d6, d2, d4
    fmul d1, d1, d4
    fmul d7, d3, d5
    fsub d18, d2, d3
    fmul d3, d3, d16
    fsub d7, d7, d6
    fmul d5, d18, d5
    fmul d16, d18, d16
    fsub d3, d7, d3
    ldr d7, [x10, :lo12:.l567_26]
    cset w10, mi
    eor w9, w10, w9
    fmul d2, d2, d7
    cmp w9, #0
    fadd d3, d5, d3
    fadd d1, d2, d1
    fsub d3, d3, d16
    fadd d1, d1, d3
    fadd d2, d6, d1
    fsub d3, d6, d2
    fneg d0, d2
    fadd d1, d1, d3
    fcsel d0, d2, d0, ne
    fneg d3, d1
    fcsel d1, d1, d3, ne
    stp d0, d1, [x0]
    add sp, sp, #96
.l567_10:
    mov w0, w8
    ret
    .section .rodata
    .balign 8
.l567_0:
    .xword 0x3fe921fb54442d18
.l567_3:
    .xword 0x3fe45f306dc9c883
.l567_4:
    .xword 0xbff921fb54400000
.l567_5:
    .xword 0x41a0000002000000
.l567_6:
    .xword 0xbdd0b4611a600000
.l567_7:
    .xword 0x3ba3198a2e037073
.l567_8:
    .xword 0x3ba3198a30000000
.l567_9:
    .xword 0x39efc8f8d0000000
.l567_23:
    .xword 0x3ff921fb58000000
.l567_24:
    .xword 0x3ff921fb54442d18
.l567_25:
    .xword 0x3e4dde9740000000
.l567_26:
    .xword 0x3c91a62633145c07
    .balign 4

__lasm_sin:
    fmul d2, d0, d0
    adrp x8, .l568_0
    fmov d5, #1.00000000
    ldr d3, [x8, :lo12:.l568_0]
    adrp x8, .l568_1
    ldr d4, [x8, :lo12:.l568_1]
    adrp x8, .l568_2
    fmul d3, d2, d3
    fadd d3, d3, d4
    ldr d4, [x8, :lo12:.l568_2]
    adrp x8, .l568_3
    fmul d3, d2, d3
    fadd d3, d3, d4
    ldr d4, [x8, :lo12:.l568_3]
    adrp x8, .l568_4
    fmul d3, d2, d3
    fadd d3, d3, d4
    ldr d4, [x8, :lo12:.l568_4]
    adrp x8, .l568_5
    fmul d3, d2, d3
    fadd d3, d3, d4
    ldr d4, [x8, :lo12:.l568_5]
    adrp x8, .l568_6
    fmul d3, d2, d3
    fadd d3, d3, d4
    ldr d4, [x8, :lo12:.l568_6]
    adrp x8, .l568_7
    ldr d6, [x8, :lo12:.l568_7]
    fmul d3, d2, d3
    fadd d3, d3, d4
    fmov d4, #-0.50000000
    fmul d4, d2, d4
    fmul d3, d2, d3
    fmul d2, d0, d2
    fadd d4, d4, d5
    fadd d3, d3, d6
    fmul d1, d1, d4
    fmul d2, d2, d3
    fadd d1, d1, d2
    fadd d0, d0, d1
    ret
    .section .rodata
    .balign 8
.l568_0:
    .xword 0x3ce952c77030ad4a
.l568_1:
    .xword 0xbd6ae7f3e733b81f
.l568_2:
    .xword 0x3de6124613a86d09
.l568_3:
    .xword 0xbe5ae64567f544e4
.l568_4:
    .xword 0x3ec71de3a556c734
.l568_5:
    .xword 0xbf2a01a01a01a01a
.l568_6:
    .xword 0x3f81111111111111
.l568_7:
    .xword 0xbfc5555555555555
    .balign 4

__lasm_cos:
    fmul d2, d0, d0
    adrp x8, .l569_0
    fmul d0, d0, d1
    ldr d3, [x8, :lo12:.l569_0]
    adrp x8, .l569_1
    ldr d4, [x8, :lo12:.l569_1]
    adrp x8, .l569_2
    fmul d3, d2, d3
    fadd d3, d3, d4
    ldr d4, [x8, :lo12:.l569_2]
    adrp x8, .l569_3
    fmul d3, d2, d3
    fadd d3, d3, d4
    ldr d4, [x8, :lo12:.l569_3]
    adrp x8, .l569_4
    fmul d3, d2, d3
    fadd d3, d3, d4
    ldr d4, [x8, :lo12:.l569_4]
    adrp x8, .l569_5
    ldr d5, [x8, :lo12:.l569_5]
    adrp x8, .l569_6
    ldr d7, [x8, :lo12:.l569_6]
    fmul d3, d2, d3
    fadd d3, d3, d4
    fmov d4, #-0.50000000
    fmul d4, d2, d4
    fmul d3, d2, d3
    fadd d3, d3, d5
    fmov d5, #1.00000000
    fadd d6, d4, d5
    fmul d3, d2, d3
    fmul d2, d2, d2
    fsub d5, d5, d6
    fadd d3, d3, d7
    fmul d2, d2, d3
    fadd d3, d4, d5
    fadd d2, d3, d2
    fsub d0, d2, d0
    fadd d0, d6, d0
    ret
    .section .rodata
    .balign 8
.l569_0:
    .xword 0x3d2ae7f3e733b81f
.l569_1:
    .xword 0xbda93974a8c07c9d
.l569_2:
    .xword 0x3e21eed8eff8d898
.l569_3:
    .xword 0xbe927e4fb7789f5c
.l569_4:
    .xword 0x3efa01a01a01a01a
.l569_5:
    .xword 0xbf56c16c16c16c17
.l569_6:
    .xword 0x3fa5555555555555
    .balign 4

sin:
    fabs d1, d0
    mov x8, #9218868437227405312
    fmov d2, x8
    fcmp d1, d2
    b.pl .l570_0
    mov x8, #4485585228861014016
    fmov d2, x8
    fcmp d1, d2
    b.mi .l570_1
    sub sp, sp, #32
    mov x0, sp
    stp x30, x19, [sp, #16]
    bl __lasm_quarters
    ldp d0, d1, [sp]
    mov w19, w0
    tbnz w0, #0, .l570_2
    bl __lasm_sin
    b .l570_3
.l570_0:
    mov x8, #9221120237041090560
    fcmp d0, d0
    fmov d1, x8
    fcsel d0, d0, d1, vs
    ret
.l570_2:
    bl __lasm_cos
.l570_3:
    fneg d1, d0
    cmp w19, #2
    ldp x30, x19, [sp, #16]
    fcsel d0, d0, d1, lo
    add sp, sp, #32
.l570_1:
    ret

cos:
    fabs d1, d0
    mov x8, #9218868437227405312
    fmov d2, x8
    fcmp d1, d2
    b.pl .l571_0
    sub sp, sp, #32
    mov x0, sp
    stp x30, x19, [sp, #16]
    bl __lasm_quarters
    ldp d0, d1, [sp]
    add w19, w0, #1
    tbnz w0, #0, .l571_1
    bl __lasm_cos
    b .l571_2
.l571_0:
    mov x8, #9221120237041090560
    fcmp d0, d0
    fmov d1, x8
    fcsel d0, d0, d1, vs
    ret
.l571_1:
    bl __lasm_sin
.l571_2:
    fneg d1, d0
    tst w19, #0x2
    ldp x30, x19, [sp, #16]
    fcsel d0, d0, d1, eq
    add sp, sp, #32
    ret

sincos:
    sub sp, sp, #80
    stp d9, d8, [sp, #32]
    fabs d9, d0
    mov x8, #9218868437227405312
    fmov d8, d0
    fmov d0, x8
    stp x20, x19, [sp, #64]
    mov x19, x1
    mov x20, x0
    str d10, [sp, #16]
    stp x30, x21, [sp, #48]
    fcmp d9, d0
    b.pl .l572_0
    fmov d0, d8
    mov x0, sp
    bl __lasm_quarters
    mov x8, #4485585228861014016
    mov w21, w0
    fmov d0, x8
    fcmp d9, d0
    ldr d9, [sp]
    b.pl .l572_1
    ldr d10, [sp, #8]
    b .l572_2
.l572_0:
    mov x8, #9221120237041090560
    fcmp d8, d8
    fmov d0, x8
    fcsel d0, d8, d0, vs
    str d0, [x19]
    str d0, [x20]
    b .l572_3
.l572_1:
    ldr d10, [sp, #8]
    fmov d0, d9
    fmov d1, d10
    bl __lasm_sin
    fmov d8, d0
.l572_2:
    fmov d0, d9
    fmov d1, d10
    bl __lasm_cos
    tst w21, #0x1
    add w8, w21, #1
    fcsel d1, d8, d0, eq
    fcsel d0, d0, d8, eq
    cmp w21, #2
    fneg d2, d1
    fneg d3, d0
    fcsel d1, d1, d2, lo
    tst w8, #0x2
    fcsel d0, d0, d3, eq
    str d1, [x20]
    str d0, [x19]
.l572_3:
    ldp x20, x19, [sp, #64]
    ldr d10, [sp, #16]
    ldp x30, x21, [sp, #48]
    ldp d9, d8, [sp, #32]
    add sp, sp, #80
    ret

tan:
    fabs d1, d0
    mov x8, #9218868437227405312
    fmov d2, x8
    fcmp d1, d2
    b.pl .l573_0
    mov x8, #4485585228861014016
    fmov d2, x8
    fcmp d1, d2
    b.mi .l573_1
    sub sp, sp, #32
    mov x0, sp
    str x30, [sp, #16]
    bl __lasm_quarters
    adrp x8, .l573_2
    ldp d1, d2, [sp]
    ldr d0, [x8, :lo12:.l573_2]
    adrp x8, .l573_3
    ldr x30, [sp, #16]
    fmul d3, d1, d0
    fmul d4, d1, d1
    fsub d5, d3, d1
    fmul d6, d4, d0
    fsub d3, d3, d5
    fsub d5, d6, d4
    fsub d7, d1, d3
    fmul d16, d3, d3
    fsub d5, d6, d5
    fmul d6, d1, d4
    fsub d16, d16, d4
    fmul d17, d3, d7
    fmul d18, d3, d5
    fsub d19, d4, d5
    fmul d20, d7, d7
    fmul d21, d5, d7
    movi d5, #0000000000000000
    fadd d16, d16, d17
    fsub d18, d18, d6
    fmul d7, d7, d19
    fadd d16, d17, d16
    fmul d17, d3, d19
    fadd d18, d21, d18
    fadd d3, d20, d16
    fmul d16, d4, d5
    fadd d17, d17, d18
    fmul d18, d1, d3
    fadd d7, d7, d17
    fadd d16, d16, d18
    fadd d17, d7, d16
    fmov d16, #-6.00000000
    fadd d18, d6, d17
    fdiv d7, d18, d16
    fmul d19, d7, d0
    fmul d21, d7, d16
    fsub d20, d19, d7
    fsub d19, d19, d20
    ldr d20, [x8, :lo12:.l573_3]
    adrp x8, .l573_4
    ldr d23, [x8, :lo12:.l573_4]
    adrp x8, .l573_5
    fmul d20, d4, d20
    fmul d22, d19, d16
    fsub d24, d7, d19
    fmul d19, d19, d5
    fadd d20, d20, d23
    fsub d22, d22, d21
    fmul d23, d24, d16
    fmul d24, d24, d5
    fmul d20, d4, d20
    fadd d19, d19, d22
    ldr d22, [x8, :lo12:.l573_5]
    adrp x8, .l573_6
    fadd d20, d20, d22
    fsub d22, d6, d18
    fsub d18, d18, d21
    ldr d21, [x8, :lo12:.l573_6]
    adrp x8, .l573_7
    fadd d19, d19, d23
    fmul d20, d4, d20
    fadd d17, d17, d22
    fadd d19, d24, d19
    fsub d18, d18, d19
    fadd d19, d20, d21
    fmul d20, d7, d5
    fadd d17, d17, d18
    fmul d18, d4, d19
    ldr d19, [x8, :lo12:.l573_7]
    adrp x8, .l573_8
    fsub d17, d17, d20
    fadd d18, d18, d19
    fdiv d16, d17, d16
    ldr d17, [x8, :lo12:.l573_8]
    fmul d18, d4, d18
    adrp x8, .l573_9
    fmul d17, d4, d17
    ldr d19, [x8, :lo12:.l573_9]
    adrp x8, .l573_10
    ldr d20, [x8, :lo12:.l573_10]
    adrp x8, .l573_11
    fadd d18, d18, d19
    ldr d19, [x8, :lo12:.l573_11]
    adrp x8, .l573_12
    fadd d17, d17, d20
    ldr d20, [x8, :lo12:.l573_12]
    adrp x8, .l573_13
    fmul d18, d4, d18
    fmul d17, d4, d17
    fadd d18, d18, d19
    fadd d17, d17, d20
    fmul d6, d6, d18
    ldr d18, [x8, :lo12:.l573_13]
    adrp x8, .l573_14
    ldr d20, [x8, :lo12:.l573_14]
    adrp x8, .l573_15
    fmul d17, d4, d17
    ldr d22, [x8, :lo12:.l573_15]
    adrp x8, .l573_16
    fmul d6, d4, d6
    fadd d19, d7, d16
    fadd d17, d17, d18
    fadd d18, d6, d19
    fmul d17, d4, d17
    fsub d7, d7, d19
    fsub d21, d18, d19
    fadd d17, d17, d20
    fadd d7, d16, d7
    fsub d20, d18, d21
    fmul d17, d4, d17
    fsub d6, d6, d21
    fadd d5, d7, d5
    fsub d16, d19, d20
    fadd d17, d17, d22
    fmov d19, #-0.50000000
    fmov d20, #1.00000000
    fmul d3, d3, d19
    fadd d6, d6, d16
    fmul d7, d4, d17
    ldr d16, [x8, :lo12:.l573_16]
    fmul d17, d4, d19
    fmul d4, d4, d4
    fadd d5, d5, d6
    fadd d6, d7, d16
    fmov d16, #-1.00000000
    fadd d7, d17, d20
    fadd d21, d18, d5
    fmul d4, d4, d6
    fadd d6, d7, d16
    fadd d16, d1, d21
    fadd d22, d7, d4
    fsub d18, d18, d21
    fsub d23, d6, d7
    fsub d6, d17, d6
    fsub d24, d16, d1
    fsub d25, d22, d7
    fadd d5, d5, d18
    fadd d17, d23, d20
    fmul d20, d1, d2
    fmul d2, d2, d7
    fsub d19, d16, d24
    fsub d23, d25, d22
    fsub d4, d4, d25
    fadd d6, d6, d17
    fsub d3, d3, d20
    fsub d17, d21, d24
    fadd d2, d2, d5
    fsub d1, d1, d19
    fadd d7, d7, d23
    fadd d3, d6, d3
    fadd d1, d17, d1
    fadd d4, d4, d7
    fadd d5, d2, d1
    fadd d4, d3, d4
    fadd d1, d16, d5
    fadd d2, d22, d4
    fsub d3, d16, d1
    fsub d6, d22, d2
    fadd d3, d5, d3
    fadd d4, d4, d6
    add sp, sp, #32
    tbnz w0, #0, .l573_17
    fdiv d5, d1, d2
    fmul d6, d5, d0
    fmul d0, d2, d0
    fsub d7, d6, d5
    fsub d16, d0, d2
    fsub d6, d6, d7
    fsub d0, d0, d16
    fmul d7, d2, d5
    fsub d16, d2, d0
    fmul d17, d0, d6
    fsub d18, d5, d6
    fsub d1, d1, d7
    fsub d17, d17, d7
    fmul d6, d16, d6
    fmul d0, d0, d18
    fadd d6, d6, d17
    fadd d0, d0, d6
    fmul d6, d16, d18
    fadd d0, d6, d0
    fsub d0, d1, d0
    fmul d1, d4, d5
    fadd d0, d3, d0
    fsub d0, d0, d1
    fdiv d0, d0, d2
    fadd d0, d5, d0
.l573_1:
    ret
.l573_0:
    mov x8, #9221120237041090560
    fcmp d0, d0
    fmov d1, x8
    fcsel d0, d0, d1, vs
    ret
.l573_17:
    fdiv d5, d2, d1
    fmul d6, d5, d0
    fmul d0, d1, d0
    fsub d7, d6, d5
    fsub d16, d0, d1
    fsub d6, d6, d7
    fsub d0, d0, d16
    fmul d7, d1, d5
    fsub d16, d1, d0
    fmul d17, d0, d6
    fsub d18, d5, d6
    fsub d2, d2, d7
    fsub d17, d17, d7
    fmul d6, d6, d16
    fmul d0, d0, d18
    fadd d6, d6, d17
    fadd d0, d0, d6
    fmul d6, d16, d18
    fadd d0, d6, d0
    fsub d0, d2, d0
    fmul d2, d5, d3
    fadd d0, d4, d0
    fsub d0, d0, d2
    fdiv d0, d0, d1
    fadd d0, d5, d0
    fneg d0, d0
    ret
    .section .rodata
    .balign 8
.l573_2:
    .xword 0x41a0000002000000
.l573_3:
    .xword 0x3ce952c77030ad4a
.l573_4:
    .xword 0xbd6ae7f3e733b81f
.l573_5:
    .xword 0x3de6124613a86d09
.l573_6:
    .xword 0xbe5ae64567f544e4
.l573_7:
    .xword 0x3ec71de3a556c734
.l573_8:
    .xword 0x3d2ae7f3e733b81f
.l573_9:
    .xword 0xbf2a01a01a01a01a
.l573_10:
    .xword 0xbda93974a8c07c9d
.l573_11:
    .xword 0x3f81111111111111
.l573_12:
    .xword 0x3e21eed8eff8d898
.l573_13:
    .xword 0xbe927e4fb7789f5c
.l573_14:
    .xword 0x3efa01a01a01a01a
.l573_15:
    .xword 0xbf56c16c16c16c17
.l573_16:
    .xword 0x3fa5555555555555
    .balign 4

__lasm_atan:
    fmov d2, #1.00000000
    adrp x9, .l574_0
    fcmp d0, d2
    b.le .l574_1
    fdiv d3, d2, d0
    ldr d4, [x9, :lo12:.l574_0]
    fmul d5, d3, d4
    fmul d4, d0, d4
    fmul d1, d1, d3
    fsub d6, d5, d3
    fsub d7, d4, d0
    fsub d5, d5, d6
    fsub d4, d4, d7
    fmul d6, d0, d3
    fsub d7, d0, d4
    fmul d16, d4, d5
    fsub d17, d3, d5
    fsub d2, d2, d6
    fsub d16, d16, d6
    fmul d5, d5, d7
    fmul d4, d4, d17
    fadd d5, d5, d16
    fadd d4, d4, d5
    fmul d5, d7, d17
    fadd d4, d5, d4
    fsub d2, d2, d4
    fsub d1, d2, d1
    fdiv d1, d1, d0
    fadd d2, d3, d1
    fsub d3, d3, d2
    fadd d1, d1, d3
    b .l574_2
.l574_1:
    fmov d2, d0
.l574_2:
    fmov d3, #16.00000000
    fmov d4, #0.50000000
    fmul d3, d2, d3
    fadd d3, d3, d4
    fcvtzs w8, d3
    cbz w8, .l574_3
    scvtf d3, w8, #4
    fmov d5, #1.00000000
    mov x10, #4589168020290535424
    fmov d16, #-1.00000000
    scvtf d17, w8
    fmov d19, x10
    fmul d4, d2, d3
    fsub d6, d2, d3
    fmul d3, d1, d3
    fnmul d17, d17, d19
    fadd d7, d4, d5
    fsub d18, d6, d2
    fadd d16, d7, d16
    fsub d19, d6, d18
    fsub d17, d17, d18
    movi d18, #0000000000000000
    fsub d20, d16, d7
    fsub d2, d2, d19
    fsub d4, d4, d16
    fadd d1, d1, d18
    fadd d3, d3, d18
    ldr d16, [x9, :lo12:.l574_0]
    fadd d5, d20, d5
    fadd d2, d17, d2
    fadd d4, d4, d5
    fadd d1, d1, d2
    fadd d2, d3, d4
    fadd d3, d6, d1
    fadd d4, d7, d2
    fsub d6, d6, d3
    fdiv d5, d3, d4
    fsub d7, d7, d4
    fadd d1, d1, d6
    fadd d2, d2, d7
    fmul d17, d5, d16
    fmul d16, d4, d16
    fmul d2, d5, d2
    fsub d18, d17, d5
    fsub d19, d16, d4
    fsub d17, d17, d18
    fsub d16, d16, d19
    fmul d18, d4, d5
    fsub d19, d4, d16
    fmul d20, d16, d17
    fsub d21, d5, d17
    fsub d3, d3, d18
    fsub d20, d20, d18
    fmul d17, d17, d19
    fmul d16, d16, d21
    fadd d17, d17, d20
    fadd d16, d16, d17
    fmul d17, d19, d21
    fadd d16, d17, d16
    fsub d3, d3, d16
    fadd d1, d1, d3
    fsub d1, d1, d2
    fdiv d1, d1, d4
    fadd d2, d5, d1
    fsub d3, d5, d2
    fadd d1, d1, d3
.l574_3:
    fmul d3, d2, d2
    adrp x9, .l574_4
    ldr d4, [x9, :lo12:.l574_4]
    adrp x9, .l574_5
    ldr d5, [x9, :lo12:.l574_5]
    adrp x9, .l574_6
    fmul d4, d3, d4
    fadd d4, d4, d5
    ldr d5, [x9, :lo12:.l574_6]
    adrp x9, .l574_7
    fmul d4, d3, d4
    fadd d4, d4, d5
    ldr d5, [x9, :lo12:.l574_7]
    adrp x9, .l574_8
    fmul d4, d3, d4
    fadd d4, d4, d5
    ldr d5, [x9, :lo12:.l574_8]
    adrp x9, __lasm_atan_table
    add x9, x9, :lo12:__lasm_atan_table
    add x8, x9, w8, sxtw #4
    fmul d4, d3, d4
    fmul d3, d2, d3
    fadd d4, d4, d5
    fmul d3, d3, d4
    ldp d4, d5, [x8]
    fadd d1, d1, d3
    fadd d3, d2, d1
    fadd d6, d4, d3
    fsub d2, d2, d3
    fsub d7, d6, d4
    fadd d1, d1, d2
    fsub d16, d6, d7
    fsub d3, d3, d7
    fadd d1, d5, d1
    fsub d2, d4, d16
    fmov d4, #1.00000000
    fcmp d0, d4
    fadd d2, d3, d2
    fadd d1, d1, d2
    fadd d2, d6, d1
    fsub d3, d6, d2
    fadd d1, d1, d3
    b.le .l574_9
    adrp x8, .l574_10
    ldr d0, [x8, :lo12:.l574_10]
    adrp x8, .l574_11
    ldr d4, [x8, :lo12:.l574_11]
    adrp x8, .l574_12
    fsub d3, d0, d2
    fneg d2, d2
    fadd d4, d3, d4
    fsub d5, d4, d3
    fsub d2, d2, d4
    ldr d4, [x8, :lo12:.l574_12]
    fsub d1, d4, d1
    fadd d0, d5, d0
    fadd d0, d2, d0
    fadd d0, d1, d0
    fadd d2, d3, d0
    fsub d1, d3, d2
    fadd d1, d0, d1
.l574_9:
    fmov d0, d2
    ret
    .section .rodata
    .balign 8
.l574_0:
    .xword 0x41a0000002000000
.l574_4:
    .xword 0xbfb745d1745d1746
.l574_5:
    .xword 0x3fbc71c71c71c71c
.l574_6:
    .xword 0xbfc2492492492492
.l574_7:
    .xword 0x3fc999999999999a
.l574_8:
    .xword 0xbfd5555555555555
.l574_10:
    .xword 0x3ff921fb54442d18
.l574_11:
    .xword 0xbff921fb54442d18
.l574_12:
    .xword 0x3c91a62633145c07
    .balign 4

atan:
    fmov d2, d0
    fcmp d0, d0
    b.vs .l575_0
    fabs d0, d2
    mov x8, #4485585228861014016
    fmov d1, x8
    fcmp d0, d1
    b.mi .l575_0
    mov x8, #4877398396442247168
    fmov d1, x8
    fcmp d0, d1
    b.le .l575_1
    movi v0.2d, #0xffffffffffffffff
    adrp x8, .l575_2
    ldr d1, [x8, :lo12:.l575_2]
    fneg v0.2d, v0.2d
    bsl v0.16b, v1.16b, v2.16b
    ret
.l575_0:
    fmov d0, d2
    ret
.l575_1:
    sub sp, sp, #32
    movi d1, #0000000000000000
    str x30, [sp, #16]
    str q2, [sp]
    bl __lasm_atan
    movi v1.2d, #0xffffffffffffffff
    ldr q2, [sp]
    ldr x30, [sp, #16]
    fneg v1.2d, v1.2d
    bif v0.16b, v2.16b, v1.16b
    add sp, sp, #32
    ret
    .section .rodata
    .balign 8
.l575_2:
    .xword 0x3ff921fb54442d18
    .balign 4

atan2:
    sub sp, sp, #32
    fmov d6, d0
    fcmp d1, d0
    stp x30, x19, [sp, #16]
    b.vs .l576_0
    fcmp d6, #0.0
    fmov x19, d1
    b.ne .l576_1
    movi v0.2d, #0xffffffffffffffff
    adrp x8, .l576_2
    cmp x19, #0
    ldr d1, [x8, :lo12:.l576_2]
    fneg v0.2d, v0.2d
    bsl v0.16b, v1.16b, v6.16b
    fcsel d0, d0, d6, lt
    b .l576_3
.l576_1:
    fcmp d1, #0.0
    b.ne .l576_4
    movi v0.2d, #0xffffffffffffffff
    adrp x8, .l576_5
    ldr d1, [x8, :lo12:.l576_5]
.l576_6:
    fneg v0.2d, v0.2d
    bsl v0.16b, v1.16b, v6.16b
    b .l576_7
.l576_4:
    fabs d0, d6
    mov x8, #9218868437227405312
    fabs d2, d1
    fmov d3, x8
    fcmp d0, d3
    b.eq .l576_8
    fmov d3, x8
    fcmp d2, d3
    b.eq .l576_8
    mov x8, #6858982232485265408
    fmov d3, x8
    fcmp d0, d3
    b.gt .l576_9
    fmov d3, x8
    fcmp d2, d3
    b.gt .l576_9
    mov x8, #2805742567851819008
    fmov d3, x8
    fcmp d0, d3
    b.mi .l576_10
    fmov d3, x8
    fcmp d2, d3
    b.pl .l576_11
.l576_10:
    mov x8, #6858982232485265408
    b .l576_12
.l576_8:
    fmov d1, x8
    movi d3, #0000000000000000
    adrp x9, .l576_13
    add x9, x9, :lo12:.l576_13
    fcmp d2, d1
    cset w8, ne
    fcmp d0, d1
    ldr d4, [x9, w8, uxtw #3]
    adrp x8, .l576_14
    fcsel d3, d3, d4, ne
    fcmp d2, d1
    ldr d2, [x8, :lo12:.l576_14]
    adrp x8, .l576_2
    fcsel d2, d3, d2, ne
    fcmp d0, d1
    ldr d0, [x8, :lo12:.l576_2]
    movi v1.2d, #0xffffffffffffffff
    fcsel d0, d0, d2, ne
    cmp x19, #0
    fcsel d0, d0, d3, lt
    b .l576_15
.l576_9:
    mov x8, #1905022642377719808
.l576_12:
    fmov d3, x8
    fmul d0, d0, d3
    fmul d2, d2, d3
.l576_11:
    mov x8, #4336966441157787648
    fmov d3, x8
    fmul d3, d2, d3
    fcmp d0, d3
    b.pl .l576_16
    tbnz x19, #63, .l576_17
    fdiv d0, d6, d1
    b .l576_3
.l576_16:
    mov x8, #4877398396442247168
    fmov d1, x8
    fmul d1, d2, d1
    fcmp d0, d1
    b.le .l576_18
    adrp x8, .l576_19
    adrp x9, .l576_5
    ldr d1, [x8, :lo12:.l576_19]
    ldr d0, [x9, :lo12:.l576_5]
    b .l576_20
.l576_18:
    fdiv d1, d0, d2
    adrp x8, .l576_21
    str q6, [sp]
    ldr d3, [x8, :lo12:.l576_21]
    fmul d4, d1, d3
    fmul d3, d2, d3
    fsub d5, d4, d1
    fsub d6, d3, d2
    fsub d4, d4, d5
    fsub d3, d3, d6
    fmul d5, d2, d1
    fsub d6, d2, d3
    fmul d7, d3, d4
    fsub d16, d1, d4
    fsub d0, d0, d5
    fsub d7, d7, d5
    fmul d4, d6, d4
    fmul d3, d3, d16
    fadd d4, d4, d7
    fadd d3, d3, d4
    fmul d4, d6, d16
    fadd d3, d4, d3
    fsub d0, d0, d3
    movi d3, #0000000000000000
    fadd d0, d0, d3
    fmul d3, d1, d3
    fsub d0, d0, d3
    fdiv d2, d0, d2
    fadd d0, d1, d2
    fsub d1, d1, d0
    fadd d1, d2, d1
    bl __lasm_atan
    ldr q6, [sp]
.l576_20:
    tbz x19, #63, .l576_22
    adrp x8, .l576_2
    ldr d2, [x8, :lo12:.l576_2]
    adrp x8, .l576_23
    ldr d4, [x8, :lo12:.l576_23]
    adrp x8, .l576_24
    fsub d3, d2, d0
    fneg d0, d0
    fadd d4, d3, d4
    fsub d5, d4, d3
    fsub d0, d0, d4
    ldr d4, [x8, :lo12:.l576_24]
    fsub d1, d4, d1
    fadd d2, d5, d2
    fadd d0, d0, d2
    fadd d0, d1, d0
    fadd d0, d3, d0
.l576_22:
    movi v1.2d, #0xffffffffffffffff
.l576_15:
    fneg v1.2d, v1.2d
    bif v0.16b, v6.16b, v1.16b
.l576_7:
.l576_3:
    ldp x30, x19, [sp, #16]
    add sp, sp, #32
    ret
.l576_17:
    movi v0.2d, #0xffffffffffffffff
    adrp x8, .l576_2
    ldr d1, [x8, :lo12:.l576_2]
    b .l576_6
.l576_0:
    fadd d0, d6, d1
    b .l576_3
    .section .rodata
.l576_2:
    .xword 0x400921fb54442d18
.l576_5:
    .xword 0x3ff921fb54442d18
    .balign 8
.l576_13:
    .xword 0x3fe921fb54442d18, 0x3ff921fb54442d18
.l576_14:
    .xword 0x4002d97c7f3321d2
    .balign 8
.l576_19:
    .xword 0x3c91a62633145c07
.l576_21:
    .xword 0x41a0000002000000
.l576_23:
    .xword 0xc00921fb54442d18
.l576_24:
    .xword 0x3ca1a62633145c07
    .balign 4

asin:
    fmov d17, d0
    fabs d0, d0
    fmov d1, #1.00000000
    fcmp d0, d1
    b.ls .l577_0
    mov x8, #9221120237041090560
    fcmp d17, d17
    fmov d0, x8
    fcsel d17, d17, d0, vs
    b .l577_1
.l577_0:
    mov x8, #4485585228861014016
    fmov d1, x8
    fcmp d0, d1
    b.pl .l577_2
.l577_1:
    fmov d0, d17
    ret
.l577_2:
    adrp x8, .l577_3
    fmov d6, #1.00000000
    fmov d7, #-1.00000000
    ldr d1, [x8, :lo12:.l577_3]
    fmul d2, d0, d1
    fsub d3, d2, d0
    fsub d2, d2, d3
    fmul d3, d17, d17
    fsub d4, d0, d2
    fmul d5, d2, d2
    fsub d5, d5, d3
    fmul d2, d2, d4
    fsub d3, d6, d3
    fmul d4, d4, d4
    fadd d5, d5, d2
    fadd d7, d3, d7
    fadd d2, d2, d5
    fnmul d5, d17, d17
    fsub d16, d7, d3
    fadd d2, d4, d2
    fadd d4, d16, d6
    fsub d5, d5, d7
    movi d6, #0000000000000000
    fadd d4, d5, d4
    fsub d2, d6, d2
    fadd d4, d4, d2
    fadd d2, d3, d4
    fsub d3, d3, d2
    fcmp d2, #0.0
    fadd d3, d4, d3
    b.eq .l577_4
    fsqrt d4, d2
    fmul d5, d4, d1
    fsub d6, d5, d4
    fsub d5, d5, d6
    fmul d6, d4, d4
    fsub d7, d4, d5
    fmul d16, d5, d5
    fsub d2, d2, d6
    fsub d16, d16, d6
    fmul d5, d5, d7
    fmul d7, d7, d7
    fadd d16, d16, d5
    fadd d5, d5, d16
    fadd d5, d7, d5
    fsub d2, d2, d5
    fadd d2, d3, d2
    fadd d3, d4, d4
    fdiv d3, d2, d3
    fadd d2, d4, d3
    fsub d4, d4, d2
    fadd d3, d3, d4
.l577_4:
    mov x8, #4877398396442247168
    fmov d4, x8
    fmul d4, d2, d4
    fcmp d0, d4
    b.le .l577_5
    adrp x8, .l577_6
    ldr d0, [x8, :lo12:.l577_6]
    b .l577_7
.l577_5:
    sub sp, sp, #32
    fdiv d4, d0, d2
    str q17, [sp]
    str x30, [sp, #16]
    fmul d5, d4, d1
    fmul d1, d2, d1
    fsub d6, d5, d4
    fsub d7, d1, d2
    fsub d5, d5, d6
    fsub d1, d1, d7
    fmul d6, d2, d4
    fsub d7, d2, d1
    fmul d16, d1, d5
    fsub d17, d4, d5
    fsub d0, d0, d6
    fsub d16, d16, d6
    fmul d5, d5, d7
    fmul d1, d1, d17
    fadd d5, d5, d16
    fadd d1, d1, d5
    fmul d5, d7, d17
    fadd d1, d5, d1
    fsub d0, d0, d1
    fmul d1, d4, d3
    fsub d0, d0, d1
    fdiv d1, d0, d2
    fadd d0, d4, d1
    fsub d2, d4, d0
    fadd d1, d1, d2
    bl __lasm_atan
    ldr q17, [sp]
    ldr x30, [sp, #16]
    add sp, sp, #32
.l577_7:
    movi v1.2d, #0xffffffffffffffff
    fneg v1.2d, v1.2d
    bif v0.16b, v17.16b, v1.16b
    ret
    .section .rodata
    .balign 8
.l577_3:
    .xword 0x41a0000002000000
.l577_6:
    .xword 0x3ff921fb54442d18
    .balign 4

acos:
    str d8, [sp, #-16]!
    fmov d8, d0
    fabs d0, d0
    str x30, [sp, #8]
    fmov d1, #1.00000000
    fcmp d0, d1
    b.ls .l578_0
    mov x8, #9221120237041090560
    fcmp d8, d8
    fmov d0, x8
    fcsel d0, d8, d0, vs
    b .l578_1
.l578_0:
    mov x8, #4336966441157787648
    fmov d1, x8
    adrp x8, .l578_2
    fcmp d0, d1
    b.pl .l578_3
    ldr d0, [x8, :lo12:.l578_2]
    b .l578_1
.l578_3:
    fmov d1, #0.50000000
    adrp x9, .l578_4
    fcmp d0, d1
    b.le .l578_5
    fmov d1, #1.00000000
    ldr d4, [x9, :lo12:.l578_4]
    fmov d6, #-1.00000000
    fsub d2, d1, d0
    fadd d3, d0, d1
    fmul d5, d2, d4
    fmul d4, d3, d4
    fadd d17, d2, d6
    fadd d6, d3, d6
    fmul d19, d2, d3
    fsub d7, d5, d2
    fsub d16, d4, d3
    fsub d18, d6, d3
    fsub d6, d0, d6
    fsub d5, d5, d7
    fsub d4, d4, d16
    fneg d7, d0
    fsub d16, d17, d2
    fsub d20, d3, d4
    fmul d21, d5, d4
    fsub d7, d7, d17
    fadd d16, d16, d1
    fadd d1, d18, d1
    fsub d17, d2, d5
    fsub d18, d21, d19
    fmul d5, d5, d20
    fadd d7, d7, d16
    fadd d1, d6, d1
    fmul d4, d4, d17
    fmul d6, d17, d20
    fadd d5, d18, d5
    fmul d1, d2, d1
    fmul d2, d3, d7
    fadd d4, d4, d5
    fadd d1, d1, d2
    fadd d3, d6, d4
    fadd d1, d1, d3
    fadd d2, d19, d1
    fsub d3, d19, d2
    b .l578_6
.l578_5:
    ldr d1, [x9, :lo12:.l578_4]
    fmov d5, #1.00000000
    fmul d1, d0, d1
    fsub d2, d1, d0
    fsub d1, d1, d2
    fmul d2, d8, d8
    fsub d3, d0, d1
    fmul d4, d1, d1
    fsub d6, d5, d2
    fsub d4, d4, d2
    fmul d1, d1, d3
    fmov d2, #-1.00000000
    fmul d3, d3, d3
    fadd d2, d6, d2
    fadd d4, d4, d1
    fsub d7, d2, d6
    fadd d1, d1, d4
    fnmul d4, d8, d8
    fadd d1, d3, d1
    fadd d3, d7, d5
    fsub d2, d4, d2
    movi d4, #0000000000000000
    fadd d2, d2, d3
    fsub d1, d4, d1
    fadd d1, d2, d1
    fadd d2, d6, d1
    fsub d3, d6, d2
.l578_6:
    fadd d1, d1, d3
    fcmp d2, #0.0
    b.eq .l578_7
    fsqrt d3, d2
    ldr d4, [x9, :lo12:.l578_4]
    fmul d4, d3, d4
    fsub d5, d4, d3
    fsub d4, d4, d5
    fmul d5, d3, d3
    fsub d6, d3, d4
    fmul d7, d4, d4
    fsub d2, d2, d5
    fsub d7, d7, d5
    fmul d4, d4, d6
    fmul d6, d6, d6
    fadd d7, d7, d4
    fadd d4, d4, d7
    fadd d4, d6, d4
    fsub d2, d2, d4
    fadd d1, d1, d2
    fadd d2, d3, d3
    fdiv d1, d1, d2
    fadd d2, d3, d1
    fsub d3, d3, d2
    fadd d1, d1, d3
.l578_7:
    mov x10, #4877398396442247168
    fmov d3, x10
    fmul d3, d0, d3
    fcmp d2, d3
    b.le .l578_8
    adrp x9, .l578_9
    ldr d0, [x8, :lo12:.l578_2]
    ldr d1, [x9, :lo12:.l578_9]
    b .l578_10
.l578_8:
    fdiv d3, d2, d0
    ldr d4, [x9, :lo12:.l578_4]
    mov x8, #-9223372036854775808
    fmul d5, d3, d4
    fmul d4, d0, d4
    fsub d6, d5, d3
    fsub d7, d4, d0
    fsub d5, d5, d6
    fsub d4, d4, d7
    fmul d6, d0, d3
    fsub d7, d0, d4
    fmul d16, d4, d5
    fsub d17, d3, d5
    fsub d2, d2, d6
    fsub d16, d16, d6
    fmul d5, d7, d5
    fmul d4, d4, d17
    fadd d5, d5, d16
    fadd d4, d4, d5
    fmul d5, d7, d17
    fadd d4, d5, d4
    fsub d2, d2, d4
    fmov d4, x8
    fadd d1, d1, d2
    fmul d2, d3, d4
    fadd d1, d1, d2
    fdiv d1, d1, d0
    fadd d0, d3, d1
    fsub d2, d3, d0
    fadd d1, d1, d2
    bl __lasm_atan
.l578_10:
    fcmp d8, #0.0
    b.pl .l578_1
    adrp x8, .l578_11
    ldr d2, [x8, :lo12:.l578_11]
    adrp x8, .l578_12
    ldr d4, [x8, :lo12:.l578_12]
    adrp x8, .l578_13
    fsub d3, d2, d0
    fneg d0, d0
    fadd d4, d3, d4
    fsub d5, d4, d3
    fsub d0, d0, d4
    ldr d4, [x8, :lo12:.l578_13]
    fsub d1, d4, d1
    fadd d2, d5, d2
    fadd d0, d0, d2
    fadd d0, d1, d0
    fadd d0, d3, d0
.l578_1:
    ldr x30, [sp, #8]
    ldr d8, [sp], #16
    ret
    .section .rodata
    .balign 8
.l578_2:
    .xword 0x3ff921fb54442d18
.l578_4:
    .xword 0x41a0000002000000
.l578_9:
    .xword 0x3c91a62633145c07
.l578_11:
    .xword 0x400921fb54442d18
.l578_12:
    .xword 0xc00921fb54442d18
.l578_13:
    .xword 0x3ca1a62633145c07
    .balign 4

hypot:
    mov x8, #9218868437227405312
    fabs d3, d0
    fmov d2, d0
    fmov d0, x8
    fabs d4, d1
    fmov d5, x8
    fcmp d3, d0
    fccmp d4, d5, #4, ne
    b.eq .l579_0
    fcmp d2, d1
    b.vs .l579_1
    fcmp d3, d4
    mov x8, #4336966441157787648
    fmov d0, x8
    fcsel d2, d4, d3, mi
    fcsel d1, d3, d4, mi
    fmul d0, d2, d0
    fcmp d1, d0
    b.ls .l579_1
    mov x8, #6858982232485265408
    fmov d0, x8
    fcmp d2, d0
    b.le .l579_2
    mov x8, #1905022642377719808
    fmov d0, x8
    mov x8, #7309342195222315008
    b .l579_3
.l579_1:
    fadd d0, d3, d4
.l579_0:
    ret
.l579_2:
    mov x8, #2805742567851819008
    fmov d0, x8
    fcmp d1, d0
    fmov d0, #1.00000000
    b.pl .l579_4
    mov x8, #7309342195222315008
    fmov d0, x8
    mov x8, #1905022642377719808
.l579_3:
    fmul d2, d2, d0
    fmul d1, d1, d0
    fmov d0, x8
.l579_4:
    adrp x8, .l579_5
    fmul d16, d1, d1
    ldr d3, [x8, :lo12:.l579_5]
    fmul d4, d2, d3
    fmul d5, d1, d3
    fsub d6, d4, d2
    fsub d7, d5, d1
    fsub d4, d4, d6
    fsub d5, d5, d7
    fmul d6, d2, d2
    fsub d2, d2, d4
    fmul d7, d4, d4
    fsub d17, d1, d5
    fmul d18, d5, d5
    fadd d1, d16, d6
    fsub d7, d7, d6
    fmul d4, d4, d2
    fmul d5, d5, d17
    fsub d18, d18, d16
    fsub d19, d1, d6
    fmul d2, d2, d2
    fmul d17, d17, d17
    fadd d7, d7, d4
    fadd d18, d18, d5
    fadd d4, d4, d7
    fsub d7, d19, d1
    fadd d5, d5, d18
    fadd d2, d2, d4
    fadd d4, d17, d5
    fadd d5, d6, d7
    fsub d6, d16, d19
    fadd d5, d6, d5
    fadd d2, d4, d2
    fadd d4, d5, d2
    fadd d2, d1, d4
    fcmp d2, #0.0
    b.eq .l579_6
    fsqrt d5, d2
    fsub d1, d1, d2
    fadd d1, d4, d1
    fmul d3, d5, d3
    fsub d6, d3, d5
    fsub d3, d3, d6
    fmul d6, d5, d5
    fsub d7, d5, d3
    fmul d16, d3, d3
    fsub d2, d2, d6
    fsub d16, d16, d6
    fmul d3, d3, d7
    fmul d7, d7, d7
    fadd d16, d16, d3
    fadd d3, d3, d16
    fadd d3, d7, d3
    fsub d2, d2, d3
    fadd d1, d1, d2
    fadd d2, d5, d5
    fdiv d1, d1, d2
    fadd d2, d5, d1
.l579_6:
    fmul d0, d0, d2
    ret
    .section .rodata
    .balign 8
.l579_5:
    .xword 0x41a0000002000000
    .balign 4

hypotf:
    fcvt d0, s0
    mov x8, #9218868437227405312
    fmov d3, x8
    fabs d2, d0
    fcmp d2, d3
    b.eq .l580_0
    fcvt d1, s1
    fmov d3, x8
    fabs d2, d1
    fcmp d2, d3
    b.ne .l580_1
.l580_0:
    mov w8, #2139095040
    fmov s0, w8
    ret
.l580_1:
    fmul d0, d0, d0
    fmul d1, d1, d1
    fadd d0, d0, d1
    fsqrt d0, d0
    fcvt s0, d0
    ret

fmod:
    fmov d3, d0
    fcmp d0, d1
    b.vs .l581_0
    fabs d2, d3
    mov x8, #9218868437227405312
    fmov d0, x8
    mov x8, #9221120237041090560
    fcmp d2, d0
    fmov d0, x8
    b.eq .l581_1
    fcmp d1, #0.0
    b.eq .l581_1
    fabs d0, d1
    mov x8, #9218868437227405312
    fmov d1, x8
    fcmp d0, d1
    b.pl .l581_2
    fmov x8, d2
    fmov x12, d0
    cmp x12, x8
    b.hi .l581_2
    fmov x9, d3
    lsr x8, x8, #52
    mov x11, #4503599627370496
    lsr x13, x12, #52
    mov x15, #4503599627370494
    cmp w8, #1
    bfxil x11, x9, #0, #52
    and x14, x9, #0xfffffffffffff
    csinc w10, w8, wzr, hi
    cmp w8, #0
    mov x9, #4503599627370496
    csel x11, x14, x11, eq
    cmp w13, #1
    bfxil x9, x12, #0, #52
    sub x14, x11, #1
    csinc w8, w13, wzr, hi
    cmp x14, x15
    b.hi .l581_3
    mov x14, #4503599627370495
.l581_4:
    lsl x11, x11, #1
    sub w10, w10, #1
    sub x15, x11, #1
    cmp x15, x14
    b.lo .l581_4
.l581_3:
    cbnz w13, .l581_5
    and x12, x12, #0xfffffffffffff
.l581_6:
    lsl x9, x12, #1
    lsr x13, x12, #51
    sub w8, w8, #1
    mov x12, x9
    cbz x13, .l581_6
.l581_5:
    cmp w8, w10
    b.le .l581_7
.l581_2:
    fmov d0, d3
    ret
.l581_7:
    sub sp, sp, #32
    cmp x11, x9
    str x30, [sp, #16]
    csel x12, xzr, x9, lo
    subs w10, w8, w10
    str q3, [sp]
    sub x11, x11, x12
    b.eq .l581_8
.l581_9:
    lsl x11, x11, #1
    cmp x11, x9
    csel x12, xzr, x9, lo
    adds w10, w10, #1
    sub x11, x11, x12
    b.lo .l581_9
.l581_8:
    ucvtf d0, x11
    sub w0, w8, #1075
    bl scalbn
    movi v1.2d, #0xffffffffffffffff
    fmov d2, #1.00000000
    ldr q3, [sp]
    ldr x30, [sp, #16]
    fneg v1.2d, v1.2d
    bsl v1.16b, v2.16b, v3.16b
    fmul d0, d1, d0
    add sp, sp, #32
.l581_1:
    ret
.l581_0:
    fadd d0, d3, d1
    ret

remquo:
    sub sp, sp, #64
    str d8, [sp, #16]
    fmov d8, d1
    fmov d4, d0
    fcmp d0, d1
    stp x20, x19, [sp, #48]
    mov x19, x0
    stp x30, x21, [sp, #32]
    b.vs .l582_0
    fabs d1, d4
    mov x8, #9218868437227405312
    mov w9, wzr
    fmov d0, x8
    mov x8, #9221120237041090560
    fcmp d1, d0
    fmov d0, x8
    b.eq .l582_1
    fcmp d8, #0.0
    b.eq .l582_1
    fabs d2, d8
    mov x8, #9218868437227405312
    fmov d0, x8
    fcmp d2, d0
    b.pl .l582_2
    fmov x8, d1
    fmov x9, d4
    mov x11, #4503599627370496
    fmov x12, d2
    mov x15, #4503599627370494
    lsr x8, x8, #52
    bfxil x11, x9, #0, #52
    and x14, x9, #0xfffffffffffff
    lsr x13, x12, #52
    mov x9, #4503599627370496
    cmp w8, #1
    bfxil x9, x12, #0, #52
    csinc w10, w8, wzr, hi
    cmp w8, #0
    csel x11, x14, x11, eq
    cmp w13, #1
    sub x14, x11, #1
    csinc w8, w13, wzr, hi
    cmp x14, x15
    b.hi .l582_3
    mov x14, #4503599627370495
.l582_4:
    lsl x11, x11, #1
    sub w10, w10, #1
    sub x15, x11, #1
    cmp x15, x14
    b.lo .l582_4
.l582_3:
    cbnz w13, .l582_5
    and x12, x12, #0xfffffffffffff
.l582_6:
    lsl x9, x12, #1
    lsr x13, x12, #51
    sub w8, w8, #1
    mov x12, x9
    cbz x13, .l582_6
.l582_5:
    cmp w8, w10
    b.le .l582_7
    fadd d0, d1, d1
    mov w9, wzr
    fcmp d0, d2
    b.le .l582_8
    fmov d0, d4
    add w10, w10, #1
    cmp w10, w8
    b.lt .l582_1
    movi v0.2d, #0xffffffffffffffff
    fmov d3, #1.00000000
    mov w9, #1
    fsub d1, d1, d2
    fneg v0.2d, v0.2d
    bsl v0.16b, v3.16b, v4.16b
    fmul d0, d0, d1
    b .l582_1
.l582_2:
    mov w9, wzr
.l582_8:
    fmov d0, d4
    b .l582_1
.l582_7:
    cmp x11, x9
    str q4, [sp]
    csel x13, x9, xzr, hs
    cset w20, hs
    subs w12, w8, w10
    sub x10, x11, x13
    b.ne .l582_9
    mov w11, w20
    b .l582_10
.l582_9:
    lsl x10, x10, #1
    cmp x10, x9
    cset w11, hs
    csel x13, x9, xzr, hs
    adds w12, w12, #1
    orr w20, w11, w20, lsl #1
    sub x10, x10, x13
    b.lo .l582_9
.l582_10:
    lsl x12, x10, #1
    sub w0, w8, #1075
    cmp x12, x9
    sub x9, x9, x10
    csel w11, wzr, w11, ne
    csinc w21, w11, wzr, ls
    cmp w21, #0
    csel x9, x9, x10, ne
    ucvtf d0, x9
    bl scalbn
    movi v1.2d, #0xffffffffffffffff
    fneg d2, d0
    ldr q4, [sp]
    fmov d3, #1.00000000
    cmp w21, #0
    add w8, w20, w21
    and w9, w8, #0x7
    fneg v1.2d, v1.2d
    fcsel d0, d2, d0, ne
    bsl v1.16b, v3.16b, v4.16b
    fmul d0, d1, d0
.l582_1:
    fmov x8, d4
    fmov x10, d8
    ldr d8, [sp, #16]
    ldp x30, x21, [sp, #32]
    eor x8, x10, x8
    cmp x8, #0
    cneg w8, w9, lt
    str w8, [x19]
    ldp x20, x19, [sp, #48]
    add sp, sp, #64
    ret
.l582_0:
    fadd d0, d4, d8
    mov w9, wzr
    b .l582_1

remainder:
    str x30, [sp, #-16]!
    add x0, sp, #12
    bl remquo
    ldr x30, [sp], #16
    ret

drem:
    str x30, [sp, #-16]!
    add x0, sp, #12
    bl remquo
    ldr x30, [sp], #16
    ret

frexp:
    fcmp d0, #0.0
    str wzr, [x0]
    b.ne .l585_0
.l585_1:
    ret
.l585_0:
    fabs d1, d0
    mov x8, #9218868437227405312
    fmov d2, x8
    fcmp d1, d2
    b.pl .l585_1
    mov x8, #4850376798678024192
    mov w9, #-1022
    mov w10, #-1076
    fmov d2, x8
    mov x8, #4503599627370496
    fmov d3, x8
    fmul d2, d0, d2
    fcmp d1, d3
    fcsel d0, d2, d0, mi
    csel w9, w10, w9, mi
    fmov x8, d0
    ubfx x11, x8, #52, #11
    and x8, x8, #0x800fffffffffffff
    orr x8, x8, #0x3fe0000000000000
    fmov d0, x8
    add w9, w9, w11
    str w9, [x0]
    ret

frexpf:
    fcmp s0, #0.0
    str wzr, [x0]
    b.ne .l586_0
.l586_1:
    ret
.l586_0:
    fcvt d1, s0
    mov x8, #9218868437227405312
    fmov d3, x8
    fabs d2, d1
    fcmp d2, d3
    b.pl .l586_1
    mov x8, #4850376798678024192
    mov w10, #-1022
    fmov d0, x8
    mov x8, #4503599627370496
    fmov d3, x8
    fmul d0, d1, d0
    fcmp d2, d3
    fcsel d0, d0, d1, mi
    fmov x8, d0
    and x9, x8, #0x800fffffffffffff
    ubfx x8, x8, #52, #11
    orr x9, x9, #0x3fe0000000000000
    fmov d0, x9
    mov w9, #-1076
    csel w9, w9, w10, mi
    add w8, w8, w9
    fcvt s0, d0
    str w8, [x0]
    ret

ilogb:
    fcmp d0, #0.0
    b.ne .l587_0
    mov w0, #-2147483647
    ret
.l587_0:
    fabs d1, d0
    mov x8, #9218868437227405312
    fmov d2, x8
    fcmp d1, d2
    b.pl .l587_1
    mov x8, #4850376798678024192
    mov w9, #-1023
    mov w10, #-1077
    fmov d2, x8
    mov x8, #4503599627370496
    fmov d3, x8
    fmul d2, d0, d2
    fcmp d1, d3
    fcsel d0, d2, d0, mi
    csel w9, w10, w9, mi
    fmov x8, d0
    ubfx x8, x8, #52, #11
    add w0, w9, w8
    ret
.l587_1:
    mov w0, #2147483647
    ret

ilogbf:
    fcmp s0, #0.0
    b.ne .l588_0
    mov w0, #-2147483647
    ret
.l588_0:
    fcvt d0, s0
    mov x8, #9218868437227405312
    fmov d2, x8
    fabs d1, d0
    fcmp d1, d2
    b.pl .l588_1
    mov x8, #4850376798678024192
    mov w9, #-1023
    mov w10, #-1077
    fmov d2, x8
    mov x8, #4503599627370496
    fmov d3, x8
    fmul d2, d0, d2
    fcmp d1, d3
    fcsel d0, d2, d0, mi
    csel w9, w10, w9, mi
    fmov x8, d0
    ubfx x8, x8, #52, #11
    add w0, w8, w9
    ret
.l588_1:
    mov w0, #2147483647
    ret

logb:
    fcmp d0, #0.0
    b.ne .l589_0
    mov x8, #-4503599627370496
    fmov d0, x8
    ret
.l589_0:
    fabs d1, d0
    mov x8, #9218868437227405312
    fmov d2, x8
    fcmp d1, d2
    b.pl .l589_1
    mov x8, #4850376798678024192
    mov w9, #-1023
    mov w10, #-1077
    fmov d2, x8
    mov x8, #4503599627370496
    fmov d3, x8
    fmul d2, d0, d2
    fcmp d1, d3
    fcsel d0, d2, d0, mi
    csel w9, w10, w9, mi
    fmov x8, d0
    ubfx x8, x8, #52, #11
    add w8, w8, w9
    scvtf d0, w8
    ret
.l589_1:
    fmul d0, d0, d0
    ret

logbf:
    fcmp s0, #0.0
    b.ne .l590_0
    mov x8, #-4503599627370496
    fmov d0, x8
    b .l590_1
.l590_0:
    fcvt d0, s0
    mov x8, #9218868437227405312
    fmov d2, x8
    fabs d1, d0
    fcmp d1, d2
    b.pl .l590_2
    mov x8, #4850376798678024192
    mov w9, #-1023
    mov w10, #-1077
    fmov d2, x8
    mov x8, #4503599627370496
    fmov d3, x8
    fmul d2, d0, d2
    fcmp d1, d3
    fcsel d0, d2, d0, mi
    csel w9, w10, w9, mi
    fmov x8, d0
    ubfx x8, x8, #52, #11
    add w8, w8, w9
    scvtf d0, w8
    b .l590_1
.l590_2:
    fmul d0, d0, d0
.l590_1:
    fcvt s0, d0
    ret

modf:
    mov x8, #4841369599423283200
    fabs d2, d0
    frintz d1, d0
    fmov d3, x8
    fcmp d2, d3
    fcsel d1, d1, d0, mi
    fcmp d0, d0
    str d1, [x0]
    b.vs .l591_0
    mov x8, #9218868437227405312
    fmov d3, x8
    fcmp d2, d3
    b.ne .l591_1
    movi v1.2d, #0xffffffffffffffff
    movi d2, #0000000000000000
    fneg v1.2d, v1.2d
    bit v0.16b, v2.16b, v1.16b
.l591_0:
    ret
.l591_1:
    movi v2.2d, #0xffffffffffffffff
    fsub d1, d0, d1
    fneg v2.2d, v2.2d
    bit v0.16b, v1.16b, v2.16b
    ret

modff:
    fcvt d1, s0
    mov x8, #4841369599423283200
    fmov d4, x8
    fabs d3, d1
    frintz d2, d1
    fcmp d3, d4
    fcsel d2, d2, d1, mi
    fcmp s0, s0
    b.vs .l592_0
    mov x8, #9218868437227405312
    fmov d0, x8
    fcmp d3, d0
    b.ne .l592_1
    movi v0.2d, #0xffffffffffffffff
    movi d3, #0000000000000000
    b .l592_2
.l592_1:
    movi v0.2d, #0xffffffffffffffff
    fsub d3, d1, d2
.l592_2:
    fneg v0.2d, v0.2d
    bit v1.16b, v3.16b, v0.16b
.l592_0:
    fcvt s0, d1
    fcvt s1, d2
    str s1, [x0]
    ret

copysign:
    movi v2.2d, #0xffffffffffffffff
    fneg v2.2d, v2.2d
    bif v0.16b, v1.16b, v2.16b
    ret

copysignf:
    mvni v2.4s, #128, lsl #24
    bif v0.16b, v1.16b, v2.16b
    ret

fdim:
    movi d2, #0000000000000000
    fsub d3, d0, d1
    fcmp d0, d1
    fadd d0, d0, d1
    fcsel d1, d3, d2, gt
    fcsel d0, d0, d1, vs
    ret

fdimf:
    movi d2, #0000000000000000
    fsub s3, s0, s1
    fcmp s0, s1
    fadd s0, s0, s1
    fcsel s1, s3, s2, gt
    fcsel s0, s0, s1, vs
    ret

nextafter:
    fcmp d0, d1
    b.vs .l597_0
    b.ne .l597_1
.l597_2:
    fmov d0, d1
    ret
.l597_1:
    fcmp d0, #0.0
    b.ne .l597_3
    movi v0.2d, #0xffffffffffffffff
    mov x8, #1
    fmov d2, x8
    fneg v0.2d, v0.2d
    bsl v0.16b, v2.16b, v1.16b
    ret
.l597_3:
    fcmp d0, d1
    fmov x10, d0
    cset w8, mi
    fcmp d0, #0.0
    cset w9, le
    eor w8, w9, w8
    sub x9, x10, #1
    cmp w8, #0
    csinc x8, x9, x10, eq
    fmov d1, x8
    b .l597_2
.l597_0:
    fadd d1, d0, d1
    b .l597_2

nextafterf:
    fcmp s0, s1
    b.vs .l598_0
    b.ne .l598_1
.l598_2:
    fmov s0, s1
    ret
.l598_1:
    fcmp s0, #0.0
    b.ne .l598_3
    mov w8, #1
    mvni v0.4s, #128, lsl #24
    fmov s2, w8
    bsl v0.16b, v2.16b, v1.16b
    ret
.l598_3:
    fcmp s0, s1
    fmov w10, s0
    cset w8, mi
    fcmp s0, #0.0
    cset w9, le
    eor w8, w9, w8
    sub w9, w10, #1
    cmp w8, #0
    csinc w8, w9, w10, eq
    fmov s1, w8
    b .l598_2
.l598_0:
    fadd s1, s0, s1
    b .l598_2

round:
    fabs d1, d0
    mov x8, #4841369599423283200
    fmov d2, x8
    fcmp d1, d2
    b.pl .l599_0
    movi v1.2d, #0xffffffffffffffff
    frintz d2, d0
    mov x8, #-9223372036854775808
    fmov d4, #1.00000000
    fmov d5, #0.50000000
    fneg v1.2d, v1.2d
    fabd d3, d0, d2
    bif v4.16b, v0.16b, v1.16b
    fcmp d3, d5
    fmov d3, x8
    fcsel d3, d3, d4, lt
    fadd d2, d2, d3
    bit v0.16b, v2.16b, v1.16b
.l599_0:
    ret

roundf:
    fcvt d1, s0
    mov x8, #4841369599423283200
    fmov d3, x8
    fabs d2, d1
    fcmp d2, d3
    b.pl .l600_0
    movi v0.2d, #0xffffffffffffffff
    frintz d2, d1
    mov x8, #-9223372036854775808
    fmov d4, #1.00000000
    fmov d5, #0.50000000
    fneg v0.2d, v0.2d
    fabd d3, d1, d2
    bsl v0.16b, v4.16b, v1.16b
    fcmp d3, d5
    fmov d3, x8
    fcvt s1, d1
    fcsel d0, d3, d0, lt
    fadd d0, d2, d0
    mvni v2.4s, #128, lsl #24
    fcvt s0, d0
    bif v0.16b, v1.16b, v2.16b
.l600_0:
    ret

roundeven:
    fabs d1, d0
    mov x8, #4841369599423283200
    fmov d2, x8
    fcmp d1, d2
    b.pl .l601_0
    frintz d1, d0
    fmov d2, #0.50000000
    fabd d3, d0, d1
    fcmp d3, d2
    b.gt .l601_1
    fmul d2, d1, d2
    frintz d3, d2
    fccmp d3, d2, #4, eq
    b.eq .l601_2
.l601_1:
    movi v2.2d, #0xffffffffffffffff
    fmov d3, #1.00000000
    fneg v2.2d, v2.2d
    bsl v2.16b, v3.16b, v0.16b
    fadd d1, d1, d2
.l601_2:
    movi v2.2d, #0xffffffffffffffff
    fneg v2.2d, v2.2d
    bit v0.16b, v1.16b, v2.16b
.l601_0:
    ret

roundevenf:
    str x30, [sp, #-16]!
    fcvt d0, s0
    bl roundeven
    fcvt s0, d0
    ldr x30, [sp], #16
    ret

nearbyint:
    b rint

floorf:
    str x30, [sp, #-16]!
    fcvt d0, s0
    bl floor
    fcvt s0, d0
    ldr x30, [sp], #16
    ret

ceilf:
    str x30, [sp, #-16]!
    fcvt d0, s0
    bl ceil
    fcvt s0, d0
    ldr x30, [sp], #16
    ret

truncf:
    str x30, [sp, #-16]!
    fcvt d0, s0
    bl trunc
    fcvt s0, d0
    ldr x30, [sp], #16
    ret

rintf:
    str x30, [sp, #-16]!
    fcvt d0, s0
    bl rint
    fcvt s0, d0
    ldr x30, [sp], #16
    ret

nearbyintf:
    str x30, [sp, #-16]!
    fcvt d0, s0
    bl rint
    fcvt s0, d0
    ldr x30, [sp], #16
    ret

lround:
    fabs d1, d0
    mov x8, #4841369599423283200
    fmov d2, x8
    fcmp d1, d2
    b.pl .l609_0
    movi v1.2d, #0xffffffffffffffff
    frintz d2, d0
    mov x8, #-9223372036854775808
    fmov d4, #1.00000000
    fmov d5, #0.50000000
    fneg v1.2d, v1.2d
    fabd d3, d0, d2
    bif v4.16b, v0.16b, v1.16b
    fcmp d3, d5
    fmov d3, x8
    fcsel d3, d3, d4, lt
    fadd d2, d2, d3
    bit v0.16b, v2.16b, v1.16b
.l609_0:
    fcvtzs x0, d0
    ret

lroundf:
    fcvt d0, s0
    mov x8, #4841369599423283200
    fmov d2, x8
    fabs d1, d0
    fcmp d1, d2
    b.pl .l610_0
    movi v1.2d, #0xffffffffffffffff
    frintz d2, d0
    mov x8, #-9223372036854775808
    fmov d4, #1.00000000
    fmov d5, #0.50000000
    fneg v1.2d, v1.2d
    fabd d3, d0, d2
    bif v4.16b, v0.16b, v1.16b
    fcmp d3, d5
    fmov d3, x8
    fcsel d3, d3, d4, lt
    fadd d2, d2, d3
    bit v0.16b, v2.16b, v1.16b
.l610_0:
    fcvtzs x0, d0
    ret

llround:
    fabs d1, d0
    mov x8, #4841369599423283200
    fmov d2, x8
    fcmp d1, d2
    b.pl .l611_0
    movi v1.2d, #0xffffffffffffffff
    frintz d2, d0
    mov x8, #-9223372036854775808
    fmov d4, #1.00000000
    fmov d5, #0.50000000
    fneg v1.2d, v1.2d
    fabd d3, d0, d2
    bif v4.16b, v0.16b, v1.16b
    fcmp d3, d5
    fmov d3, x8
    fcsel d3, d3, d4, lt
    fadd d2, d2, d3
    bit v0.16b, v2.16b, v1.16b
.l611_0:
    fcvtzs x0, d0
    ret

llroundf:
    fcvt d0, s0
    mov x8, #4841369599423283200
    fmov d2, x8
    fabs d1, d0
    fcmp d1, d2
    b.pl .l612_0
    movi v1.2d, #0xffffffffffffffff
    frintz d2, d0
    mov x8, #-9223372036854775808
    fmov d4, #1.00000000
    fmov d5, #0.50000000
    fneg v1.2d, v1.2d
    fabd d3, d0, d2
    bif v4.16b, v0.16b, v1.16b
    fcmp d3, d5
    fmov d3, x8
    fcsel d3, d3, d4, lt
    fadd d2, d2, d3
    bit v0.16b, v2.16b, v1.16b
.l612_0:
    fcvtzs x0, d0
    ret

lrintf:
    str x30, [sp, #-16]!
    fcvt d0, s0
    bl rint
    fcvtzs x0, d0
    ldr x30, [sp], #16
    ret

llrint:
    str x30, [sp, #-16]!
    bl rint
    fcvtzs x0, d0
    ldr x30, [sp], #16
    ret

llrintf:
    str x30, [sp, #-16]!
    fcvt d0, s0
    bl rint
    fcvtzs x0, d0
    ldr x30, [sp], #16
    ret

__powidf2:
    fmov d1, #1.00000000
    cmp w0, #0
    cneg w8, w0, mi
    tst w8, #0x1
    fcsel d2, d1, d0, eq
    cmp w8, #2
    b.lo .l617_0
.l617_1:
    fmul d0, d0, d0
    tst w8, #0x2
    lsr w9, w8, #1
    fcsel d3, d1, d0, eq
    cmp w8, #3
    mov w8, w9
    fmul d2, d2, d3
    b.hi .l617_1
.l617_0:
    fdiv d0, d1, d2
    cmp w0, #0
    fcsel d0, d0, d2, lt
    ret

__powisf2:
    fmov s1, #1.00000000
    cmp w0, #0
    cneg w8, w0, mi
    tst w8, #0x1
    fcsel s2, s1, s0, eq
    cmp w8, #2
    b.lo .l618_0
.l618_1:
    fmul s0, s0, s0
    tst w8, #0x2
    lsr w9, w8, #1
    fcsel s3, s1, s0, eq
    cmp w8, #3
    mov w8, w9
    fmul s2, s2, s3
    b.hi .l618_1
.l618_0:
    fdiv s0, s1, s2
    cmp w0, #0
    fcsel s0, s0, s2, lt
    ret

__lasm_erfc:
    str d10, [sp, #-32]!
    adrp x8, .l619_0
    fmul d5, d0, d0
    adrp x9, __lasm_erfc_steps
    add x9, x9, :lo12:__lasm_erfc_steps
    ldr d1, [x8, :lo12:.l619_0]
    mov w8, #11
    stp d9, d8, [sp, #8]
    fmul d2, d0, d1
    str x30, [sp, #24]
    fsub d3, d2, d0
    fsub d2, d2, d3
    fsub d3, d0, d2
    fmul d4, d2, d2
    fsub d4, d4, d5
    fmul d16, d2, d3
    fmul d7, d3, d3
    movi d2, #0000000000000000
    fadd d17, d4, d16
.l619_1:
    add w10, w8, #1
    ldr d4, [x9, x8, lsl #3]
    sub x8, x8, #1
    mul w10, w10, w10
    cmn x8, #1
    scvtf d3, w10, #2
    fadd d3, d5, d3
    fdiv d3, d4, d3
    fadd d2, d2, d3
    b.ne .l619_1
    fmov d19, #1.00000000
    fmov d6, #0.50000000
    adrp x8, .l619_2
    fmul d21, d5, d1
    ldr d18, [x8, :lo12:.l619_2]
    adrp x8, .l619_3
    fadd d16, d16, d17
    fadd d2, d2, d2
    adrp x10, __lasm_exp_table
    add x10, x10, :lo12:__lasm_exp_table
    fdiv d3, d19, d5
    fmul d20, d0, d6
    fsub d24, d21, d5
    fadd d16, d7, d16
    fdiv d4, d20, d18
    fmul d22, d3, d1
    fmul d25, d5, d3
    fsub d23, d22, d3
    fsub d7, d19, d25
    fsub d22, d22, d23
    fsub d23, d21, d24
    ldr d21, [x8, :lo12:.l619_3]
    adrp x8, .l619_4
    fmul d21, d5, d21
    ldr d17, [x8, :lo12:.l619_4]
    adrp x8, .l619_5
    fsub d24, d5, d23
    fmul d26, d23, d22
    fsub d27, d3, d22
    fadd d21, d21, d6
    fmul d22, d22, d24
    fsub d26, d26, d25
    fmul d23, d23, d27
    fmul d24, d24, d27
    ldr d27, [x8, :lo12:.l619_5]
    fmul d25, d3, d16
    adrp x8, .l619_6
    fadd d22, d22, d26
    frintm d26, d21
    fadd d22, d23, d22
    fmul d23, d4, d1
    fmul d17, d26, d17
    fadd d19, d24, d22
    fsub d22, d23, d4
    fmul d24, d26, d27
    fsub d17, d17, d5
    fsub d19, d7, d19
    fsub d22, d23, d22
    ldr d23, [x8, :lo12:.l619_6]
    fadd d7, d24, d17
    adrp x8, .l619_7
    ldr d29, [x8, :lo12:.l619_7]
    adrp x8, .l619_8
    ldr d31, [x8, :lo12:.l619_8]
    adrp x8, .l619_9
    fsub d19, d19, d25
    fmul d25, d4, d18
    fmul d27, d22, d23
    fsub d28, d7, d17
    fmul d26, d26, d31
    fdiv d19, d19, d5
    fsub d5, d4, d22
    fsub d27, d27, d25
    fmul d22, d22, d29
    fsub d30, d7, d28
    fsub d24, d24, d28
    fsub d16, d26, d16
    fsub d20, d20, d25
    fmul d23, d5, d23
    fmul d5, d5, d29
    fsub d22, d27, d22
    fsub d17, d17, d30
    fadd d22, d23, d22
    fadd d17, d24, d17
    fsub d5, d22, d5
    fadd d16, d16, d17
    ldr d22, [x8, :lo12:.l619_9]
    adrp x8, .l619_10
    ldr d23, [x8, :lo12:.l619_10]
    adrp x8, .l619_11
    ldr d24, [x8, :lo12:.l619_11]
    adrp x8, .l619_12
    fsub d17, d20, d5
    movi d20, #0000000000000000
    fadd d5, d7, d16
    fadd d17, d17, d20
    fmul d20, d4, d22
    fmul d22, d5, d23
    fadd d23, d3, d19
    fsub d7, d7, d5
    fadd d17, d17, d20
    fadd d20, d22, d24
    ldr d24, [x8, :lo12:.l619_12]
    fadd d22, d23, d2
    fsub d3, d3, d23
    adrp x8, .l619_13
    fadd d7, d16, d7
    fdiv d17, d17, d18
    fmul d18, d5, d20
    fsub d20, d22, d23
    fadd d3, d19, d3
    fadd d18, d18, d24
    fsub d24, d20, d22
    fsub d2, d2, d20
    ldr d20, [x8, :lo12:.l619_13]
    adrp x8, .l619_14
    fmul d18, d5, d18
    fadd d23, d23, d24
    fmul d24, d5, d5
    fadd d18, d18, d20
    fadd d2, d2, d23
    fmul d18, d5, d18
    fadd d19, d3, d2
    ldr d2, [x8, :lo12:.l619_14]
    fcvtms w8, d21
    fadd d2, d18, d2
    fadd d18, d22, d19
    and w9, w8, #0x1f
    asr w0, w8, #5
    fadd d20, d4, d17
    add x9, x10, w9, uxtw #4
    fmul d2, d5, d2
    fmul d3, d18, d1
    fsub d22, d22, d18
    fmul d23, d20, d1
    fsub d4, d4, d20
    fadd d2, d2, d6
    fsub d6, d3, d18
    fadd d19, d19, d22
    fsub d25, d23, d20
    fadd d4, d17, d4
    fmul d2, d24, d2
    fsub d6, d3, d6
    fsub d16, d23, d25
    ldp d25, d22, [x9]
    fmul d4, d4, d18
    fadd d3, d7, d2
    fmul d2, d20, d18
    fsub d24, d18, d6
    fmul d26, d25, d1
    fsub d7, d20, d16
    fmul d21, d16, d6
    fadd d23, d5, d3
    fmul d16, d16, d24
    fsub d17, d26, d25
    fsub d21, d21, d2
    fmul d6, d7, d6
    fmul d7, d7, d24
    fmul d27, d23, d1
    fsub d5, d5, d23
    fsub d17, d26, d17
    fadd d6, d6, d21
    fsub d21, d27, d23
    fadd d3, d3, d5
    fadd d6, d16, d6
    fmul d16, d20, d19
    fsub d18, d27, d21
    fmul d3, d3, d25
    fadd d6, d7, d6
    fadd d4, d4, d16
    fmul d7, d23, d25
    fsub d16, d23, d18
    fmul d19, d18, d17
    fadd d4, d4, d6
    fsub d6, d25, d17
    fadd d21, d25, d7
    fsub d19, d19, d7
    fmul d17, d16, d17
    fadd d20, d2, d4
    fmul d18, d18, d6
    fmul d6, d16, d6
    fadd d17, d17, d19
    fmul d19, d20, d1
    fmul d1, d21, d1
    fsub d2, d2, d20
    fadd d5, d18, d17
    fsub d18, d25, d21
    fsub d16, d19, d20
    fsub d17, d1, d21
    fadd d2, d4, d2
    fadd d5, d6, d5
    fmul d6, d23, d22
    fadd d7, d7, d18
    fsub d16, d19, d16
    fsub d17, d1, d17
    fmul d1, d20, d21
    fmul d2, d2, d21
    fadd d5, d22, d5
    fadd d3, d3, d6
    fsub d6, d21, d17
    fmul d19, d16, d17
    fadd d3, d3, d5
    fsub d5, d20, d16
    fsub d18, d19, d1
    fmul d16, d16, d6
    fadd d3, d7, d3
    fmul d7, d5, d17
    fmul d5, d5, d6
    fadd d4, d18, d16
    fmul d3, d20, d3
    fadd d4, d7, d4
    fadd d2, d2, d3
    fmov d3, #6.00000000
    fadd d4, d5, d4
    fcmp d0, d3
    fadd d2, d4, d2
    fadd d8, d1, d2
    b.le .l619_15
    fmov d0, d8
    ldp d9, d8, [sp, #8]
    ldr x30, [sp, #24]
    ldr d10, [sp], #32
    b scalbn
.l619_15:
    fsub d1, d1, d8
    adrp x8, .l619_16
    ldr d3, [x8, :lo12:.l619_16]
    add w8, w0, #1023
    lsl x8, x8, #52
    fmul d0, d0, d3
    fadd d9, d2, d1
    movi d1, #0000000000000000
    fmov d10, x8
    bl __lasm_exp
    fmov d1, #-1.00000000
    ldr x30, [sp, #24]
    fadd d0, d0, d1
    fmov d1, #-2.00000000
    fdiv d0, d1, d0
    fmul d1, d8, d10
    fadd d0, d1, d0
    fmul d1, d9, d10
    ldp d9, d8, [sp, #8]
    fadd d0, d1, d0
    ldr d10, [sp], #32
    ret
    .section .rodata
    .balign 8
.l619_0:
    .xword 0x41a0000002000000
.l619_2:
    .xword 0x400921fb54442d18
.l619_3:
    .xword 0xc0471547652b82fe
.l619_4:
    .xword 0xbf962e42fee00000
.l619_5:
    .xword 0xbd9a39ef35600000
.l619_6:
    .xword 0x400921fb58000000
.l619_7:
    .xword 0x3e5dde9740000000
.l619_8:
    .xword 0xbb993c7673007e5f
.l619_9:
    .xword 0xbca1a62633145c07
.l619_10:
    .xword 0x3f2a01a01a01a01a
.l619_11:
    .xword 0x3f56c16c16c16c17
.l619_12:
    .xword 0x3f81111111111111
.l619_13:
    .xword 0x3fa5555555555555
.l619_14:
    .xword 0x3fc5555555555555
.l619_16:
    .xword 0x402921fb54442d18
    .balign 4

__lasm_erf:
    sub sp, sp, #160
    fnmul d1, d0, d0
    fmov d2, #1.00000000
    mov w8, #3
    mov w9, #1
    add x10, sp, #8
.l620_0:
    scvtf d3, w9
    fdiv d3, d1, d3
    fmul d2, d2, d3
    scvtf d3, w8
    add w8, w8, #2
    fdiv d3, d2, d3
    str d3, [x10, x9, lsl #3]
    add x9, x9, #1
    cmp x9, #19
    b.ne .l620_0
    movi d1, #0000000000000000
    mov w8, #144
    add x9, sp, #8
.l620_1:
    ldr d2, [x9, x8]
    subs x8, x8, #8
    fadd d1, d1, d2
    b.ne .l620_1
    fadd d0, d0, d0
    adrp x8, .l620_2
    ldr d2, [x8, :lo12:.l620_2]
    adrp x8, .l620_3
    ldr d4, [x8, :lo12:.l620_3]
    adrp x8, .l620_4
    fdiv d3, d0, d2
    fmul d5, d3, d4
    fmul d7, d3, d2
    fsub d6, d5, d3
    fsub d0, d0, d7
    fsub d5, d5, d6
    ldr d6, [x8, :lo12:.l620_4]
    adrp x8, .l620_5
    ldr d17, [x8, :lo12:.l620_5]
    adrp x8, .l620_6
    fmul d16, d5, d6
    fsub d18, d3, d5
    fmul d5, d5, d17
    fsub d16, d16, d7
    fmul d6, d18, d6
    fadd d5, d5, d16
    fadd d5, d6, d5
    fmul d6, d18, d17
    fadd d5, d6, d5
    ldr d6, [x8, :lo12:.l620_6]
    fsub d0, d0, d5
    movi d5, #0000000000000000
    fadd d0, d0, d5
    fmul d5, d3, d6
    fadd d0, d0, d5
    fdiv d0, d0, d2
    fadd d2, d3, d0
    fmul d5, d2, d4
    fmul d4, d1, d4
    fsub d3, d3, d2
    fsub d6, d5, d2
    fsub d7, d4, d1
    fadd d0, d0, d3
    fsub d5, d5, d6
    fsub d4, d4, d7
    fmul d6, d2, d1
    fsub d1, d1, d4
    fmul d7, d5, d4
    fsub d16, d2, d5
    fadd d17, d2, d6
    fsub d7, d7, d6
    fmul d5, d5, d1
    fmul d4, d16, d4
    fmul d1, d16, d1
    fadd d5, d7, d5
    fsub d7, d17, d2
    fadd d4, d4, d5
    fsub d5, d17, d7
    fsub d3, d6, d7
    fadd d1, d1, d4
    fsub d2, d2, d5
    fadd d2, d3, d2
    fadd d0, d0, d1
    fadd d1, d2, d0
    fadd d0, d17, d1
    fsub d2, d17, d0
    fadd d1, d1, d2
    add sp, sp, #160
    ret
    .section .rodata
    .balign 8
.l620_2:
    .xword 0x3ffc5bf891b4ef6b
.l620_3:
    .xword 0x41a0000002000000
.l620_4:
    .xword 0x3ffc5bf890000000
.l620_5:
    .xword 0x3e3b4ef6b0000000
.l620_6:
    .xword 0x3c9618f13eb7ca89
    .balign 4

erf:
    sub sp, sp, #32
    fmov d2, d0
    fcmp d0, d0
    str x30, [sp, #16]
    b.vs .l621_0
    fabs d0, d2
    fmov d1, #0.50000000
    fcmp d0, d1
    b.pl .l621_1
    mov x8, #103582791429521408
    fmov d1, x8
    fcmp d0, d1
    b.pl .l621_2
    adrp x8, .l621_3
    ldr d0, [x8, :lo12:.l621_3]
    fmul d2, d2, d0
    b .l621_0
.l621_1:
    fmov d1, #6.00000000
    fcmp d0, d1
    fmov d1, #1.00000000
    b.gt .l621_4
    str q2, [sp]
    bl __lasm_erfc
    fmov d1, #1.00000000
    ldr q2, [sp]
    fsub d1, d1, d0
.l621_4:
    movi v0.2d, #0xffffffffffffffff
    fneg v0.2d, v0.2d
    bsl v0.16b, v1.16b, v2.16b
    b .l621_5
.l621_2:
    fmov d0, d2
    bl __lasm_erf
    fmov d2, d0
.l621_0:
    fmov d0, d2
.l621_5:
    ldr x30, [sp, #16]
    add sp, sp, #32
    ret
    .section .rodata
    .balign 8
.l621_3:
    .xword 0x3ff20dd750429b6d
    .balign 4

erfc:
    str x30, [sp, #-16]!
    fcmp d0, d0
    b.vs .l622_0
    fabs d1, d0
    fmov d2, #0.50000000
    fcmp d1, d2
    b.pl .l622_1
    fneg d0, d0
    bl __lasm_erf
    fmov d2, #1.00000000
    fmov d4, #-1.00000000
    fadd d3, d0, d2
    fadd d4, d3, d4
    fsub d5, d4, d3
    fsub d0, d0, d4
    movi d4, #0000000000000000
    fadd d2, d5, d2
    fadd d1, d1, d4
    fadd d0, d0, d2
    fadd d0, d1, d0
    fadd d1, d3, d0
    b .l622_2
.l622_1:
    adrp x8, .l622_3
    movi d1, #0000000000000000
    ldr d2, [x8, :lo12:.l622_3]
    fcmp d0, d2
    b.le .l622_4
.l622_2:
    fmov d0, d1
    ldr x30, [sp], #16
    ret
.l622_4:
    fcmp d0, #0.0
    b.le .l622_5
    ldr x30, [sp], #16
    b __lasm_erfc
.l622_5:
    fmov d1, #-6.00000000
    fcmp d0, d1
    fmov d1, #2.00000000
    b.mi .l622_2
    fneg d0, d0
    bl __lasm_erfc
    fmov d1, #2.00000000
    fsub d1, d1, d0
    b .l622_2
.l622_0:
    fmov d1, d0
    b .l622_2
    .section .rodata
    .balign 8
.l622_3:
    .xword 0x403b4ccccccccccd
    .balign 4

__lasm_stirling:
    stp d11, d10, [sp, #-48]!
    fmov d11, #1.00000000
    stp d9, d8, [sp, #16]
    fmov d8, d0
    adrp x8, .l623_0
    str x30, [sp, #32]
    fmov d9, d1
    ldr d3, [x8, :lo12:.l623_0]
    adrp x8, .l623_1
    fdiv d0, d11, d0
    ldr d4, [x8, :lo12:.l623_1]
    adrp x8, .l623_2
    fmul d2, d0, d0
    fmul d3, d2, d3
    fmul d0, d0, d2
    fadd d3, d3, d4
    ldr d4, [x8, :lo12:.l623_2]
    adrp x8, .l623_3
    fmul d3, d2, d3
    fadd d3, d3, d4
    ldr d4, [x8, :lo12:.l623_3]
    adrp x8, .l623_4
    fmul d3, d2, d3
    fadd d3, d3, d4
    ldr d4, [x8, :lo12:.l623_4]
    adrp x8, .l623_5
    fmul d3, d2, d3
    fadd d3, d3, d4
    ldr d4, [x8, :lo12:.l623_5]
    adrp x8, .l623_6
    fmul d3, d2, d3
    fadd d3, d3, d4
    ldr d4, [x8, :lo12:.l623_6]
    fmul d3, d2, d3
    fadd d2, d3, d4
    fmul d10, d0, d2
    fmov d0, d8
    bl __lasm_log
    adrp x8, .l623_7
    fmov d6, #12.00000000
    fmov d17, #-0.50000000
    ldr d3, [x8, :lo12:.l623_7]
    adrp x8, .l623_8
    ldr x30, [sp, #32]
    fmul d2, d8, d3
    fmul d5, d8, d6
    fsub d4, d2, d8
    fsub d4, d2, d4
    movi d2, #0000000000000000
    fmul d7, d4, d6
    fsub d16, d8, d4
    fmul d4, d4, d2
    fsub d7, d7, d5
    fadd d4, d4, d7
    fmul d7, d16, d6
    fmul d16, d16, d2
    fmul d6, d9, d6
    fadd d4, d7, d4
    fmul d7, d8, d2
    fadd d4, d16, d4
    fadd d6, d7, d6
    fadd d7, d8, d17
    fadd d6, d6, d4
    fsub d16, d7, d8
    fadd d18, d5, d6
    fsub d19, d7, d16
    fsub d16, d17, d16
    fadd d17, d9, d2
    fdiv d4, d11, d18
    fsub d19, d8, d19
    fsub d5, d5, d18
    fadd d16, d16, d19
    fmul d19, d0, d3
    fadd d16, d17, d16
    fsub d22, d19, d0
    fadd d17, d7, d16
    fsub d19, d19, d22
    fmul d20, d17, d3
    fmul d22, d17, d0
    fsub d7, d7, d17
    fsub d28, d0, d19
    fmul d1, d17, d1
    fsub d23, d20, d17
    fadd d7, d16, d7
    fmul d21, d4, d3
    fmul d3, d18, d3
    fsub d20, d20, d23
    fmul d0, d7, d0
    fsub d24, d21, d4
    fsub d25, d3, d18
    fsub d23, d17, d20
    fadd d0, d0, d1
    fadd d1, d6, d5
    fsub d21, d21, d24
    fsub d3, d3, d25
    fmul d24, d20, d19
    fmul d25, d18, d4
    fmul d19, d23, d19
    fmul d1, d4, d1
    fsub d26, d18, d3
    fmul d27, d3, d21
    fsub d24, d24, d22
    fsub d29, d4, d21
    fsub d5, d11, d25
    fsub d27, d27, d25
    fmul d21, d21, d26
    fadd d16, d19, d24
    fmul d19, d20, d28
    fmul d3, d3, d29
    fmul d20, d23, d28
    fmul d7, d26, d29
    fadd d21, d21, d27
    fadd d16, d19, d16
    fadd d3, d3, d21
    fadd d16, d20, d16
    fadd d3, d7, d3
    fadd d0, d0, d16
    fneg d16, d8
    fsub d3, d5, d3
    fadd d5, d22, d0
    fsub d1, d3, d1
    fsub d3, d5, d8
    fsub d7, d22, d5
    fdiv d1, d1, d18
    fsub d6, d3, d5
    fadd d0, d0, d7
    ldr d7, [x8, :lo12:.l623_8]
    adrp x8, .l623_9
    fsub d17, d3, d6
    fsub d6, d16, d6
    fsub d0, d0, d9
    ldp d9, d8, [sp, #16]
    fsub d5, d5, d17
    fadd d5, d6, d5
    fadd d0, d0, d5
    fadd d5, d3, d0
    fadd d6, d4, d1
    fadd d16, d5, d7
    fsub d3, d3, d5
    fadd d17, d10, d6
    fsub d4, d4, d6
    fsub d18, d16, d5
    fadd d0, d0, d3
    fsub d19, d17, d6
    fadd d1, d1, d4
    fsub d20, d16, d18
    fsub d21, d17, d19
    fadd d1, d1, d2
    fsub d3, d5, d20
    fsub d5, d7, d18
    ldr d7, [x8, :lo12:.l623_9]
    fsub d4, d6, d21
    fsub d6, d10, d19
    fadd d0, d0, d7
    fadd d3, d5, d3
    fadd d4, d6, d4
    fadd d0, d0, d3
    fadd d1, d1, d4
    fadd d2, d16, d0
    fadd d3, d17, d1
    fsub d6, d16, d2
    fadd d4, d3, d2
    fsub d7, d17, d3
    fadd d0, d0, d6
    fsub d5, d4, d2
    fadd d1, d1, d7
    fsub d16, d5, d4
    fsub d3, d3, d5
    fadd d0, d1, d0
    fadd d2, d2, d16
    fadd d2, d3, d2
    fadd d1, d0, d2
    fadd d0, d4, d1
    fsub d2, d4, d0
    fadd d1, d1, d2
    ldp d11, d10, [sp], #48
    ret
    .section .rodata
    .balign 8
.l623_0:
    .xword 0xbf9e4286cb0f5398
.l623_1:
    .xword 0x3f7a41a41a41a41a
.l623_2:
    .xword 0xbf5f6ab0d9993c7d
.l623_3:
    .xword 0x3f4b951e2b18ff23
.l623_4:
    .xword 0xbf43813813813814
.l623_5:
    .xword 0x3f4a01a01a01a01a
.l623_6:
    .xword 0xbf66c16c16c16c17
.l623_7:
    .xword 0x41a0000002000000
.l623_8:
    .xword 0x3fed67f1c864beb5
.l623_9:
    .xword 0xbc865b5a1b7ff5df
    .balign 4

tgamma:
    str d12, [sp, #-80]!
    stp d9, d8, [sp, #32]
    fmov d8, d0
    mov x8, #9218868437227405312
    fmov d0, x8
    stp d11, d10, [sp, #16]
    stp x30, x21, [sp, #48]
    stp x20, x19, [sp, #64]
    fcmp d8, d0
    fmov d0, d8
    b.eq .l624_0
    b.vs .l624_0
    fabs d0, d8
    mov x8, #4363988038922010624
    fmov d1, x8
    fcmp d0, d1
    b.pl .l624_1
    fmov d0, #1.00000000
    fdiv d0, d0, d8
    b .l624_0
.l624_1:
    fmov d0, #25.00000000
    fcmp d8, d0
    b.pl .l624_2
    frintm d0, d8
    fcmp d0, d8
    b.ne .l624_2
    fcmp d8, #0.0
    b.pl .l624_3
    mov x8, #9221120237041090560
    b .l624_4
.l624_2:
    adrp x8, .l624_5
    ldr d0, [x8, :lo12:.l624_5]
    fcmp d8, d0
    b.le .l624_6
    mov x8, #9218868437227405312
.l624_4:
    fmov d0, x8
.l624_0:
    ldp x20, x19, [sp, #64]
    ldp x30, x21, [sp, #48]
    ldp d9, d8, [sp, #32]
    ldp d11, d10, [sp, #16]
    ldr d12, [sp], #80
    ret
.l624_6:
    mov x8, #-4582694095826190336
    fmov d0, x8
    fcmp d8, d0
    b.pl .l624_7
    fmov d0, d8
    bl rint
    fmov d9, d0
    fabd d0, d8, d0
    fmov d1, #0.25000000
    fsub d8, d8, d9
    fcmp d0, d1
    b.le .l624_8
    fmov d1, #0.50000000
    adrp x8, .l624_9
    adrp x9, .l624_10
    ldr d3, [x9, :lo12:.l624_10]
    fsub d0, d1, d0
    ldr d1, [x8, :lo12:.l624_9]
    adrp x8, .l624_11
    fmul d1, d0, d1
    fsub d2, d1, d0
    fsub d1, d1, d2
    ldr d2, [x8, :lo12:.l624_11]
    adrp x8, .l624_12
    ldr d6, [x8, :lo12:.l624_12]
    adrp x8, .l624_13
    fmul d2, d0, d2
    fsub d4, d0, d1
    fmul d5, d1, d3
    fmul d1, d1, d6
    fsub d5, d5, d2
    fmul d3, d4, d3
    fadd d3, d5, d3
    ldr d5, [x8, :lo12:.l624_13]
    fmul d0, d0, d5
    fsub d1, d3, d1
    fmul d3, d4, d6
    movi d4, #0000000000000000
    fsub d1, d1, d3
    fadd d0, d0, d4
    fadd d1, d0, d1
    fadd d0, d2, d1
    fsub d2, d2, d0
    fadd d1, d1, d2
    bl __lasm_cos
    b .l624_14
.l624_3:
    fmov d1, #2.00000000
    fmov d0, #1.00000000
    fcmp d8, d1
    b.le .l624_0
    movi d2, #0000000000000000
    movi d4, #0000000000000000
    adrp x8, .l624_9
    ldr d3, [x8, :lo12:.l624_9]
    mov w8, #3
.l624_15:
    fmul d5, d0, d3
    fmul d6, d1, d3
    fsub d7, d5, d0
    fsub d16, d6, d1
    fsub d5, d5, d7
    fsub d6, d6, d16
    fmul d7, d0, d1
    fsub d16, d1, d6
    fmul d17, d5, d6
    fsub d18, d0, d5
    fmul d0, d0, d2
    fmul d1, d1, d4
    fsub d17, d17, d7
    fmul d5, d5, d16
    fmul d6, d6, d18
    fmul d16, d18, d16
    fadd d0, d0, d1
    scvtf d1, w8
    add w8, w8, #1
    fadd d5, d17, d5
    fcmp d1, d8
    fadd d5, d6, d5
    fadd d4, d16, d5
    fadd d4, d0, d4
    fadd d0, d7, d4
    fsub d5, d7, d0
    fadd d4, d4, d5
    b.mi .l624_15
    b .l624_0
.l624_7:
    movi d9, #0000000000000000
    movi d1, #0000000000000000
    fmov d0, d8
    fcmp d8, #0.0
    b.pl .l624_16
    fmov d1, #1.00000000
    fmov d2, #-1.00000000
    fneg d3, d8
    fsub d0, d1, d8
    fadd d2, d0, d2
    fsub d4, d2, d0
    fsub d2, d3, d2
    fadd d1, d4, d1
    fadd d1, d2, d1
.l624_16:
    fmov d2, #15.00000000
    fmov d10, #1.00000000
    adrp x19, .l624_9
    fcmp d0, d2
    b.pl .l624_17
    movi d3, #0000000000000000
    fmov d4, #1.00000000
    ldr d5, [x19, :lo12:.l624_9]
.l624_18:
    fmul d6, d10, d5
    fmul d7, d0, d5
    fadd d19, d0, d4
    fsub d16, d6, d10
    fsub d17, d7, d0
    fsub d21, d19, d0
    fsub d6, d6, d16
    fsub d7, d7, d17
    fmul d16, d0, d10
    fsub d17, d0, d7
    fmul d18, d7, d6
    fsub d20, d10, d6
    fsub d18, d18, d16
    fmul d6, d17, d6
    fmul d7, d7, d20
    fmul d17, d17, d20
    fmul d20, d0, d9
    fadd d6, d6, d18
    fsub d18, d19, d21
    fsub d21, d4, d21
    fadd d6, d7, d6
    fmul d7, d1, d10
    fsub d0, d0, d18
    fadd d1, d1, d3
    fadd d6, d17, d6
    fadd d7, d7, d20
    fadd d0, d21, d0
    fadd d6, d7, d6
    fadd d1, d1, d0
    fadd d10, d16, d6
    fadd d0, d19, d1
    fsub d7, d16, d10
    fsub d16, d19, d0
    fcmp d0, d2
    fadd d9, d6, d7
    fadd d1, d1, d16
    b.mi .l624_18
.l624_17:
    bl __lasm_stirling
    adrp x8, .l624_19
    fmov d3, #0.50000000
    adrp x10, __lasm_exp_table
    add x10, x10, :lo12:__lasm_exp_table
    ldr d2, [x8, :lo12:.l624_19]
    adrp x8, .l624_20
    ldr d5, [x8, :lo12:.l624_20]
    adrp x8, .l624_21
    ldr d11, [x19, :lo12:.l624_9]
    fmul d2, d0, d2
    ldr d6, [x8, :lo12:.l624_21]
    adrp x8, .l624_22
    ldr d17, [x8, :lo12:.l624_22]
    adrp x8, .l624_23
    fcmp d8, #0.0
    fadd d2, d2, d3
    frintm d4, d2
    fmul d5, d4, d5
    fadd d0, d0, d5
    fmul d5, d4, d6
    fmul d4, d4, d17
    fadd d6, d5, d0
    fadd d1, d1, d4
    ldr d4, [x8, :lo12:.l624_23]
    adrp x8, .l624_24
    fsub d7, d6, d0
    fsub d16, d6, d7
    fsub d5, d5, d7
    fsub d0, d0, d16
    fadd d0, d5, d0
    ldr d5, [x8, :lo12:.l624_24]
    adrp x8, .l624_25
    fadd d1, d1, d0
    fadd d0, d6, d1
    fmul d4, d0, d4
    fadd d4, d4, d5
    ldr d5, [x8, :lo12:.l624_25]
    adrp x8, .l624_26
    fmul d4, d0, d4
    fadd d4, d4, d5
    ldr d5, [x8, :lo12:.l624_26]
    adrp x8, .l624_27
    fmul d4, d0, d4
    fadd d4, d4, d5
    ldr d5, [x8, :lo12:.l624_27]
    fcvtms w8, d2
    fmul d4, d0, d4
    and w9, w8, #0x1f
    asr w19, w8, #5
    add x9, x10, w9, uxtw #4
    fadd d4, d4, d5
    fsub d5, d6, d0
    fmul d6, d0, d0
    fmul d4, d0, d4
    fadd d1, d1, d5
    fadd d3, d4, d3
    fmul d3, d6, d3
    fadd d5, d1, d3
    ldp d1, d3, [x9]
    fmul d16, d1, d11
    fadd d4, d0, d5
    fsub d18, d16, d1
    fmul d2, d1, d4
    fmul d17, d4, d11
    fsub d0, d0, d4
    fsub d16, d16, d18
    fadd d7, d1, d2
    fsub d19, d17, d4
    fadd d0, d5, d0
    fsub d24, d1, d16
    fdiv d6, d7, d10
    fsub d17, d17, d19
    fmul d19, d10, d11
    fmul d0, d1, d0
    fsub d1, d1, d7
    fsub d20, d4, d17
    fmul d21, d16, d17
    fsub d23, d19, d10
    fmul d17, d24, d17
    fmul d4, d3, d4
    fadd d1, d2, d1
    fsub d21, d21, d2
    fmul d16, d16, d20
    fsub d19, d19, d23
    fadd d0, d4, d0
    fadd d16, d21, d16
    fadd d5, d17, d16
    fmul d16, d24, d20
    fadd d5, d16, d5
    fmul d18, d6, d11
    fmul d21, d10, d6
    fadd d3, d3, d5
    fsub d22, d18, d6
    fadd d0, d0, d3
    fsub d3, d7, d21
    fsub d18, d18, d22
    fsub d22, d10, d19
    fadd d0, d1, d0
    fmul d23, d19, d18
    fsub d17, d6, d18
    fmul d18, d22, d18
    fsub d20, d23, d21
    fmul d5, d22, d17
    fadd d16, d18, d20
    fmul d18, d19, d17
    fadd d4, d18, d16
    fadd d2, d5, d4
    fsub d1, d3, d2
    fadd d0, d0, d1
    fmul d1, d9, d6
    fsub d0, d0, d1
    fdiv d0, d0, d10
    fadd d9, d6, d0
    b.le .l624_28
    fmov d0, d9
    mov w0, w19
    b .l624_29
.l624_8:
    adrp x8, .l624_9
    adrp x9, .l624_10
    ldr d1, [x8, :lo12:.l624_9]
    adrp x8, .l624_11
    ldr d3, [x9, :lo12:.l624_10]
    fmul d1, d0, d1
    fsub d2, d1, d0
    fsub d1, d1, d2
    ldr d2, [x8, :lo12:.l624_11]
    adrp x8, .l624_12
    ldr d6, [x8, :lo12:.l624_12]
    adrp x8, .l624_13
    fmul d2, d0, d2
    fsub d4, d0, d1
    fmul d5, d1, d3
    fmul d1, d1, d6
    fsub d5, d5, d2
    fmul d3, d4, d3
    fadd d3, d5, d3
    ldr d5, [x8, :lo12:.l624_13]
    fmul d0, d0, d5
    fsub d1, d3, d1
    fmul d3, d4, d6
    movi d4, #0000000000000000
    fsub d1, d1, d3
    fadd d0, d0, d4
    fadd d1, d0, d1
    fadd d0, d2, d1
    fsub d2, d2, d0
    fadd d1, d1, d2
    bl __lasm_sin
.l624_14:
    fmov d1, #0.50000000
    fcmp d8, #0.0
    fmul d1, d9, d1
    cset w8, mi
    frintm d2, d1
    fcmp d1, d2
    fneg d1, d0
    cset w9, eq
    eor w8, w8, w9
    cmp w8, #0
    mov x8, #-9223372036854775808
    fcsel d0, d0, d1, ne
    movi d1, #0000000000000000
    fcmp d0, #0.0
    fmov d0, x8
    fcsel d0, d0, d1, mi
    b .l624_0
.l624_28:
    fsub d1, d6, d9
    fadd d12, d0, d1
    fmov d0, d8
    bl rint
    fmov d10, d0
    fabd d0, d8, d0
    adrp x21, .l624_11
    fmov d1, #0.25000000
    adrp x20, .l624_13
    fsub d8, d8, d10
    fcmp d0, d1
    b.le .l624_30
    fmov d1, #0.50000000
    adrp x8, .l624_10
    ldr d3, [x8, :lo12:.l624_10]
    adrp x8, .l624_12
    ldr d6, [x8, :lo12:.l624_12]
    fsub d0, d1, d0
    fmul d1, d0, d11
    fsub d2, d1, d0
    fsub d1, d1, d2
    ldr d2, [x21, :lo12:.l624_11]
    fmul d2, d0, d2
    fsub d4, d0, d1
    fmul d5, d1, d3
    fmul d1, d1, d6
    fsub d5, d5, d2
    fmul d3, d4, d3
    fadd d3, d5, d3
    ldr d5, [x20, :lo12:.l624_13]
    fmul d0, d0, d5
    fsub d1, d3, d1
    fmul d3, d4, d6
    movi d4, #0000000000000000
    fsub d1, d1, d3
    fadd d0, d0, d4
    fadd d1, d0, d1
    fadd d0, d2, d1
    fsub d2, d2, d0
    fadd d1, d1, d2
    bl __lasm_cos
    b .l624_31
.l624_30:
    fmul d1, d0, d11
    adrp x8, .l624_10
    ldr d3, [x8, :lo12:.l624_10]
    adrp x8, .l624_12
    ldr d6, [x8, :lo12:.l624_12]
    fsub d2, d1, d0
    fsub d1, d1, d2
    ldr d2, [x21, :lo12:.l624_11]
    fmul d2, d0, d2
    fsub d4, d0, d1
    fmul d5, d1, d3
    fmul d1, d1, d6
    fsub d5, d5, d2
    fmul d3, d4, d3
    fadd d3, d5, d3
    ldr d5, [x20, :lo12:.l624_13]
    fmul d0, d0, d5
    fsub d1, d3, d1
    fmul d3, d4, d6
    movi d4, #0000000000000000
    fsub d1, d1, d3
    fadd d0, d0, d4
    fadd d1, d0, d1
    fadd d0, d2, d1
    fsub d2, d2, d0
    fadd d1, d1, d2
    bl __lasm_sin
.l624_31:
    fmov d1, #0.50000000
    fcmp d8, #0.0
    neg w0, w19
    fmul d1, d10, d1
    cset w8, mi
    frintm d2, d1
    fcmp d1, d2
    fneg d1, d0
    cset w9, eq
    eor w8, w8, w9
    cmp w8, #0
    fcsel d0, d0, d1, ne
    fmul d1, d9, d11
    fmul d2, d0, d11
    fsub d3, d1, d9
    fsub d4, d2, d0
    fsub d1, d1, d3
    fmul d3, d9, d0
    fsub d2, d2, d4
    fsub d6, d9, d1
    fsub d4, d0, d2
    fmul d5, d1, d2
    fmul d2, d6, d2
    fmul d0, d12, d0
    fsub d5, d5, d3
    fmul d1, d1, d4
    fmul d4, d6, d4
    fadd d1, d5, d1
    movi d5, #0000000000000000
    fadd d1, d2, d1
    fmul d2, d9, d5
    fadd d1, d4, d1
    fadd d0, d2, d0
    ldr d2, [x21, :lo12:.l624_11]
    fadd d0, d0, d1
    fadd d1, d3, d0
    fdiv d4, d2, d1
    fmul d6, d1, d11
    fsub d3, d3, d1
    fsub d16, d6, d1
    fadd d0, d0, d3
    ldr d3, [x20, :lo12:.l624_13]
    fsub d6, d6, d16
    fsub d16, d1, d6
    fmul d5, d4, d11
    fmul d0, d4, d0
    fsub d7, d5, d4
    fsub d5, d5, d7
    fmul d7, d1, d4
    fmul d17, d6, d5
    fsub d18, d4, d5
    fmul d5, d5, d16
    fsub d2, d2, d7
    fsub d17, d17, d7
    fmul d6, d6, d18
    fadd d5, d5, d17
    fadd d5, d6, d5
    fmul d6, d16, d18
    fadd d5, d6, d5
    fsub d2, d2, d5
    fadd d2, d2, d3
    fsub d0, d2, d0
    fdiv d0, d0, d1
    fadd d0, d4, d0
.l624_29:
    ldp x20, x19, [sp, #64]
    ldp x30, x21, [sp, #48]
    ldp d9, d8, [sp, #32]
    ldp d11, d10, [sp, #16]
    ldr d12, [sp], #80
    b scalbn
    .section .rodata
    .balign 8
.l624_5:
    .xword 0x4065800000000000
.l624_9:
    .xword 0x41a0000002000000
.l624_10:
    .xword 0x400921fb58000000
.l624_11:
    .xword 0x400921fb54442d18
.l624_12:
    .xword 0x3e5dde9740000000
.l624_13:
    .xword 0x3ca1a62633145c07
.l624_19:
    .xword 0x40471547652b82fe
.l624_20:
    .xword 0xbf962e42fee00000
.l624_21:
    .xword 0xbd9a39ef35600000
.l624_22:
    .xword 0xbb993c7673007e5f
.l624_23:
    .xword 0x3f2a01a01a01a01a
.l624_24:
    .xword 0x3f56c16c16c16c17
.l624_25:
    .xword 0x3f81111111111111
.l624_26:
    .xword 0x3fa5555555555555
.l624_27:
    .xword 0x3fc5555555555555
    .balign 4

lgamma_r:
    str d12, [sp, #-96]!
    stp d9, d8, [sp, #32]
    fmov d8, d0
    fabs d0, d0
    stp x20, x19, [sp, #80]
    mov x19, x0
    stp d11, d10, [sp, #16]
    stp x30, x23, [sp, #48]
    fcmp d8, #0.0
    stp x22, x21, [sp, #64]
    b.pl .l625_0
    mov w8, #-1
    b .l625_1
.l625_0:
    b.ne .l625_2
    fmov x8, d8
    cmp x8, #0
    mov w8, #-1
    cneg w8, w8, ge
    b .l625_1
.l625_2:
    mov w8, #1
.l625_1:
    mov x9, #9218868437227405312
    str w8, [x19]
    fmov d1, x9
    fcmp d0, d1
    b.mi .l625_3
    b.gt .l625_3
    fmul d11, d8, d8
    b .l625_4
.l625_3:
    mov x8, #4363988038922010624
    fmov d1, x8
    fcmp d0, d1
    b.pl .l625_5
    fcmp d8, #0.0
    b.ne .l625_6
    mov x8, #9218868437227405312
    fmov d11, x8
    b .l625_4
.l625_5:
    mov x8, #4877398396442247168
    fmov d0, x8
    fcmp d8, d0
    b.le .l625_7
    fmov x8, d8
    mov x10, #-4503599627370496
    and x9, x8, #0x7fffffffffffffff
    cmn x8, #1
    sub x8, x8, #1
    add x9, x9, x10
    mov w10, #1023
    lsr x9, x9, #53
    ccmp x9, x10, #2, gt
    mov x9, #4503599627370495
    ccmp x8, x9, #0, hs
    b.hs .l625_8
    movi d1, #0000000000000000
    fmov d0, d8
    bl __lasm_log
    b .l625_9
.l625_7:
    fcmp d8, #0.0
    b.pl .l625_10
    frintm d0, d8
    fcmp d0, d8
    b.ne .l625_11
    mov w8, #1
    fmov d11, x9
    str w8, [x19]
    b .l625_4
.l625_6:
    fmov x8, d8
    mov x9, #-4503599627370496
    and x8, x8, #0x7fffffffffffffff
    add x9, x8, x9
    sub x8, x8, #1
    lsr x9, x9, #53
    cmp x9, #1022
    mov x9, #4503599627370494
    ccmp x8, x9, #0, hi
    b.hi .l625_12
    movi d1, #0000000000000000
    bl __lasm_log
.l625_12:
    fneg d11, d0
    b .l625_4
.l625_8:
    mov x8, #9221120237041090560
    fcmp d8, #0.0
    fmov d0, x8
    mov x8, #-4503599627370496
    fmov d1, x8
    fcsel d0, d0, d8, mi
    fcsel d0, d1, d0, eq
.l625_9:
    fmov d1, #-1.00000000
    fadd d0, d0, d1
    fmul d11, d0, d8
.l625_4:
    fmov d0, d11
    ldp x20, x19, [sp, #80]
    ldp x22, x21, [sp, #64]
    ldp x30, x23, [sp, #48]
    ldp d9, d8, [sp, #32]
    ldp d11, d10, [sp, #16]
    ldr d12, [sp], #96
    ret
.l625_10:
    fmov d0, #1.50000000
    fmov d1, #-2.00000000
    mov x8, #4566650022153682944
    fmov d2, #-1.00000000
    fmov d3, x8
    fcmp d8, d0
    fcsel d1, d2, d1, mi
    fadd d1, d1, d8
    fabs d2, d1
    fcmp d2, d3
    b.pl .l625_13
    adrp x8, .l625_14
    adrp x9, .l625_15
    fcmp d8, d0
    ldr d2, [x8, :lo12:.l625_14]
    ldr d3, [x9, :lo12:.l625_15]
    adrp x8, .l625_16
    ldr d4, [x8, :lo12:.l625_16]
    adrp x8, .l625_17
    adrp x9, .l625_18
    fmul d2, d1, d2
    fmul d3, d1, d3
    fsub d5, d2, d1
    fadd d3, d3, d4
    fsub d4, d2, d5
    fmul d3, d1, d3
    ldr d2, [x8, :lo12:.l625_17]
    adrp x8, .l625_19
    ldr d5, [x9, :lo12:.l625_18]
    adrp x9, .l625_20
    ldr d6, [x8, :lo12:.l625_19]
    fmul d7, d1, d2
    adrp x8, .l625_21
    fmul d16, d4, d5
    fadd d3, d3, d6
    ldr d6, [x8, :lo12:.l625_21]
    fsub d17, d1, d4
    adrp x8, .l625_22
    fmul d4, d4, d6
    ldr d18, [x8, :lo12:.l625_22]
    adrp x8, .l625_23
    fsub d16, d16, d7
    fmul d3, d1, d3
    fmul d5, d17, d5
    fmul d6, d17, d6
    fsub d4, d16, d4
    fadd d3, d3, d18
    ldr d16, [x9, :lo12:.l625_20]
    fadd d4, d5, d4
    fmul d3, d1, d3
    ldr d5, [x8, :lo12:.l625_23]
    fmul d5, d1, d5
    fsub d4, d4, d6
    fmul d6, d1, d1
    fadd d3, d3, d16
    fadd d4, d4, d5
    fmul d3, d6, d3
    fsub d3, d3, d4
    fsub d9, d3, d7
    b.pl .l625_24
    fmov d11, d9
    b .l625_4
.l625_13:
    fmov d12, #15.00000000
    fcmp d8, d12
    b.pl .l625_25
    movi d2, #0000000000000000
    movi d9, #0000000000000000
    adrp x8, .l625_14
    movi d1, #0000000000000000
    fmov d0, d8
    ldr d4, [x8, :lo12:.l625_14]
    fmov d3, #1.00000000
    fmov d10, #1.00000000
.l625_26:
    fmul d5, d10, d4
    fmul d6, d0, d4
    fadd d18, d0, d3
    fsub d7, d5, d10
    fsub d16, d6, d0
    fsub d20, d18, d0
    fsub d5, d5, d7
    fsub d6, d6, d16
    fmul d7, d0, d10
    fsub d16, d0, d6
    fmul d17, d6, d5
    fsub d19, d10, d5
    fsub d17, d17, d7
    fmul d5, d5, d16
    fmul d6, d6, d19
    fmul d16, d16, d19
    fmul d19, d0, d9
    fadd d5, d5, d17
    fsub d17, d18, d20
    fsub d20, d3, d20
    fadd d5, d6, d5
    fmul d6, d1, d10
    fsub d0, d0, d17
    fadd d1, d1, d2
    fadd d5, d16, d5
    fadd d6, d6, d19
    fadd d0, d20, d0
    fadd d5, d6, d5
    fadd d1, d1, d0
    fadd d10, d7, d5
    fadd d0, d18, d1
    fsub d6, d7, d10
    fsub d7, d18, d0
    fcmp d0, d12
    fadd d9, d5, d6
    fadd d1, d1, d7
    b.mi .l625_26
    b .l625_27
.l625_11:
    fmov d0, d8
    bl rint
    fmov d9, d0
    fabd d0, d8, d0
    adrp x23, .l625_28
    fmov d1, #0.25000000
    adrp x22, .l625_29
    adrp x21, .l625_30
    adrp x20, .l625_31
    fsub d10, d8, d9
    fcmp d0, d1
    b.le .l625_32
    fmov d1, #0.50000000
    adrp x8, .l625_14
    ldr d3, [x22, :lo12:.l625_29]
    ldr d6, [x21, :lo12:.l625_30]
    fsub d0, d1, d0
    ldr d1, [x8, :lo12:.l625_14]
    fmul d1, d0, d1
    fsub d2, d1, d0
    fsub d1, d1, d2
    ldr d2, [x23, :lo12:.l625_28]
    fmul d2, d0, d2
    fsub d4, d0, d1
    fmul d5, d1, d3
    fmul d1, d1, d6
    fsub d5, d5, d2
    fmul d3, d4, d3
    fadd d3, d5, d3
    ldr d5, [x20, :lo12:.l625_31]
    fmul d0, d0, d5
    fsub d1, d3, d1
    fmul d3, d4, d6
    movi d4, #0000000000000000
    fsub d1, d1, d3
    fadd d0, d0, d4
    fadd d1, d0, d1
    fadd d0, d2, d1
    fsub d2, d2, d0
    fadd d1, d1, d2
    bl __lasm_cos
    b .l625_33
.l625_24:
    movi d11, #0000000000000000
    fcmp d1, #0.0
    b.eq .l625_4
    fmov d4, #1.00000000
    fmov d5, #-1.00000000
    fnmul d2, d1, d2
    fadd d0, d1, d4
    fsub d2, d2, d9
    fadd d5, d0, d5
    fadd d8, d3, d2
    fsub d6, d5, d0
    fsub d1, d1, d5
    fadd d4, d6, d4
    fadd d1, d1, d4
    bl __lasm_log
    fadd d2, d9, d0
    fadd d1, d8, d1
    fsub d3, d2, d9
    fsub d4, d2, d3
    fsub d0, d0, d3
    fsub d4, d9, d4
    b .l625_34
.l625_25:
    movi d1, #0000000000000000
    movi d9, #0000000000000000
    fmov d10, #1.00000000
    fmov d0, d8
.l625_27:
    bl __lasm_stirling
    fmov d11, d0
    fcmp d8, d12
    b.ge .l625_4
    fmov d8, d1
    fmov d0, d10
    fmov d1, d9
    bl __lasm_log
    fsub d2, d11, d0
    fneg d0, d0
    fsub d1, d8, d1
    fsub d3, d2, d11
    fsub d4, d2, d3
    fsub d0, d0, d3
    fsub d4, d11, d4
.l625_34:
    fadd d0, d0, d4
    fadd d0, d1, d0
    fadd d11, d2, d0
    b .l625_4
.l625_32:
    adrp x8, .l625_14
    ldr d3, [x22, :lo12:.l625_29]
    ldr d6, [x21, :lo12:.l625_30]
    ldr d1, [x8, :lo12:.l625_14]
    fmul d1, d0, d1
    fsub d2, d1, d0
    fsub d1, d1, d2
    ldr d2, [x23, :lo12:.l625_28]
    fmul d2, d0, d2
    fsub d4, d0, d1
    fmul d5, d1, d3
    fmul d1, d1, d6
    fsub d5, d5, d2
    fmul d3, d4, d3
    fadd d3, d5, d3
    ldr d5, [x20, :lo12:.l625_31]
    fmul d0, d0, d5
    fsub d1, d3, d1
    fmul d3, d4, d6
    movi d4, #0000000000000000
    fsub d1, d1, d3
    fadd d0, d0, d4
    fadd d1, d0, d1
    fadd d0, d2, d1
    fsub d2, d2, d0
    fadd d1, d1, d2
    bl __lasm_sin
.l625_33:
    fmov d2, d0
    fmov d0, #0.50000000
    fmov d3, #1.00000000
    fcmp d10, #0.0
    fmov d5, #-1.00000000
    fmul d1, d9, d0
    fsub d0, d3, d8
    cset w8, mi
    frintm d4, d1
    fcmp d1, d4
    fadd d4, d0, d5
    fneg d1, d2
    fneg d5, d8
    cset w9, eq
    eor w8, w8, w9
    fsub d6, d4, d0
    cmp w8, #0
    fsub d5, d5, d4
    fmov d4, #15.00000000
    fcsel d1, d2, d1, ne
    mov w8, #-1
    fadd d6, d6, d3
    fcmp d1, #0.0
    fadd d1, d5, d6
    movi d5, #0000000000000000
    csinc w8, w8, wzr, mi
    fcmp d0, d4
    str w8, [x19]
    b.pl .l625_35
    movi d16, #0000000000000000
    adrp x8, .l625_14
    fmov d6, #1.00000000
    ldr d7, [x8, :lo12:.l625_14]
.l625_36:
    fmul d17, d3, d7
    fmul d18, d0, d7
    fadd d22, d0, d6
    fmul d16, d0, d16
    fsub d19, d17, d3
    fsub d20, d18, d0
    fsub d24, d22, d0
    fsub d17, d17, d19
    fsub d18, d18, d20
    fmul d19, d0, d3
    fsub d20, d0, d18
    fmul d21, d18, d17
    fsub d23, d3, d17
    fmul d3, d1, d3
    fadd d1, d1, d5
    fsub d21, d21, d19
    fmul d17, d17, d20
    fmul d18, d18, d23
    fmul d20, d20, d23
    fadd d3, d3, d16
    fadd d17, d17, d21
    fsub d21, d24, d22
    fadd d17, d18, d17
    fsub d18, d6, d24
    fadd d0, d0, d21
    fadd d17, d20, d17
    fadd d0, d18, d0
    fadd d16, d3, d17
    fadd d1, d1, d0
    fadd d3, d19, d16
    fadd d0, d22, d1
    fsub d17, d19, d3
    fsub d18, d22, d0
    fcmp d0, d4
    fadd d16, d16, d17
    fadd d1, d1, d18
    b.mi .l625_36
    ldr d4, [x23, :lo12:.l625_28]
    fmul d5, d16, d4
.l625_35:
    adrp x8, .l625_14
    ldr d16, [x22, :lo12:.l625_29]
    ldr d19, [x21, :lo12:.l625_30]
    ldr d4, [x8, :lo12:.l625_14]
    fabs d2, d2
    mov x8, #-9223372036854775808
    fmul d6, d3, d4
    fsub d7, d6, d3
    fsub d6, d6, d7
    ldr d7, [x23, :lo12:.l625_28]
    fmul d7, d3, d7
    fsub d17, d3, d6
    fmul d18, d6, d16
    fmul d6, d6, d19
    fsub d18, d18, d7
    fmul d16, d17, d16
    fadd d16, d18, d16
    ldr d18, [x20, :lo12:.l625_31]
    fmul d3, d3, d18
    fsub d6, d16, d6
    fmul d16, d17, d19
    fadd d3, d3, d5
    fsub d6, d6, d16
    fadd d3, d3, d6
    fadd d5, d7, d3
    fdiv d6, d5, d2
    fsub d7, d7, d5
    fadd d3, d3, d7
    fmul d16, d6, d4
    fmul d4, d2, d4
    fsub d17, d16, d6
    fsub d18, d4, d2
    fsub d16, d16, d17
    fsub d4, d4, d18
    fmul d17, d2, d6
    fsub d18, d2, d4
    fmul d19, d4, d16
    fsub d20, d6, d16
    fsub d5, d5, d17
    fsub d19, d19, d17
    fmul d16, d18, d16
    fmul d4, d4, d20
    fadd d16, d16, d19
    fadd d4, d4, d16
    fmul d16, d18, d20
    fadd d4, d16, d4
    fsub d4, d5, d4
    fmov d5, x8
    fadd d3, d3, d4
    fmul d4, d6, d5
    fadd d3, d3, d4
    fdiv d2, d3, d2
    fadd d8, d6, d2
    fsub d3, d6, d8
    fadd d9, d2, d3
    bl __lasm_stirling
    fmov d10, d0
    fmov d11, d1
    fmov d0, d8
    fmov d1, d9
    bl __lasm_log
    fsub d3, d0, d10
    fneg d2, d10
    fsub d1, d1, d11
    fsub d4, d3, d0
    fsub d5, d3, d4
    fsub d2, d2, d4
    fsub d0, d0, d5
    fadd d0, d2, d0
    fadd d0, d1, d0
    fadd d11, d3, d0
    b .l625_4
    .section .rodata
    .balign 8
.l625_14:
    .xword 0x41a0000002000000
.l625_15:
    .xword 0x3fc5b40cb100c306
.l625_16:
    .xword 0xbfca8b9c17aa6149
.l625_17:
    .xword 0x3fe2788cfc6fb619
.l625_18:
    .xword 0x3fe2788d00000000
.l625_19:
    .xword 0x3fd151322ac7d848
.l625_20:
    .xword 0x3fea51a6625307d3
.l625_21:
    .xword 0x3e3c824f38000000
.l625_22:
    .xword 0xbfd9a4d55beab2d7
.l625_23:
    .xword 0xbc56cb90701fbfab
.l625_28:
    .xword 0x400921fb54442d18
.l625_29:
    .xword 0x400921fb58000000
.l625_30:
    .xword 0x3e5dde9740000000
.l625_31:
    .xword 0x3ca1a62633145c07
    .balign 4

lgamma:
    adrp x0, signgam
    add x0, x0, :lo12:signgam
    b lgamma_r

__lasm_bessel:
    sub sp, sp, #96
    fmov d1, #25.00000000
    stp d9, d8, [sp, #56]
    fmov d8, d0
    stp x20, x19, [sp, #80]
    mov w20, w1
    mov w19, w0
    str d14, [sp, #16]
    fcmp d0, d1
    stp d13, d12, [sp, #24]
    stp d11, d10, [sp, #40]
    str x30, [sp, #72]
    b.pl .l627_0
    fmov d0, #0.50000000
    adrp x8, .l627_1
    cmp w19, #0
    ldr d10, [x8, :lo12:.l627_1]
    movi d18, #0000000000000000
    movi d13, #0000000000000000
    movi d11, #0000000000000000
    movi d17, #0000000000000000
    mov x9, #4111786459789262848
    fmul d0, d8, d0
    mov w8, #2
    fmul d1, d0, d10
    fsub d2, d1, d0
    fsub d2, d1, d2
    fmul d1, d0, d0
    fsub d5, d0, d2
    fmul d3, d2, d2
    fmul d4, d1, d10
    fsub d3, d3, d1
    fmul d6, d2, d5
    fsub d7, d4, d1
    fmov d2, #1.00000000
    fadd d16, d3, d6
    movi d3, #0000000000000000
    fsub d4, d4, d7
    fmul d7, d5, d5
    fcsel d19, d2, d0, eq
    fadd d6, d6, d16
    fcsel d12, d3, d0, eq
    fsub d5, d1, d4
    movi d16, #0000000000000000
    fmov d9, d19
    fadd d6, d7, d6
    fmov d7, x9
    mov x9, #-9223372036854775808
.l627_2:
    sub w10, w8, #1
    scvtf d20, w10
    fdiv d21, d2, d20
    fmul d23, d20, d10
    fsub d25, d23, d20
    fsub d23, d23, d25
    fsub d25, d20, d23
    fmul d22, d21, d10
    fsub d24, d22, d21
    fsub d22, d22, d24
    fmul d24, d21, d20
    fmul d26, d23, d22
    fsub d27, d21, d22
    fmul d22, d22, d25
    fsub d26, d26, d24
    fmul d23, d23, d27
    fadd d22, d22, d26
    fadd d22, d23, d22
    fmul d23, d25, d27
    fadd d22, d23, d22
    fsub d23, d2, d24
    fsub d22, d23, d22
    fmul d23, d21, d3
    fsub d22, d22, d23
    fdiv d22, d22, d20
    fadd d23, d21, d22
    fadd d24, d16, d23
    fsub d21, d21, d23
    fsub d25, d24, d16
    fadd d21, d22, d21
    fsub d26, d24, d25
    fsub d22, d23, d25
    fadd d17, d17, d21
    fsub d16, d16, d26
    fadd d16, d22, d16
    fadd d17, d17, d16
    fadd d16, d24, d17
    fsub d21, d24, d16
    fadd d17, d17, d21
    fmov d21, d16
    fmov d22, d17
    cbz w19, .l627_3
    scvtf d21, w8
    fdiv d22, d2, d21
    fmul d24, d21, d10
    fsub d26, d24, d21
    fsub d24, d24, d26
    fsub d26, d21, d24
    fmul d23, d22, d10
    fsub d25, d23, d22
    fsub d23, d23, d25
    fmul d25, d22, d21
    fmul d27, d24, d23
    fsub d28, d22, d23
    fmul d23, d23, d26
    fsub d27, d27, d25
    fmul d24, d24, d28
    fadd d23, d23, d27
    fadd d23, d24, d23
    fmul d24, d26, d28
    fadd d23, d24, d23
    fsub d24, d2, d25
    fmov d25, x9
    fsub d23, d24, d23
    fmul d24, d22, d25
    fadd d23, d23, d24
    fadd d24, d16, d16
    fdiv d21, d23, d21
    fsub d23, d24, d16
    fsub d25, d24, d23
    fsub d23, d16, d23
    fsub d25, d16, d25
    fadd d23, d23, d25
    fadd d25, d17, d17
    fadd d23, d25, d23
    fadd d25, d24, d23
    fadd d26, d22, d21
    fsub d24, d24, d25
    fadd d27, d26, d25
    fsub d22, d22, d26
    fadd d23, d23, d24
    fsub d28, d27, d25
    fadd d21, d21, d22
    fsub d29, d27, d28
    fsub d24, d26, d28
    fadd d21, d21, d23
    fsub d22, d25, d29
    fadd d22, d24, d22
    fadd d22, d21, d22
    fadd d21, d27, d22
    fsub d23, d27, d21
    fadd d22, d22, d23
.l627_3:
    fmul d23, d19, d10
    fmul d18, d1, d18
    add w10, w10, w19
    fsub d24, d23, d19
    fsub d23, d23, d24
    fmul d24, d1, d19
    fmul d25, d4, d23
    fsub d26, d19, d23
    fmul d23, d5, d23
    fmul d19, d6, d19
    fsub d25, d25, d24
    fadd d18, d19, d18
    scvtf d19, w10
    fadd d23, d23, d25
    fmul d25, d4, d26
    fmul d26, d5, d26
    fnmul d19, d20, d19
    fadd d23, d25, d23
    fadd d23, d26, d23
    fmul d26, d19, d10
    fadd d18, d18, d23
    fsub d28, d26, d19
    fadd d23, d24, d18
    fsub d26, d26, d28
    fdiv d20, d23, d19
    fsub d28, d19, d26
    fsub d24, d24, d23
    fadd d18, d18, d24
    fmul d25, d20, d10
    fsub d27, d25, d20
    fsub d25, d25, d27
    fmul d27, d19, d20
    fmul d29, d26, d25
    fsub d30, d20, d25
    fmul d25, d28, d25
    fsub d23, d23, d27
    fsub d29, d29, d27
    fmul d26, d26, d30
    fadd d25, d25, d29
    fadd d25, d26, d25
    fmul d26, d28, d30
    fadd d25, d26, d25
    fsub d23, d23, d25
    fadd d18, d18, d23
    fmul d23, d20, d3
    fsub d18, d18, d23
    fdiv d18, d18, d19
    fadd d19, d20, d18
    fsub d20, d20, d19
    fadd d18, d18, d20
    cbz w20, .l627_4
    fmul d20, d19, d10
    fmul d23, d21, d10
    fmul d22, d19, d22
    fsub d24, d20, d19
    fsub d25, d23, d21
    fsub d20, d20, d24
    fsub d23, d23, d25
    fmul d24, d19, d21
    fsub d25, d21, d23
    fmul d26, d20, d23
    fsub d27, d19, d20
    fmul d21, d18, d21
    fsub d26, d26, d24
    fmul d20, d20, d25
    fmul d23, d27, d23
    fmul d25, d27, d25
    fadd d21, d21, d22
    fadd d20, d26, d20
    fadd d20, d23, d20
    fadd d20, d25, d20
    fadd d20, d21, d20
    fadd d21, d24, d20
    fadd d22, d12, d21
    fsub d24, d24, d21
    fsub d23, d22, d12
    fadd d20, d20, d24
    fsub d25, d22, d23
    fsub d21, d21, d23
    fadd d20, d11, d20
    fsub d24, d12, d25
    fadd d21, d21, d24
    fadd d20, d20, d21
    fadd d12, d22, d20
    fsub d21, d22, d12
    fadd d11, d20, d21
.l627_4:
    fadd d20, d9, d19
    fsub d21, d20, d9
    fsub d22, d20, d21
    fsub d21, d19, d21
    fsub d22, d9, d22
    fadd d21, d21, d22
    fadd d22, d13, d18
    fadd d21, d22, d21
    fabs d22, d19
    fadd d9, d20, d21
    fcmp d22, d7
    fsub d20, d20, d9
    fadd d13, d21, d20
    b.mi .l627_5
    cmp w8, #90
    add w8, w8, #1
    b.ne .l627_2
.l627_5:
    cbz w20, .l627_6
    movi d1, #0000000000000000
    movi d14, #0000000000000000
    bl __lasm_log
    adrp x8, .l627_7
    ldr d2, [x8, :lo12:.l627_7]
    adrp x8, .l627_8
    fadd d3, d0, d2
    fsub d4, d3, d0
    fsub d5, d3, d4
    fsub d2, d2, d4
    ldr d4, [x8, :lo12:.l627_8]
    fadd d1, d1, d4
    fsub d0, d0, d5
    fadd d0, d2, d0
    fmul d2, d9, d10
    fadd d0, d1, d0
    fsub d5, d2, d9
    fadd d1, d3, d0
    fsub d2, d2, d5
    fmul d4, d1, d10
    fmul d5, d9, d1
    fsub d3, d3, d1
    fsub d16, d9, d2
    fsub d6, d4, d1
    fadd d0, d0, d3
    fsub d4, d4, d6
    fmul d0, d9, d0
    fsub d6, d1, d4
    fmul d7, d2, d4
    fmul d3, d16, d4
    fmul d1, d13, d1
    fsub d7, d7, d5
    fmul d2, d2, d6
    fmul d4, d16, d6
    fadd d0, d1, d0
    fadd d2, d7, d2
    fadd d2, d3, d2
    fadd d2, d4, d2
    fadd d0, d0, d2
    fadd d1, d5, d0
    fsub d2, d5, d1
    fadd d0, d0, d2
    cbz w19, .l627_9
    fmov d2, #1.00000000
    fmul d5, d8, d10
    fmov d16, #0.50000000
    fdiv d3, d2, d8
    fsub d7, d5, d8
    fsub d5, d5, d7
    fsub d17, d8, d5
    fmul d4, d3, d10
    fmul d7, d3, d8
    fsub d6, d4, d3
    fsub d2, d2, d7
    fsub d4, d4, d6
    fmul d6, d12, d16
    fmul d18, d5, d4
    fmul d19, d6, d10
    fsub d20, d3, d4
    fmul d4, d4, d17
    fsub d18, d18, d7
    fsub d21, d19, d6
    fmul d5, d5, d20
    fadd d4, d4, d18
    fsub d18, d19, d21
    fadd d4, d5, d4
    fmul d5, d17, d20
    fadd d17, d6, d6
    fadd d19, d18, d18
    fadd d4, d5, d4
    fsub d5, d6, d18
    fmul d18, d18, d14
    fsub d7, d19, d17
    fsub d2, d2, d4
    fmul d4, d3, d14
    fadd d7, d18, d7
    fadd d18, d5, d5
    fmul d5, d5, d14
    fsub d2, d2, d4
    fadd d4, d18, d7
    fdiv d2, d2, d8
    fadd d4, d5, d4
    fsub d5, d12, d17
    fsub d4, d5, d4
    fmul d5, d6, d14
    fadd d4, d11, d4
    fsub d4, d4, d5
    fmul d4, d4, d16
    fadd d5, d6, d4
    fadd d7, d3, d2
    fsub d6, d6, d5
    fadd d16, d7, d5
    fsub d3, d3, d7
    fadd d4, d4, d6
    fsub d17, d16, d5
    fadd d2, d2, d3
    fsub d18, d16, d17
    fadd d2, d2, d4
    fsub d3, d5, d18
    fsub d5, d7, d17
    fadd d3, d5, d3
    fadd d2, d2, d3
    fadd d12, d16, d2
    fsub d3, d16, d12
    fadd d11, d2, d3
.l627_9:
    fsub d2, d1, d12
    fneg d4, d12
    adrp x8, .l627_10
    fsub d0, d0, d11
    fsub d3, d2, d1
    fsub d5, d2, d3
    fsub d3, d4, d3
    fsub d1, d1, d5
    fadd d1, d3, d1
    ldr d3, [x8, :lo12:.l627_10]
    adrp x8, .l627_11
    fadd d0, d0, d1
    fadd d1, d2, d0
    fdiv d4, d1, d3
    fsub d2, d2, d1
    fadd d0, d0, d2
    fmul d5, d4, d10
    fmul d7, d4, d3
    fsub d6, d5, d4
    fsub d1, d1, d7
    fsub d5, d5, d6
    ldr d6, [x8, :lo12:.l627_11]
    adrp x8, .l627_12
    ldr d17, [x8, :lo12:.l627_12]
    adrp x8, .l627_13
    ldr d2, [x8, :lo12:.l627_13]
    fmul d16, d5, d6
    fsub d18, d4, d5
    fmul d5, d5, d17
    fsub d16, d16, d7
    fmul d6, d18, d6
    fsub d5, d16, d5
    fadd d5, d6, d5
    fmul d6, d18, d17
    fsub d5, d5, d6
    fsub d1, d1, d5
    fadd d0, d0, d1
    fmul d1, d4, d2
    fadd d0, d0, d1
    fdiv d0, d0, d3
    fadd d9, d4, d0
    b .l627_6
.l627_0:
    mov x8, #4877398396442247168
    fmov d0, x8
    fcmp d8, d0
    b.pl .l627_14
    lsl w8, w19, #2
    movi d9, #0000000000000000
    mov x10, #4336966441157787648
    fmov d1, #1.00000000
    fmov d10, #1.00000000
    fmov d2, x10
    scvtf d0, w8
    mov w8, #1
    mov w9, #8
    mov x10, #-9223372036854775808
    mov w11, #1
.l627_15:
    scvtf d3, w8
    scvtf d4, w9
    fmov d5, d1
    fmul d3, d3, d3
    fsub d3, d0, d3
    fmul d1, d1, d3
    fmul d3, d4, d8
    fdiv d1, d1, d3
    fabs d3, d5
    fabs d4, d1
    fcmp d4, d3
    fccmp d4, d2, #8, le
    b.mi .l627_16
    fneg d3, d1
    tst w11, #0x2
    fmov d4, x10
    add w8, w8, #2
    add w9, w9, #8
    fcsel d3, d1, d3, eq
    tst w11, #0x1
    add w11, w11, #1
    fcsel d5, d3, d4, eq
    fcsel d3, d4, d3, eq
    cmp w11, #60
    fadd d10, d10, d5
    fadd d9, d9, d3
    b.ne .l627_15
    b .l627_16
.l627_14:
    movi d9, #0000000000000000
    fmov d10, #1.00000000
.l627_16:
    fmov d0, d8
    add x0, sp, #8
    mov x1, sp
    bl sincos
    cbz w19, .l627_17
    ldp d1, d0, [sp]
    fadd d2, d0, d1
    fsub d0, d0, d1
    fneg d1, d2
    b .l627_18
.l627_17:
    ldp d1, d2, [sp]
    fadd d0, d1, d2
    fsub d1, d2, d1
.l627_18:
    fmul d2, d10, d0
    fmul d3, d9, d1
    cmp w20, #0
    fmul d1, d10, d1
    fmul d0, d9, d0
    adrp x8, .l627_19
    fsub d2, d2, d3
    fadd d0, d0, d1
    ldr d1, [x8, :lo12:.l627_19]
    fcsel d0, d2, d0, eq
    fmul d9, d0, d1
    fmov d0, d8
    bl sqrt
    fdiv d9, d9, d0
.l627_6:
    fmov d0, d9
    ldp x20, x19, [sp, #80]
    ldp d9, d8, [sp, #56]
    ldr x30, [sp, #72]
    ldp d11, d10, [sp, #40]
    ldr d14, [sp, #16]
    ldp d13, d12, [sp, #24]
    add sp, sp, #96
    ret
    .section .rodata
.l627_1:
    .xword 0x41a0000002000000
.l627_7:
    .xword 0x3fe2788cfc6fb619
.l627_8:
    .xword 0xbc56cb90701fbfab
.l627_10:
    .xword 0x3ff921fb54442d18
.l627_11:
    .xword 0x3ff921fb58000000
.l627_12:
    .xword 0x3e4dde9740000000
.l627_13:
    .xword 0xbc91a62633145c07
    .balign 8
.l627_19:
    .xword 0x3fe20dd750429b6d
    .balign 4

j0:
    fabs d1, d0
    mov x8, #9218868437227405312
    fmov d2, x8
    fcmp d1, d2
    b.pl .l628_0
    fmov d0, d1
    mov w0, wzr
    mov w1, wzr
    b __lasm_bessel
.l628_0:
    movi d1, #0000000000000000
    fcmp d0, d0
    fcsel d0, d1, d0, vc
    ret

j1:
    fmov d2, d0
    fabs d0, d0
    mov x8, #9218868437227405312
    fmov d1, x8
    fcmp d0, d1
    b.pl .l629_0
    mov x8, #4485585228861014016
    fmov d1, x8
    fcmp d0, d1
    b.pl .l629_1
    fmov d0, #0.50000000
    fmul d2, d2, d0
    b .l629_2
.l629_0:
    fcmp d2, d2
    b.vs .l629_2
    movi v0.2d, #0xffffffffffffffff
    movi d1, #0000000000000000
    fneg v0.2d, v0.2d
    bsl v0.16b, v1.16b, v2.16b
    ret
.l629_1:
    sub sp, sp, #32
    mov w0, #1
    mov w1, wzr
    str x30, [sp, #16]
    str q2, [sp]
    bl __lasm_bessel
    ldr q2, [sp]
    fneg d1, d0
    ldr x30, [sp, #16]
    fcmp d2, #0.0
    fcsel d2, d1, d0, mi
    add sp, sp, #32
.l629_2:
    fmov d0, d2
    ret

y0:
    fmov x9, d0
    mov x8, #-4503599627370496
    and x10, x9, #0x7fffffffffffffff
    cmn x9, #1
    sub x9, x9, #1
    add x8, x10, x8
    mov w10, #1023
    lsr x8, x8, #53
    ccmp x8, x10, #2, gt
    mov x8, #4503599627370495
    ccmp x9, x8, #0, hs
    b.hs .l630_0
    mov w0, wzr
    mov w1, #1
    b __lasm_bessel
.l630_0:
    fcmp d0, #0.0
    b.ne .l630_1
    mov x8, #-4503599627370496
    fmov d1, x8
    b .l630_2
.l630_1:
    mov x8, #9218868437227405312
    movi d1, #0000000000000000
    fmov d2, x8
    fcmp d0, d2
    b.eq .l630_2
    mov x8, #9221120237041090560
    fcmp d0, #0.0
    fmov d1, x8
    fcsel d1, d1, d0, mi
.l630_2:
    fmov d0, d1
    ret

y1:
    fmov x9, d0
    mov x8, #-4503599627370496
    and x10, x9, #0x7fffffffffffffff
    cmn x9, #1
    sub x9, x9, #1
    add x8, x10, x8
    mov w10, #1023
    lsr x8, x8, #53
    ccmp x8, x10, #2, gt
    mov x8, #4503599627370495
    ccmp x9, x8, #0, hs
    b.hs .l631_0
    mov x8, #4363988038922010624
    fmov d1, x8
    fcmp d0, d1
    b.pl .l631_1
    adrp x8, .l631_2
    ldr d1, [x8, :lo12:.l631_2]
    fmul d0, d0, d1
    fmov d1, #-1.00000000
    fdiv d1, d1, d0
    b .l631_3
.l631_0:
    fcmp d0, #0.0
    b.ne .l631_4
    mov x8, #-4503599627370496
    fmov d1, x8
    b .l631_3
.l631_1:
    mov w0, #1
    mov w1, #1
    b __lasm_bessel
.l631_4:
    mov x8, #9218868437227405312
    movi d1, #0000000000000000
    fmov d2, x8
    fcmp d0, d2
    b.eq .l631_3
    mov x8, #9221120237041090560
    fcmp d0, #0.0
    fmov d1, x8
    fcsel d1, d1, d0, mi
.l631_3:
    fmov d0, d1
    ret
    .section .rodata
    .balign 8
.l631_2:
    .xword 0x3ff921fb54442d18
    .balign 4

jn:
    sub sp, sp, #96
    fcmp d0, d0
    stp d13, d12, [sp, #16]
    stp d11, d10, [sp, #32]
    stp d9, d8, [sp, #48]
    str x30, [sp, #64]
    stp x20, x19, [sp, #80]
    b.vs .l632_0
    fneg d1, d0
    cmp w0, #0
    cneg w19, w0, mi
    fcsel d2, d1, d0, lt
    subs w20, w19, #1
    b.hi .l632_1
    cbz w0, .l632_2
    ldp x20, x19, [sp, #80]
    fmov d0, d2
    ldp d9, d8, [sp, #48]
    ldr x30, [sp, #64]
    ldp d11, d10, [sp, #32]
    ldp d13, d12, [sp, #16]
    add sp, sp, #96
    b j1
.l632_1:
    fmov x8, d0
    mov x9, #9218868437227405312
    and x8, x8, #0x7fffffffffffffff
    cmp x8, x9
    ccmp x8, #0, #4, ne
    b.ne .l632_3
    movi v0.2d, #0xffffffffffffffff
    movi d1, #0000000000000000
    tst w19, #0x1
    fneg v0.2d, v0.2d
    bsl v0.16b, v1.16b, v2.16b
    fcsel d0, d1, d0, eq
    b .l632_0
.l632_3:
    fabs d8, d0
    scvtf d0, w19
    str q2, [sp]
    fcmp d8, d0
    b.ge .l632_4
    fmov d1, #2.00000000
    mov x8, #4630826316843712512
    fdiv d9, d1, d8
    fmov d1, x8
    fmul d0, d0, d1
    bl sqrt
    fadd d0, d0, d0
    movi d10, #0000000000000000
    movi d11, #0000000000000000
    fcvtzs w8, d0
    add w9, w19, w8
    add w9, w9, #60
    cmp w9, w19
    b.lt .l632_5
    fmov d0, #1.00000000
    add w8, w8, w19
    add w8, w8, #61
.l632_6:
    sub w8, w8, #1
    scvtf d1, w8
    cmp w8, w19
    fmul d1, d9, d1
    fsub d1, d1, d11
    fdiv d11, d0, d1
    b.gt .l632_6
.l632_5:
    mov x9, #5958262307011166208
    mov x10, #3256102530588868608
    fmov d13, d11
    fmov d1, x9
    mov x9, #-3265109729843609600
    fmov d0, #1.00000000
    fmov d12, #1.00000000
    fmov d2, x9
    fmov d3, x10
    add w8, w19, #1
.l632_7:
    sub w9, w8, #2
    fmul d6, d12, d3
    fadd d7, d10, d0
    scvtf d4, w9
    sub w8, w8, #1
    fmul d4, d9, d4
    fmul d4, d12, d4
    fsub d4, d4, d13
    fcmp d4, d1
    fmul d5, d4, d3
    cset w9, gt
    fcmp d4, d2
    csinc w9, w9, wzr, pl
    cmp w9, #0
    fcsel d13, d6, d12, ne
    fcsel d12, d5, d4, ne
    fcsel d10, d7, d10, ne
    cmp w8, #2
    b.gt .l632_7
    fmov d0, d8
    mov w0, wzr
    mov w1, wzr
    bl __lasm_bessel
    mov x8, #4485585228861014016
    fmov d9, d0
    fmov d1, x8
    fcmp d8, d1
    b.pl .l632_8
    fmov d0, #0.50000000
    fmul d0, d8, d0
    b .l632_9
.l632_2:
    fabs d1, d0
    mov x8, #9218868437227405312
    fmov d2, x8
    fcmp d1, d2
    b.pl .l632_10
    ldp x20, x19, [sp, #80]
    fmov d0, d1
    ldp d9, d8, [sp, #48]
    mov w0, wzr
    ldp d11, d10, [sp, #32]
    mov w1, wzr
    ldp d13, d12, [sp, #16]
    ldr x30, [sp, #64]
    add sp, sp, #96
    b __lasm_bessel
.l632_4:
    fmov d0, d8
    mov w0, wzr
    mov w1, wzr
    bl __lasm_bessel
    fmov d9, d0
    fmov d0, d8
    mov w0, #1
    mov w1, wzr
    bl __lasm_bessel
    mov w8, #2
.l632_11:
    scvtf d1, w8
    fmov d2, d0
    subs w20, w20, #1
    add w8, w8, #2
    fdiv d1, d1, d8
    fmul d0, d0, d1
    fsub d0, d0, d9
    fmov d9, d2
    b.ne .l632_11
.l632_12:
    movi d1, #0000000000000000
    ldr q3, [sp]
    tst w19, #0x1
    fneg d2, d0
    fccmp d3, d1, #0, ne
    fcsel d0, d0, d2, pl
    b .l632_0
.l632_10:
    movi d1, #0000000000000000
    fcmp d0, d0
    fcsel d0, d1, d0, vc
.l632_0:
    ldp x20, x19, [sp, #80]
    ldr x30, [sp, #64]
    ldp d9, d8, [sp, #48]
    ldp d11, d10, [sp, #32]
    ldp d13, d12, [sp, #16]
    add sp, sp, #96
    ret
.l632_8:
    fmov d0, d8
    mov w0, #1
    mov w1, wzr
    bl __lasm_bessel
.l632_9:
    fdiv d1, d0, d13
    fabs d3, d9
    fabs d0, d0
    fcmp d3, d0
    fdiv d2, d9, d12
    fcsel d0, d1, d2, lt
    fcmp d10, #0.0
    fmul d0, d11, d0
    b.le .l632_12
    fcmp d0, #0.0
    b.eq .l632_12
    mov x8, #3256102530588868608
    fmov d1, #-1.00000000
    fmov d2, x8
.l632_13:
    fadd d10, d10, d1
    fmul d0, d0, d2
    fcmp d10, #0.0
    b.le .l632_12
    fcmp d0, #0.0
    b.ne .l632_13
    b .l632_12

yn:
    stp d9, d8, [sp, #-48]!
    fmov d8, d0
    mov x8, #-4503599627370496
    cmp w0, #0
    stp x30, x21, [sp, #16]
    cneg w21, w0, mi
    stp x20, x19, [sp, #32]
    and w20, w0, #0x80000001
    fmov x9, d8
    and x10, x9, #0x7fffffffffffffff
    cmn x9, #1
    sub x9, x9, #1
    add x8, x10, x8
    mov w10, #1023
    lsr x8, x8, #53
    ccmp x8, x10, #2, gt
    mov x8, #4503599627370495
    ccmp x9, x8, #0, hs
    b.hs .l633_0
    fmov d0, d8
    mov w19, w0
    bl y0
    fmov d9, d0
    fmov d0, d8
    bl y1
    cbz w19, .l633_1
    cmp w21, #2
    b.lo .l633_2
    mov x8, #-4503599627370496
    fmov d1, x8
    fcmp d0, d1
    b.le .l633_2
    mov w8, #2
    mov x9, #-4503599627370496
    mov w10, #2
.l633_3:
    scvtf d1, w8
    fmov d2, d9
    cmp w10, w21
    fmov d9, d0
    fdiv d1, d1, d8
    fmul d0, d0, d1
    fsub d0, d0, d2
    b.hs .l633_2
    fmov d1, x9
    add w10, w10, #1
    add w8, w8, #2
    fcmp d0, d1
    b.gt .l633_3
.l633_2:
    fneg d1, d0
    mov w8, #-2147483647
    cmp w20, w8
    fcsel d9, d1, d0, eq
    b .l633_1
.l633_0:
    fcmp d8, #0.0
    b.ne .l633_4
    mov x8, #-4503599627370496
    fmov d0, x8
    b .l633_5
.l633_4:
    mov x8, #9218868437227405312
    movi d0, #0000000000000000
    fmov d1, x8
    fcmp d8, d1
    b.eq .l633_5
    mov x8, #9221120237041090560
    fcmp d8, #0.0
    fmov d0, x8
    fcsel d0, d0, d8, mi
.l633_5:
    movi d1, #0000000000000000
    mov w8, #-2147483647
    fneg d2, d0
    cmp w20, w8
    fccmp d8, d1, #0, eq
    fcsel d9, d2, d0, eq
.l633_1:
    ldp x20, x19, [sp, #32]
    fmov d0, d9
    ldp x30, x21, [sp, #16]
    ldp d9, d8, [sp], #48
    ret

jnf:
    str x30, [sp, #-16]!
    fcvt d0, s0
    bl jn
    fcvt s0, d0
    ldr x30, [sp], #16
    ret

ynf:
    str x30, [sp, #-16]!
    fcvt d0, s0
    bl yn
    fcvt s0, d0
    ldr x30, [sp], #16
    ret

expf:
    str x30, [sp, #-16]!
    fcvt d0, s0
    movi d1, #0000000000000000
    bl __lasm_exp
    fcvt s0, d0
    ldr x30, [sp], #16
    ret

exp2f:
    str x30, [sp, #-16]!
    fcvt d0, s0
    bl exp2
    fcvt s0, d0
    ldr x30, [sp], #16
    ret

exp10f:
    str x30, [sp, #-16]!
    fcvt d0, s0
    bl exp10
    fcvt s0, d0
    ldr x30, [sp], #16
    ret

expm1f:
    str x30, [sp, #-16]!
    fcvt d0, s0
    bl expm1
    fcvt s0, d0
    ldr x30, [sp], #16
    ret

logf:
    fmov s1, s0
    fcvt d0, s0
    mov x8, #-4503599627370496
    fmov x9, d0
    and x10, x9, #0x7fffffffffffffff
    cmn x9, #1
    mov w9, #1023
    add x8, x10, x8
    lsr x8, x8, #53
    ccmp x8, x9, #2, gt
    b.hs .l640_0
    str x30, [sp, #-16]!
    movi d1, #0000000000000000
    bl __lasm_log
    ldr x30, [sp], #16
    b .l640_1
.l640_0:
    mov x8, #9221120237041090560
    fcmp s1, #0.0
    fmov d1, x8
    mov x8, #-4503599627370496
    fcsel d0, d1, d0, mi
    fmov d1, x8
    fcsel d0, d1, d0, eq
.l640_1:
    fcvt s0, d0
    ret

log2f:
    str x30, [sp, #-16]!
    fcvt d0, s0
    bl log2
    fcvt s0, d0
    ldr x30, [sp], #16
    ret

log10f:
    str x30, [sp, #-16]!
    fcvt d0, s0
    bl log10
    fcvt s0, d0
    ldr x30, [sp], #16
    ret

log1pf:
    str x30, [sp, #-16]!
    fcvt d0, s0
    bl log1p
    fcvt s0, d0
    ldr x30, [sp], #16
    ret

cbrtf:
    str x30, [sp, #-16]!
    fcvt d0, s0
    bl cbrt
    fcvt s0, d0
    ldr x30, [sp], #16
    ret

sinhf:
    str x30, [sp, #-16]!
    fcvt d0, s0
    bl sinh
    fcvt s0, d0
    ldr x30, [sp], #16
    ret

coshf:
    str x30, [sp, #-16]!
    fcvt d0, s0
    bl cosh
    fcvt s0, d0
    ldr x30, [sp], #16
    ret

tanhf:
    str x30, [sp, #-16]!
    fcvt d0, s0
    bl tanh
    fcvt s0, d0
    ldr x30, [sp], #16
    ret

asinhf:
    str x30, [sp, #-16]!
    fcvt d0, s0
    bl asinh
    fcvt s0, d0
    ldr x30, [sp], #16
    ret

acoshf:
    str x30, [sp, #-16]!
    fcvt d0, s0
    bl acosh
    fcvt s0, d0
    ldr x30, [sp], #16
    ret

atanhf:
    str x30, [sp, #-16]!
    fcvt d0, s0
    bl atanh
    fcvt s0, d0
    ldr x30, [sp], #16
    ret

sinf:
    str x30, [sp, #-16]!
    fcvt d0, s0
    bl sin
    fcvt s0, d0
    ldr x30, [sp], #16
    ret

cosf:
    str x30, [sp, #-16]!
    fcvt d0, s0
    bl cos
    fcvt s0, d0
    ldr x30, [sp], #16
    ret

tanf:
    str x30, [sp, #-16]!
    fcvt d0, s0
    bl tan
    fcvt s0, d0
    ldr x30, [sp], #16
    ret

asinf:
    str x30, [sp, #-16]!
    fcvt d0, s0
    bl asin
    fcvt s0, d0
    ldr x30, [sp], #16
    ret

acosf:
    str x30, [sp, #-16]!
    fcvt d0, s0
    bl acos
    fcvt s0, d0
    ldr x30, [sp], #16
    ret

atanf:
    str x30, [sp, #-16]!
    fcvt d0, s0
    bl atan
    fcvt s0, d0
    ldr x30, [sp], #16
    ret

erff:
    str x30, [sp, #-16]!
    fcvt d0, s0
    bl erf
    fcvt s0, d0
    ldr x30, [sp], #16
    ret

erfcf:
    str x30, [sp, #-16]!
    fcvt d0, s0
    bl erfc
    fcvt s0, d0
    ldr x30, [sp], #16
    ret

tgammaf:
    str x30, [sp, #-16]!
    fcvt d0, s0
    bl tgamma
    fcvt s0, d0
    ldr x30, [sp], #16
    ret

lgammaf:
    str x30, [sp, #-16]!
    fcvt d0, s0
    adrp x0, signgam
    add x0, x0, :lo12:signgam
    bl lgamma_r
    fcvt s0, d0
    ldr x30, [sp], #16
    ret

j0f:
    fcvt d2, s0
    mov x8, #9218868437227405312
    fmov d3, x8
    fabs d1, d2
    fcmp d1, d3
    b.pl .l661_0
    str x30, [sp, #-16]!
    fmov d0, d1
    mov w0, wzr
    mov w1, wzr
    bl __lasm_bessel
    ldr x30, [sp], #16
    b .l661_1
.l661_0:
    movi d1, #0000000000000000
    fcmp s0, s0
    fcsel d0, d1, d2, vc
.l661_1:
    fcvt s0, d0
    ret

j1f:
    str x30, [sp, #-16]!
    fcvt d0, s0
    bl j1
    fcvt s0, d0
    ldr x30, [sp], #16
    ret

y0f:
    str x30, [sp, #-16]!
    fcvt d0, s0
    bl y0
    fcvt s0, d0
    ldr x30, [sp], #16
    ret

y1f:
    str x30, [sp, #-16]!
    fcvt d0, s0
    bl y1
    fcvt s0, d0
    ldr x30, [sp], #16
    ret

atan2f:
    str x30, [sp, #-16]!
    fcvt d0, s0
    fcvt d1, s1
    bl atan2
    fcvt s0, d0
    ldr x30, [sp], #16
    ret

powf:
    str x30, [sp, #-16]!
    fcvt d0, s0
    fcvt d1, s1
    bl pow
    fcvt s0, d0
    ldr x30, [sp], #16
    ret

fmodf:
    str x30, [sp, #-16]!
    fcvt d0, s0
    fcvt d1, s1
    bl fmod
    fcvt s0, d0
    ldr x30, [sp], #16
    ret

remainderf:
    str x30, [sp, #-16]!
    fcvt d0, s0
    fcvt d1, s1
    add x0, sp, #12
    bl remquo
    fcvt s0, d0
    ldr x30, [sp], #16
    ret

remquof:
    str x30, [sp, #-16]!
    fcvt d0, s0
    fcvt d1, s1
    bl remquo
    fcvt s0, d0
    ldr x30, [sp], #16
    ret

sincosf:
    sub sp, sp, #48
    fcvt d0, s0
    stp x20, x19, [sp, #32]
    mov x19, x1
    mov x20, x0
    add x0, sp, #24
    add x1, sp, #8
    str x30, [sp, #16]
    bl sincos
    ldr d0, [sp, #24]
    ldr d1, [sp, #8]
    ldr x30, [sp, #16]
    fcvt s0, d0
    fcvt s1, d1
    str s0, [x20]
    str s1, [x19]
    ldp x20, x19, [sp, #32]
    add sp, sp, #48
    ret

sqrtf:
    fsqrt s0, s0
    ret

fabsf:
    fabs s0, s0
    ret

fminf:
    fminnm s0, s0, s1
    ret

fmaxf:
    fmaxnm s0, s0, s1
    ret

fmaf:
    fmadd s0, s0, s1, s2
    ret

__lasm_exp_table:
    .xword 0x3ff0000000000000, 0x0000000000000000, 0x3ff059b0d3158574, 0x3c8d73e2a475b465, 0x3ff0b5586cf9890f, 0x3c98a62e4adc610b, 0x3ff11301d0125b51, 0xbc96c51039449b3a
    .xword 0x3ff172b83c7d517b, 0xbc819041b9d78a76, 0x3ff1d4873168b9aa, 0x3c9e016e00a2643c, 0x3ff2387a6e756238, 0x3c99b07eb6c70573, 0x3ff29e9df51fdee1, 0x3c8612e8afad1255
    .xword 0x3ff306fe0a31b715, 0x3c86f46ad23182e4, 0x3ff371a7373aa9cb, 0xbc963aeabf42eae2, 0x3ff3dea64c123422, 0x3c8ada0911f09ebc, 0x3ff44e086061892d, 0x3c489b7a04ef80d0
    .xword 0x3ff4bfdad5362a27, 0x3c7d4397afec42e2, 0x3ff5342b569d4f82, 0xbc807abe1db13cad, 0x3ff5ab07dd485429, 0x3c96324c054647ad, 0x3ff6247eb03a5585, 0xbc9383c17e40b497
    .xword 0x3ff6a09e667f3bcd, 0xbc9bdd3413b26456, 0x3ff71f75e8ec5f74, 0xbc816e4786887a99, 0x3ff7a11473eb0187, 0xbc841577ee04992f, 0x3ff82589994cce13, 0xbc9d4c1dd41532d8
    .xword 0x3ff8ace5422aa0db, 0x3c96e9f156864b27, 0x3ff93737b0cdc5e5, 0xbc675fc781b57ebc, 0x3ff9c49182a3f090, 0x3c7c7c46b071f2be, 0x3ffa5503b23e255d, 0xbc9d2f6edb8d41e1
    .xword 0x3ffae89f995ad3ad, 0x3c97a1cd345dcc81, 0x3ffb7f76f2fb5e47, 0xbc75584f7e54ac3b, 0x3ffc199bdd85529c, 0x3c811065895048dd, 0x3ffcb720dcef9069, 0x3c7503cbd1e949db
    .xword 0x3ffd5818dcfba487, 0x3c82ed02d75b3707, 0x3ffdfc97337b9b5f, 0xbc91a5cd4f184b5c, 0x3ffea4afa2a490da, 0xbc9e9c23179c2893, 0x3fff50765b6e4540, 0x3c99d3e12dd8a18b
    .balign 4

__lasm_log_table:
    .xword 0x3ff6b00000000000, 0xbfd659b57303e1f3, 0x3c7f893d41c411f1, 0x3ff6900000000000, 0xbfd5ff3070a793d4, 0x3c6bc60efafc6f6e, 0x3ff6700000000000, 0xbfd5a42ab0f4cfe2
    .xword 0x3c78ebcb7dee9a3d, 0x3ff6500000000000, 0xbfd548a2c3add263, 0x3c6819cf7e308ddb, 0x3ff6300000000000, 0xbfd4ec973260026a, 0x3c742a87d977dc5e, 0x3ff6180000000000
    .xword 0xbfd4a7373cecf997, 0xbc7cb140cabb6bdb, 0x3ff5f80000000000, 0xbfd44a41b463c47c, 0x3c7d70c8309edcfc, 0x3ff5d80000000000, 0xbfd3ecc460ef5f50, 0x3c54313e09807aff
    .xword 0x3ff5b80000000000, 0xbfd38ebdb38ed321, 0x3c73e8cc159afd10, 0x3ff5a00000000000, 0xbfd347dd9a987d55, 0x3c64dd4c580919f8, 0x3ff5800000000000, 0xbfd2e8e2bae11d31
    .xword 0x3c78f4cdb95ebdf9, 0x3ff5600000000000, 0xbfd2895a13de86a3, 0xbc77ad24c13f040e, 0x3ff5480000000000, 0xbfd241558bfd1404, 0x3be9bae06a5c872d, 0x3ff5280000000000
    .xword 0xbfd1e0d0c33716be, 0xbc6e55361a93fe61, 0x3ff5100000000000, 0xbfd1980d2dd4236f, 0xbc79d3d1b0e4d147, 0x3ff4f00000000000, 0xbfd136870293a8b0, 0xbc77b66298edd24a
    .xword 0x3ff4d80000000000, 0xbfd0ed005f657da4, 0xbc7c56bd2abfe82a, 0x3ff4c00000000000, 0xbfd0a324e27390e3, 0xbc77dcfde8061c03, 0x3ff4a00000000000, 0xbfd0402594b4d041
    .xword 0x3c628ec217a5022d, 0x3ff4880000000000, 0xbfcfeb0233e607cc, 0xbc66e32d5e8c707f, 0x3ff4700000000000, 0xbfcf550a564b7b37, 0xbc2c5f6dfd018c37, 0x3ff4500000000000
    .xword 0xbfce8c0252aa5a60, 0x3c46e03a39bfc89b, 0x3ff4380000000000, 0xbfcdf46c0c722d2f, 0xbc605616f20722e7, 0x3ff4200000000000, 0xbfcd5c216b4fbb91, 0xbc66e443597e4d40
    .xword 0x3ff4080000000000, 0xbfccc320c0176502, 0xbc6039a653793a85, 0x3ff3f00000000000, 0xbfcc2968558c18c1, 0x3c673dee38a3fb6b, 0x3ff3d80000000000, 0xbfcb8ef670420c3b
    .xword 0x3c6999bd0ee3fe88, 0x3ff3c00000000000, 0xbfcaf3c94e80bff3, 0x3c5398cff3641985, 0x3ff3a80000000000, 0xbfca57df28244dcd, 0x3c4b9af132a24e39, 0x3ff3900000000000
    .xword 0xbfc9bb362e7dfb83, 0xbc6575e31f003e0c, 0x3ff3780000000000, 0xbfc91dcc8c340bde, 0xbc5aaf77bfd17182, 0x3ff3600000000000, 0xbfc87fa06520c911, 0x3c6bf7fdbfa08d9a
    .xword 0x3ff3480000000000, 0xbfc7e0afd630c274, 0x3c583e270efcc373, 0x3ff3300000000000, 0xbfc740f8f54037a5, 0x3c5b264062a84cdb, 0x3ff3180000000000, 0xbfc6a079d0f7aad2
    .xword 0x3c1eedcbac2a7f18, 0x3ff3000000000000, 0xbfc5ff3070a793d4, 0x3c5bc60efafc6f6e, 0x3ff2e80000000000, 0xbfc55d1ad4232d6f, 0x3c5ac8966e060839, 0x3ff2d80000000000
    .xword 0xbfc4f099f4a230b2, 0xbc2a0a02a1b24794, 0x3ff2c00000000000, 0xbfc44d2b6ccb7d1e, 0xbc69f4f6543e1f88, 0x3ff2a80000000000, 0xbfc3a8eb2d31a376, 0x3c3220a8abf098f4
    .xword 0x3ff2900000000000, 0xbfc303d718e47fd3, 0x3c06b9c7d96091fa, 0x3ff2800000000000, 0xbfc29552f81ff523, 0xbc6301771c407dbf, 0x3ff2680000000000, 0xbfc1eed90e2dc2c3
    .xword 0x3c64e47b44db8540, 0x3ff2500000000000, 0xbfc14785846742ac, 0xbc6a28813e3a7f07, 0x3ff2400000000000, 0xbfc0d77e7cd08e59, 0xbc69a5dc5e9030ac, 0x3ff2280000000000
    .xword 0xbfc02ebb42bf3d4b, 0x3c4f4b9c01cb92c6, 0x3ff2180000000000, 0xbfbf7b79fec37ddf, 0x3c487e897ed01783, 0x3ff2000000000000, 0xbfbe27076e2af2e6, 0x3c361578001e0162
    .xword 0x3ff1f00000000000, 0xbfbd4313d66cb35d, 0xbc5790dd951d90fa, 0x3ff1d80000000000, 0xbfbbeba818146765, 0x3c5e2db7c7d5a130, 0x3ff1c80000000000, 0xbfbb05b49bee43fe
    .xword 0xbc5160c7c252f298, 0x3ff1b00000000000, 0xbfb9ab42462033ad, 0x3c42099e1c184e8e, 0x3ff1a00000000000, 0xbfb8c345d6319b21, 0x3c24a697ab3424a9, 0x3ff1880000000000
    .xword 0xbfb765bf23a6be13, 0xbc50ff28ef6a592f, 0x3ff1780000000000, 0xbfb67bb0726ec0fc, 0x3c5b692c214ddbec, 0x3ff1680000000000, 0xbfb590cafdf01c28, 0xbc53d5c8aaea76d2
    .xword 0x3ff1500000000000, 0xbfb42edcbea646f0, 0xbc4ddd4f935996c9, 0x3ff1400000000000, 0xbfb341d7961bd1d1, 0x3c5b599f227becbb, 0x3ff1300000000000, 0xbfb253f62f0a1417
    .xword 0x3c1c125963fc4cfd, 0x3ff1180000000000, 0xbfb0ed839b5526fe, 0xbc27256ea8988a68, 0x3ff1080000000000, 0xbfaffae9119b9303, 0xbc3ba13162a9c446, 0x3ff0f80000000000
    .xword 0xbfae19070c276016, 0x3c419918a7a17dc1, 0x3ff0e80000000000, 0xbfac355dd0921f2d, 0x3c39b2a03e3be3a7, 0x3ff0d00000000000, 0xbfa95c830ec8e3eb, 0xbc4f5a0e80520bf2
    .xword 0x3ff0c00000000000, 0xbfa77458f632dcfc, 0xbc418d3ca87b9296, 0x3ff0b00000000000, 0xbfa58a5bafc8e4d5, 0x3c4ce55c2b4e2b72, 0x3ff0a00000000000, 0xbfa39e87b9febd60
    .xword 0x3c45bfa937f551bb, 0x3ff0900000000000, 0xbfa1b0d98923d980, 0x3c3e9ae889bac481, 0x3ff0780000000000, 0xbf9d91a66c543cc4, 0x3c1d34e608cbdaab, 0x3ff0680000000000
    .xword 0xbf99ace7551cc514, 0xbc33409c1df8167f, 0x3ff0580000000000, 0xbf95c45a51b8d389, 0x3c3b10b6c3ec21b4, 0x3ff0480000000000, 0xbf91d7f7eb9eebe7, 0x3c2d41fe63d2dbf9
    .xword 0x3ff0380000000000, 0xbf8bcf712c74384c, 0x3c1f6842688f499a, 0x3ff0280000000000, 0xbf83e7295d25a7d9, 0x3beff29a11443a06, 0x3ff0180000000000, 0xbf77ee11ebd82e94
    .xword 0x3c161e96e2fc5d90, 0x3ff0000000000000, 0x0000000000000000, 0x0000000000000000, 0x3ff0000000000000, 0x0000000000000000, 0x0000000000000000, 0x3fefd00000000000
    .xword 0x3f78121214586b54, 0x3bec14b9f9377a1d, 0x3fefb00000000000, 0x3f841929f96832f0, 0xbc2c5517f64bc223, 0x3fef900000000000, 0x3f8c317384c75f06, 0x3c2806208c04c220
    .xword 0x3fef700000000000, 0x3f9228fb1fea2e28, 0xbc2cd7b66e01c26d, 0x3fef500000000000, 0x3f963d6178690bd6, 0xbbf8ed4d357c9c97, 0x3fef300000000000, 0x3f9a55f548c5c43f
    .xword 0x3c1ec1a5f86d41f9, 0x3fef100000000000, 0x3f9e72bf2813ce51, 0x3c375b44595cab18, 0x3fef000000000000, 0x3fa0415d89e74444, 0x3c4c05cf1d753622, 0x3feee00000000000
    .xword 0x3fa252f32f8d183f, 0xbc4947f792615916, 0x3feec00000000000, 0x3fa466aed42de3ea, 0xbc4cdd6f7f4a137e, 0x3feea00000000000, 0x3fa67c94f2d4bb58, 0x3c40413e6505e603
    .xword 0x3fee800000000000, 0x3fa894aa149fb343, 0x3c3a8be97660a23d, 0x3fee600000000000, 0x3faaaef2d0fb10fc, 0x3c2a353bb42e0add, 0x3fee500000000000, 0x3fabbcebfc68f420
    .xword 0x3c3e5cf3a0f56f72, 0x3fee300000000000, 0x3fadda8adc67ee4e, 0x3c44e6c986f44c55, 0x3fee100000000000, 0x3faffa6911ab9301, 0xbc4cd9f1f95c2eed, 0x3fedf00000000000
    .xword 0x3fb10e45b3cae831, 0xbc5a4a128d192686, 0x3fedd00000000000, 0x3fb2207b5c78549e, 0xbc5cc0fbce104eaa, 0x3fedc00000000000, 0x3fb2aa04a44717a5, 0xbc5d15d38d2fa3f7
    .xword 0x3feda00000000000, 0x3fb3bdf5a7d1ee64, 0x3c47a976d3b5b45f, 0x3fed800000000000, 0x3fb4d3115d207eac, 0x3c5769f42c7842cc, 0x3fed700000000000, 0x3fb55e10050e0384
    .xword 0xbc545f9d61c68c1b, 0x3fed500000000000, 0x3fb674f089365a7a, 0xbc59acd8b33f8fdc, 0x3fed300000000000, 0x3fb78d02263d82d3, 0x3c5abca5b4fdb880, 0x3fed200000000000
    .xword 0x3fb8197e2f40e3f0, 0x3c3b9f2dffbeed43, 0x3fed000000000000, 0x3fb9335e5d594989, 0xbc5478a85704ccb7, 0x3fece00000000000, 0x3fba4e7640b1bc38, 0xbc55b5ca203e4259
    .xword 0x3fecd00000000000, 0x3fbadc77ee5aea8c, 0x3c537d8f39bee659, 0x3fecb00000000000, 0x3fbbf968769fca11, 0xbc4cdc9f6f5f38c7, 0x3fec900000000000, 0x3fbd179788219364
    .xword 0x3c49daf7df76ad2a, 0x3fec800000000000, 0x3fbda727638446a2, 0x3c5401fa71733019, 0x3fec600000000000, 0x3fbec739830a1120, 0xbc4a2bf991780d3f, 0x3fec500000000000
    .xword 0x3fbf57bc7d9005db, 0xbc59361574fb24e2, 0x3fec300000000000, 0x3fc03cdc0a51ec0d, 0x3c639e2d3f8b7d10, 0x3fec200000000000, 0x3fc08598b59e3a07, 0xbc6dd7009902bf32
    .xword 0x3fec000000000000, 0x3fc1178e8227e47c, 0xbc50e63a5f01c691, 0x3febf00000000000, 0x3fc160c8024b27b1, 0xbc62d56ff61c2bfb, 0x3febd00000000000, 0x3fc1f3b925f25d41
    .xword 0x3c462c9ef939ac5d, 0x3febc00000000000, 0x3fc23d712a49c202, 0xbc66e38161051d69, 0x3feba00000000000, 0x3fc2d1610c86813a, 0xbc5499a3f25af95f, 0x3feb900000000000
    .xword 0x3fc31b994d3a4f85, 0xbc5c4716bdfc0cc9, 0x3feb700000000000, 0x3fc3b08b6757f2a9, 0x3c370d6cdf05266c, 0x3feb600000000000, 0x3fc3fb45a59928cc, 0xbc6d87e6a354d056
    .xword 0x3feb400000000000, 0x3fc4913d8333b561, 0xbc50d5604930f135, 0x3feb300000000000, 0x3fc4dc7b897bc1c8, 0xbc6927d47803c5f4, 0x3feb100000000000, 0x3fc5737cc9018cdd
    .xword 0x3c64f4d710fec38e, 0x3feb000000000000, 0x3fc5bf406b543db2, 0xbc21f5b44c0df7e7, 0x3feae00000000000, 0x3fc6574ebe8c133a, 0xbc3d34f0f4621bed, 0x3fead00000000000
    .xword 0x3fc6a399dabbd383, 0x3c696332bd4b341f, 0x3feac00000000000, 0x3fc6f0128b756abc, 0xbc68de59c21e166c, 0x3feaa00000000000, 0x3fc7898d85444c73, 0x3c5ef8f6ebcfb201
    .xword 0x3fea900000000000, 0x3fc7d6903caf5ad0, 0xbc4ac5f0c075b847, 0x3fea700000000000, 0x3fc871213750e994, 0x3c6d685f35eea2a0, 0x3fea600000000000, 0x3fc8beafeb38fe8c
    .xword 0x3c555aa8b6997a40, 0x3fea500000000000, 0x3fc90c6db9fcbcd9, 0x3c6054473941ad99, 0x3fea300000000000, 0x3fc9a8778debaa38, 0x3c6f47dfd871f87f, 0x3fea200000000000
    .xword 0x3fc9f6c407089664, 0x3c435a19605e67ef, 0x3fea100000000000, 0x3fca454082e6ab05, 0x3c5df207dc5c34c6, 0x3fe9f00000000000, 0x3fcae2ca6f672bd4, 0x3c6ab5ca9eaa088a
    .xword 0x3fe9e00000000000, 0x3fcb31d8575bce3d, 0xbc66353ab386a94d, 0x3fe9d00000000000, 0x3fcb811730b823d2, 0x3c3a0ee735d9f0ec, 0x3fe9c00000000000, 0x3fcbd087383bd8ad
    .xword 0x3c3dd355f6a516d7, 0x3fe9a00000000000, 0x3fcc6ffbc6f00f71, 0xbc68e58b2c57a4a5, 0x3fe9900000000000, 0x3fccc000c9db3c52, 0x3c653d154280394f, 0x3fe9800000000000
    .xword 0x3fcd1037f2655e7b, 0x3c660629242471a2, 0x3fe9600000000000, 0x3fcdb13db0d48940, 0x3c5aa11d49f96cb9, 0x3fe9500000000000, 0x3fce020cc6235ab5, 0x3c5fea48dd7b81d1
    .xword 0x3fe9400000000000, 0x3fce530effe71012, 0x3c42276041f43042, 0x3fe9300000000000, 0x3fcea4449f04aaf5, 0xbc6d33919ab94074, 0x3fe9100000000000, 0x3fcf474b134df229
    .xword 0xbc527c77ded76aad, 0x3fe9000000000000, 0x3fcf991c6cb3b379, 0x3c6f665066f980a2, 0x3fe8f00000000000, 0x3fcfeb2233ea07cd, 0x3c28de00938b4c40, 0x3fe8e00000000000
    .xword 0x3fd01eae5626c691, 0xbc418290bd2932e2, 0x3fe8d00000000000, 0x3fd047e60cde83b8, 0xbc70779634061cbc, 0x3fe8b00000000000, 0x3fd09aa572e6c6d4, 0x3c643c2e68684d53
    .xword 0x3fe8a00000000000, 0x3fd0c42d676162e3, 0x3c5162c79d5d11ee, 0x3fe8900000000000, 0x3fd0edd060b78081, 0xbc692b49ef282b09, 0x3fe8800000000000, 0x3fd1178e8227e47c
    .xword 0xbc60e63a5f01c691, 0x3fe8700000000000, 0x3fd14167ef367783, 0x3c1e0936abd4fa6e, 0x3fe8600000000000, 0x3fd16b5ccbacfb73, 0x3c766fbd28b40935, 0x3fe8400000000000
    .xword 0x3fd1bf99635a6b95, 0xbc612aeb84249223, 0x3fe8300000000000, 0x3fd1e9e1678899f4, 0x3c7512c3749a1e4e, 0x3fe8200000000000, 0x3fd214456d0eb8d4, 0x3c6f7ae91aeba60a
    .xword 0x3fe8100000000000, 0x3fd23ec5991eba49, 0x3c3bb75d1addf870, 0x3fe8000000000000, 0x3fd269621134db92, 0x3c7e0efadd9db02b, 0x3fe7f00000000000, 0x3fd2941afb186b7c
    .xword 0xbc6856e61c515740, 0x3fe7e00000000000, 0x3fd2bef07cdc9354, 0xbc782dad7fd86088, 0x3fe7c00000000000, 0x3fd314f1e1d35ce4, 0xbc73d69909e5c3dc, 0x3fe7b00000000000
    .xword 0x3fd3401e12aecba1, 0xbc5cd55b8a4746c0, 0x3fe7a00000000000, 0x3fd36b6776be1117, 0xbc5324f0e883858e, 0x3fe7900000000000, 0x3fd396ce359bbf54, 0xbc5ce2b31b31e8b0
    .xword 0x3fe7800000000000, 0x3fd3c25277333184, 0xbc72ad27e50a8ec6, 0x3fe7700000000000, 0x3fd3edf463c1683e, 0x3c783d680d3c1084, 0x3fe7600000000000, 0x3fd419b423d5e8c7
    .xword 0x3c60dbb243827392, 0x3fe7500000000000, 0x3fd44591e0539f49, 0xbc72b125247b0fa5, 0x3fe7400000000000, 0x3fd4718dc271c41b, 0x3c38fb4c14c56eef, 0x3fe7300000000000
    .xword 0x3fd49da7f3bcc41f, 0xbc69964a168ccaca, 0x3fe7200000000000, 0x3fd4c9e09e172c3c, 0xbc5123615b147a5d, 0x3fe7100000000000, 0x3fd4f637ebba9810, 0xbc758cb3124b9245
    .xword 0x3fe7000000000000, 0x3fd522ae0738a3d8, 0xbc68f7e9b38a6979, 0x3fe6f00000000000, 0x3fd54f431b7be1a9, 0xbc7aacfdbbdab914, 0x3fe6e00000000000, 0x3fd57bf753c8d1fb
    .xword 0xbc60908d15f88b63, 0x3fe6d00000000000, 0x3fd5a8cadbbedfa1, 0xbc5e6c2bdfb3e037
    .balign 4

__lasm_atan_table:
    .zero 16
    .xword 0x3faff55bb72cfdea, 0xbc3c934d86d23f1d, 0x3fbfd5ba9aac2f6e, 0xbc4cd37686760c17, 0x3fc7b97b4bce5b02, 0x3c5347b0b4f881ca, 0x3fcf5b75f92c80dd, 0x3c68ab6e3cf7afbd
    .xword 0x3fd362773707ebcc, 0xbc6963a544b672d8, 0x3fd6f61941e4def1, 0xbc7c63aae6f6e918, 0x3fda64eec3cc23fd, 0xbc724dec1b50b7ff, 0x3fddac670561bb4f, 0x3c7a2b7f222f65e2
    .xword 0x3fe0657e94db30d0, 0xbc7d5b495f6349e6, 0x3fe1e00babdefeb4, 0xbc5928df287a668f, 0x3fe345f01cce37bb, 0x3c81021137c71102, 0x3fe4978fa3269ee1, 0x3c72419a87f2a458
    .xword 0x3fe5d58987169b18, 0x3c60028e4bc5e7ca, 0x3fe700a7c5784634, 0xbc78c34d25aadef6, 0x3fe819d0b7158a4d, 0xbc7bf76229d3b917, 0x3fe921fb54442d18, 0x3c81a62633145c07
    .balign 4

__lasm_erfc_steps:
    .xword 0x3fe8ebef9eac820b, 0x3fd78b56362cef38, 0x3fbafb718e8457f7, 0x3f92c155b8213cf4, 0x3f5fa0e9586aebc7, 0x3f202cf22526545a, 0x3ed411fb0da07713, 0x3e7e355bbaee85cb
    .xword 0x3e1b93de1e27ca3b, 0x3dae8a37a45fc32e, 0x3d34835bd010a41b, 0x3cb0b6c3afdde064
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

__lasm_real_settle:
    mov w8, wzr
    mov x9, xzr
    mov x10, xzr
    add x11, x0, #32
    mov x12, #25769803776
    mov x13, #-4294967296
.l682_0:
    ldr w14, [x11, x9]
    cbnz w14, .l682_1
    add x10, x10, #1
    sub x9, x9, #4
    add x12, x12, x13
    cmp x10, #7
    add w8, w8, #32
    b.ne .l682_0
    str wzr, [x0, #4]
    ret
.l682_1:
    add x11, x0, x12, asr #30
    mov w12, #8
    ldr w11, [x11, #8]
    clz w11, w11
.l682_2:
    sub x14, x12, #2
    cmp x14, x10
    b.hs .l682_3
    mov w13, wzr
    b .l682_4
.l682_3:
    add x13, x0, x9
    ldr w13, [x13, #32]
.l682_4:
    cmp x14, x10
    b.ls .l682_5
    add x14, x0, x9
    ldr w14, [x14, #28]
    b .l682_6
.l682_5:
    mov w14, wzr
.l682_6:
    lsr w14, w14, #1
    mvn w15, w11
    lsl w13, w13, w11
    sub x9, x9, #4
    lsr w14, w14, w15
    orr w13, w13, w14
    str w13, [x0, x12, lsl #2]
    sub x12, x12, #1
    cmp x12, #1
    b.ne .l682_2
    ldr w9, [x0, #4]
    sub w9, w9, w11
    sub w8, w9, w8
    str w8, [x0, #4]
    ret

__lasm_real_of:
    mov w10, #8
    str q0, [sp, #-16]!
    ldp x9, x8, [sp]
    lsr x11, x8, #63
    str w11, [x0]
.l683_0:
    str wzr, [x0, x10]
    add x10, x10, #4
    cmp x10, #36
    b.ne .l683_0
    lsr x10, x8, #48
    lsr x11, x9, #32
    ubfx x12, x8, #32, #16
    ands w10, w10, #0x7fff
    stp w9, w11, [x0, #20]
    mov w11, #-16367
    cset w13, ne
    cmp w10, #1
    orr w9, w12, w13, lsl #16
    csinc w10, w10, wzr, hi
    stp w8, w9, [x0, #28]
    add w8, w10, w11
    str w8, [x0, #4]
    add sp, sp, #16
    b __lasm_real_settle

__lasm_real_whole:
    lsr w9, w1, #31
    mov w8, #32
    stp w9, w8, [x0]
    mov w8, #8
.l684_0:
    str wzr, [x0, x8]
    add x8, x8, #4
    cmp x8, #32
    b.ne .l684_0
    cmp w1, #0
    cneg w8, w1, mi
    str w8, [x0, #32]
    b __lasm_real_settle

__lasm_real_constant:
    mov w9, #36
    adrp x10, __lasm_real_constants
    add x10, x10, :lo12:__lasm_real_constants
    smaddl x9, w1, w9, x10
    str wzr, [x0]
    mov x8, xzr
    ldr w10, [x9, #4]
    add x9, x9, #8
    str w10, [x0, #4]
    add x10, x0, #8
.l685_0:
    ldr w11, [x9, x8]
    str w11, [x10, x8]
    add x8, x8, #4
    cmp x8, #28
    b.ne .l685_0
    ret

__lasm_real_add:
    sub sp, sp, #112
    ldr w8, [x2, #32]
    stp x30, x19, [sp, #96]
    mov x19, x0
    cbz w8, .l686_0
    ldr w8, [x1, #32]
    cbz w8, .l686_1
    ldp q0, q1, [x1]
    ldr w8, [x1, #32]
    ldr w9, [x2, #32]
    str w8, [sp, #80]
    stp q0, q1, [sp, #48]
    ldp q2, q0, [x2]
    ldr w8, [sp, #52]
    str w9, [sp, #32]
    stp q2, q0, [sp]
    ldp w11, w10, [sp]
    eor w11, w11, w3
    cmp w8, w10
    str w11, [sp]
    b.ge .l686_2
    ldp q0, q1, [sp]
    ldr w8, [sp, #32]
    ldr w9, [x1, #32]
    str w8, [sp, #80]
    stp q0, q1, [sp, #48]
    ldp q2, q0, [x1]
    ldr w8, [sp, #52]
    str w9, [sp, #32]
    stp q2, q0, [sp]
    ldr w10, [sp, #4]
.l686_2:
    subs w10, w8, w10
    mov x9, xzr
    mov x13, sp
    add w11, w10, #31
    csel w11, w11, w10, lt
    asr w12, w11, #5
    sbfx x11, x11, #5, #27
    sbfiz x12, x12, #2, #32
    add x12, x12, #12
.l686_3:
    add x14, x11, x9
    subs x15, x14, #6
    b.gt .l686_4
    add x14, x13, x12
    ldur w14, [x14, #-4]
    cbz x15, .l686_5
    ldr w15, [x13, x12]
    b .l686_5
.l686_4:
    mov w14, wzr
    mov w15, wzr
.l686_5:
    lsl w15, w15, #1
    mvn w16, w10
    lsr w14, w14, w10
    add x12, x12, #4
    lsl w15, w15, w16
    add x16, x13, x9, lsl #2
    add x9, x9, #1
    cmp x9, #7
    orr w14, w15, w14
    str w14, [x16, #8]
    b.ne .l686_3
    ldr w9, [sp, #48]
    ldr w10, [sp]
    cmp w9, w10
    b.ne .l686_6
    add x10, sp, #48
    mov x12, sp
    mov x9, xzr
    mov x11, xzr
    orr x10, x10, #0x8
    orr x12, x12, #0x8
.l686_7:
    ldr w13, [x10, x9]
    ldr w14, [x12, x9]
    add x11, x11, x13
    add x11, x11, x14
    str w11, [x10, x9]
    add x9, x9, #4
    lsr x11, x11, #32
    cmp x9, #28
    b.ne .l686_7
    cbz x11, .l686_8
    ldr w12, [sp, #56]
    mov x9, xzr
    add x10, sp, #48
.l686_9:
    add x13, x10, x9
    add x9, x9, #4
    ldr w11, [x13, #12]
    cmp x9, #24
    extr w12, w11, w12, #1
    str w12, [x13, #8]
    mov w12, w11
    b.ne .l686_9
    mov w10, #1
    add x12, sp, #48
    add w8, w8, #1
    extr w10, w10, w11, #1
    add x9, x12, x9
    str w8, [sp, #52]
    str w10, [x9, #8]
    b .l686_8
.l686_0:
    ldp q1, q0, [x1]
    ldr w8, [x1, #32]
    str w8, [x19, #32]
    stp q1, q0, [x19]
    b .l686_10
.l686_1:
    ldp q0, q1, [x2]
    ldr w8, [x2, #32]
    str w8, [x19, #32]
    stp q0, q1, [x19]
    ldr w9, [x19]
    eor w8, w9, w3
    str w8, [x19]
    b .l686_10
.l686_6:
    mov x12, xzr
    mov w8, #8
    add x10, sp, #48
    mov x11, sp
.l686_11:
    ldr w13, [x10, x8]
    ldr w14, [x11, x8]
    add x12, x12, x13
    sub x13, x12, x14
    str w13, [x10, x8]
    add x8, x8, #4
    asr x12, x13, #63
    cmp x8, #36
    b.ne .l686_11
    tbz x13, #63, .l686_12
    eor w9, w9, #0x1
    add x10, sp, #48
    mov x8, xzr
    str w9, [sp, #48]
    orr x9, x10, #0x8
    mov w10, #1
.l686_13:
    ldr w11, [x9, x8]
    mvn w11, w11
    add x10, x10, x11
    str w10, [x9, x8]
    add x8, x8, #4
    lsr x10, x10, #32
    cmp x8, #28
    b.ne .l686_13
.l686_12:
    add x0, sp, #48
    bl __lasm_real_settle
.l686_8:
    ldp q0, q1, [sp, #48]
    ldr w8, [sp, #80]
    str w8, [x19, #32]
    stp q0, q1, [x19]
.l686_10:
    ldp x30, x19, [sp, #96]
    add sp, sp, #112
    ret

__lasm_real_mul:
    ldr w8, [x1, #32]
    cbz w8, .l687_0
    ldr w8, [x2, #32]
    cbz w8, .l687_0
    sub sp, sp, #48
    ldp w9, w10, [x1]
    ldp w13, w14, [x2]
    mov x8, xzr
    add x11, x2, #28
    add x12, x1, #8
    add x15, sp, #12
    eor w9, w13, w9
    add w10, w14, w10
    mov w13, #5
    mov w14, #6
.l687_1:
    sub w16, w13, #6
    cmp x13, #7
    csel w17, wzr, w16, lo
    cmp w17, #6
    b.gt .l687_2
    sxtw x18, w17
    cmp x13, #6
    sub x17, x11, w17, sxtw #2
    mov x16, xzr
    csel x1, x13, x14, lt
.l687_3:
    ldr w2, [x12, x18, lsl #2]
    ldr w3, [x17], #-4
    cmp x18, x1
    add x18, x18, #1
    umull x2, w3, w2
    add x8, x8, w2, uxtw
    add x16, x16, x2, lsr #32
    b.lt .l687_3
    b .l687_4
.l687_2:
    mov x16, xzr
.l687_4:
    add x17, x15, x13, lsl #2
    add x13, x13, #1
    add x11, x11, #4
    cmp x13, #13
    stur w8, [x17, #-20]
    add x8, x16, x8, lsr #32
    b.ne .l687_1
    mov x11, xzr
    add x12, sp, #12
    str w8, [sp, #44]
.l687_5:
    add x14, x12, x11
    ldr w13, [x14, #8]
    tbnz w8, #31, .l687_6
    ldr w14, [x14, #4]
    extr w13, w13, w14, #31
.l687_6:
    add x14, x0, x11
    add x11, x11, #4
    cmp x11, #28
    str w13, [x14, #8]
    b.ne .l687_5
    mvn w8, w8
    add w8, w10, w8, asr #31
    stp w9, w8, [x0]
    add sp, sp, #48
    ret
.l687_0:
    mov w1, wzr
    b __lasm_real_whole

__lasm_real_times:
    cbz w2, .l688_0
    ldr w8, [x1, #32]
    cbz w8, .l688_0
    mov x8, xzr
    mov w9, w2
    mov w10, #8
.l688_1:
    ldr w11, [x1, x10]
    umaddl x8, w11, w9, x8
    str w8, [x0, x10]
    add x10, x10, #4
    lsr x8, x8, #32
    cmp x10, #36
    b.ne .l688_1
    ldp w10, w9, [x1]
    stp w10, w9, [x0]
    cbz w8, .l688_2
    clz w11, w8
    mov w12, #32
    mov x10, xzr
    sub w12, w12, w11
.l688_3:
    cmp x10, #24
    mov w13, w8
    b.eq .l688_4
    add x13, x0, x10
    ldr w13, [x13, #12]
.l688_4:
    cbz w11, .l688_5
    add x14, x0, x10
    lsl w13, w13, w11
    ldr w14, [x14, #8]
    lsr w14, w14, w12
    orr w13, w14, w13
.l688_5:
    add x14, x0, x10
    add x10, x10, #4
    cmp x10, #28
    str w13, [x14, #8]
    b.ne .l688_3
    add w8, w9, w12
    str w8, [x0, #4]
.l688_2:
    ret
.l688_0:
    mov w1, wzr
    b __lasm_real_whole

__lasm_real_part:
    sub sp, sp, #32
    mov x9, xzr
    mov x11, xzr
    mov w10, w2
    mov x8, sp
.l689_0:
    add x12, x1, x9
    add x13, x8, x9
    sub x9, x9, #4
    ldr w12, [x12, #32]
    cmn x9, #28
    orr x11, x11, x12
    udiv x12, x11, x10
    msub w11, w12, w10, w11
    str w12, [x13, #28]
    lsl x11, x11, #32
    b.ne .l689_0
    udiv x11, x11, x10
    mov x10, sp
    mov x8, xzr
    add x9, x10, x9
    str w11, [x9, #28]
    mov w11, #32
    ldr w9, [sp, #28]
    clz w9, w9
    sub w11, w11, w9
.l689_1:
    add x12, x10, x8
    ldr w12, [x12, #4]
    cbz w9, .l689_2
    ldr w13, [x10, x8]
    lsl w12, w12, w9
    lsr w13, w13, w11
    orr w12, w13, w12
.l689_2:
    add x13, x0, x8
    add x8, x8, #4
    cmp x8, #28
    str w12, [x13, #8]
    b.ne .l689_1
    ldp w8, w10, [x1]
    sub w9, w10, w9
    stp w8, w9, [x0]
    add sp, sp, #32
    ret

__lasm_real_div:
    sub sp, sp, #240
    ldp q0, q1, [x2]
    add x8, sp, #160
    ldr w9, [x2, #32]
    stp x20, x19, [sp, #224]
    mov x19, x0
    stp x30, x21, [sp, #208]
    stp q0, q1, [x8]
    ldp q0, q1, [x1]
    ldr w8, [x1, #32]
    str w9, [sp, #192]
    stp q0, q1, [sp, #48]
    str w8, [sp, #80]
    cbz w8, .l690_0
    ldp w9, w8, [sp, #188]
    ldr w20, [x2, #4]
    str wzr, [sp, #164]
    ucvtf d0, w8
    mov x8, #4751297606875873280
    fmov d1, x8
    ldr w8, [sp, #160]
    cmp w8, #0
    mov w8, #1
    fmul d0, d0, d1
    ucvtf d1, w9
    mov x9, #4318952042648305664
    scvtf d2, w8
    fadd d0, d0, d1
    fmov d1, x9
    fmul d0, d0, d1
    fneg d1, d0
    fcsel d0, d0, d1, eq
    fdiv d0, d2, d0
    bl __extenddftf2
    add x0, sp, #124
    bl __lasm_real_of
    mov w21, #3
.l690_1:
    add x0, sp, #12
    mov w1, #2
    bl __lasm_real_whole
    add x0, sp, #88
    add x1, sp, #160
    add x2, sp, #124
    bl __lasm_real_mul
    add x0, sp, #88
    add x1, sp, #12
    add x2, sp, #88
    mov w3, #1
    bl __lasm_real_add
    add x0, sp, #124
    add x1, sp, #124
    add x2, sp, #88
    bl __lasm_real_mul
    subs w21, w21, #1
    b.ne .l690_1
    ldr w8, [sp, #128]
    add x1, sp, #48
    add x2, sp, #124
    mov x0, x19
    sub w8, w8, w20
    str w8, [sp, #128]
    bl __lasm_real_mul
    b .l690_2
.l690_0:
    ldp q1, q0, [x1]
    ldr w8, [x1, #32]
    str w8, [x19, #32]
    stp q1, q0, [x19]
.l690_2:
    ldp x20, x19, [sp, #224]
    ldp x30, x21, [sp, #208]
    add sp, sp, #240
    ret

__lasm_real_root:
    sub sp, sp, #192
    ldp q0, q1, [x1]
    ldr w8, [x1, #32]
    ldr w9, [x1, #32]
    stp x20, x19, [sp, #176]
    mov x19, x0
    stp x30, x21, [sp, #160]
    stp q0, q1, [sp, #112]
    str w8, [sp, #144]
    cbz w9, .l691_0
    ldp w9, w8, [sp, #140]
    ucvtf d0, w8
    mov x8, #4751297606875873280
    ucvtf d2, w9
    fmov d1, x8
    mov x8, #4318952042648305664
    fmul d0, d0, d1
    fmov d1, x8
    ldp w8, w20, [sp, #112]
    fadd d0, d0, d2
    cmp w8, #0
    mov x8, #4607182418800017408
    and x9, x20, #0x1
    add x8, x8, x9, lsl #52
    str w9, [sp, #116]
    fmul d0, d0, d1
    fneg d1, d0
    fcsel d0, d0, d1, eq
    fmov d1, x8
    mov w8, #1
    fmul d0, d0, d1
    scvtf d1, w8
    fsqrt d0, d0
    fdiv d0, d1, d0
    bl __extenddftf2
    add x0, sp, #76
    bl __lasm_real_of
    add x0, sp, #4
    mov w1, #3
    mov w21, #3
    bl __lasm_real_whole
.l691_1:
    add x0, sp, #40
    add x1, sp, #76
    add x2, sp, #76
    bl __lasm_real_mul
    add x0, sp, #40
    add x1, sp, #40
    add x2, sp, #112
    bl __lasm_real_mul
    add x0, sp, #40
    add x1, sp, #4
    add x2, sp, #40
    mov w3, #1
    bl __lasm_real_add
    add x0, sp, #76
    add x1, sp, #76
    add x2, sp, #40
    bl __lasm_real_mul
    ldr w8, [sp, #80]
    subs w21, w21, #1
    sub w8, w8, #1
    str w8, [sp, #80]
    b.ne .l691_1
    add x1, sp, #112
    add x2, sp, #76
    mov x0, x19
    bl __lasm_real_mul
    ldr w8, [x19, #4]
    add w8, w8, w20, asr #1
    str w8, [x19, #4]
    b .l691_2
.l691_0:
    ldp q1, q0, [x1]
    ldr w8, [x1, #32]
    str w8, [x19, #32]
    stp q1, q0, [x19]
.l691_2:
    ldp x20, x19, [sp, #176]
    ldp x30, x21, [sp, #160]
    add sp, sp, #192
    ret

__lasm_real_round:
    sub sp, sp, #112
    stp x22, x21, [sp, #80]
    ldp w22, w21, [x0]
    str x30, [sp, #64]
    stp x20, x19, [sp, #96]
    mov x19, x0
    mov w20, w1
    bl __lasm_rounding
    cbz w0, .l692_0
    cmp w0, #3
    b.ne .l692_1
    mov w0, #-1
    b .l692_0
.l692_1:
    cmp w0, #1
    cset w8, eq
    cmp w22, #0
    cset w9, ne
    eor w8, w9, w8
    cmp w8, #0
    mov w8, #-1
    cneg w0, w8, eq
.l692_0:
    ldr w8, [x19, #32]
    cbz w8, .l692_2
    cmp w21, #4, lsl #12
    b.gt .l692_3
    mov w8, #16494
    mov w9, #-16381
    sub w10, w21, #1
    add w8, w21, w8
    cmp w21, w9
    mov w9, #113
    csel w9, w8, w9, lt
    mov w8, #-16382
    csel w8, w8, w10, lt
    tbnz w9, #31, .l692_4
    mov w11, #224
    mov x10, xzr
    add x16, sp, #48
    sub w12, w11, w9
    lsr w11, w12, #5
    and w12, w12, #0x1f
    eor x15, x12, #0x1f
    ubfiz x13, x11, #2, #32
    add x14, x19, w11, uxtw #2
    sub x13, x13, #24
    add x14, x14, #12
.l692_5:
    cmp x11, #6
    b.hi .l692_6
    add x17, x14, x10
    add x18, x13, x10
    ldur w17, [x17, #-4]
    cbz x18, .l692_7
    ldr w18, [x14, x10]
    b .l692_7
.l692_6:
    mov w17, wzr
    mov w18, wzr
.l692_7:
    lsl w18, w18, #1
    lsr w1, w17, w12
    cmp w12, #0
    add x11, x11, #1
    lsl w18, w18, w15
    orr w18, w18, w1
    csel w17, w17, w18, eq
    str w17, [x16, x10]
    add x10, x10, #4
    cmp x10, #16
    b.ne .l692_5
    lsr w11, w9, #5
    and w10, w9, #0x1f
    mov x12, xzr
    mov w16, #1
    mov w13, #6
    mov w14, #5
    eor x15, x10, #0x1f
    add x17, sp, #40
.l692_8:
    add x18, x12, x11
    add x1, x19, #8
    cmp w10, #0
    sub x2, x14, x18
    sub x18, x13, x18
    ldr w2, [x1, x2, lsl #2]
    ldr w18, [x1, x18, lsl #2]
    lsr w1, w2, #1
    lsl w2, w18, w10
    lsr w1, w1, w15
    orr w1, w2, w1
    mov w2, w16
    csel w16, w18, w1, eq
    str w16, [x17, x12, lsl #2]
    mov w12, #1
    mov w16, wzr
    tbnz w2, #0, .l692_8
    cbz w20, .l692_9
    mov w10, wzr
    b .l692_10
.l692_2:
    ldr w19, [x19]
    mov w0, wzr
    bl __floatsitf
    cmp w19, #0
    b.eq .l692_11
    adrp x8, .l692_12
    ldr q0, [x8, :lo12:.l692_12]
    b .l692_11
.l692_4:
    mov w9, #8388608
    mov x8, xzr
    str w9, [sp, #48]
    str w9, [sp, #40]
    add x9, sp, #48
    ldr s0, [sp, #48]
    ldr s1, [sp, #40]
    fmul s0, s0, s1
    str s0, [sp, #48]
.l692_13:
    cmp x8, #0
    ccmp w0, #0, #4, eq
    cset w10, gt
    str w10, [x9, x8]
    add x8, x8, #4
    cmp x8, #16
    b.ne .l692_13
    ldp w9, w8, [sp, #56]
    ldr w11, [x19]
    tst w8, #0xffff0000
    and w8, w8, #0xffff
    cset w10, ne
    orr w8, w8, w10, lsl #16
    ldr x10, [sp, #48]
    orr w8, w8, w11, lsl #31
    orr x8, x9, x8, lsl #32
    stp x10, x8, [sp]
    ldr q0, [sp]
    b .l692_11
.l692_9:
    mov w13, #5
    mov x12, xzr
    mov w10, wzr
    sub w11, w13, w11
    add x13, x19, #8
    sxtw x11, w11
.l692_14:
    cmp x12, x11
    b.ge .l692_15
    ldr w14, [x13, x12, lsl #2]
    b .l692_16
.l692_15:
    mov w14, wzr
.l692_16:
    cmp x12, #6
    add x12, x12, #1
    orr w10, w14, w10
    b.lo .l692_14
.l692_10:
    ldp w12, w11, [sp, #40]
    mov w13, #-256
    cmp w20, #0
    cset w17, ne
    bfxil w13, w11, #24, #8
    lsr w15, w11, #24
    orr w14, w11, w10
    and w16, w13, w12
    csel w14, w14, w15, eq
    cmn w16, #1
    orr w13, w14, w12
    csel w14, wzr, w17, ne
    cbz w13, .l692_17
    tbnz w14, #0, .l692_17
    mov w16, #1
    cmp w9, #112
    scvtf s0, w16
    mov w16, #897581056
    fmov s1, w16
    fadd s0, s0, s1
    str s0, [sp, #76]
    str s0, [sp, #72]
    ldr s0, [sp, #76]
    ldr s1, [sp, #72]
    fmul s0, s0, s1
    str s0, [sp, #76]
    b.gt .l692_17
    mov w9, #8388608
    str w9, [sp, #76]
    str w9, [sp, #72]
    ldr s0, [sp, #76]
    ldr s1, [sp, #72]
    fmul s0, s0, s1
    str s0, [sp, #76]
.l692_17:
    cbz w20, .l692_18
    mov w9, #-2147483648
    cmp w12, w9
    b.ne .l692_19
    cbnz w15, .l692_19
    mov w15, #1
    b .l692_20
.l692_18:
    cmp w0, #0
    cset w9, eq
    b .l692_21
.l692_19:
    mov w9, #2147483647
    cmp w12, w9
    mov w9, #254
    ccmp w15, w9, #0, eq
    cset w15, hi
.l692_20:
    cmp w0, #0
    cset w9, eq
    cbnz w0, .l692_21
    cbz w15, .l692_21
    ldrb w9, [sp, #48]
    tbnz w9, #0, .l692_22
    b .l692_23
.l692_21:
    tbnz w14, #0, .l692_22
    cbz w13, .l692_23
    tbz w9, #0, .l692_24
    lsr w9, w12, #31
    cbnz w20, .l692_25
    tbz w12, #31, .l692_25
    ldr w9, [sp, #48]
    orr w10, w10, w11
    bfi w9, w12, #1, #31
    orr w9, w10, w9
    cmp w9, #0
    cset w9, ne
    b .l692_25
.l692_24:
    cmp w0, #0
    cset w9, gt
.l692_25:
    cbz w9, .l692_23
.l692_22:
    mov x9, xzr
    add x10, sp, #48
.l692_26:
    ldr w11, [x10, x9]
    add x12, x9, #4
    add w11, w11, #1
    str w11, [x10, x9]
    cmp w11, #0
    ccmp x9, #12, #4, eq
    mov x9, x12
    b.ne .l692_26
    ldr w9, [sp, #60]
    cmp w9, #32, lsl #12
    b.lo .l692_23
    lsr w9, w9, #1
    add w8, w8, #1
    str w9, [sp, #60]
.l692_23:
    cmp w8, #4, lsl #12
    b.ge .l692_3
    ldp w11, w9, [sp, #56]
    mov w10, #1073676288
    mov w12, #-16382
    add w10, w10, w8, lsl #16
    cmp w9, #16, lsl #12
    ccmp w8, w12, #0, lo
    ldr w8, [x19]
    csel w10, wzr, w10, eq
    orr w8, w10, w8, lsl #31
    bfxil w8, w9, #0, #16
    ldr x9, [sp, #48]
    orr x8, x11, x8, lsl #32
    stp x9, x8, [sp, #16]
    ldr q0, [sp, #16]
    b .l692_11
.l692_3:
    mov w8, #2130706432
    str w8, [sp, #76]
    str w8, [sp, #72]
    ldr s0, [sp, #76]
    ldr s1, [sp, #72]
    fmul s0, s0, s1
    str s0, [sp, #76]
    ldr w8, [x19]
    cmp w8, #0
    cset w8, eq
    tbnz w0, #31, .l692_27
    adrp x9, .l692_28
    add x9, x9, :lo12:.l692_28
    b .l692_29
.l692_27:
    adrp x9, .l692_30
    add x9, x9, :lo12:.l692_30
.l692_29:
    ldr q0, [x9, w8, uxtw #4]
.l692_11:
    ldp x20, x19, [sp, #96]
    ldr x30, [sp, #64]
    ldp x22, x21, [sp, #80]
    add sp, sp, #112
    ret
    .section .rodata
    .balign 16
.l692_12:
    .xword 0x0000000000000000, 0x8000000000000000
.l692_28:
    .xword 0x0000000000000000, 0xffff000000000000, 0x0000000000000000, 0x7fff000000000000
    .balign 16
.l692_30:
    .xword 0xffffffffffffffff, 0xfffeffffffffffff, 0xffffffffffffffff, 0x7ffeffffffffffff
    .balign 4

__lasm_real_take:
    mov w1, #1
    b __lasm_real_round

__lasm_real_exact:
    mov w1, wzr
    b __lasm_real_round

__lasm_real_log_near:
    sub sp, sp, #208
    stp x20, x19, [sp, #192]
    mov x20, x1
    mov x19, x0
    add x0, sp, #124
    mov w1, #2
    str x30, [sp, #160]
    stp x22, x21, [sp, #176]
    bl __lasm_real_whole
    add x0, sp, #124
    add x1, sp, #124
    mov x2, x20
    mov w3, wzr
    bl __lasm_real_add
    add x0, sp, #124
    add x2, sp, #124
    mov x1, x20
    bl __lasm_real_div
    add x0, sp, #88
    add x1, sp, #124
    add x2, sp, #124
    bl __lasm_real_mul
    ldur q0, [sp, #124]
    ldur q1, [sp, #140]
    ldr w8, [sp, #156]
    stp q0, q1, [sp, #48]
    str w8, [sp, #80]
    cbz w8, .l695_0
    mov w20, #3
.l695_1:
    add x0, sp, #48
    add x1, sp, #48
    add x2, sp, #88
    bl __lasm_real_mul
    add x0, sp, #12
    add x1, sp, #48
    mov w2, w20
    bl __lasm_real_part
    ldr w8, [sp, #128]
    ldr w21, [sp, #16]
    sub w22, w8, #224
    cmp w21, w22
    b.lt .l695_2
    add x0, sp, #124
    add x1, sp, #124
    add x2, sp, #12
    mov w3, wzr
    bl __lasm_real_add
    ldr w8, [sp, #156]
    add w20, w20, #2
    cbnz w8, .l695_1
.l695_2:
    cmp w21, w22
    cset w8, lt
.l695_0:
    ldr w9, [sp, #128]
    ldr w10, [sp, #156]
    ldur q0, [sp, #140]
    ldp x22, x21, [sp, #176]
    ldr x30, [sp, #160]
    add w8, w9, w8
    str w10, [x19, #32]
    str w8, [sp, #128]
    ldur q1, [sp, #124]
    stp q1, q0, [x19]
    ldp x20, x19, [sp, #192]
    add sp, sp, #208
    ret

__lasm_real_grow:
    sub sp, sp, #176
    ldp w10, w9, [x1, #28]
    mov x8, #4751297606875873280
    stp x20, x19, [sp, #160]
    mov x19, x0
    fmov d1, x8
    mov x8, #4318952042648305664
    stp x30, x21, [sp, #144]
    ucvtf d0, w9
    fmul d0, d0, d1
    ucvtf d1, w10
    fadd d0, d0, d1
    fmov d1, x8
    ldr w8, [x1, #4]
    cmn w8, #901
    fmul d0, d0, d1
    b.gt .l696_0
    scvtf d0, wzr
    b .l696_1
.l696_0:
    fneg d1, d0
    ldr w9, [x1]
    add w8, w8, #1023
    lsl x8, x8, #52
    cmp w9, #0
    fcsel d0, d0, d1, eq
    fmov d1, x8
    fmul d0, d0, d1
.l696_1:
    adrp x8, .l696_2
    ldr d1, [x8, :lo12:.l696_2]
    fmul d0, d0, d1
    scvtf d1, wzr
    fcmpe d0, d1
    b.pl .l696_3
    fmov d1, #0.50000000
    fsub d0, d0, d1
    b .l696_4
.l696_3:
    fmov d1, #0.50000000
    fadd d0, d0, d1
.l696_4:
    fcvtzs w20, d0
    ldp q0, q1, [x1]
    ldr w8, [x1, #32]
    stp q0, q1, [sp, #96]
    str w8, [sp, #128]
    cbz w20, .l696_5
    add x0, sp, #48
    mov w1, #1
    bl __lasm_real_constant
    cmp w20, #0
    add x0, sp, #48
    add x1, sp, #48
    cneg w2, w20, mi
    bl __lasm_real_times
    lsr w8, w20, #31
    add x0, sp, #96
    add x1, sp, #96
    add x2, sp, #48
    mov w3, #1
    str w8, [sp, #48]
    bl __lasm_real_add
.l696_5:
    ldr w8, [sp, #128]
    cbz w8, .l696_6
    ldr w8, [sp, #100]
    ldr w9, [sp, #128]
    add x0, sp, #48
    add x1, sp, #48
    add x2, sp, #96
    sub w8, w8, #8
    str w9, [sp, #32]
    str w8, [sp, #100]
    ldp q0, q1, [sp, #96]
    str w9, [sp, #80]
    stp q0, q1, [sp]
    stp q0, q1, [sp, #48]
    bl __lasm_real_mul
    add x0, sp, #48
    add x1, sp, #48
    mov w2, #2
    bl __lasm_real_part
    ldr w8, [sp, #4]
    ldr w9, [sp, #52]
    sub w8, w8, #224
    cmp w9, w8
    b.lt .l696_7
    mov w21, #3
.l696_8:
    mov x0, sp
    mov x1, sp
    add x2, sp, #48
    mov w3, wzr
    bl __lasm_real_add
    add x0, sp, #48
    add x1, sp, #48
    add x2, sp, #96
    bl __lasm_real_mul
    add x0, sp, #48
    add x1, sp, #48
    mov w2, w21
    bl __lasm_real_part
    ldr w8, [sp, #4]
    ldr w9, [sp, #52]
    add w21, w21, #1
    sub w8, w8, #224
    cmp w9, w8
    b.ge .l696_8
.l696_7:
    mov w21, #8
.l696_9:
    add x0, sp, #48
    mov x1, sp
    mov x2, sp
    bl __lasm_real_mul
    ldr w8, [sp, #4]
    mov x0, sp
    mov x1, sp
    add x2, sp, #48
    mov w3, wzr
    add w8, w8, #1
    str w8, [sp, #4]
    bl __lasm_real_add
    subs w21, w21, #1
    b.ne .l696_9
    ldp q0, q1, [sp]
    ldr w8, [sp, #32]
    b .l696_10
.l696_6:
    ldp q0, q1, [sp, #96]
    ldr w8, [sp, #128]
.l696_10:
    stp q0, q1, [x19]
    mov w0, w20
    str w8, [x19, #32]
    ldp x20, x19, [sp, #160]
    ldp x30, x21, [sp, #144]
    add sp, sp, #176
    ret
    .section .rodata
    .balign 8
.l696_2:
    .xword 0x3ff71547652b82fe
    .balign 4

__lasm_real_exp:
    sub sp, sp, #80
    str x30, [sp, #48]
    stp x20, x19, [sp, #64]
    mov x19, x0
    bl __lasm_real_grow
    mov w20, w0
    add x0, sp, #12
    mov w1, #1
    bl __lasm_real_whole
    add x2, sp, #12
    mov x0, x19
    mov x1, x19
    mov w3, wzr
    bl __lasm_real_add
    ldr w8, [x19, #4]
    ldr x30, [sp, #48]
    add w8, w8, w20
    str w8, [x19, #4]
    ldp x20, x19, [sp, #64]
    add sp, sp, #80
    ret

__lasm_real_exp_less:
    sub sp, sp, #80
    str x30, [sp, #48]
    stp x20, x19, [sp, #64]
    mov x19, x0
    bl __lasm_real_grow
    cbz w0, .l698_0
    mov w20, w0
    add x0, sp, #12
    mov w1, #1
    bl __lasm_real_whole
    add x2, sp, #12
    mov x0, x19
    mov x1, x19
    mov w3, wzr
    bl __lasm_real_add
    ldr w8, [x19, #4]
    add x2, sp, #12
    mov x0, x19
    mov x1, x19
    mov w3, #1
    add w8, w8, w20
    str w8, [x19, #4]
    bl __lasm_real_add
.l698_0:
    ldp x20, x19, [sp, #64]
    ldr x30, [sp, #48]
    add sp, sp, #80
    ret

__lasm_real_log_parts:
    sub sp, sp, #208
    stp x30, x21, [sp, #176]
    mov w8, #62258
    ldr w21, [x1, #32]
    ldp q0, q1, [x1]
    movk w8, #46340, lsl #16
    stp x20, x19, [sp, #192]
    ldr w20, [x1, #4]
    mov x19, x0
    cmp w21, w8
    str d8, [sp, #160]
    stp q0, q1, [sp, #112]
    str w21, [sp, #144]
    str wzr, [sp, #116]
    b.hi .l699_0
    fmov d8, #2.00000000
    mov w8, #1
    sub w20, w20, #1
    str w8, [sp, #116]
    b .l699_1
.l699_0:
    fmov d8, #1.00000000
.l699_1:
    add x0, sp, #40
    mov w1, #1
    bl __lasm_real_whole
    add x0, sp, #76
    add x1, sp, #112
    add x2, sp, #40
    mov w3, #1
    bl __lasm_real_add
    ldr w8, [sp, #80]
    cmn w8, #9
    b.gt .l699_2
    add x1, sp, #76
    mov x0, x19
    bl __lasm_real_log_near
    b .l699_3
.l699_2:
    ucvtf d0, w21
    mov x8, #4751297606875873280
    ldr w9, [sp, #140]
    fmov d1, x8
    ldr w8, [sp, #112]
    cmp w8, #0
    fmul d0, d0, d1
    ucvtf d1, w9
    mov x9, #4318952042648305664
    fadd d0, d0, d1
    fmov d1, x9
    fmul d0, d0, d1
    fneg d1, d0
    fcsel d0, d0, d1, eq
    fmul d0, d0, d8
    bl log
    fmov d8, d0
    fneg d0, d0
    bl __extenddftf2
    add x0, sp, #4
    bl __lasm_real_of
    add x0, sp, #4
    add x1, sp, #4
    bl __lasm_real_exp
    add x0, sp, #4
    add x1, sp, #4
    add x2, sp, #112
    bl __lasm_real_mul
    add x0, sp, #4
    add x1, sp, #4
    add x2, sp, #40
    mov w3, #1
    bl __lasm_real_add
    add x0, sp, #76
    add x1, sp, #4
    bl __lasm_real_log_near
    fmov d0, d8
    bl __extenddftf2
    add x0, sp, #4
    bl __lasm_real_of
    add x1, sp, #4
    add x2, sp, #76
    mov x0, x19
    mov w3, wzr
    bl __lasm_real_add
.l699_3:
    mov w0, w20
    ldp x20, x19, [sp, #192]
    ldp x30, x21, [sp, #176]
    ldr d8, [sp, #160]
    add sp, sp, #208
    ret

__lasm_real_log:
    sub sp, sp, #80
    str x30, [sp, #48]
    stp x20, x19, [sp, #64]
    mov x19, x0
    bl __lasm_real_log_parts
    mov w20, w0
    add x0, sp, #12
    mov w1, #1
    bl __lasm_real_constant
    cmp w20, #0
    add x0, sp, #12
    add x1, sp, #12
    cneg w2, w20, mi
    bl __lasm_real_times
    lsr w8, w20, #31
    add x2, sp, #12
    mov x0, x19
    mov x1, x19
    mov w3, wzr
    str w8, [sp, #12]
    bl __lasm_real_add
    ldp x20, x19, [sp, #64]
    ldr x30, [sp, #48]
    add sp, sp, #80
    ret

__lasm_real_log_more:
    sub sp, sp, #80
    ldr w8, [x1, #4]
    stp x20, x19, [sp, #64]
    mov x20, x1
    mov x19, x0
    str x30, [sp, #48]
    cmn w8, #9
    b.gt .l701_0
    mov x0, x19
    mov x1, x20
    ldr x30, [sp, #48]
    ldp x20, x19, [sp, #64]
    add sp, sp, #80
    b __lasm_real_log_near
.l701_0:
    add x0, sp, #12
    mov w1, #1
    bl __lasm_real_whole
    add x0, sp, #12
    add x1, sp, #12
    mov x2, x20
    mov w3, wzr
    bl __lasm_real_add
    add x1, sp, #12
    mov x0, x19
    bl __lasm_real_log
    ldp x20, x19, [sp, #64]
    ldr x30, [sp, #48]
    add sp, sp, #80
    ret

__lasm_real_wave:
    sub sp, sp, #160
    stp x30, x21, [sp, #128]
    mov x21, x1
    stp x20, x19, [sp, #144]
    mov w20, w2
    mov x19, x0
    cbz w2, .l702_0
    ldp q0, q1, [x21]
    ldr w8, [x21, #32]
    str w8, [sp, #80]
    stp q0, q1, [sp, #48]
    b .l702_1
.l702_0:
    add x0, sp, #48
    mov w1, #1
    bl __lasm_real_whole
.l702_1:
    ldp q0, q1, [sp, #48]
    add x0, sp, #92
    ldr w8, [sp, #80]
    mov x1, x21
    mov x2, x21
    stp q0, q1, [sp]
    str w8, [sp, #32]
    bl __lasm_real_mul
    ldr w8, [sp, #124]
    mov w9, #1
    str w9, [sp, #92]
    cbz w8, .l702_2
    add x0, sp, #48
    add x1, sp, #48
    add x2, sp, #92
    add w21, w20, #2
    bl __lasm_real_mul
    madd w2, w21, w20, w21
    add x0, sp, #48
    add x1, sp, #48
    bl __lasm_real_part
    ldr w8, [sp, #4]
    ldr w9, [sp, #52]
    sub w8, w8, #224
    cmp w9, w8
    b.lt .l702_2
    add w20, w20, #3
.l702_3:
    mov x0, sp
    mov x1, sp
    add x2, sp, #48
    mov w3, wzr
    bl __lasm_real_add
    add x0, sp, #48
    add x1, sp, #48
    add x2, sp, #92
    bl __lasm_real_mul
    madd w2, w20, w20, w20
    add x0, sp, #48
    add x1, sp, #48
    bl __lasm_real_part
    ldr w8, [sp, #4]
    ldr w9, [sp, #52]
    add w20, w20, #2
    sub w8, w8, #224
    cmp w9, w8
    b.ge .l702_3
.l702_2:
    ldp q0, q1, [sp]
    ldr w8, [sp, #32]
    ldp x30, x21, [sp, #128]
    str w8, [x19, #32]
    stp q0, q1, [x19]
    ldp x20, x19, [sp, #144]
    add sp, sp, #160
    ret

__lasm_real_atan:
    sub sp, sp, #272
    ldp q0, q1, [x1]
    ldr w8, [x1, #32]
    ldr w9, [x1, #32]
    stp x22, x21, [sp, #240]
    add x21, sp, #160
    stp x20, x19, [sp, #256]
    mov x19, x0
    str x29, [sp, #208]
    stp x30, x23, [sp, #224]
    stp q0, q1, [x21]
    str w8, [sp, #192]
    cbz w9, .l703_0
    ldp w22, w23, [sp, #160]
    str wzr, [sp, #160]
    cmp w23, #1
    b.lt .l703_1
    add x0, sp, #124
    mov w1, #1
    bl __lasm_real_whole
    add x0, sp, #160
    add x1, sp, #124
    add x2, sp, #160
    bl __lasm_real_div
    ldr w20, [sp, #164]
    b .l703_2
.l703_0:
    ldp q1, q0, [x1]
    ldr w8, [x1, #32]
    b .l703_3
.l703_1:
    mov w20, w23
.l703_2:
    add x0, sp, #124
    mov w1, wzr
    bl __lasm_real_whole
    cmn w20, #15
    b.lt .l703_4
    ldp w9, w8, [sp, #188]
    ucvtf d0, w8
    mov x8, #4751297606875873280
    fmov d1, x8
    ldr w8, [sp, #160]
    cmp w8, #0
    add w8, w20, #1023
    fmul d0, d0, d1
    ucvtf d1, w9
    mov x9, #4318952042648305664
    lsl x8, x8, #52
    fadd d0, d0, d1
    fmov d1, x9
    fmul d0, d0, d1
    fneg d1, d0
    fcsel d0, d0, d1, eq
    fmov d1, x8
    fmul d0, d0, d1
    bl atan
    bl __extenddftf2
    add x0, sp, #124
    bl __lasm_real_of
    add x0, sp, #88
    add x1, sp, #124
    mov w2, #1
    bl __lasm_real_wave
    add x0, sp, #48
    add x1, sp, #124
    mov w2, wzr
    bl __lasm_real_wave
    add x0, sp, #12
    add x1, sp, #160
    add x2, sp, #48
    bl __lasm_real_mul
    add x0, sp, #12
    add x1, sp, #12
    add x2, sp, #88
    mov w3, #1
    bl __lasm_real_add
    add x0, sp, #160
    add x1, sp, #160
    add x2, sp, #88
    bl __lasm_real_mul
    add x0, sp, #160
    add x1, sp, #160
    add x2, sp, #48
    mov w3, wzr
    bl __lasm_real_add
    add x0, sp, #160
    add x1, sp, #12
    add x2, sp, #160
    bl __lasm_real_div
.l703_4:
    ldr w8, [sp, #192]
    cbz w8, .l703_5
    ldp q0, q1, [x21]
    add x0, sp, #88
    ldr w8, [sp, #192]
    add x1, sp, #160
    add x2, sp, #160
    stp q0, q1, [sp, #48]
    str w8, [sp, #80]
    bl __lasm_real_mul
    mov w8, #1
    add x0, sp, #48
    add x1, sp, #48
    add x2, sp, #88
    str w8, [sp, #88]
    bl __lasm_real_mul
    add x0, sp, #12
    add x1, sp, #48
    mov w2, #3
    bl __lasm_real_part
    ldr w8, [sp, #164]
    ldr w9, [sp, #16]
    sub w8, w8, #224
    cmp w9, w8
    b.lt .l703_5
    mov w20, #5
.l703_6:
    add x0, sp, #160
    add x1, sp, #160
    add x2, sp, #12
    mov w3, wzr
    bl __lasm_real_add
    add x0, sp, #48
    add x1, sp, #48
    add x2, sp, #88
    bl __lasm_real_mul
    add x0, sp, #12
    add x1, sp, #48
    mov w2, w20
    bl __lasm_real_part
    ldr w8, [sp, #164]
    ldr w9, [sp, #16]
    add w20, w20, #2
    sub w8, w8, #224
    cmp w9, w8
    b.ge .l703_6
.l703_5:
    add x0, sp, #160
    add x1, sp, #160
    add x2, sp, #124
    mov w3, wzr
    bl __lasm_real_add
    cmp w23, #1
    b.lt .l703_7
    add x0, sp, #124
    mov w1, wzr
    bl __lasm_real_constant
    add x0, sp, #160
    add x1, sp, #124
    add x2, sp, #160
    mov w3, #1
    bl __lasm_real_add
.l703_7:
    str w22, [sp, #160]
    ldr w8, [sp, #192]
    ldp q1, q0, [x21]
.l703_3:
    str w8, [x19, #32]
    ldp x22, x21, [sp, #240]
    stp q1, q0, [x19]
    ldr x29, [sp, #208]
    ldp x20, x19, [sp, #256]
    ldp x30, x23, [sp, #224]
    add sp, sp, #272
    ret

__lasm_real_turns:
    sub sp, sp, #224
    stp x30, x21, [sp, #192]
    stp x20, x19, [sp, #208]
    mov x19, x0
    bl __lasm_real_of
    ldr w8, [x19, #4]
    tbnz w8, #31, .l704_0
    mov x9, xzr
    add x10, sp, #176
.l704_1:
    add x11, x19, x9
    ldr w11, [x11, #20]
    str w11, [x10, x9]
    add x9, x9, #4
    cmp x9, #16
    b.ne .l704_1
    sub w10, w8, #130
    mov x9, xzr
    add x11, sp, #92
    lsr w10, w10, #5
.l704_2:
    str wzr, [x11, x9]
    add x9, x9, #4
    cmp x9, #84
    b.ne .l704_2
    cmp w8, #162
    mov x9, xzr
    adrp x11, __lasm_real_two_over_pi
    add x11, x11, :lo12:__lasm_real_two_over_pi
    csel w10, w10, wzr, gt
    add x13, sp, #92
    add w12, w10, #15
    add x14, sp, #176
    add x15, sp, #92
.l704_3:
    sub x17, x12, x9
    mov x16, xzr
    mov x18, xzr
    ldr w17, [x11, x17, lsl #2]
.l704_4:
    ldr w1, [x15, x16]
    ldr w0, [x14, x16]
    add x18, x18, x1
    umaddl x18, w0, w17, x18
    str w18, [x15, x16]
    add x16, x16, #4
    lsr x18, x18, #32
    cmp x16, #16
    b.ne .l704_4
    add x16, x13, x9, lsl #2
    add x9, x9, #1
    add x15, x15, #4
    cmp x9, #16
    str w18, [x16, #16]
    b.ne .l704_3
    lsl w9, w10, #5
    add x11, sp, #92
    sub w8, w9, w8
    add w9, w8, #640
    add w8, w8, #671
    cmp w9, #0
    csel w10, w8, w9, lt
    asr w8, w10, #5
    and w12, w10, #0xffffffe0
    ldr w13, [x11, w8, sxtw #2]
    subs w8, w9, w12
    sbfx x12, x10, #5, #27
    mov w9, #32
    lsr w13, w13, w8
    b.eq .l704_5
    add x10, x11, x12, lsl #2
    neg w14, w8
    sub w9, w9, w8
    ldr w10, [x10, #4]
    lsl w14, w10, w14
    b .l704_6
.l704_0:
    mov w0, wzr
    b .l704_7
.l704_5:
    mov w14, wzr
.l704_6:
    add x12, x11, x12, lsl #2
    mov x10, xzr
    orr w11, w14, w13
    add x13, sp, #44
.l704_8:
    add x14, x12, x10
    cbz w8, .l704_9
    ldp w14, w15, [x14, #-48]
    lsl w15, w15, w9
    lsr w14, w14, w8
    orr w14, w14, w15
    b .l704_10
.l704_9:
    ldur w14, [x14, #-48]
.l704_10:
    str w14, [x13, x10]
    add x10, x10, #4
    cmp x10, #48
    b.ne .l704_8
    ldr w8, [sp, #88]
    and w20, w11, #0x3
    tbz w8, #31, .l704_11
    mov x9, xzr
    mov w11, #1
    add x10, sp, #44
.l704_12:
    ldr w12, [x10, x9]
    mvn w12, w12
    add x11, x11, x12
    str w11, [x10, x9]
    add x9, x9, #4
    lsr x11, x11, #32
    cmp x9, #48
    b.ne .l704_12
    add w20, w20, #1
.l704_11:
    lsr w8, w8, #31
    mov x9, xzr
    add x10, sp, #44
.l704_13:
    add x11, x10, x9, lsl #2
    ldr w11, [x11, #44]
    cbnz w11, .l704_14
    sub x9, x9, #1
    cmn x9, #5
    b.ne .l704_13
    mov w9, #5
    b .l704_15
.l704_14:
    neg w9, w9
.l704_15:
    neg w11, w9
    add x12, sp, #44
    mov x10, xzr
    add x11, x12, w11, sxtw #2
    add x11, x11, #20
.l704_16:
    ldr w12, [x11, x10]
    add x13, x19, x10
    add x10, x10, #4
    cmp x10, #28
    str w12, [x13, #8]
    b.ne .l704_16
    ldr w10, [x19, #32]
    clz w10, w10
    cbz w10, .l704_17
    neg w12, w9
    add x13, sp, #44
    ubfiz x15, x9, #2, #32
    add x13, x13, w12, sxtw #2
    mov w14, #32
    mov x11, xzr
    sub w12, w14, w10
    add x14, x19, #32
    sub x15, x15, #44
    add x13, x13, #40
.l704_18:
    cmp x15, x11
    b.ne .l704_19
    mov w16, wzr
    b .l704_20
.l704_19:
    ldr w16, [x13, x11]
.l704_20:
    ldr w17, [x14, x11]
    lsr w16, w16, w12
    lsl w17, w17, w10
    orr w16, w16, w17
    str w16, [x14, x11]
    sub x11, x11, #4
    cmn x11, #28
    b.ne .l704_18
.l704_17:
    add w9, w10, w9, lsl #5
    ldr w21, [x19]
    add x0, sp, #8
    mov w1, wzr
    neg w9, w9
    stp w8, w9, [x19]
    bl __lasm_real_constant
    add x2, sp, #8
    mov x0, x19
    mov x1, x19
    bl __lasm_real_mul
    cbz w21, .l704_21
    ldr w8, [x19]
    neg w20, w20
    eor w8, w8, #0x1
    str w8, [x19]
.l704_21:
    and w0, w20, #0x3
.l704_7:
    ldp x20, x19, [sp, #208]
    ldp x30, x21, [sp, #192]
    add sp, sp, #224
    ret

expl:
    sub sp, sp, #96
    str q0, [sp, #16]
    mov x9, #9223090561878065152
    ldr x8, [sp, #24]
    str x30, [sp, #80]
    bics xzr, x9, x8
    b.ne .l705_0
    mov v1.16b, v0.16b
    str q0, [sp]
    bl __eqtf2
    cmp w0, #0
    b.eq .l705_1
    ldr q0, [sp]
    mov v1.16b, v0.16b
    bl __addtf3
    b .l705_2
.l705_0:
    add x0, sp, #44
    bl __lasm_real_of
    ldr w8, [sp, #48]
    mov w9, #15
    add x0, sp, #44
    add x1, sp, #44
    cmp w8, #15
    csel w8, w8, w9, lt
    str w8, [sp, #48]
    bl __lasm_real_exp
    add x0, sp, #44
    mov w1, #1
    bl __lasm_real_round
.l705_2:
    ldr x30, [sp, #80]
    add sp, sp, #96
    ret
.l705_1:
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp]
    bl __gttf2
    ldr q0, [sp]
    cmp w0, #0
    b.gt .l705_2
    mov w0, wzr
    bl __floatsitf
    b .l705_2

expm1l:
    sub sp, sp, #96
    str q0, [sp, #16]
    mov x9, #9223090561878065152
    ldr x8, [sp, #24]
    str x30, [sp, #80]
    bics xzr, x9, x8
    b.ne .l706_0
    mov v1.16b, v0.16b
    str q0, [sp]
    bl __eqtf2
    cmp w0, #0
    b.eq .l706_1
    ldr q0, [sp]
    mov v1.16b, v0.16b
    bl __addtf3
    b .l706_2
.l706_0:
    add x0, sp, #44
    bl __lasm_real_of
    ldp w9, w8, [sp, #44]
    mov w10, #15
    add x0, sp, #44
    add x1, sp, #44
    cmp w8, #15
    csel w10, w8, w10, lt
    cmp w8, #9
    mov w8, #9
    ccmp w9, #0, #4, gt
    csel w8, w8, w10, ne
    str w8, [sp, #48]
    bl __lasm_real_exp_less
    add x0, sp, #44
    mov w1, #1
    bl __lasm_real_round
.l706_2:
    ldr x30, [sp, #80]
    add sp, sp, #96
    ret
.l706_1:
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp]
    bl __gttf2
    ldr q0, [sp]
    cmp w0, #0
    b.gt .l706_2
    mov w0, #-1
    bl __floatsitf
    b .l706_2

exp2l:
    sub sp, sp, #128
    str q0, [sp, #16]
    mov x9, #9223090561878065152
    ldr x8, [sp, #24]
    stp x30, x19, [sp, #112]
    bics xzr, x9, x8
    b.ne .l707_0
    mov v1.16b, v0.16b
    str q0, [sp]
    bl __eqtf2
    cmp w0, #0
    b.eq .l707_1
    ldr q0, [sp]
    mov v1.16b, v0.16b
    bl __addtf3
    b .l707_2
.l707_0:
    add x0, sp, #76
    bl __lasm_real_of
    ldp w9, w8, [sp, #104]
    ucvtf d0, w8
    mov x8, #4751297606875873280
    fmov d1, x8
    mov x8, #4318952042648305664
    fmul d0, d0, d1
    ucvtf d1, w9
    ldr w9, [sp, #80]
    cmp w9, #15
    fadd d0, d0, d1
    fmov d1, x8
    mov w8, #15
    csel w8, w9, w8, lt
    cmn w9, #901
    str w8, [sp, #80]
    fmul d0, d0, d1
    b.gt .l707_3
    scvtf d0, wzr
    b .l707_4
.l707_1:
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp]
    bl __gttf2
    ldr q0, [sp]
    cmp w0, #0
    b.gt .l707_2
    mov w0, wzr
    bl __floatsitf
    b .l707_2
.l707_3:
    fneg d1, d0
    ldr w9, [sp, #76]
    add w8, w8, #1023
    lsl x8, x8, #52
    cmp w9, #0
    fcsel d0, d0, d1, eq
    fmov d1, x8
    fmul d0, d0, d1
.l707_4:
    fcvtzs w19, d0
    add x0, sp, #40
    mov w1, w19
    bl __lasm_real_whole
    add x0, sp, #76
    add x1, sp, #76
    add x2, sp, #40
    mov w3, #1
    bl __lasm_real_add
    add x0, sp, #40
    mov w1, #1
    bl __lasm_real_constant
    add x0, sp, #76
    add x1, sp, #76
    add x2, sp, #40
    bl __lasm_real_mul
    add x0, sp, #76
    add x1, sp, #76
    bl __lasm_real_exp
    ldr w8, [sp, #80]
    add x0, sp, #76
    mov w1, #1
    add w8, w8, w19
    str w8, [sp, #80]
    bl __lasm_real_round
.l707_2:
    ldp x30, x19, [sp, #112]
    add sp, sp, #128
    ret

exp10l:
    sub sp, sp, #128
    str q0, [sp, #16]
    mov x9, #9223090561878065152
    ldr x8, [sp, #24]
    str x30, [sp, #112]
    bics xzr, x9, x8
    b.ne .l708_0
    mov v1.16b, v0.16b
    str q0, [sp]
    bl __eqtf2
    cmp w0, #0
    b.eq .l708_1
    ldr q0, [sp]
    mov v1.16b, v0.16b
    bl __addtf3
    b .l708_2
.l708_0:
    add x0, sp, #76
    bl __lasm_real_of
    ldr w8, [sp, #80]
    mov w9, #15
    add x0, sp, #40
    mov w1, wzr
    cmp w8, #15
    csel w8, w8, w9, lt
    str w8, [sp, #80]
    bl __lasm_real_whole
    add x0, sp, #76
    add x1, sp, #76
    add x2, sp, #40
    mov w3, #1
    bl __lasm_real_add
    add x0, sp, #40
    mov w1, #2
    bl __lasm_real_constant
    add x0, sp, #76
    add x1, sp, #76
    add x2, sp, #40
    bl __lasm_real_mul
    add x0, sp, #76
    add x1, sp, #76
    bl __lasm_real_exp
    add x0, sp, #76
    mov w1, #1
    bl __lasm_real_round
.l708_2:
    ldr x30, [sp, #112]
    add sp, sp, #128
    ret
.l708_1:
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp]
    bl __gttf2
    ldr q0, [sp]
    cmp w0, #0
    b.gt .l708_2
    mov w0, wzr
    bl __floatsitf
    b .l708_2

pow10l:
    sub sp, sp, #128
    str q0, [sp, #16]
    mov x9, #9223090561878065152
    ldr x8, [sp, #24]
    str x30, [sp, #112]
    bics xzr, x9, x8
    b.ne .l709_0
    mov v1.16b, v0.16b
    str q0, [sp]
    bl __eqtf2
    cmp w0, #0
    b.eq .l709_1
    ldr q0, [sp]
    mov v1.16b, v0.16b
    bl __addtf3
    b .l709_2
.l709_0:
    add x0, sp, #76
    bl __lasm_real_of
    ldr w8, [sp, #80]
    mov w9, #15
    add x0, sp, #40
    mov w1, wzr
    cmp w8, #15
    csel w8, w8, w9, lt
    str w8, [sp, #80]
    bl __lasm_real_whole
    add x0, sp, #76
    add x1, sp, #76
    add x2, sp, #40
    mov w3, #1
    bl __lasm_real_add
    add x0, sp, #40
    mov w1, #2
    bl __lasm_real_constant
    add x0, sp, #76
    add x1, sp, #76
    add x2, sp, #40
    bl __lasm_real_mul
    add x0, sp, #76
    add x1, sp, #76
    bl __lasm_real_exp
    add x0, sp, #76
    mov w1, #1
    bl __lasm_real_round
.l709_2:
    ldr x30, [sp, #112]
    add sp, sp, #128
    ret
.l709_1:
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp]
    bl __gttf2
    ldr q0, [sp]
    cmp w0, #0
    b.gt .l709_2
    mov w0, wzr
    bl __floatsitf
    b .l709_2

logl:
    sub sp, sp, #96
    mov v1.16b, v0.16b
    str x30, [sp, #80]
    str q0, [sp, #16]
    bl __netf2
    cmp w0, #0
    b.ne .l710_0
    adrp x8, .l710_1
    ldr q0, [sp, #16]
    ldr q1, [x8, :lo12:.l710_1]
    bl __netf2
    cmp w0, #0
    b.ne .l710_2
.l710_0:
    ldr q0, [sp, #16]
    mov v1.16b, v0.16b
    bl __addtf3
.l710_3:
    ldr x30, [sp, #80]
    add sp, sp, #96
    ret
.l710_2:
    mov w0, wzr
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp, #16]
    bl __gttf2
    cmp w0, #0
    b.le .l710_4
    ldr q0, [sp, #16]
    add x0, sp, #44
    bl __lasm_real_of
    add x0, sp, #44
    add x1, sp, #44
    bl __lasm_real_log
    add x0, sp, #44
    mov w1, #1
    bl __lasm_real_round
    b .l710_3
.l710_4:
    mov w0, wzr
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp, #16]
    bl __netf2
    cmp w0, #0
    b.ne .l710_5
    mov w0, #-1
    bl __floatsitf
    str q0, [sp]
    ldr q0, [sp, #16]
    mov v1.16b, v0.16b
    bl __multf3
    mov v1.16b, v0.16b
    ldr q0, [sp]
    b .l710_6
.l710_5:
    ldr q0, [sp, #16]
    mov v1.16b, v0.16b
    bl __subtf3
    adrp x8, .l710_7
    ldr q1, [x8, :lo12:.l710_7]
.l710_6:
    bl __divtf3
    b .l710_3
    .section .rodata
    .balign 16
.l710_1:
    .xword 0x0000000000000000, 0x7fff000000000000
.l710_7:
    .xword 0x0000000000000000, 0x0000000000000000
    .balign 4

log10l:
    sub sp, sp, #128
    mov v1.16b, v0.16b
    str x30, [sp, #112]
    str q0, [sp, #16]
    bl __netf2
    cmp w0, #0
    b.ne .l711_0
    adrp x8, .l711_1
    ldr q0, [sp, #16]
    ldr q1, [x8, :lo12:.l711_1]
    bl __netf2
    cmp w0, #0
    b.ne .l711_2
.l711_0:
    ldr q0, [sp, #16]
    mov v1.16b, v0.16b
    bl __addtf3
.l711_3:
    ldr x30, [sp, #112]
    add sp, sp, #128
    ret
.l711_2:
    mov w0, wzr
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp, #16]
    bl __gttf2
    cmp w0, #0
    b.le .l711_4
    ldr q0, [sp, #16]
    add x0, sp, #76
    bl __lasm_real_of
    add x0, sp, #76
    add x1, sp, #76
    bl __lasm_real_log
    add x0, sp, #40
    mov w1, #2
    bl __lasm_real_constant
    add x0, sp, #76
    add x1, sp, #76
    add x2, sp, #40
    bl __lasm_real_div
    add x0, sp, #76
    mov w1, #1
    bl __lasm_real_round
    b .l711_3
.l711_4:
    mov w0, wzr
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp, #16]
    bl __netf2
    cmp w0, #0
    b.ne .l711_5
    mov w0, #-1
    bl __floatsitf
    str q0, [sp]
    ldr q0, [sp, #16]
    mov v1.16b, v0.16b
    bl __multf3
    mov v1.16b, v0.16b
    ldr q0, [sp]
    b .l711_6
.l711_5:
    ldr q0, [sp, #16]
    mov v1.16b, v0.16b
    bl __subtf3
    adrp x8, .l711_7
    ldr q1, [x8, :lo12:.l711_7]
.l711_6:
    bl __divtf3
    b .l711_3
    .section .rodata
    .balign 16
.l711_1:
    .xword 0x0000000000000000, 0x7fff000000000000
.l711_7:
    .xword 0x0000000000000000, 0x0000000000000000
    .balign 4

log2l:
    sub sp, sp, #128
    mov v1.16b, v0.16b
    stp x30, x19, [sp, #112]
    str q0, [sp, #16]
    bl __netf2
    cmp w0, #0
    b.ne .l712_0
    adrp x8, .l712_1
    ldr q0, [sp, #16]
    ldr q1, [x8, :lo12:.l712_1]
    bl __netf2
    cmp w0, #0
    b.ne .l712_2
.l712_0:
    ldr q0, [sp, #16]
    mov v1.16b, v0.16b
    bl __addtf3
.l712_3:
    ldp x30, x19, [sp, #112]
    add sp, sp, #128
    ret
.l712_2:
    mov w0, wzr
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp, #16]
    bl __gttf2
    cmp w0, #0
    b.le .l712_4
    ldr q0, [sp, #16]
    add x0, sp, #76
    bl __lasm_real_of
    add x0, sp, #76
    add x1, sp, #76
    bl __lasm_real_log_parts
    mov w19, w0
    add x0, sp, #40
    mov w1, #1
    bl __lasm_real_constant
    add x0, sp, #76
    add x1, sp, #76
    add x2, sp, #40
    bl __lasm_real_div
    add x0, sp, #40
    mov w1, w19
    bl __lasm_real_whole
    add x0, sp, #76
    add x1, sp, #76
    add x2, sp, #40
    mov w3, wzr
    bl __lasm_real_add
    add x0, sp, #76
    mov w1, #1
    bl __lasm_real_round
    b .l712_3
.l712_4:
    mov w0, wzr
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp, #16]
    bl __netf2
    cmp w0, #0
    b.ne .l712_5
    mov w0, #-1
    bl __floatsitf
    str q0, [sp]
    ldr q0, [sp, #16]
    mov v1.16b, v0.16b
    bl __multf3
    mov v1.16b, v0.16b
    ldr q0, [sp]
    b .l712_6
.l712_5:
    ldr q0, [sp, #16]
    mov v1.16b, v0.16b
    bl __subtf3
    adrp x8, .l712_7
    ldr q1, [x8, :lo12:.l712_7]
.l712_6:
    bl __divtf3
    b .l712_3
    .section .rodata
    .balign 16
.l712_1:
    .xword 0x0000000000000000, 0x7fff000000000000
.l712_7:
    .xword 0x0000000000000000, 0x0000000000000000
    .balign 4

log1pl:
    sub sp, sp, #112
    mov w0, wzr
    str x30, [sp, #96]
    str q0, [sp, #32]
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp, #32]
    bl __eqtf2
    cmp w0, #0
    b.ne .l713_0
    ldr q0, [sp, #32]
    b .l713_1
.l713_0:
    mov w0, #1
    bl __floatsitf
    ldr q1, [sp, #32]
    bl __addtf3
    mov v1.16b, v0.16b
    str q0, [sp, #16]
    bl __netf2
    cmp w0, #0
    b.ne .l713_2
    adrp x8, .l713_3
    ldr q0, [sp, #16]
    ldr q1, [x8, :lo12:.l713_3]
    bl __netf2
    cmp w0, #0
    b.ne .l713_4
.l713_2:
    ldr q0, [sp, #16]
    mov v1.16b, v0.16b
    bl __addtf3
.l713_5:
    str q0, [sp, #16]
    ldr q0, [sp, #32]
    mov v1.16b, v0.16b
    bl __eqtf2
    ldr q0, [sp, #16]
    cmp w0, #0
    b.eq .l713_1
    ldr q0, [sp, #32]
    mov v1.16b, v0.16b
    bl __addtf3
    b .l713_1
.l713_4:
    mov w0, wzr
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp, #16]
    bl __gttf2
    cmp w0, #0
    b.le .l713_6
    ldr q0, [sp, #32]
    add x0, sp, #60
    bl __lasm_real_of
    add x0, sp, #60
    add x1, sp, #60
    bl __lasm_real_log_more
    add x0, sp, #60
    mov w1, #1
    bl __lasm_real_round
.l713_1:
    ldr x30, [sp, #96]
    add sp, sp, #112
    ret
.l713_6:
    mov w0, wzr
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp, #16]
    bl __netf2
    cmp w0, #0
    b.ne .l713_7
    mov w0, #-1
    bl __floatsitf
    str q0, [sp]
    ldr q0, [sp, #16]
    mov v1.16b, v0.16b
    bl __multf3
    mov v1.16b, v0.16b
    ldr q0, [sp]
    b .l713_8
.l713_7:
    ldr q0, [sp, #16]
    mov v1.16b, v0.16b
    bl __subtf3
    adrp x8, .l713_9
    ldr q1, [x8, :lo12:.l713_9]
.l713_8:
    bl __divtf3
    b .l713_5
    .section .rodata
    .balign 16
.l713_3:
    .xword 0x0000000000000000, 0x7fff000000000000
.l713_9:
    .xword 0x0000000000000000, 0x0000000000000000
    .balign 4

__lasm_wave_of:
    sub sp, sp, #112
    stp x30, x21, [sp, #80]
    mov x21, x0
    add x0, sp, #44
    stp x20, x19, [sp, #96]
    mov x19, x1
    bl __lasm_real_turns
    mov w20, w0
    cbz x21, .l714_0
    mov w8, #1
    add x0, sp, #8
    add x1, sp, #44
    bic w2, w8, w20
    bl __lasm_real_wave
    ldr w8, [sp, #8]
    add x0, sp, #8
    mov w1, #1
    eor w8, w8, w20, lsr #1
    str w8, [sp, #8]
    bl __lasm_real_round
    str q0, [x21]
.l714_0:
    cbz x19, .l714_1
    add x0, sp, #8
    add x1, sp, #44
    and w2, w20, #0x1
    bl __lasm_real_wave
    sub w8, w20, #1
    add x0, sp, #8
    mov w1, #1
    cmp w8, #2
    ldr w8, [sp, #8]
    cset w9, lo
    eor w8, w8, w9
    str w8, [sp, #8]
    bl __lasm_real_round
    str q0, [x19]
.l714_1:
    ldp x20, x19, [sp, #96]
    ldp x30, x21, [sp, #80]
    add sp, sp, #112
    ret

sinl:
    sub sp, sp, #64
    stp q0, q0, [sp, #16]
    mov x9, #9223090561878065152
    ldr x8, [sp, #24]
    str x30, [sp, #48]
    str q0, [sp]
    bics xzr, x9, x8
    b.eq .l715_0
    mov w0, wzr
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp]
    bl __netf2
    cmp w0, #0
    b.ne .l715_1
.l715_0:
    mov w0, wzr
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp]
    bl __eqtf2
    cmp w0, #0
    b.ne .l715_2
    ldr q0, [sp]
    b .l715_3
.l715_2:
    ldr q0, [sp]
    mov v1.16b, v0.16b
    bl __subtf3
    b .l715_3
.l715_1:
    ldr q0, [sp]
    add x0, sp, #32
    mov x1, xzr
    bl __lasm_wave_of
    ldr q0, [sp, #32]
.l715_3:
    ldr x30, [sp, #48]
    add sp, sp, #64
    ret

cosl:
    sub sp, sp, #48
    stp q0, q0, [sp]
    mov x9, #9223090561878065152
    ldr x8, [sp, #8]
    str x30, [sp, #32]
    bics xzr, x9, x8
    b.ne .l716_0
    mov v1.16b, v0.16b
    bl __subtf3
    b .l716_1
.l716_0:
    add x1, sp, #16
    mov x0, xzr
    bl __lasm_wave_of
    ldr q0, [sp, #16]
.l716_1:
    ldr x30, [sp, #32]
    add sp, sp, #48
    ret

sincosl:
    sub sp, sp, #64
    stp q0, q0, [sp]
    mov x9, #9223090561878065152
    ldr x8, [sp, #24]
    stp x20, x19, [sp, #48]
    mov x19, x1
    mov x20, x0
    str x30, [sp, #32]
    bics xzr, x9, x8
    b.eq .l717_0
    mov w0, wzr
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp]
    bl __netf2
    cmp w0, #0
    b.ne .l717_1
.l717_0:
    mov w0, wzr
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp]
    bl __eqtf2
    ldr q0, [sp]
    cmp w0, #0
    b.eq .l717_2
    ldr q0, [sp]
    mov v1.16b, v0.16b
    bl __subtf3
.l717_2:
    mov w0, wzr
    str q0, [x20]
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp]
    bl __netf2
    cmp w0, #0
    b.ne .l717_3
    mov w0, #1
    bl __floatsitf
    b .l717_4
.l717_3:
    ldr q0, [sp]
    mov v1.16b, v0.16b
    bl __subtf3
.l717_4:
    str q0, [x19]
    ldp x20, x19, [sp, #48]
    ldr x30, [sp, #32]
    add sp, sp, #64
    ret
.l717_1:
    mov x0, x20
    mov x1, x19
    ldr q0, [sp]
    ldp x20, x19, [sp, #48]
    ldr x30, [sp, #32]
    add sp, sp, #64
    b __lasm_wave_of

tanl:
    sub sp, sp, #160
    stp q0, q0, [sp]
    mov x9, #9223090561878065152
    ldr x8, [sp, #24]
    stp x30, x19, [sp, #144]
    bics xzr, x9, x8
    b.eq .l718_0
    mov w0, wzr
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp]
    bl __netf2
    cmp w0, #0
    b.ne .l718_1
.l718_0:
    mov w0, wzr
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp]
    bl __eqtf2
    cmp w0, #0
    b.ne .l718_2
    ldr q0, [sp]
    b .l718_3
.l718_2:
    ldr q0, [sp]
    mov v1.16b, v0.16b
    bl __subtf3
    b .l718_3
.l718_1:
    ldr q0, [sp]
    add x0, sp, #108
    bl __lasm_real_turns
    mov w19, w0
    add x0, sp, #72
    add x1, sp, #108
    mov w2, #1
    bl __lasm_real_wave
    add x0, sp, #36
    add x1, sp, #108
    mov w2, wzr
    bl __lasm_real_wave
    add x0, sp, #108
    tbnz w19, #0, .l718_4
    add x1, sp, #72
    add x2, sp, #36
    bl __lasm_real_div
    b .l718_5
.l718_4:
    add x1, sp, #36
    add x2, sp, #72
    bl __lasm_real_div
    ldr w8, [sp, #108]
    eor w8, w8, #0x1
    str w8, [sp, #108]
.l718_5:
    add x0, sp, #108
    mov w1, #1
    bl __lasm_real_round
.l718_3:
    ldp x30, x19, [sp, #144]
    add sp, sp, #160
    ret

atanl:
    sub sp, sp, #96
    mov v1.16b, v0.16b
    str x30, [sp, #80]
    str q0, [sp]
    bl __netf2
    cmp w0, #0
    b.ne .l719_0
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp]
    bl __netf2
    cmp w0, #0
    b.ne .l719_1
.l719_0:
    ldr q0, [sp]
    mov v1.16b, v0.16b
    bl __addtf3
    b .l719_2
.l719_1:
    ldr q0, [sp]
    mov x9, #9223090561878065152
    str q0, [sp, #16]
    ldr x8, [sp, #24]
    bics xzr, x9, x8
    b.ne .l719_3
    ldr q0, [sp]
    mov v1.16b, v0.16b
    bl __netf2
    cmp w0, #0
    b.eq .l719_4
.l719_3:
    ldr q0, [sp]
    add x0, sp, #44
    bl __lasm_real_of
    add x0, sp, #44
    add x1, sp, #44
    bl __lasm_real_atan
    b .l719_5
.l719_4:
    add x0, sp, #44
    mov w1, wzr
    bl __lasm_real_constant
    mov w0, wzr
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp]
    bl __lttf2
    cmp w0, #0
    cset w8, lt
    str w8, [sp, #44]
.l719_5:
    add x0, sp, #44
    mov w1, #1
    bl __lasm_real_round
.l719_2:
    ldr x30, [sp, #80]
    add sp, sp, #96
    ret

atan2l:
    sub sp, sp, #224
    stp q1, q0, [sp]
    mov v0.16b, v1.16b
    str x30, [sp, #192]
    stp x20, x19, [sp, #208]
    bl __netf2
    cmp w0, #0
    b.ne .l720_0
    ldr q0, [sp, #16]
    mov v1.16b, v0.16b
    bl __eqtf2
    cmp w0, #0
    b.eq .l720_1
.l720_0:
    ldp q0, q1, [sp]
    bl __addtf3
.l720_2:
    ldp x20, x19, [sp, #208]
    ldr x30, [sp, #192]
    add sp, sp, #224
    ret
.l720_1:
    ldp q0, q1, [sp]
    add x0, sp, #144
    mov w1, wzr
    stp q0, q1, [sp, #32]
    ldr x19, [sp, #56]
    ldr x20, [sp, #40]
    bl __lasm_real_constant
    mov w0, wzr
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp, #16]
    bl __eqtf2
    cmp w0, #0
    b.ne .l720_3
.l720_4:
    mov x8, #9223090561878065152
    bics xzr, x8, x19
    b.ne .l720_5
    ldr q0, [sp, #16]
    mov v1.16b, v0.16b
    bl __netf2
    cmp w0, #0
    b.eq .l720_6
.l720_5:
    tbnz x20, #63, .l720_7
    mov w0, wzr
    bl __floatsitf
    cmp x19, #0
    b.ge .l720_2
    adrp x8, .l720_8
    ldr q0, [x8, :lo12:.l720_8]
    b .l720_2
.l720_3:
    mov x8, #9223090561878065152
    bics xzr, x8, x20
    b.ne .l720_9
    ldr q0, [sp]
    mov v1.16b, v0.16b
    bl __netf2
    cmp w0, #0
    b.eq .l720_4
.l720_9:
    mov w0, wzr
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp]
    bl __eqtf2
    cmp w0, #0
    b.eq .l720_10
    mov x8, #9223090561878065152
    bics xzr, x8, x19
    b.ne .l720_11
    ldr q0, [sp, #16]
    mov v1.16b, v0.16b
    bl __eqtf2
    cmp w0, #0
    b.eq .l720_10
.l720_11:
    ldr q0, [sp, #16]
    add x0, sp, #108
    bl __lasm_real_of
    ldr q0, [sp]
    add x0, sp, #72
    bl __lasm_real_of
    add x0, sp, #108
    add x1, sp, #108
    add x2, sp, #72
    str wzr, [sp, #72]
    str wzr, [sp, #108]
    bl __lasm_real_div
    add x0, sp, #108
    add x1, sp, #108
    bl __lasm_real_atan
    tbnz x20, #63, .l720_12
    ldur q0, [sp, #108]
    ldur q1, [sp, #124]
    ldr w8, [sp, #140]
    stp q0, q1, [sp, #144]
    str w8, [sp, #176]
    b .l720_10
.l720_7:
    ldr w8, [sp, #148]
    add w8, w8, #1
    b .l720_13
.l720_6:
    cmp x20, #0
    mov w8, #3
    add x0, sp, #144
    csinc w2, w8, wzr, lt
    add x1, sp, #144
    bl __lasm_real_times
    ldr w8, [sp, #148]
    sub w8, w8, #1
.l720_13:
    str w8, [sp, #148]
.l720_10:
    lsr x8, x19, #63
    add x0, sp, #144
    mov w1, #1
    str w8, [sp, #144]
    bl __lasm_real_round
    b .l720_2
.l720_12:
    ldr w8, [sp, #148]
    add x0, sp, #144
    add x1, sp, #144
    add x2, sp, #108
    mov w3, #1
    add w8, w8, #1
    str w8, [sp, #148]
    bl __lasm_real_add
    b .l720_10
    .section .rodata
    .balign 16
.l720_8:
    .xword 0x0000000000000000, 0x8000000000000000
    .balign 4

asinl:
    sub sp, sp, #192
    mov v1.16b, v0.16b
    str x30, [sp, #176]
    str q0, [sp, #16]
    bl __netf2
    cmp w0, #0
    b.ne .l721_0
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp, #16]
    bl __netf2
    cmp w0, #0
    b.ne .l721_1
.l721_0:
    ldr q0, [sp, #16]
    mov v1.16b, v0.16b
    bl __addtf3
.l721_2:
    ldr x30, [sp, #176]
    add sp, sp, #192
    ret
.l721_1:
    ldr q0, [sp, #16]
    bl fabsl
    mov w0, #1
    str q0, [sp]
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp]
    bl __letf2
    cmp w0, #0
    b.gt .l721_3
    ldr q0, [sp, #16]
    add x0, sp, #104
    bl __lasm_real_of
    add x0, sp, #140
    mov w1, #1
    bl __lasm_real_whole
    add x0, sp, #68
    add x1, sp, #140
    add x2, sp, #104
    mov w3, #1
    bl __lasm_real_add
    add x0, sp, #32
    add x1, sp, #140
    add x2, sp, #104
    mov w3, wzr
    bl __lasm_real_add
    ldr w8, [sp, #100]
    cbz w8, .l721_4
    ldr w8, [sp, #64]
    cbz w8, .l721_4
    add x0, sp, #32
    add x1, sp, #68
    add x2, sp, #32
    bl __lasm_real_mul
    add x0, sp, #32
    add x1, sp, #32
    bl __lasm_real_root
    ldr q0, [sp, #16]
    add x0, sp, #68
    bl __lasm_real_of
    add x0, sp, #68
    add x1, sp, #68
    add x2, sp, #32
    bl __lasm_real_div
    add x0, sp, #68
    add x1, sp, #68
    bl __lasm_real_atan
    b .l721_5
.l721_3:
    ldr q0, [sp, #16]
    mov v1.16b, v0.16b
    bl __subtf3
    mov v1.16b, v0.16b
    bl __divtf3
    b .l721_2
.l721_4:
    add x0, sp, #68
    mov w1, wzr
    bl __lasm_real_constant
    mov w0, wzr
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp, #16]
    bl __lttf2
    cmp w0, #0
    cset w8, lt
    str w8, [sp, #68]
.l721_5:
    add x0, sp, #68
    mov w1, #1
    bl __lasm_real_round
    b .l721_2

acosl:
    sub sp, sp, #192
    mov v1.16b, v0.16b
    str x30, [sp, #176]
    str q0, [sp, #16]
    bl __eqtf2
    cmp w0, #0
    b.eq .l722_0
    ldr q0, [sp, #16]
    mov v1.16b, v0.16b
    bl __addtf3
    b .l722_1
.l722_0:
    ldr q0, [sp, #16]
    bl fabsl
    mov w0, #1
    str q0, [sp]
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp]
    bl __letf2
    cmp w0, #0
    b.gt .l722_2
    mov w0, #1
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp, #16]
    bl __netf2
    cmp w0, #0
    b.ne .l722_3
    bl __floatsitf
    b .l722_1
.l722_2:
    ldr q0, [sp, #16]
    mov v1.16b, v0.16b
    bl __subtf3
    mov v1.16b, v0.16b
    bl __divtf3
    b .l722_1
.l722_3:
    ldr q0, [sp, #16]
    add x0, sp, #104
    bl __lasm_real_of
    add x0, sp, #140
    mov w1, #1
    bl __lasm_real_whole
    add x0, sp, #68
    add x1, sp, #140
    add x2, sp, #104
    mov w3, #1
    bl __lasm_real_add
    add x0, sp, #32
    add x1, sp, #140
    add x2, sp, #104
    mov w3, wzr
    bl __lasm_real_add
    ldr w8, [sp, #64]
    cbz w8, .l722_4
    add x0, sp, #68
    add x1, sp, #68
    add x2, sp, #32
    bl __lasm_real_div
    add x0, sp, #68
    add x1, sp, #68
    bl __lasm_real_root
    add x0, sp, #68
    add x1, sp, #68
    bl __lasm_real_atan
    b .l722_5
.l722_4:
    add x0, sp, #68
    mov w1, wzr
    bl __lasm_real_constant
.l722_5:
    ldr w8, [sp, #72]
    add x0, sp, #68
    mov w1, #1
    add w8, w8, #1
    str w8, [sp, #72]
    bl __lasm_real_round
.l722_1:
    ldr x30, [sp, #176]
    add sp, sp, #192
    ret

sinhl:
    sub sp, sp, #160
    str q0, [sp, #16]
    mov x9, #9223090561878065152
    ldr x8, [sp, #24]
    str x30, [sp, #144]
    bics xzr, x9, x8
    b.eq .l723_0
    mov w0, wzr
    str q0, [sp]
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp]
    bl __netf2
    ldr q0, [sp]
    cmp w0, #0
    b.ne .l723_1
.l723_0:
    mov v1.16b, v0.16b
    bl __addtf3
    b .l723_2
.l723_1:
    bl fabsl
    add x0, sp, #72
    bl __lasm_real_of
    ldr w8, [sp, #76]
    mov w9, #15
    add x0, sp, #72
    add x1, sp, #72
    cmp w8, #15
    csel w8, w8, w9, lt
    str w8, [sp, #76]
    bl __lasm_real_exp_less
    add x0, sp, #108
    mov w1, #1
    bl __lasm_real_whole
    add x0, sp, #36
    add x1, sp, #72
    add x2, sp, #108
    mov w3, wzr
    bl __lasm_real_add
    add x0, sp, #36
    add x1, sp, #72
    add x2, sp, #36
    bl __lasm_real_div
    add x0, sp, #72
    add x1, sp, #72
    add x2, sp, #36
    mov w3, wzr
    bl __lasm_real_add
    ldr w8, [sp, #76]
    mov w0, wzr
    sub w8, w8, #1
    str w8, [sp, #76]
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp]
    bl __lttf2
    cmp w0, #0
    add x0, sp, #72
    mov w1, #1
    cset w8, lt
    str w8, [sp, #72]
    bl __lasm_real_round
.l723_2:
    ldr x30, [sp, #144]
    add sp, sp, #160
    ret

coshl:
    sub sp, sp, #160
    str q0, [sp, #16]
    mov x9, #9223090561878065152
    ldr x8, [sp, #24]
    str x30, [sp, #144]
    bics xzr, x9, x8
    b.ne .l724_0
    mov v1.16b, v0.16b
    str q0, [sp]
    bl __eqtf2
    cmp w0, #0
    b.eq .l724_1
    ldr q0, [sp]
    mov v1.16b, v0.16b
    bl __addtf3
    b .l724_2
.l724_0:
    bl fabsl
    add x0, sp, #72
    bl __lasm_real_of
    ldr w8, [sp, #76]
    mov w9, #15
    add x0, sp, #72
    add x1, sp, #72
    cmp w8, #15
    csel w8, w8, w9, lt
    str w8, [sp, #76]
    bl __lasm_real_exp_less
    add x0, sp, #108
    mov w1, #1
    bl __lasm_real_whole
    add x0, sp, #36
    add x1, sp, #72
    add x2, sp, #108
    mov w3, wzr
    bl __lasm_real_add
    add x0, sp, #36
    add x1, sp, #72
    add x2, sp, #36
    bl __lasm_real_div
    add x0, sp, #72
    add x1, sp, #72
    add x2, sp, #36
    mov w3, #1
    bl __lasm_real_add
    ldr w8, [sp, #76]
    add x0, sp, #36
    mov w1, #1
    sub w8, w8, #1
    str w8, [sp, #76]
    bl __lasm_real_whole
    add x0, sp, #72
    add x1, sp, #72
    add x2, sp, #36
    mov w3, wzr
    bl __lasm_real_add
    add x0, sp, #72
    mov w1, #1
    bl __lasm_real_round
    b .l724_2
.l724_1:
    adrp x8, .l724_3
    ldr q0, [x8, :lo12:.l724_3]
.l724_2:
    ldr x30, [sp, #144]
    add sp, sp, #160
    ret
    .section .rodata
    .balign 16
.l724_3:
    .xword 0x0000000000000000, 0x7fff000000000000
    .balign 4

tanhl:
    sub sp, sp, #128
    mov v1.16b, v0.16b
    str x30, [sp, #112]
    str q0, [sp, #16]
    bl __netf2
    cmp w0, #0
    b.ne .l725_0
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp, #16]
    bl __netf2
    cmp w0, #0
    b.ne .l725_1
.l725_0:
    ldr q0, [sp, #16]
    mov v1.16b, v0.16b
    bl __addtf3
.l725_2:
    ldr x30, [sp, #112]
    add sp, sp, #128
    ret
.l725_1:
    ldr q0, [sp, #16]
    bl fabsl
    mov w0, #64
    str q0, [sp]
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp]
    bl __gttf2
    cmp w0, #0
    b.le .l725_3
    mov w0, wzr
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp, #16]
    bl __lttf2
    cmp w0, #0
    mov w8, #-1
    cset w9, lt
    cmp w9, #0
    cneg w0, w8, eq
    bl __floatsitf
    b .l725_2
.l725_3:
    ldr q0, [sp, #16]
    add x0, sp, #76
    bl __lasm_real_of
    ldr w8, [sp, #80]
    add x0, sp, #76
    add x1, sp, #76
    add w8, w8, #1
    str w8, [sp, #80]
    bl __lasm_real_exp_less
    add x0, sp, #40
    mov w1, #2
    bl __lasm_real_whole
    add x0, sp, #40
    add x1, sp, #40
    add x2, sp, #76
    mov w3, wzr
    bl __lasm_real_add
    add x0, sp, #76
    add x1, sp, #76
    add x2, sp, #40
    bl __lasm_real_div
    add x0, sp, #76
    mov w1, #1
    bl __lasm_real_round
    b .l725_2

asinhl:
    sub sp, sp, #192
    str q0, [sp, #16]
    mov x9, #9223090561878065152
    ldr x8, [sp, #24]
    str x30, [sp, #176]
    bics xzr, x9, x8
    b.eq .l726_0
    mov w0, wzr
    str q0, [sp]
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp]
    bl __netf2
    ldr q0, [sp]
    cmp w0, #0
    b.ne .l726_1
.l726_0:
    mov v1.16b, v0.16b
    bl __addtf3
    b .l726_2
.l726_1:
    bl fabsl
    add x0, sp, #140
    bl __lasm_real_of
    add x0, sp, #32
    mov w1, #1
    bl __lasm_real_whole
    add x0, sp, #68
    add x1, sp, #140
    add x2, sp, #140
    bl __lasm_real_mul
    add x0, sp, #104
    add x1, sp, #68
    add x2, sp, #32
    mov w3, wzr
    bl __lasm_real_add
    add x0, sp, #104
    add x1, sp, #104
    bl __lasm_real_root
    add x0, sp, #104
    add x1, sp, #104
    add x2, sp, #32
    mov w3, wzr
    bl __lasm_real_add
    add x0, sp, #104
    add x1, sp, #68
    add x2, sp, #104
    bl __lasm_real_div
    add x0, sp, #140
    add x1, sp, #140
    add x2, sp, #104
    mov w3, wzr
    bl __lasm_real_add
    add x0, sp, #140
    add x1, sp, #140
    bl __lasm_real_log_more
    mov w0, wzr
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp]
    bl __lttf2
    cmp w0, #0
    add x0, sp, #140
    mov w1, #1
    cset w8, lt
    str w8, [sp, #140]
    bl __lasm_real_round
.l726_2:
    ldr x30, [sp, #176]
    add sp, sp, #192
    ret

acoshl:
    sub sp, sp, #144
    mov v1.16b, v0.16b
    str x30, [sp, #128]
    str q0, [sp]
    bl __netf2
    cmp w0, #0
    b.ne .l727_0
    adrp x8, .l727_1
    ldr q0, [sp]
    ldr q1, [x8, :lo12:.l727_1]
    bl __netf2
    cmp w0, #0
    b.ne .l727_2
.l727_0:
    ldr q0, [sp]
    mov v1.16b, v0.16b
    bl __addtf3
.l727_3:
    ldr x30, [sp, #128]
    add sp, sp, #144
    ret
.l727_2:
    mov w0, #1
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp]
    bl __lttf2
    cmp w0, #0
    b.ge .l727_4
    ldr q0, [sp]
    mov v1.16b, v0.16b
    bl __subtf3
    mov v1.16b, v0.16b
    bl __divtf3
    b .l727_3
.l727_4:
    ldr q0, [sp]
    add x0, sp, #92
    bl __lasm_real_of
    add x0, sp, #16
    mov w1, #1
    bl __lasm_real_whole
    add x0, sp, #92
    add x1, sp, #92
    add x2, sp, #16
    mov w3, #1
    bl __lasm_real_add
    add x0, sp, #56
    add x1, sp, #92
    add x2, sp, #92
    bl __lasm_real_mul
    ldur q0, [sp, #92]
    ldur q1, [sp, #108]
    add x0, sp, #56
    ldr w8, [sp, #124]
    add x1, sp, #56
    add x2, sp, #16
    stp q0, q1, [sp, #16]
    mov w3, wzr
    ldr w9, [sp, #20]
    cmp w8, #0
    str w8, [sp, #48]
    cinc w9, w9, ne
    str w9, [sp, #20]
    bl __lasm_real_add
    add x0, sp, #56
    add x1, sp, #56
    bl __lasm_real_root
    add x0, sp, #56
    add x1, sp, #56
    add x2, sp, #92
    mov w3, wzr
    bl __lasm_real_add
    add x0, sp, #56
    add x1, sp, #56
    bl __lasm_real_log_more
    add x0, sp, #56
    mov w1, #1
    bl __lasm_real_round
    b .l727_3
    .section .rodata
    .balign 16
.l727_1:
    .xword 0x0000000000000000, 0x7fff000000000000
    .balign 4

atanhl:
    sub sp, sp, #128
    mov v1.16b, v0.16b
    stp x30, x19, [sp, #112]
    str q0, [sp, #16]
    bl __netf2
    cmp w0, #0
    b.ne .l728_0
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp, #16]
    bl __netf2
    cmp w0, #0
    b.ne .l728_1
.l728_0:
    ldr q0, [sp, #16]
    mov v1.16b, v0.16b
    bl __addtf3
.l728_2:
    ldp x30, x19, [sp, #112]
    add sp, sp, #128
    ret
.l728_1:
    ldr q0, [sp, #16]
    bl fabsl
    mov w0, #1
    str q0, [sp]
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp]
    bl __lttf2
    ldr q0, [sp, #16]
    cmp w0, #0
    cset w19, lt
    bl fabsl
    tbz w19, #0, .l728_3
    add x0, sp, #76
    bl __lasm_real_of
    add x0, sp, #40
    mov w1, #1
    bl __lasm_real_whole
    add x0, sp, #40
    add x1, sp, #40
    add x2, sp, #76
    mov w3, #1
    bl __lasm_real_add
    add x0, sp, #76
    add x1, sp, #76
    add x2, sp, #40
    bl __lasm_real_div
    ldr w8, [sp, #80]
    add x0, sp, #76
    add x1, sp, #76
    add w8, w8, #1
    str w8, [sp, #80]
    bl __lasm_real_log_more
    ldr w8, [sp, #80]
    mov w0, wzr
    sub w8, w8, #1
    str w8, [sp, #80]
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp, #16]
    bl __lttf2
    cmp w0, #0
    add x0, sp, #76
    mov w1, #1
    cset w8, lt
    str w8, [sp, #76]
    bl __lasm_real_round
    b .l728_2
.l728_3:
    mov w0, #1
    str q0, [sp]
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp]
    bl __netf2
    cmp w0, #0
    b.ne .l728_4
    adrp x8, .l728_5
    ldr q0, [sp, #16]
    ldr q1, [x8, :lo12:.l728_5]
    b .l728_6
.l728_4:
    ldr q0, [sp, #16]
    mov v1.16b, v0.16b
    bl __subtf3
    mov v1.16b, v0.16b
.l728_6:
    bl __divtf3
    b .l728_2
    .section .rodata
    .balign 16
.l728_5:
    .xword 0x0000000000000000, 0x0000000000000000
    .balign 4

powl:
    sub sp, sp, #240
    mov w0, wzr
    stp x30, x21, [sp, #208]
    stp x20, x19, [sp, #224]
    stp q0, q1, [sp, #32]
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp, #48]
    bl __eqtf2
    cmp w0, #0
    b.eq .l729_0
    mov w0, #1
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp, #32]
    bl __netf2
    cmp w0, #0
    b.ne .l729_1
.l729_0:
    mov w0, #1
    bl __floatsitf
.l729_2:
    ldp x20, x19, [sp, #224]
    ldp x30, x21, [sp, #208]
    add sp, sp, #240
    ret
.l729_1:
    ldr q0, [sp, #32]
    mov v1.16b, v0.16b
    bl __netf2
    cmp w0, #0
    b.ne .l729_3
    ldr q0, [sp, #48]
    mov v1.16b, v0.16b
    bl __eqtf2
    cmp w0, #0
    b.eq .l729_4
.l729_3:
    ldp q0, q1, [sp, #32]
    bl __addtf3
    b .l729_2
.l729_4:
    ldp q1, q0, [sp, #32]
    stp q0, q1, [sp, #96]
    ldr x20, [sp, #120]
    ldr x8, [sp, #104]
    tbnz x20, #63, .l729_5
    lsr x21, x8, #48
    mov w19, wzr
    b .l729_6
.l729_5:
    and x9, x8, #0x7ff0000000000000
    mov x10, #4642929740842270720
    lsr x21, x8, #48
    cmp x9, x10
    b.ls .l729_7
    mov w19, wzr
    b .l729_6
.l729_7:
    bl truncl
    ldr q1, [sp, #48]
    bl __netf2
    cmp w0, #0
    b.ne .l729_8
    mov w0, #2
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp, #48]
    bl __divtf3
    str q0, [sp, #80]
    mov x8, #4642929740842270720
    ldr x9, [sp, #88]
    and x9, x9, #0x7ff0000000000000
    cmp x9, x8
    b.ls .l729_9
.l729_8:
    mov w19, wzr
    b .l729_10
.l729_9:
    str q0, [sp, #16]
    bl truncl
    ldr q1, [sp, #16]
    bl __netf2
    cmp w0, #0
    cset w19, ne
.l729_10:
    ldr q1, [sp, #32]
.l729_6:
    mov v0.16b, v1.16b
    bl fabsl
    and w21, w21, #0x7fff
    mov w8, #32767
    str q0, [sp]
    cmp w21, w8
    b.ne .l729_11
    ldr q0, [sp, #48]
    mov v1.16b, v0.16b
    bl __netf2
    cmp w0, #0
    b.eq .l729_12
.l729_11:
    mov w0, wzr
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp, #32]
    bl __eqtf2
    cmp w0, #0
    b.ne .l729_13
.l729_14:
    mov w0, wzr
    bl __floatsitf
    mov v1.16b, v0.16b
    str q0, [sp, #16]
    ldr q0, [sp, #32]
    bl __eqtf2
    ldr q0, [sp, #48]
    ldr q1, [sp, #16]
    cmp w0, #0
    cset w20, eq
    bl __lttf2
    cmp w0, #0
    cset w8, lt
    eor w8, w20, w8
    cmp w8, #0
    b.eq .l729_15
    ldr q0, [sp, #16]
    b .l729_16
.l729_13:
    mov x8, #9223090561878065152
    bics xzr, x8, x20
    b.ne .l729_17
    ldr q0, [sp, #32]
    mov v1.16b, v0.16b
    bl __netf2
    cmp w0, #0
    b.eq .l729_14
.l729_17:
    mov w0, wzr
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp, #32]
    bl __lttf2
    lsr w9, w21, #4
    cmp w0, #0
    cset w8, lt
    cmp w9, #1030
    b.hi .l729_18
    cbz w8, .l729_18
    ldr q0, [sp, #48]
    bl truncl
    ldr q1, [sp, #48]
    bl __eqtf2
    cmp w0, #0
    b.ne .l729_19
.l729_18:
    ldr q0, [sp]
    add x0, sp, #172
    bl __lasm_real_of
    ldr q0, [sp, #48]
    add x0, sp, #136
    bl __lasm_real_of
    add x0, sp, #172
    add x1, sp, #172
    bl __lasm_real_log
    add x0, sp, #172
    add x1, sp, #172
    add x2, sp, #136
    bl __lasm_real_mul
    ldr w8, [sp, #176]
    mov w9, #15
    add x0, sp, #172
    add x1, sp, #172
    cmp w8, #15
    csel w8, w8, w9, lt
    str w8, [sp, #176]
    bl __lasm_real_exp
    add x0, sp, #172
    mov w1, #1
    str w19, [sp, #172]
    bl __lasm_real_round
    b .l729_2
.l729_12:
    mov w0, #1
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp]
    str q1, [sp, #16]
    bl __eqtf2
    cmp w0, #0
    b.eq .l729_20
    ldp q0, q1, [sp]
    bl __gttf2
    cmp w0, #0
    mov w0, wzr
    cset w19, gt
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp, #48]
    str q1, [sp, #16]
    bl __gttf2
    cmp w0, #0
    cset w8, gt
    eor w8, w19, w8
    cmp w8, #0
    b.eq .l729_21
.l729_20:
    ldr q0, [sp, #16]
    b .l729_2
.l729_15:
    adrp x8, .l729_22
    ldr q0, [x8, :lo12:.l729_22]
.l729_16:
    cmp w20, #1
    b.ne .l729_23
    mov w0, wzr
    str q0, [sp, #16]
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp, #48]
    bl __lttf2
    ldr q0, [sp, #16]
    cmp w0, #0
    b.ge .l729_23
    mov w0, #1
    bl __floatsitf
    ldr q1, [sp]
    bl __divtf3
.l729_23:
    str q0, [sp, #64]
    cmp w19, #0
    ldrb w8, [sp, #79]
    eor w8, w8, #0x80
    strb w8, [sp, #79]
    b.eq .l729_2
    ldr q0, [sp, #64]
    b .l729_2
.l729_19:
    ldr q0, [sp, #32]
    mov v1.16b, v0.16b
    bl __subtf3
    mov v1.16b, v0.16b
    bl __divtf3
    b .l729_2
.l729_21:
    adrp x8, .l729_22
    ldr q0, [x8, :lo12:.l729_22]
    b .l729_2
    .section .rodata
    .balign 16
.l729_22:
    .xword 0x0000000000000000, 0x7fff000000000000
    .balign 4

cbrtl:
    sub sp, sp, #192
    str q0, [sp, #16]
    mov x9, #9223090561878065152
    ldr x8, [sp, #24]
    stp x30, x19, [sp, #176]
    bics xzr, x9, x8
    b.eq .l730_0
    mov w0, wzr
    str q0, [sp]
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp]
    bl __netf2
    ldr q0, [sp]
    cmp w0, #0
    b.ne .l730_1
.l730_0:
    mov v1.16b, v0.16b
    bl __addtf3
    b .l730_2
.l730_1:
    bl fabsl
    add x0, sp, #140
    bl __lasm_real_of
    ldp w11, w8, [sp, #168]
    ldr w9, [sp, #144]
    mov w10, #21846
    movk w10, #21845, lsl #16
    smull x10, w9, w10
    ucvtf d0, w8
    mov x8, #4751297606875873280
    fmov d1, x8
    lsr x8, x10, #63
    lsr x10, x10, #32
    fmul d0, d0, d1
    ucvtf d1, w11
    add w8, w10, w8
    add w10, w8, w8, lsl #1
    sub w10, w9, w10
    fadd d0, d0, d1
    add w19, w8, w10, asr #31
    mov x8, #4318952042648305664
    fmov d1, x8
    sub w8, w19, w19, lsl #2
    fmul d0, d0, d1
    add w8, w8, w9
    cmn w8, #901
    str w8, [sp, #144]
    b.gt .l730_3
    scvtf d1, wzr
    b .l730_4
.l730_3:
    fneg d1, d0
    ldr w9, [sp, #140]
    add w8, w8, #1023
    lsl x8, x8, #52
    cmp w9, #0
    fcsel d0, d0, d1, eq
    fmov d1, x8
    fmul d1, d0, d1
.l730_4:
    mov w8, #1
    mov w9, #3
    scvtf d0, w8
    mov w8, #6
    scvtf d3, w8
    mov w8, #7
    fsub d2, d1, d0
    fdiv d2, d2, d3
    fadd d0, d0, d2
.l730_5:
    fmul d2, d0, d0
    scvtf d3, w9
    subs w8, w8, #1
    fdiv d2, d1, d2
    fsub d2, d0, d2
    fdiv d2, d2, d3
    fsub d0, d0, d2
    b.ne .l730_5
    bl __extenddftf2
    add x0, sp, #104
    bl __lasm_real_of
    add x0, sp, #32
    add x1, sp, #104
    add x2, sp, #104
    bl __lasm_real_mul
    add x0, sp, #68
    add x1, sp, #140
    add x2, sp, #32
    bl __lasm_real_div
    add x0, sp, #68
    add x1, sp, #68
    add x2, sp, #104
    mov w3, #1
    bl __lasm_real_add
    add x0, sp, #68
    add x1, sp, #68
    mov w2, #3
    bl __lasm_real_part
    add x0, sp, #104
    add x1, sp, #104
    add x2, sp, #68
    mov w3, wzr
    bl __lasm_real_add
    add x0, sp, #32
    add x1, sp, #104
    add x2, sp, #104
    bl __lasm_real_mul
    add x0, sp, #68
    add x1, sp, #140
    add x2, sp, #32
    bl __lasm_real_div
    add x0, sp, #68
    add x1, sp, #68
    add x2, sp, #104
    mov w3, #1
    bl __lasm_real_add
    add x0, sp, #68
    add x1, sp, #68
    mov w2, #3
    bl __lasm_real_part
    add x0, sp, #104
    add x1, sp, #104
    add x2, sp, #68
    mov w3, wzr
    bl __lasm_real_add
    ldr w8, [sp, #108]
    mov w0, wzr
    add w8, w8, w19
    str w8, [sp, #108]
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp]
    bl __lttf2
    cmp w0, #0
    add x0, sp, #104
    mov w1, #1
    cset w8, lt
    str w8, [sp, #104]
    bl __lasm_real_round
.l730_2:
    ldp x30, x19, [sp, #176]
    add sp, sp, #192
    ret

hypotl:
    sub sp, sp, #160
    str q0, [sp, #48]
    mov v2.16b, v0.16b
    ldr x8, [sp, #56]
    stp x30, x19, [sp, #144]
    mov x19, #9223090561878065152
    stp q0, q1, [sp]
    bics xzr, x19, x8
    b.ne .l731_0
    mov v0.16b, v2.16b
    mov v1.16b, v2.16b
    bl __eqtf2
    ldp q2, q1, [sp]
    cmp w0, #0
    b.eq .l731_1
.l731_0:
    str q1, [sp, #32]
    ldr x8, [sp, #40]
    bics xzr, x19, x8
    b.ne .l731_2
    mov v0.16b, v1.16b
    ldr q1, [sp, #16]
    bl __eqtf2
    ldr q2, [sp]
    cmp w0, #0
    b.eq .l731_1
.l731_2:
    mov v0.16b, v2.16b
    mov v1.16b, v2.16b
    bl __netf2
    cmp w0, #0
    b.ne .l731_3
    ldr q0, [sp, #16]
    mov v1.16b, v0.16b
    bl __eqtf2
    cmp w0, #0
    b.eq .l731_4
.l731_3:
    ldp q0, q1, [sp]
    bl __addtf3
    b .l731_5
.l731_1:
    adrp x8, .l731_6
    ldr q0, [x8, :lo12:.l731_6]
    b .l731_5
.l731_4:
    ldr q0, [sp]
    add x0, sp, #108
    bl __lasm_real_of
    ldr q0, [sp, #16]
    add x0, sp, #72
    bl __lasm_real_of
    add x0, sp, #108
    add x1, sp, #108
    add x2, sp, #108
    bl __lasm_real_mul
    add x0, sp, #72
    add x1, sp, #72
    add x2, sp, #72
    bl __lasm_real_mul
    add x0, sp, #108
    add x1, sp, #108
    add x2, sp, #72
    mov w3, wzr
    bl __lasm_real_add
    add x0, sp, #108
    add x1, sp, #108
    bl __lasm_real_root
    add x0, sp, #108
    mov w1, #1
    str wzr, [sp, #108]
    bl __lasm_real_round
.l731_5:
    ldp x30, x19, [sp, #144]
    add sp, sp, #160
    ret
    .section .rodata
    .balign 16
.l731_6:
    .xword 0x0000000000000000, 0x7fff000000000000
    .balign 4

__lasm_real_erf:
    sub sp, sp, #448
    ldr w8, [x1, #4]
    stp x22, x21, [sp, #416]
    mov x21, x1
    stp x20, x19, [sp, #432]
    mov w20, w2
    mov x19, x0
    cmp w8, #9
    str d8, [sp, #384]
    str x29, [sp, #392]
    stp x30, x23, [sp, #400]
    b.lt .l732_0
    mov w8, #256
    scvtf d8, w8
    b .l732_1
.l732_0:
    ldp w10, w9, [x21, #28]
    cmn w8, #901
    ucvtf d0, w9
    mov x9, #4751297606875873280
    fmov d1, x9
    mov x9, #4318952042648305664
    fmul d0, d0, d1
    ucvtf d1, w10
    fadd d0, d0, d1
    fmov d1, x9
    fmul d0, d0, d1
    b.gt .l732_2
    scvtf d8, wzr
    b .l732_1
.l732_2:
    fneg d1, d0
    ldr w9, [x21]
    add w8, w8, #1023
    lsl x8, x8, #52
    cmp w9, #0
    fcsel d0, d0, d1, eq
    fmov d1, x8
    fmul d8, d0, d1
.l732_1:
    mov w8, #120
    scvtf d0, w8
    fcmpe d8, d0
    b.le .l732_3
    cmp w20, #0
    mov w8, #-40000
    mov x0, x19
    cset w1, eq
    csinc w20, w8, wzr, ne
    bl __lasm_real_whole
    mov w8, #-2147483648
    str w20, [x19, #4]
    str w8, [x19, #32]
    b .l732_4
.l732_3:
    add x0, sp, #136
    mov x1, x21
    mov x2, x21
    bl __lasm_real_mul
    mov w8, #1
    add x0, sp, #12
    add x1, sp, #136
    str w8, [sp, #136]
    bl __lasm_real_exp
    add x0, sp, #48
    mov w1, #5
    bl __lasm_real_constant
    add x0, sp, #12
    add x1, sp, #12
    add x2, sp, #48
    bl __lasm_real_mul
    mov w8, #6
    scvtf d0, w8
    fcmpe d8, d0
    b.le .l732_5
    add x0, sp, #336
    mov w1, wzr
    add x23, sp, #208
    bl __lasm_real_whole
    add x0, sp, #300
    mov w1, #1
    mov w22, #1
    bl __lasm_real_whole
    add x8, sp, #45
    ldur q0, [x8, #255]
    add x8, sp, #61
    ldur q1, [x8, #255]
    ldr w8, [sp, #332]
    stp q0, q1, [x23, #48]
    ldp q0, q1, [x21]
    str w8, [sp, #288]
    ldr w8, [x21, #32]
    stp q0, q1, [x23]
    str w8, [sp, #240]
.l732_6:
    add x0, sp, #172
    add x1, sp, #336
    mov w2, w22
    bl __lasm_real_times
    ldr w8, [sp, #204]
    add x9, sp, #45
    add x10, sp, #61
    ldur q0, [x9, #255]
    ldr w9, [sp, #176]
    ldur q1, [x10, #255]
    cmp w8, #0
    ldr w10, [sp, #332]
    add x0, sp, #300
    cset w8, ne
    add x1, sp, #300
    mov x2, x21
    sub w8, w9, w8
    stp q0, q1, [x23, #128]
    str w8, [sp, #176]
    str w10, [sp, #368]
    bl __lasm_real_mul
    add x0, sp, #300
    add x1, sp, #300
    add x2, sp, #172
    mov w3, wzr
    bl __lasm_real_add
    add x0, sp, #172
    add x1, sp, #256
    mov w2, w22
    bl __lasm_real_times
    ldp q0, q1, [x23]
    add x0, sp, #208
    ldr w8, [sp, #176]
    ldr w9, [sp, #240]
    add x1, sp, #208
    mov x2, x21
    sub w8, w8, #1
    stp q0, q1, [x23, #48]
    str w8, [sp, #176]
    str w9, [sp, #288]
    bl __lasm_real_mul
    add x0, sp, #208
    add x1, sp, #208
    add x2, sp, #172
    mov w3, wzr
    bl __lasm_real_add
    add w22, w22, #1
    cmp w22, #61
    b.ne .l732_6
    add x0, sp, #96
    add x1, sp, #300
    add x2, sp, #208
    bl __lasm_real_div
    add x1, sp, #96
    add x2, sp, #12
    mov x0, x19
    bl __lasm_real_mul
    cbnz w20, .l732_4
    b .l732_7
.l732_5:
    ldp q0, q1, [x21]
    ldr w9, [sp, #140]
    ldr w8, [x21, #32]
    add w9, w9, #1
    stp q0, q1, [sp, #48]
    str w8, [sp, #80]
    stp q0, q1, [sp, #96]
    str w8, [sp, #128]
    stp wzr, w9, [sp, #136]
    cbz w8, .l732_8
    mov w21, #3
.l732_9:
    add x0, sp, #48
    add x1, sp, #48
    add x2, sp, #136
    bl __lasm_real_mul
    add x0, sp, #48
    add x1, sp, #48
    mov w2, w21
    bl __lasm_real_part
    ldr w8, [sp, #100]
    ldr w9, [sp, #52]
    sub w8, w8, #224
    cmp w9, w8
    b.lt .l732_8
    add x0, sp, #96
    add x1, sp, #96
    add x2, sp, #48
    mov w3, wzr
    bl __lasm_real_add
    ldr w8, [sp, #80]
    add w21, w21, #2
    cbnz w8, .l732_9
.l732_8:
    add x1, sp, #96
    add x2, sp, #12
    mov x0, x19
    bl __lasm_real_mul
    ldr w8, [x19, #4]
    add w8, w8, #1
    str w8, [x19, #4]
    cbz w20, .l732_4
.l732_7:
    add x0, sp, #48
    mov w1, #1
    bl __lasm_real_whole
    add x1, sp, #48
    mov x0, x19
    mov x2, x19
    mov w3, #1
    bl __lasm_real_add
.l732_4:
    ldp x20, x19, [sp, #432]
    ldr x29, [sp, #392]
    ldp x22, x21, [sp, #416]
    ldr d8, [sp, #384]
    ldp x30, x23, [sp, #400]
    add sp, sp, #448
    ret

erfl:
    sub sp, sp, #96
    mov v1.16b, v0.16b
    str x30, [sp, #80]
    str q0, [sp]
    bl __netf2
    cmp w0, #0
    b.ne .l733_0
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp]
    bl __netf2
    cmp w0, #0
    b.ne .l733_1
.l733_0:
    ldr q0, [sp]
    mov v1.16b, v0.16b
    bl __addtf3
.l733_2:
    ldr x30, [sp, #80]
    add sp, sp, #96
    ret
.l733_1:
    ldr q0, [sp]
    mov x9, #9223090561878065152
    str q0, [sp, #16]
    ldr x8, [sp, #24]
    bics xzr, x9, x8
    b.ne .l733_3
    ldr q0, [sp]
    mov v1.16b, v0.16b
    bl __netf2
    cmp w0, #0
    b.eq .l733_4
.l733_3:
    ldr q0, [sp]
    bl fabsl
    add x0, sp, #44
    bl __lasm_real_of
    add x0, sp, #44
    add x1, sp, #44
    mov w2, wzr
    bl __lasm_real_erf
    mov w0, wzr
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp]
    bl __lttf2
    cmp w0, #0
    add x0, sp, #44
    mov w1, #1
    cset w8, lt
    str w8, [sp, #44]
    bl __lasm_real_round
    b .l733_2
.l733_4:
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp]
    bl __lttf2
    cmp w0, #0
    mov w8, #-1
    cset w9, lt
    cmp w9, #0
    cneg w0, w8, eq
    bl __floatsitf
    b .l733_2

erfcl:
    sub sp, sp, #128
    mov v1.16b, v0.16b
    str x30, [sp, #112]
    str q0, [sp]
    bl __eqtf2
    cmp w0, #0
    b.eq .l734_0
    ldr q0, [sp]
    mov v1.16b, v0.16b
    bl __addtf3
    b .l734_1
.l734_0:
    ldr q0, [sp]
    mov x9, #9223090561878065152
    str q0, [sp, #16]
    ldr x8, [sp, #24]
    bics xzr, x9, x8
    b.ne .l734_2
    ldr q0, [sp]
    mov v1.16b, v0.16b
    bl __netf2
    cmp w0, #0
    b.eq .l734_3
.l734_2:
    ldr q0, [sp]
    bl fabsl
    add x0, sp, #76
    bl __lasm_real_of
    mov w0, wzr
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp]
    bl __getf2
    cmp w0, #0
    add x0, sp, #76
    add x1, sp, #76
    cset w2, ge
    bl __lasm_real_erf
    mov w0, wzr
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp]
    bl __lttf2
    cmp w0, #0
    b.ge .l734_4
    add x0, sp, #40
    mov w1, #1
    bl __lasm_real_whole
    add x0, sp, #76
    add x1, sp, #76
    add x2, sp, #40
    mov w3, wzr
    bl __lasm_real_add
.l734_4:
    add x0, sp, #76
    mov w1, #1
    bl __lasm_real_round
    b .l734_1
.l734_3:
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp]
    bl __lttf2
    mov w8, #2
    cmp w0, #0
    csel w0, w8, wzr, lt
    bl __floatsitf
.l734_1:
    ldr x30, [sp, #112]
    add sp, sp, #128
    ret

__lasm_real_gamma:
    sub sp, sp, #368
    ldp q0, q1, [x1]
    ldr w8, [x1, #32]
    stp x20, x19, [sp, #352]
    mov x19, x0
    add x0, sp, #156
    mov w1, #1
    stp d9, d8, [sp, #288]
    add x20, sp, #156
    stp x29, x30, [sp, #304]
    stp x24, x23, [sp, #320]
    stp x22, x21, [sp, #336]
    mov w21, #1
    stp q0, q1, [sp, #240]
    str w8, [sp, #272]
    bl __lasm_real_whole
    add x0, sp, #120
    mov w1, #2
    add x23, sp, #120
    bl __lasm_real_whole
.l735_0:
    subs w24, w21, #1
    add x0, sp, #84
    add x1, sp, #240
    csel x2, x20, x23, eq
    mov w3, #1
    add x22, sp, #84
    bl __lasm_real_add
    ldr w8, [sp, #116]
    cbz w8, .l735_1
    ldr w8, [sp, #88]
    cmn w8, #41
    b.le .l735_2
    cmn w24, #1
    mov w21, w24
    b.ne .l735_0
    ldp q0, q1, [x20]
    ldr w8, [sp, #244]
    ldr w9, [sp, #188]
    cmp w8, #6
    stp q0, q1, [sp, #192]
    str w9, [sp, #224]
    b.gt .l735_3
    mov x9, #4751297606875873280
    mov x10, #4318952042648305664
    mov w21, #40
    fmov d8, x9
    fmov d9, x10
.l735_4:
    ldr w9, [sp, #272]
    ldr w10, [sp, #268]
    cmn w8, #901
    ucvtf d0, w9
    ucvtf d1, w10
    fmul d0, d0, d8
    fadd d0, d0, d1
    fmul d0, d0, d9
    b.gt .l735_5
    scvtf d0, wzr
    b .l735_6
.l735_5:
    fneg d1, d0
    ldr w9, [sp, #240]
    add w8, w8, #1023
    lsl x8, x8, #52
    cmp w9, #0
    fcsel d0, d0, d1, eq
    fmov d1, x8
    fmul d0, d0, d1
.l735_6:
    scvtf d1, w21
    fcmpe d0, d1
    b.pl .l735_3
    add x0, sp, #192
    add x1, sp, #192
    add x2, sp, #240
    bl __lasm_real_mul
    add x0, sp, #240
    add x1, sp, #240
    add x2, sp, #156
    mov w3, wzr
    bl __lasm_real_add
    ldr w8, [sp, #244]
    b .l735_4
.l735_2:
    mov x0, sp
    mov w1, #10
    mov w20, #10
    bl __lasm_real_constant
.l735_7:
    mov x0, sp
    mov x1, sp
    add x2, sp, #84
    sub w20, w20, #1
    bl __lasm_real_mul
    ldr w8, [sp]
    add x0, sp, #48
    mov w1, w20
    eor w8, w8, #0x1
    str w8, [sp]
    bl __lasm_real_constant
    mov x0, sp
    mov x1, sp
    add x2, sp, #48
    mov w3, wzr
    bl __lasm_real_add
    cmp w20, #6
    b.hi .l735_7
    ldr w8, [sp]
    mov x0, sp
    mov x1, sp
    add x2, sp, #84
    mov x22, sp
    eor w8, w8, #0x1
    str w8, [sp]
    bl __lasm_real_mul
    cbnz w21, .l735_1
    add x0, sp, #48
    add x1, sp, #84
    bl __lasm_real_log_near
    mov x0, sp
    mov x1, sp
    add x2, sp, #48
    mov w3, wzr
    b .l735_8
.l735_3:
    add x0, sp, #84
    add x1, sp, #240
    add x21, sp, #84
    bl __lasm_real_log
    ldp q0, q1, [x20]
    mov x0, sp
    ldr w8, [sp, #188]
    add x1, sp, #240
    mov x2, sp
    mov w3, #1
    stp q0, q1, [sp]
    ldr w9, [sp, #4]
    str w8, [sp, #32]
    sub w9, w9, #1
    str w9, [sp, #4]
    bl __lasm_real_add
    mov x0, sp
    mov x1, sp
    add x2, sp, #84
    bl __lasm_real_mul
    mov x0, sp
    mov x1, sp
    add x2, sp, #240
    mov w3, #1
    bl __lasm_real_add
    add x0, sp, #84
    mov w1, #4
    bl __lasm_real_constant
    mov x0, sp
    mov x1, sp
    add x2, sp, #84
    mov w3, wzr
    bl __lasm_real_add
    add x0, sp, #240
    add x1, sp, #156
    add x2, sp, #240
    bl __lasm_real_div
    add x0, sp, #48
    add x1, sp, #240
    add x2, sp, #240
    bl __lasm_real_mul
    adrp x22, __lasm_real_stirling
    add x22, x22, :lo12:__lasm_real_stirling
    mov x20, xzr
    mov w23, #36
    mov x24, x22
.l735_9:
    madd x8, x20, x23, x22
    ldp w9, w8, [x8]
    stp w9, w8, [sp, #84]
    mov w8, #8
.l735_10:
    ldr w9, [x24, x8]
    str w9, [x21, x8]
    add x8, x8, #4
    cmp x8, #36
    b.ne .l735_10
    add x0, sp, #84
    add x1, sp, #84
    add x2, sp, #240
    bl __lasm_real_mul
    ldr w8, [sp, #4]
    ldr w9, [sp, #88]
    sub w8, w8, #224
    cmp w9, w8
    b.lt .l735_11
    mov x0, sp
    mov x1, sp
    add x2, sp, #84
    mov w3, wzr
    bl __lasm_real_add
    add x0, sp, #240
    add x1, sp, #240
    add x2, sp, #48
    bl __lasm_real_mul
    add x20, x20, #1
    add x24, x24, #36
    cmp x20, #30
    b.ne .l735_9
.l735_11:
    ldr w8, [sp, #196]
    cmp w8, #1
    b.ne .l735_12
    ldr w8, [sp, #224]
    mov w9, #-2147483648
    cmp w8, w9
    b.ne .l735_12
    mov x22, sp
    b .l735_1
.l735_12:
    add x0, sp, #84
    add x1, sp, #192
    bl __lasm_real_log
    mov x0, sp
    mov x1, sp
    add x2, sp, #84
    mov w3, #1
.l735_8:
    mov x22, sp
    bl __lasm_real_add
.l735_1:
    ldp q0, q1, [x22]
    ldr w8, [x22, #32]
    ldp x22, x21, [sp, #336]
    str w8, [x19, #32]
    ldp x24, x23, [sp, #320]
    stp q0, q1, [x19]
    ldp x20, x19, [sp, #352]
    ldp x29, x30, [sp, #304]
    ldp d9, d8, [sp, #288]
    add sp, sp, #368
    ret

lgammal_r:
    sub sp, sp, #320
    mov w8, #1
    stp x30, x21, [sp, #288]
    str w8, [x0]
    mov w8, #32767
    str q0, [sp, #64]
    ldr x21, [sp, #72]
    stp x20, x19, [sp, #304]
    str x29, [sp, #272]
    ubfx x20, x21, #48, #15
    cmp w20, w8
    b.ne .l736_0
    mov v1.16b, v0.16b
    bl __multf3
    b .l736_1
.l736_0:
    mov x19, x0
    mov w0, wzr
    str q0, [sp, #16]
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp, #16]
    bl __netf2
    cmp w0, #0
    b.ne .l736_2
    cmp x21, #0
    mov w8, #1
    mov w0, #1
    cneg w8, w8, lt
    str w8, [x19]
    bl __floatsitf
    str q0, [sp]
    ldr q0, [sp, #16]
    bl fabsl
    b .l736_3
.l736_2:
    mov w0, wzr
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp, #16]
    bl __lttf2
    cmp w0, #0
    b.ge .l736_4
    lsr w8, w20, #4
    cmp w8, #1030
    b.hi .l736_5
    ldr q0, [sp, #16]
    bl truncl
    ldr q1, [sp, #16]
    bl __netf2
    cmp w0, #0
    b.ne .l736_6
.l736_5:
    mov w0, #1
    bl __floatsitf
    str q0, [sp]
    ldr q0, [sp, #16]
    mov v1.16b, v0.16b
    bl __subtf3
.l736_3:
    mov v1.16b, v0.16b
    ldr q0, [sp]
    bl __divtf3
    b .l736_1
.l736_4:
    ldr q0, [sp, #16]
    add x0, sp, #236
    bl __lasm_real_of
    add x0, sp, #236
    add x1, sp, #236
    bl __lasm_real_gamma
.l736_7:
    add x0, sp, #236
    mov w1, #1
    bl __lasm_real_round
.l736_1:
    ldp x20, x19, [sp, #304]
    ldr x29, [sp, #272]
    ldp x30, x21, [sp, #288]
    add sp, sp, #320
    ret
.l736_6:
    adrp x8, .l736_8
    ldr q0, [sp, #16]
    ldr q1, [x8, :lo12:.l736_8]
    bl __gttf2
    cmp w0, #0
    b.le .l736_9
    ldr q0, [sp, #16]
    add x0, sp, #128
    bl __lasm_real_of
    add x0, sp, #236
    add x1, sp, #128
    str wzr, [sp, #128]
    bl __lasm_real_log
    ldr w8, [sp, #236]
    eor w8, w8, #0x1
    str w8, [sp, #236]
    b .l736_10
.l736_9:
    adrp x8, .l736_11
    ldr q0, [sp, #16]
    ldr q1, [x8, :lo12:.l736_11]
    bl __addtf3
    bl floorl
    mov v1.16b, v0.16b
    str q0, [sp]
    ldr q0, [sp, #16]
    bl __subtf3
    add x0, sp, #236
    bl __lasm_real_of
    add x0, sp, #200
    mov w1, wzr
    bl __lasm_real_constant
    ldr w8, [sp, #204]
    add x0, sp, #236
    add x1, sp, #236
    add x2, sp, #200
    add w8, w8, #1
    str w8, [sp, #204]
    bl __lasm_real_mul
    add x0, sp, #164
    add x1, sp, #236
    mov w2, #1
    bl __lasm_real_wave
    ldr q0, [sp]
    mov w20, wzr
    str q0, [sp, #48]
    ldr x8, [sp, #56]
    ubfx x8, x8, #52, #11
    cmp x8, #1030
    b.hi .l736_12
    mov w0, #2
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp]
    bl __divtf3
    str q0, [sp, #32]
    mov x8, #4642929740842270720
    ldr x9, [sp, #40]
    and x9, x9, #0x7ff0000000000000
    cmp x9, x8
    b.ls .l736_13
    mov w20, wzr
    b .l736_12
.l736_13:
    str q0, [sp]
    bl truncl
    ldr q1, [sp]
    bl __netf2
    cmp w0, #0
    cset w20, ne
.l736_12:
    ldr w21, [sp, #164]
    add x0, sp, #164
    add x1, sp, #164
    str wzr, [sp, #164]
    bl __lasm_real_log
    ldr q0, [sp, #16]
    add x0, sp, #128
    bl __lasm_real_of
    add x0, sp, #92
    mov w1, #1
    bl __lasm_real_whole
    add x0, sp, #128
    add x1, sp, #92
    add x2, sp, #128
    mov w3, #1
    bl __lasm_real_add
    add x0, sp, #128
    add x1, sp, #128
    bl __lasm_real_gamma
    add x0, sp, #236
    mov w1, #3
    bl __lasm_real_constant
    add x0, sp, #236
    add x1, sp, #236
    add x2, sp, #164
    mov w3, #1
    bl __lasm_real_add
    add x0, sp, #236
    add x1, sp, #236
    add x2, sp, #128
    mov w3, #1
    bl __lasm_real_add
    cmp w21, w20
    b.eq .l736_7
.l736_10:
    mov w8, #-1
    str w8, [x19]
    b .l736_7
    .section .rodata
    .balign 16
.l736_8:
    .xword 0x0000000000000000, 0xbf87000000000000
.l736_11:
    .xword 0x0000000000000000, 0x3ffe000000000000
    .balign 4

lgammal:
    adrp x0, signgam
    add x0, x0, :lo12:signgam
    b lgammal_r

gammal:
    adrp x0, signgam
    add x0, x0, :lo12:signgam
    b lgammal_r

tgammal:
    sub sp, sp, #304
    mov v1.16b, v0.16b
    str x29, [sp, #272]
    stp x30, x19, [sp, #288]
    str q0, [sp, #16]
    bl __netf2
    cmp w0, #0
    b.ne .l739_0
    adrp x8, .l739_1
    ldr q0, [sp, #16]
    ldr q1, [x8, :lo12:.l739_1]
    bl __netf2
    cmp w0, #0
    b.ne .l739_2
.l739_0:
    ldr q0, [sp, #16]
    mov v1.16b, v0.16b
    bl __addtf3
.l739_3:
    ldp x30, x19, [sp, #288]
    ldr x29, [sp, #272]
    add sp, sp, #304
    ret
.l739_2:
    mov w0, wzr
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp, #16]
    bl __netf2
    cmp w0, #0
    b.ne .l739_4
    mov w0, #1
    bl __floatsitf
    ldr q1, [sp, #16]
    b .l739_5
.l739_4:
    mov w0, wzr
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp, #16]
    bl __lttf2
    cmp w0, #0
    b.ge .l739_6
    ldr q0, [sp, #16]
    mov x9, #4642929740842270720
    str q0, [sp, #64]
    ldr x8, [sp, #72]
    and x8, x8, #0x7ff0000000000000
    cmp x8, x9
    b.hi .l739_7
    ldr q0, [sp, #16]
    bl truncl
    ldr q1, [sp, #16]
    bl __netf2
    cmp w0, #0
    b.ne .l739_6
.l739_7:
    ldr q0, [sp, #16]
    mov v1.16b, v0.16b
    bl __subtf3
    mov v1.16b, v0.16b
.l739_5:
    bl __divtf3
    b .l739_3
.l739_6:
    mov w0, wzr
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp, #16]
    bl __lttf2
    cmp w0, #0
    b.ge .l739_8
    adrp x8, .l739_9
    ldr q0, [sp, #16]
    ldr q1, [x8, :lo12:.l739_9]
    bl __gttf2
    cmp w0, #0
    b.le .l739_10
    ldr q0, [sp, #16]
    add x0, sp, #128
    bl __lasm_real_of
    add x0, sp, #236
    add x1, sp, #128
    str wzr, [sp, #128]
    bl __lasm_real_log
    ldr w8, [sp, #236]
    mov w19, #1
    eor w8, w8, #0x1
    str w8, [sp, #236]
    b .l739_11
.l739_8:
    ldr q0, [sp, #16]
    add x0, sp, #236
    bl __lasm_real_of
    add x0, sp, #236
    add x1, sp, #236
    bl __lasm_real_gamma
    mov w19, wzr
    b .l739_11
.l739_10:
    adrp x8, .l739_12
    ldr q0, [sp, #16]
    ldr q1, [x8, :lo12:.l739_12]
    bl __addtf3
    bl floorl
    mov v1.16b, v0.16b
    str q0, [sp]
    ldr q0, [sp, #16]
    bl __subtf3
    add x0, sp, #236
    bl __lasm_real_of
    add x0, sp, #200
    mov w1, wzr
    bl __lasm_real_constant
    ldr w8, [sp, #204]
    add x0, sp, #236
    add x1, sp, #236
    add x2, sp, #200
    add w8, w8, #1
    str w8, [sp, #204]
    bl __lasm_real_mul
    add x0, sp, #164
    add x1, sp, #236
    mov w2, #1
    bl __lasm_real_wave
    ldr q0, [sp]
    str q0, [sp, #48]
    ldr x8, [sp, #56]
    ubfx x8, x8, #52, #11
    cmp x8, #1030
    mov w8, wzr
    b.hi .l739_13
    mov w0, #2
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp]
    bl __divtf3
    str q0, [sp, #32]
    mov x8, #4642929740842270720
    ldr x9, [sp, #40]
    and x9, x9, #0x7ff0000000000000
    cmp x9, x8
    b.ls .l739_14
    mov w8, wzr
    b .l739_13
.l739_14:
    str q0, [sp]
    bl truncl
    ldr q1, [sp]
    bl __netf2
    cmp w0, #0
    cset w8, ne
.l739_13:
    ldr w9, [sp, #164]
    add x0, sp, #164
    add x1, sp, #164
    str wzr, [sp, #164]
    eor w19, w9, w8
    bl __lasm_real_log
    ldr q0, [sp, #16]
    add x0, sp, #128
    bl __lasm_real_of
    add x0, sp, #92
    mov w1, #1
    bl __lasm_real_whole
    add x0, sp, #128
    add x1, sp, #92
    add x2, sp, #128
    mov w3, #1
    bl __lasm_real_add
    add x0, sp, #128
    add x1, sp, #128
    bl __lasm_real_gamma
    add x0, sp, #236
    mov w1, #3
    bl __lasm_real_constant
    add x0, sp, #236
    add x1, sp, #236
    add x2, sp, #164
    mov w3, #1
    bl __lasm_real_add
    add x0, sp, #236
    add x1, sp, #236
    add x2, sp, #128
    mov w3, #1
    bl __lasm_real_add
.l739_11:
    ldr w8, [sp, #240]
    mov w9, #15
    add x0, sp, #236
    add x1, sp, #236
    cmp w8, #15
    csel w8, w8, w9, lt
    str w8, [sp, #240]
    bl __lasm_real_exp
    add x0, sp, #236
    mov w1, #1
    str w19, [sp, #236]
    bl __lasm_real_round
    b .l739_3
    .section .rodata
    .balign 16
.l739_1:
    .xword 0x0000000000000000, 0x7fff000000000000
.l739_9:
    .xword 0x0000000000000000, 0xbf87000000000000
.l739_12:
    .xword 0x0000000000000000, 0x3ffe000000000000
    .balign 4

__lasm_real_bessel:
    stp x29, x30, [sp, #-96]!
    stp x28, x27, [sp, #16]
    stp x26, x25, [sp, #32]
    stp x24, x23, [sp, #48]
    stp x22, x21, [sp, #64]
    stp x20, x19, [sp, #80]
    sub sp, sp, #496
    mov x21, x1
    str x0, [sp, #24]
    add x0, sp, #328
    mov w1, #1
    mov w20, w2
    bl __lasm_real_whole
    ldr w8, [x21, #4]
    cmp w8, #6
    b.gt .l740_0
    ldp w10, w9, [x21, #28]
    cmn w8, #901
    ucvtf d0, w9
    mov x9, #4751297606875873280
    fmov d1, x9
    mov x9, #4318952042648305664
    fmul d0, d0, d1
    ucvtf d1, w10
    fadd d0, d0, d1
    fmov d1, x9
    fmul d0, d0, d1
    b.gt .l740_1
    scvtf d0, wzr
    b .l740_2
.l740_1:
    fneg d1, d0
    ldr w9, [x21]
    add w8, w8, #1023
    lsl x8, x8, #52
    cmp w9, #0
    fcsel d0, d0, d1, eq
    fmov d1, x8
    fmul d0, d0, d1
.l740_2:
    mov w8, #56
    scvtf d1, w8
    fcmpe d0, d1
    b.pl .l740_0
    ldp q0, q1, [x21]
    add x0, sp, #364
    ldr w8, [x21, #32]
    add x1, sp, #288
    add x2, sp, #288
    add x24, sp, #288
    stp q0, q1, [sp, #288]
    ldr w9, [sp, #292]
    str w8, [sp, #320]
    sub w9, w9, #1
    str w9, [sp, #292]
    bl __lasm_real_mul
    mov w8, #1
    str w8, [sp, #364]
    cbz w20, .l740_3
    add x0, sp, #240
    add x1, sp, #288
    bl __lasm_real_log
    add x0, sp, #448
    mov w1, #6
    bl __lasm_real_constant
    add x0, sp, #240
    add x1, sp, #240
    add x2, sp, #448
    mov w3, wzr
    bl __lasm_real_add
.l740_3:
    mov x21, xzr
    mov w8, #1
    add x25, sp, #328
    mov w26, #36
.l740_4:
    add x0, sp, #32
    mov w1, wzr
    mov w27, w8
    bl __lasm_real_whole
    add x0, sp, #204
    mov w1, wzr
    bl __lasm_real_whole
    add x0, sp, #160
    mov w1, w21
    bl __lasm_real_whole
    tst w27, #0x1
    mov w22, wzr
    csel x8, x25, x24, ne
    ldp q0, q1, [x8]
    ldr w8, [x8, #32]
    str w8, [sp, #432]
    stp q0, q1, [sp, #400]
.l740_5:
    add x0, sp, #32
    add x1, sp, #32
    add x2, sp, #400
    mov w3, wzr
    bl __lasm_real_add
    cbz w20, .l740_6
    add x0, sp, #112
    add x1, sp, #400
    add x2, sp, #160
    bl __lasm_real_mul
    add x0, sp, #204
    add x1, sp, #204
    add x2, sp, #112
    mov w3, wzr
    bl __lasm_real_add
    add w22, w22, #1
    add x0, sp, #112
    add x1, sp, #328
    mov w2, w22
    bl __lasm_real_part
    add x0, sp, #160
    add x1, sp, #160
    add x2, sp, #112
    mov w3, wzr
    bl __lasm_real_add
    add w23, w22, w21
    add x0, sp, #112
    add x1, sp, #328
    mov w2, w23
    bl __lasm_real_part
    add x0, sp, #160
    add x1, sp, #160
    add x2, sp, #112
    mov w3, wzr
    bl __lasm_real_add
    b .l740_7
.l740_6:
    add w22, w22, #1
    add w23, w22, w21
.l740_7:
    add x0, sp, #400
    add x1, sp, #400
    add x2, sp, #364
    bl __lasm_real_mul
    mul w2, w23, w22
    add x0, sp, #400
    add x1, sp, #400
    bl __lasm_real_part
    ldr w8, [sp, #432]
    cbz w8, .l740_8
    ldr w8, [sp, #404]
    cmn w8, #225
    b.gt .l740_5
.l740_8:
    cbz w20, .l740_9
    add x0, sp, #448
    add x1, sp, #32
    add x2, sp, #240
    bl __lasm_real_mul
    ldr w8, [sp, #452]
    add x0, sp, #32
    add x1, sp, #448
    add x2, sp, #204
    mov w3, #1
    add w8, w8, #1
    str w8, [sp, #452]
    bl __lasm_real_add
    tbnz w27, #0, .l740_10
    add x0, sp, #448
    add x1, sp, #328
    add x2, sp, #288
    bl __lasm_real_div
    add x0, sp, #32
    add x1, sp, #32
    add x2, sp, #448
    mov w3, #1
    bl __lasm_real_add
.l740_10:
    add x0, sp, #448
    mov w1, wzr
    bl __lasm_real_constant
    ldr w8, [sp, #452]
    add x0, sp, #32
    add x1, sp, #32
    add x2, sp, #448
    add w8, w8, #1
    str w8, [sp, #452]
    bl __lasm_real_div
.l740_9:
    ldr x9, [sp, #24]
    ldp q0, q1, [sp, #32]
    madd x9, x21, x26, x9
    ldr w10, [sp, #64]
    mov w8, wzr
    mov w21, #1
    stp q0, q1, [x9]
    str w10, [x9, #32]
    tbnz w27, #0, .l740_4
    b .l740_11
.l740_0:
    mov x0, x21
    mov w1, #1
    bl __lasm_real_round
    add x0, sp, #448
    bl __lasm_real_turns
    mov w22, w0
    add x0, sp, #288
    add x1, sp, #448
    mov w2, #1
    bl __lasm_real_wave
    add x0, sp, #240
    add x1, sp, #448
    mov w2, wzr
    bl __lasm_real_wave
    tbz w22, #0, .l740_12
    ldp q0, q1, [sp, #288]
    ldr w8, [sp, #272]
    ldp q2, q3, [sp, #240]
    ldr w9, [sp, #320]
    str w8, [sp, #320]
    stp q0, q1, [sp, #240]
    ldr w10, [sp, #240]
    stp q0, q1, [sp, #448]
    str w9, [sp, #480]
    eor w8, w10, #0x1
    stp q2, q3, [sp, #288]
    str w9, [sp, #272]
    str w8, [sp, #240]
.l740_12:
    cmp w22, #2
    b.lo .l740_13
    ldr w8, [sp, #288]
    ldr w9, [sp, #240]
    eor w8, w8, #0x1
    eor w9, w9, #0x1
    str w8, [sp, #288]
    str w9, [sp, #240]
.l740_13:
    add x0, sp, #204
    mov w1, wzr
    add x26, sp, #328
    bl __lasm_real_constant
    ldr w8, [sp, #208]
    add x0, sp, #204
    add x1, sp, #204
    mov x2, x21
    add w8, w8, #1
    str w8, [sp, #208]
    bl __lasm_real_mul
    add x0, sp, #204
    add x1, sp, #204
    bl __lasm_real_root
    add x0, sp, #204
    add x1, sp, #328
    add x2, sp, #204
    bl __lasm_real_div
    add x0, sp, #364
    add x1, sp, #328
    mov x2, x21
    bl __lasm_real_div
    ldr w8, [sp, #368]
    cmp w20, #0
    add x9, sp, #112
    add x10, sp, #160
    cset w11, eq
    mov x24, xzr
    sub w8, w8, #3
    add x25, sp, #32
    str w11, [sp, #20]
    str w8, [sp, #368]
    csel x8, x9, x10, eq
    csel x22, x10, x9, eq
    str x8, [sp, #8]
    mov w28, #1
    mov w27, #36
.l740_14:
    ldp q0, q1, [x26]
    add x0, x25, #36
    ldr w8, [sp, #360]
    mov w1, wzr
    stp q0, q1, [sp, #32]
    str w8, [sp, #64]
    bl __lasm_real_whole
    ldp q0, q1, [x26]
    lsl x29, x24, #2
    ldr w8, [sp, #360]
    mov w21, #1048576
    mov w19, #1
    mov w23, #1
    stp q0, q1, [sp, #400]
    str w8, [sp, #432]
.l740_15:
    add x0, sp, #400
    add x1, sp, #400
    add x2, sp, #364
    mul w20, w19, w19
    bl __lasm_real_mul
    sub w8, w29, w20
    sub w9, w20, w29
    cmp x29, x20
    csel w2, w8, w9, hi
    add x0, sp, #400
    add x1, sp, #400
    cset w20, lo
    bl __lasm_real_times
    ldr w8, [sp, #400]
    add x0, sp, #400
    add x1, sp, #400
    mov w2, w23
    eor w8, w8, w20
    str w8, [sp, #400]
    bl __lasm_real_part
    ldr w20, [sp, #404]
    cmn w20, #224
    b.lt .l740_16
    cmp w20, w21
    b.gt .l740_16
    ldp q0, q1, [sp, #400]
    and w11, w23, #0x1
    umaddl x0, w11, w27, x25
    ubfx w9, w23, #1, #1
    ldr w8, [sp, #432]
    add x2, sp, #448
    mov w3, wzr
    stp q0, q1, [sp, #448]
    ldr w10, [sp, #448]
    mov x1, x0
    str w8, [sp, #480]
    eor w9, w10, w9
    str w9, [sp, #448]
    bl __lasm_real_add
    add w23, w23, #1
    add w19, w19, #2
    mov w21, w20
    b .l740_15
.l740_16:
    add x0, sp, #160
    add x1, sp, #240
    add x2, sp, #288
    mov w3, wzr
    bl __lasm_real_add
    add x0, sp, #112
    add x1, sp, #288
    add x2, sp, #240
    mov w3, #1
    bl __lasm_real_add
    tbz w28, #0, .l740_17
    add x0, sp, #448
    add x1, sp, #32
    mov x2, x22
    bl __lasm_real_mul
    ldr x2, [sp, #8]
    add x0, sp, #400
    add x1, x25, #36
    bl __lasm_real_mul
    ldr w3, [sp, #20]
    add x0, sp, #448
    add x1, sp, #448
    add x2, sp, #400
    bl __lasm_real_add
    ldr x8, [sp, #24]
    madd x0, x24, x27, x8
    add x1, sp, #448
    add x2, sp, #204
    bl __lasm_real_mul
    mov w28, wzr
    mov w24, #1
    b .l740_14
.l740_17:
    ldp q0, q1, [sp, #160]
    add x0, sp, #448
    ldp q2, q3, [sp, #112]
    add x1, sp, #32
    ldr w8, [sp, #144]
    ldr w9, [sp, #192]
    mov x2, x22
    stp q0, q1, [sp, #112]
    ldr w10, [sp, #112]
    str w8, [sp, #192]
    stp q2, q3, [sp, #160]
    eor w8, w10, #0x1
    stp q0, q1, [sp, #448]
    str w9, [sp, #480]
    str w9, [sp, #144]
    str w8, [sp, #112]
    bl __lasm_real_mul
    ldr x2, [sp, #8]
    add x0, sp, #400
    add x1, x25, #36
    bl __lasm_real_mul
    ldr w3, [sp, #20]
    add x0, sp, #448
    add x1, sp, #448
    add x2, sp, #400
    bl __lasm_real_add
    mov w8, #36
    ldr x9, [sp, #24]
    add x1, sp, #448
    madd x0, x24, x8, x9
    add x2, sp, #204
    bl __lasm_real_mul
.l740_11:
    add sp, sp, #496
    ldp x20, x19, [sp, #80]
    ldp x22, x21, [sp, #64]
    ldp x24, x23, [sp, #48]
    ldp x26, x25, [sp, #32]
    ldp x28, x27, [sp, #16]
    ldp x29, x30, [sp], #96
    ret

__lasm_bessel_of:
    sub sp, sp, #448
    mov w8, #-2147483647
    stp x22, x21, [sp, #416]
    bics wzr, w8, w0
    stp x24, x23, [sp, #400]
    cset w21, eq
    cmp w0, #0
    stp x20, x19, [sp, #432]
    mov w20, w1
    mov w19, w0
    cneg w23, w0, mi
    stp x29, x30, [sp, #368]
    stp x26, x25, [sp, #384]
    cbz w1, .l741_0
.l741_1:
    add x0, sp, #252
    add x22, sp, #172
    bl __lasm_real_of
    cmp w23, #2
    b.lo .l741_2
    cbnz w20, .l741_2
    ldr w8, [sp, #256]
    cmp w8, #31
    b.gt .l741_2
    ldr w9, [sp, #284]
    ldr w10, [sp, #280]
    cmn w8, #901
    ucvtf d0, w9
    mov x9, #4751297606875873280
    fmov d1, x9
    mov x9, #4318952042648305664
    fmov d2, x9
    fmul d0, d0, d1
    ucvtf d1, w10
    fadd d1, d0, d1
    scvtf d0, w23
    fmul d1, d1, d2
    b.gt .l741_3
    scvtf d1, wzr
    b .l741_4
.l741_0:
    mov v1.16b, v0.16b
    str q0, [sp]
    bl __eqtf2
    cmp w0, #0
    b.eq .l741_5
    ldr q0, [sp]
    mov v1.16b, v0.16b
    bl __addtf3
    b .l741_6
.l741_5:
    ldr q0, [sp]
    str q0, [sp, #16]
    ldr x22, [sp, #24]
    lsr x8, x22, #63
    and w8, w23, w8
    eor w21, w8, w21
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp]
    bl __eqtf2
    cmp w0, #0
    b.ne .l741_7
.l741_8:
    cbz w19, .l741_9
.l741_10:
    mov w0, wzr
    bl __floatsitf
    cmp w21, #0
    b.eq .l741_6
    adrp x8, .l741_11
    ldr q0, [x8, :lo12:.l741_11]
    b .l741_6
.l741_3:
    fneg d2, d1
    ldr w9, [sp, #252]
    add w8, w8, #1023
    lsl x8, x8, #52
    cmp w9, #0
    fcsel d1, d1, d2, eq
    fmov d2, x8
    fmul d1, d1, d2
.l741_4:
    fcmpe d0, d1
    b.pl .l741_12
.l741_2:
    add x0, sp, #288
    add x1, sp, #252
    mov w2, w20
    add x20, sp, #288
    bl __lasm_real_bessel
    cmp w19, #0
    mov w8, #36
    cset w9, ne
    cmp w23, #2
    umaddl x8, w9, w8, x20
    ldp q0, q1, [x8]
    ldr w8, [x8, #32]
    str w8, [sp, #240]
    stp q0, q1, [sp, #208]
    b.lo .l741_13
    cmp w19, #0
    mov w20, #20000
    cneg w8, w19, mi
    mov w19, #2
    sub w8, w8, #2
.l741_14:
    add x0, sp, #172
    add x1, sp, #208
    add x2, sp, #252
    mov w23, w8
    bl __lasm_real_div
    add x0, sp, #172
    add x1, sp, #172
    mov w2, w19
    bl __lasm_real_times
    add x0, sp, #172
    add x1, sp, #172
    add x2, sp, #288
    mov w3, #1
    bl __lasm_real_add
    ldp q0, q3, [x22]
    ldr w8, [sp, #240]
    ldp q1, q2, [sp, #208]
    str w8, [sp, #320]
    ldr w8, [sp, #204]
    stp q0, q3, [sp, #208]
    ldr w9, [sp, #212]
    stp q1, q2, [sp, #288]
    str w8, [sp, #240]
    cmp w9, w20
    b.gt .l741_13
    sub w8, w23, #1
    add w19, w19, #2
    cbnz w23, .l741_14
    b .l741_13
.l741_12:
    scvtf d0, w23
    adrp x8, .l741_15
    add x0, sp, #128
    ldr d1, [x8, :lo12:.l741_15]
    mov w1, wzr
    add x20, sp, #128
    fmul d0, d1, d0
    fsqrt d0, d0
    fcvtzs w26, d0
    add w8, w23, w26
    add w25, w8, #60
    bl __lasm_real_whole
    add x0, sp, #80
    mov w1, #1
    add x23, sp, #80
    bl __lasm_real_whole
    add x0, sp, #32
    mov w1, wzr
    bl __lasm_real_whole
    add x0, sp, #288
    add x1, sp, #252
    mov w2, wzr
    add x24, sp, #288
    bl __lasm_real_bessel
    cmp w25, #1
    b.lt .l741_16
    neg w8, w19
    cmp w19, w8
    cneg w25, w19, le
    add w8, w26, w25
    add w26, w26, #61
    lsl w8, w8, #1
    add w19, w8, #120
.l741_17:
    add x0, sp, #172
    add x1, sp, #80
    add x2, sp, #252
    bl __lasm_real_div
    add x0, sp, #172
    add x1, sp, #172
    mov w2, w19
    bl __lasm_real_times
    add x0, sp, #172
    add x1, sp, #172
    add x2, sp, #128
    mov w3, #1
    bl __lasm_real_add
    ldp q0, q1, [sp, #80]
    cmp w26, #2
    ldr w8, [sp, #112]
    stp q0, q1, [sp, #128]
    ldp q0, q1, [x22]
    str w8, [sp, #160]
    ldr w8, [sp, #204]
    stp q0, q1, [sp, #80]
    str w8, [sp, #112]
    b.ne .l741_18
    ldp q0, q1, [x22]
    ldr w8, [sp, #204]
    str w8, [sp, #64]
    stp q0, q1, [sp, #32]
.l741_18:
    sub w26, w26, #1
    sub w19, w19, #2
    add w8, w25, w26
    cmp w8, #1
    b.hi .l741_17
.l741_16:
    ldr w8, [sp, #328]
    ldr w9, [sp, #292]
    add x0, sp, #208
    cmp w8, w9
    mov w9, #36
    cset w8, gt
    csel x2, x20, x23, gt
    umaddl x1, w8, w9, x24
    bl __lasm_real_div
    add x0, sp, #208
    add x1, sp, #208
    add x2, sp, #32
    bl __lasm_real_mul
.l741_13:
    ldr w8, [sp, #208]
    add x0, sp, #208
    mov w1, #1
    eor w8, w8, w21
    str w8, [sp, #208]
    bl __lasm_real_round
.l741_6:
    ldp x20, x19, [sp, #432]
    ldp x22, x21, [sp, #416]
    ldp x24, x23, [sp, #400]
    ldp x26, x25, [sp, #384]
    ldp x29, x30, [sp, #368]
    add sp, sp, #448
    ret
.l741_7:
    mov x8, #9223090561878065152
    bics xzr, x8, x22
    b.ne .l741_19
    ldr q0, [sp]
    mov v1.16b, v0.16b
    bl __netf2
    cmp w0, #0
    b.eq .l741_8
.l741_19:
    ldr q0, [sp]
    bl fabsl
    b .l741_1
.l741_9:
    mov x8, #9223090561878065152
    bics xzr, x8, x22
    b.ne .l741_20
    ldr q0, [sp]
    mov v1.16b, v0.16b
    bl __netf2
    cmp w0, #0
    b.eq .l741_10
.l741_20:
    mov w0, #1
    bl __floatsitf
    b .l741_6
    .section .rodata
    .balign 16
.l741_11:
    .xword 0x0000000000000000, 0x8000000000000000
    .balign 8
.l741_15:
    .xword 0x4072c00000000000
    .balign 4

j0l:
    mov w0, wzr
    mov w1, wzr
    b __lasm_bessel_of

j1l:
    mov w0, #1
    mov w1, wzr
    b __lasm_bessel_of

jnl:
    mov w1, wzr
    b __lasm_bessel_of

ynl:
    sub sp, sp, #80
    mov v1.16b, v0.16b
    str x30, [sp, #48]
    stp x20, x19, [sp, #64]
    mov w19, w0
    str q0, [sp, #16]
    bl __eqtf2
    cmp w0, #0
    b.eq .l745_0
    ldr q0, [sp, #16]
    mov v1.16b, v0.16b
    bl __addtf3
.l745_1:
    str q0, [sp]
    b .l745_2
.l745_0:
    adrp x8, .l745_3
    ldr q0, [sp, #16]
    ldr q1, [x8, :lo12:.l745_3]
    bl __eqtf2
    cmp w0, #0
    mov w0, wzr
    cset w20, eq
    bl __floatsitf
    mov v1.16b, v0.16b
    tbz w20, #0, .l745_4
    str q1, [sp]
.l745_2:
    mov w0, wzr
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp, #16]
    bl __eqtf2
    ldr q0, [sp]
    mov w8, #-2147483647
    cmp w0, #0
    cset w9, eq
    bics wzr, w8, w19
    str q0, [sp, #32]
    cset w10, eq
    ldrb w8, [sp, #47]
    tst w10, w9
    eor w8, w8, #0x80
    strb w8, [sp, #47]
    b.eq .l745_5
    ldr q0, [sp, #32]
.l745_5:
    ldp x20, x19, [sp, #64]
    ldr x30, [sp, #48]
    add sp, sp, #80
    ret
.l745_4:
    ldr q0, [sp, #16]
    bl __letf2
    cmp w0, #0
    b.gt .l745_6
    mov w0, wzr
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp, #16]
    bl __netf2
    cmp w0, #0
    b.ne .l745_7
    mov w0, #-1
    bl __floatsitf
    str q0, [sp]
    ldr q0, [sp, #16]
    mov v1.16b, v0.16b
    bl __multf3
    mov v1.16b, v0.16b
    ldr q0, [sp]
    b .l745_8
.l745_6:
    mov w0, w19
    ldp x20, x19, [sp, #64]
    ldr q0, [sp, #16]
    ldr x30, [sp, #48]
    mov w1, #1
    add sp, sp, #80
    b __lasm_bessel_of
.l745_7:
    ldr q0, [sp, #16]
    mov v1.16b, v0.16b
    bl __subtf3
    adrp x8, .l745_9
    ldr q1, [x8, :lo12:.l745_9]
.l745_8:
    bl __divtf3
    b .l745_1
    .section .rodata
    .balign 16
.l745_3:
    .xword 0x0000000000000000, 0x7fff000000000000
.l745_9:
    .xword 0x0000000000000000, 0x0000000000000000
    .balign 4

y0l:
    mov w0, wzr
    b ynl

y1l:
    mov w0, #1
    b ynl

__lasm_scaled:
    sub sp, sp, #96
    str q0, [sp, #16]
    mov x9, #9223090561878065152
    ldr x8, [sp, #24]
    stp x30, x19, [sp, #80]
    bics xzr, x9, x8
    b.eq .l748_0
    mov x19, x0
    mov w0, wzr
    str q0, [sp]
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp]
    bl __netf2
    ldr q0, [sp]
    cmp w0, #0
    b.ne .l748_1
.l748_0:
    mov v1.16b, v0.16b
    bl __addtf3
    b .l748_2
.l748_1:
    add x0, sp, #44
    bl __lasm_real_of
    mov x8, #-40000
    mov w9, #40000
    ldr w10, [sp, #48]
    cmp x19, x8
    add x0, sp, #44
    mov w1, wzr
    csel x8, x19, x8, gt
    cmp x8, x9
    csel x8, x8, x9, lt
    add w8, w10, w8
    str w8, [sp, #48]
    bl __lasm_real_round
.l748_2:
    ldp x30, x19, [sp, #80]
    add sp, sp, #96
    ret

scalbnl:
    sxtw x0, w0
    b __lasm_scaled

scalblnl:
    b __lasm_scaled

ldexpl:
    sxtw x0, w0
    b __lasm_scaled

frexpl:
    sub sp, sp, #96
    str wzr, [x0]
    mov x9, #9223090561878065152
    str q0, [sp, #16]
    ldr x8, [sp, #24]
    stp x30, x19, [sp, #80]
    bics xzr, x9, x8
    b.eq .l752_0
    mov x19, x0
    mov w0, wzr
    str q0, [sp]
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp]
    bl __netf2
    ldr q0, [sp]
    cmp w0, #0
    b.ne .l752_1
.l752_0:
    mov v1.16b, v0.16b
    bl __addtf3
    b .l752_2
.l752_1:
    add x0, sp, #44
    bl __lasm_real_of
    ldr w8, [sp, #48]
    add x0, sp, #44
    mov w1, #1
    str wzr, [sp, #48]
    str w8, [x19]
    bl __lasm_real_round
.l752_2:
    ldp x30, x19, [sp, #80]
    add sp, sp, #96
    ret

ilogbl:
    sub sp, sp, #96
    mov w0, wzr
    str x30, [sp, #80]
    str q0, [sp]
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp]
    bl __eqtf2
    cmp w0, #0
    b.eq .l753_0
    ldr q0, [sp]
    mov v1.16b, v0.16b
    bl __eqtf2
    cmp w0, #0
    b.eq .l753_1
.l753_0:
    mov w0, wzr
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp]
    bl __eqtf2
    mov w8, #-2147483647
    cmp w0, #0
    cneg w0, w8, ne
.l753_2:
    ldr x30, [sp, #80]
    add sp, sp, #96
    ret
.l753_1:
    ldr q0, [sp]
    mov x9, #9223090561878065152
    str q0, [sp, #16]
    ldr x8, [sp, #24]
    bics xzr, x9, x8
    b.ne .l753_3
    ldr q0, [sp]
    mov v1.16b, v0.16b
    bl __eqtf2
    cmp w0, #0
    b.eq .l753_4
.l753_3:
    ldr q0, [sp]
    add x0, sp, #44
    bl __lasm_real_of
    ldr w8, [sp, #48]
    sub w0, w8, #1
    b .l753_2
.l753_4:
    mov w0, #2147483647
    b .l753_2

logbl:
    sub sp, sp, #64
    mov w0, wzr
    str x30, [sp, #48]
    str q0, [sp, #16]
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp, #16]
    bl __netf2
    cmp w0, #0
    b.ne .l754_0
    mov w0, #-1
    bl __floatsitf
    str q0, [sp]
    ldr q0, [sp, #16]
    bl fabsl
    mov v1.16b, v0.16b
    ldr q0, [sp]
    bl __divtf3
    b .l754_1
.l754_0:
    ldr q0, [sp, #16]
    mov x9, #9223090561878065152
    str q0, [sp, #32]
    ldr x8, [sp, #40]
    bics xzr, x9, x8
    b.ne .l754_2
    mov v1.16b, v0.16b
    bl __multf3
    b .l754_1
.l754_2:
    bl ilogbl
    bl __floatsitf
.l754_1:
    ldr x30, [sp, #48]
    add sp, sp, #64
    ret

significandl:
    sub sp, sp, #48
    str q0, [sp, #16]
    mov x9, #9223090561878065152
    ldr x8, [sp, #24]
    str x30, [sp, #32]
    bics xzr, x9, x8
    b.eq .l755_0
    mov w0, wzr
    str q0, [sp]
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp]
    bl __eqtf2
    ldr q0, [sp]
    cmp w0, #0
    b.ne .l755_1
.l755_0:
    ldr x30, [sp, #32]
    add sp, sp, #48
    ret
.l755_1:
    bl ilogbl
    neg w8, w0
    ldr q0, [sp]
    ldr x30, [sp, #32]
    sxtw x0, w8
    add sp, sp, #48
    b __lasm_scaled

modfl:
    sub sp, sp, #64
    stp q0, q0, [sp, #16]
    mov x9, #9223090561878065152
    ldr x8, [sp, #40]
    stp x30, x19, [sp, #48]
    mov x19, x0
    bics xzr, x9, x8
    b.ne .l756_0
    ldr q1, [sp, #16]
    bl __eqtf2
    ldr q1, [sp, #16]
    cmp w0, #0
    mov v0.16b, v1.16b
    b.eq .l756_1
    mov v0.16b, v1.16b
    bl truncl
    ldr q1, [sp, #16]
.l756_1:
    str q0, [sp]
    str q0, [x19]
    mov v0.16b, v1.16b
    bl __netf2
    ldr q1, [sp]
    cmp w0, #0
    b.ne .l756_2
    bl __floatsitf
    b .l756_3
.l756_0:
    bl truncl
    mov v1.16b, v0.16b
    str q0, [x19]
.l756_2:
    ldr q0, [sp, #16]
    bl __subtf3
.l756_3:
    ldp x30, x19, [sp, #48]
    ldr q1, [sp, #16]
    add sp, sp, #64
    b copysignl

fdiml:
    sub sp, sp, #48
    str x30, [sp, #32]
    stp q0, q1, [sp]
    bl __letf2
    cmp w0, #0
    b.gt .l757_0
    mov w0, wzr
    bl __floatsitf
    b .l757_1
.l757_0:
    ldp q0, q1, [sp]
    bl __subtf3
.l757_1:
    ldr x30, [sp, #32]
    add sp, sp, #48
    ret

__lasm_left:
    sub sp, sp, #144
    stp x20, x19, [sp, #128]
    mov x20, x0
    add x0, sp, #76
    str x30, [sp, #112]
    mov x19, x1
    stp q0, q1, [sp]
    bl __lasm_real_of
    ldr q0, [sp, #16]
    add x0, sp, #40
    bl __lasm_real_of
    ldr w9, [sp, #80]
    ldr w8, [sp, #44]
    mov w10, #-1
    str wzr, [x20]
    sub w14, w9, w8
    str w10, [x19]
    cmn w14, #1
    b.lt .l758_0
    ldr w10, [sp, #108]
    cbz w10, .l758_0
    ldp w13, w12, [sp, #68]
    ldr w11, [sp, #104]
    ldur x15, [sp, #96]
    orr x16, x11, x10, lsl #32
    orr x17, x13, x12, lsl #32
    ldur x12, [sp, #60]
    extr x10, x11, x15, #1
    mov w15, wzr
    lsr x11, x16, #1
    extr x12, x13, x12, #1
    lsr x13, x17, #1
    tbnz w14, #31, .l758_1
.l758_2:
    lsl w15, w15, #1
    subs x16, x11, x13
    b.hi .l758_3
    b.ne .l758_4
    cmp x10, x12
    b.lo .l758_4
.l758_3:
    subs x10, x10, x12
    orr w15, w15, #0x1
    cset w11, lo
    sub x11, x16, x11
.l758_4:
    cbz w14, .l758_1
    orr x16, x11, x10
    cbz x16, .l758_5
    extr x11, x11, x10, #63
    lsl x10, x10, #1
    sub w14, w14, #1
    b .l758_2
.l758_5:
    lsl w15, w15, w14
    cmp w14, #32
    csel w15, w15, wzr, lt
.l758_1:
    extr x14, x11, x10, #63
    cmp w9, w8
    str w15, [x20]
    cset w16, ge
    csel x14, x14, x11, ge
    cmp x14, x13
    b.hi .l758_6
    lsl x15, x10, x16
    b.ne .l758_7
    cmp x15, x12
    b.ls .l758_7
.l758_6:
    mov w12, #1
    b .l758_8
.l758_7:
    cmp x14, x13
    ccmp x15, x12, #0, eq
    cset w12, ne
    sbfx w12, w12, #0, #1
.l758_8:
    cmp w9, w8
    str w12, [x19]
    b.lt .l758_0
    mov w9, #8
    add x12, sp, #76
.l758_9:
    str wzr, [x12, x9]
    add x9, x9, #4
    cmp x9, #36
    b.ne .l758_9
    lsr x9, x10, #32
    add w8, w8, #1
    add x0, sp, #76
    stur x11, [sp, #104]
    stp w10, w9, [sp, #96]
    stp wzr, w8, [sp, #76]
    bl __lasm_real_settle
    add x0, sp, #76
    mov w1, #1
    bl __lasm_real_round
    ldp x20, x19, [sp, #128]
    ldr x30, [sp, #112]
    add sp, sp, #144
    ret
.l758_0:
    ldp x20, x19, [sp, #128]
    ldr q0, [sp]
    ldr x30, [sp, #112]
    add sp, sp, #144
    b fabsl

fmodl:
    sub sp, sp, #80
    mov w0, wzr
    str x30, [sp, #64]
    stp q0, q1, [sp]
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp, #16]
    bl __eqtf2
    ldr q0, [sp]
    cmp w0, #0
    b.eq .l759_0
    str q0, [sp, #48]
    mov x9, #9223090561878065152
    ldr x8, [sp, #56]
    bics xzr, x9, x8
    b.eq .l759_0
    ldr q0, [sp, #16]
    mov v1.16b, v0.16b
    bl __eqtf2
    ldr q0, [sp]
    cmp w0, #0
    b.eq .l759_1
.l759_0:
    ldr q1, [sp, #16]
    bl __multf3
    mov v1.16b, v0.16b
    bl __divtf3
.l759_2:
    ldr x30, [sp, #64]
    add sp, sp, #80
    ret
.l759_1:
    ldr q1, [sp, #16]
    mov x9, #9223090561878065152
    str q1, [sp, #32]
    ldr x8, [sp, #40]
    bics xzr, x9, x8
    b.ne .l759_3
    mov v0.16b, v1.16b
    ldr q1, [sp, #16]
    bl __eqtf2
    ldp q0, q1, [sp]
    cmp w0, #0
    b.eq .l759_2
.l759_3:
    add x0, sp, #76
    add x1, sp, #72
    bl __lasm_left
    ldr q1, [sp]
    ldr x30, [sp, #64]
    add sp, sp, #80
    b copysignl

remquol:
    sub sp, sp, #144
    stp x20, x19, [sp, #128]
    mov x19, x0
    mov w0, wzr
    stp x30, x23, [sp, #96]
    stp x22, x21, [sp, #112]
    stp q0, q1, [sp]
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp, #16]
    bl __eqtf2
    ldr q0, [sp]
    cmp w0, #0
    b.eq .l760_0
    str q0, [sp, #64]
    mov x8, #9223090561878065152
    ldr x20, [sp, #72]
    bics xzr, x8, x20
    b.eq .l760_0
    ldr q0, [sp, #16]
    mov v1.16b, v0.16b
    bl __eqtf2
    ldr q0, [sp]
    cmp w0, #0
    b.eq .l760_1
.l760_0:
    ldr q1, [sp, #16]
    bl __multf3
    mov v1.16b, v0.16b
    bl __divtf3
.l760_2:
    ldp x20, x19, [sp, #128]
    ldp x22, x21, [sp, #112]
    ldp x30, x23, [sp, #96]
    add sp, sp, #144
    ret
.l760_1:
    ldr q0, [sp, #16]
    mov x8, #9223090561878065152
    str q0, [sp, #48]
    ldr x22, [sp, #56]
    bics xzr, x8, x22
    b.ne .l760_3
    ldr q1, [sp, #16]
    bl __netf2
    ldr q0, [sp, #16]
    cmp w0, #0
    b.eq .l760_4
.l760_3:
    lsr x21, x20, #63
    lsr x22, x22, #63
    bl fabsl
    mov v1.16b, v0.16b
    ldr q0, [sp]
    add x0, sp, #92
    add x1, sp, #88
    str q1, [sp, #16]
    bl __lasm_left
    ldr w8, [sp, #88]
    cmp w8, #1
    b.lt .l760_5
    ldr w23, [sp, #92]
    b .l760_6
.l760_5:
    ldr w23, [sp, #92]
    cbnz w8, .l760_7
    tbz w23, #0, .l760_7
.l760_6:
    ldr q1, [sp, #16]
    bl __subtf3
    add w23, w23, #1
.l760_7:
    str q0, [sp]
    and w8, w23, #0x7
    cmp w21, w22
    mov w0, wzr
    cneg w8, w8, ne
    str w8, [x19]
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp]
    bl __netf2
    ldr q0, [sp]
    cmp w0, #0
    b.ne .l760_8
    bl __floatsitf
.l760_8:
    str q0, [sp, #32]
    cmp x20, #0
    ldrb w8, [sp, #47]
    eor w8, w8, #0x80
    strb w8, [sp, #47]
    b.ge .l760_2
    ldr q0, [sp, #32]
    b .l760_2
.l760_4:
    ldr q0, [sp]
    str wzr, [x19]
    b .l760_2

remainderl:
    str x30, [sp, #-16]!
    add x0, sp, #12
    bl remquol
    ldr x30, [sp], #16
    ret

dreml:
    str x30, [sp, #-16]!
    add x0, sp, #12
    bl remquol
    ldr x30, [sp], #16
    ret

__lasm_step:
    sub sp, sp, #80
    stp x30, x19, [sp, #64]
    mov w19, w0
    mov w0, wzr
    str q0, [sp]
    str q0, [sp, #48]
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp]
    bl __netf2
    cmp w0, #0
    b.ne .l763_0
    bl __floatsitf
    mov w8, #1
    str q0, [sp, #48]
    cmp w19, #0
    str w8, [sp, #48]
    ldr q0, [sp, #48]
    str q0, [sp, #16]
    ldrb w8, [sp, #31]
    eor w8, w8, #0x80
    strb w8, [sp, #31]
    b.eq .l763_1
    ldr q0, [sp, #16]
    b .l763_1
.l763_0:
    ldr q0, [sp]
    mov w10, #1
    mov x8, xzr
    add x11, sp, #48
    str q0, [sp, #32]
    ldr x9, [sp, #40]
    lsr x9, x9, #63
    cmp w9, w19
    cneg w10, w10, ne
.l763_2:
    ldr w12, [x11, x8]
    cmp w9, w19
    add w13, w12, w10
    str w13, [x11, x8]
    b.ne .l763_3
    cbz w13, .l763_4
    b .l763_5
.l763_3:
    cbnz w12, .l763_5
.l763_4:
    add x8, x8, #4
    cmp x8, #16
    b.ne .l763_2
.l763_5:
    ldr q0, [sp, #48]
.l763_1:
    ldp x30, x19, [sp, #64]
    add sp, sp, #80
    ret

nextafterl:
    sub sp, sp, #64
    stp q0, q1, [sp]
    mov v1.16b, v0.16b
    str x30, [sp, #48]
    bl __netf2
    cmp w0, #0
    b.ne .l764_0
    ldr q0, [sp, #16]
    mov v1.16b, v0.16b
    bl __eqtf2
    cmp w0, #0
    b.eq .l764_1
.l764_0:
    ldp q0, q1, [sp]
    bl __addtf3
.l764_2:
    ldr x30, [sp, #48]
    add sp, sp, #64
    ret
.l764_1:
    ldp q0, q1, [sp]
    bl __eqtf2
    cmp w0, #0
    b.ne .l764_3
.l764_4:
    ldr q0, [sp, #16]
    b .l764_2
.l764_3:
    ldp q1, q0, [sp]
    bl __lttf2
    cmp w0, #0
    ldr q0, [sp]
    cset w0, lt
    bl __lasm_step
    str q0, [sp, #32]
    ldrh w8, [sp, #46]
    ands w8, w8, #0x7fff
    b.eq .l764_5
    mov w9, #32767
    cmp w8, w9
    b.ne .l764_2
    mov v1.16b, v0.16b
    str q0, [sp, #16]
    bl __netf2
    cmp w0, #0
    b.ne .l764_4
    mov w8, #2130706432
    str w8, [sp, #60]
    str w8, [sp, #56]
    ldr s0, [sp, #60]
    ldr s1, [sp, #56]
    fmul s0, s0, s1
    str s0, [sp, #60]
    b .l764_4
.l764_5:
    mov w8, #8388608
    str w8, [sp, #60]
    str w8, [sp, #56]
    ldr s2, [sp, #60]
    ldr s1, [sp, #56]
    fmul s1, s2, s1
    str s1, [sp, #60]
    b .l764_2

nexttowardl:
    b nextafterl

nextupl:
    sub sp, sp, #32
    mov v1.16b, v0.16b
    str x30, [sp, #16]
    str q0, [sp]
    bl __netf2
    cmp w0, #0
    b.ne .l766_0
    adrp x8, .l766_1
    ldr q0, [sp]
    ldr q1, [x8, :lo12:.l766_1]
    bl __netf2
    cmp w0, #0
    b.ne .l766_2
.l766_0:
    ldr q0, [sp]
    mov v1.16b, v0.16b
    bl __addtf3
    ldr x30, [sp, #16]
    add sp, sp, #32
    ret
.l766_2:
    ldr q0, [sp]
    ldr x30, [sp, #16]
    mov w0, wzr
    add sp, sp, #32
    b __lasm_step
    .section .rodata
    .balign 16
.l766_1:
    .xword 0x0000000000000000, 0x7fff000000000000
    .balign 4

nextdownl:
    sub sp, sp, #32
    mov v1.16b, v0.16b
    str x30, [sp, #16]
    str q0, [sp]
    bl __netf2
    cmp w0, #0
    b.ne .l767_0
    adrp x8, .l767_1
    ldr q0, [sp]
    ldr q1, [x8, :lo12:.l767_1]
    bl __netf2
    cmp w0, #0
    b.ne .l767_2
.l767_0:
    ldr q0, [sp]
    mov v1.16b, v0.16b
    bl __addtf3
    ldr x30, [sp, #16]
    add sp, sp, #32
    ret
.l767_2:
    ldr q0, [sp]
    ldr x30, [sp, #16]
    mov w0, #1
    add sp, sp, #32
    b __lasm_step
    .section .rodata
    .balign 16
.l767_1:
    .xword 0x0000000000000000, 0xffff000000000000
    .balign 4

nexttoward:
    sub sp, sp, #32
    str d8, [sp, #16]
    fmov d8, d0
    str x30, [sp, #24]
    str q1, [sp]
    bl __extenddftf2
    mov v1.16b, v0.16b
    bl __netf2
    cmp w0, #0
    b.ne .l768_0
    ldr q0, [sp]
    mov v1.16b, v0.16b
    bl __eqtf2
    cmp w0, #0
    b.eq .l768_1
.l768_0:
    fmov d0, d8
    bl __extenddftf2
    ldr q1, [sp]
    bl __addtf3
.l768_2:
    bl __trunctfdf2
    ldr x30, [sp, #24]
    ldr d8, [sp, #16]
    add sp, sp, #32
    ret
.l768_1:
    fmov d0, d8
    bl __extenddftf2
    ldr q1, [sp]
    bl __netf2
    cmp w0, #0
    b.ne .l768_3
    ldr q0, [sp]
    b .l768_2
.l768_3:
    fmov d0, d8
    bl __extenddftf2
    ldr q1, [sp]
    bl __lttf2
    mov x8, #-4503599627370496
    mov x9, #9218868437227405312
    cmp w0, #0
    fmov d0, x8
    fmov d1, x9
    ldr x30, [sp, #24]
    fcsel d1, d1, d0, lt
    fmov d0, d8
    ldr d8, [sp, #16]
    add sp, sp, #32
    b nextafter

nexttowardf:
    sub sp, sp, #32
    str d8, [sp, #16]
    fmov s8, s0
    str x30, [sp, #24]
    str q1, [sp]
    bl __extendsftf2
    mov v1.16b, v0.16b
    bl __netf2
    cmp w0, #0
    b.ne .l769_0
    ldr q0, [sp]
    mov v1.16b, v0.16b
    bl __eqtf2
    cmp w0, #0
    b.eq .l769_1
.l769_0:
    fmov s0, s8
    bl __extendsftf2
    ldr q1, [sp]
    bl __addtf3
.l769_2:
    bl __trunctfsf2
    ldr x30, [sp, #24]
    ldr d8, [sp, #16]
    add sp, sp, #32
    ret
.l769_1:
    fmov s0, s8
    bl __extendsftf2
    ldr q1, [sp]
    bl __netf2
    cmp w0, #0
    b.ne .l769_3
    ldr q0, [sp]
    b .l769_2
.l769_3:
    fmov s0, s8
    bl __extendsftf2
    ldr q1, [sp]
    bl __lttf2
    mov w8, #-8388608
    mov w9, #2139095040
    cmp w0, #0
    fmov s0, w8
    fmov s1, w9
    ldr x30, [sp, #24]
    fcsel s1, s1, s0, lt
    fmov s0, s8
    ldr d8, [sp, #16]
    add sp, sp, #32
    b nextafterf

__lasm_whole:
    sub sp, sp, #160
    str q0, [sp, #96]
    ldrh w8, [sp, #110]
    stp x30, x21, [sp, #128]
    stp x20, x19, [sp, #144]
    ubfx w9, w8, #4, #11
    cmp w9, #1030
    b.ls .l770_0
    and w8, w8, #0x7fff
    mov w9, #32767
    cmp w8, w9
    b.ne .l770_1
    mov v1.16b, v0.16b
    bl __addtf3
    b .l770_1
.l770_0:
    mov w19, w0
    mov w0, wzr
    str q0, [sp, #48]
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp, #48]
    bl __eqtf2
    ldr q0, [sp, #48]
    cmp w0, #0
    b.ne .l770_2
.l770_1:
    ldp x20, x19, [sp, #144]
    ldp x30, x21, [sp, #128]
    add sp, sp, #160
    ret
.l770_2:
    bl fabsl
    str q0, [sp, #32]
    bl floorl
    mov v1.16b, v0.16b
    ldr q0, [sp, #32]
    str q1, [sp, #16]
    bl __subtf3
    str q0, [sp, #32]
    cbz w19, .l770_3
    mov w0, wzr
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp, #48]
    bl __lttf2
    cmp w0, #0
    cset w21, lt
    bl __lasm_rounding
    mov w20, w0
    cbz w0, .l770_4
    cmp w20, #3
    b.ne .l770_5
    mov w20, #-1
    b .l770_4
.l770_5:
    cmp w20, #1
    cset w8, eq
    eor w8, w21, w8
    cmp w8, #0
    mov w8, #-1
    cneg w20, w8, eq
.l770_4:
    ldr q0, [sp, #32]
    cmp w19, #2
    b.ne .l770_6
    adrp x8, .l770_7
    ldr q1, [x8, :lo12:.l770_7]
    bl __eqtf2
    ldr q0, [sp, #32]
    cmp w0, #0
    b.eq .l770_6
    mov w8, #1
    scvtf s2, w8
    mov w8, #897581056
    fmov s1, w8
    fadd s1, s2, s1
    str s1, [sp, #124]
    str s1, [sp, #120]
    ldr s2, [sp, #124]
    ldr s1, [sp, #120]
    fmul s1, s2, s1
    str s1, [sp, #124]
.l770_6:
    cbz w20, .l770_3
    cmp w20, #1
    b.lt .l770_8
    adrp x8, .l770_7
    ldr q1, [x8, :lo12:.l770_7]
    bl __netf2
.l770_9:
    cmp w0, #0
    b.ne .l770_10
    b .l770_8
.l770_3:
    adrp x8, .l770_11
    ldr q1, [x8, :lo12:.l770_11]
    str q1, [sp]
    bl __gttf2
    cmp w0, #0
    b.le .l770_12
.l770_10:
    mov w0, #1
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp, #16]
    bl __addtf3
.l770_13:
    ldr q1, [sp, #48]
    b .l770_14
.l770_12:
    ldr q0, [sp, #32]
    ldr q1, [sp]
    bl __netf2
    cmp w0, #0
    b.ne .l770_8
    ldr q0, [sp, #16]
    str q0, [sp, #80]
    ldr x8, [sp, #88]
    ubfx x8, x8, #52, #11
    cmp x8, #1030
    b.hi .l770_13
    mov w0, #2
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp, #16]
    bl __divtf3
    str q0, [sp, #64]
    mov x8, #4642929740842270720
    ldr x9, [sp, #72]
    and x9, x9, #0x7ff0000000000000
    cmp x9, x8
    b.ls .l770_15
.l770_8:
    ldr q1, [sp, #48]
    ldr q0, [sp, #16]
.l770_14:
    ldp x20, x19, [sp, #144]
    ldp x30, x21, [sp, #128]
    add sp, sp, #160
    b copysignl
.l770_15:
    str q0, [sp, #32]
    bl truncl
    ldr q1, [sp, #32]
    bl __eqtf2
    b .l770_9
    .section .rodata
    .balign 16
.l770_7:
    .xword 0x0000000000000000, 0x0000000000000000
.l770_11:
    .xword 0x0000000000000000, 0x3ffe000000000000
    .balign 4

roundevenl:
    mov w0, wzr
    b __lasm_whole

nearbyintl:
    mov w0, #1
    b __lasm_whole

rintl:
    mov w0, #2
    b __lasm_whole

lrintl:
    str x30, [sp, #-16]!
    mov w0, #2
    bl __lasm_whole
    bl __fixtfdi
    ldr x30, [sp], #16
    ret

llrintl:
    str x30, [sp, #-16]!
    mov w0, #2
    bl __lasm_whole
    bl __fixtfdi
    ldr x30, [sp], #16
    ret

lroundl:
    str x30, [sp, #-16]!
    bl roundl
    bl __fixtfdi
    ldr x30, [sp], #16
    ret

llroundl:
    str x30, [sp, #-16]!
    bl roundl
    bl __fixtfdi
    ldr x30, [sp], #16
    ret

fminl:
    sub sp, sp, #48
    stp q0, q1, [sp]
    mov v1.16b, v0.16b
    str x30, [sp, #32]
    bl __netf2
    cmp w0, #0
    b.eq .l778_0
    ldr q0, [sp, #16]
    b .l778_1
.l778_0:
    ldp q1, q0, [sp]
    bl __lttf2
    cmp w0, #0
    b.ge .l778_2
    ldr q0, [sp, #16]
    str q0, [sp]
.l778_2:
    ldr q0, [sp]
.l778_1:
    ldr x30, [sp, #32]
    add sp, sp, #48
    ret

fmaxl:
    sub sp, sp, #48
    stp q0, q1, [sp]
    mov v1.16b, v0.16b
    str x30, [sp, #32]
    bl __netf2
    cmp w0, #0
    b.eq .l779_0
    ldr q0, [sp, #16]
    b .l779_1
.l779_0:
    ldp q1, q0, [sp]
    bl __gttf2
    cmp w0, #0
    b.le .l779_2
    ldr q0, [sp, #16]
    str q0, [sp]
.l779_2:
    ldr q0, [sp]
.l779_1:
    ldr x30, [sp, #32]
    add sp, sp, #48
    ret

fmal:
    sub sp, sp, #368
    str q0, [sp, #80]
    mov x8, #9223090561878065152
    ldr x9, [sp, #88]
    str x29, [sp, #304]
    stp x30, x23, [sp, #320]
    bics xzr, x8, x9
    stp x22, x21, [sp, #336]
    stp x20, x19, [sp, #352]
    str q2, [sp, #32]
    b.eq .l780_0
    str q1, [sp, #64]
    ldr x9, [sp, #72]
    bics xzr, x8, x9
    b.eq .l780_0
    mov w0, wzr
    stp q1, q0, [sp]
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp, #16]
    bl __eqtf2
    ldp q1, q0, [sp]
    cmp w0, #0
    b.eq .l780_0
    mov w0, wzr
    bl __floatsitf
    mov v1.16b, v0.16b
    ldr q0, [sp]
    bl __netf2
    ldp q1, q0, [sp]
    cmp w0, #0
    b.ne .l780_1
.l780_0:
    bl __multf3
    ldr q1, [sp, #32]
.l780_2:
    bl __addtf3
.l780_3:
    ldp x20, x19, [sp, #352]
    ldr x29, [sp, #304]
    ldp x22, x21, [sp, #336]
    ldp x30, x23, [sp, #320]
    add sp, sp, #368
    ret
.l780_1:
    ldr q2, [sp, #32]
    mov x9, #9223090561878065152
    str q2, [sp, #48]
    ldr x8, [sp, #56]
    bics xzr, x9, x8
    b.ne .l780_4
    mov v0.16b, v2.16b
    mov v1.16b, v2.16b
    b .l780_2
.l780_4:
    add x0, sp, #268
    bl __lasm_real_of
    ldr q0, [sp]
    add x0, sp, #232
    bl __lasm_real_of
    ldr q0, [sp, #32]
    add x0, sp, #196
    bl __lasm_real_of
    mov x8, xzr
    add x9, sp, #100
    add x10, sp, #148
.l780_5:
    str wzr, [x9, x8]
    str wzr, [x10, x8]
    add x8, x8, #4
    cmp x8, #48
    b.ne .l780_5
    ldp q1, q0, [sp]
    add x9, sp, #148
    mov x8, xzr
    add x10, x9, #16
    add x11, sp, #268
    add x12, sp, #232
.l780_6:
    add x14, x11, x8, lsl #2
    mov x13, xzr
    mov x15, xzr
    ldr w14, [x14, #20]
.l780_7:
    add x16, x12, x13
    ldr w17, [x10, x13]
    ldr w16, [x16, #20]
    add x15, x15, x17
    umaddl x15, w16, w14, x15
    str w15, [x10, x13]
    add x13, x13, #4
    lsr x15, x15, #32
    cmp x13, #16
    b.ne .l780_7
    add x13, x9, x8, lsl #2
    add x8, x8, #1
    add x10, x10, #4
    cmp x8, #4
    str w15, [x13, #32]
    b.ne .l780_6
    mov x8, xzr
    add x9, sp, #196
    add x10, sp, #100
.l780_8:
    add x11, x9, x8
    add x12, x10, x8
    add x8, x8, #4
    ldr w11, [x11, #20]
    cmp x8, #16
    str w11, [x12, #32]
    b.ne .l780_8
    ldp w12, w11, [sp, #232]
    ldr w9, [sp, #272]
    ldr w13, [sp, #228]
    mov w14, #1048576
    ldr w10, [sp, #200]
    add x15, sp, #100
    add x16, sp, #148
    add w11, w11, w9
    cmp w13, #0
    ldr w8, [sp, #268]
    sub w13, w11, w10
    ldr w9, [sp, #196]
    add x18, x15, #4
    csel w13, w14, w13, eq
    add x0, x16, #4
    mov w3, #1
    cmp w13, #0
    cneg w17, w13, mi
    csel x14, x16, x15, lt
    csel x15, x15, x16, lt
    csel x16, x18, x0, lt
    add w17, w17, #1
    csel x18, x0, x18, lt
    mov w0, #12
.l780_9:
    tst w3, #0x1
    mov w1, w3
    csinc w5, w17, wzr, eq
    csel x2, x15, x14, ne
    lsr w3, w5, #5
    cmp w5, #32
    b.hs .l780_10
    mov w4, wzr
    b .l780_11
.l780_10:
    cmp w3, #12
    mov w4, wzr
    mov x7, x2
    csel w6, w3, w0, lo
.l780_12:
    ldr w19, [x7], #4
    subs x6, x6, #1
    orr w4, w19, w4
    b.ne .l780_12
.l780_11:
    cmp w5, #383
    and w5, w5, #0x1f
    b.hi .l780_13
    cbz w5, .l780_13
    ldr w6, [x2, x3, lsl #2]
    neg w7, w5
    lsl w6, w6, w7
    orr w4, w6, w4
.l780_13:
    tst w1, #0x1
    add x7, x2, x3, lsl #2
    mov x19, xzr
    csel x6, x16, x18, ne
    add x6, x6, x3, lsl #2
.l780_14:
    add x20, x3, x19
    subs x21, x20, #11
    b.hi .l780_15
    ldr w20, [x7, x19, lsl #2]
    cbz x21, .l780_16
    ldr w21, [x6, x19, lsl #2]
    b .l780_16
.l780_15:
    mov w20, wzr
    mov w21, wzr
.l780_16:
    lsl w21, w21, #1
    eor x22, x5, #0x1f
    lsr w23, w20, w5
    cmp w5, #0
    lsl w21, w21, w22
    orr w21, w21, w23
    csel w20, w21, w20, ne
    str w20, [x2, x19, lsl #2]
    add x19, x19, #1
    cmp x19, #12
    b.ne .l780_14
    cmp w4, #0
    ldr w4, [x2]
    mov w3, wzr
    cset w5, ne
    orr w4, w4, w5
    str w4, [x2]
    tbnz w1, #0, .l780_9
    eor w8, w12, w8
    cmp w13, #0
    mov x14, xzr
    csel w10, w10, w11, lt
    cmp w8, w9
    add x13, sp, #148
    cset w11, ne
    csetm w12, ne
    add x15, sp, #100
.l780_17:
    ldr w16, [x13, x14]
    ldr w17, [x15, x14]
    eor w17, w17, w12
    add x11, x11, x16
    add x11, x11, x17
    str w11, [x13, x14]
    add x14, x14, #4
    lsr x11, x11, #32
    cmp x14, #48
    b.ne .l780_17
    cmp w8, w9
    add w9, w10, #1
    b.eq .l780_18
    cbnz x11, .l780_18
    mov x10, xzr
    mov w12, #1
    add x11, sp, #148
.l780_19:
    ldr w13, [x11, x10]
    mvn w13, w13
    add x12, x12, x13
    str w12, [x11, x10]
    add x10, x10, #4
    lsr x12, x12, #32
    cmp x10, #48
    b.ne .l780_19
    eor w8, w8, #0x1
.l780_18:
    add x11, sp, #148
    mov x10, xzr
    add x11, x11, #44
.l780_20:
    ldr w12, [x11, x10, lsl #2]
    cbnz w12, .l780_21
    sub x10, x10, #1
    sub w9, w9, #32
    cmn x10, #12
    b.ne .l780_20
    b .l780_0
.l780_21:
    cmn w10, #12
    b.eq .l780_0
    add x14, sp, #148
    mov x13, xzr
    neg x11, x10
    add x12, x10, #5
    add x14, x14, #20
    add x15, sp, #268
.l780_22:
    cmn x10, #5
    b.lt .l780_23
    ldr w16, [x14, x10, lsl #2]
    b .l780_24
.l780_23:
    mov w16, wzr
.l780_24:
    add x17, x15, x13
    add x13, x13, #4
    add x10, x10, #1
    cmp x13, #28
    str w16, [x17, #8]
    b.ne .l780_22
    cmp w11, #4
    b.gt .l780_25
    mov w10, wzr
    and x11, x12, #0xffffffff
    add x12, sp, #148
.l780_26:
    ldr w13, [x12], #4
    subs x11, x11, #1
    orr w10, w13, w10
    b.ne .l780_26
    cmp w10, #0
    cset w19, ne
    b .l780_27
.l780_25:
    mov w19, wzr
.l780_27:
    add x0, sp, #268
    str w9, [sp, #272]
    str w8, [sp, #268]
    bl __lasm_real_settle
    ldr w8, [sp, #276]
    add x0, sp, #268
    mov w1, wzr
    orr w8, w8, w19
    str w8, [sp, #276]
    bl __lasm_real_round
    b .l780_3

__lasm_real_constants:
    .word 0, 1, 34324134, 2322058356, 688016904, 2161908945, 3301335691, 560513588
    .word 3373259426, 0, 0, 2316113756, 1922610733, 1089684262, 66254511, 3387143064
    .word 3520035243, 2977044471, 0, 2, 2210799234, 3663591694, 3801083129, 2194868776
    .word 3931559467, 2863180822, 2472381917, 0, 1, 432019301, 3656986679, 792129017
    .word 1109370060, 2949297717, 1024321630, 2458288711, 0, 0, 3737559827, 323324749
    .word 3484454797, 1142497315, 2495385601, 636855604, 3946810947, 0, 0, 966875185
    .word 2889774359, 336175339, 1811858244, 1909754495, 349923469, 2423175810, 0, 0
    .word 201580340, 4133273625, 2714684474, 22203222, 3518906241, 2108737444, 2479122403, 0
    .word 0, 861416451, 2165714315, 3049819562, 12242526, 1943572770, 2554239256, 3532469010
    .word 0, 4294967295, 909193159, 4167183081, 268937504, 2578819602, 4132147942, 1435940780
    .word 3441863391, 0, 4294967295, 3733973723, 3087173010, 3313938736, 1850881531, 4178710809
    .word 1052918197, 2324271446, 0, 4294967294, 711260790, 598925192, 160984375, 3784901852
    .word 2188005338, 1393183022, 3562856637
    .balign 4

__lasm_real_stirling:
    .word 0, 4294967293, 2863311531, 2863311530, 2863311530, 2863311530, 2863311530, 2863311530
    .word 2863311530, 1, 4294967288, 3054198966, 1622543200, 190887435, 3054198966, 1622543200
    .word 190887435, 3054198966, 0, 4294967286, 3490513104, 13634816, 218157069, 3490513104
    .word 13634816, 218157069, 3490513104, 1, 4294967286, 2617884828, 3231451584, 163617801
    .word 2617884828, 3231451584, 163617801, 2617884828, 0, 4294967286, 2400554112, 1315966410
    .word 4266044957, 708597297, 1966719031, 3354991288, 3702059352, 1, 4294967287, 1483525278
    .word 3823374261, 1434897609, 2654879995, 3042471116, 3387155471, 4216686284, 0, 4294967289
    .word 3524075730, 550636832, 220254733, 3524075730, 550636832, 220254733, 3524075730, 1
    .word 4294967291, 625437068, 2629755139, 339105914, 2343423986, 52774761, 2057092833, 4061410904
    .word 0, 4294967294, 4291871672, 2982211635, 3502487540, 3236967423, 3283612849, 4029939664
    .word 3086266816, 1, 1, 3011546128, 1252459043, 1219578911, 3426657799, 3989730066
    .word 3237597037, 2990225416, 0, 4, 2812921990, 376439507, 2661753369, 1505758030
    .word 2057078884, 1728064826, 3597803921, 1, 8, 3019313900, 3865447765, 3024786066
    .word 3766264733, 1064382137, 1717622107, 2631477550, 0, 12, 3665038759, 1947051840
    .word 229064922, 2806045300, 1088058381, 3665038759, 2299635520, 1, 16, 2371099868
    .word 3528492076, 2497261103, 3029332403, 4285459492, 3797270361, 2366424432, 0, 20
    .word 2517187935, 592271403, 3702523544, 1147784366, 435048412, 923324866, 2832270413, 1
    .word 24, 379239364, 2595996678, 3150186006, 3288733338, 102144699, 379239364, 3900984714
    .word 0, 29, 1995641370, 2646393990, 1735340321, 433835080, 2255942418, 563985604
    .word 3063206011, 1, 34, 4077284223, 1057464824, 3666395257, 1232475700, 2785168732
    .word 4063458990, 2720566508, 0, 39, 657787784, 1934669953, 889948178, 1354268967
    .word 193466995, 3925944117, 2713439716, 1, 44, 897675595, 2942577188, 1129846548
    .word 1257652898, 607486321, 64250922, 3019922398, 0, 49, 2864747821, 2238967070
    .word 4008488094, 3940838808, 3282691802, 2029759203, 3729156988, 1, 55, 3419760950
    .word 353788340, 1912831070, 3632555083, 1079025487, 2003999691, 2541581864, 0, 60
    .word 1186615866, 3542248047, 2212128151, 760165212, 191564341, 1525726937, 3806409599, 1
    .word 66, 525379539, 2907009366, 165206145, 2261642914, 3036229625, 2329448470, 3118502917
    .word 0, 72, 188585453, 2961588457, 1200572181, 3367976828, 52865868, 3877291976
    .word 2784489209, 1, 78, 118960372, 2360987325, 1766715120, 1820739866, 3664024156
    .word 2035550284, 2700050661, 0, 84, 1723496209, 4102187264, 3344464251, 216016238
    .word 2542827019, 3658997145, 2834038344, 1, 90, 604616504, 311104632, 1000453615
    .word 1824441071, 617175733, 894892823, 3210226243, 0, 96, 3992714666, 3899484629
    .word 1170271096, 70348235, 2003887729, 1047297294, 3913331570, 1, 103, 3049733762
    .word 3177228244, 390797513, 1159214561, 4174134095, 2305238627, 2560234758
    .balign 4

__lasm_real_two_over_pi:
    .word 2734261102, 1313084713, 4230436817, 4113882560, 3680671129, 1011060801, 4266746795, 3736847713
    .word 3072618042, 1112396512, 105459434, 164729372, 4263373596, 2972297022, 3900847605, 784024708
    .word 3919343654, 3026157121, 965858873, 2203269620, 2625920907, 3187222587, 536385535, 3724908559
    .word 4012839307, 1510632735, 1832287951, 667617719, 1330003814, 2657085997, 1965537991, 3957715323
    .word 1023883767, 2320667370, 1811636145, 529358088, 1443049542, 4235946923, 4040145952, 2599695901
    .word 2850263393, 1592138504, 1704559967, 346056768, 2382354560, 1299392305, 101061974, 3396577481
    .word 1625455552, 2355840964, 432236493, 3706194218, 2203698294, 2341870758, 3719251153, 1461257534
    .word 2784954117, 1065235432, 851631695, 2553445819, 3275564783, 1797152504, 2671386421, 3404889885
    .word 2280726928, 2088510570, 4201567607, 758137659, 365302965, 2635711426, 3299688781, 744292364
    .word 1182631469, 1910741702, 2600493619, 2094183575, 2813646165, 938884823, 403743740, 1984768669
    .word 1688983408, 4168901463, 2960844565, 391530944, 3654695736, 2225589027, 611814102, 592730809
    .word 520100618, 4057976345, 4281442154, 510026071, 2571631532, 3632234167, 1696762344, 845201382
    .word 3452235529, 913101887, 1574428182, 3728431250, 2615027746, 3538454056, 1297670706, 3401979619
    .word 147553760, 1354766247, 502488032, 406065966, 1645380353, 1216568206, 4118786221, 4075363907
    .word 1246286695, 282647978, 1113566926, 1634378792, 179608019, 4070966911, 2002551746, 2743614561
    .word 2020837978, 2360327639, 1868801581, 3418354927, 2173528001, 642107989, 920242898, 2821229921
    .word 3262630162, 338035867, 1175635033, 3292841416, 2444381683, 385920323, 3571796265, 282459644
    .word 3187723412, 518966896, 4114486144, 4058825703, 3005806791, 2483393342, 1908519689, 787694859
    .word 2618460283, 548118453, 784503367, 791837549, 1426886823, 1914693483, 2529898826, 377086585
    .word 1099554804, 2543118468, 3873609521, 2573987208, 912219918, 4256937114, 1215079527, 1114796338
    .word 1569568789, 2668225980, 624004409, 1962351621, 805374989, 1745374040, 3995898026, 1191372660
    .word 618053030, 2113368648, 1861162655, 2794753782, 2444513619, 3522300623, 865607806, 1274374243
    .word 2992586461, 56443007, 2307205458, 1438671927, 282619186, 1211266380, 1540649294, 1851016641
    .word 151742965, 718628372, 2634491728, 73259835, 3032839914, 402229117, 1799993895, 489253270
    .word 2899101268, 346909410, 2424953224, 1349659838, 2751763463, 2003841267, 670826664, 1911179714
    .word 1715331172, 2212337559, 1067711892, 1133282829, 3728814493, 965905520, 3722950423, 1004472363
    .word 924164224, 1553170522, 2450591960, 3893342080, 1816920027, 261109878, 408491429, 1656474465
    .word 3112814525, 1074791666, 3525801289, 4139183035, 584821268, 170862217, 1988322355, 990452372
    .word 246037073, 3265469870, 3987673638, 1548599917, 2625252759, 1455457087, 66514953, 2353015705
    .word 829228980, 957685772, 1539561668, 2465549229, 3332753998, 3442976566, 2850460818, 2875736797
    .word 3731036655, 2356564619, 1748491260, 2879499825, 366977454, 14351116, 1716348087, 99430501
    .word 700405335, 989808569, 4184535998, 1977586472, 813738998, 2355500491, 67511034, 501537188
    .word 3007155995, 1460260150, 3913436836, 3188962595, 857385712, 2825211813, 3251769151, 198015067
    .word 1996038916, 2340123159, 2303960774, 3798888192, 3958331466, 2612517572, 3127290575, 3480624386
    .word 3509449137, 3248065655, 2915293768, 2258656759, 4102080047, 4037843692, 3720109119, 1843318815
    .word 3348149979, 708453795, 2595160211, 1403847767, 3065261353, 2122337191, 131731114, 1990285691
    .word 705828397, 3084713445, 4211006345, 4257122668, 1994718377, 108036158, 359564799, 2281506622
    .word 674457441, 2249730794, 3175985127, 3010358671, 963089755, 3207678167, 2216091440, 1127073589
    .word 1629867632, 3384331056, 4251762594, 10806380, 94428506, 1198465490, 308446300, 3108594032
    .word 3763759873, 1385772885, 1354224926, 3304141663, 1846797360, 1571368581, 3283230006, 849454263
    .word 148156906, 569841380, 1771010047, 662700812, 759205280, 3444545957, 550740659, 173879106
    .word 4189375450, 298892925, 3252394941, 397115810, 3395054088, 391458389, 2617364, 2139490273
    .word 1678447757, 1100406462, 2267741658, 3055905588, 2306604787, 94289849, 1332373672, 709515972
    .word 1337784365, 2556090261, 3354692941, 228997664, 1599579313, 1058313528, 2147557580, 2262659510
    .word 3737777504, 3205588301, 1795621292, 2962018496, 2991084881, 251338435, 1922382598, 2738176192
    .word 2078017228, 1172372009, 1321781974, 1106503902, 1685903460, 2603728601, 3281495252, 1484244451
    .word 1762908912, 1010481734, 407265141, 1442168274, 3331485277, 783084868, 239222300, 2277794281
    .word 4247385046, 3888806946, 898723781, 3758656983, 4293028462, 3338514625, 143881309, 2092084587
    .word 2641284475, 1916693009, 3333017591, 3748866490, 3384103168, 3071128290, 616199264, 2112195288
    .word 1949046029, 202932628, 1719539241, 24541855, 3204316655, 1163277950, 3641956844, 3116010492
    .word 2546214824, 834891505, 918918230, 2832774568, 3020868815, 763957812, 1466927446, 753127065
    .word 3105937066, 1584110634, 1053581073, 1242299899, 4108414267, 2385282786, 2228545961, 3036467694
    .word 4022940974, 1631137604, 557369561, 453704833, 1783299032, 472876212, 1401723214, 3424802012
    .word 1428870854, 3231062283, 3094354532, 2506711130, 653152831, 252804881, 3052729803, 4230855732
    .word 4005311692, 1575510110, 3717959271, 4013134520, 399088472, 1639733217, 3330494736, 1054361713
    .word 3722255405, 2702749510, 740415475, 1503165145, 3226771194, 2253388806, 1454275045, 908232994
    .word 2906184851, 1739253845, 942047899, 3888817165, 1370567577, 249014600, 90828978, 1705478271
    .word 2538375222, 3522802578, 558531195, 567253212, 2671793479, 3694818529, 1122723807, 2650693588
    .word 1587832699, 2058140322, 4132774792, 727038529, 141449606, 706839367, 971432841, 3567183168
    .word 4215925078, 4291432220, 2321138987, 4204053953, 3553608975, 2925190022, 3309789763, 2235270689
    .word 2490969223, 1628470092, 706358400, 314524560, 646482236, 2028258472, 2078008770, 985983732
    .word 646604791, 3214019883, 2741350803, 1024163005, 3696338019, 3710377441, 1763284122, 2502535208
    .word 3462968557, 153132868, 3398979171, 2188387196, 2117253391, 2398463975, 1444153585, 556441013
    .word 1300131665, 430287865, 3050758018, 1641911810, 907452218, 3298927235, 1844277882, 2369366456
    .word 2187080299, 1529300717, 872445696, 3528848636, 1297678720, 1910563135, 2310182387, 1688793518
    .word 2806724860, 1290449595, 1193741227, 3282515130, 1616043316, 4166400747, 2122985915, 911775159
    .balign 4

__muldc3:
    fmul d16, d1, d3
    fmul d17, d0, d2
    fmul d7, d0, d3
    fmul d6, d1, d2
    fsub d4, d17, d16
    fadd d5, d6, d7
    fcmp d4, d4
    fccmp d5, d5, #0, vs
    b.vc .l784_0
    fsub d18, d0, d0
    fcmp d0, d0
    cset w8, vc
    fcmp d18, d18
    csel w9, wzr, w8, vc
    cmp w9, #1
    b.ne .l784_1
    fsub d18, d1, d1
    b .l784_2
.l784_1:
    fcmp d1, d1
    mov w8, #1
    b.vs .l784_3
    fsub d18, d1, d1
    fcmp d18, d18
    b.vc .l784_3
.l784_2:
    movi v19.2d, #0xffffffffffffffff
    fcmp d1, d1
    movi d20, #0000000000000000
    ucvtf d21, w9
    cset w8, vc
    fcmp d18, d18
    fneg v19.2d, v19.2d
    csel w8, wzr, w8, vc
    fcmp d2, d2
    ucvtf d22, w8
    mov w8, wzr
    mov v18.16b, v19.16b
    bit v0.16b, v21.16b, v19.16b
    bsl v18.16b, v20.16b, v2.16b
    bif v20.16b, v3.16b, v19.16b
    bit v1.16b, v22.16b, v19.16b
    fcsel d2, d18, d2, vs
    fcmp d3, d3
    fcsel d3, d20, d3, vs
.l784_3:
    fsub d18, d2, d2
    fcmp d2, d2
    b.vs .l784_4
    fcmp d18, d18
    b.vc .l784_4
    fsub d19, d3, d3
    b .l784_5
.l784_4:
    fcmp d3, d3
    b.vs .l784_6
    fsub d19, d3, d3
    fcmp d19, d19
    b.vc .l784_6
.l784_5:
    movi d4, #0000000000000000
    fcmp d18, d18
    fmov d5, #1.00000000
    movi v7.2d, #0xffffffffffffffff
    fcsel d6, d5, d4, vs
    fcmp d2, d2
    fneg v7.2d, v7.2d
    fcsel d6, d6, d4, vc
    fcmp d19, d19
    mov v16.16b, v7.16b
    fcsel d5, d5, d4, vs
    fcmp d3, d3
    bsl v16.16b, v4.16b, v0.16b
    bit v2.16b, v6.16b, v7.16b
    fcsel d5, d4, d5, vs
    fcmp d0, d0
    bif v4.16b, v1.16b, v7.16b
    fcsel d0, d16, d0, vs
    fcmp d1, d1
    bit v3.16b, v5.16b, v7.16b
    fcsel d1, d4, d1, vs
.l784_7:
    fmul d4, d2, d0
    fmul d5, d3, d1
    mov x8, #9218868437227405312
    fmul d0, d3, d0
    fmul d1, d2, d1
    fsub d2, d4, d5
    fadd d0, d1, d0
    fmov d1, x8
    fmul d4, d2, d1
    fmul d5, d0, d1
.l784_0:
    fmov d0, d4
    fmov d1, d5
    ret
.l784_6:
    cbz w8, .l784_7
    fcmp d17, d17
    b.vs .l784_8
    fsub d17, d17, d17
    fcmp d17, d17
    b.vs .l784_9
.l784_8:
    fcmp d16, d16
    b.vs .l784_10
    fsub d16, d16, d16
    fcmp d16, d16
    b.vs .l784_9
.l784_10:
    fcmp d7, d7
    b.vs .l784_11
    fsub d7, d7, d7
    fcmp d7, d7
    b.vs .l784_9
.l784_11:
    fcmp d6, d6
    b.vs .l784_0
    fsub d6, d6, d6
    fcmp d6, d6
    b.vc .l784_0
.l784_9:
    movi v4.2d, #0xffffffffffffffff
    movi d5, #0000000000000000
    fcmp d0, d0
    fneg v4.2d, v4.2d
    mov v6.16b, v4.16b
    mov v7.16b, v4.16b
    bsl v6.16b, v5.16b, v0.16b
    bsl v7.16b, v5.16b, v1.16b
    fcsel d0, d6, d0, vs
    mov v6.16b, v4.16b
    fcmp d1, d1
    bsl v4.16b, v5.16b, v3.16b
    bsl v6.16b, v5.16b, v2.16b
    fcsel d1, d7, d1, vs
    fcmp d2, d2
    fcsel d2, d6, d2, vs
    fcmp d3, d3
    fcsel d3, d4, d3, vs
    b .l784_7

__divdc3:
    sub sp, sp, #112
    stp d9, d8, [sp, #80]
    fmov d9, d2
    fmov d8, d3
    fneg d2, d2
    fneg d3, d3
    stp d11, d10, [sp, #64]
    stp q1, q0, [sp, #32]
    stp x30, xzr, [sp, #96]
    fcmp d9, #0.0
    fcsel d5, d2, d9, mi
    fcmp d8, #0.0
    fneg d2, d0
    fcsel d4, d3, d8, mi
    fcmp d0, #0.0
    fneg d3, d1
    fcsel d10, d2, d0, mi
    fcmp d1, #0.0
    fcsel d11, d3, d1, mi
    fcmp d5, d4
    fmov d3, d9
    fcsel d0, d5, d4, gt
    fmov d4, d8
    fcmp d0, #0.0
    b.eq .l785_0
    b.vs .l785_0
    fsub d2, d0, d0
    fmov d4, d8
    fmov d3, d9
    fcmp d2, d2
    b.vs .l785_0
    add x0, sp, #108
    bl frexp
    fmov d0, d9
    ldr w8, [sp, #108]
    neg w0, w8
    bl scalbn
    str q0, [sp, #16]
    ldr w8, [sp, #108]
    fmov d0, d8
    neg w0, w8
    bl scalbn
    fmov d4, d0
    ldp q3, q1, [sp, #16]
.l785_0:
    fcmp d10, d11
    fcsel d0, d10, d11, gt
    fcmp d0, #0.0
    b.eq .l785_1
    b.vs .l785_1
    fsub d2, d0, d0
    fcmp d2, d2
    b.vs .l785_1
    add x0, sp, #104
    stp q4, q3, [sp]
    bl frexp
    ldr w8, [sp, #104]
    ldr q0, [sp, #48]
    neg w0, w8
    bl scalbn
    ldr w8, [sp, #104]
    str q0, [sp, #48]
    ldr q0, [sp, #32]
    neg w0, w8
    bl scalbn
    fmov d1, d0
    ldp q4, q3, [sp]
.l785_1:
    fmul d0, d3, d3
    fmul d2, d4, d4
    fadd d11, d2, d0
    fcmp d11, #0.0
    b.eq .l785_2
    ldr q0, [sp, #48]
    fsub d5, d0, d0
    fsub d0, d1, d1
    fcmp d5, d5
    b.vs .l785_3
    fcmp d0, d0
    b.vc .l785_2
.l785_3:
    movi v3.2d, #0xffffffffffffffff
    movi d2, #0000000000000000
    ldr q6, [sp, #48]
    fcmp d5, d5
    fneg v3.2d, v3.2d
    mov v4.16b, v3.16b
    bsl v4.16b, v2.16b, v6.16b
    fcsel d6, d6, d4, vs
    fcmp d0, d0
    str q6, [sp, #48]
    b.vs .l785_4
    bit v1.16b, v2.16b, v3.16b
.l785_4:
    fmov d4, d8
    fmov d3, d9
.l785_2:
    ldr q0, [sp, #48]
    fmul d2, d4, d1
    stp q3, q1, [sp, #16]
    ldp w8, w9, [sp, #104]
    fmul d0, d3, d0
    str q4, [sp]
    sub w0, w8, w9
    fadd d0, d2, d0
    fdiv d0, d0, d11
    bl scalbn
    fmov d10, d0
    ldp q1, q0, [sp, #16]
    ldr q2, [sp]
    ldp w8, w9, [sp, #104]
    fmul d0, d1, d0
    ldr q1, [sp, #48]
    fmul d1, d2, d1
    sub w0, w8, w9
    fsub d0, d0, d1
    fdiv d0, d0, d11
    bl scalbn
    fmov d1, d0
    fcmp d10, d10
    b.vc .l785_5
    fcmp d1, d1
    b.vc .l785_5
    fcmp d11, #0.0
    ldr q5, [sp, #32]
    b.ne .l785_6
    fcmp d5, d5
    b.vc .l785_7
    ldr q0, [sp, #48]
    fcmp d0, d0
    b.vc .l785_7
.l785_6:
    ldr q2, [sp, #48]
    ldr q4, [sp, #16]
    fsub d0, d2, d2
    fcmp d2, d2
    b.vs .l785_8
    fcmp d0, d0
    b.vc .l785_8
    fsub d2, d4, d4
    ldr q6, [sp]
    fcmp d2, d2
    b.vc .l785_9
    b .l785_10
.l785_8:
    fsub d2, d4, d4
    ldr q6, [sp]
    fcmp d2, d5
    b.vs .l785_10
    fsub d3, d5, d5
    fcmp d3, d3
    b.vc .l785_10
.l785_9:
    fsub d2, d6, d6
    fcmp d2, d2
    b.vs .l785_11
    movi d1, #0000000000000000
    fcmp d0, d0
    ldr q4, [sp, #48]
    fmov d0, #1.00000000
    fsub d2, d5, d5
    mov x8, #9218868437227405312
    fcsel d3, d0, d1, vs
    fcmp d4, d4
    fcsel d3, d3, d1, vc
    fcmp d2, d2
    movi v2.2d, #0xffffffffffffffff
    fcsel d0, d0, d1, vs
    fcmp d5, d5
    fneg v2.2d, v2.2d
    fcsel d0, d1, d0, vs
    mov v1.16b, v2.16b
    bsl v1.16b, v3.16b, v4.16b
    bif v0.16b, v5.16b, v2.16b
    fmul d2, d1, d9
    fmul d3, d0, d8
    fmul d0, d0, d9
    fmul d1, d1, d8
    fadd d2, d3, d2
    fsub d0, d0, d1
    fmov d1, x8
    fmul d10, d2, d1
    fmul d1, d0, d1
    b .l785_5
.l785_7:
    movi v0.2d, #0xffffffffffffffff
    mov x8, #9218868437227405312
    ldr q2, [sp, #16]
    fmov d1, x8
    fneg v0.2d, v0.2d
    bsl v0.16b, v1.16b, v2.16b
    ldr q1, [sp, #48]
    fmul d10, d0, d1
    fmul d1, d0, d5
    b .l785_5
.l785_11:
    fsub d2, d4, d4
.l785_10:
    fcmp d4, d4
    b.vs .l785_12
    fcmp d2, d2
    b.vc .l785_12
    fcmp d0, d0
    b.vc .l785_13
    b .l785_5
.l785_12:
    fsub d3, d6, d6
    fcmp d3, d3
    b.vc .l785_5
    fcmp d0, d6
    b.vs .l785_5
.l785_13:
    fsub d0, d5, d5
    fcmp d0, d0
    b.vs .l785_5
    movi d0, #0000000000000000
    fcmp d2, d2
    fmov d1, #1.00000000
    fsub d2, d6, d6
    fcsel d3, d1, d0, vs
    fcmp d4, d4
    fcsel d3, d3, d0, vc
    fcmp d2, d2
    movi v2.2d, #0xffffffffffffffff
    fcsel d1, d1, d0, vs
    fcmp d6, d6
    fneg v2.2d, v2.2d
    fcsel d1, d0, d1, vs
    bif v3.16b, v4.16b, v2.16b
    bif v1.16b, v6.16b, v2.16b
    ldr q6, [sp, #48]
    fmul d2, d6, d3
    fmul d3, d5, d3
    fmul d4, d5, d1
    fmul d1, d6, d1
    fadd d2, d4, d2
    fsub d1, d3, d1
    fmul d10, d2, d0
    fmul d1, d1, d0
.l785_5:
    fmov d0, d10
    ldp d9, d8, [sp, #80]
    ldp d11, d10, [sp, #64]
    ldr x30, [sp, #96]
    add sp, sp, #112
    ret

__mulsc3:
    fmul s16, s1, s3
    fmul s17, s0, s2
    fmul s7, s0, s3
    fmul s6, s1, s2
    fsub s4, s17, s16
    fadd s5, s6, s7
    fcmp s4, s4
    fccmp s5, s5, #0, vs
    b.vc .l786_0
    fsub s18, s0, s0
    fcmp s0, s0
    cset w8, vc
    fcmp s18, s18
    csel w9, wzr, w8, vc
    cmp w9, #1
    b.ne .l786_1
    fsub s18, s1, s1
    b .l786_2
.l786_1:
    fcmp s1, s1
    mov w8, #1
    b.vs .l786_3
    fsub s18, s1, s1
    fcmp s18, s18
    b.vc .l786_3
.l786_2:
    mvni v19.4s, #128, lsl #24
    fcmp s18, s18
    movi d18, #0000000000000000
    ucvtf s21, w9
    mov v20.16b, v19.16b
    fccmp s1, s1, #1, vs
    bit v0.16b, v21.16b, v19.16b
    bsl v20.16b, v18.16b, v2.16b
    cset w8, vc
    fcmp s2, s2
    ucvtf s22, w8
    bif v18.16b, v3.16b, v19.16b
    mov w8, wzr
    fcsel s2, s20, s2, vs
    fcmp s3, s3
    bit v1.16b, v22.16b, v19.16b
    fcsel s3, s18, s3, vs
.l786_3:
    fsub s18, s2, s2
    fcmp s2, s2
    b.vs .l786_4
    fcmp s18, s18
    b.vc .l786_4
    fsub s19, s3, s3
    b .l786_5
.l786_4:
    fcmp s3, s3
    b.vs .l786_6
    fsub s19, s3, s3
    fcmp s19, s19
    b.vc .l786_6
.l786_5:
    movi d4, #0000000000000000
    fcmp s18, s18
    fmov s5, #1.00000000
    mvni v7.4s, #128, lsl #24
    fcsel s6, s5, s4, vs
    fcmp s2, s2
    mov v16.16b, v7.16b
    bsl v16.16b, v4.16b, v0.16b
    fcsel s6, s6, s4, vc
    fcmp s19, s19
    fcsel s5, s5, s4, vs
    fcmp s3, s3
    bit v2.16b, v6.16b, v7.16b
    fcsel s5, s4, s5, vs
    fcmp s0, s0
    bif v4.16b, v1.16b, v7.16b
    fcsel s0, s16, s0, vs
    fcmp s1, s1
    bit v3.16b, v5.16b, v7.16b
    fcsel s1, s4, s1, vs
.l786_7:
    fmul s4, s2, s0
    fmul s5, s3, s1
    mov w8, #2139095040
    fmul s0, s3, s0
    fmul s1, s2, s1
    fsub s2, s4, s5
    fadd s0, s1, s0
    fmov s1, w8
    fmul s4, s2, s1
    fmul s5, s0, s1
.l786_0:
    fmov s0, s4
    fmov s1, s5
    ret
.l786_6:
    cbz w8, .l786_7
    fcmp s17, s17
    b.vs .l786_8
    fsub s17, s17, s17
    fcmp s17, s17
    b.vs .l786_9
.l786_8:
    fcmp s16, s16
    b.vs .l786_10
    fsub s16, s16, s16
    fcmp s16, s16
    b.vs .l786_9
.l786_10:
    fcmp s7, s7
    b.vs .l786_11
    fsub s7, s7, s7
    fcmp s7, s7
    b.vs .l786_9
.l786_11:
    fcmp s6, s6
    b.vs .l786_0
    fsub s6, s6, s6
    fcmp s6, s6
    b.vc .l786_0
.l786_9:
    mvni v5.4s, #128, lsl #24
    movi d4, #0000000000000000
    fcmp s0, s0
    mov v6.16b, v5.16b
    mov v7.16b, v5.16b
    bsl v6.16b, v4.16b, v0.16b
    bsl v7.16b, v4.16b, v1.16b
    fcsel s0, s6, s0, vs
    mov v6.16b, v5.16b
    fcmp s1, s1
    bsl v6.16b, v4.16b, v2.16b
    fcsel s1, s7, s1, vs
    fcmp s2, s2
    bif v4.16b, v3.16b, v5.16b
    fcsel s2, s6, s2, vs
    fcmp s3, s3
    fcsel s3, s4, s3, vs
    b .l786_7

__lasm_divsc3:
    fmul s4, s2, s2
    fmul s5, s3, s3
    fadd s6, s4, s5
    fsub s5, s0, s0
    fsub s4, s1, s1
    fcmp s6, #0.0
    fccmp s5, s4, #0, ne
    b.vs .l787_0
.l787_1:
    fmul s4, s0, s2
    fmul s5, s1, s3
    fmul s7, s0, s3
    fadd s4, s5, s4
    fmul s5, s1, s2
    fsub s5, s5, s7
    fdiv s4, s4, s6
    fdiv s5, s5, s6
    fcmp s4, s4
    fccmp s5, s5, #0, vs
    b.vc .l787_2
    fcmp s6, #0.0
    b.ne .l787_3
    fcmp s1, s1
    b.vc .l787_4
    fcmp s0, s0
    b.vc .l787_4
.l787_3:
    fsub s6, s0, s0
    fcmp s0, s0
    b.vs .l787_5
    fcmp s6, s6
    b.vc .l787_5
    fsub s7, s2, s2
    fcmp s7, s7
    b.vc .l787_6
    b .l787_7
.l787_5:
    fsub s7, s2, s2
    fcmp s7, s1
    b.vs .l787_7
    fsub s16, s1, s1
    fcmp s16, s16
    b.vc .l787_7
.l787_6:
    fsub s7, s3, s3
    fcmp s7, s7
    b.vs .l787_8
    movi d4, #0000000000000000
    fcmp s6, s6
    mov w8, #2139095040
    fmov s5, #1.00000000
    fsub s6, s1, s1
    fcsel s7, s5, s4, vs
    fcmp s0, s0
    fcsel s7, s7, s4, vc
    fcmp s6, s6
    fcsel s5, s5, s4, vs
    fcmp s1, s1
    fcsel s4, s4, s5, vs
    mvni v5.4s, #128, lsl #24
    bit v0.16b, v7.16b, v5.16b
    bit v1.16b, v4.16b, v5.16b
    fmul s4, s0, s2
    fmul s0, s0, s3
    fmul s5, s1, s3
    fmul s1, s1, s2
    fadd s2, s5, s4
    fsub s0, s1, s0
    fmov s1, w8
    fmul s4, s2, s1
    fmul s5, s0, s1
    b .l787_2
.l787_4:
    mov w8, #2139095040
    mvni v3.4s, #128, lsl #24
    fmov s4, w8
    bit v2.16b, v4.16b, v3.16b
    fmul s4, s2, s0
    fmul s5, s2, s1
    b .l787_2
.l787_0:
    mvni v16.4s, #128, lsl #24
    movi d7, #0000000000000000
    fcmp s5, s5
    mov v17.16b, v16.16b
    bsl v17.16b, v7.16b, v0.16b
    fcsel s0, s0, s17, vs
    fcmp s4, s4
    b.vs .l787_1
    bit v1.16b, v7.16b, v16.16b
    b .l787_1
.l787_8:
    fsub s7, s2, s2
.l787_7:
    fcmp s2, s2
    b.vs .l787_9
    fcmp s7, s7
    b.vc .l787_9
    fcmp s6, s6
    b.vc .l787_10
    b .l787_2
.l787_9:
    fsub s16, s3, s3
    fcmp s16, s16
    b.vc .l787_2
    fcmp s6, s3
    b.vs .l787_2
.l787_10:
    fsub s6, s1, s1
    fcmp s6, s6
    b.vs .l787_2
    movi d5, #0000000000000000
    fcmp s7, s7
    fmov s4, #1.00000000
    fsub s6, s3, s3
    fcsel s7, s4, s5, vs
    fcmp s2, s2
    fcsel s7, s7, s5, vc
    fcmp s6, s6
    mvni v6.4s, #128, lsl #24
    fcsel s4, s4, s5, vs
    fcmp s3, s3
    bit v2.16b, v7.16b, v6.16b
    fcsel s4, s5, s4, vs
    bit v3.16b, v4.16b, v6.16b
    fmul s4, s2, s0
    fmul s6, s3, s1
    fmul s1, s2, s1
    fmul s0, s3, s0
    fadd s2, s6, s4
    fsub s0, s1, s0
    fmul s4, s2, s5
    fmul s5, s0, s5
.l787_2:
    fmov s0, s4
    fmov s1, s5
    ret

__divsc3:
    str x30, [sp, #-16]!
    fcvt d1, s1
    fcvt d0, s0
    fcvt d2, s2
    fcvt d3, s3
    bl __divdc3
    fcvt s0, d0
    fcvt s1, d1
    ldr x30, [sp], #16
    ret

cabs:
    b hypot

carg:
    fmov d2, d0
    fmov d0, d1
    fmov d1, d2
    b atan2

creal:
    ret

cimag:
    fmov d0, d1
    ret

conj:
    fneg d1, d1
    ret

__udivmodti4:
    cmp x0, x2
    mov x9, x1
    mov x8, x0
    sbcs xzr, x1, x3
    b.hs .l794_0
    mov x0, xzr
    cbz x4, .l794_1
    mov x1, xzr
    stp x8, x9, [x4]
    ret
.l794_0:
    cbz x3, .l794_2
    clz x10, x3
    cbz x10, .l794_3
    lsr x11, x2, #1
    mvn w12, w10
    lsl x13, x3, x10
    lsr x14, x8, #1
    lsl x15, x2, x10
    tst x10, #0x40
    lsr x11, x11, x12
    lsl x16, x9, x10
    mov w1, #1
    lsr x12, x14, x12
    neg x14, x10
    orr x11, x13, x11
    lsl x13, x8, x10
    lsr x9, x9, x14
    csel x8, x15, x11, ne
    orr x12, x16, x12
    csel x11, xzr, x15, ne
    lsr x14, x8, #32
    csel x12, x13, x12, ne
    csel x13, xzr, x13, ne
    and x15, x8, #0xffffffff
.l794_4:
    udiv x17, x9, x14
    lsr x18, x12, #32
    mov w16, w1
    msub x0, x17, x14, x9
.l794_5:
    lsr x1, x17, #32
    cbnz x1, .l794_6
    mul x1, x17, x15
    orr x2, x18, x0, lsl #32
    cmp x1, x2
    b.ls .l794_7
.l794_6:
    add x0, x0, x14
    sub x17, x17, #1
    lsr x1, x0, #32
    cbz x1, .l794_5
.l794_7:
    orr x9, x18, x9, lsl #32
    orr x12, x17, x12, lsl #32
    mov w1, wzr
    msub x9, x17, x8, x9
    tbnz w16, #0, .l794_4
    and x14, x11, #0xfffffffffffffffe
    and x13, x13, #0xfffffffffffffffe
    mul x15, x14, x12
    umulh x14, x14, x12
    cmp x13, x15
    sbcs xzr, x9, x14
    cset w16, lo
    sub x0, x12, x16
    cbz x4, .l794_1
    subs x12, x13, x15
    sbc x13, x9, x14
    sbcs xzr, x9, x14
    csel x9, x11, xzr, lo
    csel x8, x8, xzr, lo
    adds x9, x12, x9
    mvn w12, w10
    adc x8, x13, x8
    lsr x9, x9, x10
    tst x10, #0x40
    lsl x11, x8, #1
    lsr x8, x8, x10
    lsl x11, x11, x12
    csel x10, xzr, x8, ne
    str x10, [x4, #8]
    orr x9, x11, x9
    csel x8, x8, x9, ne
    b .l794_8
.l794_2:
    cbz x2, .l794_9
    cbz x9, .l794_10
    clz x10, x2
    lsr x11, x8, #1
    mov w17, #1
    neg x12, x10
    mvn w13, w10
    lsl x14, x9, x10
    lsr x12, x9, x12
    lsr x11, x11, x13
    lsl x9, x2, x10
    cmp x10, #0
    lsl x13, x8, x10
    csel x8, xzr, x12, eq
    orr x12, x14, x11
    tst x10, #0x40
    lsr x11, x9, #32
    csel x1, x13, x12, ne
    csel x0, xzr, x13, ne
    and x12, x9, #0xffffffff
.l794_11:
    udiv x14, x8, x11
    lsr x15, x1, #32
    mov w13, w17
    msub x16, x14, x11, x8
.l794_12:
    lsr x17, x14, #32
    cbnz x17, .l794_13
    mul x17, x14, x12
    orr x18, x15, x16, lsl #32
    cmp x17, x18
    b.ls .l794_14
.l794_13:
    add x16, x16, x11
    sub x14, x14, #1
    lsr x17, x16, #32
    cbz x17, .l794_12
.l794_14:
    orr x8, x15, x8, lsl #32
    orr x1, x14, x1, lsl #32
    mov w17, wzr
    msub x8, x14, x9, x8
    tbnz w13, #0, .l794_11
    mov w17, #1
.l794_15:
    udiv x14, x8, x11
    lsr x15, x0, #32
    mov w13, w17
    msub x16, x14, x11, x8
.l794_16:
    lsr x17, x14, #32
    cbnz x17, .l794_17
    mul x17, x14, x12
    orr x18, x15, x16, lsl #32
    cmp x17, x18
    b.ls .l794_18
.l794_17:
    add x16, x16, x11
    sub x14, x14, #1
    lsr x17, x16, #32
    cbz x17, .l794_16
.l794_18:
    orr x8, x15, x8, lsl #32
    orr x0, x14, x0, lsl #32
    mov w17, wzr
    msub x8, x14, x9, x8
    tbnz w13, #0, .l794_15
    cbz x4, .l794_19
    lsr x8, x8, x10
    stp x8, xzr, [x4]
    ret
.l794_3:
    mov x1, xzr
    cbz x4, .l794_20
    subs x8, x8, x2
    sbc x9, x9, x3
    stp x8, x9, [x4]
.l794_20:
    mov w0, #1
    ret
.l794_10:
    udiv x0, x8, x2
    cbz x4, .l794_1
    msub x8, x0, x2, x8
    str xzr, [x4, #8]
.l794_8:
    str x8, [x4]
.l794_1:
    mov x1, xzr
.l794_19:
    ret
.l794_9:
    brk #0x1

__udivti3:
    mov x4, xzr
    b __udivmodti4

__umodti3:
    sub sp, sp, #32
    mov x4, sp
    str x30, [sp, #16]
    bl __udivmodti4
    ldp x0, x1, [sp]
    ldr x30, [sp, #16]
    add sp, sp, #32
    ret

__divti3:
    str x30, [sp, #-32]!
    eor x8, x0, x1, asr #63
    asr x9, x1, #63
    eor x10, x1, x1, asr #63
    eor x11, x2, x3, asr #63
    eor x12, x3, x3, asr #63
    stp x20, x19, [sp, #16]
    subs x0, x8, x1, asr #63
    asr x8, x3, #63
    mov x20, x1
    sbc x1, x10, x9
    subs x2, x11, x3, asr #63
    mov x19, x3
    sbc x3, x12, x8
    mov x4, xzr
    bl __udivmodti4
    lsr x8, x20, #63
    lsr x9, x19, #63
    negs x10, x0
    ldp x20, x19, [sp, #16]
    ngc x11, x1
    cmp w8, w9
    csel x0, x0, x10, eq
    csel x1, x1, x11, eq
    ldr x30, [sp], #32
    ret

__modti3:
    sub sp, sp, #32
    eor x8, x0, x1, asr #63
    asr x9, x1, #63
    eor x10, x1, x1, asr #63
    eor x11, x2, x3, asr #63
    eor x12, x3, x3, asr #63
    stp x30, x19, [sp, #16]
    subs x0, x8, x1, asr #63
    asr x8, x3, #63
    mov x19, x1
    sbc x1, x10, x9
    subs x2, x11, x3, asr #63
    mov x4, sp
    sbc x3, x12, x8
    bl __udivmodti4
    ldp x8, x9, [sp]
    negs x10, x8
    ngc x11, x9
    cmp x19, #0
    ldp x30, x19, [sp, #16]
    csel x0, x10, x8, lt
    csel x1, x11, x9, lt
    add sp, sp, #32
    ret

__divmodti4:
    stp x30, x23, [sp, #-48]!
    eor x9, x0, x1, asr #63
    eor x8, x2, x3, asr #63
    asr x10, x1, #63
    eor x11, x1, x1, asr #63
    mov x23, x0
    eor x12, x3, x3, asr #63
    subs x0, x9, x1, asr #63
    asr x9, x3, #63
    stp x22, x21, [sp, #16]
    mov x21, x2
    mov x22, x1
    sbc x1, x11, x10
    subs x2, x8, x3, asr #63
    stp x20, x19, [sp, #32]
    mov x19, x4
    mov x20, x3
    sbc x3, x12, x9
    mov x4, xzr
    bl __udivmodti4
    lsr x8, x22, #63
    lsr x9, x20, #63
    negs x10, x0
    ngc x11, x1
    cmp w8, w9
    csel x0, x0, x10, eq
    csel x1, x1, x11, eq
    umulh x8, x0, x21
    mul x9, x0, x21
    madd x8, x0, x20, x8
    madd x8, x1, x21, x8
    subs x9, x23, x9
    sbc x8, x22, x8
    ldp x22, x21, [sp, #16]
    stp x9, x8, [x19]
    ldp x20, x19, [sp, #32]
    ldp x30, x23, [sp], #48
    ret

__multi3:
    umulh x8, x2, x0
    madd x8, x2, x1, x8
    madd x1, x3, x0, x8
    mul x0, x2, x0
    ret

__floatuntidf:
    cbz x1, .l801_0
    clz x8, x1
    lsr x9, x0, #1
    mvn w10, w8
    lsl x11, x1, x8
    tst x8, #0x40
    lsr x9, x9, x10
    lsl x10, x0, x8
    orr x9, x11, x9
    csel x11, xzr, x10, ne
    csel x9, x10, x9, ne
    cmp x11, #0
    cset w10, ne
    orr x9, x10, x9
    ucvtf d0, x9
    mov w9, #64
    sub w0, w9, w8
    b scalbn
.l801_0:
    ucvtf d0, x0
    ret

__floattidf:
    tbnz x1, #63, .l802_0
    b __floatuntidf
.l802_0:
    str x30, [sp, #-16]!
    negs x0, x0
    ngc x1, x1
    bl __floatuntidf
    fneg d0, d0
    ldr x30, [sp], #16
    ret

__floatuntisf:
    cbz x1, .l803_0
    str d8, [sp, #-16]!
    clz x8, x1
    lsr x9, x0, #1
    fmov d0, #1.00000000
    mvn w10, w8
    lsl x11, x1, x8
    tst x8, #0x40
    lsr x9, x9, x10
    lsl x10, x0, x8
    str x30, [sp, #8]
    orr x9, x11, x9
    csel x11, xzr, x10, ne
    csel x9, x10, x9, ne
    cmp x11, #0
    cset w10, ne
    orr x9, x10, x9
    ucvtf s8, x9
    mov w9, #64
    sub w0, w9, w8
    bl scalbn
    fcvt s0, d0
    ldr x30, [sp, #8]
    fmul s0, s8, s0
    ldr d8, [sp], #16
    ret
.l803_0:
    ucvtf s0, x0
    ret

__floattisf:
    tbnz x1, #63, .l804_0
    b __floatuntisf
.l804_0:
    str x30, [sp, #-16]!
    negs x0, x0
    ngc x1, x1
    bl __floatuntisf
    fneg s0, s0
    ldr x30, [sp], #16
    ret

__fixunsdfti:
    fmov d1, #1.00000000
    fcmp d0, d1
    b.ge .l805_0
    mov x0, xzr
    mov x1, xzr
    ret
.l805_0:
    mov x8, #5183643171103440896
    fmov d1, x8
    fcmp d0, d1
    b.ge .l805_1
    mov x8, #4318952042648305664
    fmov d1, x8
    mov x8, #-4327959241903046656
    fmov d3, x8
    fmul d1, d0, d1
    fcvtzu d2, d1
    fcvtzu x1, d1
    ucvtf d2, d2
    fmul d2, d2, d3
    fadd d0, d0, d2
    fcvtzu x0, d0
    ret
.l805_1:
    mov x0, #-1
    mov x1, #-1
    ret

__fixdfti:
    fabs d1, d0
    mov x8, #5179139571476070400
    fmov d2, x8
    fcmp d1, d2
    b.ge .l806_0
    fmov d2, #1.00000000
    fcmp d1, d2
    b.ge .l806_1
    mov x8, xzr
    mov x9, xzr
    b .l806_2
.l806_0:
    fcmp d0, #0.0
    mov x8, #-9223372036854775808
    mov x9, #9223372036854775807
    csel x1, x9, x8, gt
    csetm x0, gt
    ret
.l806_1:
    mov x8, #5183643171103440896
    fmov d2, x8
    fcmp d1, d2
    b.ge .l806_3
    mov x8, #4318952042648305664
    fmov d2, x8
    mov x8, #-4327959241903046656
    fmov d4, x8
    fmul d2, d1, d2
    fcvtzu d3, d2
    fcvtzu x9, d2
    ucvtf d3, d3
    fmul d3, d3, d4
    fadd d1, d1, d3
    fcvtzu x8, d1
    b .l806_2
.l806_3:
    mov x8, #-1
    mov x9, #-1
.l806_2:
    negs x10, x8
    ngc x11, x9
    fcmp d0, #0.0
    csel x0, x10, x8, mi
    csel x1, x11, x9, mi
    ret

__fixunssfti:
    fmov s1, #1.00000000
    fcmp s0, s1
    b.ge .l807_0
    mov x0, xzr
    mov x1, xzr
    ret
.l807_0:
    fcvt d0, s0
    mov x8, #5183643171103440896
    fmov d1, x8
    fcmp d0, d1
    b.ge .l807_1
    mov x8, #4318952042648305664
    fmov d1, x8
    mov x8, #-4327959241903046656
    fmov d3, x8
    fmul d1, d0, d1
    fcvtzu d2, d1
    fcvtzu x1, d1
    ucvtf d2, d2
    fmul d2, d2, d3
    fadd d0, d0, d2
    fcvtzu x0, d0
    ret
.l807_1:
    mov x0, #-1
    mov x1, #-1
    ret

__fixsfti:
    fcvt d0, s0
    b __fixdfti

__clzsi2:
    mov w8, w0
    mov w0, wzr
    mov w9, #16
.l809_0:
    neg w10, w9
    lsr w11, w9, #1
    lsr w10, w8, w10
    cmp w10, #0
    csel w10, w9, wzr, eq
    cmp w9, #2
    mov w9, w11
    lsl w8, w8, w10
    add w0, w10, w0
    b.hs .l809_0
    ret

__clzdi2:
    lsr x8, x0, #32
    cbz w8, .l810_0
    mov w0, wzr
    mov w9, #16
.l810_1:
    neg w10, w9
    lsr w11, w9, #1
    lsr w10, w8, w10
    cmp w10, #0
    csel w10, w9, wzr, eq
    cmp w9, #2
    mov w9, w11
    lsl w8, w8, w10
    add w0, w10, w0
    b.hs .l810_1
    ret
.l810_0:
    mov w9, #16
.l810_2:
    neg w10, w9
    lsr w11, w9, #1
    lsr w10, w0, w10
    cmp w10, #0
    csel w10, w9, wzr, eq
    cmp w9, #1
    mov w9, w11
    lsl w0, w0, w10
    add w8, w10, w8
    b.hi .l810_2
    add w0, w8, #32
    ret

__ctzsi2:
    neg w10, w0
    mov w8, wzr
    mov w9, #16
    and w10, w10, w0
.l811_0:
    neg w11, w9
    lsr w12, w9, #1
    lsr w11, w10, w11
    cmp w11, #0
    csel w11, w9, wzr, eq
    cmp w9, #1
    mov w9, w12
    lsl w10, w10, w11
    add w8, w11, w8
    b.hi .l811_0
    mov w9, #31
    sub w0, w9, w8
    ret

__ctzdi2:
    mov w8, wzr
    cbz w0, .l812_0
    neg w9, w0
    mov w10, #16
    and w9, w9, w0
.l812_1:
    neg w11, w10
    lsr w12, w10, #1
    lsr w11, w9, w11
    cmp w11, #0
    csel w11, w10, wzr, eq
    cmp w10, #1
    mov w10, w12
    lsl w9, w9, w11
    add w8, w11, w8
    b.hi .l812_1
    mov w9, #31
    b .l812_2
.l812_0:
    lsr x9, x0, #32
    neg w10, w9
    and w9, w10, w9
    mov w10, #16
.l812_3:
    neg w11, w10
    lsr w12, w10, #1
    lsr w11, w9, w11
    cmp w11, #0
    csel w11, w10, wzr, eq
    cmp w10, #1
    mov w10, w12
    lsl w9, w9, w11
    add w8, w11, w8
    b.hi .l812_3
    mov w9, #63
.l812_2:
    sub w0, w9, w8
    ret

__ffsdi2:
    cbz x0, .l813_0
    str x30, [sp, #-16]!
    bl __ctzdi2
    add w0, w0, #1
    ldr x30, [sp], #16
.l813_0:
    ret

__ffssi2:
    cbz w0, .l814_0
    neg w9, w0
    mov w8, wzr
    mov w10, #16
    and w9, w9, w0
.l814_1:
    neg w11, w10
    lsr w12, w10, #1
    lsr w11, w9, w11
    cmp w11, #0
    csel w11, w10, wzr, eq
    cmp w10, #1
    mov w10, w12
    lsl w9, w9, w11
    add w8, w11, w8
    b.hi .l814_1
    mov w9, #32
    sub w0, w9, w8
.l814_0:
    ret

ffs:
    cbz w0, .l815_0
    neg w9, w0
    mov w8, wzr
    mov w10, #16
    and w9, w9, w0
.l815_1:
    neg w11, w10
    lsr w12, w10, #1
    lsr w11, w9, w11
    cmp w11, #0
    csel w11, w10, wzr, eq
    cmp w10, #1
    mov w10, w12
    lsl w9, w9, w11
    add w8, w11, w8
    b.hi .l815_1
    mov w9, #32
    sub w0, w9, w8
.l815_0:
    ret

ffsll:
    cbz x0, .l816_0
    str x30, [sp, #-16]!
    bl __ctzdi2
    add w0, w0, #1
    ldr x30, [sp], #16
.l816_0:
    ret

ffsl:
    cbz x0, .l817_0
    str x30, [sp, #-16]!
    bl __ctzdi2
    add w0, w0, #1
    ldr x30, [sp], #16
.l817_0:
    ret

__popcountsi2:
    lsr w8, w0, #1
    and w8, w8, #0x55555555
    sub w8, w0, w8
    lsr w9, w8, #2
    and w8, w8, #0x33333333
    and w9, w9, #0x33333333
    add w8, w9, w8
    add w8, w8, w8, lsr #4
    and w8, w8, #0xf0f0f0f
    add w8, w8, w8, lsr #8
    add w8, w8, w8, lsr #16
    and w0, w8, #0x3f
    ret

__popcountdi2:
    ubfx x8, x0, #1, #31
    lsr x9, x0, #33
    lsr x10, x0, #32
    and w8, w8, #0x55555555
    and w9, w9, #0x55555555
    sub w8, w0, w8
    sub w9, w10, w9
    lsr w10, w8, #2
    lsr w11, w9, #2
    and w8, w8, #0x33333333
    and w9, w9, #0x33333333
    and w10, w10, #0x33333333
    and w11, w11, #0x33333333
    add w8, w10, w8
    add w9, w11, w9
    add w8, w8, w8, lsr #4
    add w9, w9, w9, lsr #4
    and w8, w8, #0xf0f0f0f
    and w9, w9, #0xf0f0f0f
    add w8, w8, w8, lsr #8
    add w9, w9, w9, lsr #8
    add w8, w8, w8, lsr #16
    add w9, w9, w9, lsr #16
    and w8, w8, #0x3f
    and w9, w9, #0x3f
    add w0, w9, w8
    ret

__paritysi2:
    eor w9, w0, w0, lsr #16
    mov w8, #27030
    eor w9, w9, w9, lsr #8
    eor w9, w9, w9, lsr #4
    and w9, w9, #0xf
    lsr w8, w8, w9
    and w0, w8, #0x1
    ret

__paritydi2:
    lsr x9, x0, #32
    mov w8, #27030
    eor w9, w9, w0
    eor w9, w9, w9, lsr #16
    eor w9, w9, w9, lsr #8
    eor w9, w9, w9, lsr #4
    and w9, w9, #0xf
    lsr w8, w8, w9
    and w0, w8, #0x1
    ret

__bswapsi2:
    rev w0, w0
    ret

__bswapdi2:
    rev x0, x0
    ret

__lasm_from_half:
    and w9, w0, #0x3ff
    mov w8, #864026624
    mov w12, #939524096
    ucvtf s0, w9
    fmov s1, w8
    ucvtf s2, w9, #24
    lsl w8, w0, #16
    lsl w10, w9, #13
    ands w8, w8, #0x80000000
    fnmul s0, s0, s1
    add w12, w8, w12
    fcsel s0, s2, s0, eq
    cmp w9, #0
    ubfx w9, w0, #10, #5
    cset w11, ne
    orr w11, w10, w11, lsl #22
    orr w10, w10, w9, lsl #23
    cmp w9, #31
    orr w8, w11, w8
    add w10, w10, w12
    orr w8, w8, #0x7f800000
    fmov s1, w10
    fmov s2, w8
    fcsel s1, s1, s2, ne
    cmp w9, #0
    fcsel s0, s0, s1, eq
    ret

__lasm_narrow:
    ubfx x10, x0, #52, #11
    lsr x8, x0, #48
    and x9, x0, #0xfffffffffffff
    cmp w10, #2047
    and w8, w8, #0x8000
    b.ne .l825_0
    mov w10, #52
    sub w11, w1, #1
    mov w12, #1
    sub w10, w10, w1
    lsl w11, w12, w11
    lsl w12, w2, w1
    lsr x10, x9, x10
    cmp x9, #0
    orr w10, w11, w10
    csel w9, wzr, w10, eq
    orr w9, w12, w9
    b .l825_1
.l825_0:
    add w10, w10, w2, asr #1
    sub w10, w10, #1023
    cmp w10, w2
    b.ge .l825_2
    mov w11, #53
    mov w12, #52
    mov w13, #54
    sub w11, w11, w1
    sub w12, w12, w1
    mov w14, #1
    sub w11, w11, w10
    orr x9, x9, #0x10000000000000
    cmp w11, #54
    csel w11, w11, w13, lt
    subs w10, w10, #1
    csel w11, w11, w12, lt
    mov x12, #-1
    lsl w10, w10, w1
    lsl x12, x12, x11
    sub w13, w11, #1
    lsl x13, x14, x13
    csel w10, wzr, w10, lt
    bic x12, x9, x12
    lsr x9, x9, x11
    cmp x12, x13
    add w9, w10, w9
    cset w10, eq
    and w10, w10, w9
    csel w10, w14, w10, hi
    add w9, w10, w9
.l825_1:
    orr w0, w9, w8
    ret
.l825_2:
    lsl w9, w2, w1
    orr w0, w8, w9
    ret

__ctype_b_loc:
    adrp x0, __lasm_class_at
    add x0, x0, :lo12:__lasm_class_at
    adrp x8, __lasm_class+256
    add x8, x8, :lo12:__lasm_class+256
    str x8, [x0]
    ret

__ctype_tolower_loc:
    adrp x8, __lasm_alphabet
    ldr w8, [x8, :lo12:__lasm_alphabet]
    cmp w8, #1
    adrp x8, __lasm_lower
    add x8, x8, :lo12:__lasm_lower
    b.ne .l827_0
    mov x9, xzr
    adrp x10, __lasm_own_case
    add x10, x10, :lo12:__lasm_own_case
.l827_1:
    cmp x9, #804
    b.ne .l827_2
    mov w11, #73
    b .l827_3
.l827_2:
    ldr w11, [x8, x9]
.l827_3:
    str w11, [x10, x9]
    add x9, x9, #4
    cmp x9, #1536
    b.ne .l827_1
    mov x8, x10
.l827_0:
    add x8, x8, #512
    adrp x0, __lasm_lower_at
    add x0, x0, :lo12:__lasm_lower_at
    str x8, [x0]
    ret

__ctype_toupper_loc:
    adrp x8, __lasm_alphabet
    ldr w8, [x8, :lo12:__lasm_alphabet]
    cmp w8, #1
    adrp x8, __lasm_upper
    add x8, x8, :lo12:__lasm_upper
    b.ne .l828_0
    mov x9, xzr
    adrp x10, __lasm_own_case+1536
    add x10, x10, :lo12:__lasm_own_case+1536
.l828_1:
    cmp x9, #932
    b.ne .l828_2
    mov w11, #105
    b .l828_3
.l828_2:
    ldr w11, [x8, x9]
.l828_3:
    str w11, [x10, x9]
    add x9, x9, #4
    cmp x9, #1536
    b.ne .l828_1
    mov x8, x10
.l828_0:
    add x8, x8, #512
    adrp x0, __lasm_upper_at
    add x0, x0, :lo12:__lasm_upper_at
    str x8, [x0]
    ret

__lasm_class:
    .hword 0, 0, 0, 0, 0, 0, 0, 0
    .hword 0, 0, 0, 0, 0, 0, 0, 0
    .hword 0, 0, 0, 0, 0, 0, 0, 0
    .hword 0, 0, 0, 0, 0, 0, 0, 0
    .hword 0, 0, 0, 0, 0, 0, 0, 0
    .hword 0, 0, 0, 0, 0, 0, 0, 0
    .hword 0, 0, 0, 0, 0, 0, 0, 0
    .hword 0, 0, 0, 0, 0, 0, 0, 0
    .hword 0, 0, 0, 0, 0, 0, 0, 0
    .hword 0, 0, 0, 0, 0, 0, 0, 0
    .hword 0, 0, 0, 0, 0, 0, 0, 0
    .hword 0, 0, 0, 0, 0, 0, 0, 0
    .hword 0, 0, 0, 0, 0, 0, 0, 0
    .hword 0, 0, 0, 0, 0, 0, 0, 0
    .hword 0, 0, 0, 0, 0, 0, 0, 0
    .hword 0, 0, 0, 0, 0, 0, 0, 0
    .hword 2, 2, 2, 2, 2, 2, 2, 2
    .hword 2, 8195, 8194, 8194, 8194, 8194, 2, 2
    .hword 2, 2, 2, 2, 2, 2, 2, 2
    .hword 2, 2, 2, 2, 2, 2, 2, 2
    .hword 24577, 49156, 49156, 49156, 49156, 49156, 49156, 49156
    .hword 49156, 49156, 49156, 49156, 49156, 49156, 49156, 49156
    .hword 55304, 55304, 55304, 55304, 55304, 55304, 55304, 55304
    .hword 55304, 55304, 49156, 49156, 49156, 49156, 49156, 49156
    .hword 49156, 54536, 54536, 54536, 54536, 54536, 54536, 50440
    .hword 50440, 50440, 50440, 50440, 50440, 50440, 50440, 50440
    .hword 50440, 50440, 50440, 50440, 50440, 50440, 50440, 50440
    .hword 50440, 50440, 50440, 49156, 49156, 49156, 49156, 49156
    .hword 49156, 54792, 54792, 54792, 54792, 54792, 54792, 50696
    .hword 50696, 50696, 50696, 50696, 50696, 50696, 50696, 50696
    .hword 50696, 50696, 50696, 50696, 50696, 50696, 50696, 50696
    .hword 50696, 50696, 50696, 49156, 49156, 49156, 49156, 2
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
    .xword 0
    .balign 4

__lasm_lower_at:
    .xword 0
    .balign 4

__lasm_upper_at:
    .xword 0
    .balign 4

__lasm_own_case:
    .zero 3072
    .balign 4

__lasm_quad_pack:
    sub sp, sp, #80
    stp x20, x19, [sp, #64]
    orr x8, x2, x3
    mov x19, x0
    str x30, [sp, #16]
    stp x24, x23, [sp, #32]
    stp x22, x21, [sp, #48]
    cbz x8, .l836_0
    mov x22, x3
    mov x23, x2
    mov w20, w1
    bl __lasm_rounding
    mov w21, w0
    cbz w0, .l836_1
    cmp w21, #3
    b.ne .l836_2
    mov w21, #-1
    b .l836_1
.l836_0:
    mov x24, xzr
    b .l836_3
.l836_2:
    cmp x19, #0
    cset w8, ne
    cmp w21, #1
    cset w9, eq
    eor w8, w8, w9
    cmp w8, #0
    mov w8, #-1
    cneg w21, w8, eq
.l836_1:
    mov w8, #32767
    cmp w20, w8
    b.ge .l836_4
    cmp w20, #0
    b.le .l836_5
    mov w8, w20
    b .l836_6
.l836_5:
    mov w8, #1
    mov w9, #128
    sub w8, w8, w20
    cmp w8, #128
    csel w9, w8, w9, lt
    cmp w9, #127
    b.ls .l836_7
    mov w8, wzr
    mov x23, xzr
    mov w22, #1
    b .l836_6
.l836_7:
    cmn w20, #63
    b.gt .l836_8
    neg w10, w9
    cmn w20, #63
    lsr x9, x23, x9
    lsl x10, x23, x10
    mov w8, wzr
    mov x23, xzr
    csel x10, xzr, x10, eq
    orr x10, x10, x22
    cmp x10, #0
    b .l836_9
.l836_8:
    lsl x10, x23, #1
    neg w11, w9
    mvn w12, w9
    lsl x11, x22, x11
    lsr x13, x22, x9
    lsr x23, x23, x9
    lsl x10, x10, x12
    mov w8, wzr
    cmp x11, #0
    orr x9, x10, x13
.l836_9:
    cset w10, ne
    orr x22, x9, x10
.l836_6:
    mov x9, #-281474976710656
    cmp w8, #0
    extr x24, x23, x22, #15
    add x9, x9, x8, lsl #48
    csel x8, xzr, x9, eq
    add x23, x8, x23, lsr #15
    and x8, x22, #0x7fff
    cbz w21, .l836_10
    cmp w21, #1
    b.lt .l836_11
    cbnz x8, .l836_12
    b .l836_11
.l836_10:
    cmp x8, #4, lsl #12
    b.hi .l836_12
    b.ne .l836_11
    tbz w24, #0, .l836_11
.l836_12:
    adds x24, x24, #1
    mov x8, #9223090561878065152
    cinc x23, x23, hs
    cmp x23, x8
    b.ne .l836_13
.l836_4:
    mov w0, #20
    bl __lasm_flag
    tbnz w21, #31, .l836_14
    mov x24, xzr
    orr x19, x19, #0x7fff000000000000
    b .l836_3
.l836_14:
    mov x8, #9223090561878065151
    mov x24, #-1
    orr x19, x19, x8
    b .l836_3
.l836_11:
    cbz x8, .l836_15
.l836_13:
    cmp w20, #0
    mov w8, #24
    mov w9, #16
    csel w0, w9, w8, gt
    bl __lasm_flag
.l836_15:
    orr x19, x23, x19
.l836_3:
    stp x24, x19, [sp]
    ldp x20, x19, [sp, #64]
    ldp x22, x21, [sp, #48]
    ldr q0, [sp]
    ldr x30, [sp, #16]
    ldp x24, x23, [sp, #32]
    add sp, sp, #80
    ret

__lasm_quad_sum:
    sub sp, sp, #208
    mov x10, #9223090561878065152
    and x9, x0, #0x7fff000000000000
    stp x22, x21, [sp, #176]
    stp x20, x19, [sp, #192]
    mov x22, x3
    mov x21, x2
    mov x20, x1
    mov x19, x0
    cmp x9, x10
    and x8, x2, #0x7fff000000000000
    str x30, [sp, #128]
    stp x26, x25, [sp, #144]
    stp x24, x23, [sp, #160]
    b.eq .l837_0
    cmp x8, x10
    b.eq .l837_0
    orr x9, x20, x19, lsl #1
    cbnz x9, .l837_1
    orr x8, x22, x21, lsl #1
    cbz x8, .l837_2
.l837_1:
    ubfx x11, x19, #48, #15
    cbz w11, .l837_3
    extr x8, x19, x20, #49
    lsl x10, x20, #15
    orr x8, x8, #0x8000000000000000
    b .l837_4
.l837_0:
    and x11, x19, #0x7fffffffffffffff
    and x24, x21, #0x7fffffffffffffff
    cmp x11, x10
    cset w12, eq
    cmp x20, #0
    csel w12, wzr, w12, eq
    cmp x11, x10
    csinc w23, w12, wzr, ls
    tbz w23, #0, .l837_5
    tbnz x19, #47, .l837_6
    mov w26, wzr
    mov x25, xzr
    b .l837_7
.l837_5:
    mov x11, #9223090561878065152
    cmp x24, x11
    cset w10, eq
    cmp x22, #0
    csel w10, wzr, w10, eq
    cmp x24, x11
    b.hi .l837_6
    cbnz w10, .l837_6
    mov x10, #9223090561878065152
    cmp x9, x10
    b.ne .l837_8
    cmp x19, x21
    b.eq .l837_9
    mov x9, #9223090561878065152
    cmp x8, x9
    b.ne .l837_9
    mov w0, #1
    bl __lasm_flag
    adrp x8, .l837_10
    ldr q0, [x8, :lo12:.l837_10]
    b .l837_11
.l837_6:
    cmp x22, #0
    mov x8, #9223090561878065152
    and x25, x19, #0x800000000000
    ccmp x24, x8, #0, ne
    ccmp x24, x8, #2, ne
    b.ls .l837_12
    tbnz x21, #47, .l837_12
    mov w26, #1
.l837_7:
    mov w0, #1
    bl __lasm_flag
    mov x9, #9223090561878065152
    cmp x24, x9
    cset w8, eq
    cmp x22, #0
    csel w8, wzr, w8, eq
    cmp x24, x9
    b.hi .l837_13
    tbnz w8, #0, .l837_13
    tbnz w26, #0, .l837_14
    mov w0, #1
    bl __lasm_flag
    b .l837_14
.l837_3:
    and x8, x19, #0xffffffffffff
    orr x10, x8, x20
    cbz x10, .l837_15
    mov w10, wzr
    mov w12, #32
    cbz x8, .l837_16
    mov x11, x8
.l837_17:
    neg w13, w12
    mov w14, w12
    lsr x13, x11, x13
    cmp x13, #0
    csel x13, x14, xzr, eq
    lsr w14, w12, #1
    csel w15, w12, wzr, eq
    lsl x11, x11, x13
    cmp w12, #2
    add w10, w15, w10
    mov w12, w14
    b.hs .l837_17
    cmp x11, #0
    cinc w11, w10, eq
    cbnz w11, .l837_18
    mov x10, x20
    b .l837_19
.l837_12:
    cmp x24, x8
    cset w9, eq
    cmp x22, #0
    csel w9, wzr, w9, eq
    cmp x24, x8
    b.hi .l837_13
    tbnz w9, #0, .l837_13
.l837_14:
    orr x8, x19, #0x800000000000
    stp x20, x8, [sp, #32]
    ldr q0, [sp, #32]
    b .l837_11
.l837_13:
    tbz w23, #0, .l837_20
    cmp x25, #0
    cset w8, ne
    tst x21, #0x800000000000
    cset w9, eq
    tst w8, w9
    mov x9, #9223090561878065152
    csel x19, x21, x19, ne
    csel x20, x22, x20, ne
    and x8, x19, #0x7fffffffffffffff
    cmp x8, x9
    cset w10, eq
    cmp x20, #0
    csel w10, wzr, w10, eq
    cmp x8, x9
    csinc w8, w10, wzr, ls
    tbnz x19, #47, .l837_21
    cbz w8, .l837_21
    mov w0, #1
    bl __lasm_flag
.l837_21:
    orr x8, x19, #0x800000000000
    stp x20, x8, [sp]
    ldr q0, [sp]
    b .l837_11
.l837_20:
    tbnz x21, #47, .l837_22
    mov w0, #1
    bl __lasm_flag
.l837_22:
    orr x8, x21, #0x800000000000
    stp x22, x8, [sp, #16]
    ldr q0, [sp, #16]
    b .l837_11
.l837_2:
    cmp x19, x21
    b.eq .l837_23
    bl __lasm_rounding
    cmp w0, #1
    cset w8, eq
    lsl x19, x8, #63
.l837_23:
    stp xzr, x19, [sp, #80]
    ldr q0, [sp, #80]
    b .l837_11
.l837_8:
    stp x22, x21, [sp, #64]
    ldr q0, [sp, #64]
    b .l837_11
.l837_15:
    mov w11, wzr
    mov x10, x20
    b .l837_4
.l837_16:
    mov x11, x20
.l837_24:
    neg w13, w12
    mov w14, w12
    lsr x13, x11, x13
    cmp x13, #0
    csel x13, x14, xzr, eq
    lsr w14, w12, #1
    csel w15, w12, wzr, eq
    lsl x11, x11, x13
    cmp w12, #1
    add w10, w15, w10
    mov w12, w14
    b.hi .l837_24
    cmp x11, #0
    cinc w10, w10, eq
    add w11, w10, #64
.l837_18:
    cmp w11, #64
    b.lt .l837_25
    lsl x8, x20, x11
    mov x10, xzr
    b .l837_19
.l837_25:
    lsr x10, x20, #1
    mov w12, w11
    mvn w13, w11
    lsl x8, x8, x12
    lsr x13, x10, x13
    lsl x10, x20, x11
    orr x8, x8, x13
.l837_19:
    mov w12, #16
    sub w11, w12, w11
.l837_4:
    ubfx x16, x21, #48, #15
    cbz w16, .l837_26
    extr x12, x21, x22, #49
    lsl x15, x22, #15
    orr x12, x12, #0x8000000000000000
    cbz x9, .l837_27
.l837_28:
    orr x9, x22, x21, lsl #1
    cbz x9, .l837_29
    cmp w11, w16
    and x13, x19, #0x8000000000000000
    and x18, x21, #0x8000000000000000
    b.ge .l837_30
.l837_31:
    mov x0, x18
    mov w9, w16
    mov x14, x12
    mov x17, x15
    b .l837_32
.l837_26:
    and x12, x21, #0xffffffffffff
    orr x13, x12, x22
    cbz x13, .l837_33
    mov w13, wzr
    mov w15, #32
    cbz x12, .l837_34
    mov x14, x12
.l837_35:
    neg w16, w15
    mov w17, w15
    lsr x16, x14, x16
    cmp x16, #0
    csel x16, x17, xzr, eq
    lsr w17, w15, #1
    csel w18, w15, wzr, eq
    lsl x14, x14, x16
    cmp w15, #2
    add w13, w18, w13
    mov w15, w17
    b.hs .l837_35
    cmp x14, #0
    cinc w13, w13, eq
    cbnz w13, .l837_36
    mov x15, x22
    b .l837_37
.l837_29:
    stp x20, x19, [sp, #112]
    ldr q0, [sp, #112]
    b .l837_11
.l837_30:
    b.ne .l837_38
    cmp x10, x15
    cset w9, hs
    cmp x8, x12
    cset w14, hs
    csel w9, w9, w14, eq
    tbz w9, #0, .l837_31
    mov x0, x13
    mov w9, w11
    mov x14, x8
    mov x17, x10
    mov x10, x15
    mov x8, x12
    b .l837_39
.l837_33:
    mov w16, wzr
    mov x15, x22
    cbnz x9, .l837_28
    b .l837_27
.l837_38:
    mov x0, x13
    mov w9, w11
    mov x14, x8
    mov x17, x10
    mov x10, x15
    mov x8, x12
    mov w11, w16
.l837_39:
    mov x13, x18
.l837_32:
    tst x17, #0x3
    extr x1, x8, x10, #2
    mov w16, #128
    cset w12, ne
    tst x10, #0x3
    extr x10, x14, x17, #2
    cset w18, ne
    subs w15, w9, w11
    lsr x8, x8, #2
    cmp w15, #128
    csel w15, w15, w16, lt
    subs w16, w9, w11
    orr x11, x1, x18
    b.eq .l837_40
    cmp w16, #128
    b.lt .l837_41
    orr x11, x11, x8
    mov x8, xzr
    cmp x11, #0
    cset w11, ne
    b .l837_40
.l837_41:
    cmp w16, #64
    b.lt .l837_42
    neg w17, w15
    cmp w16, #64
    lsl x17, x8, x17
    lsr x8, x8, x15
    csel x16, xzr, x17, eq
    orr x11, x16, x11
    cmp x11, #0
    cset w11, ne
    orr x11, x8, x11
    mov x8, xzr
    b .l837_40
.l837_34:
    mov x14, x22
.l837_43:
    neg w16, w15
    mov w17, w15
    lsr x16, x14, x16
    cmp x16, #0
    csel x16, x17, xzr, eq
    lsr w17, w15, #1
    csel w18, w15, wzr, eq
    lsl x14, x14, x16
    cmp w15, #1
    add w13, w18, w13
    mov w15, w17
    b.hi .l837_43
    cmp x14, #0
    cinc w13, w13, eq
    add w13, w13, #64
.l837_36:
    cmp w13, #64
    b.lt .l837_44
    lsl x12, x22, x13
    mov x15, xzr
    b .l837_37
.l837_44:
    lsr x14, x22, #1
    mov w15, w13
    mvn w16, w13
    lsl x12, x12, x15
    lsl x15, x22, x13
    lsr x14, x14, x16
    orr x12, x12, x14
.l837_37:
    mov w14, #16
    sub w16, w14, w13
    cbnz x9, .l837_28
.l837_27:
    stp x22, x21, [sp, #96]
    ldr q0, [sp, #96]
    b .l837_11
.l837_9:
    stp x20, x19, [sp, #48]
    ldr q0, [sp, #48]
    b .l837_11
.l837_42:
    lsl x16, x8, #1
    neg w17, w15
    mvn w18, w15
    lsl x17, x11, x17
    lsr x11, x11, x15
    lsr x8, x8, x15
    lsl x16, x16, x18
    cmp x17, #0
    orr x11, x16, x11
    cset w15, ne
    orr x11, x11, x15
.l837_40:
    lsr x14, x14, #2
    cmp x0, x13
    orr x10, x10, x12
    b.ne .l837_45
    adds x3, x11, x10
    adc x2, x8, x14
    b .l837_46
.l837_45:
    subs x3, x10, x11
    sub x8, x14, x8
    cset w10, lo
    sub x2, x8, x10
.l837_46:
    orr x8, x3, x2
    cbz x8, .l837_47
    add w8, w9, #2
    mov w9, wzr
    mov w11, #32
    cbz x2, .l837_48
    mov x10, x2
.l837_49:
    neg w12, w11
    mov w13, w11
    lsr x12, x10, x12
    cmp x12, #0
    csel x12, x13, xzr, eq
    lsr w13, w11, #1
    csel w14, w11, wzr, eq
    lsl x10, x10, x12
    cmp w11, #2
    add w9, w14, w9
    mov w11, w13
    b.hs .l837_49
    cmp x10, #0
    cinc w9, w9, eq
    sub w1, w8, w9
    cbnz w9, .l837_50
    b .l837_51
.l837_47:
    bl __lasm_rounding
    cmp w0, #1
    adrp x9, .l837_52
    add x9, x9, :lo12:.l837_52
    cset w8, eq
    ldr q0, [x9, w8, uxtw #4]
.l837_11:
    ldp x20, x19, [sp, #192]
    ldr x30, [sp, #128]
    ldp x22, x21, [sp, #176]
    ldp x24, x23, [sp, #160]
    ldp x26, x25, [sp, #144]
    add sp, sp, #208
    ret
.l837_48:
    mov x10, x3
.l837_53:
    neg w12, w11
    mov w13, w11
    lsr x12, x10, x12
    cmp x12, #0
    csel x12, x13, xzr, eq
    lsr w13, w11, #1
    csel w14, w11, wzr, eq
    lsl x10, x10, x12
    cmp w11, #1
    add w9, w14, w9
    mov w11, w13
    b.hi .l837_53
    cmp x10, #0
    cinc w9, w9, eq
    add w9, w9, #64
    sub w1, w8, w9
.l837_50:
    lsr x8, x3, #1
    mov w10, w9
    mvn w11, w9
    lsl x10, x2, x10
    lsl x12, x3, x9
    cmp w9, #64
    lsr x8, x8, x11
    lsl x11, x3, x9
    orr x8, x10, x8
    csel x3, x11, xzr, lt
    csel x2, x8, x12, lt
.l837_51:
    ldp x20, x19, [sp, #192]
    ldr x30, [sp, #128]
    ldp x22, x21, [sp, #176]
    ldp x24, x23, [sp, #160]
    ldp x26, x25, [sp, #144]
    add sp, sp, #208
    b __lasm_quad_pack
    .section .rodata
    .balign 16
.l837_10:
    .xword 0x0000000000000000, 0x7fff800000000000
    .balign 16
.l837_52:
    .xword 0x0000000000000000, 0x0000000000000000, 0x0000000000000000, 0x8000000000000000
    .balign 4

__addtf3:
    stp q1, q0, [sp, #-32]!
    ldp x1, x0, [sp, #16]
    ldp x3, x2, [sp], #32
    b __lasm_quad_sum

__subtf3:
    mov x8, #9223090561878065152
    stp q1, q0, [sp, #-32]!
    ldp x3, x9, [sp]
    ldp x1, x0, [sp, #16]
    and x10, x9, #0x7fffffffffffffff
    cmp x10, x8
    ccmp x3, #0, #4, eq
    ccmp x10, x8, #2, eq
    eor x8, x9, #0x8000000000000000
    csel x2, x9, x8, hi
    add sp, sp, #32
    b __lasm_quad_sum

__multf3:
    sub sp, sp, #208
    stp q1, q0, [sp, #96]
    mov x8, #9223090561878065152
    stp x22, x21, [sp, #176]
    stp x20, x19, [sp, #192]
    ldp x19, x22, [sp, #112]
    ldp x20, x21, [sp, #96]
    str x30, [sp, #128]
    stp x26, x25, [sp, #144]
    bics xzr, x8, x22
    stp x24, x23, [sp, #160]
    eor x9, x21, x22
    and x0, x9, #0x8000000000000000
    b.eq .l840_0
    and x9, x21, #0x7fff000000000000
    cmp x9, x8
    b.eq .l840_0
    orr x8, x19, x22, lsl #1
    cbz x8, .l840_1
    orr x8, x20, x21, lsl #1
    cbz x8, .l840_1
    ubfx x8, x22, #48, #15
    cbz w8, .l840_2
    extr x9, x22, x19, #49
    lsl x19, x19, #15
    orr x9, x9, #0x8000000000000000
    b .l840_3
.l840_0:
    and x9, x22, #0x7fffffffffffffff
    cmp x19, #0
    and x25, x21, #0x7fffffffffffffff
    cset w10, ne
    cmp x9, x8
    csel w8, wzr, w10, ne
    csinc w23, w8, wzr, ls
    tbz w23, #0, .l840_4
    tbnz x22, #47, .l840_5
    mov w26, wzr
    mov x24, xzr
    b .l840_6
.l840_1:
    stp xzr, x0, [sp, #64]
    ldr q0, [sp, #64]
    b .l840_7
.l840_4:
    cmp x20, #0
    mov x8, #9223090561878065152
    cset w9, ne
    cmp x25, x8
    csel w8, wzr, w9, ne
    b.hi .l840_5
    cbnz w8, .l840_5
    orr x8, x19, x22, lsl #1
    cbz x8, .l840_8
    orr x8, x20, x21, lsl #1
    cbz x8, .l840_8
    orr x8, x0, #0x7fff000000000000
    stp xzr, x8, [sp, #48]
    ldr q0, [sp, #48]
    b .l840_7
.l840_5:
    cmp x20, #0
    mov x8, #9223090561878065152
    and x24, x22, #0x800000000000
    cset w9, ne
    cmp x25, x8
    csel w9, wzr, w9, ne
    csinc w9, w9, wzr, ls
    tbnz x21, #47, .l840_9
    cbz w9, .l840_9
    mov w26, #1
.l840_6:
    mov w0, #1
    bl __lasm_flag
    cmp x20, #0
    mov x8, #9223090561878065152
    cset w9, ne
    cmp x25, x8
    csel w8, wzr, w9, ne
    b.hi .l840_10
    tbnz w8, #0, .l840_10
    tbnz w26, #0, .l840_11
    mov w0, #1
    bl __lasm_flag
    b .l840_11
.l840_9:
    cmp x20, #0
    cset w9, ne
    cmp x25, x8
    csel w8, wzr, w9, ne
    b.hi .l840_10
    tbnz w8, #0, .l840_10
.l840_11:
    orr x8, x22, #0x800000000000
    stp x19, x8, [sp, #32]
    ldr q0, [sp, #32]
    b .l840_7
.l840_10:
    tbz w23, #0, .l840_12
    cmp x24, #0
    cset w8, ne
    tst x21, #0x800000000000
    cset w9, eq
    tst w9, w8
    mov x9, #9223090561878065152
    csel x21, x21, x22, ne
    csel x19, x20, x19, ne
    and x8, x21, #0x7fffffffffffffff
    cmp x8, x9
    cset w10, eq
    cmp x19, #0
    csel w10, wzr, w10, eq
    cmp x8, x9
    csinc w8, w10, wzr, ls
    tbnz x21, #47, .l840_13
    cbz w8, .l840_13
    mov w0, #1
    bl __lasm_flag
.l840_13:
    orr x8, x21, #0x800000000000
    stp x19, x8, [sp]
    ldr q0, [sp]
    b .l840_7
.l840_12:
    tbnz x21, #47, .l840_14
    mov w0, #1
    bl __lasm_flag
.l840_14:
    orr x8, x21, #0x800000000000
    stp x20, x8, [sp, #16]
    ldr q0, [sp, #16]
    b .l840_7
.l840_8:
    mov w0, #1
    bl __lasm_flag
    adrp x8, .l840_15
    ldr q0, [x8, :lo12:.l840_15]
    b .l840_7
.l840_2:
    and x9, x22, #0xffffffffffff
    orr x8, x9, x19
    cbz x8, .l840_3
    mov w8, wzr
    mov w11, #32
    cbz x9, .l840_16
    mov x10, x9
.l840_17:
    neg w12, w11
    mov w13, w11
    lsr x12, x10, x12
    cmp x12, #0
    csel x12, x13, xzr, eq
    lsr w13, w11, #1
    csel w14, w11, wzr, eq
    lsl x10, x10, x12
    cmp w11, #2
    add w8, w14, w8
    mov w11, w13
    b.hs .l840_17
    cmp x10, #0
    cinc w8, w8, eq
    cbnz w8, .l840_18
    b .l840_19
.l840_16:
    mov x10, x19
.l840_20:
    neg w12, w11
    mov w13, w11
    lsr x12, x10, x12
    cmp x12, #0
    csel x12, x13, xzr, eq
    lsr w13, w11, #1
    csel w14, w11, wzr, eq
    lsl x10, x10, x12
    cmp w11, #1
    add w8, w14, w8
    mov w11, w13
    b.hi .l840_20
    cmp x10, #0
    cinc w8, w8, eq
    add w8, w8, #64
.l840_18:
    cmp w8, #64
    b.lt .l840_21
    lsl x9, x19, x8
    mov x19, xzr
    b .l840_19
.l840_21:
    lsr x10, x19, #1
    mov w11, w8
    mvn w12, w8
    lsl x9, x9, x11
    lsl x19, x19, x8
    lsr x10, x10, x12
    orr x9, x9, x10
.l840_19:
    mov w10, #16
    sub w8, w10, w8
.l840_3:
    ubfx x10, x21, #48, #15
    cbz w10, .l840_22
    extr x11, x21, x20, #49
    lsl x20, x20, #15
    orr x11, x11, #0x8000000000000000
    b .l840_23
.l840_22:
    and x11, x21, #0xffffffffffff
    orr x10, x11, x20
    cbz x10, .l840_23
    mov w10, wzr
    mov w13, #32
    cbz x11, .l840_24
    mov x12, x11
.l840_25:
    neg w14, w13
    mov w15, w13
    lsr x14, x12, x14
    cmp x14, #0
    csel x14, x15, xzr, eq
    lsr w15, w13, #1
    csel w16, w13, wzr, eq
    lsl x12, x12, x14
    cmp w13, #2
    add w10, w16, w10
    mov w13, w15
    b.hs .l840_25
    cmp x12, #0
    cinc w10, w10, eq
    cbnz w10, .l840_26
    b .l840_27
.l840_24:
    mov x12, x20
.l840_28:
    neg w14, w13
    mov w15, w13
    lsr x14, x12, x14
    cmp x14, #0
    csel x14, x15, xzr, eq
    lsr w15, w13, #1
    csel w16, w13, wzr, eq
    lsl x12, x12, x14
    cmp w13, #1
    add w10, w16, w10
    mov w13, w15
    b.hi .l840_28
    cmp x12, #0
    cinc w10, w10, eq
    add w10, w10, #64
.l840_26:
    cmp w10, #64
    b.lt .l840_29
    lsl x11, x20, x10
    mov x20, xzr
    b .l840_27
.l840_29:
    lsr x12, x20, #1
    mov w13, w10
    mvn w14, w10
    lsl x11, x11, x13
    lsl x20, x20, x10
    lsr x12, x12, x14
    orr x11, x11, x12
.l840_27:
    mov w12, #16
    sub w10, w12, w10
.l840_23:
    lsr x15, x19, #32
    lsr x14, x9, #32
    umull x18, w20, w9
    umull x3, w11, w19
    and x16, x20, #0xffffffff
    and x2, x11, #0xffffffff
    umull x13, w20, w19
    and x6, x19, #0xffffffff
    lsr x1, x20, #32
    umull x17, w16, w15
    lsr x7, x18, #32
    umull x16, w16, w14
    lsr x21, x3, #32
    umull x19, w2, w15
    lsr x22, x13, #32
    umull x12, w11, w9
    lsr x11, x11, #32
    and x9, x9, #0xffffffff
    umull x5, w1, w9
    lsr x20, x16, #32
    add x16, x7, w16, uxtw
    umull x7, w11, w6
    add x21, x21, w19, uxtw
    lsr x19, x19, #32
    umaddl x20, w1, w14, x20
    add x22, x22, w17, uxtw
    lsr x17, x17, #32
    umaddl x19, w11, w15, x19
    add x16, x16, w5, uxtw
    lsr x4, x12, #32
    add x21, x21, w7, uxtw
    umull x6, w1, w6
    umaddl x15, w1, w15, x17
    add x17, x20, x5, lsr #32
    bfi x18, x16, #32, #32
    add x1, x19, x7, lsr #32
    umull x2, w2, w14
    bfi x3, x21, #32, #32
    add x16, x17, x16, lsr #32
    add x5, x22, w6, uxtw
    umull x9, w11, w9
    add x17, x1, x21, lsr #32
    add x15, x15, x6, lsr #32
    adds x18, x3, x18
    add x1, x4, w2, uxtw
    lsr x2, x2, #32
    umaddl x11, w11, w14, x2
    adc x3, x17, x16
    add x15, x15, x5, lsr #32
    cset w4, hs
    cmp x3, x16
    add x14, x1, w9, uxtw
    add x16, x17, x16
    cset w1, lo
    add x9, x11, x9, lsr #32
    bfi x13, x5, #32, #32
    csel w17, w4, w1, eq
    adds x18, x18, x15
    bfi x12, x14, #32, #32
    adc x16, x16, x4
    add x9, x9, x14, lsr #32
    orr x13, x18, x13
    cmp x16, #0
    ccmp x18, x15, #2, eq
    add x9, x9, x17
    cset w11, lo
    adds x12, x16, x12
    adc x2, x9, x11
    cmp x13, #0
    cset w9, ne
    orr x3, x12, x9
    orr x9, x2, x3
    cbz x9, .l840_30
    mov w9, wzr
    mov w12, #32
    cbz x2, .l840_31
    mov x11, x2
.l840_32:
    neg w13, w12
    mov w14, w12
    lsr x13, x11, x13
    cmp x13, #0
    csel x13, x14, xzr, eq
    lsr w14, w12, #1
    csel w15, w12, wzr, eq
    lsl x11, x11, x13
    cmp w12, #2
    add w9, w15, w9
    mov w12, w14
    b.hs .l840_32
    cmp x11, #0
    add w8, w8, w10
    mov w10, #-16382
    cinc w9, w9, eq
    sub w8, w8, w9
    add w1, w8, w10
    cbnz w9, .l840_33
    b .l840_34
.l840_30:
    stp xzr, x0, [sp, #80]
    ldr q0, [sp, #80]
.l840_7:
    ldp x20, x19, [sp, #192]
    ldr x30, [sp, #128]
    ldp x22, x21, [sp, #176]
    ldp x24, x23, [sp, #160]
    ldp x26, x25, [sp, #144]
    add sp, sp, #208
    ret
.l840_31:
    mov x11, x3
.l840_35:
    neg w13, w12
    mov w14, w12
    lsr x13, x11, x13
    cmp x13, #0
    csel x13, x14, xzr, eq
    lsr w14, w12, #1
    csel w15, w12, wzr, eq
    lsl x11, x11, x13
    cmp w12, #1
    add w9, w15, w9
    mov w12, w14
    b.hi .l840_35
    cmp x11, #0
    add w8, w8, w10
    mov w10, #-16382
    cinc w9, w9, eq
    add w9, w9, #64
    sub w8, w8, w9
    add w1, w8, w10
.l840_33:
    lsr x8, x3, #1
    mov w10, w9
    mvn w11, w9
    lsl x10, x2, x10
    lsl x12, x3, x9
    cmp w9, #64
    lsr x8, x8, x11
    lsl x11, x3, x9
    orr x8, x10, x8
    csel x3, x11, xzr, lt
    csel x2, x8, x12, lt
.l840_34:
    ldp x20, x19, [sp, #192]
    ldr x30, [sp, #128]
    ldp x22, x21, [sp, #176]
    ldp x24, x23, [sp, #160]
    ldp x26, x25, [sp, #144]
    add sp, sp, #208
    b __lasm_quad_pack
    .section .rodata
    .balign 16
.l840_15:
    .xword 0x0000000000000000, 0x7fff800000000000
    .balign 4

__divtf3:
    sub sp, sp, #208
    stp q1, q0, [sp, #96]
    mov x9, #9223090561878065152
    stp x24, x23, [sp, #160]
    stp x22, x21, [sp, #176]
    ldp x21, x22, [sp, #96]
    stp x20, x19, [sp, #192]
    ldp x20, x23, [sp, #112]
    str x30, [sp, #128]
    stp x26, x25, [sp, #144]
    and x8, x23, #0x7fff000000000000
    eor x10, x22, x23
    cmp x8, x9
    and x19, x10, #0x8000000000000000
    b.eq .l841_0
    and x10, x22, #0x7fff000000000000
    cmp x10, x9
    b.eq .l841_0
    orr x9, x21, x22, lsl #1
    orr x8, x20, x23, lsl #1
    cbz x9, .l841_1
    cbz x8, .l841_2
    ubfx x9, x23, #48, #15
    cbz w9, .l841_3
    extr x8, x23, x20, #49
    lsl x20, x20, #15
    orr x8, x8, #0x8000000000000000
    b .l841_4
.l841_0:
    and x10, x23, #0x7fffffffffffffff
    cmp x20, #0
    and x25, x22, #0x7fffffffffffffff
    cset w11, ne
    cmp x10, x9
    csel w9, wzr, w11, ne
    csinc w24, w9, wzr, ls
    tbz w24, #0, .l841_5
    tbnz x23, #47, .l841_6
    mov w26, wzr
    mov x19, xzr
    b .l841_7
.l841_5:
    cmp x21, #0
    mov x9, #9223090561878065152
    cset w10, ne
    cmp x25, x9
    csel w9, wzr, w10, ne
    b.hi .l841_6
    cbnz w9, .l841_6
    and x10, x23, x22
    mov x9, #9223090561878065152
    bics xzr, x9, x10
    b.eq .l841_8
    orr x10, x19, #0x7fff000000000000
    cmp x8, x9
    csel x8, x10, x19, eq
    stp xzr, x8, [sp, #48]
    ldr q0, [sp, #48]
    b .l841_9
.l841_6:
    cmp x21, #0
    mov x8, #9223090561878065152
    and x19, x23, #0x800000000000
    cset w9, ne
    cmp x25, x8
    csel w9, wzr, w9, ne
    csinc w9, w9, wzr, ls
    tbnz x22, #47, .l841_10
    cbz w9, .l841_10
    mov w26, #1
.l841_7:
    mov w0, #1
    bl __lasm_flag
    cmp x21, #0
    mov x8, #9223090561878065152
    cset w9, ne
    cmp x25, x8
    csel w8, wzr, w9, ne
    b.hi .l841_11
    tbnz w8, #0, .l841_11
    tbnz w26, #0, .l841_12
    mov w0, #1
    bl __lasm_flag
    b .l841_12
.l841_1:
    cbz x8, .l841_8
    mov w0, #2
    bl __lasm_flag
    orr x8, x19, #0x7fff000000000000
    stp xzr, x8, [sp, #64]
    ldr q0, [sp, #64]
    b .l841_9
.l841_8:
    mov w0, #1
    bl __lasm_flag
    adrp x8, .l841_13
    ldr q0, [x8, :lo12:.l841_13]
    b .l841_9
.l841_10:
    cmp x21, #0
    cset w9, ne
    cmp x25, x8
    csel w8, wzr, w9, ne
    b.hi .l841_11
    tbnz w8, #0, .l841_11
.l841_12:
    orr x8, x23, #0x800000000000
    stp x20, x8, [sp, #32]
    ldr q0, [sp, #32]
    b .l841_9
.l841_11:
    tbz w24, #0, .l841_14
    cmp x19, #0
    cset w8, ne
    tst x22, #0x800000000000
    cset w9, eq
    tst w9, w8
    mov x9, #9223090561878065152
    csel x19, x22, x23, ne
    csel x20, x21, x20, ne
    and x8, x19, #0x7fffffffffffffff
    cmp x8, x9
    cset w10, eq
    cmp x20, #0
    csel w10, wzr, w10, eq
    cmp x8, x9
    csinc w8, w10, wzr, ls
    tbnz x19, #47, .l841_15
    cbz w8, .l841_15
    mov w0, #1
    bl __lasm_flag
.l841_15:
    orr x8, x19, #0x800000000000
    stp x20, x8, [sp]
    ldr q0, [sp]
    b .l841_9
.l841_2:
    stp xzr, x19, [sp, #80]
    ldr q0, [sp, #80]
    b .l841_9
.l841_14:
    tbnz x22, #47, .l841_16
    mov w0, #1
    bl __lasm_flag
.l841_16:
    orr x8, x22, #0x800000000000
    stp x21, x8, [sp, #16]
    ldr q0, [sp, #16]
.l841_9:
    ldp x20, x19, [sp, #192]
    ldr x30, [sp, #128]
    ldp x22, x21, [sp, #176]
    ldp x24, x23, [sp, #160]
    ldp x26, x25, [sp, #144]
    add sp, sp, #208
    ret
.l841_3:
    and x8, x23, #0xffffffffffff
    orr x9, x8, x20
    cbz x9, .l841_4
    mov w9, wzr
    mov w11, #32
    cbz x8, .l841_17
    mov x10, x8
.l841_18:
    neg w12, w11
    mov w13, w11
    lsr x12, x10, x12
    cmp x12, #0
    csel x12, x13, xzr, eq
    lsr w13, w11, #1
    csel w14, w11, wzr, eq
    lsl x10, x10, x12
    cmp w11, #2
    add w9, w14, w9
    mov w11, w13
    b.hs .l841_18
    cmp x10, #0
    cinc w9, w9, eq
    cbnz w9, .l841_19
    b .l841_20
.l841_17:
    mov x10, x20
.l841_21:
    neg w12, w11
    mov w13, w11
    lsr x12, x10, x12
    cmp x12, #0
    csel x12, x13, xzr, eq
    lsr w13, w11, #1
    csel w14, w11, wzr, eq
    lsl x10, x10, x12
    cmp w11, #1
    add w9, w14, w9
    mov w11, w13
    b.hi .l841_21
    cmp x10, #0
    cinc w9, w9, eq
    add w9, w9, #64
.l841_19:
    cmp w9, #64
    b.lt .l841_22
    lsl x8, x20, x9
    mov x20, xzr
    b .l841_20
.l841_22:
    lsr x10, x20, #1
    mov w11, w9
    mvn w12, w9
    lsl x8, x8, x11
    lsl x20, x20, x9
    lsr x10, x10, x12
    orr x8, x8, x10
.l841_20:
    mov w10, #16
    sub w9, w10, w9
.l841_4:
    ubfx x14, x22, #48, #15
    cbz w14, .l841_23
    extr x10, x22, x21, #49
    lsl x21, x21, #15
    orr x10, x10, #0x8000000000000000
    b .l841_24
.l841_23:
    and x10, x22, #0xffffffffffff
    orr x11, x10, x21
    cbz x11, .l841_25
    mov w11, wzr
    mov w13, #32
    cbz x10, .l841_26
    mov x12, x10
.l841_27:
    neg w14, w13
    mov w15, w13
    lsr x14, x12, x14
    cmp x14, #0
    csel x14, x15, xzr, eq
    lsr w15, w13, #1
    csel w16, w13, wzr, eq
    lsl x12, x12, x14
    cmp w13, #2
    add w11, w16, w11
    mov w13, w15
    b.hs .l841_27
    cmp x12, #0
    cinc w11, w11, eq
    cbnz w11, .l841_28
    b .l841_29
.l841_25:
    mov w14, wzr
    b .l841_24
.l841_26:
    mov x12, x21
.l841_30:
    neg w14, w13
    mov w15, w13
    lsr x14, x12, x14
    cmp x14, #0
    csel x14, x15, xzr, eq
    lsr w15, w13, #1
    csel w16, w13, wzr, eq
    lsl x12, x12, x14
    cmp w13, #1
    add w11, w16, w11
    mov w13, w15
    b.hi .l841_30
    cmp x12, #0
    cinc w11, w11, eq
    add w11, w11, #64
.l841_28:
    cmp w11, #64
    b.lt .l841_31
    lsl x10, x21, x11
    mov x21, xzr
    b .l841_29
.l841_31:
    lsr x12, x21, #1
    mov w13, w11
    mvn w14, w11
    lsl x10, x10, x13
    lsl x21, x21, x11
    lsr x12, x12, x14
    orr x10, x10, x12
.l841_29:
    mov w12, #16
    sub w14, w12, w11
.l841_24:
    extr x15, x8, x20, #1
    extr x12, x10, x21, #1
    and x11, x20, #0x1
    and x16, x21, #0x1
    lsr x13, x8, #1
    sub w9, w9, w14
    orr x11, x15, x11
    orr x12, x12, x16
    cmp x11, x12
    cset w16, hs
    cmp x13, x10, lsr #1
    cset w17, hs
    csel w16, w16, w17, eq
    tbz w16, #0, .l841_32
    mov w8, #16383
    add w1, w9, w8
    b .l841_33
.l841_32:
    bfxil x8, x15, #63, #1
    lsl x11, x11, #1
    mov w13, #16382
    add w1, w9, w13
    mov x13, x8
.l841_33:
    lsr x9, x10, #1
    mov x2, xzr
    mov x8, xzr
    mov w15, #128
    mov w10, #1
.l841_34:
    cmp x11, x12
    cset w14, lo
    subs x16, x13, x9
    cset w17, lo
    csel w17, w14, w17, eq
    sub x14, x15, #1
    tbnz w17, #0, .l841_35
    sub x13, x15, #65
    lsl x15, x10, x14
    subs x11, x11, x12
    lsl x13, x10, x13
    cset w17, lo
    cmp x14, #64
    orr x15, x15, x8
    orr x18, x13, x2
    sub x13, x16, x17
    csel x8, x15, x8, lo
    csel x2, x2, x18, lo
.l841_35:
    extr x13, x13, x11, #63
    lsl x11, x11, #1
    cmp x14, #12
    mov x15, x14
    b.hi .l841_34
    orr x9, x11, x13
    mov x0, x19
    ldr x30, [sp, #128]
    cmp x9, #0
    ldp x20, x19, [sp, #192]
    ldp x22, x21, [sp, #176]
    cset w9, ne
    ldp x24, x23, [sp, #160]
    orr x3, x8, x9
    ldp x26, x25, [sp, #144]
    add sp, sp, #208
    b __lasm_quad_pack
    .section .rodata
    .balign 16
.l841_13:
    .xword 0x0000000000000000, 0x7fff800000000000
    .balign 4

__negtf2:
    sub sp, sp, #32
    str q0, [sp, #16]
    ldp x8, x9, [sp, #16]
    eor x9, x9, #0x8000000000000000
    stp x8, x9, [sp]
    ldr q0, [sp], #32
    ret

__eqtf2:
    sub sp, sp, #48
    stp q1, q0, [sp]
    mov x12, #9223090561878065152
    ldp x11, x10, [sp, #16]
    stp x30, x19, [sp, #32]
    ldp x9, x8, [sp]
    and x13, x10, #0x7fffffffffffffff
    cmp x11, #0
    cset w14, ne
    cmp x13, x12
    csel w12, wzr, w14, ne
    b.hi .l843_0
    tbnz w12, #0, .l843_0
    and x12, x8, #0x7fffffffffffffff
    cmp x9, #0
    mov x13, #9223090561878065152
    cset w14, ne
    cmp x12, x13
    csel w13, wzr, w14, ne
    b.hi .l843_1
    tbnz w13, #0, .l843_1
    orr x12, x11, x10, lsl #1
    cbnz x12, .l843_2
    orr x12, x9, x8, lsl #1
    cbz x12, .l843_3
.l843_2:
    eor x12, x8, x10
    tbnz x12, #63, .l843_4
    cmp x11, x9
    ccmp x10, x8, #0, eq
    cset w19, ne
    b .l843_5
.l843_0:
    tbz x10, #47, .l843_6
    and x12, x8, #0x7fffffffffffffff
.l843_1:
    cmp x9, #0
    mov x9, #9223090561878065152
    mov w19, #1
    cset w10, ne
    cmp x12, x9
    csel w9, wzr, w10, ne
    csinc w9, w9, wzr, ls
    tbnz x8, #47, .l843_5
    cbz w9, .l843_5
.l843_6:
    mov w0, #1
    mov w19, #1
    bl __lasm_flag
.l843_5:
    mov w0, w19
    ldp x30, x19, [sp, #32]
    add sp, sp, #48
    ret
.l843_4:
    mov w19, #1
    b .l843_5
.l843_3:
    mov w19, wzr
    b .l843_5

__netf2:
    sub sp, sp, #48
    stp q1, q0, [sp]
    mov x12, #9223090561878065152
    ldp x11, x10, [sp, #16]
    stp x30, x19, [sp, #32]
    ldp x9, x8, [sp]
    and x13, x10, #0x7fffffffffffffff
    cmp x11, #0
    cset w14, ne
    cmp x13, x12
    csel w12, wzr, w14, ne
    b.hi .l844_0
    tbnz w12, #0, .l844_0
    and x12, x8, #0x7fffffffffffffff
    cmp x9, #0
    mov x13, #9223090561878065152
    cset w14, ne
    cmp x12, x13
    csel w13, wzr, w14, ne
    b.hi .l844_1
    tbnz w13, #0, .l844_1
    orr x12, x11, x10, lsl #1
    cbnz x12, .l844_2
    orr x12, x9, x8, lsl #1
    cbz x12, .l844_3
.l844_2:
    eor x12, x8, x10
    tbnz x12, #63, .l844_4
    cmp x11, x9
    ccmp x10, x8, #0, eq
    cset w19, ne
    b .l844_5
.l844_0:
    tbz x10, #47, .l844_6
    and x12, x8, #0x7fffffffffffffff
.l844_1:
    cmp x9, #0
    mov x9, #9223090561878065152
    mov w19, #1
    cset w10, ne
    cmp x12, x9
    csel w9, wzr, w10, ne
    csinc w9, w9, wzr, ls
    tbnz x8, #47, .l844_5
    cbz w9, .l844_5
.l844_6:
    mov w0, #1
    mov w19, #1
    bl __lasm_flag
.l844_5:
    mov w0, w19
    ldp x30, x19, [sp, #32]
    add sp, sp, #48
    ret
.l844_4:
    mov w19, #1
    b .l844_5
.l844_3:
    mov w19, wzr
    b .l844_5

__lttf2:
    sub sp, sp, #48
    stp q1, q0, [sp]
    mov x10, #9223090561878065152
    ldp x9, x8, [sp, #16]
    str x30, [sp, #32]
    and x11, x8, #0x7fffffffffffffff
    cmp x9, #0
    cset w12, ne
    cmp x11, x10
    csel w10, wzr, w12, ne
    b.hi .l845_0
    tbnz w10, #0, .l845_0
    ldp x11, x10, [sp]
    mov x13, #9223090561878065152
    and x12, x10, #0x7fffffffffffffff
    cmp x11, #0
    cset w14, ne
    cmp x12, x13
    csel w12, wzr, w14, ne
    b.hi .l845_0
    cbnz w12, .l845_0
    orr x12, x9, x8, lsl #1
    cbnz x12, .l845_1
    orr x12, x11, x10, lsl #1
    cbz x12, .l845_2
.l845_1:
    eor x12, x10, x8
    tbnz x12, #63, .l845_3
    cmp x9, x11
    b.ne .l845_4
    cmp x8, x10
    b.ne .l845_4
.l845_2:
    mov w0, wzr
    b .l845_5
.l845_0:
    mov w0, #1
    bl __lasm_flag
    mov w0, #2
.l845_5:
    ldr x30, [sp, #32]
    add sp, sp, #48
    ret
.l845_3:
    cmp x8, #0
    mov w8, #-1
    cneg w0, w8, ge
    b .l845_5
.l845_4:
    cmp x8, #0
    cset w12, lt
    cmp x9, x11
    cset w9, hs
    cmp x8, x10
    cset w8, hs
    csel w8, w9, w8, eq
    eor w8, w12, w8
    cmp w8, #0
    mov w8, #1
    cneg w0, w8, eq
    b .l845_5

__letf2:
    sub sp, sp, #48
    stp q1, q0, [sp]
    mov x10, #9223090561878065152
    ldp x9, x8, [sp, #16]
    str x30, [sp, #32]
    and x11, x8, #0x7fffffffffffffff
    cmp x9, #0
    cset w12, ne
    cmp x11, x10
    csel w10, wzr, w12, ne
    b.hi .l846_0
    tbnz w10, #0, .l846_0
    ldp x11, x10, [sp]
    mov x13, #9223090561878065152
    and x12, x10, #0x7fffffffffffffff
    cmp x11, #0
    cset w14, ne
    cmp x12, x13
    csel w12, wzr, w14, ne
    b.hi .l846_0
    cbnz w12, .l846_0
    orr x12, x9, x8, lsl #1
    cbnz x12, .l846_1
    orr x12, x11, x10, lsl #1
    cbz x12, .l846_2
.l846_1:
    eor x12, x10, x8
    tbnz x12, #63, .l846_3
    cmp x9, x11
    b.ne .l846_4
    cmp x8, x10
    b.ne .l846_4
.l846_2:
    mov w0, wzr
    b .l846_5
.l846_0:
    mov w0, #1
    bl __lasm_flag
    mov w0, #2
.l846_5:
    ldr x30, [sp, #32]
    add sp, sp, #48
    ret
.l846_3:
    cmp x8, #0
    mov w8, #-1
    cneg w0, w8, ge
    b .l846_5
.l846_4:
    cmp x8, #0
    cset w12, lt
    cmp x9, x11
    cset w9, hs
    cmp x8, x10
    cset w8, hs
    csel w8, w9, w8, eq
    eor w8, w12, w8
    cmp w8, #0
    mov w8, #1
    cneg w0, w8, eq
    b .l846_5

__gttf2:
    sub sp, sp, #48
    stp q1, q0, [sp]
    mov x10, #9223090561878065152
    ldp x9, x8, [sp, #16]
    str x30, [sp, #32]
    and x11, x8, #0x7fffffffffffffff
    cmp x9, #0
    cset w12, ne
    cmp x11, x10
    csel w10, wzr, w12, ne
    b.hi .l847_0
    tbnz w10, #0, .l847_0
    ldp x11, x10, [sp]
    mov x13, #9223090561878065152
    and x12, x10, #0x7fffffffffffffff
    cmp x11, #0
    cset w14, ne
    cmp x12, x13
    csel w12, wzr, w14, ne
    b.hi .l847_0
    tbnz w12, #0, .l847_0
    orr x12, x9, x8, lsl #1
    cbnz x12, .l847_1
    orr x12, x11, x10, lsl #1
    cbz x12, .l847_2
.l847_1:
    eor x12, x10, x8
    tbnz x12, #63, .l847_3
    cmp x9, x11
    b.ne .l847_4
    cmp x8, x10
    b.ne .l847_4
.l847_2:
    mov w0, wzr
    b .l847_5
.l847_0:
    mov w0, #1
    bl __lasm_flag
    mov w0, #-1
.l847_5:
    ldr x30, [sp, #32]
    add sp, sp, #48
    ret
.l847_3:
    cmp x8, #0
    mov w8, #-1
    cneg w0, w8, ge
    b .l847_5
.l847_4:
    cmp x8, #0
    cset w12, lt
    cmp x9, x11
    cset w9, hs
    cmp x8, x10
    cset w8, hs
    csel w8, w9, w8, eq
    eor w8, w12, w8
    cmp w8, #0
    mov w8, #1
    cneg w0, w8, eq
    b .l847_5

__getf2:
    sub sp, sp, #48
    stp q1, q0, [sp]
    mov x10, #9223090561878065152
    ldp x9, x8, [sp, #16]
    str x30, [sp, #32]
    and x11, x8, #0x7fffffffffffffff
    cmp x9, #0
    cset w12, ne
    cmp x11, x10
    csel w10, wzr, w12, ne
    b.hi .l848_0
    tbnz w10, #0, .l848_0
    ldp x11, x10, [sp]
    mov x13, #9223090561878065152
    and x12, x10, #0x7fffffffffffffff
    cmp x11, #0
    cset w14, ne
    cmp x12, x13
    csel w12, wzr, w14, ne
    b.hi .l848_0
    tbnz w12, #0, .l848_0
    orr x12, x9, x8, lsl #1
    cbnz x12, .l848_1
    orr x12, x11, x10, lsl #1
    cbz x12, .l848_2
.l848_1:
    eor x12, x10, x8
    tbnz x12, #63, .l848_3
    cmp x9, x11
    b.ne .l848_4
    cmp x8, x10
    b.ne .l848_4
.l848_2:
    mov w0, wzr
    b .l848_5
.l848_0:
    mov w0, #1
    bl __lasm_flag
    mov w0, #-1
.l848_5:
    ldr x30, [sp, #32]
    add sp, sp, #48
    ret
.l848_3:
    cmp x8, #0
    mov w8, #-1
    cneg w0, w8, ge
    b .l848_5
.l848_4:
    cmp x8, #0
    cset w12, lt
    cmp x9, x11
    cset w9, hs
    cmp x8, x10
    cset w8, hs
    csel w8, w9, w8, eq
    eor w8, w12, w8
    cmp w8, #0
    mov w8, #1
    cneg w0, w8, eq
    b .l848_5

__unordtf2:
    sub sp, sp, #48
    stp q1, q0, [sp]
    mov x11, #9223090561878065152
    ldp x8, x10, [sp, #16]
    stp x30, x19, [sp, #32]
    and x12, x10, #0x7fffffffffffffff
    cmp x8, #0
    ldp x9, x8, [sp]
    cset w13, ne
    cmp x12, x11
    csel w11, wzr, w13, ne
    b.hi .l849_0
    tbnz w11, #0, .l849_0
    and x10, x8, #0x7fffffffffffffff
    cmp x9, #0
    mov x11, #9223090561878065152
    cset w12, ne
    cmp x10, x11
    csel w11, wzr, w12, ne
    b.hi .l849_1
    tbnz w11, #0, .l849_1
    mov w19, wzr
    b .l849_2
.l849_0:
    tbz x10, #47, .l849_3
    and x10, x8, #0x7fffffffffffffff
.l849_1:
    cmp x9, #0
    mov x9, #9223090561878065152
    mov w19, #1
    cset w11, ne
    cmp x10, x9
    csel w9, wzr, w11, ne
    csinc w9, w9, wzr, ls
    tbnz x8, #47, .l849_2
    cbz w9, .l849_2
.l849_3:
    mov w0, #1
    mov w19, #1
    bl __lasm_flag
.l849_2:
    mov w0, w19
    ldp x30, x19, [sp, #32]
    add sp, sp, #48
    ret

__extenddftf2:
    sub sp, sp, #80
    stp x30, x21, [sp, #48]
    fmov x21, d0
    mov x9, #2251799813685246
    stp x20, x19, [sp, #64]
    and x20, x21, #0xfffffffffffff
    ubfx x8, x21, #52, #11
    and x19, x21, #0x8000000000000000
    sub x10, x20, #1
    cmp x10, x9
    b.hi .l850_0
    cmp w8, #2047
    b.ne .l850_0
    mov w0, #1
    bl __lasm_flag
    b .l850_1
.l850_0:
    cmp w8, #2047
    b.ne .l850_2
.l850_1:
    cmp x20, #0
    lsr x8, x21, #4
    cset w9, ne
    orr x8, x8, x9, lsl #47
    lsl x9, x21, #60
    orr x8, x8, x19
    orr x8, x8, #0x7fff000000000000
    stp x9, x8, [sp]
    ldr q0, [sp]
.l850_3:
    ldp x20, x19, [sp, #64]
    ldp x30, x21, [sp, #48]
    add sp, sp, #80
    ret
.l850_2:
    cbz w8, .l850_4
    mov w9, #15360
    lsr x10, x20, #4
    add w8, w8, w9
    lsl x9, x21, #60
    orr x8, x10, x8, lsl #48
    orr x8, x8, x19
    stp x9, x8, [sp, #32]
    ldr q0, [sp, #32]
    b .l850_3
.l850_4:
    cbz x20, .l850_5
    mov w8, wzr
    mov w10, #32
    mov x9, x20
.l850_6:
    neg w11, w10
    mov w12, w10
    lsr x11, x9, x11
    cmp x11, #0
    csel x11, x12, xzr, eq
    lsr w12, w10, #1
    csel w13, w10, wzr, eq
    lsl x9, x9, x11
    cmp w10, #1
    add w8, w13, w8
    mov w10, w12
    b.hi .l850_6
    cmp x9, #0
    mov x0, x19
    mov w10, #15372
    cinc w8, w8, eq
    ldp x30, x21, [sp, #48]
    lsl x9, x20, x8
    cmp w8, #63
    sub w1, w10, w8
    mov x3, xzr
    csel x9, xzr, x9, hi
    cmp w8, #0
    csel x2, x20, x9, eq
    ldp x20, x19, [sp, #64]
    add sp, sp, #80
    b __lasm_quad_pack
.l850_5:
    stp xzr, x19, [sp, #16]
    ldr q0, [sp, #16]
    b .l850_3

__extendsftf2:
    sub sp, sp, #80
    fmov w9, s0
    stp x20, x19, [sp, #64]
    str x30, [sp, #48]
    lsr w10, w9, #31
    ubfx w8, w9, #23, #8
    and w20, w9, #0x7fffff
    lsl x19, x10, #63
    cmp w8, #255
    b.ne .l851_0
    sub w9, w20, #1
    mov w10, #4194302
    cmp w9, w10
    b.hi .l851_0
    mov w0, #1
    bl __lasm_flag
    b .l851_1
.l851_0:
    cmp w8, #255
    b.ne .l851_2
.l851_1:
    cmp w20, #0
    mov x8, #9223231299366420480
    mov x9, #9223090561878065152
    csel x8, x9, x8, eq
    orr x8, x8, x20, lsl #25
    orr x8, x8, x19
    stp xzr, x8, [sp]
    ldr q0, [sp]
.l851_3:
    ldp x20, x19, [sp, #64]
    ldr x30, [sp, #48]
    add sp, sp, #80
    ret
.l851_2:
    cbz w8, .l851_4
    mov w9, #16256
    lsl x10, x20, #25
    add w8, w8, w9
    orr x8, x10, x8, lsl #48
    orr x8, x8, x19
    stp xzr, x8, [sp, #32]
    ldr q0, [sp, #32]
    b .l851_3
.l851_4:
    cbz w20, .l851_5
    lsl x8, x20, #32
    mov w9, wzr
    mov w11, #32
    mov x10, x8
.l851_6:
    neg w12, w11
    mov w13, w11
    lsr x12, x10, x12
    cmp x12, #0
    csel x12, x13, xzr, eq
    lsr w13, w11, #1
    csel w14, w11, wzr, eq
    lsl x10, x10, x12
    cmp w11, #1
    add w9, w14, w9
    mov w11, w13
    b.hi .l851_6
    cmp x10, #0
    mov x0, x19
    mov w11, #16265
    cinc w9, w9, eq
    ldp x20, x19, [sp, #64]
    lsl x10, x8, x9
    cmp w9, #63
    ldr x30, [sp, #48]
    sub w1, w11, w9
    mov x3, xzr
    csel x10, xzr, x10, hi
    cmp w9, #0
    csel x2, x8, x10, eq
    add sp, sp, #80
    b __lasm_quad_pack
.l851_5:
    stp xzr, x19, [sp, #16]
    ldr q0, [sp, #16]
    b .l851_3

__trunctfdf2:
    sub sp, sp, #64
    str q0, [sp]
    mov x8, #9223090561878065152
    stp x20, x19, [sp, #48]
    ldp x19, x20, [sp]
    stp x22, x21, [sp, #32]
    stp x30, x23, [sp, #16]
    and x9, x20, #0x7fffffffffffffff
    cmp x19, #0
    cset w10, ne
    cmp x9, x8
    csel w8, wzr, w10, ne
    csinc w21, w8, wzr, ls
    tbnz x20, #47, .l852_0
    cbz w21, .l852_0
    mov w0, #1
    bl __lasm_flag
.l852_0:
    cbz w21, .l852_1
    extr x8, x20, x19, #48
    lsr x8, x8, #12
    orr x21, x8, #0x7ff8000000000000
    b .l852_2
.l852_1:
    mov x8, #9223090561878065152
    bics xzr, x8, x20
    b.ne .l852_3
    mov x21, #9218868437227405312
    b .l852_2
.l852_3:
    ubfx x23, x20, #48, #15
    cbz w23, .l852_4
    extr x8, x20, x19, #49
    lsl x19, x19, #15
    orr x21, x8, #0x8000000000000000
    b .l852_5
.l852_4:
    and x21, x20, #0xffffffffffff
    orr x8, x21, x19
    cbz x8, .l852_6
    mov w8, wzr
    mov w10, #32
    cbz x21, .l852_7
    mov x9, x21
.l852_8:
    neg w11, w10
    mov w12, w10
    lsr x11, x9, x11
    cmp x11, #0
    csel x11, x12, xzr, eq
    lsr w12, w10, #1
    csel w13, w10, wzr, eq
    lsl x9, x9, x11
    cmp w10, #2
    add w8, w13, w8
    mov w10, w12
    b.hs .l852_8
    cmp x9, #0
    cinc w8, w8, eq
    cbnz w8, .l852_9
    b .l852_10
.l852_6:
    mov w23, wzr
    b .l852_5
.l852_7:
    mov x9, x19
.l852_11:
    neg w11, w10
    mov w12, w10
    lsr x11, x9, x11
    cmp x11, #0
    csel x11, x12, xzr, eq
    lsr w12, w10, #1
    csel w13, w10, wzr, eq
    lsl x9, x9, x11
    cmp w10, #1
    add w8, w13, w8
    mov w10, w12
    b.hi .l852_11
    cmp x9, #0
    cinc w8, w8, eq
    add w8, w8, #64
.l852_9:
    cmp w8, #64
    b.lt .l852_12
    lsl x21, x19, x8
    mov x19, xzr
    b .l852_10
.l852_12:
    lsr x9, x19, #1
    mov w10, w8
    mvn w11, w8
    lsl x10, x21, x10
    lsl x19, x19, x8
    lsr x9, x9, x11
    orr x21, x10, x9
.l852_10:
    mov w9, #16
    sub w23, w9, w8
.l852_5:
    cmp x19, #0
    cset w8, ne
    orr x22, x21, x8
    bl __lasm_rounding
    mov w19, w0
    cbz w0, .l852_13
    cmp w19, #3
    b.ne .l852_14
    mov w19, #-1
.l852_13:
    cbz x22, .l852_15
.l852_16:
    mov w8, #-15360
    add w8, w23, w8
    cbz w8, .l852_17
    mov w9, #17407
    cmp w23, w9
    b.ge .l852_18
    mov w9, #15360
    cmp w23, w9
    b.le .l852_19
    lsr x9, x21, #11
    mov w0, #16
    add x8, x9, x8, lsl #52
    mov x9, #-4503599627370496
    add x8, x8, x9
    b .l852_20
.l852_14:
    cmp x20, #0
    cset w8, lt
    cmp w19, #1
    cset w9, eq
    eor w8, w8, w9
    cmp w8, #0
    mov w8, #-1
    cneg w19, w8, eq
    cbnz x22, .l852_16
.l852_15:
    mov x21, xzr
    b .l852_2
.l852_17:
    mov w8, #15360
    mov w9, #16
    cmp w23, w8
    mov x8, #-2048
    ccmp x21, x8, #2, gt
    mov w8, #24
    csel w0, w9, w8, lo
.l852_21:
    mov w8, #-15297
    mov w9, #15361
    add w8, w23, w8
    sub w9, w9, w23
    lsl x8, x22, x8
    lsr x9, x22, x9
    cmp x8, #0
    cset w8, ne
    orr x22, x9, x8
.l852_22:
    lsr x8, x22, #11
.l852_20:
    and x9, x22, #0x7ff
    cbz w19, .l852_23
    cmp w19, #0
    ccmp x9, #0, #4, gt
    cset w10, ne
    b .l852_24
.l852_23:
    cmp x9, #1024
    b.ls .l852_25
    mov w10, #1
    b .l852_24
.l852_19:
    mov w8, #15298
    mov w0, #24
    cmp w23, w8
    b.ge .l852_21
    mov w22, #1
    b .l852_22
.l852_25:
    cset w10, eq
    and w10, w10, w8
.l852_24:
    add x21, x8, w10, uxtw
    mov x8, #9218868437227405312
    cmp x21, x8
    b.ne .l852_26
.l852_18:
    mov w0, #20
    bl __lasm_flag
    lsr w8, w19, #31
    mov x9, #9218868437227405312
    sub x21, x9, x8
    b .l852_2
.l852_26:
    cbz x9, .l852_2
    bl __lasm_flag
.l852_2:
    and x8, x20, #0x8000000000000000
    ldp x20, x19, [sp, #48]
    orr x8, x21, x8
    ldp x22, x21, [sp, #32]
    ldp x30, x23, [sp, #16]
    fmov d0, x8
    add sp, sp, #64
    ret

__trunctfsf2:
    sub sp, sp, #64
    str q0, [sp]
    mov x8, #9223090561878065152
    stp x20, x19, [sp, #48]
    ldp x19, x20, [sp]
    stp x22, x21, [sp, #32]
    stp x30, x23, [sp, #16]
    and x9, x20, #0x7fffffffffffffff
    cmp x19, #0
    cset w10, ne
    cmp x9, x8
    csel w8, wzr, w10, ne
    csinc w21, w8, wzr, ls
    tbnz x20, #47, .l853_0
    cbz w21, .l853_0
    mov w0, #1
    bl __lasm_flag
.l853_0:
    cbz w21, .l853_1
    mov w21, #2143289344
    bfxil x21, x20, #25, #22
    b .l853_2
.l853_1:
    mov x8, #9223090561878065152
    bics xzr, x8, x20
    b.ne .l853_3
    mov w21, #2139095040
    b .l853_2
.l853_3:
    ubfx x23, x20, #48, #15
    cbz w23, .l853_4
    extr x8, x20, x19, #49
    lsl x19, x19, #15
    orr x21, x8, #0x8000000000000000
    b .l853_5
.l853_4:
    and x21, x20, #0xffffffffffff
    orr x8, x21, x19
    cbz x8, .l853_6
    mov w8, wzr
    mov w10, #32
    cbz x21, .l853_7
    mov x9, x21
.l853_8:
    neg w11, w10
    mov w12, w10
    lsr x11, x9, x11
    cmp x11, #0
    csel x11, x12, xzr, eq
    lsr w12, w10, #1
    csel w13, w10, wzr, eq
    lsl x9, x9, x11
    cmp w10, #2
    add w8, w13, w8
    mov w10, w12
    b.hs .l853_8
    cmp x9, #0
    cinc w8, w8, eq
    cbnz w8, .l853_9
    b .l853_10
.l853_6:
    mov w23, wzr
    b .l853_5
.l853_7:
    mov x9, x19
.l853_11:
    neg w11, w10
    mov w12, w10
    lsr x11, x9, x11
    cmp x11, #0
    csel x11, x12, xzr, eq
    lsr w12, w10, #1
    csel w13, w10, wzr, eq
    lsl x9, x9, x11
    cmp w10, #1
    add w8, w13, w8
    mov w10, w12
    b.hi .l853_11
    cmp x9, #0
    cinc w8, w8, eq
    add w8, w8, #64
.l853_9:
    cmp w8, #64
    b.lt .l853_12
    lsl x21, x19, x8
    mov x19, xzr
    b .l853_10
.l853_12:
    lsr x9, x19, #1
    mov w10, w8
    mvn w11, w8
    lsl x10, x21, x10
    lsl x19, x19, x8
    lsr x9, x9, x11
    orr x21, x10, x9
.l853_10:
    mov w9, #16
    sub w23, w9, w8
.l853_5:
    cmp x19, #0
    cset w8, ne
    orr x22, x21, x8
    bl __lasm_rounding
    mov w19, w0
    cbz w0, .l853_13
    cmp w19, #3
    b.ne .l853_14
    mov w19, #-1
.l853_13:
    cbz x22, .l853_15
.l853_16:
    mov w8, #-16256
    add w8, w23, w8
    cbz w8, .l853_17
    mov w9, #16511
    cmp w23, w9
    b.ge .l853_18
    mov w9, #16256
    cmp w23, w9
    b.le .l853_19
    lsr x9, x21, #40
    mov w0, #16
    add x8, x9, x8, lsl #23
    sub x8, x8, #2048, lsl #12
    b .l853_20
.l853_14:
    cmp x20, #0
    cset w8, lt
    cmp w19, #1
    cset w9, eq
    eor w8, w8, w9
    cmp w8, #0
    mov w8, #-1
    cneg w19, w8, eq
    cbnz x22, .l853_16
.l853_15:
    mov x21, xzr
    b .l853_2
.l853_17:
    mov w8, #16256
    mov w9, #16
    cmp w23, w8
    mov x8, #-1099511627776
    ccmp x21, x8, #2, gt
    mov w8, #24
    csel w0, w9, w8, lo
.l853_21:
    mov w8, #-16193
    mov w9, #16257
    add w8, w23, w8
    sub w9, w9, w23
    lsl x8, x22, x8
    lsr x9, x22, x9
    cmp x8, #0
    cset w8, ne
    orr x22, x9, x8
.l853_22:
    lsr x8, x22, #40
.l853_20:
    and x9, x22, #0xffffffffff
    cbz w19, .l853_23
    cmp w19, #0
    ccmp x9, #0, #4, gt
    cset w10, ne
    b .l853_24
.l853_23:
    mov x10, #549755813888
    cmp x9, x10
    b.ls .l853_25
    mov w10, #1
    b .l853_24
.l853_19:
    mov w8, #16194
    mov w0, #24
    cmp w23, w8
    b.ge .l853_21
    mov w22, #1
    b .l853_22
.l853_25:
    cset w10, eq
    and w10, w10, w8
.l853_24:
    add x21, x8, w10, uxtw
    mov w8, #2139095040
    cmp x21, x8
    b.ne .l853_26
.l853_18:
    mov w0, #20
    bl __lasm_flag
    mov w8, #2139095040
    add w21, w8, w19, asr #31
    b .l853_2
.l853_26:
    cbz x9, .l853_2
    bl __lasm_flag
.l853_2:
    lsr x8, x20, #32
    ldp x20, x19, [sp, #48]
    ldp x30, x23, [sp, #16]
    and w8, w8, #0x80000000
    orr w8, w8, w21
    ldp x22, x21, [sp, #32]
    fmov s0, w8
    add sp, sp, #64
    ret

__floatunditf:
    cbz x0, .l854_0
    mov w8, wzr
    mov w10, #32
    mov x9, x0
.l854_1:
    neg w11, w10
    mov w12, w10
    lsr x11, x9, x11
    cmp x11, #0
    csel x11, x12, xzr, eq
    lsr w12, w10, #1
    csel w13, w10, wzr, eq
    lsl x9, x9, x11
    cmp w10, #1
    add w8, w13, w8
    mov w10, w12
    b.hi .l854_1
    cmp x9, #0
    mov w10, #16446
    cinc w8, w8, eq
    add w9, w8, #64
    lsl x11, x0, x8
    lsl x12, x0, x8
    cmp w9, #63
    sub w1, w10, w8
    mov x0, xzr
    csel x2, x11, xzr, gt
    csel x3, xzr, x12, gt
    b __lasm_quad_pack
.l854_0:
    adrp x8, .l854_2
    ldr q0, [x8, :lo12:.l854_2]
    ret
    .section .rodata
    .balign 16
.l854_2:
    .xword 0x0000000000000000, 0x0000000000000000
    .balign 4

__floatditf:
    cmp x0, #0
    cneg x8, x0, mi
    cbz x0, .l855_0
    mov w9, wzr
    mov w11, #32
    mov x10, x8
.l855_1:
    neg w12, w11
    mov w13, w11
    lsr x12, x10, x12
    cmp x12, #0
    csel x12, x13, xzr, eq
    lsr w13, w11, #1
    csel w14, w11, wzr, eq
    lsl x10, x10, x12
    cmp w11, #1
    add w9, w14, w9
    mov w11, w13
    b.hi .l855_1
    cmp x10, #0
    mov w11, #16446
    and x0, x0, #0x8000000000000000
    cinc w9, w9, eq
    add w10, w9, #64
    lsl x12, x8, x9
    lsl x8, x8, x9
    cmp w10, #63
    sub w1, w11, w9
    csel x2, x12, xzr, gt
    csel x3, xzr, x8, gt
    b __lasm_quad_pack
.l855_0:
    adrp x8, .l855_2
    ldr q0, [x8, :lo12:.l855_2]
    ret
    .section .rodata
    .balign 16
.l855_2:
    .xword 0x0000000000000000, 0x0000000000000000
    .balign 4

__floatunsitf:
    cbz w0, .l856_0
    mov w8, w0
    mov w9, wzr
    mov w11, #32
    mov x10, x8
.l856_1:
    neg w12, w11
    mov w13, w11
    lsr x12, x10, x12
    cmp x12, #0
    csel x12, x13, xzr, eq
    lsr w13, w11, #1
    csel w14, w11, wzr, eq
    lsl x10, x10, x12
    cmp w11, #1
    add w9, w14, w9
    mov w11, w13
    b.hi .l856_1
    cmp x10, #0
    mov w11, #16446
    mov x0, xzr
    cinc w9, w9, eq
    add w10, w9, #64
    lsl x12, x8, x9
    lsl x8, x8, x9
    cmp w10, #63
    sub w1, w11, w9
    csel x2, x12, xzr, gt
    csel x3, xzr, x8, gt
    b __lasm_quad_pack
.l856_0:
    adrp x8, .l856_2
    ldr q0, [x8, :lo12:.l856_2]
    ret
    .section .rodata
    .balign 16
.l856_2:
    .xword 0x0000000000000000, 0x0000000000000000
    .balign 4

__floatsitf:
    cmp w0, #0
    cneg w8, w0, mi
    cbz w0, .l857_0
    and w10, w0, #0x80000000
    mov w9, wzr
    mov w11, #32
    lsl x0, x10, #32
    mov x10, x8
.l857_1:
    neg w12, w11
    mov w13, w11
    lsr x12, x10, x12
    cmp x12, #0
    csel x12, x13, xzr, eq
    lsr w13, w11, #1
    csel w14, w11, wzr, eq
    lsl x10, x10, x12
    cmp w11, #1
    add w9, w14, w9
    mov w11, w13
    b.hi .l857_1
    cmp x10, #0
    mov w11, #16446
    cinc w9, w9, eq
    add w10, w9, #64
    lsl x12, x8, x9
    lsl x8, x8, x9
    cmp w10, #63
    sub w1, w11, w9
    csel x2, x12, xzr, gt
    csel x3, xzr, x8, gt
    b __lasm_quad_pack
.l857_0:
    adrp x8, .l857_2
    ldr q0, [x8, :lo12:.l857_2]
    ret
    .section .rodata
    .balign 16
.l857_2:
    .xword 0x0000000000000000, 0x0000000000000000
    .balign 4

__fixtfsi:
    sub sp, sp, #48
    str q0, [sp]
    stp x20, x19, [sp, #32]
    ldp x8, x19, [sp]
    str x30, [sp, #16]
    ubfx x10, x19, #48, #15
    cbz w10, .l858_0
    extr x9, x19, x8, #49
    lsl x8, x8, #15
    orr x9, x9, #0x8000000000000000
    b .l858_1
.l858_0:
    and x9, x19, #0xffffffffffff
    orr x10, x9, x8
    cbz x10, .l858_2
    mov w10, wzr
    mov w12, #32
    cbz x9, .l858_3
    mov x11, x9
.l858_4:
    neg w13, w12
    mov w14, w12
    lsr x13, x11, x13
    cmp x13, #0
    csel x13, x14, xzr, eq
    lsr w14, w12, #1
    csel w15, w12, wzr, eq
    lsl x11, x11, x13
    cmp w12, #2
    add w10, w15, w10
    mov w12, w14
    b.hs .l858_4
    cmp x11, #0
    cinc w10, w10, eq
    cbnz w10, .l858_5
    b .l858_6
.l858_3:
    mov x11, x8
.l858_7:
    neg w13, w12
    mov w14, w12
    lsr x13, x11, x13
    cmp x13, #0
    csel x13, x14, xzr, eq
    lsr w14, w12, #1
    csel w15, w12, wzr, eq
    lsl x11, x11, x13
    cmp w12, #1
    add w10, w15, w10
    mov w12, w14
    b.hi .l858_7
    cmp x11, #0
    cinc w10, w10, eq
    add w10, w10, #64
.l858_5:
    cmp w10, #64
    b.lt .l858_8
    lsl x9, x8, x10
    mov x8, xzr
    b .l858_6
.l858_8:
    lsr x11, x8, #1
    mov w12, w10
    mvn w13, w10
    lsl x9, x9, x12
    lsl x8, x8, x10
    lsr x11, x11, x13
    orr x9, x9, x11
.l858_6:
    mov w11, #16
    sub w10, w11, w10
.l858_1:
    mov w11, #16382
    cmp w10, w11
    b.gt .l858_9
.l858_2:
    cbz x9, .l858_10
    mov w0, #16
    bl __lasm_flag
.l858_10:
    mov x0, xzr
    b .l858_11
.l858_9:
    mov w12, #16446
    mov w11, #-16383
    sub w12, w12, w10
    add w11, w10, w11
    lsr x20, x9, x12
    cmp w11, #31
    b.hs .l858_12
    lsl x9, x9, #1
    lsl x9, x9, x11
    orr x8, x9, x8
    cbz x8, .l858_13
    mov w0, #16
    bl __lasm_flag
.l858_13:
    tst x19, #0x8000000000000000
    cneg x0, x20, ne
    b .l858_11
.l858_12:
    mov w0, #1
    tbz x19, #63, .l858_14
    mov w12, #16414
    cmp w10, w12
    b.ne .l858_14
    mov w10, #-2147483648
    cmp x20, x10
    b.ne .l858_14
    lsl x9, x9, #1
    lsl x9, x9, x11
    orr x8, x9, x8
    cbz x8, .l858_15
    mov w0, #16
.l858_14:
    bl __lasm_flag
.l858_15:
    tst x19, #0x8000000000000000
    mov w8, #2147483647
    cinc x0, x8, ne
.l858_11:
    ldp x20, x19, [sp, #32]
    ldr x30, [sp, #16]
    add sp, sp, #48
    ret

__fixtfdi:
    sub sp, sp, #48
    str q0, [sp]
    stp x20, x19, [sp, #32]
    ldp x8, x19, [sp]
    str x30, [sp, #16]
    ubfx x10, x19, #48, #15
    cbz w10, .l859_0
    extr x9, x19, x8, #49
    lsl x8, x8, #15
    orr x9, x9, #0x8000000000000000
    b .l859_1
.l859_0:
    and x9, x19, #0xffffffffffff
    orr x10, x9, x8
    cbz x10, .l859_2
    mov w10, wzr
    mov w12, #32
    cbz x9, .l859_3
    mov x11, x9
.l859_4:
    neg w13, w12
    mov w14, w12
    lsr x13, x11, x13
    cmp x13, #0
    csel x13, x14, xzr, eq
    lsr w14, w12, #1
    csel w15, w12, wzr, eq
    lsl x11, x11, x13
    cmp w12, #2
    add w10, w15, w10
    mov w12, w14
    b.hs .l859_4
    cmp x11, #0
    cinc w10, w10, eq
    cbnz w10, .l859_5
    b .l859_6
.l859_3:
    mov x11, x8
.l859_7:
    neg w13, w12
    mov w14, w12
    lsr x13, x11, x13
    cmp x13, #0
    csel x13, x14, xzr, eq
    lsr w14, w12, #1
    csel w15, w12, wzr, eq
    lsl x11, x11, x13
    cmp w12, #1
    add w10, w15, w10
    mov w12, w14
    b.hi .l859_7
    cmp x11, #0
    cinc w10, w10, eq
    add w10, w10, #64
.l859_5:
    cmp w10, #64
    b.lt .l859_8
    lsl x9, x8, x10
    mov x8, xzr
    b .l859_6
.l859_8:
    lsr x11, x8, #1
    mov w12, w10
    mvn w13, w10
    lsl x9, x9, x12
    lsl x8, x8, x10
    lsr x11, x11, x13
    orr x9, x9, x11
.l859_6:
    mov w11, #16
    sub w10, w11, w10
.l859_1:
    mov w11, #16382
    cmp w10, w11
    b.gt .l859_9
.l859_2:
    cbz x9, .l859_10
    mov w0, #16
    bl __lasm_flag
.l859_10:
    mov x0, xzr
    b .l859_11
.l859_9:
    mov w12, #16446
    mov w11, #-16383
    sub w12, w12, w10
    add w11, w10, w11
    lsr x20, x9, x12
    cmp w11, #63
    b.hs .l859_12
    lsl x9, x9, #1
    lsl x9, x9, x11
    orr x8, x9, x8
    cbz x8, .l859_13
    mov w0, #16
    bl __lasm_flag
.l859_13:
    tst x19, #0x8000000000000000
    cneg x0, x20, ne
    b .l859_11
.l859_12:
    mov w0, #1
    tbz x19, #63, .l859_14
    mov w12, #16446
    cmp w10, w12
    b.ne .l859_14
    mov x10, #-9223372036854775808
    cmp x20, x10
    b.ne .l859_14
    lsl x9, x9, #1
    lsl x9, x9, x11
    orr x8, x9, x8
    cbz x8, .l859_15
    mov w0, #16
.l859_14:
    bl __lasm_flag
.l859_15:
    tst x19, #0x8000000000000000
    mov x8, #9223372036854775807
    cinv x0, x8, ne
.l859_11:
    ldp x20, x19, [sp, #32]
    ldr x30, [sp, #16]
    add sp, sp, #48
    ret

__fixunstfsi:
    sub sp, sp, #48
    str q0, [sp]
    stp x20, x19, [sp, #32]
    ldp x8, x20, [sp]
    str x30, [sp, #16]
    ubfx x10, x20, #48, #15
    cbz w10, .l860_0
    extr x9, x20, x8, #49
    lsl x8, x8, #15
    orr x9, x9, #0x8000000000000000
    b .l860_1
.l860_0:
    and x9, x20, #0xffffffffffff
    orr x10, x9, x8
    cbz x10, .l860_2
    mov w10, wzr
    mov w12, #32
    cbz x9, .l860_3
    mov x11, x9
.l860_4:
    neg w13, w12
    mov w14, w12
    lsr x13, x11, x13
    cmp x13, #0
    csel x13, x14, xzr, eq
    lsr w14, w12, #1
    csel w15, w12, wzr, eq
    lsl x11, x11, x13
    cmp w12, #2
    add w10, w15, w10
    mov w12, w14
    b.hs .l860_4
    cmp x11, #0
    cinc w10, w10, eq
    cbnz w10, .l860_5
    b .l860_6
.l860_3:
    mov x11, x8
.l860_7:
    neg w13, w12
    mov w14, w12
    lsr x13, x11, x13
    cmp x13, #0
    csel x13, x14, xzr, eq
    lsr w14, w12, #1
    csel w15, w12, wzr, eq
    lsl x11, x11, x13
    cmp w12, #1
    add w10, w15, w10
    mov w12, w14
    b.hi .l860_7
    cmp x11, #0
    cinc w10, w10, eq
    add w10, w10, #64
.l860_5:
    cmp w10, #64
    b.lt .l860_8
    lsl x9, x8, x10
    mov x8, xzr
    b .l860_6
.l860_8:
    lsr x11, x8, #1
    mov w12, w10
    mvn w13, w10
    lsl x9, x9, x12
    lsl x8, x8, x10
    lsr x11, x11, x13
    orr x9, x9, x11
.l860_6:
    mov w11, #16
    sub w10, w11, w10
.l860_1:
    mov w11, #16382
    cmp w10, w11
    b.gt .l860_9
.l860_2:
    cbz x9, .l860_10
    mov w0, #16
    bl __lasm_flag
.l860_10:
    mov x19, xzr
    b .l860_11
.l860_9:
    mov w11, #16446
    mov w12, #16447
    sub w11, w11, w10
    cmp w10, w12
    lsr x11, x9, x11
    csel x19, x11, xzr, lo
    tbnz x20, #63, .l860_12
    mov w11, #-16383
    add w10, w10, w11
    cmp w10, #32
    b.hs .l860_12
    lsl x9, x9, #1
    lsl x9, x9, x10
    orr x8, x9, x8
    cbz x8, .l860_11
    mov w0, #16
    bl __lasm_flag
    b .l860_11
.l860_12:
    mov w0, #1
    bl __lasm_flag
    asr x8, x20, #63
    mvn w19, w8
.l860_11:
    mov w0, w19
    ldp x20, x19, [sp, #32]
    ldr x30, [sp, #16]
    add sp, sp, #48
    ret

__fixunstfdi:
    sub sp, sp, #48
    str q0, [sp]
    stp x20, x19, [sp, #32]
    ldp x8, x20, [sp]
    str x30, [sp, #16]
    ubfx x10, x20, #48, #15
    cbz w10, .l861_0
    extr x9, x20, x8, #49
    lsl x8, x8, #15
    orr x9, x9, #0x8000000000000000
    b .l861_1
.l861_0:
    and x9, x20, #0xffffffffffff
    orr x10, x9, x8
    cbz x10, .l861_2
    mov w10, wzr
    mov w12, #32
    cbz x9, .l861_3
    mov x11, x9
.l861_4:
    neg w13, w12
    mov w14, w12
    lsr x13, x11, x13
    cmp x13, #0
    csel x13, x14, xzr, eq
    lsr w14, w12, #1
    csel w15, w12, wzr, eq
    lsl x11, x11, x13
    cmp w12, #2
    add w10, w15, w10
    mov w12, w14
    b.hs .l861_4
    cmp x11, #0
    cinc w10, w10, eq
    cbnz w10, .l861_5
    b .l861_6
.l861_3:
    mov x11, x8
.l861_7:
    neg w13, w12
    mov w14, w12
    lsr x13, x11, x13
    cmp x13, #0
    csel x13, x14, xzr, eq
    lsr w14, w12, #1
    csel w15, w12, wzr, eq
    lsl x11, x11, x13
    cmp w12, #1
    add w10, w15, w10
    mov w12, w14
    b.hi .l861_7
    cmp x11, #0
    cinc w10, w10, eq
    add w10, w10, #64
.l861_5:
    cmp w10, #64
    b.lt .l861_8
    lsl x9, x8, x10
    mov x8, xzr
    b .l861_6
.l861_8:
    lsr x11, x8, #1
    mov w12, w10
    mvn w13, w10
    lsl x9, x9, x12
    lsl x8, x8, x10
    lsr x11, x11, x13
    orr x9, x9, x11
.l861_6:
    mov w11, #16
    sub w10, w11, w10
.l861_1:
    mov w11, #16382
    cmp w10, w11
    b.gt .l861_9
.l861_2:
    cbz x9, .l861_10
    mov w0, #16
    bl __lasm_flag
.l861_10:
    mov x19, xzr
    b .l861_11
.l861_9:
    mov w11, #16446
    mov w12, #16447
    sub w11, w11, w10
    cmp w10, w12
    lsr x11, x9, x11
    csel x19, x11, xzr, lo
    tbnz x20, #63, .l861_12
    mov w11, #-16383
    add w10, w10, w11
    cmp w10, #64
    b.hs .l861_12
    lsl x9, x9, #1
    lsl x9, x9, x10
    orr x8, x9, x8
    cbz x8, .l861_11
    mov w0, #16
    bl __lasm_flag
    b .l861_11
.l861_12:
    mov w0, #1
    bl __lasm_flag
    mov x8, #-1
    eor x19, x8, x20, asr #63
.l861_11:
    mov x0, x19
    ldp x20, x19, [sp, #32]
    ldr x30, [sp, #16]
    add sp, sp, #48
    ret

__floatuntitf:
    orr x8, x1, x0
    cbz x8, .l862_0
    mov x2, x1
    mov x3, x0
    mov w8, wzr
    mov w10, #32
    cbz x1, .l862_1
    mov x9, x2
.l862_2:
    neg w11, w10
    mov w12, w10
    lsr x11, x9, x11
    cmp x11, #0
    csel x11, x12, xzr, eq
    lsr w12, w10, #1
    csel w13, w10, wzr, eq
    lsl x9, x9, x11
    cmp w10, #2
    add w8, w13, w8
    mov w10, w12
    b.hs .l862_2
    cmp x9, #0
    cinc w8, w8, eq
    cbnz w8, .l862_3
    mov w1, #16510
    b .l862_4
.l862_0:
    adrp x8, .l862_5
    ldr q0, [x8, :lo12:.l862_5]
    ret
.l862_1:
    mov x9, x3
.l862_6:
    neg w11, w10
    mov w12, w10
    lsr x11, x9, x11
    cmp x11, #0
    csel x11, x12, xzr, eq
    lsr w12, w10, #1
    csel w13, w10, wzr, eq
    lsl x9, x9, x11
    cmp w10, #1
    add w8, w13, w8
    mov w10, w12
    b.hi .l862_6
    cmp x9, #0
    cinc w8, w8, eq
    add w8, w8, #64
.l862_3:
    mov w9, #16510
    cmp w8, #64
    sub w1, w9, w8
    b.lt .l862_7
    lsl x2, x3, x8
    mov x3, xzr
    b .l862_4
.l862_7:
    lsr x9, x3, #1
    mov w10, w8
    mvn w11, w8
    lsl x10, x2, x10
    lsl x3, x3, x8
    lsr x9, x9, x11
    orr x2, x10, x9
.l862_4:
    mov x0, xzr
    b __lasm_quad_pack
    .section .rodata
    .balign 16
.l862_5:
    .xword 0x0000000000000000, 0x0000000000000000
    .balign 4

__floattitf:
    eor x8, x0, x1, asr #63
    cmp xzr, x0
    and x0, x1, #0x8000000000000000
    ngc x9, x1
    cmp x1, #0
    sub x3, x8, x1, asr #63
    csel x2, x9, x1, lt
    orr x8, x2, x3
    cbz x8, .l863_0
    mov w8, wzr
    mov w10, #32
    cbz x2, .l863_1
    mov x9, x2
.l863_2:
    neg w11, w10
    mov w12, w10
    lsr x11, x9, x11
    cmp x11, #0
    csel x11, x12, xzr, eq
    lsr w12, w10, #1
    csel w13, w10, wzr, eq
    lsl x9, x9, x11
    cmp w10, #2
    add w8, w13, w8
    mov w10, w12
    b.hs .l863_2
    cmp x9, #0
    cinc w8, w8, eq
    cbnz w8, .l863_3
    mov w1, #16510
    b __lasm_quad_pack
.l863_0:
    stp xzr, x0, [sp, #-16]!
    ldr q0, [sp], #16
    ret
.l863_1:
    mov x9, x3
.l863_4:
    neg w11, w10
    mov w12, w10
    lsr x11, x9, x11
    cmp x11, #0
    csel x11, x12, xzr, eq
    lsr w12, w10, #1
    csel w13, w10, wzr, eq
    lsl x9, x9, x11
    cmp w10, #1
    add w8, w13, w8
    mov w10, w12
    b.hi .l863_4
    cmp x9, #0
    cinc w8, w8, eq
    add w8, w8, #64
.l863_3:
    mov w9, #16510
    cmp w8, #64
    sub w1, w9, w8
    b.lt .l863_5
    lsl x2, x3, x8
    mov x3, xzr
    b __lasm_quad_pack
.l863_5:
    lsr x9, x3, #1
    mov w10, w8
    mvn w11, w8
    lsl x10, x2, x10
    lsl x3, x3, x8
    lsr x9, x9, x11
    orr x2, x10, x9
    b __lasm_quad_pack

__fixtfti:
    sub sp, sp, #64
    str q0, [sp]
    stp x20, x19, [sp, #48]
    ldp x20, x19, [sp]
    stp x22, x21, [sp, #32]
    str x30, [sp, #16]
    ubfx x22, x19, #48, #15
    cbz w22, .l864_0
    extr x8, x19, x20, #49
    lsl x20, x20, #15
    orr x21, x8, #0x8000000000000000
    b .l864_1
.l864_0:
    and x21, x19, #0xffffffffffff
    orr x8, x21, x20
    cbz x8, .l864_2
    mov w8, wzr
    mov w10, #32
    cbz x21, .l864_3
    mov x9, x21
.l864_4:
    neg w11, w10
    mov w12, w10
    lsr x11, x9, x11
    cmp x11, #0
    csel x11, x12, xzr, eq
    lsr w12, w10, #1
    csel w13, w10, wzr, eq
    lsl x9, x9, x11
    cmp w10, #2
    add w8, w13, w8
    mov w10, w12
    b.hs .l864_4
    cmp x9, #0
    cinc w8, w8, eq
    cbnz w8, .l864_5
    b .l864_6
.l864_3:
    mov x9, x20
.l864_7:
    neg w11, w10
    mov w12, w10
    lsr x11, x9, x11
    cmp x11, #0
    csel x11, x12, xzr, eq
    lsr w12, w10, #1
    csel w13, w10, wzr, eq
    lsl x9, x9, x11
    cmp w10, #1
    add w8, w13, w8
    mov w10, w12
    b.hi .l864_7
    cmp x9, #0
    cinc w8, w8, eq
    add w8, w8, #64
.l864_5:
    cmp w8, #64
    b.lt .l864_8
    lsl x21, x20, x8
    mov x20, xzr
    b .l864_6
.l864_8:
    lsr x9, x20, #1
    mov w10, w8
    mvn w11, w8
    lsl x10, x21, x10
    lsl x20, x20, x8
    lsr x9, x9, x11
    orr x21, x10, x9
.l864_6:
    mov w9, #16
    sub w22, w9, w8
.l864_1:
    mov w8, #16382
    cmp w22, w8
    b.gt .l864_9
.l864_2:
    cbz x21, .l864_10
    mov w0, #16
    bl __lasm_flag
.l864_10:
    mov x0, xzr
    mov x1, xzr
    b .l864_11
.l864_9:
    mov w8, #-16383
    add w8, w22, w8
    cmp w8, #127
    b.hs .l864_12
    extr x9, x21, x20, #63
    ubfx x10, x20, #0, #63
    lsl x11, x20, #1
    mvn w12, w8
    tst x8, #0x40
    lsr x10, x10, x12
    lsl x9, x9, x8
    lsl x11, x11, x8
    orr x9, x9, x10
    csel x8, x11, x9, ne
    csel x9, xzr, x11, ne
    orr x8, x8, x9
    cbz x8, .l864_13
    mov w0, #16
    bl __lasm_flag
.l864_13:
    mov w8, #16510
    lsl x9, x21, #1
    sub w8, w8, w22
    mvn w10, w8
    lsr x11, x20, x8
    tst x8, #0x40
    lsl x9, x9, x10
    lsr x10, x21, x8
    orr x8, x9, x11
    csel x9, xzr, x10, ne
    csel x8, x10, x8, ne
    negs x10, x8
    ngc x11, x9
    tst x19, #0x8000000000000000
    csel x0, x8, x10, eq
    csel x1, x9, x11, eq
    b .l864_11
.l864_12:
    tbz x19, #63, .l864_14
    cmp w8, #127
    b.ne .l864_14
    eor x8, x21, #0x8000000000000000
    orr x8, x20, x8
    cbz x8, .l864_15
.l864_14:
    mov w0, #1
    bl __lasm_flag
.l864_15:
    tst x19, #0x8000000000000000
    mov x8, #9223372036854775807
    cinv x1, x8, ne
    csetm x0, eq
.l864_11:
    ldp x20, x19, [sp, #48]
    ldr x30, [sp, #16]
    ldp x22, x21, [sp, #32]
    add sp, sp, #64
    ret

__fixunstfti:
    sub sp, sp, #64
    str q0, [sp]
    stp x22, x21, [sp, #32]
    stp x20, x19, [sp, #48]
    ldp x19, x21, [sp]
    str x30, [sp, #16]
    ubfx x22, x21, #48, #15
    cbz w22, .l865_0
    extr x8, x21, x19, #49
    lsl x19, x19, #15
    orr x20, x8, #0x8000000000000000
    b .l865_1
.l865_0:
    and x20, x21, #0xffffffffffff
    orr x8, x20, x19
    cbz x8, .l865_2
    mov w8, wzr
    mov w10, #32
    cbz x20, .l865_3
    mov x9, x20
.l865_4:
    neg w11, w10
    mov w12, w10
    lsr x11, x9, x11
    cmp x11, #0
    csel x11, x12, xzr, eq
    lsr w12, w10, #1
    csel w13, w10, wzr, eq
    lsl x9, x9, x11
    cmp w10, #2
    add w8, w13, w8
    mov w10, w12
    b.hs .l865_4
    cmp x9, #0
    cinc w8, w8, eq
    cbnz w8, .l865_5
    b .l865_6
.l865_3:
    mov x9, x19
.l865_7:
    neg w11, w10
    mov w12, w10
    lsr x11, x9, x11
    cmp x11, #0
    csel x11, x12, xzr, eq
    lsr w12, w10, #1
    csel w13, w10, wzr, eq
    lsl x9, x9, x11
    cmp w10, #1
    add w8, w13, w8
    mov w10, w12
    b.hi .l865_7
    cmp x9, #0
    cinc w8, w8, eq
    add w8, w8, #64
.l865_5:
    cmp w8, #64
    b.lt .l865_8
    lsl x20, x19, x8
    mov x19, xzr
    b .l865_6
.l865_8:
    lsr x9, x19, #1
    mov w10, w8
    mvn w11, w8
    lsl x10, x20, x10
    lsl x19, x19, x8
    lsr x9, x9, x11
    orr x20, x10, x9
.l865_6:
    mov w9, #16
    sub w22, w9, w8
.l865_1:
    mov w8, #16382
    cmp w22, w8
    b.gt .l865_9
.l865_2:
    cbz x20, .l865_10
    mov w0, #16
    bl __lasm_flag
.l865_10:
    mov x0, xzr
    mov x1, xzr
    b .l865_11
.l865_9:
    tbnz x21, #63, .l865_12
    mov w8, #-16383
    add w8, w22, w8
    cmp w8, #128
    b.hs .l865_12
    extr x9, x20, x19, #63
    ubfx x10, x19, #0, #63
    lsl x11, x19, #1
    mvn w12, w8
    tst x8, #0x40
    lsr x10, x10, x12
    lsl x9, x9, x8
    lsl x11, x11, x8
    orr x9, x9, x10
    csel x8, x11, x9, ne
    csel x9, xzr, x11, ne
    orr x8, x8, x9
    cbz x8, .l865_13
    mov w0, #16
    bl __lasm_flag
.l865_13:
    mov w8, #16510
    lsl x9, x20, #1
    sub w8, w8, w22
    mvn w10, w8
    lsr x11, x19, x8
    tst x8, #0x40
    lsl x9, x9, x10
    lsr x10, x20, x8
    orr x8, x9, x11
    csel x1, xzr, x10, ne
    csel x0, x10, x8, ne
    b .l865_11
.l865_12:
    mov w0, #1
    bl __lasm_flag
    mvn x8, x21
    asr x0, x8, #63
    mov x1, x0
.l865_11:
    ldp x20, x19, [sp, #48]
    ldr x30, [sp, #16]
    ldp x22, x21, [sp, #32]
    add sp, sp, #64
    ret

fabsl:
    str q0, [sp, #-16]!
    ldrb w8, [sp, #15]
    and w8, w8, #0x7f
    strb w8, [sp, #15]
    ldr q0, [sp], #16
    ret

copysignl:
    sub sp, sp, #48
    stp q1, q0, [sp, #16]
    ldp x8, x9, [sp, #32]
    ldr x10, [sp, #24]
    bfxil x10, x9, #0, #63
    stp x8, x10, [sp]
    ldr q0, [sp], #48
    ret

truncl:
    sub sp, sp, #96
    str q0, [sp, #48]
    mov x8, #9223090561878065152
    stp x20, x19, [sp, #80]
    ldp x20, x19, [sp, #48]
    str x30, [sp, #64]
    bics xzr, x8, x19
    b.ne .l868_0
    and x9, x19, #0x7fffffffffffffff
    cmp x20, #0
    cset w10, ne
    cmp x9, x8
    csel w8, wzr, w10, ne
    b.hi .l868_1
    cbz w8, .l868_2
.l868_1:
    tbnz x19, #47, .l868_3
    mov w0, #1
    bl __lasm_flag
.l868_3:
    orr x8, x19, #0x800000000000
    stp x20, x8, [sp]
    ldr q0, [sp]
    b .l868_2
.l868_0:
    ubfx x8, x19, #48, #15
    mov w9, #16494
    cmp w8, w9
    b.hi .l868_2
    mov w9, #16382
    cmp w8, w9
    b.hi .l868_4
    and x8, x19, #0x8000000000000000
    stp xzr, x8, [sp, #16]
    ldr q0, [sp, #16]
    b .l868_2
.l868_4:
    mov w9, #16431
    mov w10, #16495
    mov x11, #-1
    lsr w12, w8, #4
    sub w9, w9, w8
    sub w8, w10, w8
    lsl x9, x11, x9
    lsl x8, x11, x8
    cmp w12, #1027
    csinv x9, x9, xzr, lo
    csel x8, xzr, x8, lo
    and x9, x9, x19
    and x8, x8, x20
    stp x8, x9, [sp, #32]
    ldr q0, [sp, #32]
.l868_2:
    ldp x20, x19, [sp, #80]
    ldr x30, [sp, #64]
    add sp, sp, #96
    ret

ceill:
    sub sp, sp, #96
    str q0, [sp, #48]
    mov x8, #9223090561878065152
    stp x20, x19, [sp, #80]
    ldp x20, x19, [sp, #48]
    str x30, [sp, #64]
    bics xzr, x8, x19
    b.ne .l869_0
    and x9, x19, #0x7fffffffffffffff
    cmp x20, #0
    cset w10, ne
    cmp x9, x8
    csel w8, wzr, w10, ne
    b.hi .l869_1
    cbz w8, .l869_2
.l869_1:
    tbnz x19, #47, .l869_3
    mov w0, #1
    bl __lasm_flag
.l869_3:
    orr x8, x19, #0x800000000000
    stp x20, x8, [sp]
    ldr q0, [sp]
    b .l869_2
.l869_0:
    ubfx x9, x19, #48, #15
    mov w8, #16494
    cmp w9, w8
    b.hi .l869_2
    mov w8, #16382
    cmp w9, w8
    and x8, x19, #0x8000000000000000
    b.hi .l869_4
    orr x9, x20, x19, lsl #1
    cmp x8, #0
    mov x10, #4611404543450677248
    csel x10, x10, xzr, eq
    cmp x9, #0
    csel x9, xzr, x10, eq
    orr x8, x9, x8
    stp xzr, x8, [sp, #16]
    ldr q0, [sp, #16]
    b .l869_2
.l869_4:
    mov w11, #16495
    mov w10, #16431
    mov w12, #1
    sub w11, w11, w9
    lsr w13, w9, #4
    sub w9, w10, w9
    lsl x10, x12, x11
    mov x11, #-1
    cmp w13, #1027
    lsl x9, x11, x9
    csel x10, xzr, x10, lo
    csinv x9, xzr, x9, hs
    sub x11, x10, #1
    cmp x8, #0
    csel x8, x11, xzr, eq
    csel x11, x9, xzr, eq
    neg x10, x10
    adds x8, x8, x20
    adc x11, x11, x19
    and x8, x8, x10
    bic x9, x11, x9
    stp x8, x9, [sp, #32]
    ldr q0, [sp, #32]
.l869_2:
    ldp x20, x19, [sp, #80]
    ldr x30, [sp, #64]
    add sp, sp, #96
    ret

floorl:
    sub sp, sp, #96
    str q0, [sp, #48]
    mov x8, #9223090561878065152
    stp x20, x19, [sp, #80]
    ldp x20, x19, [sp, #48]
    str x30, [sp, #64]
    bics xzr, x8, x19
    b.ne .l870_0
    and x9, x19, #0x7fffffffffffffff
    cmp x20, #0
    cset w10, ne
    cmp x9, x8
    csel w8, wzr, w10, ne
    b.hi .l870_1
    cbz w8, .l870_2
.l870_1:
    tbnz x19, #47, .l870_3
    mov w0, #1
    bl __lasm_flag
.l870_3:
    orr x8, x19, #0x800000000000
    stp x20, x8, [sp]
    ldr q0, [sp]
    b .l870_2
.l870_0:
    ubfx x9, x19, #48, #15
    mov w8, #16494
    cmp w9, w8
    b.hi .l870_2
    mov w8, #16382
    cmp w9, w8
    and x8, x19, #0x8000000000000000
    b.hi .l870_4
    orr x9, x20, x19, lsl #1
    asr x10, x19, #63
    and x10, x10, #0x3fff000000000000
    cmp x9, #0
    csel x9, xzr, x10, eq
    orr x8, x9, x8
    stp xzr, x8, [sp, #16]
    ldr q0, [sp, #16]
    b .l870_2
.l870_4:
    mov w11, #16495
    mov w10, #16431
    mov w12, #1
    sub w11, w11, w9
    lsr w13, w9, #4
    sub w9, w10, w9
    lsl x10, x12, x11
    mov x11, #-1
    cmp w13, #1027
    lsl x9, x11, x9
    csel x10, xzr, x10, lo
    csinv x9, xzr, x9, hs
    sub x11, x10, #1
    cmp x8, #0
    csel x8, xzr, x11, eq
    csel x11, xzr, x9, eq
    neg x10, x10
    adds x8, x8, x20
    adc x11, x11, x19
    and x8, x8, x10
    bic x9, x11, x9
    stp x8, x9, [sp, #32]
    ldr q0, [sp, #32]
.l870_2:
    ldp x20, x19, [sp, #80]
    ldr x30, [sp, #64]
    add sp, sp, #96
    ret

roundl:
    sub sp, sp, #96
    str q0, [sp, #48]
    mov x8, #9223090561878065152
    stp x20, x19, [sp, #80]
    ldp x20, x19, [sp, #48]
    str x30, [sp, #64]
    bics xzr, x8, x19
    b.ne .l871_0
    and x9, x19, #0x7fffffffffffffff
    cmp x20, #0
    cset w10, ne
    cmp x9, x8
    csel w8, wzr, w10, ne
    b.hi .l871_1
    cbz w8, .l871_2
.l871_1:
    tbnz x19, #47, .l871_3
    mov w0, #1
    bl __lasm_flag
.l871_3:
    orr x8, x19, #0x800000000000
    stp x20, x8, [sp]
    ldr q0, [sp]
    b .l871_2
.l871_0:
    ubfx x11, x19, #48, #15
    mov w8, #16494
    cmp w11, w8
    b.hi .l871_2
    mov w8, #16382
    cmp w11, w8
    b.hi .l871_4
    orr x8, x20, x19, lsl #1
    mov x9, #4611404543450677248
    csel x9, x9, xzr, eq
    cmp x8, #0
    and x8, x19, #0x8000000000000000
    csel x9, xzr, x9, eq
    orr x8, x9, x8
    stp xzr, x8, [sp, #16]
    ldr q0, [sp, #16]
    b .l871_2
.l871_4:
    mov w8, #16495
    mov x10, #-1
    mov w12, #16431
    sub w9, w8, w11
    lsr w8, w11, #4
    sub w13, w12, w11
    lsl x9, x10, x9
    mov w12, #16494
    lsl x10, x10, x13
    cmp w8, #1027
    csel x9, xzr, x9, lo
    cmp w11, w12
    b.ne .l871_5
    mov x11, xzr
    mov w12, #1
    b .l871_6
.l871_5:
    mov w13, #16430
    cmp w11, w13
    b.hi .l871_7
    sub w11, w13, w11
    mov w12, #1
    lsl x11, x12, x11
    mov x12, xzr
    b .l871_6
.l871_7:
    sub w11, w12, w11
    mov w12, #1
    lsl x12, x12, x11
    mov x11, xzr
.l871_6:
    adds x12, x12, x20
    adc x11, x11, x19
    cmp w8, #1027
    and x9, x12, x9
    csinv x8, x10, xzr, lo
    and x8, x11, x8
    stp x9, x8, [sp, #32]
    ldr q0, [sp, #32]
.l871_2:
    ldp x20, x19, [sp, #80]
    ldr x30, [sp, #64]
    add sp, sp, #96
    ret

sqrtl:
    sub sp, sp, #64
    str q0, [sp, #16]
    mov x8, #9223090561878065152
    stp x20, x19, [sp, #48]
    ldp x19, x20, [sp, #16]
    str x30, [sp, #32]
    and x9, x20, #0x7fffffffffffffff
    cmp x19, #0
    cset w10, ne
    cmp x9, x8
    csel w9, wzr, w10, ne
    ccmp w9, #0, #0, ls
    b.eq .l872_0
    tbnz x20, #47, .l872_1
    mov w0, #1
    bl __lasm_flag
.l872_1:
    orr x8, x20, #0x800000000000
    stp x19, x8, [sp]
    ldr q0, [sp]
.l872_2:
    ldp x20, x19, [sp, #48]
    ldr x30, [sp, #32]
    add sp, sp, #64
    ret
.l872_0:
    cmp x20, x8
    b.eq .l872_2
    orr x8, x19, x20, lsl #1
    cbz x8, .l872_2
    tbnz x20, #63, .l872_3
    lsr x9, x20, #48
    cbz w9, .l872_4
    extr x8, x20, x19, #49
    lsl x19, x19, #15
    orr x8, x8, #0x8000000000000000
    b .l872_5
.l872_3:
    mov w0, #1
    bl __lasm_flag
    adrp x8, .l872_6
    ldr q0, [x8, :lo12:.l872_6]
    b .l872_2
.l872_4:
    and x8, x20, #0xffffffffffff
    orr x9, x8, x19
    cbz x9, .l872_7
    mov w9, wzr
    mov w11, #32
    cbz x8, .l872_8
    mov x10, x8
.l872_9:
    neg w12, w11
    mov w13, w11
    lsr x12, x10, x12
    cmp x12, #0
    csel x12, x13, xzr, eq
    lsr w13, w11, #1
    csel w14, w11, wzr, eq
    lsl x10, x10, x12
    cmp w11, #2
    add w9, w14, w9
    mov w11, w13
    b.hs .l872_9
    cmp x10, #0
    cinc w9, w9, eq
    cbnz w9, .l872_10
    b .l872_11
.l872_7:
    mov w9, #-16383
    b .l872_12
.l872_8:
    mov x10, x19
.l872_13:
    neg w12, w11
    mov w13, w11
    lsr x12, x10, x12
    cmp x12, #0
    csel x12, x13, xzr, eq
    lsr w13, w11, #1
    csel w14, w11, wzr, eq
    lsl x10, x10, x12
    cmp w11, #1
    add w9, w14, w9
    mov w11, w13
    b.hi .l872_13
    cmp x10, #0
    cinc w9, w9, eq
    add w9, w9, #64
.l872_10:
    cmp w9, #64
    b.lt .l872_14
    lsl x8, x19, x9
    mov x19, xzr
    b .l872_11
.l872_14:
    lsr x10, x19, #1
    mov w11, w9
    mvn w12, w9
    lsl x8, x8, x11
    lsl x19, x19, x9
    lsr x10, x10, x12
    orr x8, x8, x10
.l872_11:
    mov w10, #16
    sub w9, w10, w9
.l872_5:
    mov w10, #-16383
    add w9, w9, w10
    tbnz w9, #0, .l872_12
    mov w10, #1
    lsl x11, x8, #1
    bic w10, w10, w9
    neg w12, w10
    mvn w13, w10
    lsr x14, x19, x10
    lsl x12, x19, x12
    lsl x11, x11, x13
    lsr x8, x8, x10
    cmp x12, #0
    orr x10, x11, x14
    cset w11, ne
    orr x19, x10, x11
.l872_12:
    mov x10, xzr
    mov x11, xzr
    mov x13, xzr
    mov x14, xzr
    mov w12, #115
.l872_15:
    extr x15, x14, x8, #62
    extr x13, x13, x14, #62
    extr x14, x10, x11, #62
    lsl x16, x11, #2
    extr x10, x10, x11, #63
    extr x8, x8, x19, #62
    cmp x15, x11, lsl #2
    lsl x11, x11, #1
    lsl x19, x19, #2
    cset w17, ls
    subs x14, x13, x14
    cset w18, lo
    csel w17, w17, w18, eq
    cmp x15, x16
    mvn x16, x16
    cset w18, ls
    add x16, x15, x16
    tst w17, #0x1
    sub x17, x14, x18
    orr x18, x11, #0x1
    csel x14, x15, x16, ne
    csel x13, x13, x17, ne
    csel x11, x11, x18, ne
    subs w12, w12, #1
    b.ne .l872_15
    orr x8, x13, x14
    ldp x20, x19, [sp, #48]
    cmp x8, #0
    mov w12, #16383
    ldr x30, [sp, #32]
    cset w8, ne
    extr x2, x10, x11, #51
    add w1, w12, w9, asr #1
    orr x3, x8, x11, lsl #13
    mov x0, xzr
    add sp, sp, #64
    b __lasm_quad_pack
    .section .rodata
    .balign 16
.l872_6:
    .xword 0x0000000000000000, 0x7fff800000000000
    .balign 4

__lasm_finish:
    str x30, [sp, #-32]!
    stp x20, x19, [sp, #16]
    adrp x19, __fini_array_start
    add x19, x19, :lo12:__fini_array_start
    adrp x8, __fini_array_end
    add x8, x8, :lo12:__fini_array_end
    cmp x8, x19
    b.eq .l873_0
    adrp x20, __fini_array_end
    add x20, x20, :lo12:__fini_array_end
.l873_1:
    ldr x8, [x20, #-8]!
    blr x8
    cmp x20, x19
    b.ne .l873_1
.l873_0:
    ldp x20, x19, [sp, #16]
    ldr x30, [sp], #32
    ret

__lasm_start:
    stp x30, x23, [sp, #-48]!
    stp x22, x21, [sp, #16]
    mov w21, w0
    adrp x0, __lasm_finish
    add x0, x0, :lo12:__lasm_finish
    stp x20, x19, [sp, #32]
    mov x19, x2
    mov x20, x1
    bl atexit
    adrp x22, __preinit_array_end
    add x22, x22, :lo12:__preinit_array_end
    adrp x8, __preinit_array_start
    add x8, x8, :lo12:__preinit_array_start
    cmp x8, x22
    b.eq .l874_0
    adrp x23, __preinit_array_start
    add x23, x23, :lo12:__preinit_array_start
.l874_1:
    ldr x8, [x23], #8
    mov w0, w21
    mov x1, x20
    mov x2, x19
    blr x8
    cmp x23, x22
    b.ne .l874_1
.l874_0:
    adrp x22, __init_array_end
    add x22, x22, :lo12:__init_array_end
    adrp x8, __init_array_start
    add x8, x8, :lo12:__init_array_start
    cmp x8, x22
    b.eq .l874_2
    adrp x23, __init_array_start
    add x23, x23, :lo12:__init_array_start
.l874_3:
    ldr x8, [x23], #8
    mov w0, w21
    mov x1, x20
    mov x2, x19
    blr x8
    cmp x23, x22
    b.ne .l874_3
.l874_2:
    mov w0, w21
    mov x1, x20
    mov x2, x19
    bl main
    bl exit

__cxa_atexit:
    str x30, [sp, #-48]!
    stp x22, x21, [sp, #16]
    adrp x22, __lasm_last_hooks
    ldr x21, [x22, :lo12:__lasm_last_hooks]
    stp x20, x19, [sp, #32]
    mov x19, x1
    mov x20, x0
    ldr w8, [x21, #8]
    cmp w8, #32
    b.ne .l875_0
    mov w0, #528
    bl malloc
    cbz x0, .l875_1
    mov w8, wzr
    str x21, [x0]
    mov x21, x0
    str wzr, [x0, #8]
    str x0, [x22, :lo12:__lasm_last_hooks]
.l875_0:
    add x9, x21, w8, sxtw #4
    mov w0, wzr
    add w8, w8, #1
    str w8, [x21, #8]
    stp x20, x19, [x9, #16]
.l875_2:
    ldp x20, x19, [sp, #32]
    ldp x22, x21, [sp, #16]
    ldr x30, [sp], #48
    ret
.l875_1:
    mov w0, #-1
    b .l875_2

__cxa_guard_acquire:
    ldrb w8, [x0]
    cmp w8, #0
    cset w0, eq
    ret

__cxa_guard_release:
    mov w8, #1
    strb w8, [x0]
    ret

__cxa_guard_abort:
    ret

__dso_handle:
    .xword 0
    .balign 4

__addvsi3:
    adds w0, w0, w1
    b.vs .l880_0
    ret
.l880_0:
    str x30, [sp, #-16]!
    bl abort

__subvsi3:
    subs w0, w0, w1
    b.vs .l881_0
    ret
.l881_0:
    str x30, [sp, #-16]!
    bl abort

__mulvsi3:
    smull x0, w0, w1
    cmp x0, w0, sxtw
    b.ne .l882_0
    ret
.l882_0:
    str x30, [sp, #-16]!
    bl abort

__negvsi2:
    negs w0, w0
    b.vs .l883_0
    ret
.l883_0:
    str x30, [sp, #-16]!
    bl abort

__absvsi2:
    tbz w0, #31, .l884_0
    negs w0, w0
    b.vs .l884_1
.l884_0:
    ret
.l884_1:
    str x30, [sp, #-16]!
    bl abort

__addvdi3:
    adds x0, x0, x1
    b.vs .l885_0
    ret
.l885_0:
    str x30, [sp, #-16]!
    bl abort

__subvdi3:
    subs x0, x0, x1
    b.vs .l886_0
    ret
.l886_0:
    str x30, [sp, #-16]!
    bl abort

__mulvdi3:
    mov x8, x0
    mul x0, x0, x1
    smulh x8, x8, x1
    cmp x8, x0, asr #63
    b.ne .l887_0
    ret
.l887_0:
    str x30, [sp, #-16]!
    bl abort

__negvdi2:
    negs x0, x0
    b.vs .l888_0
    ret
.l888_0:
    str x30, [sp, #-16]!
    bl abort

__absvdi2:
    tbz x0, #63, .l889_0
    negs x0, x0
    b.vs .l889_1
.l889_0:
    ret
.l889_1:
    str x30, [sp, #-16]!
    bl abort

__mulosi4:
    smull x0, w0, w1
    cmp x0, w0, sxtw
    cset w8, ne
    str w8, [x2]
    ret

__mulodi4:
    mul x8, x0, x1
    smulh x9, x0, x1
    mov x0, x8
    cmp x9, x8, asr #63
    cset w9, ne
    str w9, [x2]
    ret

__negdi2:
    neg x0, x0
    ret

__clrsbsi2:
    eor w8, w0, w0, asr #31
    clz w8, w8
    sub w0, w8, #1
    ret

__clrsbdi2:
    eor x8, x0, x0, asr #63
    clz x8, x8
    sub w0, w8, #1
    ret

__addvti3:
    adds x0, x0, x2
    adcs x1, x1, x3
    cset w8, vs
    cmp w8, #1
    b.eq .l895_0
    ret
.l895_0:
    str x30, [sp, #-16]!
    bl abort

__subvti3:
    subs x0, x0, x2
    sbcs x1, x1, x3
    cset w8, vs
    cmp w8, #1
    b.eq .l896_0
    ret
.l896_0:
    str x30, [sp, #-16]!
    bl abort

__mulvti3:
    stp x30, xzr, [sp, #-16]!
    add x4, sp, #8
    bl __muloti4
    ldr x8, [sp, #8]
    cbnz x8, .l897_0
    ldr x30, [sp], #16
    ret
.l897_0:
    bl abort

__negvti2:
    negs x0, x0
    ngcs x1, x1
    cset w8, vs
    cmp w8, #1
    b.eq .l898_0
    ret
.l898_0:
    str x30, [sp, #-16]!
    bl abort

__absvti2:
    tbz x1, #63, .l899_0
    negs x0, x0
    ngcs x1, x1
    cset w8, vs
    cmp w8, #1
    b.eq .l899_1
.l899_0:
    ret
.l899_1:
    str x30, [sp, #-16]!
    bl abort

__muloti4:
    stp x30, x25, [sp, #-64]!
    stp x24, x23, [sp, #16]
    orr x8, x0, x1
    mov x23, x2
    stp x22, x21, [sp, #32]
    mov x22, x1
    mov x21, x0
    stp x20, x19, [sp, #48]
    mov x19, x4
    mov x20, x3
    cbz x8, .l900_0
    eor x8, x21, x22, asr #63
    asr x9, x22, #63
    eor x10, x22, x22, asr #63
    eor x11, x23, x20, asr #63
    asr x12, x20, #63
    lsr x13, x22, #63
    subs x2, x8, x22, asr #63
    eor x8, x20, x20, asr #63
    lsr x14, x20, #63
    sbc x3, x10, x9
    subs x24, x11, x20, asr #63
    sbc x25, x8, x12
    cmp w13, w14
    mov x8, #9223372036854775807
    cinv x1, x8, ne
    csetm x0, eq
    bl __udivti3
    cmp x0, x24
    sbcs xzr, x1, x25
    cset w8, lo
.l900_0:
    umulh x9, x23, x21
    str w8, [x19]
    mul x0, x23, x21
    madd x9, x23, x22, x9
    ldp x24, x23, [sp, #16]
    madd x1, x20, x21, x9
    ldp x20, x19, [sp, #48]
    ldp x22, x21, [sp, #32]
    ldp x30, x25, [sp], #64
    ret

__ashlti3:
    lsr x8, x0, #1
    mov w9, w2
    mvn w10, w2
    lsl x9, x1, x9
    tst w2, #0x3f
    lsr x8, x8, x10
    lsl x10, x0, x2
    orr x8, x9, x8
    lsl x9, x0, x2
    csel x10, x0, x10, eq
    csel x8, x1, x8, eq
    tst w2, #0x40
    csel x0, x10, xzr, eq
    csel x1, x8, x9, eq
    ret

__lshrti3:
    lsl x8, x1, #1
    mov w9, w2
    mvn w10, w2
    lsr x9, x0, x9
    tst w2, #0x3f
    lsl x8, x8, x10
    lsr x10, x1, x2
    orr x8, x8, x9
    lsr x9, x1, x2
    csel x10, x1, x10, eq
    csel x8, x0, x8, eq
    tst w2, #0x40
    csel x0, x8, x9, eq
    csel x1, x10, xzr, eq
    ret

__ashrti3:
    lsl x8, x1, #1
    and w9, w2, #0x3f
    mov w10, w2
    mvn w11, w2
    lsr x10, x0, x10
    asr x12, x1, x2
    lsl x8, x8, x11
    asr x11, x1, x9
    cmp w9, #0
    orr x8, x8, x10
    asr x9, x11, #63
    csel x10, x1, x12, eq
    csel x8, x0, x8, eq
    tst w2, #0x40
    csel x0, x8, x11, eq
    csel x1, x10, x9, eq
    ret

__negti2:
    negs x0, x0
    ngc x1, x1
    ret

__cmpti2:
    cmp x2, x0
    mov w8, #1
    sbcs xzr, x3, x1
    cset w9, lt
    cmp w9, #0
    cinc w8, w8, ne
    cmp x0, x2
    sbcs xzr, x1, x3
    csel w0, wzr, w8, lt
    ret

__ucmpti2:
    cmp x2, x0
    mov w8, #1
    sbcs xzr, x3, x1
    cset w9, lo
    cmp w9, #0
    cinc w8, w8, ne
    cmp x0, x2
    sbcs xzr, x1, x3
    csel w0, wzr, w8, lo
    ret

__clzti2:
    clz x8, x0
    clz x9, x1
    cmp x1, #0
    add w8, w8, #64
    csel w0, w8, w9, eq
    ret

__ctzti2:
    rbit x8, x1
    rbit x9, x0
    cmp x0, #0
    clz x8, x8
    clz x9, x9
    add w8, w8, #64
    csel w0, w8, w9, eq
    ret

__ffsti2:
    orr x8, x0, x1
    cbz x8, .l909_0
    rbit x8, x1
    rbit x9, x0
    cmp x0, #0
    clz x8, x8
    clz x9, x9
    add w8, w8, #64
    csel w8, w8, w9, eq
    add w0, w8, #1
    ret
.l909_0:
    mov w0, wzr
    ret

__popcountti2:
    fmov d0, x0
    fmov d1, x1
    cnt v0.8b, v0.8b
    cnt v1.8b, v1.8b
    uaddlv h0, v0.8b
    uaddlv h1, v1.8b
    fmov w8, s0
    fmov w9, s1
    add w0, w9, w8
    ret

__parityti2:
    eor x8, x1, x0
    fmov d0, x8
    cnt v0.8b, v0.8b
    uaddlv h0, v0.8b
    fmov w8, s0
    and w0, w8, #0x1
    ret

__clrsbti2:
    eor x8, x0, x1, asr #63
    eor x9, x1, x1, asr #63
    clz x8, x8
    clz x10, x9
    cmp x9, #0
    add w8, w8, #64
    csel w8, w8, w10, eq
    sub w0, w8, #1
    ret

__arm_sc_memcpy:
    mov x8, x0
    cmp x2, #8
    b.lo .l913_0
.l913_1:
    ldr x9, [x1], #8
    sub x2, x2, #8
    cmp x2, #7
    str x9, [x8], #8
    b.hi .l913_1
.l913_0:
    cbz x2, .l913_2
.l913_3:
    ldrb w9, [x1], #1
    subs x2, x2, #1
    strb w9, [x8], #1
    b.ne .l913_3
.l913_2:
    ret

__arm_sc_memmove:
    cmp x0, x1
    b.ls .l914_0
    cmp x2, #8
    b.lo .l914_1
.l914_2:
    add x8, x1, x2
    add x9, x0, x2
    sub x2, x2, #8
    ldur x8, [x8, #-8]
    cmp x2, #7
    stur x8, [x9, #-8]
    b.hi .l914_2
    add x8, x1, x2
    add x9, x0, x2
    cbnz x2, .l914_3
    b .l914_4
.l914_0:
    mov x8, x0
    cmp x2, #8
    b.lo .l914_5
.l914_6:
    ldr x9, [x1], #8
    sub x2, x2, #8
    cmp x2, #7
    str x9, [x8], #8
    b.hi .l914_6
.l914_5:
    cbz x2, .l914_4
.l914_7:
    ldrb w9, [x1], #1
    subs x2, x2, #1
    strb w9, [x8], #1
    b.ne .l914_7
    b .l914_4
.l914_1:
    add x9, x0, x2
    add x8, x1, x2
    cbz x2, .l914_4
.l914_3:
    sub x8, x8, #1
    sub x9, x9, #1
.l914_8:
    ldrb w10, [x8], #-1
    subs x2, x2, #1
    strb w10, [x9], #-1
    b.ne .l914_8
.l914_4:
    ret

__arm_sc_memset:
    cmp x2, #8
    b.lo .l915_0
    and w8, w1, #0xff
    mov x9, #72340172838076673
    mul x9, x8, x9
    mov x8, x0
.l915_1:
    sub x2, x2, #8
    str x9, [x8], #8
    cmp x2, #7
    b.hi .l915_1
    cbz x2, .l915_2
.l915_3:
    subs x2, x2, #1
    strb w1, [x8], #1
    b.ne .l915_3
.l915_2:
    ret
.l915_0:
    mov x8, x0
    cbnz x2, .l915_3
    b .l915_2

__arm_sc_memchr:
    cbz x2, .l916_0
    and w8, w1, #0xff
.l916_1:
    ldrb w9, [x0]
    cmp w9, w8
    b.eq .l916_2
    subs x2, x2, #1
    add x0, x0, #1
    b.ne .l916_1
.l916_0:
    mov x0, xzr
.l916_2:
    ret

__aarch64_swp1_relax:
    swpb w0, w0, [x1]
    ret

__aarch64_ldadd1_relax:
    ldaddb w0, w0, [x1]
    ret

__aarch64_ldclr1_relax:
    ldclrb w0, w0, [x1]
    ret

__aarch64_ldeor1_relax:
    ldeorb w0, w0, [x1]
    ret

__aarch64_ldset1_relax:
    ldsetb w0, w0, [x1]
    ret

__aarch64_cas1_relax:
    casb w0, w1, [x2]
    ret

__aarch64_swp2_relax:
    swph w0, w0, [x1]
    ret

__aarch64_ldadd2_relax:
    ldaddh w0, w0, [x1]
    ret

__aarch64_ldclr2_relax:
    ldclrh w0, w0, [x1]
    ret

__aarch64_ldeor2_relax:
    ldeorh w0, w0, [x1]
    ret

__aarch64_ldset2_relax:
    ldseth w0, w0, [x1]
    ret

__aarch64_cas2_relax:
    cash w0, w1, [x2]
    ret

__aarch64_swp4_relax:
    swp w0, w0, [x1]
    ret

__aarch64_ldadd4_relax:
    ldadd w0, w0, [x1]
    ret

__aarch64_ldclr4_relax:
    ldclr w0, w0, [x1]
    ret

__aarch64_ldeor4_relax:
    ldeor w0, w0, [x1]
    ret

__aarch64_ldset4_relax:
    ldset w0, w0, [x1]
    ret

__aarch64_cas4_relax:
    cas w0, w1, [x2]
    ret

__aarch64_swp8_relax:
    swp x0, x0, [x1]
    ret

__aarch64_ldadd8_relax:
    ldadd x0, x0, [x1]
    ret

__aarch64_ldclr8_relax:
    ldclr x0, x0, [x1]
    ret

__aarch64_ldeor8_relax:
    ldeor x0, x0, [x1]
    ret

__aarch64_ldset8_relax:
    ldset x0, x0, [x1]
    ret

__aarch64_cas8_relax:
    cas x0, x1, [x2]
    ret

__aarch64_cas16_relax:
    casp x0, x1, x2, x3, [x4]
    ret

__aarch64_swp1_acq:
    swpab w0, w0, [x1]
    ret

__aarch64_ldadd1_acq:
    ldaddab w0, w0, [x1]
    ret

__aarch64_ldclr1_acq:
    ldclrab w0, w0, [x1]
    ret

__aarch64_ldeor1_acq:
    ldeorab w0, w0, [x1]
    ret

__aarch64_ldset1_acq:
    ldsetab w0, w0, [x1]
    ret

__aarch64_cas1_acq:
    casab w0, w1, [x2]
    ret

__aarch64_swp2_acq:
    swpah w0, w0, [x1]
    ret

__aarch64_ldadd2_acq:
    ldaddah w0, w0, [x1]
    ret

__aarch64_ldclr2_acq:
    ldclrah w0, w0, [x1]
    ret

__aarch64_ldeor2_acq:
    ldeorah w0, w0, [x1]
    ret

__aarch64_ldset2_acq:
    ldsetah w0, w0, [x1]
    ret

__aarch64_cas2_acq:
    casah w0, w1, [x2]
    ret

__aarch64_swp4_acq:
    swpa w0, w0, [x1]
    ret

__aarch64_ldadd4_acq:
    ldadda w0, w0, [x1]
    ret

__aarch64_ldclr4_acq:
    ldclra w0, w0, [x1]
    ret

__aarch64_ldeor4_acq:
    ldeora w0, w0, [x1]
    ret

__aarch64_ldset4_acq:
    ldseta w0, w0, [x1]
    ret

__aarch64_cas4_acq:
    casa w0, w1, [x2]
    ret

__aarch64_swp8_acq:
    swpa x0, x0, [x1]
    ret

__aarch64_ldadd8_acq:
    ldadda x0, x0, [x1]
    ret

__aarch64_ldclr8_acq:
    ldclra x0, x0, [x1]
    ret

__aarch64_ldeor8_acq:
    ldeora x0, x0, [x1]
    ret

__aarch64_ldset8_acq:
    ldseta x0, x0, [x1]
    ret

__aarch64_cas8_acq:
    casa x0, x1, [x2]
    ret

__aarch64_cas16_acq:
    caspa x0, x1, x2, x3, [x4]
    ret

__aarch64_swp1_rel:
    swplb w0, w0, [x1]
    ret

__aarch64_ldadd1_rel:
    ldaddlb w0, w0, [x1]
    ret

__aarch64_ldclr1_rel:
    ldclrlb w0, w0, [x1]
    ret

__aarch64_ldeor1_rel:
    ldeorlb w0, w0, [x1]
    ret

__aarch64_ldset1_rel:
    ldsetlb w0, w0, [x1]
    ret

__aarch64_cas1_rel:
    caslb w0, w1, [x2]
    ret

__aarch64_swp2_rel:
    swplh w0, w0, [x1]
    ret

__aarch64_ldadd2_rel:
    ldaddlh w0, w0, [x1]
    ret

__aarch64_ldclr2_rel:
    ldclrlh w0, w0, [x1]
    ret

__aarch64_ldeor2_rel:
    ldeorlh w0, w0, [x1]
    ret

__aarch64_ldset2_rel:
    ldsetlh w0, w0, [x1]
    ret

__aarch64_cas2_rel:
    caslh w0, w1, [x2]
    ret

__aarch64_swp4_rel:
    swpl w0, w0, [x1]
    ret

__aarch64_ldadd4_rel:
    ldaddl w0, w0, [x1]
    ret

__aarch64_ldclr4_rel:
    ldclrl w0, w0, [x1]
    ret

__aarch64_ldeor4_rel:
    ldeorl w0, w0, [x1]
    ret

__aarch64_ldset4_rel:
    ldsetl w0, w0, [x1]
    ret

__aarch64_cas4_rel:
    casl w0, w1, [x2]
    ret

__aarch64_swp8_rel:
    swpl x0, x0, [x1]
    ret

__aarch64_ldadd8_rel:
    ldaddl x0, x0, [x1]
    ret

__aarch64_ldclr8_rel:
    ldclrl x0, x0, [x1]
    ret

__aarch64_ldeor8_rel:
    ldeorl x0, x0, [x1]
    ret

__aarch64_ldset8_rel:
    ldsetl x0, x0, [x1]
    ret

__aarch64_cas8_rel:
    casl x0, x1, [x2]
    ret

__aarch64_cas16_rel:
    caspl x0, x1, x2, x3, [x4]
    ret

__aarch64_swp1_acq_rel:
    swpalb w0, w0, [x1]
    ret

__aarch64_ldadd1_acq_rel:
    ldaddalb w0, w0, [x1]
    ret

__aarch64_ldclr1_acq_rel:
    ldclralb w0, w0, [x1]
    ret

__aarch64_ldeor1_acq_rel:
    ldeoralb w0, w0, [x1]
    ret

__aarch64_ldset1_acq_rel:
    ldsetalb w0, w0, [x1]
    ret

__aarch64_cas1_acq_rel:
    casalb w0, w1, [x2]
    ret

__aarch64_swp2_acq_rel:
    swpalh w0, w0, [x1]
    ret

__aarch64_ldadd2_acq_rel:
    ldaddalh w0, w0, [x1]
    ret

__aarch64_ldclr2_acq_rel:
    ldclralh w0, w0, [x1]
    ret

__aarch64_ldeor2_acq_rel:
    ldeoralh w0, w0, [x1]
    ret

__aarch64_ldset2_acq_rel:
    ldsetalh w0, w0, [x1]
    ret

__aarch64_cas2_acq_rel:
    casalh w0, w1, [x2]
    ret

__aarch64_swp4_acq_rel:
    swpal w0, w0, [x1]
    ret

__aarch64_ldadd4_acq_rel:
    ldaddal w0, w0, [x1]
    ret

__aarch64_ldclr4_acq_rel:
    ldclral w0, w0, [x1]
    ret

__aarch64_ldeor4_acq_rel:
    ldeoral w0, w0, [x1]
    ret

__aarch64_ldset4_acq_rel:
    ldsetal w0, w0, [x1]
    ret

__aarch64_cas4_acq_rel:
    casal w0, w1, [x2]
    ret

__aarch64_swp8_acq_rel:
    swpal x0, x0, [x1]
    ret

__aarch64_ldadd8_acq_rel:
    ldaddal x0, x0, [x1]
    ret

__aarch64_ldclr8_acq_rel:
    ldclral x0, x0, [x1]
    ret

__aarch64_ldeor8_acq_rel:
    ldeoral x0, x0, [x1]
    ret

__aarch64_ldset8_acq_rel:
    ldsetal x0, x0, [x1]
    ret

__aarch64_cas8_acq_rel:
    casal x0, x1, [x2]
    ret

__aarch64_cas16_acq_rel:
    caspal x0, x1, x2, x3, [x4]
    ret
