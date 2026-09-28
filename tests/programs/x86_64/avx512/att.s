# AT&T spellings, and lanes that are off next to memory that can't be read.
.globl main
.data
.balign 64
a:      .long 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16
f:      .float 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16
one:    .float 1
ten:    .long 10
.bss
.balign 64
out:    .zero 1024
text:   .zero 2048
.text
main:
    leaq out(%rip), %rdi
    vmovdqu32 a(%rip), %zmm16
    vpaddd ten(%rip){1to16}, %zmm16, %zmm17
    vmovdqu32 %zmm17, (%rdi)
    movl $0x0F0F, %eax
    kmovw %eax, %k1
    vpaddd %zmm16, %zmm16, %zmm17{%k1}
    vmovdqu32 %zmm17, 64(%rdi)
    vpsubd %zmm16, %zmm17, %zmm18{%k1}{z}
    vmovdqu32 %zmm18, 128(%rdi)
    vaddps {rz-sae}, %zmm16, %zmm16, %zmm19
    vcvtps2dq {ru-sae}, %zmm19, %zmm19
    vmovdqu32 %zmm19, 192(%rdi)
    vcmpps $1, one(%rip){1to16}, %zmm16, %k2
    vcmpltps f(%rip), %zmm16, %k3{%k1}
    vpcmpud $6, ten(%rip){1to16}, %zmm16, %k4
    vpcmpnltud ten(%rip){1to16}, %zmm16, %k5
    kunpckwd %k2, %k3, %k2
    kunpckwd %k4, %k5, %k4
    kmovd %k2, 256(%rdi)
    kmovd %k4, 260(%rdi)
    kortestw %k1, %k1
    setz 264(%rdi)
    knotw %k1, %k6
    kortestw %k1, %k6
    setc 265(%rdi)
    vcvtpd2psx f(%rip), %xmm20
    vcvtpd2psy f(%rip), %xmm21
    vcvtpd2psx one(%rip){1to2}, %xmm22
    vmovups %xmm20, 272(%rdi)
    vmovups %xmm21, 288(%rdi)
    vmovups %xmm22, 304(%rdi)
    xorl %edx, %edx
    kxorw %k7, %k7, %k7
    vmovdqu32 (%rdx), %zmm16{%k7}
    vmovdqu32 %zmm16, 320(%rdi)
    vmovdqu32 %zmm16, (%rdx){%k7}
    vaddps (%rdx), %zmm16, %zmm16{%k7}{z}
    vpaddd (%rdx){1to16}, %zmm17, %zmm17{%k7}
    vmovdqu32 %zmm17, 384(%rdi)
    kxnorw %k1, %k1, %k1
    leaq a(%rip), %rsi
    vpxord %zmm18, %zmm18, %zmm18
    vpgatherdd (%rsi,%zmm18,4), %zmm19{%k1}
    vmovdqu32 %zmm19, 448(%rdi)
    kmovw %k1, 512(%rdi)
    movl $0x8421, %eax
    kmovw %eax, %k1
    vpcompressd %zmm17, 520(%rdi){%k1}
    vpternlogd $0x96, %zmm17, %zmm16, %zmm19
    vextracti32x4 $2, %zmm19, 544(%rdi)
    vcvtusi2sdq %rsi, %xmm1, %xmm1
    vcvttsd2usi %xmm1, %rcx
    subq %rsi, %rcx
    movq %rcx, 560(%rdi)
    vzeroupper
    leaq 576(%rdi), %rsi
    leaq text(%rip), %rdx
1:  movl (%rdi), %eax
    addq $4, %rdi
    movl $8, %ecx
2:  roll $4, %eax
    movl %eax, %r8d
    andl $15, %r8d
    cmpl $10, %r8d
    leal 48(%r8), %r9d
    leal 87(%r8), %r8d
    cmovb %r9d, %r8d
    movb %r8b, (%rdx)
    incq %rdx
    decl %ecx
    jnz 2b
    movb $10, (%rdx)
    incq %rdx
    cmpq %rsi, %rdi
    jb 1b
    leaq text(%rip), %rsi
    subq %rsi, %rdx
    movl $1, %edi
    movl $1, %eax
    syscall
    xorl %eax, %eax
    ret
