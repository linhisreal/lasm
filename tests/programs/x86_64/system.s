    .intel_syntax noprefix
    .data
    .p2align 4
cell: .quad 0, 0
rax_cell: .quad 0
table:
    .byte 41, 114, 187, 4, 77, 150, 223, 40, 113, 186, 3, 76, 149, 222, 39, 112
    .byte 185, 2, 75, 148, 221, 38, 111, 184, 1, 74, 147, 220, 37, 110, 183, 0
    .byte 73, 146, 219, 36, 109, 182, 255, 72, 145, 218, 35, 108, 181, 254, 71, 144
    .byte 217, 34, 107, 180, 253, 70, 143, 216, 33, 106, 179, 252, 69, 142, 215, 32
    .byte 105, 178, 251, 68, 141, 214, 31, 104, 177, 250, 67, 140, 213, 30, 103, 176
    .byte 249, 66, 139, 212, 29, 102, 175, 248, 65, 138, 211, 28, 101, 174, 247, 64
    .byte 137, 210, 27, 100, 173, 246, 63, 136, 209, 26, 99, 172, 245, 62, 135, 208
    .byte 25, 98, 171, 244, 61, 134, 207, 24, 97, 170, 243, 60, 133, 206, 23, 96
    .byte 169, 242, 59, 132, 205, 22, 95, 168, 241, 58, 131, 204, 21, 94, 167, 240
    .byte 57, 130, 203, 20, 93, 166, 239, 56, 129, 202, 19, 92, 165, 238, 55, 128
    .byte 201, 18, 91, 164, 237, 54, 127, 200, 17, 90, 163, 236, 53, 126, 199, 16
    .byte 89, 162, 235, 52, 125, 198, 15, 88, 161, 234, 51, 124, 197, 14, 87, 160
    .byte 233, 50, 123, 196, 13, 86, 159, 232, 49, 122, 195, 12, 85, 158, 231, 48
    .byte 121, 194, 11, 84, 157, 230, 47, 120, 193, 10, 83, 156, 229, 46, 119, 192
    .byte 9, 82, 155, 228, 45, 118, 191, 8, 81, 154, 227, 44, 117, 190, 7, 80
    .byte 153, 226, 43, 116, 189, 6, 79, 152, 225, 42, 115, 188, 5, 78, 151, 224
buffer: .zero 32
text: .ascii "0000000000000000\n"
    .text
    .globl _start
_start:
    lea r12, cell[rip]
# cmpxchg 1 reg
    xor r15d, r15d
    mov rax, 0x5bc8fbbcbde5c099
    mov rbx, 0xd76d4330f1446bea
    mov rcx, 0x87b0b125ec1d7da0
    mov rdx, 0x123456789abcdef
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2257
    popfq
    cmpxchg bl, dl
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x1
    mov rbx, 0x5f2dd97f1cfb10f6
    mov rcx, 0x80000000
    mov rdx, 0x7f
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2069
    popfq
    cmpxchg bl, dl
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x7fff
    mov rbx, 0x8000
    mov rcx, 0x63b229f1c4069545
    mov rdx, 0x80
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 148
    popfq
    cmpxchg bl, dl
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x21da8978206f5c66
    mov rbx, 0x0
    mov rcx, 0x7fff
    mov rdx, 0xdf561d802a759159
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 64
    popfq
    cmpxchg bl, dl
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x7fff
    mov rbx, 0x7fff
    mov rcx, 0x7fff
    mov rdx, 0x621aef57e4cc4132
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 5
    popfq
    cmpxchg bl, dl
    pushfq
    pop r14
    and r14d, 2261
    call mix
    call show
# cmpxchg 1 mem
    xor r15d, r15d
    mov rax, 0x8000
    mov rbx, 0x10acff0043892dfc
    mov rcx, 0x0
    mov rdx, 0x100000000
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 69
    popfq
    lock cmpxchg BYTE ptr cell[rip], dl
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xffffffff
    mov rbx, 0x100000000
    mov rcx, 0xfedcba9876543210
    mov rdx, 0x419521fe0e979cf3
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2256
    popfq
    mov al, BYTE ptr cell[rip]
    lock cmpxchg BYTE ptr cell[rip], dl
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x8000000000000000
    mov rbx, 0x8c8f95ef04a012e8
    mov rcx, 0x60597bdc5dbe4409
    mov rdx, 0x0
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 1
    popfq
    lock cmpxchg BYTE ptr cell[rip], dl
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xf486ab739faba827
    mov rbx, 0xc177f1131e782196
    mov rcx, 0x123456789abcdef
    mov rdx, 0x8000000000000000
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2180
    popfq
    mov al, BYTE ptr cell[rip]
    lock cmpxchg BYTE ptr cell[rip], dl
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x123456789abcdef
    mov rbx, 0x8000000000000000
    mov rcx, 0x6ed78f5d0960afe9
    mov rdx, 0x355f2af41757905e
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 129
    popfq
    lock cmpxchg BYTE ptr cell[rip], dl
    pushfq
    pop r14
    and r14d, 2261
    call mix
    call show
# xadd 1 reg
    xor r15d, r15d
    mov rax, 0x25f02628eb07c30d
    mov rbx, 0x80
    mov rcx, 0x100000000
    mov rdx, 0x80
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2052
    popfq
    xadd bl, dl
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xff297d0e4f2e84fc
    mov rbx, 0x1
    mov rcx, 0x7fffffffffffffff
    mov rdx, 0x8000000000000000
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2112
    popfq
    xadd bl, dl
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xffffffffffffffff
    mov rbx, 0x1
    mov rcx, 0xd6a34d3e558d2adb
    mov rdx, 0xff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2245
    popfq
    xadd bl, dl
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x2b37d8171b4c24c2
    mov rbx, 0xff
    mov rcx, 0xffffffffffffffff
    mov rdx, 0x123456789abcdef
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2261
    popfq
    xadd bl, dl
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xf9dba1db2b56955d
    mov rbx, 0xfedcba9876543210
    mov rcx, 0x7aa286ac5154ef5f
    mov rdx, 0xfedcba9876543210
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 196
    popfq
    xadd bl, dl
    pushfq
    pop r14
    and r14d, 2261
    call mix
    call show
# xadd 1 same
    xor r15d, r15d
    mov rax, 0x7fffffffffffffff
    mov rbx, 0xf5b67e6e8820e3bd
    mov rcx, 0xfedcba9876543210
    mov rdx, 0x16d1b5ac2e1c5d3a
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 69
    popfq
    xadd bl, bl
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x5555aaaa3333cccc
    mov rbx, 0x8000000000000000
    mov rcx, 0x8c9196da9fd1ce9
    mov rdx, 0x8f2f39495d09dd29
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2177
    popfq
    xadd bl, bl
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xfedcba9876543210
    mov rbx, 0xffffffff
    mov rcx, 0xa6523995570f0cbe
    mov rdx, 0x0
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 132
    popfq
    xadd bl, bl
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xabf0ca69536e816b
    mov rbx, 0xffffffff
    mov rcx, 0xac738c8ca5be6d6b
    mov rdx, 0x461cb6e0590ef594
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2128
    popfq
    xadd bl, bl
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x68916d08d4042c36
    mov rbx, 0x8000
    mov rcx, 0x73250c60b036d9dd
    mov rdx, 0x559741e7f4de438f
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2052
    popfq
    xadd bl, bl
    pushfq
    pop r14
    and r14d, 2261
    call mix
    call show
# xadd 1 mem
    xor r15d, r15d
    mov rax, 0x8000
    mov rbx, 0x8000000000000000
    mov rcx, 0x4869650e7a2c54a0
    mov rdx, 0xabbd5e94b83d5f7b
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2112
    popfq
    lock xadd BYTE ptr cell[rip], dl
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x5555aaaa3333cccc
    mov rbx, 0x4d7b86616bb906c9
    mov rcx, 0xddfc1c08c6530cc3
    mov rdx, 0xfefaf558b86d152d
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 16
    popfq
    lock xadd BYTE ptr cell[rip], dl
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x123456789abcdef
    mov rbx, 0x3812e2992e45282a
    mov rcx, 0xa18061082e376b8b
    mov rdx, 0x78b9d3d6fc893150
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2065
    popfq
    lock xadd BYTE ptr cell[rip], dl
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xff
    mov rbx, 0x8000
    mov rcx, 0x1
    mov rdx, 0x8000000000000000
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 129
    popfq
    lock xadd BYTE ptr cell[rip], dl
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x345158db971503bd
    mov rbx, 0x8000000000000000
    mov rcx, 0x7fffffffffffffff
    mov rdx, 0x68f8886fdb194b90
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2069
    popfq
    lock xadd BYTE ptr cell[rip], dl
    pushfq
    pop r14
    and r14d, 2261
    call mix
    call show
# rcl 1 1
    xor r15d, r15d
    mov rax, 0x5fb693a68c181ea8
    mov rbx, 0x9d1289458cc8678b
    mov rcx, 0xffffffff
    mov rdx, 0x100000000
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2196
    popfq
    rcl al, 1
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x8000000000000000
    mov rbx, 0x68c422a76b4a4399
    mov rcx, 0x89d3a4b7a46d8bd9
    mov rdx, 0xff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 144
    popfq
    rcl al, 1
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xfedcba9876543210
    mov rbx, 0x220b2d2df7cea56e
    mov rcx, 0xd23c694059e2be57
    mov rdx, 0x61c12c05003e181a
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 81
    popfq
    rcl al, 1
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xff
    mov rbx, 0x7fffffffffffffff
    mov rcx, 0x80000000
    mov rdx, 0xfedcba9876543210
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2197
    popfq
    rcl al, 1
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x8000
    mov rbx, 0x7fffffff
    mov rcx, 0x7f0de0a14d0167e9
    mov rdx, 0x0
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 209
    popfq
    rcl al, 1
    pushfq
    pop r14
    and r14d, 2261
    call mix
    call show
# rcl 1 imm
    xor r15d, r15d
    mov rax, 0xedf6a1997de3a31c
    mov rbx, 0xfedcba9876543210
    mov rcx, 0x123456789abcdef
    mov rdx, 0x1
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2048
    popfq
    rcl al, 3
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0x7af4b7ac03614a8b
    mov rbx, 0x7fffffff
    mov rcx, 0xfedcba9876543210
    mov rdx, 0x7d786d243ee395e6
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 208
    popfq
    rcl al, 8
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0xffffffff
    mov rbx, 0xfedcba9876543210
    mov rcx, 0x7f
    mov rdx, 0xff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 64
    popfq
    rcl al, 9
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0x100000000
    mov rbx, 0x87a565a4bb34e707
    mov rcx, 0x8000000000000000
    mov rdx, 0xff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 0
    popfq
    rcl al, 17
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0x123456789abcdef
    mov rbx, 0xe35012c71b8bb700
    mov rcx, 0x3ba3cf530f1209f
    mov rdx, 0xffffffffffffffff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2193
    popfq
    rcl al, 31
    pushfq
    pop r14
    and r14d, 213
    call mix
    call show
# rcl 1 cl
    xor r15d, r15d
    mov rax, 0xa1da2ceaf4095c57
    mov rbx, 0xe9662ca3dbd34bec
    mov rcx, 0x64514f4279c8c490
    mov rdx, 0x324bbcb0b8385312
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2113
    popfq
    rcl BYTE ptr cell[rip], cl
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0x80
    mov rbx, 0x0
    mov rcx, 0x950554f86ecd4c51
    mov rdx, 0xfedcba9876543210
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2117
    popfq
    rcl BYTE ptr cell[rip], cl
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0xfedcba9876543210
    mov rbx, 0x7f681505e3813084
    mov rcx, 0x274d982589b6bf90
    mov rdx, 0x1
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 145
    popfq
    rcl BYTE ptr cell[rip], cl
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0x80
    mov rbx, 0xf131cd29a9e1c814
    mov rcx, 0xffffffffffffffff
    mov rdx, 0x67bf02a8ff92d93f
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2132
    popfq
    rcl BYTE ptr cell[rip], cl
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0x7f
    mov rbx, 0x7f
    mov rcx, 0xfe7a436f2276d780
    mov rdx, 0x123456789abcdef
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 4
    popfq
    rcl BYTE ptr cell[rip], cl
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0xcd5380da69f7b9c0
    mov rbx, 0x7fff
    mov rcx, 0x7f
    mov rdx, 0x126ed9a6bedacbe9
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 4
    popfq
    rcl BYTE ptr cell[rip], cl
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0x7f
    mov rbx, 0x9fac19b8e0e290ce
    mov rcx, 0xffffffffffffffff
    mov rdx, 0xfedcba9876543210
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 80
    popfq
    rcl BYTE ptr cell[rip], cl
    pushfq
    pop r14
    and r14d, 213
    call mix
    call show
# rcr 1 1
    xor r15d, r15d
    mov rax, 0xea2ffeb15fcb740e
    mov rbx, 0xffffffff
    mov rcx, 0x5555aaaa3333cccc
    mov rdx, 0x80000000
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 16
    popfq
    rcr al, 1
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x7fffffff
    mov rbx, 0x8459d49e488fab7d
    mov rcx, 0x3c02f833cedafa3a
    mov rdx, 0xbc9bd675740df956
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 5
    popfq
    rcr al, 1
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x0
    mov rbx, 0x92bee8bb15d2822e
    mov rcx, 0xdd06cada17577588
    mov rdx, 0x123456789abcdef
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 65
    popfq
    rcr al, 1
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xf69add7a7afff23a
    mov rbx, 0x5555aaaa3333cccc
    mov rcx, 0x7fffffffffffffff
    mov rdx, 0xff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2257
    popfq
    rcr al, 1
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x80000000
    mov rbx, 0xf902b36615726ae7
    mov rcx, 0xd21297647dcf62d2
    mov rdx, 0x7fffffffffffffff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 213
    popfq
    rcr al, 1
    pushfq
    pop r14
    and r14d, 2261
    call mix
    call show
# rcr 1 imm
    xor r15d, r15d
    mov rax, 0x100000000
    mov rbx, 0x59428d12b4903027
    mov rcx, 0x22ecc67e60cdb5d6
    mov rdx, 0xa5dc19685bba5b40
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 197
    popfq
    rcr al, 3
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0xda00e4c6f6144e37
    mov rbx, 0x1
    mov rcx, 0x7fff
    mov rdx, 0x103336b265402308
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 1
    popfq
    rcr al, 8
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0x7fff
    mov rbx, 0xfedcba9876543210
    mov rcx, 0xa94781dd7b224bdf
    mov rdx, 0x6d4f1085001ccfc6
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 68
    popfq
    rcr al, 9
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0xebf56f649e954868
    mov rbx, 0x123456789abcdef
    mov rcx, 0x7fff
    mov rdx, 0x8000
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 85
    popfq
    rcr al, 17
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0xe15e25d3de714f6d
    mov rbx, 0x7fffffff
    mov rcx, 0x8000
    mov rdx, 0x3c33f4faac074684
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 81
    popfq
    rcr al, 31
    pushfq
    pop r14
    and r14d, 213
    call mix
    call show
# rcr 1 cl
    xor r15d, r15d
    mov rax, 0xecad54eb5823f1b6
    mov rbx, 0xf01cf87e50e9a0fd
    mov rcx, 0x0
    mov rdx, 0xd94ad20178c3694b
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2053
    popfq
    rcr BYTE ptr cell[rip], cl
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0x100000000
    mov rbx, 0x80000000
    mov rcx, 0x8958fdc29c959a0
    mov rdx, 0x0
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2065
    popfq
    rcr BYTE ptr cell[rip], cl
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0x66ac92dd9e19d226
    mov rbx, 0x5d3fb10db4eb1afa
    mov rcx, 0x77d1450a2f39d55a
    mov rdx, 0x80
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2260
    popfq
    rcr BYTE ptr cell[rip], cl
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0xc69d944e29d18400
    mov rbx, 0x7fff
    mov rcx, 0x9bd2815ea557f95e
    mov rdx, 0x7fffffff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 84
    popfq
    rcr BYTE ptr cell[rip], cl
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0xffffffffffffffff
    mov rbx, 0x1
    mov rcx, 0x5555aaaa3333cccc
    mov rdx, 0x7f
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2064
    popfq
    rcr BYTE ptr cell[rip], cl
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0xfedcba9876543210
    mov rbx, 0xfedcba9876543210
    mov rcx, 0x80000000
    mov rdx, 0x65b6b12d7f56c9cf
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2053
    popfq
    rcr BYTE ptr cell[rip], cl
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0xffffffffffffffff
    mov rbx, 0x1
    mov rcx, 0xf8bc6540f33c17de
    mov rdx, 0x5555aaaa3333cccc
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2117
    popfq
    rcr BYTE ptr cell[rip], cl
    pushfq
    pop r14
    and r14d, 213
    call mix
    call show
# cmpxchg 2 reg
    xor r15d, r15d
    mov rax, 0x80000000
    mov rbx, 0x100000000
    mov rcx, 0x8abc637a1639c838
    mov rdx, 0x99294e1e2974a768
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 209
    popfq
    cmpxchg bx, dx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x474de4e9ffc9c03
    mov rbx, 0x8000000000000000
    mov rcx, 0x7fffffffffffffff
    mov rdx, 0xff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2049
    popfq
    cmpxchg bx, dx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xb0486fb34ebf97b4
    mov rbx, 0x80000000
    mov rcx, 0xff
    mov rdx, 0x80
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2245
    popfq
    cmpxchg bx, dx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x7fffffffffffffff
    mov rbx, 0xff
    mov rcx, 0xfedcba9876543210
    mov rdx, 0x80
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2117
    popfq
    cmpxchg bx, dx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x3ed1a553aa928f72
    mov rbx, 0xfedcba9876543210
    mov rcx, 0xb41f47a30c4bc443
    mov rdx, 0xffffffff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2133
    popfq
    cmpxchg bx, dx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    call show
# cmpxchg 2 mem
    xor r15d, r15d
    mov rax, 0x6baaff8e12666a50
    mov rbx, 0xc097dc2b613ecb00
    mov rcx, 0xe56627320004ef70
    mov rdx, 0xff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2053
    popfq
    lock cmpxchg WORD ptr cell[rip], dx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x0
    mov rbx, 0x6d76e2fab380517c
    mov rcx, 0x7fffffffffffffff
    mov rdx, 0x100000000
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 68
    popfq
    mov ax, WORD ptr cell[rip]
    lock cmpxchg WORD ptr cell[rip], dx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x7fffffff
    mov rbx, 0x100000000
    mov rcx, 0x80
    mov rdx, 0x0
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 21
    popfq
    lock cmpxchg WORD ptr cell[rip], dx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xff
    mov rbx, 0xdc1bbb586f9ac07c
    mov rcx, 0x0
    mov rdx, 0xffffffffffffffff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 84
    popfq
    mov ax, WORD ptr cell[rip]
    lock cmpxchg WORD ptr cell[rip], dx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x8000000000000000
    mov rbx, 0x8000
    mov rcx, 0x44a62096186562dc
    mov rdx, 0x8000
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2197
    popfq
    lock cmpxchg WORD ptr cell[rip], dx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    call show
# xadd 2 reg
    xor r15d, r15d
    mov rax, 0xffffffffffffffff
    mov rbx, 0x555f42131e428a1c
    mov rcx, 0x80000000
    mov rdx, 0xffffffffffffffff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 81
    popfq
    xadd bx, dx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x8000
    mov rbx, 0xfedcba9876543210
    mov rcx, 0x7f
    mov rdx, 0xffffffffffffffff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2053
    popfq
    xadd bx, dx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x0
    mov rbx, 0x80000000
    mov rcx, 0x8000000000000000
    mov rdx, 0x7fff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 68
    popfq
    xadd bx, dx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x8ffb941f4da0411b
    mov rbx, 0x80000000
    mov rcx, 0x80000000
    mov rdx, 0xd717ff34a9c36a37
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2257
    popfq
    xadd bx, dx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xfedcba9876543210
    mov rbx, 0xff
    mov rcx, 0x80000000
    mov rdx, 0x1
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 1
    popfq
    xadd bx, dx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    call show
# xadd 2 same
    xor r15d, r15d
    mov rax, 0xffffffff
    mov rbx, 0xcbe59a2f3306709c
    mov rcx, 0x7a26871b52f5a0d3
    mov rdx, 0x88a4d8b9dcf56441
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2069
    popfq
    xadd bx, bx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xb04ca530605e111c
    mov rbx, 0x5555aaaa3333cccc
    mov rcx, 0x2f4b178b9ef61c99
    mov rdx, 0x5136ebf905b00be4
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2052
    popfq
    xadd bx, bx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x6201972e837aba66
    mov rbx, 0x7fffffffffffffff
    mov rcx, 0x1
    mov rdx, 0xffffffffffffffff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 213
    popfq
    xadd bx, bx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x5555aaaa3333cccc
    mov rbx, 0xffffffff
    mov rcx, 0x80
    mov rdx, 0x9494d8e79c55cc81
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2240
    popfq
    xadd bx, bx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x4e89f41a69c13ee6
    mov rbx, 0x464c1fbf03b3a739
    mov rcx, 0x1270c1803c0218f0
    mov rdx, 0x80
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2260
    popfq
    xadd bx, bx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    call show
# xadd 2 mem
    xor r15d, r15d
    mov rax, 0x59f57c99e5abc5ec
    mov rbx, 0xeea3de79d697da87
    mov rcx, 0x8fdd66fa9c693efb
    mov rdx, 0x5555aaaa3333cccc
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 197
    popfq
    lock xadd WORD ptr cell[rip], dx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x100000000
    mov rbx, 0x6c6fcc698b40d8e2
    mov rcx, 0x0
    mov rdx, 0x2d9a273960c3483e
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2181
    popfq
    lock xadd WORD ptr cell[rip], dx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x7fff
    mov rbx, 0x5247db7b9d104a35
    mov rcx, 0x7f
    mov rdx, 0x8dad0c92e3a807ed
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2197
    popfq
    lock xadd WORD ptr cell[rip], dx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xe303497f3fbf5839
    mov rbx, 0xffffffff
    mov rcx, 0x7fffffff
    mov rdx, 0xe5b2e21513f3b25a
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2048
    popfq
    lock xadd WORD ptr cell[rip], dx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xffffffffffffffff
    mov rbx, 0xa7e74a2239829441
    mov rcx, 0xffffffffffffffff
    mov rdx, 0xffffffffffffffff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 133
    popfq
    lock xadd WORD ptr cell[rip], dx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    call show
# rcl 2 1
    xor r15d, r15d
    mov rax, 0x80000000
    mov rbx, 0x7fffffff
    mov rcx, 0x100000000
    mov rdx, 0x0
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 21
    popfq
    rcl ax, 1
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x8000
    mov rbx, 0x100000000
    mov rcx, 0x100000000
    mov rdx, 0xf3ca13710fb764db
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 1
    popfq
    rcl ax, 1
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x12a2554df50bb9bd
    mov rbx, 0x123456789abcdef
    mov rcx, 0xe6e2cec2ed3d17ec
    mov rdx, 0xfedcba9876543210
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2065
    popfq
    rcl ax, 1
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x8000
    mov rbx, 0x100000000
    mov rcx, 0x7f
    mov rdx, 0x123456789abcdef
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2128
    popfq
    rcl ax, 1
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x2edb62abcdc03856
    mov rbx, 0x8c909d66ec90a0ba
    mov rcx, 0xde864c2aa0068fb1
    mov rdx, 0x5d86b70b1a735fdd
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 208
    popfq
    rcl ax, 1
    pushfq
    pop r14
    and r14d, 2261
    call mix
    call show
# rcl 2 imm
    xor r15d, r15d
    mov rax, 0x7fff
    mov rbx, 0x8000
    mov rcx, 0x80
    mov rdx, 0x123456789abcdef
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 1
    popfq
    rcl ax, 3
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0x8000000000000000
    mov rbx, 0x0
    mov rcx, 0x100000000
    mov rdx, 0x7d9da9fb127b5824
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2256
    popfq
    rcl ax, 8
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0x40d85c64bc1ed67
    mov rbx, 0xfedcba9876543210
    mov rcx, 0xbcc0beadc03d4b4e
    mov rdx, 0x100000000
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 4
    popfq
    rcl ax, 9
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0xfedcba9876543210
    mov rbx, 0xc9fbe869c420e74c
    mov rcx, 0x7f
    mov rdx, 0x100000000
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2257
    popfq
    rcl ax, 17
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0xffffffffffffffff
    mov rbx, 0xffffffffffffffff
    mov rcx, 0xaa8bcc3d4564291b
    mov rdx, 0x4562e41d255563e0
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2064
    popfq
    rcl ax, 31
    pushfq
    pop r14
    and r14d, 213
    call mix
    call show
# rcl 2 cl
    xor r15d, r15d
    mov rax, 0xffffffffffffffff
    mov rbx, 0xd805c43f8a968ca6
    mov rcx, 0x80000000
    mov rdx, 0x8000000000000000
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 197
    popfq
    rcl WORD ptr cell[rip], cl
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0xff
    mov rbx, 0x0
    mov rcx, 0x123456789abcdef
    mov rdx, 0x844aebedde3f1fcb
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 5
    popfq
    rcl WORD ptr cell[rip], cl
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0xf96be33c319f5bd4
    mov rbx, 0x78cdba19031f610e
    mov rcx, 0x7fffffff
    mov rdx, 0xfedcba9876543210
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2053
    popfq
    rcl WORD ptr cell[rip], cl
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0x7fffffffffffffff
    mov rbx, 0x6f483257800b1b5a
    mov rcx, 0xe700ef86f097bbfd
    mov rdx, 0xa2c7147e9e423147
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2049
    popfq
    rcl WORD ptr cell[rip], cl
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0xffffffffffffffff
    mov rbx, 0xcffe4c8569cb1b18
    mov rcx, 0x6eae60abd35ff725
    mov rdx, 0x3d0e5c760e7f474
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2256
    popfq
    rcl WORD ptr cell[rip], cl
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0x56a29140e44ba5d9
    mov rbx, 0x7fff
    mov rcx, 0x80
    mov rdx, 0x64c1b2b2377976ee
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 16
    popfq
    rcl WORD ptr cell[rip], cl
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0xfedcba9876543210
    mov rbx, 0x0
    mov rcx, 0xc4eec4e61f92ec13
    mov rdx, 0x123456789abcdef
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 16
    popfq
    rcl WORD ptr cell[rip], cl
    pushfq
    pop r14
    and r14d, 213
    call mix
    call show
# rcr 2 1
    xor r15d, r15d
    mov rax, 0xe5bc33dd0931b73a
    mov rbx, 0xff
    mov rcx, 0x0
    mov rdx, 0xf5f572757e6bfc44
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 145
    popfq
    rcr ax, 1
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x123456789abcdef
    mov rbx, 0x8000000000000000
    mov rcx, 0x3ae37e407f62be5
    mov rdx, 0xffffffffffffffff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 68
    popfq
    rcr ax, 1
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x8000000000000000
    mov rbx, 0x7fff
    mov rcx, 0x5555aaaa3333cccc
    mov rdx, 0xb3b6a0f9e4742d65
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2069
    popfq
    rcr ax, 1
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x7f
    mov rbx, 0x4db8048a5fff4484
    mov rcx, 0xfedcba9876543210
    mov rdx, 0x123456789abcdef
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2260
    popfq
    rcr ax, 1
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xff
    mov rbx, 0x0
    mov rcx, 0x3cce46cb22338237
    mov rdx, 0x1
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 1
    popfq
    rcr ax, 1
    pushfq
    pop r14
    and r14d, 2261
    call mix
    call show
# rcr 2 imm
    xor r15d, r15d
    mov rax, 0x3b800e106b39f5a8
    mov rbx, 0x80000000
    mov rcx, 0xcdec9ec00e59ea53
    mov rdx, 0x1
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2112
    popfq
    rcr ax, 3
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0x57a5690c6ca01b0
    mov rbx, 0x123456789abcdef
    mov rcx, 0x7f
    mov rdx, 0x919723865ed5fa09
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2116
    popfq
    rcr ax, 8
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0x981ea6d5eff2903d
    mov rbx, 0x60b8ae75fcef4961
    mov rcx, 0x8000
    mov rdx, 0x80
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2128
    popfq
    rcr ax, 9
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0x7fff
    mov rbx, 0x7fffffffffffffff
    mov rcx, 0x5555aaaa3333cccc
    mov rdx, 0x8000000000000000
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2112
    popfq
    rcr ax, 17
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0x8000000000000000
    mov rbx, 0x0
    mov rcx, 0x7fff
    mov rdx, 0x1
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 149
    popfq
    rcr ax, 31
    pushfq
    pop r14
    and r14d, 213
    call mix
    call show
# rcr 2 cl
    xor r15d, r15d
    mov rax, 0x100000000
    mov rbx, 0xf7afdebd5fc9bef1
    mov rcx, 0x7fffffff
    mov rdx, 0xff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2069
    popfq
    rcr WORD ptr cell[rip], cl
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0x0
    mov rbx, 0x2a8c965e637c13e4
    mov rcx, 0xb3b70fde3ee7448c
    mov rdx, 0x123456789abcdef
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2245
    popfq
    rcr WORD ptr cell[rip], cl
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0x232639fc98084b47
    mov rbx, 0x8000000000000000
    mov rcx, 0x0
    mov rdx, 0xfedcba9876543210
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2261
    popfq
    rcr WORD ptr cell[rip], cl
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0x96bf364606a809a0
    mov rbx, 0xffffffffffffffff
    mov rcx, 0x715584689c7fb498
    mov rdx, 0x89526bff38b59eb6
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2192
    popfq
    rcr WORD ptr cell[rip], cl
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0x80
    mov rbx, 0x17c21cdb97799891
    mov rcx, 0x123456789abcdef
    mov rdx, 0x5555aaaa3333cccc
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2176
    popfq
    rcr WORD ptr cell[rip], cl
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0xf4d899c611c17798
    mov rbx, 0x45fab9cdd7f82e98
    mov rcx, 0xffffffff
    mov rdx, 0xffffffff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 0
    popfq
    rcr WORD ptr cell[rip], cl
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0x8408622652a2bf4c
    mov rbx, 0x772d11a77f7f6963
    mov rcx, 0x7fff
    mov rdx, 0xf25fc1c8508b65d6
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2068
    popfq
    rcr WORD ptr cell[rip], cl
    pushfq
    pop r14
    and r14d, 213
    call mix
    call show
# movbe 2 load
    xor r15d, r15d
    mov rax, 0xff
    mov rbx, 0x80
    mov rcx, 0x9f223d5470108633
    mov rdx, 0x7fffffffffffffff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 16
    popfq
    movbe ax, WORD ptr cell[rip+8]
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xfedcba9876543210
    mov rbx, 0x5555aaaa3333cccc
    mov rcx, 0x8000000000000000
    mov rdx, 0x6f110214252285a8
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 144
    popfq
    movbe ax, WORD ptr cell[rip+8]
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x7fff
    mov rbx, 0x8000
    mov rcx, 0x7fffffff
    mov rdx, 0x9df0c17f4b297f50
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 16
    popfq
    movbe ax, WORD ptr cell[rip+8]
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x8000000000000000
    mov rbx, 0x43bcaa3d842935d0
    mov rcx, 0x80
    mov rdx, 0xb08ee3551dd13033
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2068
    popfq
    movbe ax, WORD ptr cell[rip+8]
    pushfq
    pop r14
    and r14d, 2261
    call mix
    call show
# movbe 2 store
    xor r15d, r15d
    mov rax, 0x7f
    mov rbx, 0xd8269f8c48d9644d
    mov rcx, 0xcc26fa42dc843d7
    mov rdx, 0x62562c978b07198e
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 128
    popfq
    movbe WORD ptr cell[rip+8], bx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x7fffffff
    mov rbx, 0x100000000
    mov rcx, 0x107dfbda4fda9d77
    mov rdx, 0x100000000
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 213
    popfq
    movbe WORD ptr cell[rip+8], bx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x10f0d90a100e29d6
    mov rbx, 0x8000
    mov rcx, 0x7f
    mov rdx, 0xf5460275e576be4b
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2112
    popfq
    movbe WORD ptr cell[rip+8], bx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xffffffffffffffff
    mov rbx, 0xffffffffffffffff
    mov rcx, 0xffffffff
    mov rdx, 0x82f601fbae7f6633
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 196
    popfq
    movbe WORD ptr cell[rip+8], bx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    call show
# cmpxchg 4 reg
    xor r15d, r15d
    mov rax, 0x80
    mov rbx, 0x7f
    mov rcx, 0x80000000
    mov rdx, 0x7f
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 133
    popfq
    cmpxchg ebx, edx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x616d99768af007f0
    mov rbx, 0x7fffffff
    mov rcx, 0x123456789abcdef
    mov rdx, 0xa0603af6d891d69
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 193
    popfq
    cmpxchg ebx, edx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xff
    mov rbx, 0x8000
    mov rcx, 0xe1a91aa253601e0c
    mov rdx, 0x1238c562876d5174
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 68
    popfq
    cmpxchg ebx, edx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x123456789abcdef
    mov rbx, 0x5555aaaa3333cccc
    mov rcx, 0x8000
    mov rdx, 0x74e961a541989c6c
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 69
    popfq
    cmpxchg ebx, edx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x192cf3099ad85796
    mov rbx, 0x7fff
    mov rcx, 0x7f
    mov rdx, 0x80000000
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 21
    popfq
    cmpxchg ebx, edx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    call show
# cmpxchg 4 mem
    xor r15d, r15d
    mov rax, 0x80
    mov rbx, 0x9e9fe76541cc2813
    mov rcx, 0x8000
    mov rdx, 0x1aeff6a57b584d6a
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 148
    popfq
    lock cmpxchg DWORD ptr cell[rip], edx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x5b3475bfa0b28d9e
    mov rbx, 0xb8798dfa8ae23ff1
    mov rcx, 0x7fff
    mov rdx, 0x93de6a465622eb41
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2129
    popfq
    mov eax, DWORD ptr cell[rip]
    lock cmpxchg DWORD ptr cell[rip], edx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xdffb44707d1c0bf5
    mov rbx, 0x9a970d95eb612008
    mov rcx, 0x100000000
    mov rdx, 0xffffffff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 132
    popfq
    lock cmpxchg DWORD ptr cell[rip], edx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xffffffffffffffff
    mov rbx, 0xff
    mov rcx, 0x7fff
    mov rdx, 0x867735aba718a88
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 84
    popfq
    mov eax, DWORD ptr cell[rip]
    lock cmpxchg DWORD ptr cell[rip], edx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xf6acf80c4ffc568a
    mov rbx, 0x4838a777a94d900d
    mov rcx, 0x123456789abcdef
    mov rdx, 0x5555aaaa3333cccc
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2129
    popfq
    lock cmpxchg DWORD ptr cell[rip], edx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    call show
# xadd 4 reg
    xor r15d, r15d
    mov rax, 0xca00f5eb9d47bfb6
    mov rbx, 0x93b1324428c87bff
    mov rcx, 0x0
    mov rdx, 0xfedcba9876543210
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2133
    popfq
    xadd ebx, edx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x3a34e4ef0b0d5a0f
    mov rbx, 0xfedcba9876543210
    mov rcx, 0x33dbe463bca45992
    mov rdx, 0x8000
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2177
    popfq
    xadd ebx, edx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x7fffffffffffffff
    mov rbx, 0x6aea7ef76289083f
    mov rcx, 0xa545e21e3aa02dae
    mov rdx, 0x0
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 128
    popfq
    xadd ebx, edx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x80
    mov rbx, 0x5f879cec80f7efd5
    mov rcx, 0xffffffff
    mov rdx, 0x7f
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 132
    popfq
    xadd ebx, edx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x123456789abcdef
    mov rbx, 0xfc1b6dbba02581f
    mov rcx, 0xd733d66987d78f26
    mov rdx, 0xffffffffffffffff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 84
    popfq
    xadd ebx, edx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    call show
# xadd 4 same
    xor r15d, r15d
    mov rax, 0x7fff
    mov rbx, 0x123456789abcdef
    mov rcx, 0xcd8b7e76e61b38cc
    mov rdx, 0xffffffff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2065
    popfq
    xadd ebx, ebx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x123456789abcdef
    mov rbx, 0x9aaf99889d33a050
    mov rcx, 0xd9fe5a01d9d96f80
    mov rdx, 0xa6c304c20530dad0
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2129
    popfq
    xadd ebx, ebx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xf7e482ea338a06af
    mov rbx, 0x100000000
    mov rcx, 0x8000000000000000
    mov rdx, 0x385e78012c130713
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 0
    popfq
    xadd ebx, ebx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x1
    mov rbx, 0x7fffffffffffffff
    mov rcx, 0x7f
    mov rdx, 0x301ac8b1b0711cf8
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 1
    popfq
    xadd ebx, ebx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x123456789abcdef
    mov rbx, 0x0
    mov rcx, 0x5555aaaa3333cccc
    mov rdx, 0xb002d614b1853f2d
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2260
    popfq
    xadd ebx, ebx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    call show
# xadd 4 mem
    xor r15d, r15d
    mov rax, 0x1792a1dbc342d7cd
    mov rbx, 0x6c2bf8d1eaca3a77
    mov rcx, 0xd2ef07d86a8507d4
    mov rdx, 0x8f8a456da8837e90
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2257
    popfq
    lock xadd DWORD ptr cell[rip], edx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xbb8d86007183435d
    mov rbx, 0x100000000
    mov rcx, 0x1
    mov rdx, 0x8000
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 128
    popfq
    lock xadd DWORD ptr cell[rip], edx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xffffffffffffffff
    mov rbx, 0xff
    mov rcx, 0x1c358e02e9f6408
    mov rdx, 0xffffffffffffffff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2064
    popfq
    lock xadd DWORD ptr cell[rip], edx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x8ccac651b3714b76
    mov rbx, 0x100000000
    mov rcx, 0x146fdc17e2b073cf
    mov rdx, 0x8000000000000000
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 212
    popfq
    lock xadd DWORD ptr cell[rip], edx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x8000000000000000
    mov rbx, 0x43c39b127a488020
    mov rcx, 0xe2d75a897385de3b
    mov rdx, 0xf821a4609ba6d288
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2113
    popfq
    lock xadd DWORD ptr cell[rip], edx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    call show
# rcl 4 1
    xor r15d, r15d
    mov rax, 0xffffffffffffffff
    mov rbx, 0x0
    mov rcx, 0xffffffff
    mov rdx, 0x5555aaaa3333cccc
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 196
    popfq
    rcl eax, 1
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x80000000
    mov rbx, 0x100000000
    mov rcx, 0x100000000
    mov rdx, 0x100000000
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 209
    popfq
    rcl eax, 1
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x4f3dee840aace789
    mov rbx, 0x1f9d1d9ec7831d85
    mov rcx, 0x151f0df3e3ebdad4
    mov rdx, 0xea7fa6f6def90d0d
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2176
    popfq
    rcl eax, 1
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xfedcba9876543210
    mov rbx, 0xfedcba9876543210
    mov rcx, 0xffffffff
    mov rdx, 0x7fffffff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2129
    popfq
    rcl eax, 1
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x5555aaaa3333cccc
    mov rbx, 0xffffffff
    mov rcx, 0x4d77ed3e97092998
    mov rdx, 0x7fffffffffffffff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 65
    popfq
    rcl eax, 1
    pushfq
    pop r14
    and r14d, 2261
    call mix
    call show
# rcl 4 imm
    xor r15d, r15d
    mov rax, 0x8000000000000000
    mov rbx, 0x16831c726c876d2c
    mov rcx, 0x358219eadeef764a
    mov rdx, 0x7f
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 81
    popfq
    rcl eax, 3
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0xfedcba9876543210
    mov rbx, 0x123456789abcdef
    mov rcx, 0xee3a188ee450393
    mov rdx, 0xffffffff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 65
    popfq
    rcl eax, 8
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0x5555aaaa3333cccc
    mov rbx, 0x5555aaaa3333cccc
    mov rcx, 0x5555aaaa3333cccc
    mov rdx, 0x123456789abcdef
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 128
    popfq
    rcl eax, 9
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0x7fffffffffffffff
    mov rbx, 0x21b717161fbef09f
    mov rcx, 0x100000000
    mov rdx, 0xc9462c564e56d381
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 65
    popfq
    rcl eax, 17
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0x1bb446a49728585e
    mov rbx, 0x123456789abcdef
    mov rcx, 0xffffffff
    mov rdx, 0x7f
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2241
    popfq
    rcl eax, 31
    pushfq
    pop r14
    and r14d, 213
    call mix
    call show
# rcl 4 cl
    xor r15d, r15d
    mov rax, 0x1147bdc70c3b3476
    mov rbx, 0xa067d7d54b7fa910
    mov rcx, 0xffffffffffffffff
    mov rdx, 0x6ef9eef808c330a6
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 65
    popfq
    rcl DWORD ptr cell[rip], cl
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0x100000000
    mov rbx, 0x5555aaaa3333cccc
    mov rcx, 0x7fffffffffffffff
    mov rdx, 0x766f06cd9e9100a5
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2049
    popfq
    rcl DWORD ptr cell[rip], cl
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0xfedcba9876543210
    mov rbx, 0x9fff90f3d976d3f9
    mov rcx, 0x123456789abcdef
    mov rdx, 0xeba322a35ed866d9
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2133
    popfq
    rcl DWORD ptr cell[rip], cl
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0x1d856d0ff0b1ffa3
    mov rbx, 0x123456789abcdef
    mov rcx, 0x250297bb2152e611
    mov rdx, 0x8ad35dc9ba2b53be
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 81
    popfq
    rcl DWORD ptr cell[rip], cl
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0x8000
    mov rbx, 0xee900526026e729f
    mov rcx, 0x415fb37850c17835
    mov rdx, 0xff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 193
    popfq
    rcl DWORD ptr cell[rip], cl
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0x1e4ead437459b1c0
    mov rbx, 0x1
    mov rcx, 0x7fff
    mov rdx, 0xb0f505783e628fa4
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 192
    popfq
    rcl DWORD ptr cell[rip], cl
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0x5555aaaa3333cccc
    mov rbx, 0x7f
    mov rcx, 0x196703cd4e71e0fb
    mov rdx, 0x8000000000000000
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 208
    popfq
    rcl DWORD ptr cell[rip], cl
    pushfq
    pop r14
    and r14d, 213
    call mix
    call show
# rcr 4 1
    xor r15d, r15d
    mov rax, 0x3238bb370ba12adb
    mov rbx, 0x7fffffff
    mov rcx, 0x7fff
    mov rdx, 0x80000000
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2261
    popfq
    rcr eax, 1
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x100000000
    mov rbx, 0x123456789abcdef
    mov rcx, 0x7f
    mov rdx, 0xfbfa82831bd110b0
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2117
    popfq
    rcr eax, 1
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x80
    mov rbx, 0xfece9da3c5af74ce
    mov rcx, 0xeb9bb8d195a046a6
    mov rdx, 0xc85b93ff59da0af4
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 65
    popfq
    rcr eax, 1
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x7fffffff
    mov rbx, 0x7fffffffffffffff
    mov rcx, 0xfedcba9876543210
    mov rdx, 0x4e024ad5c4622a3d
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 209
    popfq
    rcr eax, 1
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x1
    mov rbx, 0xc183dd1ebb3fe853
    mov rcx, 0x37e28f278ea297a5
    mov rdx, 0x7f
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 84
    popfq
    rcr eax, 1
    pushfq
    pop r14
    and r14d, 2261
    call mix
    call show
# rcr 4 imm
    xor r15d, r15d
    mov rax, 0x7fffffff
    mov rbx, 0xff
    mov rcx, 0x80
    mov rdx, 0x5e3ee73251dbf73b
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 213
    popfq
    rcr eax, 3
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0xd64239b401b11584
    mov rbx, 0x97a6d9f8007eeee0
    mov rcx, 0x648578b88594c60f
    mov rdx, 0x7fffffff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2069
    popfq
    rcr eax, 8
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0x957e8a90ca64d57b
    mov rbx, 0xff
    mov rcx, 0x95a333da9784c384
    mov rdx, 0x0
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2117
    popfq
    rcr eax, 9
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0x80000000
    mov rbx, 0x7fff
    mov rcx, 0xff
    mov rdx, 0x8000
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 145
    popfq
    rcr eax, 17
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0xfedcba9876543210
    mov rbx, 0x123456789abcdef
    mov rcx, 0x4107e203b0d97505
    mov rdx, 0x8000
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2133
    popfq
    rcr eax, 31
    pushfq
    pop r14
    and r14d, 213
    call mix
    call show
# rcr 4 cl
    xor r15d, r15d
    mov rax, 0x185d83a0a669a3d8
    mov rbx, 0x58b98346a3cbc2b6
    mov rcx, 0x5555aaaa3333cccc
    mov rdx, 0x4d57c8c803acb8e7
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 133
    popfq
    rcr DWORD ptr cell[rip], cl
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0x8000
    mov rbx, 0x6102bffe4fec8f8b
    mov rcx, 0xfedcba9876543210
    mov rdx, 0xa50961369b0b9908
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 0
    popfq
    rcr DWORD ptr cell[rip], cl
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0x7fff
    mov rbx, 0xedcf75e59c53a7f9
    mov rcx, 0x7fa79c52e9d45983
    mov rdx, 0x0
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 69
    popfq
    rcr DWORD ptr cell[rip], cl
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0x6672b0cc46f52797
    mov rbx, 0x14538b6d4540db7e
    mov rcx, 0xb1e95fc94fcb04ac
    mov rdx, 0x80000000
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 144
    popfq
    rcr DWORD ptr cell[rip], cl
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0x7fffffff
    mov rbx, 0x712d2f9a60f483cb
    mov rcx, 0x7aed954411385576
    mov rdx, 0xff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 128
    popfq
    rcr DWORD ptr cell[rip], cl
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0x7a2d8d14fc863e97
    mov rbx, 0xc541f1250fd1ac55
    mov rcx, 0x9ce0da6165dd599e
    mov rdx, 0x7fff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2245
    popfq
    rcr DWORD ptr cell[rip], cl
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0x80c73e9b54b632e5
    mov rbx, 0x6e6fddc05e28658f
    mov rcx, 0xad4027d39d3a05bd
    mov rdx, 0x621fccb3eceb4f8d
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2257
    popfq
    rcr DWORD ptr cell[rip], cl
    pushfq
    pop r14
    and r14d, 213
    call mix
    call show
# movbe 4 load
    xor r15d, r15d
    mov rax, 0xec851bb6b445264b
    mov rbx, 0x1
    mov rcx, 0x80000000
    mov rdx, 0xfedcba9876543210
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2257
    popfq
    movbe eax, DWORD ptr cell[rip+8]
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xcfb36af2c3e81163
    mov rbx, 0xfedcba9876543210
    mov rcx, 0x80000000
    mov rdx, 0xb5e6a09852e2d4a6
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2064
    popfq
    movbe eax, DWORD ptr cell[rip+8]
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x1f6d0b56159dc840
    mov rbx, 0x77ddc0a2a6e047c7
    mov rcx, 0x0
    mov rdx, 0x383200a2589643b
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 144
    popfq
    movbe eax, DWORD ptr cell[rip+8]
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x23e972a3b2e73be2
    mov rbx, 0xbfe06dccd8b9beb
    mov rcx, 0xd796c4251087ae14
    mov rdx, 0x8000
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2068
    popfq
    movbe eax, DWORD ptr cell[rip+8]
    pushfq
    pop r14
    and r14d, 2261
    call mix
    call show
# movbe 4 store
    xor r15d, r15d
    mov rax, 0xc9dbe3fd556846bd
    mov rbx, 0xfd580332881d9078
    mov rcx, 0xc179c1a2a331873f
    mov rdx, 0x39581a87b6d5efb0
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2049
    popfq
    movbe DWORD ptr cell[rip+8], ebx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xfedcba9876543210
    mov rbx, 0x8fd1a9c0e4c3433e
    mov rcx, 0x100000000
    mov rdx, 0x1
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 16
    popfq
    movbe DWORD ptr cell[rip+8], ebx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x7fffffff
    mov rbx, 0xffffffff
    mov rcx, 0x80000000
    mov rdx, 0x80
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2133
    popfq
    movbe DWORD ptr cell[rip+8], ebx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x3bbbde157a10a1da
    mov rbx, 0x7fffffff
    mov rcx, 0xffffffffffffffff
    mov rdx, 0x7f
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2052
    popfq
    movbe DWORD ptr cell[rip+8], ebx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    call show
# movnti 4
    xor r15d, r15d
    mov rax, 0xffffffff
    mov rbx, 0xea13c152f1231f93
    mov rcx, 0x80000000
    mov rdx, 0xa106c9af1ab23549
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2128
    popfq
    movnti DWORD ptr cell[rip+8], ebx
    movdiri DWORD ptr cell[rip], edx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x5555aaaa3333cccc
    mov rbx, 0x24dfa38a0b2136f0
    mov rcx, 0x1aefdf13dd5cd51b
    mov rdx, 0xffffffff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2053
    popfq
    movnti DWORD ptr cell[rip+8], ebx
    movdiri DWORD ptr cell[rip], edx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x80000000
    mov rbx, 0x8000
    mov rcx, 0xffffffffffffffff
    mov rdx, 0x7f
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 213
    popfq
    movnti DWORD ptr cell[rip+8], ebx
    movdiri DWORD ptr cell[rip], edx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x642c3ad7b7603d83
    mov rbx, 0x18a2840dcfa1dc62
    mov rcx, 0xffffffff
    mov rdx, 0xff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2192
    popfq
    movnti DWORD ptr cell[rip+8], ebx
    movdiri DWORD ptr cell[rip], edx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    call show
# cmpxchg 8 reg
    xor r15d, r15d
    mov rax, 0x5d0412042642839d
    mov rbx, 0xddadeb0d8de6d3cc
    mov rcx, 0x80
    mov rdx, 0x5555aaaa3333cccc
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 84
    popfq
    cmpxchg rbx, rdx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xfedcba9876543210
    mov rbx, 0x5555aaaa3333cccc
    mov rcx, 0xfde9b1be3e8a4f55
    mov rdx, 0x7f
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2068
    popfq
    cmpxchg rbx, rdx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x9f0bcb4a81f03a0d
    mov rbx, 0x7fff
    mov rcx, 0x7947a83cac143460
    mov rdx, 0x8000000000000000
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 5
    popfq
    cmpxchg rbx, rdx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x1ef5a810062005e5
    mov rbx, 0x29dcc9169d33cb4
    mov rcx, 0x56568ba477e7425f
    mov rdx, 0x100000000
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2132
    popfq
    cmpxchg rbx, rdx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x80000000
    mov rbx, 0x40ccfd8c7ba19a63
    mov rcx, 0x80
    mov rdx, 0x94026328f76e48f3
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2112
    popfq
    cmpxchg rbx, rdx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    call show
# cmpxchg 8 mem
    xor r15d, r15d
    mov rax, 0xbc5d8016eb723ee
    mov rbx, 0xefbe1b4677d6b9ef
    mov rcx, 0x8000
    mov rdx, 0xffffffffffffffff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2260
    popfq
    lock cmpxchg QWORD ptr cell[rip], rdx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x357ff787267d1333
    mov rbx, 0x80
    mov rcx, 0x2e6edf726ddae645
    mov rdx, 0xfedcba9876543210
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2240
    popfq
    mov rax, QWORD ptr cell[rip]
    lock cmpxchg QWORD ptr cell[rip], rdx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xf2a01cfc71d7d491
    mov rbx, 0x8000000000000000
    mov rcx, 0x123456789abcdef
    mov rdx, 0x123456789abcdef
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 129
    popfq
    lock cmpxchg QWORD ptr cell[rip], rdx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x9b773c4dd64e421a
    mov rbx, 0x3e7b0288ba1a3568
    mov rcx, 0x7fffffff
    mov rdx, 0xe89b5c8f5f04ba23
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 132
    popfq
    mov rax, QWORD ptr cell[rip]
    lock cmpxchg QWORD ptr cell[rip], rdx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x8000000000000000
    mov rbx, 0x8000
    mov rcx, 0x84231c97618b8112
    mov rdx, 0x7fffffff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 65
    popfq
    lock cmpxchg QWORD ptr cell[rip], rdx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    call show
# xadd 8 reg
    xor r15d, r15d
    mov rax, 0x98c3e56c3850004d
    mov rbx, 0x0
    mov rcx, 0x1
    mov rdx, 0x7fff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2197
    popfq
    xadd rbx, rdx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x5555aaaa3333cccc
    mov rbx, 0xabf8054e79df8c29
    mov rcx, 0xff8d68fb6d9011f2
    mov rdx, 0x80000000
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 20
    popfq
    xadd rbx, rdx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x7fffffffffffffff
    mov rbx, 0x3a2f4568f33dfbe1
    mov rcx, 0xffffffffffffffff
    mov rdx, 0xffffffff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 81
    popfq
    xadd rbx, rdx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x1
    mov rbx, 0x3891ce3353fe0b99
    mov rcx, 0xfedcba9876543210
    mov rdx, 0xffffffff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 69
    popfq
    xadd rbx, rdx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x100000000
    mov rbx, 0xfedcba9876543210
    mov rcx, 0x79277dbd2a7c800d
    mov rdx, 0x7fffffffffffffff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 209
    popfq
    xadd rbx, rdx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    call show
# xadd 8 same
    xor r15d, r15d
    mov rax, 0xa4d6b08bee374ca0
    mov rbx, 0x6a8c22b96e31b0c
    mov rcx, 0x991de45db63ea2db
    mov rdx, 0xffffffffffffffff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2048
    popfq
    xadd rbx, rbx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x100000000
    mov rbx, 0x6aaa9f7c528e86c
    mov rcx, 0xabf51a6add653a60
    mov rdx, 0xffffffffffffffff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2181
    popfq
    xadd rbx, rbx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xb37284441d41f9ba
    mov rbx, 0x8000
    mov rcx, 0xa4dd55f2fba76563
    mov rdx, 0x7fff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2117
    popfq
    xadd rbx, rbx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x9aee63b523784584
    mov rbx, 0xff0cda30498be4eb
    mov rcx, 0x744e336fbca9f3b3
    mov rdx, 0x7fffffff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 84
    popfq
    xadd rbx, rbx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xffffffff
    mov rbx, 0x9bc51cb178a444a6
    mov rcx, 0x80000000
    mov rdx, 0x80
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2065
    popfq
    xadd rbx, rbx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    call show
# xadd 8 mem
    xor r15d, r15d
    mov rax, 0x7f
    mov rbx, 0x7f
    mov rcx, 0x225545b3fca16474
    mov rdx, 0xffffffffffffffff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 80
    popfq
    lock xadd QWORD ptr cell[rip], rdx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xc297be505255439e
    mov rbx, 0x1f6009ee41da141c
    mov rcx, 0x86c453d9fd89d6a5
    mov rdx, 0x8c22ea31a11cb8f7
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 148
    popfq
    lock xadd QWORD ptr cell[rip], rdx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x1d5b94f0b5b57bab
    mov rbx, 0x80
    mov rcx, 0xff
    mov rdx, 0xbf7902919831162c
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 193
    popfq
    lock xadd QWORD ptr cell[rip], rdx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x7f
    mov rbx, 0x80
    mov rcx, 0x123456789abcdef
    mov rdx, 0xbf77fcf045f87de1
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 17
    popfq
    lock xadd QWORD ptr cell[rip], rdx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x7fff
    mov rbx, 0x80000000
    mov rcx, 0xffffffffffffffff
    mov rdx, 0xfedcba9876543210
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 20
    popfq
    lock xadd QWORD ptr cell[rip], rdx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    call show
# rcl 8 1
    xor r15d, r15d
    mov rax, 0xfedcba9876543210
    mov rbx, 0xa696a8dce8d93fe0
    mov rcx, 0x49d0f297febb8be
    mov rdx, 0xdcf5a0dfa0c019fe
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 129
    popfq
    rcl rax, 1
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x1
    mov rbx, 0x1
    mov rcx, 0x8000000000000000
    mov rdx, 0x123456789abcdef
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2128
    popfq
    rcl rax, 1
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x80000000
    mov rbx, 0x8000000000000000
    mov rcx, 0xffffffffffffffff
    mov rdx, 0x0
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2177
    popfq
    rcl rax, 1
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xe10978e9b0c79c0c
    mov rbx, 0x123456789abcdef
    mov rcx, 0x539ef3e5540671b2
    mov rdx, 0x695a301aa451c988
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2068
    popfq
    rcl rax, 1
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x7fffffffffffffff
    mov rbx, 0x80
    mov rcx, 0xac0bf14c120456e2
    mov rdx, 0x12b46e2d2566004d
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 196
    popfq
    rcl rax, 1
    pushfq
    pop r14
    and r14d, 2261
    call mix
    call show
# rcl 8 imm
    xor r15d, r15d
    mov rax, 0x6fe285787f9a1801
    mov rbx, 0x61d80ed5587a5c5f
    mov rcx, 0x8000000000000000
    mov rdx, 0x7fff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 197
    popfq
    rcl rax, 3
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0xae38872ff9ac7d8c
    mov rbx, 0x1
    mov rcx, 0xceca64dde7b0ac8a
    mov rdx, 0x80000000
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2196
    popfq
    rcl rax, 8
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0xff
    mov rbx, 0xff
    mov rcx, 0x123456789abcdef
    mov rdx, 0xd7a7538c0c44f5bb
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 133
    popfq
    rcl rax, 9
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0x7fffffff
    mov rbx, 0xfedcba9876543210
    mov rcx, 0x80
    mov rdx, 0x2c7fea885127da27
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2244
    popfq
    rcl rax, 17
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0x80
    mov rbx, 0x537989f6905167e2
    mov rcx, 0xd2d0378318b355fd
    mov rdx, 0x0
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2244
    popfq
    rcl rax, 31
    pushfq
    pop r14
    and r14d, 213
    call mix
    call show
# rcl 8 cl
    xor r15d, r15d
    mov rax, 0x123456789abcdef
    mov rbx, 0x3c9a750bb37f610f
    mov rcx, 0x7f
    mov rdx, 0x7f
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2064
    popfq
    rcl QWORD ptr cell[rip], cl
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0x7fffffff
    mov rbx, 0x123456789abcdef
    mov rcx, 0x80000000
    mov rdx, 0xef00de75fa73b5e7
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 193
    popfq
    rcl QWORD ptr cell[rip], cl
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0x7fffffffffffffff
    mov rbx, 0xaf17a1c00408b85a
    mov rcx, 0x982a4601ee76da64
    mov rdx, 0x0
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 4
    popfq
    rcl QWORD ptr cell[rip], cl
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0xffffffffffffffff
    mov rbx, 0x24a812cc27fadd74
    mov rcx, 0x7fffffff
    mov rdx, 0x7f
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2128
    popfq
    rcl QWORD ptr cell[rip], cl
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0x7fff
    mov rbx, 0x8000000000000000
    mov rcx, 0xffffffffffffffff
    mov rdx, 0x3fe714a57d6de23c
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2133
    popfq
    rcl QWORD ptr cell[rip], cl
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0x5555aaaa3333cccc
    mov rbx, 0x7fffffff
    mov rcx, 0x1d46ac3af9103547
    mov rdx, 0x132eb47ef801e2ea
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 133
    popfq
    rcl QWORD ptr cell[rip], cl
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0x8000000000000000
    mov rbx, 0x123456789abcdef
    mov rcx, 0xfadfb96cedfbc9d8
    mov rdx, 0xfedcba9876543210
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2240
    popfq
    rcl QWORD ptr cell[rip], cl
    pushfq
    pop r14
    and r14d, 213
    call mix
    call show
# rcr 8 1
    xor r15d, r15d
    mov rax, 0x8000
    mov rbx, 0x7fffffff
    mov rcx, 0x5e28189fa9d72483
    mov rdx, 0xb51cb2b833995877
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2117
    popfq
    rcr rax, 1
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x44c29aab0ba16aac
    mov rbx, 0x80000000
    mov rcx, 0x0
    mov rdx, 0xe47c5489bbcc7fe4
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2257
    popfq
    rcr rax, 1
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x5555aaaa3333cccc
    mov rbx, 0x1fb7216a9a522aa2
    mov rcx, 0xc9151b26ca45f9fb
    mov rdx, 0xfedcba9876543210
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 208
    popfq
    rcr rax, 1
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x9929e69d14596369
    mov rbx, 0xaa0a58cad507a20c
    mov rcx, 0x7fff
    mov rdx, 0x411c7858fefe7740
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2260
    popfq
    rcr rax, 1
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x80
    mov rbx, 0xffffffffffffffff
    mov rcx, 0xff66d7f18ee9b64b
    mov rdx, 0x7f
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2112
    popfq
    rcr rax, 1
    pushfq
    pop r14
    and r14d, 2261
    call mix
    call show
# rcr 8 imm
    xor r15d, r15d
    mov rax, 0x24c20a7a42544035
    mov rbx, 0x3175931d14015889
    mov rcx, 0x8000000000000000
    mov rdx, 0xeb68419321699dcc
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2180
    popfq
    rcr rax, 3
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0x429ab3ece0b5ca84
    mov rbx, 0xd3e277c8bb0b8eac
    mov rcx, 0xffffffffffffffff
    mov rdx, 0xffffffff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 212
    popfq
    rcr rax, 8
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0x3eb4983c6fa033d1
    mov rbx, 0xea6ede20a179e74d
    mov rcx, 0x7fff
    mov rdx, 0xca13230b5e38abde
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2065
    popfq
    rcr rax, 9
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0x7fffffff
    mov rbx, 0x123456789abcdef
    mov rcx, 0x7fffffffffffffff
    mov rdx, 0xb18e8ac64736aea4
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 20
    popfq
    rcr rax, 17
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0x8000
    mov rbx, 0x109e0627d15f2bea
    mov rcx, 0xde03378aa1cbeea1
    mov rdx, 0x98e1259bdcda1c44
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2112
    popfq
    rcr rax, 31
    pushfq
    pop r14
    and r14d, 213
    call mix
    call show
# rcr 8 cl
    xor r15d, r15d
    mov rax, 0xffffffff
    mov rbx, 0xfedcba9876543210
    mov rcx, 0x0
    mov rdx, 0x80
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2132
    popfq
    rcr QWORD ptr cell[rip], cl
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0x80000000
    mov rbx, 0x8d82d4a570fc3379
    mov rcx, 0x8000
    mov rdx, 0xffffffffffffffff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2176
    popfq
    rcr QWORD ptr cell[rip], cl
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0x8000000000000000
    mov rbx, 0x8fde46b0262689fb
    mov rcx, 0x3e565840422d504c
    mov rdx, 0xec24e20e2e9f7658
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2053
    popfq
    rcr QWORD ptr cell[rip], cl
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0x429997002da9c6a2
    mov rbx, 0x123456789abcdef
    mov rcx, 0x2d17637cfb173948
    mov rdx, 0x5555aaaa3333cccc
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 213
    popfq
    rcr QWORD ptr cell[rip], cl
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0x8000000000000000
    mov rbx, 0x0
    mov rcx, 0xefcac7b7fb47feb7
    mov rdx, 0x7fffffffffffffff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2261
    popfq
    rcr QWORD ptr cell[rip], cl
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0xe515c7b09d91be8f
    mov rbx, 0x21b3ef7b02fbaa30
    mov rcx, 0xb4934409412d7a7d
    mov rdx, 0x1689d484e69f2680
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2261
    popfq
    rcr QWORD ptr cell[rip], cl
    pushfq
    pop r14
    and r14d, 213
    call mix
    mov rax, 0x100000000
    mov rbx, 0x8a59d06f1041f27f
    mov rcx, 0x37c22a81fd25558a
    mov rdx, 0xecdf60e0b7208670
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 17
    popfq
    rcr QWORD ptr cell[rip], cl
    pushfq
    pop r14
    and r14d, 213
    call mix
    call show
# movbe 8 load
    xor r15d, r15d
    mov rax, 0x5b439354ed27d3c1
    mov rbx, 0x80
    mov rcx, 0x7fffffff
    mov rdx, 0xca31e9d9ef6e817e
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 20
    popfq
    movbe rax, QWORD ptr cell[rip+8]
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x7fffffff
    mov rbx, 0x123456789abcdef
    mov rcx, 0xfedcba9876543210
    mov rdx, 0xfedcba9876543210
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 69
    popfq
    movbe rax, QWORD ptr cell[rip+8]
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x53662d514ec61f0a
    mov rbx, 0x0
    mov rcx, 0xc8edc319cd327e7c
    mov rdx, 0x7fffffff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 193
    popfq
    movbe rax, QWORD ptr cell[rip+8]
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x964ae7d8f0bcb76e
    mov rbx, 0x7fffffffffffffff
    mov rcx, 0x80
    mov rdx, 0xfedcba9876543210
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 85
    popfq
    movbe rax, QWORD ptr cell[rip+8]
    pushfq
    pop r14
    and r14d, 2261
    call mix
    call show
# movbe 8 store
    xor r15d, r15d
    mov rax, 0x36ca1a4e644b150e
    mov rbx, 0x100000000
    mov rcx, 0x80000000
    mov rdx, 0x7dda4dd133693043
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2180
    popfq
    movbe QWORD ptr cell[rip+8], rbx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x100000000
    mov rbx, 0x8be0f61e6e753ac8
    mov rcx, 0x88b77902240f9d64
    mov rdx, 0x8000000000000000
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 84
    popfq
    movbe QWORD ptr cell[rip+8], rbx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x9129b90c9d8b958c
    mov rbx, 0x1
    mov rcx, 0x7fffffffffffffff
    mov rdx, 0xffffffff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2049
    popfq
    movbe QWORD ptr cell[rip+8], rbx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x100000000
    mov rbx, 0x100000000
    mov rcx, 0x80000000
    mov rdx, 0x7fffffffffffffff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2069
    popfq
    movbe QWORD ptr cell[rip+8], rbx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    call show
# movnti 8
    xor r15d, r15d
    mov rax, 0xffffffff
    mov rbx, 0x21d20612fcfe23e6
    mov rcx, 0x7fffffffffffffff
    mov rdx, 0x24f9dc8ccf99d072
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2192
    popfq
    movnti QWORD ptr cell[rip+8], rbx
    movdiri QWORD ptr cell[rip], rdx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xffffffffffffffff
    mov rbx, 0x9f23cbbf620f7bd
    mov rcx, 0xd200b413465ebe16
    mov rdx, 0x26ce9f2556b6adee
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2241
    popfq
    movnti QWORD ptr cell[rip+8], rbx
    movdiri QWORD ptr cell[rip], rdx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x0
    mov rbx, 0xf429336cc0acc59b
    mov rcx, 0xff
    mov rdx, 0x7fffffffffffffff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2261
    popfq
    movnti QWORD ptr cell[rip+8], rbx
    movdiri QWORD ptr cell[rip], rdx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xffffffff
    mov rbx, 0x70b7c9a4e225566f
    mov rcx, 0x0
    mov rdx, 0x7f
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 4
    popfq
    movnti QWORD ptr cell[rip+8], rbx
    movdiri QWORD ptr cell[rip], rdx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    call show
# cmpxchg8b
    xor r15d, r15d
    mov rax, 0xffffffffffffffff
    mov rbx, 0x7fffffff
    mov rcx, 0x8000000000000000
    mov rdx, 0x1
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2257
    popfq
    lock cmpxchg8b [r12]
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x7f
    mov rbx, 0x7fffffffffffffff
    mov rcx, 0x58f77f4281f13bd4
    mov rdx, 0x3576824dc06f150d
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 145
    popfq
    mov eax, DWORD ptr cell[rip]
    mov edx, DWORD ptr cell[rip+4]
    lock cmpxchg8b [r12]
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x4226235633812167
    mov rbx, 0xffffffff
    mov rcx, 0xbbf660c8f00dc3b0
    mov rdx, 0x71de297f0fed8dc6
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2260
    popfq
    lock cmpxchg8b [r12]
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xffffffff
    mov rbx, 0xe33768aae32190be
    mov rcx, 0x926d5c823ec7a323
    mov rdx, 0x123456789abcdef
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2049
    popfq
    mov eax, DWORD ptr cell[rip]
    mov edx, DWORD ptr cell[rip+4]
    lock cmpxchg8b [r12]
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xfedcba9876543210
    mov rbx, 0xf4b240cb80e20f0e
    mov rcx, 0x39c062b9386122be
    mov rdx, 0x96d1cc3df4596410
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2240
    popfq
    lock cmpxchg8b [r12]
    pushfq
    pop r14
    and r14d, 2261
    call mix
    call show
# cmpxchg16b
    xor r15d, r15d
    mov rax, 0xffffffff
    mov rbx, 0x80000000
    mov rcx, 0xecbb3b1b89a91b98
    mov rdx, 0x8000
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 193
    popfq
    lock cmpxchg16b [r12]
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x98057435fe5e3e18
    mov rbx, 0xcdee85b67dfe5bb0
    mov rcx, 0x7fffffff
    mov rdx, 0x4e1d0b757d04b517
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2180
    popfq
    mov rax, QWORD ptr cell[rip]
    mov rdx, QWORD ptr cell[rip+8]
    lock cmpxchg16b [r12]
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x2404125c83cdc60
    mov rbx, 0x3bf38338b80166e0
    mov rcx, 0xfedcba9876543210
    mov rdx, 0x346d2e8edbba7d72
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 209
    popfq
    lock cmpxchg16b [r12]
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xd0a428723264d507
    mov rbx, 0x8000
    mov rcx, 0x0
    mov rdx, 0x7f
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2049
    popfq
    mov rax, QWORD ptr cell[rip]
    mov rdx, QWORD ptr cell[rip+8]
    lock cmpxchg16b [r12]
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xb2ead4f35ad7bda0
    mov rbx, 0x8000
    mov rcx, 0x80000000
    mov rdx, 0xe87ae383c85ab1f9
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2181
    popfq
    lock cmpxchg16b [r12]
    pushfq
    pop r14
    and r14d, 2261
    call mix
    call show
# stc
    xor r15d, r15d
    mov rax, 0x0
    mov rbx, 0x80000000
    mov rcx, 0x80
    mov rdx, 0xf51544462470e859
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2180
    popfq
    stc
    adc rax, rbx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xb07fcba0368c4003
    mov rbx, 0xa28c1d0822728123
    mov rcx, 0x6475b05c35c4afc3
    mov rdx, 0x123456789abcdef
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 4
    popfq
    stc
    adc rax, rbx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x9af934d9a48846e1
    mov rbx, 0x7fffffff
    mov rcx, 0xffffffff
    mov rdx, 0x7f
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 128
    popfq
    stc
    adc rax, rbx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x8c09b5dcf4bb826a
    mov rbx, 0x5416e5594b16e835
    mov rcx, 0x255d6afc1dcd9afe
    mov rdx, 0x8000000000000000
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2128
    popfq
    stc
    adc rax, rbx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x121d6b873726d2df
    mov rbx, 0x7fff
    mov rcx, 0x8000
    mov rdx, 0x1fe1e15fc1e34b32
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 5
    popfq
    stc
    adc rax, rbx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    call show
# clc
    xor r15d, r15d
    mov rax, 0x1
    mov rbx, 0x7fffffff
    mov rcx, 0x7f
    mov rdx, 0x5555aaaa3333cccc
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 4
    popfq
    clc
    sbb rax, rbx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x1e1a8fda5e68bb5
    mov rbx, 0x8000000000000000
    mov rcx, 0xba591a6ad832d5b8
    mov rdx, 0xffffffffffffffff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 208
    popfq
    clc
    sbb rax, rbx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x1e330ecd5b1930f0
    mov rbx, 0x8000000000000000
    mov rcx, 0xffffffffffffffff
    mov rdx, 0xdc6db33a9f204baf
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 129
    popfq
    clc
    sbb rax, rbx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x100000000
    mov rbx, 0xffffffffffffffff
    mov rcx, 0x428825bcb04f272f
    mov rdx, 0xffffffff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2192
    popfq
    clc
    sbb rax, rbx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x7fffffff
    mov rbx, 0x638a275cce9900f4
    mov rcx, 0x1
    mov rdx, 0x5555aaaa3333cccc
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 84
    popfq
    clc
    sbb rax, rbx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    call show
# cmc
    xor r15d, r15d
    mov rax, 0xb2c77d5e98736515
    mov rbx, 0x67ab2bb0fa6cc5a7
    mov rcx, 0x4684bc64b0af952f
    mov rdx, 0x5555aaaa3333cccc
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 132
    popfq
    cmc
    adc rax, rbx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xe398909e591ff480
    mov rbx, 0xb466ec94323ab8c2
    mov rcx, 0xfedcba9876543210
    mov rdx, 0x1
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 69
    popfq
    cmc
    adc rax, rbx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x7fffffffffffffff
    mov rbx, 0x965a6289ce5cbb2d
    mov rcx, 0x1c8aea34321c02f6
    mov rdx, 0xff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 192
    popfq
    cmc
    adc rax, rbx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x5118ac7b523d8aea
    mov rbx, 0xe8a9115877a8e5d3
    mov rcx, 0x80000000
    mov rdx, 0x1
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2196
    popfq
    cmc
    adc rax, rbx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x5555aaaa3333cccc
    mov rbx, 0xd2914c7ab4f61a49
    mov rcx, 0xffffffffffffffff
    mov rdx, 0x1
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2128
    popfq
    cmc
    adc rax, rbx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    call show
# cmc after sub
    xor r15d, r15d
    mov rax, 0xa2f3688332020bb4
    mov rbx, 0xbf2957a6134732c3
    mov rcx, 0xbb880e12b741a1e0
    mov rdx, 0x100000000
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2193
    popfq
    sub rax, rbx
    cmc
    sbb rbx, rcx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x381210b5ddf11f65
    mov rbx, 0xfedcba9876543210
    mov rcx, 0x7fff
    mov rdx, 0xfedcba9876543210
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2196
    popfq
    sub rax, rbx
    cmc
    sbb rbx, rcx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x5555aaaa3333cccc
    mov rbx, 0x769e7644bb61da76
    mov rcx, 0x8000000000000000
    mov rdx, 0x1c6c6531ebb296ca
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 16
    popfq
    sub rax, rbx
    cmc
    sbb rbx, rcx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xfedcba9876543210
    mov rbx, 0x70442bc367949852
    mov rcx, 0x80000000
    mov rdx, 0x94e27760307960cc
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 193
    popfq
    sub rax, rbx
    cmc
    sbb rbx, rcx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x80000000
    mov rbx, 0xffffffffffffffff
    mov rcx, 0x62b62a2f7576026e
    mov rdx, 0xf7a0999e36f905a9
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2180
    popfq
    sub rax, rbx
    cmc
    sbb rbx, rcx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    call show
# stc keeps
    xor r15d, r15d
    mov rax, 0xd571de3b115a7fb4
    mov rbx, 0x8189a7b4ae9366d2
    mov rcx, 0xb92652320f476113
    mov rdx, 0x80
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 85
    popfq
    add rax, rbx
    stc
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x6e01c4d74adda664
    mov rbx, 0x7fffffff
    mov rcx, 0xfedcba9876543210
    mov rdx, 0x237afa1b10879748
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 148
    popfq
    add rax, rbx
    stc
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x100000000
    mov rbx, 0x7f
    mov rcx, 0xbb7ae27b9f6e1ad5
    mov rdx, 0x0
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2116
    popfq
    add rax, rbx
    stc
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x7fffffff
    mov rbx, 0x41478591dd90be8b
    mov rcx, 0x73d84828b8c1891d
    mov rdx, 0xfedcba9876543210
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 209
    popfq
    add rax, rbx
    stc
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xffffffff
    mov rbx, 0x123456789abcdef
    mov rcx, 0x0
    mov rdx, 0x78994ec591f91ad8
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 197
    popfq
    add rax, rbx
    stc
    pushfq
    pop r14
    and r14d, 2261
    call mix
    call show
# lahf
    xor r15d, r15d
    mov rax, 0x7fffffff
    mov rbx, 0x7fffffff
    mov rcx, 0xfc35915c29baf36
    mov rdx, 0x8000
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 17
    popfq
    lahf
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x8000
    mov rbx, 0x6ab9f40e0a20529e
    mov rcx, 0xc5f66a6be4379102
    mov rdx, 0x100000000
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 212
    popfq
    lahf
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xdf97f00cbcf81b12
    mov rbx, 0x8000000000000000
    mov rcx, 0x5555aaaa3333cccc
    mov rdx, 0x80
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 17
    popfq
    lahf
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x80000000
    mov rbx, 0x958b5416a991d3b4
    mov rcx, 0x2cbc0bfd68529790
    mov rdx, 0x100000000
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2133
    popfq
    lahf
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x8000000000000000
    mov rbx, 0x0
    mov rcx, 0xf8d989292209e1f5
    mov rdx, 0x8000
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2117
    popfq
    lahf
    pushfq
    pop r14
    and r14d, 2261
    call mix
    call show
# sahf
    xor r15d, r15d
    mov rax, 0x7fff
    mov rbx, 0x123456789abcdef
    mov rcx, 0x80
    mov rdx, 0x21da11f88dfacf6b
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2241
    popfq
    sahf
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x1
    mov rbx, 0xff
    mov rcx, 0x11dbeb89dbcfd493
    mov rdx, 0x4cb4faa22bfb4032
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2244
    popfq
    sahf
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xbd7b9f9ae018aba3
    mov rbx, 0x80000000
    mov rcx, 0xffffffffffffffff
    mov rdx, 0x7fffffffffffffff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2133
    popfq
    sahf
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xdcba69b256f097a5
    mov rbx, 0x2ae9792032bf661e
    mov rcx, 0x80000000
    mov rdx, 0x30dcc47db4ef0e65
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2112
    popfq
    sahf
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x1
    mov rbx, 0x80000000
    mov rcx, 0x7fffffffffffffff
    mov rdx, 0x1e3ae1944f76bd20
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 4
    popfq
    sahf
    pushfq
    pop r14
    and r14d, 2261
    call mix
    call show
# af add al, bl
    xor r15d, r15d
    mov rax, 0x80
    mov rbx, 0xf1ddf0a48bb05d1f
    mov rcx, 0x5555aaaa3333cccc
    mov rdx, 0xffffffffffffffff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2256
    popfq
    add al, bl
    lahf
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x8ded900dd4940e10
    mov rbx, 0x868fb7d3cddc25a1
    mov rcx, 0x8000
    mov rdx, 0x8325e849be8aa372
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2053
    popfq
    add al, bl
    lahf
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x7fffffff
    mov rbx, 0x123456789abcdef
    mov rcx, 0x5b351ca09f575c90
    mov rdx, 0xb60e82f450df3d72
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 209
    popfq
    add al, bl
    lahf
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x7fff
    mov rbx, 0x80000000
    mov rcx, 0x7fff
    mov rdx, 0x8000
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2193
    popfq
    add al, bl
    lahf
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x1
    mov rbx, 0xb09d2887d92f8866
    mov rcx, 0xfedcba9876543210
    mov rdx, 0x8000000000000000
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 197
    popfq
    add al, bl
    lahf
    pushfq
    pop r14
    and r14d, 2261
    call mix
    call show
# af sub ax, bx
    xor r15d, r15d
    mov rax, 0x9f9682d9533a504a
    mov rbx, 0x1
    mov rcx, 0x7f
    mov rdx, 0x1
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 192
    popfq
    sub ax, bx
    lahf
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x123456789abcdef
    mov rbx, 0xff
    mov rcx, 0x26020260393d1c6b
    mov rdx, 0x80000000
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2245
    popfq
    sub ax, bx
    lahf
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x5555aaaa3333cccc
    mov rbx, 0x1
    mov rcx, 0xffffffffffffffff
    mov rdx, 0xf647b95a0426f458
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2053
    popfq
    sub ax, bx
    lahf
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x100000000
    mov rbx, 0x8000000000000000
    mov rcx, 0x27b5b9c7905ab0c2
    mov rdx, 0x411ab6c649eca81d
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 149
    popfq
    sub ax, bx
    lahf
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x5555aaaa3333cccc
    mov rbx, 0x0
    mov rcx, 0xf4199e3d2d5debde
    mov rdx, 0x8000000000000000
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 84
    popfq
    sub ax, bx
    lahf
    pushfq
    pop r14
    and r14d, 2261
    call mix
    call show
# af cmp eax, ebx
    xor r15d, r15d
    mov rax, 0x100000000
    mov rbx, 0x8000
    mov rcx, 0xb60fef7cf1ec44cb
    mov rdx, 0x8faf7a7d14cbb528
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 16
    popfq
    cmp eax, ebx
    lahf
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x1
    mov rbx, 0xeda7f156a79a1bfe
    mov rcx, 0x794923b82c3b7b7a
    mov rdx, 0x123456789abcdef
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 68
    popfq
    cmp eax, ebx
    lahf
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x8000
    mov rbx, 0x80000000
    mov rcx, 0x7fff
    mov rdx, 0x4fe5874d7b393060
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 148
    popfq
    cmp eax, ebx
    lahf
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xecaecf9c969f041c
    mov rbx, 0x7f
    mov rcx, 0xcfd289d8c8887dad
    mov rdx, 0x17cd5617fa20e72b
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 64
    popfq
    cmp eax, ebx
    lahf
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xc30ef289d36d2b60
    mov rbx, 0x80
    mov rcx, 0xffffffff
    mov rdx, 0x123456789abcdef
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2177
    popfq
    cmp eax, ebx
    lahf
    pushfq
    pop r14
    and r14d, 2261
    call mix
    call show
# af adc rax, rbx
    xor r15d, r15d
    mov rax, 0xd3ed04a5721494b2
    mov rbx, 0x923333ecc049491e
    mov rcx, 0x37c95c4c307174ad
    mov rdx, 0x1cdad382ec6b15fd
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2192
    popfq
    adc rax, rbx
    lahf
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x7fffffffffffffff
    mov rbx, 0xfe48b7878dfeec8e
    mov rcx, 0x8000
    mov rdx, 0xffffffff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2117
    popfq
    adc rax, rbx
    lahf
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xff
    mov rbx, 0x918f12cd02c0cae5
    mov rcx, 0xa4e1bf3fc0b12869
    mov rdx, 0xf2cd5464f160c446
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2117
    popfq
    adc rax, rbx
    lahf
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x5292401a94217e60
    mov rbx, 0x100000000
    mov rcx, 0x7a9161e8f9cd7599
    mov rdx, 0x7fff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2112
    popfq
    adc rax, rbx
    lahf
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x5555aaaa3333cccc
    mov rbx, 0x6532d6e90535d9ae
    mov rcx, 0x80
    mov rdx, 0xffffffffffffffff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2241
    popfq
    adc rax, rbx
    lahf
    pushfq
    pop r14
    and r14d, 2261
    call mix
    call show
# af sbb al, cl
    xor r15d, r15d
    mov rax, 0x0
    mov rbx, 0x8000000000000000
    mov rcx, 0x8000
    mov rdx, 0x0
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2261
    popfq
    sbb al, cl
    lahf
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x7fffffff
    mov rbx, 0xf00dacd01c0e0a42
    mov rcx, 0x7fffffffffffffff
    mov rdx, 0x7fffffffffffffff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2069
    popfq
    sbb al, cl
    lahf
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x7fffffff
    mov rbx, 0x1b62cd7088b46bc3
    mov rcx, 0xa124a99de4a7b95c
    mov rdx, 0x7fffffffffffffff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2197
    popfq
    sbb al, cl
    lahf
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x123456789abcdef
    mov rbx, 0xfedcba9876543210
    mov rcx, 0x0
    mov rdx, 0x7fffffff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 149
    popfq
    sbb al, cl
    lahf
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x7fff
    mov rbx, 0x325125d7bdbd341
    mov rcx, 0x80
    mov rdx, 0x7fff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 193
    popfq
    sbb al, cl
    lahf
    pushfq
    pop r14
    and r14d, 2261
    call mix
    call show
# af inc al
    xor r15d, r15d
    mov rax, 0xa3e2f803794ec6d2
    mov rbx, 0xb2e0e5116ff799c2
    mov rcx, 0x263fbaea2fbabfd0
    mov rdx, 0x4b35f5498227dc40
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2192
    popfq
    inc al
    lahf
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x8519a5f7f8363f8
    mov rbx, 0xffffffffffffffff
    mov rcx, 0x19614336673b3234
    mov rdx, 0x100000000
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2241
    popfq
    inc al
    lahf
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x19939f3eba6f7991
    mov rbx, 0x71bc85cbe11fdd9a
    mov rcx, 0x8000000000000000
    mov rdx, 0x7fffffffffffffff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2197
    popfq
    inc al
    lahf
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xebca366a381309bb
    mov rbx, 0x7fffffff
    mov rcx, 0x0
    mov rdx, 0xfedcba9876543210
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2132
    popfq
    inc al
    lahf
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xfedcba9876543210
    mov rbx, 0xd7fafe06d31e32bd
    mov rcx, 0x7fffffff
    mov rdx, 0x5555aaaa3333cccc
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 0
    popfq
    inc al
    lahf
    pushfq
    pop r14
    and r14d, 2261
    call mix
    call show
# af dec bl
    xor r15d, r15d
    mov rax, 0xffffffff
    mov rbx, 0x5555aaaa3333cccc
    mov rcx, 0xfc5dcbb32c97f339
    mov rdx, 0xffffffff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2048
    popfq
    dec bl
    lahf
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x61af8dd580206ec1
    mov rbx, 0xb3150946e981cf10
    mov rcx, 0xdef57829cd4b11ff
    mov rdx, 0x9c69b159059b665a
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 145
    popfq
    dec bl
    lahf
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xff
    mov rbx, 0x100000000
    mov rcx, 0xffffffffffffffff
    mov rdx, 0x80
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2245
    popfq
    dec bl
    lahf
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xf70a831c29c6c9ca
    mov rbx, 0xffffffffffffffff
    mov rcx, 0x5a014407fbb0beb3
    mov rdx, 0x80
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 128
    popfq
    dec bl
    lahf
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x7d64ec043f96a36
    mov rbx, 0x80
    mov rcx, 0xd7dc5f06799c4383
    mov rdx, 0x5555aaaa3333cccc
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 85
    popfq
    dec bl
    lahf
    pushfq
    pop r14
    and r14d, 2261
    call mix
    call show
# af neg cx
    xor r15d, r15d
    mov rax, 0xe66f58fdcbe64f3f
    mov rbx, 0x5555aaaa3333cccc
    mov rcx, 0x8000000000000000
    mov rdx, 0x5a0922a5fb383366
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2049
    popfq
    neg cx
    lahf
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xffffffffffffffff
    mov rbx, 0xffffffff
    mov rcx, 0x7fffffff
    mov rdx, 0x8945b703a4641359
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2117
    popfq
    neg cx
    lahf
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xe6da7063bb6866b1
    mov rbx, 0xaa6f2ba18bf70cd4
    mov rcx, 0x0
    mov rdx, 0xb05372051d241b3b
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 64
    popfq
    neg cx
    lahf
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x123456789abcdef
    mov rbx, 0x45caea762df1534
    mov rcx, 0xb5771369cdd463b8
    mov rdx, 0xec112ad63c144ff1
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2177
    popfq
    neg cx
    lahf
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x1
    mov rbx, 0x7fff
    mov rcx, 0x1
    mov rdx, 0x15196034c87ff2a9
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 149
    popfq
    neg cx
    lahf
    pushfq
    pop r14
    and r14d, 2261
    call mix
    call show
# af cmp rax, rcx
    xor r15d, r15d
    mov rax, 0xad17a5a70c5758b
    mov rbx, 0x7fffffff
    mov rcx, 0xf5325b95ac16fe5e
    mov rdx, 0x1f0a65f3c0033923
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 20
    popfq
    cmp rax, rcx
    lahf
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x71873c0b91ead603
    mov rbx, 0x7fff
    mov rcx, 0xf38904589ab47858
    mov rdx, 0xf25159327525e18
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2240
    popfq
    cmp rax, rcx
    lahf
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x80
    mov rbx, 0x83cfaa8e1c2693a4
    mov rcx, 0x7fff
    mov rdx, 0x7fffffff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2116
    popfq
    cmp rax, rcx
    lahf
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x6af4adc78195bad3
    mov rbx, 0x7fffffff
    mov rcx, 0x0
    mov rdx, 0x9f5d6e502412757d
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 68
    popfq
    cmp rax, rcx
    lahf
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x41f3816c5d43ed65
    mov rbx, 0x88a4c126a4d8838b
    mov rcx, 0xffffffffffffffff
    mov rdx, 0x80000000
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 149
    popfq
    cmp rax, rcx
    lahf
    pushfq
    pop r14
    and r14d, 2261
    call mix
    call show
# kept rol rax, 3
    xor r15d, r15d
    mov rax, 0x8000
    mov rbx, 0x28cae2bc0b537fe2
    mov rcx, 0x8000000000000000
    mov rdx, 0x6c1208bd9a360e10
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 128
    popfq
    rol rax, 3
    lahf
    movzx eax, ah

    pushfq
    pop r14
    and r14d, 1
    call mix
    mov rax, 0x7fffffff
    mov rbx, 0x100000000
    mov rcx, 0x65bd0315dd22ce85
    mov rdx, 0x123456789abcdef
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2260
    popfq
    rol rax, 3
    lahf
    movzx eax, ah

    pushfq
    pop r14
    and r14d, 1
    call mix
    mov rax, 0xf3ca41d4066ace08
    mov rbx, 0x7fffffff
    mov rcx, 0x8000
    mov rdx, 0x0
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 80
    popfq
    rol rax, 3
    lahf
    movzx eax, ah

    pushfq
    pop r14
    and r14d, 1
    call mix
    mov rax, 0x7fffffffffffffff
    mov rbx, 0x263d524846b35f38
    mov rcx, 0x657fad5a96137ee0
    mov rdx, 0x80000000
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2065
    popfq
    rol rax, 3
    lahf
    movzx eax, ah

    pushfq
    pop r14
    and r14d, 1
    call mix
    mov rax, 0x0
    mov rbx, 0x7f
    mov rcx, 0x526a3f9248af8349
    mov rdx, 0x123456789abcdef
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 20
    popfq
    rol rax, 3
    lahf
    movzx eax, ah

    pushfq
    pop r14
    and r14d, 1
    call mix
    call show
# kept ror al, cl
    xor r15d, r15d
    mov rax, 0x7fffffffffffffff
    mov rbx, 0x8000000000000000
    mov rcx, 0x7f
    mov rdx, 0xdf5fdeb3ed2999cb
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2181
    popfq
    ror al, cl
    lahf
    movzx eax, ah

    pushfq
    pop r14
    and r14d, 1
    call mix
    mov rax, 0xaf6341e7e04793db
    mov rbx, 0x5555aaaa3333cccc
    mov rcx, 0x7fffffff
    mov rdx, 0x3c87f6781e8ee7c0
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2132
    popfq
    ror al, cl
    lahf
    movzx eax, ah

    pushfq
    pop r14
    and r14d, 1
    call mix
    mov rax, 0x92661e36a0922f8d
    mov rbx, 0xff
    mov rcx, 0x7fff
    mov rdx, 0xfedcba9876543210
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 80
    popfq
    ror al, cl
    lahf
    movzx eax, ah

    pushfq
    pop r14
    and r14d, 1
    call mix
    mov rax, 0x7fffffffffffffff
    mov rbx, 0x7fffffffffffffff
    mov rcx, 0x8000000000000000
    mov rdx, 0x80000000
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2193
    popfq
    ror al, cl
    lahf
    movzx eax, ah

    pushfq
    pop r14
    and r14d, 1
    call mix
    mov rax, 0x8000
    mov rbx, 0xb543bb98f9d9ff3b
    mov rcx, 0x0
    mov rdx, 0x8000
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 4
    popfq
    ror al, cl
    lahf
    movzx eax, ah

    pushfq
    pop r14
    and r14d, 1
    call mix
    call show
# kept shl eax, 5
    xor r15d, r15d
    mov rax, 0x100000000
    mov rbx, 0x123456789abcdef
    mov rcx, 0xbcb2e130953d5bb6
    mov rdx, 0x80
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 145
    popfq
    shl eax, 5
    lahf
    movzx eax, ah

    pushfq
    pop r14
    and r14d, 1
    call mix
    mov rax, 0x4305488a28f987c4
    mov rbx, 0x7d54ccc893e4d63
    mov rcx, 0x8000000000000000
    mov rdx, 0x0
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 192
    popfq
    shl eax, 5
    lahf
    movzx eax, ah

    pushfq
    pop r14
    and r14d, 1
    call mix
    mov rax, 0x7fff
    mov rbx, 0x1cec5267e459698c
    mov rcx, 0x9f08bb76a476ecc0
    mov rdx, 0x100000000
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2177
    popfq
    shl eax, 5
    lahf
    movzx eax, ah

    pushfq
    pop r14
    and r14d, 1
    call mix
    mov rax, 0x50fd698aebcf4151
    mov rbx, 0x7946c962f23b96bd
    mov rcx, 0x7fffffffffffffff
    mov rdx, 0x7f
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 68
    popfq
    shl eax, 5
    lahf
    movzx eax, ah

    pushfq
    pop r14
    and r14d, 1
    call mix
    mov rax, 0x8000000000000000
    mov rbx, 0x8000000000000000
    mov rcx, 0x666068716a682732
    mov rdx, 0x7fff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 192
    popfq
    shl eax, 5
    lahf
    movzx eax, ah

    pushfq
    pop r14
    and r14d, 1
    call mix
    call show
# kept imul eax, ebx
    xor r15d, r15d
    mov rax, 0xaa6f029c5dc7eb8d
    mov rbx, 0x0
    mov rcx, 0x7fffffff
    mov rdx, 0x8000
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2052
    popfq
    imul eax, ebx
    lahf
    movzx eax, ah
    and eax, 1
    pushfq
    pop r14
    and r14d, 1
    call mix
    mov rax, 0x7fff
    mov rbx, 0x146a7420965a456d
    mov rcx, 0x8000
    mov rdx, 0x1
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2180
    popfq
    imul eax, ebx
    lahf
    movzx eax, ah
    and eax, 1
    pushfq
    pop r14
    and r14d, 1
    call mix
    mov rax, 0x0
    mov rbx, 0x1
    mov rcx, 0x7fffffff
    mov rdx, 0x123456789abcdef
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 132
    popfq
    imul eax, ebx
    lahf
    movzx eax, ah
    and eax, 1
    pushfq
    pop r14
    and r14d, 1
    call mix
    mov rax, 0x4c20668a7362c9f0
    mov rbx, 0xf44bf0fc6a010b2a
    mov rcx, 0xff
    mov rdx, 0x2d3dc8e9b3b41d13
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 144
    popfq
    imul eax, ebx
    lahf
    movzx eax, ah
    and eax, 1
    pushfq
    pop r14
    and r14d, 1
    call mix
    mov rax, 0xff
    mov rbx, 0x7fffffffffffffff
    mov rcx, 0x3568bdb17feb5913
    mov rdx, 0x100000000
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 85
    popfq
    imul eax, ebx
    lahf
    movzx eax, ah
    and eax, 1
    pushfq
    pop r14
    and r14d, 1
    call mix
    call show
# kept and eax, ebx
    xor r15d, r15d
    mov rax, 0xfedcba9876543210
    mov rbx, 0x1bf305cfd2609e01
    mov rcx, 0xffffffff
    mov rdx, 0xfedcba9876543210
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 16
    popfq
    and eax, ebx
    lahf
    movzx eax, ah

    pushfq
    pop r14
    and r14d, 197
    call mix
    mov rax, 0x7fffffff
    mov rbx, 0x3c2faa50577b9b4a
    mov rcx, 0x80000000
    mov rdx, 0x0
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 80
    popfq
    and eax, ebx
    lahf
    movzx eax, ah

    pushfq
    pop r14
    and r14d, 197
    call mix
    mov rax, 0x100000000
    mov rbx, 0xc05c7de409e8ac2
    mov rcx, 0x100000000
    mov rdx, 0x49c48d8cd8b1a7c9
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2048
    popfq
    and eax, ebx
    lahf
    movzx eax, ah

    pushfq
    pop r14
    and r14d, 197
    call mix
    mov rax, 0x9f36d04d6554fdb
    mov rbx, 0x51bb532c88e64c25
    mov rcx, 0x8dcf755bbc5134b5
    mov rdx, 0xff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2260
    popfq
    and eax, ebx
    lahf
    movzx eax, ah

    pushfq
    pop r14
    and r14d, 197
    call mix
    mov rax, 0x5555aaaa3333cccc
    mov rbx, 0x8000
    mov rcx, 0x100000000
    mov rdx, 0x7fff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2193
    popfq
    and eax, ebx
    lahf
    movzx eax, ah

    pushfq
    pop r14
    and r14d, 197
    call mix
    call show
# kept bts eax, 5
    xor r15d, r15d
    mov rax, 0x0
    mov rbx, 0x9d84498a7915ef5c
    mov rcx, 0x8000
    mov rdx, 0x10fb4ae0e87ad3cc
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2197
    popfq
    bts eax, 5
    lahf
    movzx eax, ah

    pushfq
    pop r14
    and r14d, 1
    call mix
    mov rax, 0x5325a6490e16695
    mov rbx, 0x80000000
    mov rcx, 0x7fffffffffffffff
    mov rdx, 0x8000
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2113
    popfq
    bts eax, 5
    lahf
    movzx eax, ah

    pushfq
    pop r14
    and r14d, 1
    call mix
    mov rax, 0xffffffff
    mov rbx, 0x7f
    mov rcx, 0x7fffffffffffffff
    mov rdx, 0x0
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2257
    popfq
    bts eax, 5
    lahf
    movzx eax, ah

    pushfq
    pop r14
    and r14d, 1
    call mix
    mov rax, 0x0
    mov rbx, 0x3babbcb2204b707b
    mov rcx, 0x100000000
    mov rdx, 0xfedcba9876543210
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 4
    popfq
    bts eax, 5
    lahf
    movzx eax, ah

    pushfq
    pop r14
    and r14d, 1
    call mix
    mov rax, 0x2299e801ef2645cf
    mov rbx, 0xfedcba9876543210
    mov rcx, 0x7f
    mov rdx, 0x0
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 16
    popfq
    bts eax, 5
    lahf
    movzx eax, ah

    pushfq
    pop r14
    and r14d, 1
    call mix
    call show
# xlat
    xor r15d, r15d
    mov rax, 0xffffffffffffffff
    mov rbx, 0x4b874157e21a9bcf
    mov rcx, 0x9014a9af7534cdd4
    mov rdx, 0xb070ec20f241ecc7
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 21
    popfq
    lea rbx, table[rip]
    xlatb
    xor ebx, ebx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x6f459e72aaaf630
    mov rbx, 0x6caecf74a467a07c
    mov rcx, 0xe8238fea58a43b18
    mov rdx, 0x8000
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2069
    popfq
    lea rbx, table[rip]
    xlatb
    xor ebx, ebx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x7f
    mov rbx, 0x80000000
    mov rcx, 0x8000000000000000
    mov rdx, 0x9cb0acfd7091178e
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 84
    popfq
    lea rbx, table[rip]
    xlatb
    xor ebx, ebx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x386db1381ce8be7e
    mov rbx, 0x7f
    mov rcx, 0xa6c87df2c36be434
    mov rdx, 0xdd87e28049380743
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 149
    popfq
    lea rbx, table[rip]
    xlatb
    xor ebx, ebx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x80000000
    mov rbx, 0xee54a2fb23b76692
    mov rcx, 0x55fa5b5389e92693
    mov rdx, 0x123456789abcdef
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2049
    popfq
    lea rbx, table[rip]
    xlatb
    xor ebx, ebx
    pushfq
    pop r14
    and r14d, 2261
    call mix
    call show
# loops
    xor r15d, r15d
    mov rax, 0x80
    mov rbx, 0x8000
    mov rcx, 0xffffffffffffffff
    mov rdx, 0x100000000
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 5
    popfq
    mov ecx, 1
2:  add rax, rcx
    loop 2b
    mov ecx, 9
3:  inc bl
    test bl, 7
    loopne 3b
    mov rdx, rcx
    mov ecx, 9
4:  add bl, 32
    test bl, 0
    loope 4b
    jrcxz 5f
    add rdx, 100
5:  jecxz 6f
    add rdx, 1000
6:
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x7fffffffffffffff
    mov rbx, 0x7fff
    mov rcx, 0x3bb4e19ea0e251b7
    mov rdx, 0x80
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 132
    popfq
    mov ecx, 2
2:  add rax, rcx
    loop 2b
    mov ecx, 9
3:  inc bl
    test bl, 7
    loopne 3b
    mov rdx, rcx
    mov ecx, 9
4:  add bl, 32
    test bl, 0
    loope 4b
    jrcxz 5f
    add rdx, 100
5:  jecxz 6f
    add rdx, 1000
6:
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xa22858409ce06226
    mov rbx, 0x7fff
    mov rcx, 0xce24a40a6d114e2b
    mov rdx, 0x19eb75293cd3202f
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 128
    popfq
    mov ecx, 3
2:  add rax, rcx
    loop 2b
    mov ecx, 9
3:  inc bl
    test bl, 7
    loopne 3b
    mov rdx, rcx
    mov ecx, 9
4:  add bl, 32
    test bl, 0
    loope 4b
    jrcxz 5f
    add rdx, 100
5:  jecxz 6f
    add rdx, 1000
6:
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x0
    mov rbx, 0x8000000000000000
    mov rcx, 0xfedcba9876543210
    mov rdx, 0x7fffffffffffffff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2176
    popfq
    mov ecx, 4
2:  add rax, rcx
    loop 2b
    mov ecx, 9
3:  inc bl
    test bl, 7
    loopne 3b
    mov rdx, rcx
    mov ecx, 9
4:  add bl, 32
    test bl, 0
    loope 4b
    jrcxz 5f
    add rdx, 100
5:  jecxz 6f
    add rdx, 1000
6:
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xca116597197d7b2f
    mov rbx, 0x7fffffffffffffff
    mov rcx, 0x8000000000000000
    mov rdx, 0x7fffffff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2069
    popfq
    mov ecx, 5
2:  add rax, rcx
    loop 2b
    mov ecx, 9
3:  inc bl
    test bl, 7
    loopne 3b
    mov rdx, rcx
    mov ecx, 9
4:  add bl, 32
    test bl, 0
    loope 4b
    jrcxz 5f
    add rdx, 100
5:  jecxz 6f
    add rdx, 1000
6:
    pushfq
    pop r14
    and r14d, 2261
    call mix
    call show
# enter
    xor r15d, r15d
    mov rax, 0xffffffff
    mov rbx, 0xff
    mov rcx, 0x6d778d8bd88e2b4f
    mov rdx, 0xadac9c66fbb38087
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2116
    popfq
    mov r13, rsp
    mov r11, rbp
    push 11
    push 22
    push 33
    lea rbp, [rsp+24]
    enter 0, 0
    mov rax, r13
    sub rax, rsp
    mov rbx, r13
    sub rbx, rbp
    mov rcx, [rbp-8]
    mov rdx, [rbp-16]
    cmp rcx, 100
    cmova rcx, rax
    cmp rdx, 100
    cmova rdx, rax
    leave
    mov rsp, r13
    mov rbp, r11
    pushfq
    pop r14
    and r14d, 0
    call mix
    mov rax, 0x192bcca90763fccb
    mov rbx, 0x679482dcd60f997a
    mov rcx, 0xfedcba9876543210
    mov rdx, 0xffffffffffffffff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2133
    popfq
    mov r13, rsp
    mov r11, rbp
    push 11
    push 22
    push 33
    lea rbp, [rsp+24]
    enter 16, 1
    mov rax, r13
    sub rax, rsp
    mov rbx, r13
    sub rbx, rbp
    mov rcx, [rbp-8]
    mov rdx, [rbp-16]
    cmp rcx, 100
    cmova rcx, rax
    cmp rdx, 100
    cmova rdx, rax
    leave
    mov rsp, r13
    mov rbp, r11
    pushfq
    pop r14
    and r14d, 0
    call mix
    mov rax, 0xded9f1f3e537c85b
    mov rbx, 0xffffffffffffffff
    mov rcx, 0x496a225d0a7e8097
    mov rdx, 0x9e9884547a7713b1
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2256
    popfq
    mov r13, rsp
    mov r11, rbp
    push 11
    push 22
    push 33
    lea rbp, [rsp+24]
    enter 32, 2
    mov rax, r13
    sub rax, rsp
    mov rbx, r13
    sub rbx, rbp
    mov rcx, [rbp-8]
    mov rdx, [rbp-16]
    cmp rcx, 100
    cmova rcx, rax
    cmp rdx, 100
    cmova rdx, rax
    leave
    mov rsp, r13
    mov rbp, r11
    pushfq
    pop r14
    and r14d, 0
    call mix
    mov rax, 0x123456789abcdef
    mov rbx, 0x123456789abcdef
    mov rcx, 0x7fffffffffffffff
    mov rdx, 0x4cd941f1354563ab
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2260
    popfq
    mov r13, rsp
    mov r11, rbp
    push 11
    push 22
    push 33
    lea rbp, [rsp+24]
    enter 48, 3
    mov rax, r13
    sub rax, rsp
    mov rbx, r13
    sub rbx, rbp
    mov rcx, [rbp-8]
    mov rdx, [rbp-16]
    cmp rcx, 100
    cmova rcx, rax
    cmp rdx, 100
    cmova rdx, rax
    leave
    mov rsp, r13
    mov rbp, r11
    pushfq
    pop r14
    and r14d, 0
    call mix
    mov rax, 0x798775b41021aa7f
    mov rbx, 0x1c0450e8250eb949
    mov rcx, 0x9a631d3a1bff871f
    mov rdx, 0xfedcba9876543210
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 69
    popfq
    mov r13, rsp
    mov r11, rbp
    push 11
    push 22
    push 33
    lea rbp, [rsp+24]
    enter 64, 0
    mov rax, r13
    sub rax, rsp
    mov rbx, r13
    sub rbx, rbp
    mov rcx, [rbp-8]
    mov rdx, [rbp-16]
    cmp rcx, 100
    cmova rcx, rax
    cmp rdx, 100
    cmova rdx, rax
    leave
    mov rsp, r13
    mov rbp, r11
    pushfq
    pop r14
    and r14d, 0
    call mix
    mov rax, 0x83f7a7a1c47e6bc7
    mov rbx, 0x80000000
    mov rcx, 0x0
    mov rdx, 0xffffffffffffffff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2244
    popfq
    mov r13, rsp
    mov r11, rbp
    push 11
    push 22
    push 33
    lea rbp, [rsp+24]
    enter 80, 1
    mov rax, r13
    sub rax, rsp
    mov rbx, r13
    sub rbx, rbp
    mov rcx, [rbp-8]
    mov rdx, [rbp-16]
    cmp rcx, 100
    cmova rcx, rax
    cmp rdx, 100
    cmova rdx, rax
    leave
    mov rsp, r13
    mov rbp, r11
    pushfq
    pop r14
    and r14d, 0
    call mix
    mov rax, 0x8676d5d88b9a3a79
    mov rbx, 0xa67d12ebf10cc048
    mov rcx, 0x100000000
    mov rdx, 0xfe88d5ca7d203367
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 0
    popfq
    mov r13, rsp
    mov r11, rbp
    push 11
    push 22
    push 33
    lea rbp, [rsp+24]
    enter 96, 2
    mov rax, r13
    sub rax, rsp
    mov rbx, r13
    sub rbx, rbp
    mov rcx, [rbp-8]
    mov rdx, [rbp-16]
    cmp rcx, 100
    cmova rcx, rax
    cmp rdx, 100
    cmova rdx, rax
    leave
    mov rsp, r13
    mov rbp, r11
    pushfq
    pop r14
    and r14d, 0
    call mix
    mov rax, 0xc2cf5a032b32f3f5
    mov rbx, 0x1
    mov rcx, 0x1
    mov rdx, 0x100000000
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 69
    popfq
    mov r13, rsp
    mov r11, rbp
    push 11
    push 22
    push 33
    lea rbp, [rsp+24]
    enter 112, 3
    mov rax, r13
    sub rax, rsp
    mov rbx, r13
    sub rbx, rbp
    mov rcx, [rbp-8]
    mov rdx, [rbp-16]
    cmp rcx, 100
    cmova rcx, rax
    cmp rdx, 100
    cmova rdx, rax
    leave
    mov rsp, r13
    mov rbp, r11
    pushfq
    pop r14
    and r14d, 0
    call mix
    mov rax, 0x9fb4b633cba40efe
    mov rbx, 0xedb442ed1cc3bcec
    mov rcx, 0x8567f88c15437a93
    mov rdx, 0xfedcba9876543210
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 69
    popfq
    mov r13, rsp
    mov r11, rbp
    push 11
    push 22
    push 33
    lea rbp, [rsp+24]
    enter 128, 0
    mov rax, r13
    sub rax, rsp
    mov rbx, r13
    sub rbx, rbp
    mov rcx, [rbp-8]
    mov rdx, [rbp-16]
    cmp rcx, 100
    cmova rcx, rax
    cmp rdx, 100
    cmova rdx, rax
    leave
    mov rsp, r13
    mov rbp, r11
    pushfq
    pop r14
    and r14d, 0
    call mix
    mov rax, 0x8cc65bd9fc84850a
    mov rbx, 0xffffffffffffffff
    mov rcx, 0x0
    mov rdx, 0xe01cafa2b0f0d1a3
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 129
    popfq
    mov r13, rsp
    mov r11, rbp
    push 11
    push 22
    push 33
    lea rbp, [rsp+24]
    enter 144, 1
    mov rax, r13
    sub rax, rsp
    mov rbx, r13
    sub rbx, rbp
    mov rcx, [rbp-8]
    mov rdx, [rbp-16]
    cmp rcx, 100
    cmova rcx, rax
    cmp rdx, 100
    cmova rdx, rax
    leave
    mov rsp, r13
    mov rbp, r11
    pushfq
    pop r14
    and r14d, 0
    call mix
    mov rax, 0xff
    mov rbx, 0x4519930f1fcba885
    mov rcx, 0xfedcba9876543210
    mov rdx, 0x80
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2133
    popfq
    mov r13, rsp
    mov r11, rbp
    push 11
    push 22
    push 33
    lea rbp, [rsp+24]
    enter 160, 2
    mov rax, r13
    sub rax, rsp
    mov rbx, r13
    sub rbx, rbp
    mov rcx, [rbp-8]
    mov rdx, [rbp-16]
    cmp rcx, 100
    cmova rcx, rax
    cmp rdx, 100
    cmova rdx, rax
    leave
    mov rsp, r13
    mov rbp, r11
    pushfq
    pop r14
    and r14d, 0
    call mix
    mov rax, 0x80
    mov rbx, 0x469ec63fd9c8ef3b
    mov rcx, 0x3a1be740bed6949f
    mov rdx, 0x7f
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 1
    popfq
    mov r13, rsp
    mov r11, rbp
    push 11
    push 22
    push 33
    lea rbp, [rsp+24]
    enter 176, 3
    mov rax, r13
    sub rax, rsp
    mov rbx, r13
    sub rbx, rbp
    mov rcx, [rbp-8]
    mov rdx, [rbp-16]
    cmp rcx, 100
    cmova rcx, rax
    cmp rdx, 100
    cmova rdx, rax
    leave
    mov rsp, r13
    mov rbp, r11
    pushfq
    pop r14
    and r14d, 0
    call mix
    mov rax, 0x8000
    mov rbx, 0xf265a3bc834c3d65
    mov rcx, 0xfedcba9876543210
    mov rdx, 0x80
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2065
    popfq
    mov r13, rsp
    mov r11, rbp
    push 11
    push 22
    push 33
    lea rbp, [rsp+24]
    enter 192, 0
    mov rax, r13
    sub rax, rsp
    mov rbx, r13
    sub rbx, rbp
    mov rcx, [rbp-8]
    mov rdx, [rbp-16]
    cmp rcx, 100
    cmova rcx, rax
    cmp rdx, 100
    cmova rdx, rax
    leave
    mov rsp, r13
    mov rbp, r11
    pushfq
    pop r14
    and r14d, 0
    call mix
    mov rax, 0x8000
    mov rbx, 0x8eb341db4250b8fc
    mov rcx, 0x80
    mov rdx, 0x1
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 209
    popfq
    mov r13, rsp
    mov r11, rbp
    push 11
    push 22
    push 33
    lea rbp, [rsp+24]
    enter 208, 1
    mov rax, r13
    sub rax, rsp
    mov rbx, r13
    sub rbx, rbp
    mov rcx, [rbp-8]
    mov rdx, [rbp-16]
    cmp rcx, 100
    cmova rcx, rax
    cmp rdx, 100
    cmova rdx, rax
    leave
    mov rsp, r13
    mov rbp, r11
    pushfq
    pop r14
    and r14d, 0
    call mix
    mov rax, 0x100000000
    mov rbx, 0x90c9427e512e333b
    mov rcx, 0x5555aaaa3333cccc
    mov rdx, 0x7fffffff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2176
    popfq
    mov r13, rsp
    mov r11, rbp
    push 11
    push 22
    push 33
    lea rbp, [rsp+24]
    enter 224, 2
    mov rax, r13
    sub rax, rsp
    mov rbx, r13
    sub rbx, rbp
    mov rcx, [rbp-8]
    mov rdx, [rbp-16]
    cmp rcx, 100
    cmova rcx, rax
    cmp rdx, 100
    cmova rdx, rax
    leave
    mov rsp, r13
    mov rbp, r11
    pushfq
    pop r14
    and r14d, 0
    call mix
    mov rax, 0x0
    mov rbx, 0xffffffffffffffff
    mov rcx, 0x7353738562d008a4
    mov rdx, 0xa0bd35919c842ac2
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 196
    popfq
    mov r13, rsp
    mov r11, rbp
    push 11
    push 22
    push 33
    lea rbp, [rsp+24]
    enter 240, 3
    mov rax, r13
    sub rax, rsp
    mov rbx, r13
    sub rbx, rbp
    mov rcx, [rbp-8]
    mov rdx, [rbp-16]
    cmp rcx, 100
    cmova rcx, rax
    cmp rdx, 100
    cmova rdx, rax
    leave
    mov rsp, r13
    mov rbp, r11
    pushfq
    pop r14
    and r14d, 0
    call mix
    call show
# direction
    xor r15d, r15d
    mov rax, 0x7fffffff
    mov rbx, 0x0
    mov rcx, 0x8000
    mov rdx, 0x5555aaaa3333cccc
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2192
    popfq
    pushfq
    lea rdi, buffer[rip+16]
    std
    pushfq
    pop r9
    and r9d, 0x400
    add rax, r9
    stosb
    popfq
    lea rcx, buffer[rip]
    sub rdi, rcx
    xor ecx, ecx
    add rbx, rdi
    pushfq
    pop r14
    and r14d, 0
    call mix
    mov rax, 0x10f0e000d1fa7c36
    mov rbx, 0x80000000
    mov rcx, 0x7fff
    mov rdx, 0xfedcba9876543210
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2112
    popfq
    pushfq
    lea rdi, buffer[rip+16]
    std
    pushfq
    pop r9
    and r9d, 0x400
    add rax, r9
    stosb
    popfq
    lea rcx, buffer[rip]
    sub rdi, rcx
    xor ecx, ecx
    add rbx, rdi
    pushfq
    pop r14
    and r14d, 0
    call mix
    mov rax, 0x39c4790ca68cf276
    mov rbx, 0x341f72ab6497649
    mov rcx, 0x0
    mov rdx, 0xffffffffffffffff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 1
    popfq
    pushfq
    lea rdi, buffer[rip+16]
    std
    pushfq
    pop r9
    and r9d, 0x400
    add rax, r9
    stosb
    popfq
    lea rcx, buffer[rip]
    sub rdi, rcx
    xor ecx, ecx
    add rbx, rdi
    pushfq
    pop r14
    and r14d, 0
    call mix
    mov rax, 0x7fff
    mov rbx, 0x7fffffffffffffff
    mov rcx, 0xfedcba9876543210
    mov rdx, 0x7fffffff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2244
    popfq
    pushfq
    lea rdi, buffer[rip+16]
    std
    pushfq
    pop r9
    and r9d, 0x400
    add rax, r9
    stosb
    popfq
    lea rcx, buffer[rip]
    sub rdi, rcx
    xor ecx, ecx
    add rbx, rdi
    pushfq
    pop r14
    and r14d, 0
    call mix
    mov rax, 0x7b4918d31a99f111
    mov rbx, 0x138bcb4914d13685
    mov rcx, 0x7fff
    mov rdx, 0x123456789abcdef
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 16
    popfq
    pushfq
    lea rdi, buffer[rip+16]
    std
    pushfq
    pop r9
    and r9d, 0x400
    add rax, r9
    stosb
    popfq
    lea rcx, buffer[rip]
    sub rdi, rcx
    xor ecx, ecx
    add rbx, rdi
    pushfq
    pop r14
    and r14d, 0
    call mix
    call show
# movlps
    xor r15d, r15d
    mov rax, 0x100000000
    mov rbx, 0x100000000
    mov rcx, 0x5555aaaa3333cccc
    mov rdx, 0xd588c8764cf25f84
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2049
    popfq
    movups xmm0, cell[rip]
    movups xmm1, table[rip+3]
    movlps xmm1, qword ptr cell[rip+8]
    movhps xmm0, qword ptr table[rip+9]
    movhpd qword ptr cell[rip], xmm0
    movlpd qword ptr cell[rip+8], xmm1
    movlpd xmm0, qword ptr table[rip+1]
    movhpd xmm1, qword ptr table[rip+7]
    vmovhps xmm2, xmm0, qword ptr table[rip+20]
    vmovlpd xmm3, xmm1, qword ptr table[rip+30]
    vxorps xmm2, xmm2, xmm3
    vmovlps qword ptr cell[rip+8], xmm2
    vmovhpd rax_cell[rip], xmm2
    mov rax, rax_cell[rip]
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x123456789abcdef
    mov rbx, 0xfedcba9876543210
    mov rcx, 0x100000000
    mov rdx, 0x7f
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 193
    popfq
    movups xmm0, cell[rip]
    movups xmm1, table[rip+3]
    movlps xmm1, qword ptr cell[rip+8]
    movhps xmm0, qword ptr table[rip+9]
    movhpd qword ptr cell[rip], xmm0
    movlpd qword ptr cell[rip+8], xmm1
    movlpd xmm0, qword ptr table[rip+1]
    movhpd xmm1, qword ptr table[rip+7]
    vmovhps xmm2, xmm0, qword ptr table[rip+20]
    vmovlpd xmm3, xmm1, qword ptr table[rip+30]
    vxorps xmm2, xmm2, xmm3
    vmovlps qword ptr cell[rip+8], xmm2
    vmovhpd rax_cell[rip], xmm2
    mov rax, rax_cell[rip]
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xe86e82b1511f93ba
    mov rbx, 0x100000000
    mov rcx, 0x7fff
    mov rdx, 0x135f1fc3c0823196
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2193
    popfq
    movups xmm0, cell[rip]
    movups xmm1, table[rip+3]
    movlps xmm1, qword ptr cell[rip+8]
    movhps xmm0, qword ptr table[rip+9]
    movhpd qword ptr cell[rip], xmm0
    movlpd qword ptr cell[rip+8], xmm1
    movlpd xmm0, qword ptr table[rip+1]
    movhpd xmm1, qword ptr table[rip+7]
    vmovhps xmm2, xmm0, qword ptr table[rip+20]
    vmovlpd xmm3, xmm1, qword ptr table[rip+30]
    vxorps xmm2, xmm2, xmm3
    vmovlps qword ptr cell[rip+8], xmm2
    vmovhpd rax_cell[rip], xmm2
    mov rax, rax_cell[rip]
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xaadda2ee7a4cf461
    mov rbx, 0xffffffffffffffff
    mov rcx, 0xb46e2ad744684cb8
    mov rdx, 0x80
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 193
    popfq
    movups xmm0, cell[rip]
    movups xmm1, table[rip+3]
    movlps xmm1, qword ptr cell[rip+8]
    movhps xmm0, qword ptr table[rip+9]
    movhpd qword ptr cell[rip], xmm0
    movlpd qword ptr cell[rip+8], xmm1
    movlpd xmm0, qword ptr table[rip+1]
    movhpd xmm1, qword ptr table[rip+7]
    vmovhps xmm2, xmm0, qword ptr table[rip+20]
    vmovlpd xmm3, xmm1, qword ptr table[rip+30]
    vxorps xmm2, xmm2, xmm3
    vmovlps qword ptr cell[rip+8], xmm2
    vmovhpd rax_cell[rip], xmm2
    mov rax, rax_cell[rip]
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xff
    mov rbx, 0x85644737e440afb3
    mov rcx, 0x7fffffffffffffff
    mov rdx, 0xe25e485d69216941
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2133
    popfq
    movups xmm0, cell[rip]
    movups xmm1, table[rip+3]
    movlps xmm1, qword ptr cell[rip+8]
    movhps xmm0, qword ptr table[rip+9]
    movhpd qword ptr cell[rip], xmm0
    movlpd qword ptr cell[rip+8], xmm1
    movlpd xmm0, qword ptr table[rip+1]
    movhpd xmm1, qword ptr table[rip+7]
    vmovhps xmm2, xmm0, qword ptr table[rip+20]
    vmovlpd xmm3, xmm1, qword ptr table[rip+30]
    vxorps xmm2, xmm2, xmm3
    vmovlps qword ptr cell[rip+8], xmm2
    vmovhpd rax_cell[rip], xmm2
    mov rax, rax_cell[rip]
    pushfq
    pop r14
    and r14d, 2261
    call mix
    call show
# hints
    xor r15d, r15d
    mov rax, 0x28d1f8d56d389757
    mov rbx, 0x100000000
    mov rcx, 0x0
    mov rdx, 0x27dffb3a680d201e
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 212
    popfq
    pause
    mfence
    lfence
    sfence
    clflush cell[rip]
    clflushopt cell[rip]
    clwb cell[rip]
    prefetcht0 cell[rip]
    prefetchnta [rax]
    prefetchw cell[rip]
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0xf4d40803f46fcb49
    mov rbx, 0xd549a1edbf08bbce
    mov rcx, 0x8000000000000000
    mov rdx, 0xcd416827bb08ee26
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2241
    popfq
    pause
    mfence
    lfence
    sfence
    clflush cell[rip]
    clflushopt cell[rip]
    clwb cell[rip]
    prefetcht0 cell[rip]
    prefetchnta [rax]
    prefetchw cell[rip]
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x2751623c30fdab93
    mov rbx, 0x7fffffff
    mov rcx, 0xdbe1e1845713a7fb
    mov rdx, 0xffffffffffffffff
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2197
    popfq
    pause
    mfence
    lfence
    sfence
    clflush cell[rip]
    clflushopt cell[rip]
    clwb cell[rip]
    prefetcht0 cell[rip]
    prefetchnta [rax]
    prefetchw cell[rip]
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x100000000
    mov rbx, 0x854daa325a12a695
    mov rcx, 0x72de0af136026633
    mov rdx, 0x80ca8a1ccc8fc575
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2049
    popfq
    pause
    mfence
    lfence
    sfence
    clflush cell[rip]
    clflushopt cell[rip]
    clwb cell[rip]
    prefetcht0 cell[rip]
    prefetchnta [rax]
    prefetchw cell[rip]
    pushfq
    pop r14
    and r14d, 2261
    call mix
    mov rax, 0x5a5341e3b1637456
    mov rbx, 0x708feb8ee72ec0d8
    mov rcx, 0x1cf7a7bce9255138
    mov rdx, 0xd1ba5c7515624fd8
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 128
    popfq
    pause
    mfence
    lfence
    sfence
    clflush cell[rip]
    clflushopt cell[rip]
    clwb cell[rip]
    prefetcht0 cell[rip]
    prefetchnta [rax]
    prefetchw cell[rip]
    pushfq
    pop r14
    and r14d, 2261
    call mix
    call show
# random
    xor r15d, r15d
    mov rax, 0x8538d00a16aa29d6
    mov rbx, 0x7700b07eb7d43fdd
    mov rcx, 0x7fffffffffffffff
    mov rdx, 0x6cdfada0376f88de
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 4
    popfq
2:  rdrand rax
    jnc 2b
3:  rdseed ebx
    jnc 3b
    cmp rax, rbx
    setne al
    movzx eax, al
    shr rbx, 32
    pushfq
    pop r14
    and r14d, 0
    call mix
    mov rax, 0x8c41c8f19fe6e79a
    mov rbx, 0x100000000
    mov rcx, 0x7fff
    mov rdx, 0xa169085fd9c16a0c
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 213
    popfq
2:  rdrand rax
    jnc 2b
3:  rdseed ebx
    jnc 3b
    cmp rax, rbx
    setne al
    movzx eax, al
    shr rbx, 32
    pushfq
    pop r14
    and r14d, 0
    call mix
    mov rax, 0x5555aaaa3333cccc
    mov rbx, 0xaacc2312b530b1a6
    mov rcx, 0x4aff2ed4b49c50f7
    mov rdx, 0x0
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 81
    popfq
2:  rdrand rax
    jnc 2b
3:  rdseed ebx
    jnc 3b
    cmp rax, rbx
    setne al
    movzx eax, al
    shr rbx, 32
    pushfq
    pop r14
    and r14d, 0
    call mix
    call show
# clock
    xor r15d, r15d
    mov rax, 0x123456789abcdef
    mov rbx, 0x9421f69a5fd23e49
    mov rcx, 0x387b91107f3acefa
    mov rdx, 0x542dde8c559662e2
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 4
    popfq
    rdtsc
    shl rdx, 32
    lea rbx, [rax+rdx]
    rdtscp
    shl rdx, 32
    add rax, rdx
    cmp rax, rbx
    setae al
    movzx eax, al
    xor ebx, ebx
    xor ecx, ecx
    xor edx, edx
    pushfq
    pop r14
    and r14d, 0
    call mix
    mov rax, 0xfedcba9876543210
    mov rbx, 0x2a1e54a560157970
    mov rcx, 0x80
    mov rdx, 0xfd4dcce16ccf89a3
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 16
    popfq
    rdtsc
    shl rdx, 32
    lea rbx, [rax+rdx]
    rdtscp
    shl rdx, 32
    add rax, rdx
    cmp rax, rbx
    setae al
    movzx eax, al
    xor ebx, ebx
    xor ecx, ecx
    xor edx, edx
    pushfq
    pop r14
    and r14d, 0
    call mix
    call show
# cpuid
    xor r15d, r15d
    mov rax, 0x7fff
    mov rbx, 0xcf31c2ad10762477
    mov rcx, 0xfedcba9876543210
    mov rdx, 0x6334d3778a621ad0
    mov qword ptr cell[rip], rax
    mov qword ptr cell[rip+8], rdx
    push 2256
    popfq
    mov eax, 1
    cpuid
    mov eax, ecx
    and eax, 0x00981201
    and edx, 0x06008100
    xor ebx, ebx
    xor ecx, ecx
    pushfq
    pop r14
    and r14d, 0
    call mix
    call show
    mov eax, 4
    mov ebx, 1
    lea rcx, done[rip]
    mov edx, 5
    mov r8, -1
    int 0x80
    cmp r8, -1
    jne 7f
    cmp eax, 5
    jne 7f
    mov eax, 1
    xor ebx, ebx
    int 0x80
7:  mov edi, 9
    mov eax, 60
    syscall

# Folds rax, rbx, rcx, rdx, the cell and r14 into r15.
mix:
    mov r13, 0x9e3779b97f4a7c15
    xor r15, rax
    imul r15, r13
    xor r15, rbx
    imul r15, r13
    xor r15, rcx
    imul r15, r13
    xor r15, rdx
    imul r15, r13
    xor r15, qword ptr cell[rip]
    imul r15, r13
    xor r15, qword ptr cell[rip+8]
    imul r15, r13
    xor r15, r14
    imul r15, r13
    rol r15, 29
    ret

show:
    lea rsi, text[rip]
    mov ecx, 16
2:  mov eax, r15d
    and eax, 15
    cmp al, 10
    sbb edx, edx
    and edx, -39
    lea eax, [rax+rdx+87]
    mov byte ptr [rsi+rcx-1], al
    shr r15, 4
    dec ecx
    jnz 2b
    mov edx, 17
    mov edi, 1
    mov eax, 1
    syscall
    ret
    .data
done: .ascii "done\n"
