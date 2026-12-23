# exit: 7
        .set    STDOUT, 1
        TABLE = 6
        .equ    LIMIT, TABLE * TABLE - (1 << 2)

        .macro  write
        mov     $STDOUT, %edi
        mov     $1, %eax
        syscall
        .endm

        .macro  number value
        mov     $(\value), %eax
        call    print_number
        .endm

        .macro  show offset
        mov     \offset(%rbx), %eax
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
        lea     .Ltext\@(%rip), %rsi
        mov     $.Lsize\@, %edx
        write
        .endm

        .globl  main
main:
        push    %rbx
        lea     squares(%rip), %rbx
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
        lea     message(%rip), %rsi
        mov     $message_length, %edx
        write
        checked 1, 2
        checked 3
        sum     1, 2, 3, 4
        newline
        mov     $(. - .) + 7, %eax
        pop     %rbx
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
# Writes a space and eax.
print_number:
        lea     text+16(%rip), %rcx
        mov     %rcx, %rsi
        mov     $10, %edi
1:      xor     %edx, %edx
        div     %edi
        add     $'0', %edx
        dec     %rsi
        mov     %dl, (%rsi)
        test    %eax, %eax
        jnz     1b
        dec     %rsi
        movb    $' ', (%rsi)
        sub     %rsi, %rcx
        mov     %ecx, %edx
        write
        ret
