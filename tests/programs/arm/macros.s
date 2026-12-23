# exit: 7
        .set    STDOUT, 1
        TABLE = 6
        .equ    LIMIT, TABLE * TABLE - (1 << 2)

table   .req    r4

        .macro  write
        mov     r0, #STDOUT
        mov     r7, #4
        svc     #0
        .endm

        .macro  number value
        mov     r0, #(\value)
        bl      print_number
        .endm

        .macro  show offset
        ldr     r0, [table, #\offset]
        bl      print_number
        .endm

        .macro  newline
        print   "\n"
        .endm

        .macro  checked a, b
        .ifb    \b
        print   "\a alone"
        .else
        .if     \a < \b
        print   "\a < \b, "
        .else
        print   "\a >= \b, "
        .endif
        .endif
        .endm

        .macro  sum values:vararg
        .set    total, 0
        .irp    v, \values
        .set    total, total + \v
        .endr
        print   ", sum"
        number  total
        .endm

        .macro  print text
        .data
.Ltext\@:
        .ascii  "\text"
        .set    .Lsize\@, . - .Ltext\@
        .text
        ldr     r1, =.Ltext\@
        mov     r2, #.Lsize\@
        write
        .endm

        .globl  main
main:
        push    {r4, lr}
        ldr     table, =squares
        print   "squares:"
        .irp    n, 0, 1, 2, 3, 4, 5
        show    \n*4
        .endr
        newline
        print   "limit:"
        number  LIMIT
        number  LIMIT%5
        number  (LIMIT>30)&1
        number  message_end-message
        number  after-before
        newline
        print   "message: "
        ldr     r1, =message
        mov     r2, #message_length
        write
        checked 1, 2
        checked 3
        sum     1, 2, 3, 4
        newline
        mov     r0, #(. - .) + 7
        pop     {r4, pc}

        .data
before: .byte   1, 2, 3
after:
        .balign 4
squares:
        .set    i, 0
        .rept   TABLE
        .long   i * i
        .set    i, i + 1
        .endr
        .if     . - squares != TABLE * 4
        .error  "the table has the wrong size"
        .endif
message:
        .irpc   c, macros
        .ascii  "\c-"
        .endr
        .ascii  "\n"
message_end:
        .set    message_length, . - message
        .space  8 - (. - message) % 8
text:   .space  16

        .text
@ Writes a space and r0.
print_number:
        ldr     r3, =text + 16
        mov     r1, r3
        mov     r12, #10
1:      udiv    r5, r0, r12
        mls     r6, r5, r12, r0
        add     r6, r6, #'0'
        strb    r6, [r1, #-1]!
        movs    r0, r5
        bne     1b
        mov     r6, #' '
        strb    r6, [r1, #-1]!
        sub     r2, r3, r1
        write
        bx      lr
