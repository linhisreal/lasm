# exit: 7
        .set    STDOUT, 1
        TABLE = 6
        .equ    LIMIT, TABLE * TABLE - (1 << 2)

table   .req    x19

        .macro  write
        mov     x0, #STDOUT
        mov     x8, #64
        svc     #0
        .endm

        .macro  number value
        mov     w0, #\value
        bl      print_number
        .endm

        .macro  show offset
        ldr     w0, [table, #\offset]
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
        adr     x1, .Ltext\@
        mov     x2, #.Lsize\@
        write
        .endm

        .globl  main
main:
        stp     x29, x30, [sp, #-32]!
        str     table, [sp, #8 * 2]
        adr     table, squares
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
        adr     x1, message
        mov     x2, #message_length
        write
        checked 1, 2
        checked 3
        sum     1, 2, 3, 4
        newline
        mov     w0, #(. - .) + 7
        ldr     table, [sp, #8 * 2]
        ldp     x29, x30, [sp], #32
        ret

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
// Writes a space and w0.
print_number:
        adr     x3, text + 16
        mov     x1, x3
        mov     w4, #10
1:      udiv    w5, w0, w4
        msub    w6, w5, w4, w0
        add     w6, w6, #'0'
        strb    w6, [x1, #-1]!
        mov     w0, w5
        cbnz    w0, 1b
        mov     w6, #' '
        strb    w6, [x1, #-1]!
        sub     x2, x3, x1
        write
        ret
