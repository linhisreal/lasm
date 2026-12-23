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

__lasm_variable:
    adrp x9, environ
    ldr x8, [x9, :lo12:environ]
    cbnz x8, .l101_0
    adrp x8, __lasm_no_variables
    add x8, x8, :lo12:__lasm_no_variables
    str x8, [x9, :lo12:environ]
.l101_0:
    ldr x9, [x8]
    cbz x9, .l101_1
.l101_2:
    mov x10, xzr
    cbz x1, .l101_3
.l101_4:
    ldrb w11, [x9, x10]
    ldrb w12, [x0, x10]
    cmp w11, w12
    b.ne .l101_3
    add x10, x10, #1
    cmp x1, x10
    b.ne .l101_4
    b .l101_5
.l101_3:
    cmp x10, x1
    b.ne .l101_6
.l101_5:
    ldrb w9, [x9, x1]
    cmp w9, #61
    b.eq .l101_1
.l101_6:
    ldr x9, [x8, #8]!
    cbnz x9, .l101_2
.l101_1:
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
    cbz x0, .l104_0
.l104_1:
    ldrb w8, [x19, x1]
    cbz w8, .l104_0
    cmp w8, #61
    b.eq .l104_0
    add x1, x1, #1
    b .l104_1
.l104_0:
    mov x0, x19
    bl __lasm_variable
    ldr x9, [x0]
    mov x8, x0
    cbz x9, .l104_2
    mov w0, wzr
    str x19, [x8]
    b .l104_3
.l104_2:
    adrp x22, environ
    ldr x9, [x22, :lo12:environ]
    sub x20, x8, x9
    add x0, x20, #16
    bl malloc
    cbz x0, .l104_4
    ldr x1, [x22, :lo12:environ]
    mov x2, x20
    mov x21, x0
    bl memcpy
    mov w0, wzr
    add x8, x21, x20
    stp x19, xzr, [x8]
    str x21, [x22, :lo12:environ]
    b .l104_3
.l104_4:
    adrp x8, __lasm_errno
    mov w9, #12
    mov w0, #-1
    str w9, [x8, :lo12:__lasm_errno]
.l104_3:
    ldp x20, x19, [sp, #32]
    ldp x22, x21, [sp, #16]
    ldr x30, [sp], #48
    ret

setenv:
    stp x30, x23, [sp, #-48]!
    stp x20, x19, [sp, #32]
    mov x19, x1
    stp x22, x21, [sp, #16]
    cbz x0, .l105_0
    mov w23, w2
    mov x20, x0
    mov x21, xzr
.l105_1:
    ldrb w8, [x20, x21]
    cbz w8, .l105_2
    cmp w8, #61
    b.eq .l105_2
    add x21, x21, #1
    b .l105_1
.l105_2:
    mov x0, x19
    bl strlen
    cbz x21, .l105_3
    ldrb w8, [x20, x21]
    cbnz w8, .l105_3
    mov x22, x0
    cbz w23, .l105_4
.l105_5:
    add x8, x22, x21
    add x0, x8, #2
    bl malloc
    cbz x0, .l105_6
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
.l105_0:
    mov x0, x19
    bl strlen
.l105_3:
    adrp x8, __lasm_errno
    mov w9, #22
.l105_7:
    str w9, [x8, :lo12:__lasm_errno]
    mov w0, #-1
.l105_8:
    ldp x20, x19, [sp, #32]
    ldp x22, x21, [sp, #16]
    ldp x30, x23, [sp], #48
    ret
.l105_4:
    mov x0, x20
    mov x1, x21
    bl __lasm_variable
    ldr x8, [x0]
    cbz x8, .l105_5
    mov w0, wzr
    b .l105_8
.l105_6:
    adrp x8, __lasm_errno
    mov w9, #12
    b .l105_7

unsetenv:
    cbz x0, .l106_0
    mov x1, xzr
.l106_1:
    ldrb w8, [x0, x1]
    cbz w8, .l106_2
    cmp w8, #61
    b.eq .l106_2
    add x1, x1, #1
    b .l106_1
.l106_2:
    cbz x1, .l106_0
    ldrb w8, [x0, x1]
    cbz w8, .l106_3
.l106_0:
    adrp x8, __lasm_errno
    mov w9, #22
    mov w0, #-1
    str w9, [x8, :lo12:__lasm_errno]
    ret
.l106_3:
    str x30, [sp, #-16]!
    bl __lasm_variable
    ldr x8, [x0]
    cbz x8, .l106_4
    add x8, x0, #8
.l106_5:
    ldr x9, [x8]
    stur x9, [x8, #-8]
    add x8, x8, #8
    cbnz x9, .l106_5
.l106_4:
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
    cbz x12, .l110_0
    mov x10, x0
    mov x11, xzr
.l110_1:
    mov x0, x3
    sub x2, x12, x11
    add x1, x10, x11
    mov w8, #64
    svc #0
    cmp x0, #0
    b.le .l110_2
    add x11, x0, x11
    cmp x11, x12
    b.lo .l110_1
    b .l110_3
.l110_0:
    mov x11, xzr
    b .l110_3
.l110_2:
    cmp x3, #63
    b.hi .l110_3
    mov w8, #1
    adrp x10, __lasm_unwritten
    lsl x8, x8, x3
    ldr x12, [x10, :lo12:__lasm_unwritten]
    orr x8, x12, x8
    str x8, [x10, :lo12:__lasm_unwritten]
.l110_3:
    cbz x9, .l110_4
    udiv x0, x11, x9
    ret
.l110_4:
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
    b.hi .l112_0
    cmp x0, #0
    b.gt .l112_0
    mov w8, #1
    adrp x10, __lasm_unwritten
    lsl x8, x8, x9
    ldr x9, [x10, :lo12:__lasm_unwritten]
    orr x8, x9, x8
    str x8, [x10, :lo12:__lasm_unwritten]
.l112_0:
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
    b.gt .l113_0
    adrp x8, __lasm_unwritten
    ldr x9, [x8, :lo12:__lasm_unwritten]
    orr x9, x9, #0x2
    str x9, [x8, :lo12:__lasm_unwritten]
.l113_0:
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
    cbz x0, .l114_0
.l114_1:
    mov x0, x19
    sub x2, x9, x10
    add x1, x20, x10
    mov w8, #64
    svc #0
    cmp x0, #0
    b.le .l114_2
    add x10, x0, x10
    cmp x10, x9
    b.lo .l114_1
    b .l114_0
.l114_2:
    cmp x19, #63
    b.hi .l114_0
    mov w8, #1
    adrp x11, __lasm_unwritten
    lsl x8, x8, x19
    ldr x12, [x11, :lo12:__lasm_unwritten]
    orr x8, x12, x8
    str x8, [x11, :lo12:__lasm_unwritten]
.l114_0:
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
    cbz x3, .l116_0
    mov x0, x20
    mov x2, x19
    mov x1, x9
    ldp x20, x19, [sp, #16]
    ldr x30, [sp], #32
    br x3
.l116_0:
    ldr x8, [x20, #24]
    ldr x0, [x20, #8]
    add x8, x8, x19
    str x8, [x20, #24]
    cbz x0, .l116_1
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
    b .l116_2
.l116_1:
    ldr x11, [x20, #32]
    add x8, x11, x19
    cmp x8, #257
    b.lo .l116_3
    cbz x11, .l116_4
    mov x12, x20
    mov x13, xzr
    ldr x10, [x12], #52
.l116_5:
    mov x0, x10
    sub x2, x11, x13
    add x1, x12, x13
    mov w8, #64
    svc #0
    cmp x0, #0
    b.le .l116_6
    add x13, x0, x13
    cmp x13, x11
    b.lo .l116_5
    b .l116_4
.l116_6:
    cmp x10, #63
    b.hi .l116_4
    mov w8, #1
    adrp x11, __lasm_unwritten
    lsl x8, x8, x10
    ldr x10, [x11, :lo12:__lasm_unwritten]
    orr x8, x10, x8
    str x8, [x11, :lo12:__lasm_unwritten]
.l116_4:
    mov x11, xzr
    str xzr, [x20, #32]
.l116_3:
    cmp x19, #257
    b.lo .l116_7
    ldr x10, [x20]
    mov x11, xzr
.l116_8:
    mov x0, x10
    sub x2, x19, x11
    add x1, x9, x11
    mov w8, #64
    svc #0
    cmp x0, #0
    b.le .l116_9
    add x11, x0, x11
    cmp x11, x19
    b.lo .l116_8
    b .l116_2
.l116_7:
    add x8, x20, x11
    mov x1, x9
    mov x2, x19
    add x0, x8, #52
    bl memcpy
    ldr x8, [x20, #32]
    add x8, x8, x19
    str x8, [x20, #32]
    b .l116_2
.l116_9:
    cmp x10, #63
    b.hi .l116_2
    mov w8, #1
    adrp x9, __lasm_unwritten
    lsl x8, x8, x10
    ldr x10, [x9, :lo12:__lasm_unwritten]
    orr x8, x10, x8
    str x8, [x9, :lo12:__lasm_unwritten]
.l116_2:
    ldp x20, x19, [sp, #16]
    ldr x30, [sp], #32
    ret

__lasm_repeat:
    str x30, [sp, #-32]!
    cmp x2, #1
    stp x20, x19, [sp, #16]
    strb w1, [sp, #12]
    b.lt .l117_0
    mov x19, x0
    add x20, x2, #1
.l117_1:
    add x1, sp, #12
    mov x0, x19
    mov w2, #1
    bl __lasm_put
    sub x20, x20, #1
    cmp x20, #1
    b.hi .l117_1
.l117_0:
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
    adrp x1, .l118_0
    add x1, x1, :lo12:.l118_0
    add x0, sp, #8
    mov w2, #1
    bl __lasm_put
    ldr x10, [sp, #40]
    cbz x10, .l118_1
    ldr x9, [sp, #8]
    mov x11, xzr
    add x12, x19, #52
.l118_2:
    mov x0, x9
    sub x2, x10, x11
    add x1, x12, x11
    mov w8, #64
    svc #0
    cmp x0, #0
    b.le .l118_3
    add x11, x0, x11
    cmp x11, x10
    b.lo .l118_2
    b .l118_1
.l118_3:
    cmp x9, #63
    b.hi .l118_1
    mov w8, #1
    adrp x10, __lasm_unwritten
    lsl x8, x8, x9
    ldr x9, [x10, :lo12:__lasm_unwritten]
    orr x8, x9, x8
    str x8, [x10, :lo12:__lasm_unwritten]
.l118_1:
    ldp x30, x19, [sp, #336]
    ldr w0, [sp, #32]
    ldr x29, [sp, #320]
    add sp, sp, #352
    ret
    .section .rodata
.l118_0:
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
    cbz x9, .l119_0
    cmp x19, #1
    b.lt .l119_0
    mov x8, x20
    mov x9, x19
.l119_1:
    ldrb w10, [x8], #1
    and w10, w10, #0xc0
    cmp w10, #128
    cinc x24, x24, eq
    subs x9, x9, #1
    b.ne .l119_1
.l119_0:
    mov x0, x21
    tbnz w26, #0, .l119_2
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
.l119_2:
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
    cbz w9, .l121_0
    adrp x22, .l121_1
    add x22, x22, :lo12:.l121_1
    b .l121_2
.l121_0:
    tbnz w20, #1, .l121_3
    adrp x9, .l121_4
    add x9, x9, :lo12:.l121_4
    tst w20, #0x4
    adrp x10, .l121_5
    add x10, x10, :lo12:.l121_5
    csel x22, x10, x9, eq
    b .l121_2
.l121_3:
    adrp x22, .l121_6
    add x22, x22, :lo12:.l121_6
.l121_2:
    ldr w9, [x8, #24]
    cbz w9, .l121_7
    adrp x8, .l121_8
    add x8, x8, :lo12:.l121_8
    adrp x10, .l121_9
    add x10, x10, :lo12:.l121_9
    adrp x11, .l121_10
    add x11, x11, :lo12:.l121_10
    cmp w9, #1
    adrp x9, .l121_11
    add x9, x9, :lo12:.l121_11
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
.l121_7:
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
    b.ne .l121_12
    cmp x25, #1
    csinc x9, x25, xzr, hi
    cmp w23, w9
    b.le .l121_13
    tbnz w9, #31, .l121_14
    add x10, sp, #28
    add x11, x10, w9, uxtw
    ldrb w10, [x11]
    cmp w10, #53
    cset w10, hi
    b.ne .l121_15
    cbz w9, .l121_16
    ldurb w10, [x11, #-1]
    and w10, w10, #0x1
    b .l121_17
.l121_12:
    ldr w9, [sp, #16]
    cmp w24, #101
    b.eq .l121_18
    cmp w8, #48
    b.ne .l121_18
    mov x24, xzr
    mov w26, w9
    b .l121_19
.l121_18:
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
    b.le .l121_20
    tbnz w11, #31, .l121_21
    add x12, sp, #28
    add x13, x12, w11, uxtw
    ldrb w12, [x13]
    cmp w12, #53
    cset w12, hi
    b.ne .l121_22
    cbz w11, .l121_23
    ldurb w12, [x13, #-1]
    and w12, w12, #0x1
    b .l121_24
.l121_20:
    mov w11, w23
    b .l121_25
.l121_14:
    mov w10, #48
    mov w23, wzr
    strb w10, [sp, #28]
    b .l121_13
.l121_21:
    mov w12, #48
    mov w11, wzr
    strb w12, [sp, #28]
    b .l121_25
.l121_16:
    mov w10, wzr
.l121_17:
    add w11, w9, #1
    cmp w11, w23
    b.ge .l121_15
    cbnz w10, .l121_15
    add x10, sp, #28
    add x10, x10, w11, uxtw
    add w11, w9, #2
.l121_26:
    ldrb w12, [x10], #1
    cmp w23, w11
    b.le .l121_27
    cmp w12, #48
    add w11, w11, #1
    b.eq .l121_26
.l121_27:
    cmp w12, #48
    cset w10, ne
.l121_15:
    mov w23, w9
    cbz w10, .l121_13
    cbz w9, .l121_28
    and x10, x9, #0xffffffff
    add x11, sp, #28
    mov w12, #48
    sub x10, x10, #1
.l121_29:
    ldrb w13, [x11, x10]
    cmp w13, #57
    b.ne .l121_30
    sub x14, x10, #1
    mov w13, w10
    strb w12, [x11, x10]
    mov x10, x14
    cbnz w13, .l121_29
    mov w10, #49
    strb w10, [sp, #28]
    cbz w9, .l121_31
    cmp w9, #1
    add x11, sp, #28
    mov w12, #48
    csinc w10, w9, wzr, gt
    orr x11, x11, #0x1
.l121_32:
    subs x10, x10, #1
    strb w12, [x11], #1
    b.ne .l121_32
    b .l121_31
.l121_28:
    mov w10, #49
    strb w10, [sp, #28]
.l121_31:
    ldr w10, [sp, #16]
    add w23, w9, #1
    add w10, w10, #1
    str w10, [sp, #16]
    b .l121_13
.l121_30:
    add x11, sp, #28
    add w12, w13, #1
    mov w23, w9
    strb w12, [x11, x10]
.l121_13:
    cmp x9, w23, sxtw
    csel w23, w9, w23, lt
    tbnz w20, #3, .l121_33
    cmp w23, #2
    b.lt .l121_33
    add x10, sp, #28
    sub x10, x10, #1
.l121_34:
    ldrb w11, [x10, x23]
    cmp w11, #48
    b.ne .l121_33
    sub x23, x23, #1
    add x11, x23, #1
    cmp x11, #2
    b.hi .l121_34
    mov w23, #1
.l121_33:
    mov w10, w23
    ldr w26, [sp, #16]
    tst w20, #0x8
    sxtw x10, w10
    csel x10, x10, x9, eq
    cmn w26, #3
    b.lt .l121_35
    sxtw x11, w26
    cmp x9, x11
    b.ge .l121_36
.l121_35:
    sub x25, x10, #1
    b .l121_37
.l121_36:
    subs x8, x10, x11
    mov x24, xzr
    csel x25, x8, xzr, gt
    b .l121_19
.l121_23:
    mov w12, wzr
.l121_24:
    add w13, w11, #1
    cmp w13, w23
    b.ge .l121_22
    cbnz w12, .l121_22
    add x12, sp, #28
    add x12, x12, w13, uxtw
    add w13, w11, #2
.l121_38:
    ldrb w14, [x12], #1
    cmp w23, w13
    b.le .l121_39
    cmp w14, #48
    add w13, w13, #1
    b.eq .l121_38
.l121_39:
    cmp w14, #48
    cset w12, ne
.l121_22:
    cbz w12, .l121_25
    cbz w11, .l121_40
    and x12, x11, #0xffffffff
    add x13, sp, #28
    mov w14, #48
    sub x12, x12, #1
.l121_41:
    ldrb w15, [x13, x12]
    cmp w15, #57
    b.ne .l121_42
    sub x16, x12, #1
    mov w15, w12
    strb w14, [x13, x12]
    mov x12, x16
    cbnz w15, .l121_41
    mov w12, #49
    strb w12, [sp, #28]
    cbz w11, .l121_43
    cmp w11, #1
    add x13, sp, #28
    mov w14, #48
    csinc w12, w11, wzr, gt
    orr x13, x13, #0x1
.l121_44:
    subs x12, x12, #1
    strb w14, [x13], #1
    b.ne .l121_44
    b .l121_43
.l121_40:
    mov w12, #49
    strb w12, [sp, #28]
.l121_43:
    add w9, w9, #1
    add w11, w11, #1
    b .l121_25
.l121_42:
    add x13, sp, #28
    add w14, w15, #1
    strb w14, [x13, x12]
.l121_25:
    cmp w24, #101
    b.ne .l121_45
    cmp x10, w11, sxtw
    mov w26, w9
    csel w23, w10, w11, lt
.l121_37:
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
.l121_46:
    mov w13, w8
    umull x8, w8, w10
    mov x15, x9
    add x9, x9, #1
    lsr x8, x8, #35
    msub w14, w8, w11, w13
    orr w14, w14, #0x30
    strb w14, [x12, x15]
    cbz x15, .l121_46
    sub w13, w13, #10
    cmn w13, #19
    b.lo .l121_46
    add x8, sp, #20
    mov x11, xzr
    add x10, sp, #10
    orr x8, x8, #0x2
.l121_47:
    add x12, x10, x11
    add x13, x9, x11
    sub x11, x11, #1
    add x12, x12, x9
    cmp x13, #1
    ldurb w12, [x12, #-1]
    strb w12, [x8], #1
    b.ne .l121_47
    mov w8, #2
    mov w26, #1
    sub w24, w8, w11
.l121_19:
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
    b.ne .l121_48
    sub x2, x19, x27
    mov x0, x21
    mov w1, #32
    bl __lasm_repeat
.l121_48:
    mov x0, x22
    bl strlen
    mov x2, x0
    mov x0, x21
    mov x1, x22
    bl __lasm_put
    cmp w29, #16
    b.ne .l121_49
    sub x2, x19, x27
    mov x0, x21
    mov w1, #48
    bl __lasm_repeat
.l121_49:
    cmp w26, #1
    b.lt .l121_50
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
    cbz w28, .l121_51
.l121_52:
    adrp x1, .l121_53
    add x1, x1, :lo12:.l121_53
    mov x0, x21
    mov w2, #1
    bl __lasm_put
.l121_51:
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
    tbz w20, #0, .l121_54
    sub x2, x19, x27
    mov x0, x21
    mov w1, #32
    bl __lasm_repeat
.l121_54:
    add sp, sp, #2, lsl #12
    add sp, sp, #3536
    ldp x20, x19, [sp, #80]
    ldp x22, x21, [sp, #64]
    ldp x24, x23, [sp, #48]
    ldp x26, x25, [sp, #32]
    ldp x28, x27, [sp, #16]
    ldp x29, x30, [sp], #96
    ret
.l121_50:
    adrp x1, .l121_55
    add x1, x1, :lo12:.l121_55
    mov x0, x21
    mov w2, #1
    bl __lasm_put
    cbnz w28, .l121_52
    b .l121_51
.l121_45:
    mov x24, xzr
    mov w26, w9
    mov w23, w11
    b .l121_19
    .section .rodata
.l121_1:
    .asciz "-"
.l121_4:
    .asciz " "
.l121_5:
    .zero 1
.l121_6:
    .asciz "+"
.l121_8:
    .asciz "NAN"
.l121_9:
    .asciz "INF"
.l121_10:
    .asciz "nan"
.l121_11:
    .asciz "inf"
.l121_53:
    .asciz "."
.l121_55:
    .asciz "0"
    .balign 4

__lasm_hexfloat:
    sub sp, sp, #176
    ldr w10, [x1, #20]
    ands w8, w2, #0x20
    adrp x9, .l122_0
    add x9, x9, :lo12:.l122_0
    and w11, w2, #0x6
    adrp x12, .l122_1
    add x12, x12, :lo12:.l122_1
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
    cbz w11, .l122_2
    tst w20, #0x2
    mov w11, #43
    mov w12, #32
    csel w11, w12, w11, eq
    cmp w10, #0
    mov w10, #45
    csel w10, w11, w10, eq
    mov w13, #1
    strb w10, [sp, #108]
    b .l122_3
.l122_2:
    mov w13, wzr
.l122_3:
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
.l122_4:
    ldr w15, [x1, x10]
    add x10, x10, #4
    cmp w15, #0
    cset w15, ne
    cmp x10, #16
    orr w11, w11, w15
    b.ne .l122_4
    lsr w10, w12, #2
    mov x15, xzr
    sub w16, w12, #4
    add x17, sp, #27
.l122_5:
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
    b.ne .l122_5
    tbnz x4, #63, .l122_6
    cmp x10, x4
    b.ls .l122_7
    add x15, sp, #27
    cbz w4, .l122_8
    sub w14, w4, #1
    ldrb w14, [x15, w14, uxtw]
.l122_8:
    add w16, w4, #1
    ldrb w15, [x15, x4]
    and w14, w14, #0x1
    cmp w16, w10
    b.ge .l122_9
    add x17, sp, #27
    mov w18, wzr
    add x17, x17, w16, uxtw
.l122_10:
    ldrb w0, [x17], #1
    add w16, w16, #1
    cmp w10, w16
    orr w18, w18, w0
    b.gt .l122_10
    cmp w18, #0
    cset w10, ne
    b .l122_11
.l122_6:
    add x14, sp, #27
    sub x14, x14, #1
.l122_12:
    cbz x10, .l122_7
    ldrb w16, [x14, x10]
    sub x15, x10, #1
    mov x10, x15
    cbz w16, .l122_12
    add w10, w15, #1
    b .l122_7
.l122_9:
    mov w10, wzr
.l122_11:
    cmp w15, #8
    b.hi .l122_13
    cmp w14, #0
    csinc w10, w10, wzr, eq
    cmp w15, #8
    b.ne .l122_14
    cbz w10, .l122_14
.l122_13:
    cbz w4, .l122_15
    add x14, sp, #27
    and x10, x4, #0xffffffff
    sub x14, x14, #1
.l122_16:
    ldrb w15, [x14, x10]
    cmp w15, #15
    b.ne .l122_17
    sub x15, x10, #1
    strb wzr, [x14, x10]
    mov x10, x15
    cbnz x15, .l122_16
.l122_15:
    add w13, w13, #1
    b .l122_14
.l122_17:
    add x14, sp, #27
    add w15, w15, #1
    add x10, x14, x10
    sturb w15, [x10, #-1]
.l122_14:
    mov w10, w4
.l122_7:
    cbz w11, .l122_18
    ldr w11, [x1, #16]
    add w11, w11, w12
.l122_18:
    and w12, w13, #0xf
    cmp w13, #16
    add w13, w11, #4
    csinc w12, w12, wzr, ne
    csel w11, w13, w11, eq
    cmp x4, #0
    ldrb w12, [x9, w12, uxtw]
    strb w12, [sp, #56]
    b.gt .l122_19
    and w12, w20, #0x8
    orr w12, w10, w12
    cbnz w12, .l122_19
    mov w24, #1
    b .l122_20
.l122_19:
    mov w12, #46
    mov w24, #2
    strb w12, [sp, #57]
.l122_20:
    cmp w10, #1
    b.lt .l122_21
    mov w24, w24
    mov w12, w10
    add x13, sp, #27
    add x14, sp, #56
.l122_22:
    ldrb w15, [x13], #1
    subs x12, x12, #1
    ldrb w15, [x9, x15]
    strb w15, [x14, x24]
    add x24, x24, #1
    b.ne .l122_22
.l122_21:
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
.l122_23:
    umull x14, w12, w8
    cmp w12, #9
    lsr x14, x14, #35
    msub w15, w14, w11, w12
    orr w12, w15, #0x30
    strb w12, [x13, x9]
    add x9, x9, #1
    mov w12, w14
    b.hi .l122_23
    sxtw x8, w9
    add w22, w9, #2
    mov w11, #2
    add x9, sp, #10
    add x12, sp, #16
    sub x8, x8, #1
.l122_24:
    add x13, x11, #1
    ldrb w14, [x9, x8]
    sub x8, x8, #1
    cmp x22, x13
    strb w14, [x12, x11]
    mov x11, x13
    b.ne .l122_24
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
    b.ne .l122_25
    sub x2, x21, x25
    mov x0, x19
    mov w1, #32
    bl __lasm_repeat
.l122_25:
    add x0, sp, #108
    bl strlen
    mov x2, x0
    add x1, sp, #108
    mov x0, x19
    bl __lasm_put
    cmp w26, #16
    b.ne .l122_26
    sub x2, x21, x25
    mov x0, x19
    mov w1, #48
    bl __lasm_repeat
.l122_26:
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
    tbz w20, #0, .l122_27
    sub x2, x21, x25
    mov x0, x19
    mov w1, #32
    bl __lasm_repeat
.l122_27:
    ldp x20, x19, [sp, #160]
    ldr x30, [sp, #96]
    ldp x22, x21, [sp, #144]
    ldp x24, x23, [sp, #128]
    ldp x26, x25, [sp, #112]
    add sp, sp, #176
    ret
    .section .rodata
.l122_0:
    .asciz "0123456789ABCDEF"
.l122_1:
    .asciz "0123456789abcdef"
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
    cbz x3, .l123_0
    mov x23, x3
    mov x24, xzr
    mov x26, xzr
.l123_1:
    ldr w1, [x21, x24, lsl #2]
    cbz w1, .l123_2
    add x0, sp, #12
    mov x2, xzr
    bl wcrtomb
    tbnz x0, #63, .l123_3
    ldr x8, [x19, #40]
    cmp x8, #0
    csinc x8, x0, xzr, eq
    add x25, x8, x26
    tbnz x23, #63, .l123_4
    cmp x25, x23
    b.gt .l123_2
.l123_4:
    add x24, x24, #1
    mov x26, x25
    tbnz x23, #63, .l123_1
    cmp x25, x23
    mov x26, x25
    b.lt .l123_1
    b .l123_5
.l123_0:
    mov x25, xzr
    mov x24, xzr
.l123_5:
    tbnz w22, #0, .l123_6
.l123_7:
    sub x2, x20, x25
    mov x0, x19
    mov w1, #32
    bl __lasm_repeat
.l123_6:
    cbz x24, .l123_8
.l123_9:
    ldr w1, [x21], #4
    add x0, sp, #12
    mov x2, xzr
    bl wcrtomb
    mov x2, x0
    add x1, sp, #12
    mov x0, x19
    bl __lasm_put
    subs x24, x24, #1
    b.ne .l123_9
.l123_8:
    tbz w22, #0, .l123_10
    sub x2, x20, x25
    mov x0, x19
    mov w1, #32
    bl __lasm_repeat
    b .l123_10
.l123_2:
    mov x25, x26
    tbz w22, #0, .l123_7
    b .l123_6
.l123_3:
    mov w8, #1
    str w8, [x19, #48]
.l123_10:
    ldp x20, x19, [sp, #64]
    ldp x22, x21, [sp, #48]
    ldp x24, x23, [sp, #32]
    ldp x26, x25, [sp, #16]
    ldr x30, [sp], #80
    ret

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
.l124_0:
    add x20, x25, #2
    sub x22, x29, x25
    mov x27, x25
.l124_1:
    ldrb w8, [x27]
    cbz w8, .l124_2
    cmp w8, #37
    b.eq .l124_2
    add x27, x27, #1
    add x20, x20, #1
    sub x22, x22, #1
    b .l124_1
.l124_2:
    ldr x0, [sp, #8]
    sub x2, x27, x25
    mov x1, x25
    bl __lasm_put
    ldrb w8, [x27]
    cbz w8, .l124_3
    mov w24, wzr
.l124_4:
    ldurb w8, [x20, #-1]
    cmp w8, #42
    b.le .l124_5
    cmp w8, #48
    b.eq .l124_6
    cmp w8, #45
    b.eq .l124_7
    cmp w8, #43
    b.ne .l124_8
    mov w8, #2
    b .l124_9
.l124_5:
    cmp w8, #32
    b.eq .l124_10
    cmp w8, #35
    b.ne .l124_11
    mov w8, #8
    b .l124_9
.l124_10:
    mov w8, #4
    b .l124_9
.l124_6:
    mov w8, #16
    b .l124_9
.l124_7:
    mov w8, #1
.l124_9:
    orr w24, w8, w24
    add x20, x20, #1
    b .l124_4
.l124_11:
    cmp w8, #42
    b.ne .l124_8
    ldrsw x8, [x19, #24]
    tbz w8, #31, .l124_12
    add w9, w8, #8
    cmn w8, #8
    str w9, [x19, #24]
    b.hi .l124_12
    ldr x9, [x19, #8]
    add x8, x9, x8
    b .l124_13
.l124_8:
    mov x26, xzr
    sub x20, x20, #1
    b .l124_14
.l124_12:
    ldr x8, [x19]
    add x9, x8, #8
    str x9, [x19]
.l124_13:
    ldr w9, [x8]
    ldrb w8, [x20]
    cmp w9, #0
    orr w24, w24, w9, lsr #31
    cneg w26, w9, mi
.l124_14:
    sub w9, w8, #48
    cmp w9, #9
    b.hi .l124_15
.l124_16:
    mul x9, x26, x23
    ldrb w10, [x20, #1]!
    add x8, x9, w8, uxtw
    sub w9, w10, #48
    cmp w9, #10
    sub x26, x8, #48
    mov w8, w10
    b.lo .l124_16
    b .l124_17
.l124_15:
    mov w10, w8
.l124_17:
    cmp w10, #46
    b.ne .l124_18
    mov x9, x20
    ldrb w8, [x9, #1]!
    cmp w8, #42
    b.ne .l124_19
    ldrsw x8, [x19, #24]
    tbz w8, #31, .l124_20
    add w9, w8, #8
    cmn w8, #8
    str w9, [x19, #24]
    b.hi .l124_20
    ldr x9, [x19, #8]
    add x8, x9, x8
    b .l124_21
.l124_18:
    mov x5, #-1
    b .l124_22
.l124_19:
    mov x5, xzr
    mov x20, x9
    b .l124_23
.l124_20:
    ldr x8, [x19]
    add x9, x8, #8
    str x9, [x19]
.l124_21:
    ldrsw x5, [x8]
    ldrb w8, [x20, #2]!
.l124_23:
    sub w9, w8, #48
    cmp w9, #9
    b.hi .l124_24
.l124_25:
    mul x9, x5, x23
    ldrb w10, [x20, #1]!
    add x8, x9, w8, uxtw
    sub w9, w10, #48
    cmp w9, #10
    sub x5, x8, #48
    mov w8, w10
    b.lo .l124_25
    b .l124_22
.l124_24:
    mov w10, w8
.l124_22:
    mov w11, wzr
    add x25, x20, #1
    add x8, x20, x22
    mov w9, #4
.l124_26:
    sub w12, w10, #76
    cmp w12, #46
    b.hi .l124_27
    lsl x13, x29, x12
    tst x13, x21
    b.eq .l124_28
    mov w9, #8
.l124_29:
    cmp w10, #108
    ldrb w10, [x25], #1
    cset w12, eq
    add x8, x8, #1
    orr w11, w11, w12
    b .l124_26
.l124_28:
    cbz x12, .l124_30
    cmp x12, #28
    b.ne .l124_27
    cmp w9, #0
    cinc w9, w9, lt
    asr w9, w9, #1
    b .l124_29
.l124_30:
    mov w9, #16
    b .l124_29
.l124_27:
    sub w12, w10, #65
    strb wzr, [sp, #102]
    cmp w12, #6
    strh wzr, [sp, #100]
    b.hi .l124_31
    lsl w12, w29, w12
    mov w13, #113
    tst w12, w13
    b.eq .l124_31
    orr w24, w24, #0x20
    add w10, w10, #32
.l124_31:
    mov w12, #239
    orr w13, w10, #0x20
    and w12, w10, w12
    cmp w12, #67
    csel w2, w13, w10, eq
    csinc w10, w11, wzr, ne
    cmp w2, #104
    b.gt .l124_32
    cmp w2, #98
    b.le .l124_33
    sub w11, w2, #101
    cmp w11, #3
    b.lo .l124_34
    cmp w2, #99
    b.eq .l124_35
    cmp w2, #100
    b.eq .l124_36
    b .l124_37
.l124_32:
    sub w11, w2, #105
    cmp w11, #15
    b.hi .l124_37
    lsl w12, w29, w11
    mov w13, #37057
    tst w12, w13
    b.eq .l124_38
.l124_36:
    cmp w2, #112
    b.ne .l124_39
    ldrsw x8, [x19, #24]
    tbz w8, #31, .l124_40
    add w10, w8, #8
    cmn w8, #8
    str w10, [x19, #24]
    b.hi .l124_40
    ldr x10, [x19, #8]
    add x8, x10, x8
    b .l124_41
.l124_33:
    cmp w2, #96
    b.gt .l124_42
    cmp w2, #37
    b.eq .l124_43
    cmp w2, #88
    b.eq .l124_36
    cbnz w2, .l124_37
    b .l124_3
.l124_39:
    ldrsw x8, [x19, #24]
    mov w12, #52429
    cmp w9, #8
    movk w12, #52428, lsl #16
    b.lt .l124_44
    tbz w8, #31, .l124_45
    add w10, w8, #8
    cmn w8, #8
    str w10, [x19, #24]
    b.hi .l124_45
    ldr x10, [x19, #8]
    add x8, x10, x8
    b .l124_46
.l124_40:
    ldr x8, [x19]
    add x10, x8, #8
    str x10, [x19]
.l124_41:
    ldr x8, [x8]
    cbz x8, .l124_47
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
    b .l124_48
.l124_38:
    cmp w11, #5
    b.eq .l124_49
    cmp w11, #10
    b.ne .l124_37
    ldrsw x8, [x19, #24]
    tbz w8, #31, .l124_50
    add w9, w8, #8
    cmn w8, #8
    str w9, [x19, #24]
    b.hi .l124_50
    ldr x9, [x19, #8]
    add x8, x9, x8
    b .l124_51
.l124_42:
    cmp w2, #97
    b.eq .l124_34
    cmp w2, #98
    b.eq .l124_36
.l124_37:
    ldr x0, [sp, #8]
    mov x1, x27
    mov x2, x8
    bl __lasm_put
    b .l124_0
.l124_34:
    ldrsw x8, [x19, #28]
    cmp w9, #16
    b.ne .l124_52
    add x14, sp, #128
    tbz w8, #31, .l124_53
    add w9, w8, #16
    cmn w8, #16
    str w9, [x19, #28]
    b.hi .l124_53
    ldr x9, [x19, #16]
    add x8, x9, x8
    b .l124_54
.l124_44:
    tbz w8, #31, .l124_55
    add w10, w8, #8
    cmn w8, #8
    str w10, [x19, #24]
    b.hi .l124_55
    ldr x10, [x19, #8]
    add x8, x10, x8
    b .l124_56
.l124_52:
    tbz w8, #31, .l124_57
    add w9, w8, #16
    cmn w8, #16
    str w9, [x19, #28]
    b.hi .l124_57
    ldr x9, [x19, #16]
    add x8, x9, x8
    b .l124_58
.l124_45:
    ldr x8, [x19]
    add x10, x8, #8
    str x10, [x19]
.l124_46:
    ldr x10, [x8]
    b .l124_59
.l124_55:
    ldr x8, [x19]
    add x10, x8, #8
    str x10, [x19]
.l124_56:
    ldr w10, [x8]
.l124_59:
    cmp w2, #105
    b.eq .l124_60
    cmp w2, #100
    b.ne .l124_61
.l124_60:
    cmp w9, #7
    b.gt .l124_62
    cmp w9, #4
    b.ne .l124_63
    b .l124_64
.l124_53:
    ldr x8, [x19]
    add x8, x8, #15
    and x8, x8, #0xfffffffffffffff0
    add x9, x8, #16
    str x9, [x19]
.l124_54:
    ldr q0, [x8]
    mov w11, #32767
    str q0, [sp, #16]
    ldr x10, [sp, #24]
    str q0, [sp, #128]
    ubfx x8, x10, #48, #15
    ubfx x9, x10, #32, #16
    cmp w8, w11
    b.ne .l124_65
    ldr x11, [sp, #16]
    lsr x12, x11, #32
    orr w11, w10, w11
    orr w11, w12, w11
    orr w11, w9, w11
    cmp w11, #0
    cinc w12, w29, ne
    b .l124_66
.l124_57:
    ldr x8, [x19]
    add x9, x8, #8
    str x9, [x19]
.l124_58:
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
    b .l124_67
.l124_47:
    ldr x0, [sp, #8]
    mov w1, w24
    mov x2, x26
    adrp x3, .l124_68
    add x3, x3, :lo12:.l124_68
    mov x4, xzr
    adrp x5, .l124_69
    add x5, x5, :lo12:.l124_69
    mov w6, #5
    bl __lasm_field
    b .l124_0
.l124_61:
    cmp w9, #2
    mov w8, #255
    mov w11, #65535
    csel x8, x11, x8, eq
    cmp w9, #4
    csinv x8, x8, xzr, lt
    cmp w2, #98
    and x8, x10, x8
    b.eq .l124_70
    cmp w2, #111
    b.ne .l124_48
    mov w9, #3
    mov w14, #1
    cbnz x8, .l124_71
    b .l124_72
.l124_35:
    cbz w10, .l124_73
    ldrsw x8, [x19, #24]
    tbz w8, #31, .l124_74
    add w9, w8, #8
    cmn w8, #8
    str w9, [x19, #24]
    b.hi .l124_74
    ldr x9, [x19, #8]
    add x8, x9, x8
    b .l124_75
.l124_43:
    ldr x0, [sp, #8]
    adrp x1, .l124_76
    add x1, x1, :lo12:.l124_76
    mov w2, #1
    bl __lasm_put
    b .l124_0
.l124_49:
    ldrsw x8, [x19, #24]
    tbz w8, #31, .l124_77
    add w10, w8, #8
    cmn w8, #8
    str w10, [x19, #24]
    b.hi .l124_77
    ldr x10, [x19, #8]
    add x8, x10, x8
    b .l124_78
.l124_65:
    mov w12, wzr
.l124_66:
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
.l124_79:
    ldr w8, [x14, x11]
    str w8, [x28, x11]
    add x11, x11, #4
    cmp x11, #16
    b.ne .l124_79
    ldr w8, [sp, #60]
.l124_67:
    cmp w2, #97
    b.ne .l124_80
    cbnz w8, .l124_80
    ldr x0, [sp, #8]
    add x1, sp, #36
    mov w2, w24
    mov x3, x26
    mov x4, x5
    bl __lasm_hexfloat
    b .l124_0
.l124_80:
    ldr x0, [sp, #8]
    add x1, sp, #36
    mov w3, w24
    mov x4, x26
    bl __lasm_float
    b .l124_0
.l124_77:
    ldr x8, [x19]
    add x10, x8, #8
    str x10, [x19]
.l124_78:
    ldr x10, [sp, #8]
    ldr x8, [x8]
    cmp w9, #2
    ldr x10, [x10, #24]
    b.eq .l124_81
    cmp w9, #4
    b.eq .l124_82
    cmp w9, #8
    b.ne .l124_83
    str x10, [x8]
    b .l124_0
.l124_50:
    ldr x8, [x19]
    add x9, x8, #8
    str x9, [x19]
.l124_51:
    ldr x4, [x8]
    cbz w10, .l124_84
    cbz x4, .l124_84
    ldr x0, [sp, #8]
    mov w1, w24
    mov x2, x26
    mov x3, x5
    bl __lasm_wide_text
    b .l124_0
.l124_63:
    sxth w8, w10
    sxtb w10, w10
    cmp w9, #2
    csel w10, w8, w10, eq
.l124_64:
    sxtw x10, w10
.l124_62:
    cmp x10, #0
    cneg x8, x10, mi
    tbnz x10, #63, .l124_85
    and w9, w24, #0x6
    cbz w9, .l124_48
.l124_85:
    tst w24, #0x2
    mov w9, #43
    mov w11, #32
    csel w9, w11, w9, eq
    cmp x10, #0
    mov w10, #45
    csel w9, w9, w10, ge
    strb w9, [sp, #100]
.l124_48:
    mov w9, #223
    mov w14, wzr
    and w9, w2, w9
    cmp w9, #88
    mov w9, #112
    ccmp w2, w9, #4, ne
    mov w9, #4
    csel w9, w9, wzr, eq
    cbz x8, .l124_72
.l124_71:
    tbz w24, #3, .l124_72
    cbz w9, .l124_86
    cmp w9, #4
    b.eq .l124_87
    cmp w9, #1
    b.ne .l124_88
.l124_87:
    mov w10, #48
    cmp w2, #112
    adrp x11, .l124_89
    add x11, x11, :lo12:.l124_89
    strb w10, [sp, #100]
    mov w10, #120
    csel w10, w10, w2, eq
    cmp w2, #88
    strb w10, [sp, #101]
    adrp x10, .l124_90
    add x10, x10, :lo12:.l124_90
    csel x10, x11, x10, eq
    b .l124_91
.l124_74:
    ldr x8, [x19]
    add x9, x8, #8
    str x9, [x19]
.l124_75:
    ldr w8, [x8]
    stp w8, wzr, [sp, #36]
    cbz w8, .l124_92
    ldr x0, [sp, #8]
    add x4, sp, #36
    mov w1, w24
    mov x2, x26
    mov x3, #-1
    bl __lasm_wide_text
    b .l124_0
.l124_84:
    cmp x5, #5
    adrp x8, .l124_68
    add x8, x8, :lo12:.l124_68
    adrp x9, .l124_93
    add x9, x9, :lo12:.l124_93
    csel x8, x9, x8, hi
    cmp x4, #0
    csel x27, x4, x8, ne
    tbnz x5, #63, .l124_94
    ldr x8, [sp, #8]
    ldr x8, [x8, #40]
    cbz x8, .l124_95
    ldrb w10, [x27]
    cbz w10, .l124_96
    mov x8, xzr
    add x9, x27, #1
.l124_97:
    and w10, w10, #0xc0
    cmp w10, #128
    b.eq .l124_98
    cbz x5, .l124_99
    sub x5, x5, #1
.l124_98:
    ldrb w10, [x9, x8]
    add x6, x8, #1
    mov x8, x6
    cbnz w10, .l124_97
    b .l124_100
.l124_70:
    mov w14, wzr
    mov w9, #1
    cbnz x8, .l124_71
.l124_72:
    cbz w9, .l124_86
.l124_88:
    cmp w2, #88
    adrp x10, .l124_90
    add x10, x10, :lo12:.l124_90
    adrp x11, .l124_89
    add x11, x11, :lo12:.l124_89
    csel x10, x11, x10, eq
    cbz x8, .l124_101
.l124_91:
    mov w11, #-1
    mov w12, #63
    lsl w11, w11, w9
    mov w9, w9
    mvn w11, w11
.l124_102:
    and x13, x8, x11
    lsr x8, x8, x9
    ldrb w13, [x10, x13]
    strb w13, [x28, x12]
    sub x12, x12, #1
    cbnz x8, .l124_102
    add w22, w12, #1
    b .l124_103
.l124_86:
    lsr x9, x8, #32
    cbnz x9, .l124_104
    mov w22, #64
    cbnz w8, .l124_105
    b .l124_103
.l124_101:
    mov w22, #64
    b .l124_103
.l124_104:
    mov x13, #-3689348814741910324
    mov w9, #63
    movk x13, #52429
.l124_106:
    mov x10, x8
    umulh x8, x8, x13
    lsr x8, x8, #3
    msub w11, w8, w23, w10
    lsr x10, x10, #33
    cmp x10, #4
    orr w10, w11, #0x30
    strb w10, [x28, x9]
    sub x9, x9, #1
    b.hi .l124_106
    add w22, w9, #1
    cbz w8, .l124_103
.l124_105:
    ldr x9, [sp]
    add x9, x9, w22, sxtw
.l124_107:
    umull x10, w8, w12
    cmp w8, #10
    sub w22, w22, #1
    lsr x10, x10, #35
    msub w11, w10, w23, w8
    mov w8, w10
    orr w11, w11, #0x30
    strb w11, [x9], #-1
    b.hs .l124_107
.l124_103:
    cmp x5, #0
    mov w9, #64
    csinc x8, x5, xzr, ge
    sub w9, w9, w22
    sxtw x27, w9
    sub x20, x8, w9, sxtw
    tbz x5, #63, .l124_108
    mov w8, #17
    and w8, w24, w8
    cmp w8, #16
    b.ne .l124_108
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
.l124_108:
    cmp x20, #1
    add x5, x28, w22, sxtw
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
    b .l124_0
.l124_73:
    ldrsw x8, [x19, #24]
    tbz w8, #31, .l124_109
    add w9, w8, #8
    cmn w8, #8
    str w9, [x19, #24]
    b.hi .l124_109
    ldr x9, [x19, #8]
    add x8, x9, x8
    b .l124_110
.l124_109:
    ldr x8, [x19]
    add x9, x8, #8
    str x9, [x19]
.l124_110:
    ldr w8, [x8]
    strb w8, [sp, #104]
    b .l124_111
.l124_82:
    str w10, [x8]
    b .l124_0
.l124_81:
    strh w10, [x8]
    b .l124_0
.l124_83:
    strb w10, [x8]
    b .l124_0
.l124_92:
    strb wzr, [sp, #104]
.l124_111:
    ldr x0, [sp, #8]
    add x5, sp, #104
    mov w1, w24
    mov x2, x26
    adrp x3, .l124_68
    add x3, x3, :lo12:.l124_68
    mov x4, xzr
    mov w6, #1
    bl __lasm_field
    b .l124_0
.l124_94:
    mov x0, x27
    bl strlen
    b .l124_112
.l124_95:
    mov x0, x27
    mov x1, x5
    bl strnlen
.l124_112:
    mov x6, x0
.l124_100:
    ldr x0, [sp, #8]
    mov w1, w24
    mov x2, x26
    adrp x3, .l124_68
    add x3, x3, :lo12:.l124_68
    mov x4, xzr
    mov x5, x27
    bl __lasm_field
    b .l124_0
.l124_96:
    mov x6, xzr
    b .l124_100
.l124_99:
    mov x6, x8
    b .l124_100
.l124_3:
    ldp x20, x19, [sp, #224]
    ldp x22, x21, [sp, #208]
    ldp x24, x23, [sp, #192]
    ldp x26, x25, [sp, #176]
    ldp x28, x27, [sp, #160]
    ldp x29, x30, [sp, #144]
    add sp, sp, #240
    ret
    .section .rodata
.l124_68:
    .zero 1
.l124_69:
    .asciz "(nil)"
.l124_76:
    .asciz "%"
.l124_89:
    .asciz "0123456789ABCDEF"
.l124_90:
    .asciz "0123456789abcdef"
.l124_93:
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
    cbz x9, .l125_0
    mov x10, xzr
    add x11, x20, #52
.l125_1:
    mov x0, x19
    sub x2, x9, x10
    add x1, x11, x10
    mov w8, #64
    svc #0
    cmp x0, #0
    b.le .l125_2
    add x10, x0, x10
    cmp x10, x9
    b.lo .l125_1
    b .l125_0
.l125_2:
    cmp x19, #63
    b.hi .l125_0
    mov w8, #1
    adrp x9, __lasm_unwritten
    lsl x8, x8, x19
    ldr x10, [x9, :lo12:__lasm_unwritten]
    orr x8, x10, x8
    str x8, [x9, :lo12:__lasm_unwritten]
.l125_0:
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
    b.lo .l135_0
    ldp q0, q1, [x5]
    mov x3, sp
    mov x2, x4
    stp q0, q1, [sp]
    bl vsnprintf
    ldr x30, [sp, #32]
    add sp, sp, #48
    ret
.l135_0:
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
    b.hs .l136_0
    ldp x30, x19, [sp, #32]
    add sp, sp, #48
    ret
.l136_0:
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
    b.lo .l139_0
    ldp q0, q1, [sp, #160]
    add x3, sp, #192
    mov x2, x4
    stp q0, q1, [sp, #192]
    bl vsnprintf
    ldr x30, [sp, #224]
    add sp, sp, #240
    ret
.l139_0:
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
    cbz x20, .l141_0
.l141_1:
    ldrb w8, [x21], #1
    and w8, w8, #0xc0
    cmp w8, #128
    cinc x22, x22, ne
    subs x20, x20, #1
    b.ne .l141_1
.l141_0:
    str x22, [x19, #24]
    ldp x20, x19, [sp, #32]
    ldp x22, x21, [sp, #16]
    ldr x30, [sp], #48
    ret

__lasm_wide_memory:
    cbz x2, .l142_0
    str x30, [sp, #-48]!
    stp x22, x21, [sp, #16]
    mov x21, x0
    mov x22, xzr
    stp x20, x19, [sp, #32]
    mov x19, x2
    mov x20, x1
.l142_1:
    sub x2, x19, x22
    add x0, sp, #12
    add x1, x20, x22
    mov x3, xzr
    str wzr, [sp, #12]
    bl mbrtowc
    ldr x9, [x21, #16]
    cmp x0, #1
    csinc x8, x0, xzr, gt
    cbz x9, .l142_2
    ldr w10, [sp, #12]
    ldr x11, [x21, #8]
    sub x9, x9, #1
    str w10, [x11], #4
    stp x11, x9, [x21, #8]
.l142_2:
    ldr x9, [x21, #24]
    add x22, x8, x22
    cmp x22, x19
    add x8, x9, #1
    str x8, [x21, #24]
    b.lo .l142_1
    ldp x20, x19, [sp, #32]
    ldp x22, x21, [sp, #16]
    ldr x30, [sp], #48
.l142_0:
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
    tbnz x0, #63, .l143_0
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
    b .l143_1
.l143_0:
    mov w0, #-1
.l143_1:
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
    cbz w0, .l144_0
    mov w0, #-1
    b .l144_1
.l144_0:
    ldr x9, [sp, #72]
    cbz x9, .l144_2
    mov x10, xzr
    add x11, x20, #52
.l144_3:
    mov x0, x19
    sub x2, x9, x10
    add x1, x11, x10
    mov w8, #64
    svc #0
    cmp x0, #0
    b.le .l144_4
    add x10, x0, x10
    cmp x10, x9
    b.lo .l144_3
    b .l144_2
.l144_4:
    cmp x19, #63
    b.hi .l144_2
    mov w8, #1
    adrp x9, __lasm_unwritten
    lsl x8, x8, x19
    ldr x10, [x9, :lo12:__lasm_unwritten]
    orr x8, x10, x8
    str x8, [x9, :lo12:__lasm_unwritten]
.l144_2:
    ldr w0, [sp, #64]
.l144_1:
    ldp x20, x19, [sp, #368]
    ldp x29, x30, [sp, #352]
    add sp, sp, #384
    ret

vswprintf:
    cbz x1, .l145_0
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
.l145_0:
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
    b.lo .l152_0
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
.l152_0:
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
.l157_0:
    tbnz w13, #31, .l157_1
    mov w12, w13
    b .l157_2
.l157_1:
    add w12, w13, #8
    cmn w13, #8
    str w12, [sp, #264]
    b.hi .l157_2
    add x13, x9, w13, sxtw
    mov x14, x10
    mov x10, x13
    b .l157_3
.l157_2:
    add x14, x10, #8
    str x14, [sp, #240]
.l157_3:
    ldr x10, [x10]
    mov w13, w12
    str x10, [x11, x8]
    add x8, x8, #8
    mov x10, x14
    cmp x8, #48
    b.ne .l157_0
    ldp x9, x1, [sp, #192]
    mov x8, x0
    ldp x2, x3, [sp, #208]
    ldp x4, x5, [sp, #224]
    mov x0, x9
    svc #0
    cmn x0, #4095
    b.lo .l157_4
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l157_4:
    ldr x29, [sp, #272]
    add sp, sp, #288
    ret

read:
    mov w8, #63
    sxtw x0, w0
    svc #0
    cmn x0, #4095
    b.lo .l158_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l158_0:
    ret

write:
    mov w8, #64
    sxtw x0, w0
    svc #0
    cmn x0, #4095
    b.lo .l159_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l159_0:
    ret

close:
    mov w8, #57
    mov x1, xzr
    mov x2, xzr
    sxtw x0, w0
    svc #0
    cmn x0, #4095
    b.lo .l160_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l160_0:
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
    b.lo .l161_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l161_0:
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
    tbnz w1, #6, .l162_0
    mov x3, xzr
    b .l162_1
.l162_0:
    ldp x10, x9, [sp, #176]
    ldrsw x8, [sp, #200]
    cmn w8, #7
    add x9, x9, x8
    csel x8, x9, x10, lt
    ldrsw x3, [x8]
.l162_1:
    sxtw x2, w1
    mov x1, x0
    mov x0, #-100
    mov w8, #56
    mov x4, xzr
    mov x5, xzr
    svc #0
    cmn x0, #4095
    b.lo .l162_2
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l162_2:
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
    tbnz w2, #6, .l163_0
    mov x3, xzr
    b .l163_1
.l163_0:
    ldp x10, x9, [sp, #176]
    ldrsw x8, [sp, #200]
    cmn w8, #7
    add x9, x9, x8
    csel x8, x9, x10, lt
    ldrsw x3, [x8]
.l163_1:
    sxtw x0, w0
    sxtw x2, w2
    mov w8, #56
    mov x4, xzr
    mov x5, xzr
    svc #0
    cmn x0, #4095
    b.lo .l163_2
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l163_2:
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
    tbnz w1, #6, .l164_0
    mov x3, xzr
    b .l164_1
.l164_0:
    ldp x10, x9, [sp, #176]
    ldrsw x8, [sp, #200]
    cmn w8, #7
    add x9, x9, x8
    csel x8, x9, x10, lt
    ldrsw x3, [x8]
.l164_1:
    sxtw x2, w1
    mov x1, x0
    mov x0, #-100
    mov w8, #56
    mov x4, xzr
    mov x5, xzr
    svc #0
    cmn x0, #4095
    b.lo .l164_2
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l164_2:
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
    tbnz w2, #6, .l165_0
    mov x3, xzr
    b .l165_1
.l165_0:
    ldp x10, x9, [sp, #176]
    ldrsw x8, [sp, #200]
    cmn w8, #7
    add x9, x9, x8
    csel x8, x9, x10, lt
    ldrsw x3, [x8]
.l165_1:
    sxtw x0, w0
    sxtw x2, w2
    mov w8, #56
    mov x4, xzr
    mov x5, xzr
    svc #0
    cmn x0, #4095
    b.lo .l165_2
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l165_2:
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
    b.lo .l166_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l166_0:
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
    b.lo .l167_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l167_0:
    ret

lseek:
    mov w8, #62
    sxtw x0, w0
    sxtw x2, w2
    svc #0
    cmn x0, #4095
    b.lo .l168_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l168_0:
    ret

unlink:
    mov x1, x0
    mov x0, #-100
    mov w8, #35
    mov x2, xzr
    svc #0
    cmn x0, #4095
    b.lo .l169_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l169_0:
    ret

remove:
    mov x1, x0
    mov x0, #-100
    mov w8, #35
    mov x2, xzr
    svc #0
    cmn x0, #1, lsl #12
    b.ls .l170_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov w0, #-1
    str w8, [x9, :lo12:__lasm_errno]
    tbnz w0, #31, .l170_1
    b .l170_2
.l170_0:
    adrp x8, __lasm_errno
    ldr w8, [x8, :lo12:__lasm_errno]
    tbz w0, #31, .l170_2
.l170_1:
    cmp w8, #21
    b.ne .l170_2
    mov x0, x1
    b rmdir
.l170_2:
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
    b.lo .l171_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l171_0:
    ret

fdopen:
    cmp w0, #63
    b.ls .l172_0
.l172_1:
    mov x0, xzr
    adrp x8, __lasm_errno
    mov w9, #22
    str w9, [x8, :lo12:__lasm_errno]
    ret
.l172_0:
    ldrb w8, [x1]
    mov w9, #1
    mov w10, #1
    movk w10, #66, lsl #16
    sub w8, w8, #97
    lsl w9, w9, w8
    cmp w8, #22
    and w8, w9, w10
    ccmp w8, #0, #4, ls
    b.eq .l172_1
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
    b.eq .l173_0
    mov w10, wzr
    mov w9, wzr
    add x11, x1, #1
.l173_1:
    ldrb w12, [x11], #1
    cbz w12, .l173_2
    cmp w12, #44
    b.eq .l173_2
    cmp w12, #120
    cset w13, eq
    cmp w12, #43
    cset w12, eq
    orr w9, w9, w13, lsl #7
    orr w10, w10, w12
    b .l173_1
.l173_2:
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
    b.lo .l173_3
    neg w8, w0
    adrp x10, __lasm_errno
    mov x9, xzr
    str w8, [x10, :lo12:__lasm_errno]
    b .l173_4
.l173_3:
    tbnz w0, #31, .l173_5
    cmp w0, #64
    b.lo .l173_6
    and x0, x0, #0xffffffff
    mov x1, xzr
    mov x2, xzr
    mov w8, #57
    svc #0
    mov x9, xzr
    adrp x8, __lasm_errno
    mov w10, #24
    b .l173_7
.l173_0:
    mov x9, xzr
    adrp x8, __lasm_errno
    mov w10, #22
.l173_7:
    str w10, [x8, :lo12:__lasm_errno]
    b .l173_4
.l173_5:
    mov x9, xzr
    b .l173_4
.l173_6:
    and x9, x0, #0xffffffff
    tbz w2, #10, .l173_8
    mov x0, x9
    mov w8, #62
    mov x1, xzr
    mov w2, #2
    svc #0
    cmn x0, #4095
    b.lo .l173_8
    neg w8, w0
    adrp x10, __lasm_errno
    str w8, [x10, :lo12:__lasm_errno]
.l173_8:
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
.l173_4:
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
    b.lo .l175_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l175_0:
    ret

fileno:
    ret

__lasm_take:
    mov x10, x1
    mov x11, x0
    adrp x13, __lasm_streams
    add x13, x13, :lo12:__lasm_streams
    cbz x1, .l177_0
    mov w8, #12
    mov x9, xzr
    smaddl x8, w2, w8, x13
.l177_1:
    ldurh w12, [x8, #8]
    cbz w12, .l177_2
    sub w12, w12, #1
    sxth x14, w12
    sturh w12, [x8, #8]
    add x12, x9, #1
    cmp x10, x12
    ldrb w14, [x8, x14]
    strb w14, [x11, x9]
    mov x9, x12
    b.ne .l177_1
    mov x9, x10
    b .l177_3
.l177_0:
    mov x9, xzr
.l177_2:
    cmp x9, x10
    b.hs .l177_3
    sxtw x12, w2
.l177_4:
    mov x0, x12
    sub x2, x10, x9
    add x1, x11, x9
    mov w8, #63
    svc #0
    cmn x0, #4095
    b.hs .l177_5
    cmp x0, #0
    b.le .l177_6
    add x9, x0, x9
    cmp x9, x10
    b.lo .l177_4
    b .l177_3
.l177_5:
    neg w8, w0
    adrp x10, __lasm_errno
    str w8, [x10, :lo12:__lasm_errno]
    mov w8, #2
    b .l177_7
.l177_6:
    mov w8, #1
    cinc w8, w8, ne
.l177_7:
    mov w10, #12
    smaddl x10, w12, w10, x13
    ldrh w11, [x10, #10]
    orr w8, w11, w8
    strh w8, [x10, #10]
.l177_3:
    mov x0, x9
    ret

fread:
    cbz x1, .l178_0
    stp x30, x19, [sp, #-16]!
    umulh x8, x1, x2
    mov x19, x1
    cmp xzr, x8
    mov x8, xzr
    b.ne .l178_1
    mul x1, x19, x2
    mov x2, x3
    bl __lasm_take
    udiv x8, x0, x19
.l178_1:
    ldp x30, x19, [sp], #16
    b .l178_2
.l178_0:
    mov x8, xzr
.l178_2:
    mov x0, x8
    ret

__fread_chk:
    stp x30, x19, [sp, #-16]!
    umulh x8, x2, x3
    cmp xzr, x8
    b.ne .l179_0
    mul x8, x2, x3
    mov x19, x2
    cmp x8, x1
    b.hi .l179_0
    cbz x19, .l179_1
    mov x1, x8
    mov x2, x4
    bl __lasm_take
    udiv x0, x0, x19
    b .l179_2
.l179_1:
    mov x0, xzr
.l179_2:
    ldp x30, x19, [sp], #16
    ret
.l179_0:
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
    b.eq .l184_0
    sxtw x8, w1
    mov w10, #12
    adrp x9, __lasm_streams
    add x9, x9, :lo12:__lasm_streams
    smaddl x10, w8, w10, x9
    ldrsh x11, [x10, #8]!
    cmp x11, #8
    b.ne .l184_1
    mov w0, #-1
    ret
.l184_1:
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
.l184_0:
    ret

fgets:
    sub sp, sp, #64
    stp x22, x21, [sp, #32]
    subs w22, w1, #1
    stp x30, x23, [sp, #16]
    stp x20, x19, [sp, #48]
    b.lt .l185_0
    mov x21, x2
    mov w20, w1
    mov x19, x0
    mov x23, xzr
.l185_1:
    cmp x22, x23
    b.eq .l185_2
    add x0, sp, #12
    mov w1, #1
    mov x2, x21
    bl __lasm_take
    cbz x0, .l185_3
    ldrb w9, [sp, #12]
    add x8, x23, #1
    strb w9, [x19, x23]
    mov x23, x8
    cmp w9, #10
    b.ne .l185_1
    mov w22, w8
    b .l185_2
.l185_3:
    mov w22, w23
.l185_2:
    cmp w20, #1
    b.eq .l185_4
    cbnz w22, .l185_4
.l185_0:
    mov x19, xzr
    b .l185_5
.l185_4:
    strb wzr, [x19, w22, sxtw]
.l185_5:
    mov x0, x19
    ldp x20, x19, [sp, #48]
    ldp x22, x21, [sp, #32]
    ldp x30, x23, [sp, #16]
    add sp, sp, #64
    ret

__fgets_chk:
    cmp w2, #1
    b.lt .l186_0
    mov w8, w2
    cmp x8, x1
    b.hi .l186_1
.l186_0:
    mov w1, w2
    mov x2, x3
    b fgets
.l186_1:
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
.l187_0:
    add x0, sp, #12
    mov w1, #1
    mov x2, x20
    bl __lasm_take
    orr x8, x0, x25
    cbz x8, .l187_1
    mov x23, x0
    ldr x0, [x19]
    ldrb w27, [sp, #12]
    cbz x0, .l187_2
    ldr x8, [x22]
    add x9, x25, #2
    cmp x9, x8
    b.ls .l187_3
    lsl x9, x8, #1
    cmp x8, #59
    csel x24, x9, x26, hi
    b .l187_4
.l187_2:
    mov w24, #120
.l187_4:
    mov x1, x24
    bl realloc
    cbz x0, .l187_1
    str x0, [x19]
    str x24, [x22]
.l187_3:
    cbz x23, .l187_5
    add x8, x25, #1
    strb w27, [x0, x25]
    cbz x23, .l187_6
    cmp w27, w21
    mov x25, x8
    b.ne .l187_0
    b .l187_6
.l187_1:
    mov x8, #-1
    b .l187_7
.l187_5:
    mov x8, x25
.l187_6:
    ldr x9, [x19]
    strb wzr, [x9, x8]
.l187_7:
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
    b.ne .l189_0
    mov w8, #12
    adrp x10, __lasm_streams
    add x10, x10, :lo12:__lasm_streams
    smaddl x8, w9, w8, x10
    ldrsh x8, [x8, #8]
    sub x1, x1, x8
.l189_0:
    mov x0, x9
    sxtw x2, w2
    mov w8, #62
    svc #0
    cmn x0, #4095
    b.lo .l189_1
    neg w8, w0
    adrp x9, __lasm_errno
    str w8, [x9, :lo12:__lasm_errno]
    b .l189_2
.l189_1:
    tbnz x0, #63, .l189_2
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
.l189_2:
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
    b.lo .l190_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
    ret
.l190_0:
    tbnz x0, #63, .l190_1
    mov w8, #12
    adrp x10, __lasm_streams
    add x10, x10, :lo12:__lasm_streams
    smaddl x8, w9, w8, x10
    ldrsh x8, [x8, #8]
    sub x0, x0, x8
.l190_1:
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
    b.lo .l192_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
    ret
.l192_0:
    tbnz x0, #63, .l192_1
    mov w8, #12
    adrp x10, __lasm_streams
    add x10, x10, :lo12:__lasm_streams
    smaddl x8, w9, w8, x10
    ldrsh x8, [x8, #8]
    sub x0, x0, x8
.l192_1:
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
    b.lo .l193_0
    neg w8, w8
    adrp x10, __lasm_errno
    str w8, [x10, :lo12:__lasm_errno]
    mov x8, #-1
    b .l193_1
.l193_0:
    tbnz x8, #63, .l193_1
    mov w11, #12
    adrp x12, __lasm_streams
    add x12, x12, :lo12:__lasm_streams
    smaddl x10, w10, w11, x12
    ldrsh x10, [x10, #8]
    sub x8, x8, x10
.l193_1:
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
    b.lo .l195_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l195_0:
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
    b.lo .l197_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
    ret
.l197_0:
    tbnz x0, #63, .l197_1
    mov w8, #12
    adrp x10, __lasm_streams
    add x10, x10, :lo12:__lasm_streams
    smaddl x8, w9, w8, x10
    ldrsh x8, [x8, #8]
    sub x0, x0, x8
.l197_1:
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
    tbnz w8, #1, .l199_0
    adrp x8, __lasm_unwritten
    ldr x8, [x8, :lo12:__lasm_unwritten]
    lsr x8, x8, x0
    and w0, w8, #0x1
    ret
.l199_0:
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
    stp x30, x19, [sp, #-16]!
    mov w2, w0
    mov x8, xzr
    adrp x9, __lasm_errors
    add x9, x9, :lo12:__lasm_errors
.l205_0:
    ldrb w10, [x9, x8]
    cmp w10, w2
    b.eq .l205_1
    add x8, x8, #53
    cmp x8, #1325
    b.ne .l205_0
    adrp x19, __lasm_error_text
    add x19, x19, :lo12:__lasm_error_text
    adrp x1, .l205_2
    add x1, x1, :lo12:.l205_2
    mov x0, x19
    bl sprintf
    b .l205_3
.l205_1:
    add x8, x9, x8
    add x19, x8, #1
.l205_3:
    mov x0, x19
    ldp x30, x19, [sp], #16
    ret
    .section .rodata
.l205_2:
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
    cbz x19, .l206_0
    ldrb w8, [x19]
    cbz w8, .l206_0
    adrp x1, .l206_1
    add x1, x1, :lo12:.l206_1
    mov w0, #2
    mov x2, x19
    ldp x30, x19, [sp], #16
    b fprintf
.l206_0:
    adrp x1, .l206_2
    add x1, x1, :lo12:.l206_2
    mov w0, #2
    mov x2, x3
    ldp x30, x19, [sp], #16
    b fprintf
    .section .rodata
.l206_1:
    .asciz "%s: %s\n"
.l206_2:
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
    cmn x0, #4095
    b.lo .l210_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l210_0:
    ret

mkdirat:
    mov w2, w2
    mov w8, #34
    sxtw x0, w0
    svc #0
    cmn x0, #4095
    b.lo .l211_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l211_0:
    ret

mkdir:
    mov w2, w1
    mov x1, x0
    mov x0, #-100
    mov w8, #34
    svc #0
    cmn x0, #4095
    b.lo .l212_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l212_0:
    ret

unlinkat:
    mov w8, #35
    sxtw x0, w0
    sxtw x2, w2
    svc #0
    cmn x0, #4095
    b.lo .l213_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l213_0:
    ret

rmdir:
    mov x1, x0
    mov x0, #-100
    mov w8, #35
    mov w2, #512
    svc #0
    cmn x0, #4095
    b.lo .l214_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l214_0:
    ret

renameat:
    mov w8, #276
    mov x4, xzr
    mov x5, xzr
    sxtw x0, w0
    sxtw x2, w2
    svc #0
    cmn x0, #4095
    b.lo .l215_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l215_0:
    ret

chdir:
    mov w8, #49
    mov x1, xzr
    mov x2, xzr
    svc #0
    cmn x0, #4095
    b.lo .l216_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l216_0:
    ret

fchdir:
    mov w8, #50
    mov x1, xzr
    mov x2, xzr
    sxtw x0, w0
    svc #0
    cmn x0, #4095
    b.lo .l217_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l217_0:
    ret

getcwd:
    str x30, [sp, #-32]!
    stp x20, x19, [sp, #16]
    mov x20, x1
    cbz x0, .l218_0
    cbz x20, .l218_1
    mov x9, x0
    mov x19, xzr
    b .l218_2
.l218_0:
    cmp x20, #0
    mov w8, #4096
    csel x20, x8, x20, eq
    mov x0, x20
    bl malloc
    mov x9, x0
    cbz x0, .l218_3
    mov x19, x9
.l218_2:
    mov x0, x9
    mov w8, #17
    mov x1, x20
    mov x2, xzr
    svc #0
    cmn x0, #4095
    b.lo .l218_4
    neg w8, w0
    adrp x9, __lasm_errno
    str w8, [x9, :lo12:__lasm_errno]
    b .l218_5
.l218_4:
    tbnz x0, #63, .l218_5
    cbz x19, .l218_3
    mov x0, x19
    bl strlen
    mov x8, x0
    mov x0, x19
    ldp x20, x19, [sp, #16]
    add x1, x8, #1
    ldr x30, [sp], #32
    b realloc
.l218_5:
    mov x0, x19
    bl free
    mov x9, xzr
    b .l218_3
.l218_1:
    mov x9, xzr
    adrp x8, __lasm_errno
    mov w10, #22
    str w10, [x8, :lo12:__lasm_errno]
.l218_3:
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
    b.lo .l219_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l219_0:
    ret

access:
    sxtw x2, w1
    mov w8, #48
    mov x1, x0
    mov x0, #-100
    svc #0
    cmn x0, #4095
    b.lo .l220_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l220_0:
    ret

fchmodat:
    mov w2, w2
    mov w8, #53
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

chmod:
    mov w2, w1
    mov x1, x0
    mov x0, #-100
    mov w8, #53
    svc #0
    cmn x0, #4095
    b.lo .l222_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l222_0:
    ret

fchmod:
    mov w1, w1
    mov w8, #52
    mov x2, xzr
    sxtw x0, w0
    svc #0
    cmn x0, #4095
    b.lo .l223_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l223_0:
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
    b.lo .l225_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l225_0:
    ret

ftruncate:
    asr x2, x1, #31
    mov w8, #46
    sxtw x0, w0
    svc #0
    cmn x0, #4095
    b.lo .l226_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l226_0:
    ret

truncate64:
    asr x2, x1, #31
    mov w8, #45
    svc #0
    cmn x0, #4095
    b.lo .l227_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l227_0:
    ret

ftruncate64:
    asr x2, x1, #31
    mov w8, #46
    sxtw x0, w0
    svc #0
    cmn x0, #4095
    b.lo .l228_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l228_0:
    ret

dup:
    mov w8, #23
    mov x1, xzr
    mov x2, xzr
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

dup3:
    mov w8, #24
    sxtw x0, w0
    sxtw x1, w1
    sxtw x2, w2
    svc #0
    cmn x0, #4095
    b.lo .l230_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l230_0:
    ret

dup2:
    stp x30, x19, [sp, #-16]!
    mov w8, w0
    mov w19, w0
    sxtw x0, w8
    cmp w19, w1
    b.ne .l231_0
    mov w8, #23
    mov x1, xzr
    mov x2, xzr
    svc #0
    cmn x0, #4095
    b.lo .l231_1
    neg w8, w0
    adrp x9, __lasm_errno
    str w8, [x9, :lo12:__lasm_errno]
    b .l231_2
.l231_0:
    sxtw x1, w1
    mov w8, #24
    mov x2, xzr
    svc #0
    mov x19, x0
    cmn x0, #4095
    b.lo .l231_3
    neg w8, w19
    adrp x9, __lasm_errno
    mov x19, #-1
    str w8, [x9, :lo12:__lasm_errno]
    b .l231_3
.l231_1:
    tbnz w0, #31, .l231_2
    bl close
    b .l231_3
.l231_2:
    mov w19, #-1
.l231_3:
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
    b.lo .l232_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l232_0:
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
    tbnz w0, #31, .l233_0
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
    b .l233_1
.l233_0:
    mov w0, #-1
.l233_1:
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
    mov w3, wzr
    b fstatat

fstat:
    mov x2, x1
    adrp x1, .l237_0
    add x1, x1, :lo12:.l237_0
    mov w3, #4096
    b fstatat
    .section .rodata
.l237_0:
    .zero 1
    .balign 4

__xstat:
    mov w0, #-100
    mov w3, wzr
    b fstatat

__lxstat:
    mov w0, #-100
    mov w3, wzr
    b fstatat

__fxstat:
    mov w0, w1
    adrp x1, .l240_0
    add x1, x1, :lo12:.l240_0
    mov w3, #4096
    b fstatat
    .section .rodata
.l240_0:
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
    mov w3, wzr
    b fstatat

fstat64:
    mov x2, x1
    adrp x1, .l243_0
    add x1, x1, :lo12:.l243_0
    mov w3, #4096
    b fstatat
    .section .rodata
.l243_0:
    .zero 1
    .balign 4

isatty:
    sub sp, sp, #272
    adrp x1, .l244_0
    add x1, x1, :lo12:.l244_0
    mov x3, sp
    mov w2, #4096
    stp x29, x30, [sp, #256]
    bl __lasm_statx
    tbnz w0, #31, .l244_1
    ldrh w8, [sp, #28]
    and w8, w8, #0xf000
    cmp w8, #2, lsl #12
    b.ne .l244_2
    mov w0, #1
    b .l244_3
.l244_1:
    mov w0, wzr
    b .l244_3
.l244_2:
    mov w0, wzr
    adrp x8, __lasm_errno
    mov w9, #25
    str w9, [x8, :lo12:__lasm_errno]
.l244_3:
    ldp x29, x30, [sp, #256]
    add sp, sp, #272
    ret
    .section .rodata
.l244_0:
    .zero 1
    .balign 4

fdopendir:
    stp x30, x19, [sp, #-16]!
    mov w19, w0
    mov w0, #2072
    bl malloc
    cbz x0, .l245_0
    str w19, [x0]
    str xzr, [x0, #16]
    stur xzr, [x0, #4]
.l245_0:
    ldp x30, x19, [sp], #16
    ret

opendir:
    stp x30, x19, [sp, #-16]!
    mov x1, x0
    mov w0, #-100
    mov w2, #16384
    mov w3, wzr
    bl __lasm_openat
    tbnz w0, #31, .l246_0
    mov w19, w0
    mov w0, #2072
    bl malloc
    cbz x0, .l246_1
    str w19, [x0]
    str xzr, [x0, #16]
    stur xzr, [x0, #4]
    b .l246_2
.l246_1:
    mov w0, w19
    bl close
.l246_0:
    mov x0, xzr
.l246_2:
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
    b.lt .l249_0
    ldrsw x0, [x9]
    str wzr, [x9, #4]
    mov w8, #61
    add x1, x9, #24
    mov w2, #2048
    svc #0
    mov x8, x0
    cmn x0, #4095
    b.lo .l249_1
    mov x0, xzr
    neg w8, w8
    adrp x10, __lasm_errno
    mov w11, #-1
    str w8, [x10, :lo12:__lasm_errno]
    str w11, [x9, #8]
    ret
.l249_1:
    cmp w8, #1
    str w8, [x9, #8]
    b.lt .l249_2
    ldr w8, [x9, #4]
.l249_0:
    add x10, x9, w8, sxtw
    ldrh w11, [x10, #40]
    ldr x12, [x10, #32]
    add x0, x10, #24
    add w8, w8, w11
    str x12, [x9, #16]
    str w8, [x9, #4]
    ret
.l249_2:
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
    cbz x0, .l255_0
    mov x24, x0
    mov x20, xzr
    mov x22, xzr
    mov w26, wzr
    mov w27, #16
.l255_1:
    mov x0, x24
    bl readdir64
    cbz x0, .l255_2
    mov x25, x0
    cbz x23, .l255_3
    mov x0, x25
    blr x23
    cbz w0, .l255_1
.l255_3:
    cmp x20, w26, uxtw
    b.ne .l255_4
    lsl w8, w26, #1
    cmp w26, #0
    mov x0, x22
    csel w26, w27, w8, eq
    sbfiz x1, x26, #3, #32
    bl realloc
    mov x22, x0
.l255_4:
    ldrh w0, [x25, #16]
    bl malloc
    ldrh w2, [x25, #16]
    mov x1, x25
    str x0, [x22, x20, lsl #3]
    add x20, x20, #1
    bl memcpy
    b .l255_1
.l255_2:
    ldr w23, [x24]
    mov x0, x24
    bl free
    mov w0, w23
    bl close
    cbz x21, .l255_5
    and x1, x20, #0xffffffff
    mov x0, x22
    mov w2, #8
    mov x3, x21
    bl qsort
.l255_5:
    str x22, [x19]
    b .l255_6
.l255_0:
    mov w20, #-1
.l255_6:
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
    tbnz w20, #31, .l258_0
    sub x8, x8, w20, sxtw
    cmp x8, #6
    b.lt .l258_0
    add x8, x19, x8
    mov x9, #-6
    sub x0, x8, #6
.l258_1:
    ldrb w10, [x8, x9]
    cmp w10, #88
    b.ne .l258_2
    add x9, x9, #1
    cbnz x9, .l258_1
    b .l258_0
.l258_2:
    mov x0, xzr
.l258_0:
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
.l259_0:
    umull x12, w11, w9
    lsr x12, x12, #35
    msub w11, w12, w10, w11
    add w11, w11, #97
    strb w11, [x0, x8]
    add x8, x8, #1
    cmp x8, #6
    mov w11, w12
    b.ne .l259_0
    ret

mkostemps:
    stp x30, x23, [sp, #-48]!
    stp x22, x21, [sp, #16]
    stp x20, x19, [sp, #32]
    mov w19, w2
    mov x20, x0
    bl __lasm_unique
    cbz x0, .l260_0
    mov x21, x0
    mov w22, #194
    adrp x23, __lasm_errno
.l260_1:
    mov x0, x21
    bl __lasm_letters
    orr w2, w19, w22
    mov w0, #-100
    mov x1, x20
    mov w3, #384
    bl __lasm_openat
    tbz w0, #31, .l260_2
    ldr w8, [x23, :lo12:__lasm_errno]
    cmp w8, #17
    b.eq .l260_1
    b .l260_2
.l260_0:
    adrp x8, __lasm_errno
    mov w9, #22
    mov w0, #-1
    str w9, [x8, :lo12:__lasm_errno]
.l260_2:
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
    cbz x0, .l265_0
    mov x20, x0
    adrp x21, __lasm_errno
.l265_1:
    mov x0, x20
    bl __lasm_letters
    mov x0, #-100
    mov w8, #34
    mov x1, x19
    mov w2, #448
    svc #0
    cmn x0, #4095
    b.lo .l265_2
    neg w8, w0
    str w8, [x21, :lo12:__lasm_errno]
    b .l265_3
.l265_2:
    cbz w0, .l265_4
    ldr w8, [x21, :lo12:__lasm_errno]
.l265_3:
    cmp w8, #17
    b.eq .l265_1
    mov x19, xzr
    b .l265_4
.l265_0:
    adrp x8, __lasm_errno
    mov w9, #22
    mov x19, xzr
    str w9, [x8, :lo12:__lasm_errno]
.l265_4:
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
    adrp x20, .l266_0
    add x20, x20, :lo12:.l266_0
.l266_1:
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
    b.hs .l266_2
    cbz w0, .l266_1
    b .l266_3
.l266_2:
    neg w8, w0
    adrp x9, __lasm_errno
    str w8, [x9, :lo12:__lasm_errno]
.l266_3:
    mov x0, x19
    ldp x20, x19, [sp, #16]
    ldr x30, [sp], #32
    ret
    .section .rodata
.l266_0:
    .asciz "/tmp/fileXXXXXX"
    .balign 4

tmpfile:
    sub sp, sp, #32
    adrp x8, .l267_0
    add x8, x8, :lo12:.l267_0
    mov x0, sp
    ldr q0, [x8]
    mov w1, wzr
    mov w2, wzr
    stp x30, x19, [sp, #16]
    str q0, [sp]
    bl mkostemps
    tbnz w0, #31, .l267_1
    mov w19, w0
    mov x0, sp
    bl unlink
    adrp x1, .l267_2
    add x1, x1, :lo12:.l267_2
    mov w0, w19
    bl fdopen
    b .l267_3
.l267_1:
    mov x0, xzr
.l267_3:
    ldp x30, x19, [sp, #16]
    add sp, sp, #32
    ret
    .section .rodata
.l267_0:
    .asciz "/tmp/fileXXXXXX"
.l267_2:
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

__lasm_fives:
    cmp w1, #13
    b.lt .l271_0
    ldr w9, [x0]
    mov w8, #29589
    movk w8, #18626, lsl #16
.l271_1:
    cmp w9, #1
    b.lt .l271_2
    lsl x12, x9, #2
    mov x11, xzr
    mov x10, xzr
.l271_3:
    add x13, x0, x11
    add x11, x11, #4
    ldr w14, [x13, #4]
    cmp x12, x11
    umaddl x14, w14, w8, x10
    lsr x10, x14, #32
    str w14, [x13, #4]
    b.ne .l271_3
    cbz x10, .l271_2
    add x11, x0, x9, lsl #2
    add x9, x9, #1
    str w9, [x0]
    str w10, [x11, #4]
.l271_2:
    sub w10, w1, #13
    cmp w1, #25
    mov w1, w10
    b.gt .l271_1
    b .l271_4
.l271_0:
    mov w10, w1
.l271_4:
    mov w8, #1
    cbz w10, .l271_5
.l271_6:
    add w8, w8, w8, lsl #2
    subs w10, w10, #1
    b.ne .l271_6
.l271_5:
    ldr w9, [x0]
    cmp w9, #1
    b.lt .l271_7
    lsl x12, x9, #2
    mov x11, xzr
    mov x10, xzr
.l271_8:
    add x13, x0, x11
    add x11, x11, #4
    ldr w14, [x13, #4]
    cmp x12, x11
    umaddl x14, w8, w14, x10
    lsr x10, x14, #32
    str w14, [x13, #4]
    b.ne .l271_8
    cbz x10, .l271_7
    add w8, w9, #1
    add x9, x0, x9, lsl #2
    str w8, [x0]
    str w10, [x9, #4]
.l271_7:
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
    tbnz w9, #31, .l272_0
    and w10, w10, #0xffffffe0
    add x12, x0, x9, lsl #2
    add x13, x0, w8, sxtw #2
    sub w10, w1, w10
    mov w11, #32
    sub w11, w11, w10
    add x12, x12, #4
    add x13, x13, #4
.l272_1:
    subs x14, x9, #1
    mov w15, wzr
    cset w16, hs
    cbz w10, .l272_2
    cbz w16, .l272_2
    ldur w15, [x12, #-4]
    lsr w15, w15, w11
.l272_2:
    ldr w16, [x12], #-4
    add x17, x14, #1
    cmp x17, #0
    lsl w16, w16, w10
    orr w15, w15, w16
    str w15, [x13, x9, lsl #2]
    mov x9, x14
    b.gt .l272_1
.l272_0:
    cmp w1, #32
    b.lt .l272_3
    add x9, x0, #4
    mov x10, x8
.l272_4:
    subs x10, x10, #1
    str wzr, [x9], #4
    b.ne .l272_4
.l272_3:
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
    b.mi .l273_0
    mov x0, x22
    mov w1, w23
    b .l273_1
.l273_0:
    neg w1, w23
    mov x0, x21
.l273_1:
    bl __lasm_raise
    ldr w9, [x21]
    ldr w8, [x22]
    add w0, w23, w24
    cmp w9, w8
    csel w8, w9, w8, gt
.l273_2:
    add w10, w9, #1
    add x9, x21, w9, sxtw #2
    str w10, [x21]
    str wzr, [x9, #4]
    ldr w9, [x21]
    cmp w9, w8
    b.le .l273_2
    b .l273_3
.l273_4:
    add w10, w9, #1
    add x9, x22, w9, sxtw #2
    str w10, [x22]
    str wzr, [x9, #4]
.l273_3:
    ldr w9, [x22]
    cmp w9, w8
    b.le .l273_4
    add w9, w8, #1
    mov w10, #1
    cmp w9, #1
    mov w12, w9
    csinc w11, w10, w8, ge
    sub x10, x9, #1
    sub w11, w11, #1
    mov x13, x10
.l273_5:
    cmp w12, #2
    b.lt .l273_6
    ubfiz x14, x13, #2, #32
    sub w12, w12, #1
    sub x13, x13, #1
    add x15, x21, x14
    add x14, x22, x14
    ldr w15, [x15, #4]
    ldr w14, [x14, #4]
    cmp w15, w14
    b.eq .l273_5
    b .l273_7
.l273_6:
    mov w12, w11
.l273_7:
    add x13, x21, w12, sxtw #2
    add x14, x22, w12, sxtw #2
    ldr w12, [x13, #4]
    ldr w13, [x14, #4]
    tbnz w8, #31, .l273_8
    mov w15, wzr
    mov x17, xzr
    add x14, x21, #4
    add x16, x22, #4
    mov x18, x9
.l273_9:
    ldr w1, [x14]
    cmp w12, w13
    b.lo .l273_10
    ldr w2, [x16]
    add x17, x17, x2
    sub x1, x1, x17
    lsr x17, x1, #63
.l273_10:
    orr w2, w15, w1, lsl #1
    lsr w15, w1, #31
    subs x18, x18, #1
    add x16, x16, #4
    str w2, [x14], #4
    b.ne .l273_9
.l273_8:
    cmp w12, w13
    b.hs .l273_11
    mov x12, x10
    mov w14, w9
.l273_12:
    cmp w14, #2
    b.lt .l273_13
    ubfiz x13, x12, #2, #32
    sub w14, w14, #1
    sub x12, x12, #1
    add x15, x21, x13
    add x13, x22, x13
    ldr w15, [x15, #4]
    ldr w13, [x13, #4]
    cmp w15, w13
    b.eq .l273_12
    tbz w8, #31, .l273_14
    b .l273_15
.l273_13:
    mov w14, w11
    tbnz w8, #31, .l273_15
.l273_14:
    add x15, x21, w14, sxtw #2
    add x16, x22, w14, sxtw #2
    mov w12, wzr
    mov x13, xzr
    add x17, x22, #4
    mov x18, x9
    ldr w14, [x15, #4]
    ldr w15, [x16, #4]
    add x16, x21, #4
.l273_16:
    ldr w1, [x16]
    cmp w14, w15
    b.lo .l273_17
    ldr w2, [x17]
    add x13, x13, x2
    sub x1, x1, x13
    lsr x13, x1, #63
.l273_17:
    orr w2, w12, w1, lsl #1
    lsr w12, w1, #31
    subs x18, x18, #1
    add x17, x17, #4
    str w2, [x16], #4
    b.ne .l273_16
.l273_15:
    sub w0, w0, #1
.l273_11:
    stp xzr, xzr, [x20]
    ldp w13, w12, [x19]
    subs w14, w0, w12
    csel w14, w14, wzr, lt
    adds w13, w14, w13
    b.mi .l273_18
    cbz w13, .l273_19
    mov w14, wzr
    add x15, x21, #4
    add x16, x22, #4
    mov w17, #1
.l273_20:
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
.l273_21:
    cmp w17, #2
    b.lt .l273_22
    ubfiz x1, x18, #2, #32
    sub w17, w17, #1
    sub x18, x18, #1
    add x2, x21, x1
    add x1, x22, x1
    ldr w2, [x2, #4]
    ldr w1, [x1, #4]
    cmp w2, w1
    b.eq .l273_21
    b .l273_23
.l273_22:
    mov w17, w11
.l273_23:
    add x18, x21, w17, sxtw #2
    add x1, x22, w17, sxtw #2
    ldr w17, [x18, #4]
    ldr w18, [x1, #4]
    tbnz w8, #31, .l273_24
    mov w1, wzr
    mov x2, xzr
    mov x3, x9
    mov x4, x16
    mov x5, x15
.l273_25:
    ldr w6, [x5]
    cmp w17, w18
    b.lo .l273_26
    ldr w7, [x4]
    add x2, x2, x7
    sub x6, x6, x2
    lsr x2, x6, #63
.l273_26:
    orr w7, w1, w6, lsl #1
    lsr w1, w6, #31
    subs x3, x3, #1
    add x4, x4, #4
    str w7, [x5], #4
    b.ne .l273_25
.l273_24:
    cmp w17, w18
    add w14, w14, #1
    cset w17, hs
    cmp w14, w13
    b.lt .l273_20
    tbnz w8, #31, .l273_27
.l273_28:
    mov w8, wzr
    add x10, x21, #4
.l273_29:
    ldr w11, [x10], #4
    subs x9, x9, #1
    orr w8, w11, w8
    b.ne .l273_29
    b .l273_30
.l273_18:
    adrp x8, __lasm_errno
    mov w9, #34
    mov w0, w12
    b .l273_31
.l273_19:
    mov w17, #1
    tbz w8, #31, .l273_28
.l273_27:
    mov w8, wzr
.l273_30:
    cmp w0, w12
    b.ge .l273_32
    orr w9, w17, w8
    cbz w9, .l273_33
    adrp x9, __lasm_errno
    mov w10, #34
    str w10, [x9, :lo12:__lasm_errno]
.l273_32:
    cbz w17, .l273_33
    cbnz w8, .l273_34
    ldrb w8, [x20]
    tbz w8, #0, .l273_33
.l273_34:
    mov x8, xzr
.l273_35:
    ldr w9, [x20, x8]
    adds w9, w9, #1
    str w9, [x20, x8]
    b.ne .l273_33
    cmp x8, #12
    add x8, x8, #4
    b.ne .l273_35
.l273_33:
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
    b.le .l273_36
    adrp x8, __lasm_errno
    mov w9, #34
    mov w0, #2147483647
.l273_31:
    str w9, [x8, :lo12:__lasm_errno]
.l273_37:
    ldp x20, x19, [sp, #48]
    ldp x22, x21, [sp, #32]
    ldp x24, x23, [sp, #16]
    ldr x30, [sp], #64
    ret
.l273_36:
    cmp w0, w12
    b.ge .l273_37
    ldr w0, [x19, #4]
    b .l273_37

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
    b.hs .l274_0
    ldrb w8, [x0]
    cmp w8, #45
    cset w8, eq
    str w8, [x19, #4]
    ldrb w8, [x0]
    cmp w8, #43
    b.eq .l274_1
    cmp w8, #45
    b.ne .l274_2
.l274_1:
    add x0, x0, #1
    b .l274_2
.l274_0:
    str wzr, [x19, #4]
.l274_2:
    cmp x0, x1
    mov x10, xzr
    mov w12, #105
    csel x9, x0, x1, hi
    adrp x11, .l274_3
    add x11, x11, :lo12:.l274_3
    sub w8, w9, w0
    sub x9, x9, x0
.l274_4:
    cmp x9, x10
    b.eq .l274_5
    ldrb w13, [x0, x10]
    sub w14, w13, #65
    add w15, w13, #32
    cmp w14, #26
    csel w13, w15, w13, lo
    cmp w13, w12
    b.ne .l274_6
    add x12, x11, x10
    add x10, x10, #1
    ldrb w12, [x12, #1]
    cmp x10, #8
    b.ne .l274_4
    mov w8, #2
    str w8, [x19]
    b .l274_7
.l274_5:
    mov w10, w8
.l274_6:
    cmp w10, #2
    b.ls .l274_8
    mov w8, #2
    cmp w10, #8
    str w8, [x19]
    b.ne .l274_9
.l274_7:
    mov w8, #8
    b .l274_10
.l274_8:
    mov x10, xzr
    mov w12, #110
    adrp x11, .l274_11
    add x11, x11, :lo12:.l274_11
.l274_12:
    cmp x9, x10
    b.eq .l274_13
    ldrb w13, [x0, x10]
    sub w14, w13, #65
    add w15, w13, #32
    cmp w14, #26
    csel w13, w15, w13, lo
    cmp w13, w12
    b.ne .l274_14
    add x12, x11, x10
    add x10, x10, #1
    ldrb w12, [x12, #1]
    cmp x10, #3
    b.ne .l274_12
    b .l274_15
.l274_9:
    mov w8, #3
.l274_10:
    add x8, x0, x8
.l274_16:
    str x8, [x19, #32]
.l274_17:
    add sp, sp, #2, lsl #12
    add sp, sp, #2224
    ldp x20, x19, [sp, #32]
    ldp x22, x21, [sp, #16]
    ldp x29, x30, [sp], #48
    ret
.l274_14:
    mov w8, w10
.l274_13:
    cmp w8, #3
    b.ne .l274_18
.l274_15:
    add x9, x0, #3
    mov w8, #3
    cmp x9, x1
    str w8, [x19]
    str x9, [x19, #32]
    b.hs .l274_17
    ldrb w8, [x0, #3]
    cmp w8, #40
    b.ne .l274_17
    add x8, x0, #4
    cmp x8, x1
    b.hs .l274_17
    sub x9, x1, x0
    add x8, x0, #5
    sub x9, x9, #4
.l274_19:
    ldurb w10, [x8, #-1]
    cmp w10, #95
    b.eq .l274_20
    sub w11, w10, #48
    cmp w11, #10
    b.lo .l274_20
    sub w11, w10, #65
    add w12, w10, #32
    cmp w11, #26
    csel w11, w12, w10, lo
    sub w11, w11, #97
    cmp w11, #25
    b.hi .l274_21
.l274_20:
    subs x9, x9, #1
    add x8, x8, #1
    b.ne .l274_19
    b .l274_17
.l274_18:
    cmp x0, x1
    b.hs .l274_22
    ldrb w8, [x0]
    cmp w8, #48
    b.ne .l274_22
    add x8, x0, #1
    cmp x8, x1
    b.hs .l274_23
    ldrb w8, [x8]
    b .l274_24
.l274_23:
    mov w8, wzr
.l274_24:
    sub w9, w8, #65
    add w10, w8, #32
    cmp w9, #26
    csel w8, w10, w8, lo
    cmp w8, #120
    b.ne .l274_22
    add x8, x0, #2
    cmp x8, x1
    b.hs .l274_25
    ldrb w8, [x0, #2]
    and w8, w8, #0xff
    cmp w8, #46
    mov w8, #2
    cinc x8, x8, eq
    add x8, x0, x8
    cmp x8, x1
    b.hs .l274_25
    ldrb w8, [x8]
    sub w9, w8, #48
    cmp w9, #10
    b.hs .l274_26
    b .l274_27
.l274_22:
    mov w8, wzr
.l274_28:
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
.l274_29:
    cmp x0, x1
    b.hs .l274_30
    ldrb w4, [x0]
    cmp w13, #0
    cset w5, ne
    cmp w4, #46
    b.ne .l274_31
    cbnz w13, .l274_31
    mov w13, #1
    b .l274_32
.l274_30:
    cmp w13, #0
    mov w4, wzr
    cset w5, ne
.l274_33:
    cbz w8, .l274_34
    sub w6, w4, #65
    add w7, w4, #32
    cmp w6, #26
    csel w4, w7, w4, lo
    sub w6, w4, #97
    cmp w6, #5
    b.hi .l274_34
    sub w6, w4, #87
.l274_35:
    orr w3, w6, w10
    cmp w3, #0
    csinc w4, wzr, w10, eq
    cmp w4, w18
    b.lt .l274_36
    eor w3, w5, #0x1
    add w10, w10, #1
    orr w11, w6, w11
    add w9, w9, w3
.l274_37:
    mov w3, #1
    b .l274_32
.l274_36:
    mul w2, w2, w14
    sub w9, w9, w13
    madd w12, w12, w14, w6
    cmp w2, w15
    b.ne .l274_38
    ldr w10, [sp, #5212]
    mov x3, x17
    cmp w10, #1
    mov x2, x10
    b.lt .l274_39
.l274_40:
    ldr w5, [x3]
    subs x2, x2, #1
    umaddl x5, w5, w15, x12
    lsr x12, x5, #32
    str w5, [x3], #4
    b.ne .l274_40
.l274_39:
    cbz x12, .l274_41
    add w2, w10, #1
    add x10, x16, w10, sxtw #2
    mov w3, #1
    str w2, [sp, #5212]
    mov w2, #1
    str w12, [x10, #4]
    mov w10, w4
    mov w12, wzr
    b .l274_32
.l274_31:
    sub w6, w4, #48
    cmp w6, #10
    b.hs .l274_33
    b .l274_35
.l274_38:
    mov w3, #1
    mov w10, w4
.l274_32:
    add x0, x0, #1
    b .l274_29
.l274_41:
    mov w2, #1
    mov w10, w4
    b .l274_37
.l274_34:
    cbz w3, .l274_17
    cmp w2, #1
    b.eq .l274_42
    ldr w13, [sp, #5212]
    mov w12, w12
    cmp w13, #1
    b.lt .l274_43
    add x15, sp, #1, lsl #12
    mov w14, w2
    mov x16, x13
    add x15, x15, #1116
    add x15, x15, #4
.l274_44:
    ldr w17, [x15]
    subs x16, x16, #1
    umaddl x17, w17, w14, x12
    lsr x12, x17, #32
    str w17, [x15], #4
    b.ne .l274_44
.l274_43:
    cbz x12, .l274_42
    add x14, sp, #1, lsl #12
    add w15, w13, #1
    add x14, x14, #1116
    str w15, [sp, #5212]
    add x13, x14, w13, sxtw #2
    str w12, [x13, #4]
.l274_42:
    cbz w11, .l274_45
    ldr w11, [sp, #5212]
    cmp w8, #0
    mov w12, #16
    mov w13, #10
    csel x13, x13, x12, eq
    cmp w11, #1
    b.lt .l274_46
    add x12, sp, #1, lsl #12
    mov x15, x11
    add x12, x12, #1116
    add x14, x12, #4
    mov w12, #1
.l274_47:
    ldr w16, [x14]
    subs x15, x15, #1
    umaddl x16, w13, w16, x12
    lsr x12, x16, #32
    str w16, [x14], #4
    b.ne .l274_47
    cbnz x12, .l274_48
    b .l274_49
.l274_46:
    mov w12, #1
.l274_48:
    add x13, sp, #1, lsl #12
    add w14, w11, #1
    add x13, x13, #1116
    str w14, [sp, #5212]
    add x11, x13, w11, sxtw #2
    str w12, [x11, #4]
.l274_49:
    sub w9, w9, #1
.l274_45:
    cmp x0, x1
    str x0, [x19, #32]
    b.hs .l274_50
    ldrb w11, [x0]
    b .l274_51
.l274_50:
    mov w11, wzr
.l274_51:
    sub w12, w11, #65
    add w13, w11, #32
    cmp w12, #26
    mov w12, #112
    csel w11, w13, w11, lo
    cmp w8, #0
    mov w13, #101
    csel w12, w13, w12, eq
    cmp w11, w12
    b.ne .l274_52
    add x12, x0, #1
    cmp x12, x1
    b.hs .l274_53
    ldrb w11, [x12]
    cmp w11, #45
    b.eq .l274_54
    cmp w11, #43
    b.ne .l274_53
.l274_54:
    cmp w11, #45
    add x12, x0, #2
    cset w11, eq
    b .l274_55
.l274_52:
    mov w11, wzr
    b .l274_56
.l274_53:
    mov w11, wzr
.l274_55:
    cmp x12, x1
    b.hs .l274_57
    ldrb w15, [x12]
    sub w14, w15, #58
    cmn w14, #10
    b.hs .l274_58
    mov w13, wzr
    b .l274_59
.l274_57:
    mov w13, wzr
    b .l274_60
.l274_21:
    cmp w10, #41
    b.eq .l274_16
    b .l274_17
.l274_25:
    mov w8, wzr
.l274_26:
    sub w9, w8, #65
    add w10, w8, #32
    cmp w9, #26
    csel w8, w10, w8, lo
    sub w9, w8, #97
    sub w8, w8, #87
    cmp w9, #6
    csinv w9, w8, wzr, lo
.l274_27:
    mov w8, #2
    mvn w10, w9
    bic w9, w8, w9, lsr #30
    lsr w8, w10, #31
    add x0, x0, x9
    b .l274_28
.l274_58:
    mvn x16, x12
    mov w18, #57600
    mov w13, wzr
    add x16, x16, x1
    mov w17, #10
    movk w18, #1525, lsl #16
.l274_61:
    madd w15, w13, w17, w15
    cmp w13, w18
    sub w15, w15, #48
    csel w13, w15, w13, lt
    cbz x16, .l274_62
    ldrb w15, [x12, #1]!
    sub x16, x16, #1
    sub w0, w15, #48
    cmp w0, #9
    b.ls .l274_61
.l274_59:
    cmn w14, #10
    mov x1, x12
    b.lo .l274_60
.l274_62:
    str x1, [x19, #32]
.l274_60:
    cmp w11, #0
    cneg w11, w13, ne
.l274_56:
    mov w12, #1
    ldr w13, [x20, #4]
    mov x21, x19
    str w12, [x19]
    ldr w12, [sp, #5212]
    str xzr, [x21, #12]!
    str w13, [x19, #8]
    stur xzr, [x19, #20]
    cbz w12, .l274_17
    lsl w12, w9, #2
    cmp w8, #0
    csel w9, w9, w12, eq
    ldrsw x12, [x20, #8]
    adds w22, w11, w9
    mov w9, #21846
    movk w9, #21845, lsl #16
    add w11, w22, #3
    smull x9, w12, w9
    csel w11, w11, w22, lt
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
    b.le .l274_63
    adrp x8, __lasm_errno
    mov w9, #34
    mov w10, #2147483647
    str w9, [x8, :lo12:__lasm_errno]
    str w10, [x19, #8]
    b .l274_17
.l274_63:
    ldrsw x10, [x20, #4]
    mov w11, #21846
    movk w11, #21845, lsl #16
    smull x10, w10, w11
    lsr x11, x10, #63
    lsr x10, x10, #32
    add w10, w10, w11
    sub w10, w10, #20
    cmp w9, w10
    b.ge .l274_64
    adrp x8, __lasm_errno
    mov w9, #34
    str w9, [x8, :lo12:__lasm_errno]
    b .l274_17
.l274_64:
    cbnz w8, .l274_65
    cbz w22, .l274_65
    add x9, sp, #1, lsl #12
    cmp w22, #0
    add x8, sp, #8
    add x9, x9, #1116
    cneg w1, w22, mi
    csel x0, x9, x8, gt
    bl __lasm_fives
.l274_65:
    add x0, sp, #1, lsl #12
    add x1, sp, #8
    mov w2, w22
    add x0, x0, #1116
    mov x3, x20
    mov x4, x21
    bl __lasm_round
    str w0, [x19, #8]
    b .l274_17
    .section .rodata
.l274_3:
    .asciz "infinity"
.l274_11:
    .asciz "nan"
    .balign 4

strtof:
    sub sp, sp, #80
    stp x30, x21, [sp, #48]
    sub x21, x0, #1
    stp x20, x19, [sp, #64]
    mov x19, x1
    mov x20, x0
.l275_0:
    ldrb w0, [x21, #1]!
    bl isspace
    cbnz w0, .l275_0
    adrp x2, __lasm_formats
    add x2, x2, :lo12:__lasm_formats
    add x3, sp, #8
    mov x0, x21
    mov x1, #-1
    bl __lasm_read
    ldr w8, [sp, #8]
    cbz x19, .l275_1
    ldr x9, [sp, #40]
    cmp w8, #0
    csel x9, x20, x9, eq
    str x9, [x19]
.l275_1:
    cmp w8, #1
    b.gt .l275_2
    cbz w8, .l275_3
    cmp w8, #1
    b.ne .l275_4
    ldr w8, [sp, #16]
    mov w9, #2147483647
    cmp w8, w9
    b.eq .l275_5
    ldr w9, [sp, #20]
    add w8, w9, w8, lsl #23
    mov w9, #1056964608
    add w8, w8, w9
    b .l275_6
.l275_2:
    cmp w8, #2
    b.eq .l275_5
    cmp w8, #3
    b.ne .l275_4
    mov w8, #2143289344
    b .l275_6
.l275_5:
    mov w8, #2139095040
    b .l275_6
.l275_4:
    mov w8, wzr
.l275_6:
    ldr w9, [sp, #12]
    orr w8, w8, w9, lsl #31
    fmov s0, w8
.l275_7:
    ldp x20, x19, [sp, #64]
    ldp x30, x21, [sp, #48]
    add sp, sp, #80
    ret
.l275_3:
    movi d0, #0000000000000000
    b .l275_7

strtod:
    sub sp, sp, #80
    stp x30, x21, [sp, #48]
    sub x21, x0, #1
    stp x20, x19, [sp, #64]
    mov x19, x1
    mov x20, x0
.l276_0:
    ldrb w0, [x21, #1]!
    bl isspace
    cbnz w0, .l276_0
    adrp x2, __lasm_formats+12
    add x2, x2, :lo12:__lasm_formats+12
    add x3, sp, #8
    mov x0, x21
    mov x1, #-1
    bl __lasm_read
    ldr w8, [sp, #8]
    cbz x19, .l276_1
    ldr x9, [sp, #40]
    cmp w8, #0
    csel x9, x20, x9, eq
    str x9, [x19]
.l276_1:
    cmp w8, #1
    b.gt .l276_2
    cbz w8, .l276_3
    cmp w8, #1
    b.ne .l276_4
    ldr w8, [sp, #16]
    mov w9, #2147483647
    cmp w8, w9
    b.eq .l276_5
    ldur x9, [sp, #20]
    add w8, w8, #1022
    add x8, x9, x8, lsl #52
    b .l276_6
.l276_2:
    cmp w8, #2
    b.eq .l276_5
    cmp w8, #3
    b.ne .l276_4
    mov x8, #9221120237041090560
    b .l276_6
.l276_5:
    mov x8, #9218868437227405312
    b .l276_6
.l276_4:
    mov x8, xzr
.l276_6:
    ldr w9, [sp, #12]
    orr x8, x8, x9, lsl #63
    fmov d0, x8
.l276_7:
    ldp x20, x19, [sp, #64]
    ldp x30, x21, [sp, #48]
    add sp, sp, #80
    ret
.l276_3:
    movi d0, #0000000000000000
    b .l276_7

strtold:
    sub sp, sp, #96
    stp x30, x21, [sp, #64]
    sub x21, x0, #1
    stp x20, x19, [sp, #80]
    mov x19, x1
    mov x20, x0
.l277_0:
    ldrb w0, [x21, #1]!
    bl isspace
    cbnz w0, .l277_0
    adrp x2, __lasm_formats+24
    add x2, x2, :lo12:__lasm_formats+24
    add x3, sp, #8
    mov x0, x21
    mov x1, #-1
    bl __lasm_read
    ldr w8, [sp, #8]
    cbz x19, .l277_1
    ldr x9, [sp, #40]
    cmp w8, #0
    csel x9, x20, x9, eq
    str x9, [x19]
.l277_1:
    cbz w8, .l277_2
    cmp w8, #1
    stp xzr, xzr, [sp, #48]
    b.ne .l277_3
    ldr w9, [sp, #16]
    mov w10, #1073610752
    mov w11, #2147483647
    add w10, w10, w9, lsl #16
    cmp w9, w11
    mov w9, #2147418112
    csel w9, w9, w10, eq
    b.ne .l277_4
.l277_3:
    cmp w8, #3
    mov w8, #2147418112
    mov w9, #2147450880
    csel w8, w9, w8, eq
    b .l277_5
.l277_2:
    adrp x8, .l277_6
    ldr q0, [x8, :lo12:.l277_6]
    b .l277_7
.l277_4:
    add x10, sp, #8
    mov x8, xzr
    add x11, sp, #48
    add x10, x10, #12
.l277_8:
    ldr w12, [x10, x8]
    str w12, [x11, x8]
    add x8, x8, #4
    cmp x8, #12
    b.ne .l277_8
    ldr w8, [sp, #32]
    add w8, w8, w9
.l277_5:
    ldr w9, [sp, #12]
    orr w8, w8, w9, lsl #31
    str w8, [sp, #60]
    ldr q0, [sp, #48]
.l277_7:
    ldp x20, x19, [sp, #80]
    ldp x30, x21, [sp, #64]
    add sp, sp, #96
    ret
    .section .rodata
    .balign 16
.l277_6:
    .xword 0x0000000000000000, 0x0000000000000000
    .balign 4

atof:
    mov x1, xzr
    b strtod

__lasm_float_text:
    stp x30, x25, [sp, #-64]!
    stp x20, x19, [sp, #48]
    mov x20, x1
    mov x19, x0
    stp x24, x23, [sp, #16]
    stp x22, x21, [sp, #32]
    cbz x1, .l279_0
    ldr x8, [x19, #40]
    cbz x8, .l279_1
    ldp x9, x10, [x19, #8]
    cmp x9, x10
    b.hs .l279_2
    ldr x8, [x19]
    ldrb w0, [x8, x9]
    b .l279_3
.l279_1:
    ldp x8, x9, [x19]
    ldrb w0, [x8, x9]
    cbnz w0, .l279_3
    b .l279_0
.l279_2:
    mov x0, x19
    blr x8
    tbnz w0, #31, .l279_0
.l279_3:
    sub w8, w0, #65
    add w9, w0, #32
    cmp w8, #26
    csel w8, w9, w0, lo
    cmp w8, #45
    b.eq .l279_4
    cmp w8, #43
    b.ne .l279_5
.l279_4:
    ldr x8, [x19, #8]
    subs x20, x20, #1
    add x8, x8, #1
    str x8, [x19, #8]
    b.eq .l279_0
    ldr x9, [x19, #40]
    cbz x9, .l279_6
    ldr x10, [x19, #16]
    cmp x8, x10
    b.hs .l279_7
    ldr x9, [x19]
    ldrb w0, [x9, x8]
    b .l279_8
.l279_6:
    ldr x9, [x19]
    ldrb w0, [x9, x8]
    cbnz w0, .l279_8
    b .l279_0
.l279_7:
    mov x0, x19
    blr x9
    tbnz w0, #31, .l279_0
.l279_8:
    sub w8, w0, #65
    add w9, w0, #32
    cmp w8, #26
    csel w8, w9, w0, lo
.l279_5:
    cmp w8, #48
    b.eq .l279_9
    cmp w8, #110
    b.eq .l279_10
    cmp w8, #105
    b.ne .l279_0
    mov x23, xzr
    sub x22, x20, #3
    mov w24, #105
    adrp x21, .l279_11
    add x21, x21, :lo12:.l279_11
.l279_12:
    cmp x20, x23
    b.ne .l279_13
    mov w0, wzr
    b .l279_14
.l279_13:
    ldr x8, [x19, #40]
    cbz x8, .l279_15
    ldp x9, x10, [x19, #8]
    cmp x9, x10
    b.hs .l279_16
    ldr x8, [x19]
    ldrb w0, [x8, x9]
    b .l279_14
.l279_15:
    ldp x8, x9, [x19]
    ldrb w0, [x8, x9]
    cbz w0, .l279_17
.l279_14:
    sub w8, w0, #65
    add w9, w0, #32
    cmp w8, #26
    csel w8, w9, w0, lo
.l279_18:
    cmp w8, w24
    b.ne .l279_19
    ldr x8, [x19, #8]
    add x9, x21, x23
    add x23, x23, #1
    ldrb w24, [x9, #1]
    cmp x23, #3
    add x8, x8, #1
    str x8, [x19, #8]
    b.ne .l279_12
    b .l279_20
.l279_16:
    mov x0, x19
    blr x8
    tbz w0, #31, .l279_14
.l279_17:
    mov w8, wzr
    b .l279_18
.l279_0:
    mov w21, wzr
    mov w22, #1
    mov w23, #101
.l279_21:
    mov w24, wzr
.l279_22:
    sub x20, x20, #1
    cmn x20, #1
    b.eq .l279_23
    ldr x8, [x19, #40]
    cbz x8, .l279_24
    ldp x9, x10, [x19, #8]
    cmp x9, x10
    b.hs .l279_25
    ldr x8, [x19]
    ldrb w0, [x8, x9]
    b .l279_26
.l279_23:
    mov w0, wzr
    b .l279_26
.l279_24:
    ldp x8, x9, [x19]
    ldrb w0, [x8, x9]
    cbz w0, .l279_27
.l279_26:
    sub w8, w0, #65
    add w9, w0, #32
    cmp w8, #26
    csel w8, w9, w0, lo
    sub w9, w8, #48
    cmp w9, #10
    b.lo .l279_28
    tbz w22, #0, .l279_29
    b .l279_30
.l279_25:
    mov x0, x19
    blr x8
    tbz w0, #31, .l279_26
.l279_27:
    mov w8, wzr
    tbnz w22, #0, .l279_30
.l279_29:
    sub w9, w8, #65
    add w10, w8, #32
    cmp w9, #26
    csel w9, w10, w8, lo
    sub w9, w9, #97
    cmp w9, #6
    b.hs .l279_30
.l279_28:
    mov w21, #1
    b .l279_31
.l279_30:
    cmp w8, #46
    b.ne .l279_32
    cbnz w24, .l279_32
    mov w24, #1
.l279_31:
    ldr x8, [x19, #8]
    add x8, x8, #1
    str x8, [x19, #8]
    b .l279_22
.l279_32:
    cbz w21, .l279_33
    cmp w8, w23
    b.ne .l279_33
    ldr x8, [x19, #8]
    add x8, x8, #1
    str x8, [x19, #8]
    cbz x20, .l279_34
    ldr x9, [x19, #40]
    cbz x9, .l279_35
    ldr x10, [x19, #16]
    cmp x8, x10
    b.hs .l279_36
    ldr x9, [x19]
    ldrb w0, [x9, x8]
    b .l279_37
.l279_35:
    ldr x9, [x19]
    ldrb w0, [x9, x8]
    cbnz w0, .l279_37
    b .l279_34
.l279_36:
    mov x0, x19
    blr x9
    tbnz w0, #31, .l279_34
.l279_37:
    sub w8, w0, #65
    add w9, w0, #32
    cmp w8, #26
    csel w8, w9, w0, lo
    cmp w8, #43
    b.eq .l279_38
    cmp w8, #45
    b.eq .l279_38
    b .l279_34
.l279_10:
    mov x22, xzr
    mov w23, wzr
    sub x21, x20, #3
    mov w25, #110
    adrp x24, .l279_39+1
    add x24, x24, :lo12:.l279_39+1
.l279_40:
    cmn x20, x22
    b.eq .l279_41
    ldr x8, [x19, #40]
    cbz x8, .l279_42
    ldp x9, x10, [x19, #8]
    cmp x9, x10
    b.hs .l279_43
    ldr x8, [x19]
    ldrb w0, [x8, x9]
    b .l279_44
.l279_41:
    mov w0, wzr
    b .l279_44
.l279_42:
    ldp x8, x9, [x19]
    ldrb w0, [x8, x9]
    cbz w0, .l279_45
.l279_44:
    sub w8, w0, #65
    add w9, w0, #32
    cmp w8, #26
    csel w8, w9, w0, lo
.l279_46:
    cmp w8, w25
    b.ne .l279_47
    ldrb w25, [x24], #1
    ldr x8, [x19, #8]
    sub x22, x22, #1
    cmp w25, #0
    add x8, x8, #1
    cset w23, eq
    cmn x22, #3
    str x8, [x19, #8]
    b.ne .l279_40
    b .l279_48
.l279_43:
    mov x0, x19
    blr x8
    tbz w0, #31, .l279_44
.l279_45:
    mov w8, wzr
    b .l279_46
.l279_9:
    ldr x8, [x19, #8]
    subs x21, x20, #1
    add x8, x8, #1
    str x8, [x19, #8]
    b.eq .l279_49
    ldr x9, [x19, #40]
    cbz x9, .l279_50
    ldr x10, [x19, #16]
    cmp x8, x10
    b.hs .l279_51
    ldr x9, [x19]
    ldrb w0, [x9, x8]
    b .l279_52
.l279_47:
    add x21, x20, x22
.l279_48:
    cmn x21, #1
.l279_53:
    cset w8, ne
    and w21, w23, w8
    b .l279_33
.l279_19:
    mov w21, wzr
    b .l279_33
.l279_20:
    cmp x20, #2
    mov w21, wzr
    b.eq .l279_33
    cmp x20, #3
    b.eq .l279_54
    ldr x9, [x19, #40]
    cbz x9, .l279_55
    ldr x10, [x19, #16]
    cmp x8, x10
    b.hs .l279_56
    ldr x9, [x19]
    ldrb w21, [x9, x8]
    b .l279_54
.l279_49:
    mov w0, wzr
    b .l279_52
.l279_50:
    ldr x9, [x19]
    ldrb w0, [x9, x8]
    cbnz w0, .l279_52
    b .l279_57
.l279_51:
    mov x0, x19
    blr x9
    tbnz w0, #31, .l279_57
.l279_52:
    sub w8, w0, #65
    add w9, w0, #32
    cmp w8, #26
    csel w8, w9, w0, lo
    cmp w8, #120
    b.ne .l279_57
    ldr x8, [x19, #8]
    mov w22, wzr
    mov w21, wzr
    sub x20, x20, #2
    mov w23, #112
    add x8, x8, #1
    str x8, [x19, #8]
    b .l279_21
.l279_57:
    mov w22, #1
    mov w23, #101
    mov x20, x21
    mov w21, #1
    b .l279_21
.l279_55:
    ldr x9, [x19]
    ldrb w21, [x9, x8]
    cbnz w21, .l279_54
    b .l279_58
.l279_56:
    mov x0, x19
    blr x9
    mov w21, w0
    tbnz w0, #31, .l279_58
.l279_54:
    sub w8, w21, #65
    add w9, w21, #32
    cmp w8, #26
    csel w8, w9, w21, lo
    cmp w8, #105
    b.ne .l279_58
    mov x21, xzr
    mov w23, wzr
    sub x20, x20, #8
    mov w25, #105
    adrp x24, .l279_59+1
    add x24, x24, :lo12:.l279_59+1
.l279_60:
    cmn x22, x21
    b.eq .l279_61
    ldr x8, [x19, #40]
    cbz x8, .l279_62
    ldp x9, x10, [x19, #8]
    cmp x9, x10
    b.hs .l279_63
    ldr x8, [x19]
    ldrb w0, [x8, x9]
    b .l279_64
.l279_61:
    mov w0, wzr
    b .l279_64
.l279_62:
    ldp x8, x9, [x19]
    ldrb w0, [x8, x9]
    cbz w0, .l279_65
.l279_64:
    sub w8, w0, #65
    add w9, w0, #32
    cmp w8, #26
    csel w8, w9, w0, lo
.l279_66:
    cmp w8, w25
    b.ne .l279_67
    ldrb w25, [x24], #1
    ldr x8, [x19, #8]
    sub x21, x21, #1
    cmp w25, #0
    add x8, x8, #1
    cset w23, eq
    cmn x21, #5
    str x8, [x19, #8]
    b.ne .l279_60
    b .l279_68
.l279_63:
    mov x0, x19
    blr x8
    tbz w0, #31, .l279_64
.l279_65:
    mov w8, wzr
    b .l279_66
.l279_58:
    mov w21, #1
    b .l279_33
.l279_67:
    add x20, x22, x21
.l279_68:
    cmn x20, #1
    b .l279_53
.l279_33:
    mov w0, w21
    ldp x20, x19, [sp, #48]
    ldp x22, x21, [sp, #32]
    ldp x24, x23, [sp, #16]
    ldp x30, x25, [sp], #64
    ret
.l279_38:
    ldr x8, [x19, #8]
    sub x20, x20, #1
    add x8, x8, #1
    str x8, [x19, #8]
.l279_34:
    cbz x20, .l279_69
    ldr x8, [x19, #40]
    cbz x8, .l279_70
    ldp x9, x10, [x19, #8]
    cmp x9, x10
    b.hs .l279_71
    ldr x8, [x19]
    ldrb w0, [x8, x9]
    b .l279_72
.l279_69:
    mov w0, wzr
    b .l279_72
.l279_70:
    ldp x8, x9, [x19]
    ldrb w0, [x8, x9]
    cbnz w0, .l279_72
    b .l279_33
.l279_71:
    mov x0, x19
    blr x8
    tbnz w0, #31, .l279_33
.l279_72:
    sub w8, w0, #65
    add w9, w0, #32
    cmp w8, #26
    csel w8, w9, w0, lo
    sub w8, w8, #48
    cmp w8, #9
    b.ls .l279_38
    b .l279_33
    .section .rodata
.l279_11:
    .asciz "inf"
.l279_39:
    .asciz "nan"
.l279_59:
    .asciz "inity"
    .balign 4

__lasm_scan:
    ldrb w8, [x1]
    cbz w8, .l280_0
    sub sp, sp, #208
    stp x28, x27, [sp, #128]
    add x9, sp, #56
    mov w28, #1153
    stp x29, x30, [sp, #112]
    add x9, x9, #12
    mov w29, #1
    stp x24, x23, [sp, #160]
    mov w24, wzr
    movk w28, #1, lsl #16
    stp x22, x21, [sp, #176]
    mov x22, x1
    mov x21, x0
    stp x20, x19, [sp, #192]
    mov x19, x2
    mov w20, #10
    stp x26, x25, [sp, #144]
    str w3, [sp, #12]
    str x9, [sp, #16]
    str x2, [sp, #32]
.l280_1:
    mov w0, w8
    bl isspace
    cbz w0, .l280_2
.l280_3:
    ldr x8, [x21, #40]
    cbz x8, .l280_4
    ldp x9, x10, [x21, #8]
    cmp x9, x10
    b.hs .l280_5
    ldr x8, [x21]
    ldrb w0, [x8, x9]
    b .l280_6
.l280_4:
    ldp x8, x9, [x21]
    ldrb w8, [x8, x9]
    cmp w8, #0
    csinv w0, w8, wzr, ne
    b .l280_6
.l280_5:
    mov x0, x21
    blr x8
.l280_6:
    bl isspace
    cbz w0, .l280_7
    ldr x8, [x21, #8]
    add x8, x8, #1
    str x8, [x21, #8]
    b .l280_3
.l280_2:
    ldrb w8, [x22]
    cmp w8, #37
    b.ne .l280_8
    ldrb w12, [x22, #1]!
    cmp w12, #42
    cinc x10, x22, eq
    ldrb w9, [x10]
    sub w8, w9, #48
    cmp w8, #9
    b.hi .l280_9
    mov x23, xzr
    mov x8, x9
.l280_10:
    madd x8, x23, x20, x8
    ldrb w9, [x10, #1]!
    sub w11, w9, #48
    cmp w11, #10
    sub x23, x8, #48
    mov x8, x9
    b.lo .l280_10
    b .l280_11
.l280_8:
    ldr x9, [x21, #40]
    cbz x9, .l280_12
    ldp x10, x11, [x21, #8]
    cmp x10, x11
    b.hs .l280_13
    ldr x9, [x21]
    ldrb w0, [x9, x10]
    b .l280_14
.l280_9:
    mov x23, xzr
.l280_11:
    mov w8, wzr
    add x20, x10, #1
    add x26, x10, #2
    mov w25, #4
.l280_15:
    sub x10, x9, #106
    cmp x10, #16
    b.hi .l280_16
    lsl x11, x29, x10
    tst x11, x28
    b.eq .l280_17
.l280_18:
    mov w25, #8
.l280_19:
    ldrb w9, [x20], #1
    add x26, x26, #1
    b .l280_15
.l280_17:
    cmp x10, #2
    b.ne .l280_20
    add w8, w8, #1
    b .l280_18
.l280_20:
    cmp x10, #4
    b.eq .l280_21
.l280_16:
    cmp x9, #76
    b.eq .l280_22
    cmp x9, #104
    b.ne .l280_23
    cmp w25, #0
    cinc w9, w25, lt
    asr w25, w9, #1
    b .l280_19
.l280_22:
    mov w25, #16
    b .l280_19
.l280_21:
    cmp w12, #42
    sub x22, x20, #1
    b.eq .l280_24
    ldrsw x8, [x19, #24]
    mov w20, #10
    tbz w8, #31, .l280_25
    add w9, w8, #8
    cmn w8, #8
    str w9, [x19, #24]
    b.hi .l280_25
    ldr x9, [x19, #8]
    add x8, x9, x8
    b .l280_26
.l280_23:
    mov w11, #239
    and w10, w9, #0xff
    str w24, [sp, #44]
    and x9, x9, x11
    orr w24, w10, #0x20
    str w12, [sp, #28]
    cmp x9, #67
    csel w19, w24, w10, eq
    csinc w8, w8, wzr, ne
    subs w27, w19, #91
    str w8, [sp, #48]
    b.eq .l280_27
    cmp w19, #99
    b.eq .l280_27
    b .l280_28
.l280_29:
    ldr x8, [x21, #8]
    add x8, x8, #1
    str x8, [x21, #8]
.l280_28:
    ldr x8, [x21, #40]
    cbz x8, .l280_30
    ldp x9, x10, [x21, #8]
    cmp x9, x10
    b.hs .l280_31
    ldr x8, [x21]
    ldrb w0, [x8, x9]
    b .l280_32
.l280_30:
    ldp x8, x9, [x21]
    ldrb w8, [x8, x9]
    cmp w8, #0
    csinv w0, w8, wzr, ne
    b .l280_32
.l280_31:
    mov x0, x21
    blr x8
.l280_32:
    bl isspace
    cbnz w0, .l280_29
.l280_27:
    ldr x8, [x21, #40]
    cbz x8, .l280_33
    ldp x9, x10, [x21, #8]
    cmp x9, x10
    b.hs .l280_34
    ldr x8, [x21]
    ldrb w0, [x8, x9]
    b .l280_35
.l280_12:
    ldp x9, x10, [x21]
    ldrb w9, [x9, x10]
    cmp w9, #0
    csinv w0, w9, wzr, ne
    b .l280_14
.l280_13:
    mov x0, x21
    blr x9
    ldrb w8, [x22]
.l280_14:
    cmp w0, w8
    b.ne .l280_36
    ldr x8, [x21, #8]
    add x8, x8, #1
    str x8, [x21, #8]
    b .l280_7
.l280_25:
    ldr x8, [x19]
    add x9, x8, #8
    str x9, [x19]
.l280_26:
    ldr w9, [x21, #48]
    ldr x8, [x8]
    ldr x10, [x21, #8]
    cbz w9, .l280_37
    cbz x10, .l280_37
    ldr x11, [x21]
    mov x9, x10
.l280_38:
    ldrb w12, [x11], #1
    and w12, w12, #0xc0
    cmp w12, #128
    cset w12, eq
    subs x10, x10, #1
    sub x9, x9, x12
    b.ne .l280_38
    b .l280_39
.l280_33:
    ldp x8, x9, [x21]
    ldrb w0, [x8, x9]
    cbnz w0, .l280_35
    b .l280_40
.l280_34:
    mov x0, x21
    blr x8
    tbnz w0, #31, .l280_40
.l280_35:
    cmp w19, #37
    sub x22, x20, #1
    b.ne .l280_41
    cmp w0, #37
    b.ne .l280_42
    ldr x8, [x21, #8]
    ldr w24, [sp, #44]
    ldr x19, [sp, #32]
    add x8, x8, #1
    str x8, [x21, #8]
.l280_24:
    mov w20, #10
    b .l280_7
.l280_41:
    cmp w19, #99
    mov w8, #2147483647
    csinc x8, x8, xzr, ne
    cmp x23, #0
    csel x23, x8, x23, eq
    cmp w27, #24
    b.hi .l280_43
    lsl w8, w29, w27
    mov w9, #257
    movk w9, #256, lsl #16
    tst w8, w9
    b.eq .l280_43
    ldr w8, [sp, #28]
    cmp w8, #42
    b.ne .l280_44
    mov x24, xzr
    b .l280_45
.l280_37:
    mov x9, x10
.l280_39:
    cmp w25, #8
    mov w10, #8
    csel w10, w25, w10, lt
    cmp w10, #2
    b.eq .l280_46
    cmp w10, #4
    b.eq .l280_47
    cmp w10, #8
    b.ne .l280_48
    str x9, [x8]
    b .l280_7
.l280_44:
    ldr x10, [sp, #32]
    ldrsw x8, [x10, #24]
    tbz w8, #31, .l280_49
    add w9, w8, #8
    cmn w8, #8
    str w9, [x10, #24]
    b.hi .l280_49
    ldr x9, [x10, #8]
    add x8, x9, x8
    b .l280_50
.l280_49:
    ldr x8, [x10]
    add x9, x8, #8
    str x9, [x10]
.l280_50:
    ldr x24, [x8]
.l280_45:
    cmp w19, #91
    b.ne .l280_51
    mov x8, x20
    ldrb w9, [x8], #1
    cmp w9, #94
    mov x9, x26
    csel x8, x20, x8, ne
    ldrb w10, [x8]
    cset w8, eq
.l280_52:
    cbz w10, .l280_42
    ldrb w10, [x9, x8]
    add x9, x9, #1
    cmp w10, #93
    b.ne .l280_52
    add x8, x9, x8
    sub x22, x8, #1
.l280_51:
    mov w27, #1
    str xzr, [sp, #56]
    str w19, [sp, #52]
.l280_53:
    ldr x8, [x21, #40]
    cbz x8, .l280_54
    ldp x9, x10, [x21, #8]
    cmp x9, x10
    b.hs .l280_55
    ldr x8, [x21]
    ldrb w25, [x8, x9]
    b .l280_56
.l280_54:
    ldp x8, x9, [x21]
    ldrb w8, [x8, x9]
    cmp w8, #0
    csinv w25, w8, wzr, ne
    b .l280_56
.l280_55:
    mov x0, x21
    blr x8
    mov w25, w0
.l280_56:
    ldr w8, [x21, #48]
    cbz w8, .l280_57
    tbnz w25, #31, .l280_57
    and w8, w25, #0xc0
    cmp w8, #128
    b.ne .l280_58
    mov x19, x23
    mov x23, xzr
    cbnz x24, .l280_59
    b .l280_60
.l280_57:
    tbnz w25, #31, .l280_61
.l280_58:
    cbz x23, .l280_61
    cmp w19, #115
    b.ne .l280_62
    mov w0, w25
    bl isspace
    cbz w0, .l280_63
    b .l280_61
.l280_62:
    cmp w19, #91
    b.ne .l280_63
    mov x9, x20
    ldrb w8, [x9], #1
    cmp w8, #94
    csel x9, x20, x9, ne
    cset w10, eq
    cmp x9, x22
    b.hs .l280_64
.l280_65:
    add x12, x20, x10
    add x11, x26, x10
    ldrb w13, [x12]
    cmp w13, #45
    ccmp x12, x9, #0, eq
    ccmp x11, x22, #2, hi
    b.lo .l280_66
    cmp w25, w13
    b.eq .l280_67
.l280_68:
    add x10, x10, #1
    add x11, x20, x10
    cmp x11, x22
    b.lo .l280_65
    b .l280_64
.l280_66:
    ldurb w12, [x12, #-1]
    cmp w25, w12
    b.lt .l280_68
    ldrb w11, [x11]
    cmp w25, w11
    b.hi .l280_68
.l280_67:
    cmp w8, #94
    b.ne .l280_63
    b .l280_61
.l280_64:
    cmp w8, #94
    b.ne .l280_61
.l280_63:
    mov x19, x23
    mov x23, #-1
    cbz x24, .l280_60
.l280_59:
    ldr w8, [sp, #48]
    cbz w8, .l280_69
    add x1, sp, #96
    add x3, sp, #56
    mov x0, x24
    mov w2, #1
    strb w25, [sp, #96]
    bl mbrtowc
    cmn x0, #1
    b.eq .l280_70
    lsr x8, x0, #61
    mvn w8, w8
    and x8, x8, #0x4
    add x24, x24, x8
    b .l280_60
.l280_69:
    strb w25, [x24], #1
.l280_60:
    ldr x8, [x21, #8]
    add x23, x23, x19
    ldr w19, [sp, #52]
    mov w27, wzr
    add x8, x8, #1
    str x8, [x21, #8]
    b .l280_53
.l280_61:
    tbz w27, #0, .l280_71
    ldr w24, [sp, #44]
    mov w9, #1
    mov w0, w24
    b .l280_72
.l280_47:
    str w9, [x8]
    b .l280_7
.l280_46:
    strh w9, [x8]
    b .l280_7
.l280_48:
    strb w9, [x8]
    b .l280_7
.l280_43:
    sub w8, w19, #65
    cmp w8, #26
    csel w27, w24, w19, lo
    sub w8, w27, #97
    cmp w8, #23
    b.hi .l280_42
    lsl w8, w29, w8
    mov w9, #49418
    ldr w24, [sp, #44]
    movk w9, #144, lsl #16
    tst w8, w9
    b.eq .l280_73
    cmp w25, #8
    mov w8, #8
    mov w9, #105
    csel w19, w25, w8, lt
    cmp w27, #100
    ldr x8, [x21, #40]
    ccmp w27, w9, #4, ne
    mov w20, #10
    cset w24, eq
    cbz x8, .l280_74
    ldp x9, x10, [x21, #8]
    cmp x9, x10
    b.hs .l280_75
    ldr x8, [x21]
    ldrb w0, [x8, x9]
    b .l280_76
.l280_71:
    cmp w19, #99
    ldr x19, [sp, #32]
    ldr w8, [sp, #28]
    mov w20, #10
    b.eq .l280_77
    cbz x24, .l280_77
    ldr w9, [sp, #48]
    cbz w9, .l280_78
    str wzr, [x24]
    b .l280_77
.l280_70:
    ldr w24, [sp, #44]
    mov w9, #1
    cmp w24, #0
    csinv w0, w24, wzr, ne
    b .l280_72
.l280_73:
    mov x1, x23
    mov w9, #113
    ldr w23, [sp, #28]
    tst w8, w9
    mov w20, #10
    b.eq .l280_79
    ldr x19, [x21, #8]
    mov x0, x21
    bl __lasm_float_text
    cbz w0, .l280_79
    cmp w23, #42
    b.ne .l280_80
    ldr x19, [sp, #32]
    b .l280_7
.l280_74:
    ldp x8, x9, [x21]
    ldrb w0, [x8, x9]
    cbz w0, .l280_81
.l280_76:
    sub w8, w0, #65
    add w9, w0, #32
    cmp w8, #26
    csel w26, w9, w0, lo
    b .l280_82
.l280_75:
    mov x0, x21
    blr x8
    tbz w0, #31, .l280_76
.l280_81:
    mov w26, wzr
.l280_82:
    cmp w27, #105
    b.ne .l280_83
    mov w25, wzr
    b .l280_84
.l280_83:
    cmp w27, #111
    b.ne .l280_85
    mov w25, #8
    b .l280_84
.l280_80:
    ldr w8, [sp, #48]
    mov w9, #2
    adrp x10, __lasm_formats
    add x10, x10, :lo12:__lasm_formats
    add x3, sp, #56
    cmp w8, #0
    cset w8, ne
    cmp w25, #16
    csel x8, x9, x8, eq
    mov w9, #12
    umaddl x2, w8, w9, x10
    ldp x8, x9, [x21]
    add x0, x8, x19
    add x1, x8, x9
    bl __lasm_read
    ldr x19, [sp, #32]
    ldrsw x8, [x19, #24]
    tbz w8, #31, .l280_86
    add w9, w8, #8
    cmn w8, #8
    str w9, [x19, #24]
    b.hi .l280_86
    ldr x9, [x19, #8]
    add x8, x9, x8
    b .l280_87
.l280_78:
    strb wzr, [x24]
.l280_77:
    ldr w24, [sp, #44]
    cmp w8, #42
    ldr w0, [sp, #8]
    mov w9, #4
    cinc w24, w24, ne
    b .l280_88
.l280_85:
    and w8, w27, #0xfffffff7
    cmp w8, #112
    b.ne .l280_89
    mov w25, #16
    b .l280_84
.l280_86:
    ldr x8, [x19]
    add x9, x8, #8
    str x9, [x19]
.l280_87:
    ldr x8, [x8]
    ldr x13, [sp, #16]
    cmp w25, #16
    add x14, sp, #96
    b.ne .l280_90
    ldr w9, [sp, #56]
    stp xzr, xzr, [sp, #96]
    cmp w9, #1
    b.ne .l280_91
    ldr w10, [sp, #64]
    mov w11, #1073610752
    add w12, w11, w10, lsl #16
    mov w11, #2147483647
    cmp w10, w11
    mov w11, #2147418112
    csel w10, w11, w12, eq
    b.eq .l280_92
    mov x9, xzr
.l280_93:
    ldr w11, [x13, x9]
    str w11, [x14, x9]
    add x9, x9, #4
    cmp x9, #12
    b.ne .l280_93
    ldr w9, [sp, #80]
    add w9, w9, w10
    b .l280_94
.l280_90:
    ldr w9, [sp, #56]
    ldr w10, [sp, #48]
    cbz w10, .l280_95
    cmp w9, #3
    b.eq .l280_96
    cmp w9, #2
    b.eq .l280_97
    cmp w9, #1
    b.ne .l280_98
    ldr w9, [sp, #64]
    mov w10, #2147483647
    cmp w9, w10
    b.ne .l280_99
.l280_97:
    mov x9, #9218868437227405312
    b .l280_100
.l280_89:
    cmp w27, #98
    mov w8, #2
    csel w25, w8, w20, eq
.l280_84:
    cmp w26, #45
    str w19, [sp]
    stp w24, w26, [sp, #48]
    b.eq .l280_101
    ldr x8, [x21, #40]
    cbz x8, .l280_102
    ldp x9, x10, [x21, #8]
    cmp x9, x10
    b.hs .l280_103
    ldr x8, [x21]
    ldrb w0, [x8, x9]
    b .l280_104
.l280_102:
    ldp x8, x9, [x21]
    ldrb w0, [x8, x9]
    cbnz w0, .l280_104
    b .l280_105
.l280_103:
    mov x0, x21
    blr x8
    tbnz w0, #31, .l280_105
.l280_104:
    sub w8, w0, #65
    add w9, w0, #32
    cmp w8, #26
    csel w8, w9, w0, lo
    cmp w8, #43
    b.ne .l280_105
.l280_101:
    ldr x8, [x21, #8]
    subs x23, x23, #1
    add x8, x8, #1
    str x8, [x21, #8]
    b.eq .l280_106
.l280_105:
    ldr x8, [x21, #40]
    cbz x8, .l280_107
    ldp x9, x10, [x21, #8]
    cmp x9, x10
    b.hs .l280_108
    ldr x8, [x21]
    ldrb w0, [x8, x9]
    b .l280_109
.l280_107:
    ldp x8, x9, [x21]
    ldrb w0, [x8, x9]
    cbnz w0, .l280_109
    b .l280_110
.l280_106:
    mov w0, wzr
    b .l280_109
.l280_108:
    mov x0, x21
    blr x8
    tbnz w0, #31, .l280_110
.l280_109:
    sub w8, w0, #65
    add w9, w0, #32
    cmp w8, #26
    csel w8, w9, w0, lo
    cmp w8, #48
    b.ne .l280_110
    ldr x8, [x21, #8]
    subs x26, x23, #1
    add x8, x8, #1
    str x8, [x21, #8]
    b.eq .l280_111
    ldr x9, [x21, #40]
    cbz x9, .l280_112
    ldr x10, [x21, #16]
    cmp x8, x10
    b.hs .l280_113
    ldr x9, [x21]
    ldrb w0, [x9, x8]
    b .l280_114
.l280_110:
    cmp w25, #0
    mov w19, wzr
    mov x26, x23
    csel w25, w20, w25, eq
    b .l280_115
.l280_111:
    mov w0, wzr
    b .l280_114
.l280_112:
    ldr x9, [x21]
    ldrb w0, [x9, x8]
    cbnz w0, .l280_114
    b .l280_116
.l280_113:
    mov x0, x21
    blr x9
    tbnz w0, #31, .l280_116
.l280_114:
    sub w8, w0, #65
    add w9, w0, #32
    cmp w8, #26
    csel w8, w9, w0, lo
    tst w25, w20
    b.ne .l280_117
    cmp w8, #120
    b.ne .l280_117
    ldr x8, [x21, #8]
    sub x26, x23, #2
    mov w25, #16
    b .l280_118
.l280_117:
    cmp w25, #7
    b.hi .l280_116
    ldr w9, [sp, #12]
    cbz w9, .l280_116
    cmp w8, #98
    b.ne .l280_116
    ldr x8, [x21, #8]
    sub x26, x23, #2
    mov w25, #2
.l280_118:
    mov w19, #1
    add x8, x8, #1
    str x8, [x21, #8]
    b .l280_115
.l280_116:
    cmp w25, #0
    mov w8, #8
    mov w19, #1
    csel w25, w8, w25, eq
.l280_115:
    cmp w27, #105
    str w27, [sp, #4]
    b.eq .l280_119
    cmp w27, #100
    b.ne .l280_120
.l280_119:
    ldr w8, [sp, #52]
    cmp w8, #45
    mov x8, #-9223372036854775808
    cinv x20, x8, ne
    b .l280_121
.l280_120:
    mov x20, #-1
.l280_121:
    mov x23, xzr
    mov w27, wzr
    mov w24, w25
    cbz x26, .l280_122
.l280_123:
    ldr x8, [x21, #40]
    cbz x8, .l280_124
    ldp x9, x10, [x21, #8]
    cmp x9, x10
    b.hs .l280_125
    ldr x8, [x21]
    ldrb w0, [x8, x9]
    b .l280_126
.l280_124:
    ldp x8, x9, [x21]
    ldrb w0, [x8, x9]
    cbnz w0, .l280_126
    b .l280_127
.l280_125:
    mov x0, x21
    blr x8
    tbz w0, #31, .l280_126
.l280_127:
    mov w9, wzr
    b .l280_128
.l280_126:
    sub w8, w0, #65
    add w9, w0, #32
    cmp w8, #26
    csel w9, w9, w0, lo
    sub w8, w9, #48
    cmp w8, #10
    b.lo .l280_129
.l280_128:
    sub w8, w9, #65
    add w10, w9, #32
    cmp w8, #26
    csel w8, w10, w9, lo
    sub w9, w8, #97
    cmp w9, #5
    b.hi .l280_130
    sub w8, w8, #87
.l280_129:
    cmp w8, w25
    b.hs .l280_130
    mul x9, x23, x24
    sub x26, x26, #1
    mov w19, #1
    umulh x10, x23, x24
    adds x11, x9, w8, uxtw
    cmp xzr, x10
    cset w10, ne
    csel x23, x9, x11, ne
    adds x8, x9, w8, uxtw
    csinc w9, w10, wzr, lo
    cmp x8, x20
    ldr x8, [x21, #8]
    csinc w9, w9, wzr, ls
    cmp w9, #0
    add x8, x8, #1
    csinc w27, w27, wzr, eq
    str x8, [x21, #8]
    cbnz x26, .l280_123
.l280_122:
    mov w0, wzr
    b .l280_126
.l280_130:
    cbz w27, .l280_131
    adrp x8, __lasm_errno
    mov w9, #34
    mov x23, x20
    str w9, [x8, :lo12:__lasm_errno]
.l280_131:
    ldp w9, w8, [sp, #48]
    ldr w24, [sp, #44]
    ldr w10, [sp, #8]
    cmp w8, #45
    cset w8, eq
    cmp w27, #0
    csinc w9, w9, wzr, ne
    tst w8, w9
    mov w9, #4
    cneg x8, x23, ne
    cmp w19, #0
    csinc w9, w9, wzr, ne
    csel w0, w24, w10, eq
    cbz w19, .l280_72
    ldr w10, [sp, #28]
    mov w20, #10
    cmp w10, #42
    b.eq .l280_132
    ldr x19, [sp, #32]
    ldrsw x9, [x19, #24]
    tbz w9, #31, .l280_133
    add w10, w9, #8
    cmn w9, #8
    str w10, [x19, #24]
    b.hi .l280_133
    ldr x10, [x19, #8]
    add x9, x10, x9
    b .l280_134
.l280_72:
    ldr x19, [sp, #32]
    mov w20, #10
.l280_88:
    cmp w9, #4
    str w0, [sp, #8]
    b.ne .l280_135
.l280_7:
    ldrb w8, [x22, #1]!
    mov w0, w24
    cbnz w8, .l280_1
    b .l280_135
.l280_133:
    ldr x9, [x19]
    add x10, x9, #8
    str x10, [x19]
.l280_134:
    ldp w11, w10, [sp]
    ldr x9, [x9]
    cmp w10, #112
    mov w10, #8
    csel w10, w10, w11, eq
    cmp w10, #2
    b.eq .l280_136
    cmp w10, #4
    b.eq .l280_137
    cmp w10, #8
    b.ne .l280_138
    str x8, [x9]
    b .l280_139
.l280_132:
    ldr x19, [sp, #32]
    b .l280_88
.l280_137:
    str w8, [x9]
    b .l280_139
.l280_136:
    strh w8, [x9]
    b .l280_139
.l280_138:
    strb w8, [x9]
    b .l280_139
.l280_91:
    cmp w9, #0
    mov w10, #2147418112
    csel w11, wzr, w10, eq
.l280_92:
    orr w10, w11, #0x8000
    cmp w9, #3
    csel w9, w10, w11, eq
.l280_94:
    ldr w10, [sp, #60]
    orr w9, w9, w10, lsl #31
    str w9, [sp, #108]
    ldr q0, [sp, #96]
    str q0, [x8]
    b .l280_139
.l280_95:
    cmp w9, #3
    b.eq .l280_140
    cmp w9, #2
    b.eq .l280_141
    cmp w9, #1
    b.ne .l280_142
    ldr w9, [sp, #64]
    mov w10, #2147483647
    cmp w9, w10
    b.ne .l280_143
.l280_141:
    mov w9, #2139095040
    b .l280_144
.l280_96:
    mov x9, #9221120237041090560
    b .l280_100
.l280_98:
    mov x9, xzr
    b .l280_100
.l280_140:
    mov w9, #2143289344
    b .l280_144
.l280_142:
    mov w9, wzr
    b .l280_144
.l280_99:
    ldur x10, [sp, #68]
    add w9, w9, #1022
    add x9, x10, x9, lsl #52
.l280_100:
    ldr w10, [sp, #60]
    orr x9, x9, x10, lsl #63
    str x9, [x8]
    b .l280_139
.l280_143:
    ldr w10, [sp, #68]
    add w9, w10, w9, lsl #23
    mov w10, #1056964608
    add w9, w9, w10
.l280_144:
    ldr w10, [sp, #60]
    orr w9, w9, w10, lsl #31
    str w9, [x8]
.l280_139:
    add w24, w24, #1
    b .l280_7
.l280_0:
    mov w0, wzr
    ret
.l280_42:
    ldr w0, [sp, #44]
    b .l280_135
.l280_36:
    cmp w24, #0
    mov w8, #-1
    ccmp w0, w8, #0, eq
    csinv w0, w24, wzr, gt
    b .l280_135
.l280_40:
    ldr w8, [sp, #44]
    cmp w8, #0
    csinv w0, w8, wzr, ne
.l280_135:
    ldp x20, x19, [sp, #192]
    ldp x22, x21, [sp, #176]
    ldp x24, x23, [sp, #160]
    ldp x26, x25, [sp, #144]
    ldp x28, x27, [sp, #128]
    ldp x29, x30, [sp, #112]
    add sp, sp, #208
    ret
.l280_79:
    mov w0, w24
    b .l280_135

__lasm_more:
    stp x30, x21, [sp, #-32]!
    stp x20, x19, [sp, #16]
    mov x20, x0
    ldr x0, [x0, #32]
    bl fgetc
    mov w19, w0
    tbnz w0, #31, .l281_0
    ldp x8, x9, [x20, #16]
    ldr x0, [x20]
    cmp x8, x9
    b.ne .l281_1
    lsl x9, x8, #1
    cmp x8, #0
    mov w8, #256
    csel x21, x8, x9, eq
    mov x1, x21
    bl realloc
    cbz x0, .l281_2
    ldr x8, [x20, #16]
    str x0, [x20]
    str x21, [x20, #24]
.l281_1:
    add x9, x8, #1
    str x9, [x20, #16]
    strb w19, [x0, x8]
.l281_0:
    mov w0, w19
    ldp x20, x19, [sp, #16]
    ldp x30, x21, [sp], #32
    ret
.l281_2:
    ldr x1, [x20, #32]
    mov w0, w19
    bl ungetc
    mov w19, #-1
    b .l281_0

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
    b.hs .l282_0
    ldr x9, [sp, #8]
    mov x1, x19
    ldrb w0, [x9, x8]
    bl ungetc
.l282_0:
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
    cbz x22, .l301_0
    sub x1, x29, #72
    mov x0, xzr
    mov x2, #-1
    mov x3, xzr
    mov x4, xzr
    stur x22, [x29, #-72]
    bl wcsnrtombs
    mov x24, x0
    b .l301_1
.l301_0:
    mov x24, xzr
.l301_1:
    mov w23, #-1
    tbnz x25, #63, .l301_2
    tbnz x24, #63, .l301_2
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
    cbz x22, .l301_3
    add x1, x24, #1
    mov x0, xzr
    bl realloc
    cbz x0, .l301_4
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
    b .l301_5
.l301_3:
    mov x0, x21
    mov x1, x23
    mov x2, x20
    mov w3, w19
    mov w4, #1
    bl __lasm_scan_file
    mov w23, w0
    b .l301_5
.l301_4:
    mov w23, #-1
.l301_5:
    mov sp, x26
.l301_2:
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
    adrp x9, .l321_0
    add x9, x9, :lo12:.l321_0
    csinc x11, x2, xzr, ne
    csel x12, x9, x1, eq
    csel x9, xzr, x0, eq
    cbz x11, .l321_1
    ldr w10, [x8, #4]
    cbz w10, .l321_2
    ldr w15, [x8]
    mov x16, xzr
.l321_3:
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
.l321_4:
    cbz x11, .l321_5
    ldrb w17, [x12]
    and w18, w17, #0xc0
    cmp w18, #128
    b.ne .l321_6
    ubfiz w18, w15, #6, #24
    and w1, w15, #0xff000000
    cmp w10, w15, lsr #24
    orr w18, w18, w1
    bfxil w18, w17, #0, #6
    and w17, w18, #0xffffff
    b.ne .l321_7
    and w1, w10, #0xff
    lsl w15, w17, w14
    cmp w1, #3
    b.eq .l321_8
    cmp w1, #2
    b.ne .l321_7
    cmp w15, #2048
    b.lo .l321_6
    and w15, w15, #0xfffff800
    cmp w15, w16
    b.ne .l321_7
    b .l321_6
.l321_8:
    sub w15, w15, #272, lsl #12
    cmn w15, #256, lsl #12
    b.lo .l321_6
.l321_7:
    sub w10, w10, #1
    sub w14, w14, #6
    sub x11, x11, #1
    add x12, x12, #1
    mov w15, w18
    cbnz w10, .l321_4
    str xzr, [x8]
    cbz x9, .l321_9
    str w17, [x9]
    ret
.l321_1:
    mov x0, #-2
.l321_9:
    ret
.l321_2:
    ldrsb w10, [x12]
    and w13, w10, #0xff
    tbnz w10, #31, .l321_10
    cbz x9, .l321_11
    str w13, [x9]
.l321_11:
    cmp w13, #0
    cset w0, ne
    ret
.l321_5:
    mov x0, #-2
    stp w15, w13, [x8]
    ret
.l321_10:
    cmp w13, #194
    b.hs .l321_12
.l321_6:
    str xzr, [x8]
    adrp x8, __lasm_errno
    mov w9, #84
    mov x0, #-1
    str w9, [x8, :lo12:__lasm_errno]
    ret
.l321_12:
    cmp w13, #224
    b.hs .l321_13
    mov w10, #1
    b .l321_14
.l321_13:
    cmp w13, #240
    b.hs .l321_15
    mov w10, #2
    b .l321_14
.l321_15:
    cmp w13, #244
    b.hi .l321_6
    mov w10, #3
.l321_14:
    mov w14, #63
    mov w16, #1
    lsr w14, w14, w10
    and w13, w14, w13
    orr w15, w13, w10, lsl #24
    b .l321_3
    .section .rodata
.l321_0:
    .zero 1
    .balign 4

wcrtomb:
    cbz x0, .l322_0
    cmp w1, #127
    b.hi .l322_1
    strb w1, [x0]
.l322_0:
    mov w8, #1
.l322_2:
    mov x0, x8
    ret
.l322_1:
    lsr w8, w1, #16
    cmp w8, #16
    b.hi .l322_3
    and w8, w1, #0x1ff800
    mov w9, #55296
    cmp w8, w9
    b.eq .l322_3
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
.l322_4:
    lsr w11, w1, w10
    mov w12, #128
    subs x9, x9, #1
    sub w10, w10, #6
    bfxil w12, w11, #0, #6
    strb w12, [x0], #1
    b.ne .l322_4
    b .l322_2
.l322_3:
    adrp x8, __lasm_errno
    mov w9, #84
    str w9, [x8, :lo12:__lasm_errno]
    mov x8, #-1
    b .l322_2

mbrlen:
    mov x3, x2
    mov x2, x1
    mov x1, x0
    mov x0, xzr
    b mbrtowc

mbsinit:
    cbz x0, .l324_0
    ldr w8, [x0, #4]
    cmp w8, #0
    cset w0, eq
    ret
.l324_0:
    mov w0, #1
    ret

__ctype_get_mb_cur_max:
    mov w0, #4
    ret

mbtowc:
    stp x30, xzr, [sp, #-16]!
    cbz x1, .l326_0
    add x3, sp, #8
    bl mbrtowc
    cmp x0, #0
    csinv x0, x0, xzr, ge
    b .l326_1
.l326_0:
    mov w0, wzr
.l326_1:
    ldr x30, [sp], #16
    ret

mblen:
    stp x30, xzr, [sp, #-16]!
    cbz x0, .l327_0
    mov x2, x1
    mov x1, x0
    add x3, sp, #8
    mov x0, xzr
    bl mbrtowc
    cmp x0, #0
    csinv x0, x0, xzr, ge
.l327_0:
    ldr x30, [sp], #16
    ret

wctomb:
    cbz x0, .l328_0
    str x30, [sp, #-16]!
    bl wcrtomb
    ldr x30, [sp], #16
.l328_0:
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
    b.ne .l329_0
    cmp x21, x25
    b.hs .l329_0
    mov x23, x4
    mov x24, x3
    mov x20, xzr
.l329_1:
    sub x2, x25, x21
    add x0, sp, #12
    mov x1, x21
    mov x3, x23
    bl mbrtowc
    cmn x0, #2
    b.eq .l329_2
    tbnz x0, #63, .l329_3
    cbz x22, .l329_4
    ldr w8, [sp, #12]
    str w8, [x22, x20, lsl #2]
    cbnz x0, .l329_5
    b .l329_6
.l329_4:
    cbz x0, .l329_7
.l329_5:
    add x20, x20, #1
    add x21, x21, x0
    cmp x20, x24
    ccmp x22, #0, #4, hs
    b.ne .l329_0
    cmp x21, x25
    b.lo .l329_1
    b .l329_0
.l329_2:
    mov x21, x25
.l329_0:
    cbz x22, .l329_7
.l329_8:
    str x21, [x19]
.l329_7:
    mov x0, x20
    ldp x20, x19, [sp, #64]
    ldp x22, x21, [sp, #48]
    ldp x24, x23, [sp, #32]
    ldp x30, x25, [sp, #16]
    add sp, sp, #80
    ret
.l329_3:
    mov x20, #-1
    cbnz x22, .l329_8
    b .l329_7
.l329_6:
    mov x21, xzr
    b .l329_8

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
    cbz x2, .l332_0
    mov x22, x3
    mov x23, x2
    mov x20, xzr
    add x25, sp, #12
.l332_1:
    ldr w1, [x24]
    add x0, sp, #12
    bl wcrtomb
    tbnz x0, #63, .l332_2
    add x8, x0, x20
    cbz x21, .l332_3
    cmp x8, x22
    b.hi .l332_4
.l332_3:
    cbz x21, .l332_5
    cbz x0, .l332_5
    mov x9, xzr
    add x10, x21, x20
.l332_6:
    ldrb w11, [x25, x9]
    strb w11, [x10, x9]
    add x9, x9, #1
    cmp x9, x0
    b.lt .l332_6
.l332_5:
    ldr w9, [x24]
    cbz w9, .l332_7
    sub x23, x23, #1
    add x24, x24, #4
    mov x20, x8
    cbnz x23, .l332_1
    b .l332_8
.l332_0:
    mov x8, xzr
.l332_8:
    mov x20, x8
    cbnz x21, .l332_4
    b .l332_9
.l332_2:
    mov x20, #-1
    cbnz x21, .l332_4
    b .l332_9
.l332_7:
    cbz x21, .l332_9
    mov x24, xzr
.l332_4:
    str x24, [x19]
.l332_9:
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
.l339_0:
    ldr w9, [x0, x8, lsl #2]
    add x8, x8, #1
    cbnz w9, .l339_0
    sub x0, x8, #1
    ret

wcsnlen:
    cbz x1, .l340_0
    mov x8, x0
    mov x0, xzr
.l340_1:
    ldr w9, [x8, x0, lsl #2]
    cbz w9, .l340_2
    add x0, x0, #1
    cmp x1, x0
    b.ne .l340_1
    mov x0, x1
.l340_2:
    ret
.l340_0:
    mov x0, xzr
    ret

wmemcpy:
    lsl x2, x2, #2
    b memcpy

wmemmove:
    lsl x2, x2, #2
    b memmove

wmemset:
    cbz x2, .l343_0
    mov x8, x0
.l343_1:
    subs x2, x2, #1
    str w1, [x8], #4
    b.ne .l343_1
.l343_0:
    ret

wmemchr:
    cbz x2, .l344_0
.l344_1:
    ldr w8, [x0]
    cmp w8, w1
    b.eq .l344_2
    subs x2, x2, #1
    add x0, x0, #4
    b.ne .l344_1
.l344_0:
    mov x0, xzr
.l344_2:
    ret

wmemcmp:
    cbz x2, .l345_0
.l345_1:
    ldr w8, [x0]
    ldr w9, [x1]
    cmp w8, w9
    b.ne .l345_2
    subs x2, x2, #1
    add x0, x0, #4
    add x1, x1, #4
    b.ne .l345_1
.l345_0:
    mov w0, wzr
    ret
.l345_2:
    mov w8, #-1
    cneg w0, w8, hs
    ret

wcpcpy:
    ldr w8, [x1]
    str w8, [x0]
    cbz w8, .l346_0
    add x8, x1, #4
.l346_1:
    ldr w9, [x8], #4
    str w9, [x0, #4]!
    cbnz w9, .l346_1
.l346_0:
    ret

wcscpy:
    ldr w8, [x1]
    str w8, [x0]
    cbz w8, .l347_0
    add x8, x1, #4
    add x9, x0, #4
.l347_1:
    ldr w10, [x8], #4
    str w10, [x9], #4
    cbnz w10, .l347_1
.l347_0:
    ret

wcsncpy:
    mov x8, xzr
    cbz x2, .l348_0
.l348_1:
    ldr w9, [x1, x8, lsl #2]
    cbz w9, .l348_0
    str w9, [x0, x8, lsl #2]
    add x8, x8, #1
    cmp x2, x8
    b.ne .l348_1
    b .l348_2
.l348_0:
    subs x9, x2, x8
    b.ls .l348_2
    add x8, x0, x8, lsl #2
.l348_3:
    subs x9, x9, #1
    str wzr, [x8], #4
    b.ne .l348_3
.l348_2:
    ret

wcscat:
    mov x8, x0
.l349_0:
    ldr w9, [x8], #4
    cbnz w9, .l349_0
    ldr w9, [x1]
    stur w9, [x8, #-4]
    cbz w9, .l349_1
    add x9, x1, #4
.l349_2:
    ldr w10, [x9], #4
    str w10, [x8], #4
    cbnz w10, .l349_2
.l349_1:
    ret

wcsncat:
    stp x30, x21, [sp, #-32]!
    stp x20, x19, [sp, #16]
    mov x19, x0
    sub x20, x0, #4
.l350_0:
    ldr w8, [x20, #4]!
    cbnz w8, .l350_0
    mov x21, xzr
    cbz x2, .l350_1
.l350_2:
    ldr w8, [x1, x21, lsl #2]
    cbz w8, .l350_1
    add x21, x21, #1
    cmp x2, x21
    b.ne .l350_2
    mov x21, x2
.l350_1:
    lsl x2, x21, #2
    mov x0, x20
    bl memcpy
    mov x0, x19
    str wzr, [x20, x21, lsl #2]
    ldp x20, x19, [sp, #16]
    ldp x30, x21, [sp], #32
    ret

wcsncmp:
    cbz x2, .l351_0
    sub x9, x2, #1
.l351_1:
    ldr w11, [x0]
    ldr w8, [x1]
    cmp w11, w8
    b.ne .l351_2
    mov w8, wzr
    cbz w11, .l351_3
    mov x10, x9
    add x0, x0, #4
    add x1, x1, #4
    sub x9, x9, #1
    cbnz x10, .l351_1
    b .l351_3
.l351_0:
    mov w8, wzr
    b .l351_3
.l351_2:
    mov w8, #-1
    cneg w8, w8, hs
.l351_3:
    mov w0, w8
    ret

wcscmp:
    mov x9, xzr
.l352_0:
    ldr w10, [x0, x9, lsl #2]
    ldr w8, [x1, x9, lsl #2]
    cmp w10, w8
    b.ne .l352_1
    mov w8, wzr
    cbz w10, .l352_2
    cmn x9, #2
    add x9, x9, #1
    b.ne .l352_0
    b .l352_2
.l352_1:
    mov w8, #-1
    cneg w8, w8, hs
.l352_2:
    mov w0, w8
    ret

wcscoll:
    mov x9, xzr
.l353_0:
    ldr w10, [x0, x9, lsl #2]
    ldr w8, [x1, x9, lsl #2]
    cmp w10, w8
    b.ne .l353_1
    mov w8, wzr
    cbz w10, .l353_2
    cmn x9, #2
    add x9, x9, #1
    b.ne .l353_0
    b .l353_2
.l353_1:
    mov w8, #-1
    cneg w8, w8, hs
.l353_2:
    mov w0, w8
    ret

wcschr:
    ldr w8, [x0]
.l354_0:
    cmp w8, w1
    b.eq .l354_1
    cbz w8, .l354_2
    ldr w8, [x0, #4]!
    b .l354_0
.l354_2:
    mov x0, xzr
.l354_1:
    ret

wcsrchr:
    mov x8, x0
    mov x0, xzr
    mov x9, x8
.l355_0:
    ldr w10, [x9], #4
    cmp w10, w1
    csel x0, x8, x0, eq
    mov x8, x9
    cbnz w10, .l355_0
    ret

wcsspn:
    ldr w9, [x0]
    cbz w9, .l356_0
    ldr w10, [x1], #4
    mov x8, xzr
.l356_1:
    cmp w10, w9
    b.eq .l356_2
    mov x11, x1
    mov w12, w10
.l356_3:
    cbz w12, .l356_4
    ldr w12, [x11], #4
    cmp w12, w9
    b.ne .l356_3
.l356_2:
    add x8, x8, #1
    ldr w9, [x0, x8, lsl #2]
    cbnz w9, .l356_1
    b .l356_4
.l356_0:
    mov x8, xzr
.l356_4:
    mov x0, x8
    ret

wcscspn:
    ldr w9, [x0]
    cbz w9, .l357_0
    ldr w10, [x1], #4
    mov x8, xzr
.l357_1:
    cmp w10, w9
    b.eq .l357_2
    mov x11, x1
    mov w12, w10
.l357_3:
    cbz w12, .l357_4
    ldr w12, [x11], #4
    cmp w12, w9
    b.ne .l357_3
    b .l357_2
.l357_4:
    add x8, x8, #1
    ldr w9, [x0, x8, lsl #2]
    cbnz w9, .l357_1
    b .l357_2
.l357_0:
    mov x8, xzr
.l357_2:
    mov x0, x8
    ret

wcspbrk:
    ldr w9, [x0]
    cbz w9, .l358_0
    ldr w10, [x1], #4
    mov x8, xzr
.l358_1:
    cmp w10, w9
    b.eq .l358_2
    mov x11, x1
    mov w12, w10
.l358_3:
    cbz w12, .l358_4
    ldr w12, [x11], #4
    cmp w12, w9
    b.ne .l358_3
    b .l358_2
.l358_4:
    add x8, x8, #1
    ldr w9, [x0, x8, lsl #2]
    cbnz w9, .l358_1
    b .l358_2
.l358_0:
    mov x8, xzr
.l358_2:
    add x8, x0, x8, lsl #2
    ldr w9, [x8]
    cmp w9, #0
    csel x0, xzr, x8, eq
    ret

wcsstr:
    mov x8, xzr
.l359_0:
    ldr w9, [x1, x8, lsl #2]
    add x8, x8, #1
    cbnz w9, .l359_0
    cmp x8, #1
    b.ne .l359_1
.l359_2:
    ret
.l359_1:
    sub x8, x8, #2
.l359_3:
    mov x9, xzr
.l359_4:
    ldr w10, [x0, x9, lsl #2]
    ldr w11, [x1, x9, lsl #2]
    cmp w10, w11
    b.ne .l359_5
    cbz w10, .l359_2
    cmp x8, x9
    add x9, x9, #1
    b.ne .l359_4
    b .l359_2
.l359_5:
    ldr w9, [x0]
    cbz w9, .l359_6
    add x0, x0, #4
    b .l359_3
.l359_6:
    mov x0, xzr
    ret

wcstok:
    cbnz x0, .l360_0
    ldr x0, [x2]
    cbz x0, .l360_1
.l360_0:
    ldr w8, [x0]
    cbz w8, .l360_2
    ldr w9, [x1]
    mov x10, xzr
.l360_3:
    cmp w9, w8
    b.eq .l360_4
    mov w11, #4
    mov w12, w9
.l360_5:
    cbz w12, .l360_6
    ldr w12, [x1, x11]
    add x11, x11, #4
    cmp w12, w8
    b.ne .l360_5
.l360_4:
    add x10, x10, #1
    ldr w8, [x0, x10, lsl #2]
    cbnz w8, .l360_3
.l360_2:
    mov x0, xzr
    str xzr, [x2]
    ret
.l360_6:
    add x0, x0, x10, lsl #2
    ldr w10, [x1], #4
    mov x9, xzr
.l360_7:
    cmp w10, w8
    b.eq .l360_8
    mov x11, x1
    mov w12, w10
.l360_9:
    cbz w12, .l360_10
    ldr w12, [x11], #4
    cmp w12, w8
    b.ne .l360_9
    b .l360_8
.l360_10:
    add x9, x9, #1
    ldr w8, [x0, x9, lsl #2]
    cbnz w8, .l360_7
.l360_8:
    add x8, x0, x9, lsl #2
    ldr w9, [x8]
    str wzr, [x8], #4
    cmp w9, #0
    csel x8, xzr, x8, eq
    str x8, [x2]
.l360_1:
    ret

wcsdup:
    str x30, [sp, #-32]!
    stp x20, x19, [sp, #16]
    mov x19, x0
    mov x20, xzr
.l361_0:
    ldr w8, [x19, x20]
    add x20, x20, #4
    cbnz w8, .l361_0
    mov x0, x20
    bl malloc
    cbz x0, .l361_1
    mov x1, x19
    mov x2, x20
    ldp x20, x19, [sp, #16]
    ldr x30, [sp], #32
    b memcpy
.l361_1:
    ldp x20, x19, [sp, #16]
    ldr x30, [sp], #32
    ret

__lasm_in_class:
    adrp x8, __lasm_utf8
    ldr w9, [x8, :lo12:__lasm_utf8]
    mov w8, wzr
    cbz w9, .l362_0
    cmp w2, #1
    b.lt .l362_0
    mov w8, wzr
.l362_1:
    adds w9, w8, w2
    cinc w9, w9, lt
    asr w9, w9, #1
    ldr w10, [x1, w9, sxtw #2]
    cmp w10, w0
    csel w2, w9, w2, hi
    csinc w8, w8, w9, hi
    cmp w8, w2
    b.lt .l362_1
    and w8, w8, #0x1
.l362_0:
    mov w0, w8
    ret

__lasm_other_case:
    adrp x8, __lasm_utf8
    ldr w8, [x8, :lo12:__lasm_utf8]
    cbz w8, .l363_0
    cmp w2, #1
    b.lt .l363_1
    mov w8, wzr
    mov w9, #1
    mov w10, w2
.l363_2:
    adds w11, w10, w8
    cinc w11, w11, lt
    asr w11, w11, #1
    orr w12, w9, w11, lsl #2
    ldr w12, [x1, w12, sxtw #2]
    cmp w12, w0
    csinc w8, w8, w11, hs
    csel w10, w10, w11, lo
    cmp w8, w10
    b.lt .l363_2
    b .l363_3
.l363_1:
    mov w8, wzr
.l363_3:
    cmp w8, w2
    b.ge .l363_0
    lsl w8, w8, #2
    add x8, x1, w8, sxtw #2
    ldr w9, [x8]
    subs w9, w0, w9
    b.lo .l363_0
    ldr w10, [x8, #8]
    udiv w11, w9, w10
    msub w9, w11, w10, w9
    cbz w9, .l363_4
.l363_0:
    ret
.l363_4:
    ldr w8, [x8, #12]
    add w0, w8, w0
    ret

towlower:
    cmp w0, #127
    b.hi .l364_0
    sub w8, w0, #65
    add w9, w0, #32
    cmp w8, #26
    csel w0, w9, w0, lo
    ret
.l364_0:
    adrp x1, __lasm_to_lower
    add x1, x1, :lo12:__lasm_to_lower
    mov w2, #182
    b __lasm_other_case

towupper:
    cmp w0, #127
    b.hi .l365_0
    sub w8, w0, #97
    sub w9, w0, #32
    cmp w8, #26
    csel w0, w9, w0, lo
    ret
.l365_0:
    adrp x1, __lasm_to_upper
    add x1, x1, :lo12:__lasm_to_upper
    mov w2, #200
    b __lasm_other_case

iswupper:
    cmp w0, #127
    b.hi .l366_0
    sub w8, w0, #65
    cmp w8, #26
    cset w0, lo
    ret
.l366_0:
    adrp x1, __lasm_wide_upper
    add x1, x1, :lo12:__lasm_wide_upper
    mov w2, #1308
    b __lasm_in_class

iswlower:
    cmp w0, #127
    b.hi .l367_0
    sub w8, w0, #97
    cmp w8, #26
    cset w0, lo
    ret
.l367_0:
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
    b.hi .l369_0
    orr w8, w0, #0x20
    sub w8, w8, #97
    cmp w8, #26
    cset w0, lo
    ret
.l369_0:
    adrp x1, __lasm_wide_alpha
    add x1, x1, :lo12:__lasm_wide_alpha
    mov w2, #1544
    b __lasm_in_class

iswalnum:
    sub w8, w0, #58
    cmn w8, #11
    b.hi .l370_0
    cmp w0, #127
    b.hi .l370_1
    orr w8, w0, #0x20
    sub w8, w8, #97
    cmp w8, #26
    cset w0, lo
    ret
.l370_0:
    mov w0, #1
    ret
.l370_1:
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
    b.lo .l372_0
    adrp x8, __lasm_utf8
    ldr w8, [x8, :lo12:__lasm_utf8]
    cbz w8, .l372_0
    mov w8, #5760
    cmp w0, w8
    b.eq .l372_1
    mov w8, #8199
    cmp w0, w8
    b.eq .l372_2
    sub w8, w0, #2, lsl #12
    cmp w8, #11
    b.hs .l372_2
.l372_1:
    mov w8, #1
    b .l372_3
.l372_0:
    sub w8, w0, #9
    cmp w0, #32
    ccmp w8, #5, #0, ne
    cset w8, lo
.l372_3:
    mov w0, w8
    ret
.l372_2:
    mov w8, #-8232
    add w9, w0, w8
    mov w8, #1
    cmp w9, #55
    b.hi .l372_4
    mov w10, #1
    lsl x9, x10, x9
    mov x10, #3
    movk x10, #128, lsl #48
    tst x9, x10
    b.ne .l372_3
.l372_4:
    cmp w0, #3, lsl #12
    b.eq .l372_3
    mov w8, wzr
    b .l372_3

iswblank:
    stp x30, x19, [sp, #-16]!
    mov w19, w0
    cmp w0, #127
    b.hi .l373_0
    cmp w19, #32
    ccmp w19, #9, #4, ne
    cset w0, eq
    b .l373_1
.l373_0:
    mov w0, w19
    bl iswspace
    mov w8, #4116
    cmp w8, w19, lsr #1
    ccmp w0, #0, #4, ne
    cset w0, ne
.l373_1:
    ldp x30, x19, [sp], #16
    ret

iswcntrl:
    cmp w0, #32
    mov w8, #1
    b.lo .l374_0
    cmp w0, #127
    b.eq .l374_0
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
.l374_0:
    mov w0, w8
    ret

iswgraph:
    cmp w0, #127
    b.hi .l375_0
    sub w8, w0, #33
    cmp w8, #94
    cset w0, lo
    ret
.l375_0:
    adrp x1, __lasm_wide_graph
    add x1, x1, :lo12:__lasm_wide_graph
    mov w2, #1426
    b __lasm_in_class

iswprint:
    stp x30, x19, [sp, #-16]!
    mov w19, w0
    cmp w0, #127
    b.hi .l376_0
    sub w8, w19, #32
    cmp w8, #95
    cset w0, lo
    b .l376_1
.l376_0:
    adrp x1, __lasm_wide_graph
    add x1, x1, :lo12:__lasm_wide_graph
    mov w0, w19
    mov w2, #1426
    bl __lasm_in_class
    cbz w0, .l376_2
    mov w0, #1
.l376_1:
    ldp x30, x19, [sp], #16
    ret
.l376_2:
    mov w0, w19
    ldp x30, x19, [sp], #16
    b iswblank

iswpunct:
    stp x30, x19, [sp, #-16]!
    mov w19, w0
    cmp w0, #127
    b.hi .l377_0
    sub w8, w19, #33
    cmp w8, #94
    cset w0, lo
    cbnz w0, .l377_1
    b .l377_2
.l377_0:
    adrp x1, __lasm_wide_graph
    add x1, x1, :lo12:__lasm_wide_graph
    mov w0, w19
    mov w2, #1426
    bl __lasm_in_class
    cbz w0, .l377_2
.l377_1:
    mov w0, w19
    bl iswalnum
    eor w0, w0, #0x1
.l377_2:
    ldp x30, x19, [sp], #16
    ret

wcwidth:
    stp x30, x19, [sp, #-16]!
    mov w19, w0
    cmp w0, #127
    b.hi .l378_0
    sub w8, w19, #32
    cmp w19, #0
    csetm w9, ne
    cmp w8, #95
    csinc w0, w9, wzr, hs
    b .l378_1
.l378_0:
    adrp x1, __lasm_wide_none
    add x1, x1, :lo12:__lasm_wide_none
    mov w0, w19
    mov w2, #712
    bl __lasm_in_class
    cbz w0, .l378_2
    mov w0, wzr
    b .l378_1
.l378_2:
    adrp x1, __lasm_wide_double
    add x1, x1, :lo12:__lasm_wide_double
    mov w0, w19
    mov w2, #254
    bl __lasm_in_class
    cbz w0, .l378_3
    mov w0, #2
    b .l378_1
.l378_3:
    mov w0, w19
    bl iswprint
    mov w8, #-1
    cmp w0, #0
    cneg w0, w8, ne
.l378_1:
    ldp x30, x19, [sp], #16
    ret

wcswidth:
    stp x30, x21, [sp, #-32]!
    stp x20, x19, [sp, #16]
    cbz x1, .l379_0
    mov x20, x1
    mov x21, x0
    mov w19, wzr
.l379_1:
    ldr w0, [x21]
    cbz w0, .l379_2
    bl wcwidth
    tbnz w0, #31, .l379_3
    sub x20, x20, #1
    add w19, w0, w19
    add x21, x21, #4
    cbnz x20, .l379_1
    b .l379_2
.l379_0:
    mov w19, wzr
    b .l379_2
.l379_3:
    mov w19, #-1
.l379_2:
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
.l380_0:
    mov x0, x20
    mov x1, x21
    bl strcmp
    cbz w0, .l380_1
    add x19, x19, #1
    add x21, x21, #8
    cmp x19, #13
    b.ne .l380_0
    mov x19, xzr
.l380_1:
    mov x0, x19
    ldp x20, x19, [sp, #16]
    ldp x30, x21, [sp], #32
    ret

iswctype:
    cmp x1, #6
    mov w8, wzr
    b.gt .l381_0
    cmp x1, #3
    b.gt .l381_1
    cmp x1, #1
    b.eq .l381_2
    cmp x1, #2
    b.eq .l381_3
    cmp x1, #3
    b.ne .l381_4
    b iswblank
.l381_0:
    cmp x1, #9
    b.gt .l381_5
    cmp x1, #7
    b.eq .l381_6
    cmp x1, #8
    b.eq .l381_7
    cmp x1, #9
    b.ne .l381_4
    b iswpunct
.l381_1:
    cmp x1, #4
    b.eq .l381_8
    cmp x1, #5
    b.eq .l381_9
    cmp x1, #6
    b.ne .l381_4
    cmp w0, #127
    b.hi .l381_10
    sub w8, w0, #33
    cmp w8, #94
    b .l381_11
.l381_5:
    cmp x1, #10
    b.eq .l381_12
    cmp x1, #11
    b.eq .l381_13
    cmp x1, #12
    b.ne .l381_4
    sub w8, w0, #48
    orr w9, w0, #0x20
    sub w9, w9, #97
    cmp w8, #10
    ccmp w9, #6, #0, hs
    b .l381_11
.l381_2:
    b iswalnum
.l381_6:
    cmp w0, #127
    b.hi .l381_14
    sub w8, w0, #97
    b .l381_15
.l381_8:
    cmp w0, #32
    mov w8, #1
    b.lo .l381_4
    cmp w0, #127
    b.eq .l381_4
    adrp x8, __lasm_utf8
    ldr w8, [x8, :lo12:__lasm_utf8]
    cbz w8, .l381_4
    and w8, w0, #0xffffffe0
    lsr w9, w0, #1
    cmp w8, #128
    mov w8, #4116
    ccmp w8, w9, #4, ne
    cset w8, eq
    b .l381_4
.l381_12:
    b iswspace
.l381_3:
    cmp w0, #127
    b.hi .l381_16
    orr w8, w0, #0x20
    sub w8, w8, #97
    b .l381_15
.l381_7:
    b iswprint
.l381_9:
    sub w8, w0, #48
    cmp w8, #10
    b .l381_11
.l381_13:
    cmp w0, #127
    b.hi .l381_17
    sub w8, w0, #65
.l381_15:
    cmp w8, #26
.l381_11:
    cset w8, lo
.l381_4:
    mov w0, w8
    ret
.l381_10:
    adrp x1, __lasm_wide_graph
    add x1, x1, :lo12:__lasm_wide_graph
    mov w2, #1426
    b __lasm_in_class
.l381_14:
    adrp x1, __lasm_wide_lower
    add x1, x1, :lo12:__lasm_wide_lower
    mov w2, #1342
    b __lasm_in_class
.l381_16:
    adrp x1, __lasm_wide_alpha
    add x1, x1, :lo12:__lasm_wide_alpha
    mov w2, #1544
    b __lasm_in_class
.l381_17:
    adrp x1, __lasm_wide_upper
    add x1, x1, :lo12:__lasm_wide_upper
    mov w2, #1308
    b __lasm_in_class

wctrans:
    stp x30, x19, [sp, #-16]!
    adrp x1, .l382_0
    add x1, x1, :lo12:.l382_0
    mov x19, x0
    bl strcmp
    cbz w0, .l382_1
    adrp x1, .l382_2
    add x1, x1, :lo12:.l382_2
    mov x0, x19
    bl strcmp
    cmp w0, #0
    cset w8, eq
    ubfiz x0, x8, #1, #32
    b .l382_3
.l382_1:
    mov w0, #1
.l382_3:
    ldp x30, x19, [sp], #16
    ret
    .section .rodata
.l382_0:
    .asciz "tolower"
.l382_2:
    .asciz "toupper"
    .balign 4

towctrans:
    cmp x1, #2
    b.eq .l383_0
    cmp x1, #1
    b.ne .l383_1
    cmp w0, #127
    b.hi .l383_2
    sub w8, w0, #65
    add w9, w0, #32
    b .l383_3
.l383_0:
    cmp w0, #127
    b.hi .l383_4
    sub w8, w0, #97
    sub w9, w0, #32
.l383_3:
    cmp w8, #26
    csel w0, w9, w0, lo
.l383_1:
    ret
.l383_2:
    adrp x1, __lasm_to_lower
    add x1, x1, :lo12:__lasm_to_lower
    mov w2, #182
    b __lasm_other_case
.l383_4:
    adrp x1, __lasm_to_upper
    add x1, x1, :lo12:__lasm_to_upper
    mov w2, #200
    b __lasm_other_case

wcscasecmp:
    str x30, [sp, #-48]!
    stp x22, x21, [sp, #16]
    adrp x21, __lasm_to_lower
    add x21, x21, :lo12:__lasm_to_lower
    stp x20, x19, [sp, #32]
    mov x19, x1
    mov x20, x0
.l384_0:
    ldr w0, [x20]
    cmp w0, #127
    b.hi .l384_1
    sub w8, w0, #65
    add w9, w0, #32
    cmp w8, #26
    csel w22, w9, w0, lo
    b .l384_2
.l384_1:
    mov x1, x21
    mov w2, #182
    bl __lasm_other_case
    mov w22, w0
.l384_2:
    ldr w0, [x19]
    cmp w0, #127
    b.hi .l384_3
    sub w8, w0, #65
    add w9, w0, #32
    cmp w8, #26
    csel w0, w9, w0, lo
    b .l384_4
.l384_3:
    mov x1, x21
    mov w2, #182
    bl __lasm_other_case
.l384_4:
    cmp w22, w0
    b.ne .l384_5
    cbz w22, .l384_6
    add x20, x20, #4
    add x19, x19, #4
    b .l384_0
.l384_5:
    mov w8, #-1
    cneg w0, w8, hs
    b .l384_7
.l384_6:
    mov w0, wzr
.l384_7:
    ldp x20, x19, [sp, #32]
    ldp x22, x21, [sp, #16]
    ldr x30, [sp], #48
    ret

wcstol:
    stp x29, x30, [sp, #-80]!
    str x25, [sp, #16]
    mov x25, #107
    mov x29, sp
    stp x24, x23, [sp, #32]
    mov x23, xzr
    mov w24, #1
    stp x22, x21, [sp, #48]
    mov w21, w2
    movk x25, #128, lsl #48
    stp x20, x19, [sp, #64]
    mov x19, x1
    mov x20, x0
.l385_0:
    ldr w22, [x20, x23, lsl #2]
    cmp w22, #127
    b.hi .l385_1
    sub w8, w22, #58
    cmn w8, #11
    b.hi .l385_2
    orr w8, w22, #0x20
    sub w8, w8, #123
    cmn w8, #27
    b.hi .l385_2
.l385_1:
    mov w0, w22
    bl iswspace
    cbnz w0, .l385_2
    sub w8, w22, #40
    cmp w8, #55
    b.hi .l385_3
    lsl x8, x24, x8
    tst x8, x25
    b.eq .l385_3
.l385_2:
    add x23, x23, #1
    b .l385_0
.l385_3:
    add x9, x23, #16
    mov x8, sp
    and x9, x9, #0xfffffffffffffff0
    sub x22, x8, x9
    mov sp, x22
    cbz x23, .l385_4
    mov x8, xzr
.l385_5:
    ldr w9, [x20, x8, lsl #2]
    strb w9, [x22, x8]
    add x8, x8, #1
    cmp x23, x8
    b.ne .l385_5
.l385_4:
    add x1, x29, #24
    mov x0, x22
    mov w2, w21
    strb wzr, [x22, x23]
    bl strtol
    cbz x19, .l385_6
    ldr x8, [x29, #24]
    sub x8, x8, x22
    add x8, x20, x8, lsl #2
    str x8, [x19]
.l385_6:
    mov sp, x29
    ldp x20, x19, [sp, #64]
    ldr x25, [sp, #16]
    ldp x22, x21, [sp, #48]
    ldp x24, x23, [sp, #32]
    ldp x29, x30, [sp], #80
    ret

__isoc23_wcstol:
    stp x29, x30, [sp, #-80]!
    str x25, [sp, #16]
    mov x25, #107
    mov x29, sp
    stp x24, x23, [sp, #32]
    mov x23, xzr
    mov w24, #1
    stp x22, x21, [sp, #48]
    mov w21, w2
    movk x25, #128, lsl #48
    stp x20, x19, [sp, #64]
    mov x19, x1
    mov x20, x0
.l386_0:
    ldr w22, [x20, x23, lsl #2]
    cmp w22, #127
    b.hi .l386_1
    sub w8, w22, #58
    cmn w8, #11
    b.hi .l386_2
    orr w8, w22, #0x20
    sub w8, w8, #123
    cmn w8, #27
    b.hi .l386_2
.l386_1:
    mov w0, w22
    bl iswspace
    cbnz w0, .l386_2
    sub w8, w22, #40
    cmp w8, #55
    b.hi .l386_3
    lsl x8, x24, x8
    tst x8, x25
    b.eq .l386_3
.l386_2:
    add x23, x23, #1
    b .l386_0
.l386_3:
    add x9, x23, #16
    mov x8, sp
    and x9, x9, #0xfffffffffffffff0
    sub x22, x8, x9
    mov sp, x22
    cbz x23, .l386_4
    mov x8, xzr
.l386_5:
    ldr w9, [x20, x8, lsl #2]
    strb w9, [x22, x8]
    add x8, x8, #1
    cmp x23, x8
    b.ne .l386_5
.l386_4:
    add x1, x29, #24
    mov x0, x22
    mov w2, w21
    strb wzr, [x22, x23]
    bl __isoc23_strtol
    cbz x19, .l386_6
    ldr x8, [x29, #24]
    sub x8, x8, x22
    add x8, x20, x8, lsl #2
    str x8, [x19]
.l386_6:
    mov sp, x29
    ldp x20, x19, [sp, #64]
    ldr x25, [sp, #16]
    ldp x22, x21, [sp, #48]
    ldp x24, x23, [sp, #32]
    ldp x29, x30, [sp], #80
    ret

wcstoul:
    stp x29, x30, [sp, #-80]!
    str x25, [sp, #16]
    mov x25, #107
    mov x29, sp
    stp x24, x23, [sp, #32]
    mov x23, xzr
    mov w24, #1
    stp x22, x21, [sp, #48]
    mov w21, w2
    movk x25, #128, lsl #48
    stp x20, x19, [sp, #64]
    mov x19, x1
    mov x20, x0
.l387_0:
    ldr w22, [x20, x23, lsl #2]
    cmp w22, #127
    b.hi .l387_1
    sub w8, w22, #58
    cmn w8, #11
    b.hi .l387_2
    orr w8, w22, #0x20
    sub w8, w8, #123
    cmn w8, #27
    b.hi .l387_2
.l387_1:
    mov w0, w22
    bl iswspace
    cbnz w0, .l387_2
    sub w8, w22, #40
    cmp w8, #55
    b.hi .l387_3
    lsl x8, x24, x8
    tst x8, x25
    b.eq .l387_3
.l387_2:
    add x23, x23, #1
    b .l387_0
.l387_3:
    add x9, x23, #16
    mov x8, sp
    and x9, x9, #0xfffffffffffffff0
    sub x22, x8, x9
    mov sp, x22
    cbz x23, .l387_4
    mov x8, xzr
.l387_5:
    ldr w9, [x20, x8, lsl #2]
    strb w9, [x22, x8]
    add x8, x8, #1
    cmp x23, x8
    b.ne .l387_5
.l387_4:
    add x1, x29, #24
    mov x0, x22
    mov w2, w21
    strb wzr, [x22, x23]
    bl strtoul
    cbz x19, .l387_6
    ldr x8, [x29, #24]
    sub x8, x8, x22
    add x8, x20, x8, lsl #2
    str x8, [x19]
.l387_6:
    mov sp, x29
    ldp x20, x19, [sp, #64]
    ldr x25, [sp, #16]
    ldp x22, x21, [sp, #48]
    ldp x24, x23, [sp, #32]
    ldp x29, x30, [sp], #80
    ret

__isoc23_wcstoul:
    stp x29, x30, [sp, #-80]!
    str x25, [sp, #16]
    mov x25, #107
    mov x29, sp
    stp x24, x23, [sp, #32]
    mov x23, xzr
    mov w24, #1
    stp x22, x21, [sp, #48]
    mov w21, w2
    movk x25, #128, lsl #48
    stp x20, x19, [sp, #64]
    mov x19, x1
    mov x20, x0
.l388_0:
    ldr w22, [x20, x23, lsl #2]
    cmp w22, #127
    b.hi .l388_1
    sub w8, w22, #58
    cmn w8, #11
    b.hi .l388_2
    orr w8, w22, #0x20
    sub w8, w8, #123
    cmn w8, #27
    b.hi .l388_2
.l388_1:
    mov w0, w22
    bl iswspace
    cbnz w0, .l388_2
    sub w8, w22, #40
    cmp w8, #55
    b.hi .l388_3
    lsl x8, x24, x8
    tst x8, x25
    b.eq .l388_3
.l388_2:
    add x23, x23, #1
    b .l388_0
.l388_3:
    add x9, x23, #16
    mov x8, sp
    and x9, x9, #0xfffffffffffffff0
    sub x22, x8, x9
    mov sp, x22
    cbz x23, .l388_4
    mov x8, xzr
.l388_5:
    ldr w9, [x20, x8, lsl #2]
    strb w9, [x22, x8]
    add x8, x8, #1
    cmp x23, x8
    b.ne .l388_5
.l388_4:
    add x1, x29, #24
    mov x0, x22
    mov w2, w21
    strb wzr, [x22, x23]
    bl __isoc23_strtoul
    cbz x19, .l388_6
    ldr x8, [x29, #24]
    sub x8, x8, x22
    add x8, x20, x8, lsl #2
    str x8, [x19]
.l388_6:
    mov sp, x29
    ldp x20, x19, [sp, #64]
    ldr x25, [sp, #16]
    ldp x22, x21, [sp, #48]
    ldp x24, x23, [sp, #32]
    ldp x29, x30, [sp], #80
    ret

wcstoll:
    stp x29, x30, [sp, #-80]!
    str x25, [sp, #16]
    mov x25, #107
    mov x29, sp
    stp x24, x23, [sp, #32]
    mov x23, xzr
    mov w24, #1
    stp x22, x21, [sp, #48]
    mov w21, w2
    movk x25, #128, lsl #48
    stp x20, x19, [sp, #64]
    mov x19, x1
    mov x20, x0
.l389_0:
    ldr w22, [x20, x23, lsl #2]
    cmp w22, #127
    b.hi .l389_1
    sub w8, w22, #58
    cmn w8, #11
    b.hi .l389_2
    orr w8, w22, #0x20
    sub w8, w8, #123
    cmn w8, #27
    b.hi .l389_2
.l389_1:
    mov w0, w22
    bl iswspace
    cbnz w0, .l389_2
    sub w8, w22, #40
    cmp w8, #55
    b.hi .l389_3
    lsl x8, x24, x8
    tst x8, x25
    b.eq .l389_3
.l389_2:
    add x23, x23, #1
    b .l389_0
.l389_3:
    add x9, x23, #16
    mov x8, sp
    and x9, x9, #0xfffffffffffffff0
    sub x22, x8, x9
    mov sp, x22
    cbz x23, .l389_4
    mov x8, xzr
.l389_5:
    ldr w9, [x20, x8, lsl #2]
    strb w9, [x22, x8]
    add x8, x8, #1
    cmp x23, x8
    b.ne .l389_5
.l389_4:
    add x1, x29, #24
    mov x0, x22
    mov w2, w21
    strb wzr, [x22, x23]
    bl strtoll
    cbz x19, .l389_6
    ldr x8, [x29, #24]
    sub x8, x8, x22
    add x8, x20, x8, lsl #2
    str x8, [x19]
.l389_6:
    mov sp, x29
    ldp x20, x19, [sp, #64]
    ldr x25, [sp, #16]
    ldp x22, x21, [sp, #48]
    ldp x24, x23, [sp, #32]
    ldp x29, x30, [sp], #80
    ret

__isoc23_wcstoll:
    stp x29, x30, [sp, #-80]!
    str x25, [sp, #16]
    mov x25, #107
    mov x29, sp
    stp x24, x23, [sp, #32]
    mov x23, xzr
    mov w24, #1
    stp x22, x21, [sp, #48]
    mov w21, w2
    movk x25, #128, lsl #48
    stp x20, x19, [sp, #64]
    mov x19, x1
    mov x20, x0
.l390_0:
    ldr w22, [x20, x23, lsl #2]
    cmp w22, #127
    b.hi .l390_1
    sub w8, w22, #58
    cmn w8, #11
    b.hi .l390_2
    orr w8, w22, #0x20
    sub w8, w8, #123
    cmn w8, #27
    b.hi .l390_2
.l390_1:
    mov w0, w22
    bl iswspace
    cbnz w0, .l390_2
    sub w8, w22, #40
    cmp w8, #55
    b.hi .l390_3
    lsl x8, x24, x8
    tst x8, x25
    b.eq .l390_3
.l390_2:
    add x23, x23, #1
    b .l390_0
.l390_3:
    add x9, x23, #16
    mov x8, sp
    and x9, x9, #0xfffffffffffffff0
    sub x22, x8, x9
    mov sp, x22
    cbz x23, .l390_4
    mov x8, xzr
.l390_5:
    ldr w9, [x20, x8, lsl #2]
    strb w9, [x22, x8]
    add x8, x8, #1
    cmp x23, x8
    b.ne .l390_5
.l390_4:
    add x1, x29, #24
    mov x0, x22
    mov w2, w21
    strb wzr, [x22, x23]
    bl __isoc23_strtoll
    cbz x19, .l390_6
    ldr x8, [x29, #24]
    sub x8, x8, x22
    add x8, x20, x8, lsl #2
    str x8, [x19]
.l390_6:
    mov sp, x29
    ldp x20, x19, [sp, #64]
    ldr x25, [sp, #16]
    ldp x22, x21, [sp, #48]
    ldp x24, x23, [sp, #32]
    ldp x29, x30, [sp], #80
    ret

wcstoull:
    stp x29, x30, [sp, #-80]!
    str x25, [sp, #16]
    mov x25, #107
    mov x29, sp
    stp x24, x23, [sp, #32]
    mov x23, xzr
    mov w24, #1
    stp x22, x21, [sp, #48]
    mov w21, w2
    movk x25, #128, lsl #48
    stp x20, x19, [sp, #64]
    mov x19, x1
    mov x20, x0
.l391_0:
    ldr w22, [x20, x23, lsl #2]
    cmp w22, #127
    b.hi .l391_1
    sub w8, w22, #58
    cmn w8, #11
    b.hi .l391_2
    orr w8, w22, #0x20
    sub w8, w8, #123
    cmn w8, #27
    b.hi .l391_2
.l391_1:
    mov w0, w22
    bl iswspace
    cbnz w0, .l391_2
    sub w8, w22, #40
    cmp w8, #55
    b.hi .l391_3
    lsl x8, x24, x8
    tst x8, x25
    b.eq .l391_3
.l391_2:
    add x23, x23, #1
    b .l391_0
.l391_3:
    add x9, x23, #16
    mov x8, sp
    and x9, x9, #0xfffffffffffffff0
    sub x22, x8, x9
    mov sp, x22
    cbz x23, .l391_4
    mov x8, xzr
.l391_5:
    ldr w9, [x20, x8, lsl #2]
    strb w9, [x22, x8]
    add x8, x8, #1
    cmp x23, x8
    b.ne .l391_5
.l391_4:
    add x1, x29, #24
    mov x0, x22
    mov w2, w21
    strb wzr, [x22, x23]
    bl strtoull
    cbz x19, .l391_6
    ldr x8, [x29, #24]
    sub x8, x8, x22
    add x8, x20, x8, lsl #2
    str x8, [x19]
.l391_6:
    mov sp, x29
    ldp x20, x19, [sp, #64]
    ldr x25, [sp, #16]
    ldp x22, x21, [sp, #48]
    ldp x24, x23, [sp, #32]
    ldp x29, x30, [sp], #80
    ret

__isoc23_wcstoull:
    stp x29, x30, [sp, #-80]!
    str x25, [sp, #16]
    mov x25, #107
    mov x29, sp
    stp x24, x23, [sp, #32]
    mov x23, xzr
    mov w24, #1
    stp x22, x21, [sp, #48]
    mov w21, w2
    movk x25, #128, lsl #48
    stp x20, x19, [sp, #64]
    mov x19, x1
    mov x20, x0
.l392_0:
    ldr w22, [x20, x23, lsl #2]
    cmp w22, #127
    b.hi .l392_1
    sub w8, w22, #58
    cmn w8, #11
    b.hi .l392_2
    orr w8, w22, #0x20
    sub w8, w8, #123
    cmn w8, #27
    b.hi .l392_2
.l392_1:
    mov w0, w22
    bl iswspace
    cbnz w0, .l392_2
    sub w8, w22, #40
    cmp w8, #55
    b.hi .l392_3
    lsl x8, x24, x8
    tst x8, x25
    b.eq .l392_3
.l392_2:
    add x23, x23, #1
    b .l392_0
.l392_3:
    add x9, x23, #16
    mov x8, sp
    and x9, x9, #0xfffffffffffffff0
    sub x22, x8, x9
    mov sp, x22
    cbz x23, .l392_4
    mov x8, xzr
.l392_5:
    ldr w9, [x20, x8, lsl #2]
    strb w9, [x22, x8]
    add x8, x8, #1
    cmp x23, x8
    b.ne .l392_5
.l392_4:
    add x1, x29, #24
    mov x0, x22
    mov w2, w21
    strb wzr, [x22, x23]
    bl __isoc23_strtoull
    cbz x19, .l392_6
    ldr x8, [x29, #24]
    sub x8, x8, x22
    add x8, x20, x8, lsl #2
    str x8, [x19]
.l392_6:
    mov sp, x29
    ldp x20, x19, [sp, #64]
    ldr x25, [sp, #16]
    ldp x22, x21, [sp, #48]
    ldp x24, x23, [sp, #32]
    ldp x29, x30, [sp], #80
    ret

wcstof:
    stp x29, x30, [sp, #-64]!
    stp x24, x23, [sp, #16]
    mov x29, sp
    stp x22, x21, [sp, #32]
    stp x20, x19, [sp, #48]
    sub sp, sp, #16
    mov x24, #107
    mov x19, x1
    mov x20, x0
    mov x22, xzr
    mov w23, #1
    movk x24, #128, lsl #48
.l393_0:
    ldr w21, [x20, x22, lsl #2]
    cmp w21, #127
    b.hi .l393_1
    sub w8, w21, #58
    cmn w8, #11
    b.hi .l393_2
    orr w8, w21, #0x20
    sub w8, w8, #123
    cmn w8, #27
    b.hi .l393_2
.l393_1:
    mov w0, w21
    bl iswspace
    cbnz w0, .l393_2
    sub w8, w21, #40
    cmp w8, #55
    b.hi .l393_3
    lsl x8, x23, x8
    tst x8, x24
    b.eq .l393_3
.l393_2:
    add x22, x22, #1
    b .l393_0
.l393_3:
    add x9, x22, #16
    mov x8, sp
    and x9, x9, #0xfffffffffffffff0
    sub x21, x8, x9
    mov sp, x21
    cbz x22, .l393_4
    mov x8, xzr
.l393_5:
    ldr w9, [x20, x8, lsl #2]
    strb w9, [x21, x8]
    add x8, x8, #1
    cmp x22, x8
    b.ne .l393_5
.l393_4:
    sub x1, x29, #8
    mov x0, x21
    strb wzr, [x21, x22]
    bl strtof
    cbz x19, .l393_6
    ldur x8, [x29, #-8]
    sub x8, x8, x21
    add x8, x20, x8, lsl #2
    str x8, [x19]
.l393_6:
    mov sp, x29
    ldp x20, x19, [sp, #48]
    ldp x22, x21, [sp, #32]
    ldp x24, x23, [sp, #16]
    ldp x29, x30, [sp], #64
    ret

wcstod:
    stp x29, x30, [sp, #-64]!
    stp x24, x23, [sp, #16]
    mov x29, sp
    stp x22, x21, [sp, #32]
    stp x20, x19, [sp, #48]
    sub sp, sp, #16
    mov x24, #107
    mov x19, x1
    mov x20, x0
    mov x22, xzr
    mov w23, #1
    movk x24, #128, lsl #48
.l394_0:
    ldr w21, [x20, x22, lsl #2]
    cmp w21, #127
    b.hi .l394_1
    sub w8, w21, #58
    cmn w8, #11
    b.hi .l394_2
    orr w8, w21, #0x20
    sub w8, w8, #123
    cmn w8, #27
    b.hi .l394_2
.l394_1:
    mov w0, w21
    bl iswspace
    cbnz w0, .l394_2
    sub w8, w21, #40
    cmp w8, #55
    b.hi .l394_3
    lsl x8, x23, x8
    tst x8, x24
    b.eq .l394_3
.l394_2:
    add x22, x22, #1
    b .l394_0
.l394_3:
    add x9, x22, #16
    mov x8, sp
    and x9, x9, #0xfffffffffffffff0
    sub x21, x8, x9
    mov sp, x21
    cbz x22, .l394_4
    mov x8, xzr
.l394_5:
    ldr w9, [x20, x8, lsl #2]
    strb w9, [x21, x8]
    add x8, x8, #1
    cmp x22, x8
    b.ne .l394_5
.l394_4:
    sub x1, x29, #8
    mov x0, x21
    strb wzr, [x21, x22]
    bl strtod
    cbz x19, .l394_6
    ldur x8, [x29, #-8]
    sub x8, x8, x21
    add x8, x20, x8, lsl #2
    str x8, [x19]
.l394_6:
    mov sp, x29
    ldp x20, x19, [sp, #48]
    ldp x22, x21, [sp, #32]
    ldp x24, x23, [sp, #16]
    ldp x29, x30, [sp], #64
    ret

wcstold:
    stp x29, x30, [sp, #-64]!
    stp x24, x23, [sp, #16]
    mov x29, sp
    stp x22, x21, [sp, #32]
    stp x20, x19, [sp, #48]
    sub sp, sp, #16
    mov x24, #107
    mov x19, x1
    mov x20, x0
    mov x22, xzr
    mov w23, #1
    movk x24, #128, lsl #48
.l395_0:
    ldr w21, [x20, x22, lsl #2]
    cmp w21, #127
    b.hi .l395_1
    sub w8, w21, #58
    cmn w8, #11
    b.hi .l395_2
    orr w8, w21, #0x20
    sub w8, w8, #123
    cmn w8, #27
    b.hi .l395_2
.l395_1:
    mov w0, w21
    bl iswspace
    cbnz w0, .l395_2
    sub w8, w21, #40
    cmp w8, #55
    b.hi .l395_3
    lsl x8, x23, x8
    tst x8, x24
    b.eq .l395_3
.l395_2:
    add x22, x22, #1
    b .l395_0
.l395_3:
    add x9, x22, #16
    mov x8, sp
    and x9, x9, #0xfffffffffffffff0
    sub x21, x8, x9
    mov sp, x21
    cbz x22, .l395_4
    mov x8, xzr
.l395_5:
    ldr w9, [x20, x8, lsl #2]
    strb w9, [x21, x8]
    add x8, x8, #1
    cmp x22, x8
    b.ne .l395_5
.l395_4:
    sub x1, x29, #8
    mov x0, x21
    strb wzr, [x21, x22]
    bl strtold
    cbz x19, .l395_6
    ldur x8, [x29, #-8]
    sub x8, x8, x21
    add x8, x20, x8, lsl #2
    str x8, [x19]
.l395_6:
    mov sp, x29
    ldp x20, x19, [sp, #48]
    ldp x22, x21, [sp, #32]
    ldp x24, x23, [sp, #16]
    ldp x29, x30, [sp], #64
    ret

fgetwc:
    sub sp, sp, #32
    stp x30, x19, [sp, #16]
    mov x19, x0
    str xzr, [sp, #8]
.l396_0:
    mov x0, x19
    bl fgetc
    tbnz w0, #31, .l396_1
    strb w0, [sp]
    add x0, sp, #4
    mov x1, sp
    add x3, sp, #8
    mov w2, #1
    bl mbrtowc
    tbz x0, #63, .l396_2
    cmn x0, #1
    b.ne .l396_0
    b .l396_3
.l396_1:
    ldr w8, [sp, #12]
    cbz w8, .l396_3
    adrp x8, __lasm_errno
    mov w9, #84
    str w9, [x8, :lo12:__lasm_errno]
.l396_3:
    mov w0, #-1
    b .l396_4
.l396_2:
    ldr w0, [sp, #4]
.l396_4:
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
.l399_0:
    cmp x21, x22
    b.eq .l399_1
    mov x0, x20
    bl fgetwc
    cmn w0, #1
    b.eq .l399_2
    add x8, x22, #1
    cmp w0, #10
    str w0, [x19, x22, lsl #2]
    mov x22, x8
    b.ne .l399_0
    mov w21, w8
.l399_1:
    cbz w21, .l399_3
.l399_4:
    str wzr, [x19, w21, sxtw #2]
    b .l399_5
.l399_2:
    mov w21, w22
    cbnz w21, .l399_4
.l399_3:
    mov x19, xzr
.l399_5:
    mov x0, x19
    ldp x20, x19, [sp, #32]
    ldp x22, x21, [sp, #16]
    ldr x30, [sp], #48
    ret

ungetwc:
    cmp w0, #127
    b.hi .l400_0
    stp x30, x19, [sp, #-16]!
    mov w19, w0
    bl ungetc
    cmp w0, #0
    csinv w0, w19, wzr, ge
    ldp x30, x19, [sp], #16
    ret
.l400_0:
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
    b.lt .l401_0
    mov x21, x0
    add x0, sp, #12
    mov w1, #1
    mov x2, x21
    mov x3, x20
    bl fwrite
    cmp x0, x21
    csinv w0, w19, wzr, eq
    b .l401_1
.l401_0:
    mov w0, #-1
.l401_1:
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
    cbz x0, .l404_0
    mov x19, x1
.l404_1:
    add x0, sp, #8
    add x1, sp, #264
    mov x2, #-1
    mov w3, #256
    bl wcsnrtombs
    tbnz x0, #63, .l404_2
    mov x20, x0
    add x0, sp, #8
    mov w1, #1
    mov x2, x20
    mov x3, x19
    bl fwrite
    cmp x0, x20
    b.ne .l404_2
    ldr x8, [sp, #264]
    cbnz x8, .l404_1
.l404_0:
    mov w0, #1
    b .l404_3
.l404_2:
    mov w0, #-1
.l404_3:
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

localeconv:
    adrp x0, __lasm_conventions
    add x0, x0, :lo12:__lasm_conventions
    ret

setlocale:
    stp x30, x27, [sp, #-80]!
    cmp w0, #12
    stp x26, x25, [sp, #16]
    stp x24, x23, [sp, #32]
    stp x22, x21, [sp, #48]
    stp x20, x19, [sp, #64]
    b.ls .l418_0
.l418_1:
    mov x19, xzr
    b .l418_2
.l418_0:
    mov w19, w0
    mov x20, x1
    cbz x1, .l418_3
    mov w8, #1
    ldrb w9, [x20]
    cmp w19, #6
    lsl w8, w8, w19
    mov w10, #8127
    csel w21, w10, w8, eq
    cbz w9, .l418_4
.l418_5:
    adrp x1, .l418_6
    add x1, x1, :lo12:.l418_6
    mov x0, x20
    bl strcmp
    adrp x23, __lasm_locale
    cbz w0, .l418_7
    adrp x1, .l418_8
    add x1, x1, :lo12:.l418_8
    mov x0, x20
    bl strcmp
    cbz w0, .l418_7
    adrp x1, .l418_9
    add x1, x1, :lo12:.l418_9
    mov x0, x20
    bl strcmp
    cbz w0, .l418_10
    adrp x1, .l418_11
    add x1, x1, :lo12:.l418_11
    mov x0, x20
    bl strcmp
    cbnz w0, .l418_1
.l418_10:
    ldr w8, [x23, :lo12:__lasm_locale]
    orr w22, w8, w21
    b .l418_12
.l418_7:
    ldr w8, [x23, :lo12:__lasm_locale]
    bic w22, w8, w21
.l418_12:
    and w8, w22, #0x1
    adrp x9, __lasm_utf8
    str w22, [x23, :lo12:__lasm_locale]
    str w8, [x9, :lo12:__lasm_utf8]
    b .l418_13
.l418_3:
    adrp x8, __lasm_locale
    ldr w22, [x8, :lo12:__lasm_locale]
.l418_13:
    cmp w19, #6
    adrp x23, .l418_6
    add x23, x23, :lo12:.l418_6
    b.ne .l418_14
    cbz w22, .l418_15
    mov w8, #8127
    cmp w22, w8
    b.ne .l418_16
.l418_15:
    cmp w22, #0
    b .l418_17
.l418_14:
    lsr w8, w22, w19
    tst w8, #0x1
.l418_17:
    adrp x8, .l418_9
    add x8, x8, :lo12:.l418_9
    csel x19, x23, x8, eq
.l418_2:
    mov x0, x19
    ldp x20, x19, [sp, #64]
    ldp x22, x21, [sp, #48]
    ldp x24, x23, [sp, #32]
    ldp x26, x25, [sp, #16]
    ldp x30, x27, [sp], #80
    ret
.l418_4:
    adrp x0, .l418_18
    add x0, x0, :lo12:.l418_18
    bl getenv
    cbz x0, .l418_19
    ldrb w8, [x0]
    mov x20, x0
    cbnz w8, .l418_5
.l418_19:
    mov w8, #18
    adrp x9, __lasm_kinds
    add x9, x9, :lo12:__lasm_kinds
    umaddl x0, w19, w8, x9
    bl getenv
    cbz x0, .l418_20
    ldrb w8, [x0]
    mov x20, x0
    cbnz w8, .l418_5
.l418_20:
    adrp x0, .l418_21
    add x0, x0, :lo12:.l418_21
    bl getenv
    adrp x20, .l418_9
    add x20, x20, :lo12:.l418_9
    cbz x0, .l418_5
    ldrb w8, [x0]
    cmp w8, #0
    csel x20, x20, x0, eq
    b .l418_5
.l418_16:
    adrp x19, __lasm_locale_name
    add x19, x19, :lo12:__lasm_locale_name
    mov x24, xzr
    adrp x20, __lasm_kinds
    add x20, x20, :lo12:__lasm_kinds
    adrp x25, .l418_9
    add x25, x25, :lo12:.l418_9
    mov w26, #61
    mov w27, #59
    mov x21, x19
.l418_22:
    cbz w24, .l418_23
    cmp w24, #6
    b.eq .l418_24
    strb w27, [x21], #1
.l418_23:
    mov x0, x21
    mov x1, x20
    bl strcpy
    bl strlen
    lsr w8, w22, w24
    add x21, x21, x0
    strb w26, [x21], #1
    mov x0, x21
    tst w8, #0x1
    csel x1, x23, x25, eq
    bl strcpy
    bl strlen
    add x21, x21, x0
.l418_24:
    add x24, x24, #1
    add x20, x20, #18
    cmp x24, #13
    b.ne .l418_22
    b .l418_2
    .section .rodata
.l418_6:
    .asciz "C"
.l418_8:
    .asciz "POSIX"
.l418_9:
    .asciz "C.UTF-8"
.l418_11:
    .asciz "C.utf8"
.l418_18:
    .asciz "LC_ALL"
.l418_21:
    .asciz "LANG"
    .balign 4

strcoll:
    b strcmp

__lasm_conventions:
    .xword .l420_0, .l420_1, .l420_1, .l420_1, .l420_1, .l420_1, .l420_1, .l420_1
    .xword .l420_1, .l420_1
    .zero 14,127
    .zero 2
    .section .rodata
.l420_0:
    .asciz "."
.l420_1:
    .zero 1
    .balign 4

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

__lasm_locale:
    .word 0
    .balign 4

__lasm_utf8:
    .word 0
    .balign 4

__lasm_locale_name:
    .zero 256
    .balign 4

clock_gettime:
    mov w8, #113
    mov x2, xzr
    sxtw x0, w0
    svc #0
    tbz x0, #63, .l425_0
    neg w8, w0
    adrp x9, __lasm_errno
    str w8, [x9, :lo12:__lasm_errno]
.l425_0:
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
    tbz x0, #63, .l426_0
    neg w8, w0
    adrp x10, __lasm_errno
    str w8, [x10, :lo12:__lasm_errno]
.l426_0:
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
    tbz x0, #63, .l427_0
    neg w8, w0
    adrp x10, __lasm_errno
    str w8, [x10, :lo12:__lasm_errno]
.l427_0:
    ldr x0, [sp]
    cbz x9, .l427_1
    str x0, [x9]
.l427_1:
    add sp, sp, #16
    ret

clock:
    sub sp, sp, #16
    mov w0, #2
    mov x1, sp
    mov w8, #113
    mov x2, xzr
    svc #0
    tbz x0, #63, .l428_0
    neg w8, w0
    adrp x9, __lasm_errno
    str w8, [x9, :lo12:__lasm_errno]
.l428_0:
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
    b.ne .l429_0
    mov x1, x0
    mov x0, xzr
    mov w8, #113
    mov x2, xzr
    svc #0
    tbz x0, #63, .l429_1
    neg w8, w0
    adrp x9, __lasm_errno
    str w8, [x9, :lo12:__lasm_errno]
.l429_1:
    mov w0, #1
    ret
.l429_0:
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
    cbnz x13, .l431_0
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
    b.gt .l431_1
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
.l431_1:
    stp w12, wzr, [x0, #28]
    ret
.l431_0:
    mov x0, xzr
    adrp x8, __lasm_errno
    mov w9, #75
    str w9, [x8, :lo12:__lasm_errno]
    ret

__lasm_zone_time:
    ldr x9, [x0]
    ldrb w8, [x9]
    cmp w8, #45
    b.eq .l432_0
    cmp w8, #43
    b.ne .l432_1
.l432_0:
    add x9, x9, #1
    str x9, [x0]
.l432_1:
    mov w15, #34953
    mov w10, wzr
    mov w14, #3600
    mov w11, #59
    mov w12, #167
    mov w13, #10
    movk w15, #34952, lsl #16
.l432_2:
    ldrb w16, [x9]
    cmp w14, #3600
    sub w17, w16, #58
    csel w16, w12, w11, eq
    cmn w17, #10
    b.lo .l432_3
    mov w17, wzr
    add x9, x9, #1
.l432_4:
    str x9, [x0]
    ldrb w18, [x9]
    ldurb w1, [x9, #-1]
    madd w17, w17, w13, w1
    add x9, x9, #1
    sub w1, w18, #48
    cmp w1, #9
    sub w17, w17, #48
    b.hi .l432_5
    cmp w17, w16
    b.le .l432_4
.l432_5:
    cmp w17, w16
    b.hi .l432_3
    madd w10, w17, w14, w10
    cmp w14, #1
    b.eq .l432_6
    cmp w18, #58
    b.ne .l432_6
    smull x16, w14, w15
    str x9, [x0]
    lsr x16, x16, #32
    add w16, w16, w14
    add w14, w14, #59
    asr w17, w16, #5
    cmp w14, #118
    add w16, w17, w16, lsr #31
    mov w14, w16
    b.hi .l432_2
.l432_6:
    cmp w8, #45
    cneg w0, w10, eq
    ret
.l432_3:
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
    b.ne .l433_0
    ldrb w9, [x0, #1]!
.l433_0:
    adrp x10, .l433_1
    add x10, x10, :lo12:.l433_1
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
.l433_2:
    ldrb w11, [x9]
    and w12, w11, #0xff
    orr w13, w12, #0x20
    sub w13, w13, #97
    cmp w13, #26
    b.lo .l433_3
    cmp w10, #60
    b.ne .l433_4
    sub w12, w12, #48
    cmp w12, #10
    b.lo .l433_3
    and w12, w11, #0xff
    cmp w12, #45
    b.eq .l433_3
    cmp w12, #43
    b.ne .l433_5
.l433_3:
    cmp w8, #14
    b.gt .l433_6
    add w12, w8, #1
    strb w11, [x19, w8, sxtw]
    mov w8, w12
.l433_6:
    add x9, x9, #1
    b .l433_2
.l433_4:
    cmp w8, #2
    b.gt .l433_7
.l433_8:
    strb wzr, [x19]
    b .l433_9
.l433_5:
    cmp w8, #3
    b.lt .l433_8
    and w10, w11, #0xff
    cmp w10, #62
    b.ne .l433_8
    add x9, x9, #1
.l433_7:
    add x0, sp, #8
    strb wzr, [x19, w8, uxtw]
    str x9, [sp, #8]
    bl __lasm_zone_time
    mov w8, #1073741824
    cmp w0, w8
    b.eq .l433_9
    ldr x11, [sp, #8]
    neg w9, w0
    mov w8, wzr
    stp w9, w9, [x19, #32]
    mov x9, x11
    ldrb w10, [x9], #1
    cmp w10, #60
    csel x9, x11, x9, ne
.l433_10:
    ldrb w11, [x9]
    and w12, w11, #0xff
    orr w13, w12, #0x20
    sub w13, w13, #97
    cmp w13, #26
    b.lo .l433_11
    cmp w10, #60
    b.ne .l433_12
    sub w12, w12, #48
    cmp w12, #10
    b.lo .l433_11
    and w12, w11, #0xff
    cmp w12, #45
    b.eq .l433_11
    cmp w12, #43
    b.ne .l433_13
.l433_11:
    cmp w8, #14
    b.gt .l433_14
    add w12, w8, #1
    strb w11, [x20, w8, sxtw]
    mov w8, w12
.l433_14:
    add x9, x9, #1
    b .l433_10
.l433_12:
    cmp w8, #2
    b.gt .l433_15
.l433_16:
    mov x8, xzr
    strb wzr, [x20]
.l433_17:
    add x9, x19, x8
    add x8, x8, #1
    ldrb w10, [x9]
    cmp x8, #16
    strb w10, [x9, #16]
    b.ne .l433_17
    b .l433_9
.l433_13:
    cmp w8, #3
    b.lt .l433_16
    and w10, w11, #0xff
    cmp w10, #62
    b.ne .l433_16
    add x9, x9, #1
.l433_15:
    strb wzr, [x20, w8, uxtw]
    ldr w8, [x19, #32]
    str x9, [sp, #8]
    add w8, w8, #3600
    str w8, [x19, #36]
    ldrb w8, [x9]
    cbz w8, .l433_18
    cmp w8, #44
    b.eq .l433_18
    add x0, sp, #8
    bl __lasm_zone_time
    mov w8, #1073741824
    cmp w0, w8
    b.eq .l433_18
    neg w8, w0
    str w8, [x19, #36]
.l433_18:
    mov w8, #1
    ldr x9, [sp, #8]
    str w8, [x19, #40]
    ldrb w8, [x9]
    cbz w8, .l433_19
    cmp w8, #44
    b.ne .l433_19
    mov w8, #7200
    strb wzr, [x19, #44]
    str w8, [x19, #52]
    mov x8, x9
    ldrb w11, [x8, #1]!
    cmp w11, #74
    b.eq .l433_20
    cmp w11, #77
    b.ne .l433_21
    mov w8, #77
    strb w8, [x19, #44]
    ldrb w8, [x9, #2]!
    sub w10, w8, #58
    cmn w10, #10
    b.hs .l433_22
    mov w10, #-1
    b .l433_23
.l433_20:
    mov w8, #74
    mov w10, #1
    strb w8, [x19, #44]
    ldrb w11, [x9, #2]!
    mov x8, x9
    b .l433_24
.l433_21:
    mov w10, wzr
.l433_24:
    sub w9, w11, #58
    cmn w9, #10
    b.hs .l433_25
    mov w8, #65535
    strh w8, [x19, #50]
    b .l433_19
.l433_25:
    mov w9, wzr
    mov w12, #10
.l433_26:
    ldrb w13, [x8, #1]!
    madd w9, w9, w12, w11
    sub w11, w13, #48
    cmp w11, #9
    sub w9, w9, #48
    b.hi .l433_27
    cmp w9, #366
    mov w11, w13
    b.lt .l433_26
.l433_27:
    cmp w9, #365
    str x8, [sp, #24]
    csinv w9, w9, wzr, le
    tst w9, #0xffff
    strh w9, [x19, #50]
    csel w10, wzr, w10, ne
    tbnz w10, #0, .l433_19
.l433_28:
    tbnz w9, #15, .l433_19
    ldrb w9, [x8]
    cmp w9, #47
    b.ne .l433_29
    add x8, x8, #1
    add x0, sp, #24
    str x8, [sp, #24]
    bl __lasm_zone_time
    mov w8, #1073741824
    str w0, [x19, #52]
    cmp w0, w8
    b.eq .l433_19
    ldr x8, [sp, #24]
.l433_29:
    add x9, x8, #1
    str x8, [sp, #8]
    str x9, [sp, #24]
    ldrb w10, [x8]
    cmp w10, #44
    b.ne .l433_19
    mov w10, #7200
    strb wzr, [x19, #56]
    str w10, [x19, #64]
    ldrb w10, [x9]
    cmp w10, #74
    b.eq .l433_30
    cmp w10, #77
    b.ne .l433_31
    add x9, x8, #2
    strb w10, [x19, #56]
    str x9, [sp, #24]
    ldrb w11, [x8, #2]
    sub w8, w11, #58
    cmn w8, #10
    b.hs .l433_32
    mov w8, #65535
    b .l433_33
.l433_22:
    mov w10, wzr
    mov w11, #10
.l433_34:
    madd w8, w10, w11, w8
    ldrb w12, [x9, #1]!
    sub w13, w12, #48
    sub w10, w8, #48
    cmp w13, #9
    mov w8, w12
    ccmp w10, #13, #0, ls
    b.lt .l433_34
    cmp w10, #12
    csinv w10, w10, wzr, le
.l433_23:
    strh w10, [x19, #46]
    ldrb w8, [x9], #1
    str x9, [sp, #24]
    cmp w8, #46
    b.ne .l433_19
    ldrb w12, [x9]
    sub w8, w12, #58
    cmn w8, #10
    b.hs .l433_35
    mov w11, #-1
    b .l433_36
.l433_35:
    mov w8, wzr
    mov w11, #10
.l433_37:
    madd w8, w8, w11, w12
    ldrb w12, [x9, #1]!
    sub w13, w12, #48
    sub w8, w8, #48
    cmp w13, #9
    ccmp w8, #6, #0, ls
    b.lt .l433_37
    cmp w8, #5
    csinv w11, w8, wzr, le
.l433_36:
    add x8, x9, #1
    strh w11, [x19, #48]
    str x8, [sp, #24]
    ldrb w9, [x9]
    cmp w9, #46
    b.ne .l433_19
    ldrb w13, [x8]
    sub w9, w13, #58
    cmn w9, #10
    b.hs .l433_38
    mov w9, #-1
    b .l433_39
.l433_38:
    mov w9, wzr
    mov w12, #10
.l433_40:
    madd w9, w9, w12, w13
    ldrb w13, [x8, #1]!
    sub w14, w13, #48
    sub w9, w9, #48
    cmp w14, #9
    ccmp w9, #7, #0, ls
    b.lt .l433_40
    cmp w9, #6
    str x8, [sp, #24]
    csinv w9, w9, wzr, le
.l433_39:
    sxth w10, w10
    strh w9, [x19, #50]
    cmp w10, #1
    b.lt .l433_19
    sxth w10, w11
    cmp w10, #1
    b.ge .l433_28
    b .l433_19
.l433_30:
    add x9, x8, #2
    strb w10, [x19, #56]
    str x9, [sp, #24]
    ldrb w10, [x8, #2]
    mov w8, #1
    b .l433_41
.l433_31:
    mov w8, wzr
.l433_41:
    sub w11, w10, #58
    cmn w11, #10
    b.hs .l433_42
    mov w8, #65535
    strh w8, [x19, #62]
    b .l433_19
.l433_42:
    mov w11, wzr
    mov w12, #10
.l433_43:
    ldrb w13, [x9, #1]!
    madd w10, w11, w12, w10
    sub w11, w13, #48
    cmp w11, #9
    sub w11, w10, #48
    b.hi .l433_44
    cmp w11, #366
    mov w10, w13
    b.lt .l433_43
.l433_44:
    cmp w11, #365
    str x9, [sp, #24]
    csinv w11, w11, wzr, le
    tst w11, #0xffff
    strh w11, [x19, #62]
    csel w8, wzr, w8, ne
    tbnz w8, #0, .l433_19
.l433_45:
    tbnz w11, #15, .l433_19
    ldrb w8, [x9]
    cmp w8, #47
    b.ne .l433_9
    add x8, x9, #1
    add x0, sp, #24
    str x8, [sp, #24]
    bl __lasm_zone_time
    mov w8, #1073741824
    str w0, [x19, #64]
    cmp w0, w8
    b.eq .l433_19
    b .l433_9
.l433_32:
    mov w8, wzr
    mov w10, #10
.l433_46:
    madd w8, w8, w10, w11
    ldrb w11, [x9, #1]!
    sub w12, w11, #48
    sub w8, w8, #48
    cmp w12, #9
    ccmp w8, #13, #0, ls
    b.lt .l433_46
    cmp w8, #12
    csinv w8, w8, wzr, le
.l433_33:
    add x11, x9, #1
    strh w8, [x19, #58]
    str x11, [sp, #24]
    ldrb w9, [x9]
    cmp w9, #46
    b.ne .l433_19
    ldrb w12, [x11]
    sub w9, w12, #58
    cmn w9, #10
    b.hs .l433_47
    mov w10, #65535
    b .l433_48
.l433_47:
    mov w9, wzr
    mov w10, #10
.l433_49:
    madd w9, w9, w10, w12
    ldrb w12, [x11, #1]!
    sub w13, w12, #48
    sub w9, w9, #48
    cmp w13, #9
    ccmp w9, #6, #0, ls
    b.lt .l433_49
    cmp w9, #5
    csinv w10, w9, wzr, le
.l433_48:
    add x9, x11, #1
    strh w10, [x19, #60]
    str x9, [sp, #24]
    ldrb w11, [x11]
    cmp w11, #46
    b.ne .l433_19
    ldrb w13, [x9]
    sub w11, w13, #58
    cmn w11, #10
    b.hs .l433_50
    mov w11, #65535
    b .l433_51
.l433_50:
    mov w11, wzr
    mov w12, #10
.l433_52:
    madd w11, w11, w12, w13
    ldrb w13, [x9, #1]!
    sub w14, w13, #48
    sub w11, w11, #48
    cmp w14, #9
    ccmp w11, #7, #0, ls
    b.lt .l433_52
    cmp w11, #6
    str x9, [sp, #24]
    csinv w11, w11, wzr, le
.l433_51:
    sxth w8, w8
    strh w11, [x19, #62]
    cmp w8, #1
    b.lt .l433_19
    sxth w8, w10
    cmp w8, #1
    b.ge .l433_45
.l433_19:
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
.l433_9:
    ldp x20, x19, [sp, #32]
    ldr x30, [sp, #16]
    add sp, sp, #48
    ret
    .section .rodata
.l433_1:
    .asciz "UTC0"
    .balign 4

tzset:
    stp x30, x19, [sp, #-16]!
    adrp x0, .l434_0
    add x0, x0, :lo12:.l434_0
    bl getenv
    adrp x8, .l434_1
    add x8, x8, :lo12:.l434_1
    cmp x0, #0
    mov x9, xzr
    csel x0, x8, x0, eq
    adrp x8, __lasm_zone_text
    add x8, x8, :lo12:__lasm_zone_text
.l434_2:
    ldrb w11, [x8, x9]
    ldrb w10, [x0, x9]
    cmp w11, w10
    b.ne .l434_3
    cbz w10, .l434_3
    add x9, x9, #1
    cmp x9, #63
    b.ne .l434_2
.l434_3:
    ldrb w10, [x8, w9, uxtw]
    ldrb w9, [x0, w9, uxtw]
    cmp w10, w9
    b.eq .l434_4
    mov x9, xzr
.l434_5:
    ldrb w10, [x0, x9]
    cbz w10, .l434_6
    strb w10, [x8, x9]
    add x9, x9, #1
    cmp x9, #63
    b.ne .l434_5
.l434_6:
    adrp x19, __lasm_zone
    add x19, x19, :lo12:__lasm_zone
    strb wzr, [x8, w9, uxtw]
    mov x1, x19
    bl __lasm_zone_read
    ldp w8, w9, [x19, #32]
    adrp x11, timezone
    sxtw x8, w8
    cmp w8, w9
    neg x10, x8
    adrp x9, daylight
    cset w8, ne
    str x10, [x11, :lo12:timezone]
    str w8, [x9, :lo12:daylight]
.l434_4:
    ldp x30, x19, [sp], #16
    ret
    .section .rodata
.l434_0:
    .asciz "TZ"
.l434_1:
    .zero 1
    .balign 4

__lasm_local:
    stp x30, x23, [sp, #-48]!
    stp x22, x21, [sp, #16]
    stp x20, x19, [sp, #32]
    mov x19, x1
    mov x20, x0
    bl __lasm_split
    cbz x0, .l435_0
    adrp x8, __lasm_zone+40
    ldr w8, [x8, :lo12:__lasm_zone+40]
    cbz w8, .l435_1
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
    b.eq .l435_2
    mov w15, wzr
    b .l435_3
.l435_1:
    mov w21, wzr
    b .l435_4
.l435_2:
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
.l435_3:
    adrp x16, __lasm_zone+44
    add x12, x12, #306
    ldrb w16, [x16, :lo12:__lasm_zone+44]
    cmp w16, #77
    b.eq .l435_5
    cmp w16, #74
    b.ne .l435_6
    adrp x16, __lasm_zone+50
    cmp w15, #0
    mov w15, #59
    ldrsh x16, [x16, :lo12:__lasm_zone+50]
    ccmp x16, x15, #4, ne
    add x15, x12, x16
    cinc x15, x15, gt
    sub x16, x15, #1
    b .l435_7
.l435_5:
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
    b.ne .l435_8
    orr w15, w15, #0x1c
    b .l435_9
.l435_6:
    adrp x15, __lasm_zone+50
    ldrsh x15, [x15, :lo12:__lasm_zone+50]
    add x16, x12, x15
    b .l435_7
.l435_8:
    cmp w16, #7
    cset w15, gt
    eor w15, w15, w16
    tst w15, #0x1
    mov w15, #30
    cinc w15, w15, ne
.l435_9:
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
.l435_7:
    mov w15, #20864
    adrp x17, __lasm_zone+32
    add x17, x17, :lo12:__lasm_zone+32
    movk w15, #1, lsl #16
    ldrsw x18, [x17, #20]
    ldrsw x17, [x17]
    madd x16, x16, x15, x18
    cbz w14, .l435_10
    mov w14, wzr
    b .l435_11
.l435_10:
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
.l435_11:
    adrp x13, __lasm_zone+56
    ldrb w18, [x13, :lo12:__lasm_zone+56]
    sub x13, x16, x17
    cmp w18, #77
    b.eq .l435_12
    adrp x8, __lasm_zone+62
    cmp w18, #74
    b.ne .l435_13
    ldrsh x8, [x8, :lo12:__lasm_zone+62]
    cmp w14, #0
    mov w9, #59
    ccmp x8, x9, #4, ne
    add x8, x12, x8
    cinc x8, x8, gt
    sub x8, x8, #1
    b .l435_14
.l435_12:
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
    b.ne .l435_15
    orr w9, w14, #0x1c
    b .l435_16
.l435_13:
    ldrsh x8, [x8, :lo12:__lasm_zone+62]
    add x8, x12, x8
    b .l435_14
.l435_15:
    cmp w12, #7
    cset w9, gt
    eor w9, w9, w12
    tst w9, #0x1
    mov w9, #30
    cinc w9, w9, ne
.l435_16:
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
.l435_14:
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
.l435_4:
    adrp x22, __lasm_zone
    add x22, x22, :lo12:__lasm_zone
    mov x1, x19
    add x23, x22, w21, uxtw #2
    ldrsw x8, [x23, #32]!
    add x0, x8, x20
    bl __lasm_split
    cbz x0, .l435_0
    str w21, [x19, #32]
    mov w8, w21
    ldrsw x9, [x23]
    add x8, x22, x8, lsl #4
    stp x9, x8, [x19, #40]
    b .l435_17
.l435_0:
    mov x19, xzr
.l435_17:
    mov x0, x19
    ldp x20, x19, [sp, #32]
    ldp x22, x21, [sp, #16]
    ldp x30, x23, [sp], #48
    ret

gmtime_r:
    str xzr, [x1, #40]
    adrp x8, .l436_0
    add x8, x8, :lo12:.l436_0
    ldr x0, [x0]
    str x8, [x1, #48]
    b __lasm_split
    .section .rodata
.l436_0:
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
    adrp x8, .l438_0
    add x8, x8, :lo12:.l438_0
    str xzr, [x1, #40]
    ldr x0, [x0]
    str x8, [x1, #48]
    b __lasm_split
    .section .rodata
.l438_0:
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
    sub sp, sp, #112
    str x30, [sp, #64]
    stp x22, x21, [sp, #80]
    stp x20, x19, [sp, #96]
    mov x19, x0
    bl tzset
    ldr w22, [x19, #32]
    mov x0, x19
    bl __lasm_join
    mov x21, x0
    cmn x0, #1
    b.ne .l441_0
    ldr w8, [x19]
    cmp w8, #59
    b.ne .l441_1
.l441_0:
    adrp x8, __lasm_zone+40
    cmp w22, #1
    ldr w8, [x8, :lo12:__lasm_zone+40]
    b.lt .l441_2
    cbnz w8, .l441_2
    adrp x8, __lasm_zone+32
    ldrsw x8, [x8, :lo12:__lasm_zone+32]
    sub x8, x21, x8
    sub x20, x8, #3600
    b .l441_3
.l441_2:
    cmp w22, #0
    adrp x10, __lasm_zone
    add x10, x10, :lo12:__lasm_zone
    cset w9, gt
    add x9, x10, w9, uxtw #2
    ldrsw x9, [x9, #32]
    sub x20, x21, x9
    tbz w22, #31, .l441_3
    cbz w8, .l441_3
    add x1, sp, #8
    mov x0, x20
    bl __lasm_local
    ldr w8, [sp, #40]
    cbz w8, .l441_3
    adrp x8, __lasm_zone+36
    add x1, sp, #8
    ldrsw x8, [x8, :lo12:__lasm_zone+36]
    sub x21, x21, x8
    mov x0, x21
    bl __lasm_local
    ldr w8, [sp, #40]
    cmp w8, #0
    ccmp x0, #0, #4, ne
    csel x20, x21, x20, ne
.l441_3:
    mov x0, x20
    mov x1, x19
    bl __lasm_local
    cmp x0, #0
    csinv x0, x20, xzr, ne
.l441_4:
    ldp x20, x19, [sp, #96]
    ldr x30, [sp, #64]
    ldp x22, x21, [sp, #80]
    add sp, sp, #112
    ret
.l441_1:
    mov x0, #-1
    b .l441_4

mktime:
    b __lasm_join_local

timegm:
    adrp x8, .l443_0
    add x8, x8, :lo12:.l443_0
    stp xzr, x8, [x0, #40]
    b __lasm_join
    .section .rodata
.l443_0:
    .asciz "GMT"
    .balign 4

__lasm_date_text:
    sub sp, sp, #176
    stp x29, x30, [sp, #80]
    mov x4, #-3689348814741910324
    mov x29, #9472
    stp x24, x23, [sp, #128]
    mov w24, #57600
    mov w23, w3
    stp x28, x27, [sp, #96]
    mov w28, #10
    movk w24, #1525, lsl #16
    stp x26, x25, [sp, #112]
    mov w18, #48
    mov w3, #32
    stp x22, x21, [sp, #144]
    mov x21, x0
    mov w27, #1
    movk x4, #52429
    add x26, sp, #16
    mov w5, #95
    movk x29, #4096, lsl #48
    stp x20, x19, [sp, #160]
    str w23, [sp, #4]
    str x2, [sp, #8]
.l444_0:
    ldrb w8, [x1]
    cmp w8, #37
    b.eq .l444_1
    cbz w8, .l444_2
    ldp x10, x9, [x21, #8]
    cmp x9, x10
    b.hs .l444_3
    sub w10, w8, #97
    sub w11, w8, #32
    cmp w10, #26
    ldr x10, [x21]
    ccmp w23, #0, #4, lo
    csel w8, w11, w8, ne
    strb w8, [x10, x9]
    ldr x9, [x21, #16]
.l444_3:
    add x8, x9, #1
    mov x19, x1
    str x8, [x21, #16]
    b .l444_4
.l444_1:
    mov w11, wzr
    mov w20, wzr
    mov w9, #1
    mov w22, w23
    mov x19, x1
.l444_5:
    add x19, x19, #1
.l444_6:
    ldrb w8, [x19]
    sub w10, w8, #35
    cmp w10, #60
    b.hi .l444_7
    lsl x12, x27, x10
    tst x12, x29
    b.eq .l444_8
    add x19, x19, #1
    mov w20, w8
    b .l444_6
.l444_8:
    cbz x10, .l444_9
    cmp x10, #59
    b.ne .l444_7
    mov w22, #1
    b .l444_5
.l444_9:
    mov w9, wzr
    mov w11, #1
    b .l444_5
.l444_7:
    sub w10, w8, #48
    cmp w10, #9
    b.hi .l444_10
    mov w25, wzr
.l444_11:
    madd w10, w25, w28, w8
    ldrb w8, [x19, #1]!
    cmp w25, w24
    sub w12, w8, #48
    sub w10, w10, #48
    csel w25, w10, w25, lt
    cmp w12, #10
    b.lo .l444_11
    b .l444_12
.l444_10:
    mov w25, wzr
.l444_12:
    cmp w8, #79
    b.eq .l444_13
    cmp w8, #69
    b.ne .l444_14
.l444_13:
    ldrb w8, [x19, #1]!
.l444_14:
    ldr w10, [x2, #20]
    cmp w8, #96
    mov w12, #1
    sxtw x13, w10
    add x0, x13, #1900
    b.gt .l444_15
    cmp w8, #76
    mov w10, #48
    b.le .l444_16
    cmp w8, #84
    b.le .l444_17
    cmp w8, #87
    b.gt .l444_18
    cmp w8, #85
    b.eq .l444_19
    cmp w8, #86
    b.eq .l444_20
    cmp w8, #87
    b.ne .l444_21
    ldp w8, w11, [x2, #24]
    mov w12, #9363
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
    lsr x9, x9, #32
    add w8, w9, w8
    asr w9, w8, #2
    add w8, w9, w8, lsr #31
    sxtw x0, w8
    b .l444_22
.l444_15:
    cmp w8, #108
    b.le .l444_23
    cmp w8, #115
    b.le .l444_24
    cmp w8, #119
    b.gt .l444_25
    cmp w8, #116
    b.eq .l444_26
    cmp w8, #117
    b.eq .l444_27
    cmp w8, #119
    b.ne .l444_21
    ldrsw x0, [x2, #24]
    mov w10, #48
    b .l444_28
.l444_16:
    cmp w8, #67
    b.gt .l444_29
    cmp w8, #64
    b.le .l444_30
    cmp w8, #65
    b.eq .l444_31
    cmp w8, #66
    b.eq .l444_32
    cmp w8, #67
    b.ne .l444_21
    mov x8, #55051
    movk x8, #28835, lsl #16
    movk x8, #2621, lsl #32
    movk x8, #41943, lsl #48
    smulh x8, x0, x8
    add x8, x8, x0
    asr x9, x8, #6
    add x8, x9, x8, lsr #63
    mov w9, #100
    msub x9, x8, x9, x0
    add x0, x8, x9, asr #63
    b .l444_28
.l444_23:
    cmp w8, #102
    b.gt .l444_33
    cmp w8, #98
    b.le .l444_34
    cmp w8, #99
    b.eq .l444_35
    cmp w8, #100
    b.eq .l444_36
    cmp w8, #101
    b.ne .l444_21
    ldrsw x0, [x2, #12]
    mov w10, #32
    b .l444_37
.l444_29:
    cmp w8, #70
    b.le .l444_38
    cmp w8, #71
    b.eq .l444_20
    cmp w8, #72
    b.eq .l444_39
    cmp w8, #73
    b.eq .l444_40
    b .l444_21
.l444_33:
    cmp w8, #105
    b.le .l444_41
    cmp w8, #106
    b.eq .l444_42
    cmp w8, #107
    b.eq .l444_43
    cmp w8, #108
    b.ne .l444_21
    mov w10, #32
.l444_40:
    ldrsw x8, [x2, #8]
    mov w9, #43691
    movk w9, #10922, lsl #16
    smull x9, w8, w9
    lsr x11, x9, #63
    asr x9, x9, #33
    add w9, w9, w11
    mov w11, #12
    msub w8, w9, w11, w8
    cmp w8, #0
    csel w8, w11, w8, eq
    b .l444_44
.l444_17:
    cmp w8, #81
    b.le .l444_45
    cmp w8, #82
    b.eq .l444_46
    cmp w8, #83
    b.eq .l444_47
    cmp w8, #84
    b.eq .l444_48
    b .l444_21
.l444_24:
    cmp w8, #111
    b.le .l444_49
    cmp w8, #112
    b.eq .l444_50
    cmp w8, #114
    b.eq .l444_51
    cmp w8, #115
    b.ne .l444_21
    ldp q0, q1, [x2]
    add x0, sp, #16
    ldr q2, [x2, #32]
    ldr x8, [x2, #48]
    stp q0, q1, [sp, #16]
    str q2, [sp, #48]
    str x8, [sp, #64]
    bl __lasm_join_local
    mov x4, #-3689348814741910324
    ldr x2, [sp, #8]
    mov w5, #95
    movk x4, #52429
    mov w3, #32
    mov w18, #48
    mov w10, #32
    mov w12, #1
    b .l444_28
.l444_18:
    cmp w8, #88
    b.eq .l444_48
    cmp w8, #89
    b.eq .l444_28
    cmp w8, #90
    b.ne .l444_21
    ldr x8, [x2, #48]
    tst w9, #0x1
    adrp x10, .l444_52
    add x10, x10, :lo12:.l444_52
    csel w22, w22, wzr, ne
    cmp x8, #0
    csel x10, x10, x8, eq
    b .l444_53
.l444_25:
    cmp w8, #120
    b.eq .l444_54
    cmp w8, #121
    b.eq .l444_55
    cmp w8, #122
    b.ne .l444_21
    ldr w8, [x2, #32]
    tbnz w8, #31, .l444_4
    ldr x8, [x2, #40]
    mov x9, #-8608480567731124088
    mov w13, #26215
    movk x9, #34953
    movk w13, #26214, lsl #16
    cmp x8, #0
    cneg x8, x8, mi
    umulh x8, x8, x9
    mov w9, #34953
    movk w9, #34952, lsl #16
    lsr x8, x8, #5
    smull x9, w8, w9
    lsr x9, x9, #32
    add w9, w9, w8
    asr w10, w9, #5
    add w9, w10, w9, lsr #31
    mov w10, #60
    msub w8, w9, w10, w8
    mov w10, #100
    madd w10, w9, w10, w8
    mov w8, #45
    mov w9, #43
    csel w8, w8, w9, lt
    mov w9, #4
    strb w8, [sp, #16]
.l444_56:
    smull x11, w10, w13
    lsr x12, x11, #63
    asr x11, x11, #34
    add w11, w11, w12
    msub w10, w11, w28, w10
    add w10, w10, #48
    strb w10, [x26, x9]
    subs x9, x9, #1
    mov w10, w11
    b.ne .l444_56
    ldp x10, x9, [x21, #8]
    strb wzr, [sp, #21]
    cmp x9, x10
    b.hs .l444_57
    ldr x10, [x21]
    strb w8, [x10, x9]
    ldr x9, [x21, #16]
.l444_57:
    add x8, x9, #1
    cmp w20, #95
    str x8, [x21, #16]
    b.eq .l444_58
    cmp w20, #45
    b.ne .l444_59
.l444_58:
    mov w9, #1
.l444_60:
    ldrb w10, [x26, x9]
    cmp w10, #48
    b.ne .l444_61
    cmp w20, #95
    b.ne .l444_62
    ldr x10, [x21, #8]
    cmp x8, x10
    b.hs .l444_63
    ldr x10, [x21]
    strb w3, [x10, x8]
    ldr x8, [x21, #16]
.l444_63:
    add x8, x8, #1
    str x8, [x21, #16]
.l444_62:
    add x9, x9, #1
    cmp x9, #4
    b.ne .l444_60
    b .l444_64
.l444_30:
    cbz w8, .l444_65
    cmp w8, #37
    b.ne .l444_21
    mov w9, #1
    adrp x10, .l444_66
    add x10, x10, :lo12:.l444_66
    b .l444_53
.l444_34:
    cmp w8, #97
    b.eq .l444_31
    cmp w8, #98
    b.eq .l444_32
    b .l444_21
.l444_38:
    cmp w8, #68
    b.eq .l444_54
    cmp w8, #70
    b.ne .l444_21
    adrp x23, .l444_67
    add x23, x23, :lo12:.l444_67
    b .l444_68
.l444_41:
    cmp w8, #103
    b.eq .l444_20
    cmp w8, #104
    b.ne .l444_21
.l444_32:
    ldr w9, [x2, #16]
    adrp x10, __lasm_months
    add x10, x10, :lo12:__lasm_months
    umaddl x10, w9, w28, x10
    cmp w9, #12
    b .l444_69
.l444_20:
    ldp w9, w12, [x2, #24]
    mov w10, #9363
    movk w10, #37449, lsl #16
    add w9, w9, #6
    smull x10, w9, w10
    lsr x10, x10, #32
    add w10, w10, w9
    asr w11, w10, #2
    add w10, w11, w10, lsr #31
    lsl w11, w10, #3
    sub w10, w11, w10
    sub w9, w10, w9
    add w9, w12, w9
    cmn w9, #4
    b.gt .l444_70
    mov x10, #55051
    add x0, x13, #1899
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
    b.eq .l444_71
    mov w10, wzr
    b .l444_72
.l444_45:
    cmp w8, #77
    b.eq .l444_73
    cmp w8, #80
    b.ne .l444_21
    ldr w8, [x2, #8]
    adrp x9, .l444_74
    add x9, x9, :lo12:.l444_74
    mov w22, wzr
    cmp w8, #11
    adrp x8, .l444_75
    add x8, x8, :lo12:.l444_75
    csel x10, x9, x8, gt
    b .l444_76
.l444_49:
    cmp w8, #109
    b.eq .l444_77
    cmp w8, #110
    b.ne .l444_21
    adrp x10, .l444_78
    add x10, x10, :lo12:.l444_78
    b .l444_76
.l444_31:
    ldr w9, [x2, #24]
    adrp x10, __lasm_days
    add x10, x10, :lo12:__lasm_days
    umaddl x10, w9, w28, x10
    cmp w9, #7
.l444_69:
    adrp x9, .l444_79
    add x9, x9, :lo12:.l444_79
    sub w8, w8, #97
    csel x10, x10, x9, lo
    cmp w8, #7
    orr w22, w22, w11
    b.hi .l444_76
    lsl w8, w27, w8
    mov w9, #131
    tst w8, w9
    b.eq .l444_76
    mov w9, #1
    mov w11, #3
    b .l444_80
.l444_48:
    adrp x23, .l444_81
    add x23, x23, :lo12:.l444_81
    b .l444_68
.l444_54:
    adrp x23, .l444_82
    add x23, x23, :lo12:.l444_82
    b .l444_68
.l444_70:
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
    b.eq .l444_83
    mov w10, wzr
    b .l444_84
.l444_35:
    adrp x23, .l444_85
    add x23, x23, :lo12:.l444_85
    b .l444_68
.l444_42:
    ldrsw x8, [x2, #28]
    mov w10, #48
    mov w12, #3
    add x0, x8, #1
    b .l444_28
.l444_46:
    adrp x23, .l444_86
    add x23, x23, :lo12:.l444_86
    b .l444_68
.l444_50:
    ldr w8, [x2, #8]
    tst w9, #0x1
    adrp x9, .l444_74
    add x9, x9, :lo12:.l444_74
    adrp x10, .l444_87
    add x10, x10, :lo12:.l444_87
    csel x9, x10, x9, ne
    adrp x10, .l444_75
    add x10, x10, :lo12:.l444_75
    adrp x11, .l444_88
    add x11, x11, :lo12:.l444_88
    csel x10, x11, x10, ne
    cmp w8, #11
    csel x10, x9, x10, gt
.l444_76:
    mov w9, #1
.l444_53:
    mov w11, #100
.l444_80:
    mov x8, xzr
.l444_89:
    ldrb w12, [x10, x8]
    cbz w12, .l444_90
    add x8, x8, #1
    cmp x11, x8
    b.ne .l444_89
    mov w8, w11
.l444_90:
    subs w11, w25, w8
    b.le .l444_91
    cmp w20, #43
    ldr x13, [x21, #16]
    ccmp w20, w18, #4, ne
    csel w12, w18, w3, eq
.l444_92:
    ldr x14, [x21, #8]
    cmp x13, x14
    b.hs .l444_93
    ldr x14, [x21]
    strb w12, [x14, x13]
    ldr x13, [x21, #16]
.l444_93:
    add x13, x13, #1
    subs w11, w11, #1
    str x13, [x21, #16]
    b.ne .l444_92
.l444_91:
    cbz w8, .l444_4
    mov w8, w8
.l444_94:
    cbz w22, .l444_95
    ldrb w11, [x10]
    sub w12, w11, #97
    cmp w12, #25
    b.hi .l444_95
    sub w11, w11, #32
    b .l444_96
.l444_95:
    ldrb w11, [x10]
    sub w12, w11, #91
    orr w13, w11, #0x20
    cmn w12, #26
    cset w12, lo
    orr w12, w9, w12
    tst w12, #0x1
    csel w11, w11, w13, ne
.l444_96:
    ldp x13, x12, [x21, #8]
    cmp x12, x13
    b.hs .l444_97
    ldr x13, [x21]
    strb w11, [x13, x12]
    ldr x12, [x21, #16]
.l444_97:
    add x11, x12, #1
    subs x8, x8, #1
    add x10, x10, #1
    str x11, [x21, #16]
    b.ne .l444_94
    b .l444_4
.l444_36:
    ldrsw x0, [x2, #12]
    b .l444_22
.l444_43:
    mov w10, #32
.l444_39:
    ldrsw x0, [x2, #8]
    b .l444_37
.l444_19:
    ldp w9, w8, [x2, #24]
    sub w8, w8, w9
    mov w9, #9363
    add w8, w8, #7
    movk w9, #37449, lsl #16
    smull x9, w8, w9
    lsr x9, x9, #32
    add w8, w9, w8
    asr w9, w8, #2
    add w8, w9, w8, lsr #31
.l444_44:
    sxtw x0, w8
    b .l444_37
.l444_26:
    mov w9, #1
    adrp x10, .l444_98
    add x10, x10, :lo12:.l444_98
    b .l444_53
.l444_65:
    sub x19, x19, #1
.l444_21:
    cmp x1, x19
    b.hi .l444_4
    ldr x8, [x21, #16]
.l444_99:
    ldr x9, [x21, #8]
    cmp x8, x9
    b.hs .l444_100
    ldr x9, [x21]
    ldrb w10, [x1]
    strb w10, [x9, x8]
    ldr x8, [x21, #16]
.l444_100:
    add x1, x1, #1
    add x8, x8, #1
    cmp x1, x19
    str x8, [x21, #16]
    b.ls .l444_99
    b .l444_4
.l444_47:
    ldrsw x0, [x2]
    b .l444_37
.l444_51:
    adrp x23, .l444_101
    add x23, x23, :lo12:.l444_101
.l444_68:
    stp xzr, xzr, [sp, #16]
    str xzr, [sp, #32]
    cbz w25, .l444_102
    ldr x2, [sp, #8]
    add x0, sp, #16
    mov x1, x23
    mov w3, w22
    bl __lasm_date_text
    sxtw x8, w25
    ldr x9, [sp, #32]
    mov w12, #32
    mov w11, #48
    sub x10, x8, x9
    cmp x10, #1
    b.lt .l444_102
    cmp w20, #43
    ldr x9, [x21, #16]
    add x10, x10, #1
    ccmp w20, w11, #4, ne
    csel w8, w11, w12, eq
.l444_103:
    ldr x11, [x21, #8]
    cmp x9, x11
    b.hs .l444_104
    ldr x11, [x21]
    strb w8, [x11, x9]
    ldr x9, [x21, #16]
.l444_104:
    sub x10, x10, #1
    add x9, x9, #1
    cmp x10, #1
    str x9, [x21, #16]
    b.gt .l444_103
.l444_102:
    ldr x2, [sp, #8]
    mov x0, x21
    mov x1, x23
    mov w3, w22
    bl __lasm_date_text
    ldr x2, [sp, #8]
    ldr w23, [sp, #4]
    mov x4, #-3689348814741910324
    mov w3, #32
    mov w18, #48
    movk x4, #52429
    mov w5, #95
    b .l444_4
.l444_27:
    ldr w8, [x2, #24]
    mov w9, #9363
    movk w9, #37449, lsl #16
    add w8, w8, #6
    smull x9, w8, w9
    lsr x9, x9, #32
    add w9, w9, w8
    asr w10, w9, #2
    add w9, w10, w9, lsr #31
    mov w10, #48
    sub w9, w9, w9, lsl #3
    add w8, w8, w9
    add w8, w8, #1
    sxtw x0, w8
    b .l444_28
.l444_55:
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
    b .l444_22
.l444_73:
    ldrsw x0, [x2, #4]
    b .l444_37
.l444_77:
    ldrsw x8, [x2, #16]
    add x0, x8, #1
.l444_22:
    mov w10, #48
.l444_37:
    mov w12, #2
.l444_28:
    asr x11, x0, #63
    cmp x0, #0
    mov x13, xzr
    cneg x8, x0, mi
    mov w15, #1
.l444_105:
    umulh x9, x8, x4
    mov x14, x13
    cmp x8, #9
    add x13, x13, #1
    lsr x16, x9, #3
    mov w9, w15
    add w15, w15, #1
    msub w17, w16, w28, w8
    orr w8, w17, #0x30
    strb w8, [x26, x14]
    mov x8, x16
    b.hi .l444_105
    cmp w20, #45
    csel w12, wzr, w12, eq
    ccmp w20, w5, #4, ne
    csel w8, w3, w18, eq
    cmp w20, #0
    csel w10, w10, w8, eq
    cmp w25, w12
    ldr x8, [x21, #16]
    csel w12, w25, w12, gt
    tbz x0, #63, .l444_106
    cmp w10, #48
    b.ne .l444_106
    ldr x15, [x21, #8]
    cmp x8, x15
    b.hs .l444_107
    ldr x15, [x21]
    mov w16, #45
    strb w16, [x15, x8]
    ldr x8, [x21, #16]
.l444_107:
    add x8, x8, #1
    str x8, [x21, #16]
.l444_106:
    add x15, x12, x11
    sub x13, x15, x13
    cmp w13, #1
    b.lt .l444_108
    sub w11, w11, w14
    add w11, w12, w11
.l444_109:
    ldr x12, [x21, #8]
    cmp x8, x12
    b.hs .l444_110
    ldr x12, [x21]
    strb w10, [x12, x8]
    ldr x8, [x21, #16]
.l444_110:
    sub w11, w11, #1
    add x8, x8, #1
    cmp w11, #1
    str x8, [x21, #16]
    b.hi .l444_109
.l444_108:
    tbz x0, #63, .l444_111
    cmp w10, #48
    b.eq .l444_111
    ldr x10, [x21, #8]
    cmp x8, x10
    b.hs .l444_112
    ldr x10, [x21]
    mov w11, #45
    strb w11, [x10, x8]
    ldr x8, [x21, #16]
.l444_112:
    add x8, x8, #1
    str x8, [x21, #16]
.l444_111:
    sxtw x9, w9
    sub x9, x9, #1
.l444_113:
    ldr x10, [x21, #8]
    cmp x8, x10
    b.hs .l444_114
    ldr x10, [x21]
    ldrb w11, [x26, x9]
    strb w11, [x10, x8]
    ldr x8, [x21, #16]
.l444_114:
    add x8, x8, #1
    mov w10, w9
    sub x9, x9, #1
    str x8, [x21, #16]
    cbnz w10, .l444_113
.l444_4:
    add x1, x19, #1
    b .l444_0
.l444_71:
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
.l444_72:
    add w9, w9, w10
    add w9, w9, #368
    b .l444_115
.l444_83:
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
.l444_84:
    mov w11, #362
    add x12, x13, #1901
    orr w10, w10, w11
    add w11, w9, #3
    cmp w9, w10
    csel x0, x0, x12, lt
    csel w9, w11, wzr, lt
.l444_115:
    cmp w8, #71
    b.eq .l444_116
    cmp w8, #86
    b.ne .l444_117
    mov w10, #9363
    movk w10, #37449, lsl #16
    smull x10, w9, w10
    lsr x10, x10, #32
    add w9, w10, w9
    asr w10, w9, #2
    add w9, w10, w9, lsr #31
    add w9, w9, #1
    sxtw x0, w9
    b .l444_116
.l444_117:
    mov x9, #55051
    movk x9, #28835, lsl #16
    movk x9, #2621, lsl #32
    movk x9, #41943, lsl #48
    smulh x9, x0, x9
    add x9, x9, x0
    asr x10, x9, #6
    add x9, x10, x9, lsr #63
    mov w10, #100
    msub x9, x9, x10, x0
    add x10, x9, #100
    cmn x9, #101
    csel x0, x10, x9, hi
.l444_116:
    cmp w8, #71
    mov w10, #48
    cinc w12, w27, ne
    b .l444_28
.l444_61:
    cmp w9, #4
    b.hi .l444_4
    b .l444_64
.l444_59:
    mov w9, #1
.l444_64:
    and x9, x9, #0xffffffff
.l444_118:
    ldr x10, [x21, #8]
    cmp x8, x10
    b.hs .l444_119
    ldr x10, [x21]
    ldrb w11, [x26, x9]
    strb w11, [x10, x8]
    ldr x8, [x21, #16]
.l444_119:
    add x9, x9, #1
    add x8, x8, #1
    cmp x9, #5
    str x8, [x21, #16]
    b.ne .l444_118
    b .l444_4
.l444_2:
    ldp x20, x19, [sp, #160]
    ldp x22, x21, [sp, #144]
    ldp x24, x23, [sp, #128]
    ldp x26, x25, [sp, #112]
    ldp x28, x27, [sp, #96]
    ldp x29, x30, [sp, #80]
    add sp, sp, #176
    ret
    .section .rodata
.l444_52:
    .zero 1
.l444_66:
    .asciz "%"
.l444_67:
    .asciz "%Y-%m-%d"
.l444_74:
    .asciz "pm"
.l444_75:
    .asciz "am"
.l444_78:
    .asciz "\n"
.l444_79:
    .asciz "?"
.l444_81:
    .asciz "%H:%M:%S"
.l444_82:
    .asciz "%m/%d/%y"
.l444_85:
    .asciz "%a %b %e %H:%M:%S %Y"
.l444_86:
    .asciz "%H:%M"
.l444_87:
    .asciz "PM"
.l444_88:
    .asciz "AM"
.l444_98:
    .asciz "\t"
.l444_101:
    .asciz "%I:%M:%S %p"
    .balign 4

strftime:
    sub sp, sp, #80
    stp xzr, x30, [sp, #24]
    stp x22, x21, [sp, #48]
    mov x21, x2
    mov x22, x1
    stp x20, x19, [sp, #64]
    mov x20, x3
    mov x19, x0
    stp x0, x1, [sp, #8]
    bl tzset
    add x0, sp, #8
    mov x1, x21
    mov x2, x20
    mov w3, wzr
    bl __lasm_date_text
    ldr x8, [sp, #24]
    mov x0, xzr
    cmp x8, x22
    b.hs .l445_0
    mov x0, x8
    strb wzr, [x19, x8]
.l445_0:
    ldp x20, x19, [sp, #64]
    ldr x30, [sp, #32]
    ldp x22, x21, [sp, #48]
    add sp, sp, #80
    ret

asctime_r:
    stp x30, x19, [sp, #-16]!
    mov x19, x1
    mov x3, x0
    adrp x2, .l446_0
    add x2, x2, :lo12:.l446_0
    mov x0, x1
    mov w1, #26
    bl strftime
    mov x0, x19
    ldp x30, x19, [sp], #16
    ret
    .section .rodata
.l446_0:
    .asciz "%a %b %e %H:%M:%S %Y\n"
    .balign 4

asctime:
    stp x30, x19, [sp, #-16]!
    adrp x19, __lasm_date_line
    add x19, x19, :lo12:__lasm_date_line
    mov x3, x0
    adrp x2, .l447_0
    add x2, x2, :lo12:.l447_0
    mov x0, x19
    mov w1, #26
    bl strftime
    mov x0, x19
    ldp x30, x19, [sp], #16
    ret
    .section .rodata
.l447_0:
    .asciz "%a %b %e %H:%M:%S %Y\n"
    .balign 4

ctime_r:
    sub sp, sp, #96
    str x30, [sp, #64]
    stp x20, x19, [sp, #80]
    mov x19, x1
    mov x20, x0
    bl tzset
    ldr x0, [x20]
    add x1, sp, #8
    bl __lasm_local
    cbz x0, .l448_0
    adrp x2, .l448_1
    add x2, x2, :lo12:.l448_1
    add x3, sp, #8
    mov x0, x19
    mov w1, #26
    bl strftime
    b .l448_2
.l448_0:
    mov x19, xzr
.l448_2:
    mov x0, x19
    ldp x20, x19, [sp, #80]
    ldr x30, [sp, #64]
    add sp, sp, #96
    ret
    .section .rodata
.l448_1:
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
    .zero 64
    .balign 4

timezone:
    .xword 0
    .balign 4

daylight:
    .word 0
    .balign 4

__lasm_date:
    .zero 56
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
    cmp w0, #1024
    b.lt .l460_0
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
    b .l460_1
.l460_0:
    cmn w0, #1023
    b.gt .l460_1
    mov x8, #243194379878006784
    cmn w0, #1992
    fmov d1, x8
    fmul d0, d0, d1
    b.hi .l460_2
    fmov d1, x8
    add w8, w0, #1938
    cmn w0, #2960
    mov w9, #-1022
    csel w0, w9, w8, lo
    fmul d0, d0, d1
    b .l460_1
.l460_2:
    add w0, w0, #969
.l460_1:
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
    b.vs .l465_0
    adrp x8, .l465_1
    ldr d2, [x8, :lo12:.l465_1]
    fcmp d0, d2
    b.le .l465_2
    mov x8, #9218868437227405312
    fmov d2, x8
    b .l465_3
.l465_2:
    adrp x8, .l465_4
    movi d2, #0000000000000000
    ldr d3, [x8, :lo12:.l465_4]
    fcmp d0, d3
    b.pl .l465_5
.l465_3:
    fmov d0, d2
    ret
.l465_5:
    adrp x8, .l465_6
    adrp x9, __lasm_exp_table
    add x9, x9, :lo12:__lasm_exp_table
    ldr d2, [x8, :lo12:.l465_6]
    adrp x8, .l465_7
    ldr d5, [x8, :lo12:.l465_7]
    adrp x8, .l465_8
    fmul d3, d0, d2
    fmov d2, #0.50000000
    ldr d6, [x8, :lo12:.l465_8]
    adrp x8, .l465_9
    ldr d17, [x8, :lo12:.l465_9]
    adrp x8, .l465_10
    fadd d3, d3, d2
    frintm d4, d3
    fmul d5, d4, d5
    fmul d6, d4, d6
    fmul d4, d4, d17
    fadd d0, d0, d5
    fadd d1, d1, d4
    ldr d4, [x8, :lo12:.l465_10]
    adrp x8, .l465_11
    fadd d5, d6, d0
    fsub d7, d5, d0
    fsub d16, d5, d7
    fsub d6, d6, d7
    fsub d0, d0, d16
    fadd d0, d6, d0
    ldr d6, [x8, :lo12:.l465_11]
    adrp x8, .l465_12
    fadd d0, d1, d0
    fadd d1, d5, d0
    fmul d4, d1, d4
    fsub d5, d5, d1
    fadd d4, d4, d6
    ldr d6, [x8, :lo12:.l465_12]
    adrp x8, .l465_13
    fadd d0, d0, d5
    fmul d4, d1, d4
    fadd d4, d4, d6
    ldr d6, [x8, :lo12:.l465_13]
    adrp x8, .l465_14
    fmul d4, d1, d4
    fadd d4, d4, d6
    ldr d6, [x8, :lo12:.l465_14]
    fcvtms w8, d3
    fmul d4, d1, d4
    and w10, w8, #0x1f
    asr w0, w8, #5
    add x9, x9, w10, uxtw #4
    adrp x10, .l465_15
    cmn w0, #1022
    fadd d4, d4, d6
    fmul d6, d1, d1
    fmul d4, d1, d4
    fadd d4, d4, d2
    fmul d4, d6, d4
    ldp d5, d6, [x9]
    fadd d0, d0, d4
    ldr d4, [x10, :lo12:.l465_15]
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
    b.gt .l465_16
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
    b.le .l465_17
    fadd d0, d0, d1
    b scalbn
.l465_17:
    fmov d2, #-0.50000000
    fmul d2, d0, d2
    fcmp d3, d2
    b.pl .l465_18
    fsub d0, d1, d0
.l465_16:
    b scalbn
.l465_18:
    fmov d0, d1
    b scalbn
.l465_0:
    fmov d2, d0
    b .l465_3
    .section .rodata
    .balign 8
.l465_1:
    .xword 0x4086300000000000
.l465_4:
    .xword 0xc087500000000000
.l465_6:
    .xword 0x40471547652b82fe
.l465_7:
    .xword 0xbf962e42fee00000
.l465_8:
    .xword 0xbd9a39ef35600000
.l465_9:
    .xword 0xbb993c7673007e5f
.l465_10:
    .xword 0x3f2a01a01a01a01a
.l465_11:
    .xword 0x3f56c16c16c16c17
.l465_12:
    .xword 0x3f81111111111111
.l465_13:
    .xword 0x3fa5555555555555
.l465_14:
    .xword 0x3fc5555555555555
.l465_15:
    .xword 0x41a0000002000000
    .balign 4

exp:
    movi d1, #0000000000000000
    b __lasm_exp

exp2:
    str d8, [sp, #-16]!
    fabs d1, d0
    adrp x8, .l467_0
    str x30, [sp, #8]
    ldr d2, [x8, :lo12:.l467_0]
    fcmp d1, d2
    b.le .l467_1
    movi d1, #0000000000000000
.l467_2:
    ldr x30, [sp, #8]
    ldr d8, [sp], #16
    b __lasm_exp
.l467_1:
    frintm d1, d0
    fcmp d1, d0
    b.ne .l467_3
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
.l467_3:
    fmov d1, #0.50000000
    adrp x8, .l467_4
    fadd d1, d0, d1
    frintm d8, d1
    ldr d1, [x8, :lo12:.l467_4]
    fcmp d8, d1
    b.le .l467_5
    fsub d0, d0, d8
    adrp x8, .l467_6
    adrp x9, .l467_7
    ldr d1, [x8, :lo12:.l467_6]
    adrp x8, .l467_8
    ldr d3, [x9, :lo12:.l467_7]
    fmul d1, d0, d1
    fsub d2, d1, d0
    fsub d1, d1, d2
    ldr d2, [x8, :lo12:.l467_8]
    adrp x8, .l467_9
    ldr d5, [x8, :lo12:.l467_9]
    adrp x8, .l467_10
    fmul d2, d0, d2
    fmul d4, d1, d3
    fmul d6, d1, d5
    fsub d1, d0, d1
    fsub d4, d4, d2
    fmul d3, d1, d3
    fmul d1, d1, d5
    fsub d4, d4, d6
    ldr d6, [x8, :lo12:.l467_10]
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
.l467_5:
    adrp x8, .l467_6
    adrp x9, .l467_7
    ldr d1, [x8, :lo12:.l467_6]
    adrp x8, .l467_8
    ldr d3, [x9, :lo12:.l467_7]
    fmul d1, d0, d1
    fsub d2, d1, d0
    fsub d1, d1, d2
    ldr d2, [x8, :lo12:.l467_8]
    adrp x8, .l467_9
    ldr d5, [x8, :lo12:.l467_9]
    adrp x8, .l467_10
    fmul d2, d0, d2
    fmul d4, d1, d3
    fsub d6, d0, d1
    fmul d1, d1, d5
    fsub d4, d4, d2
    fmul d3, d6, d3
    fsub d1, d4, d1
    ldr d4, [x8, :lo12:.l467_10]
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
    b .l467_2
    .section .rodata
    .balign 8
.l467_0:
    .xword 0x4091300000000000
.l467_4:
    .xword 0xc08fe00000000000
.l467_6:
    .xword 0x41a0000002000000
.l467_7:
    .xword 0x3fe62e4300000000
.l467_8:
    .xword 0x3fe62e42fefa39ef
.l467_9:
    .xword 0x3e205c6110000000
.l467_10:
    .xword 0x3c7abc9e3b39803f
    .balign 4

exp10:
    fabs d1, d0
    mov x8, #4645744490609377280
    fmov d2, x8
    fcmp d1, d2
    b.le .l468_0
    fmov d1, #3.00000000
    fmul d0, d0, d1
    movi d1, #0000000000000000
    b __lasm_exp
.l468_0:
    adrp x8, .l468_1
    adrp x9, .l468_2
    ldr d1, [x8, :lo12:.l468_1]
    adrp x8, .l468_3
    ldr d3, [x9, :lo12:.l468_2]
    fmul d1, d0, d1
    fsub d2, d1, d0
    fsub d1, d1, d2
    ldr d2, [x8, :lo12:.l468_3]
    adrp x8, .l468_4
    ldr d5, [x8, :lo12:.l468_4]
    adrp x8, .l468_5
    fmul d2, d0, d2
    fmul d4, d1, d3
    fsub d6, d0, d1
    fmul d1, d1, d5
    fsub d4, d4, d2
    fmul d3, d6, d3
    fadd d1, d1, d4
    ldr d4, [x8, :lo12:.l468_5]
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
.l468_1:
    .xword 0x41a0000002000000
.l468_2:
    .xword 0x40026bb1b8000000
    .balign 8
.l468_3:
    .xword 0x40026bb1bbb55516
.l468_4:
    .xword 0x3e5daaa8b0000000
.l468_5:
    .xword 0xbcaf48ad494ea3e9
    .balign 4

__lasm_expm1:
    adrp x8, .l469_0
    fmov d2, #0.50000000
    movi d17, #0000000000000000
    ldr d1, [x8, :lo12:.l469_0]
    adrp x8, .l469_1
    adrp x9, __lasm_exp_table
    add x9, x9, :lo12:__lasm_exp_table
    ldr d4, [x8, :lo12:.l469_1]
    adrp x8, .l469_2
    fmul d1, d0, d1
    ldr d5, [x8, :lo12:.l469_2]
    adrp x8, .l469_3
    ldr d16, [x8, :lo12:.l469_3]
    adrp x8, .l469_4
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
    ldr d5, [x8, :lo12:.l469_4]
    adrp x8, .l469_5
    ldr d6, [x8, :lo12:.l469_5]
    adrp x8, .l469_6
    fadd d3, d3, d0
    fadd d0, d4, d3
    fmul d5, d0, d5
    fsub d4, d4, d0
    fadd d5, d5, d6
    ldr d6, [x8, :lo12:.l469_6]
    adrp x8, .l469_7
    fadd d3, d3, d4
    fmul d5, d0, d5
    fadd d5, d5, d6
    ldr d6, [x8, :lo12:.l469_7]
    adrp x8, .l469_8
    fmul d5, d0, d5
    fadd d5, d5, d6
    ldr d6, [x8, :lo12:.l469_8]
    fcvtms w8, d1
    fmul d5, d0, d5
    and w10, w8, #0x1f
    lsr w8, w8, #5
    add x9, x9, w10, uxtw #4
    adrp x10, .l469_9
    add w8, w8, #1023
    lsl x8, x8, #52
    fadd d5, d5, d6
    fmul d6, d0, d0
    fmul d5, d0, d5
    fadd d2, d5, d2
    ldp d4, d5, [x9]
    fmul d2, d6, d2
    fadd d1, d3, d2
    ldr d3, [x10, :lo12:.l469_9]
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
.l469_0:
    .xword 0x40471547652b82fe
.l469_1:
    .xword 0xbf962e42fee00000
.l469_2:
    .xword 0xbd9a39ef35600000
.l469_3:
    .xword 0xbb993c7673007e5f
.l469_4:
    .xword 0x3f2a01a01a01a01a
.l469_5:
    .xword 0x3f56c16c16c16c17
.l469_6:
    .xword 0x3f81111111111111
.l469_7:
    .xword 0x3fa5555555555555
.l469_8:
    .xword 0x3fc5555555555555
.l469_9:
    .xword 0x41a0000002000000
    .balign 4

expm1:
    fmov d1, d0
    fcmp d0, #0.0
    b.eq .l470_0
    b.vs .l470_0
    fabs d2, d0
    mov x8, #4363988038922010624
    fmov d1, x8
    fcmp d2, d1
    b.pl .l470_1
    fmov d1, d0
.l470_0:
    fmov d0, d1
    ret
.l470_1:
    adrp x8, .l470_2
    ldr d1, [x8, :lo12:.l470_2]
    fcmp d0, d1
    b.le .l470_3
    movi d1, #0000000000000000
    b __lasm_exp
.l470_3:
    mov x8, #-4592545720011063296
    fmov d1, x8
    fcmp d0, d1
    fmov d1, #-1.00000000
    b.mi .l470_0
    adrp x8, .l470_4
    ldr d1, [x8, :lo12:.l470_4]
    fcmp d2, d1
    b.pl .l470_5
    adrp x8, .l470_6
    fmov d3, #0.50000000
    ldr d1, [x8, :lo12:.l470_6]
    adrp x8, .l470_7
    ldr d2, [x8, :lo12:.l470_7]
    adrp x8, .l470_8
    fmul d1, d0, d1
    fadd d1, d1, d2
    ldr d2, [x8, :lo12:.l470_8]
    adrp x8, .l470_9
    ldr d4, [x8, :lo12:.l470_9]
    adrp x8, .l470_10
    ldr d5, [x8, :lo12:.l470_10]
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
    b .l470_0
.l470_5:
    str x30, [sp, #-16]!
    bl __lasm_expm1
    fmov d1, d0
    ldr x30, [sp], #16
    b .l470_0
    .section .rodata
    .balign 8
.l470_2:
    .xword 0x4086280000000000
.l470_4:
    .xword 0x3f761e4f765fd8ae
.l470_6:
    .xword 0x3f2a01a01a01a01a
.l470_7:
    .xword 0x3f56c16c16c16c17
.l470_8:
    .xword 0x3f81111111111111
.l470_9:
    .xword 0x3fa5555555555555
.l470_10:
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
    adrp x11, .l471_0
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
    adrp x9, .l471_1
    fadd d5, d5, d16
    fmul d1, d1, d3
    fadd d4, d4, d5
    fmov d5, #0.12500000
    fadd d3, d1, d4
    ldr d4, [x11, :lo12:.l471_0]
    adrp x11, .l471_2
    fadd d1, d2, d3
    fmul d4, d1, d4
    fmul d17, d1, d1
    fsub d2, d2, d1
    fadd d4, d4, d5
    ldr d5, [x11, :lo12:.l471_2]
    adrp x11, .l471_3
    fadd d2, d3, d2
    fmul d4, d1, d4
    fsub d4, d5, d4
    ldr d5, [x11, :lo12:.l471_3]
    adrp x11, .l471_4
    fmul d4, d1, d4
    fsub d4, d5, d4
    ldr d5, [x11, :lo12:.l471_4]
    adrp x11, .l471_5
    ldr d6, [x11, :lo12:.l471_5]
    fmul d5, d1, d5
    fmul d4, d1, d4
    fsub d16, d5, d1
    fsub d4, d6, d4
    ldr d6, [x9, :lo12:.l471_1]
    adrp x9, .l471_6
    ldr d24, [x9, :lo12:.l471_6]
    adrp x9, .l471_7
    fmul d6, d7, d6
    fsub d5, d5, d16
    fmov d16, #0.25000000
    ldr d27, [x9, :lo12:.l471_7]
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
.l471_0:
    .xword 0xbfbc71c71c71c71c
.l471_1:
    .xword 0x3fe62e42fefa2000
.l471_2:
    .xword 0x3fc2492492492492
.l471_3:
    .xword 0x3fc5555555555555
    .balign 8
.l471_4:
    .xword 0x41a0000002000000
.l471_5:
    .xword 0x3fc999999999999a
.l471_6:
    .xword 0x3fd5555555555555
.l471_7:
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
    b.hs .l472_0
    str x30, [sp, #-16]!
    movi d1, #0000000000000000
    bl __lasm_log
    ldr x30, [sp], #16
    ret
.l472_0:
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
    b.hs .l473_0
    str x30, [sp, #-16]!
    movi d1, #0000000000000000
    bl __lasm_log
    adrp x8, .l473_1
    adrp x9, .l473_2
    ldr d2, [x8, :lo12:.l473_1]
    adrp x8, .l473_3
    ldr d4, [x9, :lo12:.l473_2]
    fmul d2, d0, d2
    fsub d3, d2, d0
    fsub d2, d2, d3
    ldr d3, [x8, :lo12:.l473_3]
    adrp x8, .l473_4
    ldr d7, [x8, :lo12:.l473_4]
    adrp x8, .l473_5
    fmul d5, d0, d3
    fmul d1, d1, d3
    fmul d6, d2, d4
    fsub d16, d0, d2
    fmul d2, d2, d7
    fsub d6, d6, d5
    fmul d4, d16, d4
    fmul d7, d16, d7
    fsub d2, d6, d2
    ldr d6, [x8, :lo12:.l473_5]
    fmul d0, d0, d6
    fadd d2, d4, d2
    fadd d0, d0, d1
    fsub d2, d2, d7
    fadd d0, d0, d2
    fadd d0, d5, d0
    ldr x30, [sp], #16
    ret
.l473_0:
    mov x8, #9221120237041090560
    fcmp d0, #0.0
    fmov d1, x8
    mov x8, #-4503599627370496
    fcsel d0, d1, d0, mi
    fmov d1, x8
    fcsel d0, d1, d0, eq
    ret
    .section .rodata
.l473_1:
    .xword 0x41a0000002000000
.l473_2:
    .xword 0x3ff7154768000000
    .balign 8
.l473_3:
    .xword 0x3ff71547652b82fe
.l473_4:
    .xword 0x3e46a3e810000000
.l473_5:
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
    b.hs .l474_0
    str x30, [sp, #-16]!
    movi d1, #0000000000000000
    bl __lasm_log
    adrp x8, .l474_1
    adrp x9, .l474_2
    ldr d2, [x8, :lo12:.l474_1]
    adrp x8, .l474_3
    ldr d4, [x9, :lo12:.l474_2]
    fmul d2, d0, d2
    fsub d3, d2, d0
    fsub d2, d2, d3
    ldr d3, [x8, :lo12:.l474_3]
    adrp x8, .l474_4
    ldr d7, [x8, :lo12:.l474_4]
    adrp x8, .l474_5
    fmul d5, d0, d3
    fmul d1, d1, d3
    fmul d6, d2, d4
    fsub d16, d0, d2
    fmul d2, d2, d7
    fsub d6, d6, d5
    fmul d4, d16, d4
    fmul d7, d16, d7
    fsub d2, d6, d2
    ldr d6, [x8, :lo12:.l474_5]
    fmul d0, d0, d6
    fadd d2, d4, d2
    fadd d0, d0, d1
    fsub d2, d2, d7
    fadd d0, d0, d2
    fadd d0, d5, d0
    ldr x30, [sp], #16
    ret
.l474_0:
    mov x8, #9221120237041090560
    fcmp d0, #0.0
    fmov d1, x8
    mov x8, #-4503599627370496
    fcsel d0, d1, d0, mi
    fmov d1, x8
    fcsel d0, d1, d0, eq
    ret
    .section .rodata
.l474_1:
    .xword 0x41a0000002000000
.l474_2:
    .xword 0x3fdbcb7b18000000
    .balign 8
.l474_3:
    .xword 0x3fdbcb7b1526e50e
.l474_4:
    .xword 0x3e26c8d790000000
.l474_5:
    .xword 0x3c695355baaafad3
    .balign 4

log1p:
    mov x8, #9218868437227405312
    fmov d1, x8
    fcmp d0, d1
    b.eq .l475_0
    b.vs .l475_0
    fabs d1, d0
    mov x8, #4363988038922010624
    fmov d2, x8
    fcmp d1, d2
    b.mi .l475_0
    fmov d1, #-1.00000000
    fcmp d0, d1
    b.ls .l475_1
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
.l475_0:
    ret
.l475_1:
    mov x8, #9221120237041090560
    mov x9, #-4503599627370496
    fmov d0, x8
    fmov d1, x9
    fcsel d0, d1, d0, eq
    ret

pow:
    fmov d2, #1.00000000
    fcmp d0, d2
    b.eq .l476_0
    sub sp, sp, #48
    stp d9, d8, [sp, #16]
    fmov d8, d1
    fcmp d1, #0.0
    stp x30, x19, [sp, #32]
    b.eq .l476_1
    fmov d3, d0
    fcmp d0, d8
    b.vs .l476_2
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
    b.pl .l476_3
    cbz w8, .l476_3
    fcvtzs x9, d8
    and w19, w9, #0x1
.l476_3:
    mov x9, #9218868437227405312
    fabs d0, d3
    fmov d1, x9
    fcmp d2, d1
    b.ne .l476_4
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
    b .l476_1
.l476_4:
    fcmp d3, #0.0
    b.eq .l476_5
    fmov d1, x9
    fcmp d0, d1
    b.eq .l476_5
    fcmp d3, #0.0
    eor w8, w8, #0x1
    csel w8, wzr, w8, pl
    tbnz w8, #0, .l476_6
    fmov d1, #1.00000000
    fcmp d0, d1
    b.eq .l476_7
    mov x8, #4899916394579099648
    fmov d1, x8
    fcmp d2, d1
    b.le .l476_8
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
    b .l476_7
.l476_5:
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
    b .l476_1
.l476_6:
    mov x8, #9221120237041090560
    fmov d2, x8
    b .l476_1
.l476_8:
    movi d1, #0000000000000000
    movi d9, #0000000000000000
    str q3, [sp]
    bl __lasm_log
    adrp x8, .l476_9
    fmul d1, d1, d8
    ldr d2, [x8, :lo12:.l476_9]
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
.l476_7:
    fcmp d3, #0.0
    fneg d0, d1
    cset w8, mi
    tst w8, w19
    fcsel d2, d0, d1, ne
.l476_1:
    ldp x30, x19, [sp, #32]
    ldp d9, d8, [sp, #16]
    add sp, sp, #48
.l476_0:
    fmov d0, d2
    ret
.l476_2:
    fadd d2, d3, d8
    b .l476_1
    .section .rodata
    .balign 8
.l476_9:
    .xword 0x41a0000002000000
    .balign 4

cbrt:
    fmov d2, d0
    fcmp d0, #0.0
    b.eq .l477_0
    fabs d0, d2
    mov x8, #9218868437227405312
    fmov d1, x8
    fcmp d0, d1
    b.pl .l477_0
    sub sp, sp, #32
    movi d1, #0000000000000000
    str x30, [sp, #16]
    str q2, [sp]
    bl __lasm_log
    adrp x8, .l477_1
    adrp x9, .l477_2
    ldr d2, [x8, :lo12:.l477_1]
    adrp x8, .l477_3
    ldr d4, [x9, :lo12:.l477_2]
    fmul d2, d0, d2
    fsub d3, d2, d0
    fsub d2, d2, d3
    ldr d3, [x8, :lo12:.l477_3]
    adrp x8, .l477_4
    ldr d7, [x8, :lo12:.l477_4]
    adrp x8, .l477_5
    fmul d5, d0, d3
    fmul d1, d1, d3
    fmul d6, d2, d4
    fsub d16, d0, d2
    fmul d2, d2, d7
    fsub d6, d6, d5
    fmul d4, d16, d4
    fmul d7, d16, d7
    fsub d2, d6, d2
    ldr d6, [x8, :lo12:.l477_5]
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
.l477_0:
    fmov d0, d2
    ret
    .section .rodata
.l477_1:
    .xword 0x41a0000002000000
.l477_2:
    .xword 0x3fd5555558000000
    .balign 8
.l477_3:
    .xword 0x3fd5555555555555
.l477_4:
    .xword 0x3e25555558000000
.l477_5:
    .xword 0x3c75555555555555
    .balign 4

__lasm_half_exp:
    adrp x8, .l478_0
    fmov d2, #0.50000000
    movi d17, #0000000000000000
    ldr d1, [x8, :lo12:.l478_0]
    adrp x8, .l478_1
    adrp x9, __lasm_exp_table
    add x9, x9, :lo12:__lasm_exp_table
    ldr d4, [x8, :lo12:.l478_1]
    adrp x8, .l478_2
    fmul d1, d0, d1
    ldr d5, [x8, :lo12:.l478_2]
    adrp x8, .l478_3
    ldr d16, [x8, :lo12:.l478_3]
    adrp x8, .l478_4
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
    ldr d5, [x8, :lo12:.l478_4]
    adrp x8, .l478_5
    ldr d6, [x8, :lo12:.l478_5]
    adrp x8, .l478_6
    fadd d0, d3, d0
    fadd d3, d4, d0
    fmul d5, d3, d5
    fsub d4, d4, d3
    fadd d5, d5, d6
    ldr d6, [x8, :lo12:.l478_6]
    adrp x8, .l478_7
    fadd d0, d0, d4
    fmul d5, d3, d5
    fadd d5, d5, d6
    ldr d6, [x8, :lo12:.l478_7]
    adrp x8, .l478_8
    fmul d5, d3, d5
    fadd d5, d5, d6
    ldr d6, [x8, :lo12:.l478_8]
    fcvtms w8, d1
    fmul d5, d3, d5
    and w10, w8, #0x1f
    asr w8, w8, #5
    add x9, x9, w10, uxtw #4
    adrp x10, .l478_9
    sub w0, w8, #1
    fadd d5, d5, d6
    fmul d6, d3, d3
    fmul d5, d3, d5
    fadd d2, d5, d2
    ldp d4, d5, [x9]
    fmul d2, d6, d2
    fadd d0, d0, d2
    ldr d2, [x10, :lo12:.l478_9]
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
.l478_0:
    .xword 0x40471547652b82fe
.l478_1:
    .xword 0xbf962e42fee00000
.l478_2:
    .xword 0xbd9a39ef35600000
.l478_3:
    .xword 0xbb993c7673007e5f
.l478_4:
    .xword 0x3f2a01a01a01a01a
.l478_5:
    .xword 0x3f56c16c16c16c17
.l478_6:
    .xword 0x3f81111111111111
.l478_7:
    .xword 0x3fa5555555555555
.l478_8:
    .xword 0x3fc5555555555555
.l478_9:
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
    b.mi .l479_0
    adrp x8, .l479_1
    ldr d1, [x8, :lo12:.l479_1]
    fcmp d0, d1
    b.pl .l479_2
    fmul d0, d3, d3
    adrp x8, .l479_3
    ldr d1, [x8, :lo12:.l479_3]
    adrp x8, .l479_4
    ldr d2, [x8, :lo12:.l479_4]
    adrp x8, .l479_5
    fmul d1, d0, d1
    fadd d1, d1, d2
    ldr d2, [x8, :lo12:.l479_5]
    adrp x8, .l479_6
    fmul d1, d0, d1
    fadd d1, d1, d2
    ldr d2, [x8, :lo12:.l479_6]
    fmul d1, d0, d1
    fmul d0, d0, d3
    fadd d1, d1, d2
    fmul d0, d0, d1
    fadd d3, d0, d3
.l479_0:
    fmov d0, d3
    b .l479_7
.l479_2:
    mov x8, #4630826316843712512
    fmov d1, x8
    fcmp d0, d1
    b.le .l479_8
    adrp x8, .l479_9
    ldr d1, [x8, :lo12:.l479_9]
    fcmp d0, d1
    b.le .l479_10
    mov x8, #9218868437227405312
    fmov d0, x8
    b .l479_11
.l479_8:
    str q3, [sp]
    bl __lasm_expm1
    fmov d2, #1.00000000
    adrp x8, .l479_12
    ldr d6, [x8, :lo12:.l479_12]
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
    b .l479_13
.l479_10:
    str q3, [sp]
    bl __lasm_half_exp
    ldr q3, [sp]
.l479_11:
    movi v1.2d, #0xffffffffffffffff
    fneg v1.2d, v1.2d
    bif v0.16b, v3.16b, v1.16b
.l479_13:
.l479_7:
    ldr x30, [sp, #16]
    add sp, sp, #32
    ret
    .section .rodata
    .balign 8
.l479_1:
    .xword 0x3f947ae147ae147b
.l479_3:
    .xword 0x3ec71de3a556c734
.l479_4:
    .xword 0x3f2a01a01a01a01a
.l479_5:
    .xword 0x3f81111111111111
.l479_6:
    .xword 0x3fc5555555555555
.l479_9:
    .xword 0x4086380000000000
.l479_12:
    .xword 0x41a0000002000000
    .balign 4

cosh:
    fabs d0, d0
    mov x8, #9218868437227405312
    fmov d1, x8
    fcmp d0, d1
    b.pl .l480_0
    mov x8, #4630826316843712512
    fmov d1, x8
    fcmp d0, d1
    b.le .l480_1
    adrp x8, .l480_2
    ldr d1, [x8, :lo12:.l480_2]
    fcmp d0, d1
    b.le .l480_3
    mov x8, #9218868437227405312
    fmov d0, x8
    ret
.l480_1:
    adrp x8, .l480_4
    movi d17, #0000000000000000
    adrp x9, __lasm_exp_table
    add x9, x9, :lo12:__lasm_exp_table
    ldr d1, [x8, :lo12:.l480_4]
    adrp x8, .l480_5
    ldr d4, [x8, :lo12:.l480_5]
    adrp x8, .l480_6
    fmul d2, d0, d1
    fmov d1, #0.50000000
    ldr d5, [x8, :lo12:.l480_6]
    adrp x8, .l480_7
    ldr d16, [x8, :lo12:.l480_7]
    adrp x8, .l480_8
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
    ldr d5, [x8, :lo12:.l480_8]
    adrp x8, .l480_9
    ldr d6, [x8, :lo12:.l480_9]
    adrp x8, .l480_10
    fadd d0, d3, d0
    fadd d3, d4, d0
    fmul d5, d3, d5
    fsub d4, d4, d3
    fadd d5, d5, d6
    ldr d6, [x8, :lo12:.l480_10]
    adrp x8, .l480_11
    fadd d0, d0, d4
    fmul d5, d3, d5
    fadd d5, d5, d6
    ldr d6, [x8, :lo12:.l480_11]
    adrp x8, .l480_12
    fmul d5, d3, d5
    fadd d5, d5, d6
    ldr d6, [x8, :lo12:.l480_12]
    fcvtms w8, d2
    fmul d5, d3, d5
    and w10, w8, #0x1f
    lsr w8, w8, #5
    add x9, x9, w10, uxtw #4
    adrp x10, .l480_13
    add w8, w8, #1023
    lsl x8, x8, #52
    fadd d5, d5, d6
    fmul d6, d3, d3
    fmul d5, d3, d5
    fadd d5, d5, d1
    fmul d4, d6, d5
    ldp d5, d6, [x9]
    fadd d0, d0, d4
    ldr d4, [x10, :lo12:.l480_13]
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
.l480_0:
    ret
.l480_3:
    b __lasm_half_exp
    .section .rodata
.l480_2:
    .xword 0x4086380000000000
    .balign 8
.l480_4:
    .xword 0x40471547652b82fe
.l480_5:
    .xword 0xbf962e42fee00000
.l480_6:
    .xword 0xbd9a39ef35600000
.l480_7:
    .xword 0xbb993c7673007e5f
.l480_8:
    .xword 0x3f2a01a01a01a01a
.l480_9:
    .xword 0x3f56c16c16c16c17
.l480_10:
    .xword 0x3f81111111111111
.l480_11:
    .xword 0x3fa5555555555555
.l480_12:
    .xword 0x3fc5555555555555
.l480_13:
    .xword 0x41a0000002000000
    .balign 4

tanh:
    fmov d3, d0
    fabs d0, d0
    mov x8, #9218868437227405312
    fmov d1, x8
    fcmp d0, d1
    b.pl .l481_0
    mov x8, #4481081629233643520
    fmov d1, x8
    fcmp d0, d1
    b.pl .l481_1
.l481_2:
    fmov d0, d3
    ret
.l481_0:
    fcmp d3, d3
    b.vc .l481_3
    b .l481_2
.l481_1:
    fmov d1, #22.00000000
    fcmp d0, d1
    b.le .l481_4
.l481_3:
    movi v0.2d, #0xffffffffffffffff
    fmov d1, #1.00000000
    fneg v0.2d, v0.2d
    bsl v0.16b, v1.16b, v3.16b
    ret
.l481_4:
    adrp x8, .l481_5
    ldr d1, [x8, :lo12:.l481_5]
    fcmp d0, d1
    b.pl .l481_6
    fmul d0, d3, d3
    adrp x8, .l481_7
    ldr d1, [x8, :lo12:.l481_7]
    adrp x8, .l481_8
    ldr d2, [x8, :lo12:.l481_8]
    adrp x8, .l481_9
    fmul d1, d0, d1
    fadd d1, d1, d2
    ldr d2, [x8, :lo12:.l481_9]
    adrp x8, .l481_10
    fmul d1, d0, d1
    fsub d1, d2, d1
    ldr d2, [x8, :lo12:.l481_10]
    fmul d1, d0, d1
    fmul d0, d0, d3
    fsub d1, d2, d1
    fmul d0, d0, d1
    fsub d3, d3, d0
    b .l481_2
.l481_6:
    sub sp, sp, #32
    fadd d0, d0, d0
    str x30, [sp, #16]
    str q3, [sp]
    bl __lasm_expm1
    fmov d2, #2.00000000
    adrp x8, .l481_11
    ldr x30, [sp, #16]
    ldr d6, [x8, :lo12:.l481_11]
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
.l481_5:
    .xword 0x3f847ae147ae147b
.l481_7:
    .xword 0xbf9664f4882c10fa
.l481_8:
    .xword 0x3faba1ba1ba1ba1c
.l481_9:
    .xword 0x3fc1111111111111
.l481_10:
    .xword 0x3fd5555555555555
.l481_11:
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
    b.pl .l482_0
.l482_1:
    fmov d0, d3
    b .l482_2
.l482_0:
    mov x8, #4733283208366391296
    fmov d1, x8
    fcmp d0, d1
    b.le .l482_3
    movi d1, #0000000000000000
    str q3, [sp]
    bl __lasm_log
    adrp x8, .l482_4
    ldr d2, [x8, :lo12:.l482_4]
    adrp x8, .l482_5
    fadd d3, d0, d2
    fsub d4, d3, d0
    fsub d5, d3, d4
    fsub d2, d2, d4
    ldr d4, [x8, :lo12:.l482_5]
    fadd d1, d1, d4
    fsub d0, d0, d5
    fadd d0, d2, d0
    fadd d0, d1, d0
    movi v1.2d, #0xffffffffffffffff
    fadd d0, d3, d0
    b .l482_6
.l482_3:
    adrp x8, .l482_7
    fmul d1, d3, d3
    ldr d2, [x8, :lo12:.l482_7]
    fcmp d0, d2
    b.pl .l482_8
    adrp x8, .l482_9
    ldr d0, [x8, :lo12:.l482_9]
    adrp x8, .l482_10
    ldr d2, [x8, :lo12:.l482_10]
    adrp x8, .l482_11
    fmul d0, d1, d0
    fadd d0, d0, d2
    ldr d2, [x8, :lo12:.l482_11]
    adrp x8, .l482_12
    fmul d0, d1, d0
    fsub d0, d2, d0
    ldr d2, [x8, :lo12:.l482_12]
    fmul d0, d1, d0
    fmul d1, d1, d3
    fsub d0, d2, d0
    fmul d0, d1, d0
    fsub d3, d3, d0
    b .l482_1
.l482_8:
    adrp x8, .l482_13
    str q3, [sp]
    ldr d2, [x8, :lo12:.l482_13]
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
    b.eq .l482_14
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
.l482_14:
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
.l482_6:
    fneg v1.2d, v1.2d
    ldr q2, [sp]
    bif v0.16b, v2.16b, v1.16b
.l482_2:
    ldr x30, [sp, #16]
    add sp, sp, #32
    ret
    .section .rodata
.l482_4:
    .xword 0x3fe62e42fefa39ef
.l482_5:
    .xword 0x3c7abc9e3b39803f
    .balign 8
.l482_7:
    .xword 0x3f847ae147ae147b
.l482_9:
    .xword 0xbf9f1c71c71c71c7
.l482_10:
    .xword 0x3fa6db6db6db6db7
.l482_11:
    .xword 0x3fb3333333333333
.l482_12:
    .xword 0x3fc5555555555555
.l482_13:
    .xword 0x41a0000002000000
    .balign 4

acosh:
    fmov d1, #1.00000000
    fcmp d0, d1
    b.ge .l483_0
    mov x8, #9221120237041090560
    fcmp d0, d0
    fmov d1, x8
    fcsel d1, d0, d1, vs
    b .l483_1
.l483_0:
    mov x8, #9218868437227405312
    fmov d1, x8
    fcmp d0, d1
    b.eq .l483_1
    str x30, [sp, #-16]!
    mov x8, #4733283208366391296
    fmov d1, x8
    fcmp d0, d1
    b.le .l483_2
    movi d1, #0000000000000000
    bl __lasm_log
    adrp x8, .l483_3
    ldr d2, [x8, :lo12:.l483_3]
    adrp x8, .l483_4
    fadd d3, d0, d2
    fsub d4, d3, d0
    fsub d5, d3, d4
    fsub d2, d2, d4
    ldr d4, [x8, :lo12:.l483_4]
    fadd d1, d1, d4
    fsub d0, d0, d5
    fadd d0, d2, d0
    fadd d0, d1, d0
    fadd d1, d3, d0
    b .l483_5
.l483_2:
    fmov d1, #-1.00000000
    adrp x8, .l483_6
    ldr d2, [x8, :lo12:.l483_6]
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
    b.eq .l483_7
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
.l483_7:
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
.l483_5:
    ldr x30, [sp], #16
.l483_1:
    fmov d0, d1
    ret
    .section .rodata
.l483_3:
    .xword 0x3fe62e42fefa39ef
.l483_4:
    .xword 0x3c7abc9e3b39803f
    .balign 8
.l483_6:
    .xword 0x41a0000002000000
    .balign 4

atanh:
    fabs d22, d0
    fmov d1, #1.00000000
    fcmp d22, d1
    b.pl .l484_0
    mov x8, #4481081629233643520
    fmov d1, x8
    fcmp d22, d1
    b.mi .l484_1
    adrp x8, .l484_2
    ldr d1, [x8, :lo12:.l484_2]
    fcmp d22, d1
    b.pl .l484_3
    fmul d3, d0, d0
    adrp x8, .l484_4
    ldr d1, [x8, :lo12:.l484_4]
    adrp x8, .l484_5
    ldr d2, [x8, :lo12:.l484_5]
    adrp x8, .l484_6
    fmul d1, d3, d1
    fadd d1, d1, d2
    ldr d2, [x8, :lo12:.l484_6]
    adrp x8, .l484_7
    fmul d1, d3, d1
    fadd d1, d1, d2
    ldr d2, [x8, :lo12:.l484_7]
    fmul d1, d3, d1
    fmul d3, d3, d0
    fadd d1, d1, d2
    fmul d1, d3, d1
    fadd d0, d1, d0
.l484_1:
    ret
.l484_0:
    b.ne .l484_8
    movi v1.2d, #0xffffffffffffffff
    mov x8, #9218868437227405312
    fneg v2.2d, v1.2d
    fmov d1, x8
    bit v0.16b, v1.16b, v2.16b
    ret
.l484_8:
    mov x8, #9221120237041090560
    fcmp d0, d0
    fmov d1, x8
    fcsel d0, d0, d1, vs
    ret
.l484_3:
    sub sp, sp, #32
    fmov d1, #1.00000000
    adrp x8, .l484_9
    fmov d18, #-1.00000000
    ldr d5, [x8, :lo12:.l484_9]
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
.l484_2:
    .xword 0x3f847ae147ae147b
.l484_4:
    .xword 0x3fbc71c71c71c71c
.l484_5:
    .xword 0x3fc2492492492492
.l484_6:
    .xword 0x3fc999999999999a
.l484_7:
    .xword 0x3fd5555555555555
.l484_9:
    .xword 0x41a0000002000000
    .balign 4

__lasm_quarters:
    fabs d1, d0
    adrp x8, .l485_0
    ldr d2, [x8, :lo12:.l485_0]
    fcmp d1, d2
    b.ls .l485_1
    mov x8, #4697254411347427328
    fmov d2, x8
    fcmp d1, d2
    b.pl .l485_2
    adrp x8, .l485_3
    fmov d2, #0.50000000
    ldr d1, [x8, :lo12:.l485_3]
    adrp x8, .l485_4
    ldr d3, [x8, :lo12:.l485_4]
    adrp x8, .l485_5
    fmul d1, d0, d1
    ldr d4, [x8, :lo12:.l485_5]
    adrp x8, .l485_6
    ldr d5, [x8, :lo12:.l485_6]
    adrp x8, .l485_7
    fadd d1, d1, d2
    frintm d2, d1
    fmul d3, d2, d3
    fmul d4, d2, d4
    fadd d0, d0, d3
    fmul d3, d2, d5
    ldr d5, [x8, :lo12:.l485_7]
    fsub d6, d4, d2
    adrp x8, .l485_8
    fmul d16, d2, d5
    ldr d17, [x8, :lo12:.l485_8]
    adrp x8, .l485_9
    ldr d21, [x8, :lo12:.l485_9]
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
    b .l485_10
.l485_1:
    mov w8, wzr
    str d0, [x0]
    str xzr, [x0, #8]
    b .l485_10
.l485_2:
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
.l485_11:
    add x15, x9, x12
    cmp x15, #37
    b.hi .l485_12
    ldr w15, [x13, x12, lsl #2]
    b .l485_13
.l485_12:
    mov w15, wzr
.l485_13:
    str w15, [x14, x12, lsl #2]
    add x12, x12, #1
    cmp x12, #7
    b.ne .l485_11
    mov x12, xzr
    mov x13, xzr
    and x11, x11, #0xffffffff
    add x14, sp, #68
    add x15, sp, #32
.l485_14:
    add x16, x14, x12
    add x17, x15, x12
    sub x12, x12, #4
    ldr w16, [x16, #24]
    cmn x12, #28
    umaddl x16, w11, w16, x13
    lsr x13, x16, #32
    str w16, [x17, #32]
    b.ne .l485_14
    mov x12, xzr
    mov x11, xzr
    orr x10, x10, #0x100000
    str w13, [sp, #36]
    add x13, sp, #68
    add x14, sp, #32
.l485_15:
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
    b.ne .l485_15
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
.l485_16:
    cmp x8, #8
    b.gt .l485_17
    add x13, x11, x10
    cmp x8, #8
    ldur w13, [x13, #-4]
    lsl x13, x13, #32
    b.eq .l485_18
    ldr w14, [x11, x10]
    b .l485_19
.l485_17:
    mov x13, xzr
.l485_18:
    mov x14, xzr
.l485_19:
    orr x13, x13, x14
    add x8, x8, #1
    lsl x13, x13, x9
    lsr x13, x13, #32
    str w13, [x12, x10]
    add x10, x10, #4
    cmp x10, #20
    b.ne .l485_16
    ldp w8, w9, [sp, #12]
    tbnz w9, #31, .l485_20
    mov w10, w9
    b .l485_21
.l485_20:
    add x11, sp, #12
    mov x10, xzr
    add x11, x11, #4
.l485_22:
    ldr w12, [x11, x10]
    mvn w12, w12
    str w12, [x11, x10]
    add x10, x10, #4
    cmp x10, #16
    b.ne .l485_22
    ldr w10, [sp, #16]
    add w8, w8, #1
.l485_21:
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
    adrp x10, .l485_5
    adrp x11, .l485_23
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
    ldr d5, [x11, :lo12:.l485_23]
    fadd d3, d4, d3
    fadd d1, d1, d2
    fadd d1, d3, d1
    ldr d3, [x10, :lo12:.l485_5]
    adrp x10, .l485_24
    fadd d2, d17, d1
    fmul d3, d2, d3
    fsub d17, d17, d2
    fsub d4, d3, d2
    fadd d1, d1, d17
    fsub d3, d3, d4
    ldr d4, [x10, :lo12:.l485_24]
    adrp x10, .l485_25
    ldr d16, [x10, :lo12:.l485_25]
    adrp x10, .l485_26
    fmul d6, d2, d4
    fmul d1, d1, d4
    fmul d7, d3, d5
    fsub d18, d2, d3
    fmul d3, d3, d16
    fsub d7, d7, d6
    fmul d5, d18, d5
    fmul d16, d18, d16
    fsub d3, d7, d3
    ldr d7, [x10, :lo12:.l485_26]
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
.l485_10:
    mov w0, w8
    ret
    .section .rodata
    .balign 8
.l485_0:
    .xword 0x3fe921fb54442d18
.l485_3:
    .xword 0x3fe45f306dc9c883
.l485_4:
    .xword 0xbff921fb54400000
.l485_5:
    .xword 0x41a0000002000000
.l485_6:
    .xword 0xbdd0b4611a600000
.l485_7:
    .xword 0x3ba3198a2e037073
.l485_8:
    .xword 0x3ba3198a30000000
.l485_9:
    .xword 0x39efc8f8d0000000
.l485_23:
    .xword 0x3ff921fb58000000
.l485_24:
    .xword 0x3ff921fb54442d18
.l485_25:
    .xword 0x3e4dde9740000000
.l485_26:
    .xword 0x3c91a62633145c07
    .balign 4

__lasm_sin:
    fmul d2, d0, d0
    adrp x8, .l486_0
    fmov d5, #1.00000000
    ldr d3, [x8, :lo12:.l486_0]
    adrp x8, .l486_1
    ldr d4, [x8, :lo12:.l486_1]
    adrp x8, .l486_2
    fmul d3, d2, d3
    fadd d3, d3, d4
    ldr d4, [x8, :lo12:.l486_2]
    adrp x8, .l486_3
    fmul d3, d2, d3
    fadd d3, d3, d4
    ldr d4, [x8, :lo12:.l486_3]
    adrp x8, .l486_4
    fmul d3, d2, d3
    fadd d3, d3, d4
    ldr d4, [x8, :lo12:.l486_4]
    adrp x8, .l486_5
    fmul d3, d2, d3
    fadd d3, d3, d4
    ldr d4, [x8, :lo12:.l486_5]
    adrp x8, .l486_6
    fmul d3, d2, d3
    fadd d3, d3, d4
    ldr d4, [x8, :lo12:.l486_6]
    adrp x8, .l486_7
    ldr d6, [x8, :lo12:.l486_7]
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
.l486_0:
    .xword 0x3ce952c77030ad4a
.l486_1:
    .xword 0xbd6ae7f3e733b81f
.l486_2:
    .xword 0x3de6124613a86d09
.l486_3:
    .xword 0xbe5ae64567f544e4
.l486_4:
    .xword 0x3ec71de3a556c734
.l486_5:
    .xword 0xbf2a01a01a01a01a
.l486_6:
    .xword 0x3f81111111111111
.l486_7:
    .xword 0xbfc5555555555555
    .balign 4

__lasm_cos:
    fmul d2, d0, d0
    adrp x8, .l487_0
    fmul d0, d0, d1
    ldr d3, [x8, :lo12:.l487_0]
    adrp x8, .l487_1
    ldr d4, [x8, :lo12:.l487_1]
    adrp x8, .l487_2
    fmul d3, d2, d3
    fadd d3, d3, d4
    ldr d4, [x8, :lo12:.l487_2]
    adrp x8, .l487_3
    fmul d3, d2, d3
    fadd d3, d3, d4
    ldr d4, [x8, :lo12:.l487_3]
    adrp x8, .l487_4
    fmul d3, d2, d3
    fadd d3, d3, d4
    ldr d4, [x8, :lo12:.l487_4]
    adrp x8, .l487_5
    ldr d5, [x8, :lo12:.l487_5]
    adrp x8, .l487_6
    ldr d7, [x8, :lo12:.l487_6]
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
.l487_0:
    .xword 0x3d2ae7f3e733b81f
.l487_1:
    .xword 0xbda93974a8c07c9d
.l487_2:
    .xword 0x3e21eed8eff8d898
.l487_3:
    .xword 0xbe927e4fb7789f5c
.l487_4:
    .xword 0x3efa01a01a01a01a
.l487_5:
    .xword 0xbf56c16c16c16c17
.l487_6:
    .xword 0x3fa5555555555555
    .balign 4

sin:
    fabs d1, d0
    mov x8, #9218868437227405312
    fmov d2, x8
    fcmp d1, d2
    b.pl .l488_0
    mov x8, #4485585228861014016
    fmov d2, x8
    fcmp d1, d2
    b.mi .l488_1
    sub sp, sp, #32
    mov x0, sp
    stp x30, x19, [sp, #16]
    bl __lasm_quarters
    ldp d0, d1, [sp]
    mov w19, w0
    tbnz w0, #0, .l488_2
    bl __lasm_sin
    b .l488_3
.l488_0:
    mov x8, #9221120237041090560
    fcmp d0, d0
    fmov d1, x8
    fcsel d0, d0, d1, vs
    ret
.l488_2:
    bl __lasm_cos
.l488_3:
    fneg d1, d0
    cmp w19, #2
    ldp x30, x19, [sp, #16]
    fcsel d0, d0, d1, lo
    add sp, sp, #32
.l488_1:
    ret

cos:
    fabs d1, d0
    mov x8, #9218868437227405312
    fmov d2, x8
    fcmp d1, d2
    b.pl .l489_0
    sub sp, sp, #32
    mov x0, sp
    stp x30, x19, [sp, #16]
    bl __lasm_quarters
    ldp d0, d1, [sp]
    add w19, w0, #1
    tbnz w0, #0, .l489_1
    bl __lasm_cos
    b .l489_2
.l489_0:
    mov x8, #9221120237041090560
    fcmp d0, d0
    fmov d1, x8
    fcsel d0, d0, d1, vs
    ret
.l489_1:
    bl __lasm_sin
.l489_2:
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
    b.pl .l490_0
    fmov d0, d8
    mov x0, sp
    bl __lasm_quarters
    mov x8, #4485585228861014016
    mov w21, w0
    fmov d0, x8
    fcmp d9, d0
    ldr d9, [sp]
    b.pl .l490_1
    ldr d10, [sp, #8]
    b .l490_2
.l490_0:
    mov x8, #9221120237041090560
    fcmp d8, d8
    fmov d0, x8
    fcsel d0, d8, d0, vs
    str d0, [x19]
    str d0, [x20]
    b .l490_3
.l490_1:
    ldr d10, [sp, #8]
    fmov d0, d9
    fmov d1, d10
    bl __lasm_sin
    fmov d8, d0
.l490_2:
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
.l490_3:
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
    b.pl .l491_0
    mov x8, #4485585228861014016
    fmov d2, x8
    fcmp d1, d2
    b.mi .l491_1
    sub sp, sp, #32
    mov x0, sp
    str x30, [sp, #16]
    bl __lasm_quarters
    adrp x8, .l491_2
    ldp d1, d2, [sp]
    ldr d0, [x8, :lo12:.l491_2]
    adrp x8, .l491_3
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
    ldr d20, [x8, :lo12:.l491_3]
    adrp x8, .l491_4
    ldr d23, [x8, :lo12:.l491_4]
    adrp x8, .l491_5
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
    ldr d22, [x8, :lo12:.l491_5]
    adrp x8, .l491_6
    fadd d20, d20, d22
    fsub d22, d6, d18
    fsub d18, d18, d21
    ldr d21, [x8, :lo12:.l491_6]
    adrp x8, .l491_7
    fadd d19, d19, d23
    fmul d20, d4, d20
    fadd d17, d17, d22
    fadd d19, d24, d19
    fsub d18, d18, d19
    fadd d19, d20, d21
    fmul d20, d7, d5
    fadd d17, d17, d18
    fmul d18, d4, d19
    ldr d19, [x8, :lo12:.l491_7]
    adrp x8, .l491_8
    fsub d17, d17, d20
    fadd d18, d18, d19
    fdiv d16, d17, d16
    ldr d17, [x8, :lo12:.l491_8]
    fmul d18, d4, d18
    adrp x8, .l491_9
    fmul d17, d4, d17
    ldr d19, [x8, :lo12:.l491_9]
    adrp x8, .l491_10
    ldr d20, [x8, :lo12:.l491_10]
    adrp x8, .l491_11
    fadd d18, d18, d19
    ldr d19, [x8, :lo12:.l491_11]
    adrp x8, .l491_12
    fadd d17, d17, d20
    ldr d20, [x8, :lo12:.l491_12]
    adrp x8, .l491_13
    fmul d18, d4, d18
    fmul d17, d4, d17
    fadd d18, d18, d19
    fadd d17, d17, d20
    fmul d6, d6, d18
    ldr d18, [x8, :lo12:.l491_13]
    adrp x8, .l491_14
    ldr d20, [x8, :lo12:.l491_14]
    adrp x8, .l491_15
    fmul d17, d4, d17
    ldr d22, [x8, :lo12:.l491_15]
    adrp x8, .l491_16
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
    ldr d16, [x8, :lo12:.l491_16]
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
    tbnz w0, #0, .l491_17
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
.l491_1:
    ret
.l491_0:
    mov x8, #9221120237041090560
    fcmp d0, d0
    fmov d1, x8
    fcsel d0, d0, d1, vs
    ret
.l491_17:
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
.l491_2:
    .xword 0x41a0000002000000
.l491_3:
    .xword 0x3ce952c77030ad4a
.l491_4:
    .xword 0xbd6ae7f3e733b81f
.l491_5:
    .xword 0x3de6124613a86d09
.l491_6:
    .xword 0xbe5ae64567f544e4
.l491_7:
    .xword 0x3ec71de3a556c734
.l491_8:
    .xword 0x3d2ae7f3e733b81f
.l491_9:
    .xword 0xbf2a01a01a01a01a
.l491_10:
    .xword 0xbda93974a8c07c9d
.l491_11:
    .xword 0x3f81111111111111
.l491_12:
    .xword 0x3e21eed8eff8d898
.l491_13:
    .xword 0xbe927e4fb7789f5c
.l491_14:
    .xword 0x3efa01a01a01a01a
.l491_15:
    .xword 0xbf56c16c16c16c17
.l491_16:
    .xword 0x3fa5555555555555
    .balign 4

__lasm_atan:
    fmov d2, #1.00000000
    adrp x9, .l492_0
    fcmp d0, d2
    b.le .l492_1
    fdiv d3, d2, d0
    ldr d4, [x9, :lo12:.l492_0]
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
    b .l492_2
.l492_1:
    fmov d2, d0
.l492_2:
    fmov d3, #16.00000000
    fmov d4, #0.50000000
    fmul d3, d2, d3
    fadd d3, d3, d4
    fcvtzs w8, d3
    cbz w8, .l492_3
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
    ldr d16, [x9, :lo12:.l492_0]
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
.l492_3:
    fmul d3, d2, d2
    adrp x9, .l492_4
    ldr d4, [x9, :lo12:.l492_4]
    adrp x9, .l492_5
    ldr d5, [x9, :lo12:.l492_5]
    adrp x9, .l492_6
    fmul d4, d3, d4
    fadd d4, d4, d5
    ldr d5, [x9, :lo12:.l492_6]
    adrp x9, .l492_7
    fmul d4, d3, d4
    fadd d4, d4, d5
    ldr d5, [x9, :lo12:.l492_7]
    adrp x9, .l492_8
    fmul d4, d3, d4
    fadd d4, d4, d5
    ldr d5, [x9, :lo12:.l492_8]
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
    b.le .l492_9
    adrp x8, .l492_10
    ldr d0, [x8, :lo12:.l492_10]
    adrp x8, .l492_11
    ldr d4, [x8, :lo12:.l492_11]
    adrp x8, .l492_12
    fsub d3, d0, d2
    fneg d2, d2
    fadd d4, d3, d4
    fsub d5, d4, d3
    fsub d2, d2, d4
    ldr d4, [x8, :lo12:.l492_12]
    fsub d1, d4, d1
    fadd d0, d5, d0
    fadd d0, d2, d0
    fadd d0, d1, d0
    fadd d2, d3, d0
    fsub d1, d3, d2
    fadd d1, d0, d1
.l492_9:
    fmov d0, d2
    ret
    .section .rodata
    .balign 8
.l492_0:
    .xword 0x41a0000002000000
.l492_4:
    .xword 0xbfb745d1745d1746
.l492_5:
    .xword 0x3fbc71c71c71c71c
.l492_6:
    .xword 0xbfc2492492492492
.l492_7:
    .xword 0x3fc999999999999a
.l492_8:
    .xword 0xbfd5555555555555
.l492_10:
    .xword 0x3ff921fb54442d18
.l492_11:
    .xword 0xbff921fb54442d18
.l492_12:
    .xword 0x3c91a62633145c07
    .balign 4

atan:
    fmov d2, d0
    fcmp d0, d0
    b.vs .l493_0
    fabs d0, d2
    mov x8, #4485585228861014016
    fmov d1, x8
    fcmp d0, d1
    b.mi .l493_0
    mov x8, #4877398396442247168
    fmov d1, x8
    fcmp d0, d1
    b.le .l493_1
    movi v0.2d, #0xffffffffffffffff
    adrp x8, .l493_2
    ldr d1, [x8, :lo12:.l493_2]
    fneg v0.2d, v0.2d
    bsl v0.16b, v1.16b, v2.16b
    ret
.l493_0:
    fmov d0, d2
    ret
.l493_1:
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
.l493_2:
    .xword 0x3ff921fb54442d18
    .balign 4

atan2:
    sub sp, sp, #32
    fmov d6, d0
    fcmp d1, d0
    stp x30, x19, [sp, #16]
    b.vs .l494_0
    fcmp d6, #0.0
    fmov x19, d1
    b.ne .l494_1
    movi v0.2d, #0xffffffffffffffff
    adrp x8, .l494_2
    cmp x19, #0
    ldr d1, [x8, :lo12:.l494_2]
    fneg v0.2d, v0.2d
    bsl v0.16b, v1.16b, v6.16b
    fcsel d0, d0, d6, lt
    b .l494_3
.l494_1:
    fcmp d1, #0.0
    b.ne .l494_4
    movi v0.2d, #0xffffffffffffffff
    adrp x8, .l494_5
    ldr d1, [x8, :lo12:.l494_5]
.l494_6:
    fneg v0.2d, v0.2d
    bsl v0.16b, v1.16b, v6.16b
    b .l494_7
.l494_4:
    fabs d0, d6
    mov x8, #9218868437227405312
    fabs d2, d1
    fmov d3, x8
    fcmp d0, d3
    b.eq .l494_8
    fmov d3, x8
    fcmp d2, d3
    b.eq .l494_8
    mov x8, #6858982232485265408
    fmov d3, x8
    fcmp d0, d3
    b.gt .l494_9
    fmov d3, x8
    fcmp d2, d3
    b.gt .l494_9
    mov x8, #2805742567851819008
    fmov d3, x8
    fcmp d0, d3
    b.mi .l494_10
    fmov d3, x8
    fcmp d2, d3
    b.pl .l494_11
.l494_10:
    mov x8, #6858982232485265408
    b .l494_12
.l494_8:
    fmov d1, x8
    movi d3, #0000000000000000
    adrp x9, .l494_13
    add x9, x9, :lo12:.l494_13
    fcmp d2, d1
    cset w8, ne
    fcmp d0, d1
    ldr d4, [x9, w8, uxtw #3]
    adrp x8, .l494_14
    fcsel d3, d3, d4, ne
    fcmp d2, d1
    ldr d2, [x8, :lo12:.l494_14]
    adrp x8, .l494_2
    fcsel d2, d3, d2, ne
    fcmp d0, d1
    ldr d0, [x8, :lo12:.l494_2]
    movi v1.2d, #0xffffffffffffffff
    fcsel d0, d0, d2, ne
    cmp x19, #0
    fcsel d0, d0, d3, lt
    b .l494_15
.l494_9:
    mov x8, #1905022642377719808
.l494_12:
    fmov d3, x8
    fmul d0, d0, d3
    fmul d2, d2, d3
.l494_11:
    mov x8, #4336966441157787648
    fmov d3, x8
    fmul d3, d2, d3
    fcmp d0, d3
    b.pl .l494_16
    tbnz x19, #63, .l494_17
    fdiv d0, d6, d1
    b .l494_3
.l494_16:
    mov x8, #4877398396442247168
    fmov d1, x8
    fmul d1, d2, d1
    fcmp d0, d1
    b.le .l494_18
    adrp x8, .l494_19
    adrp x9, .l494_5
    ldr d1, [x8, :lo12:.l494_19]
    ldr d0, [x9, :lo12:.l494_5]
    b .l494_20
.l494_18:
    fdiv d1, d0, d2
    adrp x8, .l494_21
    str q6, [sp]
    ldr d3, [x8, :lo12:.l494_21]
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
.l494_20:
    tbz x19, #63, .l494_22
    adrp x8, .l494_2
    ldr d2, [x8, :lo12:.l494_2]
    adrp x8, .l494_23
    ldr d4, [x8, :lo12:.l494_23]
    adrp x8, .l494_24
    fsub d3, d2, d0
    fneg d0, d0
    fadd d4, d3, d4
    fsub d5, d4, d3
    fsub d0, d0, d4
    ldr d4, [x8, :lo12:.l494_24]
    fsub d1, d4, d1
    fadd d2, d5, d2
    fadd d0, d0, d2
    fadd d0, d1, d0
    fadd d0, d3, d0
.l494_22:
    movi v1.2d, #0xffffffffffffffff
.l494_15:
    fneg v1.2d, v1.2d
    bif v0.16b, v6.16b, v1.16b
.l494_7:
.l494_3:
    ldp x30, x19, [sp, #16]
    add sp, sp, #32
    ret
.l494_17:
    movi v0.2d, #0xffffffffffffffff
    adrp x8, .l494_2
    ldr d1, [x8, :lo12:.l494_2]
    b .l494_6
.l494_0:
    fadd d0, d6, d1
    b .l494_3
    .section .rodata
.l494_2:
    .xword 0x400921fb54442d18
.l494_5:
    .xword 0x3ff921fb54442d18
    .balign 8
.l494_13:
    .xword 0x3fe921fb54442d18, 0x3ff921fb54442d18
.l494_14:
    .xword 0x4002d97c7f3321d2
    .balign 8
.l494_19:
    .xword 0x3c91a62633145c07
.l494_21:
    .xword 0x41a0000002000000
.l494_23:
    .xword 0xc00921fb54442d18
.l494_24:
    .xword 0x3ca1a62633145c07
    .balign 4

asin:
    fmov d17, d0
    fabs d0, d0
    fmov d1, #1.00000000
    fcmp d0, d1
    b.ls .l495_0
    mov x8, #9221120237041090560
    fcmp d17, d17
    fmov d0, x8
    fcsel d17, d17, d0, vs
    b .l495_1
.l495_0:
    mov x8, #4485585228861014016
    fmov d1, x8
    fcmp d0, d1
    b.pl .l495_2
.l495_1:
    fmov d0, d17
    ret
.l495_2:
    adrp x8, .l495_3
    fmov d6, #1.00000000
    fmov d7, #-1.00000000
    ldr d1, [x8, :lo12:.l495_3]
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
    b.eq .l495_4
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
.l495_4:
    mov x8, #4877398396442247168
    fmov d4, x8
    fmul d4, d2, d4
    fcmp d0, d4
    b.le .l495_5
    adrp x8, .l495_6
    ldr d0, [x8, :lo12:.l495_6]
    b .l495_7
.l495_5:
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
.l495_7:
    movi v1.2d, #0xffffffffffffffff
    fneg v1.2d, v1.2d
    bif v0.16b, v17.16b, v1.16b
    ret
    .section .rodata
    .balign 8
.l495_3:
    .xword 0x41a0000002000000
.l495_6:
    .xword 0x3ff921fb54442d18
    .balign 4

acos:
    str d8, [sp, #-16]!
    fmov d8, d0
    fabs d0, d0
    str x30, [sp, #8]
    fmov d1, #1.00000000
    fcmp d0, d1
    b.ls .l496_0
    mov x8, #9221120237041090560
    fcmp d8, d8
    fmov d0, x8
    fcsel d0, d8, d0, vs
    b .l496_1
.l496_0:
    mov x8, #4336966441157787648
    fmov d1, x8
    adrp x8, .l496_2
    fcmp d0, d1
    b.pl .l496_3
    ldr d0, [x8, :lo12:.l496_2]
    b .l496_1
.l496_3:
    fmov d1, #0.50000000
    adrp x9, .l496_4
    fcmp d0, d1
    b.le .l496_5
    fmov d1, #1.00000000
    ldr d4, [x9, :lo12:.l496_4]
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
    b .l496_6
.l496_5:
    ldr d1, [x9, :lo12:.l496_4]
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
.l496_6:
    fadd d1, d1, d3
    fcmp d2, #0.0
    b.eq .l496_7
    fsqrt d3, d2
    ldr d4, [x9, :lo12:.l496_4]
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
.l496_7:
    mov x10, #4877398396442247168
    fmov d3, x10
    fmul d3, d0, d3
    fcmp d2, d3
    b.le .l496_8
    adrp x9, .l496_9
    ldr d0, [x8, :lo12:.l496_2]
    ldr d1, [x9, :lo12:.l496_9]
    b .l496_10
.l496_8:
    fdiv d3, d2, d0
    ldr d4, [x9, :lo12:.l496_4]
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
.l496_10:
    fcmp d8, #0.0
    b.pl .l496_1
    adrp x8, .l496_11
    ldr d2, [x8, :lo12:.l496_11]
    adrp x8, .l496_12
    ldr d4, [x8, :lo12:.l496_12]
    adrp x8, .l496_13
    fsub d3, d2, d0
    fneg d0, d0
    fadd d4, d3, d4
    fsub d5, d4, d3
    fsub d0, d0, d4
    ldr d4, [x8, :lo12:.l496_13]
    fsub d1, d4, d1
    fadd d2, d5, d2
    fadd d0, d0, d2
    fadd d0, d1, d0
    fadd d0, d3, d0
.l496_1:
    ldr x30, [sp, #8]
    ldr d8, [sp], #16
    ret
    .section .rodata
    .balign 8
.l496_2:
    .xword 0x3ff921fb54442d18
.l496_4:
    .xword 0x41a0000002000000
.l496_9:
    .xword 0x3c91a62633145c07
.l496_11:
    .xword 0x400921fb54442d18
.l496_12:
    .xword 0xc00921fb54442d18
.l496_13:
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
    b.eq .l497_0
    fcmp d2, d1
    b.vs .l497_1
    fcmp d3, d4
    mov x8, #4336966441157787648
    fmov d0, x8
    fcsel d2, d4, d3, mi
    fcsel d1, d3, d4, mi
    fmul d0, d2, d0
    fcmp d1, d0
    b.ls .l497_1
    mov x8, #6858982232485265408
    fmov d0, x8
    fcmp d2, d0
    b.le .l497_2
    mov x8, #1905022642377719808
    fmov d0, x8
    mov x8, #7309342195222315008
    b .l497_3
.l497_1:
    fadd d0, d3, d4
.l497_0:
    ret
.l497_2:
    mov x8, #2805742567851819008
    fmov d0, x8
    fcmp d1, d0
    fmov d0, #1.00000000
    b.pl .l497_4
    mov x8, #7309342195222315008
    fmov d0, x8
    mov x8, #1905022642377719808
.l497_3:
    fmul d2, d2, d0
    fmul d1, d1, d0
    fmov d0, x8
.l497_4:
    adrp x8, .l497_5
    fmul d16, d1, d1
    ldr d3, [x8, :lo12:.l497_5]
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
    b.eq .l497_6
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
.l497_6:
    fmul d0, d0, d2
    ret
    .section .rodata
    .balign 8
.l497_5:
    .xword 0x41a0000002000000
    .balign 4

hypotf:
    fcvt d0, s0
    mov x8, #9218868437227405312
    fmov d3, x8
    fabs d2, d0
    fcmp d2, d3
    b.eq .l498_0
    fcvt d1, s1
    fmov d3, x8
    fabs d2, d1
    fcmp d2, d3
    b.ne .l498_1
.l498_0:
    mov w8, #2139095040
    fmov s0, w8
    ret
.l498_1:
    fmul d0, d0, d0
    fmul d1, d1, d1
    fadd d0, d0, d1
    fsqrt d0, d0
    fcvt s0, d0
    ret

fmod:
    fmov d3, d0
    fcmp d0, d1
    b.vs .l499_0
    fabs d2, d3
    mov x8, #9218868437227405312
    fmov d0, x8
    mov x8, #9221120237041090560
    fcmp d2, d0
    fmov d0, x8
    b.eq .l499_1
    fcmp d1, #0.0
    b.eq .l499_1
    fabs d0, d1
    mov x8, #9218868437227405312
    fmov d1, x8
    fcmp d0, d1
    b.pl .l499_2
    fmov x8, d2
    fmov x12, d0
    cmp x12, x8
    b.hi .l499_2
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
    b.hi .l499_3
    mov x14, #4503599627370495
.l499_4:
    lsl x11, x11, #1
    sub w10, w10, #1
    sub x15, x11, #1
    cmp x15, x14
    b.lo .l499_4
.l499_3:
    cbnz w13, .l499_5
    and x12, x12, #0xfffffffffffff
.l499_6:
    lsl x9, x12, #1
    lsr x13, x12, #51
    sub w8, w8, #1
    mov x12, x9
    cbz x13, .l499_6
.l499_5:
    cmp w8, w10
    b.le .l499_7
.l499_2:
    fmov d0, d3
    ret
.l499_7:
    sub sp, sp, #32
    cmp x11, x9
    str x30, [sp, #16]
    csel x12, xzr, x9, lo
    subs w10, w8, w10
    str q3, [sp]
    sub x11, x11, x12
    b.eq .l499_8
.l499_9:
    lsl x11, x11, #1
    cmp x11, x9
    csel x12, xzr, x9, lo
    adds w10, w10, #1
    sub x11, x11, x12
    b.lo .l499_9
.l499_8:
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
.l499_1:
    ret
.l499_0:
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
    b.vs .l500_0
    fabs d1, d4
    mov x8, #9218868437227405312
    mov w9, wzr
    fmov d0, x8
    mov x8, #9221120237041090560
    fcmp d1, d0
    fmov d0, x8
    b.eq .l500_1
    fcmp d8, #0.0
    b.eq .l500_1
    fabs d2, d8
    mov x8, #9218868437227405312
    fmov d0, x8
    fcmp d2, d0
    b.pl .l500_2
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
    b.hi .l500_3
    mov x14, #4503599627370495
.l500_4:
    lsl x11, x11, #1
    sub w10, w10, #1
    sub x15, x11, #1
    cmp x15, x14
    b.lo .l500_4
.l500_3:
    cbnz w13, .l500_5
    and x12, x12, #0xfffffffffffff
.l500_6:
    lsl x9, x12, #1
    lsr x13, x12, #51
    sub w8, w8, #1
    mov x12, x9
    cbz x13, .l500_6
.l500_5:
    cmp w8, w10
    b.le .l500_7
    fadd d0, d1, d1
    mov w9, wzr
    fcmp d0, d2
    b.le .l500_8
    fmov d0, d4
    add w10, w10, #1
    cmp w10, w8
    b.lt .l500_1
    movi v0.2d, #0xffffffffffffffff
    fmov d3, #1.00000000
    mov w9, #1
    fsub d1, d1, d2
    fneg v0.2d, v0.2d
    bsl v0.16b, v3.16b, v4.16b
    fmul d0, d0, d1
    b .l500_1
.l500_2:
    mov w9, wzr
.l500_8:
    fmov d0, d4
    b .l500_1
.l500_7:
    cmp x11, x9
    str q4, [sp]
    csel x13, x9, xzr, hs
    cset w20, hs
    subs w12, w8, w10
    sub x10, x11, x13
    b.ne .l500_9
    mov w11, w20
    b .l500_10
.l500_9:
    lsl x10, x10, #1
    cmp x10, x9
    cset w11, hs
    csel x13, x9, xzr, hs
    adds w12, w12, #1
    orr w20, w11, w20, lsl #1
    sub x10, x10, x13
    b.lo .l500_9
.l500_10:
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
.l500_1:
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
.l500_0:
    fadd d0, d4, d8
    mov w9, wzr
    b .l500_1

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
    b.ne .l503_0
.l503_1:
    ret
.l503_0:
    fabs d1, d0
    mov x8, #9218868437227405312
    fmov d2, x8
    fcmp d1, d2
    b.pl .l503_1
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
    b.ne .l504_0
.l504_1:
    ret
.l504_0:
    fcvt d1, s0
    mov x8, #9218868437227405312
    fmov d3, x8
    fabs d2, d1
    fcmp d2, d3
    b.pl .l504_1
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
    b.ne .l505_0
    mov w0, #-2147483647
    ret
.l505_0:
    fabs d1, d0
    mov x8, #9218868437227405312
    fmov d2, x8
    fcmp d1, d2
    b.pl .l505_1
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
.l505_1:
    mov w0, #2147483647
    ret

ilogbf:
    fcmp s0, #0.0
    b.ne .l506_0
    mov w0, #-2147483647
    ret
.l506_0:
    fcvt d0, s0
    mov x8, #9218868437227405312
    fmov d2, x8
    fabs d1, d0
    fcmp d1, d2
    b.pl .l506_1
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
.l506_1:
    mov w0, #2147483647
    ret

logb:
    fcmp d0, #0.0
    b.ne .l507_0
    mov x8, #-4503599627370496
    fmov d0, x8
    ret
.l507_0:
    fabs d1, d0
    mov x8, #9218868437227405312
    fmov d2, x8
    fcmp d1, d2
    b.pl .l507_1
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
.l507_1:
    fmul d0, d0, d0
    ret

logbf:
    fcmp s0, #0.0
    b.ne .l508_0
    mov x8, #-4503599627370496
    fmov d0, x8
    b .l508_1
.l508_0:
    fcvt d0, s0
    mov x8, #9218868437227405312
    fmov d2, x8
    fabs d1, d0
    fcmp d1, d2
    b.pl .l508_2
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
    b .l508_1
.l508_2:
    fmul d0, d0, d0
.l508_1:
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
    b.vs .l509_0
    mov x8, #9218868437227405312
    fmov d3, x8
    fcmp d2, d3
    b.ne .l509_1
    movi v1.2d, #0xffffffffffffffff
    movi d2, #0000000000000000
    fneg v1.2d, v1.2d
    bit v0.16b, v2.16b, v1.16b
.l509_0:
    ret
.l509_1:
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
    b.vs .l510_0
    mov x8, #9218868437227405312
    fmov d0, x8
    fcmp d3, d0
    b.ne .l510_1
    movi v0.2d, #0xffffffffffffffff
    movi d3, #0000000000000000
    b .l510_2
.l510_1:
    movi v0.2d, #0xffffffffffffffff
    fsub d3, d1, d2
.l510_2:
    fneg v0.2d, v0.2d
    bit v1.16b, v3.16b, v0.16b
.l510_0:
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
    b.vs .l515_0
    b.ne .l515_1
.l515_2:
    fmov d0, d1
    ret
.l515_1:
    fcmp d0, #0.0
    b.ne .l515_3
    movi v0.2d, #0xffffffffffffffff
    mov x8, #1
    fmov d2, x8
    fneg v0.2d, v0.2d
    bsl v0.16b, v2.16b, v1.16b
    ret
.l515_3:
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
    b .l515_2
.l515_0:
    fadd d1, d0, d1
    b .l515_2

nextafterf:
    fcmp s0, s1
    b.vs .l516_0
    b.ne .l516_1
.l516_2:
    fmov s0, s1
    ret
.l516_1:
    fcmp s0, #0.0
    b.ne .l516_3
    mov w8, #1
    mvni v0.4s, #128, lsl #24
    fmov s2, w8
    bsl v0.16b, v2.16b, v1.16b
    ret
.l516_3:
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
    b .l516_2
.l516_0:
    fadd s1, s0, s1
    b .l516_2

round:
    fabs d1, d0
    mov x8, #4841369599423283200
    fmov d2, x8
    fcmp d1, d2
    b.pl .l517_0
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
.l517_0:
    ret

roundf:
    fcvt d1, s0
    mov x8, #4841369599423283200
    fmov d3, x8
    fabs d2, d1
    fcmp d2, d3
    b.pl .l518_0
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
.l518_0:
    ret

roundeven:
    fabs d1, d0
    mov x8, #4841369599423283200
    fmov d2, x8
    fcmp d1, d2
    b.pl .l519_0
    frintz d1, d0
    fmov d2, #0.50000000
    fabd d3, d0, d1
    fcmp d3, d2
    b.gt .l519_1
    fmul d2, d1, d2
    frintz d3, d2
    fccmp d3, d2, #4, eq
    b.eq .l519_2
.l519_1:
    movi v2.2d, #0xffffffffffffffff
    fmov d3, #1.00000000
    fneg v2.2d, v2.2d
    bsl v2.16b, v3.16b, v0.16b
    fadd d1, d1, d2
.l519_2:
    movi v2.2d, #0xffffffffffffffff
    fneg v2.2d, v2.2d
    bit v0.16b, v1.16b, v2.16b
.l519_0:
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
    b.pl .l527_0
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
.l527_0:
    fcvtzs x0, d0
    ret

lroundf:
    fcvt d0, s0
    mov x8, #4841369599423283200
    fmov d2, x8
    fabs d1, d0
    fcmp d1, d2
    b.pl .l528_0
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
.l528_0:
    fcvtzs x0, d0
    ret

llround:
    fabs d1, d0
    mov x8, #4841369599423283200
    fmov d2, x8
    fcmp d1, d2
    b.pl .l529_0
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
.l529_0:
    fcvtzs x0, d0
    ret

llroundf:
    fcvt d0, s0
    mov x8, #4841369599423283200
    fmov d2, x8
    fabs d1, d0
    fcmp d1, d2
    b.pl .l530_0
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
.l530_0:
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
    b.lo .l535_0
.l535_1:
    fmul d0, d0, d0
    tst w8, #0x2
    lsr w9, w8, #1
    fcsel d3, d1, d0, eq
    cmp w8, #3
    mov w8, w9
    fmul d2, d2, d3
    b.hi .l535_1
.l535_0:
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
    b.lo .l536_0
.l536_1:
    fmul s0, s0, s0
    tst w8, #0x2
    lsr w9, w8, #1
    fcsel s3, s1, s0, eq
    cmp w8, #3
    mov w8, w9
    fmul s2, s2, s3
    b.hi .l536_1
.l536_0:
    fdiv s0, s1, s2
    cmp w0, #0
    fcsel s0, s0, s2, lt
    ret

__lasm_erfc:
    str d10, [sp, #-32]!
    adrp x8, .l537_0
    fmul d5, d0, d0
    adrp x9, __lasm_erfc_steps
    add x9, x9, :lo12:__lasm_erfc_steps
    ldr d1, [x8, :lo12:.l537_0]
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
.l537_1:
    add w10, w8, #1
    ldr d4, [x9, x8, lsl #3]
    sub x8, x8, #1
    mul w10, w10, w10
    cmn x8, #1
    scvtf d3, w10, #2
    fadd d3, d5, d3
    fdiv d3, d4, d3
    fadd d2, d2, d3
    b.ne .l537_1
    fmov d19, #1.00000000
    fmov d6, #0.50000000
    adrp x8, .l537_2
    fmul d21, d5, d1
    ldr d18, [x8, :lo12:.l537_2]
    adrp x8, .l537_3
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
    ldr d21, [x8, :lo12:.l537_3]
    adrp x8, .l537_4
    fmul d21, d5, d21
    ldr d17, [x8, :lo12:.l537_4]
    adrp x8, .l537_5
    fsub d24, d5, d23
    fmul d26, d23, d22
    fsub d27, d3, d22
    fadd d21, d21, d6
    fmul d22, d22, d24
    fsub d26, d26, d25
    fmul d23, d23, d27
    fmul d24, d24, d27
    ldr d27, [x8, :lo12:.l537_5]
    fmul d25, d3, d16
    adrp x8, .l537_6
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
    ldr d23, [x8, :lo12:.l537_6]
    fadd d7, d24, d17
    adrp x8, .l537_7
    ldr d29, [x8, :lo12:.l537_7]
    adrp x8, .l537_8
    ldr d31, [x8, :lo12:.l537_8]
    adrp x8, .l537_9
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
    ldr d22, [x8, :lo12:.l537_9]
    adrp x8, .l537_10
    ldr d23, [x8, :lo12:.l537_10]
    adrp x8, .l537_11
    ldr d24, [x8, :lo12:.l537_11]
    adrp x8, .l537_12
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
    ldr d24, [x8, :lo12:.l537_12]
    fadd d22, d23, d2
    fsub d3, d3, d23
    adrp x8, .l537_13
    fadd d7, d16, d7
    fdiv d17, d17, d18
    fmul d18, d5, d20
    fsub d20, d22, d23
    fadd d3, d19, d3
    fadd d18, d18, d24
    fsub d24, d20, d22
    fsub d2, d2, d20
    ldr d20, [x8, :lo12:.l537_13]
    adrp x8, .l537_14
    fmul d18, d5, d18
    fadd d23, d23, d24
    fmul d24, d5, d5
    fadd d18, d18, d20
    fadd d2, d2, d23
    fmul d18, d5, d18
    fadd d19, d3, d2
    ldr d2, [x8, :lo12:.l537_14]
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
    b.le .l537_15
    fmov d0, d8
    ldp d9, d8, [sp, #8]
    ldr x30, [sp, #24]
    ldr d10, [sp], #32
    b scalbn
.l537_15:
    fsub d1, d1, d8
    adrp x8, .l537_16
    ldr d3, [x8, :lo12:.l537_16]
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
.l537_0:
    .xword 0x41a0000002000000
.l537_2:
    .xword 0x400921fb54442d18
.l537_3:
    .xword 0xc0471547652b82fe
.l537_4:
    .xword 0xbf962e42fee00000
.l537_5:
    .xword 0xbd9a39ef35600000
.l537_6:
    .xword 0x400921fb58000000
.l537_7:
    .xword 0x3e5dde9740000000
.l537_8:
    .xword 0xbb993c7673007e5f
.l537_9:
    .xword 0xbca1a62633145c07
.l537_10:
    .xword 0x3f2a01a01a01a01a
.l537_11:
    .xword 0x3f56c16c16c16c17
.l537_12:
    .xword 0x3f81111111111111
.l537_13:
    .xword 0x3fa5555555555555
.l537_14:
    .xword 0x3fc5555555555555
.l537_16:
    .xword 0x402921fb54442d18
    .balign 4

__lasm_erf:
    sub sp, sp, #160
    fnmul d1, d0, d0
    fmov d2, #1.00000000
    mov w8, #3
    mov w9, #1
    add x10, sp, #8
.l538_0:
    scvtf d3, w9
    fdiv d3, d1, d3
    fmul d2, d2, d3
    scvtf d3, w8
    add w8, w8, #2
    fdiv d3, d2, d3
    str d3, [x10, x9, lsl #3]
    add x9, x9, #1
    cmp x9, #19
    b.ne .l538_0
    movi d1, #0000000000000000
    mov w8, #144
    add x9, sp, #8
.l538_1:
    ldr d2, [x9, x8]
    subs x8, x8, #8
    fadd d1, d1, d2
    b.ne .l538_1
    fadd d0, d0, d0
    adrp x8, .l538_2
    ldr d2, [x8, :lo12:.l538_2]
    adrp x8, .l538_3
    ldr d4, [x8, :lo12:.l538_3]
    adrp x8, .l538_4
    fdiv d3, d0, d2
    fmul d5, d3, d4
    fmul d7, d3, d2
    fsub d6, d5, d3
    fsub d0, d0, d7
    fsub d5, d5, d6
    ldr d6, [x8, :lo12:.l538_4]
    adrp x8, .l538_5
    ldr d17, [x8, :lo12:.l538_5]
    adrp x8, .l538_6
    fmul d16, d5, d6
    fsub d18, d3, d5
    fmul d5, d5, d17
    fsub d16, d16, d7
    fmul d6, d18, d6
    fadd d5, d5, d16
    fadd d5, d6, d5
    fmul d6, d18, d17
    fadd d5, d6, d5
    ldr d6, [x8, :lo12:.l538_6]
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
.l538_2:
    .xword 0x3ffc5bf891b4ef6b
.l538_3:
    .xword 0x41a0000002000000
.l538_4:
    .xword 0x3ffc5bf890000000
.l538_5:
    .xword 0x3e3b4ef6b0000000
.l538_6:
    .xword 0x3c9618f13eb7ca89
    .balign 4

erf:
    sub sp, sp, #32
    fmov d2, d0
    fcmp d0, d0
    str x30, [sp, #16]
    b.vs .l539_0
    fabs d0, d2
    fmov d1, #0.50000000
    fcmp d0, d1
    b.pl .l539_1
    mov x8, #103582791429521408
    fmov d1, x8
    fcmp d0, d1
    b.pl .l539_2
    adrp x8, .l539_3
    ldr d0, [x8, :lo12:.l539_3]
    fmul d2, d2, d0
    b .l539_0
.l539_1:
    fmov d1, #6.00000000
    fcmp d0, d1
    fmov d1, #1.00000000
    b.gt .l539_4
    str q2, [sp]
    bl __lasm_erfc
    fmov d1, #1.00000000
    ldr q2, [sp]
    fsub d1, d1, d0
.l539_4:
    movi v0.2d, #0xffffffffffffffff
    fneg v0.2d, v0.2d
    bsl v0.16b, v1.16b, v2.16b
    b .l539_5
.l539_2:
    fmov d0, d2
    bl __lasm_erf
    fmov d2, d0
.l539_0:
    fmov d0, d2
.l539_5:
    ldr x30, [sp, #16]
    add sp, sp, #32
    ret
    .section .rodata
    .balign 8
.l539_3:
    .xword 0x3ff20dd750429b6d
    .balign 4

erfc:
    str x30, [sp, #-16]!
    fcmp d0, d0
    b.vs .l540_0
    fabs d1, d0
    fmov d2, #0.50000000
    fcmp d1, d2
    b.pl .l540_1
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
    b .l540_2
.l540_1:
    adrp x8, .l540_3
    movi d1, #0000000000000000
    ldr d2, [x8, :lo12:.l540_3]
    fcmp d0, d2
    b.le .l540_4
.l540_2:
    fmov d0, d1
    ldr x30, [sp], #16
    ret
.l540_4:
    fcmp d0, #0.0
    b.le .l540_5
    ldr x30, [sp], #16
    b __lasm_erfc
.l540_5:
    fmov d1, #-6.00000000
    fcmp d0, d1
    fmov d1, #2.00000000
    b.mi .l540_2
    fneg d0, d0
    bl __lasm_erfc
    fmov d1, #2.00000000
    fsub d1, d1, d0
    b .l540_2
.l540_0:
    fmov d1, d0
    b .l540_2
    .section .rodata
    .balign 8
.l540_3:
    .xword 0x403b4ccccccccccd
    .balign 4

__lasm_stirling:
    stp d11, d10, [sp, #-48]!
    fmov d11, #1.00000000
    stp d9, d8, [sp, #16]
    fmov d8, d0
    adrp x8, .l541_0
    str x30, [sp, #32]
    fmov d9, d1
    ldr d3, [x8, :lo12:.l541_0]
    adrp x8, .l541_1
    fdiv d0, d11, d0
    ldr d4, [x8, :lo12:.l541_1]
    adrp x8, .l541_2
    fmul d2, d0, d0
    fmul d3, d2, d3
    fmul d0, d0, d2
    fadd d3, d3, d4
    ldr d4, [x8, :lo12:.l541_2]
    adrp x8, .l541_3
    fmul d3, d2, d3
    fadd d3, d3, d4
    ldr d4, [x8, :lo12:.l541_3]
    adrp x8, .l541_4
    fmul d3, d2, d3
    fadd d3, d3, d4
    ldr d4, [x8, :lo12:.l541_4]
    adrp x8, .l541_5
    fmul d3, d2, d3
    fadd d3, d3, d4
    ldr d4, [x8, :lo12:.l541_5]
    adrp x8, .l541_6
    fmul d3, d2, d3
    fadd d3, d3, d4
    ldr d4, [x8, :lo12:.l541_6]
    fmul d3, d2, d3
    fadd d2, d3, d4
    fmul d10, d0, d2
    fmov d0, d8
    bl __lasm_log
    adrp x8, .l541_7
    fmov d6, #12.00000000
    fmov d17, #-0.50000000
    ldr d3, [x8, :lo12:.l541_7]
    adrp x8, .l541_8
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
    ldr d7, [x8, :lo12:.l541_8]
    adrp x8, .l541_9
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
    ldr d7, [x8, :lo12:.l541_9]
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
.l541_0:
    .xword 0xbf9e4286cb0f5398
.l541_1:
    .xword 0x3f7a41a41a41a41a
.l541_2:
    .xword 0xbf5f6ab0d9993c7d
.l541_3:
    .xword 0x3f4b951e2b18ff23
.l541_4:
    .xword 0xbf43813813813814
.l541_5:
    .xword 0x3f4a01a01a01a01a
.l541_6:
    .xword 0xbf66c16c16c16c17
.l541_7:
    .xword 0x41a0000002000000
.l541_8:
    .xword 0x3fed67f1c864beb5
.l541_9:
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
    b.eq .l542_0
    b.vs .l542_0
    fabs d0, d8
    mov x8, #4363988038922010624
    fmov d1, x8
    fcmp d0, d1
    b.pl .l542_1
    fmov d0, #1.00000000
    fdiv d0, d0, d8
    b .l542_0
.l542_1:
    fmov d0, #25.00000000
    fcmp d8, d0
    b.pl .l542_2
    frintm d0, d8
    fcmp d0, d8
    b.ne .l542_2
    fcmp d8, #0.0
    b.pl .l542_3
    mov x8, #9221120237041090560
    b .l542_4
.l542_2:
    adrp x8, .l542_5
    ldr d0, [x8, :lo12:.l542_5]
    fcmp d8, d0
    b.le .l542_6
    mov x8, #9218868437227405312
.l542_4:
    fmov d0, x8
.l542_0:
    ldp x20, x19, [sp, #64]
    ldp x30, x21, [sp, #48]
    ldp d9, d8, [sp, #32]
    ldp d11, d10, [sp, #16]
    ldr d12, [sp], #80
    ret
.l542_6:
    mov x8, #-4582694095826190336
    fmov d0, x8
    fcmp d8, d0
    b.pl .l542_7
    fmov d0, d8
    bl rint
    fmov d9, d0
    fabd d0, d8, d0
    fmov d1, #0.25000000
    fsub d8, d8, d9
    fcmp d0, d1
    b.le .l542_8
    fmov d1, #0.50000000
    adrp x8, .l542_9
    adrp x9, .l542_10
    ldr d3, [x9, :lo12:.l542_10]
    fsub d0, d1, d0
    ldr d1, [x8, :lo12:.l542_9]
    adrp x8, .l542_11
    fmul d1, d0, d1
    fsub d2, d1, d0
    fsub d1, d1, d2
    ldr d2, [x8, :lo12:.l542_11]
    adrp x8, .l542_12
    ldr d6, [x8, :lo12:.l542_12]
    adrp x8, .l542_13
    fmul d2, d0, d2
    fsub d4, d0, d1
    fmul d5, d1, d3
    fmul d1, d1, d6
    fsub d5, d5, d2
    fmul d3, d4, d3
    fadd d3, d5, d3
    ldr d5, [x8, :lo12:.l542_13]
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
    b .l542_14
.l542_3:
    fmov d1, #2.00000000
    fmov d0, #1.00000000
    fcmp d8, d1
    b.le .l542_0
    movi d2, #0000000000000000
    movi d4, #0000000000000000
    adrp x8, .l542_9
    ldr d3, [x8, :lo12:.l542_9]
    mov w8, #3
.l542_15:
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
    b.mi .l542_15
    b .l542_0
.l542_7:
    movi d9, #0000000000000000
    movi d1, #0000000000000000
    fmov d0, d8
    fcmp d8, #0.0
    b.pl .l542_16
    fmov d1, #1.00000000
    fmov d2, #-1.00000000
    fneg d3, d8
    fsub d0, d1, d8
    fadd d2, d0, d2
    fsub d4, d2, d0
    fsub d2, d3, d2
    fadd d1, d4, d1
    fadd d1, d2, d1
.l542_16:
    fmov d2, #15.00000000
    fmov d10, #1.00000000
    adrp x19, .l542_9
    fcmp d0, d2
    b.pl .l542_17
    movi d3, #0000000000000000
    fmov d4, #1.00000000
    ldr d5, [x19, :lo12:.l542_9]
.l542_18:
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
    b.mi .l542_18
.l542_17:
    bl __lasm_stirling
    adrp x8, .l542_19
    fmov d3, #0.50000000
    adrp x10, __lasm_exp_table
    add x10, x10, :lo12:__lasm_exp_table
    ldr d2, [x8, :lo12:.l542_19]
    adrp x8, .l542_20
    ldr d5, [x8, :lo12:.l542_20]
    adrp x8, .l542_21
    ldr d11, [x19, :lo12:.l542_9]
    fmul d2, d0, d2
    ldr d6, [x8, :lo12:.l542_21]
    adrp x8, .l542_22
    ldr d17, [x8, :lo12:.l542_22]
    adrp x8, .l542_23
    fcmp d8, #0.0
    fadd d2, d2, d3
    frintm d4, d2
    fmul d5, d4, d5
    fadd d0, d0, d5
    fmul d5, d4, d6
    fmul d4, d4, d17
    fadd d6, d5, d0
    fadd d1, d1, d4
    ldr d4, [x8, :lo12:.l542_23]
    adrp x8, .l542_24
    fsub d7, d6, d0
    fsub d16, d6, d7
    fsub d5, d5, d7
    fsub d0, d0, d16
    fadd d0, d5, d0
    ldr d5, [x8, :lo12:.l542_24]
    adrp x8, .l542_25
    fadd d1, d1, d0
    fadd d0, d6, d1
    fmul d4, d0, d4
    fadd d4, d4, d5
    ldr d5, [x8, :lo12:.l542_25]
    adrp x8, .l542_26
    fmul d4, d0, d4
    fadd d4, d4, d5
    ldr d5, [x8, :lo12:.l542_26]
    adrp x8, .l542_27
    fmul d4, d0, d4
    fadd d4, d4, d5
    ldr d5, [x8, :lo12:.l542_27]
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
    b.le .l542_28
    fmov d0, d9
    mov w0, w19
    b .l542_29
.l542_8:
    adrp x8, .l542_9
    adrp x9, .l542_10
    ldr d1, [x8, :lo12:.l542_9]
    adrp x8, .l542_11
    ldr d3, [x9, :lo12:.l542_10]
    fmul d1, d0, d1
    fsub d2, d1, d0
    fsub d1, d1, d2
    ldr d2, [x8, :lo12:.l542_11]
    adrp x8, .l542_12
    ldr d6, [x8, :lo12:.l542_12]
    adrp x8, .l542_13
    fmul d2, d0, d2
    fsub d4, d0, d1
    fmul d5, d1, d3
    fmul d1, d1, d6
    fsub d5, d5, d2
    fmul d3, d4, d3
    fadd d3, d5, d3
    ldr d5, [x8, :lo12:.l542_13]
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
.l542_14:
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
    b .l542_0
.l542_28:
    fsub d1, d6, d9
    fadd d12, d0, d1
    fmov d0, d8
    bl rint
    fmov d10, d0
    fabd d0, d8, d0
    adrp x21, .l542_11
    fmov d1, #0.25000000
    adrp x20, .l542_13
    fsub d8, d8, d10
    fcmp d0, d1
    b.le .l542_30
    fmov d1, #0.50000000
    adrp x8, .l542_10
    ldr d3, [x8, :lo12:.l542_10]
    adrp x8, .l542_12
    ldr d6, [x8, :lo12:.l542_12]
    fsub d0, d1, d0
    fmul d1, d0, d11
    fsub d2, d1, d0
    fsub d1, d1, d2
    ldr d2, [x21, :lo12:.l542_11]
    fmul d2, d0, d2
    fsub d4, d0, d1
    fmul d5, d1, d3
    fmul d1, d1, d6
    fsub d5, d5, d2
    fmul d3, d4, d3
    fadd d3, d5, d3
    ldr d5, [x20, :lo12:.l542_13]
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
    b .l542_31
.l542_30:
    fmul d1, d0, d11
    adrp x8, .l542_10
    ldr d3, [x8, :lo12:.l542_10]
    adrp x8, .l542_12
    ldr d6, [x8, :lo12:.l542_12]
    fsub d2, d1, d0
    fsub d1, d1, d2
    ldr d2, [x21, :lo12:.l542_11]
    fmul d2, d0, d2
    fsub d4, d0, d1
    fmul d5, d1, d3
    fmul d1, d1, d6
    fsub d5, d5, d2
    fmul d3, d4, d3
    fadd d3, d5, d3
    ldr d5, [x20, :lo12:.l542_13]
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
.l542_31:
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
    ldr d2, [x21, :lo12:.l542_11]
    fadd d0, d0, d1
    fadd d1, d3, d0
    fdiv d4, d2, d1
    fmul d6, d1, d11
    fsub d3, d3, d1
    fsub d16, d6, d1
    fadd d0, d0, d3
    ldr d3, [x20, :lo12:.l542_13]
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
.l542_29:
    ldp x20, x19, [sp, #64]
    ldp x30, x21, [sp, #48]
    ldp d9, d8, [sp, #32]
    ldp d11, d10, [sp, #16]
    ldr d12, [sp], #80
    b scalbn
    .section .rodata
    .balign 8
.l542_5:
    .xword 0x4065800000000000
.l542_9:
    .xword 0x41a0000002000000
.l542_10:
    .xword 0x400921fb58000000
.l542_11:
    .xword 0x400921fb54442d18
.l542_12:
    .xword 0x3e5dde9740000000
.l542_13:
    .xword 0x3ca1a62633145c07
.l542_19:
    .xword 0x40471547652b82fe
.l542_20:
    .xword 0xbf962e42fee00000
.l542_21:
    .xword 0xbd9a39ef35600000
.l542_22:
    .xword 0xbb993c7673007e5f
.l542_23:
    .xword 0x3f2a01a01a01a01a
.l542_24:
    .xword 0x3f56c16c16c16c17
.l542_25:
    .xword 0x3f81111111111111
.l542_26:
    .xword 0x3fa5555555555555
.l542_27:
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
    b.pl .l543_0
    mov w8, #-1
    b .l543_1
.l543_0:
    b.ne .l543_2
    fmov x8, d8
    cmp x8, #0
    mov w8, #-1
    cneg w8, w8, ge
    b .l543_1
.l543_2:
    mov w8, #1
.l543_1:
    mov x9, #9218868437227405312
    str w8, [x19]
    fmov d1, x9
    fcmp d0, d1
    b.mi .l543_3
    b.gt .l543_3
    fmul d11, d8, d8
    b .l543_4
.l543_3:
    mov x8, #4363988038922010624
    fmov d1, x8
    fcmp d0, d1
    b.pl .l543_5
    fcmp d8, #0.0
    b.ne .l543_6
    mov x8, #9218868437227405312
    fmov d11, x8
    b .l543_4
.l543_5:
    mov x8, #4877398396442247168
    fmov d0, x8
    fcmp d8, d0
    b.le .l543_7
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
    b.hs .l543_8
    movi d1, #0000000000000000
    fmov d0, d8
    bl __lasm_log
    b .l543_9
.l543_7:
    fcmp d8, #0.0
    b.pl .l543_10
    frintm d0, d8
    fcmp d0, d8
    b.ne .l543_11
    mov w8, #1
    fmov d11, x9
    str w8, [x19]
    b .l543_4
.l543_6:
    fmov x8, d8
    mov x9, #-4503599627370496
    and x8, x8, #0x7fffffffffffffff
    add x9, x8, x9
    sub x8, x8, #1
    lsr x9, x9, #53
    cmp x9, #1022
    mov x9, #4503599627370494
    ccmp x8, x9, #0, hi
    b.hi .l543_12
    movi d1, #0000000000000000
    bl __lasm_log
.l543_12:
    fneg d11, d0
    b .l543_4
.l543_8:
    mov x8, #9221120237041090560
    fcmp d8, #0.0
    fmov d0, x8
    mov x8, #-4503599627370496
    fmov d1, x8
    fcsel d0, d0, d8, mi
    fcsel d0, d1, d0, eq
.l543_9:
    fmov d1, #-1.00000000
    fadd d0, d0, d1
    fmul d11, d0, d8
.l543_4:
    fmov d0, d11
    ldp x20, x19, [sp, #80]
    ldp x22, x21, [sp, #64]
    ldp x30, x23, [sp, #48]
    ldp d9, d8, [sp, #32]
    ldp d11, d10, [sp, #16]
    ldr d12, [sp], #96
    ret
.l543_10:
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
    b.pl .l543_13
    adrp x8, .l543_14
    adrp x9, .l543_15
    fcmp d8, d0
    ldr d2, [x8, :lo12:.l543_14]
    ldr d3, [x9, :lo12:.l543_15]
    adrp x8, .l543_16
    ldr d4, [x8, :lo12:.l543_16]
    adrp x8, .l543_17
    adrp x9, .l543_18
    fmul d2, d1, d2
    fmul d3, d1, d3
    fsub d5, d2, d1
    fadd d3, d3, d4
    fsub d4, d2, d5
    fmul d3, d1, d3
    ldr d2, [x8, :lo12:.l543_17]
    adrp x8, .l543_19
    ldr d5, [x9, :lo12:.l543_18]
    adrp x9, .l543_20
    ldr d6, [x8, :lo12:.l543_19]
    fmul d7, d1, d2
    adrp x8, .l543_21
    fmul d16, d4, d5
    fadd d3, d3, d6
    ldr d6, [x8, :lo12:.l543_21]
    fsub d17, d1, d4
    adrp x8, .l543_22
    fmul d4, d4, d6
    ldr d18, [x8, :lo12:.l543_22]
    adrp x8, .l543_23
    fsub d16, d16, d7
    fmul d3, d1, d3
    fmul d5, d17, d5
    fmul d6, d17, d6
    fsub d4, d16, d4
    fadd d3, d3, d18
    ldr d16, [x9, :lo12:.l543_20]
    fadd d4, d5, d4
    fmul d3, d1, d3
    ldr d5, [x8, :lo12:.l543_23]
    fmul d5, d1, d5
    fsub d4, d4, d6
    fmul d6, d1, d1
    fadd d3, d3, d16
    fadd d4, d4, d5
    fmul d3, d6, d3
    fsub d3, d3, d4
    fsub d9, d3, d7
    b.pl .l543_24
    fmov d11, d9
    b .l543_4
.l543_13:
    fmov d12, #15.00000000
    fcmp d8, d12
    b.pl .l543_25
    movi d2, #0000000000000000
    movi d9, #0000000000000000
    adrp x8, .l543_14
    movi d1, #0000000000000000
    fmov d0, d8
    ldr d4, [x8, :lo12:.l543_14]
    fmov d3, #1.00000000
    fmov d10, #1.00000000
.l543_26:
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
    b.mi .l543_26
    b .l543_27
.l543_11:
    fmov d0, d8
    bl rint
    fmov d9, d0
    fabd d0, d8, d0
    adrp x23, .l543_28
    fmov d1, #0.25000000
    adrp x22, .l543_29
    adrp x21, .l543_30
    adrp x20, .l543_31
    fsub d10, d8, d9
    fcmp d0, d1
    b.le .l543_32
    fmov d1, #0.50000000
    adrp x8, .l543_14
    ldr d3, [x22, :lo12:.l543_29]
    ldr d6, [x21, :lo12:.l543_30]
    fsub d0, d1, d0
    ldr d1, [x8, :lo12:.l543_14]
    fmul d1, d0, d1
    fsub d2, d1, d0
    fsub d1, d1, d2
    ldr d2, [x23, :lo12:.l543_28]
    fmul d2, d0, d2
    fsub d4, d0, d1
    fmul d5, d1, d3
    fmul d1, d1, d6
    fsub d5, d5, d2
    fmul d3, d4, d3
    fadd d3, d5, d3
    ldr d5, [x20, :lo12:.l543_31]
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
    b .l543_33
.l543_24:
    movi d11, #0000000000000000
    fcmp d1, #0.0
    b.eq .l543_4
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
    b .l543_34
.l543_25:
    movi d1, #0000000000000000
    movi d9, #0000000000000000
    fmov d10, #1.00000000
    fmov d0, d8
.l543_27:
    bl __lasm_stirling
    fmov d11, d0
    fcmp d8, d12
    b.ge .l543_4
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
.l543_34:
    fadd d0, d0, d4
    fadd d0, d1, d0
    fadd d11, d2, d0
    b .l543_4
.l543_32:
    adrp x8, .l543_14
    ldr d3, [x22, :lo12:.l543_29]
    ldr d6, [x21, :lo12:.l543_30]
    ldr d1, [x8, :lo12:.l543_14]
    fmul d1, d0, d1
    fsub d2, d1, d0
    fsub d1, d1, d2
    ldr d2, [x23, :lo12:.l543_28]
    fmul d2, d0, d2
    fsub d4, d0, d1
    fmul d5, d1, d3
    fmul d1, d1, d6
    fsub d5, d5, d2
    fmul d3, d4, d3
    fadd d3, d5, d3
    ldr d5, [x20, :lo12:.l543_31]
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
.l543_33:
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
    b.pl .l543_35
    movi d16, #0000000000000000
    adrp x8, .l543_14
    fmov d6, #1.00000000
    ldr d7, [x8, :lo12:.l543_14]
.l543_36:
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
    b.mi .l543_36
    ldr d4, [x23, :lo12:.l543_28]
    fmul d5, d16, d4
.l543_35:
    adrp x8, .l543_14
    ldr d16, [x22, :lo12:.l543_29]
    ldr d19, [x21, :lo12:.l543_30]
    ldr d4, [x8, :lo12:.l543_14]
    fabs d2, d2
    mov x8, #-9223372036854775808
    fmul d6, d3, d4
    fsub d7, d6, d3
    fsub d6, d6, d7
    ldr d7, [x23, :lo12:.l543_28]
    fmul d7, d3, d7
    fsub d17, d3, d6
    fmul d18, d6, d16
    fmul d6, d6, d19
    fsub d18, d18, d7
    fmul d16, d17, d16
    fadd d16, d18, d16
    ldr d18, [x20, :lo12:.l543_31]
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
    b .l543_4
    .section .rodata
    .balign 8
.l543_14:
    .xword 0x41a0000002000000
.l543_15:
    .xword 0x3fc5b40cb100c306
.l543_16:
    .xword 0xbfca8b9c17aa6149
.l543_17:
    .xword 0x3fe2788cfc6fb619
.l543_18:
    .xword 0x3fe2788d00000000
.l543_19:
    .xword 0x3fd151322ac7d848
.l543_20:
    .xword 0x3fea51a6625307d3
.l543_21:
    .xword 0x3e3c824f38000000
.l543_22:
    .xword 0xbfd9a4d55beab2d7
.l543_23:
    .xword 0xbc56cb90701fbfab
.l543_28:
    .xword 0x400921fb54442d18
.l543_29:
    .xword 0x400921fb58000000
.l543_30:
    .xword 0x3e5dde9740000000
.l543_31:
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
    b.pl .l545_0
    fmov d0, #0.50000000
    adrp x8, .l545_1
    cmp w19, #0
    ldr d10, [x8, :lo12:.l545_1]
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
.l545_2:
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
    cbz w19, .l545_3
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
.l545_3:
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
    cbz w20, .l545_4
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
.l545_4:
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
    b.mi .l545_5
    cmp w8, #90
    add w8, w8, #1
    b.ne .l545_2
.l545_5:
    cbz w20, .l545_6
    movi d1, #0000000000000000
    movi d14, #0000000000000000
    bl __lasm_log
    adrp x8, .l545_7
    ldr d2, [x8, :lo12:.l545_7]
    adrp x8, .l545_8
    fadd d3, d0, d2
    fsub d4, d3, d0
    fsub d5, d3, d4
    fsub d2, d2, d4
    ldr d4, [x8, :lo12:.l545_8]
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
    cbz w19, .l545_9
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
.l545_9:
    fsub d2, d1, d12
    fneg d4, d12
    adrp x8, .l545_10
    fsub d0, d0, d11
    fsub d3, d2, d1
    fsub d5, d2, d3
    fsub d3, d4, d3
    fsub d1, d1, d5
    fadd d1, d3, d1
    ldr d3, [x8, :lo12:.l545_10]
    adrp x8, .l545_11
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
    ldr d6, [x8, :lo12:.l545_11]
    adrp x8, .l545_12
    ldr d17, [x8, :lo12:.l545_12]
    adrp x8, .l545_13
    ldr d2, [x8, :lo12:.l545_13]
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
    b .l545_6
.l545_0:
    mov x8, #4877398396442247168
    fmov d0, x8
    fcmp d8, d0
    b.pl .l545_14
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
.l545_15:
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
    b.mi .l545_16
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
    b.ne .l545_15
    b .l545_16
.l545_14:
    movi d9, #0000000000000000
    fmov d10, #1.00000000
.l545_16:
    fmov d0, d8
    add x0, sp, #8
    mov x1, sp
    bl sincos
    cbz w19, .l545_17
    ldp d1, d0, [sp]
    fadd d2, d0, d1
    fsub d0, d0, d1
    fneg d1, d2
    b .l545_18
.l545_17:
    ldp d1, d2, [sp]
    fadd d0, d1, d2
    fsub d1, d2, d1
.l545_18:
    fmul d2, d10, d0
    fmul d3, d9, d1
    cmp w20, #0
    fmul d1, d10, d1
    fmul d0, d9, d0
    adrp x8, .l545_19
    fsub d2, d2, d3
    fadd d0, d0, d1
    ldr d1, [x8, :lo12:.l545_19]
    fcsel d0, d2, d0, eq
    fmul d9, d0, d1
    fmov d0, d8
    bl sqrt
    fdiv d9, d9, d0
.l545_6:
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
.l545_1:
    .xword 0x41a0000002000000
.l545_7:
    .xword 0x3fe2788cfc6fb619
.l545_8:
    .xword 0xbc56cb90701fbfab
.l545_10:
    .xword 0x3ff921fb54442d18
.l545_11:
    .xword 0x3ff921fb58000000
.l545_12:
    .xword 0x3e4dde9740000000
.l545_13:
    .xword 0xbc91a62633145c07
    .balign 8
.l545_19:
    .xword 0x3fe20dd750429b6d
    .balign 4

j0:
    fabs d1, d0
    mov x8, #9218868437227405312
    fmov d2, x8
    fcmp d1, d2
    b.pl .l546_0
    fmov d0, d1
    mov w0, wzr
    mov w1, wzr
    b __lasm_bessel
.l546_0:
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
    b.pl .l547_0
    mov x8, #4485585228861014016
    fmov d1, x8
    fcmp d0, d1
    b.pl .l547_1
    fmov d0, #0.50000000
    fmul d2, d2, d0
    b .l547_2
.l547_0:
    fcmp d2, d2
    b.vs .l547_2
    movi v0.2d, #0xffffffffffffffff
    movi d1, #0000000000000000
    fneg v0.2d, v0.2d
    bsl v0.16b, v1.16b, v2.16b
    ret
.l547_1:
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
.l547_2:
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
    b.hs .l548_0
    mov w0, wzr
    mov w1, #1
    b __lasm_bessel
.l548_0:
    fcmp d0, #0.0
    b.ne .l548_1
    mov x8, #-4503599627370496
    fmov d1, x8
    b .l548_2
.l548_1:
    mov x8, #9218868437227405312
    movi d1, #0000000000000000
    fmov d2, x8
    fcmp d0, d2
    b.eq .l548_2
    mov x8, #9221120237041090560
    fcmp d0, #0.0
    fmov d1, x8
    fcsel d1, d1, d0, mi
.l548_2:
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
    b.hs .l549_0
    mov x8, #4363988038922010624
    fmov d1, x8
    fcmp d0, d1
    b.pl .l549_1
    adrp x8, .l549_2
    ldr d1, [x8, :lo12:.l549_2]
    fmul d0, d0, d1
    fmov d1, #-1.00000000
    fdiv d1, d1, d0
    b .l549_3
.l549_0:
    fcmp d0, #0.0
    b.ne .l549_4
    mov x8, #-4503599627370496
    fmov d1, x8
    b .l549_3
.l549_1:
    mov w0, #1
    mov w1, #1
    b __lasm_bessel
.l549_4:
    mov x8, #9218868437227405312
    movi d1, #0000000000000000
    fmov d2, x8
    fcmp d0, d2
    b.eq .l549_3
    mov x8, #9221120237041090560
    fcmp d0, #0.0
    fmov d1, x8
    fcsel d1, d1, d0, mi
.l549_3:
    fmov d0, d1
    ret
    .section .rodata
    .balign 8
.l549_2:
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
    b.vs .l550_0
    fneg d1, d0
    cmp w0, #0
    cneg w19, w0, mi
    fcsel d2, d1, d0, lt
    subs w20, w19, #1
    b.hi .l550_1
    cbz w0, .l550_2
    ldp x20, x19, [sp, #80]
    fmov d0, d2
    ldp d9, d8, [sp, #48]
    ldr x30, [sp, #64]
    ldp d11, d10, [sp, #32]
    ldp d13, d12, [sp, #16]
    add sp, sp, #96
    b j1
.l550_1:
    fmov x8, d0
    mov x9, #9218868437227405312
    and x8, x8, #0x7fffffffffffffff
    cmp x8, x9
    ccmp x8, #0, #4, ne
    b.ne .l550_3
    movi v0.2d, #0xffffffffffffffff
    movi d1, #0000000000000000
    tst w19, #0x1
    fneg v0.2d, v0.2d
    bsl v0.16b, v1.16b, v2.16b
    fcsel d0, d1, d0, eq
    b .l550_0
.l550_3:
    fabs d8, d0
    scvtf d0, w19
    str q2, [sp]
    fcmp d8, d0
    b.ge .l550_4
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
    b.lt .l550_5
    fmov d0, #1.00000000
    add w8, w8, w19
    add w8, w8, #61
.l550_6:
    sub w8, w8, #1
    scvtf d1, w8
    cmp w8, w19
    fmul d1, d9, d1
    fsub d1, d1, d11
    fdiv d11, d0, d1
    b.gt .l550_6
.l550_5:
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
.l550_7:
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
    b.gt .l550_7
    fmov d0, d8
    mov w0, wzr
    mov w1, wzr
    bl __lasm_bessel
    mov x8, #4485585228861014016
    fmov d9, d0
    fmov d1, x8
    fcmp d8, d1
    b.pl .l550_8
    fmov d0, #0.50000000
    fmul d0, d8, d0
    b .l550_9
.l550_2:
    fabs d1, d0
    mov x8, #9218868437227405312
    fmov d2, x8
    fcmp d1, d2
    b.pl .l550_10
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
.l550_4:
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
.l550_11:
    scvtf d1, w8
    fmov d2, d0
    subs w20, w20, #1
    add w8, w8, #2
    fdiv d1, d1, d8
    fmul d0, d0, d1
    fsub d0, d0, d9
    fmov d9, d2
    b.ne .l550_11
.l550_12:
    movi d1, #0000000000000000
    ldr q3, [sp]
    tst w19, #0x1
    fneg d2, d0
    fccmp d3, d1, #0, ne
    fcsel d0, d0, d2, pl
    b .l550_0
.l550_10:
    movi d1, #0000000000000000
    fcmp d0, d0
    fcsel d0, d1, d0, vc
.l550_0:
    ldp x20, x19, [sp, #80]
    ldr x30, [sp, #64]
    ldp d9, d8, [sp, #48]
    ldp d11, d10, [sp, #32]
    ldp d13, d12, [sp, #16]
    add sp, sp, #96
    ret
.l550_8:
    fmov d0, d8
    mov w0, #1
    mov w1, wzr
    bl __lasm_bessel
.l550_9:
    fdiv d1, d0, d13
    fabs d3, d9
    fabs d0, d0
    fcmp d3, d0
    fdiv d2, d9, d12
    fcsel d0, d1, d2, lt
    fcmp d10, #0.0
    fmul d0, d11, d0
    b.le .l550_12
    fcmp d0, #0.0
    b.eq .l550_12
    mov x8, #3256102530588868608
    fmov d1, #-1.00000000
    fmov d2, x8
.l550_13:
    fadd d10, d10, d1
    fmul d0, d0, d2
    fcmp d10, #0.0
    b.le .l550_12
    fcmp d0, #0.0
    b.ne .l550_13
    b .l550_12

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
    b.hs .l551_0
    fmov d0, d8
    mov w19, w0
    bl y0
    fmov d9, d0
    fmov d0, d8
    bl y1
    cbz w19, .l551_1
    cmp w21, #2
    b.lo .l551_2
    mov x8, #-4503599627370496
    fmov d1, x8
    fcmp d0, d1
    b.le .l551_2
    mov w8, #2
    mov x9, #-4503599627370496
    mov w10, #2
.l551_3:
    scvtf d1, w8
    fmov d2, d9
    cmp w10, w21
    fmov d9, d0
    fdiv d1, d1, d8
    fmul d0, d0, d1
    fsub d0, d0, d2
    b.hs .l551_2
    fmov d1, x9
    add w10, w10, #1
    add w8, w8, #2
    fcmp d0, d1
    b.gt .l551_3
.l551_2:
    fneg d1, d0
    mov w8, #-2147483647
    cmp w20, w8
    fcsel d9, d1, d0, eq
    b .l551_1
.l551_0:
    fcmp d8, #0.0
    b.ne .l551_4
    mov x8, #-4503599627370496
    fmov d0, x8
    b .l551_5
.l551_4:
    mov x8, #9218868437227405312
    movi d0, #0000000000000000
    fmov d1, x8
    fcmp d8, d1
    b.eq .l551_5
    mov x8, #9221120237041090560
    fcmp d8, #0.0
    fmov d0, x8
    fcsel d0, d0, d8, mi
.l551_5:
    movi d1, #0000000000000000
    mov w8, #-2147483647
    fneg d2, d0
    cmp w20, w8
    fccmp d8, d1, #0, eq
    fcsel d9, d2, d0, eq
.l551_1:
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
    b.hs .l558_0
    str x30, [sp, #-16]!
    movi d1, #0000000000000000
    bl __lasm_log
    ldr x30, [sp], #16
    b .l558_1
.l558_0:
    mov x8, #9221120237041090560
    fcmp s1, #0.0
    fmov d1, x8
    mov x8, #-4503599627370496
    fcsel d0, d1, d0, mi
    fmov d1, x8
    fcsel d0, d1, d0, eq
.l558_1:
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
    b.pl .l579_0
    str x30, [sp, #-16]!
    fmov d0, d1
    mov w0, wzr
    mov w1, wzr
    bl __lasm_bessel
    ldr x30, [sp], #16
    b .l579_1
.l579_0:
    movi d1, #0000000000000000
    fcmp s0, s0
    fcsel d0, d1, d2, vc
.l579_1:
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

__muldc3:
    fmul d16, d1, d3
    fmul d17, d0, d2
    fmul d7, d0, d3
    fmul d6, d1, d2
    fsub d4, d17, d16
    fadd d5, d6, d7
    fcmp d4, d4
    fccmp d5, d5, #0, vs
    b.vc .l600_0
    fsub d18, d0, d0
    fcmp d0, d0
    cset w8, vc
    fcmp d18, d18
    csel w9, wzr, w8, vc
    cmp w9, #1
    b.ne .l600_1
    fsub d18, d1, d1
    b .l600_2
.l600_1:
    fcmp d1, d1
    mov w8, #1
    b.vs .l600_3
    fsub d18, d1, d1
    fcmp d18, d18
    b.vc .l600_3
.l600_2:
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
.l600_3:
    fsub d18, d2, d2
    fcmp d2, d2
    b.vs .l600_4
    fcmp d18, d18
    b.vc .l600_4
    fsub d19, d3, d3
    b .l600_5
.l600_4:
    fcmp d3, d3
    b.vs .l600_6
    fsub d19, d3, d3
    fcmp d19, d19
    b.vc .l600_6
.l600_5:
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
.l600_7:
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
.l600_0:
    fmov d0, d4
    fmov d1, d5
    ret
.l600_6:
    cbz w8, .l600_7
    fcmp d17, d17
    b.vs .l600_8
    fsub d17, d17, d17
    fcmp d17, d17
    b.vs .l600_9
.l600_8:
    fcmp d16, d16
    b.vs .l600_10
    fsub d16, d16, d16
    fcmp d16, d16
    b.vs .l600_9
.l600_10:
    fcmp d7, d7
    b.vs .l600_11
    fsub d7, d7, d7
    fcmp d7, d7
    b.vs .l600_9
.l600_11:
    fcmp d6, d6
    b.vs .l600_0
    fsub d6, d6, d6
    fcmp d6, d6
    b.vc .l600_0
.l600_9:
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
    b .l600_7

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
    b.eq .l601_0
    b.vs .l601_0
    fsub d2, d0, d0
    fmov d4, d8
    fmov d3, d9
    fcmp d2, d2
    b.vs .l601_0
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
.l601_0:
    fcmp d10, d11
    fcsel d0, d10, d11, gt
    fcmp d0, #0.0
    b.eq .l601_1
    b.vs .l601_1
    fsub d2, d0, d0
    fcmp d2, d2
    b.vs .l601_1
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
.l601_1:
    fmul d0, d3, d3
    fmul d2, d4, d4
    fadd d11, d2, d0
    fcmp d11, #0.0
    b.eq .l601_2
    ldr q0, [sp, #48]
    fsub d5, d0, d0
    fsub d0, d1, d1
    fcmp d5, d5
    b.vs .l601_3
    fcmp d0, d0
    b.vc .l601_2
.l601_3:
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
    b.vs .l601_4
    bit v1.16b, v2.16b, v3.16b
.l601_4:
    fmov d4, d8
    fmov d3, d9
.l601_2:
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
    b.vc .l601_5
    fcmp d1, d1
    b.vc .l601_5
    fcmp d11, #0.0
    ldr q5, [sp, #32]
    b.ne .l601_6
    fcmp d5, d5
    b.vc .l601_7
    ldr q0, [sp, #48]
    fcmp d0, d0
    b.vc .l601_7
.l601_6:
    ldr q2, [sp, #48]
    ldr q4, [sp, #16]
    fsub d0, d2, d2
    fcmp d2, d2
    b.vs .l601_8
    fcmp d0, d0
    b.vc .l601_8
    fsub d2, d4, d4
    ldr q6, [sp]
    fcmp d2, d2
    b.vc .l601_9
    b .l601_10
.l601_8:
    fsub d2, d4, d4
    ldr q6, [sp]
    fcmp d2, d5
    b.vs .l601_10
    fsub d3, d5, d5
    fcmp d3, d3
    b.vc .l601_10
.l601_9:
    fsub d2, d6, d6
    fcmp d2, d2
    b.vs .l601_11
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
    b .l601_5
.l601_7:
    movi v0.2d, #0xffffffffffffffff
    mov x8, #9218868437227405312
    ldr q2, [sp, #16]
    fmov d1, x8
    fneg v0.2d, v0.2d
    bsl v0.16b, v1.16b, v2.16b
    ldr q1, [sp, #48]
    fmul d10, d0, d1
    fmul d1, d0, d5
    b .l601_5
.l601_11:
    fsub d2, d4, d4
.l601_10:
    fcmp d4, d4
    b.vs .l601_12
    fcmp d2, d2
    b.vc .l601_12
    fcmp d0, d0
    b.vc .l601_13
    b .l601_5
.l601_12:
    fsub d3, d6, d6
    fcmp d3, d3
    b.vc .l601_5
    fcmp d0, d6
    b.vs .l601_5
.l601_13:
    fsub d0, d5, d5
    fcmp d0, d0
    b.vs .l601_5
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
.l601_5:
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
    b.vc .l602_0
    fsub s18, s0, s0
    fcmp s0, s0
    cset w8, vc
    fcmp s18, s18
    csel w9, wzr, w8, vc
    cmp w9, #1
    b.ne .l602_1
    fsub s18, s1, s1
    b .l602_2
.l602_1:
    fcmp s1, s1
    mov w8, #1
    b.vs .l602_3
    fsub s18, s1, s1
    fcmp s18, s18
    b.vc .l602_3
.l602_2:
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
.l602_3:
    fsub s18, s2, s2
    fcmp s2, s2
    b.vs .l602_4
    fcmp s18, s18
    b.vc .l602_4
    fsub s19, s3, s3
    b .l602_5
.l602_4:
    fcmp s3, s3
    b.vs .l602_6
    fsub s19, s3, s3
    fcmp s19, s19
    b.vc .l602_6
.l602_5:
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
.l602_7:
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
.l602_0:
    fmov s0, s4
    fmov s1, s5
    ret
.l602_6:
    cbz w8, .l602_7
    fcmp s17, s17
    b.vs .l602_8
    fsub s17, s17, s17
    fcmp s17, s17
    b.vs .l602_9
.l602_8:
    fcmp s16, s16
    b.vs .l602_10
    fsub s16, s16, s16
    fcmp s16, s16
    b.vs .l602_9
.l602_10:
    fcmp s7, s7
    b.vs .l602_11
    fsub s7, s7, s7
    fcmp s7, s7
    b.vs .l602_9
.l602_11:
    fcmp s6, s6
    b.vs .l602_0
    fsub s6, s6, s6
    fcmp s6, s6
    b.vc .l602_0
.l602_9:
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
    b .l602_7

__lasm_divsc3:
    fmul s4, s2, s2
    fmul s5, s3, s3
    fadd s6, s4, s5
    fsub s5, s0, s0
    fsub s4, s1, s1
    fcmp s6, #0.0
    fccmp s5, s4, #0, ne
    b.vs .l603_0
.l603_1:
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
    b.vc .l603_2
    fcmp s6, #0.0
    b.ne .l603_3
    fcmp s1, s1
    b.vc .l603_4
    fcmp s0, s0
    b.vc .l603_4
.l603_3:
    fsub s6, s0, s0
    fcmp s0, s0
    b.vs .l603_5
    fcmp s6, s6
    b.vc .l603_5
    fsub s7, s2, s2
    fcmp s7, s7
    b.vc .l603_6
    b .l603_7
.l603_5:
    fsub s7, s2, s2
    fcmp s7, s1
    b.vs .l603_7
    fsub s16, s1, s1
    fcmp s16, s16
    b.vc .l603_7
.l603_6:
    fsub s7, s3, s3
    fcmp s7, s7
    b.vs .l603_8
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
    b .l603_2
.l603_4:
    mov w8, #2139095040
    mvni v3.4s, #128, lsl #24
    fmov s4, w8
    bit v2.16b, v4.16b, v3.16b
    fmul s4, s2, s0
    fmul s5, s2, s1
    b .l603_2
.l603_0:
    mvni v16.4s, #128, lsl #24
    movi d7, #0000000000000000
    fcmp s5, s5
    mov v17.16b, v16.16b
    bsl v17.16b, v7.16b, v0.16b
    fcsel s0, s0, s17, vs
    fcmp s4, s4
    b.vs .l603_1
    bit v1.16b, v7.16b, v16.16b
    b .l603_1
.l603_8:
    fsub s7, s2, s2
.l603_7:
    fcmp s2, s2
    b.vs .l603_9
    fcmp s7, s7
    b.vc .l603_9
    fcmp s6, s6
    b.vc .l603_10
    b .l603_2
.l603_9:
    fsub s16, s3, s3
    fcmp s16, s16
    b.vc .l603_2
    fcmp s6, s3
    b.vs .l603_2
.l603_10:
    fsub s6, s1, s1
    fcmp s6, s6
    b.vs .l603_2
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
.l603_2:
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
    b.hs .l610_0
    mov x0, xzr
    cbz x4, .l610_1
    mov x1, xzr
    stp x8, x9, [x4]
    ret
.l610_0:
    cbz x3, .l610_2
    clz x10, x3
    cbz x10, .l610_3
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
.l610_4:
    udiv x17, x9, x14
    lsr x18, x12, #32
    mov w16, w1
    msub x0, x17, x14, x9
.l610_5:
    lsr x1, x17, #32
    cbnz x1, .l610_6
    mul x1, x17, x15
    orr x2, x18, x0, lsl #32
    cmp x1, x2
    b.ls .l610_7
.l610_6:
    add x0, x0, x14
    sub x17, x17, #1
    lsr x1, x0, #32
    cbz x1, .l610_5
.l610_7:
    orr x9, x18, x9, lsl #32
    orr x12, x17, x12, lsl #32
    mov w1, wzr
    msub x9, x17, x8, x9
    tbnz w16, #0, .l610_4
    and x14, x11, #0xfffffffffffffffe
    and x13, x13, #0xfffffffffffffffe
    mul x15, x14, x12
    umulh x14, x14, x12
    cmp x13, x15
    sbcs xzr, x9, x14
    cset w16, lo
    sub x0, x12, x16
    cbz x4, .l610_1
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
    b .l610_8
.l610_2:
    cbz x2, .l610_9
    cbz x9, .l610_10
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
.l610_11:
    udiv x14, x8, x11
    lsr x15, x1, #32
    mov w13, w17
    msub x16, x14, x11, x8
.l610_12:
    lsr x17, x14, #32
    cbnz x17, .l610_13
    mul x17, x14, x12
    orr x18, x15, x16, lsl #32
    cmp x17, x18
    b.ls .l610_14
.l610_13:
    add x16, x16, x11
    sub x14, x14, #1
    lsr x17, x16, #32
    cbz x17, .l610_12
.l610_14:
    orr x8, x15, x8, lsl #32
    orr x1, x14, x1, lsl #32
    mov w17, wzr
    msub x8, x14, x9, x8
    tbnz w13, #0, .l610_11
    mov w17, #1
.l610_15:
    udiv x14, x8, x11
    lsr x15, x0, #32
    mov w13, w17
    msub x16, x14, x11, x8
.l610_16:
    lsr x17, x14, #32
    cbnz x17, .l610_17
    mul x17, x14, x12
    orr x18, x15, x16, lsl #32
    cmp x17, x18
    b.ls .l610_18
.l610_17:
    add x16, x16, x11
    sub x14, x14, #1
    lsr x17, x16, #32
    cbz x17, .l610_16
.l610_18:
    orr x8, x15, x8, lsl #32
    orr x0, x14, x0, lsl #32
    mov w17, wzr
    msub x8, x14, x9, x8
    tbnz w13, #0, .l610_15
    cbz x4, .l610_19
    lsr x8, x8, x10
    stp x8, xzr, [x4]
    ret
.l610_3:
    mov x1, xzr
    cbz x4, .l610_20
    subs x8, x8, x2
    sbc x9, x9, x3
    stp x8, x9, [x4]
.l610_20:
    mov w0, #1
    ret
.l610_10:
    udiv x0, x8, x2
    cbz x4, .l610_1
    msub x8, x0, x2, x8
    str xzr, [x4, #8]
.l610_8:
    str x8, [x4]
.l610_1:
    mov x1, xzr
.l610_19:
    ret
.l610_9:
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
    cbz x1, .l617_0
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
.l617_0:
    ucvtf d0, x0
    ret

__floattidf:
    tbnz x1, #63, .l618_0
    b __floatuntidf
.l618_0:
    str x30, [sp, #-16]!
    negs x0, x0
    ngc x1, x1
    bl __floatuntidf
    fneg d0, d0
    ldr x30, [sp], #16
    ret

__floatuntisf:
    cbz x1, .l619_0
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
.l619_0:
    ucvtf s0, x0
    ret

__floattisf:
    tbnz x1, #63, .l620_0
    b __floatuntisf
.l620_0:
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
    b.ge .l621_0
    mov x0, xzr
    mov x1, xzr
    ret
.l621_0:
    mov x8, #5183643171103440896
    fmov d1, x8
    fcmp d0, d1
    b.ge .l621_1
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
.l621_1:
    mov x0, #-1
    mov x1, #-1
    ret

__fixdfti:
    fabs d1, d0
    mov x8, #5179139571476070400
    fmov d2, x8
    fcmp d1, d2
    b.ge .l622_0
    fmov d2, #1.00000000
    fcmp d1, d2
    b.ge .l622_1
    mov x8, xzr
    mov x9, xzr
    b .l622_2
.l622_0:
    fcmp d0, #0.0
    mov x8, #-9223372036854775808
    mov x9, #9223372036854775807
    csel x1, x9, x8, gt
    csetm x0, gt
    ret
.l622_1:
    mov x8, #5183643171103440896
    fmov d2, x8
    fcmp d1, d2
    b.ge .l622_3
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
    b .l622_2
.l622_3:
    mov x8, #-1
    mov x9, #-1
.l622_2:
    negs x10, x8
    ngc x11, x9
    fcmp d0, #0.0
    csel x0, x10, x8, mi
    csel x1, x11, x9, mi
    ret

__fixunssfti:
    fmov s1, #1.00000000
    fcmp s0, s1
    b.ge .l623_0
    mov x0, xzr
    mov x1, xzr
    ret
.l623_0:
    fcvt d0, s0
    mov x8, #5183643171103440896
    fmov d1, x8
    fcmp d0, d1
    b.ge .l623_1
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
.l623_1:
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
.l625_0:
    neg w10, w9
    lsr w11, w9, #1
    lsr w10, w8, w10
    cmp w10, #0
    csel w10, w9, wzr, eq
    cmp w9, #2
    mov w9, w11
    lsl w8, w8, w10
    add w0, w10, w0
    b.hs .l625_0
    ret

__clzdi2:
    lsr x8, x0, #32
    cbz w8, .l626_0
    mov w0, wzr
    mov w9, #16
.l626_1:
    neg w10, w9
    lsr w11, w9, #1
    lsr w10, w8, w10
    cmp w10, #0
    csel w10, w9, wzr, eq
    cmp w9, #2
    mov w9, w11
    lsl w8, w8, w10
    add w0, w10, w0
    b.hs .l626_1
    ret
.l626_0:
    mov w9, #16
.l626_2:
    neg w10, w9
    lsr w11, w9, #1
    lsr w10, w0, w10
    cmp w10, #0
    csel w10, w9, wzr, eq
    cmp w9, #1
    mov w9, w11
    lsl w0, w0, w10
    add w8, w10, w8
    b.hi .l626_2
    add w0, w8, #32
    ret

__ctzsi2:
    neg w10, w0
    mov w8, wzr
    mov w9, #16
    and w10, w10, w0
.l627_0:
    neg w11, w9
    lsr w12, w9, #1
    lsr w11, w10, w11
    cmp w11, #0
    csel w11, w9, wzr, eq
    cmp w9, #1
    mov w9, w12
    lsl w10, w10, w11
    add w8, w11, w8
    b.hi .l627_0
    mov w9, #31
    sub w0, w9, w8
    ret

__ctzdi2:
    mov w8, wzr
    cbz w0, .l628_0
    neg w9, w0
    mov w10, #16
    and w9, w9, w0
.l628_1:
    neg w11, w10
    lsr w12, w10, #1
    lsr w11, w9, w11
    cmp w11, #0
    csel w11, w10, wzr, eq
    cmp w10, #1
    mov w10, w12
    lsl w9, w9, w11
    add w8, w11, w8
    b.hi .l628_1
    mov w9, #31
    b .l628_2
.l628_0:
    lsr x9, x0, #32
    neg w10, w9
    and w9, w10, w9
    mov w10, #16
.l628_3:
    neg w11, w10
    lsr w12, w10, #1
    lsr w11, w9, w11
    cmp w11, #0
    csel w11, w10, wzr, eq
    cmp w10, #1
    mov w10, w12
    lsl w9, w9, w11
    add w8, w11, w8
    b.hi .l628_3
    mov w9, #63
.l628_2:
    sub w0, w9, w8
    ret

__ffsdi2:
    cbz x0, .l629_0
    str x30, [sp, #-16]!
    bl __ctzdi2
    add w0, w0, #1
    ldr x30, [sp], #16
.l629_0:
    ret

__ffssi2:
    cbz w0, .l630_0
    neg w9, w0
    mov w8, wzr
    mov w10, #16
    and w9, w9, w0
.l630_1:
    neg w11, w10
    lsr w12, w10, #1
    lsr w11, w9, w11
    cmp w11, #0
    csel w11, w10, wzr, eq
    cmp w10, #1
    mov w10, w12
    lsl w9, w9, w11
    add w8, w11, w8
    b.hi .l630_1
    mov w9, #32
    sub w0, w9, w8
.l630_0:
    ret

ffs:
    cbz w0, .l631_0
    neg w9, w0
    mov w8, wzr
    mov w10, #16
    and w9, w9, w0
.l631_1:
    neg w11, w10
    lsr w12, w10, #1
    lsr w11, w9, w11
    cmp w11, #0
    csel w11, w10, wzr, eq
    cmp w10, #1
    mov w10, w12
    lsl w9, w9, w11
    add w8, w11, w8
    b.hi .l631_1
    mov w9, #32
    sub w0, w9, w8
.l631_0:
    ret

ffsll:
    cbz x0, .l632_0
    str x30, [sp, #-16]!
    bl __ctzdi2
    add w0, w0, #1
    ldr x30, [sp], #16
.l632_0:
    ret

ffsl:
    cbz x0, .l633_0
    str x30, [sp, #-16]!
    bl __ctzdi2
    add w0, w0, #1
    ldr x30, [sp], #16
.l633_0:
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
    b.ne .l641_0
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
    b .l641_1
.l641_0:
    add w10, w10, w2, asr #1
    sub w10, w10, #1023
    cmp w10, w2
    b.ge .l641_2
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
.l641_1:
    orr w0, w9, w8
    ret
.l641_2:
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
    cbz x8, .l651_0
    mov w8, #32767
    cmp w1, w8
    b.lt .l651_1
    mov x8, xzr
    orr x0, x0, #0x7fff000000000000
    b .l651_0
.l651_1:
    cmp w1, #0
    b.gt .l651_2
    mov w8, #1
    mov w9, #128
    sub w8, w8, w1
    cmp w8, #128
    csel w8, w8, w9, lt
    cmp w8, #127
    b.ls .l651_3
    mov w1, wzr
    mov x2, xzr
    mov w3, #1
    b .l651_2
.l651_3:
    cmn w1, #63
    b.gt .l651_4
    neg w9, w8
    cmn w1, #63
    lsr x8, x2, x8
    lsl x9, x2, x9
    mov w1, wzr
    mov x2, xzr
    csel x9, xzr, x9, eq
    orr x9, x9, x3
    cmp x9, #0
    b .l651_5
.l651_4:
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
.l651_5:
    cset w9, ne
    orr x3, x8, x9
.l651_2:
    mov x8, #-281474976710656
    cmp w1, #0
    and x10, x3, #0x7fff
    add x8, x8, x1, lsl #48
    csel x9, xzr, x8, eq
    extr x8, x2, x3, #15
    cmp x10, #4, lsl #12
    add x9, x9, x2, lsr #15
    b.hi .l651_6
    b.ne .l651_7
    tbz w8, #0, .l651_7
.l651_6:
    adds x8, x8, #1
    cinc x9, x9, hs
.l651_7:
    orr x0, x9, x0
.l651_0:
    stp x8, x0, [sp, #-16]!
    ldr q0, [sp], #16
    ret

__lasm_quad_sum:
    sub sp, sp, #128
    mov x10, #9223090561878065152
    and x9, x0, #0x7fff000000000000
    and x8, x2, #0x7fff000000000000
    cmp x9, x10
    b.eq .l652_0
    cmp x8, x10
    b.eq .l652_0
    orr x9, x1, x0, lsl #1
    cbnz x9, .l652_1
    orr x8, x3, x2, lsl #1
    cbz x8, .l652_2
.l652_1:
    ubfx x11, x0, #48, #15
    cbz w11, .l652_3
    extr x8, x0, x1, #49
    lsl x10, x1, #15
    orr x8, x8, #0x8000000000000000
    b .l652_4
.l652_0:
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
    b.hi .l652_5
    tbnz w13, #0, .l652_5
    tbz w12, #0, .l652_6
    mov x9, #9223090561878065152
    cmp x11, x9
    cset w8, eq
    cmp x3, #0
    csel w8, wzr, w8, eq
    cmp x11, x9
    b.hi .l652_7
    tbz w8, #0, .l652_8
.l652_7:
    orr x8, x2, #0x800000000000
    stp x3, x8, [sp, #32]
    ldr q0, [sp, #32]
    b .l652_9
.l652_5:
    tbz w12, #0, .l652_8
    lsr x8, x0, #47
    tst x2, #0x800000000000
    cset w9, eq
    tst w8, w9
    csel x9, x2, x0, ne
    csel x8, x3, x1, ne
    orr x9, x9, #0x800000000000
    stp x8, x9, [sp]
    ldr q0, [sp]
    b .l652_9
.l652_8:
    orr x8, x0, #0x800000000000
    stp x1, x8, [sp, #16]
    ldr q0, [sp, #16]
    b .l652_9
.l652_3:
    and x8, x0, #0xffffffffffff
    orr x10, x8, x1
    cbz x10, .l652_10
    mov w10, wzr
    mov w12, #32
    cbz x8, .l652_11
    mov x11, x8
.l652_12:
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
    b.hs .l652_12
    cmp x11, #0
    cinc w11, w10, eq
    cbnz w11, .l652_13
    mov x10, x1
    b .l652_14
.l652_6:
    cmp x9, x10
    b.ne .l652_15
    cmp x0, x2
    b.eq .l652_16
    mov x9, #9223090561878065152
    cmp x8, x9
    b.ne .l652_16
    adrp x8, .l652_17
    ldr q0, [x8, :lo12:.l652_17]
    b .l652_9
.l652_2:
    and x8, x2, x0
    stp xzr, x8, [sp, #80]
    ldr q0, [sp, #80]
    b .l652_9
.l652_15:
    stp x3, x2, [sp, #64]
    ldr q0, [sp, #64]
    b .l652_9
.l652_10:
    mov w11, wzr
    mov x10, x1
    b .l652_4
.l652_11:
    mov x11, x1
.l652_18:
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
    b.hi .l652_18
    cmp x11, #0
    cinc w10, w10, eq
    add w11, w10, #64
.l652_13:
    cmp w11, #64
    b.lt .l652_19
    lsl x8, x1, x11
    mov x10, xzr
    b .l652_14
.l652_19:
    lsr x10, x1, #1
    mov w12, w11
    mvn w13, w11
    lsl x8, x8, x12
    lsr x13, x10, x13
    lsl x10, x1, x11
    orr x8, x8, x13
.l652_14:
    mov w12, #16
    sub w11, w12, w11
.l652_4:
    ubfx x16, x2, #48, #15
    cbz w16, .l652_20
    extr x12, x2, x3, #49
    lsl x15, x3, #15
    orr x12, x12, #0x8000000000000000
    cbz x9, .l652_21
.l652_22:
    orr x9, x3, x2, lsl #1
    cbz x9, .l652_23
    cmp w11, w16
    and x13, x0, #0x8000000000000000
    and x18, x2, #0x8000000000000000
    b.ge .l652_24
.l652_25:
    mov x0, x18
    mov w9, w16
    mov x14, x12
    mov x17, x15
    b .l652_26
.l652_20:
    and x12, x2, #0xffffffffffff
    orr x13, x12, x3
    cbz x13, .l652_27
    mov w13, wzr
    mov w15, #32
    cbz x12, .l652_28
    mov x14, x12
.l652_29:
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
    b.hs .l652_29
    cmp x14, #0
    cinc w13, w13, eq
    cbnz w13, .l652_30
    mov x15, x3
    b .l652_31
.l652_23:
    stp x1, x0, [sp, #112]
    ldr q0, [sp, #112]
    b .l652_9
.l652_24:
    b.ne .l652_32
    cmp x10, x15
    cset w9, hs
    cmp x8, x12
    cset w14, hs
    csel w9, w9, w14, eq
    tbz w9, #0, .l652_25
    mov x0, x13
    mov w9, w11
    mov x14, x8
    mov x17, x10
    mov x10, x15
    mov x8, x12
    b .l652_33
.l652_27:
    mov w16, wzr
    mov x15, x3
    cbnz x9, .l652_22
    b .l652_21
.l652_32:
    mov x0, x13
    mov w9, w11
    mov x14, x8
    mov x17, x10
    mov x10, x15
    mov x8, x12
    mov w11, w16
.l652_33:
    mov x13, x18
.l652_26:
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
    b.eq .l652_34
    cmp w16, #128
    b.lt .l652_35
    orr x11, x11, x8
    mov x8, xzr
    cmp x11, #0
    cset w11, ne
    b .l652_34
.l652_35:
    cmp w16, #64
    b.lt .l652_36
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
    b .l652_34
.l652_28:
    mov x14, x3
.l652_37:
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
    b.hi .l652_37
    cmp x14, #0
    cinc w13, w13, eq
    add w13, w13, #64
.l652_30:
    cmp w13, #64
    b.lt .l652_38
    lsl x12, x3, x13
    mov x15, xzr
    b .l652_31
.l652_38:
    lsr x14, x3, #1
    mov w15, w13
    mvn w16, w13
    lsl x12, x12, x15
    lsl x15, x3, x13
    lsr x14, x14, x16
    orr x12, x12, x14
.l652_31:
    mov w14, #16
    sub w16, w14, w13
    cbnz x9, .l652_22
.l652_21:
    stp x3, x2, [sp, #96]
    ldr q0, [sp, #96]
    b .l652_9
.l652_16:
    stp x1, x0, [sp, #48]
    ldr q0, [sp, #48]
    b .l652_9
.l652_36:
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
.l652_34:
    lsr x14, x14, #2
    cmp x0, x13
    orr x10, x10, x12
    b.ne .l652_39
    adds x3, x11, x10
    adc x2, x8, x14
    b .l652_40
.l652_39:
    subs x3, x10, x11
    sub x8, x14, x8
    cset w10, lo
    sub x2, x8, x10
.l652_40:
    orr x8, x3, x2
    cbz x8, .l652_41
    add w8, w9, #2
    mov w9, wzr
    mov w11, #32
    cbz x2, .l652_42
    mov x10, x2
.l652_43:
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
    b.hs .l652_43
    cmp x10, #0
    cinc w9, w9, eq
    sub w1, w8, w9
    cbnz w9, .l652_44
    b .l652_45
.l652_41:
    adrp x8, .l652_46
    ldr q0, [x8, :lo12:.l652_46]
.l652_9:
    add sp, sp, #128
    ret
.l652_42:
    mov x10, x3
.l652_47:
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
    b.hi .l652_47
    cmp x10, #0
    cinc w9, w9, eq
    add w9, w9, #64
    sub w1, w8, w9
.l652_44:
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
.l652_45:
    add sp, sp, #128
    b __lasm_quad_pack
    .section .rodata
.l652_17:
    .xword 0x0000000000000000, 0x7fff800000000000
    .balign 16
.l652_46:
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
    b.eq .l655_0
    and x12, x13, #0x7fff000000000000
    cmp x12, x10
    b.eq .l655_0
    orr x10, x8, x11, lsl #1
    cbz x10, .l655_1
    orr x10, x9, x13, lsl #1
    cbz x10, .l655_1
    ubfx x10, x11, #48, #15
    cbz w10, .l655_2
    extr x11, x11, x8, #49
    lsl x8, x8, #15
    orr x11, x11, #0x8000000000000000
    b .l655_3
.l655_0:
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
    b.hi .l655_4
    tbnz w10, #0, .l655_4
    tbz w14, #0, .l655_5
    cmp x9, #0
    mov x10, #9223090561878065152
    cset w14, ne
    cmp x12, x10
    csel w10, wzr, w14, ne
    b.hi .l655_6
    tbz w10, #0, .l655_7
.l655_6:
    orr x8, x13, #0x800000000000
    stp x9, x8, [sp, #32]
    ldr q0, [sp, #32]
    b .l655_8
.l655_1:
    stp xzr, x0, [sp, #64]
    ldr q0, [sp, #64]
    b .l655_8
.l655_4:
    tbz w14, #0, .l655_7
    lsr x10, x11, #47
    tst x13, #0x800000000000
    cset w12, eq
    tst w10, w12
    csel x8, x9, x8, ne
    csel x9, x13, x11, ne
    orr x9, x9, #0x800000000000
    stp x8, x9, [sp]
    ldr q0, [sp]
    b .l655_8
.l655_7:
    orr x9, x11, #0x800000000000
    stp x8, x9, [sp, #16]
    ldr q0, [sp, #16]
    b .l655_8
.l655_5:
    adrp x10, .l655_9
    orr x8, x8, x11, lsl #1
    ldr q0, [x10, :lo12:.l655_9]
    cbz x8, .l655_8
    orr x8, x9, x13, lsl #1
    cbz x8, .l655_8
    orr x8, x0, #0x7fff000000000000
    stp xzr, x8, [sp, #48]
    ldr q0, [sp, #48]
    b .l655_8
.l655_2:
    and x11, x11, #0xffffffffffff
    orr x10, x11, x8
    cbz x10, .l655_3
    mov w10, wzr
    mov w14, #32
    cbz x11, .l655_10
    mov x12, x11
.l655_11:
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
    b.hs .l655_11
    cmp x12, #0
    cinc w10, w10, eq
    cbnz w10, .l655_12
    b .l655_13
.l655_10:
    mov x12, x8
.l655_14:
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
    b.hi .l655_14
    cmp x12, #0
    cinc w10, w10, eq
    add w10, w10, #64
.l655_12:
    cmp w10, #64
    b.lt .l655_15
    lsl x11, x8, x10
    mov x8, xzr
    b .l655_13
.l655_15:
    lsr x12, x8, #1
    mov w14, w10
    mvn w15, w10
    lsl x11, x11, x14
    lsl x8, x8, x10
    lsr x12, x12, x15
    orr x11, x11, x12
.l655_13:
    mov w12, #16
    sub w10, w12, w10
.l655_3:
    ubfx x12, x13, #48, #15
    cbz w12, .l655_16
    extr x13, x13, x9, #49
    lsl x9, x9, #15
    orr x13, x13, #0x8000000000000000
    b .l655_17
.l655_16:
    and x13, x13, #0xffffffffffff
    orr x12, x13, x9
    cbz x12, .l655_17
    mov w12, wzr
    mov w15, #32
    cbz x13, .l655_18
    mov x14, x13
.l655_19:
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
    b.hs .l655_19
    cmp x14, #0
    cinc w12, w12, eq
    cbnz w12, .l655_20
    b .l655_21
.l655_18:
    mov x14, x9
.l655_22:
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
    b.hi .l655_22
    cmp x14, #0
    cinc w12, w12, eq
    add w12, w12, #64
.l655_20:
    cmp w12, #64
    b.lt .l655_23
    lsl x13, x9, x12
    mov x9, xzr
    b .l655_21
.l655_23:
    lsr x14, x9, #1
    mov w15, w12
    mvn w16, w12
    lsl x13, x13, x15
    lsl x9, x9, x12
    lsr x14, x14, x16
    orr x13, x13, x14
.l655_21:
    mov w14, #16
    sub w12, w14, w12
.l655_17:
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
    cbz x8, .l655_24
    mov w8, wzr
    mov w11, #32
    cbz x2, .l655_25
    mov x9, x2
.l655_26:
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
    b.hs .l655_26
    cmp x9, #0
    add w9, w10, w12
    mov w10, #-16382
    cinc w8, w8, eq
    sub w9, w9, w8
    add w1, w9, w10
    cbnz w8, .l655_27
    b .l655_28
.l655_24:
    stp xzr, x0, [sp, #80]
    ldr q0, [sp, #80]
.l655_8:
    ldp x20, x19, [sp, #144]
    ldp x22, x21, [sp, #128]
    add sp, sp, #160
    ret
.l655_25:
    mov x9, x3
.l655_29:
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
    b.hi .l655_29
    cmp x9, #0
    add w9, w10, w12
    mov w10, #-16382
    cinc w8, w8, eq
    add w8, w8, #64
    sub w9, w9, w8
    add w1, w9, w10
.l655_27:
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
.l655_28:
    ldp x20, x19, [sp, #144]
    ldp x22, x21, [sp, #128]
    add sp, sp, #160
    b __lasm_quad_pack
    .section .rodata
    .balign 16
.l655_9:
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
    b.eq .l656_0
    and x14, x11, #0x7fff000000000000
    cmp x14, x13
    b.eq .l656_0
    orr x13, x9, x11, lsl #1
    orr x12, x8, x10, lsl #1
    cbz x13, .l656_1
    cbz x12, .l656_2
    ubfx x12, x10, #48, #15
    cbz w12, .l656_3
    extr x10, x10, x8, #49
    lsl x8, x8, #15
    orr x10, x10, #0x8000000000000000
    b .l656_4
.l656_0:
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
    b.hi .l656_5
    tbnz w13, #0, .l656_5
    tbz w15, #0, .l656_6
    cmp x9, #0
    mov x12, #9223090561878065152
    cset w13, ne
    cmp x14, x12
    csel w12, wzr, w13, ne
    b.hi .l656_7
    tbz w12, #0, .l656_8
.l656_7:
    orr x8, x11, #0x800000000000
    stp x9, x8, [sp, #32]
    ldr q0, [sp, #32]
    b .l656_9
.l656_5:
    tbz w15, #0, .l656_8
    lsr x12, x10, #47
    tst x11, #0x800000000000
    cset w13, eq
    tst w12, w13
    csel x8, x9, x8, ne
    csel x9, x11, x10, ne
    orr x9, x9, #0x800000000000
    stp x8, x9, [sp]
    ldr q0, [sp]
    b .l656_9
.l656_8:
    orr x9, x10, #0x800000000000
    stp x8, x9, [sp, #16]
    ldr q0, [sp, #16]
    b .l656_9
.l656_1:
    cbz x12, .l656_10
    orr x8, x0, #0x7fff000000000000
    stp xzr, x8, [sp, #64]
    ldr q0, [sp, #64]
    b .l656_9
.l656_6:
    and x9, x10, x11
    mov x8, #9223090561878065152
    bics xzr, x8, x9
    b.ne .l656_11
.l656_10:
    adrp x8, .l656_12
    ldr q0, [x8, :lo12:.l656_12]
    b .l656_9
.l656_2:
    stp xzr, x0, [sp, #80]
    ldr q0, [sp, #80]
    b .l656_9
.l656_3:
    and x10, x10, #0xffffffffffff
    orr x12, x10, x8
    cbz x12, .l656_4
    mov w12, wzr
    mov w14, #32
    cbz x10, .l656_13
    mov x13, x10
.l656_14:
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
    b.hs .l656_14
    cmp x13, #0
    cinc w12, w12, eq
    cbnz w12, .l656_15
    b .l656_16
.l656_11:
    orr x9, x0, #0x7fff000000000000
    cmp x12, x8
    csel x8, x9, x0, eq
    stp xzr, x8, [sp, #48]
    ldr q0, [sp, #48]
.l656_9:
    add sp, sp, #128
    ret
.l656_13:
    mov x13, x8
.l656_17:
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
    b.hi .l656_17
    cmp x13, #0
    cinc w12, w12, eq
    add w12, w12, #64
.l656_15:
    cmp w12, #64
    b.lt .l656_18
    lsl x10, x8, x12
    mov x8, xzr
    b .l656_16
.l656_18:
    lsr x13, x8, #1
    mov w14, w12
    mvn w15, w12
    lsl x10, x10, x14
    lsl x8, x8, x12
    lsr x13, x13, x15
    orr x10, x10, x13
.l656_16:
    mov w13, #16
    sub w12, w13, w12
.l656_4:
    ubfx x14, x11, #48, #15
    cbz w14, .l656_19
    extr x11, x11, x9, #49
    lsl x9, x9, #15
    orr x11, x11, #0x8000000000000000
    b .l656_20
.l656_19:
    and x11, x11, #0xffffffffffff
    orr x13, x11, x9
    cbz x13, .l656_21
    mov w13, wzr
    mov w15, #32
    cbz x11, .l656_22
    mov x14, x11
.l656_23:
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
    b.hs .l656_23
    cmp x14, #0
    cinc w13, w13, eq
    cbnz w13, .l656_24
    b .l656_25
.l656_21:
    mov w14, wzr
    b .l656_20
.l656_22:
    mov x14, x9
.l656_26:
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
    b.hi .l656_26
    cmp x14, #0
    cinc w13, w13, eq
    add w13, w13, #64
.l656_24:
    cmp w13, #64
    b.lt .l656_27
    lsl x11, x9, x13
    mov x9, xzr
    b .l656_25
.l656_27:
    lsr x14, x9, #1
    mov w15, w13
    mvn w16, w13
    lsl x11, x11, x15
    lsl x9, x9, x13
    lsr x14, x14, x16
    orr x11, x11, x14
.l656_25:
    mov w14, #16
    sub w14, w14, w13
.l656_20:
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
    tbz w16, #0, .l656_28
    mov w10, #16383
    add w1, w12, w10
    b .l656_29
.l656_28:
    bfxil x10, x15, #63, #1
    lsl x8, x8, #1
    mov w13, #16382
    add w1, w12, w13
    mov x13, x10
.l656_29:
    lsr x11, x11, #1
    mov x2, xzr
    mov x10, xzr
    mov w15, #128
    mov w12, #1
.l656_30:
    cmp x8, x9
    cset w14, lo
    subs x16, x13, x11
    cset w17, lo
    csel w17, w14, w17, eq
    sub x14, x15, #1
    tbnz w17, #0, .l656_31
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
.l656_31:
    extr x13, x13, x8, #63
    lsl x8, x8, #1
    cmp x14, #12
    mov x15, x14
    b.hi .l656_30
    orr x8, x8, x13
    cmp x8, #0
    cset w8, ne
    orr x3, x10, x8
    add sp, sp, #128
    b __lasm_quad_pack
    .section .rodata
    .balign 16
.l656_12:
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
    b.hi .l658_0
    tbnz w10, #0, .l658_0
    ldp x11, x10, [sp]
    mov x13, #9223090561878065152
    and x12, x10, #0x7fffffffffffffff
    cmp x11, #0
    cset w14, ne
    cmp x12, x13
    csel w12, wzr, w14, ne
    b.hi .l658_0
    tbnz w12, #0, .l658_0
    orr x12, x8, x9, lsl #1
    cbnz x12, .l658_1
    orr x12, x11, x10, lsl #1
    cbz x12, .l658_2
.l658_1:
    eor x12, x10, x9
    tbnz x12, #63, .l658_0
    cmp x8, x11
    ccmp x9, x10, #0, eq
    cset w0, ne
    b .l658_0
.l658_2:
    mov w0, wzr
.l658_0:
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
    b.hi .l659_0
    tbnz w10, #0, .l659_0
    ldp x11, x10, [sp]
    mov x13, #9223090561878065152
    and x12, x10, #0x7fffffffffffffff
    cmp x11, #0
    cset w14, ne
    cmp x12, x13
    csel w12, wzr, w14, ne
    b.hi .l659_0
    tbnz w12, #0, .l659_0
    orr x12, x8, x9, lsl #1
    cbnz x12, .l659_1
    orr x12, x11, x10, lsl #1
    cbz x12, .l659_2
.l659_1:
    eor x12, x10, x9
    tbnz x12, #63, .l659_0
    cmp x8, x11
    ccmp x9, x10, #0, eq
    cset w0, ne
    b .l659_0
.l659_2:
    mov w0, wzr
.l659_0:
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
    b.hi .l660_0
    tbnz w10, #0, .l660_0
    ldp x11, x10, [sp]
    mov x13, #9223090561878065152
    and x12, x10, #0x7fffffffffffffff
    cmp x11, #0
    cset w14, ne
    cmp x12, x13
    csel w12, wzr, w14, ne
    b.hi .l660_0
    tbnz w12, #0, .l660_0
    orr x12, x9, x8, lsl #1
    cbnz x12, .l660_1
    orr x12, x11, x10, lsl #1
    cbz x12, .l660_2
.l660_1:
    eor x12, x10, x8
    tbnz x12, #63, .l660_3
    cmp x9, x11
    b.ne .l660_4
    cmp x8, x10
    b.ne .l660_4
.l660_2:
    mov w0, wzr
    b .l660_0
.l660_3:
    cmp x8, #0
    mov w8, #-1
    cneg w0, w8, ge
    b .l660_0
.l660_4:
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
.l660_0:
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
    b.hi .l661_0
    tbnz w10, #0, .l661_0
    ldp x11, x10, [sp]
    mov x13, #9223090561878065152
    and x12, x10, #0x7fffffffffffffff
    cmp x11, #0
    cset w14, ne
    cmp x12, x13
    csel w12, wzr, w14, ne
    b.hi .l661_0
    tbnz w12, #0, .l661_0
    orr x12, x9, x8, lsl #1
    cbnz x12, .l661_1
    orr x12, x11, x10, lsl #1
    cbz x12, .l661_2
.l661_1:
    eor x12, x10, x8
    tbnz x12, #63, .l661_3
    cmp x9, x11
    b.ne .l661_4
    cmp x8, x10
    b.ne .l661_4
.l661_2:
    mov w0, wzr
    b .l661_0
.l661_3:
    cmp x8, #0
    mov w8, #-1
    cneg w0, w8, ge
    b .l661_0
.l661_4:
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
.l661_0:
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
    b.hi .l662_0
    tbnz w10, #0, .l662_0
    ldp x11, x10, [sp]
    mov x13, #9223090561878065152
    and x12, x10, #0x7fffffffffffffff
    cmp x11, #0
    cset w14, ne
    cmp x12, x13
    csel w12, wzr, w14, ne
    b.hi .l662_0
    tbnz w12, #0, .l662_0
    orr x12, x9, x8, lsl #1
    cbnz x12, .l662_1
    orr x12, x11, x10, lsl #1
    cbz x12, .l662_2
.l662_1:
    eor x12, x10, x8
    tbnz x12, #63, .l662_3
    cmp x9, x11
    b.ne .l662_4
    cmp x8, x10
    b.ne .l662_4
.l662_2:
    mov w0, wzr
    b .l662_0
.l662_3:
    cmp x8, #0
    mov w8, #-1
    cneg w0, w8, ge
    b .l662_0
.l662_4:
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
.l662_0:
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
    b.hi .l663_0
    tbnz w10, #0, .l663_0
    ldp x11, x10, [sp]
    mov x13, #9223090561878065152
    and x12, x10, #0x7fffffffffffffff
    cmp x11, #0
    cset w14, ne
    cmp x12, x13
    csel w12, wzr, w14, ne
    b.hi .l663_0
    tbnz w12, #0, .l663_0
    orr x12, x9, x8, lsl #1
    cbnz x12, .l663_1
    orr x12, x11, x10, lsl #1
    cbz x12, .l663_2
.l663_1:
    eor x12, x10, x8
    tbnz x12, #63, .l663_3
    cmp x9, x11
    b.ne .l663_4
    cmp x8, x10
    b.ne .l663_4
.l663_2:
    mov w0, wzr
    b .l663_0
.l663_3:
    cmp x8, #0
    mov w8, #-1
    cneg w0, w8, ge
    b .l663_0
.l663_4:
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
.l663_0:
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
    cbz w10, .l665_0
    cmp w10, #2047
    b.ne .l665_1
    lsr x10, x9, #4
    cmp x8, #0
    lsl x9, x9, #60
    cset w8, ne
    orr x8, x10, x8, lsl #47
    orr x8, x8, x0
    orr x8, x8, #0x7fff000000000000
    stp x9, x8, [sp, #16]
    ldr q0, [sp, #16]
    b .l665_2
.l665_0:
    cbz x8, .l665_3
    mov w9, wzr
    mov w11, #32
    mov x10, x8
.l665_4:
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
    b.hi .l665_4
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
.l665_1:
    mov w11, #15360
    lsr x8, x8, #4
    lsl x9, x9, #60
    add w10, w10, w11
    orr x8, x8, x10, lsl #48
    orr x8, x8, x0
    stp x9, x8, [sp]
    ldr q0, [sp]
    b .l665_2
.l665_3:
    stp xzr, x0, [sp, #32]
    ldr q0, [sp, #32]
.l665_2:
    add sp, sp, #48
    ret

__extendsftf2:
    sub sp, sp, #48
    fmov w9, s0
    lsr w8, w9, #31
    ubfx w10, w9, #23, #8
    lsl x0, x8, #63
    and w8, w9, #0x7fffff
    cbz w10, .l666_0
    cmp w10, #255
    b.ne .l666_1
    cmp w8, #0
    mov x9, #9223231299366420480
    mov x10, #9223090561878065152
    csel x9, x10, x9, eq
    orr x8, x9, x8, lsl #25
    orr x8, x8, x0
    stp xzr, x8, [sp, #16]
    ldr q0, [sp, #16]
    b .l666_2
.l666_0:
    cbz w8, .l666_3
    lsl x8, x8, #32
    mov w9, wzr
    mov w11, #32
    mov x10, x8
.l666_4:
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
    b.hi .l666_4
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
.l666_1:
    lsr w9, w9, #23
    mov w10, #16256
    lsl x8, x8, #25
    add w9, w10, w9, uxtb
    orr x8, x8, x9, lsl #48
    orr x8, x8, x0
    stp xzr, x8, [sp]
    ldr q0, [sp]
    b .l666_2
.l666_3:
    stp xzr, x0, [sp, #32]
    ldr q0, [sp, #32]
.l666_2:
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
    b.eq .l667_0
    extr x9, x8, x9, #48
    lsr x9, x9, #12
    orr x9, x9, #0x7ff8000000000000
    b .l667_1
.l667_0:
    bics xzr, x10, x8
    b.eq .l667_2
    ubfx x11, x8, #48, #15
    cbz w11, .l667_3
    extr x10, x8, x9, #49
    lsl x9, x9, #15
    orr x10, x10, #0x8000000000000000
    b .l667_4
.l667_3:
    and x10, x8, #0xffffffffffff
    orr x11, x10, x9
    cbz x11, .l667_5
    mov w11, wzr
    mov w13, #32
    cbz x10, .l667_6
    mov x12, x10
.l667_7:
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
    b.hs .l667_7
    cmp x12, #0
    cinc w11, w11, eq
    cbnz w11, .l667_8
    b .l667_9
.l667_5:
    cmp x9, #0
    cset w9, ne
    orr x9, x10, x9
    cbnz x9, .l667_10
    b .l667_1
.l667_6:
    mov x12, x9
.l667_11:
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
    b.hi .l667_11
    cmp x12, #0
    cinc w11, w11, eq
    add w11, w11, #64
.l667_8:
    cmp w11, #64
    b.lt .l667_12
    lsl x10, x9, x11
    mov x9, xzr
    b .l667_9
.l667_12:
    lsr x12, x9, #1
    mov w13, w11
    mvn w14, w11
    lsl x10, x10, x13
    lsl x9, x9, x11
    lsr x12, x12, x14
    orr x10, x10, x12
.l667_9:
    mov w12, #16
    sub w11, w12, w11
.l667_4:
    cmp x9, #0
    cset w9, ne
    orr x9, x10, x9
    cbz x9, .l667_1
    mov w12, #17406
    cmp w11, w12
    b.gt .l667_2
    mov w12, #15360
    cmp w11, w12
    b.gt .l667_13
    mov w10, #15298
    cmp w11, w10
    b.ge .l667_14
.l667_10:
    mov w9, #1
    b .l667_15
.l667_2:
    mov x9, #9218868437227405312
    b .l667_1
.l667_13:
    lsr x10, x10, #11
    add w11, w11, #1024
    add x10, x10, x11, lsl #52
    mov x11, #-4503599627370496
    add x10, x10, x11
    b .l667_16
.l667_14:
    mov w10, #-15297
    mov w12, #15361
    add w10, w11, w10
    sub w11, w12, w11
    lsl x10, x9, x10
    lsr x9, x9, x11
    cmp x10, #0
    cset w10, ne
    orr x9, x9, x10
.l667_15:
    lsr x10, x9, #11
.l667_16:
    and x9, x9, #0x7ff
    cmp x9, #1024
    cset w9, eq
    and w9, w9, w10
    csinc w9, w9, wzr, ls
    add x9, x10, x9
.l667_1:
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
    b.eq .l668_0
    mov w9, #2143289344
    bfxil x9, x8, #25, #22
    b .l668_1
.l668_0:
    bics xzr, x10, x8
    b.eq .l668_2
    ubfx x11, x8, #48, #15
    cbz w11, .l668_3
    extr x10, x8, x9, #49
    lsl x9, x9, #15
    orr x10, x10, #0x8000000000000000
    b .l668_4
.l668_3:
    and x10, x8, #0xffffffffffff
    orr x11, x10, x9
    cbz x11, .l668_5
    mov w11, wzr
    mov w13, #32
    cbz x10, .l668_6
    mov x12, x10
.l668_7:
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
    b.hs .l668_7
    cmp x12, #0
    cinc w11, w11, eq
    cbnz w11, .l668_8
    b .l668_9
.l668_5:
    cmp x9, #0
    cset w9, ne
    orr x9, x10, x9
    cbnz x9, .l668_10
    b .l668_1
.l668_6:
    mov x12, x9
.l668_11:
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
    b.hi .l668_11
    cmp x12, #0
    cinc w11, w11, eq
    add w11, w11, #64
.l668_8:
    cmp w11, #64
    b.lt .l668_12
    lsl x10, x9, x11
    mov x9, xzr
    b .l668_9
.l668_12:
    lsr x12, x9, #1
    mov w13, w11
    mvn w14, w11
    lsl x10, x10, x13
    lsl x9, x9, x11
    lsr x12, x12, x14
    orr x10, x10, x12
.l668_9:
    mov w12, #16
    sub w11, w12, w11
.l668_4:
    cmp x9, #0
    cset w9, ne
    orr x9, x10, x9
    cbz x9, .l668_1
    mov w12, #16510
    cmp w11, w12
    b.gt .l668_2
    mov w12, #16256
    cmp w11, w12
    b.gt .l668_13
    mov w10, #16194
    cmp w11, w10
    b.ge .l668_14
.l668_10:
    mov w9, #1
    b .l668_15
.l668_2:
    mov w9, #2139095040
    b .l668_1
.l668_13:
    mov w12, #-16256
    lsr x10, x10, #40
    add w11, w11, w12
    add x10, x10, x11, lsl #23
    sub x10, x10, #2048, lsl #12
    b .l668_16
.l668_14:
    mov w10, #-16193
    mov w12, #16257
    add w10, w11, w10
    sub w11, w12, w11
    lsl x10, x9, x10
    lsr x9, x9, x11
    cmp x10, #0
    cset w10, ne
    orr x9, x9, x10
.l668_15:
    lsr x10, x9, #40
.l668_16:
    and x9, x9, #0xffffffffff
    mov x11, #549755813888
    cmp x9, x11
    cset w9, eq
    and w9, w9, w10
    csinc w9, w9, wzr, ls
    add x9, x10, x9
.l668_1:
    lsr x8, x8, #32
    and w8, w8, #0x80000000
    orr w8, w8, w9
    fmov s0, w8
    add sp, sp, #16
    ret

__floatunditf:
    cbz x0, .l669_0
    mov w8, wzr
    mov w10, #32
    mov x9, x0
.l669_1:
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
    b.hi .l669_1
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
.l669_0:
    adrp x8, .l669_2
    ldr q0, [x8, :lo12:.l669_2]
    ret
    .section .rodata
    .balign 16
.l669_2:
    .xword 0x0000000000000000, 0x0000000000000000
    .balign 4

__floatditf:
    cmp x0, #0
    cneg x8, x0, mi
    cbz x0, .l670_0
    mov w9, wzr
    mov w11, #32
    mov x10, x8
.l670_1:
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
    b.hi .l670_1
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
.l670_0:
    adrp x8, .l670_2
    ldr q0, [x8, :lo12:.l670_2]
    ret
    .section .rodata
    .balign 16
.l670_2:
    .xword 0x0000000000000000, 0x0000000000000000
    .balign 4

__floatunsitf:
    cbz w0, .l671_0
    mov w8, w0
    mov w9, wzr
    mov w11, #32
    mov x10, x8
.l671_1:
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
    b.hi .l671_1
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
.l671_0:
    adrp x8, .l671_2
    ldr q0, [x8, :lo12:.l671_2]
    ret
    .section .rodata
    .balign 16
.l671_2:
    .xword 0x0000000000000000, 0x0000000000000000
    .balign 4

__floatsitf:
    cmp w0, #0
    cneg w8, w0, mi
    cbz w0, .l672_0
    and w10, w0, #0x80000000
    mov w9, wzr
    mov w11, #32
    lsl x0, x10, #32
    mov x10, x8
.l672_1:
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
    b.hi .l672_1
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
.l672_0:
    adrp x8, .l672_2
    ldr q0, [x8, :lo12:.l672_2]
    ret
    .section .rodata
    .balign 16
.l672_2:
    .xword 0x0000000000000000, 0x0000000000000000
    .balign 4

__fixtfsi:
    str q0, [sp, #-16]!
    ldp x10, x8, [sp]
    ubfx x11, x8, #48, #15
    cbz w11, .l673_0
    extr x9, x8, x10, #49
    orr x9, x9, #0x8000000000000000
    b .l673_1
.l673_0:
    and x9, x8, #0xffffffffffff
    orr x11, x9, x10
    cbz x11, .l673_2
    mov w11, wzr
    mov w13, #32
    cbz x9, .l673_3
    mov x12, x9
.l673_4:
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
    b.hs .l673_4
    cmp x12, #0
    cinc w11, w11, eq
    cbnz w11, .l673_5
    b .l673_6
.l673_3:
    mov x12, x10
.l673_7:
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
    b.hi .l673_7
    cmp x12, #0
    cinc w11, w11, eq
    add w11, w11, #64
.l673_5:
    cmp w11, #64
    b.lt .l673_8
    lsl x9, x10, x11
    b .l673_6
.l673_8:
    lsr x10, x10, #1
    mov w12, w11
    mvn w13, w11
    lsl x9, x9, x12
    lsr x10, x10, x13
    orr x9, x9, x10
.l673_6:
    mov w10, #16
    sub w11, w10, w11
.l673_1:
    mov w10, #16383
    cmp w11, w10
    b.ge .l673_9
.l673_2:
    mov x0, xzr
    b .l673_10
.l673_9:
    mov w10, #-16383
    add w10, w11, w10
    cmp w10, #31
    b.hs .l673_11
    mov w10, #16446
    tst x8, #0x8000000000000000
    sub w10, w10, w11
    lsr x9, x9, x10
    cneg x0, x9, ne
    b .l673_10
.l673_11:
    tst x8, #0x8000000000000000
    mov w8, #2147483647
    cinc x0, x8, ne
.l673_10:
    add sp, sp, #16
    ret

__fixtfdi:
    str q0, [sp, #-16]!
    ldp x10, x8, [sp]
    ubfx x11, x8, #48, #15
    cbz w11, .l674_0
    extr x9, x8, x10, #49
    orr x9, x9, #0x8000000000000000
    b .l674_1
.l674_0:
    and x9, x8, #0xffffffffffff
    orr x11, x9, x10
    cbz x11, .l674_2
    mov w11, wzr
    mov w13, #32
    cbz x9, .l674_3
    mov x12, x9
.l674_4:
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
    b.hs .l674_4
    cmp x12, #0
    cinc w11, w11, eq
    cbnz w11, .l674_5
    b .l674_6
.l674_3:
    mov x12, x10
.l674_7:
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
    b.hi .l674_7
    cmp x12, #0
    cinc w11, w11, eq
    add w11, w11, #64
.l674_5:
    cmp w11, #64
    b.lt .l674_8
    lsl x9, x10, x11
    b .l674_6
.l674_8:
    lsr x10, x10, #1
    mov w12, w11
    mvn w13, w11
    lsl x9, x9, x12
    lsr x10, x10, x13
    orr x9, x9, x10
.l674_6:
    mov w10, #16
    sub w11, w10, w11
.l674_1:
    mov w10, #16383
    cmp w11, w10
    b.ge .l674_9
.l674_2:
    mov x0, xzr
    b .l674_10
.l674_9:
    mov w10, #-16383
    add w10, w11, w10
    cmp w10, #63
    b.hs .l674_11
    mov w10, #16446
    tst x8, #0x8000000000000000
    sub w10, w10, w11
    lsr x9, x9, x10
    cneg x0, x9, ne
    b .l674_10
.l674_11:
    tst x8, #0x8000000000000000
    mov x8, #9223372036854775807
    cinv x0, x8, ne
.l674_10:
    add sp, sp, #16
    ret

__fixunstfsi:
    str q0, [sp, #-16]!
    ldp x10, x9, [sp]
    ubfx x11, x9, #48, #15
    cbz w11, .l675_0
    extr x8, x9, x10, #49
    orr x8, x8, #0x8000000000000000
    b .l675_1
.l675_0:
    and x8, x9, #0xffffffffffff
    orr x11, x8, x10
    cbz x11, .l675_2
    mov w11, wzr
    mov w13, #32
    cbz x8, .l675_3
    mov x12, x8
.l675_4:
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
    b.hs .l675_4
    cmp x12, #0
    cinc w11, w11, eq
    cbnz w11, .l675_5
    b .l675_6
.l675_2:
    mov w0, wzr
    b .l675_7
.l675_3:
    mov x12, x10
.l675_8:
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
    b.hi .l675_8
    cmp x12, #0
    cinc w11, w11, eq
    add w11, w11, #64
.l675_5:
    cmp w11, #64
    b.lt .l675_9
    lsl x8, x10, x11
    b .l675_6
.l675_9:
    lsr x10, x10, #1
    mov w12, w11
    mvn w13, w11
    lsl x8, x8, x12
    lsr x10, x10, x13
    orr x8, x8, x10
.l675_6:
    mov w10, #16
    sub w11, w10, w11
.l675_1:
    mov w0, wzr
    tbnz x9, #63, .l675_7
    mov w9, #16383
    cmp w11, w9
    b.lt .l675_7
    mov w9, #-16383
    add w9, w11, w9
    cmp w9, #31
    b.hi .l675_10
    mov w9, #16446
    sub w9, w9, w11
    lsr x0, x8, x9
    b .l675_7
.l675_10:
    mov w0, #-1
.l675_7:
    add sp, sp, #16
    ret

__fixunstfdi:
    str q0, [sp, #-16]!
    ldp x10, x9, [sp]
    ubfx x11, x9, #48, #15
    cbz w11, .l676_0
    extr x8, x9, x10, #49
    orr x8, x8, #0x8000000000000000
    b .l676_1
.l676_0:
    and x8, x9, #0xffffffffffff
    orr x11, x8, x10
    cbz x11, .l676_2
    mov w11, wzr
    mov w13, #32
    cbz x8, .l676_3
    mov x12, x8
.l676_4:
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
    b.hs .l676_4
    cmp x12, #0
    cinc w11, w11, eq
    cbnz w11, .l676_5
    b .l676_6
.l676_2:
    mov x0, xzr
    b .l676_7
.l676_3:
    mov x12, x10
.l676_8:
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
    b.hi .l676_8
    cmp x12, #0
    cinc w11, w11, eq
    add w11, w11, #64
.l676_5:
    cmp w11, #64
    b.lt .l676_9
    lsl x8, x10, x11
    b .l676_6
.l676_9:
    lsr x10, x10, #1
    mov w12, w11
    mvn w13, w11
    lsl x8, x8, x12
    lsr x10, x10, x13
    orr x8, x8, x10
.l676_6:
    mov w10, #16
    sub w11, w10, w11
.l676_1:
    mov x0, xzr
    tbnz x9, #63, .l676_7
    mov w9, #16383
    cmp w11, w9
    b.lt .l676_7
    mov w9, #-16383
    add w9, w11, w9
    cmp w9, #63
    b.hi .l676_10
    mov w9, #16446
    sub w9, w9, w11
    lsr x0, x8, x9
    b .l676_7
.l676_10:
    mov x0, #-1
.l676_7:
    add sp, sp, #16
    ret

__floatuntitf:
    orr x8, x1, x0
    cbz x8, .l677_0
    mov x2, x1
    mov x3, x0
    mov w8, wzr
    mov w10, #32
    cbz x1, .l677_1
    mov x9, x2
.l677_2:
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
    b.hs .l677_2
    cmp x9, #0
    cinc w8, w8, eq
    cbnz w8, .l677_3
    mov w1, #16510
    b .l677_4
.l677_0:
    adrp x8, .l677_5
    ldr q0, [x8, :lo12:.l677_5]
    ret
.l677_1:
    mov x9, x3
.l677_6:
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
    b.hi .l677_6
    cmp x9, #0
    cinc w8, w8, eq
    add w8, w8, #64
.l677_3:
    mov w9, #16510
    cmp w8, #64
    sub w1, w9, w8
    b.lt .l677_7
    lsl x2, x3, x8
    mov x3, xzr
    b .l677_4
.l677_7:
    lsr x9, x3, #1
    mov w10, w8
    mvn w11, w8
    lsl x10, x2, x10
    lsl x3, x3, x8
    lsr x9, x9, x11
    orr x2, x10, x9
.l677_4:
    mov x0, xzr
    b __lasm_quad_pack
    .section .rodata
    .balign 16
.l677_5:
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
    cbz x8, .l678_0
    mov w8, wzr
    mov w10, #32
    cbz x2, .l678_1
    mov x9, x2
.l678_2:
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
    b.hs .l678_2
    cmp x9, #0
    cinc w8, w8, eq
    cbnz w8, .l678_3
    mov w1, #16510
    b __lasm_quad_pack
.l678_0:
    stp xzr, x0, [sp, #-16]!
    ldr q0, [sp], #16
    ret
.l678_1:
    mov x9, x3
.l678_4:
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
    b.hi .l678_4
    cmp x9, #0
    cinc w8, w8, eq
    add w8, w8, #64
.l678_3:
    mov w9, #16510
    cmp w8, #64
    sub w1, w9, w8
    b.lt .l678_5
    lsl x2, x3, x8
    mov x3, xzr
    b __lasm_quad_pack
.l678_5:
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
    cbz w11, .l679_0
    extr x10, x8, x9, #49
    lsl x9, x9, #15
    orr x10, x10, #0x8000000000000000
    b .l679_1
.l679_0:
    and x10, x8, #0xffffffffffff
    orr x11, x10, x9
    cbz x11, .l679_2
    mov w11, wzr
    mov w13, #32
    cbz x10, .l679_3
    mov x12, x10
.l679_4:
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
    b.hs .l679_4
    cmp x12, #0
    cinc w11, w11, eq
    cbnz w11, .l679_5
    b .l679_6
.l679_3:
    mov x12, x9
.l679_7:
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
    b.hi .l679_7
    cmp x12, #0
    cinc w11, w11, eq
    add w11, w11, #64
.l679_5:
    cmp w11, #64
    b.lt .l679_8
    lsl x10, x9, x11
    mov x9, xzr
    b .l679_6
.l679_8:
    lsr x12, x9, #1
    mov w13, w11
    mvn w14, w11
    lsl x10, x10, x13
    lsl x9, x9, x11
    lsr x12, x12, x14
    orr x10, x10, x12
.l679_6:
    mov w12, #16
    sub w11, w12, w11
.l679_1:
    mov w12, #16383
    cmp w11, w12
    b.ge .l679_9
.l679_2:
    mov x0, xzr
    mov x1, xzr
    b .l679_10
.l679_9:
    mov w12, #-16383
    add w12, w11, w12
    cmp w12, #127
    b.hs .l679_11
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
    b .l679_10
.l679_11:
    tst x8, #0x8000000000000000
    mov x8, #9223372036854775807
    cinv x1, x8, ne
    csetm x0, eq
.l679_10:
    add sp, sp, #16
    ret

__fixunstfti:
    str q0, [sp, #-16]!
    ldp x8, x10, [sp]
    ubfx x11, x10, #48, #15
    cbz w11, .l680_0
    extr x9, x10, x8, #49
    lsl x8, x8, #15
    orr x9, x9, #0x8000000000000000
    b .l680_1
.l680_0:
    and x9, x10, #0xffffffffffff
    orr x11, x9, x8
    cbz x11, .l680_2
    mov w11, wzr
    mov w13, #32
    cbz x9, .l680_3
    mov x12, x9
.l680_4:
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
    b.hs .l680_4
    cmp x12, #0
    cinc w11, w11, eq
    cbnz w11, .l680_5
    b .l680_6
.l680_2:
    mov x0, xzr
    mov x1, xzr
    b .l680_7
.l680_3:
    mov x12, x8
.l680_8:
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
    b.hi .l680_8
    cmp x12, #0
    cinc w11, w11, eq
    add w11, w11, #64
.l680_5:
    cmp w11, #64
    b.lt .l680_9
    lsl x9, x8, x11
    mov x8, xzr
    b .l680_6
.l680_9:
    lsr x12, x8, #1
    mov w13, w11
    mvn w14, w11
    lsl x9, x9, x13
    lsl x8, x8, x11
    lsr x12, x12, x14
    orr x9, x9, x12
.l680_6:
    mov w12, #16
    sub w11, w12, w11
.l680_1:
    mov x0, xzr
    tbnz x10, #63, .l680_10
    mov w10, #16383
    mov x1, x0
    cmp w11, w10
    b.lt .l680_7
    mov w10, #-16383
    add w10, w11, w10
    cmp w10, #127
    b.hi .l680_11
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
    b .l680_7
.l680_10:
    mov x1, x0
    b .l680_7
.l680_11:
    mov x0, #-1
    mov x1, #-1
.l680_7:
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
    b.ne .l683_0
    and x11, x8, #0x7fffffffffffffff
    cmp x9, #0
    cset w12, ne
    cmp x11, x10
    csel w10, wzr, w12, ne
    b.hi .l683_1
    cbz w10, .l683_2
.l683_1:
    orr x8, x8, #0x800000000000
    stp x9, x8, [sp]
    ldr q0, [sp]
    b .l683_2
.l683_0:
    ubfx x10, x8, #48, #15
    mov w11, #16494
    cmp w10, w11
    b.hi .l683_2
    mov w11, #16382
    cmp w10, w11
    b.hi .l683_3
    and x8, x8, #0x8000000000000000
    stp xzr, x8, [sp, #16]
    ldr q0, [sp, #16]
    b .l683_2
.l683_3:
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
.l683_2:
    add sp, sp, #64
    ret

ceill:
    sub sp, sp, #64
    str q0, [sp, #48]
    mov x10, #9223090561878065152
    ldp x9, x8, [sp, #48]
    bics xzr, x10, x8
    b.ne .l684_0
    and x11, x8, #0x7fffffffffffffff
    cmp x9, #0
    cset w12, ne
    cmp x11, x10
    csel w10, wzr, w12, ne
    b.hi .l684_1
    cbz w10, .l684_2
.l684_1:
    orr x8, x8, #0x800000000000
    stp x9, x8, [sp]
    ldr q0, [sp]
    b .l684_2
.l684_0:
    ubfx x11, x8, #48, #15
    mov w10, #16494
    cmp w11, w10
    b.hi .l684_2
    mov w10, #16382
    cmp w11, w10
    and x10, x8, #0x8000000000000000
    b.hi .l684_3
    orr x8, x9, x8, lsl #1
    cmp x10, #0
    mov x9, #4611404543450677248
    csel x9, x9, xzr, eq
    cmp x8, #0
    csel x8, xzr, x9, eq
    orr x8, x8, x10
    stp xzr, x8, [sp, #16]
    ldr q0, [sp, #16]
    b .l684_2
.l684_3:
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
.l684_2:
    add sp, sp, #64
    ret

floorl:
    sub sp, sp, #64
    str q0, [sp, #48]
    mov x10, #9223090561878065152
    ldp x9, x8, [sp, #48]
    bics xzr, x10, x8
    b.ne .l685_0
    and x11, x8, #0x7fffffffffffffff
    cmp x9, #0
    cset w12, ne
    cmp x11, x10
    csel w10, wzr, w12, ne
    b.hi .l685_1
    cbz w10, .l685_2
.l685_1:
    orr x8, x8, #0x800000000000
    stp x9, x8, [sp]
    ldr q0, [sp]
    b .l685_2
.l685_0:
    ubfx x11, x8, #48, #15
    mov w10, #16494
    cmp w11, w10
    b.hi .l685_2
    mov w10, #16382
    cmp w11, w10
    and x10, x8, #0x8000000000000000
    b.hi .l685_3
    orr x9, x9, x8, lsl #1
    asr x8, x8, #63
    and x8, x8, #0x3fff000000000000
    cmp x9, #0
    csel x8, xzr, x8, eq
    orr x8, x8, x10
    stp xzr, x8, [sp, #16]
    ldr q0, [sp, #16]
    b .l685_2
.l685_3:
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
.l685_2:
    add sp, sp, #64
    ret

roundl:
    sub sp, sp, #64
    str q0, [sp, #48]
    mov x10, #9223090561878065152
    ldp x9, x8, [sp, #48]
    bics xzr, x10, x8
    b.ne .l686_0
    and x11, x8, #0x7fffffffffffffff
    cmp x9, #0
    cset w12, ne
    cmp x11, x10
    csel w10, wzr, w12, ne
    b.hi .l686_1
    cbz w10, .l686_2
.l686_1:
    orr x8, x8, #0x800000000000
    stp x9, x8, [sp]
    ldr q0, [sp]
    b .l686_2
.l686_0:
    ubfx x13, x8, #48, #15
    mov w10, #16494
    cmp w13, w10
    b.hi .l686_2
    mov w10, #16382
    cmp w13, w10
    b.hi .l686_3
    orr x9, x9, x8, lsl #1
    mov x10, #4611404543450677248
    and x8, x8, #0x8000000000000000
    csel x10, x10, xzr, eq
    cmp x9, #0
    csel x9, xzr, x10, eq
    orr x8, x9, x8
    stp xzr, x8, [sp, #16]
    ldr q0, [sp, #16]
    b .l686_2
.l686_3:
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
    b.ne .l686_4
    mov x13, xzr
    mov w14, #1
    b .l686_5
.l686_4:
    mov w15, #16430
    cmp w13, w15
    b.hi .l686_6
    sub w13, w15, w13
    mov w14, #1
    lsl x13, x14, x13
    mov x14, xzr
    b .l686_5
.l686_6:
    sub w13, w14, w13
    mov w14, #1
    lsl x14, x14, x13
    mov x13, xzr
.l686_5:
    adds x9, x14, x9
    adc x8, x13, x8
    cmp w10, #1027
    and x9, x9, x11
    csinv x10, x12, xzr, lo
    and x8, x8, x10
    stp x9, x8, [sp, #32]
    ldr q0, [sp, #32]
.l686_2:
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
    b.eq .l687_0
    orr x9, x9, #0x800000000000
    stp x8, x9, [sp]
    ldr q0, [sp]
.l687_1:
    add sp, sp, #32
    ret
.l687_0:
    cmp x9, x10
    b.eq .l687_1
    orr x10, x8, x9, lsl #1
    cbz x10, .l687_1
    tbnz x9, #63, .l687_2
    lsr x10, x9, #48
    cbz w10, .l687_3
    extr x9, x9, x8, #49
    lsl x8, x8, #15
    orr x9, x9, #0x8000000000000000
    b .l687_4
.l687_2:
    adrp x8, .l687_5
    ldr q0, [x8, :lo12:.l687_5]
    b .l687_1
.l687_3:
    and x9, x9, #0xffffffffffff
    orr x10, x9, x8
    cbz x10, .l687_6
    mov w10, wzr
    mov w12, #32
    cbz x9, .l687_7
    mov x11, x9
.l687_8:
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
    b.hs .l687_8
    cmp x11, #0
    cinc w10, w10, eq
    cbnz w10, .l687_9
    b .l687_10
.l687_6:
    mov w10, #-16383
    b .l687_11
.l687_7:
    mov x11, x8
.l687_12:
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
    b.hi .l687_12
    cmp x11, #0
    cinc w10, w10, eq
    add w10, w10, #64
.l687_9:
    cmp w10, #64
    b.lt .l687_13
    lsl x9, x8, x10
    mov x8, xzr
    b .l687_10
.l687_13:
    lsr x11, x8, #1
    mov w12, w10
    mvn w13, w10
    lsl x9, x9, x12
    lsl x8, x8, x10
    lsr x11, x11, x13
    orr x9, x9, x11
.l687_10:
    mov w11, #16
    sub w10, w11, w10
.l687_4:
    mov w11, #-16383
    add w10, w10, w11
    tbnz w10, #0, .l687_11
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
.l687_11:
    mov x11, xzr
    mov x12, xzr
    mov x14, xzr
    mov x15, xzr
    mov w13, #115
.l687_14:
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
    b.ne .l687_14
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
.l687_5:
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
