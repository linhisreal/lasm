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

strcoll:
    ldrb w8, [x0]
    cbz w8, .l2_0
    add x9, x0, #1
.l2_1:
    ldrb w10, [x1]
    cmp w8, w10
    b.ne .l2_0
    ldrb w8, [x9], #1
    add x1, x1, #1
    cbnz w8, .l2_1
.l2_0:
    ldrb w9, [x1]
    sub w0, w8, w9
    ret

strncasecmp:
    cbz x2, .l3_0
.l3_1:
    ldrb w8, [x0]
    ldrb w9, [x1]
    sub w10, w8, #65
    add w11, w8, #32
    cmp w10, #26
    sub w10, w9, #65
    csel w8, w11, w8, lo
    add w11, w9, #32
    cmp w10, #26
    csel w9, w11, w9, lo
    cmp w8, #0
    ccmp w8, w9, #0, ne
    b.ne .l3_2
    subs x2, x2, #1
    add x0, x0, #1
    add x1, x1, #1
    b.ne .l3_1
.l3_0:
    mov w0, wzr
    ret
.l3_2:
    sub w0, w8, w9
    ret

strcasecmp:
    mov x8, xzr
.l4_0:
    ldrb w9, [x0, x8]
    ldrb w10, [x1, x8]
    sub w11, w9, #65
    add w12, w9, #32
    cmp w11, #26
    sub w11, w10, #65
    csel w9, w12, w9, lo
    add w12, w10, #32
    cmp w11, #26
    csel w10, w12, w10, lo
    cmp w9, #0
    ccmp w9, w10, #0, ne
    b.ne .l4_1
    add x8, x8, #1
    cmn x8, #1
    b.ne .l4_0
    mov w0, wzr
    ret
.l4_1:
    sub w0, w9, w10
    ret

stpcpy:
    ldrb w8, [x1]
    strb w8, [x0]
    cbz w8, .l5_0
    add x8, x1, #1
.l5_1:
    ldrb w9, [x8], #1
    strb w9, [x0, #1]!
    cbnz w9, .l5_1
.l5_0:
    ret

strcpy:
    ldrb w8, [x1]
    strb w8, [x0]
    cbz w8, .l6_0
    add x8, x1, #1
    add x9, x0, #1
.l6_1:
    ldrb w10, [x8], #1
    strb w10, [x9], #1
    cbnz w10, .l6_1
.l6_0:
    ret

stpncpy:
    stp x30, x21, [sp, #-32]!
    stp x20, x19, [sp, #16]
    mov x20, x2
    mov x19, x0
    mov x21, xzr
    cbz x2, .l7_0
.l7_1:
    ldrb w8, [x1, x21]
    cbz w8, .l7_0
    add x21, x21, #1
    cmp x20, x21
    b.ne .l7_1
    mov x21, x20
.l7_0:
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
    cbz x1, .l8_0
    mov x8, x0
    mov x0, xzr
.l8_1:
    ldrb w9, [x8, x0]
    cbz w9, .l8_2
    add x0, x0, #1
    cmp x1, x0
    b.ne .l8_1
    mov x0, x1
.l8_2:
    ret
.l8_0:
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
    cbz w8, .l10_0
    add x9, x0, x19
    add x8, x20, #1
    add x9, x9, #1
.l10_1:
    ldrb w10, [x8], #1
    strb w10, [x9], #1
    cbnz w10, .l10_1
.l10_0:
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
    cbz x22, .l11_0
.l11_1:
    ldrb w8, [x20, x21]
    cbz w8, .l11_0
    add x21, x21, #1
    cmp x22, x21
    b.ne .l11_1
    mov x21, x22
.l11_0:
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
    cbz x2, .l12_0
    and w8, w1, #0xff
.l12_1:
    ldrb w9, [x0]
    cmp w9, w8
    b.eq .l12_2
    subs x2, x2, #1
    add x0, x0, #1
    b.ne .l12_1
.l12_0:
    mov x0, xzr
.l12_2:
    ret

memrchr:
    and w8, w1, #0xff
.l13_0:
    cbz x2, .l13_1
    add x9, x0, x2
    ldurb w10, [x9, #-1]
    sub x9, x2, #1
    mov x2, x9
    cmp w10, w8
    b.ne .l13_0
    add x0, x0, x9
    ret
.l13_1:
    mov x0, xzr
    ret

rawmemchr:
    and w8, w1, #0xff
    sub x0, x0, #1
.l14_0:
    ldrb w9, [x0, #1]!
    cmp w9, w8
    b.ne .l14_0
    ret

mempcpy:
    stp x30, x19, [sp, #-16]!
    mov x19, x2
    bl memcpy
    add x0, x0, x19
    ldp x30, x19, [sp], #16
    ret

bcmp:
    cbz x2, .l16_0
.l16_1:
    ldrb w8, [x0]
    ldrb w9, [x1]
    cmp w8, w9
    b.ne .l16_2
    subs x2, x2, #1
    add x1, x1, #1
    add x0, x0, #1
    b.ne .l16_1
.l16_0:
    mov w0, wzr
    ret
.l16_2:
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
.l19_0:
    ldrb w9, [x0, #1]!
    cbz w9, .l19_1
    cmp w9, w8
    b.ne .l19_0
.l19_1:
    ret

strchr:
    and w9, w1, #0xff
    sub x8, x0, #1
.l20_0:
    ldrb w10, [x8, #1]!
    cbz w10, .l20_1
    cmp w10, w9
    b.ne .l20_0
.l20_1:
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
.l21_0:
    cmn x0, #1
    b.eq .l21_1
    ldrb w9, [x19, x0]
    sub x0, x0, #1
    cmp w9, w8
    b.ne .l21_0
    add x8, x19, x0
    add x0, x8, #1
    b .l21_2
.l21_1:
    mov x0, xzr
.l21_2:
    ldp x20, x19, [sp, #16]
    ldr x30, [sp], #32
    ret

memmem:
    cbz x3, .l22_0
    cmp x1, x3
    b.hs .l22_1
    mov x4, xzr
    b .l22_2
.l22_1:
    mov x8, xzr
.l22_3:
    ldrb w9, [x0, x8]
    ldrb w10, [x2, x8]
    cmp w9, w10
    b.ne .l22_4
    add x8, x8, #1
    cmp x3, x8
    b.ne .l22_3
    b .l22_0
.l22_4:
    sub x1, x1, #1
    mov x4, xzr
    add x0, x0, #1
    cmp x1, x3
    b.hs .l22_1
    b .l22_2
.l22_0:
    mov x4, x0
.l22_2:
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
    cbz x0, .l23_0
    cmp x21, x0
    b.hs .l23_1
    mov x1, xzr
    b .l23_2
.l23_1:
    mov x8, xzr
.l23_3:
    ldrb w9, [x19, x8]
    ldrb w10, [x20, x8]
    cmp w9, w10
    b.ne .l23_4
    add x8, x8, #1
    cmp x0, x8
    b.ne .l23_3
    b .l23_0
.l23_4:
    sub x21, x21, #1
    mov x1, xzr
    add x19, x19, #1
    cmp x21, x0
    b.hs .l23_1
    b .l23_2
.l23_0:
    mov x1, x19
.l23_2:
    ldp x20, x19, [sp, #16]
    mov x0, x1
    ldp x30, x21, [sp], #32
    ret

strspn:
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
    b.ne .l24_4
    add x8, x8, #1
    ldrb w9, [x0, x8]
    cbnz w9, .l24_1
    b .l24_4
.l24_0:
    mov x8, xzr
.l24_4:
    mov x0, x8
    ret

strcspn:
    ldrb w9, [x0]
    cbz w9, .l25_0
    mov x8, xzr
.l25_1:
    mov x10, x1
.l25_2:
    ldrb w11, [x10], #1
    cbz w11, .l25_3
    cmp w11, w9
    b.ne .l25_2
.l25_3:
    cmp w11, w9
    b.eq .l25_4
    add x8, x8, #1
    ldrb w9, [x0, x8]
    cbnz w9, .l25_1
    b .l25_4
.l25_0:
    mov x8, xzr
.l25_4:
    mov x0, x8
    ret

strpbrk:
    ldrb w8, [x0]
    cbz w8, .l26_0
    mov x9, xzr
.l26_1:
    mov x10, x1
.l26_2:
    ldrb w11, [x10], #1
    cbz w11, .l26_3
    cmp w11, w8
    b.ne .l26_2
.l26_3:
    cmp w11, w8
    b.eq .l26_4
    add x9, x9, #1
    ldrb w8, [x0, x9]
    cbnz w8, .l26_1
.l26_0:
    mov x0, xzr
    ret
.l26_4:
    add x0, x0, x9
    ret

strtok_r:
    cbnz x0, .l27_0
    ldr x0, [x2]
.l27_0:
    ldrb w8, [x0]
    cbz w8, .l27_1
    mov x10, xzr
.l27_2:
    mov x9, x1
.l27_3:
    ldrb w11, [x9], #1
    cbz w11, .l27_4
    cmp w11, w8
    b.ne .l27_3
.l27_4:
    cmp w11, w8
    b.ne .l27_5
    add x10, x10, #1
    ldrb w8, [x0, x10]
    cbnz w8, .l27_2
    b .l27_6
.l27_1:
    mov x10, xzr
.l27_6:
    add x8, x0, x10
    str x8, [x2]
    strb wzr, [x0, x10]
.l27_7:
    mov x0, xzr
.l27_8:
    ret
.l27_5:
    mov x9, xzr
    add x0, x0, x10
.l27_9:
    mov x10, x1
.l27_10:
    ldrb w11, [x10], #1
    cbz w11, .l27_11
    cmp w11, w8
    b.ne .l27_10
.l27_11:
    cmp w11, w8
    b.eq .l27_12
    add x9, x9, #1
    ldrb w8, [x0, x9]
    cbnz w8, .l27_9
.l27_12:
    add x8, x0, x9
    ldrb w10, [x8]
    cmp w10, #0
    cinc x10, x8, ne
    str x10, [x2]
    strb wzr, [x8]
    cbnz x9, .l27_8
    b .l27_7

strtok:
    adrp x2, __lasm_token
    add x2, x2, :lo12:__lasm_token
    b strtok_r

strsep:
    mov x8, x0
    ldr x0, [x0]
    cbz x0, .l29_0
    ldrb w10, [x0]
    cbz w10, .l29_1
    mov x9, xzr
.l29_2:
    mov x11, x1
.l29_3:
    ldrb w12, [x11], #1
    cbz w12, .l29_4
    cmp w12, w10
    b.ne .l29_3
.l29_4:
    cmp w12, w10
    b.eq .l29_5
    add x9, x9, #1
    ldrb w10, [x0, x9]
    cbnz w10, .l29_2
    mov x10, xzr
    add x9, x0, x9
    b .l29_6
.l29_1:
    mov x10, xzr
    mov x9, x0
    b .l29_6
.l29_5:
    add x9, x0, x9
    add x10, x9, #1
.l29_6:
    str x10, [x8]
    strb wzr, [x9]
.l29_0:
    ret

strndup:
    stp x30, x21, [sp, #-32]!
    stp x20, x19, [sp, #16]
    mov x19, x0
    mov x20, xzr
    cbz x1, .l30_0
.l30_1:
    ldrb w8, [x19, x20]
    cbz w8, .l30_0
    add x20, x20, #1
    cmp x1, x20
    b.ne .l30_1
    mov x20, x1
.l30_0:
    add x0, x20, #1
    bl malloc
    mov x21, x0
    cbz x0, .l30_2
    mov x0, x21
    mov x1, x19
    mov x2, x20
    bl memcpy
    strb wzr, [x21, x20]
.l30_2:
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
    b.hi .l32_0
    ldrb w8, [x20]
    strb w8, [x19]
    cbz w8, .l32_1
    add x8, x20, #1
.l32_2:
    ldrb w9, [x8], #1
    strb w9, [x19, #1]!
    cbnz w9, .l32_2
.l32_1:
    mov x0, x19
    ldp x20, x19, [sp, #16]
    ldp x30, x21, [sp], #32
    ret
.l32_0:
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
    b.hi .l33_0
    ldrb w8, [x20]
    strb w8, [x19]
    cbz w8, .l33_1
    add x8, x20, #1
    add x9, x19, #1
.l33_2:
    ldrb w10, [x8], #1
    strb w10, [x9], #1
    cbnz w10, .l33_2
.l33_1:
    mov x0, x19
    ldp x20, x19, [sp, #16]
    ldp x30, x21, [sp], #32
    ret
.l33_0:
    bl __chk_fail

__strncpy_chk:
    stp x30, x19, [sp, #-16]!
    cmp x2, x3
    b.hi .l34_0
    mov x19, x0
    bl stpncpy
    mov x0, x19
    ldp x30, x19, [sp], #16
    ret
.l34_0:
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
    b.hi .l35_0
    mov x0, x19
    bl strlen
    ldrb w8, [x20]
    strb w8, [x19, x0]
    cbz w8, .l35_1
    add x9, x0, x19
    add x8, x20, #1
    add x9, x9, #1
.l35_2:
    ldrb w10, [x8], #1
    strb w10, [x9], #1
    cbnz w10, .l35_2
.l35_1:
    mov x0, x19
    ldp x20, x19, [sp, #32]
    ldp x22, x21, [sp, #16]
    ldr x30, [sp], #48
    ret
.l35_0:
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
    cbz x19, .l36_0
.l36_1:
    ldrb w9, [x20, x8]
    cbz w9, .l36_0
    add x8, x8, #1
    cmp x19, x8
    b.ne .l36_1
    mov x8, x19
.l36_0:
    add x8, x0, x8
    add x8, x8, #1
    cmp x8, x22
    b.hi .l36_2
    mov x0, x21
    mov x1, x20
    mov x2, x19
    ldp x20, x19, [sp, #32]
    ldp x22, x21, [sp, #16]
    ldr x30, [sp], #48
    b strncat
.l36_2:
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
    b.hs .l48_0
    mov w0, wzr
    ret
.l48_0:
    orr w8, w0, #0x20
    sub w9, w0, #58
    sub w8, w8, #123
    cmn w8, #26
    ccmn w9, #10, #2, lo
    cset w0, lo
    ret

tolower:
    sub w8, w0, #91
    add w9, w0, #32
    cmn w8, #26
    csel w0, w0, w9, lo
    ret

toupper:
    sub w8, w0, #123
    sub w9, w0, #32
    cmn w8, #26
    csel w0, w0, w9, lo
    ret

__chk_fail:
    str x30, [sp, #-16]!
    bl abort

__memcpy_chk:
    cmp x2, x3
    b.hi .l52_0
    b memcpy
.l52_0:
    bl __chk_fail

__memmove_chk:
    cmp x2, x3
    b.hi .l53_0
    b memmove
.l53_0:
    bl __chk_fail

__memset_chk:
    cmp x2, x3
    b.hi .l54_0
    b memset
.l54_0:
    bl __chk_fail

__lasm_token:
    .xword 0
    .balign 4

_exit:
    sxtw x9, w0
    mov x1, xzr
    mov x2, xzr
.l56_0:
    mov x0, x9
    mov w8, #93
    svc #0
    b .l56_0

_Exit:
    sxtw x9, w0
    mov x1, xzr
    mov x2, xzr
.l57_0:
    mov x0, x9
    mov w8, #93
    svc #0
    b .l57_0

atexit:
    adrp x10, __lasm_hook_count
    ldrsw x9, [x10, :lo12:__lasm_hook_count]
    cmp w9, #32
    b.ne .l58_0
    mov w0, #-1
    ret
.l58_0:
    add w11, w9, #1
    mov x8, x0
    mov w0, wzr
    str w11, [x10, :lo12:__lasm_hook_count]
    adrp x10, __lasm_hooks
    add x10, x10, :lo12:__lasm_hooks
    str x8, [x10, x9, lsl #3]
    ret

exit:
    stp x30, x21, [sp, #-32]!
    stp x20, x19, [sp, #16]
    adrp x20, __lasm_hook_count
    mov w19, w0
    ldr w8, [x20, :lo12:__lasm_hook_count]
    cbz w8, .l59_0
    adrp x21, __lasm_hooks
    add x21, x21, :lo12:__lasm_hooks
.l59_1:
    sxtw x8, w8
    sub x8, x8, #1
    ldr x9, [x21, x8, lsl #3]
    str w8, [x20, :lo12:__lasm_hook_count]
    blr x9
    ldr w8, [x20, :lo12:__lasm_hook_count]
    cbnz w8, .l59_1
.l59_0:
    sxtw x9, w19
    mov x1, xzr
    mov x2, xzr
.l59_2:
    mov x0, x9
    mov w8, #93
    svc #0
    b .l59_2

abort:
    mov x1, xzr
    mov x2, xzr
.l60_0:
    mov w0, #134
    mov w8, #93
    svc #0
    b .l60_0

__assert_fail:
    str x30, [sp, #-16]!
    mov x4, x0
    adrp x0, .l61_0
    add x0, x0, :lo12:.l61_0
    bl printf
    mov x1, xzr
    mov x2, xzr
.l61_1:
    mov w0, #134
    mov w8, #93
    svc #0
    b .l61_1
    .section .rodata
.l61_0:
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
.l64_0:
    mov x9, x8
    ldr x8, [x10]
    cbz x8, .l64_1
    cmp x8, x0
    add x10, x8, #8
    b.lo .l64_0
.l64_1:
    str x8, [x0, #8]
    cbz x8, .l64_2
    ldr x10, [x0]
    add x11, x0, x10
    add x11, x11, #16
    cmp x11, x8
    b.eq .l64_3
.l64_2:
    cbz x9, .l64_4
.l64_5:
    ldr x10, [x9]
    add x11, x9, x10
    add x11, x11, #16
    cmp x11, x0
    b.eq .l64_6
    str x0, [x9, #8]
    ret
.l64_3:
    ldp x11, x8, [x8]
    add x10, x10, x11
    add x10, x10, #16
    stp x10, x8, [x0]
    cbnz x9, .l64_5
.l64_4:
    adrp x8, __lasm_free
    str x0, [x8, :lo12:__lasm_free]
    ret
.l64_6:
    ldr x11, [x0]
    add x10, x10, x11
    add x10, x10, #16
    stp x10, x8, [x9]
    ret

__lasm_grow:
    adrp x11, __lasm_break
    mov x9, x0
    ldr x8, [x11, :lo12:__lasm_break]
    cbnz x8, .l65_0
    mov w8, #214
    mov x0, xzr
    mov x1, xzr
    mov x2, xzr
    svc #0
    add x8, x0, #15
    and x8, x8, #0xfffffffffffffff0
    str x8, [x11, :lo12:__lasm_break]
.l65_0:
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
    b.eq .l65_1
    ldr x8, [x11, :lo12:__lasm_break]
    add x12, x9, #16
    mov x1, xzr
    mov x2, xzr
    add x10, x8, x12
    mov w8, #214
    mov x0, x10
    svc #0
    cmp x10, x0
    b.eq .l65_1
    mov w0, wzr
    ret
.l65_1:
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
    b.lo .l66_0
    mov x0, xzr
    adrp x8, __lasm_errno
    mov w9, #12
    str w9, [x8, :lo12:__lasm_errno]
    ret
.l66_0:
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
.l66_1:
    ldr x20, [x22, :lo12:__lasm_free]
    cbz x20, .l66_2
    ldr x8, [x20]
    cmp x8, x19
    b.hs .l66_3
.l66_4:
    mov x9, x20
    ldr x20, [x20, #8]
    cbz x20, .l66_2
    ldr x8, [x20]
    cmp x8, x19
    b.lo .l66_4
    b .l66_5
.l66_2:
    mov x0, x19
    bl __lasm_grow
    cbnz w0, .l66_1
    mov x0, xzr
    adrp x8, __lasm_errno
    mov w9, #12
    str w9, [x8, :lo12:__lasm_errno]
    b .l66_6
.l66_5:
    add x21, x9, #8
.l66_3:
    ldr x9, [x20, #8]
    sub x8, x8, x19
    cmp x8, #32
    str x9, [x21]
    b.lo .l66_7
    add x0, x20, x19
    sub x8, x8, #16
    str x19, [x20]
    str x8, [x0, #16]!
    bl __lasm_release
.l66_7:
    add x0, x20, #16
.l66_6:
    ldp x20, x19, [sp, #32]
    ldp x22, x21, [sp, #16]
    ldr x30, [sp], #48
    ret

free:
    cbz x0, .l67_0
    sub x0, x0, #16
    b __lasm_release
.l67_0:
    ret

calloc:
    stp x30, x19, [sp, #-16]!
    umulh x8, x0, x1
    mul x9, x0, x1
    cmp xzr, x8
    csinv x19, x9, xzr, eq
    mov x0, x19
    bl malloc
    cbz x0, .l68_0
    mov w1, wzr
    mov x2, x19
    ldp x30, x19, [sp], #16
    b memset
.l68_0:
    ldp x30, x19, [sp], #16
    ret

realloc:
    cbz x0, .l69_0
    stp x30, x21, [sp, #-32]!
    stp x20, x19, [sp, #16]
    mov x19, x0
    sub x20, x0, #16
    cbz x1, .l69_1
    ldr x9, [x20]
    cmp x9, x1
    b.hs .l69_2
    mov x0, x1
    bl malloc
    cbz x0, .l69_3
    ldur x2, [x19, #-16]
    mov x1, x19
    mov x21, x0
    bl memcpy
    mov x0, x20
    bl __lasm_release
    mov x19, x21
    b .l69_4
.l69_0:
    mov x0, x1
    b malloc
.l69_1:
    mov x0, x20
    bl __lasm_release
.l69_3:
    mov x19, xzr
    b .l69_4
.l69_2:
    add x8, x1, #15
    and x8, x8, #0xfffffffffffffff0
    sub x9, x9, x8
    cmp x9, #32
    b.lo .l69_4
    add x0, x19, x8
    sub x9, x9, #16
    str x9, [x19, x8]
    stur x8, [x19, #-16]
    bl __lasm_release
.l69_4:
    mov x0, x19
    ldp x20, x19, [sp, #16]
    ldp x30, x21, [sp], #32
    ret

aligned_alloc:
    stp x30, x21, [sp, #-32]!
    stp x20, x19, [sp, #16]
    cmp x0, #16
    mov x20, x1
    b.hi .l70_0
    mov x0, x20
    ldp x20, x19, [sp, #16]
    ldp x30, x21, [sp], #32
    b malloc
.l70_0:
    add x8, x0, x20
    mov x21, x0
    add x0, x8, #32
    bl malloc
    mov x19, x0
    cbz x0, .l70_1
    udiv x8, x19, x21
    msub x8, x8, x21, x19
    cbz x8, .l70_2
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
.l70_2:
    add x8, x20, #15
    ldur x9, [x19, #-16]
    and x8, x8, #0xfffffffffffffff0
    sub x9, x9, x8
    cmp x9, #32
    b.lo .l70_1
    add x0, x19, x8
    sub x9, x9, #16
    str x9, [x19, x8]
    stur x8, [x19, #-16]
    bl __lasm_release
.l70_1:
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
    cbz x0, .l72_0
    mov x8, x0
    mov w0, wzr
    str x8, [x19]
    b .l72_1
.l72_0:
    mov w0, #12
.l72_1:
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
.l76_0:
    ldurb w0, [x24, #-1]
    bl isspace
    add x24, x24, #1
    cbnz w0, .l76_0
    ldurb w8, [x24, #-2]
    mov w9, #43
    cmp w8, #45
    ccmp w8, w9, #4, ne
    cset w11, eq
    cinc x10, x24, eq
    tst w23, #0xffffffef
    b.ne .l76_1
    ldurb w9, [x10, #-2]
    cmp w9, #48
    b.ne .l76_1
    add x9, x24, x11
    ldurb w12, [x9, #-1]
    and w12, w12, #0xffffffdf
    cmp w12, #88
    b.ne .l76_1
    ldrb w12, [x9]
    sub w13, w12, #48
    cmp w13, #10
    b.lo .l76_2
    orr w12, w12, #0x20
    sub w12, w12, #97
    cmp w12, #6
    b.hs .l76_1
.l76_2:
    mov w23, #16
    b .l76_3
.l76_1:
    tst w23, #0xfffffffd
    b.ne .l76_4
    tbz w20, #1, .l76_4
    ldurb w9, [x10, #-2]
    cmp w9, #48
    b.ne .l76_4
    add x9, x24, x11
    ldurb w11, [x9, #-1]
    and w11, w11, #0xffffffdf
    cmp w11, #66
    b.ne .l76_4
    ldrb w11, [x9]
    and w11, w11, #0xfe
    cmp w11, #48
    b.ne .l76_4
    mov w23, #2
    b .l76_3
.l76_4:
    sub x9, x10, #2
    cbnz w23, .l76_3
    ldurb w10, [x10, #-2]
    mov w11, #8
    cmp w10, #48
    mov w10, #10
    csel w23, w11, w10, eq
.l76_3:
    sxtw x12, w23
    mov w11, wzr
    mov x10, xzr
    mov w13, #99
.l76_5:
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
    b.hs .l76_6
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
    b .l76_5
.l76_6:
    cbz x21, .l76_7
    str x22, [x21]
.l76_7:
    cmp w8, #45
    cset w9, eq
    and w9, w20, w9
    add x12, x9, x19
    cbnz w11, .l76_8
    cmp x10, x12
    b.hi .l76_8
    cmp w8, #45
    cneg x0, x10, eq
    b .l76_9
.l76_8:
    adrp x8, __lasm_errno
    mov w10, #34
    cmp w9, #0
    str w10, [x8, :lo12:__lasm_errno]
    csneg x0, x19, x12, eq
.l76_9:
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
    b.lo .l88_0
    cbz x23, .l88_0
    cbz x20, .l88_0
    lsl x8, x23, #1
    mov w10, #1
    mov x28, x20
    stp x19, x21, [sp, #8]
    stp x20, x8, [sp, #24]
    str x24, [sp, #40]
.l88_1:
    ldr x9, [sp, #32]
    mov x22, xzr
    mov x25, x28
    mov x28, x21
    str x25, [sp, #80]
    mul x9, x9, x10
    stp x9, x10, [sp, #48]
    lsl x9, x10, #1
    str x9, [sp, #64]
.l88_2:
    ldr x9, [sp, #64]
    add x8, x22, x10
    cmp x8, x24
    add x9, x22, x9
    csel x19, x8, x24, lo
    cmp x9, x24
    str x9, [sp, #72]
    csel x24, x9, x24, lo
    cmp x22, x24
    b.hs .l88_3
    ldr x20, [sp, #80]
    mov x21, x19
    mov x26, x22
.l88_4:
    cmp x21, x24
    b.ne .l88_5
    madd x0, x22, x23, x25
    add x29, x26, #1
    mov x27, x24
    b .l88_6
.l88_5:
    cmp x26, x19
    b.hs .l88_7
    madd x0, x26, x23, x28
    ldr x8, [sp, #88]
    madd x1, x21, x23, x28
    blr x8
    cmp w0, #1
    b.lt .l88_8
    add x27, x21, #1
    mov x0, x20
    b .l88_9
.l88_7:
    madd x0, x22, x23, x25
    add x27, x21, #1
.l88_9:
    mov x29, x26
    mov x26, x21
.l88_6:
    madd x1, x26, x23, x28
    mov x2, x23
    bl memcpy
    add x22, x22, #1
    add x20, x20, x23
    mov x21, x27
    cmp x22, x24
    mov x26, x29
    b.lo .l88_4
    b .l88_3
.l88_8:
    add x29, x26, #1
    mov x27, x21
    mov x0, x20
    b .l88_6
.l88_3:
    ldp x24, x8, [sp, #40]
    ldr x10, [sp, #56]
    ldp x22, x9, [sp, #72]
    cmp x22, x24
    add x9, x9, x8
    str x9, [sp, #80]
    b.lo .l88_2
    ldr x10, [sp, #64]
    mov x21, x25
    cmp x10, x24
    b.lo .l88_1
    ldp x0, x20, [sp, #16]
    cmp x25, x0
    b.eq .l88_10
    ldr x2, [sp, #8]
    mov x1, x25
    bl memcpy
    b .l88_10
.l88_0:
    cbz x20, .l88_11
.l88_10:
    sub x0, x20, #16
    ldp x20, x19, [sp, #176]
    ldp x22, x21, [sp, #160]
    ldp x24, x23, [sp, #144]
    ldp x26, x25, [sp, #128]
    ldp x28, x27, [sp, #112]
    ldp x29, x30, [sp, #96]
    add sp, sp, #192
    b __lasm_release
.l88_11:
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
    cbz x2, .l89_0
    mov x19, x4
    mov x20, x3
    mov x23, x2
    mov x21, x1
    mov x22, x0
.l89_1:
    lsr x8, x23, #1
    mov x0, x22
    madd x24, x8, x20, x21
    mov x1, x24
    blr x19
    cbz w0, .l89_2
    cmp w0, #0
    add x9, x24, x20
    cset w8, gt
    csel x21, x9, x21, gt
    sub x8, x23, x8
    lsr x23, x8, #1
    cmp x8, #1
    b.hi .l89_1
.l89_0:
    mov x24, xzr
.l89_2:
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
.l90_0:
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
    b.ne .l90_0
    stp x30, x19, [sp, #-16]!
    adrp x8, __lasm_random_at
    mov w9, #3
    mov w19, #310
    str w9, [x8, :lo12:__lasm_random_at]
.l90_1:
    bl rand
    subs w19, w19, #1
    b.ne .l90_1
    ldp x30, x19, [sp], #16
    ret

rand:
    stp x30, x19, [sp, #-16]!
    adrp x19, __lasm_random
    add x19, x19, :lo12:__lasm_random
    ldp w8, w9, [x19]
    orr w8, w8, w9
    cbnz w8, .l91_0
    mov w0, #1
    bl srand
.l91_0:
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

__lasm_hook_count:
    .word 0
    .balign 4

__lasm_hooks:
    .zero 256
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

fwrite:
    mul x11, x2, x1
    mov x9, x1
    mov x10, x0
    mov x8, xzr
.l101_0:
    mov x12, x8
    subs x2, x11, x8
    b.ls .l101_1
    mov w8, #64
    mov x0, x3
    add x1, x10, x12
    svc #0
    cmp x0, #0
    add x8, x0, x12
    b.gt .l101_0
.l101_1:
    cbz x9, .l101_2
    udiv x0, x12, x9
    ret
.l101_2:
    mov x0, xzr
    ret

fputc:
    sub sp, sp, #16
    mov x9, x1
    mov w8, #1
    strb w0, [sp, #12]
.l102_0:
    mov w10, w8
    tbz w8, #0, .l102_1
    mov w8, #64
    mov x0, x9
    add x1, sp, #12
    mov w2, #1
    svc #0
    cmp x0, #0
    mov w8, wzr
    b.gt .l102_0
.l102_1:
    ldrb w8, [sp, #12]
    tst w10, #0x1
    csinv w0, w8, wzr, eq
    add sp, sp, #16
    ret

putc:
    sub sp, sp, #16
    mov x9, x1
    mov w8, #1
    strb w0, [sp, #12]
.l103_0:
    mov w10, w8
    tbz w8, #0, .l103_1
    mov w8, #64
    mov x0, x9
    add x1, sp, #12
    mov w2, #1
    svc #0
    cmp x0, #0
    mov w8, wzr
    b.gt .l103_0
.l103_1:
    ldrb w8, [sp, #12]
    tst w10, #0x1
    csinv w0, w8, wzr, eq
    add sp, sp, #16
    ret

putchar:
    sub sp, sp, #16
    mov w8, #1
    strb w0, [sp, #12]
.l104_0:
    mov w9, w8
    tbz w8, #0, .l104_1
    mov w8, #64
    mov w0, #1
    add x1, sp, #12
    mov w2, #1
    svc #0
    cmp x0, #0
    mov w8, wzr
    b.gt .l104_0
.l104_1:
    ldrb w8, [sp, #12]
    tst w9, #0x1
    csinv w0, w8, wzr, eq
    add sp, sp, #16
    ret

fputs:
    str x30, [sp, #-32]!
    stp x20, x19, [sp, #16]
    mov x19, x1
    mov x20, x0
    bl strlen
    mov x9, x0
    mov x8, xzr
.l105_0:
    mov x10, x8
    subs x2, x9, x8
    b.ls .l105_1
    mov w8, #64
    mov x0, x19
    add x1, x20, x10
    svc #0
    cmp x0, #0
    add x8, x0, x10
    b.gt .l105_0
.l105_1:
    ldp x20, x19, [sp, #16]
    cmp x9, x10
    mov w8, #1
    cneg w0, w8, ne
    ldr x30, [sp], #32
    ret

fflush:
    mov w0, wzr
    ret

__lasm_put:
    str x30, [sp, #-32]!
    ldr x8, [x0, #24]
    stp x20, x19, [sp, #16]
    mov x20, x0
    ldr x0, [x0, #8]
    mov x19, x2
    mov x9, x1
    add x8, x8, x2
    str x8, [x20, #24]
    cbz x0, .l107_0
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
    b .l107_1
.l107_0:
    ldr x11, [x20, #32]
    add x8, x11, x19
    cmp x8, #257
    b.lo .l107_2
    mov x12, x20
    mov x13, xzr
    ldr x10, [x12], #40
.l107_3:
    subs x2, x11, x13
    b.ls .l107_4
    mov x0, x10
    add x1, x12, x13
    mov w8, #64
    svc #0
    cmp x0, #0
    add x13, x0, x13
    b.gt .l107_3
.l107_4:
    mov x11, xzr
    str xzr, [x20, #32]
.l107_2:
    cmp x19, #257
    b.lo .l107_5
    ldr x10, [x20]
    mov x11, xzr
.l107_6:
    subs x2, x19, x11
    b.ls .l107_1
    mov x0, x10
    add x1, x9, x11
    mov w8, #64
    svc #0
    cmp x0, #1
    add x11, x0, x11
    b.ge .l107_6
    b .l107_1
.l107_5:
    add x8, x20, x11
    mov x1, x9
    mov x2, x19
    add x0, x8, #40
    bl memcpy
    ldr x8, [x20, #32]
    add x8, x8, x19
    str x8, [x20, #32]
.l107_1:
    ldp x20, x19, [sp, #16]
    ldr x30, [sp], #32
    ret

__lasm_repeat:
    str x30, [sp, #-32]!
    cmp x2, #1
    stp x20, x19, [sp, #16]
    strb w1, [sp, #12]
    b.lt .l108_0
    mov x19, x0
    add x20, x2, #1
.l108_1:
    add x1, sp, #12
    mov x0, x19
    mov w2, #1
    bl __lasm_put
    sub x20, x20, #1
    cmp x20, #1
    b.hi .l108_1
.l108_0:
    ldp x20, x19, [sp, #16]
    ldr x30, [sp], #32
    ret

puts:
    sub sp, sp, #336
    stp x20, x19, [sp, #320]
    add x20, sp, #8
    mov x19, x0
    add x0, x20, #8
    mov w1, wzr
    mov w2, #288
    stp x29, x30, [sp, #304]
    bl memset
    mov w8, #1
    mov x0, x19
    str x8, [sp, #8]
    bl strlen
    mov x2, x0
    add x0, sp, #8
    mov x1, x19
    bl __lasm_put
    adrp x1, .l109_0
    add x1, x1, :lo12:.l109_0
    add x0, sp, #8
    mov w2, #1
    bl __lasm_put
    ldr x11, [sp, #40]
    ldr x9, [sp, #8]
    mov x10, xzr
    add x12, x20, #40
.l109_1:
    subs x2, x11, x10
    b.ls .l109_2
    mov x0, x9
    add x1, x12, x10
    mov w8, #64
    svc #0
    cmp x0, #0
    add x10, x0, x10
    b.gt .l109_1
.l109_2:
    ldp x20, x19, [sp, #320]
    ldr w0, [sp, #32]
    ldp x29, x30, [sp, #304]
    add sp, sp, #336
    ret
    .section .rodata
.l109_0:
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
    mov x24, x3
    mov x23, x2
    stp x20, x19, [sp, #64]
    mov x19, x6
    mov x20, x5
    bl strlen
    add x8, x22, x19
    mov x25, x0
    add x8, x8, x0
    mov x0, x21
    sub x23, x23, x8
    tbnz w26, #0, .l110_0
    mov w1, #32
    mov x2, x23
    bl __lasm_repeat
    mov x0, x21
    mov x1, x24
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
.l110_0:
    mov x1, x24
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
    mov x2, x23
    mov w1, #32
    ldp x20, x19, [sp, #64]
    ldp x22, x21, [sp, #48]
    ldp x24, x23, [sp, #32]
    ldp x26, x25, [sp, #16]
    ldr x30, [sp], #80
    b __lasm_repeat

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
    cbz w8, .l111_0
    ldr w10, [x0, #16]
    lsr w13, w10, #31
    tbz w10, #31, .l111_1
    tbnz w9, #0, .l111_1
    add x11, sp, #16
.l111_2:
    mov x8, xzr
.l111_3:
    add x12, x11, x8
    add x8, x8, #4
    ldr w13, [x12, #4]
    cmp x8, #12
    extr w9, w13, w9, #1
    str w9, [x12]
    mov w9, w13
    b.ne .l111_3
    ldr w8, [sp, #28]
    cmn w10, #1
    cset w13, lt
    cmn w10, #2
    lsr w8, w8, #1
    str w8, [sp, #28]
    add w8, w10, #1
    b.gt .l111_4
    ldr w9, [sp, #16]
    mov w10, w8
    tbz w9, #0, .l111_2
    b .l111_4
.l111_0:
    mov w8, #48
    mov w0, #1
    strb w8, [x1]
    mov w8, #1
    b .l111_5
.l111_1:
    mov w8, w10
.l111_4:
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
.l111_6:
    mov x16, x17
    ldr w17, [x14, x17, lsl #2]
    cmp w9, #1
    lsr x18, x17, #16
    b.lt .l111_7
    mov w0, w9
    add x3, sp, #32
.l111_8:
    ldr w4, [x3]
    subs x0, x0, #1
    add x4, x18, x4, lsl #16
    lsr x18, x4, #9
    umulh x18, x18, x12
    lsr x18, x18, #11
    msub w4, w18, w11, w4
    str w4, [x3], #4
    b.ne .l111_8
.l111_7:
    cbz x18, .l111_9
    umulh x0, x18, x10
    msub w18, w0, w11, w18
    add w0, w9, #1
    str w18, [x15, w9, sxtw #2]
    mov w9, w0
.l111_9:
    cmp w9, #1
    and x17, x17, #0xffff
    b.lt .l111_10
    mov w18, w9
    add x0, sp, #32
.l111_11:
    ldr w3, [x0]
    subs x18, x18, #1
    add x3, x17, x3, lsl #16
    lsr x17, x3, #9
    umulh x17, x17, x12
    lsr x17, x17, #11
    msub w3, w17, w11, w3
    str w3, [x0], #4
    b.ne .l111_11
.l111_10:
    cbz x17, .l111_12
    umulh x18, x17, x10
    msub w17, w18, w11, w17
    add w18, w9, #1
    str w17, [x15, w9, sxtw #2]
    mov w9, w18
.l111_12:
    sub x17, x16, #1
    cbnz x16, .l111_6
    tbz w13, #0, .l111_13
    cmn w8, #12
    neg w13, w8
    b.gt .l111_14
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
.l111_15:
    cmp w9, #1
    b.lt .l111_16
    mov x0, xzr
    mov w3, w9
    add x5, sp, #32
.l111_17:
    ldr w4, [x5]
    subs x3, x3, #1
    umaddl x4, w4, w15, x0
    lsr x0, x4, #9
    umulh x0, x0, x12
    lsr x0, x0, #11
    msub w6, w0, w11, w4
    str w6, [x5], #4
    b.ne .l111_17
    cmp x4, x11
    b.lo .l111_16
    umulh x3, x0, x10
    cmp x4, x14
    msub w3, w3, w16, w0
    add w0, w9, #1
    str w3, [x17, w9, uxtw #2]
    b.ls .l111_18
    lsr x3, x4, #18
    add w9, w9, #2
    umulh x3, x3, x18
    lsr x3, x3, #24
    str w3, [x17, w0, uxtw #2]
    b .l111_16
.l111_18:
    mov w9, w0
.l111_16:
    sub w0, w13, #12
    cmp w13, #23
    mov w13, w0
    b.gt .l111_15
    b .l111_19
.l111_13:
    cmp w8, #29
    b.lt .l111_20
    mov x13, #-1486618625
    mov x16, #18703
    mov w14, #51712
    movk x13, #46771, lsl #32
    movk x16, #30535, lsl #16
    movk w14, #15258, lsl #16
    movk x13, #3552, lsl #48
    add x15, sp, #32
    movk x16, #18889, lsl #32
.l111_21:
    cmp w9, #1
    b.lt .l111_22
    mov x17, xzr
    mov w0, w9
    add x3, sp, #32
.l111_23:
    ldr w18, [x3]
    subs x0, x0, #1
    add x18, x17, x18, lsl #29
    lsr x17, x18, #9
    umulh x17, x17, x12
    lsr x17, x17, #11
    msub w4, w17, w11, w18
    str w4, [x3], #4
    b.ne .l111_23
    cmp x18, x11
    b.lo .l111_22
    umulh x0, x17, x10
    cmp x18, x13
    msub w0, w0, w14, w17
    add w17, w9, #1
    str w0, [x15, w9, uxtw #2]
    b.ls .l111_24
    lsr x18, x18, #18
    add w9, w9, #2
    umulh x18, x18, x16
    lsr x18, x18, #24
    str w18, [x15, w17, uxtw #2]
    b .l111_22
.l111_24:
    mov w9, w17
.l111_22:
    sub w17, w8, #29
    cmp w8, #57
    mov w8, w17
    b.gt .l111_21
    b .l111_25
.l111_14:
    mov w0, w13
.l111_19:
    mov w14, #1
    cbz w0, .l111_26
.l111_27:
    add w14, w14, w14, lsl #2
    subs w0, w0, #1
    b.ne .l111_27
.l111_26:
    cmp w9, #1
    b.lt .l111_28
    mov x13, xzr
    mov w15, w9
    add x17, sp, #32
.l111_29:
    ldr w16, [x17]
    subs x15, x15, #1
    umaddl x16, w14, w16, x13
    lsr x13, x16, #9
    umulh x13, x13, x12
    lsr x13, x13, #11
    msub w18, w13, w11, w16
    str w18, [x17], #4
    b.ne .l111_29
    cmp x16, x11
    b.lo .l111_30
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
    b .l111_31
.l111_20:
    mov w17, w8
.l111_25:
    cmp w9, #1
    b.lt .l111_32
    mov x13, xzr
    mov w8, w17
    mov w15, w9
    add x16, sp, #32
.l111_33:
    ldr w14, [x16]
    subs x15, x15, #1
    lsl x14, x14, x8
    add x14, x14, x13
    lsr x13, x14, #9
    umulh x13, x13, x12
    lsr x13, x13, #11
    msub w17, w13, w11, w14
    str w17, [x16], #4
    b.ne .l111_33
    cmp x14, x11
    b.hs .l111_34
    mov w8, wzr
    b .l111_30
.l111_32:
    mov w8, wzr
.l111_28:
    mov w0, wzr
    b .l111_35
.l111_34:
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
.l111_31:
    add w11, w9, #1
    b.ls .l111_36
    umulh x10, x13, x10
    add w9, w9, #2
    add x12, sp, #32
    str w10, [x12, w11, sxtw #2]
.l111_30:
    mov w11, w9
.l111_36:
    mov w9, w11
    mov w11, #52429
    mov w0, wzr
    add x10, sp, #32
    movk w11, #52428, lsl #16
    mov w12, #10
    add x13, sp, #7
.l111_37:
    mov x14, x9
    sub x9, x9, #1
    mov w15, #8
    ldr w16, [x10, x9, lsl #2]
.l111_38:
    umull x17, w16, w11
    lsr x17, x17, #35
    msub w16, w17, w12, w16
    orr w16, w16, #0x30
    strb w16, [x13, x15]
    sub x15, x15, #1
    cmn x15, #1
    mov w16, w17
    b.ne .l111_38
    cbz w0, .l111_39
    mov x15, xzr
    b .l111_40
.l111_39:
    mov x16, xzr
.l111_41:
    ldrb w15, [x13, x16]
    cmp w15, #48
    b.ne .l111_42
    add x15, x16, #1
    cmp x16, #8
    mov x16, x15
    b.lo .l111_41
    b .l111_43
.l111_42:
    mov x15, x16
.l111_43:
    cmp w15, #8
    b.hi .l111_44
.l111_40:
    add x16, x1, w0, sxtw
    sub w17, w0, w15
    and x15, x15, #0xffffffff
    add w0, w17, #9
.l111_45:
    ldrb w17, [x13, x15]
    add x15, x15, #1
    cmp x15, #9
    strb w17, [x16], #1
    b.ne .l111_45
.l111_44:
    cmp x14, #1
    b.gt .l111_37
.l111_35:
    add w8, w0, w8
.l111_5:
    str w8, [x2]
    add sp, sp, #1, lsl #12
    add sp, sp, #1136
    ldr x29, [sp], #16
    ret

__lasm_float:
    stp x29, x30, [sp, #-96]!
    stp x28, x27, [sp, #16]
    stp x26, x25, [sp, #32]
    stp x24, x23, [sp, #48]
    stp x22, x21, [sp, #64]
    stp x20, x19, [sp, #80]
    sub sp, sp, #2, lsl #12
    sub sp, sp, #3536
    ldr w9, [x1, #20]
    mov x19, x4
    mov w20, w3
    mov x8, x1
    mov w24, w2
    mov x21, x0
    cbz w9, .l112_0
    adrp x22, .l112_1
    add x22, x22, :lo12:.l112_1
    b .l112_2
.l112_0:
    tbnz w20, #1, .l112_3
    adrp x9, .l112_4
    add x9, x9, :lo12:.l112_4
    tst w20, #0x4
    adrp x10, .l112_5
    add x10, x10, :lo12:.l112_5
    csel x22, x10, x9, eq
    b .l112_2
.l112_3:
    adrp x22, .l112_6
    add x22, x22, :lo12:.l112_6
.l112_2:
    ldr w9, [x8, #24]
    cbz w9, .l112_7
    adrp x8, .l112_8
    add x8, x8, :lo12:.l112_8
    adrp x10, .l112_9
    add x10, x10, :lo12:.l112_9
    adrp x11, .l112_10
    add x11, x11, :lo12:.l112_10
    cmp w9, #1
    adrp x9, .l112_11
    add x9, x9, :lo12:.l112_11
    csel x8, x10, x8, eq
    csel x9, x9, x11, eq
    tst w20, #0x20
    csel x5, x9, x8, eq
    mov x0, x21
    mov w1, w20
    mov x2, x19
    mov x3, x22
    mov x4, xzr
    mov w6, #3
    add sp, sp, #2, lsl #12
    add sp, sp, #3536
    ldp x20, x19, [sp, #80]
    ldp x22, x21, [sp, #64]
    ldp x24, x23, [sp, #48]
    ldp x26, x25, [sp, #32]
    ldp x28, x27, [sp, #16]
    ldp x29, x30, [sp], #96
    b __lasm_field
.l112_7:
    cmp x5, #0
    mov w9, #6
    add x1, sp, #28
    add x2, sp, #16
    mov x0, x8
    csel x25, x9, x5, lt
    bl __lasm_digits
    ldrb w8, [sp, #28]
    cmp w24, #103
    mov w23, w0
    b.ne .l112_12
    cmp x25, #1
    csinc x9, x25, xzr, hi
    cmp w23, w9
    b.le .l112_13
    tbnz w9, #31, .l112_14
    add x10, sp, #28
    add x11, x10, w9, uxtw
    ldrb w10, [x11]
    cmp w10, #53
    cset w10, hi
    b.ne .l112_15
    cbz w9, .l112_16
    ldurb w10, [x11, #-1]
    and w10, w10, #0x1
    b .l112_17
.l112_12:
    ldr w9, [sp, #16]
    cmp w24, #101
    b.eq .l112_18
    cmp w8, #48
    b.ne .l112_18
    mov x24, xzr
    mov w26, w9
    b .l112_19
.l112_18:
    sxtw x11, w9
    add x10, x25, #1
    cmp w24, #101
    mov w12, w23
    add x11, x25, x11
    sxtw x12, w12
    csel x11, x10, x11, eq
    cmp x11, w23, sxtw
    csel x11, x11, x12, lt
    cmp w23, w11
    b.le .l112_20
    tbnz w11, #31, .l112_21
    add x12, sp, #28
    add x13, x12, w11, uxtw
    ldrb w12, [x13]
    cmp w12, #53
    cset w12, hi
    b.ne .l112_22
    cbz w11, .l112_23
    ldurb w12, [x13, #-1]
    and w12, w12, #0x1
    b .l112_24
.l112_20:
    mov w11, w23
    b .l112_25
.l112_14:
    mov w10, #48
    mov w23, wzr
    strb w10, [sp, #28]
    b .l112_13
.l112_21:
    mov w12, #48
    mov w11, wzr
    strb w12, [sp, #28]
    b .l112_25
.l112_16:
    mov w10, wzr
.l112_17:
    add w11, w9, #1
    cmp w11, w23
    b.ge .l112_15
    cbnz w10, .l112_15
    add x10, sp, #28
    add x10, x10, w11, uxtw
    add w11, w9, #2
.l112_26:
    ldrb w12, [x10], #1
    cmp w23, w11
    b.le .l112_27
    cmp w12, #48
    add w11, w11, #1
    b.eq .l112_26
.l112_27:
    cmp w12, #48
    cset w10, ne
.l112_15:
    mov w23, w9
    cbz w10, .l112_13
    cbz w9, .l112_28
    and x10, x9, #0xffffffff
    add x11, sp, #28
    mov w12, #48
    sub x10, x10, #1
.l112_29:
    ldrb w13, [x11, x10]
    cmp w13, #57
    b.ne .l112_30
    sub x14, x10, #1
    mov w13, w10
    strb w12, [x11, x10]
    mov x10, x14
    cbnz w13, .l112_29
    mov w10, #49
    strb w10, [sp, #28]
    cbz w9, .l112_31
    cmp w9, #1
    add x11, sp, #28
    mov w12, #48
    csinc w10, w9, wzr, gt
    orr x11, x11, #0x1
.l112_32:
    subs x10, x10, #1
    strb w12, [x11], #1
    b.ne .l112_32
    b .l112_31
.l112_28:
    mov w10, #49
    strb w10, [sp, #28]
.l112_31:
    ldr w10, [sp, #16]
    add w23, w9, #1
    add w10, w10, #1
    str w10, [sp, #16]
    b .l112_13
.l112_30:
    add x11, sp, #28
    add w12, w13, #1
    mov w23, w9
    strb w12, [x11, x10]
.l112_13:
    cmp x9, w23, sxtw
    csel w23, w9, w23, lt
    tbnz w20, #3, .l112_33
    cmp w23, #2
    b.lt .l112_33
    add x10, sp, #28
    sub x10, x10, #1
.l112_34:
    ldrb w11, [x10, x23]
    cmp w11, #48
    b.ne .l112_33
    sub x23, x23, #1
    add x11, x23, #1
    cmp x11, #2
    b.hi .l112_34
    mov w23, #1
.l112_33:
    mov w10, w23
    ldr w26, [sp, #16]
    tst w20, #0x8
    sxtw x10, w10
    csel x10, x10, x9, eq
    cmn w26, #3
    b.lt .l112_35
    sxtw x11, w26
    cmp x9, x11
    b.ge .l112_36
.l112_35:
    sub x25, x10, #1
    b .l112_37
.l112_36:
    subs x8, x10, x11
    mov x24, xzr
    csel x25, x8, xzr, gt
    b .l112_19
.l112_23:
    mov w12, wzr
.l112_24:
    add w13, w11, #1
    cmp w13, w23
    b.ge .l112_22
    cbnz w12, .l112_22
    add x12, sp, #28
    add x12, x12, w13, uxtw
    add w13, w11, #2
.l112_38:
    ldrb w14, [x12], #1
    cmp w23, w13
    b.le .l112_39
    cmp w14, #48
    add w13, w13, #1
    b.eq .l112_38
.l112_39:
    cmp w14, #48
    cset w12, ne
.l112_22:
    cbz w12, .l112_25
    cbz w11, .l112_40
    and x12, x11, #0xffffffff
    add x13, sp, #28
    mov w14, #48
    sub x12, x12, #1
.l112_41:
    ldrb w15, [x13, x12]
    cmp w15, #57
    b.ne .l112_42
    sub x16, x12, #1
    mov w15, w12
    strb w14, [x13, x12]
    mov x12, x16
    cbnz w15, .l112_41
    mov w12, #49
    strb w12, [sp, #28]
    cbz w11, .l112_43
    cmp w11, #1
    add x13, sp, #28
    mov w14, #48
    csinc w12, w11, wzr, gt
    orr x13, x13, #0x1
.l112_44:
    subs x12, x12, #1
    strb w14, [x13], #1
    b.ne .l112_44
    b .l112_43
.l112_40:
    mov w12, #49
    strb w12, [sp, #28]
.l112_43:
    add w9, w9, #1
    add w11, w11, #1
    b .l112_25
.l112_42:
    add x13, sp, #28
    add w14, w15, #1
    strb w14, [x13, x12]
.l112_25:
    cmp w24, #101
    b.ne .l112_45
    cmp x10, w11, sxtw
    mov w26, w9
    csel w23, w10, w11, lt
.l112_37:
    sub w10, w26, #1
    cmp w8, #48
    and w8, w20, #0x20
    mov w11, #101
    csel w10, wzr, w10, eq
    mov w12, #43
    eor w8, w8, w11
    cmp w10, #0
    mov w11, #45
    strb w8, [sp, #20]
    csel w11, w11, w12, lt
    cneg w8, w10, mi
    mov w10, #52429
    mov x9, xzr
    strb w11, [sp, #21]
    movk w10, #52428, lsl #16
    mov w11, #10
    add x12, sp, #10
.l112_46:
    mov w13, w8
    umull x8, w8, w10
    mov x15, x9
    add x9, x9, #1
    lsr x8, x8, #35
    msub w14, w8, w11, w13
    orr w14, w14, #0x30
    strb w14, [x12, x15]
    cbz x15, .l112_46
    sub w13, w13, #10
    cmn w13, #19
    b.lo .l112_46
    add x8, sp, #20
    mov x11, xzr
    add x10, sp, #10
    orr x8, x8, #0x2
.l112_47:
    add x12, x10, x11
    add x13, x9, x11
    sub x11, x11, #1
    add x12, x12, x9
    cmp x13, #1
    ldurb w12, [x12, #-1]
    strb w12, [x8], #1
    b.ne .l112_47
    mov w8, #2
    mov w26, #1
    sub w24, w8, w11
.l112_19:
    ubfx w8, w20, #3, #1
    cmp x25, #0
    mov x0, x22
    csinc w28, w8, wzr, eq
    cmp w26, #1
    csinc w27, w26, wzr, gt
    bl strlen
    add x8, x24, x25
    mov w9, #17
    add x8, x8, x0
    ands w29, w20, w9
    add x8, x8, x27
    add x27, x8, x28
    b.ne .l112_48
    sub x2, x19, x27
    mov x0, x21
    mov w1, #32
    bl __lasm_repeat
.l112_48:
    mov x0, x22
    bl strlen
    mov x2, x0
    mov x0, x21
    mov x1, x22
    bl __lasm_put
    cmp w29, #16
    b.ne .l112_49
    sub x2, x19, x27
    mov x0, x21
    mov w1, #48
    bl __lasm_repeat
.l112_49:
    cmp w26, #1
    b.lt .l112_50
    cmp w23, w26
    add x1, sp, #28
    mov x0, x21
    csel w22, w23, w26, lt
    sxtw x2, w22
    bl __lasm_put
    mov w8, w26
    mov x0, x21
    mov w1, #48
    sub x2, x8, w22, sxtw
    bl __lasm_repeat
    cbz w28, .l112_51
.l112_52:
    adrp x1, .l112_53
    add x1, x1, :lo12:.l112_53
    mov x0, x21
    mov w2, #1
    bl __lasm_put
.l112_51:
    neg w8, w26
    mov x0, x21
    mov w1, #48
    and w8, w8, w26, asr #31
    sxtw x9, w8
    cmp x25, w8, sxtw
    csel x22, x25, x9, lt
    mov x2, x22
    bl __lasm_repeat
    mov w8, w23
    bic w9, w26, w26, asr #31
    mov x0, x21
    sxtw x8, w8
    cmp w23, w9
    sub x23, x25, x22
    sub x8, x8, x9
    csel x8, x8, xzr, gt
    cmp x8, x23
    csel x22, x8, x23, lt
    add x8, sp, #28
    add x1, x8, x9
    mov x2, x22
    bl __lasm_put
    sub x2, x23, x22
    mov x0, x21
    mov w1, #48
    bl __lasm_repeat
    add x1, sp, #20
    mov x0, x21
    mov x2, x24
    bl __lasm_put
    tbz w20, #0, .l112_54
    sub x2, x19, x27
    mov x0, x21
    mov w1, #32
    bl __lasm_repeat
.l112_54:
    add sp, sp, #2, lsl #12
    add sp, sp, #3536
    ldp x20, x19, [sp, #80]
    ldp x22, x21, [sp, #64]
    ldp x24, x23, [sp, #48]
    ldp x26, x25, [sp, #32]
    ldp x28, x27, [sp, #16]
    ldp x29, x30, [sp], #96
    ret
.l112_50:
    adrp x1, .l112_55
    add x1, x1, :lo12:.l112_55
    mov x0, x21
    mov w2, #1
    bl __lasm_put
    cbnz w28, .l112_52
    b .l112_51
.l112_45:
    mov x24, xzr
    mov w26, w9
    mov w23, w11
    b .l112_19
    .section .rodata
.l112_1:
    .asciz "-"
.l112_4:
    .asciz " "
.l112_5:
    .zero 1
.l112_6:
    .asciz "+"
.l112_8:
    .asciz "NAN"
.l112_9:
    .asciz "INF"
.l112_10:
    .asciz "nan"
.l112_11:
    .asciz "inf"
.l112_53:
    .asciz "."
.l112_55:
    .asciz "0"
    .balign 4

__lasm_hexfloat:
    sub sp, sp, #176
    ldr w10, [x1, #20]
    ands w8, w2, #0x20
    adrp x9, .l113_0
    add x9, x9, :lo12:.l113_0
    and w11, w2, #0x6
    adrp x12, .l113_1
    add x12, x12, :lo12:.l113_1
    stp x22, x21, [sp, #144]
    mov x21, x3
    stp x20, x19, [sp, #160]
    mov w20, w2
    mov x19, x0
    orr w11, w10, w11
    csel x9, x12, x9, eq
    str x30, [sp, #96]
    stp x26, x25, [sp, #112]
    stp x24, x23, [sp, #128]
    str wzr, [sp, #108]
    cbz w11, .l113_2
    tst w20, #0x2
    mov w11, #43
    mov w12, #32
    csel w11, w12, w11, eq
    cmp w10, #0
    mov w10, #45
    csel w10, w11, w10, eq
    mov w13, #1
    strb w10, [sp, #108]
    b .l113_3
.l113_2:
    mov w13, wzr
.l113_3:
    ldp w12, w14, [x1, #8]
    mov w13, w13
    add x15, sp, #108
    mov x10, xzr
    orr x13, x13, x15
    mov w15, #48
    mov w11, wzr
    orr w12, w14, w12
    mov w14, #52
    strb w15, [x13]
    cmp w12, #0
    mov w12, #112
    eor w15, w8, #0x78
    csel w12, w14, w12, eq
    strb w15, [x13, #1]
    lsr w14, w12, #5
    and w16, w12, #0x1c
    ldr w14, [x1, w14, uxtw #2]
    lsr w14, w14, w16
    and w13, w14, #0xf
.l113_4:
    ldr w15, [x1, x10]
    add x10, x10, #4
    cmp w15, #0
    cset w15, ne
    cmp x10, #16
    orr w11, w11, w15
    b.ne .l113_4
    lsr w10, w12, #2
    mov x15, xzr
    sub w16, w12, #4
    add x17, sp, #27
.l113_5:
    add w18, w16, #31
    cmp w16, #0
    and w0, w16, #0x1c
    csel w18, w18, w16, lt
    sub w16, w16, #4
    asr w18, w18, #5
    ldr w18, [x1, w18, sxtw #2]
    lsr w18, w18, w0
    add x0, x15, #1
    cmp x10, x0
    and w18, w18, #0xf
    strb w18, [x17, x15]
    mov x15, x0
    b.ne .l113_5
    tbnz x4, #63, .l113_6
    cmp x10, x4
    b.ls .l113_7
    add x15, sp, #27
    cbz w4, .l113_8
    sub w14, w4, #1
    ldrb w14, [x15, w14, uxtw]
.l113_8:
    add w16, w4, #1
    ldrb w15, [x15, x4]
    and w14, w14, #0x1
    cmp w16, w10
    b.ge .l113_9
    add x17, sp, #27
    mov w18, wzr
    add x17, x17, w16, uxtw
.l113_10:
    ldrb w0, [x17], #1
    add w16, w16, #1
    cmp w10, w16
    orr w18, w18, w0
    b.gt .l113_10
    cmp w18, #0
    cset w10, ne
    b .l113_11
.l113_6:
    add x14, sp, #27
    sub x14, x14, #1
.l113_12:
    cbz x10, .l113_7
    ldrb w16, [x14, x10]
    sub x15, x10, #1
    mov x10, x15
    cbz w16, .l113_12
    add w10, w15, #1
    b .l113_7
.l113_9:
    mov w10, wzr
.l113_11:
    cmp w15, #8
    b.hi .l113_13
    cmp w14, #0
    csinc w10, w10, wzr, eq
    cmp w15, #8
    b.ne .l113_14
    cbz w10, .l113_14
.l113_13:
    cbz w4, .l113_15
    add x14, sp, #27
    and x10, x4, #0xffffffff
    sub x14, x14, #1
.l113_16:
    ldrb w15, [x14, x10]
    cmp w15, #15
    b.ne .l113_17
    sub x15, x10, #1
    strb wzr, [x14, x10]
    mov x10, x15
    cbnz x15, .l113_16
.l113_15:
    add w13, w13, #1
    b .l113_14
.l113_17:
    add x14, sp, #27
    add w15, w15, #1
    add x10, x14, x10
    sturb w15, [x10, #-1]
.l113_14:
    mov w10, w4
.l113_7:
    cbz w11, .l113_18
    ldr w11, [x1, #16]
    add w11, w11, w12
.l113_18:
    and w12, w13, #0xf
    cmp w13, #16
    add w13, w11, #4
    csinc w12, w12, wzr, ne
    csel w11, w13, w11, eq
    cmp x4, #0
    ldrb w12, [x9, w12, uxtw]
    strb w12, [sp, #56]
    b.gt .l113_19
    and w12, w20, #0x8
    orr w12, w10, w12
    cbnz w12, .l113_19
    mov w24, #1
    b .l113_20
.l113_19:
    mov w12, #46
    mov w24, #2
    strb w12, [sp, #57]
.l113_20:
    cmp w10, #1
    b.lt .l113_21
    mov w24, w24
    mov w12, w10
    add x13, sp, #27
    add x14, sp, #56
.l113_22:
    ldrb w15, [x13], #1
    subs x12, x12, #1
    ldrb w15, [x9, x15]
    strb w15, [x14, x24]
    add x24, x24, #1
    b.ne .l113_22
.l113_21:
    cmp w11, #0
    eor w8, w8, #0x70
    mov w12, #43
    mov w13, #45
    strb w8, [sp, #16]
    mov x9, xzr
    csel w8, w13, w12, lt
    cneg w12, w11, mi
    mov w11, #10
    strb w8, [sp, #17]
    mov w8, #52429
    add x13, sp, #10
    movk w8, #52428, lsl #16
.l113_23:
    umull x14, w12, w8
    cmp w12, #9
    lsr x14, x14, #35
    msub w15, w14, w11, w12
    orr w12, w15, #0x30
    strb w12, [x13, x9]
    add x9, x9, #1
    mov w12, w14
    b.hi .l113_23
    sxtw x8, w9
    add w22, w9, #2
    mov w11, #2
    add x9, sp, #10
    add x12, sp, #16
    sub x8, x8, #1
.l113_24:
    add x13, x11, #1
    ldrb w14, [x9, x8]
    sub x8, x8, #1
    cmp x22, x13
    strb w14, [x12, x11]
    mov x11, x13
    b.ne .l113_24
    subs x8, x4, w10, sxtw
    add x0, sp, #108
    csel x23, x8, xzr, gt
    bl strlen
    mov w8, #17
    add x25, x23, w24, uxtw
    add x9, x22, x0
    ands w26, w20, w8
    mov w24, w24
    sub x21, x21, x9
    b.ne .l113_25
    sub x2, x21, x25
    mov x0, x19
    mov w1, #32
    bl __lasm_repeat
.l113_25:
    add x0, sp, #108
    bl strlen
    mov x2, x0
    add x1, sp, #108
    mov x0, x19
    bl __lasm_put
    cmp w26, #16
    b.ne .l113_26
    sub x2, x21, x25
    mov x0, x19
    mov w1, #48
    bl __lasm_repeat
.l113_26:
    add x1, sp, #56
    mov x0, x19
    mov x2, x24
    bl __lasm_put
    mov x0, x19
    mov w1, #48
    mov x2, x23
    bl __lasm_repeat
    add x1, sp, #16
    mov x0, x19
    mov x2, x22
    bl __lasm_put
    tbz w20, #0, .l113_27
    sub x2, x21, x25
    mov x0, x19
    mov w1, #32
    bl __lasm_repeat
.l113_27:
    ldp x20, x19, [sp, #160]
    ldr x30, [sp, #96]
    ldp x22, x21, [sp, #144]
    ldp x24, x23, [sp, #128]
    ldp x26, x25, [sp, #112]
    add sp, sp, #176
    ret
    .section .rodata
.l113_0:
    .asciz "0123456789ABCDEF"
.l113_1:
    .asciz "0123456789abcdef"
    .balign 4

__lasm_print:
    sub sp, sp, #240
    stp x28, x27, [sp, #160]
    add x28, sp, #36
    stp x22, x21, [sp, #208]
    mov x22, #1073741824
    sub x8, x28, #1
    stp x29, x30, [sp, #144]
    mov w29, #1
    movk x22, #16673, lsl #32
    stp x26, x25, [sp, #176]
    mov x25, x1
    stp x24, x23, [sp, #192]
    mov w23, #10
    stp x20, x19, [sp, #224]
    mov x19, x2
    stp x8, x0, [sp]
.l114_0:
    add x20, x25, #2
    sub x21, x29, x25
    mov x27, x25
.l114_1:
    ldrb w8, [x27]
    cbz w8, .l114_2
    cmp w8, #37
    b.eq .l114_2
    add x27, x27, #1
    add x20, x20, #1
    sub x21, x21, #1
    b .l114_1
.l114_2:
    ldr x0, [sp, #8]
    sub x2, x27, x25
    mov x1, x25
    bl __lasm_put
    ldrb w8, [x27]
    cbz w8, .l114_3
    mov w24, wzr
.l114_4:
    ldurb w8, [x20, #-1]
    cmp w8, #42
    b.le .l114_5
    cmp w8, #48
    b.eq .l114_6
    cmp w8, #45
    b.eq .l114_7
    cmp w8, #43
    b.ne .l114_8
    mov w8, #2
    b .l114_9
.l114_5:
    cmp w8, #32
    b.eq .l114_10
    cmp w8, #35
    b.ne .l114_11
    mov w8, #8
    b .l114_9
.l114_10:
    mov w8, #4
    b .l114_9
.l114_6:
    mov w8, #16
    b .l114_9
.l114_7:
    mov w8, #1
.l114_9:
    orr w24, w8, w24
    add x20, x20, #1
    b .l114_4
.l114_11:
    cmp w8, #42
    b.ne .l114_8
    ldrsw x8, [x19, #24]
    tbz w8, #31, .l114_12
    add w9, w8, #8
    cmn w8, #8
    str w9, [x19, #24]
    b.hi .l114_12
    ldr x9, [x19, #8]
    add x8, x9, x8
    b .l114_13
.l114_8:
    mov x26, xzr
    sub x20, x20, #1
    b .l114_14
.l114_12:
    ldr x8, [x19]
    add x9, x8, #8
    str x9, [x19]
.l114_13:
    ldr w9, [x8]
    ldrb w8, [x20]
    cmp w9, #0
    orr w24, w24, w9, lsr #31
    cneg w26, w9, mi
.l114_14:
    sub w9, w8, #48
    cmp w9, #9
    b.hi .l114_15
.l114_16:
    mul x9, x26, x23
    ldrb w2, [x20, #1]!
    add x8, x9, w8, uxtw
    sub w9, w2, #48
    cmp w9, #10
    sub x26, x8, #48
    mov w8, w2
    b.lo .l114_16
    b .l114_17
.l114_15:
    mov w2, w8
.l114_17:
    cmp w2, #46
    b.ne .l114_18
    mov x9, x20
    ldrb w8, [x9, #1]!
    cmp w8, #42
    b.ne .l114_19
    ldrsw x8, [x19, #24]
    tbz w8, #31, .l114_20
    add w9, w8, #8
    cmn w8, #8
    str w9, [x19, #24]
    b.hi .l114_20
    ldr x9, [x19, #8]
    add x8, x9, x8
    b .l114_21
.l114_18:
    mov x5, #-1
    b .l114_22
.l114_19:
    mov x5, xzr
    mov x20, x9
    b .l114_23
.l114_20:
    ldr x8, [x19]
    add x9, x8, #8
    str x9, [x19]
.l114_21:
    ldrsw x5, [x8]
    ldrb w8, [x20, #2]!
.l114_23:
    sub w9, w8, #48
    cmp w9, #9
    b.hi .l114_24
.l114_25:
    mul x9, x5, x23
    ldrb w2, [x20, #1]!
    add x8, x9, w8, uxtw
    sub w9, w2, #48
    cmp w9, #10
    sub x5, x8, #48
    mov w8, w2
    b.lo .l114_25
    b .l114_22
.l114_24:
    mov w2, w8
.l114_22:
    add x25, x20, #1
    add x8, x20, x21
    mov w9, #4
.l114_26:
    sub w10, w2, #76
    cmp w10, #46
    b.hi .l114_27
    lsl x11, x29, x10
    tst x11, x22
    b.eq .l114_28
    mov w9, #8
.l114_29:
    ldrb w2, [x25], #1
    add x8, x8, #1
    b .l114_26
.l114_28:
    cbz x10, .l114_30
    cmp x10, #28
    b.ne .l114_27
    cmp w9, #0
    cinc w9, w9, lt
    asr w9, w9, #1
    b .l114_29
.l114_30:
    mov w9, #16
    b .l114_29
.l114_27:
    sub w10, w2, #65
    strb wzr, [sp, #102]
    cmp w10, #6
    strh wzr, [sp, #100]
    b.hi .l114_31
    lsl w10, w29, w10
    mov w11, #113
    tst w10, w11
    b.eq .l114_31
    orr w24, w24, #0x20
    add w2, w2, #32
.l114_31:
    cmp w2, #104
    b.gt .l114_32
    cmp w2, #98
    b.le .l114_33
    sub w10, w2, #101
    cmp w10, #3
    b.lo .l114_34
    cmp w2, #99
    b.eq .l114_35
    cmp w2, #100
    b.eq .l114_36
    b .l114_37
.l114_32:
    sub w10, w2, #105
    cmp w10, #15
    b.hi .l114_37
    lsl w11, w29, w10
    mov w12, #37057
    tst w11, w12
    b.eq .l114_38
.l114_36:
    cmp w2, #112
    b.ne .l114_39
    ldrsw x8, [x19, #24]
    tbz w8, #31, .l114_40
    add w10, w8, #8
    cmn w8, #8
    str w10, [x19, #24]
    b.hi .l114_40
    ldr x10, [x19, #8]
    add x8, x10, x8
    b .l114_41
.l114_33:
    cmp w2, #96
    b.gt .l114_42
    cmp w2, #37
    b.eq .l114_43
    cmp w2, #88
    b.eq .l114_36
    cbnz w2, .l114_37
    b .l114_3
.l114_39:
    ldrsw x8, [x19, #24]
    mov w12, #52429
    cmp w9, #8
    movk w12, #52428, lsl #16
    b.lt .l114_44
    tbz w8, #31, .l114_45
    add w10, w8, #8
    cmn w8, #8
    str w10, [x19, #24]
    b.hi .l114_45
    ldr x10, [x19, #8]
    add x8, x10, x8
    b .l114_46
.l114_40:
    ldr x8, [x19]
    add x10, x8, #8
    str x10, [x19]
.l114_41:
    ldr x8, [x8]
    cbz x8, .l114_47
    cmp w9, #2
    mov w10, #255
    mov w11, #65535
    csel x10, x11, x10, eq
    cmp w9, #4
    mov w12, #52429
    csinv x9, x10, xzr, lt
    orr w24, w24, #0x8
    movk w12, #52428, lsl #16
    and x8, x9, x8
    b .l114_48
.l114_38:
    cmp w10, #5
    b.eq .l114_49
    cmp w10, #10
    b.ne .l114_37
    ldrsw x8, [x19, #24]
    tbz w8, #31, .l114_50
    add w9, w8, #8
    cmn w8, #8
    str w9, [x19, #24]
    b.hi .l114_50
    ldr x9, [x19, #8]
    add x8, x9, x8
    b .l114_51
.l114_42:
    cmp w2, #97
    b.eq .l114_34
    cmp w2, #98
    b.eq .l114_36
.l114_37:
    ldr x0, [sp, #8]
    mov x1, x27
    mov x2, x8
    bl __lasm_put
    b .l114_0
.l114_34:
    ldrsw x8, [x19, #28]
    cmp w9, #16
    b.ne .l114_52
    add x14, sp, #128
    tbz w8, #31, .l114_53
    add w9, w8, #16
    cmn w8, #16
    str w9, [x19, #28]
    b.hi .l114_53
    ldr x9, [x19, #16]
    add x8, x9, x8
    b .l114_54
.l114_44:
    tbz w8, #31, .l114_55
    add w10, w8, #8
    cmn w8, #8
    str w10, [x19, #24]
    b.hi .l114_55
    ldr x10, [x19, #8]
    add x8, x10, x8
    b .l114_56
.l114_52:
    tbz w8, #31, .l114_57
    add w9, w8, #16
    cmn w8, #16
    str w9, [x19, #28]
    b.hi .l114_57
    ldr x9, [x19, #16]
    add x8, x9, x8
    b .l114_58
.l114_45:
    ldr x8, [x19]
    add x10, x8, #8
    str x10, [x19]
.l114_46:
    ldr x10, [x8]
    b .l114_59
.l114_55:
    ldr x8, [x19]
    add x10, x8, #8
    str x10, [x19]
.l114_56:
    ldr w10, [x8]
.l114_59:
    cmp w2, #105
    b.eq .l114_60
    cmp w2, #100
    b.ne .l114_61
.l114_60:
    cmp w9, #7
    b.gt .l114_62
    cmp w9, #4
    b.ne .l114_63
    b .l114_64
.l114_53:
    ldr x8, [x19]
    add x8, x8, #15
    and x8, x8, #0xfffffffffffffff0
    add x9, x8, #16
    str x9, [x19]
.l114_54:
    ldr q0, [x8]
    mov w11, #32767
    str q0, [sp, #16]
    ldr x10, [sp, #24]
    str q0, [sp, #128]
    ubfx x8, x10, #48, #15
    ubfx x9, x10, #32, #16
    cmp w8, w11
    b.ne .l114_65
    ldr x11, [sp, #16]
    lsr x12, x11, #32
    orr w11, w10, w11
    orr w11, w12, w11
    orr w11, w9, w11
    cmp w11, #0
    cinc w12, w29, ne
    b .l114_66
.l114_57:
    ldr x8, [x19]
    add x9, x8, #8
    str x9, [x19]
.l114_58:
    ldr x9, [x8]
    stur xzr, [sp, #44]
    lsr x8, x9, #52
    ands w10, w8, #0x7ff
    cset w8, ne
    ands x11, x9, #0xfffffffffffff
    orr x11, x11, x8, lsl #52
    cinc w12, w29, ne
    cmp w10, #2047
    csel w8, w12, wzr, eq
    cmp w10, #1
    lsr x12, x9, #63
    lsr x11, x11, #32
    stp w12, w8, [sp, #56]
    stp w9, w11, [sp, #36]
    csinc w9, w10, wzr, hi
    sub w9, w9, #1075
    str w9, [sp, #52]
    b .l114_67
.l114_47:
    ldr x0, [sp, #8]
    mov w1, w24
    mov x2, x26
    adrp x3, .l114_68
    add x3, x3, :lo12:.l114_68
    mov x4, xzr
    adrp x5, .l114_69
    add x5, x5, :lo12:.l114_69
    mov w6, #5
    bl __lasm_field
    b .l114_0
.l114_61:
    cmp w9, #2
    mov w8, #255
    mov w11, #65535
    csel x8, x11, x8, eq
    cmp w9, #4
    csinv x8, x8, xzr, lt
    cmp w2, #98
    and x8, x10, x8
    b.eq .l114_70
    cmp w2, #111
    b.ne .l114_48
    mov w9, #3
    mov w14, #1
    cbnz x8, .l114_71
    b .l114_72
.l114_35:
    ldrsw x8, [x19, #24]
    tbz w8, #31, .l114_73
    add w9, w8, #8
    cmn w8, #8
    str w9, [x19, #24]
    b.hi .l114_73
    ldr x9, [x19, #8]
    add x8, x9, x8
    b .l114_74
.l114_43:
    ldr x0, [sp, #8]
    adrp x1, .l114_75
    add x1, x1, :lo12:.l114_75
    mov w2, #1
    bl __lasm_put
    b .l114_0
.l114_49:
    ldrsw x8, [x19, #24]
    tbz w8, #31, .l114_76
    add w10, w8, #8
    cmn w8, #8
    str w10, [x19, #24]
    b.hi .l114_76
    ldr x10, [x19, #8]
    add x8, x10, x8
    b .l114_77
.l114_65:
    mov w12, wzr
.l114_66:
    cmp w8, #0
    lsr x10, x10, #32
    str w12, [sp, #60]
    cset w13, ne
    cmp w8, #1
    mov w12, #-16495
    orr w9, w9, w13, lsl #16
    csinc w8, w8, wzr, hi
    lsr w10, w10, #31
    mov x11, xzr
    add w8, w8, w12
    str w9, [sp, #140]
    stp w8, w10, [sp, #52]
.l114_78:
    ldr w8, [x14, x11]
    str w8, [x28, x11]
    add x11, x11, #4
    cmp x11, #16
    b.ne .l114_78
    ldr w8, [sp, #60]
.l114_67:
    cmp w2, #97
    b.ne .l114_79
    cbnz w8, .l114_79
    ldr x0, [sp, #8]
    add x1, sp, #36
    mov w2, w24
    mov x3, x26
    mov x4, x5
    bl __lasm_hexfloat
    b .l114_0
.l114_79:
    ldr x0, [sp, #8]
    add x1, sp, #36
    mov w3, w24
    mov x4, x26
    bl __lasm_float
    b .l114_0
.l114_73:
    ldr x8, [x19]
    add x9, x8, #8
    str x9, [x19]
.l114_74:
    ldr w8, [x8]
    ldr x0, [sp, #8]
    add x5, sp, #104
    mov w1, w24
    mov x2, x26
    adrp x3, .l114_68
    add x3, x3, :lo12:.l114_68
    mov x4, xzr
    mov w6, #1
    strb w8, [sp, #104]
    bl __lasm_field
    b .l114_0
.l114_76:
    ldr x8, [x19]
    add x10, x8, #8
    str x10, [x19]
.l114_77:
    ldr x10, [sp, #8]
    ldr x8, [x8]
    cmp w9, #2
    ldr x10, [x10, #24]
    b.eq .l114_80
    cmp w9, #4
    b.eq .l114_81
    cmp w9, #8
    b.ne .l114_82
    str x10, [x8]
    b .l114_0
.l114_50:
    ldr x8, [x19]
    add x9, x8, #8
    str x9, [x19]
.l114_51:
    ldr x8, [x8]
    cmp x5, #5
    adrp x9, .l114_68
    add x9, x9, :lo12:.l114_68
    adrp x10, .l114_83
    add x10, x10, :lo12:.l114_83
    csel x9, x10, x9, hi
    cmp x8, #0
    csel x27, x9, x8, eq
    mov x0, x27
    tbnz x5, #63, .l114_84
    mov x1, x5
    bl strnlen
    b .l114_85
.l114_63:
    sxth w8, w10
    sxtb w10, w10
    cmp w9, #2
    csel w10, w8, w10, eq
.l114_64:
    sxtw x10, w10
.l114_62:
    cmp x10, #0
    cneg x8, x10, mi
    tbnz x10, #63, .l114_86
    and w9, w24, #0x6
    cbz w9, .l114_48
.l114_86:
    tst w24, #0x2
    mov w9, #43
    mov w11, #32
    csel w9, w11, w9, eq
    cmp x10, #0
    mov w10, #45
    csel w9, w9, w10, ge
    strb w9, [sp, #100]
.l114_48:
    mov w9, #223
    mov w14, wzr
    and w9, w2, w9
    cmp w9, #88
    mov w9, #112
    ccmp w2, w9, #4, ne
    mov w9, #4
    csel w9, w9, wzr, eq
    cbz x8, .l114_72
.l114_71:
    tbz w24, #3, .l114_72
    cbz w9, .l114_87
    cmp w9, #4
    b.eq .l114_88
    cmp w9, #1
    b.ne .l114_89
.l114_88:
    mov w10, #48
    cmp w2, #112
    adrp x11, .l114_90
    add x11, x11, :lo12:.l114_90
    strb w10, [sp, #100]
    mov w10, #120
    csel w10, w10, w2, eq
    cmp w2, #88
    strb w10, [sp, #101]
    adrp x10, .l114_91
    add x10, x10, :lo12:.l114_91
    csel x10, x11, x10, eq
    b .l114_92
.l114_70:
    mov w14, wzr
    mov w9, #1
    cbnz x8, .l114_71
.l114_72:
    cbz w9, .l114_87
.l114_89:
    cmp w2, #88
    adrp x10, .l114_91
    add x10, x10, :lo12:.l114_91
    adrp x11, .l114_90
    add x11, x11, :lo12:.l114_90
    csel x10, x11, x10, eq
    cbz x8, .l114_93
.l114_92:
    mov w11, #-1
    mov w12, #63
    lsl w11, w11, w9
    mov w9, w9
    mvn w11, w11
.l114_94:
    and x13, x8, x11
    lsr x8, x8, x9
    ldrb w13, [x10, x13]
    strb w13, [x28, x12]
    sub x12, x12, #1
    cbnz x8, .l114_94
    add w21, w12, #1
    b .l114_95
.l114_87:
    lsr x9, x8, #32
    cbnz x9, .l114_96
    mov w21, #64
    cbnz w8, .l114_97
    b .l114_95
.l114_93:
    mov w21, #64
    b .l114_95
.l114_96:
    mov x13, #-3689348814741910324
    mov w9, #63
    movk x13, #52429
.l114_98:
    mov x10, x8
    umulh x8, x8, x13
    lsr x8, x8, #3
    msub w11, w8, w23, w10
    lsr x10, x10, #33
    cmp x10, #4
    orr w10, w11, #0x30
    strb w10, [x28, x9]
    sub x9, x9, #1
    b.hi .l114_98
    add w21, w9, #1
    cbz w8, .l114_95
.l114_97:
    ldr x9, [sp]
    add x9, x9, w21, sxtw
.l114_99:
    umull x10, w8, w12
    cmp w8, #10
    sub w21, w21, #1
    lsr x10, x10, #35
    msub w11, w10, w23, w8
    mov w8, w10
    orr w11, w11, #0x30
    strb w11, [x9], #-1
    b.hs .l114_99
.l114_95:
    cmp x5, #0
    mov w9, #64
    csinc x8, x5, xzr, ge
    sub w9, w9, w21
    sxtw x27, w9
    sub x20, x8, w9, sxtw
    tbz x5, #63, .l114_100
    mov w8, #17
    and w8, w24, w8
    cmp w8, #16
    b.ne .l114_100
    add x0, sp, #100
    mov x28, x19
    mov w19, w14
    bl strlen
    sub x8, x26, x0
    mov w14, w19
    mov x19, x28
    sub x8, x8, x27
    add x28, sp, #36
    cmp x8, x20
    csel x20, x8, x20, gt
.l114_100:
    cmp x20, #1
    add x5, x28, w21, sxtw
    ldr x0, [sp, #8]
    csinc x8, x20, xzr, gt
    tst w24, #0x8
    add x3, sp, #100
    csel x8, x20, x8, eq
    cmp w14, #0
    mov w1, w24
    csel x8, x8, x20, ne
    mov x2, x26
    mov x6, x27
    bic x4, x8, x8, asr #63
    bl __lasm_field
    b .l114_0
.l114_84:
    bl strlen
.l114_85:
    mov x6, x0
    ldr x0, [sp, #8]
    mov w1, w24
    mov x2, x26
    adrp x3, .l114_68
    add x3, x3, :lo12:.l114_68
    mov x4, xzr
    mov x5, x27
    bl __lasm_field
    b .l114_0
.l114_81:
    str w10, [x8]
    b .l114_0
.l114_80:
    strh w10, [x8]
    b .l114_0
.l114_82:
    strb w10, [x8]
    b .l114_0
.l114_3:
    ldp x20, x19, [sp, #224]
    ldp x22, x21, [sp, #208]
    ldp x24, x23, [sp, #192]
    ldp x26, x25, [sp, #176]
    ldp x28, x27, [sp, #160]
    ldp x29, x30, [sp, #144]
    add sp, sp, #240
    ret
    .section .rodata
.l114_68:
    .zero 1
.l114_69:
    .asciz "(nil)"
.l114_75:
    .asciz "%"
.l114_83:
    .asciz "(null)"
.l114_90:
    .asciz "0123456789ABCDEF"
.l114_91:
    .asciz "0123456789abcdef"
    .balign 4

vfprintf:
    sub sp, sp, #368
    ldp q0, q1, [x2]
    mov x2, sp
    stp x20, x19, [sp, #352]
    mov x19, x0
    add x20, sp, #40
    stp x0, xzr, [sp, #40]
    add x0, sp, #40
    stp x29, x30, [sp, #336]
    stp xzr, xzr, [sp, #64]
    stp q0, q1, [sp]
    bl __lasm_print
    ldr x10, [sp, #72]
    mov x9, xzr
    add x11, x20, #40
.l115_0:
    subs x2, x10, x9
    b.ls .l115_1
    mov x0, x19
    add x1, x11, x9
    mov w8, #64
    svc #0
    cmp x0, #0
    add x9, x0, x9
    b.gt .l115_0
.l115_1:
    ldp x20, x19, [sp, #352]
    ldr w0, [sp, #64]
    ldp x29, x30, [sp, #336]
    add sp, sp, #368
    ret

vsnprintf:
    sub sp, sp, #352
    add x9, sp, #39
    cmp x1, #0
    mov x8, x2
    ldp q0, q1, [x3]
    csel x9, x9, x0, eq
    subs x10, x1, #1
    add x0, sp, #40
    mov x2, sp
    csel x10, xzr, x10, lo
    mov x1, x8
    stp x29, x30, [sp, #336]
    stp xzr, xzr, [sp, #64]
    stp x9, x10, [sp, #48]
    stp q0, q1, [sp]
    bl __lasm_print
    ldr x8, [sp, #48]
    ldp x29, x30, [sp, #336]
    strb wzr, [x8]
    ldr w0, [sp, #64]
    add sp, sp, #352
    ret

vsprintf:
    sub sp, sp, #384
    ldp q0, q1, [x2]
    mov w8, #2147483646
    stp x0, x8, [sp, #80]
    add x0, sp, #72
    add x2, sp, #32
    stp x29, x30, [sp, #368]
    stp q0, q1, [sp]
    stp xzr, xzr, [sp, #96]
    stp q0, q1, [sp, #32]
    bl __lasm_print
    ldr x8, [sp, #80]
    ldp x29, x30, [sp, #368]
    strb wzr, [x8]
    ldr w0, [sp, #96]
    add sp, sp, #384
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
    stp x29, x30, [sp, #-16]!
    sub sp, sp, #576
    mov x8, #-48
    mov x9, sp
    add x10, sp, #128
    movk x8, #65408, lsl #32
    add x9, x9, #128
    stp q0, q1, [sp]
    stp x9, x8, [sp, #192]
    add x8, x10, #48
    add x9, sp, #592
    stp x9, x8, [sp, #176]
    mov w8, #2147483646
    ldp q0, q1, [sp, #176]
    stp x2, x3, [sp, #128]
    stp x0, x8, [sp, #288]
    add x0, sp, #280
    add x2, sp, #240
    stp x4, x5, [sp, #144]
    stp x6, x7, [sp, #160]
    stp q2, q3, [sp, #32]
    stp q4, q5, [sp, #64]
    stp q6, q7, [sp, #96]
    stp q0, q1, [sp, #208]
    stp xzr, xzr, [sp, #304]
    stp q0, q1, [sp, #240]
    bl __lasm_print
    ldr x8, [sp, #288]
    strb wzr, [x8]
    ldr w0, [sp, #304]
    add sp, sp, #576
    ldp x29, x30, [sp], #16
    ret

snprintf:
    stp x29, x30, [sp, #-16]!
    sub sp, sp, #576
    mov x9, #-40
    mov x10, sp
    add x11, sp, #136
    movk x9, #65408, lsl #32
    add x10, x10, #128
    stp q0, q1, [sp]
    stp x10, x9, [sp, #224]
    add x9, x11, #40
    add x10, sp, #592
    stp x10, x9, [sp, #208]
    cmp x1, #0
    add x9, sp, #279
    ldp q0, q1, [sp, #208]
    mov x8, x2
    csel x9, x9, x0, eq
    subs x10, x1, #1
    add x0, sp, #280
    csel x10, xzr, x10, lo
    add x2, sp, #240
    mov x1, x8
    stp x3, x4, [sp, #136]
    stp x5, x6, [sp, #152]
    str x7, [sp, #168]
    stp q2, q3, [sp, #32]
    stp q4, q5, [sp, #64]
    stp q6, q7, [sp, #96]
    stp q0, q1, [sp, #176]
    stp x9, x10, [sp, #288]
    stp xzr, xzr, [sp, #304]
    stp q0, q1, [sp, #240]
    bl __lasm_print
    ldr x8, [sp, #288]
    strb wzr, [x8]
    ldr w0, [sp, #304]
    add sp, sp, #576
    ldp x29, x30, [sp], #16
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
    sub sp, sp, #384
    cmp x3, x1
    stp x29, x30, [sp, #368]
    b.lo .l125_0
    ldp q0, q1, [x5]
    cmp x1, #0
    add x8, sp, #71
    add x2, sp, #32
    stp xzr, xzr, [sp, #96]
    csel x8, x8, x0, eq
    subs x9, x1, #1
    add x0, sp, #72
    csel x9, xzr, x9, lo
    mov x1, x4
    stp q0, q1, [sp]
    stp x8, x9, [sp, #80]
    stp q0, q1, [sp, #32]
    bl __lasm_print
    ldr x8, [sp, #80]
    ldp x29, x30, [sp, #368]
    strb wzr, [x8]
    ldr w0, [sp, #96]
    add sp, sp, #384
    ret
.l125_0:
    bl __chk_fail

__vsprintf_chk:
    sub sp, sp, #400
    mov w8, #2147483647
    ldp q0, q1, [x4]
    cmp x2, x8
    add x9, sp, #383
    stp x30, x19, [sp, #384]
    csel x8, x2, x8, lo
    cmp x2, #0
    mov x1, x3
    csel x9, x9, x0, eq
    subs x8, x8, #1
    mov x19, x2
    csel x8, xzr, x8, lo
    add x0, sp, #72
    add x2, sp, #32
    str x29, [sp, #368]
    stp q0, q1, [sp]
    stp x9, x8, [sp, #80]
    stp xzr, xzr, [sp, #96]
    stp q0, q1, [sp, #32]
    bl __lasm_print
    ldr x8, [sp, #80]
    strb wzr, [x8]
    ldr x0, [sp, #96]
    cmp x19, w0, sxtw
    b.ls .l126_0
    ldp x30, x19, [sp, #384]
    ldr x29, [sp, #368]
    add sp, sp, #400
    ret
.l126_0:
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
    stp q0, q1, [sp]
    stp x8, x30, [sp, #216]
    add x8, x10, #24
    str x9, [sp, #208]
    add x9, sp, #240
    stp x9, x8, [sp, #192]
    ldp q0, q1, [sp, #192]
    stp x5, x6, [sp, #136]
    add x5, sp, #160
    str x7, [sp, #152]
    stp q2, q3, [sp, #32]
    stp q4, q5, [sp, #64]
    stp q6, q7, [sp, #96]
    stp q0, q1, [sp, #160]
    bl __vsnprintf_chk
    ldr x30, [sp, #224]
    add sp, sp, #240
    ret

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

stdin:
    .xword 0
    .balign 4

stdout:
    .xword 1
    .balign 4

stderr:
    .xword 2
    .balign 4

__lasm_fives:
    cmp w1, #13
    b.lt .l134_0
    ldr w9, [x0]
    mov w8, #29589
    movk w8, #18626, lsl #16
.l134_1:
    cmp w9, #1
    b.lt .l134_2
    lsl x12, x9, #2
    mov x11, xzr
    mov x10, xzr
.l134_3:
    add x13, x0, x11
    add x11, x11, #4
    ldr w14, [x13, #4]
    cmp x12, x11
    umaddl x14, w14, w8, x10
    lsr x10, x14, #32
    str w14, [x13, #4]
    b.ne .l134_3
    cbz x10, .l134_2
    add x11, x0, x9, lsl #2
    add x9, x9, #1
    str w9, [x0]
    str w10, [x11, #4]
.l134_2:
    sub w10, w1, #13
    cmp w1, #25
    mov w1, w10
    b.gt .l134_1
    b .l134_4
.l134_0:
    mov w10, w1
.l134_4:
    mov w8, #1
    cbz w10, .l134_5
.l134_6:
    add w8, w8, w8, lsl #2
    subs w10, w10, #1
    b.ne .l134_6
.l134_5:
    ldr w9, [x0]
    cmp w9, #1
    b.lt .l134_7
    lsl x12, x9, #2
    mov x11, xzr
    mov x10, xzr
.l134_8:
    add x13, x0, x11
    add x11, x11, #4
    ldr w14, [x13, #4]
    cmp x12, x11
    umaddl x14, w8, w14, x10
    lsr x10, x14, #32
    str w14, [x13, #4]
    b.ne .l134_8
    cbz x10, .l134_7
    add w8, w9, #1
    add x9, x0, x9, lsl #2
    str w8, [x0]
    str w10, [x9, #4]
.l134_7:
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
    tbnz w9, #31, .l135_0
    and w10, w10, #0xffffffe0
    add x12, x0, x9, lsl #2
    add x13, x0, w8, sxtw #2
    sub w10, w1, w10
    mov w11, #32
    sub w11, w11, w10
    add x12, x12, #4
    add x13, x13, #4
.l135_1:
    subs x14, x9, #1
    mov w15, wzr
    cset w16, hs
    cbz w10, .l135_2
    cbz w16, .l135_2
    ldur w15, [x12, #-4]
    lsr w15, w15, w11
.l135_2:
    ldr w16, [x12], #-4
    add x17, x14, #1
    cmp x17, #0
    lsl w16, w16, w10
    orr w15, w15, w16
    str w15, [x13, x9, lsl #2]
    mov x9, x14
    b.gt .l135_1
.l135_0:
    cmp w1, #32
    b.lt .l135_3
    add x9, x0, #4
    mov x10, x8
.l135_4:
    subs x10, x10, #1
    str wzr, [x9], #4
    b.ne .l135_4
.l135_3:
    ldr w9, [x0]
    add w8, w9, w8
    add x9, x0, w8, sxtw #2
    ldr w9, [x9, #4]
    cmp w9, #0
    cinc w8, w8, ne
    str w8, [x0]
    ret

__lasm_round:
    str x30, [sp, #-64]!
    ldrsw x8, [x1]
    ldrsw x9, [x0]
    stp x24, x23, [sp, #16]
    stp x22, x21, [sp, #32]
    mov x22, x1
    mov x21, x0
    ldr w10, [x1, x8, lsl #2]
    ldr w11, [x0, x9, lsl #2]
    mov w24, w2
    stp x20, x19, [sp, #48]
    mov x20, x4
    mov x19, x3
    clz w10, w10
    sub w8, w10, w8, lsl #5
    clz w10, w11
    sub w8, w8, w10
    adds w23, w8, w9, lsl #5
    b.mi .l136_0
    mov x0, x22
    mov w1, w23
    b .l136_1
.l136_0:
    neg w1, w23
    mov x0, x21
.l136_1:
    bl __lasm_raise
    ldr w9, [x21]
    ldr w8, [x22]
    add w0, w23, w24
    cmp w9, w8
    csel w8, w9, w8, gt
.l136_2:
    add w10, w9, #1
    add x9, x21, w9, sxtw #2
    str w10, [x21]
    str wzr, [x9, #4]
    ldr w9, [x21]
    cmp w9, w8
    b.le .l136_2
    b .l136_3
.l136_4:
    add w10, w9, #1
    add x9, x22, w9, sxtw #2
    str w10, [x22]
    str wzr, [x9, #4]
.l136_3:
    ldr w9, [x22]
    cmp w9, w8
    b.le .l136_4
    add w9, w8, #1
    mov w10, #1
    cmp w9, #1
    mov w12, w9
    csinc w11, w10, w8, ge
    sub x10, x9, #1
    sub w11, w11, #1
    mov x13, x10
.l136_5:
    cmp w12, #2
    b.lt .l136_6
    ubfiz x14, x13, #2, #32
    sub w12, w12, #1
    sub x13, x13, #1
    add x15, x21, x14
    add x14, x22, x14
    ldr w15, [x15, #4]
    ldr w14, [x14, #4]
    cmp w15, w14
    b.eq .l136_5
    b .l136_7
.l136_6:
    mov w12, w11
.l136_7:
    add x13, x21, w12, sxtw #2
    add x14, x22, w12, sxtw #2
    ldr w12, [x13, #4]
    ldr w13, [x14, #4]
    tbnz w8, #31, .l136_8
    mov w15, wzr
    mov x17, xzr
    add x14, x21, #4
    add x16, x22, #4
    mov x18, x9
.l136_9:
    ldr w1, [x14]
    cmp w12, w13
    b.lo .l136_10
    ldr w2, [x16]
    add x17, x17, x2
    sub x1, x1, x17
    lsr x17, x1, #63
.l136_10:
    orr w2, w15, w1, lsl #1
    lsr w15, w1, #31
    subs x18, x18, #1
    add x16, x16, #4
    str w2, [x14], #4
    b.ne .l136_9
.l136_8:
    cmp w12, w13
    b.hs .l136_11
    mov x12, x10
    mov w14, w9
.l136_12:
    cmp w14, #2
    b.lt .l136_13
    ubfiz x13, x12, #2, #32
    sub w14, w14, #1
    sub x12, x12, #1
    add x15, x21, x13
    add x13, x22, x13
    ldr w15, [x15, #4]
    ldr w13, [x13, #4]
    cmp w15, w13
    b.eq .l136_12
    tbz w8, #31, .l136_14
    b .l136_15
.l136_13:
    mov w14, w11
    tbnz w8, #31, .l136_15
.l136_14:
    add x15, x21, w14, sxtw #2
    add x16, x22, w14, sxtw #2
    mov w12, wzr
    mov x13, xzr
    add x17, x22, #4
    mov x18, x9
    ldr w14, [x15, #4]
    ldr w15, [x16, #4]
    add x16, x21, #4
.l136_16:
    ldr w1, [x16]
    cmp w14, w15
    b.lo .l136_17
    ldr w2, [x17]
    add x13, x13, x2
    sub x1, x1, x13
    lsr x13, x1, #63
.l136_17:
    orr w2, w12, w1, lsl #1
    lsr w12, w1, #31
    subs x18, x18, #1
    add x17, x17, #4
    str w2, [x16], #4
    b.ne .l136_16
.l136_15:
    sub w0, w0, #1
.l136_11:
    stp xzr, xzr, [x20]
    ldp w13, w12, [x19]
    subs w14, w0, w12
    csel w14, w14, wzr, lt
    adds w13, w14, w13
    b.mi .l136_18
    cbz w13, .l136_19
    mov w14, wzr
    add x15, x21, #4
    add x16, x22, #4
    mov w17, #1
.l136_20:
    ldp w1, w18, [x20, #8]
    ldp w3, w2, [x20]
    extr w18, w18, w1, #31
    extr w1, w1, w2, #31
    extr w2, w2, w3, #31
    orr w17, w17, w3, lsl #1
    stp w1, w18, [x20, #8]
    mov x18, x10
    stp w17, w2, [x20]
    mov w17, w9
.l136_21:
    cmp w17, #2
    b.lt .l136_22
    ubfiz x1, x18, #2, #32
    sub w17, w17, #1
    sub x18, x18, #1
    add x2, x21, x1
    add x1, x22, x1
    ldr w2, [x2, #4]
    ldr w1, [x1, #4]
    cmp w2, w1
    b.eq .l136_21
    b .l136_23
.l136_22:
    mov w17, w11
.l136_23:
    add x18, x21, w17, sxtw #2
    add x1, x22, w17, sxtw #2
    ldr w17, [x18, #4]
    ldr w18, [x1, #4]
    tbnz w8, #31, .l136_24
    mov w1, wzr
    mov x2, xzr
    mov x3, x9
    mov x4, x16
    mov x5, x15
.l136_25:
    ldr w6, [x5]
    cmp w17, w18
    b.lo .l136_26
    ldr w7, [x4]
    add x2, x2, x7
    sub x6, x6, x2
    lsr x2, x6, #63
.l136_26:
    orr w7, w1, w6, lsl #1
    lsr w1, w6, #31
    subs x3, x3, #1
    add x4, x4, #4
    str w7, [x5], #4
    b.ne .l136_25
.l136_24:
    cmp w17, w18
    add w14, w14, #1
    cset w17, hs
    cmp w14, w13
    b.lt .l136_20
    tbnz w8, #31, .l136_27
.l136_28:
    mov w8, wzr
    add x10, x21, #4
.l136_29:
    ldr w11, [x10], #4
    subs x9, x9, #1
    orr w8, w11, w8
    b.ne .l136_29
    b .l136_30
.l136_18:
    adrp x8, __lasm_errno
    mov w9, #34
    mov w0, w12
    b .l136_31
.l136_19:
    mov w17, #1
    tbz w8, #31, .l136_28
.l136_27:
    mov w8, wzr
.l136_30:
    cmp w0, w12
    b.ge .l136_32
    orr w9, w17, w8
    cbz w9, .l136_33
    adrp x9, __lasm_errno
    mov w10, #34
    str w10, [x9, :lo12:__lasm_errno]
.l136_32:
    cbz w17, .l136_33
    cbnz w8, .l136_34
    ldrb w8, [x20]
    tbz w8, #0, .l136_33
.l136_34:
    mov x8, xzr
.l136_35:
    ldr w9, [x20, x8]
    adds w9, w9, #1
    str w9, [x20, x8]
    b.ne .l136_33
    cmp x8, #12
    add x8, x8, #4
    b.ne .l136_35
.l136_33:
    ldr w8, [x19]
    add w9, w8, #31
    cmp w8, #0
    csel w9, w9, w8, lt
    asr w9, w9, #5
    ldr w9, [x20, w9, sxtw #2]
    lsr w8, w9, w8
    ldr w9, [x19, #8]
    and w8, w8, #0x1
    add w8, w8, w0
    cmp w8, w9
    b.le .l136_36
    adrp x8, __lasm_errno
    mov w9, #34
    mov w0, #2147483647
.l136_31:
    str w9, [x8, :lo12:__lasm_errno]
.l136_37:
    ldp x20, x19, [sp, #48]
    ldp x22, x21, [sp, #32]
    ldp x24, x23, [sp, #16]
    ldr x30, [sp], #64
    ret
.l136_36:
    cmp w0, w12
    b.ge .l136_37
    ldr w0, [x19, #4]
    b .l136_37

__lasm_read:
    stp x29, x30, [sp, #-48]!
    stp x22, x21, [sp, #16]
    stp x20, x19, [sp, #32]
    sub sp, sp, #2, lsl #12
    sub sp, sp, #2224
    mov x19, x3
    mov x20, x2
    cmp x0, x1
    str wzr, [x3]
    str x0, [x3, #32]
    str wzr, [x3, #48]
    b.hs .l137_0
    ldrb w8, [x0]
    cmp w8, #45
    cset w8, eq
    str w8, [x19, #4]
    ldrb w8, [x0]
    cmp w8, #43
    b.eq .l137_1
    cmp w8, #45
    b.ne .l137_2
.l137_1:
    add x0, x0, #1
    b .l137_2
.l137_0:
    str wzr, [x19, #4]
.l137_2:
    cmp x0, x1
    mov x10, xzr
    mov w12, #105
    csel x9, x0, x1, hi
    adrp x11, .l137_3
    add x11, x11, :lo12:.l137_3
    sub w8, w9, w0
    sub x9, x9, x0
.l137_4:
    cmp x9, x10
    b.eq .l137_5
    ldrb w13, [x0, x10]
    sub w14, w13, #65
    add w15, w13, #32
    cmp w14, #26
    csel w13, w15, w13, lo
    cmp w13, w12
    b.ne .l137_6
    add x12, x11, x10
    add x10, x10, #1
    ldrb w12, [x12, #1]
    cmp x10, #8
    b.ne .l137_4
    b .l137_7
.l137_5:
    mov w10, w8
.l137_6:
    cmp w10, #2
    b.ls .l137_8
.l137_7:
    cmp w10, #3
    mov w8, #2
    mov w9, #3
    mov w11, #8
    cset w12, ne
    cmp w10, #8
    str w8, [x19]
    csel w8, wzr, w12, hs
    csel x9, x11, x9, eq
    str w8, [x19, #48]
    add x8, x0, x9
.l137_9:
    stp x8, x8, [x19, #32]
.l137_10:
    add sp, sp, #2, lsl #12
    add sp, sp, #2224
    ldp x20, x19, [sp, #32]
    ldp x22, x21, [sp, #16]
    ldp x29, x30, [sp], #48
    ret
.l137_8:
    mov x10, xzr
    mov w12, #110
    adrp x11, .l137_11
    add x11, x11, :lo12:.l137_11
.l137_12:
    cmp x9, x10
    b.eq .l137_13
    ldrb w13, [x0, x10]
    sub w14, w13, #65
    add w15, w13, #32
    cmp w14, #26
    csel w13, w15, w13, lo
    cmp w13, w12
    b.ne .l137_14
    add x12, x11, x10
    add x10, x10, #1
    ldrb w12, [x12, #1]
    cmp x10, #3
    b.ne .l137_12
    b .l137_15
.l137_14:
    mov w8, w10
.l137_13:
    cmp w8, #3
    b.ne .l137_16
.l137_15:
    add x9, x0, #3
    mov w8, #3
    cmp x9, x1
    str w8, [x19]
    stp x9, x9, [x19, #32]
    b.hs .l137_10
    ldrb w8, [x0, #3]
    cmp w8, #40
    b.ne .l137_10
    add x8, x0, #4
    cmp x8, x1
    b.hs .l137_10
    sub x9, x1, x0
    add x8, x0, #5
    sub x9, x9, #4
.l137_17:
    ldurb w10, [x8, #-1]
    cmp w10, #95
    b.eq .l137_18
    sub w11, w10, #48
    cmp w11, #10
    b.lo .l137_18
    sub w11, w10, #65
    add w12, w10, #32
    cmp w11, #26
    csel w11, w12, w10, lo
    sub w11, w11, #97
    cmp w11, #25
    b.hi .l137_19
.l137_18:
    subs x9, x9, #1
    add x8, x8, #1
    b.ne .l137_17
    b .l137_10
.l137_16:
    cmp x0, x1
    b.hs .l137_20
    ldrb w8, [x0]
    cmp w8, #48
    b.ne .l137_20
    add x8, x0, #1
    cmp x8, x1
    b.hs .l137_21
    ldrb w8, [x8]
    b .l137_22
.l137_21:
    mov w8, wzr
.l137_22:
    sub w9, w8, #65
    add w10, w8, #32
    cmp w9, #26
    csel w8, w10, w8, lo
    cmp w8, #120
    b.ne .l137_20
    add x8, x0, #2
    cmp x8, x1
    b.hs .l137_23
    ldrb w8, [x0, #2]
    and w8, w8, #0xff
    cmp w8, #46
    mov w8, #2
    cinc x8, x8, eq
    add x8, x0, x8
    cmp x8, x1
    b.hs .l137_23
    ldrb w9, [x8]
    sub w8, w9, #48
    cmp w8, #10
    b.hs .l137_24
    b .l137_25
.l137_20:
    mov w8, wzr
.l137_26:
    mov w17, #51712
    cmp w8, #0
    mov w14, #16
    mov w15, #10
    mov w16, #268435456
    movk w17, #15258, lsl #16
    csel w14, w15, w14, eq
    csel w15, w17, w16, eq
    add x16, sp, #1, lsl #12
    add x16, x16, #1116
    mov w10, wzr
    mov w9, wzr
    mov w11, wzr
    mov w12, wzr
    mov w13, wzr
    mov w3, wzr
    add x17, x16, #4
    mov w2, #1
    mov w18, #11571
    str wzr, [sp, #5212]
.l137_27:
    cmp x0, x1
    b.hs .l137_28
    ldrb w4, [x0]
    cmp w13, #0
    cset w5, ne
    cmp w4, #46
    b.ne .l137_29
    cbnz w13, .l137_29
    mov w13, #1
    b .l137_30
.l137_28:
    cmp w13, #0
    mov w4, wzr
    cset w5, ne
.l137_31:
    cbz w8, .l137_32
    sub w6, w4, #65
    add w7, w4, #32
    cmp w6, #26
    csel w4, w7, w4, lo
    sub w6, w4, #97
    cmp w6, #5
    b.hi .l137_32
    sub w6, w4, #87
.l137_33:
    orr w3, w6, w10
    cmp w3, #0
    csinc w4, wzr, w10, eq
    cmp w4, w18
    b.lt .l137_34
    eor w3, w5, #0x1
    add w10, w10, #1
    orr w11, w6, w11
    add w9, w9, w3
.l137_35:
    mov w3, #1
    b .l137_30
.l137_34:
    mul w2, w2, w14
    sub w9, w9, w13
    madd w12, w12, w14, w6
    cmp w2, w15
    b.ne .l137_36
    ldr w10, [sp, #5212]
    mov x3, x17
    cmp w10, #1
    mov x2, x10
    b.lt .l137_37
.l137_38:
    ldr w5, [x3]
    subs x2, x2, #1
    umaddl x5, w5, w15, x12
    lsr x12, x5, #32
    str w5, [x3], #4
    b.ne .l137_38
.l137_37:
    cbz x12, .l137_39
    add w2, w10, #1
    add x10, x16, w10, sxtw #2
    mov w3, #1
    str w2, [sp, #5212]
    mov w2, #1
    str w12, [x10, #4]
    mov w10, w4
    mov w12, wzr
    b .l137_30
.l137_29:
    sub w6, w4, #48
    cmp w6, #10
    b.hs .l137_31
    b .l137_33
.l137_36:
    mov w3, #1
    mov w10, w4
.l137_30:
    add x0, x0, #1
    b .l137_27
.l137_39:
    mov w2, #1
    mov w10, w4
    b .l137_35
.l137_32:
    cbz w3, .l137_10
    cmp w2, #1
    b.eq .l137_40
    ldr w13, [sp, #5212]
    mov w12, w12
    cmp w13, #1
    b.lt .l137_41
    add x15, sp, #1, lsl #12
    mov w14, w2
    mov x16, x13
    add x15, x15, #1116
    add x15, x15, #4
.l137_42:
    ldr w17, [x15]
    subs x16, x16, #1
    umaddl x17, w17, w14, x12
    lsr x12, x17, #32
    str w17, [x15], #4
    b.ne .l137_42
.l137_41:
    cbz x12, .l137_40
    add x14, sp, #1, lsl #12
    add w15, w13, #1
    add x14, x14, #1116
    str w15, [sp, #5212]
    add x13, x14, w13, sxtw #2
    str w12, [x13, #4]
.l137_40:
    cbz w11, .l137_43
    ldr w11, [sp, #5212]
    cmp w8, #0
    mov w12, #16
    mov w13, #10
    csel x13, x13, x12, eq
    cmp w11, #1
    b.lt .l137_44
    add x12, sp, #1, lsl #12
    mov x15, x11
    add x12, x12, #1116
    add x14, x12, #4
    mov w12, #1
.l137_45:
    ldr w16, [x14]
    subs x15, x15, #1
    umaddl x16, w13, w16, x12
    lsr x12, x16, #32
    str w16, [x14], #4
    b.ne .l137_45
    cbnz x12, .l137_46
    b .l137_47
.l137_44:
    mov w12, #1
.l137_46:
    add x13, sp, #1, lsl #12
    add w14, w11, #1
    add x13, x13, #1116
    str w14, [sp, #5212]
    add x11, x13, w11, sxtw #2
    str w12, [x11, #4]
.l137_47:
    sub w9, w9, #1
.l137_43:
    cmp x0, x1
    str x0, [x19, #32]
    b.hs .l137_48
    ldrb w11, [x0]
    b .l137_49
.l137_48:
    mov w11, wzr
.l137_49:
    sub w12, w11, #65
    add w13, w11, #32
    cmp w12, #26
    mov w12, #112
    csel w11, w13, w11, lo
    cmp w8, #0
    mov w13, #101
    csel w12, w13, w12, eq
    cmp w11, w12
    b.ne .l137_50
    add x11, x0, #1
    cmp x11, x1
    b.hs .l137_51
    ldrb w12, [x11]
    cmp w12, #45
    b.eq .l137_52
    cmp w12, #43
    b.ne .l137_51
.l137_52:
    cmp w12, #45
    add x11, x0, #2
    cset w12, eq
    b .l137_53
.l137_50:
    mov w12, wzr
    b .l137_54
.l137_51:
    mov w12, wzr
.l137_53:
    cmp x11, x1
    b.hs .l137_55
    ldrb w15, [x11]
    sub w14, w15, #58
    cmn w14, #10
    b.hs .l137_56
    mov w13, wzr
    b .l137_57
.l137_55:
    mov w13, wzr
    b .l137_58
.l137_19:
    cmp w10, #41
    b.eq .l137_9
    b .l137_10
.l137_23:
    mov w9, wzr
.l137_24:
    sub w8, w9, #65
    add w10, w9, #32
    cmp w8, #26
    csel w8, w10, w9, lo
    sub w9, w8, #97
    sub w8, w8, #87
    cmp w9, #6
    csinv w8, w8, wzr, lo
.l137_25:
    mov w9, #2
    mvn w10, w8
    lsr w11, w8, #31
    bic w9, w9, w8, lsr #30
    lsr w8, w10, #31
    str w11, [x19, #48]
    add x0, x0, x9
    b .l137_26
.l137_56:
    mvn x16, x11
    mov w18, #57600
    mov w13, wzr
    add x16, x16, x1
    mov w17, #10
    movk w18, #1525, lsl #16
.l137_59:
    madd w15, w13, w17, w15
    cmp w13, w18
    sub w15, w15, #48
    csel w13, w15, w13, lt
    cbz x16, .l137_60
    ldrb w15, [x11, #1]!
    sub x16, x16, #1
    sub w0, w15, #48
    cmp w0, #9
    b.ls .l137_59
.l137_57:
    cmn w14, #10
    mov x1, x11
    b.hs .l137_61
    b .l137_58
.l137_60:
    mov x11, x1
.l137_61:
    str x1, [x19, #32]
.l137_58:
    cmp w12, #0
    mov x0, x11
    cneg w12, w13, ne
.l137_54:
    mov w11, #1
    ldr w13, [x20, #4]
    mov x21, x19
    str w11, [x19]
    ldr w11, [sp, #5212]
    str x0, [x19, #40]
    str w13, [x19, #8]
    str xzr, [x21, #12]!
    stur xzr, [x19, #20]
    cbz w11, .l137_10
    lsl w11, w9, #2
    cmp w8, #0
    csel w9, w9, w11, eq
    ldrsw x11, [x20, #8]
    adds w22, w12, w9
    mov w9, #21846
    movk w9, #21845, lsl #16
    add w12, w22, #3
    smull x9, w11, w9
    csel w11, w12, w22, lt
    cmp w8, #0
    asr w11, w11, #2
    lsr x12, x9, #63
    lsr x13, x9, #32
    csel w9, w22, w11, eq
    add w9, w9, w10
    mov x11, #4294967297
    add w10, w13, w12
    str x11, [sp, #8]
    cmp w9, w10
    b.le .l137_62
    adrp x8, __lasm_errno
    mov w9, #34
    mov w10, #2147483647
    str w9, [x8, :lo12:__lasm_errno]
    str w10, [x19, #8]
    b .l137_10
.l137_62:
    ldrsw x10, [x20, #4]
    mov w11, #21846
    movk w11, #21845, lsl #16
    smull x10, w10, w11
    lsr x11, x10, #63
    lsr x10, x10, #32
    add w10, w10, w11
    sub w10, w10, #20
    cmp w9, w10
    b.ge .l137_63
    adrp x8, __lasm_errno
    mov w9, #34
    str w9, [x8, :lo12:__lasm_errno]
    b .l137_10
.l137_63:
    cbnz w8, .l137_64
    cbz w22, .l137_64
    add x9, sp, #1, lsl #12
    cmp w22, #0
    add x8, sp, #8
    add x9, x9, #1116
    cneg w1, w22, mi
    csel x0, x9, x8, gt
    bl __lasm_fives
.l137_64:
    add x0, sp, #1, lsl #12
    add x1, sp, #8
    mov w2, w22
    add x0, x0, #1116
    mov x3, x20
    mov x4, x21
    bl __lasm_round
    str w0, [x19, #8]
    b .l137_10
    .section .rodata
.l137_3:
    .asciz "infinity"
.l137_11:
    .asciz "nan"
    .balign 4

strtof:
    sub sp, sp, #96
    stp x30, x21, [sp, #64]
    sub x21, x0, #1
    stp x20, x19, [sp, #80]
    mov x19, x1
    mov x20, x0
.l138_0:
    ldrb w0, [x21, #1]!
    bl isspace
    cbnz w0, .l138_0
    adrp x2, __lasm_formats
    add x2, x2, :lo12:__lasm_formats
    add x3, sp, #8
    mov x0, x21
    mov x1, #-1
    bl __lasm_read
    ldr w8, [sp, #8]
    cbz x19, .l138_1
    ldr x9, [sp, #40]
    cmp w8, #0
    csel x9, x20, x9, eq
    str x9, [x19]
.l138_1:
    cmp w8, #1
    b.gt .l138_2
    cbz w8, .l138_3
    cmp w8, #1
    b.ne .l138_4
    ldr w8, [sp, #16]
    mov w9, #2147483647
    cmp w8, w9
    b.eq .l138_5
    ldr w9, [sp, #20]
    add w8, w9, w8, lsl #23
    mov w9, #1056964608
    add w8, w8, w9
    b .l138_6
.l138_2:
    cmp w8, #2
    b.eq .l138_5
    cmp w8, #3
    b.ne .l138_4
    mov w8, #2143289344
    b .l138_6
.l138_5:
    mov w8, #2139095040
    b .l138_6
.l138_4:
    mov w8, wzr
.l138_6:
    ldr w9, [sp, #12]
    orr w8, w8, w9, lsl #31
    fmov s0, w8
.l138_7:
    ldp x20, x19, [sp, #80]
    ldp x30, x21, [sp, #64]
    add sp, sp, #96
    ret
.l138_3:
    movi d0, #0000000000000000
    b .l138_7

strtod:
    sub sp, sp, #96
    stp x30, x21, [sp, #64]
    sub x21, x0, #1
    stp x20, x19, [sp, #80]
    mov x19, x1
    mov x20, x0
.l139_0:
    ldrb w0, [x21, #1]!
    bl isspace
    cbnz w0, .l139_0
    adrp x2, __lasm_formats+12
    add x2, x2, :lo12:__lasm_formats+12
    add x3, sp, #8
    mov x0, x21
    mov x1, #-1
    bl __lasm_read
    ldr w8, [sp, #8]
    cbz x19, .l139_1
    ldr x9, [sp, #40]
    cmp w8, #0
    csel x9, x20, x9, eq
    str x9, [x19]
.l139_1:
    cmp w8, #1
    b.gt .l139_2
    cbz w8, .l139_3
    cmp w8, #1
    b.ne .l139_4
    ldr w8, [sp, #16]
    mov w9, #2147483647
    cmp w8, w9
    b.eq .l139_5
    ldur x9, [sp, #20]
    add w8, w8, #1022
    add x8, x9, x8, lsl #52
    b .l139_6
.l139_2:
    cmp w8, #2
    b.eq .l139_5
    cmp w8, #3
    b.ne .l139_4
    mov x8, #9221120237041090560
    b .l139_6
.l139_5:
    mov x8, #9218868437227405312
    b .l139_6
.l139_4:
    mov x8, xzr
.l139_6:
    ldr w9, [sp, #12]
    orr x8, x8, x9, lsl #63
    fmov d0, x8
.l139_7:
    ldp x20, x19, [sp, #80]
    ldp x30, x21, [sp, #64]
    add sp, sp, #96
    ret
.l139_3:
    movi d0, #0000000000000000
    b .l139_7

strtold:
    sub sp, sp, #112
    stp x30, x21, [sp, #80]
    sub x21, x0, #1
    stp x20, x19, [sp, #96]
    mov x19, x1
    mov x20, x0
.l140_0:
    ldrb w0, [x21, #1]!
    bl isspace
    cbnz w0, .l140_0
    adrp x2, __lasm_formats+24
    add x2, x2, :lo12:__lasm_formats+24
    add x3, sp, #8
    mov x0, x21
    mov x1, #-1
    bl __lasm_read
    ldr w8, [sp, #8]
    cbz x19, .l140_1
    ldr x9, [sp, #40]
    cmp w8, #0
    csel x9, x20, x9, eq
    str x9, [x19]
.l140_1:
    cbz w8, .l140_2
    cmp w8, #1
    stp xzr, xzr, [sp, #64]
    b.ne .l140_3
    ldr w9, [sp, #16]
    mov w10, #1073610752
    mov w11, #2147483647
    add w10, w10, w9, lsl #16
    cmp w9, w11
    mov w9, #2147418112
    csel w9, w9, w10, eq
    b.ne .l140_4
.l140_3:
    cmp w8, #3
    mov w8, #2147418112
    mov w9, #2147450880
    csel w8, w9, w8, eq
    b .l140_5
.l140_2:
    adrp x8, .l140_6
    ldr q0, [x8, :lo12:.l140_6]
    b .l140_7
.l140_4:
    add x10, sp, #8
    mov x8, xzr
    add x11, sp, #64
    add x10, x10, #12
.l140_8:
    ldr w12, [x10, x8]
    str w12, [x11, x8]
    add x8, x8, #4
    cmp x8, #12
    b.ne .l140_8
    ldr w8, [sp, #32]
    add w8, w8, w9
.l140_5:
    ldr w9, [sp, #12]
    orr w8, w8, w9, lsl #31
    str w8, [sp, #76]
    ldr q0, [sp, #64]
.l140_7:
    ldp x20, x19, [sp, #96]
    ldp x30, x21, [sp, #80]
    add sp, sp, #112
    ret
    .section .rodata
    .balign 16
.l140_6:
    .xword 0x0000000000000000, 0x0000000000000000
    .balign 4

atof:
    mov x1, xzr
    b strtod

__lasm_scan:
    sub sp, sp, #224
    ldrb w8, [x1]
    stp x29, x30, [sp, #128]
    stp x28, x27, [sp, #144]
    stp x26, x25, [sp, #160]
    stp x24, x23, [sp, #176]
    stp x22, x21, [sp, #192]
    stp x20, x19, [sp, #208]
    cbz w8, .l142_0
    add x9, sp, #56
    mov w27, #1153
    mov x23, x1
    mov w29, wzr
    mov w19, #10
    mov w28, #1
    add x9, x9, #12
    movk w27, #1, lsl #16
    mov x25, x0
    mov x26, x2
    str w3, [sp, #12]
    stp x9, x0, [sp, #16]
    str x2, [sp, #40]
.l142_1:
    mov w0, w8
    bl isspace
    cbz w0, .l142_2
    sub x25, x25, #1
.l142_3:
    ldrb w0, [x25, #1]!
    bl isspace
    cbnz w0, .l142_3
    b .l142_4
.l142_2:
    ldrb w8, [x23]
    cmp w8, #37
    b.ne .l142_5
    ldrb w11, [x23, #1]!
    cmp w11, #42
    cinc x8, x23, eq
    ldrb w22, [x8]
    sub w9, w22, #48
    cmp w9, #9
    b.hi .l142_6
    mov x26, xzr
    mov x9, x22
.l142_7:
    madd x9, x26, x19, x9
    ldrb w22, [x8, #1]!
    sub w10, w22, #48
    cmp w10, #10
    sub x26, x9, #48
    mov x9, x22
    b.lo .l142_7
    b .l142_8
.l142_5:
    ldrb w9, [x25]
    cmp w9, w8
    b.ne .l142_9
    add x25, x25, #1
    b .l142_4
.l142_6:
    mov x26, xzr
.l142_8:
    mov w24, wzr
    add x19, x8, #1
    add x21, x8, #2
    mov w20, #4
.l142_10:
    sub x8, x22, #106
    cmp x8, #16
    b.hi .l142_11
    lsl x9, x28, x8
    tst x9, x27
    b.eq .l142_12
.l142_13:
    mov w20, #8
.l142_14:
    ldrb w22, [x19], #1
    add x21, x21, #1
    b .l142_10
.l142_12:
    cmp x8, #2
    b.ne .l142_15
    add w24, w24, #1
    b .l142_13
.l142_15:
    cmp x8, #4
    b.eq .l142_16
.l142_11:
    cmp x22, #76
    b.eq .l142_17
    cmp x22, #104
    b.ne .l142_18
    cmp w20, #0
    cinc w8, w20, lt
    asr w20, w8, #1
    b .l142_14
.l142_17:
    mov w20, #16
    b .l142_14
.l142_16:
    cmp w11, #42
    sub x23, x19, #1
    b.eq .l142_19
    ldr x26, [sp, #40]
    ldrsw x8, [x26, #24]
    tbz w8, #31, .l142_20
    add w9, w8, #8
    cmn w8, #8
    str w9, [x26, #24]
    b.hi .l142_20
    ldr x9, [x26, #8]
    add x8, x9, x8
    b .l142_21
.l142_18:
    subs x8, x22, #91
    stp w11, w29, [sp, #48]
    str x8, [sp, #32]
    b.eq .l142_22
    cmp x22, #99
    b.ne .l142_23
.l142_22:
    mov x29, x25
    b .l142_24
.l142_20:
    ldr x8, [x26]
    add x9, x8, #8
    str x9, [x26]
.l142_21:
    cmp w20, #8
    mov w9, #8
    ldr x8, [x8]
    csel w10, w20, w9, lt
    ldr x9, [sp, #24]
    cmp w10, #2
    sub x9, x25, x9
    b.eq .l142_25
    cmp w10, #4
    mov w19, #10
    b.eq .l142_26
    cmp w10, #8
    b.ne .l142_27
    str x9, [x8]
    b .l142_4
.l142_23:
    sub x29, x25, #1
.l142_28:
    ldrb w0, [x29, #1]!
    bl isspace
    cbnz w0, .l142_28
.l142_24:
    ldrb w12, [x29]
    cbz w12, .l142_29
    cmp x22, #37
    sub x23, x19, #1
    b.ne .l142_30
    cmp w12, #37
    b.ne .l142_31
    add x25, x29, #1
    ldr w29, [sp, #52]
    b .l142_19
.l142_30:
    cmp x22, #99
    mov w8, #2147483647
    csinc x8, x8, xzr, ne
    cmp x26, #0
    csel x8, x8, x26, eq
    add x9, x29, x8
    cmp x8, #0
    ldr x8, [sp, #32]
    csinv x1, x9, xzr, ge
    cmp x8, #24
    b.hi .l142_32
    lsl x8, x28, x8
    mov w9, #257
    movk w9, #256, lsl #16
    tst x8, x9
    b.eq .l142_32
    ldr w8, [sp, #48]
    ldr x26, [sp, #40]
    cmp w8, #42
    b.ne .l142_33
    mov x20, xzr
    b .l142_34
.l142_33:
    ldrsw x8, [x26, #24]
    tbz w8, #31, .l142_35
    add w9, w8, #8
    cmn w8, #8
    str w9, [x26, #24]
    b.hi .l142_35
    ldr x9, [x26, #8]
    add x8, x9, x8
    b .l142_36
.l142_35:
    ldr x8, [x26]
    add x9, x8, #8
    str x9, [x26]
.l142_36:
    ldr x20, [x8]
.l142_34:
    mov x24, x1
    cmp x22, #91
    b.ne .l142_37
    mov x8, x19
    ldrb w9, [x8], #1
    cmp w9, #94
    mov x9, x21
    csel x8, x19, x8, ne
    ldrb w10, [x8]
    cset w8, eq
.l142_38:
    cbz w10, .l142_31
    ldrb w10, [x9, x8]
    add x9, x9, #1
    cmp w10, #93
    b.ne .l142_38
    add x8, x9, x8
    sub x23, x8, #1
.l142_37:
    cmp x29, x24
    b.hs .l142_31
    mov x25, x29
.l142_39:
    ldrb w0, [x25]
    cbz w0, .l142_40
    cmp x22, #99
    b.eq .l142_41
    cmp x22, #115
    b.ne .l142_42
    bl isspace
    cbz w0, .l142_41
    b .l142_40
.l142_42:
    mov x9, x19
    ldrb w8, [x9], #1
    cmp w8, #94
    csel x9, x19, x9, ne
    cset w10, eq
    cmp x9, x23
    b.hs .l142_43
.l142_44:
    add x12, x19, x10
    add x11, x21, x10
    ldrb w13, [x12]
    cmp w13, #45
    ccmp x12, x9, #0, eq
    ccmp x11, x23, #2, hi
    b.lo .l142_45
    cmp w13, w0
    b.eq .l142_46
.l142_47:
    add x10, x10, #1
    add x11, x19, x10
    cmp x11, x23
    b.lo .l142_44
    b .l142_43
.l142_45:
    ldurb w12, [x12, #-1]
    cmp w12, w0
    b.hi .l142_47
    ldrb w11, [x11]
    cmp w11, w0
    b.lo .l142_47
.l142_46:
    cmp w8, #94
    b.ne .l142_41
    b .l142_40
.l142_43:
    cmp w8, #94
    b.ne .l142_40
.l142_41:
    cbz x20, .l142_48
    ldrb w8, [x25]
    strb w8, [x20], #1
.l142_48:
    add x25, x25, #1
    cmp x25, x24
    b.ne .l142_39
    mov x25, x24
.l142_40:
    ldr w8, [sp, #48]
    cmp x25, x29
    b.eq .l142_31
    ldr w29, [sp, #52]
    cmp x22, #99
    b.eq .l142_49
    cbz x20, .l142_49
    strb wzr, [x20]
.l142_49:
    cmp w8, #42
    cinc w29, w29, ne
    b .l142_19
.l142_26:
    str w9, [x8]
    b .l142_4
.l142_25:
    strh w9, [x8]
.l142_19:
    mov w19, #10
.l142_4:
    ldrb w8, [x23, #1]!
    cbnz w8, .l142_1
    b .l142_50
.l142_27:
    strb w9, [x8]
    b .l142_4
.l142_32:
    and w8, w22, #0xff
    ldr x26, [sp, #40]
    sub w9, w8, #65
    orr w10, w8, #0x20
    cmp w9, #26
    csel w8, w10, w8, lo
    sub w9, w8, #97
    cmp w9, #23
    b.hi .l142_31
    lsl w9, w28, w9
    mov w10, #49418
    movk w10, #144, lsl #16
    tst w9, w10
    b.eq .l142_51
    cmp w20, #8
    mov w9, #8
    mov x2, x1
    csel w9, w20, w9, lt
    cmp w8, #100
    cset w11, eq
    cmp w12, #45
    ccmp x29, x1, #2, eq
    cset w10, lo
    cmp w8, #105
    csinc w11, w11, wzr, ne
    b.ne .l142_52
    mov w14, wzr
    mov w19, #10
    b .l142_53
.l142_51:
    mov w8, #113
    tst w9, w8
    b.eq .l142_31
    cmp w24, #0
    mov w9, #2
    mov w10, #12
    cset w8, ne
    cmp w20, #16
    add x3, sp, #56
    csel x8, x9, x8, eq
    adrp x9, __lasm_formats
    add x9, x9, :lo12:__lasm_formats
    umaddl x2, w8, w10, x9
    mov x0, x29
    bl __lasm_read
    ldr w9, [sp, #56]
    cbz w9, .l142_31
    ldr w8, [sp, #104]
    cbnz w8, .l142_31
    ldp w8, w29, [sp, #48]
    ldr x25, [sp, #96]
    cmp w8, #42
    b.eq .l142_19
    ldrsw x8, [x26, #24]
    ldr x13, [sp, #16]
    add x14, sp, #112
    tbz w8, #31, .l142_54
    add w10, w8, #8
    cmn w8, #8
    str w10, [x26, #24]
    b.hi .l142_54
    ldr x10, [x26, #8]
    add x8, x10, x8
    b .l142_55
.l142_52:
    cmp w8, #111
    mov w19, #10
    b.ne .l142_56
    mov w14, #8
    b .l142_53
.l142_56:
    and w13, w8, #0xfffffff7
    cmp w13, #112
    b.ne .l142_57
    mov w14, #16
    b .l142_53
.l142_54:
    ldr x8, [x26]
    add x10, x8, #8
    str x10, [x26]
.l142_55:
    ldr x8, [x8]
    cmp w20, #16
    b.ne .l142_58
    cmp w9, #1
    mov w19, #10
    stp xzr, xzr, [sp, #112]
    b.ne .l142_59
    ldr w10, [sp, #64]
    mov w11, #1073610752
    mov w12, #2147483647
    add w11, w11, w10, lsl #16
    cmp w10, w12
    mov w10, #2147418112
    csel w10, w10, w11, eq
    b.ne .l142_60
.l142_59:
    cmp w9, #3
    mov w9, #2147418112
    mov w10, #2147450880
    csel w9, w10, w9, eq
    b .l142_61
.l142_58:
    mov w19, #10
    cmp w9, #3
    cbz w24, .l142_62
    b.eq .l142_63
    cmp w9, #2
    b.eq .l142_64
    cmp w9, #1
    b.ne .l142_65
    ldr w9, [sp, #64]
    mov w10, #2147483647
    cmp w9, w10
    b.ne .l142_66
.l142_64:
    mov x9, #9218868437227405312
    b .l142_67
.l142_57:
    cmp w8, #98
    mov w13, #2
    csel w14, w13, w19, eq
.l142_53:
    cmp w12, #45
    mov w13, #43
    ccmp w12, w13, #4, ne
    ccmp x29, x2, #2, eq
    cinc x15, x29, lo
    cmp x15, x2
    b.hs .l142_68
    ldrb w12, [x15]
    cmp w12, #48
    b.ne .l142_68
    add x25, x15, #1
    ldr w29, [sp, #52]
    cmp x25, x2
    b.hs .l142_69
    ldrb w12, [x25]
    b .l142_70
.l142_68:
    cmp w14, #0
    ldr w29, [sp, #52]
    mov w13, wzr
    csel w12, w19, w14, eq
    mov x25, x15
.l142_71:
    cmp w8, #105
    b.eq .l142_72
    cmp w8, #100
    b.ne .l142_73
.l142_72:
    cmp w10, #0
    mov x14, #-9223372036854775808
    cinv x14, x14, eq
    b .l142_74
.l142_73:
    mov x14, #-1
.l142_74:
    mov w15, wzr
    mov x16, xzr
    mov w17, w12
.l142_75:
    cmp x25, x2
    b.hs .l142_76
    ldrb w0, [x25]
    sub w18, w0, #48
    cmp w18, #10
    b.hs .l142_77
    b .l142_78
.l142_76:
    mov w0, wzr
.l142_77:
    sub w18, w0, #65
    add w1, w0, #32
    cmp w18, #26
    csel w18, w1, w0, lo
    sub w0, w18, #97
    cmp w0, #5
    b.hi .l142_79
    sub w18, w18, #87
.l142_78:
    cmp w18, w12
    b.hs .l142_79
    umulh x13, x16, x17
    add x25, x25, #1
    mul x16, x16, x17
    cmp xzr, x13
    cset w0, ne
    adds x18, x16, w18, uxtw
    csinc w0, w0, wzr, lo
    cmp xzr, x13
    csel x16, x16, x18, ne
    cmp x18, x14
    csinc w13, w0, wzr, ls
    cmp w13, #0
    mov w13, #1
    csinc w15, w15, wzr, eq
    b .l142_75
.l142_79:
    cbz w13, .l142_50
    cbz w15, .l142_80
    adrp x12, __lasm_errno
    mov w13, #34
    mov x16, x14
    str w13, [x12, :lo12:__lasm_errno]
.l142_80:
    cmp w15, #0
    csinc w11, w11, wzr, ne
    tst w10, w11
    ldr w11, [sp, #48]
    cneg x10, x16, ne
    cmp w11, #42
    b.eq .l142_4
    ldrsw x11, [x26, #24]
    tbz w11, #31, .l142_81
    add w12, w11, #8
    cmn w11, #8
    str w12, [x26, #24]
    b.hi .l142_81
    ldr x12, [x26, #8]
    add x11, x12, x11
    b .l142_82
.l142_81:
    ldr x11, [x26]
    add x12, x11, #8
    str x12, [x26]
.l142_82:
    cmp w8, #112
    mov w8, #8
    csel w9, w8, w9, eq
    ldr x8, [x11]
    cmp w9, #2
    b.eq .l142_83
    cmp w9, #4
    b.eq .l142_84
    cmp w9, #8
    b.ne .l142_85
    str x10, [x8]
    b .l142_86
.l142_69:
    mov w12, wzr
.l142_70:
    sub w13, w12, #65
    add w16, w12, #32
    cmp w13, #26
    csel w12, w16, w12, lo
    tst w14, w19
    b.ne .l142_87
    cmp w12, #120
    b.ne .l142_87
    add x25, x15, #2
    mov w12, #16
    b .l142_88
.l142_87:
    cmp w14, #7
    b.hi .l142_89
    ldr w13, [sp, #12]
    cbz w13, .l142_89
    cmp w12, #98
    b.ne .l142_89
    add x25, x15, #2
    mov w12, #2
.l142_88:
    mov w13, #1
    b .l142_71
.l142_84:
    str w10, [x8]
    b .l142_86
.l142_83:
    strh w10, [x8]
    b .l142_86
.l142_85:
    strb w10, [x8]
    b .l142_86
.l142_89:
    cmp w14, #0
    mov w12, #8
    mov w13, #1
    csel w12, w12, w14, eq
    b .l142_71
.l142_62:
    b.eq .l142_90
    cmp w9, #2
    b.eq .l142_91
    cmp w9, #1
    b.ne .l142_92
    ldr w9, [sp, #64]
    mov w10, #2147483647
    cmp w9, w10
    b.ne .l142_93
.l142_91:
    mov w9, #2139095040
    b .l142_94
.l142_60:
    mov x9, xzr
.l142_95:
    ldr w11, [x13, x9]
    str w11, [x14, x9]
    add x9, x9, #4
    cmp x9, #12
    b.ne .l142_95
    ldr w9, [sp, #80]
    add w9, w9, w10
.l142_61:
    ldr w10, [sp, #60]
    orr w9, w9, w10, lsl #31
    str w9, [sp, #124]
    ldr q0, [sp, #112]
    str q0, [x8]
    b .l142_86
.l142_63:
    mov x9, #9221120237041090560
    b .l142_67
.l142_65:
    mov x9, xzr
    b .l142_67
.l142_90:
    mov w9, #2143289344
    b .l142_94
.l142_92:
    mov w9, wzr
    b .l142_94
.l142_66:
    ldur x10, [sp, #68]
    add w9, w9, #1022
    add x9, x10, x9, lsl #52
.l142_67:
    ldr w10, [sp, #60]
    orr x9, x9, x10, lsl #63
    str x9, [x8]
    b .l142_86
.l142_93:
    ldr w10, [sp, #68]
    add w9, w10, w9, lsl #23
    mov w10, #1056964608
    add w9, w9, w10
.l142_94:
    ldr w10, [sp, #60]
    orr w9, w9, w10, lsl #31
    str w9, [x8]
.l142_86:
    add w29, w29, #1
    b .l142_4
.l142_0:
    mov w29, wzr
    b .l142_50
.l142_31:
    ldr w29, [sp, #52]
    b .l142_50
.l142_9:
    orr w8, w9, w29
    cmp w8, #0
    b .l142_96
.l142_29:
    ldr w29, [sp, #52]
    cmp w29, #0
.l142_96:
    csinv w29, w29, wzr, ne
.l142_50:
    mov w0, w29
    ldp x20, x19, [sp, #208]
    ldp x22, x21, [sp, #192]
    ldp x24, x23, [sp, #176]
    ldp x26, x25, [sp, #160]
    ldp x28, x27, [sp, #144]
    ldp x29, x30, [sp, #128]
    add sp, sp, #224
    ret

vsscanf:
    sub sp, sp, #48
    ldp q0, q1, [x2]
    mov x2, sp
    mov w3, wzr
    str x30, [sp, #32]
    stp q0, q1, [sp]
    bl __lasm_scan
    ldr x30, [sp, #32]
    add sp, sp, #48
    ret

sscanf:
    sub sp, sp, #224
    mov x8, #-48
    mov x9, sp
    add x10, sp, #128
    movk x8, #65408, lsl #32
    add x9, x9, #128
    stp x2, x3, [sp, #128]
    stp x8, x30, [sp, #200]
    add x8, x10, #48
    add x2, sp, #176
    str x9, [sp, #192]
    add x9, sp, #224
    mov w3, wzr
    stp x4, x5, [sp, #144]
    stp x6, x7, [sp, #160]
    stp q0, q1, [sp]
    stp q2, q3, [sp, #32]
    stp q4, q5, [sp, #64]
    stp q6, q7, [sp, #96]
    stp x9, x8, [sp, #176]
    bl __lasm_scan
    ldr x30, [sp, #208]
    add sp, sp, #224
    ret

__isoc99_vsscanf:
    sub sp, sp, #48
    ldp q0, q1, [x2]
    mov x2, sp
    mov w3, wzr
    str x30, [sp, #32]
    stp q0, q1, [sp]
    bl __lasm_scan
    ldr x30, [sp, #32]
    add sp, sp, #48
    ret

__isoc99_sscanf:
    sub sp, sp, #224
    mov x8, #-48
    mov x9, sp
    add x10, sp, #128
    movk x8, #65408, lsl #32
    add x9, x9, #128
    stp x2, x3, [sp, #128]
    stp x8, x30, [sp, #200]
    add x8, x10, #48
    add x2, sp, #176
    str x9, [sp, #192]
    add x9, sp, #224
    mov w3, wzr
    stp x4, x5, [sp, #144]
    stp x6, x7, [sp, #160]
    stp q0, q1, [sp]
    stp q2, q3, [sp, #32]
    stp q4, q5, [sp, #64]
    stp q6, q7, [sp, #96]
    stp x9, x8, [sp, #176]
    bl __lasm_scan
    ldr x30, [sp, #208]
    add sp, sp, #224
    ret

__isoc23_vsscanf:
    sub sp, sp, #48
    ldp q0, q1, [x2]
    mov x2, sp
    mov w3, #1
    str x30, [sp, #32]
    stp q0, q1, [sp]
    bl __lasm_scan
    ldr x30, [sp, #32]
    add sp, sp, #48
    ret

__isoc23_sscanf:
    sub sp, sp, #224
    mov x8, #-48
    mov x9, sp
    add x10, sp, #128
    movk x8, #65408, lsl #32
    add x9, x9, #128
    stp x2, x3, [sp, #128]
    stp x8, x30, [sp, #200]
    add x8, x10, #48
    add x2, sp, #176
    str x9, [sp, #192]
    add x9, sp, #224
    mov w3, #1
    stp x4, x5, [sp, #144]
    stp x6, x7, [sp, #160]
    stp q0, q1, [sp]
    stp q2, q3, [sp, #32]
    stp q4, q5, [sp, #64]
    stp q6, q7, [sp, #96]
    stp x9, x8, [sp, #176]
    bl __lasm_scan
    ldr x30, [sp, #208]
    add sp, sp, #224
    ret

__lasm_formats:
    .word 24, 4294967170, 127, 53, 4294966274, 1023, 113, 4294950914
    .word 16383
    .balign 4

clock_gettime:
    mov w8, #113
    mov x2, xzr
    sxtw x0, w0
    svc #0
    tbz x0, #63, .l150_0
    neg w8, w0
    adrp x9, __lasm_errno
    str w8, [x9, :lo12:__lasm_errno]
.l150_0:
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
    tbz x0, #63, .l151_0
    neg w8, w0
    adrp x10, __lasm_errno
    str w8, [x10, :lo12:__lasm_errno]
.l151_0:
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
    tbz x0, #63, .l152_0
    neg w8, w0
    adrp x10, __lasm_errno
    str w8, [x10, :lo12:__lasm_errno]
.l152_0:
    ldr x0, [sp]
    cbz x9, .l152_1
    str x0, [x9]
.l152_1:
    add sp, sp, #16
    ret

clock:
    sub sp, sp, #16
    mov w0, #2
    mov x1, sp
    mov w8, #113
    mov x2, xzr
    svc #0
    tbz x0, #63, .l153_0
    neg w8, w0
    adrp x9, __lasm_errno
    str w8, [x9, :lo12:__lasm_errno]
.l153_0:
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
    b.ne .l154_0
    mov x1, x0
    mov x0, xzr
    mov w8, #113
    mov x2, xzr
    svc #0
    tbz x0, #63, .l154_1
    neg w8, w0
    adrp x9, __lasm_errno
    str w8, [x9, :lo12:__lasm_errno]
.l154_1:
    mov w0, #1
    ret
.l154_0:
    mov w0, wzr
    ret

difftime:
    sub x8, x0, x1
    scvtf d0, x8
    ret

scalbn:
    cmp w0, #1024
    b.lt .l156_0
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
    b .l156_1
.l156_0:
    cmn w0, #1023
    b.gt .l156_1
    mov x8, #243194379878006784
    cmn w0, #1992
    fmov d1, x8
    fmul d0, d0, d1
    b.hi .l156_2
    fmov d1, x8
    add w8, w0, #1938
    cmn w0, #2960
    mov w9, #-1022
    csel w0, w9, w8, lo
    fmul d0, d0, d1
    b .l156_1
.l156_2:
    add w0, w0, #969
.l156_1:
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
    b.vs .l161_0
    adrp x8, .l161_1
    ldr d2, [x8, :lo12:.l161_1]
    fcmp d0, d2
    b.le .l161_2
    mov x8, #9218868437227405312
    fmov d2, x8
    b .l161_3
.l161_2:
    adrp x8, .l161_4
    movi d2, #0000000000000000
    ldr d3, [x8, :lo12:.l161_4]
    fcmp d0, d3
    b.pl .l161_5
.l161_3:
    fmov d0, d2
    ret
.l161_5:
    adrp x8, .l161_6
    adrp x9, __lasm_exp_table
    add x9, x9, :lo12:__lasm_exp_table
    ldr d2, [x8, :lo12:.l161_6]
    adrp x8, .l161_7
    ldr d5, [x8, :lo12:.l161_7]
    adrp x8, .l161_8
    fmul d3, d0, d2
    fmov d2, #0.50000000
    ldr d6, [x8, :lo12:.l161_8]
    adrp x8, .l161_9
    ldr d17, [x8, :lo12:.l161_9]
    adrp x8, .l161_10
    fadd d3, d3, d2
    frintm d4, d3
    fmul d5, d4, d5
    fmul d6, d4, d6
    fmul d4, d4, d17
    fadd d0, d0, d5
    fadd d1, d1, d4
    ldr d4, [x8, :lo12:.l161_10]
    adrp x8, .l161_11
    fadd d5, d6, d0
    fsub d7, d5, d0
    fsub d16, d5, d7
    fsub d6, d6, d7
    fsub d0, d0, d16
    fadd d0, d6, d0
    ldr d6, [x8, :lo12:.l161_11]
    adrp x8, .l161_12
    fadd d0, d1, d0
    fadd d1, d5, d0
    fmul d4, d1, d4
    fsub d5, d5, d1
    fadd d4, d4, d6
    ldr d6, [x8, :lo12:.l161_12]
    adrp x8, .l161_13
    fadd d0, d0, d5
    fmul d4, d1, d4
    fadd d4, d4, d6
    ldr d6, [x8, :lo12:.l161_13]
    adrp x8, .l161_14
    fmul d4, d1, d4
    fadd d4, d4, d6
    ldr d6, [x8, :lo12:.l161_14]
    fcvtms w8, d3
    fmul d4, d1, d4
    and w10, w8, #0x1f
    asr w0, w8, #5
    add x9, x9, w10, uxtw #4
    adrp x10, .l161_15
    cmn w0, #1022
    fadd d4, d4, d6
    fmul d6, d1, d1
    fmul d4, d1, d4
    fadd d4, d4, d2
    fmul d4, d6, d4
    ldp d5, d6, [x9]
    fadd d0, d0, d4
    ldr d4, [x10, :lo12:.l161_15]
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
    b.gt .l161_16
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
    b.le .l161_17
    fadd d0, d0, d1
    b scalbn
.l161_17:
    fmov d2, #-0.50000000
    fmul d2, d0, d2
    fcmp d3, d2
    b.pl .l161_18
    fsub d0, d1, d0
.l161_16:
    b scalbn
.l161_18:
    fmov d0, d1
    b scalbn
.l161_0:
    fmov d2, d0
    b .l161_3
    .section .rodata
    .balign 8
.l161_1:
    .xword 0x4086300000000000
.l161_4:
    .xword 0xc087500000000000
.l161_6:
    .xword 0x40471547652b82fe
.l161_7:
    .xword 0xbf962e42fee00000
.l161_8:
    .xword 0xbd9a39ef35600000
.l161_9:
    .xword 0xbb993c7673007e5f
.l161_10:
    .xword 0x3f2a01a01a01a01a
.l161_11:
    .xword 0x3f56c16c16c16c17
.l161_12:
    .xword 0x3f81111111111111
.l161_13:
    .xword 0x3fa5555555555555
.l161_14:
    .xword 0x3fc5555555555555
.l161_15:
    .xword 0x41a0000002000000
    .balign 4

exp:
    movi d1, #0000000000000000
    b __lasm_exp

exp2:
    str d8, [sp, #-16]!
    fabs d1, d0
    adrp x8, .l163_0
    str x30, [sp, #8]
    ldr d2, [x8, :lo12:.l163_0]
    fcmp d1, d2
    b.le .l163_1
    movi d1, #0000000000000000
.l163_2:
    ldr x30, [sp, #8]
    ldr d8, [sp], #16
    b __lasm_exp
.l163_1:
    frintm d1, d0
    fcmp d1, d0
    b.ne .l163_3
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
.l163_3:
    fmov d1, #0.50000000
    adrp x8, .l163_4
    fadd d1, d0, d1
    frintm d8, d1
    ldr d1, [x8, :lo12:.l163_4]
    fcmp d8, d1
    b.le .l163_5
    fsub d0, d0, d8
    adrp x8, .l163_6
    adrp x9, .l163_7
    ldr d1, [x8, :lo12:.l163_6]
    adrp x8, .l163_8
    ldr d3, [x9, :lo12:.l163_7]
    fmul d1, d0, d1
    fsub d2, d1, d0
    fsub d1, d1, d2
    ldr d2, [x8, :lo12:.l163_8]
    adrp x8, .l163_9
    ldr d5, [x8, :lo12:.l163_9]
    adrp x8, .l163_10
    fmul d2, d0, d2
    fmul d4, d1, d3
    fmul d6, d1, d5
    fsub d1, d0, d1
    fsub d4, d4, d2
    fmul d3, d1, d3
    fmul d1, d1, d5
    fsub d4, d4, d6
    ldr d6, [x8, :lo12:.l163_10]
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
.l163_5:
    adrp x8, .l163_6
    adrp x9, .l163_7
    ldr d1, [x8, :lo12:.l163_6]
    adrp x8, .l163_8
    ldr d3, [x9, :lo12:.l163_7]
    fmul d1, d0, d1
    fsub d2, d1, d0
    fsub d1, d1, d2
    ldr d2, [x8, :lo12:.l163_8]
    adrp x8, .l163_9
    ldr d5, [x8, :lo12:.l163_9]
    adrp x8, .l163_10
    fmul d2, d0, d2
    fmul d4, d1, d3
    fsub d6, d0, d1
    fmul d1, d1, d5
    fsub d4, d4, d2
    fmul d3, d6, d3
    fsub d1, d4, d1
    ldr d4, [x8, :lo12:.l163_10]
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
    b .l163_2
    .section .rodata
    .balign 8
.l163_0:
    .xword 0x4091300000000000
.l163_4:
    .xword 0xc08fe00000000000
.l163_6:
    .xword 0x41a0000002000000
.l163_7:
    .xword 0x3fe62e4300000000
.l163_8:
    .xword 0x3fe62e42fefa39ef
.l163_9:
    .xword 0x3e205c6110000000
.l163_10:
    .xword 0x3c7abc9e3b39803f
    .balign 4

exp10:
    fabs d1, d0
    mov x8, #4645744490609377280
    fmov d2, x8
    fcmp d1, d2
    b.le .l164_0
    fmov d1, #3.00000000
    fmul d0, d0, d1
    movi d1, #0000000000000000
    b __lasm_exp
.l164_0:
    adrp x8, .l164_1
    adrp x9, .l164_2
    ldr d1, [x8, :lo12:.l164_1]
    adrp x8, .l164_3
    ldr d3, [x9, :lo12:.l164_2]
    fmul d1, d0, d1
    fsub d2, d1, d0
    fsub d1, d1, d2
    ldr d2, [x8, :lo12:.l164_3]
    adrp x8, .l164_4
    ldr d5, [x8, :lo12:.l164_4]
    adrp x8, .l164_5
    fmul d2, d0, d2
    fmul d4, d1, d3
    fsub d6, d0, d1
    fmul d1, d1, d5
    fsub d4, d4, d2
    fmul d3, d6, d3
    fadd d1, d1, d4
    ldr d4, [x8, :lo12:.l164_5]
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
.l164_1:
    .xword 0x41a0000002000000
.l164_2:
    .xword 0x40026bb1b8000000
    .balign 8
.l164_3:
    .xword 0x40026bb1bbb55516
.l164_4:
    .xword 0x3e5daaa8b0000000
.l164_5:
    .xword 0xbcaf48ad494ea3e9
    .balign 4

__lasm_expm1:
    adrp x8, .l165_0
    fmov d2, #0.50000000
    movi d17, #0000000000000000
    ldr d1, [x8, :lo12:.l165_0]
    adrp x8, .l165_1
    adrp x9, __lasm_exp_table
    add x9, x9, :lo12:__lasm_exp_table
    ldr d4, [x8, :lo12:.l165_1]
    adrp x8, .l165_2
    fmul d1, d0, d1
    ldr d5, [x8, :lo12:.l165_2]
    adrp x8, .l165_3
    ldr d16, [x8, :lo12:.l165_3]
    adrp x8, .l165_4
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
    ldr d5, [x8, :lo12:.l165_4]
    adrp x8, .l165_5
    ldr d6, [x8, :lo12:.l165_5]
    adrp x8, .l165_6
    fadd d3, d3, d0
    fadd d0, d4, d3
    fmul d5, d0, d5
    fsub d4, d4, d0
    fadd d5, d5, d6
    ldr d6, [x8, :lo12:.l165_6]
    adrp x8, .l165_7
    fadd d3, d3, d4
    fmul d5, d0, d5
    fadd d5, d5, d6
    ldr d6, [x8, :lo12:.l165_7]
    adrp x8, .l165_8
    fmul d5, d0, d5
    fadd d5, d5, d6
    ldr d6, [x8, :lo12:.l165_8]
    fcvtms w8, d1
    fmul d5, d0, d5
    and w10, w8, #0x1f
    lsr w8, w8, #5
    add x9, x9, w10, uxtw #4
    adrp x10, .l165_9
    add w8, w8, #1023
    lsl x8, x8, #52
    fadd d5, d5, d6
    fmul d6, d0, d0
    fmul d5, d0, d5
    fadd d2, d5, d2
    ldp d4, d5, [x9]
    fmul d2, d6, d2
    fadd d1, d3, d2
    ldr d3, [x10, :lo12:.l165_9]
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
.l165_0:
    .xword 0x40471547652b82fe
.l165_1:
    .xword 0xbf962e42fee00000
.l165_2:
    .xword 0xbd9a39ef35600000
.l165_3:
    .xword 0xbb993c7673007e5f
.l165_4:
    .xword 0x3f2a01a01a01a01a
.l165_5:
    .xword 0x3f56c16c16c16c17
.l165_6:
    .xword 0x3f81111111111111
.l165_7:
    .xword 0x3fa5555555555555
.l165_8:
    .xword 0x3fc5555555555555
.l165_9:
    .xword 0x41a0000002000000
    .balign 4

expm1:
    fmov d1, d0
    fcmp d0, #0.0
    b.eq .l166_0
    b.vs .l166_0
    fabs d2, d0
    mov x8, #4363988038922010624
    fmov d1, x8
    fcmp d2, d1
    b.pl .l166_1
    fmov d1, d0
.l166_0:
    fmov d0, d1
    ret
.l166_1:
    adrp x8, .l166_2
    ldr d1, [x8, :lo12:.l166_2]
    fcmp d0, d1
    b.le .l166_3
    movi d1, #0000000000000000
    b __lasm_exp
.l166_3:
    mov x8, #-4592545720011063296
    fmov d1, x8
    fcmp d0, d1
    fmov d1, #-1.00000000
    b.mi .l166_0
    adrp x8, .l166_4
    ldr d1, [x8, :lo12:.l166_4]
    fcmp d2, d1
    b.pl .l166_5
    adrp x8, .l166_6
    fmov d3, #0.50000000
    ldr d1, [x8, :lo12:.l166_6]
    adrp x8, .l166_7
    ldr d2, [x8, :lo12:.l166_7]
    adrp x8, .l166_8
    fmul d1, d0, d1
    fadd d1, d1, d2
    ldr d2, [x8, :lo12:.l166_8]
    adrp x8, .l166_9
    ldr d4, [x8, :lo12:.l166_9]
    adrp x8, .l166_10
    ldr d5, [x8, :lo12:.l166_10]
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
    b .l166_0
.l166_5:
    str x30, [sp, #-16]!
    bl __lasm_expm1
    fmov d1, d0
    ldr x30, [sp], #16
    b .l166_0
    .section .rodata
    .balign 8
.l166_2:
    .xword 0x4086280000000000
.l166_4:
    .xword 0x3f761e4f765fd8ae
.l166_6:
    .xword 0x3f2a01a01a01a01a
.l166_7:
    .xword 0x3f56c16c16c16c17
.l166_8:
    .xword 0x3f81111111111111
.l166_9:
    .xword 0x3fa5555555555555
.l166_10:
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
    adrp x11, .l167_0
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
    adrp x9, .l167_1
    fadd d5, d5, d16
    fmul d1, d1, d3
    fadd d4, d4, d5
    fmov d5, #0.12500000
    fadd d3, d1, d4
    ldr d4, [x11, :lo12:.l167_0]
    adrp x11, .l167_2
    fadd d1, d2, d3
    fmul d4, d1, d4
    fmul d17, d1, d1
    fsub d2, d2, d1
    fadd d4, d4, d5
    ldr d5, [x11, :lo12:.l167_2]
    adrp x11, .l167_3
    fadd d2, d3, d2
    fmul d4, d1, d4
    fsub d4, d5, d4
    ldr d5, [x11, :lo12:.l167_3]
    adrp x11, .l167_4
    fmul d4, d1, d4
    fsub d4, d5, d4
    ldr d5, [x11, :lo12:.l167_4]
    adrp x11, .l167_5
    ldr d6, [x11, :lo12:.l167_5]
    fmul d5, d1, d5
    fmul d4, d1, d4
    fsub d16, d5, d1
    fsub d4, d6, d4
    ldr d6, [x9, :lo12:.l167_1]
    adrp x9, .l167_6
    ldr d24, [x9, :lo12:.l167_6]
    adrp x9, .l167_7
    fmul d6, d7, d6
    fsub d5, d5, d16
    fmov d16, #0.25000000
    ldr d27, [x9, :lo12:.l167_7]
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
.l167_0:
    .xword 0xbfbc71c71c71c71c
.l167_1:
    .xword 0x3fe62e42fefa2000
.l167_2:
    .xword 0x3fc2492492492492
.l167_3:
    .xword 0x3fc5555555555555
    .balign 8
.l167_4:
    .xword 0x41a0000002000000
.l167_5:
    .xword 0x3fc999999999999a
.l167_6:
    .xword 0x3fd5555555555555
.l167_7:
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
    b.hs .l168_0
    str x30, [sp, #-16]!
    movi d1, #0000000000000000
    bl __lasm_log
    ldr x30, [sp], #16
    ret
.l168_0:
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
    b.hs .l169_0
    str x30, [sp, #-16]!
    movi d1, #0000000000000000
    bl __lasm_log
    adrp x8, .l169_1
    adrp x9, .l169_2
    ldr d2, [x8, :lo12:.l169_1]
    adrp x8, .l169_3
    ldr d4, [x9, :lo12:.l169_2]
    fmul d2, d0, d2
    fsub d3, d2, d0
    fsub d2, d2, d3
    ldr d3, [x8, :lo12:.l169_3]
    adrp x8, .l169_4
    ldr d7, [x8, :lo12:.l169_4]
    adrp x8, .l169_5
    fmul d5, d0, d3
    fmul d1, d1, d3
    fmul d6, d2, d4
    fsub d16, d0, d2
    fmul d2, d2, d7
    fsub d6, d6, d5
    fmul d4, d16, d4
    fmul d7, d16, d7
    fsub d2, d6, d2
    ldr d6, [x8, :lo12:.l169_5]
    fmul d0, d0, d6
    fadd d2, d4, d2
    fadd d0, d0, d1
    fsub d2, d2, d7
    fadd d0, d0, d2
    fadd d0, d5, d0
    ldr x30, [sp], #16
    ret
.l169_0:
    mov x8, #9221120237041090560
    fcmp d0, #0.0
    fmov d1, x8
    mov x8, #-4503599627370496
    fcsel d0, d1, d0, mi
    fmov d1, x8
    fcsel d0, d1, d0, eq
    ret
    .section .rodata
.l169_1:
    .xword 0x41a0000002000000
.l169_2:
    .xword 0x3ff7154768000000
    .balign 8
.l169_3:
    .xword 0x3ff71547652b82fe
.l169_4:
    .xword 0x3e46a3e810000000
.l169_5:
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
    b.hs .l170_0
    str x30, [sp, #-16]!
    movi d1, #0000000000000000
    bl __lasm_log
    adrp x8, .l170_1
    adrp x9, .l170_2
    ldr d2, [x8, :lo12:.l170_1]
    adrp x8, .l170_3
    ldr d4, [x9, :lo12:.l170_2]
    fmul d2, d0, d2
    fsub d3, d2, d0
    fsub d2, d2, d3
    ldr d3, [x8, :lo12:.l170_3]
    adrp x8, .l170_4
    ldr d7, [x8, :lo12:.l170_4]
    adrp x8, .l170_5
    fmul d5, d0, d3
    fmul d1, d1, d3
    fmul d6, d2, d4
    fsub d16, d0, d2
    fmul d2, d2, d7
    fsub d6, d6, d5
    fmul d4, d16, d4
    fmul d7, d16, d7
    fsub d2, d6, d2
    ldr d6, [x8, :lo12:.l170_5]
    fmul d0, d0, d6
    fadd d2, d4, d2
    fadd d0, d0, d1
    fsub d2, d2, d7
    fadd d0, d0, d2
    fadd d0, d5, d0
    ldr x30, [sp], #16
    ret
.l170_0:
    mov x8, #9221120237041090560
    fcmp d0, #0.0
    fmov d1, x8
    mov x8, #-4503599627370496
    fcsel d0, d1, d0, mi
    fmov d1, x8
    fcsel d0, d1, d0, eq
    ret
    .section .rodata
.l170_1:
    .xword 0x41a0000002000000
.l170_2:
    .xword 0x3fdbcb7b18000000
    .balign 8
.l170_3:
    .xword 0x3fdbcb7b1526e50e
.l170_4:
    .xword 0x3e26c8d790000000
.l170_5:
    .xword 0x3c695355baaafad3
    .balign 4

log1p:
    mov x8, #9218868437227405312
    fmov d1, x8
    fcmp d0, d1
    b.eq .l171_0
    b.vs .l171_0
    fabs d1, d0
    mov x8, #4363988038922010624
    fmov d2, x8
    fcmp d1, d2
    b.mi .l171_0
    fmov d1, #-1.00000000
    fcmp d0, d1
    b.ls .l171_1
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
.l171_0:
    ret
.l171_1:
    mov x8, #9221120237041090560
    mov x9, #-4503599627370496
    fmov d0, x8
    fmov d1, x9
    fcsel d0, d1, d0, eq
    ret

pow:
    fmov d2, #1.00000000
    fcmp d0, d2
    b.eq .l172_0
    sub sp, sp, #48
    stp d9, d8, [sp, #16]
    fmov d8, d1
    fcmp d1, #0.0
    stp x30, x19, [sp, #32]
    b.eq .l172_1
    fmov d3, d0
    fcmp d0, d8
    b.vs .l172_2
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
    b.pl .l172_3
    cbz w8, .l172_3
    fcvtzs x9, d8
    and w19, w9, #0x1
.l172_3:
    mov x9, #9218868437227405312
    fabs d0, d3
    fmov d1, x9
    fcmp d2, d1
    b.ne .l172_4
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
    b .l172_1
.l172_4:
    fcmp d3, #0.0
    b.eq .l172_5
    fmov d1, x9
    fcmp d0, d1
    b.eq .l172_5
    fcmp d3, #0.0
    eor w8, w8, #0x1
    csel w8, wzr, w8, pl
    tbnz w8, #0, .l172_6
    fmov d1, #1.00000000
    fcmp d0, d1
    b.eq .l172_7
    mov x8, #4899916394579099648
    fmov d1, x8
    fcmp d2, d1
    b.le .l172_8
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
    b .l172_7
.l172_5:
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
    b .l172_1
.l172_6:
    mov x8, #9221120237041090560
    fmov d2, x8
    b .l172_1
.l172_8:
    movi d1, #0000000000000000
    movi d9, #0000000000000000
    str q3, [sp]
    bl __lasm_log
    adrp x8, .l172_9
    fmul d1, d1, d8
    ldr d2, [x8, :lo12:.l172_9]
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
.l172_7:
    fcmp d3, #0.0
    fneg d0, d1
    cset w8, mi
    tst w8, w19
    fcsel d2, d0, d1, ne
.l172_1:
    ldp x30, x19, [sp, #32]
    ldp d9, d8, [sp, #16]
    add sp, sp, #48
.l172_0:
    fmov d0, d2
    ret
.l172_2:
    fadd d2, d3, d8
    b .l172_1
    .section .rodata
    .balign 8
.l172_9:
    .xword 0x41a0000002000000
    .balign 4

cbrt:
    fmov d2, d0
    fcmp d0, #0.0
    b.eq .l173_0
    fabs d0, d2
    mov x8, #9218868437227405312
    fmov d1, x8
    fcmp d0, d1
    b.pl .l173_0
    sub sp, sp, #32
    movi d1, #0000000000000000
    str x30, [sp, #16]
    str q2, [sp]
    bl __lasm_log
    adrp x8, .l173_1
    adrp x9, .l173_2
    ldr d2, [x8, :lo12:.l173_1]
    adrp x8, .l173_3
    ldr d4, [x9, :lo12:.l173_2]
    fmul d2, d0, d2
    fsub d3, d2, d0
    fsub d2, d2, d3
    ldr d3, [x8, :lo12:.l173_3]
    adrp x8, .l173_4
    ldr d7, [x8, :lo12:.l173_4]
    adrp x8, .l173_5
    fmul d5, d0, d3
    fmul d1, d1, d3
    fmul d6, d2, d4
    fsub d16, d0, d2
    fmul d2, d2, d7
    fsub d6, d6, d5
    fmul d4, d16, d4
    fmul d7, d16, d7
    fsub d2, d6, d2
    ldr d6, [x8, :lo12:.l173_5]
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
.l173_0:
    fmov d0, d2
    ret
    .section .rodata
.l173_1:
    .xword 0x41a0000002000000
.l173_2:
    .xword 0x3fd5555558000000
    .balign 8
.l173_3:
    .xword 0x3fd5555555555555
.l173_4:
    .xword 0x3e25555558000000
.l173_5:
    .xword 0x3c75555555555555
    .balign 4

__lasm_half_exp:
    adrp x8, .l174_0
    fmov d2, #0.50000000
    movi d17, #0000000000000000
    ldr d1, [x8, :lo12:.l174_0]
    adrp x8, .l174_1
    adrp x9, __lasm_exp_table
    add x9, x9, :lo12:__lasm_exp_table
    ldr d4, [x8, :lo12:.l174_1]
    adrp x8, .l174_2
    fmul d1, d0, d1
    ldr d5, [x8, :lo12:.l174_2]
    adrp x8, .l174_3
    ldr d16, [x8, :lo12:.l174_3]
    adrp x8, .l174_4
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
    ldr d5, [x8, :lo12:.l174_4]
    adrp x8, .l174_5
    ldr d6, [x8, :lo12:.l174_5]
    adrp x8, .l174_6
    fadd d0, d3, d0
    fadd d3, d4, d0
    fmul d5, d3, d5
    fsub d4, d4, d3
    fadd d5, d5, d6
    ldr d6, [x8, :lo12:.l174_6]
    adrp x8, .l174_7
    fadd d0, d0, d4
    fmul d5, d3, d5
    fadd d5, d5, d6
    ldr d6, [x8, :lo12:.l174_7]
    adrp x8, .l174_8
    fmul d5, d3, d5
    fadd d5, d5, d6
    ldr d6, [x8, :lo12:.l174_8]
    fcvtms w8, d1
    fmul d5, d3, d5
    and w10, w8, #0x1f
    asr w8, w8, #5
    add x9, x9, w10, uxtw #4
    adrp x10, .l174_9
    sub w0, w8, #1
    fadd d5, d5, d6
    fmul d6, d3, d3
    fmul d5, d3, d5
    fadd d2, d5, d2
    ldp d4, d5, [x9]
    fmul d2, d6, d2
    fadd d0, d0, d2
    ldr d2, [x10, :lo12:.l174_9]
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
.l174_0:
    .xword 0x40471547652b82fe
.l174_1:
    .xword 0xbf962e42fee00000
.l174_2:
    .xword 0xbd9a39ef35600000
.l174_3:
    .xword 0xbb993c7673007e5f
.l174_4:
    .xword 0x3f2a01a01a01a01a
.l174_5:
    .xword 0x3f56c16c16c16c17
.l174_6:
    .xword 0x3f81111111111111
.l174_7:
    .xword 0x3fa5555555555555
.l174_8:
    .xword 0x3fc5555555555555
.l174_9:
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
    b.mi .l175_0
    adrp x8, .l175_1
    ldr d1, [x8, :lo12:.l175_1]
    fcmp d0, d1
    b.pl .l175_2
    fmul d0, d3, d3
    adrp x8, .l175_3
    ldr d1, [x8, :lo12:.l175_3]
    adrp x8, .l175_4
    ldr d2, [x8, :lo12:.l175_4]
    adrp x8, .l175_5
    fmul d1, d0, d1
    fadd d1, d1, d2
    ldr d2, [x8, :lo12:.l175_5]
    adrp x8, .l175_6
    fmul d1, d0, d1
    fadd d1, d1, d2
    ldr d2, [x8, :lo12:.l175_6]
    fmul d1, d0, d1
    fmul d0, d0, d3
    fadd d1, d1, d2
    fmul d0, d0, d1
    fadd d3, d0, d3
.l175_0:
    fmov d0, d3
    b .l175_7
.l175_2:
    mov x8, #4630826316843712512
    fmov d1, x8
    fcmp d0, d1
    b.le .l175_8
    adrp x8, .l175_9
    ldr d1, [x8, :lo12:.l175_9]
    fcmp d0, d1
    b.le .l175_10
    mov x8, #9218868437227405312
    fmov d0, x8
    b .l175_11
.l175_8:
    str q3, [sp]
    bl __lasm_expm1
    fmov d2, #1.00000000
    adrp x8, .l175_12
    ldr d6, [x8, :lo12:.l175_12]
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
    b .l175_13
.l175_10:
    str q3, [sp]
    bl __lasm_half_exp
    ldr q3, [sp]
.l175_11:
    movi v1.2d, #0xffffffffffffffff
    fneg v1.2d, v1.2d
    bif v0.16b, v3.16b, v1.16b
.l175_13:
.l175_7:
    ldr x30, [sp, #16]
    add sp, sp, #32
    ret
    .section .rodata
    .balign 8
.l175_1:
    .xword 0x3f947ae147ae147b
.l175_3:
    .xword 0x3ec71de3a556c734
.l175_4:
    .xword 0x3f2a01a01a01a01a
.l175_5:
    .xword 0x3f81111111111111
.l175_6:
    .xword 0x3fc5555555555555
.l175_9:
    .xword 0x4086380000000000
.l175_12:
    .xword 0x41a0000002000000
    .balign 4

cosh:
    fabs d0, d0
    mov x8, #9218868437227405312
    fmov d1, x8
    fcmp d0, d1
    b.pl .l176_0
    mov x8, #4630826316843712512
    fmov d1, x8
    fcmp d0, d1
    b.le .l176_1
    adrp x8, .l176_2
    ldr d1, [x8, :lo12:.l176_2]
    fcmp d0, d1
    b.le .l176_3
    mov x8, #9218868437227405312
    fmov d0, x8
    ret
.l176_1:
    adrp x8, .l176_4
    movi d17, #0000000000000000
    adrp x9, __lasm_exp_table
    add x9, x9, :lo12:__lasm_exp_table
    ldr d1, [x8, :lo12:.l176_4]
    adrp x8, .l176_5
    ldr d4, [x8, :lo12:.l176_5]
    adrp x8, .l176_6
    fmul d2, d0, d1
    fmov d1, #0.50000000
    ldr d5, [x8, :lo12:.l176_6]
    adrp x8, .l176_7
    ldr d16, [x8, :lo12:.l176_7]
    adrp x8, .l176_8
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
    ldr d5, [x8, :lo12:.l176_8]
    adrp x8, .l176_9
    ldr d6, [x8, :lo12:.l176_9]
    adrp x8, .l176_10
    fadd d0, d3, d0
    fadd d3, d4, d0
    fmul d5, d3, d5
    fsub d4, d4, d3
    fadd d5, d5, d6
    ldr d6, [x8, :lo12:.l176_10]
    adrp x8, .l176_11
    fadd d0, d0, d4
    fmul d5, d3, d5
    fadd d5, d5, d6
    ldr d6, [x8, :lo12:.l176_11]
    adrp x8, .l176_12
    fmul d5, d3, d5
    fadd d5, d5, d6
    ldr d6, [x8, :lo12:.l176_12]
    fcvtms w8, d2
    fmul d5, d3, d5
    and w10, w8, #0x1f
    lsr w8, w8, #5
    add x9, x9, w10, uxtw #4
    adrp x10, .l176_13
    add w8, w8, #1023
    lsl x8, x8, #52
    fadd d5, d5, d6
    fmul d6, d3, d3
    fmul d5, d3, d5
    fadd d5, d5, d1
    fmul d4, d6, d5
    ldp d5, d6, [x9]
    fadd d0, d0, d4
    ldr d4, [x10, :lo12:.l176_13]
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
.l176_0:
    ret
.l176_3:
    b __lasm_half_exp
    .section .rodata
.l176_2:
    .xword 0x4086380000000000
    .balign 8
.l176_4:
    .xword 0x40471547652b82fe
.l176_5:
    .xword 0xbf962e42fee00000
.l176_6:
    .xword 0xbd9a39ef35600000
.l176_7:
    .xword 0xbb993c7673007e5f
.l176_8:
    .xword 0x3f2a01a01a01a01a
.l176_9:
    .xword 0x3f56c16c16c16c17
.l176_10:
    .xword 0x3f81111111111111
.l176_11:
    .xword 0x3fa5555555555555
.l176_12:
    .xword 0x3fc5555555555555
.l176_13:
    .xword 0x41a0000002000000
    .balign 4

tanh:
    fmov d3, d0
    fabs d0, d0
    mov x8, #9218868437227405312
    fmov d1, x8
    fcmp d0, d1
    b.pl .l177_0
    mov x8, #4481081629233643520
    fmov d1, x8
    fcmp d0, d1
    b.pl .l177_1
.l177_2:
    fmov d0, d3
    ret
.l177_0:
    fcmp d3, d3
    b.vc .l177_3
    b .l177_2
.l177_1:
    fmov d1, #22.00000000
    fcmp d0, d1
    b.le .l177_4
.l177_3:
    movi v0.2d, #0xffffffffffffffff
    fmov d1, #1.00000000
    fneg v0.2d, v0.2d
    bsl v0.16b, v1.16b, v3.16b
    ret
.l177_4:
    adrp x8, .l177_5
    ldr d1, [x8, :lo12:.l177_5]
    fcmp d0, d1
    b.pl .l177_6
    fmul d0, d3, d3
    adrp x8, .l177_7
    ldr d1, [x8, :lo12:.l177_7]
    adrp x8, .l177_8
    ldr d2, [x8, :lo12:.l177_8]
    adrp x8, .l177_9
    fmul d1, d0, d1
    fadd d1, d1, d2
    ldr d2, [x8, :lo12:.l177_9]
    adrp x8, .l177_10
    fmul d1, d0, d1
    fsub d1, d2, d1
    ldr d2, [x8, :lo12:.l177_10]
    fmul d1, d0, d1
    fmul d0, d0, d3
    fsub d1, d2, d1
    fmul d0, d0, d1
    fsub d3, d3, d0
    b .l177_2
.l177_6:
    sub sp, sp, #32
    fadd d0, d0, d0
    str x30, [sp, #16]
    str q3, [sp]
    bl __lasm_expm1
    fmov d2, #2.00000000
    adrp x8, .l177_11
    ldr x30, [sp, #16]
    ldr d6, [x8, :lo12:.l177_11]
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
.l177_5:
    .xword 0x3f847ae147ae147b
.l177_7:
    .xword 0xbf9664f4882c10fa
.l177_8:
    .xword 0x3faba1ba1ba1ba1c
.l177_9:
    .xword 0x3fc1111111111111
.l177_10:
    .xword 0x3fd5555555555555
.l177_11:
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
    b.pl .l178_0
.l178_1:
    fmov d0, d3
    b .l178_2
.l178_0:
    mov x8, #4733283208366391296
    fmov d1, x8
    fcmp d0, d1
    b.le .l178_3
    movi d1, #0000000000000000
    str q3, [sp]
    bl __lasm_log
    adrp x8, .l178_4
    ldr d2, [x8, :lo12:.l178_4]
    adrp x8, .l178_5
    fadd d3, d0, d2
    fsub d4, d3, d0
    fsub d5, d3, d4
    fsub d2, d2, d4
    ldr d4, [x8, :lo12:.l178_5]
    fadd d1, d1, d4
    fsub d0, d0, d5
    fadd d0, d2, d0
    fadd d0, d1, d0
    movi v1.2d, #0xffffffffffffffff
    fadd d0, d3, d0
    b .l178_6
.l178_3:
    adrp x8, .l178_7
    fmul d1, d3, d3
    ldr d2, [x8, :lo12:.l178_7]
    fcmp d0, d2
    b.pl .l178_8
    adrp x8, .l178_9
    ldr d0, [x8, :lo12:.l178_9]
    adrp x8, .l178_10
    ldr d2, [x8, :lo12:.l178_10]
    adrp x8, .l178_11
    fmul d0, d1, d0
    fadd d0, d0, d2
    ldr d2, [x8, :lo12:.l178_11]
    adrp x8, .l178_12
    fmul d0, d1, d0
    fsub d0, d2, d0
    ldr d2, [x8, :lo12:.l178_12]
    fmul d0, d1, d0
    fmul d1, d1, d3
    fsub d0, d2, d0
    fmul d0, d1, d0
    fsub d3, d3, d0
    b .l178_1
.l178_8:
    adrp x8, .l178_13
    str q3, [sp]
    ldr d2, [x8, :lo12:.l178_13]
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
    b.eq .l178_14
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
.l178_14:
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
.l178_6:
    fneg v1.2d, v1.2d
    ldr q2, [sp]
    bif v0.16b, v2.16b, v1.16b
.l178_2:
    ldr x30, [sp, #16]
    add sp, sp, #32
    ret
    .section .rodata
.l178_4:
    .xword 0x3fe62e42fefa39ef
.l178_5:
    .xword 0x3c7abc9e3b39803f
    .balign 8
.l178_7:
    .xword 0x3f847ae147ae147b
.l178_9:
    .xword 0xbf9f1c71c71c71c7
.l178_10:
    .xword 0x3fa6db6db6db6db7
.l178_11:
    .xword 0x3fb3333333333333
.l178_12:
    .xword 0x3fc5555555555555
.l178_13:
    .xword 0x41a0000002000000
    .balign 4

acosh:
    fmov d1, #1.00000000
    fcmp d0, d1
    b.ge .l179_0
    mov x8, #9221120237041090560
    fcmp d0, d0
    fmov d1, x8
    fcsel d1, d0, d1, vs
    b .l179_1
.l179_0:
    mov x8, #9218868437227405312
    fmov d1, x8
    fcmp d0, d1
    b.eq .l179_1
    str x30, [sp, #-16]!
    mov x8, #4733283208366391296
    fmov d1, x8
    fcmp d0, d1
    b.le .l179_2
    movi d1, #0000000000000000
    bl __lasm_log
    adrp x8, .l179_3
    ldr d2, [x8, :lo12:.l179_3]
    adrp x8, .l179_4
    fadd d3, d0, d2
    fsub d4, d3, d0
    fsub d5, d3, d4
    fsub d2, d2, d4
    ldr d4, [x8, :lo12:.l179_4]
    fadd d1, d1, d4
    fsub d0, d0, d5
    fadd d0, d2, d0
    fadd d0, d1, d0
    fadd d1, d3, d0
    b .l179_5
.l179_2:
    fmov d1, #-1.00000000
    adrp x8, .l179_6
    ldr d2, [x8, :lo12:.l179_6]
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
    b.eq .l179_7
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
.l179_7:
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
.l179_5:
    ldr x30, [sp], #16
.l179_1:
    fmov d0, d1
    ret
    .section .rodata
.l179_3:
    .xword 0x3fe62e42fefa39ef
.l179_4:
    .xword 0x3c7abc9e3b39803f
    .balign 8
.l179_6:
    .xword 0x41a0000002000000
    .balign 4

atanh:
    fabs d22, d0
    fmov d1, #1.00000000
    fcmp d22, d1
    b.pl .l180_0
    mov x8, #4481081629233643520
    fmov d1, x8
    fcmp d22, d1
    b.mi .l180_1
    adrp x8, .l180_2
    ldr d1, [x8, :lo12:.l180_2]
    fcmp d22, d1
    b.pl .l180_3
    fmul d3, d0, d0
    adrp x8, .l180_4
    ldr d1, [x8, :lo12:.l180_4]
    adrp x8, .l180_5
    ldr d2, [x8, :lo12:.l180_5]
    adrp x8, .l180_6
    fmul d1, d3, d1
    fadd d1, d1, d2
    ldr d2, [x8, :lo12:.l180_6]
    adrp x8, .l180_7
    fmul d1, d3, d1
    fadd d1, d1, d2
    ldr d2, [x8, :lo12:.l180_7]
    fmul d1, d3, d1
    fmul d3, d3, d0
    fadd d1, d1, d2
    fmul d1, d3, d1
    fadd d0, d1, d0
.l180_1:
    ret
.l180_0:
    b.ne .l180_8
    movi v1.2d, #0xffffffffffffffff
    mov x8, #9218868437227405312
    fneg v2.2d, v1.2d
    fmov d1, x8
    bit v0.16b, v1.16b, v2.16b
    ret
.l180_8:
    mov x8, #9221120237041090560
    fcmp d0, d0
    fmov d1, x8
    fcsel d0, d0, d1, vs
    ret
.l180_3:
    sub sp, sp, #32
    fmov d1, #1.00000000
    adrp x8, .l180_9
    fmov d18, #-1.00000000
    ldr d5, [x8, :lo12:.l180_9]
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
.l180_2:
    .xword 0x3f847ae147ae147b
.l180_4:
    .xword 0x3fbc71c71c71c71c
.l180_5:
    .xword 0x3fc2492492492492
.l180_6:
    .xword 0x3fc999999999999a
.l180_7:
    .xword 0x3fd5555555555555
.l180_9:
    .xword 0x41a0000002000000
    .balign 4

__lasm_quarters:
    fabs d1, d0
    adrp x8, .l181_0
    ldr d2, [x8, :lo12:.l181_0]
    fcmp d1, d2
    b.ls .l181_1
    mov x8, #4697254411347427328
    fmov d2, x8
    fcmp d1, d2
    b.pl .l181_2
    adrp x8, .l181_3
    fmov d2, #0.50000000
    ldr d1, [x8, :lo12:.l181_3]
    adrp x8, .l181_4
    ldr d3, [x8, :lo12:.l181_4]
    adrp x8, .l181_5
    fmul d1, d0, d1
    ldr d4, [x8, :lo12:.l181_5]
    adrp x8, .l181_6
    ldr d5, [x8, :lo12:.l181_6]
    adrp x8, .l181_7
    fadd d1, d1, d2
    frintm d2, d1
    fmul d3, d2, d3
    fmul d4, d2, d4
    fadd d0, d0, d3
    fmul d3, d2, d5
    ldr d5, [x8, :lo12:.l181_7]
    fsub d6, d4, d2
    adrp x8, .l181_8
    fmul d16, d2, d5
    ldr d17, [x8, :lo12:.l181_8]
    adrp x8, .l181_9
    ldr d21, [x8, :lo12:.l181_9]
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
    b .l181_10
.l181_1:
    mov w8, wzr
    str d0, [x0]
    str xzr, [x0, #8]
    b .l181_10
.l181_2:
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
.l181_11:
    add x15, x9, x12
    cmp x15, #37
    b.hi .l181_12
    ldr w15, [x13, x12, lsl #2]
    b .l181_13
.l181_12:
    mov w15, wzr
.l181_13:
    str w15, [x14, x12, lsl #2]
    add x12, x12, #1
    cmp x12, #7
    b.ne .l181_11
    mov x12, xzr
    mov x13, xzr
    and x11, x11, #0xffffffff
    add x14, sp, #68
    add x15, sp, #32
.l181_14:
    add x16, x14, x12
    add x17, x15, x12
    sub x12, x12, #4
    ldr w16, [x16, #24]
    cmn x12, #28
    umaddl x16, w11, w16, x13
    lsr x13, x16, #32
    str w16, [x17, #32]
    b.ne .l181_14
    mov x12, xzr
    mov x11, xzr
    orr x10, x10, #0x100000
    str w13, [sp, #36]
    add x13, sp, #68
    add x14, sp, #32
.l181_15:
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
    b.ne .l181_15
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
.l181_16:
    cmp x8, #8
    b.gt .l181_17
    add x13, x11, x10
    cmp x8, #8
    ldur w13, [x13, #-4]
    lsl x13, x13, #32
    b.eq .l181_18
    ldr w14, [x11, x10]
    b .l181_19
.l181_17:
    mov x13, xzr
.l181_18:
    mov x14, xzr
.l181_19:
    orr x13, x13, x14
    add x8, x8, #1
    lsl x13, x13, x9
    lsr x13, x13, #32
    str w13, [x12, x10]
    add x10, x10, #4
    cmp x10, #20
    b.ne .l181_16
    ldp w8, w9, [sp, #12]
    tbnz w9, #31, .l181_20
    mov w10, w9
    b .l181_21
.l181_20:
    add x11, sp, #12
    mov x10, xzr
    add x11, x11, #4
.l181_22:
    ldr w12, [x11, x10]
    mvn w12, w12
    str w12, [x11, x10]
    add x10, x10, #4
    cmp x10, #16
    b.ne .l181_22
    ldr w10, [sp, #16]
    add w8, w8, #1
.l181_21:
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
    adrp x10, .l181_5
    adrp x11, .l181_23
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
    ldr d5, [x11, :lo12:.l181_23]
    fadd d3, d4, d3
    fadd d1, d1, d2
    fadd d1, d3, d1
    ldr d3, [x10, :lo12:.l181_5]
    adrp x10, .l181_24
    fadd d2, d17, d1
    fmul d3, d2, d3
    fsub d17, d17, d2
    fsub d4, d3, d2
    fadd d1, d1, d17
    fsub d3, d3, d4
    ldr d4, [x10, :lo12:.l181_24]
    adrp x10, .l181_25
    ldr d16, [x10, :lo12:.l181_25]
    adrp x10, .l181_26
    fmul d6, d2, d4
    fmul d1, d1, d4
    fmul d7, d3, d5
    fsub d18, d2, d3
    fmul d3, d3, d16
    fsub d7, d7, d6
    fmul d5, d18, d5
    fmul d16, d18, d16
    fsub d3, d7, d3
    ldr d7, [x10, :lo12:.l181_26]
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
.l181_10:
    mov w0, w8
    ret
    .section .rodata
    .balign 8
.l181_0:
    .xword 0x3fe921fb54442d18
.l181_3:
    .xword 0x3fe45f306dc9c883
.l181_4:
    .xword 0xbff921fb54400000
.l181_5:
    .xword 0x41a0000002000000
.l181_6:
    .xword 0xbdd0b4611a600000
.l181_7:
    .xword 0x3ba3198a2e037073
.l181_8:
    .xword 0x3ba3198a30000000
.l181_9:
    .xword 0x39efc8f8d0000000
.l181_23:
    .xword 0x3ff921fb58000000
.l181_24:
    .xword 0x3ff921fb54442d18
.l181_25:
    .xword 0x3e4dde9740000000
.l181_26:
    .xword 0x3c91a62633145c07
    .balign 4

__lasm_sin:
    fmul d2, d0, d0
    adrp x8, .l182_0
    fmov d5, #1.00000000
    ldr d3, [x8, :lo12:.l182_0]
    adrp x8, .l182_1
    ldr d4, [x8, :lo12:.l182_1]
    adrp x8, .l182_2
    fmul d3, d2, d3
    fadd d3, d3, d4
    ldr d4, [x8, :lo12:.l182_2]
    adrp x8, .l182_3
    fmul d3, d2, d3
    fadd d3, d3, d4
    ldr d4, [x8, :lo12:.l182_3]
    adrp x8, .l182_4
    fmul d3, d2, d3
    fadd d3, d3, d4
    ldr d4, [x8, :lo12:.l182_4]
    adrp x8, .l182_5
    fmul d3, d2, d3
    fadd d3, d3, d4
    ldr d4, [x8, :lo12:.l182_5]
    adrp x8, .l182_6
    fmul d3, d2, d3
    fadd d3, d3, d4
    ldr d4, [x8, :lo12:.l182_6]
    adrp x8, .l182_7
    ldr d6, [x8, :lo12:.l182_7]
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
.l182_0:
    .xword 0x3ce952c77030ad4a
.l182_1:
    .xword 0xbd6ae7f3e733b81f
.l182_2:
    .xword 0x3de6124613a86d09
.l182_3:
    .xword 0xbe5ae64567f544e4
.l182_4:
    .xword 0x3ec71de3a556c734
.l182_5:
    .xword 0xbf2a01a01a01a01a
.l182_6:
    .xword 0x3f81111111111111
.l182_7:
    .xword 0xbfc5555555555555
    .balign 4

__lasm_cos:
    fmul d2, d0, d0
    adrp x8, .l183_0
    fmul d0, d0, d1
    ldr d3, [x8, :lo12:.l183_0]
    adrp x8, .l183_1
    ldr d4, [x8, :lo12:.l183_1]
    adrp x8, .l183_2
    fmul d3, d2, d3
    fadd d3, d3, d4
    ldr d4, [x8, :lo12:.l183_2]
    adrp x8, .l183_3
    fmul d3, d2, d3
    fadd d3, d3, d4
    ldr d4, [x8, :lo12:.l183_3]
    adrp x8, .l183_4
    fmul d3, d2, d3
    fadd d3, d3, d4
    ldr d4, [x8, :lo12:.l183_4]
    adrp x8, .l183_5
    ldr d5, [x8, :lo12:.l183_5]
    adrp x8, .l183_6
    ldr d7, [x8, :lo12:.l183_6]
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
.l183_0:
    .xword 0x3d2ae7f3e733b81f
.l183_1:
    .xword 0xbda93974a8c07c9d
.l183_2:
    .xword 0x3e21eed8eff8d898
.l183_3:
    .xword 0xbe927e4fb7789f5c
.l183_4:
    .xword 0x3efa01a01a01a01a
.l183_5:
    .xword 0xbf56c16c16c16c17
.l183_6:
    .xword 0x3fa5555555555555
    .balign 4

sin:
    fabs d1, d0
    mov x8, #9218868437227405312
    fmov d2, x8
    fcmp d1, d2
    b.pl .l184_0
    mov x8, #4485585228861014016
    fmov d2, x8
    fcmp d1, d2
    b.mi .l184_1
    sub sp, sp, #32
    mov x0, sp
    stp x30, x19, [sp, #16]
    bl __lasm_quarters
    ldp d0, d1, [sp]
    mov w19, w0
    tbnz w0, #0, .l184_2
    bl __lasm_sin
    b .l184_3
.l184_0:
    mov x8, #9221120237041090560
    fcmp d0, d0
    fmov d1, x8
    fcsel d0, d0, d1, vs
    ret
.l184_2:
    bl __lasm_cos
.l184_3:
    fneg d1, d0
    cmp w19, #2
    ldp x30, x19, [sp, #16]
    fcsel d0, d0, d1, lo
    add sp, sp, #32
.l184_1:
    ret

cos:
    fabs d1, d0
    mov x8, #9218868437227405312
    fmov d2, x8
    fcmp d1, d2
    b.pl .l185_0
    sub sp, sp, #32
    mov x0, sp
    stp x30, x19, [sp, #16]
    bl __lasm_quarters
    ldp d0, d1, [sp]
    add w19, w0, #1
    tbnz w0, #0, .l185_1
    bl __lasm_cos
    b .l185_2
.l185_0:
    mov x8, #9221120237041090560
    fcmp d0, d0
    fmov d1, x8
    fcsel d0, d0, d1, vs
    ret
.l185_1:
    bl __lasm_sin
.l185_2:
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
    b.pl .l186_0
    fmov d0, d8
    mov x0, sp
    bl __lasm_quarters
    mov x8, #4485585228861014016
    mov w21, w0
    fmov d0, x8
    fcmp d9, d0
    ldr d9, [sp]
    b.pl .l186_1
    ldr d10, [sp, #8]
    b .l186_2
.l186_0:
    mov x8, #9221120237041090560
    fcmp d8, d8
    fmov d0, x8
    fcsel d0, d8, d0, vs
    str d0, [x19]
    str d0, [x20]
    b .l186_3
.l186_1:
    ldr d10, [sp, #8]
    fmov d0, d9
    fmov d1, d10
    bl __lasm_sin
    fmov d8, d0
.l186_2:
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
.l186_3:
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
    b.pl .l187_0
    mov x8, #4485585228861014016
    fmov d2, x8
    fcmp d1, d2
    b.mi .l187_1
    sub sp, sp, #32
    mov x0, sp
    str x30, [sp, #16]
    bl __lasm_quarters
    adrp x8, .l187_2
    ldp d1, d2, [sp]
    ldr d0, [x8, :lo12:.l187_2]
    adrp x8, .l187_3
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
    ldr d20, [x8, :lo12:.l187_3]
    adrp x8, .l187_4
    ldr d23, [x8, :lo12:.l187_4]
    adrp x8, .l187_5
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
    ldr d22, [x8, :lo12:.l187_5]
    adrp x8, .l187_6
    fadd d20, d20, d22
    fsub d22, d6, d18
    fsub d18, d18, d21
    ldr d21, [x8, :lo12:.l187_6]
    adrp x8, .l187_7
    fadd d19, d19, d23
    fmul d20, d4, d20
    fadd d17, d17, d22
    fadd d19, d24, d19
    fsub d18, d18, d19
    fadd d19, d20, d21
    fmul d20, d7, d5
    fadd d17, d17, d18
    fmul d18, d4, d19
    ldr d19, [x8, :lo12:.l187_7]
    adrp x8, .l187_8
    fsub d17, d17, d20
    fadd d18, d18, d19
    fdiv d16, d17, d16
    ldr d17, [x8, :lo12:.l187_8]
    fmul d18, d4, d18
    adrp x8, .l187_9
    fmul d17, d4, d17
    ldr d19, [x8, :lo12:.l187_9]
    adrp x8, .l187_10
    ldr d20, [x8, :lo12:.l187_10]
    adrp x8, .l187_11
    fadd d18, d18, d19
    ldr d19, [x8, :lo12:.l187_11]
    adrp x8, .l187_12
    fadd d17, d17, d20
    ldr d20, [x8, :lo12:.l187_12]
    adrp x8, .l187_13
    fmul d18, d4, d18
    fmul d17, d4, d17
    fadd d18, d18, d19
    fadd d17, d17, d20
    fmul d6, d6, d18
    ldr d18, [x8, :lo12:.l187_13]
    adrp x8, .l187_14
    ldr d20, [x8, :lo12:.l187_14]
    adrp x8, .l187_15
    fmul d17, d4, d17
    ldr d22, [x8, :lo12:.l187_15]
    adrp x8, .l187_16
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
    ldr d16, [x8, :lo12:.l187_16]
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
    tbnz w0, #0, .l187_17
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
.l187_1:
    ret
.l187_0:
    mov x8, #9221120237041090560
    fcmp d0, d0
    fmov d1, x8
    fcsel d0, d0, d1, vs
    ret
.l187_17:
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
.l187_2:
    .xword 0x41a0000002000000
.l187_3:
    .xword 0x3ce952c77030ad4a
.l187_4:
    .xword 0xbd6ae7f3e733b81f
.l187_5:
    .xword 0x3de6124613a86d09
.l187_6:
    .xword 0xbe5ae64567f544e4
.l187_7:
    .xword 0x3ec71de3a556c734
.l187_8:
    .xword 0x3d2ae7f3e733b81f
.l187_9:
    .xword 0xbf2a01a01a01a01a
.l187_10:
    .xword 0xbda93974a8c07c9d
.l187_11:
    .xword 0x3f81111111111111
.l187_12:
    .xword 0x3e21eed8eff8d898
.l187_13:
    .xword 0xbe927e4fb7789f5c
.l187_14:
    .xword 0x3efa01a01a01a01a
.l187_15:
    .xword 0xbf56c16c16c16c17
.l187_16:
    .xword 0x3fa5555555555555
    .balign 4

__lasm_atan:
    fmov d2, #1.00000000
    adrp x9, .l188_0
    fcmp d0, d2
    b.le .l188_1
    fdiv d3, d2, d0
    ldr d4, [x9, :lo12:.l188_0]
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
    b .l188_2
.l188_1:
    fmov d2, d0
.l188_2:
    fmov d3, #16.00000000
    fmov d4, #0.50000000
    fmul d3, d2, d3
    fadd d3, d3, d4
    fcvtzs w8, d3
    cbz w8, .l188_3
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
    ldr d16, [x9, :lo12:.l188_0]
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
.l188_3:
    fmul d3, d2, d2
    adrp x9, .l188_4
    ldr d4, [x9, :lo12:.l188_4]
    adrp x9, .l188_5
    ldr d5, [x9, :lo12:.l188_5]
    adrp x9, .l188_6
    fmul d4, d3, d4
    fadd d4, d4, d5
    ldr d5, [x9, :lo12:.l188_6]
    adrp x9, .l188_7
    fmul d4, d3, d4
    fadd d4, d4, d5
    ldr d5, [x9, :lo12:.l188_7]
    adrp x9, .l188_8
    fmul d4, d3, d4
    fadd d4, d4, d5
    ldr d5, [x9, :lo12:.l188_8]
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
    b.le .l188_9
    adrp x8, .l188_10
    ldr d0, [x8, :lo12:.l188_10]
    adrp x8, .l188_11
    ldr d4, [x8, :lo12:.l188_11]
    adrp x8, .l188_12
    fsub d3, d0, d2
    fneg d2, d2
    fadd d4, d3, d4
    fsub d5, d4, d3
    fsub d2, d2, d4
    ldr d4, [x8, :lo12:.l188_12]
    fsub d1, d4, d1
    fadd d0, d5, d0
    fadd d0, d2, d0
    fadd d0, d1, d0
    fadd d2, d3, d0
    fsub d1, d3, d2
    fadd d1, d0, d1
.l188_9:
    fmov d0, d2
    ret
    .section .rodata
    .balign 8
.l188_0:
    .xword 0x41a0000002000000
.l188_4:
    .xword 0xbfb745d1745d1746
.l188_5:
    .xword 0x3fbc71c71c71c71c
.l188_6:
    .xword 0xbfc2492492492492
.l188_7:
    .xword 0x3fc999999999999a
.l188_8:
    .xword 0xbfd5555555555555
.l188_10:
    .xword 0x3ff921fb54442d18
.l188_11:
    .xword 0xbff921fb54442d18
.l188_12:
    .xword 0x3c91a62633145c07
    .balign 4

atan:
    fmov d2, d0
    fcmp d0, d0
    b.vs .l189_0
    fabs d0, d2
    mov x8, #4485585228861014016
    fmov d1, x8
    fcmp d0, d1
    b.mi .l189_0
    mov x8, #4877398396442247168
    fmov d1, x8
    fcmp d0, d1
    b.le .l189_1
    movi v0.2d, #0xffffffffffffffff
    adrp x8, .l189_2
    ldr d1, [x8, :lo12:.l189_2]
    fneg v0.2d, v0.2d
    bsl v0.16b, v1.16b, v2.16b
    ret
.l189_0:
    fmov d0, d2
    ret
.l189_1:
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
.l189_2:
    .xword 0x3ff921fb54442d18
    .balign 4

atan2:
    sub sp, sp, #32
    fmov d6, d0
    fcmp d1, d0
    stp x30, x19, [sp, #16]
    b.vs .l190_0
    fcmp d6, #0.0
    fmov x19, d1
    b.ne .l190_1
    movi v0.2d, #0xffffffffffffffff
    adrp x8, .l190_2
    cmp x19, #0
    ldr d1, [x8, :lo12:.l190_2]
    fneg v0.2d, v0.2d
    bsl v0.16b, v1.16b, v6.16b
    fcsel d0, d0, d6, lt
    b .l190_3
.l190_1:
    fcmp d1, #0.0
    b.ne .l190_4
    movi v0.2d, #0xffffffffffffffff
    adrp x8, .l190_5
    ldr d1, [x8, :lo12:.l190_5]
.l190_6:
    fneg v0.2d, v0.2d
    bsl v0.16b, v1.16b, v6.16b
    b .l190_7
.l190_4:
    fabs d0, d6
    mov x8, #9218868437227405312
    fabs d2, d1
    fmov d3, x8
    fcmp d0, d3
    b.eq .l190_8
    fmov d3, x8
    fcmp d2, d3
    b.eq .l190_8
    mov x8, #6858982232485265408
    fmov d3, x8
    fcmp d0, d3
    b.gt .l190_9
    fmov d3, x8
    fcmp d2, d3
    b.gt .l190_9
    mov x8, #2805742567851819008
    fmov d3, x8
    fcmp d0, d3
    b.mi .l190_10
    fmov d3, x8
    fcmp d2, d3
    b.pl .l190_11
.l190_10:
    mov x8, #6858982232485265408
    b .l190_12
.l190_8:
    fmov d1, x8
    movi d3, #0000000000000000
    adrp x9, .l190_13
    add x9, x9, :lo12:.l190_13
    fcmp d2, d1
    cset w8, ne
    fcmp d0, d1
    ldr d4, [x9, w8, uxtw #3]
    adrp x8, .l190_14
    fcsel d3, d3, d4, ne
    fcmp d2, d1
    ldr d2, [x8, :lo12:.l190_14]
    adrp x8, .l190_2
    fcsel d2, d3, d2, ne
    fcmp d0, d1
    ldr d0, [x8, :lo12:.l190_2]
    movi v1.2d, #0xffffffffffffffff
    fcsel d0, d0, d2, ne
    cmp x19, #0
    fcsel d0, d0, d3, lt
    b .l190_15
.l190_9:
    mov x8, #1905022642377719808
.l190_12:
    fmov d3, x8
    fmul d0, d0, d3
    fmul d2, d2, d3
.l190_11:
    mov x8, #4336966441157787648
    fmov d3, x8
    fmul d3, d2, d3
    fcmp d0, d3
    b.pl .l190_16
    tbnz x19, #63, .l190_17
    fdiv d0, d6, d1
    b .l190_3
.l190_16:
    mov x8, #4877398396442247168
    fmov d1, x8
    fmul d1, d2, d1
    fcmp d0, d1
    b.le .l190_18
    adrp x8, .l190_19
    adrp x9, .l190_5
    ldr d1, [x8, :lo12:.l190_19]
    ldr d0, [x9, :lo12:.l190_5]
    b .l190_20
.l190_18:
    fdiv d1, d0, d2
    adrp x8, .l190_21
    str q6, [sp]
    ldr d3, [x8, :lo12:.l190_21]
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
.l190_20:
    tbz x19, #63, .l190_22
    adrp x8, .l190_2
    ldr d2, [x8, :lo12:.l190_2]
    adrp x8, .l190_23
    ldr d4, [x8, :lo12:.l190_23]
    adrp x8, .l190_24
    fsub d3, d2, d0
    fneg d0, d0
    fadd d4, d3, d4
    fsub d5, d4, d3
    fsub d0, d0, d4
    ldr d4, [x8, :lo12:.l190_24]
    fsub d1, d4, d1
    fadd d2, d5, d2
    fadd d0, d0, d2
    fadd d0, d1, d0
    fadd d0, d3, d0
.l190_22:
    movi v1.2d, #0xffffffffffffffff
.l190_15:
    fneg v1.2d, v1.2d
    bif v0.16b, v6.16b, v1.16b
.l190_7:
.l190_3:
    ldp x30, x19, [sp, #16]
    add sp, sp, #32
    ret
.l190_17:
    movi v0.2d, #0xffffffffffffffff
    adrp x8, .l190_2
    ldr d1, [x8, :lo12:.l190_2]
    b .l190_6
.l190_0:
    fadd d0, d6, d1
    b .l190_3
    .section .rodata
.l190_2:
    .xword 0x400921fb54442d18
.l190_5:
    .xword 0x3ff921fb54442d18
    .balign 8
.l190_13:
    .xword 0x3fe921fb54442d18, 0x3ff921fb54442d18
.l190_14:
    .xword 0x4002d97c7f3321d2
    .balign 8
.l190_19:
    .xword 0x3c91a62633145c07
.l190_21:
    .xword 0x41a0000002000000
.l190_23:
    .xword 0xc00921fb54442d18
.l190_24:
    .xword 0x3ca1a62633145c07
    .balign 4

asin:
    fmov d17, d0
    fabs d0, d0
    fmov d1, #1.00000000
    fcmp d0, d1
    b.ls .l191_0
    mov x8, #9221120237041090560
    fcmp d17, d17
    fmov d0, x8
    fcsel d17, d17, d0, vs
    b .l191_1
.l191_0:
    mov x8, #4485585228861014016
    fmov d1, x8
    fcmp d0, d1
    b.pl .l191_2
.l191_1:
    fmov d0, d17
    ret
.l191_2:
    adrp x8, .l191_3
    fmov d6, #1.00000000
    fmov d7, #-1.00000000
    ldr d1, [x8, :lo12:.l191_3]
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
    b.eq .l191_4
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
.l191_4:
    mov x8, #4877398396442247168
    fmov d4, x8
    fmul d4, d2, d4
    fcmp d0, d4
    b.le .l191_5
    adrp x8, .l191_6
    ldr d0, [x8, :lo12:.l191_6]
    b .l191_7
.l191_5:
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
.l191_7:
    movi v1.2d, #0xffffffffffffffff
    fneg v1.2d, v1.2d
    bif v0.16b, v17.16b, v1.16b
    ret
    .section .rodata
    .balign 8
.l191_3:
    .xword 0x41a0000002000000
.l191_6:
    .xword 0x3ff921fb54442d18
    .balign 4

acos:
    str d8, [sp, #-16]!
    fmov d8, d0
    fabs d0, d0
    str x30, [sp, #8]
    fmov d1, #1.00000000
    fcmp d0, d1
    b.ls .l192_0
    mov x8, #9221120237041090560
    fcmp d8, d8
    fmov d0, x8
    fcsel d0, d8, d0, vs
    b .l192_1
.l192_0:
    mov x8, #4336966441157787648
    fmov d1, x8
    adrp x8, .l192_2
    fcmp d0, d1
    b.pl .l192_3
    ldr d0, [x8, :lo12:.l192_2]
    b .l192_1
.l192_3:
    fmov d1, #0.50000000
    adrp x9, .l192_4
    fcmp d0, d1
    b.le .l192_5
    fmov d1, #1.00000000
    ldr d4, [x9, :lo12:.l192_4]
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
    b .l192_6
.l192_5:
    ldr d1, [x9, :lo12:.l192_4]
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
.l192_6:
    fadd d1, d1, d3
    fcmp d2, #0.0
    b.eq .l192_7
    fsqrt d3, d2
    ldr d4, [x9, :lo12:.l192_4]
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
.l192_7:
    mov x10, #4877398396442247168
    fmov d3, x10
    fmul d3, d0, d3
    fcmp d2, d3
    b.le .l192_8
    adrp x9, .l192_9
    ldr d0, [x8, :lo12:.l192_2]
    ldr d1, [x9, :lo12:.l192_9]
    b .l192_10
.l192_8:
    fdiv d3, d2, d0
    ldr d4, [x9, :lo12:.l192_4]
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
.l192_10:
    fcmp d8, #0.0
    b.pl .l192_1
    adrp x8, .l192_11
    ldr d2, [x8, :lo12:.l192_11]
    adrp x8, .l192_12
    ldr d4, [x8, :lo12:.l192_12]
    adrp x8, .l192_13
    fsub d3, d2, d0
    fneg d0, d0
    fadd d4, d3, d4
    fsub d5, d4, d3
    fsub d0, d0, d4
    ldr d4, [x8, :lo12:.l192_13]
    fsub d1, d4, d1
    fadd d2, d5, d2
    fadd d0, d0, d2
    fadd d0, d1, d0
    fadd d0, d3, d0
.l192_1:
    ldr x30, [sp, #8]
    ldr d8, [sp], #16
    ret
    .section .rodata
    .balign 8
.l192_2:
    .xword 0x3ff921fb54442d18
.l192_4:
    .xword 0x41a0000002000000
.l192_9:
    .xword 0x3c91a62633145c07
.l192_11:
    .xword 0x400921fb54442d18
.l192_12:
    .xword 0xc00921fb54442d18
.l192_13:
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
    b.eq .l193_0
    fcmp d2, d1
    b.vs .l193_1
    fcmp d3, d4
    mov x8, #4336966441157787648
    fmov d0, x8
    fcsel d2, d4, d3, mi
    fcsel d1, d3, d4, mi
    fmul d0, d2, d0
    fcmp d1, d0
    b.ls .l193_1
    mov x8, #6858982232485265408
    fmov d0, x8
    fcmp d2, d0
    b.le .l193_2
    mov x8, #1905022642377719808
    fmov d0, x8
    mov x8, #7309342195222315008
    b .l193_3
.l193_1:
    fadd d0, d3, d4
.l193_0:
    ret
.l193_2:
    mov x8, #2805742567851819008
    fmov d0, x8
    fcmp d1, d0
    fmov d0, #1.00000000
    b.pl .l193_4
    mov x8, #7309342195222315008
    fmov d0, x8
    mov x8, #1905022642377719808
.l193_3:
    fmul d2, d2, d0
    fmul d1, d1, d0
    fmov d0, x8
.l193_4:
    adrp x8, .l193_5
    fmul d16, d1, d1
    ldr d3, [x8, :lo12:.l193_5]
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
    b.eq .l193_6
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
.l193_6:
    fmul d0, d0, d2
    ret
    .section .rodata
    .balign 8
.l193_5:
    .xword 0x41a0000002000000
    .balign 4

hypotf:
    fcvt d0, s0
    mov x8, #9218868437227405312
    fmov d3, x8
    fabs d2, d0
    fcmp d2, d3
    b.eq .l194_0
    fcvt d1, s1
    fmov d3, x8
    fabs d2, d1
    fcmp d2, d3
    b.ne .l194_1
.l194_0:
    mov w8, #2139095040
    fmov s0, w8
    ret
.l194_1:
    fmul d0, d0, d0
    fmul d1, d1, d1
    fadd d0, d0, d1
    fsqrt d0, d0
    fcvt s0, d0
    ret

fmod:
    fmov d3, d0
    fcmp d0, d1
    b.vs .l195_0
    fabs d2, d3
    mov x8, #9218868437227405312
    fmov d0, x8
    mov x8, #9221120237041090560
    fcmp d2, d0
    fmov d0, x8
    b.eq .l195_1
    fcmp d1, #0.0
    b.eq .l195_1
    fabs d0, d1
    mov x8, #9218868437227405312
    fmov d1, x8
    fcmp d0, d1
    b.pl .l195_2
    fmov x8, d2
    fmov x12, d0
    cmp x12, x8
    b.hi .l195_2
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
    b.hi .l195_3
    mov x14, #4503599627370495
.l195_4:
    lsl x11, x11, #1
    sub w10, w10, #1
    sub x15, x11, #1
    cmp x15, x14
    b.lo .l195_4
.l195_3:
    cbnz w13, .l195_5
    and x12, x12, #0xfffffffffffff
.l195_6:
    lsl x9, x12, #1
    lsr x13, x12, #51
    sub w8, w8, #1
    mov x12, x9
    cbz x13, .l195_6
.l195_5:
    cmp w8, w10
    b.le .l195_7
.l195_2:
    fmov d0, d3
    ret
.l195_7:
    sub sp, sp, #32
    cmp x11, x9
    str x30, [sp, #16]
    csel x12, xzr, x9, lo
    subs w10, w8, w10
    str q3, [sp]
    sub x11, x11, x12
    b.eq .l195_8
.l195_9:
    lsl x11, x11, #1
    cmp x11, x9
    csel x12, xzr, x9, lo
    adds w10, w10, #1
    sub x11, x11, x12
    b.lo .l195_9
.l195_8:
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
.l195_1:
    ret
.l195_0:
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
    b.vs .l196_0
    fabs d1, d4
    mov x8, #9218868437227405312
    mov w9, wzr
    fmov d0, x8
    mov x8, #9221120237041090560
    fcmp d1, d0
    fmov d0, x8
    b.eq .l196_1
    fcmp d8, #0.0
    b.eq .l196_1
    fabs d2, d8
    mov x8, #9218868437227405312
    fmov d0, x8
    fcmp d2, d0
    b.pl .l196_2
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
    b.hi .l196_3
    mov x14, #4503599627370495
.l196_4:
    lsl x11, x11, #1
    sub w10, w10, #1
    sub x15, x11, #1
    cmp x15, x14
    b.lo .l196_4
.l196_3:
    cbnz w13, .l196_5
    and x12, x12, #0xfffffffffffff
.l196_6:
    lsl x9, x12, #1
    lsr x13, x12, #51
    sub w8, w8, #1
    mov x12, x9
    cbz x13, .l196_6
.l196_5:
    cmp w8, w10
    b.le .l196_7
    fadd d0, d1, d1
    mov w9, wzr
    fcmp d0, d2
    b.le .l196_8
    fmov d0, d4
    add w10, w10, #1
    cmp w10, w8
    b.lt .l196_1
    movi v0.2d, #0xffffffffffffffff
    fmov d3, #1.00000000
    mov w9, #1
    fsub d1, d1, d2
    fneg v0.2d, v0.2d
    bsl v0.16b, v3.16b, v4.16b
    fmul d0, d0, d1
    b .l196_1
.l196_2:
    mov w9, wzr
.l196_8:
    fmov d0, d4
    b .l196_1
.l196_7:
    cmp x11, x9
    str q4, [sp]
    csel x13, x9, xzr, hs
    cset w20, hs
    subs w12, w8, w10
    sub x10, x11, x13
    b.ne .l196_9
    mov w11, w20
    b .l196_10
.l196_9:
    lsl x10, x10, #1
    cmp x10, x9
    cset w11, hs
    csel x13, x9, xzr, hs
    adds w12, w12, #1
    orr w20, w11, w20, lsl #1
    sub x10, x10, x13
    b.lo .l196_9
.l196_10:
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
.l196_1:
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
.l196_0:
    fadd d0, d4, d8
    mov w9, wzr
    b .l196_1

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
    b.ne .l199_0
.l199_1:
    ret
.l199_0:
    fabs d1, d0
    mov x8, #9218868437227405312
    fmov d2, x8
    fcmp d1, d2
    b.pl .l199_1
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
    b.ne .l200_0
.l200_1:
    ret
.l200_0:
    fcvt d1, s0
    mov x8, #9218868437227405312
    fmov d3, x8
    fabs d2, d1
    fcmp d2, d3
    b.pl .l200_1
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
    b.ne .l201_0
    mov w0, #-2147483647
    ret
.l201_0:
    fabs d1, d0
    mov x8, #9218868437227405312
    fmov d2, x8
    fcmp d1, d2
    b.pl .l201_1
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
.l201_1:
    mov w0, #2147483647
    ret

ilogbf:
    fcmp s0, #0.0
    b.ne .l202_0
    mov w0, #-2147483647
    ret
.l202_0:
    fcvt d0, s0
    mov x8, #9218868437227405312
    fmov d2, x8
    fabs d1, d0
    fcmp d1, d2
    b.pl .l202_1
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
.l202_1:
    mov w0, #2147483647
    ret

logb:
    fcmp d0, #0.0
    b.ne .l203_0
    mov x8, #-4503599627370496
    fmov d0, x8
    ret
.l203_0:
    fabs d1, d0
    mov x8, #9218868437227405312
    fmov d2, x8
    fcmp d1, d2
    b.pl .l203_1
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
.l203_1:
    fmul d0, d0, d0
    ret

logbf:
    fcmp s0, #0.0
    b.ne .l204_0
    mov x8, #-4503599627370496
    fmov d0, x8
    b .l204_1
.l204_0:
    fcvt d0, s0
    mov x8, #9218868437227405312
    fmov d2, x8
    fabs d1, d0
    fcmp d1, d2
    b.pl .l204_2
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
    b .l204_1
.l204_2:
    fmul d0, d0, d0
.l204_1:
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
    b.vs .l205_0
    mov x8, #9218868437227405312
    fmov d3, x8
    fcmp d2, d3
    b.ne .l205_1
    movi v1.2d, #0xffffffffffffffff
    movi d2, #0000000000000000
    fneg v1.2d, v1.2d
    bit v0.16b, v2.16b, v1.16b
.l205_0:
    ret
.l205_1:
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
    b.vs .l206_0
    mov x8, #9218868437227405312
    fmov d0, x8
    fcmp d3, d0
    b.ne .l206_1
    movi v0.2d, #0xffffffffffffffff
    movi d3, #0000000000000000
    b .l206_2
.l206_1:
    movi v0.2d, #0xffffffffffffffff
    fsub d3, d1, d2
.l206_2:
    fneg v0.2d, v0.2d
    bit v1.16b, v3.16b, v0.16b
.l206_0:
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
    b.vs .l211_0
    b.ne .l211_1
.l211_2:
    fmov d0, d1
    ret
.l211_1:
    fcmp d0, #0.0
    b.ne .l211_3
    movi v0.2d, #0xffffffffffffffff
    mov x8, #1
    fmov d2, x8
    fneg v0.2d, v0.2d
    bsl v0.16b, v2.16b, v1.16b
    ret
.l211_3:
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
    b .l211_2
.l211_0:
    fadd d1, d0, d1
    b .l211_2

nextafterf:
    fcmp s0, s1
    b.vs .l212_0
    b.ne .l212_1
.l212_2:
    fmov s0, s1
    ret
.l212_1:
    fcmp s0, #0.0
    b.ne .l212_3
    mov w8, #1
    mvni v0.4s, #128, lsl #24
    fmov s2, w8
    bsl v0.16b, v2.16b, v1.16b
    ret
.l212_3:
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
    b .l212_2
.l212_0:
    fadd s1, s0, s1
    b .l212_2

round:
    fabs d1, d0
    mov x8, #4841369599423283200
    fmov d2, x8
    fcmp d1, d2
    b.pl .l213_0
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
.l213_0:
    ret

roundf:
    fcvt d1, s0
    mov x8, #4841369599423283200
    fmov d3, x8
    fabs d2, d1
    fcmp d2, d3
    b.pl .l214_0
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
.l214_0:
    ret

roundeven:
    fabs d1, d0
    mov x8, #4841369599423283200
    fmov d2, x8
    fcmp d1, d2
    b.pl .l215_0
    frintz d1, d0
    fmov d2, #0.50000000
    fabd d3, d0, d1
    fcmp d3, d2
    b.gt .l215_1
    fmul d2, d1, d2
    frintz d3, d2
    fccmp d3, d2, #4, eq
    b.eq .l215_2
.l215_1:
    movi v2.2d, #0xffffffffffffffff
    fmov d3, #1.00000000
    fneg v2.2d, v2.2d
    bsl v2.16b, v3.16b, v0.16b
    fadd d1, d1, d2
.l215_2:
    movi v2.2d, #0xffffffffffffffff
    fneg v2.2d, v2.2d
    bit v0.16b, v1.16b, v2.16b
.l215_0:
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
    b.pl .l223_0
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
.l223_0:
    fcvtzs x0, d0
    ret

lroundf:
    fcvt d0, s0
    mov x8, #4841369599423283200
    fmov d2, x8
    fabs d1, d0
    fcmp d1, d2
    b.pl .l224_0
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
.l224_0:
    fcvtzs x0, d0
    ret

llround:
    fabs d1, d0
    mov x8, #4841369599423283200
    fmov d2, x8
    fcmp d1, d2
    b.pl .l225_0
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
.l225_0:
    fcvtzs x0, d0
    ret

llroundf:
    fcvt d0, s0
    mov x8, #4841369599423283200
    fmov d2, x8
    fabs d1, d0
    fcmp d1, d2
    b.pl .l226_0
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
.l226_0:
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
    b.lo .l231_0
.l231_1:
    fmul d0, d0, d0
    tst w8, #0x2
    lsr w9, w8, #1
    fcsel d3, d1, d0, eq
    cmp w8, #3
    mov w8, w9
    fmul d2, d2, d3
    b.hi .l231_1
.l231_0:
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
    b.lo .l232_0
.l232_1:
    fmul s0, s0, s0
    tst w8, #0x2
    lsr w9, w8, #1
    fcsel s3, s1, s0, eq
    cmp w8, #3
    mov w8, w9
    fmul s2, s2, s3
    b.hi .l232_1
.l232_0:
    fdiv s0, s1, s2
    cmp w0, #0
    fcsel s0, s0, s2, lt
    ret

__lasm_erfc:
    str d10, [sp, #-32]!
    adrp x8, .l233_0
    fmul d5, d0, d0
    adrp x9, __lasm_erfc_steps
    add x9, x9, :lo12:__lasm_erfc_steps
    ldr d1, [x8, :lo12:.l233_0]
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
.l233_1:
    add w10, w8, #1
    ldr d4, [x9, x8, lsl #3]
    sub x8, x8, #1
    mul w10, w10, w10
    cmn x8, #1
    scvtf d3, w10, #2
    fadd d3, d5, d3
    fdiv d3, d4, d3
    fadd d2, d2, d3
    b.ne .l233_1
    fmov d19, #1.00000000
    fmov d6, #0.50000000
    adrp x8, .l233_2
    fmul d21, d5, d1
    ldr d18, [x8, :lo12:.l233_2]
    adrp x8, .l233_3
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
    ldr d21, [x8, :lo12:.l233_3]
    adrp x8, .l233_4
    fmul d21, d5, d21
    ldr d17, [x8, :lo12:.l233_4]
    adrp x8, .l233_5
    fsub d24, d5, d23
    fmul d26, d23, d22
    fsub d27, d3, d22
    fadd d21, d21, d6
    fmul d22, d22, d24
    fsub d26, d26, d25
    fmul d23, d23, d27
    fmul d24, d24, d27
    ldr d27, [x8, :lo12:.l233_5]
    fmul d25, d3, d16
    adrp x8, .l233_6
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
    ldr d23, [x8, :lo12:.l233_6]
    fadd d7, d24, d17
    adrp x8, .l233_7
    ldr d29, [x8, :lo12:.l233_7]
    adrp x8, .l233_8
    ldr d31, [x8, :lo12:.l233_8]
    adrp x8, .l233_9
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
    ldr d22, [x8, :lo12:.l233_9]
    adrp x8, .l233_10
    ldr d23, [x8, :lo12:.l233_10]
    adrp x8, .l233_11
    ldr d24, [x8, :lo12:.l233_11]
    adrp x8, .l233_12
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
    ldr d24, [x8, :lo12:.l233_12]
    fadd d22, d23, d2
    fsub d3, d3, d23
    adrp x8, .l233_13
    fadd d7, d16, d7
    fdiv d17, d17, d18
    fmul d18, d5, d20
    fsub d20, d22, d23
    fadd d3, d19, d3
    fadd d18, d18, d24
    fsub d24, d20, d22
    fsub d2, d2, d20
    ldr d20, [x8, :lo12:.l233_13]
    adrp x8, .l233_14
    fmul d18, d5, d18
    fadd d23, d23, d24
    fmul d24, d5, d5
    fadd d18, d18, d20
    fadd d2, d2, d23
    fmul d18, d5, d18
    fadd d19, d3, d2
    ldr d2, [x8, :lo12:.l233_14]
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
    b.le .l233_15
    fmov d0, d8
    ldp d9, d8, [sp, #8]
    ldr x30, [sp, #24]
    ldr d10, [sp], #32
    b scalbn
.l233_15:
    fsub d1, d1, d8
    adrp x8, .l233_16
    ldr d3, [x8, :lo12:.l233_16]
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
.l233_0:
    .xword 0x41a0000002000000
.l233_2:
    .xword 0x400921fb54442d18
.l233_3:
    .xword 0xc0471547652b82fe
.l233_4:
    .xword 0xbf962e42fee00000
.l233_5:
    .xword 0xbd9a39ef35600000
.l233_6:
    .xword 0x400921fb58000000
.l233_7:
    .xword 0x3e5dde9740000000
.l233_8:
    .xword 0xbb993c7673007e5f
.l233_9:
    .xword 0xbca1a62633145c07
.l233_10:
    .xword 0x3f2a01a01a01a01a
.l233_11:
    .xword 0x3f56c16c16c16c17
.l233_12:
    .xword 0x3f81111111111111
.l233_13:
    .xword 0x3fa5555555555555
.l233_14:
    .xword 0x3fc5555555555555
.l233_16:
    .xword 0x402921fb54442d18
    .balign 4

__lasm_erf:
    sub sp, sp, #160
    fnmul d1, d0, d0
    fmov d2, #1.00000000
    mov w8, #3
    mov w9, #1
    add x10, sp, #8
.l234_0:
    scvtf d3, w9
    fdiv d3, d1, d3
    fmul d2, d2, d3
    scvtf d3, w8
    add w8, w8, #2
    fdiv d3, d2, d3
    str d3, [x10, x9, lsl #3]
    add x9, x9, #1
    cmp x9, #19
    b.ne .l234_0
    movi d1, #0000000000000000
    mov w8, #144
    add x9, sp, #8
.l234_1:
    ldr d2, [x9, x8]
    subs x8, x8, #8
    fadd d1, d1, d2
    b.ne .l234_1
    fadd d0, d0, d0
    adrp x8, .l234_2
    ldr d2, [x8, :lo12:.l234_2]
    adrp x8, .l234_3
    ldr d4, [x8, :lo12:.l234_3]
    adrp x8, .l234_4
    fdiv d3, d0, d2
    fmul d5, d3, d4
    fmul d7, d3, d2
    fsub d6, d5, d3
    fsub d0, d0, d7
    fsub d5, d5, d6
    ldr d6, [x8, :lo12:.l234_4]
    adrp x8, .l234_5
    ldr d17, [x8, :lo12:.l234_5]
    adrp x8, .l234_6
    fmul d16, d5, d6
    fsub d18, d3, d5
    fmul d5, d5, d17
    fsub d16, d16, d7
    fmul d6, d18, d6
    fadd d5, d5, d16
    fadd d5, d6, d5
    fmul d6, d18, d17
    fadd d5, d6, d5
    ldr d6, [x8, :lo12:.l234_6]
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
.l234_2:
    .xword 0x3ffc5bf891b4ef6b
.l234_3:
    .xword 0x41a0000002000000
.l234_4:
    .xword 0x3ffc5bf890000000
.l234_5:
    .xword 0x3e3b4ef6b0000000
.l234_6:
    .xword 0x3c9618f13eb7ca89
    .balign 4

erf:
    sub sp, sp, #32
    fmov d2, d0
    fcmp d0, d0
    str x30, [sp, #16]
    b.vs .l235_0
    fabs d0, d2
    fmov d1, #0.50000000
    fcmp d0, d1
    b.pl .l235_1
    mov x8, #103582791429521408
    fmov d1, x8
    fcmp d0, d1
    b.pl .l235_2
    adrp x8, .l235_3
    ldr d0, [x8, :lo12:.l235_3]
    fmul d2, d2, d0
    b .l235_0
.l235_1:
    fmov d1, #6.00000000
    fcmp d0, d1
    fmov d1, #1.00000000
    b.gt .l235_4
    str q2, [sp]
    bl __lasm_erfc
    fmov d1, #1.00000000
    ldr q2, [sp]
    fsub d1, d1, d0
.l235_4:
    movi v0.2d, #0xffffffffffffffff
    fneg v0.2d, v0.2d
    bsl v0.16b, v1.16b, v2.16b
    b .l235_5
.l235_2:
    fmov d0, d2
    bl __lasm_erf
    fmov d2, d0
.l235_0:
    fmov d0, d2
.l235_5:
    ldr x30, [sp, #16]
    add sp, sp, #32
    ret
    .section .rodata
    .balign 8
.l235_3:
    .xword 0x3ff20dd750429b6d
    .balign 4

erfc:
    str x30, [sp, #-16]!
    fcmp d0, d0
    b.vs .l236_0
    fabs d1, d0
    fmov d2, #0.50000000
    fcmp d1, d2
    b.pl .l236_1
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
    b .l236_2
.l236_1:
    adrp x8, .l236_3
    movi d1, #0000000000000000
    ldr d2, [x8, :lo12:.l236_3]
    fcmp d0, d2
    b.le .l236_4
.l236_2:
    fmov d0, d1
    ldr x30, [sp], #16
    ret
.l236_4:
    fcmp d0, #0.0
    b.le .l236_5
    ldr x30, [sp], #16
    b __lasm_erfc
.l236_5:
    fmov d1, #-6.00000000
    fcmp d0, d1
    fmov d1, #2.00000000
    b.mi .l236_2
    fneg d0, d0
    bl __lasm_erfc
    fmov d1, #2.00000000
    fsub d1, d1, d0
    b .l236_2
.l236_0:
    fmov d1, d0
    b .l236_2
    .section .rodata
    .balign 8
.l236_3:
    .xword 0x403b4ccccccccccd
    .balign 4

__lasm_stirling:
    stp d11, d10, [sp, #-48]!
    fmov d11, #1.00000000
    stp d9, d8, [sp, #16]
    fmov d8, d0
    adrp x8, .l237_0
    str x30, [sp, #32]
    fmov d9, d1
    ldr d3, [x8, :lo12:.l237_0]
    adrp x8, .l237_1
    fdiv d0, d11, d0
    ldr d4, [x8, :lo12:.l237_1]
    adrp x8, .l237_2
    fmul d2, d0, d0
    fmul d3, d2, d3
    fmul d0, d0, d2
    fadd d3, d3, d4
    ldr d4, [x8, :lo12:.l237_2]
    adrp x8, .l237_3
    fmul d3, d2, d3
    fadd d3, d3, d4
    ldr d4, [x8, :lo12:.l237_3]
    adrp x8, .l237_4
    fmul d3, d2, d3
    fadd d3, d3, d4
    ldr d4, [x8, :lo12:.l237_4]
    adrp x8, .l237_5
    fmul d3, d2, d3
    fadd d3, d3, d4
    ldr d4, [x8, :lo12:.l237_5]
    adrp x8, .l237_6
    fmul d3, d2, d3
    fadd d3, d3, d4
    ldr d4, [x8, :lo12:.l237_6]
    fmul d3, d2, d3
    fadd d2, d3, d4
    fmul d10, d0, d2
    fmov d0, d8
    bl __lasm_log
    adrp x8, .l237_7
    fmov d6, #12.00000000
    fmov d17, #-0.50000000
    ldr d3, [x8, :lo12:.l237_7]
    adrp x8, .l237_8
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
    ldr d7, [x8, :lo12:.l237_8]
    adrp x8, .l237_9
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
    ldr d7, [x8, :lo12:.l237_9]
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
.l237_0:
    .xword 0xbf9e4286cb0f5398
.l237_1:
    .xword 0x3f7a41a41a41a41a
.l237_2:
    .xword 0xbf5f6ab0d9993c7d
.l237_3:
    .xword 0x3f4b951e2b18ff23
.l237_4:
    .xword 0xbf43813813813814
.l237_5:
    .xword 0x3f4a01a01a01a01a
.l237_6:
    .xword 0xbf66c16c16c16c17
.l237_7:
    .xword 0x41a0000002000000
.l237_8:
    .xword 0x3fed67f1c864beb5
.l237_9:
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
    b.eq .l238_0
    b.vs .l238_0
    fabs d0, d8
    mov x8, #4363988038922010624
    fmov d1, x8
    fcmp d0, d1
    b.pl .l238_1
    fmov d0, #1.00000000
    fdiv d0, d0, d8
    b .l238_0
.l238_1:
    fmov d0, #25.00000000
    fcmp d8, d0
    b.pl .l238_2
    frintm d0, d8
    fcmp d0, d8
    b.ne .l238_2
    fcmp d8, #0.0
    b.pl .l238_3
    mov x8, #9221120237041090560
    b .l238_4
.l238_2:
    adrp x8, .l238_5
    ldr d0, [x8, :lo12:.l238_5]
    fcmp d8, d0
    b.le .l238_6
    mov x8, #9218868437227405312
.l238_4:
    fmov d0, x8
.l238_0:
    ldp x20, x19, [sp, #64]
    ldp x30, x21, [sp, #48]
    ldp d9, d8, [sp, #32]
    ldp d11, d10, [sp, #16]
    ldr d12, [sp], #80
    ret
.l238_6:
    mov x8, #-4582694095826190336
    fmov d0, x8
    fcmp d8, d0
    b.pl .l238_7
    fmov d0, d8
    bl rint
    fmov d9, d0
    fabd d0, d8, d0
    fmov d1, #0.25000000
    fsub d8, d8, d9
    fcmp d0, d1
    b.le .l238_8
    fmov d1, #0.50000000
    adrp x8, .l238_9
    adrp x9, .l238_10
    ldr d3, [x9, :lo12:.l238_10]
    fsub d0, d1, d0
    ldr d1, [x8, :lo12:.l238_9]
    adrp x8, .l238_11
    fmul d1, d0, d1
    fsub d2, d1, d0
    fsub d1, d1, d2
    ldr d2, [x8, :lo12:.l238_11]
    adrp x8, .l238_12
    ldr d6, [x8, :lo12:.l238_12]
    adrp x8, .l238_13
    fmul d2, d0, d2
    fsub d4, d0, d1
    fmul d5, d1, d3
    fmul d1, d1, d6
    fsub d5, d5, d2
    fmul d3, d4, d3
    fadd d3, d5, d3
    ldr d5, [x8, :lo12:.l238_13]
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
    b .l238_14
.l238_3:
    fmov d1, #2.00000000
    fmov d0, #1.00000000
    fcmp d8, d1
    b.le .l238_0
    movi d2, #0000000000000000
    movi d4, #0000000000000000
    adrp x8, .l238_9
    ldr d3, [x8, :lo12:.l238_9]
    mov w8, #3
.l238_15:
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
    b.mi .l238_15
    b .l238_0
.l238_7:
    movi d9, #0000000000000000
    movi d1, #0000000000000000
    fmov d0, d8
    fcmp d8, #0.0
    b.pl .l238_16
    fmov d1, #1.00000000
    fmov d2, #-1.00000000
    fneg d3, d8
    fsub d0, d1, d8
    fadd d2, d0, d2
    fsub d4, d2, d0
    fsub d2, d3, d2
    fadd d1, d4, d1
    fadd d1, d2, d1
.l238_16:
    fmov d2, #15.00000000
    fmov d10, #1.00000000
    adrp x19, .l238_9
    fcmp d0, d2
    b.pl .l238_17
    movi d3, #0000000000000000
    fmov d4, #1.00000000
    ldr d5, [x19, :lo12:.l238_9]
.l238_18:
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
    b.mi .l238_18
.l238_17:
    bl __lasm_stirling
    adrp x8, .l238_19
    fmov d3, #0.50000000
    adrp x10, __lasm_exp_table
    add x10, x10, :lo12:__lasm_exp_table
    ldr d2, [x8, :lo12:.l238_19]
    adrp x8, .l238_20
    ldr d5, [x8, :lo12:.l238_20]
    adrp x8, .l238_21
    ldr d11, [x19, :lo12:.l238_9]
    fmul d2, d0, d2
    ldr d6, [x8, :lo12:.l238_21]
    adrp x8, .l238_22
    ldr d17, [x8, :lo12:.l238_22]
    adrp x8, .l238_23
    fcmp d8, #0.0
    fadd d2, d2, d3
    frintm d4, d2
    fmul d5, d4, d5
    fadd d0, d0, d5
    fmul d5, d4, d6
    fmul d4, d4, d17
    fadd d6, d5, d0
    fadd d1, d1, d4
    ldr d4, [x8, :lo12:.l238_23]
    adrp x8, .l238_24
    fsub d7, d6, d0
    fsub d16, d6, d7
    fsub d5, d5, d7
    fsub d0, d0, d16
    fadd d0, d5, d0
    ldr d5, [x8, :lo12:.l238_24]
    adrp x8, .l238_25
    fadd d1, d1, d0
    fadd d0, d6, d1
    fmul d4, d0, d4
    fadd d4, d4, d5
    ldr d5, [x8, :lo12:.l238_25]
    adrp x8, .l238_26
    fmul d4, d0, d4
    fadd d4, d4, d5
    ldr d5, [x8, :lo12:.l238_26]
    adrp x8, .l238_27
    fmul d4, d0, d4
    fadd d4, d4, d5
    ldr d5, [x8, :lo12:.l238_27]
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
    b.le .l238_28
    fmov d0, d9
    mov w0, w19
    b .l238_29
.l238_8:
    adrp x8, .l238_9
    adrp x9, .l238_10
    ldr d1, [x8, :lo12:.l238_9]
    adrp x8, .l238_11
    ldr d3, [x9, :lo12:.l238_10]
    fmul d1, d0, d1
    fsub d2, d1, d0
    fsub d1, d1, d2
    ldr d2, [x8, :lo12:.l238_11]
    adrp x8, .l238_12
    ldr d6, [x8, :lo12:.l238_12]
    adrp x8, .l238_13
    fmul d2, d0, d2
    fsub d4, d0, d1
    fmul d5, d1, d3
    fmul d1, d1, d6
    fsub d5, d5, d2
    fmul d3, d4, d3
    fadd d3, d5, d3
    ldr d5, [x8, :lo12:.l238_13]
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
.l238_14:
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
    b .l238_0
.l238_28:
    fsub d1, d6, d9
    fadd d12, d0, d1
    fmov d0, d8
    bl rint
    fmov d10, d0
    fabd d0, d8, d0
    adrp x21, .l238_11
    fmov d1, #0.25000000
    adrp x20, .l238_13
    fsub d8, d8, d10
    fcmp d0, d1
    b.le .l238_30
    fmov d1, #0.50000000
    adrp x8, .l238_10
    ldr d3, [x8, :lo12:.l238_10]
    adrp x8, .l238_12
    ldr d6, [x8, :lo12:.l238_12]
    fsub d0, d1, d0
    fmul d1, d0, d11
    fsub d2, d1, d0
    fsub d1, d1, d2
    ldr d2, [x21, :lo12:.l238_11]
    fmul d2, d0, d2
    fsub d4, d0, d1
    fmul d5, d1, d3
    fmul d1, d1, d6
    fsub d5, d5, d2
    fmul d3, d4, d3
    fadd d3, d5, d3
    ldr d5, [x20, :lo12:.l238_13]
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
    b .l238_31
.l238_30:
    fmul d1, d0, d11
    adrp x8, .l238_10
    ldr d3, [x8, :lo12:.l238_10]
    adrp x8, .l238_12
    ldr d6, [x8, :lo12:.l238_12]
    fsub d2, d1, d0
    fsub d1, d1, d2
    ldr d2, [x21, :lo12:.l238_11]
    fmul d2, d0, d2
    fsub d4, d0, d1
    fmul d5, d1, d3
    fmul d1, d1, d6
    fsub d5, d5, d2
    fmul d3, d4, d3
    fadd d3, d5, d3
    ldr d5, [x20, :lo12:.l238_13]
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
.l238_31:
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
    ldr d2, [x21, :lo12:.l238_11]
    fadd d0, d0, d1
    fadd d1, d3, d0
    fdiv d4, d2, d1
    fmul d6, d1, d11
    fsub d3, d3, d1
    fsub d16, d6, d1
    fadd d0, d0, d3
    ldr d3, [x20, :lo12:.l238_13]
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
.l238_29:
    ldp x20, x19, [sp, #64]
    ldp x30, x21, [sp, #48]
    ldp d9, d8, [sp, #32]
    ldp d11, d10, [sp, #16]
    ldr d12, [sp], #80
    b scalbn
    .section .rodata
    .balign 8
.l238_5:
    .xword 0x4065800000000000
.l238_9:
    .xword 0x41a0000002000000
.l238_10:
    .xword 0x400921fb58000000
.l238_11:
    .xword 0x400921fb54442d18
.l238_12:
    .xword 0x3e5dde9740000000
.l238_13:
    .xword 0x3ca1a62633145c07
.l238_19:
    .xword 0x40471547652b82fe
.l238_20:
    .xword 0xbf962e42fee00000
.l238_21:
    .xword 0xbd9a39ef35600000
.l238_22:
    .xword 0xbb993c7673007e5f
.l238_23:
    .xword 0x3f2a01a01a01a01a
.l238_24:
    .xword 0x3f56c16c16c16c17
.l238_25:
    .xword 0x3f81111111111111
.l238_26:
    .xword 0x3fa5555555555555
.l238_27:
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
    b.pl .l239_0
    mov w8, #-1
    b .l239_1
.l239_0:
    b.ne .l239_2
    fmov x8, d8
    cmp x8, #0
    mov w8, #-1
    cneg w8, w8, ge
    b .l239_1
.l239_2:
    mov w8, #1
.l239_1:
    mov x9, #9218868437227405312
    str w8, [x19]
    fmov d1, x9
    fcmp d0, d1
    b.mi .l239_3
    b.gt .l239_3
    fmul d11, d8, d8
    b .l239_4
.l239_3:
    mov x8, #4363988038922010624
    fmov d1, x8
    fcmp d0, d1
    b.pl .l239_5
    fcmp d8, #0.0
    b.ne .l239_6
    mov x8, #9218868437227405312
    fmov d11, x8
    b .l239_4
.l239_5:
    mov x8, #4877398396442247168
    fmov d0, x8
    fcmp d8, d0
    b.le .l239_7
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
    b.hs .l239_8
    movi d1, #0000000000000000
    fmov d0, d8
    bl __lasm_log
    b .l239_9
.l239_7:
    fcmp d8, #0.0
    b.pl .l239_10
    frintm d0, d8
    fcmp d0, d8
    b.ne .l239_11
    mov w8, #1
    fmov d11, x9
    str w8, [x19]
    b .l239_4
.l239_6:
    fmov x8, d8
    mov x9, #-4503599627370496
    and x8, x8, #0x7fffffffffffffff
    add x9, x8, x9
    sub x8, x8, #1
    lsr x9, x9, #53
    cmp x9, #1022
    mov x9, #4503599627370494
    ccmp x8, x9, #0, hi
    b.hi .l239_12
    movi d1, #0000000000000000
    bl __lasm_log
.l239_12:
    fneg d11, d0
    b .l239_4
.l239_8:
    mov x8, #9221120237041090560
    fcmp d8, #0.0
    fmov d0, x8
    mov x8, #-4503599627370496
    fmov d1, x8
    fcsel d0, d0, d8, mi
    fcsel d0, d1, d0, eq
.l239_9:
    fmov d1, #-1.00000000
    fadd d0, d0, d1
    fmul d11, d0, d8
.l239_4:
    fmov d0, d11
    ldp x20, x19, [sp, #80]
    ldp x22, x21, [sp, #64]
    ldp x30, x23, [sp, #48]
    ldp d9, d8, [sp, #32]
    ldp d11, d10, [sp, #16]
    ldr d12, [sp], #96
    ret
.l239_10:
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
    b.pl .l239_13
    adrp x8, .l239_14
    adrp x9, .l239_15
    fcmp d8, d0
    ldr d2, [x8, :lo12:.l239_14]
    ldr d3, [x9, :lo12:.l239_15]
    adrp x8, .l239_16
    ldr d4, [x8, :lo12:.l239_16]
    adrp x8, .l239_17
    adrp x9, .l239_18
    fmul d2, d1, d2
    fmul d3, d1, d3
    fsub d5, d2, d1
    fadd d3, d3, d4
    fsub d4, d2, d5
    fmul d3, d1, d3
    ldr d2, [x8, :lo12:.l239_17]
    adrp x8, .l239_19
    ldr d5, [x9, :lo12:.l239_18]
    adrp x9, .l239_20
    ldr d6, [x8, :lo12:.l239_19]
    fmul d7, d1, d2
    adrp x8, .l239_21
    fmul d16, d4, d5
    fadd d3, d3, d6
    ldr d6, [x8, :lo12:.l239_21]
    fsub d17, d1, d4
    adrp x8, .l239_22
    fmul d4, d4, d6
    ldr d18, [x8, :lo12:.l239_22]
    adrp x8, .l239_23
    fsub d16, d16, d7
    fmul d3, d1, d3
    fmul d5, d17, d5
    fmul d6, d17, d6
    fsub d4, d16, d4
    fadd d3, d3, d18
    ldr d16, [x9, :lo12:.l239_20]
    fadd d4, d5, d4
    fmul d3, d1, d3
    ldr d5, [x8, :lo12:.l239_23]
    fmul d5, d1, d5
    fsub d4, d4, d6
    fmul d6, d1, d1
    fadd d3, d3, d16
    fadd d4, d4, d5
    fmul d3, d6, d3
    fsub d3, d3, d4
    fsub d9, d3, d7
    b.pl .l239_24
    fmov d11, d9
    b .l239_4
.l239_13:
    fmov d12, #15.00000000
    fcmp d8, d12
    b.pl .l239_25
    movi d2, #0000000000000000
    movi d9, #0000000000000000
    adrp x8, .l239_14
    movi d1, #0000000000000000
    fmov d0, d8
    ldr d4, [x8, :lo12:.l239_14]
    fmov d3, #1.00000000
    fmov d10, #1.00000000
.l239_26:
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
    b.mi .l239_26
    b .l239_27
.l239_11:
    fmov d0, d8
    bl rint
    fmov d9, d0
    fabd d0, d8, d0
    adrp x23, .l239_28
    fmov d1, #0.25000000
    adrp x22, .l239_29
    adrp x21, .l239_30
    adrp x20, .l239_31
    fsub d10, d8, d9
    fcmp d0, d1
    b.le .l239_32
    fmov d1, #0.50000000
    adrp x8, .l239_14
    ldr d3, [x22, :lo12:.l239_29]
    ldr d6, [x21, :lo12:.l239_30]
    fsub d0, d1, d0
    ldr d1, [x8, :lo12:.l239_14]
    fmul d1, d0, d1
    fsub d2, d1, d0
    fsub d1, d1, d2
    ldr d2, [x23, :lo12:.l239_28]
    fmul d2, d0, d2
    fsub d4, d0, d1
    fmul d5, d1, d3
    fmul d1, d1, d6
    fsub d5, d5, d2
    fmul d3, d4, d3
    fadd d3, d5, d3
    ldr d5, [x20, :lo12:.l239_31]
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
    b .l239_33
.l239_24:
    movi d11, #0000000000000000
    fcmp d1, #0.0
    b.eq .l239_4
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
    b .l239_34
.l239_25:
    movi d1, #0000000000000000
    movi d9, #0000000000000000
    fmov d10, #1.00000000
    fmov d0, d8
.l239_27:
    bl __lasm_stirling
    fmov d11, d0
    fcmp d8, d12
    b.ge .l239_4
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
.l239_34:
    fadd d0, d0, d4
    fadd d0, d1, d0
    fadd d11, d2, d0
    b .l239_4
.l239_32:
    adrp x8, .l239_14
    ldr d3, [x22, :lo12:.l239_29]
    ldr d6, [x21, :lo12:.l239_30]
    ldr d1, [x8, :lo12:.l239_14]
    fmul d1, d0, d1
    fsub d2, d1, d0
    fsub d1, d1, d2
    ldr d2, [x23, :lo12:.l239_28]
    fmul d2, d0, d2
    fsub d4, d0, d1
    fmul d5, d1, d3
    fmul d1, d1, d6
    fsub d5, d5, d2
    fmul d3, d4, d3
    fadd d3, d5, d3
    ldr d5, [x20, :lo12:.l239_31]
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
.l239_33:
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
    b.pl .l239_35
    movi d16, #0000000000000000
    adrp x8, .l239_14
    fmov d6, #1.00000000
    ldr d7, [x8, :lo12:.l239_14]
.l239_36:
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
    b.mi .l239_36
    ldr d4, [x23, :lo12:.l239_28]
    fmul d5, d16, d4
.l239_35:
    adrp x8, .l239_14
    ldr d16, [x22, :lo12:.l239_29]
    ldr d19, [x21, :lo12:.l239_30]
    ldr d4, [x8, :lo12:.l239_14]
    fabs d2, d2
    mov x8, #-9223372036854775808
    fmul d6, d3, d4
    fsub d7, d6, d3
    fsub d6, d6, d7
    ldr d7, [x23, :lo12:.l239_28]
    fmul d7, d3, d7
    fsub d17, d3, d6
    fmul d18, d6, d16
    fmul d6, d6, d19
    fsub d18, d18, d7
    fmul d16, d17, d16
    fadd d16, d18, d16
    ldr d18, [x20, :lo12:.l239_31]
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
    b .l239_4
    .section .rodata
    .balign 8
.l239_14:
    .xword 0x41a0000002000000
.l239_15:
    .xword 0x3fc5b40cb100c306
.l239_16:
    .xword 0xbfca8b9c17aa6149
.l239_17:
    .xword 0x3fe2788cfc6fb619
.l239_18:
    .xword 0x3fe2788d00000000
.l239_19:
    .xword 0x3fd151322ac7d848
.l239_20:
    .xword 0x3fea51a6625307d3
.l239_21:
    .xword 0x3e3c824f38000000
.l239_22:
    .xword 0xbfd9a4d55beab2d7
.l239_23:
    .xword 0xbc56cb90701fbfab
.l239_28:
    .xword 0x400921fb54442d18
.l239_29:
    .xword 0x400921fb58000000
.l239_30:
    .xword 0x3e5dde9740000000
.l239_31:
    .xword 0x3ca1a62633145c07
    .balign 4

lgamma:
    adrp x0, signgam
    add x0, x0, :lo12:signgam
    b lgamma_r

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
    b.hs .l245_0
    str x30, [sp, #-16]!
    movi d1, #0000000000000000
    bl __lasm_log
    ldr x30, [sp], #16
    b .l245_1
.l245_0:
    mov x8, #9221120237041090560
    fcmp s1, #0.0
    fmov d1, x8
    mov x8, #-4503599627370496
    fcsel d0, d1, d0, mi
    fmov d1, x8
    fcsel d0, d1, d0, eq
.l245_1:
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

__muldc3:
    fmul d16, d1, d3
    fmul d17, d0, d2
    fmul d7, d0, d3
    fmul d6, d1, d2
    fsub d4, d17, d16
    fadd d5, d6, d7
    fcmp d4, d4
    fccmp d5, d5, #0, vs
    b.vc .l283_0
    fsub d18, d0, d0
    fcmp d0, d0
    cset w8, vc
    fcmp d18, d18
    csel w9, wzr, w8, vc
    cmp w9, #1
    b.ne .l283_1
    fsub d18, d1, d1
    b .l283_2
.l283_1:
    fcmp d1, d1
    mov w8, #1
    b.vs .l283_3
    fsub d18, d1, d1
    fcmp d18, d18
    b.vc .l283_3
.l283_2:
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
.l283_3:
    fsub d18, d2, d2
    fcmp d2, d2
    b.vs .l283_4
    fcmp d18, d18
    b.vc .l283_4
    fsub d19, d3, d3
    b .l283_5
.l283_4:
    fcmp d3, d3
    b.vs .l283_6
    fsub d19, d3, d3
    fcmp d19, d19
    b.vc .l283_6
.l283_5:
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
.l283_7:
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
.l283_0:
    fmov d0, d4
    fmov d1, d5
    ret
.l283_6:
    cbz w8, .l283_7
    fcmp d17, d17
    b.vs .l283_8
    fsub d17, d17, d17
    fcmp d17, d17
    b.vs .l283_9
.l283_8:
    fcmp d16, d16
    b.vs .l283_10
    fsub d16, d16, d16
    fcmp d16, d16
    b.vs .l283_9
.l283_10:
    fcmp d7, d7
    b.vs .l283_11
    fsub d7, d7, d7
    fcmp d7, d7
    b.vs .l283_9
.l283_11:
    fcmp d6, d6
    b.vs .l283_0
    fsub d6, d6, d6
    fcmp d6, d6
    b.vc .l283_0
.l283_9:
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
    b .l283_7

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
    b.eq .l284_0
    b.vs .l284_0
    fsub d2, d0, d0
    fmov d4, d8
    fmov d3, d9
    fcmp d2, d2
    b.vs .l284_0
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
.l284_0:
    fcmp d10, d11
    fcsel d0, d10, d11, gt
    fcmp d0, #0.0
    b.eq .l284_1
    b.vs .l284_1
    fsub d2, d0, d0
    fcmp d2, d2
    b.vs .l284_1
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
.l284_1:
    fmul d0, d3, d3
    fmul d2, d4, d4
    fadd d11, d2, d0
    fcmp d11, #0.0
    b.eq .l284_2
    ldr q0, [sp, #48]
    fsub d5, d0, d0
    fsub d0, d1, d1
    fcmp d5, d5
    b.vs .l284_3
    fcmp d0, d0
    b.vc .l284_2
.l284_3:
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
    b.vs .l284_4
    bit v1.16b, v2.16b, v3.16b
.l284_4:
    fmov d4, d8
    fmov d3, d9
.l284_2:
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
    b.vc .l284_5
    fcmp d1, d1
    b.vc .l284_5
    fcmp d11, #0.0
    ldr q5, [sp, #32]
    b.ne .l284_6
    fcmp d5, d5
    b.vc .l284_7
    ldr q0, [sp, #48]
    fcmp d0, d0
    b.vc .l284_7
.l284_6:
    ldr q2, [sp, #48]
    ldr q4, [sp, #16]
    fsub d0, d2, d2
    fcmp d2, d2
    b.vs .l284_8
    fcmp d0, d0
    b.vc .l284_8
    fsub d2, d4, d4
    ldr q6, [sp]
    fcmp d2, d2
    b.vc .l284_9
    b .l284_10
.l284_8:
    fsub d2, d4, d4
    ldr q6, [sp]
    fcmp d2, d5
    b.vs .l284_10
    fsub d3, d5, d5
    fcmp d3, d3
    b.vc .l284_10
.l284_9:
    fsub d2, d6, d6
    fcmp d2, d2
    b.vs .l284_11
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
    b .l284_5
.l284_7:
    movi v0.2d, #0xffffffffffffffff
    mov x8, #9218868437227405312
    ldr q2, [sp, #16]
    fmov d1, x8
    fneg v0.2d, v0.2d
    bsl v0.16b, v1.16b, v2.16b
    ldr q1, [sp, #48]
    fmul d10, d0, d1
    fmul d1, d0, d5
    b .l284_5
.l284_11:
    fsub d2, d4, d4
.l284_10:
    fcmp d4, d4
    b.vs .l284_12
    fcmp d2, d2
    b.vc .l284_12
    fcmp d0, d0
    b.vc .l284_13
    b .l284_5
.l284_12:
    fsub d3, d6, d6
    fcmp d3, d3
    b.vc .l284_5
    fcmp d0, d6
    b.vs .l284_5
.l284_13:
    fsub d0, d5, d5
    fcmp d0, d0
    b.vs .l284_5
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
.l284_5:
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
    b.vc .l285_0
    fsub s18, s0, s0
    fcmp s0, s0
    cset w8, vc
    fcmp s18, s18
    csel w9, wzr, w8, vc
    cmp w9, #1
    b.ne .l285_1
    fsub s18, s1, s1
    b .l285_2
.l285_1:
    fcmp s1, s1
    mov w8, #1
    b.vs .l285_3
    fsub s18, s1, s1
    fcmp s18, s18
    b.vc .l285_3
.l285_2:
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
.l285_3:
    fsub s18, s2, s2
    fcmp s2, s2
    b.vs .l285_4
    fcmp s18, s18
    b.vc .l285_4
    fsub s19, s3, s3
    b .l285_5
.l285_4:
    fcmp s3, s3
    b.vs .l285_6
    fsub s19, s3, s3
    fcmp s19, s19
    b.vc .l285_6
.l285_5:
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
.l285_7:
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
.l285_0:
    fmov s0, s4
    fmov s1, s5
    ret
.l285_6:
    cbz w8, .l285_7
    fcmp s17, s17
    b.vs .l285_8
    fsub s17, s17, s17
    fcmp s17, s17
    b.vs .l285_9
.l285_8:
    fcmp s16, s16
    b.vs .l285_10
    fsub s16, s16, s16
    fcmp s16, s16
    b.vs .l285_9
.l285_10:
    fcmp s7, s7
    b.vs .l285_11
    fsub s7, s7, s7
    fcmp s7, s7
    b.vs .l285_9
.l285_11:
    fcmp s6, s6
    b.vs .l285_0
    fsub s6, s6, s6
    fcmp s6, s6
    b.vc .l285_0
.l285_9:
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
    b .l285_7

__lasm_divsc3:
    fmul s4, s2, s2
    fmul s5, s3, s3
    fadd s6, s4, s5
    fsub s5, s0, s0
    fsub s4, s1, s1
    fcmp s6, #0.0
    fccmp s5, s4, #0, ne
    b.vs .l286_0
.l286_1:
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
    b.vc .l286_2
    fcmp s6, #0.0
    b.ne .l286_3
    fcmp s1, s1
    b.vc .l286_4
    fcmp s0, s0
    b.vc .l286_4
.l286_3:
    fsub s6, s0, s0
    fcmp s0, s0
    b.vs .l286_5
    fcmp s6, s6
    b.vc .l286_5
    fsub s7, s2, s2
    fcmp s7, s7
    b.vc .l286_6
    b .l286_7
.l286_5:
    fsub s7, s2, s2
    fcmp s7, s1
    b.vs .l286_7
    fsub s16, s1, s1
    fcmp s16, s16
    b.vc .l286_7
.l286_6:
    fsub s7, s3, s3
    fcmp s7, s7
    b.vs .l286_8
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
    b .l286_2
.l286_4:
    mov w8, #2139095040
    mvni v3.4s, #128, lsl #24
    fmov s4, w8
    bit v2.16b, v4.16b, v3.16b
    fmul s4, s2, s0
    fmul s5, s2, s1
    b .l286_2
.l286_0:
    mvni v16.4s, #128, lsl #24
    movi d7, #0000000000000000
    fcmp s5, s5
    mov v17.16b, v16.16b
    bsl v17.16b, v7.16b, v0.16b
    fcsel s0, s0, s17, vs
    fcmp s4, s4
    b.vs .l286_1
    bit v1.16b, v7.16b, v16.16b
    b .l286_1
.l286_8:
    fsub s7, s2, s2
.l286_7:
    fcmp s2, s2
    b.vs .l286_9
    fcmp s7, s7
    b.vc .l286_9
    fcmp s6, s6
    b.vc .l286_10
    b .l286_2
.l286_9:
    fsub s16, s3, s3
    fcmp s16, s16
    b.vc .l286_2
    fcmp s6, s3
    b.vs .l286_2
.l286_10:
    fsub s6, s1, s1
    fcmp s6, s6
    b.vs .l286_2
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
.l286_2:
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
    b.hs .l293_0
    mov x0, xzr
    cbz x4, .l293_1
    mov x1, xzr
    stp x8, x9, [x4]
    ret
.l293_0:
    cbz x3, .l293_2
    clz x10, x3
    cbz x10, .l293_3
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
.l293_4:
    udiv x17, x9, x14
    lsr x18, x12, #32
    mov w16, w1
    msub x0, x17, x14, x9
.l293_5:
    lsr x1, x17, #32
    cbnz x1, .l293_6
    mul x1, x17, x15
    orr x2, x18, x0, lsl #32
    cmp x1, x2
    b.ls .l293_7
.l293_6:
    add x0, x0, x14
    sub x17, x17, #1
    lsr x1, x0, #32
    cbz x1, .l293_5
.l293_7:
    orr x9, x18, x9, lsl #32
    orr x12, x17, x12, lsl #32
    mov w1, wzr
    msub x9, x17, x8, x9
    tbnz w16, #0, .l293_4
    and x14, x11, #0xfffffffffffffffe
    and x13, x13, #0xfffffffffffffffe
    mul x15, x14, x12
    umulh x14, x14, x12
    cmp x13, x15
    sbcs xzr, x9, x14
    cset w16, lo
    sub x0, x12, x16
    cbz x4, .l293_1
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
    b .l293_8
.l293_2:
    cbz x2, .l293_9
    cbz x9, .l293_10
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
.l293_11:
    udiv x14, x8, x11
    lsr x15, x1, #32
    mov w13, w17
    msub x16, x14, x11, x8
.l293_12:
    lsr x17, x14, #32
    cbnz x17, .l293_13
    mul x17, x14, x12
    orr x18, x15, x16, lsl #32
    cmp x17, x18
    b.ls .l293_14
.l293_13:
    add x16, x16, x11
    sub x14, x14, #1
    lsr x17, x16, #32
    cbz x17, .l293_12
.l293_14:
    orr x8, x15, x8, lsl #32
    orr x1, x14, x1, lsl #32
    mov w17, wzr
    msub x8, x14, x9, x8
    tbnz w13, #0, .l293_11
    mov w17, #1
.l293_15:
    udiv x14, x8, x11
    lsr x15, x0, #32
    mov w13, w17
    msub x16, x14, x11, x8
.l293_16:
    lsr x17, x14, #32
    cbnz x17, .l293_17
    mul x17, x14, x12
    orr x18, x15, x16, lsl #32
    cmp x17, x18
    b.ls .l293_18
.l293_17:
    add x16, x16, x11
    sub x14, x14, #1
    lsr x17, x16, #32
    cbz x17, .l293_16
.l293_18:
    orr x8, x15, x8, lsl #32
    orr x0, x14, x0, lsl #32
    mov w17, wzr
    msub x8, x14, x9, x8
    tbnz w13, #0, .l293_15
    cbz x4, .l293_19
    lsr x8, x8, x10
    stp x8, xzr, [x4]
    ret
.l293_3:
    mov x1, xzr
    cbz x4, .l293_20
    subs x8, x8, x2
    sbc x9, x9, x3
    stp x8, x9, [x4]
.l293_20:
    mov w0, #1
    ret
.l293_10:
    udiv x0, x8, x2
    cbz x4, .l293_1
    msub x8, x0, x2, x8
    str xzr, [x4, #8]
.l293_8:
    str x8, [x4]
.l293_1:
    mov x1, xzr
.l293_19:
    ret
.l293_9:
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
    cbz x1, .l300_0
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
.l300_0:
    ucvtf d0, x0
    ret

__floattidf:
    tbnz x1, #63, .l301_0
    b __floatuntidf
.l301_0:
    str x30, [sp, #-16]!
    negs x0, x0
    ngc x1, x1
    bl __floatuntidf
    fneg d0, d0
    ldr x30, [sp], #16
    ret

__floatuntisf:
    cbz x1, .l302_0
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
.l302_0:
    ucvtf s0, x0
    ret

__floattisf:
    tbnz x1, #63, .l303_0
    b __floatuntisf
.l303_0:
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
    b.ge .l304_0
    mov x0, xzr
    mov x1, xzr
    ret
.l304_0:
    mov x8, #5183643171103440896
    fmov d1, x8
    fcmp d0, d1
    b.ge .l304_1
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
.l304_1:
    mov x0, #-1
    mov x1, #-1
    ret

__fixdfti:
    fabs d1, d0
    mov x8, #5179139571476070400
    fmov d2, x8
    fcmp d1, d2
    b.ge .l305_0
    fmov d2, #1.00000000
    fcmp d1, d2
    b.ge .l305_1
    mov x8, xzr
    mov x9, xzr
    b .l305_2
.l305_0:
    fcmp d0, #0.0
    mov x8, #-9223372036854775808
    mov x9, #9223372036854775807
    csel x1, x9, x8, gt
    csetm x0, gt
    ret
.l305_1:
    mov x8, #5183643171103440896
    fmov d2, x8
    fcmp d1, d2
    b.ge .l305_3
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
    b .l305_2
.l305_3:
    mov x8, #-1
    mov x9, #-1
.l305_2:
    negs x10, x8
    ngc x11, x9
    fcmp d0, #0.0
    csel x0, x10, x8, mi
    csel x1, x11, x9, mi
    ret

__fixunssfti:
    fmov s1, #1.00000000
    fcmp s0, s1
    b.ge .l306_0
    mov x0, xzr
    mov x1, xzr
    ret
.l306_0:
    fcvt d0, s0
    mov x8, #5183643171103440896
    fmov d1, x8
    fcmp d0, d1
    b.ge .l306_1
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
.l306_1:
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
.l308_0:
    neg w10, w9
    lsr w11, w9, #1
    lsr w10, w8, w10
    cmp w10, #0
    csel w10, w9, wzr, eq
    cmp w9, #2
    mov w9, w11
    lsl w8, w8, w10
    add w0, w10, w0
    b.hs .l308_0
    ret

__clzdi2:
    lsr x8, x0, #32
    cbz w8, .l309_0
    mov w0, wzr
    mov w9, #16
.l309_1:
    neg w10, w9
    lsr w11, w9, #1
    lsr w10, w8, w10
    cmp w10, #0
    csel w10, w9, wzr, eq
    cmp w9, #2
    mov w9, w11
    lsl w8, w8, w10
    add w0, w10, w0
    b.hs .l309_1
    ret
.l309_0:
    mov w9, #16
.l309_2:
    neg w10, w9
    lsr w11, w9, #1
    lsr w10, w0, w10
    cmp w10, #0
    csel w10, w9, wzr, eq
    cmp w9, #1
    mov w9, w11
    lsl w0, w0, w10
    add w8, w10, w8
    b.hi .l309_2
    add w0, w8, #32
    ret

__ctzsi2:
    neg w10, w0
    mov w8, wzr
    mov w9, #16
    and w10, w10, w0
.l310_0:
    neg w11, w9
    lsr w12, w9, #1
    lsr w11, w10, w11
    cmp w11, #0
    csel w11, w9, wzr, eq
    cmp w9, #1
    mov w9, w12
    lsl w10, w10, w11
    add w8, w11, w8
    b.hi .l310_0
    mov w9, #31
    sub w0, w9, w8
    ret

__ctzdi2:
    mov w8, wzr
    cbz w0, .l311_0
    neg w9, w0
    mov w10, #16
    and w9, w9, w0
.l311_1:
    neg w11, w10
    lsr w12, w10, #1
    lsr w11, w9, w11
    cmp w11, #0
    csel w11, w10, wzr, eq
    cmp w10, #1
    mov w10, w12
    lsl w9, w9, w11
    add w8, w11, w8
    b.hi .l311_1
    mov w9, #31
    b .l311_2
.l311_0:
    lsr x9, x0, #32
    neg w10, w9
    and w9, w10, w9
    mov w10, #16
.l311_3:
    neg w11, w10
    lsr w12, w10, #1
    lsr w11, w9, w11
    cmp w11, #0
    csel w11, w10, wzr, eq
    cmp w10, #1
    mov w10, w12
    lsl w9, w9, w11
    add w8, w11, w8
    b.hi .l311_3
    mov w9, #63
.l311_2:
    sub w0, w9, w8
    ret

__ffsdi2:
    cbz x0, .l312_0
    str x30, [sp, #-16]!
    bl __ctzdi2
    add w0, w0, #1
    ldr x30, [sp], #16
.l312_0:
    ret

__ffssi2:
    cbz w0, .l313_0
    neg w9, w0
    mov w8, wzr
    mov w10, #16
    and w9, w9, w0
.l313_1:
    neg w11, w10
    lsr w12, w10, #1
    lsr w11, w9, w11
    cmp w11, #0
    csel w11, w10, wzr, eq
    cmp w10, #1
    mov w10, w12
    lsl w9, w9, w11
    add w8, w11, w8
    b.hi .l313_1
    mov w9, #32
    sub w0, w9, w8
.l313_0:
    ret

ffs:
    cbz w0, .l314_0
    neg w9, w0
    mov w8, wzr
    mov w10, #16
    and w9, w9, w0
.l314_1:
    neg w11, w10
    lsr w12, w10, #1
    lsr w11, w9, w11
    cmp w11, #0
    csel w11, w10, wzr, eq
    cmp w10, #1
    mov w10, w12
    lsl w9, w9, w11
    add w8, w11, w8
    b.hi .l314_1
    mov w9, #32
    sub w0, w9, w8
.l314_0:
    ret

ffsll:
    cbz x0, .l315_0
    str x30, [sp, #-16]!
    bl __ctzdi2
    add w0, w0, #1
    ldr x30, [sp], #16
.l315_0:
    ret

ffsl:
    cbz x0, .l316_0
    str x30, [sp, #-16]!
    bl __ctzdi2
    add w0, w0, #1
    ldr x30, [sp], #16
.l316_0:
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
    b.ne .l324_0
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
    b .l324_1
.l324_0:
    add w10, w10, w2, asr #1
    sub w10, w10, #1023
    cmp w10, w2
    b.ge .l324_2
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
.l324_1:
    orr w0, w9, w8
    ret
.l324_2:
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
    adrp x0, __lasm_lower_at
    add x0, x0, :lo12:__lasm_lower_at
    adrp x8, __lasm_lower+512
    add x8, x8, :lo12:__lasm_lower+512
    str x8, [x0]
    ret

__ctype_toupper_loc:
    adrp x0, __lasm_upper_at
    add x0, x0, :lo12:__lasm_upper_at
    adrp x8, __lasm_upper+512
    add x8, x8, :lo12:__lasm_upper+512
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

__lasm_quad_pack:
    orr x8, x2, x3
    cbz x8, .l334_0
    mov w8, #32767
    cmp w1, w8
    b.lt .l334_1
    mov x8, xzr
    orr x0, x0, #0x7fff000000000000
    b .l334_0
.l334_1:
    cmp w1, #0
    b.gt .l334_2
    mov w8, #1
    mov w9, #128
    sub w8, w8, w1
    cmp w8, #128
    csel w8, w8, w9, lt
    cmp w8, #127
    b.ls .l334_3
    mov w1, wzr
    mov x2, xzr
    mov w3, #1
    b .l334_2
.l334_3:
    cmn w1, #63
    b.gt .l334_4
    neg w9, w8
    cmn w1, #63
    lsr x8, x2, x8
    lsl x9, x2, x9
    mov w1, wzr
    mov x2, xzr
    csel x9, xzr, x9, eq
    orr x9, x9, x3
    cmp x9, #0
    b .l334_5
.l334_4:
    lsl x9, x2, #1
    neg w10, w8
    mvn w11, w8
    lsl x10, x3, x10
    lsr x12, x3, x8
    lsr x2, x2, x8
    lsl x9, x9, x11
    mov w1, wzr
    cmp x10, #0
    orr x8, x9, x12
.l334_5:
    cset w9, ne
    orr x3, x8, x9
.l334_2:
    mov x8, #-281474976710656
    cmp w1, #0
    and x10, x3, #0x7fff
    add x8, x8, x1, lsl #48
    csel x9, xzr, x8, eq
    extr x8, x2, x3, #15
    cmp x10, #4, lsl #12
    add x9, x9, x2, lsr #15
    b.hi .l334_6
    b.ne .l334_7
    tbz w8, #0, .l334_7
.l334_6:
    adds x8, x8, #1
    cinc x9, x9, hs
.l334_7:
    orr x0, x9, x0
.l334_0:
    stp x8, x0, [sp, #-16]!
    ldr q0, [sp], #16
    ret

__lasm_quad_sum:
    sub sp, sp, #128
    mov x10, #9223090561878065152
    and x9, x0, #0x7fff000000000000
    and x8, x2, #0x7fff000000000000
    cmp x9, x10
    b.eq .l335_0
    cmp x8, x10
    b.eq .l335_0
    orr x9, x1, x0, lsl #1
    cbnz x9, .l335_1
    orr x8, x3, x2, lsl #1
    cbz x8, .l335_2
.l335_1:
    ubfx x11, x0, #48, #15
    cbz w11, .l335_3
    extr x8, x0, x1, #49
    lsl x10, x1, #15
    orr x8, x8, #0x8000000000000000
    b .l335_4
.l335_0:
    and x11, x2, #0x7fffffffffffffff
    and x14, x0, #0x7fffffffffffffff
    cmp x11, x10
    cset w12, eq
    cmp x3, #0
    csel w12, wzr, w12, eq
    cmp x11, x10
    csinc w12, w12, wzr, ls
    cmp x14, x10
    cset w13, eq
    cmp x1, #0
    csel w13, wzr, w13, eq
    cmp x14, x10
    b.hi .l335_5
    tbnz w13, #0, .l335_5
    tbz w12, #0, .l335_6
    mov x9, #9223090561878065152
    cmp x11, x9
    cset w8, eq
    cmp x3, #0
    csel w8, wzr, w8, eq
    cmp x11, x9
    b.hi .l335_7
    tbz w8, #0, .l335_8
.l335_7:
    orr x8, x2, #0x800000000000
    stp x3, x8, [sp, #32]
    ldr q0, [sp, #32]
    b .l335_9
.l335_5:
    tbz w12, #0, .l335_8
    lsr x8, x0, #47
    tst x2, #0x800000000000
    cset w9, eq
    tst w8, w9
    csel x9, x2, x0, ne
    csel x8, x3, x1, ne
    orr x9, x9, #0x800000000000
    stp x8, x9, [sp]
    ldr q0, [sp]
    b .l335_9
.l335_8:
    orr x8, x0, #0x800000000000
    stp x1, x8, [sp, #16]
    ldr q0, [sp, #16]
    b .l335_9
.l335_3:
    and x8, x0, #0xffffffffffff
    orr x10, x8, x1
    cbz x10, .l335_10
    mov w10, wzr
    mov w12, #32
    cbz x8, .l335_11
    mov x11, x8
.l335_12:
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
    b.hs .l335_12
    cmp x11, #0
    cinc w11, w10, eq
    cbnz w11, .l335_13
    mov x10, x1
    b .l335_14
.l335_6:
    cmp x9, x10
    b.ne .l335_15
    cmp x0, x2
    b.eq .l335_16
    mov x9, #9223090561878065152
    cmp x8, x9
    b.ne .l335_16
    adrp x8, .l335_17
    ldr q0, [x8, :lo12:.l335_17]
    b .l335_9
.l335_2:
    and x8, x2, x0
    stp xzr, x8, [sp, #80]
    ldr q0, [sp, #80]
    b .l335_9
.l335_15:
    stp x3, x2, [sp, #64]
    ldr q0, [sp, #64]
    b .l335_9
.l335_10:
    mov w11, wzr
    mov x10, x1
    b .l335_4
.l335_11:
    mov x11, x1
.l335_18:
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
    b.hi .l335_18
    cmp x11, #0
    cinc w10, w10, eq
    add w11, w10, #64
.l335_13:
    cmp w11, #64
    b.lt .l335_19
    lsl x8, x1, x11
    mov x10, xzr
    b .l335_14
.l335_19:
    lsr x10, x1, #1
    mov w12, w11
    mvn w13, w11
    lsl x8, x8, x12
    lsr x13, x10, x13
    lsl x10, x1, x11
    orr x8, x8, x13
.l335_14:
    mov w12, #16
    sub w11, w12, w11
.l335_4:
    ubfx x16, x2, #48, #15
    cbz w16, .l335_20
    extr x12, x2, x3, #49
    lsl x15, x3, #15
    orr x12, x12, #0x8000000000000000
    cbz x9, .l335_21
.l335_22:
    orr x9, x3, x2, lsl #1
    cbz x9, .l335_23
    cmp w11, w16
    and x13, x0, #0x8000000000000000
    and x18, x2, #0x8000000000000000
    b.ge .l335_24
.l335_25:
    mov x0, x18
    mov w9, w16
    mov x14, x12
    mov x17, x15
    b .l335_26
.l335_20:
    and x12, x2, #0xffffffffffff
    orr x13, x12, x3
    cbz x13, .l335_27
    mov w13, wzr
    mov w15, #32
    cbz x12, .l335_28
    mov x14, x12
.l335_29:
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
    b.hs .l335_29
    cmp x14, #0
    cinc w13, w13, eq
    cbnz w13, .l335_30
    mov x15, x3
    b .l335_31
.l335_23:
    stp x1, x0, [sp, #112]
    ldr q0, [sp, #112]
    b .l335_9
.l335_24:
    b.ne .l335_32
    cmp x10, x15
    cset w9, hs
    cmp x8, x12
    cset w14, hs
    csel w9, w9, w14, eq
    tbz w9, #0, .l335_25
    mov x0, x13
    mov w9, w11
    mov x14, x8
    mov x17, x10
    mov x10, x15
    mov x8, x12
    b .l335_33
.l335_27:
    mov w16, wzr
    mov x15, x3
    cbnz x9, .l335_22
    b .l335_21
.l335_32:
    mov x0, x13
    mov w9, w11
    mov x14, x8
    mov x17, x10
    mov x10, x15
    mov x8, x12
    mov w11, w16
.l335_33:
    mov x13, x18
.l335_26:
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
    b.eq .l335_34
    cmp w16, #128
    b.lt .l335_35
    orr x11, x11, x8
    mov x8, xzr
    cmp x11, #0
    cset w11, ne
    b .l335_34
.l335_35:
    cmp w16, #64
    b.lt .l335_36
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
    b .l335_34
.l335_28:
    mov x14, x3
.l335_37:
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
    b.hi .l335_37
    cmp x14, #0
    cinc w13, w13, eq
    add w13, w13, #64
.l335_30:
    cmp w13, #64
    b.lt .l335_38
    lsl x12, x3, x13
    mov x15, xzr
    b .l335_31
.l335_38:
    lsr x14, x3, #1
    mov w15, w13
    mvn w16, w13
    lsl x12, x12, x15
    lsl x15, x3, x13
    lsr x14, x14, x16
    orr x12, x12, x14
.l335_31:
    mov w14, #16
    sub w16, w14, w13
    cbnz x9, .l335_22
.l335_21:
    stp x3, x2, [sp, #96]
    ldr q0, [sp, #96]
    b .l335_9
.l335_16:
    stp x1, x0, [sp, #48]
    ldr q0, [sp, #48]
    b .l335_9
.l335_36:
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
.l335_34:
    lsr x14, x14, #2
    cmp x0, x13
    orr x10, x10, x12
    b.ne .l335_39
    adds x3, x11, x10
    adc x2, x8, x14
    b .l335_40
.l335_39:
    subs x3, x10, x11
    sub x8, x14, x8
    cset w10, lo
    sub x2, x8, x10
.l335_40:
    orr x8, x3, x2
    cbz x8, .l335_41
    add w8, w9, #2
    mov w9, wzr
    mov w11, #32
    cbz x2, .l335_42
    mov x10, x2
.l335_43:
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
    b.hs .l335_43
    cmp x10, #0
    cinc w9, w9, eq
    sub w1, w8, w9
    cbnz w9, .l335_44
    b .l335_45
.l335_41:
    adrp x8, .l335_46
    ldr q0, [x8, :lo12:.l335_46]
.l335_9:
    add sp, sp, #128
    ret
.l335_42:
    mov x10, x3
.l335_47:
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
    b.hi .l335_47
    cmp x10, #0
    cinc w9, w9, eq
    add w9, w9, #64
    sub w1, w8, w9
.l335_44:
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
.l335_45:
    add sp, sp, #128
    b __lasm_quad_pack
    .section .rodata
.l335_17:
    .xword 0x0000000000000000, 0x7fff800000000000
    .balign 16
.l335_46:
    .xword 0x0000000000000000, 0x0000000000000000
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
    sub sp, sp, #160
    stp q1, q0, [sp, #96]
    mov x10, #9223090561878065152
    ldp x8, x11, [sp, #112]
    stp x22, x21, [sp, #128]
    ldp x9, x13, [sp, #96]
    stp x20, x19, [sp, #144]
    bics xzr, x10, x11
    eor x12, x13, x11
    and x0, x12, #0x8000000000000000
    b.eq .l338_0
    and x12, x13, #0x7fff000000000000
    cmp x12, x10
    b.eq .l338_0
    orr x10, x8, x11, lsl #1
    cbz x10, .l338_1
    orr x10, x9, x13, lsl #1
    cbz x10, .l338_1
    ubfx x10, x11, #48, #15
    cbz w10, .l338_2
    extr x11, x11, x8, #49
    lsl x8, x8, #15
    orr x11, x11, #0x8000000000000000
    b .l338_3
.l338_0:
    cmp x8, #0
    and x12, x13, #0x7fffffffffffffff
    and x16, x11, #0x7fffffffffffffff
    cset w15, ne
    cmp x9, #0
    cset w14, ne
    cmp x12, x10
    csel w14, wzr, w14, ne
    csinc w14, w14, wzr, ls
    cmp x16, x10
    csel w10, wzr, w15, ne
    b.hi .l338_4
    tbnz w10, #0, .l338_4
    tbz w14, #0, .l338_5
    cmp x9, #0
    mov x10, #9223090561878065152
    cset w14, ne
    cmp x12, x10
    csel w10, wzr, w14, ne
    b.hi .l338_6
    tbz w10, #0, .l338_7
.l338_6:
    orr x8, x13, #0x800000000000
    stp x9, x8, [sp, #32]
    ldr q0, [sp, #32]
    b .l338_8
.l338_1:
    stp xzr, x0, [sp, #64]
    ldr q0, [sp, #64]
    b .l338_8
.l338_4:
    tbz w14, #0, .l338_7
    lsr x10, x11, #47
    tst x13, #0x800000000000
    cset w12, eq
    tst w10, w12
    csel x8, x9, x8, ne
    csel x9, x13, x11, ne
    orr x9, x9, #0x800000000000
    stp x8, x9, [sp]
    ldr q0, [sp]
    b .l338_8
.l338_7:
    orr x9, x11, #0x800000000000
    stp x8, x9, [sp, #16]
    ldr q0, [sp, #16]
    b .l338_8
.l338_5:
    adrp x10, .l338_9
    orr x8, x8, x11, lsl #1
    ldr q0, [x10, :lo12:.l338_9]
    cbz x8, .l338_8
    orr x8, x9, x13, lsl #1
    cbz x8, .l338_8
    orr x8, x0, #0x7fff000000000000
    stp xzr, x8, [sp, #48]
    ldr q0, [sp, #48]
    b .l338_8
.l338_2:
    and x11, x11, #0xffffffffffff
    orr x10, x11, x8
    cbz x10, .l338_3
    mov w10, wzr
    mov w14, #32
    cbz x11, .l338_10
    mov x12, x11
.l338_11:
    neg w15, w14
    mov w16, w14
    lsr x15, x12, x15
    cmp x15, #0
    csel x15, x16, xzr, eq
    lsr w16, w14, #1
    csel w17, w14, wzr, eq
    lsl x12, x12, x15
    cmp w14, #2
    add w10, w17, w10
    mov w14, w16
    b.hs .l338_11
    cmp x12, #0
    cinc w10, w10, eq
    cbnz w10, .l338_12
    b .l338_13
.l338_10:
    mov x12, x8
.l338_14:
    neg w15, w14
    mov w16, w14
    lsr x15, x12, x15
    cmp x15, #0
    csel x15, x16, xzr, eq
    lsr w16, w14, #1
    csel w17, w14, wzr, eq
    lsl x12, x12, x15
    cmp w14, #1
    add w10, w17, w10
    mov w14, w16
    b.hi .l338_14
    cmp x12, #0
    cinc w10, w10, eq
    add w10, w10, #64
.l338_12:
    cmp w10, #64
    b.lt .l338_15
    lsl x11, x8, x10
    mov x8, xzr
    b .l338_13
.l338_15:
    lsr x12, x8, #1
    mov w14, w10
    mvn w15, w10
    lsl x11, x11, x14
    lsl x8, x8, x10
    lsr x12, x12, x15
    orr x11, x11, x12
.l338_13:
    mov w12, #16
    sub w10, w12, w10
.l338_3:
    ubfx x12, x13, #48, #15
    cbz w12, .l338_16
    extr x13, x13, x9, #49
    lsl x9, x9, #15
    orr x13, x13, #0x8000000000000000
    b .l338_17
.l338_16:
    and x13, x13, #0xffffffffffff
    orr x12, x13, x9
    cbz x12, .l338_17
    mov w12, wzr
    mov w15, #32
    cbz x13, .l338_18
    mov x14, x13
.l338_19:
    neg w16, w15
    mov w17, w15
    lsr x16, x14, x16
    cmp x16, #0
    csel x16, x17, xzr, eq
    lsr w17, w15, #1
    csel w18, w15, wzr, eq
    lsl x14, x14, x16
    cmp w15, #2
    add w12, w18, w12
    mov w15, w17
    b.hs .l338_19
    cmp x14, #0
    cinc w12, w12, eq
    cbnz w12, .l338_20
    b .l338_21
.l338_18:
    mov x14, x9
.l338_22:
    neg w16, w15
    mov w17, w15
    lsr x16, x14, x16
    cmp x16, #0
    csel x16, x17, xzr, eq
    lsr w17, w15, #1
    csel w18, w15, wzr, eq
    lsl x14, x14, x16
    cmp w15, #1
    add w12, w18, w12
    mov w15, w17
    b.hi .l338_22
    cmp x14, #0
    cinc w12, w12, eq
    add w12, w12, #64
.l338_20:
    cmp w12, #64
    b.lt .l338_23
    lsl x13, x9, x12
    mov x9, xzr
    b .l338_21
.l338_23:
    lsr x14, x9, #1
    mov w15, w12
    mvn w16, w12
    lsl x13, x13, x15
    lsl x9, x9, x12
    lsr x14, x14, x16
    orr x13, x13, x14
.l338_21:
    mov w14, #16
    sub w12, w14, w12
.l338_17:
    lsr x17, x8, #32
    lsr x16, x11, #32
    umull x2, w9, w11
    umull x4, w13, w8
    and x18, x9, #0xffffffff
    and x3, x13, #0xffffffff
    umull x1, w18, w17
    umull x18, w18, w16
    lsr x7, x2, #32
    umull x19, w3, w17
    lsr x21, x4, #32
    umull x14, w13, w11
    lsr x13, x13, #32
    and x11, x11, #0xffffffff
    umull x15, w9, w8
    lsr x9, x9, #32
    and x8, x8, #0xffffffff
    lsr x20, x18, #32
    add x18, x7, w18, uxtw
    umull x7, w13, w8
    umull x6, w9, w11
    add x21, x21, w19, uxtw
    lsr x19, x19, #32
    umaddl x20, w9, w16, x20
    lsr x22, x15, #32
    lsr x5, x14, #32
    umaddl x19, w13, w17, x19
    add x21, x21, w7, uxtw
    add x22, x22, w1, uxtw
    lsr x1, x1, #32
    umull x8, w9, w8
    add x18, x18, w6, uxtw
    umaddl x9, w9, w17, x1
    add x17, x20, x6, lsr #32
    add x1, x19, x7, lsr #32
    umull x3, w3, w16
    bfi x4, x21, #32, #32
    bfi x2, x18, #32, #32
    add x6, x22, w8, uxtw
    umull x11, w13, w11
    add x8, x9, x8, lsr #32
    add x9, x17, x18, lsr #32
    add x17, x1, x21, lsr #32
    adds x1, x4, x2
    add x18, x5, w3, uxtw
    lsr x2, x3, #32
    adc x3, x17, x9
    add x8, x8, x6, lsr #32
    cset w4, hs
    cmp x3, x9
    umaddl x13, w13, w16, x2
    add x16, x18, w11, uxtw
    cset w18, lo
    add x9, x17, x9
    bfi x15, x6, #32, #32
    csel w17, w4, w18, eq
    adds x18, x1, x8
    bfi x14, x16, #32, #32
    adc x9, x9, x4
    add x11, x13, x11, lsr #32
    orr x13, x18, x15
    cmp x9, #0
    ccmp x18, x8, #2, eq
    add x8, x11, x16, lsr #32
    cset w11, lo
    adds x9, x9, x14
    add x8, x8, x17
    adc x2, x8, x11
    cmp x13, #0
    cset w8, ne
    orr x3, x9, x8
    orr x8, x2, x3
    cbz x8, .l338_24
    mov w8, wzr
    mov w11, #32
    cbz x2, .l338_25
    mov x9, x2
.l338_26:
    neg w13, w11
    mov w14, w11
    lsr x13, x9, x13
    cmp x13, #0
    csel x13, x14, xzr, eq
    lsr w14, w11, #1
    csel w15, w11, wzr, eq
    lsl x9, x9, x13
    cmp w11, #2
    add w8, w15, w8
    mov w11, w14
    b.hs .l338_26
    cmp x9, #0
    add w9, w10, w12
    mov w10, #-16382
    cinc w8, w8, eq
    sub w9, w9, w8
    add w1, w9, w10
    cbnz w8, .l338_27
    b .l338_28
.l338_24:
    stp xzr, x0, [sp, #80]
    ldr q0, [sp, #80]
.l338_8:
    ldp x20, x19, [sp, #144]
    ldp x22, x21, [sp, #128]
    add sp, sp, #160
    ret
.l338_25:
    mov x9, x3
.l338_29:
    neg w13, w11
    mov w14, w11
    lsr x13, x9, x13
    cmp x13, #0
    csel x13, x14, xzr, eq
    lsr w14, w11, #1
    csel w15, w11, wzr, eq
    lsl x9, x9, x13
    cmp w11, #1
    add w8, w15, w8
    mov w11, w14
    b.hi .l338_29
    cmp x9, #0
    add w9, w10, w12
    mov w10, #-16382
    cinc w8, w8, eq
    add w8, w8, #64
    sub w9, w9, w8
    add w1, w9, w10
.l338_27:
    lsr x9, x3, #1
    mov w10, w8
    mvn w11, w8
    lsl x10, x2, x10
    lsl x12, x3, x8
    cmp w8, #64
    lsr x9, x9, x11
    lsl x11, x3, x8
    orr x8, x10, x9
    csel x3, x11, xzr, lt
    csel x2, x8, x12, lt
.l338_28:
    ldp x20, x19, [sp, #144]
    ldp x22, x21, [sp, #128]
    add sp, sp, #160
    b __lasm_quad_pack
    .section .rodata
    .balign 16
.l338_9:
    .xword 0x0000000000000000, 0x7fff800000000000
    .balign 4

__divtf3:
    sub sp, sp, #128
    stp q1, q0, [sp, #96]
    mov x13, #9223090561878065152
    ldp x8, x10, [sp, #112]
    ldp x9, x11, [sp, #96]
    and x12, x10, #0x7fff000000000000
    eor x14, x11, x10
    cmp x12, x13
    and x0, x14, #0x8000000000000000
    b.eq .l339_0
    and x14, x11, #0x7fff000000000000
    cmp x14, x13
    b.eq .l339_0
    orr x13, x9, x11, lsl #1
    orr x12, x8, x10, lsl #1
    cbz x13, .l339_1
    cbz x12, .l339_2
    ubfx x12, x10, #48, #15
    cbz w12, .l339_3
    extr x10, x10, x8, #49
    lsl x8, x8, #15
    orr x10, x10, #0x8000000000000000
    b .l339_4
.l339_0:
    cmp x8, #0
    and x14, x11, #0x7fffffffffffffff
    and x17, x10, #0x7fffffffffffffff
    cset w16, ne
    cmp x9, #0
    cset w15, ne
    cmp x14, x13
    csel w15, wzr, w15, ne
    csinc w15, w15, wzr, ls
    cmp x17, x13
    csel w13, wzr, w16, ne
    b.hi .l339_5
    tbnz w13, #0, .l339_5
    tbz w15, #0, .l339_6
    cmp x9, #0
    mov x12, #9223090561878065152
    cset w13, ne
    cmp x14, x12
    csel w12, wzr, w13, ne
    b.hi .l339_7
    tbz w12, #0, .l339_8
.l339_7:
    orr x8, x11, #0x800000000000
    stp x9, x8, [sp, #32]
    ldr q0, [sp, #32]
    b .l339_9
.l339_5:
    tbz w15, #0, .l339_8
    lsr x12, x10, #47
    tst x11, #0x800000000000
    cset w13, eq
    tst w12, w13
    csel x8, x9, x8, ne
    csel x9, x11, x10, ne
    orr x9, x9, #0x800000000000
    stp x8, x9, [sp]
    ldr q0, [sp]
    b .l339_9
.l339_8:
    orr x9, x10, #0x800000000000
    stp x8, x9, [sp, #16]
    ldr q0, [sp, #16]
    b .l339_9
.l339_1:
    cbz x12, .l339_10
    orr x8, x0, #0x7fff000000000000
    stp xzr, x8, [sp, #64]
    ldr q0, [sp, #64]
    b .l339_9
.l339_6:
    and x9, x10, x11
    mov x8, #9223090561878065152
    bics xzr, x8, x9
    b.ne .l339_11
.l339_10:
    adrp x8, .l339_12
    ldr q0, [x8, :lo12:.l339_12]
    b .l339_9
.l339_2:
    stp xzr, x0, [sp, #80]
    ldr q0, [sp, #80]
    b .l339_9
.l339_3:
    and x10, x10, #0xffffffffffff
    orr x12, x10, x8
    cbz x12, .l339_4
    mov w12, wzr
    mov w14, #32
    cbz x10, .l339_13
    mov x13, x10
.l339_14:
    neg w15, w14
    mov w16, w14
    lsr x15, x13, x15
    cmp x15, #0
    csel x15, x16, xzr, eq
    lsr w16, w14, #1
    csel w17, w14, wzr, eq
    lsl x13, x13, x15
    cmp w14, #2
    add w12, w17, w12
    mov w14, w16
    b.hs .l339_14
    cmp x13, #0
    cinc w12, w12, eq
    cbnz w12, .l339_15
    b .l339_16
.l339_11:
    orr x9, x0, #0x7fff000000000000
    cmp x12, x8
    csel x8, x9, x0, eq
    stp xzr, x8, [sp, #48]
    ldr q0, [sp, #48]
.l339_9:
    add sp, sp, #128
    ret
.l339_13:
    mov x13, x8
.l339_17:
    neg w15, w14
    mov w16, w14
    lsr x15, x13, x15
    cmp x15, #0
    csel x15, x16, xzr, eq
    lsr w16, w14, #1
    csel w17, w14, wzr, eq
    lsl x13, x13, x15
    cmp w14, #1
    add w12, w17, w12
    mov w14, w16
    b.hi .l339_17
    cmp x13, #0
    cinc w12, w12, eq
    add w12, w12, #64
.l339_15:
    cmp w12, #64
    b.lt .l339_18
    lsl x10, x8, x12
    mov x8, xzr
    b .l339_16
.l339_18:
    lsr x13, x8, #1
    mov w14, w12
    mvn w15, w12
    lsl x10, x10, x14
    lsl x8, x8, x12
    lsr x13, x13, x15
    orr x10, x10, x13
.l339_16:
    mov w13, #16
    sub w12, w13, w12
.l339_4:
    ubfx x14, x11, #48, #15
    cbz w14, .l339_19
    extr x11, x11, x9, #49
    lsl x9, x9, #15
    orr x11, x11, #0x8000000000000000
    b .l339_20
.l339_19:
    and x11, x11, #0xffffffffffff
    orr x13, x11, x9
    cbz x13, .l339_21
    mov w13, wzr
    mov w15, #32
    cbz x11, .l339_22
    mov x14, x11
.l339_23:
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
    b.hs .l339_23
    cmp x14, #0
    cinc w13, w13, eq
    cbnz w13, .l339_24
    b .l339_25
.l339_21:
    mov w14, wzr
    b .l339_20
.l339_22:
    mov x14, x9
.l339_26:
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
    b.hi .l339_26
    cmp x14, #0
    cinc w13, w13, eq
    add w13, w13, #64
.l339_24:
    cmp w13, #64
    b.lt .l339_27
    lsl x11, x9, x13
    mov x9, xzr
    b .l339_25
.l339_27:
    lsr x14, x9, #1
    mov w15, w13
    mvn w16, w13
    lsl x11, x11, x15
    lsl x9, x9, x13
    lsr x14, x14, x16
    orr x11, x11, x14
.l339_25:
    mov w14, #16
    sub w14, w14, w13
.l339_20:
    extr x15, x10, x8, #1
    extr x16, x11, x9, #1
    and x8, x8, #0x1
    and x9, x9, #0x1
    lsr x13, x10, #1
    sub w12, w12, w14
    orr x8, x15, x8
    orr x9, x16, x9
    cmp x8, x9
    cset w16, hs
    cmp x13, x11, lsr #1
    cset w17, hs
    csel w16, w16, w17, eq
    tbz w16, #0, .l339_28
    mov w10, #16383
    add w1, w12, w10
    b .l339_29
.l339_28:
    bfxil x10, x15, #63, #1
    lsl x8, x8, #1
    mov w13, #16382
    add w1, w12, w13
    mov x13, x10
.l339_29:
    lsr x11, x11, #1
    mov x2, xzr
    mov x10, xzr
    mov w15, #128
    mov w12, #1
.l339_30:
    cmp x8, x9
    cset w14, lo
    subs x16, x13, x11
    cset w17, lo
    csel w17, w14, w17, eq
    sub x14, x15, #1
    tbnz w17, #0, .l339_31
    sub x13, x15, #65
    lsl x15, x12, x14
    subs x8, x8, x9
    lsl x13, x12, x13
    cset w17, lo
    cmp x14, #64
    orr x15, x15, x10
    orr x18, x13, x2
    sub x13, x16, x17
    csel x10, x15, x10, lo
    csel x2, x2, x18, lo
.l339_31:
    extr x13, x13, x8, #63
    lsl x8, x8, #1
    cmp x14, #12
    mov x15, x14
    b.hi .l339_30
    orr x8, x8, x13
    cmp x8, #0
    cset w8, ne
    orr x3, x10, x8
    add sp, sp, #128
    b __lasm_quad_pack
    .section .rodata
    .balign 16
.l339_12:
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
    mov x10, #9223090561878065152
    stp q1, q0, [sp, #-32]!
    ldp x8, x9, [sp, #16]
    mov w0, #1
    and x11, x9, #0x7fffffffffffffff
    cmp x8, #0
    cset w12, ne
    cmp x11, x10
    csel w10, wzr, w12, ne
    b.hi .l341_0
    tbnz w10, #0, .l341_0
    ldp x11, x10, [sp]
    mov x13, #9223090561878065152
    and x12, x10, #0x7fffffffffffffff
    cmp x11, #0
    cset w14, ne
    cmp x12, x13
    csel w12, wzr, w14, ne
    b.hi .l341_0
    tbnz w12, #0, .l341_0
    orr x12, x8, x9, lsl #1
    cbnz x12, .l341_1
    orr x12, x11, x10, lsl #1
    cbz x12, .l341_2
.l341_1:
    eor x12, x10, x9
    tbnz x12, #63, .l341_0
    cmp x8, x11
    ccmp x9, x10, #0, eq
    cset w0, ne
    b .l341_0
.l341_2:
    mov w0, wzr
.l341_0:
    add sp, sp, #32
    ret

__netf2:
    mov x10, #9223090561878065152
    stp q1, q0, [sp, #-32]!
    ldp x8, x9, [sp, #16]
    mov w0, #1
    and x11, x9, #0x7fffffffffffffff
    cmp x8, #0
    cset w12, ne
    cmp x11, x10
    csel w10, wzr, w12, ne
    b.hi .l342_0
    tbnz w10, #0, .l342_0
    ldp x11, x10, [sp]
    mov x13, #9223090561878065152
    and x12, x10, #0x7fffffffffffffff
    cmp x11, #0
    cset w14, ne
    cmp x12, x13
    csel w12, wzr, w14, ne
    b.hi .l342_0
    tbnz w12, #0, .l342_0
    orr x12, x8, x9, lsl #1
    cbnz x12, .l342_1
    orr x12, x11, x10, lsl #1
    cbz x12, .l342_2
.l342_1:
    eor x12, x10, x9
    tbnz x12, #63, .l342_0
    cmp x8, x11
    ccmp x9, x10, #0, eq
    cset w0, ne
    b .l342_0
.l342_2:
    mov w0, wzr
.l342_0:
    add sp, sp, #32
    ret

__lttf2:
    mov x10, #9223090561878065152
    stp q1, q0, [sp, #-32]!
    ldp x9, x8, [sp, #16]
    mov w0, #2
    and x11, x8, #0x7fffffffffffffff
    cmp x9, #0
    cset w12, ne
    cmp x11, x10
    csel w10, wzr, w12, ne
    b.hi .l343_0
    tbnz w10, #0, .l343_0
    ldp x11, x10, [sp]
    mov x13, #9223090561878065152
    and x12, x10, #0x7fffffffffffffff
    cmp x11, #0
    cset w14, ne
    cmp x12, x13
    csel w12, wzr, w14, ne
    b.hi .l343_0
    tbnz w12, #0, .l343_0
    orr x12, x9, x8, lsl #1
    cbnz x12, .l343_1
    orr x12, x11, x10, lsl #1
    cbz x12, .l343_2
.l343_1:
    eor x12, x10, x8
    tbnz x12, #63, .l343_3
    cmp x9, x11
    b.ne .l343_4
    cmp x8, x10
    b.ne .l343_4
.l343_2:
    mov w0, wzr
    b .l343_0
.l343_3:
    cmp x8, #0
    mov w8, #-1
    cneg w0, w8, ge
    b .l343_0
.l343_4:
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
.l343_0:
    add sp, sp, #32
    ret

__letf2:
    mov x10, #9223090561878065152
    stp q1, q0, [sp, #-32]!
    ldp x9, x8, [sp, #16]
    mov w0, #2
    and x11, x8, #0x7fffffffffffffff
    cmp x9, #0
    cset w12, ne
    cmp x11, x10
    csel w10, wzr, w12, ne
    b.hi .l344_0
    tbnz w10, #0, .l344_0
    ldp x11, x10, [sp]
    mov x13, #9223090561878065152
    and x12, x10, #0x7fffffffffffffff
    cmp x11, #0
    cset w14, ne
    cmp x12, x13
    csel w12, wzr, w14, ne
    b.hi .l344_0
    tbnz w12, #0, .l344_0
    orr x12, x9, x8, lsl #1
    cbnz x12, .l344_1
    orr x12, x11, x10, lsl #1
    cbz x12, .l344_2
.l344_1:
    eor x12, x10, x8
    tbnz x12, #63, .l344_3
    cmp x9, x11
    b.ne .l344_4
    cmp x8, x10
    b.ne .l344_4
.l344_2:
    mov w0, wzr
    b .l344_0
.l344_3:
    cmp x8, #0
    mov w8, #-1
    cneg w0, w8, ge
    b .l344_0
.l344_4:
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
.l344_0:
    add sp, sp, #32
    ret

__gttf2:
    mov x10, #9223090561878065152
    stp q1, q0, [sp, #-32]!
    ldp x9, x8, [sp, #16]
    mov w0, #-1
    and x11, x8, #0x7fffffffffffffff
    cmp x9, #0
    cset w12, ne
    cmp x11, x10
    csel w10, wzr, w12, ne
    b.hi .l345_0
    tbnz w10, #0, .l345_0
    ldp x11, x10, [sp]
    mov x13, #9223090561878065152
    and x12, x10, #0x7fffffffffffffff
    cmp x11, #0
    cset w14, ne
    cmp x12, x13
    csel w12, wzr, w14, ne
    b.hi .l345_0
    tbnz w12, #0, .l345_0
    orr x12, x9, x8, lsl #1
    cbnz x12, .l345_1
    orr x12, x11, x10, lsl #1
    cbz x12, .l345_2
.l345_1:
    eor x12, x10, x8
    tbnz x12, #63, .l345_3
    cmp x9, x11
    b.ne .l345_4
    cmp x8, x10
    b.ne .l345_4
.l345_2:
    mov w0, wzr
    b .l345_0
.l345_3:
    cmp x8, #0
    mov w8, #-1
    cneg w0, w8, ge
    b .l345_0
.l345_4:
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
.l345_0:
    add sp, sp, #32
    ret

__getf2:
    mov x10, #9223090561878065152
    stp q1, q0, [sp, #-32]!
    ldp x9, x8, [sp, #16]
    mov w0, #-1
    and x11, x8, #0x7fffffffffffffff
    cmp x9, #0
    cset w12, ne
    cmp x11, x10
    csel w10, wzr, w12, ne
    b.hi .l346_0
    tbnz w10, #0, .l346_0
    ldp x11, x10, [sp]
    mov x13, #9223090561878065152
    and x12, x10, #0x7fffffffffffffff
    cmp x11, #0
    cset w14, ne
    cmp x12, x13
    csel w12, wzr, w14, ne
    b.hi .l346_0
    tbnz w12, #0, .l346_0
    orr x12, x9, x8, lsl #1
    cbnz x12, .l346_1
    orr x12, x11, x10, lsl #1
    cbz x12, .l346_2
.l346_1:
    eor x12, x10, x8
    tbnz x12, #63, .l346_3
    cmp x9, x11
    b.ne .l346_4
    cmp x8, x10
    b.ne .l346_4
.l346_2:
    mov w0, wzr
    b .l346_0
.l346_3:
    cmp x8, #0
    mov w8, #-1
    cneg w0, w8, ge
    b .l346_0
.l346_4:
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
.l346_0:
    add sp, sp, #32
    ret

__unordtf2:
    mov x8, #9223090561878065152
    stp q1, q0, [sp, #-32]!
    ldp x9, x10, [sp, #16]
    cmp x9, #0
    and x9, x10, #0x7fffffffffffffff
    cset w10, ne
    cmp x9, x8
    ldp x9, x11, [sp], #32
    csel w10, wzr, w10, ne
    and x11, x11, #0x7fffffffffffffff
    csinc w10, w10, wzr, ls
    cmp x9, #0
    cset w9, ne
    cmp x11, x8
    csel w8, wzr, w9, ne
    csinc w8, w8, wzr, ls
    orr w0, w10, w8
    ret

__extenddftf2:
    sub sp, sp, #48
    fmov x9, d0
    ubfx x10, x9, #52, #11
    and x0, x9, #0x8000000000000000
    and x8, x9, #0xfffffffffffff
    cbz w10, .l348_0
    cmp w10, #2047
    b.ne .l348_1
    lsr x10, x9, #4
    cmp x8, #0
    lsl x9, x9, #60
    cset w8, ne
    orr x8, x10, x8, lsl #47
    orr x8, x8, x0
    orr x8, x8, #0x7fff000000000000
    stp x9, x8, [sp, #16]
    ldr q0, [sp, #16]
    b .l348_2
.l348_0:
    cbz x8, .l348_3
    mov w9, wzr
    mov w11, #32
    mov x10, x8
.l348_4:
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
    b.hi .l348_4
    cmp x10, #0
    mov w11, #15372
    mov x3, xzr
    cinc w9, w9, eq
    lsl x10, x8, x9
    cmp w9, #63
    sub w1, w11, w9
    csel x10, xzr, x10, hi
    cmp w9, #0
    csel x2, x8, x10, eq
    add sp, sp, #48
    b __lasm_quad_pack
.l348_1:
    mov w11, #15360
    lsr x8, x8, #4
    lsl x9, x9, #60
    add w10, w10, w11
    orr x8, x8, x10, lsl #48
    orr x8, x8, x0
    stp x9, x8, [sp]
    ldr q0, [sp]
    b .l348_2
.l348_3:
    stp xzr, x0, [sp, #32]
    ldr q0, [sp, #32]
.l348_2:
    add sp, sp, #48
    ret

__extendsftf2:
    sub sp, sp, #48
    fmov w9, s0
    lsr w8, w9, #31
    ubfx w10, w9, #23, #8
    lsl x0, x8, #63
    and w8, w9, #0x7fffff
    cbz w10, .l349_0
    cmp w10, #255
    b.ne .l349_1
    cmp w8, #0
    mov x9, #9223231299366420480
    mov x10, #9223090561878065152
    csel x9, x10, x9, eq
    orr x8, x9, x8, lsl #25
    orr x8, x8, x0
    stp xzr, x8, [sp, #16]
    ldr q0, [sp, #16]
    b .l349_2
.l349_0:
    cbz w8, .l349_3
    lsl x8, x8, #32
    mov w9, wzr
    mov w11, #32
    mov x10, x8
.l349_4:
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
    b.hi .l349_4
    cmp x10, #0
    mov w11, #16265
    mov x3, xzr
    cinc w9, w9, eq
    lsl x10, x8, x9
    cmp w9, #63
    sub w1, w11, w9
    csel x10, xzr, x10, hi
    cmp w9, #0
    csel x2, x8, x10, eq
    add sp, sp, #48
    b __lasm_quad_pack
.l349_1:
    lsr w9, w9, #23
    mov w10, #16256
    lsl x8, x8, #25
    add w9, w10, w9, uxtb
    orr x8, x8, x9, lsl #48
    orr x8, x8, x0
    stp xzr, x8, [sp]
    ldr q0, [sp]
    b .l349_2
.l349_3:
    stp xzr, x0, [sp, #32]
    ldr q0, [sp, #32]
.l349_2:
    add sp, sp, #48
    ret

__trunctfdf2:
    mov x10, #9223090561878065152
    str q0, [sp, #-16]!
    ldp x9, x8, [sp]
    and x11, x8, #0x7fffffffffffffff
    cmp x9, #0
    cset w12, ne
    cmp x11, x10
    csel w11, wzr, w12, ne
    ccmp w11, #0, #0, ls
    b.eq .l350_0
    extr x9, x8, x9, #48
    lsr x9, x9, #12
    orr x9, x9, #0x7ff8000000000000
    b .l350_1
.l350_0:
    bics xzr, x10, x8
    b.eq .l350_2
    ubfx x11, x8, #48, #15
    cbz w11, .l350_3
    extr x10, x8, x9, #49
    lsl x9, x9, #15
    orr x10, x10, #0x8000000000000000
    b .l350_4
.l350_3:
    and x10, x8, #0xffffffffffff
    orr x11, x10, x9
    cbz x11, .l350_5
    mov w11, wzr
    mov w13, #32
    cbz x10, .l350_6
    mov x12, x10
.l350_7:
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
    b.hs .l350_7
    cmp x12, #0
    cinc w11, w11, eq
    cbnz w11, .l350_8
    b .l350_9
.l350_5:
    cmp x9, #0
    cset w9, ne
    orr x9, x10, x9
    cbnz x9, .l350_10
    b .l350_1
.l350_6:
    mov x12, x9
.l350_11:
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
    b.hi .l350_11
    cmp x12, #0
    cinc w11, w11, eq
    add w11, w11, #64
.l350_8:
    cmp w11, #64
    b.lt .l350_12
    lsl x10, x9, x11
    mov x9, xzr
    b .l350_9
.l350_12:
    lsr x12, x9, #1
    mov w13, w11
    mvn w14, w11
    lsl x10, x10, x13
    lsl x9, x9, x11
    lsr x12, x12, x14
    orr x10, x10, x12
.l350_9:
    mov w12, #16
    sub w11, w12, w11
.l350_4:
    cmp x9, #0
    cset w9, ne
    orr x9, x10, x9
    cbz x9, .l350_1
    mov w12, #17406
    cmp w11, w12
    b.gt .l350_2
    mov w12, #15360
    cmp w11, w12
    b.gt .l350_13
    mov w10, #15298
    cmp w11, w10
    b.ge .l350_14
.l350_10:
    mov w9, #1
    b .l350_15
.l350_2:
    mov x9, #9218868437227405312
    b .l350_1
.l350_13:
    lsr x10, x10, #11
    add w11, w11, #1024
    add x10, x10, x11, lsl #52
    mov x11, #-4503599627370496
    add x10, x10, x11
    b .l350_16
.l350_14:
    mov w10, #-15297
    mov w12, #15361
    add w10, w11, w10
    sub w11, w12, w11
    lsl x10, x9, x10
    lsr x9, x9, x11
    cmp x10, #0
    cset w10, ne
    orr x9, x9, x10
.l350_15:
    lsr x10, x9, #11
.l350_16:
    and x9, x9, #0x7ff
    cmp x9, #1024
    cset w9, eq
    and w9, w9, w10
    csinc w9, w9, wzr, ls
    add x9, x10, x9
.l350_1:
    and x8, x8, #0x8000000000000000
    orr x8, x9, x8
    fmov d0, x8
    add sp, sp, #16
    ret

__trunctfsf2:
    mov x10, #9223090561878065152
    str q0, [sp, #-16]!
    ldp x9, x8, [sp]
    and x11, x8, #0x7fffffffffffffff
    cmp x9, #0
    cset w12, ne
    cmp x11, x10
    csel w11, wzr, w12, ne
    ccmp w11, #0, #0, ls
    b.eq .l351_0
    mov w9, #2143289344
    bfxil x9, x8, #25, #22
    b .l351_1
.l351_0:
    bics xzr, x10, x8
    b.eq .l351_2
    ubfx x11, x8, #48, #15
    cbz w11, .l351_3
    extr x10, x8, x9, #49
    lsl x9, x9, #15
    orr x10, x10, #0x8000000000000000
    b .l351_4
.l351_3:
    and x10, x8, #0xffffffffffff
    orr x11, x10, x9
    cbz x11, .l351_5
    mov w11, wzr
    mov w13, #32
    cbz x10, .l351_6
    mov x12, x10
.l351_7:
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
    b.hs .l351_7
    cmp x12, #0
    cinc w11, w11, eq
    cbnz w11, .l351_8
    b .l351_9
.l351_5:
    cmp x9, #0
    cset w9, ne
    orr x9, x10, x9
    cbnz x9, .l351_10
    b .l351_1
.l351_6:
    mov x12, x9
.l351_11:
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
    b.hi .l351_11
    cmp x12, #0
    cinc w11, w11, eq
    add w11, w11, #64
.l351_8:
    cmp w11, #64
    b.lt .l351_12
    lsl x10, x9, x11
    mov x9, xzr
    b .l351_9
.l351_12:
    lsr x12, x9, #1
    mov w13, w11
    mvn w14, w11
    lsl x10, x10, x13
    lsl x9, x9, x11
    lsr x12, x12, x14
    orr x10, x10, x12
.l351_9:
    mov w12, #16
    sub w11, w12, w11
.l351_4:
    cmp x9, #0
    cset w9, ne
    orr x9, x10, x9
    cbz x9, .l351_1
    mov w12, #16510
    cmp w11, w12
    b.gt .l351_2
    mov w12, #16256
    cmp w11, w12
    b.gt .l351_13
    mov w10, #16194
    cmp w11, w10
    b.ge .l351_14
.l351_10:
    mov w9, #1
    b .l351_15
.l351_2:
    mov w9, #2139095040
    b .l351_1
.l351_13:
    mov w12, #-16256
    lsr x10, x10, #40
    add w11, w11, w12
    add x10, x10, x11, lsl #23
    sub x10, x10, #2048, lsl #12
    b .l351_16
.l351_14:
    mov w10, #-16193
    mov w12, #16257
    add w10, w11, w10
    sub w11, w12, w11
    lsl x10, x9, x10
    lsr x9, x9, x11
    cmp x10, #0
    cset w10, ne
    orr x9, x9, x10
.l351_15:
    lsr x10, x9, #40
.l351_16:
    and x9, x9, #0xffffffffff
    mov x11, #549755813888
    cmp x9, x11
    cset w9, eq
    and w9, w9, w10
    csinc w9, w9, wzr, ls
    add x9, x10, x9
.l351_1:
    lsr x8, x8, #32
    and w8, w8, #0x80000000
    orr w8, w8, w9
    fmov s0, w8
    add sp, sp, #16
    ret

__floatunditf:
    cbz x0, .l352_0
    mov w8, wzr
    mov w10, #32
    mov x9, x0
.l352_1:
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
    b.hi .l352_1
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
.l352_0:
    adrp x8, .l352_2
    ldr q0, [x8, :lo12:.l352_2]
    ret
    .section .rodata
    .balign 16
.l352_2:
    .xword 0x0000000000000000, 0x0000000000000000
    .balign 4

__floatditf:
    cmp x0, #0
    cneg x8, x0, mi
    cbz x0, .l353_0
    mov w9, wzr
    mov w11, #32
    mov x10, x8
.l353_1:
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
    b.hi .l353_1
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
.l353_0:
    adrp x8, .l353_2
    ldr q0, [x8, :lo12:.l353_2]
    ret
    .section .rodata
    .balign 16
.l353_2:
    .xword 0x0000000000000000, 0x0000000000000000
    .balign 4

__floatunsitf:
    cbz w0, .l354_0
    mov w8, w0
    mov w9, wzr
    mov w11, #32
    mov x10, x8
.l354_1:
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
    b.hi .l354_1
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
.l354_0:
    adrp x8, .l354_2
    ldr q0, [x8, :lo12:.l354_2]
    ret
    .section .rodata
    .balign 16
.l354_2:
    .xword 0x0000000000000000, 0x0000000000000000
    .balign 4

__floatsitf:
    cmp w0, #0
    cneg w8, w0, mi
    cbz w0, .l355_0
    and w10, w0, #0x80000000
    mov w9, wzr
    mov w11, #32
    lsl x0, x10, #32
    mov x10, x8
.l355_1:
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
    b.hi .l355_1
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
.l355_0:
    adrp x8, .l355_2
    ldr q0, [x8, :lo12:.l355_2]
    ret
    .section .rodata
    .balign 16
.l355_2:
    .xword 0x0000000000000000, 0x0000000000000000
    .balign 4

__fixtfsi:
    str q0, [sp, #-16]!
    ldp x10, x8, [sp]
    ubfx x11, x8, #48, #15
    cbz w11, .l356_0
    extr x9, x8, x10, #49
    orr x9, x9, #0x8000000000000000
    b .l356_1
.l356_0:
    and x9, x8, #0xffffffffffff
    orr x11, x9, x10
    cbz x11, .l356_2
    mov w11, wzr
    mov w13, #32
    cbz x9, .l356_3
    mov x12, x9
.l356_4:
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
    b.hs .l356_4
    cmp x12, #0
    cinc w11, w11, eq
    cbnz w11, .l356_5
    b .l356_6
.l356_3:
    mov x12, x10
.l356_7:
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
    b.hi .l356_7
    cmp x12, #0
    cinc w11, w11, eq
    add w11, w11, #64
.l356_5:
    cmp w11, #64
    b.lt .l356_8
    lsl x9, x10, x11
    b .l356_6
.l356_8:
    lsr x10, x10, #1
    mov w12, w11
    mvn w13, w11
    lsl x9, x9, x12
    lsr x10, x10, x13
    orr x9, x9, x10
.l356_6:
    mov w10, #16
    sub w11, w10, w11
.l356_1:
    mov w10, #16383
    cmp w11, w10
    b.ge .l356_9
.l356_2:
    mov x0, xzr
    b .l356_10
.l356_9:
    mov w10, #-16383
    add w10, w11, w10
    cmp w10, #31
    b.hs .l356_11
    mov w10, #16446
    tst x8, #0x8000000000000000
    sub w10, w10, w11
    lsr x9, x9, x10
    cneg x0, x9, ne
    b .l356_10
.l356_11:
    tst x8, #0x8000000000000000
    mov w8, #2147483647
    cinc x0, x8, ne
.l356_10:
    add sp, sp, #16
    ret

__fixtfdi:
    str q0, [sp, #-16]!
    ldp x10, x8, [sp]
    ubfx x11, x8, #48, #15
    cbz w11, .l357_0
    extr x9, x8, x10, #49
    orr x9, x9, #0x8000000000000000
    b .l357_1
.l357_0:
    and x9, x8, #0xffffffffffff
    orr x11, x9, x10
    cbz x11, .l357_2
    mov w11, wzr
    mov w13, #32
    cbz x9, .l357_3
    mov x12, x9
.l357_4:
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
    b.hs .l357_4
    cmp x12, #0
    cinc w11, w11, eq
    cbnz w11, .l357_5
    b .l357_6
.l357_3:
    mov x12, x10
.l357_7:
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
    b.hi .l357_7
    cmp x12, #0
    cinc w11, w11, eq
    add w11, w11, #64
.l357_5:
    cmp w11, #64
    b.lt .l357_8
    lsl x9, x10, x11
    b .l357_6
.l357_8:
    lsr x10, x10, #1
    mov w12, w11
    mvn w13, w11
    lsl x9, x9, x12
    lsr x10, x10, x13
    orr x9, x9, x10
.l357_6:
    mov w10, #16
    sub w11, w10, w11
.l357_1:
    mov w10, #16383
    cmp w11, w10
    b.ge .l357_9
.l357_2:
    mov x0, xzr
    b .l357_10
.l357_9:
    mov w10, #-16383
    add w10, w11, w10
    cmp w10, #63
    b.hs .l357_11
    mov w10, #16446
    tst x8, #0x8000000000000000
    sub w10, w10, w11
    lsr x9, x9, x10
    cneg x0, x9, ne
    b .l357_10
.l357_11:
    tst x8, #0x8000000000000000
    mov x8, #9223372036854775807
    cinv x0, x8, ne
.l357_10:
    add sp, sp, #16
    ret

__fixunstfsi:
    str q0, [sp, #-16]!
    ldp x10, x9, [sp]
    ubfx x11, x9, #48, #15
    cbz w11, .l358_0
    extr x8, x9, x10, #49
    orr x8, x8, #0x8000000000000000
    b .l358_1
.l358_0:
    and x8, x9, #0xffffffffffff
    orr x11, x8, x10
    cbz x11, .l358_2
    mov w11, wzr
    mov w13, #32
    cbz x8, .l358_3
    mov x12, x8
.l358_4:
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
    b.hs .l358_4
    cmp x12, #0
    cinc w11, w11, eq
    cbnz w11, .l358_5
    b .l358_6
.l358_2:
    mov w0, wzr
    b .l358_7
.l358_3:
    mov x12, x10
.l358_8:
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
    b.hi .l358_8
    cmp x12, #0
    cinc w11, w11, eq
    add w11, w11, #64
.l358_5:
    cmp w11, #64
    b.lt .l358_9
    lsl x8, x10, x11
    b .l358_6
.l358_9:
    lsr x10, x10, #1
    mov w12, w11
    mvn w13, w11
    lsl x8, x8, x12
    lsr x10, x10, x13
    orr x8, x8, x10
.l358_6:
    mov w10, #16
    sub w11, w10, w11
.l358_1:
    mov w0, wzr
    tbnz x9, #63, .l358_7
    mov w9, #16383
    cmp w11, w9
    b.lt .l358_7
    mov w9, #-16383
    add w9, w11, w9
    cmp w9, #31
    b.hi .l358_10
    mov w9, #16446
    sub w9, w9, w11
    lsr x0, x8, x9
    b .l358_7
.l358_10:
    mov w0, #-1
.l358_7:
    add sp, sp, #16
    ret

__fixunstfdi:
    str q0, [sp, #-16]!
    ldp x10, x9, [sp]
    ubfx x11, x9, #48, #15
    cbz w11, .l359_0
    extr x8, x9, x10, #49
    orr x8, x8, #0x8000000000000000
    b .l359_1
.l359_0:
    and x8, x9, #0xffffffffffff
    orr x11, x8, x10
    cbz x11, .l359_2
    mov w11, wzr
    mov w13, #32
    cbz x8, .l359_3
    mov x12, x8
.l359_4:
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
    b.hs .l359_4
    cmp x12, #0
    cinc w11, w11, eq
    cbnz w11, .l359_5
    b .l359_6
.l359_2:
    mov x0, xzr
    b .l359_7
.l359_3:
    mov x12, x10
.l359_8:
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
    b.hi .l359_8
    cmp x12, #0
    cinc w11, w11, eq
    add w11, w11, #64
.l359_5:
    cmp w11, #64
    b.lt .l359_9
    lsl x8, x10, x11
    b .l359_6
.l359_9:
    lsr x10, x10, #1
    mov w12, w11
    mvn w13, w11
    lsl x8, x8, x12
    lsr x10, x10, x13
    orr x8, x8, x10
.l359_6:
    mov w10, #16
    sub w11, w10, w11
.l359_1:
    mov x0, xzr
    tbnz x9, #63, .l359_7
    mov w9, #16383
    cmp w11, w9
    b.lt .l359_7
    mov w9, #-16383
    add w9, w11, w9
    cmp w9, #63
    b.hi .l359_10
    mov w9, #16446
    sub w9, w9, w11
    lsr x0, x8, x9
    b .l359_7
.l359_10:
    mov x0, #-1
.l359_7:
    add sp, sp, #16
    ret

__floatuntitf:
    orr x8, x1, x0
    cbz x8, .l360_0
    mov x2, x1
    mov x3, x0
    mov w8, wzr
    mov w10, #32
    cbz x1, .l360_1
    mov x9, x2
.l360_2:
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
    b.hs .l360_2
    cmp x9, #0
    cinc w8, w8, eq
    cbnz w8, .l360_3
    mov w1, #16510
    b .l360_4
.l360_0:
    adrp x8, .l360_5
    ldr q0, [x8, :lo12:.l360_5]
    ret
.l360_1:
    mov x9, x3
.l360_6:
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
    b.hi .l360_6
    cmp x9, #0
    cinc w8, w8, eq
    add w8, w8, #64
.l360_3:
    mov w9, #16510
    cmp w8, #64
    sub w1, w9, w8
    b.lt .l360_7
    lsl x2, x3, x8
    mov x3, xzr
    b .l360_4
.l360_7:
    lsr x9, x3, #1
    mov w10, w8
    mvn w11, w8
    lsl x10, x2, x10
    lsl x3, x3, x8
    lsr x9, x9, x11
    orr x2, x10, x9
.l360_4:
    mov x0, xzr
    b __lasm_quad_pack
    .section .rodata
    .balign 16
.l360_5:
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
    cbz x8, .l361_0
    mov w8, wzr
    mov w10, #32
    cbz x2, .l361_1
    mov x9, x2
.l361_2:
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
    b.hs .l361_2
    cmp x9, #0
    cinc w8, w8, eq
    cbnz w8, .l361_3
    mov w1, #16510
    b __lasm_quad_pack
.l361_0:
    stp xzr, x0, [sp, #-16]!
    ldr q0, [sp], #16
    ret
.l361_1:
    mov x9, x3
.l361_4:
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
    b.hi .l361_4
    cmp x9, #0
    cinc w8, w8, eq
    add w8, w8, #64
.l361_3:
    mov w9, #16510
    cmp w8, #64
    sub w1, w9, w8
    b.lt .l361_5
    lsl x2, x3, x8
    mov x3, xzr
    b __lasm_quad_pack
.l361_5:
    lsr x9, x3, #1
    mov w10, w8
    mvn w11, w8
    lsl x10, x2, x10
    lsl x3, x3, x8
    lsr x9, x9, x11
    orr x2, x10, x9
    b __lasm_quad_pack

__fixtfti:
    str q0, [sp, #-16]!
    ldp x9, x8, [sp]
    ubfx x11, x8, #48, #15
    cbz w11, .l362_0
    extr x10, x8, x9, #49
    lsl x9, x9, #15
    orr x10, x10, #0x8000000000000000
    b .l362_1
.l362_0:
    and x10, x8, #0xffffffffffff
    orr x11, x10, x9
    cbz x11, .l362_2
    mov w11, wzr
    mov w13, #32
    cbz x10, .l362_3
    mov x12, x10
.l362_4:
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
    b.hs .l362_4
    cmp x12, #0
    cinc w11, w11, eq
    cbnz w11, .l362_5
    b .l362_6
.l362_3:
    mov x12, x9
.l362_7:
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
    b.hi .l362_7
    cmp x12, #0
    cinc w11, w11, eq
    add w11, w11, #64
.l362_5:
    cmp w11, #64
    b.lt .l362_8
    lsl x10, x9, x11
    mov x9, xzr
    b .l362_6
.l362_8:
    lsr x12, x9, #1
    mov w13, w11
    mvn w14, w11
    lsl x10, x10, x13
    lsl x9, x9, x11
    lsr x12, x12, x14
    orr x10, x10, x12
.l362_6:
    mov w12, #16
    sub w11, w12, w11
.l362_1:
    mov w12, #16383
    cmp w11, w12
    b.ge .l362_9
.l362_2:
    mov x0, xzr
    mov x1, xzr
    b .l362_10
.l362_9:
    mov w12, #-16383
    add w12, w11, w12
    cmp w12, #127
    b.hs .l362_11
    mov w12, #16510
    sub w11, w12, w11
    lsl x12, x10, #1
    mvn w13, w11
    lsr x9, x9, x11
    lsr x10, x10, x11
    lsl x12, x12, x13
    tst x11, #0x40
    orr x9, x12, x9
    csel x9, x10, x9, ne
    csel x10, xzr, x10, ne
    negs x11, x9
    ngc x12, x10
    tst x8, #0x8000000000000000
    csel x0, x9, x11, eq
    csel x1, x10, x12, eq
    b .l362_10
.l362_11:
    tst x8, #0x8000000000000000
    mov x8, #9223372036854775807
    cinv x1, x8, ne
    csetm x0, eq
.l362_10:
    add sp, sp, #16
    ret

__fixunstfti:
    str q0, [sp, #-16]!
    ldp x8, x10, [sp]
    ubfx x11, x10, #48, #15
    cbz w11, .l363_0
    extr x9, x10, x8, #49
    lsl x8, x8, #15
    orr x9, x9, #0x8000000000000000
    b .l363_1
.l363_0:
    and x9, x10, #0xffffffffffff
    orr x11, x9, x8
    cbz x11, .l363_2
    mov w11, wzr
    mov w13, #32
    cbz x9, .l363_3
    mov x12, x9
.l363_4:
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
    b.hs .l363_4
    cmp x12, #0
    cinc w11, w11, eq
    cbnz w11, .l363_5
    b .l363_6
.l363_2:
    mov x0, xzr
    mov x1, xzr
    b .l363_7
.l363_3:
    mov x12, x8
.l363_8:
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
    b.hi .l363_8
    cmp x12, #0
    cinc w11, w11, eq
    add w11, w11, #64
.l363_5:
    cmp w11, #64
    b.lt .l363_9
    lsl x9, x8, x11
    mov x8, xzr
    b .l363_6
.l363_9:
    lsr x12, x8, #1
    mov w13, w11
    mvn w14, w11
    lsl x9, x9, x13
    lsl x8, x8, x11
    lsr x12, x12, x14
    orr x9, x9, x12
.l363_6:
    mov w12, #16
    sub w11, w12, w11
.l363_1:
    mov x0, xzr
    tbnz x10, #63, .l363_10
    mov w10, #16383
    mov x1, x0
    cmp w11, w10
    b.lt .l363_7
    mov w10, #-16383
    add w10, w11, w10
    cmp w10, #127
    b.hi .l363_11
    mov w10, #16510
    sub w10, w10, w11
    lsl x11, x9, #1
    mvn w12, w10
    lsr x8, x8, x10
    lsr x9, x9, x10
    lsl x11, x11, x12
    tst x10, #0x40
    csel x1, xzr, x9, ne
    orr x8, x11, x8
    csel x0, x9, x8, ne
    b .l363_7
.l363_10:
    mov x1, x0
    b .l363_7
.l363_11:
    mov x0, #-1
    mov x1, #-1
.l363_7:
    add sp, sp, #16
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
    sub sp, sp, #64
    str q0, [sp, #48]
    mov x10, #9223090561878065152
    ldp x9, x8, [sp, #48]
    bics xzr, x10, x8
    b.ne .l366_0
    and x11, x8, #0x7fffffffffffffff
    cmp x9, #0
    cset w12, ne
    cmp x11, x10
    csel w10, wzr, w12, ne
    b.hi .l366_1
    cbz w10, .l366_2
.l366_1:
    orr x8, x8, #0x800000000000
    stp x9, x8, [sp]
    ldr q0, [sp]
    b .l366_2
.l366_0:
    ubfx x10, x8, #48, #15
    mov w11, #16494
    cmp w10, w11
    b.hi .l366_2
    mov w11, #16382
    cmp w10, w11
    b.hi .l366_3
    and x8, x8, #0x8000000000000000
    stp xzr, x8, [sp, #16]
    ldr q0, [sp, #16]
    b .l366_2
.l366_3:
    mov w11, #16431
    mov w12, #16495
    mov x13, #-1
    lsr w14, w10, #4
    sub w11, w11, w10
    sub w10, w12, w10
    lsl x11, x13, x11
    lsl x10, x13, x10
    cmp w14, #1027
    csinv x11, x11, xzr, lo
    csel x10, xzr, x10, lo
    and x8, x11, x8
    and x9, x10, x9
    stp x9, x8, [sp, #32]
    ldr q0, [sp, #32]
.l366_2:
    add sp, sp, #64
    ret

ceill:
    sub sp, sp, #64
    str q0, [sp, #48]
    mov x10, #9223090561878065152
    ldp x9, x8, [sp, #48]
    bics xzr, x10, x8
    b.ne .l367_0
    and x11, x8, #0x7fffffffffffffff
    cmp x9, #0
    cset w12, ne
    cmp x11, x10
    csel w10, wzr, w12, ne
    b.hi .l367_1
    cbz w10, .l367_2
.l367_1:
    orr x8, x8, #0x800000000000
    stp x9, x8, [sp]
    ldr q0, [sp]
    b .l367_2
.l367_0:
    ubfx x11, x8, #48, #15
    mov w10, #16494
    cmp w11, w10
    b.hi .l367_2
    mov w10, #16382
    cmp w11, w10
    and x10, x8, #0x8000000000000000
    b.hi .l367_3
    orr x8, x9, x8, lsl #1
    cmp x10, #0
    mov x9, #4611404543450677248
    csel x9, x9, xzr, eq
    cmp x8, #0
    csel x8, xzr, x9, eq
    orr x8, x8, x10
    stp xzr, x8, [sp, #16]
    ldr q0, [sp, #16]
    b .l367_2
.l367_3:
    mov w13, #16495
    mov w12, #16431
    mov w14, #1
    sub w13, w13, w11
    lsr w15, w11, #4
    sub w11, w12, w11
    lsl x12, x14, x13
    mov x13, #-1
    cmp w15, #1027
    lsl x11, x13, x11
    csel x12, xzr, x12, lo
    csinv x11, xzr, x11, hs
    sub x13, x12, #1
    cmp x10, #0
    csel x10, x13, xzr, eq
    csel x13, x11, xzr, eq
    adds x9, x10, x9
    neg x10, x12
    adc x8, x13, x8
    and x9, x9, x10
    bic x8, x8, x11
    stp x9, x8, [sp, #32]
    ldr q0, [sp, #32]
.l367_2:
    add sp, sp, #64
    ret

floorl:
    sub sp, sp, #64
    str q0, [sp, #48]
    mov x10, #9223090561878065152
    ldp x9, x8, [sp, #48]
    bics xzr, x10, x8
    b.ne .l368_0
    and x11, x8, #0x7fffffffffffffff
    cmp x9, #0
    cset w12, ne
    cmp x11, x10
    csel w10, wzr, w12, ne
    b.hi .l368_1
    cbz w10, .l368_2
.l368_1:
    orr x8, x8, #0x800000000000
    stp x9, x8, [sp]
    ldr q0, [sp]
    b .l368_2
.l368_0:
    ubfx x11, x8, #48, #15
    mov w10, #16494
    cmp w11, w10
    b.hi .l368_2
    mov w10, #16382
    cmp w11, w10
    and x10, x8, #0x8000000000000000
    b.hi .l368_3
    orr x9, x9, x8, lsl #1
    asr x8, x8, #63
    and x8, x8, #0x3fff000000000000
    cmp x9, #0
    csel x8, xzr, x8, eq
    orr x8, x8, x10
    stp xzr, x8, [sp, #16]
    ldr q0, [sp, #16]
    b .l368_2
.l368_3:
    mov w13, #16495
    mov w12, #16431
    mov w14, #1
    sub w13, w13, w11
    lsr w15, w11, #4
    sub w11, w12, w11
    lsl x12, x14, x13
    mov x13, #-1
    cmp w15, #1027
    lsl x11, x13, x11
    csel x12, xzr, x12, lo
    csinv x11, xzr, x11, hs
    sub x13, x12, #1
    cmp x10, #0
    csel x10, xzr, x13, eq
    csel x13, xzr, x11, eq
    adds x9, x10, x9
    neg x10, x12
    adc x8, x13, x8
    and x9, x9, x10
    bic x8, x8, x11
    stp x9, x8, [sp, #32]
    ldr q0, [sp, #32]
.l368_2:
    add sp, sp, #64
    ret

roundl:
    sub sp, sp, #64
    str q0, [sp, #48]
    mov x10, #9223090561878065152
    ldp x9, x8, [sp, #48]
    bics xzr, x10, x8
    b.ne .l369_0
    and x11, x8, #0x7fffffffffffffff
    cmp x9, #0
    cset w12, ne
    cmp x11, x10
    csel w10, wzr, w12, ne
    b.hi .l369_1
    cbz w10, .l369_2
.l369_1:
    orr x8, x8, #0x800000000000
    stp x9, x8, [sp]
    ldr q0, [sp]
    b .l369_2
.l369_0:
    ubfx x13, x8, #48, #15
    mov w10, #16494
    cmp w13, w10
    b.hi .l369_2
    mov w10, #16382
    cmp w13, w10
    b.hi .l369_3
    orr x9, x9, x8, lsl #1
    mov x10, #4611404543450677248
    and x8, x8, #0x8000000000000000
    csel x10, x10, xzr, eq
    cmp x9, #0
    csel x9, xzr, x10, eq
    orr x8, x9, x8
    stp xzr, x8, [sp, #16]
    ldr q0, [sp, #16]
    b .l369_2
.l369_3:
    mov w10, #16495
    mov x12, #-1
    mov w14, #16431
    sub w11, w10, w13
    lsr w10, w13, #4
    sub w15, w14, w13
    lsl x11, x12, x11
    mov w14, #16494
    lsl x12, x12, x15
    cmp w10, #1027
    csel x11, xzr, x11, lo
    cmp w13, w14
    b.ne .l369_4
    mov x13, xzr
    mov w14, #1
    b .l369_5
.l369_4:
    mov w15, #16430
    cmp w13, w15
    b.hi .l369_6
    sub w13, w15, w13
    mov w14, #1
    lsl x13, x14, x13
    mov x14, xzr
    b .l369_5
.l369_6:
    sub w13, w14, w13
    mov w14, #1
    lsl x14, x14, x13
    mov x13, xzr
.l369_5:
    adds x9, x14, x9
    adc x8, x13, x8
    cmp w10, #1027
    and x9, x9, x11
    csinv x10, x12, xzr, lo
    and x8, x8, x10
    stp x9, x8, [sp, #32]
    ldr q0, [sp, #32]
.l369_2:
    add sp, sp, #64
    ret

sqrtl:
    sub sp, sp, #32
    str q0, [sp, #16]
    mov x10, #9223090561878065152
    ldp x8, x9, [sp, #16]
    and x11, x9, #0x7fffffffffffffff
    cmp x8, #0
    cset w12, ne
    cmp x11, x10
    csel w11, wzr, w12, ne
    ccmp w11, #0, #0, ls
    b.eq .l370_0
    orr x9, x9, #0x800000000000
    stp x8, x9, [sp]
    ldr q0, [sp]
.l370_1:
    add sp, sp, #32
    ret
.l370_0:
    cmp x9, x10
    b.eq .l370_1
    orr x10, x8, x9, lsl #1
    cbz x10, .l370_1
    tbnz x9, #63, .l370_2
    lsr x10, x9, #48
    cbz w10, .l370_3
    extr x9, x9, x8, #49
    lsl x8, x8, #15
    orr x9, x9, #0x8000000000000000
    b .l370_4
.l370_2:
    adrp x8, .l370_5
    ldr q0, [x8, :lo12:.l370_5]
    b .l370_1
.l370_3:
    and x9, x9, #0xffffffffffff
    orr x10, x9, x8
    cbz x10, .l370_6
    mov w10, wzr
    mov w12, #32
    cbz x9, .l370_7
    mov x11, x9
.l370_8:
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
    b.hs .l370_8
    cmp x11, #0
    cinc w10, w10, eq
    cbnz w10, .l370_9
    b .l370_10
.l370_6:
    mov w10, #-16383
    b .l370_11
.l370_7:
    mov x11, x8
.l370_12:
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
    b.hi .l370_12
    cmp x11, #0
    cinc w10, w10, eq
    add w10, w10, #64
.l370_9:
    cmp w10, #64
    b.lt .l370_13
    lsl x9, x8, x10
    mov x8, xzr
    b .l370_10
.l370_13:
    lsr x11, x8, #1
    mov w12, w10
    mvn w13, w10
    lsl x9, x9, x12
    lsl x8, x8, x10
    lsr x11, x11, x13
    orr x9, x9, x11
.l370_10:
    mov w11, #16
    sub w10, w11, w10
.l370_4:
    mov w11, #-16383
    add w10, w10, w11
    tbnz w10, #0, .l370_11
    mov w11, #1
    lsl x12, x9, #1
    bic w11, w11, w10
    neg w13, w11
    mvn w14, w11
    lsr x9, x9, x11
    lsl x13, x8, x13
    lsr x8, x8, x11
    lsl x12, x12, x14
    cmp x13, #0
    orr x8, x12, x8
    cset w11, ne
    orr x8, x8, x11
.l370_11:
    mov x11, xzr
    mov x12, xzr
    mov x14, xzr
    mov x15, xzr
    mov w13, #115
.l370_14:
    extr x16, x15, x9, #62
    extr x14, x14, x15, #62
    extr x15, x11, x12, #62
    lsl x17, x12, #2
    extr x11, x11, x12, #63
    extr x9, x9, x8, #62
    cmp x16, x12, lsl #2
    lsl x12, x12, #1
    lsl x8, x8, #2
    cset w18, ls
    subs x15, x14, x15
    cset w0, lo
    csel w18, w18, w0, eq
    cmp x16, x17
    mvn x17, x17
    cset w0, ls
    add x17, x16, x17
    tst w18, #0x1
    sub x18, x15, x0
    orr x0, x12, #0x1
    csel x15, x16, x17, ne
    csel x14, x14, x18, ne
    csel x12, x12, x0, ne
    subs w13, w13, #1
    b.ne .l370_14
    orr x8, x14, x15
    mov w9, #16383
    extr x2, x11, x12, #51
    cmp x8, #0
    add w1, w9, w10, asr #1
    mov x0, xzr
    cset w8, ne
    orr x3, x8, x12, lsl #13
    add sp, sp, #32
    b __lasm_quad_pack
    .section .rodata
    .balign 16
.l370_5:
    .xword 0x0000000000000000, 0x7fff800000000000
    .balign 4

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
