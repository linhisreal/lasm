# exit: 0
// What `write` does with a pointer whose upper bits aren't zero: a is a full write, o EFAULT.
// qemu 8.2 doesn't check tags here and writes the last three o's; Linux refuses them.
    .arch armv8.5-a+memtag
    .text
    .global _start
_start:
    // Bit 50, where a signature goes.
    ldr x19, =text
    orr x1, x19, #1 << 50
    bl try
    // Without the tagged address mode the top byte counts.
    orr x1, x19, #3 << 56
    bl try
    mov x1, x19
    bl try
    mov w1, #1
    bl control
    orr x1, x19, #3 << 56
    bl try
    orr x1, x19, #1 << 40
    bl try

    mov x0, #0
    mov x1, #4096
    mov x2, #0x23
    mov x3, #0x22
    mov x4, #-1
    mov x5, #0
    mov x8, #222
    svc #0
    ldr x2, [x19]
    str x2, [x0]
    str x2, [x0, #16]
    ldr w2, =0x0a676174
    str w2, [x0, #12]
    str w2, [x0, #28]
    mov w2, #0x20202020
    str w2, [x0, #8]
    str w2, [x0, #24]
    mov x19, x0
    // Synchronous checks.
    ldr w1, =0x7fff3
    bl control
    addg x20, x19, #0, #5
    stg x20, [x20]
    mov x1, x20
    bl try
    mov x1, x19
    bl try
    // The second half of the text has another tag.
    add x1, x20, #8
    bl try
    // The kernel checks whatever TCO says.
    msr tco, #1
    mov x1, x19
    bl try
    msr tco, #0
    // It doesn't in the asynchronous mode.
    ldr w1, =0x7fff5
    bl control
    mov x1, x19
    bl try
    mov x0, #0
    mov x8, #93
    svc #0

// prctl(PR_SET_TAGGED_ADDR_CTRL, x1)
control:
    mov x0, #55
    mov x2, #0
    mov x3, #0
    mov x4, #0
    mov x8, #167
    svc #0
    ret

// Writes 16 bytes from x1, then the result as a letter: a for all, o for EFAULT.
try:
    mov x0, #1
    mov x2, #16
    mov x8, #64
    svc #0
    mov w9, #'a'
    cmp x0, #16
    b.eq 1f
    sub w9, w9, w0
1:  ldr x1, =result
    strb w9, [x1]
    mov w9, #10
    strb w9, [x1, #1]
    mov x0, #1
    mov x2, #2
    mov x8, #64
    svc #0
    ret

    .data
    .balign 16
text: .ascii "it has the tag \n"
result: .skip 2
