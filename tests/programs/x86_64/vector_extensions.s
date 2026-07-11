    .intel_syntax noprefix
    .bss
    .p2align 5
a: .zero 32
b: .zero 32
c: .zero 32
control: .zero 4
text: .zero 17
    .text
    .globl _start
_start:
# sha1nexte
    xor r15d, r15d
    lea rdi, a[rip]
    movabs rax, 0xc7fde8058f4d3e27
    mov [rdi+0], rax
    movabs rax, 0x309d6b798201e2bd
    mov [rdi+8], rax
    movabs rax, 0x9d2c67edff7f8001
    mov [rdi+16], rax
    movabs rax, 0x244caf9c18187993
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x656abd7200000000
    mov [rdi+0], rax
    movabs rax, 0xa66b0d38a7677796
    mov [rdi+8], rax
    movabs rax, 0x102b938b00000000
    mov [rdi+16], rax
    movabs rax, 0x9980922580000000
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x7fff800080807f7f
    mov [rdi+0], rax
    movabs rax, 0xffffffff84e55160
    mov [rdi+8], rax
    movabs rax, 0xffffffffa9964aef
    mov [rdi+16], rax
    movabs rax, 0xd7185dda8d1fe1da
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    sha1nexte xmm1, xmm2
    call mix
    lea rdi, a[rip]
    movabs rax, 0x80000000ffffffff
    mov [rdi+0], rax
    movabs rax, 0x1079dd25a
    mov [rdi+8], rax
    movabs rax, 0x1d8b9b45c
    mov [rdi+16], rax
    movabs rax, 0x36a80bdfd8e94b15
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0xfaf8cda900000000
    mov [rdi+0], rax
    movabs rax, 0x800000006b77730f
    mov [rdi+8], rax
    movabs rax, 0xffffffff45100358
    mov [rdi+16], rax
    movabs rax, 0x1e34b3f17fff7fff
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x80807f7f00000001
    mov [rdi+0], rax
    movabs rax, 0x303a07b22d7c5048
    mov [rdi+8], rax
    movabs rax, 0xc4ff64de30d0b194
    mov [rdi+16], rax
    movabs rax, 0x7fff7fff7fff7fff
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    sha1nexte xmm1, xmm2
    call mix
    lea rdi, a[rip]
    movabs rax, 0x7fff8000001edc8e
    mov [rdi+0], rax
    movabs rax, 0x7fff7fff00000000
    mov [rdi+8], rax
    movabs rax, 0x19af685d9a1de24e
    mov [rdi+16], rax
    movabs rax, 0xffffffff7fffffff
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0xffffffff7fff8000
    mov [rdi+0], rax
    movabs rax, 0x7fff800000000001
    mov [rdi+8], rax
    movabs rax, 0x5f27ff0803f8670d
    mov [rdi+16], rax
    movabs rax, 0x7bd55ee620918fa7
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x2ecdcc0a22bfb8e0
    mov [rdi+0], rax
    movabs rax, 0xd15b77f24f91540c
    mov [rdi+8], rax
    movabs rax, 0xff7f8001b9b338eb
    mov [rdi+16], rax
    movabs rax, 0x9a8137e97fff7fff
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    sha1nexte xmm1, xmm2
    call mix
    lea rdi, a[rip]
    movabs rax, 0x0
    mov [rdi+0], rax
    movabs rax, 0x7fff7fff41536363
    mov [rdi+8], rax
    movabs rax, 0x852395747fff8000
    mov [rdi+16], rax
    movabs rax, 0x80807f7f00000001
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x12fad802da36e0d6
    mov [rdi+0], rax
    movabs rax, 0x11b4190080000000
    mov [rdi+8], rax
    movabs rax, 0x80807f7f
    mov [rdi+16], rax
    movabs rax, 0xf91acb8d80008000
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x80807f7f80008000
    mov [rdi+0], rax
    movabs rax, 0x859dcac8a82cb2cd
    mov [rdi+8], rax
    movabs rax, 0xec7038c923edcb04
    mov [rdi+16], rax
    movabs rax, 0xf678294180008000
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    sha1nexte xmm1, xmm2
    call mix
    call show
# sha1msg1
    xor r15d, r15d
    lea rdi, a[rip]
    movabs rax, 0x7b73ccf87fff8000
    mov [rdi+0], rax
    movabs rax, 0x1ffffffff
    mov [rdi+8], rax
    movabs rax, 0xff7f8001
    mov [rdi+16], rax
    movabs rax, 0x2129d338bcb1cec4
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x1ea3d9be7
    mov [rdi+0], rax
    movabs rax, 0x7fff7fffe69d2f3b
    mov [rdi+8], rax
    movabs rax, 0x92a3832807bfc096
    mov [rdi+16], rax
    movabs rax, 0x7fff7fff
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x114881edc
    mov [rdi+0], rax
    movabs rax, 0x5484b3dbe13a0996
    mov [rdi+8], rax
    movabs rax, 0x766e69007fff8000
    mov [rdi+16], rax
    movabs rax, 0x83b852d71572c073
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    sha1msg1 xmm1, xmm2
    call mix
    lea rdi, a[rip]
    movabs rax, 0x7fff8000
    mov [rdi+0], rax
    movabs rax, 0x9d5015e500000001
    mov [rdi+8], rax
    movabs rax, 0x7c7dfaf5
    mov [rdi+16], rax
    movabs rax, 0x33dbeaab7fffffff
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0xa8f51ac5c0f727ad
    mov [rdi+0], rax
    movabs rax, 0x53b3b0ff7f914fe8
    mov [rdi+8], rax
    movabs rax, 0x7fff7fff402746a4
    mov [rdi+16], rax
    movabs rax, 0xe1594dc4c12f694d
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x5105483980000000
    mov [rdi+0], rax
    movabs rax, 0xd64be5f07fffffff
    mov [rdi+8], rax
    movabs rax, 0xf33335b60a62f486
    mov [rdi+16], rax
    movabs rax, 0x80807f7fd26542ee
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    sha1msg1 xmm1, xmm2
    call mix
    lea rdi, a[rip]
    movabs rax, 0x7fff7fffecfcc396
    mov [rdi+0], rax
    movabs rax, 0x50bc3228ff7f8001
    mov [rdi+8], rax
    movabs rax, 0x73d58e1cd786e466
    mov [rdi+16], rax
    movabs rax, 0x7fff800000000000
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x4f1c9ce2ffffffff
    mov [rdi+0], rax
    movabs rax, 0x7fffffff9064dbd9
    mov [rdi+8], rax
    movabs rax, 0xffffffff309e7f98
    mov [rdi+16], rax
    movabs rax, 0xfbe840367fffffff
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0xff7f8001724c9052
    mov [rdi+0], rax
    movabs rax, 0x1ceb0c71e
    mov [rdi+8], rax
    movabs rax, 0x418bfbb033080a1d
    mov [rdi+16], rax
    movabs rax, 0x88ebd52400000000
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    sha1msg1 xmm1, xmm2
    call mix
    lea rdi, a[rip]
    movabs rax, 0x800080002dd96b62
    mov [rdi+0], rax
    movabs rax, 0x9d4c712ef262b76d
    mov [rdi+8], rax
    movabs rax, 0x8000000028c0d4ae
    mov [rdi+16], rax
    movabs rax, 0x80807f7f7fff7fff
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x7fff800000000000
    mov [rdi+0], rax
    movabs rax, 0xf1bae49880adb24a
    mov [rdi+8], rax
    movabs rax, 0x3473f51f80008000
    mov [rdi+16], rax
    movabs rax, 0x7fff7fff00000001
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x80008000fa342b15
    mov [rdi+0], rax
    movabs rax, 0x100000000
    mov [rdi+8], rax
    movabs rax, 0xc4aaf35a80008000
    mov [rdi+16], rax
    movabs rax, 0x100000000
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    sha1msg1 xmm1, xmm2
    call mix
    call show
# sha1msg2
    xor r15d, r15d
    lea rdi, a[rip]
    movabs rax, 0x8000800008fc9878
    mov [rdi+0], rax
    movabs rax, 0x7fffffffea7f7301
    mov [rdi+8], rax
    movabs rax, 0xd708b232e68b92e4
    mov [rdi+16], rax
    movabs rax, 0x7e19cec070ae8985
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x80000000b06670aa
    mov [rdi+0], rax
    movabs rax, 0xff7f80018f0be063
    mov [rdi+8], rax
    movabs rax, 0xe83f0c5585d516a8
    mov [rdi+16], rax
    movabs rax, 0xf46cc2ff4fcb694e
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x4df0d47ae688cf0b
    mov [rdi+0], rax
    movabs rax, 0x45e0dd42f7ebb520
    mov [rdi+8], rax
    movabs rax, 0x1d417ead3372969f
    mov [rdi+16], rax
    movabs rax, 0xff7f80019af034b9
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    sha1msg2 xmm1, xmm2
    call mix
    lea rdi, a[rip]
    movabs rax, 0x8b435ef08419bd91
    mov [rdi+0], rax
    movabs rax, 0x19018081e
    mov [rdi+8], rax
    movabs rax, 0x757cc12a10ded65a
    mov [rdi+16], rax
    movabs rax, 0x6776fd34f4f51c13
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x56f5524580807f7f
    mov [rdi+0], rax
    movabs rax, 0xeb864f1ed0d2d52e
    mov [rdi+8], rax
    movabs rax, 0x7fff7fff5134fab7
    mov [rdi+16], rax
    movabs rax, 0xecde8a07
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0xffffffff7fffffff
    mov [rdi+0], rax
    movabs rax, 0x80807f7f80008000
    mov [rdi+8], rax
    movabs rax, 0xff7f80017fff8000
    mov [rdi+16], rax
    movabs rax, 0xff7f8001b7baf0a6
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    sha1msg2 xmm1, xmm2
    call mix
    lea rdi, a[rip]
    movabs rax, 0x7fff7fff05f3b66c
    mov [rdi+0], rax
    movabs rax, 0x800000009da4b378
    mov [rdi+8], rax
    movabs rax, 0x87951cb588b48922
    mov [rdi+16], rax
    movabs rax, 0xdb54e659ff7f8001
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x50dd1af080008000
    mov [rdi+0], rax
    movabs rax, 0x37d84e3ae401278a
    mov [rdi+8], rax
    movabs rax, 0x224961dc31cd8037
    mov [rdi+16], rax
    movabs rax, 0x426e6ddf21ee3e33
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x6beffb9b7fff7fff
    mov [rdi+0], rax
    movabs rax, 0x7fff7fffb47053de
    mov [rdi+8], rax
    movabs rax, 0x80000000cc81f272
    mov [rdi+16], rax
    movabs rax, 0xf7e7a3425b8adc51
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    sha1msg2 xmm1, xmm2
    call mix
    lea rdi, a[rip]
    movabs rax, 0x57ef69aaff7f8001
    mov [rdi+0], rax
    movabs rax, 0xcd872ab4af88e590
    mov [rdi+8], rax
    movabs rax, 0xff7f800100000001
    mov [rdi+16], rax
    movabs rax, 0x25849de2e7b4b57e
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x7fffffff00000001
    mov [rdi+0], rax
    movabs rax, 0x946c61bced48d09d
    mov [rdi+8], rax
    movabs rax, 0x180807f7f
    mov [rdi+16], rax
    movabs rax, 0x5ac51cc880807f7f
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x99d68911
    mov [rdi+0], rax
    movabs rax, 0x5c0ca7f42e67a853
    mov [rdi+8], rax
    movabs rax, 0x9ad8e8b167c1e0bc
    mov [rdi+16], rax
    movabs rax, 0x52ddc9acff7f8001
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    sha1msg2 xmm1, xmm2
    call mix
    call show
# sha256msg1
    xor r15d, r15d
    lea rdi, a[rip]
    movabs rax, 0xe0291bc8cd3c9d6e
    mov [rdi+0], rax
    movabs rax, 0x91d6cedca11f7657
    mov [rdi+8], rax
    movabs rax, 0x574a1b8e8119101e
    mov [rdi+16], rax
    movabs rax, 0x1421d9b0a
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x7fff7fffc72a386f
    mov [rdi+0], rax
    movabs rax, 0xb1de553280008000
    mov [rdi+8], rax
    movabs rax, 0x67def0057fff7fff
    mov [rdi+16], rax
    movabs rax, 0x800080007fffffff
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x8000800000000001
    mov [rdi+0], rax
    movabs rax, 0x3b6b6092e717a666
    mov [rdi+8], rax
    movabs rax, 0x7fff7fffffffffff
    mov [rdi+16], rax
    movabs rax, 0xff7f80018877e8e7
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    sha256msg1 xmm1, xmm2
    call mix
    lea rdi, a[rip]
    movabs rax, 0x1a46b7f17
    mov [rdi+0], rax
    movabs rax, 0x1d617a4cfae6f67d
    mov [rdi+8], rax
    movabs rax, 0x80807f7fbd21a956
    mov [rdi+16], rax
    movabs rax, 0xa5e3f4d00ceabec7
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0xffffffff00000001
    mov [rdi+0], rax
    movabs rax, 0x6a6a7ad68cd094b8
    mov [rdi+8], rax
    movabs rax, 0x1981fcb591670a0b
    mov [rdi+16], rax
    movabs rax, 0x8ca68024cf3d3dcd
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x62ec9eaec25e175d
    mov [rdi+0], rax
    movabs rax, 0x7fffffff28f1469a
    mov [rdi+8], rax
    movabs rax, 0xefcd38b8abd7a2f
    mov [rdi+16], rax
    movabs rax, 0x86d9a0d37e99b910
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    sha256msg1 xmm1, xmm2
    call mix
    lea rdi, a[rip]
    movabs rax, 0xffffffffffffffff
    mov [rdi+0], rax
    movabs rax, 0x4895526b450eb763
    mov [rdi+8], rax
    movabs rax, 0xbf6c7424
    mov [rdi+16], rax
    movabs rax, 0x7fffffff95f782c5
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x80008000af3031e2
    mov [rdi+0], rax
    movabs rax, 0xb91adc4d0cd72b2b
    mov [rdi+8], rax
    movabs rax, 0x3944babf12d12d30
    mov [rdi+16], rax
    movabs rax, 0x800000007a448c01
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0xb905579f00000001
    mov [rdi+0], rax
    movabs rax, 0xd112fdfd24f51339
    mov [rdi+8], rax
    movabs rax, 0x7fff7fff00000001
    mov [rdi+16], rax
    movabs rax, 0x5b507fdc3422dc67
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    sha256msg1 xmm1, xmm2
    call mix
    lea rdi, a[rip]
    movabs rax, 0x7fffffff1fd3d299
    mov [rdi+0], rax
    movabs rax, 0xa3bc6081749f265f
    mov [rdi+8], rax
    movabs rax, 0xff7f80016b666ff6
    mov [rdi+16], rax
    movabs rax, 0xbbfa15352310b11e
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0xffffffff80807f7f
    mov [rdi+0], rax
    movabs rax, 0x46565bb69ffe747c
    mov [rdi+8], rax
    movabs rax, 0x30a5746d7fff8000
    mov [rdi+16], rax
    movabs rax, 0x80000000c0db84e1
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0xe0f77d81a726f5a3
    mov [rdi+0], rax
    movabs rax, 0xffffffffa0df7253
    mov [rdi+8], rax
    movabs rax, 0x1a3b72a800000000
    mov [rdi+16], rax
    movabs rax, 0x1ffffffff
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    sha256msg1 xmm1, xmm2
    call mix
    call show
# sha256msg2
    xor r15d, r15d
    lea rdi, a[rip]
    movabs rax, 0xa1901fe2292df063
    mov [rdi+0], rax
    movabs rax, 0x35ec05287be80c9d
    mov [rdi+8], rax
    movabs rax, 0xd6ab77a680807f7f
    mov [rdi+16], rax
    movabs rax, 0x7fff8000cd606cdb
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x7fff7fffc4d91f76
    mov [rdi+0], rax
    movabs rax, 0x5e7381ce63df45ca
    mov [rdi+8], rax
    movabs rax, 0xff7f80017fff8000
    mov [rdi+16], rax
    movabs rax, 0x6d7aa345d37f05b6
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x8000800094a1851e
    mov [rdi+0], rax
    movabs rax, 0x916658f500000001
    mov [rdi+8], rax
    movabs rax, 0xd2d0a678af7195dc
    mov [rdi+16], rax
    movabs rax, 0x7fff80001379eed0
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    sha256msg2 xmm1, xmm2
    call mix
    lea rdi, a[rip]
    movabs rax, 0xc39f4143ffffffff
    mov [rdi+0], rax
    movabs rax, 0x38002d3a486d2107
    mov [rdi+8], rax
    movabs rax, 0x180008000
    mov [rdi+16], rax
    movabs rax, 0xeb2686c480807f7f
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x70204a29afe2946f
    mov [rdi+0], rax
    movabs rax, 0x80008000fe0babf5
    mov [rdi+8], rax
    movabs rax, 0x80008000ff7f8001
    mov [rdi+16], rax
    movabs rax, 0x7fff7fff062c8cac
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x7fff8000cbcf3248
    mov [rdi+0], rax
    movabs rax, 0xd61cc2ca7fff7fff
    mov [rdi+8], rax
    movabs rax, 0x80807f7f2d62c4b0
    mov [rdi+16], rax
    movabs rax, 0x38a331e5480d6e49
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    sha256msg2 xmm1, xmm2
    call mix
    lea rdi, a[rip]
    movabs rax, 0xffffffff8b4d861b
    mov [rdi+0], rax
    movabs rax, 0x6c3904b6a6b55031
    mov [rdi+8], rax
    movabs rax, 0xff7f8001ff7f8001
    mov [rdi+16], rax
    movabs rax, 0x100000001
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x7fffffff15aee4ad
    mov [rdi+0], rax
    movabs rax, 0x800000007fff7fff
    mov [rdi+8], rax
    movabs rax, 0xc3c3fd28e86175df
    mov [rdi+16], rax
    movabs rax, 0x8000800059b676c2
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0xce062c7c7e60a159
    mov [rdi+0], rax
    movabs rax, 0xbd66defb548b46d
    mov [rdi+8], rax
    movabs rax, 0x5962e66ad383f380
    mov [rdi+16], rax
    movabs rax, 0x1ce4ff021
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    sha256msg2 xmm1, xmm2
    call mix
    lea rdi, a[rip]
    movabs rax, 0x63ba5e4f531835b
    mov [rdi+0], rax
    movabs rax, 0x1b5c83913
    mov [rdi+8], rax
    movabs rax, 0x3ee7878b6ba30b97
    mov [rdi+16], rax
    movabs rax, 0xaf1f1a32fdb2db3b
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0xff7f800180000000
    mov [rdi+0], rax
    movabs rax, 0xbb13c04c00000000
    mov [rdi+8], rax
    movabs rax, 0x2def4fe17fffffff
    mov [rdi+16], rax
    movabs rax, 0x958560a3c0cd76a8
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x1cce7406e
    mov [rdi+0], rax
    movabs rax, 0x8000000080008000
    mov [rdi+8], rax
    movabs rax, 0x395565fd78cf417d
    mov [rdi+16], rax
    movabs rax, 0x7fffffffe4ff53ee
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    sha256msg2 xmm1, xmm2
    call mix
    call show
# sha256rnds2
    xor r15d, r15d
    lea rdi, a[rip]
    movabs rax, 0xff7f8001eff6475b
    mov [rdi+0], rax
    movabs rax, 0x42adcbd28ce7b4e9
    mov [rdi+8], rax
    movabs rax, 0x579239de6711d224
    mov [rdi+16], rax
    movabs rax, 0x7b8c8eacc58cd890
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x7fffffff6640bffb
    mov [rdi+0], rax
    movabs rax, 0xcb71fd43628dd2b9
    mov [rdi+8], rax
    movabs rax, 0xed4fe4a4648ea58
    mov [rdi+16], rax
    movabs rax, 0xdfc1ccad3cd4452a
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x3f1e1c8d5f1e97a1
    mov [rdi+0], rax
    movabs rax, 0x6a7015319b279d75
    mov [rdi+8], rax
    movabs rax, 0xff7f800180008000
    mov [rdi+16], rax
    movabs rax, 0xff7f80017fff8000
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    sha256rnds2 xmm1, xmm2
    call mix
    lea rdi, a[rip]
    movabs rax, 0x597a517fff8000
    mov [rdi+0], rax
    movabs rax, 0x1519e7087fffffff
    mov [rdi+8], rax
    movabs rax, 0x18dfef157fff8000
    mov [rdi+16], rax
    movabs rax, 0xf49b41e2b195ca4d
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x4db8581e8b1cd95e
    mov [rdi+0], rax
    movabs rax, 0xeab0a8cc80000000
    mov [rdi+8], rax
    movabs rax, 0x355a3f30c80afdf0
    mov [rdi+16], rax
    movabs rax, 0x28554bd27fff7fff
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0xfffffffff6c46637
    mov [rdi+0], rax
    movabs rax, 0x80807f7f8e6f9f1c
    mov [rdi+8], rax
    movabs rax, 0x7fffffff11298ea3
    mov [rdi+16], rax
    movabs rax, 0xbf238f9e7fff7fff
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    sha256rnds2 xmm1, xmm2
    call mix
    lea rdi, a[rip]
    movabs rax, 0x80807f7fd469ed0a
    mov [rdi+0], rax
    movabs rax, 0x79aa65647fff7fff
    mov [rdi+8], rax
    movabs rax, 0x7fff8000
    mov [rdi+16], rax
    movabs rax, 0x34ec4392d831a508
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x7fff7fff26f21fce
    mov [rdi+0], rax
    movabs rax, 0x80008000bfee52c6
    mov [rdi+8], rax
    movabs rax, 0x41a67f2e8e3ab724
    mov [rdi+16], rax
    movabs rax, 0x54536dc87fff7fff
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0xb94a6f6bffffffff
    mov [rdi+0], rax
    movabs rax, 0x179f400572653020
    mov [rdi+8], rax
    movabs rax, 0x7fffffff7fff8000
    mov [rdi+16], rax
    movabs rax, 0x80807f7f7fff7fff
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    sha256rnds2 xmm1, xmm2
    call mix
    lea rdi, a[rip]
    movabs rax, 0x1710d182
    mov [rdi+0], rax
    movabs rax, 0xc56d7e2300000001
    mov [rdi+8], rax
    movabs rax, 0x239908e97fff7fff
    mov [rdi+16], rax
    movabs rax, 0x7fff7fffc451077c
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x3f2ec8aebdbee4e
    mov [rdi+0], rax
    movabs rax, 0xfb61256f9cf3cbcc
    mov [rdi+8], rax
    movabs rax, 0x9bcd793e3ebbaf28
    mov [rdi+16], rax
    movabs rax, 0x8000800042be2d53
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x7fff7fff80807f7f
    mov [rdi+0], rax
    movabs rax, 0xd33f8fab80008000
    mov [rdi+8], rax
    movabs rax, 0xff7f80017fffffff
    mov [rdi+16], rax
    movabs rax, 0x7fff80008c5a5b37
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    sha256rnds2 xmm1, xmm2
    call mix
    call show
# gf2p8mulb
    xor r15d, r15d
    lea rdi, a[rip]
    movabs rax, 0x32bb39c6244a038a
    mov [rdi+0], rax
    movabs rax, 0xb4f252d1841af54f
    mov [rdi+8], rax
    movabs rax, 0x6d65ac2327be7bd
    mov [rdi+16], rax
    movabs rax, 0x22e2f30332a98520
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x55655edf7fff8000
    mov [rdi+0], rax
    movabs rax, 0x180008000
    mov [rdi+8], rax
    movabs rax, 0x7fff8000bad2faa0
    mov [rdi+16], rax
    movabs rax, 0xffffffff8f8bde60
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x1f662f0b80008000
    mov [rdi+0], rax
    movabs rax, 0x8000800000f8f6d3
    mov [rdi+8], rax
    movabs rax, 0x7fffffff7fff8000
    mov [rdi+16], rax
    movabs rax, 0x74505d46ff7f8001
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    gf2p8mulb xmm1, xmm2
    call mix
    lea rdi, a[rip]
    movabs rax, 0xee0d68737fffffff
    mov [rdi+0], rax
    movabs rax, 0x7fff7fffa88b21a1
    mov [rdi+8], rax
    movabs rax, 0x42f7579a3ec4c50
    mov [rdi+16], rax
    movabs rax, 0x249ac6587fff7fff
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x2c76d7171e475ace
    mov [rdi+0], rax
    movabs rax, 0x7fff80007fffffff
    mov [rdi+8], rax
    movabs rax, 0x9b166c20db068cd
    mov [rdi+16], rax
    movabs rax, 0x80807f7fc99a2642
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x7fff8000784c0240
    mov [rdi+0], rax
    movabs rax, 0xc0707264909522e4
    mov [rdi+8], rax
    movabs rax, 0xdae45ff380807f7f
    mov [rdi+16], rax
    movabs rax, 0x90e33137d33ac1ad
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    gf2p8mulb xmm1, xmm2
    call mix
    lea rdi, a[rip]
    movabs rax, 0xff7f8001ff7f8001
    mov [rdi+0], rax
    movabs rax, 0xe77f2770
    mov [rdi+8], rax
    movabs rax, 0xbb64cccd7fff8000
    mov [rdi+16], rax
    movabs rax, 0x4e04427c80008000
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x1e086bb74
    mov [rdi+0], rax
    movabs rax, 0x658fb96f3e0a72bb
    mov [rdi+8], rax
    movabs rax, 0x86b652fb79c86032
    mov [rdi+16], rax
    movabs rax, 0x7fff7fff8b83d8b5
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x80008000e1377747
    mov [rdi+0], rax
    movabs rax, 0x2a04128d6be10afa
    mov [rdi+8], rax
    movabs rax, 0xe7462beb7fff7fff
    mov [rdi+16], rax
    movabs rax, 0x1fb11789ff7f8001
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    gf2p8mulb xmm1, xmm2
    call mix
    lea rdi, a[rip]
    movabs rax, 0x25c96c936d575f
    mov [rdi+0], rax
    movabs rax, 0x7fffffffffffffff
    mov [rdi+8], rax
    movabs rax, 0x65b27c9480807f7f
    mov [rdi+16], rax
    movabs rax, 0xffffffff7fff8000
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x80807f7f80008000
    mov [rdi+0], rax
    movabs rax, 0x33e3b65a80807f7f
    mov [rdi+8], rax
    movabs rax, 0x8000800000000000
    mov [rdi+16], rax
    movabs rax, 0xff7f8001041af94c
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x80000000
    mov [rdi+0], rax
    movabs rax, 0x501ff9d54e5b3beb
    mov [rdi+8], rax
    movabs rax, 0xb690a4d4461dcb21
    mov [rdi+16], rax
    movabs rax, 0xf01412f955be41e8
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    gf2p8mulb xmm1, xmm2
    call mix
    call show
# sha1rnds4
    xor r15d, r15d
    lea rdi, a[rip]
    movabs rax, 0x800000006a48a1df
    mov [rdi+0], rax
    movabs rax, 0x324b8a8a1ee36b4a
    mov [rdi+8], rax
    movabs rax, 0x4ba368d980000000
    mov [rdi+16], rax
    movabs rax, 0x863f9e7f5f5d32ea
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0xfa257a769703b6b0
    mov [rdi+0], rax
    movabs rax, 0x46dea5b37fffffff
    mov [rdi+8], rax
    movabs rax, 0x13856f7300000001
    mov [rdi+16], rax
    movabs rax, 0x873e8987
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0xffffffff7fff8000
    mov [rdi+0], rax
    movabs rax, 0xffffffff918d53f3
    mov [rdi+8], rax
    movabs rax, 0xffffffff30847668
    mov [rdi+16], rax
    movabs rax, 0x7fffffff0761411c
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    sha1rnds4 xmm1, xmm2, 0
    call mix
    lea rdi, a[rip]
    movabs rax, 0xea99d74a089ac110
    mov [rdi+0], rax
    movabs rax, 0x80807f7f627c60de
    mov [rdi+8], rax
    movabs rax, 0xa51c822a00000001
    mov [rdi+16], rax
    movabs rax, 0xc872635152201acd
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0xd86bf4d4ffffffff
    mov [rdi+0], rax
    movabs rax, 0xf3977c1bfbc08221
    mov [rdi+8], rax
    movabs rax, 0x2a48ea6298080ef7
    mov [rdi+16], rax
    movabs rax, 0x80807f7f7fff7fff
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0xca879db84194006a
    mov [rdi+0], rax
    movabs rax, 0x38a2e74c427a5d0f
    mov [rdi+8], rax
    movabs rax, 0x90b9b339a71e5c8
    mov [rdi+16], rax
    movabs rax, 0xdf750dd400000000
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    sha1rnds4 xmm1, xmm2, 1
    call mix
    lea rdi, a[rip]
    movabs rax, 0x5336ca08
    mov [rdi+0], rax
    movabs rax, 0x71117defce616a89
    mov [rdi+8], rax
    movabs rax, 0x1291b5b9db4eddb7
    mov [rdi+16], rax
    movabs rax, 0x8b11a72a7fffffff
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x7fffffffb8e28f6c
    mov [rdi+0], rax
    movabs rax, 0x800080007fff7fff
    mov [rdi+8], rax
    movabs rax, 0x43c4eaffbd0c1aa7
    mov [rdi+16], rax
    movabs rax, 0xff7f80017f938929
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x80807f7fffffffff
    mov [rdi+0], rax
    movabs rax, 0x745c6b53d4b78655
    mov [rdi+8], rax
    movabs rax, 0xb2dae5537fff7fff
    mov [rdi+16], rax
    movabs rax, 0x7fff800000000000
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    sha1rnds4 xmm1, xmm2, 2
    call mix
    lea rdi, a[rip]
    movabs rax, 0x858d35c32503044d
    mov [rdi+0], rax
    movabs rax, 0x7fff7fff0a0a82e3
    mov [rdi+8], rax
    movabs rax, 0xff7f8001243c7836
    mov [rdi+16], rax
    movabs rax, 0xf8bd77547fff7fff
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0xffffffff7fff8000
    mov [rdi+0], rax
    movabs rax, 0x1605307080000000
    mov [rdi+8], rax
    movabs rax, 0x7fff80005d2f0ae7
    mov [rdi+16], rax
    movabs rax, 0xa658bec47fffffff
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x7fff8000bcc8516e
    mov [rdi+0], rax
    movabs rax, 0x6497288c2d62300d
    mov [rdi+8], rax
    movabs rax, 0x369c2823
    mov [rdi+16], rax
    movabs rax, 0xff7f800180008000
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    sha1rnds4 xmm1, xmm2, 3
    call mix
    call show
# sha memory
    xor r15d, r15d
    lea rdi, a[rip]
    movabs rax, 0x800000007aed9c15
    mov [rdi+0], rax
    movabs rax, 0x80807f7fc27517c1
    mov [rdi+8], rax
    movabs rax, 0xdcdb8433a06c50b0
    mov [rdi+16], rax
    movabs rax, 0x18a52bddc
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0xffffffffffffffff
    mov [rdi+0], rax
    movabs rax, 0xffffffff84d6d1d4
    mov [rdi+8], rax
    movabs rax, 0xb716dabf913f5fa7
    mov [rdi+16], rax
    movabs rax, 0x7fffffff00000001
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x80000000c6e0a34b
    mov [rdi+0], rax
    movabs rax, 0x80008000e835cc8d
    mov [rdi+8], rax
    movabs rax, 0x7fff7fff732eed72
    mov [rdi+16], rax
    movabs rax, 0x4d5f783dff7f8001
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    sha256rnds2 xmm1, xmmword ptr c[rip], xmm0
    sha1msg1 xmm2, xmmword ptr a[rip]
    call mix
    lea rdi, a[rip]
    movabs rax, 0x300eeac580000000
    mov [rdi+0], rax
    movabs rax, 0x800000007fff8000
    mov [rdi+8], rax
    movabs rax, 0xb1aafa0a7fff7fff
    mov [rdi+16], rax
    movabs rax, 0x80807f7fff7f8001
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0xd5a843ee25ae526b
    mov [rdi+0], rax
    movabs rax, 0x62f21e7980807f7f
    mov [rdi+8], rax
    movabs rax, 0xffffffff5b099107
    mov [rdi+16], rax
    movabs rax, 0x7fff8000
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x90e159a0bf422b84
    mov [rdi+0], rax
    movabs rax, 0x1120c562ffffffff
    mov [rdi+8], rax
    movabs rax, 0x5a76add937593d32
    mov [rdi+16], rax
    movabs rax, 0x5fcafd2cf48440df
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    sha256rnds2 xmm1, xmmword ptr c[rip], xmm0
    sha1msg1 xmm2, xmmword ptr a[rip]
    call mix
    lea rdi, a[rip]
    movabs rax, 0x7fff7fffffffffff
    mov [rdi+0], rax
    movabs rax, 0x7fff7fff80807f7f
    mov [rdi+8], rax
    movabs rax, 0x47a1dd4448d93f3b
    mov [rdi+16], rax
    movabs rax, 0x7fffffff7fff7fff
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0xbe268b6480000000
    mov [rdi+0], rax
    movabs rax, 0x7a724bfd7fff7fff
    mov [rdi+8], rax
    movabs rax, 0x4efb4d79b38d37f2
    mov [rdi+16], rax
    movabs rax, 0x1ecea1d505e6482d
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x45a1fc1300000001
    mov [rdi+0], rax
    movabs rax, 0x4ccc3e3b80807f7f
    mov [rdi+8], rax
    movabs rax, 0x1280619e535607fa
    mov [rdi+16], rax
    movabs rax, 0x8000800080008000
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    sha256rnds2 xmm1, xmmword ptr c[rip], xmm0
    sha1msg1 xmm2, xmmword ptr a[rip]
    call mix
    lea rdi, a[rip]
    movabs rax, 0xe316391e430bc541
    mov [rdi+0], rax
    movabs rax, 0x8000800080807f7f
    mov [rdi+8], rax
    movabs rax, 0x800000005cd50966
    mov [rdi+16], rax
    movabs rax, 0xff7f8001a0995c4b
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x16a62cae1
    mov [rdi+0], rax
    movabs rax, 0xf7617a48e135ad8a
    mov [rdi+8], rax
    movabs rax, 0xaef4fc2209c34315
    mov [rdi+16], rax
    movabs rax, 0x79193cbc4f00e539
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x4510d3f7265cfb50
    mov [rdi+0], rax
    movabs rax, 0x80000000
    mov [rdi+8], rax
    movabs rax, 0x80000000fad3a609
    mov [rdi+16], rax
    movabs rax, 0x8c5265f4d95666a9
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    sha256rnds2 xmm1, xmmword ptr c[rip], xmm0
    sha1msg1 xmm2, xmmword ptr a[rip]
    call mix
    call show
# gf2p8affineqb
    xor r15d, r15d
    lea rdi, a[rip]
    movabs rax, 0xb0ec5a0bff7f8001
    mov [rdi+0], rax
    movabs rax, 0x1556194eb
    mov [rdi+8], rax
    movabs rax, 0x353d48fb503830c4
    mov [rdi+16], rax
    movabs rax, 0x80000000afc1f41b
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x80807f7f28d2fe33
    mov [rdi+0], rax
    movabs rax, 0xffffffff4b2e7a76
    mov [rdi+8], rax
    movabs rax, 0xa570e3b3ff7f8001
    mov [rdi+16], rax
    movabs rax, 0xeadd0d8480008000
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0xfd3a233d2041832e
    mov [rdi+0], rax
    movabs rax, 0x4f67874a00000001
    mov [rdi+8], rax
    movabs rax, 0xade3a8c880807f7f
    mov [rdi+16], rax
    movabs rax, 0x69a71e46299e28e8
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    gf2p8affineqb xmm1, xmm2, 0
    call mix
    lea rdi, a[rip]
    movabs rax, 0x7fff7fff0dae5910
    mov [rdi+0], rax
    movabs rax, 0x40c0ea5dcbe46783
    mov [rdi+8], rax
    movabs rax, 0x8000800040770538
    mov [rdi+16], rax
    movabs rax, 0xd41b350d80000000
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x20252a7b7fff7fff
    mov [rdi+0], rax
    movabs rax, 0x7fffffffd4bc8d81
    mov [rdi+8], rax
    movabs rax, 0x4abda9b67fff7fff
    mov [rdi+16], rax
    movabs rax, 0x78ca2b0b7fffffff
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0xed71d111f0e5ae54
    mov [rdi+0], rax
    movabs rax, 0xa1a7a343ffffffff
    mov [rdi+8], rax
    movabs rax, 0xfd2276c662fc54a8
    mov [rdi+16], rax
    movabs rax, 0x1e4ed7f17fffffff
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    gf2p8affineqb xmm1, xmm2, 99
    call mix
    lea rdi, a[rip]
    movabs rax, 0xff7f8001319cf55c
    mov [rdi+0], rax
    movabs rax, 0xe79c8dfd1ec1db64
    mov [rdi+8], rax
    movabs rax, 0x2bd5b3aeff7f8001
    mov [rdi+16], rax
    movabs rax, 0xdeabd99affffffff
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x7fff800048a2beb9
    mov [rdi+0], rax
    movabs rax, 0x63ac46f1245a12af
    mov [rdi+8], rax
    movabs rax, 0xccd7cc2337729c09
    mov [rdi+16], rax
    movabs rax, 0x17137026a
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x80807f7fe58cc0f9
    mov [rdi+0], rax
    movabs rax, 0x26e04c1d
    mov [rdi+8], rax
    movabs rax, 0x7fff7fff7fff8000
    mov [rdi+16], rax
    movabs rax, 0x8000000080000000
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    gf2p8affineqb xmm1, xmm2, 255
    call mix
    lea rdi, a[rip]
    movabs rax, 0x26d0387effffffff
    mov [rdi+0], rax
    movabs rax, 0x1075e26ffffffff
    mov [rdi+8], rax
    movabs rax, 0x8000000080807f7f
    mov [rdi+16], rax
    movabs rax, 0x6a218545689790d8
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0xff7f8001
    mov [rdi+0], rax
    movabs rax, 0x9f7f2c7c7fff8000
    mov [rdi+8], rax
    movabs rax, 0xdd563b0280000000
    mov [rdi+16], rax
    movabs rax, 0xf0d8334e80807f7f
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0xf1d7db352d046545
    mov [rdi+0], rax
    movabs rax, 0x4561ee6700000001
    mov [rdi+8], rax
    movabs rax, 0xff7f8001ff7f8001
    mov [rdi+16], rax
    movabs rax, 0x80008000e2ef51d7
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    gf2p8affineqb xmm1, xmm2, 90
    call mix
    call show
# vgf2p8affineqb
    xor r15d, r15d
    lea rdi, a[rip]
    movabs rax, 0x80000000ff7f8001
    mov [rdi+0], rax
    movabs rax, 0x4ed5b30fbc435f97
    mov [rdi+8], rax
    movabs rax, 0xcd752aacd3e17f5c
    mov [rdi+16], rax
    movabs rax, 0x7b69d71419d0862b
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0xe625a6a3b48c0896
    mov [rdi+0], rax
    movabs rax, 0x7fffffff0603c11d
    mov [rdi+8], rax
    movabs rax, 0x8194797d7fff7fff
    mov [rdi+16], rax
    movabs rax, 0xa07cf779cf8dd1a7
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x15aa30ed6
    mov [rdi+0], rax
    movabs rax, 0x43bea98952560d0c
    mov [rdi+8], rax
    movabs rax, 0x7fffffff7fffffff
    mov [rdi+16], rax
    movabs rax, 0x80008000ae22fe44
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vgf2p8affineqb ymm0, ymm1, ymm2, 0
    call mix
    lea rdi, a[rip]
    movabs rax, 0x7fffffff7fffffff
    mov [rdi+0], rax
    movabs rax, 0x26abf72
    mov [rdi+8], rax
    movabs rax, 0xd7012537524db8be
    mov [rdi+16], rax
    movabs rax, 0x7fffffff34665280
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x800080007fff8000
    mov [rdi+0], rax
    movabs rax, 0x7fd19848f67142a6
    mov [rdi+8], rax
    movabs rax, 0xd00573deb4bf6e85
    mov [rdi+16], rax
    movabs rax, 0x527d5f6c7fff7fff
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0xc71614b2
    mov [rdi+0], rax
    movabs rax, 0xe2842097fff7fff
    mov [rdi+8], rax
    movabs rax, 0x80807f7f7fff8000
    mov [rdi+16], rax
    movabs rax, 0xf8275b3ba0ed6ab8
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vgf2p8affineqb ymm0, ymm1, ymm2, 37
    call mix
    lea rdi, a[rip]
    movabs rax, 0x80807f7f1d381e91
    mov [rdi+0], rax
    movabs rax, 0x627807cb779d4f21
    mov [rdi+8], rax
    movabs rax, 0x92a09317601de4fe
    mov [rdi+16], rax
    movabs rax, 0x73a0b25400000000
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x97e6c86a
    mov [rdi+0], rax
    movabs rax, 0x5400e35c26e4d4a9
    mov [rdi+8], rax
    movabs rax, 0x30341358bced1631
    mov [rdi+16], rax
    movabs rax, 0xd6e60f2fd4a7b1c
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0xe5b8ca24206ebdab
    mov [rdi+0], rax
    movabs rax, 0x7fffffff3bef4f67
    mov [rdi+8], rax
    movabs rax, 0xffffffffcc346177
    mov [rdi+16], rax
    movabs rax, 0x10984529
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vgf2p8affineqb ymm0, ymm1, ymm2, 74
    call mix
    lea rdi, a[rip]
    movabs rax, 0x5949289c402e93f5
    mov [rdi+0], rax
    movabs rax, 0x7fff7fff894c3fba
    mov [rdi+8], rax
    movabs rax, 0x3d106614ffffffff
    mov [rdi+16], rax
    movabs rax, 0xc1cec6f8ff7f8001
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x80807f7f3de6f0e0
    mov [rdi+0], rax
    movabs rax, 0xf90393f8c5535a74
    mov [rdi+8], rax
    movabs rax, 0xcfc9257ecbf8850f
    mov [rdi+16], rax
    movabs rax, 0x8000800000000001
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x1e0e45a33836ce66
    mov [rdi+0], rax
    movabs rax, 0x7fff80009d47c664
    mov [rdi+8], rax
    movabs rax, 0x800000007d3a1071
    mov [rdi+16], rax
    movabs rax, 0xba47aa3050ffeaff
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vgf2p8affineqb ymm0, ymm1, ymm2, 111
    call mix
    call show
# gf2p8affineinvqb
    xor r15d, r15d
    lea rdi, a[rip]
    movabs rax, 0x6e46c8b28f5a2ad3
    mov [rdi+0], rax
    movabs rax, 0xd83b1e6380008000
    mov [rdi+8], rax
    movabs rax, 0x35658168474ddb98
    mov [rdi+16], rax
    movabs rax, 0x2be8761f2e409d87
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0xffffffff776a09b0
    mov [rdi+0], rax
    movabs rax, 0x5b87a20880008000
    mov [rdi+8], rax
    movabs rax, 0xb11053b800000000
    mov [rdi+16], rax
    movabs rax, 0xc5114e9480008000
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0xffffffff2572055f
    mov [rdi+0], rax
    movabs rax, 0x477c6a50d1f53ce6
    mov [rdi+8], rax
    movabs rax, 0x181a91f69
    mov [rdi+16], rax
    movabs rax, 0x7fff80007fff7fff
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    gf2p8affineinvqb xmm1, xmm2, 0
    call mix
    lea rdi, a[rip]
    movabs rax, 0x4957625f00000001
    mov [rdi+0], rax
    movabs rax, 0x7476374e14028c5d
    mov [rdi+8], rax
    movabs rax, 0x7fff7fff80807f7f
    mov [rdi+16], rax
    movabs rax, 0x5df7993772caf56a
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0xa89361924802ccbe
    mov [rdi+0], rax
    movabs rax, 0x33f93944aff238b
    mov [rdi+8], rax
    movabs rax, 0x800080003ea5e331
    mov [rdi+16], rax
    movabs rax, 0xffffffffffffffff
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x17fff8000
    mov [rdi+0], rax
    movabs rax, 0x8000800035907138
    mov [rdi+8], rax
    movabs rax, 0xab4fbd4400000000
    mov [rdi+16], rax
    movabs rax, 0xf31d1622fd694faa
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    gf2p8affineinvqb xmm1, xmm2, 99
    call mix
    lea rdi, a[rip]
    movabs rax, 0x781cca9eab002dbd
    mov [rdi+0], rax
    movabs rax, 0x50e782eb7fffffff
    mov [rdi+8], rax
    movabs rax, 0xf86c961da6e445fb
    mov [rdi+16], rax
    movabs rax, 0x6527e17100000000
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0xb377af343ade3b18
    mov [rdi+0], rax
    movabs rax, 0x80807f7f00000000
    mov [rdi+8], rax
    movabs rax, 0x37d34f10ca4dac1f
    mov [rdi+16], rax
    movabs rax, 0x8000800095944bef
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x183fc0a65
    mov [rdi+0], rax
    movabs rax, 0xe7f7a8217fff8000
    mov [rdi+8], rax
    movabs rax, 0x1ea3e01980807f7f
    mov [rdi+16], rax
    movabs rax, 0x8000800027e2b044
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    gf2p8affineinvqb xmm1, xmm2, 255
    call mix
    lea rdi, a[rip]
    movabs rax, 0x1be066e3e5544415
    mov [rdi+0], rax
    movabs rax, 0xf972bbdeff7f8001
    mov [rdi+8], rax
    movabs rax, 0xff7f800100000001
    mov [rdi+16], rax
    movabs rax, 0x21353c5a11575979
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x4b41b4e4827c2fc2
    mov [rdi+0], rax
    movabs rax, 0x7fff7fff80000000
    mov [rdi+8], rax
    movabs rax, 0x80807f7ffd62c60d
    mov [rdi+16], rax
    movabs rax, 0xd9ca171a00000001
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x27a3ed81cf46d27c
    mov [rdi+0], rax
    movabs rax, 0x680ca2167fff8000
    mov [rdi+8], rax
    movabs rax, 0xf6b981a0f6a35674
    mov [rdi+16], rax
    movabs rax, 0x100000000
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    gf2p8affineinvqb xmm1, xmm2, 90
    call mix
    call show
# vgf2p8affineinvqb
    xor r15d, r15d
    lea rdi, a[rip]
    movabs rax, 0xffffffffb66d8c4e
    mov [rdi+0], rax
    movabs rax, 0x7e51effc074e3ff6
    mov [rdi+8], rax
    movabs rax, 0xd900e5d3ff7f8001
    mov [rdi+16], rax
    movabs rax, 0x140ed8e563c79c4c
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x7fff7fffff7f8001
    mov [rdi+0], rax
    movabs rax, 0xff7f800180807f7f
    mov [rdi+8], rax
    movabs rax, 0xed5468699162b2e7
    mov [rdi+16], rax
    movabs rax, 0x447579a364fa7de6
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x1421ebc23
    mov [rdi+0], rax
    movabs rax, 0x7fff7fff7a144b1c
    mov [rdi+8], rax
    movabs rax, 0xff7f800100000001
    mov [rdi+16], rax
    movabs rax, 0x80008000ff7f8001
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vgf2p8affineinvqb ymm0, ymm1, ymm2, 0
    call mix
    lea rdi, a[rip]
    movabs rax, 0xb68efb1e80000000
    mov [rdi+0], rax
    movabs rax, 0x8000000080008000
    mov [rdi+8], rax
    movabs rax, 0x24b263286e00f96
    mov [rdi+16], rax
    movabs rax, 0x1cfd8a57fff8000
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x5d9a59f95b72c851
    mov [rdi+0], rax
    movabs rax, 0xffffffffb19c9b54
    mov [rdi+8], rax
    movabs rax, 0x7fffffff7fff8000
    mov [rdi+16], rax
    movabs rax, 0x583cba90842514d0
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x7fff800000000001
    mov [rdi+0], rax
    movabs rax, 0x5f94289a7fff7fff
    mov [rdi+8], rax
    movabs rax, 0x18e5b3d049284eca
    mov [rdi+16], rax
    movabs rax, 0x5403fc0780000000
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vgf2p8affineinvqb ymm0, ymm1, ymm2, 37
    call mix
    lea rdi, a[rip]
    movabs rax, 0xc9ce29d17fffffff
    mov [rdi+0], rax
    movabs rax, 0x80807f7fffffffff
    mov [rdi+8], rax
    movabs rax, 0x7fffffff7fff8000
    mov [rdi+16], rax
    movabs rax, 0x9df36fcaa3810bfd
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0xff7f8001c0b31d58
    mov [rdi+0], rax
    movabs rax, 0xadfd283a80807f7f
    mov [rdi+8], rax
    movabs rax, 0x13304d85e9dc2e19
    mov [rdi+16], rax
    movabs rax, 0xc06639c300000001
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0xcd191b9e80807f7f
    mov [rdi+0], rax
    movabs rax, 0xba4a4f4d80008000
    mov [rdi+8], rax
    movabs rax, 0x5b1dde9300000001
    mov [rdi+16], rax
    movabs rax, 0xb3f719268c517453
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vgf2p8affineinvqb ymm0, ymm1, ymm2, 74
    call mix
    lea rdi, a[rip]
    movabs rax, 0xa71bfed5ffffffff
    mov [rdi+0], rax
    movabs rax, 0x18d52de8ec19b0c0
    mov [rdi+8], rax
    movabs rax, 0x1894cd25a
    mov [rdi+16], rax
    movabs rax, 0x80857a0ffffffff
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x80807f7fee331ad8
    mov [rdi+0], rax
    movabs rax, 0x82f2f59fb0876137
    mov [rdi+8], rax
    movabs rax, 0xdadcd86d1af0029c
    mov [rdi+16], rax
    movabs rax, 0x7fff8000
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x608364a97fffffff
    mov [rdi+0], rax
    movabs rax, 0x73ea2819851cc84e
    mov [rdi+8], rax
    movabs rax, 0xc55844a7d7a0ec31
    mov [rdi+16], rax
    movabs rax, 0x6576af777b0076d2
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vgf2p8affineinvqb ymm0, ymm1, ymm2, 111
    call mix
    call show
# vgf2p8mulb
    xor r15d, r15d
    lea rdi, a[rip]
    movabs rax, 0xffffffff80807f7f
    mov [rdi+0], rax
    movabs rax, 0x41ce67a27fff7fff
    mov [rdi+8], rax
    movabs rax, 0x60a889b4cd7cd176
    mov [rdi+16], rax
    movabs rax, 0x9e1d3caa80000000
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0xe8ddaf667fffffff
    mov [rdi+0], rax
    movabs rax, 0x3b37e4bb63006987
    mov [rdi+8], rax
    movabs rax, 0xffffffff7fff8000
    mov [rdi+16], rax
    movabs rax, 0x800080002677e97c
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x7d54c4848d2f706b
    mov [rdi+0], rax
    movabs rax, 0x1901880c80008000
    mov [rdi+8], rax
    movabs rax, 0x800000007fffffff
    mov [rdi+16], rax
    movabs rax, 0x1eed3f50bcd24821
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vgf2p8mulb ymm0, ymm1, ymmword ptr c[rip]
    call mix
    lea rdi, a[rip]
    movabs rax, 0xe63df8b380000000
    mov [rdi+0], rax
    movabs rax, 0x5d3073b15e62f3b2
    mov [rdi+8], rax
    movabs rax, 0xd4a842fdffffffff
    mov [rdi+16], rax
    movabs rax, 0x8000800043c4b8b4
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0xaaf2f4f6ff7f8001
    mov [rdi+0], rax
    movabs rax, 0x433af9c6ffffffff
    mov [rdi+8], rax
    movabs rax, 0xffffffff45ca3d30
    mov [rdi+16], rax
    movabs rax, 0x28fc9fb826f4e796
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x9c015d978b5fc4f1
    mov [rdi+0], rax
    movabs rax, 0xa8f2a8907fffffff
    mov [rdi+8], rax
    movabs rax, 0x4285c28496d86ecd
    mov [rdi+16], rax
    movabs rax, 0x5cd8ace67fff7fff
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vgf2p8mulb ymm0, ymm1, ymmword ptr c[rip]
    call mix
    lea rdi, a[rip]
    movabs rax, 0x80807f7f8ae3bfc4
    mov [rdi+0], rax
    movabs rax, 0xf191bcbe587be29f
    mov [rdi+8], rax
    movabs rax, 0x59485385454e1aa7
    mov [rdi+16], rax
    movabs rax, 0x1c39dd0f134abe22
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x1260d980ed36d999
    mov [rdi+0], rax
    movabs rax, 0x7fff800000000000
    mov [rdi+8], rax
    movabs rax, 0x4f2f92da31ff2a7a
    mov [rdi+16], rax
    movabs rax, 0x17fffffff
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0xfb9985627fff7fff
    mov [rdi+0], rax
    movabs rax, 0xc8ea0b5ef9670c3f
    mov [rdi+8], rax
    movabs rax, 0xff7f80018ad6a94d
    mov [rdi+16], rax
    movabs rax, 0x5aaf1343160831d0
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vgf2p8mulb ymm0, ymm1, ymmword ptr c[rip]
    call mix
    lea rdi, a[rip]
    movabs rax, 0x1ecdf68bc
    mov [rdi+0], rax
    movabs rax, 0x80807f7f7c63a7b9
    mov [rdi+8], rax
    movabs rax, 0xffffffffff7f8001
    mov [rdi+16], rax
    movabs rax, 0xf05afc5380000000
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0xece311d2ff7f8001
    mov [rdi+0], rax
    movabs rax, 0x52ac5927fff7fff
    mov [rdi+8], rax
    movabs rax, 0xaf8b5cf0cba2c3e2
    mov [rdi+16], rax
    movabs rax, 0xeee97b57e5f9db57
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0xff7f8001
    mov [rdi+0], rax
    movabs rax, 0xf50893e7ffffffff
    mov [rdi+8], rax
    movabs rax, 0x7fffffff6a093f7f
    mov [rdi+16], rax
    movabs rax, 0xc4445b4d850f6763
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vgf2p8mulb ymm0, ymm1, ymmword ptr c[rip]
    call mix
    call show
# vaes
    xor r15d, r15d
    lea rdi, a[rip]
    movabs rax, 0x80008000cecc6f9f
    mov [rdi+0], rax
    movabs rax, 0xd558a94880000000
    mov [rdi+8], rax
    movabs rax, 0x8000800080008000
    mov [rdi+16], rax
    movabs rax, 0x7fff800080000000
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x5a15cb6080008000
    mov [rdi+0], rax
    movabs rax, 0x6a08d7203c00c0c5
    mov [rdi+8], rax
    movabs rax, 0x80807f7f7fffffff
    mov [rdi+16], rax
    movabs rax, 0x2f509dd9c89ddacc
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0xff7f80017fff8000
    mov [rdi+0], rax
    movabs rax, 0x2f3cd9ce92c96dd3
    mov [rdi+8], rax
    movabs rax, 0x8000800000000001
    mov [rdi+16], rax
    movabs rax, 0xca522f49345219b4
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vaesenc ymm0, ymm1, ymm2
    vaesdeclast ymm1, ymm1, ymm2
    vpclmulqdq ymm2, ymm1, ymm2, 0x11
    call mix
    lea rdi, a[rip]
    movabs rax, 0xff7f800100000001
    mov [rdi+0], rax
    movabs rax, 0xff7f800180000000
    mov [rdi+8], rax
    movabs rax, 0x11e4979a5ee87d60
    mov [rdi+16], rax
    movabs rax, 0xfffe853cfd8e5402
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x8000000080000000
    mov [rdi+0], rax
    movabs rax, 0xf1a64ef9ffffffff
    mov [rdi+8], rax
    movabs rax, 0xe96fef8c79d19c44
    mov [rdi+16], rax
    movabs rax, 0x180807f7f
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x8000000028935387
    mov [rdi+0], rax
    movabs rax, 0xee757ce180807f7f
    mov [rdi+8], rax
    movabs rax, 0x244a38e67fffffff
    mov [rdi+16], rax
    movabs rax, 0x3152722b51c85121
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vaesenc ymm0, ymm1, ymm2
    vaesdeclast ymm1, ymm1, ymm2
    vpclmulqdq ymm2, ymm1, ymm2, 0x11
    call mix
    lea rdi, a[rip]
    movabs rax, 0xb9f9e05380000000
    mov [rdi+0], rax
    movabs rax, 0x5f4fef04ab158606
    mov [rdi+8], rax
    movabs rax, 0x1ec7bc7e5
    mov [rdi+16], rax
    movabs rax, 0xb9b778fd
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x180008000
    mov [rdi+0], rax
    movabs rax, 0x91550cc0ff7f8001
    mov [rdi+8], rax
    movabs rax, 0xf276e502cdb17a65
    mov [rdi+16], rax
    movabs rax, 0xffffffff80000000
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x80f8bc6cef235f61
    mov [rdi+0], rax
    movabs rax, 0x1ad666fe80008000
    mov [rdi+8], rax
    movabs rax, 0x9a6500d87fff8000
    mov [rdi+16], rax
    movabs rax, 0x30d7b7357d0bb2fa
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vaesenc ymm0, ymm1, ymm2
    vaesdeclast ymm1, ymm1, ymm2
    vpclmulqdq ymm2, ymm1, ymm2, 0x11
    call mix
    lea rdi, a[rip]
    movabs rax, 0x64126ab80807f7f
    mov [rdi+0], rax
    movabs rax, 0xd48bd22959c5150
    mov [rdi+8], rax
    movabs rax, 0x8000000000000000
    mov [rdi+16], rax
    movabs rax, 0x80807f7f06352903
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x2ebc82b5102a1b3d
    mov [rdi+0], rax
    movabs rax, 0x7fffffff
    mov [rdi+8], rax
    movabs rax, 0xb00f8d597fff8000
    mov [rdi+16], rax
    movabs rax, 0x2a96bad29fb88334
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x6abe0a4f7fff8000
    mov [rdi+0], rax
    movabs rax, 0x551a62fb963e29bc
    mov [rdi+8], rax
    movabs rax, 0x7fff80007dd2f431
    mov [rdi+16], rax
    movabs rax, 0x77e69a07e1c9c4ea
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vaesenc ymm0, ymm1, ymm2
    vaesdeclast ymm1, ymm1, ymm2
    vpclmulqdq ymm2, ymm1, ymm2, 0x11
    call mix
    call show
# vpdpbusd
    xor r15d, r15d
    lea rdi, a[rip]
    movabs rax, 0xc3e551f7fc0b5f22
    mov [rdi+0], rax
    movabs rax, 0x7fff800080008000
    mov [rdi+8], rax
    movabs rax, 0x48b70b1bb3ba97b4
    mov [rdi+16], rax
    movabs rax, 0x58dbe05aa244483d
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0xec2d2a761cb0f95a
    mov [rdi+0], rax
    movabs rax, 0xa68dad6a
    mov [rdi+8], rax
    movabs rax, 0x7fff800066a1b955
    mov [rdi+16], rax
    movabs rax, 0x17063b9791941c14
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x7fffffff80807f7f
    mov [rdi+0], rax
    movabs rax, 0xcdf1f4947b614f9
    mov [rdi+8], rax
    movabs rax, 0x7fff7fff00000000
    mov [rdi+16], rax
    movabs rax, 0xff7f8001413094ab
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    {vex} vpdpbusd ymm0, ymm1, ymm2
    call mix
    lea rdi, a[rip]
    movabs rax, 0xf2256fae80008000
    mov [rdi+0], rax
    movabs rax, 0x8000800080807f7f
    mov [rdi+8], rax
    movabs rax, 0xed2356b480c62e91
    mov [rdi+16], rax
    movabs rax, 0x72334f1480000000
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x20c0baf4fa8aa856
    mov [rdi+0], rax
    movabs rax, 0x4601c2cbcc243204
    mov [rdi+8], rax
    movabs rax, 0x1e1dc9e6cd208140
    mov [rdi+16], rax
    movabs rax, 0xb5040cc4da4fd5c
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0xa86d6c5505da346b
    mov [rdi+0], rax
    movabs rax, 0x665a21fc7fff8000
    mov [rdi+8], rax
    movabs rax, 0xf9f10890a4ef6c34
    mov [rdi+16], rax
    movabs rax, 0xffffffff1c005ba2
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    {vex} vpdpbusd ymm0, ymm1, ymm2
    call mix
    lea rdi, a[rip]
    movabs rax, 0x7fff80004f8574fd
    mov [rdi+0], rax
    movabs rax, 0x7fff8000c2137850
    mov [rdi+8], rax
    movabs rax, 0xefe3b14bfc45975
    mov [rdi+16], rax
    movabs rax, 0xc90d529f68562c8d
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0xf184505000a4446b
    mov [rdi+0], rax
    movabs rax, 0x626ce250eca5b533
    mov [rdi+8], rax
    movabs rax, 0x7fffffff0a00666d
    mov [rdi+16], rax
    movabs rax, 0x7fff8000faadda60
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x7fff7fffb1c76ae4
    mov [rdi+0], rax
    movabs rax, 0x6e433b6ffffffff
    mov [rdi+8], rax
    movabs rax, 0x1a6f5c46afb02c1c
    mov [rdi+16], rax
    movabs rax, 0x4a60d52500000000
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    {vex} vpdpbusd ymm0, ymm1, ymm2
    call mix
    lea rdi, a[rip]
    movabs rax, 0xf669c62694a7afc3
    mov [rdi+0], rax
    movabs rax, 0xffffffff0e83b279
    mov [rdi+8], rax
    movabs rax, 0x180807f7f
    mov [rdi+16], rax
    movabs rax, 0xff7f80018913be9a
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x5d3ef75280000000
    mov [rdi+0], rax
    movabs rax, 0x8000800080008000
    mov [rdi+8], rax
    movabs rax, 0xff7f800180008000
    mov [rdi+16], rax
    movabs rax, 0xca26f54f682215ff
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x7fff7ffff58546a5
    mov [rdi+0], rax
    movabs rax, 0xa116145faf85d8ae
    mov [rdi+8], rax
    movabs rax, 0x80015dfca4235c05
    mov [rdi+16], rax
    movabs rax, 0x6b6f7ab6404ce275
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    {vex} vpdpbusd ymm0, ymm1, ymm2
    call mix
    call show
# vpdpbusd xmm
    xor r15d, r15d
    lea rdi, a[rip]
    movabs rax, 0x7fffffff8718b3d5
    mov [rdi+0], rax
    movabs rax, 0x2f03a4a90e94eaca
    mov [rdi+8], rax
    movabs rax, 0x95ac049e45c74c28
    mov [rdi+16], rax
    movabs rax, 0x51bcfd3c
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x174e5de92
    mov [rdi+0], rax
    movabs rax, 0xe371528e319fd44c
    mov [rdi+8], rax
    movabs rax, 0xffffffff8ce6375e
    mov [rdi+16], rax
    movabs rax, 0x20ba90999d70526c
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0xbe86f52f7f8b7282
    mov [rdi+0], rax
    movabs rax, 0x9d9c67cd80000000
    mov [rdi+8], rax
    movabs rax, 0x20e9fe581640ef6f
    mov [rdi+16], rax
    movabs rax, 0x44ef7487fff8000
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    {vex} vpdpbusd xmm0, xmm1, xmmword ptr c[rip]
    call mix
    lea rdi, a[rip]
    movabs rax, 0x9e7b28cd7fff7fff
    mov [rdi+0], rax
    movabs rax, 0x7c952d3a80000000
    mov [rdi+8], rax
    movabs rax, 0x1dfaea5c9
    mov [rdi+16], rax
    movabs rax, 0xff7f800100000000
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x80000000bd38383d
    mov [rdi+0], rax
    movabs rax, 0x72c9276300000001
    mov [rdi+8], rax
    movabs rax, 0x7fff7fff7fff7fff
    mov [rdi+16], rax
    movabs rax, 0xffffffff7fff8000
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x793a9d2016cbcf90
    mov [rdi+0], rax
    movabs rax, 0x60414cee8ce73a56
    mov [rdi+8], rax
    movabs rax, 0xc923d09c812880d0
    mov [rdi+16], rax
    movabs rax, 0xbdade0dde2d7d43e
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    {vex} vpdpbusd xmm0, xmm1, xmmword ptr c[rip]
    call mix
    lea rdi, a[rip]
    movabs rax, 0xf324a26080000000
    mov [rdi+0], rax
    movabs rax, 0x6f633f1dff1d8bac
    mov [rdi+8], rax
    movabs rax, 0x1ffffffff
    mov [rdi+16], rax
    movabs rax, 0x9032d59afade84ab
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x58306b3004488396
    mov [rdi+0], rax
    movabs rax, 0x7fff7fff426cd391
    mov [rdi+8], rax
    movabs rax, 0x800000007fff7fff
    mov [rdi+16], rax
    movabs rax, 0x7fff80006f02848f
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x6429006880000000
    mov [rdi+0], rax
    movabs rax, 0x9433d22e80008000
    mov [rdi+8], rax
    movabs rax, 0x8fb0b51141970324
    mov [rdi+16], rax
    movabs rax, 0x22f0b0cd28391318
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    {vex} vpdpbusd xmm0, xmm1, xmmword ptr c[rip]
    call mix
    lea rdi, a[rip]
    movabs rax, 0xff7f800195a8d2f1
    mov [rdi+0], rax
    movabs rax, 0x57dc8fb84641c162
    mov [rdi+8], rax
    movabs rax, 0x80807f7f7ec5612e
    mov [rdi+16], rax
    movabs rax, 0xf799acbd4a053e31
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x252c7f77
    mov [rdi+0], rax
    movabs rax, 0x708c6b8887a28a3f
    mov [rdi+8], rax
    movabs rax, 0x7fff7ffff416f4fb
    mov [rdi+16], rax
    movabs rax, 0xff7f800113494a8f
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x80000000b0b1b25f
    mov [rdi+0], rax
    movabs rax, 0x7fff8000ffffffff
    mov [rdi+8], rax
    movabs rax, 0x65d72f41062f3e10
    mov [rdi+16], rax
    movabs rax, 0xa05a558c260accd4
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    {vex} vpdpbusd xmm0, xmm1, xmmword ptr c[rip]
    call mix
    call show
# vpdpbusds
    xor r15d, r15d
    lea rdi, a[rip]
    movabs rax, 0x34e5602aeefd4ef7
    mov [rdi+0], rax
    movabs rax, 0xa312d6be00000001
    mov [rdi+8], rax
    movabs rax, 0xbd2edd93
    mov [rdi+16], rax
    movabs rax, 0xaa61beddb204a9d4
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x7fff8000dc0a3281
    mov [rdi+0], rax
    movabs rax, 0x80000000b304c02f
    mov [rdi+8], rax
    movabs rax, 0x80807f7fb387016b
    mov [rdi+16], rax
    movabs rax, 0x9bfa37c6c9c5bdcf
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x800000005bf0826b
    mov [rdi+0], rax
    movabs rax, 0x8000800051ca52b4
    mov [rdi+8], rax
    movabs rax, 0xd3e1e2ade300211b
    mov [rdi+16], rax
    movabs rax, 0x2be0f3937fff8000
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    {vex} vpdpbusds ymm0, ymm1, ymm2
    call mix
    lea rdi, a[rip]
    movabs rax, 0x375122459ac79838
    mov [rdi+0], rax
    movabs rax, 0x39fbbd1a5189956d
    mov [rdi+8], rax
    movabs rax, 0xf2233e7
    mov [rdi+16], rax
    movabs rax, 0xff7f8001bed82079
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x6407e50
    mov [rdi+0], rax
    movabs rax, 0x99a062eac2fdf69a
    mov [rdi+8], rax
    movabs rax, 0x162f58296
    mov [rdi+16], rax
    movabs rax, 0x2d283972e8ae30df
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0xb20c35b20b358738
    mov [rdi+0], rax
    movabs rax, 0x49fedae90dc04773
    mov [rdi+8], rax
    movabs rax, 0x8000800000000000
    mov [rdi+16], rax
    movabs rax, 0xffffffff
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    {vex} vpdpbusds ymm0, ymm1, ymm2
    call mix
    lea rdi, a[rip]
    movabs rax, 0x2c226ee7ffffffff
    mov [rdi+0], rax
    movabs rax, 0x100000001
    mov [rdi+8], rax
    movabs rax, 0xff7f80018303d6f5
    mov [rdi+16], rax
    movabs rax, 0xccb3c8f1c1092543
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x3e82b5d6b13ff131
    mov [rdi+0], rax
    movabs rax, 0xffffffff63d74e1d
    mov [rdi+8], rax
    movabs rax, 0xff62320987670900
    mov [rdi+16], rax
    movabs rax, 0x48f72490e480b8ed
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0xffffffff
    mov [rdi+0], rax
    movabs rax, 0x5e13fb2249182e66
    mov [rdi+8], rax
    movabs rax, 0x767bb27ed60c0c24
    mov [rdi+16], rax
    movabs rax, 0x172b96a4be9a793c
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    {vex} vpdpbusds ymm0, ymm1, ymm2
    call mix
    lea rdi, a[rip]
    movabs rax, 0x7fff8000ff7f8001
    mov [rdi+0], rax
    movabs rax, 0x31d62733eac0106d
    mov [rdi+8], rax
    movabs rax, 0x55fbf31b80000000
    mov [rdi+16], rax
    movabs rax, 0x9f58acf83cae117
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x1844da162
    mov [rdi+0], rax
    movabs rax, 0x7fffffff1cd69d9c
    mov [rdi+8], rax
    movabs rax, 0x1c523b25b701bccd
    mov [rdi+16], rax
    movabs rax, 0x6f7db03afd58ebf9
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x9517b2988bf03b15
    mov [rdi+0], rax
    movabs rax, 0xe67d4e66119017bc
    mov [rdi+8], rax
    movabs rax, 0x80807f7f80807f7f
    mov [rdi+16], rax
    movabs rax, 0x7fff8000cffa1cc1
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    {vex} vpdpbusds ymm0, ymm1, ymm2
    call mix
    call show
# vpdpbusds xmm
    xor r15d, r15d
    lea rdi, a[rip]
    movabs rax, 0x800000009d583f71
    mov [rdi+0], rax
    movabs rax, 0x1ecb0d7ce
    mov [rdi+8], rax
    movabs rax, 0xff7f8001ffffffff
    mov [rdi+16], rax
    movabs rax, 0x432352bdf9fd7d97
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0xea5e00d80000000
    mov [rdi+0], rax
    movabs rax, 0xa2640d8a7fffffff
    mov [rdi+8], rax
    movabs rax, 0xa51c68597fffffff
    mov [rdi+16], rax
    movabs rax, 0xe6b7ae3652410a90
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x12f371008
    mov [rdi+0], rax
    movabs rax, 0xddac1723ef71760e
    mov [rdi+8], rax
    movabs rax, 0xa811155762026eb8
    mov [rdi+16], rax
    movabs rax, 0xa7a8095f7fffffff
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    {vex} vpdpbusds xmm0, xmm1, xmmword ptr c[rip]
    call mix
    lea rdi, a[rip]
    movabs rax, 0x453c59a63d6c0841
    mov [rdi+0], rax
    movabs rax, 0xffffffffaca9b11e
    mov [rdi+8], rax
    movabs rax, 0x180000000
    mov [rdi+16], rax
    movabs rax, 0xb10c4e2eab7041db
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0xf12d42380008000
    mov [rdi+0], rax
    movabs rax, 0xff7f800196918fef
    mov [rdi+8], rax
    movabs rax, 0x7fff800000000001
    mov [rdi+16], rax
    movabs rax, 0x7fff800080008000
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0xff7f80019b9e47db
    mov [rdi+0], rax
    movabs rax, 0x72cd165c7fff8000
    mov [rdi+8], rax
    movabs rax, 0x0
    mov [rdi+16], rax
    movabs rax, 0xd810741f7fff7fff
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    {vex} vpdpbusds xmm0, xmm1, xmmword ptr c[rip]
    call mix
    lea rdi, a[rip]
    movabs rax, 0xc2d28caf602d22d8
    mov [rdi+0], rax
    movabs rax, 0x100000000
    mov [rdi+8], rax
    movabs rax, 0xe57008ab7fffffff
    mov [rdi+16], rax
    movabs rax, 0x7fff7fff
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0xea938c7080008000
    mov [rdi+0], rax
    movabs rax, 0xffffffff97b3a9f9
    mov [rdi+8], rax
    movabs rax, 0x8000000080807f7f
    mov [rdi+16], rax
    movabs rax, 0x7fffffffff7f8001
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x7fffffffcaa82632
    mov [rdi+0], rax
    movabs rax, 0xff7f8001
    mov [rdi+8], rax
    movabs rax, 0x731814a0a2d72c4
    mov [rdi+16], rax
    movabs rax, 0x6c3deb2b80008000
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    {vex} vpdpbusds xmm0, xmm1, xmmword ptr c[rip]
    call mix
    lea rdi, a[rip]
    movabs rax, 0x4a298d17966efcdd
    mov [rdi+0], rax
    movabs rax, 0x2912d7e5f09b9865
    mov [rdi+8], rax
    movabs rax, 0x1b9140f080008000
    mov [rdi+16], rax
    movabs rax, 0xffffffff0a75f63d
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0xecbc96ab00000001
    mov [rdi+0], rax
    movabs rax, 0x80008000a0c9eea9
    mov [rdi+8], rax
    movabs rax, 0x1ee712d01cd8c8be
    mov [rdi+16], rax
    movabs rax, 0x9732f984ddacbff4
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0xe16aab40f57012d6
    mov [rdi+0], rax
    movabs rax, 0x80000000e3d51604
    mov [rdi+8], rax
    movabs rax, 0x7fff8000a7e5c68a
    mov [rdi+16], rax
    movabs rax, 0x1702371c7fff7fff
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    {vex} vpdpbusds xmm0, xmm1, xmmword ptr c[rip]
    call mix
    call show
# vpdpwssd
    xor r15d, r15d
    lea rdi, a[rip]
    movabs rax, 0x942a91c400000000
    mov [rdi+0], rax
    movabs rax, 0x63abcdf580008000
    mov [rdi+8], rax
    movabs rax, 0xdcca6afc80807f7f
    mov [rdi+16], rax
    movabs rax, 0xff7f8001433701ed
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x4347524830944854
    mov [rdi+0], rax
    movabs rax, 0xbbc7ea25ff7f8001
    mov [rdi+8], rax
    movabs rax, 0xa092bf0300000000
    mov [rdi+16], rax
    movabs rax, 0x81cf5721ffffffff
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0xeb572a1f10b4250a
    mov [rdi+0], rax
    movabs rax, 0x80807f7f80807f7f
    mov [rdi+8], rax
    movabs rax, 0x44a756a1ef6e647d
    mov [rdi+16], rax
    movabs rax, 0x80807f7f7fff7fff
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    {vex} vpdpwssd ymm0, ymm1, ymm2
    call mix
    lea rdi, a[rip]
    movabs rax, 0x800000009e6597ca
    mov [rdi+0], rax
    movabs rax, 0x7fff8000
    mov [rdi+8], rax
    movabs rax, 0x80000000d8358afb
    mov [rdi+16], rax
    movabs rax, 0xacad9417
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0xffffffff00000000
    mov [rdi+0], rax
    movabs rax, 0xd6234f1f8c3dba2a
    mov [rdi+8], rax
    movabs rax, 0x1
    mov [rdi+16], rax
    movabs rax, 0x7fffffff19d2ded3
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x20caf23d2906b552
    mov [rdi+0], rax
    movabs rax, 0x5f72367d80008000
    mov [rdi+8], rax
    movabs rax, 0x7fff7fffba802e62
    mov [rdi+16], rax
    movabs rax, 0x9501bdf2
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    {vex} vpdpwssd ymm0, ymm1, ymm2
    call mix
    lea rdi, a[rip]
    movabs rax, 0x80807f7ff991c20d
    mov [rdi+0], rax
    movabs rax, 0x361c58b2a20183a2
    mov [rdi+8], rax
    movabs rax, 0x7b69955f80807f7f
    mov [rdi+16], rax
    movabs rax, 0xffffffff826bf160
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x800080007fffffff
    mov [rdi+0], rax
    movabs rax, 0xba960430fd9390d4
    mov [rdi+8], rax
    movabs rax, 0x6b87892380807f7f
    mov [rdi+16], rax
    movabs rax, 0xaf7b67f964ff6e51
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0xdad3373c65e24e5d
    mov [rdi+0], rax
    movabs rax, 0x7fff7fff00000001
    mov [rdi+8], rax
    movabs rax, 0x2691d8fbf651a1e3
    mov [rdi+16], rax
    movabs rax, 0x9a2151b991a032c3
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    {vex} vpdpwssd ymm0, ymm1, ymm2
    call mix
    lea rdi, a[rip]
    movabs rax, 0x4b8b83de7fffffff
    mov [rdi+0], rax
    movabs rax, 0x36969a197fff7fff
    mov [rdi+8], rax
    movabs rax, 0x7ba1de9200d4fdee
    mov [rdi+16], rax
    movabs rax, 0x17fffffff
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x80807f7f279fb682
    mov [rdi+0], rax
    movabs rax, 0x0
    mov [rdi+8], rax
    movabs rax, 0x133e1c347fffffff
    mov [rdi+16], rax
    movabs rax, 0x5512769c00000000
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0xc37102c2e68d15db
    mov [rdi+0], rax
    movabs rax, 0x2db18fd600000000
    mov [rdi+8], rax
    movabs rax, 0x7fff7fff4d16f53f
    mov [rdi+16], rax
    movabs rax, 0x28427a0700000001
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    {vex} vpdpwssd ymm0, ymm1, ymm2
    call mix
    call show
# vpdpwssd xmm
    xor r15d, r15d
    lea rdi, a[rip]
    movabs rax, 0x9e387f14
    mov [rdi+0], rax
    movabs rax, 0xf9691844e74aba31
    mov [rdi+8], rax
    movabs rax, 0xff7f8001ff7f8001
    mov [rdi+16], rax
    movabs rax, 0x3fb1d9518bea79dd
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x7fffffffff7f8001
    mov [rdi+0], rax
    movabs rax, 0x5632860b43362e72
    mov [rdi+8], rax
    movabs rax, 0xba429289de62947a
    mov [rdi+16], rax
    movabs rax, 0x100000001
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x7f0d4b2e80000000
    mov [rdi+0], rax
    movabs rax, 0x800080007c60723f
    mov [rdi+8], rax
    movabs rax, 0x9b03e74080000000
    mov [rdi+16], rax
    movabs rax, 0x9911064c00000001
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    {vex} vpdpwssd xmm0, xmm1, xmmword ptr c[rip]
    call mix
    lea rdi, a[rip]
    movabs rax, 0x9bbe8f90fa946816
    mov [rdi+0], rax
    movabs rax, 0x681f2886c845541f
    mov [rdi+8], rax
    movabs rax, 0xc827261980008000
    mov [rdi+16], rax
    movabs rax, 0x80008000ffffffff
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0xad1d2d0144b08adc
    mov [rdi+0], rax
    movabs rax, 0xffffffff
    mov [rdi+8], rax
    movabs rax, 0xf82cec8b80008000
    mov [rdi+16], rax
    movabs rax, 0x97750903ebd9c929
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0xfaf8a17800000001
    mov [rdi+0], rax
    movabs rax, 0x88bf3f07e45bc12c
    mov [rdi+8], rax
    movabs rax, 0x180807f7f
    mov [rdi+16], rax
    movabs rax, 0xcced8ca380807f7f
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    {vex} vpdpwssd xmm0, xmm1, xmmword ptr c[rip]
    call mix
    lea rdi, a[rip]
    movabs rax, 0x4e3433ec7fff7fff
    mov [rdi+0], rax
    movabs rax, 0x7fff800007ba59be
    mov [rdi+8], rax
    movabs rax, 0x30bdb85537caa05
    mov [rdi+16], rax
    movabs rax, 0x7fff800000000001
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x9943775a3dfefee1
    mov [rdi+0], rax
    movabs rax, 0x7fff7fff5190512a
    mov [rdi+8], rax
    movabs rax, 0x5c17f18042012c20
    mov [rdi+16], rax
    movabs rax, 0x9308b509c1c4854f
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x1714d25680008000
    mov [rdi+0], rax
    movabs rax, 0x2dc17e5a00000001
    mov [rdi+8], rax
    movabs rax, 0x8000800028039aa1
    mov [rdi+16], rax
    movabs rax, 0x1e5abb4bb
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    {vex} vpdpwssd xmm0, xmm1, xmmword ptr c[rip]
    call mix
    lea rdi, a[rip]
    movabs rax, 0x7fffffffa55041b7
    mov [rdi+0], rax
    movabs rax, 0xff7f8001ab5bb14b
    mov [rdi+8], rax
    movabs rax, 0xbeb48d7669dc34a3
    mov [rdi+16], rax
    movabs rax, 0xd24ab582b064b4cb
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0xd1700be5d3411567
    mov [rdi+0], rax
    movabs rax, 0xf659193300000000
    mov [rdi+8], rax
    movabs rax, 0x7fffffff4f3f6d48
    mov [rdi+16], rax
    movabs rax, 0xa0e04d85907cf6b2
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x8000800054e873b6
    mov [rdi+0], rax
    movabs rax, 0x60d2a484004adf3d
    mov [rdi+8], rax
    movabs rax, 0xffffffff80000000
    mov [rdi+16], rax
    movabs rax, 0xaabde9c1aacf600b
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    {vex} vpdpwssd xmm0, xmm1, xmmword ptr c[rip]
    call mix
    call show
# vpdpwssds
    xor r15d, r15d
    lea rdi, a[rip]
    movabs rax, 0x3409bc0080008000
    mov [rdi+0], rax
    movabs rax, 0x80807f7f0aa82a86
    mov [rdi+8], rax
    movabs rax, 0x912731477fffffff
    mov [rdi+16], rax
    movabs rax, 0xf60e30c394e95197
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0xa06a4793d5dbe3af
    mov [rdi+0], rax
    movabs rax, 0x80807f7f80807f7f
    mov [rdi+8], rax
    movabs rax, 0x5d92f6a335686c76
    mov [rdi+16], rax
    movabs rax, 0x1741772680000000
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0xe878a6ae794999f4
    mov [rdi+0], rax
    movabs rax, 0xff7f800180000000
    mov [rdi+8], rax
    movabs rax, 0x6fb0f856fe1c2ef
    mov [rdi+16], rax
    movabs rax, 0x81747ce05ec4c555
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    {vex} vpdpwssds ymm0, ymm1, ymm2
    call mix
    lea rdi, a[rip]
    movabs rax, 0xf8bf887bb6174b0c
    mov [rdi+0], rax
    movabs rax, 0xff7f800125213b6a
    mov [rdi+8], rax
    movabs rax, 0x8ccea0bd80008000
    mov [rdi+16], rax
    movabs rax, 0x397651607fff7fff
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x8000000007bb138b
    mov [rdi+0], rax
    movabs rax, 0xf132e2affffffff
    mov [rdi+8], rax
    movabs rax, 0x56212603d6cdfc18
    mov [rdi+16], rax
    movabs rax, 0x80807f7f00000001
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x13b159dd7
    mov [rdi+0], rax
    movabs rax, 0x17fff7fff
    mov [rdi+8], rax
    movabs rax, 0x80807f7f4d885ffa
    mov [rdi+16], rax
    movabs rax, 0xffffffff80807f7f
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    {vex} vpdpwssds ymm0, ymm1, ymm2
    call mix
    lea rdi, a[rip]
    movabs rax, 0x99dae6171065844f
    mov [rdi+0], rax
    movabs rax, 0x2bcfc7b4ff7f8001
    mov [rdi+8], rax
    movabs rax, 0x80000000543c778d
    mov [rdi+16], rax
    movabs rax, 0x13508811ffffffff
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x1ae445358
    mov [rdi+0], rax
    movabs rax, 0x89bf311dd8be1ac
    mov [rdi+8], rax
    movabs rax, 0xce7ab1acffffffff
    mov [rdi+16], rax
    movabs rax, 0x7fff7ffff14d9e39
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x990f9d0b80000000
    mov [rdi+0], rax
    movabs rax, 0xc6621d2b80000000
    mov [rdi+8], rax
    movabs rax, 0xffffffff7fff7fff
    mov [rdi+16], rax
    movabs rax, 0x5e7eb2b87fff8000
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    {vex} vpdpwssds ymm0, ymm1, ymm2
    call mix
    lea rdi, a[rip]
    movabs rax, 0x80807f7f00000000
    mov [rdi+0], rax
    movabs rax, 0x17bf5c44
    mov [rdi+8], rax
    movabs rax, 0x80000000ffffffff
    mov [rdi+16], rax
    movabs rax, 0xbbe0ccb180807f7f
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0xff7f80015c3afbf5
    mov [rdi+0], rax
    movabs rax, 0x66df3758062987c0
    mov [rdi+8], rax
    movabs rax, 0x18da8c6c8e74db36
    mov [rdi+16], rax
    movabs rax, 0xcad5f876ffffffff
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0xb9d33c97b290dd8d
    mov [rdi+0], rax
    movabs rax, 0x888c4434ffffffff
    mov [rdi+8], rax
    movabs rax, 0xd1b29c70d619149e
    mov [rdi+16], rax
    movabs rax, 0x7fff8000ebe70b13
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    {vex} vpdpwssds ymm0, ymm1, ymm2
    call mix
    call show
# vpdpwssds xmm
    xor r15d, r15d
    lea rdi, a[rip]
    movabs rax, 0xcb174f38f06a072
    mov [rdi+0], rax
    movabs rax, 0x7fff800021f66680
    mov [rdi+8], rax
    movabs rax, 0x80807f7f7fff8000
    mov [rdi+16], rax
    movabs rax, 0x6e7181d9ffffffff
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x60efe0a880000000
    mov [rdi+0], rax
    movabs rax, 0xf5e8a173c6face74
    mov [rdi+8], rax
    movabs rax, 0xf8276ff80807f7f
    mov [rdi+16], rax
    movabs rax, 0x894070cb35d5ec3
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x13fa9b037
    mov [rdi+0], rax
    movabs rax, 0x1fc469bb61ab6201
    mov [rdi+8], rax
    movabs rax, 0xff7f8001202880ac
    mov [rdi+16], rax
    movabs rax, 0xff7f800180008000
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    {vex} vpdpwssds xmm0, xmm1, xmmword ptr c[rip]
    call mix
    lea rdi, a[rip]
    movabs rax, 0xffffffff6f683c3b
    mov [rdi+0], rax
    movabs rax, 0xdb72d4f8ee75b7fe
    mov [rdi+8], rax
    movabs rax, 0x32b2c4563a75ae94
    mov [rdi+16], rax
    movabs rax, 0xb41747f0a4b000e3
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0xffffffff
    mov [rdi+0], rax
    movabs rax, 0xf3992ed580000000
    mov [rdi+8], rax
    movabs rax, 0x1986129d0aafbf30
    mov [rdi+16], rax
    movabs rax, 0x4369607200000001
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0xf8b1160471c9d57d
    mov [rdi+0], rax
    movabs rax, 0xbf2ec0db949eab6f
    mov [rdi+8], rax
    movabs rax, 0xf4aa5c2dff7f8001
    mov [rdi+16], rax
    movabs rax, 0xbdeaf412a98a34d0
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    {vex} vpdpwssds xmm0, xmm1, xmmword ptr c[rip]
    call mix
    lea rdi, a[rip]
    movabs rax, 0x80000000259007e6
    mov [rdi+0], rax
    movabs rax, 0xecdd514600000001
    mov [rdi+8], rax
    movabs rax, 0xd236139168f63045
    mov [rdi+16], rax
    movabs rax, 0xef4de0df00000001
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x7fff7fffd67ac645
    mov [rdi+0], rax
    movabs rax, 0x7fff800080807f7f
    mov [rdi+8], rax
    movabs rax, 0x33096e5a726b0100
    mov [rdi+16], rax
    movabs rax, 0xf1ca58bb194f34e
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x60f7e1c9115c5a5a
    mov [rdi+0], rax
    movabs rax, 0xf175898ecd7656c5
    mov [rdi+8], rax
    movabs rax, 0xd2700df480807f7f
    mov [rdi+16], rax
    movabs rax, 0x7fff7fff1bd09723
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    {vex} vpdpwssds xmm0, xmm1, xmmword ptr c[rip]
    call mix
    lea rdi, a[rip]
    movabs rax, 0x80000000d5dc27ef
    mov [rdi+0], rax
    movabs rax, 0xe9bcf209d1f8868a
    mov [rdi+8], rax
    movabs rax, 0xb4c9d27a00000000
    mov [rdi+16], rax
    movabs rax, 0x7fffffffbb54f212
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x594cbaa080008000
    mov [rdi+0], rax
    movabs rax, 0x8caf06440dd43562
    mov [rdi+8], rax
    movabs rax, 0x7c20af8baafb4cbb
    mov [rdi+16], rax
    movabs rax, 0xd29adfebf5acf672
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x99ec6b0775a8cf61
    mov [rdi+0], rax
    movabs rax, 0x7fff8000a372590b
    mov [rdi+8], rax
    movabs rax, 0x8000800000000000
    mov [rdi+16], rax
    movabs rax, 0x32ab5146fc3e10d9
    mov [rdi+24], rax
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    {vex} vpdpwssds xmm0, xmm1, xmmword ptr c[rip]
    call mix
    call show
# vcvtph2ps
    xor r15d, r15d
    lea rdi, a[rip]
    movabs rax, 0xfe153c00c5b4eea9
    mov [rdi+0], rax
    movabs rax, 0x7c000000a25131fe
    mov [rdi+8], rax
    movabs rax, 0x6517007d0f83449b
    mov [rdi+16], rax
    movabs rax, 0x80017c0180010001
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x7c0080007e000200
    mov [rdi+0], rax
    movabs rax, 0x7c0002003c00
    mov [rdi+8], rax
    movabs rax, 0x7bff0200fbff7e00
    mov [rdi+16], rax
    movabs rax, 0x3fffbff0001fc00
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x3fffc00bdb4858e
    mov [rdi+0], rax
    movabs rax, 0x1bc8387104008001
    mov [rdi+8], rax
    movabs rax, 0x2007c0003fffe15
    mov [rdi+16], rax
    movabs rax, 0x62812f4c0f33f1e2
    mov [rdi+24], rax
    mov dword ptr control[rip], 0x1f80
    ldmxcsr control[rip]
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtph2ps ymm0, xmm1
    vcvtph2ps xmm2, qword ptr c[rip]
    stmxcsr control[rip]
    call mix
    lea rdi, a[rip]
    movabs rax, 0x80017bffbc1d0bf2
    mov [rdi+0], rax
    movabs rax, 0x3c007c00fe15fbff
    mov [rdi+8], rax
    movabs rax, 0xe6ef58daebe4003d
    mov [rdi+16], rax
    movabs rax, 0xfd55000116fafa89
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x86f22c06bc0003ff
    mov [rdi+0], rax
    movabs rax, 0xc501b36a800003ff
    mov [rdi+8], rax
    movabs rax, 0x7ecf815e7f0bb05b
    mov [rdi+16], rax
    movabs rax, 0xfe15000080007bff
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0xb39d1fee7c008001
    mov [rdi+0], rax
    movabs rax, 0xfbff7bff7e0003ff
    mov [rdi+8], rax
    movabs rax, 0xfc007c01fc00fbff
    mov [rdi+16], rax
    movabs rax, 0xc069ef1680010000
    mov [rdi+24], rax
    mov dword ptr control[rip], 0x3f80
    ldmxcsr control[rip]
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtph2ps ymm0, xmm1
    vcvtph2ps xmm2, qword ptr c[rip]
    stmxcsr control[rip]
    call mix
    lea rdi, a[rip]
    movabs rax, 0xfd558000c6cc1212
    mov [rdi+0], rax
    movabs rax, 0x7bfffbff7c008000
    mov [rdi+8], rax
    movabs rax, 0x40000000000bc00
    mov [rdi+16], rax
    movabs rax, 0xfbff7c007e007e00
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0xfe15884ef1b1
    mov [rdi+0], rax
    movabs rax, 0xbc0003ff80000200
    mov [rdi+8], rax
    movabs rax, 0xfd550200bc003c00
    mov [rdi+16], rax
    movabs rax, 0x8000fd55ec64a4e3
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x11267bddd9bbfcb6
    mov [rdi+0], rax
    movabs rax, 0x5a87fefe00008000
    mov [rdi+8], rax
    movabs rax, 0x7e003c00dde90c18
    mov [rdi+16], rax
    movabs rax, 0x8000fbff8001bc00
    mov [rdi+24], rax
    mov dword ptr control[rip], 0x5f80
    ldmxcsr control[rip]
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtph2ps ymm0, xmm1
    vcvtph2ps xmm2, qword ptr c[rip]
    stmxcsr control[rip]
    call mix
    lea rdi, a[rip]
    movabs rax, 0xbc0080017bff8001
    mov [rdi+0], rax
    movabs rax, 0xbc007c0100007bff
    mov [rdi+8], rax
    movabs rax, 0xbc00fd55f2aa4c8e
    mov [rdi+16], rax
    movabs rax, 0xbc00fbff1ff7d47d
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x80007e0002000001
    mov [rdi+0], rax
    movabs rax, 0x63c5e77ffe158000
    mov [rdi+8], rax
    movabs rax, 0x3c00fe153c79d18f
    mov [rdi+16], rax
    movabs rax, 0xfc0000013e0468b2
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x6a908ae29b2b9b64
    mov [rdi+0], rax
    movabs rax, 0x7bff000003ff0000
    mov [rdi+8], rax
    movabs rax, 0xfd557c01fbff03ff
    mov [rdi+16], rax
    movabs rax, 0x2fe7c1a8fd550400
    mov [rdi+24], rax
    mov dword ptr control[rip], 0x7f80
    ldmxcsr control[rip]
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtph2ps ymm0, xmm1
    vcvtph2ps xmm2, qword ptr c[rip]
    stmxcsr control[rip]
    call mix
    lea rdi, a[rip]
    movabs rax, 0xd4dbe851d43ee17b
    mov [rdi+0], rax
    movabs rax, 0xfd55fe153c00fc00
    mov [rdi+8], rax
    movabs rax, 0x3c00fbfffbff03ff
    mov [rdi+16], rax
    movabs rax, 0x4d76a691ec75fe5c
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0xfc00000102000001
    mov [rdi+0], rax
    movabs rax, 0x13c007e000001
    mov [rdi+8], rax
    movabs rax, 0x8001800075177943
    mov [rdi+16], rax
    movabs rax, 0x3ff000103ff7e00
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x180017e000001
    mov [rdi+0], rax
    movabs rax, 0xea9759f90400fe15
    mov [rdi+8], rax
    movabs rax, 0x922e8f1395bc7732
    mov [rdi+16], rax
    movabs rax, 0x80017e0000008000
    mov [rdi+24], rax
    mov dword ptr control[rip], 0x1fc0
    ldmxcsr control[rip]
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtph2ps ymm0, xmm1
    vcvtph2ps xmm2, qword ptr c[rip]
    stmxcsr control[rip]
    call mix
    lea rdi, a[rip]
    movabs rax, 0x7bff0001f1876b73
    mov [rdi+0], rax
    movabs rax, 0x3c000200fc003c00
    mov [rdi+8], rax
    movabs rax, 0x7c01000100003c00
    mov [rdi+16], rax
    movabs rax, 0x400bc00fc000000
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x8fc9a81a7bff0200
    mov [rdi+0], rax
    movabs rax, 0xcf75e2757bff3c00
    mov [rdi+8], rax
    movabs rax, 0x950c84940400fc00
    mov [rdi+16], rax
    movabs rax, 0xc56f0ad8fbff8000
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x3ff3c00bc00bc00
    mov [rdi+0], rax
    movabs rax, 0xfc0077b21aa1
    mov [rdi+8], rax
    movabs rax, 0x2c4110c7d5a8db89
    mov [rdi+16], rax
    movabs rax, 0x80017c00bc00bc00
    mov [rdi+24], rax
    mov dword ptr control[rip], 0x9f80
    ldmxcsr control[rip]
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtph2ps ymm0, xmm1
    vcvtph2ps xmm2, qword ptr c[rip]
    stmxcsr control[rip]
    call mix
    lea rdi, a[rip]
    movabs rax, 0x647d22ebbc00fbff
    mov [rdi+0], rax
    movabs rax, 0xaa3f0cf1b869f090
    mov [rdi+8], rax
    movabs rax, 0x200fbff8001fc00
    mov [rdi+16], rax
    movabs rax, 0xbc000400d206eb0a
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0xf25c3b6bfbfffe15
    mov [rdi+0], rax
    movabs rax, 0xfe1502000568067a
    mov [rdi+8], rax
    movabs rax, 0x3c00bc000001
    mov [rdi+16], rax
    movabs rax, 0xfd55040004000001
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x2000200fbff03ff
    mov [rdi+0], rax
    movabs rax, 0xfbff3c00fbff8001
    mov [rdi+8], rax
    movabs rax, 0xb81ea796fd557e00
    mov [rdi+16], rax
    movabs rax, 0x7ed73cd203fffc00
    mov [rdi+24], rax
    mov dword ptr control[rip], 0xffc0
    ldmxcsr control[rip]
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtph2ps ymm0, xmm1
    vcvtph2ps xmm2, qword ptr c[rip]
    stmxcsr control[rip]
    call mix
    call show
# vcvtps2ph 0
    xor r15d, r15d
    lea rdi, a[rip]
    movabs rax, 0xc77ff001477fefff
    mov [rdi+0], rax
    movabs rax, 0x33000000bf800000
    mov [rdi+8], rax
    movabs rax, 0x3c001000c0a21544
    mov [rdi+16], rax
    movabs rax, 0x35ffffff38000000
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x3380000033800000
    mov [rdi+0], rax
    movabs rax, 0x8000000000000001
    mov [rdi+8], rax
    movabs rax, 0xff80000038000000
    mov [rdi+16], rax
    movabs rax, 0xff80000033000001
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x807fffff7f800000
    mov [rdi+0], rax
    movabs rax, 0x477fe00033000000
    mov [rdi+8], rax
    movabs rax, 0x7fc00001387fe000
    mov [rdi+16], rax
    movabs rax, 0x387fe0003a2c942c
    mov [rdi+24], rax
    mov dword ptr control[rip], 0x1f80
    ldmxcsr control[rip]
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 0
    vcvtps2ph qword ptr c[rip], xmm2, 0
    vcvtps2ph xmmword ptr a[rip], ymm2, 0
    stmxcsr control[rip]
    call mix
    lea rdi, a[rip]
    movabs rax, 0x477fe00040af3c08
    mov [rdi+0], rax
    movabs rax, 0x387fdfffb4d34ef1
    mov [rdi+8], rax
    movabs rax, 0x387fc000b30e89c7
    mov [rdi+16], rax
    movabs rax, 0x477fefff33000001
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0xb340000033000000
    mov [rdi+0], rax
    movabs rax, 0xff800000477ff000
    mov [rdi+8], rax
    movabs rax, 0x387fc0007fc00001
    mov [rdi+16], rax
    movabs rax, 0xb3400000ffd54321
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x35d4070c3c003000
    mov [rdi+0], rax
    movabs rax, 0x477fefff00000001
    mov [rdi+8], rax
    movabs rax, 0x387fc000387fc000
    mov [rdi+16], rax
    movabs rax, 0x33000001ffd54321
    mov [rdi+24], rax
    mov dword ptr control[rip], 0x3f80
    ldmxcsr control[rip]
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 0
    vcvtps2ph qword ptr c[rip], xmm2, 0
    vcvtps2ph xmmword ptr a[rip], ymm2, 0
    stmxcsr control[rip]
    call mix
    lea rdi, a[rip]
    movabs rax, 0x387fc000387fe000
    mov [rdi+0], rax
    movabs rax, 0xb9f4ed09387ff000
    mov [rdi+8], rax
    movabs rax, 0x3f8000007f800000
    mov [rdi+16], rax
    movabs rax, 0x80000000bf800000
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x3f9f5199418696b2
    mov [rdi+0], rax
    movabs rax, 0xff800000b4af56e2
    mov [rdi+8], rax
    movabs rax, 0x477fefff00000001
    mov [rdi+16], rax
    movabs rax, 0xbd5ee16935ffffff
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0xbdc5afc83c73cd45
    mov [rdi+0], rax
    movabs rax, 0x38000000477ff000
    mov [rdi+8], rax
    movabs rax, 0x7fc00001387fc000
    mov [rdi+16], rax
    movabs rax, 0x375fdcdd3c001000
    mov [rdi+24], rax
    mov dword ptr control[rip], 0x5f80
    ldmxcsr control[rip]
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 0
    vcvtps2ph qword ptr c[rip], xmm2, 0
    vcvtps2ph xmmword ptr a[rip], ymm2, 0
    stmxcsr control[rip]
    call mix
    lea rdi, a[rip]
    movabs rax, 0x800000003f800000
    mov [rdi+0], rax
    movabs rax, 0xbf800000387ff000
    mov [rdi+8], rax
    movabs rax, 0xb7359a53807fffff
    mov [rdi+16], rax
    movabs rax, 0x387fdfff3383e209
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0xffd54321387ff000
    mov [rdi+0], rax
    movabs rax, 0x40af4163b3400000
    mov [rdi+8], rax
    movabs rax, 0x7fc0000180000000
    mov [rdi+16], rax
    movabs rax, 0x477fefffbfb82202
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0xbbdf038500000001
    mov [rdi+0], rax
    movabs rax, 0x807fffff807fffff
    mov [rdi+8], rax
    movabs rax, 0xb9e146bd
    mov [rdi+16], rax
    movabs rax, 0x387ff000b4a8b6c6
    mov [rdi+24], rax
    mov dword ptr control[rip], 0x7f80
    ldmxcsr control[rip]
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 0
    vcvtps2ph qword ptr c[rip], xmm2, 0
    vcvtps2ph xmmword ptr a[rip], ymm2, 0
    stmxcsr control[rip]
    call mix
    lea rdi, a[rip]
    movabs rax, 0x477fe00033000001
    mov [rdi+0], rax
    movabs rax, 0x35ffffff477ff000
    mov [rdi+8], rax
    movabs rax, 0x3c00100000000001
    mov [rdi+16], rax
    movabs rax, 0xc77ff001c77ff001
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x477fefff477fefff
    mov [rdi+0], rax
    movabs rax, 0xc77ff00135ffffff
    mov [rdi+8], rax
    movabs rax, 0x387fdfff477ff000
    mov [rdi+16], rax
    movabs rax, 0x3800000035ffffff
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x477fefffc77ff001
    mov [rdi+0], rax
    movabs rax, 0x33800000387fc000
    mov [rdi+8], rax
    movabs rax, 0x807fffff3c003000
    mov [rdi+16], rax
    movabs rax, 0x3c001000387fdfff
    mov [rdi+24], rax
    mov dword ptr control[rip], 0x1fc0
    ldmxcsr control[rip]
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 0
    vcvtps2ph qword ptr c[rip], xmm2, 0
    vcvtps2ph xmmword ptr a[rip], ymm2, 0
    stmxcsr control[rip]
    call mix
    lea rdi, a[rip]
    movabs rax, 0x3800000033000001
    mov [rdi+0], rax
    movabs rax, 0xbf80000033000000
    mov [rdi+8], rax
    movabs rax, 0x7f8000007f800000
    mov [rdi+16], rax
    movabs rax, 0x426ebecc
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x33800000baee9e87
    mov [rdi+0], rax
    movabs rax, 0x3c00100034147a59
    mov [rdi+8], rax
    movabs rax, 0x387ff0003c003000
    mov [rdi+16], rax
    movabs rax, 0x387ff00033000000
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x7fc000017f812345
    mov [rdi+0], rax
    movabs rax, 0x387fe0003c003000
    mov [rdi+8], rax
    movabs rax, 0xb3400000b3400000
    mov [rdi+16], rax
    movabs rax, 0x3b811f08387fe000
    mov [rdi+24], rax
    mov dword ptr control[rip], 0x9f80
    ldmxcsr control[rip]
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 0
    vcvtps2ph qword ptr c[rip], xmm2, 0
    vcvtps2ph xmmword ptr a[rip], ymm2, 0
    stmxcsr control[rip]
    call mix
    lea rdi, a[rip]
    movabs rax, 0xbf5aad4042c65d5a
    mov [rdi+0], rax
    movabs rax, 0x3300000033800000
    mov [rdi+8], rax
    movabs rax, 0xb340000000000001
    mov [rdi+16], rax
    movabs rax, 0x477ff00033800000
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x807fffff7f812345
    mov [rdi+0], rax
    movabs rax, 0x477fefff7f800000
    mov [rdi+8], rax
    movabs rax, 0xb34000003f800000
    mov [rdi+16], rax
    movabs rax, 0x38000000b357113b
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x387fe000387fc000
    mov [rdi+0], rax
    movabs rax, 0x35ffffff477fe000
    mov [rdi+8], rax
    movabs rax, 0x387ff0007f812345
    mov [rdi+16], rax
    movabs rax, 0xffd54321ffd54321
    mov [rdi+24], rax
    mov dword ptr control[rip], 0xffc0
    ldmxcsr control[rip]
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 0
    vcvtps2ph qword ptr c[rip], xmm2, 0
    vcvtps2ph xmmword ptr a[rip], ymm2, 0
    stmxcsr control[rip]
    call mix
    call show
# vcvtps2ph 1
    xor r15d, r15d
    lea rdi, a[rip]
    movabs rax, 0x35317e5333800000
    mov [rdi+0], rax
    movabs rax, 0xb778cd3942901437
    mov [rdi+8], rax
    movabs rax, 0x477fe0007f800000
    mov [rdi+16], rax
    movabs rax, 0x35ffffffb3400000
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x4174b013ff800000
    mov [rdi+0], rax
    movabs rax, 0x38000000369a473c
    mov [rdi+8], rax
    movabs rax, 0x3a3bd31600000001
    mov [rdi+16], rax
    movabs rax, 0x1c2be9763
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0xc77ff001387fc000
    mov [rdi+0], rax
    movabs rax, 0xff80000033000000
    mov [rdi+8], rax
    movabs rax, 0x3300000138000000
    mov [rdi+16], rax
    movabs rax, 0x477fefffb8e3cea8
    mov [rdi+24], rax
    mov dword ptr control[rip], 0x1f80
    ldmxcsr control[rip]
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 1
    vcvtps2ph qword ptr c[rip], xmm2, 1
    vcvtps2ph xmmword ptr a[rip], ymm2, 1
    stmxcsr control[rip]
    call mix
    lea rdi, a[rip]
    movabs rax, 0xbb498a087fc00001
    mov [rdi+0], rax
    movabs rax, 0xffd5432133000001
    mov [rdi+8], rax
    movabs rax, 0x477ff0007f812345
    mov [rdi+16], rax
    movabs rax, 0xffd54321387fc000
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x387ff000c77ff001
    mov [rdi+0], rax
    movabs rax, 0x7f800000807fffff
    mov [rdi+8], rax
    movabs rax, 0x100000001
    mov [rdi+16], rax
    movabs rax, 0x36e7c529b89117bb
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x380000003dedb8cc
    mov [rdi+0], rax
    movabs rax, 0xc77ff001477fe000
    mov [rdi+8], rax
    movabs rax, 0xff800000477fe000
    mov [rdi+16], rax
    movabs rax, 0x3c00300000000001
    mov [rdi+24], rax
    mov dword ptr control[rip], 0x3f80
    ldmxcsr control[rip]
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 1
    vcvtps2ph qword ptr c[rip], xmm2, 1
    vcvtps2ph xmmword ptr a[rip], ymm2, 1
    stmxcsr control[rip]
    call mix
    lea rdi, a[rip]
    movabs rax, 0x7fc00001b7384597
    mov [rdi+0], rax
    movabs rax, 0x419e08013e49d921
    mov [rdi+8], rax
    movabs rax, 0x3f800000399c1a12
    mov [rdi+16], rax
    movabs rax, 0x3300000133000000
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x3c0030003c001000
    mov [rdi+0], rax
    movabs rax, 0x80000000387fdfff
    mov [rdi+8], rax
    movabs rax, 0x381bffda7f800000
    mov [rdi+16], rax
    movabs rax, 0x380000007f800000
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x477fefffffd54321
    mov [rdi+0], rax
    movabs rax, 0x380000007f812345
    mov [rdi+8], rax
    movabs rax, 0xbd20b8b03f800000
    mov [rdi+16], rax
    movabs rax, 0x3f800000c028878a
    mov [rdi+24], rax
    mov dword ptr control[rip], 0x5f80
    ldmxcsr control[rip]
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 1
    vcvtps2ph qword ptr c[rip], xmm2, 1
    vcvtps2ph xmmword ptr a[rip], ymm2, 1
    stmxcsr control[rip]
    call mix
    lea rdi, a[rip]
    movabs rax, 0x477fe000b3400000
    mov [rdi+0], rax
    movabs rax, 0xbf800000387fc000
    mov [rdi+8], rax
    movabs rax, 0x3c00100000000001
    mov [rdi+16], rax
    movabs rax, 0x3ac199643dc5ece5
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x477fe00000000001
    mov [rdi+0], rax
    movabs rax, 0x387ff000387ff000
    mov [rdi+8], rax
    movabs rax, 0x35ffffff477fe000
    mov [rdi+16], rax
    movabs rax, 0xb4b1e95f7fc00001
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x3e61f93333800000
    mov [rdi+0], rax
    movabs rax, 0x3bb5cddbffd54321
    mov [rdi+8], rax
    movabs rax, 0xbf80000033000001
    mov [rdi+16], rax
    movabs rax, 0x1b3400000
    mov [rdi+24], rax
    mov dword ptr control[rip], 0x7f80
    ldmxcsr control[rip]
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 1
    vcvtps2ph qword ptr c[rip], xmm2, 1
    vcvtps2ph xmmword ptr a[rip], ymm2, 1
    stmxcsr control[rip]
    call mix
    lea rdi, a[rip]
    movabs rax, 0xbf80000000000000
    mov [rdi+0], rax
    movabs rax, 0x7f812345393f5450
    mov [rdi+8], rax
    movabs rax, 0xc77ff001bb5483c3
    mov [rdi+16], rax
    movabs rax, 0x80000000477ff000
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0xbbb554a63c003000
    mov [rdi+0], rax
    movabs rax, 0xbf800000bba16efa
    mov [rdi+8], rax
    movabs rax, 0x387fc0003c003000
    mov [rdi+16], rax
    movabs rax, 0x1477fefff
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x7f812345387fdfff
    mov [rdi+0], rax
    movabs rax, 0x3800000080000000
    mov [rdi+8], rax
    movabs rax, 0xc282584cff800000
    mov [rdi+16], rax
    movabs rax, 0x387ff000b84b5836
    mov [rdi+24], rax
    mov dword ptr control[rip], 0x1fc0
    ldmxcsr control[rip]
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 1
    vcvtps2ph qword ptr c[rip], xmm2, 1
    vcvtps2ph xmmword ptr a[rip], ymm2, 1
    stmxcsr control[rip]
    call mix
    lea rdi, a[rip]
    movabs rax, 0x3c0010003933afc7
    mov [rdi+0], rax
    movabs rax, 0xffd54321807fffff
    mov [rdi+8], rax
    movabs rax, 0x3f800000be3673d2
    mov [rdi+16], rax
    movabs rax, 0x1807fffff
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x387fdfff3c003000
    mov [rdi+0], rax
    movabs rax, 0xff80000080000000
    mov [rdi+8], rax
    movabs rax, 0x800000003c003000
    mov [rdi+16], rax
    movabs rax, 0xff800000be5cc5d0
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x387ff000bf800000
    mov [rdi+0], rax
    movabs rax, 0xffd543217fc00001
    mov [rdi+8], rax
    movabs rax, 0xb3400000ff800000
    mov [rdi+16], rax
    movabs rax, 0x17fc00001
    mov [rdi+24], rax
    mov dword ptr control[rip], 0x9f80
    ldmxcsr control[rip]
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 1
    vcvtps2ph qword ptr c[rip], xmm2, 1
    vcvtps2ph xmmword ptr a[rip], ymm2, 1
    stmxcsr control[rip]
    call mix
    lea rdi, a[rip]
    movabs rax, 0xbf800000387fe000
    mov [rdi+0], rax
    movabs rax, 0xbe3024fd387fe000
    mov [rdi+8], rax
    movabs rax, 0x3f8000004250c20f
    mov [rdi+16], rax
    movabs rax, 0xff80000033000001
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x1ff800000
    mov [rdi+0], rax
    movabs rax, 0x42ce6b54b3400000
    mov [rdi+8], rax
    movabs rax, 0x8000000033000000
    mov [rdi+16], rax
    movabs rax, 0xbd136073bf800000
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0xc0d1a7a33f800000
    mov [rdi+0], rax
    movabs rax, 0x3c0010003c003000
    mov [rdi+8], rax
    movabs rax, 0x477fefff35ffffff
    mov [rdi+16], rax
    movabs rax, 0xc77ff00140766bec
    mov [rdi+24], rax
    mov dword ptr control[rip], 0xffc0
    ldmxcsr control[rip]
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 1
    vcvtps2ph qword ptr c[rip], xmm2, 1
    vcvtps2ph xmmword ptr a[rip], ymm2, 1
    stmxcsr control[rip]
    call mix
    call show
# vcvtps2ph 2
    xor r15d, r15d
    lea rdi, a[rip]
    movabs rax, 0xff8000003c001000
    mov [rdi+0], rax
    movabs rax, 0x4189bab93f800000
    mov [rdi+8], rax
    movabs rax, 0x380000003f800000
    mov [rdi+16], rax
    movabs rax, 0xba2673eb35ffffff
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x387fe00000000000
    mov [rdi+0], rax
    movabs rax, 0x387fe0003c003000
    mov [rdi+8], rax
    movabs rax, 0xc10d863337585f34
    mov [rdi+16], rax
    movabs rax, 0x387fe00000000000
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x3800000000000001
    mov [rdi+0], rax
    movabs rax, 0x17f812345
    mov [rdi+8], rax
    movabs rax, 0x428a01467fc00001
    mov [rdi+16], rax
    movabs rax, 0x80000000b79fd94d
    mov [rdi+24], rax
    mov dword ptr control[rip], 0x1f80
    ldmxcsr control[rip]
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 2
    vcvtps2ph qword ptr c[rip], xmm2, 2
    vcvtps2ph xmmword ptr a[rip], ymm2, 2
    stmxcsr control[rip]
    call mix
    lea rdi, a[rip]
    movabs rax, 0xb53f3124bdaea72c
    mov [rdi+0], rax
    movabs rax, 0x336264bf3d5e92ed
    mov [rdi+8], rax
    movabs rax, 0x477ff0007fc00001
    mov [rdi+16], rax
    movabs rax, 0xb340000080000000
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x3f80000033000001
    mov [rdi+0], rax
    movabs rax, 0x477fe000387fe000
    mov [rdi+8], rax
    movabs rax, 0x387fdfff33800000
    mov [rdi+16], rax
    movabs rax, 0x1387fdfff
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x477ff000b61562e8
    mov [rdi+0], rax
    movabs rax, 0xbb17b4da7fc00001
    mov [rdi+8], rax
    movabs rax, 0x3c001000b3400000
    mov [rdi+16], rax
    movabs rax, 0xffd543213fadfac8
    mov [rdi+24], rax
    mov dword ptr control[rip], 0x3f80
    ldmxcsr control[rip]
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 2
    vcvtps2ph qword ptr c[rip], xmm2, 2
    vcvtps2ph xmmword ptr a[rip], ymm2, 2
    stmxcsr control[rip]
    call mix
    lea rdi, a[rip]
    movabs rax, 0xff8000007f800000
    mov [rdi+0], rax
    movabs rax, 0xbf2d298ebdc5faba
    mov [rdi+8], rax
    movabs rax, 0x477ff00033800000
    mov [rdi+16], rax
    movabs rax, 0xc77ff00180000000
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x477fe000b7c4efe3
    mov [rdi+0], rax
    movabs rax, 0x3f8000003c001000
    mov [rdi+8], rax
    movabs rax, 0x80000000
    mov [rdi+16], rax
    movabs rax, 0x3300000142d6a5ab
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x387fe0003f800000
    mov [rdi+0], rax
    movabs rax, 0x3b7da50dc212f4e8
    mov [rdi+8], rax
    movabs rax, 0x3f8000003c001000
    mov [rdi+16], rax
    movabs rax, 0xff8000003d25c0dd
    mov [rdi+24], rax
    mov dword ptr control[rip], 0x5f80
    ldmxcsr control[rip]
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 2
    vcvtps2ph qword ptr c[rip], xmm2, 2
    vcvtps2ph xmmword ptr a[rip], ymm2, 2
    stmxcsr control[rip]
    call mix
    lea rdi, a[rip]
    movabs rax, 0x387fc00033000000
    mov [rdi+0], rax
    movabs rax, 0x33c7fd7938000000
    mov [rdi+8], rax
    movabs rax, 0x387fc00034eafea5
    mov [rdi+16], rax
    movabs rax, 0x7fc0000133000001
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0xbbf00877477ff000
    mov [rdi+0], rax
    movabs rax, 0x38000000b33282bc
    mov [rdi+8], rax
    movabs rax, 0x80000000387fc000
    mov [rdi+16], rax
    movabs rax, 0x387fe0003cefacf5
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x3f80000038000000
    mov [rdi+0], rax
    movabs rax, 0x33800000c77ff001
    mov [rdi+8], rax
    movabs rax, 0x477fe000387fdfff
    mov [rdi+16], rax
    movabs rax, 0x3300000180000000
    mov [rdi+24], rax
    mov dword ptr control[rip], 0x7f80
    ldmxcsr control[rip]
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 2
    vcvtps2ph qword ptr c[rip], xmm2, 2
    vcvtps2ph xmmword ptr a[rip], ymm2, 2
    stmxcsr control[rip]
    call mix
    lea rdi, a[rip]
    movabs rax, 0xb3400000ff800000
    mov [rdi+0], rax
    movabs rax, 0xb6899ec4b3400000
    mov [rdi+8], rax
    movabs rax, 0xff8000003f800000
    mov [rdi+16], rax
    movabs rax, 0x3380000035fd3098
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x7f812345b3400000
    mov [rdi+0], rax
    movabs rax, 0x7fc00001
    mov [rdi+8], rax
    movabs rax, 0xbfe6251f7f800000
    mov [rdi+16], rax
    movabs rax, 0x33000001b666f55b
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x33800000387ff000
    mov [rdi+0], rax
    movabs rax, 0xffd543213965d06e
    mov [rdi+8], rax
    movabs rax, 0xb340000033000000
    mov [rdi+16], rax
    movabs rax, 0x387ff00042580f94
    mov [rdi+24], rax
    mov dword ptr control[rip], 0x1fc0
    ldmxcsr control[rip]
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 2
    vcvtps2ph qword ptr c[rip], xmm2, 2
    vcvtps2ph xmmword ptr a[rip], ymm2, 2
    stmxcsr control[rip]
    call mix
    lea rdi, a[rip]
    movabs rax, 0x387fc00000000000
    mov [rdi+0], rax
    movabs rax, 0x40654df8477fe000
    mov [rdi+8], rax
    movabs rax, 0x387fdfff00000000
    mov [rdi+16], rax
    movabs rax, 0x412c599b38000000
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x3c0010003c003000
    mov [rdi+0], rax
    movabs rax, 0x38000000bf800000
    mov [rdi+8], rax
    movabs rax, 0x387fc0003c003000
    mov [rdi+16], rax
    movabs rax, 0xffd54321477fe000
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0xbc92ec673c003000
    mov [rdi+0], rax
    movabs rax, 0x380000003e9cc93c
    mov [rdi+8], rax
    movabs rax, 0xbc835e58387fdfff
    mov [rdi+16], rax
    movabs rax, 0x477ff00033800000
    mov [rdi+24], rax
    mov dword ptr control[rip], 0x9f80
    ldmxcsr control[rip]
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 2
    vcvtps2ph qword ptr c[rip], xmm2, 2
    vcvtps2ph xmmword ptr a[rip], ymm2, 2
    stmxcsr control[rip]
    call mix
    lea rdi, a[rip]
    movabs rax, 0x387ff00037cd1a60
    mov [rdi+0], rax
    movabs rax, 0xb34000007f812345
    mov [rdi+8], rax
    movabs rax, 0x33000001477fefff
    mov [rdi+16], rax
    movabs rax, 0x477ff000baf7e047
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x477fefff807fffff
    mov [rdi+0], rax
    movabs rax, 0x35ffffff33000001
    mov [rdi+8], rax
    movabs rax, 0xffd54321387ff000
    mov [rdi+16], rax
    movabs rax, 0x35ffffffc0f405fa
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x41bcbdf4ba8f5a75
    mov [rdi+0], rax
    movabs rax, 0x330000003398722d
    mov [rdi+8], rax
    movabs rax, 0xff800000b69f185b
    mov [rdi+16], rax
    movabs rax, 0xbd80542d33000000
    mov [rdi+24], rax
    mov dword ptr control[rip], 0xffc0
    ldmxcsr control[rip]
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 2
    vcvtps2ph qword ptr c[rip], xmm2, 2
    vcvtps2ph xmmword ptr a[rip], ymm2, 2
    stmxcsr control[rip]
    call mix
    call show
# vcvtps2ph 3
    xor r15d, r15d
    lea rdi, a[rip]
    movabs rax, 0x37a96a803f800000
    mov [rdi+0], rax
    movabs rax, 0x387ff0003c001000
    mov [rdi+8], rax
    movabs rax, 0xc29fe1bb7f800000
    mov [rdi+16], rax
    movabs rax, 0xffd54321b3400000
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0xbf800000be9bae90
    mov [rdi+0], rax
    movabs rax, 0x330000013792ae76
    mov [rdi+8], rax
    movabs rax, 0xc77ff0017f800000
    mov [rdi+16], rax
    movabs rax, 0x387ff00035ffffff
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x33800000ffd54321
    mov [rdi+0], rax
    movabs rax, 0x338000003f800000
    mov [rdi+8], rax
    movabs rax, 0x387fdfffbec7abfd
    mov [rdi+16], rax
    movabs rax, 0x3c0030003b1f2a6b
    mov [rdi+24], rax
    mov dword ptr control[rip], 0x1f80
    ldmxcsr control[rip]
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 3
    vcvtps2ph qword ptr c[rip], xmm2, 3
    vcvtps2ph xmmword ptr a[rip], ymm2, 3
    stmxcsr control[rip]
    call mix
    lea rdi, a[rip]
    movabs rax, 0x387fe0007f800000
    mov [rdi+0], rax
    movabs rax, 0x17f812345
    mov [rdi+8], rax
    movabs rax, 0x3300000033000001
    mov [rdi+16], rax
    movabs rax, 0x3f800000807fffff
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x477fefffff800000
    mov [rdi+0], rax
    movabs rax, 0xb340000033000000
    mov [rdi+8], rax
    movabs rax, 0x7f80000035ffffff
    mov [rdi+16], rax
    movabs rax, 0x3c001000807fffff
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0xb57c686133000001
    mov [rdi+0], rax
    movabs rax, 0x3f8000007f812345
    mov [rdi+8], rax
    movabs rax, 0x477ff00042554cc5
    mov [rdi+16], rax
    movabs rax, 0x35058cc4387fc000
    mov [rdi+24], rax
    mov dword ptr control[rip], 0x3f80
    ldmxcsr control[rip]
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 3
    vcvtps2ph qword ptr c[rip], xmm2, 3
    vcvtps2ph xmmword ptr a[rip], ymm2, 3
    stmxcsr control[rip]
    call mix
    lea rdi, a[rip]
    movabs rax, 0xbf800000387ff000
    mov [rdi+0], rax
    movabs rax, 0x33000001be75f4fb
    mov [rdi+8], rax
    movabs rax, 0x3f8000003f800000
    mov [rdi+16], rax
    movabs rax, 0x387fe000387fe000
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x477ff000c77ff001
    mov [rdi+0], rax
    movabs rax, 0x477ff0007f812345
    mov [rdi+8], rax
    movabs rax, 0x387fc00000000000
    mov [rdi+16], rax
    movabs rax, 0x35ffffffb3400000
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0xffd543217fc00001
    mov [rdi+0], rax
    movabs rax, 0x38000000ba2655f7
    mov [rdi+8], rax
    movabs rax, 0xffd54321
    mov [rdi+16], rax
    movabs rax, 0xc77ff0017fc00001
    mov [rdi+24], rax
    mov dword ptr control[rip], 0x5f80
    ldmxcsr control[rip]
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 3
    vcvtps2ph qword ptr c[rip], xmm2, 3
    vcvtps2ph xmmword ptr a[rip], ymm2, 3
    stmxcsr control[rip]
    call mix
    lea rdi, a[rip]
    movabs rax, 0x3ddececf7f812345
    mov [rdi+0], rax
    movabs rax, 0x332b9d1cb5797b68
    mov [rdi+8], rax
    movabs rax, 0x387ff00000000000
    mov [rdi+16], rax
    movabs rax, 0x40c2466bff800000
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x35eecee300000000
    mov [rdi+0], rax
    movabs rax, 0x7f800000477fefff
    mov [rdi+8], rax
    movabs rax, 0x477fefff33000000
    mov [rdi+16], rax
    movabs rax, 0x34cd04bb33000001
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0xb48845ab7f812345
    mov [rdi+0], rax
    movabs rax, 0x477ff000477fefff
    mov [rdi+8], rax
    movabs rax, 0x7f81234533000000
    mov [rdi+16], rax
    movabs rax, 0x387fdfffc77ff001
    mov [rdi+24], rax
    mov dword ptr control[rip], 0x7f80
    ldmxcsr control[rip]
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 3
    vcvtps2ph qword ptr c[rip], xmm2, 3
    vcvtps2ph xmmword ptr a[rip], ymm2, 3
    stmxcsr control[rip]
    call mix
    lea rdi, a[rip]
    movabs rax, 0xc011f2e2ff800000
    mov [rdi+0], rax
    movabs rax, 0x8000000000000000
    mov [rdi+8], rax
    movabs rax, 0xbdf49591bd855b55
    mov [rdi+16], rax
    movabs rax, 0x100000001
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x387fdfff3c001000
    mov [rdi+0], rax
    movabs rax, 0xbe51b395387ff000
    mov [rdi+8], rax
    movabs rax, 0xb5cd4f5433000001
    mov [rdi+16], rax
    movabs rax, 0x3c003000477fefff
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x387fc00000000000
    mov [rdi+0], rax
    movabs rax, 0xffd543213aab0c93
    mov [rdi+8], rax
    movabs rax, 0x3981e20b40e65dd1
    mov [rdi+16], rax
    movabs rax, 0x35ffffff3cf4d709
    mov [rdi+24], rax
    mov dword ptr control[rip], 0x1fc0
    ldmxcsr control[rip]
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 3
    vcvtps2ph qword ptr c[rip], xmm2, 3
    vcvtps2ph xmmword ptr a[rip], ymm2, 3
    stmxcsr control[rip]
    call mix
    lea rdi, a[rip]
    movabs rax, 0xba0a8ace38000000
    mov [rdi+0], rax
    movabs rax, 0x3c003000be0e61d3
    mov [rdi+8], rax
    movabs rax, 0x35ffffffbbb7f9d5
    mov [rdi+16], rax
    movabs rax, 0x17fc00001
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0xbe8649f338b12fa5
    mov [rdi+0], rax
    movabs rax, 0x477ff000c77ff001
    mov [rdi+8], rax
    movabs rax, 0xb4177b613f85d031
    mov [rdi+16], rax
    movabs rax, 0x7f800000807fffff
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0xbe687d11477fe000
    mov [rdi+0], rax
    movabs rax, 0x3fb3d451387fe000
    mov [rdi+8], rax
    movabs rax, 0x387fe000387fc000
    mov [rdi+16], rax
    movabs rax, 0x387fdfffb81635a1
    mov [rdi+24], rax
    mov dword ptr control[rip], 0x9f80
    ldmxcsr control[rip]
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 3
    vcvtps2ph qword ptr c[rip], xmm2, 3
    vcvtps2ph xmmword ptr a[rip], ymm2, 3
    stmxcsr control[rip]
    call mix
    lea rdi, a[rip]
    movabs rax, 0xb3400000387fc000
    mov [rdi+0], rax
    movabs rax, 0x330000003c001000
    mov [rdi+8], rax
    movabs rax, 0x3ebcb9e8c0a52bd1
    mov [rdi+16], rax
    movabs rax, 0x800000003f800000
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x3548f958bf800000
    mov [rdi+0], rax
    movabs rax, 0x7fc000013f800000
    mov [rdi+8], rax
    movabs rax, 0x387fc0003f800000
    mov [rdi+16], rax
    movabs rax, 0x477fefff3a173b74
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x7f812345387fdfff
    mov [rdi+0], rax
    movabs rax, 0x7f81234533000000
    mov [rdi+8], rax
    movabs rax, 0x477fefff3c003000
    mov [rdi+16], rax
    movabs rax, 0x3c001000807fffff
    mov [rdi+24], rax
    mov dword ptr control[rip], 0xffc0
    ldmxcsr control[rip]
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 3
    vcvtps2ph qword ptr c[rip], xmm2, 3
    vcvtps2ph xmmword ptr a[rip], ymm2, 3
    stmxcsr control[rip]
    call mix
    call show
# vcvtps2ph 4
    xor r15d, r15d
    lea rdi, a[rip]
    movabs rax, 0x477fefffb776efea
    mov [rdi+0], rax
    movabs rax, 0x330000017f812345
    mov [rdi+8], rax
    movabs rax, 0x338000007f812345
    mov [rdi+16], rax
    movabs rax, 0x8000000038000000
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0xbbd926e4ffd54321
    mov [rdi+0], rax
    movabs rax, 0x3300000142bf2043
    mov [rdi+8], rax
    movabs rax, 0xbc6f5a34387fe000
    mov [rdi+16], rax
    movabs rax, 0xc77ff001c092f06e
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x3d40ce92c77ff001
    mov [rdi+0], rax
    movabs rax, 0x4258fe20477fefff
    mov [rdi+8], rax
    movabs rax, 0xb340000033000001
    mov [rdi+16], rax
    movabs rax, 0x3302b6efffd54321
    mov [rdi+24], rax
    mov dword ptr control[rip], 0x1f80
    ldmxcsr control[rip]
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 4
    vcvtps2ph qword ptr c[rip], xmm2, 4
    vcvtps2ph xmmword ptr a[rip], ymm2, 4
    stmxcsr control[rip]
    call mix
    lea rdi, a[rip]
    movabs rax, 0xff800000bf800000
    mov [rdi+0], rax
    movabs rax, 0xb5eda0acba7bdf2a
    mov [rdi+8], rax
    movabs rax, 0xb6cca4573c003000
    mov [rdi+16], rax
    movabs rax, 0x807fffffb3400000
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0xffd54321387ff000
    mov [rdi+0], rax
    movabs rax, 0x807fffff807fffff
    mov [rdi+8], rax
    movabs rax, 0xc77ff00133800000
    mov [rdi+16], rax
    movabs rax, 0x7f81234535ffffff
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x387ff0003842c717
    mov [rdi+0], rax
    movabs rax, 0x7fc000013c003000
    mov [rdi+8], rax
    movabs rax, 0x33a54ee37fc00001
    mov [rdi+16], rax
    movabs rax, 0x3a4d10653fe2105e
    mov [rdi+24], rax
    mov dword ptr control[rip], 0x3f80
    ldmxcsr control[rip]
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 4
    vcvtps2ph qword ptr c[rip], xmm2, 4
    vcvtps2ph xmmword ptr a[rip], ymm2, 4
    stmxcsr control[rip]
    call mix
    lea rdi, a[rip]
    movabs rax, 0x7fc0000138000000
    mov [rdi+0], rax
    movabs rax, 0x7f81234500000000
    mov [rdi+8], rax
    movabs rax, 0x7fc00001c19e9f22
    mov [rdi+16], rax
    movabs rax, 0x7f8000007f812345
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0xc1cea8dec77ff001
    mov [rdi+0], rax
    movabs rax, 0x477fefff3814e1d7
    mov [rdi+8], rax
    movabs rax, 0xbf9692e9c287f152
    mov [rdi+16], rax
    movabs rax, 0xc2bd4616387fc000
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x387fe00080000000
    mov [rdi+0], rax
    movabs rax, 0x387fdfff38000000
    mov [rdi+8], rax
    movabs rax, 0xb696afc9387fc000
    mov [rdi+16], rax
    movabs rax, 0x3f80000000000000
    mov [rdi+24], rax
    mov dword ptr control[rip], 0x5f80
    ldmxcsr control[rip]
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 4
    vcvtps2ph qword ptr c[rip], xmm2, 4
    vcvtps2ph xmmword ptr a[rip], ymm2, 4
    stmxcsr control[rip]
    call mix
    lea rdi, a[rip]
    movabs rax, 0x477fefffbf800000
    mov [rdi+0], rax
    movabs rax, 0x17fc00001
    mov [rdi+8], rax
    movabs rax, 0x807fffffb3400000
    mov [rdi+16], rax
    movabs rax, 0xbbced394477fe000
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0xc0f60eb3387fc000
    mov [rdi+0], rax
    movabs rax, 0xc02aca7438000000
    mov [rdi+8], rax
    movabs rax, 0x404f158f3f800000
    mov [rdi+16], rax
    movabs rax, 0xbef302af00000000
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x3f1c257aff800000
    mov [rdi+0], rax
    movabs rax, 0xb8fd43627f800000
    mov [rdi+8], rax
    movabs rax, 0xbaeb6737baa7d09c
    mov [rdi+16], rax
    movabs rax, 0x807fffff00000000
    mov [rdi+24], rax
    mov dword ptr control[rip], 0x7f80
    ldmxcsr control[rip]
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 4
    vcvtps2ph qword ptr c[rip], xmm2, 4
    vcvtps2ph xmmword ptr a[rip], ymm2, 4
    stmxcsr control[rip]
    call mix
    lea rdi, a[rip]
    movabs rax, 0xba19e6fc387fc000
    mov [rdi+0], rax
    movabs rax, 0x34b7c5387f812345
    mov [rdi+8], rax
    movabs rax, 0x8000000033000001
    mov [rdi+16], rax
    movabs rax, 0x8000000038000000
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x3f80000033000000
    mov [rdi+0], rax
    movabs rax, 0x3c003000387fdfff
    mov [rdi+8], rax
    movabs rax, 0x7f812345387fe000
    mov [rdi+16], rax
    movabs rax, 0xff800000
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0xbf800000bf800000
    mov [rdi+0], rax
    movabs rax, 0x477ff000b6d613a8
    mov [rdi+8], rax
    movabs rax, 0x3f800000387fc000
    mov [rdi+16], rax
    movabs rax, 0x387fe00033000001
    mov [rdi+24], rax
    mov dword ptr control[rip], 0x1fc0
    ldmxcsr control[rip]
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 4
    vcvtps2ph qword ptr c[rip], xmm2, 4
    vcvtps2ph xmmword ptr a[rip], ymm2, 4
    stmxcsr control[rip]
    call mix
    lea rdi, a[rip]
    movabs rax, 0xc77ff001387fe000
    mov [rdi+0], rax
    movabs rax, 0xc77ff001ba95593b
    mov [rdi+8], rax
    movabs rax, 0x7fc000017f800000
    mov [rdi+16], rax
    movabs rax, 0x426fa2efb931f53f
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0xc77ff001477ff000
    mov [rdi+0], rax
    movabs rax, 0xb340000033000000
    mov [rdi+8], rax
    movabs rax, 0xc0c2955ac0aec847
    mov [rdi+16], rax
    movabs rax, 0x3c00100033800000
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0x330000003f9572d1
    mov [rdi+0], rax
    movabs rax, 0x3c0030003ad8a654
    mov [rdi+8], rax
    movabs rax, 0x7f800000ff800000
    mov [rdi+16], rax
    movabs rax, 0xc77ff001387fe000
    mov [rdi+24], rax
    mov dword ptr control[rip], 0x9f80
    ldmxcsr control[rip]
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 4
    vcvtps2ph qword ptr c[rip], xmm2, 4
    vcvtps2ph xmmword ptr a[rip], ymm2, 4
    stmxcsr control[rip]
    call mix
    lea rdi, a[rip]
    movabs rax, 0x477fefff3c001000
    mov [rdi+0], rax
    movabs rax, 0x807fffffff800000
    mov [rdi+8], rax
    movabs rax, 0x405b9025387ff000
    mov [rdi+16], rax
    movabs rax, 0xbb10e270
    mov [rdi+24], rax
    lea rdi, b[rip]
    movabs rax, 0x35ffffff387fdfff
    mov [rdi+0], rax
    movabs rax, 0x33800000387fe000
    mov [rdi+8], rax
    movabs rax, 0x387ff000bedf44bd
    mov [rdi+16], rax
    movabs rax, 0x7fc0000133000000
    mov [rdi+24], rax
    lea rdi, c[rip]
    movabs rax, 0xffd54321387fc000
    mov [rdi+0], rax
    movabs rax, 0x3300000033800000
    mov [rdi+8], rax
    movabs rax, 0x33800000387fe000
    mov [rdi+16], rax
    movabs rax, 0xba68d982b3400000
    mov [rdi+24], rax
    mov dword ptr control[rip], 0xffc0
    ldmxcsr control[rip]
    vmovdqu ymm0, a[rip]
    vmovdqu ymm1, b[rip]
    vmovdqu ymm2, c[rip]
    vcvtps2ph xmm0, ymm1, 4
    vcvtps2ph qword ptr c[rip], xmm2, 4
    vcvtps2ph xmmword ptr a[rip], ymm2, 4
    stmxcsr control[rip]
    call mix
    call show
    xor edi, edi
    mov eax, 60
    syscall

mix:
    movabs r13, 0x9e3779b97f4a7c15
    mov eax, control[rip]
    add r15, rax
    call fold
    vmovdqu ymmword ptr a[rip], ymm0
    call fold
    vmovdqu ymmword ptr a[rip], ymm1
    call fold
    vmovdqu ymmword ptr a[rip], ymm2
fold:
    lea rdi, a[rip]
    mov ecx, 12
2:  xor r15, [rdi]
    imul r15, r13
    rol r15, 29
    add rdi, 8
    dec ecx
    jnz 2b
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
