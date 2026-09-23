    .intel_syntax noprefix
# One line per instruction: a hash of its results, from a real processor.
    .bss
    .p2align 4
m: .zero 160
fx: .zero 512
text: .zero 17
    .text
    .globl _start
_start:
# paddb
    xor r15d, r15d
    movabs rax, 0x4462ebfc5f915ef0
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x8000000080000000
    movq mm2, rax
    mov m[rip+16], rax
    paddb mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x80ff7f0001fe5533
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x14b044d79acd8acd
    movq mm2, rax
    mov m[rip+16], rax
    paddb mm1, mm2
    call mix
    movabs rax, 0x80ff7f0001fe5533
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x61076dc3ba6ace6c
    movq mm2, rax
    mov m[rip+16], rax
    paddb mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x7fff7fff7fff7fff
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x283b73a66c2ea417
    movq mm2, rax
    mov m[rip+16], rax
    paddb mm1, mm2
    call mix
    movabs rax, 0x0
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x80ff7f0001fe5533
    movq mm2, rax
    mov m[rip+16], rax
    paddb mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x972651dafdb119a9
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x8000000080000000
    movq mm2, rax
    mov m[rip+16], rax
    paddb mm1, mm2
    call mix
    call show
# paddw
    xor r15d, r15d
    movabs rax, 0xe323bb2abf00188d
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x8000800080008000
    movq mm2, rax
    mov m[rip+16], rax
    paddw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0xffffffffffffffff
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xe3bb41b36bf82959
    movq mm2, rax
    mov m[rip+16], rax
    paddw mm1, mm2
    call mix
    movabs rax, 0x8000800080008000
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x47fbb3b46583d614
    movq mm2, rax
    mov m[rip+16], rax
    paddw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x0
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x0
    movq mm2, rax
    mov m[rip+16], rax
    paddw mm1, mm2
    call mix
    movabs rax, 0xe553fb510e06acd4
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x239edd3a7de0d208
    movq mm2, rax
    mov m[rip+16], rax
    paddw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x7fff7fff7fff7fff
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x1caf107ad9c98c23
    movq mm2, rax
    mov m[rip+16], rax
    paddw mm1, mm2
    call mix
    call show
# paddd
    xor r15d, r15d
    movabs rax, 0x1f0916cb00fded65
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xe5329b4e329a8613
    movq mm2, rax
    mov m[rip+16], rax
    paddd mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x21cd6ff548914ef
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x8a2e547e22184e82
    movq mm2, rax
    mov m[rip+16], rax
    paddd mm1, mm2
    call mix
    movabs rax, 0x15b7d95f8034a6a7
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xebc1d3d2899f57f7
    movq mm2, rax
    mov m[rip+16], rax
    paddd mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x0
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xc3d0560da382fe10
    movq mm2, rax
    mov m[rip+16], rax
    paddd mm1, mm2
    call mix
    movabs rax, 0x80ff7f0001fe5533
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x80ff7f0001fe5533
    movq mm2, rax
    mov m[rip+16], rax
    paddd mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0xdde4b940a8c16a8
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x8000000080000000
    movq mm2, rax
    mov m[rip+16], rax
    paddd mm1, mm2
    call mix
    call show
# paddq
    xor r15d, r15d
    movabs rax, 0xbec2223b2638d17f
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x80ff7f0001fe5533
    movq mm2, rax
    mov m[rip+16], rax
    paddq mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0xde6081741f0fd9e9
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xe7f8ec98f36face1
    movq mm2, rax
    mov m[rip+16], rax
    paddq mm1, mm2
    call mix
    movabs rax, 0x80ff7f0001fe5533
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x5daeb168bc6a3711
    movq mm2, rax
    mov m[rip+16], rax
    paddq mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x971b377685a5a77a
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x163488cbb00e0067
    movq mm2, rax
    mov m[rip+16], rax
    paddq mm1, mm2
    call mix
    movabs rax, 0xdd3177811c26b9c0
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x738865ad5d95e3eb
    movq mm2, rax
    mov m[rip+16], rax
    paddq mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0xffffffffffffffff
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xbee62671930e3b99
    movq mm2, rax
    mov m[rip+16], rax
    paddq mm1, mm2
    call mix
    call show
# psubb
    xor r15d, r15d
    movabs rax, 0x80ff7f0001fe5533
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x7fff7fff7fff7fff
    movq mm2, rax
    mov m[rip+16], rax
    psubb mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0xffffffffffffffff
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xd0901bc653202a75
    movq mm2, rax
    mov m[rip+16], rax
    psubb mm1, mm2
    call mix
    movabs rax, 0x8000000080000000
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x80ff7f0001fe5533
    movq mm2, rax
    mov m[rip+16], rax
    psubb mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x61a23d2f068007ca
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x6dbb3c3acebb95c2
    movq mm2, rax
    mov m[rip+16], rax
    psubb mm1, mm2
    call mix
    movabs rax, 0xc71cc9b5b59e60ce
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x8000000080000000
    movq mm2, rax
    mov m[rip+16], rax
    psubb mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x8000000080000000
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x7fff7fff7fff7fff
    movq mm2, rax
    mov m[rip+16], rax
    psubb mm1, mm2
    call mix
    call show
# psubw
    xor r15d, r15d
    movabs rax, 0xdc228135f4b2021d
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xaae1a1d5239e666a
    movq mm2, rax
    mov m[rip+16], rax
    psubw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x8000000080000000
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x785132642480f85
    movq mm2, rax
    mov m[rip+16], rax
    psubw mm1, mm2
    call mix
    movabs rax, 0xffffffffffffffff
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xffffffffffffffff
    movq mm2, rax
    mov m[rip+16], rax
    psubw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x25f841219b475cb6
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x0
    movq mm2, rax
    mov m[rip+16], rax
    psubw mm1, mm2
    call mix
    movabs rax, 0x638d8d11c95d3d6a
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x0
    movq mm2, rax
    mov m[rip+16], rax
    psubw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x48f670b05ac28cfa
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x80ff7f0001fe5533
    movq mm2, rax
    mov m[rip+16], rax
    psubw mm1, mm2
    call mix
    call show
# psubd
    xor r15d, r15d
    movabs rax, 0x0
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xb22c47ff4bc7556d
    movq mm2, rax
    mov m[rip+16], rax
    psubd mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x7fff7fff7fff7fff
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x8fda5929b42f1cfd
    movq mm2, rax
    mov m[rip+16], rax
    psubd mm1, mm2
    call mix
    movabs rax, 0x969287dc620c5871
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xa9c6b5c42b48d173
    movq mm2, rax
    mov m[rip+16], rax
    psubd mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x98e7e466c58e70c9
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x594f9b0c7e935871
    movq mm2, rax
    mov m[rip+16], rax
    psubd mm1, mm2
    call mix
    movabs rax, 0x0
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xffffffffffffffff
    movq mm2, rax
    mov m[rip+16], rax
    psubd mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x8000000080000000
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xc7b7d93829879155
    movq mm2, rax
    mov m[rip+16], rax
    psubd mm1, mm2
    call mix
    call show
# psubq
    xor r15d, r15d
    movabs rax, 0x354e640dbee95d5
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x7fff7fff7fff7fff
    movq mm2, rax
    mov m[rip+16], rax
    psubq mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x8ba64bc38f2ab367
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x8c7254612c4cfd20
    movq mm2, rax
    mov m[rip+16], rax
    psubq mm1, mm2
    call mix
    movabs rax, 0x432f304ef249b5ce
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xa6ac1edef0f835a3
    movq mm2, rax
    mov m[rip+16], rax
    psubq mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x80ff7f0001fe5533
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x4f0afb9c8b5ac3e6
    movq mm2, rax
    mov m[rip+16], rax
    psubq mm1, mm2
    call mix
    movabs rax, 0xa440ea658980f4e0
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xe09ed5d210c9cb68
    movq mm2, rax
    mov m[rip+16], rax
    psubq mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0xf49772258aca6da5
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x8000000080000000
    movq mm2, rax
    mov m[rip+16], rax
    psubq mm1, mm2
    call mix
    call show
# paddsb
    xor r15d, r15d
    movabs rax, 0xffffffffffffffff
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x8000000080000000
    movq mm2, rax
    mov m[rip+16], rax
    paddsb mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x7d7ec6cc0f7971c5
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xd8e010cba3d7ab4
    movq mm2, rax
    mov m[rip+16], rax
    paddsb mm1, mm2
    call mix
    movabs rax, 0x5f8648750779e38a
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x7fff7fff7fff7fff
    movq mm2, rax
    mov m[rip+16], rax
    paddsb mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x8000000080000000
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xe037aa6b7ef4aa1f
    movq mm2, rax
    mov m[rip+16], rax
    paddsb mm1, mm2
    call mix
    movabs rax, 0x80ff7f0001fe5533
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xc0255e79cff85b7
    movq mm2, rax
    mov m[rip+16], rax
    paddsb mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x96aba45d681bf318
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xffffffffffffffff
    movq mm2, rax
    mov m[rip+16], rax
    paddsb mm1, mm2
    call mix
    call show
# paddsw
    xor r15d, r15d
    movabs rax, 0xffffffffffffffff
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x0
    movq mm2, rax
    mov m[rip+16], rax
    paddsw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x8c094edb7861c2f4
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xb41b7e5b06a6141c
    movq mm2, rax
    mov m[rip+16], rax
    paddsw mm1, mm2
    call mix
    movabs rax, 0x15a85dd55575d718
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x76bed46d0231aca7
    movq mm2, rax
    mov m[rip+16], rax
    paddsw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x26095366971a4fc9
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x7a6d9040fc7f20bd
    movq mm2, rax
    mov m[rip+16], rax
    paddsw mm1, mm2
    call mix
    movabs rax, 0xe4873f001b323c8a
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xffffffffffffffff
    movq mm2, rax
    mov m[rip+16], rax
    paddsw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x313194052120130d
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x1c50b2a11bd8adbe
    movq mm2, rax
    mov m[rip+16], rax
    paddsw mm1, mm2
    call mix
    call show
# psubsb
    xor r15d, r15d
    movabs rax, 0x0
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x15220a04f9e7ce47
    movq mm2, rax
    mov m[rip+16], rax
    psubsb mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x6011581bdb5dc01
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x335fbf7e85a2ad77
    movq mm2, rax
    mov m[rip+16], rax
    psubsb mm1, mm2
    call mix
    movabs rax, 0x14c54c80a27c98a1
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x8000800080008000
    movq mm2, rax
    mov m[rip+16], rax
    psubsb mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x328606f9aecad294
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x8000800080008000
    movq mm2, rax
    mov m[rip+16], rax
    psubsb mm1, mm2
    call mix
    movabs rax, 0xf5f089af05b11fcb
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x7fff7fff7fff7fff
    movq mm2, rax
    mov m[rip+16], rax
    psubsb mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x8000800080008000
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x9af1deb950aa0831
    movq mm2, rax
    mov m[rip+16], rax
    psubsb mm1, mm2
    call mix
    call show
# psubsw
    xor r15d, r15d
    movabs rax, 0xf0104c7a391c4ba
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x4cd68c0d21d9d375
    movq mm2, rax
    mov m[rip+16], rax
    psubsw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0xffffffffffffffff
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xfb4a19c4c94a3798
    movq mm2, rax
    mov m[rip+16], rax
    psubsw mm1, mm2
    call mix
    movabs rax, 0x1db5b7fee4119c8
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x4d7fdc90eb83797a
    movq mm2, rax
    mov m[rip+16], rax
    psubsw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x78b2ab7182b97b1
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xffffffffffffffff
    movq mm2, rax
    mov m[rip+16], rax
    psubsw mm1, mm2
    call mix
    movabs rax, 0x7de06252525e20d9
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xd64c7424e17de408
    movq mm2, rax
    mov m[rip+16], rax
    psubsw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x357c97d06e19fc49
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x8000800080008000
    movq mm2, rax
    mov m[rip+16], rax
    psubsw mm1, mm2
    call mix
    call show
# paddusb
    xor r15d, r15d
    movabs rax, 0xecb2fb809c47b121
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x6290dceb709f7738
    movq mm2, rax
    mov m[rip+16], rax
    paddusb mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x7fff7fff7fff7fff
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x0
    movq mm2, rax
    mov m[rip+16], rax
    paddusb mm1, mm2
    call mix
    movabs rax, 0x80ff7f0001fe5533
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xffffffffffffffff
    movq mm2, rax
    mov m[rip+16], rax
    paddusb mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0xe58a3d92a8a4aa8b
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x8000000080000000
    movq mm2, rax
    mov m[rip+16], rax
    paddusb mm1, mm2
    call mix
    movabs rax, 0x7fff7fff7fff7fff
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xc2f876b499798da5
    movq mm2, rax
    mov m[rip+16], rax
    paddusb mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0xbbc9f590ab94d3a1
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x8abc864cb26f164b
    movq mm2, rax
    mov m[rip+16], rax
    paddusb mm1, mm2
    call mix
    call show
# paddusw
    xor r15d, r15d
    movabs rax, 0x4e52899136bcef2
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x78790ce46bfc9fa5
    movq mm2, rax
    mov m[rip+16], rax
    paddusw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x8000000080000000
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x80ff7f0001fe5533
    movq mm2, rax
    mov m[rip+16], rax
    paddusw mm1, mm2
    call mix
    movabs rax, 0xb787f5ab7696a3f6
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x80ff7f0001fe5533
    movq mm2, rax
    mov m[rip+16], rax
    paddusw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0xffffffffffffffff
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x8000800080008000
    movq mm2, rax
    mov m[rip+16], rax
    paddusw mm1, mm2
    call mix
    movabs rax, 0xffffffffffffffff
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x8000000080000000
    movq mm2, rax
    mov m[rip+16], rax
    paddusw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x7fff7fff7fff7fff
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x63b0e9b0653ccf48
    movq mm2, rax
    mov m[rip+16], rax
    paddusw mm1, mm2
    call mix
    call show
# psubusb
    xor r15d, r15d
    movabs rax, 0xde4e69a08196cdfc
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x8000000080000000
    movq mm2, rax
    mov m[rip+16], rax
    psubusb mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x4519bb9ef2789067
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x7fff7fff7fff7fff
    movq mm2, rax
    mov m[rip+16], rax
    psubusb mm1, mm2
    call mix
    movabs rax, 0x9ccd04c1ccace0c3
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x921e1ef52d9ac7de
    movq mm2, rax
    mov m[rip+16], rax
    psubusb mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x8000800080008000
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x474cf44d0526946a
    movq mm2, rax
    mov m[rip+16], rax
    psubusb mm1, mm2
    call mix
    movabs rax, 0xc1236305dda0d0dc
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xfa65aa9de8807c34
    movq mm2, rax
    mov m[rip+16], rax
    psubusb mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x48f28db745d6ba72
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x7fff7fff7fff7fff
    movq mm2, rax
    mov m[rip+16], rax
    psubusb mm1, mm2
    call mix
    call show
# psubusw
    xor r15d, r15d
    movabs rax, 0x3b680b94fe75fc23
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xffffffffffffffff
    movq mm2, rax
    mov m[rip+16], rax
    psubusw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0xbe5dd25458ffa478
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x47517e5f8ba00e1b
    movq mm2, rax
    mov m[rip+16], rax
    psubusw mm1, mm2
    call mix
    movabs rax, 0x941cefb006b6ddf7
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x8000000080000000
    movq mm2, rax
    mov m[rip+16], rax
    psubusw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x2271e0f9741585ce
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x8000000080000000
    movq mm2, rax
    mov m[rip+16], rax
    psubusw mm1, mm2
    call mix
    movabs rax, 0x6c3b1b6fe70059e8
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xffffffffffffffff
    movq mm2, rax
    mov m[rip+16], rax
    psubusw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x6c501d0d91903f77
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x80ff7f0001fe5533
    movq mm2, rax
    mov m[rip+16], rax
    psubusw mm1, mm2
    call mix
    call show
# pmullw
    xor r15d, r15d
    movabs rax, 0xc606b244efa87fd8
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x5f401fa97f07439a
    movq mm2, rax
    mov m[rip+16], rax
    pmullw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x7fff7fff7fff7fff
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xa1d44df06ff829e4
    movq mm2, rax
    mov m[rip+16], rax
    pmullw mm1, mm2
    call mix
    movabs rax, 0x8e549e7930d3927d
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xffffffffffffffff
    movq mm2, rax
    mov m[rip+16], rax
    pmullw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0xe414ef8f15bb24eb
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x3f4300bce3764a6f
    movq mm2, rax
    mov m[rip+16], rax
    pmullw mm1, mm2
    call mix
    movabs rax, 0x8688becaf817c395
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x80ff7f0001fe5533
    movq mm2, rax
    mov m[rip+16], rax
    pmullw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x8000000080000000
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x3913ca43ab9f52bc
    movq mm2, rax
    mov m[rip+16], rax
    pmullw mm1, mm2
    call mix
    call show
# pmulhw
    xor r15d, r15d
    movabs rax, 0x7319acb2c5db1ba
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x80ff7f0001fe5533
    movq mm2, rax
    mov m[rip+16], rax
    pmulhw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0xa8404b6e334a76fd
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xb5086c354894a7a8
    movq mm2, rax
    mov m[rip+16], rax
    pmulhw mm1, mm2
    call mix
    movabs rax, 0x8000800080008000
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x67e37f49138dcd2b
    movq mm2, rax
    mov m[rip+16], rax
    pmulhw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x743b65cc3ed1258a
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xabb1698b1d4937f
    movq mm2, rax
    mov m[rip+16], rax
    pmulhw mm1, mm2
    call mix
    movabs rax, 0xffffffffffffffff
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x331d369ab6029fd0
    movq mm2, rax
    mov m[rip+16], rax
    pmulhw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x85f09d23cb9def72
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xd851e64461a5708b
    movq mm2, rax
    mov m[rip+16], rax
    pmulhw mm1, mm2
    call mix
    call show
# pmulhuw
    xor r15d, r15d
    movabs rax, 0xec1dc3fce292c535
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x61165d6ad4c56499
    movq mm2, rax
    mov m[rip+16], rax
    pmulhuw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x7fff7fff7fff7fff
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x7fff7fff7fff7fff
    movq mm2, rax
    mov m[rip+16], rax
    pmulhuw mm1, mm2
    call mix
    movabs rax, 0xd6078d512e4e3ad7
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x9df82a3ea2d26c6a
    movq mm2, rax
    mov m[rip+16], rax
    pmulhuw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x7fff7fff7fff7fff
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x5fb2247b40f3339a
    movq mm2, rax
    mov m[rip+16], rax
    pmulhuw mm1, mm2
    call mix
    movabs rax, 0xd9892de5f3181301
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x0
    movq mm2, rax
    mov m[rip+16], rax
    pmulhuw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0xf03fbd1bd034a4a
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x4fbd84c976a4d6cd
    movq mm2, rax
    mov m[rip+16], rax
    pmulhuw mm1, mm2
    call mix
    call show
# pmulhrsw
    xor r15d, r15d
    movabs rax, 0x34ca80fa1a6f757d
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x76f3c1d532b18b7f
    movq mm2, rax
    mov m[rip+16], rax
    pmulhrsw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x4f786da341357d0d
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x0
    movq mm2, rax
    mov m[rip+16], rax
    pmulhrsw mm1, mm2
    call mix
    movabs rax, 0x8000000080000000
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x5ebfac344598437c
    movq mm2, rax
    mov m[rip+16], rax
    pmulhrsw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x52b86aee59251b49
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x8d89e5472914bed0
    movq mm2, rax
    mov m[rip+16], rax
    pmulhrsw mm1, mm2
    call mix
    movabs rax, 0xbde7e66322132164
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xc01463116cd0da8
    movq mm2, rax
    mov m[rip+16], rax
    pmulhrsw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x8000800080008000
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x704d37a8b5b86eee
    movq mm2, rax
    mov m[rip+16], rax
    pmulhrsw mm1, mm2
    call mix
    call show
# pmuludq
    xor r15d, r15d
    movabs rax, 0xc5c2b7f88ebfe71b
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x180a7df51352f77f
    movq mm2, rax
    mov m[rip+16], rax
    pmuludq mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x6d1e1224b571f5bc
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x3e064ec70f22c382
    movq mm2, rax
    mov m[rip+16], rax
    pmuludq mm1, mm2
    call mix
    movabs rax, 0x92b2714c821b278e
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xb3dffa045d352816
    movq mm2, rax
    mov m[rip+16], rax
    pmuludq mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0xa3e47b35e5a3fda3
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x80ff7f0001fe5533
    movq mm2, rax
    mov m[rip+16], rax
    pmuludq mm1, mm2
    call mix
    movabs rax, 0x8bc109568a2cf31
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x80ff7f0001fe5533
    movq mm2, rax
    mov m[rip+16], rax
    pmuludq mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x7fff7fff7fff7fff
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x7fff7fff7fff7fff
    movq mm2, rax
    mov m[rip+16], rax
    pmuludq mm1, mm2
    call mix
    call show
# pmaddwd
    xor r15d, r15d
    movabs rax, 0x6c7fbefb885c20e8
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xe94f58d1a959b6b
    movq mm2, rax
    mov m[rip+16], rax
    pmaddwd mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0xba544c90d222dd64
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x69ae1732390848f7
    movq mm2, rax
    mov m[rip+16], rax
    pmaddwd mm1, mm2
    call mix
    movabs rax, 0x7fff7fff7fff7fff
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xf41d4801fe5d85af
    movq mm2, rax
    mov m[rip+16], rax
    pmaddwd mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0xf40fcef08229ea5c
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xa5e72327105b1e06
    movq mm2, rax
    mov m[rip+16], rax
    pmaddwd mm1, mm2
    call mix
    movabs rax, 0x8000000080000000
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x7e97a4e36c517ed9
    movq mm2, rax
    mov m[rip+16], rax
    pmaddwd mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x7fff7fff7fff7fff
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x8000800080008000
    movq mm2, rax
    mov m[rip+16], rax
    pmaddwd mm1, mm2
    call mix
    call show
# pmaddubsw
    xor r15d, r15d
    movabs rax, 0x95a2007ff93c3a10
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x78920d85faec9f2f
    movq mm2, rax
    mov m[rip+16], rax
    pmaddubsw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x0
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x8000000080000000
    movq mm2, rax
    mov m[rip+16], rax
    pmaddubsw mm1, mm2
    call mix
    movabs rax, 0x0
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x336f85ae017d089d
    movq mm2, rax
    mov m[rip+16], rax
    pmaddubsw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x617171b11a2135cd
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xf8246515b0dca5b1
    movq mm2, rax
    mov m[rip+16], rax
    pmaddubsw mm1, mm2
    call mix
    movabs rax, 0xe1e27699f8de4e47
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x80ff7f0001fe5533
    movq mm2, rax
    mov m[rip+16], rax
    pmaddubsw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0xdc28b34024dd9e36
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x2e85f541e3bab4a7
    movq mm2, rax
    mov m[rip+16], rax
    pmaddubsw mm1, mm2
    call mix
    call show
# pcmpeqb
    xor r15d, r15d
    movabs rax, 0x7fff7fff7fff7fff
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x8000000080000000
    movq mm2, rax
    mov m[rip+16], rax
    pcmpeqb mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x817ce8abc0831265
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xfabe33c5506299ec
    movq mm2, rax
    mov m[rip+16], rax
    pcmpeqb mm1, mm2
    call mix
    movabs rax, 0xdc5755c8c5e906f8
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x881421599721b9dc
    movq mm2, rax
    mov m[rip+16], rax
    pcmpeqb mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0xd217a9b17a143ff3
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x7fff7fff7fff7fff
    movq mm2, rax
    mov m[rip+16], rax
    pcmpeqb mm1, mm2
    call mix
    movabs rax, 0xb953ac04d7640dfe
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x7fff7fff7fff7fff
    movq mm2, rax
    mov m[rip+16], rax
    pcmpeqb mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x80ff7f0001fe5533
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xa58ecf86fe03e02f
    movq mm2, rax
    mov m[rip+16], rax
    pcmpeqb mm1, mm2
    call mix
    call show
# pcmpeqw
    xor r15d, r15d
    movabs rax, 0x8923962569b8a8cb
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x93df13cc1dd181ee
    movq mm2, rax
    mov m[rip+16], rax
    pcmpeqw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x48ed7d70b4107ffa
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x146dae20955e8697
    movq mm2, rax
    mov m[rip+16], rax
    pcmpeqw mm1, mm2
    call mix
    movabs rax, 0xb2f46da891e08f4e
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x80ff7f0001fe5533
    movq mm2, rax
    mov m[rip+16], rax
    pcmpeqw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x0
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x82d01f445468d87d
    movq mm2, rax
    mov m[rip+16], rax
    pcmpeqw mm1, mm2
    call mix
    movabs rax, 0x84b09fa9e250106c
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x5f5c7f8effba81e7
    movq mm2, rax
    mov m[rip+16], rax
    pcmpeqw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0xffffffffffffffff
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x8000800080008000
    movq mm2, rax
    mov m[rip+16], rax
    pcmpeqw mm1, mm2
    call mix
    call show
# pcmpeqd
    xor r15d, r15d
    movabs rax, 0x54b800b4518e1dbf
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xc87e96a2e1a1c4f3
    movq mm2, rax
    mov m[rip+16], rax
    pcmpeqd mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x8000000080000000
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x0
    movq mm2, rax
    mov m[rip+16], rax
    pcmpeqd mm1, mm2
    call mix
    movabs rax, 0x4ce4fa354177dd8f
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x64beffe99bd0f959
    movq mm2, rax
    mov m[rip+16], rax
    pcmpeqd mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x4e39a8f111cb8f7c
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x4b51aa567399c4b7
    movq mm2, rax
    mov m[rip+16], rax
    pcmpeqd mm1, mm2
    call mix
    movabs rax, 0x82b4f92873b9ed05
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xffffffffffffffff
    movq mm2, rax
    mov m[rip+16], rax
    pcmpeqd mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x8000000080000000
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x11a09ec592e3ea33
    movq mm2, rax
    mov m[rip+16], rax
    pcmpeqd mm1, mm2
    call mix
    call show
# pcmpgtb
    xor r15d, r15d
    movabs rax, 0x8000000080000000
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x2461b8549834370
    movq mm2, rax
    mov m[rip+16], rax
    pcmpgtb mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0xc701e3e54a6bbb32
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x8000000080000000
    movq mm2, rax
    mov m[rip+16], rax
    pcmpgtb mm1, mm2
    call mix
    movabs rax, 0x0
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x0
    movq mm2, rax
    mov m[rip+16], rax
    pcmpgtb mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0xffffffffffffffff
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x8000800080008000
    movq mm2, rax
    mov m[rip+16], rax
    pcmpgtb mm1, mm2
    call mix
    movabs rax, 0xffffffffffffffff
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xac8b5e90f93d47ef
    movq mm2, rax
    mov m[rip+16], rax
    pcmpgtb mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x903630957e36ef9b
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xf757f7b36873dbb2
    movq mm2, rax
    mov m[rip+16], rax
    pcmpgtb mm1, mm2
    call mix
    call show
# pcmpgtw
    xor r15d, r15d
    movabs rax, 0x776a719244f5cc6d
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x8000000080000000
    movq mm2, rax
    mov m[rip+16], rax
    pcmpgtw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x8000800080008000
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xbded4f81ba296c19
    movq mm2, rax
    mov m[rip+16], rax
    pcmpgtw mm1, mm2
    call mix
    movabs rax, 0x0
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x224ef96b61b180e0
    movq mm2, rax
    mov m[rip+16], rax
    pcmpgtw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x99a4bf741f59dd23
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x80ff7f0001fe5533
    movq mm2, rax
    mov m[rip+16], rax
    pcmpgtw mm1, mm2
    call mix
    movabs rax, 0xe78de6de8bc898c1
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x3882df4b227a10b9
    movq mm2, rax
    mov m[rip+16], rax
    pcmpgtw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0xffffffffffffffff
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xa02e1aa4ee2bb3df
    movq mm2, rax
    mov m[rip+16], rax
    pcmpgtw mm1, mm2
    call mix
    call show
# pcmpgtd
    xor r15d, r15d
    movabs rax, 0x0
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x80ff7f0001fe5533
    movq mm2, rax
    mov m[rip+16], rax
    pcmpgtd mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0xa549294a5e1a5145
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x7fff7fff7fff7fff
    movq mm2, rax
    mov m[rip+16], rax
    pcmpgtd mm1, mm2
    call mix
    movabs rax, 0xf008832ca73c70cb
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x7fff7fff7fff7fff
    movq mm2, rax
    mov m[rip+16], rax
    pcmpgtd mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x80ff7f0001fe5533
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x8000800080008000
    movq mm2, rax
    mov m[rip+16], rax
    pcmpgtd mm1, mm2
    call mix
    movabs rax, 0xffffffffffffffff
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xffffffffffffffff
    movq mm2, rax
    mov m[rip+16], rax
    pcmpgtd mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x1f560f6dd7636704
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x80ff7f0001fe5533
    movq mm2, rax
    mov m[rip+16], rax
    pcmpgtd mm1, mm2
    call mix
    call show
# pminsw
    xor r15d, r15d
    movabs rax, 0x0
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x9c0029062e555334
    movq mm2, rax
    mov m[rip+16], rax
    pminsw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x7fff7fff7fff7fff
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x8000000080000000
    movq mm2, rax
    mov m[rip+16], rax
    pminsw mm1, mm2
    call mix
    movabs rax, 0x9690ff8647e2be98
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x6a6bce7212fb74d2
    movq mm2, rax
    mov m[rip+16], rax
    pminsw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x0
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x2469858e26937fd9
    movq mm2, rax
    mov m[rip+16], rax
    pminsw mm1, mm2
    call mix
    movabs rax, 0x1e8b0f4429d8633
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x190a685be40ec099
    movq mm2, rax
    mov m[rip+16], rax
    pminsw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x483a0b84a53603f9
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x3ad44875005d47c6
    movq mm2, rax
    mov m[rip+16], rax
    pminsw mm1, mm2
    call mix
    call show
# pmaxsw
    xor r15d, r15d
    movabs rax, 0x8f36aa85dffe56a6
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xa8e130f785b80578
    movq mm2, rax
    mov m[rip+16], rax
    pmaxsw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0xd5a731d5f1b2cd1b
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xffffffffffffffff
    movq mm2, rax
    mov m[rip+16], rax
    pmaxsw mm1, mm2
    call mix
    movabs rax, 0x4a7e59daa5d02a7
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x1524b0f1d954b4fe
    movq mm2, rax
    mov m[rip+16], rax
    pmaxsw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x7fff7fff7fff7fff
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x7b0f01cfb9c38c15
    movq mm2, rax
    mov m[rip+16], rax
    pmaxsw mm1, mm2
    call mix
    movabs rax, 0x8000000080000000
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xba5b1d18be31fc46
    movq mm2, rax
    mov m[rip+16], rax
    pmaxsw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0xce4aaea24cc382b0
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x8b4f8e7b4dc5fffd
    movq mm2, rax
    mov m[rip+16], rax
    pmaxsw mm1, mm2
    call mix
    call show
# pminub
    xor r15d, r15d
    movabs rax, 0x80ff7f0001fe5533
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xac14dea135c02310
    movq mm2, rax
    mov m[rip+16], rax
    pminub mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x17c04f66346e727b
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xffffffffffffffff
    movq mm2, rax
    mov m[rip+16], rax
    pminub mm1, mm2
    call mix
    movabs rax, 0x7fff7fff7fff7fff
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xb7bf9e172f524200
    movq mm2, rax
    mov m[rip+16], rax
    pminub mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x979a5cc9463b77ec
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xe7ab4b10c92e9d6c
    movq mm2, rax
    mov m[rip+16], rax
    pminub mm1, mm2
    call mix
    movabs rax, 0xc4873ab744644458
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xeee34b324c3a4f1
    movq mm2, rax
    mov m[rip+16], rax
    pminub mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x8000000080000000
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xffffffffffffffff
    movq mm2, rax
    mov m[rip+16], rax
    pminub mm1, mm2
    call mix
    call show
# pmaxub
    xor r15d, r15d
    movabs rax, 0x4554cc3b27ed7c6
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xca37087fed1d31f5
    movq mm2, rax
    mov m[rip+16], rax
    pmaxub mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x695b7c42d60e563
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x142325a6d4fb0cf
    movq mm2, rax
    mov m[rip+16], rax
    pmaxub mm1, mm2
    call mix
    movabs rax, 0xb35c85d459504b08
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xffffffffffffffff
    movq mm2, rax
    mov m[rip+16], rax
    pmaxub mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0xbb9090a8a7e77f20
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x886da4e57575efd5
    movq mm2, rax
    mov m[rip+16], rax
    pmaxub mm1, mm2
    call mix
    movabs rax, 0xba987ae1fe81ecbf
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x7e8d6c309757661d
    movq mm2, rax
    mov m[rip+16], rax
    pmaxub mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x7fff7fff7fff7fff
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xfb9fbeb714b054d
    movq mm2, rax
    mov m[rip+16], rax
    pmaxub mm1, mm2
    call mix
    call show
# psignb
    xor r15d, r15d
    movabs rax, 0x244362e83532a55d
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x1cf3b0dd7885a690
    movq mm2, rax
    mov m[rip+16], rax
    psignb mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x2fe01fc1be7a09c3
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x80ff7f0001fe5533
    movq mm2, rax
    mov m[rip+16], rax
    psignb mm1, mm2
    call mix
    movabs rax, 0x0
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x8000800080008000
    movq mm2, rax
    mov m[rip+16], rax
    psignb mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x8000800080008000
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x1e815fc5420f1ae0
    movq mm2, rax
    mov m[rip+16], rax
    psignb mm1, mm2
    call mix
    movabs rax, 0x69aefde470dc398c
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x7fff7fff7fff7fff
    movq mm2, rax
    mov m[rip+16], rax
    psignb mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x8000000080000000
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x8395bba0feefcbac
    movq mm2, rax
    mov m[rip+16], rax
    psignb mm1, mm2
    call mix
    call show
# psignw
    xor r15d, r15d
    movabs rax, 0x2700d7235a3e0f7a
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x0
    movq mm2, rax
    mov m[rip+16], rax
    psignw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0xb95f39bb550c8b89
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x1137edb1ec98234d
    movq mm2, rax
    mov m[rip+16], rax
    psignw mm1, mm2
    call mix
    movabs rax, 0xfc5b0388741d04a1
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x5cba841ba1a717ec
    movq mm2, rax
    mov m[rip+16], rax
    psignw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0xaa5562949a8a47e8
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x8000800080008000
    movq mm2, rax
    mov m[rip+16], rax
    psignw mm1, mm2
    call mix
    movabs rax, 0x8000000080000000
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xe2fc8534144bb50
    movq mm2, rax
    mov m[rip+16], rax
    psignw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x43ab3565c6c00708
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x44ba95e206c16b5e
    movq mm2, rax
    mov m[rip+16], rax
    psignw mm1, mm2
    call mix
    call show
# psignd
    xor r15d, r15d
    movabs rax, 0x65b88010eed1af79
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x7fff7fff7fff7fff
    movq mm2, rax
    mov m[rip+16], rax
    psignd mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x0
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x6ba432551c6a7c07
    movq mm2, rax
    mov m[rip+16], rax
    psignd mm1, mm2
    call mix
    movabs rax, 0x843d0e61ec5c2a18
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xffffffffffffffff
    movq mm2, rax
    mov m[rip+16], rax
    psignd mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x7fff7fff7fff7fff
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x2e2c48f769a9cdbe
    movq mm2, rax
    mov m[rip+16], rax
    psignd mm1, mm2
    call mix
    movabs rax, 0x8000800080008000
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x4b045c245b61b49f
    movq mm2, rax
    mov m[rip+16], rax
    psignd mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x6ff67b0bbdddbc9
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xf0caa82ef30e1e5f
    movq mm2, rax
    mov m[rip+16], rax
    psignd mm1, mm2
    call mix
    call show
# pavgb
    xor r15d, r15d
    movabs rax, 0xa76be5fb57565b5b
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x506c3b8e0403e6a9
    movq mm2, rax
    mov m[rip+16], rax
    pavgb mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x0
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x5a8e0c65ff26b9ad
    movq mm2, rax
    mov m[rip+16], rax
    pavgb mm1, mm2
    call mix
    movabs rax, 0xa1fed9249873b9b5
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x7fff7fff7fff7fff
    movq mm2, rax
    mov m[rip+16], rax
    pavgb mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0xf752cef8ad5d255e
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xe40790c3f50e0250
    movq mm2, rax
    mov m[rip+16], rax
    pavgb mm1, mm2
    call mix
    movabs rax, 0x3eca3382629239f5
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x5de65e7ad6faf23b
    movq mm2, rax
    mov m[rip+16], rax
    pavgb mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0xf11c5c861d51912b
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x7fff7fff7fff7fff
    movq mm2, rax
    mov m[rip+16], rax
    pavgb mm1, mm2
    call mix
    call show
# pavgw
    xor r15d, r15d
    movabs rax, 0x76adaaf04f2485f6
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x634229cf3009354d
    movq mm2, rax
    mov m[rip+16], rax
    pavgw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x8000000080000000
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x80ff7f0001fe5533
    movq mm2, rax
    mov m[rip+16], rax
    pavgw mm1, mm2
    call mix
    movabs rax, 0x2e89497c57655994
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xc097aa0113734437
    movq mm2, rax
    mov m[rip+16], rax
    pavgw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x7fff7fff7fff7fff
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xffffffffffffffff
    movq mm2, rax
    mov m[rip+16], rax
    pavgw mm1, mm2
    call mix
    movabs rax, 0x9f809f40c8ad3d9b
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xffffffffffffffff
    movq mm2, rax
    mov m[rip+16], rax
    pavgw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x3c478e95ad8b78d6
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xe50a704b98222c43
    movq mm2, rax
    mov m[rip+16], rax
    pavgw mm1, mm2
    call mix
    call show
# psadbw
    xor r15d, r15d
    movabs rax, 0xef42c9deba1664a
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x0
    movq mm2, rax
    mov m[rip+16], rax
    psadbw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x33b614ee50abd27
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xffffffffffffffff
    movq mm2, rax
    mov m[rip+16], rax
    psadbw mm1, mm2
    call mix
    movabs rax, 0xa50b987ac29e2d16
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xdf819170a7f48ede
    movq mm2, rax
    mov m[rip+16], rax
    psadbw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0xfb22f74f50c2111
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x0
    movq mm2, rax
    mov m[rip+16], rax
    psadbw mm1, mm2
    call mix
    movabs rax, 0xc9b90d39b945fd7f
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xffffffffffffffff
    movq mm2, rax
    mov m[rip+16], rax
    psadbw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x728226b5cca7da4e
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x8000800080008000
    movq mm2, rax
    mov m[rip+16], rax
    psadbw mm1, mm2
    call mix
    call show
# packsswb
    xor r15d, r15d
    movabs rax, 0xdd587845c118079d
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x8000800080008000
    movq mm2, rax
    mov m[rip+16], rax
    packsswb mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x8000000080000000
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xbee71199b91a75
    movq mm2, rax
    mov m[rip+16], rax
    packsswb mm1, mm2
    call mix
    movabs rax, 0x2b305ac519bd56a3
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x8000000080000000
    movq mm2, rax
    mov m[rip+16], rax
    packsswb mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0xc65d890e07dce663
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xbe5064c977341dbb
    movq mm2, rax
    mov m[rip+16], rax
    packsswb mm1, mm2
    call mix
    movabs rax, 0x74d1f5005ca1fbbc
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xd9f10ce21a9c39b4
    movq mm2, rax
    mov m[rip+16], rax
    packsswb mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x25fd19703f276aa4
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x5100405a9002cbfe
    movq mm2, rax
    mov m[rip+16], rax
    packsswb mm1, mm2
    call mix
    call show
# packssdw
    xor r15d, r15d
    movabs rax, 0x12d951e28adf7cd6
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xa08edff60d0c76ec
    movq mm2, rax
    mov m[rip+16], rax
    packssdw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x14fdb12802ab9d9
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xc12f24031b5ab13c
    movq mm2, rax
    mov m[rip+16], rax
    packssdw mm1, mm2
    call mix
    movabs rax, 0x54c2addc14e60ede
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x0
    movq mm2, rax
    mov m[rip+16], rax
    packssdw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x2979336aa5723a2f
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xe5597848c665bfc
    movq mm2, rax
    mov m[rip+16], rax
    packssdw mm1, mm2
    call mix
    movabs rax, 0x37b2c9cdbd8af346
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xbd0d864d43e967ff
    movq mm2, rax
    mov m[rip+16], rax
    packssdw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x8a696738ee764b2c
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x866ab0b86e4e90
    movq mm2, rax
    mov m[rip+16], rax
    packssdw mm1, mm2
    call mix
    call show
# packuswb
    xor r15d, r15d
    movabs rax, 0xffffffffffffffff
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x7fff7fff7fff7fff
    movq mm2, rax
    mov m[rip+16], rax
    packuswb mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x80ff7f0001fe5533
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xffffffffffffffff
    movq mm2, rax
    mov m[rip+16], rax
    packuswb mm1, mm2
    call mix
    movabs rax, 0x53201a767f4edc76
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x4886b96806341205
    movq mm2, rax
    mov m[rip+16], rax
    packuswb mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x0
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x8000800080008000
    movq mm2, rax
    mov m[rip+16], rax
    packuswb mm1, mm2
    call mix
    movabs rax, 0x8000000080000000
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xbd537a7f622724be
    movq mm2, rax
    mov m[rip+16], rax
    packuswb mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x0
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xe883bf381e003e1c
    movq mm2, rax
    mov m[rip+16], rax
    packuswb mm1, mm2
    call mix
    call show
# punpcklbw
    xor r15d, r15d
    movabs rax, 0x1f11c76128c02ff0
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x80ff7f0001fe5533
    movq mm2, rax
    mov m[rip+16], rax
    punpcklbw mm1, dword ptr m[rip+16]
    call mix
    movabs rax, 0x8000000080000000
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xffffffffffffffff
    movq mm2, rax
    mov m[rip+16], rax
    punpcklbw mm1, mm2
    call mix
    movabs rax, 0xdb63ce490c64ef8f
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xffffffffffffffff
    movq mm2, rax
    mov m[rip+16], rax
    punpcklbw mm1, dword ptr m[rip+16]
    call mix
    movabs rax, 0xe8eb896796a359fd
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x80ff7f0001fe5533
    movq mm2, rax
    mov m[rip+16], rax
    punpcklbw mm1, mm2
    call mix
    movabs rax, 0x8000800080008000
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x7fff7fff7fff7fff
    movq mm2, rax
    mov m[rip+16], rax
    punpcklbw mm1, dword ptr m[rip+16]
    call mix
    movabs rax, 0xdfb11508bc9f530a
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x173c1358b1438797
    movq mm2, rax
    mov m[rip+16], rax
    punpcklbw mm1, mm2
    call mix
    call show
# punpcklwd
    xor r15d, r15d
    movabs rax, 0x0
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x8000800080008000
    movq mm2, rax
    mov m[rip+16], rax
    punpcklwd mm1, dword ptr m[rip+16]
    call mix
    movabs rax, 0xce741a814cf5f1fa
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x75599683216d9c83
    movq mm2, rax
    mov m[rip+16], rax
    punpcklwd mm1, mm2
    call mix
    movabs rax, 0x7fff7fff7fff7fff
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x3727314f952766a2
    movq mm2, rax
    mov m[rip+16], rax
    punpcklwd mm1, dword ptr m[rip+16]
    call mix
    movabs rax, 0x8000000080000000
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x7fff7fff7fff7fff
    movq mm2, rax
    mov m[rip+16], rax
    punpcklwd mm1, mm2
    call mix
    movabs rax, 0x80ff7f0001fe5533
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x7fff7fff7fff7fff
    movq mm2, rax
    mov m[rip+16], rax
    punpcklwd mm1, dword ptr m[rip+16]
    call mix
    movabs rax, 0x132f65696daaa401
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xd1a08d1d3dd32ebe
    movq mm2, rax
    mov m[rip+16], rax
    punpcklwd mm1, mm2
    call mix
    call show
# punpckldq
    xor r15d, r15d
    movabs rax, 0x0
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x36d2cfd2c4a5d60f
    movq mm2, rax
    mov m[rip+16], rax
    punpckldq mm1, dword ptr m[rip+16]
    call mix
    movabs rax, 0x3d22a8e08feaf9b
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x4b4cf5fbf59273c0
    movq mm2, rax
    mov m[rip+16], rax
    punpckldq mm1, mm2
    call mix
    movabs rax, 0x8000000080000000
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xf62d222616ccdf09
    movq mm2, rax
    mov m[rip+16], rax
    punpckldq mm1, dword ptr m[rip+16]
    call mix
    movabs rax, 0x102fe6120bb41c98
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xad0beab8a147d40a
    movq mm2, rax
    mov m[rip+16], rax
    punpckldq mm1, mm2
    call mix
    movabs rax, 0x95c37fa58a3ccb35
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xae91866ce8752ece
    movq mm2, rax
    mov m[rip+16], rax
    punpckldq mm1, dword ptr m[rip+16]
    call mix
    movabs rax, 0xf7de2375881f1f8c
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xc6abd55d4d855d11
    movq mm2, rax
    mov m[rip+16], rax
    punpckldq mm1, mm2
    call mix
    call show
# punpckhbw
    xor r15d, r15d
    movabs rax, 0xc1b9e996b48c5895
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x80ff7f0001fe5533
    movq mm2, rax
    mov m[rip+16], rax
    punpckhbw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0xe16d4de776ffa079
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x8000000080000000
    movq mm2, rax
    mov m[rip+16], rax
    punpckhbw mm1, mm2
    call mix
    movabs rax, 0x6929a5aef1bc7e9e
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x8000000080000000
    movq mm2, rax
    mov m[rip+16], rax
    punpckhbw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0xa5c0a7ee2847f421
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xe2c6ac36066b6a43
    movq mm2, rax
    mov m[rip+16], rax
    punpckhbw mm1, mm2
    call mix
    movabs rax, 0xcce0e77d7624bae2
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xffffffffffffffff
    movq mm2, rax
    mov m[rip+16], rax
    punpckhbw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x80ff7f0001fe5533
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xf929d5c5832cb030
    movq mm2, rax
    mov m[rip+16], rax
    punpckhbw mm1, mm2
    call mix
    call show
# punpckhwd
    xor r15d, r15d
    movabs rax, 0x26b86251b7d15764
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x3c6108af6d14d0e1
    movq mm2, rax
    mov m[rip+16], rax
    punpckhwd mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0xa6bd79a7d22520b1
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xcc2e765898bf62f
    movq mm2, rax
    mov m[rip+16], rax
    punpckhwd mm1, mm2
    call mix
    movabs rax, 0x80ff7f0001fe5533
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xb73d22ebcee94223
    movq mm2, rax
    mov m[rip+16], rax
    punpckhwd mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x8000800080008000
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x86b53f708c726f0
    movq mm2, rax
    mov m[rip+16], rax
    punpckhwd mm1, mm2
    call mix
    movabs rax, 0xd4051c6cac980628
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xffffffffffffffff
    movq mm2, rax
    mov m[rip+16], rax
    punpckhwd mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x1a69272ad660d058
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x8000000080000000
    movq mm2, rax
    mov m[rip+16], rax
    punpckhwd mm1, mm2
    call mix
    call show
# punpckhdq
    xor r15d, r15d
    movabs rax, 0x21025ad4f690620
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xfca64c105c3d8153
    movq mm2, rax
    mov m[rip+16], rax
    punpckhdq mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0xe87816e0b4575ba1
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x3e8676273008177c
    movq mm2, rax
    mov m[rip+16], rax
    punpckhdq mm1, mm2
    call mix
    movabs rax, 0xe1db93023088d786
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x0
    movq mm2, rax
    mov m[rip+16], rax
    punpckhdq mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x58b363b072e0cd36
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x807e181657072cc7
    movq mm2, rax
    mov m[rip+16], rax
    punpckhdq mm1, mm2
    call mix
    movabs rax, 0x8c9143d0bc662003
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xfdb7d3dab8886254
    movq mm2, rax
    mov m[rip+16], rax
    punpckhdq mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x8c0d80e5c5c42433
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x9a6409ad3923f73b
    movq mm2, rax
    mov m[rip+16], rax
    punpckhdq mm1, mm2
    call mix
    call show
# pshufb
    xor r15d, r15d
    movabs rax, 0x4577a971544c166c
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x7fff7fff7fff7fff
    movq mm2, rax
    mov m[rip+16], rax
    pshufb mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x92d09e6dc8f0e1b9
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xebe30ef32cc0f886
    movq mm2, rax
    mov m[rip+16], rax
    pshufb mm1, mm2
    call mix
    movabs rax, 0x8d540fb18034f45
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x9303c9632bb381b8
    movq mm2, rax
    mov m[rip+16], rax
    pshufb mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x5a8923b4e0d131fc
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x80ff7f0001fe5533
    movq mm2, rax
    mov m[rip+16], rax
    pshufb mm1, mm2
    call mix
    movabs rax, 0x7fff7fff7fff7fff
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x6ffee3af01945b56
    movq mm2, rax
    mov m[rip+16], rax
    pshufb mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x0
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xf99ab5f6c0effe9c
    movq mm2, rax
    mov m[rip+16], rax
    pshufb mm1, mm2
    call mix
    call show
# phaddw
    xor r15d, r15d
    movabs rax, 0x751be0638197a41b
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x21c9a7083bf92db9
    movq mm2, rax
    mov m[rip+16], rax
    phaddw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0xa91a0ae1ddf79080
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xc896853acd33bd23
    movq mm2, rax
    mov m[rip+16], rax
    phaddw mm1, mm2
    call mix
    movabs rax, 0xad2cd22e95688a6c
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x7604b962fb61d00d
    movq mm2, rax
    mov m[rip+16], rax
    phaddw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x2b8801df12237727
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x565a6a88985b88d6
    movq mm2, rax
    mov m[rip+16], rax
    phaddw mm1, mm2
    call mix
    movabs rax, 0xe18ed30767f50b40
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x668e1fca98cd79f3
    movq mm2, rax
    mov m[rip+16], rax
    phaddw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x67ba4ee0e1b627ea
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xa3dcc062ac663449
    movq mm2, rax
    mov m[rip+16], rax
    phaddw mm1, mm2
    call mix
    call show
# phaddd
    xor r15d, r15d
    movabs rax, 0x8eea6d0a16ac037b
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x834ba1f7b0d637ae
    movq mm2, rax
    mov m[rip+16], rax
    phaddd mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x11092c7509d391bd
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xe1d50ac02a57170f
    movq mm2, rax
    mov m[rip+16], rax
    phaddd mm1, mm2
    call mix
    movabs rax, 0x80ff7f0001fe5533
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xee9661f4b595bb97
    movq mm2, rax
    mov m[rip+16], rax
    phaddd mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0xc48048e18a4cdc3d
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x68237c35d0a62ed
    movq mm2, rax
    mov m[rip+16], rax
    phaddd mm1, mm2
    call mix
    movabs rax, 0x1e42dfc530014289
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x4dda23d43c4e9e00
    movq mm2, rax
    mov m[rip+16], rax
    phaddd mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x563f1f621a9c970c
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x3a2e71c5aacc3c03
    movq mm2, rax
    mov m[rip+16], rax
    phaddd mm1, mm2
    call mix
    call show
# phsubw
    xor r15d, r15d
    movabs rax, 0x7323d99c1a7f535c
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x8a34b97ebf262acb
    movq mm2, rax
    mov m[rip+16], rax
    phsubw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0xaed550a1661c4656
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xa1af470d92594c06
    movq mm2, rax
    mov m[rip+16], rax
    phsubw mm1, mm2
    call mix
    movabs rax, 0x59678d47343a6b6c
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x2ae6bada50ee4a1
    movq mm2, rax
    mov m[rip+16], rax
    phsubw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x1006a7d472d81f14
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x7fff7fff7fff7fff
    movq mm2, rax
    mov m[rip+16], rax
    phsubw mm1, mm2
    call mix
    movabs rax, 0x8000800080008000
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x7fff7fff7fff7fff
    movq mm2, rax
    mov m[rip+16], rax
    phsubw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x80ff7f0001fe5533
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xffbe2cf483665c41
    movq mm2, rax
    mov m[rip+16], rax
    phsubw mm1, mm2
    call mix
    call show
# phsubd
    xor r15d, r15d
    movabs rax, 0x8000800080008000
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xa492ea5b200bdc2
    movq mm2, rax
    mov m[rip+16], rax
    phsubd mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0xcd232969ba961bf
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xaf8fb1128ca714d7
    movq mm2, rax
    mov m[rip+16], rax
    phsubd mm1, mm2
    call mix
    movabs rax, 0x8000000080000000
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x7fff7fff7fff7fff
    movq mm2, rax
    mov m[rip+16], rax
    phsubd mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x252ef29ad5cb688d
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x8000800080008000
    movq mm2, rax
    mov m[rip+16], rax
    phsubd mm1, mm2
    call mix
    movabs rax, 0xdaafbdacc0a11920
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x8000000080000000
    movq mm2, rax
    mov m[rip+16], rax
    phsubd mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x3126576507ec3ca0
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x7fff7fff7fff7fff
    movq mm2, rax
    mov m[rip+16], rax
    phsubd mm1, mm2
    call mix
    call show
# phaddsw
    xor r15d, r15d
    movabs rax, 0xe0f7dae01091c54c
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x8249c7c5c720284c
    movq mm2, rax
    mov m[rip+16], rax
    phaddsw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0xd27e08488926c08d
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x8000000080000000
    movq mm2, rax
    mov m[rip+16], rax
    phaddsw mm1, mm2
    call mix
    movabs rax, 0xacb03627aae01d67
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xa8e2c32864c111a8
    movq mm2, rax
    mov m[rip+16], rax
    phaddsw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0xbf7644945e240d04
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xb49cc083e0dd3286
    movq mm2, rax
    mov m[rip+16], rax
    phaddsw mm1, mm2
    call mix
    movabs rax, 0x8000000080000000
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x16a00775a929e788
    movq mm2, rax
    mov m[rip+16], rax
    phaddsw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x4a40b7aae81087b4
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x6389ad6e80db6928
    movq mm2, rax
    mov m[rip+16], rax
    phaddsw mm1, mm2
    call mix
    call show
# phsubsw
    xor r15d, r15d
    movabs rax, 0xdd6362b95842553
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x8000000080000000
    movq mm2, rax
    mov m[rip+16], rax
    phsubsw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x8000800080008000
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x71ed7897b6b862ab
    movq mm2, rax
    mov m[rip+16], rax
    phsubsw mm1, mm2
    call mix
    movabs rax, 0x853521695f24ff8
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xac52e4d9a64ed58
    movq mm2, rax
    mov m[rip+16], rax
    phsubsw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x481af92e26d4b066
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xba9ea5d78403d478
    movq mm2, rax
    mov m[rip+16], rax
    phsubsw mm1, mm2
    call mix
    movabs rax, 0x7fff7fff7fff7fff
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x7fff7fff7fff7fff
    movq mm2, rax
    mov m[rip+16], rax
    phsubsw mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0xb753eb0fa0f7e931
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x0
    movq mm2, rax
    mov m[rip+16], rax
    phsubsw mm1, mm2
    call mix
    call show
# pand
    xor r15d, r15d
    movabs rax, 0x45a148fafc9a2113
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x939330a3d581d98
    movq mm2, rax
    mov m[rip+16], rax
    pand mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0xc8228425214d8e8d
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x21dca02b33e22f0
    movq mm2, rax
    mov m[rip+16], rax
    pand mm1, mm2
    call mix
    movabs rax, 0xb7ae6cffb5ec22c
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x38cf474c6c9a33e3
    movq mm2, rax
    mov m[rip+16], rax
    pand mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0xfe5d7293cc7358c0
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x7fff7fff7fff7fff
    movq mm2, rax
    mov m[rip+16], rax
    pand mm1, mm2
    call mix
    movabs rax, 0xf41f03143bbda9d
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x0
    movq mm2, rax
    mov m[rip+16], rax
    pand mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0xf2b359421e64e8cf
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xbe028169276c9249
    movq mm2, rax
    mov m[rip+16], rax
    pand mm1, mm2
    call mix
    call show
# pandn
    xor r15d, r15d
    movabs rax, 0xd9229ebd3fffe92e
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x7fff7fff7fff7fff
    movq mm2, rax
    mov m[rip+16], rax
    pandn mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0xffffffffffffffff
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x5fab2bd0ff22eb96
    movq mm2, rax
    mov m[rip+16], rax
    pandn mm1, mm2
    call mix
    movabs rax, 0x8a43b4857e6e33e1
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x65ebdc1d835c825d
    movq mm2, rax
    mov m[rip+16], rax
    pandn mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x0
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x7fff7fff7fff7fff
    movq mm2, rax
    mov m[rip+16], rax
    pandn mm1, mm2
    call mix
    movabs rax, 0xd5e53d7fb92046ad
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xffffffffffffffff
    movq mm2, rax
    mov m[rip+16], rax
    pandn mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x80ff7f0001fe5533
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x77bd655aaa1d6ab3
    movq mm2, rax
    mov m[rip+16], rax
    pandn mm1, mm2
    call mix
    call show
# por
    xor r15d, r15d
    movabs rax, 0x0
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x80ff7f0001fe5533
    movq mm2, rax
    mov m[rip+16], rax
    por mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0xb3cb0d1562ed87c8
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x80ff7f0001fe5533
    movq mm2, rax
    mov m[rip+16], rax
    por mm1, mm2
    call mix
    movabs rax, 0x3fb453cb1ee4c603
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xe25ce6478995c45
    movq mm2, rax
    mov m[rip+16], rax
    por mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0xc6f3bcb39a3f3d3b
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x8000000080000000
    movq mm2, rax
    mov m[rip+16], rax
    por mm1, mm2
    call mix
    movabs rax, 0xf8728b01725dfa14
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x7fff7fff7fff7fff
    movq mm2, rax
    mov m[rip+16], rax
    por mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0xd49f12498445b1f5
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x7fff7fff7fff7fff
    movq mm2, rax
    mov m[rip+16], rax
    por mm1, mm2
    call mix
    call show
# pxor
    xor r15d, r15d
    movabs rax, 0x80ff7f0001fe5533
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x2c903b09ec104b69
    movq mm2, rax
    mov m[rip+16], rax
    pxor mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0xdf74d6adfad203d1
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xbdbea09ad45a723e
    movq mm2, rax
    mov m[rip+16], rax
    pxor mm1, mm2
    call mix
    movabs rax, 0x393ae98b19d596e
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x8000800080008000
    movq mm2, rax
    mov m[rip+16], rax
    pxor mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x8000800080008000
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x4432a21b2bf7c5e
    movq mm2, rax
    mov m[rip+16], rax
    pxor mm1, mm2
    call mix
    movabs rax, 0x941fa4c32d181501
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x5727bbe876859365
    movq mm2, rax
    mov m[rip+16], rax
    pxor mm1, qword ptr m[rip+16]
    call mix
    movabs rax, 0x79a0b9442889450b
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x4402ab6bd4cf9fb6
    movq mm2, rax
    mov m[rip+16], rax
    pxor mm1, mm2
    call mix
    call show
# pabsb
    xor r15d, r15d
    movabs rax, 0xc13b9ee713fb63f2
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x720788396b8d762a
    movq mm2, rax
    mov m[rip+16], rax
    pabsb mm1, mm2
    call mix
    movabs rax, 0xf02663fb58bbe4eb
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x8000000080000000
    movq mm2, rax
    mov m[rip+16], rax
    pabsb mm1, mm2
    call mix
    movabs rax, 0xc311805eaf4aab64
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xb1b1aad4c326e0af
    movq mm2, rax
    mov m[rip+16], rax
    pabsb mm1, mm2
    call mix
    movabs rax, 0x14e495f6ad467770
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x7fff7fff7fff7fff
    movq mm2, rax
    mov m[rip+16], rax
    pabsb mm1, mm2
    call mix
    movabs rax, 0x276486082b7ed8be
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xef70181b45000a77
    movq mm2, rax
    mov m[rip+16], rax
    pabsb mm1, mm2
    call mix
    movabs rax, 0x0
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x3f6a872316abfae1
    movq mm2, rax
    mov m[rip+16], rax
    pabsb mm1, mm2
    call mix
    call show
# pabsw
    xor r15d, r15d
    movabs rax, 0x5444a52132252649
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xffffffffffffffff
    movq mm2, rax
    mov m[rip+16], rax
    pabsw mm1, mm2
    call mix
    movabs rax, 0x19bfc35592c4ebf8
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x1de9621c3d02efb6
    movq mm2, rax
    mov m[rip+16], rax
    pabsw mm1, mm2
    call mix
    movabs rax, 0xc8614769ad780c00
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x52be6acfeb78e92f
    movq mm2, rax
    mov m[rip+16], rax
    pabsw mm1, mm2
    call mix
    movabs rax, 0x7fff7fff7fff7fff
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x87ce590d2d07c200
    movq mm2, rax
    mov m[rip+16], rax
    pabsw mm1, mm2
    call mix
    movabs rax, 0xffffffffffffffff
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x8000800080008000
    movq mm2, rax
    mov m[rip+16], rax
    pabsw mm1, mm2
    call mix
    movabs rax, 0xcb1a9050c91b9a5f
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xd9d1076951f752e
    movq mm2, rax
    mov m[rip+16], rax
    pabsw mm1, mm2
    call mix
    call show
# pabsd
    xor r15d, r15d
    movabs rax, 0x80ff7f0001fe5533
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x80ff7f0001fe5533
    movq mm2, rax
    mov m[rip+16], rax
    pabsd mm1, mm2
    call mix
    movabs rax, 0xa36754cb8b31e673
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x5a48f819a9cde542
    movq mm2, rax
    mov m[rip+16], rax
    pabsd mm1, mm2
    call mix
    movabs rax, 0x26aef6cf04836129
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x5821aa5b7084ab0a
    movq mm2, rax
    mov m[rip+16], rax
    pabsd mm1, mm2
    call mix
    movabs rax, 0x911bae3b8a822e70
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xeb85a34729c6d05e
    movq mm2, rax
    mov m[rip+16], rax
    pabsd mm1, mm2
    call mix
    movabs rax, 0xdd45c549243c0e65
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xd3ecdc84d868668b
    movq mm2, rax
    mov m[rip+16], rax
    pabsd mm1, mm2
    call mix
    movabs rax, 0x80ff7f0001fe5533
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x50e18657969d458b
    movq mm2, rax
    mov m[rip+16], rax
    pabsd mm1, mm2
    call mix
    call show
# psllw
    xor r15d, r15d
    movabs rax, 0xf10693aaa5e46901
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x0
    movq mm2, rax
    mov m[rip+16], rax
    psllw mm1, 1
    mov eax, 0
    movd mm3, eax
    psllw mm2, mm3
    call mix
    movabs rax, 0x0
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xa56635f913bfa0d8
    movq mm2, rax
    mov m[rip+16], rax
    psllw mm1, 7
    mov eax, 3
    movd mm3, eax
    psllw mm2, mm3
    call mix
    movabs rax, 0x80ff7f0001fe5533
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x8000800080008000
    movq mm2, rax
    mov m[rip+16], rax
    psllw mm1, 15
    mov eax, 17
    movd mm3, eax
    psllw mm2, mm3
    call mix
    movabs rax, 0x8000800080008000
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x8000800080008000
    movq mm2, rax
    mov m[rip+16], rax
    psllw mm1, 16
    mov eax, 33
    movd mm3, eax
    psllw mm2, mm3
    call mix
    movabs rax, 0x78fdc7a65d0aa9b0
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x16ccb09d1c342b07
    movq mm2, rax
    mov m[rip+16], rax
    psllw mm1, 31
    mov eax, 64
    movd mm3, eax
    psllw mm2, mm3
    call mix
    movabs rax, 0x506860f4aae32e88
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x58aa5254dcda94c1
    movq mm2, rax
    mov m[rip+16], rax
    psllw mm1, 63
    mov eax, 9
    movd mm3, eax
    psllw mm2, mm3
    call mix
    call show
# pslld
    xor r15d, r15d
    movabs rax, 0x7a798e7f5f7316d9
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x0
    movq mm2, rax
    mov m[rip+16], rax
    pslld mm1, 1
    mov eax, 0
    movd mm3, eax
    pslld mm2, mm3
    call mix
    movabs rax, 0xa4b5ba8ec946541b
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xb8510adfd3565320
    movq mm2, rax
    mov m[rip+16], rax
    pslld mm1, 7
    mov eax, 3
    movd mm3, eax
    pslld mm2, mm3
    call mix
    movabs rax, 0x0
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xc7648621f2847e3d
    movq mm2, rax
    mov m[rip+16], rax
    pslld mm1, 15
    mov eax, 17
    movd mm3, eax
    pslld mm2, mm3
    call mix
    movabs rax, 0x45f3060ed665d4e8
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x15a9e78d79a4f999
    movq mm2, rax
    mov m[rip+16], rax
    pslld mm1, 16
    mov eax, 33
    movd mm3, eax
    pslld mm2, mm3
    call mix
    movabs rax, 0x9463edf3bd896350
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x57596d87b43ddec1
    movq mm2, rax
    mov m[rip+16], rax
    pslld mm1, 31
    mov eax, 64
    movd mm3, eax
    pslld mm2, mm3
    call mix
    movabs rax, 0xefc6b3c496226722
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x3701e95223007ebb
    movq mm2, rax
    mov m[rip+16], rax
    pslld mm1, 63
    mov eax, 9
    movd mm3, eax
    pslld mm2, mm3
    call mix
    call show
# psllq
    xor r15d, r15d
    movabs rax, 0xeef9246015a26351
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x7fff7fff7fff7fff
    movq mm2, rax
    mov m[rip+16], rax
    psllq mm1, 1
    mov eax, 0
    movd mm3, eax
    psllq mm2, mm3
    call mix
    movabs rax, 0x2d46039791eae147
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x504c94b0b0ccfef6
    movq mm2, rax
    mov m[rip+16], rax
    psllq mm1, 7
    mov eax, 3
    movd mm3, eax
    psllq mm2, mm3
    call mix
    movabs rax, 0xd374c3e310f686eb
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xe3164b8c83c705c2
    movq mm2, rax
    mov m[rip+16], rax
    psllq mm1, 15
    mov eax, 17
    movd mm3, eax
    psllq mm2, mm3
    call mix
    movabs rax, 0x8000000080000000
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xa654227480cb0102
    movq mm2, rax
    mov m[rip+16], rax
    psllq mm1, 16
    mov eax, 33
    movd mm3, eax
    psllq mm2, mm3
    call mix
    movabs rax, 0x1843522a85ed47bd
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x3ab485b3caf24113
    movq mm2, rax
    mov m[rip+16], rax
    psllq mm1, 31
    mov eax, 64
    movd mm3, eax
    psllq mm2, mm3
    call mix
    movabs rax, 0xffffffffffffffff
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x80ff7f0001fe5533
    movq mm2, rax
    mov m[rip+16], rax
    psllq mm1, 63
    mov eax, 9
    movd mm3, eax
    psllq mm2, mm3
    call mix
    call show
# psrlw
    xor r15d, r15d
    movabs rax, 0xa0e9a845bee03e81
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x85eaecd72ffa04aa
    movq mm2, rax
    mov m[rip+16], rax
    psrlw mm1, 1
    mov eax, 0
    movd mm3, eax
    psrlw mm2, mm3
    call mix
    movabs rax, 0x48e048138d54f0d0
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x8397f052d9ffc73b
    movq mm2, rax
    mov m[rip+16], rax
    psrlw mm1, 7
    mov eax, 3
    movd mm3, eax
    psrlw mm2, mm3
    call mix
    movabs rax, 0x80ff7f0001fe5533
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xffffffffffffffff
    movq mm2, rax
    mov m[rip+16], rax
    psrlw mm1, 15
    mov eax, 17
    movd mm3, eax
    psrlw mm2, mm3
    call mix
    movabs rax, 0x7ac03b0730a66cf6
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xb0b3de56773c2654
    movq mm2, rax
    mov m[rip+16], rax
    psrlw mm1, 16
    mov eax, 33
    movd mm3, eax
    psrlw mm2, mm3
    call mix
    movabs rax, 0x3ccda35b88d64940
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x80ff7f0001fe5533
    movq mm2, rax
    mov m[rip+16], rax
    psrlw mm1, 31
    mov eax, 64
    movd mm3, eax
    psrlw mm2, mm3
    call mix
    movabs rax, 0x8000000080000000
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xd50aa4aadc97849c
    movq mm2, rax
    mov m[rip+16], rax
    psrlw mm1, 63
    mov eax, 9
    movd mm3, eax
    psrlw mm2, mm3
    call mix
    call show
# psrld
    xor r15d, r15d
    movabs rax, 0xffffffffffffffff
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x626173ea701da50d
    movq mm2, rax
    mov m[rip+16], rax
    psrld mm1, 1
    mov eax, 0
    movd mm3, eax
    psrld mm2, mm3
    call mix
    movabs rax, 0x8000800080008000
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xffffffffffffffff
    movq mm2, rax
    mov m[rip+16], rax
    psrld mm1, 7
    mov eax, 3
    movd mm3, eax
    psrld mm2, mm3
    call mix
    movabs rax, 0x0
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x1b8f2323e26b0a53
    movq mm2, rax
    mov m[rip+16], rax
    psrld mm1, 15
    mov eax, 17
    movd mm3, eax
    psrld mm2, mm3
    call mix
    movabs rax, 0x7aac1078bb26daad
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xffffffffffffffff
    movq mm2, rax
    mov m[rip+16], rax
    psrld mm1, 16
    mov eax, 33
    movd mm3, eax
    psrld mm2, mm3
    call mix
    movabs rax, 0xa1c3a6040f0dc339
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x80ff7f0001fe5533
    movq mm2, rax
    mov m[rip+16], rax
    psrld mm1, 31
    mov eax, 64
    movd mm3, eax
    psrld mm2, mm3
    call mix
    movabs rax, 0xda28d1e08a9d45bf
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x8000000080000000
    movq mm2, rax
    mov m[rip+16], rax
    psrld mm1, 63
    mov eax, 9
    movd mm3, eax
    psrld mm2, mm3
    call mix
    call show
# psrlq
    xor r15d, r15d
    movabs rax, 0x80ff7f0001fe5533
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xe45ee5d37b2c7416
    movq mm2, rax
    mov m[rip+16], rax
    psrlq mm1, 1
    mov eax, 0
    movd mm3, eax
    psrlq mm2, mm3
    call mix
    movabs rax, 0x56c3c2c8718b5aeb
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x5db0c380d12b8fd5
    movq mm2, rax
    mov m[rip+16], rax
    psrlq mm1, 7
    mov eax, 3
    movd mm3, eax
    psrlq mm2, mm3
    call mix
    movabs rax, 0x85162322ab195b2a
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x65a55fc362a71f80
    movq mm2, rax
    mov m[rip+16], rax
    psrlq mm1, 15
    mov eax, 17
    movd mm3, eax
    psrlq mm2, mm3
    call mix
    movabs rax, 0x8000000080000000
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x3661e75c5cfa0f06
    movq mm2, rax
    mov m[rip+16], rax
    psrlq mm1, 16
    mov eax, 33
    movd mm3, eax
    psrlq mm2, mm3
    call mix
    movabs rax, 0x4ad240f1fcd47f25
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x0
    movq mm2, rax
    mov m[rip+16], rax
    psrlq mm1, 31
    mov eax, 64
    movd mm3, eax
    psrlq mm2, mm3
    call mix
    movabs rax, 0x7fff7fff7fff7fff
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x2b742597e46a158a
    movq mm2, rax
    mov m[rip+16], rax
    psrlq mm1, 63
    mov eax, 9
    movd mm3, eax
    psrlq mm2, mm3
    call mix
    call show
# psraw
    xor r15d, r15d
    movabs rax, 0x8000000080000000
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x74e46741f0d81b2b
    movq mm2, rax
    mov m[rip+16], rax
    psraw mm1, 1
    mov eax, 0
    movd mm3, eax
    psraw mm2, mm3
    call mix
    movabs rax, 0x6b7146304e7f9bb1
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x0
    movq mm2, rax
    mov m[rip+16], rax
    psraw mm1, 7
    mov eax, 3
    movd mm3, eax
    psraw mm2, mm3
    call mix
    movabs rax, 0xb1ceb5d338b69b8f
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x80ff7f0001fe5533
    movq mm2, rax
    mov m[rip+16], rax
    psraw mm1, 15
    mov eax, 17
    movd mm3, eax
    psraw mm2, mm3
    call mix
    movabs rax, 0x8000800080008000
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x8000800080008000
    movq mm2, rax
    mov m[rip+16], rax
    psraw mm1, 16
    mov eax, 33
    movd mm3, eax
    psraw mm2, mm3
    call mix
    movabs rax, 0xd25e47e3a0e78857
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x7fff7fff7fff7fff
    movq mm2, rax
    mov m[rip+16], rax
    psraw mm1, 31
    mov eax, 64
    movd mm3, eax
    psraw mm2, mm3
    call mix
    movabs rax, 0x7fff7fff7fff7fff
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xdd00c675d05990b3
    movq mm2, rax
    mov m[rip+16], rax
    psraw mm1, 63
    mov eax, 9
    movd mm3, eax
    psraw mm2, mm3
    call mix
    call show
# psrad
    xor r15d, r15d
    movabs rax, 0xccccc260746b9412
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x7739e9bfa9ebcdb9
    movq mm2, rax
    mov m[rip+16], rax
    psrad mm1, 1
    mov eax, 0
    movd mm3, eax
    psrad mm2, mm3
    call mix
    movabs rax, 0xfdc43c7b619eec08
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xb9098cca7cff404c
    movq mm2, rax
    mov m[rip+16], rax
    psrad mm1, 7
    mov eax, 3
    movd mm3, eax
    psrad mm2, mm3
    call mix
    movabs rax, 0x9c032c3e4551971f
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x8000800080008000
    movq mm2, rax
    mov m[rip+16], rax
    psrad mm1, 15
    mov eax, 17
    movd mm3, eax
    psrad mm2, mm3
    call mix
    movabs rax, 0xf2df52eab495d9b6
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xe2dd8898f43da2af
    movq mm2, rax
    mov m[rip+16], rax
    psrad mm1, 16
    mov eax, 33
    movd mm3, eax
    psrad mm2, mm3
    call mix
    movabs rax, 0xbe379145feff9cab
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x7b0617d1ffa9c5c2
    movq mm2, rax
    mov m[rip+16], rax
    psrad mm1, 31
    mov eax, 64
    movd mm3, eax
    psrad mm2, mm3
    call mix
    movabs rax, 0xc46311bb079dc204
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x2aa378ed535d4ef
    movq mm2, rax
    mov m[rip+16], rax
    psrad mm1, 63
    mov eax, 9
    movd mm3, eax
    psrad mm2, mm3
    call mix
    call show
# palignr
    xor r15d, r15d
    movabs rax, 0xffffffffffffffff
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xf228c44fe0991810
    movq mm2, rax
    mov m[rip+16], rax
    palignr mm1, mm2, 0
    call mix
    movabs rax, 0x8000800080008000
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xdb980db62a4305ea
    movq mm2, rax
    mov m[rip+16], rax
    palignr mm1, mm2, 3
    call mix
    movabs rax, 0x6beafc97d1b3dcfe
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x28099ef19da19852
    movq mm2, rax
    mov m[rip+16], rax
    palignr mm1, mm2, 8
    call mix
    movabs rax, 0x80ff7f0001fe5533
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xffffffffffffffff
    movq mm2, rax
    mov m[rip+16], rax
    palignr mm1, mm2, 11
    call mix
    movabs rax, 0xc2a0337b03249483
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x8000800080008000
    movq mm2, rax
    mov m[rip+16], rax
    palignr mm1, mm2, 15
    call mix
    movabs rax, 0x75c44ccf7d195e34
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x69fbfa70db696c6d
    movq mm2, rax
    mov m[rip+16], rax
    palignr mm1, mm2, 16
    call mix
    call show
# pshufw
    xor r15d, r15d
    movabs rax, 0xb5c2a1bbd911af1f
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x18a237337007df95
    movq mm2, rax
    mov m[rip+16], rax
    pshufw mm1, mm2, 0
    call mix
    movabs rax, 0x53b012379c1d63f1
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xe7a97e84e301db73
    movq mm2, rax
    mov m[rip+16], rax
    pshufw mm1, mm2, 47
    call mix
    movabs rax, 0x7fff7fff7fff7fff
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x8000800080008000
    movq mm2, rax
    mov m[rip+16], rax
    pshufw mm1, mm2, 94
    call mix
    movabs rax, 0xe976bc5dea1c4712
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xeaa4c9c81de036ce
    movq mm2, rax
    mov m[rip+16], rax
    pshufw mm1, mm2, 141
    call mix
    movabs rax, 0xffffffffffffffff
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x0
    movq mm2, rax
    mov m[rip+16], rax
    pshufw mm1, mm2, 188
    call mix
    movabs rax, 0xd4cc5da663e6e123
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x80ff7f0001fe5533
    movq mm2, rax
    mov m[rip+16], rax
    pshufw mm1, mm2, 235
    call mix
    call show
# insert
    xor r15d, r15d
    movabs rax, 0x0
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x4bb0d421f87018c0
    movq mm2, rax
    mov m[rip+16], rax
    mov eax, 0
    pinsrw mm1, eax, 0
    pinsrw mm2, word ptr m[rip+8], 1
    call mix
    movabs rax, 0x50422e349e5bed97
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x0
    movq mm2, rax
    mov m[rip+16], rax
    mov eax, 7777
    pinsrw mm1, eax, 1
    pinsrw mm2, word ptr m[rip+8], 2
    call mix
    movabs rax, 0x613fc63d614c30e9
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xef8929a548ac3a32
    movq mm2, rax
    mov m[rip+16], rax
    mov eax, 15554
    pinsrw mm1, eax, 2
    pinsrw mm2, word ptr m[rip+8], 3
    call mix
    movabs rax, 0xb60f4611add8752d
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x381ec23dbce350c7
    movq mm2, rax
    mov m[rip+16], rax
    mov eax, 23331
    pinsrw mm1, eax, 3
    pinsrw mm2, word ptr m[rip+8], 4
    call mix
    movabs rax, 0x20276fd6516819cb
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x8f53419020553287
    movq mm2, rax
    mov m[rip+16], rax
    mov eax, 31108
    pinsrw mm1, eax, 4
    pinsrw mm2, word ptr m[rip+8], 5
    call mix
    movabs rax, 0x8000800080008000
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xb1ad12992069e80b
    movq mm2, rax
    mov m[rip+16], rax
    mov eax, 38885
    pinsrw mm1, eax, 5
    pinsrw mm2, word ptr m[rip+8], 6
    call mix
    call show
# extract
    xor r15d, r15d
    movabs rax, 0x59ba74d87f9e0132
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xf6329cee7fd9079e
    movq mm2, rax
    mov m[rip+16], rax
    pextrw eax, mm1, 0
    add r15, rax
    pmovmskb eax, mm2
    add r15, rax
    call mix
    movabs rax, 0xad07594fc713503b
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x51bbdeb5d1edf8cd
    movq mm2, rax
    mov m[rip+16], rax
    pextrw eax, mm1, 1
    add r15, rax
    pmovmskb eax, mm2
    add r15, rax
    call mix
    movabs rax, 0x5e517f03e80cc7dc
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x3011f5ffb13a88f0
    movq mm2, rax
    mov m[rip+16], rax
    pextrw eax, mm1, 2
    add r15, rax
    pmovmskb eax, mm2
    add r15, rax
    call mix
    movabs rax, 0xbd36c115b23ffe5f
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xc3ed02f1b2edb7d6
    movq mm2, rax
    mov m[rip+16], rax
    pextrw eax, mm1, 3
    add r15, rax
    pmovmskb eax, mm2
    add r15, rax
    call mix
    movabs rax, 0x6b7e3be003034794
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xe3a7ee045296e78f
    movq mm2, rax
    mov m[rip+16], rax
    pextrw eax, mm1, 4
    add r15, rax
    pmovmskb eax, mm2
    add r15, rax
    call mix
    movabs rax, 0x0
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x93acd01308a3035
    movq mm2, rax
    mov m[rip+16], rax
    pextrw eax, mm1, 5
    add r15, rax
    pmovmskb eax, mm2
    add r15, rax
    call mix
    call show
# moves
    xor r15d, r15d
    movabs rax, 0x8000000080000000
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xffffffffffffffff
    movq mm2, rax
    mov m[rip+16], rax
    movd eax, mm1
    add r15, rax
    movq rax, mm2
    add r15, rax
    movq mm1, mm2
    movd mm2, dword ptr m[rip+8]
    movntq m[rip+8], mm1
    movq mm1, m[rip+8]
    movq2dq xmm3, mm1
    movdq2q mm2, xmm3
    call mix
    movabs rax, 0xb8d91afdd642d59f
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x6d0c1c4b12c715eb
    movq mm2, rax
    mov m[rip+16], rax
    movd eax, mm1
    add r15, rax
    movq rax, mm2
    add r15, rax
    movq mm1, mm2
    movd mm2, dword ptr m[rip+8]
    movntq m[rip+8], mm1
    movq mm1, m[rip+8]
    movq2dq xmm3, mm1
    movdq2q mm2, xmm3
    call mix
    movabs rax, 0x80ff7f0001fe5533
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x93b1afd30c7db4bd
    movq mm2, rax
    mov m[rip+16], rax
    movd eax, mm1
    add r15, rax
    movq rax, mm2
    add r15, rax
    movq mm1, mm2
    movd mm2, dword ptr m[rip+8]
    movntq m[rip+8], mm1
    movq mm1, m[rip+8]
    movq2dq xmm3, mm1
    movdq2q mm2, xmm3
    call mix
    movabs rax, 0xd7862f757bd9af92
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x80ff7f0001fe5533
    movq mm2, rax
    mov m[rip+16], rax
    movd eax, mm1
    add r15, rax
    movq rax, mm2
    add r15, rax
    movq mm1, mm2
    movd mm2, dword ptr m[rip+8]
    movntq m[rip+8], mm1
    movq mm1, m[rip+8]
    movq2dq xmm3, mm1
    movdq2q mm2, xmm3
    call mix
    movabs rax, 0xb4659f6a2d939714
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xd16efab9aaf7c2b1
    movq mm2, rax
    mov m[rip+16], rax
    movd eax, mm1
    add r15, rax
    movq rax, mm2
    add r15, rax
    movq mm1, mm2
    movd mm2, dword ptr m[rip+8]
    movntq m[rip+8], mm1
    movq mm1, m[rip+8]
    movq2dq xmm3, mm1
    movdq2q mm2, xmm3
    call mix
    movabs rax, 0x57c3a1ebbbcbc87d
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xd4f0d128c8344c3f
    movq mm2, rax
    mov m[rip+16], rax
    movd eax, mm1
    add r15, rax
    movq rax, mm2
    add r15, rax
    movq mm1, mm2
    movd mm2, dword ptr m[rip+8]
    movntq m[rip+8], mm1
    movq mm1, m[rip+8]
    movq2dq xmm3, mm1
    movdq2q mm2, xmm3
    call mix
    call show
# maskmovq
    xor r15d, r15d
    movabs rax, 0xfeb1620263fc6ad6
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x40f7785da34c4098
    movq mm2, rax
    mov m[rip+16], rax
    lea rdi, m[rip+24]
    maskmovq mm1, mm2
    movq mm1, m[rip+24]
    call mix
    movabs rax, 0x7d69af0ad039f149
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x6bd2b0dd728989e7
    movq mm2, rax
    mov m[rip+16], rax
    lea rdi, m[rip+24]
    maskmovq mm1, mm2
    movq mm1, m[rip+24]
    call mix
    movabs rax, 0xdb2c3bb97f5545e
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x0
    movq mm2, rax
    mov m[rip+16], rax
    lea rdi, m[rip+24]
    maskmovq mm1, mm2
    movq mm1, m[rip+24]
    call mix
    movabs rax, 0x8000800080008000
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x85468d7537bc49f4
    movq mm2, rax
    mov m[rip+16], rax
    lea rdi, m[rip+24]
    maskmovq mm1, mm2
    movq mm1, m[rip+24]
    call mix
    movabs rax, 0x8000000080000000
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x0
    movq mm2, rax
    mov m[rip+16], rax
    lea rdi, m[rip+24]
    maskmovq mm1, mm2
    movq mm1, m[rip+24]
    call mix
    movabs rax, 0xb66da2f2fc90073c
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x8000000080000000
    movq mm2, rax
    mov m[rip+16], rax
    lea rdi, m[rip+24]
    maskmovq mm1, mm2
    movq mm1, m[rip+24]
    call mix
    call show
# convert
    xor r15d, r15d
    movabs rax, 0x6aeabb8fd14efecf
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xffffffffffffffff
    movq mm2, rax
    mov m[rip+16], rax
    mov eax, 1069547520
    movd xmm1, eax
    cvtpi2ps xmm0, mm1
    movq rax, xmm0
    add r15, rax
    cvtpi2pd xmm2, mm2
    movq rax, xmm2
    add r15, rax
    cvtps2pi mm1, xmm1
    cvttpd2pi mm2, xmm2
    call mix
    movabs rax, 0x8000000080000000
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x2e595df222b4690d
    movq mm2, rax
    mov m[rip+16], rax
    mov eax, 3223322624
    movd xmm1, eax
    cvtpi2ps xmm0, mm1
    movq rax, xmm0
    add r15, rax
    cvtpi2pd xmm2, mm2
    movq rax, xmm2
    add r15, rax
    cvtps2pi mm1, xmm1
    cvttpd2pi mm2, xmm2
    call mix
    movabs rax, 0x76493e2a0ca8c451
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xf4c3737d67f8fb78
    movq mm2, rax
    mov m[rip+16], rax
    mov eax, 1325400064
    movd xmm1, eax
    cvtpi2ps xmm0, mm1
    movq rax, xmm0
    add r15, rax
    cvtpi2pd xmm2, mm2
    movq rax, xmm2
    add r15, rax
    cvtps2pi mm1, xmm1
    cvttpd2pi mm2, xmm2
    call mix
    movabs rax, 0x80ff7f0001fe5533
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xfed5054d1c932d37
    movq mm2, rax
    mov m[rip+16], rax
    mov eax, 3223322624
    movd xmm1, eax
    cvtpi2ps xmm0, mm1
    movq rax, xmm0
    add r15, rax
    cvtpi2pd xmm2, mm2
    movq rax, xmm2
    add r15, rax
    cvtps2pi mm1, xmm1
    cvttpd2pi mm2, xmm2
    call mix
    movabs rax, 0xbb21c2a9b49e5fd8
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xe209df164b91721
    movq mm2, rax
    mov m[rip+16], rax
    mov eax, 3223322624
    movd xmm1, eax
    cvtpi2ps xmm0, mm1
    movq rax, xmm0
    add r15, rax
    cvtpi2pd xmm2, mm2
    movq rax, xmm2
    add r15, rax
    cvtps2pi mm1, xmm1
    cvttpd2pi mm2, xmm2
    call mix
    movabs rax, 0x8000800080008000
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xe6f00895df47833f
    movq mm2, rax
    mov m[rip+16], rax
    mov eax, 3223322624
    movd xmm1, eax
    cvtpi2ps xmm0, mm1
    movq rax, xmm0
    add r15, rax
    cvtpi2pd xmm2, mm2
    movq rax, xmm2
    add r15, rax
    cvtps2pi mm1, xmm1
    cvttpd2pi mm2, xmm2
    call mix
    call show
# shared
    xor r15d, r15d
    movabs rax, 0x7fff7fff7fff7fff
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x7ae260e1b58b2b33
    movq mm2, rax
    mov m[rip+16], rax
    lea rax, m[rip+32]
    fnsave [rax]
    movzx eax, word ptr m[rip+36]
    add r15, rax
    movzx eax, word ptr m[rip+40]
    add r15, rax
    movzx eax, word ptr m[rip+78]
    add r15, rax
    frstor m[rip+32]
    paddd mm1, mm2
    emms
    fld1
    fldpi
    fnstenv m[rip+32]
    movzx eax, word ptr m[rip+40]
    add r15, rax
    movzx eax, word ptr m[rip+32]
    add r15, rax
    fxsave fx[rip]
    movzx eax, word ptr fx[rip+4]
    add r15, rax
    fninit
    pxor xmm3, xmm3
    fxrstor fx[rip]
    faddp
    fstp qword ptr m[rip+8]
    movq mm1, m[rip+8]
    movq mm2, rax
    call mix
    movabs rax, 0x5e51594eafb21d2d
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x5a014f2b7b6af028
    movq mm2, rax
    mov m[rip+16], rax
    lea rax, m[rip+32]
    fnsave [rax]
    movzx eax, word ptr m[rip+36]
    add r15, rax
    movzx eax, word ptr m[rip+40]
    add r15, rax
    movzx eax, word ptr m[rip+78]
    add r15, rax
    frstor m[rip+32]
    paddd mm1, mm2
    emms
    fld1
    fldpi
    fnstenv m[rip+32]
    movzx eax, word ptr m[rip+40]
    add r15, rax
    movzx eax, word ptr m[rip+32]
    add r15, rax
    fxsave fx[rip]
    movzx eax, word ptr fx[rip+4]
    add r15, rax
    fninit
    pxor xmm3, xmm3
    fxrstor fx[rip]
    faddp
    fstp qword ptr m[rip+8]
    movq mm1, m[rip+8]
    movq mm2, rax
    call mix
    movabs rax, 0x8000000080000000
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x21d5785c0e85a0c2
    movq mm2, rax
    mov m[rip+16], rax
    lea rax, m[rip+32]
    fnsave [rax]
    movzx eax, word ptr m[rip+36]
    add r15, rax
    movzx eax, word ptr m[rip+40]
    add r15, rax
    movzx eax, word ptr m[rip+78]
    add r15, rax
    frstor m[rip+32]
    paddd mm1, mm2
    emms
    fld1
    fldpi
    fnstenv m[rip+32]
    movzx eax, word ptr m[rip+40]
    add r15, rax
    movzx eax, word ptr m[rip+32]
    add r15, rax
    fxsave fx[rip]
    movzx eax, word ptr fx[rip+4]
    add r15, rax
    fninit
    pxor xmm3, xmm3
    fxrstor fx[rip]
    faddp
    fstp qword ptr m[rip+8]
    movq mm1, m[rip+8]
    movq mm2, rax
    call mix
    movabs rax, 0x8f7c4780ed3be46b
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xe8c77753cd97c3e2
    movq mm2, rax
    mov m[rip+16], rax
    lea rax, m[rip+32]
    fnsave [rax]
    movzx eax, word ptr m[rip+36]
    add r15, rax
    movzx eax, word ptr m[rip+40]
    add r15, rax
    movzx eax, word ptr m[rip+78]
    add r15, rax
    frstor m[rip+32]
    paddd mm1, mm2
    emms
    fld1
    fldpi
    fnstenv m[rip+32]
    movzx eax, word ptr m[rip+40]
    add r15, rax
    movzx eax, word ptr m[rip+32]
    add r15, rax
    fxsave fx[rip]
    movzx eax, word ptr fx[rip+4]
    add r15, rax
    fninit
    pxor xmm3, xmm3
    fxrstor fx[rip]
    faddp
    fstp qword ptr m[rip+8]
    movq mm1, m[rip+8]
    movq mm2, rax
    call mix
    movabs rax, 0x6a1850cd2e667f2f
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0x7c8e409e5af52791
    movq mm2, rax
    mov m[rip+16], rax
    lea rax, m[rip+32]
    fnsave [rax]
    movzx eax, word ptr m[rip+36]
    add r15, rax
    movzx eax, word ptr m[rip+40]
    add r15, rax
    movzx eax, word ptr m[rip+78]
    add r15, rax
    frstor m[rip+32]
    paddd mm1, mm2
    emms
    fld1
    fldpi
    fnstenv m[rip+32]
    movzx eax, word ptr m[rip+40]
    add r15, rax
    movzx eax, word ptr m[rip+32]
    add r15, rax
    fxsave fx[rip]
    movzx eax, word ptr fx[rip+4]
    add r15, rax
    fninit
    pxor xmm3, xmm3
    fxrstor fx[rip]
    faddp
    fstp qword ptr m[rip+8]
    movq mm1, m[rip+8]
    movq mm2, rax
    call mix
    movabs rax, 0x7fff7fff7fff7fff
    movq mm1, rax
    mov m[rip+8], rax
    movabs rax, 0xb59cf8ee84ade007
    movq mm2, rax
    mov m[rip+16], rax
    lea rax, m[rip+32]
    fnsave [rax]
    movzx eax, word ptr m[rip+36]
    add r15, rax
    movzx eax, word ptr m[rip+40]
    add r15, rax
    movzx eax, word ptr m[rip+78]
    add r15, rax
    frstor m[rip+32]
    paddd mm1, mm2
    emms
    fld1
    fldpi
    fnstenv m[rip+32]
    movzx eax, word ptr m[rip+40]
    add r15, rax
    movzx eax, word ptr m[rip+32]
    add r15, rax
    fxsave fx[rip]
    movzx eax, word ptr fx[rip+4]
    add r15, rax
    fninit
    pxor xmm3, xmm3
    fxrstor fx[rip]
    faddp
    fstp qword ptr m[rip+8]
    movq mm1, m[rip+8]
    movq mm2, rax
    call mix
    call show
    xor edi, edi
    mov eax, 60
    syscall
mix:
    movabs r13, 0x9e3779b97f4a7c15
    movq rax, mm1
    xor r15, rax
    imul r15, r13
    rol r15, 29
    movq rax, mm2
    xor r15, rax
    imul r15, r13
    rol r15, 29
    ret
show:
    lea rsi, text[rip]
    mov byte ptr [rsi+16], 10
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
