# exit: 7
        .set    STDOUT, 1
        TABLE = 6
        .equ    LIMIT, TABLE * TABLE - (1 << 2)

        .macro  write
        li      a0, STDOUT
        li      a7, 64
        ecall
        .endm

        .macro  number value
        li      a0, \value
        call    print_number
        .endm

        .macro  show offset
        lw      a0, \offset(s1)
        call    print_number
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
        la      a1, .Ltext\@
        li      a2, .Lsize\@
        write
        .endm

        .globl  main
main:
        addi    sp, sp, -16
        sw      ra, 12(sp)
        sw      s1, 8(sp)
        la      s1, squares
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
        la      a1, message
        li      a2, message_length
        write
        checked 1, 2
        checked 3
        sum     1, 2, 3, 4
        newline
        li      a0, (. - .) + 7
        lw      ra, 4 * 3(sp)
        lw      s1, 4 * 2(sp)
        addi    sp, sp, 16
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
# Writes a space and a0.
print_number:
        la      t0, text + 16
        mv      t1, t0
        li      t2, 10
1:      remu    t3, a0, t2
        divu    a0, a0, t2
        addi    t3, t3, '0'
        addi    t1, t1, -1
        sb      t3, 0(t1)
        bnez    a0, 1b
        li      t3, ' '
        addi    t1, t1, -1
        sb      t3, 0(t1)
        mv      a1, t1
        sub     a2, t0, t1
        write
        ret
