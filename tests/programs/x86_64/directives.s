# exit: 12
        .data
first:  .octa   0x000102030405060708090a0b0c0d0e0f, -2
        .double 1.5, inf, 0r-2.5
        .float  0.1, -inf
        .uleb128 300, 127, 128
        .sleb128 -300, 64, -64
        .balign 4, 0xaa
        .dc.b   1, 2
        .dc.w   3
        .dcb.b  3, 5
        .dcb.w  2, 0x1234
        .ds.b   2
        .org    first + 96, 0xee
        .string "a" "b", "c"
        .string16 "de"
        . = . + 3
        .byte   'x', '\''
        .p2align 3, , 7
        .fill   2, 3, 0x10203
        .data   1
        .byte   0xb1
        .subsection 2
        .byte   0xb2
        .data   1
        .byte   0xb1
        .previous
        .byte   0xb2
        .data   0
        .byte   0xb0
        .data   3
"the end":
        .struct 4
node.key:   .space 4
node.next:  .long 0
node.size:
        .text
        .globl  main
main:
        push    %rbx
        lea     first(%rip), %rbx
.Lnext:
        movzbl  (%rbx), %esi
        lea     hex(%rip), %rdi
        xor     %eax, %eax
        call    "printf"
        inc     %rbx
        lea     "the end"(%rip), %rax
        cmp     %rax, %rbx
        jne     .Lnext
        pop     %rbx
        mov     $node.size, %eax
        ret
        .section .rodata
hex:    .string "%02x\n"
        .end
        nothing after this counts
