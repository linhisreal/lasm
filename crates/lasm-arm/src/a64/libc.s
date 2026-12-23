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
    mul x12, x2, x1
    mov x9, x1
    cbz x12, .l101_0
    mov x10, x0
    mov x11, xzr
.l101_1:
    mov x0, x3
    sub x2, x12, x11
    add x1, x10, x11
    mov w8, #64
    svc #0
    cmp x0, #0
    b.le .l101_2
    add x11, x0, x11
    cmp x11, x12
    b.lo .l101_1
    b .l101_3
.l101_0:
    mov x11, xzr
    b .l101_3
.l101_2:
    cmp x3, #63
    b.hi .l101_3
    mov w8, #1
    adrp x10, __lasm_unwritten
    lsl x8, x8, x3
    ldr x12, [x10, :lo12:__lasm_unwritten]
    orr x8, x12, x8
    str x8, [x10, :lo12:__lasm_unwritten]
.l101_3:
    cbz x9, .l101_4
    udiv x0, x11, x9
    ret
.l101_4:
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
    b.hi .l102_0
    cmp x0, #0
    b.gt .l102_0
    mov w8, #1
    adrp x10, __lasm_unwritten
    lsl x8, x8, x9
    ldr x9, [x10, :lo12:__lasm_unwritten]
    orr x8, x9, x8
    str x8, [x10, :lo12:__lasm_unwritten]
.l102_0:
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
    b.hi .l103_0
    cmp x0, #0
    b.gt .l103_0
    mov w8, #1
    adrp x10, __lasm_unwritten
    lsl x8, x8, x9
    ldr x9, [x10, :lo12:__lasm_unwritten]
    orr x8, x9, x8
    str x8, [x10, :lo12:__lasm_unwritten]
.l103_0:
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
    b.gt .l104_0
    adrp x8, __lasm_unwritten
    ldr x9, [x8, :lo12:__lasm_unwritten]
    orr x9, x9, #0x2
    str x9, [x8, :lo12:__lasm_unwritten]
.l104_0:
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
    cbz x0, .l105_0
.l105_1:
    mov x0, x19
    sub x2, x9, x10
    add x1, x20, x10
    mov w8, #64
    svc #0
    cmp x0, #0
    b.le .l105_2
    add x10, x0, x10
    cmp x10, x9
    b.lo .l105_1
    b .l105_0
.l105_2:
    cmp x19, #63
    b.hi .l105_0
    mov w8, #1
    adrp x11, __lasm_unwritten
    lsl x8, x8, x19
    ldr x12, [x11, :lo12:__lasm_unwritten]
    orr x8, x12, x8
    str x8, [x11, :lo12:__lasm_unwritten]
.l105_0:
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
    cbz x3, .l107_0
    mov x0, x20
    mov x2, x19
    mov x1, x9
    ldp x20, x19, [sp, #16]
    ldr x30, [sp], #32
    br x3
.l107_0:
    ldr x8, [x20, #24]
    ldr x0, [x20, #8]
    add x8, x8, x19
    str x8, [x20, #24]
    cbz x0, .l107_1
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
    b .l107_2
.l107_1:
    ldr x11, [x20, #32]
    add x8, x11, x19
    cmp x8, #257
    b.lo .l107_3
    cbz x11, .l107_4
    mov x12, x20
    mov x13, xzr
    ldr x10, [x12], #52
.l107_5:
    mov x0, x10
    sub x2, x11, x13
    add x1, x12, x13
    mov w8, #64
    svc #0
    cmp x0, #0
    b.le .l107_6
    add x13, x0, x13
    cmp x13, x11
    b.lo .l107_5
    b .l107_4
.l107_6:
    cmp x10, #63
    b.hi .l107_4
    mov w8, #1
    adrp x11, __lasm_unwritten
    lsl x8, x8, x10
    ldr x10, [x11, :lo12:__lasm_unwritten]
    orr x8, x10, x8
    str x8, [x11, :lo12:__lasm_unwritten]
.l107_4:
    mov x11, xzr
    str xzr, [x20, #32]
.l107_3:
    cmp x19, #257
    b.lo .l107_7
    ldr x10, [x20]
    mov x11, xzr
.l107_8:
    mov x0, x10
    sub x2, x19, x11
    add x1, x9, x11
    mov w8, #64
    svc #0
    cmp x0, #0
    b.le .l107_9
    add x11, x0, x11
    cmp x11, x19
    b.lo .l107_8
    b .l107_2
.l107_7:
    add x8, x20, x11
    mov x1, x9
    mov x2, x19
    add x0, x8, #52
    bl memcpy
    ldr x8, [x20, #32]
    add x8, x8, x19
    str x8, [x20, #32]
    b .l107_2
.l107_9:
    cmp x10, #63
    b.hi .l107_2
    mov w8, #1
    adrp x9, __lasm_unwritten
    lsl x8, x8, x10
    ldr x10, [x9, :lo12:__lasm_unwritten]
    orr x8, x10, x8
    str x8, [x9, :lo12:__lasm_unwritten]
.l107_2:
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
    adrp x1, .l109_0
    add x1, x1, :lo12:.l109_0
    add x0, sp, #8
    mov w2, #1
    bl __lasm_put
    ldr x10, [sp, #40]
    cbz x10, .l109_1
    ldr x9, [sp, #8]
    mov x11, xzr
    add x12, x19, #52
.l109_2:
    mov x0, x9
    sub x2, x10, x11
    add x1, x12, x11
    mov w8, #64
    svc #0
    cmp x0, #0
    b.le .l109_3
    add x11, x0, x11
    cmp x11, x10
    b.lo .l109_2
    b .l109_1
.l109_3:
    cmp x9, #63
    b.hi .l109_1
    mov w8, #1
    adrp x10, __lasm_unwritten
    lsl x8, x8, x9
    ldr x9, [x10, :lo12:__lasm_unwritten]
    orr x8, x9, x8
    str x8, [x10, :lo12:__lasm_unwritten]
.l109_1:
    ldp x30, x19, [sp, #336]
    ldr w0, [sp, #32]
    ldr x29, [sp, #320]
    add sp, sp, #352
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
    cbz x9, .l110_0
    cmp x19, #1
    b.lt .l110_0
    mov x8, x20
    mov x9, x19
.l110_1:
    ldrb w10, [x8], #1
    and w10, w10, #0xc0
    cmp w10, #128
    cinc x24, x24, eq
    subs x9, x9, #1
    b.ne .l110_1
.l110_0:
    mov x0, x21
    tbnz w26, #0, .l110_2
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
.l110_2:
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
    cbz x3, .l114_0
    mov x23, x3
    mov x24, xzr
    mov x26, xzr
.l114_1:
    ldr w1, [x21, x24, lsl #2]
    cbz w1, .l114_2
    add x0, sp, #12
    mov x2, xzr
    bl wcrtomb
    tbnz x0, #63, .l114_3
    ldr x8, [x19, #40]
    cmp x8, #0
    csinc x8, x0, xzr, eq
    add x25, x8, x26
    tbnz x23, #63, .l114_4
    cmp x25, x23
    b.gt .l114_2
.l114_4:
    add x24, x24, #1
    mov x26, x25
    tbnz x23, #63, .l114_1
    cmp x25, x23
    mov x26, x25
    b.lt .l114_1
    b .l114_5
.l114_0:
    mov x25, xzr
    mov x24, xzr
.l114_5:
    tbnz w22, #0, .l114_6
.l114_7:
    sub x2, x20, x25
    mov x0, x19
    mov w1, #32
    bl __lasm_repeat
.l114_6:
    cbz x24, .l114_8
.l114_9:
    ldr w1, [x21], #4
    add x0, sp, #12
    mov x2, xzr
    bl wcrtomb
    mov x2, x0
    add x1, sp, #12
    mov x0, x19
    bl __lasm_put
    subs x24, x24, #1
    b.ne .l114_9
.l114_8:
    tbz w22, #0, .l114_10
    sub x2, x20, x25
    mov x0, x19
    mov w1, #32
    bl __lasm_repeat
    b .l114_10
.l114_2:
    mov x25, x26
    tbz w22, #0, .l114_7
    b .l114_6
.l114_3:
    mov w8, #1
    str w8, [x19, #48]
.l114_10:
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
.l115_0:
    add x20, x25, #2
    sub x22, x29, x25
    mov x27, x25
.l115_1:
    ldrb w8, [x27]
    cbz w8, .l115_2
    cmp w8, #37
    b.eq .l115_2
    add x27, x27, #1
    add x20, x20, #1
    sub x22, x22, #1
    b .l115_1
.l115_2:
    ldr x0, [sp, #8]
    sub x2, x27, x25
    mov x1, x25
    bl __lasm_put
    ldrb w8, [x27]
    cbz w8, .l115_3
    mov w24, wzr
.l115_4:
    ldurb w8, [x20, #-1]
    cmp w8, #42
    b.le .l115_5
    cmp w8, #48
    b.eq .l115_6
    cmp w8, #45
    b.eq .l115_7
    cmp w8, #43
    b.ne .l115_8
    mov w8, #2
    b .l115_9
.l115_5:
    cmp w8, #32
    b.eq .l115_10
    cmp w8, #35
    b.ne .l115_11
    mov w8, #8
    b .l115_9
.l115_10:
    mov w8, #4
    b .l115_9
.l115_6:
    mov w8, #16
    b .l115_9
.l115_7:
    mov w8, #1
.l115_9:
    orr w24, w8, w24
    add x20, x20, #1
    b .l115_4
.l115_11:
    cmp w8, #42
    b.ne .l115_8
    ldrsw x8, [x19, #24]
    tbz w8, #31, .l115_12
    add w9, w8, #8
    cmn w8, #8
    str w9, [x19, #24]
    b.hi .l115_12
    ldr x9, [x19, #8]
    add x8, x9, x8
    b .l115_13
.l115_8:
    mov x26, xzr
    sub x20, x20, #1
    b .l115_14
.l115_12:
    ldr x8, [x19]
    add x9, x8, #8
    str x9, [x19]
.l115_13:
    ldr w9, [x8]
    ldrb w8, [x20]
    cmp w9, #0
    orr w24, w24, w9, lsr #31
    cneg w26, w9, mi
.l115_14:
    sub w9, w8, #48
    cmp w9, #9
    b.hi .l115_15
.l115_16:
    mul x9, x26, x23
    ldrb w10, [x20, #1]!
    add x8, x9, w8, uxtw
    sub w9, w10, #48
    cmp w9, #10
    sub x26, x8, #48
    mov w8, w10
    b.lo .l115_16
    b .l115_17
.l115_15:
    mov w10, w8
.l115_17:
    cmp w10, #46
    b.ne .l115_18
    mov x9, x20
    ldrb w8, [x9, #1]!
    cmp w8, #42
    b.ne .l115_19
    ldrsw x8, [x19, #24]
    tbz w8, #31, .l115_20
    add w9, w8, #8
    cmn w8, #8
    str w9, [x19, #24]
    b.hi .l115_20
    ldr x9, [x19, #8]
    add x8, x9, x8
    b .l115_21
.l115_18:
    mov x5, #-1
    b .l115_22
.l115_19:
    mov x5, xzr
    mov x20, x9
    b .l115_23
.l115_20:
    ldr x8, [x19]
    add x9, x8, #8
    str x9, [x19]
.l115_21:
    ldrsw x5, [x8]
    ldrb w8, [x20, #2]!
.l115_23:
    sub w9, w8, #48
    cmp w9, #9
    b.hi .l115_24
.l115_25:
    mul x9, x5, x23
    ldrb w10, [x20, #1]!
    add x8, x9, w8, uxtw
    sub w9, w10, #48
    cmp w9, #10
    sub x5, x8, #48
    mov w8, w10
    b.lo .l115_25
    b .l115_22
.l115_24:
    mov w10, w8
.l115_22:
    mov w11, wzr
    add x25, x20, #1
    add x8, x20, x22
    mov w9, #4
.l115_26:
    sub w12, w10, #76
    cmp w12, #46
    b.hi .l115_27
    lsl x13, x29, x12
    tst x13, x21
    b.eq .l115_28
    mov w9, #8
.l115_29:
    cmp w10, #108
    ldrb w10, [x25], #1
    cset w12, eq
    add x8, x8, #1
    orr w11, w11, w12
    b .l115_26
.l115_28:
    cbz x12, .l115_30
    cmp x12, #28
    b.ne .l115_27
    cmp w9, #0
    cinc w9, w9, lt
    asr w9, w9, #1
    b .l115_29
.l115_30:
    mov w9, #16
    b .l115_29
.l115_27:
    sub w12, w10, #65
    strb wzr, [sp, #102]
    cmp w12, #6
    strh wzr, [sp, #100]
    b.hi .l115_31
    lsl w12, w29, w12
    mov w13, #113
    tst w12, w13
    b.eq .l115_31
    orr w24, w24, #0x20
    add w10, w10, #32
.l115_31:
    mov w12, #239
    orr w13, w10, #0x20
    and w12, w10, w12
    cmp w12, #67
    csel w2, w13, w10, eq
    csinc w10, w11, wzr, ne
    cmp w2, #104
    b.gt .l115_32
    cmp w2, #98
    b.le .l115_33
    sub w11, w2, #101
    cmp w11, #3
    b.lo .l115_34
    cmp w2, #99
    b.eq .l115_35
    cmp w2, #100
    b.eq .l115_36
    b .l115_37
.l115_32:
    sub w11, w2, #105
    cmp w11, #15
    b.hi .l115_37
    lsl w12, w29, w11
    mov w13, #37057
    tst w12, w13
    b.eq .l115_38
.l115_36:
    cmp w2, #112
    b.ne .l115_39
    ldrsw x8, [x19, #24]
    tbz w8, #31, .l115_40
    add w10, w8, #8
    cmn w8, #8
    str w10, [x19, #24]
    b.hi .l115_40
    ldr x10, [x19, #8]
    add x8, x10, x8
    b .l115_41
.l115_33:
    cmp w2, #96
    b.gt .l115_42
    cmp w2, #37
    b.eq .l115_43
    cmp w2, #88
    b.eq .l115_36
    cbnz w2, .l115_37
    b .l115_3
.l115_39:
    ldrsw x8, [x19, #24]
    mov w12, #52429
    cmp w9, #8
    movk w12, #52428, lsl #16
    b.lt .l115_44
    tbz w8, #31, .l115_45
    add w10, w8, #8
    cmn w8, #8
    str w10, [x19, #24]
    b.hi .l115_45
    ldr x10, [x19, #8]
    add x8, x10, x8
    b .l115_46
.l115_40:
    ldr x8, [x19]
    add x10, x8, #8
    str x10, [x19]
.l115_41:
    ldr x8, [x8]
    cbz x8, .l115_47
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
    b .l115_48
.l115_38:
    cmp w11, #5
    b.eq .l115_49
    cmp w11, #10
    b.ne .l115_37
    ldrsw x8, [x19, #24]
    tbz w8, #31, .l115_50
    add w9, w8, #8
    cmn w8, #8
    str w9, [x19, #24]
    b.hi .l115_50
    ldr x9, [x19, #8]
    add x8, x9, x8
    b .l115_51
.l115_42:
    cmp w2, #97
    b.eq .l115_34
    cmp w2, #98
    b.eq .l115_36
.l115_37:
    ldr x0, [sp, #8]
    mov x1, x27
    mov x2, x8
    bl __lasm_put
    b .l115_0
.l115_34:
    ldrsw x8, [x19, #28]
    cmp w9, #16
    b.ne .l115_52
    add x14, sp, #128
    tbz w8, #31, .l115_53
    add w9, w8, #16
    cmn w8, #16
    str w9, [x19, #28]
    b.hi .l115_53
    ldr x9, [x19, #16]
    add x8, x9, x8
    b .l115_54
.l115_44:
    tbz w8, #31, .l115_55
    add w10, w8, #8
    cmn w8, #8
    str w10, [x19, #24]
    b.hi .l115_55
    ldr x10, [x19, #8]
    add x8, x10, x8
    b .l115_56
.l115_52:
    tbz w8, #31, .l115_57
    add w9, w8, #16
    cmn w8, #16
    str w9, [x19, #28]
    b.hi .l115_57
    ldr x9, [x19, #16]
    add x8, x9, x8
    b .l115_58
.l115_45:
    ldr x8, [x19]
    add x10, x8, #8
    str x10, [x19]
.l115_46:
    ldr x10, [x8]
    b .l115_59
.l115_55:
    ldr x8, [x19]
    add x10, x8, #8
    str x10, [x19]
.l115_56:
    ldr w10, [x8]
.l115_59:
    cmp w2, #105
    b.eq .l115_60
    cmp w2, #100
    b.ne .l115_61
.l115_60:
    cmp w9, #7
    b.gt .l115_62
    cmp w9, #4
    b.ne .l115_63
    b .l115_64
.l115_53:
    ldr x8, [x19]
    add x8, x8, #15
    and x8, x8, #0xfffffffffffffff0
    add x9, x8, #16
    str x9, [x19]
.l115_54:
    ldr q0, [x8]
    mov w11, #32767
    str q0, [sp, #16]
    ldr x10, [sp, #24]
    str q0, [sp, #128]
    ubfx x8, x10, #48, #15
    ubfx x9, x10, #32, #16
    cmp w8, w11
    b.ne .l115_65
    ldr x11, [sp, #16]
    lsr x12, x11, #32
    orr w11, w10, w11
    orr w11, w12, w11
    orr w11, w9, w11
    cmp w11, #0
    cinc w12, w29, ne
    b .l115_66
.l115_57:
    ldr x8, [x19]
    add x9, x8, #8
    str x9, [x19]
.l115_58:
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
    b .l115_67
.l115_47:
    ldr x0, [sp, #8]
    mov w1, w24
    mov x2, x26
    adrp x3, .l115_68
    add x3, x3, :lo12:.l115_68
    mov x4, xzr
    adrp x5, .l115_69
    add x5, x5, :lo12:.l115_69
    mov w6, #5
    bl __lasm_field
    b .l115_0
.l115_61:
    cmp w9, #2
    mov w8, #255
    mov w11, #65535
    csel x8, x11, x8, eq
    cmp w9, #4
    csinv x8, x8, xzr, lt
    cmp w2, #98
    and x8, x10, x8
    b.eq .l115_70
    cmp w2, #111
    b.ne .l115_48
    mov w9, #3
    mov w14, #1
    cbnz x8, .l115_71
    b .l115_72
.l115_35:
    cbz w10, .l115_73
    ldrsw x8, [x19, #24]
    tbz w8, #31, .l115_74
    add w9, w8, #8
    cmn w8, #8
    str w9, [x19, #24]
    b.hi .l115_74
    ldr x9, [x19, #8]
    add x8, x9, x8
    b .l115_75
.l115_43:
    ldr x0, [sp, #8]
    adrp x1, .l115_76
    add x1, x1, :lo12:.l115_76
    mov w2, #1
    bl __lasm_put
    b .l115_0
.l115_49:
    ldrsw x8, [x19, #24]
    tbz w8, #31, .l115_77
    add w10, w8, #8
    cmn w8, #8
    str w10, [x19, #24]
    b.hi .l115_77
    ldr x10, [x19, #8]
    add x8, x10, x8
    b .l115_78
.l115_65:
    mov w12, wzr
.l115_66:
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
.l115_79:
    ldr w8, [x14, x11]
    str w8, [x28, x11]
    add x11, x11, #4
    cmp x11, #16
    b.ne .l115_79
    ldr w8, [sp, #60]
.l115_67:
    cmp w2, #97
    b.ne .l115_80
    cbnz w8, .l115_80
    ldr x0, [sp, #8]
    add x1, sp, #36
    mov w2, w24
    mov x3, x26
    mov x4, x5
    bl __lasm_hexfloat
    b .l115_0
.l115_80:
    ldr x0, [sp, #8]
    add x1, sp, #36
    mov w3, w24
    mov x4, x26
    bl __lasm_float
    b .l115_0
.l115_77:
    ldr x8, [x19]
    add x10, x8, #8
    str x10, [x19]
.l115_78:
    ldr x10, [sp, #8]
    ldr x8, [x8]
    cmp w9, #2
    ldr x10, [x10, #24]
    b.eq .l115_81
    cmp w9, #4
    b.eq .l115_82
    cmp w9, #8
    b.ne .l115_83
    str x10, [x8]
    b .l115_0
.l115_50:
    ldr x8, [x19]
    add x9, x8, #8
    str x9, [x19]
.l115_51:
    ldr x4, [x8]
    cbz w10, .l115_84
    cbz x4, .l115_84
    ldr x0, [sp, #8]
    mov w1, w24
    mov x2, x26
    mov x3, x5
    bl __lasm_wide_text
    b .l115_0
.l115_63:
    sxth w8, w10
    sxtb w10, w10
    cmp w9, #2
    csel w10, w8, w10, eq
.l115_64:
    sxtw x10, w10
.l115_62:
    cmp x10, #0
    cneg x8, x10, mi
    tbnz x10, #63, .l115_85
    and w9, w24, #0x6
    cbz w9, .l115_48
.l115_85:
    tst w24, #0x2
    mov w9, #43
    mov w11, #32
    csel w9, w11, w9, eq
    cmp x10, #0
    mov w10, #45
    csel w9, w9, w10, ge
    strb w9, [sp, #100]
.l115_48:
    mov w9, #223
    mov w14, wzr
    and w9, w2, w9
    cmp w9, #88
    mov w9, #112
    ccmp w2, w9, #4, ne
    mov w9, #4
    csel w9, w9, wzr, eq
    cbz x8, .l115_72
.l115_71:
    tbz w24, #3, .l115_72
    cbz w9, .l115_86
    cmp w9, #4
    b.eq .l115_87
    cmp w9, #1
    b.ne .l115_88
.l115_87:
    mov w10, #48
    cmp w2, #112
    adrp x11, .l115_89
    add x11, x11, :lo12:.l115_89
    strb w10, [sp, #100]
    mov w10, #120
    csel w10, w10, w2, eq
    cmp w2, #88
    strb w10, [sp, #101]
    adrp x10, .l115_90
    add x10, x10, :lo12:.l115_90
    csel x10, x11, x10, eq
    b .l115_91
.l115_74:
    ldr x8, [x19]
    add x9, x8, #8
    str x9, [x19]
.l115_75:
    ldr w8, [x8]
    stp w8, wzr, [sp, #36]
    cbz w8, .l115_92
    ldr x0, [sp, #8]
    add x4, sp, #36
    mov w1, w24
    mov x2, x26
    mov x3, #-1
    bl __lasm_wide_text
    b .l115_0
.l115_84:
    cmp x5, #5
    adrp x8, .l115_68
    add x8, x8, :lo12:.l115_68
    adrp x9, .l115_93
    add x9, x9, :lo12:.l115_93
    csel x8, x9, x8, hi
    cmp x4, #0
    csel x27, x4, x8, ne
    tbnz x5, #63, .l115_94
    ldr x8, [sp, #8]
    ldr x8, [x8, #40]
    cbz x8, .l115_95
    ldrb w10, [x27]
    cbz w10, .l115_96
    mov x8, xzr
    add x9, x27, #1
.l115_97:
    and w10, w10, #0xc0
    cmp w10, #128
    b.eq .l115_98
    cbz x5, .l115_99
    sub x5, x5, #1
.l115_98:
    ldrb w10, [x9, x8]
    add x6, x8, #1
    mov x8, x6
    cbnz w10, .l115_97
    b .l115_100
.l115_70:
    mov w14, wzr
    mov w9, #1
    cbnz x8, .l115_71
.l115_72:
    cbz w9, .l115_86
.l115_88:
    cmp w2, #88
    adrp x10, .l115_90
    add x10, x10, :lo12:.l115_90
    adrp x11, .l115_89
    add x11, x11, :lo12:.l115_89
    csel x10, x11, x10, eq
    cbz x8, .l115_101
.l115_91:
    mov w11, #-1
    mov w12, #63
    lsl w11, w11, w9
    mov w9, w9
    mvn w11, w11
.l115_102:
    and x13, x8, x11
    lsr x8, x8, x9
    ldrb w13, [x10, x13]
    strb w13, [x28, x12]
    sub x12, x12, #1
    cbnz x8, .l115_102
    add w22, w12, #1
    b .l115_103
.l115_86:
    lsr x9, x8, #32
    cbnz x9, .l115_104
    mov w22, #64
    cbnz w8, .l115_105
    b .l115_103
.l115_101:
    mov w22, #64
    b .l115_103
.l115_104:
    mov x13, #-3689348814741910324
    mov w9, #63
    movk x13, #52429
.l115_106:
    mov x10, x8
    umulh x8, x8, x13
    lsr x8, x8, #3
    msub w11, w8, w23, w10
    lsr x10, x10, #33
    cmp x10, #4
    orr w10, w11, #0x30
    strb w10, [x28, x9]
    sub x9, x9, #1
    b.hi .l115_106
    add w22, w9, #1
    cbz w8, .l115_103
.l115_105:
    ldr x9, [sp]
    add x9, x9, w22, sxtw
.l115_107:
    umull x10, w8, w12
    cmp w8, #10
    sub w22, w22, #1
    lsr x10, x10, #35
    msub w11, w10, w23, w8
    mov w8, w10
    orr w11, w11, #0x30
    strb w11, [x9], #-1
    b.hs .l115_107
.l115_103:
    cmp x5, #0
    mov w9, #64
    csinc x8, x5, xzr, ge
    sub w9, w9, w22
    sxtw x27, w9
    sub x20, x8, w9, sxtw
    tbz x5, #63, .l115_108
    mov w8, #17
    and w8, w24, w8
    cmp w8, #16
    b.ne .l115_108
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
.l115_108:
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
    b .l115_0
.l115_73:
    ldrsw x8, [x19, #24]
    tbz w8, #31, .l115_109
    add w9, w8, #8
    cmn w8, #8
    str w9, [x19, #24]
    b.hi .l115_109
    ldr x9, [x19, #8]
    add x8, x9, x8
    b .l115_110
.l115_109:
    ldr x8, [x19]
    add x9, x8, #8
    str x9, [x19]
.l115_110:
    ldr w8, [x8]
    strb w8, [sp, #104]
    b .l115_111
.l115_82:
    str w10, [x8]
    b .l115_0
.l115_81:
    strh w10, [x8]
    b .l115_0
.l115_83:
    strb w10, [x8]
    b .l115_0
.l115_92:
    strb wzr, [sp, #104]
.l115_111:
    ldr x0, [sp, #8]
    add x5, sp, #104
    mov w1, w24
    mov x2, x26
    adrp x3, .l115_68
    add x3, x3, :lo12:.l115_68
    mov x4, xzr
    mov w6, #1
    bl __lasm_field
    b .l115_0
.l115_94:
    mov x0, x27
    bl strlen
    b .l115_112
.l115_95:
    mov x0, x27
    mov x1, x5
    bl strnlen
.l115_112:
    mov x6, x0
.l115_100:
    ldr x0, [sp, #8]
    mov w1, w24
    mov x2, x26
    adrp x3, .l115_68
    add x3, x3, :lo12:.l115_68
    mov x4, xzr
    mov x5, x27
    bl __lasm_field
    b .l115_0
.l115_96:
    mov x6, xzr
    b .l115_100
.l115_99:
    mov x6, x8
    b .l115_100
.l115_3:
    ldp x20, x19, [sp, #224]
    ldp x22, x21, [sp, #208]
    ldp x24, x23, [sp, #192]
    ldp x26, x25, [sp, #176]
    ldp x28, x27, [sp, #160]
    ldp x29, x30, [sp, #144]
    add sp, sp, #240
    ret
    .section .rodata
.l115_68:
    .zero 1
.l115_69:
    .asciz "(nil)"
.l115_76:
    .asciz "%"
.l115_89:
    .asciz "0123456789ABCDEF"
.l115_90:
    .asciz "0123456789abcdef"
.l115_93:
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
    cbz x9, .l116_0
    mov x10, xzr
    add x11, x20, #52
.l116_1:
    mov x0, x19
    sub x2, x9, x10
    add x1, x11, x10
    mov w8, #64
    svc #0
    cmp x0, #0
    b.le .l116_2
    add x10, x0, x10
    cmp x10, x9
    b.lo .l116_1
    b .l116_0
.l116_2:
    cmp x19, #63
    b.hi .l116_0
    mov w8, #1
    adrp x9, __lasm_unwritten
    lsl x8, x8, x19
    ldr x10, [x9, :lo12:__lasm_unwritten]
    orr x8, x10, x8
    str x8, [x9, :lo12:__lasm_unwritten]
.l116_0:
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
    b.lo .l126_0
    ldp q0, q1, [x5]
    mov x3, sp
    mov x2, x4
    stp q0, q1, [sp]
    bl vsnprintf
    ldr x30, [sp, #32]
    add sp, sp, #48
    ret
.l126_0:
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
    b.hs .l127_0
    ldp x30, x19, [sp, #32]
    add sp, sp, #48
    ret
.l127_0:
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
    b.lo .l130_0
    ldp q0, q1, [sp, #160]
    add x3, sp, #192
    mov x2, x4
    stp q0, q1, [sp, #192]
    bl vsnprintf
    ldr x30, [sp, #224]
    add sp, sp, #240
    ret
.l130_0:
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
    cbz x20, .l132_0
.l132_1:
    ldrb w8, [x21], #1
    and w8, w8, #0xc0
    cmp w8, #128
    cinc x22, x22, ne
    subs x20, x20, #1
    b.ne .l132_1
.l132_0:
    str x22, [x19, #24]
    ldp x20, x19, [sp, #32]
    ldp x22, x21, [sp, #16]
    ldr x30, [sp], #48
    ret

__lasm_wide_memory:
    cbz x2, .l133_0
    str x30, [sp, #-48]!
    stp x22, x21, [sp, #16]
    mov x21, x0
    mov x22, xzr
    stp x20, x19, [sp, #32]
    mov x19, x2
    mov x20, x1
.l133_1:
    sub x2, x19, x22
    add x0, sp, #12
    add x1, x20, x22
    mov x3, xzr
    str wzr, [sp, #12]
    bl mbrtowc
    ldr x9, [x21, #16]
    cmp x0, #1
    csinc x8, x0, xzr, gt
    cbz x9, .l133_2
    ldr w10, [sp, #12]
    ldr x11, [x21, #8]
    sub x9, x9, #1
    str w10, [x11], #4
    stp x11, x9, [x21, #8]
.l133_2:
    ldr x9, [x21, #24]
    add x22, x8, x22
    cmp x22, x19
    add x8, x9, #1
    str x8, [x21, #24]
    b.lo .l133_1
    ldp x20, x19, [sp, #32]
    ldp x22, x21, [sp, #16]
    ldr x30, [sp], #48
.l133_0:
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
    tbnz x0, #63, .l134_0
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
    b .l134_1
.l134_0:
    mov w0, #-1
.l134_1:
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
    cbz w0, .l135_0
    mov w0, #-1
    b .l135_1
.l135_0:
    ldr x9, [sp, #72]
    cbz x9, .l135_2
    mov x10, xzr
    add x11, x20, #52
.l135_3:
    mov x0, x19
    sub x2, x9, x10
    add x1, x11, x10
    mov w8, #64
    svc #0
    cmp x0, #0
    b.le .l135_4
    add x10, x0, x10
    cmp x10, x9
    b.lo .l135_3
    b .l135_2
.l135_4:
    cmp x19, #63
    b.hi .l135_2
    mov w8, #1
    adrp x9, __lasm_unwritten
    lsl x8, x8, x19
    ldr x10, [x9, :lo12:__lasm_unwritten]
    orr x8, x10, x8
    str x8, [x9, :lo12:__lasm_unwritten]
.l135_2:
    ldr w0, [sp, #64]
.l135_1:
    ldp x20, x19, [sp, #368]
    ldp x29, x30, [sp, #352]
    add sp, sp, #384
    ret

vswprintf:
    cbz x1, .l136_0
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
.l136_0:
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
    b.lo .l143_0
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
.l143_0:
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
.l148_0:
    tbnz w13, #31, .l148_1
    mov w12, w13
    b .l148_2
.l148_1:
    add w12, w13, #8
    cmn w13, #8
    str w12, [sp, #264]
    b.hi .l148_2
    add x13, x9, w13, sxtw
    mov x14, x10
    mov x10, x13
    b .l148_3
.l148_2:
    add x14, x10, #8
    str x14, [sp, #240]
.l148_3:
    ldr x10, [x10]
    mov w13, w12
    str x10, [x11, x8]
    add x8, x8, #8
    mov x10, x14
    cmp x8, #48
    b.ne .l148_0
    ldp x9, x1, [sp, #192]
    mov x8, x0
    ldp x2, x3, [sp, #208]
    ldp x4, x5, [sp, #224]
    mov x0, x9
    svc #0
    cmn x0, #4095
    b.lo .l148_4
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l148_4:
    ldr x29, [sp, #272]
    add sp, sp, #288
    ret

read:
    mov w8, #63
    sxtw x0, w0
    svc #0
    cmn x0, #4095
    b.lo .l149_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l149_0:
    ret

write:
    mov w8, #64
    sxtw x0, w0
    svc #0
    cmn x0, #4095
    b.lo .l150_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l150_0:
    ret

close:
    mov w8, #57
    mov x1, xzr
    mov x2, xzr
    sxtw x0, w0
    svc #0
    cmn x0, #4095
    b.lo .l151_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l151_0:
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
    b.lo .l152_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l152_0:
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
    tbnz w1, #6, .l153_0
    mov x3, xzr
    b .l153_1
.l153_0:
    ldp x10, x9, [sp, #176]
    ldrsw x8, [sp, #200]
    cmn w8, #7
    add x9, x9, x8
    csel x8, x9, x10, lt
    ldrsw x3, [x8]
.l153_1:
    sxtw x2, w1
    mov x1, x0
    mov x0, #-100
    mov w8, #56
    mov x4, xzr
    mov x5, xzr
    svc #0
    cmn x0, #4095
    b.lo .l153_2
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l153_2:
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
    tbnz w2, #6, .l154_0
    mov x3, xzr
    b .l154_1
.l154_0:
    ldp x10, x9, [sp, #176]
    ldrsw x8, [sp, #200]
    cmn w8, #7
    add x9, x9, x8
    csel x8, x9, x10, lt
    ldrsw x3, [x8]
.l154_1:
    sxtw x0, w0
    sxtw x2, w2
    mov w8, #56
    mov x4, xzr
    mov x5, xzr
    svc #0
    cmn x0, #4095
    b.lo .l154_2
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l154_2:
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
    tbnz w1, #6, .l155_0
    mov x3, xzr
    b .l155_1
.l155_0:
    ldp x10, x9, [sp, #176]
    ldrsw x8, [sp, #200]
    cmn w8, #7
    add x9, x9, x8
    csel x8, x9, x10, lt
    ldrsw x3, [x8]
.l155_1:
    sxtw x2, w1
    mov x1, x0
    mov x0, #-100
    mov w8, #56
    mov x4, xzr
    mov x5, xzr
    svc #0
    cmn x0, #4095
    b.lo .l155_2
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l155_2:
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
    tbnz w2, #6, .l156_0
    mov x3, xzr
    b .l156_1
.l156_0:
    ldp x10, x9, [sp, #176]
    ldrsw x8, [sp, #200]
    cmn w8, #7
    add x9, x9, x8
    csel x8, x9, x10, lt
    ldrsw x3, [x8]
.l156_1:
    sxtw x0, w0
    sxtw x2, w2
    mov w8, #56
    mov x4, xzr
    mov x5, xzr
    svc #0
    cmn x0, #4095
    b.lo .l156_2
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l156_2:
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
    b.lo .l157_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l157_0:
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
    b.lo .l158_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l158_0:
    ret

lseek:
    mov w8, #62
    sxtw x0, w0
    sxtw x2, w2
    svc #0
    cmn x0, #4095
    b.lo .l159_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l159_0:
    ret

unlink:
    mov x1, x0
    mov x0, #-100
    mov w8, #35
    mov x2, xzr
    svc #0
    cmn x0, #4095
    b.lo .l160_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l160_0:
    ret

remove:
    mov x1, x0
    mov x0, #-100
    mov w8, #35
    mov x2, xzr
    svc #0
    cmn x0, #1, lsl #12
    b.ls .l161_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov w0, #-1
    str w8, [x9, :lo12:__lasm_errno]
    tbnz w0, #31, .l161_1
    b .l161_2
.l161_0:
    adrp x8, __lasm_errno
    ldr w8, [x8, :lo12:__lasm_errno]
    tbz w0, #31, .l161_2
.l161_1:
    cmp w8, #21
    b.ne .l161_2
    mov x0, x1
    b rmdir
.l161_2:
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
    b.lo .l162_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l162_0:
    ret

fdopen:
    cmp w0, #63
    b.ls .l163_0
.l163_1:
    mov x0, xzr
    adrp x8, __lasm_errno
    mov w9, #22
    str w9, [x8, :lo12:__lasm_errno]
    ret
.l163_0:
    ldrb w8, [x1]
    mov w9, #1
    mov w10, #1
    movk w10, #66, lsl #16
    sub w8, w8, #97
    lsl w9, w9, w8
    cmp w8, #22
    and w8, w9, w10
    ccmp w8, #0, #4, ls
    b.eq .l163_1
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
    b.eq .l164_0
    mov w10, wzr
    mov w9, wzr
    add x11, x1, #1
.l164_1:
    ldrb w12, [x11], #1
    cbz w12, .l164_2
    cmp w12, #44
    b.eq .l164_2
    cmp w12, #120
    cset w13, eq
    cmp w12, #43
    cset w12, eq
    orr w9, w9, w13, lsl #7
    orr w10, w10, w12
    b .l164_1
.l164_2:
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
    b.lo .l164_3
    neg w8, w0
    adrp x10, __lasm_errno
    mov x9, xzr
    str w8, [x10, :lo12:__lasm_errno]
    b .l164_4
.l164_3:
    tbnz w0, #31, .l164_5
    cmp w0, #64
    b.lo .l164_6
    and x0, x0, #0xffffffff
    mov x1, xzr
    mov x2, xzr
    mov w8, #57
    svc #0
    mov x9, xzr
    adrp x8, __lasm_errno
    mov w10, #24
    b .l164_7
.l164_0:
    mov x9, xzr
    adrp x8, __lasm_errno
    mov w10, #22
.l164_7:
    str w10, [x8, :lo12:__lasm_errno]
    b .l164_4
.l164_5:
    mov x9, xzr
    b .l164_4
.l164_6:
    and x9, x0, #0xffffffff
    tbz w2, #10, .l164_8
    mov x0, x9
    mov w8, #62
    mov x1, xzr
    mov w2, #2
    svc #0
    cmn x0, #4095
    b.lo .l164_8
    neg w8, w0
    adrp x10, __lasm_errno
    str w8, [x10, :lo12:__lasm_errno]
.l164_8:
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
.l164_4:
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
    b.lo .l166_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l166_0:
    ret

fileno:
    ret

__lasm_take:
    mov x10, x1
    mov x11, x0
    adrp x13, __lasm_streams
    add x13, x13, :lo12:__lasm_streams
    cbz x1, .l168_0
    mov w8, #12
    mov x9, xzr
    smaddl x8, w2, w8, x13
.l168_1:
    ldurh w12, [x8, #8]
    cbz w12, .l168_2
    sub w12, w12, #1
    sxth x14, w12
    sturh w12, [x8, #8]
    add x12, x9, #1
    cmp x10, x12
    ldrb w14, [x8, x14]
    strb w14, [x11, x9]
    mov x9, x12
    b.ne .l168_1
    mov x9, x10
    b .l168_3
.l168_0:
    mov x9, xzr
.l168_2:
    cmp x9, x10
    b.hs .l168_3
    sxtw x12, w2
.l168_4:
    mov x0, x12
    sub x2, x10, x9
    add x1, x11, x9
    mov w8, #63
    svc #0
    cmn x0, #4095
    b.hs .l168_5
    cmp x0, #0
    b.le .l168_6
    add x9, x0, x9
    cmp x9, x10
    b.lo .l168_4
    b .l168_3
.l168_5:
    neg w8, w0
    adrp x10, __lasm_errno
    str w8, [x10, :lo12:__lasm_errno]
    mov w8, #2
    b .l168_7
.l168_6:
    mov w8, #1
    cinc w8, w8, ne
.l168_7:
    mov w10, #12
    smaddl x10, w12, w10, x13
    ldrh w11, [x10, #10]
    orr w8, w11, w8
    strh w8, [x10, #10]
.l168_3:
    mov x0, x9
    ret

fread:
    cbz x1, .l169_0
    stp x30, x19, [sp, #-16]!
    umulh x8, x1, x2
    mov x19, x1
    cmp xzr, x8
    mov x8, xzr
    b.ne .l169_1
    mul x1, x19, x2
    mov x2, x3
    bl __lasm_take
    udiv x8, x0, x19
.l169_1:
    ldp x30, x19, [sp], #16
    b .l169_2
.l169_0:
    mov x8, xzr
.l169_2:
    mov x0, x8
    ret

__fread_chk:
    stp x30, x19, [sp, #-16]!
    umulh x8, x2, x3
    cmp xzr, x8
    b.ne .l170_0
    mul x8, x2, x3
    mov x19, x2
    cmp x8, x1
    b.hi .l170_0
    cbz x19, .l170_1
    mov x1, x8
    mov x2, x4
    bl __lasm_take
    udiv x0, x0, x19
    b .l170_2
.l170_1:
    mov x0, xzr
.l170_2:
    ldp x30, x19, [sp], #16
    ret
.l170_0:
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
    b.eq .l175_0
    sxtw x8, w1
    mov w10, #12
    adrp x9, __lasm_streams
    add x9, x9, :lo12:__lasm_streams
    smaddl x10, w8, w10, x9
    ldrsh x11, [x10, #8]!
    cmp x11, #8
    b.ne .l175_1
    mov w0, #-1
    ret
.l175_1:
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
.l175_0:
    ret

fgets:
    sub sp, sp, #64
    stp x22, x21, [sp, #32]
    subs w22, w1, #1
    stp x30, x23, [sp, #16]
    stp x20, x19, [sp, #48]
    b.lt .l176_0
    mov x21, x2
    mov w20, w1
    mov x19, x0
    mov x23, xzr
.l176_1:
    cmp x22, x23
    b.eq .l176_2
    add x0, sp, #12
    mov w1, #1
    mov x2, x21
    bl __lasm_take
    cbz x0, .l176_3
    ldrb w9, [sp, #12]
    add x8, x23, #1
    strb w9, [x19, x23]
    mov x23, x8
    cmp w9, #10
    b.ne .l176_1
    mov w22, w8
    b .l176_2
.l176_3:
    mov w22, w23
.l176_2:
    cmp w20, #1
    b.eq .l176_4
    cbnz w22, .l176_4
.l176_0:
    mov x19, xzr
    b .l176_5
.l176_4:
    strb wzr, [x19, w22, sxtw]
.l176_5:
    mov x0, x19
    ldp x20, x19, [sp, #48]
    ldp x22, x21, [sp, #32]
    ldp x30, x23, [sp, #16]
    add sp, sp, #64
    ret

__fgets_chk:
    cmp w2, #1
    b.lt .l177_0
    mov w8, w2
    cmp x8, x1
    b.hi .l177_1
.l177_0:
    mov w1, w2
    mov x2, x3
    b fgets
.l177_1:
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
.l178_0:
    add x0, sp, #12
    mov w1, #1
    mov x2, x20
    bl __lasm_take
    orr x8, x0, x25
    cbz x8, .l178_1
    mov x23, x0
    ldr x0, [x19]
    ldrb w27, [sp, #12]
    cbz x0, .l178_2
    ldr x8, [x22]
    add x9, x25, #2
    cmp x9, x8
    b.ls .l178_3
    lsl x9, x8, #1
    cmp x8, #59
    csel x24, x9, x26, hi
    b .l178_4
.l178_2:
    mov w24, #120
.l178_4:
    mov x1, x24
    bl realloc
    cbz x0, .l178_1
    str x0, [x19]
    str x24, [x22]
.l178_3:
    cbz x23, .l178_5
    add x8, x25, #1
    strb w27, [x0, x25]
    cbz x23, .l178_6
    cmp w27, w21
    mov x25, x8
    b.ne .l178_0
    b .l178_6
.l178_1:
    mov x8, #-1
    b .l178_7
.l178_5:
    mov x8, x25
.l178_6:
    ldr x9, [x19]
    strb wzr, [x9, x8]
.l178_7:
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
    b.ne .l180_0
    mov w8, #12
    adrp x10, __lasm_streams
    add x10, x10, :lo12:__lasm_streams
    smaddl x8, w9, w8, x10
    ldrsh x8, [x8, #8]
    sub x1, x1, x8
.l180_0:
    mov x0, x9
    sxtw x2, w2
    mov w8, #62
    svc #0
    cmn x0, #4095
    b.lo .l180_1
    neg w8, w0
    adrp x9, __lasm_errno
    str w8, [x9, :lo12:__lasm_errno]
    b .l180_2
.l180_1:
    tbnz x0, #63, .l180_2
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
.l180_2:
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
    b.lo .l181_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
    ret
.l181_0:
    tbnz x0, #63, .l181_1
    mov w8, #12
    adrp x10, __lasm_streams
    add x10, x10, :lo12:__lasm_streams
    smaddl x8, w9, w8, x10
    ldrsh x8, [x8, #8]
    sub x0, x0, x8
.l181_1:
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
    b.lo .l183_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
    ret
.l183_0:
    tbnz x0, #63, .l183_1
    mov w8, #12
    adrp x10, __lasm_streams
    add x10, x10, :lo12:__lasm_streams
    smaddl x8, w9, w8, x10
    ldrsh x8, [x8, #8]
    sub x0, x0, x8
.l183_1:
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
    b.lo .l184_0
    neg w8, w8
    adrp x10, __lasm_errno
    str w8, [x10, :lo12:__lasm_errno]
    mov x8, #-1
    b .l184_1
.l184_0:
    tbnz x8, #63, .l184_1
    mov w11, #12
    adrp x12, __lasm_streams
    add x12, x12, :lo12:__lasm_streams
    smaddl x10, w10, w11, x12
    ldrsh x10, [x10, #8]
    sub x8, x8, x10
.l184_1:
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
    b.lo .l186_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l186_0:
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
    b.lo .l188_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
    ret
.l188_0:
    tbnz x0, #63, .l188_1
    mov w8, #12
    adrp x10, __lasm_streams
    add x10, x10, :lo12:__lasm_streams
    smaddl x8, w9, w8, x10
    ldrsh x8, [x8, #8]
    sub x0, x0, x8
.l188_1:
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
    tbnz w8, #1, .l190_0
    adrp x8, __lasm_unwritten
    ldr x8, [x8, :lo12:__lasm_unwritten]
    lsr x8, x8, x0
    and w0, w8, #0x1
    ret
.l190_0:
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
.l196_0:
    ldrb w10, [x9, x8]
    cmp w10, w2
    b.eq .l196_1
    add x8, x8, #53
    cmp x8, #1325
    b.ne .l196_0
    adrp x19, __lasm_error_text
    add x19, x19, :lo12:__lasm_error_text
    adrp x1, .l196_2
    add x1, x1, :lo12:.l196_2
    mov x0, x19
    bl sprintf
    b .l196_3
.l196_1:
    add x8, x9, x8
    add x19, x8, #1
.l196_3:
    mov x0, x19
    ldp x30, x19, [sp], #16
    ret
    .section .rodata
.l196_2:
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
    cbz x19, .l197_0
    ldrb w8, [x19]
    cbz w8, .l197_0
    adrp x1, .l197_1
    add x1, x1, :lo12:.l197_1
    mov w0, #2
    mov x2, x19
    ldp x30, x19, [sp], #16
    b fprintf
.l197_0:
    adrp x1, .l197_2
    add x1, x1, :lo12:.l197_2
    mov w0, #2
    mov x2, x3
    ldp x30, x19, [sp], #16
    b fprintf
    .section .rodata
.l197_1:
    .asciz "%s: %s\n"
.l197_2:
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
    b.lo .l201_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l201_0:
    ret

mkdirat:
    mov w2, w2
    mov w8, #34
    sxtw x0, w0
    svc #0
    cmn x0, #4095
    b.lo .l202_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l202_0:
    ret

mkdir:
    mov w2, w1
    mov x1, x0
    mov x0, #-100
    mov w8, #34
    svc #0
    cmn x0, #4095
    b.lo .l203_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l203_0:
    ret

unlinkat:
    mov w8, #35
    sxtw x0, w0
    sxtw x2, w2
    svc #0
    cmn x0, #4095
    b.lo .l204_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l204_0:
    ret

rmdir:
    mov x1, x0
    mov x0, #-100
    mov w8, #35
    mov w2, #512
    svc #0
    cmn x0, #4095
    b.lo .l205_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l205_0:
    ret

renameat:
    mov w8, #276
    mov x4, xzr
    mov x5, xzr
    sxtw x0, w0
    sxtw x2, w2
    svc #0
    cmn x0, #4095
    b.lo .l206_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l206_0:
    ret

chdir:
    mov w8, #49
    mov x1, xzr
    mov x2, xzr
    svc #0
    cmn x0, #4095
    b.lo .l207_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l207_0:
    ret

fchdir:
    mov w8, #50
    mov x1, xzr
    mov x2, xzr
    sxtw x0, w0
    svc #0
    cmn x0, #4095
    b.lo .l208_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l208_0:
    ret

getcwd:
    str x30, [sp, #-32]!
    stp x20, x19, [sp, #16]
    mov x20, x1
    cbz x0, .l209_0
    cbz x20, .l209_1
    mov x9, x0
    mov x19, xzr
    b .l209_2
.l209_0:
    cmp x20, #0
    mov w8, #4096
    csel x20, x8, x20, eq
    mov x0, x20
    bl malloc
    mov x9, x0
    cbz x0, .l209_3
    mov x19, x9
.l209_2:
    mov x0, x9
    mov w8, #17
    mov x1, x20
    mov x2, xzr
    svc #0
    cmn x0, #4095
    b.lo .l209_4
    neg w8, w0
    adrp x9, __lasm_errno
    str w8, [x9, :lo12:__lasm_errno]
    b .l209_5
.l209_4:
    tbnz x0, #63, .l209_5
    cbz x19, .l209_3
    mov x0, x19
    bl strlen
    mov x8, x0
    mov x0, x19
    ldp x20, x19, [sp, #16]
    add x1, x8, #1
    ldr x30, [sp], #32
    b realloc
.l209_5:
    mov x0, x19
    bl free
    mov x9, xzr
    b .l209_3
.l209_1:
    mov x9, xzr
    adrp x8, __lasm_errno
    mov w10, #22
    str w10, [x8, :lo12:__lasm_errno]
.l209_3:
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
    b.lo .l210_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l210_0:
    ret

access:
    sxtw x2, w1
    mov w8, #48
    mov x1, x0
    mov x0, #-100
    svc #0
    cmn x0, #4095
    b.lo .l211_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l211_0:
    ret

fchmodat:
    mov w2, w2
    mov w8, #53
    sxtw x0, w0
    svc #0
    cmn x0, #4095
    b.lo .l212_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l212_0:
    ret

chmod:
    mov w2, w1
    mov x1, x0
    mov x0, #-100
    mov w8, #53
    svc #0
    cmn x0, #4095
    b.lo .l213_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l213_0:
    ret

fchmod:
    mov w1, w1
    mov w8, #52
    mov x2, xzr
    sxtw x0, w0
    svc #0
    cmn x0, #4095
    b.lo .l214_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l214_0:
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
    b.lo .l216_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l216_0:
    ret

ftruncate:
    asr x2, x1, #31
    mov w8, #46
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

truncate64:
    asr x2, x1, #31
    mov w8, #45
    svc #0
    cmn x0, #4095
    b.lo .l218_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l218_0:
    ret

ftruncate64:
    asr x2, x1, #31
    mov w8, #46
    sxtw x0, w0
    svc #0
    cmn x0, #4095
    b.lo .l219_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l219_0:
    ret

dup:
    mov w8, #23
    mov x1, xzr
    mov x2, xzr
    sxtw x0, w0
    svc #0
    cmn x0, #4095
    b.lo .l220_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l220_0:
    ret

dup3:
    mov w8, #24
    sxtw x0, w0
    sxtw x1, w1
    sxtw x2, w2
    svc #0
    cmn x0, #4095
    b.lo .l221_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l221_0:
    ret

dup2:
    stp x30, x19, [sp, #-16]!
    mov w8, w0
    mov w19, w0
    sxtw x0, w8
    cmp w19, w1
    b.ne .l222_0
    mov w8, #23
    mov x1, xzr
    mov x2, xzr
    svc #0
    cmn x0, #4095
    b.lo .l222_1
    neg w8, w0
    adrp x9, __lasm_errno
    str w8, [x9, :lo12:__lasm_errno]
    b .l222_2
.l222_0:
    sxtw x1, w1
    mov w8, #24
    mov x2, xzr
    svc #0
    mov x19, x0
    cmn x0, #4095
    b.lo .l222_3
    neg w8, w19
    adrp x9, __lasm_errno
    mov x19, #-1
    str w8, [x9, :lo12:__lasm_errno]
    b .l222_3
.l222_1:
    tbnz w0, #31, .l222_2
    bl close
    b .l222_3
.l222_2:
    mov w19, #-1
.l222_3:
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
    b.lo .l223_0
    neg w8, w0
    adrp x9, __lasm_errno
    mov x0, #-1
    str w8, [x9, :lo12:__lasm_errno]
.l223_0:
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
    tbnz w0, #31, .l224_0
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
    b .l224_1
.l224_0:
    mov w0, #-1
.l224_1:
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
    adrp x1, .l228_0
    add x1, x1, :lo12:.l228_0
    mov w3, #4096
    b fstatat
    .section .rodata
.l228_0:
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
    adrp x1, .l231_0
    add x1, x1, :lo12:.l231_0
    mov w3, #4096
    b fstatat
    .section .rodata
.l231_0:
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
    adrp x1, .l234_0
    add x1, x1, :lo12:.l234_0
    mov w3, #4096
    b fstatat
    .section .rodata
.l234_0:
    .zero 1
    .balign 4

isatty:
    sub sp, sp, #272
    adrp x1, .l235_0
    add x1, x1, :lo12:.l235_0
    mov x3, sp
    mov w2, #4096
    stp x29, x30, [sp, #256]
    bl __lasm_statx
    tbnz w0, #31, .l235_1
    ldrh w8, [sp, #28]
    and w8, w8, #0xf000
    cmp w8, #2, lsl #12
    b.ne .l235_2
    mov w0, #1
    b .l235_3
.l235_1:
    mov w0, wzr
    b .l235_3
.l235_2:
    mov w0, wzr
    adrp x8, __lasm_errno
    mov w9, #25
    str w9, [x8, :lo12:__lasm_errno]
.l235_3:
    ldp x29, x30, [sp, #256]
    add sp, sp, #272
    ret
    .section .rodata
.l235_0:
    .zero 1
    .balign 4

fdopendir:
    stp x30, x19, [sp, #-16]!
    mov w19, w0
    mov w0, #2072
    bl malloc
    cbz x0, .l236_0
    str w19, [x0]
    str xzr, [x0, #16]
    stur xzr, [x0, #4]
.l236_0:
    ldp x30, x19, [sp], #16
    ret

opendir:
    stp x30, x19, [sp, #-16]!
    mov x1, x0
    mov w0, #-100
    mov w2, #16384
    mov w3, wzr
    bl __lasm_openat
    tbnz w0, #31, .l237_0
    mov w19, w0
    mov w0, #2072
    bl malloc
    cbz x0, .l237_1
    str w19, [x0]
    str xzr, [x0, #16]
    stur xzr, [x0, #4]
    b .l237_2
.l237_1:
    mov w0, w19
    bl close
.l237_0:
    mov x0, xzr
.l237_2:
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
    b.lt .l240_0
    ldrsw x0, [x9]
    str wzr, [x9, #4]
    mov w8, #61
    add x1, x9, #24
    mov w2, #2048
    svc #0
    mov x8, x0
    cmn x0, #4095
    b.lo .l240_1
    mov x0, xzr
    neg w8, w8
    adrp x10, __lasm_errno
    mov w11, #-1
    str w8, [x10, :lo12:__lasm_errno]
    str w11, [x9, #8]
    ret
.l240_1:
    cmp w8, #1
    str w8, [x9, #8]
    b.lt .l240_2
    ldr w8, [x9, #4]
.l240_0:
    add x10, x9, w8, sxtw
    ldrh w11, [x10, #40]
    ldr x12, [x10, #32]
    add x0, x10, #24
    add w8, w8, w11
    str x12, [x9, #16]
    str w8, [x9, #4]
    ret
.l240_2:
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
    cbz x0, .l246_0
    mov x24, x0
    mov x20, xzr
    mov x22, xzr
    mov w26, wzr
    mov w27, #16
.l246_1:
    mov x0, x24
    bl readdir64
    cbz x0, .l246_2
    mov x25, x0
    cbz x23, .l246_3
    mov x0, x25
    blr x23
    cbz w0, .l246_1
.l246_3:
    cmp x20, w26, uxtw
    b.ne .l246_4
    lsl w8, w26, #1
    cmp w26, #0
    mov x0, x22
    csel w26, w27, w8, eq
    sbfiz x1, x26, #3, #32
    bl realloc
    mov x22, x0
.l246_4:
    ldrh w0, [x25, #16]
    bl malloc
    ldrh w2, [x25, #16]
    mov x1, x25
    str x0, [x22, x20, lsl #3]
    add x20, x20, #1
    bl memcpy
    b .l246_1
.l246_2:
    ldr w23, [x24]
    mov x0, x24
    bl free
    mov w0, w23
    bl close
    cbz x21, .l246_5
    and x1, x20, #0xffffffff
    mov x0, x22
    mov w2, #8
    mov x3, x21
    bl qsort
.l246_5:
    str x22, [x19]
    b .l246_6
.l246_0:
    mov w20, #-1
.l246_6:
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
    tbnz w20, #31, .l249_0
    sub x8, x8, w20, sxtw
    cmp x8, #6
    b.lt .l249_0
    add x8, x19, x8
    mov x9, #-6
    sub x0, x8, #6
.l249_1:
    ldrb w10, [x8, x9]
    cmp w10, #88
    b.ne .l249_2
    add x9, x9, #1
    cbnz x9, .l249_1
    b .l249_0
.l249_2:
    mov x0, xzr
.l249_0:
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
.l250_0:
    umull x12, w11, w9
    lsr x12, x12, #35
    msub w11, w12, w10, w11
    add w11, w11, #97
    strb w11, [x0, x8]
    add x8, x8, #1
    cmp x8, #6
    mov w11, w12
    b.ne .l250_0
    ret

mkostemps:
    stp x30, x23, [sp, #-48]!
    stp x22, x21, [sp, #16]
    stp x20, x19, [sp, #32]
    mov w19, w2
    mov x20, x0
    bl __lasm_unique
    cbz x0, .l251_0
    mov x21, x0
    mov w22, #194
    adrp x23, __lasm_errno
.l251_1:
    mov x0, x21
    bl __lasm_letters
    orr w2, w19, w22
    mov w0, #-100
    mov x1, x20
    mov w3, #384
    bl __lasm_openat
    tbz w0, #31, .l251_2
    ldr w8, [x23, :lo12:__lasm_errno]
    cmp w8, #17
    b.eq .l251_1
    b .l251_2
.l251_0:
    adrp x8, __lasm_errno
    mov w9, #22
    mov w0, #-1
    str w9, [x8, :lo12:__lasm_errno]
.l251_2:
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
    cbz x0, .l256_0
    mov x20, x0
    adrp x21, __lasm_errno
.l256_1:
    mov x0, x20
    bl __lasm_letters
    mov x0, #-100
    mov w8, #34
    mov x1, x19
    mov w2, #448
    svc #0
    cmn x0, #4095
    b.lo .l256_2
    neg w8, w0
    str w8, [x21, :lo12:__lasm_errno]
    b .l256_3
.l256_2:
    cbz w0, .l256_4
    ldr w8, [x21, :lo12:__lasm_errno]
.l256_3:
    cmp w8, #17
    b.eq .l256_1
    mov x19, xzr
    b .l256_4
.l256_0:
    adrp x8, __lasm_errno
    mov w9, #22
    mov x19, xzr
    str w9, [x8, :lo12:__lasm_errno]
.l256_4:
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
    adrp x20, .l257_0
    add x20, x20, :lo12:.l257_0
.l257_1:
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
    b.hs .l257_2
    cbz w0, .l257_1
    b .l257_3
.l257_2:
    neg w8, w0
    adrp x9, __lasm_errno
    str w8, [x9, :lo12:__lasm_errno]
.l257_3:
    mov x0, x19
    ldp x20, x19, [sp, #16]
    ldr x30, [sp], #32
    ret
    .section .rodata
.l257_0:
    .asciz "/tmp/fileXXXXXX"
    .balign 4

tmpfile:
    sub sp, sp, #32
    adrp x8, .l258_0
    add x8, x8, :lo12:.l258_0
    mov x0, sp
    ldr q0, [x8]
    mov w1, wzr
    mov w2, wzr
    stp x30, x19, [sp, #16]
    str q0, [sp]
    bl mkostemps
    tbnz w0, #31, .l258_1
    mov w19, w0
    mov x0, sp
    bl unlink
    adrp x1, .l258_2
    add x1, x1, :lo12:.l258_2
    mov w0, w19
    bl fdopen
    b .l258_3
.l258_1:
    mov x0, xzr
.l258_3:
    ldp x30, x19, [sp, #16]
    add sp, sp, #32
    ret
    .section .rodata
.l258_0:
    .asciz "/tmp/fileXXXXXX"
.l258_2:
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
    b.lt .l262_0
    ldr w9, [x0]
    mov w8, #29589
    movk w8, #18626, lsl #16
.l262_1:
    cmp w9, #1
    b.lt .l262_2
    lsl x12, x9, #2
    mov x11, xzr
    mov x10, xzr
.l262_3:
    add x13, x0, x11
    add x11, x11, #4
    ldr w14, [x13, #4]
    cmp x12, x11
    umaddl x14, w14, w8, x10
    lsr x10, x14, #32
    str w14, [x13, #4]
    b.ne .l262_3
    cbz x10, .l262_2
    add x11, x0, x9, lsl #2
    add x9, x9, #1
    str w9, [x0]
    str w10, [x11, #4]
.l262_2:
    sub w10, w1, #13
    cmp w1, #25
    mov w1, w10
    b.gt .l262_1
    b .l262_4
.l262_0:
    mov w10, w1
.l262_4:
    mov w8, #1
    cbz w10, .l262_5
.l262_6:
    add w8, w8, w8, lsl #2
    subs w10, w10, #1
    b.ne .l262_6
.l262_5:
    ldr w9, [x0]
    cmp w9, #1
    b.lt .l262_7
    lsl x12, x9, #2
    mov x11, xzr
    mov x10, xzr
.l262_8:
    add x13, x0, x11
    add x11, x11, #4
    ldr w14, [x13, #4]
    cmp x12, x11
    umaddl x14, w8, w14, x10
    lsr x10, x14, #32
    str w14, [x13, #4]
    b.ne .l262_8
    cbz x10, .l262_7
    add w8, w9, #1
    add x9, x0, x9, lsl #2
    str w8, [x0]
    str w10, [x9, #4]
.l262_7:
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
    tbnz w9, #31, .l263_0
    and w10, w10, #0xffffffe0
    add x12, x0, x9, lsl #2
    add x13, x0, w8, sxtw #2
    sub w10, w1, w10
    mov w11, #32
    sub w11, w11, w10
    add x12, x12, #4
    add x13, x13, #4
.l263_1:
    subs x14, x9, #1
    mov w15, wzr
    cset w16, hs
    cbz w10, .l263_2
    cbz w16, .l263_2
    ldur w15, [x12, #-4]
    lsr w15, w15, w11
.l263_2:
    ldr w16, [x12], #-4
    add x17, x14, #1
    cmp x17, #0
    lsl w16, w16, w10
    orr w15, w15, w16
    str w15, [x13, x9, lsl #2]
    mov x9, x14
    b.gt .l263_1
.l263_0:
    cmp w1, #32
    b.lt .l263_3
    add x9, x0, #4
    mov x10, x8
.l263_4:
    subs x10, x10, #1
    str wzr, [x9], #4
    b.ne .l263_4
.l263_3:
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
    b.mi .l264_0
    mov x0, x22
    mov w1, w23
    b .l264_1
.l264_0:
    neg w1, w23
    mov x0, x21
.l264_1:
    bl __lasm_raise
    ldr w9, [x21]
    ldr w8, [x22]
    add w0, w23, w24
    cmp w9, w8
    csel w8, w9, w8, gt
.l264_2:
    add w10, w9, #1
    add x9, x21, w9, sxtw #2
    str w10, [x21]
    str wzr, [x9, #4]
    ldr w9, [x21]
    cmp w9, w8
    b.le .l264_2
    b .l264_3
.l264_4:
    add w10, w9, #1
    add x9, x22, w9, sxtw #2
    str w10, [x22]
    str wzr, [x9, #4]
.l264_3:
    ldr w9, [x22]
    cmp w9, w8
    b.le .l264_4
    add w9, w8, #1
    mov w10, #1
    cmp w9, #1
    mov w12, w9
    csinc w11, w10, w8, ge
    sub x10, x9, #1
    sub w11, w11, #1
    mov x13, x10
.l264_5:
    cmp w12, #2
    b.lt .l264_6
    ubfiz x14, x13, #2, #32
    sub w12, w12, #1
    sub x13, x13, #1
    add x15, x21, x14
    add x14, x22, x14
    ldr w15, [x15, #4]
    ldr w14, [x14, #4]
    cmp w15, w14
    b.eq .l264_5
    b .l264_7
.l264_6:
    mov w12, w11
.l264_7:
    add x13, x21, w12, sxtw #2
    add x14, x22, w12, sxtw #2
    ldr w12, [x13, #4]
    ldr w13, [x14, #4]
    tbnz w8, #31, .l264_8
    mov w15, wzr
    mov x17, xzr
    add x14, x21, #4
    add x16, x22, #4
    mov x18, x9
.l264_9:
    ldr w1, [x14]
    cmp w12, w13
    b.lo .l264_10
    ldr w2, [x16]
    add x17, x17, x2
    sub x1, x1, x17
    lsr x17, x1, #63
.l264_10:
    orr w2, w15, w1, lsl #1
    lsr w15, w1, #31
    subs x18, x18, #1
    add x16, x16, #4
    str w2, [x14], #4
    b.ne .l264_9
.l264_8:
    cmp w12, w13
    b.hs .l264_11
    mov x12, x10
    mov w14, w9
.l264_12:
    cmp w14, #2
    b.lt .l264_13
    ubfiz x13, x12, #2, #32
    sub w14, w14, #1
    sub x12, x12, #1
    add x15, x21, x13
    add x13, x22, x13
    ldr w15, [x15, #4]
    ldr w13, [x13, #4]
    cmp w15, w13
    b.eq .l264_12
    tbz w8, #31, .l264_14
    b .l264_15
.l264_13:
    mov w14, w11
    tbnz w8, #31, .l264_15
.l264_14:
    add x15, x21, w14, sxtw #2
    add x16, x22, w14, sxtw #2
    mov w12, wzr
    mov x13, xzr
    add x17, x22, #4
    mov x18, x9
    ldr w14, [x15, #4]
    ldr w15, [x16, #4]
    add x16, x21, #4
.l264_16:
    ldr w1, [x16]
    cmp w14, w15
    b.lo .l264_17
    ldr w2, [x17]
    add x13, x13, x2
    sub x1, x1, x13
    lsr x13, x1, #63
.l264_17:
    orr w2, w12, w1, lsl #1
    lsr w12, w1, #31
    subs x18, x18, #1
    add x17, x17, #4
    str w2, [x16], #4
    b.ne .l264_16
.l264_15:
    sub w0, w0, #1
.l264_11:
    stp xzr, xzr, [x20]
    ldp w13, w12, [x19]
    subs w14, w0, w12
    csel w14, w14, wzr, lt
    adds w13, w14, w13
    b.mi .l264_18
    cbz w13, .l264_19
    mov w14, wzr
    add x15, x21, #4
    add x16, x22, #4
    mov w17, #1
.l264_20:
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
.l264_21:
    cmp w17, #2
    b.lt .l264_22
    ubfiz x1, x18, #2, #32
    sub w17, w17, #1
    sub x18, x18, #1
    add x2, x21, x1
    add x1, x22, x1
    ldr w2, [x2, #4]
    ldr w1, [x1, #4]
    cmp w2, w1
    b.eq .l264_21
    b .l264_23
.l264_22:
    mov w17, w11
.l264_23:
    add x18, x21, w17, sxtw #2
    add x1, x22, w17, sxtw #2
    ldr w17, [x18, #4]
    ldr w18, [x1, #4]
    tbnz w8, #31, .l264_24
    mov w1, wzr
    mov x2, xzr
    mov x3, x9
    mov x4, x16
    mov x5, x15
.l264_25:
    ldr w6, [x5]
    cmp w17, w18
    b.lo .l264_26
    ldr w7, [x4]
    add x2, x2, x7
    sub x6, x6, x2
    lsr x2, x6, #63
.l264_26:
    orr w7, w1, w6, lsl #1
    lsr w1, w6, #31
    subs x3, x3, #1
    add x4, x4, #4
    str w7, [x5], #4
    b.ne .l264_25
.l264_24:
    cmp w17, w18
    add w14, w14, #1
    cset w17, hs
    cmp w14, w13
    b.lt .l264_20
    tbnz w8, #31, .l264_27
.l264_28:
    mov w8, wzr
    add x10, x21, #4
.l264_29:
    ldr w11, [x10], #4
    subs x9, x9, #1
    orr w8, w11, w8
    b.ne .l264_29
    b .l264_30
.l264_18:
    adrp x8, __lasm_errno
    mov w9, #34
    mov w0, w12
    b .l264_31
.l264_19:
    mov w17, #1
    tbz w8, #31, .l264_28
.l264_27:
    mov w8, wzr
.l264_30:
    cmp w0, w12
    b.ge .l264_32
    orr w9, w17, w8
    cbz w9, .l264_33
    adrp x9, __lasm_errno
    mov w10, #34
    str w10, [x9, :lo12:__lasm_errno]
.l264_32:
    cbz w17, .l264_33
    cbnz w8, .l264_34
    ldrb w8, [x20]
    tbz w8, #0, .l264_33
.l264_34:
    mov x8, xzr
.l264_35:
    ldr w9, [x20, x8]
    adds w9, w9, #1
    str w9, [x20, x8]
    b.ne .l264_33
    cmp x8, #12
    add x8, x8, #4
    b.ne .l264_35
.l264_33:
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
    b.le .l264_36
    adrp x8, __lasm_errno
    mov w9, #34
    mov w0, #2147483647
.l264_31:
    str w9, [x8, :lo12:__lasm_errno]
.l264_37:
    ldp x20, x19, [sp, #48]
    ldp x22, x21, [sp, #32]
    ldp x24, x23, [sp, #16]
    ldr x30, [sp], #64
    ret
.l264_36:
    cmp w0, w12
    b.ge .l264_37
    ldr w0, [x19, #4]
    b .l264_37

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
    b.hs .l265_0
    ldrb w8, [x0]
    cmp w8, #45
    cset w8, eq
    str w8, [x19, #4]
    ldrb w8, [x0]
    cmp w8, #43
    b.eq .l265_1
    cmp w8, #45
    b.ne .l265_2
.l265_1:
    add x0, x0, #1
    b .l265_2
.l265_0:
    str wzr, [x19, #4]
.l265_2:
    cmp x0, x1
    mov x10, xzr
    mov w12, #105
    csel x9, x0, x1, hi
    adrp x11, .l265_3
    add x11, x11, :lo12:.l265_3
    sub w8, w9, w0
    sub x9, x9, x0
.l265_4:
    cmp x9, x10
    b.eq .l265_5
    ldrb w13, [x0, x10]
    sub w14, w13, #65
    add w15, w13, #32
    cmp w14, #26
    csel w13, w15, w13, lo
    cmp w13, w12
    b.ne .l265_6
    add x12, x11, x10
    add x10, x10, #1
    ldrb w12, [x12, #1]
    cmp x10, #8
    b.ne .l265_4
    mov w8, #2
    str w8, [x19]
    b .l265_7
.l265_5:
    mov w10, w8
.l265_6:
    cmp w10, #2
    b.ls .l265_8
    mov w8, #2
    cmp w10, #8
    str w8, [x19]
    b.ne .l265_9
.l265_7:
    mov w8, #8
    b .l265_10
.l265_8:
    mov x10, xzr
    mov w12, #110
    adrp x11, .l265_11
    add x11, x11, :lo12:.l265_11
.l265_12:
    cmp x9, x10
    b.eq .l265_13
    ldrb w13, [x0, x10]
    sub w14, w13, #65
    add w15, w13, #32
    cmp w14, #26
    csel w13, w15, w13, lo
    cmp w13, w12
    b.ne .l265_14
    add x12, x11, x10
    add x10, x10, #1
    ldrb w12, [x12, #1]
    cmp x10, #3
    b.ne .l265_12
    b .l265_15
.l265_9:
    mov w8, #3
.l265_10:
    add x8, x0, x8
.l265_16:
    str x8, [x19, #32]
.l265_17:
    add sp, sp, #2, lsl #12
    add sp, sp, #2224
    ldp x20, x19, [sp, #32]
    ldp x22, x21, [sp, #16]
    ldp x29, x30, [sp], #48
    ret
.l265_14:
    mov w8, w10
.l265_13:
    cmp w8, #3
    b.ne .l265_18
.l265_15:
    add x9, x0, #3
    mov w8, #3
    cmp x9, x1
    str w8, [x19]
    str x9, [x19, #32]
    b.hs .l265_17
    ldrb w8, [x0, #3]
    cmp w8, #40
    b.ne .l265_17
    add x8, x0, #4
    cmp x8, x1
    b.hs .l265_17
    sub x9, x1, x0
    add x8, x0, #5
    sub x9, x9, #4
.l265_19:
    ldurb w10, [x8, #-1]
    cmp w10, #95
    b.eq .l265_20
    sub w11, w10, #48
    cmp w11, #10
    b.lo .l265_20
    sub w11, w10, #65
    add w12, w10, #32
    cmp w11, #26
    csel w11, w12, w10, lo
    sub w11, w11, #97
    cmp w11, #25
    b.hi .l265_21
.l265_20:
    subs x9, x9, #1
    add x8, x8, #1
    b.ne .l265_19
    b .l265_17
.l265_18:
    cmp x0, x1
    b.hs .l265_22
    ldrb w8, [x0]
    cmp w8, #48
    b.ne .l265_22
    add x8, x0, #1
    cmp x8, x1
    b.hs .l265_23
    ldrb w8, [x8]
    b .l265_24
.l265_23:
    mov w8, wzr
.l265_24:
    sub w9, w8, #65
    add w10, w8, #32
    cmp w9, #26
    csel w8, w10, w8, lo
    cmp w8, #120
    b.ne .l265_22
    add x8, x0, #2
    cmp x8, x1
    b.hs .l265_25
    ldrb w8, [x0, #2]
    and w8, w8, #0xff
    cmp w8, #46
    mov w8, #2
    cinc x8, x8, eq
    add x8, x0, x8
    cmp x8, x1
    b.hs .l265_25
    ldrb w8, [x8]
    sub w9, w8, #48
    cmp w9, #10
    b.hs .l265_26
    b .l265_27
.l265_22:
    mov w8, wzr
.l265_28:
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
.l265_29:
    cmp x0, x1
    b.hs .l265_30
    ldrb w4, [x0]
    cmp w13, #0
    cset w5, ne
    cmp w4, #46
    b.ne .l265_31
    cbnz w13, .l265_31
    mov w13, #1
    b .l265_32
.l265_30:
    cmp w13, #0
    mov w4, wzr
    cset w5, ne
.l265_33:
    cbz w8, .l265_34
    sub w6, w4, #65
    add w7, w4, #32
    cmp w6, #26
    csel w4, w7, w4, lo
    sub w6, w4, #97
    cmp w6, #5
    b.hi .l265_34
    sub w6, w4, #87
.l265_35:
    orr w3, w6, w10
    cmp w3, #0
    csinc w4, wzr, w10, eq
    cmp w4, w18
    b.lt .l265_36
    eor w3, w5, #0x1
    add w10, w10, #1
    orr w11, w6, w11
    add w9, w9, w3
.l265_37:
    mov w3, #1
    b .l265_32
.l265_36:
    mul w2, w2, w14
    sub w9, w9, w13
    madd w12, w12, w14, w6
    cmp w2, w15
    b.ne .l265_38
    ldr w10, [sp, #5212]
    mov x3, x17
    cmp w10, #1
    mov x2, x10
    b.lt .l265_39
.l265_40:
    ldr w5, [x3]
    subs x2, x2, #1
    umaddl x5, w5, w15, x12
    lsr x12, x5, #32
    str w5, [x3], #4
    b.ne .l265_40
.l265_39:
    cbz x12, .l265_41
    add w2, w10, #1
    add x10, x16, w10, sxtw #2
    mov w3, #1
    str w2, [sp, #5212]
    mov w2, #1
    str w12, [x10, #4]
    mov w10, w4
    mov w12, wzr
    b .l265_32
.l265_31:
    sub w6, w4, #48
    cmp w6, #10
    b.hs .l265_33
    b .l265_35
.l265_38:
    mov w3, #1
    mov w10, w4
.l265_32:
    add x0, x0, #1
    b .l265_29
.l265_41:
    mov w2, #1
    mov w10, w4
    b .l265_37
.l265_34:
    cbz w3, .l265_17
    cmp w2, #1
    b.eq .l265_42
    ldr w13, [sp, #5212]
    mov w12, w12
    cmp w13, #1
    b.lt .l265_43
    add x15, sp, #1, lsl #12
    mov w14, w2
    mov x16, x13
    add x15, x15, #1116
    add x15, x15, #4
.l265_44:
    ldr w17, [x15]
    subs x16, x16, #1
    umaddl x17, w17, w14, x12
    lsr x12, x17, #32
    str w17, [x15], #4
    b.ne .l265_44
.l265_43:
    cbz x12, .l265_42
    add x14, sp, #1, lsl #12
    add w15, w13, #1
    add x14, x14, #1116
    str w15, [sp, #5212]
    add x13, x14, w13, sxtw #2
    str w12, [x13, #4]
.l265_42:
    cbz w11, .l265_45
    ldr w11, [sp, #5212]
    cmp w8, #0
    mov w12, #16
    mov w13, #10
    csel x13, x13, x12, eq
    cmp w11, #1
    b.lt .l265_46
    add x12, sp, #1, lsl #12
    mov x15, x11
    add x12, x12, #1116
    add x14, x12, #4
    mov w12, #1
.l265_47:
    ldr w16, [x14]
    subs x15, x15, #1
    umaddl x16, w13, w16, x12
    lsr x12, x16, #32
    str w16, [x14], #4
    b.ne .l265_47
    cbnz x12, .l265_48
    b .l265_49
.l265_46:
    mov w12, #1
.l265_48:
    add x13, sp, #1, lsl #12
    add w14, w11, #1
    add x13, x13, #1116
    str w14, [sp, #5212]
    add x11, x13, w11, sxtw #2
    str w12, [x11, #4]
.l265_49:
    sub w9, w9, #1
.l265_45:
    cmp x0, x1
    str x0, [x19, #32]
    b.hs .l265_50
    ldrb w11, [x0]
    b .l265_51
.l265_50:
    mov w11, wzr
.l265_51:
    sub w12, w11, #65
    add w13, w11, #32
    cmp w12, #26
    mov w12, #112
    csel w11, w13, w11, lo
    cmp w8, #0
    mov w13, #101
    csel w12, w13, w12, eq
    cmp w11, w12
    b.ne .l265_52
    add x12, x0, #1
    cmp x12, x1
    b.hs .l265_53
    ldrb w11, [x12]
    cmp w11, #45
    b.eq .l265_54
    cmp w11, #43
    b.ne .l265_53
.l265_54:
    cmp w11, #45
    add x12, x0, #2
    cset w11, eq
    b .l265_55
.l265_52:
    mov w11, wzr
    b .l265_56
.l265_53:
    mov w11, wzr
.l265_55:
    cmp x12, x1
    b.hs .l265_57
    ldrb w15, [x12]
    sub w14, w15, #58
    cmn w14, #10
    b.hs .l265_58
    mov w13, wzr
    b .l265_59
.l265_57:
    mov w13, wzr
    b .l265_60
.l265_21:
    cmp w10, #41
    b.eq .l265_16
    b .l265_17
.l265_25:
    mov w8, wzr
.l265_26:
    sub w9, w8, #65
    add w10, w8, #32
    cmp w9, #26
    csel w8, w10, w8, lo
    sub w9, w8, #97
    sub w8, w8, #87
    cmp w9, #6
    csinv w9, w8, wzr, lo
.l265_27:
    mov w8, #2
    mvn w10, w9
    bic w9, w8, w9, lsr #30
    lsr w8, w10, #31
    add x0, x0, x9
    b .l265_28
.l265_58:
    mvn x16, x12
    mov w18, #57600
    mov w13, wzr
    add x16, x16, x1
    mov w17, #10
    movk w18, #1525, lsl #16
.l265_61:
    madd w15, w13, w17, w15
    cmp w13, w18
    sub w15, w15, #48
    csel w13, w15, w13, lt
    cbz x16, .l265_62
    ldrb w15, [x12, #1]!
    sub x16, x16, #1
    sub w0, w15, #48
    cmp w0, #9
    b.ls .l265_61
.l265_59:
    cmn w14, #10
    mov x1, x12
    b.lo .l265_60
.l265_62:
    str x1, [x19, #32]
.l265_60:
    cmp w11, #0
    cneg w11, w13, ne
.l265_56:
    mov w12, #1
    ldr w13, [x20, #4]
    mov x21, x19
    str w12, [x19]
    ldr w12, [sp, #5212]
    str xzr, [x21, #12]!
    str w13, [x19, #8]
    stur xzr, [x19, #20]
    cbz w12, .l265_17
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
    b.le .l265_63
    adrp x8, __lasm_errno
    mov w9, #34
    mov w10, #2147483647
    str w9, [x8, :lo12:__lasm_errno]
    str w10, [x19, #8]
    b .l265_17
.l265_63:
    ldrsw x10, [x20, #4]
    mov w11, #21846
    movk w11, #21845, lsl #16
    smull x10, w10, w11
    lsr x11, x10, #63
    lsr x10, x10, #32
    add w10, w10, w11
    sub w10, w10, #20
    cmp w9, w10
    b.ge .l265_64
    adrp x8, __lasm_errno
    mov w9, #34
    str w9, [x8, :lo12:__lasm_errno]
    b .l265_17
.l265_64:
    cbnz w8, .l265_65
    cbz w22, .l265_65
    add x9, sp, #1, lsl #12
    cmp w22, #0
    add x8, sp, #8
    add x9, x9, #1116
    cneg w1, w22, mi
    csel x0, x9, x8, gt
    bl __lasm_fives
.l265_65:
    add x0, sp, #1, lsl #12
    add x1, sp, #8
    mov w2, w22
    add x0, x0, #1116
    mov x3, x20
    mov x4, x21
    bl __lasm_round
    str w0, [x19, #8]
    b .l265_17
    .section .rodata
.l265_3:
    .asciz "infinity"
.l265_11:
    .asciz "nan"
    .balign 4

strtof:
    sub sp, sp, #80
    stp x30, x21, [sp, #48]
    sub x21, x0, #1
    stp x20, x19, [sp, #64]
    mov x19, x1
    mov x20, x0
.l266_0:
    ldrb w0, [x21, #1]!
    bl isspace
    cbnz w0, .l266_0
    adrp x2, __lasm_formats
    add x2, x2, :lo12:__lasm_formats
    add x3, sp, #8
    mov x0, x21
    mov x1, #-1
    bl __lasm_read
    ldr w8, [sp, #8]
    cbz x19, .l266_1
    ldr x9, [sp, #40]
    cmp w8, #0
    csel x9, x20, x9, eq
    str x9, [x19]
.l266_1:
    cmp w8, #1
    b.gt .l266_2
    cbz w8, .l266_3
    cmp w8, #1
    b.ne .l266_4
    ldr w8, [sp, #16]
    mov w9, #2147483647
    cmp w8, w9
    b.eq .l266_5
    ldr w9, [sp, #20]
    add w8, w9, w8, lsl #23
    mov w9, #1056964608
    add w8, w8, w9
    b .l266_6
.l266_2:
    cmp w8, #2
    b.eq .l266_5
    cmp w8, #3
    b.ne .l266_4
    mov w8, #2143289344
    b .l266_6
.l266_5:
    mov w8, #2139095040
    b .l266_6
.l266_4:
    mov w8, wzr
.l266_6:
    ldr w9, [sp, #12]
    orr w8, w8, w9, lsl #31
    fmov s0, w8
.l266_7:
    ldp x20, x19, [sp, #64]
    ldp x30, x21, [sp, #48]
    add sp, sp, #80
    ret
.l266_3:
    movi d0, #0000000000000000
    b .l266_7

strtod:
    sub sp, sp, #80
    stp x30, x21, [sp, #48]
    sub x21, x0, #1
    stp x20, x19, [sp, #64]
    mov x19, x1
    mov x20, x0
.l267_0:
    ldrb w0, [x21, #1]!
    bl isspace
    cbnz w0, .l267_0
    adrp x2, __lasm_formats+12
    add x2, x2, :lo12:__lasm_formats+12
    add x3, sp, #8
    mov x0, x21
    mov x1, #-1
    bl __lasm_read
    ldr w8, [sp, #8]
    cbz x19, .l267_1
    ldr x9, [sp, #40]
    cmp w8, #0
    csel x9, x20, x9, eq
    str x9, [x19]
.l267_1:
    cmp w8, #1
    b.gt .l267_2
    cbz w8, .l267_3
    cmp w8, #1
    b.ne .l267_4
    ldr w8, [sp, #16]
    mov w9, #2147483647
    cmp w8, w9
    b.eq .l267_5
    ldur x9, [sp, #20]
    add w8, w8, #1022
    add x8, x9, x8, lsl #52
    b .l267_6
.l267_2:
    cmp w8, #2
    b.eq .l267_5
    cmp w8, #3
    b.ne .l267_4
    mov x8, #9221120237041090560
    b .l267_6
.l267_5:
    mov x8, #9218868437227405312
    b .l267_6
.l267_4:
    mov x8, xzr
.l267_6:
    ldr w9, [sp, #12]
    orr x8, x8, x9, lsl #63
    fmov d0, x8
.l267_7:
    ldp x20, x19, [sp, #64]
    ldp x30, x21, [sp, #48]
    add sp, sp, #80
    ret
.l267_3:
    movi d0, #0000000000000000
    b .l267_7

strtold:
    sub sp, sp, #96
    stp x30, x21, [sp, #64]
    sub x21, x0, #1
    stp x20, x19, [sp, #80]
    mov x19, x1
    mov x20, x0
.l268_0:
    ldrb w0, [x21, #1]!
    bl isspace
    cbnz w0, .l268_0
    adrp x2, __lasm_formats+24
    add x2, x2, :lo12:__lasm_formats+24
    add x3, sp, #8
    mov x0, x21
    mov x1, #-1
    bl __lasm_read
    ldr w8, [sp, #8]
    cbz x19, .l268_1
    ldr x9, [sp, #40]
    cmp w8, #0
    csel x9, x20, x9, eq
    str x9, [x19]
.l268_1:
    cbz w8, .l268_2
    cmp w8, #1
    stp xzr, xzr, [sp, #48]
    b.ne .l268_3
    ldr w9, [sp, #16]
    mov w10, #1073610752
    mov w11, #2147483647
    add w10, w10, w9, lsl #16
    cmp w9, w11
    mov w9, #2147418112
    csel w9, w9, w10, eq
    b.ne .l268_4
.l268_3:
    cmp w8, #3
    mov w8, #2147418112
    mov w9, #2147450880
    csel w8, w9, w8, eq
    b .l268_5
.l268_2:
    adrp x8, .l268_6
    ldr q0, [x8, :lo12:.l268_6]
    b .l268_7
.l268_4:
    add x10, sp, #8
    mov x8, xzr
    add x11, sp, #48
    add x10, x10, #12
.l268_8:
    ldr w12, [x10, x8]
    str w12, [x11, x8]
    add x8, x8, #4
    cmp x8, #12
    b.ne .l268_8
    ldr w8, [sp, #32]
    add w8, w8, w9
.l268_5:
    ldr w9, [sp, #12]
    orr w8, w8, w9, lsl #31
    str w8, [sp, #60]
    ldr q0, [sp, #48]
.l268_7:
    ldp x20, x19, [sp, #80]
    ldp x30, x21, [sp, #64]
    add sp, sp, #96
    ret
    .section .rodata
    .balign 16
.l268_6:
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
    cbz x1, .l270_0
    ldr x8, [x19, #40]
    cbz x8, .l270_1
    ldp x9, x10, [x19, #8]
    cmp x9, x10
    b.hs .l270_2
    ldr x8, [x19]
    ldrb w0, [x8, x9]
    b .l270_3
.l270_1:
    ldp x8, x9, [x19]
    ldrb w0, [x8, x9]
    cbnz w0, .l270_3
    b .l270_0
.l270_2:
    mov x0, x19
    blr x8
    tbnz w0, #31, .l270_0
.l270_3:
    sub w8, w0, #65
    add w9, w0, #32
    cmp w8, #26
    csel w8, w9, w0, lo
    cmp w8, #45
    b.eq .l270_4
    cmp w8, #43
    b.ne .l270_5
.l270_4:
    ldr x8, [x19, #8]
    subs x20, x20, #1
    add x8, x8, #1
    str x8, [x19, #8]
    b.eq .l270_0
    ldr x9, [x19, #40]
    cbz x9, .l270_6
    ldr x10, [x19, #16]
    cmp x8, x10
    b.hs .l270_7
    ldr x9, [x19]
    ldrb w0, [x9, x8]
    b .l270_8
.l270_6:
    ldr x9, [x19]
    ldrb w0, [x9, x8]
    cbnz w0, .l270_8
    b .l270_0
.l270_7:
    mov x0, x19
    blr x9
    tbnz w0, #31, .l270_0
.l270_8:
    sub w8, w0, #65
    add w9, w0, #32
    cmp w8, #26
    csel w8, w9, w0, lo
.l270_5:
    cmp w8, #48
    b.eq .l270_9
    cmp w8, #110
    b.eq .l270_10
    cmp w8, #105
    b.ne .l270_0
    mov x23, xzr
    sub x22, x20, #3
    mov w24, #105
    adrp x21, .l270_11
    add x21, x21, :lo12:.l270_11
.l270_12:
    cmp x20, x23
    b.ne .l270_13
    mov w0, wzr
    b .l270_14
.l270_13:
    ldr x8, [x19, #40]
    cbz x8, .l270_15
    ldp x9, x10, [x19, #8]
    cmp x9, x10
    b.hs .l270_16
    ldr x8, [x19]
    ldrb w0, [x8, x9]
    b .l270_14
.l270_15:
    ldp x8, x9, [x19]
    ldrb w0, [x8, x9]
    cbz w0, .l270_17
.l270_14:
    sub w8, w0, #65
    add w9, w0, #32
    cmp w8, #26
    csel w8, w9, w0, lo
.l270_18:
    cmp w8, w24
    b.ne .l270_19
    ldr x8, [x19, #8]
    add x9, x21, x23
    add x23, x23, #1
    ldrb w24, [x9, #1]
    cmp x23, #3
    add x8, x8, #1
    str x8, [x19, #8]
    b.ne .l270_12
    b .l270_20
.l270_16:
    mov x0, x19
    blr x8
    tbz w0, #31, .l270_14
.l270_17:
    mov w8, wzr
    b .l270_18
.l270_0:
    mov w21, wzr
    mov w22, #1
    mov w23, #101
.l270_21:
    mov w24, wzr
.l270_22:
    sub x20, x20, #1
    cmn x20, #1
    b.eq .l270_23
    ldr x8, [x19, #40]
    cbz x8, .l270_24
    ldp x9, x10, [x19, #8]
    cmp x9, x10
    b.hs .l270_25
    ldr x8, [x19]
    ldrb w0, [x8, x9]
    b .l270_26
.l270_23:
    mov w0, wzr
    b .l270_26
.l270_24:
    ldp x8, x9, [x19]
    ldrb w0, [x8, x9]
    cbz w0, .l270_27
.l270_26:
    sub w8, w0, #65
    add w9, w0, #32
    cmp w8, #26
    csel w8, w9, w0, lo
    sub w9, w8, #48
    cmp w9, #10
    b.lo .l270_28
    tbz w22, #0, .l270_29
    b .l270_30
.l270_25:
    mov x0, x19
    blr x8
    tbz w0, #31, .l270_26
.l270_27:
    mov w8, wzr
    tbnz w22, #0, .l270_30
.l270_29:
    sub w9, w8, #65
    add w10, w8, #32
    cmp w9, #26
    csel w9, w10, w8, lo
    sub w9, w9, #97
    cmp w9, #6
    b.hs .l270_30
.l270_28:
    mov w21, #1
    b .l270_31
.l270_30:
    cmp w8, #46
    b.ne .l270_32
    cbnz w24, .l270_32
    mov w24, #1
.l270_31:
    ldr x8, [x19, #8]
    add x8, x8, #1
    str x8, [x19, #8]
    b .l270_22
.l270_32:
    cbz w21, .l270_33
    cmp w8, w23
    b.ne .l270_33
    ldr x8, [x19, #8]
    add x8, x8, #1
    str x8, [x19, #8]
    cbz x20, .l270_34
    ldr x9, [x19, #40]
    cbz x9, .l270_35
    ldr x10, [x19, #16]
    cmp x8, x10
    b.hs .l270_36
    ldr x9, [x19]
    ldrb w0, [x9, x8]
    b .l270_37
.l270_35:
    ldr x9, [x19]
    ldrb w0, [x9, x8]
    cbnz w0, .l270_37
    b .l270_34
.l270_36:
    mov x0, x19
    blr x9
    tbnz w0, #31, .l270_34
.l270_37:
    sub w8, w0, #65
    add w9, w0, #32
    cmp w8, #26
    csel w8, w9, w0, lo
    cmp w8, #43
    b.eq .l270_38
    cmp w8, #45
    b.eq .l270_38
    b .l270_34
.l270_10:
    mov x22, xzr
    mov w23, wzr
    sub x21, x20, #3
    mov w25, #110
    adrp x24, .l270_39+1
    add x24, x24, :lo12:.l270_39+1
.l270_40:
    cmn x20, x22
    b.eq .l270_41
    ldr x8, [x19, #40]
    cbz x8, .l270_42
    ldp x9, x10, [x19, #8]
    cmp x9, x10
    b.hs .l270_43
    ldr x8, [x19]
    ldrb w0, [x8, x9]
    b .l270_44
.l270_41:
    mov w0, wzr
    b .l270_44
.l270_42:
    ldp x8, x9, [x19]
    ldrb w0, [x8, x9]
    cbz w0, .l270_45
.l270_44:
    sub w8, w0, #65
    add w9, w0, #32
    cmp w8, #26
    csel w8, w9, w0, lo
.l270_46:
    cmp w8, w25
    b.ne .l270_47
    ldrb w25, [x24], #1
    ldr x8, [x19, #8]
    sub x22, x22, #1
    cmp w25, #0
    add x8, x8, #1
    cset w23, eq
    cmn x22, #3
    str x8, [x19, #8]
    b.ne .l270_40
    b .l270_48
.l270_43:
    mov x0, x19
    blr x8
    tbz w0, #31, .l270_44
.l270_45:
    mov w8, wzr
    b .l270_46
.l270_9:
    ldr x8, [x19, #8]
    subs x21, x20, #1
    add x8, x8, #1
    str x8, [x19, #8]
    b.eq .l270_49
    ldr x9, [x19, #40]
    cbz x9, .l270_50
    ldr x10, [x19, #16]
    cmp x8, x10
    b.hs .l270_51
    ldr x9, [x19]
    ldrb w0, [x9, x8]
    b .l270_52
.l270_47:
    add x21, x20, x22
.l270_48:
    cmn x21, #1
.l270_53:
    cset w8, ne
    and w21, w23, w8
    b .l270_33
.l270_19:
    mov w21, wzr
    b .l270_33
.l270_20:
    cmp x20, #2
    mov w21, wzr
    b.eq .l270_33
    cmp x20, #3
    b.eq .l270_54
    ldr x9, [x19, #40]
    cbz x9, .l270_55
    ldr x10, [x19, #16]
    cmp x8, x10
    b.hs .l270_56
    ldr x9, [x19]
    ldrb w21, [x9, x8]
    b .l270_54
.l270_49:
    mov w0, wzr
    b .l270_52
.l270_50:
    ldr x9, [x19]
    ldrb w0, [x9, x8]
    cbnz w0, .l270_52
    b .l270_57
.l270_51:
    mov x0, x19
    blr x9
    tbnz w0, #31, .l270_57
.l270_52:
    sub w8, w0, #65
    add w9, w0, #32
    cmp w8, #26
    csel w8, w9, w0, lo
    cmp w8, #120
    b.ne .l270_57
    ldr x8, [x19, #8]
    mov w22, wzr
    mov w21, wzr
    sub x20, x20, #2
    mov w23, #112
    add x8, x8, #1
    str x8, [x19, #8]
    b .l270_21
.l270_57:
    mov w22, #1
    mov w23, #101
    mov x20, x21
    mov w21, #1
    b .l270_21
.l270_55:
    ldr x9, [x19]
    ldrb w21, [x9, x8]
    cbnz w21, .l270_54
    b .l270_58
.l270_56:
    mov x0, x19
    blr x9
    mov w21, w0
    tbnz w0, #31, .l270_58
.l270_54:
    sub w8, w21, #65
    add w9, w21, #32
    cmp w8, #26
    csel w8, w9, w21, lo
    cmp w8, #105
    b.ne .l270_58
    mov x21, xzr
    mov w23, wzr
    sub x20, x20, #8
    mov w25, #105
    adrp x24, .l270_59+1
    add x24, x24, :lo12:.l270_59+1
.l270_60:
    cmn x22, x21
    b.eq .l270_61
    ldr x8, [x19, #40]
    cbz x8, .l270_62
    ldp x9, x10, [x19, #8]
    cmp x9, x10
    b.hs .l270_63
    ldr x8, [x19]
    ldrb w0, [x8, x9]
    b .l270_64
.l270_61:
    mov w0, wzr
    b .l270_64
.l270_62:
    ldp x8, x9, [x19]
    ldrb w0, [x8, x9]
    cbz w0, .l270_65
.l270_64:
    sub w8, w0, #65
    add w9, w0, #32
    cmp w8, #26
    csel w8, w9, w0, lo
.l270_66:
    cmp w8, w25
    b.ne .l270_67
    ldrb w25, [x24], #1
    ldr x8, [x19, #8]
    sub x21, x21, #1
    cmp w25, #0
    add x8, x8, #1
    cset w23, eq
    cmn x21, #5
    str x8, [x19, #8]
    b.ne .l270_60
    b .l270_68
.l270_63:
    mov x0, x19
    blr x8
    tbz w0, #31, .l270_64
.l270_65:
    mov w8, wzr
    b .l270_66
.l270_58:
    mov w21, #1
    b .l270_33
.l270_67:
    add x20, x22, x21
.l270_68:
    cmn x20, #1
    b .l270_53
.l270_33:
    mov w0, w21
    ldp x20, x19, [sp, #48]
    ldp x22, x21, [sp, #32]
    ldp x24, x23, [sp, #16]
    ldp x30, x25, [sp], #64
    ret
.l270_38:
    ldr x8, [x19, #8]
    sub x20, x20, #1
    add x8, x8, #1
    str x8, [x19, #8]
.l270_34:
    cbz x20, .l270_69
    ldr x8, [x19, #40]
    cbz x8, .l270_70
    ldp x9, x10, [x19, #8]
    cmp x9, x10
    b.hs .l270_71
    ldr x8, [x19]
    ldrb w0, [x8, x9]
    b .l270_72
.l270_69:
    mov w0, wzr
    b .l270_72
.l270_70:
    ldp x8, x9, [x19]
    ldrb w0, [x8, x9]
    cbnz w0, .l270_72
    b .l270_33
.l270_71:
    mov x0, x19
    blr x8
    tbnz w0, #31, .l270_33
.l270_72:
    sub w8, w0, #65
    add w9, w0, #32
    cmp w8, #26
    csel w8, w9, w0, lo
    sub w8, w8, #48
    cmp w8, #9
    b.ls .l270_38
    b .l270_33
    .section .rodata
.l270_11:
    .asciz "inf"
.l270_39:
    .asciz "nan"
.l270_59:
    .asciz "inity"
    .balign 4

__lasm_scan:
    ldrb w8, [x1]
    cbz w8, .l271_0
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
.l271_1:
    mov w0, w8
    bl isspace
    cbz w0, .l271_2
.l271_3:
    ldr x8, [x21, #40]
    cbz x8, .l271_4
    ldp x9, x10, [x21, #8]
    cmp x9, x10
    b.hs .l271_5
    ldr x8, [x21]
    ldrb w0, [x8, x9]
    b .l271_6
.l271_4:
    ldp x8, x9, [x21]
    ldrb w8, [x8, x9]
    cmp w8, #0
    csinv w0, w8, wzr, ne
    b .l271_6
.l271_5:
    mov x0, x21
    blr x8
.l271_6:
    bl isspace
    cbz w0, .l271_7
    ldr x8, [x21, #8]
    add x8, x8, #1
    str x8, [x21, #8]
    b .l271_3
.l271_2:
    ldrb w8, [x22]
    cmp w8, #37
    b.ne .l271_8
    ldrb w12, [x22, #1]!
    cmp w12, #42
    cinc x10, x22, eq
    ldrb w9, [x10]
    sub w8, w9, #48
    cmp w8, #9
    b.hi .l271_9
    mov x23, xzr
    mov x8, x9
.l271_10:
    madd x8, x23, x20, x8
    ldrb w9, [x10, #1]!
    sub w11, w9, #48
    cmp w11, #10
    sub x23, x8, #48
    mov x8, x9
    b.lo .l271_10
    b .l271_11
.l271_8:
    ldr x9, [x21, #40]
    cbz x9, .l271_12
    ldp x10, x11, [x21, #8]
    cmp x10, x11
    b.hs .l271_13
    ldr x9, [x21]
    ldrb w0, [x9, x10]
    b .l271_14
.l271_9:
    mov x23, xzr
.l271_11:
    mov w8, wzr
    add x20, x10, #1
    add x26, x10, #2
    mov w25, #4
.l271_15:
    sub x10, x9, #106
    cmp x10, #16
    b.hi .l271_16
    lsl x11, x29, x10
    tst x11, x28
    b.eq .l271_17
.l271_18:
    mov w25, #8
.l271_19:
    ldrb w9, [x20], #1
    add x26, x26, #1
    b .l271_15
.l271_17:
    cmp x10, #2
    b.ne .l271_20
    add w8, w8, #1
    b .l271_18
.l271_20:
    cmp x10, #4
    b.eq .l271_21
.l271_16:
    cmp x9, #76
    b.eq .l271_22
    cmp x9, #104
    b.ne .l271_23
    cmp w25, #0
    cinc w9, w25, lt
    asr w25, w9, #1
    b .l271_19
.l271_22:
    mov w25, #16
    b .l271_19
.l271_21:
    cmp w12, #42
    sub x22, x20, #1
    b.eq .l271_24
    ldrsw x8, [x19, #24]
    mov w20, #10
    tbz w8, #31, .l271_25
    add w9, w8, #8
    cmn w8, #8
    str w9, [x19, #24]
    b.hi .l271_25
    ldr x9, [x19, #8]
    add x8, x9, x8
    b .l271_26
.l271_23:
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
    b.eq .l271_27
    cmp w19, #99
    b.eq .l271_27
    b .l271_28
.l271_29:
    ldr x8, [x21, #8]
    add x8, x8, #1
    str x8, [x21, #8]
.l271_28:
    ldr x8, [x21, #40]
    cbz x8, .l271_30
    ldp x9, x10, [x21, #8]
    cmp x9, x10
    b.hs .l271_31
    ldr x8, [x21]
    ldrb w0, [x8, x9]
    b .l271_32
.l271_30:
    ldp x8, x9, [x21]
    ldrb w8, [x8, x9]
    cmp w8, #0
    csinv w0, w8, wzr, ne
    b .l271_32
.l271_31:
    mov x0, x21
    blr x8
.l271_32:
    bl isspace
    cbnz w0, .l271_29
.l271_27:
    ldr x8, [x21, #40]
    cbz x8, .l271_33
    ldp x9, x10, [x21, #8]
    cmp x9, x10
    b.hs .l271_34
    ldr x8, [x21]
    ldrb w0, [x8, x9]
    b .l271_35
.l271_12:
    ldp x9, x10, [x21]
    ldrb w9, [x9, x10]
    cmp w9, #0
    csinv w0, w9, wzr, ne
    b .l271_14
.l271_13:
    mov x0, x21
    blr x9
    ldrb w8, [x22]
.l271_14:
    cmp w0, w8
    b.ne .l271_36
    ldr x8, [x21, #8]
    add x8, x8, #1
    str x8, [x21, #8]
    b .l271_7
.l271_25:
    ldr x8, [x19]
    add x9, x8, #8
    str x9, [x19]
.l271_26:
    ldr w9, [x21, #48]
    ldr x8, [x8]
    ldr x10, [x21, #8]
    cbz w9, .l271_37
    cbz x10, .l271_37
    ldr x11, [x21]
    mov x9, x10
.l271_38:
    ldrb w12, [x11], #1
    and w12, w12, #0xc0
    cmp w12, #128
    cset w12, eq
    subs x10, x10, #1
    sub x9, x9, x12
    b.ne .l271_38
    b .l271_39
.l271_33:
    ldp x8, x9, [x21]
    ldrb w0, [x8, x9]
    cbnz w0, .l271_35
    b .l271_40
.l271_34:
    mov x0, x21
    blr x8
    tbnz w0, #31, .l271_40
.l271_35:
    cmp w19, #37
    sub x22, x20, #1
    b.ne .l271_41
    cmp w0, #37
    b.ne .l271_42
    ldr x8, [x21, #8]
    ldr w24, [sp, #44]
    ldr x19, [sp, #32]
    add x8, x8, #1
    str x8, [x21, #8]
.l271_24:
    mov w20, #10
    b .l271_7
.l271_41:
    cmp w19, #99
    mov w8, #2147483647
    csinc x8, x8, xzr, ne
    cmp x23, #0
    csel x23, x8, x23, eq
    cmp w27, #24
    b.hi .l271_43
    lsl w8, w29, w27
    mov w9, #257
    movk w9, #256, lsl #16
    tst w8, w9
    b.eq .l271_43
    ldr w8, [sp, #28]
    cmp w8, #42
    b.ne .l271_44
    mov x24, xzr
    b .l271_45
.l271_37:
    mov x9, x10
.l271_39:
    cmp w25, #8
    mov w10, #8
    csel w10, w25, w10, lt
    cmp w10, #2
    b.eq .l271_46
    cmp w10, #4
    b.eq .l271_47
    cmp w10, #8
    b.ne .l271_48
    str x9, [x8]
    b .l271_7
.l271_44:
    ldr x10, [sp, #32]
    ldrsw x8, [x10, #24]
    tbz w8, #31, .l271_49
    add w9, w8, #8
    cmn w8, #8
    str w9, [x10, #24]
    b.hi .l271_49
    ldr x9, [x10, #8]
    add x8, x9, x8
    b .l271_50
.l271_49:
    ldr x8, [x10]
    add x9, x8, #8
    str x9, [x10]
.l271_50:
    ldr x24, [x8]
.l271_45:
    cmp w19, #91
    b.ne .l271_51
    mov x8, x20
    ldrb w9, [x8], #1
    cmp w9, #94
    mov x9, x26
    csel x8, x20, x8, ne
    ldrb w10, [x8]
    cset w8, eq
.l271_52:
    cbz w10, .l271_42
    ldrb w10, [x9, x8]
    add x9, x9, #1
    cmp w10, #93
    b.ne .l271_52
    add x8, x9, x8
    sub x22, x8, #1
.l271_51:
    mov w27, #1
    str xzr, [sp, #56]
    str w19, [sp, #52]
.l271_53:
    ldr x8, [x21, #40]
    cbz x8, .l271_54
    ldp x9, x10, [x21, #8]
    cmp x9, x10
    b.hs .l271_55
    ldr x8, [x21]
    ldrb w25, [x8, x9]
    b .l271_56
.l271_54:
    ldp x8, x9, [x21]
    ldrb w8, [x8, x9]
    cmp w8, #0
    csinv w25, w8, wzr, ne
    b .l271_56
.l271_55:
    mov x0, x21
    blr x8
    mov w25, w0
.l271_56:
    ldr w8, [x21, #48]
    cbz w8, .l271_57
    tbnz w25, #31, .l271_57
    and w8, w25, #0xc0
    cmp w8, #128
    b.ne .l271_58
    mov x19, x23
    mov x23, xzr
    cbnz x24, .l271_59
    b .l271_60
.l271_57:
    tbnz w25, #31, .l271_61
.l271_58:
    cbz x23, .l271_61
    cmp w19, #115
    b.ne .l271_62
    mov w0, w25
    bl isspace
    cbz w0, .l271_63
    b .l271_61
.l271_62:
    cmp w19, #91
    b.ne .l271_63
    mov x9, x20
    ldrb w8, [x9], #1
    cmp w8, #94
    csel x9, x20, x9, ne
    cset w10, eq
    cmp x9, x22
    b.hs .l271_64
.l271_65:
    add x12, x20, x10
    add x11, x26, x10
    ldrb w13, [x12]
    cmp w13, #45
    ccmp x12, x9, #0, eq
    ccmp x11, x22, #2, hi
    b.lo .l271_66
    cmp w25, w13
    b.eq .l271_67
.l271_68:
    add x10, x10, #1
    add x11, x20, x10
    cmp x11, x22
    b.lo .l271_65
    b .l271_64
.l271_66:
    ldurb w12, [x12, #-1]
    cmp w25, w12
    b.lt .l271_68
    ldrb w11, [x11]
    cmp w25, w11
    b.hi .l271_68
.l271_67:
    cmp w8, #94
    b.ne .l271_63
    b .l271_61
.l271_64:
    cmp w8, #94
    b.ne .l271_61
.l271_63:
    mov x19, x23
    mov x23, #-1
    cbz x24, .l271_60
.l271_59:
    ldr w8, [sp, #48]
    cbz w8, .l271_69
    add x1, sp, #96
    add x3, sp, #56
    mov x0, x24
    mov w2, #1
    strb w25, [sp, #96]
    bl mbrtowc
    cmn x0, #1
    b.eq .l271_70
    lsr x8, x0, #61
    mvn w8, w8
    and x8, x8, #0x4
    add x24, x24, x8
    b .l271_60
.l271_69:
    strb w25, [x24], #1
.l271_60:
    ldr x8, [x21, #8]
    add x23, x23, x19
    ldr w19, [sp, #52]
    mov w27, wzr
    add x8, x8, #1
    str x8, [x21, #8]
    b .l271_53
.l271_61:
    tbz w27, #0, .l271_71
    ldr w24, [sp, #44]
    mov w9, #1
    mov w0, w24
    b .l271_72
.l271_47:
    str w9, [x8]
    b .l271_7
.l271_46:
    strh w9, [x8]
    b .l271_7
.l271_48:
    strb w9, [x8]
    b .l271_7
.l271_43:
    sub w8, w19, #65
    cmp w8, #26
    csel w27, w24, w19, lo
    sub w8, w27, #97
    cmp w8, #23
    b.hi .l271_42
    lsl w8, w29, w8
    mov w9, #49418
    ldr w24, [sp, #44]
    movk w9, #144, lsl #16
    tst w8, w9
    b.eq .l271_73
    cmp w25, #8
    mov w8, #8
    mov w9, #105
    csel w19, w25, w8, lt
    cmp w27, #100
    ldr x8, [x21, #40]
    ccmp w27, w9, #4, ne
    mov w20, #10
    cset w24, eq
    cbz x8, .l271_74
    ldp x9, x10, [x21, #8]
    cmp x9, x10
    b.hs .l271_75
    ldr x8, [x21]
    ldrb w0, [x8, x9]
    b .l271_76
.l271_71:
    cmp w19, #99
    ldr x19, [sp, #32]
    ldr w8, [sp, #28]
    mov w20, #10
    b.eq .l271_77
    cbz x24, .l271_77
    ldr w9, [sp, #48]
    cbz w9, .l271_78
    str wzr, [x24]
    b .l271_77
.l271_70:
    ldr w24, [sp, #44]
    mov w9, #1
    cmp w24, #0
    csinv w0, w24, wzr, ne
    b .l271_72
.l271_73:
    mov x1, x23
    mov w9, #113
    ldr w23, [sp, #28]
    tst w8, w9
    mov w20, #10
    b.eq .l271_79
    ldr x19, [x21, #8]
    mov x0, x21
    bl __lasm_float_text
    cbz w0, .l271_79
    cmp w23, #42
    b.ne .l271_80
    ldr x19, [sp, #32]
    b .l271_7
.l271_74:
    ldp x8, x9, [x21]
    ldrb w0, [x8, x9]
    cbz w0, .l271_81
.l271_76:
    sub w8, w0, #65
    add w9, w0, #32
    cmp w8, #26
    csel w26, w9, w0, lo
    b .l271_82
.l271_75:
    mov x0, x21
    blr x8
    tbz w0, #31, .l271_76
.l271_81:
    mov w26, wzr
.l271_82:
    cmp w27, #105
    b.ne .l271_83
    mov w25, wzr
    b .l271_84
.l271_83:
    cmp w27, #111
    b.ne .l271_85
    mov w25, #8
    b .l271_84
.l271_80:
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
    tbz w8, #31, .l271_86
    add w9, w8, #8
    cmn w8, #8
    str w9, [x19, #24]
    b.hi .l271_86
    ldr x9, [x19, #8]
    add x8, x9, x8
    b .l271_87
.l271_78:
    strb wzr, [x24]
.l271_77:
    ldr w24, [sp, #44]
    cmp w8, #42
    ldr w0, [sp, #8]
    mov w9, #4
    cinc w24, w24, ne
    b .l271_88
.l271_85:
    and w8, w27, #0xfffffff7
    cmp w8, #112
    b.ne .l271_89
    mov w25, #16
    b .l271_84
.l271_86:
    ldr x8, [x19]
    add x9, x8, #8
    str x9, [x19]
.l271_87:
    ldr x8, [x8]
    ldr x13, [sp, #16]
    cmp w25, #16
    add x14, sp, #96
    b.ne .l271_90
    ldr w9, [sp, #56]
    stp xzr, xzr, [sp, #96]
    cmp w9, #1
    b.ne .l271_91
    ldr w10, [sp, #64]
    mov w11, #1073610752
    add w12, w11, w10, lsl #16
    mov w11, #2147483647
    cmp w10, w11
    mov w11, #2147418112
    csel w10, w11, w12, eq
    b.eq .l271_92
    mov x9, xzr
.l271_93:
    ldr w11, [x13, x9]
    str w11, [x14, x9]
    add x9, x9, #4
    cmp x9, #12
    b.ne .l271_93
    ldr w9, [sp, #80]
    add w9, w9, w10
    b .l271_94
.l271_90:
    ldr w9, [sp, #56]
    ldr w10, [sp, #48]
    cbz w10, .l271_95
    cmp w9, #3
    b.eq .l271_96
    cmp w9, #2
    b.eq .l271_97
    cmp w9, #1
    b.ne .l271_98
    ldr w9, [sp, #64]
    mov w10, #2147483647
    cmp w9, w10
    b.ne .l271_99
.l271_97:
    mov x9, #9218868437227405312
    b .l271_100
.l271_89:
    cmp w27, #98
    mov w8, #2
    csel w25, w8, w20, eq
.l271_84:
    cmp w26, #45
    str w19, [sp]
    stp w24, w26, [sp, #48]
    b.eq .l271_101
    ldr x8, [x21, #40]
    cbz x8, .l271_102
    ldp x9, x10, [x21, #8]
    cmp x9, x10
    b.hs .l271_103
    ldr x8, [x21]
    ldrb w0, [x8, x9]
    b .l271_104
.l271_102:
    ldp x8, x9, [x21]
    ldrb w0, [x8, x9]
    cbnz w0, .l271_104
    b .l271_105
.l271_103:
    mov x0, x21
    blr x8
    tbnz w0, #31, .l271_105
.l271_104:
    sub w8, w0, #65
    add w9, w0, #32
    cmp w8, #26
    csel w8, w9, w0, lo
    cmp w8, #43
    b.ne .l271_105
.l271_101:
    ldr x8, [x21, #8]
    subs x23, x23, #1
    add x8, x8, #1
    str x8, [x21, #8]
    b.eq .l271_106
.l271_105:
    ldr x8, [x21, #40]
    cbz x8, .l271_107
    ldp x9, x10, [x21, #8]
    cmp x9, x10
    b.hs .l271_108
    ldr x8, [x21]
    ldrb w0, [x8, x9]
    b .l271_109
.l271_107:
    ldp x8, x9, [x21]
    ldrb w0, [x8, x9]
    cbnz w0, .l271_109
    b .l271_110
.l271_106:
    mov w0, wzr
    b .l271_109
.l271_108:
    mov x0, x21
    blr x8
    tbnz w0, #31, .l271_110
.l271_109:
    sub w8, w0, #65
    add w9, w0, #32
    cmp w8, #26
    csel w8, w9, w0, lo
    cmp w8, #48
    b.ne .l271_110
    ldr x8, [x21, #8]
    subs x26, x23, #1
    add x8, x8, #1
    str x8, [x21, #8]
    b.eq .l271_111
    ldr x9, [x21, #40]
    cbz x9, .l271_112
    ldr x10, [x21, #16]
    cmp x8, x10
    b.hs .l271_113
    ldr x9, [x21]
    ldrb w0, [x9, x8]
    b .l271_114
.l271_110:
    cmp w25, #0
    mov w19, wzr
    mov x26, x23
    csel w25, w20, w25, eq
    b .l271_115
.l271_111:
    mov w0, wzr
    b .l271_114
.l271_112:
    ldr x9, [x21]
    ldrb w0, [x9, x8]
    cbnz w0, .l271_114
    b .l271_116
.l271_113:
    mov x0, x21
    blr x9
    tbnz w0, #31, .l271_116
.l271_114:
    sub w8, w0, #65
    add w9, w0, #32
    cmp w8, #26
    csel w8, w9, w0, lo
    tst w25, w20
    b.ne .l271_117
    cmp w8, #120
    b.ne .l271_117
    ldr x8, [x21, #8]
    sub x26, x23, #2
    mov w25, #16
    b .l271_118
.l271_117:
    cmp w25, #7
    b.hi .l271_116
    ldr w9, [sp, #12]
    cbz w9, .l271_116
    cmp w8, #98
    b.ne .l271_116
    ldr x8, [x21, #8]
    sub x26, x23, #2
    mov w25, #2
.l271_118:
    mov w19, #1
    add x8, x8, #1
    str x8, [x21, #8]
    b .l271_115
.l271_116:
    cmp w25, #0
    mov w8, #8
    mov w19, #1
    csel w25, w8, w25, eq
.l271_115:
    cmp w27, #105
    str w27, [sp, #4]
    b.eq .l271_119
    cmp w27, #100
    b.ne .l271_120
.l271_119:
    ldr w8, [sp, #52]
    cmp w8, #45
    mov x8, #-9223372036854775808
    cinv x20, x8, ne
    b .l271_121
.l271_120:
    mov x20, #-1
.l271_121:
    mov x23, xzr
    mov w27, wzr
    mov w24, w25
    cbz x26, .l271_122
.l271_123:
    ldr x8, [x21, #40]
    cbz x8, .l271_124
    ldp x9, x10, [x21, #8]
    cmp x9, x10
    b.hs .l271_125
    ldr x8, [x21]
    ldrb w0, [x8, x9]
    b .l271_126
.l271_124:
    ldp x8, x9, [x21]
    ldrb w0, [x8, x9]
    cbnz w0, .l271_126
    b .l271_127
.l271_125:
    mov x0, x21
    blr x8
    tbz w0, #31, .l271_126
.l271_127:
    mov w9, wzr
    b .l271_128
.l271_126:
    sub w8, w0, #65
    add w9, w0, #32
    cmp w8, #26
    csel w9, w9, w0, lo
    sub w8, w9, #48
    cmp w8, #10
    b.lo .l271_129
.l271_128:
    sub w8, w9, #65
    add w10, w9, #32
    cmp w8, #26
    csel w8, w10, w9, lo
    sub w9, w8, #97
    cmp w9, #5
    b.hi .l271_130
    sub w8, w8, #87
.l271_129:
    cmp w8, w25
    b.hs .l271_130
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
    cbnz x26, .l271_123
.l271_122:
    mov w0, wzr
    b .l271_126
.l271_130:
    cbz w27, .l271_131
    adrp x8, __lasm_errno
    mov w9, #34
    mov x23, x20
    str w9, [x8, :lo12:__lasm_errno]
.l271_131:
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
    cbz w19, .l271_72
    ldr w10, [sp, #28]
    mov w20, #10
    cmp w10, #42
    b.eq .l271_132
    ldr x19, [sp, #32]
    ldrsw x9, [x19, #24]
    tbz w9, #31, .l271_133
    add w10, w9, #8
    cmn w9, #8
    str w10, [x19, #24]
    b.hi .l271_133
    ldr x10, [x19, #8]
    add x9, x10, x9
    b .l271_134
.l271_72:
    ldr x19, [sp, #32]
    mov w20, #10
.l271_88:
    cmp w9, #4
    str w0, [sp, #8]
    b.ne .l271_135
.l271_7:
    ldrb w8, [x22, #1]!
    mov w0, w24
    cbnz w8, .l271_1
    b .l271_135
.l271_133:
    ldr x9, [x19]
    add x10, x9, #8
    str x10, [x19]
.l271_134:
    ldp w11, w10, [sp]
    ldr x9, [x9]
    cmp w10, #112
    mov w10, #8
    csel w10, w10, w11, eq
    cmp w10, #2
    b.eq .l271_136
    cmp w10, #4
    b.eq .l271_137
    cmp w10, #8
    b.ne .l271_138
    str x8, [x9]
    b .l271_139
.l271_132:
    ldr x19, [sp, #32]
    b .l271_88
.l271_137:
    str w8, [x9]
    b .l271_139
.l271_136:
    strh w8, [x9]
    b .l271_139
.l271_138:
    strb w8, [x9]
    b .l271_139
.l271_91:
    cmp w9, #0
    mov w10, #2147418112
    csel w11, wzr, w10, eq
.l271_92:
    orr w10, w11, #0x8000
    cmp w9, #3
    csel w9, w10, w11, eq
.l271_94:
    ldr w10, [sp, #60]
    orr w9, w9, w10, lsl #31
    str w9, [sp, #108]
    ldr q0, [sp, #96]
    str q0, [x8]
    b .l271_139
.l271_95:
    cmp w9, #3
    b.eq .l271_140
    cmp w9, #2
    b.eq .l271_141
    cmp w9, #1
    b.ne .l271_142
    ldr w9, [sp, #64]
    mov w10, #2147483647
    cmp w9, w10
    b.ne .l271_143
.l271_141:
    mov w9, #2139095040
    b .l271_144
.l271_96:
    mov x9, #9221120237041090560
    b .l271_100
.l271_98:
    mov x9, xzr
    b .l271_100
.l271_140:
    mov w9, #2143289344
    b .l271_144
.l271_142:
    mov w9, wzr
    b .l271_144
.l271_99:
    ldur x10, [sp, #68]
    add w9, w9, #1022
    add x9, x10, x9, lsl #52
.l271_100:
    ldr w10, [sp, #60]
    orr x9, x9, x10, lsl #63
    str x9, [x8]
    b .l271_139
.l271_143:
    ldr w10, [sp, #68]
    add w9, w10, w9, lsl #23
    mov w10, #1056964608
    add w9, w9, w10
.l271_144:
    ldr w10, [sp, #60]
    orr w9, w9, w10, lsl #31
    str w9, [x8]
.l271_139:
    add w24, w24, #1
    b .l271_7
.l271_0:
    mov w0, wzr
    ret
.l271_42:
    ldr w0, [sp, #44]
    b .l271_135
.l271_36:
    cmp w24, #0
    mov w8, #-1
    ccmp w0, w8, #0, eq
    csinv w0, w24, wzr, gt
    b .l271_135
.l271_40:
    ldr w8, [sp, #44]
    cmp w8, #0
    csinv w0, w8, wzr, ne
.l271_135:
    ldp x20, x19, [sp, #192]
    ldp x22, x21, [sp, #176]
    ldp x24, x23, [sp, #160]
    ldp x26, x25, [sp, #144]
    ldp x28, x27, [sp, #128]
    ldp x29, x30, [sp, #112]
    add sp, sp, #208
    ret
.l271_79:
    mov w0, w24
    b .l271_135

__lasm_more:
    stp x30, x21, [sp, #-32]!
    stp x20, x19, [sp, #16]
    mov x20, x0
    ldr x0, [x0, #32]
    bl fgetc
    mov w19, w0
    tbnz w0, #31, .l272_0
    ldp x8, x9, [x20, #16]
    ldr x0, [x20]
    cmp x8, x9
    b.ne .l272_1
    lsl x9, x8, #1
    cmp x8, #0
    mov w8, #256
    csel x21, x8, x9, eq
    mov x1, x21
    bl realloc
    cbz x0, .l272_2
    ldr x8, [x20, #16]
    str x0, [x20]
    str x21, [x20, #24]
.l272_1:
    add x9, x8, #1
    str x9, [x20, #16]
    strb w19, [x0, x8]
.l272_0:
    mov w0, w19
    ldp x20, x19, [sp, #16]
    ldp x30, x21, [sp], #32
    ret
.l272_2:
    ldr x1, [x20, #32]
    mov w0, w19
    bl ungetc
    mov w19, #-1
    b .l272_0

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
    b.hs .l273_0
    ldr x9, [sp, #8]
    mov x1, x19
    ldrb w0, [x9, x8]
    bl ungetc
.l273_0:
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
    cbz x22, .l292_0
    sub x1, x29, #72
    mov x0, xzr
    mov x2, #-1
    mov x3, xzr
    mov x4, xzr
    stur x22, [x29, #-72]
    bl wcsnrtombs
    mov x24, x0
    b .l292_1
.l292_0:
    mov x24, xzr
.l292_1:
    mov w23, #-1
    tbnz x25, #63, .l292_2
    tbnz x24, #63, .l292_2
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
    cbz x22, .l292_3
    add x1, x24, #1
    mov x0, xzr
    bl realloc
    cbz x0, .l292_4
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
    b .l292_5
.l292_3:
    mov x0, x21
    mov x1, x23
    mov x2, x20
    mov w3, w19
    mov w4, #1
    bl __lasm_scan_file
    mov w23, w0
    b .l292_5
.l292_4:
    mov w23, #-1
.l292_5:
    mov sp, x26
.l292_2:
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
    adrp x9, .l312_0
    add x9, x9, :lo12:.l312_0
    csinc x11, x2, xzr, ne
    csel x12, x9, x1, eq
    csel x9, xzr, x0, eq
    cbz x11, .l312_1
    ldr w10, [x8, #4]
    cbz w10, .l312_2
    ldr w15, [x8]
    mov x16, xzr
.l312_3:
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
.l312_4:
    cbz x11, .l312_5
    ldrb w17, [x12]
    and w18, w17, #0xc0
    cmp w18, #128
    b.ne .l312_6
    ubfiz w18, w15, #6, #24
    and w1, w15, #0xff000000
    cmp w10, w15, lsr #24
    orr w18, w18, w1
    bfxil w18, w17, #0, #6
    and w17, w18, #0xffffff
    b.ne .l312_7
    and w1, w10, #0xff
    lsl w15, w17, w14
    cmp w1, #3
    b.eq .l312_8
    cmp w1, #2
    b.ne .l312_7
    cmp w15, #2048
    b.lo .l312_6
    and w15, w15, #0xfffff800
    cmp w15, w16
    b.ne .l312_7
    b .l312_6
.l312_8:
    sub w15, w15, #272, lsl #12
    cmn w15, #256, lsl #12
    b.lo .l312_6
.l312_7:
    sub w10, w10, #1
    sub w14, w14, #6
    sub x11, x11, #1
    add x12, x12, #1
    mov w15, w18
    cbnz w10, .l312_4
    str xzr, [x8]
    cbz x9, .l312_9
    str w17, [x9]
    ret
.l312_1:
    mov x0, #-2
.l312_9:
    ret
.l312_2:
    ldrsb w10, [x12]
    and w13, w10, #0xff
    tbnz w10, #31, .l312_10
    cbz x9, .l312_11
    str w13, [x9]
.l312_11:
    cmp w13, #0
    cset w0, ne
    ret
.l312_5:
    mov x0, #-2
    stp w15, w13, [x8]
    ret
.l312_10:
    cmp w13, #194
    b.hs .l312_12
.l312_6:
    str xzr, [x8]
    adrp x8, __lasm_errno
    mov w9, #84
    mov x0, #-1
    str w9, [x8, :lo12:__lasm_errno]
    ret
.l312_12:
    cmp w13, #224
    b.hs .l312_13
    mov w10, #1
    b .l312_14
.l312_13:
    cmp w13, #240
    b.hs .l312_15
    mov w10, #2
    b .l312_14
.l312_15:
    cmp w13, #244
    b.hi .l312_6
    mov w10, #3
.l312_14:
    mov w14, #63
    mov w16, #1
    lsr w14, w14, w10
    and w13, w14, w13
    orr w15, w13, w10, lsl #24
    b .l312_3
    .section .rodata
.l312_0:
    .zero 1
    .balign 4

wcrtomb:
    cbz x0, .l313_0
    cmp w1, #127
    b.hi .l313_1
    strb w1, [x0]
.l313_0:
    mov w8, #1
.l313_2:
    mov x0, x8
    ret
.l313_1:
    lsr w8, w1, #16
    cmp w8, #16
    b.hi .l313_3
    and w8, w1, #0x1ff800
    mov w9, #55296
    cmp w8, w9
    b.eq .l313_3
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
.l313_4:
    lsr w11, w1, w10
    mov w12, #128
    subs x9, x9, #1
    sub w10, w10, #6
    bfxil w12, w11, #0, #6
    strb w12, [x0], #1
    b.ne .l313_4
    b .l313_2
.l313_3:
    adrp x8, __lasm_errno
    mov w9, #84
    str w9, [x8, :lo12:__lasm_errno]
    mov x8, #-1
    b .l313_2

mbrlen:
    mov x3, x2
    mov x2, x1
    mov x1, x0
    mov x0, xzr
    b mbrtowc

mbsinit:
    cbz x0, .l315_0
    ldr w8, [x0, #4]
    cmp w8, #0
    cset w0, eq
    ret
.l315_0:
    mov w0, #1
    ret

__ctype_get_mb_cur_max:
    mov w0, #4
    ret

mbtowc:
    stp x30, xzr, [sp, #-16]!
    cbz x1, .l317_0
    add x3, sp, #8
    bl mbrtowc
    cmp x0, #0
    csinv x0, x0, xzr, ge
    b .l317_1
.l317_0:
    mov w0, wzr
.l317_1:
    ldr x30, [sp], #16
    ret

mblen:
    stp x30, xzr, [sp, #-16]!
    cbz x0, .l318_0
    mov x2, x1
    mov x1, x0
    add x3, sp, #8
    mov x0, xzr
    bl mbrtowc
    cmp x0, #0
    csinv x0, x0, xzr, ge
.l318_0:
    ldr x30, [sp], #16
    ret

wctomb:
    cbz x0, .l319_0
    str x30, [sp, #-16]!
    bl wcrtomb
    ldr x30, [sp], #16
.l319_0:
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
    b.ne .l320_0
    cmp x21, x25
    b.hs .l320_0
    mov x23, x4
    mov x24, x3
    mov x20, xzr
.l320_1:
    sub x2, x25, x21
    add x0, sp, #12
    mov x1, x21
    mov x3, x23
    bl mbrtowc
    cmn x0, #2
    b.eq .l320_2
    tbnz x0, #63, .l320_3
    cbz x22, .l320_4
    ldr w8, [sp, #12]
    str w8, [x22, x20, lsl #2]
    cbnz x0, .l320_5
    b .l320_6
.l320_4:
    cbz x0, .l320_7
.l320_5:
    add x20, x20, #1
    add x21, x21, x0
    cmp x20, x24
    ccmp x22, #0, #4, hs
    b.ne .l320_0
    cmp x21, x25
    b.lo .l320_1
    b .l320_0
.l320_2:
    mov x21, x25
.l320_0:
    cbz x22, .l320_7
.l320_8:
    str x21, [x19]
.l320_7:
    mov x0, x20
    ldp x20, x19, [sp, #64]
    ldp x22, x21, [sp, #48]
    ldp x24, x23, [sp, #32]
    ldp x30, x25, [sp, #16]
    add sp, sp, #80
    ret
.l320_3:
    mov x20, #-1
    cbnz x22, .l320_8
    b .l320_7
.l320_6:
    mov x21, xzr
    b .l320_8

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
    cbz x2, .l323_0
    mov x22, x3
    mov x23, x2
    mov x20, xzr
    add x25, sp, #12
.l323_1:
    ldr w1, [x24]
    add x0, sp, #12
    bl wcrtomb
    tbnz x0, #63, .l323_2
    add x8, x0, x20
    cbz x21, .l323_3
    cmp x8, x22
    b.hi .l323_4
.l323_3:
    cbz x21, .l323_5
    cbz x0, .l323_5
    mov x9, xzr
    add x10, x21, x20
.l323_6:
    ldrb w11, [x25, x9]
    strb w11, [x10, x9]
    add x9, x9, #1
    cmp x9, x0
    b.lt .l323_6
.l323_5:
    ldr w9, [x24]
    cbz w9, .l323_7
    sub x23, x23, #1
    add x24, x24, #4
    mov x20, x8
    cbnz x23, .l323_1
    b .l323_8
.l323_0:
    mov x8, xzr
.l323_8:
    mov x20, x8
    cbnz x21, .l323_4
    b .l323_9
.l323_2:
    mov x20, #-1
    cbnz x21, .l323_4
    b .l323_9
.l323_7:
    cbz x21, .l323_9
    mov x24, xzr
.l323_4:
    str x24, [x19]
.l323_9:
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
.l330_0:
    ldr w9, [x0, x8, lsl #2]
    add x8, x8, #1
    cbnz w9, .l330_0
    sub x0, x8, #1
    ret

wcsnlen:
    cbz x1, .l331_0
    mov x8, x0
    mov x0, xzr
.l331_1:
    ldr w9, [x8, x0, lsl #2]
    cbz w9, .l331_2
    add x0, x0, #1
    cmp x1, x0
    b.ne .l331_1
    mov x0, x1
.l331_2:
    ret
.l331_0:
    mov x0, xzr
    ret

wmemcpy:
    lsl x2, x2, #2
    b memcpy

wmemmove:
    lsl x2, x2, #2
    b memmove

wmemset:
    cbz x2, .l334_0
    mov x8, x0
.l334_1:
    subs x2, x2, #1
    str w1, [x8], #4
    b.ne .l334_1
.l334_0:
    ret

wmemchr:
    cbz x2, .l335_0
.l335_1:
    ldr w8, [x0]
    cmp w8, w1
    b.eq .l335_2
    subs x2, x2, #1
    add x0, x0, #4
    b.ne .l335_1
.l335_0:
    mov x0, xzr
.l335_2:
    ret

wmemcmp:
    cbz x2, .l336_0
.l336_1:
    ldr w8, [x0]
    ldr w9, [x1]
    cmp w8, w9
    b.ne .l336_2
    subs x2, x2, #1
    add x0, x0, #4
    add x1, x1, #4
    b.ne .l336_1
.l336_0:
    mov w0, wzr
    ret
.l336_2:
    mov w8, #-1
    cneg w0, w8, hs
    ret

wcpcpy:
    ldr w8, [x1]
    str w8, [x0]
    cbz w8, .l337_0
    add x8, x1, #4
.l337_1:
    ldr w9, [x8], #4
    str w9, [x0, #4]!
    cbnz w9, .l337_1
.l337_0:
    ret

wcscpy:
    ldr w8, [x1]
    str w8, [x0]
    cbz w8, .l338_0
    add x8, x1, #4
    add x9, x0, #4
.l338_1:
    ldr w10, [x8], #4
    str w10, [x9], #4
    cbnz w10, .l338_1
.l338_0:
    ret

wcsncpy:
    mov x8, xzr
    cbz x2, .l339_0
.l339_1:
    ldr w9, [x1, x8, lsl #2]
    cbz w9, .l339_0
    str w9, [x0, x8, lsl #2]
    add x8, x8, #1
    cmp x2, x8
    b.ne .l339_1
    b .l339_2
.l339_0:
    subs x9, x2, x8
    b.ls .l339_2
    add x8, x0, x8, lsl #2
.l339_3:
    subs x9, x9, #1
    str wzr, [x8], #4
    b.ne .l339_3
.l339_2:
    ret

wcscat:
    mov x8, x0
.l340_0:
    ldr w9, [x8], #4
    cbnz w9, .l340_0
    ldr w9, [x1]
    stur w9, [x8, #-4]
    cbz w9, .l340_1
    add x9, x1, #4
.l340_2:
    ldr w10, [x9], #4
    str w10, [x8], #4
    cbnz w10, .l340_2
.l340_1:
    ret

wcsncat:
    stp x30, x21, [sp, #-32]!
    stp x20, x19, [sp, #16]
    mov x19, x0
    sub x20, x0, #4
.l341_0:
    ldr w8, [x20, #4]!
    cbnz w8, .l341_0
    mov x21, xzr
    cbz x2, .l341_1
.l341_2:
    ldr w8, [x1, x21, lsl #2]
    cbz w8, .l341_1
    add x21, x21, #1
    cmp x2, x21
    b.ne .l341_2
    mov x21, x2
.l341_1:
    lsl x2, x21, #2
    mov x0, x20
    bl memcpy
    mov x0, x19
    str wzr, [x20, x21, lsl #2]
    ldp x20, x19, [sp, #16]
    ldp x30, x21, [sp], #32
    ret

wcsncmp:
    cbz x2, .l342_0
    sub x9, x2, #1
.l342_1:
    ldr w11, [x0]
    ldr w8, [x1]
    cmp w11, w8
    b.ne .l342_2
    mov w8, wzr
    cbz w11, .l342_3
    mov x10, x9
    add x0, x0, #4
    add x1, x1, #4
    sub x9, x9, #1
    cbnz x10, .l342_1
    b .l342_3
.l342_0:
    mov w8, wzr
    b .l342_3
.l342_2:
    mov w8, #-1
    cneg w8, w8, hs
.l342_3:
    mov w0, w8
    ret

wcscmp:
    mov x9, xzr
.l343_0:
    ldr w10, [x0, x9, lsl #2]
    ldr w8, [x1, x9, lsl #2]
    cmp w10, w8
    b.ne .l343_1
    mov w8, wzr
    cbz w10, .l343_2
    cmn x9, #2
    add x9, x9, #1
    b.ne .l343_0
    b .l343_2
.l343_1:
    mov w8, #-1
    cneg w8, w8, hs
.l343_2:
    mov w0, w8
    ret

wcscoll:
    mov x9, xzr
.l344_0:
    ldr w10, [x0, x9, lsl #2]
    ldr w8, [x1, x9, lsl #2]
    cmp w10, w8
    b.ne .l344_1
    mov w8, wzr
    cbz w10, .l344_2
    cmn x9, #2
    add x9, x9, #1
    b.ne .l344_0
    b .l344_2
.l344_1:
    mov w8, #-1
    cneg w8, w8, hs
.l344_2:
    mov w0, w8
    ret

wcschr:
    ldr w8, [x0]
.l345_0:
    cmp w8, w1
    b.eq .l345_1
    cbz w8, .l345_2
    ldr w8, [x0, #4]!
    b .l345_0
.l345_2:
    mov x0, xzr
.l345_1:
    ret

wcsrchr:
    mov x8, x0
    mov x0, xzr
    mov x9, x8
.l346_0:
    ldr w10, [x9], #4
    cmp w10, w1
    csel x0, x8, x0, eq
    mov x8, x9
    cbnz w10, .l346_0
    ret

wcsspn:
    ldr w9, [x0]
    cbz w9, .l347_0
    ldr w10, [x1], #4
    mov x8, xzr
.l347_1:
    cmp w10, w9
    b.eq .l347_2
    mov x11, x1
    mov w12, w10
.l347_3:
    cbz w12, .l347_4
    ldr w12, [x11], #4
    cmp w12, w9
    b.ne .l347_3
.l347_2:
    add x8, x8, #1
    ldr w9, [x0, x8, lsl #2]
    cbnz w9, .l347_1
    b .l347_4
.l347_0:
    mov x8, xzr
.l347_4:
    mov x0, x8
    ret

wcscspn:
    ldr w9, [x0]
    cbz w9, .l348_0
    ldr w10, [x1], #4
    mov x8, xzr
.l348_1:
    cmp w10, w9
    b.eq .l348_2
    mov x11, x1
    mov w12, w10
.l348_3:
    cbz w12, .l348_4
    ldr w12, [x11], #4
    cmp w12, w9
    b.ne .l348_3
    b .l348_2
.l348_4:
    add x8, x8, #1
    ldr w9, [x0, x8, lsl #2]
    cbnz w9, .l348_1
    b .l348_2
.l348_0:
    mov x8, xzr
.l348_2:
    mov x0, x8
    ret

wcspbrk:
    ldr w9, [x0]
    cbz w9, .l349_0
    ldr w10, [x1], #4
    mov x8, xzr
.l349_1:
    cmp w10, w9
    b.eq .l349_2
    mov x11, x1
    mov w12, w10
.l349_3:
    cbz w12, .l349_4
    ldr w12, [x11], #4
    cmp w12, w9
    b.ne .l349_3
    b .l349_2
.l349_4:
    add x8, x8, #1
    ldr w9, [x0, x8, lsl #2]
    cbnz w9, .l349_1
    b .l349_2
.l349_0:
    mov x8, xzr
.l349_2:
    add x8, x0, x8, lsl #2
    ldr w9, [x8]
    cmp w9, #0
    csel x0, xzr, x8, eq
    ret

wcsstr:
    mov x8, xzr
.l350_0:
    ldr w9, [x1, x8, lsl #2]
    add x8, x8, #1
    cbnz w9, .l350_0
    cmp x8, #1
    b.ne .l350_1
.l350_2:
    ret
.l350_1:
    sub x8, x8, #2
.l350_3:
    mov x9, xzr
.l350_4:
    ldr w10, [x0, x9, lsl #2]
    ldr w11, [x1, x9, lsl #2]
    cmp w10, w11
    b.ne .l350_5
    cbz w10, .l350_2
    cmp x8, x9
    add x9, x9, #1
    b.ne .l350_4
    b .l350_2
.l350_5:
    ldr w9, [x0]
    cbz w9, .l350_6
    add x0, x0, #4
    b .l350_3
.l350_6:
    mov x0, xzr
    ret

wcstok:
    cbnz x0, .l351_0
    ldr x0, [x2]
    cbz x0, .l351_1
.l351_0:
    ldr w8, [x0]
    cbz w8, .l351_2
    ldr w9, [x1]
    mov x10, xzr
.l351_3:
    cmp w9, w8
    b.eq .l351_4
    mov w11, #4
    mov w12, w9
.l351_5:
    cbz w12, .l351_6
    ldr w12, [x1, x11]
    add x11, x11, #4
    cmp w12, w8
    b.ne .l351_5
.l351_4:
    add x10, x10, #1
    ldr w8, [x0, x10, lsl #2]
    cbnz w8, .l351_3
.l351_2:
    mov x0, xzr
    str xzr, [x2]
    ret
.l351_6:
    add x0, x0, x10, lsl #2
    ldr w10, [x1], #4
    mov x9, xzr
.l351_7:
    cmp w10, w8
    b.eq .l351_8
    mov x11, x1
    mov w12, w10
.l351_9:
    cbz w12, .l351_10
    ldr w12, [x11], #4
    cmp w12, w8
    b.ne .l351_9
    b .l351_8
.l351_10:
    add x9, x9, #1
    ldr w8, [x0, x9, lsl #2]
    cbnz w8, .l351_7
.l351_8:
    add x8, x0, x9, lsl #2
    ldr w9, [x8]
    str wzr, [x8], #4
    cmp w9, #0
    csel x8, xzr, x8, eq
    str x8, [x2]
.l351_1:
    ret

wcsdup:
    str x30, [sp, #-32]!
    stp x20, x19, [sp, #16]
    mov x19, x0
    mov x20, xzr
.l352_0:
    ldr w8, [x19, x20]
    add x20, x20, #4
    cbnz w8, .l352_0
    mov x0, x20
    bl malloc
    cbz x0, .l352_1
    mov x1, x19
    mov x2, x20
    ldp x20, x19, [sp, #16]
    ldr x30, [sp], #32
    b memcpy
.l352_1:
    ldp x20, x19, [sp, #16]
    ldr x30, [sp], #32
    ret

towlower:
    sub w8, w0, #91
    add w9, w0, #32
    cmn w8, #26
    csel w0, w0, w9, lo
    ret

towupper:
    sub w8, w0, #123
    sub w9, w0, #32
    cmn w8, #26
    csel w0, w0, w9, lo
    ret

iswupper:
    sub w8, w0, #65
    cmp w8, #26
    cset w0, lo
    ret

iswlower:
    sub w8, w0, #97
    cmp w8, #26
    cset w0, lo
    ret

iswdigit:
    sub w8, w0, #48
    cmp w8, #10
    cset w0, lo
    ret

iswalpha:
    and w8, w0, #0xffffffdf
    sub w8, w8, #65
    cmp w8, #26
    cset w0, lo
    ret

iswalnum:
    and w8, w0, #0xffffffdf
    sub w9, w0, #48
    sub w8, w8, #65
    cmp w8, #26
    ccmp w9, #10, #0, hs
    cset w0, lo
    ret

iswxdigit:
    sub w8, w0, #48
    orr w9, w0, #0x20
    sub w9, w9, #97
    cmp w8, #10
    ccmp w9, #6, #0, hs
    cset w0, lo
    ret

iswspace:
    sub w8, w0, #9
    cmp w0, #32
    ccmp w8, #5, #0, ne
    cset w0, lo
    ret

iswblank:
    cmp w0, #32
    ccmp w0, #9, #4, ne
    cset w0, eq
    ret

iswcntrl:
    mov w8, #127
    cmp w0, #32
    ccmp w0, w8, #4, hs
    cset w0, eq
    ret

iswgraph:
    sub w8, w0, #33
    cmp w8, #94
    cset w0, lo
    ret

iswprint:
    sub w8, w0, #32
    cmp w8, #95
    cset w0, lo
    ret

iswpunct:
    sub w8, w0, #127
    cmn w8, #94
    b.hs .l366_0
    mov w0, wzr
    ret
.l366_0:
    mov w8, #95
    sub w9, w0, #58
    and w8, w0, w8
    cmn w9, #10
    sub w8, w8, #91
    ccmn w8, #26, #2, lo
    cset w0, lo
    ret

wcscasecmp:
    ldr w8, [x0]
    ldr w9, [x1]
    sub w10, w8, #91
    add w11, w8, #32
    cmn w10, #26
    sub w10, w9, #91
    csel w8, w8, w11, lo
    add w11, w9, #32
    cmn w10, #26
    csel w11, w9, w11, lo
    cmp w8, w11
    b.ne .l367_0
    add x9, x0, #4
    add x10, x1, #4
.l367_1:
    cbz w8, .l367_2
    ldr w8, [x9], #4
    ldr w11, [x10], #4
    sub w12, w8, #91
    add w13, w8, #32
    cmn w12, #26
    sub w12, w11, #91
    csel w8, w8, w13, lo
    add w13, w11, #32
    cmn w12, #26
    csel w11, w11, w13, lo
    cmp w8, w11
    b.eq .l367_1
.l367_0:
    cmp w8, w11
    mov w8, #-1
    cneg w0, w8, hs
    ret
.l367_2:
    mov w0, wzr
    ret

wcstol:
    stp x29, x30, [sp, #-48]!
    mov x11, #107
    stp x20, x19, [sp, #32]
    mov x19, x1
    mov x20, x0
    mov x8, xzr
    mov w9, #32
    mov w10, #1
    movk x11, #128, lsl #48
    str x21, [sp, #16]
    mov x29, sp
.l368_0:
    ldr w12, [x20, x8, lsl #2]
    and w13, w12, #0xffffffdf
    sub w14, w12, #58
    sub w13, w13, #91
    cmn w14, #11
    ccmn w13, #27, #2, ls
    b.hi .l368_1
    sub w13, w12, #9
    cmp w13, #5
    ccmp w12, w9, #4, hs
    b.eq .l368_1
    sub w12, w12, #40
    cmp w12, #55
    b.hi .l368_2
    lsl x12, x10, x12
    tst x12, x11
    b.eq .l368_2
.l368_1:
    add x8, x8, #1
    b .l368_0
.l368_2:
    add x10, x8, #16
    mov x9, sp
    and x10, x10, #0xfffffffffffffff0
    sub x21, x9, x10
    mov sp, x21
    cbz x8, .l368_3
    mov x9, xzr
.l368_4:
    ldr w10, [x20, x9, lsl #2]
    strb w10, [x21, x9]
    add x9, x9, #1
    cmp x8, x9
    b.ne .l368_4
.l368_3:
    add x1, x29, #24
    mov x0, x21
    strb wzr, [x21, x8]
    bl strtol
    cbz x19, .l368_5
    ldr x8, [x29, #24]
    sub x8, x8, x21
    add x8, x20, x8, lsl #2
    str x8, [x19]
.l368_5:
    mov sp, x29
    ldp x20, x19, [sp, #32]
    ldr x21, [sp, #16]
    ldp x29, x30, [sp], #48
    ret

__isoc23_wcstol:
    stp x29, x30, [sp, #-48]!
    mov x11, #107
    stp x20, x19, [sp, #32]
    mov x19, x1
    mov x20, x0
    mov x8, xzr
    mov w9, #32
    mov w10, #1
    movk x11, #128, lsl #48
    str x21, [sp, #16]
    mov x29, sp
.l369_0:
    ldr w12, [x20, x8, lsl #2]
    and w13, w12, #0xffffffdf
    sub w14, w12, #58
    sub w13, w13, #91
    cmn w14, #11
    ccmn w13, #27, #2, ls
    b.hi .l369_1
    sub w13, w12, #9
    cmp w13, #5
    ccmp w12, w9, #4, hs
    b.eq .l369_1
    sub w12, w12, #40
    cmp w12, #55
    b.hi .l369_2
    lsl x12, x10, x12
    tst x12, x11
    b.eq .l369_2
.l369_1:
    add x8, x8, #1
    b .l369_0
.l369_2:
    add x10, x8, #16
    mov x9, sp
    and x10, x10, #0xfffffffffffffff0
    sub x21, x9, x10
    mov sp, x21
    cbz x8, .l369_3
    mov x9, xzr
.l369_4:
    ldr w10, [x20, x9, lsl #2]
    strb w10, [x21, x9]
    add x9, x9, #1
    cmp x8, x9
    b.ne .l369_4
.l369_3:
    add x1, x29, #24
    mov x0, x21
    strb wzr, [x21, x8]
    bl __isoc23_strtol
    cbz x19, .l369_5
    ldr x8, [x29, #24]
    sub x8, x8, x21
    add x8, x20, x8, lsl #2
    str x8, [x19]
.l369_5:
    mov sp, x29
    ldp x20, x19, [sp, #32]
    ldr x21, [sp, #16]
    ldp x29, x30, [sp], #48
    ret

wcstoul:
    stp x29, x30, [sp, #-48]!
    mov x11, #107
    stp x20, x19, [sp, #32]
    mov x19, x1
    mov x20, x0
    mov x8, xzr
    mov w9, #32
    mov w10, #1
    movk x11, #128, lsl #48
    str x21, [sp, #16]
    mov x29, sp
.l370_0:
    ldr w12, [x20, x8, lsl #2]
    and w13, w12, #0xffffffdf
    sub w14, w12, #58
    sub w13, w13, #91
    cmn w14, #11
    ccmn w13, #27, #2, ls
    b.hi .l370_1
    sub w13, w12, #9
    cmp w13, #5
    ccmp w12, w9, #4, hs
    b.eq .l370_1
    sub w12, w12, #40
    cmp w12, #55
    b.hi .l370_2
    lsl x12, x10, x12
    tst x12, x11
    b.eq .l370_2
.l370_1:
    add x8, x8, #1
    b .l370_0
.l370_2:
    add x10, x8, #16
    mov x9, sp
    and x10, x10, #0xfffffffffffffff0
    sub x21, x9, x10
    mov sp, x21
    cbz x8, .l370_3
    mov x9, xzr
.l370_4:
    ldr w10, [x20, x9, lsl #2]
    strb w10, [x21, x9]
    add x9, x9, #1
    cmp x8, x9
    b.ne .l370_4
.l370_3:
    add x1, x29, #24
    mov x0, x21
    strb wzr, [x21, x8]
    bl strtoul
    cbz x19, .l370_5
    ldr x8, [x29, #24]
    sub x8, x8, x21
    add x8, x20, x8, lsl #2
    str x8, [x19]
.l370_5:
    mov sp, x29
    ldp x20, x19, [sp, #32]
    ldr x21, [sp, #16]
    ldp x29, x30, [sp], #48
    ret

__isoc23_wcstoul:
    stp x29, x30, [sp, #-48]!
    mov x11, #107
    stp x20, x19, [sp, #32]
    mov x19, x1
    mov x20, x0
    mov x8, xzr
    mov w9, #32
    mov w10, #1
    movk x11, #128, lsl #48
    str x21, [sp, #16]
    mov x29, sp
.l371_0:
    ldr w12, [x20, x8, lsl #2]
    and w13, w12, #0xffffffdf
    sub w14, w12, #58
    sub w13, w13, #91
    cmn w14, #11
    ccmn w13, #27, #2, ls
    b.hi .l371_1
    sub w13, w12, #9
    cmp w13, #5
    ccmp w12, w9, #4, hs
    b.eq .l371_1
    sub w12, w12, #40
    cmp w12, #55
    b.hi .l371_2
    lsl x12, x10, x12
    tst x12, x11
    b.eq .l371_2
.l371_1:
    add x8, x8, #1
    b .l371_0
.l371_2:
    add x10, x8, #16
    mov x9, sp
    and x10, x10, #0xfffffffffffffff0
    sub x21, x9, x10
    mov sp, x21
    cbz x8, .l371_3
    mov x9, xzr
.l371_4:
    ldr w10, [x20, x9, lsl #2]
    strb w10, [x21, x9]
    add x9, x9, #1
    cmp x8, x9
    b.ne .l371_4
.l371_3:
    add x1, x29, #24
    mov x0, x21
    strb wzr, [x21, x8]
    bl __isoc23_strtoul
    cbz x19, .l371_5
    ldr x8, [x29, #24]
    sub x8, x8, x21
    add x8, x20, x8, lsl #2
    str x8, [x19]
.l371_5:
    mov sp, x29
    ldp x20, x19, [sp, #32]
    ldr x21, [sp, #16]
    ldp x29, x30, [sp], #48
    ret

wcstoll:
    stp x29, x30, [sp, #-48]!
    mov x11, #107
    stp x20, x19, [sp, #32]
    mov x19, x1
    mov x20, x0
    mov x8, xzr
    mov w9, #32
    mov w10, #1
    movk x11, #128, lsl #48
    str x21, [sp, #16]
    mov x29, sp
.l372_0:
    ldr w12, [x20, x8, lsl #2]
    and w13, w12, #0xffffffdf
    sub w14, w12, #58
    sub w13, w13, #91
    cmn w14, #11
    ccmn w13, #27, #2, ls
    b.hi .l372_1
    sub w13, w12, #9
    cmp w13, #5
    ccmp w12, w9, #4, hs
    b.eq .l372_1
    sub w12, w12, #40
    cmp w12, #55
    b.hi .l372_2
    lsl x12, x10, x12
    tst x12, x11
    b.eq .l372_2
.l372_1:
    add x8, x8, #1
    b .l372_0
.l372_2:
    add x10, x8, #16
    mov x9, sp
    and x10, x10, #0xfffffffffffffff0
    sub x21, x9, x10
    mov sp, x21
    cbz x8, .l372_3
    mov x9, xzr
.l372_4:
    ldr w10, [x20, x9, lsl #2]
    strb w10, [x21, x9]
    add x9, x9, #1
    cmp x8, x9
    b.ne .l372_4
.l372_3:
    add x1, x29, #24
    mov x0, x21
    strb wzr, [x21, x8]
    bl strtoll
    cbz x19, .l372_5
    ldr x8, [x29, #24]
    sub x8, x8, x21
    add x8, x20, x8, lsl #2
    str x8, [x19]
.l372_5:
    mov sp, x29
    ldp x20, x19, [sp, #32]
    ldr x21, [sp, #16]
    ldp x29, x30, [sp], #48
    ret

__isoc23_wcstoll:
    stp x29, x30, [sp, #-48]!
    mov x11, #107
    stp x20, x19, [sp, #32]
    mov x19, x1
    mov x20, x0
    mov x8, xzr
    mov w9, #32
    mov w10, #1
    movk x11, #128, lsl #48
    str x21, [sp, #16]
    mov x29, sp
.l373_0:
    ldr w12, [x20, x8, lsl #2]
    and w13, w12, #0xffffffdf
    sub w14, w12, #58
    sub w13, w13, #91
    cmn w14, #11
    ccmn w13, #27, #2, ls
    b.hi .l373_1
    sub w13, w12, #9
    cmp w13, #5
    ccmp w12, w9, #4, hs
    b.eq .l373_1
    sub w12, w12, #40
    cmp w12, #55
    b.hi .l373_2
    lsl x12, x10, x12
    tst x12, x11
    b.eq .l373_2
.l373_1:
    add x8, x8, #1
    b .l373_0
.l373_2:
    add x10, x8, #16
    mov x9, sp
    and x10, x10, #0xfffffffffffffff0
    sub x21, x9, x10
    mov sp, x21
    cbz x8, .l373_3
    mov x9, xzr
.l373_4:
    ldr w10, [x20, x9, lsl #2]
    strb w10, [x21, x9]
    add x9, x9, #1
    cmp x8, x9
    b.ne .l373_4
.l373_3:
    add x1, x29, #24
    mov x0, x21
    strb wzr, [x21, x8]
    bl __isoc23_strtoll
    cbz x19, .l373_5
    ldr x8, [x29, #24]
    sub x8, x8, x21
    add x8, x20, x8, lsl #2
    str x8, [x19]
.l373_5:
    mov sp, x29
    ldp x20, x19, [sp, #32]
    ldr x21, [sp, #16]
    ldp x29, x30, [sp], #48
    ret

wcstoull:
    stp x29, x30, [sp, #-48]!
    mov x11, #107
    stp x20, x19, [sp, #32]
    mov x19, x1
    mov x20, x0
    mov x8, xzr
    mov w9, #32
    mov w10, #1
    movk x11, #128, lsl #48
    str x21, [sp, #16]
    mov x29, sp
.l374_0:
    ldr w12, [x20, x8, lsl #2]
    and w13, w12, #0xffffffdf
    sub w14, w12, #58
    sub w13, w13, #91
    cmn w14, #11
    ccmn w13, #27, #2, ls
    b.hi .l374_1
    sub w13, w12, #9
    cmp w13, #5
    ccmp w12, w9, #4, hs
    b.eq .l374_1
    sub w12, w12, #40
    cmp w12, #55
    b.hi .l374_2
    lsl x12, x10, x12
    tst x12, x11
    b.eq .l374_2
.l374_1:
    add x8, x8, #1
    b .l374_0
.l374_2:
    add x10, x8, #16
    mov x9, sp
    and x10, x10, #0xfffffffffffffff0
    sub x21, x9, x10
    mov sp, x21
    cbz x8, .l374_3
    mov x9, xzr
.l374_4:
    ldr w10, [x20, x9, lsl #2]
    strb w10, [x21, x9]
    add x9, x9, #1
    cmp x8, x9
    b.ne .l374_4
.l374_3:
    add x1, x29, #24
    mov x0, x21
    strb wzr, [x21, x8]
    bl strtoull
    cbz x19, .l374_5
    ldr x8, [x29, #24]
    sub x8, x8, x21
    add x8, x20, x8, lsl #2
    str x8, [x19]
.l374_5:
    mov sp, x29
    ldp x20, x19, [sp, #32]
    ldr x21, [sp, #16]
    ldp x29, x30, [sp], #48
    ret

__isoc23_wcstoull:
    stp x29, x30, [sp, #-48]!
    mov x11, #107
    stp x20, x19, [sp, #32]
    mov x19, x1
    mov x20, x0
    mov x8, xzr
    mov w9, #32
    mov w10, #1
    movk x11, #128, lsl #48
    str x21, [sp, #16]
    mov x29, sp
.l375_0:
    ldr w12, [x20, x8, lsl #2]
    and w13, w12, #0xffffffdf
    sub w14, w12, #58
    sub w13, w13, #91
    cmn w14, #11
    ccmn w13, #27, #2, ls
    b.hi .l375_1
    sub w13, w12, #9
    cmp w13, #5
    ccmp w12, w9, #4, hs
    b.eq .l375_1
    sub w12, w12, #40
    cmp w12, #55
    b.hi .l375_2
    lsl x12, x10, x12
    tst x12, x11
    b.eq .l375_2
.l375_1:
    add x8, x8, #1
    b .l375_0
.l375_2:
    add x10, x8, #16
    mov x9, sp
    and x10, x10, #0xfffffffffffffff0
    sub x21, x9, x10
    mov sp, x21
    cbz x8, .l375_3
    mov x9, xzr
.l375_4:
    ldr w10, [x20, x9, lsl #2]
    strb w10, [x21, x9]
    add x9, x9, #1
    cmp x8, x9
    b.ne .l375_4
.l375_3:
    add x1, x29, #24
    mov x0, x21
    strb wzr, [x21, x8]
    bl __isoc23_strtoull
    cbz x19, .l375_5
    ldr x8, [x29, #24]
    sub x8, x8, x21
    add x8, x20, x8, lsl #2
    str x8, [x19]
.l375_5:
    mov sp, x29
    ldp x20, x19, [sp, #32]
    ldr x21, [sp, #16]
    ldp x29, x30, [sp], #48
    ret

wcstof:
    stp x29, x30, [sp, #-48]!
    mov x11, #107
    stp x20, x19, [sp, #32]
    mov x19, x1
    mov x20, x0
    mov x8, xzr
    mov w9, #32
    mov w10, #1
    movk x11, #128, lsl #48
    str x21, [sp, #16]
    mov x29, sp
.l376_0:
    ldr w12, [x20, x8, lsl #2]
    and w13, w12, #0xffffffdf
    sub w14, w12, #58
    sub w13, w13, #91
    cmn w14, #11
    ccmn w13, #27, #2, ls
    b.hi .l376_1
    sub w13, w12, #9
    cmp w13, #5
    ccmp w12, w9, #4, hs
    b.eq .l376_1
    sub w12, w12, #40
    cmp w12, #55
    b.hi .l376_2
    lsl x12, x10, x12
    tst x12, x11
    b.eq .l376_2
.l376_1:
    add x8, x8, #1
    b .l376_0
.l376_2:
    add x10, x8, #16
    mov x9, sp
    and x10, x10, #0xfffffffffffffff0
    sub x21, x9, x10
    mov sp, x21
    cbz x8, .l376_3
    mov x9, xzr
.l376_4:
    ldr w10, [x20, x9, lsl #2]
    strb w10, [x21, x9]
    add x9, x9, #1
    cmp x8, x9
    b.ne .l376_4
.l376_3:
    add x1, x29, #24
    mov x0, x21
    strb wzr, [x21, x8]
    bl strtof
    cbz x19, .l376_5
    ldr x8, [x29, #24]
    sub x8, x8, x21
    add x8, x20, x8, lsl #2
    str x8, [x19]
.l376_5:
    mov sp, x29
    ldp x20, x19, [sp, #32]
    ldr x21, [sp, #16]
    ldp x29, x30, [sp], #48
    ret

wcstod:
    stp x29, x30, [sp, #-48]!
    mov x11, #107
    stp x20, x19, [sp, #32]
    mov x19, x1
    mov x20, x0
    mov x8, xzr
    mov w9, #32
    mov w10, #1
    movk x11, #128, lsl #48
    str x21, [sp, #16]
    mov x29, sp
.l377_0:
    ldr w12, [x20, x8, lsl #2]
    and w13, w12, #0xffffffdf
    sub w14, w12, #58
    sub w13, w13, #91
    cmn w14, #11
    ccmn w13, #27, #2, ls
    b.hi .l377_1
    sub w13, w12, #9
    cmp w13, #5
    ccmp w12, w9, #4, hs
    b.eq .l377_1
    sub w12, w12, #40
    cmp w12, #55
    b.hi .l377_2
    lsl x12, x10, x12
    tst x12, x11
    b.eq .l377_2
.l377_1:
    add x8, x8, #1
    b .l377_0
.l377_2:
    add x10, x8, #16
    mov x9, sp
    and x10, x10, #0xfffffffffffffff0
    sub x21, x9, x10
    mov sp, x21
    cbz x8, .l377_3
    mov x9, xzr
.l377_4:
    ldr w10, [x20, x9, lsl #2]
    strb w10, [x21, x9]
    add x9, x9, #1
    cmp x8, x9
    b.ne .l377_4
.l377_3:
    add x1, x29, #24
    mov x0, x21
    strb wzr, [x21, x8]
    bl strtod
    cbz x19, .l377_5
    ldr x8, [x29, #24]
    sub x8, x8, x21
    add x8, x20, x8, lsl #2
    str x8, [x19]
.l377_5:
    mov sp, x29
    ldp x20, x19, [sp, #32]
    ldr x21, [sp, #16]
    ldp x29, x30, [sp], #48
    ret

wcstold:
    stp x29, x30, [sp, #-48]!
    mov x11, #107
    stp x20, x19, [sp, #32]
    mov x19, x1
    mov x20, x0
    mov x8, xzr
    mov w9, #32
    mov w10, #1
    movk x11, #128, lsl #48
    str x21, [sp, #16]
    mov x29, sp
.l378_0:
    ldr w12, [x20, x8, lsl #2]
    and w13, w12, #0xffffffdf
    sub w14, w12, #58
    sub w13, w13, #91
    cmn w14, #11
    ccmn w13, #27, #2, ls
    b.hi .l378_1
    sub w13, w12, #9
    cmp w13, #5
    ccmp w12, w9, #4, hs
    b.eq .l378_1
    sub w12, w12, #40
    cmp w12, #55
    b.hi .l378_2
    lsl x12, x10, x12
    tst x12, x11
    b.eq .l378_2
.l378_1:
    add x8, x8, #1
    b .l378_0
.l378_2:
    add x10, x8, #16
    mov x9, sp
    and x10, x10, #0xfffffffffffffff0
    sub x21, x9, x10
    mov sp, x21
    cbz x8, .l378_3
    mov x9, xzr
.l378_4:
    ldr w10, [x20, x9, lsl #2]
    strb w10, [x21, x9]
    add x9, x9, #1
    cmp x8, x9
    b.ne .l378_4
.l378_3:
    add x1, x29, #24
    mov x0, x21
    strb wzr, [x21, x8]
    bl strtold
    cbz x19, .l378_5
    ldr x8, [x29, #24]
    sub x8, x8, x21
    add x8, x20, x8, lsl #2
    str x8, [x19]
.l378_5:
    mov sp, x29
    ldp x20, x19, [sp, #32]
    ldr x21, [sp, #16]
    ldp x29, x30, [sp], #48
    ret

fgetwc:
    sub sp, sp, #32
    stp x30, x19, [sp, #16]
    mov x19, x0
    str xzr, [sp, #8]
.l379_0:
    mov x0, x19
    bl fgetc
    tbnz w0, #31, .l379_1
    strb w0, [sp]
    add x0, sp, #4
    mov x1, sp
    add x3, sp, #8
    mov w2, #1
    bl mbrtowc
    tbz x0, #63, .l379_2
    cmn x0, #1
    b.ne .l379_0
    b .l379_3
.l379_1:
    ldr w8, [sp, #12]
    cbz w8, .l379_3
    adrp x8, __lasm_errno
    mov w9, #84
    str w9, [x8, :lo12:__lasm_errno]
.l379_3:
    mov w0, #-1
    b .l379_4
.l379_2:
    ldr w0, [sp, #4]
.l379_4:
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
.l382_0:
    cmp x21, x22
    b.eq .l382_1
    mov x0, x20
    bl fgetwc
    cmn w0, #1
    b.eq .l382_2
    add x8, x22, #1
    cmp w0, #10
    str w0, [x19, x22, lsl #2]
    mov x22, x8
    b.ne .l382_0
    mov w21, w8
.l382_1:
    cbz w21, .l382_3
.l382_4:
    str wzr, [x19, w21, sxtw #2]
    b .l382_5
.l382_2:
    mov w21, w22
    cbnz w21, .l382_4
.l382_3:
    mov x19, xzr
.l382_5:
    mov x0, x19
    ldp x20, x19, [sp, #32]
    ldp x22, x21, [sp, #16]
    ldr x30, [sp], #48
    ret

ungetwc:
    cmp w0, #127
    b.hi .l383_0
    stp x30, x19, [sp, #-16]!
    mov w19, w0
    bl ungetc
    cmp w0, #0
    csinv w0, w19, wzr, ge
    ldp x30, x19, [sp], #16
    ret
.l383_0:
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
    b.lt .l384_0
    mov x21, x0
    add x0, sp, #12
    mov w1, #1
    mov x2, x21
    mov x3, x20
    bl fwrite
    cmp x0, x21
    csinv w0, w19, wzr, eq
    b .l384_1
.l384_0:
    mov w0, #-1
.l384_1:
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
    cbz x0, .l387_0
    mov x19, x1
.l387_1:
    add x0, sp, #8
    add x1, sp, #264
    mov x2, #-1
    mov w3, #256
    bl wcsnrtombs
    tbnz x0, #63, .l387_2
    mov x20, x0
    add x0, sp, #8
    mov w1, #1
    mov x2, x20
    mov x3, x19
    bl fwrite
    cmp x0, x20
    b.ne .l387_2
    ldr x8, [sp, #264]
    cbnz x8, .l387_1
.l387_0:
    mov w0, #1
    b .l387_3
.l387_2:
    mov w0, #-1
.l387_3:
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

localeconv:
    adrp x0, __lasm_conventions
    add x0, x0, :lo12:__lasm_conventions
    ret

setlocale:
    str x30, [sp, #-32]!
    cmp w0, #12
    stp x20, x19, [sp, #16]
    b.ls .l392_0
    mov x19, xzr
    b .l392_1
.l392_0:
    mov x20, x1
    cbz x1, .l392_2
    ldrb w8, [x20]
    cbz w8, .l392_2
    adrp x19, .l392_3
    add x19, x19, :lo12:.l392_3
    mov x0, x20
    mov x1, x19
    bl strcmp
    cbz w0, .l392_1
    adrp x1, .l392_4
    add x1, x1, :lo12:.l392_4
    mov x0, x20
    bl strcmp
    cbz w0, .l392_2
    adrp x19, .l392_5
    add x19, x19, :lo12:.l392_5
    mov x0, x20
    mov x1, x19
    bl strcmp
    cbz w0, .l392_1
    adrp x1, .l392_6
    add x1, x1, :lo12:.l392_6
    mov x0, x20
    bl strcmp
    cmp w0, #0
    csel x19, x19, xzr, eq
    b .l392_1
.l392_2:
    adrp x19, .l392_3
    add x19, x19, :lo12:.l392_3
.l392_1:
    mov x0, x19
    ldp x20, x19, [sp, #16]
    ldr x30, [sp], #32
    ret
    .section .rodata
.l392_3:
    .asciz "C"
.l392_4:
    .asciz "POSIX"
.l392_5:
    .asciz "C.UTF-8"
.l392_6:
    .asciz "C.utf8"
    .balign 4

strcoll:
    b strcmp

__lasm_conventions:
    .xword .l394_0, .l394_1, .l394_1, .l394_1, .l394_1, .l394_1, .l394_1, .l394_1
    .xword .l394_1, .l394_1
    .zero 14,127
    .zero 2
    .section .rodata
.l394_0:
    .asciz "."
.l394_1:
    .zero 1
    .balign 4

clock_gettime:
    mov w8, #113
    mov x2, xzr
    sxtw x0, w0
    svc #0
    tbz x0, #63, .l395_0
    neg w8, w0
    adrp x9, __lasm_errno
    str w8, [x9, :lo12:__lasm_errno]
.l395_0:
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
    tbz x0, #63, .l396_0
    neg w8, w0
    adrp x10, __lasm_errno
    str w8, [x10, :lo12:__lasm_errno]
.l396_0:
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
    tbz x0, #63, .l397_0
    neg w8, w0
    adrp x10, __lasm_errno
    str w8, [x10, :lo12:__lasm_errno]
.l397_0:
    ldr x0, [sp]
    cbz x9, .l397_1
    str x0, [x9]
.l397_1:
    add sp, sp, #16
    ret

clock:
    sub sp, sp, #16
    mov w0, #2
    mov x1, sp
    mov w8, #113
    mov x2, xzr
    svc #0
    tbz x0, #63, .l398_0
    neg w8, w0
    adrp x9, __lasm_errno
    str w8, [x9, :lo12:__lasm_errno]
.l398_0:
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
    b.ne .l399_0
    mov x1, x0
    mov x0, xzr
    mov w8, #113
    mov x2, xzr
    svc #0
    tbz x0, #63, .l399_1
    neg w8, w0
    adrp x9, __lasm_errno
    str w8, [x9, :lo12:__lasm_errno]
.l399_1:
    mov w0, #1
    ret
.l399_0:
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
    cbnz x13, .l401_0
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
    b.gt .l401_1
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
.l401_1:
    stp w12, wzr, [x0, #28]
    ret
.l401_0:
    mov x0, xzr
    adrp x8, __lasm_errno
    mov w9, #75
    str w9, [x8, :lo12:__lasm_errno]
    ret

gmtime_r:
    str xzr, [x1, #40]
    adrp x8, .l402_0
    add x8, x8, :lo12:.l402_0
    ldr x0, [x0]
    str x8, [x1, #48]
    b __lasm_split
    .section .rodata
.l402_0:
    .asciz "GMT"
    .balign 4

localtime_r:
    str xzr, [x1, #40]
    adrp x8, .l403_0
    add x8, x8, :lo12:.l403_0
    ldr x0, [x0]
    str x8, [x1, #48]
    b __lasm_split
    .section .rodata
.l403_0:
    .asciz "UTC"
    .balign 4

gmtime:
    adrp x1, __lasm_date
    add x1, x1, :lo12:__lasm_date
    adrp x8, .l404_0
    add x8, x8, :lo12:.l404_0
    str xzr, [x1, #40]
    ldr x0, [x0]
    str x8, [x1, #48]
    b __lasm_split
    .section .rodata
.l404_0:
    .asciz "GMT"
    .balign 4

localtime:
    adrp x1, __lasm_date
    add x1, x1, :lo12:__lasm_date
    adrp x8, .l405_0
    add x8, x8, :lo12:.l405_0
    str xzr, [x1, #40]
    ldr x0, [x0]
    str x8, [x1, #48]
    b __lasm_split
    .section .rodata
.l405_0:
    .asciz "UTC"
    .balign 4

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

mktime:
    adrp x8, .l407_0
    add x8, x8, :lo12:.l407_0
    stp xzr, x8, [x0, #40]
    b __lasm_join
    .section .rodata
.l407_0:
    .asciz "UTC"
    .balign 4

timegm:
    adrp x8, .l408_0
    add x8, x8, :lo12:.l408_0
    stp xzr, x8, [x0, #40]
    b __lasm_join
    .section .rodata
.l408_0:
    .asciz "GMT"
    .balign 4

__lasm_date_text:
    sub sp, sp, #176
    stp x28, x27, [sp, #96]
    mov x4, #-3689348814741910324
    mov x27, #9472
    stp x26, x25, [sp, #112]
    mov w26, #57600
    mov w18, #48
    stp x24, x23, [sp, #128]
    mov w23, w3
    mov w24, #10
    stp x22, x21, [sp, #144]
    mov x21, x0
    movk w26, #1525, lsl #16
    mov w3, #32
    mov w28, #1
    movk x4, #52429
    add x25, sp, #16
    mov w5, #95
    movk x27, #4096, lsl #48
    stp x29, x30, [sp, #80]
    stp x20, x19, [sp, #160]
    str w23, [sp, #4]
    str x2, [sp, #8]
.l409_0:
    ldrb w8, [x1]
    cmp w8, #37
    b.eq .l409_1
    cbz w8, .l409_2
    ldp x10, x9, [x21, #8]
    cmp x9, x10
    b.hs .l409_3
    sub w10, w8, #97
    sub w11, w8, #32
    cmp w10, #26
    ldr x10, [x21]
    ccmp w23, #0, #4, lo
    csel w8, w11, w8, ne
    strb w8, [x10, x9]
    ldr x9, [x21, #16]
.l409_3:
    add x8, x9, #1
    mov x19, x1
    str x8, [x21, #16]
    b .l409_4
.l409_1:
    mov w10, wzr
    mov w20, wzr
    mov w11, #1
    mov w22, w23
    mov x19, x1
.l409_5:
    add x19, x19, #1
.l409_6:
    ldrb w8, [x19]
    sub w9, w8, #35
    cmp w9, #60
    b.hi .l409_7
    lsl x12, x28, x9
    tst x12, x27
    b.eq .l409_8
    add x19, x19, #1
    mov w20, w8
    b .l409_6
.l409_8:
    cbz x9, .l409_9
    cmp x9, #59
    b.ne .l409_7
    mov w22, #1
    b .l409_5
.l409_9:
    mov w11, wzr
    mov w10, #1
    b .l409_5
.l409_7:
    sub w9, w8, #48
    cmp w9, #9
    b.hi .l409_10
    mov w29, wzr
.l409_11:
    madd w9, w29, w24, w8
    ldrb w8, [x19, #1]!
    cmp w29, w26
    sub w12, w8, #48
    sub w9, w9, #48
    csel w29, w9, w29, lt
    cmp w12, #10
    b.lo .l409_11
    b .l409_12
.l409_10:
    mov w29, wzr
.l409_12:
    cmp w8, #79
    b.eq .l409_13
    cmp w8, #69
    b.ne .l409_14
.l409_13:
    ldrb w8, [x19, #1]!
.l409_14:
    ldr w9, [x2, #20]
    cmp w8, #96
    sxtw x12, w9
    add x0, x12, #1900
    b.gt .l409_15
    cmp w8, #76
    mov w9, #48
    b.le .l409_16
    cmp w8, #84
    b.le .l409_17
    cmp w8, #87
    b.gt .l409_18
    cmp w8, #85
    b.eq .l409_19
    cmp w8, #86
    b.eq .l409_20
    cmp w8, #87
    b.ne .l409_21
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
    b .l409_22
.l409_15:
    cmp w8, #108
    b.le .l409_23
    cmp w8, #115
    b.le .l409_24
    cmp w8, #119
    b.gt .l409_25
    cmp w8, #116
    b.eq .l409_26
    cmp w8, #117
    b.eq .l409_27
    cmp w8, #119
    b.ne .l409_21
    ldrsw x0, [x2, #24]
    b .l409_28
.l409_16:
    cmp w8, #67
    b.gt .l409_29
    cmp w8, #64
    b.le .l409_30
    cmp w8, #65
    b.eq .l409_31
    cmp w8, #66
    b.eq .l409_32
    cmp w8, #67
    b.ne .l409_21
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
    b .l409_28
.l409_23:
    cmp w8, #102
    b.gt .l409_33
    cmp w8, #98
    b.le .l409_34
    cmp w8, #99
    b.eq .l409_35
    cmp w8, #100
    b.eq .l409_36
    cmp w8, #101
    b.ne .l409_21
    ldrsw x0, [x2, #12]
    mov w9, #32
    b .l409_37
.l409_29:
    cmp w8, #70
    b.le .l409_38
    cmp w8, #71
    b.eq .l409_20
    cmp w8, #72
    b.eq .l409_39
    cmp w8, #73
    b.eq .l409_40
    b .l409_21
.l409_33:
    cmp w8, #105
    b.le .l409_41
    cmp w8, #106
    b.eq .l409_42
    cmp w8, #107
    b.eq .l409_43
    cmp w8, #108
    b.ne .l409_21
    mov w9, #32
.l409_40:
    ldrsw x8, [x2, #8]
    mov w10, #43691
    movk w10, #10922, lsl #16
    smull x10, w8, w10
    lsr x11, x10, #63
    asr x10, x10, #33
    add w10, w10, w11
    mov w11, #12
    msub w8, w10, w11, w8
    cmp w8, #0
    csel w8, w11, w8, eq
    sxtw x0, w8
    b .l409_37
.l409_17:
    cmp w8, #81
    b.le .l409_44
    cmp w8, #82
    b.eq .l409_45
    cmp w8, #83
    b.eq .l409_46
    cmp w8, #84
    b.eq .l409_47
    b .l409_21
.l409_24:
    cmp w8, #111
    b.le .l409_48
    cmp w8, #112
    b.eq .l409_49
    cmp w8, #114
    b.eq .l409_50
    cmp w8, #115
    b.ne .l409_21
    ldp q0, q1, [x2]
    add x0, sp, #16
    ldr q2, [x2, #32]
    ldr x8, [x2, #48]
    stp q0, q1, [sp, #16]
    str q2, [sp, #48]
    str x8, [sp, #64]
    bl __lasm_join
    mov x4, #-3689348814741910324
    ldr x2, [sp, #8]
    mov w5, #95
    movk x4, #52429
    mov w3, #32
    mov w18, #48
    mov w9, #32
    b .l409_51
.l409_18:
    cmp w8, #88
    b.eq .l409_47
    cmp w8, #89
    b.eq .l409_51
    cmp w8, #90
    b.ne .l409_21
    ldr x8, [x2, #48]
    adrp x9, .l409_52
    add x9, x9, :lo12:.l409_52
    cmp x8, #0
    csel x9, x9, x8, eq
    tbnz w11, #0, .l409_53
    ldrb w8, [x9]
    adrp x9, .l409_54
    add x9, x9, :lo12:.l409_54
    mov w22, wzr
    cmp w8, #71
    adrp x8, .l409_55
    add x8, x8, :lo12:.l409_55
    csel x9, x9, x8, eq
    b .l409_53
.l409_25:
    cmp w8, #120
    b.eq .l409_56
    cmp w8, #121
    b.eq .l409_57
    cmp w8, #122
    b.ne .l409_21
    ldr w8, [x2, #32]
    tbnz w8, #31, .l409_4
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
.l409_58:
    smull x11, w10, w13
    lsr x12, x11, #63
    asr x11, x11, #34
    add w11, w11, w12
    msub w10, w11, w24, w10
    add w10, w10, #48
    strb w10, [x25, x9]
    subs x9, x9, #1
    mov w10, w11
    b.ne .l409_58
    ldp x10, x9, [x21, #8]
    strb wzr, [sp, #21]
    cmp x9, x10
    b.hs .l409_59
    ldr x10, [x21]
    strb w8, [x10, x9]
    ldr x9, [x21, #16]
.l409_59:
    add x8, x9, #1
    cmp w20, #95
    str x8, [x21, #16]
    b.eq .l409_60
    cmp w20, #45
    b.ne .l409_61
.l409_60:
    mov w9, #1
.l409_62:
    ldrb w10, [x25, x9]
    cmp w10, #48
    b.ne .l409_63
    cmp w20, #95
    b.ne .l409_64
    ldr x10, [x21, #8]
    cmp x8, x10
    b.hs .l409_65
    ldr x10, [x21]
    strb w3, [x10, x8]
    ldr x8, [x21, #16]
.l409_65:
    add x8, x8, #1
    str x8, [x21, #16]
.l409_64:
    add x9, x9, #1
    cmp x9, #4
    b.ne .l409_62
    b .l409_66
.l409_30:
    cbz w8, .l409_67
    cmp w8, #37
    b.ne .l409_21
    adrp x9, .l409_68
    add x9, x9, :lo12:.l409_68
    b .l409_53
.l409_34:
    cmp w8, #97
    b.eq .l409_31
    cmp w8, #98
    b.eq .l409_32
    b .l409_21
.l409_38:
    cmp w8, #68
    b.eq .l409_56
    cmp w8, #70
    b.ne .l409_21
    adrp x23, .l409_69
    add x23, x23, :lo12:.l409_69
    b .l409_70
.l409_41:
    cmp w8, #103
    b.eq .l409_20
    cmp w8, #104
    b.ne .l409_21
.l409_32:
    ldr w9, [x2, #16]
    adrp x11, __lasm_months
    add x11, x11, :lo12:__lasm_months
    umaddl x11, w9, w24, x11
    cmp w9, #12
    b .l409_71
.l409_20:
    ldp w9, w13, [x2, #24]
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
    add w9, w13, w9
    cmn w9, #4
    b.gt .l409_72
    mov x10, #55051
    add x0, x12, #1899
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
    b.eq .l409_73
    mov w10, wzr
    b .l409_74
.l409_44:
    cmp w8, #77
    b.eq .l409_75
    cmp w8, #80
    b.ne .l409_21
    ldr w8, [x2, #8]
    adrp x9, .l409_76
    add x9, x9, :lo12:.l409_76
    mov w22, wzr
    cmp w8, #11
    adrp x8, .l409_77
    add x8, x8, :lo12:.l409_77
    csel x9, x9, x8, gt
    b .l409_53
.l409_48:
    cmp w8, #109
    b.eq .l409_78
    cmp w8, #110
    b.ne .l409_21
    adrp x9, .l409_79
    add x9, x9, :lo12:.l409_79
    b .l409_53
.l409_31:
    ldr w9, [x2, #24]
    adrp x11, __lasm_days
    add x11, x11, :lo12:__lasm_days
    umaddl x11, w9, w24, x11
    cmp w9, #7
.l409_71:
    adrp x9, .l409_80
    add x9, x9, :lo12:.l409_80
    sub w8, w8, #97
    csel x9, x11, x9, lo
    cmp w8, #7
    orr w22, w22, w10
    b.hi .l409_53
    lsl w8, w28, w8
    mov w10, #131
    tst w8, w10
    b.eq .l409_53
    mov w10, #3
    b .l409_81
.l409_47:
    adrp x23, .l409_82
    add x23, x23, :lo12:.l409_82
    b .l409_70
.l409_56:
    adrp x23, .l409_83
    add x23, x23, :lo12:.l409_83
    b .l409_70
.l409_72:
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
    b.eq .l409_84
    mov w10, wzr
    b .l409_85
.l409_35:
    adrp x23, .l409_86
    add x23, x23, :lo12:.l409_86
    b .l409_70
.l409_42:
    ldrsw x8, [x2, #28]
    mov w9, #48
    add x0, x8, #1
    mov w8, #3
    b .l409_87
.l409_45:
    adrp x23, .l409_88
    add x23, x23, :lo12:.l409_88
    b .l409_70
.l409_49:
    ldr w8, [x2, #8]
    tst w11, #0x1
    adrp x9, .l409_76
    add x9, x9, :lo12:.l409_76
    adrp x10, .l409_89
    add x10, x10, :lo12:.l409_89
    csel x9, x10, x9, ne
    adrp x10, .l409_77
    add x10, x10, :lo12:.l409_77
    adrp x11, .l409_90
    add x11, x11, :lo12:.l409_90
    csel x10, x11, x10, ne
    cmp w8, #11
    csel x9, x9, x10, gt
    b .l409_53
.l409_36:
    ldrsw x0, [x2, #12]
    b .l409_91
.l409_43:
    mov w9, #32
.l409_39:
    ldrsw x0, [x2, #8]
    b .l409_37
.l409_19:
    ldp w9, w8, [x2, #24]
    sub w8, w8, w9
    mov w9, #9363
    add w8, w8, #7
    movk w9, #37449, lsl #16
    smull x9, w8, w9
.l409_22:
    lsr x9, x9, #32
    add w8, w9, w8
    asr w9, w8, #2
    add w8, w9, w8, lsr #31
    sxtw x0, w8
    b .l409_91
.l409_26:
    adrp x9, .l409_92
    add x9, x9, :lo12:.l409_92
.l409_53:
    mov w10, #100
.l409_81:
    mov x8, xzr
.l409_93:
    ldrb w11, [x9, x8]
    cbz w11, .l409_94
    add x8, x8, #1
    cmp x10, x8
    b.ne .l409_93
    mov w8, w10
.l409_94:
    subs w10, w29, w8
    b.le .l409_95
    cmp w20, #43
    ldr x12, [x21, #16]
    ccmp w20, w18, #4, ne
    csel w11, w18, w3, eq
.l409_96:
    ldr x13, [x21, #8]
    cmp x12, x13
    b.hs .l409_97
    ldr x13, [x21]
    strb w11, [x13, x12]
    ldr x12, [x21, #16]
.l409_97:
    add x12, x12, #1
    subs w10, w10, #1
    str x12, [x21, #16]
    b.ne .l409_96
.l409_95:
    cbz w8, .l409_4
    mov w8, w8
.l409_98:
    ldp x11, x10, [x21, #8]
    cmp x10, x11
    b.hs .l409_99
    ldrb w11, [x9]
    sub w12, w11, #97
    sub w13, w11, #32
    cmp w12, #26
    ldr x12, [x21]
    ccmp w22, #0, #4, lo
    csel w11, w13, w11, ne
    strb w11, [x12, x10]
    ldr x10, [x21, #16]
.l409_99:
    add x10, x10, #1
    subs x8, x8, #1
    add x9, x9, #1
    str x10, [x21, #16]
    b.ne .l409_98
    b .l409_4
.l409_67:
    sub x19, x19, #1
.l409_21:
    cmp x1, x19
    b.hi .l409_4
    ldr x8, [x21, #16]
.l409_100:
    ldr x9, [x21, #8]
    cmp x8, x9
    b.hs .l409_101
    ldr x9, [x21]
    ldrb w10, [x1]
    strb w10, [x9, x8]
    ldr x8, [x21, #16]
.l409_101:
    add x1, x1, #1
    add x8, x8, #1
    cmp x1, x19
    str x8, [x21, #16]
    b.ls .l409_100
    b .l409_4
.l409_46:
    ldrsw x0, [x2]
    b .l409_37
.l409_50:
    adrp x23, .l409_102
    add x23, x23, :lo12:.l409_102
.l409_70:
    stp xzr, xzr, [sp, #16]
    str xzr, [sp, #32]
    cbz w29, .l409_103
    ldr x2, [sp, #8]
    add x0, sp, #16
    mov x1, x23
    mov w3, w22
    bl __lasm_date_text
    sxtw x8, w29
    ldr x9, [sp, #32]
    mov w12, #32
    mov w11, #48
    sub x10, x8, x9
    cmp x10, #1
    b.lt .l409_103
    cmp w20, #43
    ldr x9, [x21, #16]
    add x10, x10, #1
    ccmp w20, w11, #4, ne
    csel w8, w11, w12, eq
.l409_104:
    ldr x11, [x21, #8]
    cmp x9, x11
    b.hs .l409_105
    ldr x11, [x21]
    strb w8, [x11, x9]
    ldr x9, [x21, #16]
.l409_105:
    sub x10, x10, #1
    add x9, x9, #1
    cmp x10, #1
    str x9, [x21, #16]
    b.gt .l409_104
.l409_103:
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
    b .l409_4
.l409_27:
    ldr w8, [x2, #24]
    mov w9, #9363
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
.l409_28:
    mov w9, #48
.l409_51:
    mov w8, #1
    b .l409_87
.l409_57:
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
    b .l409_91
.l409_75:
    ldrsw x0, [x2, #4]
    b .l409_37
.l409_78:
    ldrsw x8, [x2, #16]
    add x0, x8, #1
.l409_91:
    mov w9, #48
.l409_37:
    mov w8, #2
.l409_87:
    asr x11, x0, #63
    cmp x0, #0
    mov x12, xzr
    cneg x14, x0, mi
    mov w15, #1
.l409_106:
    umulh x10, x14, x4
    mov x13, x12
    cmp x14, #9
    add x12, x12, #1
    lsr x16, x10, #3
    mov w10, w15
    add w15, w15, #1
    msub w17, w16, w24, w14
    orr w14, w17, #0x30
    strb w14, [x25, x13]
    mov x14, x16
    b.hi .l409_106
    cmp w20, #45
    csel w14, wzr, w8, eq
    ccmp w20, w5, #4, ne
    csel w8, w3, w18, eq
    cmp w20, #0
    csel w9, w9, w8, eq
    cmp w29, w14
    ldr x8, [x21, #16]
    csel w14, w29, w14, gt
    tbz x0, #63, .l409_107
    cmp w9, #48
    b.ne .l409_107
    ldr x15, [x21, #8]
    cmp x8, x15
    b.hs .l409_108
    ldr x15, [x21]
    mov w16, #45
    strb w16, [x15, x8]
    ldr x8, [x21, #16]
.l409_108:
    add x8, x8, #1
    str x8, [x21, #16]
.l409_107:
    add x15, x14, x11
    sub x12, x15, x12
    cmp w12, #1
    b.lt .l409_109
    sub w11, w11, w13
    add w11, w14, w11
.l409_110:
    ldr x12, [x21, #8]
    cmp x8, x12
    b.hs .l409_111
    ldr x12, [x21]
    strb w9, [x12, x8]
    ldr x8, [x21, #16]
.l409_111:
    sub w11, w11, #1
    add x8, x8, #1
    cmp w11, #1
    str x8, [x21, #16]
    b.hi .l409_110
.l409_109:
    tbz x0, #63, .l409_112
    cmp w9, #48
    b.eq .l409_112
    ldr x9, [x21, #8]
    cmp x8, x9
    b.hs .l409_113
    ldr x9, [x21]
    mov w11, #45
    strb w11, [x9, x8]
    ldr x8, [x21, #16]
.l409_113:
    add x8, x8, #1
    str x8, [x21, #16]
.l409_112:
    sxtw x9, w10
    sub x9, x9, #1
.l409_114:
    ldr x10, [x21, #8]
    cmp x8, x10
    b.hs .l409_115
    ldr x10, [x21]
    ldrb w11, [x25, x9]
    strb w11, [x10, x8]
    ldr x8, [x21, #16]
.l409_115:
    add x8, x8, #1
    mov w10, w9
    sub x9, x9, #1
    str x8, [x21, #16]
    cbnz w10, .l409_114
.l409_4:
    add x1, x19, #1
    b .l409_0
.l409_73:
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
.l409_74:
    add w9, w9, w10
    add w9, w9, #368
    b .l409_116
.l409_84:
    mov w11, #1308
    mov w13, #23593
    tst w10, #0xc
    madd w11, w10, w13, w11
    mov w10, #654
    lsl w13, w11, #14
    bfxil w13, w11, #2, #14
    and w11, w13, #0xffff
    ccmp w11, w10, #2, ne
    cset w10, hi
.l409_85:
    mov w11, #362
    add x12, x12, #1901
    orr w10, w10, w11
    add w11, w9, #3
    cmp w9, w10
    csel x0, x0, x12, lt
    csel w9, w11, wzr, lt
.l409_116:
    cmp w8, #71
    b.eq .l409_117
    cmp w8, #86
    b.ne .l409_118
    mov w10, #9363
    movk w10, #37449, lsl #16
    smull x10, w9, w10
    lsr x10, x10, #32
    add w9, w10, w9
    asr w10, w9, #2
    add w9, w10, w9, lsr #31
    add w9, w9, #1
    sxtw x0, w9
    b .l409_117
.l409_118:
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
.l409_117:
    cmp w8, #71
    mov w9, #48
    cinc w8, w28, ne
    b .l409_87
.l409_63:
    cmp w9, #4
    b.hi .l409_4
    b .l409_66
.l409_61:
    mov w9, #1
.l409_66:
    and x9, x9, #0xffffffff
.l409_119:
    ldr x10, [x21, #8]
    cmp x8, x10
    b.hs .l409_120
    ldr x10, [x21]
    ldrb w11, [x25, x9]
    strb w11, [x10, x8]
    ldr x8, [x21, #16]
.l409_120:
    add x9, x9, #1
    add x8, x8, #1
    cmp x9, #5
    str x8, [x21, #16]
    b.ne .l409_119
    b .l409_4
.l409_2:
    ldp x20, x19, [sp, #160]
    ldp x22, x21, [sp, #144]
    ldp x24, x23, [sp, #128]
    ldp x26, x25, [sp, #112]
    ldp x28, x27, [sp, #96]
    ldp x29, x30, [sp, #80]
    add sp, sp, #176
    ret
    .section .rodata
.l409_52:
    .zero 1
.l409_54:
    .asciz "gmt"
.l409_55:
    .asciz "utc"
.l409_68:
    .asciz "%"
.l409_69:
    .asciz "%Y-%m-%d"
.l409_76:
    .asciz "pm"
.l409_77:
    .asciz "am"
.l409_79:
    .asciz "\n"
.l409_80:
    .asciz "?"
.l409_82:
    .asciz "%H:%M:%S"
.l409_83:
    .asciz "%m/%d/%y"
.l409_86:
    .asciz "%a %b %e %H:%M:%S %Y"
.l409_88:
    .asciz "%H:%M"
.l409_89:
    .asciz "PM"
.l409_90:
    .asciz "AM"
.l409_92:
    .asciz "\t"
.l409_102:
    .asciz "%I:%M:%S %p"
    .balign 4

strftime:
    sub sp, sp, #64
    stp x20, x19, [sp, #48]
    mov x20, x1
    mov x19, x0
    stp x0, x1, [sp, #8]
    add x0, sp, #8
    mov x1, x2
    mov x2, x3
    mov w3, wzr
    stp xzr, x30, [sp, #24]
    bl __lasm_date_text
    ldr x8, [sp, #24]
    mov x0, xzr
    cmp x8, x20
    b.hs .l410_0
    mov x0, x8
    strb wzr, [x19, x8]
.l410_0:
    ldp x20, x19, [sp, #48]
    ldr x30, [sp, #32]
    add sp, sp, #64
    ret

asctime_r:
    sub sp, sp, #48
    mov w8, #26
    stp x30, x19, [sp, #32]
    mov x19, x1
    mov x2, x0
    stp x1, x8, [sp, #8]
    adrp x1, .l411_0
    add x1, x1, :lo12:.l411_0
    add x0, sp, #8
    mov w3, wzr
    str xzr, [sp, #24]
    bl __lasm_date_text
    ldr x8, [sp, #24]
    cmp x8, #25
    b.hi .l411_1
    strb wzr, [x19, x8]
.l411_1:
    mov x0, x19
    ldp x30, x19, [sp, #32]
    add sp, sp, #48
    ret
    .section .rodata
.l411_0:
    .asciz "%a %b %e %H:%M:%S %Y\n"
    .balign 4

asctime:
    adrp x1, __lasm_date_line
    add x1, x1, :lo12:__lasm_date_line
    b asctime_r

ctime_r:
    sub sp, sp, #80
    ldr x0, [x0]
    stp x30, x19, [sp, #64]
    mov x19, x1
    adrp x8, .l413_0
    add x8, x8, :lo12:.l413_0
    add x1, sp, #8
    stp xzr, x8, [sp, #48]
    bl __lasm_split
    cbz x0, .l413_1
    add x0, sp, #8
    mov x1, x19
    bl asctime_r
    b .l413_2
.l413_1:
    mov x19, xzr
.l413_2:
    mov x0, x19
    ldp x30, x19, [sp, #64]
    add sp, sp, #80
    ret
    .section .rodata
.l413_0:
    .asciz "UTC"
    .balign 4

ctime:
    adrp x1, __lasm_date_line
    add x1, x1, :lo12:__lasm_date_line
    b ctime_r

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
    b.lt .l419_0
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
    b .l419_1
.l419_0:
    cmn w0, #1023
    b.gt .l419_1
    mov x8, #243194379878006784
    cmn w0, #1992
    fmov d1, x8
    fmul d0, d0, d1
    b.hi .l419_2
    fmov d1, x8
    add w8, w0, #1938
    cmn w0, #2960
    mov w9, #-1022
    csel w0, w9, w8, lo
    fmul d0, d0, d1
    b .l419_1
.l419_2:
    add w0, w0, #969
.l419_1:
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
    b.vs .l424_0
    adrp x8, .l424_1
    ldr d2, [x8, :lo12:.l424_1]
    fcmp d0, d2
    b.le .l424_2
    mov x8, #9218868437227405312
    fmov d2, x8
    b .l424_3
.l424_2:
    adrp x8, .l424_4
    movi d2, #0000000000000000
    ldr d3, [x8, :lo12:.l424_4]
    fcmp d0, d3
    b.pl .l424_5
.l424_3:
    fmov d0, d2
    ret
.l424_5:
    adrp x8, .l424_6
    adrp x9, __lasm_exp_table
    add x9, x9, :lo12:__lasm_exp_table
    ldr d2, [x8, :lo12:.l424_6]
    adrp x8, .l424_7
    ldr d5, [x8, :lo12:.l424_7]
    adrp x8, .l424_8
    fmul d3, d0, d2
    fmov d2, #0.50000000
    ldr d6, [x8, :lo12:.l424_8]
    adrp x8, .l424_9
    ldr d17, [x8, :lo12:.l424_9]
    adrp x8, .l424_10
    fadd d3, d3, d2
    frintm d4, d3
    fmul d5, d4, d5
    fmul d6, d4, d6
    fmul d4, d4, d17
    fadd d0, d0, d5
    fadd d1, d1, d4
    ldr d4, [x8, :lo12:.l424_10]
    adrp x8, .l424_11
    fadd d5, d6, d0
    fsub d7, d5, d0
    fsub d16, d5, d7
    fsub d6, d6, d7
    fsub d0, d0, d16
    fadd d0, d6, d0
    ldr d6, [x8, :lo12:.l424_11]
    adrp x8, .l424_12
    fadd d0, d1, d0
    fadd d1, d5, d0
    fmul d4, d1, d4
    fsub d5, d5, d1
    fadd d4, d4, d6
    ldr d6, [x8, :lo12:.l424_12]
    adrp x8, .l424_13
    fadd d0, d0, d5
    fmul d4, d1, d4
    fadd d4, d4, d6
    ldr d6, [x8, :lo12:.l424_13]
    adrp x8, .l424_14
    fmul d4, d1, d4
    fadd d4, d4, d6
    ldr d6, [x8, :lo12:.l424_14]
    fcvtms w8, d3
    fmul d4, d1, d4
    and w10, w8, #0x1f
    asr w0, w8, #5
    add x9, x9, w10, uxtw #4
    adrp x10, .l424_15
    cmn w0, #1022
    fadd d4, d4, d6
    fmul d6, d1, d1
    fmul d4, d1, d4
    fadd d4, d4, d2
    fmul d4, d6, d4
    ldp d5, d6, [x9]
    fadd d0, d0, d4
    ldr d4, [x10, :lo12:.l424_15]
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
    b.gt .l424_16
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
    b.le .l424_17
    fadd d0, d0, d1
    b scalbn
.l424_17:
    fmov d2, #-0.50000000
    fmul d2, d0, d2
    fcmp d3, d2
    b.pl .l424_18
    fsub d0, d1, d0
.l424_16:
    b scalbn
.l424_18:
    fmov d0, d1
    b scalbn
.l424_0:
    fmov d2, d0
    b .l424_3
    .section .rodata
    .balign 8
.l424_1:
    .xword 0x4086300000000000
.l424_4:
    .xword 0xc087500000000000
.l424_6:
    .xword 0x40471547652b82fe
.l424_7:
    .xword 0xbf962e42fee00000
.l424_8:
    .xword 0xbd9a39ef35600000
.l424_9:
    .xword 0xbb993c7673007e5f
.l424_10:
    .xword 0x3f2a01a01a01a01a
.l424_11:
    .xword 0x3f56c16c16c16c17
.l424_12:
    .xword 0x3f81111111111111
.l424_13:
    .xword 0x3fa5555555555555
.l424_14:
    .xword 0x3fc5555555555555
.l424_15:
    .xword 0x41a0000002000000
    .balign 4

exp:
    movi d1, #0000000000000000
    b __lasm_exp

exp2:
    str d8, [sp, #-16]!
    fabs d1, d0
    adrp x8, .l426_0
    str x30, [sp, #8]
    ldr d2, [x8, :lo12:.l426_0]
    fcmp d1, d2
    b.le .l426_1
    movi d1, #0000000000000000
.l426_2:
    ldr x30, [sp, #8]
    ldr d8, [sp], #16
    b __lasm_exp
.l426_1:
    frintm d1, d0
    fcmp d1, d0
    b.ne .l426_3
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
.l426_3:
    fmov d1, #0.50000000
    adrp x8, .l426_4
    fadd d1, d0, d1
    frintm d8, d1
    ldr d1, [x8, :lo12:.l426_4]
    fcmp d8, d1
    b.le .l426_5
    fsub d0, d0, d8
    adrp x8, .l426_6
    adrp x9, .l426_7
    ldr d1, [x8, :lo12:.l426_6]
    adrp x8, .l426_8
    ldr d3, [x9, :lo12:.l426_7]
    fmul d1, d0, d1
    fsub d2, d1, d0
    fsub d1, d1, d2
    ldr d2, [x8, :lo12:.l426_8]
    adrp x8, .l426_9
    ldr d5, [x8, :lo12:.l426_9]
    adrp x8, .l426_10
    fmul d2, d0, d2
    fmul d4, d1, d3
    fmul d6, d1, d5
    fsub d1, d0, d1
    fsub d4, d4, d2
    fmul d3, d1, d3
    fmul d1, d1, d5
    fsub d4, d4, d6
    ldr d6, [x8, :lo12:.l426_10]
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
.l426_5:
    adrp x8, .l426_6
    adrp x9, .l426_7
    ldr d1, [x8, :lo12:.l426_6]
    adrp x8, .l426_8
    ldr d3, [x9, :lo12:.l426_7]
    fmul d1, d0, d1
    fsub d2, d1, d0
    fsub d1, d1, d2
    ldr d2, [x8, :lo12:.l426_8]
    adrp x8, .l426_9
    ldr d5, [x8, :lo12:.l426_9]
    adrp x8, .l426_10
    fmul d2, d0, d2
    fmul d4, d1, d3
    fsub d6, d0, d1
    fmul d1, d1, d5
    fsub d4, d4, d2
    fmul d3, d6, d3
    fsub d1, d4, d1
    ldr d4, [x8, :lo12:.l426_10]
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
    b .l426_2
    .section .rodata
    .balign 8
.l426_0:
    .xword 0x4091300000000000
.l426_4:
    .xword 0xc08fe00000000000
.l426_6:
    .xword 0x41a0000002000000
.l426_7:
    .xword 0x3fe62e4300000000
.l426_8:
    .xword 0x3fe62e42fefa39ef
.l426_9:
    .xword 0x3e205c6110000000
.l426_10:
    .xword 0x3c7abc9e3b39803f
    .balign 4

exp10:
    fabs d1, d0
    mov x8, #4645744490609377280
    fmov d2, x8
    fcmp d1, d2
    b.le .l427_0
    fmov d1, #3.00000000
    fmul d0, d0, d1
    movi d1, #0000000000000000
    b __lasm_exp
.l427_0:
    adrp x8, .l427_1
    adrp x9, .l427_2
    ldr d1, [x8, :lo12:.l427_1]
    adrp x8, .l427_3
    ldr d3, [x9, :lo12:.l427_2]
    fmul d1, d0, d1
    fsub d2, d1, d0
    fsub d1, d1, d2
    ldr d2, [x8, :lo12:.l427_3]
    adrp x8, .l427_4
    ldr d5, [x8, :lo12:.l427_4]
    adrp x8, .l427_5
    fmul d2, d0, d2
    fmul d4, d1, d3
    fsub d6, d0, d1
    fmul d1, d1, d5
    fsub d4, d4, d2
    fmul d3, d6, d3
    fadd d1, d1, d4
    ldr d4, [x8, :lo12:.l427_5]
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
.l427_1:
    .xword 0x41a0000002000000
.l427_2:
    .xword 0x40026bb1b8000000
    .balign 8
.l427_3:
    .xword 0x40026bb1bbb55516
.l427_4:
    .xword 0x3e5daaa8b0000000
.l427_5:
    .xword 0xbcaf48ad494ea3e9
    .balign 4

__lasm_expm1:
    adrp x8, .l428_0
    fmov d2, #0.50000000
    movi d17, #0000000000000000
    ldr d1, [x8, :lo12:.l428_0]
    adrp x8, .l428_1
    adrp x9, __lasm_exp_table
    add x9, x9, :lo12:__lasm_exp_table
    ldr d4, [x8, :lo12:.l428_1]
    adrp x8, .l428_2
    fmul d1, d0, d1
    ldr d5, [x8, :lo12:.l428_2]
    adrp x8, .l428_3
    ldr d16, [x8, :lo12:.l428_3]
    adrp x8, .l428_4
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
    ldr d5, [x8, :lo12:.l428_4]
    adrp x8, .l428_5
    ldr d6, [x8, :lo12:.l428_5]
    adrp x8, .l428_6
    fadd d3, d3, d0
    fadd d0, d4, d3
    fmul d5, d0, d5
    fsub d4, d4, d0
    fadd d5, d5, d6
    ldr d6, [x8, :lo12:.l428_6]
    adrp x8, .l428_7
    fadd d3, d3, d4
    fmul d5, d0, d5
    fadd d5, d5, d6
    ldr d6, [x8, :lo12:.l428_7]
    adrp x8, .l428_8
    fmul d5, d0, d5
    fadd d5, d5, d6
    ldr d6, [x8, :lo12:.l428_8]
    fcvtms w8, d1
    fmul d5, d0, d5
    and w10, w8, #0x1f
    lsr w8, w8, #5
    add x9, x9, w10, uxtw #4
    adrp x10, .l428_9
    add w8, w8, #1023
    lsl x8, x8, #52
    fadd d5, d5, d6
    fmul d6, d0, d0
    fmul d5, d0, d5
    fadd d2, d5, d2
    ldp d4, d5, [x9]
    fmul d2, d6, d2
    fadd d1, d3, d2
    ldr d3, [x10, :lo12:.l428_9]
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
.l428_0:
    .xword 0x40471547652b82fe
.l428_1:
    .xword 0xbf962e42fee00000
.l428_2:
    .xword 0xbd9a39ef35600000
.l428_3:
    .xword 0xbb993c7673007e5f
.l428_4:
    .xword 0x3f2a01a01a01a01a
.l428_5:
    .xword 0x3f56c16c16c16c17
.l428_6:
    .xword 0x3f81111111111111
.l428_7:
    .xword 0x3fa5555555555555
.l428_8:
    .xword 0x3fc5555555555555
.l428_9:
    .xword 0x41a0000002000000
    .balign 4

expm1:
    fmov d1, d0
    fcmp d0, #0.0
    b.eq .l429_0
    b.vs .l429_0
    fabs d2, d0
    mov x8, #4363988038922010624
    fmov d1, x8
    fcmp d2, d1
    b.pl .l429_1
    fmov d1, d0
.l429_0:
    fmov d0, d1
    ret
.l429_1:
    adrp x8, .l429_2
    ldr d1, [x8, :lo12:.l429_2]
    fcmp d0, d1
    b.le .l429_3
    movi d1, #0000000000000000
    b __lasm_exp
.l429_3:
    mov x8, #-4592545720011063296
    fmov d1, x8
    fcmp d0, d1
    fmov d1, #-1.00000000
    b.mi .l429_0
    adrp x8, .l429_4
    ldr d1, [x8, :lo12:.l429_4]
    fcmp d2, d1
    b.pl .l429_5
    adrp x8, .l429_6
    fmov d3, #0.50000000
    ldr d1, [x8, :lo12:.l429_6]
    adrp x8, .l429_7
    ldr d2, [x8, :lo12:.l429_7]
    adrp x8, .l429_8
    fmul d1, d0, d1
    fadd d1, d1, d2
    ldr d2, [x8, :lo12:.l429_8]
    adrp x8, .l429_9
    ldr d4, [x8, :lo12:.l429_9]
    adrp x8, .l429_10
    ldr d5, [x8, :lo12:.l429_10]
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
    b .l429_0
.l429_5:
    str x30, [sp, #-16]!
    bl __lasm_expm1
    fmov d1, d0
    ldr x30, [sp], #16
    b .l429_0
    .section .rodata
    .balign 8
.l429_2:
    .xword 0x4086280000000000
.l429_4:
    .xword 0x3f761e4f765fd8ae
.l429_6:
    .xword 0x3f2a01a01a01a01a
.l429_7:
    .xword 0x3f56c16c16c16c17
.l429_8:
    .xword 0x3f81111111111111
.l429_9:
    .xword 0x3fa5555555555555
.l429_10:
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
    adrp x11, .l430_0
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
    adrp x9, .l430_1
    fadd d5, d5, d16
    fmul d1, d1, d3
    fadd d4, d4, d5
    fmov d5, #0.12500000
    fadd d3, d1, d4
    ldr d4, [x11, :lo12:.l430_0]
    adrp x11, .l430_2
    fadd d1, d2, d3
    fmul d4, d1, d4
    fmul d17, d1, d1
    fsub d2, d2, d1
    fadd d4, d4, d5
    ldr d5, [x11, :lo12:.l430_2]
    adrp x11, .l430_3
    fadd d2, d3, d2
    fmul d4, d1, d4
    fsub d4, d5, d4
    ldr d5, [x11, :lo12:.l430_3]
    adrp x11, .l430_4
    fmul d4, d1, d4
    fsub d4, d5, d4
    ldr d5, [x11, :lo12:.l430_4]
    adrp x11, .l430_5
    ldr d6, [x11, :lo12:.l430_5]
    fmul d5, d1, d5
    fmul d4, d1, d4
    fsub d16, d5, d1
    fsub d4, d6, d4
    ldr d6, [x9, :lo12:.l430_1]
    adrp x9, .l430_6
    ldr d24, [x9, :lo12:.l430_6]
    adrp x9, .l430_7
    fmul d6, d7, d6
    fsub d5, d5, d16
    fmov d16, #0.25000000
    ldr d27, [x9, :lo12:.l430_7]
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
.l430_0:
    .xword 0xbfbc71c71c71c71c
.l430_1:
    .xword 0x3fe62e42fefa2000
.l430_2:
    .xword 0x3fc2492492492492
.l430_3:
    .xword 0x3fc5555555555555
    .balign 8
.l430_4:
    .xword 0x41a0000002000000
.l430_5:
    .xword 0x3fc999999999999a
.l430_6:
    .xword 0x3fd5555555555555
.l430_7:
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
    b.hs .l431_0
    str x30, [sp, #-16]!
    movi d1, #0000000000000000
    bl __lasm_log
    ldr x30, [sp], #16
    ret
.l431_0:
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
    b.hs .l432_0
    str x30, [sp, #-16]!
    movi d1, #0000000000000000
    bl __lasm_log
    adrp x8, .l432_1
    adrp x9, .l432_2
    ldr d2, [x8, :lo12:.l432_1]
    adrp x8, .l432_3
    ldr d4, [x9, :lo12:.l432_2]
    fmul d2, d0, d2
    fsub d3, d2, d0
    fsub d2, d2, d3
    ldr d3, [x8, :lo12:.l432_3]
    adrp x8, .l432_4
    ldr d7, [x8, :lo12:.l432_4]
    adrp x8, .l432_5
    fmul d5, d0, d3
    fmul d1, d1, d3
    fmul d6, d2, d4
    fsub d16, d0, d2
    fmul d2, d2, d7
    fsub d6, d6, d5
    fmul d4, d16, d4
    fmul d7, d16, d7
    fsub d2, d6, d2
    ldr d6, [x8, :lo12:.l432_5]
    fmul d0, d0, d6
    fadd d2, d4, d2
    fadd d0, d0, d1
    fsub d2, d2, d7
    fadd d0, d0, d2
    fadd d0, d5, d0
    ldr x30, [sp], #16
    ret
.l432_0:
    mov x8, #9221120237041090560
    fcmp d0, #0.0
    fmov d1, x8
    mov x8, #-4503599627370496
    fcsel d0, d1, d0, mi
    fmov d1, x8
    fcsel d0, d1, d0, eq
    ret
    .section .rodata
.l432_1:
    .xword 0x41a0000002000000
.l432_2:
    .xword 0x3ff7154768000000
    .balign 8
.l432_3:
    .xword 0x3ff71547652b82fe
.l432_4:
    .xword 0x3e46a3e810000000
.l432_5:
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
    b.hs .l433_0
    str x30, [sp, #-16]!
    movi d1, #0000000000000000
    bl __lasm_log
    adrp x8, .l433_1
    adrp x9, .l433_2
    ldr d2, [x8, :lo12:.l433_1]
    adrp x8, .l433_3
    ldr d4, [x9, :lo12:.l433_2]
    fmul d2, d0, d2
    fsub d3, d2, d0
    fsub d2, d2, d3
    ldr d3, [x8, :lo12:.l433_3]
    adrp x8, .l433_4
    ldr d7, [x8, :lo12:.l433_4]
    adrp x8, .l433_5
    fmul d5, d0, d3
    fmul d1, d1, d3
    fmul d6, d2, d4
    fsub d16, d0, d2
    fmul d2, d2, d7
    fsub d6, d6, d5
    fmul d4, d16, d4
    fmul d7, d16, d7
    fsub d2, d6, d2
    ldr d6, [x8, :lo12:.l433_5]
    fmul d0, d0, d6
    fadd d2, d4, d2
    fadd d0, d0, d1
    fsub d2, d2, d7
    fadd d0, d0, d2
    fadd d0, d5, d0
    ldr x30, [sp], #16
    ret
.l433_0:
    mov x8, #9221120237041090560
    fcmp d0, #0.0
    fmov d1, x8
    mov x8, #-4503599627370496
    fcsel d0, d1, d0, mi
    fmov d1, x8
    fcsel d0, d1, d0, eq
    ret
    .section .rodata
.l433_1:
    .xword 0x41a0000002000000
.l433_2:
    .xword 0x3fdbcb7b18000000
    .balign 8
.l433_3:
    .xword 0x3fdbcb7b1526e50e
.l433_4:
    .xword 0x3e26c8d790000000
.l433_5:
    .xword 0x3c695355baaafad3
    .balign 4

log1p:
    mov x8, #9218868437227405312
    fmov d1, x8
    fcmp d0, d1
    b.eq .l434_0
    b.vs .l434_0
    fabs d1, d0
    mov x8, #4363988038922010624
    fmov d2, x8
    fcmp d1, d2
    b.mi .l434_0
    fmov d1, #-1.00000000
    fcmp d0, d1
    b.ls .l434_1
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
.l434_0:
    ret
.l434_1:
    mov x8, #9221120237041090560
    mov x9, #-4503599627370496
    fmov d0, x8
    fmov d1, x9
    fcsel d0, d1, d0, eq
    ret

pow:
    fmov d2, #1.00000000
    fcmp d0, d2
    b.eq .l435_0
    sub sp, sp, #48
    stp d9, d8, [sp, #16]
    fmov d8, d1
    fcmp d1, #0.0
    stp x30, x19, [sp, #32]
    b.eq .l435_1
    fmov d3, d0
    fcmp d0, d8
    b.vs .l435_2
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
    b.pl .l435_3
    cbz w8, .l435_3
    fcvtzs x9, d8
    and w19, w9, #0x1
.l435_3:
    mov x9, #9218868437227405312
    fabs d0, d3
    fmov d1, x9
    fcmp d2, d1
    b.ne .l435_4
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
    b .l435_1
.l435_4:
    fcmp d3, #0.0
    b.eq .l435_5
    fmov d1, x9
    fcmp d0, d1
    b.eq .l435_5
    fcmp d3, #0.0
    eor w8, w8, #0x1
    csel w8, wzr, w8, pl
    tbnz w8, #0, .l435_6
    fmov d1, #1.00000000
    fcmp d0, d1
    b.eq .l435_7
    mov x8, #4899916394579099648
    fmov d1, x8
    fcmp d2, d1
    b.le .l435_8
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
    b .l435_7
.l435_5:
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
    b .l435_1
.l435_6:
    mov x8, #9221120237041090560
    fmov d2, x8
    b .l435_1
.l435_8:
    movi d1, #0000000000000000
    movi d9, #0000000000000000
    str q3, [sp]
    bl __lasm_log
    adrp x8, .l435_9
    fmul d1, d1, d8
    ldr d2, [x8, :lo12:.l435_9]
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
.l435_7:
    fcmp d3, #0.0
    fneg d0, d1
    cset w8, mi
    tst w8, w19
    fcsel d2, d0, d1, ne
.l435_1:
    ldp x30, x19, [sp, #32]
    ldp d9, d8, [sp, #16]
    add sp, sp, #48
.l435_0:
    fmov d0, d2
    ret
.l435_2:
    fadd d2, d3, d8
    b .l435_1
    .section .rodata
    .balign 8
.l435_9:
    .xword 0x41a0000002000000
    .balign 4

cbrt:
    fmov d2, d0
    fcmp d0, #0.0
    b.eq .l436_0
    fabs d0, d2
    mov x8, #9218868437227405312
    fmov d1, x8
    fcmp d0, d1
    b.pl .l436_0
    sub sp, sp, #32
    movi d1, #0000000000000000
    str x30, [sp, #16]
    str q2, [sp]
    bl __lasm_log
    adrp x8, .l436_1
    adrp x9, .l436_2
    ldr d2, [x8, :lo12:.l436_1]
    adrp x8, .l436_3
    ldr d4, [x9, :lo12:.l436_2]
    fmul d2, d0, d2
    fsub d3, d2, d0
    fsub d2, d2, d3
    ldr d3, [x8, :lo12:.l436_3]
    adrp x8, .l436_4
    ldr d7, [x8, :lo12:.l436_4]
    adrp x8, .l436_5
    fmul d5, d0, d3
    fmul d1, d1, d3
    fmul d6, d2, d4
    fsub d16, d0, d2
    fmul d2, d2, d7
    fsub d6, d6, d5
    fmul d4, d16, d4
    fmul d7, d16, d7
    fsub d2, d6, d2
    ldr d6, [x8, :lo12:.l436_5]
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
.l436_0:
    fmov d0, d2
    ret
    .section .rodata
.l436_1:
    .xword 0x41a0000002000000
.l436_2:
    .xword 0x3fd5555558000000
    .balign 8
.l436_3:
    .xword 0x3fd5555555555555
.l436_4:
    .xword 0x3e25555558000000
.l436_5:
    .xword 0x3c75555555555555
    .balign 4

__lasm_half_exp:
    adrp x8, .l437_0
    fmov d2, #0.50000000
    movi d17, #0000000000000000
    ldr d1, [x8, :lo12:.l437_0]
    adrp x8, .l437_1
    adrp x9, __lasm_exp_table
    add x9, x9, :lo12:__lasm_exp_table
    ldr d4, [x8, :lo12:.l437_1]
    adrp x8, .l437_2
    fmul d1, d0, d1
    ldr d5, [x8, :lo12:.l437_2]
    adrp x8, .l437_3
    ldr d16, [x8, :lo12:.l437_3]
    adrp x8, .l437_4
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
    ldr d5, [x8, :lo12:.l437_4]
    adrp x8, .l437_5
    ldr d6, [x8, :lo12:.l437_5]
    adrp x8, .l437_6
    fadd d0, d3, d0
    fadd d3, d4, d0
    fmul d5, d3, d5
    fsub d4, d4, d3
    fadd d5, d5, d6
    ldr d6, [x8, :lo12:.l437_6]
    adrp x8, .l437_7
    fadd d0, d0, d4
    fmul d5, d3, d5
    fadd d5, d5, d6
    ldr d6, [x8, :lo12:.l437_7]
    adrp x8, .l437_8
    fmul d5, d3, d5
    fadd d5, d5, d6
    ldr d6, [x8, :lo12:.l437_8]
    fcvtms w8, d1
    fmul d5, d3, d5
    and w10, w8, #0x1f
    asr w8, w8, #5
    add x9, x9, w10, uxtw #4
    adrp x10, .l437_9
    sub w0, w8, #1
    fadd d5, d5, d6
    fmul d6, d3, d3
    fmul d5, d3, d5
    fadd d2, d5, d2
    ldp d4, d5, [x9]
    fmul d2, d6, d2
    fadd d0, d0, d2
    ldr d2, [x10, :lo12:.l437_9]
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
.l437_0:
    .xword 0x40471547652b82fe
.l437_1:
    .xword 0xbf962e42fee00000
.l437_2:
    .xword 0xbd9a39ef35600000
.l437_3:
    .xword 0xbb993c7673007e5f
.l437_4:
    .xword 0x3f2a01a01a01a01a
.l437_5:
    .xword 0x3f56c16c16c16c17
.l437_6:
    .xword 0x3f81111111111111
.l437_7:
    .xword 0x3fa5555555555555
.l437_8:
    .xword 0x3fc5555555555555
.l437_9:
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
    b.mi .l438_0
    adrp x8, .l438_1
    ldr d1, [x8, :lo12:.l438_1]
    fcmp d0, d1
    b.pl .l438_2
    fmul d0, d3, d3
    adrp x8, .l438_3
    ldr d1, [x8, :lo12:.l438_3]
    adrp x8, .l438_4
    ldr d2, [x8, :lo12:.l438_4]
    adrp x8, .l438_5
    fmul d1, d0, d1
    fadd d1, d1, d2
    ldr d2, [x8, :lo12:.l438_5]
    adrp x8, .l438_6
    fmul d1, d0, d1
    fadd d1, d1, d2
    ldr d2, [x8, :lo12:.l438_6]
    fmul d1, d0, d1
    fmul d0, d0, d3
    fadd d1, d1, d2
    fmul d0, d0, d1
    fadd d3, d0, d3
.l438_0:
    fmov d0, d3
    b .l438_7
.l438_2:
    mov x8, #4630826316843712512
    fmov d1, x8
    fcmp d0, d1
    b.le .l438_8
    adrp x8, .l438_9
    ldr d1, [x8, :lo12:.l438_9]
    fcmp d0, d1
    b.le .l438_10
    mov x8, #9218868437227405312
    fmov d0, x8
    b .l438_11
.l438_8:
    str q3, [sp]
    bl __lasm_expm1
    fmov d2, #1.00000000
    adrp x8, .l438_12
    ldr d6, [x8, :lo12:.l438_12]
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
    b .l438_13
.l438_10:
    str q3, [sp]
    bl __lasm_half_exp
    ldr q3, [sp]
.l438_11:
    movi v1.2d, #0xffffffffffffffff
    fneg v1.2d, v1.2d
    bif v0.16b, v3.16b, v1.16b
.l438_13:
.l438_7:
    ldr x30, [sp, #16]
    add sp, sp, #32
    ret
    .section .rodata
    .balign 8
.l438_1:
    .xword 0x3f947ae147ae147b
.l438_3:
    .xword 0x3ec71de3a556c734
.l438_4:
    .xword 0x3f2a01a01a01a01a
.l438_5:
    .xword 0x3f81111111111111
.l438_6:
    .xword 0x3fc5555555555555
.l438_9:
    .xword 0x4086380000000000
.l438_12:
    .xword 0x41a0000002000000
    .balign 4

cosh:
    fabs d0, d0
    mov x8, #9218868437227405312
    fmov d1, x8
    fcmp d0, d1
    b.pl .l439_0
    mov x8, #4630826316843712512
    fmov d1, x8
    fcmp d0, d1
    b.le .l439_1
    adrp x8, .l439_2
    ldr d1, [x8, :lo12:.l439_2]
    fcmp d0, d1
    b.le .l439_3
    mov x8, #9218868437227405312
    fmov d0, x8
    ret
.l439_1:
    adrp x8, .l439_4
    movi d17, #0000000000000000
    adrp x9, __lasm_exp_table
    add x9, x9, :lo12:__lasm_exp_table
    ldr d1, [x8, :lo12:.l439_4]
    adrp x8, .l439_5
    ldr d4, [x8, :lo12:.l439_5]
    adrp x8, .l439_6
    fmul d2, d0, d1
    fmov d1, #0.50000000
    ldr d5, [x8, :lo12:.l439_6]
    adrp x8, .l439_7
    ldr d16, [x8, :lo12:.l439_7]
    adrp x8, .l439_8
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
    ldr d5, [x8, :lo12:.l439_8]
    adrp x8, .l439_9
    ldr d6, [x8, :lo12:.l439_9]
    adrp x8, .l439_10
    fadd d0, d3, d0
    fadd d3, d4, d0
    fmul d5, d3, d5
    fsub d4, d4, d3
    fadd d5, d5, d6
    ldr d6, [x8, :lo12:.l439_10]
    adrp x8, .l439_11
    fadd d0, d0, d4
    fmul d5, d3, d5
    fadd d5, d5, d6
    ldr d6, [x8, :lo12:.l439_11]
    adrp x8, .l439_12
    fmul d5, d3, d5
    fadd d5, d5, d6
    ldr d6, [x8, :lo12:.l439_12]
    fcvtms w8, d2
    fmul d5, d3, d5
    and w10, w8, #0x1f
    lsr w8, w8, #5
    add x9, x9, w10, uxtw #4
    adrp x10, .l439_13
    add w8, w8, #1023
    lsl x8, x8, #52
    fadd d5, d5, d6
    fmul d6, d3, d3
    fmul d5, d3, d5
    fadd d5, d5, d1
    fmul d4, d6, d5
    ldp d5, d6, [x9]
    fadd d0, d0, d4
    ldr d4, [x10, :lo12:.l439_13]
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
.l439_0:
    ret
.l439_3:
    b __lasm_half_exp
    .section .rodata
.l439_2:
    .xword 0x4086380000000000
    .balign 8
.l439_4:
    .xword 0x40471547652b82fe
.l439_5:
    .xword 0xbf962e42fee00000
.l439_6:
    .xword 0xbd9a39ef35600000
.l439_7:
    .xword 0xbb993c7673007e5f
.l439_8:
    .xword 0x3f2a01a01a01a01a
.l439_9:
    .xword 0x3f56c16c16c16c17
.l439_10:
    .xword 0x3f81111111111111
.l439_11:
    .xword 0x3fa5555555555555
.l439_12:
    .xword 0x3fc5555555555555
.l439_13:
    .xword 0x41a0000002000000
    .balign 4

tanh:
    fmov d3, d0
    fabs d0, d0
    mov x8, #9218868437227405312
    fmov d1, x8
    fcmp d0, d1
    b.pl .l440_0
    mov x8, #4481081629233643520
    fmov d1, x8
    fcmp d0, d1
    b.pl .l440_1
.l440_2:
    fmov d0, d3
    ret
.l440_0:
    fcmp d3, d3
    b.vc .l440_3
    b .l440_2
.l440_1:
    fmov d1, #22.00000000
    fcmp d0, d1
    b.le .l440_4
.l440_3:
    movi v0.2d, #0xffffffffffffffff
    fmov d1, #1.00000000
    fneg v0.2d, v0.2d
    bsl v0.16b, v1.16b, v3.16b
    ret
.l440_4:
    adrp x8, .l440_5
    ldr d1, [x8, :lo12:.l440_5]
    fcmp d0, d1
    b.pl .l440_6
    fmul d0, d3, d3
    adrp x8, .l440_7
    ldr d1, [x8, :lo12:.l440_7]
    adrp x8, .l440_8
    ldr d2, [x8, :lo12:.l440_8]
    adrp x8, .l440_9
    fmul d1, d0, d1
    fadd d1, d1, d2
    ldr d2, [x8, :lo12:.l440_9]
    adrp x8, .l440_10
    fmul d1, d0, d1
    fsub d1, d2, d1
    ldr d2, [x8, :lo12:.l440_10]
    fmul d1, d0, d1
    fmul d0, d0, d3
    fsub d1, d2, d1
    fmul d0, d0, d1
    fsub d3, d3, d0
    b .l440_2
.l440_6:
    sub sp, sp, #32
    fadd d0, d0, d0
    str x30, [sp, #16]
    str q3, [sp]
    bl __lasm_expm1
    fmov d2, #2.00000000
    adrp x8, .l440_11
    ldr x30, [sp, #16]
    ldr d6, [x8, :lo12:.l440_11]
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
.l440_5:
    .xword 0x3f847ae147ae147b
.l440_7:
    .xword 0xbf9664f4882c10fa
.l440_8:
    .xword 0x3faba1ba1ba1ba1c
.l440_9:
    .xword 0x3fc1111111111111
.l440_10:
    .xword 0x3fd5555555555555
.l440_11:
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
    b.pl .l441_0
.l441_1:
    fmov d0, d3
    b .l441_2
.l441_0:
    mov x8, #4733283208366391296
    fmov d1, x8
    fcmp d0, d1
    b.le .l441_3
    movi d1, #0000000000000000
    str q3, [sp]
    bl __lasm_log
    adrp x8, .l441_4
    ldr d2, [x8, :lo12:.l441_4]
    adrp x8, .l441_5
    fadd d3, d0, d2
    fsub d4, d3, d0
    fsub d5, d3, d4
    fsub d2, d2, d4
    ldr d4, [x8, :lo12:.l441_5]
    fadd d1, d1, d4
    fsub d0, d0, d5
    fadd d0, d2, d0
    fadd d0, d1, d0
    movi v1.2d, #0xffffffffffffffff
    fadd d0, d3, d0
    b .l441_6
.l441_3:
    adrp x8, .l441_7
    fmul d1, d3, d3
    ldr d2, [x8, :lo12:.l441_7]
    fcmp d0, d2
    b.pl .l441_8
    adrp x8, .l441_9
    ldr d0, [x8, :lo12:.l441_9]
    adrp x8, .l441_10
    ldr d2, [x8, :lo12:.l441_10]
    adrp x8, .l441_11
    fmul d0, d1, d0
    fadd d0, d0, d2
    ldr d2, [x8, :lo12:.l441_11]
    adrp x8, .l441_12
    fmul d0, d1, d0
    fsub d0, d2, d0
    ldr d2, [x8, :lo12:.l441_12]
    fmul d0, d1, d0
    fmul d1, d1, d3
    fsub d0, d2, d0
    fmul d0, d1, d0
    fsub d3, d3, d0
    b .l441_1
.l441_8:
    adrp x8, .l441_13
    str q3, [sp]
    ldr d2, [x8, :lo12:.l441_13]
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
    b.eq .l441_14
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
.l441_14:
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
.l441_6:
    fneg v1.2d, v1.2d
    ldr q2, [sp]
    bif v0.16b, v2.16b, v1.16b
.l441_2:
    ldr x30, [sp, #16]
    add sp, sp, #32
    ret
    .section .rodata
.l441_4:
    .xword 0x3fe62e42fefa39ef
.l441_5:
    .xword 0x3c7abc9e3b39803f
    .balign 8
.l441_7:
    .xword 0x3f847ae147ae147b
.l441_9:
    .xword 0xbf9f1c71c71c71c7
.l441_10:
    .xword 0x3fa6db6db6db6db7
.l441_11:
    .xword 0x3fb3333333333333
.l441_12:
    .xword 0x3fc5555555555555
.l441_13:
    .xword 0x41a0000002000000
    .balign 4

acosh:
    fmov d1, #1.00000000
    fcmp d0, d1
    b.ge .l442_0
    mov x8, #9221120237041090560
    fcmp d0, d0
    fmov d1, x8
    fcsel d1, d0, d1, vs
    b .l442_1
.l442_0:
    mov x8, #9218868437227405312
    fmov d1, x8
    fcmp d0, d1
    b.eq .l442_1
    str x30, [sp, #-16]!
    mov x8, #4733283208366391296
    fmov d1, x8
    fcmp d0, d1
    b.le .l442_2
    movi d1, #0000000000000000
    bl __lasm_log
    adrp x8, .l442_3
    ldr d2, [x8, :lo12:.l442_3]
    adrp x8, .l442_4
    fadd d3, d0, d2
    fsub d4, d3, d0
    fsub d5, d3, d4
    fsub d2, d2, d4
    ldr d4, [x8, :lo12:.l442_4]
    fadd d1, d1, d4
    fsub d0, d0, d5
    fadd d0, d2, d0
    fadd d0, d1, d0
    fadd d1, d3, d0
    b .l442_5
.l442_2:
    fmov d1, #-1.00000000
    adrp x8, .l442_6
    ldr d2, [x8, :lo12:.l442_6]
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
    b.eq .l442_7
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
.l442_7:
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
.l442_5:
    ldr x30, [sp], #16
.l442_1:
    fmov d0, d1
    ret
    .section .rodata
.l442_3:
    .xword 0x3fe62e42fefa39ef
.l442_4:
    .xword 0x3c7abc9e3b39803f
    .balign 8
.l442_6:
    .xword 0x41a0000002000000
    .balign 4

atanh:
    fabs d22, d0
    fmov d1, #1.00000000
    fcmp d22, d1
    b.pl .l443_0
    mov x8, #4481081629233643520
    fmov d1, x8
    fcmp d22, d1
    b.mi .l443_1
    adrp x8, .l443_2
    ldr d1, [x8, :lo12:.l443_2]
    fcmp d22, d1
    b.pl .l443_3
    fmul d3, d0, d0
    adrp x8, .l443_4
    ldr d1, [x8, :lo12:.l443_4]
    adrp x8, .l443_5
    ldr d2, [x8, :lo12:.l443_5]
    adrp x8, .l443_6
    fmul d1, d3, d1
    fadd d1, d1, d2
    ldr d2, [x8, :lo12:.l443_6]
    adrp x8, .l443_7
    fmul d1, d3, d1
    fadd d1, d1, d2
    ldr d2, [x8, :lo12:.l443_7]
    fmul d1, d3, d1
    fmul d3, d3, d0
    fadd d1, d1, d2
    fmul d1, d3, d1
    fadd d0, d1, d0
.l443_1:
    ret
.l443_0:
    b.ne .l443_8
    movi v1.2d, #0xffffffffffffffff
    mov x8, #9218868437227405312
    fneg v2.2d, v1.2d
    fmov d1, x8
    bit v0.16b, v1.16b, v2.16b
    ret
.l443_8:
    mov x8, #9221120237041090560
    fcmp d0, d0
    fmov d1, x8
    fcsel d0, d0, d1, vs
    ret
.l443_3:
    sub sp, sp, #32
    fmov d1, #1.00000000
    adrp x8, .l443_9
    fmov d18, #-1.00000000
    ldr d5, [x8, :lo12:.l443_9]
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
.l443_2:
    .xword 0x3f847ae147ae147b
.l443_4:
    .xword 0x3fbc71c71c71c71c
.l443_5:
    .xword 0x3fc2492492492492
.l443_6:
    .xword 0x3fc999999999999a
.l443_7:
    .xword 0x3fd5555555555555
.l443_9:
    .xword 0x41a0000002000000
    .balign 4

__lasm_quarters:
    fabs d1, d0
    adrp x8, .l444_0
    ldr d2, [x8, :lo12:.l444_0]
    fcmp d1, d2
    b.ls .l444_1
    mov x8, #4697254411347427328
    fmov d2, x8
    fcmp d1, d2
    b.pl .l444_2
    adrp x8, .l444_3
    fmov d2, #0.50000000
    ldr d1, [x8, :lo12:.l444_3]
    adrp x8, .l444_4
    ldr d3, [x8, :lo12:.l444_4]
    adrp x8, .l444_5
    fmul d1, d0, d1
    ldr d4, [x8, :lo12:.l444_5]
    adrp x8, .l444_6
    ldr d5, [x8, :lo12:.l444_6]
    adrp x8, .l444_7
    fadd d1, d1, d2
    frintm d2, d1
    fmul d3, d2, d3
    fmul d4, d2, d4
    fadd d0, d0, d3
    fmul d3, d2, d5
    ldr d5, [x8, :lo12:.l444_7]
    fsub d6, d4, d2
    adrp x8, .l444_8
    fmul d16, d2, d5
    ldr d17, [x8, :lo12:.l444_8]
    adrp x8, .l444_9
    ldr d21, [x8, :lo12:.l444_9]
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
    b .l444_10
.l444_1:
    mov w8, wzr
    str d0, [x0]
    str xzr, [x0, #8]
    b .l444_10
.l444_2:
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
.l444_11:
    add x15, x9, x12
    cmp x15, #37
    b.hi .l444_12
    ldr w15, [x13, x12, lsl #2]
    b .l444_13
.l444_12:
    mov w15, wzr
.l444_13:
    str w15, [x14, x12, lsl #2]
    add x12, x12, #1
    cmp x12, #7
    b.ne .l444_11
    mov x12, xzr
    mov x13, xzr
    and x11, x11, #0xffffffff
    add x14, sp, #68
    add x15, sp, #32
.l444_14:
    add x16, x14, x12
    add x17, x15, x12
    sub x12, x12, #4
    ldr w16, [x16, #24]
    cmn x12, #28
    umaddl x16, w11, w16, x13
    lsr x13, x16, #32
    str w16, [x17, #32]
    b.ne .l444_14
    mov x12, xzr
    mov x11, xzr
    orr x10, x10, #0x100000
    str w13, [sp, #36]
    add x13, sp, #68
    add x14, sp, #32
.l444_15:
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
    b.ne .l444_15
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
.l444_16:
    cmp x8, #8
    b.gt .l444_17
    add x13, x11, x10
    cmp x8, #8
    ldur w13, [x13, #-4]
    lsl x13, x13, #32
    b.eq .l444_18
    ldr w14, [x11, x10]
    b .l444_19
.l444_17:
    mov x13, xzr
.l444_18:
    mov x14, xzr
.l444_19:
    orr x13, x13, x14
    add x8, x8, #1
    lsl x13, x13, x9
    lsr x13, x13, #32
    str w13, [x12, x10]
    add x10, x10, #4
    cmp x10, #20
    b.ne .l444_16
    ldp w8, w9, [sp, #12]
    tbnz w9, #31, .l444_20
    mov w10, w9
    b .l444_21
.l444_20:
    add x11, sp, #12
    mov x10, xzr
    add x11, x11, #4
.l444_22:
    ldr w12, [x11, x10]
    mvn w12, w12
    str w12, [x11, x10]
    add x10, x10, #4
    cmp x10, #16
    b.ne .l444_22
    ldr w10, [sp, #16]
    add w8, w8, #1
.l444_21:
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
    adrp x10, .l444_5
    adrp x11, .l444_23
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
    ldr d5, [x11, :lo12:.l444_23]
    fadd d3, d4, d3
    fadd d1, d1, d2
    fadd d1, d3, d1
    ldr d3, [x10, :lo12:.l444_5]
    adrp x10, .l444_24
    fadd d2, d17, d1
    fmul d3, d2, d3
    fsub d17, d17, d2
    fsub d4, d3, d2
    fadd d1, d1, d17
    fsub d3, d3, d4
    ldr d4, [x10, :lo12:.l444_24]
    adrp x10, .l444_25
    ldr d16, [x10, :lo12:.l444_25]
    adrp x10, .l444_26
    fmul d6, d2, d4
    fmul d1, d1, d4
    fmul d7, d3, d5
    fsub d18, d2, d3
    fmul d3, d3, d16
    fsub d7, d7, d6
    fmul d5, d18, d5
    fmul d16, d18, d16
    fsub d3, d7, d3
    ldr d7, [x10, :lo12:.l444_26]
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
.l444_10:
    mov w0, w8
    ret
    .section .rodata
    .balign 8
.l444_0:
    .xword 0x3fe921fb54442d18
.l444_3:
    .xword 0x3fe45f306dc9c883
.l444_4:
    .xword 0xbff921fb54400000
.l444_5:
    .xword 0x41a0000002000000
.l444_6:
    .xword 0xbdd0b4611a600000
.l444_7:
    .xword 0x3ba3198a2e037073
.l444_8:
    .xword 0x3ba3198a30000000
.l444_9:
    .xword 0x39efc8f8d0000000
.l444_23:
    .xword 0x3ff921fb58000000
.l444_24:
    .xword 0x3ff921fb54442d18
.l444_25:
    .xword 0x3e4dde9740000000
.l444_26:
    .xword 0x3c91a62633145c07
    .balign 4

__lasm_sin:
    fmul d2, d0, d0
    adrp x8, .l445_0
    fmov d5, #1.00000000
    ldr d3, [x8, :lo12:.l445_0]
    adrp x8, .l445_1
    ldr d4, [x8, :lo12:.l445_1]
    adrp x8, .l445_2
    fmul d3, d2, d3
    fadd d3, d3, d4
    ldr d4, [x8, :lo12:.l445_2]
    adrp x8, .l445_3
    fmul d3, d2, d3
    fadd d3, d3, d4
    ldr d4, [x8, :lo12:.l445_3]
    adrp x8, .l445_4
    fmul d3, d2, d3
    fadd d3, d3, d4
    ldr d4, [x8, :lo12:.l445_4]
    adrp x8, .l445_5
    fmul d3, d2, d3
    fadd d3, d3, d4
    ldr d4, [x8, :lo12:.l445_5]
    adrp x8, .l445_6
    fmul d3, d2, d3
    fadd d3, d3, d4
    ldr d4, [x8, :lo12:.l445_6]
    adrp x8, .l445_7
    ldr d6, [x8, :lo12:.l445_7]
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
.l445_0:
    .xword 0x3ce952c77030ad4a
.l445_1:
    .xword 0xbd6ae7f3e733b81f
.l445_2:
    .xword 0x3de6124613a86d09
.l445_3:
    .xword 0xbe5ae64567f544e4
.l445_4:
    .xword 0x3ec71de3a556c734
.l445_5:
    .xword 0xbf2a01a01a01a01a
.l445_6:
    .xword 0x3f81111111111111
.l445_7:
    .xword 0xbfc5555555555555
    .balign 4

__lasm_cos:
    fmul d2, d0, d0
    adrp x8, .l446_0
    fmul d0, d0, d1
    ldr d3, [x8, :lo12:.l446_0]
    adrp x8, .l446_1
    ldr d4, [x8, :lo12:.l446_1]
    adrp x8, .l446_2
    fmul d3, d2, d3
    fadd d3, d3, d4
    ldr d4, [x8, :lo12:.l446_2]
    adrp x8, .l446_3
    fmul d3, d2, d3
    fadd d3, d3, d4
    ldr d4, [x8, :lo12:.l446_3]
    adrp x8, .l446_4
    fmul d3, d2, d3
    fadd d3, d3, d4
    ldr d4, [x8, :lo12:.l446_4]
    adrp x8, .l446_5
    ldr d5, [x8, :lo12:.l446_5]
    adrp x8, .l446_6
    ldr d7, [x8, :lo12:.l446_6]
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
.l446_0:
    .xword 0x3d2ae7f3e733b81f
.l446_1:
    .xword 0xbda93974a8c07c9d
.l446_2:
    .xword 0x3e21eed8eff8d898
.l446_3:
    .xword 0xbe927e4fb7789f5c
.l446_4:
    .xword 0x3efa01a01a01a01a
.l446_5:
    .xword 0xbf56c16c16c16c17
.l446_6:
    .xword 0x3fa5555555555555
    .balign 4

sin:
    fabs d1, d0
    mov x8, #9218868437227405312
    fmov d2, x8
    fcmp d1, d2
    b.pl .l447_0
    mov x8, #4485585228861014016
    fmov d2, x8
    fcmp d1, d2
    b.mi .l447_1
    sub sp, sp, #32
    mov x0, sp
    stp x30, x19, [sp, #16]
    bl __lasm_quarters
    ldp d0, d1, [sp]
    mov w19, w0
    tbnz w0, #0, .l447_2
    bl __lasm_sin
    b .l447_3
.l447_0:
    mov x8, #9221120237041090560
    fcmp d0, d0
    fmov d1, x8
    fcsel d0, d0, d1, vs
    ret
.l447_2:
    bl __lasm_cos
.l447_3:
    fneg d1, d0
    cmp w19, #2
    ldp x30, x19, [sp, #16]
    fcsel d0, d0, d1, lo
    add sp, sp, #32
.l447_1:
    ret

cos:
    fabs d1, d0
    mov x8, #9218868437227405312
    fmov d2, x8
    fcmp d1, d2
    b.pl .l448_0
    sub sp, sp, #32
    mov x0, sp
    stp x30, x19, [sp, #16]
    bl __lasm_quarters
    ldp d0, d1, [sp]
    add w19, w0, #1
    tbnz w0, #0, .l448_1
    bl __lasm_cos
    b .l448_2
.l448_0:
    mov x8, #9221120237041090560
    fcmp d0, d0
    fmov d1, x8
    fcsel d0, d0, d1, vs
    ret
.l448_1:
    bl __lasm_sin
.l448_2:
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
    b.pl .l449_0
    fmov d0, d8
    mov x0, sp
    bl __lasm_quarters
    mov x8, #4485585228861014016
    mov w21, w0
    fmov d0, x8
    fcmp d9, d0
    ldr d9, [sp]
    b.pl .l449_1
    ldr d10, [sp, #8]
    b .l449_2
.l449_0:
    mov x8, #9221120237041090560
    fcmp d8, d8
    fmov d0, x8
    fcsel d0, d8, d0, vs
    str d0, [x19]
    str d0, [x20]
    b .l449_3
.l449_1:
    ldr d10, [sp, #8]
    fmov d0, d9
    fmov d1, d10
    bl __lasm_sin
    fmov d8, d0
.l449_2:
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
.l449_3:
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
    b.pl .l450_0
    mov x8, #4485585228861014016
    fmov d2, x8
    fcmp d1, d2
    b.mi .l450_1
    sub sp, sp, #32
    mov x0, sp
    str x30, [sp, #16]
    bl __lasm_quarters
    adrp x8, .l450_2
    ldp d1, d2, [sp]
    ldr d0, [x8, :lo12:.l450_2]
    adrp x8, .l450_3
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
    ldr d20, [x8, :lo12:.l450_3]
    adrp x8, .l450_4
    ldr d23, [x8, :lo12:.l450_4]
    adrp x8, .l450_5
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
    ldr d22, [x8, :lo12:.l450_5]
    adrp x8, .l450_6
    fadd d20, d20, d22
    fsub d22, d6, d18
    fsub d18, d18, d21
    ldr d21, [x8, :lo12:.l450_6]
    adrp x8, .l450_7
    fadd d19, d19, d23
    fmul d20, d4, d20
    fadd d17, d17, d22
    fadd d19, d24, d19
    fsub d18, d18, d19
    fadd d19, d20, d21
    fmul d20, d7, d5
    fadd d17, d17, d18
    fmul d18, d4, d19
    ldr d19, [x8, :lo12:.l450_7]
    adrp x8, .l450_8
    fsub d17, d17, d20
    fadd d18, d18, d19
    fdiv d16, d17, d16
    ldr d17, [x8, :lo12:.l450_8]
    fmul d18, d4, d18
    adrp x8, .l450_9
    fmul d17, d4, d17
    ldr d19, [x8, :lo12:.l450_9]
    adrp x8, .l450_10
    ldr d20, [x8, :lo12:.l450_10]
    adrp x8, .l450_11
    fadd d18, d18, d19
    ldr d19, [x8, :lo12:.l450_11]
    adrp x8, .l450_12
    fadd d17, d17, d20
    ldr d20, [x8, :lo12:.l450_12]
    adrp x8, .l450_13
    fmul d18, d4, d18
    fmul d17, d4, d17
    fadd d18, d18, d19
    fadd d17, d17, d20
    fmul d6, d6, d18
    ldr d18, [x8, :lo12:.l450_13]
    adrp x8, .l450_14
    ldr d20, [x8, :lo12:.l450_14]
    adrp x8, .l450_15
    fmul d17, d4, d17
    ldr d22, [x8, :lo12:.l450_15]
    adrp x8, .l450_16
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
    ldr d16, [x8, :lo12:.l450_16]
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
    tbnz w0, #0, .l450_17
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
.l450_1:
    ret
.l450_0:
    mov x8, #9221120237041090560
    fcmp d0, d0
    fmov d1, x8
    fcsel d0, d0, d1, vs
    ret
.l450_17:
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
.l450_2:
    .xword 0x41a0000002000000
.l450_3:
    .xword 0x3ce952c77030ad4a
.l450_4:
    .xword 0xbd6ae7f3e733b81f
.l450_5:
    .xword 0x3de6124613a86d09
.l450_6:
    .xword 0xbe5ae64567f544e4
.l450_7:
    .xword 0x3ec71de3a556c734
.l450_8:
    .xword 0x3d2ae7f3e733b81f
.l450_9:
    .xword 0xbf2a01a01a01a01a
.l450_10:
    .xword 0xbda93974a8c07c9d
.l450_11:
    .xword 0x3f81111111111111
.l450_12:
    .xword 0x3e21eed8eff8d898
.l450_13:
    .xword 0xbe927e4fb7789f5c
.l450_14:
    .xword 0x3efa01a01a01a01a
.l450_15:
    .xword 0xbf56c16c16c16c17
.l450_16:
    .xword 0x3fa5555555555555
    .balign 4

__lasm_atan:
    fmov d2, #1.00000000
    adrp x9, .l451_0
    fcmp d0, d2
    b.le .l451_1
    fdiv d3, d2, d0
    ldr d4, [x9, :lo12:.l451_0]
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
    b .l451_2
.l451_1:
    fmov d2, d0
.l451_2:
    fmov d3, #16.00000000
    fmov d4, #0.50000000
    fmul d3, d2, d3
    fadd d3, d3, d4
    fcvtzs w8, d3
    cbz w8, .l451_3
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
    ldr d16, [x9, :lo12:.l451_0]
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
.l451_3:
    fmul d3, d2, d2
    adrp x9, .l451_4
    ldr d4, [x9, :lo12:.l451_4]
    adrp x9, .l451_5
    ldr d5, [x9, :lo12:.l451_5]
    adrp x9, .l451_6
    fmul d4, d3, d4
    fadd d4, d4, d5
    ldr d5, [x9, :lo12:.l451_6]
    adrp x9, .l451_7
    fmul d4, d3, d4
    fadd d4, d4, d5
    ldr d5, [x9, :lo12:.l451_7]
    adrp x9, .l451_8
    fmul d4, d3, d4
    fadd d4, d4, d5
    ldr d5, [x9, :lo12:.l451_8]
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
    b.le .l451_9
    adrp x8, .l451_10
    ldr d0, [x8, :lo12:.l451_10]
    adrp x8, .l451_11
    ldr d4, [x8, :lo12:.l451_11]
    adrp x8, .l451_12
    fsub d3, d0, d2
    fneg d2, d2
    fadd d4, d3, d4
    fsub d5, d4, d3
    fsub d2, d2, d4
    ldr d4, [x8, :lo12:.l451_12]
    fsub d1, d4, d1
    fadd d0, d5, d0
    fadd d0, d2, d0
    fadd d0, d1, d0
    fadd d2, d3, d0
    fsub d1, d3, d2
    fadd d1, d0, d1
.l451_9:
    fmov d0, d2
    ret
    .section .rodata
    .balign 8
.l451_0:
    .xword 0x41a0000002000000
.l451_4:
    .xword 0xbfb745d1745d1746
.l451_5:
    .xword 0x3fbc71c71c71c71c
.l451_6:
    .xword 0xbfc2492492492492
.l451_7:
    .xword 0x3fc999999999999a
.l451_8:
    .xword 0xbfd5555555555555
.l451_10:
    .xword 0x3ff921fb54442d18
.l451_11:
    .xword 0xbff921fb54442d18
.l451_12:
    .xword 0x3c91a62633145c07
    .balign 4

atan:
    fmov d2, d0
    fcmp d0, d0
    b.vs .l452_0
    fabs d0, d2
    mov x8, #4485585228861014016
    fmov d1, x8
    fcmp d0, d1
    b.mi .l452_0
    mov x8, #4877398396442247168
    fmov d1, x8
    fcmp d0, d1
    b.le .l452_1
    movi v0.2d, #0xffffffffffffffff
    adrp x8, .l452_2
    ldr d1, [x8, :lo12:.l452_2]
    fneg v0.2d, v0.2d
    bsl v0.16b, v1.16b, v2.16b
    ret
.l452_0:
    fmov d0, d2
    ret
.l452_1:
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
.l452_2:
    .xword 0x3ff921fb54442d18
    .balign 4

atan2:
    sub sp, sp, #32
    fmov d6, d0
    fcmp d1, d0
    stp x30, x19, [sp, #16]
    b.vs .l453_0
    fcmp d6, #0.0
    fmov x19, d1
    b.ne .l453_1
    movi v0.2d, #0xffffffffffffffff
    adrp x8, .l453_2
    cmp x19, #0
    ldr d1, [x8, :lo12:.l453_2]
    fneg v0.2d, v0.2d
    bsl v0.16b, v1.16b, v6.16b
    fcsel d0, d0, d6, lt
    b .l453_3
.l453_1:
    fcmp d1, #0.0
    b.ne .l453_4
    movi v0.2d, #0xffffffffffffffff
    adrp x8, .l453_5
    ldr d1, [x8, :lo12:.l453_5]
.l453_6:
    fneg v0.2d, v0.2d
    bsl v0.16b, v1.16b, v6.16b
    b .l453_7
.l453_4:
    fabs d0, d6
    mov x8, #9218868437227405312
    fabs d2, d1
    fmov d3, x8
    fcmp d0, d3
    b.eq .l453_8
    fmov d3, x8
    fcmp d2, d3
    b.eq .l453_8
    mov x8, #6858982232485265408
    fmov d3, x8
    fcmp d0, d3
    b.gt .l453_9
    fmov d3, x8
    fcmp d2, d3
    b.gt .l453_9
    mov x8, #2805742567851819008
    fmov d3, x8
    fcmp d0, d3
    b.mi .l453_10
    fmov d3, x8
    fcmp d2, d3
    b.pl .l453_11
.l453_10:
    mov x8, #6858982232485265408
    b .l453_12
.l453_8:
    fmov d1, x8
    movi d3, #0000000000000000
    adrp x9, .l453_13
    add x9, x9, :lo12:.l453_13
    fcmp d2, d1
    cset w8, ne
    fcmp d0, d1
    ldr d4, [x9, w8, uxtw #3]
    adrp x8, .l453_14
    fcsel d3, d3, d4, ne
    fcmp d2, d1
    ldr d2, [x8, :lo12:.l453_14]
    adrp x8, .l453_2
    fcsel d2, d3, d2, ne
    fcmp d0, d1
    ldr d0, [x8, :lo12:.l453_2]
    movi v1.2d, #0xffffffffffffffff
    fcsel d0, d0, d2, ne
    cmp x19, #0
    fcsel d0, d0, d3, lt
    b .l453_15
.l453_9:
    mov x8, #1905022642377719808
.l453_12:
    fmov d3, x8
    fmul d0, d0, d3
    fmul d2, d2, d3
.l453_11:
    mov x8, #4336966441157787648
    fmov d3, x8
    fmul d3, d2, d3
    fcmp d0, d3
    b.pl .l453_16
    tbnz x19, #63, .l453_17
    fdiv d0, d6, d1
    b .l453_3
.l453_16:
    mov x8, #4877398396442247168
    fmov d1, x8
    fmul d1, d2, d1
    fcmp d0, d1
    b.le .l453_18
    adrp x8, .l453_19
    adrp x9, .l453_5
    ldr d1, [x8, :lo12:.l453_19]
    ldr d0, [x9, :lo12:.l453_5]
    b .l453_20
.l453_18:
    fdiv d1, d0, d2
    adrp x8, .l453_21
    str q6, [sp]
    ldr d3, [x8, :lo12:.l453_21]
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
.l453_20:
    tbz x19, #63, .l453_22
    adrp x8, .l453_2
    ldr d2, [x8, :lo12:.l453_2]
    adrp x8, .l453_23
    ldr d4, [x8, :lo12:.l453_23]
    adrp x8, .l453_24
    fsub d3, d2, d0
    fneg d0, d0
    fadd d4, d3, d4
    fsub d5, d4, d3
    fsub d0, d0, d4
    ldr d4, [x8, :lo12:.l453_24]
    fsub d1, d4, d1
    fadd d2, d5, d2
    fadd d0, d0, d2
    fadd d0, d1, d0
    fadd d0, d3, d0
.l453_22:
    movi v1.2d, #0xffffffffffffffff
.l453_15:
    fneg v1.2d, v1.2d
    bif v0.16b, v6.16b, v1.16b
.l453_7:
.l453_3:
    ldp x30, x19, [sp, #16]
    add sp, sp, #32
    ret
.l453_17:
    movi v0.2d, #0xffffffffffffffff
    adrp x8, .l453_2
    ldr d1, [x8, :lo12:.l453_2]
    b .l453_6
.l453_0:
    fadd d0, d6, d1
    b .l453_3
    .section .rodata
.l453_2:
    .xword 0x400921fb54442d18
.l453_5:
    .xword 0x3ff921fb54442d18
    .balign 8
.l453_13:
    .xword 0x3fe921fb54442d18, 0x3ff921fb54442d18
.l453_14:
    .xword 0x4002d97c7f3321d2
    .balign 8
.l453_19:
    .xword 0x3c91a62633145c07
.l453_21:
    .xword 0x41a0000002000000
.l453_23:
    .xword 0xc00921fb54442d18
.l453_24:
    .xword 0x3ca1a62633145c07
    .balign 4

asin:
    fmov d17, d0
    fabs d0, d0
    fmov d1, #1.00000000
    fcmp d0, d1
    b.ls .l454_0
    mov x8, #9221120237041090560
    fcmp d17, d17
    fmov d0, x8
    fcsel d17, d17, d0, vs
    b .l454_1
.l454_0:
    mov x8, #4485585228861014016
    fmov d1, x8
    fcmp d0, d1
    b.pl .l454_2
.l454_1:
    fmov d0, d17
    ret
.l454_2:
    adrp x8, .l454_3
    fmov d6, #1.00000000
    fmov d7, #-1.00000000
    ldr d1, [x8, :lo12:.l454_3]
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
    b.eq .l454_4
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
.l454_4:
    mov x8, #4877398396442247168
    fmov d4, x8
    fmul d4, d2, d4
    fcmp d0, d4
    b.le .l454_5
    adrp x8, .l454_6
    ldr d0, [x8, :lo12:.l454_6]
    b .l454_7
.l454_5:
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
.l454_7:
    movi v1.2d, #0xffffffffffffffff
    fneg v1.2d, v1.2d
    bif v0.16b, v17.16b, v1.16b
    ret
    .section .rodata
    .balign 8
.l454_3:
    .xword 0x41a0000002000000
.l454_6:
    .xword 0x3ff921fb54442d18
    .balign 4

acos:
    str d8, [sp, #-16]!
    fmov d8, d0
    fabs d0, d0
    str x30, [sp, #8]
    fmov d1, #1.00000000
    fcmp d0, d1
    b.ls .l455_0
    mov x8, #9221120237041090560
    fcmp d8, d8
    fmov d0, x8
    fcsel d0, d8, d0, vs
    b .l455_1
.l455_0:
    mov x8, #4336966441157787648
    fmov d1, x8
    adrp x8, .l455_2
    fcmp d0, d1
    b.pl .l455_3
    ldr d0, [x8, :lo12:.l455_2]
    b .l455_1
.l455_3:
    fmov d1, #0.50000000
    adrp x9, .l455_4
    fcmp d0, d1
    b.le .l455_5
    fmov d1, #1.00000000
    ldr d4, [x9, :lo12:.l455_4]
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
    b .l455_6
.l455_5:
    ldr d1, [x9, :lo12:.l455_4]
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
.l455_6:
    fadd d1, d1, d3
    fcmp d2, #0.0
    b.eq .l455_7
    fsqrt d3, d2
    ldr d4, [x9, :lo12:.l455_4]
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
.l455_7:
    mov x10, #4877398396442247168
    fmov d3, x10
    fmul d3, d0, d3
    fcmp d2, d3
    b.le .l455_8
    adrp x9, .l455_9
    ldr d0, [x8, :lo12:.l455_2]
    ldr d1, [x9, :lo12:.l455_9]
    b .l455_10
.l455_8:
    fdiv d3, d2, d0
    ldr d4, [x9, :lo12:.l455_4]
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
.l455_10:
    fcmp d8, #0.0
    b.pl .l455_1
    adrp x8, .l455_11
    ldr d2, [x8, :lo12:.l455_11]
    adrp x8, .l455_12
    ldr d4, [x8, :lo12:.l455_12]
    adrp x8, .l455_13
    fsub d3, d2, d0
    fneg d0, d0
    fadd d4, d3, d4
    fsub d5, d4, d3
    fsub d0, d0, d4
    ldr d4, [x8, :lo12:.l455_13]
    fsub d1, d4, d1
    fadd d2, d5, d2
    fadd d0, d0, d2
    fadd d0, d1, d0
    fadd d0, d3, d0
.l455_1:
    ldr x30, [sp, #8]
    ldr d8, [sp], #16
    ret
    .section .rodata
    .balign 8
.l455_2:
    .xword 0x3ff921fb54442d18
.l455_4:
    .xword 0x41a0000002000000
.l455_9:
    .xword 0x3c91a62633145c07
.l455_11:
    .xword 0x400921fb54442d18
.l455_12:
    .xword 0xc00921fb54442d18
.l455_13:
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
    b.eq .l456_0
    fcmp d2, d1
    b.vs .l456_1
    fcmp d3, d4
    mov x8, #4336966441157787648
    fmov d0, x8
    fcsel d2, d4, d3, mi
    fcsel d1, d3, d4, mi
    fmul d0, d2, d0
    fcmp d1, d0
    b.ls .l456_1
    mov x8, #6858982232485265408
    fmov d0, x8
    fcmp d2, d0
    b.le .l456_2
    mov x8, #1905022642377719808
    fmov d0, x8
    mov x8, #7309342195222315008
    b .l456_3
.l456_1:
    fadd d0, d3, d4
.l456_0:
    ret
.l456_2:
    mov x8, #2805742567851819008
    fmov d0, x8
    fcmp d1, d0
    fmov d0, #1.00000000
    b.pl .l456_4
    mov x8, #7309342195222315008
    fmov d0, x8
    mov x8, #1905022642377719808
.l456_3:
    fmul d2, d2, d0
    fmul d1, d1, d0
    fmov d0, x8
.l456_4:
    adrp x8, .l456_5
    fmul d16, d1, d1
    ldr d3, [x8, :lo12:.l456_5]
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
    b.eq .l456_6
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
.l456_6:
    fmul d0, d0, d2
    ret
    .section .rodata
    .balign 8
.l456_5:
    .xword 0x41a0000002000000
    .balign 4

hypotf:
    fcvt d0, s0
    mov x8, #9218868437227405312
    fmov d3, x8
    fabs d2, d0
    fcmp d2, d3
    b.eq .l457_0
    fcvt d1, s1
    fmov d3, x8
    fabs d2, d1
    fcmp d2, d3
    b.ne .l457_1
.l457_0:
    mov w8, #2139095040
    fmov s0, w8
    ret
.l457_1:
    fmul d0, d0, d0
    fmul d1, d1, d1
    fadd d0, d0, d1
    fsqrt d0, d0
    fcvt s0, d0
    ret

fmod:
    fmov d3, d0
    fcmp d0, d1
    b.vs .l458_0
    fabs d2, d3
    mov x8, #9218868437227405312
    fmov d0, x8
    mov x8, #9221120237041090560
    fcmp d2, d0
    fmov d0, x8
    b.eq .l458_1
    fcmp d1, #0.0
    b.eq .l458_1
    fabs d0, d1
    mov x8, #9218868437227405312
    fmov d1, x8
    fcmp d0, d1
    b.pl .l458_2
    fmov x8, d2
    fmov x12, d0
    cmp x12, x8
    b.hi .l458_2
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
    b.hi .l458_3
    mov x14, #4503599627370495
.l458_4:
    lsl x11, x11, #1
    sub w10, w10, #1
    sub x15, x11, #1
    cmp x15, x14
    b.lo .l458_4
.l458_3:
    cbnz w13, .l458_5
    and x12, x12, #0xfffffffffffff
.l458_6:
    lsl x9, x12, #1
    lsr x13, x12, #51
    sub w8, w8, #1
    mov x12, x9
    cbz x13, .l458_6
.l458_5:
    cmp w8, w10
    b.le .l458_7
.l458_2:
    fmov d0, d3
    ret
.l458_7:
    sub sp, sp, #32
    cmp x11, x9
    str x30, [sp, #16]
    csel x12, xzr, x9, lo
    subs w10, w8, w10
    str q3, [sp]
    sub x11, x11, x12
    b.eq .l458_8
.l458_9:
    lsl x11, x11, #1
    cmp x11, x9
    csel x12, xzr, x9, lo
    adds w10, w10, #1
    sub x11, x11, x12
    b.lo .l458_9
.l458_8:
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
.l458_1:
    ret
.l458_0:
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
    b.vs .l459_0
    fabs d1, d4
    mov x8, #9218868437227405312
    mov w9, wzr
    fmov d0, x8
    mov x8, #9221120237041090560
    fcmp d1, d0
    fmov d0, x8
    b.eq .l459_1
    fcmp d8, #0.0
    b.eq .l459_1
    fabs d2, d8
    mov x8, #9218868437227405312
    fmov d0, x8
    fcmp d2, d0
    b.pl .l459_2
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
    b.hi .l459_3
    mov x14, #4503599627370495
.l459_4:
    lsl x11, x11, #1
    sub w10, w10, #1
    sub x15, x11, #1
    cmp x15, x14
    b.lo .l459_4
.l459_3:
    cbnz w13, .l459_5
    and x12, x12, #0xfffffffffffff
.l459_6:
    lsl x9, x12, #1
    lsr x13, x12, #51
    sub w8, w8, #1
    mov x12, x9
    cbz x13, .l459_6
.l459_5:
    cmp w8, w10
    b.le .l459_7
    fadd d0, d1, d1
    mov w9, wzr
    fcmp d0, d2
    b.le .l459_8
    fmov d0, d4
    add w10, w10, #1
    cmp w10, w8
    b.lt .l459_1
    movi v0.2d, #0xffffffffffffffff
    fmov d3, #1.00000000
    mov w9, #1
    fsub d1, d1, d2
    fneg v0.2d, v0.2d
    bsl v0.16b, v3.16b, v4.16b
    fmul d0, d0, d1
    b .l459_1
.l459_2:
    mov w9, wzr
.l459_8:
    fmov d0, d4
    b .l459_1
.l459_7:
    cmp x11, x9
    str q4, [sp]
    csel x13, x9, xzr, hs
    cset w20, hs
    subs w12, w8, w10
    sub x10, x11, x13
    b.ne .l459_9
    mov w11, w20
    b .l459_10
.l459_9:
    lsl x10, x10, #1
    cmp x10, x9
    cset w11, hs
    csel x13, x9, xzr, hs
    adds w12, w12, #1
    orr w20, w11, w20, lsl #1
    sub x10, x10, x13
    b.lo .l459_9
.l459_10:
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
.l459_1:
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
.l459_0:
    fadd d0, d4, d8
    mov w9, wzr
    b .l459_1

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
    b.ne .l462_0
.l462_1:
    ret
.l462_0:
    fabs d1, d0
    mov x8, #9218868437227405312
    fmov d2, x8
    fcmp d1, d2
    b.pl .l462_1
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
    b.ne .l463_0
.l463_1:
    ret
.l463_0:
    fcvt d1, s0
    mov x8, #9218868437227405312
    fmov d3, x8
    fabs d2, d1
    fcmp d2, d3
    b.pl .l463_1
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
    b.ne .l464_0
    mov w0, #-2147483647
    ret
.l464_0:
    fabs d1, d0
    mov x8, #9218868437227405312
    fmov d2, x8
    fcmp d1, d2
    b.pl .l464_1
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
.l464_1:
    mov w0, #2147483647
    ret

ilogbf:
    fcmp s0, #0.0
    b.ne .l465_0
    mov w0, #-2147483647
    ret
.l465_0:
    fcvt d0, s0
    mov x8, #9218868437227405312
    fmov d2, x8
    fabs d1, d0
    fcmp d1, d2
    b.pl .l465_1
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
.l465_1:
    mov w0, #2147483647
    ret

logb:
    fcmp d0, #0.0
    b.ne .l466_0
    mov x8, #-4503599627370496
    fmov d0, x8
    ret
.l466_0:
    fabs d1, d0
    mov x8, #9218868437227405312
    fmov d2, x8
    fcmp d1, d2
    b.pl .l466_1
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
.l466_1:
    fmul d0, d0, d0
    ret

logbf:
    fcmp s0, #0.0
    b.ne .l467_0
    mov x8, #-4503599627370496
    fmov d0, x8
    b .l467_1
.l467_0:
    fcvt d0, s0
    mov x8, #9218868437227405312
    fmov d2, x8
    fabs d1, d0
    fcmp d1, d2
    b.pl .l467_2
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
    b .l467_1
.l467_2:
    fmul d0, d0, d0
.l467_1:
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
    b.vs .l468_0
    mov x8, #9218868437227405312
    fmov d3, x8
    fcmp d2, d3
    b.ne .l468_1
    movi v1.2d, #0xffffffffffffffff
    movi d2, #0000000000000000
    fneg v1.2d, v1.2d
    bit v0.16b, v2.16b, v1.16b
.l468_0:
    ret
.l468_1:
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
    b.vs .l469_0
    mov x8, #9218868437227405312
    fmov d0, x8
    fcmp d3, d0
    b.ne .l469_1
    movi v0.2d, #0xffffffffffffffff
    movi d3, #0000000000000000
    b .l469_2
.l469_1:
    movi v0.2d, #0xffffffffffffffff
    fsub d3, d1, d2
.l469_2:
    fneg v0.2d, v0.2d
    bit v1.16b, v3.16b, v0.16b
.l469_0:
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
    b.vs .l474_0
    b.ne .l474_1
.l474_2:
    fmov d0, d1
    ret
.l474_1:
    fcmp d0, #0.0
    b.ne .l474_3
    movi v0.2d, #0xffffffffffffffff
    mov x8, #1
    fmov d2, x8
    fneg v0.2d, v0.2d
    bsl v0.16b, v2.16b, v1.16b
    ret
.l474_3:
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
    b .l474_2
.l474_0:
    fadd d1, d0, d1
    b .l474_2

nextafterf:
    fcmp s0, s1
    b.vs .l475_0
    b.ne .l475_1
.l475_2:
    fmov s0, s1
    ret
.l475_1:
    fcmp s0, #0.0
    b.ne .l475_3
    mov w8, #1
    mvni v0.4s, #128, lsl #24
    fmov s2, w8
    bsl v0.16b, v2.16b, v1.16b
    ret
.l475_3:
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
    b .l475_2
.l475_0:
    fadd s1, s0, s1
    b .l475_2

round:
    fabs d1, d0
    mov x8, #4841369599423283200
    fmov d2, x8
    fcmp d1, d2
    b.pl .l476_0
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
.l476_0:
    ret

roundf:
    fcvt d1, s0
    mov x8, #4841369599423283200
    fmov d3, x8
    fabs d2, d1
    fcmp d2, d3
    b.pl .l477_0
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
.l477_0:
    ret

roundeven:
    fabs d1, d0
    mov x8, #4841369599423283200
    fmov d2, x8
    fcmp d1, d2
    b.pl .l478_0
    frintz d1, d0
    fmov d2, #0.50000000
    fabd d3, d0, d1
    fcmp d3, d2
    b.gt .l478_1
    fmul d2, d1, d2
    frintz d3, d2
    fccmp d3, d2, #4, eq
    b.eq .l478_2
.l478_1:
    movi v2.2d, #0xffffffffffffffff
    fmov d3, #1.00000000
    fneg v2.2d, v2.2d
    bsl v2.16b, v3.16b, v0.16b
    fadd d1, d1, d2
.l478_2:
    movi v2.2d, #0xffffffffffffffff
    fneg v2.2d, v2.2d
    bit v0.16b, v1.16b, v2.16b
.l478_0:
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
    b.pl .l486_0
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
.l486_0:
    fcvtzs x0, d0
    ret

lroundf:
    fcvt d0, s0
    mov x8, #4841369599423283200
    fmov d2, x8
    fabs d1, d0
    fcmp d1, d2
    b.pl .l487_0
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
.l487_0:
    fcvtzs x0, d0
    ret

llround:
    fabs d1, d0
    mov x8, #4841369599423283200
    fmov d2, x8
    fcmp d1, d2
    b.pl .l488_0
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
.l488_0:
    fcvtzs x0, d0
    ret

llroundf:
    fcvt d0, s0
    mov x8, #4841369599423283200
    fmov d2, x8
    fabs d1, d0
    fcmp d1, d2
    b.pl .l489_0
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
.l489_0:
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
    b.lo .l494_0
.l494_1:
    fmul d0, d0, d0
    tst w8, #0x2
    lsr w9, w8, #1
    fcsel d3, d1, d0, eq
    cmp w8, #3
    mov w8, w9
    fmul d2, d2, d3
    b.hi .l494_1
.l494_0:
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
    b.lo .l495_0
.l495_1:
    fmul s0, s0, s0
    tst w8, #0x2
    lsr w9, w8, #1
    fcsel s3, s1, s0, eq
    cmp w8, #3
    mov w8, w9
    fmul s2, s2, s3
    b.hi .l495_1
.l495_0:
    fdiv s0, s1, s2
    cmp w0, #0
    fcsel s0, s0, s2, lt
    ret

__lasm_erfc:
    str d10, [sp, #-32]!
    adrp x8, .l496_0
    fmul d5, d0, d0
    adrp x9, __lasm_erfc_steps
    add x9, x9, :lo12:__lasm_erfc_steps
    ldr d1, [x8, :lo12:.l496_0]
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
.l496_1:
    add w10, w8, #1
    ldr d4, [x9, x8, lsl #3]
    sub x8, x8, #1
    mul w10, w10, w10
    cmn x8, #1
    scvtf d3, w10, #2
    fadd d3, d5, d3
    fdiv d3, d4, d3
    fadd d2, d2, d3
    b.ne .l496_1
    fmov d19, #1.00000000
    fmov d6, #0.50000000
    adrp x8, .l496_2
    fmul d21, d5, d1
    ldr d18, [x8, :lo12:.l496_2]
    adrp x8, .l496_3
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
    ldr d21, [x8, :lo12:.l496_3]
    adrp x8, .l496_4
    fmul d21, d5, d21
    ldr d17, [x8, :lo12:.l496_4]
    adrp x8, .l496_5
    fsub d24, d5, d23
    fmul d26, d23, d22
    fsub d27, d3, d22
    fadd d21, d21, d6
    fmul d22, d22, d24
    fsub d26, d26, d25
    fmul d23, d23, d27
    fmul d24, d24, d27
    ldr d27, [x8, :lo12:.l496_5]
    fmul d25, d3, d16
    adrp x8, .l496_6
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
    ldr d23, [x8, :lo12:.l496_6]
    fadd d7, d24, d17
    adrp x8, .l496_7
    ldr d29, [x8, :lo12:.l496_7]
    adrp x8, .l496_8
    ldr d31, [x8, :lo12:.l496_8]
    adrp x8, .l496_9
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
    ldr d22, [x8, :lo12:.l496_9]
    adrp x8, .l496_10
    ldr d23, [x8, :lo12:.l496_10]
    adrp x8, .l496_11
    ldr d24, [x8, :lo12:.l496_11]
    adrp x8, .l496_12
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
    ldr d24, [x8, :lo12:.l496_12]
    fadd d22, d23, d2
    fsub d3, d3, d23
    adrp x8, .l496_13
    fadd d7, d16, d7
    fdiv d17, d17, d18
    fmul d18, d5, d20
    fsub d20, d22, d23
    fadd d3, d19, d3
    fadd d18, d18, d24
    fsub d24, d20, d22
    fsub d2, d2, d20
    ldr d20, [x8, :lo12:.l496_13]
    adrp x8, .l496_14
    fmul d18, d5, d18
    fadd d23, d23, d24
    fmul d24, d5, d5
    fadd d18, d18, d20
    fadd d2, d2, d23
    fmul d18, d5, d18
    fadd d19, d3, d2
    ldr d2, [x8, :lo12:.l496_14]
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
    b.le .l496_15
    fmov d0, d8
    ldp d9, d8, [sp, #8]
    ldr x30, [sp, #24]
    ldr d10, [sp], #32
    b scalbn
.l496_15:
    fsub d1, d1, d8
    adrp x8, .l496_16
    ldr d3, [x8, :lo12:.l496_16]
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
.l496_0:
    .xword 0x41a0000002000000
.l496_2:
    .xword 0x400921fb54442d18
.l496_3:
    .xword 0xc0471547652b82fe
.l496_4:
    .xword 0xbf962e42fee00000
.l496_5:
    .xword 0xbd9a39ef35600000
.l496_6:
    .xword 0x400921fb58000000
.l496_7:
    .xword 0x3e5dde9740000000
.l496_8:
    .xword 0xbb993c7673007e5f
.l496_9:
    .xword 0xbca1a62633145c07
.l496_10:
    .xword 0x3f2a01a01a01a01a
.l496_11:
    .xword 0x3f56c16c16c16c17
.l496_12:
    .xword 0x3f81111111111111
.l496_13:
    .xword 0x3fa5555555555555
.l496_14:
    .xword 0x3fc5555555555555
.l496_16:
    .xword 0x402921fb54442d18
    .balign 4

__lasm_erf:
    sub sp, sp, #160
    fnmul d1, d0, d0
    fmov d2, #1.00000000
    mov w8, #3
    mov w9, #1
    add x10, sp, #8
.l497_0:
    scvtf d3, w9
    fdiv d3, d1, d3
    fmul d2, d2, d3
    scvtf d3, w8
    add w8, w8, #2
    fdiv d3, d2, d3
    str d3, [x10, x9, lsl #3]
    add x9, x9, #1
    cmp x9, #19
    b.ne .l497_0
    movi d1, #0000000000000000
    mov w8, #144
    add x9, sp, #8
.l497_1:
    ldr d2, [x9, x8]
    subs x8, x8, #8
    fadd d1, d1, d2
    b.ne .l497_1
    fadd d0, d0, d0
    adrp x8, .l497_2
    ldr d2, [x8, :lo12:.l497_2]
    adrp x8, .l497_3
    ldr d4, [x8, :lo12:.l497_3]
    adrp x8, .l497_4
    fdiv d3, d0, d2
    fmul d5, d3, d4
    fmul d7, d3, d2
    fsub d6, d5, d3
    fsub d0, d0, d7
    fsub d5, d5, d6
    ldr d6, [x8, :lo12:.l497_4]
    adrp x8, .l497_5
    ldr d17, [x8, :lo12:.l497_5]
    adrp x8, .l497_6
    fmul d16, d5, d6
    fsub d18, d3, d5
    fmul d5, d5, d17
    fsub d16, d16, d7
    fmul d6, d18, d6
    fadd d5, d5, d16
    fadd d5, d6, d5
    fmul d6, d18, d17
    fadd d5, d6, d5
    ldr d6, [x8, :lo12:.l497_6]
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
.l497_2:
    .xword 0x3ffc5bf891b4ef6b
.l497_3:
    .xword 0x41a0000002000000
.l497_4:
    .xword 0x3ffc5bf890000000
.l497_5:
    .xword 0x3e3b4ef6b0000000
.l497_6:
    .xword 0x3c9618f13eb7ca89
    .balign 4

erf:
    sub sp, sp, #32
    fmov d2, d0
    fcmp d0, d0
    str x30, [sp, #16]
    b.vs .l498_0
    fabs d0, d2
    fmov d1, #0.50000000
    fcmp d0, d1
    b.pl .l498_1
    mov x8, #103582791429521408
    fmov d1, x8
    fcmp d0, d1
    b.pl .l498_2
    adrp x8, .l498_3
    ldr d0, [x8, :lo12:.l498_3]
    fmul d2, d2, d0
    b .l498_0
.l498_1:
    fmov d1, #6.00000000
    fcmp d0, d1
    fmov d1, #1.00000000
    b.gt .l498_4
    str q2, [sp]
    bl __lasm_erfc
    fmov d1, #1.00000000
    ldr q2, [sp]
    fsub d1, d1, d0
.l498_4:
    movi v0.2d, #0xffffffffffffffff
    fneg v0.2d, v0.2d
    bsl v0.16b, v1.16b, v2.16b
    b .l498_5
.l498_2:
    fmov d0, d2
    bl __lasm_erf
    fmov d2, d0
.l498_0:
    fmov d0, d2
.l498_5:
    ldr x30, [sp, #16]
    add sp, sp, #32
    ret
    .section .rodata
    .balign 8
.l498_3:
    .xword 0x3ff20dd750429b6d
    .balign 4

erfc:
    str x30, [sp, #-16]!
    fcmp d0, d0
    b.vs .l499_0
    fabs d1, d0
    fmov d2, #0.50000000
    fcmp d1, d2
    b.pl .l499_1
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
    b .l499_2
.l499_1:
    adrp x8, .l499_3
    movi d1, #0000000000000000
    ldr d2, [x8, :lo12:.l499_3]
    fcmp d0, d2
    b.le .l499_4
.l499_2:
    fmov d0, d1
    ldr x30, [sp], #16
    ret
.l499_4:
    fcmp d0, #0.0
    b.le .l499_5
    ldr x30, [sp], #16
    b __lasm_erfc
.l499_5:
    fmov d1, #-6.00000000
    fcmp d0, d1
    fmov d1, #2.00000000
    b.mi .l499_2
    fneg d0, d0
    bl __lasm_erfc
    fmov d1, #2.00000000
    fsub d1, d1, d0
    b .l499_2
.l499_0:
    fmov d1, d0
    b .l499_2
    .section .rodata
    .balign 8
.l499_3:
    .xword 0x403b4ccccccccccd
    .balign 4

__lasm_stirling:
    stp d11, d10, [sp, #-48]!
    fmov d11, #1.00000000
    stp d9, d8, [sp, #16]
    fmov d8, d0
    adrp x8, .l500_0
    str x30, [sp, #32]
    fmov d9, d1
    ldr d3, [x8, :lo12:.l500_0]
    adrp x8, .l500_1
    fdiv d0, d11, d0
    ldr d4, [x8, :lo12:.l500_1]
    adrp x8, .l500_2
    fmul d2, d0, d0
    fmul d3, d2, d3
    fmul d0, d0, d2
    fadd d3, d3, d4
    ldr d4, [x8, :lo12:.l500_2]
    adrp x8, .l500_3
    fmul d3, d2, d3
    fadd d3, d3, d4
    ldr d4, [x8, :lo12:.l500_3]
    adrp x8, .l500_4
    fmul d3, d2, d3
    fadd d3, d3, d4
    ldr d4, [x8, :lo12:.l500_4]
    adrp x8, .l500_5
    fmul d3, d2, d3
    fadd d3, d3, d4
    ldr d4, [x8, :lo12:.l500_5]
    adrp x8, .l500_6
    fmul d3, d2, d3
    fadd d3, d3, d4
    ldr d4, [x8, :lo12:.l500_6]
    fmul d3, d2, d3
    fadd d2, d3, d4
    fmul d10, d0, d2
    fmov d0, d8
    bl __lasm_log
    adrp x8, .l500_7
    fmov d6, #12.00000000
    fmov d17, #-0.50000000
    ldr d3, [x8, :lo12:.l500_7]
    adrp x8, .l500_8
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
    ldr d7, [x8, :lo12:.l500_8]
    adrp x8, .l500_9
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
    ldr d7, [x8, :lo12:.l500_9]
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
.l500_0:
    .xword 0xbf9e4286cb0f5398
.l500_1:
    .xword 0x3f7a41a41a41a41a
.l500_2:
    .xword 0xbf5f6ab0d9993c7d
.l500_3:
    .xword 0x3f4b951e2b18ff23
.l500_4:
    .xword 0xbf43813813813814
.l500_5:
    .xword 0x3f4a01a01a01a01a
.l500_6:
    .xword 0xbf66c16c16c16c17
.l500_7:
    .xword 0x41a0000002000000
.l500_8:
    .xword 0x3fed67f1c864beb5
.l500_9:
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
    b.eq .l501_0
    b.vs .l501_0
    fabs d0, d8
    mov x8, #4363988038922010624
    fmov d1, x8
    fcmp d0, d1
    b.pl .l501_1
    fmov d0, #1.00000000
    fdiv d0, d0, d8
    b .l501_0
.l501_1:
    fmov d0, #25.00000000
    fcmp d8, d0
    b.pl .l501_2
    frintm d0, d8
    fcmp d0, d8
    b.ne .l501_2
    fcmp d8, #0.0
    b.pl .l501_3
    mov x8, #9221120237041090560
    b .l501_4
.l501_2:
    adrp x8, .l501_5
    ldr d0, [x8, :lo12:.l501_5]
    fcmp d8, d0
    b.le .l501_6
    mov x8, #9218868437227405312
.l501_4:
    fmov d0, x8
.l501_0:
    ldp x20, x19, [sp, #64]
    ldp x30, x21, [sp, #48]
    ldp d9, d8, [sp, #32]
    ldp d11, d10, [sp, #16]
    ldr d12, [sp], #80
    ret
.l501_6:
    mov x8, #-4582694095826190336
    fmov d0, x8
    fcmp d8, d0
    b.pl .l501_7
    fmov d0, d8
    bl rint
    fmov d9, d0
    fabd d0, d8, d0
    fmov d1, #0.25000000
    fsub d8, d8, d9
    fcmp d0, d1
    b.le .l501_8
    fmov d1, #0.50000000
    adrp x8, .l501_9
    adrp x9, .l501_10
    ldr d3, [x9, :lo12:.l501_10]
    fsub d0, d1, d0
    ldr d1, [x8, :lo12:.l501_9]
    adrp x8, .l501_11
    fmul d1, d0, d1
    fsub d2, d1, d0
    fsub d1, d1, d2
    ldr d2, [x8, :lo12:.l501_11]
    adrp x8, .l501_12
    ldr d6, [x8, :lo12:.l501_12]
    adrp x8, .l501_13
    fmul d2, d0, d2
    fsub d4, d0, d1
    fmul d5, d1, d3
    fmul d1, d1, d6
    fsub d5, d5, d2
    fmul d3, d4, d3
    fadd d3, d5, d3
    ldr d5, [x8, :lo12:.l501_13]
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
    b .l501_14
.l501_3:
    fmov d1, #2.00000000
    fmov d0, #1.00000000
    fcmp d8, d1
    b.le .l501_0
    movi d2, #0000000000000000
    movi d4, #0000000000000000
    adrp x8, .l501_9
    ldr d3, [x8, :lo12:.l501_9]
    mov w8, #3
.l501_15:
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
    b.mi .l501_15
    b .l501_0
.l501_7:
    movi d9, #0000000000000000
    movi d1, #0000000000000000
    fmov d0, d8
    fcmp d8, #0.0
    b.pl .l501_16
    fmov d1, #1.00000000
    fmov d2, #-1.00000000
    fneg d3, d8
    fsub d0, d1, d8
    fadd d2, d0, d2
    fsub d4, d2, d0
    fsub d2, d3, d2
    fadd d1, d4, d1
    fadd d1, d2, d1
.l501_16:
    fmov d2, #15.00000000
    fmov d10, #1.00000000
    adrp x19, .l501_9
    fcmp d0, d2
    b.pl .l501_17
    movi d3, #0000000000000000
    fmov d4, #1.00000000
    ldr d5, [x19, :lo12:.l501_9]
.l501_18:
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
    b.mi .l501_18
.l501_17:
    bl __lasm_stirling
    adrp x8, .l501_19
    fmov d3, #0.50000000
    adrp x10, __lasm_exp_table
    add x10, x10, :lo12:__lasm_exp_table
    ldr d2, [x8, :lo12:.l501_19]
    adrp x8, .l501_20
    ldr d5, [x8, :lo12:.l501_20]
    adrp x8, .l501_21
    ldr d11, [x19, :lo12:.l501_9]
    fmul d2, d0, d2
    ldr d6, [x8, :lo12:.l501_21]
    adrp x8, .l501_22
    ldr d17, [x8, :lo12:.l501_22]
    adrp x8, .l501_23
    fcmp d8, #0.0
    fadd d2, d2, d3
    frintm d4, d2
    fmul d5, d4, d5
    fadd d0, d0, d5
    fmul d5, d4, d6
    fmul d4, d4, d17
    fadd d6, d5, d0
    fadd d1, d1, d4
    ldr d4, [x8, :lo12:.l501_23]
    adrp x8, .l501_24
    fsub d7, d6, d0
    fsub d16, d6, d7
    fsub d5, d5, d7
    fsub d0, d0, d16
    fadd d0, d5, d0
    ldr d5, [x8, :lo12:.l501_24]
    adrp x8, .l501_25
    fadd d1, d1, d0
    fadd d0, d6, d1
    fmul d4, d0, d4
    fadd d4, d4, d5
    ldr d5, [x8, :lo12:.l501_25]
    adrp x8, .l501_26
    fmul d4, d0, d4
    fadd d4, d4, d5
    ldr d5, [x8, :lo12:.l501_26]
    adrp x8, .l501_27
    fmul d4, d0, d4
    fadd d4, d4, d5
    ldr d5, [x8, :lo12:.l501_27]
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
    b.le .l501_28
    fmov d0, d9
    mov w0, w19
    b .l501_29
.l501_8:
    adrp x8, .l501_9
    adrp x9, .l501_10
    ldr d1, [x8, :lo12:.l501_9]
    adrp x8, .l501_11
    ldr d3, [x9, :lo12:.l501_10]
    fmul d1, d0, d1
    fsub d2, d1, d0
    fsub d1, d1, d2
    ldr d2, [x8, :lo12:.l501_11]
    adrp x8, .l501_12
    ldr d6, [x8, :lo12:.l501_12]
    adrp x8, .l501_13
    fmul d2, d0, d2
    fsub d4, d0, d1
    fmul d5, d1, d3
    fmul d1, d1, d6
    fsub d5, d5, d2
    fmul d3, d4, d3
    fadd d3, d5, d3
    ldr d5, [x8, :lo12:.l501_13]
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
.l501_14:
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
    b .l501_0
.l501_28:
    fsub d1, d6, d9
    fadd d12, d0, d1
    fmov d0, d8
    bl rint
    fmov d10, d0
    fabd d0, d8, d0
    adrp x21, .l501_11
    fmov d1, #0.25000000
    adrp x20, .l501_13
    fsub d8, d8, d10
    fcmp d0, d1
    b.le .l501_30
    fmov d1, #0.50000000
    adrp x8, .l501_10
    ldr d3, [x8, :lo12:.l501_10]
    adrp x8, .l501_12
    ldr d6, [x8, :lo12:.l501_12]
    fsub d0, d1, d0
    fmul d1, d0, d11
    fsub d2, d1, d0
    fsub d1, d1, d2
    ldr d2, [x21, :lo12:.l501_11]
    fmul d2, d0, d2
    fsub d4, d0, d1
    fmul d5, d1, d3
    fmul d1, d1, d6
    fsub d5, d5, d2
    fmul d3, d4, d3
    fadd d3, d5, d3
    ldr d5, [x20, :lo12:.l501_13]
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
    b .l501_31
.l501_30:
    fmul d1, d0, d11
    adrp x8, .l501_10
    ldr d3, [x8, :lo12:.l501_10]
    adrp x8, .l501_12
    ldr d6, [x8, :lo12:.l501_12]
    fsub d2, d1, d0
    fsub d1, d1, d2
    ldr d2, [x21, :lo12:.l501_11]
    fmul d2, d0, d2
    fsub d4, d0, d1
    fmul d5, d1, d3
    fmul d1, d1, d6
    fsub d5, d5, d2
    fmul d3, d4, d3
    fadd d3, d5, d3
    ldr d5, [x20, :lo12:.l501_13]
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
.l501_31:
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
    ldr d2, [x21, :lo12:.l501_11]
    fadd d0, d0, d1
    fadd d1, d3, d0
    fdiv d4, d2, d1
    fmul d6, d1, d11
    fsub d3, d3, d1
    fsub d16, d6, d1
    fadd d0, d0, d3
    ldr d3, [x20, :lo12:.l501_13]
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
.l501_29:
    ldp x20, x19, [sp, #64]
    ldp x30, x21, [sp, #48]
    ldp d9, d8, [sp, #32]
    ldp d11, d10, [sp, #16]
    ldr d12, [sp], #80
    b scalbn
    .section .rodata
    .balign 8
.l501_5:
    .xword 0x4065800000000000
.l501_9:
    .xword 0x41a0000002000000
.l501_10:
    .xword 0x400921fb58000000
.l501_11:
    .xword 0x400921fb54442d18
.l501_12:
    .xword 0x3e5dde9740000000
.l501_13:
    .xword 0x3ca1a62633145c07
.l501_19:
    .xword 0x40471547652b82fe
.l501_20:
    .xword 0xbf962e42fee00000
.l501_21:
    .xword 0xbd9a39ef35600000
.l501_22:
    .xword 0xbb993c7673007e5f
.l501_23:
    .xword 0x3f2a01a01a01a01a
.l501_24:
    .xword 0x3f56c16c16c16c17
.l501_25:
    .xword 0x3f81111111111111
.l501_26:
    .xword 0x3fa5555555555555
.l501_27:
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
    b.pl .l502_0
    mov w8, #-1
    b .l502_1
.l502_0:
    b.ne .l502_2
    fmov x8, d8
    cmp x8, #0
    mov w8, #-1
    cneg w8, w8, ge
    b .l502_1
.l502_2:
    mov w8, #1
.l502_1:
    mov x9, #9218868437227405312
    str w8, [x19]
    fmov d1, x9
    fcmp d0, d1
    b.mi .l502_3
    b.gt .l502_3
    fmul d11, d8, d8
    b .l502_4
.l502_3:
    mov x8, #4363988038922010624
    fmov d1, x8
    fcmp d0, d1
    b.pl .l502_5
    fcmp d8, #0.0
    b.ne .l502_6
    mov x8, #9218868437227405312
    fmov d11, x8
    b .l502_4
.l502_5:
    mov x8, #4877398396442247168
    fmov d0, x8
    fcmp d8, d0
    b.le .l502_7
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
    b.hs .l502_8
    movi d1, #0000000000000000
    fmov d0, d8
    bl __lasm_log
    b .l502_9
.l502_7:
    fcmp d8, #0.0
    b.pl .l502_10
    frintm d0, d8
    fcmp d0, d8
    b.ne .l502_11
    mov w8, #1
    fmov d11, x9
    str w8, [x19]
    b .l502_4
.l502_6:
    fmov x8, d8
    mov x9, #-4503599627370496
    and x8, x8, #0x7fffffffffffffff
    add x9, x8, x9
    sub x8, x8, #1
    lsr x9, x9, #53
    cmp x9, #1022
    mov x9, #4503599627370494
    ccmp x8, x9, #0, hi
    b.hi .l502_12
    movi d1, #0000000000000000
    bl __lasm_log
.l502_12:
    fneg d11, d0
    b .l502_4
.l502_8:
    mov x8, #9221120237041090560
    fcmp d8, #0.0
    fmov d0, x8
    mov x8, #-4503599627370496
    fmov d1, x8
    fcsel d0, d0, d8, mi
    fcsel d0, d1, d0, eq
.l502_9:
    fmov d1, #-1.00000000
    fadd d0, d0, d1
    fmul d11, d0, d8
.l502_4:
    fmov d0, d11
    ldp x20, x19, [sp, #80]
    ldp x22, x21, [sp, #64]
    ldp x30, x23, [sp, #48]
    ldp d9, d8, [sp, #32]
    ldp d11, d10, [sp, #16]
    ldr d12, [sp], #96
    ret
.l502_10:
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
    b.pl .l502_13
    adrp x8, .l502_14
    adrp x9, .l502_15
    fcmp d8, d0
    ldr d2, [x8, :lo12:.l502_14]
    ldr d3, [x9, :lo12:.l502_15]
    adrp x8, .l502_16
    ldr d4, [x8, :lo12:.l502_16]
    adrp x8, .l502_17
    adrp x9, .l502_18
    fmul d2, d1, d2
    fmul d3, d1, d3
    fsub d5, d2, d1
    fadd d3, d3, d4
    fsub d4, d2, d5
    fmul d3, d1, d3
    ldr d2, [x8, :lo12:.l502_17]
    adrp x8, .l502_19
    ldr d5, [x9, :lo12:.l502_18]
    adrp x9, .l502_20
    ldr d6, [x8, :lo12:.l502_19]
    fmul d7, d1, d2
    adrp x8, .l502_21
    fmul d16, d4, d5
    fadd d3, d3, d6
    ldr d6, [x8, :lo12:.l502_21]
    fsub d17, d1, d4
    adrp x8, .l502_22
    fmul d4, d4, d6
    ldr d18, [x8, :lo12:.l502_22]
    adrp x8, .l502_23
    fsub d16, d16, d7
    fmul d3, d1, d3
    fmul d5, d17, d5
    fmul d6, d17, d6
    fsub d4, d16, d4
    fadd d3, d3, d18
    ldr d16, [x9, :lo12:.l502_20]
    fadd d4, d5, d4
    fmul d3, d1, d3
    ldr d5, [x8, :lo12:.l502_23]
    fmul d5, d1, d5
    fsub d4, d4, d6
    fmul d6, d1, d1
    fadd d3, d3, d16
    fadd d4, d4, d5
    fmul d3, d6, d3
    fsub d3, d3, d4
    fsub d9, d3, d7
    b.pl .l502_24
    fmov d11, d9
    b .l502_4
.l502_13:
    fmov d12, #15.00000000
    fcmp d8, d12
    b.pl .l502_25
    movi d2, #0000000000000000
    movi d9, #0000000000000000
    adrp x8, .l502_14
    movi d1, #0000000000000000
    fmov d0, d8
    ldr d4, [x8, :lo12:.l502_14]
    fmov d3, #1.00000000
    fmov d10, #1.00000000
.l502_26:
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
    b.mi .l502_26
    b .l502_27
.l502_11:
    fmov d0, d8
    bl rint
    fmov d9, d0
    fabd d0, d8, d0
    adrp x23, .l502_28
    fmov d1, #0.25000000
    adrp x22, .l502_29
    adrp x21, .l502_30
    adrp x20, .l502_31
    fsub d10, d8, d9
    fcmp d0, d1
    b.le .l502_32
    fmov d1, #0.50000000
    adrp x8, .l502_14
    ldr d3, [x22, :lo12:.l502_29]
    ldr d6, [x21, :lo12:.l502_30]
    fsub d0, d1, d0
    ldr d1, [x8, :lo12:.l502_14]
    fmul d1, d0, d1
    fsub d2, d1, d0
    fsub d1, d1, d2
    ldr d2, [x23, :lo12:.l502_28]
    fmul d2, d0, d2
    fsub d4, d0, d1
    fmul d5, d1, d3
    fmul d1, d1, d6
    fsub d5, d5, d2
    fmul d3, d4, d3
    fadd d3, d5, d3
    ldr d5, [x20, :lo12:.l502_31]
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
    b .l502_33
.l502_24:
    movi d11, #0000000000000000
    fcmp d1, #0.0
    b.eq .l502_4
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
    b .l502_34
.l502_25:
    movi d1, #0000000000000000
    movi d9, #0000000000000000
    fmov d10, #1.00000000
    fmov d0, d8
.l502_27:
    bl __lasm_stirling
    fmov d11, d0
    fcmp d8, d12
    b.ge .l502_4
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
.l502_34:
    fadd d0, d0, d4
    fadd d0, d1, d0
    fadd d11, d2, d0
    b .l502_4
.l502_32:
    adrp x8, .l502_14
    ldr d3, [x22, :lo12:.l502_29]
    ldr d6, [x21, :lo12:.l502_30]
    ldr d1, [x8, :lo12:.l502_14]
    fmul d1, d0, d1
    fsub d2, d1, d0
    fsub d1, d1, d2
    ldr d2, [x23, :lo12:.l502_28]
    fmul d2, d0, d2
    fsub d4, d0, d1
    fmul d5, d1, d3
    fmul d1, d1, d6
    fsub d5, d5, d2
    fmul d3, d4, d3
    fadd d3, d5, d3
    ldr d5, [x20, :lo12:.l502_31]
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
.l502_33:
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
    b.pl .l502_35
    movi d16, #0000000000000000
    adrp x8, .l502_14
    fmov d6, #1.00000000
    ldr d7, [x8, :lo12:.l502_14]
.l502_36:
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
    b.mi .l502_36
    ldr d4, [x23, :lo12:.l502_28]
    fmul d5, d16, d4
.l502_35:
    adrp x8, .l502_14
    ldr d16, [x22, :lo12:.l502_29]
    ldr d19, [x21, :lo12:.l502_30]
    ldr d4, [x8, :lo12:.l502_14]
    fabs d2, d2
    mov x8, #-9223372036854775808
    fmul d6, d3, d4
    fsub d7, d6, d3
    fsub d6, d6, d7
    ldr d7, [x23, :lo12:.l502_28]
    fmul d7, d3, d7
    fsub d17, d3, d6
    fmul d18, d6, d16
    fmul d6, d6, d19
    fsub d18, d18, d7
    fmul d16, d17, d16
    fadd d16, d18, d16
    ldr d18, [x20, :lo12:.l502_31]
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
    b .l502_4
    .section .rodata
    .balign 8
.l502_14:
    .xword 0x41a0000002000000
.l502_15:
    .xword 0x3fc5b40cb100c306
.l502_16:
    .xword 0xbfca8b9c17aa6149
.l502_17:
    .xword 0x3fe2788cfc6fb619
.l502_18:
    .xword 0x3fe2788d00000000
.l502_19:
    .xword 0x3fd151322ac7d848
.l502_20:
    .xword 0x3fea51a6625307d3
.l502_21:
    .xword 0x3e3c824f38000000
.l502_22:
    .xword 0xbfd9a4d55beab2d7
.l502_23:
    .xword 0xbc56cb90701fbfab
.l502_28:
    .xword 0x400921fb54442d18
.l502_29:
    .xword 0x400921fb58000000
.l502_30:
    .xword 0x3e5dde9740000000
.l502_31:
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
    b.pl .l504_0
    fmov d0, #0.50000000
    adrp x8, .l504_1
    cmp w19, #0
    ldr d10, [x8, :lo12:.l504_1]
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
.l504_2:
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
    cbz w19, .l504_3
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
.l504_3:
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
    cbz w20, .l504_4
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
.l504_4:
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
    b.mi .l504_5
    cmp w8, #90
    add w8, w8, #1
    b.ne .l504_2
.l504_5:
    cbz w20, .l504_6
    movi d1, #0000000000000000
    movi d14, #0000000000000000
    bl __lasm_log
    adrp x8, .l504_7
    ldr d2, [x8, :lo12:.l504_7]
    adrp x8, .l504_8
    fadd d3, d0, d2
    fsub d4, d3, d0
    fsub d5, d3, d4
    fsub d2, d2, d4
    ldr d4, [x8, :lo12:.l504_8]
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
    cbz w19, .l504_9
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
.l504_9:
    fsub d2, d1, d12
    fneg d4, d12
    adrp x8, .l504_10
    fsub d0, d0, d11
    fsub d3, d2, d1
    fsub d5, d2, d3
    fsub d3, d4, d3
    fsub d1, d1, d5
    fadd d1, d3, d1
    ldr d3, [x8, :lo12:.l504_10]
    adrp x8, .l504_11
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
    ldr d6, [x8, :lo12:.l504_11]
    adrp x8, .l504_12
    ldr d17, [x8, :lo12:.l504_12]
    adrp x8, .l504_13
    ldr d2, [x8, :lo12:.l504_13]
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
    b .l504_6
.l504_0:
    mov x8, #4877398396442247168
    fmov d0, x8
    fcmp d8, d0
    b.pl .l504_14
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
.l504_15:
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
    b.mi .l504_16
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
    b.ne .l504_15
    b .l504_16
.l504_14:
    movi d9, #0000000000000000
    fmov d10, #1.00000000
.l504_16:
    fmov d0, d8
    add x0, sp, #8
    mov x1, sp
    bl sincos
    cbz w19, .l504_17
    ldp d1, d0, [sp]
    fadd d2, d0, d1
    fsub d0, d0, d1
    fneg d1, d2
    b .l504_18
.l504_17:
    ldp d1, d2, [sp]
    fadd d0, d1, d2
    fsub d1, d2, d1
.l504_18:
    fmul d2, d10, d0
    fmul d3, d9, d1
    cmp w20, #0
    fmul d1, d10, d1
    fmul d0, d9, d0
    adrp x8, .l504_19
    fsub d2, d2, d3
    fadd d0, d0, d1
    ldr d1, [x8, :lo12:.l504_19]
    fcsel d0, d2, d0, eq
    fmul d9, d0, d1
    fmov d0, d8
    bl sqrt
    fdiv d9, d9, d0
.l504_6:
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
.l504_1:
    .xword 0x41a0000002000000
.l504_7:
    .xword 0x3fe2788cfc6fb619
.l504_8:
    .xword 0xbc56cb90701fbfab
.l504_10:
    .xword 0x3ff921fb54442d18
.l504_11:
    .xword 0x3ff921fb58000000
.l504_12:
    .xword 0x3e4dde9740000000
.l504_13:
    .xword 0xbc91a62633145c07
    .balign 8
.l504_19:
    .xword 0x3fe20dd750429b6d
    .balign 4

j0:
    fabs d1, d0
    mov x8, #9218868437227405312
    fmov d2, x8
    fcmp d1, d2
    b.pl .l505_0
    fmov d0, d1
    mov w0, wzr
    mov w1, wzr
    b __lasm_bessel
.l505_0:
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
    b.pl .l506_0
    mov x8, #4485585228861014016
    fmov d1, x8
    fcmp d0, d1
    b.pl .l506_1
    fmov d0, #0.50000000
    fmul d2, d2, d0
    b .l506_2
.l506_0:
    fcmp d2, d2
    b.vs .l506_2
    movi v0.2d, #0xffffffffffffffff
    movi d1, #0000000000000000
    fneg v0.2d, v0.2d
    bsl v0.16b, v1.16b, v2.16b
    ret
.l506_1:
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
.l506_2:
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
    b.hs .l507_0
    mov w0, wzr
    mov w1, #1
    b __lasm_bessel
.l507_0:
    fcmp d0, #0.0
    b.ne .l507_1
    mov x8, #-4503599627370496
    fmov d1, x8
    b .l507_2
.l507_1:
    mov x8, #9218868437227405312
    movi d1, #0000000000000000
    fmov d2, x8
    fcmp d0, d2
    b.eq .l507_2
    mov x8, #9221120237041090560
    fcmp d0, #0.0
    fmov d1, x8
    fcsel d1, d1, d0, mi
.l507_2:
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
    b.hs .l508_0
    mov x8, #4363988038922010624
    fmov d1, x8
    fcmp d0, d1
    b.pl .l508_1
    adrp x8, .l508_2
    ldr d1, [x8, :lo12:.l508_2]
    fmul d0, d0, d1
    fmov d1, #-1.00000000
    fdiv d1, d1, d0
    b .l508_3
.l508_0:
    fcmp d0, #0.0
    b.ne .l508_4
    mov x8, #-4503599627370496
    fmov d1, x8
    b .l508_3
.l508_1:
    mov w0, #1
    mov w1, #1
    b __lasm_bessel
.l508_4:
    mov x8, #9218868437227405312
    movi d1, #0000000000000000
    fmov d2, x8
    fcmp d0, d2
    b.eq .l508_3
    mov x8, #9221120237041090560
    fcmp d0, #0.0
    fmov d1, x8
    fcsel d1, d1, d0, mi
.l508_3:
    fmov d0, d1
    ret
    .section .rodata
    .balign 8
.l508_2:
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
    b.vs .l509_0
    fneg d1, d0
    cmp w0, #0
    cneg w19, w0, mi
    fcsel d2, d1, d0, lt
    subs w20, w19, #1
    b.hi .l509_1
    cbz w0, .l509_2
    ldp x20, x19, [sp, #80]
    fmov d0, d2
    ldp d9, d8, [sp, #48]
    ldr x30, [sp, #64]
    ldp d11, d10, [sp, #32]
    ldp d13, d12, [sp, #16]
    add sp, sp, #96
    b j1
.l509_1:
    fmov x8, d0
    mov x9, #9218868437227405312
    and x8, x8, #0x7fffffffffffffff
    cmp x8, x9
    ccmp x8, #0, #4, ne
    b.ne .l509_3
    movi v0.2d, #0xffffffffffffffff
    movi d1, #0000000000000000
    tst w19, #0x1
    fneg v0.2d, v0.2d
    bsl v0.16b, v1.16b, v2.16b
    fcsel d0, d1, d0, eq
    b .l509_0
.l509_3:
    fabs d8, d0
    scvtf d0, w19
    str q2, [sp]
    fcmp d8, d0
    b.ge .l509_4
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
    b.lt .l509_5
    fmov d0, #1.00000000
    add w8, w8, w19
    add w8, w8, #61
.l509_6:
    sub w8, w8, #1
    scvtf d1, w8
    cmp w8, w19
    fmul d1, d9, d1
    fsub d1, d1, d11
    fdiv d11, d0, d1
    b.gt .l509_6
.l509_5:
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
.l509_7:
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
    b.gt .l509_7
    fmov d0, d8
    mov w0, wzr
    mov w1, wzr
    bl __lasm_bessel
    mov x8, #4485585228861014016
    fmov d9, d0
    fmov d1, x8
    fcmp d8, d1
    b.pl .l509_8
    fmov d0, #0.50000000
    fmul d0, d8, d0
    b .l509_9
.l509_2:
    fabs d1, d0
    mov x8, #9218868437227405312
    fmov d2, x8
    fcmp d1, d2
    b.pl .l509_10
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
.l509_4:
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
.l509_11:
    scvtf d1, w8
    fmov d2, d0
    subs w20, w20, #1
    add w8, w8, #2
    fdiv d1, d1, d8
    fmul d0, d0, d1
    fsub d0, d0, d9
    fmov d9, d2
    b.ne .l509_11
.l509_12:
    movi d1, #0000000000000000
    ldr q3, [sp]
    tst w19, #0x1
    fneg d2, d0
    fccmp d3, d1, #0, ne
    fcsel d0, d0, d2, pl
    b .l509_0
.l509_10:
    movi d1, #0000000000000000
    fcmp d0, d0
    fcsel d0, d1, d0, vc
.l509_0:
    ldp x20, x19, [sp, #80]
    ldr x30, [sp, #64]
    ldp d9, d8, [sp, #48]
    ldp d11, d10, [sp, #32]
    ldp d13, d12, [sp, #16]
    add sp, sp, #96
    ret
.l509_8:
    fmov d0, d8
    mov w0, #1
    mov w1, wzr
    bl __lasm_bessel
.l509_9:
    fdiv d1, d0, d13
    fabs d3, d9
    fabs d0, d0
    fcmp d3, d0
    fdiv d2, d9, d12
    fcsel d0, d1, d2, lt
    fcmp d10, #0.0
    fmul d0, d11, d0
    b.le .l509_12
    fcmp d0, #0.0
    b.eq .l509_12
    mov x8, #3256102530588868608
    fmov d1, #-1.00000000
    fmov d2, x8
.l509_13:
    fadd d10, d10, d1
    fmul d0, d0, d2
    fcmp d10, #0.0
    b.le .l509_12
    fcmp d0, #0.0
    b.ne .l509_13
    b .l509_12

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
    b.hs .l510_0
    fmov d0, d8
    mov w19, w0
    bl y0
    fmov d9, d0
    fmov d0, d8
    bl y1
    cbz w19, .l510_1
    cmp w21, #2
    b.lo .l510_2
    mov x8, #-4503599627370496
    fmov d1, x8
    fcmp d0, d1
    b.le .l510_2
    mov w8, #2
    mov x9, #-4503599627370496
    mov w10, #2
.l510_3:
    scvtf d1, w8
    fmov d2, d9
    cmp w10, w21
    fmov d9, d0
    fdiv d1, d1, d8
    fmul d0, d0, d1
    fsub d0, d0, d2
    b.hs .l510_2
    fmov d1, x9
    add w10, w10, #1
    add w8, w8, #2
    fcmp d0, d1
    b.gt .l510_3
.l510_2:
    fneg d1, d0
    mov w8, #-2147483647
    cmp w20, w8
    fcsel d9, d1, d0, eq
    b .l510_1
.l510_0:
    fcmp d8, #0.0
    b.ne .l510_4
    mov x8, #-4503599627370496
    fmov d0, x8
    b .l510_5
.l510_4:
    mov x8, #9218868437227405312
    movi d0, #0000000000000000
    fmov d1, x8
    fcmp d8, d1
    b.eq .l510_5
    mov x8, #9221120237041090560
    fcmp d8, #0.0
    fmov d0, x8
    fcsel d0, d0, d8, mi
.l510_5:
    movi d1, #0000000000000000
    mov w8, #-2147483647
    fneg d2, d0
    cmp w20, w8
    fccmp d8, d1, #0, eq
    fcsel d9, d2, d0, eq
.l510_1:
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
    b.hs .l517_0
    str x30, [sp, #-16]!
    movi d1, #0000000000000000
    bl __lasm_log
    ldr x30, [sp], #16
    b .l517_1
.l517_0:
    mov x8, #9221120237041090560
    fcmp s1, #0.0
    fmov d1, x8
    mov x8, #-4503599627370496
    fcsel d0, d1, d0, mi
    fmov d1, x8
    fcsel d0, d1, d0, eq
.l517_1:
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
    b.pl .l538_0
    str x30, [sp, #-16]!
    fmov d0, d1
    mov w0, wzr
    mov w1, wzr
    bl __lasm_bessel
    ldr x30, [sp], #16
    b .l538_1
.l538_0:
    movi d1, #0000000000000000
    fcmp s0, s0
    fcsel d0, d1, d2, vc
.l538_1:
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
    b.vc .l559_0
    fsub d18, d0, d0
    fcmp d0, d0
    cset w8, vc
    fcmp d18, d18
    csel w9, wzr, w8, vc
    cmp w9, #1
    b.ne .l559_1
    fsub d18, d1, d1
    b .l559_2
.l559_1:
    fcmp d1, d1
    mov w8, #1
    b.vs .l559_3
    fsub d18, d1, d1
    fcmp d18, d18
    b.vc .l559_3
.l559_2:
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
.l559_3:
    fsub d18, d2, d2
    fcmp d2, d2
    b.vs .l559_4
    fcmp d18, d18
    b.vc .l559_4
    fsub d19, d3, d3
    b .l559_5
.l559_4:
    fcmp d3, d3
    b.vs .l559_6
    fsub d19, d3, d3
    fcmp d19, d19
    b.vc .l559_6
.l559_5:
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
.l559_7:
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
.l559_0:
    fmov d0, d4
    fmov d1, d5
    ret
.l559_6:
    cbz w8, .l559_7
    fcmp d17, d17
    b.vs .l559_8
    fsub d17, d17, d17
    fcmp d17, d17
    b.vs .l559_9
.l559_8:
    fcmp d16, d16
    b.vs .l559_10
    fsub d16, d16, d16
    fcmp d16, d16
    b.vs .l559_9
.l559_10:
    fcmp d7, d7
    b.vs .l559_11
    fsub d7, d7, d7
    fcmp d7, d7
    b.vs .l559_9
.l559_11:
    fcmp d6, d6
    b.vs .l559_0
    fsub d6, d6, d6
    fcmp d6, d6
    b.vc .l559_0
.l559_9:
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
    b .l559_7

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
    b.eq .l560_0
    b.vs .l560_0
    fsub d2, d0, d0
    fmov d4, d8
    fmov d3, d9
    fcmp d2, d2
    b.vs .l560_0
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
.l560_0:
    fcmp d10, d11
    fcsel d0, d10, d11, gt
    fcmp d0, #0.0
    b.eq .l560_1
    b.vs .l560_1
    fsub d2, d0, d0
    fcmp d2, d2
    b.vs .l560_1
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
.l560_1:
    fmul d0, d3, d3
    fmul d2, d4, d4
    fadd d11, d2, d0
    fcmp d11, #0.0
    b.eq .l560_2
    ldr q0, [sp, #48]
    fsub d5, d0, d0
    fsub d0, d1, d1
    fcmp d5, d5
    b.vs .l560_3
    fcmp d0, d0
    b.vc .l560_2
.l560_3:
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
    b.vs .l560_4
    bit v1.16b, v2.16b, v3.16b
.l560_4:
    fmov d4, d8
    fmov d3, d9
.l560_2:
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
    b.vc .l560_5
    fcmp d1, d1
    b.vc .l560_5
    fcmp d11, #0.0
    ldr q5, [sp, #32]
    b.ne .l560_6
    fcmp d5, d5
    b.vc .l560_7
    ldr q0, [sp, #48]
    fcmp d0, d0
    b.vc .l560_7
.l560_6:
    ldr q2, [sp, #48]
    ldr q4, [sp, #16]
    fsub d0, d2, d2
    fcmp d2, d2
    b.vs .l560_8
    fcmp d0, d0
    b.vc .l560_8
    fsub d2, d4, d4
    ldr q6, [sp]
    fcmp d2, d2
    b.vc .l560_9
    b .l560_10
.l560_8:
    fsub d2, d4, d4
    ldr q6, [sp]
    fcmp d2, d5
    b.vs .l560_10
    fsub d3, d5, d5
    fcmp d3, d3
    b.vc .l560_10
.l560_9:
    fsub d2, d6, d6
    fcmp d2, d2
    b.vs .l560_11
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
    b .l560_5
.l560_7:
    movi v0.2d, #0xffffffffffffffff
    mov x8, #9218868437227405312
    ldr q2, [sp, #16]
    fmov d1, x8
    fneg v0.2d, v0.2d
    bsl v0.16b, v1.16b, v2.16b
    ldr q1, [sp, #48]
    fmul d10, d0, d1
    fmul d1, d0, d5
    b .l560_5
.l560_11:
    fsub d2, d4, d4
.l560_10:
    fcmp d4, d4
    b.vs .l560_12
    fcmp d2, d2
    b.vc .l560_12
    fcmp d0, d0
    b.vc .l560_13
    b .l560_5
.l560_12:
    fsub d3, d6, d6
    fcmp d3, d3
    b.vc .l560_5
    fcmp d0, d6
    b.vs .l560_5
.l560_13:
    fsub d0, d5, d5
    fcmp d0, d0
    b.vs .l560_5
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
.l560_5:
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
    b.vc .l561_0
    fsub s18, s0, s0
    fcmp s0, s0
    cset w8, vc
    fcmp s18, s18
    csel w9, wzr, w8, vc
    cmp w9, #1
    b.ne .l561_1
    fsub s18, s1, s1
    b .l561_2
.l561_1:
    fcmp s1, s1
    mov w8, #1
    b.vs .l561_3
    fsub s18, s1, s1
    fcmp s18, s18
    b.vc .l561_3
.l561_2:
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
.l561_3:
    fsub s18, s2, s2
    fcmp s2, s2
    b.vs .l561_4
    fcmp s18, s18
    b.vc .l561_4
    fsub s19, s3, s3
    b .l561_5
.l561_4:
    fcmp s3, s3
    b.vs .l561_6
    fsub s19, s3, s3
    fcmp s19, s19
    b.vc .l561_6
.l561_5:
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
.l561_7:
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
.l561_0:
    fmov s0, s4
    fmov s1, s5
    ret
.l561_6:
    cbz w8, .l561_7
    fcmp s17, s17
    b.vs .l561_8
    fsub s17, s17, s17
    fcmp s17, s17
    b.vs .l561_9
.l561_8:
    fcmp s16, s16
    b.vs .l561_10
    fsub s16, s16, s16
    fcmp s16, s16
    b.vs .l561_9
.l561_10:
    fcmp s7, s7
    b.vs .l561_11
    fsub s7, s7, s7
    fcmp s7, s7
    b.vs .l561_9
.l561_11:
    fcmp s6, s6
    b.vs .l561_0
    fsub s6, s6, s6
    fcmp s6, s6
    b.vc .l561_0
.l561_9:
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
    b .l561_7

__lasm_divsc3:
    fmul s4, s2, s2
    fmul s5, s3, s3
    fadd s6, s4, s5
    fsub s5, s0, s0
    fsub s4, s1, s1
    fcmp s6, #0.0
    fccmp s5, s4, #0, ne
    b.vs .l562_0
.l562_1:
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
    b.vc .l562_2
    fcmp s6, #0.0
    b.ne .l562_3
    fcmp s1, s1
    b.vc .l562_4
    fcmp s0, s0
    b.vc .l562_4
.l562_3:
    fsub s6, s0, s0
    fcmp s0, s0
    b.vs .l562_5
    fcmp s6, s6
    b.vc .l562_5
    fsub s7, s2, s2
    fcmp s7, s7
    b.vc .l562_6
    b .l562_7
.l562_5:
    fsub s7, s2, s2
    fcmp s7, s1
    b.vs .l562_7
    fsub s16, s1, s1
    fcmp s16, s16
    b.vc .l562_7
.l562_6:
    fsub s7, s3, s3
    fcmp s7, s7
    b.vs .l562_8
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
    b .l562_2
.l562_4:
    mov w8, #2139095040
    mvni v3.4s, #128, lsl #24
    fmov s4, w8
    bit v2.16b, v4.16b, v3.16b
    fmul s4, s2, s0
    fmul s5, s2, s1
    b .l562_2
.l562_0:
    mvni v16.4s, #128, lsl #24
    movi d7, #0000000000000000
    fcmp s5, s5
    mov v17.16b, v16.16b
    bsl v17.16b, v7.16b, v0.16b
    fcsel s0, s0, s17, vs
    fcmp s4, s4
    b.vs .l562_1
    bit v1.16b, v7.16b, v16.16b
    b .l562_1
.l562_8:
    fsub s7, s2, s2
.l562_7:
    fcmp s2, s2
    b.vs .l562_9
    fcmp s7, s7
    b.vc .l562_9
    fcmp s6, s6
    b.vc .l562_10
    b .l562_2
.l562_9:
    fsub s16, s3, s3
    fcmp s16, s16
    b.vc .l562_2
    fcmp s6, s3
    b.vs .l562_2
.l562_10:
    fsub s6, s1, s1
    fcmp s6, s6
    b.vs .l562_2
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
.l562_2:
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
    b.hs .l569_0
    mov x0, xzr
    cbz x4, .l569_1
    mov x1, xzr
    stp x8, x9, [x4]
    ret
.l569_0:
    cbz x3, .l569_2
    clz x10, x3
    cbz x10, .l569_3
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
.l569_4:
    udiv x17, x9, x14
    lsr x18, x12, #32
    mov w16, w1
    msub x0, x17, x14, x9
.l569_5:
    lsr x1, x17, #32
    cbnz x1, .l569_6
    mul x1, x17, x15
    orr x2, x18, x0, lsl #32
    cmp x1, x2
    b.ls .l569_7
.l569_6:
    add x0, x0, x14
    sub x17, x17, #1
    lsr x1, x0, #32
    cbz x1, .l569_5
.l569_7:
    orr x9, x18, x9, lsl #32
    orr x12, x17, x12, lsl #32
    mov w1, wzr
    msub x9, x17, x8, x9
    tbnz w16, #0, .l569_4
    and x14, x11, #0xfffffffffffffffe
    and x13, x13, #0xfffffffffffffffe
    mul x15, x14, x12
    umulh x14, x14, x12
    cmp x13, x15
    sbcs xzr, x9, x14
    cset w16, lo
    sub x0, x12, x16
    cbz x4, .l569_1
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
    b .l569_8
.l569_2:
    cbz x2, .l569_9
    cbz x9, .l569_10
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
.l569_11:
    udiv x14, x8, x11
    lsr x15, x1, #32
    mov w13, w17
    msub x16, x14, x11, x8
.l569_12:
    lsr x17, x14, #32
    cbnz x17, .l569_13
    mul x17, x14, x12
    orr x18, x15, x16, lsl #32
    cmp x17, x18
    b.ls .l569_14
.l569_13:
    add x16, x16, x11
    sub x14, x14, #1
    lsr x17, x16, #32
    cbz x17, .l569_12
.l569_14:
    orr x8, x15, x8, lsl #32
    orr x1, x14, x1, lsl #32
    mov w17, wzr
    msub x8, x14, x9, x8
    tbnz w13, #0, .l569_11
    mov w17, #1
.l569_15:
    udiv x14, x8, x11
    lsr x15, x0, #32
    mov w13, w17
    msub x16, x14, x11, x8
.l569_16:
    lsr x17, x14, #32
    cbnz x17, .l569_17
    mul x17, x14, x12
    orr x18, x15, x16, lsl #32
    cmp x17, x18
    b.ls .l569_18
.l569_17:
    add x16, x16, x11
    sub x14, x14, #1
    lsr x17, x16, #32
    cbz x17, .l569_16
.l569_18:
    orr x8, x15, x8, lsl #32
    orr x0, x14, x0, lsl #32
    mov w17, wzr
    msub x8, x14, x9, x8
    tbnz w13, #0, .l569_15
    cbz x4, .l569_19
    lsr x8, x8, x10
    stp x8, xzr, [x4]
    ret
.l569_3:
    mov x1, xzr
    cbz x4, .l569_20
    subs x8, x8, x2
    sbc x9, x9, x3
    stp x8, x9, [x4]
.l569_20:
    mov w0, #1
    ret
.l569_10:
    udiv x0, x8, x2
    cbz x4, .l569_1
    msub x8, x0, x2, x8
    str xzr, [x4, #8]
.l569_8:
    str x8, [x4]
.l569_1:
    mov x1, xzr
.l569_19:
    ret
.l569_9:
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
    cbz x1, .l576_0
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
.l576_0:
    ucvtf d0, x0
    ret

__floattidf:
    tbnz x1, #63, .l577_0
    b __floatuntidf
.l577_0:
    str x30, [sp, #-16]!
    negs x0, x0
    ngc x1, x1
    bl __floatuntidf
    fneg d0, d0
    ldr x30, [sp], #16
    ret

__floatuntisf:
    cbz x1, .l578_0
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
.l578_0:
    ucvtf s0, x0
    ret

__floattisf:
    tbnz x1, #63, .l579_0
    b __floatuntisf
.l579_0:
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
    b.ge .l580_0
    mov x0, xzr
    mov x1, xzr
    ret
.l580_0:
    mov x8, #5183643171103440896
    fmov d1, x8
    fcmp d0, d1
    b.ge .l580_1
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
.l580_1:
    mov x0, #-1
    mov x1, #-1
    ret

__fixdfti:
    fabs d1, d0
    mov x8, #5179139571476070400
    fmov d2, x8
    fcmp d1, d2
    b.ge .l581_0
    fmov d2, #1.00000000
    fcmp d1, d2
    b.ge .l581_1
    mov x8, xzr
    mov x9, xzr
    b .l581_2
.l581_0:
    fcmp d0, #0.0
    mov x8, #-9223372036854775808
    mov x9, #9223372036854775807
    csel x1, x9, x8, gt
    csetm x0, gt
    ret
.l581_1:
    mov x8, #5183643171103440896
    fmov d2, x8
    fcmp d1, d2
    b.ge .l581_3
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
    b .l581_2
.l581_3:
    mov x8, #-1
    mov x9, #-1
.l581_2:
    negs x10, x8
    ngc x11, x9
    fcmp d0, #0.0
    csel x0, x10, x8, mi
    csel x1, x11, x9, mi
    ret

__fixunssfti:
    fmov s1, #1.00000000
    fcmp s0, s1
    b.ge .l582_0
    mov x0, xzr
    mov x1, xzr
    ret
.l582_0:
    fcvt d0, s0
    mov x8, #5183643171103440896
    fmov d1, x8
    fcmp d0, d1
    b.ge .l582_1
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
.l582_1:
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
.l584_0:
    neg w10, w9
    lsr w11, w9, #1
    lsr w10, w8, w10
    cmp w10, #0
    csel w10, w9, wzr, eq
    cmp w9, #2
    mov w9, w11
    lsl w8, w8, w10
    add w0, w10, w0
    b.hs .l584_0
    ret

__clzdi2:
    lsr x8, x0, #32
    cbz w8, .l585_0
    mov w0, wzr
    mov w9, #16
.l585_1:
    neg w10, w9
    lsr w11, w9, #1
    lsr w10, w8, w10
    cmp w10, #0
    csel w10, w9, wzr, eq
    cmp w9, #2
    mov w9, w11
    lsl w8, w8, w10
    add w0, w10, w0
    b.hs .l585_1
    ret
.l585_0:
    mov w9, #16
.l585_2:
    neg w10, w9
    lsr w11, w9, #1
    lsr w10, w0, w10
    cmp w10, #0
    csel w10, w9, wzr, eq
    cmp w9, #1
    mov w9, w11
    lsl w0, w0, w10
    add w8, w10, w8
    b.hi .l585_2
    add w0, w8, #32
    ret

__ctzsi2:
    neg w10, w0
    mov w8, wzr
    mov w9, #16
    and w10, w10, w0
.l586_0:
    neg w11, w9
    lsr w12, w9, #1
    lsr w11, w10, w11
    cmp w11, #0
    csel w11, w9, wzr, eq
    cmp w9, #1
    mov w9, w12
    lsl w10, w10, w11
    add w8, w11, w8
    b.hi .l586_0
    mov w9, #31
    sub w0, w9, w8
    ret

__ctzdi2:
    mov w8, wzr
    cbz w0, .l587_0
    neg w9, w0
    mov w10, #16
    and w9, w9, w0
.l587_1:
    neg w11, w10
    lsr w12, w10, #1
    lsr w11, w9, w11
    cmp w11, #0
    csel w11, w10, wzr, eq
    cmp w10, #1
    mov w10, w12
    lsl w9, w9, w11
    add w8, w11, w8
    b.hi .l587_1
    mov w9, #31
    b .l587_2
.l587_0:
    lsr x9, x0, #32
    neg w10, w9
    and w9, w10, w9
    mov w10, #16
.l587_3:
    neg w11, w10
    lsr w12, w10, #1
    lsr w11, w9, w11
    cmp w11, #0
    csel w11, w10, wzr, eq
    cmp w10, #1
    mov w10, w12
    lsl w9, w9, w11
    add w8, w11, w8
    b.hi .l587_3
    mov w9, #63
.l587_2:
    sub w0, w9, w8
    ret

__ffsdi2:
    cbz x0, .l588_0
    str x30, [sp, #-16]!
    bl __ctzdi2
    add w0, w0, #1
    ldr x30, [sp], #16
.l588_0:
    ret

__ffssi2:
    cbz w0, .l589_0
    neg w9, w0
    mov w8, wzr
    mov w10, #16
    and w9, w9, w0
.l589_1:
    neg w11, w10
    lsr w12, w10, #1
    lsr w11, w9, w11
    cmp w11, #0
    csel w11, w10, wzr, eq
    cmp w10, #1
    mov w10, w12
    lsl w9, w9, w11
    add w8, w11, w8
    b.hi .l589_1
    mov w9, #32
    sub w0, w9, w8
.l589_0:
    ret

ffs:
    cbz w0, .l590_0
    neg w9, w0
    mov w8, wzr
    mov w10, #16
    and w9, w9, w0
.l590_1:
    neg w11, w10
    lsr w12, w10, #1
    lsr w11, w9, w11
    cmp w11, #0
    csel w11, w10, wzr, eq
    cmp w10, #1
    mov w10, w12
    lsl w9, w9, w11
    add w8, w11, w8
    b.hi .l590_1
    mov w9, #32
    sub w0, w9, w8
.l590_0:
    ret

ffsll:
    cbz x0, .l591_0
    str x30, [sp, #-16]!
    bl __ctzdi2
    add w0, w0, #1
    ldr x30, [sp], #16
.l591_0:
    ret

ffsl:
    cbz x0, .l592_0
    str x30, [sp, #-16]!
    bl __ctzdi2
    add w0, w0, #1
    ldr x30, [sp], #16
.l592_0:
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
    b.ne .l600_0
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
    b .l600_1
.l600_0:
    add w10, w10, w2, asr #1
    sub w10, w10, #1023
    cmp w10, w2
    b.ge .l600_2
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
.l600_1:
    orr w0, w9, w8
    ret
.l600_2:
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
    cbz x8, .l610_0
    mov w8, #32767
    cmp w1, w8
    b.lt .l610_1
    mov x8, xzr
    orr x0, x0, #0x7fff000000000000
    b .l610_0
.l610_1:
    cmp w1, #0
    b.gt .l610_2
    mov w8, #1
    mov w9, #128
    sub w8, w8, w1
    cmp w8, #128
    csel w8, w8, w9, lt
    cmp w8, #127
    b.ls .l610_3
    mov w1, wzr
    mov x2, xzr
    mov w3, #1
    b .l610_2
.l610_3:
    cmn w1, #63
    b.gt .l610_4
    neg w9, w8
    cmn w1, #63
    lsr x8, x2, x8
    lsl x9, x2, x9
    mov w1, wzr
    mov x2, xzr
    csel x9, xzr, x9, eq
    orr x9, x9, x3
    cmp x9, #0
    b .l610_5
.l610_4:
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
.l610_5:
    cset w9, ne
    orr x3, x8, x9
.l610_2:
    mov x8, #-281474976710656
    cmp w1, #0
    and x10, x3, #0x7fff
    add x8, x8, x1, lsl #48
    csel x9, xzr, x8, eq
    extr x8, x2, x3, #15
    cmp x10, #4, lsl #12
    add x9, x9, x2, lsr #15
    b.hi .l610_6
    b.ne .l610_7
    tbz w8, #0, .l610_7
.l610_6:
    adds x8, x8, #1
    cinc x9, x9, hs
.l610_7:
    orr x0, x9, x0
.l610_0:
    stp x8, x0, [sp, #-16]!
    ldr q0, [sp], #16
    ret

__lasm_quad_sum:
    sub sp, sp, #128
    mov x10, #9223090561878065152
    and x9, x0, #0x7fff000000000000
    and x8, x2, #0x7fff000000000000
    cmp x9, x10
    b.eq .l611_0
    cmp x8, x10
    b.eq .l611_0
    orr x9, x1, x0, lsl #1
    cbnz x9, .l611_1
    orr x8, x3, x2, lsl #1
    cbz x8, .l611_2
.l611_1:
    ubfx x11, x0, #48, #15
    cbz w11, .l611_3
    extr x8, x0, x1, #49
    lsl x10, x1, #15
    orr x8, x8, #0x8000000000000000
    b .l611_4
.l611_0:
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
    b.hi .l611_5
    tbnz w13, #0, .l611_5
    tbz w12, #0, .l611_6
    mov x9, #9223090561878065152
    cmp x11, x9
    cset w8, eq
    cmp x3, #0
    csel w8, wzr, w8, eq
    cmp x11, x9
    b.hi .l611_7
    tbz w8, #0, .l611_8
.l611_7:
    orr x8, x2, #0x800000000000
    stp x3, x8, [sp, #32]
    ldr q0, [sp, #32]
    b .l611_9
.l611_5:
    tbz w12, #0, .l611_8
    lsr x8, x0, #47
    tst x2, #0x800000000000
    cset w9, eq
    tst w8, w9
    csel x9, x2, x0, ne
    csel x8, x3, x1, ne
    orr x9, x9, #0x800000000000
    stp x8, x9, [sp]
    ldr q0, [sp]
    b .l611_9
.l611_8:
    orr x8, x0, #0x800000000000
    stp x1, x8, [sp, #16]
    ldr q0, [sp, #16]
    b .l611_9
.l611_3:
    and x8, x0, #0xffffffffffff
    orr x10, x8, x1
    cbz x10, .l611_10
    mov w10, wzr
    mov w12, #32
    cbz x8, .l611_11
    mov x11, x8
.l611_12:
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
    b.hs .l611_12
    cmp x11, #0
    cinc w11, w10, eq
    cbnz w11, .l611_13
    mov x10, x1
    b .l611_14
.l611_6:
    cmp x9, x10
    b.ne .l611_15
    cmp x0, x2
    b.eq .l611_16
    mov x9, #9223090561878065152
    cmp x8, x9
    b.ne .l611_16
    adrp x8, .l611_17
    ldr q0, [x8, :lo12:.l611_17]
    b .l611_9
.l611_2:
    and x8, x2, x0
    stp xzr, x8, [sp, #80]
    ldr q0, [sp, #80]
    b .l611_9
.l611_15:
    stp x3, x2, [sp, #64]
    ldr q0, [sp, #64]
    b .l611_9
.l611_10:
    mov w11, wzr
    mov x10, x1
    b .l611_4
.l611_11:
    mov x11, x1
.l611_18:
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
    b.hi .l611_18
    cmp x11, #0
    cinc w10, w10, eq
    add w11, w10, #64
.l611_13:
    cmp w11, #64
    b.lt .l611_19
    lsl x8, x1, x11
    mov x10, xzr
    b .l611_14
.l611_19:
    lsr x10, x1, #1
    mov w12, w11
    mvn w13, w11
    lsl x8, x8, x12
    lsr x13, x10, x13
    lsl x10, x1, x11
    orr x8, x8, x13
.l611_14:
    mov w12, #16
    sub w11, w12, w11
.l611_4:
    ubfx x16, x2, #48, #15
    cbz w16, .l611_20
    extr x12, x2, x3, #49
    lsl x15, x3, #15
    orr x12, x12, #0x8000000000000000
    cbz x9, .l611_21
.l611_22:
    orr x9, x3, x2, lsl #1
    cbz x9, .l611_23
    cmp w11, w16
    and x13, x0, #0x8000000000000000
    and x18, x2, #0x8000000000000000
    b.ge .l611_24
.l611_25:
    mov x0, x18
    mov w9, w16
    mov x14, x12
    mov x17, x15
    b .l611_26
.l611_20:
    and x12, x2, #0xffffffffffff
    orr x13, x12, x3
    cbz x13, .l611_27
    mov w13, wzr
    mov w15, #32
    cbz x12, .l611_28
    mov x14, x12
.l611_29:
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
    b.hs .l611_29
    cmp x14, #0
    cinc w13, w13, eq
    cbnz w13, .l611_30
    mov x15, x3
    b .l611_31
.l611_23:
    stp x1, x0, [sp, #112]
    ldr q0, [sp, #112]
    b .l611_9
.l611_24:
    b.ne .l611_32
    cmp x10, x15
    cset w9, hs
    cmp x8, x12
    cset w14, hs
    csel w9, w9, w14, eq
    tbz w9, #0, .l611_25
    mov x0, x13
    mov w9, w11
    mov x14, x8
    mov x17, x10
    mov x10, x15
    mov x8, x12
    b .l611_33
.l611_27:
    mov w16, wzr
    mov x15, x3
    cbnz x9, .l611_22
    b .l611_21
.l611_32:
    mov x0, x13
    mov w9, w11
    mov x14, x8
    mov x17, x10
    mov x10, x15
    mov x8, x12
    mov w11, w16
.l611_33:
    mov x13, x18
.l611_26:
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
    b.eq .l611_34
    cmp w16, #128
    b.lt .l611_35
    orr x11, x11, x8
    mov x8, xzr
    cmp x11, #0
    cset w11, ne
    b .l611_34
.l611_35:
    cmp w16, #64
    b.lt .l611_36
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
    b .l611_34
.l611_28:
    mov x14, x3
.l611_37:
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
    b.hi .l611_37
    cmp x14, #0
    cinc w13, w13, eq
    add w13, w13, #64
.l611_30:
    cmp w13, #64
    b.lt .l611_38
    lsl x12, x3, x13
    mov x15, xzr
    b .l611_31
.l611_38:
    lsr x14, x3, #1
    mov w15, w13
    mvn w16, w13
    lsl x12, x12, x15
    lsl x15, x3, x13
    lsr x14, x14, x16
    orr x12, x12, x14
.l611_31:
    mov w14, #16
    sub w16, w14, w13
    cbnz x9, .l611_22
.l611_21:
    stp x3, x2, [sp, #96]
    ldr q0, [sp, #96]
    b .l611_9
.l611_16:
    stp x1, x0, [sp, #48]
    ldr q0, [sp, #48]
    b .l611_9
.l611_36:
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
.l611_34:
    lsr x14, x14, #2
    cmp x0, x13
    orr x10, x10, x12
    b.ne .l611_39
    adds x3, x11, x10
    adc x2, x8, x14
    b .l611_40
.l611_39:
    subs x3, x10, x11
    sub x8, x14, x8
    cset w10, lo
    sub x2, x8, x10
.l611_40:
    orr x8, x3, x2
    cbz x8, .l611_41
    add w8, w9, #2
    mov w9, wzr
    mov w11, #32
    cbz x2, .l611_42
    mov x10, x2
.l611_43:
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
    b.hs .l611_43
    cmp x10, #0
    cinc w9, w9, eq
    sub w1, w8, w9
    cbnz w9, .l611_44
    b .l611_45
.l611_41:
    adrp x8, .l611_46
    ldr q0, [x8, :lo12:.l611_46]
.l611_9:
    add sp, sp, #128
    ret
.l611_42:
    mov x10, x3
.l611_47:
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
    b.hi .l611_47
    cmp x10, #0
    cinc w9, w9, eq
    add w9, w9, #64
    sub w1, w8, w9
.l611_44:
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
.l611_45:
    add sp, sp, #128
    b __lasm_quad_pack
    .section .rodata
.l611_17:
    .xword 0x0000000000000000, 0x7fff800000000000
    .balign 16
.l611_46:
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
    b.eq .l614_0
    and x12, x13, #0x7fff000000000000
    cmp x12, x10
    b.eq .l614_0
    orr x10, x8, x11, lsl #1
    cbz x10, .l614_1
    orr x10, x9, x13, lsl #1
    cbz x10, .l614_1
    ubfx x10, x11, #48, #15
    cbz w10, .l614_2
    extr x11, x11, x8, #49
    lsl x8, x8, #15
    orr x11, x11, #0x8000000000000000
    b .l614_3
.l614_0:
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
    b.hi .l614_4
    tbnz w10, #0, .l614_4
    tbz w14, #0, .l614_5
    cmp x9, #0
    mov x10, #9223090561878065152
    cset w14, ne
    cmp x12, x10
    csel w10, wzr, w14, ne
    b.hi .l614_6
    tbz w10, #0, .l614_7
.l614_6:
    orr x8, x13, #0x800000000000
    stp x9, x8, [sp, #32]
    ldr q0, [sp, #32]
    b .l614_8
.l614_1:
    stp xzr, x0, [sp, #64]
    ldr q0, [sp, #64]
    b .l614_8
.l614_4:
    tbz w14, #0, .l614_7
    lsr x10, x11, #47
    tst x13, #0x800000000000
    cset w12, eq
    tst w10, w12
    csel x8, x9, x8, ne
    csel x9, x13, x11, ne
    orr x9, x9, #0x800000000000
    stp x8, x9, [sp]
    ldr q0, [sp]
    b .l614_8
.l614_7:
    orr x9, x11, #0x800000000000
    stp x8, x9, [sp, #16]
    ldr q0, [sp, #16]
    b .l614_8
.l614_5:
    adrp x10, .l614_9
    orr x8, x8, x11, lsl #1
    ldr q0, [x10, :lo12:.l614_9]
    cbz x8, .l614_8
    orr x8, x9, x13, lsl #1
    cbz x8, .l614_8
    orr x8, x0, #0x7fff000000000000
    stp xzr, x8, [sp, #48]
    ldr q0, [sp, #48]
    b .l614_8
.l614_2:
    and x11, x11, #0xffffffffffff
    orr x10, x11, x8
    cbz x10, .l614_3
    mov w10, wzr
    mov w14, #32
    cbz x11, .l614_10
    mov x12, x11
.l614_11:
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
    b.hs .l614_11
    cmp x12, #0
    cinc w10, w10, eq
    cbnz w10, .l614_12
    b .l614_13
.l614_10:
    mov x12, x8
.l614_14:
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
    b.hi .l614_14
    cmp x12, #0
    cinc w10, w10, eq
    add w10, w10, #64
.l614_12:
    cmp w10, #64
    b.lt .l614_15
    lsl x11, x8, x10
    mov x8, xzr
    b .l614_13
.l614_15:
    lsr x12, x8, #1
    mov w14, w10
    mvn w15, w10
    lsl x11, x11, x14
    lsl x8, x8, x10
    lsr x12, x12, x15
    orr x11, x11, x12
.l614_13:
    mov w12, #16
    sub w10, w12, w10
.l614_3:
    ubfx x12, x13, #48, #15
    cbz w12, .l614_16
    extr x13, x13, x9, #49
    lsl x9, x9, #15
    orr x13, x13, #0x8000000000000000
    b .l614_17
.l614_16:
    and x13, x13, #0xffffffffffff
    orr x12, x13, x9
    cbz x12, .l614_17
    mov w12, wzr
    mov w15, #32
    cbz x13, .l614_18
    mov x14, x13
.l614_19:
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
    b.hs .l614_19
    cmp x14, #0
    cinc w12, w12, eq
    cbnz w12, .l614_20
    b .l614_21
.l614_18:
    mov x14, x9
.l614_22:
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
    b.hi .l614_22
    cmp x14, #0
    cinc w12, w12, eq
    add w12, w12, #64
.l614_20:
    cmp w12, #64
    b.lt .l614_23
    lsl x13, x9, x12
    mov x9, xzr
    b .l614_21
.l614_23:
    lsr x14, x9, #1
    mov w15, w12
    mvn w16, w12
    lsl x13, x13, x15
    lsl x9, x9, x12
    lsr x14, x14, x16
    orr x13, x13, x14
.l614_21:
    mov w14, #16
    sub w12, w14, w12
.l614_17:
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
    cbz x8, .l614_24
    mov w8, wzr
    mov w11, #32
    cbz x2, .l614_25
    mov x9, x2
.l614_26:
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
    b.hs .l614_26
    cmp x9, #0
    add w9, w10, w12
    mov w10, #-16382
    cinc w8, w8, eq
    sub w9, w9, w8
    add w1, w9, w10
    cbnz w8, .l614_27
    b .l614_28
.l614_24:
    stp xzr, x0, [sp, #80]
    ldr q0, [sp, #80]
.l614_8:
    ldp x20, x19, [sp, #144]
    ldp x22, x21, [sp, #128]
    add sp, sp, #160
    ret
.l614_25:
    mov x9, x3
.l614_29:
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
    b.hi .l614_29
    cmp x9, #0
    add w9, w10, w12
    mov w10, #-16382
    cinc w8, w8, eq
    add w8, w8, #64
    sub w9, w9, w8
    add w1, w9, w10
.l614_27:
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
.l614_28:
    ldp x20, x19, [sp, #144]
    ldp x22, x21, [sp, #128]
    add sp, sp, #160
    b __lasm_quad_pack
    .section .rodata
    .balign 16
.l614_9:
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
    b.eq .l615_0
    and x14, x11, #0x7fff000000000000
    cmp x14, x13
    b.eq .l615_0
    orr x13, x9, x11, lsl #1
    orr x12, x8, x10, lsl #1
    cbz x13, .l615_1
    cbz x12, .l615_2
    ubfx x12, x10, #48, #15
    cbz w12, .l615_3
    extr x10, x10, x8, #49
    lsl x8, x8, #15
    orr x10, x10, #0x8000000000000000
    b .l615_4
.l615_0:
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
    b.hi .l615_5
    tbnz w13, #0, .l615_5
    tbz w15, #0, .l615_6
    cmp x9, #0
    mov x12, #9223090561878065152
    cset w13, ne
    cmp x14, x12
    csel w12, wzr, w13, ne
    b.hi .l615_7
    tbz w12, #0, .l615_8
.l615_7:
    orr x8, x11, #0x800000000000
    stp x9, x8, [sp, #32]
    ldr q0, [sp, #32]
    b .l615_9
.l615_5:
    tbz w15, #0, .l615_8
    lsr x12, x10, #47
    tst x11, #0x800000000000
    cset w13, eq
    tst w12, w13
    csel x8, x9, x8, ne
    csel x9, x11, x10, ne
    orr x9, x9, #0x800000000000
    stp x8, x9, [sp]
    ldr q0, [sp]
    b .l615_9
.l615_8:
    orr x9, x10, #0x800000000000
    stp x8, x9, [sp, #16]
    ldr q0, [sp, #16]
    b .l615_9
.l615_1:
    cbz x12, .l615_10
    orr x8, x0, #0x7fff000000000000
    stp xzr, x8, [sp, #64]
    ldr q0, [sp, #64]
    b .l615_9
.l615_6:
    and x9, x10, x11
    mov x8, #9223090561878065152
    bics xzr, x8, x9
    b.ne .l615_11
.l615_10:
    adrp x8, .l615_12
    ldr q0, [x8, :lo12:.l615_12]
    b .l615_9
.l615_2:
    stp xzr, x0, [sp, #80]
    ldr q0, [sp, #80]
    b .l615_9
.l615_3:
    and x10, x10, #0xffffffffffff
    orr x12, x10, x8
    cbz x12, .l615_4
    mov w12, wzr
    mov w14, #32
    cbz x10, .l615_13
    mov x13, x10
.l615_14:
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
    b.hs .l615_14
    cmp x13, #0
    cinc w12, w12, eq
    cbnz w12, .l615_15
    b .l615_16
.l615_11:
    orr x9, x0, #0x7fff000000000000
    cmp x12, x8
    csel x8, x9, x0, eq
    stp xzr, x8, [sp, #48]
    ldr q0, [sp, #48]
.l615_9:
    add sp, sp, #128
    ret
.l615_13:
    mov x13, x8
.l615_17:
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
    b.hi .l615_17
    cmp x13, #0
    cinc w12, w12, eq
    add w12, w12, #64
.l615_15:
    cmp w12, #64
    b.lt .l615_18
    lsl x10, x8, x12
    mov x8, xzr
    b .l615_16
.l615_18:
    lsr x13, x8, #1
    mov w14, w12
    mvn w15, w12
    lsl x10, x10, x14
    lsl x8, x8, x12
    lsr x13, x13, x15
    orr x10, x10, x13
.l615_16:
    mov w13, #16
    sub w12, w13, w12
.l615_4:
    ubfx x14, x11, #48, #15
    cbz w14, .l615_19
    extr x11, x11, x9, #49
    lsl x9, x9, #15
    orr x11, x11, #0x8000000000000000
    b .l615_20
.l615_19:
    and x11, x11, #0xffffffffffff
    orr x13, x11, x9
    cbz x13, .l615_21
    mov w13, wzr
    mov w15, #32
    cbz x11, .l615_22
    mov x14, x11
.l615_23:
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
    b.hs .l615_23
    cmp x14, #0
    cinc w13, w13, eq
    cbnz w13, .l615_24
    b .l615_25
.l615_21:
    mov w14, wzr
    b .l615_20
.l615_22:
    mov x14, x9
.l615_26:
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
    b.hi .l615_26
    cmp x14, #0
    cinc w13, w13, eq
    add w13, w13, #64
.l615_24:
    cmp w13, #64
    b.lt .l615_27
    lsl x11, x9, x13
    mov x9, xzr
    b .l615_25
.l615_27:
    lsr x14, x9, #1
    mov w15, w13
    mvn w16, w13
    lsl x11, x11, x15
    lsl x9, x9, x13
    lsr x14, x14, x16
    orr x11, x11, x14
.l615_25:
    mov w14, #16
    sub w14, w14, w13
.l615_20:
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
    tbz w16, #0, .l615_28
    mov w10, #16383
    add w1, w12, w10
    b .l615_29
.l615_28:
    bfxil x10, x15, #63, #1
    lsl x8, x8, #1
    mov w13, #16382
    add w1, w12, w13
    mov x13, x10
.l615_29:
    lsr x11, x11, #1
    mov x2, xzr
    mov x10, xzr
    mov w15, #128
    mov w12, #1
.l615_30:
    cmp x8, x9
    cset w14, lo
    subs x16, x13, x11
    cset w17, lo
    csel w17, w14, w17, eq
    sub x14, x15, #1
    tbnz w17, #0, .l615_31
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
.l615_31:
    extr x13, x13, x8, #63
    lsl x8, x8, #1
    cmp x14, #12
    mov x15, x14
    b.hi .l615_30
    orr x8, x8, x13
    cmp x8, #0
    cset w8, ne
    orr x3, x10, x8
    add sp, sp, #128
    b __lasm_quad_pack
    .section .rodata
    .balign 16
.l615_12:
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
    b.hi .l617_0
    tbnz w10, #0, .l617_0
    ldp x11, x10, [sp]
    mov x13, #9223090561878065152
    and x12, x10, #0x7fffffffffffffff
    cmp x11, #0
    cset w14, ne
    cmp x12, x13
    csel w12, wzr, w14, ne
    b.hi .l617_0
    tbnz w12, #0, .l617_0
    orr x12, x8, x9, lsl #1
    cbnz x12, .l617_1
    orr x12, x11, x10, lsl #1
    cbz x12, .l617_2
.l617_1:
    eor x12, x10, x9
    tbnz x12, #63, .l617_0
    cmp x8, x11
    ccmp x9, x10, #0, eq
    cset w0, ne
    b .l617_0
.l617_2:
    mov w0, wzr
.l617_0:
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
    b.hi .l618_0
    tbnz w10, #0, .l618_0
    ldp x11, x10, [sp]
    mov x13, #9223090561878065152
    and x12, x10, #0x7fffffffffffffff
    cmp x11, #0
    cset w14, ne
    cmp x12, x13
    csel w12, wzr, w14, ne
    b.hi .l618_0
    tbnz w12, #0, .l618_0
    orr x12, x8, x9, lsl #1
    cbnz x12, .l618_1
    orr x12, x11, x10, lsl #1
    cbz x12, .l618_2
.l618_1:
    eor x12, x10, x9
    tbnz x12, #63, .l618_0
    cmp x8, x11
    ccmp x9, x10, #0, eq
    cset w0, ne
    b .l618_0
.l618_2:
    mov w0, wzr
.l618_0:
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
    b.hi .l619_0
    tbnz w10, #0, .l619_0
    ldp x11, x10, [sp]
    mov x13, #9223090561878065152
    and x12, x10, #0x7fffffffffffffff
    cmp x11, #0
    cset w14, ne
    cmp x12, x13
    csel w12, wzr, w14, ne
    b.hi .l619_0
    tbnz w12, #0, .l619_0
    orr x12, x9, x8, lsl #1
    cbnz x12, .l619_1
    orr x12, x11, x10, lsl #1
    cbz x12, .l619_2
.l619_1:
    eor x12, x10, x8
    tbnz x12, #63, .l619_3
    cmp x9, x11
    b.ne .l619_4
    cmp x8, x10
    b.ne .l619_4
.l619_2:
    mov w0, wzr
    b .l619_0
.l619_3:
    cmp x8, #0
    mov w8, #-1
    cneg w0, w8, ge
    b .l619_0
.l619_4:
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
.l619_0:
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
    b.hi .l620_0
    tbnz w10, #0, .l620_0
    ldp x11, x10, [sp]
    mov x13, #9223090561878065152
    and x12, x10, #0x7fffffffffffffff
    cmp x11, #0
    cset w14, ne
    cmp x12, x13
    csel w12, wzr, w14, ne
    b.hi .l620_0
    tbnz w12, #0, .l620_0
    orr x12, x9, x8, lsl #1
    cbnz x12, .l620_1
    orr x12, x11, x10, lsl #1
    cbz x12, .l620_2
.l620_1:
    eor x12, x10, x8
    tbnz x12, #63, .l620_3
    cmp x9, x11
    b.ne .l620_4
    cmp x8, x10
    b.ne .l620_4
.l620_2:
    mov w0, wzr
    b .l620_0
.l620_3:
    cmp x8, #0
    mov w8, #-1
    cneg w0, w8, ge
    b .l620_0
.l620_4:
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
.l620_0:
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
    b.hi .l621_0
    tbnz w10, #0, .l621_0
    ldp x11, x10, [sp]
    mov x13, #9223090561878065152
    and x12, x10, #0x7fffffffffffffff
    cmp x11, #0
    cset w14, ne
    cmp x12, x13
    csel w12, wzr, w14, ne
    b.hi .l621_0
    tbnz w12, #0, .l621_0
    orr x12, x9, x8, lsl #1
    cbnz x12, .l621_1
    orr x12, x11, x10, lsl #1
    cbz x12, .l621_2
.l621_1:
    eor x12, x10, x8
    tbnz x12, #63, .l621_3
    cmp x9, x11
    b.ne .l621_4
    cmp x8, x10
    b.ne .l621_4
.l621_2:
    mov w0, wzr
    b .l621_0
.l621_3:
    cmp x8, #0
    mov w8, #-1
    cneg w0, w8, ge
    b .l621_0
.l621_4:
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
.l621_0:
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
    b.hi .l622_0
    tbnz w10, #0, .l622_0
    ldp x11, x10, [sp]
    mov x13, #9223090561878065152
    and x12, x10, #0x7fffffffffffffff
    cmp x11, #0
    cset w14, ne
    cmp x12, x13
    csel w12, wzr, w14, ne
    b.hi .l622_0
    tbnz w12, #0, .l622_0
    orr x12, x9, x8, lsl #1
    cbnz x12, .l622_1
    orr x12, x11, x10, lsl #1
    cbz x12, .l622_2
.l622_1:
    eor x12, x10, x8
    tbnz x12, #63, .l622_3
    cmp x9, x11
    b.ne .l622_4
    cmp x8, x10
    b.ne .l622_4
.l622_2:
    mov w0, wzr
    b .l622_0
.l622_3:
    cmp x8, #0
    mov w8, #-1
    cneg w0, w8, ge
    b .l622_0
.l622_4:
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
.l622_0:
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
    cbz w10, .l624_0
    cmp w10, #2047
    b.ne .l624_1
    lsr x10, x9, #4
    cmp x8, #0
    lsl x9, x9, #60
    cset w8, ne
    orr x8, x10, x8, lsl #47
    orr x8, x8, x0
    orr x8, x8, #0x7fff000000000000
    stp x9, x8, [sp, #16]
    ldr q0, [sp, #16]
    b .l624_2
.l624_0:
    cbz x8, .l624_3
    mov w9, wzr
    mov w11, #32
    mov x10, x8
.l624_4:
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
    b.hi .l624_4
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
.l624_1:
    mov w11, #15360
    lsr x8, x8, #4
    lsl x9, x9, #60
    add w10, w10, w11
    orr x8, x8, x10, lsl #48
    orr x8, x8, x0
    stp x9, x8, [sp]
    ldr q0, [sp]
    b .l624_2
.l624_3:
    stp xzr, x0, [sp, #32]
    ldr q0, [sp, #32]
.l624_2:
    add sp, sp, #48
    ret

__extendsftf2:
    sub sp, sp, #48
    fmov w9, s0
    lsr w8, w9, #31
    ubfx w10, w9, #23, #8
    lsl x0, x8, #63
    and w8, w9, #0x7fffff
    cbz w10, .l625_0
    cmp w10, #255
    b.ne .l625_1
    cmp w8, #0
    mov x9, #9223231299366420480
    mov x10, #9223090561878065152
    csel x9, x10, x9, eq
    orr x8, x9, x8, lsl #25
    orr x8, x8, x0
    stp xzr, x8, [sp, #16]
    ldr q0, [sp, #16]
    b .l625_2
.l625_0:
    cbz w8, .l625_3
    lsl x8, x8, #32
    mov w9, wzr
    mov w11, #32
    mov x10, x8
.l625_4:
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
    b.hi .l625_4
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
.l625_1:
    lsr w9, w9, #23
    mov w10, #16256
    lsl x8, x8, #25
    add w9, w10, w9, uxtb
    orr x8, x8, x9, lsl #48
    orr x8, x8, x0
    stp xzr, x8, [sp]
    ldr q0, [sp]
    b .l625_2
.l625_3:
    stp xzr, x0, [sp, #32]
    ldr q0, [sp, #32]
.l625_2:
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
    b.eq .l626_0
    extr x9, x8, x9, #48
    lsr x9, x9, #12
    orr x9, x9, #0x7ff8000000000000
    b .l626_1
.l626_0:
    bics xzr, x10, x8
    b.eq .l626_2
    ubfx x11, x8, #48, #15
    cbz w11, .l626_3
    extr x10, x8, x9, #49
    lsl x9, x9, #15
    orr x10, x10, #0x8000000000000000
    b .l626_4
.l626_3:
    and x10, x8, #0xffffffffffff
    orr x11, x10, x9
    cbz x11, .l626_5
    mov w11, wzr
    mov w13, #32
    cbz x10, .l626_6
    mov x12, x10
.l626_7:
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
    b.hs .l626_7
    cmp x12, #0
    cinc w11, w11, eq
    cbnz w11, .l626_8
    b .l626_9
.l626_5:
    cmp x9, #0
    cset w9, ne
    orr x9, x10, x9
    cbnz x9, .l626_10
    b .l626_1
.l626_6:
    mov x12, x9
.l626_11:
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
    b.hi .l626_11
    cmp x12, #0
    cinc w11, w11, eq
    add w11, w11, #64
.l626_8:
    cmp w11, #64
    b.lt .l626_12
    lsl x10, x9, x11
    mov x9, xzr
    b .l626_9
.l626_12:
    lsr x12, x9, #1
    mov w13, w11
    mvn w14, w11
    lsl x10, x10, x13
    lsl x9, x9, x11
    lsr x12, x12, x14
    orr x10, x10, x12
.l626_9:
    mov w12, #16
    sub w11, w12, w11
.l626_4:
    cmp x9, #0
    cset w9, ne
    orr x9, x10, x9
    cbz x9, .l626_1
    mov w12, #17406
    cmp w11, w12
    b.gt .l626_2
    mov w12, #15360
    cmp w11, w12
    b.gt .l626_13
    mov w10, #15298
    cmp w11, w10
    b.ge .l626_14
.l626_10:
    mov w9, #1
    b .l626_15
.l626_2:
    mov x9, #9218868437227405312
    b .l626_1
.l626_13:
    lsr x10, x10, #11
    add w11, w11, #1024
    add x10, x10, x11, lsl #52
    mov x11, #-4503599627370496
    add x10, x10, x11
    b .l626_16
.l626_14:
    mov w10, #-15297
    mov w12, #15361
    add w10, w11, w10
    sub w11, w12, w11
    lsl x10, x9, x10
    lsr x9, x9, x11
    cmp x10, #0
    cset w10, ne
    orr x9, x9, x10
.l626_15:
    lsr x10, x9, #11
.l626_16:
    and x9, x9, #0x7ff
    cmp x9, #1024
    cset w9, eq
    and w9, w9, w10
    csinc w9, w9, wzr, ls
    add x9, x10, x9
.l626_1:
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
    b.eq .l627_0
    mov w9, #2143289344
    bfxil x9, x8, #25, #22
    b .l627_1
.l627_0:
    bics xzr, x10, x8
    b.eq .l627_2
    ubfx x11, x8, #48, #15
    cbz w11, .l627_3
    extr x10, x8, x9, #49
    lsl x9, x9, #15
    orr x10, x10, #0x8000000000000000
    b .l627_4
.l627_3:
    and x10, x8, #0xffffffffffff
    orr x11, x10, x9
    cbz x11, .l627_5
    mov w11, wzr
    mov w13, #32
    cbz x10, .l627_6
    mov x12, x10
.l627_7:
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
    b.hs .l627_7
    cmp x12, #0
    cinc w11, w11, eq
    cbnz w11, .l627_8
    b .l627_9
.l627_5:
    cmp x9, #0
    cset w9, ne
    orr x9, x10, x9
    cbnz x9, .l627_10
    b .l627_1
.l627_6:
    mov x12, x9
.l627_11:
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
    b.hi .l627_11
    cmp x12, #0
    cinc w11, w11, eq
    add w11, w11, #64
.l627_8:
    cmp w11, #64
    b.lt .l627_12
    lsl x10, x9, x11
    mov x9, xzr
    b .l627_9
.l627_12:
    lsr x12, x9, #1
    mov w13, w11
    mvn w14, w11
    lsl x10, x10, x13
    lsl x9, x9, x11
    lsr x12, x12, x14
    orr x10, x10, x12
.l627_9:
    mov w12, #16
    sub w11, w12, w11
.l627_4:
    cmp x9, #0
    cset w9, ne
    orr x9, x10, x9
    cbz x9, .l627_1
    mov w12, #16510
    cmp w11, w12
    b.gt .l627_2
    mov w12, #16256
    cmp w11, w12
    b.gt .l627_13
    mov w10, #16194
    cmp w11, w10
    b.ge .l627_14
.l627_10:
    mov w9, #1
    b .l627_15
.l627_2:
    mov w9, #2139095040
    b .l627_1
.l627_13:
    mov w12, #-16256
    lsr x10, x10, #40
    add w11, w11, w12
    add x10, x10, x11, lsl #23
    sub x10, x10, #2048, lsl #12
    b .l627_16
.l627_14:
    mov w10, #-16193
    mov w12, #16257
    add w10, w11, w10
    sub w11, w12, w11
    lsl x10, x9, x10
    lsr x9, x9, x11
    cmp x10, #0
    cset w10, ne
    orr x9, x9, x10
.l627_15:
    lsr x10, x9, #40
.l627_16:
    and x9, x9, #0xffffffffff
    mov x11, #549755813888
    cmp x9, x11
    cset w9, eq
    and w9, w9, w10
    csinc w9, w9, wzr, ls
    add x9, x10, x9
.l627_1:
    lsr x8, x8, #32
    and w8, w8, #0x80000000
    orr w8, w8, w9
    fmov s0, w8
    add sp, sp, #16
    ret

__floatunditf:
    cbz x0, .l628_0
    mov w8, wzr
    mov w10, #32
    mov x9, x0
.l628_1:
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
    b.hi .l628_1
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
.l628_0:
    adrp x8, .l628_2
    ldr q0, [x8, :lo12:.l628_2]
    ret
    .section .rodata
    .balign 16
.l628_2:
    .xword 0x0000000000000000, 0x0000000000000000
    .balign 4

__floatditf:
    cmp x0, #0
    cneg x8, x0, mi
    cbz x0, .l629_0
    mov w9, wzr
    mov w11, #32
    mov x10, x8
.l629_1:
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
    b.hi .l629_1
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
.l629_0:
    adrp x8, .l629_2
    ldr q0, [x8, :lo12:.l629_2]
    ret
    .section .rodata
    .balign 16
.l629_2:
    .xword 0x0000000000000000, 0x0000000000000000
    .balign 4

__floatunsitf:
    cbz w0, .l630_0
    mov w8, w0
    mov w9, wzr
    mov w11, #32
    mov x10, x8
.l630_1:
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
    b.hi .l630_1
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
.l630_0:
    adrp x8, .l630_2
    ldr q0, [x8, :lo12:.l630_2]
    ret
    .section .rodata
    .balign 16
.l630_2:
    .xword 0x0000000000000000, 0x0000000000000000
    .balign 4

__floatsitf:
    cmp w0, #0
    cneg w8, w0, mi
    cbz w0, .l631_0
    and w10, w0, #0x80000000
    mov w9, wzr
    mov w11, #32
    lsl x0, x10, #32
    mov x10, x8
.l631_1:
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
    b.hi .l631_1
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
.l631_0:
    adrp x8, .l631_2
    ldr q0, [x8, :lo12:.l631_2]
    ret
    .section .rodata
    .balign 16
.l631_2:
    .xword 0x0000000000000000, 0x0000000000000000
    .balign 4

__fixtfsi:
    str q0, [sp, #-16]!
    ldp x10, x8, [sp]
    ubfx x11, x8, #48, #15
    cbz w11, .l632_0
    extr x9, x8, x10, #49
    orr x9, x9, #0x8000000000000000
    b .l632_1
.l632_0:
    and x9, x8, #0xffffffffffff
    orr x11, x9, x10
    cbz x11, .l632_2
    mov w11, wzr
    mov w13, #32
    cbz x9, .l632_3
    mov x12, x9
.l632_4:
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
    b.hs .l632_4
    cmp x12, #0
    cinc w11, w11, eq
    cbnz w11, .l632_5
    b .l632_6
.l632_3:
    mov x12, x10
.l632_7:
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
    b.hi .l632_7
    cmp x12, #0
    cinc w11, w11, eq
    add w11, w11, #64
.l632_5:
    cmp w11, #64
    b.lt .l632_8
    lsl x9, x10, x11
    b .l632_6
.l632_8:
    lsr x10, x10, #1
    mov w12, w11
    mvn w13, w11
    lsl x9, x9, x12
    lsr x10, x10, x13
    orr x9, x9, x10
.l632_6:
    mov w10, #16
    sub w11, w10, w11
.l632_1:
    mov w10, #16383
    cmp w11, w10
    b.ge .l632_9
.l632_2:
    mov x0, xzr
    b .l632_10
.l632_9:
    mov w10, #-16383
    add w10, w11, w10
    cmp w10, #31
    b.hs .l632_11
    mov w10, #16446
    tst x8, #0x8000000000000000
    sub w10, w10, w11
    lsr x9, x9, x10
    cneg x0, x9, ne
    b .l632_10
.l632_11:
    tst x8, #0x8000000000000000
    mov w8, #2147483647
    cinc x0, x8, ne
.l632_10:
    add sp, sp, #16
    ret

__fixtfdi:
    str q0, [sp, #-16]!
    ldp x10, x8, [sp]
    ubfx x11, x8, #48, #15
    cbz w11, .l633_0
    extr x9, x8, x10, #49
    orr x9, x9, #0x8000000000000000
    b .l633_1
.l633_0:
    and x9, x8, #0xffffffffffff
    orr x11, x9, x10
    cbz x11, .l633_2
    mov w11, wzr
    mov w13, #32
    cbz x9, .l633_3
    mov x12, x9
.l633_4:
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
    b.hs .l633_4
    cmp x12, #0
    cinc w11, w11, eq
    cbnz w11, .l633_5
    b .l633_6
.l633_3:
    mov x12, x10
.l633_7:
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
    b.hi .l633_7
    cmp x12, #0
    cinc w11, w11, eq
    add w11, w11, #64
.l633_5:
    cmp w11, #64
    b.lt .l633_8
    lsl x9, x10, x11
    b .l633_6
.l633_8:
    lsr x10, x10, #1
    mov w12, w11
    mvn w13, w11
    lsl x9, x9, x12
    lsr x10, x10, x13
    orr x9, x9, x10
.l633_6:
    mov w10, #16
    sub w11, w10, w11
.l633_1:
    mov w10, #16383
    cmp w11, w10
    b.ge .l633_9
.l633_2:
    mov x0, xzr
    b .l633_10
.l633_9:
    mov w10, #-16383
    add w10, w11, w10
    cmp w10, #63
    b.hs .l633_11
    mov w10, #16446
    tst x8, #0x8000000000000000
    sub w10, w10, w11
    lsr x9, x9, x10
    cneg x0, x9, ne
    b .l633_10
.l633_11:
    tst x8, #0x8000000000000000
    mov x8, #9223372036854775807
    cinv x0, x8, ne
.l633_10:
    add sp, sp, #16
    ret

__fixunstfsi:
    str q0, [sp, #-16]!
    ldp x10, x9, [sp]
    ubfx x11, x9, #48, #15
    cbz w11, .l634_0
    extr x8, x9, x10, #49
    orr x8, x8, #0x8000000000000000
    b .l634_1
.l634_0:
    and x8, x9, #0xffffffffffff
    orr x11, x8, x10
    cbz x11, .l634_2
    mov w11, wzr
    mov w13, #32
    cbz x8, .l634_3
    mov x12, x8
.l634_4:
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
    b.hs .l634_4
    cmp x12, #0
    cinc w11, w11, eq
    cbnz w11, .l634_5
    b .l634_6
.l634_2:
    mov w0, wzr
    b .l634_7
.l634_3:
    mov x12, x10
.l634_8:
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
    b.hi .l634_8
    cmp x12, #0
    cinc w11, w11, eq
    add w11, w11, #64
.l634_5:
    cmp w11, #64
    b.lt .l634_9
    lsl x8, x10, x11
    b .l634_6
.l634_9:
    lsr x10, x10, #1
    mov w12, w11
    mvn w13, w11
    lsl x8, x8, x12
    lsr x10, x10, x13
    orr x8, x8, x10
.l634_6:
    mov w10, #16
    sub w11, w10, w11
.l634_1:
    mov w0, wzr
    tbnz x9, #63, .l634_7
    mov w9, #16383
    cmp w11, w9
    b.lt .l634_7
    mov w9, #-16383
    add w9, w11, w9
    cmp w9, #31
    b.hi .l634_10
    mov w9, #16446
    sub w9, w9, w11
    lsr x0, x8, x9
    b .l634_7
.l634_10:
    mov w0, #-1
.l634_7:
    add sp, sp, #16
    ret

__fixunstfdi:
    str q0, [sp, #-16]!
    ldp x10, x9, [sp]
    ubfx x11, x9, #48, #15
    cbz w11, .l635_0
    extr x8, x9, x10, #49
    orr x8, x8, #0x8000000000000000
    b .l635_1
.l635_0:
    and x8, x9, #0xffffffffffff
    orr x11, x8, x10
    cbz x11, .l635_2
    mov w11, wzr
    mov w13, #32
    cbz x8, .l635_3
    mov x12, x8
.l635_4:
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
    b.hs .l635_4
    cmp x12, #0
    cinc w11, w11, eq
    cbnz w11, .l635_5
    b .l635_6
.l635_2:
    mov x0, xzr
    b .l635_7
.l635_3:
    mov x12, x10
.l635_8:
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
    b.hi .l635_8
    cmp x12, #0
    cinc w11, w11, eq
    add w11, w11, #64
.l635_5:
    cmp w11, #64
    b.lt .l635_9
    lsl x8, x10, x11
    b .l635_6
.l635_9:
    lsr x10, x10, #1
    mov w12, w11
    mvn w13, w11
    lsl x8, x8, x12
    lsr x10, x10, x13
    orr x8, x8, x10
.l635_6:
    mov w10, #16
    sub w11, w10, w11
.l635_1:
    mov x0, xzr
    tbnz x9, #63, .l635_7
    mov w9, #16383
    cmp w11, w9
    b.lt .l635_7
    mov w9, #-16383
    add w9, w11, w9
    cmp w9, #63
    b.hi .l635_10
    mov w9, #16446
    sub w9, w9, w11
    lsr x0, x8, x9
    b .l635_7
.l635_10:
    mov x0, #-1
.l635_7:
    add sp, sp, #16
    ret

__floatuntitf:
    orr x8, x1, x0
    cbz x8, .l636_0
    mov x2, x1
    mov x3, x0
    mov w8, wzr
    mov w10, #32
    cbz x1, .l636_1
    mov x9, x2
.l636_2:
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
    b.hs .l636_2
    cmp x9, #0
    cinc w8, w8, eq
    cbnz w8, .l636_3
    mov w1, #16510
    b .l636_4
.l636_0:
    adrp x8, .l636_5
    ldr q0, [x8, :lo12:.l636_5]
    ret
.l636_1:
    mov x9, x3
.l636_6:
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
    b.hi .l636_6
    cmp x9, #0
    cinc w8, w8, eq
    add w8, w8, #64
.l636_3:
    mov w9, #16510
    cmp w8, #64
    sub w1, w9, w8
    b.lt .l636_7
    lsl x2, x3, x8
    mov x3, xzr
    b .l636_4
.l636_7:
    lsr x9, x3, #1
    mov w10, w8
    mvn w11, w8
    lsl x10, x2, x10
    lsl x3, x3, x8
    lsr x9, x9, x11
    orr x2, x10, x9
.l636_4:
    mov x0, xzr
    b __lasm_quad_pack
    .section .rodata
    .balign 16
.l636_5:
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
    cbz x8, .l637_0
    mov w8, wzr
    mov w10, #32
    cbz x2, .l637_1
    mov x9, x2
.l637_2:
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
    b.hs .l637_2
    cmp x9, #0
    cinc w8, w8, eq
    cbnz w8, .l637_3
    mov w1, #16510
    b __lasm_quad_pack
.l637_0:
    stp xzr, x0, [sp, #-16]!
    ldr q0, [sp], #16
    ret
.l637_1:
    mov x9, x3
.l637_4:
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
    b.hi .l637_4
    cmp x9, #0
    cinc w8, w8, eq
    add w8, w8, #64
.l637_3:
    mov w9, #16510
    cmp w8, #64
    sub w1, w9, w8
    b.lt .l637_5
    lsl x2, x3, x8
    mov x3, xzr
    b __lasm_quad_pack
.l637_5:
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
    cbz w11, .l638_0
    extr x10, x8, x9, #49
    lsl x9, x9, #15
    orr x10, x10, #0x8000000000000000
    b .l638_1
.l638_0:
    and x10, x8, #0xffffffffffff
    orr x11, x10, x9
    cbz x11, .l638_2
    mov w11, wzr
    mov w13, #32
    cbz x10, .l638_3
    mov x12, x10
.l638_4:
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
    b.hs .l638_4
    cmp x12, #0
    cinc w11, w11, eq
    cbnz w11, .l638_5
    b .l638_6
.l638_3:
    mov x12, x9
.l638_7:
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
    b.hi .l638_7
    cmp x12, #0
    cinc w11, w11, eq
    add w11, w11, #64
.l638_5:
    cmp w11, #64
    b.lt .l638_8
    lsl x10, x9, x11
    mov x9, xzr
    b .l638_6
.l638_8:
    lsr x12, x9, #1
    mov w13, w11
    mvn w14, w11
    lsl x10, x10, x13
    lsl x9, x9, x11
    lsr x12, x12, x14
    orr x10, x10, x12
.l638_6:
    mov w12, #16
    sub w11, w12, w11
.l638_1:
    mov w12, #16383
    cmp w11, w12
    b.ge .l638_9
.l638_2:
    mov x0, xzr
    mov x1, xzr
    b .l638_10
.l638_9:
    mov w12, #-16383
    add w12, w11, w12
    cmp w12, #127
    b.hs .l638_11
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
    b .l638_10
.l638_11:
    tst x8, #0x8000000000000000
    mov x8, #9223372036854775807
    cinv x1, x8, ne
    csetm x0, eq
.l638_10:
    add sp, sp, #16
    ret

__fixunstfti:
    str q0, [sp, #-16]!
    ldp x8, x10, [sp]
    ubfx x11, x10, #48, #15
    cbz w11, .l639_0
    extr x9, x10, x8, #49
    lsl x8, x8, #15
    orr x9, x9, #0x8000000000000000
    b .l639_1
.l639_0:
    and x9, x10, #0xffffffffffff
    orr x11, x9, x8
    cbz x11, .l639_2
    mov w11, wzr
    mov w13, #32
    cbz x9, .l639_3
    mov x12, x9
.l639_4:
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
    b.hs .l639_4
    cmp x12, #0
    cinc w11, w11, eq
    cbnz w11, .l639_5
    b .l639_6
.l639_2:
    mov x0, xzr
    mov x1, xzr
    b .l639_7
.l639_3:
    mov x12, x8
.l639_8:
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
    b.hi .l639_8
    cmp x12, #0
    cinc w11, w11, eq
    add w11, w11, #64
.l639_5:
    cmp w11, #64
    b.lt .l639_9
    lsl x9, x8, x11
    mov x8, xzr
    b .l639_6
.l639_9:
    lsr x12, x8, #1
    mov w13, w11
    mvn w14, w11
    lsl x9, x9, x13
    lsl x8, x8, x11
    lsr x12, x12, x14
    orr x9, x9, x12
.l639_6:
    mov w12, #16
    sub w11, w12, w11
.l639_1:
    mov x0, xzr
    tbnz x10, #63, .l639_10
    mov w10, #16383
    mov x1, x0
    cmp w11, w10
    b.lt .l639_7
    mov w10, #-16383
    add w10, w11, w10
    cmp w10, #127
    b.hi .l639_11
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
    b .l639_7
.l639_10:
    mov x1, x0
    b .l639_7
.l639_11:
    mov x0, #-1
    mov x1, #-1
.l639_7:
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
    b.ne .l642_0
    and x11, x8, #0x7fffffffffffffff
    cmp x9, #0
    cset w12, ne
    cmp x11, x10
    csel w10, wzr, w12, ne
    b.hi .l642_1
    cbz w10, .l642_2
.l642_1:
    orr x8, x8, #0x800000000000
    stp x9, x8, [sp]
    ldr q0, [sp]
    b .l642_2
.l642_0:
    ubfx x10, x8, #48, #15
    mov w11, #16494
    cmp w10, w11
    b.hi .l642_2
    mov w11, #16382
    cmp w10, w11
    b.hi .l642_3
    and x8, x8, #0x8000000000000000
    stp xzr, x8, [sp, #16]
    ldr q0, [sp, #16]
    b .l642_2
.l642_3:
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
.l642_2:
    add sp, sp, #64
    ret

ceill:
    sub sp, sp, #64
    str q0, [sp, #48]
    mov x10, #9223090561878065152
    ldp x9, x8, [sp, #48]
    bics xzr, x10, x8
    b.ne .l643_0
    and x11, x8, #0x7fffffffffffffff
    cmp x9, #0
    cset w12, ne
    cmp x11, x10
    csel w10, wzr, w12, ne
    b.hi .l643_1
    cbz w10, .l643_2
.l643_1:
    orr x8, x8, #0x800000000000
    stp x9, x8, [sp]
    ldr q0, [sp]
    b .l643_2
.l643_0:
    ubfx x11, x8, #48, #15
    mov w10, #16494
    cmp w11, w10
    b.hi .l643_2
    mov w10, #16382
    cmp w11, w10
    and x10, x8, #0x8000000000000000
    b.hi .l643_3
    orr x8, x9, x8, lsl #1
    cmp x10, #0
    mov x9, #4611404543450677248
    csel x9, x9, xzr, eq
    cmp x8, #0
    csel x8, xzr, x9, eq
    orr x8, x8, x10
    stp xzr, x8, [sp, #16]
    ldr q0, [sp, #16]
    b .l643_2
.l643_3:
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
.l643_2:
    add sp, sp, #64
    ret

floorl:
    sub sp, sp, #64
    str q0, [sp, #48]
    mov x10, #9223090561878065152
    ldp x9, x8, [sp, #48]
    bics xzr, x10, x8
    b.ne .l644_0
    and x11, x8, #0x7fffffffffffffff
    cmp x9, #0
    cset w12, ne
    cmp x11, x10
    csel w10, wzr, w12, ne
    b.hi .l644_1
    cbz w10, .l644_2
.l644_1:
    orr x8, x8, #0x800000000000
    stp x9, x8, [sp]
    ldr q0, [sp]
    b .l644_2
.l644_0:
    ubfx x11, x8, #48, #15
    mov w10, #16494
    cmp w11, w10
    b.hi .l644_2
    mov w10, #16382
    cmp w11, w10
    and x10, x8, #0x8000000000000000
    b.hi .l644_3
    orr x9, x9, x8, lsl #1
    asr x8, x8, #63
    and x8, x8, #0x3fff000000000000
    cmp x9, #0
    csel x8, xzr, x8, eq
    orr x8, x8, x10
    stp xzr, x8, [sp, #16]
    ldr q0, [sp, #16]
    b .l644_2
.l644_3:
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
.l644_2:
    add sp, sp, #64
    ret

roundl:
    sub sp, sp, #64
    str q0, [sp, #48]
    mov x10, #9223090561878065152
    ldp x9, x8, [sp, #48]
    bics xzr, x10, x8
    b.ne .l645_0
    and x11, x8, #0x7fffffffffffffff
    cmp x9, #0
    cset w12, ne
    cmp x11, x10
    csel w10, wzr, w12, ne
    b.hi .l645_1
    cbz w10, .l645_2
.l645_1:
    orr x8, x8, #0x800000000000
    stp x9, x8, [sp]
    ldr q0, [sp]
    b .l645_2
.l645_0:
    ubfx x13, x8, #48, #15
    mov w10, #16494
    cmp w13, w10
    b.hi .l645_2
    mov w10, #16382
    cmp w13, w10
    b.hi .l645_3
    orr x9, x9, x8, lsl #1
    mov x10, #4611404543450677248
    and x8, x8, #0x8000000000000000
    csel x10, x10, xzr, eq
    cmp x9, #0
    csel x9, xzr, x10, eq
    orr x8, x9, x8
    stp xzr, x8, [sp, #16]
    ldr q0, [sp, #16]
    b .l645_2
.l645_3:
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
    b.ne .l645_4
    mov x13, xzr
    mov w14, #1
    b .l645_5
.l645_4:
    mov w15, #16430
    cmp w13, w15
    b.hi .l645_6
    sub w13, w15, w13
    mov w14, #1
    lsl x13, x14, x13
    mov x14, xzr
    b .l645_5
.l645_6:
    sub w13, w14, w13
    mov w14, #1
    lsl x14, x14, x13
    mov x13, xzr
.l645_5:
    adds x9, x14, x9
    adc x8, x13, x8
    cmp w10, #1027
    and x9, x9, x11
    csinv x10, x12, xzr, lo
    and x8, x8, x10
    stp x9, x8, [sp, #32]
    ldr q0, [sp, #32]
.l645_2:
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
    b.eq .l646_0
    orr x9, x9, #0x800000000000
    stp x8, x9, [sp]
    ldr q0, [sp]
.l646_1:
    add sp, sp, #32
    ret
.l646_0:
    cmp x9, x10
    b.eq .l646_1
    orr x10, x8, x9, lsl #1
    cbz x10, .l646_1
    tbnz x9, #63, .l646_2
    lsr x10, x9, #48
    cbz w10, .l646_3
    extr x9, x9, x8, #49
    lsl x8, x8, #15
    orr x9, x9, #0x8000000000000000
    b .l646_4
.l646_2:
    adrp x8, .l646_5
    ldr q0, [x8, :lo12:.l646_5]
    b .l646_1
.l646_3:
    and x9, x9, #0xffffffffffff
    orr x10, x9, x8
    cbz x10, .l646_6
    mov w10, wzr
    mov w12, #32
    cbz x9, .l646_7
    mov x11, x9
.l646_8:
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
    b.hs .l646_8
    cmp x11, #0
    cinc w10, w10, eq
    cbnz w10, .l646_9
    b .l646_10
.l646_6:
    mov w10, #-16383
    b .l646_11
.l646_7:
    mov x11, x8
.l646_12:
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
    b.hi .l646_12
    cmp x11, #0
    cinc w10, w10, eq
    add w10, w10, #64
.l646_9:
    cmp w10, #64
    b.lt .l646_13
    lsl x9, x8, x10
    mov x8, xzr
    b .l646_10
.l646_13:
    lsr x11, x8, #1
    mov w12, w10
    mvn w13, w10
    lsl x9, x9, x12
    lsl x8, x8, x10
    lsr x11, x11, x13
    orr x9, x9, x11
.l646_10:
    mov w11, #16
    sub w10, w11, w10
.l646_4:
    mov w11, #-16383
    add w10, w10, w11
    tbnz w10, #0, .l646_11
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
.l646_11:
    mov x11, xzr
    mov x12, xzr
    mov x14, xzr
    mov x15, xzr
    mov w13, #115
.l646_14:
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
    b.ne .l646_14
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
.l646_5:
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
